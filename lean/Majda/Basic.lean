import Mathlib

/-! State and flux values on the characteristic surface. -/

namespace Majda

abbrev State := Fin 3 → ℝ

noncomputable def surface (a p : ℝ) : State :=
  ![Real.exp (-a) * Real.cos p, Real.exp (-a) * Real.sin p, Real.sin a]

noncomputable def surfaceFlux (a p : ℝ) : State :=
  ![Real.exp (-a) * Real.sin p, -Real.exp (-a) * Real.cos p, Real.cos a]

def speed : Fin 3 → ℝ := ![-1, 0, 1]

end Majda
