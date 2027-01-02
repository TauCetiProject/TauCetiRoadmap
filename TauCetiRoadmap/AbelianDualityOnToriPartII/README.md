# Roadmap: abelian duality on tori, part II: local laws, the residue character of vector groups, the Frobenius and Verschiebung steps, and the duality at the characteristic

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group, with the
rank and leading-coefficient formula of Birch and Swinnerton-Dyer, for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs; one of those
inputs, that the formula follows once one primary part of `Ш` is finite, has a formal route through a
duality for abelian schemes over the torus `U_p = Spec 𝔽_p[T, T⁻¹]`, which FunctionFieldLeadingTermsPartII
plans to apply, with the other parts of FunctionFieldLeadingTerms around it. That duality is stated in
AbelianDualityOnTori (Part I), which proves it at every prime `ℓ ≠ p`; this part proves it at the
characteristic and closes it.

The objects are those of Part I: commutative group schemes over `U_p`, their cohomology `HC^i` with
supports through the two Laurent ends `𝔽_p((T))` at `0` and `∞`, traces `HC³(𝔾_m) → ℚ/ℤ`, and the pairing
`cap(tr, B) : HC²(X) → Hom(Y(U_p), ℚ/ℤ)` that a biextension `B` of `X` and `Y` by `𝔾_m` defines through
extension boundaries. This part adds *laws*: maps of étale sheaves between groups over `U_p` given by one
formula on points over local rings with a unit `p`-basis. The headline theorems:

- *Residue duality on the torus.* For every commutative ring `R`, the residue pairing with the form
  `dT/T` at the two ends identifies `(R((T)) × R((T)))/R[T, T⁻¹]` with the full `R`-linear dual of
  `R[T, T⁻¹]`; over `𝔽_p` the Cartier operator `π − 1` is the transpose of `z ↦ z^p − z`.
- *The residue character.* For every rich trace `tr` there is an injective additive map `f : 𝔽_p → ℚ/ℤ`
  such that the composite of the two boundaries of the logarithmic Cartier sequence
  `0 → 𝔾_m → 𝔾_m → 𝔾_a → 𝔾_a → 0` with `tr` is `f` applied to the residue pairing; it makes
  `HC¹(𝔾_a^m)` dual to `𝔽_p[T, T⁻¹]^m`.
- *The test at `p`.* For every rich trace `tr` and every biextension `B` of abelian schemes `X`, `Y` over
  `U_p` that makes them a dual pair, `cap(tr, B)` satisfies the lock for multiplication by `p` on both
  sides, and when it is onto, no nonzero element of `HC^i(X)`, `i ≥ 3`, is killed by `p`.
- *The duality theorem.* For every prime `p`, if the compact frame of `𝔾_m` over `U_p` is good, there is
  a trace calibrated for it that satisfies duality: for every dual pair `(A, D, [B])` of projective
  abelian schemes over `U_p` with `D(U_p)` finitely generated, `HC^i(A) = 0` for `i ≥ 3` and `cap(tr, B)`
  maps `HC²(A)` onto all characters of `D(U_p)` with divisible kernel. The form in which the formal
  library of the OpenAI Math Release collection states this theorem, under fourteen named class
  hypotheses, is a target too.

Part I supplies the pockets, `HC^i`, traces, the pairing and the step at every prime `ℓ ≠ p`;
CrystalsAndSyntomicWindows and its Part II supply unit `p`-bases, the logarithmic Cartier sequence, the
Artin–Schreier sequence of a universal vector extension and the pulse of a biextension;
AbelianDualityAndLifting and its Part II supply biextensions, Frobenius, Verschiebung and universal vector
extensions; SchemeAndStackFoundations supplies quasi-coherent cohomology, `𝔾_m` on curves and residue
duality on affine curves.

The layers below: Layer 0, residue duality on the torus as ring theory and as residue duality on the
projective line; Layer 1, laws, the scalar laws on `𝔾_m` and `𝔾_a`, the residue character, vector groups and
the `p`-part of the geometric Brauer group; Layer 2, the Verschiebung and Frobenius sequences of a dual pair,
the transposition of the twisted Cartier operator and extension data under Frobenius; Layer 3, the pairing on
boundaries as the residue character (the loom formula), the two watches whose composite is the test at `p`,
and the duality theorem.

## Conventions

- **Rings, schemes and universes.** Rings are commutative with `1`. Rings and schemes lie in one
  universe; Godement cochains on the small étale site, and with them the complexes of pockets, lie one
  universe higher, as in CrystalsAndSyntomicWindowsPartVI. The formal library OAI26lib, the Lean library
  of the OpenAI Math Release collection (References), works in universe `0` (rings in `Type`,
  `Scheme.{0}`); where a section says that the formal library proves a statement, the universe-`0` case
  is meant, it is a target beside the general one and follows
  from it by specialisation, and this roadmap says of it only that Lean accepts a proof, by the
  repository's own account. The duality class of AbelianDualityOnTori is stated for schemes in
  universe `0`, and so are 3.9 and 3.12(b), which prove it.
- **The torus and its ends.** `p` is a prime, `G_p = 𝔽_p[T, T⁻¹]` (Mathlib's
  `LaurentPolynomial (ZMod p)`), `U_p = Spec G_p` the *torus*, and `L_p = 𝔽_p((T))` (Mathlib's
  `LaurentSeries (ZMod p)`). The *ends* are `v ∈ {0, ∞}`; `ι_v : G_p → L_p` is the end map of
  NeronModelsAndHeights 1.1(a), `T ↦ T` at `0` and `T ↦ T⁻¹` at `∞`, and `tip_v = Spec ι_v`. At `∞` the
  variable of `L_p` stands for the parameter `S = T⁻¹`, and `dT/T = −dS/S`. `k` is an algebraic closure of
  `𝔽_p`, `G_k = k[T, T⁻¹]` the *geometric torus*, and `cG : G_p → G_k` the inclusion. For a ring `R`,
  `R^×` written additively is `Ink R`; `b[j]` is the coefficient of `T^j` in a Laurent polynomial or
  series `b`.
- **Groups, sheaves and the site.** A commutative group over a scheme is one of AbelianDualityAndLifting
  (Conventions and 1.1(a)): a commutative group object of schemes over the base, separated and of finite type,
  given by its points `A(s)` over ring points `s`. A *dual pair* `(X, Y, P)` is one of
  AbelianDualityAndLifting 1.1(b): abelian schemes `X`, `Y` and a biadditive class `P` on `X × Y` putting
  every fibre over a field in duality; the duality statement of AbelianDualityOnTori 3.9(d), and with it 3.9
  and 3.12(b) below, asks moreover that the abelian schemes be projective over `U_p`, which makes them the
  dual pairs of the formal library (AbelianDualityAndLifting 1.1(a)). Every sheaf and every cohomology group
  of this roadmap is on Mathlib's small étale site (`AlgebraicGeometry.Scheme.smallEtaleTopology`). For a
  commutative group `A` over a scheme `S` and a morphism `s : X → S`, `A_s` is the étale sheaf of points of
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, whose stalk at a geometric point `x` is `A(O_x)`,
  `O_x` the strictly henselian local ring of `X` at `x`. No comparison of sites enters. The formal library
  OAI26lib works on an étale site of its own, its sheaves given by stalks at geometric points and germs, with
  Godement cohomology, and identifies that cohomology with Mathlib's `CategoryTheory.Sheaf.H` naturally in maps,
  pull-backs and connecting maps (StatementComparison/EtalePullback.lean: isoH, isoH_map, isoH_pull, isoH_conn);
  a statement or closed term of the library that a section records is about the library's own site.
- **Pockets and cohomology with supports.** Pockets, their compact complexes `C`, the fibre with the sign
  of its connecting map (the class of a cycle `y` goes to that of `(0, −y)`), the pocket of a commutative
  group over `U_p`, the compact frame and the end classes are those of CrystalsAndSyntomicWindowsPartVI
  1.1(e), (f), (i), recalled in AbelianDualityOnTori 1.1. For a commutative group `A` over `U_p`,
  `HC^i(A)` is `H^i` of the compact complex of its pocket, `HC^i(f)` the map induced by a homomorphism
  `f`, and `endPair : A(L_p) × A(L_p) → HC¹(A)` the end classes (the points at the two ends followed by the
  connecting map of the fibre). Connecting maps of short exact sequences of complexes are the usual ones,
  with no sign, except where the fibre convention is named.
- **Traces and pairings** (AbelianDualityOnTori 3.9–3.10). A *trace* is an additive map
  `tr : HC³(𝔾_m) → ℚ/ℤ`; it is *rich* if for every `n ≥ 1` some `x` with `n·x = 0` has `tr(x) = 1/n`. For a
  biextension `B` of `(X, Y)` by `𝔾_m` (AbelianDualityAndLifting 3.6(a)), `B^t` is its flip and `[B]` its
  class; an *extension of `B` at* `x ∈ X(U_p)` is the row extension `0 → 𝔾_m → D → Y → 0` of
  AbelianDualityAndLifting 3.6(d), recalled in AbelianDualityOnTori 3.9(a), with connecting map
  `δ_D` on `HC`; and `cap(tr, B) : HC²(X) → Hom(Y(U_p), ℚ/ℤ)` is the pairing of AbelianDualityOnTori
  3.10(c), `cap(tr, B)(x)(y) = tr(δ_E x)` for every extension `E` of `B^t` at `y`. Locks, `Splits`, watches
  and the test at `n` are those of AbelianDualityOnTori 2.6(b), (c) and 3.10(e).
- **Named classes.** Some statements assume named classes, as the formal library does. Labels: (Dual),
  the class of the dual (AbelianDualityAndLifting 2.4); (Isog), the isogeny class (AbelianDualityAndLifting
  2.3); (Rig), the rigidity class among AbelianDualityAndLifting's instance arguments, which holds by
  AbelianSchemesAndArithmeticModuli §A0.3; (FV), the adjunction class of Frobenius and Verschiebung
  (AbelianDualityAndLifting 3.5(b)); (Ext), the extension criteria (AbelianDualityAndLifting 3.6(e)); (UV),
  the existence of universal vector extensions over principal ideal domains (AbelianDualityAndLiftingPartII
  1.2(e)); (Pulse), (RV) and (Cart), the pulse, restricted Verschiebung and Cartier classes
  (CrystalsAndSyntomicWindowsPartII 3.5(d), 3.5(e) and 2.4); (AS), the Artin–Schreier class
  (CrystalsAndSyntomicWindows 3.4); (Top) and (Tame), the top and tame classes (AbelianDualityOnTori 1.4(b)
  and 1.3(c)); (RE), for every scheme `X` whose underlying space is noetherian of Krull dimension at most
  `d`, every abelian sheaf on `X` and every `i > d`, `H^i` is torsion, at universe `0` (AbelianDualityOnTori,
  Conventions): the case with no point of a closure of dimension above `d` of the section on torsion of
  cohomology above the non-torsion locus in SchemeAndStackFoundations Layer 2, the section that
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII states there; (QC), stated in 1.2(b). (PB) and (Cross)
  are those of CrystalsAndSyntomicWindowsPartII 1.2(a) and 2.4. A statement that takes a class holds as far
  as that class does; where the owner proves the class, the section says so, and 3.12 states the test at
  `p` and the duality theorem with no class argument.
- **Statuses.** *T1*: the route written is complete from Mathlib, the pinned Tau Ceti, the cited sections of
  other roadmaps (SchemeAndStackFoundations §3.9 among them) and earlier sections. *T2*: the statement is
  exact and the route outlines the formal library's route in its order, its side conditions being the
  library's, at the files named. Each clause keeps the status its section gives.
- **Numbering.** Sections are numbered consecutively across the layers by their minor ids, with clause
  letters: Layer 1 holds 1.1, 1.2 and 1.3, Layer 2 holds 2.4, 2.5 and 2.6, and Layer 3 holds 3.7, 3.8, 3.9 and
  3.10; the count goes on with 0.11 in Layer 0, 3.12 in Layer 3 and 0.13 in Layer 0. The labels album, seed,
  lead, locus, law, tails, signal, shift, whistle, unwind, shuttle, loom and watch, and the labels (QC) and
  (W_p), name objects and statements of the sections that define them. Dotted names in code font (`D.G`,
  `U.E`, `U.p`, `c.pt`, `P.basis`, `e.lift`, `f.compact` and the like) are mathematical notation for the
  components of the structures they belong to, not declarations of this roadmap's Lean file.
- **The family's suppliers.** AbelianDualityOnTori, CrystalsAndSyntomicWindows and its Parts II and VI,
  AbelianDualityAndLifting and its Part II, and NeronModelsAndHeights are cited by their section ids, with
  clause letters: a citation `§N(x)` of such a roadmap is its section `N`, clause `(x)`
  (AbelianDualityOnTori §§1.1–1.5, 2.6–2.8, 2.14 and 3.9–3.12; CrystalsAndSyntomicWindows §§1.1, 2.3 and
  3.4; CrystalsAndSyntomicWindowsPartII §§1.1, 1.2, 2.4, 2.7, 2.8 and 3.5, with the paragraph *Laurent
  examples* of its §1.2; CrystalsAndSyntomicWindowsPartVI §1.1; AbelianDualityAndLifting §§1.1, 2.3, 2.4, 3.5
  and 3.6; AbelianDualityAndLiftingPartII §1.2; NeronModelsAndHeights §1.1). The needs line of a section
  names these roadmaps without ids, except NeronModelsAndHeights, which it cites by section, and the
  `### Dependencies` of each layer lists, section by section, the ids used.
- **Locators.** Paths in OAI26lib locators are relative to the folder
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` of the repository at the commit the references give; CSD
  is its subfolder `CompactSupportDuality` and ASM the file `Assembly/BirchSwinnertonDyer.lean`.
  Declaration names follow the path in parentheses; they are the library's, not this roadmap's.
- **Acceptance test.** The Lean file states against the pinned libraries what they can carry, residue
  duality on the torus (0.11): for Mathlib's `LaurentSeries` and `LaurentPolynomial`, with the end maps
  Tau Ceti's `LaurentPolynomial.toLaurentSeries` and its composite with Mathlib's
  `LaurentPolynomial.invert`, the quotient and duality clauses over every commutative ring, and over `𝔽_p`
  the transposition of `π − 1`, with `π` Tau Ceti's `LaurentSeries.contract`, and its image. The headlines
  of Layers 1–3 speak of pockets, laws, biextensions and universal vector extensions, which neither
  Mathlib nor Tau Ceti has at the pins, so they are not stated there.

## Layer 0: Residue duality on the torus

The cohomology with supports of `𝔾_a` on the torus is the quotient of the two Laurent ends by the Laurent
polynomials (1.2(c)), and the residue character of 1.2(d) is read off it. This layer states that quotient
and its residue duality as ring theory, for every coefficient ring, with the transposition of the Cartier
operator over `𝔽_p` (0.11), and identifies the pairing over `𝔽_p` with the residue pairing of the projective
line minus two points (0.13).

### 0.11 Residue duality on the torus

Let `R` be a commutative ring, `ι_0, ι_∞ : R[T, T⁻¹] → R((T))` the end maps of NeronModelsAndHeights
1.1(a) over `R`, and `ι(z) = (ι_0 z, ι_∞ z)`; this is `torusEnds`, with `ι_0` Tau Ceti's
`LaurentPolynomial.toLaurentSeries` and `ι_∞` its composite with Mathlib's `LaurentPolynomial.invert`. For
`a = (a_0, a_∞) ∈ R((T)) × R((T))` define the sequence `diff a : ℤ → R`, `residueDiff`, by

    diff a (i) = a_0[i] − a_∞[−i],

the coefficient of `T^i` at `0` minus the coefficient of `S^(−i)` at `∞`, the variable of `R((T))` at `∞`
standing for `S = T⁻¹`. Residues of forms `b dT/T` at the ends are `Res_0(b dT/T) = b[0]` and
`Res_∞(b dT/T) = −b[0]`, because `dT/T = −dS/S`; `b[0]` is Tau Ceti's residue form of `b` against `T⁻¹`
(`TauCeti.LaurentSeries.residueForm`, `TauCeti.LaurentSeries.residueForm_single_right`). For
`z ∈ R[T, T⁻¹]` define the residue pairing `torusResiduePairing` by

    ⟨a, z⟩ = Res_0(ι_0(z)·a_0 dT/T) + Res_∞(ι_∞(z)·a_∞ dT/T) = (ι_0(z)·a_0)[0] − (ι_∞(z)·a_∞)[0].

- `diff` is `R`-linear, and `⟨a, z⟩` is `R`-linear in `a` and in `z`.
- `⟨a, z⟩` is unchanged when `R` is replaced by a ring receiving it, coefficients mapped.

Prove:

- (a) *The quotient.* `diff` is onto the module `R^ℤ` of all sequences (`residueDiff_surjective`), and its
  kernel is the image of `ι` (`residueDiff_eq_zero_iff`); so `diff` induces an isomorphism
  `(R((T)) × R((T)))/ι(R[T, T⁻¹]) ≅ R^ℤ`.
- (b) *The residue pairing.* `⟨a, T^j⟩ = diff a (−j)` for every `j ∈ ℤ`, so `⟨a, z⟩ = Σ_j z[j]·diff a (−j)`;
  `⟨ι(w), z⟩ = 0` for all `w, z ∈ R[T, T⁻¹]` (the residue theorem for the forms `z·w dT/T` on the
  projective line); every `R`-linear form on `R[T, T⁻¹]` is `⟨a, ·⟩` for some `a`
  (`exists_torusResiduePairing_eq`), and `⟨a, ·⟩ = 0` exactly when `a` lies in the image of `ι`
  (`torusResiduePairing_eq_zero_iff`); so `a ↦ ⟨a, ·⟩` induces an `R`-linear bijection from
  `(R((T)) × R((T)))/ι(R[T, T⁻¹])` onto `Hom_R(R[T, T⁻¹], R)`.
- (c) *Twists.* For `i ∈ ℤ`, `diff(ι(T^i)·a)(0) = diff a (−i)`, where `ι(T^i)·a = (ι_0(T^i)·a_0, ι_∞(T^i)·a_∞)`.
- (d) *Transposition over `𝔽_p`.* Let `R = 𝔽_p`, `π : L_p → L_p` the operator `(πb)[j] = b[pj]` (Tau Ceti's
  `LaurentSeries.contract` of modulus `p` at residue `0`) and `C₁ = π − 1`, applied at both ends
  (`wildEnds`). Then `diff(C₁ a)(i) = diff a (pi) − diff a (i)` for every `i`, that is,
  `⟨C₁ a, z⟩ = ⟨a, z^p − z⟩` for all `z ∈ G_p` (`torusResiduePairing_wildEnds`); the kernel of `z ↦ z^p − z` on
  `G_p` is `𝔽_p`; and the class of `a` modulo `ι(G_p)` lies in the image of `C₁` (modulo `ι(G_p)`) if and only
  if `diff a (0) = 0` (`exists_wildEnds_eq_add_torusEnds_iff`).

The operator `π` of (d) is the constant-root map of the unit `p`-basis `T` of `L_p` at `0` and of `T⁻¹` at
`∞` (CrystalsAndSyntomicWindowsPartII 1.2(a) and its *Laurent examples*); it is the same map for both, since
for either basis `(πb)^p` is the part of `b` whose exponents are divisible by `p`; over `𝔽_p`, where the
`p`-th root is the identity, this gives `(πb)[j] = b[pj]`. The facts (a)–(d) are the facts
(i)–(v) about `diff` that the route of 1.2(d) uses: (i) is the kernel in (a), (ii) the surjectivity in (a),
(iii) the formula in (d), (iv) the image clause in (d), and (v) is (c).

Route (complete, on coefficients). (a) Linearity is clear. For `w ∈ R[T, T⁻¹]`,
`diff(ι w)(i) = w[i] − w[i] = 0`, since `ι_∞(w)[−i] = w[i]`. Conversely if `diff a = 0` then
`a_0[i] = a_∞[−i]` for all `i`; both vanish for `i` below the order of `a_0` and for `i` above minus the order
of `a_∞`, so `w = Σ_i a_0[i]·T^i` is a Laurent polynomial with `ι(w) = a`. For a sequence `f`, the pair with
`a_0[i] = f(i)` for `i ≥ 0` and `a_∞[j] = −f(−j)` for `j > 0`, all other coefficients `0`, has `diff = f`.
(b) `ι_0(T^j)·a_0` has constant coefficient `a_0[−j]` and `ι_∞(T^j)·a_∞ = T^(−j)·a_∞` has constant
coefficient `a_∞[j]`; so `⟨a, T^j⟩ = a_0[−j] − a_∞[j] = diff a (−j)`. Then `⟨ι(w), z⟩ = 0` by (a), and the map to
the dual is the composite of the isomorphism of (a) with the isomorphism `R^ℤ ≅ Hom_R(R[T, T⁻¹], R)`,
`f ↦ (T^j ↦ f(−j))`, `R[T, T⁻¹]` being free on the `T^j`. (c) is (b) for `z = T^i`. (d) `(πb)[j] = b[pj]` at both
ends gives `diff(C₁ a)(i) = a_0[pi] − a_∞[−pi] − diff a (i)`; and `z ↦ z^p − z` is additive and `𝔽_p`-linear
on `G_p`, the `p`-th power being additive in characteristic `p` and the identity on `𝔽_p`, with
`(T^j)^p − T^j = T^(pj) − T^j`, so the two sides of the transposition agree on monomials. If `z^p = z` then
`z[pj] = z[j]` for all `j`, so the coefficients are constant along `j, pj, p²j, …`, which is unbounded for
`j ≠ 0`; hence `z ∈ 𝔽_p`. Since `diff(C₁ a)(0) = 0`, classes in the image of `C₁` have `diff a (0) = 0`.
Conversely, if `diff a (0) = 0`, define `b : ℤ → 𝔽_p` by `b(m) = 0` for `m` not divisible by `p` and
`b(pi) = b(i) + diff a (i)` for `i ≠ 0` (recursion on `|i|`), and `b(0) = 0`; then `b(pi) − b(i) = diff a (i)` for
every `i`. By (a) choose `a′` with `diff a′ = b`; then `diff(C₁ a′) = diff a`, so `C₁ a′ − a ∈ ι(G_p)` by (a).
(OAI26lib, CSD/Residue.lean: diff, diagonal, sequences, anti, anti_spec, diff_wild, diff_T.) A second route
over `𝔽_p`, through residue duality on curves, is 0.13.

*Status.* T1.

*Needs:* Mathlib `LaurentSeries`, `LaurentPolynomial`, `LaurentPolynomial.invert`, `HahnSeries`; Tau Ceti
`LaurentPolynomial.toLaurentSeries`, `LaurentSeries.contract`, `TauCeti.LaurentSeries.residueForm`,
`TauCeti.LaurentSeries.residueForm_single_right`; NeronModelsAndHeights §1.1(a); and the sections of
CrystalsAndSyntomicWindowsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The parameter at `∞`.* For `a = ι(T) = (T, T⁻¹)`, `diff a (i) = [i = 1] − [−i = −1] = 0` for all `i`, as
  (a) requires. Reading `a_∞` in `T` instead of `S`, `diff a (i) = a_0[i] − a_∞[i]`, gives `diff(ι T)(1) = 1`,
  so that variant does not vanish on the Laurent polynomials.
- *The sign at `∞`.* Over `R = ℤ`, `⟨ι(1), 1⟩ = Res_0(dT/T) + Res_∞(dT/T) = 1 + (−1) = 0`. Without the sign of
  `dT/T = −dS/S` the residue at `∞` would be `+1`, the pairing of the global element `ι(1)` with `1` would be
  `2 ≠ 0`, and the pairing would not descend to the quotient.
- *A residue.* For `a = (T⁻¹, 0)` and `z = T`: `⟨a, T⟩ = Res_0(T·T⁻¹ dT/T) = 1`, and `diff a (−1) = 1`, as (b)
  says; `diff a (0) = 0`, so by (d) the class of `a` over `𝔽_p` is in the image of `C₁`: indeed
  `πT⁻¹ = 0`, so `C₁(−T⁻¹, 0) = (T⁻¹, 0)`.
- *Transposition.* Over `𝔽_p`, for `a = (T⁻¹, 0)`: `⟨C₁ a, T⟩ = ⟨(−T⁻¹, 0), T⟩ = −1`, and
  `⟨a, T^p − T⟩ = diff a (−p) − diff a (−1) = 0 − 1 = −1`. The class of `(1, 0)` has `diff (1, 0) (0) = 1 ≠ 0`
  and is not in the image of `C₁`: it pairs to `1` with the element `1` of the kernel `𝔽_p` of
  `z ↦ z^p − z`, which every element of the image kills.
- *Both ends are needed.* With `a_∞ = 0`, `⟨a, T^j⟩ = a_0[−j]` vanishes for every `j` above minus the order of
  `a_0`, so the form with `T^j ↦ 1` for every `j` is `⟨a, ·⟩` for no `a` with `a_∞ = 0`; it is `⟨a, ·⟩` for
  `a = (Σ_(i≥0) T^i, −Σ_(j>0) T^j)`, whose `diff` is `1` everywhere. A pairing through one end would reach only
  the forms that vanish on all large powers of `T`, not the full dual.
- *The zero ring.* For `R = 0` every module is `0` and (a)–(c) hold trivially.

### 0.13 Residue duality on the torus as residue duality on the projective line

Let `X = ℙ¹` over `𝔽_p`, with the two rational points `0` and `∞` and the torus `U_p = X ∖ {0, ∞}` of
NeronModelsAndHeights 1.1(b), `E = O_X` and `ω₀ = dT/T`, a nowhere vanishing differential on `U_p`. Prove,
for SchemeAndStackFoundations §3.9 in this case:

- (a) `Γ(U_p, O) = G_p`, the completions of the function field `𝔽_p(T)` at `0` and at `∞` are `L_p` with
  uniformizers `T` and `S = T⁻¹`, through `ι_0` and `ι_∞`, and the completed cohomology with supports
  `H¹_c(U_p, O)` of SchemeAndStackFoundations §3.9 (i) is `(L_p × L_p)/ι(G_p)`;
- (b) for `a ∈ L_p × L_p` and `z ∈ G_p`, the residue pairing `res_0(a_0·z·ω₀) + res_∞(a_∞·z·ω₀)` of
  SchemeAndStackFoundations §3.9 (ii) is `⟨a, z⟩` of 0.11; in particular the pairing of `a` with
  `T^(−i)·dT/T` is `diff a (i)`;
- (c) hence SchemeAndStackFoundations §3.9 (ii), for this case, gives the surjectivity of `diff` and the
  bijection of 0.11 (a), (b) over `𝔽_p`, and the image clause of 0.11 (d): by the formula of 0.11 (d),
  `C₁` is the transpose of `z ↦ z^p − z` on `G_p`, whose kernel is `𝔽_p`, and on a full dual the image of a
  transpose is the set of functionals vanishing on the kernel, here the classes with `diff a (0) = 0`.

Route. (a) `U_p` is the complement of `0` and `∞` in `ℙ¹` (NeronModelsAndHeights 1.1(b)), with coordinate
ring `G_p`; the local rings at `0` and `∞` are discrete valuation rings with uniformizers `T` and `T⁻¹`,
residue field `𝔽_p`, and completions `𝔽_p[[T]]` and `𝔽_p[[S]]`, read in `L_p` through `ι_0` and `ι_∞`. (b) At
a rational point with uniformizer `t`, the residue of `f·dt` is the coefficient of `t⁻¹` in `f` (Tate 1968,
Section 3, Theorem 2, p. 155; JacobianChallenge §B.2 at a closed point of residue field `𝔽_p`); at `0`,
`a_0·z·dT/T` has residue `(ι_0(z)·a_0)[0]`, and at `∞`, `dT/T = −dS/S`, so `a_∞·z·dT/T` has residue
`−(ι_∞(z)·a_∞)[0]`; their sum is `⟨a, z⟩`. For `z = T^(−i)` it is `diff a (i)` by 0.11 (b). (c) Linear algebra
over `𝔽_p`. This identification is not used by the route of 1.2 (d), which takes the direct route of 0.11.

The group of (a) is formed with the completions at `0` and `∞`. It is not the étale cohomology with compact
support of EtaleCohomologyFoundations §F.2.5, which here is `H¹(ℙ¹, j_!O)` for the inclusion `j : U_p → ℙ¹`:
the sequence `0 → j_!O → O → i_*i^*O → 0`, `i` the inclusion of `{0, ∞}`, whose last term has global sections
`O^h_0 × O^h_∞` (the henselian local rings at the two points) and no higher cohomology, gives
`H¹(ℙ¹, j_!O) = (O^h_0 × O^h_∞)/𝔽_p`, which is `(K^h_0 × K^h_∞)/ι(G_p)` for their fraction fields `K^h_v ⊂ L_p`,
as `H¹(ℙ¹, O) = 0`; this is a proper subgroup of `(L_p × L_p)/ι(G_p)`, the `K^h_v` being countable (the third
Check of SchemeAndStackFoundations §3.9). Nor is the pairing of (b) the residue character of
AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, a character of the completion-valued adeles of a global
function field, with its product formula.

*Status.* T1.

*Needs:* §0.11; SchemeAndStackFoundations §3.9; JacobianChallenge §B.2; NeronModelsAndHeights §1.1(b).

**Checks.**

- *A monomial.* For `a = (T⁻¹, 0)` the pairing with `T·dT/T = dT` is `res_0(T⁻¹·dT) = 1`, and
  `diff a (−1) = 1`, as (b) says with `i = −1`.
- *The point at infinity.* For `a = (0, T)`, whose second entry is read at `∞` as the uniformizer `S = T⁻¹`,
  and `z = T = S⁻¹`: `a_∞·z·ω₀ = S·S⁻¹·(−dS/S) = −dS/S` has residue `−1` at `∞`, and
  `diff a (−1) = a_0[−1] − a_∞[1] = −1`. Reading `ω₀` at `∞` as `+dS/S` would give `+1` and break (b).

### Examples

- Over `𝔽_p`, let `ε_i` be the class of `(T^i, 0)` for `i ≥ 0` and of `(0, −T^(−i))` for `i < 0`; both entries
  are power series. Then `diff ε_i` is the indicator of `i`, so the class with `diff = f` is that of
  `(Σ_(i≥0) f(i)·T^i, −Σ_(i<0) f(i)·T^(−i))`, and by (b) `⟨ε_i, T^m⟩ = 1` exactly when `m = −i`: the `ε_i` are
  dual to the monomials `T^(−i)`.

### Dependencies

0.11 uses NeronModelsAndHeights §1.1(a) (the end maps over a ring) and CrystalsAndSyntomicWindowsPartII
§1.2(a) with its *Laurent examples* (the operator `π` of the unit `p`-basis at each end). 0.13 uses 0.11,
NeronModelsAndHeights §1.1(b) (the line, its torus and its two ends), SchemeAndStackFoundations §3.9 and
JacobianChallenge §B.2.

## Layer 1: Laws and scalars on the torus over `𝔽_p`

A law is a map of étale sheaves between groups over `U_p`, defined on every scheme over `U_p` that looks
locally like the torus, and given at every geometric point by one formula on points over local rings with
a unit `p`-basis. Laws give maps of pockets, so maps of `HC^i`. The scalar laws on `𝔾_m` and `𝔾_a` form the
logarithmic Cartier sequence; its two boundaries followed by a trace give the residue character of `HC¹`
of a vector group.

### 1.1 Local laws

Throughout, groups are commutative groups over `U_p`.

**(a) Albums.** An *album* `A` is a commutative group `A.gp` over `U_p` (the groups of
CrystalsAndSyntomicWindowsPartVI 1.1(f)) with chosen coordinates: for every
ring `R` and ring map `s : G_p → R` an abelian group `val_A(s)` and an additive bijection
`code_s : A.gp(s) → val_A(s)` from the points of `A.gp` over `s`; for ring maps `φ : R → R′` and
`s : G_p → R`, `t : G_p → R′` with `φ ∘ s = t`, an additive map `move_φ : val_A(s) → val_A(t)`; such that
`code` carries the map of points induced by `φ` to `move_φ`. Define the *plain album* of a group `Y`
(`val_Y(s) = Y(s)`, `code` the identity, `move` the map of points), the album of `𝔾_m` with `val(s) = R^×`
and the album of `𝔾_a` with `val(s) = R`, with the usual codes.

- `move_(ψ∘φ) = move_ψ ∘ move_φ` and `move_id = id`, since `code` is a bijection carrying the functorial maps
  of points to them.
- The plain album of `A.gp` and `A` have the same group and differ by `code`.

**(b) Seeds.** For `s : G_p → R`, a *seed* is (PB) for `(R, s(T))` (CrystalsAndSyntomicWindowsPartII 1.2(a)):
`p = 0` in `R`, `s(T)` is a unit, and every element of `R` is `Σ_(i<p) c_i^p·s(T)^i` for exactly one tuple
`(c_i)`. A seed gives the Euler derivation `δ` with `δ(s(T)) = s(T)` (CrystalsAndSyntomicWindowsPartII
1.2(b)), the constant-root map `π(Σ c_i^p·s(T)^i) = c_0`, the logarithmic derivative `dlog₁ a = a⁻¹·δa` on
`R^×`, and the Cartier map `C₁ = π − 1` on `R`, `C₁(a) = π(a) − a`.

**(c) Leads.** For albums `A`, `B`, a *lead* `f : A → B` assigns to every local ring `R` and every
`s : G_p → R` with a seed an additive map `act_s : val_A(s) → val_B(s)`, such that
`act_t ∘ move_φ = move_φ ∘ act_s` for local rings `R`, `R′` with seeds `s`, `t` and every ring map
`φ : R → R′` with `φ ∘ s = t`.

**(d) Loci.** A morphism `s : X → U_p` is a *locus* when `X` is locally noetherian, every local ring of `X`
is regular (Mathlib `IsRegularLocalRing`), and for every geometric point `x` of `X` the composite
`G_p → O_x` of `s` with the map to the strictly henselian local ring at `x` has a seed.

**(e) Laws.** A *law* `f : A → B` is a lead together with, for every locus `s : X → U_p`, a map of étale
sheaves `et_s : (A.gp)_s → (B.gp)_s` on `X` such that on the stalk at every geometric point `x`, which is
`A.gp(O_x)` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(a)), read in `val` through `code`, `et_s`
is `act` at the seed of `x` (the stamp). Prove:

- (make) every lead extends to a law, and two laws with the same `act` have the same `et` on every locus;
- (pull) `et` commutes with pull-back along every morphism `u : Y → X` over `U_p` between loci
  (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(c));
- composites, `0`, sums and identities of laws are laws, with `act` the composite, `0`, the sum and the
  identity;
- (modeled) a homomorphism of groups `g : A.gp → B.gp` whose map of points, read through `code`, is a given
  family of additive maps over local rings with seeds, is a law with that family as `act`; `raw g` is the
  modeled law of `g` between plain albums.

**(f) The specialization criterion.** Let `X` be a locally noetherian scheme and `F` an étale sheaf on `X`
whose specialization maps `F_x → F_y` are injective, along every map of strictly henselian local rings
`O_x → O_y` over `X` from a geometric point `x` to a geometric point `y` that generalises it (the
specialization maps of AbelianDualityOnTori 1.2(b)). Prove:

- a family of stalk values `(f_x)` over the geometric points of an étale `V → X`, compatible with all
  specialization maps, is the family of germs of exactly one section of `F` over `V`;
- for an étale sheaf `G` on `X`, a family of stalk maps `G_x → F_x` that commutes with all specialization
  maps (of `G` and of `F`) is the family of stalks of exactly one map of sheaves `G → F`;
- if every local ring of `X` is regular, every such map `O_x → O_y` is injective; and then, for a
  commutative group `B` over a locally noetherian scheme `S` (separated and of finite type over `S`) and a
  morphism `s : X → S`, the specialization maps of `B_s` are injective.

**(g) Exactness.** For laws `f : A → B`, `g : B → D` and `k : D → E`: `Short f g` holds when for every
strictly henselian local ring `R` with a seed, `act f` is injective, `val_A → val_B → val_D` is exact at
`val_B` and `act g` is onto; `Four f g k` holds when, for every such `R`, `act f` is injective, the sequence
is exact at `val_B` and at `val_D`, and `act k` is onto. Prove: on every locus the sequence of sheaves
`0 → A → B → D → 0` (for Short) or `0 → A → B → D → E → 0` (for Four) is exact. Prove also, for a ring `R`
with `Spec R → U_p` a locus, `a ∈ val_A(s)` and `b ∈ val_B(s)` at the global point `s`: if
`act(move_φ a) = move_φ b` for every ring map `φ` from `R` to a local ring with a seed, then `et` sends the
point of `a` to that of `b`; so for `R` local with a seed, `et` on global points is `act`.

**(h) Pockets and tails.** Prove: the identity of `G_p`, the end maps `ι_v : G_p → L_p` and
`cG : G_p → G_k` are seeds (the seed of the identity, of the end `v`, of the geometric torus); if `R` is a
principal ideal domain and `s : G_p → R` a seed, `Spec R → U_p` is a locus; hence `U_p`, `Spec L_p`
through `tip_v` at both ends and `Spec G_k` are loci. So a law `f : A → B` gives a map of pockets from the
pocket of `A.gp` to that of `B.gp` (CrystalsAndSyntomicWindowsPartVI 1.1(f)), Short and Four give a short
exact sequence and an exact sequence of four pockets, and

    f.compact i = H^i(C(f.pocket)) : HC^i(A.gp) → HC^i(B.gp)

respects composites, sums, `0` and identities, equal `act` giving equal `compact`. The *tails* of an album,
`tails : val_A(ι_0) × val_A(ι_∞) → HC¹(A.gp)`, is `endPair` after `code⁻¹` at both ends; it is onto when
`H¹(U_p, (A.gp)_id) = 0`, and `f.compact 1 (tails a) = tails(act_(ι_v)(a_v))_v`.

Route. (f) T2, the library's route: for a section `t` over an étale neighbourhood `W` of `x` with germ
`f_x`, the set of points of `W` where the germs of `t` agree with the family is stable under generisation
(by compatibility) and under specialisation (by injectivity of the specialization maps), and so is its
complement; both are then unions of irreducible components of the locally noetherian `W`, hence closed, so
the set is open and closed and contains the connected component of `x`; the local sections so obtained glue,
sections with the same germs being equal. Injectivity of `O_x → O_y`: `O_x`, the colimit of the étale
neighbourhoods of a regular local ring of `X` pointed at `x`, is regular (Tau Ceti
`TauCeti.StrictHenselization.isRegularLocalRing`), hence a domain (Tau Ceti
`TauCeti.IsRegularLocalRing.isDomain`), and `O_y` is
flat over it and nonzero, so an element killed in `O_y` acts by `0` on a nonzero flat module, which forces
it to be `0`. For `B`: since `O_x → O_y` is injective, `Spec O_y → Spec O_x` is schematically dense, and two
points of the separated `B` over `O_x` that agree over `O_y` agree, their equaliser being a closed subscheme
through which `Spec O_y` factors. (e) T1: `make` takes on stalks `code⁻¹ ∘ act ∘ code` at the seed of each
geometric point; these stalk maps commute with the specialization maps because `act` commutes with
`move`, and (f) applied to `B.gp` (whose specialization maps are injective, `X` having regular local rings)
makes them a map of sheaves; the other operations act on stalks. (g) T1: exactness of sheaves is checked on
stalks (Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`), and the stalks are `val` over
strictly henselian local rings with seeds; the clause on global points by (f), comparing germs. (h) T1,
given the seeds of CrystalsAndSyntomicWindowsPartII: a principal ideal domain is noetherian, of dimension at
most one, with regular local rings; `G_p` and `G_k` are principal ideal domains (Tau Ceti
`LaurentPolynomial.instIsPrincipalIdealRing`, AbelianDualityOnTori 1.5(b)); `T` is a unit `p`-basis of
`G_p`, `G_k` and `L_p` (CrystalsAndSyntomicWindowsPartII 1.2, *Laurent examples*), and unit `p`-bases pass to
strict localisations (CrystalsAndSyntomicWindowsPartII 1.2(e)); `et` on the three loci is a map of the
coefficient sheaves of the pockets, compatible with `tip_v` by (pull); `endPair` is natural for maps of
pockets and onto when `H¹` of the torus vanishes (AbelianDualityOnTori 2.8(c)). (a)–(e) and (g) are T1.
(OAI26lib, CSD/Gen.lean, CSD/Law.lean, CSD/LawEt.lean, CSD/PocketLaw.lean.)

*Status.* T1 for (a)–(e) and (g); T1 for (h) given the seeds of CrystalsAndSyntomicWindowsPartII (the unit
`p`-basis `T` of the Laurent rings and its passage to strictly henselian local rings); T2 for (f), whose
clopen-locus argument is the library's.

*Needs:* Mathlib `IsRegularLocalRing`, `Module.Flat`, `IsPrincipalIdealRing`,
`AlgebraicGeometry.Scheme.smallEtaleTopology`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`;
Tau Ceti `TauCeti.StrictHenselization.isRegularLocalRing`, `TauCeti.IsRegularLocalRing.isDomain`,
`TauCeti.IsStrictlyHenselianLocalRing`,
`LaurentPolynomial.instIsPrincipalIdealRing`; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2;
NeronModelsAndHeights §1.1(a); and the sections of CrystalsAndSyntomicWindowsPartII,
CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori and AbelianDualityAndLifting that the Dependencies of
this layer list for this section.

**Checks.**

- *Seed values.* On `G_p` with the identity seed, `T = 1^p·T^1`, so `π(T) = 0` and `C₁(T) = −T`; `T^p = T^p·T^0`,
  so `π(T^p) = T` and `C₁(T^p) = T − T^p`; and `dlog₁ T = T⁻¹·δT = 1`. The variant `π(Σ c_i^p·t^i) = c_0^p` would
  give `π(T^p) = T^p`, and `C₁` would kill every `p`-th power.
- *A non-locus.* `Spec G_p[X] → U_p` is regular and `T` is a unit there, but it is not a locus: at a closed
  geometric point the strictly henselian local ring is regular of dimension `2` with perfect residue field,
  free of rank `p²` over its `p`-th powers, so it has no one-element `p`-basis. A definition of loci by
  "regular, with `s(T)` a unit" would admit it, and its stalks would not carry the seeds that `act` needs.
- *Separatedness in (f).* Over the spectrum `X = S` of a discrete valuation ring with fraction field `K`, the
  group scheme obtained by gluing two copies of `S` along `Spec K` has two sections over `S` that agree over
  `K`; its sheaf of points has a specialization map that is not injective. It is not separated, so it is not
  a commutative group over `S` in the sense of AbelianDualityAndLifting 1.1(a).
- *Plain albums.* For the plain album of `𝔾_m`, `raw` of the `p`-th power homomorphism has
  `act(a) = a^p`, and the law `power` of 1.2(a) is that law read in the album of `𝔾_m`.

### 1.2 Scalars, the residue character and vector groups

**(a) Laws on scalars.** On the albums of `𝔾_m` and `𝔾_a` define the laws `power : 𝔾_m → 𝔾_m`,
`act(a) = a^p` (multiplication by `p` on `Ink R`); `dlog : 𝔾_m → 𝔾_a`, `act = dlog₁`; `wild : 𝔾_a → 𝔾_a`,
`act = C₁`; and, for `z ∈ G_p`, `scale z : 𝔾_a → 𝔾_a`, multiplication by `s(z)`. Prove, under (Cart): the
*logarithmic Cartier sequence* `0 → 𝔾_m → 𝔾_m → 𝔾_a → 𝔾_a → 0` by `power`, `dlog`, `wild` is a Four, from
the clauses (6)–(10) of CrystalsAndSyntomicWindowsPartII 2.4 (`power` injective; its image the kernel of
`dlog₁`; `C₁ ∘ dlog₁ = 0`; over strictly henselian rings the kernel of `C₁` is the image of `dlog₁` and `C₁`
is onto). Prove that `power.compact i` is multiplication by `p` on `HC^i(𝔾_m)`. (Cart) holds by the Theorem
of CrystalsAndSyntomicWindowsPartII 2.4, and the exactness of the sequence as étale sheaves on `Spec R` for
`R` with a unit `p`-basis is CrystalsAndSyntomicWindowsPartII 2.7 for `𝔾_m`.

**(b) Vanishing.** *(QC)* is the statement: for every affine scheme `X` and every `i > 0`,
`H^i(X_ét, O_X) = 0`. Prove, under (QC): `H^i(X, 𝔾_a) = 0` for every affine `X` over `U_p` and `i > 0`;
`HC^i(𝔾_a) = 0` for `i > 1`; and the tails of the album of `𝔾_a` map onto `HC¹(𝔾_a)`. Prove also that (QC)
holds on Mathlib's small étale site, the sheaf of points of `𝔾_a` being the étale sheaf of the structure
sheaf.

**(c) Tails of `𝔾_a`.** For `a = (a_0, a_∞) ∈ L_p × L_p`: `tails a = 0` if and only if `a = ι(z)` for some
`z ∈ G_p`; `wild.compact 1 (tails a) = tails(C₁ a_0, C₁ a_∞)`; and
`(scale z).compact 1 (tails a) = tails(ι_0(z)·a_0, ι_∞(z)·a_∞)`.

**(d) The residue character.** Assume (Cart). Let `K` be the image of `dlog`, which is the kernel of `wild`,
with the short exact sequences of pockets `E₁ : 0 → K → 𝔾_a → 𝔾_a → 0` (second map `wild`) and
`E₂ : 0 → 𝔾_m → 𝔾_m → K → 0` (first map `power`) into which the Four splits (AbelianDualityOnTori 2.8(d)). For
a trace `tr`, define

    signal tr = tr ∘ δ_(E₂) ∘ δ_(E₁) : HC¹(𝔾_a) → HC²(K) → HC³(𝔾_m) → ℚ/ℤ.

Prove: `signal tr ∘ wild.compact 1 = 0`. Under (Cart) and (QC), for `tr` rich:

- (detection) if `x ∈ HC¹(𝔾_a)` has `signal tr((scale z).compact 1 x) = 0` for every `z ∈ G_p`, then `x = 0`;
- (source) every additive `χ : G_p → ℚ/ℤ` is `z ↦ signal tr((scale z).compact 1 x)` for some `x ∈ HC¹(𝔾_a)`;
- (residues) there is an additive `f : 𝔽_p → ℚ/ℤ` taking the value `1/p` (hence injective) with
  `f(diff a (0)) = signal tr(tails a)` for every `a ∈ L_p × L_p`, `diff` as in 0.11, where
  `diff a (0) = Res_0(a_0 dT/T) + Res_∞(a_∞ dT/T)` (0.11(b) at `z = 1`). Hence
  `signal tr((scale z).compact 1 (tails a)) = f(⟨a, z⟩)`: up to the injective character `f`, `signal` is the
  residue pairing `a ↦ (z ↦ Σ_v Res_v(ι_v(z)·a_v dT/T))` of `HC¹(𝔾_a)` with `G_p`.

(Cart) holds (CrystalsAndSyntomicWindowsPartII 2.4) and (QC) holds ((b)), so detection, source and the reading
in residues hold for every rich trace with no further hypothesis.

**(e) Vector groups.** For `m ≥ 0` let `column m` be the album of the vector group `𝔾_a^m` with
`val(s) = R^m`; `single i` and `proj i` the laws of the coordinate inclusion and projection; and, for
`z ∈ G_p^m`, `dot z : 𝔾_a^m → 𝔾_a` the law `v ↦ Σ_i s(z_i)·v_i`. Prove: if `(proj i).compact n x = 0` for every
`i` then `x = 0`; under (QC), `HC^n(𝔾_a^m) = 0` for `n > 1`. Under (Cart), `dual tr x z = signal tr((dot z).compact 1 x)`
is additive in `z`; under (Cart) and (QC), for `tr` rich, `x ↦ dual tr x` is a bijection from `HC¹(𝔾_a^m)`
onto the additive maps `G_p^m → ℚ/ℤ`. As (Cart) and (QC) hold, the bijection holds for every rich trace.

The residue duality of the completed cohomology with supports of a vector bundle on an affine curve is
SchemeAndStackFoundations §3.9; its case of the torus over `𝔽_p` is 0.13, and the reading in residues of
(d) is that case.

Route. (a) `power` is modeled (1.1(e)), the `p`-th power being a homomorphism `𝔾_m → 𝔾_m` of group schemes;
`dlog`, `wild` and `scale z` are made from their leads (make, 1.1(e)): the formulas `dlog₁`, `C₁` and
multiplication by `s(z)` at each seed, which commute with the maps `move` (1.1(c)), `δ` and `π` being
determined by the `p`-basis that a map of seeded local rings preserves. `dlog` is not modeled: a homomorphism
`𝔾_m → 𝔾_a` over `U_p` is given by a Laurent polynomial `h` over `G_p` with `h(XY) = h(X) + h(Y)`, and comparing
the monomials `X^i·Y^i` gives `h = 0`, while `dlog₁ T = 1`. The Four clause by clause from (Cart);
`power.compact i` is
`H^i(C(p·id)) = p·id` (AbelianDualityOnTori 2.8(b)). (b) The sheaf of points of `𝔾_a` on `X_ét` is
`U ↦ Γ(U, O_U)`, the étale sheaf of `O_X`, so the vanishing is (QC). `HC^i(𝔾_a)` lies, in the long exact
sequence of the fibre, between `H^(i−1)` at the two ends and `H^i` of the torus, all affine, so it vanishes for
`i ≥ 2`; the tails are onto by AbelianDualityOnTori 2.8(c), as `H¹(U_p, 𝔾_a) = 0`. (QC) holds:
SchemeAndStackFoundations §2.10 (`quasiCoherent_topology_comparison`) identifies `H^i(X_ét, O_X)` with
Zariski cohomology, which vanishes on affine schemes in positive degrees (SchemeAndStackFoundations §2.6;
Tau Ceti `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`), and the Godement
complexes of the pockets (CrystalsAndSyntomicWindowsPartVI 1.1(e)) compute `Sheaf.H` (the section on Godement
cochains on the small étale site in SchemeAndStackFoundations Layer 2). (c) The first clause is
exactness of the fibre at `endPair` (AbelianDualityOnTori 2.8(c)), the global sections of `𝔾_a` over `U_p`
being `G_p`; the others are the formula for tails (1.1(h)). (d) `signal ∘ wild.compact 1 = 0` because
`δ_(E₁) ∘ H¹(wild) = 0`, `wild` being the second map of `E₁`. For the rest, the facts about `diff` are
0.11(a)–(d). By 0.11(d) and the first clause, `signal tr ∘ tails` vanishes on `{a : diff a (0) = 0}`, which by
0.11(a) is the kernel of `a ↦ diff a (0)`, a map onto `𝔽_p`; so `signal tr ∘ tails = f ∘ (a ↦ diff a (0))` for
an additive `f : 𝔽_p → ℚ/ℤ` (AbelianDualityOnTori 2.6(a)). Richness gives `y ∈ HC³(𝔾_m)` with `p·y = 0` and
`tr(y) = 1/p`; as `power.compact 3` is `p`, `y` comes from `HC²(K)`, and as `HC²(𝔾_a) = 0` by (b), from
`HC¹(𝔾_a)` through `δ_(E₁)`; the tails being onto, `f` takes the value `1/p`. An additive map `𝔽_p → ℚ/ℤ`
with a value of order `p` is injective. Detection: if every twist vanishes, `f(diff a (−i)) = 0` for every `i`
by 0.11(c) and (c), so `diff a = 0` and `tails a = 0` by 0.11(a). Source: `χ` is killed by `p`, since `p = 0`
in `G_p`, so `χ = f ∘ g` for an additive `g : G_p → 𝔽_p` (AbelianDualityOnTori 3.10(d)); choose `a` with
`diff a (−i) = g(T^i)` for every `i` (0.11(a)); then `z ↦ f(⟨a, z⟩)` and `χ` agree on monomials by 0.11(b),
hence everywhere. The formula in residues is 0.11(b). (e) The first clause by
`Σ_i single i ∘ proj i = id` on `R^m` and additivity of `compact` (AbelianDualityOnTori 2.7(c)); the
vanishing from (b) coordinatewise; detection and source coordinate by coordinate from (d). (OAI26lib,
CSD/Scalar.lean, CSD/Residue.lean (signal_detect, signal_source), CSD/Column.lean (source), CSD/High.lean
(laurent_pid), EtaleCohomology/QC.lean.)

*Status.* T1 for (a)–(e) given (Cart) and (QC), each side condition written above; (QC) holds by the route
of (b), and (Cart) by CrystalsAndSyntomicWindowsPartII 2.4.

*Needs:* §§0.11 and 1.1; SchemeAndStackFoundations §§2.6 and 2.10; SchemeAndStackFoundations Layer 2 (its
section on Godement cochains on the small étale site); Tau Ceti
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`; Mathlib `CategoryTheory.Sheaf.H`;
and the sections of CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartVI and AbelianDualityOnTori
that the Dependencies of this layer list for this section.

**Checks.**

- *`signal` kills the image of `wild`.* For `a = (1, 0)`, `diff a (0) = 1`, so `signal tr(tails a) = f(1) ≠ 0`; and
  `diff(C₁ b)(0) = 0` for every `b` (0.11(d)), so `signal` vanishes on `wild.compact 1 (tails b)`, as the first
  clause of (d) says.
- *The Four is a statement over strictly henselian rings.* On the global sections `G_p` over `U_p`, `C₁` misses
  `1`: `(πb − b)[0] = b[0] − b[0] = 0`. After the étale extension `G_p[x]/(x^p − x + 1)`, which keeps the unit
  `p`-basis `T`, `C₁(x^p) = x − x^p = 1`. So the sequence is exact as sheaves on `U_p` and not on global
  sections, which is why the Four asks onto-ness only over strictly henselian local rings.
- *`HC¹(𝔾_a)` is large.* Under (QC), by (b), (c) and 0.11(a), `HC¹(𝔾_a) ≅ (L_p × L_p)/ι(G_p) ≅ 𝔽_p^ℤ`; the class of `(T⁻¹, 0)` is
  nonzero (`diff` is the indicator of `−1`), while `HC²(𝔾_a) = 0` by (b).
- *The character `f` is injective.* The zero trace is not rich, and for it `signal = 0`, so detection fails: it
  is richness that forces `f(1) ≠ 0`.
- *`m = 0`.* `HC¹(𝔾_a^0) = 0` and the only additive map from `0` is `0`: (e) holds trivially.

### 1.3 The `p`-part of the geometric Brauer group

*(W_p)* (AbelianDualityOnTori 3.11(b)) is the statement: every `x ∈ H²(Spec G_k, 𝔾_m)` with `p·x = 0` is `0`.
Prove (W_p). It is the case `q = 2`, restricted to `p`-torsion, of SchemeAndStackFoundations §2.16
(`curve_Gm_cohomology`: `H^q(X_ét, 𝔾_m) = 0` for `q ≥ 2` on a smooth curve over an algebraically closed
field), for the smooth curve `Spec G_k` over `k`; the sheaf of points of `𝔾_m` is the sheaf of units.

The formal library's own route, recorded: under (QC) and (Cart), the logarithmic Cartier sequence of 1.2(a)
is exact as sheaves on the geometric torus, a locus (1.1(g), (h)); `H¹(Spec G_k, 𝔾_a) = 0` (1.2(b)); and
`C₁ = π − 1` is onto `G_k`, so multiplication by `p` is injective on `H²(Spec G_k, 𝔾_m)`: with `K` the image of
`dlog`, the kernel of `p` on `H²(𝔾_m)` is the image of `H¹(K)`, and `H¹(K)` is the cokernel of `C₁` on
`H⁰(𝔾_a) = G_k`, `H¹(𝔾_a)` being `0`. Onto-ness of `C₁` on `G_k`: `(πb)[j] = b[pj]^(1/p)`, so `C₁ b = c` asks
`b[pj]^(1/p) − b[j] = c[j]`; at `j = 0`, `b[0] = e^p` with `e − e^p = c[0]`, solvable in `k`
(CrystalsAndSyntomicWindows 1.1(f)(ii)); for `j ≠ 0`, put `b[j] = 0` for `|j|` beyond the support of `c` and
`b[j] = b[pj]^(1/p) − c[j]` downward in `|j|`. (OAI26lib, CSD/WildBr.lean (wild_br), CSD/Trace.lean.)

*Status.* T1, cited from SchemeAndStackFoundations §2.16; this roadmap works on Mathlib's small étale site,
so no comparison of sites enters. The formal library's term takes (QC) and (Cart).

*Needs:* §§1.1 and 1.2; SchemeAndStackFoundations §2.16; and the sections of AbelianDualityOnTori,
CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII that the Dependencies of this layer list for
this section.

**Checks.**

- *The geometric torus is needed.* On `G_k`, `C₁(e^p) = e − e^p` takes every value in `k` on constants; on
  `G_p`, `(C₁ b)[0] = b[0] − b[0] = 0` always, so the formal library's route gives nothing on `U_p`: the
  cokernel of `C₁` on `G_p` contains the class of `1`.
- *The shape of `C₁` on `G_k`.* For `p = 2` and `c = T`: `b[1] = b[2]^(1/2) − 1` with `b[2] = 0` gives
  `b = −T = T`, and `C₁(T) = π(T) − T = 0 − T = T = c`.

### Examples

- The logarithmic Cartier sequence on the geometric torus: on global sections `0 → G_k^× → G_k^× → G_k → G_k → 0`
  is exact at the first three places, and `C₁` is onto `G_k` by 1.3; on `G_p` it is not onto, and the class
  of `(1, 0)` in `HC¹(𝔾_a)` is the one that `signal` sees (1.2(d)).
- For `m = 1` and `z = 1`, `dot z = id` and `dual tr x 1 = signal tr(x)`.

### Dependencies

1.1 uses CrystalsAndSyntomicWindowsPartII §§1.2(a), 1.2(b) and 1.2(e) with the *Laurent examples* of
CrystalsAndSyntomicWindowsPartII §1.2, CrystalsAndSyntomicWindowsPartVI §1.1(e) and §1.1(f),
AbelianDualityOnTori §§1.1, 1.2(b), 1.5(b) and 2.8(c), AbelianDualityAndLifting §1.1(a), NeronModelsAndHeights
§1.1(a), and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2. 1.2 uses 0.11, 1.1,
CrystalsAndSyntomicWindowsPartII §§2.4 and 2.7, CrystalsAndSyntomicWindowsPartVI §1.1(e), AbelianDualityOnTori
§§2.6(a), 2.7(c), 2.8(b), 2.8(c), 2.8(d) and 3.10(d), SchemeAndStackFoundations §§2.6 and 2.10, and
SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site). 1.3 uses 1.1,
1.2, AbelianDualityOnTori §3.11(b), CrystalsAndSyntomicWindows §1.1(f)(ii), CrystalsAndSyntomicWindowsPartII
§2.4 and SchemeAndStackFoundations §2.16.

## Layer 2: The Frobenius and Verschiebung steps

*Setting of Layers 2 and 3.* `X`, `Y`, `X′`, `Y′` are commutative groups over `U_p`. `U` is a universal vector
extension of `X` of rank `n` (AbelianDualityAndLiftingPartII 1.2(b), (c); `X` is then an abelian scheme): a
commutative group `U.E` with the vector part `U.i`, an injective map `R^n → U.E(s)` natural in `s`, and the
projection `U.p : U.E → X`, the sequence `0 → R^n → U.E(s) → X(s) → 0` being exact on points over every ring.
`B` is a biextension of `(X, Y)` by `𝔾_m` (AbelianDualityAndLifting 3.6(a)), and `P` a pulse of `(B, U)` for `p`
(CrystalsAndSyntomicWindowsPartII 3.5(c)), which carries a tangent basis `P.basis` of `Y` on `{1, …, n}`.
`Frob` is the absolute Frobenius of `U_p` and `twist s = Frob ∘ s`. `c : X′ → X` is a Cartesian arrow along
`Frob`, presenting `X′` as the Frobenius twist of `X` (AbelianDualityAndLifting 3.5): an additive bijection
`c.pt : X′(s) → X(twist s)`, natural in `s`, with the relative Frobenius `F = c.fr : X → X′` and, `X` being
smooth, the Verschiebung `V = c.versch : X′ → X` (AbelianDualityAndLifting 3.5(a)); `d : Y′ → Y` is one for
`Y`, with `F : Y → Y′` and, for `Y` smooth, `V : Y′ → Y`; the statements that use `V` on `Y` or its tangent map
`J` (in 2.4(b), the clause on (Cross) and the Four, not the one on the kernel of `u`; and `cLaw` wherever it
occurs) take `Y` smooth, as it is in every dual pair. All groups are read
through their plain albums unless said otherwise.

### 2.4 The two exact sequences

**(a) The Verschiebung step.** Define `vup x = ṽ(c.pt x)` for `x ∈ X′(s)`, a map `X′(s) → U.E(s)`, where
`ṽ : X(twist s) → U.E(s)` is the lift of Verschiebung over Frobenius (CrystalsAndSyntomicWindows 2.3(i)), and
let `pc : U.E(s) → R^n` be the map of CrystalsAndSyntomicWindows 2.3(h). Prove: `vup` is natural in `s` and
`U.p ∘ vup = V`. Under (AS): `vup` is injective and its image is the kernel of `pc`. Define the laws
`vector : column n → U.E` (`act = U.i`), `vLift : X′ → U.E` (`act = vup`) and `pcLaw : U.E → column n`
(`act = pc`). Prove: under (AS), `Short vLift pcLaw`, that is, `0 → X′ → U.E → 𝔾_a^n → 0`; with no class,
`Short vector (raw U.p)`, that is, `0 → 𝔾_a^n → U.E → X → 0`; and on `HC`,
`HC^i(V) = (raw U.p).compact i ∘ vLift.compact i`.

**(b) The Frobenius step.** For every ring map `s : G_p → R` with a seed, define `u y = dlog_δ(d.pt y)`
in the coordinates of `P.basis`, for `y ∈ Y′(s)`, a map `Y′(s) → R^n`: the logarithmic derivative along
the Euler derivation of the seed of the point `d.pt y ∈ Y(twist s)` (CrystalsAndSyntomicWindowsPartII
1.1(e), 2.4). Let `J : Tan_(twist s) Y → Tan_s Y` be the tangent map of the Verschiebung of `Y` over
Frobenius, and `cLaw : column n → column n` the law with `act` the Cartier operator `C(w) = π(w) − L(w)`
of CrystalsAndSyntomicWindowsPartII 2.4, `L` the matrix of `J` in `P.basis`. Prove: under (RV), given a
proof that `(Y, X, [B^t])` is a dual pair, `J` satisfies (Cross) for `(s, twist s)`. Under (Cart), for
every `s` with a seed, `F(Y(s))` is the kernel of `u` on `Y′(s)`. Under (Cart) and (RV), given that dual
pair, `Four F u cLaw`, that is, `0 → Y → Y′ → 𝔾_a^n → 𝔾_a^n → 0` by `F`, `u`, `cLaw`.

**(c) Global points.** `u`, `pc`, `U.i` and `vup` commute with the maps from global points (the points over
the identity of `G_p`); `basePC U` is `pc` on `U.E(U_p) → G_p^n`.

Route. (a) Clause by clause from (AS) (CrystalsAndSyntomicWindows 3.4 (1)–(3), with `t = twist s`) and the
bijection `c.pt`; `U.p ∘ vup = V` from `U.p ∘ ṽ = V` over Frobenius (CrystalsAndSyntomicWindows 2.3(i)); the
sequence without class from the exactness of `U` on points; the formula on `HC` by 1.1(h) (equal `act`) from
`U.p ∘ vup = V`. (b) The kernel of `u` from (Cart)(2), transported by `d.pt`, with `d.pt ∘ F` the Frobenius
pull-back; the Four clause by clause from (Cart): injectivity of Frobenius on points (1), the kernel of `u`
(2), exactness at the twisted Cartier map with (Cross) (3), (4), and onto-ness (5), over strictly henselian
local rings with seeds; (Cross) is (RV) for the dual pair, `G_p` being a principal ideal domain, and also
follows from CrystalsAndSyntomicWindowsPartII 2.8 for the smooth `Y` with no class. (c) Naturality in `s`.
(OAI26lib, CSD/Steps.lean.)

*Status.* T1 given (AS), (Cart) and (RV). (Cart) holds by CrystalsAndSyntomicWindowsPartII 2.4, (Cross) for
`J` by CrystalsAndSyntomicWindowsPartII 2.8, and (AS) by CrystalsAndSyntomicWindows 3.4 given the degree class
of AbelianDualityAndLifting 3.5(c).

*Needs:* §§1.1 and 1.2; and the sections of CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII,
AbelianDualityAndLifting and AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this
section.

**Checks.**

- *`n = 0`.* For `X = Y = U_p` (the zero groups), `U.E = 0`, and both sequences are sequences of zero groups.
- *The twisted Cartier operator needs (Cross).* With `L = 0`, `C = π` on `R^n`; for `𝔾_m`, whose tangent basis
  has `v^[p] = v^p ≠ 0`, (Cross) fails for `J = 0`, and so does the conclusion of (Cart)(3):
  `C(dlog₁ T) = π(1) = 1 ≠ 0` (CrystalsAndSyntomicWindowsPartII 2.4, Checks). For `𝔾_m` with `J = id`, (b) becomes the Four of 1.2(a).
- *`vup` lands in the kernel of `pc`.* `pc ∘ ṽ = 0` (CrystalsAndSyntomicWindows 2.3(i)), so `pcLaw ∘ vLift = 0`
  with no class; (AS) adds injectivity, the reverse inclusion and onto-ness.

### 2.5 Transposition of the Cartier operator

Define `asOp U z = basePC(U.i z)` for `z ∈ G_p^n`, an additive map `G_p^n → G_p^n`: `pc` on the vector part,
which is the Artin–Schreier operator `z ↦ z^(p) − M z` on global columns (CrystalsAndSyntomicWindows 2.3(h),
`M` the matrix of the lift of Frobenius on the vector part). Prove:

- (local identity) for a local ring `R` with a seed `s` and `z, w ∈ R^n`,
  `z·C(w) = C₁(z^(p)·w) + pc(U.i z)·w`, where `z^(p) = Frob ∘ z` and `·` is the dot product; and for `z ∈ G_p^n`,
  `s(z)·C(w) = C₁(s(z^(p))·w) + s(asOp z)·w`;
- (square) if `asOp z = 0`, then `wild ∘ dot(z^(p)) = dot z ∘ cLaw` as maps of pockets;
- (transposition) under (Cart), `dual tr (cLaw.compact 1 x) z = dual tr x (asOp z)` for every trace `tr`,
  `x ∈ HC¹(𝔾_a^n)` and `z ∈ G_p^n`;
- (detection) under (Cart) and (QC), for `tr` rich: if `dual tr x z = 0` for every `z` with `asOp z = 0`, then
  `x = cLaw.compact 1 y` for some `y ∈ HC¹(𝔾_a^n)`.

Route. Local identity: write `w` in the coordinates of `P.basis` at `twist s`; by (pc on vectors) of the pulse
(CrystalsAndSyntomicWindowsPartII 3.5(c)), `pc(U.i z)·w = z^(p)·w − z·L(w)`, `M` being the transpose of `L`;
with `π(a^p·b) = a·π(b)` (CrystalsAndSyntomicWindowsPartII 1.2(a)),
`C₁(z^(p)·w) + pc(U.i z)·w = z·π(w) − z^(p)·w + z^(p)·w − z·L(w) = z·C(w)`; the formal library closes this
step by simplification. Square: 1.1(e) (equal `act`) and the local identity with `asOp z = 0`.
Transposition: by 1.1(h) (equal `act`) the law `dot z ∘ cLaw` equals `wild ∘ dot(z^(p)) + dot(asOp z)`, and
`signal ∘ wild.compact 1 = 0` (1.2(d)) kills the first term. Detection: by AbelianDualityOnTori 2.6(a) (a
character vanishing on the kernel of a map factors through it), `dual tr x = χ ∘ asOp` for some `χ`; the
source clause of 1.2(e) gives `y` with `dual tr y = χ`; then `dual tr (cLaw.compact 1 y − x) = 0` by
transposition, so `cLaw.compact 1 y = x` by the detection clause of 1.2(e). (OAI26lib, CSD/Transpose.lean.)

*Status.* T2 for the local identity, its last step being the library's simplification, written out above;
T1 for the rest, given it.

*Needs:* §§1.1, 1.2 and 2.4; and the sections of CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII
and AbelianDualityOnTori that the Dependencies of this layer list for this section.

**Checks.**

- *The scalar case.* For `n = 1`, `M = 1` and `L = 1`: `asOp z = z^p − z`, `C = π − 1 = C₁` and `cLaw = wild`, and
  transposition reads `signal(wild.compact 1 x ∘ scale z) = signal(x ∘ scale(z^p − z))`, which on tails is
  `⟨C₁ a, z⟩ = ⟨a, z^p − z⟩` of 0.11(d).
- *The local identity at `n = 1`.* With `L = (l)` and `M = (l)`: `pc(U.i z) = z^p − l z`, and the right side is
  `π(z^p w) − z^p w + z^p w − l z w = z π(w) − l z w = z·C(w)`. Without the term `pc(U.i z)·w` the identity would
  say `z·C(w) = C₁(z^p w)`, false at `z = 1`, `w = 1`, `l = 0`: `C(1) = π(1) = 1` while `C₁(1) = 0`.
- *Detection needs richness.* For the zero trace `dual = 0` and the hypothesis holds for every `x`; in the
  scalar case, under (QC), `x = tails(1, 0)` is not in the image of `cLaw.compact 1 = wild.compact 1`, since
  `diff (1, 0) (0) = 1` (1.2(c), 0.11(d)).

### 2.6 Extension data under Frobenius and Verschiebung

Over a local ring `R`, a point of `B` over `(x, y)` has a coordinate in `Ink R`: the frame coordinates of
AbelianDualityAndLifting 3.6(a), with the partial composition cocycles `l`, `r` and the change of frame
`gap(L, φ, x, y)` along `φ : R → S`. `B′` is the base change of `B` along `(c, d)`, a biextension of `(X′, Y′)`;
Frobenius acts on `Ink` as multiplication by `p`, so the gap and the cocycle `r` of `B′` at `(F x, F y)` are `p`
times those of `B`. `σ` is a bend of `B′` to `B` over `(V, F)` (AbelianDualityAndLifting 3.6(b)): in
coordinates, a morphism from `B′` pulled back along `(1, F_Y)` to `B` pulled back along `(V_X, 1)` on `X′ × Y`.

**(a) Shift.** For `x ∈ X′(s)`, `y ∈ Y′(s)` and `a ∈ Ink R` define `shift σ x y a = σ(x^(p), d.pt y) + p·a`, where
`x^(p)` is the Frobenius pull-back of `x`. Prove: `shift` is a morphism of biextensions from `B′` to `B′` over
`(F ∘ V on X′, the identity on Y′)`, that is, compatible with `l` and `r` of `B′` at `F V x` and natural in
ring maps; and `shift σ x y a = p·a` when `x = 0` or `y = 0`.

**(b) Whistle.** For a local ring `R` with a seed, `x ∈ U.E(s)`, `y ∈ Y′(s)` and `a ∈ Ink R` define
`whistle P d x y a = P(x, d.pt y, a) ∈ R`, the pulse along the Euler derivation of the seed. Prove:

- (1) `whistle` is natural, and additive against `B′` at `(F(U.p x), ·)`;
- (2) `whistle(x, F y, p·a) = 0`;
- (3) `whistle(x, 0, a) = whistle(0, y, a) = dlog₁ a`;
- (4) `whistle(U.i z, y, a) = dlog₁ a − z^(p)·u(y)`;
- (5) `C₁(whistle(x, y, a)) = pc(x)·u(y)`;
- (6) `whistle(vup x, y, shift σ x y a) = 0`.

Route. (a) From the compatibilities of `σ` with `l`, `r` and base change, the identity `F ∘ c.pt = ` Frobenius
pull-back, the action of Frobenius on the cocycles of `B′` (`p` times those of `B`), and the identity
`l − n·k + x + y + n·(k + a + b) = l + (x + n·a) + (y + n·b)` in an abelian group. (b) (1)–(4) and (6) are the laws
(move), (left), (right), (ink), (Frobenius), (vectors) and (Verschiebung) of the pulse
(CrystalsAndSyntomicWindowsPartII 3.5(c)) after transport by `c.pt` and `d.pt`; (5) from its law (Cartier)
with `D = δ`, `δ^p = δ`: `P − δ^(p−1)P − P^p = (pc(x)·u(y))^p`, and `δ^(p−1)P = P − (πP)^p`
(CrystalsAndSyntomicWindowsPartII 1.2(b)), so `(πP)^p − P^p = (pc(x)·u(y))^p`, and Frobenius is injective on `R`.
(OAI26lib, CSD/Shift.lean, CSD/Whistle.lean.)

*Status.* T2: the transports by `c.pt` and `d.pt` are the library's.

*Needs:* §§1.1 and 2.4; and the sections of CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLifting
that the Dependencies of this layer list for this section.

**Checks.**

- *`X = Y = 0`.* Then `whistle = dlog₁ a`, and (5) reads `C₁(dlog₁ a) = 0`, which is (Cart)(8); (2) reads
  `dlog₁(a^p) = 0`, as `δ(a^p) = 0`.
- *The axes.* `shift σ 0 y a = σ(0, d.pt y) + p·a = p·a`, `σ` vanishing on the axes (AbelianDualityAndLifting
  3.6(b)); a shift without the term `p·a` would not be compatible with `r` of `B′`, which is `p` times that of `B`.
- *(4) and (vectors) at `z = 0`.* `whistle(0, y, a) = dlog₁ a`, which is (3).

### Examples

- For an elliptic curve `X = Y` over `U_p` with its principal polarisation, `n = 1`; `asOp z = z^p − m z` with
  `m ∈ G_p` the entry of `M`, and by (pc on vectors) `m` is the entry of `L`, the matrix of `dV`; it vanishes at a
  field point exactly when the fibre there is supersingular (CrystalsAndSyntomicWindowsPartII 3.5, Examples).
  At such a point the Frobenius step reads `C = π` and the Verschiebung step `pc(U.i w) = w^p`.

### Dependencies

2.4 uses 1.1, 1.2, CrystalsAndSyntomicWindows §§2.3(h), 2.3(i) and 3.4, CrystalsAndSyntomicWindowsPartII §§1.1(e),
2.4, 2.8, 3.5(c) and 3.5(e), AbelianDualityAndLifting §§1.1(b), 1.1(g), 3.5(a), 3.5(c) and 3.6(a), and
AbelianDualityAndLiftingPartII §§1.2(b) and 1.2(c). 2.5 uses 1.1, 1.2, 2.4, CrystalsAndSyntomicWindows
§2.3(h), CrystalsAndSyntomicWindowsPartII §§1.2(a), 2.4 and 3.5(c), and AbelianDualityOnTori §2.6(a). 2.6
uses 1.1, 2.4, CrystalsAndSyntomicWindowsPartII §§1.2(b) and 3.5(c), and AbelianDualityAndLifting §§3.5,
3.6(a) and 3.6(b).

## Layer 3: Pairings on boundaries, the test at `p` and the duality theorem

The setting is that of Layer 2. The pairing `cap` is computed on boundaries by comparing two connecting
maps in a grid of short exact sequences; on the boundaries of the Verschiebung and Frobenius sequences it
becomes, with the sign `−1`, the residue character. Locks on both sides then give two watches, one for
`(V, F)` and one for `(F, V)`, whose composite is a watch for `V ∘ F = p`, which is the test at `p`.

### 3.7 The loom formula

**(a) Two boundaries in a grid.** Let `𝒜` be an abelian category and, in cochain complexes over `𝒜`, let
`0 → A → B → C → 0` (maps `a`, `b`; the top row) and `0 → G → H → I → 0` (maps `g`, `h`; the bottom row) be
short exact, `m : D → E` and `t : E → F` maps with `t ∘ m = 0`, `0 → A → D → G → 0` (maps `u`, `v`; the column
`L`), `0 → B → E → H → 0` (maps `p`, `q`; the column `M`) and `0 → C → F → J → 0` (maps `r`, `s`; the column `R`)
short exact, and `f : I → J` a map, such that `m ∘ u = p ∘ a`, `t ∘ p = r ∘ b`, `q ∘ m = g ∘ v` and
`s ∘ t = f ∘ h ∘ q`. Prove: for every `x ∈ H^i(I)`,

    δ_L(δ_bot x) = −δ_top(δ_R(f x))   in H^(i+2)(A),

the connecting maps being those of the short exact sequences named. The case used is `𝒜` the abelian groups.
For `J = I`, `f = id` and the middle row short exact, this is Tau Ceti's
`HomologicalComplex.HomologySequence.δ_comp_δ_eq_neg`, with the same sign; the looms of (c) take for `f` the
map `dot z ∘ a : I → 𝔾_a`.

**(b) Unwinds and shuttles.** For `x ∈ X(U_p)`, an extension `D` of `B` at `x` (AbelianDualityAndLifting
3.6(d)) is the extension `0 → 𝔾_m → D.G → Y → 0` cut out of `B` over `{x} × Y`, with fibre coordinate `D.ink` in
`Ink`. For an album `A`, an *unwind of `B` at `x` into `A`* assigns to every local ring `R` with a seed `s`,
`y ∈ Y(s)` and `a ∈ Ink R` an element `val(y, a) ∈ val_A(s)`, such that
`val(φ y, gap(x, y) + φ a) = move_φ(val(y, a))` along ring maps `φ` of local rings with seeds (move) and
`val(y + y′, r(x, y, y′) + a + a′) = val(y, a) + val(y′, a′)` (add): an additive map from `D.G` to `A` in
coordinates. Its *law* `D.G → A` is the law that 1.1(e) makes of it; if `val(0, a) = e.act(a)` for a law
`e : 𝔾_m → A`, then `law ∘ D.i = e` on pockets (the edge clause). For a law `g : Y → Y′`, `x′ ∈ X′(U_p)` and a
biextension `C` of `(X′, Y′)`, a *shuttle from `(B, x)` to `(C, x′)` over `g`* is a rule `val(y, a) ∈ Ink R`
with (move) and (add) as for unwinds, landing in the coordinates of `C` at `(x′, g y)`, and (zero)
`val(0, a) = p·a`: a homomorphism from the extension of `B` at `x` to that of `C` at `x′` over `g`, equal to
multiplication by `p` on `𝔾_m`. Prove, for extensions `D` of `B` at `x` and `W` of `C` at `x′`, on pockets:
`shuttle ∘ D.i = W.i ∘ power` (edge), `W.p ∘ shuttle = g ∘ D.p` (projection), and, for an unwind `ν` of `C` at
`x′` with `ν.val(g y, val(y, a)) = 0`, `ν.law ∘ shuttle = 0` (ends).

**(c) Looms.** For a law `l : Y′ → column n` and `z ∈ G_p^n`, a *loom over `(B, x, C, x′, g, l, z)`* consists of
a shuttle from `(B, x)` to `(C, x′)` over `g` and an unwind `read` of `C` at `x′` into the album of `𝔾_a`, such
that `read.val(g y, shuttle.val(y, a)) = 0` (ends), `read.val(0, a) = dlog₁ a` (edge) and
`C₁(read.val(y, a)) = s(z)·l(y)` (defect). For an extension `D` of `B` at `x` and `y ∈ HC²(Y)`,
`cap(tr, B^t)(y)(x) = tr(δ_D y)` (AbelianDualityOnTori 3.10(c)). Prove the *loom formula*, under (Cart): for a
loom over `(B, x, C, x′, g, l, z)`, a pocket `I`, a map of pockets `b : Y′ → I` with `0 → Y → Y′ → I → 0` short
exact (first map `g`), a map of pockets `a : I → 𝔾_a^n` with `a ∘ b = l`, and `w ∈ H¹(C(I))`,

    cap(tr, B^t)(δ w)(x) = −dual tr (H¹(C(a)) w) z,

`δ : H¹(C(I)) → HC²(Y)` the connecting map of the sequence.

**(d) The two looms.** For `x ∈ X(U_p)`: `shuttleF x`, the shuttle from `(B, x)` to `(B′, F x)` over `F_Y` with
`val = p·a`. For `x ∈ U.E(U_p)`: `readF x`, the unwind of `B′` at `F(U.p x)` into `𝔾_a` with
`val = whistle(x, y, a)`, and `loomF x`, a loom over `(B, U.p x, B′, F(U.p x), F_Y, the law of u, basePC x)`.
With `C` the flip of the pull-back of `B′` along `(F ∘ U.p, 1)`, a biextension of `(Y′, U.E)`, and for
`y ∈ Y′(U_p)`: `readV y`, the unwind of `C` at `y` into `𝔾_a` with `val = whistle(x, y, a)` in the variable
`x ∈ U.E`; `shuttleV y`, the shuttle from `(B′^t, y)` to `(C, y)` over `vLift` with `val = shift σ x y a`; and
`loomV y`, a loom over `(B′^t, y, C, y, vLift, pcLaw, u y)`, with `u y` taken at the seed of the identity. Prove
that these are looms: for `loomF`, (ends) by 2.6(b)(2), (edge) by 2.6(b)(3) and (defect) by 2.6(b)(5) with
2.4(c); for `loomV`, (ends) by 2.6(b)(6), (edge) by 2.6(b)(3) and (defect) by 2.6(b)(5) with 2.4(c).

Route. (a) Represent `x` by `h(x_H)` with `∂x_H = g(x_G)`, so `δ_bot x = [x_G]`; lift `x_G` to `x_D` with
`∂x_D = u(x_A)`, so `δ_L δ_bot x = [x_A]`. Lift `x_H` to `x_E`; then `q(∂x_E − m x_D) = 0`, so
`∂x_E − m x_D = p(x_B)`, and `p(∂x_B) = −∂(m x_D) = −m u(x_A) = −p a(x_A)`, so `∂x_B = a(−x_A)`, `p` being
injective. Next `r b(x_B) = t p(x_B) = ∂ t(x_E)`, as `t ∘ m = 0`, and `s t(x_E) = f h q(x_E)` represents `f x`; so
`δ_R(f x) = [b x_B]` and `δ_top [b x_B] = [−x_A]`. In a general `𝒜` the same chase runs on pseudo-elements
(Mathlib `CategoryTheory.Abelian.Pseudoelement`). (b) The laws by 1.1(e) from the coordinate rules; edge,
projection and ends compare `act` at each seed (1.1(e), equal `act`). (c) Choose extensions `D` at `x` and `W`
at `x′` (AbelianDualityAndLifting 3.6(d)) and apply (a) with: top row `𝔾_m → 𝔾_m → K` (the first half `E₂` of
the Four of 1.2(a)); middle row `D.G → W.G → 𝔾_a` (the shuttle and `read`); bottom row `Y → Y′ → I`; columns
`D`, `W` and `E₁ : 0 → K → 𝔾_a → 𝔾_a → 0`; and `f = dot z ∘ a`. The five conditions are the edge of the shuttle,
the edge clause of `read` with (edge) and `dlog`, the projection of the shuttle, (defect) with `a ∘ b = l`,
and the ends of the shuttle with (ends); then apply `tr` and the definition of `signal` (1.2(d)). (d) The
coordinate identities of 2.6. (OAI26lib, CSD/Grid.lean, CSD/Weave.lean, CSD/Loom.lean, CSD/Grids.lean.)

*Status.* T1 for (a) and for the formula given (b)–(d); T2 for (b) and (d), whose coordinate identities are the
library's, from 2.6.

*Needs:* §§1.1, 1.2, 2.4 and 2.6; Mathlib `CochainComplex`, `CategoryTheory.ShortComplex.ShortExact.δ`,
`CategoryTheory.Abelian.Pseudoelement`; and the sections of AbelianDualityOnTori and AbelianDualityAndLifting
that the Dependencies of this layer list for this section.

**Checks.**

- *The sign of the grid.* Take complexes of abelian groups: `I = J = ℤ` in degree `0`, `f = id`; `H` with
  `H⁰ = ℤe`, `H¹ = ℤγ̄`, `de = γ̄`, and `G = ℤγ̄` in degree `1`; `D` with `D¹ = ℤd₁`, `D² = ℤα`, `dd₁ = α`, and
  `A = ℤα` in degree `2`; `E` with `E⁰ = ℤε`, `E¹ = ℤγ ⊕ ℤβ₁`, `E² = ℤβ₂`, `dε = γ + β₁`, `dγ = β₂`, `dβ₁ = −β₂`,
  and `B` spanned by `β₁`, `β₂`; `C = B/A = ℤβ̄₁` in degree `1`; `F` with `F⁰ = ℤφ₀`, `F¹ = ℤφ₁`, `dφ₀ = φ₁`; the
  maps the evident ones (`m(d₁) = γ`, `t(ε) = φ₀`, `t(γ) = 0`, `t(β₁) = φ₁`, `a(α) = β₂`, `r(β̄₁) = φ₁`, `s(φ₀) = 1`).
  All four conditions and `t ∘ m = 0` hold, and for `x = 1`: `δ_bot x = [γ̄]`, `δ_L[γ̄] = [α]`, while
  `δ_R(1) = [β̄₁]` and `δ_top[β̄₁] = [−α]`, as `dβ₁ = −β₂ = a(−α)`. So `δ_L δ_bot(1) = α = −δ_top δ_R(1)` in
  `H²(A) = ℤ`; a formula without the sign is refuted.
- *The trivial loom.* For `X = Y = U_p` the extensions are `𝔾_m` itself, `HC²(Y) = 0`, and both sides of the
  formula are `0`.
- *(defect) and (Cart)(8).* For `n = 0`, (defect) says `C₁(read.val(y, a)) = 0`, which (edge) and
  `C₁ ∘ dlog₁ = 0` give at `y = 0`.

### 3.8 Cotype and the two watches

Recalled from AbelianDualityOnTori 2.6(c), 3.10(c) and 3.10(e). For pairings `d : M → Hom(N, ℚ/ℤ)`,
`d′ : M′ → Hom(N′, ℚ/ℤ)` and maps `f : M → M′`, `g : N′ → N`, `Lock(d, d′, f, g)` says: for every `m′ ∈ M′` and
`χ : N → ℚ/ℤ` with `d′ m′ = χ ∘ g` there is `m ∈ M` with `f m = m′` and `d m = χ`. It follows from commutation
(`d′(f m)(n′) = d m (g n′)`), a cokernel condition (every `m′` with `d′ m′` zero on the kernel of `g` is in the
image of `f`) and a kernel condition (every `χ` zero on the image of `g` is `d m` for some `m` with `f m = 0`).
For biextensions `B` of `(X, Y)` and `B′` of `(X′, Y′)` and homomorphisms `f : X → X′`, `g : Y′ → Y`, a *watch
for `(B, B′, f, g)`* consists of `Lock(cap(tr, B), cap(tr, B′), HC²(f), g on points over U_p)` and (high): if
`cap(tr, B′)` is onto, `HC^i(f)` is injective for every `i ≥ 3`. Watches compose. The test at `n` for `B` is
`Lock(cap(tr, B), cap(tr, B), n, n)` together with: if `cap(tr, B)` is onto, `HC^i(X)` has no nonzero element
killed by `n` for `i ≥ 3`; a watch for `(B, B, n, n)` gives it. For a bend, AbelianDualityOnTori 3.10(c) gives
commutation.

*Setting of (a) and (b).* Assume (Cart), let `σ` be a bend of `B′` to `B` over `(V, F)`, and let `e` be a
hypothesis that the pockets `0 → Y → Y′ → 𝔾_a^n → 𝔾_a^n → 0` (by `F`, `u`, `cLaw`) form an exact four-term
sequence; `K` is the kernel of the last map, `e.lift : Y′ → K`, and `e.fst : 0 → Y → Y′ → K → 0`,
`e.snd : 0 → K → 𝔾_a^n → 𝔾_a^n → 0` the two short exact sequences (AbelianDualityOnTori 2.8(d)).

**(a) The cotype formula.** For `x ∈ X′(U_p)` and `z ∈ G_p^n` with `asOp z = 0`, `V x = 0` and `vup x = U.i z`, and
for `y ∈ HC²(Y′)` and `w ∈ HC¹(𝔾_a^n)` with `δ_(e.snd) w = H²(C(e.lift)) y`:

    cap(tr, B′^t)(y)(x) = dual tr w z,

with no sign.

**(b) Representation, lifting, zero and onto-ness.** Under (QC), `δ_(e.snd) : HC¹(𝔾_a^n) → HC²(K)` is onto. Under
(QC) and (AS), for `tr` rich:

- (lifting) if `cap(tr, B′^t)(y)(x) = dual tr w z` for all `(x, z)` with `V x = 0` and `vup x = U.i z`, then
  `H²(C(e.lift)) y = δ_(e.snd) w`;
- (zero) a `y ∈ HC²(Y′)` with `cap(tr, B′^t)(y)(x) = 0` for every `x ∈ X′(U_p)` with `V x = 0` is
  `HC²(F)` of some element of `HC²(Y)`;
- (onto-ness) if `cap(tr, B′^t)` is onto, so is `H²(C(e.lift))`.

**(c) The F-character and the F-watch.** Under (Cart), (QC) and (AS), for `tr` rich. Given `e`: every
`χ : X(U_p) → ℚ/ℤ` with `χ ∘ V = 0` on `X′(U_p)` is `cap(tr, B^t)(y)` for some `y ∈ HC²(Y)` with `HC²(F) y = 0` (the
F-character). Given (RV), a proof that `(Y, X, [B^t])` is a dual pair and the bend `σ`: there is a watch for
`(B^t, B′^t, F_Y, V_X)` (the F-watch), through its form with `e` as a hypothesis.

**(d) The V-character and the V-watch.** Under the same classes, for `tr` rich and a bend `σ`, with no (RV) and
no dual pair: every `χ : Y′(U_p) → ℚ/ℤ` with `χ ∘ F = 0` on `Y(U_p)` is `cap(tr, B′)(x)` for some `x ∈ HC²(X′)` with
`HC²(V) x = 0` (the V-character); and there is a watch for `(B′, B, V_X, F_Y)` (the V-watch).

Route. (a) Take an extension `D` of `B′` at `x`. As `V x = 0`, `shift σ x y a` defines an unwind of `B′` at `x` into
`𝔾_m`, equal to `p·a` on `𝔾_m` (2.6(a)), whose law followed by `dlog` is `dot(z^(p)) ∘ u ∘ D.p`: by 2.6(b)(6) and
(4), `dlog₁(shift) = z^(p)·u(y)`. A comparison of boundaries between `e` and the Four of 1.2(a) (the kernel map
of the square of 2.5, and naturality of connecting maps twice, AbelianDualityOnTori 2.8(b)) gives
`δ_D y = δ_(E₂)(δ_(E₁)(dot z ∘ w))`; apply `tr` and the formula for `cap(tr, B^t)` of 3.7(c). (b) Representation:
the next term `HC²(𝔾_a^n)` vanishes (1.2(e)). Lifting: write `H²(C(e.lift)) y = δ w′`; by exactness of `e.snd` it
suffices that `w′ − w` lies in the image of `cLaw.compact 1`; by the detection of 2.5 it suffices that
`dual tr (w′ − w) z = 0` whenever `asOp z = 0`; for such `z`, 2.4(a) (under (AS)) gives `x` with `vup x = U.i z`,
and `V x = U.p(vup x) = U.p(U.i z) = 0`; then (a) for `w′` and the hypothesis for `w`. Zero: lifting with `w = 0`
and exactness of `e.fst`. Onto-ness: an element of `HC²(K)` is `δ w`; extend `z ↦ dual tr w z` along the
injective `U.i` to a character `χ` of `U.E(U_p)` (AbelianDualityOnTori 2.6(a), `ℚ/ℤ` being divisible); choose `y`
with `cap(tr, B′^t)(y) = χ ∘ vup`; then lifting. (c) The F-character: `−χ ∘ U.p` vanishes on the kernel of
`basePC`, which is the image of `vup` (2.4(a)), as `χ ∘ V = 0`; so `−χ ∘ U.p = ψ ∘ basePC`
(AbelianDualityOnTori 2.6(a)); the source clause of 1.2(e) gives `w` with `dual tr w = ψ`; by transposition
(2.5), `dual tr (cLaw.compact 1 w) z = ψ(asOp z) = −χ(U.p(U.i z)) = 0`, so `cLaw.compact 1 w = 0` (detection,
1.2(e)) and `w` comes from some `w₀ ∈ HC¹(K)`; put `y = δ_(e.fst) w₀`, so `HC²(F) y = 0`; for `x = U.p x̃` (`U.p` is
onto on points), the loom formula for `loomF x̃` gives `cap(tr, B^t)(y)(x) = −dual tr w (basePC x̃) = −ψ(basePC x̃) = χ(x)`:
the two signs cancel. The F-watch with `e` as hypothesis: the lock by the criterion of AbelianDualityOnTori
2.6(c), from AbelianDualityOnTori 3.10(c) for `σ^t`, (b) zero and the F-character; (high) at `i = 3`: an
`x ∈ HC³(Y)` with `HC³(F) x = 0` comes from `HC²(K)`, which is `H²(C(e.lift))` of something by (b) onto-ness, so
`x = 0`; at `i ≥ 4`, `HC^(i−1)(K) = 0`, lying between `HC^(i−2)(𝔾_a^n)` and `HC^(i−1)(𝔾_a^n)`, both `0`. The F-watch:
that form, with `e` from the Four of 2.4(b). (d) The V-character: `−χ` vanishes on the kernel of `u` at the torus
(2.4(b)), so `−χ = ψ ∘ u`; the source clause of 1.2(e) gives `w` with `dual tr w = ψ`; put `x = δ w` for the first
sequence of 2.4(a); `HC²(V) x = (raw U.p).compact 2 (vLift.compact 2 (δ w)) = 0` by the formula on `HC` of 2.4(a)
and exactness; the loom formula for `loomV y` with `I = 𝔾_a^n`, `b = pcLaw` and `a` the identity gives
`cap(tr, B′)(x)(y) = −ψ(u y) = χ(y)`. The V-watch: `HC²(V)` is onto, since `vLift` is onto on `HC²`
(`HC²(𝔾_a^n) = 0`) and `U.p` is onto on `HC²` (`HC³(𝔾_a^n) = 0`); the lock by the criterion of
AbelianDualityOnTori 2.6(c) from AbelianDualityOnTori 3.10(c) for `σ`, that surjectivity and the V-character;
(high): for `i ≥ 3`, `vLift` is injective on `HC^i` (`HC^(i−1)(𝔾_a^n) = 0`), and so is `U.p` (`HC^i(𝔾_a^n) = 0`).
(OAI26lib, CSD/Cotype.lean, CSD/Wild.lean, CSD/Watch.lean, CSD/Lock.lean.)

*Status.* T2 for (a), whose comparison of boundaries is the library's; T1 for (b)–(d) given (a).

*Needs:* §§1.2, 2.4, 2.5, 2.6 and 3.7; and the sections of AbelianDualityOnTori that the Dependencies of this layer
list for this section.

**Checks.**

- *The signs.* The loom formula carries `−1` and the cotype formula none. In the F-character,
  `−χ ∘ U.p = ψ ∘ basePC`, and the loom formula gives
  `cap(tr, B^t)(y)(U.p x̃) = −ψ(basePC x̃) = −(−χ(U.p x̃)) = χ(U.p x̃)`: the two signs cancel, so the construction
  produces `χ` and not `−χ`; the V-character likewise starts from `−χ = ψ ∘ u`.
- *`n = 1` locks.* `Lock(d, d, 1, 1)` holds for every pairing `d`: given `m′` and `χ = d m′`, take `m = m′`. The test at
  `1` is empty, and a watch for `(B, B, id, id)` is the identity watch.
- *Composites.* A watch for `(B′, B, V_X, F_Y)` and one for `(B, B′, F_X, V_Y)` compose to one for
  `(B, B, V ∘ F, V ∘ F)`, and `V ∘ F = p` on smooth groups (AbelianDualityAndLifting 3.5(a)); for `𝔾_a` (smooth,
  not part of a dual pair) `V = 0` and `V ∘ F = 0 = p`, consistent with characteristic `p`.

### 3.9 The test at `p` and the duality theorem

*Statement (the instance of the duality class, AbelianDualityOnTori 3.9(e)).* Assume the fourteen classes
listed below. For every prime `p` and every proof `h` that the compact frame of `𝔾_m` over `U_p` is good
(AbelianDualityOnTori 1.1(c), (d)), there is a trace `tr` that is calibrated for `h`
(AbelianDualityOnTori 3.9(b): for every `n ≥ 1` and all units `u_0`, `u_∞` of `L_p`,
`tr(cup_n(endPair(u_0, u_∞))) = (ord_0(u_0) + ord_∞(u_∞))/n` in `ℚ/ℤ`) and that satisfies duality
(AbelianDualityOnTori 3.9(d)): for all commutative groups `A`, `D` over `U_p` and every biextension `B`
of `(A, D)` such that `(A, D, [B])` is a dual pair of projective abelian schemes
(AbelianDualityAndLifting 1.1(b); AbelianDualityOnTori, Conventions) and `D(U_p)` is a finitely generated
abelian group, `HC^i(A) = 0` for every `i ≥ 3`, and some pairing `d : HC²(A) → Hom(D(U_p), ℚ/ℤ)` has
`Splits(d)` (AbelianDualityOnTori 2.6(b)) and is compatible with `tr` (`d(x)(y) = tr(δ_E x)` for every
extension `E` of `B^t` at `y`, AbelianDualityOnTori 3.9(c)).

*The test at `p`*, proved on the way: under (Dual), (Rig), (FV), (UV), (Pulse), (RV), (Cart), (QC) and (AS), for
every rich trace `tr` and every biextension `B` of `(X, Y)` with `(X, Y, [B])` a dual pair, the test at `p` for
`B` holds; and, for `B`, the Frobenius twists `c`, `d` and a bend `σ` of `B′` to `B` over `(V, F)`, there are
watches for `(B′, B, V_X, F_Y)` and for `(B^t, B′^t, F_Y, V_X)`.

Route (the steps (i)–(iii) are lemmas of the formal library that it does not export).

- (i) For `tr` rich and `(X, Y, [B])` a dual pair: `G_p` is a principal ideal domain (AbelianDualityOnTori
  1.5(b)); (UV) gives a universal vector extension `U` of `X`; (Pulse) gives a pulse `P` of `(B, U)`, `p` being `0`
  in `G_p`; AbelianDualityAndLifting 3.6(c), with (FV) for the class of `B′`, gives a bend `σ` of `B′` to `B` over
  `(V, F)`; then 3.8(d) and 3.8(c), with the exchanged dual pair for the flip, give watches for
  `(B′, B, V_X, F_Y)` and `(B^t, B′^t, F_Y, V_X)`.
- (ii) The test at `p`: with the canonical twists of `X` and `Y`, (i) for `B` gives a watch for
  `(B′, B, V_X, F_Y)`, and (i) for `B^t` gives, after flipping back, a watch for `(B, B′, F_X, V_Y)`; their composite
  is a watch for `(B, B, V ∘ F, V ∘ F)`, and `V ∘ F = p` on the smooth `X` and `Y` (AbelianDualityAndLifting
  3.5(a)), so AbelianDualityOnTori 3.10(e) gives the test at `p` for `B`.
- (iii) For `tr` rich and `A`, `D`, `B` as in the statement: the test at `ℓ` for `B` holds for every prime `ℓ`, by
  (ii) at `ℓ = p` and by AbelianDualityOnTori 3.12(c) otherwise; AbelianDualityOnTori 2.6(d) gives
  `Splits(cap(tr, B))`; AbelianDualityOnTori 3.10(c) gives compatibility; `HC^i(A)` for `i ≥ 3` is torsion
  (AbelianDualityOnTori 2.8(e)) and, `cap(tr, B)` being onto (the first half of `Splits`), has no nonzero
  element killed by any prime, so it vanishes (AbelianDualityOnTori 2.8(e)).
- (iv) The instance: AbelianDualityOnTori 3.11(c), applied to (W_p) (1.3) and `h`, gives a calibrated trace;
  calibrated traces are rich (AbelianDualityOnTori 3.11(d)); apply (iii).

*The fourteen classes*, each with its owner: the class of the dual (Dual) and the isogeny class (Isog)
(AbelianDualityAndLifting 2.4 and 2.3); (Rig) (AbelianDualityAndLifting, Conventions, among its instance
arguments; proved there with no class argument); the adjunction class (FV) (AbelianDualityAndLifting 3.5(b)); the extension criteria (Ext)
(AbelianDualityAndLifting 3.6(e)); the existence of universal vector extensions (UV) (AbelianDualityAndLiftingPartII
1.2(e)); the pulse class (Pulse), the restricted Verschiebung class (RV) and the Cartier class (Cart)
(CrystalsAndSyntomicWindowsPartII 3.5(d), 3.5(e) and 2.4); the Artin–Schreier class (AS) (CrystalsAndSyntomicWindows
3.4, whose instance takes the degree class of AbelianDualityAndLifting 3.5(c)); the top class (Top) and the tame
class (Tame) (AbelianDualityOnTori 1.4(b) and 1.3(c)); (RE) at universe `0` (AbelianDualityOnTori, Conventions, a
case of the section on torsion of cohomology above the non-torsion locus in SchemeAndStackFoundations Layer 2);
and (QC) (1.2(b)). (Top),
(Tame), (Isog), (Ext) and (RE) serve the step away from `p` and the trace (which also takes (QC) and (Cart),
through 1.3); the other nine serve the test at `p`. The formal library closes the instance in its assembly file
by applying it to fourteen closed terms of these classes (ASM: Flat.Theory.functionBSD, from DualTheory,
RigidTheory, FVAdjunction, PulseTheory, Lift.UVExists, RestrictedV, Syn.Cartier, QCEt, Crystal.AS,
Elle.TopTheory, Elle.TameTheory, IsogenyTheory, ExtensionCriteria and RationalEt at universe `0`, each with the
suffix functionBSD), several of which rest on deep terms of the parts named.

*Status.* T1 given the fourteen classes, 1.3, 3.8 and AbelianDualityOnTori. The test at `p` and the duality
theorem with no class argument are 3.12. (OAI26lib, CSD/Duality.lean
(watch_both, test_char, duality, theory), CSD/Spec.lean, ASM (Flat.Theory.functionBSD).)

*Needs:* §§1.2, 1.3 and 3.8; and the sections of AbelianDualityOnTori, AbelianDualityAndLifting,
AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII that the
Dependencies of this layer list for this section.

**Checks.**

- *The zero dual pair.* For `A = D = U_p` with the trivial biextension, `HC^i(A) = 0`, `D(U_p) = 0`, and the zero
  pairing has `Splits`; every trace satisfies duality for it.
- *Calibration.* For `u = (T, 1)`, `ord_0(T) = 1` and `ord_∞(1) = 0`, so a calibrated trace has
  `tr(cup_n(endPair(T, 1))) = 1/n`; the element `cup_n(endPair(T, 1))` is killed by `n` (AbelianDualityOnTori
  3.11(a)), which is how calibrated traces are rich.
- *`V ∘ F = p`.* For an ordinary or a supersingular elliptic curve, `deg V = p` and `deg F = p`, so
  `deg(V ∘ F) = p² = deg [p]` (AbelianDualityAndLifting 3.5, Checks).

### 3.10 Comparison with Milne, Suzuki and the manuscript

This roadmap proves, by its own route, the one case it needs: the torus over `𝔽_p`; abelian schemes with a dual
given by a biextension, with no finite flat coefficients and no Néron models; one pairing of `HC²` against
`Y(U_p)`, prime by prime; étale cohomology with supports through the two Laurent ends; no topology and no
finiteness of `Ш`.

- (a) Milne, *Arithmetic Duality Theorems*, III, Theorem 5.1 (p. 267), gives for a finite flat group scheme `N`
  of height one over a scheme of characteristic `p` an exact sequence of vector groups
  `0 → N^D → ω_N → ω_N^(p) → 0` built from its Frobenius and Verschiebung, and Theorem 5.6 (p. 268) with
  Example 5.9 (p. 270) computes `R¹` of `N` for a smooth scheme over a perfect base through closed and all
  differentials, by `1 ⊗ C` minus the `p`-Lie operation; for `μ_p` by `dlog` and `C − 1`, for `α_p` by `d` and `C`.
  This roadmap forms neither `N` nor its dual: the sequences of 2.4 are exact sequences of étale sheaves of the
  groups themselves, in which the cokernel of `F` on `Y` is described by the logarithmic derivative and the
  Cartier operator twisted by the tangent map of Verschiebung, the Four of 1.2(a) being the case of `𝔾_m`.
- (b) Milne, III, Propositions 5.10–5.11 (p. 271), pair the two-term complexes of `N^D` and `N` into that of
  `μ_p` compatibly with the derived pairing, and Lemma 8.5 (p. 291) treats `U = X` with `N` or its dual of height
  one through them and coherent duality. Here the counterparts are the residue character (1.2), transposition
  (2.5) and the loom formula (3.7), which identify the pairing on boundaries with the residue character, with
  the sign `−1`.
- (c) Milne, III, Theorem 8.2 (p. 290) gives, for a complete smooth curve over a finite field, an open `U`
  and finite flat `N`, a perfect pairing `H^r(U, N^D) × H^(3−r)_c(U, N) → H³_c(U, 𝔾_m) ≅ ℚ/ℤ`, compact support
  being taken through the completions; by Lemma 8.1 there (p. 289), for a quasi-finite étale `N` the flat and
  the étale cohomology with compact support agree. Here `HC²` of `X` is paired with `Y(U_p)`, not finite flat
  groups, and the `p`-part comes from the watches.
- (d) Milne, III, Propositions 9.1–9.2 (p. 295), Theorem 9.4 and Corollary 9.5 (p. 297) and Corollary 9.7
  (p. 298), and II, Proposition 5.1 (p. 197) and Theorem 5.2 (pp. 199–200). III, 9.4 works on `U` with subgroup
  schemes of the Néron models of `A` and of its dual `B`, given by subgroups of the component groups that are
  exact annihilators of each other at every closed point: (a) the kernels of the pairing of `H¹(U, B)` with the
  torsion of `H¹_c(U, A)` are exactly the divisible subgroups; (b) if `Ш(K, A)` is finite, the completion
  `H⁰(U, A)^` is dual to `H²_c(U, B)`. By 9.5 the Cassels–Tate pairing annihilates only the divisible subgroups;
  by 9.7, for the Jacobian of the generic fibre of a regular surface fibred over the curve with local fibres of
  index one, finiteness of one `ℓ`-primary part of `Ш` (`ℓ = p` allowed) is equivalent to the finiteness of `Ш`
  with the formula of Birch and Swinnerton-Dyer. II, 5.1 and 5.2 give the same away from `p`, for the
  `m`-primary parts with `m` invertible on `U`, with `H^r_c(U, A)(m) = 0` for `r ≥ 3` (5.1). The form here is
  `Splits` (onto all characters of the rational points, with divisible kernel), with no hypothesis on `Ш`,
  where III, 9.4(b) and II, 5.2(c) state the duality of the completed `H⁰` with `H²_c` given finiteness of `Ш`
  (of `D¹(U, A^t)(m)` in II, 5.2); the vanishing above degree two is that of II, 5.1, here at `p` as well; 9.7
  is not proved here.
- (e) Suzuki, *Duality for cohomology of curves with coefficients in abelian varieties*, Theorem 3.1.3 (p. 40):
  for finite flat `N` over a dense open `U` of a proper smooth curve `X` over a perfect field, cup product and
  trace give an isomorphism `RΓ(U, N^CD) ≅ RΓ_c(U, N)^SD[−1]`, `N^CD` the Cartier dual and `SD` the Serre dual,
  by reduction to `U = X`, local duality and a filtration by groups of height one or dual of height one;
  Proposition 3.2.1 (p. 41), mod `n` duality for Néron models over `X`; Theorem A (p. 3) with Theorem 3.4.1
  (p. 61), Serre duality for Néron models, through a distinguished triangle whose third term is the rational
  Tate module of the maximal divisible part of `H¹(X, A∨0)`, `A∨0` the identity component of the Néron model of
  the dual; Proposition 4.1.4 (p. 65), the same over `U`; and over finite fields Propositions 4.2.2 and 4.2.3
  (p. 67: Pontryagin duality, and the exact sequence for `H²`), 4.2.5 (p. 69: `Ш` is finite exactly when a term
  formed from a rational Tate module vanishes), 4.2.8 (p. 72: agreement with the Cassels–Tate pairing), 4.2.10
  and Remark 4.2.11 (p. 73: a Weil-étale triangle, and the recovery of Milne's III, 8.2). These work in fppf
  cohomology with Serre duality on a site; here there are the étale site, the torus and one pairing in degree
  two.
- (f) The manuscript OAI26TCD, Section 13.2.1 (p. 64), works over the open set of good reduction of its base and
  takes the duality from Suzuki, Proposition 3.2.1 and Theorem 3.1.3, and Milne, III, Lemma 8.1 and Proposition
  B.4–Corollary B.5, for the groups `A[n]` and `A^∨[n]`, with groups of height one and their duals for the
  `p`-part; it computes no residue character, transposes no Cartier operator and uses no Verschiebung. This
  roadmap works on the torus over `𝔽_p`, uses no finite flat group, and proves its case in full under the
  fourteen classes of 3.9.

*Status.* Comparison only; no statement of this roadmap is derived from these texts.

*Needs:* nothing beyond the libraries.

### 3.12 The test at `p` and the duality theorem without class arguments

Prove:

- (a) For every prime `p`, every rich trace `tr`, all commutative groups `X`, `Y` over `U_p` and every
  biextension `B` of `(X, Y)` by `𝔾_m` such that `(X, Y, [B])` is a dual pair, the test at `p` for `B` holds:
  `Lock(cap(tr, B), cap(tr, B), p, p)`, and if `cap(tr, B)` is onto, no nonzero element of `HC^i(X)`, `i ≥ 3`, is
  killed by `p`.
- (b) Given (RE), for every prime `p` and every proof `h` that the compact frame of `𝔾_m` over `U_p` is good,
  there is a trace calibrated for `h` that satisfies duality, in the sense of 3.9. As (RE) is a case of the
  section on torsion of cohomology above the non-torsion locus in SchemeAndStackFoundations Layer 2, the
  conclusion holds with no hypothesis.

The instance of 3.9 follows from (b), whose conclusion is the conclusion of 3.9 with none of its fourteen
classes; so does the form given only (Top) and (RE). Its test at `p` follows from (a).

Route. (a) The route of 3.9, steps (i) and (ii), with each of the nine classes at `p` replaced by the theorem of
its owner, stated for the objects of the roadmaps cited, on Mathlib's small étale site: (Dual) by AbelianDualityAndLifting 2.4;
(Rig) by AbelianSchemesAndArithmeticModuli §A0.3, which gives it over every base; (FV) by AbelianDualityAndLifting
3.5(b′), for every base with `p = 0`; (UV) by AbelianDualityAndLiftingPartII 1.2(e), whose route uses no class
argument; (Pulse) by the Theorem of CrystalsAndSyntomicWindowsPartII 3.5(d), given (Dual), (Rig), (FV) and (AS);
(RV) by CrystalsAndSyntomicWindowsPartII 2.8, for every smooth commutative group; (Cart) by the Theorem of
CrystalsAndSyntomicWindowsPartII 2.4; (QC) by 1.2(b); and (AS) by CrystalsAndSyntomicWindows 3.4, given the degree
of Verschiebung, AbelianDualityAndLifting 3.5(c), with a complete route there. (b) Step (iii) of 3.9 with (a) at
`p`: AbelianDualityOnTori 3.11(e) gives, for every prime `p` and every such `h`, a trace calibrated for `h` with no
further hypothesis, and it is rich; AbelianDualityOnTori 3.12(d) gives the test at every prime `ℓ ≠ p` with none
of the four classes of its clause (c) (the top class being proved in AbelianDualityOnTori 2.14 and the tame class
in AbelianDualityOnTori 1.3(d)); AbelianDualityOnTori 2.6(d) assembles `Splits(cap(tr, B))` from the tests at all
primes, `D(U_p)` being finitely generated; AbelianDualityOnTori 3.10(c) gives compatibility; and `HC^i(A)` for
`i ≥ 3` is torsion by AbelianDualityOnTori 2.8(e), which takes (RE), and has no nonzero element killed by a prime,
so it vanishes. Neither (W_p) nor the classes of AbelianDualityOnTori 3.11(c) enter.

*Status.* T1, as far as the owners named prove those statements; the formal library does not state (a) or (b)
in this form.

*Needs:* §§1.2 and 3.9; SchemeAndStackFoundations Layer 2 (its section on torsion of cohomology above the
non-torsion locus); AbelianSchemesAndArithmeticModuli §A0.3; and the sections of AbelianDualityOnTori,
AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and
CrystalsAndSyntomicWindowsPartII that the Dependencies of this layer list for this section.

**Checks.**

- *The zero dual pair.* For `X = Y = U_p`, `HC^i(X) = 0` and `cap = 0 : 0 → 0`; the lock and the torsion clause hold
  trivially, with no class.
- *Not stated for `𝔾_m`.* `(𝔾_m, 𝔾_m)` with a biextension is not a dual pair (neither is an abelian scheme), so (a)
  says nothing about `HC^i(𝔾_m)`; indeed `HC³(𝔾_m)` carries the nonzero `p`-torsion elements on which a rich
  trace takes the value `1/p`.
- *Torsion is needed.* `ℚ` has no nonzero element killed by a prime and is not `0`: in (b) the tests at all
  primes alone do not give `HC^i(A) = 0` for `i ≥ 3`; the torsion of AbelianDualityOnTori 2.8(e), which takes
  (RE), does, with the onto-ness of `cap(tr, B)` that `Splits` gives.

### Examples

- For an elliptic curve `E` over `U_p` with its principal polarisation and Poincaré biextension, 3.12(a) gives the
  lock for `p` on `cap(tr, B) : HC²(E) → Hom(E(U_p), ℚ/ℤ)`; with AbelianDualityOnTori 3.12(d) at every `ℓ ≠ p` and the
  assembly AbelianDualityOnTori 2.6(d), `cap(tr, B)` maps `HC²(E)` onto all characters of the finitely generated
  group `E(U_p)` with divisible kernel.

### Dependencies

3.7 uses 1.1, 1.2, 2.4, 2.6, AbelianDualityOnTori §§1.1, 2.8(b) and 3.10(c), and AbelianDualityAndLifting
§3.6(d). 3.8 uses 1.2, 2.4, 2.5, 2.6, 3.7, AbelianDualityOnTori §§2.6(a), 2.6(c), 2.8(b), 2.8(d), 3.10(c) and
3.10(e), and AbelianDualityAndLifting §3.5(a) (for a Check only). 3.9 uses 1.2, 1.3, 3.8, AbelianDualityOnTori
§§1.1(c), 1.1(d), 1.3(c), 1.4(b), 1.5(b), 2.6(b), 2.6(d), 2.8(e), 3.9(b)–3.9(e), 3.10(c), 3.10(e), 3.11(c), 3.11(d)
and 3.12(c), AbelianDualityOnTori §3.11(a) (for a Check only), AbelianDualityAndLifting §§1.1(b), 2.3, 2.4,
3.5(a), 3.5(b), 3.5(c), 3.6(c) and 3.6(e), AbelianDualityAndLiftingPartII §1.2(e), CrystalsAndSyntomicWindows
§3.4, and CrystalsAndSyntomicWindowsPartII §§2.4, 3.5(d) and 3.5(e). 3.10 uses no section. 3.12 uses 1.2, 3.9,
SchemeAndStackFoundations Layer 2 (its section on torsion of cohomology above the non-torsion locus),
AbelianSchemesAndArithmeticModuli §A0.3, AbelianDualityOnTori §§2.6(d), 2.8(e), 3.10(c), 3.11(e) and 3.12(d),
AbelianDualityAndLifting §§2.4, 3.5(b) and 3.5(c), AbelianDualityAndLiftingPartII §1.2(e), CrystalsAndSyntomicWindows
§3.4, and CrystalsAndSyntomicWindowsPartII §§2.4, 2.8 and 3.5(d).

## Downstream consumers

- FunctionFieldLeadingTermsPartII plans to apply the duality theorem in the formal library's form (3.9), and the form
  with no class argument (3.12(b)) serves the same use.
- FunctionFieldLeadingTermsPartIV plans to name the closed term of the instance among the family's closed terms,
  as provenance.
- AbelianDualityOnTori names this part in its scope and its consumers, as the part that proves the duality class.

Through FunctionFieldLeadingTerms the family reaches the joints of the formal route that
DivisorClassesOnSurfacesOverFiniteFields §10.7 describes.

## Scope and ownership

This roadmap owns: residue duality on the torus as ring theory (0.11) and its identification over `𝔽_p` with
the residue duality of the projective line minus two points (0.13); laws on the torus, the specialization
criterion for étale sheaves with injective specialization maps, the exactness criteria and the passage to
pockets (1.1); the scalar laws, the vanishing for `𝔾_a` under (QC) and the proof of (QC) on Mathlib's site, the
residue character and the duality of `HC¹` of vector groups (1.2); the proof of (W_p) (1.3); the Verschiebung
and Frobenius sequences of a dual pair (2.4), the transposition of the twisted Cartier operator (2.5), shift and
whistle (2.6); the grid lemma, unwinds, shuttles, looms and the loom formula (3.7); the cotype formula, the
characters and the two watches (3.8); the test at `p` and the instance of the duality class (3.9); and the test
at `p` and the duality theorem without class arguments (3.12). The specialization criterion of 1.1(f) and the
grid lemma of 3.7(a) are general statements, about étale sheaves on a locally noetherian scheme and about
complexes in an abelian category; they are stated here, where their first use is. Tau Ceti has the grid lemma
for `J = I`, `f = id` and the middle row short exact (From Tau Ceti, below); 3.7(a) keeps the map `f`, which
the looms use.

What it leaves to named roadmaps, by section, as the contracts below record:

- AbelianDualityOnTori: the torus, its ends, pockets and `HC^i`, frames and `cup_n`, `endPair`, the compact frame
  of `𝔾_m` and good frames (1.1, 1.1(c), (d)); specialization maps (1.2(b)); the tame class and its proof (1.3(c),
  (d)); the top class (1.4(b)) and its proof (2.14); Laurent rings over a field as principal ideal domains
  (1.5(b)); characters, `Splits`, locks and the assembly (2.6(a)–(d)); additivity of `C` (2.7(c)); extensions,
  functoriality, `endPair` in low degrees, four-term sequences and torsion of `HC^i` (2.8(b)–(e)); extensions
  at a point, traces, calibration, duality and the duality class (3.9(a)–(e)); the pairing `cap`, rich traces,
  watches and the test
  at `n` (3.10(c)–(e)); the statement (W_p), the calibrated trace, with and without class arguments, and richness
  (3.11(a)–(e)); the step at `ℓ ≠ p`, with and without class arguments (3.12(c), (d)).
- CrystalsAndSyntomicWindowsPartII: unit `p`-bases, `δ`, `π` and the *Laurent examples* (1.2(a), (b), (e)),
  logarithmic derivatives (1.1(e)), the Cartier sequence and (Cart) (2.4), its étale form (2.7), the restricted
  `p`-power and Verschiebung (2.8), pulses, (Pulse) and (RV) (3.5(c)–(e)).
- CrystalsAndSyntomicWindows: the Artin–Schreier map on constants (1.1(f)(ii)), `pc` and the lift `ṽ` of
  Verschiebung (2.3(h), (i)), and (AS) (3.4).
- CrystalsAndSyntomicWindowsPartVI: pockets, their compact complexes, the pocket of a group, the compact frame and
  the end classes (1.1(e), (f), (i)).
- AbelianDualityAndLifting: commutative groups over a base, dual pairs and tangent modules (Conventions, 1.1(a),
  (b), (g)), (Isog) and (Dual) (2.3, 2.4), Frobenius twists, `F`, `V`, (FV) and the degree of `V` (3.5),
  biextensions, bends, their existence, extensions at a point and (Ext) (3.6(a)–(e)), and (Rig).
- AbelianDualityAndLiftingPartII: universal vector extensions and (UV) (1.2(b), (c), (e)).
- NeronModelsAndHeights: `G_p`, `L_p` and the end maps (1.1(a)), the line, its torus and its ends (1.1(b)).
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII: the étale sheaf of points of a commutative group, its stalks
  and pull-backs (1.2).
- SchemeAndStackFoundations: quasi-coherent cohomology on affine schemes (§2.6), the comparison of topologies
  (§2.10), `𝔾_m` on curves (§2.16), the section on Godement cochains on the small étale site and the section on
  torsion of cohomology above the non-torsion locus in its Layer 2 (stated there by RankGapsOnThickCrosses and by
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII), the latter giving (RE), and completed cohomology with
  supports of a vector bundle on an affine curve with its residue duality (§3.9).
- JacobianChallenge: the residue trace, residues at rational points and the residue theorem (§B.2).
- AbelianSchemesAndArithmeticModuli: rigidity of functions on abelian schemes (§A0.3).

This roadmap does not treat duality over other open subsets of curves, or with finite flat or Néron
coefficients, and does not plan flat duality on curves (Milne, III, Theorem 8.2). Comparisons named in
3.10 are not used by any route here.

## Exact supplier contracts

### From Mathlib

- `LaurentSeries`, `LaurentPolynomial`, `HahnSeries`: the rings `R((T))` and `R[T, T⁻¹]` and their coefficients;
  `LaurentPolynomial.invert`, the automorphism `T ↦ T⁻¹` of `R[T, T⁻¹]`, with `(invert f)[n] = f[−n]` (0.11).
- `IsRegularLocalRing`, `Module.Flat`, `IsPrincipalIdealRing`: regular local rings, flatness and principal ideal
  domains (1.1(f), (h)).
- `AlgebraicGeometry.Scheme.smallEtaleTopology` and `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`: the
  small étale site and the conservativity of its points, by which exactness is tested on stalks (1.1(g)).
- `CategoryTheory.Sheaf.H`: sheaf cohomology on the small étale site (1.2(b)).
- `CochainComplex`, `CategoryTheory.ShortComplex.ShortExact.δ` and `CategoryTheory.Abelian.Pseudoelement`: cochain
  complexes, connecting maps of short exact sequences and pseudo-elements (3.7(a)).

### From Tau Ceti

- `LaurentPolynomial.toLaurentSeries`: the inclusion `R[T, T⁻¹] → R((T))`, a ring map preserving coefficients
  (0.11).
- `LaurentSeries.contract`: for `d ≥ 1` and `r < d`, the Laurent series with coefficients `b[d·n + r]`; at `d = p`,
  `r = 0`, the operator `π` of 0.11(d).
- `TauCeti.LaurentSeries.residueForm` and `TauCeti.LaurentSeries.residueForm_single_right`: the residue form
  `(f, g) ↦ (f·g)[−1]` on `R((T))`, with `residueForm f (T^n·r) = f[−1 − n]·r`; so `Res_0(b dT/T) = b[0]` is
  `residueForm b T⁻¹` (0.11).
- `TauCeti.StrictHenselization.isRegularLocalRing`: the colimit of the étale neighbourhoods of a regular local
  ring, pointed in a field through a local map (the strict henselisation among them), is a regular local ring
  (1.1(f)).
- `TauCeti.IsRegularLocalRing.isDomain`: a regular local ring is a domain (1.1(f)).
- `TauCeti.IsStrictlyHenselianLocalRing`: strictly henselian local rings (1.1(g)).
- `LaurentPolynomial.instIsPrincipalIdealRing`: `K[T, T⁻¹]` is a principal ideal domain for every field `K`
  (1.1(h)).
- `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`: quasi-coherent cohomology of an
  affine scheme vanishes in positive degrees (1.2(b)).
- `HomologicalComplex.HomologySequence.δ_comp_δ_eq_neg`: for a `3 × 3` diagram of complexes in an abelian
  category whose rows and columns are short exact, the connecting map of the bottom row followed by that of the
  left column is minus the connecting map of the right column followed by that of the top row; the case `J = I`,
  `f = id` of 3.7(a), with the same sign.

### From TauCetiRoadmap.AbelianDualityOnTori

The base. Used as stated there: §1.1 (the torus, ends, pockets, `HC^i`, `endPair`, frames and `cup_n`), §1.1(c)
(the compact frame of `𝔾_m`) and §1.1(d) (good frames); §1.2(b) (specialization maps of étale sheaves); §1.3(c),
(d) (the tame class and its proof), §1.4(b) (the top class) and §2.14 (its proof); §1.5(b) (`K[T, T⁻¹]` a
principal ideal domain); §2.6(a) (`ℚ/ℤ` injective: characters extend and factor through maps whose kernel they
kill), §2.6(b) (`Splits`), §2.6(c) (locks, composition and the criterion from commutation, cokernel and kernel
conditions) and §2.6(d) (the assembly: a finitely generated `Y` with `Lock(d, d, ℓ, ℓ)` for every prime `ℓ` has
`Splits(d)`); §2.7(c) (`C(f + g) = C(f) + C(g)`); §2.8(b) (functoriality of `HC`, `HC(n·id) = n`, naturality of
connecting maps), §2.8(c) (`endPair(x) = 0` exactly when `x` comes from a point over `U_p`; `endPair` onto
`HC¹(A)` when `H¹(U_p, A_id) = 0`; naturality), §2.8(d) (a four-term exact sequence splits into two short exact
ones) and §2.8(e) (under (RE), `HC^i` of a coefficient pocket is torsion for `i ≥ 2`; a torsion group with no
nonzero element killed by a prime is `0`); §3.9(a)–(e) (extensions at a point and `δ_E`, traces and calibration,
compatible pairings, satisfying duality for dual pairs of projective abelian schemes with `D(U_p)` finitely
generated, the duality class); §3.10(c) (`cap(tr, B)`, the compatible pairing, natural along bends), §3.10(d) (rich traces; a
character with the value `1/n` on a group of order `n`) and §3.10(e) (watches, their composition, the test at `n`
from a watch for `(n, n)`); §3.11(a) (the trace of a good frame, `n·cup_n(x) = 0`), §3.11(b) (the statement (W_p)),
§3.11(c) (under (RE), (Top) and (Tame), a calibrated trace from (W_p) and `h`), §3.11(d) (calibrated traces are
rich) and §3.11(e) (for every prime `p` and every such `h`, a calibrated trace with no further hypothesis, rich);
§3.12(c) (under (Ext), (Isog), (Top) and (Tame), for primes `ℓ ≠ p`, a rich trace and a dual pair `(A, D, [B])`
with `D(U_p)` finitely generated, the test at `ℓ`) and §3.12(d) (the same with none of these four classes).

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

§1.1(f)(ii) (`x ↦ x − x^p` onto `k`); §2.3(h) (`pc`, additive and natural, `pc(i v) = v^(p) − M v`); §2.3(i) (for a
universal vector extension of an abelian scheme, the lift `ṽ : A(t) → E(s)` of Verschiebung, `q ∘ ṽ = V`,
`pc ∘ ṽ = 0`, natural in `R`); §3.4 ((AS): for an abelian scheme `A` over `Spec k` with a universal vector extension,
`R` of characteristic `p` and `t = Frob ∘ s`, `ṽ` injective with image the kernel of `pc`, `pc` onto for `R`
strictly henselian, and totality; T2 given the degree class of AbelianDualityAndLifting §3.5(c)).

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartII

§1.1(e) (the logarithmic derivative `dlog_D` of a point fixed by `D`, additive and natural); §1.2(a) ((PB), `π`,
`π(x^p·y) = x·π(y)`, the coefficient map), §1.2(b) (the Euler derivation `δ`, `δ^p = δ`, `δ^(p−1)x = x − (πx)^p`),
§1.2(e) ((PB) passes to localisations, étale algebras and strict local rings) and its *Laurent examples* ((PB) for
`T` in `R[T, T⁻¹]` and `R((T))` for `R` perfect of characteristic `p`, and for `ι_v(T)` at the ends, `(πx)_j^p = x_(pj)`);
§2.4 ((Cart), a theorem: for `R` with (PB), a commutative group `A` over `Spec k` with a tangent basis on a finite
set, `s′ = Frob ∘ s` and `J` with (Cross), clauses (1)–(5), with strict henselianity and smoothness where stated,
and the unit clauses (6)–(10)); §2.7 (the Cartier sequence as an exact sequence of étale sheaves on `Spec R`, for
`A` smooth and `J` natural with (Cross)); §2.8 ((Cross) for `J = dV` for every smooth commutative group with
`p = 0`, with no class); §3.5(c) (pulses and their laws (move), (left), (right), (ink), (Frobenius), (vectors),
(Verschiebung), (Cartier), (pc on vectors), (restricted power)), §3.5(d) ((Pulse): a pulse exists for every dual
pair over a principal ideal domain with a universal vector extension, given (Dual), (Rig), (FV) and (AS)) and
§3.5(e) ((RV)).

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI

§1.1(e) (pockets on Mathlib's small étale site, their banks and compact complexes `C` on Godement complexes,
maps and stalkwise short exact sequences of pockets giving maps and short exact sequences of `C`) and §1.1(f)
(the pocket of a commutative group over `Spec G_p`, with `U = A_id` and the sheaves of points at the ends through
`tip_v`) and §1.1(i) (the compact frame of a group and its end classes).

### From TauCetiRoadmap.AbelianDualityAndLifting

The Conventions (commutative groups over a base: group objects over the base, separated and of finite type,
given by their points; abelian schemes; (Rig) among the instance arguments) and §1.1(a) (good projective
commutative groups are the projective abelian schemes), §1.1(b) (dual pairs)
and §1.1(g) (tangent modules); §2.3 ((Isog)) and §2.4 ((Dual)), with complete routes there; §3.5 (Cartesian arrows
along Frobenius, relative Frobenius `F`), §3.5(a) (for `G` smooth, the Verschiebung `V` with `V ∘ F = [p]` and
`F ∘ V = [p]`), §3.5(b) and (b′) ((FV) for abelian schemes, over every base with `p = 0` in (b′)) and §3.5(c), (c′)
(the degree of `V`); §3.6(a) (biextensions in frame coordinates, `gap`, `l`, `r`), §3.6(b) (bends, vanishing on the
axes), §3.6(c) (a bend over `(f, g)` exists when `(1 × g)^*[B] = (f × 1)^*[C]` for abelian schemes), §3.6(d) (row
extensions at a point exist, the extensions of this roadmap) and §3.6(e) ((Ext)); (Rig) holds by
AbelianSchemesAndArithmeticModuli §A0.3.

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

§1.2(b) (vector extensions with coordinates, exact on points over every ring), §1.2(c) (universal vector
extensions: `A` an abelian scheme of relative dimension `n`, `E` smooth, universal over every base change)
and §1.2(e) ((UV): over a principal ideal domain every abelian scheme has one, with a route using no class).

### From TauCetiRoadmap.NeronModelsAndHeights

§1.1(a) (`G_p`, `L_p`, the signs of the ends and the end maps `ι_e` over every ring, injective, compatible with
coefficient maps) and §1.1(b) (the line, its torus and its two ends).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

§1.2(a) (for a commutative group scheme `A` over a locally noetherian `S` and `s : X → S`, the sheaf `A_s` on
`X_ét` with global sections the `S`-morphisms `X → A` and stalk `A(O^sh_(X,x))` at a geometric point), §1.2(b)
(functoriality in homomorphisms) and §1.2(c) (pull-back along morphisms over `S`).

### From TauCetiRoadmap.SchemeAndStackFoundations

§2.6 (quasi-coherent cohomology; with Tau Ceti's
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, vanishing on affine schemes), §2.10
(`quasiCoherent_topology_comparison`: Zariski, étale and fppf cohomology of a quasi-coherent sheaf agree) and
§2.16 (`curve_Gm_cohomology`: `H^q(X_ét, 𝔾_m) = 0` for `q ≥ 2` on a smooth curve over an algebraically closed
field). In Layer 2, the section on Godement cochains on the small étale site, which RankGapsOnThickCrosses states
there (the Godement complexes compute `CategoryTheory.Sheaf.H`, strictly functorially), and the section on
torsion of cohomology above the non-torsion locus, which DivisorClassesOnSurfacesOverFiniteFieldsPartIII states
there (on a scheme whose underlying space is noetherian, `H^i(X, A)` is torsion for `i > d` when the stalks of
`A` are torsion at the geometric points whose image has a closure of dimension `> d`; its case with no such
point is (RE)).

§3.9 (completed cohomology with supports of a vector bundle on an affine curve, and its residue duality): for a
smooth projective geometrically irreducible curve `X` over a field `k`, a nonempty finite set `S` of closed
points, `U = X ∖ S` and `E` locally free of finite rank on `X`, (i) `Γ(U, E)` embeds discretely in the sum of the
completed stalks `Ê_x`, `x ∈ S`, and the quotient `H¹_c(U, E)` is `H¹` of the fibre of `RΓ(U, E)` to the
cohomology of the completed local fields, its only nonzero cohomology, and the inverse limit of the
`H¹(X, E(−nD))`; (ii) the residue pairing with `Γ(U, E^∨ ⊗ Ω¹_(U/k))`, through the residues of JacobianChallenge
§B.2, maps `H¹_c(U, E)` bijectively onto the full `k`-linear dual; (iii) over `𝔽_q`, through `Tr_(𝔽_q/𝔽_p)` and
an injective `𝔽_p → ℚ/ℤ`, onto all additive characters. Its route uses the residue theorem and Serre duality of
JacobianChallenge §B.2 (Tate 1968, Section 3, Theorem 3 and its Corollary, p. 155; Section 4, Theorem 5 and its
Corollary, pp. 158–159). Used in 0.13, for `X = ℙ¹` over `𝔽_p`, `S = {0, ∞}`, `E = O` and `ω₀ = dT/T`.

### From TauCetiRoadmap.JacobianChallenge

§B.2 (the trace `tr_(X/k)` as a sum of Tate's residues at closed points of arbitrary residue field; at a rational
point with uniformizer `t`, the residue of `f·dt` is the coefficient of `t⁻¹` in `f`; the residue theorem;
`serreDuality_exists_trace`), for 0.13.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A0.3 (rigidity: `Γ(S, O_S) → Γ(A, O_A)` is bijective for an abelian scheme `A` over every base `S`, which gives
(Rig)), for 3.12.

## References

- [MilneADT] J. S. Milne, *Arithmetic Duality Theorems*, second edition, BookSurge, 2006; electronic version on
  the author's page. II, Proposition 5.1 (p. 197) and Theorem 5.2 (pp. 199–200); III, Theorem 5.1 (p. 267), Theorem
  5.6 (p. 268), Example 5.9 (p. 270), Propositions 5.10–5.11 (p. 271), Lemma 8.1 (p. 289), Theorem 8.2 (p. 290),
  Lemma 8.5 (p. 291), Propositions 9.1–9.2 (p. 295), Theorem 9.4 and Corollary 9.5 (p. 297), Corollary 9.7 (p. 298).
- [Suz20] T. Suzuki, *Duality for cohomology of curves with coefficients in abelian varieties*, Nagoya Math. J. 240
  (2020), 42–149; arXiv:1803.09291v4, numbered as in v4. Theorem A (p. 3), Theorem 3.1.3 (p. 40), Proposition 3.2.1
  (p. 41), Theorem 3.4.1 (p. 61), Proposition 4.1.4 (p. 65), Propositions 4.2.2–4.2.3 (p. 67), 4.2.5 (p. 69), 4.2.8
  (p. 72), 4.2.10 and Remark 4.2.11 (p. 73).
- [tate1968] J. Tate, *Residues of differentials on curves*, Ann. Sci. École Norm. Sup. 1 (1968). Section 3,
  Theorem 2 (p. 155), residues at a rational point (0.13); Section 3, Theorem 3 and its Corollary (p. 155), the
  residue theorem, and Section 4, Theorem 5 (p. 158) and its Corollary (p. 159), duality of repartition classes
  (SchemeAndStackFoundations §3.9).
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, github.com/openai/math,
  folder lean/OAI, commit 25d68c0; machine-written, not refereed, read as text. Files under
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD: CompactSupportDuality/{Gen, Law, LawEt, PocketLaw, Scalar, Residue,
  Column, High, WildBr, Trace, Steps, Transpose, Shift, Whistle, Grid, Weave, Loom, Grids, Cotype, Wild, Watch,
  Lock, Duality, Spec}.lean, EtaleCohomology/QC.lean, StatementComparison/EtalePullback.lean and
  Assembly/BirchSwinnertonDyer.lean.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release preprint,
  December 19, 2026 edition, not peer reviewed. Section 13.2.1, duality over the locus of good reduction (p. 64).
