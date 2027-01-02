import Mathlib

/-!
# Sampling and discrete Fourier analysis: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
three definitions they need; every definition has a real body. Every headline theorem of the README
is statable at the pins and is stated here. The README's remaining API lists and Checks are not
restated.

The discrete Fourier transform is Mathlib's `ZMod.dft`, `ZMod.dft Φ k = ∑ j, e(-j k / N) Φ j` with
`e(x) = exp (2 π i x)`, unnormalized. Circulant matrices are Mathlib's `Matrix.circulant`, with
entries `v (i - j)`. Convolution on `ZMod N` and on `ℤ` is Mathlib's discrete convolution
`DiscreteConvolution.addRingConvolution` (notation `⋆ᵣ₊`), whose value at `x` is the sum of
`f a * g b` over the pairs with `a + b = x`; on `ℤ` that sum is a `tsum`, so a statement about it
carries the existence of the convolution. The Fourier transform on `ℝ` is Mathlib's
`𝓕 f ξ = ∫ x, exp (-2 π i x ξ) f x`, in ordinary frequency, with inverse `𝓕⁻`. Mathlib's
`Real.sinc x` is `sin x / x`, so the normalized cardinal sine of the sampling series is
`Real.sinc (π x)`.
-/

noncomputable section

open Complex Real MeasureTheory Filter Topology Matrix Polynomial Function
open scoped FourierTransform DiscreteConvolution SchwartzMap

namespace TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis

variable {N : ℕ} [NeZero N]

/-! ## Layer 1: the discrete Fourier transform on ZMod N -/

/-- 1.1 Parseval's identity for the unnormalized discrete Fourier transform:
`∑ₖ conj (𝓕Φ k) 𝓕Ψ k = N ∑ⱼ conj (Φ j) Ψ j`. -/
theorem dft_inner (Φ Ψ : ZMod N → ℂ) :
    ∑ k, starRingEnd ℂ (ZMod.dft Φ k) * ZMod.dft Ψ k =
      N * ∑ j, starRingEnd ℂ (Φ j) * Ψ j := by
  sorry

/-- 1.2 The cyclic convolution theorem: the discrete Fourier transform of the convolution
`(Φ ⋆ Ψ) x = ∑_{a + b = x} Φ a Ψ b` on `ZMod N` is the pointwise product of the transforms. -/
theorem dft_addRingConvolution (Φ Ψ : ZMod N → ℂ) :
    ZMod.dft (Φ ⋆ᵣ₊ Ψ) = ZMod.dft Φ * ZMod.dft Ψ := by
  sorry

/-! ## Layer 2: circulant matrices -/

variable (N) in
/-- 2.1 The matrix of the discrete Fourier transform: the entry in row `k` and column `j` is
`e(-j k / N)`, so that `dftMatrix N *ᵥ Φ = ZMod.dft Φ`. -/
def dftMatrix : Matrix (ZMod N) (ZMod N) ℂ :=
  Matrix.of fun k j => (ZMod.stdAddChar (-(j * k)) : ℂ)

/-- 2.1 The discrete Fourier transform diagonalizes every circulant matrix:
`F C(v) = diag (𝓕 v) F`, where `F` is the DFT matrix and `C(v)` the circulant matrix with first
column `v`. -/
theorem dftMatrix_mul_circulant (v : ZMod N → ℂ) :
    dftMatrix N * circulant v = diagonal (ZMod.dft v) * dftMatrix N := by
  sorry

/-- 2.2 The characteristic polynomial of a circulant matrix is `∏ₖ (X - 𝓕 v k)`, and its
determinant is `∏ₖ 𝓕 v k`. -/
theorem charpoly_circulant (v : ZMod N → ℂ) :
    (circulant v).charpoly = ∏ k, (X - C (ZMod.dft v k)) ∧
      (circulant v).det = ∏ k, ZMod.dft v k := by
  sorry

/-- 2.3 A matrix commutes with the cyclic shift `circulant (Pi.single 1 1)` if and only if it is
circulant. -/
theorem commute_circulant_single_iff (M : Matrix (ZMod N) (ZMod N) ℂ) :
    Commute M (circulant (Pi.single 1 1)) ↔ ∃ v, M = circulant v := by
  sorry

/-- 2.4 The map sending an element of the group algebra `ℂ[ZMod N]` to the circulant matrix of
its coefficients is an injective homomorphism of `ℂ`-algebras; its range is the set of circulant
matrices. -/
theorem exists_algHom_circulant :
    ∃ φ : AddMonoidAlgebra ℂ (ZMod N) →ₐ[ℂ] Matrix (ZMod N) (ZMod N) ℂ,
      Injective φ ∧ ∀ a, φ a = circulant fun i => a.coeff i := by
  sorry

/-! ## Layer 3: uncertainty principles on ZMod N -/

/-- 3.1 The uncertainty principle of Donoho and Stark: a nonzero `f` on `ZMod N` satisfies
`N ≤ |supp f| · |supp 𝓕f|`. -/
theorem le_ncard_support_mul (f : ZMod N → ℂ) (hf : f ≠ 0) :
    N ≤ (support f).ncard * (support (ZMod.dft f)).ncard := by
  sorry

/-- 3.2 Tao's uncertainty principle for a prime modulus: a nonzero `f` on `ZMod p` satisfies
`p + 1 ≤ |supp f| + |supp 𝓕f|` (Tao, Theorem 1.1). -/
theorem add_one_le_ncard_support_add {p : ℕ} [Fact p.Prime] (f : ZMod p → ℂ) (hf : f ≠ 0) :
    p + 1 ≤ (support f).ncard + (support (ZMod.dft f)).ncard := by
  sorry

/-- 3.3 The converse of 3.2: for `A`, `B ⊆ ZMod p` with `p + 1 ≤ |A| + |B|` (so that both are
nonempty) there is `f` with `supp f = A` and `supp 𝓕f = B` (Tao, Theorem 1.1). -/
theorem exists_support_eq {p : ℕ} [Fact p.Prime] (A B : Finset (ZMod p))
    (h : p + 1 ≤ A.card + B.card) :
    ∃ f : ZMod p → ℂ, support f = A ∧ support (ZMod.dft f) = B := by
  sorry

/-! ## Layer 4: convolution systems on ℤ -/

/-- 4.1 Stability of convolution systems: `h : ℤ → ℂ` is absolutely summable if and only if, for
every bounded `x : ℤ → ℂ`, the convolution `h ⋆ x` exists at every point and is bounded. -/
theorem summable_norm_iff_bounded_convolution (h : ℤ → ℂ) :
    Summable (fun n => ‖h n‖) ↔
      ∀ x : ℤ → ℂ, BddAbove (Set.range fun n => ‖x n‖) →
        DiscreteConvolution.AddConvolutionExists (LinearMap.mul ℕ ℂ) h x ∧
          BddAbove (Set.range fun n => ‖(h ⋆ᵣ₊ x) n‖) := by
  sorry

/-- 4.2 The gain of a stable convolution system: for absolutely summable `h`, the largest value
of `‖(h ⋆ x) n‖` over all `n` and all `x` bounded by `1` is `∑ₙ ‖h n‖`. -/
theorem isGreatest_norm_addRingConvolution (h : ℤ → ℂ) (hh : Summable fun n => ‖h n‖) :
    IsGreatest {c | ∃ (x : ℤ → ℂ) (n : ℤ), (∀ m, ‖x m‖ ≤ 1) ∧ c = ‖(h ⋆ᵣ₊ x) n‖}
      (∑' n, ‖h n‖) := by
  sorry

/-! ## Layer 5: aliasing -/

/-- 5.1 The aliasing formula: for a continuous `f : ℝ → ℂ` such that `f` and `𝓕 f` are both
`O(|x| ^ (-b))` at infinity for some `b > 1`, and a sampling step `T > 0`, the periodization of
the spectrum with period `1 / T` is `T` times the Fourier series of the samples `f (n T)`:
`∑ₖ 𝓕 f (ξ + k / T) = T ∑ₙ f (n T) exp (-2 π i n T ξ)`. -/
theorem tsum_fourier_add_div_eq (f : ℝ → ℂ) (hc : Continuous f) {b : ℝ} (hb : 1 < b)
    (hf : f =O[cocompact ℝ] (|·| ^ (-b))) (hFf : 𝓕 f =O[cocompact ℝ] (|·| ^ (-b)))
    {T : ℝ} (hT : 0 < T) (ξ : ℝ) :
    ∑' k : ℤ, 𝓕 f (ξ + k / T) =
      T * ∑' n : ℤ, f (n * T) * cexp (-(2 * π * I * n * T * ξ)) := by
  sorry

/-! ## Layer 6: band-limited functions and the sampling theorem -/

/-- 6.1 `f` is band-limited to `[-B, B]`: it is the inverse Fourier transform of a
square-integrable function vanishing outside `[-B, B]`. Such a spectrum is integrable, so `f` is
given pointwise by the integral `f t = ∫ ξ, exp (2 π i t ξ) G ξ`. -/
def IsBandLimited (B : ℝ) (f : ℝ → ℂ) : Prop :=
  ∃ G : ℝ → ℂ, MemLp G 2 ∧ (∀ ξ, B < |ξ| → G ξ = 0) ∧ f = 𝓕⁻ G

/-- 6.1 The partial sum over a finite set `S` of the sampling series at rate `2 B`:
`∑_{n ∈ S} f (n / (2 B)) sinc (2 B t - n)`, with the normalized cardinal sine. -/
def samplingSum (B : ℝ) (f : ℝ → ℂ) (S : Finset ℤ) (t : ℝ) : ℂ :=
  ∑ n ∈ S, f (n / (2 * B)) * (Real.sinc (π * (2 * B * t - n)) : ℂ)

/-- 6.2 The energy identity: a function band-limited to `[-B, B]` is square-integrable, and the
squares of its samples at rate `2 B` sum to `2 B ∫ |f|²`. -/
theorem memLp_and_hasSum_norm_sq {B : ℝ} {f : ℝ → ℂ} (hf : IsBandLimited B f) :
    MemLp f 2 ∧ HasSum (fun n : ℤ => ‖f (n / (2 * B))‖ ^ 2) (2 * B * ∫ t, ‖f t‖ ^ 2) := by
  sorry

/-- 6.3 The Whittaker–Shannon sampling theorem, uniform form: the sampling series of a function
band-limited to `[-B, B]` converges to it unconditionally and uniformly on `ℝ`. -/
theorem tendstoUniformly_samplingSum {B : ℝ} {f : ℝ → ℂ} (hf : IsBandLimited B f) :
    TendstoUniformly (samplingSum B f) f atTop := by
  sorry

/-- 6.3 The Whittaker–Shannon sampling theorem, `L²` form: the sampling series of a function
band-limited to `[-B, B]` converges to it unconditionally in `L²(ℝ)`. -/
theorem tendsto_eLpNorm_samplingSum {B : ℝ} {f : ℝ → ℂ} (hf : IsBandLimited B f) :
    Tendsto (fun S => eLpNorm (f - samplingSum B f S) 2) atTop (𝓝 0) := by
  sorry

/-- 6.4 Interpolation of square-summable data: for `B > 0`, every square-summable `c : ℤ → ℂ` is
the sequence of samples `f (n / (2 B))` of exactly one function `f` band-limited to `[-B, B]`. -/
theorem existsUnique_isBandLimited {B : ℝ} (hB : 0 < B) (c : ℤ → ℂ)
    (hc : Summable fun n => ‖c n‖ ^ 2) :
    ∃! f : ℝ → ℂ, IsBandLimited B f ∧ ∀ n : ℤ, f (n / (2 * B)) = c n := by
  sorry

/-- 6.5 Oversampling with a rapidly decaying kernel: let `T > 0` and let `φ` be a Schwartz
function with `𝓕 φ = 1` on `[-B, B]` and `𝓕 φ ξ = 0` for `|ξ| ≥ 1 / T - B`. Then every `f`
band-limited to `[-B, B]` satisfies `f t = T ∑ₙ f (n T) φ (t - n T)`, the series converging
unconditionally. -/
theorem hasSum_oversampling {B T : ℝ} (hT : 0 < T) (φ : 𝓢(ℝ, ℂ))
    (h1 : ∀ ξ, |ξ| ≤ B → 𝓕 (φ : ℝ → ℂ) ξ = 1)
    (h0 : ∀ ξ, 1 / T - B ≤ |ξ| → 𝓕 (φ : ℝ → ℂ) ξ = 0)
    {f : ℝ → ℂ} (hf : IsBandLimited B f) (t : ℝ) :
    HasSum (fun n : ℤ => (T : ℂ) * f (n * T) * φ (t - n * T)) (f t) := by
  sorry

end TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis

/-- 1.3 The discrete Fourier transform of functions `ZMod N → A` attached to an additive
endomorphism `ζ` of an abelian group `A`: `dftEnd ζ x z = ∑_t ζ ^ (z t) (x t)`, the exponent `z t`
computed in `ZMod N` and read as a natural number below `N`. -/
def TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd {N : ℕ} [NeZero N] {A : Type*}
    [AddCommGroup A] (ζ : AddMonoid.End A) (x : ZMod N → A) (z : ZMod N) : A :=
  ∑ t : ZMod N, (ζ ^ (z * t).val) (x t)

/-- 1.3 Orthogonality and inversion for the transform with values in an abelian group: if `ζ` is an
additive endomorphism of `A` with `Φ_N(ζ) = 0`, then `ζ ^ N = 1`; `∑_z ζ ^ (z a) = 0` for every
nonzero `a` in `ZMod N`; the transforms of `ζ` and of `ζ⁻¹ = ζ ^ (N - 1)` compose, in either order,
to multiplication by `N`; the transform of `ζ` is injective exactly when `N • a = 0` forces `a = 0`
in `A`, and bijective exactly when multiplication by `N` is bijective on `A`. -/
theorem TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd_dftEnd {N : ℕ} [NeZero N]
    {A : Type*} [AddCommGroup A] (ζ : AddMonoid.End A)
    (hζ : Polynomial.aeval ζ (Polynomial.cyclotomic N ℤ) = 0) :
    ζ ^ N = 1 ∧
      (∀ a : ZMod N, a ≠ 0 → ∑ z : ZMod N, ζ ^ (z * a).val = 0) ∧
      (∀ x : ZMod N → A,
        TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd (ζ ^ (N - 1))
            (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd ζ x) = N • x ∧
          TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd ζ
            (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd (ζ ^ (N - 1)) x) = N • x) ∧
      (Function.Injective (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd (N := N) ζ) ↔
        ∀ a : A, N • a = 0 → a = 0) ∧
      (Function.Bijective (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd (N := N) ζ) ↔
        Function.Bijective fun a : A => N • a) := by
  sorry

/-- 2.5 The convolution with linear-map coefficients: for linear maps `f i : X → Z` with delays
`δ i`, the linear map `(Fin T → X) → (Fin N → Z)` whose coordinate `n` is the sum of the
`f i (x r)` over the pairs `(r, i)` with `r + δ i = n`; it is the multiplication by
`A = ∑_i f i s ^ (δ i)` on the polynomials `∑_r x r s ^ r` of degree below `T`. -/
def TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.opConv {K X Z ι : Type*} [Field K]
    [AddCommGroup X] [Module K X] [AddCommGroup Z] [Module K Z] [Fintype ι]
    (f : ι → X →ₗ[K] Z) (δ : ι → ℕ) (T N : ℕ) : (Fin T → X) →ₗ[K] (Fin N → Z) :=
  LinearMap.pi fun n : Fin N =>
    ∑ r : Fin T, ∑ i : ι, if (r : ℕ) + δ i = n then (f i).comp (LinearMap.proj r) else 0

/-- 2.5(i) The bound at a point: if `T ≥ 1` and `N ≥ T + δ i` for every `i`, then for every
subspace `U` of `X` and every `λ ∈ K`, `T · dim A(λ)(U) ≤ dim C(U^T)`, where
`A(λ) = ∑_i λ ^ (δ i) f i` and `C` is the convolution `opConv f δ T N`. -/
theorem TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.mul_finrank_map_le_finrank_map_opConv
    {K X Z ι : Type*} [Field K] [AddCommGroup X] [Module K X] [FiniteDimensional K X]
    [AddCommGroup Z] [Module K Z] [FiniteDimensional K Z] [Fintype ι]
    (f : ι → X →ₗ[K] Z) (δ : ι → ℕ) {T N : ℕ} (hT : 1 ≤ T) (hTN : T ≤ N)
    (hδ : ∀ i, T + δ i ≤ N) (U : Submodule K X) (c : K) :
    T * Module.finrank K (U.map (∑ i, c ^ δ i • f i)) ≤
      Module.finrank K ((Submodule.pi Set.univ fun _ : Fin T => U).map
        (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.opConv f δ T N)) := by
  sorry

/-- 2.5(ii) The bound by the transform: if `N` is invertible in `K`, `v` is an endomorphism of `Z`
with `Φ_N(v) = 0`, `u` an endomorphism of `X` with `f i ∘ u = v ∘ f i` for every `i`, and `U` a
`u`-stable subspace, then `dim C(U^T) ≤ ∑_{z < N} dim R(z)(U)` with
`R(z) = ∑_i v ^ (z δ i) ∘ f i`. -/
theorem TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.finrank_map_opConv_le_sum
    {K X Z ι : Type*} [Field K] [AddCommGroup X] [Module K X] [FiniteDimensional K X]
    [AddCommGroup Z] [Module K Z] [FiniteDimensional K Z] [Fintype ι]
    (f : ι → X →ₗ[K] Z) (δ : ι → ℕ) {T N : ℕ} (hT : 1 ≤ T) (hTN : T ≤ N)
    (hδ : ∀ i, T + δ i ≤ N) (hN : (N : K) ≠ 0) (v : Module.End K Z)
    (hv : Polynomial.aeval v (Polynomial.cyclotomic N K) = 0) (u : Module.End K X)
    (hfu : ∀ i, (f i).comp u = v.comp (f i)) (U : Submodule K X) (hU : U.map u ≤ U) :
    Module.finrank K ((Submodule.pi Set.univ fun _ : Fin T => U).map
        (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.opConv f δ T N)) ≤
      ∑ z : Fin N, Module.finrank K (U.map (∑ i, (v ^ ((z : ℕ) * δ i)).comp (f i))) := by
  sorry
