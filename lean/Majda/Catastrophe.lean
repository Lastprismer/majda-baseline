import Majda.Blowup

/-! The full Euclidean gradient norms in Majda's catastrophe criterion (3.2a). -/

noncomputable section
open Filter MeasureTheory Set
open scoped ENNReal Topology

namespace Majda

/-- The time derivative at a fixed time, with the Euclidean norm on the state space. -/
def timeDerivative (U : ℝ → ℝ → State) (t x : ℝ) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 (fun i => deriv (fun s => U s x i) t)

/-- The space derivative at a fixed time, with the Euclidean norm on the state space. -/
def spaceDerivative (U : ℝ → ℝ → State) (t x : ℝ) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 (fun i => deriv (fun y => U t y i) x)

/-- The sum of the essential suprema in space of the lengths of both derivatives. -/
def derivativeSize (U : ℝ → ℝ → State) (t : ℝ) : ℝ≥0∞ :=
  eLpNorm (timeDerivative U t) ∞ volume + eLpNorm (spaceDerivative U t) ∞ volume

/-- The tangent of the profile surface with angle and phase derivatives `da` and `dp`. -/
def surfaceTangent (a c s da dp : ℝ) : State :=
  ![Real.exp (-a) * (-da) * c + Real.exp (-a) * (-s * dp),
    Real.exp (-a) * (-da) * s + Real.exp (-a) * (c * dp), Real.cos a * da]

private lemma deriv_surface {a p : ℝ → ℝ} {r da dp : ℝ} (ha : HasDerivAt a da r)
    (hp : HasDerivAt p dp r) (i : Fin 3) :
    deriv (fun w => surface (a w) (p w) i) r =
      surfaceTangent (a r) (Real.cos (p r)) (Real.sin (p r)) da dp i := by
  fin_cases i
  · exact (ha.neg.exp.mul hp.cos).deriv
  · exact (ha.neg.exp.mul hp.sin).deriv
  · exact ha.sin.deriv

/-- The time derivative of the explicit profile in surface coordinates. -/
lemma timeDerivative_profile {t : ℝ} (ht : t < 1) (x : ℝ) :
    timeDerivative profile t x = WithLp.toLp 2
      (surfaceTangent (angle t x) (Real.cos (phase t x)) (Real.sin (phase t x))
        (x / radiusSq t x) (-((1 - t) / radiusSq t x))) := by
  exact congrArg (WithLp.toLp 2) (funext (deriv_surface (hasDerivAt_angle_t ht)
    (hasDerivAt_phase_t ht)))

/-- The spatial derivative of the explicit profile in surface coordinates. -/
lemma spaceDerivative_profile {t : ℝ} (ht : t < 1) (x : ℝ) :
    spaceDerivative profile t x = WithLp.toLp 2
      (surfaceTangent (angle t x) (Real.cos (phase t x)) (Real.sin (phase t x))
        ((1 - t) / radiusSq t x) (x / radiusSq t x)) := by
  exact congrArg (WithLp.toLp 2) (funext (deriv_surface (hasDerivAt_angle_x ht)
    (hasDerivAt_phase_x ht)))

private lemma continuous_surfaceTangent {X : Type*} [TopologicalSpace X]
    {a c s da dp : X → ℝ}
    (ha : Continuous a) (hc : Continuous c) (hs : Continuous s)
    (hda : Continuous da) (hdp : Continuous dp) :
    Continuous (fun x => WithLp.toLp 2 (surfaceTangent (a x) (c x) (s x) (da x) (dp x))) := by
  apply (PiLp.continuous_toLp 2 (fun _ : Fin 3 => ℝ)).comp
  apply continuous_pi
  intro i
  fin_cases i <;> simp [surfaceTangent] <;> fun_prop

private lemma eLpNorm_surfaceTangent_lt_top {a c s da dp : ℝ → ℝ}
    (ha : Continuous a) (hc : Continuous c) (hs : Continuous s)
    (hda : Continuous da) (hdp : Continuous dp)
    {R : ℝ} (haR : ∀ x, |a x| ≤ R) (hcR : ∀ x, |c x| ≤ R) (hsR : ∀ x, |s x| ≤ R)
    (hdaR : ∀ x, |da x| ≤ R) (hdpR : ∀ x, |dp x| ≤ R) :
    eLpNorm (fun x => WithLp.toLp 2 (surfaceTangent (a x) (c x) (s x) (da x) (dp x)))
      ∞ (volume : Measure ℝ) < ∞ := by
  let T := fun z : ℝ × ℝ × ℝ × ℝ × ℝ =>
    WithLp.toLp 2 (surfaceTangent z.1 z.2.1 z.2.2.1 z.2.2.2.1 z.2.2.2.2)
  have hT : Continuous T :=
    continuous_surfaceTangent continuous_fst continuous_snd.fst continuous_snd.snd.fst
      continuous_snd.snd.snd.fst continuous_snd.snd.snd.snd
  let I := Icc (-R) R
  have hI : IsCompact I := isCompact_Icc
  obtain ⟨B, hB⟩ := (hI.prod (hI.prod (hI.prod (hI.prod hI))))
    |>.exists_bound_of_continuousOn hT.continuousOn
  have hmeas := (continuous_surfaceTangent ha hc hs hda hdp).aestronglyMeasurable (μ := volume)
  rw [eLpNorm_exponent_top hmeas]
  apply eLpNormEssSup_lt_top_of_ae_bound (C := B)
  refine ae_of_all _ (fun x => ?_)
  exact hB (a x, c x, s x, da x, dp x)
    ⟨abs_le.mp (haR x), abs_le.mp (hcR x), abs_le.mp (hsR x), abs_le.mp (hdaR x),
      abs_le.mp (hdpR x)⟩

/-- Both Euclidean derivative fields have finite essential suprema at every time before one. -/
theorem profile_derivativeSize_lt_top {t : ℝ} (ht : t < 1) :
    derivativeSize profile t < ∞ := by
  have hτ : 0 < 1 - t := sub_pos.mpr ht
  let R := max (Real.pi / 2) (max 1 (1 / (1 - t)))
  have hangleR (x : ℝ) : |angle t x| ≤ R := abs_angle_le.trans (le_max_left ..)
  have hcosR (x : ℝ) : |Real.cos (phase t x)| ≤ R :=
    (Real.abs_cos_le_one _).trans ((le_max_left ..).trans (le_max_right ..))
  have hsinR (x : ℝ) : |Real.sin (phase t x)| ≤ R :=
    (Real.abs_sin_le_one _).trans ((le_max_left ..).trans (le_max_right ..))
  have hratioR : 1 / (1 - t) ≤ R := (le_max_right ..).trans (le_max_right ..)
  have hbR (x : ℝ) : |(1 - t) / radiusSq t x| ≤ R := by
    rw [abs_of_nonneg (div_nonneg hτ.le (radiusSq_pos ht x).le)]
    apply le_trans _ hratioR
    rw [div_le_div_iff₀ (radiusSq_pos ht x) hτ, radiusSq]
    nlinarith [sq_nonneg x]
  have hdR (x : ℝ) : |x / radiusSq t x| ≤ R := by
    rw [abs_div, abs_of_pos (radiusSq_pos ht x)]
    apply le_trans _ hratioR
    rw [div_le_div_iff₀ (radiusSq_pos ht x) hτ, radiusSq]
    nlinarith [sq_nonneg (|x| - (1 - t)), sq_abs x, sq_nonneg x, sq_nonneg (1 - t)]
  have hangle : Continuous (angle t) :=
    continuous_iff_continuousAt.mpr (fun _ => (hasDerivAt_angle_x ht).continuousAt)
  have hphase : Continuous (phase t) :=
    continuous_iff_continuousAt.mpr (fun _ => (hasDerivAt_phase_x ht).continuousAt)
  have hD : Continuous (radiusSq t) := by unfold radiusSq; fun_prop
  have hb : Continuous (fun x => (1 - t) / radiusSq t x) :=
    continuous_const.div hD (fun x => (radiusSq_pos ht x).ne')
  have hd : Continuous (fun x => x / radiusSq t x) :=
    continuous_id.div hD (fun x => (radiusSq_pos ht x).ne')
  unfold derivativeSize
  apply ENNReal.add_lt_top.mpr
  constructor
  · rw [funext (timeDerivative_profile ht)]
    exact eLpNorm_surfaceTangent_lt_top hangle (Real.continuous_cos.comp hphase)
      (Real.continuous_sin.comp hphase) hd hb.neg hangleR hcosR hsinR hdR
      (by simpa only [abs_neg] using hbR)
  · rw [funext (spaceDerivative_profile ht)]
    exact eLpNorm_surfaceTangent_lt_top hangle (Real.continuous_cos.comp hphase)
      (Real.continuous_sin.comp hphase) hb hd hangleR hcosR hsinR hbR hdR

/-- The full derivative size dominates the essential norm of the third spatial component. -/
theorem profile_derivativeSize_lower {t : ℝ} (ht : t < 1) :
    ENNReal.ofReal (1 / (1 - t)) ≤ derivativeSize profile t := by
  rw [← eLpNorm_deriv_profile_third ht]
  have hspace : eLpNorm (fun x => deriv (fun y => profile t y 2) x) ∞ volume ≤
      eLpNorm (spaceDerivative profile t) ∞ volume :=
    eLpNorm_mono (continuous_deriv_profile_third ht).aestronglyMeasurable (μ := volume)
      (fun x => PiLp.norm_apply_le (spaceDerivative profile t x) 2)
  exact hspace.trans (le_add_left le_rfl)

/-- The full left limit of the time and space derivative norms is infinite. -/
theorem profile_catastrophe : Tendsto (derivativeSize profile) (𝓝[<] 1) (𝓝 ⊤) := by
  refine tendsto_nhds_top_mono tendsto_eLpNorm_deriv_profile_third ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  rw [eLpNorm_deriv_profile_third (mem_Iio.mp ht)]
  exact profile_derivativeSize_lower (mem_Iio.mp ht)

end Majda
