import Majda.Basic

/-! The Cartesian hypersurfaces defining the flux and their reference Jacobian. -/

noncomputable section
namespace Majda

open Real
open scoped ContDiff

def planarSq (y : State) : ℝ := y 0 ^ 2 + y 1 ^ 2

def theta (l : ℝ) (y : State) : ℝ :=
  (-(1 / 2 : ℝ)) * log ((1 + l ^ 2)⁻¹ * planarSq y)

def psi (l : ℝ) (y : State) : ℝ :=
  y 2 - cos (theta l y) + l * sin (theta l y)

def residual (u f : State) : State :=
  fun i => psi (speed i) (f - speed i • u)

theorem planarSq_surface (l a p : ℝ) :
    planarSq (surfaceFlux a p - l • surface a p) = (1 + l ^ 2) * exp (-a) ^ 2 := by
  simp [planarSq, surfaceFlux, surface]
  linear_combination (1 + l ^ 2) * exp (-a) ^ 2 * (sin_sq_add_cos_sq p)

theorem planarSq_surface_pos (l a p : ℝ) :
    0 < planarSq (surfaceFlux a p - l • surface a p) := by
  rw [planarSq_surface]
  positivity

theorem theta_surface (l a p : ℝ) :
    theta l (surfaceFlux a p - l • surface a p) = a := by
  have hl : 1 + l ^ 2 ≠ 0 := by positivity
  rw [theta, planarSq_surface, inv_mul_cancel_left₀ hl, Real.log_pow, Real.log_exp]
  ring

theorem residual_surface (a p : ℝ) :
    residual (surface a p) (surfaceFlux a p) = 0 := by
  ext i
  simp only [residual, psi, theta_surface]
  simp [surfaceFlux, surface]

theorem psi_contDiffAt (l : ℝ) {y : State} (hy : planarSq y ≠ 0) :
    ContDiffAt ℝ ∞ (psi l) y := by
  have hl : 1 + l ^ 2 ≠ 0 := by positivity
  have hlog : (1 + l ^ 2)⁻¹ * planarSq y ≠ 0 := mul_ne_zero (inv_ne_zero hl) hy
  unfold psi theta
  unfold planarSq at *
  fun_prop (disch := assumption)

theorem residual_contDiffAt {u f : State}
    (h : ∀ i, planarSq (f - speed i • u) ≠ 0) :
    ContDiffAt ℝ ∞ (fun z : State × State => residual z.1 z.2) (u,f) := by
  apply contDiffAt_pi.mpr
  intro i
  exact (psi_contDiffAt (speed i) (h i)).comp (u,f)
    (show ContDiffAt ℝ ∞ (fun z : State × State => z.2 - speed i • z.1) (u,f) by fun_prop)

theorem vertical_apply {u f : State}
    (h : ∀ i, planarSq (f - speed i • u) ≠ 0) (v : State) (i : Fin 3) :
    fderiv ℝ (residual u) f v i = fderiv ℝ (psi (speed i)) (f - speed i • u) v := by
  have H (j : Fin 3) := ((psi_contDiffAt (speed j) (h j)).differentiableAt (by simp)).hasFDerivAt
  have H' (j : Fin 3) :
      HasFDerivAt (fun z : State => psi (speed j) (z - speed j • u))
        (fderiv ℝ (psi (speed j)) (f - speed j • u)) f := by
    simpa [Function.comp_def] using! (H j).comp f ((hasFDerivAt_id f).sub_const (speed j • u))
  unfold residual
  rw [(hasFDerivAt_pi.mpr H').fderiv]
  rfl

/-- The directional derivative of a hypersurface equation, in Cartesian coordinates. -/
theorem fderiv_psi_apply (l : ℝ) {y : State} (hy : planarSq y ≠ 0) (v : State) :
    fderiv ℝ (psi l) y v = v 2 -
      (sin (theta l y) + l * cos (theta l y)) *
        (y 0 * v 0 + y 1 * v 1) / planarSq y := by
  have hl : 1 + l ^ 2 ≠ 0 := by positivity
  have hp := ((hasFDerivAt_apply (𝕜 := ℝ) 0 y).pow 2).add
    ((hasFDerivAt_apply (𝕜 := ℝ) 1 y).pow 2)
  have ht := (((hp.const_mul ((1 + l ^ 2)⁻¹)).log
    (mul_ne_zero (inv_ne_zero hl) hy)).const_mul (-(1 / 2 : ℝ)))
  have hψ := ((hasFDerivAt_apply (𝕜 := ℝ) 2 y).sub ht.cos).add (ht.sin.const_mul l)
  rw [show fderiv ℝ (psi l) y = _ from hψ.fderiv]
  simp [theta, planarSq] at *
  field_simp
  ring

/-- Matrix of the vertical derivative at a reference point. -/
def referenceMatrix (a p : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := fun i =>
  let l := speed i
  let d := sin a + l * cos a
  let den := (1 + l ^ 2) * exp (-a)
  ![-d * (sin p - l * cos p) / den, d * (cos p + l * sin p) / den, 1]

theorem vertical_surface_mulVec (a p : ℝ) (v : State) :
    fderiv ℝ (residual (surface a p)) (surfaceFlux a p) v = (referenceMatrix a p).mulVec v := by
  funext i
  rw [vertical_apply (fun j => (planarSq_surface_pos (speed j) a p).ne'),
    fderiv_psi_apply _ (planarSq_surface_pos _ _ _).ne', theta_surface, planarSq_surface]
  simp [referenceMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_succ, surfaceFlux, surface]
  have hl : 1 + speed i ^ 2 ≠ 0 := by positivity
  field_simp
  ring

theorem referenceMatrix_det (a p : ℝ) :
    (referenceMatrix a p).det = -1 / (2 * exp (-a) ^ 2) := by
  calc
    _ = -((sin a ^ 2 + cos a ^ 2) * (sin p ^ 2 + cos p ^ 2)) / (2 * exp (-a) ^ 2) := by
      rw [Matrix.det_fin_three]
      norm_num [referenceMatrix, speed, -Real.sin_sq_add_cos_sq]
      field_simp
      ring
    _ = _ := by rw [sin_sq_add_cos_sq, sin_sq_add_cos_sq]; ring

theorem vertical_bijective_surface (a p : ℝ) :
    Function.Bijective (fderiv ℝ (residual (surface a p)) (surfaceFlux a p)) := by
  have hdet : (referenceMatrix a p).det ≠ 0 := by rw [referenceMatrix_det]; positivity
  have hinj : Function.Injective (fderiv ℝ (residual (surface a p)) (surfaceFlux a p)) := by
    intro v w h
    apply Matrix.mulVec_injective_of_det_ne_zero hdet
    simpa only [← vertical_surface_mulVec] using h
  exact ⟨hinj, (LinearMap.injective_iff_surjective
    (f := (fderiv ℝ (residual (surface a p)) (surfaceFlux a p)).toLinearMap)).mp hinj⟩

end Majda
