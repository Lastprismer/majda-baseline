import Majda.Basic
import Majda.ImplicitChart

noncomputable section
open Set Filter
open scoped Topology ContDiff

namespace Majda

/-- The regular points for the fiber equation form an open subset of its smooth domain. -/
private theorem regularDomain_isOpen (Q : State → State → State) (W : Set (State × State))
    (hW : IsOpen W) (hQ : ∀ p ∈ W, ContDiffAt ℝ ∞ (Function.uncurry Q) p) :
    IsOpen {p ∈ W | Function.Bijective (fderiv ℝ (Q p.1) p.2)} := by
  rw [isOpen_iff_mem_nhds]
  rintro p ⟨hp, hi⟩
  let D := fun p : State × State => fderiv ℝ (Q p.1) p.2
  have hc : ContinuousAt D p := by
    have hcomp : ContDiffAt ℝ ∞ (fun z : (State × State) × State => Q z.1.1 z.2) (p, p.2) :=
      (hQ p hp).comp (p, p.2) (contDiffAt_fst.fst.prodMk contDiffAt_snd)
    exact (hcomp.fderiv (f := fun z : State × State => Q z.1)
      (g := Prod.snd) (m := 0) contDiffAt_snd (by simp)).continuousAt
  have hinv : (D p).IsInvertible :=
    ⟨ContinuousLinearEquiv.ofBijective (D p) (LinearMap.ker_eq_bot.mpr hi.1)
      (LinearMap.range_eq_top.mpr hi.2), ContinuousLinearEquiv.coe_ofBijective ..⟩
  filter_upwards [hW.mem_nhds hp, hc hinv.eventually_nhds] with q hq hqi
  exact ⟨hq, hqi.bijective⟩

private theorem glueCharts (Q : State → State → State) (g : State → State)
    (K : Set State) (R : Set (State × State))
    (hK : IsCompact K) (hg : ContinuousOn g K) (hR : IsOpen R)
    (hgraph : ∀ u ∈ K, (u, g u) ∈ R) (hroot : ∀ u ∈ K, Q u (g u) = 0)
    (hchart : ∀ p ∈ R, ∃ e : OpenPartialHomeomorph (State × State) (State × State),
      (↑e : _ → _) = (fun p => (p.1, Q p.1 p.2)) ∧ p ∈ e.source ∧
      ContDiffAt ℝ ∞ (↑e.symm : _ → _) (p.1, Q p.1 p.2)) :
    ∃ (Ω : Set State) (F : State → State), IsOpen Ω ∧ K ⊆ Ω ∧ ContDiffOn ℝ ∞ F Ω ∧
      EqOn F g K ∧ ∀ u ∈ Ω, (u, F u) ∈ R ∧ Q u (F u) = 0 := by
  classical
  let H := fun p : State × State => (p.1, Q p.1 p.2)
  let G := (fun u => (u, g u)) '' K
  have compactG : IsCompact G := hK.image_of_continuousOn (continuousOn_id.prodMk hg)
  have injG : InjOn H G := by
    rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩ huv
    exact congrArg (fun t => (t, g t)) (congrArg Prod.fst huv)
  have Gsub : G ⊆ R := by
    rintro _ ⟨u, hu, rfl⟩
    exact hgraph u hu
  have hloc : ∀ p ∈ G, ContinuousAt H p ∧ ∃ t ∈ 𝓝 p, InjOn H t := by
    intro p hp
    obtain ⟨e, he, hep, _⟩ := hchart p (Gsub hp)
    change (↑e : _ → _) = H at he
    rw [← he]
    exact ⟨e.continuousAt hep, e.source, e.open_source.mem_nhds hep, e.injOn⟩
  -- Compactness gives one neighborhood on which all the charts select the same root.
  obtain ⟨U, hU, hGU, hinj⟩ := injG.exists_isOpen_superset compactG
    (fun p hp => (hloc p hp).1) (fun p hp => (hloc p hp).2)
  let V := U ∩ R
  have hV : IsOpen V := hU.inter hR
  let Root := fun u f : State => (u, f) ∈ V ∧ Q u f = 0
  let Ω := {u | ∃ f, Root u f}
  let F := fun u => if hu : u ∈ Ω then Classical.choose hu else 0
  have hF : ∀ u ∈ Ω, Root u (F u) := by
    intro u hu
    simpa [F, hu] using (Classical.choose_spec hu)
  have uniqueRoot (u : State) {f f' : State} (hf : Root u f) (hf' : Root u f') : f = f' := by
    have h : H (u, f) = H (u, f') := by simp [H, hf.2, hf'.2]
    exact congrArg Prod.snd (hinj hf.1.1 hf'.1.1 h)
  have graphRoot : ∀ u ∈ K, Root u (g u) :=
    fun u hu => ⟨⟨hGU ⟨u, hu, rfl⟩, hgraph u hu⟩, hroot u hu⟩
  have hKΩ : K ⊆ Ω := fun u hu => ⟨g u, graphRoot u hu⟩
  -- In each inverse chart, the zero slice is a smooth local representative of F.
  have near (u : State) (hu : u ∈ Ω) : Ω ∈ 𝓝 u ∧ ContDiffAt ℝ ∞ F u := by
    let p := (u, F u)
    have hp := hF u hu
    obtain ⟨e, he, hep, hes⟩ := hchart p hp.1.2
    change (↑e : _ → _) = H at he
    have hep0 : e p = (u, 0) := by
      rw [he]
      exact Prod.ext rfl hp.2
    have hs0 : e.symm (u, 0) = p := hep0 ▸ e.left_inv hep
    have ht : (u, 0) ∈ e.target := hep0 ▸ e.map_source hep
    rw [show (p.1, Q p.1 p.2) = (u, 0) from Prod.ext rfl hp.2] at hes
    let s := fun x : State => e.symm (x, (0 : State))
    have hs : ContDiffAt ℝ ∞ s u := hes.comp u (contDiffAt_id.prodMk contDiffAt_const)
    have hsu : s u ∈ V := by
      change e.symm (u, 0) ∈ V
      rw [hs0]
      exact hp.1
    have hsv : ∀ᶠ x in 𝓝 u, s x ∈ V := hs.continuousAt (hV.mem_nhds hsu)
    have hst : ∀ᶠ x in 𝓝 u, (x, (0 : State)) ∈ e.target :=
      (continuousAt_id.prodMk continuousAt_const) (e.open_target.mem_nhds ht)
    have hsr : ∀ᶠ x in 𝓝 u, Root x (s x).2 := by
      filter_upwards [hsv, hst] with x hx hxt
      have heq : H (s x) = (x, 0) := he ▸ e.right_inv hxt
      have hfst : (s x).1 = x := congrArg Prod.fst heq
      have hpair : s x = (x, (s x).2) := Prod.ext hfst rfl
      have hrootAt := (congrArg (fun t => Q t (s x).2) hfst).symm.trans (congrArg Prod.snd heq)
      exact ⟨hpair ▸ hx, hrootAt⟩
    refine ⟨hsr.mono (fun x hx => ⟨_, hx⟩), hs.snd.congr_of_eventuallyEq ?_⟩
    exact hsr.mono fun x hx => uniqueRoot x (hF x ⟨_, hx⟩) hx
  exact ⟨Ω, F, isOpen_iff_mem_nhds.mpr (fun u hu => (near u hu).1), hKΩ,
    fun u hu => (near u hu).2.contDiffWithinAt,
    fun u hu => uniqueRoot u (hF u (hKΩ hu)) (graphRoot u hu),
    fun u hu => ⟨(hF u hu).1.2, (hF u hu).2⟩⟩

/-- A continuous choice of regular roots on a compact set continues to a smooth
root on an open neighborhood. Its graph stays in the prescribed smooth domain,
and the vertical derivative remains bijective throughout that neighborhood. -/
theorem smooth_root_near_compact (Q : State → State → State) (g : State → State)
    (K : Set State) (W : Set (State × State)) (hK : IsCompact K) (hg : ContinuousOn g K)
    (hW : IsOpen W) (hQ : ∀ p ∈ W, ContDiffAt ℝ ∞ (Function.uncurry Q) p)
    (hgraph : ∀ u ∈ K, (u, g u) ∈ W) (hroot : ∀ u ∈ K, Q u (g u) = 0)
    (hregular : ∀ u ∈ K, Function.Bijective (fderiv ℝ (Q u) (g u))) :
    ∃ (Ω : Set State) (F : State → State), IsOpen Ω ∧ K ⊆ Ω ∧ ContDiffOn ℝ ∞ F Ω ∧
      EqOn F g K ∧ ∀ u ∈ Ω, (u, F u) ∈ W ∧ Q u (F u) = 0 ∧
        Function.Bijective (fderiv ℝ (Q u) (F u)) := by
  let R := {p ∈ W | Function.Bijective (fderiv ℝ (Q p.1) p.2)}
  obtain ⟨Ω, F, hΩ, hKΩ, hs, heq, hr⟩ := glueCharts Q g K R hK hg
    (regularDomain_isOpen Q W hW hQ) (fun u hu => ⟨hgraph u hu, hregular u hu⟩) hroot
    (fun p hp => local_root_chart Q p.1 p.2 (hQ p hp.1) hp.2)
  exact ⟨Ω, F, hΩ, hKΩ, hs, heq, fun u hu => ⟨(hr u hu).1.1, (hr u hu).2, (hr u hu).1.2⟩⟩

end Majda
