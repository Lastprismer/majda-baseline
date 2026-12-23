import Majda.Basic

/-! The explicit solution and its conservation law on the characteristic surface. -/

namespace Majda

open scoped ContDiff

noncomputable section

/-- The squared modulus of the complex number `(1 - t) + ix`. -/
def radiusSq (t x : ℝ) : ℝ := (1 - t)^2 + x^2

def angle (t x : ℝ) : ℝ := Real.arctan (x / (1 - t))

def phase (t x : ℝ) : ℝ := Real.log (radiusSq t x) / 2

/-- The explicit solution in real coordinates. -/
def profile (t x : ℝ) : State := surface (angle t x) (phase t x)

/-- The prescribed surface trace of the flux evaluated on the explicit solution. -/
def profileFlux (t x : ℝ) : State := surfaceFlux (angle t x) (phase t x)

lemma radiusSq_pos {t : ℝ} (ht : t < 1) (x : ℝ) : 0 < radiusSq t x := by
  unfold radiusSq
  have h : 0 < 1 - t := sub_pos.mpr ht
  positivity

theorem abs_angle_le {t x : ℝ} : |angle t x| ≤ Real.pi / 2 := by
  exact abs_le.mpr ⟨(Real.neg_pi_div_two_lt_arctan _).le, (Real.arctan_lt_pi_div_two _).le⟩

lemma hasDerivAt_angle_t {t x : ℝ} (ht : t < 1) :
    HasDerivAt (fun s => angle s x) (x / radiusSq t x) t := by
  have hτ : 1 - t ≠ 0 := (sub_pos.mpr ht).ne'
  have hratio := (hasDerivAt_const t x).div ((hasDerivAt_const t (1 : ℝ)).sub
    (hasDerivAt_id t)) hτ
  refine ((Real.hasDerivAt_arctan (x / (1 - t))).comp t hratio).congr_deriv ?_
  simp only [radiusSq, Pi.sub_apply, id, zero_sub, zero_mul, mul_neg, mul_one,
    sub_neg_eq_add, zero_add]
  have hratio_pos : 0 < 1 + (x / (1 - t)) ^ 2 := by positivity
  field_simp [hratio_pos.ne', hτ]

lemma hasDerivAt_angle_x {t x : ℝ} (ht : t < 1) :
    HasDerivAt (angle t) ((1 - t) / radiusSq t x) x := by
  have hτ : 1 - t ≠ 0 := (sub_pos.mpr ht).ne'
  have hratio := (hasDerivAt_id x).div_const (1 - t)
  refine ((Real.hasDerivAt_arctan (x / (1 - t))).comp x hratio).congr_deriv ?_
  unfold radiusSq
  have hratio_pos : 0 < 1 + (x / (1 - t)) ^ 2 := by positivity
  field_simp [hratio_pos.ne', hτ]

lemma hasDerivAt_phase_t {t x : ℝ} (ht : t < 1) :
    HasDerivAt (fun s => phase s x) (-((1 - t) / radiusSq t x)) t := by
  have hD := (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).pow 2).add
    (hasDerivAt_const t (x^2))
  refine (((Real.hasDerivAt_log (radiusSq_pos ht x).ne').comp t hD).div_const 2).congr_deriv ?_
  norm_num [Pi.sub_apply, id]
  ring

lemma hasDerivAt_phase_x {t x : ℝ} (ht : t < 1) :
    HasDerivAt (phase t) (x / radiusSq t x) x := by
  have hD := (hasDerivAt_const x ((1 - t)^2)).add ((hasDerivAt_id x).pow 2)
  refine (((Real.hasDerivAt_log (radiusSq_pos ht x).ne').comp x hD).div_const 2).congr_deriv ?_
  norm_num [id]
  ring

/-- The actual time derivative of the profile and space derivative of the
surface flux cancel in each coordinate. -/
theorem profile_residual {t x : ℝ} (ht : t < 1) (i : Fin 3) :
    deriv (fun s => profile s x i) t + deriv (fun y => profileFlux t y i) x = 0 := by
  have hat := hasDerivAt_angle_t (x := x) ht
  have hax := hasDerivAt_angle_x (x := x) ht
  have hpt := hasDerivAt_phase_t (x := x) ht
  have hpx := hasDerivAt_phase_x (x := x) ht
  fin_cases i
  · change deriv (fun s => Real.exp (-angle s x) * Real.cos (phase s x)) t +
      deriv (fun y => Real.exp (-angle t y) * Real.sin (phase t y)) x = 0
    have ht' := (hat.neg.exp.mul hpt.cos).deriv
    have hx' := (hax.neg.exp.mul hpx.sin).deriv
    change deriv (fun s => Real.exp (-angle s x) * Real.cos (phase s x)) t = _ at ht'
    change deriv (fun y => Real.exp (-angle t y) * Real.sin (phase t y)) x = _ at hx'
    rw [ht', hx']
    simp only [Pi.neg_apply]
    ring
  · change deriv (fun s => Real.exp (-angle s x) * Real.sin (phase s x)) t +
      deriv (fun y => -Real.exp (-angle t y) * Real.cos (phase t y)) x = 0
    have ht' := (hat.neg.exp.mul hpt.sin).deriv
    have hx' := (hax.neg.exp.neg.mul hpx.cos).deriv
    change deriv (fun s => Real.exp (-angle s x) * Real.sin (phase s x)) t = _ at ht'
    change deriv (fun y => -Real.exp (-angle t y) * Real.cos (phase t y)) x = _ at hx'
    rw [ht', hx']
    simp only [Pi.neg_apply]
    ring
  · change deriv (fun s => Real.sin (angle s x)) t +
      deriv (fun y => Real.cos (angle t y)) x = 0
    rw [hat.sin.deriv, hax.cos.deriv]
    simp only [angle, Real.sin_arctan, Real.cos_arctan]
    have hτ : 1 - t ≠ 0 := (sub_pos.mpr ht).ne'
    have hsqrt : 0 < √(1 + (x / (1 - t))^2) := by positivity
    field_simp [hτ, (radiusSq_pos ht x).ne', hsqrt.ne']
    ring

theorem contDiffAt_profile {t x : ℝ} (ht : t < 1) :
    ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => profile z.1 z.2) (t, x) := by
  have hτ : 1 - t ≠ 0 := (sub_pos.mpr ht).ne'
  have hD : radiusSq t x ≠ 0 := (radiusSq_pos ht x).ne'
  have ha : ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => angle z.1 z.2) (t, x) := by
    apply Real.contDiff_arctan.contDiffAt.comp (t, x)
    exact contDiff_snd.contDiffAt.div (contDiffAt_const.sub contDiff_fst.contDiffAt) hτ
  have hD' : ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => radiusSq z.1 z.2) (t, x) := by
    unfold radiusSq
    fun_prop
  have hp : ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => phase z.1 z.2) (t, x) := by
    exact ((Real.contDiffAt_log.mpr hD).comp (t, x) hD').div_const 2
  rw [contDiffAt_pi]
  intro i
  fin_cases i
  · change ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => Real.exp (-angle z.1 z.2) *
      Real.cos (phase z.1 z.2)) (t, x)
    exact ha.neg.exp.mul hp.cos
  · change ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => Real.exp (-angle z.1 z.2) *
      Real.sin (phase z.1 z.2)) (t, x)
    exact ha.neg.exp.mul hp.sin
  · change ContDiffAt ℝ ∞ (fun z : ℝ × ℝ => Real.sin (angle z.1 z.2)) (t, x)
    exact ha.sin

theorem contDiffOn_profile :
    ContDiffOn ℝ ∞ (fun z : ℝ × ℝ => profile z.1 z.2) {z | z.1 < 1} := by
  intro z hz
  exact (contDiffAt_profile hz).contDiffWithinAt

end

end Majda
