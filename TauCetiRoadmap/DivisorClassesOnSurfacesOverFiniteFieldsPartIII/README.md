# Roadmap: divisor classes on surfaces over finite fields, part III: Tate–Shafarevich groups through the relative Picard sheaf

**Summary.** The results this roadmap serves are finiteness of the Tate–Shafarevich group and the
Birch and Swinnerton-Dyer formula for abelian varieties over global function fields, which
DivisorClassesOnSurfacesOverFiniteFields states given named inputs. On the route of the formal
library behind those statements, one input is finiteness of a single primary part of the
Tate–Shafarevich group; this roadmap proves that input from Brauer groups of fibred surfaces, given the
strong property of TwistedBundlesAndHermitianPencils and the Jacobian retracts of
DivisorClassesOnSurfacesOverFiniteFieldsPartII.

Fix a smooth projective geometrically connected curve `B` over a finite field `k` of characteristic
`p`, with function field `K`. For a commutative group scheme `A` of finite type over `K`, `Ш(A/K)` is
the group of classes of `H¹(Spec K, A)`, in étale cohomology of the sheaf of points of `A`, that vanish
over every completion `K_v`. The roadmap describes `Ш(A/K)` as the classes on `B` of the direct image
of `A` that vanish at every closed point, builds the relative Picard sheaf `R¹f_*𝔾_m` of a morphism
with a section, and lifts classes of `Ш` to the cohomology of that sheaf. The headline theorems:

- *The ℓ-primary implication.* Let `f : X → B` be proper and flat, `X` regular, with generic fibre a
  smooth projective geometrically connected curve `C` over `K` with a `K`-point, and suppose the étale
  sheaf of `A` on `Spec K` maps to `R¹g_*𝔾_m` (`g : C → Spec K`) and back with composite
  multiplication by `n ≥ 1`. Then for every integer `ℓ ≥ 1` prime to `n`, `p` included, finiteness of
  the `ℓ`-primary part of `H²(X, 𝔾_m)` implies finiteness of the `ℓ`-primary part of `Ш(A/K)`.
- *Brauer groups of surfaces.* If `Y` is smooth projective of dimension at most two over a finite
  field of characteristic `p` and its base change to an algebraic closure is strong at a prime `ℓ ≠ p`
  in the sense of TwistedBundlesAndHermitianPencils, then the `ℓ`-primary part of `H²(Y, 𝔾_m)` is
  finite.
- *The minimal finiteness statement.* Suppose every smooth projective scheme of dimension at most two
  over every finite field of characteristic `p` is strong, after base change to an algebraic closure, at
  every prime `ℓ ≠ p`. If an abelian variety `A` over `K` is, up to a nonzero integer `n`, a retract of
  the Picard groups of the base changes of a smooth projective geometrically connected curve over `K`
  with a `K`-point, compatibly with field endomorphisms (a Jacobian witness), then some prime `ℓ ≠ p`
  has `Ш(A/K)[ℓ^∞]` finite; so if every
  abelian variety over `K` has a Jacobian witness with `n ≠ 0`, as the Jacobian retracts of
  DivisorClassesOnSurfacesOverFiniteFieldsPartII assert, every one has a finite `ℓ`-primary part of `Ш`
  at some `ℓ ≠ p`.

DivisorClassesOnSurfacesOverFiniteFields supplies the Tate–Shafarevich group over all places, regular
models of pointed curves and the notions of its statement files; TwistedBundlesAndHermitianPencils the
strong property and its consequence, Tate in codimension one; SchemeAndStackFoundations étale
cohomology, the split low-degree Leray sequence and the cohomology of henselian local rings;
NeronModelsAndSemistableAbelianVarieties the localization description of Ш over a Dedekind scheme of
finite type over `ℤ`, which matches local conditions at the closed points with those over the
completions.

Below, Layer 1 sets up bases, the sheaf of a group scheme, Ш and the minimal statement; Layer 2
describes Ш by classes on `B` vanishing at the closed points; Layer 3 treats strict localisations, the
relative Picard sheaf, regular fibred surfaces and retracts over a field; Layer 4 proves the ℓ-primary
implication; Layer 5 bounds `ℓ`-primary Brauer groups by the strong property and assembles the minimal
statement.

## Conventions

- **Sites and cohomology.** Schemes lie in one universe. For a scheme `X`, `X_ét` is Mathlib's small
  étale site `AlgebraicGeometry.Scheme.smallEtaleTopology`, sheaves are abelian sheaves on it, and
  `Hⁱ(X, F)` is Mathlib's `CategoryTheory.Sheaf.H`. For `f : X → Y`, `f_*` is Tau Ceti's
  `AlgebraicGeometry.Scheme.Hom.smallEtalePushforward`, `f⁻¹` is `AlgebraicGeometry.Scheme.Hom.smallEtalePullback`,
  `R^q f_*` is the higher direct image of SchemeAndStackFoundations §2.1, and pullback on cohomology is
  that of SchemeAndStackFoundations §2.1. A geometric point is a morphism from the spectrum of a
  separably closed field; `O^sh_(X,x̄)` is the strict henselization (Tau Ceti
  `TauCeti.StrictHenselization.algebra`) and `Spec O^sh_(X,x̄) → X` the strict localisation.
- **Maps over a morphism.** For `f : X → Y`, a sheaf `G` on `Y` and a sheaf `F` on `X`, a *map from `G`
  to `F` over `f`* is a map `f⁻¹G → F`, equivalently its adjunct `G → f_*F`. It *identifies `G` with
  `f_*F`* when the adjunct is an isomorphism, and it *identifies `f⁻¹G` with `F`* when `f⁻¹G → F` is an
  isomorphism, that is, bijective on stalks.
- **Units, Picard and Brauer groups.** `𝔾_m` is Tau Ceti's `AlgebraicGeometry.Scheme.GmEtale`. `Pic X`
  is Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass`, identified with `H¹(X, 𝔾_m)` by
  SchemeAndStackFoundations §2.11 (`hilbert90`). We write `br X = H²(X, 𝔾_m)`, untruncated; for `X`
  regular of dimension at most two it is torsion and is the Brauer group of
  DivisorClassesOnSurfacesOverFiniteFields, Conventions.
- **Group schemes.** A commutative group scheme over `S` is an object of `Over S` with Mathlib's
  `CategoryTheory.GrpObj` structure and `CategoryTheory.IsCommMonObj`, separated and of finite type over
  `S` unless said otherwise. An abelian variety over a field is Tau Ceti's
  `TauCeti.AlgebraicGeometry.AbelianVariety`, a proper geometrically integral group scheme; it is
  commutative, smooth, projective and geometrically connected (JacobianChallenge §E.2).
- **Projectivity.** A projective morphism is one with Tau Ceti's
  `TauCeti.AlgebraicGeometry.IsProjective`, a closed immersion over the base into the projective bundle
  of a finite-type quasi-coherent module; over a field this is the projectivity of
  DivisorClassesOnSurfacesOverFiniteFields §10.1.
- **Bases.** A *base* is a base in the sense of DivisorClassesOnSurfacesOverFiniteFields §10.4: a
  finite field `k` of characteristic `p`, `q = #k`, and `π : B → Spec k` smooth, projective and
  geometrically connected with `B` of dimension one. `K` is its function field, `η : Spec K → B` the
  generic point, and `v` runs over the closed points (the places), with local ring `O_v`, residue field
  `κ(v)`, `q_v = #κ(v)`, adic completion `Ô_v`, `K_v = Frac Ô_v`, henselization `O^h_v` (Tau Ceti
  `TauCeti.Henselization.algebra`) and `K^h_v = Frac O^h_v`.
- **Primary parts.** For an abelian group `M` and a natural number `ℓ`, `M[ℓ^∞]` is Mathlib's
  `AddCommGroup.primaryComponent M ℓ` (the additive form of `CommGroup.primaryComponent`): the
  elements killed by some power of `ℓ`. `ℓ` need not be prime.
- **The strong property.** For a prime `p`, Strong(p) is the assertion that for every finite field `F`
  of characteristic `p`, every smooth projective `F`-scheme `Y` of dimension at most two and every
  prime `ℓ ≠ p`, `Y ×_F F̄` is strong at `ℓ` in the sense of TwistedBundlesAndHermitianPencils §4.2.
  It is a named hypothesis: no statement here asserts it, and every statement that uses it has it in
  its own text. TwistedBundlesAndHermitianPencils §5.2 derives it from the exclusion statement Excl(p)
  of TwistedBundlesAndHermitianPencils §4.5.
- **Jacobian retracts.** For a field `K`, JR(K) is the assertion that for every abelian variety `A` over
  `K` there are a projective, smooth, geometrically connected curve `C` over `K` with a `K`-point and a
  natural number `n ≠ 0` such that `(C, A, n)` is a Jacobian witness (3.5(b)). For infinite `K` it is the
  conclusion of the Jacobian retracts of DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a), whose
  integer `n ≠ 0` becomes `|n|` when `b` is replaced by `−b`; here it is a named hypothesis, used only in
  5.2(c) and stated there.

**Checks.**

- `M[ℓ^∞]` for `ℓ` not prime: for `M = ℤ/12`, `M[6^∞] = M`, since `6² = 36` kills every element, and
  `M[6^∞] = M[2^∞] ⊕ M[3^∞] = ℤ/4 ⊕ ℤ/3`. The junk values are `M[1^∞] = 0` and `M[0^∞] = M`, since
  `0¹ = 0` kills everything; every statement below with a free `ℓ` asks `ℓ ≠ 0`.
- Direction of maps over a morphism: for `f = η : Spec K → B` and `G = 𝔾_m` on `B`, the canonical map
  `η⁻¹𝔾_(m,B) → 𝔾_(m,K)` is a map from `𝔾_(m,B)` to `𝔾_(m,K)` over `η`. Its adjunct `𝔾_(m,B) → η_*𝔾_(m,K)`
  is the inclusion of units into units of rational functions; it is not onto on global sections when
  `B = ℙ¹_k` (`t ∈ K^×` is not a unit of `Γ(B, O)`), so this map does not identify `𝔾_(m,B)` with
  `η_*𝔾_(m,K)`, while it does identify `η⁻¹𝔾_(m,B)` with `𝔾_(m,K)` (3.1(d)): both stalks at
  `Spec K^s` are `(K^s)^×`.

## Layer 1: Bases, the étale sheaf of a commutative group scheme and Ш

### 1.1 Bases, places and completions

Let `B` be a base (Conventions). Prove:

- (a) `p` is prime; `π` is proper; `B` is locally noetherian, quasi-compact, Jacobson, integral and of
  dimension one; `η` is a flat monomorphism; every point of `B` is the generic point or a closed point;
  a closed subset of `B` not containing the generic point is finite; every morphism `T → B` all of whose
  points map to the generic point factors uniquely through `η`; `K` is infinite. For every place `v`,
  `O_v` is a discrete valuation ring with fraction field `K`, `κ(v)` is finite, and with
  `deg B = log_p q` and `deg v = log_p q_v` one has `q = p^(deg B)`, `q_v = p^(deg v)` and `deg B` divides
  `deg v`.
- (b) `Ô_v`, Mathlib's adic completion of `O_v` at its maximal ideal, is a complete discrete valuation
  ring; `loc_v : K → K_v` is the map induced by `O_v → Ô_v`, and the residue map of `Ô_v` restricts to
  that of `O_v`.
- (c) A *window* of `B` is an open immersion `U → B` through which `η` factors; the places outside `U`
  form a finite set, and every nonempty open subscheme is a window. A *cover of bases* `B′ → B` is a
  finite flat morphism of the underlying curves together with the field map `K → K′` making the square of
  generic points cartesian; every proper surjective morphism between the curves of two bases is finite
  and flat and gives one. For a finite local ring `R`, a scheme quasi-compact and locally of finite type
  over a finite ring has finitely many `R`-points.

Route. The base is good and its places have coheight one with finite residue fields
(DivisorClassesOnSurfacesOverFiniteFields §10.4). `π` is proper by Tau Ceti's
`TauCeti.AlgebraicGeometry.IsProjective.isProper`, and `B`, of finite type over `k`, is locally
noetherian, quasi-compact and Jacobson; it is regular (Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`) and connected, hence integral, and the
height and coheight of each point add to the relative dimension one. A closed subset missing the
generic point is a finite union of closures of points of coheight zero, which are closed points. A
surjective quasi-compact flat monomorphism is an isomorphism (Mathlib
`AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`); applied to the base change of `η` to `T` this
gives the factorisation, and with properness and finite fibres the cartesian square and finiteness of
a cover. The local ring at a closed point of a smooth curve is regular of dimension one. `K` contains
the discrete valuation ring `O_v`, which is not a field, so `K` is not finite. The cardinalities come
from `#κ(v) = q^[κ(v) : k]`. For the last clause of (c), points with values in a finite local ring are
counted on finitely many affine charts, each of finite type over a finite ring. Locator: OAI26lib,
FunctionFieldBSD/GlobalFunctionFields (Base.lean, structure Base and its namespace; Completion.lean;
Window.lean; Cover.lean).

*Needs:* DivisorClassesOnSurfacesOverFiniteFields §10.4; Mathlib `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`,
`AdicCompletion`, `IsDiscreteValuationRing`; Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective.isProper`,
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`.

**Checks.**

- For `B = ℙ¹` over `k = 𝔽_4` (`p = 2`), `deg B = 2`; the place `t = 0` has `κ(v) = 𝔽_4` and `deg v = 2`,
  and a place of degree three over `k` has `q_v = 64` and `deg v = 6`, divisible by `deg B`.
- The dichotomy generic-or-closed is special to dimension one: on `ℙ²_k` the generic point of a line
  is neither.
- `K` is infinite even though `k` is finite: for `B = ℙ¹`, `K = k(t)` contains all `t^m`.

### 1.2 The étale sheaf of a commutative group scheme and its Tate–Shafarevich group

Let `S` be locally noetherian, `A` a commutative group scheme over `S` and `s : X → S` a morphism.
Define the sheaf `A_s` on `X_ét` whose sections over an étale `U → X` are the `S`-morphisms `U → A`
(through `s`), added by the group law; it is a sheaf because representable functors are sheaves for the
étale topology (Tau Ceti `AlgebraicGeometry.Scheme.restrictSmallEtale` of the representable sheaf).
For `A` over a field `K` and `s` the identity we write `A_K`; for a field `L` with a ring map `K → L` and
`s : Spec L → Spec K` the induced morphism we write `A_L` (it is the sheaf of the base change of `A` to
`L`). For `A` over `K`, let
`res_v : H¹(Spec K, A_K) → H¹(Spec K_v, A_(K_v))` be pullback along `Spec loc_v` composed with the map
`A_K → A_(K_v)` over `Spec loc_v` of (c), and define `Ш(A/K) = ⋂_v ker res_v`.

- (a) Sections and stalks: the global sections of `A_s` are the `S`-morphisms `X → A`; the stalk at a
  geometric point `x̄` is `A(O^sh_(X,x̄))`, the points over the strict localisation, not the points over
  a separable closure of the residue field; for `S = Spec k` a field and the geometric point given by a
  separable closure `k^s`, the stalk is `A(k^s)` and `Gal(k^s/k)` acts on it by transport of points
  (Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.galoisStalkMap`).
- (b) Functoriality: a homomorphism `A → A′` gives a map of sheaves `A_s → A′_s`, functorially; if it
  is smooth and surjective, the map is onto on stalks.
- (c) Pullback: a morphism `f : Y → X` over `S` gives a map from `A_s` to `A_(s∘f)` over `f`,
  compatible with composition.
- (d) Torsion: `H¹(Spec K, A_K)` is a torsion group, so `Ш(A/K)` is torsion.
- (e) Comparison: for `A` an abelian variety over the function field `K` of a base, `A_K` and the
  `A_(K_v)` with the maps of (c) are restriction data for `A` in the sense of
  DivisorClassesOnSurfacesOverFiniteFields §10.4, and `Ш(A/K)` is the group `Ш(A/K; R)` defined there
  for those data; hence it is the group `Ш(A/K)` of DivisorClassesOnSurfacesOverFiniteFields §4.2.

Route. (a) The stalk is the colimit over étale neighbourhoods of `x̄` of `Hom_S(U, A)`, which is
`Hom_S(Spec O^sh_(X,x̄), A)` because `A` is locally of finite presentation over the locally noetherian
`S` and `Spec O^sh_(X,x̄)` is the limit of the affine neighbourhoods (Tau Ceti
`TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`). (b) For `A → A′` smooth and surjective
and a point `a′ ∈ A′(O^sh)`, the fibre over `a′` is smooth and surjective over the strictly henselian
local ring, has a point over the separably closed residue field and lifts it
(SchemeAndStackFoundations §0.14). (c) Composition with `f`. (d) By SchemeAndStackFoundations §2.15
(`etale_galois_comparison`), `H¹(Spec K, A_K)` is continuous cohomology of the profinite group `G_K`
with discrete coefficients, which is torsion in positive degrees (Stacks, Lemma 59.57.6, Tag 0DV3).
(e) The sections of `A_K` over `U` are the `K`-morphisms `U → A`, as the restriction data ask, and the
pullback maps are restriction of morphisms; the two Tate–Shafarevich groups are then the same
intersection of kernels, and DivisorClassesOnSurfacesOverFiniteFields §10.4 identifies `Ш(A/K; R)`
with its §4.2 group. Locator: OAI26lib, FunctionFieldBSD/EtaleCohomology (AGp.lean, AGpEtExtras.lean,
AbPull.lean, Smooth.lean) and FunctionFieldBSD/TateShafarevich/Definition.lean (resH1, shaKer, Sha).

The formal library works on its own étale site, with sheaves given by stalks and germs and Godement
cohomology, and its file StatementComparison/EtalePullback.lean transports its sheaves and cohomology to
Mathlib's site; this roadmap states everything on Mathlib's site, so no such transport enters.

*Needs:* §1.1; SchemeAndStackFoundations §§0.14, 2.1, 2.11 and 2.15;
DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4; Tau Ceti `AlgebraicGeometry.Scheme.restrictSmallEtale`,
`TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`,
`TauCeti.AlgebraicGeometry.Scheme.galoisStalkMap`; Mathlib `CategoryTheory.GrpObj`,
`CategoryTheory.IsCommMonObj`, `CategoryTheory.Sheaf.H`.

**Checks.**

- For `A = 𝔾_m`, `A_s` is `GmEtale`: its sections over `U` are the units of `Γ(U, O)`. Its stalk at a
  geometric point over a place `v` of a base is `(O^sh_v)^×`; a definition by points over a separable
  closure of `κ(v)` would give `κ(v)^(s×)`, which forgets the units `1 + m`.
- `Ш(𝔾_m/K) = 0`, since `H¹(Spec K, 𝔾_m) = Pic(Spec K) = 0` (SchemeAndStackFoundations §2.11); and
  `Ш(0/K) = 0`.

### 1.3 The minimal finiteness statement

For a prime `p`, let the *minimal finiteness statement* at `p` say: for every base `B` over a finite
field of characteristic `p` and every abelian variety `A` over its function field `K`, there is a prime
`ℓ ≠ p` such that `Ш(A/K)[ℓ^∞]` is finite. One prime, existence only; nothing is asserted at `ℓ = p` or
at the other primes. By 1.2(e) and DivisorClassesOnSurfacesOverFiniteFields §10.4, it is the conclusion
of the joint DivisorClassesOnSurfacesOverFiniteFields §10.7(b) at `p`, for all completions and all
restriction data. 5.2(c) proves it given Strong(p) and JR(K) for the function fields `K` of the bases.

Locator: OAI26lib, FunctionFieldBSD/TateShafarevich/Spec.lean (class MinSha, quantified over all
characteristics at once). In that library MinSha.functionBSD (Assembly/BirchSwinnertonDyer.lean) is a
declaration without hypotheses: it closes the eleven class inputs of the library's instance by the
library's own terms (5.2).

*Needs:* §§1.1 and 1.2; DivisorClassesOnSurfacesOverFiniteFields §§10.4 and 10.7.

**Checks.**

- For `A = 0` (an abelian variety of dimension zero), `Ш(A/K) = 0` and every prime `ℓ ≠ p` serves.
- The statement says nothing about a commutative group scheme that is not an abelian variety, such as
  `𝔾_a` or a finite group scheme.

### Examples

- `B = ℙ¹_(𝔽_q)`, `K = 𝔽_q(t)`, with places the monic irreducible polynomials and the point at
  infinity, `q_v = q^(deg)`.
- `A = 𝔾_m`: `A_s = 𝔾_m` and `Ш = 0`.

### Dependencies

1.1 uses DivisorClassesOnSurfacesOverFiniteFields §10.4, Mathlib's flat monomorphisms and adic
completions and Tau Ceti's projective and smooth morphisms. 1.2 uses 1.1,
SchemeAndStackFoundations §§0.14, 2.1, 2.11 and 2.15 (the third in a Check),
DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 and Tau Ceti's strict henselizations and Galois
actions on stalks. 1.3 uses 1.1, 1.2 and
DivisorClassesOnSurfacesOverFiniteFields §§10.4 and 10.7.

## Layer 2: Classes trivial at the closed points

### 2.1 Ш as classes trivial at the closed points

Let `B` be a base. For a sheaf `F` on `B_ét`, let `nis(F) ⊆ H¹(B, F)` be the subgroup of classes whose
pullback along `Spec κ(v) → B` vanishes for every place `v`. Prove:

- (a) for every place `v` there is a ring map `κ(v) → Ô_v` that is a section of the residue map;
- (b) for a scheme `Y`, a morphism `a : Spec Ô_v → Y` and its restriction `t` to the closed point
  `Spec κ(v)`, every class of `Hⁿ(Y, F)` whose pullback along `t` vanishes has vanishing pullback along
  `a`, for every sheaf `F` on `Y_ét` and every `n`;
- (c) for a commutative group scheme `A` of finite type over `K` and every map `u` from `F` to `A_K` over
  `η`, the induced map `H¹(B, F) → H¹(Spec K, A_K)` sends `nis(F)` into `Ш(A/K)`;
- (d) if moreover `u` identifies `F` with `η_*A_K`, then `H¹(B, F) → H¹(Spec K, A_K)` is injective and
  restricts to an isomorphism `nis(F) ≅ Ш(A/K)`.

Route. (a) `κ(v)` is a finite field, separable over `𝔽_p` and hence formally smooth, and `Ô_v` is the
adic completion of `O_v` at the kernel of `O_v → κ(v)`; Mathlib
`Algebra.FormallySmooth.exists_kerProj_comp_eq_id` gives the section. (b) `Ô_v` is a complete local
ring, hence henselian, so by the cohomology of henselian local rings with arbitrary coefficients
(SchemeAndStackFoundations §2.27), restriction
`Hⁿ(Spec Ô_v, a⁻¹F) → Hⁿ(Spec κ(v), t⁻¹F)` is an isomorphism; the pullback along `a` of the class maps to
its pullback along `t`, which is zero. (c) `Spec K_v → Spec Ô_v` and `η` form a cartesian square over
`Spec Ô_v → B`, `K_v = Ô_v[1/ϖ]` being the generic fibre; by naturality of pullback
(SchemeAndStackFoundations §2.1) `res_v` of the image of `y ∈ nis(F)` is the pullback to `Spec K_v` of
the pullback of `y` along `Spec Ô_v → B`, which is zero by (b). (d) Apply the localization description
over a Dedekind scheme of finite type over `ℤ` (NeronModelsAndSemistableAbelianVarieties §6.16) to `B`
and `A`, with `F ≅ η_*A_K`.
Compare Milne, *Arithmetic Duality Theorems*, II, Lemma 5.5 and (5.5.1), pp. 201–202, for an abelian
scheme over an open subscheme, over number fields and function fields alike, and III, Proposition 9.2,
pp. 295–296, over curves over finite fields; over number rings and for abelian
varieties, NeronModelsAndSemistableAbelianVarieties §6.4b gives the description through connected Néron
models. Locator: OAI26lib,
FunctionFieldBSD/TateShafarevich/Nis.lean (exists_cres_section, arc_vanishes, nis, nis_sha, sha_lift,
sha_equiv_nis).

The formal library proves (b) through a coefficient field and base change to a strictly henselian ring,
and the existence half of (d) through continuity of cohomology along a tower of models of `Spec Ô_v`,
lifting the valuation to a smooth model by the lifting of valuation-ring points of
ResolutionInPositiveCharacteristic §9.3(b), given the resolution statement (R₀)
(DivisorClassesOnSurfacesOverFiniteFields §10.6), and a vanishing Leray edge (TateShafarevich/Approx.lean,
Cont.lean, HenselCompare.lean, Low.lean). The localization description replaces that use of (R₀).

*Needs:* §§1.1 and 1.2; SchemeAndStackFoundations §§2.1 and 2.27; NeronModelsAndSemistableAbelianVarieties
§6.16; Mathlib `Algebra.FormallySmooth.exists_kerProj_comp_eq_id`, `HenselianLocalRing`.

**Checks.**

- The identification hypothesis in (d) is needed. For `F = 𝔾_(m,B)` and `u` the map of units of the
  Conventions' Check, `nis(𝔾_(m,B)) = H¹(B, 𝔾_m) = Pic B`, since `H¹(Spec κ(v), i_v⁻¹𝔾_m)` is
  `H¹(Spec O^h_v, 𝔾_m) = Pic O^h_v = 0` by the henselian cohomology used in (b), while `Ш(𝔾_m/K) = 0`;
  `Pic B` is not zero, its degree map to `ℤ` being nonzero, so `nis(F) → Ш` is not injective.
- For `F = η_*𝔾_(m,K)`, (d) gives `H¹(B, η_*𝔾_m) ↪ H¹(Spec K, 𝔾_m) = 0`, so `H¹(B, η_*𝔾_m) = 0`,
  in agreement with the divisor sequence `0 → 𝔾_m → η_*𝔾_m → ⊕_v (i_v)_*ℤ → 0` on the regular curve
  `B`, whose `H¹` terms give `Pic B` as the cokernel of `K^× → ⊕_v ℤ`.

### 2.2 Sheaves supported at closed points

Let `X` be a noetherian scheme and `F` a sheaf on `X_ét` whose stalk vanishes at every geometric point
whose image is not a closed point. Prove: `F ≅ ⊕_v (i_v)_*(i_v⁻¹F)` over the closed points
`i_v : Spec κ(v) → X`, `Hⁿ(X, F) ≅ ⊕_v Hⁿ(Spec κ(v), i_v⁻¹F)` with pullback along `i_v` the projection,
and hence a class of `Hⁿ(X, F)` whose pullback to every `Spec κ(v)` vanishes is zero.

Route. The support of a section of `F` over a quasi-compact étale `U → X` is closed and consists of
points over closed points, which are closed in `U` because étale maps are quasi-finite; a closed subset
of a noetherian space all of whose points are closed is finite. So the canonical map
`F → ∏_v (i_v)_*(i_v⁻¹F)` lands in the direct sum and is an isomorphism on stalks. Cohomology commutes
with the direct sum, a filtered colimit of finite sums (SchemeAndStackFoundations §2.5,
`cohomology_filtered_colimits`), and `(i_v)_*` is exact with no higher direct images
(SchemeAndStackFoundations §2.11, `finite_pushforward_exact`), so `Hⁿ(X, (i_v)_*G) = Hⁿ(Spec κ(v), G)`;
`i_w⁻¹(i_v)_*G = 0` for `w ≠ v`. Locator: OAI26lib, FunctionFieldBSD/TateShafarevich/PointSupport.lean
(detect), whose own route exhausts `F` by subsheaves supported on finite sets of closed points and passes
to the union by continuity.

*Needs:* SchemeAndStackFoundations §§2.5 and 2.11.

**Checks.**

- For `F = (i_v)_*M` with `M` a sheaf on `Spec κ(v)`, `H¹(X, F) = H¹(Spec κ(v), M)` and the pullback to
  `κ(v)` is the identity; for `M = ℤ/n` on a finite field this group is `ℤ/n`.
- `F = 0` gives the zero group.

### 2.3 The companion statements: torsion, windows and transfer

Let `B` be a base. Prove the three statements that the formal library records with the minimal
statement:

- (a) for every commutative group scheme `A` of finite type over `K`, `Ш(A/K)` is torsion (1.2(d));
- (b) for a window `U` of `B` and an abelian scheme `G` over `U` (smooth, proper, with geometrically
  connected fibres) with generic fibre `A`, the map `H¹(U, G_U) → H¹(Spec K, A_K)` is injective with
  image the classes trivial over `K_v` for every place `v` of `U`; hence `Ш(A/K)` is isomorphic to the
  subgroup of `H¹(U, G_U)` of classes trivial over `K_v` at the finitely many places outside `U`;
- (c) for a cover of bases `B′ → B` (1.1(c)), a commutative group scheme `A′` of finite type over `K′`
  and its Weil restriction `R` to `K`, when it exists as a group scheme of finite type, `Ш(R/K) ≅ Ш(A′/K′)`.

Route. (b) For an étale `V → U`, every `K`-morphism `V_K → A` extends uniquely to `V → G`, by the
valuative criterion for the proper `G` over the regular one-dimensional `V` (Mathlib
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`), so the map from `G_U` to `A_K` over the generic point
identifies `G_U` with the direct image of `A_K`. The localization description of
NeronModelsAndSemistableAbelianVarieties §6.16, applied to `U`, gives the injectivity and identifies
the classes trivial at every `Spec κ(v)`, `v ∈ U`, with those trivial over every `K_v`, `v ∈ U` (compare
Milne, *Arithmetic Duality Theorems*, II, Lemma 5.5 and (5.5.1), pp. 201–202, for an abelian scheme over
an open subscheme, with henselian local fields, and I, Remark 3.10, p. 47, for their completions). Every
class is trivial at `Spec κ(v)`: by the henselian cohomology of SchemeAndStackFoundations §2.27 it is
the restriction of a class on `Spec O^h_v`, the class of a torsor under the smooth group `G`
(SchemeAndStackFoundations §§1.15 and 2.3), which is trivial because its closed fibre is trivial by
Lang's theorem for the smooth connected `G_v` over the finite field `κ(v)` (ReductiveGroupsPartII
§RG2.3.7) and a point of the closed fibre of a smooth scheme over a henselian local ring lifts
(SchemeAndStackFoundations §0.14). (c) The sheaf of `R`
on `Spec K` is the direct image of that of `A′` along the finite `Spec K′ → Spec K`, which is exact with
no higher direct images (SchemeAndStackFoundations §2.11), so `H¹(Spec K, R_K) = H¹(Spec K′, A′_(K′))`;
the square of generic points being cartesian and `K_w` separable over `K` (the completion map of the
local ring being regular, SchemeAndStackFoundations §0.31), `K′ ⊗_K K_w` is reduced and is the product
of the `K′_v` over the places `v` of `B′` above `w`, so the local conditions correspond. Locator: OAI26lib,
FunctionFieldBSD/TateShafarevich/Spec.lean (class ShaOpen: torsion, ends, transfer; Window.endKer).

*Needs:* §§1.1, 1.2 and 2.1; SchemeAndStackFoundations §§0.14, 0.31, 1.15, 2.3, 2.11 and 2.27;
NeronModelsAndSemistableAbelianVarieties §6.16; ReductiveGroupsPartII §RG2.3.7;
DivisorClassesOnSurfacesOverFiniteFields §4.2; Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

**Checks.**

- In (b) with `U = B` no place lies outside `U`, so an abelian scheme over the whole of `B` has
  `H¹(B, G_B) ≅ Ш(A/K)`; for `B = ℙ¹_k` and `G = E₀ × B` constant, `E₀` an elliptic curve over `k`, this
  is the value `0` of the Check of DivisorClassesOnSurfacesOverFiniteFields §4.2.

### Examples

- `F = (i_v)_*ℤ/n` for 2.2; `F = η_*𝔾_m` and `F = 𝔾_m` for 2.1.

### Dependencies

2.1 uses 1.1, 1.2, SchemeAndStackFoundations §§2.1 and 2.27 (the cohomology of henselian local rings
with arbitrary coefficients) and NeronModelsAndSemistableAbelianVarieties §6.16 (the localization
description over a Dedekind scheme of finite type over `ℤ`). 2.2 uses SchemeAndStackFoundations §§2.5
and 2.11. 2.3 uses 1.1, 1.2, 2.1, SchemeAndStackFoundations §§0.14, 0.31, 1.15, 2.3, 2.11 and 2.27,
NeronModelsAndSemistableAbelianVarieties §6.16 and ReductiveGroupsPartII §RG2.3.7, and
DivisorClassesOnSurfacesOverFiniteFields §4.2 in a Check.

## Layer 3: Strict localisations and the relative Picard sheaf

### 3.1 Morphisms inducing isomorphisms of strict localisations

A scheme `T` is *strictly local at* a point `t` if every étale morphism to `T` with a point over `t`
has a section through that point. A morphism `g : X → Y` *induces isomorphisms of strict localisations*
if for every `T` strictly local at `t`, every morphism `T → Y` and every lift to `X` of a morphism to `T`
from the spectrum of a field with image `t`, there is exactly one morphism `T → X` over `Y` extending
it. Prove:

- (a) étale morphisms, composites and base changes of morphisms of this kind, and the strict
  localisations `Spec O^sh_(X,x̄) → X`, are of this kind; such a `g` induces an isomorphism
  `O^sh_(Y,g(x̄)) → O^sh_(X,x̄)` at every geometric point `x̄` of `X`; every quasi-compact flat
  monomorphism is of this kind, in particular `η : Spec K → B` for a base;
- (b) let `g : X → Y`, with `X` and `Y` locally noetherian, be of this kind. Then `O_(X,x)` and
  `O_(Y,g(x))` have the same dimension, and `X` has regular local rings if `Y` has. If `X` and `Y` are
  irreducible, `a : Spec K′ → X` and `b : Spec L → Y` flat monomorphisms from fields, then `a` is the
  pullback of `b` along `g`. If `Y` is a base, every strict localisation of `X` is a noetherian
  valuation domain. Consequently, for `X` locally noetherian and irreducible, a flat monomorphism
  `a : Spec K′ → X` from a field and a geometric point `x̄` of `X` whose strict henselization
  `O^sh_(X,x̄)` is a noetherian domain, the pullback of `a` along `Spec O^sh_(X,x̄) → X` is
  `Spec Frac O^sh_(X,x̄)`; in particular for `η` and a base;
- (c) for a quasi-compact quasi-separated `f : X → S` and a sheaf `F` on `X_ét`, the stalk of `R^q f_*F`
  at a geometric point `s̄` of `S` is `H^q(X ×_S Spec O^sh_(S,s̄), F)`; consequently the base-change maps
  `i⁻¹R^q f_*F → R^q f′_*(j⁻¹F)` of a cartesian square with `i : S′ → S` of this kind are isomorphisms,
  and for `i` étale this holds for every `f`;
- (d) for a commutative group scheme `A` over a locally noetherian `S`, `s : X → S` and `f : Y → X` of
  this kind, the map from `A_s` to `A_(s∘f)` over `f` (1.2(c)) identifies `f⁻¹A_s` with `A_(s∘f)`;
  for `A = 𝔾_m`, the canonical map from `𝔾_(m,X)` to `𝔾_(m,Y)` over `f` identifies `f⁻¹𝔾_(m,X)` with
  `𝔾_(m,Y)`.

Route. (a) For an étale `Z → Y` and `T → Y` with `T` strictly local at `t`, the base change `Z_T → T`
is étale with a point over `t`, so it has a section through that point; two sections agreeing at that
point agree on an open neighbourhood of it, `Z_T → T` being unramified, hence everywhere, every point of
`T` specialising to `t`. The strict localisation is a limit of étale neighbourhoods and its source is
strictly local (Tau Ceti `TauCeti.StrictHenselization.isStrictlyHenselianLocalRing_algebra`,
`CommRingCat.existsUnique_lift_localClosedPoint`); composites and base changes are formal. For
`Z → Y` a quasi-compact flat monomorphism and `T → Y` landing in its image, the base change is a
surjective quasi-compact flat monomorphism, an isomorphism (Mathlib
`AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`), so `T → Y` factors uniquely through `Z`; a scheme
strictly local at `t` consists of generisations of `t`, and images of flat morphisms are stable under
generisation. (b) `O → O^sh` is faithfully flat and carries the maximal ideal onto the maximal ideal
(Tau Ceti `TauCeti.StrictHenselization.maximalIdeal_eq_map`), so dimension and regularity transfer
(Tau Ceti `TauCeti.StrictHenselization.isRegularLocalRing`); a flat monomorphism from a field is a
generic point, and two quasi-compact flat monomorphisms into `X` with the same image factor through each
other by (a). Over a base the strict henselization of a discrete valuation ring is a discrete valuation
ring (Tau Ceti `TauCeti.StrictHenselization.isDiscreteValuationRing_algebra`) and that of `K` is a
separable closure. The last clause is the clause before it for `g` the strict localisation
`Spec O^sh_(X,x̄) → X`, of this kind by (a), whose source is noetherian and irreducible, `b` the given
`a`, and the flat monomorphism `Spec Frac O^sh_(X,x̄) → Spec O^sh_(X,x̄)` from a field; at a place `v` of a
base it reads `O^sh_v ⊗_(O_v) K = O^sh_v[1/ϖ] = Frac O^sh_v`. (c) The stalk formula is Stacks,
Theorem 59.53.1 (Tag 03Q9), here from SchemeAndStackFoundations §2.1 (`higherDirectImage_iso_sheafify`)
and §2.15 (`etale_cohomology_limits`), `X ×_S Spec O^sh` being the limit of the quasi-compact
quasi-separated `X ×_S U` over affine étale neighbourhoods `U`; the base change map at a geometric point
of `S′` compares two such groups along the isomorphism of strict localisations of (a). (d) On stalks the
map is `A(O^sh_(X,f(ȳ))) → A(O^sh_(Y,ȳ))` (1.2(a)), induced by the isomorphism of (a). Locator: OAI26lib,
FunctionFieldBSD/TateShafarevich/Strict.lean (exists_lift_flat_mono, pb_flat_mono, dim_Os_strict,
regular_strict, pb_generic_strict, val_strict, pb_frac) and Surface.lean (strict_flat_mono); the formal
library takes (c) as its class EtLocalBC.

*Needs:* §§1.1 and 1.2; SchemeAndStackFoundations §§2.1 and 2.15; Mathlib
`AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`; Tau Ceti
`TauCeti.StrictHenselization.isStrictlyHenselianLocalRing_algebra`,
`CommRingCat.existsUnique_lift_localClosedPoint`, `TauCeti.StrictHenselization.maximalIdeal_eq_map`,
`TauCeti.StrictHenselization.isRegularLocalRing`,
`TauCeti.StrictHenselization.isDiscreteValuationRing_algebra`.

**Checks.**

- A closed immersion `Spec κ(v) → B` is not of this kind: at the closed geometric point the strict
  henselizations are a separable closure of `κ(v)` and the discrete valuation ring `O^sh_v`.
- The absolute Frobenius of `B` induces an equivalence of étale sites but is not of this kind: on strict
  henselizations at a closed point it is the `p`-th power map of `O^sh_v`, which is not onto, `ϖ` not
  being a `p`-th power. So "an equivalence of étale sites" is a different, weaker notion.
- The domain hypothesis in the last clause of (b) is needed: for the nodal cubic `y² = x²(x + 1)` over
  `k` of characteristic not two, irreducible, and the geometric point at the node, `O^sh` has the two
  minimal primes of the branches `y = ±x√(x + 1)`, and the pullback of the generic point is the spectrum
  of a product of two fields, not of a field.
- For `f : ℙ¹ × S → S` the stalk formula of (c) gives `Pic(ℙ¹ over O^sh_(S,s̄)) = ℤ` at every geometric
  point, the Picard group of a local ring being zero, so `R¹f_*𝔾_m` is the constant sheaf `ℤ`, generated
  by the class of `O(1)`, and so is `R¹f′_*𝔾_(m,X′)` for every base change `f′ : X′ = ℙ¹ × S′ → S′`;
  pullback of line bundles, the map `res` of 3.2, therefore identifies `i⁻¹R¹f_*𝔾_m` with
  `R¹f′_*𝔾_(m,X′)` for every `i : S′ → S`. This is not the base change map of (c), whose target is
  `R¹f′_*(j⁻¹𝔾_(m,X))`: for `S` a base and `i` the inclusion of a closed point, the stalks of
  `j⁻¹𝔾_(m,X)` are the units of strict henselizations of the surface `X`, each of dimension one more
  than the corresponding one of the curve `X′`.

### 3.2 The relative Picard sheaf of a pointed morphism

For `f : X → S` let `R(f) = R¹f_*𝔾_m`, a sheaf on the small étale site of `S` (the fppf relative Picard
sheaf of AlgebraicModuliForArithmeticGeometry §7.6.1 lives on the big fppf site and is not used here),
and let `edge_f : Pic X → H⁰(S, R(f))` be the Leray edge map (SchemeAndStackFoundations §2.2) read through `Pic X ≅ H¹(X, 𝔾_m)`. A commutative square `f ∘ j = i ∘ g`
with `j : Y → X`, `g : Y → T`, `i : T → S` gives the base-change map `res` from `R(f)` to `R(g)` over
`i`. Call `f` *pointed* if it has a section and the canonical map `𝔾_(m,S) → f_*𝔾_(m,X)` is an
isomorphism. Prove:

- (a) `res` satisfies `res(edge_f(x)) = edge_g(j^*x)` in the stalk of `R(g)` at every geometric point of
  `T`, and is compatible with composing squares;
- (b) for a cartesian square with `f` quasi-compact and quasi-separated and `i` inducing isomorphisms of
  strict localisations: if `f` is pointed, so is `g`, and `res` identifies `i⁻¹R(f)` with `R(g)`;
- (c) if `f` is pointed, `edge_f` is onto and there is an injective homomorphism
  `H¹(S, R(f)) → br X`;
- (d) if `f` is pointed and `H¹(S, 𝔾_m) = 0`, `edge_f` is bijective;
- (e) for a commutative square with `g` pointed and `j^* : Pic X → Pic Y` onto, the map
  `H⁰(S, R(f)) → H⁰(T, R(g))` induced by `res` is onto.

Route. (a) Naturality of the Leray spectral sequence (SchemeAndStackFoundations §2.2) and of `hilbert90`.
(b) The section base-changes; `f_*` and `R¹f_*` commute with the base change by 3.1(c), and the maps of
units over `i` and over `j`, which is of the same kind by 3.1(a), identify inverse images by 3.1(d).
(c) Apply the split low-degree Leray sequence (SchemeAndStackFoundations §2.26) to `f`, `A = 𝔾_(m,X)`,
`B = 𝔾_(m,S)` with the isomorphism `B ≅ f_*A` and the
retraction given by pullback of units along the section `s`: the composite of the map of units from
`𝔾_(m,S)` to `𝔾_(m,X)` over `f` and the map of units from `𝔾_(m,X)` to `𝔾_(m,S)` over `s` is the identity,
`f ∘ s` being the identity. (d) The kernel of `edge_f` is the image of
`H¹(S, f_*𝔾_m) = H¹(S, 𝔾_m) = 0`, by the five-term sequence of the Leray spectral sequence
(SchemeAndStackFoundations §2.2), whose exactness SchemeAndStackFoundations §2.26 recalls from Tau Ceti
(`CategoryTheory.Sheaf.H.exact_lerayEdge_one_lerayFiveTermMap`). (e) By (a) the composite of the map on `H⁰` with
`edge_f` is `edge_g ∘ j^*`, which is onto by (c) for `g` and the hypothesis. This is the step of the
Leray argument of Tate and Artin for `𝔾_m` on a fibred surface with a section (Tate, Séminaire Bourbaki
306, §3, Theorem 3.1, p. 424, and the remark after it, p. 425); compare AlgebraicModuliForArithmeticGeometry
§7.6.1a (`sectionPicardSplit`, the split sequence on points in the fppf topology) and ComplexComparisonPartII
§C3.2d.4 (the five-term sequence with zero boundary given a section), neither of which states the
embedding of `H¹(S, R¹f_*𝔾_m)`. Locator: OAI26lib, FunctionFieldBSD/TateShafarevich/RelPic.lean (R, edge,
res, res_edge, res_comp, Pointed, isPull_unitsMap, Pointed.bc, isPull_res, Pointed.low,
Pointed.edge_bijective, surj_zero) and Low.lean.

*Needs:* §3.1; SchemeAndStackFoundations §§2.1, 2.2, 2.11 and 2.26; Tau Ceti
`CategoryTheory.Sheaf.H.exact_lerayEdge_one_lerayFiveTermMap`.

**Checks.**

- `f = id_S` is pointed, `R(f) = 0` (`R¹id_* = 0`), and (c) embeds `0`.
- For `f : ℙ¹_k → Spec k` over a field, `f` is pointed, the stalk of `R(f)` at `Spec k^s` is
  `Pic ℙ¹_(k^s) = ℤ` with trivial action, `H⁰(Spec k, R(f)) = ℤ` and `edge_f : Pic ℙ¹_k = ℤ → ℤ` is
  bijective, as (d) predicts from `H¹(Spec k, 𝔾_m) = 0`; `H¹(Spec k, R(f)) = Hom_cont(G_k, ℤ) = 0`.
- The section is needed in (c): for the conic `X = {x² + y² + z² = 0}` over `ℝ`, which has no real
  point, `Pic X = ℤ` is generated by `O(1)`, of degree two, while `H⁰(Spec ℝ, R(f)) = Pic(ℙ¹_ℂ)^G = ℤ` is
  generated by a class of degree one, so `edge_f` has image `2ℤ` and is not onto.

### 3.3 The strict test

Let `f : S → T` be quasi-compact and quasi-separated, `F` a sheaf on `S_ét`, `G` a sheaf on `T_ét` and
`u : G → f_*F` a map. For a geometric point `x̄` of `T`, `f_x̄ : S_x̄ → Spec O^sh_(T,x̄)` denotes the base
change of `f`. Prove:

- (a) the stalk of `u` at `x̄` is the map `G_x̄ → H⁰(S_x̄, F|S_x̄)` obtained by pulling `u` back to the
  strict localisation and taking sections (3.1(c) with `q = 0`); call this map the strict test of `u`
  at `x̄`;
- (b) if `u = w ∘ d` with `d : G → P` and `w : P → f_*F` an isomorphism, and the stalk map of (a) is onto
  (bijective) at `x̄`, then `d` is onto (bijective) on stalks at `x̄`;
- (c) if the stalk map of (a) is bijective at every geometric point of `T`, `u` is an isomorphism.

Route. (a) is 3.1(c) in degree zero, the sections of a sheaf over a strictly henselian local scheme being
its stalk at the closed point (Tau Ceti `CommRingCat.smallEtalePushforwardLocalClosedPointStalkIso`).
(b) is (a) with `w_x̄` bijective. (c) A map of sheaves bijective on all stalks is an isomorphism (Mathlib
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`). Locator: OAI26lib,
FunctionFieldBSD/TateShafarevich/StrictPush.lean (StrictTest, StrictTest.stalk, isPush_of_strictTest).

*Needs:* §3.1; Tau Ceti `CommRingCat.smallEtalePushforwardLocalClosedPointStalkIso`; Mathlib
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`.

**Checks.**

- For `f = id`, `S_x̄ = Spec O^sh` and the test at `x̄` is the stalk map `G_x̄ → F_x̄` itself.

### 3.4 Pointed regular fibred surfaces

Let `B` be a base. Prove:

- (a) let `f : X → B` be proper and flat, `Y → X` the base change of `η` with `g : Y → Spec K` smooth and
  geometrically connected, and `s` a section of `f`. Then `f` is pointed;
- (b) let `f : X → B` be proper with `X` locally noetherian with regular local rings, and `Y → X` the
  base change of `η` with `g : Y → Spec K` pointed; flatness of `f`, a section and smoothness of `g` are
  not asked. Then the map `R(f) → η_*R(g)` adjoint to `res` is onto on stalks at every geometric point
  of `B`.

Route. (a) By 3.3(c) it suffices that `Γ(X′, O) = O^sh` for `X′ = X ×_B S′`, `S′ = Spec O^sh_(B,x̄)`. The
generic fibre `Y′` of `X′`, over `T = Spec Frac O^sh` (the pullback of `η` along `S′ → B`, by the last
clause of 3.1(b)), is proper, smooth and geometrically connected, so
`Γ(Y′, O) = Frac O^sh` (AlgebraicModuliForArithmeticGeometry §7.2, `universal_functions`); `X′ → S′` is
flat and `T → S′` schematically dominant, `O^sh` being a domain, so `Γ(X′, O) → Γ(Y′, O)` is injective;
a function on `X′` is then a constant `c ∈ Frac O^sh`, and its pullback along the section shows
`c ∈ O^sh`. (b) By 3.3(a), 3.1(c) and 3.2(b), at `x̄` the stalk map is
`H⁰(S′, R(f′)) → H⁰(T′, R(g′))` for the base changes `f′ : X′ → S′` and `g′ : Y′ → T′`, with `g′` pointed
by 3.2(b) (`T′ → Spec K` is the base change of the strict localisation `S′ → B`, hence of the kind of
3.1 by 3.1(a), and `T′ = Spec Frac O^sh` by the last clause of 3.1(b)); `X′` has regular local rings by
3.1(b), hence factorial ones (PurityForFlatCohomology §7.4), and `Y′ → X′` is a quasi-compact flat
monomorphism from a noetherian scheme, so `Pic X′ → Pic Y′` is onto by the surjectivity of Pic along
flat monomorphisms (SchemeAndStackFoundations §3.9); 3.2(e) concludes. Locator: OAI26lib, FunctionFieldBSD/TateShafarevich/Surface.lean (pointed_surface,
res_strictTest).

*Needs:* §§3.1, 3.2 and 3.3; AlgebraicModuliForArithmeticGeometry §7.2; PurityForFlatCohomology §7.4;
SchemeAndStackFoundations §3.9.

**Checks.**

- For the constant family `X = C₀ ×_k B`, `C₀` a smooth projective geometrically connected curve over
  `k` with a rational point, (a) applies, and the stalk of `R(f)` at the closed geometric point over `v`
  is `Pic(C₀ ×_k O^sh_v)`, which maps onto `Pic(C₀ ×_k Frac O^sh_v)` as (b) asserts.

### 3.5 Retracts through the relative Picard sheaf over a field

Prove:

- (a) let `f : X → S` be pointed, quasi-compact and quasi-separated, `x̄` a geometric point of `S` and
  `f′ : Y → Spec O^sh_(S,x̄)` the base change. There is an additive isomorphism `φ` from the stalk of
  `R(f)` at `x̄` to `Pic Y` such that `φ(γ·a) = j^*φ(a)` for every endomorphism `γ` of the geometric point
  `x̄` and every endomorphism `j` of `Y` over the induced endomorphism of `Spec O^sh_(S,x̄)` commuting with
  `Y → X`;
- (b) for a field `k`, a separated `k`-scheme `C` of finite type, a commutative group scheme `A` over
  `k` and `n ∈ ℕ`, say that `(C, A, n)` is a *Jacobian witness* if for every field `K′`, every ring map
  `i : k → K′` and `C′ = C ×_k K′` there are additive maps `a : A(K′) → Pic C′` and `b : Pic C′ → A(K′)`
  with `a(σx) = σ^*a(x)` and `b(σ^*L) = σb(L)` for every ring endomorphism `σ` of `K′` with `σ ∘ i = i`
  (`σ^*` the pullback along the base change of `Spec σ`, `σx` the transport of points), and
  `b(a(x)) = n·x`. This is the conclusion of the Jacobian retracts of
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a), with `b` replaced by `−b` when the integer
  there is negative;
- (c) if `C → Spec k` is pointed and `(C, A, n)` is a Jacobian witness, there are maps of sheaves
  `a : A_k → R(C → Spec k)` and `b : R(C → Spec k) → A_k` on `Spec k` with `b ∘ a = n`.

Route. (a) `Spec O^sh_(S,x̄)` is strictly local, so `H¹(Spec O^sh, 𝔾_m) = 0` (Tau Ceti
`CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ`) and `edge_(f′)` is bijective by
3.2(b) and 3.2(d); by 3.2(b) the stalk of `R(f)` at `x̄` is that of `R(f′)` at the closed point, which is
`H⁰(Spec O^sh, R(f′))` (Tau Ceti `CommRingCat.localClosedPointSheafFiberIso`); endomorphisms act through
`res` (3.2(a)). Pointedness enters this route only through 3.2(b) and 3.2(d): the isomorphism of (a)
exists for every quasi-compact quasi-separated `f`, since 3.1(c) with `q = 1`, and 3.1(d) for the base
change `Y → X` of the strict localisation, give the stalk of `R(f)` at `x̄` as `H¹(Y, 𝔾_m) = Pic Y`,
compatibly with `γ` and `j`. (c) The strict localisation of `Spec k` at the geometric point given by an
algebraic closure is `Spec k^s`; (a) and the witness at `K′ = k^s` give `Gal(k^s/k)`-equivariant maps between the
stalks `A(k^s)` (1.2(a)) and `Pic C_(k^s)` with composite `n`, and equivariant maps of stalks are maps of
sheaves on `Spec k` (SchemeAndStackFoundations §2.15, `etale_galois_comparison`). (c) uses the witness
only at `K′ = k^s` and for automorphisms of `k^s` over `k`; the definition keeps the quantification over
every field and every endomorphism of the formal library's `Witness` and of
DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a), so that the conclusion of that section is a
witness as it stands. Locator: OAI26lib,
FunctionFieldBSD/TateShafarevich/Retract.lean (strict_stalk, Witness, Witness.retract).

*Needs:* §§1.2, 3.1 and 3.2; SchemeAndStackFoundations §2.15; JacobianChallenge §D.8 (the Jacobian of
the second Check); Tau Ceti `CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ`,
`CommRingCat.localClosedPointSheafFiberIso`.

**Checks.**

- `(C, 0, n)` is a Jacobian witness for every `C` and `n`, with `a = b = 0`.
- For `C` a smooth projective geometrically connected curve with a rational point `c` and `A` its
  Jacobian (JacobianChallenge §D.8), `(C, A, 1)` is a Jacobian witness: `a` sends a point to its class
  in `Pic⁰ ⊂ Pic`, `b` sends `L` to `L − deg(L)·c`, and `b ∘ a = 1`.
- `σ` ranges over endomorphisms, not only automorphisms: for `K′ = k(t)` and `σ : t ↦ t²` the
  equivariance is still asked, and it holds in the Jacobian case because pullback and transport commute
  with the degree splitting.

### Examples

- `f = id_S`; `ℙ¹_k → Spec k`; the constant family `C₀ ×_k B → B`; the real conic as a non-pointed
  morphism.

### Dependencies

3.1 uses 1.1, 1.2, SchemeAndStackFoundations §§2.1 and 2.15 and Tau Ceti's strict henselizations. 3.2
uses 3.1, SchemeAndStackFoundations §§2.1, 2.2, 2.11 and 2.26 (the split low-degree Leray sequence) and
Tau Ceti's five-term exactness.
3.3 uses 3.1. 3.4 uses 3.1–3.3, AlgebraicModuliForArithmeticGeometry §7.2, PurityForFlatCohomology §7.4
and SchemeAndStackFoundations §3.9 (surjectivity of Pic along flat monomorphisms). 3.5 uses 1.2, 3.1, 3.2
and SchemeAndStackFoundations §2.15, and JacobianChallenge §D.8 in a Check.

## Layer 4: The ℓ-primary lift to Ш

### 4.1 The lift

Let `B` be a base, `A` a commutative group scheme of finite type over `K`, `P` a sheaf on `Spec K` with
maps `i : A_K → P` and `j : P → A_K` such that `j ∘ i = n`, `P′` a sheaf on `B` with a map `w` from `P′` to
`P` over `η` that identifies `P′` with `η_*P`, `F` a sheaf on `B` and `d : F → P′` onto on stalks such
that `w ∘ d` identifies `η⁻¹F` with `P`, and `ℓ ≠ 0` a natural number, not necessarily prime, with
`gcd(n, ℓ) = 1` and `H¹(B, F)[ℓ^∞]` finite. Prove that `Ш(A/K)[ℓ^∞]` is finite.

Route. Let `x ∈ Ш(A/K)[ℓ^∞]`. By 2.1(d) for the counit `η⁻¹η_*A_K → A_K`, `x` is the image of some
`y ∈ nis(η_*A_K)`, which is `ℓ`-primary since that map is injective on `H¹`. As `w` identifies `P′` with
`η_*P`, `i` composed with the counit equals `w` composed with a map `e : η_*A_K → P′`. The kernel `E` of
`d` has zero stalks at the geometric points over the generic point, where `w ∘ d` is bijective, and
`0 → E → F → P′ → 0` is exact. `e(y)` lies in `nis(P′)` and is `ℓ`-primary; its boundary in `H²(B, E)`
vanishes at every closed point, hence is zero by 2.2, so `e(y) = d(z)`. `H¹(B, E)` is torsion: by 2.2 it
is `⊕_v H¹(Spec κ(v), i_v⁻¹E)`, and each summand is continuous cohomology of the profinite group
`Gal(κ(v)^s/κ(v))` in positive degree (SchemeAndStackFoundations §2.15, `etale_galois_comparison`), which
is torsion (Stacks, Lemma 59.57.6, Tag 0DV3); this is the case of bound `0` of the torsion of cohomology
above the non-torsion locus (SchemeAndStackFoundations §2.28), the form in which the formal library takes
it as a class. So `z` has finite order, and its `ℓ`-primary
component `z′` in the cyclic group it generates also maps to `e(y)`. Then `j(w(d(z′))) = j(i(x)) = n·x`,
and `x ↦ z′` is injective on `Ш(A/K)[ℓ^∞]` because `n` is prime to `ℓ`; so `Ш(A/K)[ℓ^∞]` injects into
the finite set `H¹(B, F)[ℓ^∞]`. Locator: OAI26lib, FunctionFieldBSD/TateShafarevich/Lift.lean
(finite_primary_injective, finite_sha_primary).

*Needs:* §§1.1, 1.2, 2.1 and 2.2; SchemeAndStackFoundations §§2.1 and 2.15; Mathlib
`CommGroup.primaryComponent`.

**Checks.**

- `n = 0` forces `ℓ = 1`, and `Ш(A/K)[1^∞] = 0` is finite: the statement is empty there.
- For `P = A_K`, `i = j = id`, `n = 1`, `F = P′ = η_*A_K` and `d = id`, the hypothesis is finiteness of
  `H¹(B, η_*A_K)[ℓ^∞]`, which contains `Ш(A/K)[ℓ^∞]` by 2.1(d).

### 4.2 The ℓ-primary implication for fibred surfaces

Let `B` be a base, `A` a commutative group scheme of finite type over `K`, `C` a smooth projective
geometrically connected curve over `K` with a `K`-point, `g : C → Spec K`, and `f : X → B` proper and flat
with `X` regular and generic fibre `C`. Prove:

- (a) if there are maps of sheaves `a : A_K → R(g)` and `b : R(g) → A_K` on `Spec K` with `b ∘ a = n` for
  some `n ≥ 1`, then for every natural number `ℓ ≥ 1` prime to `n`, `p` included, finiteness of
  `H¹(B, R(f))[ℓ^∞]` implies finiteness of `Ш(A/K)[ℓ^∞]`; in particular finiteness of
  `H²(X, 𝔾_m)[ℓ^∞]` does;
- (b) in particular, under the hypotheses of (a), for every prime `ℓ` not dividing `n`, characteristic
  included, finiteness of `H²(X, 𝔾_m)[ℓ^∞]` implies finiteness of `Ш(A/K)[ℓ^∞]`; for `A` the Jacobian
  of `C` one may take `n = 1`;
- (c) the maps of (a) exist when `(C, A, n)` is a Jacobian witness (3.5(b)), and such an `f` exists for
  every such `C` (DivisorClassesOnSurfacesOverFiniteFields §5.1(a)).

Route. (a) The `K`-point extends to a section of `f`: it spreads out over an open of `B` and extends over
each `O_v` by the valuative criterion (Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`), the
extensions agreeing by separatedness (compare RelativeJacobiansAndIntegralCurveModels §0.2, which states
this for proper models over Dedekind schemes). `η` induces isomorphisms of strict localisations
(3.1(a)), `f` is pointed (3.4(a)) and so is `g` (3.2(b)). `H¹(B, R(f))` embeds in `br X` (3.2(c)). Take
`P = R(g)`, `P′ = η_*R(g)` with the counit, and `d : R(f) → η_*R(g)` the adjunct of `res`; `d` is onto
on stalks (3.4(b)) and `res` identifies `η⁻¹R(f)` with `R(g)` (3.2(b)). 4.1 concludes. (b) is (a) for
prime `ℓ`; for the Jacobian `J` of JacobianChallenge §D.8, whose points over every field `K′ ⊇ K` are
the degree-zero classes of `C_(K′)`, `C` having a `K`-point, the stalk of `R(g)` at `Spec K^s` is
`Pic C_(K^s) = J(K^s) ⊕ ℤ` by 3.5(a), split by the degree at the `K`-point, which gives `a` and `b`
with `b ∘ a = 1` (3.5(c) and its second Check). (c) is 3.5(c) and the cited model. Locator: OAI26lib,
FunctionFieldBSD/TateShafarevich/PrimaryFiniteness.lean (the private lemma finite_primary, which takes
its model instead from the models over a curve of ResolutionInPositiveCharacteristic §9.2(c), given
(R₀)_k of ResolutionInPositiveCharacteristic §8.1).

For `A = J` this is the injective `ℓ`-primary half of the Artin–Grothendieck comparison
`br X ≅ Ш(J/K)` of DivisorClassesOnSurfacesOverFiniteFields §5.1(b) (Tate, Séminaire Bourbaki 306, §3,
Theorem 3.1, p. 424); the route here needs neither the isomorphism nor `A = J`. MotivesAndAlgebraicCycles
§7.2 records the equivalence of finiteness of the Brauer group of the surface and finiteness of `Ш(J/K)`;
(a) is the `ℓ`-primary direction from the Brauer group to `Ш`, for every commutative group scheme with a
retract.

*Needs:* §§3.1, 3.2, 3.4, 3.5 and 4.1; DivisorClassesOnSurfacesOverFiniteFields §5.1; JacobianChallenge
§D.8; Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

**Checks.**

- For the constant family `X = E₀ × ℙ¹` over `B = ℙ¹_k`, `E₀` an elliptic curve over `k` and
  `A = E₀ ⊗ K` its own Jacobian, `n = 1`: `br X = Br(E₀) = 0`
  (DivisorClassesOnSurfacesOverFiniteFields §5.1, Checks), so `H¹(B, R(f)) = 0`, and the route of (a),
  which injects `Ш(A/K)[ℓ^∞]` into `H¹(B, R(f))[ℓ^∞]` (4.1), gives `Ш(A/K)[ℓ^∞] = 0` for every `ℓ`, in
  agreement with `Ш = 0` there.
- `ℓ = p` is allowed: nothing in the route inverts `ℓ` on `B`, the only arithmetic input being
  `gcd(n, ℓ) = 1` in 4.1.

### Examples

- The constant family `E₀ × ℙ¹ → ℙ¹` with `A = E₀ ⊗ K`.

### Dependencies

4.1 uses 1.1, 1.2, 2.1, 2.2 and SchemeAndStackFoundations §§2.1 and 2.15. 4.2 uses 3.1,
3.2, 3.4, 3.5, 4.1, DivisorClassesOnSurfacesOverFiniteFields §5.1 and JacobianChallenge §D.8 (the
Jacobian in (b)).

## Layer 5: Brauer groups of surfaces and the minimal finiteness statement

### 5.1 Finite ℓ-primary Brauer groups from the strong property

Let `k` be a finite field of characteristic `p`, `k̄` an algebraic closure, `Y` a smooth projective
`k`-scheme of Krull dimension at most two, not necessarily connected, and `ℓ ≠ p` a prime. Prove: if
`Y ×_k k̄` is strong at `ℓ` (TwistedBundlesAndHermitianPencils §4.2), then `(br Y)[ℓ^∞]` is finite.

Route. Write `Y_Ω = Y ×_k k̄`, `H²(−, ℤ_ℓ(1)) = lim_n H²(−, μ_(ℓⁿ))` and `φ` for the Frobenius of `k̄`
acting on `Y_Ω`.

- *Restriction is rationally injective.* The Frobenius fibre sequence of GaloisActionOnEtaleCohomology
  §2.7(a) gives
  `0 → H¹(Y_Ω, μ_(ℓⁿ))_φ → H²(Y, μ_(ℓⁿ)) → H²(Y_Ω, μ_(ℓⁿ))^φ → 0`; the groups are finite
  (EtaleCohomologyFoundations §F.3), so the limit sequence is exact. No eigenvalue of `φ` on
  `H¹(Y_Ω, ℚ_ℓ(1))` is `1`, the eigenvalues on `H¹(Y_Ω, ℚ_ℓ)` having weight one
  (DeligneWeightsAndPurity §4.3) and the twist dividing them by `q`; so `ℚ_ℓ ⊗ H²(Y, ℤ_ℓ(1))` injects
  into `H²(Y_Ω, ℚ_ℓ(1))`.
- *Tate in codimension one.* The image `y` in `H²(Y_Ω, ℚ_ℓ(1))` of an arithmetic class is fixed by
  `Gal(k̄/k)`, so, `Y_Ω` being strong at `ℓ`, TwistedBundlesAndHermitianPencils §5.3(a) gives
  `w ∈ ℚ_ℓ ⊗ Pic Y` with `c₁(w) = y` (there `CH¹(Y) = Pic Y`, `Y` being regular). That section's route is
  the fixed-model criterion of TwistedBundlesAndHermitianPencils §4.2, the kernel of `κ_ℚ` of
  TwistedBundlesAndHermitianPencils §1.3 and a norm from a finite extension of `k`; the formal library
  descends instead by averaging over Galois translates, which is the rational descent of Picard groups
  of GaloisActionOnEtaleCohomology §2.7(b).
- *Conclusion.* By injectivity the arithmetic class is `c₁(w)`, so `ℚ_ℓ ⊗ Pic Y → ℚ_ℓ ⊗ H²(Y, ℤ_ℓ(1))`
  is onto, and the finiteness of `ℓ`-primary Brauer groups from arithmetic surjectivity
  (MotivesAndAlgebraicCycles §7.28) concludes.

The same conclusion, for all of `H²(Y, 𝔾_m)`, follows from the Tate statement of
TwistedBundlesAndHermitianPencils §5.3(a) with DivisorClassesOnSurfacesOverFiniteFields §§1.2(a) and 2.2.
Locator: OAI26lib, FunctionFieldBSD/KummerCohomology/SurfaceBr.lean (class SurfaceBr),
with its term in KummerCohomology/FinishSurfaceProof.lean and the five class inputs of
KummerCohomology/FiniteField.lean: the library's strong statement (Assembly/TateSurface.lean), weights in
degree one (KummerCohomology/HOne.lean), the Hochschild–Serre class of EtaleCohomology/HS.lean, descent
(KummerCohomology/Descent.lean) and finiteness of cohomology with finite coefficients. Compare OAI26TCD,
Lemma 13.1, p. 62.

*Needs:* TwistedBundlesAndHermitianPencils §§4.2 and 5.3; DeligneWeightsAndPurity §4.3;
EtaleCohomologyFoundations §F.3; GaloisActionOnEtaleCohomology §2.7; MotivesAndAlgebraicCycles §7.28.

**Checks.**

- For `Y` empty (Krull dimension `⊥ ≤ 2`) or `Y = Spec k`, `H²(Y, 𝔾_m) = 0`; for `Y = ℙ²_k`,
  `br Y = Br(k) = 0`; in each case `T_ℓ H²(Y_Ω, 𝔾_m) = 0`, so `Y_Ω` is strong at every `ℓ` and the
  statement holds with value `0`.
- The arithmetic group is the right target of the step through TwistedBundlesAndHermitianPencils
  §5.3(a): the Galois invariants of `H²(Y_Ω, ℚ_ℓ(1))` for the non-split quadric of
  TwistedBundlesAndHermitianPencils §5.3 are spanned by the hyperplane class, which comes from `Pic Y`,
  although neither ruling does.

### 5.2 The minimal finiteness statement

Let `p` be a prime and assume Strong(p). Prove:

- (a) for a base `B` over a finite field `k` of characteristic `p`, a commutative group scheme `A` of
  finite type over `K`, a projective, smooth and geometrically connected `K`-curve `C` with a `K`-point,
  and `n ∈ ℕ` such that `(C, A, n)` is a Jacobian witness, `Ш(A/K)[ℓ^∞]` is finite for every prime `ℓ`
  with `gcd(n, ℓ) = 1` and `ℓ ≠ 0` in `k`, that is, for every prime `ℓ` not dividing `n·p`;
- (b) for a base `B` over a finite field of characteristic `p` and an abelian variety `A` over `K` with a
  Jacobian witness `(C, A, n)` as in (a) and `n ≠ 0`, there is a prime `ℓ ≠ p` with `Ш(A/K)[ℓ^∞]` finite;
- (c) given moreover JR(K) for the function field `K` of every base over a finite field of
  characteristic `p`, the minimal finiteness statement at `p` (1.3) holds.

Route. (a) DivisorClassesOnSurfacesOverFiniteFields §5.1(a) gives `f : X → B` proper and flat with `X`
regular, generic fibre `C` and `X` a smooth projective surface over `k`. Strong(p) makes `X ×_k k̄` strong
at `ℓ`, so `br X[ℓ^∞]` is finite by 5.1, and 4.2(a) with 4.2(c) gives the claim; for `n = 0` no prime
qualifies. (b) A prime `ℓ > n + p` exists; then `ℓ ∤ n` and `ℓ ≠ p`, and (a) applies. (c) `K` is infinite
(1.1(a)), and JR(K) gives each abelian variety over `K` a witness as in (b).

Under Strong(p) the stronger finiteness of all of `Ш(A/K)` for every abelian variety also follows from
TwistedBundlesAndHermitianPencils §5.3(a), DivisorClassesOnSurfacesOverFiniteFields §1.2(a) and
DivisorClassesOnSurfacesOverFiniteFields §5.2, with no use of JR; the route here is the sheaf-level one
of Layers 2–4, which proves the `ℓ`-primary implication of 4.2 for every commutative group scheme with a
retract, with no named input.

Locator: OAI26lib, FunctionFieldBSD/TateShafarevich/PrimaryFiniteness.lean (the private lemma
finite_primary for (a), the instance of MinSha from PicCore.JacobianRetract for (b) and (c);
Base.infinite_K) and Assembly/BirchSwinnertonDyer.lean (MinSha.functionBSD, Mu.SurfaceBr.functionBSD,
PicCore.JacobianRetract.functionBSD). The library's instance takes eleven class inputs, each closed there
by its own term: the resolution statement (R₀) (DivisorClassesOnSurfacesOverFiniteFields §10.6), four
continuity and spreading-out classes (SchemeAndStackFoundations §§0.9 and 2.15), the local base change
class at two universe levels (3.1(c)), the integral base change class (SchemeAndStackFoundations §2.11
for the finite case used here), the torsion class of EtaleCohomology/Rational.lean
(SchemeAndStackFoundations §2.28), the surface Brauer class (5.1, given the library's
strong statement, which Strong(p) replaces) and Jacobian retracts (JR). The library's proof of (a) takes
its model from the models over a curve of ResolutionInPositiveCharacteristic §9.2(c), given (R₀)_k of
ResolutionInPositiveCharacteristic §8.1. No statement here uses (R₀): the
model comes from resolution of excellent surfaces through DivisorClassesOnSurfacesOverFiniteFields
§5.1(a), and 2.1 from the localization description; the library's construction of the Picard functor
behind its Jacobian retracts also uses (R₀). Compare OAI26TCD, Proposition 13.2 and its proof,
pp. 62–63.

*Needs:* §§1.1, 1.3, 3.5, 4.2 and 5.1; DivisorClassesOnSurfacesOverFiniteFields §5.1;
TwistedBundlesAndHermitianPencils §4.2.

**Checks.**

- For `A = 0`, `(C, 0, 1)` is a witness for every pointed `C`, and (b) holds with every prime `ℓ ≠ p`,
  as in 1.3.
- In (a), `n = 0` admits no prime `ℓ` (every prime divides `0`), and the statement is empty; (b) asks
  `n ≠ 0`.
- The choice `ℓ > n + p` in (b): for `n = 6` and `p = 5` the prime `ℓ = 13` serves, and `13 ∤ 30`.

### 5.3 Comparison with the manuscript

The manuscript OAI26TCD proves, in §13.1, that a smooth projective surface over a finite field
satisfying its main theorem at one prime `ℓ ≠ p` has finite Brauer group (Lemma 13.1, p. 62, by a
finiteness theorem it cites), and that `Ш(A/K)` is finite for every abelian variety over a global function
field (Proposition 13.2 and its proof, pp. 62–63): it embeds `A` in the Jacobian `J` of a
complete-intersection curve in the dual, takes a regular projective model of that curve by resolving an
excellent surface, identifies `Ш(J/K)` with the Brauer group of the model through the Artin–Grothendieck
comparison with equal henselian and complete local conditions, and controls `J/A` by the Mordell–Weil
theorem. Against this roadmap:

- (i) 5.2 asserts one prime, existence only, and 5.2(a) every prime `ℓ ∤ n·p`; the manuscript asserts all
  of `Ш(A/K)`, which DivisorClassesOnSurfacesOverFiniteFields §5.2 states;
- (ii) 5.1 concerns the `ℓ`-primary part of `H²(Y, 𝔾_m)` for `ℓ ≠ p` and `Y` of dimension at most two;
  the manuscript all of `Br(Y)`, `p`-part included, which DivisorClassesOnSurfacesOverFiniteFields §2.2
  states;
- (iii) the retract here is a Jacobian witness up to `n` through the Picard groups of all base changes of
  a pointed curve (3.5(b)); the manuscript uses a closed immersion into a Jacobian;
- (iv) no isomorphism `Ш(J/K) ≅ Br(Y)` is used: only the embedding of `H¹(B, R¹f_*𝔾_m)` in `br X`
  (3.2(c)) and the lift of 4.1;
- (v) the model of 5.2(a) is the one the manuscript uses, from resolution of excellent surfaces, through
  DivisorClassesOnSurfacesOverFiniteFields §5.1(a); the formal library takes it instead from the models
  over a curve of ResolutionInPositiveCharacteristic §9.2(c), given (R₀)_k of
  ResolutionInPositiveCharacteristic §8.1;
- (vi) the equality of local conditions is proved here at the level of sheaves on `B` (2.1 with the
  localization description), where the manuscript cites it;
- (vii) a Jacobian witness (3.5(b)) asks for retracts over every field over `K`, and JR is stated for
  every infinite field; the manuscript works over a global function field.

*Needs:* §§2.1, 3.2, 3.5, 4.1, 4.2, 5.1 and 5.2.

### Examples

- `Y = ℙ²_k` and `Y = E₀ × ℙ¹` in 5.1; `A = 0` in 5.2.

### Dependencies

5.1 uses TwistedBundlesAndHermitianPencils §§4.2 and 5.3, DeligneWeightsAndPurity §4.3,
EtaleCohomologyFoundations §F.3, GaloisActionOnEtaleCohomology §2.7 (the Frobenius fibre sequence) and
MotivesAndAlgebraicCycles §7.28 (finite `ℓ`-primary Brauer groups from arithmetic surjectivity). 5.2 uses 1.1, 1.3, 3.5, 4.2, 5.1,
DivisorClassesOnSurfacesOverFiniteFields §5.1 and TwistedBundlesAndHermitianPencils §4.2.
5.3 uses 2.1, 3.2, 3.5, 4.1, 4.2, 5.1 and 5.2.

## Downstream consumers

- DivisorClassesOnSurfacesOverFiniteFields states the conclusion of 5.2(c) as its joint §10.7(b), a
  named input of its §10.8. It does not use this roadmap.
- Roadmaps on Brauer groups of fibred surfaces and on Tate–Shafarevich groups over function fields can
  use 2.1 and the ℓ-primary implication of 4.2.

## Scope and ownership

This roadmap owns the description of `Ш` by classes vanishing at the closed points of the base (Layer 2),
morphisms inducing isomorphisms of strict localisations, the relative Picard sheaf of a pointed morphism,
the strict test, pointed regular fibred surfaces and retracts through the relative Picard sheaf over a
field (Layer 3), the `ℓ`-primary lift and the `ℓ`-primary implication for fibred surfaces (Layer 4),
finiteness of `ℓ`-primary Brauer groups of surfaces from the strong property and the minimal finiteness
statement given Strong(p) and JR (Layer 5). 3.1–3.3 are general étale-cohomological facts about
schemes, under the hypotheses each states (local noetherianity, quasi-compactness and quasi-separation
among them); bases enter them only as particular cases.

Seven general statements on the routes above belong to the subjects of their suppliers and are sections
of those roadmaps: SchemeAndStackFoundations §2.26 (the split low-degree Leray sequence), §2.27 (cohomology
of henselian local rings with arbitrary coefficients), §2.28 (torsion of cohomology above the
non-torsion locus) and §3.9 (surjectivity of Pic along flat monomorphisms);
NeronModelsAndSemistableAbelianVarieties §6.16 (the localization description over a Dedekind scheme of
finite type over `ℤ`); GaloisActionOnEtaleCohomology §2.7 (the Frobenius fibre sequence over a finite
field and rational descent of Picard groups); MotivesAndAlgebraicCycles §7.28 (finite `ℓ`-primary Brauer
groups from arithmetic surjectivity). The one-directional implication "finite `ℓ`-primary Brauer group
of the model implies finite `ℓ`-primary `Ш`" is 4.2 here, not a section of MotivesAndAlgebraicCycles,
because its route uses Layers 2–4.

Stated by other roadmaps and cited above: the Tate–Shafarevich group over all places, its torsion and the
agreement of henselian and complete local conditions for abelian varieties
(DivisorClassesOnSurfacesOverFiniteFields §4.2); bases, completions, restriction data and `Ш(A/K; R)`
(DivisorClassesOnSurfacesOverFiniteFields §10.4); regular models of pointed curves
(DivisorClassesOnSurfacesOverFiniteFields §5.1(a)); the Artin–Grothendieck comparison
(DivisorClassesOnSurfacesOverFiniteFields §5.1(b)); finiteness of `H²(Y, 𝔾_m)` from divisor Tate at one
prime (DivisorClassesOnSurfacesOverFiniteFields §2.2); finiteness of all of `Ш` given SurfaceTate(p)
(DivisorClassesOnSurfacesOverFiniteFields §5.2); the joint and the resolution statement
(DivisorClassesOnSurfacesOverFiniteFields §§10.6 and 10.7); Jacobian retracts, owned by
DivisorClassesOnSurfacesOverFiniteFieldsPartII (§§3.8(a) and 3.9) and taken here as the named
hypothesis JR, this roadmap owning the notion of a Jacobian witness (3.5(b)) and the passage from a
witness to maps of sheaves (3.5(c)); the
strong property and its consequences
(TwistedBundlesAndHermitianPencils §§4.2, 5.2 and 5.3). Already in the library: the five-term
exactness of the Leray sequence (Tau Ceti `CategoryTheory.Sheaf.H.lerayEdge_one_injective`,
`CategoryTheory.Sheaf.H.exact_lerayEdge_one_lerayFiveTermMap`,
`CategoryTheory.Sheaf.H.exact_lerayFiveTermMap_lerayTransgression`,
`CategoryTheory.Sheaf.H.exact_lerayTransgression_lerayEdge_two`), vanishing of higher cohomology over a
strictly henselian local ring (Tau Ceti
`CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ`) and Mathlib's
`ContinuousCohomology.tateShafarevich`, which DivisorClassesOnSurfacesOverFiniteFields §4.2 uses.

This roadmap does not treat the `p`-primary part of `Ш` beyond 4.2, nor the leading-coefficient formula.
The formal library's own constructions behind its classes for local and integral base change,
continuity, torsion, Hochschild–Serre and descent are not stated here: each is replaced above by a cited
theorem.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme.smallEtaleTopology`, `CategoryTheory.Sheaf.H`,
  `AlgebraicGeometry.Scheme.pointSmallEtale`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`
  (stalks at geometric points detect isomorphisms).
- `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` (Morphisms/FlatMono.lean: a flat, quasi-compact,
  surjective monomorphism is an isomorphism).
- `AlgebraicGeometry.IsProper.eq_valuativeCriterion` (ValuativeCriterion.lean).
- `Algebra.FormallySmooth.exists_kerProj_comp_eq_id` (RingTheory/Smooth/AdicCompletion.lean: for `A`
  formally smooth over `R` and a surjection `S → A`, the projection from the adic completion of `S` at the
  kernel has a section).
- `CommGroup.primaryComponent` and its additive form `AddCommGroup.primaryComponent`
  (GroupTheory/Torsion.lean), defined for every natural number.
- `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean),
  through DivisorClassesOnSurfacesOverFiniteFields §4.2.
- `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`, `AdicCompletion`, `IsDiscreteValuationRing`,
  `HenselianLocalRing`.

### From Tau Ceti

- `AlgebraicGeometry.Scheme.GmEtale`, `AlgebraicGeometry.Scheme.restrictSmallEtale`,
  `AlgebraicGeometry.Scheme.Hom.smallEtalePushforward`, `AlgebraicGeometry.Scheme.Hom.smallEtalePullback`,
  `TauCeti.AlgebraicGeometry.LineBundleClass`, `TauCeti.AlgebraicGeometry.AbelianVariety`,
  `TauCeti.AlgebraicGeometry.IsProjective` with `TauCeti.AlgebraicGeometry.IsProjective.isProper`,
  `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`.
- Leray five-term exactness for an adjunction `f⁻¹ ⊣ f_*` of abelian sheaves with `f⁻¹` exact and a
  comparison of constant sheaves: `CategoryTheory.Sheaf.H.lerayEdge_one_injective`,
  `CategoryTheory.Sheaf.H.exact_lerayEdge_one_lerayFiveTermMap`,
  `CategoryTheory.Sheaf.H.exact_lerayFiveTermMap_lerayTransgression`,
  `CategoryTheory.Sheaf.H.exact_lerayTransgression_lerayEdge_two`.
- Strict henselizations and strictly henselian local rings: `TauCeti.StrictHenselization.algebra`,
  `TauCeti.StrictHenselization.isStrictlyHenselianLocalRing_algebra`,
  `TauCeti.StrictHenselization.maximalIdeal_eq_map`, `TauCeti.StrictHenselization.isRegularLocalRing`,
  `TauCeti.StrictHenselization.isDiscreteValuationRing_algebra`,
  `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`, `TauCeti.Henselization.algebra`,
  `CommRingCat.existsUnique_lift_localClosedPoint`, `CommRingCat.localClosedPointSheafFiberIso`,
  `CommRingCat.smallEtalePushforwardLocalClosedPointStalkIso`,
  `CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ` (for a strictly henselian local
  ring `R`, the positive right derived functors of global sections on `(Spec R)_ét` vanish).
- `TauCeti.AlgebraicGeometry.Scheme.galoisStalkMap` (the Galois action on stalks over a field).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

§§1.2(a), 2.2, 4.2, 5.1, 5.2, 10.1, 10.4, 10.6 and 10.7, as stated there: the divisor predicate and its
agreement with Tate in codimension one, finiteness of `H²(Y, 𝔾_m)` from divisor Tate at one prime, `Ш`
over all places, regular models of pointed curves and the Artin–Grothendieck comparison, finiteness of
`Ш` given SurfaceTate(p), projectivity and the other statement-file notions, the resolution statement and
the joints.

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencils

§4.2 (the strong property and its fixed-model criterion), §5.2 (Excl(p) implies Strong(p)) and §5.3(a)
(strong implies Tate in codimension one: for `X₀` smooth projective over a finite field `F` with
`X₀ ×_F F̄` strong at `ℓ ≠ p`, `CH¹(X₀) ⊗ ℚ_ℓ = ℚ_ℓ ⊗ Pic X₀` maps onto the Galois invariants of
`H²(X₀ ×_F F̄, ℚ_ℓ(1))`), as stated there.

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.9, §0.14 (`henselian_smooth_lifting`), §0.31, §1.15 (torsors), §2.1 (pullback and higher direct
images, `higherDirectImage_iso_sheafify`), §2.2 (`leray_spectral_sequence` with its edge maps), §2.3
(torsor classes and `H¹`), §2.5 (`cohomology_filtered_colimits`), §2.11 (`hilbert90`,
`finite_pushforward_exact`), §2.15 (`etale_galois_comparison`, `etale_cohomology_limits`), as stated
there, and:

- §2.26, the split low-degree Leray sequence: for a morphism of sites `f` with exact inverse image and
  an abelian sheaf `A` on its source, it recalls the exactness of the five-term sequence
  `0 → H¹(D, f_*A) → H¹(C, A) → H⁰(D, R¹f_*A) → H²(D, f_*A) → H²(C, A)` from Tau Ceti (above), and states:
  given moreover a morphism of sites `s` with `f ∘ s` the identity, an abelian sheaf `B` on the target
  with `B ≅ f_*A` and a map from `A` to `B` over `s` retracting the map from `B` to `A` over `f`, every
  edge map `H^q(D, f_*A) → H^q(C, A)` is split injective, the edge map `H¹(C, A) → H⁰(D, R¹f_*A)` is onto
  and there is an injective homomorphism `H¹(D, R¹f_*A) → H²(C, A)`. Used in 3.2(c) with `A = 𝔾_m`;
  3.2(d) uses the recalled sequence.
- §2.27, cohomology of henselian local rings with arbitrary coefficients: for a henselian local ring `R`
  with residue field `κ` and `i : Spec κ → Spec R`, restriction `H^q(Spec R, K) → H^q(Spec κ, i⁻¹K)` is an
  isomorphism for every bounded-below complex `K` of abelian étale sheaves and every `q`. Used in 2.1(b)
  and 2.3(b), and inside NeronModelsAndSemistableAbelianVarieties §6.16.
- §2.28, torsion of cohomology above the non-torsion locus: for `X` with noetherian underlying space,
  `d ≥ 0` and an abelian étale sheaf whose stalks are torsion at every geometric point whose image has a
  closure of dimension `> d`, `Hⁱ` is torsion for every `i > d`; for `X` quasi-compact and
  quasi-separated and torsion stalks, every `Hⁱ` is torsion. The torsion of `H¹(B, E)` in the route of
  4.1 is its case of bound `0`, which that route derives directly from 2.2 and §2.15.
- §3.9, surjectivity of Pic along flat monomorphisms: for `X` locally noetherian with factorial local
  rings and `j : Y → X` a flat monomorphism with `Y` noetherian, `j^* : Pic X → Pic Y` is onto. Used in
  3.4(b).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§6.4b, the connected Néron localization over number rings, as stated there, and §6.16, the localization
description over a Dedekind scheme of finite type over `ℤ`: for `B` integral, regular, of dimension one
and of finite type over `ℤ` with function field `K`, `η : Spec K → B`, and `A` a commutative group
scheme locally of finite presentation over `K`, the map `H¹(B, η_*A) → H¹(Spec K, A)` of étale
cohomology is injective and carries the classes trivial at every `Spec κ(v)`, `v` a closed point of `B`,
bijectively onto the classes trivial over every completion `K_v`, and over every henselization `K^h_v`.
Used in 2.1(d) and 2.3(b) for a base `B` and for a window of it.

### From TauCetiRoadmap.GaloisActionOnEtaleCohomology

§2.7, the Frobenius fibre sequence over a finite field and rational descent of Picard groups, which
rests there on §2.2 (discreteness of the Galois module `H^i(X_(k^s), −)`) and §2.5 (the Hochschild–Serre
spectral sequence over a field): (a) over a finite field `k` with algebraic closure `Ω`, for `X`
quasi-compact and quasi-separated over `k`, `Y = X_Ω` and `φ` the base change of a Frobenius of `Ω`, the
long exact sequence `⋯ → Hⁱ(X, A) → Hⁱ(Y, A) → Hⁱ(Y, A) → Hⁱ⁺¹(X, A) → ⋯` with middle map `1 − φ^*`,
natural in the abelian sheaf `A` with torsion stalks; (b) over any field `k` with separable closure
`k^s` and `G = Gal(k^s/k)`, for `X` quasi-compact and quasi-separated over `k`,
`ℚ ⊗ Pic X → (ℚ ⊗ Pic X_(k^s))^G` is bijective. 5.1 uses (a) with `A = μ_(ℓⁿ)`; (b) is the formal
library's descent step, which 5.1 replaces by TwistedBundlesAndHermitianPencils §5.3(a).

### From TauCetiRoadmap.MotivesAndAlgebraicCycles

§7.2, the Tate predicates and the recorded equivalences between divisor Tate, finiteness of the Brauer
group and finiteness of `Ш` for fibred surfaces, as stated there, and §7.28, finite `ℓ`-primary Brauer
groups from arithmetic surjectivity: for `Y` proper over a finite field `k` and a prime `ℓ ≠ char k`, if
`ℚ_ℓ ⊗ Pic Y → ℚ_ℓ ⊗ lim_n H²(Y, μ_(ℓⁿ))` is onto, then `lim_n H²(Y, μ_(ℓⁿ))` is the `ℤ_ℓ`-span of the
Chern classes, `T_ℓ H²(Y, 𝔾_m) = 0` and `H²(Y, 𝔾_m)[ℓ^∞]` is finite. Used in the last step of 5.1.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§7.2, `universal_functions`: for `f` proper, flat and of finite presentation with geometrically reduced,
geometrically connected fibres, `O_T → (f_T)_*O` is an isomorphism for every `T`.

### From TauCetiRoadmap.PurityForFlatCohomology

§7.4: regular local rings are factorial.

### From TauCetiRoadmap.EtaleCohomologyFoundations

§F.3: finiteness of `Hⁱ(Y, μ_(ℓⁿ))` for `Y` proper over a separably closed field of characteristic
prime to `ℓ`.

### From TauCetiRoadmap.DeligneWeightsAndPurity

§4.3: the Frobenius eigenvalues on the `ℓ`-adic `H¹` of a smooth projective variety over a finite field
are Weil numbers of weight one.

### From TauCetiRoadmap.JacobianChallenge

§E.2 (abelian varieties are projective, smooth and geometrically connected; in Conventions) and §D.8
(the Jacobian of a curve over any field; in the second Check of 3.5 and in 4.2(b)).

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.3.7, Lang's theorem: for a smooth connected group of finite type over a finite field, every torsor is
trivial.

## References

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December
  19, 2026 edition; github.com/openai/math, folder preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026,
  paper.pdf. §13.1, Lemma 13.1 (p. 62), Proposition 13.2 and its proof (pp. 62–63). Machine-written, not
  refereed.
- **OAI26lib.** OpenAI, formal library accompanying the OpenAI Math Release preprints, github.com/openai/math,
  folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD (GlobalFunctionFields, EtaleCohomology,
  KummerCohomology, TateShafarevich, Assembly/BirchSwinnertonDyer.lean), cited by file and declaration.
  Machine-written, not refereed; read as text.
- **MilneADT.** J. S. Milne, *Arithmetic Duality Theorems*, second edition, 2006: I, Remark 3.10 (p. 47);
  II, Lemma 5.5 and (5.5.1) (pp. 201–202); III, Proposition 9.2 (pp. 295–296).
- **Stacks.** The Stacks project, Chapter 59, Étale Cohomology: Theorem 59.53.1 (Tag 03Q9); Lemma 59.55.1
  (Tag 03QO); Lemma 59.57.6 (Tag 0DV3); Lemma 59.82.6 (Tag 09ZH); Theorem 59.82.7 (Tag 09ZI).
- **TAT66.** J. Tate, *On the conjectures of Birch and Swinnerton-Dyer and a geometric analog*, Séminaire
  Bourbaki 306 (1966): §3, Theorem 3.1 (p. 424) and the remark following it (p. 425).
