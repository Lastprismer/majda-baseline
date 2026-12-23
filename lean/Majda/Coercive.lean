import Majda.Frame

/-! Compact sets inside the branch have a uniform Friedrichs bound. -/

noncomputable section

open Set
open scoped Matrix

namespace Majda.Frame.Certificate

private theorem dot_self_nonneg (v : State) : 0 ≤ v ⬝ᵥ v :=
  Finset.sum_nonneg (fun i _ => mul_self_nonneg (v i))

private theorem dot_self_smul (a : ℝ) (v : State) :
    (a • v) ⬝ᵥ (a • v) = a ^ 2 * (v ⬝ᵥ v) := by
  rw [smul_dotProduct, dotProduct_smul]
  simp only [smul_eq_mul, pow_two, mul_assoc]

private theorem continuous_dot_self : Continuous (fun v : State => v ⬝ᵥ v) := by
  apply continuous_finsetSum
  intro i _
  exact (continuous_apply i).mul (continuous_apply i)

private def euclideanUnitSphere : Set State := {v | v ⬝ᵥ v = 1}

private theorem euclideanUnitSphere_nonempty : euclideanUnitSphere.Nonempty := by
  refine ⟨Pi.single 0 1, ?_⟩
  simp [euclideanUnitSphere, dotProduct, Fin.sum_univ_three]

private theorem euclideanUnitSphere_compact : IsCompact euclideanUnitSphere := by
  apply (isCompact_closedBall (0 : State) 1).of_isClosed_subset
    (isClosed_eq continuous_dot_self continuous_const)
  intro v hv
  rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
  intro i
  have hi : v i * v i ≤ v ⬝ᵥ v :=
    Finset.single_le_sum (fun j _ => mul_self_nonneg (v j)) (Finset.mem_univ i)
  change v ⬝ᵥ v = 1 at hv
  rw [Real.norm_eq_abs]
  apply abs_le_of_sq_le_sq _ zero_le_one
  simpa [hv, pow_two] using hi

variable {Ω : Set State} {F : State → State} {c : Fin 3 → ℝ}
variable (C : Certificate Ω F c)

private theorem gram_continuousOn_prod {K T : Set State} (hKΩ : K ⊆ Ω) :
    ContinuousOn (fun p : State × State => C.gram p.1 p.2 p.2) (K ×ˢ T) := by
  have hl : ContinuousOn (fun p : State × State => C.left p.1 p.2) (K ×ˢ T) :=
    (C.left_smooth.continuousOn.comp continuous_fst.continuousOn
      (fun _ hp => hKΩ hp.1)).clm_apply continuous_snd.continuousOn
  exact continuous_dot_self.comp_continuousOn hl

/-- The Gram form is uniformly equivalent to the Euclidean form on every compact
subset of the branch. The squared Euclidean length is `v ⬝ᵥ v`. -/
theorem gram_uniform {K : Set State} (hK : IsCompact K) (hKΩ : K ⊆ Ω) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ u ∈ K, ∀ v : State,
      ε * (v ⬝ᵥ v) ≤ C.gram u v v ∧ C.gram u v v ≤ ε⁻¹ * (v ⬝ᵥ v) := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨1, zero_lt_one, fun _ hu => (Set.notMem_empty _ hu).elim⟩
  let U := K ×ˢ euclideanUnitSphere
  let g := fun p : State × State => C.gram p.1 p.2 p.2
  have hU : IsCompact U := hK.prod euclideanUnitSphere_compact
  have hUne : U.Nonempty := hne.prod euclideanUnitSphere_nonempty
  have hg : ContinuousOn g U := C.gram_continuousOn_prod hKΩ
  obtain ⟨p, hp, hmin⟩ := hU.exists_isMinOn hUne hg
  obtain ⟨q, _, hmax⟩ := hU.exists_isMaxOn hUne hg
  have hpv : p.2 ≠ 0 := by
    intro hz
    have hs : p.2 ⬝ᵥ p.2 = 1 := hp.2
    simp [hz] at hs
  have hm : 0 < g p := C.gram_positive p.1 (hKΩ hp.1) p.2 hpv
  let B := max (g q) 1
  have hB : 0 < B := zero_lt_one.trans_le (le_max_right _ _)
  let ε := min (g p) B⁻¹
  have hε : 0 < ε := lt_min hm (inv_pos.mpr hB)
  have hεB : B ≤ ε⁻¹ := by
    have h := (inv_le_inv₀ (inv_pos.mpr hB) hε).mpr (min_le_right (g p) B⁻¹)
    simpa using h
  refine ⟨ε, hε, ?_⟩
  intro u hu v
  by_cases hv : v = 0
  · simp [hv, gram]
  let a := Real.sqrt (v ⬝ᵥ v)
  have ha2 : a ^ 2 = v ⬝ᵥ v := Real.sq_sqrt (dot_self_nonneg v)
  have ha : 0 < a := Real.sqrt_pos.mpr
    (lt_of_le_of_ne (dot_self_nonneg v) (Ne.symm (mt dotProduct_self_eq_zero.mp hv)))
  let w := a⁻¹ • v
  have hw : w ∈ euclideanUnitSphere := by
    change (a⁻¹ • v) ⬝ᵥ (a⁻¹ • v) = 1
    rw [dot_self_smul, ← ha2, inv_pow, inv_mul_cancel₀ (pow_ne_zero _ ha.ne')]
  have huv : (u, w) ∈ U := ⟨hu, hw⟩
  have hlow : ε ≤ C.gram u w w := (min_le_left (g p) B⁻¹).trans (hmin huv)
  have hupp : C.gram u w w ≤ ε⁻¹ :=
    (hmax huv).trans ((le_max_left (g q) 1).trans hεB)
  have hvw : a • w = v := by
    dsimp [w]
    rw [smul_smul, mul_inv_cancel₀ ha.ne', one_smul]
  have hscale : C.gram u v v = (v ⬝ᵥ v) * C.gram u w w := by
    calc
      C.gram u v v = C.gram u (a • w) (a • w) := by rw [hvw]
      _ = a ^ 2 * C.gram u w w := by simp only [gram, map_smul, dot_self_smul]
      _ = (v ⬝ᵥ v) * C.gram u w w := by rw [ha2]
  rw [hscale]
  constructor
  · rw [mul_comm ε]
    exact mul_le_mul_of_nonneg_left hlow (dot_self_nonneg _)
  · rw [mul_comm ε⁻¹]
    exact mul_le_mul_of_nonneg_left hupp (dot_self_nonneg _)

end Majda.Frame.Certificate
