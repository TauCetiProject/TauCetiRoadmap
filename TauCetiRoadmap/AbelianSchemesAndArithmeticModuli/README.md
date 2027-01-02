# Roadmap: abelian schemes and arithmetic moduli (the Jacobian challenge, part II)

**Summary.** An abelian scheme over a scheme `S` is a family of abelian varieties parametrized by
`S`: a group object over `S` whose structure morphism is proper and smooth with geometrically
connected fibres. This roadmap, the second part of the Jacobian challenge, develops abelian schemes
over an arbitrary base, nonreduced bases included, and the arithmetic of abelian varieties over an
arbitrary field.

Commutativity is a theorem, not an axiom, and a polarization is extra data, not a chosen ample line
bundle. The degree of an isogeny is the rank of a finite locally free morphism, so it counts
inseparable degree. The Frobenius of an elliptic curve over `𝔽_p` has degree `p`, although it is
injective on geometric points.

The first theorems hold over every base. A morphism from an abelian scheme to a separated group
scheme over `S` that preserves the zero sections is a homomorphism, and the group law is
commutative. For `n ≠ 0`, multiplication by `n` on an abelian scheme of relative dimension `g` is
finite locally free of rank `|n|^{2g}`, hence an isogeny. The quotient by a finite locally free
closed subgroup `H` is again an abelian scheme. The quotient map is an isogeny with scheme-theoretic
kernel `H`, and every homomorphism killing `H` factors through it uniquely.

Let `A` and `B` be abelian varieties over a field `K`, and `ℓ` a prime different from the
characteristic. The Tate module `T_ℓ A`, the inverse limit of the `ℓ`-power torsion of `A` over a
separable closure of `K`, is free of rank `2 dim A` over the `ℓ`-adic integers. The group
`Hom(A, B)` is free abelian of rank at most `4 · dim A · dim B`. After tensoring with the `ℓ`-adic
integers it embeds into the linear maps from `T_ℓ A` to `T_ℓ B`, with torsion-free cokernel; Tate's
surjectivity theorem is not claimed. By Poincaré's complete reducibility theorem, every abelian
subvariety `C` of `A` has a complement `C′` such that addition `C × C′ → A` is an isogeny, over `K`
itself, imperfect fields included. The algebra `ℚ ⊗ End A` is finite-dimensional and semisimple.

Every endomorphism `α` of `A` has a characteristic polynomial: the unique monic polynomial `P` with
integer coefficients and degree `2 dim A` such that `P(r)` is the degree of `α − r` for every
integer `r`, a non-isogeny having degree zero. For each such prime `ℓ`, `P` is also the
characteristic polynomial of `α` acting on `T_ℓ A`, so the latter has integer coefficients
independent of `ℓ`. For the Frobenius `π` of an elliptic curve `E` over `𝔽_q` it is `X² − aX + q`
with `a = q + 1 − #E(𝔽_q)`.

The roadmap also builds the degree-one realizations, among them first de Rham cohomology and the
Barsotti–Tate group `A[p^∞]` of `p`-power torsion. It proves the deformation theorems of
Grothendieck–Messing and Serre–Tate. By the latter, if `p` is nilpotent in a ring `R` and `I ⊆ R` is
a nilpotent ideal, abelian schemes over `R` are equivalent to abelian schemes `A₀` over `R/I`
together with a lift of `A₀[p^∞]` to a Barsotti–Tate group over `R`. Over `ℂ`, an abelian variety of
dimension `g` is analytically the quotient of its tangent space by a lattice of rank `2g`. A complex
torus is algebraizable exactly when it admits a positive Riemann form, an integral alternating form
on the lattice whose real extension is invariant under multiplication by `i`.

A semi-abelian scheme is a smooth commutative group scheme whose geometric fibres are extensions of
abelian varieties by tori, and a 1-motive is a homomorphism from a lattice to an extension of an
abelian scheme by a torus. By Deligne's theorem, complex 1-motives are equivalent to the
torsion-free mixed Hodge structures of types `(0, 0)`, `(0, −1)`, `(−1, 0)` and `(−1, −1)` whose
weight `−1` part is polarizable. A positive polarized complex 1-motive `[u : Y → G]` has a discrete
image `u(Y)`, and `G(ℂ)/u(Y)` is the analytification of an abelian variety.

Over a field, abelian schemes are equivalent to the abelian varieties in the Tau Ceti library.
JacobianChallenge, the first part, supplies over a field the Jacobian of a pointed curve, the dual
abelian variety and polarizations, and the statements here extend them. Abelian schemes of relative
dimension one are equivalent to the elliptic curves of ModularCurves; both comparisons are proved
here. PELModuli and ShimuraVarieties build the moduli of polarized abelian varieties, using the
polarizations, level structures and Hodge line bundle constructed here, and ShimuraCompactifications
uses the semi-abelian schemes and 1-motives at their boundary.

The first layer fixes the definition. The second proves the theorems valid over every base, and the
third builds duality and polarizations. The fourth treats isogenies and torsion, and the fifth
realizations and deformations. The sixth is the complex theory and the seventh the arithmetic of Hom
over a field. The eighth treats semi-abelian schemes and 1-motives, with the Hodge theory of complex
1-motives.

## How to read the build

A0 fixes the relative carrier, its formal analogue over adic thickening systems, and its two
boundaries: Tau Ceti's field abelian varieties and the elliptic curves of ModularCurves, and records
exactly how the algebraic-space Picard machinery applies to abelian schemes. A1 proves the
structural theorems that hold over every base: products and dimension, rigidity, invariant
differentials, seesaw, cube, the elliptic equivalence, isotriviality and torsion restrictions. A2
constructs the dual abelian scheme through Raynaud's theorem, the Mumford map, polarizations and the
canonical graph bundle, and proves the cohomological and positivity statements about ample line
bundles. A3 builds isogenies and finite-flat quotients and, with them, the torsion structure:
multiplication maps, divisibility, Cartier-dual kernels, Weil pairings, theta groups, level
structures and the Rosati involution. A4 constructs the degree-one realizations (étale, de Rham,
Barsotti–Tate and divided-power) and proves the deformation theorems. A5 treats complex abelian
varieties and their analytic families. A6 develops the arithmetic of Hom over a field and exports
the coefficient, twisting, restriction and Hodge-line constructions. A7 uses A0, A2 and A5:
semi-abelian schemes over any base, the classification of extensions of abelian schemes by
isotrivial tori, then 1-motives and, over `ℂ`,
their Hodge realization, Deligne's equivalence, duality and polarizations, families, symmetric data
and analytic quotients; no other layer uses it. Each layer ends with its examples and its
dependencies. Within A6 the subsections are in dependency order, except that the CM
isotypic decomposition (A6.37) uses complex multiplication (A6.42): faithfulness and
complete reducibility come before finiteness of Hom, which comes before the characteristic
polynomial, which comes before positivity. Within A4, the full tower (A4.5) precedes the
truncated-group interface (A4.5a). Crystalline Dieudonné and Grothendieck–Messing theory
(A4.CR.7.2), Serre–Tate (A4.9) and polarized effectivity (A4.8) precede the compatible polarized
tower lifting and abelian-surface application (A4.12). Generic truncated-group stack and truncation
smoothness are downstream targets of FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.23.

## Conventions

- **Abelian schemes.** An abelian scheme over a scheme `S` is a group object `A` in `Over S` whose
  structure morphism is proper and smooth with geometrically connected fibres. A polarization is
  extra data, never a chosen ample line bundle. Commutativity is a theorem. The relative dimension
  is the locally constant function `s ↦ dim A_s`; a statement "of relative dimension `g`" means this
  function is constantly `g`, and on a disconnected base one works componentwise. The
  dimension-zero abelian scheme is the identity group `S → S`; its multiplication maps are
  isomorphisms of rank one, also in characteristic `p`.
- **Fields.** Over a field `K` the carrier is Tau Ceti's `AbelianVariety K`. Its Hom groups `A ⟶ B`
  are written multiplicatively (the group law of the target); `End A = Additive (A ⟶ A)` is a ring;
  rationalization uses the additive groups, `Hom⁰(A, B) = ℚ ⊗_ℤ Hom(A, B)` and
  `End⁰(A) = ℚ ⊗_ℤ End A`. The dimension `A.dim` has type `WithBot ℕ∞`; a statement for dimension
  `g` carries the hypothesis `A.dim = g`.
- **Picard objects.** The relative Picard functor is the fppf sheafification of line-bundle classes
  (AlgebraicModuliForArithmeticGeometry §7.6.1); a section `e` rigidifies it, and the base-line ambiguity is removed only
  through the rigidification. The Poincaré bundle `P` on `A ×_S A^∨` carries trivializations along
  both zero sections which agree at `(0, 0)`.
- **The Mumford map.** `φ_L(a) = t_a^*L ⊗ L^{-1}`, corrected by the base lines of A2.3 over a general
  base. On an elliptic curve with `L = O(0)` this sends `a` to `O([−a] − [0])`; under the
  identification of the dual by `a ↦ O([−a] − [0])` (positive self-duality) `φ_{O(d·0)} = [d]`.
  The graph bundle `(id, λ)^*P` has Mumford map `2λ`, not `λ`.
  Write `λ_E^can = φ_{O(0)}` for this positive principal polarization. ModularCurves §2.4's
  Picard identification `j_E(a)=O([a]−[0])` is its negative: `λ_E^can=j_E∘[−1]`.
  This identity fixes the Picard maps. Normalize the single intrinsic duality pairing of A3.5
  so that `e_n^A(P,λ_E^can(Q))=e_n^E(P,Q)` exactly, where `e_n^E` is ModularCurves §2.5's
  scheme pairing, compared with the existing `TauCeti.Isogeny.weilPairing` over separably closed fields with n invertible.
  This is the standing normalization for all dimensions, Tate realizations and PEL levels;
  the elliptic specialization uses the same arguments and positive polarization.
- **Degrees and torsion.** The degree of an isogeny is the rank of the finite locally free
  morphism (Mathlib `Scheme.Hom.finrank`), which counts inseparable degree; a non-isogeny between
  varieties of equal dimension has degree `0`. `A[n]` is the scheme-theoretic kernel of `[n]`; a
  finite flat group of order `p²` is never replaced by its geometric points. A polarization of
  degree `d` is one whose kernel has rank `d²`, so that `deg λ = d²` as an isogeny: on an elliptic
  curve `φ_{O(2·0)}` is a polarization of degree `2` with `deg φ_{O(2·0)} = 4`.
- **Realizations.** For `ℓ` invertible on the base, `T_ℓ A` is free of rank `2g` and its pairing with
  `T_ℓ A^∨` lands in `ℤ_ℓ(1) = lim μ_{ℓ^r}`. Cohomological `H¹` is the dual of `T_ℓ` and carries the
  inverse cyclotomic multiplier. In ordinary characteristic-`p` deformation theory the étale part of
  `A[p^∞]` has height `g`; it is not the rank-`2g` prime-to-characteristic Tate module. `H¹_dR` is
  contravariant; `Lie E(A)` is its dual (A4.2).
- **Complex conventions.** For a complex structure `J` on a real vector space the Hermitian form is
  linear in its first argument, `H(v, w) = E(Jv, w) + i E(v, w)`, and positivity is `E(Jv, v) > 0`.
  Integral Riemann forms may have any elementary divisors; principal means unimodular. Homology
  `H₁` has weight `−1` and types `(−1, 0)`, `(0, −1)`; with `H^{−1,0}` the `+i`-eigenspace of `J`,
  the Weil operator is `C = −J` and Tau Ceti's polarizing form is `Q = −E`. `H¹` is the weight-one
  dual. The Siegel space `H_g` consists of symmetric `Ω` with positive definite imaginary part; the
  lattice is `ℤ^g + Ωℤ^g` in the column convention, and `Sp_{2g}(ℤ)` acts by
  `Ω ↦ (AΩ + B)(CΩ + D)^{-1}`.
- **Lean.** Declarations live in `TauCetiRoadmap.AbelianSchemesAndArithmeticModuli`; names below are
  relative to it. `Suggested.lean` states headline
  theorems on the pinned Mathlib and Tau Ceti carriers, with the definitions needed to express them.
  Its module docstring identifies the geometric objects needed to state the other headline results.
  A backticked name of this roadmap is a declaration of `Suggested.lean`; other backticked names
  are pinned Mathlib or Tau Ceti declarations or labels of supplier roadmaps. Targets without a
  Lean statement carry a plain-text label for citation, with their mathematical statement,
  locators and Checks in the README. Checks carry no names.

## Layer A0: The carrier and its boundaries

This layer fixes the relative carrier and connects it with the two carriers that already exist:
abelian varieties over a field in Tau Ceti, and elliptic curves over a base in ModularCurves. It
also records how the Picard sheaves of AlgebraicModuliForArithmeticGeometry Layer 7 and their algebraicity and component
theorems in ComplexComparisonPartII C3.2d.2, C3.2f.1–C3.2f.2 apply to an abelian scheme,
so that later layers use one Picard object with known hypotheses.

### A0.1 Abelian schemes

Define `AbelianScheme S` for a scheme `S` as a structure bundling an object `toOver : Over S`, a
group-object structure `GrpObj toOver`, and the three properties `IsProper toOver.hom`,
`Smooth toOver.hom` and `GeometricallyConnected toOver.hom`. The underlying scheme is
`toScheme = toOver.left` and the zero section is `zeroSection = η[toOver].left : S ⟶ toScheme`. No
commutativity axiom, no dimension and no ample line bundle is part of the structure
(Kass, *Notes on abelian schemes*, §1, the definition on p. 1 and Theorem 1, p. 2; Olsson, *Compactifications of
moduli of abelian varieties: an introduction*, §2.1.4, p. 298; Faltings–Chai I.1.1–1.2, pp. 1–2).

Prove that the zero section is a section of the structure morphism. The API includes
AbelianScheme.baseChange: for `f : T ⟶ S`, take the pullback `Over.pullback f` of `toOver`
with the transported group structure `Functor.grpObjObj`. Properness, smoothness and geometric
connectedness are stable under base change, and its `Over` object is exactly
`(Over.pullback f).obj A.toOver`. The field adapters are AbelianScheme.ofAbelianVariety (a Tau Ceti
`AbelianVariety K` is an abelian scheme over `Spec K`, using its derived `smooth` and
`geometricallyConnected` instances); AbelianScheme.toAbelianVariety (over `Spec K`, an abelian
scheme is geometrically integral, AbelianScheme.geometricallyIntegral, since a smooth group scheme
with geometrically connected fibres over a field is geometrically irreducible and geometrically
reduced, hence an `AbelianVariety K`) with the
two adapters inverse on underlying group objects; AbelianScheme.identity (the identity
`S ⟶ S` with its trivial group law is an abelian scheme; its fibres are geometrically connected);
AbelianScheme.relativeDimension (the function `s ↦ dim A_s`, locally constant by A1.1, and
pulled back by composition under base change); AbelianScheme.fieldEquivalence (over `Spec K`
the adapters give an equivalence between abelian schemes with zero-preserving morphisms and Tau
Ceti abelian varieties with their homomorphisms, compatible with extension of fields). Morphisms of
abelian schemes are morphisms of `Over S` satisfying `IsMonHom`; by A1.2 a zero-preserving morphism
is automatically one. *Needs:* Mathlib `GrpObj`, `IsProper`, `Smooth`, `GeometricallyConnected`,
`GeometricallyIntegral`, `Over.pullback`, `Functor.grpObjObj`; Tau Ceti `AbelianVariety`.

*In Tau Ceti:* `TauCeti.AlgebraicGeometry.AbelianScheme`,
`TauCeti.AlgebraicGeometry.AbelianScheme.toScheme`,
`TauCeti.AlgebraicGeometry.AbelianScheme.zeroSection`,
`TauCeti.AlgebraicGeometry.AbelianScheme.zeroSection_comp_toOver_hom`,
`TauCeti.AlgebraicGeometry.AbelianScheme.baseChange`,
`TauCeti.AlgebraicGeometry.AbelianScheme.baseChange_toOver`,
`TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety`,
`TauCeti.AlgebraicGeometry.AbelianScheme.toAbelianVariety`,
`TauCeti.AlgebraicGeometry.AbelianScheme.toAbelianVariety_ofAbelianVariety`,
`TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety_toAbelianVariety`,
`TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral`,
`TauCeti.AlgebraicGeometry.AbelianScheme.identity`,
`TauCeti.AlgebraicGeometry.AbelianScheme.relativeDimension`,
`TauCeti.AlgebraicGeometry.AbelianScheme.isLocallyConstant_relativeDimension`,
`TauCeti.AlgebraicGeometry.AbelianScheme.relativeDimension_baseChange`,
`TauCeti.AlgebraicGeometry.AbelianScheme.fieldEquivalence`,
`TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety_baseChange`,
`TauCeti.AlgebraicGeometry.AbelianScheme.toAbelianVariety_baseChange`,
`TauCeti.AlgebraicGeometry.AbelianScheme.homEquivIsMonHom`.

Use the following points API for every `G : Over S` with `GrpObj G`, over an arbitrary scheme
`S`. Its `T`-points are exactly `T ⟶ G` in `Over S`, with Mathlib's `Hom.group`: the unit is
`toUnit T ≫ η[G]`, multiplication is `lift x y ≫ μ[G]`, and inversion is `x ≫ ι[G]`.
The group-valued presheaf is `yonedaGrpObj G`; restriction along `h : T′ ⟶ T` is
`x ↦ h ≫ x`, preserving the unit, multiplication and inversion. Given
`F : (Over S)ᵒᵖ ⥤ GrpCat` and a representation of its underlying set-valued presheaf by
`G`, use `GrpObj.ofRepresentableBy` and `yonedaGrpObjIsoOfRepresentableBy` to recover the
unique group-object structure inducing those operations under that representation.
The round trip recovers the original structure, and `yonedaGrpFullyFaithful` identifies
natural transformations of group-valued presheaves with group-scheme homomorphisms.
These are Mathlib's constructions, with no additional points-law carrier.

Prove groupPointsHom_iff: for `G, H : Over S` with group structures and `f : G ⟶ H`,
`IsMonHom f` holds exactly when postcomposition by `f` preserves the unit and multiplication
on `T`-points for every `T : Over S`. Inversion then follows from the group laws.
Use `CategoryTheory.isCommMonObj_iff_isMulCommutative` to test commutativity on all `T`-point groups.
Prove groupPointsBaseChange: for `b : S′ ⟶ S` and `T : Over S′`, the pullback group
structure gives a group isomorphism
`(T ⟶ (Over.pullback b).obj G) ≃* ((Over.map b).obj T ⟶ G)`.
Its forward map composes the underlying scheme morphism with the projection to `G.left`;
its inverse is the pullback lift with second component `T.hom`. Retain naturality in `T`
and in group-scheme homomorphisms, and compatibility with identity and iterated base change.
Apply this API to `A.toOver` for abelian schemes. The points interface follows the needs of
the Imperial College London FLT project, using the existing categorical carriers
(Mathlib `CategoryTheory/Monoidal/Cartesian/Grp.lean`, `Hom.group`,
`GrpObj.ofRepresentableBy`, `yonedaGrpFullyFaithful`;
`CategoryTheory/Monoidal/Cartesian/Mon.lean`, `CategoryTheory.isCommMonObj_iff_isMulCommutative`;
`CategoryTheory/Comma/Over/Pullback.lean`, `Over.mapPullbackAdj`).
*Needs:* Mathlib's cartesian monoidal structure on `Over S`, group-valued Yoneda constructions
and pullback adjunction.

**Checks.**

- The identity `Spec K → Spec K` is the dimension-zero abelian scheme;
  its multiplication by any integer, `p` included, is an isomorphism. A definition requiring
  positive dimension fails.
- For an elliptic curve `E/K`, ofAbelianVariety followed by
  toAbelianVariety returns `E` with its group law.
- `𝔾_m` over a field is a smooth geometrically connected group scheme
  but is not an abelian scheme; a definition without properness accepts it.
- The constant group `(ℤ/2)_S` is proper and smooth but not an abelian
  scheme, because its fibres are not connected.
- `μ_p` over `𝔽_p` is proper and geometrically connected but not smooth,
  so it is excluded; a definition asking only for flatness accepts it.
- For `S = ℙ¹_k` and a constant elliptic scheme `E × S`, restriction to the two standard
  affine opens and their intersection preserves the point groups. The base-change comparison
  uses the same `Over S` carrier although `S` is nonaffine.
- For `G = μ_p` over `𝔽_p`, every geometric point is the unit, but
  `1 + ε` is a nonidentity point over `T = Spec 𝔽_p[ε]/(ε²)`. The points API includes this
  nonsmooth group scheme; testing only geometric points would identify its identity and zero
  endomorphisms incorrectly.
- For the constant group scheme attached to the permutation group on three letters,
  the point group over the base is noncommutative, and the commutativity criterion rejects it.
  The points API does not assume the automatic commutativity special to abelian schemes.
- Over the identity group scheme `S ⟶ S`, every point group is trivial, and
  groupPointsBaseChange is the unique isomorphism of trivial groups for every base change.

### A0.2 Field and elliptic boundaries

Prove fieldAndEllipticBoundary. Over `Spec K`, toAbelianVariety and ofAbelianVariety are
inverse equivalences of the field carriers, preserving zero, addition, products and base change
along field extensions. The proof recovers geometric integrality from smooth geometrically
connected fibres and uses Tau Ceti's smoothness theorem in the converse direction; group laws
and their homomorphisms are transported through the adapters (Faltings–Chai I.1.1–1.2, pp. 1–2).
The relative dimension-one equivalence is A1.6; duals and normalized Poincaré bundles are compared
in A2.2, and the Cartier–Nishi and Weil pairings in A3.5–A3.7. *Needs:* A0.1; Tau Ceti
`AbelianVariety`, `AbelianVariety.Hom.equivPointed`.

**Checks.**

- Over a field, the dimension-zero object is `Spec K` and the adapters preserve its zero section.
- An elliptic abelian variety passes through the two field adapters with the same pointed group scheme.
- The disconnected proper smooth group `(ℤ/2)_K` is excluded from both carriers.

### A0.3 Picard inputs for abelian schemes

Prove abelianPicardInputs. Let `π : A → S` be an abelian scheme. (1) `π` is proper, flat and
finitely presented with geometrically reduced and geometrically connected fibres, so
`O_T → (π_T)_*O_{A_T}` is an isomorphism for every `T → S` (AlgebraicModuliForArithmeticGeometry §7.2 `universal_functions`).
(2) Consequently the relative Picard sheaf `Pic_{A/S}` (AlgebraicModuliForArithmeticGeometry §7.6.1 `relativePicardSheaf`) is
an algebraic space, quasi-separated and locally of finite presentation over `S`
(ComplexComparisonPartII C3.2d.2 `relative_picard_algebraicSpace`), and the zero section identifies
it with the sheaf of line
bundles rigidified along `e`: `Pic_{A/S}(T) ≅ ker(e_T^* : Pic(A_T) → Pic(T))` naturally in `T`
(AlgebraicModuliForArithmeticGeometry §7.6.1a `sectionPicardSplit`). In particular every point of `Pic_{A/S}` over `T`
is represented by a line bundle on `A_T`, unique up to unique rigidified isomorphism.
(3) The identity-component subsheaf
`Pic⁰_{A/S}` of ComplexComparisonPartII C3.2f.1 `picardZeroSheaf`, including its nilpotents,
is defined, and C3.2f.2 `picardZeroCriterion` applies
over a locally Noetherian base once its fibrewise hypotheses are checked (A2.1 checks them). (4) For
abelian schemes `A, B` over a locally Noetherian `S` with `A` projective and `B` quasi-projective
over `S`, the Hom functor of
`S`-morphisms is represented by an open subscheme of the Hilbert scheme of `A ×_S B`
(`homAndIsomSchemes`); the closed subfunctor of homomorphisms is cut out by the group-law equations.
Each conclusion is used only under the hypotheses of the supplier that proves it; a Picard sheaf is
never replaced by the unsheafified quotient of line-bundle groups, and no algebraic space is
asserted to be a scheme before A2.1 (Faltings–Chai I.1.5–1.9, pp. 3–7; Stacks, §99.11, Lemmas
99.11.3–99.11.5, tag 0D24). *Needs:* A0.1; AlgebraicModuliForArithmeticGeometry §§2.1, 7.2, 7.6.1–7.6.1a;
ComplexComparisonPartII C3.2d.2, C3.2f.1–C3.2f.2.

### A0.4 Formal abelian schemes

Define FormalAbelianScheme 𝔖 for an adic thickening system `𝔖 = (S_n, ι_n)_{n ≥ 0}` of
SchemeAndStackFoundations §4.7: a family `𝔄 = (A_n, φ_n)_{n ≥ 0}` of abelian schemes `A_n` over
`S_n` (A0.1) with isomorphisms of abelian schemes `φ_n : A_{n+1} ×_{S_{n+1}} S_n ≅ A_n` over `S_n`,
the left side being AbelianScheme.baseChange along `ι_n : S_n → S_{n+1}`. A morphism
`(A_n, φ_n) → (B_n, ψ_n)` is a family of homomorphisms `f_n : A_n → B_n` with
`ψ_n ∘ (f_{n+1})_{S_n} = f_n ∘ φ_n` for every `n`. The base is any adic thickening system, Noetherian
or not, such as `Spf ℤ_p`, `Spf R` for a complete Noetherian local ring `R`, or the completion of a
scheme along a closed subscheme, with the level-preserving morphisms of SchemeAndStackFoundations
§4.7. No polarization, compatible ample line bundle or algebraization is part of the structure,
and no algebraization is asserted here; A4.8 algebraizes polarized families over `Spf R`. The API is
FormalAbelianScheme.ofAbelianScheme (for an abelian scheme `A` over a scheme `X` and an ideal sheaf
`I`, the system `(A ×_X V(I^{n+1}))_n` over SchemeAndStackFoundations §4.8's
`Scheme.formalCompletion X I`, with the canonical transition isomorphisms);
FormalAbelianScheme.baseChange (along a morphism `𝔗 → 𝔖` of adic thickening systems, levelwise
`A_n ×_{S_n} T_n`, compatibly with identities and composites); FormalAbelianScheme.ofConstant (over
the constant system `ofScheme S` every family is isomorphic to the constant family of its level
zero, and level zero is an equivalence with abelian schemes over `S`); and
FormalAbelianScheme.relativeDimension (the relative dimension of `A_n` is one locally constant
function on the common underlying space of the `S_n`, the same for every `n`, because
`S_0 → S_n` is a thickening, a homeomorphism inducing isomorphisms of residue fields, and
`A_0 ≅ A_n ×_{S_n} S_0`). *Needs:* A0.1; A1.2, A1.6, A1.9 (Checks only);
SchemeAndStackFoundations §§4.7–4.8.

**Checks.**

- For `Spf (A, I)` with `I^{N+1} = 0`, for instance `A = k[ε]/(ε²)` and `I = (ε)` with `N = 1`, the
  levels `n ≥ N` are all `Spec A`, so level `N` is an equivalence between formal abelian schemes
  and abelian schemes over `Spec A`; for `I = 0` this is FormalAbelianScheme.ofConstant.
- For `p ≠ 37` the Weierstrass curve `y² + y = x³ − x`, of discriminant `37`, is an abelian scheme
  over `ℤ_p` (A1.6), and ofAbelianScheme along `(p)` gives a formal abelian scheme over `Spf ℤ_p`
  whose levels are its reductions over `ℤ/p^{n+1}`.
- Two morphisms of formal abelian schemes that agree at level zero are equal: `f_n − g_n` vanishes
  on every geometric fibre of `A_n`, since every geometric point of `S_n` factors through the
  thickening `S_0 → S_n`, so A1.2(3) gives `f_n = g_n`. Restriction to level zero is therefore
  injective on Hom.

### Examples

For an elliptic curve `E/K` the field adapters of A0.2 and the equivalence of A1.6 identify AbelianScheme.ofAbelianVariety E
with ModularCurves' elliptic curve `E/Spec K`, and the dual of A2.2 with `E` through
`a ↦ O([−a] − [0])`. For `S = Spec K[ε]/(ε²)` and the constant family `E_S`, A0.3 (2) identifies
`Pic⁰_{E_S/S}(S)` with the rigidified degree-zero line bundles on `E_S`; its nonzero infinitesimal
points are not visible on the reduced fibre (see A1.4).

### Dependencies

Mathlib; Tau Ceti `AbelianVariety`; JacobianChallenge Layer E; ModularCurves 0B, 1D, 2D;
AlgebraicModuliForArithmeticGeometry §§2.1, 7.2, 7.6.1–7.6.1a;
ComplexComparisonPartII C3.2d.2, C3.2f.1–C3.2f.2.
A0.4 uses SchemeAndStackFoundations §§4.7–4.8.

## Layer A1: Rigidity and normalized line bundles

Every statement is over an arbitrary base, nonreduced bases included. Translations are distinct
from zero-preserving homomorphisms. The reduced-base fibre test of the seesaw principle is never
applied to an infinitesimal Picard class; rigidification at the zero section is what makes the
cube and multiplication formulas canonical, and it separates symmetric from antisymmetric
exponents.

### A1.1 Products, base change and relative dimension

Prove relativeProductsAndDimension. For abelian schemes `A, B` over any `S`, `A ×_S B` is an
abelian scheme and arbitrary base change gives `A_T`; the canonical product and pullback
comparisons respect the group laws. The relative dimension `g_A : S → ℕ` is locally constant, with
`g_{A×B} = g_A + g_B` and `g_{A_T} = g_A ∘ (T → S)`. An abelian scheme of relative dimension zero is
canonically the identity group scheme `S`: its zero section is an isomorphism. The proof uses
stability of properness, smoothness and geometric connectedness under products and base change;
smooth proper fibres give local constancy of the dimension; a smooth proper geometrically connected
zero-dimensional fibre is a single rational point, so the zero section is a surjective open and
closed immersion (Faltings–Chai I.1.1–1.2, pp. 1–2; Milne, *Abelian varieties* (2022 revision),
§20, pp. 42–43). On a base with two components carrying dimensions one and two the dimension
function takes both values; the product with the identity scheme `S` is canonically `A`.
*Needs:*
A0.1; Mathlib `SmoothOfRelativeDimension`, `IsProper`, `GeometricallyConnected`.

### A1.2 Rigidity over arbitrary bases

Prove relativeRigidity. Let `A, B` be abelian schemes over `S`. (1) Every `S`-morphism
`f : A → B` is the composite of a unique homomorphism `h` with translation by the section `f ∘ e_A`;
more generally a morphism of `S`-schemes from `A` to a separated `S`-group scheme that preserves the
zero sections is a homomorphism. (2) The group law of `A` is commutative, and two group structures
on `A` with the same zero section coincide. (3) A homomorphism `A → B` which is zero on one geometric
fibre over each connected component of `S` is zero. (4) For a closed immersion `S₀ → S` defined by a
nilpotent ideal, restriction `Hom_S(A, B) → Hom_{S₀}(A₀, B₀)` is injective; the Hom functor is formally
unramified. The proof applies relative rigidity to `f − f(e_A)` and to the difference of two lifts;
the rigidity argument uses `O_S ≅ π_*O_A` universally (A0.3) and never equality on reduced geometric
points, so nilpotent sections are not discarded (Kass, Theorem 1 and its proof, pp. 2–3; Milne 2022,
Proposition 20.1 and Corollary 20.2, pp. 42–43; Katz, *Serre–Tate local moduli*, §1.1 and Lemma
1.1.3, pp. 141–143). Over a field, (1) for zero-preserving maps is Tau Ceti's `isMonHom_of_one_hom`;
the content here is the arbitrary base. Translation by a nonzero section is not zero-preserving, and
on `S = Spec K[ε]` an infinitesimal translation of `E_S` is a morphism different from the zero map.
`Suggested.lean` states (1) for zero-preserving maps to any separated group scheme as
`AbelianScheme.isMonHom_of_zero_preserving`, (2) as
`AbelianScheme.isCommMonObj` and (4) as `AbelianScheme.eq_of_restrict_nilpotent`.
(2) is registered as the canonical commutativity instance for abelian schemes: statements about an abelian scheme `A`, including
base change of `A` and of its endomorphism ring, take commutativity as the instance argument
`[IsCommMonObj A.toOver]`, which this instance discharges, rather than as an explicit hypothesis. Examples are
the base-change instance that makes `A_T` commutative when `A` is, `commGrpMk_baseChange_toOver`, `endBaseChange` and
`endBaseChange_apply_asHom_hom_hom_hom`, all in the namespace `TauCeti.AlgebraicGeometry.AbelianScheme`, in
[`TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean` at Tau Ceti commit 0c703d5](https://github.com/TauCetiProject/TauCeti/blob/0c703d54281890e99b303ac2f25914c965a19b0a/TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean).
*Needs:* A0.1, A0.3; SchemeAndStackFoundations §4.1 (formal smoothness).

### A1.3 Invariant differentials

Prove relativeInvariantForms. For an abelian scheme `π : A → S`, `O_S → π_*O_A` is an isomorphism
universally, and evaluation at the zero section identifies `π_*Ω¹_{A/S}` with
`ω_A = e^*Ω¹_{A/S}`. Translation gives `Ω¹_{A/S} ≅ π^*ω_A`, with `ω_A` locally free of rank `g_A`,
and `Lie(A/S) = ω_A^∨`. These maps commute with arbitrary base change. The trivializations are of the
relative bundles; nothing is asserted about absolute tangent bundles over a varying base. The proof
reuses the invariant-differential isomorphism for group schemes, universal functions from A0.3 and
the projection formula (Faltings–Chai I.1.1–1.2, pp. 1–2; Conrad, *Abelian varieties* (notes by
T. Feng), Lemma 2.2.1, p. 17, and §1.5, pp. 8–10; Caro–Pasten §8.1, p. 26, and Lemma 9.7 with its
proof, p. 31, for the lattice of differentials over a discrete valuation ring). Over a discrete valuation ring
`ω_A` is free of rank `g` and restricts to the invariant differentials of both fibres; for `g = 0` it
is zero. *Needs:* A0.1, A0.3; SchemeAndStackFoundations Layer 3 §3.8 (`invariant_differentials`);
AlgebraicModuliForArithmeticGeometry Layer 1; AlgebraicVectorBundles L0B.

### A1.3a Serre tensor over an arbitrary base


**The relative Serre tensor** (relativeSerreTensor). Let `S` be any scheme, `A/S` an abelian
scheme, `R` an associative ring with identity, `R → End_S(A)` a unital ring homomorphism, and `M`
a finitely generated projective right `R`-module. Write the commutative point groups of `A`
additively, with the induced left `R`-action. The presheaf `T ↦ M ⊗_R A(T)` on `S`-schemes is an
fppf sheaf and is represented by an abelian scheme `M ⊗_R A`, with its universal balanced map on
points. Its representing pair is unique up to unique isomorphism. No commutativity, constant-rank
or finiteness assumption on `R`, and no reducedness or Noetherian assumption on `S`, is required.

Develop the balanced tensor product of right and left modules with its universal property,
maps and finite direct sums. For finite projective `M`, prove
`M ⊗_R A(T) ≅ Hom_R(M*, A(T))`, where `M* = Hom_{Rᵒᵖ}(M, R)` is a left `R`-module. A splitting
`M ⊕ N ≅ Rⁿ` gives a projector `e` on `Aⁿ`; its scheme-theoretic kernel `ker(1 − e)` represents
the tensor. This is a closed retract of `Aⁿ`, hence proper and smooth, with geometrically
connected fibres. On points it is a direct summand of the fppf sheaf `Aⁿ`, proving the sheaf
assertion without changing its values by sheafification. (Conrad, *Gross–Zagier revisited*, §7,
Theorem 7.2 and its proof, pp. 101–102, and Theorem 7.5, p. 103; Chai–Conrad–Oort, §1.7.4.)
*Needs:* A0.1, A1.1–A1.2; finite projective modules and their splittings; Tau Ceti
`GroupScheme/Kernel/Basic`; Mathlib's subcanonical fppf topology; A1.9(1) and (4) for the ring
`End_S(A)` and its action on points.

**Checks.**

- For `M = R_R`, the map `r ⊗ a ↦ r(a)` gives the original `A`.
- For `M = 0`, the representing scheme is AbelianScheme.identity S.
- For `M = Rⁿ`, the tensor is `Aⁿ`, including `n = 0`.
- Let `R = ℤ[√−5]` and `I = (2, 1 + √−5)`, an invertible nonprincipal ideal. For the complex
  elliptic curve with lattice `R` and its multiplication action, `I ⊗_R A` has lattice `I`.
  It exists without a basis of `I`; it is not isomorphic to `A`, since such an isomorphism would
  make `I` principal.
- For `R = M₂(ℤ)`, acting on `B²` by matrices, and `M = e₁₁R`, the tensor is `B`.
  This finite projective right module is covered without treating `R` as commutative.


**Functoriality and projective splittings** (relativeSerreTensor-functoriality). For the same
`S` and `R`, a right-module map `f : M → N` between finite projective modules and an `R`-linear
homomorphism `u : A → B` of abelian schemes with `R`-action induce `f ⊗ u`, characterized on points by
`m ⊗ a ↦ f(m) ⊗ u(a)`. Prove the identity and composition laws, additivity in maps, and the
canonical comparison `(M ⊕ N) ⊗_R A ≅ (M ⊗_R A) ×_S (N ⊗_R A)`, including the empty sum.
Likewise tensoring `A ×_S B` gives the product of the tensors of `A` and `B`.
Any two projective splittings, with any complements, give canonically isomorphic representing
abelian schemes. The isomorphism preserves the universal balanced maps, is natural in `M` and
`A`, and satisfies the cocycle identity for three choices. These assertions follow from the
tensor universal property and Yoneda applied to the construction of Conrad, §7, Theorem 7.2,
pp. 101–102; see also Chai–Conrad–Oort, §1.7.4. *Needs:* A1.3a relativeSerreTensor.

**Checks.**

- For `M = R`, multiplication by an integer `n` induces `[n]` on `A`; the zero module map
  induces the zero homomorphism.
- The two inclusions and projections of `R²` induce the product inclusions and projections of
  `A²`; their composites satisfy the biproduct identities.
- If `M ⊕ N ≅ Rⁿ`, using `N` or `N ⊕ R` as the complement, in `Rⁿ` or `Rⁿ⁺¹` respectively,
  gives the same tensor and universal map. This also applies to the nonfree ideal `I` above.
- Changing a splitting twice gives the same isomorphism as changing it directly; a choice of
  complement cannot introduce an automorphism of the represented tensor functor.


**Arbitrary base change** (relativeSerreTensor-base-change). For the data of
relativeSerreTensor and every morphism `b : S′ → S`, prove the canonical group-scheme
isomorphism `(M ⊗_R A)_{S′} ≅ M ⊗_R A_{S′}`, using the pulled-back `R`-action on `A_{S′}`.
It respects universal balanced maps, module maps, `R`-linear homomorphisms and finite sums,
and satisfies identity and iterated-pullback coherence. Both point functors agree on every
`S′`-scheme, or equivalently the split projector and its kernel pull back. (Conrad, §7,
Theorem 7.2 and its proof, pp. 101–102; Chai–Conrad–Oort, §1.7.4.)
*Needs:* A0.1 groupPointsBaseChange; A1.3a relativeSerreTensor-functoriality;
Tau Ceti's kernel base-change comparison.

**Checks.**

- Pullback along `Spec k[ε]/(ε²) → Spec k` preserves the entire tensor scheme and its
  infinitesimal points, including the tangent vectors at zero.
- For a constant elliptic scheme over `ℙ¹_k`, the two affine charts and their overlap give
  the same tensor and gluing maps; the base need not be affine.
- For composable `S″ → S′ → S`, the direct comparison equals the two successive comparisons;
  for the identity base map it is the identity comparison.

### A1.4 The seesaw principle with rigidification

Prove `relativeSeesaw`. Let `X → S` be proper, flat and of finite presentation with geometrically
integral fibres over a reduced locally Noetherian `S`, with a section `e`. If a line bundle `L` on
`X` is trivial on every geometric fibre, then `π_*L` is invertible, commutes with arbitrary base
change, and `π^*π_*L → L` is an isomorphism; hence `L ≅ π^*e^*L`, and a rigidification along `e`
makes the trivialization unique. For an abelian scheme over an arbitrary base the same conclusion
holds for rigidified classes as equality of sections of the rigidified Picard sheaf of A0.3; the
reduced-base fibre test is not used there. The proof uses fibrewise constancy of `h⁰` and coherent
base change on reduced bases, and the full rigidified Picard class in general
(Xie–Yuan, proof of Lemma 4.1, p. 20; Conrad–Feng, Theorem 3.1.1 and Exercise 3.1.4, pp. 25–26). A
nonzero infinitesimal point of `A^∨` over `K[ε]` is trivial on the geometric fibre but is not the
trivial Picard section; on a product `X × S`, `π^*M` is recovered from `M` by `e^*`.
`Suggested.lean` states the reduced-base class identity as `relativeSeesaw`. *Needs:* A0.3;
AlgebraicModuliForArithmeticGeometry Layer 1; EnhancedDerivedSheaves E1.9 (`perfect_proper_pushforward`).

### A1.5 The theorem of the cube and multiplication pullbacks

Prove `relativeCube`. For an abelian scheme `A/S` and a line bundle `L` rigidified along zero, the
alternating tensor product of the pullbacks of `L` along the seven nonempty partial sums
`A³ → A` is canonically trivial, compatibly with the face rigidifications. For every integer `n`,
`[n]^*L ≅ L^{n(n+1)/2} ⊗ ([−1]^*L)^{n(n−1)/2}`
compatibly with rigidification and base change. Hence a symmetric rigidified `L` has
`[n]^*L ≅ L^{n²}`, an antisymmetric one has `[n]^*L ≅ L^n`, and in general `[2]^*L ≅ L³ ⊗ [−1]^*L`.
For unrigidified `L` the formula carries the zero-fibre line pulled back from `S`. For symmetric
rigidified `L` the sum–difference map `(x, y) ↦ (x + y, x − y)` pulls `L ⊠ L` back to `L² ⊠ L²`. The
proof extends the field cube trivialization of JacobianChallenge Layer E to rigidified Picard
sections using A1.2 and A1.4, applies the cube recurrence to integer multiplication (negative `n`
included), and normalizes at zero for uniqueness (Faltings–Chai, Theorem I.1.3, p. 1; Xie–Yuan,
Lemma 4.1(1), pp. 19–20; Conrad–Feng, Theorem 3.1.6 and its proof, pp. 26–28). For `n = 0` the pullback is `O_A`
after rigidification, and for `n = −1` the formula returns `[−1]^*L`; the exponent of `L` in `[2]^*L`
is three, not the symmetric four, unless `L` is symmetric. On `E × E` the mixed biextension term
cancels in the sum–difference pullback. `Suggested.lean` states the cube and integer
multiplication identities on line-bundle classes as `AbelianScheme.relativeCube`, with a
zero-rigidified line bundle as input. *Needs:* A0.3, A1.2, A1.4; JacobianChallenge Layer E.

### A1.6 Relative elliptic equivalence

Prove relativeEllipticEquivalence. Abelian schemes of relative dimension one over `S` are
equivalent to ModularCurves' elliptic curves over `S` (smooth proper pointed curves of genus one
with their group law). The equivalence preserves the zero section, the group law, the invariant
differential bundle and multiplication maps. The dual/Poincaré comparison is A2.2 and the
pairing comparisons are A3.5–A3.7; over a field the carrier agrees with the adapters of A0.1. The genus-zero identity scheme
is a separate object, not an elliptic curve. The proof shows that the rank-one invariant
differential and the fibrewise trivial canonical bundle give genus one; it uses ModularCurves'
Weierstrass and pole-sheaf construction and its unique pointed group law, and in the converse
direction the elliptic proper smooth group scheme; invariant forms compare the differential bundles (Faltings–Chai I.1.1–1.2, pp. 1–2). Over `K[ε]` the comparison preserves
the whole pointed scheme and its differential, not only the reduced fibre. *Needs:* A0.1 (including its field adapters),
A1.3; ModularCurves 1.3, 1.4.

### A1.6a Isotrivial abelian schemes

Define IsIsotrivial k A for a field `k`, a `k`-scheme `S` and an abelian scheme `A` over `S`: there
are a finite étale surjective morphism `S′ → S`, an abelian variety `B` over `k` and an isomorphism
of abelian schemes `A ×_S S′ ≅ B ×_k S′` over `S′`, where `B ×_k S′` is AbelianScheme.baseChange of
AbelianScheme.ofAbelianVariety B (A0.1) along `S′ → Spec k`. The base `S` is arbitrary: an integral
scheme of any dimension, a smooth projective variety, or the spectrum of a field `K ⊇ k`, such as a
function field over `k` of any transcendence degree. For `S = Spec K` a finite étale surjective `S′`
is the spectrum of a nonzero finite étale `K`-algebra, so the condition is `A_L ≅ B_L` for some
finite separable extension `L/K`. The field `k` is part of the notion: it supplies the constant
family. Prove isIsotrivial_baseChange (for every morphism `T → S` of `k`-schemes, `A ×_S T` is
isotrivial when `A` is, through the finite étale surjection `S′ ×_S T → T`), isIsotrivial_prod (for
isotrivial `A` and `A′` over `S`, `A ×_S A′` is isotrivial, through the fibre product over `S` of
their two finite étale surjections and the product `B × B′`), isIsotrivial_of_iso (isomorphic
abelian schemes are isotrivial together) and relativeDimension_of_isIsotrivial (on a nonempty `S`
the relative dimension of an isotrivial `A` is the constant `dim B`, by A1.1 and surjectivity of
`S′ → S`). The constant family `B ×_k S` is isotrivial, with `S′ = S`. For an integral `S` with
function field `K`, the generic fibre `A_K` of an isotrivial `A` is isotrivial over `k`
(isIsotrivial_baseChange); the converse is not part of the definition, and it holds for a normal
locally Noetherian `S` by isIsotrivial_iff_genericFibre (A6.25). On a disconnected `S` one
`B` serves every component: for elliptic curves `E₁`, `E₂` over `k` with `j(E₁) ≠ j(E₂)`,
`E₁ ⊔ E₂` over `Spec k ⊔ Spec k` is not isotrivial, since over each component `S′` has a point with
residue field a finite separable `L/k` and `E_{i,L} ≅ B_L` forces `j(E_i) = j(B)` (Checks). For a
curve smooth and proper over an algebraically closed `k`, this is the notion "constant after a
finite étale cover" of ShimuraCompactifications §7.33 and ArakelovGeometryAndAbelianHeights
§5.0b; for elliptic curves over a function field `k(C)` it is the constancy of the functional
`j`-invariant in EllipticSurfacesAndUniruledness, Convention 10 (Checks). *Needs:* A0.1, A1.1;
A1.6 (Checks only); Mathlib `Etale`, `IsFinite`, `Surjective`.

**Checks.**

- An elliptic curve `E` over a field `K ⊇ k`, with a Weierstrass model (A1.6), is isotrivial over `k`
  exactly when `j(E) ∈ k`. If `E_L ≅ B_L`, the isomorphism is a change of variables of Weierstrass
  models, which preserves `j` (Mathlib `WeierstrassCurve.variableChange_j`), so `j(E) = j(B) ∈ k`.
  Conversely `WeierstrassCurve.ofJ (j(E))` is an elliptic curve over `k` with the same `j`
  (`WeierstrassCurve.ofJ_j`); `WeierstrassCurve.exists_variableChange_of_j_eq` gives a change of
  variables between the two over a separable closure of `K`, and its four coefficients lie in a
  finite separable extension `L/K`.
- Let `k` be algebraically closed of characteristic `0` and `S = 𝔾_m = Spec k[t, t^{-1}]`. The curve
  `y² = x³ + t`, of discriminant `−432t²`, is an abelian scheme over `S`, and it is isotrivial: on the
  finite étale cover `S′ = Spec k[s, s^{-1}] → S`, `t = s⁶`, the substitution `x = s²X`, `y = s³Y`
  identifies it with the constant curve `Y² = X³ + 1`. It is constant over no nonempty open
  `U ⊆ S`: a constant curve with `j = 0` is `y² = x³ + c` with `c ∈ k^×`, the changes of variables
  between curves `y² = x³ + a` and `y² = x³ + b` in characteristic `0` are `x = u²x′`, `y = u³y′`
  with `b = u^{-6}a`, and `t = u⁶c` has no solution `u ∈ k(t)^×`, since `t` has a simple zero at
  `t = 0`. A definition by Zariski-local constancy rejects it.
- Over `k(t)` with `k` of characteristic `≠ 2`, the Legendre curve `y² = x(x − 1)(x − t)` has
  `j = 256(t² − t + 1)³/(t²(t − 1)²)`, which is not in `k`, so it is not isotrivial over `k`.

### A1.7 Torsion restrictions of rigidified line bundles

Prove `torsionRestriction`. For a rigidified line bundle `L` on `A/S` and every integer `n`, the
restriction of `L` to `A[n]` is torsion in `Pic(A[n])`: its `n²`-th power is trivial if `L` is
symmetric (`[−1]^*L ≅ L`), its `n`-th power if `L` is antisymmetric (`[−1]^*L ≅ L^{-1}`), and for
arbitrary `L` the decomposition `L² = (L ⊗ [−1]^*L) ⊗ (L ⊗ ([−1]^*L)^{-1})` gives the exponent
`2n²`. The same holds on every torsion multisection contained in `A[n]`, connected non-étale
torsion included. The proof restricts `[n]^*L` (A1.5) to the kernel, where it is trivialized by the
retained rigidification; the general bound avoids dividing by two in `Pic` (Xie–Yuan, Lemma 4.1(2)
and its proof, p. 20). No reduced-points argument is used on `μ_p` or `α_p`. Here `A[n]` is the
scheme-theoretic kernel of `[n]`, the fibre product of `[n]` with the zero section, which
`TauCeti.GroupScheme.isPullback_kernel_left` identifies with Tau Ceti's kernel of a group-scheme
homomorphism; the statement does not need its finite flatness, which is A3.2, and it holds for
every integer `n` (`A[0] = A` with exponent `0`, and `A[−n] = A[n]`). *Needs:* A1.5; Tau Ceti
`GroupScheme/Kernel/Basic`.

**Checks.**

- Over a field and for `n ≠ 0` the statement has no content: `A[n]` is a finite `K`-scheme, the
  spectrum of a semilocal ring, so `Pic(A[n])` is trivial. The content is over bases `S` with
  nontrivial `Pic(S)`, which `A[n] → S` pulls back.
- The rigidification cannot be dropped: for a line bundle `N` on `S` whose square is nontrivial in
  `Pic(S)`, the pullback `π^*N` to `A` restricts to `A[1] = S` as `N`, whose square is not trivial.
  For rigidified `L` and `n = 1`, the restriction is `e^*L`, trivial by the rigidification.
- The three exponents follow from the cube identity. Writing `M` and `M′` for the restrictions of
  `L` and `[−1]^*L` to `A[n]`, A1.5 gives `M^{n(n+1)/2} M′^{n(n−1)/2} = 1` and, applied to
  `[−1]^*L`, `M′^{n(n+1)/2} M^{n(n−1)/2} = 1`. Their product gives `(MM′)^{n²} = 1` and their
  quotient `(M/M′)^n = 1`, so `M^{2n²} = (MM′)^{n²} (M/M′)^{n²} = 1`; `M′ = M` gives `M^{n²} = 1` and
  `M′ = M^{-1}` gives `M^n = 1`. A proof that divided by two in `Pic` would claim `M^{n²} = 1` for
  every `L`, which this decomposition does not give.

### A1.8 Weil extension over Dedekind and regular bases

**Relative Weil extension** (`weilExtension`). Let `A` be an abelian scheme over `S` and `X` a
smooth `S`-scheme; the source need not be proper, separated or quasi-compact.

1. *Weil's criterion.* Let `S` be normal and locally Noetherian. An `S`-rational map `u : X ⇢ A`,
   that is, one whose domain of definition is dense in every fibre of `X → S`, is defined
   everywhere as soon as it is defined at every point of `X` of codimension at most one.
2. *Dedekind bases.* Let `S` be a connected Dedekind scheme with generic point
   `j : η = Spec K → S`. Restriction `Hom_S(X, A) → Hom_η(X_η, A_η)` is bijective.
3. *Regular bases.* Let `S` be connected, regular and locally Noetherian, of any dimension, with
   generic point `η`. Restriction `Hom_S(X, A) → Hom_η(X_η, A_η)` is bijective.

In (2) and (3) every `u_η : X_η → A_η` has a unique extension `u : X → A` with `u|_η = u_η`, and
extending the restriction of an existing morphism returns that morphism. Extension commutes with
precomposition by morphisms of smooth test schemes, restriction to base opens and localization at
points of `S`. When `X` is an abelian scheme and `u_η` a homomorphism, its extension preserves zero
and addition by uniqueness on `S` and `X ×_S X`. Normality of `S` does not suffice for the
bijection: a generic-fibre map defines a rational map whose domain is dense in `X` but need not be
dense in the fibres over points of codimension at least two, and the cone check below has no
extension. Homomorphisms of abelian schemes do extend over normal bases, by the graph argument of
A6.25(2).

*Proof sketch.* (1) Work locally on `S` and `X`. Smoothness over the normal base makes `X` and its
fibre square normal. On `X ×_S X` take the rational difference `v(x, y) = u(x) − u(y)`, defined on
`U ×_S U` for `U = dom(u)`. Hartogs extension into an affine neighbourhood of zero (the
indeterminacy locus of a rational map from a normal Noetherian scheme to an affine scheme has pure
codimension one), together with the local equations of the smooth diagonal, shows that `dom(v)`
contains the diagonal. Since `U` is dense in every fibre, `dom(v) ∩ (X ×_S U)` maps smoothly and
surjectively onto `X` by the first projection; `v` and `u` on the second factor recover `u` on that
cover, and fpqc descent of morphisms gives `u` on `X` (Bosch–Lütkebohmert–Raynaud, §4.4,
Theorem 1 and Lemma 2, pp. 109–110). (2) Flatness makes `X_η` schematically dense. On each affine
open `V` of `X`, finite presentation of `A` spreads `u_η|V_η` over `V_U` for a dense open `U ⊆ S`.
A point of `X` of codimension one outside `X_η` lies over a closed point `s`, since
`dim O_{X,x} = dim O_{S,s} + dim O_{X_s,x}` for flat `X`, and is a generic point of `X_s`; its local
ring is a discrete valuation ring, properness of `A` extends the map over it, and finite
presentation spreads the extension to a neighbourhood. The resulting rational map is defined in
codimension at most one and at the generic point of every fibre, so it is `S`-rational and (1)
applies (Bosch–Lütkebohmert–Raynaud, §1.2, Proposition 8 and its proof, p. 15). (3) Base change
along `X → S` reduces to a rational section of the abelian scheme `A_X` over the regular scheme `X`
(Tau Ceti `isRegularLocalRing_stalk_of_smooth`), defined on a dense open `V`; work on each connected
component of `X`. Through biduality `A ≅ A^∨∨` (A2.2) the section is a doubly rigidified line
bundle on `A^∨ ×_X V`. As `A^∨` is smooth over the regular `X`, it is regular, so the line bundle
extends to `A^∨`; twisting by the pullback of its restriction to the zero section restores the
rigidification. Its Mumford map `A^∨ → A^∨∨` (A2.3) is a homomorphism vanishing over `V`, hence
zero, so the class lies fibrewise in `Pic⁰` and defines the extended section
(Bosch–Lütkebohmert–Raynaud, §8.4, Corollary 6 and its proof, p. 234, which also uses projectivity
over the base, here A2.8(1)). In every case separatedness of `A` and schematic density of the
generic fibre of the flat source give uniqueness (affine-locally, Tau Ceti's
`ext_of_genericFiberι_eq`), so local extensions glue. Parts (1) and (2) use only the early carrier,
smooth local geometry, properness, Hartogs and descent; part (3) is proved after A2.8. Relative Hom
representability is A6.25. `Suggested.lean` states the regular-base bijection (3), which contains
(2), as `AbelianScheme.weilExtension`. *Needs:* A0.1, A1.1; for (3) also A2.2, A2.3, A2.8;
SchemeAndStackFoundations §§0.6, 0.8–0.9; Mathlib `Over.pullback`, `IsRegularLocalRing`, the
valuative criterion and subcanonicity of the fpqc topology; Tau Ceti
`isRegularLocalRing_stalk_of_smooth` and `AlgebraicGeometry/Fibers/SchematicDensity`.

**Checks.**

- For the smooth nonproper source `X = A ×_S 𝔸¹_S` over a Dedekind base, the generic projection to
  `A_η` extends uniquely to the projection to `A`.
- Restricting the extension of any `u_η` gives exactly `u_η`; extending the restriction of
  `u : X → A` gives `u`, and two extensions with the same generic restriction coincide.
- Over a DVR of residue characteristic `p`, take the source to be `A` and the generic map to be
  `[p]`. Its unique extension is `[p]` on the whole abelian scheme, including a nonreduced
  special-fibre kernel; no étaleness of `[p]` is required.
- If `S` is the spectrum of a field, `η = S` and restriction is the identity for every smooth
  test source, including the empty scheme.
- Over the two-dimensional regular base `S = 𝔸²_k`, the closed point `(0, 0)` lies under no
  codimension-one point of `X = S`, so the valuative step of (2) does not reach it; a generic point
  of `A_η` still extends to a section of `A` by (3).
- Normal is not enough. Let `E ⊂ ℙ²_ℂ` be the cubic `x³ + y³ + z³ = 0` and `S` its affine cone, a
  normal surface whose vertex `v` is its only singular point. For `A = E × S` and `X = S`, the
  projection `S ∖ {v} → E` is a generic point of `A_η` with no extension: along the lines
  `t ↦ (t, −t, 0)` and `t ↦ (t, 0, −t)` it is constant with the different values `[1 : −1 : 0]` and
  `[1 : 0 : −1]`. Its domain is dense in `X` but misses the fibre over `v`, so it is not `S`-rational
  and (1) does not apply.

### A1.9 Additive Hom groups, endomorphism rings and ring actions

Define AbelianScheme.homGroup. For abelian schemes `A, B` over any `S`, `Hom_S(A, B)` is the set
of homomorphisms `A → B`, the morphisms of `Over S` satisfying `IsMonHom`. Tau Ceti makes the
homomorphisms between commutative group objects an additive group:
`CategoryTheory.CommGrp.instPreadditive` (in `TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp`)
makes `CommGrp (Over S)` preadditive. The sum of `f` and `g` is their pointwise product
`lift f g ≫ μ[B]` in the point group `A.toOver ⟶ B.toOver` of A0.1
(`CategoryTheory.CommGrp.add_hom_hom_hom`), the zero is `toUnit A ≫ η[B]` and the negative is
`f ≫ ι[B]`, so that `f + g` sends a `T`-point `x` to `f(x) + g(x)`; the endomorphisms form the
ring `End` of a preadditive category, in which the integer `n` is multiplication by `n`
(`CategoryTheory.CommGrp.intCast_hom_hom_hom`). These statements take commutativity as an
`IsCommMonObj` instance, and Tau Ceti's category `AbelianScheme S` (namespace
`TauCeti.AlgebraicGeometry.AbelianScheme`) carries no additive structure. The target is the
transfer: with the commutativity instance of A1.2(2), `A ↦ CommGrp.mk A.toOver` identifies
`Hom_S(A, B)` with the Hom group of `CommGrp (Over S)`, which makes `AbelianScheme S` preadditive
for all abelian schemes, with no commutativity hypothesis. Prove:

1. *Composition.* `(f + f′) ∘ h = f ∘ h + f′ ∘ h` for every `S`-morphism `h`, and
   `u ∘ (f + f′) = u ∘ f + u ∘ f′` for every homomorphism `u`. Hence AbelianScheme.endRing:
   `End_S(A)` is a ring with product `αβ = α ∘ β` and unit `id_A`, and abelian schemes over `S`
   with their homomorphisms form an additive category, with zero object the identity scheme `S`
   and biproduct `A ×_S B` (A1.1). Tau Ceti's `AbelianScheme.identityIsTerminal` and
   `AbelianScheme.prod` give the terminal object and the binary products; that they are a zero
   object and biproducts is part of this target.
2. *Integers.* `[n]` is the image of `n` under the unique ring map `ℤ → End_S(A)`. It sends a
   `T`-point `x` to `n x`; `[0] = 0`, `[1] = id_A`, `[−1]` is the inversion of `A`,
   `[m + n] = [m] + [n]`, `[mn] = [m] ∘ [n]`, and `f ∘ [n]_A = [n]_B ∘ f` for every homomorphism
   `f`. Over `Spec K` the field adapters of A0.1–A0.2 (Tau Ceti's
   `AbelianScheme.fieldEquivalence`) identify `Hom_S(A, B)` with Tau Ceti's Hom group made
   additive and `End_S(A)` with the ring `End A`, sending `[n]` to `mulBy A n`.
   Torsion-freeness of `Hom_S(A, B)` is A3.4.
3. *Base change.* For `b : T → S`, Tau Ceti's base-change functor
   `AbelianScheme.baseChangeFunctor b : AbelianScheme S ⥤ AbelianScheme T` (in
   `TauCeti.AlgebraicGeometry.AbelianScheme.Basic`) sends a homomorphism `f` to its pullback
   `f_T` (`AbelianScheme.toOverHom_baseChangeFunctor_map`) and, being a functor, preserves
   identities and composition. The target is that `f ↦ f_T` is a group homomorphism
   `Hom_S(A, B) → Hom_T(A_T, B_T)`, so that `End_S(A) → End_T(A_T)` is a unital ring map sending
   `[n]` to `[n]`. On endomorphisms this ring map is Tau Ceti's `AbelianScheme.endBaseChange`
   (with `AbelianScheme.endBaseChange_apply_asHom_hom_hom_hom`), stated there under an
   `IsCommMonObj` hypothesis that A1.2(2) discharges; additivity on Hom groups and `[n] ↦ [n]` are
   `CategoryTheory.Functor.additive_mapCommGrp` and `CategoryTheory.Functor.mapCommGrp_map_intCast`
   for the pullback functor on commutative group objects, and the target carries them through the
   identification above to the maps of `baseChangeFunctor b`. Through the canonical isomorphisms
   `A_S ≅ A` and `(A_T)_{T′} ≅ A_{T′}` of abelian schemes, which are part of this target,
   `f ↦ f_T` is the identity for `b = id_S` and compatible with iterated base change. It is
   injective whenever the image of `T → S` meets every connected component of `S`, in particular
   when `T → S` is surjective (for instance faithfully flat) and when `S` is connected and `T` is
   nonempty: if `f_T = 0`, then `f` vanishes on the geometric fibre of `A` at every geometric
   point of `S` that factors through `T`, and A1.2(3) gives `f = 0`. Over a reduced base Tau Ceti
   has the residue-fibre criterion `AbelianScheme.eq_of_baseChange_eq_on_connectedComponents`: two
   homomorphisms are equal if their base changes to `Spec κ(t)` agree for one point `t` in each
   connected component of `S`; and `AbelianScheme.injective_baseChange_map_of_field` makes base
   change to a field-valued point of a preconnected reduced base injective. Applied to one point
   of `T` over each connected component, the two give, with the comparison for iterated base
   change, the injectivity over a reduced base. Along
   a surjective `T → S` Tau Ceti proves it when the regular functions of `A` over the affine opens
   of `S` come from `S` (`AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`, whose
   hypothesis A0.3(1) supplies); the case of a nonsurjective `T → S` over a nonreduced base is the
   content here. It need not be surjective.
4. *Ring actions.* For an associative ring `O` with identity, an `O`-action on `A` is a unital
   ring map `ι : O → End_S(A)`. It is the same datum as a left `O`-module structure on the
   additive group `A(T)` for every `S`-scheme `T`, such that every restriction map is `O`-linear:
   `ι` gives `a · x = ι(a) ∘ x`; conversely the natural additive endomorphism `x ↦ a · x` of the
   point groups is a unique homomorphism `ι(a)` by `yonedaGrpFullyFaithful` (A0.1), and the module
   axioms make `ι` a unital ring map; the two constructions are mutually inverse. An `O`-linear
   homomorphism `u : (A, ι_A) → (B, ι_B)` satisfies `u ∘ ι_A(a) = ι_B(a) ∘ u` for every `a ∈ O`,
   equivalently every `u(T)` is `O`-linear. These form a subgroup `Hom_O(A, B)` closed under
   composition, `End_O(A)` is the commutant of `ι(O)` in `End_S(A)`, and for commutative `O`,
   `Hom_O(A, B)` is an `O`-module by `a · u = ι_B(a) ∘ u = u ∘ ι_A(a)`. The product `A ×_S B`
   carries the diagonal action. Base change gives the action `ι_T` on `A_T`, the composite of `ι`
   with the ring map of (3); the comparison groupPointsBaseChange of A0.1 is `O`-linear, and
   `O`-linear homomorphisms base change to `O`-linear homomorphisms. This is the ring and the
   module structure on points that A1.3a uses.
5. *Kernels of ideals.* For a left ideal `𝔞 ⊆ O`, `A[𝔞]` is the subfunctor
   `T ↦ {x ∈ A(T) : a · x = 0 for all a ∈ 𝔞}`. It is represented by the closed subgroup scheme
   `⋂_{a ∈ 𝔞} ker ι(a)`, cut out by the sum of the ideal sheaves of the scheme-theoretic kernels
   (Tau Ceti `GroupScheme/Kernel/Basic`); if `a₁, …, a_r` generate `𝔞` as a left ideal, it is
   `ker ι(a₁) ∩ ⋯ ∩ ker ι(a_r)`. Its formation commutes with base change, `𝔞 ⊆ 𝔟` gives
   `A[𝔟] ⊆ A[𝔞]`, and `A[𝔞 + 𝔟] = A[𝔞] ∩ A[𝔟]`. If `𝔞` is two-sided, `A[𝔞]` is stable under
   `ι(O)` and its point groups are `O/𝔞`-modules. For `n ∈ ℤ`, `A[nO] = A[n]`, the kernel of `[n]`
   of A1.7, because `nO = On` and `ι(n) = [n]`; thus `A[0] = A`, and `A[O]` is the zero section.
   If `𝔞` contains a nonzero integer `n`, then `A[𝔞] ⊆ A[n]`. Tau Ceti has the integer case:
   `TauCeti.GroupScheme.torsion` (in `TauCeti.AlgebraicGeometry.GroupScheme.Torsion.Basic`),
   applied to `CommGrp.mk A.toOver`, is `A[n]`, the kernel of the integer `n` of the endomorphism
   ring, and `TauCeti.GroupScheme.torsionBaseChangeIso` is its base change. The target is `A[𝔞]`
   for every left ideal, with its comparison with `TauCeti.GroupScheme.torsion` for `𝔞 = nO`.
6. *Differentials and Lie algebra.* A homomorphism `f : A → B` induces the `O_S`-linear map
   `f^* : ω_B → ω_A` on the invariant differentials of A1.3 (pull back `Ω¹_{B/S}` along `f` and
   restrict along `e_A`, using `f ∘ e_A = e_B`), and dually `Lie(f) : Lie(A/S) → Lie(B/S)`. Then
   `id^* = id`, `(g ∘ f)^* = f^* ∘ g^*` and `(f + f′)^* = f^* + f′^*`: `Ω¹` of a fibre product is
   the sum of the two pulled-back `Ω¹`, so `ω_{B ×_S B} = ω_B ⊕ ω_B`, and
   `μ ∘ (id, 0) = μ ∘ (0, id) = id` forces `μ^*η = (η, η)`. These maps commute with the base-change
   identifications of A1.3. Hence `Lie(A/S)` is a left and `ω_A` a right `End_S(A)`-module,
   `O_S`-linearly, the duality `ω_A = Lie(A/S)^∨` satisfies `⟨f^*η, v⟩ = ⟨η, Lie(f)v⟩`, and `[n]`
   acts on both by `n`. An `O`-action makes `Lie(A/S)` a left `O ⊗_ℤ O_S`-module and `ω_A` a right
   `O`-module by `η · a = ι(a)^*η`, the convention of A4.7a; for commutative `O`, `ω_A` is an
   `O ⊗_ℤ O_S`-module. Over `Spec K`, `Lie(f)` corresponds through the field adapters to Tau
   Ceti's `AbelianVariety.tangentSpaceMap` on the Zariski tangent space at zero, which has the
   identity and composition laws `AbelianVariety.tangentSpaceMap_id` and
   `AbelianVariety.tangentSpaceMap_comp`; that comparison, additivity with the isomorphism
   `Ω¹_{X ×_S Y/S} ≅ pr₁^*Ω¹_{X/S} ⊕ pr₂^*Ω¹_{Y/S}` for `S`-schemes `X, Y` on which its route above
   rests, and the statements over a general base are part of this target.

All of this follows from the definitions with A0.1–A0.3, A1.1–A1.3 and A1.7; no source is
needed. The API is AbelianScheme.homGroup, AbelianScheme.endRing, AbelianScheme.mulBy_eq_intCast,
AbelianScheme.homBaseChange (the maps of `AbelianScheme.baseChangeFunctor` as group
homomorphisms; on endomorphisms Tau Ceti's `AbelianScheme.endBaseChange`) with
homBaseChange_injective, AbelianScheme.RingAction with RingAction.equivPointModules and
RingAction.baseChange, AbelianScheme.idealKernel with idealKernel_baseChange and
idealKernel_intCast, and AbelianScheme.invariantDifferentialAction.

*Needs:* A0.1, A0.2, A0.3, A1.1, A1.2, A1.3, A1.7; Mathlib `yonedaGrpFullyFaithful`; Tau Ceti
`GroupScheme/Kernel/Basic`, `CategoryTheory.CommGrp.instPreadditive`, `AbelianScheme.baseChangeFunctor`,
`AbelianScheme.endBaseChange`, `AbelianScheme.eq_of_baseChange_eq_on_connectedComponents`,
`AbelianScheme.injective_baseChange_map_of_field`,
`AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`, `AbelianScheme.identityIsTerminal`,
`AbelianScheme.prod`, `AbelianScheme.fieldEquivalence`, `AbelianVariety.tangentSpaceMap`,
`TauCeti.GroupScheme.torsion`, `TauCeti.GroupScheme.torsionBaseChangeIso`.

**Checks.**

- For the dimension-zero abelian scheme `S`, `End_S(S)` is the zero ring, every ring acts, and
  `A[𝔞] = S` for every `𝔞`.
- In this additive notation the Check of A3.2 reads `[m + n] = [m] + [n]`; the multiplicative Hom
  group writes the same identity as a product.
- For `S = Spec k ⊔ Spec k` and `A = E ⊔ E`, the endomorphism that is `0` on the first copy and
  the identity on the second vanishes after base change to the first copy `T`, which misses a
  component: the hypothesis of (3) cannot be dropped.
- For `E : y² = x³ − x` over `ℚ`, `End_ℚ(E) = ℤ`, while over `ℚ(i)` the automorphism
  `(x, y) ↦ (−x, iy)` appears: base change to a connected base is injective but not surjective.
- For `E = ℂ/ℤ[i]` with `ℤ[i]` acting by multiplication, `E[(1 + i)](ℂ) = {0, (1 + i)/2}` has
  order `2` and lies in `E[(2)](ℂ) = E[2](ℂ)` of order `4`; `i` acts on `Lie(E) = ℂ` by `i` and
  pulls `dz` back to `i dz`.
- For `O = M₂(ℤ)` acting on `E²` by matrices and the left ideal `𝔞 = O e₁₁`, `A[𝔞] = 0 × E`,
  which `e₁₂ + e₂₁` moves to `E × 0`: a left ideal gives a subgroup scheme that need not be
  `O`-stable.
- Over a base of characteristic `p` with `g > 0`, `[p]^* = p = 0` on `ω_A` although `[p] ≠ 0`, so
  the action on `ω_A` does not determine an endomorphism.

### A1.10 The isomorphism locus of a homomorphism

Prove isomorphismLocus. Let `A, B` be abelian schemes over a scheme `S` and `f : A → B` a homomorphism,
and let `U_f ⊆ S` be the set of points `s` at which the fibre `f_s : A_s → B_s` over the residue field
`κ(s)` is an isomorphism. (1) `U_f` is open, and `f` is an isomorphism over `U_f`: its base change along
every morphism `T → S` with image in `U_f` is an isomorphism. (2) `U_f` is also closed; so over a
connected base `f` is an isomorphism as soon as one fibre `f_s` is. No Noetherian hypothesis, no
reducedness and no equality of relative dimensions is assumed. The proof of (1): the kernel `K` of `f`
is a closed subgroup scheme of `A`, proper over `S`. The quasi-finite locus of `K → S` is open (Mathlib
`AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt`), so the set `U₀` of points over which `K` is
quasi-finite, the complement of the image of its closed complement under the proper `K → S`, is open,
and `K` is finite over `U₀` (Mathlib `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`).
Its algebra is a finite `O_(U₀)`-module split by the zero section, so by Nakayama's lemma the set
`U ⊆ U₀` where its fibre rank is `1` is open, and over `U` the zero section of `K` is an isomorphism;
there `f` is a proper monomorphism, hence a closed immersion (EGA IV₄, Corollaire 18.12.6, p. 182). On
the open `U′ ⊆ U` where the relative dimensions of `A` and `B` agree (A1.1), each `f_s` is a closed
immersion of smooth connected schemes of the same dimension, hence an isomorphism; conversely a point
with `f_s` an isomorphism has trivial `K_s` and equal dimensions, so it lies in `U′`, and `U′ = U_f`.
Over `U_f`, `f` is finite and of finite presentation and `A` is flat, so `f` is flat by the fibrewise
criterion (Tau Ceti `AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι`) and an isomorphism
(EGA IV₄, Corollaire 17.9.5, p. 80). The proof of (2): for `S` locally Noetherian, a specialisation
`s′ ⇝ s` with `s′ ∈ U_f` is realised by a morphism `Spec R → S` from a discrete valuation ring (Stacks,
Lemma 28.5.10, Tag 054F); over `Spec R` the inverse of `f` on the generic fibre extends to a
homomorphism (A1.8 (2)), and both composites are the identity by the uniqueness there, so `f_s` becomes
an isomorphism after a field extension and is one (Mathlib
`AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`). An open subset of
a locally Noetherian scheme that is stable under specialisation is closed: on a Noetherian affine open,
a point of its closure specialises the generic point of one of the finitely many irreducible components
of the open subset. A general base reduces to a Noetherian one by Noetherian approximation
(SchemeAndStackFoundations §0.9), `A`, `B` and `f` being of finite presentation and `U_f` the preimage of
the corresponding locus, since being an isomorphism on a fibre is insensitive to field extension. The
same locus is the set of points `s` over which the fibre of `B` lies in Tau Ceti's iso locus
`AlgebraicGeometry.Scheme.Hom.isoLocus` of the scheme morphism of `f`. `Suggested.lean` states (1) and
(2) as `AbelianScheme.isClopen_setOf_isIso_baseChange`. *Needs:* A1.1, A1.8; SchemeAndStackFoundations
§0.9; Mathlib `AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt`,
`AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`,
`AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι`, `AlgebraicGeometry.Scheme.Hom.isoLocus`.

**Checks.**

- For `f = id`, `U_f = S`.
- For `f = [n]` with `n ≠ ±1` on an abelian scheme of positive relative dimension, `U_f = ∅`; on the
  abelian scheme `S` of relative dimension `0`, `U_f = S` for every `n`, `n = p` included.
- On `S = Spec k ⊔ Spec k` with `A = B` an elliptic curve on the first copy and the identity scheme on
  the second, `[2]` has `U_f` the second copy: open and closed, neither empty nor `S`.
- Properness is needed for (2): multiplication by `p` on `𝔾_a` over `ℤ_(p)` is an isomorphism exactly
  on the generic fibre, an open set that is not closed.

### Examples

For `E/K` and `L = O(0)`: `[2]^*L ≅ L⁴` because `O(0)` is symmetric, while for the antisymmetric
rigidified class `O([a] − [−a])` one has `[2]^*` acting by `2`. On `E × E` with `L = O(0)`, the
sum–difference map pulls `L ⊠ L` back to `L² ⊠ L²`, not to a diagonal pullback.

### Dependencies

A0; JacobianChallenge Layer E; ModularCurves 1C, 1D, 2D; AlgebraicModuliForArithmeticGeometry Layers 1 and 7;
SchemeAndStackFoundations Layer 3, Layer 4; AlgebraicVectorBundles L0B.


## Layer A2: Duality, polarizations and ample classes

The dual is the identity component of the rigidified Picard sheaf, made a scheme by Raynaud's
theorem over any base. Polarizations are homomorphisms to the dual that are fibrewise of the form
`φ_L` for ample `L`; no global ample line bundle is chosen. The canonical graph bundle replaces
such a choice where a line bundle is needed, at the cost of the factor `2`. Normal-base
projectivity and the extension of a prescribed generic line bundle are separate, stronger
statements.

### A2.1 Raynaud's representability theorem

Prove raynaudRepresentability. Over any scheme `S`: (1) every abelian algebraic space over `S`
(a smooth proper group algebraic space with geometrically connected fibres) is a scheme, hence an
abelian scheme; (2) for an abelian scheme `A/S` the relative Picard sheaf `Pic_{A/S}` is represented
by a scheme locally of finite presentation over `S`, and `Pic⁰_{A/S}` by its smooth proper identity
component, of the same relative dimension as `A`; (3) every finite set of points of an abelian
scheme lying over an affine open of its base is contained in an affine open of the abelian scheme. No normality, reducedness, Noetherian
hypothesis or global polarization is assumed in these conclusions. The proof establishes
algebraic-space representability of `Pic` from A0.3 and noetherian approximation, then follows
Raynaud's reduction to finite-type bases: a polarization on a normal base generically, passage to
the normalization, and gluing along the conductor; scheme representability and the affine
neighbourhood property descend. The normal-base projectivity used here is only an intermediate step
(Faltings–Chai, Theorem I.1.9 and its proof, pp. 5–7). Faltings–Chai state (2) over an arbitrary
base and give the reduction; checking the identity-component hypotheses of
ComplexComparisonPartII C3.2f.2 `picardZeroCriterion`
over a non-Noetherian base through noetherian approximation is part of this target. A nonreduced
affine base and a disconnected base are both covered; nothing here says that an abelian scheme over
an arbitrary base is projective. *Needs:* A0.3, A1.1; SchemeAndStackFoundations
§1.14a (`artinBootstrap`), SchemeAndStackFoundations §1.8 (`isAlgebraicSpace_pullback`), SchemeAndStackFoundations
§§1.9 and 1.13 (proper and group algebraic spaces); AlgebraicModuliForArithmeticGeometry §7.6.1 (`relativePicardSheaf`);
ComplexComparisonPartII C3.2f.2 (`picardZeroCriterion`).

**Checks.**

- Over an affine nonreduced base the dual Picard component is a scheme, not merely an algebraic space.
- For `S′ = Spec k ⊔ Spec k`, finitely many points spanning both components of `E ⊔ E` lie in
  one affine open, formed as a disjoint union of affine neighbourhoods.
- For `S = Spec ℂ[u,v]/(uv)` and `A = E × S`, the points `(P,(1,0))` and `(Q,(0,1))`
  lie in the affine open `U × S`, where `U ⊆ E` is an affine open containing `P,Q`.
  The base is nonnormal and the two points lie over different components.

### A2.2 The dual abelian scheme and the Poincaré bundle

Define AbelianScheme.dual A, written `A^∨`, as the abelian scheme representing `Pic⁰_{A/S}`
(A2.1), the subsheaf of the rigidified Picard sheaf of A0.3 of classes lying fibrewise in the
identity component, together with AbelianScheme.poincare, the universal line bundle `P` on
`A ×_S A^∨` rigidified along `e_A × id` and along `id × e_{A^∨}`, the two rigidifications agreeing
at `(0, 0)`. A point of `A^∨` over `T` is a line bundle on `A_T`, algebraically trivial on fibres and
rigidified along zero, up to unique isomorphism (Olsson, §2.1.4, p. 298; Faltings–Chai I.1,
pp. 3–5; Kass §3, Theorems 5–7, pp. 5–6, for the field case). The API includes base change of the dual (`(A_T)^∨ ≅ (A^∨)_T` with the Poincaré data); AbelianScheme.dualMap
(a homomorphism `f : A → B` induces `f^∨ : B^∨ → A^∨` by pullback of rigidified line bundles, with
dualMap_id and dualMap_comp contravariant); AbelianScheme.bidual (evaluation on the Poincaré
bundle gives a group isomorphism `κ_A : A ≅ A^∨∨`, natural in `A`, with `f^∨∨ ∘ κ_A = κ_B ∘ f`);
duality of products (`(A ×_S B)^∨ ≅ A^∨ ×_S B^∨`, with Poincaré bundle the tensor product of the
two pullbacks); the field comparison (over `Spec K` this is the dual abelian variety of
JacobianChallenge Layer E, with its Poincaré bundle rigidified along both zero sections); the elliptic comparison (for an elliptic curve it
is ModularCurves §2.4's Picard dual, with self-duality compared by `λ_E^can = j_E ∘ [−1]`
and Poincaré pullback transported by `id × [−1]`).

Prove the comparison normalizedPoincare: two pairs `(B, Q)` of an abelian scheme and a doubly
rigidified line bundle on `A ×_S B` inducing an isomorphism `B ≅ A^∨` are canonically isomorphic;
evaluation biduality is compatible with arbitrary base change and products; biduality of abelian
schemes and Cartier biduality of finite flat groups are tracked separately, and after interchanging
the two factors the intrinsic Weil pairings of A3.5 are inverse to each other, not equal. The proof
uses the twofold rigidified universal property, fibrewise biduality from Layer E extended by A1.2,
and records the evaluation/Cartier sign for A3 (Faltings–Chai I.1, pp. 3–5; Conrad, *Polarizations*,
§1, pp. 1–5, and §3, p. 8). A line bundle pulled back from the base is excluded by the two
rigidifications. *Needs:* A0.2, A0.3, A1.2, A2.1; JacobianChallenge Layer E; ModularCurves §2.4.

**Checks.**

- The dual of the dimension-zero abelian scheme `S` is `S`, and its
  Poincaré bundle is `O_S` with the identity rigidifications.
- Over `Spec K` the dual is the dual abelian variety of JacobianChallenge
  Layer E, with its doubly rigidified Poincaré bundle; a definition by all of `Pic_{A/S}` instead of `Pic⁰` would contain the
  Néron–Severi components and fail this.
- For a product, `(E × E′)^∨ ≅ E^∨ × E′^∨`, and the Poincaré bundle is the exterior
  tensor product of the two; a definition without rigidification would differ by a base line bundle.
- For `E` elliptic, `a ↦ O([−a] − [0])` identifies `E` with `E^∨`, and
  the pullback of `P` along `id × (that map)` restricted to `E × {a}` is `t_a^*O(0) ⊗ O(0)^{-1}`.
- Over `ℂ`, for a nonzero point `a` of order three, `O([−a] − [0])` and
  `O([a] − [0])` are different classes, testing the inversion in the elliptic comparison.

### A2.3 The Mumford map and biextension identities

Prove mumfordMap. For `π : A → S` and any line bundle `L` on `A`, define `φ_L : A → A^∨` by the
rigidified class of
`t_a^*L_T ⊗ L_T^{-1} ⊗ π_T^*(a^*L_T)^{-1} ⊗ π_T^*(e_T^*L_T)`
for a point `a : T → A`. The bundle `m^*L ⊗ p₁^*L^{-1} ⊗ p₂^*L^{-1} ⊗ π²^*e^*L` on `A ×_S A` is doubly
rigidified and is `(id × φ_L)^*P`. By the cube theorem `φ_L` is a symmetric homomorphism
(`φ_L^∨ ∘ κ_A = φ_L`), and `φ_{L⊗M} = φ_L + φ_M`, `φ_{t_a^*L} = φ_L`, `φ_{π^*N} = 0`,
`φ_{f^*L} = f^∨ ∘ φ_L ∘ f` for a homomorphism `f`. These are identities of morphisms of sheaves,
compatible with base change, and the associated correspondence is additive in each variable
(Faltings–Chai I.1, pp. 3–4; Conrad, *Polarizations*, Example 2.2, pp. 6–7). On `E`,
`φ_{O(d·0)}(a) = O([−da] − [0])`, which is `[d]` under the positive self-duality of A0.2, and a line
bundle pulled back from a nontrivial element of `Pic(S)` has `φ = 0`. *Needs:* A1.5, A2.2.

**Checks.**

- On an elliptic curve, `φ_{O(0)}` sends `a` to `O([−a] − [0])`; using `[a]` instead
  changes the sign of the principal self-duality.
- A bundle `π^*N` pulled back from the base gives `φ = 0`, even when `N` is nontrivial;
  the two base-line correction factors cancel in the normalized class.
- For a product of elliptic curves with degrees `1` and `2` on the two factors, the
  Mumford map is the diagonal map `[1] × [2]` under the positive self-dualities, so it
  has kernel rank `4` and is different from either scalar `[1]` or scalar `[2]`.

### A2.4 Ample cohomology, Riemann–Roch and the degree of `φ_L`

Prove ampleCohomologyAndDegree. For an ample line bundle `L` on an abelian variety of dimension
`g`: `H^i(A, L) = 0` for `i > 0`, `h⁰(A, L) = χ(L) > 0`, `χ(L) = c₁(L)^g / g!` and
`deg φ_L = χ(L)²`. The last two formulas hold for every `L`, with `deg φ_L = 0` when `φ_L` is not an
isogeny. For a relatively ample `L` on `A/S`, `π_*L` is locally free, commutes with arbitrary base
change and has fibre rank `h⁰(L_s)`, and the higher direct images vanish. For an isogeny `f : B → A`,
`h⁰(B, f^*L) = deg(f) · h⁰(A, L)`. For `g = 0` every rank and degree here is one. The proof
trivializes the tangent bundle by translation (A1.3), so the Todd class is one and
Hirzebruch–Riemann–Roch gives `χ(L) = c₁(L)^g/g!`; ample vanishing uses multiplication pullback
with a multiplier prime to the characteristic, its trace, and Serre vanishing; the degree formula
`deg φ_L = χ(L)²` uses the Mumford bundle `Q = (id × φ_L)^*P` on `A × A`.
Rigidify `L` at zero and put `M = L ⊗ [−1]^*L` and `t(x, y) = (x + y, x − y)`.
The cube and symmetric biextension identities (A1.5, A2.3) give
`t^*Q ≅ M ⊠ M^{-1}`; the numerical identity `[−1]^*L ≡ L` and HRR give
`χ(M) = 2^g χ(L)` and `χ(M^{-1}) = (−1)^g χ(M)`.
The field multiplication theorem of JacobianChallenge Layer E gives
`deg t = deg [2]_A = 2^{2g}`, including characteristic `2` (Milne 2022, Theorem 8.2, pp. 13–14).
HRR and the intersection projection formula give `χ(t^*Q) = 2^{2g} χ(Q)`, while Künneth gives
`χ(t^*Q) = (−1)^g 2^{2g} χ(L)²`; hence `χ(Q) = (−1)^g χ(L)²`.
For the other computation use proper Chow pushforward for `f = id × φ_L` and HRR:
`f_*[A × A] = deg(φ_L) [A × A^∨]` if `φ_L` is an isogeny, counting inseparable length,
and it is zero otherwise because the image has dimension less than `2g`.
The intersection projection formula and `χ(P) = (−1)^g` thus give
`χ(Q) = (−1)^g deg φ_L` with the extended degree convention in both cases.
The family statements use coherent base change and the projection formula
(Milne 2022, Theorem 13.3 and Exercise 13.4, p. 25; Faltings–Chai I.1.6, p. 4; Conrad–Feng, Theorem 7.2.1, p. 63, for
`χ(P) = (−1)^g`, and Lemma 7.5.2, pp. 71–72, for the numerical identity;
§7.6, pp. 76–77, refers to Mumford §16 for the degree formula). For every integer `d`, `O(d·0)` on an elliptic curve has
`χ = d` and `deg φ = d²`; for `d > 0`, it has `h⁰ = d`.
On `E²` with the product of degrees `1` and `2`, `h⁰ = 2`, the top self-intersection is `4`, and
`deg φ_L = 4`: `φ_L` is a polarization of degree `d = 2` in the sense of A2.5. *Needs:* A1.3, A1.5,
A2.3; JacobianChallenge Layer E; SchemeAndStackFoundations §5.8 (`grothendieck_riemann_roch`),
SchemeAndStackFoundations §5.2 (proper Chow pushforward and projection formula), SchemeAndStackFoundations §5.3 (`Chow.c1`);
AlgebraicModuliForArithmeticGeometry Layer 1; EnhancedDerivedSheaves E1.9 (`perfect_proper_pushforward`).

**Checks.**

- On an elliptic curve, `O(0)` has `h⁰ = χ = 1` and its Mumford map has degree one.
- At `d = 0`, `O(d·0) = O_E` has `H⁰(E, O_E) = k`, hence `h⁰ = 1`, while `χ = 0` and
  the zero Mumford map has extended degree zero.
- For `d < 0`, `O(d·0)` has no nonzero section, so `h⁰ = 0`, while `χ = d` and `deg φ = d²`.
- For `L = O_E(0)`, the shear `s(x, y) = (x, x + y)` gives
  `s^*Q ≅ p₁^*O_E(2·0) ⊗ Q`, with nontrivial mixed factor `Q`; the sum–difference map instead gives
  `t^*Q ≅ O_E(2·0) ⊠ O_E(−2·0)`, so `χ(t^*Q) = −4` and `χ(Q) = −1`.
- For `L = O_A` with `g > 0`, `φ_L = 0` and `id × φ_L` has positive-dimensional fibres;
  its top-cycle pushforward and `χ(Q) = χ(O_{A × A})` are both zero.
- In characteristic `2`, `t` still has degree `2^{2g}` as a finite flat map, even when its
  geometric kernel has fewer points; the calculation uses length and rational Chow classes.

### A2.5 Polarizations

Define Polarization A for an abelian scheme `A/S` as a homomorphism `λ : A → A^∨` such that for
every geometric point `s̄` of `S` the fibre `λ_{s̄}` equals `φ_L` for an ample line bundle `L` on
`A_{s̄}`. Its degree is the locally constant function `s ↦ d(s) ≥ 1`, where the kernel of `λ_s` has rank
`d(s)²` and A2.4 gives `h⁰(L_s) = d(s)`. The numerical degree-`d` predicate means that this
function is constant with value `d`, equivalently `λ` is finite locally free of constant rank
`d²`. This is Olsson's convention, while Milne uses the isogeny degree `d(s)²`. A polarization
is principal when its degree function is identically one. An isomorphism `(A, λ) → (B, μ)` is an
isomorphism `f : A → B` with `f^∨ ∘ μ ∘ f = λ`. The polarization is the datum `λ`; a representing line
bundle exists only locally (A2.6) (Olsson, §§2.1.1–2.1.7, pp. 297–299; Milne, *Abelian varieties*
(course notes, version 2.00, 2008), §11, p. 53; Faltings–Chai I.1.6, p. 4). The API is
Polarization.toHom; Polarization.symmetric (`λ^∨ ∘ κ_A = λ`); Polarization.isogeny (`λ` is finite locally free
and surjective, fibrewise by A2.4); Polarization.degree (the kernel is finite locally
free with fibre rank `d(s)²`, defining the locally constant degree function); Polarization.ofAmple (a relatively ample `L` gives the polarization `φ_L`);
Polarization.baseChange (pullback preserves polarizations and degrees);
Polarization.isoCriterion (the dual-conjugation equation characterizes isomorphisms);
Polarization.principal_iff (principal iff `λ` is an isomorphism); Polarization.field (over a
field this is JacobianChallenge Layer E's polarization). *Needs:* A2.2, A2.3, A2.4;
JacobianChallenge Layer E.

**Checks.**

- On the identity abelian scheme over a nonempty base, the unique
  polarization has `d = 1`, and no degree `d > 1` occurs. On the empty base the constant-rank
  predicate holds vacuously for every `d ≥ 1`; it determines no unique numerical degree.
- On an elliptic curve, `O(m·0)` with `m ≥ 1` induces `[m]` under the
  positive self-duality; its kernel has rank `m²` and its degree is `d = m`.
- On an elliptic curve the map induced by `O(−0)` is the
  symmetric homomorphism `[−1]` but not a polarization; symmetry alone does not define one.
- The zero homomorphism `A → A^∨` of a positive-dimensional `A` is
  symmetric and equals `φ_{O_A}`, but `O_A` is not ample, so it is not a polarization.

### A2.6 Representatives and the graph bundle

Prove polarizationRepresentatives. (1) For a polarization `λ` of `A/S`, the rigidified line
bundles `L` with `φ_L = λ` form a torsor under the smooth group scheme `A^∨`, so representatives
exist étale locally on every `S` (Faltings–Chai I.1.6). The symmetric representatives form a torsor
under `A^∨[2]`, trivial fppf locally and étale locally when `2` is invertible on `S`.
Two representatives differ by a section of `A^∨`, which is a translate globally only
when that section lies in `λ(A(S))`, and fppf locally always. (2) Over an Artin local base, a
representative on the closed fibre lifts together with a lift of the polarization. The proof uses
the kernel of `L ↦ φ_L` (A2.3) and descent of the torsor; symmetry is the fixed locus of inversion,
whose ambiguity is `2`-torsion (Olsson, Lemmas 2.1.8 and 2.1.9 with their proofs, pp. 299–301, and
Remark 2.1.6, p. 299, where the global-translation claim must be read locally; Oort, *Finite group
schemes, local moduli for abelian varieties, and lifting problems*, Lemma 2.3.2 and its proof,
pp. 282–284; Faltings–Chai I.1.6 and the following discussion, p. 4). In characteristic `2` the
torsor of symmetric representatives may be non-étale. *Needs:* A2.3, A2.5.

Define Polarization.graphBundle λ, written `M`, as `(id, λ)^*P`, rigidified along zero by the
Poincaré rigidifications. Prove graphBundle_spec: `M` is symmetric and relatively ample with
`φ_M = 2λ`; if `λ = φ_L` then `M ≅ [2]^*L ⊗ L^{-2}` up to the base normalization of A1.5, so its
Néron–Severi class is `2[L]`, and `M ≅ L²` when `L` is symmetric; `M³` is relatively very ample; for
`r ≥ 1`, `π_*(M^{3r})` is locally free with fibre rank `d(s)(6r)^{g(s)}`, commutes with arbitrary
base change and has no higher direct images. The single rank `d(6r)^g` and Hilbert polynomial
`P(t) = d(6t)^g` assume constant relative dimension `g` and constant polarization degree `d`. The
graph bundle needs no inversion of `2` and no chosen representative. The proof computes the Mumford
map of the graph by A1.5, uses A2.4 for the fibrewise section rank (`χ(M_s^{3r}) = (3r)^{g(s)} · 2^{g(s)} · d(s)`), and the
classical theorem that the cube of an ample line bundle on an abelian variety is very ample.
Over arbitrary `S`, apply EnhancedDerivedSheaves E1.9 `perfect_proper_pushforward` to the proper,
smooth, finitely presented `π`, with perfect coefficient `M^{3r}` and target-flat coefficient
`O_A`. Its perfect pushforward commutes with arbitrary base change; fibrewise vanishing makes it
locally free in degree zero. For `r = 1`, fibrewise generation makes evaluation surjective,
and the induced proper map to `P_S(π_*M³)` is a closed immersion since every fibre map is one.
Thus no Noetherian hypothesis is needed (Stacks, Lemma 36.30.1, tag 0A1H;
Olsson, §2.1.4, pp. 298–299, and proof of
Theorem 2.1.11, p. 302; Conrad, *Polarizations*, Example 2.2, p. 6, and the discussion of the `Pic⁰`
kernel, p. 8; Milne 2008, §6, pp. 30–31, states the very ampleness of the cube and refers to Mumford
for its proof, which is part of this target). The API is graphBundle_baseChange,
mumfordMap_graphBundle, graphBundle_eq_of_mumford, cubicVeryAmple, sectionRank and
hilbertPolynomial. *Needs:* A2.3, A2.4, A2.5; AlgebraicModuliForArithmeticGeometry Layer 1
(`relativeVeryAmple`); EnhancedDerivedSheaves E1.9 (`perfect_proper_pushforward`).

**Checks.**

- For the principal polarization of an elliptic curve, `M` has degree
  `2`, `M³` has degree `6` and `h⁰(M³) = 6`; a definition with `φ_M = λ` would give degree `1`.
- For `g = 0` and `d = 1`, `M³` is trivial and its pushforward has rank one.
- For `g = 1` and `d = 2` the rank of `π_*(M³)` is `12`, not `6` and
  not `24`, while the kernel of `λ` has rank `4`.
- For `S = Spec ℂ ⊔ Spec ℂ`, `A = E ⊔ E` with polarizations `λ₀` and `2λ₀`, the degree
  function takes values `1, 2` and `π_*M³` has ranks `6, 12` on the two components.
- Over a field of characteristic `2` the graph bundle of a principal
  polarization is defined, and representatives exist étale locally, although the torsor of
  symmetric representatives can be non-étale.
- For `S = Spec ℂ[t₁,t₂,…]` and the constant principally polarized elliptic curve `E × S`,
  the cubic graph bundle gives a closed immersion into `P⁵_S`; its pushforward is free of rank
  `6`, with higher direct images zero after every base change, although `S` is not Noetherian.

### A2.7 Positivity of ample intersection numbers

Prove ampleIntersectionPositive: for `X` proper over a field `k`, a closed subscheme `Z ⊆ X` of
dimension `d`, and ample line bundles `L₁, …, L_d` on `X`, the intersection number
`(L₁ ⋯ L_d · Z)` is positive. In particular, on a projective variety of dimension `g` with `D` ample,
`(D^{g−1} · E) > 0` for every nonzero effective Cartier divisor `E`, and a line bundle whose degree on
every curve is the limit of positive degrees of ample `ℚ`-classes is nef. The proof is by induction on
`d`, cutting by an effective divisor of a power of `L_d` (Stacks, Lemma 33.45.9, tag 0BEV). This is
the positivity input for A2.9 and for Rosati positivity in A6. *Needs:* SchemeAndStackFoundations
§5.3 (`Chow.c1`), SchemeAndStackFoundations §5.6 (intersection products), SchemeAndStackFoundations §5.2 (proper pushforward).

### A2.8 Projective presentations over normal bases

Prove projectivePresentation. (1) An abelian scheme over a Noetherian normal base is projective.
(2) Over a regular integral base, a symmetric ample line bundle on the generic fibre has a positive
tensor power that extends to a symmetric rigidified relatively ample line bundle. (3) Over a smooth
projective curve the total space is then absolutely projective; after tensoring with a sufficiently
ample line bundle from the base and passing to a power, one obtains a projective presentation over
`S`. (4) On each fibre over a field, `L^n` is very ample for `n ≥ 3` and its complete linear system is
projectively normal for `n ≥ 3`; the uniform choice `n ≥ 4` is the interface used by height
applications. The proof uses the normal-base polarization extension in Raynaud's argument (A2.1),
symmetrizes and rigidifies; very ampleness and multiplication of sections for powers of ample line
bundles give the fibre embeddings, promoted by coherent base change; adding an ample base line gives
absolute ampleness (Faltings–Chai I.1.10(a), p. 7, for (1); Gao–Habegger, §2.2, pp. 10–11, and
Appendix C, pp. 58–59 (arXiv v3), for the use of projective normality, which they assume). The
section-multiplication proof of projective normality and the extension of a prescribed generic line
bundle are not proved in these sources and are part of this target. The graph bundle of a global
polarization (A2.6) gives an alternative canonical projective presentation; without a global
polarization the normality hypothesis is kept, and no projectivity is asserted over arbitrary
non-normal bases. *Needs:* A1.5, A2.1, A2.4, A2.6; AlgebraicModuliForArithmeticGeometry Layer 1.

### A2.9 Normalized symmetric line bundles over curves are nef

Prove nefNormalizedLines. Let `S` be a smooth projective integral curve over a field and `A/S` an
abelian scheme. A symmetric rigidified relatively ample line bundle `L` is nef on the total space
`A`. For another symmetric rigidified line bundle `L′`, some integer `a > 0` makes `aL − L′` nef.
Moreover `L` restricts to a torsion class on every torsion multisection. The conclusions concern the
normalized `L`: tensoring with a line bundle of negative degree from `S` destroys nefness. The proof
chooses an ample line `N` on `S` with `L + π^*N` ample (A2.8), pulls back by `[n]` and divides by `n²`
(A1.5): the ample classes `L + n^{-2}π^*N` converge to `L`, which is therefore nef by A2.7; the same
argument applies to `aL − L′` once it is relatively ample, symmetric and rigidified; torsion
restrictions are A1.7 (Xie–Yuan, Lemma 4.1(2)–(4) and its proof, p. 20). The normalized `L` has degree
`0` on the zero section, and a negative base twist fails the conclusion already for a constant
elliptic family. *Needs:* A1.5, A1.7, A2.7, A2.8; SchemeAndStackFoundations Layer 5.

### A2.10 The Néron–Severi group

Define AbelianNS A for an abelian variety `A` over a field `K` as `Pic(A)/Pic⁰(A)`, where `Pic⁰(A)`
is the group of `K`-line-bundle classes algebraically equivalent to zero, equivalently the kernel of
`L ↦ φ_L` (A2.3). Define AbelianNS.tensorQ A = AbelianNS A ⊗ ℚ, its real analogue, the ample cone
(the positive real cone spanned by ample classes), and the geometric Picard number
AbelianNS.picardNumber A, which is `dim_ℚ NS(A_{K̄})_ℚ`, independent of the algebraic closure. The group
`NS(A_{K̄})` is distinct from `NS(A)` and from `NS(A_{K̄})^{Gal}`; the rank of `NS(A)` is a different
arithmetic invariant from `ρ(A)`. Finite generation is a theorem (A6.16), not part of the definition
(Milne 2022, Corollary 12.8 and its Mumford-map argument, p. 22; Conrad, *Polarizations*, the `Pic⁰`
kernel and descent obstruction, p. 8; Lipnowski–Tsimerman §4.2, pp. 17–18). The API is
AbelianNS.mk (the class of a line bundle), AbelianNS.eq_iff (two classes agree iff the quotient
line bundle is in `Pic⁰`), AbelianNS.toSymmetricHom (the injective Mumford map into the symmetric
homomorphisms `A → A^∨`), AbelianNS.pullback (contravariant, with identity, composition and
`[n]^* = n²` on classes), AbelianNS.tensorQ, AbelianNS.picardNumber (invariant under extension of
algebraically closed fields) and AbelianNS.ext (equality is algebraic equivalence of
representatives). *Needs:* A2.3; AlgebraicModuliForArithmeticGeometry §7.6.1 (`relativePicardSheaf`); JacobianChallenge
Layer E.

**Checks.**

- Over an algebraically closed field `NS(E) ≅ ℤ` by degree, with
  `O(0) ↦ 1`.
- For `L ∈ Pic⁰(A)`, both its class and `φ_L` vanish; a base-normalized
  Poincaré line from `A^∨(K)` has class zero.
- On `E` with `O(0)`, `[2]^*` acts on `NS` by `4`, not `2`.
- A Galois-fixed class of `NS(A_{K̄})` need not come from a line bundle
  over `K`; identifying `NS(A)` with `NS(A_{K̄})^{Gal}` is not a theorem without a descent statement.
- The zero-dimensional abelian variety has `NS = 0` and `ρ = 0`.
- Every elliptic curve over an algebraically closed field has
  `ρ = 1`.
- In characteristic zero, if `End(E_{K̄}) = ℤ`, then `ρ(E × E) = 3`
  (the two factor classes and the diagonal), not `2`.

### A2.11 The duality locus

Prove dualityLocus. Let `A, B` be abelian schemes over a scheme `S` and `P` a line bundle on `A ×_S B`
whose restrictions to `A ×_S 0` and to `0 ×_S B` are trivial, for instance one whose class is
biadditive; rigidify it along both zero sections, the two trivialisations agreeing at `(0, 0)`. The
classifying morphism `c_P : B → A^∨`, `b ↦ P|_(A × b)`, is a homomorphism. The set of `s ∈ S` at which
`(c_P)_s : B_s → (A_s)^∨` is an isomorphism is open and closed, and `c_P` is an isomorphism over it. The
proof: through its rigidification along `0 ×_S B`, `P` is a point over `B` of the rigidified Picard
sheaf of `A` (A0.3 (2)) sending `0` to `0`; the fibres of `B` are connected, so it lies fibrewise in the
identity component and defines `c_P : B → A^∨` (A2.2); `c_P` preserves the zero sections, hence is a
homomorphism (A1.2 (1)); its formation commutes with base change (A2.2), so A1.10 applies to it. *Needs:*
A0.3, A1.2, A1.10, A2.2.

**Checks.**

- For `B = A^∨` and the Poincaré bundle, `c_P` is the identity and the locus is `S`.
- For `P` trivial and `A` of positive relative dimension, `c_P = 0` and the locus is empty.
- For an elliptic curve `E` over `ℤ_(p)`, `B = E` and `P` the pullback of the Poincaré bundle along
  `1 × (λ ∘ [p])`, `λ` the positive self-duality, `c_P = λ ∘ [p]`, of degree `p²` on both fibres, so the
  locus is empty, while `P` itself has biadditive class.

### A2.12 Biextensions by the multiplicative group

Define Biextension X Y for commutative group schemes `X, Y` over a scheme `S`: a line bundle `L` on
`X ×_S Y` with isomorphisms `L_(x+x′, y) ≅ L_(x, y) ⊗ L_(x′, y)` and `L_(x, y+y′) ≅ L_(x, y) ⊗ L_(x, y′)`
of line bundles over the points `(x, x′, y)` of `X ×_S X ×_S Y` and `(x, y, y′)` of `X ×_S Y ×_S Y` (the
two partial composition laws), each associative and commutative, compatible with each other (the two
ways of decomposing `L_(x+x′, y+y′)` agree), and trivialised on the axes compatibly with the laws
(SGA 7 I, Exposé VII, for biextensions of sheaves of groups by a group). A morphism of biextensions
of `(X, Y)` is an isomorphism of line bundles respecting both laws. Biextensions pull back along pairs
of homomorphisms, commute with base change, and are exchanged by `X ×_S Y ≅ Y ×_S X`. For an `S`-point
`x` of `X`, the `𝔾_m`-torsor of frames of the restriction of `L` to `x × Y`, `𝔾_m` acting by scaling,
with the group law given by the second partial law, is a commutative extension `1 → 𝔾_m → E_x → Y → 0`,
the row extension at `x`.

Prove biextensionCalculus. (1) For abelian schemes `X, Y` over any `S`, a line bundle `L` on `X ×_S Y`
that is trivial on the axes and whose additivity bundles `(m × 1)^*L ⊗ p₁₃^*L^(−1) ⊗ p₂₃^*L^(−1)` on
`X ×_S X ×_S Y` and `(1 × m)^*L ⊗ p₁₂^*L^(−1) ⊗ p₁₃^*L^(−1)` on `X ×_S Y ×_S Y` are trivial carries
exactly one biextension structure with a given unit at the origin (a frame of `L` at `(0, 0)`, which the
trivialisations of the structure on the axes are to give there); the morphisms between two
biextensions of `(X, Y)` are the isomorphisms of their line bundles that respect the units at the
origin, and there is at most one; so for biextensions `B` of `(X, Y)` and `C` of `(X′, Y′)` with `X` and
`Y′` abelian schemes and homomorphisms `f : X → X′`, `g : Y′ → Y`, a morphism `(1 × g)^*B → (f × 1)^*C`
exists exactly when the classes agree, `(1 × g)^*[B] = (f × 1)^*[C]`. The Mumford bundle of A2.3 and
the Poincaré bundle of A2.2 are biextensions. (2) Row operations: a morphism `(1 × g)^*B ≅ (f × 1)^*C`
identifies the row extension of `C` at `f x`, an extension of `Y′`, with the pullback along `g` of the
row extension of `B` at `x`; the Baer sum of the row extensions at `x` and `x′` is the row extension at `x + x′`, through the
first law; the row extension at `0` is split by the unit of the first law, and when `Hom(Y, 𝔾_m) = 0`
this is its only splitting. (3) Lifting criterion: a point `y : T → Y` lifts to the row extension at
`x` exactly when the line bundle `L_(x, y)` on `T` is trivial. The proof of (1): a structure is a
trivialisation of each additivity bundle, normalised at the origin; units on `X ×_S X ×_S Y` and on
`X ×_S Y ×_S Y` come from `S` (A0.3 (1), for these abelian schemes), so such a trivialisation is unique,
and associativity, commutativity and compatibility hold, each being an identity between two
trivialisations of one line bundle that agree at the origin; an isomorphism of line bundles respecting
the units at the origin respects the laws for the same reason, and two such differ by a unit of
`X ×_S Y` equal to `1` at the origin, hence by `1`. The Mumford bundle satisfies the identities of A2.3,
and the additivity bundles of the Poincaré bundle are trivial by A2.2 and A2.3. (2) and (3) are the
definitions of extensions, Baer sums and splittings read through the laws, with the torsors of
SchemeAndStackFoundations §1.15; a second splitting at `0` differs from the first by a homomorphism
`Y → 𝔾_m`. *Needs:* A0.3, A1.1, A1.2, A2.2, A2.3; SchemeAndStackFoundations §1.15.

**Checks.**

- The trivial line bundle with the identity laws is a biextension of every `(X, Y)`, whose row
  extensions are all the split `𝔾_m × Y`.
- On `E × E`, `E` an elliptic curve with origin `0`, the Mumford bundle
  `m^*O(0) ⊗ p₁^*O(0)^(−1) ⊗ p₂^*O(0)^(−1)` is a biextension, the pullback of the Poincaré biextension
  along `1 × φ_(O(0))` (A2.3).
- Abelian schemes are needed in (1): for the constant groups `X = Y = ℤ` over `S`, every unit `u` of
  `Γ(S, O_S)` gives the automorphism `(m, n) ↦ u^(mn)` of the trivial biextension, equal to `1` at the
  origin, so morphisms are not unique when `S` has units other than `1`.
- The uniqueness of the splitting needs `Hom(Y, 𝔾_m) = 0`: for `Y = 𝔾_m` and the trivial biextension,
  the splittings of the row extension at `0` are `y ↦ (y^a, y)`, one for each `a ∈ ℤ`.

### Examples

For `E` elliptic with the principal polarization `λ` and every integer `d`:
`φ_{O(d·0)} = [d] ∘ λ`, `χ(O(d·0)) = d` and `deg φ = d²`.
For `d > 0`, `h⁰(O(d·0)) = d`; at `d = 0` it is `1`, and for `d < 0` it is `0`.
The graph bundle of `λ` is `O(2·0)` up to translation by a `2`-torsion point. For
`A = E × E′` with the product polarization, `(A)^∨ = E^∨ × E′^∨` and the product polarization is
principal. For a type-`(1, 2)` polarization of an abelian surface, `deg λ = 4` and `h⁰(L) = 2`.

### Dependencies

A0, A1; JacobianChallenge Layer E; ModularCurves §2.4; AlgebraicModuliForArithmeticGeometry Layers 1 and 7;
SchemeAndStackFoundations Layer 1, Layer 5; ComplexComparisonPartII C3.2f.2.


## Layer A3: Isogenies, finite-flat quotients, torsion and pairings

Degrees and kernels are scheme-theoretic throughout. The quotient of an abelian scheme by a
finite locally free subgroup is first an fppf algebraic-space quotient and then a scheme by A2.1;
it is not the quotient of an affine group. Dual kernels use Cartier duality; self-pairings induced
by a polarization are perfect only under the stated condition on its degree; descent along a theta
group needs a chosen splitting, not only an isotropic subgroup.

### A3.1 Isogenies over a base

Define `IsAbelianIsogeny f` for a homomorphism `f : A → B` of abelian schemes over `S`: the scheme
morphism of `f` is finite, flat and surjective. On an `Over S` morphism the light
predicate records `IsMonHom f` as well as those three properties; it is then of finite presentation, both schemes
being of finite presentation over `S`. Over an affine base `S = Spec R` this is the condition of
Tau Ceti's `TauCeti.GroupScheme.IsIsogeny`, which is stated for group schemes over `Spec R`; the
target here is the same condition over an arbitrary base. Its kernel `ker f`
(the scheme-theoretic kernel, Tau Ceti's group-scheme kernel) is then finite locally free, `f` is an
fppf torsor under `ker f`, and the rank of `f` (Mathlib `Scheme.Hom.finrank`) equals the rank of
`ker f` and is locally constant (Faltings–Chai I.1, p. 5). The API is IsAbelianIsogeny.kernel (the
finite locally free kernel with its closed immersion); IsAbelianIsogeny.quotient (for a
homomorphism `g : A → C`, `g` factors uniquely through `f` iff it kills `ker f`; this is A3.3);
IsAbelianIsogeny.baseChange; multiplicativity of ranks under composition; and
the field comparison (over `Spec K` it is equivalent to Tau Ceti's `IsIsogeny`, finite and
surjective: surjectiveHom_flat below supplies flatness). The
proof uses that a finite locally free surjection is an fppf cover; translation identifies
`A ×_B A` with `A × ker f`. *Needs:* A0.1, A1.2; Tau Ceti `IsIsogeny`, `GroupScheme.IsIsogeny`, `GroupScheme/Kernel/Basic`
; SchemeAndStackFoundations §1.15 (torsors).

**Checks.**

- The identity has kernel zero and rank one.
- Translation by a nonzero section is an isomorphism of schemes but does not preserve
  zero and fails `IsMonHom`, so it is excluded from `IsAbelianIsogeny`.
- On an elliptic curve, `[2]` on an elliptic curve over any base has rank `4`.
- The closed immersion `E → E × E`, `x ↦ (x, 0)`, is a homomorphism but
  not an isogeny (not surjective).
- `[p]` on a supersingular elliptic curve in characteristic `p` has
  rank `p²` although its kernel has a single geometric point; a definition by point counts fails.

Prove **surjectiveHom_flat**: every surjective homomorphism `f : A → B` of abelian varieties
over a field `K` is faithfully flat, with no equal-dimension hypothesis. After extension to `K̄`,
apply SchemeAndStackFoundations §4.12 `generic_flatness` to the finite-type morphism `f_{K̄}`
with integral target `B_{K̄}` and sheaf `O_{A_{K̄}}` (Stacks, Proposition 29.28.1, tag 052A).
This gives a nonempty open `U ⊆ B_{K̄}` over which the morphism is flat. Fix `u ∈ U(K̄)`;
for every `b ∈ B(K̄)` choose `a ∈ A(K̄)` with `f(a) = b − u`. The identity
`f ∘ t_a = t_{f(a)} ∘ f` transports flatness to `t_{b−u}(U)`. These opens contain every
closed point, hence cover the finite-type `K̄`-scheme `B_{K̄}`. Descend flatness along the
faithfully flat field extension (Stacks, Lemma 35.23.17, tag 02L2), using Mathlib's
`Module.Flat.of_flat_tensorProduct` on affine charts: if `T` is a faithfully flat `R`-algebra
and `T ⊗_R M` is flat over `T`, then `M` is flat over `R`. Surjectivity then gives
faithful flatness. *Needs:* A0.1; SchemeAndStackFoundations §4.12
(`generic_flatness`); Mathlib flatness and `Module.Flat.of_flat_tensorProduct`.

**Checks.**

- For an elliptic curve `E/K`, the projection `E × E → E` is faithfully flat with kernel
  `0 × E`, of dimension one; it is not finite and is not an isogeny.
- In characteristic `p`, `[p]` on a supersingular elliptic curve is faithfully flat although
  its kernel is nonreduced; faithful flatness does not imply a smooth kernel.
- The identity is faithfully flat, including on the dimension-zero abelian variety `Spec K`.

### A3.2 Multiplication maps and prime-to-characteristic torsion density

Prove multiplicationAndDensity. Let `A/S` have relative dimension `g`. (1) For `n ≠ 0`, `[n]` is
finite locally free of rank `|n|^{2g}`, hence an isogeny; it is étale exactly over the locus where `n`
is invertible, on positive-dimensional components; on a dimension-zero component it is the identity.
`A[n] = ker [n]` is finite locally free of rank `|n|^{2g}`, finite étale where `n` is invertible, and its
formation commutes with arbitrary base change. (2) Over an algebraically closed field, the union of
the `n`-torsion points for `n` invertible in the field is Zariski dense in `A`. The proof of (1)
reduces to the fibres. There `[n]` is finite because `[n]^*L ≅ L^{n²}` is ample for a symmetric ample
`L` (A1.5), and `deg [n] · h⁰(L) = h⁰([n]^*L) = h⁰(L^{n²}) = n^{2g} h⁰(L)` by A2.4; fibrewise flatness
then gives finite local freeness; étaleness is the differential `n` on `Lie(A)`. For (2), the
closure of the torsion is a subgroup whose identity component `B` would have dimension `b < g`;
boundedly many components would then contain the `ℓ^{2gr}` points of `A[ℓ^r]`, while each meets
`A[ℓ^r]` in at most `ℓ^{2br}` points (Milne 2022, Proposition 20.7, p. 44, and §8, Theorem 8.2 and
its proof, pp. 13–14; Kass, Corollary 1, p. 3; Xie–Yuan §1.1, p. 3, and §5.3, p. 27). `[p]` is not
étale on a positive-dimensional fibre in characteristic `p`; on the zero-dimensional object `[p]` is
étale even in characteristic `p`. `Suggested.lean` states the isogeny and rank conclusions of (1)
as `AbelianScheme.mulBy_isAbelianIsogeny` and (2) as `OverField.dense_primeToChar_torsion`.
*Needs:* A1.1, A1.5, A2.4, A3.1; JacobianChallenge Layer E.

**Checks.**

- Multiplication by one: `[1] = id_A`, including on positive-dimensional abelian schemes.
- Multiplication by zero: `[0]` is the zero homomorphism, the multiplicative unit `1` in the Hom group.
- Multiplication by minus one: `[−1]` is the group inversion morphism.
- Multiplication by a sum: `[m + n]` is the pointwise sum of `[m]` and `[n]`, written as their product
  in the multiplicative Hom group.

### A3.3 Quotients by finite locally free subgroups

Define AbelianQuotient A H for an abelian scheme `A/S` and a finite locally free closed subgroup
scheme `H ⊆ A`: the fppf sheaf quotient `A/H`, represented by an abelian scheme `B/S`, with the
quotient map `q : A → B`, an `H`-torsor and an isogeny of rank `rk H`, whose formation commutes with
arbitrary base change and which is initial among homomorphisms killing `H`. No affineness of `A` is
used. The construction forms the quotient of `A` by the free finite flat equivalence relation as an
algebraic space with its induced group law, proves properness, smoothness and geometric
connectedness by fppf descent, and applies A2.1 to obtain a scheme; the universal property is that
of the sheaf coequalizer (Faltings–Chai I.1.7–1.9, pp. 4–7). The API is AbelianQuotient.mk
(the quotient and its isogeny), AbelianQuotient.desc (unique descent of a homomorphism killing
`H`), AbelianQuotient.baseChange (`(A/H)_T ≅ A_T/H_T`, respecting quotient maps) and
AbelianQuotient.kernel_rank (`ker q = H` and `rk q = rk H`). `Suggested.lean` states existence,
the scheme-theoretic kernel, the rank and the universal property as
`AbelianScheme.exists_abelianQuotient`. *Needs:* A2.1, A3.1;
ModularCurves 0.5; SchemeAndStackFoundations §§1.5–1.6 (quotient sheaves), SchemeAndStackFoundations §§1.13 and 1.15
(the induced group law and the `H`-torsor `q`), SchemeAndStackFoundations §1.14a (`artinBootstrap`); AlgebraicModuliForArithmeticGeometry §3.5
(`ModuliDescent.finiteQuotientComparison`).

**Checks.**

- `A/0 ≅ A` with the identity as quotient map.
- `E/E[2] ≅ E` with quotient map `[2]`, of rank `4`.
- For supersingular `E` in characteristic `p`, the quotient by the
  connected Frobenius kernel has rank `p`; the quotient by its (trivial) group of geometric points
  would be `E` itself.

### A3.4 Torsion detects divisibility and integrality

Prove `torsionDivisibility`. For `n ≠ 0`, a homomorphism `f : A → B` factors as `f = [n]_B ∘ h` for a
unique `h` iff `f` kills the group scheme `A[n]`. Hence `Hom(A, B)` is torsion-free, and for
`q = f/n ∈ Hom(A, B) ⊗ ℚ`, `q` is integral iff `f` kills `A[n]`. The criterion uses the actual
finite flat kernel: no criterion using only prime-to-characteristic realizations detects
`p`-denominators in characteristic `p` (the realization form of the criterion for `ℓ` invertible is
A4.1). The proof
uses `A/A[n] ≅ A` (A3.3) and the quotient property; uniqueness holds because `n · h = 0` makes `h`
land in the finite group `B[n]`, and a smooth connected source maps trivially to it (Milne 2022, §8,
p. 12, and Lemmas 12.2 and 12.6, pp. 20–21; Lipnowski–Tsimerman §4.5, pp. 21–22). On a supersingular
`E`, vanishing on `E[p](K̄)` does not imply divisibility by `p`. `Suggested.lean` states the
criterion as `AbelianScheme.torsionDivisibility`, testing the vanishing on `A[n]` on `T`-points
for every `T` over `S`. *Needs:* A3.2, A3.3.

### A3.5 Dual isogenies, Cartier-dual kernels and Weil pairings

Prove dualIsogenyCartierKernel. For an isogeny `f : A → B` with kernel `H`, the dual `f^∨ : B^∨ → A^∨`
is an isogeny with kernel canonically the Cartier dual `H^D`, of the same rank, compatibly with base
change. For `n ≠ 0` the Poincaré biextension gives a pairing `e_n : A[n] × A^∨[n] → μ_n`, perfect in the
sense of Cartier duality of finite locally free groups, natural for homomorphisms and compatible with
the transition maps for `n | m`. Under the fixed evaluation convention the pairing obtained after
interchanging `A` and `A^∨` (through `κ_A`) is the inverse pairing. The proof: trivializations of the
Poincaré bundle pulled back along `H` represent characters `H → 𝔾_m`, and their obstruction
identifies `ker f^∨` with `H^D`; applied to `[n]`, the two Poincaré trivializations descend to `μ_n`;
the inverse under exchange of factors is checked on the normalized biextension (Faltings–Chai I.1,
p. 5; Conrad, *Polarizations*, §1, pp. 2–5, and Remark 2.4, p. 7). For `n` invertible these are perfect
pairings of finite étale group schemes with target `μ_n`; for `n = p` in characteristic `p` the
finite-flat pairing is kept although geometric points do not detect it. *Needs:* A2.2, A3.3;
ModularCurves 0.2; Tau Ceti `cartierDualBaseChangeIso` over affine bases.

**Evaluation convention and elliptic compatibility.** In dualIsogenyCartierKernel,
use the fibre-coordinate Cartier-dual isomorphism β:ker(f^∨)≅H^D: a descended
rigidified bundle has functions F(v+x)=β([M])(x)F(v). Define the intrinsic
Poincaré pairing by inverse evaluation, e_n^A(x,[M])=β([M])(x)⁻¹. Equivalently,
for [M]=[O(D)] and a trivializing rational function g with div(g)=[n]^*D,

```text
e_n^A(x,[O(D)]) = g / τ_x^*g,
F(v+x) = e_n^A(x,[M])⁻¹ F(v).
```

Prove independence of the trivialization, descent and compatibility with the
biextension construction above. This fixes the order of the two trivializations
before proving compatibility. For an elliptic scheme, ModularCurves §2.4's
j_E(Q)=O([Q]−[0]) and λ_E^can=φ_(O(0))=j_E∘[−1] then give

```text
e_n^A(P,λ_E^can(Q)) = e_n^E(P,Q),
e_n^A(P,j_E(Q)) = e_n^E(P,Q)⁻¹.
```

Prove these as group-scheme pairing identities, with arbitrary base change.
On E[n]×Pic⁰(E)[n], e_n^A is the inverse of ModularCurves §2.5's
Cartier–Nishi pairing, which uses τ_P^*g/g and the Picard identification j_E.
Thus the two Picard maps j_E and λ_E^can and both evaluation formulas are specified.
Compare with TauCeti.Isogeny.weilPairing over separably closed fields with n
invertible. Keep usual evaluation biduality and verify inverse-under-factor-exchange
for this defined pairing. The exchange law is Conrad, Polarizations §3, p.8;
Remark 2.4 and Example 2.5, p.7, distinguish j_E from the positive polarization.
*Needs:* A2.5 and ModularCurves §§2.4–2.5 in addition to the inputs above.

### A3.6 Theta groups and polarized descent

For a commutative group object `G` over `S` and a bimultiplicative morphism
`e : G ×_S G → 𝔾_m`, distinguish three predicates:

- *Skew-symmetric*: `e(y, x) = e(x, y)^{-1}` as morphisms.
- *Diagonally alternating*: `e ∘ Δ_G = 1` as morphisms, equivalently `e(x, x) = 1`
  over every `S`-scheme.
- *Strongly alternating*: fpqc locally on `S` there exists a central extension of
  sheaves of groups `1 → 𝔾_m → G̃ → G → 1` whose commutator is `e`. Exactness is sheaf
  exactness, so lifts of sections of `G` exist locally on each test scheme.

These predicates use the shared `Grp (Over S)` and sheaf carriers; for finite locally free
groups they apply to ModularCurves §2.5's `GroupSchemePairing`, without another finite-flat-group
carrier. Prove stronglyAlternatingPairing_diagonal and diagonallyAlternatingPairing_skew:
strong alternation implies diagonal alternation, which implies skew symmetry by expanding
`e(x + y, x + y)`. Neither converse holds in general. Prove
stronglyAlternatingPairing_restrict for pullback along any homomorphism of commutative groups
and stronglyAlternatingPairing_baseChange for arbitrary base change, carrying the central
extension witness through each operation (Boxer–Calegari–Gee–Pilloni, Remark 10.3.2 and
(10.3.3), p. 215, arXiv v1; the implications and compatibility are the commutator identities
and pullbacks of central extensions).

Define ThetaGroup L for an abelian scheme `π : A → S` and a line bundle `L` on `A` rigidified along
zero: with `K(L) = ker φ_L`, the kernel of the Mumford map of A2.3 (a closed subgroup scheme),
`G(L)` is the group functor on `S`-schemes `T` of pairs `(x, ψ)` with `x ∈ K(L)(T)` and
`ψ : t_x^*L_T ≅ L_T`. Multiplication is
`(x, ψ)(y, χ) = (x + y, ψ ∘ t_x^*χ)`, with `t_x^*t_y^*L_T = t_{x+y}^*L_T`; the scalar
inclusion is `c ↦ (0, c·id)` and `c` acts by `ψ ↦ cψ`. Evaluation at zero and the rigidification
identify the fibre over `x` with `Isom(x^*L_T, O_T)`. Thus its torsor is the inverse-frame
torsor of `L|_{K(L)}`, or the usual frame torsor of `L^{-1}|_{K(L)}`; usual frames
`Isom(O_T, x^*L_T)` obtained by inversion carry the scalar action `c^{-1}`.
(1) The sequence
`1 → 𝔾_m → G(L) → K(L) → 1` is a central extension of fppf sheaves of groups over `S`, and `G(L)` is
represented by that inverse-frame torsor: for `x ∈ K(L)(T)` the rigidification gives
`t_x^*L_T ≅ L_T ⊗ π_T^*(x^*L_T)`, so lifts of `x` exist Zariski locally on `T`, and the
automorphisms of `L_T` are `O(A_T)^× = O(T)^×` by the universal functions of A0.3(1). (2) The
commutator `e_L : K(L) ×_S K(L) → 𝔾_m`, computed as `ũṽũ^{-1}ṽ^{-1}` on local lifts, is a
bimultiplicative morphism of `S`-group functors. The extension `G(L)` itself witnesses
that `e_L` is strongly alternating; its diagonal identity follows because a lift commutes with
itself, over every test scheme, nonreduced characteristic-two bases included.
For `n ≥ 1`, `A[n] ⊆ K(L^n)` and the commutator of `G(L^n)`
restricted to `A[n]` is `(x,y)↦e_n^A(x,φ_L(y))⁻¹` with A3.5's elliptically normalized
pairing. With the stated theta-group multiplication, scalar inclusion and commutator
order, compute this inverse from the two trivializations. (3) If `L` is relatively
ample, `K(L)` is finite locally free of rank `χ(L_s)²` over `s ∈ S` and `e_L` identifies `K(L)` with
its Cartier dual. (4) The formation of `G(L)`, of `e_L` and of the descent in
(5) commutes with arbitrary base change `T → S`. (5) For a finite locally free subgroup `H ⊆ K(L)`,
splittings `H → G(L)` of the extension over `H` (level subgroups) are exactly the `H`-linearizations
of `L` for the translation action, in the sense of EquivariantIntersectionTheory §1.1. By that
roadmap's §1.4, with `[A/H] ≅ A/H` because `q : A → A/H` of A3.3 is an `H`-torsor, they correspond
to pairs of a line bundle `M` on `A/H` rigidified along zero and a rigidified isomorphism
`q^*M ≅ L`; isotropy of `H` alone does not choose the descent. Over a field this is the classical
theta group, and no separate field carrier is introduced (Faltings–Chai, the introduction to I.5,
p. 25, for the relative theta group, its commutator and nondegeneracy, and I.1.6, p. 4, for
relatively ample `L`; Milne 2022,
Theorem 13.3(a), p. 25, for the order `χ(L)²` of `K(L)`). The construction composes translated
isomorphisms, identifies the scalar kernel through A0.3(1), identifies the commutator with the
biextension of A2.3 restricted to `K(L) × K(L)` and, on `A[n]`, with the inverse of the Poincaré pairing of A3.5
through `φ_{L^n} = φ_L ∘ [n]`, reads perfection off the Cartier-dual kernel of the isogeny `φ_L`
(A2.5, A3.5), and descends invertible sheaves along the `H`-torsor by EquivariantIntersectionTheory
§1.4. The API is ThetaGroup.mk,
ThetaGroup.commutator (the bimultiplicative pairing on `K(L)` as a morphism over `S`),
ThetaGroup.stronglyAlternating (the extension `G(L)` witnesses strong alternation),
ThetaGroup.restrict (pullback of the extension along a subgroup inclusion, with the restricted
commutator),
ThetaGroup.descend (a splitting over a finite locally free `H` gives the descended rigidified line
bundle on `A/H` with its pullback identification) and ThetaGroup.baseChange (an isomorphism of
central extensions preserving the scalar inclusion, commutator and witness). *Needs:* A0.3, A2.3,
A2.4, A2.5, A3.3, A3.5; ModularCurves §2.5 (the shared finite-flat pairing carrier);
SchemeAndStackFoundations §§1.1 and 1.15 (sheaves and torsors); EquivariantIntersectionTheory §§1.1,
1.4 (linearized invertible sheaves and their descent).

**Checks.**

- For `L = O_A`, `K(L) = A` and the extension splits; `K(L)` is not finite when
  `g > 0`, so `O_A` is not ample.
- For a line bundle of degree two on `E`, `K(L) = E[2]` of rank `4`.
- On `(ℤ/2)²` over `ℚ` the `μ₂`-valued pairing
  `((a₁, a₂), (b₁, b₂)) ↦ (−1)^{a₁b₁ + a₂b₂}` is skew-symmetric and perfect, but `e(x, x) = −1` for
  `x = (1, 0)`; the commutator pairing of a theta group always has `e(x, x) = 1`, so a definition
  asking only for skew symmetry fails.
- On `α₂/𝔽₂`, `e(x, y) = 1 + xy` is Cartier-perfect and diagonally
  alternating on every test algebra, since `x² = 0`, but is not strongly alternating. On an
  affine characteristic-two base a `𝔾_m`-torsor over `α₂` trivialized at zero is trivial, since
  invertible modules are unchanged by an affine nilpotent thickening. A normalized extension
  cocycle is therefore `1 + axy`, which is symmetric and has trivial commutator. The same
  calculation after any fpqc base extension rules out a witness for the nontrivial `1 + xy`.
- For `E` over an algebraically closed field of characteristic
  prime to `3`, let `L = O(0)`, `λ = φ_L`, and choose `P, Q ∈ E[3]` with
  `e_3^E(P,Q)=e_3^A(P,λQ)=ζ₃` a primitive cube root. With the stated multiplication and scalar inclusion,
  the commutator of lifts in `G(L³)` is `ζ₃⁻¹`; the reversed commutator is `ζ₃`.
  This tests the theta convention independently of the canonical-polarization comparison.
  Evaluation at zero gives inverse frames, with scalar action `c`, compatibly with base change.
- Over `S = Spec k[ε]/(ε²)` with `k` of characteristic `2`, the
  constant elliptic scheme `E_S` and `L = O(2·0)` rigidified along zero have `K(L) = E_S[2]`, finite
  locally free of rank `4` and not étale. `μ₂` has no nontrivial points over a reduced
  characteristic-`2` scheme but contains `1 + ε` over `S`, so checking `e(x, x) = 1` on geometric points,
  or deriving it from skew symmetry, says nothing here. The base-changed theta extension supplies
  the strong-alternation witness and its diagonal identity over every `S`-scheme.

### A3.7 Polarized Weil pairings

Prove polarizedWeilPairing. For a polarization `λ` and `n ≥ 1` put `e_{λ,n}(x, y) = e_n(x, λ y)` on
`A[n]`. It is strongly alternating, hence diagonally alternating, including for even `n`;
it is perfect iff `λ` restricts to an isomorphism on
`A[n]`, equivalently iff `ker λ` has no `n`-primary part on any fibre, in particular when
`gcd(n, deg λ) = 1`. For an isogeny `f`, `e_{f^∨μf, n}(x, y) = e_{μ,n}(fx, fy)`. The proof works fppf
locally on `S` with a representative `L` of `λ` (A2.6). By A3.6 the restriction
of `G(L^n)` to `A[n]` has commutator `e_{λ,n}⁻¹`. Push out its central `𝔾_m`
along `z↦z⁻¹`; the resulting central extension has commutator `e_{λ,n}` and is
the fpqc-local witness of strong alternation. Prove that inversion pushout inverts
commutators and commutes with restriction and base change. This is a construction
on central extensions, not a second Weil-pairing definition; its diagonal identity and the pairing descend to `S`, without requiring a
global representative or a global extension. Export polarizedWeilPairing.stronglyAlternating
with restriction and arbitrary-base-change compatibility. The proof reads perfection off
Cartier duality composed with `λ[n]` prime by prime; pullback is naturality
of the Poincaré bundle (Faltings–Chai I.1.6–1.8, pp. 4–5; Boxer–Calegari–Gee–Pilloni,
Remark 10.3.2, p. 215). *Needs:* A2.5, A2.6, A3.5, A3.6.
For elliptic curves require `e_{λ_E^can,n}=e_n^E` exactly, as group-scheme pairings,
using A3.5's normalization. The API `polarizedWeilPairing` is the general pairing
attached to λ; its elliptic specialization is e_n^E(P,Q), with the same arguments.

**Checks.**

- A polarization of degree prime to `3` gives a perfect pairing `A[3] × A[3] → μ₃`.
- A polarization of type `(1, 2)` is not perfect on `A[2]`, although its restricted theta
  extension still witnesses strong alternation locally.
- For a principal polarization of a supersingular elliptic curve in characteristic `2`,
  `E[2]` is connected of rank `4`; a local representative supplies the central extension witness,
  and a check on geometric points alone cannot supply it.

### A3.8 Full level structures

Define FullLevel A N for an abelian scheme `A/S` of relative dimension `g` and `N ≥ 1` invertible
on `S`: an isomorphism of finite étale group schemes `α : (ℤ/Nℤ)^{2g}_S ≅ A[N]`, that is, an ordered
basis of `A[N]` with no symplectic condition. Isomorphisms of level structures are isomorphisms of
abelian schemes carrying one basis to the other (Olsson, proof of Theorem 2.1.11, p. 302; Kass,
Theorem 8, p. 7). The API is FullLevel.torsionBasis, FullLevel.baseChange,
FullLevel.changeBasis (precomposition makes the étale sheaf of full level structures a
`GL_{2g}(ℤ/Nℤ)`-torsor over `S`), FullLevel.weilPairing (for a polarization `λ` of degree prime
to `N`, the matrix of `e_{λ,N}` in the basis, a function to `μ_N`-valued alternating matrices) and
FullLevel.levelFunctor (the torsor is a level functor in the sense of AlgebraicModuliForArithmeticGeometry
`rigidLevelStructure`; its rigidity for `N ≥ 3` on polarized abelian schemes is the polarized
automorphism theorem of A6). *Needs:* A3.2, A3.7; SchemeAndStackFoundations §1.15 (torsors);
AlgebraicModuliForArithmeticGeometry §5.2.

**Checks.**

- For an elliptic curve over an algebraically closed field of
  characteristic prime to `3`, the number of full level-`3` structures is `|GL₂(𝔽₃)| = 48`, not
  `|SL₂(𝔽₃)| = 24`; a definition imposing a symplectic basis fails.
- On a positive-dimensional abelian variety in characteristic `≠ 2`,
  `[−1]` is a nontrivial automorphism fixing every full level-`2` structure.
- For an elliptic curve in characteristic `p`, `E[p]` has rank `p²` but
  is not the constant étale group `(ℤ/p)²`, so no full level-`p` structure exists in this sense.

### A3.9 The Rosati involution

Define Polarization.rosati for a polarization `λ` of an abelian variety `A` over a field: the map
`α ↦ α^† = λ^{-1} ∘ α^∨ ∘ λ` on `End⁰(A) = ℚ ⊗ End A`, where `λ^{-1} ∈ Hom⁰(A^∨, A)` is the rational
inverse: `ker λ` is killed by an integer `n`, so `[n] = μ ∘ λ` for a unique `μ` (A3.3, A3.4) and
`λ^{-1} = μ ⊗ 1/n`. It is a `ℚ`-linear anti-involution, `(αβ)^† = β^† α^†` and `α^{††} = α`, fixes
rational scalars, and is the adjoint for the polarized Weil pairing of A3.7 tensored with `ℚ_ℓ`. For
a principal `λ` it preserves `End A`; for general `λ`, only `End⁰(A)`. No restriction on the
characteristic is part of the definition (Milne 2008, §14, p. 61, for the definition and its
additivity, anti-multiplicativity and `ℚ`-linearity; Milne 2008, §11, p. 53, for polarizations).
A6.43 extends the involution, and the adjoint `Hom_D(A, B) → Hom_D(B, A)` of two `D`-polarizations
(A6.27), to coefficients in a localization `ℤ ⊆ D ⊆ ℚ` over any base. The proof: the rational
inverse exists by A3.4; contravariance of duality gives anti-multiplicativity; symmetry of `λ`
(A2.5) gives involutivity; naturality of the Poincaré bundle gives adjointness. The API is rosati (as a `ℚ`-linear equivalence
`End⁰ A ≃ (End⁰ A)^{mop}`), rosati_mul, rosati_rosati, rosati_algebraMap, weilPairing_rosati
(`e_{ℓ}^λ(αx, y) = e_ℓ^λ(x, α^† y)`) and rosati_principal_mem_End. *Needs:* A2.2, A2.5, A3.4, A3.7;
JacobianChallenge Layer E.

**Checks.**

- On an elliptic curve with its principal polarization, `α^†` is the
  dual isogeny and `α α^† = [deg α]`.
- `[n]^† = [n]` for every polarization.
- For a supersingular `E` over `𝔽̄_p` and noncommuting
  `α, β ∈ End(E)`, `(αβ)^† = β^†α^† ≠ α^†β^†`; a multiplicative definition fails.
- On `E × E` with the product principal polarization, `†` is the
  conjugate transpose on `M₂(End⁰ E)`.

### A3.10 The effective divisor criterion for ampleness

Prove divisorAmpleCriterion. On an abelian variety over an algebraically closed field, a nonzero
effective divisor whose support contains no translate of a positive-dimensional abelian subvariety
is ample. Its translation stabilizer is a finite group scheme, so its Mumford map is an isogeny and
the effective nondegenerate line bundle is ample. The proof: a positive-dimensional reduced connected
stabilizer would translate a point of the support into the support, contradicting the hypothesis;
the length of the stabilizer is kept as a scheme (Caro–Pasten, Lemma 5.1 and its proof, p. 16). A
fibre divisor on `E × E` contains an elliptic translate and is not ample; a divisor of positive degree
on `E` is ample. *Needs:* A2.3, A2.4, A3.3; JacobianChallenge Layer E.

### A3.11 Principally polarized quotients and spreading

Prove principalQuotient. Over an algebraically closed field, for an ample `L` there are an isogeny
`u : A → A₀` and a principal ample `L₀` on `A₀` with `L ≅ u^*L₀` and `deg u = h⁰(L)`. The construction
chooses a maximal isotropic finite subgroup scheme of `K(L)` for the theta commutator together with a
splitting of the theta extension over it (A3.6) and descends `L`. Over an integral Noetherian normal
base, geometric generic data of this kind spread out after a finite extension of the function field,
passage to a finite dominant model, shrinking, and a further open restriction; the extension may be
inseparable, and an étale dominant model exists only when the data descend to a separable extension.
This is a generic local statement, not principalization over every base. The proof uses the finite
theta group over an algebraically closed field to choose the subgroup and splitting, then descends the
kernel, splitting, quotient and line bundle to a finite field of definition and spreads out (Conrad,
*Polarizations*, §3, p. 9, discussion after Definition 3.2, which states the existence of the isogeny
and refers to Mumford for the proof; Faltings–Chai I.1.7–1.9, pp. 4–7, for spreading). The existence
of a maximal isotropic subgroup scheme with a splitting of the restricted theta extension, inseparable
kernels included, and the descent of the prescribed `L` are not proved in these sources and are part
of this target. For an elliptic degree-`d` line bundle the quotient has degree `d` whereas
`deg φ_L = d²`; a maximal isotropic kernel is a group scheme, not a set of geometric torsion points.
*Needs:* A2.4, A2.6, A3.3, A3.6; AlgebraicModuliForArithmeticGeometry Layer 1.

### A3.12 Differences of Weierstrass points in genus two

Prove genusTwoTwoTorsion. For a smooth genus-two curve `C` over a field of characteristic `≠ 2`, the
fifteen classes `[w_i − w_j]` of differences of distinct geometric Weierstrass points are exactly the
nonzero `2`-torsion points of `Jac(C)`. With the six Weierstrass points numbered, the Weil pairing of
`[w_i − w_j]` and `[w_k − w_l]` is `(−1)^{|{i,j} ∩ {k,l}|}`; this identifies `Jac(C)[2]` with the
even-cardinality subsets of `{1, …, 6}` modulo the full set, `𝔽₂`-symplectically and equivariantly for
`S₆ ≅ Sp₄(𝔽₂)`. The proof represents each difference by its divisor class, uses the hyperelliptic
functions `x − x(w_i)` to show `2[w_i − w_j] = 0`, shows distinct pairs give distinct classes, counts
`16`, and computes the pairing with disjoint representatives (Boxer–Calegari–Gee–Pilloni,
*Modularity theorems for abelian surfaces*, §8.1 and equation (8.1.1), p. 180, arXiv v1). Two disjoint pairs pair to
`+1`; pairs with one common point pair to `−1`. *Needs:* A3.7; JacobianChallenge Layers D and E.

### A3.13 Symmetric homomorphisms are Mumford maps

Prove symmetricHomRealization. Let `A` be an abelian variety over an algebraically closed field `k`
of any characteristic. Every symmetric homomorphism `f : A → A^∨` (`f^∨ ∘ κ_A = f`, A2.3) is `φ_L` for
a line bundle `L` on `A`, unique up to tensoring with `Pic⁰(A)`. With the kernel statement of A2.10
this makes AbelianNS.toSymmetricHom an isomorphism of groups `NS(A) ≅ Hom(A, A^∨)^{sym}`, before any
tensoring with `ℚ`. Ampleness of `L` is not asserted, and over a field that is not algebraically
closed the statement is generally false and not claimed. The proof: the bundle `M = (id, f)^*P`,
rigidified along zero by the Poincaré rigidifications, has Mumford map `f + f^∨ ∘ κ_A = 2f` by the
computation of A2.6, which uses only the symmetry of `f`. By A3.6 (2) with `n = 2`, `A[2] ⊆ K(M²)` and
the commutator of `G(M²)` on `A[2]` is `(x, y) ↦ e_2(x, φ_M(y)) = e_2(x, f(2y)) = 1`, an identity of
morphisms that does not use étaleness of `A[2]`. So the part of `G(M²)` over `A[2]` is a commutative
extension of the finite commutative group scheme `A[2]` by `𝔾_m`. Over an algebraically closed field
every such extension splits: a finite commutative group scheme over `k` has a composition series with
factors `ℤ/ℓ` (`ℓ` prime), `μ_p` and `α_p` (`p` the characteristic; Dieudonné theory for the `p`-part),
which reduces the splitting to these factors, whose extensions by `𝔾_m` are classified by
`k^×/k^{×ℓ}`, `H¹(k, ℤ/p)` and `k/k^p`, all zero. The splitting is a level subgroup over `A[2]`, so
A3.6 (5), with `A/A[2] ≅ A` through `[2]` (A3.3), descends `M²` to a rigidified `L` with
`[2]^*L ≅ M²`. Then `4φ_L = [2]^∨ ∘ φ_L ∘ [2] = φ_{M²} = 4f` by A2.3, and `φ_L = f` because
`Hom(A, A^∨)` is torsion-free (A3.4). Uniqueness is the kernel `Pic⁰(A)` of `L ↦ φ_L` (A2.10). Conrad, *Polarizations*, Lemma 2.3 and its proof, pp. 6–7, states the result,
refers to Mumford, *Abelian varieties*, §20, Theorem 2, and §23, Theorem 3, and isolates the
composition series as the step that needs `k` algebraically closed; the splitting of commutative
extensions by `𝔾_m`, inseparable factors included, is not proved there and is part of this target.
*Needs:* A2.3, A2.6, A2.10, A3.3, A3.4, A3.5, A3.6.

**Checks.**

- On an elliptic curve `E` over an algebraically closed field, with `λ = φ_{O(0)}`, the symmetric
  homomorphisms `E → E^∨` are the `[d] ∘ λ`, `d ∈ ℤ`, realized by `O(d·0)`. For every point `P`, `O(P)`
  also realizes `λ` and differs from `O(0)` by the class `O(P − 0)` of `Pic⁰`, so `L` is unique only
  modulo `Pic⁰`; `d = −1` is realized by `O(−0)`, which is not ample.
- On `E × E` with `λ₀ = λ × λ`, the symmetric isomorphism `f(x, y) = (λy, λx)` is `φ_L` for
  `L = m^*O(0) ⊗ p₁^*O(0)^{-1} ⊗ p₂^*O(0)^{-1}`. The bundle `(id, f)^*P` has Mumford map `2f`, of degree
  `2⁴ = 16`, not `1`: it does not realize `f`, and `[L]` is half its class in `NS(E × E)`. `L` has
  degree `2` on the diagonal and `−2` on the antidiagonal, so it is not ample; realization gives no
  positivity.
- For a supersingular `E` over an algebraically closed field of characteristic `2` and `f = λ`, the
  descent runs along `[2]`, whose kernel `E[2]` is connected of rank `4` with no nonzero geometric
  point, and yields `L` of degree `1` with `[2]^*L ≅ M²`, where `M = (id, λ)^*P` has degree `2`. A
  splitting of the theta extension only over the geometric points of `E[2]` is a splitting over the
  trivial group and descends nothing.

### A3.14 Line bundles with trivial pullback along an isogeny

Prove isogenyPullbackCharacters. Let `f : A → B` be an isogeny of abelian schemes over a scheme `S` with
kernel `H` (A3.1). The rigidified line bundles `M` on `B` whose pullback `f^*M` is trivial as a
rigidified line bundle correspond bijectively and additively to the characters `χ : H → 𝔾_m`: the
rigidified trivialisation of `f^*M` is unique, the sections of `M` over an open `V ⊆ B` are then the
functions `F` on `f^(−1)(V)` with `F(v + h) = χ(h)·F(v)`, and the character `χ` so defined depends on
nothing else; conversely a character `χ` descends the trivial bundle along the `H`-torsor `f`, with
descent datum `χ` on `H ×_S A ≅ A ×_B A`. Every such `M` is a point of `ker f^∨`, and on these points the
correspondence is the isomorphism `β : ker f^∨ ≅ H^D` of A3.5 with its fibre-coordinate convention. The
proof: `f`, finite locally free and surjective, is an fpqc covering and an `H`-torsor in the sense of
SchemeAndStackFoundations §1.15, with `A ×_B A ≅ H ×_S A` (A3.1); a descent datum on `O_A` along `f` is a
unit on `H ×_S A` satisfying the cocycle condition; by A0.3 (1) for the abelian scheme `H ×_S A` over `H`
that unit is pulled back from `H`, and the cocycle condition makes it a character; descent data on
quasi-coherent modules along `f` are effective and morphisms descend (SchemeAndStackFoundations §1.1,
`qcoh_fpqc_descent`), the module descended from `O_A` is invertible, local freeness of rank one
descending along fpqc coverings (AlgebraicModuliForArithmeticGeometry §3.1, `finiteLocallyFreeDescent`),
and it is rigidified along the zero section `f ∘ e_A` of `B`; two rigidified trivialisations of `f^*M`
differ by a unit of `A` equal to `1` along zero, hence by `1` (A0.3 (1)). A rigidified `M` with `f^*M`
trivial is determined by its descent datum, morphisms descending, and every character is `β` of a point
of `ker f^∨` (A3.5), so every such `M` is that point.
*Needs:* A0.3, A3.1, A3.5; SchemeAndStackFoundations §§1.1 and 1.15; AlgebraicModuliForArithmeticGeometry §3.1.

**Checks.**

- For `f = id`, `H = 0` and only the trivial bundle occurs.
- For `f = [2]` on an elliptic curve `E` over an algebraically closed field of characteristic `≠ 2`, the
  four characters of `E[2]` correspond to the four bundles `O([t] − [0])`, `t ∈ E[2]`, each with
  `[2]^*O([t] − [0])` trivial.
- Characters see nilpotents: for the relative Frobenius `F : E → E^(p)` of a supersingular elliptic curve
  over a field `k` of characteristic `p`, `H = α_p` has only the trivial character over `k`, while over
  `k[t]/(t²)` the character `h ↦ 1 + th` is nontrivial, so a nontrivial line bundle on `E^(p)` over
  `k[t]/(t²)` becomes trivial on `E`.

### Examples

On `E` over `ℂ`: `E[3] ≅ (ℤ/3)²`, `e_3` is the standard alternating pairing to `μ₃`, and the full level
structures are the `48` ordered bases. On a supersingular `E` over `𝔽̄_p`: `E[p]` is connected of rank
`p²`, `E/ker(F) ≅ E^{(p)}`, and `[p] = V ∘ F` with both factors of rank `p`. For `A = E × E′` and the
product principal polarization, the Rosati involution is `(α, β) ↦ (α̂, β̂)` on
`End⁰ E × End⁰ E′` when `E` and `E′` are not isogenous.

### Dependencies

A0–A2; Tau Ceti `IsIsogeny`, group-scheme kernels and Cartier duality; JacobianChallenge Layers D
and E; ModularCurves 0B, 0E; AlgebraicModuliForArithmeticGeometry Layers 1, 3 and 5; SchemeAndStackFoundations Layer 1;
EquivariantIntersectionTheory §§1.1, 1.4.


## Layer A4: Realizations and deformations

Nilpotent-base Serre–Tate and divided-power Grothendieck–Messing are kept apart; both are
equivalences of categories including morphisms and extra structure. Formal deformations over a
complete local ring become algebraic only through the separate effectivity theorem. Ordinary
Serre–Tate parameters describe every dimension, with integral symmetry at `p = 2` and weighted
equations for nonprincipal polarizations. CrystallineCohomology CR.1 and CR.7.1 supply the
crystalline site and coefficient calculus. A4.CR.7.2 constructs the contravariant Dieudonné crystal
of an arbitrary Barsotti–Tate group, its twists and its Grothendieck–Messing lifting equivalence; the general
classification of `p`-divisible groups belongs to FiniteFlatGroupsAndIntegralPadicHodgeTheory.

### A4.1 The integral Tate module

Define AbelianTate A ℓ for an abelian scheme `A/S` of relative dimension `g` and a prime `ℓ`
invertible on `S`: the inverse system of finite étale group schemes `A[ℓ^r]` (A3.2) with the maps
`[ℓ] : A[ℓ^{r+1}] → A[ℓ^r]`, a lisse `ℤ_ℓ`-sheaf of rank `2g`. At a geometric point `s̄` its fibre is
Tau Ceti's `TateModule ℓ (A(s̄))`, the inverse limit of the `ℓ^r`-torsion of the group of geometric
points, with the continuous action of the étale fundamental group; over a field `K` it is
`T_ℓ A = TateModule ℓ (A(K^{sep}))` with its continuous `Gal(K^{sep}/K)`-action, and
`V_ℓ A = T_ℓ A ⊗ ℚ_ℓ` (Milne 2022, Remark 8.4, p. 14; Stanford VIGRE notes *Complex theory of abelian
varieties*, §1.2, pp. 3–4, for the complex case). The API is AbelianTate.mk; AbelianTate.rank
(free of rank `2g`, from `TateModule.free_of_natCard` and `#A[ℓ^r](K^{sep}) = ℓ^{2gr}`);
AbelianTate.modPow (`T_ℓ A / ℓ^r ≅ A[ℓ^r]`, compatibly with transitions); AbelianTate.map
(homomorphisms induce continuous `ℤ_ℓ`-linear maps, additively and compatibly with composition);
AbelianTate.baseChange; AbelianTate.dualPairing (`T_ℓ(A^∨) ≅ Hom_{ℤ_ℓ}(T_ℓ A, ℤ_ℓ(1))` through the
pairings `e_{ℓ^r}^A` of A3.5, with `ℤ_ℓ(1) = lim μ_{ℓ^r}`);
AbelianTate.polarizedPairing (compose with `T_ℓ λ`), with finite-level reductions
exactly A3.7 and, for `λ_E^can`, exactly WeierstrassCurve.tateModuleWeilPairing and its reduction theorem proj_tateModuleWeilPairing,
including its argument order and transition maps; AbelianTate.divisible_iff (a homomorphism
`f` is divisible by `ℓ^r` in `Hom(A, B)` iff `T_ℓ f` is divisible by `ℓ^r`, the realization form of A3.4).
`Suggested.lean` states the field-level rank theorem as `OverField.tateModule_rank`, on
`OverField.tateModule` of the geometric point group `OverField.geometricPoints`.
*Needs:* A2.5 and A3.7; A3.2, A3.4, A3.5; Tau Ceti `TateModule`;
SchemeAndStackFoundations §1.1 (étale descent of sheaves);
EtaleCohomologyFoundations §§F.0.1–F.0.2 (finite lisse sheaves, geometric fibres and monodromy)
and §F.0.3 (finite Tate twists and their coefficient reductions);
EtaleCohomologyFoundations §F.4.1 (lisse fixed-rank systems over `(ℤ_ℓ, (ℓ))` and their twists).

**Checks.**

- The zero-dimensional abelian scheme has zero Tate module.
- For an elliptic curve over `ℂ`, `T₃ E ≅ ℤ₃²` and `E[3] ≅ (ℤ/3)²`; a
  rank-one definition fails.
- For a supersingular elliptic curve in characteristic `p`,
  `lim E[p^r](K̄) = 0`; the construction is not applied at `ℓ = p`.
- For an elliptic curve the determinant of the Galois action on `T_ℓ E` is
  the `ℓ`-adic cyclotomic character, through the Weil pairing with target `μ_{ℓ^r}`.

### A4.2 The universal vector extension

Define AbelianVectorExtension A for an abelian scheme `π : A → S`: with `V(F) = Spec_S Sym(F^∨)`
the vector group of a finite locally free `O_S`-module `F` (AlgebraicVectorBundles L2B), the canonical
extension
`0 → V(ω_{A^∨}) → E(A) → A → 0`
such that pushout along its vector kernel gives an isomorphism
`Hom_{O_S}(ω_{A^∨}, F) ≅ Ext¹_{fppf}(A, V(F))`, natural in `F` and compatible with base change. For each
extension `0 → V(F) → G → A → 0` there are a unique `O_S`-linear `u : ω_{A^∨} → F` and a unique
homomorphism of extensions `E(A) → G` inducing `V(u)` on the vector kernels and the identity on `A`. The
universal property is in this category of vector extensions, whose kernel maps are induced by
`O_S`-linear maps; a homomorphism of the underlying group schemes of the kernels, such as an additive
polynomial in characteristic `p`, is not admitted. Its invariant
differentials identify with `H¹_dR(A/S)` (A4.3), with exact sequence
`0 → ω_A → H¹_dR → Lie(A^∨) → 0`; equivalently `Lie E(A)` is the dual of `H¹_dR(A/S)`. These two
variance conventions are different statements (Maculan, *The universal vector extension of an
abeloid variety*, §2.7, Definition 2.19, Theorem 2.20 and Corollary 2.21, pp. 12–13, arXiv v2; Illusie,
*Grothendieck at Pisa: crystals and Barsotti–Tate groups*, §4.2(iv), pp. 16–17). The construction uses
`Lie(A^∨) ≅ R¹π_*O_A` and the extension class corresponding to the identity of `R¹π_*O_A`, descends the
rigidified vector torsor and its group law, and identifies `E(A)` with the moduli of rigidified line
bundles with connection on `A^∨` whose underlying bundle lies in `Pic⁰_{A^∨/S} ≅ A` (A2.2); the same
moduli problem on `A` gives `E(A^∨)`. The sources cite Mazur–Messing for the classification
`Hom(ω_{A^∨}, F) ≅ Ext¹(A, V(F))` over an arbitrary base and for the identification of invariant forms
with `H¹_dR`; those proofs, with base change and the Hodge filtration, are part of this target. The API
is AbelianVectorExtension.mk, AbelianVectorExtension.pushout (the universal property among
vector extensions, with kernel maps `V(u)` for `O_S`-linear `u`),
AbelianVectorExtension.baseChange, AbelianVectorExtension.invariantForms
(`ω_{E(A)} ≅ H¹_dR(A/S)` with the Hodge sequence) and AbelianVectorExtension.ext (maps of extensions
are determined by their maps on vector kernels and on `A`). *Needs:* A1.3, A2.2;
AlgebraicVectorBundles L0B, L2B; EnhancedDerivedSheaves E1.9 (`perfect_proper_pushforward`);
SchemeAndStackFoundations §§1.1 and 1.15 (descent, vector torsors), SchemeAndStackFoundations §2.6 (`qcoh_higherDirectImages`).

**Checks.**

- For the dimension-zero `A` both the vector kernel and `E(A)` are zero.
- For an elliptic curve the vector kernel has rank one and
  `ω_{E(A)}` has rank two.
- Pushing out along the zero map `ω_{A^∨} → F` gives the split
  extension `A × V(F)`.
- The canonical comparisons are `ω_{E(A)} ≅ H¹_dR(A/S)` and
  `Lie E(A) ≅ H¹_dR(A/S)^∨`; an unqualified identification `Lie E(A) = H¹_dR` has the wrong variance.
- For an elliptic curve `C` over `𝔽_p`, the Frobenius `Fr`
  acts on the line `H¹(C, O_C)` by some `a ∈ 𝔽_p`, and the additive polynomial `ψ(t) = t^p − at` on `𝔾_a`
  is not `V(u)` for a linear `u`. Pushout along `ψ` sends the class `c ∈ Ext¹(C, 𝔾_a) ≅ H¹(C, O_C)` of
  `E(C)` to `Fr(c) − ac = 0`, so it splits, and a splitting gives `h : E(C) → 𝔾_a` restricting to `ψ` on
  the kernel; then `(π, 0)` and `(π, h)` are distinct homomorphisms from `E(C)` to the split extension
  `C × 𝔾_a` over `C`. Uniqueness holds only among maps inducing some `V(u)`.

### A4.3 First de Rham cohomology

Define AbelianH1dR A for `π : A → S` as `R¹π_*(Ω^•_{A/S})`. It is locally free of rank `2g`,
commutes with arbitrary base change, and carries the natural exact sequence
`0 → ω_A → H¹_dR(A/S) → Lie(A^∨) → 0` with `ω_A = π_*Ω¹_{A/S}`. For `S` smooth over a field `k` it carries
the integrable Gauss–Manin `k`-connection, for which the Hodge filtration satisfies Griffiths
transversality. Poincaré duality gives a perfect pairing `⟨ , ⟩` between `H¹_dR(A/S)` and
`H¹_dR(A^∨/S)`. A polarization `λ : A → A^∨`, with contravariant pullback
`λ^* : H¹_dR(A^∨/S) → H¹_dR(A/S)`, induces the self-pairing `(x, y) ↦ ⟨λ^*x, y⟩` on `H¹_dR(A^∨/S)`,
perfect when `deg λ` is invertible on `S` (in particular for a principal polarization) and possibly
degenerate otherwise. Where `λ^*` is invertible this transports to `(u, v) ↦ ⟨u, (λ^*)^{-1}v⟩` on
`H¹_dR(A/S)`; no inverse or complementary isogeny of `λ` enters the pairing otherwise. Cohomological realizations carry the
inverse Tate twist (Faltings–Chai I.3, pp. 14–15; Anschütz–Le Bras, *Prismatic Dieudonné theory*,
Proposition 4.5.1, p. 53, arXiv v4, for the degree-one comparison over bounded prisms). The
relative de Rham complex is bounded on each open subset where the locally constant relative
dimension is bounded. Construct the realization and its comparisons locally on `S` and glue,
without assuming a global dimension bound. The comparison `ω_{E(A)} ≅ H¹_dR(A/S)` (A4.2) and the
dual Lie sequence give the Hodge sequence; local freeness and base change come through the extension. The
connection is built from the two-step filtration of absolute forms for `A → S → Spec k` and its
connecting map; the triple filtration gives integrability and transversality. No `p`-adic comparison
is used. The API is AbelianH1dR.mk, AbelianH1dR.hodgeSequence, AbelianH1dR.baseChange,
AbelianH1dR.pullback (contravariant in homomorphisms), AbelianH1dR.connection (on smooth `S/k`,
with horizontal pullbacks) and AbelianH1dR.dualPairing (perfect between `A` and `A^∨`; the
self-pairing `⟨λ^*x, y⟩` of `λ` on `H¹_dR(A^∨/S)` is perfect only when `deg λ` is invertible). *Needs:* A1.3, A2.2, A4.2;
SchemeAndStackFoundations Layer 3.

**Checks.**

- For an elliptic curve `H¹_dR` has rank two and `Fil¹` rank one.
- Dimension zero gives the zero bundle and zero connection.
- In characteristic `p`, `[p]^*` acts by zero on `H¹_dR` although `[p]` is an
  isogeny of nonzero degree.
- For `S = ⨿_{n≥1} Spec ℂ` and `A|_{S_n} = E^n`, the de Rham complex has nonzero degree-`n`
  forms on component `n`, so it is locally bounded but has no global upper bound.
- `H¹_dR(A × B) ≅ H¹_dR(A) ⊕ H¹_dR(B)` with both filtrations and connections.
- In characteristic `p`, on a positive-dimensional principally
  polarized `A`, the polarization `λ = [p] ∘ λ₀` has `λ^* = λ₀^* ∘ [p]^* = 0`, so its self-pairing
  `⟨λ^*x, y⟩` on `H¹_dR(A^∨/S)` is zero and not perfect. The complementary isogeny `λ₀^{-1}`, with
  `λ₀^{-1} ∘ λ = [p]`, would instead give the perfect pairing of `λ₀`; that normalization is not the
  one used.

### A4.4 The exterior structure of cohomology

Prove exteriorCohomology. (1) For every abelian scheme `π : A → S`, the sheaves `R^iπ_*Ω^j_{A/S}` and
`H^n_dR(A/S)` are finite locally free and commute with arbitrary base change; cup product gives
`R^iπ_*Ω^j ≅ ∧^i R¹π_*O_A ⊗ ∧^j π_*Ω¹` and `H^n_dR ≅ ∧^n H¹_dR`, compatibly with products and pullbacks;
the Hodge-to-de Rham spectral sequence degenerates. Exterior means that squares of degree-one classes
vanish, also in characteristic `2`. (2) For `A` of dimension `g` over an algebraically closed field
`k`, `ℓ` invertible in `k` and every `r ≥ 1`, pushing out the connected `A[ℓ^r](k)`-torsor
`[ℓ^r] : A → A` gives `Hom(A[ℓ^r](k), ℤ/ℓ^r) ≅ H¹_et(A, ℤ/ℓ^r)`, and cup product gives
`∧^n H¹_et(A, ℤ/ℓ^r) ≅ H^n_et(A, ℤ/ℓ^r)`, free over `ℤ/ℓ^r` of rank `C(2g, n)`, compatibly with
reduction from `r + 1` to `r`. In the limit `H*_et(A, ℤ_ℓ) ≅ ∧* H¹_et(A, ℤ_ℓ)` with
`H¹_et ≅ Hom_{ℤ_ℓ}(T_ℓ A, ℤ_ℓ)`, torsion-free of ranks `C(2g, n)`. The case `r = 1` is the `𝔽_ℓ`
statement, and in characteristic zero every prime `ℓ` is allowed.

Supplied by EtaleCohomologyFoundations §F.2 / `VanishingCycles.etaleKunneth`.
Apply ordinary derived étale Künneth over algebraically closed `k` to the constant finite-Tor
coefficients `ℤ/ℓ^r`, with `ℓ` invertible, retaining cup-product, pullback, base-change and
coefficient-reduction compatibility. Supplied by EtaleCohomologyFoundations §F.4 /
`VanishingCycles.classicalAdicRealization`, `VanishingCycles.adicFiniteness`.
The normalized constant tower on proper `A` satisfies uniform bounds and finite-level
finiteness, giving the derived integral limit and reductions at every level; a compact-support
formula alone does not supply the ordinary Künneth input.

The coherent part uses the Hopf structure from the group law and the universal vector extension:
universal ranks and filtered
exterior compatibility are established before base change. The étale part is an abelian-specific
computation on geometric inputs in every characteristic: Supplied by
EtaleCohomologyFoundations §F.3 / `VanishingCycles.etaleCohomologicalDimension`,
`VanishingCycles.etaleFiniteness`.
These give vanishing above degree `2g` and finite cohomology on proper `A/k` for invertible
`ℓ`, while the ordinary Künneth and integral-realization contracts just cited supply the
addition-map coproduct and the derived finite-level limit with reductions.
Over `𝔽_ℓ` the torsor `[ℓ]` gives
`dim H¹ ≥ 2g`; a bounded connected graded-commutative Hopf algebra vanishing above degree `2g` has
`dim H¹ ≤ 2g`, with equality only for the exterior algebra on `H¹`, degree-one squares zero also for
`ℓ = 2`; the coefficient sequences `0 → ℤ/ℓ → ℤ/ℓ^{r+1} → ℤ/ℓ^r → 0`, whose reductions on `H¹` are
surjective, then give freeness at every level by induction on `r`, and the limit has surjective
transitions (Milne 2022, Theorem 15.1, Lemma 15.2 and Remark 15.4, pp. 27–28;
Farb–Kisin–Wolfson, *Essential dimension via prismatic cohomology*, Corollary 2.3.5, pp. 17–18,
and Lemma 3.2.2, p. 24, arXiv v2, for the
characteristic-zero mod-`p` input; Anschütz–Le Bras, Proposition 4.5.1 and its proof, p. 53, for the
de Rham statement over a bounded prism, where the proof refers to Berthelot–Breen–Messing). The
coherent statement over an arbitrary base (local freeness, universal base change, degeneration and
square-zero multiplication in characteristic `2`) and the finite-level form of (2) for `r ≥ 2` are
not proved in the cited sources and are part of this target. For `g = 2` the de Rham ranks are
`1, 4, 6, 4, 1`; graded skew-symmetry alone does not give vanishing of degree-one squares in
characteristic `2`. *Needs:* A3.2, A4.1, A4.2, A4.3; EnhancedDerivedSheaves E1.9
(`perfect_proper_pushforward`); ComplexComparisonPartII C5.1;
Supplied by EtaleCohomologyFoundations §F.3 /
`VanishingCycles.etaleCohomologicalDimension`, `VanishingCycles.etaleFiniteness`; EtaleCohomologyFoundations §F.2.6 /
`VanishingCycles.etaleKunneth`; EtaleCohomologyFoundations §F.4.2, §F.4.4 / `VanishingCycles.classicalAdicRealization`,
`VanishingCycles.adicFiniteness`.
The étale inputs use proper `A` over algebraically closed `k`, invertible `ℓ` and the whole
constant tower with coherent derived reductions and uniform bounds.

### A4.5 Barsotti–Tate groups

Define BarsottiTate S p h: a `p`-divisible group of height `h` over a scheme `S`, for a locally
constant function `h : S → ℕ`, is an inductive system `G = (G_r)_{r ≥ 0}` of finite locally free
commutative group schemes with `rk G_r = p^{rh}`, that is of rank `p^{r·h(x)}` at every point
`x ∈ S`, and exact sequences `0 → G_r → G_{r+s} → G_s → 0` in which the first map is the
inclusion and the second is `[p^r]`. The height is determined by `G` through `rk G_1 = p^h`. A
height `h ∈ ℕ` means the constant function, as for relative dimension (Conventions); on a base with
infinitely many connected components the height function can be unbounded. Its Tate sheaf is not
its group of geometric `p`-power points in characteristic `p`. The API is BarsottiTate.ofAbelian
(`A[p^∞] = (A[p^r])_r`, of height `2g_A` for the relative dimension `g_A` of A1.1, hence `2g` in
relative dimension `g`; ModularCurves 7E PD-1 is the elliptic case), BarsottiTate.ofFormalAbelian
(for a formal abelian scheme `(A_n, φ_n)` over an adic thickening system `(S_n, ι_n)` (A0.4), the
compatible system of the `p`-divisible groups `A_n[p^∞]` over the levels `S_n`, with the transition
isomorphisms `A_{n+1}[p^∞] ×_{S_{n+1}} S_n ≅ (A_{n+1} ×_{S_{n+1}} S_n)[p^∞] ≅ A_n[p^∞]` given by
BarsottiTate.baseChange, the base change of `A[p^r]` (A3.2) and `φ_n`; every `A_n[p^∞]` has height
`2g` for the relative-dimension function `g` of FormalAbelianScheme.relativeDimension, the same on
every level; a morphism `(f_n)` of formal abelian schemes gives the homomorphisms `f_n[p^r]`,
compatible with the transition isomorphisms, and for FormalAbelianScheme.ofAbelianScheme the
system is that of the base changes of `A[p^∞]` to the levels), BarsottiTate.truncation
(`G[p^r] = G_r`, of rank `p^{rh}`), BarsottiTate.dual (Cartier duals of the levels with
transposed maps, and biduality), BarsottiTate.baseChange, and BarsottiTate.connectedEtale (over a
perfect field, or a complete henselian local base whose connected parts are finite flat at every
level, the connected–étale sequence of ModularCurves 7E PD-2 applied levelwise; not asserted over
arbitrary bases) (Katz,
*Serre–Tate local moduli*, §§1.1–1.2, pp. 139–146; Faltings–Chai I.3, pp. 14–15). The general theory
of `p`-divisible groups beyond the interfaces of A4.5–A4.5a belongs to
FiniteFlatGroupsAndIntegralPadicHodgeTheory, which imports it. *Needs:* A0.4, A1.1, A3.2, A3.5;
ModularCurves 0.2, 7.1.

**Checks.**

- For an ordinary elliptic curve over `K̄`,
  `E[p^∞] ≅ μ_{p^∞} × ℚ_p/ℤ_p`, of height two with étale height one.
- A supersingular elliptic curve gives a connected group of height two
  with no nonzero étale part.
- Dimension zero gives height zero and trivial levels.
- The dual of `μ_{p^r}` is `ℤ/p^r`, agreeing with Cartier duality of
  ModularCurves 0B.
- For `S = ⨿_{n≥1} Spec k` and the abelian scheme `A` equal to `Eⁿ` on the `n`-th component,
  `A[p^r]` has rank `p^{2nr}` there, so `A[p^∞]` has height `2n` on the `n`-th component. Its
  height function is unbounded: it is a `p`-divisible group of no constant height, and a
  definition with a single `h ∈ ℕ` excludes it.
- For the formal abelian scheme over `Spf ℤ_p` of A0.4's Checks, given by `y² + y = x³ − x` with
  `p ≠ 37`, BarsottiTate.ofFormalAbelian has the levels `E_n[p^∞]` over `ℤ/p^{n+1}`, each of
  height `2`: `E_n[p]` has rank `p²` by A3.2, although `p` is nilpotent on every level and `[p]` is
  étale on none of them. Over the constant system of a scheme `S` the system is isomorphic to the
  constant system of BarsottiTate.ofAbelian of its level zero (FormalAbelianScheme.ofConstant).

### A4.5a Truncated Barsotti–Tate groups

Define TruncatedBT S p n for a scheme `S`, a prime `p` and `n ≥ 1`. Its objects are finite
locally free commutative group schemes `G/S` killed by `p^n`, flat as fppf sheaves of
`ℤ/p^n`-modules: `im[p^{n−i}] = ker[p^i]` for `0 ≤ i ≤ n`. At `n = 1` also require exactness of
`G₀ →F G₀^{(p)} →V G₀` over `S₀ = V(p)`. Use relative scheme Frobenius, upgraded by naturality
to a group homomorphism, and define Verschiebung by Cartier dualizing Frobenius of the dual;
prove their base-change laws and `VF = [p] = FV`. Morphisms are group homomorphisms.
The locally constant height `h = TruncatedBT.height G` is determined by `rk G[p] = p^h`, and
`rk G = p^{nh}`. Provide TruncatedBT.baseChange, effective fppf descent,
TruncatedBT.cartierDual with biduality, and TruncatedBT.restrict to `G[p^m]` for
`1 ≤ m ≤ n`, preserving height. Upgrade BarsottiTate.truncation of A4.5 to this carrier,
compatibly with base change, restriction and Cartier duality (Anschütz–Le Bras, §4.6,
paragraph after Proposition 4.6.2 and facts (1)–(3), pp. 58–59, recalling Illusie 1985,
Définition 1.1 and §§1.3(e)–(f), 1.6; Stix, §8.5.2, pp. 45–47, especially Proposition 51,
for the finite-group Frobenius and Verschiebung and their agreement with the flat-affine construction).

This is the shared input carrier for A4.12 and for
FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.10. A4.5a owns the carrier, height, base change,
descent, Cartier duality, restriction and full-tower truncation, together with the canonical
Frobenius and Verschiebung of finite locally free commutative groups in characteristic `p`.
That roadmap extends this API by exact-sequence recognition in R07.1.10, coLie recognition in
R07.1.11, classification in R07.2, and generic stack and truncation smoothness in R07.2.23.
Its broader flat-affine Frobenius and Verschiebung of R07.1.1 agree with these canonical maps
on finite locally free groups, including naturality, base change and `VF = [p] = FV`.
A4.12 owns compatible mixed-characteristic polarized tower lifting with a prescribed
level-one group; its construction uses A4.CR.7.2's deformation theory.
*Needs:* A4.5; ModularCurves 0.2, 0.5; SchemeAndStackFoundations §0.29
(`SchemeFrobenius.relativeFrobenius`, `SchemeFrobenius.schemeFrobeniusTwist`).

**Checks.**

- `μ_{p^n}` and `(ℤ/p^n)_S` have height one and are Cartier dual; restriction to level `m`
  gives `μ_{p^m}` and `(ℤ/p^m)_S`.
- Over `𝔽_p`, `α_p` has `F = V = 0`, so `im F = 0` and `ker V = α_p`; it is excluded at level one.
- On `μ_p` over `𝔽_p`, `F = 0` and `V` is an isomorphism; on `ℤ/p`, `F` is an isomorphism and
  `V = 0`. Cartier duality exchanges these finite-group maps.
- `(ℤ/p ⊕ ℤ/p²)_S` over a field is killed by `p²` but fails the level-two flatness condition:
  `ker[p]` has order `p²` and `im[p]` has order `p`.
- For an elliptic curve `E/S`, `E[p^n]` has height two and rank `p^{2n}` and is the truncation
  of A4.5's tower, with the Cartier duality of ModularCurves §2.5.

### A4.6 The degree-one divided-power realization

Define AbelianPD: for a divided-power thickening `S₀ → S` in which `p` is locally nilpotent, with
quasi-coherent ideal `J` and divided powers that are locally nilpotent, and an abelian scheme `A₀/S₀`
of relative dimension `g`, a functorial locally free `O_S`-module `D(A₀)_S` of rank `2g`. For every
abelian scheme `A/S` lifting `A₀` it is identified with `H¹_dR(A/S)`, the Hodge subbundle being a
rank-`g` direct summand; the evaluation is independent of the lift and compatible with morphisms,
pullback of divided-power thickenings and duality. Over a perfect field `k` of odd characteristic `p`
the canonical divided powers of `pW_n(k)` are nilpotent, so the evaluations at `W_n(k) → k` form a
compatible system whose limit `D(A₀)_{W(k)}` is a free `W(k)`-module of rank `2g`, contravariant in
`A₀` (AbelianPD.witt). At `p = 2` the canonical divided powers of `2W_n(k)`, `n ≥ 2`, are not locally
nilpotent, so these thickenings lie outside the domain and this interface supplies no
`W(k)`-realization. The crystalline Dieudonné crystal `D(A₀[p^∞])` of A4.CR.7.2 supplies the
`W(k)`-module for every `p`. It is defined on the base-compatible thickenings, those whose divided
powers extend together with the canonical ones on `pO_S` to a common structure, which include
the Witt thickenings `W_n(k) → k`. It is compared with this evaluation on the base-compatible
thickenings with locally nilpotent divided powers. On the remaining thickenings of the domain
above only this evaluation is defined.
No general crystalline site or Dieudonné equivalence is asserted
(Faltings–Chai I.3, pp. 14–15, the Grothendieck–Messing discussion, which requires local nilpotence of
the divided powers and not only nilpotence of `J`). The construction uses universal vector extensions
and the divided-power invariance of their first cohomology, compares two lifts on a common
divided-power enlargement, proves the cocycle condition and descends; the source refers to Messing for
this construction, and its proof is part of this target. The API is AbelianPD.evaluate,
AbelianPD.liftComparison (identification with `H¹_dR` of a lift), AbelianPD.pullback,
AbelianPD.dual and AbelianPD.witt. *Needs:* A4.2, A4.3, A4.5; Mathlib `DividedPowers`.

**Checks.**

- For `J = 0` the evaluation is `H¹_dR(A₀/S₀)` with its Hodge summand.
- For an elliptic special fibre `D` has rank `2` and a lift has a rank-one
  Hodge summand.
- A nilpotent ideal whose divided powers are not locally nilpotent is outside
  the theorem; nilpotence of `J` alone does not give the lifting equivalence of A4.7.
- For the canonical divided powers on `(2) ⊂ ℤ/4ℤ`, induced from `ℤ₂`,
  `γ_{2^r}(2) = 2^{2^r}/(2^r)!` has `2`-adic valuation `1` for every `r`, so it is `2 mod 4`: the
  ideal is square-zero but its divided powers are not locally nilpotent, and the thickening is
  outside the domain. For odd `p`, on `(p) ⊂ ℤ/p²ℤ` every `γ_m` with `m ≥ 2` vanishes, and the
  thickening is inside it.
- For `p = 2`, `S₀ = Spec 𝔽₂ ⊂ S = Spec ℤ/4ℤ` with `J = (2)` and the zero divided powers
  `δ_n = 0` for `n ≥ 2` (allowed since `J² = 0`) is inside the domain: for an elliptic curve
  `E₀/𝔽₂` the evaluation is `H¹_dR` of any lift to `ℤ/4ℤ`. It is not base-compatible, since
  `δ₂(2) = 0` while the canonical `γ₂(2) = 2` on the same ideal `J = 2O_S`, so the crystal of
  A4.CR.7.2 has no value there and the comparison does not apply.

### A4.7 Grothendieck–Messing for abelian schemes

Prove grothendieckMessing. Under the hypotheses of A4.6, lifts of `A₀/S₀` to `S` are equivalent to
lifts of the Hodge filtration to rank-`g` locally direct summands of `D(A₀)_S`. A morphism lifts exactly
when its contravariant evaluation preserves the lifted summands. For a principal polarization the
perfect alternating pairing identifies polarized lifts with Lagrangian lifts of the Hodge filtration.
For a general polarization the condition is the morphism condition `D(λ₀)(Fil¹(A^∨)) ⊆ Fil¹(A)` with the
dual filtration identified; no perfect self-pairing is assumed when the degree is not invertible, and
the lifted symmetric homomorphism is a polarization by the fibrewise ampleness condition. Extra
endomorphisms impose simultaneous stability. The proof establishes the lifting equivalence of
universal vector extensions with filtrations and identifies Hom through it; the polarization
biextension translates duality into isotropy (Faltings–Chai I.3, pp. 14–15, which states the
unpolarized criterion and the principally polarized isotropy criterion; the general morphism form is
the same criterion applied to `λ₀`, and the categorical proof is part of this target, as in A4.6).
Unpolarized lifts have tangent rank `g²` and principally polarized ones `g(g + 1)/2`; for `g = 1` the
filtration lifts inside a rank-two module and extra endomorphisms impose equations. *Needs:* A2.5,
A4.2, A4.6.

### A4.CR.7.2 Crystalline Dieudonné theory

FiniteFlatGroupsAndIntegralPadicHodgeTheory consumes the three targets in this section: the
crystalline Dieudonné crystal, its variance and Tate twists, and Grothendieck–Messing deformation
theory. They are owned by this section and named in this roadmap's namespace. The consumer's Dieudonné–Manin decomposition and relative crystalline direct
images remain separate constructions of CrystallineCohomology §§CR.4.7 and CR.7.3, respectively.

**The crystalline Dieudonné crystal of a Barsotti–Tate group.** Let `p` be a prime, `S` a scheme
on which `p` is locally nilpotent, and `G` a Barsotti–Tate (`p`-divisible) group over `S` (A4.5). Its
contravariant crystalline Dieudonné crystal is `D(G) = 𝓔xt¹(G, O_{S/ℤ_p})` on the big crystalline site
of `S` over `(ℤ_p, (p), γ)`, using the base-compatible fppf crystalline site of *Small and big
crystalline sites* (CrystallineCohomology Layer CR.1), and with `G_crys(U,T) = G(U)`. In characteristic `p` this is
`CRIS_fppf(S/ℤ_p)`. Construct `D`, contravariant in `G` and
compatible with base change `S′ → S`; prove that `D(G)` is a crystal of finite locally free modules of
rank the height of `G`. When `S` has characteristic `p`, its relative Frobenius and
Verschiebung induce `F : σ*D(G) → D(G)` and `V : D(G) → σ*D(G)` with `FV = VF = p`;
here `σ` is the absolute Frobenius of `S`. On a general `p`-nilpotent base use
`D(G)` and its Hodge filtration without presupposing an absolute Frobenius of `S`. Its evaluation
`D(G)_T` on an object `(U, T)` of the big base-compatible site, a PD thickening `U ⊆ T` of an
`S`-scheme `U` (an open of `S` on the small site) whose divided powers extend with the canonical
ones on `pO_T`, is a finite locally free `O_T`-module,
with horizontal
`F` and `V` in the characteristic-`p` case and base-change isomorphisms for morphisms of thickenings.
A homomorphism `G → H` induces `D(H) → D(G)`. For
an abelian scheme `A/S`, `D(A[p^∞])` is identified with the realization of
A4.6 on the base-compatible thickenings whose divided powers are locally nilpotent, with the first
de Rham cohomology of any abelian-scheme lift on those thickenings. A4.6 alone covers the
locally PD-nilpotent thickenings that are not base-compatible.

The API:

- DieudonneCrystal.evaluate: `D(G)_T` is a finite locally free `O_T`-module for every object
  `T` of the base-compatible site.
- DieudonneCrystal.contravariant: A map `G → H` gives a map `D(H)_T → D(G)_T`.
- DieudonneCrystal.fv: The linearizations satisfy `FV = p` and `VF = p` on their
  respective domains.

*Proof sketch.* Construct `D(G)` as internal `𝓔xt¹` in the big fppf crystalline topos
(CrystallineCohomology Layer CR.1), and restrict the resulting crystal to the small Zariski
or étale site; local freeness of rank `h` is Berthelot–Breen–Messing 3.3.10, proved by reducing to truncated Barsotti–Tate
groups and the exact sequences `0 → G[pⁿ] → G → G → 0`. Apply the general coefficient evaluation maps
of CrystallineCohomology §CR.7.1 (*Finite projective crystalline coefficients*) and transport `F`
and `V` through the PD pullback isomorphisms. Check `FV` and `VF` on the appropriately Frobenius-twisted modules, and compare with A4.6
for abelian schemes through the universal vector extension. ([de Jong, *Crystalline Dieudonné module
theory via formal and rigid geometry*](https://www.numdam.org/article/PMIHES_1995__82__5_0.pdf),
Definition 2.3.2 and construction 2.3.3, pp.21–22; Berthelot–Breen–Messing, *Théorie de Dieudonné
cristalline II*, Lecture Notes in Math. 930 (1982), 3.3.6 and 3.3.10 as cited in de Jong §2.3.3;
[Panny–Robert–Sferlazza, *Hensel-lifting black-box algorithms and fast trace computation
for elliptic-curve endomorphisms*](https://www.math.u-bordeaux.fr/~damienrobert/pro/publications/articles/lifting_traces.pdf),
Appendix B, printed pp.35–36 in the 28 September 2026 author version: the Ext
construction over a `p`-nilpotent base, citing BBM Theorem 3.3.3; the Hodge
sequence, citing BBM Corollary 3.3.5; and the abelian realization, citing BBM
Theorem 2.5.6 and Proposition 3.3.7. The fppf topology is explicit in
[Madapusi–Mondal, *Perfect F-gauges and finite flat group schemes*](https://www.keerthimadapusi.com/assets/preprints/fflat.pdf), Remark 4.3.3, pp.13–14.)
*Needs:* CrystallineCohomology §CR.7.1 (*Finite projective crystalline coefficients*;
*Filtered Frobenius coefficients on semistable models*); A4.5 (*Barsotti–Tate groups*);
A4.6 (*The degree-one divided-power realization*); CrystallineCohomology Layer CR.1
(*Quasi-coherent and finite locally free crystals*).

**Checks.**

- `D(ℚ_p/ℤ_p)` over `W(k)` has rank one and `F = σ`.
- `D(μ_{p∞})` over `W(k)` has rank one and `F = pσ`.
- For `G → H` the induced crystal map runs from `D(H)` to `D(G)`, not from `D(G)` to `D(H)`.
- Evaluation over `W(k)` for perfect `k` gives the classical contravariant Dieudonné module: `W(k)`-free
  of rank `h` with `σ`-linear `F` and `σ⁻¹`-linear `V`, `FV = VF = p`.

**Dieudonné variance and Tate twists.** Over a perfect field `k` of characteristic `p`, the
evaluated contravariant crystal takes the following values: `D(ℚ_p/ℤ_p) = W(k)e` with `Fe = e`, `Ve = pe` (semilinearity understood), and
`D(μ_{p∞}) = W(k)e` with `Fe = pe`, `Ve = e`. Rationally the latter is `K₀(−1)` under `φ_{D(r)} = p^{−r}φ_D`, while
the constant group gives `K₀(0)`. Cartier duality agrees with `D(G∨) ≅ D(G)∨(−1)`. Verify the horizontal
evaluation maps and variance, not only the slopes.

*Proof sketch.* Evaluate *The crystalline Dieudonné crystal of a Barsotti–Tate group* at the Witt PD
thickening `W(k) → k` and compute it for `ℚ_p/ℤ_p` (`F` bijective) and `μ_{p^∞}` (`V` bijective). Check
Frobenius/Verschiebung and the contravariant group-map direction. Apply Cartier duality and the
declared twist convention to identify the rank-one rational modules. ([de Jong, *Crystalline
Dieudonné module theory via formal and rigid
geometry*](https://www.numdam.org/article/PMIHES_1995__82__5_0.pdf), §2.3.2–2.3.3, pp.21–22,
contravariant crystal convention;
[Scholze–Weinstein, *Berkeley lectures on p-adic geometry*](https://www.math.uni-bonn.de/people/scholze/Berkeley.pdf),
Lecture 12, printed p.99, footnote 1 in the March 2020 version: their covariant
normalization is the naive dual of the contravariant one. Dualizing its
Frobenius `σ` for `ℚ_p/ℤ_p` and `p⁻¹σ` for `μ_{p∞}` gives exactly `σ` and `pσ` here.
[Illusie, *Grothendieck at Pisa: crystals and Barsotti–Tate groups*](https://www.imo.universite-paris-saclay.fr/~luc.illusie/Illusie-Pisa5.pdf),
§2.2, pp.3–5, fixes contravariance, `FV = VF = p` and Cartier duality.)
*Needs:* A4.CR.7.2 (*The crystalline Dieudonné crystal of a Barsotti–Tate group*);
CrystallineCohomology §CR.7.1 (*Filtered Frobenius coefficients on semistable models*).

**Checks.**

- For the constant group `ℚ_p/ℤ_p`, the Witt evaluation has `F = σ` and `V = pσ⁻¹`, and its
  rationalization has slope 0 and twist 0.
- For `μ_{p^∞}`, the Witt evaluation has `F = pσ` and `V = σ⁻¹`, hence slope 1. The twist
  convention makes its rational Dieudonné module `K₀(−1)`, with its filtration jump in degree 1.
- Cartier duality exchanges these two groups and identifies `D(G∨)` with `D(G)∨(−1)`;
  double duality returns the original evaluation and cancels the two dual twist factors.
- A group homomorphism `G → H` induces the horizontal evaluation map `D(H) → D(G)`,
  compatibly with `F`, `V` and every Witt-level reduction.

**Grothendieck–Messing deformation theory.** Let `S₀ → S` be a PD thickening on which `p` is locally
nilpotent, whose divided powers are locally nilpotent and base-compatible (they extend with the
canonical ones on `pO_S` to a common structure, so that `S₀ → S` is an object of the site of
*The crystalline Dieudonné crystal of a Barsotti–Tate group*), and `G₀` a Barsotti–Tate group over
`S₀`. A
lift `G/S` of `G₀` determines a locally direct summand Hodge filtration `ω_G ⊂ D(G₀)_S` lifting the
contravariant exact sequence `0 → ω_{G₀} → D(G₀)_{S₀} → Lie(G₀^∨) → 0`. Here, for a Barsotti–Tate
group `G` over a scheme on which `p` is locally nilpotent, `ω_G` is, on an open where `p^N = 0`, the
module of invariant differentials of the level `G[p^n]`, the same for every `n ≥ N` and locally free
of finite rank, and `Lie(G^∨)` is the dual of `ω_{G^∨}` for the dual Barsotti–Tate group `G^∨`
(A4.5) (Illusie, *Grothendieck at Pisa: crystals and Barsotti–Tate groups*, §4.2, pp. 14–15).
Grothendieck–Messing:
`G ↦ (ω_G ⊂ D(G₀)_S)` is an equivalence between lifts of `G₀` to `S` and lifts of the Hodge filtration to locally
direct summands of `D(G₀)_S`; a homomorphism of Barsotti–Tate groups over `S₀` lifts exactly when its
evaluation preserves the lifted filtrations. For abelian schemes this specialises to
A4.7 on these thickenings under the identification of *The crystalline Dieudonné
crystal of a Barsotti–Tate group*.

*Proof sketch.* Construct the Hodge filtration from the universal vector extension of `G` and identify
the dual of its Lie algebra with the contravariant `D(G₀)_S`;
`Lie E(G)` itself is the covariant realization. Dualize the universal-extension
exact sequence to obtain `0 → ω_G → D(G₀)_S → Lie(G∨) → 0`. For an abelian scheme
this agrees with `Lie E(A) = H¹_dR(A/S)∨` (Illusie §4.2(iv), pp.16–17). Prove the deformation theorem by the exponential on the
nilpotent divided power ideal: lifts of `G₀` correspond to lifts of the universal extension, and these
to filtrations (Messing, Chapter V). Transport the evaluation and Hodge inclusion through the
crystalline coefficients, and verify base change and duality compatibility of the inclusion and
quotient maps. ([de Jong, *Crystalline Dieudonné module theory via formal and rigid
geometry*](https://www.numdam.org/article/PMIHES_1995__82__5_0.pdf), §3.1, pp.28–32; Proposition
3.2.1 and proof, pp.32–34, using the Messing deformation theorem; Messing, *The crystals associated
to Barsotti–Tate groups*, Lecture Notes in Math. 264 (1972), Chapter V, Theorem 1.6,
as stated with the admissibility condition of Definition V.1.4 in
Panny–Robert–Sferlazza, Appendix B, p.35, and used in de Jong's proof;
Illusie, *Grothendieck at Pisa: crystals and Barsotti–Tate groups*, §4.2(v), pp.17–18,
for the `p`-nilpotent base and locally nilpotent divided-power hypotheses.)
*Needs:* A4.CR.7.2 (*The crystalline Dieudonné crystal of a Barsotti–Tate group*);
A4.7 (*Grothendieck–Messing for abelian schemes*).

**Checks.**

- For the constant group `ℚ_p/ℤ_p` the Hodge submodule is zero, so there is a unique
  filtration lift and a unique lift up to unique isomorphism.
- For `μ_{p^∞}` the Hodge submodule is the full rank-one evaluation; the lifted group
  has the full evaluation as its Hodge submodule, compatibly with Cartier duality.
- For an ordinary elliptic special fibre the rank-two evaluation has a rank-one Hodge
  summand. Over a square-zero PD extension, its summand lifts have one tangent parameter,
  agreeing with A4.7, and a homomorphism lifts exactly when its contravariant map preserves it.
- Pullback along a compatible locally PD-nilpotent thickening transports the lift,
  Hodge inclusion and quotient together; the filtration equivalence commutes with this pullback.
- The canonical divided powers on `(2) ⊂ ℤ/4ℤ` are not locally nilpotent (A4.6's dyadic
  Check), so a square-zero ideal alone does not meet the deformation theorem's hypotheses.
- The zero divided powers on `(2) ⊂ ℤ/4ℤ` are locally nilpotent but not base-compatible
  (`δ₂(2) = 0 ≠ 2 = γ₂(2)`), so `D(ℚ₂/ℤ₂)` has no value on `Spec 𝔽₂ ⊂ Spec ℤ/4ℤ` with this
  structure and the theorem does not apply to it; for an abelian scheme A4.7 still applies there.

### A4.7a Realizations of the Serre tensor


**Lie, Tate, de Rham and crystalline comparisons** (relativeSerreTensor-lie-tate). For an
abelian scheme `A/S`, a unital action of an associative ring `R`, and a finite projective right
`R`-module `M`, put `B = M ⊗_R A` as in A1.3a. Prove the natural isomorphism of `O_S`-modules
`Lie(B/S) ≅ M ⊗_R Lie(A/S)`, where the left `R`-action on `Lie(A/S)` is differentiated from
the action on `A` and commutes with `O_S`. For a prime `ℓ` invertible on `S`, prove
`T_ℓ B ≅ M ⊗_R T_ℓ A` as lisse `ℤ_ℓ`-sheaves, with the `R`-action induced at every torsion
level. Retain the comparisons `B[ℓʳ] ≅ M ⊗_R A[ℓʳ]` and all transition maps. The tensor on
the right is already a direct summand of a finite power of `T_ℓ A`; it requires no additional
completion. Over a field these isomorphisms are Galois equivariant.

For the contravariant degree-one realizations, give the corresponding right `R`-action by
`x · r = r* x`, with `r*` denoting pullback. Prove the isomorphism
`H¹_dR(B/S) ≅ Hom_{Rᵒᵖ}(M, H¹_dR(A/S))` of `O_S`-module sheaves, respecting the Hodge
filtration and, when `S` is smooth over a field, the Gauss–Manin connection. Here Hom means the
sheaf of homomorphisms of right `R`-modules from the constant module `M`. Equivalently the
dual, covariant realization satisfies `H₁,dR(B/S) ≅ M ⊗_R H₁,dR(A/S)`. For a prime `p`
locally nilpotent on `S`, prove `B[p^∞] ≅ M ⊗_R A[p^∞]` level by level and
`D(B[p^∞]) ≅ Hom_{Rᵒᵖ}(M, D(A[p^∞]))` as finite locally free crystals on the site of
A4.CR.7.2. Retain evaluation and PD pullback, the Hodge filtration on the locally PD-nilpotent
thickenings of A4.6, and `F, V` when `S` has characteristic `p`. All comparisons are natural
in module maps and `R`-linear homomorphisms and commute with arbitrary base change within their
stated domains. Contravariant comparisons reverse these maps; no polarization or Tate twist is
inserted to change their variance.

Apply each additive realization to the split projector defining `B`. Covariant realizations
give its tensor summand; contravariant ones give the Hom summand. This deduces the comparisons
from Conrad, §7, the splitting proof of Theorem 7.2, pp. 101–102, and the realization theories of
A1.3, A4.1–A4.3 and A4.CR.7.2 with their source locators. *Needs:* A1.3, A1.3a;
A1.9(6) for the action on `Lie(A/S)`;
A4.1–A4.3 for the Tate and de Rham comparisons; A4.5–A4.6 and A4.CR.7.2 for the crystalline
comparison, with CrystallineCohomology CR.1 and CR.7.1 supplying its site and coefficient calculus.

**Checks.**

- For `M = R`, every comparison is the identity realization comparison of `A`; for `M = 0`,
  every realization is zero.
- For `M = Rⁿ`, Lie and Tate modules are the direct sums of `n` copies, as are degree-one
  de Rham cohomology and the Dieudonné crystal, with their filtrations and operators.
- For `R = ℤ` and the module map `ℤ → ℤ²`, `1 ↦ (1, 2)`, the induced morphism is
  `A → A²`, `a ↦ (a, [2]a)`. Its de Rham pullback sends `(x, y)` to `x + 2y`, testing the
  transpose and the contravariant Hom formula.
- For a supersingular elliptic curve over an algebraically closed field of characteristic
  `p`, the geometric-point `p`-adic Tate module is zero. The lisse rank-two comparison is
  restricted to `ℓ ≠ p`; the characteristic-`p` realization uses the height-two crystal.
- Finite projectivity is essential: for `R = ℤ`, `M = ℤ/p` and a positive-dimensional
  abelian variety in characteristic `p`, the fppf tensor sheaf `M ⊗_ℤ A` is zero since `[p]`
  is fppf surjective, whereas `M ⊗_ℤ Lie(A) = Lie(A)` is nonzero.

### A4.8 Effectivity of polarized formal lifts

Prove polarizedEffectivity. Over a complete Noetherian local ring `R` with maximal ideal `m`, a
compatible system of polarized abelian schemes over the `R/m^n`, together with a compatible relatively
ample line bundle after a finite faithfully flat extension when needed, is the formal completion of a
unique polarized abelian scheme over `R`. Morphisms and finite flat subgroups algebraize uniquely; the
descended polarization needs no global line bundle on `Spec R`. The proof constructs a projective scheme from the compatible ample system in arbitrary
dimension (polarizedFormalAlgebraization): over an ideal-adically complete Noetherian
ring, a cartesian system of proper schemes with compatible invertible sheaves ample on
the initial fibre is algebraized by a proper scheme and an ample invertible sheaf.
This construction is part of this target ([Stacks, Theorem 30.28.4, tag 089A](https://stacks.math.columbia.edu/tag/089A)).
It uses the coherent existence and morphism theorems of SchemeAndStackFoundations §4.10,
algebraizes morphisms by formal full faithfulness, descends along the faithfully flat cover, and algebraizes
finite kernels as finite modules; the polarization is checked on the special fibre (Faltings–Chai I.3,
pp. 14–15; Boxer–Calegari–Gee–Pilloni, proof of Lemma 9.3.4, p. 202, where effectivity is a separate
step after Serre–Tate). Formal lifts of the Barsotti–Tate group alone do not give an abelian scheme
without this step. *Needs:* A2.1, A2.6; SchemeAndStackFoundations §4.10 (`grothendieck_existence`, `algebraize_hom`);
AlgebraicModuliForArithmeticGeometry §7.8 (`properSpaceCompletionEquivalence`).

### A4.9 The Serre–Tate equivalence with structures

Prove serreTate. Let `R` be a ring in which `p` is nilpotent, `I ⊆ R` a nilpotent ideal and
`R₀ = R/I`. The functor `A ↦ (A_{R₀}, A[p^∞], can)` is an equivalence between abelian schemes over `R`
and triples `(A₀, G, ε)` of an abelian scheme over `R₀`, a Barsotti–Tate group over `R` and an
isomorphism `ε : G_{R₀} ≅ A₀[p^∞]`; morphisms are compatible pairs of homomorphisms. The equivalence
respects duality, polarizations (which must reduce to the given polarization of `A₀`) and prescribed
endomorphisms. It extends to Artin local `W(k)`-algebras, and to complete local Noetherian bases as an
equivalence of formal systems; algebraization is A4.8. The proof of full faithfulness uses Drinfeld's
argument: a large power `p^N` kills the nilpotent obstruction, and compatibility with the
Barsotti–Tate map recovers the unique lift. Essential surjectivity lifts `A₀` along successive small
extensions by A4.7, corrects the Barsotti–Tate group by a finite `p`-power kernel and recovers the
required lift as a quotient (A3.3); structures are transported by duality and the Hom criterion, and
positivity is checked on the special fibre (Katz, *Serre–Tate local moduli*, Theorem 1.2.1 and its
proof, pp. 143–146). ModularCurves 7F ST-1 is the elliptic case. An automorphism of the
Barsotti–Tate lift that is the identity on the special fibre comes from a unique automorphism of the
abelian scheme. *Needs:* A3.3, A3.4, A4.5, A4.7; ModularCurves 7.5.

### A4.10 Ordinary Serre–Tate coordinates

Define SerreTate.q: for an ordinary abelian variety `A₀` over a perfect field `k` of characteristic
`p` (working over `k̄` with descent, or after trivializing the étale part of `A₀[p^∞]` and of its dual),
and a deformation `A` over a local Artin `W(k)`-algebra `R` with residue field `k`, the bilinear map
`q_A : T_p(A₀^{et}) × T_p((A₀^∨)^{et}) → 1 + m_R`
classifying `A[p^∞]` as an extension of the étale part by the multiplicative part. Deformations
correspond to such bilinear maps, with Baer sum corresponding to multiplication; `q = 1` is the
canonical lift. A homomorphism `f : A₀ → B₀` lifts iff `q_A(x, f^∨ y) = q_B(f x, y)`; a principal
polarization `λ₀` lifts iff `q(x, λ₀ y) = q(y, λ₀ x)`, which gives a formal torus of rank `g(g + 1)/2`
(the unpolarized rank is `g²`). Its character lattice is the symmetric quotient of the two rank-`g`
étale lattices, not the rank-`2g` prime-to-`p` Tate module (Katz, *Serre–Tate local moduli*,
Theorem 2.1, pp. 148–150). The construction classifies extensions of the unique lift of the étale
part by the unique lift of the multiplicative part with Kummer classes; the Hom criterion and Cartier
duality give the symmetry relation integrally, `p = 2` included; the coordinate-free form descends
over perfect `k` before a basis is chosen. The API is SerreTate.q, SerreTate.fromPairing,
SerreTate.homCriterion, SerreTate.polarized and SerreTate.descent. *Needs:* A4.9;
SchemeAndStackFoundations Layer 4 §4.8 (formal completion).

**Checks.**

- An ordinary elliptic deformation has one parameter `q ∈ 1 + m_R`.
- A principally polarized ordinary abelian surface has `q₁₂ = q₂₁` and
  three parameters, not four.
- `q = 1` is the split extension and the canonical lift.
- A supersingular elliptic deformation is not classified by a rank-one
  étale `q`; the construction requires ordinarity.

### A4.11 Canonical Frobenius and weighted polarization equations

Prove ordinaryFrobeniusWeighted. The quotient of an ordinary deformation by its canonical
multiplicative `p`-torsion subgroup has parameter `q^p` after the Frobenius identifications of the
special fibre; the canonical lift has `q = 1`. For a symmetric homomorphism `λ₀ : A₀ → A₀^∨` on an ordinary special
fibre the lifting condition is `q(x, λ₀ y) = q(y, λ₀ x)`; in bases it is the integral weighted symmetry
equation for the matrix of `λ₀`, with no division by `p`. In genus two with paramodular polarization of
degree `p` this gives, in additive coordinates, the pattern `(X, pZ; Z, Y)` rather than an unrestricted
symmetric matrix. The proof applies the Hom criterion of A4.10 to Frobenius and Verschiebung (giving
`q ↦ q^p`) and to `λ₀`, which need not be invertible over `ℤ_p`, and distinguishes the multiplicative
`q`-equations from the additive tangent matrix (Katz, *Serre–Tate local moduli*, Lemma 4.1.2,
pp. 169–170; Pilloni, *Higher coherent cohomology and p-adic modular forms of singular weight*, §7.1,
Lemmas 7.1.1–7.1.2, author PDF pp. 38–40). At `p = 2` principal symmetry still leaves three independent
parameters for a surface. *Needs:* A3.3, A4.10.

### A4.12 Polarized finite-level lifting at odd primes

Prove oddPrimeLifting. Let `p > 2`, `O` the ring of integers of a finite extension of `ℚ_p` with residue
field `k`, and `A₀` a principally polarized abelian surface over `k`. Let `G₁` over `O` be a
principally quasi-polarized object of TruncatedBT (Spec O) p 1 (A4.5a), of height four and
order `p⁴`, together with a compatible identification `G_{1,k} ≅ A₀[p]`. Here a principal
quasi-polarization is a Cartier self-duality `λ₁` satisfying `λ₁^∨ = −λ₁`; the pairing is
strongly alternating since `p > 2`. Then there is a principally
polarized abelian scheme `A/O` lifting `A₀` with `A[p] ≅ G₁` compatibly with the given identifications.
The finite group has order `p⁴`, not rank four. The level-one truncated Barsotti–Tate structure and its
polarization compatibility are hypotheses; an arbitrary self-dual finite flat group killed by `p` is
not asserted to lift.

Prove polarizedTruncationLifting under these same hypotheses: there is a principally
quasi-polarized Barsotti–Tate group `H/O` with identifications `H_k ≅ A₀[p^∞]` and
`H[p] ≅ G₁`, preserving quasi-polarizations and agreeing over `k` at level one.
A principal quasi-polarization of a Barsotti–Tate group `H` is an isomorphism `λ : H → H^∨` onto
BarsottiTate.dual H with `λ^∨ ∘ κ_H = −λ` for the biduality `κ_H` (A4.5); its level
`λ_n : H[p^n] → H[p^n]^∨` is then a Cartier self-duality with `λ_n^∨ = −λ_n` (TruncatedBT.cartierDual,
A4.5a), the notion above for `n = 1`. `A₀[p^∞]` carries the principal quasi-polarization induced by
the principal polarization of `A₀` through the pairings `e_{p^n}` of A3.5, and an identification `f`
preserves quasi-polarizations `λ`, `λ′` when `f^∨ ∘ λ′ ∘ f = λ`.
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 extends these notions to quasi-isogenies with
multipliers.
Thus the theorem extends the prescribed finite group over `O` and the prescribed full tower
over `k` simultaneously. Its compatible higher levels use A4.5a and the polarized
Grothendieck–Messing deformation theory of A4.CR.7.2. The proof of oddPrimeLifting applies
A4.9 to this tower at every nilpotent level and then A4.8
(Boxer–Calegari–Gee–Pilloni, Lemma 9.3.4 and its proof, pp. 200–202, which use Wedhorn's lifting
theorem (2.17) for the truncated group). The compatible polarized lifting assertion over `O` is
the target polarizedTruncationLifting here. The generic unpolarized stack smoothness and
truncation smoothness of FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.23, and its
quasi-polarized level-one smoothness over `𝔽_p`, have that roadmap as their owner.
*Needs:* A3.5, A4.5, A4.5a, A4.CR.7.2, A4.8, A4.9.

**Checks.**

- If `G₁ = A[p]` for an existing principally polarized abelian surface `A/O`, then
  `H = A[p^∞]` supplies both compatible identifications, including the prescribed polarization.
- For a product of ordinary elliptic curves over `O`, its product principal polarization gives
  height four and order `p⁴` at level one; the ordinary surface has three polarized
  Serre–Tate parameters, as in A4.10.
- At `p = 2`, `α₂` with pairing `1 + xy` is skew self-dual but not strongly alternating (A3.6).
  It lies outside this theorem; level-one smoothness over `𝔽_p` alone does not supply a
  compatible polarized tower over `O`.

### A4.13 Ordinary dyadic finite-level lifting

Prove dyadicOrdinaryLifting. Let `O` be the ring of integers of a finite extension of `ℚ₂`, with
residue field `k`, and `A₀/k` a principally polarized ordinary abelian surface. Let `G₁/O` be a finite
flat group scheme killed by `2`, of order `16`, with a Cartier self-duality `λ` satisfying `λ^∨ = −λ`, and
an identification `G_{1,k} ≅ A₀[2]`. Then there is a principally polarized lift `A/O` of `A₀` with
`A[2] ≅ G₁`. The conclusion identifies the underlying torsion; it does not assert that every
prescribed `λ` lifts as the chosen principal polarization, and strong alternation (A3.6) and skew
self-duality remain distinct. The proof works with extensions of the ordinary étale part by its
multiplicative dual, identifies polarized extension classes with the integral symmetric lattice of
A4.10 at `p = 2`, and lifts successively over `O/π^n` using the formal-torus presentation of
finite-level extension classes modulo squares with its Frobenius descent; A4.9 and A4.8 then give
`A` (Boxer–Calegari–Gee–Pilloni, Lemma 10.3.1, Remark 10.3.2 and the alternative proof,
pp. 215–218). The comparison of skew self-dual ordinary finite flat extensions with the symmetric
formal-torus quotient by squares, with Frobenius descent and formal smoothness over every `O/π^n`, is
not carried out in the source and is part of this target; no averaging by `2` is used. The example
`α₂` with the pairing `1 + xy` shows that a general characteristic-two alternating lifting statement
fails; the lifted object is identified with `A[2]`. *Needs:* A3.6, A4.8, A4.9, A4.10.

### A4.14 Lifting genus-two Jacobians

Prove genusTwoJacobianLifting. In the situation of A4.12, suppose `A₀ = Jac(C₀)` with its principal
polarization, for a smooth genus-two curve `C₀`. The map from marked deformations of `C₀` to marked
principally polarized deformations of `A₀` is an equivalence of formal deformation functors. Hence a
principally polarized lift of `A₀` with a given identification of the special fibre comes from a formal
lift of `C₀`, unique up to isomorphism compatible with the markings, and effective over `O`. Since `2` is
invertible, the dual tangent map `Sym²H⁰(C₀, ω) → H⁰(C₀, ω²)` is an isomorphism of three-dimensional
spaces. The proof compares the two smooth three-dimensional deformation functors and computes the
Torelli tangent map by multiplication of canonical differentials: for a hyperelliptic genus-two curve in
odd characteristic the three products of a basis of `H⁰(ω)` form a basis of `H⁰(ω²)`; the formal
inverse-function theorem identifies the functors. The compatible relative dualizing
bundles of the smooth genus-two curve system are relatively ample, so
genusTwoFormalEffectivity applies polarizedFormalAlgebraization of A4.8 to the
curve system and algebraizes its marking and Jacobian comparison through
SchemeAndStackFoundations §4.10 `algebraize_hom`
(Boxer–Calegari–Gee–Pilloni, Remark 9.3.5, p. 202). The curve must be smooth; a decomposable
polarized surface is not a genus-two Jacobian. *Needs:* A4.7, A4.8, A4.12; SchemeAndStackFoundations Layer 4 §4.10; StableReduction Layer 2
(relative Gorenstein-curve duality and dualizing bundles); JacobianChallenge Layer D.

### Examples

For `E` ordinary over `𝔽̄_p` and `R = W(𝔽̄_p)/p^n`, the deformations of `E` are `q ∈ 1 + pR`, the canonical
lift is `q = 1`, and the quotient by `μ_p` has parameter `q^p`. For `E` over `ℂ`, `H¹_dR(E)` has the
Hodge filtration `H⁰(Ω¹) ⊂ H¹_dR` of ranks `1 ⊂ 2`, and `T_ℓ E = H₁(E, ℤ) ⊗ ℤ_ℓ`. For an abelian surface the
ranks of `H^n_dR` are `1, 4, 6, 4, 1`.

### Dependencies

A0–A3; Tau Ceti `TateModule`; StableReduction Layer 2 (relative Gorenstein-curve duality and dualizing bundles); ModularCurves 0B, 7E, 7F; JacobianChallenge Layer D; AlgebraicVectorBundles
L0B, L2B; AlgebraicModuliForArithmeticGeometry Layer 7; EnhancedDerivedSheaves E1.9;
CrystallineCohomology CR.1, CR.7.1; SchemeAndStackFoundations Layers 1–4; ComplexComparisonPartII C5.1;
Supplied by EtaleCohomologyFoundations §F.3 /
`VanishingCycles.etaleCohomologicalDimension`, `VanishingCycles.etaleFiniteness`; §F.2 /
`VanishingCycles.etaleKunneth`; §F.4 / `VanishingCycles.classicalAdicRealization`,
`VanishingCycles.adicFiniteness`; Mathlib `DividedPowers`.
A4.4 uses these geometric contracts on proper `A` over algebraically closed `k`, with
invertible `ℓ` and normalized constant coefficients at all finite levels.
A4.1 uses EtaleCohomologyFoundations §§F.0.1–F.0.3 and §F.4.1 for finite lisse sheaves,
monodromy, and the Tate module and Tate twist as lisse adic systems.


## Layer A5: Complex uniformization and families

This layer specializes ComplexTori's quotient and period-family constructions to polarized analytic
families and their algebraic comparisons. Algebraicity of a single polarized torus goes through the theta embedding, Chow's
theorem and proper GAGA, in that order. Analytic families correspond to variations of Hodge
structure; algebraization of an analytic family over an algebraic base is not asserted. The
homology and cohomology conventions, the sign of the polarizing form and the lattice duality are fixed
before the Siegel family is introduced.

### A5.1 Lattice uniformization

Define AbelianLattice A for an abelian variety `A` over `ℂ`: the tangent space `V = T₀(A^an)` at zero,
the lattice `Λ = ker(exp : V → A^an)` of rank `2g`, and the analytic isomorphism `V/Λ ≅ A^an`, where
`A^an` is the analytification of ComplexComparisonPartII C−1.1 `complexSchemeAnalytification`
and `V/Λ` is the compact complex Lie group on `AddAction.orbitRel.Quotient Λ V` supplied by
ComplexTori Milestone 1.
Here `Λ` has its subtype topology, `DiscreteTopology Λ` and `IsZLattice ℝ Λ`. `Λ` is identified
naturally with `H₁(A^an, ℤ)`, and `T_ℓ A` (A4.1) with `Λ ⊗ ℤ_ℓ`. A holomorphic
homomorphism `A^an → B^an` is exactly a complex-linear map `V → W` carrying `Λ` into the lattice of `B`,
and every holomorphic homomorphism is the analytification of a unique homomorphism of abelian varieties
(ComplexComparisonPartII `familyMorphismInterface`, part (3)). The construction shows that `A^an` is a
compact connected complex Lie group (the analytification of a smooth scheme is a complex manifold, and
the group law is holomorphic), uses Tau Ceti's Lie exponential `lieExp` with
`isLocalDiffeomorphAt_lieExp_zero` and shows that the exponential is a holomorphic surjective
homomorphism (connectedness) with discrete cocompact kernel (compactness). It proves the resulting
analytic isomorphism from the supplied orbit quotient to `A^an` and transports ComplexTori
Milestone 1's descended maps and natural `π₁` and `H₁` identifications through it (Stanford VIGRE
notes *Complex theory of abelian varieties*, Theorem 1.8 and §1.2, pp. 2–4). The lattice uses
Mathlib's `IsZLattice`; the quotient, manifold structure and generic map theory have one owner,
ComplexTori.

Transport ComplexTori Milestone 4, Integral connecting class, step 6's trivial-action torsion
equivalence along `V/Λ ≅ A^an` (Stanford VIGRE notes, §1.2, p. 3). For `n > 0`, its formula is
`Λ/nΛ ≃ (1/n)Λ/Λ`, `[λ] ↦ [λ/n]`; torsion means killed by `n`, not exact order `n`.
For `n = ℓ^r`, AbelianLattice.tate identifies analytic torsion with algebraic complex points
and proves compatibility with the transition maps `[ℓ]` on torsion and reduction on `Λ/ℓ^rΛ`,
then passes to the inverse limit to identify `T_ℓ A` with `Λ ⊗ ℤ_ℓ`.

The API is AbelianLattice.ofAbelian, AbelianLattice.homology,
AbelianLattice.map (differentiate a homomorphism; functorial) and AbelianLattice.tate. *Needs:*
A4.1; ComplexTori Milestone 1 and Milestone 4's trivial-action lattice-torsion formula;
Mathlib `IsZLattice`; Tau Ceti `lieExp`, `isLocalDiffeomorphAt_lieExp_zero`;
ComplexComparisonPartII C−1.1, C4.4.

**Checks.**

- For `E = ℂ/(ℤ + τℤ)`, `Im τ > 0`, the lattice is `ℤ + τℤ ≅ ℤ²`, not a rank-one
  complex lattice.
- Dimension zero gives `V = 0` and `Λ = 0`.
- On the supplied orbit quotient, the isomorphism to `A^an` sends `[v]` to `exp(v)`;
  multiplication by two descends from `v ↦ 2v` and acts as `λ ↦ 2λ` on the transported homology.
- For `n = 1` the killed-by-`n` subgroup is zero; for `n = ℓ^r`, multiplication by `ℓ`
  on torus torsion corresponds to reduction of lattice classes modulo `ℓ^{r-1}`.
- Multiplication by `√2` on `ℂ` does not preserve `ℤ + iℤ`, so it is not a
  homomorphism of `ℂ/(ℤ + iℤ)`.

### A5.2 Riemann forms

A Riemann form is Tau Ceti's `TauCeti.AlmostComplexStructure.IsRiemannForm J E`: for
an integral module `Λ` with an almost complex structure `J` on its realification `V = ℝ ⊗ Λ`, an
integral bilinear form `E` on `Λ` that is alternating, whose real extension is `J`-invariant
(`E(Jv, Jw) = E(v, w)`), and which is positive in the sense `E(Jv, v) > 0` for `v ≠ 0`. On a free `Λ`
these are exactly the forms polarizing Tau Ceti's effective weight-one structure
`latticeHodgeStructure` of `J`, whose Weil operator is `J` (`isRiemannForm_iff_isPolarization`,
`IsRiemannForm.polarization`). For a complex torus `V/Λ` it is applied with `Λ` the period lattice
(Mathlib `IsZLattice`) and `J` multiplication by `i`. This roadmap adds the following API on Tau
Ceti's predicate. The Hermitian form RiemannForm.hermitian, linear in the first variable, is
`H(v, w) = E(Jv, w) + i E(v, w)`, with RiemannForm.im_hermitian (`E = Im H`) and
RiemannForm.hermitian_self_pos (`H(v, v) = E(Jv, v) > 0` for `v ≠ 0`). The type of `E` is given by
its elementary divisors on `Λ` (A5.4). Principality is Mathlib's `LinearMap.IsPerfPair E`,
so the induced map `Λ → Hom(Λ, ℤ)` is an isomorphism; for an alternating form this also
makes the transpose map an isomorphism. RiemannForm.scale: a positive integer multiple of a Riemann
form is a Riemann form, and this does not preserve principality. RiemannForm.pullback: along an
injective complex-linear map carrying lattice into lattice. RiemannForm.homological: the
homological Hodge structure on `Λ = H₁` has weight `−1` and types `(−1, 0)`, `(0, −1)`, with
`H^{−1,0}` the `+i`-eigenspace of `J`; its Weil operator is `C = −J`, and the polarizing form in Tau
Ceti's sign convention `0 < Q(Cx, x)` is `Q = −E`, which satisfies `Q(Cv, v) = E(Jv, v) > 0`. This
differs from `latticeHodgeStructure`, which puts on the same lattice the weight-one structure with
Weil operator `J` and polarizing form `E`. RiemannForm.hodgeDual keeps four constructions on
`H¹ = Hom(Λ, ℤ)` apart. (i) The integral cohomological Hodge structure is the weight-one dual
`HodgeStructureOn.dual` of the homological one; it carries no form. (ii) The rational dual form is
`Q^∨(ξ, η) = Q(Q♭^{-1}ξ, Q♭^{-1}η)`, transported from `Q = −E` along `Q♭ : Λ_ℚ ≅ Hom(Λ, ℚ)`,
`x ↦ Q(x, ·)`; it polarizes the rational dual structure. (iii) When `E` is principal, `Q^∨` is integral
and unimodular on `H¹`, and the weight-one Riemann criterion
`isPolarization_of_weilOperator_invariant_on_realPoints_of_pos` applies to it. (iv) In general `Q^∨`
takes values in `(1/e)ℤ` for the exponent `e` of `Hom(Λ, ℤ)/Q♭(Λ)`, and the integral polarizing form
on `H¹` is `e · Q^∨`, to which the same criterion applies (Stanford VIGRE notes,
Definitions 1.13–1.14 and Lemma 1.16, pp. 5–6; Faltings–Chai I.6, pp. 29–30, for the Siegel cone).
*Needs:* A5.1; Mathlib `IsZLattice`, `LinearMap.IsPerfPair`; Tau Ceti `IsRiemannForm`,
`latticeHodgeStructure`, `isRiemannForm_iff_isPolarization`,
`AlmostComplexStructure`, `TauCeti.Hodge.HodgeStructureOn`, `HodgeStructureOn.dual`, `IsPolarization`,
`Polarization`, `isPolarization_of_weilOperator_invariant_on_realPoints_of_pos`.

**Checks.**

- On `ℤ + iℤ ⊂ ℂ` with `H(v, w) = v w̄`, `E(i, 1) = 1` and `E(1, i) = −1`; with the
  opposite convention the signs swap.
- `2E` is a positive integral Riemann form with lattice cokernel `(ℤ/2)²` on
  `ℤ + iℤ`, hence not principal.
- On `V = 0` positivity is vacuous and the zero form is principal.
- `−E` on a positive-dimensional torus fails `E(Jv, v) > 0`.
- The double of a principal form on a nonzero lattice is positive
  and integral but not principal; surjectivity onto the integral dual fails.
- On the Gaussian lattice, with `C = −J` and `Q = −E`,
  `Q(Cv, v) = E(Jv, v) > 0`; taking `Q = E` gives a negative value.
- For `E = 2E₀` on `ℤ + iℤ` with `E₀` principal, the rational dual form is
  `Q₀^∨/2`, with half-integral values, so it is not an integral form on `H¹`; here `e = 2`, and
  `2 · Q^∨ = Q₀^∨` is the principal integral polarizing form of the dual.

### A5.3 The Appell–Humbert theorem and algebraicity

Prove appellHumbert. Holomorphic line bundles on `V/Λ` correspond bijectively to pairs `(H, α)` of a
Hermitian form `H` with `E = Im H` integral on `Λ` and a semicharacter `α : Λ → U(1)` with
`α(λ + μ) = (−1)^{E(λ, μ)} α(λ) α(μ)`, through the factor of automorphy
`j_λ(z) = α(λ) exp(π H(z, λ) + π H(λ, λ)/2)`. Identify `H²(V/Λ, ℤ)` with the alternating forms on `Λ`
by evaluation on ordered cycles: `[λ, μ]` is the image of the oriented torus `ℝ²/ℤ² → V/Λ`,
`(s, t) ↦ sλ + tμ`. With `c₁` the class of `(i/2π)Θ` for the Chern curvature `Θ`
(ComplexComparisonPartII C5.4, `chernFubiniStudyIntersection`), `c₁(L(H, α))([λ, μ]) = −E(λ, μ)`: the
first Chern class is the homological polarizing form `Q = −E` of A5.2, not `E`. The Mumford map uses
`E` itself: `t_v^*L(H, α) ≅ L(H, α · exp(2πi E(v, ·)))`, so `φ_L(v)` is the topologically trivial
bundle with semicharacter `exp(2πi E(v, ·))`. A positive
`H` gives an ample line bundle whose third and higher powers embed the torus in projective space; a
complex torus is algebraizable iff it admits a positive Riemann form, and then the group law is
algebraic. The proof verifies the cocycle condition, computes `c₁` from the curvature of the invariant
metric `exp(−π H(z, z))` and evaluates it on ordered cycles, and
identifies the topologically trivial ambiguity with the semicharacter; for positive `H` theta functions
and their translated cubic products separate points and tangent directions; the embedding is
algebraized by Chow's theorem and the group law by proper GAGA; conversely a projective ample line
bundle pulls back to a positive `H`. GAGA is never applied to a non-algebraic compact manifold
(Stanford VIGRE notes, Theorems 1.17–1.18 and Corollary 1.20, pp. 6–8). The notes cite the full
Appell–Humbert classification and sketch the separation of points and tangents by cubic theta
products; supplying those proofs from the factors-of-automorphy computation is part of this target.
The trivial line bundle has `E = 0` and is not ample for `g > 0`; changing `α` with `H` fixed changes the
class by an element of `Pic⁰` and leaves `φ_L` unchanged. On `ℤ + iℤ` with `H(z, w) = z w̄` the invariant
metric is `exp(−π|z|²)`, the normalized curvature is `(i/2)dz ∧ dz̄ = dx ∧ dy`, and `deg L = +1` in the
complex orientation, while `E(1, i) = −1`: `c₁` takes the value `+1 = −E(1, i)` on `[1, i]`, and the
identification `c₁ = E` would give degree `−1` to an ample bundle. *Needs:* A2.3, A5.2;
ComplexComparisonPartII C4.2 (`projectiveChowNonreduced`), C4.4 (`properSourceMorphismAlgebraicity`),
C5.4 (`chernFubiniStudyIntersection`); A5.1 (lattice quotients).

### A5.4 Polarization types and the Pfaffian

Prove polarizationType. (1) An alternating form `E` on a free `ℤ`-module of rank `2g` with nonzero
determinant has a symplectic basis in which its matrix is `[[0, D], [−D, 0]]` with
`D = diag(d₁, …, d_g)`, `d_i > 0` and `d₁ | d₂ | ⋯ | d_g`; the `d_i` are unique, and
`det E = (d₁ ⋯ d_g)²`. (2) For a polarized complex abelian variety `(A, L)` the Riemann form of `L`
(A5.3) has type `(d₁, …, d_g)`, and with `d = ∏ d_i` (the empty product being `1`): `h⁰(L) = d`,
`(L^g) = g! d` and `deg λ = d²`. (3) In an algebraic family over a connected base with polarization
degree invertible, the prime-to-characteristic kernel of the polarization and its symplectic type are
locally constant; at primes dividing the degree the kernel is the finite flat group `ker λ`, not a
constant étale group of elementary divisors. The proof of (1) is the alternating elementary-divisor
theorem over a principal ideal domain; (2) combines the Pfaffian identity with A2.4 and the lattice
cokernel `Λ^*/E(Λ) ≅ ker λ`; (3) passes to the finite étale kernel locally and uses A3.7 (Stanford VIGRE
notes, §1, Definitions 1.13–1.14 and Theorems 1.17–1.18, pp. 5–8; Faltings–Chai I.1.6–1.8, pp. 4–5).
Type `(1, 2)` for `g = 2` has `d = 2`, `deg λ = 4` and `(L²) = 4`; for `g = 0`, `d = 1`. Over a field
the analogue of (1), with every `d_i = 1`, is Tau Ceti's symplectic basis theorem
`LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J`; the integral statement with
elementary divisors is the target here. *Needs:* A2.4, A3.7, A5.2, A5.3 for (2); Mathlib Smith normal form
for (1).

### A5.5 The polarized Hodge equivalence

Prove polarizedHodgeEquivalence. Analytification and `H₁` give an equivalence between complex abelian
varieties with polarizations and free finite `ℤ`-modules with a Hodge structure of weight `−1` and types
`(−1, 0)`, `(0, −1)` together with an integral alternating polarizing form; morphisms are homomorphisms
and integral Hodge morphisms (with the pullback condition when polarizations are to be preserved).
Principal polarizations correspond to unimodular forms. On cohomology the equivalence is contravariant
of weight one: `Hom(A, B) ≅ Hom_{HS}(H¹(B, ℤ), H¹(A, ℤ))`. The Hodge structures and polarizations are Tau
Ceti's `HodgeStructure` and `Polarization`; the content here is the geometric realization and the
weight and sign adapter of A5.2, in which `E` corresponds to `Q = −E` with `C = −J`. The proof uses
Tau Ceti's equivalence between complex structures on `ℝ ⊗ Λ` and effective weight-one Hodge
structures on `Λ` (`latticeHodgeStructureEquiv`) and `isRiemannForm_iff_isPolarization`, transported to the homological weight `−1` by the adapter of A5.2, takes the torus to be the lattice quotient of A5.1, algebraizes it by A5.3, identifies morphisms by linear covering lifts and A5.1,
and dualizes `H₁` to `H¹` with its sign (Stanford VIGRE notes, §§1.2–1.3, pp. 3–8; Charles, *Birational
boundedness for holomorphic symplectic varieties, Zarhin's trick for K3 surfaces, and the Tate
conjecture*, proof of Lemma 3.15, p. 516, for the Hodge-class description of Hom, which the integral
contravariant statement refines). For `A = B = E` without complex multiplication the integral Hodge
endomorphism ring is `ℤ`; a rational Hodge morphism is a quasi-homomorphism and need not be integral.
*Needs:* A5.1, A5.2, A5.3; Tau Ceti `HodgeStructure`, `HodgeStructureOn.dual`, `IsPolarization`,
`Polarization`, `AlmostComplexStructure`, `latticeHodgeStructureEquiv` and `IsRiemannForm`.

### A5.6 Analytic families and the algebraic comparison

Prove analyticFamilies. Over a complex analytic base `T`, proper smooth analytic group families with
connected fibres, equipped with a polarization of locally constant integral type, correspond to
polarized variations of integral Hodge structure of weight `−1` and types `(−1, 0)`, `(0, −1)`. The family is the quotient of its holomorphic Lie
bundle by the locally constant lattice, with zero section and group law. Over a complex manifold base,
on each Hausdorff second-countable open set where the lattice local system and Lie bundle are
trivialized, consume ComplexTori Milestone 2's quotient, projection, zero section, markings and
base change for holomorphic periods `Π_t : ℤ^{2g} → ℂ^g` whose real-linear extension is an
isomorphism on every fibre. Its compact-uniform period estimates give locally bounded fundamental
representatives, from which this target proves relative properness. Changes of lattice basis
glue the supplied quotients along monodromy using Milestone 3's linear maps.
For singular or nonreduced analytic bases the same quotient is constructed in analytic spaces, and
analyticFamilies.manifoldComparison compares its pullback to a manifold with that chart construction. For an abelian scheme over a
complex scheme of finite type, analytification gives this variation, with `H¹_dR ⊗ O^an ≅ H¹_B ⊗ O^an`,
the Hodge filtration and, over a smooth base, the Gauss–Manin connection. No converse algebraization
over an algebraic base is asserted. The proof performs the exponential and lattice construction locally
on the base and glues by the lattice monodromy; the polarization gives relative properness and the
holomorphic Hodge subbundle; for an algebraic family it uses proper coherent GAGA on the relative de Rham
complex, the fibrewise Betti comparison and the Gauss–Manin construction (Faltings–Chai I.6,
pp. 29–30, for the period-domain universal family; Stanford VIGRE notes, Theorem 1.8 and Corollary 1.20,
pp. 2–3 and 8, for the fibrewise construction). The relative statement for every analytic base (local
exponential and lattice descent, and the horizontal relative Betti–de Rham comparison) is not proved in
these sources and is part of this target. An analytic variation is not automatically an algebraic
abelian scheme over an algebraic base; the differential and the evaluation pairing are preserved, not
only ranks. *Needs:* A4.3, A5.5; ComplexTori Milestones 2–3 on the manifold-base domain;
ComplexComparisonPartII C−1.1–C−1.3, C1.9 (`properSchemeGagaPushforward`),
C3.3, C5.1 (`properDeRhamBetti`), C5.2 (`relativeBettiLocalSystem`, `GaussManin`,
`relativeDeRhamBetti`).



**Checks.**

- `E × (ℤ/2)` over a point is proper and smooth, and admits an ample pullback line bundle,
  but its disconnected fibre excludes it: the exponential misses the second component.
- Constant periods on a manifold give the product family `T × (V/Λ)` with its zero section.
- Integral changes of lattice basis give the same quotient family and satisfy the gluing cocycle;
  a period matrix with deficient real rank gives no compact fibre.

### A5.6a Torsion-pairing comparison

For the polarization λ represented by the Riemann
form E of A5.2 on `V/Λ`, prove, for `x,y∈Λ` and `n≥1`,

```text
e_{λ,n}(x/n,y/n) = exp(2πi E(x,y)/n).
```

This compares A3.5–A3.7’s pairing with A5.3’s Appell–Humbert factors
on A5.1’s lattice torsion.
On `ℤ+τℤ`, E has `E(τ,1)=1`, so the standard frame `(τ/n,1/n)` has value ζ_n.
In PEL notation `φ=2πi ψ` and `E=−ψ`, the formula is `exp(−φ(x,y)/n)`.
The integral and rational Tate-module versions of this identity have the
same sign, by passage to the compatible torsion limits of A4.1.

**Check.** On E_τ=ℂ/(ℤ+τℤ), Im τ>0,
e_(λ_E^can,3)(τ/3,1/3)=e_3^E(τ/3,1/3)=exp(2πi/3).

*Needs:* A5.1 (AbelianLattice.tate), A5.2–A5.3, A3.5–A3.7 and A4.1.
*Source:* The Poincaré divisor evaluation of A3.5, applied to the
Appell–Humbert factors of automorphy in A5.3, gives the displayed exponential;
Conrad, Polarizations §3, p.8, distinguishes evaluation orders. In genus one
this agrees with ModularForms §10D's direct theta-product calculation.


### A5.7 Degree-one realization conventions

Prove realizationConventions. For a polarized abelian variety over a field and `ℓ` prime to the
characteristic and to the polarization degree: `H¹_et(A_{K̄}, ℚ_ℓ) = V_ℓ(A)^*`; the polarization
identifies `V_ℓ(A) ≅ H¹_et(A_{K̄}, ℚ_ℓ)(1)`, and the cohomological similitude multiplier is `χ_ℓ^{-1}`.
Over `ℂ`, `H₁ = Λ`, `H¹ = Λ^*`, and the de Rham comparison carries invariant differentials to `Fil¹` in
cohomological weight one; the homological convention of A5.2 has Weil operator `−J` and polarizing
form `−E` (Tau Ceti's `latticeHodgeStructure` puts weight one, Weil operator `J` and form `E` on the
lattice instead), and cohomological duality transports this sign together with the weight. The Hodge–Tate and Sen
weight conventions are stated for their consumers and are not derived from the complex comparison. The
proof dualizes the Weil pairing (A3.7, A4.1) and tracks the cyclotomic twist; over `ℂ` it identifies
singular homology with the exponential lattice and uses the proper de Rham comparison on the Hodge
subspace (Boxer–Calegari–Gee–Pilloni, §1.8.23, p. 15). For an abelian surface `H¹` has dimension four,
while the ordinary étale `p`-part used in A4.10 has rank two. *Needs:* A3.7, A4.1, A5.1, A5.6;
ComplexComparisonPartII C5.1.

### A5.8 The Siegel universal family

Define SiegelFamily g: on the Siegel space `H_g = {Ω ∈ M_g(ℂ) : Ωᵀ = Ω, Im Ω positive definite}`, the
family `(H_g × ℂ^g)/ℤ^{2g}` with fibre `X_Ω = ℂ^g/(ℤ^g + Ωℤ^g)` over `Ω`, on ComplexTori's
standard additive orbit quotient. The standard unimodular
alternating form, `E(Ωe_i, e_j) = δ_{ij}` and `E` zero on `ℤ^g` and on `Ωℤ^g`, with
`H(z, w) = zᵀ (Im Ω)^{-1} w̄`, is a principal polarization of every fibre. `Sp_{2g}(ℤ)` acts by
`Ω ↦ (AΩ + B)(CΩ + D)^{-1}` and on fibres by `z ↦ (CΩ + D)^{-T} z`, in the column convention for the
lattice `ℤ^g + Ωℤ^g`; integral monodromy is this lattice action. A symplectic level-`N` structure, a
full level-`N` structure (A3.8) in which the matrix of the Weil pairing is the standard symplectic
matrix times a primitive `N`-th root of unity, is on this family a symplectic trivialization of the
lattice modulo `N`; for `N ≥ 3` it removes stabilizers. Nonprincipal types use their own lattice automorphism groups (Faltings–Chai I.6,
pp. 29–30). Apply ComplexTori Milestone 2 to the total space, projection and zero section, with
A5.6's polarized interpretation, for `Π_Ω(a, b) = Ωa + b` on `ℤ^g × ℤ^g`. Apply Milestone 3's
linear constructor to the `Sp_{2g}(ℤ)` action with linear maps `R_M(Ω) = (CΩ + D)^{-T}` and lattice representation
`ρ(M) = M^{-T}`. The construction here verifies the cocycle law of `R` and the period-equivariance law
`R_M(Ω) Π_Ω(v) = Π_{M·Ω}(M^{-T} v)` (checking the transpose), and identifies torsion with the lattice
modulo `N`. The API is SiegelFamily.fibre, SiegelFamily.polarization, SiegelFamily.symplecticAction
(the compatible period, lattice and fibre actions) and SiegelFamily.level. *Needs:* A3.7, A3.8, A5.2,
A5.6; ComplexTori Milestones 2–3; Mathlib `Matrix.symplecticGroup`, `Matrix.PosDef`.

The light predicate SiegelUpperHalfSpace g has intended signature
`(g : ℕ) → Set (Matrix (Fin g) (Fin g) ℂ)`, with symmetry and
positive definiteness as its real body. Its API includes the genus-one comparison,
the dimension-zero singleton and exclusion of singular imaginary part. The period
formula siegelAction M Ω is defined on all integral block matrices and all complex
period matrices using Mathlib's matrix inverse. Prove siegelAction_one and
siegelAction_translation: the identity fixes every period, and
`[[I, B], [0, I]]` sends `Ω` to `Ω + B` for symmetric integral `B`.
For symplectic `M`, siegelAction_mem asserts both invertibility of `CΩ + D` and
preservation of the Siegel space. Prove siegelAction_mul, the composition identity on that space;
the invertibility assertion is what justifies the fractional formula there
(Faltings–Chai I.6, pp. 29–30).

**Checks.**

- For the identity block matrix, siegelAction returns `Ω`; swapping the block order fails.
- The matrix `[[i, 1], [0, i]]` has positive definite imaginary part but is excluded from
  SiegelUpperHalfSpace 2 because it is not symmetric.
- For `Ω = [[i, 1], [1, i]]` and the symplectic lower-unipotent matrix
  `M = [[I, 0], [diag(1, 0), I]]`, siegelAction M Ω has entry `(2,1)` equal to
  `1/(1+i)`. The left quotient has entry `1` there, distinguishing the side of multiplication.
- In genus one, `[[1, 1], [0, 1]]` sends `τ` to `τ + 1`, while
  `[[0, −1], [1, 0]]` sends it to `−1/τ`; for `τ = i` the latter fixes `i`.
- For `g = 0`, the unique empty matrix is fixed by the action and the determinant of
  its denominator is the empty product `1`.
- For `g = 1`, `H₁` is the upper half-plane and the fibre is `ℂ/(ℤ + τℤ)` with
  invariant differential `dz` and the standard elliptic Weil pairing.
- `H₀` and the fibre are points with trivial lattices.
- A symmetric `Ω` with singular imaginary part does not give a lattice of rank
  `2g`, hence no compact torus.
- At level two `−1 ∈ Sp_{2g}(ℤ)` acts trivially on torsion and remains a
  stabilizer.

### Examples

For `Λ = ℤ + iℤ` and `H(v, w) = v w̄`, the Riemann form is principal of type `(1)`, `E(i, 1) = 1`, and the
corresponding elliptic curve has `j = 1728`. For `g = 2` and `Ω = diag(τ₁, τ₂)` the fibre is
`E_{τ₁} × E_{τ₂}` with the product polarization. For type `(1, 2)` on `ℂ²` with lattice `D ℤ² + Ω ℤ²`,
`D = diag(1, 2)`, the polarization has degree `d = 2` and `deg λ = 4`.

### Dependencies

A2–A4; Mathlib `IsZLattice`, `Matrix.symplecticGroup`; Tau Ceti Hodge library, `AlmostComplexStructure`,
`IsRiemannForm` and `latticeHodgeStructure`, `lieExp`; ComplexTori Milestones 1–3 and Milestone 4's
trivial-action lattice-torsion formula; ComplexComparisonPartII C−1.1–C−1.3, C1.9, C3.3, C4.2, C4.4, C5.1, C5.2, C5.4.


## Layer A6: Arithmetic Hom and exports

Arithmetic Hom extends Tau Ceti's field category. Faithfulness and saturation on Tate modules are
proved; Tate's surjectivity theorem is not claimed. Coefficient `ℚ`-algebras change coefficients,
never the field of definition of an abelian variety, and their quasi-isogenies have two-sided inverses.
Positivity is needed for real polarized torsors. Normal-base extension of homomorphisms and localized
torsor twists over general bases have explicit proof steps. The Hodge line is the determinant of the
invariant differentials of a given family; no moduli space is built. Throughout, `A` and `B` are
abelian varieties over a field `K` (Tau Ceti `AbelianVariety K`) unless a base `S` is named, and `g` is
the dimension of `A`.

### A6.1 The degree of a homomorphism

Define `Hom.deg f` for `f : A ⟶ B`: the rank `Scheme.Hom.finrank` of the scheme morphism of `f` at the zero
point of `B` when `f` is an isogeny (Tau Ceti `IsIsogeny`), and `0` otherwise. For an isogeny it is the
degree `[K(A) : K(B)]` of the function-field extension, inseparable degree included (Milne 2008, §10,
p. 46, and Theorem 10.9, p. 46; Remark 10.11, p. 47). Prove multiplicativity for `A`, `B`, `C` of equal
dimension: `deg(f ≫ h) = deg f · deg h`, since a composite of equal-dimensional maps is an isogeny
exactly when both factors are. The multiplication formula is `deg [n] = |n|^{2g}`, with `0⁰ = 1` in
dimension zero (A3.2); isIsogeny_iff_deg_ne_zero applies in equal dimensions; duality preserves
degree, `deg f^∨ = deg f` (A3.5). Compare with the function-field degree through
SchemeAndStackFoundations §5.2 (proper pushforward). Every endomorphism of a zero-dimensional
abelian variety has degree one. Define End.degRat, the extension to `End⁰(A)` by `deg(q) = deg(nq)/n^{2g}` for any `n > 0`
with `nq ∈ End A`, independent of `n` because `End A` is torsion-free (A3.4), and nonzero exactly on
units of `End⁰(A)`. An endomorphism with finite kernel has a quasi-inverse through the quotient
property (A3.3, A3.4). *Needs:* A3.1–A3.5; Mathlib `Scheme.Hom.finrank`; Tau Ceti `IsIsogeny`, `End`,
`mulBy`; SchemeAndStackFoundations §5.2 (proper pushforward).

**Checks.**

- On an elliptic curve `deg [2] = 4` in every characteristic.
- For `g > 0`, `deg 0 = 0` and `deg 1 = 1`; for `g = 0`, the zero endomorphism is the
  identity and has degree one.
- For the Frobenius `π` of an elliptic curve over `𝔽_p`, `deg π = p` although
  `π` is injective on geometric points; a definition by counting kernel points fails.
- For inversion, `deg [−1] = 1`, consistent with `deg [n] = n^{2g}`.

### A6.2 Faithfulness on Tate modules

Prove `homTateInjective`. For `ℓ` different from the characteristic, `Hom(A, B) → Hom_{ℤ_ℓ}(T_ℓ A, T_ℓ B)`
is injective, so `Hom(A, B)` is torsion-free; if `T_ℓ f` is divisible by `ℓ^n` then `f` is divisible by `ℓ^n`
in `Hom(A, B)`. A map with zero Tate realization kills all `ℓ`-power torsion, which is Zariski dense
(A3.2), so it is zero; this argument uses neither polarizations nor degree polynomials. Divisibility
of `T_ℓ f` by `ℓ^n` means that `f` vanishes on `A[ℓ^n]`, which is finite étale, so A3.4 applies (Milne 2008,
Lemma 10.6, p. 45). For an ordinary elliptic curve over `𝔽̄_p`, `End E` embeds in `End(T_ℓ E) ≅ M₂(ℤ_ℓ)` for
`ℓ ≠ p`; for `ℓ = p` and `E` supersingular `T_p E = 0` and injectivity fails. `Suggested.lean` states faithfulness
and the divisibility criterion as `OverField.homTateInjective`, using `OverField.tateMap`. *Needs:* A3.2, A3.4, A4.1.

### A6.3 Images of homomorphisms over the original field

Prove abelianImage. For a homomorphism `f : A → B` of abelian varieties over a field `K`, the
scheme-theoretic image `f(A) ⊆ B` is an abelian subvariety (a closed subgroup scheme which is an abelian
variety over `K`); `f` factors as a faithfully flat homomorphism `A → f(A)` followed by the closed
immersion; the formation of `f(A)` commutes with every field extension; and `f(A)` is the smallest closed
subscheme through which `f` factors, so any abelian subvariety through which `f` factors contains it.
In particular a nonzero homomorphism into an abelian variety whose only abelian subvarieties are `0`
and itself is surjective. The proof
does not take reduced identity components of kernels, which fail to be smooth over imperfect fields:
the scheme-theoretic image commutes with flat base change (Stacks, Lemma 29.26.16, tag 081I), so
`f(A)_{K̄} = f_{K̄}(A_{K̄})`; this is reduced, being the image of a reduced scheme, connected, proper, and
a group scheme, hence smooth over the perfect field `K̄` (Stacks, Lemma 39.8.4, tag 047P, and in
characteristic zero Lemma 39.8.2, tag 047N); so `f(A)` is geometrically integral and proper, an abelian
variety; `A → f(A)` is faithfully flat by A3.1 surjectiveHom_flat. No cited abelian-variety
source states this over imperfect fields; the argument above is the proof to be formalized. Over an
arbitrary base a connected kernel need not be smooth, and nothing is asserted there.
*Needs:* A3.1;
JacobianChallenge Layer E; Tau Ceti `ClosedSubgroupScheme`.

### A6.4 Simple abelian varieties

Define IsSimple A: `A` is not zero-dimensional, and every abelian subvariety of `A` (a homomorphism
`i : B ⟶ A` whose scheme morphism is a closed immersion) is zero-dimensional or an isomorphism. Prove
simpleEndDivision: if `A` is simple, every nonzero `α ∈ End A` is an isogeny and `End⁰(A)` is a division
algebra; for simple `A` and `B`, `Hom⁰(A, B) = 0` unless `A` and `B` are isogenous, in which case it is free
of rank one over `End⁰(A)` on the right and over `End⁰(B)` on the left; and `End⁰(Aⁿ) ≅ M_n(End⁰ A)`. The
proof: by A6.3 a nonzero homomorphism into a simple variety is surjective, so a nonzero endomorphism of
a simple `A` is surjective and has finite kernel. For simple `A`, `B` and nonzero `f : A → B`, `f` is
surjective, so `dim A ≥ dim B`. For the reverse inequality choose polarizations `λ_A`, `λ_B` from
ample line bundles over `K` (A2.8(1), A2.5) and `μ : A^∨ → A` with `μ ∘ λ_A = [n]` for some `n ≥ 1`
(A3.3, A3.4); then `h = μ ∘ f^∨ ∘ λ_B : B → A` satisfies `λ_A ∘ h = [n] ∘ f^∨ ∘ λ_B`, which is nonzero
because `f^∨ ≠ 0` by biduality (A2.2), `λ_B` is surjective and `Hom(B, A^∨)` is torsion-free (A3.4). So
`h ≠ 0`, its image is `A` by A6.3, and `dim B ≥ dim A`. A surjective homomorphism of abelian varieties
of equal dimension is finite and flat (A3.1), so `f` is an isogeny; complete reducibility (A6.5) is
not used. The proof then kills the finite kernel by an integer and factors through the quotient for a
quasi-inverse (A3.3, A3.4), and uses
product inclusions and projections for the matrix description (Milne 2008, §10, p. 42 for the
definition and p. 43 for the division algebra; the argument there through the connected component of
the kernel needs geometric reducedness over an imperfect field, which A6.3 and the reverse map `h`
avoid). A supersingular
elliptic curve over `𝔽̄_p` has `End⁰` the quaternion algebra over `ℚ` ramified at `p` and `∞`, a division
algebra; `E × E` is not simple (the diagonal is an abelian subvariety) and `End⁰(E × E) = M₂(End⁰ E)` is
not a division algebra. *Needs:* A2.2, A2.5, A2.8, A3.1, A3.3, A3.4, A6.3; Tau Ceti `prod`, `fst`, `snd`.

**Checks.**

- Every elliptic curve is simple: its abelian subvarieties are `0` and itself.
- `E × E′` is not simple, since `E × 0` is an abelian subvariety; a definition testing
  only isogeny factors of the same dimension would miss it.
- The zero-dimensional abelian variety is not simple; otherwise the division-algebra
  statement would fail, because its `End⁰` is the zero ring.

### A6.5 Poincaré complete reducibility

Prove `poincareReducibility`. For every abelian subvariety `B ⊆ A` there is an abelian subvariety
`B′ ⊆ A` such that addition `B × B′ → A` is an isogeny. Consequently `A` is isogenous to a product
`A₁^{n₁} × ⋯ × A_r^{n_r}` of pairwise non-isogenous simple abelian varieties, and the isogeny classes of
the `A_i` with their multiplicities are unique. The statement is over the original field, imperfect
fields included. The proof chooses an ample `L` over `K` (A2.8(1) over a field); for the inclusion
`i : B → A`, `λ_B = i^∨ φ_L i` is a polarization of `B`, so `r = λ_B^{-1} i^∨ φ_L ∈ Hom⁰(A, B)` satisfies
`r i = 1`; an integer multiple of the projector `1 − i r` has an abelian image `B′` by A6.3; then `B ∩ B′`
is finite and the sum is an isogeny; induct on dimension; uniqueness follows from A6.4
(Conrad–Feng, Theorem 7.6.1, pp. 73–74; Milne 2022, Proposition 12.1, p. 19). For non-isogenous elliptic
curves `E`, `E′`, the abelian subvarieties of `E × E′` are `0`, `E × 0`, `0 × E′` and `E × E′`; for the
diagonal of `E × E` the antidiagonal is a complement and the addition map has kernel of order `4`.
`Suggested.lean` states the complement theorem as `OverField.poincareReducibility`.
*Needs:* A2.3, A2.5, A2.8, A3.4, A6.3, A6.4.

### A6.6 The degree is a homogeneous polynomial function

Prove degreePolynomial. The function `deg : End⁰(A) → ℚ` is a homogeneous polynomial function of degree
`2g`: for every finite family `e₁, …, e_n` in `End⁰(A)`, `deg(x₁e₁ + ⋯ + x_n e_n)` is given by a homogeneous
polynomial of degree `2g` with rational coefficients. The underlying lemma on polynomial functions must
be used with a bound on degrees: if `x ↦ f(xv + w)` is a polynomial of degree at most a fixed `d` for all
`v, w`, then `f` is polynomial. The proof takes a symmetric ample divisor `D`; by the cube theorem
(A1.5) `(Σ x_i e_i)^*D` is a quadratic expression in the `x_i` in divisor classes with biadditive cross
terms; by the projection formula `deg(Σ x_i e_i) = ((Σ x_i e_i)^*D)^g / (D^g)`, also for non-finite maps,
whose top intersection vanishes; so the coefficients are rational and the degree is at most `2g`;
scaling all variables by an integer gives homogeneity; in dimension zero the function is the constant
`1` (Milne 2008, Proposition 10.13 and Lemma 10.12, p. 47). Integrality of coefficients is not inferred
from integer values. For `End E = ℤ[i]`, `deg(a + bi) = a² + b²`; on `E × E`, `deg diag(a, b) = a²b²`.
*Needs:* A1.5, A2.4, A6.1;
SchemeAndStackFoundations §5.3 (`Chow.c1`), SchemeAndStackFoundations §5.6 (intersection products), SchemeAndStackFoundations §5.2 (proper pushforward).

### A6.7 Hom is free of finite rank

Prove `homFreeFinite`. `Hom(A, B)` is a free `ℤ`-module of rank at most `4 dim A · dim B`, and for every
`ℓ` different from the characteristic, `Hom(A, B) ⊗ ℤ_ℓ → Hom_{ℤ_ℓ}(T_ℓ A, T_ℓ B)` is injective with
torsion-free cokernel; hence `End⁰(A)` is finite-dimensional over `ℚ`. This is faithfulness and
saturation, not Tate's surjectivity theorem. The proof first treats simple `A`: for a finite-dimensional
rational subspace `W ⊆ End⁰ A`, the nonzero points of `N = W ∩ End A` have degree at least one, and the
degree polynomial (A6.6) extended to `W_ℝ` is continuous at zero, so `N` is a discrete lattice
(Mathlib `instModuleFinite_of_discrete_submodule`); `N` is saturated in `End A`, and approximating a
`ℤ_ℓ`-linear relation by integers and applying A6.2 shows that `N ⊗ ℤ_ℓ` injects into `End(T_ℓ A)`, so
`dim W ≤ 4g²`; with this bound on every finite subspace, `End⁰ A` is finite-dimensional and the lattice
step applies to a basis. General `A, B` reduce to simple factors through the quasi-inverses of the
isogenies of A6.5; finite generation then gives the `ℤ_ℓ` statement and saturation from A6.2
(Conrad–Feng, Theorem 7.6.7, pp. 75–76; Milne 2008, Theorem 10.15, pp. 49–51, whose proof must use the
saturated `N = W ∩ End A` rather than an arbitrary submodule, and must prove finite-dimensionality
before choosing a rational basis). Dimension zero gives `Hom = 0`. A non-CM elliptic curve in
characteristic zero has `End E = ℤ`; a supersingular `E` over `𝔽̄_p` has `End E` a maximal order of rank
`4 = 4 · 1 · 1` in a quaternion algebra, attaining the bound. `Suggested.lean` states freeness,
finite generation and the rank bound as `OverField.homFreeFinite`. *Needs:* A6.2, A6.4, A6.5, A6.6.

### A6.8 Semisimplicity of the endomorphism algebra

Prove `endQ_isSemisimple`. If `A` is isogenous to `A₁^{n₁} × ⋯ × A_r^{n_r}` with the `A_i` simple and
pairwise non-isogenous, then `End⁰(A) ≅ ∏ M_{n_i}(D_i)` with `D_i = End⁰(A_i)` a division algebra of finite
dimension over `ℚ`, so `End⁰(A)` is a finite-dimensional semisimple `ℚ`-algebra; `End(Aⁿ) = M_n(End A)`, and
`End(A × B)` is the matrix ring `[[End A, Hom(B, A)], [Hom(A, B), End B]]`, compatibly with `T_ℓ`.
Semisimplicity is of `End⁰(A)`, not of the order `End A`. The proof transports along the isogeny, uses
`Hom⁰(A_i, A_j) = 0` for `i ≠ j` and `End⁰(A_iⁿ) = M_n(D_i)` (A6.4), finite dimension from A6.7, and Mathlib
`isSemisimpleRing_iff_pi_matrix_divisionRing` (Milne 2008, §10, p. 43). `End⁰(E × E′) = ℚ × ℚ` for
non-isogenous non-CM elliptic curves; `End⁰(E × E) = M₂(ℚ)`; for `E` with CM by an imaginary quadratic
`F`, `End⁰(E²) = M₂(F)`. *Needs:* A6.4, A6.5, A6.7; Tau Ceti `prod`; Mathlib
`isSemisimpleRing_iff_pi_matrix_divisionRing`.
The finite-dimensional semisimplicity conclusion is `OverField.endQ_isSemisimple` in `Suggested.lean`.

### A6.9 Two polynomial lemmas

Prove polynomialsFromAdicValues. Let `P = ∏(X − a_i)` and `Q = ∏(X − b_i)` be monic of the same degree
over `ℚ_ℓ`, with roots in an algebraic closure. If `|∏_i F(a_i)|_ℓ = |∏_i F(b_i)|_ℓ` for every `F ∈ ℤ[T]`,
then `P = Q`. The hypothesis extends to `F ∈ ℚ_ℓ[T]` by continuity and clearing denominators; for each
irreducible factor `f`, perturbing `f` by small constants makes the valuation of the product over its
roots grow with the multiplicity of the root orbit of `f`, while the other factors stay bounded; so every
irreducible factor has the same multiplicity in `P` and `Q`. The argument uses Galois orbits of roots,
not rationality of individual roots (Milne 2008, Lemma 10.21, p. 51). For `P = (X − 1)²` and
`Q = (X − 1)(X − 1 − ℓ)`, `F = T − 1` gives `0` for both, while `F = T − 1 − ℓ` gives `|ℓ²|_ℓ` for `P` and `0` for `Q`.

Prove multiplicativePolynomialLaw. Let `E` be a unital algebra over an infinite field `F`, and
`δ : E → F` a multiplicative homogeneous polynomial law of degree `d` with `δ(1) = 1`, compatible with
scalar extension. Let `P_α(X) = δ(X · 1 − α)`, monic of degree `d` with roots `a_i` in a splitting field.
Then `δ(G(α)) = ∏_i G(a_i)` for every `G ∈ F[T]`; for the abelian degree, `d = 2g` is even and the
conventions `δ(α − X)` and `δ(X − α)` agree. The proof splits `G = c ∏(T − b_j)` after scalar extension,
uses `δ(c · 1) = c^d` and multiplicativity, and replaces `δ(α − b_j)` by `(−1)^d P_α(b_j)`; homogeneity,
normalization and scalar extension are hypotheses, which a merely multiplicative function lacks
(Milne 2008, Lemma 10.22, p. 51). For `E = M₂(F)` and `δ = det`, `det G(M) = ∏ G(a_i)` over the
eigenvalues. The intended field-level interfaces are eq_of_padicNorm_roots_products
for monic polynomials in `(Padic ℓ)[X]` with `ℓ` prime, equal natural degree, and the
stated norm equality for every integral test polynomial, and
det_aeval_eq_prod_roots for `M : Matrix (Fin n) (Fin n) F` and `G : F[X]` over an
algebraically closed field: `det(G(M)) = ∏_{a ∈ roots(charpoly M)} G(a)`, with roots
counted with multiplicity. *Needs:* Mathlib `Padic`, `PadicAlgCl`,
`Polynomial.roots`, `Matrix.charpoly`.

### A6.10 The characteristic polynomial and the trace

Define the characteristic polynomial and trace of `α ∈ End A`: by `exists_charpoly` there is a unique
monic `P_α ∈ ℤ[X]` of degree `2g` with `P_α(r) = deg(α − [r])` for every `r ∈ ℤ`; for `g > 0`, `Tr α` is minus
the coefficient of `X^{2g−1}`, and for `g = 0` put `P_α = 1` and `Tr α = 0`. On `End⁰ A` put
`P_{α/n}(X) = n^{−2g} P_α(nX) ∈ ℚ[X]`, monic and independent of the denominator; `Tr` is `ℚ`-linear and the
constant coefficient of `P_α` is `deg α`. `P_α` is not the minimal polynomial: `P_{[n]} = (X − n)^{2g}`
(Milne 2008, Theorem 10.9, p. 46, and p. 48). The proof: A6.6 gives a rational monic polynomial of
degree `2g`, unique because a polynomial is determined by its values on `ℤ`. For an isogeny `β` the
`ℓ`-adic absolute value of `deg β` equals that of `det T_ℓ β` (both measure the `ℓ`-primary part of the
finite kernel), and both vanish for a non-isogeny; applying this to `G(α)` for every `G ∈ ℤ[T]` and the two
lemmas of A6.9 identifies `P_α` with `det(X − V_ℓ α)`. Finite generation of `End A` (A6.7) makes `α`
integral over `ℤ` by the determinant trick, so its Tate eigenvalues are algebraic integers and the
rational coefficients of `P_α` are integers. Integer values alone do not give integral coefficients.
Additivity of the trace is that of the matrix trace on `V_ℓ A`. `Suggested.lean` states
`OverField.exists_charpoly` using the finite-flat rank definition `OverField.Hom.deg`. The API is End.charpoly,
End.charpoly_eval, End.charpoly_monic, End.trace, End.charpoly_coeff_zero and End.trace_add.
*Needs:* A3.5, A4.1, A6.1, A6.6, A6.7, A6.9; Mathlib `Polynomial.funext`.

**Checks.**

- `P_{[n]} = (X − n)^{2g}` and `Tr [n] = 2gn`.
- `P_0 = X^{2g}`, since `deg(−[r]) = r^{2g}`.
- For the `q`-Frobenius `π` of an elliptic curve over `𝔽_q`,
  `P_π = X² − aX + q` with `a = q + 1 − #E(𝔽_q)`.
- For `g > 0` the minimal polynomial of `[n]` is `X − n` while `P_{[n]} = (X − n)^{2g}`;
  for `g = 0`, `P = 1` and `Tr = 0`.

### A6.11 The characteristic polynomial on the Tate module

Prove `charpolyTate`. For `α ∈ End A` and `ℓ` different from the characteristic,
`P_α(X) = det(X − V_ℓ α | V_ℓ A)`. Hence `Tr α` and `deg α` are the trace and determinant of `α` on `V_ℓ A`,
and the characteristic polynomial of `V_ℓ α` has integer coefficients independent of `ℓ`; the same holds
for `α ∈ End⁰ A` with rational coefficients. At finite level, for every `r ≥ 1` the characteristic
polynomial of `α` on the free `ℤ/ℓ^r`-module `A[ℓ^r](K^{sep})` of rank `2g` is `P_α` modulo `ℓ^r`, so
its trace there is `Tr α` modulo `ℓ^r`, compatibly in `r`. The identification is the one established
in the construction of A6.10, exported (Milne 2008, Proposition 10.20, p. 50); the finite-level form
is its reduction through `T_ℓ A / ℓ^r ≅ A[ℓ^r]` (A4.1, AbelianTate.modPow). For `ℓ = p` the
`p`-adic Tate module can have rank less than `2g` and the statement fails. For the Frobenius of
`E/𝔽_q` and every `ℓ ≠ p` the characteristic polynomial on `V_ℓ E` is `X² − aX + q`, and on `E[ℓ^r]`
its reduction modulo `ℓ^r`. `Suggested.lean` states the integral Tate-module comparison as
`OverField.charpolyTate`; extending scalars gives the rational comparison.
A single level does not determine the trace: `[1 + ℓ^r]` and `[1]` act
identically on `E[ℓ^r]`, while their traces are `2 + 2ℓ^r` and `2`. *Needs:* A4.1, A6.10.

### A6.12 Trace and degree through a subfield

Prove traceDegreeSubfield. For a subfield `F ⊆ End⁰ A` of degree `f` over `ℚ` with the same identity, `f`
divides `2g`, `V_ℓ A` is free of rank `2g/f` over `F ⊗ ℚ_ℓ`, and `Tr α = (2g/f) Tr_{F/ℚ}(α)`,
`deg α = Nm_{F/ℚ}(α)^{2g/f}` for `α ∈ F`. More generally, when `ℚ[α]` is a product of fields, `P_α` has the
same roots as the characteristic polynomial of multiplication by `α` on `ℚ[α]`, with possibly different
multiplicities. The proof decomposes `F ⊗ ℚ_ℓ = ∏ F_λ` and `V_ℓ A = ⊕ V_λ`; for a generator `α` of `F`, every
irreducible rational factor of `P_α` shares a root with the minimal polynomial of `α`, so `P_α` is a power
of it and all `V_λ` have equal rank (Milne 2008, Proposition 10.23, p. 52). A field embedded in a corner
`eAe` has a different identity and is excluded. For a CM elliptic curve with `F = End⁰ E` imaginary
quadratic, `f = 2 = 2g` and `deg α = Nm(α)`. *Needs:* A6.8, A6.11.

### A6.13 Degrees of polarized isogenies

Prove polarizedIsogenyDegree. For an isogeny `α : A → B` and a polarization `λ′` of `B`,
`α^*λ′ = α^∨ ∘ λ′ ∘ α` is a polarization of `A` and `deg(α^*λ′) = deg(λ′) · deg(α)²`; the isogeny
degree of a polarization is a square, `deg φ_L = χ(L)²`, and principal polarizations have degree one. The proof
writes `λ′ = φ_{L′}` over `K̄`, uses `α^∨ φ_{L′} α = φ_{α^*L′}` (A2.3) with `α^*L′` ample since `α` is finite,
and `deg α^∨ = deg α` (A6.1) (Milne 2008, Remark 13.9, p. 60, and Theorem 11.1, p. 54). For the principal
polarization of `E` and `α = [n]`, `deg([n]^*λ) = n⁴ = deg(n²λ)`. *Needs:* A2.3, A2.4, A2.5, A6.1.

### A6.14 Positivity of the Rosati involution

Prove rosatiPositivity. For a polarization `λ` of `A`, the form `(α, β) ↦ Tr(α β^†)` on `End⁰ A` is
symmetric and positive definite. If `g > 0` and `λ = φ_L` over `K̄` with `D` an ample divisor of `L`, then for
`α ∈ End A`
`Tr(α^† α) = 2g · (D^{g−1} · α^*D) / (D^g),`
and for rational `α` one applies this to an integral multiple. For `g = 0`, `End⁰ = 0`. The formula is
proved by Riemann–Roch: by A2.3, `φ_{L^n ⊗ α^*L} = nλ + α^∨λα = λ ∘ (n + α^†α)`; by A2.4 and A6.13 its degree
is `χ(L^n ⊗ α^*L)² = ((nD + α^*D)^g/g!)²` and also `deg λ · P_{α^†α}(−n)` with `deg λ = ((D^g)/g!)²`;
comparing the coefficients of `n^{2g−1}` gives the formula. Since `φ_{t_x^*L} = φ_L` (A2.3), the formula
holds for every translate `t_x^*D`, `x ∈ A(K̄)`. For `α ≠ 0` the image `α(A)` is a positive-dimensional
abelian subvariety (A6.3); the `x` with `α(A) + x ⊆ D` form a proper closed subset, so for some `x` the
image is not contained in the support of `t_x^*D`. Then the pullback of a local equation of `t_x^*D` is a
nonzerodivisor and `α^*(t_x^*D)` is an effective Cartier divisor, nonzero because the ample `t_x^*D`
meets `α(A)`; so the right side is positive by A2.7. The image can lie inside `D` itself, where the
pulled-back section vanishes identically and `α^*D` is not an effective Cartier divisor. Clearing denominators and polarizing gives the form statement, and positivity over `ℚ`
implies it over `ℝ` because the radical of a positive semidefinite rational form is rational (Milne 2008,
Theorem 14.3, p. 62, for the statement and formula; Milne 2022, Theorem 17.3 and Lemma 17.4,
pp. 35–36, for an alternative proof through exterior étale cohomology; Conrad, *Polarizations*,
Theorem 3.4, pp. 9–10). For an elliptic curve with principal `λ`, `α^† = α̂` and `Tr(αα^†) = 2 deg α > 0`; for
`End E = ℤ[i]`, `Tr((a + bi)(a − bi)) = 2(a² + b²)`. On `E × E` with the product polarization,
`D = E × {0} + {0} × E` and the non-isogeny `α(x, y) = (x, 0)`, the image `E × {0}` lies in `D`; for the
translate by `(a, b)` with `b ≠ 0`, `α^*(t_{(a,b)}^*D) = {−a} × E`, and the formula gives
`Tr(α^†α) = 4 · 1/2 = 2`, the trace of the idempotent `diag(1, 0)` on `V_ℓ E ⊕ V_ℓ E`. For every nonzero rational
`n × n` matrix `x`, `trace(x xᵀ) = ∑_{i,j} x_{ij}² > 0`; the case `n = 0` has no
nonzero matrix. This is the matrix positivity check for the transpose involution.
*Needs:* A2.3, A2.4, A2.7, A3.9, A6.3, A6.10, A6.13.

### A6.15 Rational Néron–Severi and the ample cone

**The Rosati operator adapter and internal square roots.** Prove rosatiRegularRepresentation:
for a polarized abelian variety over any field, extend `†` and the geometric trace to
`E = ℝ ⊗_ℚ End⁰(A)`. The trace `t : E → ℝ` is linear, satisfies `t(xy) = t(yx)` and
`t(x^†) = t(x)`, and gives the positive definite inner product `⟨x,y⟩ = t(x y^†)` by A6.14.
Left multiplication `s ↦ L_s` is a faithful real-algebra representation on this finite-dimensional
real Hilbert space, with `L_{s^†} = L_s^*`. Use the norm induced by this inner product for the operator
adapter. Define `IsRosatiPositive t s` intrinsically by `s^† = s` and
`t(s x x^†) > 0` for every `x ≠ 0`; thus `L_s` is positive definite.
For `s` with `IsRosatiPositive t s`, prove `rosatiPositiveSquareRoot`: `s` is a unit, and there is
a unique `r ∈ E` with `IsRosatiPositive t r` and `r² = s`; it is a unit, `r` and `r^{-1}` belong to
`ℝ[s]`, and both commute with every element of `E` commuting with `s`. No unit hypothesis on `s` is
needed: `s x = 0` gives `t(s x x^†) = 0`, hence `x = 0`, so `L_s` is injective, hence bijective in
finite dimension, and a one-sided inverse in a finite-dimensional algebra is two-sided. These
statements apply to any finite-dimensional real algebra with a real-linear involution and a cyclic,
involution-invariant linear trace satisfying `t(x x^†) > 0` for `x ≠ 0`; `Suggested.lean` states
this abstract form as `rosatiPositiveSquareRoot`, with the hypotheses of `realRosatiDecomposition`.

By Mathlib's spectral theorem `L_s` has an orthonormal eigenbasis with eigenvalues
`λ₁, …, λ_k > 0` (distinct values listed once). Lagrange interpolation gives `p ∈ ℝ[X]` with
`p(λ_i) = √λ_i`; then `p(L_s)` is diagonal in that basis with entries `√λ_i`, so it is positive
definite with square `L_s`, and `p(L_s) = L_{p(s)}` because `s ↦ L_s` is an algebra map. Put
`r = p(s)`. A positive self-adjoint `r′` with `r′² = s` commutes with `s`, so `L_{r′}` preserves
each eigenspace of `L_s` and acts on the `λ_i`-eigenspace as a positive operator squaring to `λ_i`,
hence as `√λ_i`; faithfulness gives `r′ = r`. Invertibility follows from the positive spectrum,
and polynomial evaluation gives commutant compatibility. The same argument with `1/√z` gives the inverse in
`ℝ[s]`. This construction precedes the matrix normal form (Voight, *Quaternion algebras*, v0.9.15,
§8.4.8, p. 117, for the regular-representation positivity convention).
*Needs:* A3.9, A6.7, A6.11, A6.14.

**Checks.**

- In `M_n(ℝ)` with transpose and matrix trace, the inner product is the sum of entrywise products,
  and the internal square root agrees with the positive symmetric matrix square root.
- For `s = diag(2, 3)`, the root is `diag(√2, √3)` in `M₂(ℝ)`; an internal real square root need
  not lie in `M₂(ℚ)`.
- Every matrix commuting with `s = diag(4, 4, 9)` commutes with its root `diag(2, 2, 3)` and its
  inverse, including all matrices on the repeated-eigenvalue block.
- `diag(1, 0)` is self-adjoint and nonnegative but fails strict positivity, since `x = e₂₂` gives
  `trace(diag(1, 0) e₂₂ e₂₂ᵀ) = 0`; it is also not a unit. In `E = ℝ`, `s = 2` is strictly positive
  and the theorem returns `r = √2` with inverse `1/√2`, with no separate unit hypothesis.
- For the dimension-zero abelian variety, `E = 0`, positivity is vacuous and its unique element
  is its own square root and a unit.

**Real division algebras.** Prove realCentralDivisionAlgebra: every associative
finite-dimensional real division algebra is isomorphic as a real algebra to `ℝ`, `ℂ` or
`ℍ[ℝ]`. The central case is not reproved here: Tau Ceti's
`TauCeti.nonempty_algEquiv_real_or_quaternion` already gives `ℝ` or `ℍ[ℝ]` when the centre is `ℝ`,
by the quadratic minimal-polynomial and anticommuting-partner argument
(Voight, v0.9.15, Theorem 3.5.1 and Corollary 3.5.9, pp. 36–37). The target is the reduction to it.
The centre `Z` of `D` is a field, finite over `ℝ`, so Mathlib `Real.nonempty_algEquiv_or` gives
`Z ≅ ℝ` or `Z ≅ ℂ` as real algebras. If `Z ≅ ℝ`, the real structure is central and the Tau Ceti
theorem applies. If `Z ≅ ℂ`, view `D` as an algebra over `ℂ` through `Z`; it is finite-dimensional,
hence integral, over the algebraically closed field `ℂ`, and a domain, so Mathlib
`IsAlgClosed.algebraMap_bijective_of_isIntegral` makes `ℂ → D` bijective. Since `Z ≅ ℂ` is
`ℝ`-linear, restricting scalars gives `D ≅ ℂ` as real algebras; in particular a
finite-dimensional central division algebra over `ℂ` is `ℂ`.
*Needs:* Tau Ceti `TauCeti.nonempty_algEquiv_real_or_quaternion`; Mathlib
`Real.nonempty_algEquiv_or`, `IsAlgClosed.algebraMap_bijective_of_isIntegral` and the
finite-dimensional algebra and quaternion APIs.

**Checks.**

- `ℍ[ℝ]` is a central real division algebra of dimension `4`.
- `M₂(ℝ)` is central simple but has nonzero zero divisors, so it is excluded by the division
  hypothesis.
- `ℂ` has centre `ℂ` and real dimension `2`; it occurs in the general classification but
  is not central over `ℝ`.
- `ℂ ⊗_ℝ ℍ[ℝ] ≅ M₂(ℂ)` is finite-dimensional over `ℝ` with centre `ℂ` but has zero divisors; the
  complex-centre branch applies only under the division hypothesis, where it forces commutativity.

**The real Rosati normal form and positivity comparison.** Prove `realRosatiDecomposition`:
for `E` and `t` as above, construct a real-algebra isomorphism
`E ≅ ∏ M_{r_i}(ℝ) × ∏ M_{c_j}(ℂ) × ∏ M_{h_k}(ℍ[ℝ])` that sends `†` to transpose on the real
factors and conjugate transpose on the complex and quaternionic factors. The index sets are finite
and block sizes positive; the zero algebra has no blocks. More generally, finite dimension,
real-linearity of the involution, the cyclic and involution-invariant trace identities, and
`t(x x^†) > 0` for nonzero `x` are the hypotheses of this normal-form theorem.
Under this isomorphism, `IsRosatiPositive t s` is equivalent to positive definiteness of every
self-adjoint matrix factor. On quaternionic columns, positive definiteness means
`Re(∑_{i,j} v_i^* s_{ij} v_j) > 0` for `v ≠ 0`, together with conjugate-transpose symmetry.
In noncommutative applications, “totally positive” means this condition in every factor.

The positive-involution normal form is proved here, using Tau Ceti's `TauCeti.skolemNoether`
and `TauCeti.exists_unit_conj_of_algEquiv` for Skolem–Noether, realCentralDivisionAlgebra (over Tau Ceti's central case) for the
real classification, and Mathlib
`IsSimpleRing.exists_algEquiv_matrix_of_isAlgClosed` for complex central factors. The faithful regular
representation carries `†` to the operator adjoint, so its regular trace is positive on `x x^†`;
positivity forces semisimplicity and prevents the involution from exchanging simple factors.
Their centres are `ℝ` or `ℂ`. On each matrix factor the positive involution is adjoint to a definite
Hermitian form; rescale its defining form to be positive and conjugate by its internal positive
square root to obtain the standard adjoint. In that normal form, the original `t` is a positive
multiple of the real matrix trace on each factor. This gives the intrinsic positivity comparison
without identifying geometric trace with reduced trace. `Suggested.lean` states the general
positive-involution normal form as `realRosatiDecomposition`, using `IsRosatiPositive`, for an
abstract real algebra with involution and trace; its geometric instance `E = ℝ ⊗_ℚ End⁰(A)` with
the Rosati involution needs the dual abelian variety and the polarization (Voight, §8.4.5–§8.4.9, pp. 116–118;
Lipnowski–Tsimerman, §4.3.2 and Proposition 4.10, pp. 19–20, for the resulting cones).
*Needs:* the operator adapter and square-root target above; realCentralDivisionAlgebra;
Tau Ceti `TauCeti.skolemNoether` and `TauCeti.exists_unit_conj_of_algEquiv`;
Mathlib `IsSimpleRing.exists_algEquiv_matrix_of_isAlgClosed`.

**Checks.**

- Transpose on `M_n(ℝ)` already has the specified normal form; the positive elements are the
  positive definite symmetric matrices.
- Conjugate transpose on complex and quaternionic factors gives the positive definite Hermitian
  cones. On `ℍ[ℝ]` itself, the self-adjoint elements are real scalars and positivity means `s > 0`.
- For `J = diag(1, −1)` on `M₂(ℝ)`, the involution `x^† = J^{-1} xᵀ J` has
  `trace(e₁₂^† e₁₂) = −1`; it fails the positivity hypothesis despite semisimplicity.
- Swapping the factors of `ℝ × ℝ` sends `e = (1, 0)` to `(0, 1)`, so `t(e e^†) = 0` for every
  linear trace and violates strict positivity.

**The geometric ample cone.**

Prove rationalNSAmpleCone. Over an algebraically closed field, `φ` induces
`NS(A) ⊗ ℚ ≅ Hom⁰(A, A^∨)^{sym}`, the rationalization of the integral isomorphism
`NS(A) ≅ Hom(A, A^∨)^{sym}` of A3.13, in every characteristic, and `θ_λ([L]) = λ^{-1} φ_L` identifies
`NS(A)_ℚ` with the Rosati-fixed part of `End⁰ A`. For symmetric `f` the bundle `(id, f)^*P` has `φ = 2f`;
dividing its class by `2` after rationalization gives only the rational statement, and the integral
class with `φ = f` is the one supplied by A3.13. Lipnowski–Tsimerman's half-normalization `θ′ = θ/2` is a
separately named scalar adapter. An integral class is ample iff `IsRosatiPositive t (θ_λ([L]))`;
over `ℝ` the ample cone is the product of the positive definite Hermitian matrix cones under
`realRosatiDecomposition`. The proof: the integral isomorphism is A3.13, and
tensoring with `ℚ` gives the first statement; the intrinsic positivity comparison and internal
square roots above identify the positive symmetric cone;
the component containing `λ` is the ample cone by the degree and intersection computation (Conrad,
*Polarizations*, Example 2.2 and Lemma 2.3, pp. 6–7; Lipnowski–Tsimerman, Lemma 4.6 and
Propositions 4.9–4.10, pp. 17–20). *Needs:* A2.10, A3.9, A3.13, A6.14;
`realRosatiDecomposition`, `rosatiPositiveSquareRoot`.

**Checks.**

- For `L` defining `λ`, `θ([L]) = 1` and the half-normalization gives `θ′([L]) = 1/2`.
- For `E²` with `End E = ℤ` and product polarization, the real ample cone is the positive definite
  symmetric `2 × 2` matrices.
- In positive dimension `−[L]` maps to `−1`, which fails intrinsic positivity; the inverse of an
  ample line bundle is not ample.

### A6.16 Finiteness of the Néron–Severi group

Prove neronSeveriRank. `NS(A)` is torsion-free of finite rank at most `4g²`, through its injection into
`Hom(A, A^∨)` (A2.10, A6.7). The geometric group is computed after base change to `K̄`; its Galois
invariants are not identified with `NS(A)` without a descent statement. Hence `ρ(A) ≤ 4g²`, `ρ(E) = 1`, and
for `E` over an algebraically closed field of characteristic zero with `End E = ℤ`, `ρ(E²) = 3` from the
symmetric `2 × 2` rational matrices (A6.15) (Conrad, *Polarizations*, Lemma 2.3, pp. 6–7; Milne 2022,
Corollary 12.8, p. 22). *Needs:* A2.10, A6.7, A6.15.

### A6.17 Geometric and reduced traces

Prove reducedTraceComparison. For simple `A` with `D = End⁰ A`, centre `Z` of degree `e` over `ℚ` and
`dim_Z D = m²`, the geometric trace on `D` is `(2g/(em)) Trd_{D/ℚ}`; for a product of matrix factors it is
the sum of the factor traces with the actual multiplicities. A positive involution on a CM-field factor
restricts to complex conjugation; this presupposes that the factor is a CM field. The proof extends
scalars to a splitting field, writes `V_ℓ A` as a sum of standard `m`-dimensional matrix modules, uses
rationality of `P_α` (A6.11) to make the embedding multiplicities equal, and fixes `2g/(em)` by the total
dimension; on a CM field, positivity (A6.14) excludes every involution but conjugation
(Lipnowski–Tsimerman, Remark 4.8, p. 18, and §4.5 before Proposition 4.16, pp. 21–22). For a non-CM
elliptic curve the geometric trace of `1` is `2` while the reduced trace is `1`. *Needs:* A6.8, A6.12,
A6.14.

### A6.18 Automorphisms of polarized abelian varieties

Prove polarizedAutomorphisms. (1) For a polarized abelian variety `(A, λ)` over a field, `Aut(A, λ)` is
finite, and over an algebraically closed field the polarization-preserving automorphism group scheme is
finite étale. (2) If `n ≥ 3` and an automorphism of `(A, λ)` is the identity on the finite group scheme
`A[n]`, it is the identity; when `n` is not divisible by the characteristic, `A[n]` is étale and it
suffices that the automorphism fix the points `A[n](K̄)`. (3) For a polarized abelian scheme over any base the
polarization-preserving Isom functor is unramified, and an automorphism that is the identity on a full
level-`N` structure (A3.8), `N ≥ 3` invertible, is the identity; so full level `N ≥ 3` is a rigid level
structure in the sense of AlgebraicModuliForArithmeticGeometry `rigidLevelStructure`. The test on points in (2) needs `n`
prime to the characteristic: for the supersingular curve `y² + y = x³` over `𝔽̄₂`, `E[4](𝔽̄₂) = 0`, so
every automorphism fixes the points of `E[4]`, while `α : (x, y) ↦ (ζx, y)` with `ζ³ = 1, ζ ≠ 1` is a
nontrivial automorphism preserving the principal polarization; it is not the identity on the group
scheme `E[4]`, since `deg(α − 1) = 3`, while an endomorphism killing `E[4]` is divisible by `4` (A3.4)
and has degree divisible by `16`. The proof of (1): `α ∈ Aut(A, λ)` iff `α^†α = 1`, so `Tr(α^†α) = 2g` and `α` lies in the
intersection of the lattice `End A` (A6.7) with the compact ellipsoid `{x ∈ End⁰(A)_ℝ : Tr(x^†x) = 2g}`
(A6.14), which is finite. For (2): `α − 1` kills `A[n]`, so `α − 1 = nβ` with `β ∈ End A` (A3.4);
the eigenvalues of `α` (A6.11) are roots of unity of the form `1 + nπ` with `π` an algebraic integer, hence
equal to `1` by eq_one_of_root_of_unity; so `β` is nilpotent; `β^† = (α^{-1} − 1)/n` commutes with `β`, so
`β^†β` is nilpotent and `Tr(β^†β) = 0`, and positivity gives `β = 0`. (3) follows from (2) on geometric
fibres and A1.2 (Milne 2008, Proposition 14.4, p. 62, and Lemma 14.5, p. 63; Olsson, Theorem 2.1.11 and
its proof, pp. 301–302; Kass, Theorem 8, p. 7). In Milne's proof of (1) the compact set must be the
ellipsoid, not `End(A) ⊗ ℝ`, and in (2) the nilpotence of `β^†β` uses that `β` and `β^†` commute;
Milne states (2) on the points `A[n](k̄)` for every `n ≥ 3`, a form that needs `n` prime to the
characteristic. Represent the zero-preserving Isom functor using A0.3(4)
`homAndIsomSchemes` and A1.2. For polarizations `λ` on `A` and `μ` on `B`, the equation
`f^∨ ∘ μ ∘ f = λ` cuts out a closed subfunctor by equality of morphisms to the separated dual,
using the Hom scheme's composition and A2.2's dual-map operation. This condition preserves
the polarization, rather than a chosen line-bundle class. Over a field the graph bundles
of A2.6 give projective presentations; A1.2 gives unramifiedness, and (1) gives finitely many
geometric points. The resulting scheme, locally of finite type over the field, is therefore
finite étale. Over arbitrary bases, descend the construction and unramifiedness from
locally Noetherian approximations, with the polarizations and their equations retained.
For `E` with
`j = 1728` over `ℂ`, `Aut(E, λ) = μ₄` and `[i]` acts nontrivially on `E[3]`. *Needs:* A1.2, A3.4, A3.8, A6.7,
A6.11, A6.14; A0.3(4) (`homAndIsomSchemes`), A2.2, A2.6;
AlgebraicModuliForArithmeticGeometry §5.2; ModularCurves 0.5 (approximation and descent).

Prove the algebraic tool eq_one_of_root_of_unity: over a field `F` of characteristic
zero, if `π` is integral over `ℤ`, `n : ℤ` satisfies `3 ≤ n`, `ζ = 1 + nπ`, and
`ζ^m = 1` for some `m : ℕ` with `0 < m`, then `ζ = 1` (Milne 2008, Lemma 14.5,
p. 63). At `n = 2`, `ζ = −1`, `π = −1`, `m = 2` satisfy the remaining hypotheses
and the conclusion fails. As an interface on the field carrier, prove
eq_one_of_finiteOrder_congruence: if `α : End A` has `α^m = 1` for `m > 0` and
`α = 1 + n • β` for some `β : End A` and integer `n ≥ 3`, then `α = 1`.
Statement (1) above supplies finite order for polarized automorphisms.

**Checks.**

- On `E/ℂ`, let `L = O(P)` with `2P ≠ 0`. Inversion preserves `φ_L` but pulls `L` back to
  `O(−P)`, a different line-bundle class; it belongs to the polarization-preserving group.
- On the elliptic curve with `j = 1728` over `ℂ`, the polarization-preserving automorphism
  scheme has four reduced points, and `[i]` acts nontrivially on `E[3]`.
- At level two, inversion fixes `E[2]` but is not the identity over `ℂ`; the bound `N ≥ 3`
  cannot be dropped.

### A6.19 Orbits of principal polarizations

Prove polarizationOrbits. Over `K̄`, fix a principal polarization `λ₀`. Principal polarizations
correspond to the Rosati-symmetric, totally positive units `s = λ₀^{-1}λ` of `End A`, and isomorphism
classes of principally polarized structures on `A` are the orbits of `s ↦ u^†su` for `u ∈ (End A)^×`. For `Eⁿ`
with `End E = ℤ` this is the `GL_n(ℤ)`-congruence action on positive definite unimodular integral symmetric
matrices; for a simple `A` whose endomorphism ring is a maximal order in a CM field the classes are the
totally positive units of the real suborder modulo norms `u ū`. These examples need the stated
endomorphism order and an existing `λ₀`. The proof identifies `Hom(A, A^∨)` with `End A` through `λ₀^{-1}`.
A principal `λ` gives a unit `s`, Rosati-symmetric because `λ` is symmetric, and totally positive by the
ample-cone criterion of A6.15 applied to an ample line bundle defining `λ`. Conversely, for such an `s`
the isomorphism `f = λ₀ ∘ s` is symmetric, since `f^∨ ∘ κ_A = λ₀ ∘ s^† = f`; A3.13 gives a line bundle
`L` with `φ_L = f`, the criterion of A6.15 applied to `θ_{λ₀}([L]) = s` makes `L` ample, so `f` is a
polarization (A2.5), principal because it is an isomorphism. An isomorphism `u` carries `λ` to
`u^∨ ∘ λ ∘ u` (A2.3, A6.13), which is `s ↦ u^†su` (Lipnowski–Tsimerman, Proposition 4.11 and
Examples 4.12–4.13, pp. 19–20). The bundle `(id, f)^*P` has Mumford map `2f`, of degree `2^{2g}`, so for
`g > 0` it does not realize the principal `f`. On `E²` the identity matrix gives the product
polarization; `2I` gives the polarization `2λ₀`, of degree `d = 4` with `deg 2λ₀ = 16`, which is
not principal. *Needs:* A2.3, A2.5, A3.13, A6.13, A6.15, A6.17.

### A6.20 Full-level descent of homomorphisms

Prove homDescentFullLevel. For abelian varieties `A, B` over `K` and `n ≥ 3` not divisible by the
characteristic, every homomorphism `A_{K̄} → B_{K̄}` is defined over the field `K(A[n], B[n])`; in particular
all geometric endomorphisms are defined over the `n`-torsion field. To descend polarizations one also
uses the dual `n`-torsion pairing and `μ_n`; a polarization is not assumed to come from a rational ample line
bundle. The proof: the Galois action on the finite free lattice `Hom(A_{K̄}, B_{K̄})` (A6.7) factors through
a finite quotient; an element `σ` fixing both `n`-torsion groups satisfies `σf − f = 0` on `A[n]`, so it acts
on Hom as the identity modulo `n` (A3.4); the kernel of `GL_r(ℤ) → GL_r(ℤ/n)` has no nontrivial element of
finite order for `n ≥ 3` (by eq_one_of_root_of_unity) (Tsimerman, *The André–Oort conjecture for `A_g`*,
proof of Lemma 4.1, pp. 384–385, citing Silverberg; Milne 2008, Lemma 14.5, p. 63). For `n = 2` the
statement fails: inversion acts trivially on `2`-torsion and nontrivially on a twisted Hom lattice.
*Needs:* A3.4, A3.7, A6.7.

### A6.21 Frobenius semisimplicity

Prove frobeniusSemisimple. For `A` over `𝔽_q`, the `q`-Frobenius `π` is central in `End⁰(A)` (endomorphisms
over `𝔽_q`), satisfies `π^†π = q` for every polarization, and `ℚ[π]` is a product of number fields; `π` and its
powers act semisimply on `V_ℓ A` for `ℓ ≠ p`, and on any faithful characteristic-zero realization carrying
the same `End⁰` action. The proof: every endomorphism over `𝔽_q` commutes with Frobenius; the adjoint of
`π` is Verschiebung and their composite is `[q]`; `ℚ[π]` is a commutative subalgebra stable under the
positive involution, hence reduced, and its representations are semisimple (Milne 2022, §19, pp. 40–42;
Kisin–Madapusi Pera–Shin, *Honda–Tate theory for Shimura varieties*, §§2.1.5–2.1.7, pp. 22–23). Centrality
is for endomorphisms over `𝔽_q`; geometric endomorphisms defined only after extension need not commute with
`π`. *Needs:* A6.8, A6.11, A6.14.

### A6.22 Coefficient Hom spaces and quasi-isogenies

Define CoefficientHom A B R for a commutative `ℚ`-algebra `R`: `R ⊗_ℤ Hom(A, B)`, equivalently
`R ⊗_ℚ Hom⁰(A, B)`, with bilinear composition; an `R`-quasi-isogeny is a two-sided invertible element. The
functor `R ↦ CoefficientHom A B R` is represented by the affine `ℚ`-space `Spec Sym(Hom⁰(A, B)^∨)`
(finite-dimensional by A6.7), and the units of `R ⊗ End⁰ A` form the open subscheme `Aut_ℚ(A)` where
the determinant of left multiplication is invertible. `R` changes coefficients, never the field of
definition of `A` (Kisin–Madapusi Pera–Shin, §2.1.3, pp. 20–21, and §2.3.1, pp. 30–31). The construction
rationalizes the additive Hom groups and composition (Tau Ceti `leftComp`, `rightComp` are homomorphisms
in each variable); in a finite-dimensional algebra, invertibility of left multiplication is equivalent to
being a two-sided unit. The API is CoefficientHom.points, CoefficientHom.id, CoefficientHom.comp,
CoefficientHom.units and CoefficientHom.baseChange (a `ℚ`-algebra map `R → R′` extends coefficients and
preserves identities and inverses). *Needs:* A6.7; AlgebraicModuliForArithmeticGeometry Layer 1; Tau Ceti `End`,
`AbelianVariety.Hom.leftComp`, `AbelianVariety.Hom.rightComp`.

**Checks.**

- `2` is a unit of `ℚ ⊗ End A` with inverse `1/2`.
- Over `ℚ[ε]/(ε²)`, `1 + εα` has inverse `1 − εα`.
- For a nonzero commutative `ℚ`-algebra `R` and positive-dimensional `A`,
  zero is not a unit in `R ⊗_ℤ End A`. If `R = 0` or `g = 0`, this is the zero ring and its unit
  group is a singleton, even for an elliptic `A` when `R = 0`.

### A6.23 Coefficient isogeny torsors

Define CoefficientIsog A B: the open locus of two-sided invertible elements of CoefficientHom A B. It
is empty if `A` and `B` are not isogenous, and otherwise a right `Aut_ℚ(A)`-torsor under precomposition;
in equal dimension a left inverse is two-sided. Imposing compatibility with given endomorphisms cuts
out a rational linear subspace before taking the open locus, and if that open is nonempty geometrically
it has a rational point, since rational points are dense in a rational affine space; polarization
equations are quadratic and are not covered by this argument (Kisin–Madapusi Pera–Shin, §2.3.1,
pp. 30–31, and Remark 2.3.16(3), p. 36). The construction transports the determinant open of `End⁰ A`
along a quasi-isogeny; complete reducibility and faithfulness (A6.5, A6.2) exclude inverses when the
simple multiplicities differ. The API is CoefficientIsog.open, CoefficientIsog.action,
CoefficientIsog.torsor and CoefficientIsog.baseChange. *Needs:* A6.2, A6.5, A6.22.

**Checks.**

- CoefficientIsog A A = Aut_ℚ(A).
- For non-isogenous elliptic curves the locus is empty.
- `(1 + ε) id` is invertible over `ℚ[ε]/(ε²)`.
- The split inclusion `A → A × E` has a left inverse but is not an invertible
  coefficient arrow.

### A6.24 Real isometries and polarized torsors

Prove realIsometries. For a polarization, `{u ∈ (End⁰(A)_ℝ)^× : u^†u = 1}` is compact, and so is the group
of positive similitudes modulo `ℝ^×`. Define CoefficientHom.polarizedAdjoint for polarized
`(A, λ_A)` and `(B, λ_B)` by `f^† = λ_A^{-1} f^∨ λ_B`, extended real-linearly to the coefficient
Hom spaces of A6.22. It reverses composition and is involutive. For every two-sided invertible
`f ∈ CoefficientHom A B ℝ`, the element `s = f^†f` is a positive self-adjoint unit in
`E_A = ℝ ⊗_ℚ End⁰(A)`. For a rational isogeny this is the ample-cone criterion of A6.15 applied
to its pulled-back polarization; write a real coefficient isomorphism as that rational isogeny
composed with a unit of `E_A`, and use invariance of intrinsic positivity under `s ↦ a^†sa`.
Let `r ∈ E_A` be the root supplied by `rosatiPositiveSquareRoot`. Then `u = f r^{-1}` lies in
CoefficientHom A B ℝ, is invertible, and satisfies `u^†u = 1`, equivalently
`u^∨ λ_B u = λ_A`. Thus the coefficient isometry torsor has a real point whenever the underlying
coefficient isogeny locus is nonempty; the same holds for positive similitudes.

For additional endomorphisms, let `C` be a `ℚ`-algebra with involution and let the `ℚ`-algebra maps
`ι_A : C → End⁰(A)` and `ι_B : C → End⁰(B)` respect the polarized adjoints:
`ι_A(c^*) = ι_A(c)^†` and likewise for `B`.
Start with an invertible coefficient arrow satisfying `f ι_A(c) = ι_B(c) f` for every `c`.
Taking adjoints with `c^*` gives `ι_A(c) f^† = f^† ι_B(c)`, so `s` commutes with `ι_A(c)`;
the internal root and its inverse commute with the action, and `u` still intertwines it.
Consequently the isometry torsor with these actions is trivial over `ℝ` whenever the underlying
intertwining isogeny locus is nonempty. Compactness uses the closed faithful orthogonal action
of rosatiRegularRepresentation; positive similitudes are rescaled by the square root of their
positive multiplier (Kisin–Madapusi Pera–Shin, §2.1.3, pp. 20–21, and proof of Lemma 2.3.13,
p. 35). *Needs:* A3.9, A6.15 (rosatiRegularRepresentation, `rosatiPositiveSquareRoot`), A6.22, A6.23.

**Checks.**

- For `Eⁿ` with `End E = ℤ` and product polarization, the isometry group is `O(n)` and the correction
  is the usual positive symmetric inverse square root of `fᵀf`.
- For `A = B = E`, `λ_B = 2λ_A` and `f = 1`, the real correction is `u = 1/√2`; it satisfies the
  isometry equation and has no rational counterpart when `End⁰ E = ℚ`.
- For `s = diag(4, 4, 9)`, every additional endomorphism supported on the first two coordinates
  commutes with `r^{-1} = diag(1/2, 1/2, 1/3)`, so the correction retains that action.
- With transpose adjoints and actions of `M₂(ℚ)`, `f = diag(2, 1)` intertwines `ι_A(e₁₂) = e₁₂` with
  `ι_B(e₁₂) = 2e₁₂`, but `fᵀf = diag(4, 1)` does not commute with `e₁₂`. Such actions fail
  adjoint compatibility, and the square-root correction need not intertwine them.

### A6.25 Relative Hom and normal-base extension

**Finite étale morphisms over normal bases.** Prove finiteEtaleHomExtension: if `S` is a normal
integral scheme, `U ⊆ S` a nonempty open subscheme and `F, G` finite étale `S`-schemes, restriction
`Hom_S(F, G) → Hom_U(F_U, G_U)` is bijective. For `F, G` finite étale commutative group schemes the
same holds for group homomorphisms, since the group-law identities are equalities of morphisms
`F ×_S F → G` between finite étale schemes and are detected over `U`. A normal integral scheme is
geometrically unibranch, so `π₁(U) → π₁(S)` is surjective for every choice of geometric base point
in `U` (Stacks, Lemma 58.10.7, tag 0BQI), and surjectivity is equivalent to full faithfulness of
pullback of finite étale covers (Stacks, Lemma 58.4.1, tag 0BN6). Equivalently, the closure of the
graph of a `U`-morphism in `F ×_S G` is finite and birational over a connected component of the normal
`F`, hence is that component. This is independent of the abelian-scheme statements below.
*Needs:* EtaleCohomologyFoundations §F.0.2 / `VanishingCycles.finiteEtaleGaloisCategory`; Mathlib normality and `IsIntegral` for schemes.

**Checks.**

- For `n > 0`, a prime `m ∤ n`, `S = Spec ℤ[1/n]` and the nonempty open `U = Spec ℤ[1/(nm)]`,
  restriction `End_S(μ_n) → End_U(μ_n)` is the identity of `ℤ/n`, both bases being connected; for
  `n = 3`, `m = 2` each side has exactly three group endomorphisms `ζ ↦ ζ^a`. The generic point
  `Spec ℚ` is not an instance: every nonempty open of `Spec ℤ[1/n]` contains closed points.
- Normality cannot be dropped: on the nodal plane cubic `S` with `U` the complement of the node, the
  connected finite étale double cover `F` glued crosswise from two copies of the normalization
  `ℙ¹` has no section over `S`, but `F_U` is two copies of `U`, so `Hom_U(U, F_U)` has two elements.
- Finiteness cannot be dropped: for `U ≠ S`, the étale open immersion `U → S` has the identity
  section over `U` and no section over `S`.

Prove relativeHom. Let `A, B` be abelian schemes over `S`. (1) Over an arbitrary `S` the Hom functor
is an fppf sheaf of groups, rigid under nilpotent thickenings (formally unramified), and for connected
locally Noetherian `S` it embeds into the Hom of a geometric fibre (A1.2(3)–(4)). (2) If `S` is locally
Noetherian and normal and `U ⊆ S` is dense open, restriction `Hom_S(A, B) → Hom_U(A_U, B_U)` is
bijective. (3) If `S` is locally Noetherian and `A ×_S B` carries a relatively ample line bundle `M`
(for instance when `A` and `B` are polarized, through their graph bundles (A2.6), or when `S` is
Noetherian and normal (A2.8(1))), the Hom functor is represented by a separated unramified `S`-scheme
locally of finite type, the closed subscheme of homomorphisms in the Hom scheme of A0.3(4); it is the
disjoint union, over the Hilbert polynomials `Φ` of graphs with respect to `M`, of open and closed
pieces `Hom^Φ`, each finite and unramified over `S`. It is not necessarily of finite type globally.
(4) Over a smooth connected complex algebraic base of finite type, a homomorphism of one fibre that is
a Hodge morphism invariant under monodromy extends uniquely to the family. Statement (2) is not a
corollary of A1.8 over a base of dimension at least two, where the generic-fibre bijection for
arbitrary smooth sources fails on normal bases. Its proof is the graph argument of Faltings–Chai
I.2.7, pp. 9–11. Uniqueness follows from separatedness of `B` and schematic density of `A_U` in
the flat `A`. For existence work on a connected component of `S`, which is integral, so that `A`
is integral and normal. Let `Γ ⊆ A ×_S B` be the scheme-theoretic closure of the graph of `φ_U`.
Its first projection `p₁ : Γ → A` is proper, since `Γ` is closed in `A ×_S B` and
`A ×_S B → A` is a base change of the proper `B → S`. It is birational, being an isomorphism over
`U`. Its fibres are single points. Fix `s ∈ S` with residue characteristic exponent `p` and replace
`S` by `Spec 𝒪_{S,s}`, which is normal integral with every `n` prime to `p` invertible. For such `n`,
`A[n]` and `B[n]` are finite étale (A3.2), so finiteEtaleHomExtension extends `φ_U[n]` uniquely to
`ψ_n : A[n] → B[n]`. Let `z, z′` be points of `Γ` over `a ∈ A_s`. Choose discrete valuation rings
`R, R′` mapping to `Γ` with closed points to `z, z′` and generic points to `Γ_U`. Over each, the generic
homomorphism extends by A1.8(2), and its restriction to `n`-torsion equals the pullback of `ψ_n`, both
extending `φ_U[n]` to a separated finite étale target. Pass to an algebraically closed field `Ω`
containing both residue fields over `κ(a)`, with geometric point `ā` of `A_s` over `a`: the two
special-fibre homomorphisms agree on all prime-to-`p` torsion, since both are pullbacks of the `ψ_n`,
so they are equal by torsion density (A3.2). The images of `z, z′` in `B_s` are their values at `ā`,
so `z = z′`. By Zariski's main theorem, a proper
birational quasi-finite morphism onto the normal integral `A` is an isomorphism, so `Γ` is the graph
of a morphism `A → B` extending `φ_U`; it is a homomorphism by uniqueness on `S` and `A ×_S A`.
For (3), A0.3(4) applies on affine opens of `S`, homomorphisms are cut out by the group-law equations,
and rigidity (A1.2) gives unramifiedness; each `Hom^Φ` is quasi-projective, and over a discrete
valuation ring mapping to `S` a homomorphism of generic fibres extends by A1.8(2), with a flat graph
of the same Hilbert polynomial, so `Hom^Φ` is proper by the valuative criterion, hence finite. The
monodromy statement uses the
fixed-part argument with A5.6 (Faltings–Chai I.1.7, pp. 4–5, and I.2.7, pp. 9–11; Kisin–Pappas, *Integral
models of Shimura varieties with parahoric level structure*, proof of Lemma 4.5.2, p. 194; Gao–Habegger,
proof of Lemma 5.6, p. 25, arXiv v3). The algebraic monodromy-invariant extension used by Gao–Habegger is part of this target;
relative GAGA over a nonproper base is not used. `Suggested.lean` states (2) as
`AbelianScheme.homRestriction_bijective`, expressing normality by integrally closed domain
stalks. `Hom(E, E)`
contains infinitely many `[n]`, with graphs of distinct Hilbert polynomials, so global finiteness can
fail; for elliptic curves `E`, `E′` over a field with no homomorphism between them over an algebraic
closure, the Hom functor is the zero group, represented by the base, and is finite. A jump of the
endomorphism ring of a special fibre does not lift every special homomorphism. *Needs:* A0.3, A1.2,
A1.8, A2.6, A2.8, A3.2, A5.6, A6.7, finiteEtaleHomExtension above; AlgebraicModuliForArithmeticGeometry §§2.1,
3.4.

**Checks.**

- A homomorphism between generic fibres of two abelian schemes over a DVR extends uniquely,
  including multiplication by the residue characteristic.
- The normal-base extension includes points of codimension at least two, via the graph reduction.
  On the affine cone `S` over a plane cubic `E` (the boundary check of A1.8), every endomorphism of
  the constant `E × (S ∖ {vertex})` is a constant element of `End E` on the connected punctured
  cone and extends to `S`, although generic points of `E × S` need not extend.
- `Hom(E, E)` over a field contains all `[n]`, so its representing scheme need not be of finite type.

**Isotriviality over normal bases.** Prove isIsotrivial_iff_genericFibre. Let `k` be a field, `S` a
normal, integral and locally Noetherian `k`-scheme with function field `K` and an algebraic closure
`K̄` of `K`, and `A` an abelian scheme over `S`. The following are equivalent: (i) `A` is isotrivial
over `k` (A1.6a); (ii) the generic fibre `A_K` is isotrivial over `k`; (iii) `A_{K̄} ≅ B_{K̄}` for an
abelian variety `B` over `k`; (iv) `A ×_S S″ ≅ B ×_k S″` for an abelian variety `B` over `k` and a
finite surjective morphism `S″ → S`, étale or not. So over such an `S` isotriviality is a property
of the generic fibre, and it may be tested after any finite extension of `K`, separable or not, and
after any finite surjective base change, ramified or not.

*Proof sketch.* (i) ⇒ (ii) is isIsotrivial_baseChange of A1.6a, and (i) ⇒ (iv) takes `S″ = S′`.
(ii) ⇒ (iii) is base change to `K̄`. (iv) ⇒ (iii): a point of `S″` over the generic point of `S` has a
residue field finite over `K`, which embeds in `K̄` over `K`. (iii) ⇒ (i): let `n = 3`, or `n = 4`
when `k` has characteristic `3`, so that `n` is invertible on `S`. The `S`-schemes `A[n]` and
`B[n] ×_k S` are finite étale (A3.2). As `S` is connected, a Galois object `S₁ → S` of the Galois
category of finite étale `S`-schemes (EtaleCohomologyFoundations §F.0.2) that represents the
geometric fibre of `X = A[n] ⊔ (B[n] ×_k S)` splits `X`: `X ×_S S₁` is a disjoint union of copies
of `S₁`. The finite étale `S₁ → S` is surjective, since its image is open, closed and nonempty in
the connected `S`, and `S₁` is normal, locally Noetherian and connected, hence integral, with
function field `K₁` finite separable over `K`; embed `K₁` in `K̄` over `K`. The `n`-torsion of
`A_{K₁}` and of `B_{K₁}` is constant, so `K₁(A[n], B[n]) = K₁`, and A6.20 defines an isomorphism
`A_{K̄} ≅ B_{K̄}` and its inverse over `K₁`; their composites are identities over `K₁`, since base
change to `K̄` is injective on Hom (A1.9(3)). By finite presentation (SchemeAndStackFoundations
§0.9) the two homomorphisms and the two identities spread over a dense open `U ⊆ S₁`, and
relativeHom (2) extends both homomorphisms to `S₁`, with composites the identities by uniqueness.
Thus `A ×_S S₁ ≅ B ×_k S₁` over the finite étale surjection `S₁ → S`.

*Needs:* A1.6a, A1.9, A3.2, A6.20, relativeHom above; SchemeAndStackFoundations §0.9
(`finite_presentation_limits`); EtaleCohomologyFoundations §F.0.2 /
`VanishingCycles.finiteEtaleGaloisCategory`.

**Checks.**

- If `A_K ≅ B_K` over `K` itself, then `A ≅ B ×_k S`, with `S′ = S`: the isomorphism and its
  inverse spread over a dense open and extend by relativeHom (2).
- Constancy of the closed fibres is not enough. For `k` algebraically closed of characteristic
  `≠ 2`, the Legendre family `E : y² = x(x − 1)(x − λ)` over `S = Spec k[λ, 1/(λ(λ − 1))]`, of
  discriminant `16λ²(λ − 1)²`, has closed fibres `E_s` that are elliptic curves over `κ(s) = k`, so
  `E_s ≅ B ×_k κ(s)` with `B = E_s`. Its generic fibre has `j = 256(λ² − λ + 1)³/(λ²(λ − 1)²) ∉ k`
  (A1.6a, Checks), while `j(B_{K̄}) = j(B) ∈ k` for every elliptic curve `B` over `k`, so (iii)
  fails and `E` is not isotrivial.

### A6.26 Localized isogeny categories

Define LocalizedHom D for a localization `ℤ ⊆ D ⊆ ℚ`: the category with the abelian schemes over `S` as
objects and `Hom_D(A, B) = D ⊗_ℤ Hom_S(A, B)`, with composition extended bilinearly; its invertible arrows are
the `D`-isogenies. Each arrow has one global denominator: it is `f/n` for an integral homomorphism
`f` and an integer `n` invertible in `D`. The coefficient unit functor is
`Aut_D(A)(R) = (End_D(A) ⊗_D R)^×` for commutative `D`-algebras `R`; when `End_D(A)` is finite
projective over `D`, it is represented by the determinant open. Integral, prime-to-`p` and rational
categories are different coefficient choices, and no field extension is performed (Kisin–Pappas,
§4.4.5, p. 192). The construction tensors the additive Hom category with the flat `D`; over a field the
Hom lattice is finite free (A6.7) and the determinant open of A6.22 gives the unit functor; in families
the locally constant finite-projective hypothesis is kept rather than treating jumps of Hom as a vector
bundle (A6.25). The API is LocalizedHom.mk, LocalizedHom.comp, LocalizedHom.unitFunctor and
LocalizedHom.extend (a further localization extends arrows and inverses).

Define localizedYoneda D A on the category of all `S`-schemes, valued in `D`-modules, by
`A_D(T) = D ⊗_ℤ Hom_S(T, A)` and restriction by precomposition. This is a presheaf; no topology or
sheafification enters its definition. The suggested signature localizedYoneda_obj identifies its
value with this tensor product, and localizedYoneda_map_tmul specifies restriction on pure tensors.
For `D = ℤ` it is the additive Yoneda sheaf, but localization need not preserve separation for
infinite covers, as the disjoint-union example in A6.28 shows.
Prove LocalizedHom.yonedaComparison: the action on these localized Yoneda presheaves
identifies `Hom_D(A, B)` with their natural `D`-linear transformations. Evaluation at the identity
of `A` gives a section with one denominator; additivity lets an invertible integer multiple of its
numerator be a homomorphism. This proves full faithfulness on all `S`-schemes, without sheafification.
Locally defined fractions give a global arrow only after establishing a common denominator and
gluing the integral numerators; local invertibility alone gives no such bound.
Every unit of `D` acts invertibly on a localized Hom module, with its inverse giving
inverse scalar multiplication. *Needs:* A6.22, A6.25.

**Checks.**

- `D = ℤ` recovers `Hom_S`.
- For `D = ℤ_(p)` and `g > 0`, `[p]` is not invertible while `[n]` with `p ∤ n` is.
- For `D = ℚ`, `[p]` is invertible with inverse `id/p`.
- For `D = ℤ`, localizedYoneda recovers the ordinary section presheaf of `A`.
- For a finite disjoint union `T = T₁ ⊔ T₂`, the localized section group is
  `A_D(T₁) × A_D(T₂)`; this finite-product identity does not extend to infinite disjoint unions.
- For `S = ⨿_{n≥1} Spec ℂ`, `A = E × S` with `End E = ℤ`, and `D = ℤ[1/2]`, the endomorphism
  restricting to `[2^n]` on component `n` has an inverse on each component but none globally:
  `End_D(A) = (∏_n ℤ)[1/2]` does not contain `(2^{-n})_n`. Sheafifying the localized relative Hom
  presheaf admits these local inverses and therefore changes this global category.

### A6.27 Weak localized polarizations

Define WeakPolarization D A: a `D`-polarization of `A` is a symmetric `D`-isogeny `A → A^∨` some positive
integer multiple of which is a polarization; a weak `D`-polarization is its class under multiplication by
positive units of `D`. It records a positive ray, not a class up to all signed units. Pullback along
`D`-isogenies preserves positivity; coefficient-torsor twists preserve it under A6.29's real-triviality
and oriented coefficient-line hypotheses (Kisin–Pappas, §4.4.7, p. 193;
Kisin–Shin–Zhu, §5.12.4, p. 174). Clearing denominators and the positive cone of
A6.15 make the definition independent of the chosen multiple. The API is WeakPolarization.mk,
WeakPolarization.eq_iff (equal iff the ratio is a positive unit of `D`), WeakPolarization.pullback
(along `D`-isogenies) and WeakPolarization.integral. *Needs:* A2.5, A6.15, A6.26.

**Checks.**

- For `D = ℚ`, `λ` and `2λ` have the same weak class.
- For positive-dimensional `A`, `−λ` is not a weak representative of `λ`.
- For `D = ℤ` the only positive unit is `1`, so weak equality is equality.

### A6.28 Twists by torsors up to localized isogeny

Define AbelianTwist: let `Z` be a flat affine group scheme of finite type over `Spec D` with a
homomorphism of `D`-group functors `Z → Aut_D(A)` (A6.26), and `P` a `Z`-torsor over the coefficient
base `Spec D`, with affine ring `O_P`, trivialized over `Spec D′` for a finite integral torsion-free
`D`-algebra `D′`. Form the `D`-module presheaf `A_D^P(T) = (A_D(T) ⊗_D O_P)^Z`, taking tensor products
and the invariant equalizer pointwise for the diagonal coefficient action. Representation up to
`D`-isogeny means an abelian scheme `B/S` together with a natural `D`-linear isomorphism
between localizedYoneda D B and `A_D^P`. The comparison of A6.26 makes `B` unique up to a global `D`-isogeny;
write it as `A^P`. These are coefficient-module presheaves on all `S`-schemes. Torsors over the
geometric base `S`, such as
`Spec L → Spec K` for a quadratic extension, are not inputs; the quadratic twist is the geometric
descent of A6.34 (Kisin–Pappas,
§4.4.5 and Lemmas 4.4.3, 4.4.6, pp. 191–193). Coefficient descent expresses the presheaf as an
idempotent image in a finite power of `A_D`. Use A6.26 to obtain a global idempotent, clear its
denominators by integers invertible in `D`, and split it in the global category using images and
finite quotients. Establish the displayed presheaf isomorphism, with its coefficient descent datum.
Changing the coefficient trivialization gives a natural presheaf isomorphism; full faithfulness
gives its global arrow and inverse, with their denominator bounds obtained by evaluation at the
identity. This gives independence of the trivialization. Restriction along `S′ → S` gives
`(A^P)_{S′} ≅ (A_{S′})^P` with the same natural presheaf isomorphisms. Over a general base an arbitrary
connected kernel is not smooth; the representability argument
(Moret-Bailly's finite trivialization of the torsor and the smoothness of the cut-out factor) is cited but
not carried out in the source and is part of this target. The API is AbelianTwist.mk,
AbelianTwist.trivial (a section of `P` gives a presheaf isomorphism and hence a global `D`-isogeny
with `A`), AbelianTwist.baseChange and AbelianTwist.dual (apply the same presheaf construction to
`A^∨` with its contragredient action and compare the representing schemes by a global `D`-isogeny).
*Needs:* A1.2, A3.3, A6.26;
SchemeAndStackFoundations Layer 1.

**Checks.**

- For `P = Z`, `A^P ≅ A` in the `D`-isogeny category.
- For `D = ℤ[1/2]`, `Z = μ₂` acting by `[±1]` and the nontrivial torsor
  `P = Spec D[i]`, trivialized over `D′ = ℤ[1/2, i]`, the invariants are `A_D(T) ⊗ i`, so `A^P ≅ A` in
  the `D`-isogeny category: `−1` acts by a scalar, and the resulting invertible `D`-module is trivial
  since `Pic(D) = 0`. A coefficient twist through scalars never produces a quadratic twist.
- The `{±1}`-torsor `Spec L → Spec K` of a separable quadratic extension
  is a torsor over `Spec K`, not over `Spec D`, and is not an input; the quadratic twist it defines is
  QuadraticAbelianTwist (A6.34).
- For `S = Spec ℂ`, an elliptic curve `E`, `D = ℤ[1/2]`, the trivial group `Z` and `P = Spec D`, take
  `T = ⨿_{n≥1} Spec ℂ` and points `x_n ∈ E(ℂ)` of exact order `2^n` (A3.2). The section
  `(x_n)_n/1` is nonzero in `(∏_n E(ℂ))[1/2]`, since no one power of `2` kills every coordinate,
  but restricts to zero on each component. Thus even the trivial twist presheaf is not Zariski
  separated on all test schemes. Its associated sheaf has different sections on this `T`.

### A6.29 Realizations, polarizations and level of twists

Prove twistRealizations for the representing abelian schemes and global arrows of A6.28, in the
category of A6.26. An additive `D`-linear realization `F` commuting with finite sums and with the
defining idempotent images satisfies `F(A^P) ≅ F(A)^P = (F(A) ⊗_D O_P)^Z`, through the contragredient
action when `F` is contravariant. In a sheaf-valued target, this tensor product is the tensor product
of sheaves and the invariants are its equalizer subobject; the formula is an isomorphism in that
target category, without asserting equality with sectionwise tensor products on every test scheme.
Use Mathlib's `CategoryTheory.Sheaf.monoidalCategory` for the module-valued sites, establishing its
sheafification and monoidal-localization hypotheses for each such target.
Compatibility with trivialization changes, base change and duality uses the global comparisons of
A6.28. Each listed realization has its source, coefficients and target.
(a) For a prime `ℓ` invertible on `S` and not inverted in `D`, so that `D ⊆ ℤ_(ℓ)`, the Tate realization
`T_ℓ` (A4.1) goes covariantly from the `D`-isogeny category of abelian schemes over `S` to lisse
`ℤ_ℓ`-sheaves on `S`. (b) When every prime inverted in `D` is invertible on `S`, equivalently `S → Spec ℤ`
factors through `Spec D`, `H¹_dR` (A4.3) goes contravariantly from the `D`-isogeny category to locally
free `O_S`-modules with Hodge filtration and, over smooth `S/k`, Gauss–Manin connection. Without the
hypothesis of (b) the unmodified de Rham bundle is not a realization of the `D`-isogeny category.

For polarization descent require additionally `P(ℝ) ≠ ∅`, equivalently that `P_ℝ` is a trivial
`Z_ℝ`-torsor. Let `λ` represent a weak `D`-polarization (A6.27), with
`z^∨ λ z = c(z) λ` for a character `c : Z → 𝔾_m` positive on `Z(ℝ)`.
Write `D(c)` for the rank-one coefficient representation with action by `c` and
`L_c = (D(c) ⊗_D O_P)^Z` for its descended invertible `D`-module.
The equivariant map `λ : A → A^∨(c)` descends, using contragredient duality, to an
`L_c`-valued symmetric `D`-isogeny on `A^P`. Choose a trivialization `L_c ≅ D` whose scalar
extension to `ℝ` sends the positive ray defined by evaluation at a point `x ∈ P(ℝ)` to `ℝ_{>0}`.
Such a trivialization exists since `D` is a localization of `ℤ`, so `L_c` is free of rank one.
The resulting symmetric `D`-isogeny represents a weak `D`-polarization of `A^P`.
Evaluation at `x` identifies it, over real coefficient Hom spaces on each geometric fibre, with
a positive scalar times the pullback of `λ`; the real ample cone of A6.15 detects positivity after
clearing denominators. Replacing `x` multiplies its orientation by a value of `c` on `Z(ℝ)`, hence
does not change it. Two positive trivializations differ by a positive unit of `D`, so the weak
class is independent of both choices and of the representative `λ`, compatibly with base change.
The unpolarized construction and the realization comparisons retain the scope of A6.28.

A twisted adelic level is the transported orbit: under a trivialization `g` both the level
subgroup and the `Z`-action change by conjugation. The proof applies `F` to the idempotent presentation
and the torsor cocycle, checking exactness for each listed realization
(Kisin–Pappas, §4.4.7 and Lemma 4.4.8, p. 193; Kisin, *Mod p points on Shimura varieties
of abelian type*, §§4.1.6–4.1.8 and Lemma 4.1.7, author PDF pp. 69–70;
Kisin–Shin–Zhu, §5.12.4, p. 174, supplies the real-triviality correction and real-cone argument;
the oriented coefficient line gives the positive-ray convention of A6.27). The de Rham comparison
transports the filtration and connection, not only the rank. *Needs:* A4.1, A4.3, A6.15, A6.27, A6.28.

**Checks.**

- For `D = ℚ`, `S = Spec 𝔽_p` and positive-dimensional `A`, `[p]`
  is invertible in the `D`-isogeny category while `[p]^* = 0` on the nonzero `H¹_dR(A/S)`
  (A4.3, Checks), so `H¹_dR` does not extend; rationalizing it gives zero, not a
  rank-`2g` realization.
- Over `𝔽_p` with `D = ℤ_(p)` the inverted primes are invertible
  on `S`, and `H¹_dR` is a realization of the prime-to-`p` isogeny category.
- For `D = ℤ[1/ℓ]`, `T_ℓ([ℓ]) = ℓ` is not invertible on `T_ℓ A`
  for positive-dimensional `A`, so `T_ℓ` is listed only for `ℓ` not inverted in `D`.
- For `D = ℚ`, `S = Spec ℂ`, `A = E²` with `End E = ℤ` and product principal polarization,
  let `μ₂` act by `diag(1, −1)` and `P = Spec ℚ(i)`, with conjugation on coefficients.
  The multiplier is `1` and `P` is trivialized by `ℚ(i)`, but `P(ℝ) = ∅`.
  The invariant multiplicity module has basis `e₁ ⊗ 1, e₂ ⊗ i`; its descended pairing is
  `diag(1, i)^t I₂ diag(1, i) = diag(1, −1)`. The unpolarized twist is rationally isogenous to
  `E²`, but no nonzero scalar makes this indefinite form a polarization.
- For the trivial torsor and `c = 1`, evaluation gives `L_c = D` and recovers the weak class of
  `λ`; a negative trivialization gives `−λ`, outside the positive cone when `dim A > 0`.
- Replacing a positive trivialization of `L_c` by twice itself preserves the weak class for
  `D = ℚ`; for `D = ℤ` two positive trivializations coincide, since its only positive unit is `1`.

### A6.30 Weil restriction

Prove weilRestriction. For a finite locally free morphism `S′ → S` and an `S′`-scheme `X`, the restriction
of scalars `Res_{S′/S}(X)(T) = Hom_{S′}(T ×_S S′, X)` is an fppf sheaf represented by an algebraic space
(AlgebraicModuliForArithmeticGeometry `ModuliDescent.weilRestriction`, `ModuliDescent.weilRestriction_algebraicity`), compatible with base change
(`ModuliDescent.weilRestriction_baseChange`). It is a scheme when every finite subset of each fibre of the composite `X → S′ → S` lies in an
affine open of `X`. This holds for quasi-projective varieties over fields and for abelian schemes:
after restricting to affine `S`, the finite scheme `S′` is affine, and A2.1(3) contains finite
sets spanning all `S′`-fibres over a point of `S` in one affine open. Covering `X` by affines whose restrictions do not cover is not
enough. Over a field, for `L/K` finite, `Res_{L/K}(X)` exists for quasi-projective `X` (Poonen, *Rational
points on varieties*, §4.6, Definition 4.6.1, p. 110, Proposition 4.6.3, Remarks 4.6.5–4.6.6,
pp. 111–112, and Exercise 4.8, p. 113; Stacks, Proposition 97.11.5, tag 05YF, and Lemma 97.11.2, tag
05YC). The general scheme criterion is Bosch–Lütkebohmert–Raynaud §7.6 Theorem 4, cited by Poonen and
not freely available; its proof in the affine-neighbourhood form is part of this target.
`Res_{S/S}(X) = X`; for `S′ = S ⊔ S`, `Res(X) = X₁ ×_S X₂`; `Res_{L/K} 𝔸¹ = 𝔸^{[L:K]}`. For every finite
`L/K`, `Res_{L/K} 𝔾_m` is the open subscheme of `𝔸^{[L:K]}` where the norm form of `L/K` is invertible,
with `K`-points `L^×`. For inseparable `L/K` it is not a torus: `L ⊗_K K̄` has a nonzero nilradical `N`,
and `1 + N` gives a nontrivial unipotent subgroup over `K̄`. For `K = 𝔽₂(s)` and `L = K(√s)`,
`L ⊗_K K̄ ≅ K̄[ε]/(ε²)`, and by base change `Res_{L/K} 𝔾_m` becomes `𝔾_m × 𝔾_a` over `K̄` through
`a + bε ↦ (a, b/a)`. The separable case, where it is a torus, is A6.31. *Needs:* A2.1; AlgebraicModuliForArithmeticGeometry §3.4.

### A6.31 Weil restriction along a separable extension splits geometrically

Prove weilRestrictionSplits. For `L/K` finite separable and an `L`-variety `X` with `Res_{L/K}(X)`
representable, `Res_{L/K}(X) ×_K K̄ ≅ ∏_{σ : L → K̄} X ×_{L,σ} K̄`; for `L/K` Galois with group `G`,
`Res_{L/K}(X)_L ≅ ∏_{σ ∈ G} σX`. `Gal(K̄/K)` acts by permuting the factors through its action on the
embeddings, compatibly with its action on each factor. Separability gives `L ⊗_K K̄ ≅ ∏_σ K̄`; base change
of restriction (A6.30) and the product decomposition give the formula (Poonen, Exercise 4.7, p. 113). For
inseparable `L/K`, `L ⊗_K K̄` is not a product of fields. For separable `L/K`, `Res_{L/K} 𝔾_m` is
therefore a torus of dimension `[L : K]`, split over `K̄` by the embeddings. For `L = ℚ(√2)` and `X = 𝔾_m`,
`Res(𝔾_m)_{ℚ̄} ≅ 𝔾_m × 𝔾_m` with conjugation swapping the factors. *Needs:* A6.30.

### A6.32 Weil restriction of abelian schemes

Prove weilRestrictionAbelian. (1) For `S′ → S` finite étale of constant degree `d` and an abelian scheme
`A/S′` of relative dimension `g`, `Res_{S′/S}(A)` is an abelian scheme over `S` of relative dimension `dg`.
(2) This fails for finite locally free maps: for `D = K[ε]/(ε²)` and an elliptic curve `E/K`,
`Res_{D/K}(E_D)` is the tangent bundle of `E`, isomorphic by translation to `E × Lie(E) ≅ E × 𝔾_a`, which is
not proper. The proof of (1): étale locally `S′ ≅ ⊔_{i=1}^d S`, so `Res(A) = ∏ A_i`; properness, smoothness,
geometric connectedness and the group structure descend along the étale cover; `Res(A)` is an algebraic
space (A6.30) and étale locally an abelian scheme, hence an abelian scheme by A2.1. For (2), `Res_{D/K}(X_D)`
is the first jet space (Poonen, Example 4.6.8, p. 112). For `L/K` finite
separable, `Res_{L/K}(A)` is an abelian variety of dimension `[L : K] dim A`. *Needs:* A1.1, A2.1, A6.30.

### A6.33 The Tate module of a Weil restriction

Prove weilRestrictionTate. For `L/K` finite separable, `A` over `L` and `ℓ` invertible, a choice of
`L ⊆ K^{sep}` gives a `G_K`-equivariant isomorphism
`T_ℓ(Res_{L/K} A) ≅ Ind_{G_L}^{G_K} T_ℓ(A) = ℤ_ℓ[G_K] ⊗_{ℤ_ℓ[G_L]} T_ℓ(A)`; another embedding changes it by the canonical isomorphism of induced
modules; for number fields `V_ℓ(Res_{L/K} A)` is the induced representation. Induction and coinduction agree
for the finite-index `G_L`. This field-level statement implies nothing about good reduction at ramified
places. The proof splits `L ⊗ K^{sep}` into the embedding-indexed product (A6.31), so the torsion is the
corresponding finite sum with `G_K` permuting embeddings with stabilizer `G_L`, and identifies it with the
finite-index induced module; the finite sum commutes with the inverse limit (Poonen, §4.6, p. 110). This is
the finite-index comparison only; general induction of Galois representations is not built here. For
`L = K`, induction along `G_K ⊆ G_K` gives the identity comparison on `T_ℓ A`; for `L/K` quadratic, `V_ℓ(Res A)` has
dimension `4 dim A`. *Needs:* A4.1, A6.31.

### A6.34 Quadratic twists

Define QuadraticAbelianTwist A χ for a possibly trivial continuous quadratic character `χ : G_K → {±1}` and
its associated quadratic étale `K`-algebra `L`, either a separable quadratic field extension or
`K × K`: descend `A_L` using inversion for the nonidentity deck transformation of the
quadratic étale cover, obtaining `A^χ`. On `G_K` this is the cocycle `σ ↦ [χ(σ)]`. Inversion
preserves every polarization, so `A^χ` keeps the polarization. `Res_{L/K}(A_L)` is isogenous over `K` to `A × A^χ`: over `L` the sum–difference map has matrix
`[[1, 1], [1, −1]]` and degree `2^{2g}`, including in characteristic `2` as a finite flat isogeny.
`A(L) ⊗ ℚ` decomposes into the `±` eigenspaces `A(K) ⊗ ℚ` and `A^χ(K) ⊗ ℚ`; whenever these are
finite-dimensional, `rank A(L) = rank A(K) + rank A^χ(K)` (Alpöge–Bhargava–Ho–Shnidman, *Rank stability in
quadratic extensions and Hilbert's tenth problem for the ring of integers of a number field*, §1, p. 1131,
and §4, pp. 1137–1138). The construction chooses an ample `N` on `A/K`, tensors it with `[−1]^*N`, and
uses the canonical exchange linearization of this symmetric ample bundle to descend
the projective group scheme with its inversion cocycle through
StableReduction Layer 2's effective étale descent of polarized schemes, computes the composite of the
sum–difference maps as `[2]`, and averages with `(1 ± σ)/2` on rational points; the eigenspace identity
needs no Mordell–Weil theorem. The API is QuadraticAbelianTwist.mk, QuadraticAbelianTwist.overExtension,
QuadraticAbelianTwist.polarization and QuadraticAbelianTwist.restrictionIsogeny. *Needs:* A3.1, A4.1,
A6.32; A2.8; StableReduction Layer 2 (effective étale descent of polarized schemes).

**Checks.**

- For the trivial character, `L = K × K` and the twist is `A`.
- In characteristic different from two, for a Weierstrass elliptic curve `y² = f(x)` and `L = K(√d)`, the twist
  is `dy² = f(x)`.
- For `g = 1` the isogeny `Res_{L/K}(E_L) → E × E^χ` has degree `4`, not `2`.
- The anti-invariant eigenspace is `A^χ(K) ⊗ ℚ`, not a second copy of
  `A(K) ⊗ ℚ`.
- For `ℓ` invertible in `K`, `T_ℓ(A^χ) ≅ T_ℓ(A) ⊗ χ` as
  `Gal(K^{sep}/K)`-modules, since `A^χ(K^{sep})` is `A(K^{sep})` with `σ` acting by `χ(σ)σ`; this is the
  quadratic-character twist of the Tate representation, which the coefficient twists of A6.28 do not
  produce.

### A6.35 The abelian subvariety generated by a curve

Define CurveGenerated C c̃₀ for a geometrically integral projective curve `C ⊆ A` over an algebraically
closed field, with normalization `C̃` and a point `c̃₀ ∈ C̃` over `c₀ ∈ C`: the image (A6.3) of the homomorphism
`Jac(C̃) → A` induced by `C̃ → A` and the base point `c̃₀` (JacobianChallenge Layer F's Albanese property,
Tau Ceti `IsAlbanese`). It is the smallest abelian subvariety containing `C − c₀`, independent of `c₀`, and
`C` generates `A` iff the map is surjective; the translate by `c₀` matters, since `C` need not contain zero
(Caro–Pasten, *A Chabauty–Coleman bound for surfaces*, §5.1, p. 16). The API is CurveGenerated.mk,
CurveGenerated.minimal (factorization through any abelian subvariety containing `C − c₀`),
CurveGenerated.basepoint and CurveGenerated.generates_iff. *Needs:* A3.1, A6.3; JacobianChallenge
Layers D, E and F; Tau Ceti `IsAlbanese`.

**Checks.**

- For `C = a + (E × 0)` in `E × E`, the generated subvariety is `E × 0`, although `C`
  need not contain zero.
- An elliptic curve embedded as a subgroup generates itself.
- The diagonal elliptic curve in `E × E`, based at `(0, 0)`, generates
  the diagonal abelian subvariety, not the whole product.

### A6.36 The Matsusaka–Morikawa endomorphism

Define Morikawa H C for an ample `H` on `A` and a curve `C` generating `A` (A6.35), with `ν : Jac(C̃) → A` and
the principal polarization `λ_J` of the Jacobian: `α = ν ∘ λ_J^{-1} ∘ ν^∨ ∘ φ_H ∈ End A`. This agrees with
Morikawa's positive intersection-sum construction; a convention using `t_x^*` instead of translation by `x`
changes the sign. Prove that `α` is symmetric for the Rosati involution of `φ_H`, positive, with
`Tr α = 2(C · H)`, and that `P_α = Q²` with `Q ∈ ℤ[X]` monic of degree `g` and all roots positive real. The
proof compares the intersection-sum construction with the pull–push through the Jacobian using the
universal divisor and the Poincaré bundle, fixing the sign by the elliptic example; adjointness writes `α`
as `f f^†`, positive definite because `ν` is surjective; the trace formula restricts `c₁` to the curve; a
Rosati-symmetric operator on the symplectic Tate space has even characteristic multiplicities, so its
rational characteristic polynomial is a square, with integral monic square root (Caro–Pasten, equation
(5.1), Lemma 5.2 and its proof, pp. 16–17). The API is Morikawa.mk, Morikawa.selfAdjoint,
Morikawa.trace and Morikawa.squarePolynomial. *Needs:* A3.9, A6.11, A6.14, A6.35;
SchemeAndStackFoundations Layer 5 §5.3 (`Chow.c1`).

**Checks.**

- For `C = A = E` and `deg H = d > 0`, `α = [d]`, `Q = X − d`, `Tr α = 2d` and `P = (X − d)²`.
- For `C = E × 0 ⊆ E²` the adjoint product has a zero eigenvalue; strict positivity
  needs generation.
- The negative adjoint product has negative eigenvalues on an elliptic curve and fails the
  positive-root assertion.

### A6.37 The CM isotypic decomposition

Prove cmIsotypic. For a complex abelian variety with complex multiplication (A6.42), complete
reducibility gives a product of powers of pairwise non-isogenous simple CM factors whose rational
endomorphism algebras are CM fields, and `End⁰` is the product of the corresponding matrix algebras.
Multiplicities and CM types stay visible: equality of CM fields does not identify simple factors.
This is a characteristic-zero statement, not one about reductions with larger endomorphism rings.
The proof decomposes the rational homology under a commutative semisimple CM algebra of dimension
`2g` into rank-one character spaces with their Hodge types (A5.5); an irreducible polarized CM Hodge
summand has a CM field of endomorphisms, and conjugate Hodge types determine isogeny only together
with the type data (Tsimerman, §2.2, p. 382, for CM types, primitive types and the isogeny class
with fixed type). This target proves the decomposition into simple CM factors and classifies their
underlying irreducible rational Hodge structures by CM fields with primitive types; polarizing forms
remain additional data. Lemma 4.1 supplies the separate full-level descent statement A6.20. `Eⁿ` has
`M_n(End⁰ E)`, not a product of `n` copies of its CM field; a supersingular reduction can have a
quaternion endomorphism algebra and is outside the statement. *Needs:* A5.5, A6.5, A6.8, A6.42.

### A6.38 The Hodge line bundle

Define AbelianHodgeLine A for an abelian scheme `π : A → S`: `ω_A = e^*Ω¹_{A/S}` (A1.3) and
`λ_H = det ω_A`, using the determinant of AlgebraicVectorBundles. Both commute with base change and
`λ_{A×B} = λ_A ⊗ λ_B`. For the Siegel family (A5.8) the transition factor of `λ_H` is `det(CΩ + D)` in the
cohomological Hodge frame. These line bundles descend to any polarized, PEL or Hilbert moduli functor once
that object and its universal family are given; no moduli stack and no algebraization theorem is built
here (Faltings–Chai I.6, pp. 29–30). The construction takes the determinant through the vector-bundle API,
differentiates the universal symplectic coordinate change (distinguishing the inverse transpose on fibre
coordinates from the covariant Hodge-frame transition) and takes determinants; base-change isomorphisms
and their cocycle give descent. The API is AbelianHodgeLine.mk, AbelianHodgeLine.baseChange,
AbelianHodgeLine.product and AbelianHodgeLine.analyticFactor. *Needs:* A1.3, A5.8; AlgebraicVectorBundles
L0C.

**Checks.**

- For an elliptic family `λ_H` is its rank-one invariant-differential line.
- Dimension zero gives `O_S`.
- For `E × E′`, `λ_H = ω_E ⊗ ω_{E′}`.
- `λ_H` is not a chosen theta line bundle on `A` and descends without a theta
  characteristic.

### A6.39 Powers of the Hodge line and their sections

Define AbelianHodgeLine.pow A k for an abelian scheme `π : A → S` of relative dimension `g` and
`k ∈ ℤ`, with `ω_A` and `λ_H = det ω_A` as in A1.3 and A6.38, as Tau Ceti's integer tensor power
`InvertibleSheaf.tensorZPow` of `λ_H` (in `TauCeti.AlgebraicGeometry.LineBundle.Power`): for
`k ≥ 0` the `k`-th tensor power, with `λ_H^{⊗0} = O_S`, and for `k < 0` the power
`(λ_H^∨)^{⊗(−k)}` of the dual `InvertibleSheaf.dual`, `λ_H^∨ = Hom(λ_H, O_S)`. The dual is
identified with `det Lie(A/S)` by the perfect pairing
`(η₁ ∧ ⋯ ∧ η_g) ⊗ (v₁ ∧ ⋯ ∧ v_g) ↦ det(η_i(v_j))`. Its sections form the `H⁰(S, O_S)`-module
`H⁰(S, λ_H^{⊗k})`, an invertible module when `S` is affine. For every line bundle `L` Tau Ceti
also supplies the comparisons `InvertibleSheaf.tensorZPowAddIso`, `L^{⊗k} ⊗ L^{⊗l} ≅ L^{⊗(k+l)}`,
and `InvertibleSheaf.pullbackTensorZPowIso`, `f^*(L^{⊗k}) ≅ (f^*L)^{⊗k}`, the latter with identity
and composition laws for `k ≥ 0` only; the laws below that it does not state are targets. Prove:

1. *Products.* The isomorphisms `InvertibleSheaf.tensorZPowAddIso`,
   `λ_H^{⊗k} ⊗ λ_H^{⊗l} → λ_H^{⊗(k+l)}` for all `k, l ∈ ℤ`, which use the evaluation
   `λ_H ⊗ λ_H^∨ → O_S` when the signs of `k` and `l` differ, are associative, commutative and
   unital with unit `O_S`, for every line bundle in place of `λ_H`. The left unit law, that for
   `k = 0` the isomorphism is the left unitor `O_S ⊗ λ_H^{⊗l} ≅ λ_H^{⊗l}`, is Tau Ceti's
   `InvertibleSheaf.tensorZPowAddIso_zero_left`; the targets are the right unit law, associativity
   and commutativity. Commutativity needs no sign, because the symmetry of `N ⊗ N` is the
   identity for an invertible sheaf `N`. On sections they make `⊕_{k ∈ ℤ} H⁰(S, λ_H^{⊗k})` a
   commutative `ℤ`-graded `H⁰(S, O_S)`-algebra. The product
   isomorphism `λ_{A×B} ≅ λ_A ⊗ λ_B` of A6.38 gives `λ_{A×B}^{⊗k} ≅ λ_A^{⊗k} ⊗ λ_B^{⊗k}`,
   compatibly with these products.
2. *Base change of sections.* For `b : T → S`, `InvertibleSheaf.pullbackTensorZPowIso` followed
   by the power (`InvertibleSheaf.tensorZPowMapIso`) of the comparison `b^*λ_{H,A} ≅ λ_{H,A_T}` of
   A6.38 gives `b^*(λ_{H,A}^{⊗k}) ≅ λ_{H,A_T}^{⊗k}` and the map
   `b^♯ : H⁰(S, λ_{H,A}^{⊗k}) → H⁰(T, λ_{H,A_T}^{⊗k})`, `s ↦ b^*s`. It is linear over
   `H⁰(S, O_S) → H⁰(T, O_T)`, multiplicative and unital for the products of (1), the identity for
   `b = id_S`, and `(b ∘ c)^♯ = c^♯ ∘ b^♯` for `c : T′ → T`, through the base-change cocycle of
   A6.38 and, for `k < 0`, the identity and composition laws of
   `InvertibleSheaf.pullbackTensorZPowIso`, which are part of this target.
3. *Pullback along homomorphisms.* For a homomorphism `f : A → B` of abelian schemes of the same
   relative dimension, `det(f^*) : λ_{H,B} → λ_{H,A}`, with `f^*` of A1.9(6) (Tau Ceti's determinant
   functor `FiniteLocallyFreeSheaf.determinant` in rank `g` applied to `f^*`), and its tensor
   powers give `f^* : λ_{H,B}^{⊗k} → λ_{H,A}^{⊗k}` for `k ≥ 0`, contravariantly functorial,
   multiplicative and compatible with (2). For `k < 0` the map is defined, as the inverse
   transpose, when `f^* : ω_B → ω_A` is an isomorphism, and the maps are then isomorphisms for
   every `k`. This holds for isomorphisms, so `Aut_S(A)` acts on every `H⁰(S, λ_H^{⊗k})`, and for
   isogenies whose degree is invertible on `S`. For the latter, work where the degree is a
   constant `N`: the kernel of `f` is finite locally free of rank `N` (A3.1) inside the
   commutative `A` (A1.2), so it is killed by `N` (Deligne's theorem, Tau Ceti's
   `TauCeti.GroupScheme.pow_eq_one_of_finrank_of_mono`); hence `[N]_A = h ∘ f` for a
   homomorphism `h : B → A` (A3.1, A3.3), and `f^* ∘ h^* = [N]_A^* = N` on `ω_A` (A1.9) makes
   `f^*` a surjection between locally free sheaves of the same rank, hence an isomorphism. The
   multiplication `[n]` acts on `λ_H^{⊗k}` by `n^{gk}`, for `k < 0` when `n` is invertible on `S`.
4. *Coefficients.* For an action of a commutative ring `O` (A1.9), `ω_A` is an
   `O ⊗_ℤ O_S`-module. For orthogonal idempotents `e₁, …, e_m` with sum one in
   `H⁰(S, O ⊗_ℤ O_S)`, `ω_A = e₁ω_A ⊕ ⋯ ⊕ e_mω_A` with finite locally free summands, whose ranks
   `r_i = rk(e_iω_A)` are locally constant functions on `S`, and in this order
   `λ_H ≅ det(e₁ω_A) ⊗ ⋯ ⊗ det(e_mω_A)` by the direct-sum compatibility of the determinant
   (AlgebraicVectorBundles §3.2); exchanging the adjacent summands `e_iω_A` and `e_jω_A`
   multiplies the comparison by the locally constant sign `(−1)^{r_i r_j}`. The ranks of the
   summands depend on the action, not only on `O`.
5. *Siegel factor.* For the Siegel family (A5.8) the transition factor of `λ_H^{⊗k}` in the frame
   of A6.38 is `det(CΩ + D)^k`, for every `k ∈ ℤ`.

These are elementary consequences of A1.3, A1.9 and A6.38 with the linear algebra of invertible
sheaves; the isogeny case uses in addition A1.2, A3.1, A3.3 and Deligne's theorem. The API is
AbelianHodgeLine.pow, AbelianHodgeLine.mul, AbelianHodgeLine.sectionBaseChange,
AbelianHodgeLine.pullback, AbelianHodgeLine.pullback_isIso_of_degree_invertible and
AbelianHodgeLine.coefficientSplitting.

*Needs:* A1.2, A1.3, A1.9, A3.1, A3.3, A5.8, A6.38; AlgebraicVectorBundles §3.2; Tau Ceti
`InvertibleSheaf.tensorZPow`, `InvertibleSheaf.dual`, `InvertibleSheaf.tensorZPowAddIso`,
`InvertibleSheaf.tensorZPowAddIso_zero_left`, `InvertibleSheaf.tensorZPowMapIso`,
`InvertibleSheaf.pullbackTensorZPowIso`, `FiniteLocallyFreeSheaf.determinant`,
`TauCeti.GroupScheme.pow_eq_one_of_finrank_of_mono`.

**Checks.**

- For `g = 0`, `λ_H = O_S`, every power is `O_S`, and the graded algebra of (1) is
  `H⁰(S, O_S)[t, t^{-1}]` with `t = 1` in degree one.
- `[−1]` acts on `λ_H^{⊗k}` by `(−1)^{gk}`: on an elliptic curve every section `s` of odd weight
  `k` satisfies `[−1]^*s = −s`.
- The automorphism of `E × E` exchanging the factors acts on `ω_{E×E} = ω_E ⊕ ω_E` by the swap,
  of determinant `−1`, hence on `λ_H^{⊗k}` by `(−1)^k`; under `λ_{E×E} ≅ ω_E ⊗ ω_E` it is minus
  the exchange of tensor factors.
- For `E = ℂ/ℤ[i]` and `ℤ[i] ⊗ ℂ ≅ ℂ × ℂ`, the action by multiplication puts `ω_E` in the summand
  where `i` acts by `i`, the conjugate action `a ↦ [ā]` in the other summand.
- In characteristic `p` with `g > 0`, `[p]^*` is zero on `λ_H^{⊗k}` for `k > 0` and undefined for
  `k < 0`, although `[p]` is an isogeny: the invertibility of the degree cannot be dropped.
- For `n` invertible on `S`, `[n]^*` is multiplication by the unit `n^{gk}` on every
  `H⁰(S, λ_H^{⊗k})`, `k ∈ ℤ`.

### A6.39a Line bundles of Siegel–Jacobi forms

Define SiegelJacobiLine (A, λ) k m for a principally polarized abelian scheme `π : A → S`, that is
an abelian scheme with a principal polarization `λ : A → A^∨` (A2.5), and integers `k` and `m`: the
line bundle of Siegel–Jacobi forms of weight `k` and index `m`,

```text
𝒥_{k,m}(A, λ) = π^*λ_H^{⊗k} ⊗ M_λ^{⊗m}
```

on `A`, where `λ_H^{⊗k}` is the power of the Hodge line `λ_H = det ω_A` of A6.39 and `M_λ^{⊗m}` the
integer tensor power, formed in the same way, of the graph bundle `M_λ = (id, λ)^*P` of A2.6, `P`
being the Poincaré bundle of A2.2 and `M_λ` rigidified along `e` by its rigidifications. Through 2
and 3 below it is defined on the universal family of any moduli problem of principally polarized
abelian schemes once that family is given, as the Hodge line is in A6.38. Prove
siegelJacobiLine_basic:

1. *Zero section and inversion.* The rigidification of `M_λ` gives `e^*𝒥_{k,m}(A, λ) ≅ λ_H^{⊗k}`,
   and the symmetry of `M_λ` (A2.6) gives `[−1]^*𝒥_{k,m}(A, λ) ≅ 𝒥_{k,m}(A, λ)`, compatibly with
   it.
2. *Base change.* For `b : T → S`, with `b_A : A_T → A`, the base-change comparisons of the dual and
   the Poincaré bundle (A2.2), of the graph bundle (A2.6) and of the Hodge line (A6.38) give
   `b_A^*𝒥_{k,m}(A, λ) ≅ 𝒥_{k,m}(A_T, λ_T)`, compatible with 1, the identity for `b = id_S` and
   satisfying the cocycle condition for `c : T′ → T`.
3. *Isomorphisms.* An isomorphism `f : (A, λ) → (B, μ)` of principally polarized abelian schemes
   (`f^∨ ∘ μ ∘ f = λ`, A2.5) gives `f^*𝒥_{k,m}(B, μ) ≅ 𝒥_{k,m}(A, λ)`, from
   `f^*M_μ = (f, μ ∘ f)^*P_B ≅ (id, f^∨ ∘ μ ∘ f)^*P_A = M_λ`, by the definition of `f^∨` through the
   Poincaré bundles (A2.2), and from `det(f^*)` on the Hodge line (A6.39(3)); these isomorphisms are
   functorial and compatible with 2, so `Aut_S(A, λ)` acts on `H⁰(A, 𝒥_{k,m}(A, λ))`. For
   `f = [−1]` this isomorphism is `(−1)^{gk}` times that of 1, `det([−1]^*)` being `(−1)^g` on `λ_H`
   (A6.39).
4. *Weight and index.* The product isomorphisms of A6.39(1), which hold for every line bundle,
   applied to `λ_H` and to `M_λ` give `𝒥_{k,m} ⊗ 𝒥_{k′,m′} ≅ 𝒥_{k+k′,m+m′}`, associative,
   commutative and unital with `𝒥_{0,0} = O_A`, and compatible with 1–3. On sections they make
   `⊕_{k,m ∈ ℤ} H⁰(A, 𝒥_{k,m}(A, λ))` a commutative `ℤ²`-graded `H⁰(S, O_S)`-algebra: the product of
   a form of weight `k` and index `m` with one of weight `k′` and index `m′` has weight `k + k′` and
   index `m + m′`.
5. *Products of abelian schemes.* For principally polarized `(A, λ)` and `(B, μ)` over `S`,
   `𝒥_{k,m}(A ×_S B, λ × μ) ≅ pr_A^*𝒥_{k,m}(A, λ) ⊗ pr_B^*𝒥_{k,m}(B, μ)`, by
   `λ_{H,A×B} ≅ λ_{H,A} ⊗ λ_{H,B}` (A6.38) and the duality of products of A2.2, under which
   `M_{λ×μ} ≅ pr_A^*M_λ ⊗ pr_B^*M_μ`.

These are consequences of the definitions with A2.2, A2.6, A6.38 and A6.39. The API is
SiegelJacobiLine.zeroSection, SiegelJacobiLine.baseChange, SiegelJacobiLine.ofIso,
SiegelJacobiLine.mul and SiegelJacobiLine.prod.

*Needs:* A2.2, A2.5, A2.6, A6.38 and A6.39.

**Checks.**

- For relative dimension `0`, `A = S`, `λ_H = O_S` and `M_λ = O_S`, so every `𝒥_{k,m}` is `O_S`
  and the algebra of 4 is the Laurent polynomial ring in two variables over `H⁰(S, O_S)`.
- The index is measured against twice the polarization. For `m ≥ 1` and relative dimension `g`,
  `M_λ^{⊗m}` is relatively ample with Mumford map `2mλ` (A2.3, A2.6), of degree `(2m)^{2g}`, so by
  A2.4 `π_*𝒥_{k,m}(A, λ) = λ_H^{⊗k} ⊗ π_*M_λ^{⊗m}` is locally free of rank `(2m)^g`, commuting with
  base change. A line bundle `L` with `φ_L = λ`, which exists only locally (A2.6), in place of
  `M_λ` would give rank `m^g`. For `m ≤ −1` and `g ≥ 1` no fibre of `𝒥_{k,m}` has a nonzero
  section: a section of the inverse `N^{−1}` of an ample `N` on an abelian variety of dimension
  `g ≥ 1` would have an effective divisor `D` with `(N^{g−1} · D) = −(N^g) < 0`, against A2.7 if
  `D ≠ 0`, and `D = 0` would make `N` trivial.
- Elliptic curves. For an elliptic curve `E/S` with `λ_E^can` (Conventions), `λ_H = ω_E` (A6.38),
  and by the elliptic comparison of A2.2 the graph bundle of `λ_E^can` is `(id, [−1])^*𝒫`, for the
  Poincaré bundle `𝒫` of ModularCurves §2.4 on `E ×_S E` that classifies `a ↦ O([a] − [0])`. So
  `𝒥_{k,m}(E, λ_E^can) = ((id, [−1])^*𝒫)^{⊗m} ⊗ π^*ω_E^{⊗k}`, of degree `2m` on every fibre (A2.6,
  first Check), with `e^*𝒥_{k,m} = ω_E^{⊗k}`; for `m ≥ 1`, `π_*𝒥_{0,m}` has rank `2m`.
- On `E × E′` with the product polarization, 5 gives a bundle of bidegree `(2m, 2m)` on the fibres,
  and for `m ≥ 1`, `π_*𝒥_{0,m}` has rank `4m² = (2m)²`, as the second Check says for `g = 2`.

### A6.40 Saturation of Hom under specialization

Prove homSpecializationSaturation. Let `S` be a connected locally Noetherian scheme, `A, B` abelian
schemes over `S`, `s̄` a geometric point of `S` and `n ≥ 1` an integer invertible on `S`. The injective
restriction `Hom_S(A, B) → Hom(A_s̄, B_s̄)` of A6.25(1) has cokernel without `n`-torsion: if
`φ : A_s̄ → B_s̄` is a homomorphism and `nφ` is the restriction of some `ψ ∈ Hom_S(A, B)`, then `ψ = nχ`
for a unique `χ ∈ Hom_S(A, B)`, and `φ` is the restriction of `χ`. Restriction commutes with passage to
`n`-torsion: the fibre of `ψ|_{A[n]}` at `s̄` is `ψ_s̄|_{A_s̄[n]}`, since the formation of `A[n]` commutes
with base change (A3.2). Over a base of characteristic zero every `n` is invertible, so the cokernel is
torsion-free; if `S` is moreover normal, it is integral, and A6.25(2) identifies `Hom_S(A, B)` with the
Hom of the generic fibres, after spreading a homomorphism of generic fibres over a dense open by finite
presentation, as in A1.8. The proof: `ψ_s̄ = nφ` kills `A_s̄[n]`. The group schemes `A[n]` and `B[n]` are finite étale over
`S` (A3.2(1)), and the locus of `A[n]` on which `ψ|_{A[n]}` and `0` agree is open and closed, because
their target `B[n]` is unramified and separated over `S`. Each connected component of `A[n]` is finite
étale over the connected `S`, hence maps onto `S` and meets the fibre over `s̄`, where the two maps
agree; so `ψ` kills `A[n]`, and `ψ = nχ` by A3.4. Then `n(φ − χ_s̄) = 0`, and `φ = χ_s̄` because
`Hom(A_s̄, B_s̄)` is torsion-free (A3.4). *Needs:* A3.2, A3.4, A6.25.

**Checks.**

- For the Legendre family `y² = x(x − 1)(x − λ)` over `S = Spec ℚ[λ, 1/(λ(λ − 1))]` and `s̄` over
  `λ = −1`, where the fibre `y² = x³ − x` has `End = ℤ[i]`: `End_S(E) = ℤ` because `j` is not
  constant, and the cokernel `ℤ[i]/ℤ` is torsion-free though nonzero, so saturation does not assert
  surjectivity.
- The hypothesis that `n` is invertible cannot be dropped. Over a complete discrete valuation ring `R`
  of characteristic zero with residue characteristic `p`, let `E` have supersingular reduction, let `C`
  be a cyclic subgroup of order `p²` of the generic fibre (after a finite extension of `R`) and `E″` the
  quotient of `E` by its closure (A3.3). The special fibre of that closure is a finite subgroup scheme
  of order `p²` of the supersingular `E_s̄`, hence equals `E_s̄[p]`, so the special fibre of `ψ : E → E″`
  is `p` times an isomorphism, while `ψ`, whose generic kernel `C` does not contain the generic `E[p]`,
  is not divisible by `p`: the cokernel has `p`-torsion.

### A6.41 Isogeny factors

Define IsIsogenyFactor B A for abelian varieties `A`, `B` over `K`: there are an abelian variety `C`
over `K` and an isogeny `B × C → A` over `K` (Tau Ceti `IsIsogeny`, `prod`). Every `A` has the
zero-dimensional abelian variety and `A` itself (with `C` zero-dimensional) as isogeny factors. A
simple isogeny factor is an isogeny factor that is simple (A6.4). The field `K` is part of the
relation. Prove isIsogenyFactor_iff: the following are equivalent. (1) `B` is an isogeny factor of
`A`. (2) `B` is isogenous to an abelian subvariety of `A`. (3) There are `f ∈ Hom⁰(B, A)` and
`r ∈ Hom⁰(A, B)` with `r ∘ f = 1`, so that `B` is a direct summand of `A` in the category of abelian
varieties over `K` with the groups `Hom⁰`. For (1) ⇒ (3), compose the isogeny `φ : B × C → A` and
its quasi-inverse `ψ ∈ Hom⁰(A, B × C)` (A3.3, A3.4) with the inclusion and projection of `B`. For
(3) ⇒ (2), take integers `m, m′ > 0` with `f′ = mf` and `r′ = m′r` integral; the image `B′ = f′(B)`
is an abelian subvariety (A6.3), and `f′ : B → B′` is surjective with kernel inside `B[mm′]`, since
`r′ ∘ f′ = [mm′]`, so it is an isogeny (A3.1, as in A6.4). For (2) ⇒ (1), A6.5 gives a complement
`C` of `B′` with `B′ × C → A` an isogeny, composed with an isogeny `B × C → B′ × C`. The relation is
transitive, invariant under isogenies of `A` and of `B`, and stable under extension of `K` (base
change of an isogeny is an isogeny). If `A` is isogenous to `A₁^{n₁} × ⋯ × A_r^{n_r}` as in A6.5,
the simple isogeny factors of `A` are the `B` isogenous to some `A_i`, and for such `B` the power
`B^m` is an isogeny factor exactly when `m ≤ n_i`; `n_i` is the multiplicity of `B` in `A`, the rank
of `Hom⁰(B, A)` as a right `End⁰(B)`-module (A6.4).

For an algebraic closure `K̄`, an abelian variety `B′` over `K̄` is a geometric isogeny factor of
`A` when it is an isogeny factor of `A_{K̄}`, and `B` over `K` is a geometric isogeny factor of `A`
when `B_{K̄}` is one. Every isogeny factor over `K` is a geometric one; the converse fails (Checks).
*Needs:* A3.1, A3.3, A3.4, A6.3, A6.4, A6.5; A6.10, A6.11, A6.34 (Checks only); Tau Ceti
`IsIsogeny`, `prod`, base change along field extensions.

**Checks.**

- For non-isogenous elliptic curves `E`, `E′` over `K`, `Hom⁰(E, E′ × E′) = 0` (A6.4), so by (3)
  `E` is not an isogeny factor of `E′ × E′` although its dimension fits; `E` is a simple isogeny
  factor of `E × E′`, of multiplicity one, and of `E × E`, of multiplicity two.
- The ground field matters. Over `𝔽₅`, `E : y² = x³ − x` has `8` points and its quadratic twist
  `E′ : 2y² = x³ − x` by `𝔽₂₅ = 𝔽₅(√2)` (A6.34) has `4`. Isogenous elliptic curves over `𝔽_q`
  have the same Frobenius characteristic polynomial (A6.11), hence the same number of points
  `P_π(1)` (A6.10), so `E′` is not an isogeny factor of `E` over `𝔽₅`; over `𝔽₂₅` the substitution
  `y = y″/√2` identifies `E′` with `E`, so `E′` is a geometric isogeny factor of `E`.
- The zero-dimensional abelian variety is an isogeny factor of every `A` but not a simple one,
  since it is not simple (A6.4).

### A6.42 Abelian varieties with complex multiplication

Define HasCM A for an abelian variety `A` of dimension `g` over a field `K`: `End⁰(A)` contains a
commutative semisimple `ℚ`-subalgebra `C` of dimension `2g` with the same identity, that is, a
finite product of number fields embedded unitally in `End⁰(A)` with total degree `2g`. Define
HasGeometricCM A as HasCM of `A_{K̄}` for an algebraic closure `K̄`, which does not depend on the
choice of `K̄`. These are properties: no algebra `C`, CM type, integral order or polarization is
chosen, and `K` may have any characteristic. Prove:

1. *Dimension bound* (cmDimensionBound). Every commutative semisimple subalgebra `C ⊆ End⁰(A)` has
   dimension at most `2g`. For a prime `ℓ` different from the characteristic, `C ⊗ ℚ_ℓ` is a
   finite product of fields acting faithfully on the `2g`-dimensional `V_ℓ A` (A4.1; faithfulness
   from A6.7), so each field factor `F` acts on a nonzero `F`-vector space, and the dimensions add
   up to `dim_ℚ C ≤ 2g`. Thus HasCM asks for a commutative semisimple subalgebra of the largest
   possible dimension.
2. *Simple factors* (hasCM_iff_simpleFactors). `A` has CM exactly when every simple isogeny factor
   `B` of `A` (A6.41) has a subfield of `End⁰(B)` of degree `2 dim B`; in particular a simple `A`
   has CM exactly when `End⁰(A)` contains a field of degree `2g`. If `A` is isogenous to
   `A₁^{n₁} × ⋯ × A_r^{n_r}` (A6.5) and `F_i ⊆ End⁰(A_i)` has degree `2 dim A_i`, the diagonal
   `∏_i F_i^{n_i} ⊆ ∏_i M_{n_i}(End⁰ A_i) = End⁰(A)` (A6.8) has dimension `2g`. Conversely, the
   projections of `C` to the factors `M_{n_i}(End⁰ A_i)` have dimensions at most `2n_i dim A_i` by
   (1), and these dimensions sum to at least `dim_ℚ C = 2g`, so each projection attains its bound,
   and it suffices to treat `A = Bⁿ` with `B` simple, `D = End⁰(B)` of centre `Z`, `e = [Z : ℚ]` and
   `[D : Z] = d²`. The algebra generated by `C` and `Z` is commutative semisimple, a quotient of
   `C ⊗_ℚ Z`, so by (1) it is `C`, and `C` is a `Z`-algebra. Integral multiples of the idempotents
   of `C` cut `Bⁿ`, up to isogeny, into abelian subvarieties isogenous to `B^{n_j}` with
   `Σ_j n_j = n` (A6.3, A6.5); each field factor `L_j` of `C` lies `Z`-linearly in `M_{n_j}(D)`, a
   central simple `Z`-algebra of degree `n_j d` (Tau Ceti's `TauCeti.Algebra.deg_matrix`), so
   `[L_j : Z] ≤ n_j d` by Tau Ceti's `TauCeti.Algebra.finrank_le_deg`, and
   `2n dim B = dim_ℚ C ≤ nde`. Tau Ceti's
   `TauCeti.Algebra.exists_subalgebra_isField_isSeparable_finrank_eq_deg` gives a subfield `F ⊆ D`
   with `[F : Z] = d`, and `[F : ℚ] = de` divides `2 dim B` by A6.12. Hence `de = 2 dim B` and `F`
   is the required field.
3. *Invariance.* HasCM is invariant under isogeny, which identifies the algebras `End⁰`, and is
   preserved by extension of `K`, since `End⁰(A) → End⁰(A_{K′})` is an injective unital ring map
   (A1.9(3)); so CM over `K` implies geometric CM. By (2), `A × A′` has CM exactly when `A` and
   `A′` do, and the zero-dimensional abelian variety has CM.

`A` has a CM isogeny factor when some simple isogeny factor of `A` (A6.41) has CM, equivalently
when some isogeny factor of positive dimension has CM: such a factor `B` has a simple isogeny factor
(A6.5), which is one of `A` by transitivity and has CM by (2) applied to `B`. The zero-dimensional
isogeny factor, which every `A` has and which has CM by (3), does not count.

For an abelian variety with an injective action of `O_L`, `[L : ℚ] = 2g`, as in
ComplexMultiplicationAndExplicitReciprocity §1.2, the field `L ⊆ End⁰(A)` witnesses HasCM; a full
CM action of ShimuraVarieties §5.3 on a complex abelian variety witnesses it through its algebra
`E`; and for an elliptic curve in characteristic `0`, geometric CM is the property
`WeierstrassCurve.HasGeometricCM` of EllipticCurves §1.3 (Checks). These are data or special cases
of the one property defined here. The algebra `C` need not be a product of CM fields: for
`E = ℂ/ℤ[i]`, `End⁰(E²) = M₂(ℚ(i))` (A6.8) contains the quartic field `ℚ(i)(√(1 + i))`, which is
not a CM field: neither `1 − i` nor `2 = (1 + i)(1 − i)` is a square in `ℚ(i)`, so the field does
not contain the conjugate root `√(1 − i)` of `x⁴ − 2x² + 2`, is not Galois over `ℚ`, and has `ℚ(i)`
as its only quadratic subfield, which is not totally real. Over `ℂ`, A6.37 shows that every simple
isogeny factor `B` of an abelian variety with CM has a CM field as `End⁰(B)`; by (1) that field is
the field of (2), of degree `2 dim B`. *Needs:* A1.9, A4.1, A6.3, A6.4, A6.5, A6.41, A6.7, A6.8,
A6.12; A5.1 (Checks only); Tau Ceti `TauCeti.Algebra.finrank_le_deg`, `TauCeti.Algebra.deg_matrix`,
`TauCeti.Algebra.exists_subalgebra_isField_isSeparable_finrank_eq_deg`.

**Checks.**

- An elliptic curve `E` over `K` has CM over `K` exactly when `End_K(E) ≠ ℤ`: an element of
  `End⁰(E)` outside `ℚ` generates a field whose degree divides `2` (A6.12), a quadratic field. For
  `E : y² = x³ − x`, `End_ℚ(E) = ℤ` (A1.9, Checks), so `E` has no CM over `ℚ`; over `ℚ(i)` the
  automorphism `(x, y) ↦ (−x, iy)`, whose square is `[−1]`, generates `ℚ(i)`, so `E` has CM over
  `ℚ(i)` and geometric CM.
- For `E₁ = ℂ/ℤ[i]` and `E₂ = ℂ/ℤ[√−2]`, `End⁰(E₁) = ℚ(i)` and `End⁰(E₂) = ℚ(√−2)` (A5.1); these
  fields are not isomorphic, so `E₁` and `E₂` are not isogenous and
  `End⁰(E₁ × E₂) = ℚ(i) × ℚ(√−2)` (A6.8). It is commutative semisimple of dimension `4 = 2g`, so
  `E₁ × E₂` has CM, but it contains no field of degree `4`, since a subfield with the same identity
  embeds in each factor. A definition asking for a field of degree `2g` rejects this product.
- Semisimplicity cannot be dropped. For `E` over `ℂ` with `End E = ℤ` and `A = E⁸`,
  `End⁰(A) = M₈(ℚ)` (A6.8) contains the commutative subalgebra of the matrices
  `aI + [[0, X], [0, 0]]` with `a ∈ ℚ` and `X ∈ M₄(ℚ)`, of dimension `17 > 16 = 2g`, since
  `[[0, X], [0, 0]][[0, Y], [0, 0]] = 0`. `A` has no CM, by (2): its only simple isogeny factor `E`
  has `End⁰(E) = ℚ`, with no quadratic subfield.
- For `E` over `ℂ` with `End E = ℤ`, `E` has no CM isogeny factor, although its zero-dimensional
  isogeny factor has CM: an isogeny factor of positive dimension has dimension one, so it is
  isogenous to `E` and its `End⁰` is `ℚ`. `E × E₁`, with `E₁ = ℂ/ℤ[i]` as above, has the CM
  isogeny factor `E₁` but no CM, by (2).

### A6.43 Rosati involutions and polarized adjoints over a base

Define LocalizedHom.adjoint. Let `S` be any scheme, `ℤ ⊆ D ⊆ ℚ` a localization, and `λ_A`, `λ_B`
`D`-polarizations (A6.27) of abelian schemes `A`, `B` over `S`. Prove first
AbelianScheme.dualMap_add: the dual map of A2.2 is additive, `(f + g)^∨ = f^∨ + g^∨` for
`f, g ∈ Hom_S(A, B)`. For a point `M` of `B^∨` over an `S`-scheme `T`, the homomorphism `φ_M`
vanishes on every geometric fibre by A2.10 and is therefore zero by A1.2(3), so
`m^*M ≅ p₁^*M ⊗ p₂^*M` as rigidified line bundles on `B_T ×_T B_T` (A2.3), and pulling back along
`(f, g)` gives `(f + g)^*M ≅ f^*M ⊗ g^*M`. Hence `f ↦ f^∨` is a group homomorphism
`Hom_S(A, B) → Hom_S(B^∨, A^∨)` and extends `D`-linearly to `Hom_D(A, B) → Hom_D(B^∨, A^∨)`. For
`f ∈ Hom_D(A, B)` put `f^† = λ_A^{-1} ∘ f^∨ ∘ λ_B ∈ Hom_D(B, A)`, where `f^∨` is this extension and
`λ_A^{-1}` is the inverse of the `D`-isogeny `λ_A` in the category of A6.26. For `B = A` and
`λ_B = λ_A = λ` this is the Rosati involution `α ↦ α^†` of `End_D(A)`. Prove: `†` is `D`-linear,
`(g ∘ f)^† = f^† ∘ g^†`, `id^† = id`, and `f^{††} = f`, using biduality `κ` (A2.2) and the
symmetry of `λ_A` and `λ_B`, so the Rosati involution is a `D`-linear anti-involution of
`End_D(A)` fixing `D`; the Rosati involution depends only on the weak `D`-polarization of `λ`,
since `(cλ)^{-1} α^∨ (cλ) = α^†` for every unit `c` of `D`. For `D`-polarized `(A₀, λ₀)` and
`(A, λ)` the pairing `⟨x, y⟩ = x^† ∘ y ∈ End_D(A₀)` on `Hom_D(A₀, A)` is `D`-bilinear and
hermitian for the Rosati involution of `λ₀`: `⟨x, y⟩^† = ⟨y, x⟩`, `⟨x, y ∘ a⟩ = ⟨x, y⟩ ∘ a` and
`⟨x ∘ a, y⟩ = a^† ∘ ⟨x, y⟩` for `a ∈ End_D(A₀)`, and `⟨u ∘ x, y⟩ = ⟨x, u^† ∘ y⟩` for
`u ∈ End_D(A)`. Forming `f^†` commutes with base change along every `T → S` (A1.9(3), the base
change of duals in A2.2, and Polarization.baseChange of A2.5). The adjoints of quasi-polarized
`p`-divisible groups and of strict formal `O_F`-modules with their relative duality belong to
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43.

A polarization `λ` (A2.5) is a `D`-polarization exactly when `ker λ` is killed by an integer `n`
invertible in `D`: then `[n] = μ ∘ λ` for a homomorphism `μ` (A3.1, A3.3), `λ ∘ μ = [n]` because
`λ` is an epimorphism, and `μ/n` is the inverse; conversely, if `ν/n` is an inverse, then
`ν ∘ λ = [n]` in `End_S(A)`, which is torsion-free (A3.4), so `[n]` kills `ker λ`. This holds for
`D = ℚ` when the degree function of `λ` takes finitely many values `d₁, …, d_m`: on the open and
closed piece of degree `d_i` the kernel has rank `d_i²` and is killed by `d_i²` (Deligne's theorem,
Tau Ceti's `TauCeti.GroupScheme.pow_eq_one_of_finrank_of_mono`), so `ker λ` is killed by
`d₁² ⋯ d_m²`; this covers every quasi-compact `S` and every polarization of numerical degree `d`.
For `D = ℤ_(p)` it holds when `d₁, …, d_m` are moreover prime to `p`. For every polarization `λ` and
every `d ≥ 1`, `λ` restricts to a `ℚ`-polarization over the open and closed subscheme `S_d` where
its degree is `d`, so its Rosati involution is defined on each `End_ℚ(A_{S_d})`, compatibly with
base change. Over a field, with `D = ℚ`, the Rosati involution is that of A3.9, and with real
coefficients the adjoint is A6.24's CoefficientHom.polarizedAdjoint. *Needs:* A1.2, A1.9, A2.2,
A2.3, A2.5, A2.10, A3.1, A3.3, A3.4, A3.9, A6.26, A6.27; Tau Ceti
`TauCeti.GroupScheme.pow_eq_one_of_finrank_of_mono`.

**Checks.**

- A polarization need not be a `ℚ`-polarization. Let `S = ⨿_{n≥1} Spec ℂ`, `E` an elliptic curve
  with `End E = ℤ` and principal polarization `λ_E`, and `A = E × E` over `S` with the polarization
  `λ_E × nλ_E` on the `n`-th component, of degree `n`. For the constant endomorphism
  `α(x, y) = (y, 0)`, the fibrewise Rosati involution gives `α^†(x, y) = (0, x/n)` on the `n`-th
  component, with no common denominator, so `α^† ∉ ℚ ⊗ End_S(A)`: this `λ` is a polarization but
  not a `ℚ`-polarization, and its Rosati involution is not defined on `End_ℚ(A)`.
- For an elliptic curve `E/S` with its principal polarization and an isogeny `α` of constant degree
  `d`, `λ^{-1}` is integral, so `α^†` is an endomorphism, and `α^† ∘ α = [d]`: both sides agree on
  every geometric fibre (A3.9, Checks), and A1.2(3) applies to their difference.
- For `A₀ = E` and `A = Eⁿ` over a connected `S` with `End_S(E) = ℤ` and principal product
  polarizations, `Hom(E, Eⁿ) = ℤⁿ` and `⟨x, y⟩ = Σ_i x_i y_i`: the dual of `x` is
  `(ξ_i) ↦ Σ_i x_i ξ_i` on `(E^∨)ⁿ`, so `x^†(Q_1, …, Q_n) = Σ_i x_i Q_i`. The pairing is the standard
  inner product, and `⟨x, x⟩ > 0` for `x ≠ 0`.

### Examples

For an elliptic curve `E/𝔽_q` with `#E(𝔽_q) = q + 1 − a`: `deg π = q`, `deg(1 − π) = #E(𝔽_q)`, `P_π = X² − aX + q`,
`π^†π = q`, and `End⁰` is an imaginary quadratic field or a quaternion algebra. For `A = E × E` over `ℂ` with
`End E = ℤ`: `End⁰ A = M₂(ℚ)`, the Rosati involution of the product polarization is transposition,
`Tr(αα^†)` is twice the sum of squares of the entries, `NS(A)` has rank `3`, and the principal polarizations
correspond to positive definite unimodular `2 × 2` integral matrices up to `GL₂(ℤ)`-congruence, of which there
is a single class, that of the identity, so the product polarization is the only principal polarization up
to isomorphism. For `L/K` quadratic and `E/K`, `Res_{L/K}(E_L) ∼ E × E^χ` by an isogeny of degree `4`.

### Dependencies

A0–A5; Tau Ceti `AbelianVariety`, `End`, `IsIsogeny`, `prod`, `ClosedSubgroupScheme`, `IsAlbanese`,
`leftComp`, `rightComp`; JacobianChallenge Layers D, E and F; AlgebraicModuliForArithmeticGeometry Layers 1–3, 5 and 7;
SchemeAndStackFoundations Layer 1, Layer 5; StableReduction Layer 2; AlgebraicVectorBundles L0C; Mathlib polynomial, matrix,
semisimplicity and `p`-adic libraries.
A6.25 uses SchemeAndStackFoundations §0.9; EtaleCohomologyFoundations §F.0.2.
A6.39 uses AlgebraicVectorBundles §3.2. A6.42 uses Tau Ceti `TauCeti.Algebra.finrank_le_deg`,
`TauCeti.Algebra.deg_matrix` and
`TauCeti.Algebra.exists_subalgebra_isField_isSeparable_finrank_eq_deg`; A6.43 uses Tau Ceti
`TauCeti.GroupScheme.pow_eq_one_of_finrank_of_mono`.

## Layer A7: Semi-abelian schemes and 1-motives

A semi-abelian scheme is a smooth commutative group scheme whose geometric fibres are extensions of
abelian varieties by tori. Where its toric rank is locally constant it is an extension of an
abelian scheme by a torus, and such extensions are classified by homomorphisms from the character
sheaf of the torus to the dual abelian scheme. A 1-motive is a homomorphism from a lattice to such
an extension. This layer defines semi-abelian schemes and 1-motives over any scheme and, over `ℂ`,
constructs their Hodge realization and proves Deligne's equivalence of complex 1-motives with the
torsion-free mixed Hodge structures of types `(0, 0)`, `(0, −1)`, `(−1, 0)` and `(−1, −1)` whose
weight `−1` part is polarizable, with Cartier duality and polarizations, families over a complex
base, and the symmetric description of a 1-motive by an abelian scheme, two lattices, homomorphisms
to the dual pair and a trivialization of the Poincaré biextension ([Deligne], §10). It ends with
the abelian variety `G(ℂ)/u(Y)` of a positive polarized complex 1-motive. Values that the source
writes in `ℤ(1) = 2πiℤ` are written here divided by `2πi`, the lattice of Tau Ceti's Tate
structure being `ℤ ⊂ ℂ`.

### A7.1 Semi-abelian schemes

Define IsSemiAbelian G (suggested home `TauCeti/AlgebraicGeometry/SemiAbelian/Basic`) for a
commutative group object `G` of `Over S` over a scheme `S`: the structure morphism of `G` is
smooth, separated and of finite presentation, and every geometric fibre `G_s̄` is connected and an
extension `0 → T_s̄ → G_s̄ → A_s̄ → 0` of an abelian variety by a torus (GroupSchemesOverABase
§2.1). A semi-abelian scheme over `S` is such a `G`, and a semi-abelian variety is a semi-abelian
scheme over a field. In a geometric fibre, `T_s̄` is the maximal torus and `A_s̄ = G_s̄/T_s̄`, so
both are determined by `G_s̄`; the toric rank is the function `s ↦ dim T_s̄` and the abelian rank
the function `s ↦ dim A_s̄`. The definition is fibrewise: the toric rank may jump in a family,
and no torus or extension over `S` is part of the data.

Prove semiAbelianExtension. (1) For an abelian scheme `A` and a torus `T` over `S`, every
commutative extension `0 → T → G → A → 0` of group schemes over `S` is a semi-abelian scheme whose
toric rank is the rank of `T`, locally constant on `S`; in particular an abelian scheme is
semi-abelian of toric rank `0`, and a torus of rank `r` is semi-abelian of toric rank `r`. (2)
Conversely, if the toric rank of a semi-abelian `G` over `S` is locally constant, the tori `T_s̄`
are the geometric fibres of a unique subtorus `T ⊆ G`, and `G/T` is an abelian scheme `A`, so that
`G` is an extension `0 → T → G → A → 0`, unique up to unique isomorphism. (3) Every homomorphism
from a torus to an abelian scheme over `S` is zero, so a homomorphism `G → G′` of such extensions
carries `T` into `T′` and induces a homomorphism `A → A′` ([Lan], Definition 3.3.1.1 and Remarks
3.3.1.2–3.3.1.3, pp. 191–192, and Theorem 3.3.1.9, Corollary 3.3.1.10, p. 193; Faltings–Chai I,
Definition 2.3 and Remark 2.4, p. 8).

*Needs:* A0.1; GroupSchemesOverABase §2.1 (tori).

**Checks.**

- `𝔾_a` over a field is smooth, connected and commutative but excluded: its maximal torus is
  trivial and it is not an abelian variety, so it is no extension of an abelian variety by a torus.
- For an elliptic curve `E` over a field, `𝔾_m × E` is semi-abelian of toric rank `1` and abelian
  rank `1`, while `(ℤ/2) × E` is smooth, proper and commutative but excluded, its fibre being
  disconnected.
- The toric rank can jump. Over `S = Spec ℚ[t, 1/(4 + 27t)]` the Weierstrass curve
  `y² = x³ + x² + t` has discriminant `−16t(4 + 27t)`, so its fibres off `t = 0` are elliptic
  curves, and its fibre at `t = 0` is the nodal cubic `y² = x²(x + 1)`, whose tangents `y = ±x` at
  the node are rational. Its smooth locus, with its group law, is a semi-abelian scheme of toric
  rank `0` off `t = 0` and `1` at `t = 0`, where its fibre is `𝔾_m`; it is not an extension of an
  abelian scheme by a torus over the connected base `S`.

### A7.2 Extensions of abelian schemes by tori

Prove TorusExtension.classification: let `S` be a scheme, `A` an abelian scheme
over `S` and `T` an isotrivial torus over `S`, that is one split by a finite étale surjective base
change (GroupSchemesOverABase §2.1), with character sheaf `X` (GroupSchemesOverABase §2.3).
Commutative extensions `0 → T → G → A → 0` correspond to homomorphisms `c : X → A^∨` (an
anti-equivalence of categories, and for fixed `A`, `T` a classification of extension classes). The
rigidified line bundle `c(χ)` attached to a character `χ` corresponds to the pushout of the torsor
`G → A` along `−χ`, so that the functions on `G` of weight `χ` under `T` are the sections of
`c(χ)`; this sign, equivalently the use of the inverse Poincaré biextension, is kept in
reconstruction, multiplication, base change and duality. The extension law puts each class in
`Pic⁰ = A^∨` (A2.2), and `G` is the relative spectrum over `A` (AlgebraicVectorBundles §4.2) of the
`X`-graded algebra `⊕_χ c(χ)`, with multiplication from the Poincaré biextension (A2.3); a split
torus is not assumed without an étale trivialization, along which the construction descends
([Lan], Proposition 3.1.5.1, p. 183, and 4.2.1.7, 4.2.1.13, pp. 210 and 213).

*Needs:* A7.1; A2.2 and A2.3 (dual abelian scheme and Poincaré bundle, biextension identities);
GroupSchemesOverABase §§2.1 and 2.3; AlgebraicVectorBundles §4.2; SchemeAndStackFoundations
§§1.1, 1.15 and 1.16 (descent along an étale trivialization, torsors, pushforward of torsors).

**Checks.**

- `c = 0` gives the split extension `A × T`.
- For `X = ℤ` and `c(1) = P`, write `L_P` for the rigidified line bundle of `P ∈ A^∨`. Pushout
  along `−1` has line `L_P`, while pushout along `+1` has line `L_P⁻¹ = L_{−P}`; replacing the sign
  exchanges these two lines.
- For `T = 𝔾_m` and `c(1) = P` of finite order `n` in `A^∨(S)`, the pushout of the extension along
  `z ↦ z^m` has `c(1) = mP`, so it splits exactly when `n` divides `m`.

### A7.3 One-motives

Define OneMotive S (suggested home `TauCeti/AlgebraicGeometry/OneMotive/Basic`): a 1-motive
`M = [u : Y → G]` over a scheme `S` consists of an étale sheaf `Y` on `S` locally isomorphic to a
constant free `ℤ`-module of finite rank, a semi-abelian scheme `G` over `S` (A7.1) of locally
constant toric rank with its extension `0 → T → G → A → 0` of an abelian scheme `A` by a torus `T`
with character sheaf `X(T)`, and a homomorphism `u : Y → G` ([Deligne], (10.1.10), p. 59). A
morphism `[u : Y → G] → [u′ : Y′ → G′]` is a pair of a homomorphism `f : Y → Y′` and a
homomorphism of group schemes `g : G → G′` with `g ∘ u = u′ ∘ f`; `g` carries `T` into `T′`. The
weight filtration of `M` is `W₋₂M = [0 → T]`, `W₋₁M = [0 → G]` and `W₀M = M`. A complex
1-motive (ComplexOneMotive, suggested home `TauCeti/AlgebraicGeometry/OneMotive/Complex`) is a
1-motive over `Spec ℂ`: `Y` a free `ℤ`-module of finite rank, `G` a semi-abelian variety and
`u : Y → G(ℂ)`. Base change along a morphism `S′ → S` takes 1-motives over `S` to 1-motives over
`S′`; in particular a 1-motive `M` over a scheme `S` over `ℂ` has at each `s ∈ S(ℂ)` the complex
1-motive `M_s`.

*Needs:* A7.1; GroupSchemesOverABase §2.3 (the character sheaf of a torus).

**Checks.**

- Over a field, a morphism `[ℤ → 𝔾_m, 1 ↦ q] → [ℤ → 𝔾_m, 1 ↦ q′]` is a pair of integers `(m, n)`,
  `f` being multiplication by `m` and `g(z) = z^n`, with `q^n = q′^m`. Over `ℚ`, for `q = 2` and
  `q′ = 3` only `(0, 0)` qualifies, and the endomorphisms of `[ℤ → 𝔾_m, 1 ↦ 2]` are the pairs
  `(m, m)`; without the condition `g ∘ u = u′ ∘ f` every pair would be a morphism.
- `[ℤ → 𝔾_a, 1 ↦ 1]` is not a 1-motive: `𝔾_a` is not semi-abelian (A7.1).

### A7.4 The Hodge realization of a complex 1-motive

Construct ComplexOneMotive.hodgeRealization for a complex 1-motive `M = [u : Y → G]` (A7.3), with
`0 → T → G → A → 0`. The analytification `G(ℂ)` (ComplexComparisonPartII C-1.1) is a connected
commutative complex Lie group; its exponential `exp : Lie G → G(ℂ)` is a
surjective holomorphic homomorphism whose kernel `H₁(G, ℤ)`, Tau Ceti's `TauCeti.lieExpLattice` of the
underlying real Lie group, is a discrete subgroup, free of rank `2 dim A + dim T` and an extension of
the lattice `H₁(A, ℤ)` of A5.1 by `H₁(T, ℤ) = Hom(X(T), 2πiℤ)` inside `Lie T = Hom(X(T), ℂ)`. Put
`H_ℤ(M) = {(x, y) ∈ Lie G × Y : exp x = u(y)}`, with the increasing filtration `W₋₃ = 0`,
`W₋₂ = H₁(T, ℤ) × {0}`, `W₋₁ = H₁(G, ℤ) × {0}`, `W₀ = H_ℤ(M)`, and on `H_ℂ(M) = H_ℤ(M) ⊗ ℂ` the
decreasing filtration `F^{−1} = H_ℂ(M)`, `F⁰ = ker α_ℂ`, `F¹ = 0`, where `α_ℂ : H_ℂ(M) → Lie G` is
the `ℂ`-linear extension of `(x, y) ↦ x`. Prove: `H_ℤ(M)` is free of rank
`rank Y + 2 dim A + dim T`, in an exact sequence `0 → H₁(G, ℤ) → H_ℤ(M) → Y → 0`; `α_ℂ` is
surjective; `H(M) = (H_ℤ(M), W, F)`, with rational weight filtration `W ⊗ ℚ`, is a Tau Ceti mixed
Hodge structure on the torsion-free module `H_ℤ(M)` in which only the types `(0, 0)`, `(0, −1)`,
`(−1, 0)` and `(−1, −1)` occur; and there are natural isomorphisms `Gr₋₂ ≅ H₁(T, ℤ)` of type
`(−1, −1)`, `Gr₋₁ ≅ H₁(A, ℤ)` with the homological Hodge structure of A5.2, polarizable
(`TauCeti.Hodge.IsPolarizable`) by A5.5, and `Gr₀ ≅ Y` of type `(0, 0)`. A morphism `(f, g)` induces
the `ℤ`-linear map `(x, y) ↦ (Lie(g)(x), f(y))`, whose rational extension is a morphism of mixed
Hodge structures; this makes `H` a functor, the Hodge realization. The route: `F⁰ ∩ W₋₂ = 0` because
`H₁(T, ℤ) ⊗ ℂ → Lie T` is an isomorphism; `F⁰ ∩ W₋₁` has dimension `dim A` and maps into, hence
onto, the kernel of `H₁(A, ℤ) ⊗ ℂ → Lie A`, the Hodge filtration of A5.2; and `F⁰` maps onto
`Gr₀ ⊗ ℂ` because `H₁(G, ℤ)` spans `Lie G` over `ℂ` ([Deligne], (10.1.1)–(10.1.4), pp. 53–56,
with (10.1.3.1) for `H_ℤ(M)` and (10.1.3.2) for its mixed Hodge structure).

*Needs:* A7.1, A7.3; A5.1, A5.2 and A5.5 (lattice uniformization, the
homological Hodge structure, the polarized Hodge equivalence); ComplexComparisonPartII C-1.1; Tau
Ceti `TauCeti.Hodge.MixedHodgeStructure`, `TauCeti.Hodge.MixedHodgeStructure.Hom`,
`TauCeti.Hodge.IsPolarizable`, `lieExp`, `TauCeti.lieExpAddMonoidHom`,
`TauCeti.lieExp_surjective_of_preconnectedSpace`, `TauCeti.lieExpLattice`,
`TauCeti.discreteTopology_ker_lieExpAddMonoidHom` and `TauCeti.free_ker_lieExpAddMonoidHom`.

**Checks.**

- `Y = 0` and `T = 0`: `H(M) = H₁(A, ℤ)`, pure of weight `−1`, and `F⁰` is the kernel of
  `H₁(A, ℤ) ⊗ ℂ → Lie A`, the `−i`-eigenspace of the complex structure `J`: the homological
  structure of A5.2, whose `H^{−1,0}` is the `+i`-eigenspace.
- `Y = 0` and `G = 𝔾_m^r`: `H(M) = (2πiℤ)^r ⊂ ℂ^r = Lie G` and `F⁰ = 0`, pure of type `(−1, −1)`:
  `r` copies of `ℤ(1)`.
- `Y = ℤ`, `G = 𝔾_m`, `u(1) = q ∈ ℂ^×`, and `L` a logarithm of `q`: `H_ℤ(M)` has the basis
  `e₁ = (2πi, 0)`, spanning `W₋₂ = W₋₁`, and `e₀ = (L, 1)`, and `F⁰` is spanned by
  `2πi·e₀ − L·e₁`; replacing `L` by `L + 2πik` replaces `e₀` by `e₀ + k·e₁` and leaves `F⁰`
  unchanged. An integral lift `±e₀ + m·e₁` of a generator of `Gr₀` lies in `F⁰` exactly when
  `±L + 2πim = 0`, so `H(M)` is the direct sum `ℤ(1) ⊕ ℤ(0)` exactly when `q = 1`. For `q = −1`
  it is not, while `2e₀ − e₁ = (0, 2)` lies in `F⁰`, so `H(M) ⊗ ℚ` splits: the realization keeps
  the torsion point `u(1) = −1`, which a rational structure loses. This is the Kummer 1-motive of
  `q`.
- `𝔾_a` is not semi-abelian, and the recipe fails for it: for `[ℤ → 𝔾_a]` with `1 ↦ a ≠ 0`, `exp`
  is the identity and `H_ℤ = {(na, n)} ≅ ℤ` has `W₋₁ = 0` and `F⁰ = 0`, a rank-one piece of weight
  `0` that is not of type `(0, 0)`.

### A7.5 Deligne's equivalence for complex 1-motives

Prove ComplexOneMotive.hodgeEquivalence: the Hodge realization of A7.4 is an equivalence from
complex 1-motives onto the category of Tau Ceti mixed Hodge structures `H` on free `ℤ`-modules
`H_ℤ` of finite rank, with rational and complex models `H_ℤ ⊗ ℚ` and `H_ℂ = H_ℤ ⊗ ℂ`, such that
`F^{−1}H_ℂ = H_ℂ` and `F¹H_ℂ = 0` (so that only the types `(0, 0)`, `(0, −1)`, `(−1, 0)` and
`(−1, −1)` occur, in weights `−2`, `−1` and `0`) and the graded piece of weight `−1`, on
`Gr₋₁H_ℤ = W₋₁H_ℤ/W₋₂H_ℤ` with `W_kH_ℤ = H_ℤ ∩ W_k(H_ℤ ⊗ ℚ)`, is polarizable
(`TauCeti.Hodge.IsPolarizable`); its morphisms are the `ℤ`-linear maps whose rational extensions are
morphisms of mixed Hodge structures. A quasi-inverse sends `H` to `[u : Y → G]` with `Y = Gr₀H_ℤ`;
`A` the abelian variety of A5.5 with `A(ℂ) = Gr₋₁H_ℂ/(F⁰Gr₋₁H_ℂ + Gr₋₁H_ℤ)`; `T` the torus with
`T(ℂ) = Gr₋₂H_ℂ/Gr₋₂H_ℤ`, whose characters are its holomorphic homomorphisms to `ℂ^×`; `G` the
extension of `A` by `T` whose analytification is `W₋₁H_ℂ/((F⁰ ∩ W₋₁H_ℂ) + W₋₁H_ℤ)`, a quotient by a
discrete subgroup because `F⁰` meets `W₋₁H_ℤ ⊗ ℝ` only in `0`, so that
`Lie G = W₋₁H_ℂ/(F⁰ ∩ W₋₁H_ℂ) = H_ℂ/F⁰` (as `W₋₁H_ℂ + F⁰ = H_ℂ`) and `H₁(G, ℤ) = W₋₁H_ℤ`; and `u`
induced by `H_ℤ → H_ℂ/F⁰ = Lie G → G(ℂ)`, which kills `W₋₁H_ℤ`. The natural isomorphisms are
`M ≅ [u : Y → G]` for `H = H(M)`, given on `G` by `exp`, and `H ≅ H([u : Y → G])`, sending `h` to
its classes in `H_ℂ/F⁰` and in `Gr₀H_ℤ`. Part of the target is the algebraization: `E ↦ E(ℂ)` is
an equivalence from the extensions of `A` by `T` as commutative algebraic groups onto the
extensions of `A(ℂ)` by `T(ℂ)` as complex Lie groups. The route reduces it to `T = 𝔾_m`, where an
extension is a `𝔾_m`-torsor over `A`, the complement of the zero section of a line bundle, with an
isomorphism over `A × A` expressing the group law, passes between holomorphic line bundles and
invertible analytic modules and carries the tensor products (ComplexComparisonPartII C0.3 and C0.4),
and applies proper GAGA on `A` and `A × A` (ComplexComparisonPartII C1.9). For full faithfulness, a
morphism of realizations preserves `F⁰`, `W₋₁` and `W₋₂`, so it induces a holomorphic homomorphism
`G(ℂ) → G′(ℂ)` carrying `T(ℂ)` into `T′(ℂ)`, algebraic on the tori, on the abelian quotients by
A5.5, and on `G` by the algebraization ([Deligne], (10.1.3) and Lemma (10.1.3.3) with its proof,
pp. 53–56).

*Needs:* A7.1, A7.3, A7.4; A5.5; ComplexComparisonPartII C-1.1, C0.3,
C0.4 and C1.9; Tau Ceti `TauCeti.Hodge.MixedHodgeStructure`, `TauCeti.Hodge.MixedHodgeStructure.Hom`
and `TauCeti.Hodge.IsPolarizable`.

**Checks.**

- For the Kummer 1-motive of A7.4, `W₋₁H_ℂ = ℂe₁`, `G(ℂ) = ℂe₁/ℤe₁`, and `u(1)` is the class of
  `e₀`, which modulo `F⁰` is `(L/2πi)·e₁`; the character `z·e₁ ↦ exp(2πiz)` identifies the torus
  with `𝔾_m` and sends `u(1)` to `exp(L) = q`, and `exp` on `Lie 𝔾_m = ℂ` matches it, as
  `α_ℂ(e₁) = 2πi`.
- `z ↦ (log z)/(2πi)` modulo `ℤ + ωℤ`, for `Im ω > 0`, is a well-defined holomorphic homomorphism
  from `ℂ^×` to `E = ℂ/(ℤ + ωℤ)` that is not algebraic, an algebraic homomorphism `𝔾_m → E` being
  constant. On `H₁` it sends `2πi`, which spans the realization of `[0 → 𝔾_m]`, of weight `−2`, to
  `1`, of weight `−1` in that of `[0 → E]`: it is not a morphism of mixed Hodge structures, and the
  equivalence, which is with algebraic homomorphisms, does not see it.

### A7.6 Cartier duality and polarizations of complex 1-motives

For a mixed Hodge structure `H` of A7.5, its twisted dual `H^∨(1)` is `Hom(H_ℤ, ℤ)` with `W_k` the
forms vanishing on `W_{−k−3}H_ℤ` and `F^p` the complex forms vanishing on `F^{−p}H_ℂ`: the dual of
`H` twisted by Tau Ceti's `tateMixed 1`, again a mixed Hodge structure of A7.5, whose graded piece
`Gr_k(H^∨(1)) = Hom(Gr_{−k−2}H_ℤ, ℤ)` carries the dual of the structure of `Gr_{−k−2}` twisted to
weight `k` (`TauCeti.Hodge.HodgeStructureOn.dual`, `TauCeti.Hodge.HodgeStructureOn.tateTwist`).
Define ComplexOneMotive.cartierDual: the Cartier dual `M^∨` of a complex 1-motive `M` is the
1-motive with `H(M^∨) = H(M)^∨(1)` (A7.5), with these identifications of its parts:

- its lattice `Gr₀ = Hom(H₁(T, ℤ), ℤ)` is identified with `X(T)` by `χ ↦ (h ↦ −h(χ)/2πi)`, for
  `H₁(T, ℤ) = Hom(X(T), 2πiℤ)`;
- its torus `T^∨`, with `T^∨(ℂ) = Hom(Y, ℂ)/Hom(Y, ℤ)` from `Gr₋₂ = Hom(Y, ℤ)`, has its character
  group identified with `Y` by `y ↦ (ξ ↦ exp(2πi·ξ(y)))`;
- its abelian part, the abelian variety of `Gr₋₁ = Hom(H₁(A, ℤ), ℤ)`, is identified with the dual
  abelian variety `A^∨` (A2.2) by the isomorphism
  `H₁(A^∨, ℤ) → Hom(H₁(A, ℤ), ℤ)`, `μ ↦ (λ ↦ c₁(P)([μ, λ]))`, with `P` the Poincaré bundle on
  `A × A^∨` and `c₁` and the oriented cycle `[μ, λ]` as in A5.3.

For `λ : M → M^∨` put `ψ_λ(h, h′) = H(λ)(h)(h′)`, a bilinear form on `H_ℤ(M)`. Define
ComplexOneMotive.Polarization: a polarization of `M` is a `λ : M → M^∨` such that `ψ_λ` is
alternating with nonzero determinant and induces on `Gr₋₁H_ℤ(M) = H₁(A, ℤ)` a polarizing form
(`TauCeti.Hodge.IsPolarization`) of the homological Hodge structure of A5.2; it is principal when `λ`
is an isomorphism. Prove ComplexOneMotive.polarization:

(a) the three identifications are isomorphisms of lattices, of tori and of abelian varieties, and
evaluation is a natural isomorphism `M ≅ (M^∨)^∨`;
(b) `λ ↦ ψ_λ` is a bijection from `Hom(M, M^∨)` onto the bilinear forms `ψ` on `H_ℤ(M)` with
`ψ(W₋₂, W₋₁) = ψ(W₋₁, W₋₂) = 0` whose complex extension vanishes on `F⁰ × F⁰`, and `λ` is an
isomorphism exactly when `ψ_λ` is perfect; when `ψ_λ` is alternating, the lattice part
`f : Y → X(T)` of `λ`, given by `ψ_λ(h, ỹ) = h(f(y))/2πi` for `h ∈ H₁(T, ℤ)` and any lift `ỹ` of
`y ∈ Y`, is also the character map `Y → X(T)` of its torus part `T → T^∨`;
(c) the abelian part of a polarization `λ` is the polarization `λ_A` of `A` whose polarizing form
(A5.5) is the form `ψ_λ` induces on `Gr₋₁`; for a principal polarization, `W₋₂H_ℤ(M)` is isotropic
with orthogonal `W₋₁H_ℤ(M)`, the lattice part `Y → X(T)` is an isomorphism and `λ_A` is principal;
(d) `(M, λ) ↦ (H(M), ψ_λ)` is an equivalence from principally polarized complex 1-motives, with the
isomorphisms of 1-motives carrying one polarization to the other, onto the mixed Hodge structures of
A7.5 with a perfect alternating form satisfying the conditions of (b) and polarizing on `Gr₋₁`, with
the isomorphisms preserving the forms.

The conditions of (b) say that `h ↦ ψ(h, ·)` preserves the filtrations of `H(M)` and
`H(M)^∨(1)`, so (a) and (b) are A7.5 applied to the twisted dual, with the graded pieces of A7.4; on
the torus part, `h ↦ ψ_λ(h, ·)` is `x ↦ (y ↦ x(f(y))/2πi)` on `Lie T`, and the character `y` of
`T^∨` pulls back to `exp(x) ↦ exp(x(f(y)))`, the character `f(y)`. In (c), the abelian part is
read through `c₁(P)` and A5.3: for `λ_A = φ_L`, `H₁(λ_A)` followed by the identification sends
`v` to `λ ↦ −E(v, λ)`, `E` the Riemann form of `L`, which is the polarizing form `Q = −E` of A5.2;
`W₋₁ ⊆ W₋₂^⊥` by (b), both are saturated, and a principal `λ` identifies `Gr₀` with
`Hom(Gr₋₂, ℤ)`, so their ranks agree; (d) follows from (b), (c) and A7.5. [Deligne] defines the
Cartier dual over `ℂ` by the twisted dual and the evaluation pairing ((10.2.10), p. 66), constructs
it algebraically, with the dual abelian variety as abelian part ((10.2.11), p. 67), and identifies
the forms of (b) with the biextensions of 1-motives by `𝔾_m` ((10.2.3) and (10.2.3.8)–(10.2.3.9),
pp. 61–63); the signs of the lattice and torus identifications are those that the biextensions of
(10.2.3.4), p. 61, give for the Kummer 1-motive. Deligne defines no polarization of a 1-motive; the
definition and (c)–(d) are stated here.

*Needs:* A7.3, A7.4, A7.5; A2.2, A5.1, A5.2, A5.3 and A5.5; Tau Ceti
`TauCeti.Hodge.tateMixed`, `TauCeti.Hodge.HodgeStructureOn.dual`,
`TauCeti.Hodge.HodgeStructureOn.tateTwist` and `TauCeti.Hodge.IsPolarization`.

**Checks.**

- `M = [0 → A]`: a bilinear form on `H₁(A, ℤ)` satisfies (b) exactly when its real extension is
  invariant under `J`, `F⁰` being the `−i`-eigenspace; the polarizations are the forms `ψ = −E`
  for the integral Riemann forms `E` of A5.2, and `ψ = E` is not one when `A ≠ 0`.
- For the Kummer 1-motive of A7.4 (`Y = ℤ`, `G = 𝔾_m`, `u(1) = q`), with its basis `e₀, e₁` and
  `F⁰` spanned by `v = 2πi·e₀ − L·e₁`, the conditions of (b) are `ψ(e₁, e₁) = 0` and
  `ψ(v, v) = 0`, that is `2πi·ψ(e₀, e₀) = L·(ψ(e₀, e₁) + ψ(e₁, e₀))`. If `q` is not a root of
  unity, `L/2πi` is not a rational number and they force `ψ(e₀, e₀) = 0 = ψ(e₀, e₁) + ψ(e₁, e₀)`:
  then `Hom(M, M^∨) ≅ ℤ`, all its forms are alternating, the polarizations are those with
  `ψ(e₀, e₁) ≠ 0`, positivity being empty on `Gr₋₁ = 0`, and `ψ(e₀, e₁) = ±1` give the two
  principal ones; `λ = 0` is excluded by the determinant. For `q = 1` (`L = 0`) the values
  `ψ(e₀, e₁)` and `ψ(e₁, e₀)` are free, matching `Hom(M, M^∨) ≅ ℤ²` for the split
  `M = [ℤ → 0] ⊕ [0 → 𝔾_m]`.
- The Cartier dual of the Kummer 1-motive of `q` is the Kummer 1-motive of `q`: in the dual basis
  `e₀^*, e₁^*`, `W₋₂ = ℤe₀^*` and `F⁰ = ℂ(L·e₀^* + 2πi·e₁^*)`; the identity character is the lattice
  element `−e₁^*`, which is `(L/2πi)·e₀^*` modulo `F⁰`, and the character `z·e₀^* ↦ exp(2πiz)` of
  the torus sends it to `exp(L) = q`. With the opposite sign on the lattice and the same character,
  the dual would be the Kummer 1-motive of `q⁻¹`.

### A7.7 Realizations of 1-motives over a complex base

Prove ComplexOneMotive.hodgeFiltration_holomorphic: let `S` be a scheme locally of finite type over
`ℂ` and `M = [u : Y → G]` a 1-motive over `S` (A7.3). (a) The realizations `H_ℤ(M_s)` of A7.4 at the
points `s ∈ S(ℂ)` form a local system `H_ℤ(M)` of free `ℤ`-modules on the analytification `S^an`
(ComplexComparisonPartII C-1.1), with sub-local systems `W₋₂ = H₁(T/S, ℤ) ⊆ W₋₁ = H₁(G/S, ℤ)`, the
kernels of the relative exponentials onto `T^an` and `G^an` from the analytifications of the vector
group schemes of `Lie T/S` and `Lie G/S`; the fibrewise maps `α_ℂ` of A7.4 form a surjection of
locally free `O_{S^an}`-modules `H_ℤ(M) ⊗ O_{S^an} → (Lie G/S)^an` (ComplexComparisonPartII C0.4),
whose kernel `F⁰` is locally a direct summand; when `S` is smooth over `ℂ` these are holomorphic
vector bundles on the complex manifold `S^an` and `F⁰` is a holomorphic subbundle
(ComplexComparisonPartII C0.3); and on `Gr₋₁` this is the variation of A5.6 of the abelian scheme
`A`. (b) A morphism `(f, g) : M → M′` of 1-motives over `S` induces a morphism
`H_ℤ(M) → H_ℤ(M′)` of local systems, at each `s ∈ S(ℂ)` the map of A7.4 for `(f_s, g_s)`, carrying
`W` into `W` and `F⁰` into `F⁰`. The relative exponential is fibrewise the exponential of A7.4,
holomorphic on the total space and a local isomorphism there. Its kernel is étale over `S^an` and an
extension of the lattice local system of A5.6 by `Hom(X(T), 2πiℤ)`: over a contractible Stein open
subset of `S^an`, a holomorphic lift to `Lie G` of a section of that lattice is moved into the kernel
by a holomorphic logarithm on `T`. The forms of polarizations in families are A7.8(c). [Deligne]
defines 1-motives over a scheme in (10.1.10), p. 59, with their `ℓ`-adic and de Rham realizations;
the statement for analytic families is part of this target.

*Needs:* A7.1, A7.3, A7.4; A5.6; ComplexComparisonPartII C-1.1, C0.3
and C0.4; Tau Ceti `lieExp`.

**Checks.**

- The Kummer family: `S = 𝔾_m` with coordinate `q`, `Y = ℤ`, `G = 𝔾_m × S` and `u(1) = q`. Over a
  disc in `S^an` carrying a branch `L(q)` of `log q`, `H_ℤ(M)` has the sections `e₁ = (2πi, 0)` and
  `e₀ = (L(q), 1)`, and `F⁰_q` is spanned by `2πi·e₀ − L(q)·e₁`, holomorphic in `q`. Going once
  counterclockwise around `0` continues `L` to `L + 2πi`, so the monodromy of `H_ℤ(M)` is
  `e₀ ↦ e₀ + e₁`, `e₁ ↦ e₁`: the local system is not constant although `G` is.
- For `Y = 0` and `G = A` an abelian scheme the statement is the variation of A5.6, with `F⁰` the
  kernel of the map from `H₁ ⊗ O_{S^an}` onto `(Lie A/S)^an`.

### A7.8 Symmetric data and polarized 1-motives

Prove OneMotive.ofSymmetricData: let `S` be a scheme, `A` an abelian scheme over
`S` with dual `A^∨` and Poincaré bundle `P` (A2.2), `X` and `Y` isotrivial étale sheaves on `S`
(constant after a finite étale surjective base change) locally isomorphic to constant free
`ℤ`-modules of finite rank, `c : X → A^∨` and `c^∨ : Y → A` homomorphisms, and `τ` a
trivialization of the pullback along `c^∨ × c` of the inverse Poincaré biextension (A2.3),
bimultiplicative: symmetric data over `S`. Let `G = Spec_A ⊕_χ c(χ)` be the extension of `A` by
the torus `T` with character sheaf `X` defined by `c` (A7.2), the functions of weight `χ` under `T` being
the sections of the line bundle `c(χ)`. A point of `G` over `a ∈ A` is a compatible family of
nonzero linear forms on the fibres `c(χ)_a`, and for `a = c^∨(y)` such a form is a point of the
fibre of `P^{−1}` at `(c^∨(y), c(χ))`. Hence the homomorphisms `u : Y → G` lifting `c^∨` are the
`τ`, `u(y)` being the point whose form on `c(χ)` is `τ(y, χ)`, and
`(A, X, Y, c, c^∨, τ) ↦ [u : Y → G]` is an equivalence onto the 1-motives over `S` of A7.3 whose
lattice and torus are isotrivial, with morphisms on both sides as in [Deligne] (10.2.12.3)–(10.2.12.4).
For `S = Spec ℂ`, with the identifications of A7.6:

(a) the Cartier dual of `[u : Y → G]` is the 1-motive of `(A^∨, Y, X, c^∨, c, τ^t)`: `Y` is now
the character group and `X` the lattice, `c^∨ : Y → A = (A^∨)^∨` through the biduality under which
the Poincaré bundle of `A^∨` is the transpose of `P`, and `τ^t(χ, y) = τ(y, χ)`;
(b) let `λ_A` be a polarization of `A` (A2.5) and `φ : Y → X` an injective homomorphism with finite
cokernel such that `λ_A ∘ c^∨ = c ∘ φ` and `τ(y, φ(y′)) = τ(y′, φ(y))` for all `y, y′ ∈ Y`, the two
sides compared through the symmetry of `(1 × λ_A)^*P` that the symmetry of `λ_A` gives. Then
`[u : Y → G]` has a unique polarization `λ` (A7.6) with abelian part `λ_A` and lattice part `φ`, that
is with `ψ_λ(h, ỹ) = h(φ(y))/2πi` for `h ∈ H₁(T, ℤ)` and any lift `ỹ` of `y ∈ Y`; every
polarization of `[u : Y → G]` arises so from a unique such `(λ_A, φ)`; and `λ` is principal exactly
when `λ_A` is principal and `φ` is an isomorphism;
(c) for `S` locally of finite type over `ℂ` and `(λ_A, φ)` as in (b) over `S`, the forms `ψ_{λ_s}`
of (b) at the points `s ∈ S(ℂ)` are the fibres of one bilinear form on the local system `H_ℤ(M)` of
A7.7.

[Deligne] gives the symmetric description over an algebraically closed field in (10.2.12)–(10.2.13),
pp. 68–69, on the algebraic dual of (10.2.11), p. 67, and leaves the proof of the equivalence
(10.2.14), p. 69, to the reader; the statement over `S`, that proof, the comparison with the dual of
A7.6 and the polarization statements are part of this target.
The signs of (a) and (b) are relative to the identifications of A7.6, the convention of A7.2 and the
factors of automorphy of A5.3; the second and third Checks compute them. In (c) the form is
determined by `λ_A` and `φ`, which are locally constant.

*Needs:* A7.1, A7.2, A7.3, A7.4, A7.5, A7.6 and A7.7; A2.2, A2.3, A2.5, A5.3 and A5.5.

**Checks.**

- `A = 0`, `X = Y = ℤ`, `τ(1, 1) = q`: `u(1) = q`, the Kummer 1-motive of A7.4. By (a) its dual has
  the data `(0, Y, X, 0, 0, τ^t)`, the Kummer 1-motive of `q` again, as the third Check of A7.6
  computes from the Hodge side; for `φ = 1` the polarization of (b) has `ψ(e₁, e₀) = 1`, one of the
  two principal polarizations of the second Check of A7.6.
- `A = C = ℂ/(ℤ + ωℤ)`, `Im ω > 0`, `X = 0`, `Y = ℤ`, `c^∨(1) = P` lifted to `p ∈ ℂ`: `H_ℤ(M)` has
  the basis `ℓ₁ = (1, 0)`, `ℓ_ω = (ω, 0)`, `e₀ = (p, 1)`, and `H(M)^∨(1)` has `W₋₂ = ℤe₀^*` and
  `F⁰ = ℂ(p·e₀^* + ℓ₁^* + ω·ℓ_ω^*)`. In the coordinates `(z, w) = (a − pb, c − ωb)` of
  `a·e₀^* + b·ℓ₁^* + c·ℓ_ω^*`, `M^∨ = [0 → G′]` with `G′(ℂ) = ℂ²/⟨(1, 0), (p, ω), (0, 1)⟩`: the torus
  is `z` modulo `ℤ` with character `exp(2πiz)`, the abelian part is `w` modulo `ℤ + ωℤ`, and
  `w ↦ w + ω` acts on the torus by `exp(2πip)`. Write `A^∨` as the antilinear forms `μ(z) = m·z̄`
  modulo those with `Im μ(ℤ + ωℤ) ⊆ ℤ`, `μ` giving the bundle with factor `exp(2πi Im μ)`, and `P`
  as the bundle of A5.3 with hermitian form `H((z, m), (z′, m′)) = z·m̄′ + m·z̄′` and semicharacter
  `(λ, μ) ↦ exp(πi Im μ(λ))`. Then `c₁(P)([μ, λ]) = −Im μ(λ)`, the identification of A7.6 is
  `w = (Im ω)·m`, and the line bundle of the pushout of `G′` along `−1` has factor
  `μ ↦ exp(−2πip·Im μ(1))`, which differs from `μ ↦ exp(−2πi Im μ(p))`, a factor of the
  restriction of `P` to `{P} × A^∨`, by the coboundary of the `ℂ`-linear `m ↦ −2πi·(Im p)·m`. So `M^∨` has `c(1) = P`, as
  (a) says; for `−P` the factors differ by a function that is not `ℂ`-linear.
- `A = C` as above with `λ_C = φ_L`, `L` of hermitian form `H(z, z′) = z·z̄′/Im ω` and `E = Im H`,
  `X = Y = ℤ`, `φ = 1` and `c(1) = λ_C(P)`, so that by A7.2 and A5.3
  `G(ℂ) = (ℂ × ℂ^×)/(ℤ + ωℤ)` with `λ·(z, t) = (z + λ, exp(−2πi E(p, λ))·t)` and `u(1)` the class
  of `(p, e^σ)`. `H_ℤ(M)` has the basis `e_T = (0, 2πi)`, `ℓ_λ = (λ, −2πi E(p, λ))` for `λ = 1, ω`,
  and `e₀ = ((p, σ), 1)`. An alternating `ψ` with `ψ(ℓ_λ, ℓ_μ) = −E(λ, μ)`, `ψ(e_T, W₋₁) = 0`,
  `ψ(e_T, e₀) = ε` and `ψ(e₀, ℓ_λ) = a_λ` vanishes on `F⁰ × F⁰` exactly when `a_ω = (1 − ε)·p₁` and
  `a₁ = −(1 − ε)·p_ω`, where `p = p₁ + p_ω·ω` with `p₁, p_ω` real: for `ε = 1`, lattice part `φ`,
  the solution is `a = 0` for every `P`, as (b) says; for `ε = −1` it needs `2P = 0`.

### A7.9 The analytic quotient of a polarized complex 1-motive

Let `M = [u : Y → G]` be a complex 1-motive with a polarization `λ` (A7.6), and `(A, X, Y, c, c^∨, τ)`
with `(λ_A, φ)` its data by A7.8. Call `(M, λ)` positive when `(H_ℤ(M), F⁰)` with `ψ_λ`, the weight
filtration forgotten, is a polarized Hodge structure of weight `−1` (`TauCeti.Hodge.IsPolarization`
with `H^{0,−1} = F⁰`): `H_ℂ(M)` is the direct sum of `F⁰` and its complex conjugate, and the
hermitian form `h(x, x′) = i·ψ_λ(x, x̄′)` is positive definite on `F⁰`. Let `‖·‖` be the norm on
the inverse Poincaré bundle dual to the hermitian metric of `P` whose curvature is invariant under
translations (A5.3), normalized to `1` at `(0, 0)` by the rigidification. Such a metric is unique
up to a positive constant: two of them have the same curvature, an invariant form being determined
by its cohomology class, so they differ by `e^f` with `∂∂̄f = 0`, and such a function `f` on a
compact complex torus is constant. For the same reason the canonical isomorphisms of the
biextension and the symmetry of `(1 × λ_A)^*P` of A7.8(b), which respect the rigidifications, are
isometries, so `B(y, y′) = −log‖τ(y, φ(y′))‖` is a symmetric bilinear form on `Y`.

Prove ComplexOneMotive.abelianQuotient: (i) `h` is positive on `F⁰ ∩ W₋₁`, where it is the
form of the polarization `λ_A` of `A`, and the form it induces on the quotient
`F⁰/(F⁰ ∩ W₋₁) = Y ⊗ ℂ`, through the `h`-orthogonal complement of `F⁰ ∩ W₋₁`, is the hermitian
extension of `B/π`; so `(M, λ)` is positive exactly when `B` is positive definite. (ii) If
`(M, λ)` is positive, then `rank Y = dim T`, the real extension of `α : H_ℤ(M) → Lie G` is an
isomorphism, `u` is injective, `u(Y)` is a discrete subgroup of `G(ℂ)`, and `exp` induces an
isomorphism of complex Lie groups `Lie G/α(H_ℤ(M)) ≅ G(ℂ)/u(Y)`: a compact complex torus, the one of
the Hodge structure `(H_ℤ(M), F⁰)` of weight `−1` (A5.1, with the homological structure of A5.2),
polarized by `ψ_λ`, hence (A5.3, A5.5) the analytification of an abelian variety with the
polarization whose polarizing form is `ψ_λ`, its Riemann form being `−ψ_λ`. (iii) A morphism
`f : M → M′` of 1-motives with `(M, λ)` and `(M′, λ′)` positive induces a homomorphism of these
abelian varieties, functorially, which carries the polarization of `λ′` back to that of `λ` when
`ψ_λ(x, x′) = ψ_{λ′}(H(f)(x), H(f)(x′))`; so a ring acting on `M` acts on the quotient. (iv) For a
scheme `S` locally of finite type over `ℂ` and data with `(λ_A, φ)` as in A7.8(c) over `S`, the set
`S^+` of points `s ∈ S(ℂ)` where `(M_s, λ_s)` is positive is open in `S^an`, and over `S^+` the quotients
`G_s(ℂ)/u_s(Y)` form a holomorphic family of polarized abelian varieties, the family of A5.6 of the
polarized variation `(H_ℤ(M), F⁰, ψ)` of A7.7 and A7.8(c).

The route. (i): choose `v_y ∈ F⁰` lifting `y ∈ Y` and orthogonal to `F⁰ ∩ W₋₁` for `h`; in
a basis adapted to `W`, as in the Checks, the conditions of A7.6(b) and A7.8(b) give
`h(v_y, v_{y′}) = B(y, y′)/π`, the norm `‖τ‖` appearing through the unitary factor of automorphy
of the torsor `G` over `A` (A7.2, A5.3). (ii): positivity gives `F⁰ ∩ H_ℝ(M) = 0` and
`dim F⁰ = rank H_ℤ(M)/2`, that is `rank Y = dim T`, so `α ⊗ ℝ` is an isomorphism and `α(H_ℤ(M))`
is a lattice; `α(H_ℤ(M))` contains `H₁(G, ℤ)` with quotient `u(Y)`, and `α` is injective on
`H_ℤ(M)`, so `u` is. (iv): positivity is an open condition on the continuous form `h`, and the
variation is polarized, of weight `−1` with the types `(−1, 0)`, `(0, −1)`, so A5.6 applies.
The statement is not in [Deligne].

*Needs:* A7.2, A7.3, A7.4, A7.6, A7.7 and A7.8; A2.2, A2.3, A5.1, A5.2, A5.3, A5.5 and A5.6;
ComplexComparisonPartII C-1.1; Tau Ceti `TauCeti.Hodge.IsPolarization`.

**Checks.**

- The Tate curve. For the Kummer 1-motive of A7.4 with the polarization of A7.8(b) for `φ = 1`,
  `ψ(e₁, e₀) = 1`, and `v = 2πi·e₀ − L·e₁`, `i·ψ(v, v̄) = −4π log|q|` and `B(1, 1) = −log|q|`:
  positive exactly when `|q| < 1`. Then `G(ℂ)/u(ℤ) = ℂ^×/q^ℤ = ℂ/(2πiℤ + Lℤ)`, which is
  `ℂ/(ℤ + ϖℤ)` with `ϖ = L/2πi` and `Im ϖ = −log|q|/2π > 0`, and the Riemann form `E = −ψ` has
  `E(e₀, e₁) = 1`, that is `E(ϖ, 1) = 1`: the form `Im H` of `H(z, w) = z·w̄/Im ϖ` (A5.2), the
  principal polarization of `ℂ/(ℤ + ϖℤ)`. With `φ = −1` the same quotient is positive exactly when
  `|q| > 1`.
- `A ≠ 0`: the third Check of A7.8 (`A = C = ℂ/(ℤ + ωℤ)`, `X = Y = ℤ`, `φ = 1`, `ε = 1`, `a = 0`,
  `u(1)` the class of `(p, e^σ)`). In the basis `v₁ = ℓ_ω − ω·ℓ₁ − p·e_T`,
  `v₀ = e₀ − p₁ℓ₁ − p_ωℓ_ω − (σ/2πi)·e_T` of `F⁰`, `h(v₁, v₁) = 2 Im ω`, `h(v₀, v₀) = −Re σ/π` and
  `h(v₀, v₁) = 0`: positive exactly when `‖τ(1, 1)‖ = |e^σ| < 1`, and the quotient is then a
  principally polarized abelian surface.
- The rank-two torus: `A = 0`, `X = Y = ℤ²`, `φ = 1`, `τ(e_j, e_k^*) = q_{jk}` symmetric. In the
  lifts `v_j = e₀_j − Σ_k (log q_{jk}/2πi)·e_{T,k}` of `F⁰`, `h(v_j, v_k) = −log|q_{jk}|/π`. For
  `|q₁₁| = |q₂₂| = e^{−2}`, `|q₁₂| = e^{−1}`, `B = [[2, 1], [1, 2]]` is positive definite and the
  quotient is an abelian surface. For `|q₁₂| = e^{−3}`, `B = [[2, 3], [3, 2]]` has signature
  `(1, 1)`: `u(ℤ²)` is still discrete with compact quotient, `log|·|` sending it onto a lattice of
  `ℝ²`, but `ψ_λ` is not a polarization of that torus.
- A non-example: `[ℤ → 𝔾_m, 1 ↦ q]` with `|q| = 1`, where `B = 0`. For `q = e^{2πiθ}` with `θ`
  irrational, `q^ℤ` is dense in the unit circle and not discrete; for `q = −1`, `u(ℤ) = {±1}` and
  `ℂ^×/{±1} ≅ ℂ^×`, by `z ↦ z²`, is not compact.

### A7.10 The boundary map on `A[n]` and splittings of extensions by `𝔾_m`

Prove torsionExtensionBoundary. Let `A` be an abelian scheme over a scheme `S` and `n ≠ 0` an integer;
for `y ∈ A^∨(S)` write `E_y` for the extension of `A` by `𝔾_m` with class `y` (A7.2 with `T = 𝔾_m`,
`X = ℤ`, `c(1) = y`). (1) The push-out of `0 → A[n] → A → A → 0`, the second map `[n]`, along a
character `c : A[n] → 𝔾_m` is an extension of `A` by `𝔾_m`; its class `∂c` defines an isomorphism of
fppf sheaves `∂ : Hom(A[n], 𝔾_m) ≅ A^∨[n]`, inverse to the isomorphism `β : ker([n]^∨) ≅ A[n]^D` of A3.5
for `f = [n]`, with `[n]^∨ = [n]` on `A^∨`. (2) If the inclusion `A[n] → A` lifts to a homomorphism
`A[n] → E_y`, then `y = nz` for some `z ∈ A^∨(S)`. (3) For every character `c` of `A[n]`, `n·∂c = 0`,
`∂c = 0` only if `c = 0`, and `E_(∂c)` has a homomorphism `s : A → E_(∂c)` over `[n]` whose restriction
to `A[n]` is `c` followed by `𝔾_m → E_(∂c)`. The proof: `Hom(A, 𝔾_m) = 0` after every base change (by
A0.3 (1) a unit on `A_T` comes from `T`, and a homomorphism sends `0` to `1`), every extension of fppf
sheaves of `A` by `𝔾_m` is representable, its torsor being the frames of a line bundle, and A7.2
identifies the group of such extensions, `Ext¹(A, 𝔾_m)` in abelian sheaves on the big fppf site
(SchemeAndStackFoundations §§2.9 and 2.9a; Mathlib `CategoryTheory.Abelian.Ext`), with `A^∨(S)`. The
long exact sequence of `Hom(−, 𝔾_m)` on `0 → A[n] → A → A → 0` then reads
`0 → Hom(A[n], 𝔾_m) → A^∨(S) → A^∨(S) → Ext¹(A[n], 𝔾_m)`, the middle map `[n]` and the last the
restriction of extensions to `A[n]`, which gives (1) over every `S`-scheme and (2). The push-out is
`(𝔾_m × A)/{(c(h), −h) : h ∈ A[n]}`; its functions of weight one are the functions `F` on `A` with
`F(v + h) = c(h)·F(v)`, which by the convention of A7.2 are the sections of the line of `∂c`, and this is
`β^(−1)(c)` in the convention of A3.5. For (3), `s(a)` is the class of `(1, a)`, and `s(h)` for
`h ∈ A[n]` is the class of `(c(h), 0)`. *Needs:* A0.3, A3.2 (`[n]` is an isogeny), A3.5, A6.43
(additivity of the dual map, so `[n]^∨ = [n]`), A7.2; SchemeAndStackFoundations §§2.9 and 2.9a; Mathlib
`CategoryTheory.Abelian.Ext`.

**Checks.**

- For `n = ±1`, `A[n] = 0`, both sides of (1) are `0`, and (2) holds with `z = ±y`.
- For an elliptic curve `E` over an algebraically closed field of characteristic `≠ 2` and `n = 2`, the
  four characters of `E[2]` go to the four points of `E^∨[2]`.
- The sign: the push-out along `c^(−1)` has class `−∂c`, and for `c` of order `3`, `E_(∂c)` and
  `E_(−∂c)` are different extensions (the second Check of A7.2 for `X = ℤ`); `s` of (3) exists for
  `E_(∂c)` with restriction `c`, and for `E_(−∂c)` only with restriction `c^(−1)`.

### Examples

- `𝔾_m × E`, for an elliptic curve `E`, is the extension of `E` by `𝔾_m` with `c = 0`, semi-abelian
  of toric rank one (A7.1, A7.2).
- The Kummer 1-motive `[ℤ → 𝔾_m, 1 ↦ q]`: its realization has rank two with period `log q` (A7.4),
  it is its own Cartier dual and has two principal polarizations (A7.6), and over `𝔾_m` its
  realizations form the local system with monodromy `e₀ ↦ e₀ + e₁` (A7.7).
- An elliptic curve `E` with a point `P`: `[ℤ → E, 1 ↦ P]` has realization of rank three, and its
  Cartier dual is the extension of `E^∨` by `𝔾_m` that `P` defines (A7.8).
- The Tate curve `ℂ^×/q^ℤ`, `0 < |q| < 1`, is the analytic quotient of the Kummer 1-motive of `q`
  with the principal polarization of `φ = 1` (A7.9).

### Dependencies

A0.1, A2.2, A2.3, A2.5, A5.1, A5.2, A5.3, A5.5 and A5.6; GroupSchemesOverABase §§2.1 and 2.3;
AlgebraicVectorBundles §4.2; SchemeAndStackFoundations §§1.1, 1.15 and 1.16;
ComplexComparisonPartII C-1.1, C0.3, C0.4 and C1.9; Tau Ceti mixed Hodge structures,
polarizations and Lie exponentials.

## Worked examples

- **An elliptic curve over a finite field.** For `E/𝔽_q` with trace `a`: A6.1 gives `deg π = q` and
  `deg(1 − π) = #E(𝔽_q) = q + 1 − a`; A6.10–A6.11 give `P_π = X² − aX + q` on every `V_ℓ E`, `ℓ ∤ q`; A3.9 gives
  `π^† = V` (Verschiebung) and A6.21 `π^†π = q`; A6.14 gives `Tr(ππ^†) = 2q > 0`. If `E` is ordinary, A4.5 gives
  `E[p^∞]_{𝔽̄_q} ≅ μ_{p^∞} × ℚ_p/ℤ_p` and A4.10 its deformations `q ∈ 1 + m_R`; if supersingular, `End⁰ E_{𝔽̄_q}` is
  the quaternion algebra ramified at `p` and `∞` (A6.4) and `End E_{𝔽̄_q}` has rank `4` (A6.7).
- **A product of two elliptic curves over `ℂ`.** For `A = E × E` with `End E = ℤ`: `A^∨ ≅ A` by the product
  polarization (A2.2, A2.5), `End⁰ A = M₂(ℚ)` (A6.8) with Rosati involution the transpose (A3.9), `ρ(A) = 3`
  (A6.16), the ample cone is the positive definite symmetric real `2 × 2` matrices (A6.15), and the lattice is
  `Λ_E ⊕ Λ_E` with the orthogonal sum of the two Riemann forms (A5.1–A5.2). The diagonal and antidiagonal
  are complementary abelian subvarieties meeting in `E[2]^{diag}` (A6.5).
- **A Jacobian of genus two.** For a smooth genus-two curve `C` in characteristic `≠ 2` with Jacobian `J`:
  `J[2]` is the even-subset model of the six Weierstrass points with pairing `(−1)^{|{i,j} ∩ {k,l}|}` (A3.12);
  the principal polarization has graph bundle of degree `2²·2! = 8` on the surface, so `h⁰(M³) = 36`
  (A2.6: `d(6r)^g` with `d = 1`, `r = 1`, `g = 2`); and over a `p`-adic ring with `p > 2` a principally
  polarized lift of `J` with prescribed `p`-torsion comes from a lift of `C` (A4.12, A4.14).


## Downstream consumers

- The A0.1 points API supplies **NeronModelsAndSemistableAbelianVarieties** §§1.5, 1.8, 1.10
  with point groups and pullback comparisons of the underlying group schemes, and **ModularCurvesPartII** with
  homomorphisms on relative elliptic-curve points. **RelativeJacobiansAndIntegralCurveModels**
  uses the same interface for relative Jacobians and reduction on points.
- **PELModuli**, **ShimuraVarieties**, **ShimuraCompactifications**, **HilbertModularVarietiesAndShimuraCurves**,
  **AutomorphicBundles** and **AlgebraicModularFormsAndSerreWeights** use polarizations and their graph
  bundles (A2.5–A2.6), full level structures and level rigidity (A3.8, A6.18), the Siegel family (A5.8),
  coefficient Hom, localized isogeny categories, weak polarizations and torsor twists (A6.22–A6.29) and the
  Hodge line bundle (A6.38).
- **ModularCurvesPartII** §18.1 takes its line bundles of Jacobi forms on an elliptic curve as the
  line bundles of Siegel–Jacobi forms (A6.39a) of the elliptic curve with its principal
  polarization `λ_E^can`.
- **FiniteFlatGroupsAndIntegralPadicHodgeTheory** imports the Barsotti–Tate
  interface (A4.5), the shared TruncatedBT carrier with its basic operations (A4.5a),
  the degree-one divided-power realization (A4.6), and the contravariant
  Dieudonné crystal, variance, twists and Grothendieck–Messing equivalence (A4.CR.7.2); **IgusaVarietiesAndTorsionConcentration**
  and **HodgeTateAndCanonicalSubgroups** use the ordinary Serre–Tate coordinates and the canonical
  Frobenius (A4.10–A4.11).
- **ArithmeticGaloisRepresentations** uses the Tate local system (A4.1), the realization conventions (A5.7)
  and the Tate module of a Weil restriction (A6.33); **PotentialModularityAndCompatibleSystems** and
  **EllipticCurveModularityPartIIGL2TypeAbelianVarieties** use the finite-level lifting theorems (A4.12–A4.14)
  and the trace and degree through subfields (A6.12).
- The abelian torsion, Tate-module and algebraic-trace inputs owned here are consumed downstream by
  **InverseGaloisAndArithmeticFundamentalGroups** §IG.0.T1 / `VanishingCycles.curveEndomorphismTrace`.
  Supplied by AbelianSchemesAndArithmeticModuli §A3.2 / multiplicationAndDensity.
  Supplied by AbelianSchemesAndArithmeticModuli §A4.1 / AbelianTate.
  Supplied by AbelianSchemesAndArithmeticModuli §§A6.10–A6.11 / End.trace, `charpolyTate`.
  These inputs apply to Jacobians with invertible `ℓ` at every finite coefficient level;
  the curve `H¹`–Jacobian comparison and graph–diagonal formula belong to
  `VanishingCycles.curveEndomorphismTrace`. A6.10–A6.11 use degree polynomials, finite-rank
  Hom and linear algebra on `V_ℓ A`, independently of cohomological trace formulas.
  A4.4's geometric foundations: Supplied by EtaleCohomologyFoundations §F.3 /
  `VanishingCycles.etaleCohomologicalDimension`, `VanishingCycles.etaleFiniteness`; §F.2 /
  `VanishingCycles.etaleKunneth`; §F.4 / `VanishingCycles.classicalAdicRealization`,
  `VanishingCycles.adicFiniteness`.
  They apply to proper abelian varieties over algebraically closed `k` with invertible `ℓ`
  and the normalized constant tower; the finite curve trace theorem does not require A4.4.
- **DeligneWeightsAndPurity**, **SmallRamificationAndAbelianVarietyBaseCases** and
  **FaltingsFinitenessAndIsogenyTheorems** use degrees and characteristic polynomials (A6.1, A6.10–A6.11),
  Rosati positivity (A6.14), Frobenius (A6.21) and the finiteness of polarized automorphisms (A6.18).
- **ArithmeticStatistics** uses quadratic twists and Weil restriction (A6.30–A6.34);
  **AnabelianGeometryAndNonabelianChabauty** and the Chabauty–Coleman consumers use curve-generated
  subvarieties and the Matsusaka–Morikawa endomorphism (A6.35–A6.36); **MordellLawrenceVenkatesh**,
  **GrossZagierAndArithmeticHeights** and the height consumers use projective presentations and nef
  normalized line bundles (A2.8–A2.9); **ComplexMultiplicationAndExplicitReciprocity** uses the CM isotypic
  decomposition (A6.37); **NeronModelsAndSemistableAbelianVarieties** §1.8 uses the relative Weil
  extension theorem (A1.8), over a connected Dedekind base, to identify an abelian scheme with its
  marked Néron model. Its further relative Hom applications use A6.25.
- **FaltingsFinitenessAndIsogenyTheoremsPartII** uses the saturation of Hom under specialization
  (A6.40), with A6.25, for its endomorphism-preserving specialization over finitely generated fields.
- **ShimuraCompactifications** takes its semi-abelian schemes (6.1) from A7.1, its torus
  extensions (6.3) from A7.2 and the 1-motives of its degeneration data (6.4) from A7.3; its 9.1
  identifies the generic 1-motive of degeneration data through the symmetric data of A7.8, and its
  9.2 identifies the analytic quotients of A7.9 near the boundary
  with the fibres of Mumford's construction. **ArakelovGeometryAndAbelianHeights** §2.0 takes its
  semi-abelian families from A7.1. **PELModuliPartII** §10.2(i) uses the Hodge realization,
  Deligne's equivalence, Cartier duality and polarizations, realizations over a complex base,
  symmetric data and analytic quotients of 1-motives (A7.3–A7.9) for the complex boundary charts of
  unitary Shimura varieties.

## Scope and ownership

**Owned here.** The relative carrier `AbelianScheme S` and its comparison with Tau Ceti's field
carrier and with the elliptic curves of ModularCurves; formal abelian schemes over adic thickening
systems. Products, base change and relative dimension; isotrivial abelian schemes; rigidity over
nonreduced bases and automatic commutativity; invariant differentials; Serre tensor for arbitrary
ring actions and finite projective right modules, with functoriality, independence of projective
splittings, arbitrary base change and realization comparisons; the relative seesaw, cube and
multiplication-pullback formulas for rigidified line bundles; the relative elliptic equivalence;
torsion restrictions of rigidified line bundles; extension from the generic fibre of every smooth
test scheme over connected Dedekind and regular bases, with Weil's criterion for rational maps over
normal bases. Raynaud's theorem that abelian algebraic spaces are schemes; the dual abelian scheme
with its Poincaré bundle; the Mumford map and its biextension identities; polarizations, their local
ample representatives and the canonical graph bundle with its cubic embedding; ample cohomology,
Riemann–Roch and the degree of `φ_L`; projective presentations over normal bases; nefness of
normalized lines over curves; the Néron–Severi group of an abelian variety. Isogenies over a base;
multiplication maps and prime-to-characteristic torsion density; quotients by finite locally free
subgroups; dual isogenies with Cartier-dual kernels and Weil pairings; theta groups and polarized
descent; polarized Weil pairings; full level structures; the Rosati involution, over a field and,
with the polarized adjoints of `D`-polarizations, over any base (A6.43); the effective divisor
criterion; principal quotients; the genus-two 2-torsion model. The integral prime-to-characteristic
Tate module; the universal vector extension; relative `H¹_dR` with its Hodge sequence and
Gauss–Manin connection; the exterior structure of all cohomology; full and truncated Barsotti–Tate
groups of arbitrary locally constant height over arbitrary bases, with truncation, restriction and
Cartier duality, and the compatible system of `p`-divisible groups of a formal abelian scheme;
their contravariant crystalline Dieudonné crystals for full groups, Frobenius and Verschiebung,
Cartier duality with Tate twist −1, and Grothendieck–Messing deformation theory over locally
PD-nilpotent thickenings; the degree-one divided-power realization; Grothendieck–Messing and
Serre–Tate for abelian schemes with structures; ordinary Serre–Tate coordinates and the weighted
polarization equations; polarized effectivity; the odd-prime and dyadic finite-level lifting
theorems and the genus-two Jacobian comparison. Over `ℂ`: lattice uniformization, the Hermitian,
principal and homological structure of Riemann forms, polarization types, Appell–Humbert and
algebraicity, the polarized Hodge equivalence, analytic families and the Siegel universal family.
Over a field: degree, characteristic polynomial and trace of endomorphisms with their ℓ-adic
comparison, finiteness and saturation of Hom, complete reducibility and isogeny factors,
semisimplicity, complex multiplication as a property of an abelian variety, Rosati positivity,
rational Néron–Severi and the ample cone, polarized automorphisms, polarization orbits, full-level
descent of homomorphisms, Frobenius semisimplicity, coefficient Hom spaces and isogeny torsors, real
isometries, localized isogeny categories, weak polarizations, torsor twists and their realizations,
Weil restriction of abelian schemes and its Tate module, quadratic twists, curve-generated
subvarieties, the Matsusaka–Morikawa endomorphism, the CM isotypic decomposition and the Hodge line
bundle. Over a base: additive Hom groups, endomorphism rings and ring actions, with the kernels of
ideals and the induced actions on invariant differentials and Lie algebras (A1.9); integral powers
of the Hodge line with their section maps (A6.39); the line bundles of Siegel–Jacobi forms of a
principally polarized abelian scheme, with their weight and index laws (A6.39a). Semi-abelian
schemes, with the extension of an abelian scheme by a torus where the toric rank is locally
constant, and the classification of
extensions of abelian schemes by tori; 1-motives over a scheme and their symmetric description by
abelian schemes, lattices, maps to the dual pair and trivializations of the Poincaré biextension;
over `ℂ`, their Hodge realization, Deligne's equivalence with the torsion-free mixed Hodge
structures of weights `−2`, `−1`, `0` whose weight `−1` part is polarizable, Cartier duality and
polarizations, the Hodge filtration of 1-motives over complex schemes, and the abelian variety
`G(ℂ)/u(Y)` of a positive polarized complex 1-motive (A7).

The abelian-specific prime-to-characteristic torsion (A3.2), integral Tate module (A4.1),
algebraic characteristic polynomial and trace, and their Tate-module and finite-level comparisons
(A6.10–A6.11) are constructed here on the shared carriers. Their proof order is multiplication and
finite-flat torsion, then the Tate module, then degree polynomials, finite-rank Hom and linear
algebra. These targets use no cohomological trace formula. The abelian cohomology computation
(A4.4) is a separate specialization of the generic cohomological supplier contracts below.

**Built in Tau Ceti and cited.**

- *The Tau Ceti library.* `TauCeti.AlgebraicGeometry.AbelianVariety K` (a proper geometrically
  integral group scheme over `Spec K`, with smoothness, geometric connectedness, integrality and
  commutativity derived), its category with commutative Hom groups, `End A` as a ring,
  `mulBy A n`, products `prod`, `fst`, `snd`, `lift`, base change along field extensions,
  `IsIsogeny` (finite and surjective), `TangentSpace` with
  `finrank_tangentSpace_eq_finrank_cotangentSpace`; isogenies of group schemes over an affine base,
  `TauCeti.GroupScheme.IsIsogeny` (finite, flat and surjective); closed subgroup
  schemes `ClosedSubgroupScheme`; the Hodge structures `TauCeti.Hodge.HodgeStructureOn`,
  `HodgeStructure`, `HodgeStructureOn.dual`, `IsPolarization`, `Polarization`, the weight-one
  criterion `isPolarization_of_weilOperator_invariant_on_realPoints_of_pos`, and
  `TauCeti.AlmostComplexStructure`; the Lie exponential `lieExp` with
  `isLocalDiffeomorphAt_lieExp_zero`; the Cartier duality base-change equivalence
  `TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.cartierDualBaseChangeIso`. The library also
  supplies: mixed Hodge structures `TauCeti.Hodge.MixedHodgeStructure` with their morphisms
  `TauCeti.Hodge.MixedHodgeStructure.Hom` and the Tate structure `TauCeti.Hodge.tateMixed`, the
  predicate `TauCeti.Hodge.IsPolarizable`, Tate twists `TauCeti.Hodge.HodgeStructureOn.tateTwist`,
  and the exponential `TauCeti.lieExpAddMonoidHom` of a commutative Lie group with its kernel
  `TauCeti.lieExpLattice` (used in A7); `finrank_tangentSpace_eq_dim`; the rigidified Picard functor
  `rigidifiedPicardFunctor` and `RigidifiedLineBundle`; the Tate module of an abelian group
  `TauCeti.TateModule p A`
  with its `ℤ_p`-module structure and `TateModule.free_of_natCard`; kernels of homomorphisms of
  group schemes over a base with their base change (`TauCeti/AlgebraicGeometry/GroupScheme/Kernel/Basic`);
  over a field, `isMonHom_of_one_hom` (a pointed morphism of abelian varieties is a homomorphism)
  and `AbelianVariety.Hom.equivPointed`; the Albanese predicate `AbelianVariety.IsAlbanese`; Riemann
  forms `TauCeti.AlmostComplexStructure.IsRiemannForm`, with the weight-one Hodge structure
  `latticeHodgeStructure` of a complex structure on a lattice, `latticeHodgeStructureEquiv`,
  `IsRiemannForm.polarization` and `isRiemannForm_iff_isPolarization`; symplectic bases of
  nondegenerate alternating forms over a field, `LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J`;
  and Frobenius' theorem for central real division algebras,
  `TauCeti.nonempty_algEquiv_real_or_quaternion` (a finite-dimensional real division algebra with
  centre `ℝ` is `ℝ` or `ℍ[ℝ]`), in `TauCeti/Algebra/CentralSimple/Real`; and the Skolem–Noether
  theorem `TauCeti.skolemNoether` (algebra maps from a central simple algebra to a
  finite-dimensional simple algebra are conjugate by a unit) with its automorphism case
  `TauCeti.exists_unit_conj_of_algEquiv`, in `TauCeti/Algebra/CentralSimple/SkolemNoether`; and,
  for central simple algebras, the degree bound `TauCeti.Algebra.finrank_le_deg` for subfields, in
  `TauCeti/Algebra/CentralSimple/Subfield`, the separable maximal subfield
  `TauCeti.Algebra.exists_subalgebra_isField_isSeparable_finrank_eq_deg` of a central division
  algebra, in `TauCeti/Algebra/CentralSimple/MaximalSubfield/Separable`, and the degree
  `TauCeti.Algebra.deg_matrix` of a matrix algebra, in `TauCeti/Algebra/CentralSimple/Degree`.
  realCentralDivisionAlgebra in A6.15 is only the reduction of the general real
  division-algebra classification to the central case and to the algebraically closed case over
  `ℂ`; the positive-involution normal form and its Rosati adapter are also A6.15 here.
- *JacobianChallenge, Layers D, E and F.* Over a field: the relative Picard functor of a pointed
  curve, its rigidification by the Poincaré bundle and the Jacobian `Pic⁰` (Layer D); the dual
  abelian variety, the theorem of the cube and the square, polarizations (with the principal
  polarization of a Jacobian) and `[n]` as an isogeny (Layer E); the Abel–Jacobi morphism and its
  Albanese universal property (Layer F). Everything here over a general base, or beyond those
  field statements, extends them; over a field the targets above are stated against their carriers.
- *ModularCurves.* Finite locally free commutative group schemes and Cartier duality (0B);
  effective descent of finite locally free schemes and groups (0E);
  relative Weierstrass models and pole sheaves (1C); the scheme-theoretic group law (1D);
  multiplication, isogenies, quotients, the Picard dual, Cartier–Nishi duality and the Weil pairing
  of elliptic curves (2A–2F); the elliptic `p`-divisible tower and the connected–étale sequence of a
  finite locally free commutative group scheme over a henselian local ring (7E, PD-1 and PD-2); the
  elliptic Serre–Tate equivalence (7F, ST-1). The abelian-scheme statements above specialize to
  these in relative dimension one, and the comparison is a target (A0, A1).
- *EllipticCurves, Layer 2.* The equation-level Weil pairing and Tate module of an elliptic curve.
- *AlgebraicVectorBundles, L0B, L0C, L2A, L2B.* Finite locally free sheaves, duals, exterior powers,
  determinants, arbitrary pullback and the vector group `V(F) = Spec Sym(F^∨)` of a finite locally
  free sheaf. Its §4.2 supplies the relative spectrum of a quasi-coherent algebra, used in A7.2.
- *StableReduction, Layer 2.* Relative Gorenstein-curve duality and dualizing bundles
  of smooth proper curves and effective étale descent of schemes with a compatible relatively ample
  invertible sheaf, including morphisms, sections and group operations (Layer 2).

**Built in other roadmaps and cited.**

- *GroupSchemesOverABase.* §2.1 tori and §2.3 the character sheaf of a group of multiplicative
  type and the anti-equivalence, which A7.1–A7.3 use for the torus part of a semi-abelian scheme;
  §2.5 isotriviality, whose definition A7.2 and A7.8 restate and none of whose theorems they use.
- *ComplexTori.* Milestone 1 owns the compact complex Lie-group structure on the standard
  additive orbit quotient, descended lattice-preserving maps, and natural covering and homology
  identifications. Milestones 2–3 own holomorphic period families over complex manifolds and
  equivariant maps and descent. Milestone 4, Integral connecting class, step 6 supplies the
  lattice-torsion equivalence for the trivial action. A5.1 transports these to algebraic abelian
  varieties; A5.6 supplies the polarized Hodge interpretation and extensions to singular or
  nonreduced analytic bases; A5.8 supplies the Siegel period and symplectic formulas.
- *AlgebraicModuliForArithmeticGeometry.* Layer 1: relative Serre generation and vanishing
  (`relativeSerre`, `serreGeneration`) and relative very ampleness (`amplePowersAndFixedTwists`).
  Layer 2, §2.1: Hom and Isom schemes of projective flat families (`homAndIsomSchemes`) through the
  Hilbert functor. Layer 3: fppf descent, relative Hom and Weil restriction along finite locally free
  maps (`ModuliDescent.weilRestriction`, `ModuliDescent.weilRestriction_baseChange`, `ModuliDescent.weilRestriction_algebraicity`,
  `ModuliDescent.relativeHom_algebraicity`).
  Layer 5, §5.2: level functors and their rigidity (`rigidLevelStructure`). Layer 7: the relative
  fppf Picard sheaf and section rigidification (§7.6.1, `relativePicardSheaf`,
  `sectionRigidifiedPicard`), its section splitting (§7.6.1a, `sectionPicardSplit`),
  universal functions (§7.2, `universal_functions`) and proper-space formal existence
  (§7.8, `properSpaceCompletionEquivalence`).
- *SchemeAndStackFoundations.* Layer 1: descent of modules (§1.1), algebraic spaces (§§1.3–1.4),
  quotient sheaves (§§1.5–1.6), fibre products (§1.8, `isAlgebraicSpace_pullback`), torsors (§1.15),
  contracted products and pushforward of torsors (§1.16, used in A7.2) and Artin's bootstrap
  (§1.14a, `artinBootstrap`). Layer 2: higher direct images on sites (§2.1) and quasi-coherent
  cohomology (§2.6, `qcoh_higherDirectImages`). Layer 3, §3.8: invariant
  differentials (`invariant_differentials`). Layer 4: thickenings and formal smoothness (§4.1), adic
  rings, adic thickening systems and `Spf` (§4.7), formal completion (§4.8), coherent Grothendieck
  existence and algebraization of compatible morphisms on given proper schemes (§4.10,
  `grothendieck_existence`, `algebraize_hom`). Layer 5: proper pushforward, flat pullback and
  degrees of zero-cycles (§5.2), the first Chern class (§5.3, `Chow.c1`), Chern classes (§5.4,
  `Chow.chernClass`), intersection products on smooth varieties (§5.6), and
  Grothendieck–Riemann–Roch including Hirzebruch–Riemann–Roch (§5.8, `grothendieck_riemann_roch`).
  The effectivity of polarized formal abelian schemes and genus-two curves is A4.8 and A4.14 here;
  quadratic projective descent uses StableReduction Layer 2's étale polarized-scheme descent
  contract.
- *EquivariantIntersectionTheory.* §1.1: the groupoid of `G`-linearized invertible sheaves on an
  `S`-scheme with an action of a flat finitely presented group scheme `G`, with tensor, dual,
  pullback and base change. §1.4: invertible sheaves on the quotient stack `[X/G]` are the
  `G`-linearized invertible sheaves on `X`, by descent along the torsor `X → [X/G]`. A3.6 (5)
  applies both to a finite locally free subgroup `H ⊆ K(L)` acting on `A` by translation.
- *CrystallineCohomology.* Layer CR.1 supplies the base-compatible big fppf crystalline site,
  its module-sheaf category and quasi-coherent and finite locally free crystals. CR.7.1 supplies coefficient
  evaluation, pullback, tensor and dual, and the twist convention `φ_{D(r)} = p^{−r}φ_D`,
  `Fil^i(D(r)) = Fil^{i+r}D`. The Barsotti–Tate Dieudonné crystal and its deformation theory
  are A4.CR.7.2 here.
- *EnhancedDerivedSheaves.* E1.9 supplies perfect proper pushforward and base change
  (`perfect_proper_pushforward`) for the relative coherent-cohomology arguments.
- *ComplexComparisonPartII.* C−1.1 the category `ComplexAnalyticSpace` and
  `complexSchemeAnalytification` for locally finite-type complex schemes, retaining nilpotents
  and arbitrary open gluing; C−1.2–C−1.3 `complexSpaceAnalytification`,
  `completedAnalyticStalkComparison` and `analyticRelationLocalChart` for locally separated
  spaces, with étale relation charts and Hausdorffness when separated; C0.3 holomorphic vector
  bundles as locally free analytic modules and C0.4 coherent analytification (A7.5, A7.7);
  C1.9 proper coherent GAGA (`properSchemeGagaPushforward`, `properSchemeGagaEquivalence`);
  C3.2d.2 algebraicity of the relative fppf Picard sheaf (`relative_picard_algebraicSpace`)
  for proper flat finitely presented families with universal functions;
  C3.2f.1–C3.2f.2 the full identity component, including nilpotents (`picardZeroSheaf`),
  and its representability criterion (`picardZeroCriterion`), with the hypotheses below;
  C3.3 derived GAGA for proper algebraic spaces
  (`derivedGagaProperSpace`); C4.2 Chow's theorem with nilpotents (`projectiveChowNonreduced`);
  C4.4 algebraicity of holomorphic maps from proper schemes (`properSourceMorphismAlgebraicity`)
  and the family and abelian-variety morphism interface (`familyMorphismInterface`); C5.1 the
  sheaf–singular comparison and the proper de Rham–Betti comparison (`sheafSingularComparison`,
  `properDeRhamBetti`); C5.2 Betti local systems and the Gauss–Manin comparison
  (`relativeBettiLocalSystem`, `GaussManin`, `relativeDeRhamBetti`); C5.4 the Chern normalization
  `c₁ = [(i/2π)Θ]` with the complex orientation (`chernFubiniStudyIntersection`).
- *EtaleCohomologyFoundations.* A4.1 uses EtaleCohomologyFoundations §§F.0.1–F.0.3
  for finite lisse sheaves, geometric fibres, monodromy and finite Tate twists, and
  EtaleCohomologyFoundations §F.4.1 for lisse fixed-rank adic systems and their twists.
  Supplied by EtaleCohomologyFoundations §F.0.2 /
  `VanishingCycles.finiteEtaleGaloisCategory` (finite étale covers and `π₁`, used in A6.25).
  Supplied by EtaleCohomologyFoundations §F.3 /
  `VanishingCycles.etaleCohomologicalDimension`, `VanishingCycles.etaleFiniteness`.
  A4.4 uses the geometric bound `q > 2g` and proper finiteness for an abelian variety of
  dimension `g` over algebraically closed `k`, with finite coefficients `ℤ/ℓ^r` and `ℓ`
  invertible in `k`. Supplied by EtaleCohomologyFoundations §F.2 /
  `VanishingCycles.etaleKunneth`.
  The ordinary derived Künneth map for finite-type schemes over separably closed `k` and
  bounded constructible finite-Tor coefficient complexes retains cup products, pullbacks,
  base change and reductions. Supplied by EtaleCohomologyFoundations §F.4 /
  `VanishingCycles.classicalAdicRealization`, `VanishingCycles.adicFiniteness`.
  The constant coefficient tower has coherent derived reductions and uniform cohomological
  and Tor bounds, giving the derived finite-level limit, finite generation and integral reductions.

**Not built here.** Moduli stacks of polarized abelian varieties `A_{g,d}`, PEL, Siegel and Hilbert
modular moduli, their level covers and compactifications (PELModuli, ShimuraVarieties,
ShimuraCompactifications): the Hodge line bundle and the twisting operation are exported to them
by descent, and no moduli stack is constructed here. Semi-abelian degenerations of abelian
schemes, their degeneration data and Mumford's construction, the character sheaf of a
semi-abelian scheme with jumping toric rank, and the identification of the analytic quotients of
A7.9 near the boundary with the fibres of Mumford's construction (ShimuraCompactifications); the
extension of homomorphisms of semi-abelian schemes across a dense open of a normal base
(ArakelovGeometryAndAbelianHeights). The characteristic-zero Siegel moduli problem
is specified in ShimuraVarieties §5.0, and its arithmetic minimal compactification in
ShimuraVarieties §§8.17–8.19;
arithmetic toroidal compactifications belong to ShimuraCompactifications. The general
classification of finite flat group schemes and `p`-divisible groups belongs to
FiniteFlatGroupsAndIntegralPadicHodgeTheory;
the crystalline site and general crystalline coefficient calculus belong to CrystallineCohomology.
The full and truncated Barsotti–Tate interfaces, contravariant Dieudonné crystal, its variance and twists, and
Grothendieck–Messing deformation theory are A4.5–A4.7 and A4.CR.7.2 here.
General Galois representations and their local properties (ArithmeticGaloisRepresentations):
only the Tate local system of an abelian scheme and the finite-index induction comparison for Weil
restriction live here. Néron models and semistable reduction (NeronModelsAndSemistableAbelianVarieties).
ComplexTori owns generic lattice quotients, manifold period families and equivariant lattice maps.
A5 specializes these to abelian varieties, with Riemann forms, Appell–Humbert, polarizations and
the Siegel family. This supplier is used only in A5 and its consumers; A0–A4 are independent of it.
Generic finite-coefficient étale cohomology of schemes and integral adic realization:
Supplied by EtaleCohomologyFoundations §F.3 /
`VanishingCycles.etaleCohomologicalDimension`, `VanishingCycles.etaleFiniteness`; §F.2 /
`VanishingCycles.etaleKunneth`; §F.4 / `VanishingCycles.classicalAdicRealization`,
`VanishingCycles.adicFiniteness`.
A4.4 specializes these geometric statements to proper abelian varieties over algebraically
closed `k`, with `ℓ` invertible and the whole normalized tower `ℤ/ℓ^r`.
Weil's trace theorem for curves, with the curve–Jacobian comparison and the graph–diagonal identity,
and the Grothendieck–Lefschetz formula use the abelian inputs consumed downstream by
InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T1–IG.0.T3 /
`VanishingCycles.curveEndomorphismTrace`, `VanishingCycles.etaleTraceFormulaFinite`,
`VanishingCycles.etaleTraceFormula`.
The curve theorem uses smooth proper geometrically connected curves and invertible `ℓ`;
the finite-field formulas apply to separated finite-type schemes with descended bounded constructible finite-Tor finite
coefficients of order prime to the characteristic or rational `ℓ`-adic coefficients with invertible `ℓ`; they use compact
support and geometric Frobenius at every positive power, with perfect finite-level traces and rational cohomology traces.
Their abelian torsion, Tate-module and algebraic-trace inputs are owned here in A3.2, A4.1
and A6.10–A6.11.
Poincaré bundles completed along the boundary, Betti maps and integral realizations over finite
fields form the scope outline for a separate Part II roadmap; that outline supplies no inputs to
this roadmap. Faltings's finiteness and isogeny theorems
(FaltingsFinitenessAndIsogenyTheorems). The Weil estimate for Frobenius (DeligneWeightsAndPurity).
The Tate conjecture for homomorphisms over finite or number fields is not claimed anywhere above:
the Hom statements here are faithfulness and saturation.

## Exact supplier contracts

### From Mathlib (pinned)

The pins are Mathlib `6b7abb3` and Tau Ceti `a91d3aa`. Library declarations below are
consumed at those revisions. A supplier named as a roadmap specifies mathematical targets;
its additional carriers are used in the README statements.

- Schemes and morphism properties: `AlgebraicGeometry.Scheme`, `Over`, `IsProper`, `Smooth`,
  `SmoothOfRelativeDimension`, `GeometricallyConnected`, `GeometricallyIntegral`, `IsFinite`,
  `Etale`, `Flat`, `LocallyOfFinitePresentation`, `Surjective`, `IsClosedImmersion`,
  `Scheme.Hom.finrank` (the rank of a finite morphism at a point, locally constant for finite flat
  morphisms of finite presentation, `Scheme.Hom.isLocallyConstant_finrank`, and equal to `1` exactly
  for isomorphisms, `Scheme.Hom.isIso_iff_finrank_eq`, under the finite, flat and locally finitely
  presented hypotheses), `Scheme.functionField`, `Over.pullback`.
- Group objects: `CategoryTheory.GrpObj`, `IsCommMonObj`, `IsMonHom`, `Functor.grpObjObj`, the group
  structure on morphisms into a group object (`CategoryTheory.Hom.group`),
  `yonedaGrpObj`, `GrpObj.ofRepresentableBy`, `yonedaGrpObjIsoOfRepresentableBy`,
  `yonedaGrpFullyFaithful`, `CategoryTheory.isCommMonObj_iff_isMulCommutative`, `Over.mapPullbackAdj`,
  `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`,
  `smooth_of_grpObj`.
- Weierstrass curves: `WeierstrassCurve.variableChange_j` (a change of variables preserves `j`),
  `WeierstrassCurve.ofJ` with `WeierstrassCurve.ofJ_j` (an elliptic curve over a field with
  prescribed `j`), and `WeierstrassCurve.exists_variableChange_of_j_eq` (over a separably closed
  field, elliptic curves with equal `j` differ by a change of variables), in the Checks of A1.6a.
- Algebra: `TensorProduct`, `Algebra.TensorProduct`, `IsSemisimpleRing`,
  `isSemisimpleRing_iff_pi_matrix_divisionRing`, `Module.Free`, `Module.Finite`,
  `instModuleFinite_of_discrete_submodule`, `Polynomial.funext`, `Matrix.charpoly`, `Matrix.det`,
  `Matrix.symplecticGroup`, `Matrix.PosDef`, `MvPolynomial.IsHomogeneous`, `Padic`, `PadicAlgCl`,
  `DividedPowers`, `IsZLattice`. Principality of an integral Riemann form uses
  `LinearMap.IsPerfPair E` from `Mathlib.LinearAlgebra.PerfectPairing.Basic`: both maps to
  the integral dual are bijective. This retains unimodularity rather than only
  nondegeneracy after extending scalars to a field.
- Analysis: complex numbers, finite-dimensional real vector spaces with `IsZLattice` lattices.
  The spectral theorem for a symmetric operator on a finite-dimensional real inner product space,
  `LinearMap.IsSymmetric.eigenvectorBasis` with `LinearMap.IsSymmetric.apply_eigenvectorBasis`
  (an orthonormal eigenbasis with real eigenvalues), and `eigenvalue_pos_of_pos`
  (eigenvalues of a positive definite operator are positive), in
  `Mathlib.Analysis.InnerProductSpace.Spectrum`; A6.15 builds its square roots from these.

### From Tau Ceti (pinned)

The relative carrier `TauCeti.AlgebraicGeometry.AbelianScheme` is in
`TauCeti.AlgebraicGeometry.AbelianScheme.Basic`: a group object of `Over S` whose structure
morphism is proper and smooth with geometrically connected fibres, with no commutativity in its
data. The headlines of `Suggested.lean` about abelian schemes over a base are stated on it.

The field carrier, additive endomorphism ring, multiplication and products are in
`TauCeti.AlgebraicGeometry.AbelianVariety.Basic`, `.End.Basic`, `.Isogeny`,
`.MorphismGroup` and `.Product`; the pointed-morphism comparison is in `.Hom.Rigidity`
and the tangent-dimension comparison in `.TangentSpace`. Relative kernels use
`TauCeti.GroupScheme.kernelBaseChangeSchemeIso` and
`TauCeti.GroupScheme.isPullback_kernel_left` from
`TauCeti.AlgebraicGeometry.GroupScheme.Kernel.Basic`, on `Grp (Over S)` over any scheme `S`. The affine-base
isogeny predicate is in `TauCeti.AlgebraicGeometry.GroupScheme.CentralIsogeny.Basic`.
Rigidified line bundles and their classes are in
`TauCeti.AlgebraicGeometry.LineBundle.Rigidified.Basic`, and their presheaf is
`TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor` from
`TauCeti.AlgebraicGeometry.PicardFunctor.Rigidified`.
The algebraic-space sheaf and the represented dual add geometry to that presheaf in A0.3
and A2.1–A2.2.

`TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.cartierDualBaseChangeIso` in
`TauCeti.AlgebraicGeometry.AffineGroupScheme.CartierDuality.BaseChange` compares Cartier
dualization and base change for a finite locally free commutative affine group scheme
along any homomorphism of commutative rings. Cartier duality over an arbitrary scheme
and its gluing are consumed from ModularCurves 0B.

`TauCeti.Geometry.Hodge.WeightOne.RiemannForm.Basic` supplies `IsRiemannForm` and its
polarization comparison with a flat integral module, an actual complexification map
`ιℂ : Λ →ₗ[ℤ] Vℂ`, and `IsBaseChange ℂ ιℂ`; freeness of the lattice ensures flatness.
`TauCeti.Geometry.Hodge.WeightOne.Lattice.Basic` supplies `latticeHodgeStructure` and
`latticeHodgeStructureEquiv`. The comparison fixes weight one and Weil operator `J`;
A5.2 adds the geometric homological convention of weight `−1`. The field symplectic
basis theorem is in `TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis` and assumes
finite dimension and a nondegenerate alternating form. Integral elementary divisors
are A5.4 here.

The declarations listed under *Built in Tau Ceti and cited* above, with these contracts:
`AbelianVariety K` is consumed with its derived instances (`smooth`, `geometricallyConnected`,
`isCommMonObj`, `isIntegral`), `zeroSection`, `zeroPoint` and `baseChange`; `IsIsogeny f` means
`IsFinite` and `Surjective` of the scheme morphism; `mulBy A n = 𝟙 A ^ n`; `prod` is the monoidal
product of the underlying group objects. `TateModule p A` is the inverse limit of
the `p^n`-torsion subgroups of an abelian group with its `ℤ_p`-module structure and inverse-limit
topology. For a prime `p`, an additive commutative group and every `n ≥ 0`, the hypothesis
`Nat.card (TateModuleLevel p A n) = (p^n)^r` gives freeness through
`TateModule.free_of_natCard`, finite generation through `TateModule.finite_of_natCard`,
and rank `r` through `TateModule.finrank_eq_of_natCard`, in
`TauCeti.Algebra.Module.Torsion.TateModule`. Geometric torsion counts and the Galois or
étale-local-system action are the new assertions of A3.2 and A4.1. The
kernel of a group-scheme homomorphism over `S` is a closed subgroup scheme whose formation
commutes with base change. The Hodge library is consumed as stated: weight `n`
Hodge structures on a lattice with complexification, their duals, and polarizations as integral
forms satisfying the Hodge–Riemann relations.

`CategoryTheory.CommGrp.instPreadditive` in `TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp`
makes the commutative group objects of a braided cartesian monoidal category, such as `Over S`,
a preadditive category, with the pointwise sum `CategoryTheory.CommGrp.add_hom_hom_hom`, integers
acting as multiplication maps (`CategoryTheory.CommGrp.intCast_hom_hom_hom`), and additive induced
functors (`CategoryTheory.Functor.additive_mapCommGrp`,
`CategoryTheory.Functor.mapCommGrp_map_intCast`); commutativity is an `IsCommMonObj` instance. In
the namespace `TauCeti.AlgebraicGeometry.AbelianScheme`, the base-change functor
`AbelianScheme.baseChangeFunctor`, whose map on a homomorphism is its pullback
(`AbelianScheme.toOverHom_baseChangeFunctor_map`), is in
`TauCeti.AlgebraicGeometry.AbelianScheme.Basic`, the products and terminal object
`AbelianScheme.prod` and `AbelianScheme.identityIsTerminal` in `.Product`, the field equivalence
`AbelianScheme.fieldEquivalence` in `.AbelianVariety`, the ring map
`AbelianScheme.endBaseChange` (for `A` with an `IsCommMonObj A.toOver` instance) in
`.BaseChange`, the residue-fibre criterion over a reduced base
(`AbelianScheme.eq_of_baseChange_eq_on_connectedComponents`: homomorphisms whose base changes to
the residue field of one point in each connected component agree are equal) and injectivity of
base change to a field-valued point of a preconnected reduced base
(`AbelianScheme.injective_baseChange_map_of_field`) in `.Rigidity`, and injectivity of base
change along a surjection when the regular functions of `A` come from the base
(`AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`) in `.InfinitesimalRigidity`. The
`n`-torsion `TauCeti.GroupScheme.torsion` of a commutative group object of `Over S`, the kernel
of the integer `n` of its endomorphism ring, and its base-change isomorphism
`TauCeti.GroupScheme.torsionBaseChangeIso` are in
`TauCeti.AlgebraicGeometry.GroupScheme.Torsion.Basic`. Over a field,
`AbelianVariety.tangentSpaceMap` with `AbelianVariety.tangentSpaceMap_id` and
`AbelianVariety.tangentSpaceMap_comp` is in
`TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace`. A1.9 consumes these.

For a line bundle `L` on a scheme, `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow` is the
integer tensor power, with negative powers taken of the internal-Hom dual `InvertibleSheaf.dual`
(in `TauCeti.AlgebraicGeometry.LineBundle.Dual`), and `InvertibleSheaf.tensorZPowMapIso`,
`InvertibleSheaf.tensorZPowAddIso` and `InvertibleSheaf.pullbackTensorZPowIso` are its transport
along isomorphisms, the comparison `L^{⊗k} ⊗ L^{⊗l} ≅ L^{⊗(k+l)}` and the pullback comparison,
all in `TauCeti.AlgebraicGeometry.LineBundle.Power`; of the unit, associativity and
commutativity laws of the comparison only the left unit law
`InvertibleSheaf.tensorZPowAddIso_zero_left` is stated there, and identity and composition
laws of the pullback comparison are stated there for natural exponents only. The determinant
functor `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.determinant`, in
`TauCeti.AlgebraicGeometry.VectorBundle.Determinant.Basic`, takes a finite locally free sheaf of
constant rank `r` to its `r`-th exterior power and a morphism of such sheaves to its `r`-th
exterior power. Deligne's theorem `TauCeti.GroupScheme.pow_eq_one_of_finrank_of_mono`, in
`TauCeti.AlgebraicGeometry.GroupScheme.KilledByRank`, says that a finite locally free subgroup
scheme of constant rank `n` of a commutative group scheme over any base is killed by `n`. A6.39
consumes these, and A6.43 consumes Deligne's theorem.

In `TauCeti.Algebra.CentralSimple.Subfield`, `TauCeti.Algebra.finrank_le_deg` says that a field
`L` with a `K`-algebra map into a finite-dimensional central simple `K`-algebra `A` has
`[L : K] ≤ deg K A`; in `TauCeti.Algebra.CentralSimple.MaximalSubfield.Separable`,
`TauCeti.Algebra.exists_subalgebra_isField_isSeparable_finrank_eq_deg` says that a
finite-dimensional central division algebra `D` over `K` has a separable subfield of degree
`deg K D`; in `TauCeti.Algebra.CentralSimple.Degree`, `TauCeti.Algebra.deg_matrix` says that for a
central simple `K`-algebra `A` the matrix algebra `M_n(A)` has degree `n · deg K A`. A6.42 consumes
these.

`TauCeti.Hodge.MixedHodgeStructure`, its morphisms `TauCeti.Hodge.MixedHodgeStructure.Hom` and the
Tate structure `TauCeti.Hodge.tateMixed` are in `TauCeti/Geometry/Hodge/Mixed/Basic` and
`Morphism`; `TauCeti.Hodge.IsPolarization` and `TauCeti.Hodge.IsPolarizable` in
`TauCeti/Geometry/Hodge/Polarization`; `TauCeti.Hodge.HodgeStructureOn.dual` and
`TauCeti.Hodge.HodgeStructureOn.tateTwist` in `TauCeti/Geometry/Hodge/Dual/Basic` and `Tate/Twist`;
`lieExp` in `TauCeti/Geometry/Lie/Exponential/Basic`; and `TauCeti.lieExpAddMonoidHom`,
`TauCeti.lieExpLattice`, `TauCeti.discreteTopology_ker_lieExpAddMonoidHom`,
`TauCeti.lieExp_surjective_of_preconnectedSpace` and `TauCeti.free_ker_lieExpAddMonoidHom` in
`TauCeti/Geometry/Lie/Exponential/CommutativeGroup/Basic`. A morphism of mixed Hodge structures
there is a rational linear map; A7.4–A7.6 take the integral ones, and use the twist by
`tateMixed 1`, the polarizing forms of the weight `−1` graded piece and the exponential and its
kernel for the complex Lie group of a semi-abelian variety. The names and files of this paragraph
are those of Tau Ceti `f98bd9c` (with Mathlib `9a422c5`), the revision at which A7 consumes them.

### From TauCetiRoadmap roadmaps

- *JacobianChallenge, Layer E*: `[n]` as an isogeny, the cube and square, the dual abelian variety
  and polarizations over a field; the field carrier with its Hom, End and products is the Tau Ceti
  library's. This contract supplies no
  relative geometry, and no theorem that the image of a homomorphism of abelian varieties over an
  imperfect field is an abelian subvariety; that theorem is A6.3 here.
- *JacobianChallenge, Layers D and F*: the rigidified relative Picard functor of a pointed smooth
  proper curve and its Jacobian (Layer D), and the Abel–Jacobi morphism with the Albanese universal
  property (Layer F). For a singular curve one first normalizes
  and chooses a point of the normalization.
- *ModularCurves 0B, 0E, 1C, 1D, 2A–2F, 7E, 7F*: as listed above; the elliptic Picard dual is compared
  through the Picard-map identity `λ_E^can=j_E∘[−1]` of the Conventions,
  while the Weil-pairing comparison through `λ_E^can` is literal equality.
- *AlgebraicVectorBundles L0B, L0C, L2A, L2B*: finite locally free sheaves with their operations and
  the vector group `V(F)`. Its §4.2: the relative spectrum, right adjoint to the algebra of
  functions on quasi-compact quasi-separated schemes over the base, with unit an isomorphism exactly
  for affine morphisms; A7.2 forms the extension `G` as the relative spectrum over `A` of a graded
  quasi-coherent algebra.
- *GroupSchemesOverABase §§2.1, 2.3 and 2.5*: tori over any base, the character sheaf and the
  anti-equivalence of groups of multiplicative type with étale-locally constant finitely generated
  sheaves, and isotriviality (a finite étale surjective cover over which the character sheaf is
  constant), whose definition A7.2 and A7.8 restate and none of whose theorems they use.
- *StableReduction, Layer 2*: relative Gorenstein-curve duality supplies the relatively ample
  dualizing bundle of a smooth genus-two curve used by A4.14. A6.34 uses effective descent along the finite étale
  cover `Spec L → Spec K`, with an ample invertible sheaf and its specified cocycle.
  Layer 2 supplies descent of the scheme, morphisms, sections and group operations
  by relative Proj; the exchange linearization on `N ⊗ [−1]^*N` supplies the line-bundle
  cocycle. No descent of an unpolarized scheme is inferred from this contract.

### From EtaleCohomologyFoundations

A4.1 uses EtaleCohomologyFoundations §§F.0.1–F.0.3 for the finite lisse levels of
`T_ℓ A`, their geometric fibres and monodromy, and the compatible twists `μ_{ℓ^r}`.
It uses EtaleCohomologyFoundations §F.4.1 for `T_ℓ A` as a lisse fixed-rank system over
`(ℤ_ℓ, (ℓ))` and for `ℤ_ℓ(1)` as the integral Tate twist.

Supplied by EtaleCohomologyFoundations §F.3 /
`VanishingCycles.etaleCohomologicalDimension`, `VanishingCycles.etaleFiniteness`.
For finite-type `X` over separably closed `k`, torsion invertible in `k` gives
`H^q_et(X, F) = 0` for `q > 2 dim X`, and proper `X` with finite constructible coefficients
has finite cohomology; A4.4 uses `X = A` over algebraically closed `k`, `dim A = g` and
`Λ = ℤ/ℓ^r` with `ℓ` invertible in `k`.

Supplied by EtaleCohomologyFoundations §F.0.2 / `VanishingCycles.finiteEtaleGaloisCategory`.
The Galois category of finite étale covers of a connected scheme, its fibre functors and `π₁`, with
finite covers corresponding to finite continuous `π₁`-sets; A6.25 combines it with surjectivity of
`π₁(U) → π₁(S)` for dense open `U` in a normal integral `S` to prove finiteEtaleHomExtension, and
uses its Galois objects, which split given finite étale covers of a connected scheme, to prove
isIsotrivial_iff_genericFibre.

Supplied by EtaleCohomologyFoundations §F.2 / `VanishingCycles.etaleKunneth`.
The finite-type, separably closed-field theorem applies to bounded constructible finite-Tor
`Λ`-complexes with invertible annihilator, including the constant `ℤ/ℓ^r`-sheaves on `A`;
A4.4 applies its ordinary external product to `A × A` and pulls back along addition.

Supplied by EtaleCohomologyFoundations §F.4 / `VanishingCycles.normalizedAdicSystems`,
`VanishingCycles.classicalAdicRealization`, `VanishingCycles.adicFiniteness`.
On the normalized constant tower over proper `A/k`, uniform cohomological and Tor bounds
and finite-level finiteness give `RΓ(A, ℤ_ℓ) ≅ Rlim_r RΓ(A, ℤ/ℓ^r)`, finite generation and
`RΓ(A, ℤ_ℓ) ⊗^L ℤ/ℓ^r ≅ RΓ(A, ℤ/ℓ^r)` for every `r ≥ 1`, with the Milnor sequence
retained until the Mittag–Leffler condition is verified.
Supplied by EtaleCohomologyFoundations §F.4 / `VanishingCycles.adicFunctoriality`.
The cup, pullback and Künneth comparisons pass through the normalized systems with
their uniform bounds, and a Galois action requires coefficient descent data.
Supplied by EtaleCohomologyFoundations §F.4 /
`VanishingCycles.etaleProetaleAdicComparison`.
For locally Noetherian `A` the constant classical realization compares by derived pushforward
with Mathlib's pro-étale coefficient sheaf and cohomology, compatibly with every reduction.
Supplied by EtaleCohomologyFoundations §F.4 / `VanishingCycles.rationalAdicRealization`.
On separated finite-type schemes over separably closed `k` with invertible `ℓ`, the same normalized
realization rationalizes by derived tensor with `ℚ_ℓ`, with finite-dimensional cohomology.
The exterior structure and freeness of abelian cohomology are A4.4 here.

| Supplier | Provides / consumer | Convention or hypothesis gap |
|---|---|---|
| Supplied by EtaleCohomologyFoundations §F.2 / `VanishingCycles.etaleKunneth` | Ordinary finite-coefficient étale Künneth with cup-product, pullback and base-change compatibility, used by A4.4 exteriorCohomology | A4.4 uses constant bounded constructible finite-Tor `ℤ/ℓ^r`-coefficients on proper `A` over algebraically closed `k`, with `ℓ` invertible, and passes to `ℤ_ℓ` by EtaleCohomologyFoundations §F.4 / `VanishingCycles.classicalAdicRealization`, `VanishingCycles.adicFiniteness` through all compatible finite levels; a compact-support formula alone does not supply this input. |

### From CrystallineCohomology and EnhancedDerivedSheaves

| Supplier | Provides / consumer | Convention or hypothesis |
|---|---|---|
| CrystallineCohomology Layer CR.1 | Base-compatible big fppf crystalline site and quasi-coherent and finite locally free crystals, used by A4.CR.7.2 | `p` is prime and locally nilpotent on the source; evaluations are module sheaves on the PD ambient scheme. |
| CrystallineCohomology §CR.7.1 | Finite projective coefficient evaluation, pullback, tensor and dual; filtered Frobenius coefficient and twist calculus, used by A4.CR.7.2 | Twist `r` scales Frobenius by `p^(−r)` and shifts `Fil^i` to `Fil^(i+r)`; completed Witt evaluation retains every finite-level reduction. |
| EnhancedDerivedSheaves E1.9 / `perfect_proper_pushforward` | Perfect proper pushforward and base change, used by A1.4, A2.4, A4.2 and A4.4 | For finitely presented `f`, `E` is perfect and `G•` is bounded, termwise finitely presented and target-flat, with each support proper over the target; `Rf_*E` is perfect when `f` is proper, flat and finitely presented. No Noetherian base hypothesis is added. |

### From AlgebraicModuliForArithmeticGeometry, SchemeAndStackFoundations and ComplexComparisonPartII

Each statement listed above is consumed with its own hypotheses. In particular:
ComplexComparisonPartII C3.2d.2 `relative_picard_algebraicSpace` represents the relative fppf
Picard sheaf of AlgebraicModuliForArithmeticGeometry §7.6.1 and needs a proper flat finitely presented morphism with
universal functions, which AlgebraicModuliForArithmeticGeometry §7.2 `universal_functions` supplies for proper flat
finitely presented morphisms with geometrically reduced and geometrically connected fibres.
ComplexComparisonPartII C3.2f.1 `picardZeroSheaf` retains the full geometric identity components,
including nilpotents. Its C3.2f.2 `picardZeroCriterion` needs a locally
Noetherian base and identity components of the geometric fibres that are smooth of locally constant
dimension (for an algebraic-space Picard sheaf through the neutral-component construction
`spaceSectionComponentCriterion` of AlgebraicModuliForArithmeticGeometry §7.9), and over a nonreduced base formal smoothness along the neutral component.
Its properness conclusion additionally requires separatedness of the Picard space and proper
geometric identity components. The relative Picard sheaf remains an fppf sheafification;
AlgebraicModuliForArithmeticGeometry §7.6.1a `sectionPicardSplit` supplies rigidified representatives when a section
and universal functions are given.
`grothendieck_existence` supplies coherent sheaves on a given proper scheme, and
`algebraize_hom` supplies compatible morphisms between given schemes, rather than existence
of the polarized scheme itself; A4.8 constructs that scheme with its compatible ample system;
`homAndIsomSchemes` needs a projective flat source and a quasi-projective target over a locally
Noetherian base; `ModuliDescent.weilRestriction_algebraicity` needs a finite locally free map;
`grothendieck_existence` needs a complete Noetherian adic base, and
`properSpaceCompletionEquivalence` additionally concerns a separated finite-type space
and coherent sheaves with proper support; the
Layer 5 intersection theory is over a field, with intersection products on smooth schemes and
Grothendieck–Riemann–Roch for projective morphisms of smooth quasi-projective schemes with rational
coefficients. Where a target above needs more than a supplier states, the additional statement is
itself a target here.

SchemeAndStackFoundations §1.5 supplies the fppf quotient sheaf of any pre-relation
and its universal property. Its §1.6 algebraic-space quotient theorem requires an
étale equivalence relation. For non-étale finite flat kernels, A3.3 instead uses
§1.14a `artinBootstrap`: an fppf sheaf with a cover by an algebraic space is algebraic
when that cover is representable by algebraic spaces, flat, locally of finite
presentation and fppf locally surjective. The kernel pair `A ×_S H` proves these
cover properties for `A → A/H`, using ModularCurves 0E's effective descent of finite
locally free schemes. AlgebraicModuliForArithmeticGeometry §3.5 `ModuliDescent.finiteQuotientComparison`
identifies this quotient with ModularCurves 0C's quotient on its affine or
invariant-affine-cover domain; that comparison is not a construction of the general
non-affine quotient.

SchemeAndStackFoundations §4.7 supplies adic thickening systems, their level-preserving morphisms
and `Spf` of an adic ring; these systems, rather than formal schemes, are the bases of A0.4, and a
continuous morphism of formal schemes that is not level-preserving is not a morphism of them. Its
§4.8 supplies the completion `Scheme.formalCompletion X I` along an ideal sheaf, the base of
FormalAbelianScheme.ofAbelianScheme.

SchemeAndStackFoundations §0.9 `finite_presentation_limits` descends schemes of finite
presentation, and morphisms between them, from a cofiltered limit of quasi-compact quasi-separated
schemes with affine transition maps to a finite stage; isIsotrivial_iff_genericFibre (A6.25)
applies it to the generic point of an integral scheme, the limit of the principal opens of an
affine open, to spread homomorphisms of generic fibres over a dense open.

For the complex comparisons, ComplexComparisonPartII C−1.1 supplies `ComplexAnalyticSpace` and
`complexSchemeAnalytification` for schemes locally of finite type over `ℂ`, retaining nilpotents
and arbitrary open gluing. Its C−1.2–C−1.3 supplies `complexSpaceAnalytification`,
`completedAnalyticStalkComparison` and `analyticRelationLocalChart` for locally separated
complex algebraic spaces, with the locally finite-type extension in C−1.3; the relation charts
are étale and Hausdorffness additionally requires separatedness. Its C1.9
`properSchemeGagaEquivalence` applies to proper finite-type complex schemes and coherent sheaves,
and `properSchemeGagaPushforward` to proper morphisms of finite-type complex schemes and coherent
sheaves; the base need not be proper. ComplexComparisonPartII
C3.3 `derivedGagaProperSpace` applies to proper finite-type complex algebraic spaces
and bounded coherent complexes. Its C4.2 `projectiveChowNonreduced` algebraizes closed
analytic subspaces of projective space defined by coherent ideals. Its C4.4
`properSourceMorphismAlgebraicity` needs a proper complex source and a separated
finite-type complex target; `familyMorphismInterface` part (3) includes abelian varieties
and their analytic isogenies. Its C5.1 `properDeRhamBetti` is for smooth proper complex
schemes; C5.2 `relativeBettiLocalSystem`, `GaussManin` and `relativeDeRhamBetti` are
used for smooth proper families over smooth finite-type complex bases, including the
horizontal comparison. Its C5.4 `chernFubiniStudyIntersection` is for Hermitian holomorphic line
bundles on complex manifolds and projective cycles. The extensions over other analytic bases stated in A5.6 are
part of that target. Its C0.3 identifies holomorphic vector bundles with locally free analytic
modules and its C0.4 analytifies coherent sheaves, compatibly with tensor products; A7.5 uses them
with C1.9 for extensions of abelian varieties by tori, and A7.7 for the Hodge filtration of a
family over a smooth base.

### From ComplexTori

Milestone 1 uses a finite-dimensional complex normed vector space `V` and
`Λ : Submodule ℤ V` with its subtype topology, `DiscreteTopology Λ` and `IsZLattice ℝ Λ`.
The canonical carrier is `AddAction.orbitRel.Quotient Λ V` for translation. ComplexTori owns
its complex-manifold and Lie-group structures, quotient map, descended complex-linear maps
preserving the lattices, and natural lattice/covering/homology identifications. Milestone 4's
trivial-action formula identifies its killed-by-`n` subgroup with `Λ/nΛ` for `n > 0`.
A5.1 proves that the exponential lattice of an algebraic abelian variety satisfies these
hypotheses and transports the supplied maps and identifications through its analytification.

Milestone 2 uses Hausdorff second-countable complex manifold bases, holomorphic periods on a
fixed finite free integral lattice, and injective full discrete period ranges on every fibre.
A5.6 applies it on simultaneous lattice and Lie-bundle trivializations and derives relative
properness locally from bounded fundamental representatives. Milestone 3 consumes holomorphic
linear equivalences with the cocycle and period-equivariance laws. A5.8 supplies these laws for
the symplectic formulas. The linear action exists also at stabilizers; a manifold quotient by
that action requires a free base action and the supplier's proper-discontinuity hypotheses.
Polarized Hodge structures, Appell–Humbert and algebraicity remain A5 targets; the generic
cyclic-affine and logarithmic-transform constructions remain in ComplexTori.

### From TauCetiRoadmap.EquivariantIntersectionTheory

| Supplier | Provides / consumer | Convention or hypothesis |
|---|---|---|
| EquivariantIntersectionTheory §1.1 | `G`-linearized invertible sheaves and their groupoid, with tensor, dual, pullback and base change, used by A3.6 (5) | `G` is flat of finite presentation over `S` and acts through SchemeAndStackFoundations §1.13; a finite locally free `H ⊆ K(L)` acting on `A` by translation qualifies. |
| EquivariantIntersectionTheory §1.4 | Invertible sheaves on `[X/G]` are the `G`-linearized invertible sheaves on `X`, by descent along the torsor `X → [X/G]`, used by A3.6 (5) | Stated for the quotient stack of SchemeAndStackFoundations §1.21; A3.6 identifies `[A/H]` with `A/H` because `q : A → A/H` of A3.3 is an `H`-torsor, and carries the rigidification along zero on both sides. |

## References

- [Bosch–Lütkebohmert–Raynaud] S. Bosch, W. Lütkebohmert and M. Raynaud, *Néron Models*,
  Ergebnisse der Mathematik (3) 21, Springer, 1990. Printed pages.
- [Faltings–Chai] G. Faltings and C.-L. Chai, *Degeneration of Abelian Varieties*, Ergebnisse der
  Mathematik (3) 22, Springer, 1990. Printed pages.
- [Deligne] P. Deligne, *Théorie de Hodge, III*, Publications Mathématiques de l'IHÉS 44 (1974), 5–77;
  Numdam, <https://www.numdam.org/articles/10.1007/BF02685881/>. Printed pages.
- [Lan] K.-W. Lan, *Arithmetic compactifications of PEL-type Shimura varieties*, London Mathematical
  Society Monographs 36, Princeton University Press, 2013; author-hosted revision of 14 March 2021,
  <https://www.kwlan.org/articles/cpt-PEL-type-thesis-revision.pdf>. Page numbers are those printed
  in the book, which the revision keeps as its running page numbers; theorem numbers agree.
- [Milne 2008] J. S. Milne, *Abelian Varieties*, course notes, version 2.00, 2008,
  <https://www.jmilne.org/math/CourseNotes/AV.pdf>. Printed pages (PDF page minus 6).
- [Milne 2022] J. S. Milne, *Abelian Varieties*, revised 2022 version of the 1986 article in *Arithmetic
  Geometry* (Cornell–Silverman), <https://www.jmilne.org/math/xnotes/AVs.pdf>. Pages of the standalone PDF.
- [Conrad, *Polarizations*] B. Conrad, *Polarizations*, Stanford VIGRE seminar notes, 2004,
  <https://math.stanford.edu/~conrad/vigregroup/vigre04/polarization.pdf>.
- [Conrad–Feng] B. Conrad, *Abelian Varieties*, course notes by T. Feng, 2015,
  <https://math.berkeley.edu/~fengt/249C.pdf>.
- [Conrad, *Gross–Zagier revisited*] B. Conrad, *Gross–Zagier revisited*, in *Heegner Points and
  Rankin L-Series*, MSRI Publications 49 (2004), 67–163, §7, Theorems 7.2 and 7.5, pp. 101–103,
  <https://library.slmath.org/books/Book49/files/05conrad.pdf>. Printed pages.
- [Chai–Conrad–Oort] C.-L. Chai, B. Conrad and F. Oort, *Complex Multiplication and Lifting
  Problems*, Mathematical Surveys and Monographs 195, AMS, 2014, §1.7.4, Serre's tensor construction.
- [Stanford VIGRE notes] *Complex theory of abelian varieties*, Stanford VIGRE seminar notes, 2004,
  <https://math.stanford.edu/~conrad/vigregroup/vigre04/abvaran.pdf>.
- [Kass] J. L. Kass, *Notes on abelian schemes*, <https://people.ucsc.edu/~jelkass/files/AbelianSchemes.pdf>.
- [Olsson] M. Olsson, *Compactifications of moduli of abelian varieties: an introduction*, in *Current
  Developments in Algebraic Geometry*, MSRI Publications 59, 2012, pp. 295–348,
  <https://library.slmath.org/books/Book59/files/65olsson.pdf>.
- [Oort] F. Oort, *Finite group schemes, local moduli for abelian varieties, and lifting problems*,
  Compositio Math. 23 (1971), 265–296, <https://www.numdam.org/article/CM_1971__23_3_265_0.pdf>.
- [Katz] N. M. Katz, *Serre–Tate local moduli*, in *Surfaces algébriques*, Lecture Notes in Math. 868
  (1981), 138–202, <https://web.math.princeton.edu/~nmk/old/serretatelocmod.pdf>.
- [Maculan] M. Maculan, *The universal vector extension of an abeloid variety*, arXiv:2212.05848v2.
- [Illusie] L. Illusie, *Grothendieck at Pisa: crystals and Barsotti–Tate groups*,
  <https://www.imo.universite-paris-saclay.fr/~luc.illusie/Illusie-Pisa5.pdf>.
- [Illusie 1985] L. Illusie, *Déformations de groupes de Barsotti–Tate (d'après A. Grothendieck)*,
  Astérisque 127 (1985), 151–198, <https://www.numdam.org/item/AST_1985__127__151_0/>.
- [Stix] J. Stix, *A course on finite flat group schemes and p-divisible groups*, revised
  18 September 2012, §8.5.2, pp. 45–47,
  <https://www.math.uni-frankfurt.de/~stix/skripte/STIXfinflatGrpschemes20120918.pdf>.
- [Anschütz–Le Bras] J. Anschütz and A.-C. Le Bras, *Prismatic Dieudonné theory*, arXiv:1907.10525v4.
- [Farb–Kisin–Wolfson] B. Farb, M. Kisin and J. Wolfson, *Essential dimension via prismatic cohomology*,
  Duke Math. J. 173 (2024), arXiv:2110.05534v2.
- [Xie–Yuan] J. Xie and X. Yuan, *Geometric Bogomolov conjecture in arbitrary characteristics*,
  arXiv:2108.09722v1.
- [Gao–Habegger] Z. Gao and P. Habegger, *Heights in families of abelian varieties and the geometric
  Bogomolov conjecture*, arXiv:1801.05762v3.
- [Caro–Pasten] J. Caro and H. Pasten, *A Chabauty–Coleman bound for surfaces*, arXiv:2102.01055v2.
- [Lipnowski–Tsimerman] M. Lipnowski and J. Tsimerman, *How large is `A_g(𝔽_q)`?*, arXiv:1511.02212v1.
- [Voight] J. Voight, *Quaternion algebras*, v0.9.15, §3.5, pp. 36–37, and §8.4, pp. 116–118,
  <https://jvoight.github.io/quat/quat-book-v0.9.15.pdf>.
- [Kisin–Pappas] M. Kisin and G. Pappas, *Integral models of Shimura varieties with parahoric level
  structure*, Publ. Math. IHÉS 128 (2018), 121–218.
- [Kisin] M. Kisin, *Mod p points on Shimura varieties of abelian type*, J. Amer. Math. Soc. 30 (2017),
  819–914; author preprint, <https://people.math.harvard.edu/~kisin/dvifiles/lr.pdf>.
- [Kisin–Shin–Zhu] M. Kisin, S. W. Shin and Y. Zhu, *The stable trace formula for Shimura varieties
  of abelian type*, §5.12.4, printed p. 174, <https://math.berkeley.edu/~swshin/KSZ.pdf>.
- [Kisin–Madapusi Pera–Shin] M. Kisin, K. Madapusi Pera and S. W. Shin, *Honda–Tate theory for Shimura
  varieties*, Duke Math. J. 171 (2022), 1559–1614, <https://math.berkeley.edu/~swshin/HT.pdf>.
- [Tsimerman] J. Tsimerman, *The André–Oort conjecture for `A_g`*, Ann. of Math. 187 (2018), 379–390.
- [Pilloni] V. Pilloni, *Higher coherent cohomology and p-adic modular forms of singular weight*, Duke
  Math. J. 169 (2020), 1647–1807; author PDF.
- [Boxer–Calegari–Gee–Pilloni] G. Boxer, F. Calegari, T. Gee and V. Pilloni, *Modularity theorems for
  abelian surfaces*, arXiv:2502.20645v1.
- [Charles] F. Charles, *Birational boundedness for holomorphic symplectic varieties, Zarhin's trick for
  K3 surfaces, and the Tate conjecture*, Ann. of Math. 184 (2016), 487–526.
- [Alpöge–Bhargava–Ho–Shnidman] L. Alpöge, M. Bhargava, W. Ho and A. Shnidman, *Rank stability in
  quadratic extensions and Hilbert's tenth problem for the ring of integers of a number field*, Invent.
  Math. 243 (2026), 1129–1139.
- [Poonen] B. Poonen, *Rational Points on Varieties*, Graduate Studies in Mathematics 186, AMS, 2017;
  author's version, <https://math.mit.edu/~poonen/papers/Qpoints.pdf>.
- [Stacks] The Stacks Project, <https://stacks.math.columbia.edu>: tags 0BEV (Lemma 33.45.9), 081I
  (Lemma 29.26.16), 052A (Proposition 29.28.1), 02L2 (Lemma 35.23.17),
  047P (Lemma 39.8.4), 047N (Lemma 39.8.2), 05YF (Proposition 97.11.5), 05YC
  (Lemma 97.11.2), 0D24 (§99.11), 0F14 (Lemma 59.97.2), 0A1H (Lemma 36.30.1). Also tag 054F (Lemma 28.5.10).
- [EGA IV₄] A. Grothendieck and J. Dieudonné, *Éléments de géométrie algébrique IV. Étude locale des
  schémas et des morphismes de schémas (Quatrième partie)*, Publications Mathématiques de l'IHÉS 32
  (1967), 5–361; Numdam, <https://www.numdam.org/item/PMIHES_1967__32__5_0/>. Corollaires 17.9.5
  (p. 80) and 18.12.6 (p. 182). Printed pages.
- [SGA 7 I] A. Grothendieck, *Biextensions de faisceaux de groupes*, Exposé VII of *Groupes de monodromie
  en géométrie algébrique (SGA 7 I)*, Lecture Notes in Mathematics 288, Springer, 1972; cited by its
  locator.
