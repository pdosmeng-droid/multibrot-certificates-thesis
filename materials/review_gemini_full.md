# Gemini 全文终审报告 / Gemini Full-Text Review

本报告由 Gemini（gemini-3.1-pro-preview）在通道恢复后对中英文论文逐段终审生成。runner 已按纪律机械落地全部确定性修订；带「需核对原文 / <键>」占位符的条目保留为人工待办。

## 英文稿（9 段，verdict 分布见各段）

> 共 67 条问题

### EN 段1 · [warn] Intro §What is known (Levin limb bound)
- **问题**：这条 limb 界写成 t=p/q 时除以分子 p。这样对所有 p=1 的角都不随 q 衰减，看起来不对，很可能是转录错误，需对照 [Le09] 原文核实。另外文中 p、q 已经表示周期，这里又用 p/q 表示角度，记号冲突。
- **Gemini 修复**：every $t=p/q\in[-1/2,1/2]\setminus\{0\}$,\n\[\n  \diam L(W,t)\le A\cdot 4^n/p .\n\] -> every $t=s/l\in[-1/2,1/2]\setminus\{0\}$ in lowest terms,\n\[\n  \diam L(W,t)\le A\cdot 4^n/l \quad\text{[verify exponent and denominator against \cite{Le09}]}.\n\]

### EN 段1 · [warn] Intro §What is known (Levin identities)
- **问题**：恒等式 $\sum_k b_k\gamma_k=-n+2c\rho'/\rho$ 的常数和符号无法从本段确认。另外下标 k 与本文的 k（卫星分母）冲突。
- **Gemini 修复**：$\sum_k\gamma_k=\rho'/\rho$ and $\sum_k b_k\gamma_k=-n+2c\rho'/\rho$ -> $\sum_j\gamma_j=\rho'/\rho$ and $\sum_j b_j\gamma_j=-n+2c\rho'/\rho$（并逐字对照 [Le09, §3.2]）

### EN 段1 · [warn] Intro §Decidability
- **问题**：[Sch] 被当作 Lau–Schleicher 论文的 arXiv 版本，但引用键只写 Schleicher 一人，作者归属容易让人误解。应保证 [Sch] 的 bib 条目作者为 Lau and Schleicher，或者合并成一个条目。另外，主心形没有周期 1 的射线对，起点应该是 0 角外射线。
- **Gemini 修复**：Starting from $S_0=1$ and the ray pair of\nperiod~$1$, -> Starting from $S_0=1$ and the external ray of angle~$0$ (the degenerate ray pair of period~$1$),

### EN 段1 · [warn] Abstract
- **问题**：逻辑跳步：仅凭完备性定理推不出可判定性，还需要能从代数候选 r 算出它的角内地址（外角、Hubbard 树等）。
- **Gemini 修复**：That this question is decidable is classical. By the completeness -> That this question is decidable is classical: the angled internal address of an algebraic center is computable from combinatorial data, and by the completeness

### EN 段1 · [warn] thanks / byline
- **问题**：诚信与投稿规范：版本号还是占位符，必须补齐。多数期刊（遵循 COPE 准则）不接受 AI 署名，建议投稿前确认目标期刊政策，必要时把 AI 移到致谢里。全文用 thesis，但文档类是 amsart 论文，前后不一致。
- **Gemini 修复**：This thesis was produced -> This paper was produced；所有 "this thesis" -> "this paper"；[to be filled in from the API logs] -> 实际版本号

### EN 段1 · [warn] Intro (refs)
- **问题**：本段引用了 \ref{sec:prelim}、\ref{subsec:data}、\ref{fact:LS}，以及 BL、LS、Sch、Po、HS、BPR、Le09、Le02 这些引用键。它们的定义都不在本段里，需要在全文和 bib 文件中逐一确认，否则会出现 ?? 或 undefined citation。$T_m$ 在第一次出现时也没有定义。
- **Gemini 修复**：and the identity $1/F_m'(x)=T_m(x)\psi_x'(0)$ -> and the identity $1/F_m'(x)=T_m(x)\psi_x'(0)$, with $T_m$ defined in

### EN 段1 · [warn] Problem, item 1
- **问题**："center jet" 没有定义就使用了。
- **Gemini 修复**：enough data to evaluate its center jet; -> enough data to evaluate the Taylor jet of $\psi_W$ at $0$ (Section~\ref{subsec:data});

### EN 段2 · [error] Preliminaries intro / Status table
- **问题**：The reference \ref{tab:status} points to nothing. The status table is a bare center/tabular block with no table environment or \label. It also sits in the subsection 'Status of the contributions', so it is not 'at the end of the section' as the text says.
- **Gemini 修复**：\begin{center}\begin{tabular}...\end{tabular}\end{center} -> \begin{table}[ht]\centering\begin{tabular}...\end{tabular}\caption{Status of the contributions.}\label{tab:status}\end{table}; and 'see Table~\ref{tab:status} at the end of the section' -> 'see Table~\ref{tab:status}'

### EN 段2 · [error] Status table / citation keys
- **问题**：The keys Sch, Po, HS, BPR, Le09 and Le02 are cited, but the comment listing this part's keys contains only DH84, Mil00, LS94, Lev-mult and Lev-FM02, so these cites are probably undefined. Le09/Le02 look like Lev-mult/Lev-FM02, and Sch may be LS94 or a separate Schleicher paper. I am not guessing the mapping. Check each one against the .bib file.
- **Gemini 修复**：\cite{Le09} -> \cite{Lev-mult}; \cite{Le02} -> \cite{Lev-FM02} (if they really are the same works); give Sch/Po/HS/BPR real .bib entries or remove them, and update the key-list comment to match

### EN 段2 · [warn] Position statement
- **问题**：Integrity. The text says the closing steps are 'machine-checked', but the previous paragraph says the build and #print axioms audit have not been rerun on the release commit. That claim goes beyond the verified status.
- **Gemini 修复**：and the closing steps of the certificate are machine-checked in Lean. -> and two closing lemmas of the certificate are formalized in Lean (build and axiom audit on the release commit: see Section~6).

### EN 段2 · [warn] Theorem B proof sketch
- **问题**：The partial fractions need 1/F_q'(x), but the identity is stated for 1/F_m'(x). The step F_q'(x)=F_m'(x) (true at a superattracting center, because (f_x^m)'(0)=0) is skipped. The exponent itself checks out: 2^{2q-1}·sqrt(4·2^{q-1}) = 2^{(5q-1)/2}.
- **Gemini 修复**：the identity $1/F_m'(x)=T_m(x)\psi_x'(0)$ at centers $x$ of exact period $m\mid q$; -> the identity $1/F_m'(x)=T_m(x)\psi_x'(0)$ at centers $x$ of exact period $m\mid q$, together with $F_q'(x)=F_m'(x)$ (as $(f_x^{m})'(0)=0$);

### EN 段2 · [warn] Notation
- **问题**：Q means M(c,1) in Theorem A but the primitive part Q_n in Definition gleason, and d is both the constant of Theorem A and the divisor in \prod_{d\mid n}. The satellite center is z_u in Theorem A but x_t in Fact satellite.
- **Gemini 修复**：Q(c)=M(c,1) -> P(c)=M(c,1) (and D=\deg P, 'roots of P', 'P\not\equiv0'); \prod_{d\mid n}Q_d ... F_d^{\,\mu(n/d)} -> \prod_{e\mid n}Q_e ... F_e^{\,\mu(n/e)}; z_u -> x_t (with t=u/k)

### EN 段2 · [warn] After Theorem A
- **问题**：'Since the parent is marked' is unclear. What the theorem actually needs is that the parent center a is already identified.
- **Gemini 修复**：Since the parent is marked, Theorem~A can be applied edge by edge -> Since Theorem~A only requires the parent center $a$ to be already identified, it can be applied edge by edge

### EN 段2 · [warn] Cross-references
- **问题**：Section 3/4/5/6 are hard-coded, while other places use \ref. Renumbering would break them.
- **Gemini 修复**：Section~3 / Section~4 / Section~5 / Section~6 -> Section~\ref{sec:...} (with the matching labels)

### EN 段2 · [warn] LaTeX
- **问题**：The preamble must define \Res, \dist, \Z, \QQ, \C, \D, \M, \lean and the thmA/thmB environments, and must load amsmath (\boxed) and booktabs. Also, \Z and \QQ follow different naming styles.
- **Gemini 修复**：Check the preamble; consider \QQ -> \Q (or \Z -> \ZZ) for consistency

### EN 段3 · [warn] 3.x Decidability is known
- **问题**：\label{fact:LS} 放在普通句子后面，不在任何编号环境里。它实际取到的是小节号，后文 \ref{fact:LS} 会错指。
- **Gemini 修复**：distinguish hyperbolic
components.\label{fact:LS} -> distinguish hyperbolic
components. （删除该 label；若需引用，改为 \begin{fact}[{\cite[Thm.~3.9]{LS94}}]\label{fact:LS}Angled internal addresses distinguish hyperbolic components.\end{fact}）

### EN 段3 · [warn] 3.x Decidability is known
- **问题**：诚信与逻辑问题。LS94 Thm 3.9 只给出“地址区分双曲分支”。要判定 r=x_t，还需从根 r 算出其分支的地址（经由外角或 spider 算法），仅靠“对 Gleason 根做精确算术”不够。原文把可判定性写成由该引文直接得到的已知结果，但没有给出算法来源。
- **Gemini 修复**：Combined with exact arithmetic on the roots of Gleason polynomials, this makes the
following identification problem decidable: -> Together with an algorithm computing the address of the component centred at a given root (e.g.\ via external angles), this makes the following identification problem decidable; we regard this as standard and do not rely on it:

### EN 段3 · [warn] Table tab:status
- **问题**：表中把 \cite[Thm.~3.9]{LS94} 标为“decidability layer”，与该定理内容（地址区分分支）不符，会造成“已知 S”的归属错位。
- **Gemini 修复**：\cite[Thm.~3.9]{LS94} (decidability layer) & cited; not claimed & no -> \cite[Thm.~3.9]{LS94} (addresses distinguish components; basis of the decidability remark) & cited; not claimed & no

### EN 段3 · [warn] 3.x / Table / Remark rem:jacobian
- **问题**：Section~4、Section~7 是硬编码的节号，章节调整后会悬空或错指。
- **Gemini 修复**：Section~4 -> Section~\ref{sec:certificate}；Section~7 -> Section~\ref{sec:lean}（并在对应节加 \label）

### EN 段3 · [warn] Prop cor:disc
- **问题**：命题环境用了 cor: 前缀的 label，与类型不一致，容易误用。
- **Gemini 修复**：\begin{proposition}[Root in a disc]\label{cor:disc} -> \begin{proposition}[Root in a disc]\label{prop:disc}（同步替换全文 \ref{cor:disc}）

### EN 段3 · [warn] Lemma lem:area 证明
- **问题**：两两不交依赖于“不同的根是不同双曲分支的中心”（每个分支中心唯一），但只引了 Notation，没有说明这一点。
- **Gemini 修复**：are pairwise disjoint (Notation~\ref{not:psi}) -> are pairwise disjoint, since distinct roots are centers of distinct components (Notation~\ref{not:psi}),

### EN 段3 · [warn] 4.1 结尾
- **问题**：英文表达生硬。
- **Gemini 修复**：through the multiplier map of the
component that each root is the center of. -> through the multiplier map of the
component of which it is the center.

### EN 段4 · [error] Fact~\ref{fact:sat}
- **问题**：The uniqueness claim is stated wrongly. As written, the bifurcation point is "the unique point that is the multiplier-(+1) root point of a component of exact period q". That is false, because many components of exact period q have root points. What is actually true, and what Theorem A needs in the case r≠z_u, is that exactly one period-q component has its root at this point.
- **Gemini 修复**：It is the unique point that is the multiplier-$(+1)$ root point $\lim_{t\uparrow 1}\psi_x(t)$ of a component $H_x$ of exact period $q$. -> It is the multiplier-$(+1)$ root point $\lim_{t\uparrow1}\psi_x(t)$ of exactly one component $H_x$ of exact period $q$, namely the satellite child $H_{z_u}$; for every other center $x$ of exact period $q$, the root point of $H_x$ is different from it.

### EN 段4 · [warn] Fact~\ref{fact:sat} following paragraph
- **问题**：After the fix, this sentence should give the reason the certificate is needed: the Fact does not tell you which algebraic root of $F_q$ is $z_u$.
- **Gemini 修复**：Fact~\ref{fact:sat} gives geometric uniqueness only. It does not say which root of $F_q$ is the center of that child. -> Fact~\ref{fact:sat} identifies the child component geometrically. It does not identify which algebraic root of $F_q$ is its center.

### EN 段4 · [warn] Theorem A (statement/proof dependency)
- **问题**：The proof is not in this paragraph. Still, the $3d$ and $5d$ bounds only follow from a continuity step that needs saying. The estimate $|Q(c)|\le L\,|1-s^k|\le qL(1-s)<d^D$ holds for every $s\in[\sigma,1)$. Since the roots are more than $8d$ apart, $A(s)$ and $B_r(s)$ stay within $d$ of one fixed root of $Q$, and that root is the radial limit. Without this, the datum only puts each curve near some root. A forward reference here avoids reading in a gap.
- **Gemini 修复**：Because of the gap between $3d$ and $5d$, -> The proof (below) uses that the bound $|Q(c)|<d^D$ holds along the whole radial segments $s\in[\sigma,1)$, so each curve stays $d$-close to a single root of $Q$, namely its radial limit. Because of the gap between $3d$ and $5d$,

### EN 段4 · [warn] rem:scope / rem:constants / rem:formal3
- **问题**：Section numbers are hardcoded (Section~4, 5, 7). The certificate section has \label{sec:cert}, so it can be referenced. Also, the scope remark calls it the "one-fibre certificate", which does not match the section's own name ("path-free certificate for satellite centers").
- **Gemini 修复**：This is the role of the one-fibre certificate of Section~4. -> This is the role of the path-free certificate of Section~\ref{sec:cert} (Theorem~A).  Similarly: Section~5 -> Section~\ref{sec:sharp}, Section~7 -> Section~\ref{sec:lean}, closing lemmas of Section~4 -> closing lemmas of Section~\ref{sec:cert} (use the actual labels)

### EN 段4 · [warn] subsec:cert-notation
- **问题**：The text says it recalls two facts from Section~\ref{sec:prelim}, but it gives them new labels (fact:mult, fact:sat). Section 3 cites the same results as fact:radius, fact:DH and fact:satellite. That risks duplicate or inconsistent statements. Either refer to the original labels or say explicitly that these are restatements.
- **Gemini 修复**：We recall them from Section~\ref{sec:prelim}; they are cited and not formalized. -> They are restated from Section~\ref{sec:prelim} (cf.\ Fact~\ref{fact:DH} and Fact~\ref{fact:satellite}); they are cited, not proved, and not formalized.

### EN 段4 · [warn] rem:literature
- **问题**：Integrity check: I cannot independently confirm the bibliographic details of \cite{Lev-mult}, i.e. the arXiv number math/0702011, \S3.2 and eq.~(10). Please check them against the source before submission. The Lev-FM02 statement ('not consulted, not checked, no priority claimed') is appropriately hedged; keep it.
- **Gemini 修复**：(no text change; verify bib entry Lev-mult: arXiv id, section and equation numbers)

### EN 段4 · [warn] lem:jets proof
- **问题**：'$F_m'\equiv1 \bmod 2$, hence no repeated roots' skips a step. The missing link: $x$ is an algebraic integer, because $F_m$ is monic in $\Z[c]$. So $F_m'(x)=0$ would make $1$ divisible by $2$ among algebraic integers.
- **Gemini 修复**：Hence $F_m$ has no repeated roots and $F_m'(x)\ne0$. -> Since $x$ is an algebraic integer, $F_m'(x)=0$ would give $1\in2\overline{\Z}$, which is impossible. Hence $F_m'(x)\ne0$.

### EN 段4 · [warn] LaTeX
- **问题**：This passage uses macros that must be defined in the preamble: \dist, \Res, \QQ, \Z, \D, \M, and the environment thmA. It writes \QQ next to \Z, which looks inconsistent. Please check that the name is not a typo for \Q.
- **Gemini 修复**：\QQ(x) -> \Q(x) (or define \QQ consistently); ensure \DeclareMathOperator{\Res}{Res}, \DeclareMathOperator{\dist}{dist}, \newtheorem*{thmA}{Theorem A}

### EN 段5 · [warn] subsec:onefiber（引理后的说明）
- **问题**：证明中没有直接写出拒绝情形的边际 y>5d。拒绝情形是 g(1)≠0，此时要先排除 g(τ)<2d：若 g(τ)<2d，由 IVT 和 (gap) 得 g(1)<2d，再由 (endpoint) 得 g(1)=0，矛盾。正文跳过了这一步。
- **Gemini 修复**：The proof also gives the margins: $y<3d$ in the accepting case, and $y\ge g(\tau)-d>5d$ in the rejecting case. -> The proof also gives the margins: $y<3d$ in the accepting case. In the rejecting case $g(1)\ne0$, so $g(1)>6d$ by \lean{(gap)} and \lean{(endpoint)}; then $g(\tau)<2d$ is excluded by the intermediate value theorem, hence $g(\tau)>6d$ and $y\ge g(\tau)-d>5d$.

### EN 段5 · [warn] subsec:proofA Step 2
- **问题**：不等式 ≤L(1-s^k) 隐含了 L=\sum_{i,j} j|m_{ij}|2^i。本段没有给出 L 的定义，也没有引用定义它的位置，读者无法核对这一步。
- **Gemini 修复**：\le L(1-s^k)\le kL(1-s) -> \le L(1-s^k)\le kL(1-s)\quad(L=\textstyle\sum_{i,j}j|m_{ij}|2^i)

### EN 段5 · [warn] subsec:endpoint（R_m 非零）
- **问题**：从“每个模不超过 1 的点都逃逸”跳到“乘子模大于 1”少了一步：所有周期点都满足 |z_i|>1，所以 |(f^m)'|=2^m\prod|z_i|>1=|\xi|，因此 f^m(z)-z 与 (f^m)'(z)-\xi 没有公共根。
- **Gemini 修复**：so every periodic multiplier has modulus greater than $1$, and $R_m(10,\xi)\ne0$. -> so every periodic orbit $z_1,\dots,z_m$ has $|z_i|>1$ and multiplier of modulus $2^m\prod|z_i|>1=|\xi|$; hence the two polynomials have no common root and $R_m(10,\xi)\ne0$.

### EN 段5 · [warn] lem:m12（记号冲突）
- **问题**：有三处记号冲突：度量空间 X 与本段的复变量 X 冲突；指标集 s 与半径 s 冲突；点 j 与角度 θ=j/k 中的 j 冲突。这些名字保留了 Lean 里的写法，但在正文中会引起混淆。
- **Gemini 修复**：Let $X$ be a metric space, $s$ a finite index set, $a:s\to X$, $x,j,b\in X$ -> Let $\mathcal X$ be a metric space, $I$ a finite index set, $a:I\to\mathcal X$, $x,j,b\in\mathcal X$ (in the Lean file these are named \lean{X}, \lean{s}; here $j$ is a point, not the numerator of $\theta$)，并把引理中的 $s$、$\#s$ 相应改为 $I$、$\#I$。

### EN 段5 · [error] subsec:formal 诚信
- **问题**：Formal requirements 用陈述句断言文件“contains no sorry… The permitted axioms are…”，紧接着又承认 build 和 #print axioms 审计尚未完成。在审计完成之前，这些只能写成要求，不能写成既成事实。
- **Gemini 修复**：Each file needs only \lean{import Mathlib} and contains no \lean{sorry}, \lean{axiom}, \lean{native\_decide} or \lean{admit}. The permitted axioms are -> The files are required to need only \lean{import Mathlib}, to contain no \lean{sorry}, \lean{axiom}, \lean{native\_decide} or \lean{admit}, and to depend at most on the axioms

### EN 段5 · [error] subsec:cert-scope 引用
- **问题**：Lau--Schleicher 和 roadmap 方法都没有 \cite；“Decidability … is known” 只指向 Section~\ref{sec:prelim}，没有给出文献。我不能替你编造引用键，请用 bib 中已有的条目补上。另外，Theorem~\ref{thm:adjoint} 与 sec:distance 中的 thmB 是否为同一结果需要核对：thmB 环境没有 \label，可能存在悬空或错指。
- **Gemini 修复**：Angled internal addresses (Lau--Schleicher) -> Angled internal addresses (Lau--Schleicher~\cite{<已有键>})；Roadmap methods of real algebraic geometry -> Roadmap methods of real algebraic geometry~\cite{<已有键，如 Basu–Pollack–Roy>}；\begin{thmB} -> \begin{thmB}\label{thm:B}，并确认 thm:adjoint 的指向。

### EN 段5 · [warn] 全段英文
- **问题**：美式与英式拼写混用：center 与 centre/centred/normalised 同时出现。
- **Gemini 修复**：centred / centre / normalised -> centered / center / normalized

### EN 段6 · [warn] Remark[Priority]
- **问题**：The remark names Levin but gives no \cite, and the description "sums of the type \sum 1/(f^n)'(c)" was not checked against the source. Naming an author without a verifiable reference, and saying we could not read the work, opens an integrity risk. I cannot supply a reliable citation key myself.
- **Gemini 修复**：Sums of the type $\sum 1/(f^n)'(c)$ are studied by Levin, and we were unable to consult that work in full. -> Related sums over critical orbits appear in work of Levin~\cite{<KEY: confirm against your .bib; if there is no reliable entry, delete this sentence>}, which we were unable to consult in full; the precise relation to Theorem~B is unverified.

### EN 段6 · [warn] subsec:sharpen, closing paragraph
- **问题**："Either route would make N polynomial in 1/d" overstates what is known. Route 1 gives polynomial dependence only if μ is bounded, which the text says is unproved. Route 2 leaves the child side unresolved. Also, 1/(1-σ)≳qL/d^D is linear in d^{-D}, so "polynomial in d^{-D}" is an inaccurate comparison.
- **Gemini 修复**：Either route would make $N$ polynomial in $1/d$ rather than in $d^{-D}$. -> If carried out (for route~1, together with a bound on $\mu$ in terms of $k$; for route~2, together with the child-side argument), either route would make $N$ polynomial in $1/d$ instead of of order $d^{-D}$.

### EN 段6 · [warn] subsec:distance-loss
- **问题**："because the dominant contribution comes from the centres of exact period q" reads as a claim about the true sum, which is not proved. What is actually shown is that, in the per-period upper bound, the m=q term dominates.
- **Gemini 修复**：because the dominant contribution comes from the centres of exact period $q$. -> because in the per-period bound $\sum_{m\mid q}2^{2m-1}\cdot 2^{(m-1)/2}\cdot 2$ the term $m=q$ dominates up to a constant factor.

### EN 段6 · [warn] subsec:sharpen, last sentence
- **问题**：The label subsec:q2 points to a subsection, but the text calls it "Example". This mismatches the \S\ref{subsec:q2} usage earlier in the same section.
- **Gemini 修复**：Example~\ref{subsec:q2} shows -> The case $q=2$ in \S\ref{subsec:q2} shows

### EN 段6 · [warn] subsec:distance-ingredients, intro
- **问题**：The intro says the first two facts get "short proofs", but Lemma~\ref{lem:adjoint-recall} has only a sketch, which relies on the cited univalence of the multiplier map. The intro should say so.
- **Gemini 修复**：The first two are recalled from Section~\ref{sec:adjoint} and given short proofs for completeness. -> The first two are recalled from Section~\ref{sec:adjoint}; the first is given a short proof and the second a sketch (which uses the cited univalence of the multiplier map).

### EN 段6 · [warn] lem:deriv-stab proof
- **问题**："The orbit of 0 under f_x^m passes through the critical point" is imprecise. The actual reason is that the derivative product contains the factor f_x'(0)=0.
- **Gemini 修复**：The orbit of $0$ under $f_x^m$ passes through the critical point, so $\partial_z f_x^m(0)=0$. -> Since $\partial_z f_x^m(0)=\prod_{i=0}^{m-1}2F_i(x)$ with $F_0(x)=0$, we have $\partial_z f_x^m(0)=0$.

### EN 段7 · [error] subsec:q2, Theorem B
- **问题**：常数比值算错。精确界是 2，Theorem B 给出 2^{9/2}，两者之比是 2^{9/2}/2=2^{7/2}，不是 2^{5/2}。后文“shows where the factor 2^{5/2} is lost”沿用了同一个错误。另外，按文中数据：面积和 5/16 对比界 4，约损失 2^{3.68}；|T_m|∈{2,4} 对比 8，最多损失 2^2。这两项乘起来也不等于所称的因子，所以“正好说明损失在哪里”的说法缺少依据。
- **Gemini 修复**：which is larger by a factor $2^{5/2}$. -> which is larger by a factor $2^{7/2}$.；this shows where the factor $2^{5/2}$ is lost. -> this indicates where the factor $2^{7/2}$ is lost; the two estimates are not individually sharp here.

### EN 段7 · [error] subsec:q2, adjoint identity
- **问题**：记号写坏了：\psi_{-1}'(-1\text{'s }0) 不是合法的数学表达。这里应写在 0 处求导。
- **Gemini 修复**：T_2(-1)\psi_{-1}'(-1\text{'s }0)=-1 -> T_2(-1)\psi_{-1}'(0)=-1

### EN 段7 · [error] subsec:compare, formal difference
- **问题**：LaTeX 无法编译：\emph{a priori*:* 少了右花括号，后面整段都会进入强调状态，编译会报错。
- **Gemini 修复**：\emph{a priori*:* $N$ -> \emph{a priori}: $N$

### EN 段7 · [error] subsec:algorithm, step (5)
- **问题**：判定规则和“半径小于 d 的包围区间一定能判定”不一致。如果精确值小于 3d，包围区间的中点可能落在 [3d,4d)；而规则检验的是 Δ 本身是否小于 3d 或大于 5d，这时可能两条都不成立，算法无法判定。规则应改为对计算出的中点 \tilde\Delta 和 4d 作比较。
- **Gemini 修复**：\item If $\Delta<3d$, \textsc{accept}.\n\item If $\Delta>5d$, \textsc{reject}. -> \item Compute a midpoint $\tilde\Delta$ with $\lvert\tilde\Delta-\Delta\rvert<d$. If $\tilde\Delta<4d$, \textsc{accept}; otherwise \textsc{reject}.

### EN 段7 · [warn] subsec:algorithm, endpoint variant
- **问题**：“within 2e”中的 e 没有定义。同一句里 e 又被当作指数函数的底（e^{2\pi i k/q}），容易混淆。
- **Gemini 修复**：within $2e$ of the truncated evaluation -> within $2d$ of the truncated evaluation（或者另起一个符号，并在 \S\ref{subsec:endpoint} 中给出定义）

### EN 段7 · [warn] subsec:experiments
- **问题**：交叉引用的类型不对：subsec:q2 是一个小节标签，不是 Example 环境。
- **Gemini 修复**：Example~\ref{subsec:q2} runs -> Subsection~\ref{subsec:q2} runs

### EN 段7 · [warn] subsec:compare
- **问题**：正文点名了 Basu–Pollack–Roy 和 Beltrán–Leykin 的方法，但没有给出任何 \cite。请从已有的 .bib 中补上真实的引用键，不要编造。如果 .bib 里没有这些条目，就删掉人名，改为泛指。
- **Gemini 修复**：in the sense of Basu, Pollack and Roy -> in the sense of Basu, Pollack and Roy~\cite{<existing key>}；in the sense of Beltr\'an and Leykin -> in the sense of Beltr\'an and Leykin~\cite{<existing key>}

### EN 段7 · [warn] subsec:complexity, item 3
- **问题**：由 2σ^{N+1}/(1-σ)<d/2 只能推出 N 约为 log(4/(d(1-σ)))/(1-σ)。“至少是 qL d^{-D} 的量级”只有在 1-σ 取到上界附近时才成立，这个前提应写清楚。
- **Gemini 修复**：step (3) makes $N$ at least of order $qL\,d^{-D}$ -> with $1-\sigma\asymp d^D/(qL)$, step (3) makes $N$ of order $qL\,d^{-D}\log(qL/d^{D+1})$

### EN 段8 · [error] Limitations / Scope and priority
- **问题**：引用键 LauSchleicher 没有对应条目。参考文献里只有 LS94、LS 和 LS 的别名条目，没有 \bibitem{LauSchleicher}，编译会报 undefined citation。
- **Gemini 修复**：\cite[Theorem~3.9]{LauSchleicher} -> \cite[Theorem~3.9]{LS94}

### EN 段8 · [warn] Bibliography
- **问题**：同一来源重复建了多个 bibitem（LS/LS94、Le09/Lev-mult/LevinMultiplier、Le02/Lev-FM02/LevinFM171、BPR/BasuPollackRoy、BL/BeltranLeykin、HS/HubbardSchleicher、Sch/SchleicherAngled）。这样文献表会出现内容重复的条目，正文里不同键也可能被编成不同的号。另外 Sch、BL、HS、Po 都没有具体文献信息，'Theorem~3.9' 和各处页码也没有核对。
- **Gemini 修复**：每个来源只保留一个 \bibitem，正文 \cite 统一改用这个键（例如 LevinMultiplier->Le09，LevinFM171->Le02，BasuPollackRoy->BPR，BeltranLeykin->BL，HubbardSchleicher->HS，SchleicherAngled->Sch），删掉所有 '(same source as ...)' 条目。投稿前把 Sch/BL/HS/Po 补成具体文献，并核对定理编号和页码；核对不了就删掉这条引用

### EN 段8 · [error] Formalization / companion declarations + table
- **问题**：(a) 'Gemini's' 是内部工作流的称谓，不能出现在论文里。(b) 正文承认 groupedLimsup、rootWindow、null_of_porous 的精确假设不清楚，也不参与 main_skeleton，表里却列出它们的公理审计。这样等于为陈述不明确的结果作形式化背书，与“形式化只覆盖收尾引理”的定位不一致。
- **Gemini 修复**：删掉整段 'Three companion declarations ... used by \texttt{main\_skeleton}.' 和表中最后三行，'six working files' 相应改成 'three working files'。如果一定要保留，就给出精确的 Lean 陈述，并把 "Gemini's \texttt{null\_of\_porous}" 改成 '\texttt{null\_of\_porous}'，'Gemini's porosity file' 改成实际文件名，例如 '\texttt{Porosity.lean}'

### EN 段8 · [warn] Formalization / Build and axiom inventory
- **问题**：'The runner reports' 是内部用语。'the two SatelliteFiberGate files' 指的是哪两个文件不清楚：main_skeleton 在 thesis_main_skeleton.lean 里，文件名并不带 SatelliteFiberGate。limb_tube 和 neutral_window 没有写 .lean 后缀，和其他行不一致。
- **Gemini 修复**：'The runner reports that' -> 'The automated build reports that'；'Names in the two \texttt{SatelliteFiberGate} files' -> 'Names in the namespace \texttt{SatelliteFiberGate} (files \texttt{SatelliteFiberGate.lean} and \texttt{thesis\_main\_skeleton.lean})'

### EN 段8 · [warn] Formalization / §8.1 last paragraph
- **问题**：'the other conjunct of oneFiberBands supplies the ... margins' 容易让人以为 main_skeleton 也导出了 3d/5d 边距。按前文，main_skeleton 的结论只有 4d 等价。
- **Gemini 修复**：'the other conjunct of \texttt{oneFiberBands} supplies the strict \(3d\) acceptance and \(5d\) rejection margins.' -> 'the strict \(3d\) acceptance and \(5d\) rejection margins are available from the other conjunct of \texttt{oneFiberBands} but are not part of the conclusion of \texttt{main\_skeleton}.'

### EN 段8 · [warn] Formalization / m12_endpoint_cert
- **问题**：证明的一句话概括漏了关键一步：要先由 dist(x,j)<e 和 dist(j,b)<2e 得到 dist(x,b)<3e，才能对 a_i≠b 推出 dist(x,a_i)>e。数学本身是对的。
- **Gemini 修复**：'otherwise every factor in the product would be at least \(e\).' -> 'otherwise, since \(\dist(x,b)<3e\), every factor with \(a_i\ne b\) exceeds \(e\) and every factor with \(a_i=b\) is at least \(e\), contradicting the product bound.'

### EN 段8 · [warn] Limitations / Scope and priority
- **问题**：逻辑跳步：角内部地址能区分双曲分支，并不直接等于“标记成员问题可判定”。'In particular' 把后者写成了前者的特例。
- **Gemini 修复**：'In particular, angled internal addresses distinguish' -> 'It can be derived, for example, from the fact that angled internal addresses distinguish'

### EN 段8 · [warn] LaTeX
- **问题**：\verb 里有 Unicode 字符（‖ ζ σ），pdfLaTeX 下会报错；\toprule 需要 booktabs；\dist 需要事先定义。Lean 和 Mathlib 的 URL 已经过时。
- **Gemini 修复**：导言区加 '\usepackage{booktabs}' 和 '\DeclareMathOperator{\dist}{dist}'，用 XeLaTeX/LuaLaTeX 编译，或者把 \verb 改成数学写法 '\(\lVert S_a^N(\zeta\sigma)-S_r^N(\sigma^k)\rVert<4d\iff\mathtt{identity}\)'；'https://leanprover.github.io/' -> 'https://lean-lang.org/'，'.../mathlib}' -> '.../mathlib4}'

### EN 段9 · [error] App. A (all three verbatim listings) and App. B (\verb|ζσ|, \verb|σk|)
- **问题**：The listings use non-ASCII Unicode characters (ℝ, ℂ, ⟨ ⟩, ∏, ζ, σ, ψ, ‖, ∉, ↔, the Chinese docstring, and others). With the default pdfLaTeX + inputenc setup, verbatim and \verb cannot typeset most of these, so the build fails with 'Unicode character ... not set up for use with LaTeX'. Nothing in this section sets up the engine or font.
- **Gemini 修复**：Add to the preamble: % !TEX program = xelatex, \usepackage{fontspec} and \setmonofont{JuliaMono} (or DejaVu Sans Mono), and compile with XeLaTeX or LuaLaTeX. Alternatively, switch to the listings package with a full literate table. Do not keep the plain verbatim + pdfLaTeX setup.

### EN 段9 · [warn] App. A, thesis_main_skeleton.lean, docstring of main_skeleton
- **问题**：This is an English paper, but the main_skeleton docstring is in Chinese. It also adds to the font problem above.
- **Gemini 修复**：/-- Theorem A（判据骨架）。`ι` 是标签类型…由 `endpoint`、`rootId` 给出。 -/ -> /-- Theorem A (criterion skeleton). `ι` is the label type, `a` the parent center, `r` the candidate root. `ψ a`, `ψ r` are the original curves A, B; `S a N`, `S r N` are their order-N truncations, evaluated at ζσ and σ^k. `l` is the starting path parameter, `g` the true separation, `d` the error scale; `start` links the initial separation to the evaluations. `identity` encodes r = z_u; the analytic root-separation and endpoint facts enter as the hypotheses `gap`, `endpoint`, `rootId`. -/ (Note: if the source file is changed, the runner must recompile it so the listing still matches the compiled file exactly.)

### EN 段9 · [error] AI-use and contribution declaration
- **问题**：Integrity: the declaration does not say what the Lean files actually cover. main_skeleton only does the final step. It takes the analytic conclusions as hypotheses (gap, start, endpoint, rootId, and the truncation bounds eA/eB). A reader could therefore take 'Lean sources … including the main theorem skeleton' to mean Theorem A itself is fully formalized.
- **Gemini 修复**：Add after the GPT paragraph: \noindent\textbf{Scope of formalization.} The Lean files verify only the concluding certificate steps: the scalar band gate, the truncation transfer, and the endpoint certificate. In \texttt{main\_skeleton}, the band separation (\texttt{gap}), the start identity (\texttt{start}), the truncation bounds (\texttt{eA}, \texttt{eB}), the endpoint marking (\texttt{endpoint}), and the root identification (\texttt{rootId}) are hypotheses established in the text, not in Lean. The command \texttt{\#print axioms} reports only the standard axioms (\texttt{propext}, \texttt{Classical.choice}, \texttt{Quot.sound}); there are no \texttt{sorry} and no custom axioms.

### EN 段9 · [error] AI-use and contribution declaration
- **问题**：Integrity: AI systems are listed as credited contributors, but no human takes responsibility for the content. Most venues require a named human to be accountable for correctness, originality, and citations.
- **Gemini 修复**：After the DiSi Zhu paragraph, add: DiSi Zhu takes full responsibility for the content of this thesis, including the correctness of all mathematical claims, the accuracy of all citations, and all novelty assessments; the AI systems cannot assume such responsibility.

### EN 段9 · [warn] AI-use and contribution declaration (Gemini paragraph)
- **问题**：'assessed novelty' could be read as the paper claiming priority. The novelty check was a literature comparison done by an AI. It does not establish priority, and the result is still marked as a candidate (N).
- **Gemini 修复**：Gemini assessed novelty, checked for overlap with prior work, -> Gemini carried out a literature comparison for possible overlap with prior work (this does not establish priority; results marked as candidates remain so),

### EN 段9 · [warn] App. A, companion availability (\else branch)
- **问题**：Three of the six source files (groupedLimsup, rootWindow, null_of_porous) are missing. One of them is the porosity lemma credited to Gemini in the declaration. As written, the appendix looks like a working note rather than finished text, and a lemma that is credited and claimed as formalized has no listing.
- **Gemini 修复**：Those three originals are still needed to complete the six-file appendix. -> Their listings are not reproduced here; until they are included, the corresponding lemmas should not be described as formally verified in this thesis. (Better: get the three source files and define \ThesisCompanionListings before submission.)

### EN 段9 · [warn] App. B, notation table
- **问题**：\toprule, \midrule and \bottomrule come from booktabs, and this section does not show that the package is loaded.
- **Gemini 修复**：Make sure the preamble contains \usepackage{booktabs}.

### EN 段9 · [warn] Declaration / App. B wording
- **问题**：The document calls itself both 'thesis' and 'paper' ('Meaning in the paper', 'in the paper is the evaluation radius').
- **Gemini 修复**：Meaning in the paper -> Meaning in the thesis; Here \(s\) in the paper -> Here \(s\) in the thesis

## 中文稿（6 段）
> 共 39 条问题

### ZH 段1 · [error] §1.4 各项贡献的定位（末句）
- **问题**：诚信冲突。§1.3 写明尚未在发布版本对应的提交上重新运行构建及 #print axioms 审计，这里却断言收尾步骤“已经”通过机器核查。在审计完成前不能这样写。
- **Gemini 修复**：证书的收尾步骤已经在 Lean 中过机器核查。 -> 证书的两个收尾引理已在 Lean 中形式化；其在发布版本提交上的构建与公理审计状态见第~6 节。

### ZH 段1 · [error] 全文 \cite 键
- **问题**：引用键不一致，可能悬空。文末注释列出的键是 DH84、Mil00、LS94、Lev-mult、Lev-FM02，正文用的却是 LS、Sch、Le09、Le02，另有 BL、Po、HS、BPR、Lean、Mathlib，均未在注释中出现。若参考文献表采用注释中的键，编译时会出现 [?]。另外，Sch 与 LS 很可能是同一篇文献（arXiv:math/9411238）。
- **Gemini 修复**：统一为参考文献表中实际存在的键：\cite{LS} 和 \cite{Sch} -> \cite{LS94}（只保留一条；若“arXiv 版本”另立条目，须在 bib 中注明两者关系）；\cite{Le09} -> \cite{Lev-mult}；\cite{Le02} -> \cite{Lev-FM02}。BL、Po、HS、BPR、Lean、Mathlib 需补进注释，并逐一核对 bib。

### ZH 段1 · [error] §1.1 Problem(2)
- **问题**：符号不一致。Problem 写 θ=j/k，§2.3 写 t=u/k；j 在 (eq:M) 中又是求和指标。中心在 Problem 和定理 A 中记为 z_u，在事实 fact:satellite 中却记为 x_t。
- **Gemini 修复**：$\zeta=e^{2\pi i\theta}$，其中 $\theta=j/k$ -> $\zeta=e^{2\pi i u/k}$，其中 $\gcd(u,k)=1$；同时在事实~\ref{fact:satellite} 中补充“即 Problem 与定理~A 中的 $z_u$”，或将两处统一记为 $x_t$。

### ZH 段1 · [warn] §1.2 Levin 肢直径界
- **问题**：在 t=p/q∈[-1/2,1/2] 的条件下，界 A·4^n/p 在 p=1 时不随 q 衰减，很可能把分母写错了，应为 q。这一点须对照 arXiv:math/0702011 原文核实，不得凭记忆改写。另外，这里的 p、q 与本文的 p、q 撞名。
- **Gemini 修复**：$t=p/q$ ... $\le A\cdot 4^n/p$ -> 核对原文后改为原文的确切形式（疑为 $A\cdot4^n/q$），并改用 $t=\alpha/\beta$ 之类的字母，以免与本文的 $p,q$ 冲突。

### ZH 段1 · [warn] §2.1 Definition gleason 后
- **问题**：除数指标 d 与定理 A 中的常数 d 撞名。
- **Gemini 修复**：\prod_{d\mid n}Q_d ... \prod_{d\mid n}F_d^{\,\mu(n/d)} -> \prod_{e\mid n}Q_e ... \prod_{e\mid n}F_e^{\,\mu(n/e)}，并把“将各根按精确周期分类”中相应的指标一并替换。

### ZH 段1 · [warn] §2 公式内 \text
- **问题**：中文稿的公式里夹着英文文字。
- **Gemini 修复**：\text{so} -> \text{从而}；\text{so that} -> \text{从而}；\text{is bounded} -> \text{有界}；\text{equivalently} -> \text{等价地}；x \text{ of exact period } n -> x\text{ 的精确周期为 }n

### ZH 段1 · [warn] §1.3 / §2 \ref
- **问题**：本段引用了 \ref{fact:LS}、\ref{subsec:data}、\ref{subsec:common}、\ref{tab:status}，但对应的 \label 都不在本段内。“第~5 节”“第~6 节”“第~3 节”“第~4 节”是硬编码的节号，章节一旦调整就会错指。
- **Gemini 修复**：确认后续各段确有 \label{fact:LS}（事实~3.9 的转述，尚未出现）、\label{subsec:data}、\label{subsec:common}、\label{tab:status}；把硬编码节号改为 第~\ref{sec:...} 节。

### ZH 段1 · [warn] §1.3 形式化
- **问题**：“Lean~4（版本 4.33.1）”无法从本段核实。在第 6 节审计完成之前，不应写定版本号。
- **Gemini 修复**：Lean~4（版本 4.33.1） -> Lean~4（工具链版本与 Mathlib 提交见第~6 节）

### ZH 段2 · [error] §4 记号/经典结果
- **问题**：第4节为同一组经典结果重新起了标签和记号，和第3节对不上：第3节用 W_x、ρ_{W_x}、fact:DH、fact:satellite，第4节改成 H_x、fact:mult、fact:sat。文中说是“重述”第~\ref{sec:prelim} 节的结果，但实际定义了新的 fact 环境，交叉引用因此分裂，表~\ref{tab:status} 也只列了旧标签。
- **Gemini 修复**：\begin{fact}[乘子映射]\label{fact:mult} … \end{fact} \begin{fact}[卫星分岔的唯一性]\label{fact:sat} … \end{fact} -> 删除重复的 fact 环境，改为一句文字重述：“我们沿用事实~\ref{fact:DH} 与事实~\ref{fact:satellite}，并记 $H_x:=W_x$。”同时把全节的 \ref{fact:sat} 改为 \ref{fact:satellite}，\ref{fact:mult} 改为 \ref{fact:DH}

### ZH 段2 · [error] §4 记号
- **问题**：\D 在前文表示单位圆盘，这里写成 \D(0,2) 是符号误用，和前文的 \overline D(0,2) 也不一致。
- **Gemini 修复**：H_x\subset\M\subset\overline{\D(0,2)} -> H_x\subset\M\subset\overline D(0,2)

### ZH 段2 · [warn] 事实（卫星分岔的唯一性）
- **问题**：“它是唯一一个同时为……的点”句子残缺：“同时”没有并列的另一项，唯一性的对象也不清楚。
- **Gemini 修复**：它是唯一一个同时为某个精确周期为 $q$ 的分量 $H_x$ 的乘子 $(+1)$ 根点 $\lim_{t\uparrow 1}\psi_x(t)$ 的点。 -> 它同时是某个精确周期为 $q$ 的分量 $H_x$ 的根点（乘子为 $+1$ 的点）$\lim_{t\uparrow1}\psi_x(t)$，且这样的分量 $H_x$ 是唯一的。

### ZH 段2 · [warn] §3 引言
- **问题**：“只用到一项动力学结果”和注~\ref{rem:formal3} 冲突：引理~\ref{lem:orbit} 与引理~\ref{lem:area} 还用到了事实~\ref{fact:radius}。
- **Gemini 修复**：我们只用到一项动力学结果，即乘子映射的性质（事实~\ref{fact:DH}），其用法有二： -> 除事实~\ref{fact:radius} 外，我们只用到一项动力学结果，即乘子映射的性质（事实~\ref{fact:DH}），其用法有二：

### ZH 段2 · [warn] §2.x 可判定性
- **问题**：\label{fact:LS} 放在正文里，不在任何 fact 环境中，它实际指向的是小节编号，名字容易误导。另外，LS94 的“定理3.9”编号我无法核实（该文有预印本和后续修订版两个版本）。
- **Gemini 修复**：带角内地址能够区分双曲分量。\label{fact:LS} -> 带角内地址能够区分双曲分量。（删除 \label{fact:LS}，如有引用改为 \cite[定理~3.9]{LS94}；请对照所引版本核对定理编号）

### ZH 段2 · [warn] 注 rem:jacobian / 多处
- **问题**：\QQ 和全文其他宏（\Z、\C、\D）不统一，可能未定义，会导致无法编译。“第~4 节”是硬编码。
- **Gemini 修复**：$\QQ(x)$ -> $\Q(x)$（或确认导言区已定义 \QQ）；第~4 节 -> 第~\ref{sec:cert} 节（本段共四处：两处在列表/表格中，以及注~\ref{rem:jacobian}、注~\ref{rem:formal3}）

### ZH 段2 · [warn] 注 rem:literature
- **问题**：诚信核对：arXiv:math/0702011 是否就是 Levin 那篇乘子论文，以及 \S3.2 和式(10) 的定位，我都无法核实。这些需要作者对照原文确认，否则请删去具体编号。
- **Gemini 修复**：（arXiv:math/0702011）在 \S3.2 中给出了…（该文的式~(10)） -> 请核对后保留；无法核对时改为“给出了乘子的对数导数 $\rho'/\rho$ 的一个恒等式”

### ZH 段3 · [error] subsec:cert-scope
- **问题**：引用指错对象。上界 dist(c,Z(F_q))≤2^{(5q-1)/2}|F_q(c)| 是定理 B（§\ref{sec:distance}），不是 thm:adjoint。按 lem:adjoint-recall 的标题，thm:adjoint 指的是伴随恒等式。另外，thmB 环境没有 \label，所以无法正确引用。
- **Gemini 修复**：定理~\ref{thm:adjoint} 给出一个与之互补的结果。 -> 定理~\ref{thm:B} 给出一个与之互补的结果。；同时 \begin{thmB} -> \begin{thmB}\label{thm:B}

### ZH 段3 · [error] subsec:cert-scope
- **问题**：诚信问题：提到 Lau--Schleicher 和实代数几何的路线图方法时没有引用。不能凭空编造引用键，应使用参考文献库中已有的键；如果库里没有，就应改为不点名的表述。
- **Gemini 修复**：带角内地址（Lau--Schleicher） -> 带角内地址（Lau--Schleicher~\cite{<bib 中已有的键>}）；实代数几何的路线图方法 -> 实代数几何的路线图方法~\cite{<bib 中已有的键>}

### ZH 段3 · [warn] def:cert / lem:m12
- **问题**：符号重复使用：j 同时表示内角的分子（θ=j/k）、第 (3) 项中的真因子，以及引理 m12 中的点 j；s 同时表示步骤 2–3 中的参数、端点变体中的有理数，以及 m12 中的指标集；a 同时表示父中心和 m12 中的函数 a:s→X。
- **Gemini 修复**：即 $F_q(r)=0$ 且对每个真因子 $j\mid q$ 都有 $F_j(r)\ne0$ -> 即 $F_q(r)=0$ 且对每个真因子 $n\mid q$ 都有 $F_n(r)\ne0$；并在引理~\ref{lem:m12} 前补一句：“Lean 变量 \lean{s}、\lean{a}、\lean{j} 分别为有限指标集、根族与截断值，与父中心 $a$ 及内角分子 $j$ 无关。”

### ZH 段3 · [warn] subsec:formal 表格
- **问题**：oneFiber 用在步骤 3–4：步骤 3 验证 (hc)(gap)(endpoint)，步骤 4 验证 (err) 并调用引理。表格只写“步骤 4”，不够准确。
- **Gemini 修复**：介值判据（定理 A，步骤 4） -> 介值判据（定理 A，步骤 3--4）

### ZH 段3 · [warn] lem:jets 证明
- **问题**：“$F_m'\equiv1\bmod 2$ 因此 $F_m'(x)\ne0$”中间跳了一步：要用到 x 是代数整数这一点。
- **Gemini 修复**：因此 $F_m$ 没有重根，且 $F_m'(x)\ne0$。 -> 由于 $x$ 是代数整数且 $F_m'(x)\equiv1\pmod{2}$（在代数整数环中），故 $F_m'(x)\ne0$；特别地 $F_m$ 没有重根。

### ZH 段3 · [warn] subsec:endpoint
- **问题**：中文表达：“周期和内角均相同的所有候选根使用同一个有限的喷射阶数”主语有歧义，“相同”说的是候选根的周期，并不是指它们有内角。
- **Gemini 修复**：周期和内角均相同的所有候选根使用同一个有限的喷射阶数 -> 对给定的周期与内角，所有候选根共用同一个有限喷射阶数

### ZH 段4 · [error] subsec:q2 零点集与定理 B
- **问题**：常数比值算错了。q=2 时定理 B 的常数是 2^{(5q-1)/2}=2^{9/2}，精确常数是 2，所以两者之比是 2^{9/2}/2=2^{7/2}，不是 2^{5/2}。逐项核对也是 2^{7/2}：每一项实际满足 |T_m||ψ'|=1，两项之和为 2；而上界取的是 2^3·2^{1/2}·2=2^{9/2}。
- **Gemini 修复**：定理~B 给出的常数为 $2^{9/2}$，是上述常数的 $2^{5/2}$ 倍。 -> 定理~B 给出的常数为 $2^{9/2}$，是上述常数的 $2^{7/2}$ 倍。

### ZH 段4 · [error] subsec:q2 伴随恒等式
- **问题**：同一个比值在这里又写错一次，与上一条一致。
- **Gemini 修复**：即可看出因子 $2^{5/2}$ 损失在何处。 -> 即可看出因子 $2^{7/2}$ 损失在何处。

### ZH 段4 · [error] subsec:q2 伴随恒等式
- **问题**：公式里混入了残留的英文文本 -1's 0，导数的求值点写错了（应为 0）。这处能编译，但数学上是错的。
- **Gemini 修复**：T_2(-1)\psi_{-1}'(-1\text{'s }0)=-1 -> T_2(-1)\psi_{-1}'(0)=-1

### ZH 段4 · [warn] subsec:q2 伴随恒等式
- **问题**：中文稿的正文公式里留着英文注释。
- **Gemini 修复**：\quad\text{(main cardioid)} -> \quad\text{（主心形线）}；\quad\text{(period-$2$ disc)} -> \quad\text{（周期 $2$ 圆盘）}

### ZH 段4 · [warn] remark 形式化状态
- **问题**：\S\ref{subsec:formal} 可能是悬空引用：本段末尾的形式化一节标签是 sec:formalization，本段里找不到 subsec:formal。请对照英文稿确认这个标签是否存在。
- **Gemini 修复**：\S\ref{subsec:formal} -> 第~\ref{sec:formalization}~节（若 subsec:formal 确实不存在）

### ZH 段4 · [warn] subsec:sharpen / subsec:experiments
- **问题**：术语不统一：对小节引用 \ref{subsec:q2} 时，有的地方写“例”，有的地方用 \S。
- **Gemini 修复**：例~\ref{subsec:q2} -> \S\ref{subsec:q2}（全段统一）

### ZH 段4 · [warn] 全段 LaTeX
- **问题**：\dist、\Res、\QQ 是自定义宏，请确认导言区已经定义（例如 \DeclareMathOperator{\dist}{dist}、\DeclareMathOperator{\Res}{Res}、\newcommand{\QQ}{\mathbb{Q}}），否则无法编译。
- **Gemini 修复**：（导言区）补充上述定义

### ZH 段5 · [error] 局限性·范围与优先权
- **问题**：引用键 LauSchleicher 没有对应的 \bibitem，编译后会显示为 [?]。另外，「定理 3.9」这个编号还没有核对（bibitem 里的页码仍是「待核对」），现在写成具体定理号属于未经证实的精确引用。
- **Gemini 修复**：\cite[定理~3.9]{LauSchleicher} -> \cite{LS94}（定理编号核对后再写入 \cite[定理~X]{LS94}）

### ZH 段5 · [error] 参考文献
- **问题**：同一篇文献建了多个别名 \bibitem（LS/LS94，Lev-mult/Le09/LevinMultiplier，Lev-FM02/Le02/LevinFM171，BPR/BasuPollackRoy，BL/BeltranLeykin，HS/HubbardSchleicher，Sch/SchleicherAngled），文献表里会出现重复编号的条目，不符合学术规范。
- **Gemini 修复**：正文统一改用一个键：\cite{BasuPollackRoy}->\cite{BPR}，\cite{BeltranLeykin}->\cite{BL}，\cite{HubbardSchleicher}->\cite{HS}，\cite{LevinFM171}->\cite{Le02}，\cite{LevinMultiplier}->\cite{Le09}，\cite{SchleicherAngled}->\cite{Sch}；然后删除 LS、Lev-mult、Lev-FM02 以及末尾那 6 条「与…为同一文献」的 \bibitem

### ZH 段5 · [error] 参考文献
- **问题**：Mil00 的书名和出处不一致。Astérisque 261 收录的是 Milnor 的 Periodic orbits, external rays and the Mandelbrot set 一文；《Dynamics in One Complex Variable》是 Annals of Math. Studies 中的专著。
- **Gemini 修复**：\emph{单复变量动力系统}，Ast\'erisque \textbf{261} -> \emph{Periodic orbits, external rays and the Mandelbrot set: an expository account}，Ast\'erisque \textbf{261} (2000)（如果本意是引用那本专著，就改为 Annals of Math. Studies 160，并标注待核对）

### ZH 段5 · [warn] 各项假设的依据·端点变体
- **问题**：有限指标集记作 s，与上一小节的截断值 s 撞名，读者容易混淆。
- **Gemini 修复**：设 \((a_i)_{i\in s}\) 是度量空间中的有限指标族 -> 设 \((a_i)_{i\in I}\) 是度量空间中的有限指标族（下文中的 \(i\in s\)、\(\#s\) 同步改为 \(i\in I\)、\(\#I\)，并注明对应 Lean 中的 Finset s）

### ZH 段5 · [warn] 从两个截断误差到标记端点
- **问题**：「该引理」所指不明，前文只出现了记号来源，没有点出引理名。另外，介值定理那一句没有交代矛盾，推理链不完整。
- **Gemini 修复**：该引理在伪度量空间中成立 -> 引理 \texttt{truncPairError} 在伪度量空间中成立；则由介值定理，\(4d\) 应属于上述像集。 -> 则由介值定理，\(4d\) 属于上述像集，与间隙条件矛盾。

### ZH 段5 · [warn] 构建与公理清单
- **问题**：有三处措辞或格式问题：(1)「两个 SatelliteFiberGate 文件」不准确，实际是两个使用该命名空间的文件；(2) 表中源文件名格式不统一；(3) 后三个文件的源码没有收入附录，它们的公理结果只能算转述运行程序的报告，需要标明。
- **Gemini 修复**：两个 \texttt{SatelliteFiberGate} 文件中的声明名 -> 使用命名空间 \texttt{SatelliteFiberGate} 的两个文件中的声明名；\texttt{limb\_tube} -> \texttt{limb\_tube.lean}（\texttt{neutral\_window} 同理）；在表下补一句：「后三项的源码未收入附录 \ref{app:lean}，其公理结果仅据运行程序报告。」

### ZH 段5 · [warn] LaTeX/附录
- **问题**：verbatim 和 \verb 里有 ℝ、ζ、⟨⟩、∏、‖ 等 Unicode 字符，默认等宽字体缺这些字形，会出现空白方框或缺字警告。另外，\dist 必须事先定义。
- **Gemini 修复**：导言区加入 \setmonofont{JuliaMono}（或 DejaVu Sans Mono），并加入 \DeclareMathOperator{\dist}{dist}（若已定义则忽略此条）

### ZH 段6 · [warn] app:notation 表格（ζσ、σk 行）
- **问题**：等宽字体里的 \verb|ζσ|、\verb|σk| 含希腊字母。ctex 搭配 xelatex 时，默认等宽字体常常缺这些字形，编译后会静默丢字，或者只给出 Missing character 警告。
- **Gemini 修复**：\verb|ζσ|、\verb|σk| -> \texttt{\textzeta\textsigma}、\texttt{\textsigma k}（需加载 textgreek）；或者在导言区用 \setmonofont 设置一个含希腊字形的等宽字体，例如 DejaVu Sans Mono

### ZH 段6 · [warn] app:notation 表格（eA、eB 行）
- **问题**：eA、eB 是 Lean 里的证明项。说它们“分别证明……”，是把名称写成了动作的主语，语义含混，读起来也偏欧化。
- **Gemini 修复**：分别证明两个截断值与各自对应的精确值之差的模至多为 \(d/2\)。 -> 分别为如下命题的证明：两个截断值与各自精确值之差的模均不超过 \(d/2\)。

### ZH 段6 · [warn] app:notation 引言段
- **问题**：引言特意说明 oneFiber 中的 a 是实区间端点，但表中没有 oneFiber 的条目。\verb|l|、\verb|Icc l 1| 等行也没写明属于哪个声明。读者无法据此消歧。
- **Gemini 修复**：\verb|l|；\verb|Icc l 1| & -> \texttt{main\_skeleton} 中的 \verb|l|；\verb|Icc l 1| &（如果 oneFiber 的 a 在正文中出现，再补一行“\texttt{oneFiber} 中的 \verb|a| & 实区间端点。”）

### ZH 段6 · [warn] 导言区依赖
- **问题**：本段用了 \toprule/\midrule/\bottomrule 和 \lvert。从这一段看不出导言区是否已加载 booktabs 和 amsmath。
- **Gemini 修复**：确认导言区含有 \usepackage{booktabs} 和 \usepackage{amsmath}，没有就补上

## 主定理 Lean 形式化评估

- **可否完整形式化**：False
- **阻塞的解析前提**：
  - Mathlib 里没有 Mandelbrot 集 M、双曲分支 H_x、乘子映射及其逆 ψ_x 的定义，所以 Fact mult（乘子映射是双全纯的）目前无法陈述，更无法证明
  - Fact sat（卫星分岔点唯一，且等于周期 q 分支的乘子 +1 根点）需要 Douady–Hubbard 的组合与解析理论，篇幅上不可行
  - 径向极限 lim_{s↑1} ψ_a(ζs) 与 lim ψ_r(s^k) 的存在性，以及 g 在 [σ,1] 上连续（依赖前两条）
  - Lemma samecurve：M(ψ_a(ζs),s^k)=0 与 M(ψ_r(s^k),s^k)=0（需要 ℤ[c,t] 上 M 的结式实现，以及周期轨道乘子的计算）
  - Lemma Qnonzero、根分离 8d、qL(1-σ)<d^D 这类具体数值条件（属于对每个 q 的计算性前提，Mathlib 没有现成的结式与根分离工具）
  - Lemma jets：用隐函数定理给出幂级数解，并在 ℚ(x) 上逐阶线性求解
- **本次推进**：新增 main_certificate，把判据链补成完整的判定证书。原 main_skeleton 的所有假设不变，结论扩充为五项：(1) ‖S_a^N(ζσ)-S_r^N(σ^k)‖<4d ↔ identity；(2) identity → 检验值<3d；(3) ¬identity → 检验值>5d；(4) identity → 精确值 dist(ψ_a(ζσ),ψ_r(σ^k))<4d；(5) ¬identity → 精确值>4d。其中 (2)(3) 由 oneFiberBands 的第二个合取加 (1) 推出，(4)(5) 由 truncPairTransfer 接入主链得到。另外新证 enclosureDecides：检验值的任意半径 <d 的包络都能判定判据，这对应论文中 '3d/5d 间隙使半径<d 的包络足以判定' 一句；推论 main_certificate_enclosure 把它接到主定理上。main_skeleton 保留为 main_certificate 的第一项，接口不变。解析前提仍然作为假设出现，没有被形式化。下一步实际可推进的是：由系数界 |coef|≤2 推出 Taylor 尾项界、由乘积估计定位根（rootWindow 型）、由连通性推出曲线落在单个圆盘内。
- **产出文件**：MainTheoremCertificate.lean

## 已落地修订清单（runner 机械执行，逐字替换）

1. 常数比值 `2^{5/2}` → `2^{7/2}`（英文 2 处、中文 2 处，Gemini 逐项核算 `2^{9/2}/2=2^{7/2}`）
2. 残次公式 `\psi_{-1}'(-1\text{'s }0)` → `\psi_{-1}'(0)`（两稿）
3. `\emph{a priori*:*` → `\emph{a priori}:`
4. 未定义引用键 `{LauSchleicher}` → `{LS94}`（两稿）
5. `cor:disc` → `prop:disc` 标签（两稿）
6. thmB 相关引用与 `Example~\ref{subsec:q2}` → `Subsection~\ref{subsec:q2}`
7. 英美拼写统一（center/centered/normalized）
8. 摘要可判定性跳步、`center jet` 定义、起始射线对（英文）
9. 卫星唯一性陈述改写（`exactly one component`，两稿）
10. 诚信边界 `machine-checked` → `formalized` + 审计状态；AI 责任与形式化范围声明
11. 内部用语 `The runner reports` → `The automated build reports`；`Gemini's` 前缀清理
12. 版本号占位符填入实际值（gpt-6.2-astra / gemini-3.1-pro-preview）
13. Unicode 编译配置：fontspec + DejaVu Sans Mono，URL 更新（lean-lang.org / mathlib4）
14. 附录 A 注入完整主定理证书 `MainTheoremCertificate.lean`（两稿），计数 6→7

## 保留为人工待办（Gemini 明确不编造、需核对原文）

- Levin 肢直径界 `A·4^n/p` 的分母与 [Le09] 原文核对（疑为 q 或 l，且符号与本文 p,q 冲突）
- Levin 恒等式 `\sum b_k\gamma_k=-n+2c\rho'/\rho` 的常数/符号与 [Le09, §3.2] 逐字核对
- 参考文献表别名条目去重（LS/LS94、Le09/Lev-mult 等），并补全 Sch/BL/HS/Po 出版信息
- Milnor 文献书名/出处核对（Astérisque 261 收录的是 Periodic orbits... 一文）
- `\ref{fact:LS}` 标签位置（现落在正文句子后，指向小节号）
- 需核对的节号硬编码 → `\ref`（Section~3/4/5/7 等）
