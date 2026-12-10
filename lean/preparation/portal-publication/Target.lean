import Mathlib

open Filter MeasureTheory
open scoped BigOperators Topology

noncomputable def cauchyUnitWindowMeasure : Measure ℝ :=
  volume.restrict (Set.Icc (-1 : ℝ) 1)

abbrev CauchyUnitWindow :=
  Lp ℂ 2 cauchyUnitWindowMeasure

noncomputable def cauchyWindowKernel (C u v : ℝ) : ℂ :=
  (↑(C / (4 * Real.pi)) : ℂ) / (1 - Complex.I * (↑(C * (u - v) / 2) : ℂ))

/-- A complete eigenbasis for the integral operator with kernel
`cauchyWindowKernel C`, including the zero eigenspace. -/
structure CauchyWindowSpectrum (C : ℝ) where
  eigenvalues : ℕ → ℝ
  eigenvectors : ℕ → CauchyUnitWindow
  orthonormal : Orthonormal ℂ eigenvectors
  complete : Dense (Submodule.span ℂ (Set.range eigenvectors) : Set CauchyUnitWindow)
  eigenvalue_bounds : ∀ n, eigenvalues n ∈ Set.Icc (0 : ℝ) 1
  eigenvector_equation : ∀ n : ℕ, ∀ᵐ u ∂cauchyUnitWindowMeasure,
    (∫ v : ℝ, cauchyWindowKernel C u v * (eigenvectors n) v ∂cauchyUnitWindowMeasure) =
      (↑(eigenvalues n) : ℂ) * (eigenvectors n) u
  trace_sum : HasSum eigenvalues (C / (2 * Real.pi))

abbrev CauchyGibbsParameters :=
  Set.Ioi (0 : ℝ) × Set.Ici (2 : ℝ)

noncomputable def cauchySlowOrderFilter : Filter CauchyGibbsParameters :=
  Filter.comap (fun p : CauchyGibbsParameters => p.1.val) atTop ⊓
  Filter.comap (fun p : CauchyGibbsParameters => p.2.val) atTop ⊓
  Filter.comap (fun p : CauchyGibbsParameters =>
    p.2.val * Real.log p.1.val / p.1.val) (𝓝 0)

noncomputable def cauchyPowerTrace {C : ℝ} (s : CauchyWindowSpectrum C) (power : ℝ) : ℝ :=
  ∑' n, Real.rpow (s.eigenvalues n) power

noncomputable def cauchyNormalizedPowerEigenvalue {C : ℝ} (s : CauchyWindowSpectrum C)
    (alpha : ℝ) (n : ℕ) : ℝ :=
  Real.rpow (s.eigenvalues n) alpha / cauchyPowerTrace s alpha

noncomputable def cauchyGibbsEntropyTerm {C : ℝ} (s : CauchyWindowSpectrum C)
    (alpha : ℝ) (n : ℕ) : ℝ :=
  let p := cauchyNormalizedPowerEigenvalue s alpha n
  -(p * Real.log p)

noncomputable def cauchyLogPowerTraceDifference {C : ℝ} (s : CauchyWindowSpectrum C)
    (alpha t : ℝ) : ℝ :=
  Real.log (cauchyPowerTrace s (t * alpha)) - Real.log (cauchyPowerTrace s alpha)

noncomputable def cauchyLogPowerTraceSlope {C : ℝ} (s : CauchyWindowSpectrum C) (alpha : ℝ) : ℝ :=
  alpha * (∑' n, Real.rpow (s.eigenvalues n) alpha * Real.log (s.eigenvalues n)) /
    cauchyPowerTrace s alpha

def wishpool_target_prop : Prop :=
  ∃ spectrum : (C : Set.Ioi (0 : ℝ)) → CauchyWindowSpectrum C.val,
    (∀ p : CauchyGibbsParameters,
      0 < cauchyPowerTrace (spectrum p.1) p.2.val ∧
      Summable (cauchyGibbsEntropyTerm (spectrum p.1) p.2.val) ∧
      HasDerivAt (cauchyLogPowerTraceDifference (spectrum p.1) p.2.val)
        (cauchyLogPowerTraceSlope (spectrum p.1) p.2.val) 1) ∧
    Tendsto (fun p : CauchyGibbsParameters =>
      deriv (cauchyLogPowerTraceDifference (spectrum p.1) p.2.val) 1)
      cauchySlowOrderFilter (𝓝 (-1 : ℝ)) ∧
    Tendsto (fun p : CauchyGibbsParameters =>
      (∑' n, cauchyGibbsEntropyTerm (spectrum p.1) p.2.val n) -
        Real.log ((p.1.val / p.2.val) / (2 * Real.pi)))
      cauchySlowOrderFilter (𝓝 (1 : ℝ))
