# 论文写作材料包（精简版，每次调用带上）

## 写作纪律（必须遵守）
- 你在写一篇完整中英双语硕士论文，本次只写指定的一段。
- 数学陈述严格依据下面的精确材料，不得编造量词/常数。
- 作者署名 GPT、Claude、Gemini、DiSi Zhu（用户拍板，最终四方定稿），保留 AI-use/贡献说明。
- 口径：可判定性=已知(S)；显式无路径证书+距离界=N候选，不主张首创；
  用 "We have not found this identity stated in this form... we make no claim of priority..."。
- Lean 只形式化收尾引理（介值/乘积分离）；乘数映射单叶、卫星唯一性是引用，未形式化。
- 主定理形状以 Lean 为准：上界 dist(c, Z(F_q)) ≤ 2^((5q-1)/2)|F_q(c)|，不是下界。
- 不写 "(also formalized)"（距离界证明未形式化）；构建/axioms 审计在 release commit 上待做，不谎称已通过。

## 核心数学材料

### R2 判支判据（主线部分，逐字）

我把 (E) 的检验方向反过来了：从任意候选根计算中心处的乘数逆映射，只在靠近乘数 \(1\) 的一个位置判别它是否通向指定父分岔点。关键是让这一步在分岔点是重根时仍有可验证的误差余量。单点判支现在有了按周期预先选定的间隔，不需要沿路检查最近根是否换支。另一个可用的结论是：临界回归残差 \(|F_q(c)|\) 能直接控制到**某个**周期整除 \(q\) 的中心的物理距离；它是否是指定中心，仍要单独检验。父、子两侧可以直接比较，不必先定位父分岔点：父乘数取 \(\zeta s\)、子乘数取 \(s^k\) 时，两者对应的 \(q\) 次迭代乘数都是 \(s^k\)。这样就能用同一个整系数多项式给两边定误差，而保留区分共轭子支所需的内角信息。```decision
{"verdict":"ADVANCED","advance":"对标准有限卫星词，得到一次同纤维判支：从已标记父中心和任意候选根的中心 jet 出发，不用预知分岔点，不用沿路选择最近根，截断阶可按周期预定。另得临界回归残差到物理参数根集的全局线性界。","closes_problem":false,"score_68_chance":"低","lean_artifacts":"SatelliteFiberGate.lean","reason":"能判定有限候选根是否属于指定子支，但残差界只保证靠近某个根。尚无相容且已标记的物理窄窗在真实失败集上的条件面积下界，也未得到一般逆直化的定量畸变界。"}
```

**主线：一次判支**
记 \(f_c(z)=z^2+c,\ F_m(c)=f_c^m(0)\)。输入是已标记父中心 \(a\)，其周期 \(p\)，指定内角对应的本原 \(k\) 次单位根 \(\zeta\)（\(k\ge2\)），以及 \(F_q(r)=0\) 的候选根，\(q=pk\)。先用 \(F_j(r)\ne0\)（所有真因子 \(j\mid q\)）筛出精确周期 \(q\)。对中心 \(x\)，记 \(\psi_x\) 为其分量的乘数逆映射，\(\psi_x(0)=x\)。以下用到两个经典二次族结果：乘数映射双全纯；父内角射线的卫星分岔点是唯一一个精确周期 \(q\) 子分量的乘数 \(+1\) 根点。后者给几何唯一性，不告诉我们哪个 \(F_q\) 根是其中心。

1. **把父、子放在同一个方程里。** 取 \(M(c,t)=\operatorname{Res}_z(f_c^q(z)-z,\partial_z f_c^q(z)-t)\)，\(Q(c)=M(c,1)\)。比较 \(A(s)=\psi_a(\zeta s)\) 和 \(B_r(s)=\psi_r(s^k)\)。两者都满足 \(M(c,s^k)=0\)：父周期轨道走 \(k\) 遍，乘数正是 \((\zeta s)^k=s^k\)。取 \(k\) 次方时虽然丢了相位，**求值点 \(\zeta s\) 保留了相位**。
2. **按 \(q\) 预定误差。** \(Q\) 非零，因为在 \(c=0\) 时 \(f_0^q\) 的不动点乘数只有 \(0,2^q\)。取有理数 \(0<d<1/2\)，使 \(Q\) 的不同根间距均大于 \(8d\)；只需对其平方自由部分作根分离。写 \(D=\deg Q,\ M=\sum m_{ij}c^it^j,\ L=\sum j|m_{ij}|2^i\)。选有理数 \(0<\sigma<1\) 使 \(qL(1-\sigma)<d^D\)。对 \(\sigma\le s<1\)，上述两个参数均满足 \(|c|\le2\)，故 \(|Q(c)|\le L(1-s^k)<d^D\)。由 \(Q\) 的整系数首项和乘积分解，\(c\) 必距某个 \(Q\) 根小于 \(d\)。**不要求分岔点是单根。**
3. **一次比较就够。** 两条连续曲线各自留在同一个半径 \(d\) 的根盘内。令 \(s\uparrow1\)，每个聚点都是 \(Q\) 的根，而该闭盘只有一个这样的根，故端点存在。端点相同时 \(|A(\sigma)-B_r(\sigma)|<2d\)，不同时该距离 \(>6d\)。由卫星分岔唯一性，端点相同当且仅当 \(r\) 是指定子中心。
4. **比较只用中心处有限数据。** 记 \(S_x^N\) 为 \(\psi_x\) 在零处的 Taylor 截断。因 \(|\psi_x|\le2\)，选 \(N\) 使 \(2\sigma^{N+1}/(1-\sigma)<d/2\)，两次求值的合计误差就小于 \(d\)。得到判据
\[
\boxed{\quad r=z_u\ \Longleftrightarrow\ |S_a^N(\zeta\sigma)-S_r^N(\sigma^k)|<4d.\quad}
\]
实际接受值 \(<3d\)，拒绝值 \(>5d\)。对精确周期 \(m\) 中心 \(x\)，系数由 \(f_c^m(z)=z,\ \partial_z f_c^m(z)=\lambda\) 在 \((c,z)=(x,0)\) 逐阶解出。Jacobian 行列式差一个符号为 \(F'_m(x)T_m(x)\)，其中 \(T_m(x)=2^m\prod_{j=1}^{m-1}F_j(x)\ne0\)；\(F_m\) 首一且 \(F'_m\equiv1\bmod 2\)，故无重根。各阶只须在 \(\mathbb Q(x)\) 中解线性方程。从父中心 \(0\) 起即可递归。与上轮延拓法的区别是：**连第一个已标记的子支样本也不需要**；代价是 \(N\) 可能极大。

**物理尺度**
另有一个不经逆直化的无条件估计：对所有 \(q\ge1,\ c\in\mathbb C\)，有 \(\operatorname{dist}(c,Z(F_q))\le 2^{(5q-1)/2}|F_q(c)|\)。证明如下。若 \(x\) 的精确周期 \(m\mid q\)，则 \(F'_q(x)=F'_m(x)\)：最后一次复合 \(f_c^m\) 时，输入点为 \(0\)，其空间导数为零。对上述周期点和乘数方程求导得 \(1/F'_m(x)=T_m(x)\psi'_x(0)\)。临界轨道模不超过 \(2\)，故 \(|T_m(x)|\le2^{2q-1}\)。不同中心的分量两两不交且在半径 \(2\) 的盘内，单叶映射面积公式给出 \(\sum_{x\in Z(F_q)}|\psi'_x(0)|^2\le4\)。现在对 \(1/F_q(c)=\sum_x[ F'_q(x)(c-x)]^{-1}\) 取绝对值，用 Cauchy–Schwarz 及 \(\#Z(F_q)=2^{q-1}\) 即得；\(c\) 本身是根时显然成立。
因此 \(|F_q(c)|\le 2^{-(5q-1)/2}/P_n\) 保证物理盘内有根，**不保证盘内有指定根，甚至不保证有精确周期 \(q\) 的根**。可用于 (D) 的事件必须只计盘内通过判支、延续上次成功历史、且满足短命中要求的根。没有证明这种事件有足够面积。


### R2 Lean（oneFiber，逐字）
import Mathlib

namespace SatelliteFiberGate
open Set

theorem oneFiber {a d y : ℝ} {g : ℝ → ℝ} (ha : a ≤ 1) (hd : 0 < d)
    (hc : ContinuousOn g (Icc a 1))
    (gap : ∀ t ∈ Icc a 1, g t < 2 * d ∨ 6 * d < g t)
    (endpoint : g 1 < 2 * d → g 1 = 0)
    (err : |y - g a| ≤ d) : y < 4 * d ↔ g 1 = 0 := by
  obtain ⟨hlo, hhi⟩ := abs_le.mp err
  have hn : 4 * d ∉ g '' Icc a 1 := by
    rintro ⟨t, ht, he⟩
    rcases gap t ht with h | h <;> linarith
  have up : Icc (g a) (g 1) ⊆ g '' Icc a 1 := intermediate_value_Icc ha hc
  have dn : Icc (g 1) (g a) ⊆ g '' Icc a 1 := intermediate_value_Icc' ha hc
  have ga := gap a ⟨le_rfl, ha⟩
  constructor
  · intro hy
    apply endpoint
    rcases gap 1 ⟨ha, le_rfl⟩ with h | h
    · exact h
    · exact (hn (up ⟨by rcases ga with h' | h' <;> linarith, by linarith⟩)).elim
  · intro he
    rcases ga with h | h
    · linarith
    · exact (hn (dn ⟨by linarith, by linarith⟩)).elim

end SatelliteFiberGate


### R12 有限阶定标（主线部分，逐字）

```decision
{"verdict":"ADVANCED","advance":"给出同一周期和角度的全部候选根共用的有限 jet 阶数，可精确判定每条卫星边；另得物理窄盘命中的面积必要条件。","closes_problem":false,"score_68_chance":"低","lean_artifacts":"M12Endpoint.lean","reason":"已标记原始头之后，中心身份可判；通过筛选的窄盘在同一历史幸存集上是否有足够条件损失，仍未知。"}
```

**主线：有限阶定标**
令 \(f_C(z)=z^2+C,\ F_p(C)=f_C^p(0)\)。对精确周期 \(p\) 的根 \(r\)，记 \(h_r:\mathbb D\to H_r\) 为其分量的逆乘数映射，\(h_r(0)=r\)。本轮新增的是：**不预知子中心或其内盘，仅从候选根的有限 jet 算出连接端点。**

作
\[
R(C,X)=\operatorname{Res}_z(f_C^p(z)-z,(f_C^p)'(z)-X)=\sum R_{jk}C^jX^k .
\]
对指定单位根 \(\xi\)，分解 \(R(C,\xi)=A\prod_{i=1}^d(C-a_i)\)，保留重数。它不恒零：\(C=10\) 时模不超过 1 的点均逃逸，故周期乘数模大于 1。取有理 \(e>0\) 使不同根值间距 \(>4e\)。令 \(L=\sum_{j,k}k|R_{jk}|2^j\)，选有理 \(0<s<1\) 和整数 \(N\) 使
\[
L(1-s)<|A|e^d,\qquad 2s^{N+1}/(1-s)<e .
\]

在连通集 \(|X|<1,\ |X-\xi|\le1-s\) 上取 \(C=h_r(X)\)。由 \(R(C,X)=0,\ |C|\le2\) 得
\[
\min_i|C-a_i|^d\le |R(C,\xi)/A|\le L|X-\xi|/|A|<e^d .
\]
故整片像只进一个 \(e\)-盘，且当 \(X\to\xi\) 时趋向其中心 \(a(r,\xi)\)。因 \(h_r\) 的 Taylor 系数模均 \(\le2\)，在 \(s\xi\) 求 \(N\) 阶截断，距截断值 \(<2e\) 的唯一**不同根值**就是该端点。系数可在 \((C,z)=(r,0)\) 逐阶解周期方程和乘数方程：前者对 \(z\) 的导数为 \(-1\)，消去 \(z\) 后乘数是局部坐标。阶数 \(N\) 只依赖 \((p,\xi)\)。

由二次族卫星分岔唯一性，已标记母中心 \(b\)（周期 \(p\)）的既约 \(k/q\) 子中心，恰是精确周期 \(pq\) 且满足
\[
a(r,1)=a(b,\exp(2\pi i k/q))
\]
的根，其中 \(q>1\)。逐边即可识别有限后缀，无须先假设候选根是卫星。身份确定后，命中仍须检验 \(c\in\overline B(r,1/P_n)\)。

**面积筛**
同一 jet 给出 \(b_r=|h'_r(0)|\)。面积公式给 \(\pi b_r^2\le\mu(H_r)\)；各分量不交且在半径 2 的盘内，故 \(\sum_r b_r^2\le4\)。固定整数 \(M\ge1\)，若物理命中且 \(P_nb_r\ge1/M\)，则 \(c\in\overline B(r,Mb_r)\)，这些盘按互异中心求和总面积有限。因此平面几乎处处，**沿任何互异中心的无限物理命中，必有 \(P_nb_r\to0\)**。这是对 D 可用根族的限制，不是损失下界。


### R12 Lean（m12_endpoint_cert，逐字）
import Mathlib
open scoped BigOperators

theorem m12_endpoint_cert {ι X : Type*} [MetricSpace X]
    (s : Finset ι) (a : ι → X) {x j b : X} {e : ℝ}
    (he : 0 ≤ e) (hj : dist x j < e) (hb : dist j b < 2 * e)
    (sep : ∀ i ∈ s, a i ≠ b → 4 * e ≤ dist (a i) b)
    (h : (∏ i ∈ s, dist x (a i)) < e ^ s.card) : dist x b < e := by
  classical
  by_contra! hn
  have H : (∏ _i ∈ s, e) ≤ ∏ i ∈ s, dist x (a i) := by
    apply Finset.prod_le_prod (fun _ _ => he)
    intro i hi
    by_cases eqb : a i = b
    · simpa only [eqb] using hn
    · have ht := dist_triangle (a i) x j
      rw [dist_comm (a i) x] at ht
      linarith only [hj, hb, ht, sep i hi eqb, dist_triangle (a i) j b]
  exact (not_le_of_gt h) (by simpa using H)


### 伴随引理的证明骨架（来自你第4轮评估原文，逐字）

伴随引理的**归约部分**：Gleason 多项式根单重，部分分式给出 1/F_q(c) = Σᵢ 1/(F_q'(cᵢ)(c−cᵢ))，所以 dist(c, Z(F_q)) ≤ |F_q(c)|·Σᵢ 1/|F_q'(cᵢ)|；再用 Cauchy–Schwarz 和面积界 Σ|ψ'|² ≤ 4，把问题化到残差和的上界。最后一步需要 T_m 的精确表达式，要从前一轮原文拿；
- §6 形式化一节的模板，包括公理清单和"未形式化部分"逐条列表的格式。

如果你把前几轮的证明原文和 Lean 文件贴进来，我能把 §3–§5 补成完整初稿。实验数据需要实际运行，我没法凭空写出来。

### 完整论文的规模估计
| 版本 | 页数（amsart） | 英文字数 | 参考文献 |
|---|---|---|---|
| arXiv note | 10–15 页 | 约 4,000–6,000 | 15–20 篇 |
| 期刊短文 | 18–25 页 | 约 7,000–10,000 | 25–35 篇 |

期刊版各节篇幅大致如下：
- §1 引言：2–3 页
- §2 预备：2–3 页
- §3 伴随引理：3–4 页
- §4 证书与主定理：4–6 页
- §5 距离界与锐化：2–3 页
- §6 算法与实验：3–4 页，附数值表
- §7 形式化：2 页
- §8 局限性：0.5 页
- 附录：数值表、代码链接、Lean 定理名对照表

---

## 问题 3：署名

### 专业意见：作者栏只写 DiSi Zhu，AI 不列为作者
现行主流规范都明确，AI 工具不能当作者：
- **arXiv** 的政策：生成式 AI 工具不应列为作者，作者对全文内容负全责，并应披露对 AI 的实质性使用。
- **COPE**（出版伦理委员会）的立场声明、**ICMJE** 2023 年的更新、**Springer Nature**、**Elsevier**、**Science** 系期刊的规定都相同：AI 不满足作者资格，因为它无法承担责任、无法对质疑作出回应、无法签署版权或许可协议

### 查重结论（来自你自己的评估）
- Lau–Schleicher (arXiv:math/9411238): 带角内部地址区分双曲分量(Thm 3.9)，但方向从参数构造地址，
  无"代数候选无路径判子支"程序 → A 的显式证书保留为 N 候选。
- Levin 乘数论文 (arXiv:math/0702011): Thm1 limb 界 diam≤A·4ⁿ/p；§3.2 式(10) 是 ρ'/ρ 恒等式，
  非伴随引理中间恒等式。伴随引理暂为 N 候选。
- Levin Fund.Math.171 (2002): 全文在线不可得，研究 ∑1/(fⁿ)'(c)，最可能先占伴随引理 → 不主张优先权。
- Basu–Pollack–Roy roadmap: 书，未核对；只主张显式证书这一形式差别。

### 学术定位（保持口径）
硕士毕业论文中上档；锐化+实验后约博士论文一章。arXiv note 10–15页现实；期刊短文缺锐化N/实验/完整纸面证明。
