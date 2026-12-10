import Mathlib

def HardinA233166.Legal {n : ℕ} (f : Fin n × Fin 6 → Fin 8) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ f (i, 0) = 0) ∧
  (∀ p q, p ≠ q →
    p.1.val ≤ q.1.val + 1 → q.1.val ≤ p.1.val + 1 →
    p.2.val ≤ q.2.val + 1 → q.2.val ≤ p.2.val + 1 →
    f p ≠ f q ∧ (f p).val + (f q).val ≠ 7) ∧
  (∀ p,
    ((f p = 2 ∨ f p = 3 ∨ f p = 4 ∨ f p = 5 ∨ f p = 6) →
      ∃ q, 6*q.1.val + q.2.val < 6*p.1.val + p.2.val ∧ f q = 1) ∧
    ((f p = 3 ∨ f p = 4 ∨ f p = 5) →
      ∃ q, 6*q.1.val + q.2.val < 6*p.1.val + p.2.val ∧ f q = 2) ∧
    (f p = 4 →
      ∃ q, 6*q.1.val + q.2.val < 6*p.1.val + p.2.val ∧ f q = 3))

/-- Cardinality of actual functions; the empty-height coefficient is zero. -/
noncomputable def HardinA233166.a (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun f : Fin n × Fin 6 → Fin 8 => HardinA233166.Legal f)).card

/-- The full conjunction, with all universal onsets and the exceptional prefix. -/
def wishpool_target_prop : Prop :=
  HardinA233166.a 1 = 236 ∧
  (PowerSeries.mk fun n => (HardinA233166.a n : ℚ)) =
    4*PowerSeries.X*(59-10304*PowerSeries.X+356352*PowerSeries.X^2)*
      ((1-64*PowerSeries.X)*(1-128*PowerSeries.X))⁻¹ ∧
  (∀ n : ℕ, 2 ≤ n → HardinA233166.a n = 64^(n-1)*(2^n+60)) ∧
  (∀ n : ℕ, 4 ≤ n → (HardinA233166.a n : ℤ) = 192*(HardinA233166.a (n-1) : ℤ)-8192*(HardinA233166.a (n-2) : ℤ))
