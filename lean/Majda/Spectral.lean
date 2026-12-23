import Majda.Frame

/-! The complete simple spectrum of the actual directional flux Jacobian. -/

namespace Majda

noncomputable section

open Module
open scoped ContDiff

/-- The one-dimensional flux Jacobian in spatial direction `ξ`. -/
def directionalJacobian (F : State → State) (ξ : ℝ) (u : State) : End ℝ State :=
  (ξ • fderiv ℝ F u : State →L[ℝ] State).toLinearMap

/-- The characteristic speed as a function of the state. -/
def directionalSpeed (c : Fin 3 → ℝ) (ξ : ℝ) (i : Fin 3) (_u : State) : ℝ :=
  ξ * c i

theorem speed_injective : Function.Injective speed := by
  intro i j h
  fin_cases i <;> fin_cases j <;> norm_num [speed] at *

namespace Frame.Certificate

variable {Ω : Set State} {F : State → State} {c : Fin 3 → ℝ}
variable (frame : Frame.Certificate Ω F c) {u : State}

/-- The right eigenvector with left coordinate `i` equal to one. -/
def rightVector (u : State) (i : Fin 3) : State :=
  frame.right u (Pi.single i 1)

/-- Each normalized right eigenvector varies smoothly on the state domain. -/
theorem rightVector_smooth (i : Fin 3) : ContDiffOn ℝ ∞ (fun u => frame.rightVector u i) Ω := by
  simpa only [rightVector, Function.comp_def, ContinuousLinearMap.apply_apply] using
    (ContinuousLinearMap.apply ℝ State (Pi.single i (1 : ℝ))).contDiff.comp_contDiffOn
      frame.right_smooth

theorem left_injective (hu : u ∈ Ω) : Function.Injective (frame.left u) := by
  intro v w h
  simpa only [frame.right_left u hu] using congrArg (frame.right u) h

theorem rightVector_ne_zero (hu : u ∈ Ω) (i : Fin 3) : frame.rightVector u i ≠ 0 := by
  intro h
  have h' := congrArg (fun v : State => frame.left u v i) h
  simp [rightVector, frame.left_right u hu] at h'

private def rightEquiv (hu : u ∈ Ω) : State ≃ₗ[ℝ] State where
  toLinearMap := (frame.right u).toLinearMap
  invFun := frame.left u
  left_inv := frame.left_right u hu
  right_inv := frame.right_left u hu

/-- The three normalized right eigenvectors are a basis. -/
def rightBasis (hu : u ∈ Ω) : Basis (Fin 3) ℝ State :=
  (Pi.basisFun ℝ (Fin 3)).map (frame.rightEquiv hu)

@[simp]
theorem rightBasis_apply (hu : u ∈ Ω) (i : Fin 3) :
    frame.rightBasis hu i = frame.rightVector u i := by
  simp [rightBasis, rightEquiv, rightVector]

theorem directionalSpeed_injective {ξ : ℝ} (hξ : ξ ≠ 0) (hc : Function.Injective c) :
    Function.Injective (fun i => directionalSpeed c ξ i u) := by
  intro i j h
  exact hc (mul_left_cancel₀ hξ h)

theorem left_directional (hu : u ∈ Ω) (ξ : ℝ) (v : State) (i : Fin 3) :
    frame.left u (directionalJacobian F ξ u v) i =
      directionalSpeed c ξ i u * frame.left u v i := by
  change frame.left u (ξ • (fderiv ℝ F u) v) i = _
  rw [map_smul]
  change ξ * frame.left u (fderiv ℝ F u v) i = _
  rw [frame.left_eigen u hu]
  simp only [directionalSpeed, mul_assoc]

theorem directional_eigenvector (hu : u ∈ Ω) (ξ : ℝ) (i : Fin 3) :
    (directionalJacobian F ξ u).HasEigenvector (directionalSpeed c ξ i u)
        (frame.rightVector u i) := by
  refine Module.End.hasEigenvector_iff.mpr ⟨Module.End.mem_eigenspace_iff.mpr ?_,
    frame.rightVector_ne_zero hu i⟩
  apply frame.left_injective hu
  funext j
  rw [frame.left_directional hu, map_smul]
  change directionalSpeed c ξ j u * frame.left u (frame.rightVector u i) j =
    directionalSpeed c ξ i u * frame.left u (frame.rightVector u i) j
  simp only [rightVector, frame.left_right u hu]
  by_cases h : j = i
  · subst j
    rfl
  · simp [Pi.single_eq_of_ne h]

include frame
/-- The complete real spectrum, including the exclusion of all other eigenvalues. -/
theorem directional_hasEigenvalue_iff (hu : u ∈ Ω) (ξ μ : ℝ) :
    (directionalJacobian F ξ u).HasEigenvalue μ ↔ ∃ i, μ = directionalSpeed c ξ i u := by
  constructor
  · intro h
    obtain ⟨v, hv⟩ := h.exists_hasEigenvector
    obtain ⟨hev, hnz⟩ := Module.End.hasEigenvector_iff.mp hv
    have hcoord : ∃ i, frame.left u v i ≠ 0 := by
      by_contra! hzero
      apply hnz
      apply frame.left_injective hu
      rw [map_zero]
      exact funext hzero
    obtain ⟨i, hi⟩ := hcoord
    refine ⟨i, (mul_right_cancel₀ hi ?_).symm⟩
    rw [← frame.left_directional hu, Module.End.mem_eigenspace_iff.mp hev, map_smul]
    rfl
  · rintro ⟨i, rfl⟩
    exact Module.End.hasEigenvalue_of_hasEigenvector (frame.directional_eigenvector hu ξ i)

theorem directional_mem_spectrum_iff (hu : u ∈ Ω) (ξ μ : ℝ) :
    μ ∈ spectrum ℝ (directionalJacobian F ξ u) ↔ ∃ i, μ = directionalSpeed c ξ i u := by
  rw [← Module.End.hasEigenvalue_iff_mem_spectrum, frame.directional_hasEigenvalue_iff hu]

/-- In a nonzero direction each eigenspace is exactly its normalized eigenline. -/
theorem directional_eigenspace (hu : u ∈ Ω) {ξ : ℝ} (hξ : ξ ≠ 0) (hc : Function.Injective c)
    (i : Fin 3) :
    (directionalJacobian F ξ u).eigenspace (directionalSpeed c ξ i u) =
      Submodule.span ℝ {frame.rightVector u i} := by
  ext v
  rw [Module.End.mem_eigenspace_iff, Submodule.mem_span_singleton]
  constructor
  · intro hv
    refine ⟨frame.left u v i, ?_⟩
    apply frame.left_injective hu
    rw [map_smul, rightVector, frame.left_right u hu]
    funext j
    by_cases h : j = i
    · subst j
      simp
    · have hprod : directionalSpeed c ξ j u * frame.left u v j =
          directionalSpeed c ξ i u * frame.left u v j := by
        rw [← frame.left_directional hu, hv, map_smul]
        rfl
      have hz : frame.left u v j = 0 := by
        by_contra hnz
        exact h (directionalSpeed_injective (u := u) hξ hc (mul_right_cancel₀ hnz hprod))
      simp [Pi.single_eq_of_ne h, hz]
  · rintro ⟨a, rfl⟩
    rw [map_smul, Module.End.mem_eigenspace_iff.mp
      (Module.End.hasEigenvector_iff.mp (frame.directional_eigenvector hu ξ i)).1, smul_comm]

/-- Over the real state space the characteristic polynomial splits into the speed factors. -/
theorem directional_charpoly (hu : u ∈ Ω) (ξ : ℝ) :
    (directionalJacobian F ξ u).charpoly =
      ∏ i, (Polynomial.X - Polynomial.C (directionalSpeed c ξ i u)) := by
  rw [← LinearMap.charpoly_toMatrix _ (frame.rightBasis hu), ← Matrix.charpoly_diagonal]
  congr 1
  ext i j
  rw [LinearMap.toMatrix_apply, rightBasis_apply, Module.End.mem_eigenspace_iff.mp
    (Module.End.hasEigenvector_iff.mp (frame.directional_eigenvector hu ξ j)).1,
    map_smul, ← frame.rightBasis_apply hu j, Module.Basis.repr_self]
  by_cases h : i = j
  · subst i
    simp
  · simp [Matrix.diagonal_apply_ne _ h, Finsupp.single_eq_of_ne h]

/-- Each distinct speed occurs once in the characteristic polynomial. -/
theorem directional_charpoly_rootMultiplicity (hu : u ∈ Ω) {ξ : ℝ} (hξ : ξ ≠ 0)
    (hc : Function.Injective c) (i : Fin 3) :
    (directionalJacobian F ξ u).charpoly.rootMultiplicity (directionalSpeed c ξ i u) = 1 := by
  classical
  let e : Fin 3 ↪ ℝ :=
    ⟨fun j => directionalSpeed c ξ j u, directionalSpeed_injective (u := u) hξ hc⟩
  rw [← Polynomial.count_roots, frame.directional_charpoly hu]
  change Multiset.count (e i) (∏ j, (Polynomial.X - Polynomial.C (e j))).roots = 1
  rw [← Finset.prod_map Finset.univ e (fun x => Polynomial.X - Polynomial.C x),
    Polynomial.roots_prod_X_sub_C]
  exact Multiset.count_eq_one_of_mem (Finset.nodup _) (Finset.mem_map.mpr ⟨i, Finset.mem_univ _, rfl⟩)

/-- The actual characteristic speed has zero derivative along its own right eigenvector. -/
theorem directional_linearlyDegenerate (ξ : ℝ) (i : Fin 3) :
    fderiv ℝ (directionalSpeed c ξ i) u (frame.rightVector u i) = 0 := by
  change fderiv ℝ (fun _ : State => ξ * c i) u (frame.rightVector u i) = 0
  rw [fderiv_const_apply]
  rfl

end Frame.Certificate

/-- In either unit spatial direction the actual Jacobian has real spectrum `{-1, 0, 1}`. -/
theorem unit_direction_mem_spectrum_iff {Ω : Set State} {F : State → State} {u : State}
    (frame : Frame.Certificate Ω F speed) (hu : u ∈ Ω) {ξ : ℝ}
    (hξ : ξ = 1 ∨ ξ = -1) (μ : ℝ) :
    μ ∈ spectrum ℝ (directionalJacobian F ξ u) ↔ μ = -1 ∨ μ = 0 ∨ μ = 1 := by
  rw [frame.directional_mem_spectrum_iff hu]
  rcases hξ with rfl | rfl <;> simp [Fin.exists_fin_succ, directionalSpeed, speed]
  tauto

end

end Majda
