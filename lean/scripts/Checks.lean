import Majda.Counterexample

/-! Exact checks of sign, scaling and a regular reference root, independent of
the axioms report. They run on the same objects as the counterexample. -/

open Majda

example : (referenceMatrix 0 0).det = -(1 / 2 : ℝ) := by
  norm_num [referenceMatrix_det]

example : deriv (fun x => profile (1 / 2) x 2) 0 = 2 := by
  rw [deriv_profile_third_zero (by norm_num)]
  norm_num

example : deriv (fun x => profile (9 / 10) x 2) 0 = 10 := by
  rw [deriv_profile_third_zero (by norm_num)]
  norm_num

/-- Reversing the flux sign fails the PDE in the second component at (0,0). -/
example : deriv (fun t => profile t 0 1) 0 - deriv (fun x => profileFlux 0 x 1) 0 = -2 := by
  have ht : (0 : ℝ) < 1 := by norm_num
  have dt : deriv (fun t => profile t 0 1) 0 = -1 := by
    change deriv (fun t => Real.exp (-angle t 0) * Real.sin (phase t 0)) 0 = -1
    have he := ((hasDerivAt_angle_t (x := 0) ht).neg.exp.mul (hasDerivAt_phase_t (x := 0) ht).sin).deriv
    change deriv (fun t => Real.exp (-angle t 0) * Real.sin (phase t 0)) 0 = _ at he
    rw [he]
    norm_num [angle, phase, radiusSq]
  linarith [profile_residual (x := 0) ht (1 : Fin 3)]
