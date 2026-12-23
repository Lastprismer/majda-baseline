import Majda.Flux
import Majda.Hypotheses
import Majda.Sobolev
import Majda.LocalTime
import Majda.Catastrophe

/-! The counterexample to the explicit universal sentence on p. 89.
Space dimension 1, state dimension 3 and Sobolev index 2 suffice to refute
the assertion at all dimensions and indices. No genericity interpretation of
"typically" enters the statement. -/

noncomputable section
open Set Filter
open scoped Topology ContDiff ENNReal

namespace Majda

/-- A solution of the actual conservation law on the preterminal slab. The
explicit flow is smooth, while potential continuations only need to be C¹.
The initial datum is the function U 0. -/
structure ClassicalFlow (F : State → State) (U : ℝ → ℝ → State) (T : ℝ)
    (order : WithTop ℕ∞ := ∞) : Prop where
  smooth : ∀ t ∈ Ico 0 T, ∀ x, ContDiffAt ℝ order (fun z : ℝ × ℝ => U z.1 z.2) (t, x)
  conserves : ∀ t ∈ Ico 0 T, ∀ x i,
    deriv (fun s => U s x i) t + deriv (fun y => F (U t y) i) x = 0

/-- A continuation agrees with the existing solution throughout its lifetime. -/
def ExtendsPast (F : State → State) (U : ℝ → ℝ → State) (T : ℝ) : Prop :=
  ∃ T' > T, ∃ V : ℝ → ℝ → State, ClassicalFlow F V T' 1 ∧
    ∀ t ∈ Ico 0 T, ∀ x, V t x = U t x

/-- Non-escape, the relatively compact initial-state domain, and the original
integer-order uniformly local data condition. -/
structure AdmissibleFlow (Ω : Set State) (F : State → State) (U : ℝ → ℝ → State)
    (T : ℝ) : Prop where
  classical : ClassicalFlow F U T
  slab_regularity : SlabRegularity U T
  data_H2 : BookH2 (U 0)
  smooth_data : ContDiff ℝ ∞ (U 0)
  initial_range : ∃ G₁ : Set State, IsOpen G₁ ∧ IsCompact (closure G₁) ∧
    closure G₁ ⊆ Ω ∧ ∀ x, U 0 x ∈ G₁
  compact_range : ∃ K : Set State, IsCompact K ∧ K ⊆ Ω ∧
    ∀ t ∈ Ico 0 T, ∀ x, U t x ∈ K
  finite_before : ∀ t ∈ Ico 0 T, derivativeSize U t < ⊤

/-- The universal no-(3.2a) claim, restricted to N=1, m=3, s=2
and to solutions confined to a compact subset of the state domain. -/
def UniversalNoCatastrophe331 : Prop :=
  ∀ (Ω : Set State) (F : State → State) (_ : SystemOn Ω F)
    (U : ℝ → ℝ → State) (T : ℝ), 0 < T → AdmissibleFlow Ω F U T →
    ¬ ExtendsPast F U T → limsup (derivativeSize U) (𝓝[<] T) ≠ ⊤

theorem profile_mem_cylinder (t x : ℝ) : profile t x ∈ cylinder :=
  surface_mem_cylinder (abs_le.mp abs_angle_le) _

private theorem profile_classical {F : State → State}
    (trace : EqOn F referenceFlux cylinder) : ClassicalFlow F profile 1 := by
  have value (t x : ℝ) : F (profile t x) = profileFlux t x :=
    (trace (profile_mem_cylinder t x)).trans (referenceFlux_surface (abs_le.mp abs_angle_le) _)
  refine ⟨fun _ ht _ => contDiffAt_profile ht.2, ?_⟩
  intro t ht x i
  simpa only [value] using (profile_residual (x := x) ht.2 i)

theorem profile_not_extendsPast (F : State → State) : ¬ ExtendsPast F profile 1 := by
  rintro ⟨T', hT, V, hV, heq⟩
  apply no_continuous_profile_extension
  refine ⟨fun z => V z.1 z.2, (hV.smooth 1 ⟨zero_le_one, hT⟩ 0).continuousAt.continuousWithinAt, ?_⟩
  filter_upwards [self_mem_nhdsWithin] with z hz
  exact heq _ hz _

/-- The unconditional witnesses, for a fixed profile and terminal time 1.
The limit is stronger than the limsup in (3.2a). -/
theorem majda_counterexample :
    ∃ (Ω : Set State) (F : State → State), Nonempty (SystemOn Ω F) ∧
      Nonempty (Frame.Certificate Ω F speed) ∧ AdmissibleFlow Ω F profile 1 ∧
      (¬ ExtendsPast F profile 1) ∧ Tendsto (derivativeSize profile) (𝓝[<] 1) (𝓝 ⊤) := by
  obtain ⟨Ω, F, ho, hK, hF, trace, _, ⟨C⟩⟩ := exists_flux
  obtain ⟨G₁, hG, hKG, hcl, hcp⟩ := exists_cylinder_neighborhood ho hK
  refine ⟨Ω, F, ⟨C.systemOn ho hF⟩, ⟨C⟩, ?_, profile_not_extendsPast F, profile_catastrophe⟩
  exact {
    classical := profile_classical trace
    slab_regularity := profile_slabRegularity
    data_H2 := profile_mem_bookH2 (by norm_num)
    smooth_data := (profile_mem_uniformlyLocalH2 (t := 0) (by norm_num)).1
    initial_range := ⟨G₁, hG, hcp, hcl, fun x => hKG (profile_mem_cylinder 0 x)⟩
    compact_range := ⟨cylinder, isCompact_cylinder, hK, fun t _ x => profile_mem_cylinder t x⟩
    finite_before := fun _ ht => profile_derivativeSize_lt_top ht.2 }

/-- Negation of the dimension-specialized universal last sentence of (3.31). -/
theorem not_universalNoCatastrophe331 : ¬ UniversalNoCatastrophe331 := by
  intro h
  obtain ⟨Ω, F, ⟨S⟩, _, hU, hmax, hlim⟩ := majda_counterexample
  exact h Ω F S profile 1 zero_lt_one hU hmax hlim.limsup_eq

end Majda
