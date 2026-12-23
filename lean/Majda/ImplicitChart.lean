import Mathlib

open scoped ContDiff

namespace Majda

/-- The parameter and the equation value give smooth local coordinates if the partial
derivative in the unknown is bijective. -/
theorem local_root_chart {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] (Q : E → E → E) (u f : E)
    (hs : ContDiffAt ℝ ∞ (fun p : E × E => Q p.1 p.2) (u, f))
    (hi : Function.Bijective (fderiv ℝ (Q u) f)) :
    ∃ e : OpenPartialHomeomorph (E × E) (E × E),
      (e : (E × E) → E × E) = (fun p => (p.1, Q p.1 p.2)) ∧
      (u, f) ∈ e.source ∧ ContDiffAt ℝ ∞ (e.symm : (E × E) → E × E) (u, Q u f) := by
  let G := fun p : E × E => Q p.1 p.2
  let D := fderiv ℝ G (u, f)
  let H := fun p : E × E => (p.1, G p)
  let L := (ContinuousLinearMap.fst ℝ E E).prod D
  have hG : HasFDerivAt G D (u, f) := (hs.differentiableAt (by simp)).hasFDerivAt
  have hH : HasFDerivAt H L (u, f) := hasFDerivAt_fst.prodMk hG
  have hpartial : fderiv ℝ (Q u) f = D.comp (ContinuousLinearMap.inr ℝ E E) :=
    (hG.comp f (hasFDerivAt_prodMk_right u f)).fderiv
  have hL : Function.Injective L := by
    apply (injective_iff_map_eq_zero L).2
    rintro ⟨x, y⟩ h
    have hx : x = 0 := congrArg Prod.fst h
    subst x
    have hy : fderiv ℝ (Q u) f y = 0 := by
      rw [hpartial]
      exact congrArg Prod.snd h
    have : y = 0 := hi.1 (by simpa using hy)
    simp [this]
  let equiv := ContinuousLinearEquiv.ofBijective L (LinearMap.ker_eq_bot.mpr hL)
    (LinearMap.range_eq_top.mpr (LinearMap.injective_iff_surjective.mp hL))
  have hHe : HasFDerivAt H (equiv : (E × E) →L[ℝ] E × E) (u, f) := by
    simpa [equiv, ContinuousLinearEquiv.coe_ofBijective] using hH
  have hsH : ContDiffAt ℝ ∞ H (u, f) := contDiffAt_fst.prodMk hs
  have hn : (∞ : WithTop ℕ∞) ≠ 0 := by simp
  exact ⟨hsH.toOpenPartialHomeomorph H hHe hn, rfl,
    hsH.mem_toOpenPartialHomeomorph_source hHe hn, hsH.to_localInverse hHe hn⟩

end Majda
