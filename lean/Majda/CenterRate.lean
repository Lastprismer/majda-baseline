import Majda.Catastrophe

/-! Exact rates for the two Euclidean derivative norms at the spatial center. -/

namespace Majda

private lemma centerAngle (t : ℝ) : angle t 0 = 0 := by
  simp [angle]

private lemma centerAngleRate (t : ℝ) :
    (1 - t) / radiusSq t 0 = 1 / (1 - t) := by
  simp [radiusSq, pow_two]

/-- At the center, the spatial derivative has Euclidean length `√2 / (1 - t)`. -/
theorem norm_spaceDerivative_profile_center {t : ℝ} (ht : t < 1) :
    ‖spaceDerivative profile t 0‖ = Real.sqrt 2 / (1 - t) := by
  have h : 0 < 1 - t := sub_pos.mpr ht
  apply (sq_eq_sq₀ (norm_nonneg _) (div_nonneg (Real.sqrt_nonneg _) h.le)).mp
  rw [spaceDerivative_profile ht, EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_three,
    centerAngle, centerAngleRate]
  simp [surfaceTangent, div_eq_mul_inv, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  linear_combination (norm := skip) (1 - t)⁻¹ ^ 2 * Real.cos_sq_add_sin_sq (phase t 0)
  field_simp [h.ne']
  ring

/-- At the center, the time derivative has Euclidean length `1 / (1 - t)`. -/
theorem norm_timeDerivative_profile_center {t : ℝ} (ht : t < 1) :
    ‖timeDerivative profile t 0‖ = 1 / (1 - t) := by
  have h : 0 < 1 - t := sub_pos.mpr ht
  apply (sq_eq_sq₀ (norm_nonneg _) (div_nonneg zero_le_one h.le)).mp
  rw [timeDerivative_profile ht, EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_three,
    centerAngle, centerAngleRate]
  simp [surfaceTangent]
  linear_combination (norm := skip) (1 - t)⁻¹ ^ 2 * Real.cos_sq_add_sin_sq (phase t 0)
  field_simp [h.ne']
  ring

end Majda
