import Majda.Counterexample

/-! Comparison with BermudaScope, Problem 10.1 (p. 44).
Added on 2026-12-23, after the original proof session. -/

open Filter MeasureTheory Set
open scoped Topology ENNReal ContDiff

namespace Majda

/-- The third component alone forces the Euclidean spatial derivative norm
to diverge. This comparison takes place in essential supremum norms. -/
theorem tendsto_eLpNorm_spaceDerivative_profile :
    Tendsto (fun t => eLpNorm (spaceDerivative profile t) ∞ volume)
      (𝓝[<] 1) (𝓝 ⊤) := by
  refine tendsto_nhds_top_mono tendsto_eLpNorm_deriv_profile_third ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  exact eLpNorm_mono (continuous_deriv_profile_third (mem_Iio.mp ht)).aestronglyMeasurable
    (μ := volume) (fun x => PiLp.norm_apply_le (spaceDerivative profile t x) 2)

/-- Problem 10.1 with N = 1, m = 3, s = 2 > 1/2 + 1 and T = 1.
`SystemOn` supplies a smooth positive symmetrizer and linear degeneracy of every
field. The spectrum and simple roots below express strict hyperbolicity.
`ClassicalFlow` includes the conservation law, and `BookH2` is the uniformly
local Sobolev condition on the initial trace. -/
theorem problem10_1 :
    ∃ (G : Set State) (F : State → State) (U : ℝ → ℝ → State) (K : Set State),
      IsOpen G ∧ ContDiffOn ℝ ∞ F G ∧ Nonempty (SystemOn G F) ∧
      (∀ u ∈ G, ∀ ξ : ℝ, |ξ| = 1 → ∀ μ : ℝ,
        (μ ∈ spectrum ℝ (directionalJacobian F ξ u) ↔ μ = -1 ∨ μ = 0 ∨ μ = 1) ∧
        (μ ∈ spectrum ℝ (directionalJacobian F ξ u) →
          (directionalJacobian F ξ u).charpoly.rootMultiplicity μ = 1)) ∧
      ClassicalFlow F U 1 ∞ ∧ SlabRegularity U 1 ∧ BookH2 (U 0) ∧
      IsCompact K ∧ K ⊆ G ∧ range (U 0) ⊆ K ∧
      (∀ t ∈ Ico 0 1, range (U t) ⊆ K) ∧
      (∀ t ∈ Ico 0 1, eLpNorm (spaceDerivative U t) ∞ volume < ⊤) ∧
      limsup (fun t => eLpNorm (spaceDerivative U t) ∞ volume) (𝓝[<] 1) = ⊤ := by
  obtain ⟨G, F, ⟨S⟩, ⟨C⟩, hU, _, _⟩ := majda_counterexample
  obtain ⟨K, hK, hKG, hmem⟩ := hU.compact_range
  have hRange (t : ℝ) (ht : t ∈ Ico 0 1) : range (profile t) ⊆ K :=
    range_subset_iff.mpr (hmem t ht)
  refine ⟨G, F, profile, K, S.open_domain, S.flux_smooth, ⟨S⟩, ?_, hU.classical,
    hU.slab_regularity, hU.data_H2, hK, hKG, hRange 0 ⟨le_rfl, zero_lt_one⟩,
    hRange, ?_, tendsto_eLpNorm_spaceDerivative_profile.limsup_eq⟩
  · intro u hu ξ hξ μ
    have hunit := (abs_eq (zero_le_one : (0 : ℝ) ≤ 1)).mp hξ
    refine ⟨unit_direction_mem_spectrum_iff C hu hunit μ, ?_⟩
    intro hμ
    obtain ⟨i, rfl⟩ := (C.directional_mem_spectrum_iff hu ξ μ).mp hμ
    have hn : ξ ≠ 0 := by rcases hunit with rfl | rfl <;> norm_num
    exact C.directional_charpoly_rootMultiplicity hu hn speed_injective i
  · intro t ht
    exact (ENNReal.add_lt_top.mp (hU.finite_before t ht)).2

end Majda
