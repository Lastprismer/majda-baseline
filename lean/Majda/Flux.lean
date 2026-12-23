import Majda.Geometry
import Majda.Equations
import Majda.Glue
import Majda.Frame

/-! Construction of a single smooth flux on an open neighborhood of the
whole closed cylinder. No flux or derivative of a flux is supplied as input. -/

noncomputable section
namespace Majda
open Set
open scoped ContDiff

private def admissiblePairs : Set (State × State) :=
  {p | ∀ i, planarSq (p.2 - speed i • p.1) ≠ 0}

private theorem isOpen_admissiblePairs : IsOpen admissiblePairs := by
  unfold admissiblePairs
  rw [show {p : State × State | ∀ i, planarSq (p.2 - speed i • p.1) ≠ 0} =
    ⋂ i, {p | planarSq (p.2 - speed i • p.1) ≠ 0} by ext; simp]
  apply isOpen_iInter_of_finite
  intro i
  apply (isOpen_ne (x := (0 : ℝ))).preimage (f := fun p : State × State => planarSq (p.2 - speed i • p.1))
  unfold planarSq
  fun_prop

/-- One fixed flux satisfies the surface prescription and has a global smooth
left/right frame for its *actual* Fréchet derivative everywhere in its domain. -/
theorem exists_flux :
    ∃ (Ω : Set State) (F : State → State), IsOpen Ω ∧ cylinder ⊆ Ω ∧
      ContDiffOn ℝ ∞ F Ω ∧ EqOn F referenceFlux cylinder ∧
      (∀ u ∈ Ω, residual u (F u) = 0) ∧ Nonempty (Frame.Certificate Ω F speed) := by
  obtain ⟨Ω, F, hΩ, hsub, hs, htrace, hbranch⟩ :=
    smooth_root_near_compact residual referenceFlux cylinder admissiblePairs
      isCompact_cylinder continuous_referenceFlux.continuousOn isOpen_admissiblePairs
      (fun p hp => residual_contDiffAt hp)
      (by
        rintro _ ⟨⟨a,p⟩, ⟨ha,_⟩, rfl⟩ i
        rw [referenceFlux_surface ha p]
        exact (planarSq_surface_pos _ _ _).ne')
      (by
        rintro _ ⟨⟨a,p⟩, ⟨ha,_⟩, rfl⟩
        rw [referenceFlux_surface ha p]
        exact residual_surface a p)
      (by
        rintro _ ⟨⟨a,p⟩, ⟨ha,_⟩, rfl⟩
        rw [referenceFlux_surface ha p]
        exact vertical_bijective_surface a p)
  refine ⟨Ω, F, hΩ, hsub, hs, htrace, fun u hu => (hbranch u hu).2.1, ⟨?_⟩⟩
  exact Frame.of_residual (fun i => psi (speed i)) hΩ hs
    (fun u hu i => psi_contDiffAt _ ((hbranch u hu).1 i))
    (fun u hu i => congrFun (hbranch u hu).2.1 i)
    (fun u hu => (hbranch u hu).2.2)

end Majda
