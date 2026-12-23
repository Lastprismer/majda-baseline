import Majda.Regularity
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! Strong time differentiation of the spatially localized solution before blow-up. -/

noncomputable section
open Set MeasureTheory Filter
open scoped Topology ContDiff

namespace Majda

/-- The spatial derivative of a component after multiplication by a translated cutoff. -/
def localizedJet (χ : ℝ → ℝ) (y : ℝ) (i : Fin 3) (k : ℕ) (t x : ℝ) : ℝ :=
  iteratedDeriv k (fun w => χ (w-y) * profile t w i) x

private lemma smooth_space_partial {f : ℝ → ℝ → ℝ} {z : ℝ × ℝ}
    (hf : ContDiffAt ℝ ∞ (Function.uncurry f) z) :
    ContDiffAt ℝ ∞ (fun p : ℝ × ℝ => deriv (f p.1) p.2) z := by
  have h : ContDiffAt ℝ ∞ (fun q : (ℝ × ℝ) × ℝ => f q.1.1 q.2) (z, z.2) :=
    hf.comp (z, z.2) ((contDiffAt_fst.comp _ contDiffAt_fst).prodMk contDiffAt_snd)
  exact (h.fderiv (f := fun p : ℝ × ℝ => f p.1) (g := Prod.snd) contDiffAt_snd
    (by simp : ∞ + 1 ≤ (∞ : ℕ∞ω))).clm_apply (g := fun _ => (1 : ℝ)) contDiffAt_const

private lemma smooth_time_partial {f : ℝ → ℝ → ℝ} {z : ℝ × ℝ}
    (hf : ContDiffAt ℝ ∞ (Function.uncurry f) z) :
    ContDiffAt ℝ ∞ (fun p : ℝ × ℝ => deriv (fun s => f s p.2) p.1) z := by
  have h : ContDiffAt ℝ ∞ (fun q : (ℝ × ℝ) × ℝ => f q.2 q.1.2) (z, z.1) :=
    hf.comp (z, z.1) (contDiffAt_snd.prodMk (contDiffAt_snd.comp _ contDiffAt_fst))
  exact (h.fderiv (f := fun p : ℝ × ℝ => fun s => f s p.2) (g := Prod.fst) contDiffAt_fst
    (by simp : ∞ + 1 ≤ (∞ : ℕ∞ω))).clm_apply (g := fun _ => (1 : ℝ)) contDiffAt_const

private lemma localizedJet_smooth {χ : ℝ → ℝ} (hχ : ContDiff ℝ ∞ χ)
    (y : ℝ) (i : Fin 3) (k : ℕ) {z : ℝ × ℝ} (hz : z.1 < 1) :
    ContDiffAt ℝ ∞ (Function.uncurry (localizedJet χ y i k)) z := by
  change ContDiffAt ℝ ∞ (fun p : ℝ × ℝ => iteratedDeriv k (fun w => χ (w-y) * profile p.1 w i) p.2) z
  induction k with
  | zero =>
    simpa [localizedJet, Function.uncurry] using
      (hχ.contDiffAt.comp z (contDiffAt_snd.sub contDiffAt_const)).mul
        ((contDiffAt_pi.mp (contDiffAt_profile (x := z.2) hz)) i)
  | succ k ih =>
    simp only [iteratedDeriv_succ]
    exact smooth_space_partial (f := fun t => iteratedDeriv k (fun w => χ (w-y) * profile t w i)) ih

private lemma localizedJet_zero {χ : ℝ → ℝ} {R : ℝ}
    (hχ : ∀ w, w ∉ Icc (-R) R → χ w = 0) (y : ℝ) (i : Fin 3) (k : ℕ)
    {x : ℝ} (hx : x ∉ Icc (y-R) (y+R)) (t : ℝ) : localizedJet χ y i k t x = 0 := by
  have he : (fun w => χ (w-y) * profile t w i) =ᶠ[𝓝 x] 0 := by
    filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hx] with w hw
    have : w-y ∉ Icc (-R) R := fun h => hw ⟨by linarith [h.1], by linarith [h.2]⟩
    simp [hχ _ this]
  simp [localizedJet, he.iteratedDeriv_eq k]

/-- Time derivative of the localized spatial jet. -/
def localizedJetDt (χ : ℝ → ℝ) (y : ℝ) (i : Fin 3) (k : ℕ) (t x : ℝ) : ℝ :=
  deriv (fun s => localizedJet χ y i k s x) t

private lemma localizedJetDt_zero {χ : ℝ → ℝ} {R : ℝ}
    (hχ : ∀ w, w ∉ Icc (-R) R → χ w = 0) (y : ℝ) (i : Fin 3) (k : ℕ)
    {x : ℝ} (hx : x ∉ Icc (y-R) (y+R)) (t : ℝ) : localizedJetDt χ y i k t x = 0 := by
  simp [localizedJetDt, localizedJet_zero hχ y i k hx]

/-- Joint smoothness makes the time derivative continuous in each localized spatial L² norm. -/
theorem profile_tendsto_localizedJetDt_L2 {t₀ : ℝ} (ht₀ : t₀ < 1)
    {χ : ℝ → ℝ} {R : ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : ∀ w, w ∉ Icc (-R) R → χ w = 0)
    (y : ℝ) (i : Fin 3) (k : ℕ) :
    Tendsto (fun t => ∫ x, (localizedJetDt χ y i k t x - localizedJetDt χ y i k t₀ x)^2)
      (𝓝 t₀) (𝓝 0) := by
  let D := localizedJetDt χ y i k
  have hd {p : ℝ × ℝ} (hp : p.1 < 1) : ContinuousAt (Function.uncurry D) p :=
    (smooth_time_partial (localizedJet_smooth hχ y i k hp)).continuousAt
  have h₀ : Continuous (D t₀) := continuous_iff_continuousAt.mpr fun x =>
    (hd (p := (t₀, x)) ht₀).comp (continuousAt_const.prodMk continuousAt_id)
  have h : ContinuousOn (fun t => ∫ x, (D t x - D t₀ x)^2) (Iio 1) := by
    apply continuousOn_integral_of_compact_support (k := Icc (y-R) (y+R)) isCompact_Icc
    · intro p hp
      exact (((hd hp.1).sub (h₀.comp continuous_snd).continuousAt).pow 2).continuousWithinAt
    · intro t x _ hx
      simp [D, localizedJetDt_zero hs y i k hx]
  simpa [ContinuousAt, D] using h.continuousAt (isOpen_Iio.mem_nhds ht₀)

/-- At every time before blow-up the ordinary time difference quotients converge strongly
in the localized L² norm of every spatial derivative. In particular orders zero and one
are the two terms of the local H¹ norm. -/
theorem profile_tendsto_localizedJet_differenceQuotient_L2 {t₀ : ℝ} (ht₀ : t₀ < 1)
    {χ : ℝ → ℝ} {R : ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : ∀ w, w ∉ Icc (-R) R → χ w = 0)
    (y : ℝ) (i : Fin 3) (k : ℕ) :
    Tendsto (fun t => ∫ x, ((localizedJet χ y i k t x - localizedJet χ y i k t₀ x) /
      (t-t₀) - localizedJetDt χ y i k t₀ x)^2) (𝓝[≠] t₀) (𝓝 0) := by
  let F := localizedJet χ y i k
  let D := localizedJetDt χ y i k
  let E (t x : ℝ) := ((F t x - F t₀ x) / (t-t₀) - D t₀ x)^2
  let J := Icc (t₀-1) ((t₀+1)/2)
  let K := Icc (y-R) (y+R)
  have hj {t : ℝ} (ht : t ∈ J) : t < 1 := by linarith [ht.2]
  have hj₀ : t₀ ∈ J := ⟨by linarith, by linarith⟩
  have hnear : ∀ᶠ t in 𝓝[≠] t₀, t ∈ J :=
    mem_nhdsWithin_of_mem_nhds (Icc_mem_nhds (by linarith) (by linarith))
  have hf {p : ℝ × ℝ} (hp : p.1 < 1) : ContDiffAt ℝ ∞ (Function.uncurry F) p :=
    localizedJet_smooth hχ y i k hp
  have hd {p : ℝ × ℝ} (hp : p.1 < 1) : ContinuousAt (Function.uncurry D) p :=
    (smooth_time_partial (hf hp)).continuousAt
  have hFx {t : ℝ} (ht : t < 1) : Continuous (F t) := continuous_iff_continuousAt.mpr
    fun x => (hf (p := (t,x)) ht).continuousAt.comp (continuousAt_const.prodMk continuousAt_id)
  have hDx : Continuous (D t₀) := continuous_iff_continuousAt.mpr fun x =>
    (hd (p := (t₀,x)) ht₀).comp (continuousAt_const.prodMk continuousAt_id)
  have hder {t : ℝ} (ht : t < 1) (x : ℝ) : HasDerivAt (fun s => F s x) (D t x) t := by
    have hslice : ContDiffAt ℝ ∞ (fun s => F s x) t :=
      (hf (p := (t,x)) ht).comp t (contDiffAt_id.prodMk contDiffAt_const)
    exact (hslice.differentiableAt (by simp)).hasDerivAt
  obtain ⟨B, hB⟩ := (isCompact_Icc.prod isCompact_Icc : IsCompact (J ×ˢ K)).exists_bound_of_continuousOn
    (f := Function.uncurry D) (fun p hp => (hd (hj hp.1)).continuousWithinAt)
  suffices h : Tendsto (fun t => ∫ x, E t x) (𝓝[≠] t₀) (𝓝 (∫ _ : ℝ, (0 : ℝ))) by
    simpa only [integral_zero] using h
  apply tendsto_integral_filter_of_dominated_convergence (μ := volume)
    (F := E) (f := fun _ => (0 : ℝ)) (l := 𝓝[≠] t₀) (K.indicator (fun _ => (B+B)^2))
  · filter_upwards [hnear] with t ht
    exact ((((hFx (hj ht)).sub (hFx ht₀)).div_const _ |>.sub hDx).pow 2).aestronglyMeasurable
  · filter_upwards [hnear, self_mem_nhdsWithin] with t ht hne
    apply Eventually.of_forall
    intro x
    by_cases hx : x ∈ K
    · rw [indicator_of_mem hx]
      have hb (s : ℝ) (hs' : s ∈ J) : ‖D s x‖ ≤ B := hB (s,x) ⟨hs', hx⟩
      have hlip := (convex_Icc (𝕜 := ℝ) ..).norm_image_sub_le_of_norm_deriv_le
        (f := fun s => F s x) (fun s hs' => (hder (hj hs') x).differentiableAt) hb hj₀ ht
      have hq : ‖(F t x - F t₀ x) / (t-t₀)‖ ≤ B := by
        rw [norm_div, div_le_iff₀ (norm_pos_iff.mpr (sub_ne_zero.mpr hne))]
        exact hlip
      have he := (norm_sub_le ((F t x - F t₀ x) / (t-t₀)) (D t₀ x)).trans
        (add_le_add hq (hb _ hj₀))
      exact (norm_pow _ _).le.trans (pow_le_pow_left₀ (norm_nonneg _) he 2)
    · simp [E, F, D, indicator_of_notMem hx, localizedJet_zero hs y i k hx,
        localizedJetDt_zero hs y i k hx]
  · exact (integrable_indicator_iff measurableSet_Icc).mpr
      (integrableOn_const measure_Icc_lt_top.ne)
  · apply Eventually.of_forall
    intro x
    have h := hasDerivAt_iff_tendsto_slope.mp (hder ht₀ x)
    simpa [slope_def_field, E] using (h.sub (tendsto_const_nhds (x := D t₀ x))).pow 2

private lemma mixed_partials {f : ℝ → ℝ → ℝ}
    (hf : ∀ z : ℝ × ℝ, z.1 < 1 → ContDiffAt ℝ ∞ (Function.uncurry f) z)
    {t : ℝ} (ht : t < 1) (x : ℝ) :
    deriv (fun s => deriv (f s) x) t = deriv (fun w => deriv (fun s => f s w) t) x := by
  let g := Function.uncurry f
  let A := fderiv ℝ g
  let eₜ : ℝ × ℝ := (1,0)
  let eₓ : ℝ × ℝ := (0,1)
  have H {s : ℝ} (hs : s < 1) (w : ℝ) : HasFDerivAt g (A (s,w)) (s,w) :=
    (hf (s,w) hs).differentiableAt (by simp) |>.hasFDerivAt
  have hsx {s : ℝ} (hs : s < 1) :
      deriv (f s) x = A (s,x) eₓ :=
    ((H hs x).comp_hasDerivAt x ((hasDerivAt_const x s).prodMk (hasDerivAt_id x))).deriv
  have htx (w : ℝ) : deriv (fun s => f s w) t = A (t,w) eₜ :=
    (H ht w |>.comp_hasDerivAt (l := g) (f := fun s => (s,w)) t ((hasDerivAt_id t).prodMk (hasDerivAt_const t w))).deriv
  have hA : HasFDerivAt A (fderiv ℝ A (t,x)) (t,x) :=
    ((hf (t,x) ht).fderiv_right (m := ∞) (by simp)).differentiableAt (by simp) |>.hasFDerivAt
  have h₁ : HasDerivAt (fun s => A (s,x)) (fderiv ℝ A (t,x) eₜ) t :=
    hA.comp_hasDerivAt t ((hasDerivAt_id t).prodMk (hasDerivAt_const t x))
  have h₂ : HasDerivAt (fun w => A (t,w)) (fderiv ℝ A (t,x) eₓ) x :=
    hA.comp_hasDerivAt x ((hasDerivAt_const x t).prodMk (hasDerivAt_id x))
  have he : (fun s => deriv (f s) x) =ᶠ[𝓝 t] (fun s => A (s,x) eₓ) :=
    (eventually_lt_nhds ht).mono fun s hs => hsx hs
  rw [he.deriv_eq, funext htx, (h₁.clm_apply (hasDerivAt_const t eₓ)).deriv,
    (h₂.clm_apply (hasDerivAt_const x eₜ)).deriv]
  simpa only [map_zero, add_zero] using
    (hf (t,x) ht).isSymmSndFDerivAt (by simp) eₜ eₓ

/-- Exchanging the time derivative with the spatial derivatives identifies the strong
limit with the classical derivatives of the localized time derivative of the profile. -/
theorem localizedJetDt_eq {χ : ℝ → ℝ} (hχ : ContDiff ℝ ∞ χ)
    (y : ℝ) (i : Fin 3) (k : ℕ) {t : ℝ} (ht : t < 1) (x : ℝ) :
    localizedJetDt χ y i k t x =
      iteratedDeriv k (fun w => χ (w-y) * deriv (fun s => profile s w i) t) x := by
  induction k generalizing x with
  | zero =>
    have hp : ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => profile z.1 z.2 i) (t,x) :=
      (contDiffAt_pi.mp (contDiffAt_profile (x := x) ht)) i
    have hf : ContDiffAt ℝ ∞ (fun s => profile s x i) t :=
      hp.comp (f := fun s : ℝ => (s,x)) (g := fun z : ℝ × ℝ => profile z.1 z.2 i)
        t (contDiffAt_id.prodMk contDiffAt_const)
    simp only [localizedJetDt, localizedJet, iteratedDeriv_zero]
    exact deriv_const_mul _ (hf.differentiableAt (by simp))
  | succ k ih =>
    have he := mixed_partials (f := localizedJet χ y i k)
      (fun z hz => localizedJet_smooth hχ y i k hz) ht x
    rw [iteratedDeriv_succ]
    simp only [localizedJetDt, localizedJet, iteratedDeriv_succ]
    change deriv (fun s => deriv (localizedJet χ y i k s) x) t = _
    rw [he]
    exact congrArg (fun a : ℝ → ℝ => deriv a x) (funext ih)

/-- Each time derivative, with each spatial derivative and localization, belongs to L². -/
theorem profile_localizedJetDt_memLp {χ : ℝ → ℝ} {R : ℝ}
    (hχ : ContDiff ℝ ∞ χ) (hs : ∀ w, w ∉ Icc (-R) R → χ w = 0)
    (y : ℝ) (i : Fin 3) (k : ℕ) {t : ℝ} (ht : t < 1) :
    MemLp (localizedJetDt χ y i k t) 2 volume := by
  have hc : Continuous (localizedJetDt χ y i k t) := continuous_iff_continuousAt.mpr fun x =>
    (smooth_time_partial (localizedJet_smooth hχ y i k (z := (t,x)) ht)).continuousAt.comp
      (continuousAt_const.prodMk continuousAt_id)
  apply hc.memLp_of_hasCompactSupport
  apply HasCompactSupport.intro (K := Icc (y-R) (y+R)) isCompact_Icc
  exact fun x hx => localizedJetDt_zero hs y i k hx t

/-- The spatial derivatives entering one cutoff Sobolev norm of a general flow. -/
def cutoffSpatialJet (U : ℝ → ℝ → State) (χ : ℝ → ℝ) (y : ℝ) (i : Fin 3)
    (k : ℕ) (t x : ℝ) : ℝ :=
  iteratedDeriv k (fun w => χ (w-y) * U t w i) x

/-- The same derivatives of the physical time derivative of the flow. -/
def cutoffTimeJet (U : ℝ → ℝ → State) (χ : ℝ → ℝ) (y : ℝ) (i : Fin 3)
    (k : ℕ) (t x : ℝ) : ℝ :=
  iteratedDeriv k (fun w => χ (w-y) * deriv (fun s => U s w i) t) x

/-- Integer-order coordinates for the three regularity requirements on one closed
time interval and with one cutoff. The energy bound is uniform over time and center.
The continuity and differentiation limits are taken separately at each fixed center. -/
structure CutoffSlabRegularity (U : ℝ → ℝ → State) (S : ℝ) (χ : ℝ → ℝ) : Prop where
  uniformEnergy : ∀ i k, k ≤ 2 → ∃ C : ℝ, ∀ t ∈ Icc 0 S, ∀ y : ℝ,
    Integrable (localizedDerivativeSq χ (U t) i k y) ∧
      (∫ x, localizedDerivativeSq χ (U t) i k y x) ≤ C
  spaceContinuous : ∀ t₀ ∈ Icc 0 S, ∀ y i k, k ≤ 2 →
    Tendsto (fun t => ∫ x, (cutoffSpatialJet U χ y i k t x - cutoffSpatialJet U χ y i k t₀ x)^2)
      (𝓝[Icc 0 S] t₀) (𝓝 0)
  timeMemLp : ∀ t ∈ Icc 0 S, ∀ y i k, k ≤ 1 → MemLp (cutoffTimeJet U χ y i k t) 2 volume
  timeDerivative : ∀ t₀ ∈ Icc 0 S, ∀ y i k, k ≤ 1 →
    Tendsto (fun t => ∫ x, ((cutoffSpatialJet U χ y i k t x - cutoffSpatialJet U χ y i k t₀ x) /
      (t-t₀) - cutoffTimeJet U χ y i k t₀ x)^2) (𝓝[Icc 0 S \ {t₀}] t₀) (𝓝 0)
  timeContinuous : ∀ t₀ ∈ Icc 0 S, ∀ y i k, k ≤ 1 →
    Tendsto (fun t => ∫ x, (cutoffTimeJet U χ y i k t x - cutoffTimeJet U χ y i k t₀ x)^2)
      (𝓝[Icc 0 S] t₀) (𝓝 0)

/-- The uniformly local H² bound, C([0,S],H²loc) and C¹([0,S],H¹loc) on
each closed slab [0,S] with S<T, in smooth-cutoff coordinates. -/
structure SlabRegularity (U : ℝ → ℝ → State) (T : ℝ) : Prop where
  onCutoff : ∀ S ∈ Ico 0 T, ∀ (R : ℝ), 0 ≤ R → ∀ χ : ℝ → ℝ, ContDiff ℝ ∞ χ →
    (∀ w, w ∉ Icc (-R) R → χ w = 0) → CutoffSlabRegularity U S χ

theorem profile_slabRegularity : SlabRegularity profile 1 := by
  constructor
  intro S hS R hR χ hχ hs
  have ht {t : ℝ} (h : t ∈ Icc 0 S) : t < 1 := h.2.trans_lt hS.2
  have he (y : ℝ) (i : Fin 3) (k : ℕ) {t : ℝ} (h : t < 1) :
      cutoffTimeJet profile χ y i k t = localizedJetDt χ y i k t :=
    funext fun x => (localizedJetDt_eq hχ y i k h x).symm
  constructor
  · intro i k _
    obtain ⟨C, hC⟩ := profile_uniform_cutoff_energy hS.2 hR hχ hs i k
    exact ⟨C, fun t h y => hC t h.2 y⟩
  · intro t₀ h₀ y i k _
    exact (profile_tendsto_localized_derivative_L2 (ht h₀) hχ hs y i k).mono_left nhdsWithin_le_nhds
  · intro t h y i k _
    rw [he y i k (ht h)]
    exact profile_localizedJetDt_memLp hχ hs y i k (ht h)
  · intro t₀ h₀ y i k _
    rw [he y i k (ht h₀)]
    exact (profile_tendsto_localizedJet_differenceQuotient_L2 (ht h₀) hχ hs y i k).mono_left
      (nhdsWithin_mono _ (fun _ h => h.2))
  · intro t₀ h₀ y i k _
    rw [he y i k (ht h₀)]
    apply ((profile_tendsto_localizedJetDt_L2 (ht h₀) hχ hs y i k).mono_left
      nhdsWithin_le_nhds).congr'
    filter_upwards [self_mem_nhdsWithin] with t h
    rw [he y i k (ht h)]

end Majda
