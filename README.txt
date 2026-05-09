本项目为 SIMD 编程实验：基于 ARM NEON 的高斯消去并行化。

主要内容：
1. 串行高斯消去实现
2. NEON 只优化除法部分
3. NEON 只优化消去部分
4. NEON 完整优化版本
5. 手写 NEON 与编译器自动向量化对比
6. 普通 vector 存储与 64 字节对齐内存对比
7. 汇编代码分析
8. perf 尝试与 shell time 替代性能统计

实验平台：
ARM aarch64 服务器，通过 qsub 提交到计算节点运行。

主要结果文件：
- result_neon_all.txt：基础 NEON 三次实验结果
- result_no_auto_vec.txt：关闭自动向量化结果
- result_auto_o2.txt：O2 自动优化结果
- result_auto_o3.txt：O3 自动向量化结果
- result_aligned_o2.txt：O2 对齐访存实验结果
- result_aligned_o3.txt：O3 对齐访存实验结果
- auto_vec_report.txt：编译器自动向量化报告
- main.s：编译器生成汇编代码
- neon_asm_key.txt：关键 NEON/浮点汇编指令
- result_time_stat.txt：shell time 替代性能统计
