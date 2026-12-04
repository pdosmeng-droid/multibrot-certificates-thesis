import Mathlib

namespace SatelliteFiberGate
open Set

/-- Scalar gate: switching bands would put `4 * d` in the image of `g`. -/
theorem oneFiberBands {l d y : ℝ} {g : ℝ → ℝ} (hl : l ≤ 1) (hd : 0 < d)
    (hc : ContinuousOn g (Icc l 1))
    (gap : ∀ t ∈ Icc l 1, g t < 2 * d ∨ 6 * d < g t)
    (endpoint : g 1 < 2 * d → g 1 = 0) (err : |y - g l| ≤ d) :
    (y < 4 * d ↔ g 1 = 0) ∧ (y < 3 * d ∨ 5 * d < y) := by
  have miss : 4 * d ∉ g '' Icc l 1 := by
    rintro ⟨t, ht, heq⟩
    rcases gap t ht with h | h <;> linarith
  obtain ⟨hlo, hhi⟩ := abs_le.mp err
  rcases gap l ⟨le_rfl, hl⟩ with h | h <;> rcases gap 1 ⟨hl, le_rfl⟩ with k | k
  · exact ⟨⟨fun _ => endpoint k, fun _ => by linarith⟩, Or.inl (by linarith)⟩
  · exact (miss (intermediate_value_Icc hl hc
      (show 4 * d ∈ Icc (g l) (g 1) from ⟨by linarith, by linarith⟩))).elim
  · exact (miss (intermediate_value_Icc' hl hc
      (show 4 * d ∈ Icc (g 1) (g l) from ⟨by linarith, by linarith⟩))).elim
  · exact ⟨⟨fun hy => by linarith, fun hz => by linarith⟩, Or.inr (by linarith)⟩

section
variable {X : Type*} [PseudoMetricSpace X] {s t u v : X} {d : ℝ}

/-- `s,t` are the truncation values; `u,v` are the corresponding exact values. -/
theorem truncPairError (eA : dist s u ≤ d / 2) (eB : dist t v ≤ d / 2) :
    |dist s t - dist u v| ≤ d := by
  apply abs_le.mpr
  constructor
  · have h := dist_triangle u s t
    rw [dist_comm u s] at h
    linarith [dist_triangle u t v]
  · have h := dist_triangle s v t
    rw [dist_comm v t] at h
    linarith [dist_triangle s u v]

theorem truncPairTransfer (eA : dist s u ≤ d / 2) (eB : dist t v ≤ d / 2) :
    (dist s t < 3 * d → dist u v < 4 * d) ∧ (5 * d < dist s t → 4 * d < dist u v) := by
  obtain ⟨hlo, hhi⟩ := abs_le.mp (truncPairError eA eB)
  constructor <;> intro h <;> linarith
end

/-- Theorem A（判据骨架）。`ι` 是标签类型，`a` 是父中心，`r` 是候选根。
`ψ a`、`ψ r` 是原曲线 A、B；`S a N`、`S r N` 是其 N 阶截断，求值点分别为 ζσ、σ^k。
`l` 是路径参数起点，`g` 是真实间距，`d` 是误差尺度；`start` 将起点间距与求值相连。
`identity` 表示 r = z_u；根分离与端点标记的解析结论由 `endpoint`、`rootId` 给出。 -/
theorem main_skeleton {ι : Type*} {a r : ι} {N : ℕ} {ζσ σk : ℂ}
    {ψ : ι → ℂ → ℂ} {S : ι → ℕ → ℂ → ℂ} {g : ℝ → ℝ} {l d : ℝ} {identity : Prop}
    (hl : l ≤ 1) (hd : 0 < d) (hc : ContinuousOn g (Icc l 1))
    (gap : ∀ t ∈ Icc l 1, g t < 2 * d ∨ 6 * d < g t)
    (start : g l = dist (ψ a ζσ) (ψ r σk))
    (eA : dist (S a N ζσ) (ψ a ζσ) ≤ d / 2)
    (eB : dist (S r N σk) (ψ r σk) ≤ d / 2)
    (endpoint : g 1 < 2 * d → g 1 = 0) (rootId : g 1 = 0 ↔ identity) :
    ‖S a N ζσ - S r N σk‖ < 4 * d ↔ identity := by
  have err := truncPairError eA eB
  rw [← start] at err
  simpa only [dist_eq_norm] using ((oneFiberBands hl hd hc gap endpoint err).1.trans rootId)

#print axioms truncPairTransfer
#print axioms main_skeleton
end SatelliteFiberGate
