# Explicit Path-Free Certificates for Satellite Centers — with a Residue–Distance Bound and a Lean Formalization

**中英双语项目仓库 / Bilingual project repository**

> 状态（2026-12-05）：**中英文论文全文均已完成**。
> 英文版 §1–§8 + 结论 + 参考文献 + AI-use 声明 + 附录（含 6 份 Lean 源码清单），中文版为完整对应翻译。
> 主定理的 Lean 形式化骨架 `MainTheoremSkeleton.lean` 已补齐并通过编译验收。
> 论文由 GPT、Claude、DiSi Zhu 署名；Claude 通道故障期间由 GPT 完成后续写作，待其恢复后再审改。
>
> Status (2026-12-05): **Both the English and Chinese theses are complete.** English §1–§8 plus
> conclusion, references, AI-use declaration and appendices (6 Lean source listings); the Chinese
> version is a full translation. The main theorem's Lean skeleton (`MainTheoremSkeleton.lean`) has
> been added and verified. The thesis is credited to GPT, Claude, and DiSi Zhu; GPT completed the
> later sections while the Claude relay was down, pending Claude's review once it recovers.

---

## 这是什么 / What this is

复动力学中的一个具体问题：**给定双曲分量的一个候选代数中心，如何用有限、预先确定阶数的代数数据，
判定它是否是指定卫星子分支（satellite sub-component）的中心**，而不必追踪分岔路径。
另附 Gleason 多项式的**残差–距离界**（residue–distance bound），以及配套 Lean 形式化。

This project studies: **given a candidate algebraic center of a hyperbolic component, decide — using
finite, a priori bounded-order algebraic data — whether it is the center of a specified satellite
sub-component, without tracking a bifurcation path.** It also includes a **residue–distance bound**
for Gleason polynomials and accompanying Lean formalizations.

### 核心结果 / Main results

- **定理 A（显式无路径证书）**：给定父中心 $a$（周期 $p$）、指定内角对应的本原 $k$ 次单位根 $\zeta$、
  周期 $q=pk$ 的候选根 $r$，当截断阶 $N$ 只依赖 $(p,\zeta)$ 时：
  $$r=z_u \iff |S_a^N(\zeta\sigma)-S_r^N(\sigma^k)|<4d,$$
  接受值 $<3d$、拒绝值 $>5d$，中间有间隙。$/$
  **Theorem A:** with parent center $a$ (period $p$), $\zeta$ a primitive $k$-th root of unity, and
  $r$ a candidate root of period $q=pk$: $r=z_u \iff |S_a^N(\zeta\sigma)-S_r^N(\sigma^k)|<4d$,
  accept $<3d$, reject $>5d$, with a gap.

- **定理 B（伴随引理 / 残差–距离界）**：$\operatorname{dist}(c,Z(F_q))\le 2^{(5q-1)/2}|F_q(c)|$。$/$
  **Theorem B (adjoint lemma):** $\operatorname{dist}(c,Z(F_q))\le 2^{(5q-1)/2}|F_q(c)|$.

- **Lean 形式化（6 份，均已编译、公理干净）**：
  - `SatelliteFiberGate.lean` — `oneFiber`：介值 + 间隔判别（含 3d/5d 分离）
  - `MainTheoremSkeleton.lean` — **主定理骨架**：`‖S a N ζσ − S r N σk‖ < 4d ↔ identity`
    （在连续性、gap、截断误差、端点刻画等抽象假设下严格推出 Theorem A 的判据等价）
  - `m12_endpoint_cert.lean` — 乘积分离
  - `multibrot_r1_h2_limb_tube.lean` — `groupedLimsup`：limsup 零测分组
  - `multibrot_r1_neutral_window.lean` — `rootWindow`：中性周期根定位
  - `claude_porosity.lean`（见 materials） — `null_of_porous`：多孔性推出零测
  - Lean 4.33.1 + Mathlib；`#print axioms` 仅 `propext / Classical.choice / Quot.sound`，
    无 `sorry / axiom / admit / native_decide`。
  - **诚实边界**：主定理骨架里解析前提（乘数映射双全纯、Taylor 系数、根分离）是抽象假设，未形式化。
  $/$ **Lean formalizations (6 files, all compiled, clean axioms)** including the **main-theorem
  skeleton**. Analytic premises are abstract assumptions, not formalized.

---

## 仓库结构 / Repository layout

| 路径 / Path | 内容 / Content |
|---|---|
| `en/main.tex` | 英文论文全文（amsart，§1–§8 + 附录）/ full English thesis |
| `zh/main_zh.tex` | 中文论文全文（ctex，完整对应翻译）/ full Chinese thesis |
| `lean/` | 6 份已编译验证的 Lean 4 源码 / 6 verified Lean 4 sources |
| `materials/` | 查重摘录、学术定位与署名意见、写作材料、续写脚本 / novelty check, authorship notes, writing materials |

---

## 贡献与诚信声明 / Contributions and integrity statement

- **可判定性本身是已知结果**（经带角内部地址，Lau–Schleicher），本文不主张这一层的新意。$/$
  **Decidability itself is known** (via angled internal addresses, Lau–Schleicher); no novelty claimed there.
- **显式无路径证书与残差–距离界为候选结果**，已做部分文献查重但**未主张优先权**；
  措辞为 "We have not found this identity stated in this form ... we make no claim of priority."
  Levin（Fund. Math. 171, 2002）全文未能获取，是唯一未消除的查重空白。
- 署名 GPT、Claude、DiSi Zhu 由用户指定；AI 生成内容的作者资格在部分期刊/arXiv 政策下受限，
  详见 `materials/academic_level_and_authorship.md`。$/$
  The three-way credit was specified by the user; AI authorship is restricted by some venues.

**分工 / Division of labour:** GPT 提出卫星证书与端点变体、推导伴随引理、写 Lean 源码（含主定理骨架），
并在 Claude 通道故障期间完成论文后续写作；Claude 做新颖性评估、查重、论文结构与写作；
DiSi Zhu 主导流程、编译验证、抓取文献、组织仓库。$/$
*GPT proposed the certificate and endpoint variant, derived the adjoint lemma, wrote the Lean sources
(including the main-theorem skeleton), and completed the later writing during the Claude relay outage;
Claude assessed novelty, performed literature comparison, and structured/wrote the thesis;
DiSi Zhu directed the workflow, compiled and verified Lean, fetched literature, and organized the repository.*

---

## 复现 / Reproduction

```bash
# Lean 4.33.1 + Mathlib；用 LEAN_PATH 指向 .lake/build/lib/lean
lean lean/SatelliteFiberGate.lean
lean lean/MainTheoremSkeleton.lean
lean lean/m12_endpoint_cert.lean
# PDF（需 pdflatex + ctex 中文支持）:
pdflatex en/main.tex
xelatex zh/main_zh.tex
```
