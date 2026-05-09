#include <vector>
#include <cstring>
#include <string>
#include <iostream>
#include <fstream>
#include <chrono>
#include <iomanip>
#include <sstream>
#include <sys/time.h>
#include <omp.h>
#include <cmath>
#include <cstdlib>
#include <arm_neon.h>

using namespace std;

static inline int ID(int i, int j, int n) {
    return i * n + j;
}

// 生成测试矩阵，避免主元为 0
vector<float> generate_matrix(int n) {
    vector<float> A(n * n, 0.0f);
    srand(0);

    // 先生成上三角矩阵
    for (int i = 0; i < n; i++) {
        A[ID(i, i, n)] = 1.0f;
        for (int j = i + 1; j < n; j++) {
            A[ID(i, j, n)] = static_cast<float>(rand() % 100 + 1);
        }
    }

    // 用上面的行叠加到下面，保证矩阵非奇异
    for (int k = 0; k < n; k++) {
        for (int i = k + 1; i < n; i++) {
            for (int j = 0; j < n; j++) {
                A[ID(i, j, n)] += A[ID(k, j, n)];
            }
        }
    }

    return A;
}

// 串行高斯消去
void gaussian_serial(vector<float>& A, int n) {
    for (int k = 0; k < n; k++) {
        float pivot = A[ID(k, k, n)];

        for (int j = k + 1; j < n; j++) {
            A[ID(k, j, n)] = A[ID(k, j, n)] / pivot;
        }

        A[ID(k, k, n)] = 1.0f;

        for (int i = k + 1; i < n; i++) {
            float factor = A[ID(i, k, n)];

            for (int j = k + 1; j < n; j++) {
                A[ID(i, j, n)] -= factor * A[ID(k, j, n)];
            }

            A[ID(i, k, n)] = 0.0f;
        }
    }
}

// NEON 只优化除法部分
void gaussian_neon_div_only(vector<float>& A, int n) {
    for (int k = 0; k < n; k++) {
        float pivot = A[ID(k, k, n)];
        float32x4_t pivot_vec = vdupq_n_f32(pivot);

        int j = k + 1;

        for (; j + 4 <= n; j += 4) {
            float32x4_t row = vld1q_f32(&A[ID(k, j, n)]);
            row = vdivq_f32(row, pivot_vec);
            vst1q_f32(&A[ID(k, j, n)], row);
        }

        for (; j < n; j++) {
            A[ID(k, j, n)] = A[ID(k, j, n)] / pivot;
        }

        A[ID(k, k, n)] = 1.0f;

        // 消去部分仍然串行
        for (int i = k + 1; i < n; i++) {
            float factor = A[ID(i, k, n)];

            for (int j2 = k + 1; j2 < n; j2++) {
                A[ID(i, j2, n)] -= factor * A[ID(k, j2, n)];
            }

            A[ID(i, k, n)] = 0.0f;
        }
    }
}

// NEON 只优化消去部分
void gaussian_neon_elim_only(vector<float>& A, int n) {
    for (int k = 0; k < n; k++) {
        float pivot = A[ID(k, k, n)];

        // 除法部分仍然串行
        for (int j = k + 1; j < n; j++) {
            A[ID(k, j, n)] = A[ID(k, j, n)] / pivot;
        }

        A[ID(k, k, n)] = 1.0f;

        for (int i = k + 1; i < n; i++) {
            float factor = A[ID(i, k, n)];
            float32x4_t factor_vec = vdupq_n_f32(factor);

            int j = k + 1;

            for (; j + 4 <= n; j += 4) {
                float32x4_t row_i = vld1q_f32(&A[ID(i, j, n)]);
                float32x4_t row_k = vld1q_f32(&A[ID(k, j, n)]);

                float32x4_t mul = vmulq_f32(factor_vec, row_k);
                float32x4_t result = vsubq_f32(row_i, mul);

                vst1q_f32(&A[ID(i, j, n)], result);
            }

            for (; j < n; j++) {
                A[ID(i, j, n)] -= factor * A[ID(k, j, n)];
            }

            A[ID(i, k, n)] = 0.0f;
        }
    }
}

// NEON 同时优化除法和消去
void gaussian_neon_full(vector<float>& A, int n) {
    for (int k = 0; k < n; k++) {
        float pivot = A[ID(k, k, n)];
        float32x4_t pivot_vec = vdupq_n_f32(pivot);

        int j = k + 1;

        // 第 k 行归一化
        for (; j + 4 <= n; j += 4) {
            float32x4_t row = vld1q_f32(&A[ID(k, j, n)]);
            row = vdivq_f32(row, pivot_vec);
            vst1q_f32(&A[ID(k, j, n)], row);
        }

        for (; j < n; j++) {
            A[ID(k, j, n)] = A[ID(k, j, n)] / pivot;
        }

        A[ID(k, k, n)] = 1.0f;

        // 消去过程
        for (int i = k + 1; i < n; i++) {
            float factor = A[ID(i, k, n)];
            float32x4_t factor_vec = vdupq_n_f32(factor);

            j = k + 1;

            for (; j + 4 <= n; j += 4) {
                float32x4_t row_i = vld1q_f32(&A[ID(i, j, n)]);
                float32x4_t row_k = vld1q_f32(&A[ID(k, j, n)]);

                float32x4_t mul = vmulq_f32(factor_vec, row_k);
                float32x4_t result = vsubq_f32(row_i, mul);

                vst1q_f32(&A[ID(i, j, n)], result);
            }

            for (; j < n; j++) {
                A[ID(i, j, n)] -= factor * A[ID(k, j, n)];
            }

            A[ID(i, k, n)] = 0.0f;
        }
    }
}

// 检查结果：对角线是否接近 1，下三角是否接近 0
bool check_result(const vector<float>& A, int n) {
    const float eps = 1e-2f;

    for (int i = 0; i < n; i++) {
        if (fabs(A[ID(i, i, n)] - 1.0f) > eps) {
            return false;
        }

        for (int j = 0; j < i; j++) {
            if (fabs(A[ID(i, j, n)]) > eps) {
                return false;
            }
        }
    }

    return true;
}

template <typename Func>
double run_once(Func func, vector<float> A, int n, bool& ok) {
    auto Start = chrono::high_resolution_clock::now();

    func(A, n);

    auto End = chrono::high_resolution_clock::now();

    ok = check_result(A, n);

    chrono::duration<double, milli> elapsed = End - Start;
    return elapsed.count();
}

int main(int argc, char *argv[])
{
    cout << "SIMD mode: ARM NEON, 4 floats per vector" << endl;

    vector<int> sizes = {128, 256, 512, 1024};

    cout << fixed << setprecision(3);
    cout << "n,serial_ms,neon_div_ms,neon_elim_ms,neon_full_ms,speedup_full,check" << endl;

    for (int n : sizes) {
        vector<float> base = generate_matrix(n);

        bool ok_serial = false;
        bool ok_div = false;
        bool ok_elim = false;
        bool ok_full = false;

        double t_serial = run_once(gaussian_serial, base, n, ok_serial);
        double t_div = run_once(gaussian_neon_div_only, base, n, ok_div);
        double t_elim = run_once(gaussian_neon_elim_only, base, n, ok_elim);
        double t_full = run_once(gaussian_neon_full, base, n, ok_full);

        double speedup = t_serial / t_full;

        cout << n << ","
             << t_serial << ","
             << t_div << ","
             << t_elim << ","
             << t_full << ","
             << speedup << ","
             << ((ok_serial && ok_div && ok_elim && ok_full) ? "OK" : "ERROR")
             << endl;
    }

    return 0;
}