import Majda.Regularity

/-! The one-dimensional, integer-order data condition in (2.58)–(2.60). -/

noncomputable section
open Set MeasureTheory
open scoped Topology ContDiff

namespace Majda

private def bookBump : ContDiffBump (0 : ℝ) where
  rIn := 1 / 2
  rOut := 1
  rIn_pos := by norm_num
  rIn_lt_rOut := by norm_num

/-- The smooth nonnegative cutoff in (2.58). -/
def bookCutoff : ℝ → ℝ := bookBump

theorem bookCutoff_smooth : ContDiff ℝ ∞ bookCutoff := bookBump.contDiff

theorem bookCutoff_nonneg (x : ℝ) : 0 ≤ bookCutoff x := bookBump.nonneg

theorem bookCutoff_eq_one {x : ℝ} (hx : |x| ≤ 1 / 2) : bookCutoff x = 1 := by
  apply bookBump.one_of_mem_closedBall
  simpa [bookBump, Metric.mem_closedBall, Real.dist_eq] using hx

theorem bookCutoff_eq_zero {x : ℝ} (hx : 1 ≤ |x|) : bookCutoff x = 0 := by
  apply bookBump.zero_of_le_dist
  simpa [bookBump, Real.dist_eq] using hx

/-- One component of the localized function from (2.59). -/
def bookLocalized (u : ℝ → State) (d y : ℝ) (i : Fin 3) (x : ℝ) : ℝ :=
  bookCutoff ((x - y) / d) * u x i

private theorem bookLocalized_one (u : ℝ → State) (y : ℝ) (i : Fin 3) :
    bookLocalized u 1 y i = fun x => bookCutoff (x - y) * u x i := by
  funext x
  simp [bookLocalized]

/-- The distributional first derivative identity against smooth compactly supported tests. -/
def IsWeakDerivative (f g : ℝ → ℝ) : Prop :=
  LocallyIntegrable f volume ∧ LocallyIntegrable g volume ∧
    ∀ φ : ℝ → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
      (∫ x, f x * deriv φ x) = -(∫ x, g x * φ x)

theorem isWeakDerivative_deriv {f : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) :
    IsWeakDerivative f (deriv f) := by
  have hf' : ContDiff ℝ ∞ (deriv f) := (contDiff_infty_iff_deriv.mp hf).2
  refine ⟨hf.continuous.locallyIntegrable, hf'.continuous.locallyIntegrable, ?_⟩
  intro φ hφ hφsupp
  have hφ' : ContDiff ℝ ∞ (deriv φ) := (contDiff_infty_iff_deriv.mp hφ).2
  exact integral_mul_deriv_eq_deriv_mul_of_integrable
    (fun x _ => (hf.differentiable (by simp) x).hasDerivAt)
    (fun x _ => (hφ.differentiable (by simp) x).hasDerivAt)
    ((hf.continuous.mul hφ'.continuous).integrable_of_hasCompactSupport hφsupp.deriv.mul_left)
    ((hf'.continuous.mul hφ.continuous).integrable_of_hasCompactSupport hφsupp.mul_left)
    ((hf.continuous.mul hφ.continuous).integrable_of_hasCompactSupport hφsupp.mul_left)

/-- For a smooth function the classical second derivative also represents the
distributional second derivative, with the positive sign from two integrations by parts. -/
theorem integral_mul_iteratedDeriv_two {f φ : ℝ → ℝ}
    (hf : ContDiff ℝ ∞ f) (hφ : ContDiff ℝ ∞ φ) (hφsupp : HasCompactSupport φ) :
    (∫ x, f x * iteratedDeriv 2 φ x) = ∫ x, iteratedDeriv 2 f x * φ x := by
  have hφ' := (contDiff_infty_iff_deriv.mp hφ).2
  have hf' := (contDiff_infty_iff_deriv.mp hf).2
  have h₁ := (isWeakDerivative_deriv hf).2.2 (deriv φ) hφ' hφsupp.deriv
  have h₂ := (isWeakDerivative_deriv hf').2.2 φ hφ hφsupp
  simp only [show 2 = 1 + 1 from rfl, iteratedDeriv_succ (n := 1), iteratedDeriv_one, h₁, h₂, neg_neg]

/-- Condition (2.60) for `N = 1`, `s = 2`, and three components.
The finite sum is the square of the localized Sobolev norm, uniformly bounded
over all centers at a single positive scale. Each family `g i` contains the
localized component and its two successive weak derivatives. -/
def BookH2 (u : ℝ → State) : Prop :=
  ∃ d : ℝ, 0 < d ∧ ∃ C : ℝ, ∀ y : ℝ, ∃ g : Fin 3 → Fin 3 → ℝ → ℝ,
    (∀ i, g i 0 = bookLocalized u d y i ∧
      IsWeakDerivative (g i 0) (g i 1) ∧ IsWeakDerivative (g i 1) (g i 2)) ∧
    (∀ i k, MemLp (g i k) 2 volume) ∧
    (∑ i, ∑ k, ∫ x, (g i k x)^2) ≤ C

theorem UniformlyLocalH2.bookH2 {u : ℝ → State} (hu : UniformlyLocalH2 u) : BookH2 u := by
  have hsupp (x : ℝ) (hx : x ∉ Icc (-1 : ℝ) 1) : bookCutoff x = 0 :=
    bookCutoff_eq_zero (le_of_not_ge (fun habs => hx (abs_le.mp habs)))
  have he (i k : Fin 3) := hu.2 bookCutoff bookCutoff_smooth hsupp i k.val (by omega)
  choose C hC using he
  refine ⟨1, one_pos, ∑ i, ∑ k, C i k, ?_⟩
  intro y
  let f (i : Fin 3) := bookLocalized u 1 y i
  have hf (i : Fin 3) : ContDiff ℝ ∞ (f i) := by
    have hi := (contDiff_pi.mp hu.1) i
    change ContDiff ℝ ∞ (bookLocalized u 1 y i)
    rw [bookLocalized_one]
    exact (bookCutoff_smooth.comp (contDiff_id.sub contDiff_const)).mul hi
  have hbound (i k : Fin 3) :
      Integrable (fun x => (iteratedDeriv k.val (f i) x)^2) ∧
      (∫ x, (iteratedDeriv k.val (f i) x)^2) ≤ C i k := by
    rw [show f i = fun x => bookCutoff (x - y) * u x i from bookLocalized_one u y i]
    exact hC i k y
  refine ⟨fun i k => iteratedDeriv k.val (f i), ?_, ?_, ?_⟩
  · intro i
    have h₁ := isWeakDerivative_deriv (hf i)
    have h₂ := isWeakDerivative_deriv (contDiff_infty_iff_deriv.mp (hf i)).2
    refine ⟨iteratedDeriv_zero, ?_, ?_⟩
    · change IsWeakDerivative (iteratedDeriv 0 (f i)) (iteratedDeriv 1 (f i))
      simpa only [iteratedDeriv_zero, iteratedDeriv_one] using h₁
    · change IsWeakDerivative (iteratedDeriv 1 (f i)) (iteratedDeriv 2 (f i))
      simpa only [show (2 : ℕ) = 1 + 1 from rfl, iteratedDeriv_succ (n := 1),
        iteratedDeriv_one] using h₂
  · intro i k
    exact (memLp_two_iff_integrable_sq
      ((hf i).continuous_iteratedDeriv k.val (by simp)).aestronglyMeasurable).2 (hbound i k).1
  · exact Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun k _ => (hbound i k).2))

theorem profile_mem_bookH2 {t : ℝ} (ht : t < 1) : BookH2 (profile t) :=
  (profile_mem_uniformlyLocalH2 ht).bookH2

end Majda
