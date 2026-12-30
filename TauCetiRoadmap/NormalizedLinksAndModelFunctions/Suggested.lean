module

import Mathlib

/-!
# Normalized links and model functions: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti APIs, each with `sorry`, together with the few
definitions they need.

The space `X^ℶ` of a locally Noetherian scheme is the type `CentredSeminorm X` of pairs of a point
`ζ` and a multiplicative seminorm on the local ring at `ζ`, bounded by one and smaller than one
exactly on the maximal ideal (README 1.2); its topology is the final topology of the pieces over
affine opens, each with the topology of pointwise convergence on the sections. The punctured tube
(2.1), the normalized link as the quotient by the orbits of `p ↦ p ^ t` (2.3), the values `|𝔟|(x)`
of ideal sheaves (1.6), the slices `|𝔞| = e⁻¹` (2.3) and flag ideals (4.2) are defined on it. Values
are multiplicative: `|𝔟|(x) ≤ |𝔠|(x)` says `v_x(𝔟) ≥ v_x(𝔠)`.

Stated here: compactness and Hausdorffness of `X^ℶ` (1.2, 1.6) and of normalized links (2.3), the
homeomorphism of a slice onto the normalized link (2.3), the invariance of the punctured tube under
proper morphisms that are isomorphisms off the centre (2.2), the integral-closure criterion on the
punctured tube (3.3), the density of the functions of ideals cosupported in the centre on a slice
(4.1), and the density of the piecewise linear functions of flag ideals (4.2).

Not statable at the pins:

* the comparison of `X^ℶ` with the analytification over a trivially valued field (1.7), the link at
  infinity (2.5) and the comparison of the generic fibre of a model with `X^an` over the fraction
  field of a complete discrete valuation ring (2.4: its image, a compact analytic domain, all of
  `X^an` for a proper model): neither pinned library has the Berkovich analytification of a scheme
  over a non-archimedean field;
* the density of the model functions `φ_D` of vertical Cartier divisors in `C(X^an, ℝ)` (4.3): it
  needs `X^an`, and the function `φ_D` of a Cartier divisor on `X^ℶ`; Tau Ceti has `CartierDivisor`,
  but the value of a point of `X^ℶ` on it is read from local equations at the centre, and that it
  does not depend on them is a theorem (3.2), not a simple definition. On one model `𝒳` over the
  discrete valuation ring, the density on `𝒳̂_η` of the functions `log|𝔟|` of vertical ideal sheaves
  is the case `𝔞 = (ϖ)` of `exists_approx_log_absIdeal`, since `𝒳̂_η` is that slice (2.4);
* the map from the Zariski–Riemann space and its Hausdorff quotient at a normal surface point
  (2.6): the map is built from the coarsening chain of a valuation ring and the valuations it
  induces on residue fields, which neither pinned library provides, so stating it would mean
  defining new data here;
* the analytic structure over a trivially valued field and the normalized spaces of special formal
  schemes (2.7): neither pinned library has non-archimedean analytic spaces or the Berkovich space
  of a formal scheme (Tau Ceti has `TauCeti.FormalScheme` and `TauCeti.Spectrum`, the spectrum of a
  seminormed ring, but no analytic structure on them);
* the dual complex and the skeleton of a strict normal crossings pair with its retraction (5.1–5.3),
  the skeleta of models (5.4), the limit theorems for a pair (5.6) and for the valuation space of a
  regular excellent `ℚ`-scheme (5.7), and the contraction of a punctured tube onto its skeleton with
  the homotopy types of punctured tubes, normalized links and dual complexes (5.8): Tau Ceti has
  strict normal crossings divisors on a scheme (`AlgebraicGeometry.Scheme.SNCData` with
  `AlgebraicGeometry.Scheme.SNCData.IsTransverse`, and
  `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`), but neither pinned library has
  their incidence complexes with the realizations, log resolutions, or the monomial valuations of a
  regular local ring (whose existence is itself a theorem of LocalUniformization §1.2).

The definitions `IsIntegralOverIdeal` and `idealIntegralClosure` repeat, with the same bodies,
those of IntegralClosureOfIdealsAndReductions (its Conventions and §1.1), which
IntegralClosureOfIdealsAndReductionsPartII also repeats, so that the integral-closure criterion can
be stated without importing another roadmap.
-/

noncomputable section

open AlgebraicGeometry CategoryTheory Topology Polynomial

namespace TauCetiRoadmap.NormalizedLinksAndModelFunctions

universe u

/-! ## Layer 1: The space of centred seminorms -/

/-- The kernel `{p = 0}` of a multiplicative seminorm on a commutative ring, an ideal; it is
prime (README 1.1, the support of `p`). -/
def kerIdeal {A : Type*} [CommRing A] (p : MulRingSeminorm A) : Ideal A where
  carrier := {a | p a = 0}
  zero_mem' := map_zero p
  add_mem' {a b} ha hb := le_antisymm
    (by simpa [Set.mem_ofPred_eq.mp ha, Set.mem_ofPred_eq.mp hb] using map_add_le_add p a b)
    (apply_nonneg p _)
  smul_mem' c a ha := by
    simp only [Set.mem_ofPred_eq, smul_eq_mul, map_mul] at ha ⊢
    rw [ha, mul_zero]

/-- The kernel of a multiplicative seminorm is a prime ideal: `p(1) = 1` and `ℝ` has no zero
divisors. -/
instance kerIdeal.isPrime {A : Type*} [CommRing A] (p : MulRingSeminorm A) :
    (kerIdeal p).IsPrime where
  ne_top' h := by
    have h1 : (1 : A) ∈ kerIdeal p := h ▸ Submodule.mem_top
    simp [kerIdeal] at h1
  mem_or_mem' {a b} h := by
    simpa [kerIdeal, map_mul, mul_eq_zero] using h

/-- A point of `X^ℶ` (README 1.2): a point `ζ` of `X`, its *centre*, and a multiplicative seminorm
`p` on the local ring `𝒪_{X,ζ}` with `p ≤ 1` and `{p < 1} = 𝔪_ζ` (Thuillier, Proposition et
Définition 1.3; Fantini, (2.17)). -/
structure CentredSeminorm (X : Scheme.{u}) where
  /-- The centre `c(x)`. -/
  centre : X
  /-- The seminorm on the local ring at the centre. -/
  seminorm : MulRingSeminorm (X.presheaf.stalk centre)
  le_one : ∀ f, seminorm f ≤ 1
  lt_one_iff : ∀ f, seminorm f < 1 ↔ f ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk centre)

namespace CentredSeminorm

variable {X : Scheme.{u}}

/-- The support `s(x)` (README 1.3): the generization of the centre whose prime in the local ring
at the centre is the kernel of the seminorm. -/
def support (x : CentredSeminorm X) : X :=
  X.fromSpecStalk x.centre (⟨kerIdeal x.seminorm, inferInstance⟩ : PrimeSpectrum _)

/-- The topology of `X^ℶ` (README 1.2): the final topology of the inclusions of the pieces
`U^ℶ = c⁻¹(U)`, `U` an affine open, each piece carrying the topology of pointwise convergence on
`Γ(X, U)`, through which it is identified with the seminorms on `Γ(X, U)` bounded by one. -/
instance : TopologicalSpace (CentredSeminorm X) :=
  ⨆ U : X.affineOpens, TopologicalSpace.coinduced Subtype.val
    (TopologicalSpace.induced
      (fun (x : {x : CentredSeminorm X // x.centre ∈ (U : X.Opens)}) (a : Γ(X, U)) =>
        x.1.seminorm (X.presheaf.germ (U : X.Opens) x.1.centre x.2 a)) inferInstance)

/-- The map `f^ℶ : Y^ℶ → X^ℶ`, `(ζ, p) ↦ (f(ζ), p ∘ f^♯_ζ)`, induced by a morphism of schemes
(README 1.4); the stalk map is local, so the centre condition is preserved. -/
def map {Y : Scheme.{u}} (f : Y ⟶ X) (y : CentredSeminorm Y) : CentredSeminorm X where
  centre := f y.centre
  seminorm :=
    { toFun := fun a => y.seminorm ((f.stalkMap y.centre).hom a)
      map_zero' := by simp
      add_le' := fun a b => by simpa using map_add_le_add y.seminorm _ _
      neg' := fun a => by simp
      map_one' := by simp
      map_mul' := fun a b => by simp }
  le_one a := y.le_one _
  lt_one_iff a := by
    change y.seminorm ((f.stalkMap y.centre).hom a) < 1 ↔ _
    rw [y.lt_one_iff, IsLocalRing.mem_maximalIdeal, IsLocalRing.mem_maximalIdeal,
      mem_nonunits_iff, mem_nonunits_iff, isUnit_map_iff]

/-- The value `|𝔟|(x) = exp(−v_x(𝔟))` of an ideal sheaf at a point (README 1.6): the largest value
of the seminorm on the germs at the centre of the sections of `𝔟` over affine opens. -/
def absIdeal (I : X.IdealSheafData) (x : CentredSeminorm X) : ℝ :=
  sSup {r | ∃ (U : X.affineOpens) (h : x.centre ∈ (U : X.Opens)), ∃ a ∈ I.ideal U,
    x.seminorm (X.presheaf.germ (U : X.Opens) x.centre h a) = r}

/-- **Compactness of `X^ℶ`** (README 1.2): `X^ℶ` is compact for every quasi-compact scheme `X`, with
no Noetherian hypothesis: it is the union of finitely many pieces `U^ℶ`, each the compact space
`M₁(Γ(X, U))` (for `X` of finite type over a trivially valued field: Fantini, (2.17), (2.26);
Thuillier, proof of Proposition et Définition 1.3, where the affine pieces are affinoid spectra). -/
theorem compactSpace [CompactSpace X] :
    CompactSpace (CentredSeminorm X) := by
  sorry

/-- **Hausdorffness of `X^ℶ`** (README 1.2, 1.6): for every locally Noetherian scheme `X`, separated
or not, the space `X^ℶ` is Hausdorff, because the values `|𝔟|` of ideal sheaves are continuous and
separate points (README 1.6). -/
theorem t2Space [IsLocallyNoetherian X] : T2Space (CentredSeminorm X) := by
  sorry

end CentredSeminorm

/-! ## Layer 2: Tubes, punctured tubes and normalized links -/

section Links

open CentredSeminorm

variable {X : Scheme.{u}}

/-- The punctured tube `T(X, Z)` of a subset `Z` (README 2.1): the points with centre in `Z` and
support outside `Z`. -/
def puncturedTube (Z : Set X) : Set (CentredSeminorm X) :=
  {x | x.centre ∈ Z ∧ x.support ∉ Z}

/-- Two points lie in the same orbit of the scaling action of `ℝ_{>0}` of README 1.5 (README 2.3):
they have the same centre and `|f|(y) = |f|(x) ^ t` for one `t > 0` and every germ of a
section `f`. -/
def SameOrbit (x y : CentredSeminorm X) : Prop :=
  x.centre = y.centre ∧ ∃ t : ℝ, 0 < t ∧
    ∀ (U : X.Opens) (hx : x.centre ∈ U) (hy : y.centre ∈ U) (a : Γ(X, U)),
      y.seminorm (X.presheaf.germ U y.centre hy a) =
        x.seminorm (X.presheaf.germ U x.centre hx a) ^ t

/-- The normalized link `NL(X, Z) = T(X, Z) / ℝ_{>0}` with the quotient topology (README 2.3;
Fantini, (3.6); de Felipe, Definition 2.4). -/
abbrev NormalizedLink (X : Scheme.{u}) (Z : Set X) : Type u :=
  Quot (fun x y : puncturedTube Z => SameOrbit x.1 y.1)

/-- The slice `S_𝔞 = {v(𝔞) = 1} = {|𝔞| = e⁻¹}` of an ideal sheaf (README 2.3). -/
def slice (𝔞 : X.IdealSheafData) : Set (CentredSeminorm X) :=
  {x | absIdeal 𝔞 x = Real.exp (-1)}

/-- **Compactness of normalized links** (README 2.3): for `X` Noetherian and `Z` closed, `NL(X, Z)`
is compact, being homeomorphic to the slice of an ideal sheaf with zero locus `Z`, a closed subset
of the compact `X^ℶ` (for a closed point of a variety: de Felipe, Lemmas 2.5, 2.6,
Proposition 2.9). -/
theorem NormalizedLink.compactSpace [IsNoetherian X] (Z : Set X) (hZ : IsClosed Z) :
    CompactSpace (NormalizedLink X Z) := by
  sorry

/-- **Hausdorffness of normalized links** (README 2.3): for `X` locally Noetherian and `Z` closed,
`NL(X, Z)` is Hausdorff. -/
theorem NormalizedLink.t2Space [IsLocallyNoetherian X] (Z : Set X) (hZ : IsClosed Z) :
    T2Space (NormalizedLink X Z) := by
  sorry

/-- **Slices** (README 2.3): for an ideal sheaf `𝔞` of a locally Noetherian scheme with zero locus
`Z`, the slice `{v(𝔞) = 1}` lies in the punctured tube `T(X, Z)` and maps homeomorphically onto
`NL(X, Z)` (Fantini, (3.6), Lemma (3.11); de Felipe, Lemma 2.6). -/
theorem exists_homeomorph_slice [IsLocallyNoetherian X] (𝔞 : X.IdealSheafData) :
    slice 𝔞 ⊆ puncturedTube (𝔞.support : Set X) ∧
      ∃ e : slice 𝔞 ≃ₜ NormalizedLink X (𝔞.support : Set X),
        ∀ (x : slice 𝔞) (hx : x.1 ∈ puncturedTube (𝔞.support : Set X)),
          e x = Quot.mk _ ⟨x.1, hx⟩ := by
  sorry

/-- **Invariance under modifications outside the centre** (README 2.2): if `f : X′ → X` is proper
and an isomorphism over `X ∖ Z`, then `f^ℶ` restricts to a homeomorphism
`T(X′, f⁻¹(Z)) ≅ T(X, Z)` (Thuillier, Proposition 1.11; Ben-Bassat–Temkin, Proposition 4.5.1). -/
theorem exists_homeomorph_puncturedTube_of_isProper {X' : Scheme.{u}} [IsLocallyNoetherian X]
    (f : X' ⟶ X) [IsProper f] (Z : Set X) (hZ : IsClosed Z)
    (hf : IsIso (f ∣_ (⟨Zᶜ, hZ.isOpen_compl⟩ : X.Opens))) :
    ∃ e : puncturedTube (f ⁻¹' Z) ≃ₜ puncturedTube Z,
      ∀ x, (e x : CentredSeminorm X) = CentredSeminorm.map f x.1 := by
  sorry

end Links

/-! ## Layer 3: Divisorial points, functions of ideals and integral closure -/

section IntegralClosure

variable {R : Type*} [CommRing R]

/-- An element `x` is integral over the ideal `I` when it is a root of a monic polynomial whose
coefficient of `X ^ i` lies in `I ^ (deg − i)` (Huneke–Swanson, Definition 1.1.1); the body repeats
IntegralClosureOfIdealsAndReductions' (§1.1), as IntegralClosureOfIdealsAndReductionsPartII's
does. -/
def IsIntegralOverIdeal (I : Ideal R) (x : R) : Prop :=
  ∃ p : R[X], p.Monic ∧ (∀ i, p.coeff i ∈ I ^ (p.natDegree - i)) ∧ p.eval x = 0

/-- The integral closure `Ī` of an ideal, spanned by the elements integral over it; the body
repeats IntegralClosureOfIdealsAndReductions' (§1.1), as
IntegralClosureOfIdealsAndReductionsPartII's does. -/
def idealIntegralClosure (I : Ideal R) : Ideal R :=
  Ideal.span {x | IsIntegralOverIdeal I x}

end IntegralClosure

section Criterion

open CentredSeminorm

variable {X : Scheme.{u}}

/-- **The integral-closure criterion on the punctured tube** (README 3.3): let `X` be locally
Noetherian, `Z ⊆ X` closed and nowhere dense, and `I`, `J` ideal sheaves with `V(I) ⊆ Z`. Then
`J(U)` lies in the integral closure of `I(U)` for every affine open `U` exactly when
`v_x(J) ≥ v_x(I)` at every point `x` of `T(X, Z)` (Huneke–Swanson, Theorem 6.8.3, on the punctured
tube). -/
theorem le_idealIntegralClosure_iff_forall_mem_puncturedTube [IsLocallyNoetherian X]
    (Z : Set X) (hZ : IsClosed Z) (hZ' : interior Z = ∅) (I J : X.IdealSheafData)
    (hI : (I.support : Set X) ⊆ Z) :
    (∀ U : X.affineOpens, J.ideal U ≤ idealIntegralClosure (I.ideal U)) ↔
      ∀ x ∈ puncturedTube Z, absIdeal J x ≤ absIdeal I x := by
  sorry

end Criterion

/-! ## Layer 4: Piecewise linear functions and model functions -/

section Density

open CentredSeminorm

variable {X : Scheme.{u}}

/-- **Density of functions of ideals on a slice** (README 4.1): for `X` Noetherian and an ideal
sheaf `𝔞`, the functions `log|𝔟|`, `𝔟` an ideal sheaf with `V(𝔟) ⊆ V(𝔞)`, are continuous on the
slice `S_𝔞`, and their rational linear combinations approximate every continuous function on it
uniformly (Boucksom–Favre–Jonsson 2008, Proposition 1.15, at a smooth point). -/
theorem exists_approx_log_absIdeal [IsNoetherian X] (𝔞 : X.IdealSheafData) :
    (∀ 𝔟 : X.IdealSheafData, 𝔟.support ≤ 𝔞.support →
        Continuous fun x : slice 𝔞 => Real.log (absIdeal 𝔟 x.1)) ∧
      ∀ (g : C(slice 𝔞, ℝ)) (ε : ℝ), 0 < ε →
        ∃ (n : ℕ) (q : Fin n → ℚ) (𝔟 : Fin n → X.IdealSheafData),
          (∀ i, (𝔟 i).support ≤ 𝔞.support) ∧
            ∀ x : slice 𝔞, |g x - ∑ i, (q i : ℝ) * Real.log (absIdeal (𝔟 i) x.1)| < ε := by
  sorry

/-- A flag ideal (README 4.2; Boucksom–Jonsson, §2.1): a decreasing family `(𝔞_λ)_{λ ∈ ℤ}` of ideal
sheaves, equal to `𝒪_X` for `λ ≪ 0` and to `0` for `λ ≫ 0`. -/
structure FlagIdeal (X : Scheme.{u}) where
  /-- The ideal of weight `λ`. -/
  ideal : ℤ → X.IdealSheafData
  antitone : Antitone ideal
  eventually_top : ∃ m : ℤ, ∀ l ≤ m, ideal l = ⊤
  eventually_bot : ∃ m : ℤ, ∀ l, m ≤ l → ideal l = ⊥

/-- The function `φ_𝔞 = max_λ (log|𝔞_λ| + λ)` of a flag ideal on `X^ℶ` (README 4.2;
Boucksom–Jonsson, (2.3)), written as the logarithm of `max_λ |𝔞_λ| e^λ`, a positive real number. -/
def FlagIdeal.eval (𝔞 : FlagIdeal X) (x : CentredSeminorm X) : ℝ :=
  Real.log (⨆ l : ℤ, absIdeal (𝔞.ideal l) x * Real.exp l)

/-- **Density of piecewise linear functions** (README 4.2): for every Noetherian scheme `X`, the
functions `φ_𝔞` of flag ideals are continuous on `X^ℶ`, and their rational linear combinations
approximate every continuous function on `X^ℶ` uniformly (Boucksom–Jonsson, Theorem 2.2, for `X`
projective over an algebraically closed trivially valued field). -/
theorem FlagIdeal.exists_approx_eval [IsNoetherian X] :
    (∀ 𝔞 : FlagIdeal X, Continuous 𝔞.eval) ∧
      ∀ (g : C(CentredSeminorm X, ℝ)) (ε : ℝ), 0 < ε →
        ∃ (n : ℕ) (q : Fin n → ℚ) (𝔞 : Fin n → FlagIdeal X),
          ∀ x, |g x - ∑ i, (q i : ℝ) * (𝔞 i).eval x| < ε := by
  sorry

end Density

end TauCetiRoadmap.NormalizedLinksAndModelFunctions
