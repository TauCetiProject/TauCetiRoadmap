module

public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
public import Mathlib.AlgebraicGeometry.Morphisms.Immersion
public import Mathlib.AlgebraicGeometry.Morphisms.Smooth
public import Mathlib.AlgebraicGeometry.Sites.AffineEtale
public import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.HasExt
public import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import TauCeti.AlgebraicGeometry.Chow.SurfaceIntersection.Basic
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.GlobalSections
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.LocalTriviality
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Polynomial.Basic
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Polynomial.Quotient
public import TauCeti.AlgebraicGeometry.LineBundle.Functoriality
public import TauCeti.AlgebraicGeometry.LineBundle.BaseIdeal.Basic
public import TauCeti.AlgebraicGeometry.Modules.Pullback.Sections
public import TauCeti.AlgebraicGeometry.Morphisms.Projective.Basic
public import TauCeti.AlgebraicGeometry.Sites.Etale.MultiplicativeGroup
public import TauCeti.RingTheory.GradedAlgebra.Homogeneous.Quotient

/-!
# Twisted bundles and Hermitian pencils, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states the roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti,
each with `sorry`, together with the few definitions they need.

Stated below:

* the adjustment of the self-intersection of a very ample line bundle by point blow-ups
  (README 2.1(b)), `exists_birational_veryAmple_selfIntersection_eq`;
* the positioning of a smooth projective surface as a sheet of every large degree (README 2.2(d)),
  `exists_planeSheet_birational`; its form in degree `p ^ e + 1` follows from it at once and is
  not stated separately;
* the factorisation, after a power of Frobenius, of every point of the chart `y + w ≠ 0` of the
  endpoint surface of degree `p ^ e + 1` through the affine plane (README 4.1(f), the hypersurface
  form of 4.1(d)), `exists_frobenius_factorization`;
* the vanishing of the `n`-torsion of `H²(X, 𝔾_m)` on the endpoint surface of degree `p ^ e + 1`
  for `n` invertible in `k` (README 4.2(d), the hypersurface form of the `𝔾_m`-clause of 4.2(b)),
  `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero`, with `H²(X, 𝔾_m)` the cohomology
  `CategoryTheory.Sheaf.H` of Tau Ceti's `AlgebraicGeometry.Scheme.GmEtale` on the small étale site.

Headline theorems that are not statable at the pins, and the carrier each lacks:

* The existence of spectral covers (README 1.1(d)(i)), the projected sheet (README 2.3), the
  families of sheets and their panels (README 3.1(e)), the pencil joining two spectral sheets
  (README 3.2(d)) and the endpoint model as a spectral sheet (README 4.1(c)). Each is about the
  spectral cover of a book: a monic polynomial whose coefficient of `T ^ i` is a section of the
  `(d - i)`-th tensor power of an invertible sheaf, evaluated at sections of its pullbacks, with
  the universal property of README 1.1(c) quantified over all schemes `T` and all pairs `(q, v)`.
  The pins have the ingredients (the graded ring of sections of a graded algebra,
  `CategoryTheory.CommMon.gCommRingSections`; its pullback,
  `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.pullbackGradedSections`; total spaces
  of vector bundles with their functor of points, `TauCeti.AlgebraicGeometry.totalSpaceHomIso`),
  but neither books, nor
  their evaluation at a section of a pulled-back bundle, nor spectral covers. Assembling these
  carriers here would be a long ad hoc encoding, so the acceptance test leaves them out.
* The Chern-class clauses of the endpoint surface and of the criterion behind them (README
  4.2(a)–(c): every class of `H²(X, μ_n)` is the Chern class of a line bundle, and the `ℓ`-adic
  spanning). They need the Kummer Chern class `c₁ : Pic(X) → H²(X_ét, μ_n)` and root data
  `ℤ/n ≅ μ_n`. Tau Ceti has the sheaves `AlgebraicGeometry.Scheme.GmEtale` and
  `AlgebraicGeometry.Scheme.muEtale` on the small étale site, with `μ_n` the kernel of the `n`-th
  power map there, and the short exact Kummer sequence only on the big étale site
  (`AlgebraicGeometry.Scheme.kummerSequence_shortExact`). It does not compare
  `TauCeti.AlgebraicGeometry.LineBundleClass` with the abelian group `H¹(X_ét, 𝔾_m)` of
  `CategoryTheory.Sheaf.H` on which a Kummer boundary map would be defined. The clause
  `H²(X, 𝔾_m)[n] = 0` needs no Chern class and is stated above.
* The lattice and the endpoint specification (README 4.3(b)–(e)). Besides the Chern class above,
  they need the spectral sheet of README 4.1(c). The digit lemma (README 4.3(a)) that the lattice
  rests on is algebra on three arbitrary abelian groups and names no object of the roadmap, so it
  is not stated here either.
-/

@[expose] public section

universe u

open CategoryTheory AlgebraicGeometry MvPolynomial TauCeti.AlgebraicGeometry

namespace TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartII

attribute [local instance] MvPolynomial.gradedAlgebra

/-! ## Conventions: projective spaces over a field -/

/-- The line bundle `𝒪(1)` on the projective space `ℙ^σ_k = Proj k[X_i : i ∈ σ]`, as an invertible
sheaf: the twisting sheaf of degree one, invertible because the coordinates `X_i` lie in degree one
and their basic opens cover `Proj`. -/
noncomputable def projO1 (k : Type u) [Field k] (σ : Type u) :
    InvertibleSheaf (Proj (homogeneousSubmodule σ k)) :=
  ⟨Proj.twistingSheaf (homogeneousSubmodule σ k) ((1 : ℕ) : ℤ),
    Proj.isInvertible_twistingSheaf_of_iSup_eq_top X (fun i ↦ X_mem_homogeneousSubmodule i)
      (Proj.iSup_basicOpen_X_eq_top k σ) _⟩

/-- The coordinate `X_i` of `ℙ^σ_k` as a global section of `𝒪(1)`. -/
noncomputable def projCoord (k : Type u) [Field k] {σ : Type u} (i : σ) :
    Γ((projO1 k σ).obj, ⊤) :=
  Proj.toTwistingSheaf (homogeneousSubmodule σ k) (rfl : ((1 : ℕ) : ℤ) = ((1 : ℕ) : ℤ)) ⊤
    ⟨X i, X_mem_homogeneousSubmodule i⟩

/-- The pullback `p^*s` of a global section `s` of an invertible sheaf `L` along `p : X ⟶ S`, a
global section of `p^*L`. -/
noncomputable def pullSection {X S : Scheme.{u}} (p : X ⟶ S) (L : InvertibleSheaf S)
    (s : Γ(L.obj, ⊤)) : Γ(((InvertibleSheaf.pullback p).obj L).obj, ⊤) :=
  Scheme.Hom.pullbackSections p L.obj ⊤ s

/-! ## Layer 1: covers of the plane -/

/-- **README 1.1(a).** `p : X ⟶ S` is a *cover of degree `d`*: finite and flat, with rank `d` (the
dimension of the fibre algebra over the residue field) at every point of `S`. -/
def IsCoverOfDegree {X S : Scheme.{u}} (p : X ⟶ S) (d : ℕ) : Prop :=
  IsFinite p ∧ Flat p ∧ ∀ s : S, p.finrank s = d

/-- **README Convention (ii).** The projective plane `ℙ²_k = Proj k[x, y, w]` over a field `k`. Its
three coordinates are indexed by `ULift (Fin 3)` (`0 ↦ x`, `1 ↦ y`, `2 ↦ w`), in the universe of
`k`, so that `projO1` applies. -/
noncomputable abbrev planeScheme (k : Type u) [Field k] : Scheme.{u} :=
  Proj (homogeneousSubmodule (ULift.{u} (Fin 3)) k)

/-- **README Convention (ii).** The coordinates of `ℙ²_k` as sections of `H = 𝒪(1)`:
`planeCoord k 0 = x`, `planeCoord k 1 = y` and `planeCoord k 2 = w`. -/
noncomputable def planeCoord (k : Type u) [Field k] (i : Fin 3) :
    Γ((projO1 k (ULift.{u} (Fin 3))).obj, ⊤) :=
  projCoord k (σ := ULift.{u} (Fin 3)) ⟨i⟩

/-- **README 1.2.** The ideal sheaf of the curve `D_X = {p^*x = 0}` of a morphism
`p : X ⟶ ℙ²_k`: the zero scheme of the pullback of the coordinate `x`. -/
noncomputable def lineIdeal {k : Type u} [Field k] {X : Scheme.{u}} (p : X ⟶ planeScheme k) :
    X.IdealSheafData :=
  ((InvertibleSheaf.pullback p).obj (projO1 k _)).zeroIdealSheaf (pullSection p _ (planeCoord k 0))

/-- **README 1.2.** A *sheet of degree `d` over `k`*: an integral scheme `X` with a cover
`p : X ⟶ ℙ²_k` of degree `d ≥ 2` whose curve `D_X = {p^*x = 0}` is integral, a section `u` of
`p^*𝒪(1)`, for each side `b` (`0` for `Y`, with axis `y`; `1` for `W`, with axis `w`) injective
corner values `a_b : Fin d ↪ k`, and `k`-points `σ_(b,i)` of `X` over the corner `c_b` (the
`k`-point of `ℙ²_k` where `x` and the axis of `b` vanish) at which `u` has value `a_(b,i)`, read
through `z = y + w`: `σ_(b,i)^* u = a_(b,i) · σ_(b,i)^* p^* z`. -/
structure PlaneSheet (k : Type u) [Field k] (d : ℕ) where
  /-- The surface of the sheet. -/
  X : Scheme.{u}
  /-- The cover of the plane. -/
  p : X ⟶ planeScheme k
  isIntegral : IsIntegral X
  isCover : IsCoverOfDegree p d
  two_le : 2 ≤ d
  isIntegral_curve : IsIntegral (lineIdeal p).subscheme
  /-- The section `u` of `p^*𝒪(1)`. -/
  u : Γ(((InvertibleSheaf.pullback p).obj (projO1 k _)).obj, ⊤)
  /-- The corner values of the two sides. -/
  cornerValue : Fin 2 → Fin d ↪ k
  /-- The corner points. -/
  cornerPoint : Fin 2 → Fin d → (Spec (.of k) ⟶ X)
  cornerPoint_section : ∀ b i, cornerPoint b i ≫ p ≫ Proj.toSpecCoeff _ = 𝟙 _
  cornerPoint_x : ∀ b i, pullSection (cornerPoint b i ≫ p) (projO1 k _) (planeCoord k 0) = 0
  cornerPoint_axis : ∀ b i,
    pullSection (cornerPoint b i ≫ p) (projO1 k _) (planeCoord k b.succ) = 0
  cornerPoint_value : ∀ b i, Scheme.Hom.pullbackSections (cornerPoint b i) _ ⊤ u =
    (Scheme.ΓSpecIso (.of k)).inv.hom (cornerValue b i) •
      Scheme.Hom.pullbackSections (cornerPoint b i) _ ⊤
        (pullSection p (projO1 k _) (planeCoord k 1 + planeCoord k 2))

/-- A sheet is a scheme over `k` through `π ∘ p`. -/
noncomputable instance PlaneSheet.instOver {k : Type u} [Field k] {d : ℕ} (U : PlaneSheet k d) :
    U.X.Over (Spec (.of k)) :=
  ⟨U.p ≫ Proj.toSpecCoeff _⟩

/-! ## Layer 2: positioning a surface -/

/-- **README 2.1.** A *surface over `k`*: an integral scheme, projective and smooth of relative
dimension 2 over `k`. -/
def IsSmoothProjectiveSurface (k : Type u) [Field k] (S : Scheme.{u}) [S.Over (Spec (.of k))] :
    Prop :=
  IsIntegral S ∧ IsProjective (S ↘ Spec (.of k)) ∧ SmoothOfRelativeDimension 2 (S ↘ Spec (.of k))

/-- **README 2.1.** `f : T ⟶ S` is *birational over `k`*: a morphism over `k` that is an
isomorphism over a nonempty open subset of `S`. -/
def IsBirationalOver (k : Type u) [Field k] {T S : Scheme.{u}} [T.Over (Spec (.of k))]
    [S.Over (Spec (.of k))] (f : T ⟶ S) : Prop :=
  f ≫ S ↘ Spec (.of k) = T ↘ Spec (.of k) ∧ ∃ V : S.Opens, (V : Set S).Nonempty ∧ IsIso (f ∣_ V)

/-- **README 2.1.** A line-bundle class `a` on a `k`-scheme `X` is *very ample over `k`*: for some
finite set `σ` there is an immersion `i : X ⟶ ℙ^σ_k` over `k` with `i^*𝒪(1) = a`. -/
def IsVeryAmpleOver (k : Type u) [Field k] {X : Scheme.{u}} [X.Over (Spec (.of k))]
    (a : LineBundleClass X) : Prop :=
  ∃ (σ : Type u) (_ : Finite σ) (i : X ⟶ Proj (homogeneousSubmodule σ k)),
    IsImmersion i ∧ i ≫ Proj.toSpecCoeff _ = X ↘ Spec (.of k) ∧
      LineBundleClass.pullback i (LineBundleClass.mk (projO1 k σ)) = a

/-- **README 2.1(b).** Let `k` be algebraically closed, `S` a surface over `k` and `H` very ample on
`S` with `H · H > 0`, for the intersection pairing on surfaces. For every sufficiently large `d`
there are a surface `T`, a morphism `f : T ⟶ S` birational over `k` and a very ample `A` on `T`
with `A · A = d`. The route blows up at most four points and uses Lagrange's four-square theorem. -/
theorem exists_birational_veryAmple_selfIntersection_eq (k : Type u) [Field k] [IsAlgClosed k]
    (S : Scheme.{u}) [S.Over (Spec (.of k))] (hS : IsSmoothProjectiveSurface k S)
    (H : LineBundleClass S) (hH : IsVeryAmpleOver k H)
    (hHH : 0 < Chow.classIntersectionNumber k S H H) :
    ∃ d₀ : ℕ, ∀ d : ℕ, d₀ ≤ d → ∃ (T : Scheme.{u}) (_ : T.Over (Spec (.of k))) (f : T ⟶ S)
      (A : LineBundleClass T), IsSmoothProjectiveSurface k T ∧ IsBirationalOver k f ∧
        IsVeryAmpleOver k A ∧ Chow.classIntersectionNumber k T A A = d := by
  sorry

/-- **README 2.2(d), positioning.** Let `k` be algebraically closed and `S` a surface over `k`. For
every sufficiently large `d` there are a sheet `U` of degree `d` over `k` and a morphism
`f : X_U ⟶ S` birational over `k`, with `X_U` and the curve `D_U` smooth over `k`. -/
theorem exists_planeSheet_birational (k : Type u) [Field k] [IsAlgClosed k]
    (S : Scheme.{u}) [S.Over (Spec (.of k))] (hS : IsSmoothProjectiveSurface k S) :
    ∃ d₀ : ℕ, ∀ d : ℕ, d₀ ≤ d → ∃ (U : PlaneSheet k d) (f : U.X ⟶ S), IsBirationalOver k f ∧
      Smooth (U.X ↘ Spec (.of k)) ∧ Smooth ((lineIdeal U.p).subschemeι ≫ U.X ↘ Spec (.of k)) := by
  sorry

/-! ## Layer 4: the endpoint surface and its divisor classes -/

/-- **README 4.1(a).** The endpoint form `F_d = T^d − x^d + y^d − (−w)^d` in `k[x, y, w, T]`, the
variables numbered `0, 1, 2, 3` in that order. -/
noncomputable def endpointForm (k : Type u) [Field k] (d : ℕ) : MvPolynomial (Fin 4) k :=
  X 3 ^ d - X 0 ^ d + X 1 ^ d - (-X 2) ^ d

/-- **README 4.1(a).** The homogeneous ideal of `k[x, y, w, T]` generated by the endpoint form
`F_d`, which is homogeneous of degree `d`. -/
noncomputable def endpointIdeal (k : Type u) [Field k] (d : ℕ) :
    HomogeneousIdeal (homogeneousSubmodule (Fin 4) k) :=
  ⟨Ideal.span {endpointForm k d}, Ideal.homogeneous_span _ _ (by
    rintro _ rfl
    refine ⟨d, (mem_homogeneousSubmodule _ _).2 ?_⟩
    have hw : ((-X 2 : MvPolynomial (Fin 4) k) ^ d).IsHomogeneous d := by
      simpa using (isHomogeneous_X k (2 : Fin 4)).neg.pow d
    exact (((isHomogeneous_X_pow _ d).sub (isHomogeneous_X_pow _ d)).add
      (isHomogeneous_X_pow _ d)).sub hw)⟩

/-- **README 4.1(a), remark.** The hypersurface `{F_d = 0} ⊆ ℙ³_k`, the projective scheme of
`k[x, y, w, T] / (F_d)`. For `d ≥ 1` it is the endpoint surface: `F_d` takes the value `1` at
`(0 : 0 : 0 : 1)`, which therefore does not lie on it, and the projection from that point together
with the section `T` makes it an endpoint model. For `d = 0` the form `F_0 = 1 − 1 + 1 − 1` is zero
and this is all of `ℙ³_k`, which contains `(0 : 0 : 0 : 1)`. -/
noncomputable abbrev endpointSurface (k : Type u) [Field k] (d : ℕ) : Scheme.{u} :=
  Proj (endpointIdeal k d).quotientGrading

/-- **README 4.1(f), the hypersurface form of 4.1(d).** Let `k` be algebraically closed of
characteristic `p`, `q = p ^ e > 1`, `K` a field of characteristic `p` and `s : Spec K ⟶ X` a point
of the endpoint surface `X` of degree `q + 1` lying in the chart `y + w ≠ 0`. Then there are
`β : Spec k[t₁, t₂] ⟶ X` and a ring homomorphism `γ : k[t₁, t₂] →+* K` with `s ∘ F^e = β ∘ Spec γ`,
`F` the absolute Frobenius of `Spec K`. The route solves `v^q + v + D·U = 0`, an identity of the
form `F_(q+1)` after the substitution `x = U + c·a^q`, `w = −(W + c)` with `c^q + c = −1`. -/
theorem exists_frobenius_factorization (k : Type u) [Field k] [IsAlgClosed k] (p : ℕ)
    [Fact p.Prime] [CharP k p] (e : ℕ) (he : 0 < e) (K : Type u) [Field K] [CharP K p]
    (s : Spec (.of K) ⟶ endpointSurface k (p ^ e + 1))
    (hs : Set.range s.base ⊆
      (Proj.basicOpen (endpointIdeal k (p ^ e + 1)).quotientGrading
        (Ideal.Quotient.mk _ (X 1 + X 2)) : Set _)) :
    ∃ (β : Spec (.of (MvPolynomial (Fin 2) k)) ⟶ endpointSurface k (p ^ e + 1))
      (γ : MvPolynomial (Fin 2) k →+* K),
      Spec.map (CommRingCat.ofHom (iterateFrobenius K p e)) ≫ s =
        Spec.map (CommRingCat.ofHom γ) ≫ β := by
  sorry

/-- **README 4.2(d), `H²(X, 𝔾_m)[n] = 0` on the endpoint surface.** Let `k` be algebraically closed
of characteristic `p`, `q = p ^ e > 1` and `n` an integer with `n ≠ 0` in `k` (so `n ≥ 1`). On the
endpoint surface `X = {F_(q+1) = 0} ⊆ ℙ³_k`, every class of the étale cohomology group
`H²(X, 𝔾_m)` killed by `n` is zero. Here `H²(X, 𝔾_m)` is the sheaf cohomology of the multiplicative
group `U ↦ Γ(U, 𝒪_U)ˣ` on the small étale site of `X`. The route applies the criterion of README
4.2(a) at the generic point, which lies in the chart `y + w ≠ 0`: by
`exists_frobenius_factorization` it factors after `F^e` through the affine plane, whose
`H²(−, ℤ/n)` vanishes. -/
theorem endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero (k : Type u) [Field k]
    [IsAlgClosed k] (p : ℕ) [Fact p.Prime] [CharP k p] (e : ℕ) (he : 0 < e) (n : ℕ)
    (hn : (n : k) ≠ 0) (x : (Scheme.GmEtale (endpointSurface k (p ^ e + 1))).H 2)
    (hx : n • x = 0) : x = 0 := by
  sorry

end TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartII
