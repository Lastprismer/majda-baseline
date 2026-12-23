import Majda.Coercive
import Majda.Spectral

/-! Book hypotheses in one space dimension and three state dimensions.
The characteristic speeds in this specification can vary with the state.
The fields are in characteristic coordinates: the columns of R and rows of L
are the normalized right and left frames. In one space dimension a single such
frame works in the neighborhoods of both directions, with direction symbol ξ DF. -/

noncomputable section
open Set
open scoped ContDiff Matrix

namespace Majda

structure SystemOn (Ω : Set State) (F : State → State) where
  open_domain : IsOpen Ω
  flux_smooth : ContDiffOn ℝ ∞ F Ω
  speedField : Fin 3 → State → ℝ
  speed_smooth : ∀ i, ContDiffOn ℝ ∞ (speedField i) Ω
  L : State → Frame.Operator
  R : State → Frame.Operator
  left_smooth : ContDiffOn ℝ ∞ L Ω
  right_smooth : ContDiffOn ℝ ∞ R Ω
  dual : ∀ u ∈ Ω, ∀ v, L u (R u v) = v
  complete_frame : ∀ u ∈ Ω, ∀ v, R u (L u v) = v
  left_symbol : ∀ u ∈ Ω, ∀ ξ v i,
    L u (directionalJacobian F ξ u v) i = (ξ * speedField i u) * L u v i
  right_symbol : ∀ u ∈ Ω, ∀ ξ i,
    (directionalJacobian F ξ u).HasEigenvector (ξ * speedField i u) (R u (Pi.single i 1))
  spectrum_exact : ∀ u ∈ Ω, ∀ ξ μ, μ ∈ spectrum ℝ (directionalJacobian F ξ u) ↔
    ∃ i, μ = ξ * speedField i u
  linearly_degenerate : ∀ u ∈ Ω, ∀ ξ : ℝ, |ξ| = 1 → ∀ i,
    fderiv ℝ (fun v => ξ * speedField i v) u (R u (Pi.single i 1)) = 0
  S : State → State → State → ℝ
  bilinear : ∀ u ∈ Ω, IsBilinearMap ℝ (S u)
  symmetric : ∀ u ∈ Ω, ∀ v w, S u v w = S u w v
  smooth_form : ∀ v w, ContDiffOn ℝ ∞ (fun u => S u v w) Ω
  positive : ∀ u ∈ Ω, ∀ v ≠ 0, 0 < S u v v
  bounds : ∀ K : Set State, IsCompact K → K ⊆ Ω → ∃ ε : ℝ, 0 < ε ∧
    ∀ u ∈ K, ∀ v : State, ε * (v ⬝ᵥ v) ≤ S u v v ∧ S u v v ≤ ε⁻¹ * (v ⬝ᵥ v)
  symmetrizes : ∀ u ∈ Ω, ∀ v w, S u (fderiv ℝ F u v) w = S u v (fderiv ℝ F u w)

/-- A certificate of constant-speed diagonalization supplies every structural
hypothesis, including the smooth uniformly coercive Friedrichs form. -/
def Frame.Certificate.systemOn {Ω : Set State} {F : State → State} {c : Fin 3 → ℝ}
    (C : Frame.Certificate Ω F c) (hΩ : IsOpen Ω) (hF : ContDiffOn ℝ ∞ F Ω) :
    SystemOn Ω F where
  open_domain := hΩ
  flux_smooth := hF
  speedField i _ := c i
  speed_smooth _ := contDiffOn_const
  L := C.left
  R := C.right
  left_smooth := C.left_smooth
  right_smooth := C.right_smooth
  dual := C.left_right
  complete_frame := C.right_left
  left_symbol _ hu := C.left_directional hu
  right_symbol _ hu := C.directional_eigenvector hu
  spectrum_exact _ hu := C.directional_mem_spectrum_iff hu
  linearly_degenerate _ _ ξ _ i := C.directional_linearlyDegenerate ξ i
  S := C.gram
  bilinear u _ := by
    constructor <;> intros <;> simp [Frame.Certificate.gram, add_dotProduct, dotProduct_add,
      dotProduct_smul, smul_dotProduct]
  symmetric u _ := C.gram_symmetric u
  smooth_form := C.gram_smooth
  positive := C.gram_positive
  bounds _ := C.gram_uniform
  symmetrizes := C.gram_symmetrizes

end Majda
