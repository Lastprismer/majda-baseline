import Majda.Basic

/-! The compact state cylinder and its prescribed flux. -/

namespace Majda

open Set

/-- The cylinder swept out by the closed angular interval and one full turn in phase. -/
noncomputable def cylinder : Set State :=
  (fun ap : ℝ × ℝ => surface ap.1 ap.2) ''
    (Icc (-(Real.pi / 2)) (Real.pi / 2) ×ˢ Icc 0 (2 * Real.pi))

theorem isCompact_cylinder : IsCompact cylinder := by
  apply (isCompact_Icc.prod isCompact_Icc).image
  apply continuous_pi
  intro i
  fin_cases i <;> simp [surface] <;> fun_prop

/-- Every real phase represents a point of the cylinder. -/
theorem surface_mem_cylinder {a : ℝ}
    (ha : a ∈ Icc (-(Real.pi / 2)) (Real.pi / 2)) (p : ℝ) :
    surface a p ∈ cylinder := by
  have hperiod : 0 < 2 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  let q := toIcoMod hperiod 0 p
  have hq : q ∈ Icc 0 (2 * Real.pi) := Ico_subset_Icc_self (toIcoMod_mem_Ico' hperiod p)
  refine ⟨(a, q), ⟨ha, hq⟩, ?_⟩
  have hcos : Real.cos q = Real.cos p := by
    change Real.cos (p - toIcoDiv hperiod 0 p • (2 * Real.pi)) = Real.cos p
    rw [zsmul_eq_mul, Real.cos_sub_int_mul_two_pi]
  have hsin : Real.sin q = Real.sin p := by
    change Real.sin (p - toIcoDiv hperiod 0 p • (2 * Real.pi)) = Real.sin p
    rw [zsmul_eq_mul, Real.sin_sub_int_mul_two_pi]
  simp [surface, hcos, hsin]

/-- A continuous ambient representative of the flux prescribed on the cylinder. -/
noncomputable def referenceFlux (u : State) : State :=
  ![u 1, -u 0, Real.sqrt (1 - u 2 ^ 2)]

theorem continuous_referenceFlux : Continuous referenceFlux := by
  apply continuous_pi
  intro i
  fin_cases i <;> simp [referenceFlux] <;> fun_prop

theorem referenceFlux_surface {a : ℝ}
    (ha : a ∈ Icc (-(Real.pi / 2)) (Real.pi / 2)) (p : ℝ) :
    referenceFlux (surface a p) = surfaceFlux a p := by
  simp [referenceFlux, surface, surfaceFlux, Real.cos_eq_sqrt_one_sub_sin_sq ha.1 ha.2]

theorem exists_cylinder_neighborhood {Ω : Set State} (hΩ : IsOpen Ω) (hsub : cylinder ⊆ Ω) :
    ∃ G, IsOpen G ∧ cylinder ⊆ G ∧ closure G ⊆ Ω ∧ IsCompact (closure G) :=
  exists_open_between_and_isCompact_closure isCompact_cylinder hΩ hsub

end Majda
