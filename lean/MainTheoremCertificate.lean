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

/-- Any enclosure `z` of the test value `y` with radius `< d` decides the
criterion, given the margins `3d` (accept) and `5d` (reject). -/
theorem enclosureDecides {y z d : ℝ} {identity : Prop}
    (acc : identity → y < 3 * d) (rej : ¬ identity → 5 * d < y)
    (hz : |z - y| < d) : z < 4 * d ↔ identity := by
  obtain ⟨hlo, hhi⟩ := abs_lt.mp hz
  constructor
  · intro h
    by_contra hn
    have h5 := rej hn
    linarith
  · intro hid
    have h3 := acc hid
    linarith

/-- Theorem A（判定证书形式，原 main_skeleton 的强化版）。
假设与原 `main_skeleton` 完全相同；解析输入（gap、endpoint、rootId、start、eA、eB）
仍作为假设出现，没有被形式化。
结论共五项：
1. 判据 `‖S_a^N(ζσ) - S_r^N(σ^k)‖ < 4d ↔ identity`；
2. 接受间隙 `identity → 检验值 < 3d`；
3. 拒绝间隙 `¬identity → 检验值 > 5d`；
4. 经截断转移，精确值 `identity → dist (ψ a ζσ) (ψ r σk) < 4d`；
5. 精确值 `¬identity → 4d < dist (ψ a ζσ) (ψ r σk)`。 -/
theorem main_certificate {ι : Type*} {a r : ι} {N : ℕ} {ζσ σk : ℂ}
    {ψ : ι → ℂ → ℂ} {S : ι → ℕ → ℂ → ℂ} {g : ℝ → ℝ} {l d : ℝ} {identity : Prop}
    (hl : l ≤ 1) (hd : 0 < d) (hc : ContinuousOn g (Icc l 1))
    (gap : ∀ t ∈ Icc l 1, g t < 2 * d ∨ 6 * d < g t)
    (start : g l = dist (ψ a ζσ) (ψ r σk))
    (eA : dist (S a N ζσ) (ψ a ζσ) ≤ d / 2)
    (eB : dist (S r N σk) (ψ r σk) ≤ d / 2)
    (endpoint : g 1 < 2 * d → g 1 = 0) (rootId : g 1 = 0 ↔ identity) :
    (‖S a N ζσ - S r N σk‖ < 4 * d ↔ identity) ∧
    (identity → ‖S a N ζσ - S r N σk‖ < 3 * d) ∧
    (¬ identity → 5 * d < ‖S a N ζσ - S r N σk‖) ∧
    (identity → dist (ψ a ζσ) (ψ r σk) < 4 * d) ∧
    (¬ identity → 4 * d < dist (ψ a ζσ) (ψ r σk)) := by
  have err := truncPairError eA eB
  rw [← start] at err
  obtain ⟨hiff, hband⟩ := oneFiberBands hl hd hc gap endpoint err
  have key : dist (S a N ζσ) (S r N σk) < 4 * d ↔ identity := hiff.trans rootId
  have acc : identity → dist (S a N ζσ) (S r N σk) < 3 * d := fun hid => by
    rcases hband with h | h
    · exact h
    · have h4 := key.mpr hid
      linarith
  have rej : ¬ identity → 5 * d < dist (S a N ζσ) (S r N σk) := fun hn => by
    rcases hband with h | h
    · exact (hn (key.mp (by linarith))).elim
    · exact h
  obtain ⟨tA, tR⟩ := truncPairTransfer eA eB
  have hy : dist (S a N ζσ) (S r N σk) = ‖S a N ζσ - S r N σk‖ := dist_eq_norm _ _
  rw [← hy]
  exact ⟨key, acc, rej, fun hid => tA (acc hid), fun hn => tR (rej hn)⟩

/-- Original interface, recovered as the first component. -/
theorem main_skeleton {ι : Type*} {a r : ι} {N : ℕ} {ζσ σk : ℂ}
    {ψ : ι → ℂ → ℂ} {S : ι → ℕ → ℂ → ℂ} {g : ℝ → ℝ} {l d : ℝ} {identity : Prop}
    (hl : l ≤ 1) (hd : 0 < d) (hc : ContinuousOn g (Icc l 1))
    (gap : ∀ t ∈ Icc l 1, g t < 2 * d ∨ 6 * d < g t)
    (start : g l = dist (ψ a ζσ) (ψ r σk))
    (eA : dist (S a N ζσ) (ψ a ζσ) ≤ d / 2)
    (eB : dist (S r N σk) (ψ r σk) ≤ d / 2)
    (endpoint : g 1 < 2 * d → g 1 = 0) (rootId : g 1 = 0 ↔ identity) :
    ‖S a N ζσ - S r N σk‖ < 4 * d ↔ identity :=
  (main_certificate hl hd hc gap start eA eB endpoint rootId).1

/-- 推论：检验值的任意半径 `< d` 的包络 `z` 都能判定 `r = z_u`。 -/
theorem main_certificate_enclosure {ι : Type*} {a r : ι} {N : ℕ} {ζσ σk : ℂ}
    {ψ : ι → ℂ → ℂ} {S : ι → ℕ → ℂ → ℂ} {g : ℝ → ℝ} {l d : ℝ} {identity : Prop}
    (hl : l ≤ 1) (hd : 0 < d) (hc : ContinuousOn g (Icc l 1))
    (gap : ∀ t ∈ Icc l 1, g t < 2 * d ∨ 6 * d < g t)
    (start : g l = dist (ψ a ζσ) (ψ r σk))
    (eA : dist (S a N ζσ) (ψ a ζσ) ≤ d / 2)
    (eB : dist (S r N σk) (ψ r σk) ≤ d / 2)
    (endpoint : g 1 < 2 * d → g 1 = 0) (rootId : g 1 = 0 ↔ identity)
    {z : ℝ} (hz : |z - ‖S a N ζσ - S r N σk‖| < d) :
    z < 4 * d ↔ identity := by
  obtain ⟨-, acc, rej, -, -⟩ :=
    main_certificate hl hd hc gap start eA eB endpoint rootId
  exact enclosureDecides acc rej hz

end SatelliteFiberGate

#print axioms SatelliteFiberGate.oneFiberBands
#print axioms SatelliteFiberGate.truncPairTransfer
#print axioms SatelliteFiberGate.enclosureDecides
#print axioms SatelliteFiberGate.main_certificate
#print axioms SatelliteFiberGate.main_skeleton
#print axioms SatelliteFiberGate.main_certificate_enclosure
