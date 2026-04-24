# disk-control-paper

自动控制原理专题讨论项目：磁盘驱动读取系统（例 3-19 / 例 3-20）建模、仿真与报告撰写。

本项目的核心工作是：
- 复现教材中的两种控制结构  
  - 例 3-19：仅位置反馈  
  - 例 3-20：位置 + 速度反馈  
- 对单位阶跃输入、单位阶跃扰动进行时域仿真与对比
- 扫描不同 `Ka`、`K1` 参数组合并分析性能指标变化
- 将理论推导、图表结果和代码整理进课程报告 `main.tex`

---

## 项目目录说明

- `main.tex`  
  报告主文件（含方法概述、模型推导、仿真结果、参数扫描、结论、附录代码等）。

- `figures/`  
  报告中使用的图片资源，包括：
  - 3-19 与 3-20 的阶跃输入/扰动响应图
  - 固定 `Ka` 分析 `K1`、固定 `K1` 分析 `Ka` 的对比图
  - 参数扫描输出图、性能对比图等

- `code/`  
  MATLAB 仿真代码（模型复现、参数扫描、对比分析、交互调参）：
  - `automatic_control_onlyposition.m`：例 3-19 主程序（仅位置反馈）
  - `automatic_control.m`：例 3-20 主程序（位置+速度反馈）
  - `automatic_scan.m`：`Ka-K1` 网格参数扫描，输出性能指标
  - `automatic_compare_Ka.m`：固定 `K1` 比较不同 `Ka`
  - `automatic_compare_K1.m`：固定 `Ka` 比较不同 `K1`
  - `automatic_3_19VS3_20.m`：3-19 与 3-20 输入响应/指标对比
  - `automatic_3_19VS3_20_input.m`：输入响应专项对比
  - `automatic_3_19VS3_20_raodong.m`：扰动响应专项对比
  - `automatic_control_improve.m`：交互式调参版本
  - `README.txt`：代码侧说明文档

---

## 复现实验建议顺序

建议按以下顺序运行代码并生成图表：

1. `automatic_control_onlyposition.m`  
   先得到例 3-19 基线响应。
2. `automatic_control.m`  
   复现例 3-20（速度反馈）响应。
3. `automatic_3_19VS3_20.m`  
   做两种结构的直接对比。
4. `automatic_compare_Ka.m`、`automatic_compare_K1.m`  
   分析单参数变化趋势。
5. `automatic_scan.m`  
   输出参数扫描结果表（用于报告中的三线表）。
6. `automatic_control_improve.m`（可选）  
   演示实时调参效果。

---

## 报告与代码对应关系

- 理论建模与闭环传函：`main.tex` 第 3 节  
- 稳定性与参数可行域：`main.tex` 第 3 节后半部分  
- 3-19/3-20 响应对比图：`figures/3-19和3-20*.png`  
- 参数扫描分析：`automatic_scan.m` + `figures/参数扫描的性能分析表.png`  
- 附录代码清单：`main.tex` 附录

---

## 运行环境

- MATLAB（建议 R2020a 及以上）
- 需要 Control System Toolbox（`tf`、`zpk`、`feedback`、`stepinfo` 等函数）

---

## 项目目标总结

该项目并非只复现教材曲线，而是在教材模型基础上完成了：
- 结构化推导（输入/扰动两通道）
- 3-19 与 3-20 的定量对比
- `Ka` 与 `K1` 的参数敏感性分析
- 报告、图表、代码的一体化整理

可直接用于专题报告提交与答辩展示。
