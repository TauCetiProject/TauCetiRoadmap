module

public import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import TauCeti.AlgebraicGeometry.AbelianVariety.Isogeny.Basic
public import TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace
public import TauCeti.AlgebraicGeometry.Frobenius.Basic

/-!
# Crystals and syntomic windows, part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, with the few definitions they need.

Stated below: two theorems of commutative algebra, the general form of the determinant bound
whose local case the degree headline uses and the recognition on which the trace headline rests,
the height-one headline for abelian varieties, and the trace headline:

* The determinant over a maximal ideal (README 0.3): for a commutative ring `R`, a maximal ideal
  `𝔪` and a square matrix `M` of size `N` over `R`, `det M ∈ 𝔪 ^ (N − r)`, where `r` is the rank
  of the reduction of `M` modulo `𝔪` over the field `R/𝔪`. Stated as
  `det_mem_maximalIdeal_pow_of_rank`. The degree headline uses only its case of a local ring
  with maximal ideal `pR`, which Tau Ceti has as `Matrix.pow_finrank_residueKer_dvd_det`.
* Recognition by integer resultant tests (README 0.4): over a nonzero commutative ring `R` in
  which every nonzero integer is a non-zero-divisor, with a ring map `ι : ℤ_p → R` and an
  endomorphism `s` whose fixed elements come from `ℤ_p`, a monic `s`-fixed polynomial `P` is the
  image of a monic `Q ∈ ℚ[X]` of the same degree as soon as every nonzero `Res(Q, F)`, `F ∈ ℤ[X]`,
  is an integer dividing `Res(P, F)` in `R`. Stated as `eq_map_of_resultant_tests_of_fixed`.
* Height one (README 1.1 (b)), for abelian varieties: an isogeny `f : A → B` of abelian varieties
  over a field of characteristic `p` whose kernel is killed by Frobenius has degree
  `p ^ (dim ker Tan f)`, the degree being the rank of `f` at the origin of `B`. Stated as
  `isogeny_degree_eq_pow_of_frobenius_kills_kernel`. The structure theorem for finite group
  schemes of height one on which it rests belongs to FiniteFlatGroupsAndIntegralPadicHodgeTheory.
* Traces from matrix realisations (README 2.2 (f)): for an abelian variety `G` of dimension `g`
  over a field with `q` elements, a polynomial `P` fitted to the counts of `G`, a ring
  homomorphism `ρ : End G → M_2g(R)` with `deg f ∣ det ρ(f)` for every isogeny `f`, and `v` acting
  on geometric points as `q` times the geometric Frobenius with `s`-fixed characteristic
  polynomial, the characteristic polynomial of `ρ(v)` is the image under `ι : ℤ_p → R` of
  `q^(2g) P(X/q)`, whose rational coefficients lie in `ℤ_p`, and the trace of `ρ(v)` maps to
  `q · tr G`. Stated as `charpoly_eq_scaleRoots_of_degree_dvd_det`, without the three inputs the
  README's statement takes, which hold for every abelian variety over a finite field. A roadmap
  file cannot import another, so the fitted predicate, the points with values in a ring and the
  transport of points of NeronModelsAndHeightsPartII §1.1 are restated here with that roadmap's
  bodies: `IsFittedToCounts`, `pointOver` and `transportHom`.

Not statable at the pins:

* Degree against determinant (README 1.1 (e), (f)): for a local reduction `π : R → k` at `p` onto
  a field (which then has characteristic `p`), a model over `π` of a universal vector extension of
  an abelian variety `A` over `k` and a comparison of the crystal at `π`, the degree of every
  isogeny `f : A → A` divides the determinant of its comparison matrix, given the image and degree
  theorems for isogenies and the injectivity of the lift of Verschiebung. Neither library has
  commutative groups given by their points over a base with universal vector extensions with
  coordinates, models of them over a reduction of a ring weakly complete and dagger-finite at `p`
  on which `p` is a non-zero-divisor, or the packages and comparisons of the crystal. The degree
  of an isogeny is at the pins (Mathlib's rank `Scheme.Hom.finrank` at the origin, Tau Ceti's
  `TauCeti.GroupScheme.degree`).
* The crystalline trace identity (README 2.2 (e), (g)): for an abelian scheme `A` over
  `Spec 𝔽_p[T, T⁻¹]` with a model of its universal vector extension over the weak completion `GW`
  of `ℤ[T, T⁻¹]`, a crystal theory and a field `k` with `p^d` elements,
  `p^d · Σ_(x ∈ 𝔾(k)) tr(A_x) = Σ_(a ∈ k^×) trace(e_a(V) ⋯ e_(a^(p^(d−1)))(V))`. Not statable: the
  crystal theories, models and universal vector extensions it speaks of are absent at the pins
  (Tau Ceti has the weak completion `TauCeti.Dagger.weakCompletion` and Mathlib the Witt vectors
  and Teichmüller lifts, which are all of its ring data; the Frobenius traces of its fibres are
  statable through the fitted polynomial below).
* Height one in its generality (README 1.1 (b)): an isogeny `f` of commutative groups over a field
  of characteristic `p` whose kernel is killed by Frobenius has degree `p ^ (dim ker Tan f)`. Not
  statable beyond abelian varieties: the pins have the degree (`TauCeti.GroupScheme.degree`, the
  rank of the kernel) and the Zariski tangent space at a point of any scheme, but no tangent map
  at the identity, linear over the base field, for a homomorphism of commutative group schemes
  over a field; they have one for homomorphisms of abelian varieties
  (`AbelianVariety.tangentSpaceMap`), and for natural transformations of representable functors
  of points, which are not tied to group schemes over `Spec k` or their degree.
-/

@[expose] public section

namespace TauCetiRoadmap.CrystalsAndSyntomicWindowsPartV

universe u

open Polynomial

/-! ## Layer 0: Determinants modulo a maximal ideal and recognition by resultant tests -/

/-- **The determinant lies in the power of a maximal ideal given by the corank** (README 0.3).
For a commutative ring `R`, a maximal ideal `𝔪` and a square matrix `M` over `R` indexed by a
finite type of cardinality `N`, `det M ∈ 𝔪 ^ (N − r)`, where `r` is the rank of the reduction of
`M` modulo `𝔪`, a matrix over the field `R/𝔪`. For a local ring whose maximal ideal is generated by
`ϖ` this is Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det`; here `R` need not be local and `𝔪`
need not be principal. -/
theorem det_mem_maximalIdeal_pow_of_rank {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    [DecidableEq n] (𝔪 : Ideal R) [𝔪.IsMaximal] (M : Matrix n n R) :
    M.det ∈ 𝔪 ^ (Fintype.card n - (M.map (Ideal.Quotient.mk 𝔪)).rank) := by
  sorry

/-- **Recognition of a polynomial over a ring with a Frobenius-like endomorphism by integer
resultant tests** (README 0.4). Let `p` be a prime, `R` a nonzero commutative ring in which every
nonzero integer is a non-zero-divisor, `ι : ℤ_p → R` a ring map and `s` a ring endomorphism of `R`
whose fixed elements all lie in the image of `ι`. Let `P ∈ R[X]` be monic and fixed by `s`
coefficientwise, and `Q ∈ ℚ[X]` monic of the same degree, such that for every `F ∈ ℤ[X]` with
`Res(Q, F) ≠ 0` the rational number `Res(Q, F)` is an integer `n` and `n` divides `Res(P, F)` in
`R` (resultants at the natural degrees, `F` mapped to `ℚ[X]` and `R[X]`). Then `Q` has coefficients
in `ℤ_p` and `P` is its image under `ι`: there is `Q₀ ∈ ℤ_p[X]` with image `Q` in `ℚ_p[X]` and
image `P` under `ι`. In particular `P` maps to `Q` under every ring map from `R` to a `ℚ`-algebra.
The formal library's form (OAI26lib, `FrobeniusPolynomials/Recover.lean`, `frobenius_recovery`)
assumes `R` a domain and `s`, `ι` and the ring map injective. -/
theorem eq_map_of_resultant_tests_of_fixed {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R]
    [Nontrivial R] (hR : ∀ n : ℤ, n ≠ 0 → (n : R) ∈ nonZeroDivisors R)
    (ι : ℤ_[p] →+* R) (s : R →+* R) (hs : ∀ x : R, s x = x → x ∈ ι.range)
    {P : R[X]} (hP : P.Monic) (hsP : P.map s = P) {Q : ℚ[X]} (hQ : Q.Monic)
    (hdeg : P.natDegree = Q.natDegree)
    (htest : ∀ F : ℤ[X], Q.resultant (F.map (Int.castRingHom ℚ)) ≠ 0 →
      ∃ n : ℤ, (n : ℚ) = Q.resultant (F.map (Int.castRingHom ℚ)) ∧
        (n : R) ∣ P.resultant (F.map (Int.castRingHom R))) :
    (∃ Q₀ : ℤ_[p][X], Q₀.map (algebraMap ℤ_[p] ℚ_[p]) = Q.map (algebraMap ℚ ℚ_[p]) ∧
        Q₀.map ι = P) ∧
      ∀ (S : Type*) [CommRing S] [Algebra ℚ S] (j : R →+* S),
        P.map j = Q.map (algebraMap ℚ S) := by
  sorry

/-! ## Layer 1: Degrees of isogenies against determinants on the crystal -/

open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry in
/-- **The degree of an isogeny whose kernel is killed by Frobenius** (README 1.1 (b), for
abelian varieties). Let `K` be a field of characteristic `p` and `f : A → B` an isogeny of abelian
varieties over `K` such that for every scheme `T` on which `p` vanishes, every point
`t : T → Spec K` and every point `x : T → A` over `t` with `f ∘ x` the zero point of `B` over `t`,
the pullback of `x` along the absolute Frobenius of `T` is the zero point of `A` over the
pullback of `t`. Then the degree of `f`, the rank of `f` at the origin of `B` (as
AbelianDualityAndLifting §2.3 defines it), is `p ^ (dim_K ker Tan f)`, `Tan f` the tangent map at
the identity. Quantifying over schemes `T` is equivalent to quantifying over affine ones, the
condition being local on `T`. The route goes through the structure of finite group schemes of
height one (Demazure, *Lectures on p-divisible groups*, Chapter II, §5; Stix, *A course on finite
flat group schemes and p-divisible groups*, Proposition 48). -/
theorem isogeny_degree_eq_pow_of_frobenius_kills_kernel {K : Type u} [Field K] (p : ℕ)
    [Fact p.Prime] [CharP K p] {A B : AbelianVariety K} (f : A ⟶ B)
    (hf : AbelianVariety.IsIsogeny f)
    (hker : ∀ (T : Scheme.{u}) (hT : (p : Γ(T, ⊤)) = 0) (t : T ⟶ Spec (.of K))
      (x : T ⟶ A.toScheme), x ≫ A.toOver.hom = t →
      x ≫ AbelianVariety.Hom.toSchemeHom f = t ≫ B.zeroSection →
      T.frobenius p hT ≫ x = T.frobenius p hT ≫ t ≫ A.zeroSection) :
    (AbelianVariety.Hom.toSchemeHom f).finrank B.zeroPoint =
      p ^ Module.finrank K (LinearMap.ker (AbelianVariety.tangentSpaceMap f)) := by
  sorry

/-! ## Layer 2: Frobenius traces from matrix realisations and the crystalline trace identity -/

open CategoryTheory AlgebraicGeometry in
/-- For a ring map `i : k → R`, the scheme `Spec R` as a `k`-scheme through `Spec i`: the points of
a `k`-scheme `G` over `i` are the morphisms `pointOver i ⟶ G`. Restated from
NeronModelsAndHeightsPartII §1.1 with that roadmap's body. -/
noncomputable abbrev pointOver {k R : Type u} [Field k] [CommRing R] (i : k →+* R) :
    Over (Spec (.of k)) :=
  Over.mk (Spec.map (CommRingCat.ofHom i))

open CategoryTheory AlgebraicGeometry in
open scoped MonObj in
/-- The transport `σ_* : G(i) → G(i)`, `a ↦ a ∘ Spec σ`, along a ring endomorphism `σ` of `K`
with `σ ∘ i = i`, as a homomorphism of the groups of points. Restated from
NeronModelsAndHeightsPartII §1.1 (b) with that roadmap's body. -/
noncomputable def transportHom {k K : Type u} [Field k] [Field K] {i : k →+* K} (σ : K →+* K)
    (hσ : σ.comp i = i) (G : Over (Spec (.of k))) [GrpObj G] :
    (pointOver i ⟶ G) →* (pointOver i ⟶ G) where
  toFun a := Over.homMk (U := pointOver i) (V := pointOver i) (Spec.map (CommRingCat.ofHom σ))
      (by
        change Spec.map _ ≫ Spec.map _ = Spec.map _
        rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, hσ]) ≫ a
  map_one' := MonObj.comp_one _
  map_mul' a b := MonObj.comp_mul _ a b

open CategoryTheory AlgebraicGeometry in
/-- `P ∈ ℚ[X]` is *fitted to the counts* of a group `G` over a finite field `k` all of whose
relative dimensions are `d`: `P` is monic, `P(0) ≠ 0`, every complex root `α` has `|α|² ≤ 1/#k`,
and for every finite field `k′` with a ring map `i : k → k′` and every `n` with `#k′ = (#k)ⁿ`, the
product of `1 − αⁿ` over the complex roots with multiplicity is `#G(k′)/(#k′)^d`. Restated from
NeronModelsAndHeightsPartII §1.1 (a) with that roadmap's body; for a good commutative group the
only such polynomial is its Frobenius polynomial `P_G` (NeronModelsAndHeightsPartII §1.6). -/
def IsFittedToCounts (k : Type u) [Field k] (G : Over (Spec (.of k))) (d : ℕ) (P : ℚ[X]) : Prop :=
  P.Monic ∧ P.coeff 0 ≠ 0 ∧ (∀ α ∈ P.aroots ℂ, ‖α‖ ^ 2 ≤ (Nat.card k : ℝ)⁻¹) ∧
    ∀ (k' : Type u) [Field k'] [Finite k'] (i : k →+* k') (n : ℕ), Nat.card k' = Nat.card k ^ n →
      ((P.aroots ℂ).map fun α ↦ 1 - α ^ n).prod =
        (Nat.card (pointOver i ⟶ G) : ℂ) / (Nat.card k' : ℂ) ^ d

open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry in
/-- **The criterion recovers the characteristic polynomial** (README 2.2 (f), in its form without
the three inputs). Let `k` be a finite field with `q` elements, `G` an abelian variety of dimension
`g` over `k` and `P` a polynomial fitted to the counts of `G` (its Frobenius polynomial `P_G`). Let
`p` be a prime, `R` a nonzero commutative ring in which every nonzero integer is a
non-zero-divisor, `ι : ℤ_p → R` a ring map and `s` a ring endomorphism of `R` whose fixed elements
lie in the image of `ι`; let `I` be a finite set with `2g` elements and `ρ : End G → M_I(R)` a ring
homomorphism such that the degree of every isogeny `f` (the rank of `f` at the origin) divides
`det ρ(f)`. Let `v ∈ End G` satisfy `v ∘ x = [q] ∘ τ_*(x)` for every algebraically closed field `Ω`,
ring map `i : k → Ω`, ring endomorphism `τ` of `Ω` fixing `i` with `τ(z)^q = z` for all `z` (the
geometric Frobenius) and point `x` of `G` with values in `Ω`, and let the characteristic polynomial
of `ρ(v)` be fixed by `s`. Then `b_G = q^(2g) P(X/q)`, Mathlib's `scaleRoots P q`, has
coefficients in `ℤ_p` and its image under `ι` is the characteristic polynomial of `ρ(v)`; under
every ring map `j` from `R` to a `ℚ`-algebra, that characteristic polynomial maps to `b_G` and the
trace of `ρ(v)` to `q · tr G`, `tr G` minus the next-to-leading coefficient of `P`. The README
states 2.2 (f) given the Frobenius-polynomial hypothesis, the determinant identity on Tate modules
and the isogeny theorems; these hold for every abelian variety over a finite field, so they are
not hypotheses here. The dual of the `q`-Frobenius endomorphism is such a `v`. -/
theorem charpoly_eq_scaleRoots_of_degree_dvd_det {p : ℕ} [Fact p.Prime]
    (k : Type u) [Field k] [Finite k] (G : AbelianVariety k) (g : ℕ)
    (hg : G.dim = ((g : ℕ∞) : WithBot ℕ∞)) (P : ℚ[X]) (hP : IsFittedToCounts k G.toOver g P)
    {R : Type*} [CommRing R] [Nontrivial R] (hR : ∀ n : ℤ, n ≠ 0 → (n : R) ∈ nonZeroDivisors R)
    (ι : ℤ_[p] →+* R) (s : R →+* R) (hs : ∀ x : R, s x = x → x ∈ ι.range)
    {I : Type*} [Fintype I] [DecidableEq I] (hI : Fintype.card I = 2 * g)
    (ρ : AbelianVariety.End G →+* Matrix I I R)
    (hρ : ∀ f : AbelianVariety.End G, AbelianVariety.IsIsogeny f.toHom →
      ((AbelianVariety.Hom.toSchemeHom f.toHom).finrank G.zeroPoint : R) ∣ (ρ f).det)
    (v : AbelianVariety.End G)
    (hv : ∀ (Ω : Type u) [Field Ω] [IsAlgClosed Ω] (i : k →+* Ω) (τ : Ω →+* Ω)
      (hτ : τ.comp i = i), (∀ z, τ z ^ Nat.card k = z) →
      ∀ x : pointOver i ⟶ G.toOver,
        x ≫ AbelianVariety.Hom.toOverHom v.toHom =
          transportHom τ hτ G.toOver x ≫
            AbelianVariety.Hom.toOverHom (AbelianVariety.mulBy G (Nat.card k)))
    (hsv : (ρ v).charpoly.map s = (ρ v).charpoly) :
    (∃ Q₀ : ℤ_[p][X], Q₀.map (algebraMap ℤ_[p] ℚ_[p]) =
        (P.scaleRoots (Nat.card k : ℚ)).map (algebraMap ℚ ℚ_[p]) ∧ Q₀.map ι = (ρ v).charpoly) ∧
      ∀ (S : Type*) [CommRing S] [Algebra ℚ S] (j : R →+* S),
        (ρ v).charpoly.map j = (P.scaleRoots (Nat.card k : ℚ)).map (algebraMap ℚ S) ∧
          j (ρ v).trace = algebraMap ℚ S (-((Nat.card k : ℚ) * P.nextCoeff)) := by
  sorry

end TauCetiRoadmap.CrystalsAndSyntomicWindowsPartV
