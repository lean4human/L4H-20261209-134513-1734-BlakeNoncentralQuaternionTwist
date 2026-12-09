import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Polynomial.Basic

open scoped Quaternion BigOperators

private abbrev BlakeNoncentralQuaternionTwist.qi : ℍ[ℤ] := ⟨0, 1, 0, 0⟩
private abbrev BlakeNoncentralQuaternionTwist.qj : ℍ[ℤ] := ⟨0, 0, 1, 0⟩
private abbrev BlakeNoncentralQuaternionTwist.qk : ℍ[ℤ] := ⟨0, 0, 0, 1⟩

/-- The six noncentral elements of the Hamilton quaternion alphabet. -/
def BlakeNoncentralQuaternionTwist.Noncentral (u : ℍ[ℤ]) : Prop :=
  u = BlakeNoncentralQuaternionTwist.qi ∨ u = -BlakeNoncentralQuaternionTwist.qi ∨
    u = BlakeNoncentralQuaternionTwist.qj ∨ u = -BlakeNoncentralQuaternionTwist.qj ∨
    u = BlakeNoncentralQuaternionTwist.qk ∨ u = -BlakeNoncentralQuaternionTwist.qk

/-- The eight letters of Blake's alphabet, in integral Hamilton coordinates. -/
def BlakeNoncentralQuaternionTwist.IsQ8 (u : ℍ[ℤ]) : Prop :=
  u = 1 ∨ u = -1 ∨ BlakeNoncentralQuaternionTwist.Noncentral u

private def BlakeNoncentralQuaternionTwist.twistUnit (u : ℍ[ℤ])
    (hu : BlakeNoncentralQuaternionTwist.Noncentral u) : ℍ[ℤ]ˣ where
  val := u
  inv := star u
  val_inv := by
    rcases hu with rfl | rfl | rfl | rfl | rfl | rfl
    all_goals ext <;> decide
  inv_val := by
    rcases hu with rfl | rfl | rfl | rfl | rfl | rfl
    all_goals ext <;> decide

/-- For the Euclidean decomposition `n = qM + r`, return `s r * u ^ q`. -/
def BlakeNoncentralQuaternionTwist.extension {M : ℕ} (hM : 0 < M) (s : Fin M → ℍ[ℤ])
    (u : ℍ[ℤ]) (hu : BlakeNoncentralQuaternionTwist.Noncentral u) (n : ℤ) : ℍ[ℤ] :=
  s ⟨(n % (M : ℤ)).toNat, by
    have hpos : (0 : ℤ) < M := by exact_mod_cast hM
    have h₁ := Int.emod_nonneg n hpos.ne'
    have h₂ := Int.emod_lt_of_pos n hpos
    omega⟩ * ↑(BlakeNoncentralQuaternionTwist.twistUnit u hu ^ (n / (M : ℤ)))

/-- The literal twisted autocorrelation with Blake's order of the quaternion factors. -/
def BlakeNoncentralQuaternionTwist.correlation {M : ℕ} (hM : 0 < M) (s : Fin M → ℍ[ℤ])
    (u : ℍ[ℤ]) (hu : BlakeNoncentralQuaternionTwist.Noncentral u) (τ : ℤ) : ℍ[ℤ] :=
  ∑ r : Fin M,
    s r * star (BlakeNoncentralQuaternionTwist.extension hM s u hu ((r.val : ℤ) + τ))

/-- Blake's Conjecture 5.2 with the type condition of Definition 2.1. -/
def wishpool_target_prop : Prop :=
  ∀ (M : ℕ) (hM : 2 ≤ M) (s : Fin M → ℍ[ℤ]),
    (∀ r, BlakeNoncentralQuaternionTwist.IsQ8 (s r)) →
    ∀ (u : ℍ[ℤ]) (hu : BlakeNoncentralQuaternionTwist.Noncentral u),
      ¬ (∀ τ : ℤ, ¬ ((M : ℤ) ∣ τ) →
        BlakeNoncentralQuaternionTwist.correlation (by omega) s u hu τ = 0)
