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

// ===============================
// vector<float> 普通版本
// ===============================

vector<float> generate_matrix_vector(int n) {
    vector<float> A(n * n, 0.0f);
    srand(0);

    for (int i = 0; i < n; i++) {
        A[ID(i, i, n)] = 1.0f;
        for (int j = i + 1; j < n; j++) {
            A[ID(i, j, n)] = static_cast<float>(rand() % 100 + 1);
        }
    }

    for (int k = 0; k < n; k++) {
        for (int i = k + 1; i < n; i++) {
            for (int j = 0; j < n; j++) {
                A[ID(i, j, n)] += A[ID(k, j, n)];
            }
        }
    }

    return A;
}

void gaussian_serial_vector(vector<float>& A, int n) {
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

void gaussian_neon_full_vector(vector<float>& A, int n) {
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

bool check_result_vector(const vector<float>& A, int n) {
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
double run_vector(Func func, vector<float> A, int n, bool& ok) {
    auto Start = chrono::high_resolution_clock::now();

    func(A, n);

    auto End = chrono::high_resolution_clock::now();

    ok = check_result_vector(A, n);

    chrono::duration<double, milli> elapsed = End - Start;
    return elapsed.count();
}

// ===============================
// 64 字节对齐内存版本
// ===============================

float* allocate_aligned_matrix(int n) {
    void* ptr = nullptr;
    size_t size = static_cast<size_t>(n) * static_cast<size_t>(n) * sizeof(float);

    int ret = posix_memalign(&ptr, 64, size);
    if (ret != 0 || ptr == nullptr) {
        cerr << "posix_memalign failed" << endl;
        exit(1);
    }

    memset(ptr, 0, size);
    return static_cast<float*>(ptr);
}

float* generate_matrix_aligned(int n) {
    float* A = allocate_aligned_matrix(n);
    srand(0);

    for (int i = 0; i < n; i++) {
        A[ID(i, i, n)] = 1.0f;
        for (int j = i + 1; j < n; j++) {
            A[ID(i, j, n)] = static_cast<float>(rand() % 100 + 1);
        }
    }

    for (int k = 0; k < n; k++) {
        for (int i = k + 1; i < n; i++) {
            for (int j = 0; j < n; j++) {
                A[ID(i, j, n)] += A[ID(k, j, n)];
            }
        }
    }

    return A;
}

float* copy_aligned_matrix(const float* src, int n) {
    float* dst = allocate_aligned_matrix(n);
    size_t size = static_cast<size_t>(n) * static_cast<size_t>(n) * sizeof(float);
    memcpy(dst, src, size);
    return dst;
}

void gaussian_neon_full_aligned(float* A, int n) {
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

bool check_result_aligned(const float* A, int n) {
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

double run_aligned(const float* base, int n, bool& ok) {
    float* A = copy_aligned_matrix(base, n);

    auto Start = chrono::high_resolution_clock::now();

    gaussian_neon_full_aligned(A, n);

    auto End = chrono::high_resolution_clock::now();

    ok = check_result_aligned(A, n);

    free(A);

    chrono::duration<double, milli> elapsed = End - Start;
    return elapsed.count();
}

// ===============================
// main
// ===============================

int main(int argc, char *argv[])
{
    cout << "SIMD mode: ARM NEON, 4 floats per vector" << endl;
    cout << "Experiment: vector storage vs 64-byte aligned storage" << endl;

    vector<int> sizes = {128, 256, 512, 1024};

    cout << fixed << setprecision(3);
    cout << "n,serial_ms,neon_vector_ms,neon_aligned_ms,speedup_vector,speedup_aligned,check" << endl;

    for (int n : sizes) {
        vector<float> base_vector = generate_matrix_vector(n);

        float* base_aligned = generate_matrix_aligned(n);

        bool ok_serial = false;
        bool ok_vector = false;
        bool ok_aligned = false;

        double t_serial = run_vector(gaussian_serial_vector, base_vector, n, ok_serial);
        double t_vector = run_vector(gaussian_neon_full_vector, base_vector, n, ok_vector);
        double t_aligned = run_aligned(base_aligned, n, ok_aligned);

        double speedup_vector = t_serial / t_vector;
        double speedup_aligned = t_serial / t_aligned;

        cout << n << ","
             << t_serial << ","
             << t_vector << ","
             << t_aligned << ","
             << speedup_vector << ","
             << speedup_aligned << ","
             << ((ok_serial && ok_vector && ok_aligned) ? "OK" : "ERROR")
             << endl;

        free(base_aligned);
    }

    return 0;
}