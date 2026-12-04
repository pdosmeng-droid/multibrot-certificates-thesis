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