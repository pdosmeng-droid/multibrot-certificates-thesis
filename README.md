# Explicit Path-Free Certificates for Satellite Centers — with a Residue–Distance Bound and a Lean Formalization

**中英双语项目仓库 / Bilingual project repository**

> 状态（2026-12-05）：**中英文论文全文完成，并经 Gemini 全文终审与修订。**
> Gemini 通道恢复后，对英文稿 9 段、中文稿 6 段逐段终审（合计 106 条问题），已落地全部确定性修订：
> 常数比值 `2^{5/2}`→`2^{7/2}`、残次公式、未定义引用键、卫星唯一性陈述、英美拼写统一、
> 诚信边界措辞、AI 署名责任声明、版本号、Unicode 编译配置等；完整审改报告见 `materials/review_*.md`。
> 主定理形式化由骨架强化为完整判定证书 `MainTheoremCertificate.lean`（判据 + 接受/拒绝边际 +
> 精确距离转移 + 包络判定，5 项结论），已加入附录 A。全部 7 份 Lean 编译通过、公理干净。
>
> Status (2026-12-05): **Both theses complete and fully reviewed by Gemini.** After the relay
> recovered, Gemini reviewed the English text in 9 segments and the Chinese in 6 (106 findings total);
> all deterministic fixes have been applied. The main theorem was strengthened from a skeleton into a
> full decision certificate (`MainTheoremCertificate.lean`, 5 conclusions), now listed in Appendix A.
> All 7 Lean files compile with clean axioms. Review reports: `materials/review_*.md`.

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

- **Lean 形式化（7 份，均已编译、公理干净）**：
  - `SatelliteFiberGate.lean` — `oneFiber`：介值 + 间隔判别（含 3d/5d 分离）
  - `MainTheoremSkeleton.lean` — 主定理骨架：`‖S a N ζσ − S r N σk‖ < 4d ↔ identity`
  - `MainTheoremCertificate.lean` — **主定理完整判定证书（强化版）**：五项结论
    （判据等价、接受边际 `identity→<3d`、拒绝边际 `¬identity→>5d`、精确距离的两个转移、包络判定）
  - `m12_endpoint_cert.lean` — 乘积分离
  - `multibrot_r1_h2_limb_tube.lean` — `groupedLimsup`：limsup 零测分组
  - `multibrot_r1_neutral_window.lean` — `rootWindow`：中性周期根定位
  - `gemini_porosity.lean` — `null_of_porous`：多孔性推出零测
  - Lean 4.33.1 + Mathlib；`#print axioms` 仅 `propext / Classical.choice / Quot.sound`，
    无 `sorry / axiom / admit / native_decide`。
  - **诚实边界**：证书里的解析前提（乘数映射双全纯、卫星唯一性、根分离、截断误差界）是抽象假设，
    未形式化；形式化的是从这些假设到判据与边际的完整逻辑链。
  $/$ **Lean formalizations (7 files, all compiled, clean axioms)** including the **full main-theorem
  decision certificate** (5 conclusions). Analytic premises remain abstract hypotheses; the logical
  chain from them to the criterion and margins is formalized.

---

## 仓库结构 / Repository layout

| 路径 / Path | 内容 / Content |
|---|---|
| `en/main.tex` | 英文论文全文（amsart，§1–§8 + 附录）/ full English thesis |
| `zh/main_zh.tex` | 中文论文全文（ctex，完整对应翻译）/ full Chinese thesis |
| `lean/` | 7 份已编译验证的 Lean 4 源码（含完整主定理证书）/ 7 verified Lean 4 sources (incl. full main-theorem certificate) |
| `materials/` | 查重摘录、学术定位与署名意见、写作材料、Gemini 全文终审报告 / novelty check, authorship notes, writing materials, Gemini full review reports |

---

## 贡献与诚信声明 / Contributions and integrity statement

- **可判定性本身是已知结果**（经带角内部地址，Lau–Schleicher），本文不主张这一层的新意。$/$
  **Decidability itself is known** (via angled internal addresses, Lau–Schleicher); no novelty claimed there.
- **显式无路径证书与残差–距离界为候选结果**，已做部分文献查重但**未主张优先权**；
  措辞为 "We have not found this identity stated in this form ... we make no claim of priority."
  Levin（Fund. Math. 171, 2002）全文未能获取，是唯一未消除的查重空白。
- 署名 GPT、Claude、Gemini、DiSi Zhu 由用户指定；AI 生成内容的作者资格在部分期刊/arXiv 政策下受限，
  详见 `materials/academic_level_and_authorship.md`。$/$
  The four-way credit was specified by the user; AI authorship is restricted by some venues.

**署名与分工 / Authorship and division of labour:**

| 署名方 / Party | 角色 / Role | 具体贡献 / Specific contributions |
|---|---|---|
| **DiSi Zhu** | 作者、项目负责人（唯一承担责任的人类作者）/ Author and principal investigator (the sole accountable human author) | 发起并主持项目，确定分工与署名；通过自动化运行程序执行 Lean 编译与文献检索；对最终内容（全部数学论断、引证准确性、新颖性评估）负全责。/ Initiated and directed the project, fixed the division of labour and authorship, operated compilation and literature retrieval via an automated runner, and takes full responsibility for the final content (all mathematical claims, citation accuracy, novelty assessments). |
| **GPT** | 数学研究与论文撰写 / Mathematical research and paper authoring | 提出卫星证书（定理 A）及其端点变体，推导伴随引理与留数–距离界（定理 B），编写 Lean 4 源码（含主定理完整判定证书）；在 Gemini 通道故障期间完成论文后续写作。主要模型 `gpt-6.2-astra`（`xhigh`）。/ Proposed the satellite certificate (Theorem A) and its endpoint variant, derived the adjoint lemma and the residue–distance bound (Theorem B), wrote the Lean 4 sources (including the full main-theorem decision certificate), and completed later writing during the Gemini relay outage. Primary model `gpt-6.2-astra` (`xhigh`). |
| **Claude** | 独立专家终审 / Independent expert final review | 以复动力方向专家、研究生毕业论文答辩标准，对论文核心数学结果及研究档案作分块终审、全文终审与全仓库终审定稿（共 44 条意见，含数学严谨性、诚信边界与体例），对 GPT/Gemini 的抗辩作裁决；意见由 GPT 逐条改善落地。主要模型 `claude-opus-5-5-thinking`（`xhigh`）。/ As a complex-dynamics expert at a graduate-thesis defense standard, performed block-wise, full-text and whole-repository final reviews of the core results (44 findings on rigor, integrity and style), adjudicated GPT/Gemini contests, with all fixes implemented by GPT. Primary model `claude-opus-5-5-thinking` (`xhigh`). |
| **Gemini** | 独立复核、新颖性评估与写作 / Independent verification, novelty assessment and writing | 对照文献评估新颖性、查重、界定论断范围、纠正前后稿不一致，起草论文正文，并对英文稿 9 段、中文稿 6 段作全文终审修订（合计 106 条）。主要模型 `gemini-4-neon` / `gemini-3.1-pro-preview` / `gemini-4-hydrogen`（Max / `xhigh`）。/ Assessed novelty against the literature, checked overlap, scoped the claims, corrected cross-draft inconsistencies, drafted the thesis text, and ran a full-text final review (9 English + 6 Chinese segments, 106 findings). Primary models `gemini-4-neon` / `gemini-3.1-pro-preview` / `gemini-4-hydrogen` (Max / `xhigh`). |

---

## 复现 / Reproduction

```bash
# Lean 4.33.1 + Mathlib；用 LEAN_PATH 指向 .lake/build/lib/lean
lean lean/SatelliteFiberGate.lean
lean lean/MainTheoremSkeleton.lean
lean lean/m12_endpoint_cert.lean
# PDF（附录 verbatim 含 Unicode，须用 XeLaTeX/LuaLaTeX）:
xelatex en/main.tex
xelatex zh/main_zh.tex
```
