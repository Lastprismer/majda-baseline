import Majda.Basic

/-! The differential of the three defining hypersurfaces gives a single
smooth frame on the whole open branch. Its pullback of the Euclidean dot
product is the Friedrichs symmetrizer. -/

noncomputable section

open Set Filter
open scoped Topology ContDiff Matrix

namespace Majda.Frame

abbrev Operator := State →L[ℝ] State

/-- Smooth changes of coordinates diagonalizing the actual flux derivative. -/
structure Certificate (Ω : Set State) (F : State → State) (c : Fin 3 → ℝ) where
  left : State → Operator
  right : State → Operator
  left_smooth : ContDiffOn ℝ ∞ left Ω
  right_smooth : ContDiffOn ℝ ∞ right Ω
  left_right : ∀ u ∈ Ω, ∀ w, left u (right u w) = w
  right_left : ∀ u ∈ Ω, ∀ v, right u (left u v) = v
  left_eigen : ∀ u ∈ Ω, ∀ v i, left u (fderiv ℝ F u v) i = c i * left u v i

variable {Ω : Set State} {F : State → State} {c : Fin 3 → ℝ}

/-- The rows are the covectors at the three points on the hypersurfaces. -/
def rows (ψ : Fin 3 → State → ℝ) (F : State → State) (c : Fin 3 → ℝ)
    (u : State) : Operator :=
  ContinuousLinearMap.pi fun i => fderiv ℝ (ψ i) (F u - c i • u)

/-- Differentiating the residual with respect to the flux variable gives the rows. -/
theorem vertical_fderiv (ψ : Fin 3 → State → ℝ) (u : State)
    (hψ : ∀ i, DifferentiableAt ℝ (ψ i) (F u - c i • u)) :
    fderiv ℝ (fun f : State => fun i => ψ i (f - c i • u)) (F u) = rows ψ F c u := by
  apply HasFDerivAt.fderiv
  apply hasFDerivAt_pi.mpr
  intro i
  simpa [Function.comp_def] using ((hψ i).hasFDerivAt.comp (F u) ((hasFDerivAt_id (F u)).sub_const (c i • u)))

/-- Construct the global frame on an open branch solely from smoothness,
the root equation and nonsingularity of its vertical Jacobian. -/
def of_residual (ψ : Fin 3 → State → ℝ) (hΩ : IsOpen Ω)
    (hF : ContDiffOn ℝ ∞ F Ω)
    (hψ : ∀ u ∈ Ω, ∀ i, ContDiffAt ℝ ∞ (ψ i) (F u - c i • u))
    (hzero : ∀ u ∈ Ω, ∀ i, ψ i (F u - c i • u) = 0)
    (hbij : ∀ u ∈ Ω, Function.Bijective
      (fderiv ℝ (fun f : State => fun i => ψ i (f - c i • u)) (F u))) :
    Certificate Ω F c := by
  let L := rows ψ F c
  have hs (u) (hu : u ∈ Ω) : ContDiffAt ℝ ∞ L u := by
    apply (ContinuousLinearMap.piEquivL ℝ State (fun _ : Fin 3 => ℝ)).contDiff.contDiffAt.comp u
    apply contDiffAt_pi.mpr
    intro i
    apply ((hψ u hu i).fderiv_right (m := ∞) (by simp)).comp u
    exact (hF.contDiffAt (hΩ.mem_nhds hu)).sub (contDiffAt_id.const_smul (c i))
  have hinv (u) (hu : u ∈ Ω) : (L u).IsInvertible := by
    have h := hbij u hu
    rw [vertical_fderiv ψ u (fun i => (hψ u hu i).differentiableAt (by simp))] at h
    exact ⟨ContinuousLinearEquiv.ofBijective (L u) (LinearMap.ker_eq_bot.mpr h.1)
      (LinearMap.range_eq_top.mpr h.2), ContinuousLinearEquiv.coe_ofBijective ..⟩
  refine ⟨L, fun u => (L u).inverse, fun u hu => (hs u hu).contDiffWithinAt,
    fun u hu => ((hinv u hu).contDiffAt_map_inverse.comp u (hs u hu)).contDiffWithinAt,
    fun u hu => (hinv u hu).self_apply_inverse, fun u hu => (hinv u hu).inverse_apply_self, ?_⟩
  intro u hu v i
  have h₁ := (hF.contDiffAt (hΩ.mem_nhds hu)).differentiableAt (by simp)
  have h₂ := (hψ u hu i).differentiableAt (by simp)
  have hd := h₂.hasFDerivAt.comp u (h₁.hasFDerivAt.sub ((hasFDerivAt_id u).const_smul (c i)))
  have hz : HasFDerivAt (𝕜 := ℝ) (fun x : State => ψ i (F x - c i • x)) 0 u := by
    apply (hasFDerivAt_const (0 : ℝ) u).congr_of_eventuallyEq
    filter_upwards [hΩ.mem_nhds hu] with x hx using hzero x hx i
  have he := DFunLike.congr_fun (hd.unique hz) v
  change fderiv ℝ (ψ i) (F u - c i • u) (fderiv ℝ F u v - c i • v) = 0 at he
  simpa [L, rows, sub_eq_zero, smul_eq_mul] using he

namespace Certificate

variable (C : Certificate Ω F c)

/-- The inverse frame intertwines the diagonal speeds with the flux derivative. -/
theorem right_eigen (u) (hu : u ∈ Ω) (w : State) :
    fderiv ℝ F u (C.right u w) = C.right u (fun i => c i * w i) := by
  rw [← C.right_left u hu (fderiv ℝ F u (C.right u w))]
  congr 1
  funext i
  rw [C.left_eigen u hu, C.left_right u hu]

/-- The bilinear form with matrix LᵀL in Cartesian coordinates. -/
def gram (u v w : State) : ℝ := C.left u v ⬝ᵥ C.left u w

theorem gram_symmetric (u v w : State) : C.gram u v w = C.gram u w v :=
  dotProduct_comm _ _

theorem gram_positive (u) (hu : u ∈ Ω) (v : State) (hv : v ≠ 0) : 0 < C.gram u v v := by
  have hne : C.left u v ≠ 0 := by
    intro he
    apply hv
    rw [← C.right_left u hu v, he, map_zero]
  unfold gram
  exact lt_of_le_of_ne (Fintype.sum_nonneg (fun i => mul_self_nonneg (C.left u v i)))
    (Ne.symm (fun h => hne (dotProduct_self_eq_zero.mp h)))

theorem gram_smooth (v w : State) : ContDiffOn ℝ ∞ (fun u => C.gram u v w) Ω := by
  have hv : ContDiffOn ℝ ∞ (fun u => C.left u v) Ω := C.left_smooth.clm_apply contDiffOn_const
  have hw : ContDiffOn ℝ ∞ (fun u => C.left u w) Ω := C.left_smooth.clm_apply contDiffOn_const
  unfold gram dotProduct
  apply ContDiffOn.sum
  intro i _
  exact ((contDiffOn_pi.mp hv) i).mul ((contDiffOn_pi.mp hw) i)

/-- The flux derivative is self-adjoint in the Gram form, i.e. S DF is symmetric. -/
theorem gram_symmetrizes (u) (hu : u ∈ Ω) (v w : State) :
    C.gram u (fderiv ℝ F u v) w = C.gram u v (fderiv ℝ F u w) := by
  unfold gram dotProduct
  apply Finset.sum_congr rfl
  intro i _
  rw [C.left_eigen u hu v, C.left_eigen u hu w]
  ring

end Certificate
end Majda.Frame
