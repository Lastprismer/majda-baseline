import Majda.Solution
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.MeasureTheory.Measure.Lebesgue.Integral

/-! Uniformly local Sobolev estimates for the explicit solution, with translated cutoffs. -/

noncomputable section
open Set MeasureTheory Filter
open scoped Topology ContDiff

namespace Majda

/-- Coordinates used for differentiation in space. The first records position relative
to the cutoff center. The last two are the spatial derivatives of angle and phase. -/
private def liftCurve (t y x : ℝ) : Fin 6 → ℝ :=
  ![x - y, angle t x, Real.cos (phase t x), Real.sin (phase t x),
    (1 - t) / radiusSq t x, x / radiusSq t x]

private def liftField (z : Fin 6 → ℝ) : Fin 6 → ℝ :=
  ![1, z 4, -(z 3) * z 5, z 2 * z 5, -2 * z 4 * z 5, (z 4)^2 - (z 5)^2]

private lemma smooth_liftField : ContDiff ℝ ∞ liftField := by
  rw [contDiff_pi]
  intro j
  fin_cases j <;> simp [liftField] <;> fun_prop

private lemma liftCurve_ode {t : ℝ} (ht : t < 1) (y x : ℝ) :
    HasDerivAt (liftCurve t y) (liftField (liftCurve t y x)) x := by
  have hD : HasDerivAt (radiusSq t) (2*x) x := by
    refine ((hasDerivAt_const x ((1-t)^2)).add ((hasDerivAt_id x).pow 2)).congr_deriv ?_
    simp
  have hn := (radiusSq_pos ht x).ne'
  apply hasDerivAt_pi.mpr
  intro j
  fin_cases j
  · exact (hasDerivAt_id x).sub_const y
  · exact hasDerivAt_angle_x ht
  · exact (hasDerivAt_phase_x ht).cos
  · exact (hasDerivAt_phase_x ht).sin
  · change HasDerivAt (fun w => (1-t)/radiusSq t w)
      (-2 * ((1-t)/radiusSq t x) * (x/radiusSq t x)) x
    refine ((hasDerivAt_const x (1-t)).div hD hn).congr_deriv ?_
    ring
  · change HasDerivAt (fun w => w/radiusSq t w)
      (((1-t)/radiusSq t x)^2 - (x/radiusSq t x)^2) x
    refine ((hasDerivAt_id x).div hD hn).congr_deriv ?_
    simp only [id_eq, one_mul]
    field_simp [hn]
    unfold radiusSq
    ring

/-- Each derivative of a smooth observable along the lifted solution is a smooth
observable on the same finite-dimensional space. -/
private lemma observable_jet (H : (Fin 6 → ℝ) → ℝ) (hH : ContDiff ℝ ∞ H) (k : ℕ) :
    ∃ G : (Fin 6 → ℝ) → ℝ, ContDiff ℝ ∞ G ∧ ∀ t < 1, ∀ y,
      iteratedDeriv k (H ∘ liftCurve t y) = G ∘ liftCurve t y := by
  induction k with
  | zero => exact ⟨H, hH, by simp⟩
  | succ k ih =>
    obtain ⟨G, hG, hj⟩ := ih
    refine ⟨fun z => fderiv ℝ G z (liftField z),
      (hG.fderiv_right (m := ∞) (by simp)).clm_apply smooth_liftField, ?_⟩
    intro t ht y
    rw [iteratedDeriv_succ, hj t ht y]
    funext x
    exact ((hG.differentiable (by simp) (liftCurve t y x)).hasFDerivAt.comp_hasDerivAt
      x (liftCurve_ode ht y x)).deriv

private def cutoffObservable (χ : ℝ → ℝ) (i : Fin 3) (z : Fin 6 → ℝ) : ℝ :=
  χ (z 0) * ![Real.exp (-(z 1)) * z 2, Real.exp (-(z 1)) * z 3, Real.sin (z 1)] i

private lemma cutoffObservable_smooth {χ : ℝ → ℝ} (hχ : ContDiff ℝ ∞ χ) (i : Fin 3) :
    ContDiff ℝ ∞ (cutoffObservable χ i) := by
  unfold cutoffObservable
  fin_cases i <;> simp <;> fun_prop

private lemma cutoffObservable_eq (χ : ℝ → ℝ) (i : Fin 3) (t y : ℝ) :
    (fun x => χ (x-y) * profile t x i) = cutoffObservable χ i ∘ liftCurve t y := by
  fin_cases i <;> rfl

private lemma liftCurve_mem_box {T t y x R : ℝ} (hT : T < 1) (ht : t ≤ T)
    (hx : x ∈ Icc (y-R) (y+R)) :
    let M := max R (max (Real.pi / 2) (max 1 (1 / (1-T))))
    liftCurve t y x ∈ Icc (fun _ => -M) (fun _ => M) := by
  let M := max R (max (Real.pi / 2) (max 1 (1 / (1-T))))
  have hR : R ≤ M := le_max_left ..
  have hπ : Real.pi / 2 ≤ M := le_trans (le_max_left ..) (le_max_right ..)
  have h1 : 1 ≤ M := le_trans (le_max_left ..) <| le_trans (le_max_right ..) (le_max_right ..)
  have hT' : 1/(1-T) ≤ M := le_trans (le_max_right ..) <|
    le_trans (le_max_right ..) (le_max_right ..)
  have hτ : 0 < 1 - t := by linarith
  have hD := radiusSq_pos (lt_of_le_of_lt ht hT) x
  have hr : 1 / (1 - t) ≤ M := le_trans (one_div_le_one_div_of_le (by linarith) (by linarith)) hT'
  have hb : |(1-t)/radiusSq t x| ≤ M := by
    rw [abs_of_nonneg (div_nonneg hτ.le hD.le)]
    apply le_trans _ hr
    rw [div_le_div_iff₀ hD hτ]
    unfold radiusSq
    nlinarith [sq_nonneg x]
  have hd : |x / radiusSq t x| ≤ M := by
    rw [abs_div, abs_of_pos hD]
    apply le_trans _ hr
    rw [div_le_div_iff₀ hD hτ]
    unfold radiusSq
    nlinarith [sq_nonneg (|x| - (1-t)), sq_abs x, sq_nonneg x, sq_nonneg (1-t)]
  have hz : ∀ j, |liftCurve t y x j| ≤ M := by
    intro j
    fin_cases j
    · change |x-y| ≤ M
      exact abs_le.mpr ⟨by linarith [hx.1], by linarith [hx.2]⟩
    · exact abs_angle_le.trans hπ
    · exact (Real.abs_cos_le_one _).trans h1
    · exact (Real.abs_sin_le_one _).trans h1
    · exact hb
    · exact hd
  exact ⟨fun j => (abs_le.mp (hz j)).1, fun j => (abs_le.mp (hz j)).2⟩

/-- The localized derivative vanishes wherever the cutoff vanishes on a neighborhood. -/
private lemma localizedDerivative_zero {R y x : ℝ} {χ : ℝ → ℝ}
    (hsupp : ∀ w, w ∉ Icc (-R) R → χ w = 0) (u : ℝ → State)
    (i : Fin 3) (k : ℕ) (hx : x ∉ Icc (y-R) (y+R)) :
    iteratedDeriv k (fun w => χ (w-y) * u w i) x = 0 := by
  have hloc : (fun w => χ (w-y) * u w i) =ᶠ[𝓝 x] 0 := by
    filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hx] with w hw
    have hw' : w - y ∉ Icc (-R) R := by
      intro hh
      exact hw ⟨by linarith [hh.1], by linarith [hh.2]⟩
    simp [hsupp _ hw']
  simp [hloc.iteratedDeriv_eq k]

/-- The squared classical derivative of one localized component, at derivative order `k`.
Smoothness identifies these with the weak derivatives in the integer-order Sobolev norm. -/
def localizedDerivativeSq (χ : ℝ → ℝ) (u : ℝ → State) (i : Fin 3) (k : ℕ) (y x : ℝ) : ℝ :=
  (iteratedDeriv k (fun w => χ (w-y) * u w i) x)^2

/-- Every translated smooth cutoff supported in [-R,R] has uniform derivative
energies, simultaneously over translations and times t ≤ T < 1. -/
theorem profile_uniform_cutoff_energy {T R : ℝ} (hT : T < 1) (hR : 0 ≤ R)
    {χ : ℝ → ℝ} (hχ : ContDiff ℝ ∞ χ) (hsupp : ∀ w, w ∉ Icc (-R) R → χ w = 0)
    (i : Fin 3) (k : ℕ) :
    ∃ C : ℝ, ∀ t ≤ T, ∀ y : ℝ,
      Integrable (localizedDerivativeSq χ (profile t) i k y) ∧
      (∫ x, localizedDerivativeSq χ (profile t) i k y x) ≤ C := by
  obtain ⟨G, hG, hj⟩ := observable_jet _ (cutoffObservable_smooth hχ i) k
  let M := max R (max (Real.pi / 2) (max 1 (1/(1-T))))
  obtain ⟨b, hb⟩ := (isCompact_Icc (a := fun _ : Fin 6 => -M) (b := fun _ => M))
    |>.exists_bound_of_continuousOn hG.continuous.continuousOn
  refine ⟨(2*R) * b^2, ?_⟩
  intro t ht y
  let f := localizedDerivativeSq χ (profile t) i k y
  let W := Icc (y-R) (y+R)
  have he (x : ℝ) : f x = (G (liftCurve t y x))^2 := by
    unfold f localizedDerivativeSq
    rw [cutoffObservable_eq, hj t (ht.trans_lt hT)]
    rfl
  have hc : Continuous f := by
    apply continuous_iff_continuousAt.mpr
    intro x
    rw [show f = fun x => (G (liftCurve t y x))^2 from funext he]
    exact (hG.continuous.continuousAt.comp (liftCurve_ode (ht.trans_lt hT) y x).continuousAt).pow 2
  have hz (x : ℝ) (hx : x ∉ W) : f x = 0 := by
    simp [f, localizedDerivativeSq, localizedDerivative_zero hsupp (profile t) i k hx]
  have hI : IntegrableOn f W := hc.continuousOn.integrableOn_compact isCompact_Icc
  have hglob : Integrable f := by
    rw [← integrableOn_univ, ← union_compl_self W]
    exact hI.union (by
      apply IntegrableOn.congr_fun (g := f) (f := fun _ => (0 : ℝ))
        (integrableOn_zero) _ measurableSet_Icc.compl
      intro x hx
      exact (hz x hx).symm)
  refine ⟨hglob, ?_⟩
  change (∫ x, f x) ≤ _
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hz]
  calc
    _ ≤ ∫ _ in W, b^2 := by
      apply setIntegral_mono_on hI (integrableOn_const (measure_Icc_lt_top.ne)) measurableSet_Icc
      intro x hx
      rw [he]
      have hb' := hb _ (liftCurve_mem_box hT ht hx)
      rw [Real.norm_eq_abs] at hb'
      exact sq_le_sq' (abs_le.mp hb').1 (abs_le.mp hb').2
    _ = _ := by
      rw [setIntegral_const, Real.volume_real_Icc_of_le (by linarith : y-R ≤ y+R)]
      rw [smul_eq_mul]
      ring

/-- For a fixed localization, every spatial derivative varies continuously in local
L² as time varies below the singular time. The limit is the squared L² difference. -/
theorem profile_tendsto_localized_derivative_L2 {t₀ : ℝ} (ht₀ : t₀ < 1)
    {R : ℝ} {χ : ℝ → ℝ} (hχ : ContDiff ℝ ∞ χ) (hsupp : ∀ w, w ∉ Icc (-R) R → χ w = 0)
    (y : ℝ) (i : Fin 3) (k : ℕ) :
    Tendsto (fun t => ∫ x : ℝ, (iteratedDeriv k (fun w => χ (w-y) * profile t w i) x -
      iteratedDeriv k (fun w => χ (w-y) * profile t₀ w i) x)^2) (𝓝 t₀) (𝓝 0) := by
  let D (t x : ℝ) := iteratedDeriv k (fun w => χ (w-y) * profile t w i) x
  obtain ⟨G, hG, hj⟩ := observable_jet _ (cutoffObservable_smooth hχ i) k
  have hj' {t : ℝ} (ht : t < 1) (x : ℝ) : D t x = G (liftCurve t y x) := by
    unfold D
    rw [cutoffObservable_eq, hj t ht y]
    rfl
  have hc : ContinuousOn (fun z : ℝ × ℝ => D z.1 z.2) (Iio 1 ×ˢ univ) := by
    refine ContinuousOn.congr (f := fun z => G (liftCurve z.1 y z.2)) ?_ (fun z hz => hj' hz.1 _)
    intro z hz
    have hn : 1-z.1 ≠ 0 := (sub_pos.mpr hz.1).ne'
    have hD : radiusSq z.1 z.2 ≠ 0 := (radiusSq_pos hz.1 _).ne'
    apply (hG.continuous.continuousAt.comp ?_).continuousWithinAt
    apply continuousAt_pi.mpr
    intro j
    fin_cases j <;> simp [liftCurve, angle, phase, radiusSq] <;>
      fun_prop (disch := first | exact hn | exact hD)
  have h0 : Continuous (fun x => D t₀ x) := by
    rw [show (fun x => D t₀ x) = G ∘ liftCurve t₀ y from funext (hj' ht₀)]
    exact hG.continuous.comp (continuous_iff_continuousAt.mpr
      (fun x => (liftCurve_ode ht₀ y x).continuousAt))
  let F (t x : ℝ) := (D t x - D t₀ x)^2
  have hparam : ContinuousOn (fun t => ∫ x, F t x) (Iio 1) := by
    apply continuousOn_integral_of_compact_support (k := Icc (y-R) (y+R)) isCompact_Icc
    · exact (hc.sub (h0.comp continuous_snd).continuousOn).pow 2
    · intro t x _ hx
      simp [F, D, localizedDerivative_zero hsupp _ i k hx]
  have ht := hparam.continuousAt (isOpen_Iio.mem_nhds ht₀)
  simpa [ContinuousAt, F, D] using ht

/-- Coordinatewise integer-order uniformly local Sobolev condition for smooth data.
Each translate of the cutoff is measured in the global L² derivative norm.
There are finitely many components and orders, so individual uniform bounds suffice. -/
def UniformlyLocalH2 (u : ℝ → State) : Prop :=
  ContDiff ℝ ∞ u ∧ ∀ χ : ℝ → ℝ, ContDiff ℝ ∞ χ →
    (∀ w, w ∉ Icc (-1 : ℝ) 1 → χ w = 0) →
    ∀ i : Fin 3, ∀ k : ℕ, k ≤ 2 → ∃ C : ℝ, ∀ y : ℝ,
    Integrable (localizedDerivativeSq χ u i k y) ∧ (∫ x, localizedDerivativeSq χ u i k y x) ≤ C

theorem profile_mem_uniformlyLocalH2 {t : ℝ} (ht : t < 1) :
    UniformlyLocalH2 (profile t) := by
  constructor
  · rw [contDiff_iff_contDiffAt]
    intro x
    exact (contDiffAt_profile (x := x) ht).comp x (contDiffAt_const.prodMk contDiffAt_id)
  · intro χ hχ hs i k _
    obtain ⟨C, hC⟩ := profile_uniform_cutoff_energy (R := 1) ht (by norm_num) hχ hs i k
    exact ⟨C, hC _ le_rfl⟩

end Majda
