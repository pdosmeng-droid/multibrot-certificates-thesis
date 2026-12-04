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