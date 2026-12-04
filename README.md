# Explicit Path-Free Certificates for Satellite Centers — with a Residue–Distance Bound and a Lean Formalization

**中英双语项目仓库 / Bilingual project repository**

> 状态说明（2026-12-04）：本仓库收录一份**硕士论文初稿**。英文正文的 §1–§6 已完成；
> 收尾章节（§7 形式化、§8 局限、结论、参考文献、AI-use 声明、附录）与完整中文版**尚在撰写中**。
> 论文由 GPT、Claude、DiSi Zhu 署名，采用人机协作流程完成；详见下方"贡献与诚信声明"。
>
> Status (2026-12-04): This repository hosts a **master's thesis draft**. English §1–§6 are complete;
> the closing sections (§7 Formalization, §8 Limitations, conclusion, references, AI-use declaration,
> appendix) and the full Chinese version are **still being written**. The thesis is credited to
> GPT, Claude, and DiSi Zhu, produced in a human–AI collaborative pipeline; see "Contributions and
> integrity statement" below.

---

## 这是什么 / What this is

本项目研究一个复动力学中的具体问题：**给定双曲分量的一个候选代数中心，如何用有限、预先确定阶数的
代数数据，判定它是否是指定卫星子分支（satellite sub-component）的中心**，而不必追踪分岔路径。
另附一个关于 Gleason 多项式的**残差–距离界**（residue–distance bound），以及两个收尾引理的 Lean 形式化。

This project studies a concrete problem in complex dynamics: **given a candidate algebraic center of a
hyperbolic component, decide — using finite, a priori bounded-order algebraic data — whether it is the
center of a specified satellite sub-component, without tracking a bifurcation path.** It also includes a
**residue–distance bound** for Gleason polynomials and a Lean formalization of two closing lemmas.

### 核心结果 / Main results

- **定理 A（显式无路径证书）**：设父中心为 $a$（周期 $p$）、$\zeta$ 为指定内角对应的本原 $k$ 次单位根、
  $r$ 为周期 $q=pk$ 的候选根。截断阶 $N$ 只依赖 $(p,\zeta)$ 时，
  $$r=z_u \iff |S_a^N(\zeta\sigma)-S_r^N(\sigma^k)|<4d,$$
  接受值 $<3d$、拒绝值 $>5d$，中间有间隙。$/$
  **Theorem A (explicit path-free certificate):** with parent center $a$ (period $p$), $\zeta$ a primitive
  $k$-th root of unity for the internal angle, and $r$ a candidate root of period $q=pk$, when the
  truncation order $N$ depends only on $(p,\zeta)$, $\,r=z_u \iff |S_a^N(\zeta\sigma)-S_r^N(\sigma^k)|<4d$,$
  with accept $<3d$, reject $>5d$, and a gap in between.

- **定理 B（伴随引理 / 残差–距离界）**：$\operatorname{dist}(c,Z(F_q))\le 2^{(5q-1)/2}|F_q(c)|$。$/$
  **Theorem B (adjoint lemma / residue–distance bound):** $\operatorname{dist}(c,Z(F_q))\le 2^{(5q-1)/2}|F_q(c)|$.

- **Lean 形式化**：`SatelliteFiberGate.oneFiber`（介值 + 间隔判别）与 `m12_endpoint_cert`（乘积分离）。
  Lean 4.33.1 + Mathlib，`#print axioms` 仅出现 `propext / Classical.choice / Quot.sound`。
  **注意**：只有收尾引理被形式化；主定理、乘数映射双全纯、卫星唯一性等为纸面论证或直接引用。
  $/$ **Lean formalization:** `SatelliteFiberGate.oneFiber` (IVT + gap) and `m12_endpoint_cert`
  (product separation). Lean 4.33.1 + Mathlib; `#print axioms` shows only `propext / Classical.choice /
  Quot.sound`. **Caveat:** only the closing lemmas are formalized; the main theorem and the cited
  complex-dynamics facts are informal or quoted.

---

## 仓库结构 / Repository layout

| 路径 / Path | 内容 / Content |
|---|---|
| `en/main.tex` | 英文论文正文（amsart，§1–§6 完成）/ English thesis (amsart, §1–§6 complete) |
| `zh/` | 中文版（撰写中）/ Chinese version (in progress) |
| `lean/` | 已编译验证的 Lean 4 源码 / verified Lean 4 sources |
| `materials/` | 查重摘录、学术定位与署名意见、写作材料 / novelty check, level & authorship notes, writing materials |

---

## 贡献与诚信声明 / Contributions and integrity statement

- **可判定性本身是已知结果**（经带角内部地址，Lau–Schleicher），本文不主张这一层的新意。$/$
  **Decidability itself is known** (via angled internal addresses, Lau–Schleicher); no novelty is claimed there.
- **显式无路径证书与残差–距离界为候选结果**，已做部分文献查重但**未主张优先权**；措辞为
  "We have not found this identity stated in this form ... we make no claim of priority."。
- **Novelty status:** the explicit certificate and residue–distance bound are candidates; partial
  literature comparison was done, but **no priority is claimed**.
- 署名 GPT、Claude、DiSi Zhu 由用户指定；AI 生成内容的作者资格在部分期刊/arXiv 政策下受限，
  详见 `materials/academic_level_and_authorship.md`。$/$
  The three-way credit (GPT, Claude, DiSi Zhu) was specified by the user; AI authorship is restricted by
  some journals/arXiv policies — see `materials/academic_level_and_authorship.md`.

**分工 / Division of labour:** GPT 提出卫星证书与端点变体、推导伴随引理、写 Lean 源码；
Claude 做新颖性评估、查重、论文结构与写作；DiSi Zhu 主导流程、编译验证、抓取文献、组织仓库。
$/$ *GPT proposed the satellite certificate and endpoint variant, derived the adjoint lemma, and wrote the
Lean source; Claude assessed novelty, performed literature comparison, and structured/wrote the thesis;
DiSi Zhu directed the workflow, compiled and verified the Lean files, fetched the literature, and
organized the repository.*

---

## 复现 / Reproduction

```bash
# Lean 4.33.1 + Mathlib；用 LEAN_PATH 指向 .lake/build/lib/lean
lean lean/SatelliteFiberGate.lean
lean lean/m12_endpoint_cert.lean
# PDF: pdflatex en/main.tex  （收尾章节完成后）
```
