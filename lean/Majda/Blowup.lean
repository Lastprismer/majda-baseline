import Majda.Solution

/-! The explicit profile has a gradient singularity at `(1, 0)`. -/

open Filter MeasureTheory Set
open scoped ENNReal Topology

namespace Majda

private theorem hasDerivAt_profile_third {t x : ℝ} (ht : t < 1) :
    HasDerivAt (fun y => profile t y 2)
      (Real.cos (angle t x) * ((1 - t) / radiusSq t x)) x :=
  (hasDerivAt_angle_x ht).sin

/-- The third component of the spatial derivative diverges at the fixed point `x = 0`. -/
theorem deriv_profile_third_zero {t : ℝ} (ht : t < 1) :
    deriv (fun x => profile t x 2) 0 = 1 / (1 - t) := by
  rw [(hasDerivAt_profile_third (x := 0) ht).deriv]
  simp [angle, radiusSq]
  field_simp [(sub_pos.mpr ht).ne']

private theorem tendsto_one_sub_inv :
    Tendsto (fun t : ℝ => 1 / (1 - t)) (𝓝[<] 1) atTop := by
  have h : Tendsto (fun t : ℝ => 1 - t) (𝓝[<] 1) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub
        ((tendsto_id : Tendsto id (𝓝 (1 : ℝ)) (𝓝 1)).mono_left nhdsWithin_le_nhds)
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact sub_pos.mpr (mem_Iio.mp ht)
  simpa [Function.comp_def, one_div] using tendsto_inv_nhdsGT_zero.comp h

theorem tendsto_deriv_profile_third_zero :
    Tendsto (fun t : ℝ => deriv (fun x => profile t x 2) 0) (𝓝[<] 1) atTop := by
  refine tendsto_one_sub_inv.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  exact (deriv_profile_third_zero (mem_Iio.mp ht)).symm

theorem continuous_deriv_profile_third {t : ℝ} (ht : t < 1) :
    Continuous (deriv (fun x => profile t x 2)) := by
  rw [show deriv (fun x => profile t x 2) = _ from
    funext (fun x => (hasDerivAt_profile_third (x := x) ht).deriv)]
  have hradius : Continuous (radiusSq t) := by
    unfold radiusSq
    fun_prop
  have hratio : Continuous (fun x => (1 - t) / radiusSq t x) :=
    continuous_const.div hradius (fun x => (radiusSq_pos ht x).ne')
  have hangle : Continuous (angle t) := by
    unfold angle
    fun_prop
  exact (Real.continuous_cos.comp hangle).mul hratio

private theorem enorm_le_eLpNorm_top_of_continuous {E : Type*} [NormedAddCommGroup E]
    {f : ℝ → E} (hf : Continuous f) (x : ℝ) : ‖f x‖ₑ ≤ eLpNorm f ∞ volume := by
  apply le_trans _ eLpNormEssSup_le_eLpNorm_top
  rw [eLpNormEssSup_eq_essSup_enorm]
  have h := ae_le_essSup (μ := (volume : Measure ℝ)) (f := fun y => ‖f y‖ₑ)
  have hd := Measure.dense_of_ae h
  have hclosed : IsClosed {y | ‖f y‖ₑ ≤ essSup (fun y => ‖f y‖ₑ) volume} :=
    isClosed_le hf.enorm continuous_const
  have hx := hd x
  rwa [hclosed.closure_eq] at hx

/-- The third component attains its essential spatial gradient norm at zero. -/
theorem eLpNorm_deriv_profile_third {t : ℝ} (ht : t < 1) :
    eLpNorm (deriv (fun x => profile t x 2)) ∞ volume = ENNReal.ofReal (1 / (1 - t)) := by
  have hc := continuous_deriv_profile_third ht
  have hpos : 0 < 1 - t := sub_pos.mpr ht
  refine le_antisymm ?_ ?_
  · rw [eLpNorm_exponent_top hc.aestronglyMeasurable, eLpNormEssSup_eq_essSup_enorm]
    refine essSup_le_of_ae_le _ (ae_of_all _ (fun x => ?_))
    change ‖deriv (fun y => profile t y 2) x‖ₑ ≤ _
    rw [(hasDerivAt_profile_third (x := x) ht).deriv, ← ofReal_norm]
    apply ENNReal.ofReal_le_ofReal
    have hratio : (1 - t) / radiusSq t x ≤ 1 / (1 - t) := by
      rw [div_le_div_iff₀ (radiusSq_pos ht x) hpos, one_mul, radiusSq]
      nlinarith [sq_nonneg x]
    rw [Real.norm_eq_abs, abs_mul,
      abs_of_nonneg (div_nonneg hpos.le (radiusSq_pos ht x).le)]
    calc
      |Real.cos (angle t x)| * ((1 - t) / radiusSq t x)
        ≤ 1 * (1 / (1 - t)) :=
          mul_le_mul (Real.abs_cos_le_one _) hratio
            (div_nonneg hpos.le (radiusSq_pos ht x).le) zero_le_one
      _ = 1 / (1 - t) := one_mul _
  · have hzero := enorm_le_eLpNorm_top_of_continuous hc 0
    rwa [deriv_profile_third_zero ht, ← ofReal_norm, Real.norm_eq_abs,
      abs_of_nonneg (div_nonneg zero_le_one hpos.le)] at hzero

theorem tendsto_eLpNorm_deriv_profile_third :
    Tendsto (fun t : ℝ => eLpNorm (deriv (fun x => profile t x 2)) ∞ volume)
      (𝓝[<] 1) (𝓝 ∞) := by
  refine (ENNReal.tendsto_ofReal_atTop.comp tendsto_one_sub_inv).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  exact (eLpNorm_deriv_profile_third (mem_Iio.mp ht)).symm

/-- The third component has different limits on the rays `x = 0` and `x = 1 - t`. -/
theorem no_profile_limit (v : State) :
    ¬ Tendsto (fun z : ℝ × ℝ => profile z.1 z.2)
      (𝓝[{z : ℝ × ℝ | 0 ≤ z.1 ∧ z.1 < 1}] (1, 0)) (𝓝 v) := by
  intro h
  have ht : Tendsto (fun t : ℝ => t) (𝓝[<] 1) (𝓝 1) :=
    tendsto_id.mono_left nhdsWithin_le_nhds
  have hleft : ∀ᶠ t : ℝ in 𝓝[<] 1, 0 ≤ t ∧ t < 1 := by
    filter_upwards [nhdsWithin_le_nhds (Ioi_mem_nhds (show (0 : ℝ) < 1 by norm_num)),
      self_mem_nhdsWithin] with t h₀ h₁
    exact ⟨(mem_Ioi.mp h₀).le, mem_Iio.mp h₁⟩
  have hpath₀ : Tendsto (fun t : ℝ => (t, (0 : ℝ))) (𝓝[<] 1)
      (𝓝[{z : ℝ × ℝ | 0 ≤ z.1 ∧ z.1 < 1}] (1, 0)) :=
    tendsto_nhdsWithin_iff.mpr ⟨ht.prodMk_nhds tendsto_const_nhds, hleft⟩
  have hpath₁ : Tendsto (fun t : ℝ => (t, 1 - t)) (𝓝[<] 1)
      (𝓝[{z : ℝ × ℝ | 0 ≤ z.1 ∧ z.1 < 1}] (1, 0)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, hleft⟩
    simpa using ht.prodMk_nhds ((tendsto_const_nhds (x := (1 : ℝ))).sub ht)
  have heval : Tendsto (fun w : State => w 2) (𝓝 v) (𝓝 (v 2)) :=
    (continuous_apply 2).continuousAt
  have h₀ : Tendsto (fun _ : ℝ => (0 : ℝ)) (𝓝[<] 1) (𝓝 (v 2)) := by
    simpa [Function.comp_def, profile, surface, angle, Matrix.cons_val_zero,
      Matrix.cons_val_succ] using heval.comp (h.comp hpath₀)
  have h₁ : Tendsto (fun _ : ℝ => Real.sin (Real.arctan 1)) (𝓝[<] 1) (𝓝 (v 2)) := by
    refine (heval.comp (h.comp hpath₁)).congr' ?_
    filter_upwards [hleft] with t ht
    change Real.sin (Real.arctan ((1 - t) / (1 - t))) = _
    rw [div_self (sub_pos.mpr ht.2).ne']
  have hv₀ : v 2 = 0 := tendsto_nhds_unique h₀ tendsto_const_nhds
  have hv₁ : v 2 = Real.sin (Real.arctan 1) := tendsto_nhds_unique h₁ tendsto_const_nhds
  have hpos : 0 < Real.sin (Real.arctan 1) := by
    rw [Real.sin_arctan]
    positivity
  exact hpos.ne' (hv₁.symm.trans hv₀)

/-- Even local agreement on the pre-singularity side precludes a continuous extension. -/
theorem no_continuous_profile_extension :
    ¬ ∃ w : ℝ × ℝ → State,
      ContinuousWithinAt w {z : ℝ × ℝ | 0 ≤ z.1 ∧ z.1 < 1} (1, 0) ∧
        w =ᶠ[𝓝[{z : ℝ × ℝ | 0 ≤ z.1 ∧ z.1 < 1}] (1, 0)]
          (fun z => profile z.1 z.2) := by
  rintro ⟨w, hc, heq⟩
  exact no_profile_limit (w (1, 0)) (hc.tendsto.congr' heq)

end Majda
