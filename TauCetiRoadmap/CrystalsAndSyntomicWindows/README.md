# Roadmap: crystals and syntomic windows, part I: rings of the punctured line, maps on universal vector extensions and the Artin–Schreier sequence

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group and the
rank and leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs; one of
those inputs, that the formula follows once one primary part of `Ш` is finite, has a formal proof
whose step at the characteristic rests on the crystal of a universal vector extension and its
syntomic window comparison, which the later parts CrystalsAndSyntomicWindowsPartII to
CrystalsAndSyntomicWindowsPartVII build and FunctionFieldLeadingTerms applies on the torus over the
prime field. This first part builds the rings and maps that crystal is made from, and proves the
Artin–Schreier sequence of a universal vector extension in characteristic `p`.

The rings are those of the punctured line near `p`: the weak completion `GW` of `ℤ[T, T⁻¹]` at `p`
with the Frobenius lift `T ↦ T^p`, the derivation `T d/dT` and Laurent coefficients in `ℤ_p`; the
`p`-adic completions of `W[T, T⁻¹]` and `W((T))` over the Witt vectors `W` of `𝔽̄_p`, with window
projections at the two ends and a rule computing the window projection of `b·σ(x)` from that of `x`
through a finite matrix of Laurent coefficients of `b`; and weakly complete test rings. The maps
live on an abelian scheme `A` over a ring `k` with a universal vector extension `q : E → A`, an
extension of `A` by `𝔾_aⁿ` with chosen coordinates on its kernel. The headline theorems are these.

- *The Artin–Schreier sequence.* Let `A` be a projective abelian scheme over `Spec k` with a universal
  vector extension of rank `n`, `R` a ring in which a prime `p` vanishes, `s : k → R`, and `t` the
  composite of `s` with the `p`-th power map of `R`. The lift `ṽ : A(t) → E(s)` of Verschiebung is
  injective, its image is the kernel of the map `pc : E(s) → Rⁿ` measuring the difference between the
  Frobenius of `E` and the universal lift of the Frobenius of `A`, and `pc` is onto when `R` is a
  strictly henselian local ring.
- *Over a base.* For an abelian scheme `A` over a scheme `S` on which a prime `p` vanishes, with
  universal vector extension `E(A)`, `0 → A^(p) → E(A) → V(F_S^* ω_{A^∨}) → 0` is an exact sequence of
  commutative group schemes whose last map is smooth and surjective.
- *The box algebra.* For every ring `R`, finite set `I`, integer `p > 1` and `a : I × I → R`, the algebra
  `R[x_i : i ∈ I]/(x_i^p − Σ_j a_ij x_j)` is free on the `p^|I|` monomials with all exponents below `p`.

It rests on AbelianDualityAndLifting for groups over a base, tangent modules, isogenies, and
Frobenius and Verschiebung with its degree; on AbelianDualityAndLiftingPartII for weak completions
relative to a subring, test rings and universal vector extensions in cocycle form; on
AbelianSchemesAndArithmeticModuli for `E(A)`; on NeronModelsAndHeights for the Laurent rings over
`𝔽_p`; and on Tau Ceti for weak completions and the Artin–Schreier–Witt sequence of `W`.

## How to read the build

Layer 1 below builds the rings: those of the punctured line (1.1), weakly complete test rings (1.2),
the box algebra (1.5) and derivations of weak completions (1.6). Layer 2 builds the maps on universal
vector extensions: tangent maps, Frobenius and Verschiebung on fibres, the universal lifting problem,
coordinates, and the two maps `pc` and `ṽ` (2.3). Layer 3 proves the Artin–Schreier sequence in the
coordinate form of the formal library (3.4) and over every base of characteristic `p` (3.7).

## Conventions

- **Rings and universes.** Rings are commutative with `1` and lie in one universe. `R_n` is `R/pⁿR`.
  The formal library OAI26lib works in universe `0` (rings in `Type`, `Scheme.{0}`), so its statements
  are the case of that universe; where a section says the collection's Lean development proves a
  statement, the universe-`0` case is meant, it is a target beside the general one, and it follows from
  it by specialisation. This roadmap says of those statements only that Lean accepts a proof, by the
  repository's own account.
- **The prime.** `p` is a prime, except in the order bound of 1.1(j) and in 1.1(l), 1.2(a), (d), (g), (h),
  (i) and 1.6, which are stated for every natural number `p`, as the formal library has them; weak
  completeness, test rings, dagger-finite rings and reductions at a natural number `p` are those of
  AbelianDualityAndLiftingPartII §§1.1(a) and 1.1(b), and those routes do not use that `p` is prime.
  1.5 is stated for every integer `p > 1`.
- **Letters.** In 1.1, `k` is Mathlib's `AlgebraicClosure (ZMod p)`, `a` its arithmetic Frobenius
  `x ↦ x^p` and `φ = a⁻¹` the geometric one, `W = W(k)` and `W_n = W/pⁿW`. From 1.2 on, `k` is an
  arbitrary ring, the base of the groups. The letters `σ` (Frobenius lift), `δ` (the derivation
  `T d/dT`), `a`, `φ`, `c_i` (Laurent coefficients), `pc` and `ṽ` are this roadmap's notation. `W` in
  1.2(d) is a tester's test ring, not a ring of Witt vectors; `E` is the diagonal matrix of 1.1(l) there
  and the total space of a universal vector extension from 2.3 on; `a : I × I → R` in 1.5 is a matrix.
- **Groups over a base.** Commutative groups over a scheme, their points and Cartesian arrows are those
  of the Conventions of AbelianDualityAndLifting: a commutative group over `S` is a commutative group
  object of `Over S` whose structure morphism is separated and of finite type; for a ring map
  `s : k → R` and a group `A` over `Spec k`, the points `A(s)` over `s` form an abelian group, natural in
  ring maps, and a homomorphism of groups is the same as a family of additive maps on points natural in
  ring maps. In 1.2(i), 1.2(j), 2.3 and 3.4 an *abelian scheme* over `Spec k` is one in the sense of
  AbelianDualityAndLiftingPartII §1.2(c): a good projective commutative group, that is, a projective
  abelian scheme (AbelianDualityAndLifting §1.1(a)); in 3.7 it is Tau Ceti's
  `TauCeti.AlgebraicGeometry.AbelianScheme`, with no projectivity assumed. A vector extension with
  coordinates of rank `n`, its universality and the universal vector extension (an abelian scheme `A`,
  `n` its relative dimension, `E` smooth, universal over every `s` for all rings) are those of
  AbelianDualityAndLiftingPartII §§1.2(b) and 1.2(c): `q : E → A`, and `i : Tⁿ → E(s)` injective,
  natural, with image the kernel of `q`. A homomorphism of fibres `f : (A, s) → (B, t)` is the
  homomorphism after base change of AbelianDualityAndLiftingPartII §1.1(c): for every ring map
  `j : R → T` an additive map `A(j∘s) → B(j∘t)`, natural in `T`; `f(R)` is its component at `id_R`.
  Ring maps out of `R` are written `j`; `i` is reserved for the coordinates of the vector kernel.
- **Routes and statuses.** A route marked T1 is complete from Mathlib, the pinned Tau Ceti, the cited
  sections and earlier sections, every side condition written out. A route marked T2 states the result
  exactly and outlines the formal library's route step by step, the side conditions being the
  library's. Routes of 1.2(j), 1.5, 1.6 and 3.7 are written here and are complete in the T1 sense. The T1
  routes prove the statements for the objects of the cited roadmaps; they reach the formal library's
  own objects only through the identifications that DivisorClassesOnSurfacesOverFiniteFieldsPartII
  §1.1 describes.
- **Citations of the family's roadmaps.** AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and
  NeronModelsAndHeights are the roadmaps of the family this one builds on. Their sections are cited by
  id, with clause letters, in the statements and routes and in the `### Dependencies` of each layer, which
  lists them clause by clause (AbelianDualityAndLifting §§1.1(a), 1.1(g), 2.3, 3.5(a)–(c);
  AbelianDualityAndLiftingPartII §§1.1(a)–(c), 1.2(a)–(c), 2.3(a), 3.5(d); NeronModelsAndHeights
  §1.1(a)). The lines of needs cite AbelianDualityAndLifting and NeronModelsAndHeights by section,
  with the clause and the subject used; they name AbelianDualityAndLiftingPartII with the subject used
  and refer to the Dependencies of their layer for its ids; the other roadmaps are cited there by id
  directly.
  Statements of the family that have their homes in other roadmaps are cited at those homes, on the
  lines of needs by layer and title: the Lie bundle of a smooth group scheme, at the end of
  NeronModelsAndSemistableAbelianVarieties Layer 1 (its §1.13, the id that the routes, the Dependencies
  and the supplier contracts give), stated by NeronModelsAndHeights; weak completeness relative to a
  subring, at the end of AdicSpacesPartIV Layer F1; and the henselian property of rings weakly complete
  over a subring, at the end of PadicDifferentialEquationsAndRigidCohomology Layer RD.3, the last two
  stated by AbelianDualityAndLiftingPartII. Its §1.1(a) takes from the second the definitions (linear
  growth, sums, weak completeness relative to a subring, the weak completion, dagger-finite rings) and
  proves its clauses (i)–(v); the facts of clause (a) of the second that this roadmap uses (the quotients
  of the weak completion modulo `pⁿ`, its weak completeness, the unique extension of ring maps, the
  regularity of `p` on it, the units `1 − pa` and the integral clause) are cited at the second directly.
  Its §3.5(d) derives from the third that maps from smooth algebras lift along surjections out of weakly
  complete rings whose kernel lies in the radical of `pR`, and its §2.3(a) shows that such a surjection
  has a henselian kernel; this roadmap cites the third through those two clauses. The identification of
  the tangent module of a group scheme over a base with the dual of its pulled-back invariant
  differentials, naturally in the base, is cited at FunctorOfPoints §5.1 and JetSchemesAndArcSpaces
  §5.2.
- **Numbering.** A citation `§N` of this roadmap by the other roadmaps of the family is the section with
  minor id `N`, clause letters and numerals kept: `§1` is 1.1, `§2` is 1.2, `§3` is 2.3 and `§4` is 3.4,
  so that `§1(f)(ii)` is 1.1(f)(ii), `§3(h)` is 2.3(h) and `§4(a)` is 3.4(a); `§4(c)` is 1.5. The sections
  1.6 and 3.7 and the clause 1.2(j) have no citation of that form.
- **Locators.** Paths in OAI26lib locators are relative to the folder
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` of the repository, at the commit the references give,
  except those that begin with `NumberTheory/`, which are relative to `lean/OAI`; declaration names
  follow the path, in parentheses.
- **Acceptance test.** The Lean file states the headline that the pinned libraries can carry, the box
  algebra (1.5). The headlines of 3.4 and 3.7 speak of objects that neither Mathlib nor Tau Ceti has
  at the pins (universal vector extensions with coordinates, the universal vector extension `E(A)` of
  an abelian scheme, the Verschiebung of a smooth group or abelian scheme over a base, the lifts of
  homomorphisms to universal vector extensions from which `pc` and `ṽ` are made), so the file names
  them as not statable and states nothing in their place.

## Layer 1: Rings of the punctured line, weakly complete test rings and the box algebra

### 1.1 Rings of the punctured line

Throughout this section `p` is a prime, `k` the algebraic closure of `𝔽_p`, `a : k → k` the
arithmetic Frobenius and `φ = a⁻¹`.

**(a) Returning elements and the geometric rings.** An element `x` of a set `X` *returns* under
`f : X → X` if `f^m(x) = x` for some `m ≥ 1`, that is, if `x` lies in Mathlib's
`Function.periodicPts f`; the word *periodic* is kept for the `p`-adic notion of (g). Prove: for a ring
automorphism `f` the returning elements form a subring on which `f` restricts to an automorphism, and
for a field automorphism a subfield; returning is carried along maps `i` with `i∘f = g∘i`. Let `a` act
coefficientwise on `k[T, T⁻¹]` and `k((T))`, and let `ℓ ⊂ k((T))` be the subfield of series returning
under `a`, which are the series with all coefficients in one finite subfield of `k`; `φ = a⁻¹` on `k`,
`k[T, T⁻¹]` and `ℓ`. Prove: every element of `k` returns (it lies in a finite subfield, on which
`x ↦ x^p` is injective, so two iterates agree on it and an iterate fixes it); hence every Laurent
polynomial over `k` returns, and the end maps `ι_0` (`T ↦ T`) and `ι_∞` (`T ↦ T⁻¹`) map `k[T, T⁻¹]`
into `ℓ`. The inclusion `𝔽_p ⊂ k` induces `𝔽_p[T, T⁻¹] → k[T, T⁻¹]` and `𝔽_p((T)) → ℓ` (`a` fixes
`𝔽_p`), and `k → ℓ` is the constants at the end `0`. The rings `𝔽_p[T, T⁻¹]`, `𝔽_p((T))`, the maps
induced by coefficient maps and the end maps over any ring are those of NeronModelsAndHeights
§1.1(a). Route T1 as written. (OAI26lib, LaurentSeries/Defs.lean: Returns, Returns.map, returnSubring,
returnSubfield, returnEquiv, ak, lg, returns_k, returns_Gg, φk, φL.)

**Checks.**
- The convention `φ = a⁻¹` is pinned by `p = 2` and `𝔽_8 = 𝔽_2[α]/(α³ + α + 1) ⊂ k`: `a(α) = α²`,
  and `φ(α) = α⁴ = α² + α`, since `a(α² + α) = α⁴ + α² = α`. A reading of `φ` as `a` would give `α²`.
- `ℓ ≠ k((T))`: a series `Σ_{i≥0} c_i T^i` with `c_i` a generator of `𝔽_(p^(2^i))` has coefficients in no
  finite field, so it does not return under `a`, while every Laurent polynomial over `k` does.
- Under the identity every element returns, and the returning subring is the whole ring.

*Needs:* Mathlib `Function.periodicPts`, `AlgebraicClosure`, `LaurentPolynomial`, `LaurentSeries`;
NeronModelsAndHeights §1.1 (clause (a): Laurent rings over `𝔽_p`, coefficient maps and the end maps).

**(b) Laurent rings.** `K[T, T⁻¹]` is a principal ideal domain for every field `K`: Tau Ceti
`LaurentPolynomial.instIsPrincipalIdealRing`. The end maps `ι_0`, `ι_∞` are injective over every ring
by NeronModelsAndHeights §1.1(a), hence so are the maps `k[T, T⁻¹] → ℓ` of (a). Prove: a coefficient
map that is injective (onto) induces injective (onto) maps of Laurent polynomials and of Laurent series;
and the maps of (a) commute wherever two composites are defined (`ι_v` with `a`, `φ` and the inclusions
from `𝔽_p`; the inclusions with `a`, which fixes their images). Route T1: the first claim coefficient
by coefficient; the commutation laws are the square of NeronModelsAndHeights §1.1(a) between the end
maps and coefficientwise maps, for the coefficient maps `𝔽_p → k`, `a` and `φ`, together with its
compatibility with composites (`a` restricted to `𝔽_p` is the identity), read inside the subring `ℓ`
of `k((T))`. (OAI26lib,
LaurentSeries/Basic.lean: G_principal, Gmap_injective, Gmap_surjective, Lmap_injective,
Lmap_surjective, ι_injective; NumberTheory/Transcendence/MumfordTate/Laurent/Basic.lean.)

*Needs:* (a); Tau Ceti `LaurentPolynomial.instIsPrincipalIdealRing`; Mathlib `LaurentPolynomial`,
`LaurentSeries`; NeronModelsAndHeights §1.1 (clause (a): coefficient maps, the end maps, their
injectivity and their square with coefficient maps).

**(c) The weak completion `GW`.** Let `GW` be the dagger ring of `ℤ[T, T⁻¹]` at `p`, its weak
completion relative to `ℤ` (AbelianDualityAndLiftingPartII §1.1(a)): Tau Ceti's
`TauCeti.Dagger.weakCompletion` for the coefficient ring `ℤ`, the parameter `p` and the finitely
generated `ℤ`-algebra `ℤ[T, T⁻¹]`, the subring of the `p`-adic completion of the sums
`Σ_j p^j P_j(T, T⁻¹)` with `P_j` of degree at most `c(j + 1)` in the generators `T`, `T⁻¹`. Prove:
- reduction modulo `p` is a reduction `GW → 𝔽_p[T, T⁻¹]` (onto, with kernel `pGW`), and modulo `pⁿ` it
  gives `GW_n ≅ (ℤ/pⁿ)[T, T⁻¹]` (Tau Ceti `TauCeti.Dagger.weakCompletion.quotientPowEquiv`);
- `σ`, the endomorphism of `GW` extending `T ↦ T^p` (Tau Ceti `TauCeti.Dagger.weakCompletion.map`), is
  a Frobenius lift: `p` divides `σ(x) − x^p` for every `x` (Tau Ceti `TauCeti.DeltaRing.IsFrobeniusLift`);
- `δ`, the derivation extending `T d/dT` (`δ(T^i) = i T^i`), reduces to `T d/dT` modulo `p`;
- `GW` is weakly complete, a test ring and dagger-finite at `p`, and `p` is regular on it;
- `δσ = pσδ`.

Route. The identity: on `T^i`, `δ(T^(pi)) = pi T^(pi) = p·σ(i T^i)`; both sides are additive and agree
modulo every `pⁿ` on the dense image of `ℤ[T, T⁻¹]`, and `GW` is `p`-adically separated (T1). The rest
follows the formal library (T2): the reduction and the isomorphisms modulo `pⁿ` from
`quotientPowEquiv`; `σ` from the functoriality of the weak completion, and the Frobenius-lift property
because every `x ∈ GW` is `y + pz` with `y ∈ ℤ[T, T⁻¹]` and `(Σ a_i T^i)^p ≡ Σ a_i T^(pi)` modulo `p` by
Fermat's little theorem; `δ` from 1.6 with `C = ℤ`; `GW = B†` for `B = ℤ[T, T⁻¹]`, so it is
dagger-finite by the definition of AbelianDualityAndLiftingPartII §1.1(a), weakly complete because a
weak completion is (clause (a) of the section on weak completeness relative to a subring at the end of
AdicSpacesPartIV Layer F1), and a test ring once `p` is regular on it; and regularity of `p` because
`GW` lies in the `p`-adic completion of the `p`-torsion-free ring `ℤ[T, T⁻¹]`. (OAI26lib,
LaurentSeries/GWDefs.lean: GW, GW.of, rGW, rGWn; LaurentSeries/GW.lean: wc, dagFinite, regular,
reduction_rGW, σGW, δGW, δGW_σ, rGW_δ, frob_σGW; LaurentSeries/Weak.lean: weakD.)

**Checks.**
- `δσ = pσδ` at `T⁻¹` for `p = 2`: `δ(σ(T⁻¹)) = δ(T⁻²) = −2T⁻²` and `2σ(δ(T⁻¹)) = 2σ(−T⁻¹) = −2T⁻²`.
- The plausible wrong derivation `d/dT` fails the identity: `(d/dT)(σ(T)) = pT^(p−1)`, while
  `p·σ((d/dT)(T)) = p`.
- `1 − pT` is a unit of `GW` (weakly complete rings have `1 − pa` invertible), with inverse
  `Σ_{m≥0} p^m T^m`, an element of `GW` (degree `m` at `p`-adic order `m`) that is not a Laurent
  polynomial.

*Needs:* 1.6; Tau Ceti `TauCeti.Dagger.weakCompletion`, `TauCeti.Dagger.weakCompletion.quotientPowEquiv`,
`TauCeti.Dagger.weakCompletion.map`, `TauCeti.DeltaRing.IsFrobeniusLift`; AdicSpacesPartIV Layer F1
(its section on weak completeness relative to a subring); and the section of
AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this clause (weak
completions, weakly complete, test and dagger-finite rings, reductions).

**(d) Laurent coefficients.** For `i ∈ ℤ`, define `c_i : GW → ℤ_p` as the unique additive map equal to
the `i`-th coefficient on `ℤ[T, T⁻¹]`, and prove that `c_i(x)` modulo `pⁿ` is the `i`-th coefficient of
the reduction of `x` in `(ℤ/pⁿ)[T, T⁻¹]`. Route T1. Uniqueness: an additive map `f` satisfies
`f(pⁿy) = pⁿf(y)`, so it respects congruences modulo `pⁿ`; every element of `GW` is congruent modulo
`pⁿ` to a Laurent polynomial, and `ℤ_p` is `p`-adically separated. Existence: the `i`-th coefficients of
the images of `x` in `(ℤ/pⁿ)[T, T⁻¹]`, `n ≥ 1` ((c)), are compatible in `n` and define `c_i(x)` in
`ℤ_p = lim ℤ/pⁿ`; the map is additive and is the `i`-th coefficient on `ℤ[T, T⁻¹]`. (OAI26lib,
LaurentSeries/GWDefs.lean: coeff_exists, coeffAdd, coeff.)

**Checks.**
- `c_i(1/(1 − pT)) = p^i` for `i ≥ 0` and `0` for `i < 0`; modulo `p²` the reduction is `1 + pT`, and
  `c_1 ≡ p`.
- `c_i` is additive and not multiplicative: `c_0(T·T⁻¹) = 1` while `c_0(T)·c_0(T⁻¹) = 0`.

*Needs:* (c); Mathlib `PadicInt`.

**(e) Teichmüller evaluation.** For a perfect ring `R` of characteristic `p` and a unit `u` of `R`, let
`ev_u : GW → W(R)` be the ring map extending `T ↦ [u]`, the Teichmüller representative (Mathlib
`WittVector.teichmuller`; `[u]` is a unit with inverse `[u⁻¹]`, and `W(R)` is weakly complete, being
`p`-adically complete and separated, Mathlib `WittVector.isAdicCompleteIdealSpanP`, with
AbelianDualityAndLiftingPartII §1.1(a)(i)). Prove: `ev_u(σx) = ev_(u^p)(x)`; `W(g)∘ev_u = ev_(g(u))`
for every ring map `g` of perfect rings; `F(ev_u x) = ev_u(σx)` for the Witt Frobenius `F`; and the
zeroth component of `ev_u(x)` is the reduction of `x` evaluated at `u`, and likewise modulo `pⁿ`. Route
T2: from the extension property of weak completions (clause (a) of the section on weak completeness
relative to a subring at the end of AdicSpacesPartIV Layer F1), the laws on `T` and the uniqueness of
extensions into the separated ring `W(R)`: `[u]^p = [u^p] = F([u])` and `W(g)[u] = [g(u)]`.
(OAI26lib, LaurentSeries/GWDefs.lean: GW.evalTeich; LaurentSeries/Ops.lean.)

**Checks.**
- For `R = 𝔽_p` and `u = 1`, `W(𝔽_p) = ℤ_p` (Mathlib `WittVector.equiv`) and `ev_1` is evaluation at
  `T = 1`: `ev_1(1/(1 − pT)) = 1/(1 − p)`, the inverse of `1 − p` in `ℤ_p`; for `p = 2` it is `−1`.
- For `p = 2`, `R = 𝔽_4` and `u ∈ 𝔽_4 ∖ 𝔽_2`: `ev_u(σT) = ev_u(T²) = [u]² = [u²] = ev_(u²)(T)`, which
  differs from `ev_u(T) = [u]` as `u² ≠ u`; the law `ev_u∘σ = ev_(u^p)` holds with `u^p`, not with `u`.

*Needs:* (c); Mathlib `WittVector.teichmuller`, `WittVector.frobenius`, `WittVector.equiv`,
`WittVector.isAdicCompleteIdealSpanP`; AdicSpacesPartIV Layer F1 (its section on weak completeness
relative to a subring); and the section of AbelianDualityAndLiftingPartII that the Dependencies of this
layer list for this clause (complete rings are weakly complete).

**(f) Witt vectors of `k`.** `W = W(k)` with `ℤ_p → W`; `a_W` is the Witt Frobenius (Mathlib's
`WittVector.frobenius`, an automorphism of `W` by `WittVector.frobenius_bijective`), `φ_W = a_W⁻¹`,
and their reductions act on `W_n`, with `ℤ/pⁿ → W_n`.
- (i) For every perfect ring `R` of characteristic `p`, the zeroth component `W(R) → R` is a reduction
  (its kernel is the image of the Verschiebung, which is `pW(R)` as `p = V∘F` with `F` bijective), and
  `p` is regular on `W(R)` (Tau Ceti `WittVector.p_mem_nonZeroDivisors_iff_isReduced`, a perfect ring
  being reduced).
- (ii) For every `d ≥ 1`, `x ↦ x − a^d(x)` is onto `k`, `W` and `W_n`, `x ↦ x − φ^d(x)` is onto `k`, and
  `x ↦ x − φ_W^d(x)` is onto `W_n`. On `W` this is Tau Ceti
  `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius` (with `f = d`, `s = {0, 1}`, `a_0 = 1`,
  `a_1 = −1`);
  on `W_n` it passes to the quotient; on `k`, `x` is a root of `X^(p^d) − X + b`, of degree `p^d ≥ 2`;
  the forms with `φ` follow from `1 − φ^d = −φ^d(1 − a^d)`.
- (iii) Every element of `W_n` returns under `a_W`, and every element of `W` is periodic ((g)).
- (iv) The elements of `W` fixed by `a_W` are the image of `ℤ_p`, and `ℤ_p → W` is injective: Tau Ceti
  `TauCeti.WittVector.frobenius_eq_self_iff` (over every domain of characteristic `p`) and
  `TauCeti.WittVector.padicConstants_injective`. The fixed elements of `W_n` are the image of `ℤ/pⁿ`, which
  injects: `TauCeti.WittVector.frobeniusMod_eq_self_iff` (over every perfect domain of characteristic `p`)
  and `TauCeti.WittVector.constantsMod_injective`.
- (v) The sequence `0 → ℤ/pⁿ → W_n → W_n → 0`, the last map `x ↦ x − φ_W(x) = φ_W(a_W(x) − x)`, is exact:
  Tau Ceti `TauCeti.WittVector.exact_constantsMod_artinSchreierMod` and
  `TauCeti.WittVector.artinSchreierMod_surjective` for `a_W − 1`, and `φ_W` is bijective.
- (vi) For `m ≥ 1` there is a unit `x` of `W_n` with `a_W(x) = (1 + p^m)x`: the image in `W_n` of
  Mathlib's `WittVector.frobeniusRotation` for `a₁ = 1` and `a₂ = 1 + p^m`, both with zeroth component
  `1`, by `WittVector.frobenius_frobeniusRotation`, a unit by `WittVector.RecursionBase.solution_ne_zero`
  and `WittVector.isUnit_of_coeff_zero_ne_zero`. The same route gives, for every unit `λ` of `W`, a unit
  `x` with `a_W(x) = λx`.

Route: (i), (ii), (iv)–(vi) from the declarations cited (T2, the declarations replacing the formal
library's routes); (iii) by lifting a returning element of `k` to a returning element of `W`, the
coordinates of an element of `W_n` lying in one finite field (T2). (OAI26lib, LaurentSeries/WDefs.lean:
W, Wn, aW, aWn, φW, φWn, zW, zWn; LaurentSeries/Witt.lean: regular_witt, reduction_witt, lang_ak,
lang_aW, lang_aWn, lang_φWn, periodic_W, returns_Wn, aW_fixed, zW_injective, aWn_fixed, znWn_injective,
exact_φWn, surjective_sub_φWn, exists_eigen_aWn.)

**Checks.**
- An element of `W` whose coordinates generate an infinite extension of `𝔽_p` is periodic but does not
  return: returning and periodic differ on `W`, while they agree on each `W_n`.
- (vi) needs `m ≥ 1` when `p = 2`: for `m = 0`, `1 + p⁰ = 2` is not a unit of `W`, while `a_W(x)` is a
  unit for every unit `x`.
- For `n ≤ m`, `1 + p^m ≡ 1` in `W_n` and `x = 1` solves (vi).

*Needs:* (a), (g); Mathlib `AlgebraicClosure`, `WittVector.frobenius_bijective`,
`WittVector.frobenius_frobeniusRotation`, `WittVector.RecursionBase.solution_ne_zero`,
`WittVector.isUnit_of_coeff_zero_ne_zero`; Tau Ceti `WittVector.p_mem_nonZeroDivisors_iff_isReduced`,
`TauCeti.WittVector.surjective_sum_mul_iterate_frobenius`, `TauCeti.WittVector.frobenius_eq_self_iff`,
`TauCeti.WittVector.padicConstants_injective`, `TauCeti.WittVector.frobeniusMod_eq_self_iff`,
`TauCeti.WittVector.constantsMod_injective`, `TauCeti.WittVector.exact_constantsMod_artinSchreierMod`,
`TauCeti.WittVector.artinSchreierMod_surjective`; and the section of AbelianDualityAndLiftingPartII that
the Dependencies of this layer list for this clause (reductions).

**(g) Lang and periodicity.** An endomorphism `f` of an abelian group has the *Lang property* if
`x ↦ x − f^d(x)` is onto for every `d ≥ 1`. Prove: the Lang property is carried along surjective additive
maps `i` with `i∘f = g∘i`; passes from an automorphism to its inverse; lifts along a reduction
`r : A → B` from `g` on `B` to a ring automorphism `f` of `A` with `r∘f = g∘r` when `A` is
`p`-adically complete (Mathlib `surjective_of_mkQ_comp_surjective`: an additive map from a `p`-adically
complete group to a `p`-adically separated one that is onto modulo `p` is onto, applied to
`x ↦ x − f^d(x)`); and passes coefficientwise to Laurent polynomials and Laurent series. For a ring
automorphism `f` of `A`, `x` is *periodic* if for every `n` some iterate `f^m`, `m ≥ 1`, has
`f^m(x) ≡ x` modulo `pⁿ`. Prove: the periodic elements form a subring, carried along additive maps `i`
with `i∘f = g∘i`, saturated (`p` regular and `px` periodic imply `x` periodic), and `p`-adically
complete when `A` is and `p` is regular on `A`. The library has the lifting for `W`:
`WittVector.surjective_map_sub_mul_map` (Tau Ceti), for a perfect ring of characteristic `p`. Route T2.
(OAI26lib, LaurentSeries/Lang.lean: Lang, Lang.map, Lang.inv, complete_surj, lang_complete,
lang_returns_lift, lang_Lequiv; LaurentSeries/Periodic.lean: periodic, periodic_map, periodic_saturated,
periodic_complete, lang_Gequiv.)

**Checks.**
- Saturation needs `p` regular: in `A = k((T))` with `f = a`, where `p = 0`, every `px = 0` is
  periodic, while a series whose coefficients lie in no finite subfield of `k` is not periodic (modulo
  `p` periodic means returning).
- Returning elements are periodic, not conversely: the first Check of (f) gives a periodic element of
  `W` that does not return.

*Needs:* Mathlib `surjective_of_mkQ_comp_surjective`, `IsAdicComplete`, `LaurentPolynomial`,
`LaurentSeries`; Tau Ceti `WittVector.surjective_map_sub_mul_map`; and the section of
AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this clause (reductions).

**(h) The completed global ring and the ends.** Let `G_c` be the `p`-adic completion of `W[T, T⁻¹]` and
`L_f` that of `W((T))`. Prove:
- reduction is a reduction `G_c → k[T, T⁻¹]` and `L_f → k((T))`, and modulo `pⁿ` gives `W_n[T, T⁻¹]`
  and `W_n((T))`;
- on both, `a` and `φ` act coefficientwise (through `a_W` and `φ_W`) and have the Lang property;
- `σ` extends `T ↦ T^p` with `a_W` on coefficients and is a Frobenius lift;
- `δ` is `T d/dT` on `G_c`, and at the end `v` it is the derivation `δ_v` of `L_f` sending `T^i` to
  `ε_v·i T^i` (`ε_0 = 1`, `ε_∞ = −1`, the parameter at `∞` being `T⁻¹`);
- `δσ = pσδ`, and `a` and `φ` commute with `σ` and `δ`;
- `p` is regular on `G_c` and on `L_f`, and every element of `G_c` is periodic under `a`;
- `GW → G_c` is induced by `ℤ → W`, commutes with `σ` and `δ`, and has its image fixed by `a` and `φ`;
  `ι_v : G_c → L_f` are induced by `ι_0`, `ι_∞` and commute with `a`, `φ`, `σ` and `δ`.

Route T2: the derivations `δ` and `δ_v` extend `T d/dT` and `ε_v·T d/dT` from `W[T, T⁻¹]` and `W((T))`
to their `p`-adic completions by Tau Ceti's `Derivation.liftAdicCompletion` (for the principal ideal
`(p)`, the completion being `p`-adically complete by Mathlib's `AdicCompletion.isAdicComplete`), uniquely
by `Derivation.eq_liftAdicCompletion`: the case `C = A` of 1.6; the Lang property from (f)(ii) by (g)
(coefficientwise, then lifted along the reduction); the identities checked on `c T^i`, `c ∈ W`. The
formal library builds `G_c` and `L_f` as weak completions relative to the whole ring. (OAI26lib,
LaurentSeries/Completion.lean: CP, Gc, Lf, rGc, rGn, aGc, φGc, σGc, δGc, δGc_σ, aGc_σ, aGc_δ, frob_σGc,
lang_aGc, rLf, aLf, σLf, δLf, δLf_σ, frob_σLf, lang_aLf, periodic_Gc, cGW, cGW_σ, cGW_δ, aGc_cGW, ιf,
ιf_a, ιf_σ, ιf_δ.)

Comparison. `L_f` is the integral Amice ring `O_E` of PadicDifferentialEquationsAndRigidCohomology
§RD.0.5 for `O_K = W`, uniformiser `p` and `σ_K = a_W`, and `σ` is the Frobenius lift of
PadicDifferentialEquationsAndRigidCohomology §RD.0.4 with `t ↦ t^p`; Tau Ceti's `TauCeti.AmiceRing`
is the Amice ring over a complete ultrametric normed ring. This roadmap defines `L_f` as a completion
and uses no statement of those sections.

**Checks.**
- `ι_∞` commutes with `δ` only with the sign `ε_∞ = −1`: `ι_∞(δ T) = ι_∞(T) = T⁻¹`, and
  `δ_∞(ι_∞ T) = δ_∞(T⁻¹) = ε_∞·(−1)·T⁻¹ = T⁻¹`. With `ε_∞ = 1` the two sides differ by a sign.
- `δσ = pσδ` with coefficients: `δ_v(σ(c T^i)) = a_W(c)·ε_v p i T^(pi) = p·σ(δ_v(c T^i))`.

*Needs:* (c), (f), (g); Mathlib `AdicCompletion`, `AdicCompletion.isAdicComplete`, `LaurentPolynomial`,
`LaurentSeries`; Tau Ceti `Derivation.liftAdicCompletion`, `Derivation.eq_liftAdicCompletion`; and the
section of AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this clause
(reductions).

**(i) The local rings at the ends.** Let `L_c ⊂ L_f` be the subring of elements periodic under `a`.
Prove: `L_c` is `p`-adically complete; its reduction onto `ℓ` is a reduction; `ι_v` maps `G_c` into
`L_c`; `a`, `φ`, `σ` (a Frobenius lift) and `δ_v` restrict to `L_c` with the identities of (h); `p` is
regular on `L_c`; modulo `pⁿ`, `L_c/pⁿ` maps injectively into `W_n((T))`, with image the series
returning under `a_W`, and `G_c/pⁿ` maps bijectively onto `W_n[T, T⁻¹]`. Route T2: (g) (periodic
elements, saturation, completeness), (f)(iii) for the image, (h). (OAI26lib, LaurentSeries/Local.lean:
Lc, full, full_mp_injective, regular_Lc, rLc, rLn, reduction_rLc, ιc, aLc, φLc, σLc, δLc, δLc_σ,
frob_σLc, returns_mpLc, full_mp_exists.)

**Checks.**
- `ι_0(T) = T` is periodic but a Laurent series `Σ_{i≥0} [c_i] T^i` with `c_i` generating `𝔽_(p^(2^i))`
  is in `L_f` and not in `L_c`: its reduction is not in `ℓ`.

*Needs:* (a), (f), (g), (h); and the section of AbelianDualityAndLiftingPartII that the Dependencies of
this layer list for this clause (reductions).

**(j) The order bound and supports.** *Order bound*: let `A` and `R` be rings, `S` a subring of `A`, `x`
an element of the weak completion of `A` relative to `S` at a natural number `p`, and `f : A → R((T))` a
ring map such that `f(s)` has no coefficient of negative index for every `s ∈ S`. Then there is `c ∈ ℕ`
such that for every `n` some `a ∈ A` is congruent to `x` modulo `pⁿ` with `f(a)` having no coefficient
of index below `−c·n`. For `x ∈ GW` and `c ∈ ℕ`, `x` *has support* `c` if for all `n` and `i` with
`c·n < |i|` the `i`-th coefficient of the reduction of `x` in `(ℤ/pⁿ)[T, T⁻¹]` is `0`; then `pⁿ` divides
`c_i(x)` whenever `c·n < |i|`. Prove: every element has a support, a larger constant is again a support,
and every finite family, in particular every matrix over `GW`, has a common support.

Route T2. The order bound from the growth condition of the weak completion: `x` is the sum of a series
`Σ_k p^k y_k` in which, for one finite subset `s` of `A`, each `y_k` is obtained from elements of `S` by
sums and at most `k + 1` multiplications by elements of `s`; its truncation `Σ_{k<n} p^k y_k` at `n` is
congruent to `x` modulo `pⁿ` and is such an expression with at most `n` multiplications (`k + 1 ≤ n`
for every retained index); with `c ∈ ℕ` such that `f(z)` has no coefficient below `−c` for every
`z ∈ s`, induction on the expression gives the bound `−c·n`
(order `≥ 0` on `S`, at most `c` lost at each multiplication, sums); the formal library has this for
every natural number in place of `p`. Supports: from the order bound for `ι_0` and for `ι_∞` (`GW` is
the weak completion of `ℤ[T, T⁻¹]` relative to `ℤ`); the two approximants agree modulo `pⁿ` in
`(ℤ/pⁿ)[T, T⁻¹]`, and the larger of the two constants serves both. (OAI26lib, LaurentSeries/Bound.lean:
order_bound, GW.order, GW.Support, GW.Support.dvd, GW.Support.mono, GW.exists_support,
GW.exists_support_uniform, GW.exists_support_matrix.)

**Checks.**
- `1/(1 − pT)` has support `1` and not support `0`: its reduction modulo `pⁿ` is `Σ_{m<n} p^m T^m`,
  whose coefficients vanish for `|i| > n − 1`, while at `n = 2` the coefficient of `T` is `p ≠ 0` and
  `|1| > 0·2`.
- At `n = 0` every condition holds trivially, as `(ℤ/p⁰)[T, T⁻¹] = 0`.

*Needs:* (c), (d); Mathlib `LaurentSeries`; and the section of AbelianDualityAndLiftingPartII that the
Dependencies of this layer list for this clause (weak completions relative to a subring).

**(k) Windows.** For `j ∈ ℕ` the *window* is the set of integers `i` with `−j < i < j`. For a pair
`x = (x_0, x_∞)` of Laurent series over `W_n`, its *projection* is the function on the window
`i ↦ (i-th coefficient of x_0) − ((−i)-th coefficient of x_∞)`. The *tail of order `j`* in `L_c/pⁿ` is
the subgroup of elements whose image in `W_n((T))` has every coefficient of index `< j` equal to `0`; it
is stable under `φ`. `proj_j : (L_c/pⁿ)² → W_n^window` is the projection of the images in `W_n((T))`.
Prove:
- (i) `proj_j` is additive and onto, and commutes with `φ` coefficientwise;
- (ii) `proj_j(x) = 0` exactly when there is `g ∈ G_c/pⁿ` with `x_v − ι_v(g)` in the tail of order `j`
  for both `v`; and for `j > 0` an element `g` of `G_c/pⁿ` with `ι_v(g)` in the tail of order `j` for
  both `v` is `0`;
- (iii) *multiplication rule*: for `b ∈ GW` with support `c` and `c·n ≤ j`, for every pair `x` and every
  `i` in the window,
  `proj_j(ι_v(b)·σ(x_v))_i = Σ_k c_(i−pk)(b)·a_W(proj_j(x)_k)`, the sum over `k` in the window and
  `c_(i−pk)(b)` read in `W_n`.

Route T2. (i) Onto: a function on the window is the projection of the pair `(Σ y_i T^i, 0)`, whose
coefficients return by (f)(iii). (ii) Take `g` with the coefficients of `x_0` in the indices `< j` and
those of `x_∞`, index reversed, in the indices `≥ j` (the two prescriptions agree on the window exactly
when the projection vanishes); if `ι_0(g)`, `ι_∞(g)` lie in tails of order `j > 0`, `g` has no
coefficient of index `< j` and none of index `> −j`. (iii) From the coefficient formula for a product with
a `σ`-image: the left side is `Σ_k c_(i−pk)(b)·a_W(d_k)` over all `k ∈ ℤ`, with
`d_k = (k-th coefficient of x_0) − ((−k)-th coefficient of x_∞)`; for `|i| < j ≤ |k|`,
`|i − pk| ≥ p|k| − |i| > (p − 1)j ≥ j ≥ c·n`, so `c_(i−pk)(b)` is `0` in `W_n` and only `k` in the window
remain. (OAI26lib, LaurentSeries/WDefs.lean: win; LaurentSeries/Window.lean: project, project_ι,
project_tail, project_kernel, tail_global, project_mul_σ, ltail, ltail_φ, proj, proj_surjective,
proj_eq_zero, eq_zero_of_ltail, proj_φ, proj_mul_σ.)

**Checks.**
- With `x = (ι_0(g), ι_∞(g))` for a Laurent polynomial `g` over `W_n`, the projection is `g_i − g_i = 0`
  on the window, as (ii) requires.
- (ii) needs `j > 0`: for `j = 0` and `n = 1`, where `W_1 = k` and `G_c/p = k[T, T⁻¹]`, the constant
  `g = 1` has `ι_0(1)` and `ι_∞(1)` in the tail of order `0` (no coefficient of negative index) and is not
  `0`. (At `n = 0` every group here is `0`, and (ii) holds for every `j`.)
- (iii) at `p = 2`, `n = 1`, `b = T` (support `1`), `j = 2`, `x = (1, 0)`: the window is `{−1, 0, 1}`,
  `proj_2(x) = (0, 1, 0)`, the left side is the projection of `(T, 0)`, `(0, 0, 1)`, and the right side
  is `c_i(T)·a_W(1)` at `k = 0`, `(0, 0, 1)`.

*Needs:* (d), (f), (h), (i), (j); Mathlib `LaurentSeries`.

**(l) Frobenius lifts and the two scalar matrices.** For every natural number `p`, an endomorphism `σ` of
a ring `A` is a Frobenius lift if `p` divides `σ(x) − x^p` for every `x` (Tau Ceti
`TauCeti.DeltaRing.IsFrobeniusLift`). Prove: for a reduction `π : A → k` (so `p = 0` in `k`),
`π(σx) = π(x)^p`. For a finite set `I`, on `A^(I ⊔ I)` (first block: Lie coordinates; second block:
vector coordinates, as in 2.3(g)), let `D` be the diagonal matrix with `p` on the first block and `1` on
the second, and `E` the one with `1` on the first and `p` on the second. Prove: `DE = ED = p`, the scalar
matrix; both are carried to themselves by ring maps; and `x ↦ Dx` is injective when `p` is regular on
`A`. Route T1 as written. (OAI26lib, CrystallineCohomology/Scalar.lean: Reduction, FrobLift,
FrobLift.π, D, E.)

**Checks.**
- `I = {1}`, `p = 3`: `D = diag(3, 1)`, `E = diag(1, 3)`, `DE = diag(3, 3)`; over `ℤ/9`, where `3` is not
  regular, `D(3, 0) = (9, 0) = 0`, so injectivity needs regularity.

*Needs:* Tau Ceti `TauCeti.DeltaRing.IsFrobeniusLift`; and the section of AbelianDualityAndLiftingPartII
that the Dependencies of this layer list for this clause (reductions).

Comparisons, used by no route of this section. AdicSpacesPartIV §F1.5 has the weak completion `S†` of
a finitely generated algebra `S` over a complete discrete valuation ring, with its presentation and
universal property; `ℤ` is not such a ring, so `GW` is not an instance of that section, while Tau Ceti's
weak completion, which assumes no valuation, is `GW` itself. Lang's theorem for smooth connected groups
over `𝔽_q` and for directed inverse limits of smooth geometrically connected affine groups of finite
type is ReductiveGroupsPartII §RG2.3.7 (restated there from ReductiveGroups §7a.2): `W_n` over `𝔽_p`
(Witt vectors of length `n`) is a smooth connected affine unipotent group whose `p^d`-Frobenius acts on
its points over `k` as `a^d`, so that theorem gives (f)(ii) for `a^d` on `W_n`, and Laurent series over
`W_n` of order `≥ −m` are the points of an inverse limit of products of copies of `W_n` with
coefficientwise Frobenius, which the inverse-limit statement covers. Tau Ceti's
`TauCeti.GroupScheme.surjective_langMap` is Lang's map for smooth connected group schemes over finite
fields.

### 1.2 Weakly complete test rings

Weak completeness, weak completions relative to a subring, `A†` (the weak completion relative to `ℤ`),
test rings (weakly complete with `p = 0` or `p` regular) and dagger-finite rings (quotients of `B†` for
`B` of finite type over `ℤ`) are those of AbelianDualityAndLiftingPartII §1.1(a), at a natural number
`p`. Clause (a) of the section on weak completeness relative to a subring at the end of
AdicSpacesPartIV Layer F1, from which AbelianDualityAndLiftingPartII §1.1(a) takes its definitions,
gives what the routes below use of them: the weak completion `W` of `A` relative to `C` has `W/pⁿW ≅ A/pⁿA` and is weakly complete
relative to the image of `C`, with `p` regular on `W` when it is on `A`; every ring map from `A` into a
ring weakly complete relative to the image of `C` extends uniquely to `W` (the extension property); in
a weakly complete ring every `1 − pa` is a unit; and an integral algebra over a weakly complete ring
that is `p`-adically separated is weakly complete (the integral clause).

**(a) Finite projective algebras.** For every natural number `p`, prove: if `A` is `p`-adically
separated and `B` is a projective `A`-algebra, `B` is `p`-adically separated; if `A` is weakly complete
(a test ring) and `B` is a finite projective `A`-algebra, `B` is weakly complete (a test ring); if `p` is
regular on `A` and `B` is flat over `A`, `p` is regular on `B`; in particular the dual numbers `A[ε]` of a
weakly complete ring (a test ring) are one. Route T2: a direct summand of a free module over a
separated ring is separated; the integral clause of weak completeness relative to a subring (an
integral algebra over a ring weakly complete over a subring at `p` that is `p`-adically separated is
weakly complete over the image of that subring), in the section on weak completeness relative to a
subring at the end of AdicSpacesPartIV Layer F1; flatness preserves the injectivity of
multiplication by `p`. (OAI26lib, WeakCompletion/Interpolation.lean: hausdorff_of_projective,
WC.of_projective, regular_flat, WTest.regularFlat, WTest.of_projective, WC.dualNumber,
WTest.dualNumber.)

*Needs:* Mathlib `Module.Projective`, `Module.Flat`, `DualNumber`; AdicSpacesPartIV Layer F1 (its
section on weak completeness relative to a subring); and the section of AbelianDualityAndLiftingPartII
that the Dependencies of this layer list for this clause (weak completeness and test rings).

**(b) Congruence propagates.** Let `B` be weakly complete, `π : B → C` any ring map and `f, g : A† → B`
ring maps with `π(f(a)) = π(g(a))` for all `a ∈ A`. Prove `π∘f = π∘g`; the ideal `ker π` need not be
closed. Route T2: the pairs `(b, b′) ∈ B × B` with `π(b) = π(b′)` form a subring `D`, integral over the
diagonal copy of `B` (`(b, b′)` is a root of `(X − (b, b))(X − (b′, b′))`) and `p`-adically separated,
hence weakly complete by the integral clause, as is `B × B`; `(f, g)` restricted to `A` lands in `D` and
extends to `A† → D` by the extension property, and this equals `(f, g)` by uniqueness of extensions
into the weakly complete `B × B`. (OAI26lib, WeakCompletion/Interpolation.lean: WC.hom_congr.)

*Needs:* AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring: the
integral clause and the extension property); and the section of AbelianDualityAndLiftingPartII that
the Dependencies of this layer list for this clause (weak completions and weakly complete rings).

**(c) Interpolation.** For every test ring `A` there are a test ring `S`, a ring map `i : A → S`, an
element `u ∈ S` and a ring map `δ : S → A[ε]` such that `δ∘i` is the inclusion `A → A[ε]`, `δ(u) = ε`,
`u²` divides every `x` with `δ(x) = 0`, and for every `a ∈ A` some ring map `ψ : S → A` has `ψ∘i = id`
and `ψ(u) = a`. Route T2: `S` is the dagger ring of `A[X]`, a test ring because a weak completion is
weakly complete, with `p` regular on it when it is on `A[X]` and `p = 0` in it when `p = 0` in `A`; `u = X`,
and `δ` and `ψ` are the extensions (the extension property) of `X ↦ ε` into `A[ε]`, weakly complete by
(a), and of `X ↦ a`. Divisibility: by (b) for `S → S/(u)`, every `x` is congruent modulo `u` to `i` of its
value under `X ↦ 0`, so `δ(x) = 0` gives `x = u·y`; then `δ(x) = ε·(value of y under X ↦ 0) = 0` gives
`y = u·z` the same way. (OAI26lib, WeakCompletion/Interpolation.lean: WTest.interpolation.)

**Checks.**
- For `A = 𝔽_p` (a test ring, `p = 0` in it), `S = 𝔽_p[X]` (weak completion changes nothing when
  `p = 0`), `δ : 𝔽_p[X] → 𝔽_p[ε]` sends `X` to `ε`, its kernel is `(X²)`, and `ψ` is evaluation at `a`.

*Needs:* (a), (b); Mathlib `DualNumber`; AdicSpacesPartIV Layer F1 (its section on weak completeness
relative to a subring); and the section of AbelianDualityAndLiftingPartII that the Dependencies of this
layer list for this clause (weak completions and test rings).

**(d) Testers.** For ring maps `s : K → R` and `a : K → A`, a *tester* is a ring `Alg` with maps
`R → Alg`, `A → Alg` making `Alg` the pushout `R ⊗_K A`; its test ring `W` is the dagger ring of `Alg`,
with `i : R → W` and `x : A → W`, `x∘a = i∘s`. For every natural number `p`, prove: testers exist; `W` is
weakly complete; if `a` is flat and `R` is a test ring, `W` is a test ring. *Universal property*: for
every weakly complete `T` and ring maps `i′ : R → T`, `x′ : A → T` with `x′∘a = i′∘s` there is exactly
one ring map `W → T` restricting to `i′` and `x′`; it is natural in `T` (for weakly complete targets), and
for `(i, x)` it is the identity. Route T2: the pushout, and clause (a) of the section on weak
completeness relative to a subring at the end of AdicSpacesPartIV Layer F1 for the weak completeness
of `W` and the extension property; for the test-ring clause, `Alg` is flat over `R` (a base change of
`a`), so `p` is regular on `Alg` when it is on `R`, and the weak completion keeps the regularity of `p`
(the same clause); when `p = 0` in `R`, `p = 0` in `W`. (OAI26lib,
WeakCompletion/Tester.lean: Tester, Tester.W, Tester.i, Tester.x, Tester.over, Tester.wc, Tester.test,
Tester.ext, Tester.eval, Tester.eval_nat.)

*Needs:* Mathlib `Module.Flat`; AdicSpacesPartIV Layer F1 (its section on weak completeness relative
to a subring: weak completeness of the weak completion, its extension property and the regularity of
`p` on it); and the section of AbelianDualityAndLiftingPartII that the Dependencies of this layer list
for this clause (weak completions and test rings).

**(e) Jets.** If `A` is a formally smooth `R`-algebra (Mathlib `Algebra.FormallySmooth`) with an
`R`-algebra section `ε : A → R`, then `A/(ker ε)^m` is a projective `R`-module for every `m`; if `A` is of
finite type over `R`, it is finite over `R`. Route T2: with `I = ker ε`, a polynomial ring
`P = R[X_s : s ∈ G]` mapping `X_s` to `a_s − ε(a_s)` for a generating family `(a_s)` of `A` maps onto `A`
and `(X)^m` into `I^m`, so `P/(X)^m → A/I^m` is onto, with kernel inside the nilpotent ideal `(X)/(X)^m`;
formal smoothness lifts `A → A/I^m` to `ψ : A → P/(X)^m`, which sends `I` into `(X)` and so `I^m` to `0`;
hence `A/I^m` is a direct summand of the free `R`-module `P/(X)^m`, with a finite basis when `G` is
finite. (OAI26lib, WeakCompletion/JetProjective.lean: jet_projective, jet_finite.)

**Checks.**
- `m = 0` gives the zero module and `m = 1` gives `R`.
- Formal smoothness is needed: `A = ℤ[x]/(2x)` over `ℤ` with `ε(x) = 0` gives `A/(x)² = ℤ ⊕ (ℤ/2)x`,
  which has torsion and is not projective.

*Needs:* Mathlib `Algebra.FormallySmooth`, `Module.Projective`, `MvPolynomial`.

**(f) Fibrewise injectivity.** Let `R` be a Noetherian ring, `M` and `N` flat `R`-modules and
`f : M → N` an `R`-linear map with `K ⊗ f` injective for every field `K` over `R`. Then `L ⊗ f` is
injective for every `R`-module `L`, and `f` is injective. Route T1, written in full: for `L` finite,
induction along a filtration with quotients `R/𝔭`, `𝔭` prime (Mathlib
`IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`: a property of finite modules over a
Noetherian ring that holds for the zero module and for every `R/𝔭`, and passes from the outer terms of a
short exact sequence to its middle term, holds for every finite module); `R/𝔭` embeds in its fraction
field `K`, and `K ⊗ M ← (R/𝔭) ⊗ M` is injective by flatness of `M`, so `(R/𝔭) ⊗ f` is injective; a
short exact sequence `0 → L′ → L → L″ → 0` stays exact after `⊗ M` and `⊗ N` (flatness), and the snake
argument passes injectivity from `L′`, `L″`
to `L`. For general `L`, an element `x` of `L ⊗ M` with `(L ⊗ f)(x) = 0` comes from some `x₀ ∈ L₀ ⊗ M`
with `L₀ ⊂ L` finitely generated; the image of `(L₀ ⊗ f)(x₀)` in `L ⊗ N` is `0` and `L₀ ⊗ N → L ⊗ N` is
injective by flatness of `N`, so `(L₀ ⊗ f)(x₀) = 0`, hence `x₀ = 0` by the finite case and `x = 0`. Then
`L = R`. (OAI26lib, WeakCompletion/Fiberwise.lean: injective_lTensor, injective.)

**Checks.**
- `R = ℤ`, `f = 2 : ℤ → ℤ` is injective but `𝔽_2 ⊗ f = 0` is not, and `(ℤ/2) ⊗ f = 0`: the fibre
  hypothesis is what gives injectivity after every tensor product.
- Over the zero ring there is no field over `R`, the hypothesis is empty, and `M = N = 0`.

*Needs:* Mathlib `IsNoetherianRing`, `Module.Flat`,
`IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`.

**(g) Taylor coefficients.** Let `R` be Noetherian and `A` a smooth `R`-algebra with an `R`-algebra
section `ε` such that `k ⊗_R A` is a domain for every field `k` over `R`, and let `p` be a natural number.
- (i) An element of the dagger ring of `A` whose image in the dagger ring of `A/(ker ε)^m` is `0` for every
  `m` is `0`.
- (ii) If `R → S` is an injective map of weakly complete rings, the dagger ring of `A` maps injectively to
  that of `S ⊗_R A`.

Route T2. (i) A dagger ring is `p`-adically separated and reduces modulo `pⁿ` to the ring it completes
(clause (a) of the section on weak completeness relative to a subring at the end of AdicSpacesPartIV
Layer F1), so it suffices to show that the image of the element in `A_n` is `0` for every `n`. That
image lies in `⋂_m (ker ε)^m·A_n`; by Krull's intersection theorem
(Mathlib `Ideal.mem_iInf_smul_pow_eq_bot_iff`) it is killed by some `1 − r` with `r ∈ ker ε`, and
multiplication by `1 − r` is injective on `A_n`, by (f) applied to multiplication by `1 − r` on `A`
(injective on each fibre `k ⊗ A`, a domain in which `1 − r` is nonzero since `ε(1 − r) = 1`) tensored
with `R_n`. (ii) By (i) it suffices to check after `A/(ker ε)^m`, which is finite projective over `R` by
(e); for a finite projective `R`-algebra `B` the dagger ring of `B` is `B` itself (`B` weakly complete by
(a)), and `B → S ⊗_R B` is injective. (OAI26lib, WeakCompletion/Taylor.lean: jet_ext,
injective_map_includeRight.)

**Checks.**
- The domain hypothesis is needed: `A = R × R = R[x]/(x² − x)` (étale) with `ε(x) = 0` over `R = ℤ_p`
  has `(ker ε)^m = (x)` for all `m ≥ 1`, `A† = A`, and `x ≠ 0` maps to `0` in every `A/(ker ε)^m`; the
  fibre `k × k` is not a domain.

*Needs:* (a), (e), (f); Mathlib `IsNoetherianRing`, `Algebra.Smooth`,
`Ideal.mem_iInf_smul_pow_eq_bot_iff`; AdicSpacesPartIV Layer F1 (its section on weak completeness
relative to a subring); and the section of AbelianDualityAndLiftingPartII that the Dependencies of
this layer list for this clause (weak completions and weakly complete rings).

**(h) Descent.** A ring map `a : K → A` is *Taylor-good* if it is smooth, has a ring retraction
`A → K`, and `A ⊗_K k` is a domain for every field `k` over `K`. For every natural number `p`:
- (i) for a tester of `(s, a)` with `a` Taylor-good, `R` dagger-finite, `S` a test ring and `ρ : R → S`
  injective, there are a test ring `T`, an injective ring map `W → T` and a map `S → T` compatible with
  `ρ` and `i`;
- (ii) for `K` dagger-finite, `R` weakly complete and `w ∈ W`, there are a dagger-finite ring `B`,
  `s′ : K → B` and an injective `ρ : B → R` with `ρ∘s′ = s`, a tester for `(s′, a)` and an element `w′`
  of its test ring mapped to `w` by a map compatible with `ρ`, `i` and `x`.

Route T2: (i) `T` is the dagger ring of `S ⊗_R Alg` (a test ring by (d) and flatness), with (g)(ii) for
injectivity (a dagger-finite ring is Noetherian and weakly complete, AbelianDualityAndLiftingPartII
§1.1(a)); (ii) `w` is a series in finitely many elements of `Alg`, each built from finitely many
elements of `R`; a dagger-finite subring of `R` containing them and `s(K)`
(AbelianDualityAndLiftingPartII §1.1(a)) carries the series. (OAI26lib, WeakCompletion/Descend.lean:
TaylorGood, extend_test, descend.)

*Needs:* (d), (g); Mathlib `Algebra.Smooth`; and the section of AbelianDualityAndLiftingPartII that the
Dependencies of this layer list for this clause (test rings and dagger-finite rings).

**(i) Lifting points.** For every natural number `p`, let `R` be weakly complete at `p`, `φ : R → S` onto
with kernel in the radical of `pR`, `X → Spec k` smooth and quasi-projective, and `s : k → R`. Every
`S`-point of `X` over `φ∘s` lifts to an `R`-point over `s`. Hence for a commutative group `A` over
`Spec k` that is smooth and quasi-projective, in particular an abelian scheme, and for the total space
`E` of a universal vector extension of an abelian scheme (AbelianDualityAndLiftingPartII §1.2(c)), the
maps `A(s) → A(φ∘s)` and `E(s) → E(φ∘s)` are onto. Route T2: `X` has an ample line bundle (it is
quasi-projective over an affine scheme), so Jouanolou's device gives an affine scheme `Y` and a morphism
`Y → X` that is a torsor under a vector bundle, Zariski-locally on `X` an affine space `𝔸^m_U → U`,
through which every morphism from an affine scheme to `X` factors (SchemeAndStackFoundations §4.27;
Jou73, Lemme 1.5; Asok09, Proposition 4.3 and Remark 4.4); the coordinate ring of `Y` is a smooth
`k`-algebra and the `S`-point factors through `Y`, where it lifts by the lifting of smooth algebras over
weakly complete rings (AbelianDualityAndLiftingPartII §3.5(d), second statement); for `E`, lift the
image in `A`, then correct by a vector point, `φ` being onto. This is the case of (j) for the henselian
pair `(R, ker φ)`: `ker φ` lies in the Jacobson radical of `R` (it lies in the radical of `pR`, and every
`1 − pa` is a unit), maps from smooth `R`-algebras to `S` lift along `φ` (AbelianDualityAndLiftingPartII
§3.5(d), second statement, with `A = R`), and such a surjection has a henselian kernel
(AbelianDualityAndLiftingPartII §2.3(a)). (OAI26lib,
WeakCompletion/LiftPoint.lean: WC.smooth_lift_point, WC.smooth_lift_agp, WC.smooth_lift_av,
WC.smooth_lift_uve; NumberTheory/Transcendence/PeriodRelations/LocalMotives/Pair/AffineLift.lean for
the device.)

*Needs:* (j); Mathlib `Algebra.Smooth`; SchemeAndStackFoundations §4.27 (Jouanolou's device);
AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring: the units
`1 − pa`); and the sections of AbelianDualityAndLiftingPartII that the Dependencies of this layer list
for this clause (universal vector extensions, henselian surjections, and lifting along surjections out
of weakly complete rings).

**(j) Lifting points along henselian pairs.** Let `(R, I)` be a henselian pair (Mathlib
`HenselianRing R I`), `s : k → R` a ring map and `X` smooth and quasi-projective over `Spec k`. Prove:
every point of `X` over the composite `k → R → R/I` lifts to a point over `s`; hence the maps
`A(s) → A(k → R/I)` and `E(s) → E(k → R/I)` of (i) are onto along every henselian pair. Route, written
here: Jouanolou's device (SchemeAndStackFoundations §4.27) gives an affine scheme `Y = Spec B` and a
smooth morphism `Y → X` that is a torsor under a vector bundle, so that `B` is smooth over `k`, and
every morphism from an affine scheme to `X` factors through `Y → X` (the torsor pulled back to an affine
scheme is trivial); so the point lifts to `y : B → R/I` over `k`; `B ⊗_k R` is smooth over `R` and `y`
gives an `R`-algebra map `B ⊗_k R → R/I`, which lifts to `R` by *henselian_smooth_lifting* of
SchemeAndStackFoundations §0.14; compose with `Y → X`. For `E`, lift the image in `A` and correct by a
vector point, `R → R/I` being onto. (i) is the case `I = ker φ`, `(R, ker φ)` being henselian for `R`
weakly complete and `ker φ` in the radical of `pR`, as the route of (i) shows from
AbelianDualityAndLiftingPartII §§2.3(a) and 3.5(d).

**Checks.**
- `X = 𝔾_m = Spec ℤ[x, x⁻¹]` over `k = ℤ`: along the henselian pair `(ℤ_5, (5))` every unit of `𝔽_5`
  lifts to a unit of `ℤ_5`; along the pair `(ℤ, (5))`, which is not henselian, the point `2` of
  `𝔾_m(𝔽_5) = 𝔽_5^×` has no lift, the units `±1` of `ℤ` reducing to `1` and `4`.

*Needs:* Mathlib `HenselianRing`, `Algebra.Smooth`; SchemeAndStackFoundations §§0.14 and 4.27 (the
lifting of smooth algebras along henselian pairs and Jouanolou's device); and the section of
AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this clause (universal vector
extensions).

### 1.5 The box algebra

Let `R` be a ring, `I` a finite set, `p > 1` an integer and `a : I × I → R`. Define
`K(a) = R[x_i : i ∈ I]/(x_i^p − Σ_j a_ij x_j)`, and call the monomials `∏ x_i^(b_i)` with `0 ≤ b_i < p`
the *box monomials*; there are `p^|I|` of them. Prove: `K(a)` is free over `R` with basis the box
monomials; in particular the `x_i` are linearly independent over `R`. The `R`-algebra maps from `K(a)` to
an `R`-algebra `S` are the solutions `y ∈ S^I` of `y_i^p = Σ_j a_ij y_j`. The statement uses nothing
about groups, and 2.3(h) needs it. The ideal is `boxIdeal`, the algebra `BoxAlgebra`,
and the basis statement is `exists_basis_boxMonomials`.

Route T1. If `R = 0`, `K(a)` and every `R`-module are `0`, and the classes of the box monomials form a
basis; so let `R ≠ 0`. Fix a monomial order refining the total degree. The leading term of
`g_i = x_i^p − Σ_j a_ij x_j` is `x_i^p`, with coefficient `1`; this is where `p > 1` enters. With
`L_i = Σ_j a_ij x_j`, the S-polynomial of `g_i` and `g_j` (`i ≠ j`) is
`x_j^p g_i − x_i^p g_j = L_j g_i − L_i g_j`. A product `q·g_i` with `q ≠ 0` has leading monomial that of
`q` times `x_i^p`, the leading coefficient of `g_i` being `1`. If `L_i` or `L_j` is `0`, the S-polynomial
is `0` or a single such product, `L_j g_i` or `−L_i g_j`, and has remainder `0`. If both are nonzero, the
two products have distinct leading monomials (the exponent of `x_i` is at least `p` in the first and at
most `1` in the second), so neither cancels the other's leading term and it has remainder `0`.
By Buchberger's criterion for leading coefficients that are units (Tau Ceti
`MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`) the `g_i` form a Gröbner basis
of the ideal they generate; its standard monomials, those divisible by no `x_i^p`, are the box
monomials, and their classes form a basis of the quotient (Tau Ceti
`MonomialOrder.IsGroebnerBasis.basisQuotient`). The description of the maps to `S` is the universal
property of the polynomial ring and of the quotient. The formal library proves the basis statement
through an `R`-linear normal form on `R[x]` that is the identity on box monomials and vanishes on the
ideal (OAI26lib, CrystallineCohomology/Box.lean: Box, inside, boxEquiv, card_box, eqn, ideal, AlgebraK,
proj, mon, independent, span, basis, x, independent_x, Solves, solves_x, exists_map, ext.)

Comparison. Over a field `K` of characteristic `p`, `Spec K(a)` is the elementary unipotent group
`U(M)` of AdditivePolynomialsAndWoundUnipotentGroups §3.3 for `M = K^I` with `F·m_i = Σ_j a_ij m_j`, the
kernel of `y ↦ (y_i^p − Σ_j a_ij y_j)_i` on `𝔾_a^I`. Tau Ceti's `TauCeti.AlphaP.powerBasis` is the case
`|I| = 1`, `a = 0` over a ring of characteristic `p` (the coordinate ring of `α_p`), and Tau Ceti's
`MonomialOrder.IsGroebnerBasis.basisQuotient` is the general statement on standard monomials that the
route applies. The statement here holds over every ring and for every integer `p > 1`.

**Checks.**
- `I = {1}`, `p = 2`: `R[x]/(x² − a x)` is free on `1, x`, and its `R`-algebra maps to `R` are the
  solutions of `y² = ay`: `0` and `a` when `R` is a domain, while over `R = ℤ/4` with `a = 0` they are `0`
  and `2`.
- `p > 1` is needed: for `p = 1`, `|I| = 1`, `a = 1` and `R = ℤ` the relation is `x − x = 0`,
  `K(a) = ℤ[x]`, which is not free of rank `1^1 = 1`: `1` and `x` are linearly independent over `ℤ`, and
  a free `ℤ`-module of rank one has no two independent elements. (Over `R = 0` the statement holds for
  every `p`, every module being `0`.)
- `R = 𝔽_p`, `|I| = 1`, `a = 1`: `K(a) = 𝔽_p[x]/(x^p − x) ≅ 𝔽_p^p`, with `p` maps to `𝔽_p`, the
  solutions of `y^p = y`.
- `I = ∅`: `K(a) = R`, free on the one empty monomial, and `p^0 = 1`.
- Two variables, `p = 2`, `a = [[0, 1], [1, 0]]` over `ℤ`: the relations `x₁² = x₂`, `x₂² = x₁` give
  the basis `1, x₁, x₂, x₁x₂` of rank `4 = 2²`; then `x₁⁴ = x₂² = x₁`, so the maps to a field are the
  pairs `(y, y²)` with `y⁴ = y`, four of them over `𝔽_4`, as the description of the maps requires.

*Needs:* Mathlib `MvPolynomial`, `Module.Basis`, `Ideal.Quotient`; Tau Ceti
`MonomialOrder.IsGroebnerBasis.basisQuotient`,
`MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`.

### 1.6 Derivations of weak completions

Let `A` be a ring, `C ⊂ A` a subring, `p` a natural number and `W` the weak completion of `A` relative to
`C` at `p` (AbelianDualityAndLiftingPartII §1.1(a)), with its map `A → W`; for `C = A` it is the
`p`-adic completion of `A`. Prove: every derivation `d : A → A` with `d(C) ⊂ C` extends to exactly one
derivation of `W` compatible with `A → W`. This statement belongs in AdicSpacesPartIV Layer F1, after
the section on weak completeness relative to a subring that ends that layer and that
AbelianDualityAndLiftingPartII §1.1(a) cites; it is stated here, as a section of its own, and 1.1(c)
uses it. For `C = A` it is Tau Ceti's `Derivation.liftAdicCompletion`, with uniqueness
`Derivation.eq_liftAdicCompletion`, for the ideal `pA`.

Route, written here. `d(p) = 0`, so `d(pⁿA) ⊂ pⁿA` and `d` induces derivations `d_n` of the rings
`A/pⁿA`, compatible in `n`. For a sequence `(x_m)` of linear growth over `C` with finite set `s`, the
sequence `(d x_m)` has linear growth over `C` with the finite set `s ∪ d(s)`: by the Leibniz rule and
`d(C) ⊂ C`, `d` of a `C`-multiple of a product of at most `m + 1` elements of `s` is a sum of
`C`-multiples of products of at most `m + 1` elements of `s ∪ d(s)`. So the product of the `d_n`, a
derivation of `∏_n A/pⁿA`, maps `W` (the elements that are reductions of partial sums of one sequence of
linear growth) into itself, and restricts to a derivation of `W` extending `d`. Uniqueness: the
difference `D` of two extensions is additive, vanishes on the image of `A`, and `W = A + pⁿW` because
`W/pⁿW = A/pⁿA`; so `D(W) ⊂ pⁿW` for every `n`, and `W` is `p`-adically separated (both facts are clause
(a) of the section on weak completeness relative to a subring at the end of AdicSpacesPartIV Layer F1,
`W` being weakly complete). The formal library
has the extension for weak completions relative to a subring and for `p`-adic completions (OAI26lib,
LaurentSeries/Weak.lean: growth_derivation, weakDAdd, weakD, weakD_in; LaurentSeries/Completion.lean:
deriv).

**Checks.**
- `A = ℤ[T, T⁻¹]`, `C = ℤ`, `d = T d/dT`: the extension is the `δ` of 1.1(c), with
  `δ(Σ_m p^m T^m) = Σ_m m p^m T^m`, the series of `pT/(1 − pT)²`.
- `C = A = ℤ[T]`, `d = d/dT`: the extension to the `p`-adic completion acts termwise, sending
  `Σ_m p^m T^m` to `Σ_m m p^m T^(m−1)`; in `GW` (`C = ℤ`) the same series has the image
  `p/(1 − pT)²` under `d/dT`, while `δ = T d/dT` gives `pT/(1 − pT)²`.

*Needs:* Mathlib `Derivation`; AdicSpacesPartIV Layer F1 (its section on weak completeness relative to
a subring: the quotients of the weak completion modulo `pⁿ` and its separatedness); and the section of
AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this section (weak
completions relative to a subring).

### Examples

- `1/(1 − pT) ∈ GW` with `c_i = p^i` for `i ≥ 0`, support `1`, `ev_1` equal to `1/(1 − p)` and
  `δ(1/(1 − pT)) = pT/(1 − pT)²`.
- The window rule of 1.1(k)(iii) at `p = 2`, `n = 1`, `b = T`, `j = 2`.
- The box algebra `𝔽_p[x]/(x^p − x) ≅ 𝔽_p^p`.

### Dependencies

1.1(a) and 1.1(b) use NeronModelsAndHeights §1.1 (clause (a)); 1.1(c) uses 1.6,
AbelianDualityAndLiftingPartII §1.1 (clauses (a) and (b)) and the section on weak completeness relative
to a subring at the end of AdicSpacesPartIV Layer F1 (its clause (a)); 1.1(e) uses
AbelianDualityAndLiftingPartII §1.1 (clause (a)) and that section of AdicSpacesPartIV Layer F1; 1.1(j)
uses AbelianDualityAndLiftingPartII §1.1 (clause (a)); 1.1(f), 1.1(g), 1.1(h), 1.1(i) and 1.1(l) use
AbelianDualityAndLiftingPartII §1.1 (clause (b)); 1.1(d) and 1.1(k) use the libraries and earlier clauses
of their section. 1.2(a)–(d), 1.2(g) and 1.2(h) use AbelianDualityAndLiftingPartII §1.1 (clause (a)), and
1.2(a)–(d) and 1.2(g) also the section on weak completeness relative to a subring at the end of
AdicSpacesPartIV Layer F1 (its clause (a): the integral clause, the extension property, the quotients
modulo `pⁿ`, the weak completeness and separatedness of the weak completion and the regularity of `p` on
it); 1.2(e) and 1.2(f) use only Mathlib; 1.2(i) uses AbelianDualityAndLiftingPartII §§1.2, 2.3 and 3.5
(clause (c) of the first, clause (a) of the second and clause (d) of the third), that section of
AdicSpacesPartIV Layer F1 (the units `1 − pa`), SchemeAndStackFoundations §4.27 (Jouanolou's device) and
clause (j) of its section; 1.2(j) uses SchemeAndStackFoundations §§0.14 and 4.27 and
AbelianDualityAndLiftingPartII §1.2 (clause (c)). 1.5 uses Mathlib and Tau Ceti; 1.6 uses
AbelianDualityAndLiftingPartII §1.1 (clause (a)) and that section of AdicSpacesPartIV Layer F1 (its
clause (a)).

## Layer 2: Maps on universal vector extensions

### 2.3 Homomorphisms of fibres, universal lifts, coordinates and the two maps

Throughout, `A` is a commutative group over `Spec k` and `A(s)` its group of `R`-points over
`s : k → R`. In (b), (h) and (i), `p = 0` in `R`, `Frob` is `x ↦ x^p` on any ring of characteristic `p`,
and `t = Frob∘s`.

**(a) Tangent maps.** Tangent modules `Tan_s A` are those of AbelianDualityAndLifting §1.1(g): the kernel
of reduction on points over `R[ε]`, an `R`-module through `ε ↦ aε`. Prove: a homomorphism of fibres
`f : (A, s) → (B, t)` induces an `R`-linear map `Tan_s A → Tan_t B` (its component at `R → R[ε]` on
points reducing to `0`); `f ↦` this map is additive and respects identities, composition and base change;
and it commutes with the logarithm (a point over `R[ε]` minus the lift of its reduction). Route T2.
(OAI26lib, WeakCompletion/HomTan.lean: thickOver, thickEquiv, TanAt, ofOver.)

*Needs:* 1.2(a); Mathlib `DualNumber`; AbelianDualityAndLifting §1.1 (clause (g): tangent modules); and
the section of AbelianDualityAndLiftingPartII (homomorphisms after base change) that the Dependencies of
this layer list for this clause.

**(b) Frobenius and Verschiebung on fibres.** `Fr : (A, s) → (A, t)` has as component at `j : R → T` the
map `A(Frob_T)`, since `Frob_T∘j∘s = j∘t`. For a homomorphism of fibres `f : (A, s) → (B, s′)` let
`f^(p) : (A, Frob∘s) → (B, Frob∘s′)` be its base change along `Frob_R` (its component at `j` is that of
`f` at `j∘Frob_R`). Prove: `Fr_B∘f = f^(p)∘Fr_A`; `Fr` commutes with base change and has tangent map `0`
(Frob on `R[ε]` sends `ε` to `ε^p = 0`). For `A` smooth over `k`, `V : (A, t) → (A, s)` has as components
the Verschiebung of AbelianDualityAndLifting §3.5(a); prove `V∘Fr = p` on `(A, s)`, `Fr∘V = p` on
`(A, t)`, that `V` commutes with base change, and that `V_B∘f^(p) = f∘V_A` for homomorphisms of fibres
`f` between smooth groups. Route T2: `Fr∘V = p` and the naturality of `V` follow from `V∘Fr = p` by
cancelling `Fr` on the right: two homomorphisms of fibres agreeing after `Fr` agree, because every point
over `j∘t` becomes, after a faithfully flat extension of `T`, the image under `Fr` of a point over `j∘s`
(`A` smooth), and points inject under faithfully flat extension. (OAI26lib, WeakCompletion/Fro.lean:
fro, fro_char, fro_over; WeakCompletion/HomFrob.lean: fr, fr_pt, fr_bc, fr_natural, fr_tan, versch,
versch_pt; WeakCompletion/HomVersch.lean: fr_lift, versch_fr, cancel_fr, fr_versch, versch_natural.)

**Checks.**
- On `A = 𝔾_a` over `𝔽_p`, `Fr` is `x ↦ x^p` and `V = 0` (`V∘Fr = p = 0`); on `A = 𝔾_m`, `Fr` is
  `x ↦ x^p` and `V` is the identity of the points (`V∘Fr = p` is the `p`-th power map).

*Needs:* (a); Mathlib `Module.FaithfullyFlat`; AbelianDualityAndLifting §3.5 (clause (a): Verschiebung);
and the section of AbelianDualityAndLiftingPartII (homomorphisms after base change) that the Dependencies
of this layer list for this clause.

**(c) Over a base change.** If `B` is the base change of `A` along `s` and `C` that of `B` along the
absolute Frobenius of `Spec R`, then under the identification of homomorphisms of fibres with
homomorphisms of groups over `Spec R` (AbelianDualityAndLiftingPartII §1.1(c)), `Fr` is the relative
Frobenius `B → C` and, for `A` smooth, `V` is the Verschiebung `C → B`. Route T2. (OAI26lib,
CrystallineCohomology/VerschCart.lean: spFro, frTargetCart, fr_toHom, versch_toHom.)

*Needs:* (b); AbelianDualityAndLifting §3.5 (clause (a): Frobenius and Verschiebung); and the section of
AbelianDualityAndLiftingPartII (homomorphisms after base change and their Cartesian description) that the
Dependencies of this layer list for this clause.

**(d) The universal lifting problem.** Data: `s : K → R`; a commutative group `A` over `Spec K`; a vector
extension `U` of `A` of rank `n` (AbelianDualityAndLiftingPartII §1.2(b): a group `E` over `Spec K`,
`q : E → A` onto on points, and injective homomorphisms `i : Tⁿ → E(·)` onto the kernel of `q`, natural in
`T`); a class of test rings (a parameter: the points below are taken only at test rings `T` with
`j : R → T`); a set `ι`. A *problem* `P` assigns to each `(T, j)` an abelian group `Y(T, j)` and a
subgroup `Γ(T, j) ⊂ A(j∘s) × Y(T, j)` projecting onto `A(j∘s)`; an injective additive
`vec : T^ι → Y(T, j)` whose image is the fibre of `Γ` over `0`; and to each map `φ : T → D` of test rings
with `φ∘j = j′` an additive map `Y(T, j) → Y(D, j′)` compatible with `vec` (`φ` on coordinates), with `Γ`
(with `A(φ)` on the first factor) and with composition. So `x ↦` (the fibre of `Γ` over `x`) is a
homomorphism `A(j∘s) → Y(T, j)/vec(T^ι)`: `P` is an extension of `A` by the vector group on `ι`, given by
its graph. A *solution* assigns to each `(T, j)` a homomorphism `F : E(j∘s) → Y(T, j)`, natural, with
`(q z, F z) ∈ Γ`, and with `F(i(v)) = vec(m) ⇒ F(i(rv)) = vec(rm)` for `r ∈ T`. *Theorem*: if `U` is
universal for these test rings and `s` (AbelianDualityAndLiftingPartII §1.2(c)), every problem has
exactly one solution, and `F(i(v)) = vec(Lv)` for a `T`-linear `L : Tⁿ → T^ι`. Route T2, the formal
library's: choose for each `x` a `y` with `(x, y) ∈ Γ`, `0` for `x = 0`; the failure of naturality of the
choice is, coordinate by coordinate in `ι`, a normalised cocycle of AbelianDualityAndLiftingPartII
§1.2(c); universality splits each cocycle and the corrected choice is natural and affine along vectors;
additivity and uniqueness follow from rigidity: a natural scalar function on `E` vanishing at `0` and
affine along vectors is `0`, and a natural function on `E × E` invariant under vectors in each factor
descends to `A × A` and is then constant. (OAI26lib, InfinitesimalLifting/UniversalLift.lean: Problem,
Solution, Solution.ext, IsUniversal.zero, IsUniversal.zero₂, unvec, vec_unvec.)

*Needs:* the section of AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this
clause (vector extensions with coordinates, normalised cocycles, universality).

**(e) Maps of universal vector extensions.** Let `U`, `U′` be universal vector extensions (all rings as
test rings) of `A` over `(k, s)` and `B` over `(l, t)`. Prove: every homomorphism of fibres
`f : (A, s) → (B, t)` has exactly one lift `f̃ : (E, s) → (E′, t)` with `q′∘f̃ = f∘q` and
`f̃(i(v)) = i′(L_f v)` for a `T`-linear `L_f : Tⁿ → T^(n′)` at every `(T, j)`; `f ↦ f̃` is additive and
respects identities, composition and base change; and `L_f` commutes with ring maps. Route T2: (d) with
`Y = E′(j∘t)` and `Γ` the pairs `(x, y)` with `q′(y) = f(x)`. (OAI26lib, InfinitesimalLifting/MapOver.lean:
Lifts, exists_lifts, Lifts.unique, mapOver, onVecOver, p_mapOver, mapOver_i, mapOver_id, mapOver_comp,
mapOver_bc; CrystallineCohomology/Here.lean: here.)

Comparison. AbelianSchemesAndArithmeticModuli §A4.2 states the universal extension `E(A)` of an abelian
scheme by `V(ω_{A^∨})` among vector extensions whose kernel maps are induced by `O_S`-linear maps, an
additive polynomial on the kernel not being admitted. The universal vector extensions here are those of
AbelianDualityAndLiftingPartII §1.2(c), universal over all rings as test rings; by the Comparison of
that section, a vector extension with coordinates of rank the relative dimension is universal exactly
when the linear map `u : ω_{A^∨} → Kⁿ` that §A4.2 attaches to it is an isomorphism, and then the
homomorphism of extensions `E(A) → E` over `id_A` is an isomorphism. Under it, the lift `f̃` of (e) of a
homomorphism over `f` is the homomorphism of extensions over `f` that the universal property of §A4.2
gives, both being the only lifts whose kernel maps are linear. The map `pc` of (h) restricts
on the vector part to `v ↦ v^(p) − Mv`, an additive polynomial, so it is not a map of vector extensions
in the sense of §A4.2; the last Check of that section builds a map of this shape for an elliptic curve
`C` over `𝔽_p`, `E(C) → 𝔾_a` restricting to `t ↦ t^p − at` on the kernel.

*Needs:* (d); and the section of AbelianDualityAndLiftingPartII that the Dependencies of this layer list
for this clause (universal vector extensions).

**(f) Dimensions.** For a universal vector extension `U` of rank `n` of `A` and every ring map from `k` to
a field `K`, the Lie algebra of `A` over `K` has dimension `n` and that of `E` dimension `2n`; a group over a
field that is a base change of `A` has dimension `n`. Lie algebras over a field are those of
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1. Route T2: the tangent sequence of (g) over `K`.
(OAI26lib, CrystallineCohomology/UVDim.lean: lie_finrank_eq_rdim, lie_finrank_E, lie_finrank, dim_cart;
NumberTheory/Transcendence/Geo/Smooth/Rdim.lean; NumberTheory/Transcendence/MixedTate/AV/Coords.lean.)

*Needs:* (g); DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; and the section of
AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this clause (universal vector
extensions).

**(g) Coordinates.** A *tangent basis* of a group `G` over `Spec k` indexed by `I` is a family, for all
`s : k → R`, of `R`-linear isomorphisms `Tan_s G ≅ R^I`, natural in `R`. Prove the *tangent sequence*:
`v ↦ i(εv)` (a point over `R[ε]` reducing to `0`) is an injective `R`-linear map `Rⁿ → Tan_s E`, and
`0 → Rⁿ → Tan_s E → Tan_s A → 0` is exact. *Coordinates* for `U` consist of a tangent basis of `A` indexed
by `{1, …, n}` and one of `E` indexed by two copies `{1, …, n} ⊔ {1, …, n}`, such that for every `s` the
first block of coordinates of `x ∈ Tan_s E` is the coordinate vector of the image of `x` in `Tan_s A`, and
the coordinates of `i(εv)` are `(0, v)`. Prove: for `G` smooth over `k`, every finite basis of `Tan` at the
identity of `k` extends to a tangent basis; if `k` is nonzero and that module is free, a tangent basis
exists, indexed by `{1, …, d}` where `d` is the rank of `Tan_s G` for any `s` into a nonzero ring. Route
T2: base change of tangent modules: for `G` smooth over `Spec k`, `s : k → R` and `φ : R → R′`, `Tan_s G`
is finite projective over `R` and the semilinear map `Tan_s G → Tan_(φ∘s) G` of
AbelianDualityAndLifting §1.1(g) induces `R′ ⊗_R Tan_s G ≅ Tan_(φ∘s) G`, because `Tan_s G` is, naturally
in `R`, the module of sections over `Spec R` of the pullback of `Lie(G)`, that is `Hom_R(s^*ω_G, R)`
(FunctorOfPoints §5.1, its comparison with the sheaf of differentials at the zero point over `s`, gives
the `R`-linear identification; JetSchemesAndArcSpaces §5.2 with `m = 0`, by which the kernel of
`J_1 G → G` is the vector group of `ω_G`, gives it naturally in the base) and `ω_G` and `Lie(G)` are
locally free of finite rank, compatibly with base change (NeronModelsAndSemistableAbelianVarieties
§1.13); applied with `(R, s) = (k, id)`. (OAI26lib,
CrystallineCohomology/TanI.lean: tanI,
tanI_injective, tan_exact, tan_surjective; CrystallineCohomology/Coord.lean: Coord;
CrystallineCohomology/TanBasis.lean: TanBasis, basis; CrystallineCohomology/TanBasisLift.lean:
exists_from_global, exists_tanBasis, exists_tanBasis_of_finrank; LieAlgebras/BC.lean.)

**Checks.**
- For an elliptic curve (`n = 1`), `Tan_s E` is free of rank `2` with coordinates `(Lie, vector)`, and
  `i(εv)` has coordinates `(0, v)`; the block convention matches the matrices `D` and `E` of 1.1(l).

*Needs:* (a); AbelianDualityAndLifting §1.1 (clause (g): tangent modules); FunctorOfPoints §5.1 (the
comparison of tangent spaces with the sheaf of differentials); JetSchemesAndArcSpaces §5.2 (the kernel
of `J_1 G → G` as the vector group of `ω_G`); NeronModelsAndSemistableAbelianVarieties Layer 1 (its
section on the Lie bundle of a smooth group scheme); and the section of AbelianDualityAndLiftingPartII
that the Dependencies of this layer list for this clause (vector extensions with coordinates).

**(h) The map `pc`.** Let `F̃r : (E, s) → (E, t)` be the lift (e) of `Fr`. For `x ∈ E(s)`, define
`pc(x) ∈ Rⁿ` by `i(pc x) = E(Frob)(x) − F̃r(R)(x)` in `E(t)` (the right side lies in the kernel of `q`,
because `q` commutes with both terms). Prove: `pc` is additive and natural, `pc(E(φ)x) = φ(pc x)` for
`φ : R → S`; on vector points `pc(i v) = v^(p) − Mv`, where `M ∈ M_n(R)` is the matrix of `L_Fr` at `R`
(column `j` is `L_Fr(e_j)`); after `φ : R → S`, `pc(i w) = w^(p) − φ(M)w` for `w ∈ Sⁿ`. *Totality*: if
`v ∈ Rⁿ` satisfies `w·φ(v) = 0` for every ring map `φ` from `R` to a local ring `S` and every `w ∈ Sⁿ`
with `pc(i w) = 0`, then `v = 0`. Route: the definition and the vector formula T1
(`E(Frob)(i v) = i(v^(p))` by naturality of `i`, and `F̃r(i v) = i(Mv)`); the rest T2. Totality: let
`S₀ = R[x₁, …, x_n]/(x_i^p − Σ_j M_ij x_j)` and `x` its tuple of generators, so `pc(i x) = 0` over `S₀`;
`x·v` vanishes in every localisation of `S₀` at a maximal ideal, hence in `S₀`; the `x_i` are linearly
independent over `R` by 1.5, so `v = 0`. (OAI26lib, CrystallineCohomology/PC.lean: exists_pc, pc, i_pc,
pc_i, pc_natural; CrystallineCohomology/VectorPC.lean: vecFr, pc_i_bc, pc_i_eq_zero_iff, totality.)

**Checks.**
- Totality needs local rings, not fields: for `n = 1` and `M = 0` (as for a supersingular elliptic curve
  over `𝔽_p`), the only solution of `w^p = 0` over a field is `w = 0`, so a "totality over fields" would
  allow `v = 1`; for `R` a field (`𝔽_p`, say), over the local ring `S = 𝔽̄_p[w]/(w^p)` the point `w`
  solves it and `w·v = 0` forces `v = 0`, the image of `v` in `S` being `0` or a unit. For `R = S` itself
  the sentence fails (`v = w^(p−1)` has `w·v = 0`), and totality is then carried by the local ring
  `S[u]/(u^p)` with the point `u`, for which `u·v ≠ 0`.
- `n = 0`: `Rⁿ = 0` and totality is empty; for `R = 0` no ring map goes to a local ring and `v = 0` holds
  anyway.

*Needs:* (b), (e), 1.5; Mathlib `IsLocalRing`.

**(i) The lift of Verschiebung.** Let `U` be a universal vector extension of an abelian scheme `A` over
`k` (`A` and `E` are smooth, AbelianDualityAndLiftingPartII §1.2(c)), and `Ṽ : (E, t) → (E, s)` the lift
(e) of `V`. Then `ṽ : A(t) → E(s)` is the unique additive map with `ṽ(q x) = Ṽ(R)(x)` for all `x ∈ E(t)`;
it exists because `q` is onto and `Ṽ(R)` kills the kernel of `q`, and is unique because `q` is onto.
Prove: `Ṽ` is the Verschiebung of `E`, and the Verschiebung of `E` kills vector points;
`q(ṽ y) = V(R)(y)`; `ṽ(A(Frob)(q x)) = p·x` for `x ∈ E(s)`; `ṽ` is natural in `R`; and `pc∘ṽ = 0`. Route:
the characterisation and `pc∘ṽ = 0` from the laws as written are T1; the rest T2. `V_E` satisfies the two
conditions of (e) for `V`: `q∘V_E = V∘q` (after a faithfully flat extension write the point as `Fr` of a
point and use `V∘Fr = p` on `E` and on `A`), and `V_E` kills vector points (after a faithfully flat
extension a vector point is `Fr` of a vector point, so `V_E` sends it to `p` times a vector point, which is
`0`); hence `Ṽ = V_E`; `ṽ(Frob(q x)) = V_E(Fr x) = p·x`; and
`i(pc(ṽ q x)) = Fr_E(V_E x) − F̃r(Ṽ x) = p·x − p·x`, since `F̃r∘Ṽ` is the lift of `Fr∘V = p`, which is
`p` by uniqueness. (OAI26lib, CrystallineCohomology/PC.lean: vtil; CrystallineCohomology/Vtil.lean:
versch_i, mapOver_versch, vtil_p, p_vtil, vtil_fr, vtil_natural, pc_vtil.)

*Needs:* (b), (e), (h); Mathlib `Module.FaithfullyFlat`; AbelianDualityAndLifting §3.5 (clause (a): the
Verschiebung of the smooth group `E`); and the section of AbelianDualityAndLiftingPartII (universal vector
extensions of abelian schemes) that the Dependencies of this layer list for this clause.

### Examples

- For `A = 0` (`n = 0`), `E = 0`, `pc` and `ṽ` are zero maps of zero groups.
- For an elliptic curve `C` over `𝔽_p` with `M = (m)`, `pc` on vector points is `w ↦ w^p − m w`: for
  ordinary `C` (`m ≠ 0`) its kernel over `𝔽̄_p` has `p` points, for supersingular `C` (`m = 0`) only `0`.

### Dependencies

2.3(a) uses 1.2(a), AbelianDualityAndLifting §1.1 (clause (g)) and AbelianDualityAndLiftingPartII §1.1
(clause (c)); 2.3(b) and 2.3(c) use AbelianDualityAndLifting §3.5 (clause (a)) and
AbelianDualityAndLiftingPartII §1.1 (clause (c)); 2.3(d) uses AbelianDualityAndLiftingPartII §1.2
(clauses (b) and (c)); 2.3(e) uses clause (d) of its section and AbelianDualityAndLiftingPartII §1.2
(clause (c)); 2.3(f) uses DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 and
AbelianDualityAndLiftingPartII §1.2 (clause (c)); 2.3(g) uses AbelianDualityAndLifting §1.1 (clause
(g)), FunctorOfPoints §5.1 (the comparison with the sheaf of differentials), JetSchemesAndArcSpaces
§5.2 (the kernel of `J_1 G → G`), NeronModelsAndSemistableAbelianVarieties §1.13 (the Lie bundle of a
smooth group scheme) and AbelianDualityAndLiftingPartII §1.2 (clause (b)), and its Check also uses
1.1(l); 2.3(h) uses 1.5; 2.3(i) uses AbelianDualityAndLifting §3.5 (clause (a)) and
AbelianDualityAndLiftingPartII §1.2 (clause (c)).

## Layer 3: The Artin–Schreier sequence

### 3.4 The Artin–Schreier sequence of a universal vector extension

*Headline.* For all rings `k` and `R`, every abelian scheme `A` over `Spec k` with a universal vector
extension `U` of rank `n` (AbelianDualityAndLiftingPartII §1.2(c); `q : E → A`, `i : Rⁿ → E`), every
prime `p` with `p = 0` in `R`, every `s : k → R` and `t = Frob∘s`:
- (1) `ṽ : A(t) → E(s)` is injective;
- (2) the image of `ṽ` is the kernel of `pc : E(s) → Rⁿ`;
- (3) if `R` is a strictly henselian local ring (Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`), `pc` is
  onto;
- (4) if `v ∈ Rⁿ` satisfies `w·φ(v) = 0` for every ring map `φ` from `R` to a local ring `S` and every
  `w ∈ Sⁿ` with `pc(i w) = 0`, then `v = 0`.

So `0 → A(t) → E(s) → Rⁿ` is exact for every `R` of characteristic `p`, and exact with `0` on the right
for `R` strictly henselian. The route uses the degree of Verschiebung of AbelianDualityAndLifting
§3.5(c): for every field `K` of characteristic `p`, every abelian variety `B` over `K` and its base change
`B′` along the `m`-th power of the absolute Frobenius of `Spec K`, the Verschiebung `B′ → B` is an
isogeny of degree `(p^m)^(dim B)`. The formal library proves that class given the rigidity class (Rig),
the class of the dual (AbelianDualityAndLifting §2.4) and the adjunction of Frobenius and Verschiebung
(AbelianDualityAndLifting §3.5(b)), and so through the resolution statement (R₀), as that roadmap
records; AbelianDualityAndLifting §3.5(c) states it with a complete route of its own. The collection's
instance of the headline takes that degree class as its one argument; the assembly
supplies it, and Lean accepts the resulting term, by the repository's own account. Status: the headline
T2 given the class of AbelianDualityAndLifting §3.5(c); (a)–(h) T2. (OAI26lib,
CrystallineCohomology/ASSpec.lean: class AS with the fields vtil_injective, exact_pc, pc_surjective,
totality; CrystallineCohomology/ASProof.lean: the instance under VerschDegree;
Assembly/BirchSwinnertonDyer.lean: Crystal.AS.functionBSD, taking VerschDegree.functionBSD;
AbelianVarieties/VerschSpec.lean: VerschDegree.)

The steps of the route; the box algebra, which (d) and (f) use, is 1.5, and the letter (c) is not used
in this section.

**(a) Fibrewise criterion.** Let `A`, `B`, `C` be smooth commutative groups over a scheme `S`,
`f : A → B` and `g : B → C` homomorphisms with `g∘f = 0`. Suppose that for every field `K`, every
`K`-point `σ` of `S` and every `K`-algebra `T`, `f` is injective on `T`-points over `σ` and its image there
is the kernel of `g`, and that `dim Lie C + dim Lie A = dim Lie B` at every field point. Then `g` is
smooth and `f` is a kernel of `g` (on points over every ring over `S`, `f` is injective with image the
kernel of `g`). Ingredients: a homomorphism of smooth groups whose differentials at all field points are
onto (bijective) is smooth (étale); an étale quasi-compact morphism bijective on `K`-points for every
field `K` is an isomorphism (a universally injective flat monomorphism that is onto; Tau Ceti
`AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective`). Route T2: `g` is smooth by the
dimension count at each field point; the map from `A` to the kernel of `g` (smooth, as a base change of
`g`) is étale and bijective on points over field points, hence an isomorphism. (OAI26lib,
CrystallineCohomology/ExactCriterion.lean: isIso_of_etale_of_bijective_field, Hom.smooth_of_d,
Hom.etale_of_d, Hom.isIso_of_fibre_pt, isKernel_of_fibre, smooth_isKernel_of_fibre;
NumberTheory/Transcendence/MixedTate/AV/HomSmooth.lean; NumberTheory/Transcendence/Geo/Point/Residue.lean.)

**Checks.**
- The dimension hypothesis is needed: for `A = 0`, `B = 𝔾_a`, `C = 𝔾_a²`, `f = 0` and `g = (id, 0)`, `f`
  is injective with image `0 = ker g` on all points, but `dim Lie C + dim Lie A = 2 ≠ 1 = dim Lie B`, and
  `g`, a closed immersion of positive codimension, is not smooth.
- `A = 0`, `B = C = 𝔾_a`, `g = id`: the hypotheses hold (`1 + 0 = 1`) and `g` is smooth with kernel `0`.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; Mathlib `AlgebraicGeometry.Smooth`,
`AlgebraicGeometry.Etale`; Tau Ceti
`AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective`; AbelianDualityAndLifting
§1.1 (clause (a): commutative groups over a base).

**(b) Kernels of isogenies.** For an isogeny `f : A → B` of groups over a field `k` (AbelianDualityAndLifting
§2.3) there are a finite `k`-algebra `R` with `dim_k R = deg f` and `x ∈ A(R)` over `k` with `f(x) = 0`
such that every `y ∈ A(T)` over `k` with `f(y) = 0` is the image of `x` under exactly one `k`-algebra map
`R → T`. A homomorphism of fibres over a field `K` *has kernel of order `d`* if the same property holds
with `dim R = d`, the kernel being then the finite group scheme `Spec R`, of order `d`. Prove: a
homomorphism of fibres that is an isogeny as a homomorphism of groups over `K`
(AbelianDualityAndLiftingPartII §1.1(c)) has kernel of order its degree, and is locally surjective for
the fpqc topology (every point over `j∘t` becomes an image after a faithfully flat extension of `T`); if a
homomorphism of fibres `g` is injective on points over every ring, a point whose image over a faithfully
flat `T`-algebra lies in the image of `g` lies in the image of `g` over `T` (faithfully flat descent of
points). Route T2. (OAI26lib, CrystallineCohomology/KernelAlgebra.lean: IsKernel.degree_eq_finrank,
exists_point_iso, of_point_iso, unique_map_of_point_iso, Isogeny.exists_kernel_algebra;
CrystallineCohomology/KernelRank.lean: HomOver.fpSurj_of_isogeny, KernelRank, kernelRank_of_isogeny,
HomOver.range_of_ff.)

*Needs:* Mathlib `Module.FaithfullyFlat`; AbelianDualityAndLifting §2.3 (isogenies and their degrees);
and the section of AbelianDualityAndLiftingPartII (homomorphisms after base change) that the Dependencies
of this layer list for this clause.

**(d) Primitive elements.** Let `K` be a field of characteristic `p`, `R` a commutative `K`-algebra with
`K`-algebra maps `Δ : R → R ⊗_K R` and `e : R → K`, and `w_i ∈ R` (`i ∈ I` finite) linearly independent
over `K` with `e(w_i) = 0` and `Δ(w_i) = w_i ⊗ 1 + 1 ⊗ w_i`. Prove: the box monomials in the `w_i` are
linearly independent over `K`; if moreover `dim_K R = p^|I|` and `w_i^p = Σ_j a_ij w_j` with `a_ij ∈ K`,
then `x_i ↦ w_i` is an isomorphism `K(a) ≅ R` (1.5). Route T2: for each box exponent `b` a functional on
`R` vanishing on box monomials of degree `≤ deg b` other than that of `b` and nonzero on it, built by
induction from `e` and functionals dual to the `w_i` by convolution through `Δ` (each step multiplies by
an exponent `b_j < p`, nonzero in `K`); then a dimension count. (OAI26lib,
CrystallineCohomology/Primitive.lean: primitive_independent, primitive_equiv.)

Comparison. For `G` a commutative affine group scheme of finite type over `K` with coordinate ring `R`,
the `w` with `Δ(w) = w ⊗ 1 + 1 ⊗ w` are its primitive elements (Mathlib `Bialgebra.IsPrimitiveElem`), the
homomorphisms `G → 𝔾_a`, a left module over `K{F}` (AdditivePolynomialsAndWoundUnipotentGroups §1.4); by
the equivalence of AdditivePolynomialsAndWoundUnipotentGroups §3.3 between elementary unipotent groups
and finitely generated `K{F}`-modules, with the largest elementary quotient `G^el` and the groups killed
by `p` of AdditivePolynomialsAndWoundUnipotentGroups §3.4, primitive and
independent `w_i` with `w_i^p = Σ_j a_ij w_j` embed `M = K^I` in `P(G^el)`, so `G → U(M)` is a quotient
map, `K(a) → R` is injective, and a dimension count gives the second statement of (d) for such `R`. (d)
asks of `R` only the maps `Δ` and `e`, which is wider.

**Checks.**
- The exponent bound is sharp: `R = K[w]/(w^p)` (the coordinate ring of `α_p`), with `e(w) = 0` and
  `Δ(w) = w ⊗ 1 + 1 ⊗ w` (an algebra map, as `(w ⊗ 1 + 1 ⊗ w)^p = w^p ⊗ 1 + 1 ⊗ w^p = 0` in
  characteristic `p`), has the independent box monomials `1, w, …, w^(p−1)`, while the monomial `w^p`
  is `0`: independence of all monomials fails exactly at exponent `p`, where the inductive step of the
  route would multiply by `p = 0`. Here `w^p = 0·w` and `dim_K R = p`, so `K(0) ≅ R`.

*Needs:* 1.5; Mathlib `Bialgebra.IsPrimitiveElem`.

**(e) Independence by descent.** Let `U` be a universal vector extension of `A` over `(k, s)` and
`g : (B, t) → (E, s)` a homomorphism of fibres such that `q∘g` is locally surjective for the fpqc
topology. Prove: if `v ∈ Rⁿ` satisfies `j(v)·w = 0` for every ring map `j : R → D` and every point `y` with
`g(y) = i(w)`, then `v = 0`. Route T2: by faithfully flat descent, `z ↦ j(v)·w`, where `z = g(y) + i(w)`
after a faithfully flat extension, is a well-defined natural scalar function on `E`, vanishing at `0` and
affine along vectors; by the rigidity of 2.3(d) it is `0`, and its value at `i(e_j)` is `v_j`. (OAI26lib,
CrystallineCohomology/LinearInd.lean: HomOver.FPSurj, exists_ff_split, restriction_faithful.)

*Needs:* (b), 2.3(d); Mathlib `Module.FaithfullyFlat`.

**(f) The kernel is the solution scheme.** Let `K` be a field of characteristic `p`, `a ∈ M_n(K)`, and
`g : (B, t) → (E, s)` a homomorphism of fibres over `K` such that `q∘g` has kernel of order `pⁿ` and is
locally surjective for the fpqc topology, and such that `g(y) = i(v)` implies `v_i^p = Σ_j a_ij v_j`.
Prove: for every `K`-algebra `T` and every such solution `v ∈ Tⁿ` there is exactly one `y` with
`g(y) = i(v)`. Route T2: take the coordinate ring `R` of the kernel of `q∘g` with its universal point `x`
and write `g(x) = i(w)`; universality applied to the point `0` gives `e` with `e(w) = 0`, applied to the
sum of the two pullbacks of `x` to `R ⊗_K R` gives `Δ` with `Δ(w_i) = w_i ⊗ 1 + 1 ⊗ w_i`; (e) makes the
`w_i` independent; (d) gives `K(a) ≅ R`, and the solution `v` is a map `K(a) → T`, hence a unique point.
(OAI26lib, CrystallineCohomology/FullSolution.lean.)

*Needs:* (b), (d), (e), 1.5.

**(g) Field fibres.** Let `K` be a field with `p = 0`, `s : k → K` and `t = Frob∘s`, and
`ṽ• : (A, t) → (E, s)` the homomorphism of fibres whose components are the maps `ṽ` of 2.3(i). Prove:
`q∘ṽ• = V`, and, by the degree of AbelianDualityAndLifting §3.5(c), `q∘ṽ•` has kernel of order `pⁿ`
(`n = dim A` by 2.3(f)) and is locally surjective for the fpqc topology. Hence for every `K`-algebra `T`,
`ṽ` is injective on points over `T` and its image is the kernel of `pc`. Route T2: (f) with `a = M` of
2.3(h), since `pc∘ṽ = 0` gives `v^(p) = Mv` whenever `ṽ(y) = i(v)`; injectivity is uniqueness at `v = 0`;
if `pc(z) = 0`, after a faithfully flat extension `z = ṽ(y) + i(w)`, so `pc(i w) = 0` and `i(w) = ṽ(x)`,
and the point descends by (b). (OAI26lib, CrystallineCohomology/ASField.lean: vtilOver, vtilOver_pt,
p_vtilOver, vtilOver_injective, exact_vtilOver; NumberTheory/Transcendence/MixedTate/AV/BaseChange.lean.)

*Needs:* (b), (f), 2.3(c), 2.3(f), 2.3(h), 2.3(i); AbelianDualityAndLifting §3.5 (clause (c): the degree
of Verschiebung).

**(h) Proof of the headline.** Present `A` over `t` and `E` over `s` as smooth groups `X` and `Y` over
`Spec R` (base change), and `Rⁿ` as the vector group `Z = 𝔾_aⁿ` with its coordinates
(SchemeAndStackFoundations §2.9): `Z` is the affine space `𝔸ⁿ_R = Spec R[x_1, …, x_n]` (Mathlib
`AlgebraicGeometry.AffineSpace`) with the addition of its ring-scheme structure (Tau Ceti
`AlgebraicGeometry.AffineSpace.commRingObjAsOver`), whose points over an `R`-algebra `T` are `Tⁿ`, so
that its sheaf of points is the `n`-th power of the `𝔾_a` of SchemeAndStackFoundations §2.9; it is
affine of finite type, smooth of relative dimension `n` over `Spec R` (Mathlib
`AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension`), and its fibres `𝔸ⁿ_κ`, spectra of the
domains `κ[x_1, …, x_n]`, are connected. `ṽ` and `pc` become homomorphisms `X → Y → Z` with composite
`0`. By (g) the fibre conditions of (a) hold, and `dim Lie Z + dim Lie X = n + n = dim Lie Y` (2.3(f));
so `pc` is smooth and `ṽ` is a kernel of `pc`, which gives (1) and (2); `pc` is onto as a smooth
homomorphism onto a group with connected fibres. (3): for `z ∈ Z(R)` the fibre of `pc` over `z` is a
smooth `R`-scheme whose special fibre is nonempty; a nonempty smooth scheme over the separably closed
residue field has a rational point, its rational points being dense (Tau Ceti
`AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`), which lifts to an `R`-point because `R` is
henselian (Tau Ceti `TauCeti.HenselianLocalRing.comp_surjective_of_smooth`, applied to the coordinate
ring of an affine open neighbourhood of the point in the fibre, a smooth `R`-algebra). (4) is 2.3(h).
(OAI26lib, CrystallineCohomology/ASProof.lean: vtilHom, pcOver, pcHom, vtilHom_pcHom,
smooth_surjective_isKernel; NumberTheory/Transcendence/Deep/Et/Hensel.lean; EtaleCohomology/Smooth.lean;
EtaleCohomology/AGpEtExtras.lean; NumberTheory/Transcendence/MixedTate/AV/Rational.lean;
NumberTheory/Transcendence/MixedTate/AV/GeomProof.lean.)

*Needs:* (a), (g), 2.3(f), 2.3(h); SchemeAndStackFoundations §2.9; Mathlib `HenselianLocalRing`,
`AlgebraicGeometry.AffineSpace`, `AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension`; Tau Ceti
`TauCeti.IsStrictlyHenselianLocalRing`, `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`,
`TauCeti.HenselianLocalRing.comp_surjective_of_smooth`,
`AlgebraicGeometry.AffineSpace.commRingObjAsOver`; and the section of
AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this clause (homomorphisms
after base change).

Nearest text. Milne's *Arithmetic Duality Theorems* gives, for a finite flat group scheme `N` of height
one over a scheme of characteristic `p`, a short exact sequence `0 → N^D → ω_N → ω_N^(p) → 0` whose last
map is the difference of the map induced by Verschiebung and the relative Frobenius of the vector group
(MilneADT, III, Theorem 5.1, p. 267), with Lemma 5.3 there a criterion by geometric fibres for complexes
of flat group schemes of finite type over a Noetherian base; the same shape, for another object. The
manuscript OAI26TCD states at good reduction that the value at `1` of the local factor counts the points
of the reduced abelian variety (OAI26TCD, Section 1.2, p. 2), applies Lang's theorem (its reference
[45, Theorem 1]) for coinvariants on the points of its trace (Definition 13.3, p. 63) and of a connected
unipotent group (Section 13.2.2, in the proof of Lemma 13.7, p. 67), and uses `FV = VF = p` on smooth terms
(Section 13.3.1, p. 69); it has no universal vector extension, no weakly complete rings, no Laurent rings
over Witt vectors and no Artin–Schreier sequence of a universal vector extension.

**Checks.**
- Over `R = 𝔽_p`, `pc` is onto although `𝔽_p` is not strictly henselian: `t = s` because the `p`-th power
  map of `𝔽_p` is the identity, `|E(s)| = pⁿ·|A(s)|` because `q` is onto with kernel `𝔽_pⁿ`, and by (1)
  and (2) the image of `pc` has `pⁿ|A(s)|/|A(s)| = pⁿ` elements.
- The dimension count `n + n = 2n` is 2.3(f); for an elliptic curve, `1 + 1 = 2`.

*Needs:* (a), (b), (g), (h), 2.3(h), 2.3(i); Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`;
AbelianDualityAndLifting §§1.1 and 3.5 (clause (a) of the first: abelian schemes; clause (c) of the
second: the degree of Verschiebung); and the section of AbelianDualityAndLiftingPartII (universal vector
extensions) that the Dependencies of this layer list for the headline of this section.

### 3.7 The sequence for the universal vector extension of an abelian scheme

Let `S` be a scheme on which a prime `p` vanishes, `A → S` an abelian scheme (Tau Ceti
`TauCeti.AlgebraicGeometry.AbelianScheme`, a group object whose group law is commutative by
AbelianSchemesAndArithmeticModuli §A1.2(2)) whose relative dimension is constant, equal to `g`, and
`0 → V(ω_{A^∨}) → E(A) → A → 0` its universal vector extension (AbelianSchemesAndArithmeticModuli
§A4.2, with `V(F) = Spec_S Sym(F^∨)` and the compatibility with base change, so that the Frobenius
twist `E(A)^(p)` along `F_S` is `E(A^(p))`, with vector kernel `V(F_S^* ω_{A^∨})`). Let
`F = F_{A/S} : A → A^(p)` be the relative Frobenius (Tau Ceti
`AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`) and `V = V_{A/S} : A^(p) → A` the Verschiebung
(AbelianDualityAndLifting §3.5(a)). For a homomorphism `h` of abelian schemes write `E(h)` for the
homomorphism of extensions over `h` that the universal property of §A4.2 gives, with kernel map `V(u_h)`
for an `O_S`-linear `u_h`. Prove:
- (a) the relative Frobenius `F_{E(A)/S}` and `E(F)` both lie over `F`, so their difference `pc` is a
  homomorphism `E(A) → V(F_S^* ω_{A^∨})`;
- (b) the Verschiebung `V_{E(A)/S} : E(A^(p)) → E(A)` of the smooth group `E(A)` equals `E(V)` and kills
  the vector kernel, so it factors through a homomorphism `ṽ : A^(p) → E(A)` with `q∘ṽ = V`;
- (c) `pc` is smooth and surjective and `ṽ` is a closed immersion onto its kernel:
  `0 → A^(p) → E(A) → V(F_S^* ω_{A^∨}) → 0` is an exact sequence of commutative group schemes over `S`,
  exact on points over every `S`-scheme at the first two places, and onto on points over every strictly
  henselian local `S`-scheme (the spectrum of a strictly henselian local ring, Tau Ceti
  `TauCeti.IsStrictlyHenselianLocalRing`, over `S`).

On the vector kernel, `pc` is the relative Frobenius `v ↦ v^(p)` of the vector group minus the linear map
`V(u_F)`; in a basis of `ω_{A^∨}`, `v ↦ v^(p) − Mv`.

The constancy of the relative dimension is no restriction. It is locally constant on `S` (`A → S` is
smooth with connected fibres and has the unit section), so `S` is the disjoint union of the open and
closed subschemes on which it takes each value; `E(A)`, the vector groups and the maps above restrict to
these pieces (compatibility with base change, §A4.2), and every clause of (c) is local on `S`, a local
`S`-scheme lying over one piece. So (a)–(c) hold for every abelian scheme over `S`.

Comparison with 3.4. This section gives (1)–(3) of 3.4. For an abelian scheme `A` over `Spec k` in the
sense of 3.4 and `s : k → R`, apply (c) to the base change `A_R` over `S = Spec R`: by the Comparison
of AbelianDualityAndLiftingPartII §1.2 a universal vector extension of `A` is `E(A)` with a basis of
`ω_{A^∨}`, `E(A)` commutes with base change (§A4.2), and the lifts of 2.3(e) are the homomorphisms
`E(h)` (the Comparison of 2.3(e)); so on points over `s` the maps `pc` and `ṽ` of 2.3(h), (i) are the
maps of (a), (b) for `A_R` on `R`-points, the points `A(t)` being the `R`-points of `A_R^(p)`. 3.4
keeps its own route, the formal library's, and 3.4(4) is 2.3(h).

Route, written here: the steps of 3.4, with the universal property of §A4.2 in place of 2.3(e).
- *Rigidity of `E(A)`.* For every `S`-scheme `T`, a function `f` on `E(A)_T` with `f(0) = 0` and
  `f(z + v) = f(z) + λ(v)` for vector points `v` and a linear form `λ` is `0`. Indeed
  `f(z + z′) − f(z) − f(z′)` is invariant under vectors in each variable, so it is a function on
  `A_T ×_T A_T` vanishing on the axes, hence `0`, every function on an abelian scheme over `T` coming from
  `T` (AbelianSchemesAndArithmeticModuli §A0.3(1)); so `f` is a homomorphism `E(A)_T → 𝔾_a` restricting
  to `λ`, the pushout of `E(A)_T` along `λ` splits, `λ = 0` by the universal property of §A4.2, and `f`
  factors through a homomorphism `A_T → 𝔾_a`, which is `0` for the same reason.
- (a): the relative Frobenius is natural, so `F_{E(A)/S}` lies over `F`; the difference of two
  homomorphisms with the same composite to `A^(p)` factors through the kernel.
- (b): `V_{E(A)/S}` lies over `V` by the naturality of Verschiebung (AbelianDualityAndLifting §3.5(a),
  applied to `q`), and on the vector kernel it is the Verschiebung of a vector group, which is `0`
  (`V∘F = p = 0` there, and `F` is an epimorphism of smooth groups); `E(V)` also lies over `V`. Their
  difference lies over `0`, so it is a homomorphism `E(A^(p)) → V(ω_{A^∨})` whose coordinates satisfy the
  hypothesis of the rigidity of `E(A^(p))` with `λ = −u_V`; so the difference is `0`, `u_V = 0`, and
  `V_{E(A)/S} = E(V)` kills the vector kernel.
- `pc∘ṽ = 0`: it is a homomorphism from the abelian scheme `A^(p)` to a vector group; its coordinates
  are functions on `A^(p)` vanishing at the origin, which come from `S` (§A0.3(1)), so they are `0`.
- *Field fibres.* Over a field `K` of characteristic `p` (a point of `S`), `N = ker V` is finite of order
  `p^g` (AbelianDualityAndLifting §3.5(c)), with coordinate ring `R` and universal point (3.4(b)); `ṽ`
  maps `N` into the vector kernel, and in a basis of `ω_{A^∨} ⊗ K` its coordinates are elements
  `w_i ∈ R` with `e(w_i) = 0` and `Δ(w_i) = w_i ⊗ 1 + 1 ⊗ w_i`. They are linearly independent: if
  `λ·w = 0`, the rule `z ↦ λ(v)`, for `z = ṽ(y) + v` written after a faithfully flat extension (`V` is
  locally surjective for the fpqc topology, 3.4(b)), is well defined because two such writings differ by
  `ṽ` of a point of `N`, descends to a function on `E(A)_K`, and is `0` by rigidity, so `λ = 0`. From
  `pc∘ṽ = 0`, `w^(p) = Mw`; 3.4(d) with `dim_K R = p^g` gives `K(M) ≅ R`, so `ṽ` maps `N` isomorphically
  onto the solution scheme of `v^(p) = Mv`; hence, as in 3.4(g), `ṽ` is injective on points over every
  `K`-algebra, with image the kernel of `pc`.
- *Conclusion* by 3.4(a): `A^(p)`, `E(A)` and `V(F_S^* ω_{A^∨})` are smooth of relative dimensions `g`,
  `2g` (`E(A) → A` is a torsor under the vector group) and `g` (the vector group of a module locally free
  of rank `g` is Zariski-locally on `S` the affine space `𝔸^g` with its addition, Tau Ceti
  `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`, smooth of relative dimension `g` by Mathlib
  `AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension`, with connected fibres), and `g + g = 2g`;
  so `pc` is smooth and
  `ṽ` is a kernel of `pc`, a closed immersion as the kernel of a homomorphism to a separated group; `pc`
  is onto as a smooth homomorphism onto a group with connected fibres, and onto on points over strictly
  henselian local `S`-schemes as in 3.4(h)(3): a fibre of `pc` over such a point is smooth with nonempty
  special fibre, which has a rational point (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`) that lifts (Tau Ceti
  `TauCeti.HenselianLocalRing.comp_surjective_of_smooth`, on an affine open neighbourhood).

**Checks.**
- An elliptic curve `C` over a field `K` of characteristic `p` (`g = 1`): `M = (m)` and `pc` on the
  kernel is `t ↦ t^p − mt`, the shape of the last Check of AbelianSchemesAndArithmeticModuli §A4.2. If `C`
  is ordinary, `ker V` is étale of order `p` (the kernel of `F` being connected of multiplicative type, a
  form of `μ_p`), and the solution scheme `t^p = mt` is étale exactly when `m ≠ 0`; if `C` is
  supersingular, `ker V = α_p`, which is the solution scheme exactly when `m = 0`. So the section forces
  `m ≠ 0` exactly for ordinary `C`. Over a field that is not separably closed `ker F` need not be `μ_p`
  itself: `y² = x³ + x` over `𝔽_5` has `4` rational points, trace `2` and so is ordinary, but `ker V` has
  no nonzero rational point (`C(𝔽_5)[5] = 0`), so it is not `ℤ/5` and its Cartier dual `ker F` is not
  `μ_5`; accordingly `m ≠ 1` (for `m = 1` the solution scheme `t⁵ = t` is the constant group `ℤ/5`),
  and `t⁵ = mt` has the single root `0` in `𝔽_5`.
- `g = 0`: `A = S`, `E(A) = S` and `V(0) = S`, and the sequence is `0 → S → S → S → 0` of trivial groups.
- On the vector part over a field the sequence is `0 → ker V → V(ω_{A^∨}) → V(F_S^* ω_{A^∨}) → 0`, which
  is Milne's (MilneADT, III, Theorem 5.1), up to the sign of the last map, for his `N` equal to
  `ker F_{A^∨}`, the Frobenius kernel of the dual: for `g ≥ 1` it has height one, its cotangent space is
  `ω_{A^∨}`, and its Cartier dual is `ker V` (`V` is adjoint to the Frobenius of the dual,
  AbelianDualityAndLifting §3.5(b), and the kernel of a dual isogeny is the Cartier dual of the kernel,
  AbelianSchemesAndArithmeticModuli §A3.5). Milne's `N` is not `ker V`: for an ordinary elliptic curve
  `ker V` is étale, not of height one, with cotangent space `0`, while the middle term here is `𝔾_a`.

*Needs:* 3.4(a), 3.4(b), 3.4(d); AbelianSchemesAndArithmeticModuli §§A0.3, A1.2 and A4.2; Tau Ceti
`TauCeti.AlgebraicGeometry.AbelianScheme`, `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`,
`TauCeti.IsStrictlyHenselianLocalRing`, `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`,
`TauCeti.HenselianLocalRing.comp_surjective_of_smooth`, `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`;
Mathlib `AlgebraicGeometry.Smooth`, `Module.FaithfullyFlat`,
`AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension`; AbelianDualityAndLifting §3.5 (clauses (a)
and (c): Verschiebung over a base, its naturality and its degree).

### Examples

- Over `𝔽_p` the counting Check of 3.4 shows `pc` onto for every abelian scheme with a universal vector
  extension.
- For an elliptic curve the two ends of 3.7 at the ordinary and the supersingular case.

### Dependencies

3.4(a) uses DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 and AbelianDualityAndLifting §1.1
(clause (a)); 3.4(b) uses AbelianDualityAndLifting §2.3 and AbelianDualityAndLiftingPartII §1.1 (clause
(c)); 3.4(d) and 3.4(f) use 1.5; 3.4(e) uses 2.3(d); 3.4(g) uses 2.3(c), 2.3(f), 2.3(h), 2.3(i) and
AbelianDualityAndLifting §3.5 (clause (c)); 3.4(h) uses 2.3(f), 2.3(h), SchemeAndStackFoundations §2.9
(the sheaf of points of the vector group) and AbelianDualityAndLiftingPartII §1.1 (clause (c)); the
headline of 3.4 uses 2.3(h), 2.3(i), AbelianDualityAndLifting §§1.1 and 3.5 (clause (a) of the first and
clause (c) of the second) and AbelianDualityAndLiftingPartII §1.2 (clause (c)). 3.7 uses 3.4(a), 3.4(b),
3.4(d), AbelianSchemesAndArithmeticModuli §§A0.3, A1.2 and A4.2, and AbelianDualityAndLifting §3.5
(clauses (a) and (c)); its Comparison with 3.4 also uses 2.3(e), 2.3(h), 2.3(i) and
AbelianDualityAndLiftingPartII §1.2 (its Comparison); its last Check also uses AbelianDualityAndLifting
§3.5 (clause (b)) and AbelianSchemesAndArithmeticModuli §A3.5.

## Downstream consumers

- CrystalsAndSyntomicWindowsPartII uses 1.1(a), (c), (h), 2.3(a), (b), (d)–(i) and 3.4
  (logarithmic derivatives, the Cartier sequence and the pulse of a biextension).
- CrystalsAndSyntomicWindowsPartIII uses 1.1, 1.1(e), 1.1(f)(i), 1.2(a), (d), (h)(i), (h)(ii),
  (i), 2.3(a), (e), (f), (g) and 3.4 (weak universality and the weak logarithm).
- CrystalsAndSyntomicWindowsPartIV uses 1.1(l), 1.2(a), (i), 2.3(a), (b), (d), (e), (g), (h), (i)
  and 3.4 (the crystal of a universal vector extension).
- CrystalsAndSyntomicWindowsPartV uses 1.1(c), (e), (f), 2.3(b), (e)–(i), 3.4, 3.4(a) and (b)
  (degrees of isogenies and traces on the crystal).
- CrystalsAndSyntomicWindowsPartVI uses 1.1, 1.1(a), (c), (f), (h), (i), (j), (k)(i)–(iii),
  2.3(h), (i) and 3.4 (Selmer complexes and the syntomic window comparison).
- CrystalsAndSyntomicWindowsPartVII uses 1.1, 1.1(a), (c), (f), (f)(ii), (g), (h), (j), (l),
  2.3(g) and 3.4 (deep tails).
- AbelianDualityOnTori uses 1.1(a), (b); AbelianDualityOnToriPartII uses 1.1(f)(ii),
  2.3(h), (i) and 3.4.
- FunctionFieldLeadingTerms uses 1.1 and 1.1(a); FunctionFieldLeadingTermsPartIII and
  FunctionFieldLeadingTermsPartIV build on this roadmap.

## Scope and ownership

This roadmap owns the rings of the punctured line over `𝔽_p` and over `W(𝔽̄_p)` with their operators,
coefficients, supports and windows (1.1); the weakly complete test rings: finite projective algebras,
congruences, interpolation, testers, jets, fibrewise injectivity, Taylor coefficients, descent and the
lifting of points (1.2); the box algebra (1.5); derivations of weak completions (1.6, a statement that
belongs in AdicSpacesPartIV Layer F1, after its section on weak completeness relative to a subring);
tangent maps, Frobenius and Verschiebung on fibres, the universal lifting problem, lifts of
homomorphisms of fibres, coordinates and the maps `pc` and `ṽ` (2.3); and the Artin–Schreier sequence,
in the coordinate form for universal vector extensions in cocycle form (3.4) and for the universal
vector extension of an abelian scheme over every base of characteristic `p` (3.7).

Cited and not restated:

- Groups over a base, their points and Cartesian arrows, projective abelian schemes, tangent modules,
  isogenies and their degrees over a field, Frobenius, Verschiebung and the degree of Verschiebung:
  AbelianDualityAndLifting §§1.1(a), 1.1(g), 2.3, 3.5(a) and 3.5(c); the adjunction of Frobenius and
  Verschiebung, AbelianDualityAndLifting §3.5(b), for the last Check of 3.7 only.
- Weak completions relative to a subring, weakly complete, test and dagger-finite rings, reductions,
  homomorphisms after base change, cocycles, vector extensions with coordinates, universality, universal
  vector extensions and their comparison with `E(A)`, henselian surjections, and lifting along
  surjections out of weakly complete rings: AbelianDualityAndLiftingPartII §§1.1(a)–(c), 1.2(a)–(c),
  2.3(a) and 3.5(d).
- The Laurent rings over `𝔽_p`, coefficient maps and the end maps, with the injectivity of the end maps
  and their commutation with coefficient maps: NeronModelsAndHeights §1.1(a).
- Tangent modules of a group scheme over a base as homomorphisms out of `ω_G`, naturally in the base:
  FunctorOfPoints §5.1 (the comparison with the sheaf of differentials) and JetSchemesAndArcSpaces §5.2
  (the kernel of `J_1 G → G` is the vector group of `ω_G`). Lie bundles of smooth group schemes are
  locally free and commute with base change: NeronModelsAndSemistableAbelianVarieties §1.13, stated by
  NeronModelsAndHeights.
- The quotients modulo `pⁿ`, weak completeness, extension property and regularity of `p` of weak
  completions, the units `1 − pa` of weakly complete rings and the integral clause: clause (a) of the
  section on weak completeness relative to a subring at the end of AdicSpacesPartIV Layer F1, stated by
  AbelianDualityAndLiftingPartII.
- Jouanolou's device: SchemeAndStackFoundations §4.27, at the end of its Layer 4.
- Commutative groups over a field, their points and Lie algebras:
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1.
- Henselian pairs and the lifting of smooth algebras along them: SchemeAndStackFoundations §0.14; the
  sheaf `𝔾_a` on the big site, whose `n`-th power is the sheaf of points of the vector group `𝔾_aⁿ`:
  SchemeAndStackFoundations §2.9.
- The universal vector extension `E(A)` with its universal property and base change, and the functions on
  an abelian scheme: AbelianSchemesAndArithmeticModuli §§A4.2 and A0.3; the commutativity of an abelian
  scheme over any base, AbelianSchemesAndArithmeticModuli §A1.2(2); the Cartier-dual kernel of a
  dual isogeny, AbelianSchemesAndArithmeticModuli §A3.5, for the last Check of 3.7 only.
- Already in the libraries, and cited in the clauses that use them: the principal ideal domain
  `K[T, T⁻¹]` (1.1(b)); the Witt-vector clauses 1.1(f)(i), (ii) on `W`, (iv), (v) and (vi), and the lifting
  along `p`-adic completeness of 1.1(g); Frobenius lifts (1.1(l)); the weak completion `GW` itself, its
  quotients modulo `pⁿ` and its functoriality (1.1(c)); the extension of derivations to `p`-adic
  completions, the case `C = A` of 1.6, which 1.1(h) uses; Krull's intersection theorem (1.2(g)); the basis
  of standard monomials for a Gröbner basis with unit leading coefficients and Buchberger's criterion
  (1.5); the ingredient of 3.4(a) that an étale, universally injective and surjective morphism is an
  isomorphism; the vector group `𝔾_aⁿ` as affine space with the addition of its ring-scheme structure,
  smooth of relative dimension `n`, and the identification of the vector group of a free module with it
  (3.4(h), 3.7).

Not in this part: logarithmic derivatives and the Cartier sequence, weak universality and the weak
logarithm, the crystal itself, degrees and traces on it, Selmer complexes and windows, and deep tails, which
the later parts listed under Downstream consumers above treat. Weak completions of finitely generated
algebras over a complete discrete valuation ring, the integral Amice ring and Lang's theorem enter only
as comparisons (1.1, 1.1(h)), and so does the elementary unipotent group `U(M)` (1.5, 3.4(d)).

## Exact supplier contracts

### From Mathlib

- `Function.periodicPts` (returning elements); `AlgebraicClosure`; `LaurentPolynomial`, `LaurentSeries`;
  `AdicCompletion`, `IsAdicComplete`, `PadicInt`; `AdicCompletion.isAdicComplete` (for a finitely
  generated ideal `I`, the `I`-adic completion is `I`-adically complete; used in 1.1(h));
  `surjective_of_mkQ_comp_surjective` (for an ideal `I`
  of a ring `B`, a `B`-linear map from an `I`-adically precomplete `B`-module to an `I`-adically
  separated one, onto modulo `I`, is onto; in 1.1(g) `B = ℤ`, `I = pℤ`, and additive maps are
  `ℤ`-linear).
- `WittVector.teichmuller`, `WittVector.frobenius`, `WittVector.frobenius_bijective` (perfect
  coefficients), `WittVector.equiv` (`W(𝔽_p) ≅ ℤ_p`), `WittVector.frobenius_frobeniusRotation` and
  `WittVector.RecursionBase.solution_ne_zero` (for `k` algebraically closed of characteristic `p` and
  Witt vectors `a₁`, `a₂` with nonzero zeroth components, a solution `x` of `φ(x)·a₁ = x·a₂` with nonzero
  zeroth component), `WittVector.isUnit_of_coeff_zero_ne_zero` (over a field),
  `WittVector.isAdicCompleteIdealSpanP` (for a perfect ring `k` of characteristic `p`, `W(k)` is
  `p`-adically complete and separated; used in 1.1(e)).
- `Module.Projective`, `Module.Flat`, `Module.FaithfullyFlat`, `IsNoetherianRing`,
  `Algebra.FormallySmooth`, `Algebra.Smooth`, `DualNumber`, `MvPolynomial`, `Module.Basis`,
  `Ideal.Quotient`, `Derivation`, `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`
  (induction on finite modules over a Noetherian ring through the zero module, the quotients `R/𝔭` by
  primes and extensions), `Ideal.mem_iInf_smul_pow_eq_bot_iff` (for `R` Noetherian and `M` finite,
  `x` lies in every `Iⁿ M` exactly when `r x = x` for some `r ∈ I`), `HenselianRing`, `HenselianLocalRing`,
  `IsLocalRing`, `Bialgebra.IsPrimitiveElem`.
- `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.Etale`; `AlgebraicGeometry.AffineSpace` (the affine
  space `𝔸(n; S)` over a scheme `S`) and `AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension` (for
  `n` finite it is smooth of relative dimension `n` over `S`), used in 3.4(h) and 3.7.

### From Tau Ceti

- `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean): the weak completion of a
  finitely generated algebra over any ring `O` at any `π ∈ O`, no valuation assumed;
  `TauCeti.Dagger.weakCompletion.quotientPowEquiv` (Quotient.lean: `S†/πⁿ ≅ S/πⁿ`),
  `TauCeti.Dagger.weakCompletion.map` (Map.lean: functoriality in `S`).
- `LaurentPolynomial.instIsPrincipalIdealRing` (Algebra/Polynomial/Laurent/PrincipalIdealRing.lean).
- `TauCeti.DeltaRing.IsFrobeniusLift` (RingTheory/DeltaRing/Basic.lean: `p` divides `f(x) − x^p` for all
  `x`).
- `Derivation.liftAdicCompletion` and `Derivation.eq_liftAdicCompletion`
  (RingTheory/Derivation/AdicCompletion.lean: for a finitely generated ideal `I` of `A` and an `I`-adically
  complete module `N` over the completion `Â`, an `R`-derivation `A → N` extends to exactly one
  `R`-derivation `Â → N` agreeing with it on `A`; with `I = pA` and `N = Â` it is the case `C = A` of
  1.6, and 1.1(h) uses it).
- Witt vectors (RingTheory/WittVector): `WittVector.p_mem_nonZeroDivisors_iff_isReduced` (Units.lean);
  `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius` (DifferenceEquation.lean, `k` algebraically
  closed); `TauCeti.WittVector.frobenius_eq_self_iff` (over a domain of characteristic `p`),
  `TauCeti.WittVector.padicConstants_injective` (over a nontrivial ring of characteristic `p`),
  `TauCeti.WittVector.constantsMod_injective` (PadicConstants.lean);
  `TauCeti.WittVector.frobeniusMod_eq_self_iff` and `TauCeti.WittVector.exact_constantsMod_artinSchreierMod`
  (over a perfect domain), `TauCeti.WittVector.artinSchreierMod_surjective` (over a perfect absolutely
  integrally closed ring), `WittVector.surjective_map_sub_mul_map` (over a perfect ring)
  (ArtinSchreier/Basic.lean).
- `MonomialOrder.IsGroebnerBasis.basisQuotient` (RingTheory/MvPolynomial/Groebner/NormalForm.lean: over
  every commutative ring, for a Gröbner basis whose nonzero members have unit leading coefficients, the
  classes of the standard monomials form a basis of the quotient) and
  `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero` (Groebner/Buchberger.lean:
  Buchberger's criterion under the same hypothesis).
- `TauCeti.IsStrictlyHenselianLocalRing` (RingTheory/Henselian/Strict.lean);
  `TauCeti.HenselianLocalRing.comp_surjective_of_smooth` (RingTheory/Henselian/SmoothSection.lean: over a
  henselian local ring `R`, every `R`-algebra map from a smooth `R`-algebra to the residue field lifts to
  `R`); `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`
  (AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean: the rational points of a scheme smooth over a
  separably closed field are dense). Used by 3.4(h) and 3.7.
- `AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective`
  (AlgebraicGeometry/Morphisms/Etale/Basic.lean).
- `TauCeti.AlgebraicGeometry.AbelianScheme` (AlgebraicGeometry/AbelianScheme/Basic.lean: a group object
  over `S`, proper and smooth with geometrically connected fibres) and
  `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom` (AlgebraicGeometry/Frobenius/Relative.lean).
- `AlgebraicGeometry.AffineSpace.commRingObjAsOver` (AlgebraicGeometry/AffineSpace/Ring.lean: `𝔸(n; S)`
  is a commutative ring object of schemes over `S` whose points over `T` form the ring `Γ(T, O_T)ⁿ`; its
  additive group is the vector group, used in 3.4(h)) and `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`
  (AlgebraicGeometry/VectorBundle/TotalSpace/AffineSpace.lean: the total space `Spec_X(Sym (O_X^I)^∨)` of
  a free sheaf is `𝔸(I; X)`, an isomorphism of additive group schemes, used in 3.7).

### From TauCetiRoadmap.AbelianDualityAndLifting

- The Conventions and §1.1(a): commutative groups over a base (commutative group objects of `Over S`,
  separated and of finite type), their points over ring-valued points and Cartesian arrows; good
  projective groups are the projective abelian schemes (clause (a3)). §1.1(g): tangent modules
  `Tan(G, s)`, their module structure, semilinear base change and linear maps from homomorphisms, and
  their comparison with the tangent space of FunctorOfPoints §5.1 at the zero point; the identification
  `Tan(G, s) ≅ Hom_R(s^*ω_G, R)` naturally in `R` is taken from FunctorOfPoints §5.1 and
  JetSchemesAndArcSpaces §5.2 (below).
- §2.3: isogenies (finite, flat, surjective homomorphisms) and their degrees over a field.
- §3.5(a): for `G` smooth over `S` with `p = 0` in `Γ(S, O_S)` and a Cartesian arrow along `F_S^n`, the
  Verschiebung `V` with `V∘F = pⁿ` and `F∘V = pⁿ`, natural, and the only homomorphism with `V∘F = pⁿ`
  (so it commutes with homomorphisms of smooth groups). §3.5(b): the adjunction of Frobenius and
  Verschiebung for a biadditive class, used by the last Check of 3.7 only. §3.5(c): over a field of
  characteristic `p`, `V` along the `n`-fold Frobenius of an abelian variety `A` is an isogeny of degree
  `(pⁿ)^(dim A)`.

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

- §1.1(a): linear growth, sums, weak completeness relative to a subring at a natural number `p`, the
  weak completion `W` of `A` relative to `C`, `A†` and dagger-finite rings, as the definitions of the
  section on weak completeness relative to a subring at the end of AdicSpacesPartIV Layer F1; test
  rings; and its clauses (i) (a `p`-adically complete and separated ring is weakly complete, and weak
  completeness relative to `A` itself is `p`-adic completeness), (ii) (functoriality, `A → W` bijective
  for `A` weakly complete, the weak completion relative to `A` itself is the `p`-adic completion), (iii)
  (dagger-finite rings are Noetherian and weakly complete), (iv) (dagger-finite subrings containing
  given finite sets) and (v) (the flatness of `R′ → R′†`).
- §1.1(b): reductions. §1.1(c): homomorphisms after base change and their Cartesian description.
- §2.3(a): a henselian surjection (onto, with kernel in the Jacobson radical, along which maps from
  smooth algebras lift) is a surjection whose kernel makes a henselian pair; used by 1.2(i).
- §1.2(a)–(c): additive and normalised cocycles, vector extensions with coordinates, splittings,
  universality and the universal vector extension; the Comparison of §1.2: a vector extension with
  coordinates of rank the relative dimension is universal exactly when its map `u : ω_{A^∨} → Kⁿ` is an
  isomorphism, and then `E(A) → E` is an isomorphism.
- §3.5(d): for `R` weakly complete at `p`, `φ : R → S` onto with kernel in the radical of `pR`, and a
  smooth ring map `A → B`, lifts of maps `B → S` to `B → R`, resting on the section at the end of
  PadicDifferentialEquationsAndRigidCohomology Layer RD.3 by which `(R, pR)` is a henselian pair; with
  §2.3(a) it makes `(R, ker φ)` a henselian pair (1.2(i)).

### From TauCetiRoadmap.NeronModelsAndHeights

- §1.1(a): `𝔽_p[T, T⁻¹]`, `𝔽_p((T))`, coefficient maps and the end maps `ι_0`, `ι_∞` over every ring;
  the injectivity of the end maps and the square relating them to coefficientwise maps, used in 1.1(b).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII

- §1.1: points, commutative group schemes over a field and their Lie algebras by dual numbers.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.14: *henselian_smooth_lifting*, for a henselian pair `(R, I)` and a smooth `R`-algebra `A`, every
  `R`-algebra map `A → R/I` lifts to `R`. §2.9: the sheaf `𝔾_a` on the big site, whose `n`-th power is
  the sheaf of points of the vector group of 3.4(h).
- §4.27, at the end of Layer 4: Jouanolou's device. For a scheme `X` with
  invertible sheaves `L_0, …, L_m` and sections `s_j` whose non-vanishing loci are affine and cover `X`
  (for instance a quasi-compact scheme with an ample invertible sheaf, in particular a scheme
  quasi-projective over an affine scheme), there are a vector bundle `F` of rank `m` and an `F`-torsor
  `π : X̃ → X` with `X̃` affine, Zariski-locally on `X` the projection `U × 𝔸^m → U`; every morphism
  from an affine scheme to `X` lifts to `X̃`. Used by 1.2(i), (j).

### From TauCetiRoadmap.FunctorOfPoints

- §5.1: the tangent space of a functor of points at a point `x` over `A`, through the dual numbers
  `A[ε]`, with its `A`-module structure; its comparison with the sheaf of differentials: for `X` over
  `Spec R` and `x : Spec A → X`, the tangent space at `x` is `A`-linearly `Hom_A(x^*Ω_{X/R}, A)`. At the
  zero point over `s` of a group `G` over `Spec k` it gives `Tan(G, s) ≅ Hom_R(s^*ω_G, R)`. Used by
  2.3(g).

### From TauCetiRoadmap.JetSchemesAndArcSpaces

- §5.2: for a group scheme `G` over `S` with `ω_G = e^*Ω_{G/S}`, the kernel of `J_1 G → G` is
  commutative and isomorphic, as a group scheme over `S`, to the vector group of `ω_G`, its points over
  `T → S` being the elements of `G(T[u]/(u²))` over the unit of `G(T)` and forming
  `Hom(ω_G ⊗ O_T, u·O_T)` with `u·O_T ≅ O_T`; so `Tan(G, s) ≅ Hom_R(s^*ω_G, R)` naturally in `R`. Used by
  2.3(g).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

- §1.13, stated by NeronModelsAndHeights: for a smooth group scheme `G` over `S`, `ω_G` and `Lie(G)` are
  finite locally free of rank the relative dimension and their formation commutes with base change.
  Used by 2.3(g).

### From TauCetiRoadmap.AdicSpacesPartIV

- The section on weak completeness relative to a subring at the end of Layer F1, stated by
  AbelianDualityAndLiftingPartII: its definitions, and its clause (a): for every ring `A`, subring `C`
  and `p ∈ ℕ`, the weak completion `W` has `W/pⁿW ≅ A/pⁿA` and is weakly complete over the image of
  `C`, every ring map from `A` into a ring weakly complete over the image of `C` extends uniquely to
  `W`, and `p` is regular on `W` when it is on `A`; in a ring weakly complete over a subring every
  `1 − pa` is a unit; and an integral algebra `B` over a ring weakly complete over a subring `C` at `p`
  with `⋂ pⁿB = 0` is weakly complete over the image of `C` (the integral clause). Used by 1.1(c),
  1.1(e), 1.2(a)–(d), 1.2(g), 1.2(i) and 1.6.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

- §A0.3(1): for an abelian scheme `A → S`, `O_T → (π_T)_* O_{A_T}` is an isomorphism for every `T → S`.
- §A1.2(2): the group law of an abelian scheme over any base is commutative.
- §A3.5: the kernel of the dual isogeny is the Cartier dual of the kernel, used by the last Check of 3.7
  only.
- §A4.2: the universal vector extension `0 → V(ω_{A^∨}) → E(A) → A → 0`, its universal property among
  vector extensions with kernel maps `V(u)` for `O_S`-linear `u`, and its compatibility with base change.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  github.com/openai/math, folder lean/OAI, commit 25d68c0 (Lean 4 with Mathlib, Apache License 2.0),
  2026. Machine-written and not refereed; read as text for definitions and routes.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December 19,
  2026 edition, same repository and commit. Not peer reviewed.
- [MilneADT] J. S. Milne, *Arithmetic Duality Theorems*, second edition, BookSurge, 2006; electronic
  version on the author's page.
- [Jou73] J.-P. Jouanolou, *Une suite exacte de Mayer-Vietoris en K-théorie algébrique*, in *Algebraic
  K-theory I*, Lecture Notes in Mathematics 341, Springer, 1973, pp. 293–316; Lemme 1.5, cited by its
  locator.
- [Asok09] A. Asok, *The Jouanolou–Thomason homotopy lemma*, note of February 9, 2009, on the author's
  page; Proposition 4.3 and Remark 4.4.
