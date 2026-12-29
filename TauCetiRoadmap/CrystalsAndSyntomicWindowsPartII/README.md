# Roadmap: crystals and syntomic windows, part II: logarithmic derivatives, the Cartier sequence and the pulse of a biextension

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group, with the
rank and leading-coefficient formula of Birch and Swinnerton-Dyer, for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those
inputs, that the formula follows once one primary part of `Ш` is finite, has a formal proof whose step
at the characteristic rests on the crystal of a universal vector extension and its syntomic window
comparison, built by the later parts of CrystalsAndSyntomicWindows on this part and applied by
AbelianDualityOnToriPartII and FunctionFieldLeadingTermsPartIV.

This part is the infinitesimal calculus in characteristic `p` beneath them. Fix a prime `p`. For a
commutative group over a scheme and a derivation `D` of a ring `R` with `p = 0` fixing a point `s` of
the base, the *logarithmic derivative* `dlog_D x` of a point `x` over `s` is the difference of its two
first-order thickenings, a tangent vector at `s`; how `dlog` changes from `D` to `D^p` defines the
*restricted `p`-power* `v ↦ v^[p]` of tangent vectors. A unit `t` of `R` is a *`p`-basis* if every
element is `Σ_(i<p) c_i^p t^i` for exactly one `(c_0, …, c_(p−1))`; then `R` carries the derivation
`δ` with `δt = t` and the operator `π(Σ c_i^p t^i) = c_0`. The headline theorems:

- *The Cartier sequence.* Let `t` be a unit `p`-basis of `R`, `A` a commutative group over `Spec k`
  with a tangent basis on a finite set `I`, `s : k → R`, `s′ = Frob ∘ s`, and `J` a linear map from the
  tangent module at `s′` to that at `s` with `v^[p] = Frob_*(J v)`. Then
  `0 → A(s) → A(s′) → R^I → R^I → 0` (Frobenius, `dlog` along `δ`, and `π − J`, in coordinates) is a
  complex exact at its first two places, and exact when `R` is strictly henselian and `A` smooth; for
  `𝔾_m` it is `1 → R^× → R^× → R → R → 0` with `a ↦ a^p`, `a ↦ a⁻¹δa` and `π − 1`. For `A` smooth and
  `J` natural under étale base change, it is exact on the small étale site of `Spec R`.
- *The restricted `p`-power is the differential of Verschiebung.* For a separated commutative group
  scheme `Y`, smooth of finite type over a base with `p = 0`, a ring point `s`, `t = Frob ∘ s` and a
  tangent vector `v` at `t`, `v^[p] = Frob_*(dV v)`, `dV` the tangent map of the Verschiebung; so the
  Cartier sequence applies with `J = dV`.
- *The pulse of a biextension.* Given four named classes, for a principal ideal domain `k` with
  `p = 0`, a dual pair of abelian schemes `(X, Y)` with a biextension by `𝔾_m` and a universal vector
  extension of `X` has a *pulse*: a logarithmic derivative of frames measured against the universal
  vector extension, with ten laws, among them a Cartier identity.

PCurvature gives the `p`-th power of a derivation and the rank-one `p`-curvature; the first part of
CrystalsAndSyntomicWindows gives points over ring maps, tangent bases, Frobenius and Verschiebung on
fibres; AbelianDualityAndLifting and its Part II give groups over a base, tangent modules, dual pairs,
biextensions and universal vector extensions; GaussManinAndKatzPCurvature, ReductiveGroupsPartII and
AbelianSchemesAndArithmeticModuli state three general inputs: the sequence of units over a ring with a
unit `p`-basis, Lang's theorem over strictly henselian rings, and the vector extension of a
biextension.

Layer 1 below treats derivations, logarithmic derivatives and unit `p`-bases; Layer 2 the transport
from `D` to `D^p`, the restricted `p`-power, integration, the Cartier sequence and the comparison with
Verschiebung; Layer 3 notes and pulses of a biextension.

## Conventions

- **Rings and derivations.** `p` is a prime; rings are commutative; "`p = 0` in `R`" is said where it
  is used. A derivation of `R` is an additive `D : R → R` with `D(xy) = x·Dy + y·Dx` (Mathlib's
  `Derivation ℤ R R`); `Dⁿ` is its `n`-th iterate and, when `p = 0` in `R`, `D^p` is the derivation of
  PCurvature §0.3 (Tau Ceti `Derivation.pPow`). `Frob` is `x ↦ x^p`; for `x ∈ Rⁿ`, `x^(p)` is the
  coordinatewise `p`-th power and `w·v` the dot product; `R[ε]` is the ring of dual numbers. A ring is
  *strictly henselian* if it is a henselian local ring with separably closed residue field (Tau Ceti
  `TauCeti.IsStrictlyHenselianLocalRing`).
- **Groups and points.** A commutative group over a scheme `S` is one in the sense of the Conventions of
  AbelianDualityAndLifting (*Groups over a base*, where Cartesian arrows are defined as well): a
  commutative group object of the schemes over `S` whose structure morphism is separated and of finite
  type, that is, a scheme separated and of finite type over `S` with a commutative group law on its
  points `G(s)` over every ring point `s ∈ S(R)`, natural in ring maps. For `i : R → A`,
  `s_A = S(i)(s)`, and `v_A` is the image of `v` under the map that `i` induces. Over `S = Spec k`,
  `A(s)` for `s : k → R` is the group of points over `s`, homomorphisms of fibres and the base change
  `f^(p)` are those of CrystalsAndSyntomicWindows §2.3, and `t = Frob ∘ s`. A point over `R` is read
  over `R[ε]` through the inclusion.
- **Tangent modules.** `Tan_s G` is the tangent module `Tan(G, s)` of AbelianDualityAndLifting §1.1(g):
  the kernel of reduction from the points of `G` over `s` followed by `R → R[ε]` to `G(s)`, an
  `R`-module, `a` acting through `ε ↦ aε`. A ring map `φ : R → R′` induces the semilinear map
  `φ_* : Tan_s G → Tan_(φ∘s) G`; `Frob_* : Tan_s G → Tan_(Frob∘s) G` is the one induced by `Frob`. A
  *tangent basis* of `G` over `Spec k` on a set `I` is a family of `R`-linear isomorphisms
  `coord_s : Tan_s G ≅ R^I`, natural in `R` (CrystalsAndSyntomicWindows §2.3(g)); in a tangent basis
  `Frob_*` is `v ↦ v^(p)`.
- **Frames.** Frame values of a biextension are units written additively, as in AbelianDualityAndLifting
  §3.6: for a frame value `a` standing for the unit `u`, `dlog_D a = u⁻¹·Du` and `Frob(a)` stands for
  `u^p`. For a unit `u = a + bε` of `R[ε]`, `tick(u) = a⁻¹b ∈ R`; it is additive in `u`
  (`tick(uu′) = tick(u) + tick(u′)`), commutes with ring maps (`tick(φ[ε](u)) = φ(tick(u))` for
  `φ : R → R′` and `φ[ε] : R[ε] → R′[ε]` the map it induces) and vanishes on units of `R`.
- **Routes and statuses.** A *complete route* (the status T1) uses only Mathlib, the pinned Tau Ceti,
  cited sections of other roadmaps and earlier sections, and writes out every side condition. *The
  library's route* (the status T2) is an exact statement with the route the formal library OAI26lib
  takes, step by step, its side conditions being the library's. "Proved in the formal library" means a
  declaration with a closed term there; the library works with `Scheme.{0}` and rings in `Type`, and the
  phrase refers to that case. The Provenance section below names the files.
- **Named classes.** Some statements assume named classes, as the formal library does: (Dual), the class
  of the dual (AbelianDualityAndLifting §2.4); (Rig), for every locally Noetherian `S` and every abelian
  scheme `A` over `S`, `Γ(S, O_S) → Γ(A, O_A)` is bijective (the rigidity class among
  AbelianDualityAndLifting's instance arguments); (FV), the adjunction class of Frobenius and
  Verschiebung (AbelianDualityAndLifting §3.5(b)); (AS), the Artin–Schreier class
  (CrystalsAndSyntomicWindows §3.4); (UV), the existence of universal vector extensions over principal
  ideal domains (AbelianDualityAndLiftingPartII §1.2(e)). Five classes are stated here: (PB) in 1.2(a),
  (Cross) and (Cart) in 2.4, (Pulse) in 3.5(d) and (RV) in 3.5(e). No statement here assumes the
  resolution statement (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6; the closed terms of
  (Dual) and (AS) in the formal library pass through it, as AbelianDualityAndLifting records.
- **Numbering.** Layer 1 holds 1.1 and 1.2, Layer 2 holds 2.3 and 2.4, Layer 3 holds 3.5; their clause
  letters, the named paragraphs *Laurent examples*, *Lifting* and *Dual numbers* of 1.2, the clause
  numbers (1)–(10) of 2.4, the law names of 3.5(c) and the labels above are fixed. The general forms
  continue the count: 1.6 in Layer 1, 2.7 and 2.8 in Layer 2.
- **General statements in neighbouring roadmaps.** Three statements these sections use belong to the
  subjects of other roadmaps and are stated there, in their generality: the logarithmic sequence of
  units over a ring with a unit `p`-basis is GaussManinAndKatzPCurvature §2.5, the vector extension of
  a biextension is AbelianSchemesAndArithmeticModuli §A4.15, and Lang's theorem over strictly henselian
  rings is ReductiveGroupsPartII §RG2.3.11. The biextensions by `𝔾_m` of commutative group schemes over
  a base, with their row extensions and Baer sums, on which the second of these rests, are
  AbelianSchemesAndArithmeticModuli §A2.12, the section that AbelianDualityAndLifting adds at the end of
  that roadmap's Layer A2.
- **Citations of other roadmaps.** A section of another roadmap is cited by that roadmap's name, a
  section sign and the id of the section; a letter after the id names the clause of that section that is
  used (CrystalsAndSyntomicWindows §2.3(g) is clause (g) of its section 2.3). The *Needs:* lines name
  CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII without ids, and the `### Dependencies`
  of each layer list, section by section and clause by clause, the sections of these two roadmaps, and
  of AbelianDualityAndLifting, that each section uses. The sections AbelianSchemesAndArithmeticModuli
  §A2.12 and DerivedDeRhamCohomology §0.27, which AbelianDualityAndLifting and
  ResolutionInPositiveCharacteristicPartV add to those roadmaps, are cited on the lines of needs by the
  layer that holds them, with the id of the section and a description, and with a section sign in the
  text and in the Dependencies paragraphs. The section *p-bases of rings* that
  ResolutionInPositiveCharacteristicPartII adds at the end of DerivedDeRhamCohomology Layer 0 is cited by
  its title.

**Checks.**

- The sign of `dlog`: for `𝔾_m` over `R = 𝔽_p[T, T⁻¹]`, `D = T·d/dT` and `x = T`, the point
  `edge_D(T) = T + εT` divided by `T` is `1 + ε`, so `dlog_D T = 1`. The difference taken the other way
  round, the lift by `edge_0` minus the lift by `edge_D`, gives `−1`.
- The normalisation of `δ`: on `𝔽_p[T, T⁻¹]` with `t = T`, `δ = T·d/dT` has `δ(T^j) = j·T^j` and
  `δ^p = δ`, since `j^p = j` in `𝔽_p`. The derivation `d/dT`, normalised by `t ↦ 1`, has
  `(d/dT)^p = 0`, and at `x = T` with `p ≥ 3` it gives `(d/dT)^(p−1)(T) = 0`, whereas the identity
  `δ^(p−1)x = x − (πx)^p` of 1.2(b) requires `T − 0 = T`.
- The operator `π`: on `𝔽_p[T, T⁻¹]`, `T^p = (T)^p·T^0`, so `π(T^p) = T`. The variant `x ↦ c_0^p` would
  give `T^p` and break `π(x^p) = x`.
- `tick` is additive: `tick((a + bε)(c + dε)) = (ac)⁻¹(ad + bc) = a⁻¹b + c⁻¹d`, and `tick` of a unit of
  `R` is `0`.

## Layer 1: Derivations in characteristic p and rings with a unit p-basis

### 1.1 Derivations in characteristic p and logarithmic derivatives

**(a) Powers.** Let `p = 0` in `R` and `D` a derivation of `R`. Then `D^p` is a derivation; for a ring
map `φ : R → R′` and a derivation `D′` of `R′` with `D′ ∘ φ = φ ∘ D`, also `D′^p ∘ φ = φ ∘ D^p`; and
`(cD)^p = c^p·D^p` when `Dc = 0`. The first clause is PCurvature §0.3 (`Derivation.pPow`); the second is
the iteration of `D′ ∘ φ = φ ∘ D`; the third is Hochschild's formula of PCurvature §0.3
(`Derivation.pPow_smul`), whose correction term `(cD)^(p−1)(c)` vanishes because `(cD)(c) = c·Dc = 0`.

**(b) The chain formula.** Let `p = 0` in `R`, `D` a derivation of `R` and `a, x_0, …, x_p ∈ R` with
`D x_i = a·x_(i+1)` for `i < p`. Then `D^p x_0 = a^p·x_p + D^(p−1)(a)·x_1`. Hence:

- (i) for a ring map `i : S → R` and a derivation `E` of `S` with `D(i x) = a·i(E x)` for all `x`,
  `D^p(i x) = a^p·i(E^p x) + D^(p−1)(a)·i(E x)`;
- (ii) for a unit `u` of `R`, `u⁻¹·D^p u = (u⁻¹Du)^p + D^(p−1)(u⁻¹Du)`.

With `S = R`, `i = id` and `D = aE`, (i) is Hochschild's formula (PCurvature §0.3,
`Derivation.pPow_smul`); (ii) is the vanishing of the rank-one `p`-curvature of the connection
`d − du/u` (PCurvature §1.4, `Derivation.pow_add_iterate_eq_of_unit` with `a = −u⁻¹Du` and
`b = −u⁻¹D^p u`). Route (complete): by induction on `1 ≤ n ≤ p`, `Dⁿ x_0 = Σ_(1≤k≤n) c_(n,k)·x_k` with
`c_(1,1) = a` and `c_(n+1,k) = D(c_(n,k)) + a·c_(n,k−1)` (`c_(n,0) = c_(n,n+1) = 0`), so `c_(n,n) = aⁿ`, `c_(n,1) = D^(n−1)(a)`, and
each `c_(n,k)` is one polynomial with integer coefficients in `a, Da, D²a, …`. It remains that `c_(p,k)`
is `0` modulo `p` for `1 < k < p`. In `C = 𝔽_p[a_0, a_1, …, y_0, y_1, …]` with the derivation
`a_j ↦ a_(j+1)`, `y_j ↦ a_0·y_(j+1)`, `D^p y_0 = Σ_k c_(p,k)(a_0, a_1, …)·y_k`. On `C[1/a_0]` the
derivation `E = a_0⁻¹D` has `E y_j = y_(j+1)` and `D = a_0·E`, so Hochschild's formula gives
`D^p y_0 = a_0^p·y_p + D^(p−1)(a_0)·y_1`; `a_0` is not a zero divisor and the `y_k` are free over
`𝔽_p[a_0, a_1, …]`, so `c_(p,k) = 0` for `1 < k < p`. For (i) take `x_j = i(E^j x)`; for (ii) `x_j = u`
and `a = u⁻¹Du`. The formal library states the formula for a sequence indexed by `ℕ` with
`D x_i = a·x_(i+1)` for every `i`.

**(c) Edges.** For a derivation `D` of `R`, `edge_D : R → R[ε]`, `x ↦ x + ε·Dx`, is a ring map and a
section of `ε ↦ 0`; every ring section of `ε ↦ 0` is `edge_D` for exactly one derivation `D`; `edge_0`
is the inclusion. The correspondence between derivations and sections is the case `B = R[ε]`,
`I = εR ≅ R` of Mathlib's `derivationToSquareZeroEquivLift` (derivations into a square-zero ideal `I`
of `B` correspond to the lifts to `B` of the map to `B/I`), and is cited from there. Tau Ceti's
`Derivation.toDualNumberAut` is the automorphism of `R[ε]` fixing `ε` that restricts to `edge_D` on `R`,
and `TauCeti.derivationEquivInfinitesimalDualNumberAut` identifies derivations with such automorphisms;
the section form is their restriction to `R`.

**(d) Fixed points.** For a scheme `S` and `s ∈ S(R)`, a derivation `D` of `R` *fixes* `s` if
`S(edge_D)(s) = S(edge_0)(s)` in `S(R[ε])`. For `S = Spec k` and `s : k → R` this says `D ∘ s = 0`. If
`D` fixes `s`, then `D` fixes the image of `s` under every morphism of schemes; so does `rD` for
`r ∈ R`, and, when `p = 0` in `R`, `D^p`; and if `D′ ∘ φ = φ ∘ D` for a ring map `φ : R → R′`, then
`D′` fixes `S(φ)(s)`. For `R` local, `s` is fixed by `D` if and only if `D` kills the value at `s` of
every function defined on an open neighbourhood of the image of the closed point. Route: complete,
except the last sentence and the clause on `D^p`, which take the library's route: two points over
`R[ε]` are equal if they agree over every localisation of `R` at a prime; `D` extends to these
localisations by (f); and over a local ring `D^p` kills what `D` kills.

**(e) The logarithmic derivative.** Let `G` be a commutative group over a scheme `S`, `s ∈ S(R)` and `D`
a derivation of `R` fixing `s`. For `x ∈ G(s)` the points `G(edge_D)(x)` and `G(edge_0)(x)` lie over
the same point of `S(R[ε])` and reduce to `x`; put `dlog_D(x) = G(edge_D)(x) − G(edge_0)(x) ∈ Tan_s G`.
Then:

- `dlog_D : G(s) → Tan_s G` is additive;
- `dlog_D x = 0` if and only if `D` fixes `x` as a point of the scheme `G`;
- `dlog` commutes with ring maps commuting with the derivations, with homomorphisms of groups (through
  their tangent maps) and with Cartesian arrows;
- `dlog_0 = 0`, `dlog_(rD) = r·dlog_D` for `r ∈ R`, and `dlog_(D+E) = dlog_D + dlog_E` whenever `D`,
  `E` and `D + E` fix `s`.

For `𝔾_a` it is `x ↦ Dx` (`edge_D(x) − x = ε·Dx`; this case is not in the formal library); for `𝔾_m`
it is `x ↦ x⁻¹Dx` (2.3(e)). Route:
complete but for the sum formula. `G(edge_D)` and `G(edge_0)` are homomorphisms; the kernel is the
definition of fixed; `edge_(rD)` is `edge_D` followed by `ε ↦ rε`, which is the module structure of
`Tan`. The sum formula takes the library's route: equality in `Tan_s G` is tested after maps to local
rings (AbelianDualityAndLifting §1.1(g)); for `R` local, the point `x + v` over `R[ε]` is determined by
the `ε`-coefficients of the values at it of the functions defined near `x`, these are additive in `v`,
and for `v = dlog_D x` the coefficient at `f` is `D(f(x))`, additive in `D`.

**(f) Localisation.** A derivation of `R` extends uniquely to every localisation `S⁻¹R`, with
`D(x/1) = D(x)/1` (Tau Ceti `Derivation.extendOfIsLocalization`,
`Derivation.extendOfIsLocalization_algebraMap`, uniqueness by `IsLocalization.eq_of_leibniz`), and
`D(I^(n+1)) ⊂ Iⁿ` for every ideal `I` (Tau Ceti `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`). A
family `(D_i)` of derivations of `R` *detects linear terms at an ideal* `P` if every `f ∈ P` with all
`D_i f ∈ P` has `s·f ∈ P²` for some `s ∉ P`. For a localisation `R → S` and an ideal `Q` of `S`, the
extended family detects linear terms at `Q` if and only if `(D_i)` does at `Q ∩ R`; for `P` prime,
`(D_i)` detects linear terms at the maximal ideal of `R_P` if and only if it does at `P`. Route
(complete): clear denominators. For `y = a/b ∈ Q`, `a ∈ Q ∩ R` and `D_i a = D_i(y)·b + y·D_i(b) ∈ Q`;
and `s·x ∈ Q²` with `s = a/b` gives `m·a·x ∈ (Q ∩ R)²` for some `m` in the multiplicative set, because
`Q² = (Q ∩ R)²·S`.

**Checks.**

- On `𝔽_p[x]`, `(d/dx)^p = 0` and `(x·d/dx)^p = x·d/dx`, as (b)(i) gives with `a = x`, `E = d/dx`:
  `x^p·E^p + (xE)^(p−1)(x)·E = 0 + x·E`. A chain formula without the term `D^(p−1)(a)·x_1` would give
  `(x·d/dx)^p = 0`, refuted at `x`, where `(x·d/dx)^p(x) = x`.
- `p = 3`: `D³x_0 = a³x_3 + 3a·Da·x_2 + D²a·x_1`, and the middle coefficient vanishes only because
  `p = 3`; in characteristic `0` the square of `d/dx` on `ℚ[x]` is not a derivation:
  `(d/dx)²(x·x) = 2 ≠ x·0 + x·0`.
- `D = 0` fixes every point and `dlog_0 = 0`.
- On `R = 𝔽_p[T]` with the identity `s : 𝔽_p[T] → R`, `d/dT` does not fix `s` (`d/dT ∘ s ≠ 0`), its
  `p`-th power `0` does, and `d/dT` fixes `t = Frob ∘ s`, `T ↦ T^p`.
- `{d/dx}` detects linear terms on `k[x]` at `P = (x)`: if `f = xg` and `f′ = g + xg′ ∈ P` then
  `g ∈ P` and `f ∈ P²`. The family `{0}` does not: `f = x` is in `P`, `0 ∈ P`, and `s·x ∉ P²` for
  `s ∉ P`.

*Status.* (a)–(c) and (f) complete routes; (d) complete but for its last sentence and the clause on
`D^p`, which take the library's route; (e) complete but for the sum formula, which takes the library's
route. All proved in the formal library, with no class argument, except the case of `𝔾_a` in (e).

*Needs:* PCurvature §§0.3 and 1.4; Mathlib `DualNumber`, `Derivation`, `derivationToSquareZeroEquivLift`,
`IsLocalization`; Tau Ceti
`Derivation.pPow`, `Derivation.pPow_smul`, `Derivation.pow_add_iterate_eq_of_unit`,
`Derivation.toDualNumberAut`, `TauCeti.derivationEquivInfinitesimalDualNumberAut`,
`Derivation.extendOfIsLocalization`, `Derivation.extendOfIsLocalization_algebraMap`,
`IsLocalization.eq_of_leibniz`, `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`;
AbelianDualityAndLifting §1.1.

### 1.2 Rings with a unit p-basis

**(a) Definition.** For a ring `R` with `p = 0` and `t ∈ R`, `{t}` is a *`p`-basis* of `R` if every
`x ∈ R` is `Σ_(i<p) c_i^p·t^i` for exactly one `p`-tuple `(c_0, …, c_(p−1))` of elements of `R`. This
is the `p`-basis of a ring of DerivedDeRhamCohomology §0.27 (*p-bases of local rings and regularity
over a perfect field*: a family `(x_j)` is a `p`-basis when `(c_e) ↦ Σ_e c_e^p·Π_j x_j^(e_j)`, on
finitely supported families indexed by the exponents of finite support with `0 ≤ e_j < p`, is
bijective) for the one-element family `{t}`, and is cited from there. The formal library's notion is
the case of a finite family (1.6); for a field it is the `p`-basis of DerivedDeRhamCohomology §0.23 and
Tau Ceti's `TauCeti.IsPBasis`. *(PB) for `(R, t)`*: `p = 0` in `R`, `t` is a unit, and `{t}` is a
`p`-basis (`HasUnitPBasis`, a structure with these three fields, the last the bijectivity of
`(c_0, …, c_(p−1)) ↦ Σ_(i<p) c_i^p·t^i`). The *coefficient map* `coeff : R → R^p`,
`x ↦ (c_0, …, c_(p−1))`, is the inverse of that bijection (`HasUnitPBasis.coeff`), the family of the
Cartier coefficients of DerivedDeRhamCohomology §0.27 for `{t}`; put `π x = c_0` (`HasUnitPBasis.pi`).
Under (PB):

- `x ↦ x^p` is injective and `π(x^p) = x` (GaussManinAndKatzPCurvature §2.5, whose hypothesis is (PB));
  so `R` is reduced, as is every ring with a `p`-independent family (clause (a) of the section *p-bases
  of rings* of DerivedDeRhamCohomology Layer 0);
- `coeff` is an additive bijection with `coeff(x^p·y) = x·coeff(y)`: the laws of the Cartier
  coefficients stated in DerivedDeRhamCohomology §0.27, cited from there;
- `coeff` commutes with every ring map `f : R → R′` with `f(t) = t′` between rings with (PB) for `t`
  and `t′`;
- `π(x^p·y) = x·π(y)`.

**(b) The Euler derivation.** Under (PB) there is exactly one derivation `δ` of `R` with `δt = t`,
namely `δ(Σ c_i^p·t^i) = Σ i·c_i^p·t^i` (`HasUnitPBasis.euler` is this formula). It satisfies `δ^p = δ`,
`δ(x^p) = 0`, `π ∘ δ = 0`; `δx = 0` if and only if `x` is a `p`-th power, if and only if `x = (πx)^p`;
and `δ^(p−1)x = x − (πx)^p`. The formula, `δt = t`, `δ^p = δ`, the description of `ker δ` and
`δ^(p−1)x = x − (πx)^p` are stated in GaussManinAndKatzPCurvature §2.5 and cited from there; that `δ`
exists and is unique is also the case of `{t}` of clause (b) of the section *p-bases of rings* of
DerivedDeRhamCohomology Layer 0 (a derivation is determined by its values on a `p`-basis, which may be
prescribed freely). If `D` and `E` are derivations of rings `R` and `R′` and `f : R → R′` a ring map
with `E(f t) = f(D t)`, then `E ∘ f = f ∘ D`; so `D = (t⁻¹·Dt)·δ` for every derivation `D` of `R`, and
`δ` commutes with the maps `f` of (a). Route (complete): a derivation kills `p`-th powers and
`D(t^i) = i·t^(i−1)·Dt`, which gives uniqueness and the comparison; `π ∘ δ = 0` because the coefficient
of `t^0` in `δx` is `0·c_0`; the other clauses are those of GaussManinAndKatzPCurvature §2.5.

**(c) Frobenius.** Under (PB), `R` is free over itself along `Frob` with basis `1, t, …, t^(p−1)`; so
`Frob` is faithfully flat and `Spec(Frob)` is surjective, flat and quasi-compact. *Transfer of bases:*
in a commutative square of rings `A → B`, `A → A′`, `B → B′`, `A′ → B′` with `B` free over `A` on a
finite family `b`, the square is a pushout if and only if the images of `b` form a basis of `B′` over
`A′` (the canonical map `B ⊗_A A′ → B′` sends the basis `b ⊗ 1` to them; the direction from a pushout to
a basis is Mathlib's `IsBaseChange.basis`, applied to the base change that `Algebra.IsPushout`
asserts).

**(d) Constants.** Let `p = 0` in `R`, `D` a derivation with `D^p = D`, and `t` a unit with `Dt = t`.
Then `R` is free over the subring `ker D` with basis `1, t, …, t^(p−1)`. Route (complete): `D` is linear
over `ker D` and `X^p − X = Π_(i∈𝔽_p)(X − i)`, so `R = ⊕_i ker(D − i)`; and
`D(t^i·x) = i·t^i·x + t^i·Dx` gives `ker(D − i) = t^i·ker D`, `t` being a unit. The formal library
passes through `E = t⁻¹D`, which has `E^p = 0` by 1.1(b)(i), and an induction on the order. For a smooth
algebra, PCurvature §2.0 identifies the kernel of `d` with the Frobenius image and PCurvature §2.1 is
Cartier descent; (b), (d) and (f) are the corresponding statements for a ring with a unit `p`-basis,
which need not be of finite type over anything.

**(e) Stability.** (PB) for `t` passes to the image of `t` in:

- every localisation of `R`;
- every étale `R`-algebra;
- the top of a tower of rings over a non-empty directed set of finite stages, in which every element
  comes from a finite stage and two elements of a stage that agree at the top agree at a later stage,
  when every finite stage has (PB) for compatible elements;
- hence the strict local ring of `Spec R` at every geometric point.

Route. Localisation (complete; the case of `{t}` of clause (a) of the section *p-bases of rings* of
DerivedDeRhamCohomology Layer 0, which is cited for it): `x/m = x·m^(p−1)/m^p = Σ (c_i/m)^p·t^i`, where
`x·m^(p−1) = Σ c_i^p t^i`, and a relation `Σ (c_i/m)^p·t^i = 0` gives `n^p·Σ c_i^p·t^i = 0` for some `n`
in the multiplicative set, so `n·c_i = 0`. Étale (complete): for `f : R → S` étale the square
`(f, Frob_R, Frob_S, f)` is a pushout, the relative Frobenius of an étale morphism being an isomorphism
(SchemeAndStackFoundations §0.29, Tau Ceti `AlgebraicGeometry.Scheme.Hom.isIso_relativeFrobenius`), and
(c) transfers the basis. Tower (complete): existence and uniqueness of the expansion are checked at
finite stages. Strict local ring (the library's route): it is the top of the tower of pointed étale
neighbourhoods (Tau Ceti `TauCeti.StrictHenselization.algebra`, the colimit of pointed étale algebras,
with `TauCeti.StrictHenselization.algebraIsoColimitDiagram`).

**(f) Descent of fixed points.** Under (PB), for every scheme `X`: `X(Frob) : X(R) → X(R)` is injective,
and `x ∈ X(R)` is fixed by `δ` if and only if `x = X(Frob)(y)` for some `y ∈ X(R)`. Route. Injectivity:
`Spec(Frob)` is flat and surjective, hence an epimorphism of schemes (Mathlib
`AlgebraicGeometry.Flat.epi_of_flat_of_surjective`). "If" (complete): `edge_δ ∘ Frob = edge_0 ∘ Frob`,
as `δ(x^p) = 0`. "Only if": a flat surjective morphism of affine schemes is a regular epimorphism
(Mathlib `AlgebraicGeometry.isRegularEpi_of_flat_of_surjective_of_isAffine`), so `x` comes from the
source of `Frob` if its two pullbacks to `Spec(R ⊗_(R,Frob) R)` agree, which is tested at local rings:
it suffices that `X(f)x = X(g)x` for all ring maps `f, g` from `R` to local rings `B` with
`f ∘ Frob = g ∘ Frob`. Then `f(a)` is a unit exactly when `g(a)` is, so `f` and `g` factor through local
maps from the same localisation `R_P`, which has (PB) by (e) and in which `x` stays fixed; by 1.1(d)
every value at `x` of a function defined near `x` is killed by `δ`, so is a `p`-th power by (b), and
`f`, `g` agree on it; a point over a local ring is determined by the image of the closed point and these
values.

**Laurent examples.** For `R` perfect of characteristic `p`, (PB) holds for `T` in `R[T, T⁻¹]` and in
`R((T))`; there `δ = T·d/dT` and `(πx)_j^p = x_(pj)` on coefficients, the expansion being read off the
coefficients (`c_i` has the coefficients `(x_(pj+i))^(1/p)`). Likewise for the rings of the punctured
line and of its two ends of CrystalsAndSyntomicWindows §1.1(a), with the image of `T` as the unit: `T`
in `𝔽_p[T, T⁻¹]` and `k[T, T⁻¹]`, and `ι_v(T)` in `𝔽_p((T))` and in `ℓ` at each end `v`. On these rings
`δ` is given on coefficients, `(δx)_i = i·x_i` for Laurent polynomials and `(δx)_i = ε_v·i·x_i` for
series at the end `v` (`ε_0 = 1`, `ε_∞ = −1`): the formulas by which CrystalsAndSyntomicWindows §1.1(c)
and CrystalsAndSyntomicWindows §1.1(h) define `δ` on the lifts.

**Lifting.** Let `R` be a ring in which `p` is not a zero divisor, `r : R → k` a reduction at `p` (onto,
with kernel `pR`, AbelianDualityAndLiftingPartII §1.1(b)) and (PB) for `(k, r(t))`. For a ring `S` that
is `p`-adically complete, a reduction `S → B`, a ring map `f : R → B` and `u ∈ S` above `f(t)`, there is
exactly one ring map `g : R → S` above `f` with `g(t) = u`. The same holds for one step: a surjection
`q : B′ → S′` every element `b` of whose kernel has `b² = 0` and `pb = 0`, a ring map `f : R → S′` and
`u ∈ B′` above `f(t)`. Route (the library's): for a surjection `C → R` whose kernel is killed by
squaring and by `p`, `C` is the fibre product of `R` and `C/p` over `k`, `p` being regular on `R`;
`C/p → k` is onto and the `p`-th power of every element of its kernel is `0`, so by the `p`-basis of
`k` it has exactly one ring section with a prescribed value at `r(t)` (clause (d) of the section
*p-bases of rings* of DerivedDeRhamCohomology Layer 0, for `σ : C/p → k`, `f = id_k` and the family
`{r(t)}`): `Σ c_i^p·r(t)^i` goes to
`Σ x_i^p·u^i` for any lifts `x_i` of the `c_i`. This gives the one step by pull-back along `f`, then
`S/pⁿ` by induction and `S` in the limit; a reduction `S → B` is `S → S/p`.

**Dual numbers.** `p` divides `a + bε` in `R[ε]` if and only if it divides `a` and `b`; `R[ε]` is
`p`-adically complete if `R` is; and `r[ε] : R[ε] → k[ε]` is a reduction at `p` if `r` is. These hold
for every natural number `p`.

**Checks.**

- A nonzero perfect ring of characteristic `p` has no `t` with (PB):
  `t = (t^(1/p))^p·t^0 = 1^p·t^1` are two expansions.
- `R = 𝔽_p[T, T⁻¹]`, `t = T`: `π(Σ x_j·T^j) = Σ x_(pj)·T^j`; `πb = b` forces
  `b_j = b_(pj) = b_(p²j) = ⋯`, so `b_j = 0` for `j ≠ 0` and `b ∈ 𝔽_p`; and `𝔽_p` is the set of the
  `a⁻¹δa`, since a unit `a = c·T^n` gives `n`.
- The zero ring has (PB), and every statement about it is empty.
- (d) on `𝔽_p[T, T⁻¹]` with `D = δ`: `ker δ = 𝔽_p[T^p, T^(−p)]` and `1, T, …, T^(p−1)` is a basis over
  it. The derivation `D = 0` satisfies `D^p = D`, but no unit has `Dt = t` in a nonzero ring.
- *Lifting* needs the one-element `p`-basis: for `R = ℤ[T, T⁻¹, X]` and `k = 𝔽_p[T, T⁻¹, X]`, which
  has the two-element `p`-basis `{T, X}` and no one-element one with `t = T`, a ring map `g` with
  `g(T) = u` above `f` is not unique, since `g(X)` may be any lift of `f(X)`.

*Status.* (a)–(d) complete routes; (e) complete but for the strict local ring, which takes the
library's route; (f) complete, given the two Mathlib statements on flat surjective morphisms (in the
formal library, its two lemmas on points along faithfully flat ring maps, injectivity and descent);
the *Laurent examples*, *Lifting* and *Dual numbers* take the library's route. All proved in the formal
library, with no class argument.

*Needs:* §1.1; DerivedDeRhamCohomology §0.23; PCurvature §§2.0 and 2.1; SchemeAndStackFoundations
§0.29; DerivedDeRhamCohomology Layer 0 (its section 0.27 on p-bases of local rings and regularity over
a perfect field, and its section on p-bases of rings); GaussManinAndKatzPCurvature §2.5; Mathlib
`AlgebraicGeometry.Flat.epi_of_flat_of_surjective`,
`AlgebraicGeometry.isRegularEpi_of_flat_of_surjective_of_isAffine`, `Module.Free`, `TensorProduct`,
`Algebra.IsPushout`, `IsBaseChange.basis`; Tau Ceti `TauCeti.IsPBasis`,
`AlgebraicGeometry.Scheme.Hom.isIso_relativeFrobenius`, `TauCeti.StrictHenselization.algebra`,
`TauCeti.StrictHenselization.algebraIsoColimitDiagram`; and the sections of CrystalsAndSyntomicWindows
and AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this section.

### 1.6 Finite unit p-bases

Let `p = 0` in `R` and `t_1, …, t_r` units of `R` whose `p`-monomials `t^e = Π_j t_j^(e_j)`,
`0 ≤ e_j < p`, form a basis of `R` over itself along `Frob`: every `x` is `Σ_e c_e^p·t^e` for exactly
one family `(c_e)`, that is, `(t_1, …, t_r)` is a `p`-basis of `R` in the sense of
DerivedDeRhamCohomology §0.27, with Cartier coefficients `c_e`. This is the formal library's notion for
finite families, with the `t_j` units. Then:

- `R` is reduced (clause (a) of the section *p-bases of rings* of DerivedDeRhamCohomology Layer 0),
  `Frob` is injective, and `R` is free over itself along `Frob` on the `t^e`, so `Frob` is faithfully
  flat;
- there are unique derivations `δ_j` with `δ_j t_i = [i = j]·t_i` (clause (b) of that section); they
  commute, `δ_j^p = δ_j`, and `⋂_j ker δ_j` is the subring of `p`-th powers;
- the hypothesis passes to the images of the `t_j` in every localisation (clause (a) of that section),
  every étale algebra, the top of a tower as in 1.2(e), and the strict local rings of `Spec R`;
- for every scheme `X`, `X(Frob)` is injective and `x ∈ X(R)` is fixed by every `δ_j` if and only if it
  lies in the image of `X(Frob)`.

1.2(a)–(c), (e) and (f) are the case `r = 1`, and follow from 1.6. Route (complete): the routes of
1.2(a)–(c), (e), (f) with multi-indices; `δ_j(Σ c_e^p t^e) = Σ e_j·c_e^p t^e`, so the `δ_j` commute and
`δ_j^p = δ_j` because `e_j^p = e_j` in `𝔽_p`, and `δ_j x = 0` for all `j` exactly when `c_e = 0` for
`e ≠ 0`; in the descent route, a value killed by every `δ_j` is a `p`-th power. Instances: for every
perfect field `k`, the variables of `k[T_1^(±1), …, T_r^(±1)]` with the derivations `∂/∂T_j` satisfy the
hypotheses of Tau Ceti `TauCeti.sum_pow_mul_pMonomial_bijective` (an integrally closed domain with dual
coordinates whose images generate the fraction field over its `p`-th powers), which gives the basis.

**Checks.**

- `k[T_1^(±1), T_2^(±1)]` over a perfect `k`: `δ_j = T_j·∂/∂T_j`, and
  `ker δ_1 ∩ ker δ_2 = k[T_1^(±p), T_2^(±p)]`, the subring of `p`-th powers; `ker δ_1` alone is
  `k[T_1^(±p), T_2^(±1)]`, which is larger.
- `t_1 = T`, `t_2 = T²` in `𝔽_p[T, T⁻¹]` are not such a family: for `p > 2`,
  `T² = 1^p·t_1^2 t_2^0 = 1^p·t_1^0 t_2^1` are two expansions; for `p = 2` the exponent `2` is not
  allowed, and `T² = T^2·t_1^0 t_2^0 = 1^2·t_1^0 t_2^1` are two expansions (coefficient `T` at `(0, 0)`
  in the first, `1` at `(0, 1)` in the second).

*Status.* Complete route. The formal library defines the notion (its IsPBasis for finite families)
and proves the one-element case.

*Needs:* §§1.1 and 1.2; SchemeAndStackFoundations §0.29; DerivedDeRhamCohomology Layer 0 (its section
0.27 on p-bases of local rings and regularity over a perfect field, and its section on p-bases of
rings); Mathlib `AlgebraicGeometry.Flat.epi_of_flat_of_surjective`,
`AlgebraicGeometry.isRegularEpi_of_flat_of_surjective_of_isAffine`; Tau Ceti
`TauCeti.sum_pow_mul_pMonomial_bijective`.

### Examples

- `R = 𝔽_p[T, T⁻¹]` with `t = T`: `δ = T·d/dT`, `π(Σ x_j T^j) = Σ x_(pj) T^j`, `δ(T^p) = 0`, and
  `δ^(p−1)(1 + T) = T = (1 + T) − (π(1 + T))^p`.
- For `𝔾_m` and a derivation `D` of `R`, `dlog_D x = x⁻¹Dx`; for `𝔾_a`, `dlog_D x = Dx`.
- `R = k((T))` with `k` perfect: (PB) for `T`, and the strict local ring of `Spec 𝔽_p[T, T⁻¹]` at a
  geometric point over the generic point has (PB) for `T` by 1.2(e).

### Dependencies

1.1 needs PCurvature §§0.3 and 1.4, with Mathlib and Tau Ceti; of the family it uses the Conventions of
AbelianDualityAndLifting (commutative groups over a base and Cartesian arrows) and
AbelianDualityAndLifting §1.1 (its clause (g): tangent modules). 1.2 needs 1.1, DerivedDeRhamCohomology
§§0.23 and 0.27 (`p`-bases of fields; the `p`-basis of a ring and its Cartier coefficients, in the
section *p-bases of local rings and regularity over a perfect field* that
ResolutionInPositiveCharacteristicPartV adds at the end of Layer 0 there, for (a)), the section *p-bases
of rings* that ResolutionInPositiveCharacteristicPartII adds at the end of the same layer (reducedness,
localisation and derivations on a `p`-basis, for (a), (b) and (e); its clause (d), lifting along a
surjection whose kernel has vanishing `p`-th powers, for *Lifting*), PCurvature §§2.0 and 2.1
(comparison in (d)), SchemeAndStackFoundations §0.29 (the étale step of (e)) and
GaussManinAndKatzPCurvature §2.5 (for the first laws of (a) and (b)); of the family it uses
CrystalsAndSyntomicWindows §1.1 (its clauses (a), (c) and (h): the rings of the punctured line and of
its ends, for the *Laurent examples*) and AbelianDualityAndLiftingPartII §1.1 (its clause (b):
reductions at `p`, for *Lifting*). 1.6 needs 1.1, 1.2, SchemeAndStackFoundations §0.29,
DerivedDeRhamCohomology §0.27 and the section *p-bases of rings* of DerivedDeRhamCohomology Layer 0.

## Layer 2: Transport of logarithmic derivatives and the Cartier sequence

### 2.3 The transport of logarithmic derivatives, the restricted p-power, and integration

Throughout, `G` is a commutative group over a scheme `S`, `R` a ring with `p = 0` and `s ∈ S(R)`.

**(a) Integration after an extension.** If a derivation `D` of `R` fixes `s` and `v ∈ Tan_s G`, there
are a ring `A`, ring maps `i : R → A` and `r : A → R` with `r ∘ i = id` and `a^p = i(r a)^p` for all
`a ∈ A`, a derivation `E` of `A` with `E ∘ i = i ∘ D`, and `x ∈ G(s_A)` with `dlog_E x = v_A`. For `R`
local and `v ∈ Tan_s G` there are a local ring `A`, an injective `i : R → A`, a derivation `D` of `A`
with `D ∘ i = 0`, and `x ∈ G(s_A)` with `G(Frob)(x) = 0`, `dlog_D x = v_A` and
`dlog_(D^p) x = (v^[p])_A`, in the notation of (c). Route (the library's): let `Y` be the fibre of `G`
over `s`, `z` its zero section, and `Spec A` the preimage of `z` under the absolute Frobenius of `Y`, an
affine scheme over `R` with the retraction `r` given by `z` and with `a^p = i(r a)^p`. Its inclusion `x`
in `Y` is a point of `G` over `s_A`, and every point of `Y` over `A[ε]` that reduces to `x` factors
through `Spec A` by a ring map `A → A[ε]`, an edge by 1.1(c). So for every `w ∈ Tan_(s_A) G` there is
exactly one derivation `E` of `A` with `E ∘ i = i ∘ D` and `dlog_E x = w`; take `w = v_A`. The second
statement is the case `D = 0`, `x` lying in the kernel of Frobenius by construction; `A` is local if `R`
is, `a ∈ A` being a unit if and only if `r(a)` is (`a^p = i(r a)^p`). Its last identity,
`dlog_(D^p) x = (v^[p])_A`, is the characterisation of `v^[p]` in (c) applied to `B = A`, `F = D` and
`y = x`, so it is proved after (c); the transport (b), and with it (c), uses only the first statement.

**(b) The transport.** Let `D` fix `s`; then `D^p` fixes `s` (1.1(d)). For `v ∈ Tan_s G` there is
exactly one `Θ_D(v) ∈ Tan_s G` such that for every ring map `j : R → B`, every derivation `F` of `B`
with `F ∘ j = j ∘ D` and every `y ∈ G(s_B)`: `dlog_F y = v_B` implies `dlog_(F^p) y = Θ_D(v)_B`. The map
`Θ_D : Tan_s G → Tan_s G` is additive; it commutes with ring maps commuting with the derivations, with
homomorphisms of groups and with Cartesian arrows; `Θ_D(dlog_D x) = dlog_(D^p) x`; and for `a ∈ R`,
`Θ_(aD)(a·v) = a^p·Θ_D(v) + (aD)^(p−1)(a)·v`, in particular `Θ_(aD)(a·v) = a^p·Θ_D(v)` if `Da = 0`.
Route (the library's): with `(A, i, r, E, x)` of (a), `Θ_D(v)` is the image under `r` of `dlog_(E^p) x`.
For another `(B, F, y)`: on `A ⊗_R B` with the derivation `E ⊗ 1 + 1 ⊗ F` the point `x − y` has
logarithmic derivative `0`, so it is fixed, also by the `p`-th power of the derivation (1.1(d)), and
`B → A ⊗_R B` is split by `r ⊗ 1`, so tangent vectors over `B` inject. Uniqueness: by (a) one test
triple has a retraction. Additivity: integrate `v` by `(A, E, x)` and then the image of `v′` over a
further such extension by `y`; `x + y` integrates the sum, and the extensions are split. The scaling
formula is 1.1(b)(i) carried to a test triple.

**(c) The restricted `p`-power.** `v^[p] = Θ_0(v)`, the derivation `0` fixing every `s`. It is an
additive map `Tan_s G → Tan_s G` with `(a·v)^[p] = a^p·v^[p]`, commuting with the semilinear maps
induced by ring maps, with homomorphisms of groups and with Cartesian arrows. It is characterised by: if
`F` is a derivation of an `R`-algebra `B` that vanishes on the image of `R` and `y ∈ G(s_B)` has
`dlog_F y = v_B`, then `dlog_(F^p) y = (v^[p])_B`.

*Comparison with the `p`-map of invariant derivations* (complete route; the formal library builds no
bracket and no restricted Lie algebra). For an affine open `Spec B` of the fibre of `G` over `s`, with
inclusion `y`, and `v ∈ Tan_s G`, the *invariant derivation* `δ_v` is the derivation of `B` over `R`
with `G(edge_(δ_v))(y) = y + v_B`: this point of the fibre over `B[ε]` reduces to `y`, so factors
through the open `Spec B`, by an edge over `R` (1.1(c)). For an affine fibre `Spec B` it is
`(id ⊗ d) ∘ Δ`, with `Δ` the comultiplication and `d` the `ε`-coefficient of `v`: Tau Ceti's
`TauCeti.Bialgebra.leftInvariantDerivation`. Then `(δ_v)^p = δ_(v^[p])`, the left side being the `p`-map
of the restricted Lie algebra `Der_R(B)` (PCurvature §§0.2 and 0.3): `dlog_(δ_v) y = v_B`, so both sides
have logarithmic derivative `(v^[p])_B` at `y`, and `y`, a monomorphism into the fibre, determines a
derivation over `R` by its edge. For an affine fibre, `v^[p]` is therefore the tangent vector with
`ε`-coefficient `ε_B ∘ (δ_v)^p`, `ε_B` the counit (Tau Ceti
`TauCeti.Bialgebra.counit_leftInvariantDerivation`, `TauCeti.Bialgebra.eq_leftInvariantDerivation`,
`TauCeti.Bialgebra.iterate_leftInvariantDerivation_apply`; SGA 3, Exposé VII_A, 6.1, p. 482). The
manuscript OAI26TCD, §13.2.1, writes the restricted Lie algebra operation of a group killed by relative
Frobenius as `x ↦ C·x^[p]` in a generic basis, `x^[p]` the coordinatewise `p`-th power, citing Milne,
*Arithmetic Duality Theorems*, III, Proposition B.4 and Corollary B.5: the shape of (c) in coordinates,
in another argument; no statement of this section has a counterpart in the manuscript.

**(d) Coordinates.** Let `G` be over `Spec k` with a tangent basis on a finite set `I`
(CrystalsAndSyntomicWindows §2.3(g)), `s : k → R` and `D ∘ s = 0`. Then
`coord_s(Θ_D v) = coord_s(v^[p]) + D^(p−1)(coord_s v)`, `D^(p−1)` acting coordinatewise; hence
`coord_s(dlog_(D^p) x) = coord_s((dlog_D x)^[p]) + D^(p−1)(coord_s(dlog_D x))` for `x ∈ G(s)`. Route
(complete, given (b) and (c)): let `k_0 = s(k)`, a subring of `R` in which `p = 0` and on which `D` is
`0`, and `s_0 : k → k_0`. The basis vector `b_j` at `s` is the image of the basis vector at `s_0` along
the inclusion `k_0 → R`, which commutes with the derivations `0` and `D`; so `Θ_D(b_j)` is the image of
`Θ_0(b_j)` by (b), that is `b_j^[p]` by (c), for every `D` with `D ∘ s = 0`. (At the identity of `k` the
transport is not defined: `p` need not be `0` in `k`.) For a unit `a`, the scaling formula for
`D = a·(a⁻¹D)` gives `Θ_D(a·b_j) = a^p·b_j^[p] + D^(p−1)(a)·b_j`. In a local ring every element is a
unit or a unit plus `1`, and both sides are additive; for general `R`, equality in `Tan` is tested after
maps to local rings.

**(e) The multiplicative group.** For `𝔾_m` over `ℤ` and `s` the map `ℤ → R`, `1 + εr ↦ r` is a natural
isomorphism `Tan_s 𝔾_m ≅ R`, under which `dlog_D x = x⁻¹·Dx` and `v^[p] = v^p`. The same holds for
`𝔾_m` over any ring `k`, any `s : k → R` and any `D` with `D ∘ s = 0`, the base change of this case.
Route (complete): `edge_D(x)/x = 1 + ε·x⁻¹Dx`; for `r ∈ R` take `B = R[z, z⁻¹]`, `F = r·z·d/dz` and
`y = z` in (c): `dlog_F z = r` and `F^p z = r^p·z`, and `R → B` has a retraction.

**(f) Integration over strictly henselian rings.** Let `R` be strictly henselian with (PB) for `t`,
`G → S` smooth, `s` fixed by `δ` and `v ∈ Tan_s G` with `Θ_δ(v) = v`. Then `v = dlog_δ a` for some
`a ∈ G(s)`. Route (the library's): on an affine open `Spec A` of the fibre of `G` over `s`, smooth over
`R` and containing the origin of the closed fibre, there are, as in (a), a point `x` and exactly one
derivation `E` above `δ` with `dlog_E x = v_A`. Then `dlog_(E^p) x = Θ_δ(v)_A = v_A` and `E^p` lies
above `δ^p = δ`, so `E^p = E`. As `E t = t`, 1.2(d) makes `A` free over `ker E` on the `t^i`, so
`A = R ⊗ ker E` over the ring `R^p` of `p`-th powers, and `ker E` is smooth over `R^p`, smoothness
descending along the faithfully flat `R^p → R` (Mathlib
`Algebra.Smooth.of_smooth_tensorProduct_of_faithfullyFlat`). `R^p ≅ R` is strictly henselian and
`ker E` has a point over its residue field, so there is a retraction `ker E → R^p` (Tau Ceti
`TauCeti.HenselianLocalRing.comp_surjective_of_smooth`: over a henselian local ring, every algebra map
from a smooth algebra to the residue field lifts); it extends to `r : A → R` with `δ ∘ r = r ∘ E`, and
`a = G(r)(x)`.

**Checks.**

- `G = 𝔾_a` over `𝔽_p`: `dlog_D x = Dx`, `Θ_D(v) = D^(p−1)v` (if `Fy = v_B` then
  `F^p y = F^(p−1)(v_B)`), `v^[p] = 0`, and (d) is an identity.
- `G = 𝔾_m`: `v^[p] = v^p`, so `v^[p] = 1` at `v = 1`; the plausible model `v^[p] = 0` of `𝔾_a` is wrong
  for `𝔾_m`, and the model `v^[p] = v` is excluded by `(a·v)^[p] = a^p·v^[p]`. (d) reads
  `Θ_D(v) = v^p + D^(p−1)(v)`, and with `v = x⁻¹Dx` it is 1.1(b)(ii).
- `D = 0`: `Θ_0` is `v ↦ v^[p]` by definition.
- The correction term of the scaling formula: for `𝔾_a` over `𝔽_p[T]`, `D = d/dT`, `a = T`, `v = 1`,
  `Θ_(TD)(T) = (TD)^(p−1)(T) = T`, and the right side is `T^p·D^(p−1)(1) + (TD)^(p−1)(T)·1 = 0 + T`;
  without the correction term it would be `0`.

*Status.* (a), (b), (f) the library's route; (c), (d), (e) complete, given (b); the comparison in (c)
complete. All proved in the formal library, with no class argument, except the comparison, which the
library does not state.

*Needs:* §§1.1 and 1.2; PCurvature §§0.2 and 0.3; Mathlib
`Algebra.Smooth.of_smooth_tensorProduct_of_faithfullyFlat`; Tau Ceti
`TauCeti.Bialgebra.leftInvariantDerivation`, `TauCeti.Bialgebra.counit_leftInvariantDerivation`,
`TauCeti.Bialgebra.eq_leftInvariantDerivation`, `TauCeti.Bialgebra.iterate_leftInvariantDerivation_apply`,
`TauCeti.IsStrictlyHenselianLocalRing`, `TauCeti.HenselianLocalRing.comp_surjective_of_smooth`;
AbelianDualityAndLifting §1.1; and the sections of CrystalsAndSyntomicWindows that the Dependencies of
this layer list for this section.

### 2.4 The Cartier sequence

**Data.** (PB) for `(R, t)`, with `δ` and `π` of 1.2; a ring `k`; a commutative group `A` over `Spec k`;
`s, s′ : k → R`. If `Frob ∘ s = s′`, then `A(Frob)` maps `A(s)` to `A(s′)` and `δ` fixes `s′`, so
`dlog_δ : A(s′) → Tan_(s′) A` is defined. For a tangent basis of `A` on a finite `I` put
`dlog = coord_(s′) ∘ dlog_δ : A(s′) → R^I`, and for an `R`-linear `J : Tan_(s′) A → Tan_s A` put
`C(y) = π(y) − coord_s(J(coord_(s′)⁻¹ y))` on `R^I`, `π` acting coordinatewise. *(Cross) for
`(s, s′, J)`*, when `Frob ∘ s = s′`: `v^[p] = Frob_*(J v)` for every `v ∈ Tan_(s′) A`.

**Statement, the class (Cart).** For all such data:

- (1) if `Frob ∘ s = s′`, `A(Frob) : A(s) → A(s′)` is injective (no tangent basis is asked);
- (2) if `Frob ∘ s = s′` and `A` has a tangent basis on a finite `I`, the image of `A(Frob)` is the
  kernel of `dlog`;
- (3) if moreover (Cross) holds for `J`, `C(dlog a) = 0` for every `a ∈ A(s′)`;
- (4) if moreover `R` is strictly henselian and `A` is smooth over `Spec k`, the kernel of `C` is the
  image of `dlog`;
- (5) for a tangent basis on a finite `I`, `R` strictly henselian, any `s, s′` and any `J`, `C` is onto
  (no relation between `s` and `s′`, no (Cross) and no smoothness is asked);
- (6) `a ↦ a^p` is injective on `R^×`; (7) its image is the kernel of `dlog_1 : R^× → R`, `a ↦ a⁻¹·δa`;
  (8) `C_1 ∘ dlog_1 = 0`, where `C_1 = π − 1`; (9) if `R` is strictly henselian, the kernel of `C_1` is
  the image of `dlog_1`; (10) if `R` is strictly henselian, `C_1` is onto.

So under the hypotheses of (4) the sequence `0 → A(s) → A(s′) → R^I → R^I → 0` is exact, and for `R`
strictly henselian so is `1 → R^× → R^× → R → R → 0`.

Clause (1) is `cartier_frob_injective`, stated for every commutative group object `A` of the schemes
over `Spec k`, separated and of finite type or not (its route, 1.2(f), holds for every scheme), with
`p` the characteristic of `R`, which leaves out the zero ring, over which `A(s)` has one element.
Clauses (5)–(10) are statements about the ring `R` alone. As `J` ranges over the `R`-linear maps,
`coord_s ∘ J ∘ coord_(s′)⁻¹` ranges over all `R`-linear `L : R^I → R^I`, so (5) says: for `R` strictly
henselian with (PB), every finite `I` and every `R`-linear `L : R^I → R^I`, the map
`y ↦ π(y) − L(y)` is onto `R^I` (`cartier_surjective`). Clauses (6)–(8) are `cartier_units_complex`,
for every `R` with (PB), and (9), (10) are `cartier_units_exact`, for `R` strictly henselian with (PB),
with `π = HasUnitPBasis.pi` and `δ = HasUnitPBasis.euler` (1.2).

**Theorem.** (Cart) holds. It is proved in the formal library, with no class argument.

Route. (1) 1.2(f). (2) `dlog a = 0` if and only if `δ` fixes `a` (1.1(e)), if and only if
`a = A(Frob)(y)` for an `R`-point `y` of `A` (1.2(f)); `y` lies over `s` by (1) for the scheme `Spec k`.
(3) For `v ∈ Tan_(s′) A`, 2.3(d) with `D = δ`, 1.2(b) and (Cross) give
`coord(Θ_δ v) = (coord_s(J v))^(p) + coord(v) − (π coord v)^(p)`; `Frob` being injective,
`Θ_δ(v) = v` if and only if `C(coord v) = 0`. For `v = dlog_δ a`, `Θ_δ(v) = dlog_(δ^p) a = v` by 2.3(b).
(4) If `C(coord v) = 0` then `Θ_δ(v) = v`, and 2.3(f) integrates `v`. (5) Put
`L = coord_s ∘ J ∘ coord_(s′)⁻¹`. For `y ∈ R^I`, ReductiveGroupsPartII §RG2.3.11 (its case `𝔾_aⁿ`)
gives `x` with `x − L(x^(p)) = y`, and `C(x^(p)) = π(x^(p)) − L(x^(p)) = y`. (6)–(10) are (1)–(5) for
`𝔾_m` over `ℤ`, with `s = s′` the map `ℤ → R`, the basis of 2.3(e) and `J = id`, for which (Cross)
reads `v^p = v^p`; they also follow from GaussManinAndKatzPCurvature §2.5, whose clause (4) gives (9)
for every local `R` (there by PCurvature §2.3). Recorded, the library's route for the case of
ReductiveGroupsPartII §RG2.3.11 it uses: `v ↦ v − L(v^(p))` is an endomorphism of the vector group over
`R`, smooth because its differential is the identity at every field point, and surjective; a smooth
surjective morphism is onto on the points of a strictly henselian ring.

**Nearest text.** Milne, *Arithmetic Duality Theorems*, III, Theorem 5.6 (p. 268): for `X` smooth over a
perfect scheme of characteristic `p` and a finite flat group scheme `N` of height one on `X` with Lie
algebra `𝔫`, the direct images of `N` from the flat to the étale site of `X` vanish outside degree `1`,
and there is an exact sequence `0 → R¹f_*N → 𝔫 ⊗_(O_X) Ω¹_(X′/S),closed → 𝔫 ⊗_(O_X) Ω¹_(X/S) → 0` whose
last map is `n ⊗ ω ↦ n ⊗ Cω − n^(p) ⊗ ω`, with `C` the Cartier operator of Lemma 5.8 there (pp. 269–270)
and `n ↦ n^(p)` the `p`-power of the Lie algebra. Here `X′` is `X` viewed over `S` through the Frobenius
of `S`: its closed forms are those of `X`, with `f ∈ O_X` acting on them as multiplication by `f^p` (p.
270), for which both terms of the map are balanced; with the plain action of `O_X` on closed forms the
formula is not defined on the tensor product (Checks below). Example 5.9 there (p. 270) is, for
`N = μ_p`, the sequence `0 → O^×/O^×p → Ω¹_closed → Ω¹ → 0` of sheaves of abelian groups by `dlog` and
`C − 1`. This is the shape of (2)–(5) and (7)–(10) for another object: sheaves on a smooth scheme over a
perfect base and a group of height one, where this section takes the points of a commutative group with
a tangent basis over a ring with a unit `p`-basis. Neither statement is derived from the other here.

**Checks.**

- `A = 0`: every term is `0`.
- `A = 𝔾_a` over `𝔽_p` with `J = 0` ((Cross) holds, `v^[p] = 0`): the sequence is
  `0 → R → R → R → R → 0` with `x ↦ x^p`, `δ`, `π`, exact for every `(R, t)` with (PB) by 1.2(b): an `x`
  with `πx = 0` is `δ` of `Σ_(i≠0) i⁻¹·c_i^p·t^i`.
- (Cross) is needed in (3): for `𝔾_m` with `J = 0`, (Cross) would say `v^p = 0`, and indeed
  `C(dlog_1 T) = π(1) = 1 ≠ 0` on `R = 𝔽_p[T, T⁻¹]`.
- The twisted action in the Nearest text: for `X = Spec 𝔽_p[T, T⁻¹]`, `N = μ_p` with Lie generator `e`,
  `e^(p) = e`, and `ω = dT/T`, `Cω = ω`. With `f·ω = f^p ω` on closed forms, `(T e) ⊗ ω = e ⊗ T^p ω`,
  and both go to `(T − T^p) e ⊗ ω`. With the plain action, `(T^p e) ⊗ ω = e ⊗ T^p ω` would have to hold,
  but the formula sends the two sides to `(T^p − T^(p²)) e ⊗ ω` and `(T − T^p) e ⊗ ω`, which differ
  (also at `p = 2`).
- Smoothness is needed in (4): `A = μ_p` over `𝔽_p` has the tangent basis `1 + bε ↦ b`, and with
  `J = id` (Cross) holds, `v^[p] = v^p` as for `𝔾_m` (2.3(c), (e), through the inclusion
  `μ_p → 𝔾_m`, which is the identity on tangent modules). `R` is reduced, so `μ_p(R) = 1` and
  `dlog = 0`, while `C = π − 1` kills `1`: for every nonzero strictly henselian `R` with (PB) the
  kernel of `C` is not the image of `dlog`, whereas (1)–(3) and (5) hold.
- Strict henselianity is needed in (10): on `R = 𝔽_p[T, T⁻¹]`, `π − 1` misses `1`, since
  `(πb − b)_0 = b_0 − b_0 = 0`; a solution would need a root of `x^p − x = −1`.

*Status.* (1), (2) as 1.2(f); (3) complete, given 2.3(b), (d); (4) the library's route; (5) complete
with ReductiveGroupsPartII §RG2.3.11; (6)–(10) complete with GaussManinAndKatzPCurvature §2.5. Proved in
the formal library, with no class argument.

*Needs:* §§1.1, 1.2 and 2.3; PCurvature §2.3; GaussManinAndKatzPCurvature §2.5; ReductiveGroupsPartII
§RG2.3.11; Tau Ceti
`TauCeti.IsStrictlyHenselianLocalRing`, `Derivation.exists_unit_horizontal_iff`; and the sections of
CrystalsAndSyntomicWindows that the Dependencies of this layer list for this section.

### 2.7 The Cartier sequence as a sequence of étale sheaves

Let `R` have (PB) for `t`, `A` a commutative group over `Spec k`, smooth, with a tangent basis on a
finite `I`, `s : k → R`, `s′ = Frob ∘ s`, and `J` a family of `R′`-linear maps
`J_(R′) : Tan_(s′_(R′)) A → Tan_(s_(R′)) A` for the étale `R`-algebras `R′`, natural in `R′`, such that
(Cross) holds for `(s_(R′), s′_(R′), J_(R′))` for every étale `R′`. Then on the small étale site of
`Spec R` the sequence of sheaves of abelian groups

    0 → A(s_–) → A(s′_–) → 𝔾_a^I → 𝔾_a^I → 0,

with the maps `A(Frob)`, `dlog` and `C` of 2.4 formed over each étale `R′`, is exact. For `𝔾_m` it is
`1 → 𝔾_m → 𝔾_m → 𝔾_a → 𝔾_a → 0` with `a ↦ a^p`, `a ↦ a⁻¹δa` and `π − 1`. The clauses (4), (5), (9), (10)
of 2.4 are its exactness on the stalks at geometric points, which are strictly henselian rings with
(PB).

Route (complete). (PB) passes to every étale `R′` and to the strict local rings (1.2(e)), and `δ`, `π`
and `coeff` commute with the maps between them (1.2(a), (b)); so `A(Frob)`, `dlog` and `C` are morphisms
of presheaves, and the presheaves of points of `A` are sheaves. Exactness at the first two places holds
already on sections by 2.4(1), (2), and the composite of `dlog` and `C` is `0` by 2.4(3). Exactness at
the third place and surjectivity are tested at the points `Spec Ω → Spec R`, `Ω` separably closed, which
form a conservative family (Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`); the
fibre at such a point is the colimit over pointed étale neighbourhoods, whose colimit ring is the strict
local ring `R^sh` (Tau Ceti `TauCeti.StrictHenselization.algebra`), strictly henselian (Tau Ceti
`TauCeti.StrictHenselization.isStrictlyHenselianLocalRing_algebra_of_residueField`) and with (PB) by
1.2(e). (Cross) holds at `R^sh`, each tangent vector there coming from some étale `R′` through the
tangent basis. Given `y` over some `R′` with `C(y) = 0`, 2.4(4) at `R^sh` gives `a ∈ A(s′_(R^sh))` with
`dlog a = y`; the image of the closed point of `Spec R^sh` lies in an affine open `Spec B` of `A` with
`B` of finite presentation over `k` (`A` is smooth), so the whole point lies in it and factors through
some étale neighbourhood (Mathlib `CommRingCat.preservesFilteredColimits_coyoneda`), where `dlog a = y`
after a further refinement. Surjectivity of `C` is 2.4(5) at `R^sh` in the same way.

**Checks.**

- `𝔾_m` over `R = 𝔽_p[T, T⁻¹]`: on global sections `π − 1` misses `1` (2.4, Checks), but `1` is in the
  image after the étale extension `R′ = R[x]/(x^p − x + 1)`, where `b = x^p` has
  `πb − b = x − x^p = 1`: exact as sheaves, not on sections.
- `A = 𝔾_a` over `𝔽_p`, `J = 0`: the sequence is `0 → 𝔾_a → 𝔾_a → 𝔾_a → 𝔾_a → 0` with `x ↦ x^p`, `δ`,
  `π`, exact already on sections.

*Status.* Complete route, from 2.4.

*Needs:* §§1.2 and 2.4; Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`,
`AlgebraicGeometry.Scheme.pointSmallEtale`, `CommRingCat.preservesFilteredColimits_coyoneda`; Tau Ceti
`TauCeti.StrictHenselization.algebra`,
`TauCeti.StrictHenselization.isStrictlyHenselianLocalRing_algebra_of_residueField`.

### 2.8 The restricted p-power and the differential of Verschiebung

Let `S` be a scheme with `p = 0` in `Γ(S, O_S)`, `Y` a commutative group over `S` that is smooth over
`S`, `s ∈ S(R)`, `t = Frob ∘ s`, and `V` the Verschiebung of `Y` (AbelianDualityAndLifting §3.5(a)),
read on points as the homomorphism of fibres `V : (Y, t) → (Y, s)` of CrystalsAndSyntomicWindows
§2.3(b), with tangent map `dV : Tan_t Y → Tan_s Y` (CrystalsAndSyntomicWindows §2.3(a)); both are
taken for the base change `Y_R` of `Y` along `s`, a smooth commutative group over `Spec R`, with
`k = R`, the points of `Y` over `s` and over `t` being those of `Y_R` over `id_R` and over
`Frob : R → R`. Then for every `v ∈ Tan_t Y`,

    v^[p] = Frob_*(dV v),

and also `w^[p] = dV(Frob_* w)` for every `w ∈ Tan_s Y`. Hence (Cross) of 2.4 holds for every smooth
commutative `A` over `Spec k`, every `s` and `s′ = Frob ∘ s`, and `J = dV`: apply the identity to
`A ⊗ k/p` over `Spec k/p`, through which every `s` factors since `p = 0` in `R`; the points, tangent
modules and restricted `p`-powers of `A` over `s` are those of `A ⊗ k/p` over the induced map (2.3(c),
for the Cartesian arrow `A ⊗ k/p → A`), and `V` is that of `A ⊗ k/p`. So 2.4(3), (4) and 2.7 apply
with `J = dV`; and (RV) of 3.5(e) follows, for every ring `R` with `p = 0` and with no class argument.

Route (complete).

- *The first form from the second.* `V` is natural for the ring map `Frob : R → R`, which carries points
  over `t` to points over `Frob ∘ t` and points over `s` to points over `t`; on tangent modules this is
  `dV′ ∘ Frob_* = Frob_* ∘ dV`, with `dV′ : Tan_(Frob∘t) Y → Tan_t Y`. So the first form at `s` follows
  from the second at `t`.
- *Verschiebung as a scheme map.* `V` is the Verschiebung of ShimuraCompactifications §6.18 for the
  scheme `Y`, both being the unique homomorphism with `V ∘ F = [p]` (AbelianDualityAndLifting §3.5(a);
  ShimuraCompactifications §6.18). By §6.18 the kernel `K = ker F` of the relative Frobenius is finite
  locally free over `S`, `V` is natural in the group, and on affine groups `V` is the map of
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1.
- *Reduction to the Frobenius kernel.* A point of `Y` over `s` followed by `R → R[ε]` that reduces to
  `0` lies in `K`, because `Frob` on `R[ε]` factors through `ε ↦ 0`; so `Tan_s K = Tan_s Y`, and
  likewise at `t`. By the naturality of `V` for `K → Y`, of `dV` (CrystalsAndSyntomicWindows §2.3(a))
  and of `v^[p]` (2.3(c)), it suffices to prove the second form for `K`, a finite locally free
  commutative group over `S`; over the affine `Spec R`, `K_s = Spec H` with `H` a finite projective
  commutative Hopf algebra over `R`.
- *The computation.* By FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1, the ring map of `V` is
  `H → (H^(⊗p))^(S_p) → (H^(⊗p))^(S_p)/im(N) ≅ H ⊗_(R,Frob) R`: the iterated comultiplication `Δ^p`, the
  projection modulo the image of the symmetrisation `N`, and the inverse of `λ(h ⊗ c) = c·h^(⊗p)`,
  bijective for flat `H` (SGA 3, Exposé VII_A, 4.2.1 and 4.3.3). Let `w ∈ Tan_s K` have `ε`-coefficient
  `d : H → R`, a derivation at the counit. `Frob_* w` is the tangent vector of `K^(p)` with coefficient
  `h ⊗ c ↦ c·d(h)^p`, so `dV(Frob_* w)` has coefficient `h ↦ Σ c_i·d(h_i)^p` for
  `Δ^p(h) ≡ Σ c_i·h_i^(⊗p)` modulo `im(N)`. The map `d^(⊗p)` vanishes on `im(N)`, since
  `d^(⊗p) ∘ N = p!·d^(⊗p) = 0`, and sends `c·h^(⊗p)` to `c·d(h)^p`; so the coefficient of `dV(Frob_* w)`
  is `d^(⊗p) ∘ Δ^p`, the `p`-th convolution power of `d`. On the other hand
  `d^(⊗p) ∘ Δ^p = ε_H ∘ (δ_w)^p` for the invariant derivation `δ_w = (id ⊗ d) ∘ Δ` (induction on the
  exponent, from coassociativity and the counit law; SGA 3, Exposé VII_A, 6.1, and 6.2, pp. 483–484,
  where the `p`-th power of a derivation at the origin is the coefficient of `d_1⋯d_p` in the product of
  the `p` points over the `p`-fold product of the dual numbers), which is the coefficient
  of `w^[p]` by the comparison of 2.3(c).

**Checks.**

- `𝔾_m`: `V = id` (ShimuraCompactifications §6.18), and `v^[p] = v^p = Frob_*(v)` (2.3(e)).
- `𝔾_a`: `V = 0` and `v^[p] = 0` (2.3, Checks).
- An elliptic curve `E` over `𝔽_p`: `V^*` is nonzero on `ω` for `E` ordinary and zero for `E`
  supersingular (ShimuraCompactifications §6.18, Checks), so over a field `R` the `p`-power of a nonzero
  tangent vector is nonzero exactly when `E` is ordinary.
- The Frobenius twist is needed: for `𝔾_m` over `𝔽_p[T]` and `v = T`, `v^[p] = T^p = Frob_*(dV v)`,
  while `dV(v) = T`; the untwisted identity `v^[p] = dV(v)` is false, and is not even semilinear in the
  same way.

*Status.* Complete route. The formal library proves the case of 3.5(e) only, given four named classes.

*Needs:* §§2.3 and 2.4; ShimuraCompactifications §6.18; FiniteFlatGroupsAndIntegralPadicHodgeTheory
§R07.1.1; Tau Ceti `TauCeti.Bialgebra.leftInvariantDerivation`,
`TauCeti.Bialgebra.iterate_leftInvariantDerivation_apply`; AbelianDualityAndLifting §3.5; and the
sections of CrystalsAndSyntomicWindows that the Dependencies of this layer list for this section.

### Examples

- For `𝔾_m` over a strictly henselian `R` with (PB), the sequence `1 → R^× → R^× → R → R → 0` of 2.4
  says that every `b` with `πb = b` is a logarithmic derivative `a⁻¹δa`, and every `c ∈ R` is `πb − b`.
- For an elliptic curve `E` over `𝔽_p` and `R` with (PB), (Cross) holds for `J = dV` by 2.8,
  and 2.4 gives the exactness of `0 → E(s) → E(s′) → R → R → 0` for `R` strictly henselian.

### Dependencies

2.3 needs 1.1, 1.2 and PCurvature §§0.2 and 0.3 (the comparison in (c)); of the family it uses
CrystalsAndSyntomicWindows §2.3 (its clause (g): tangent bases) and AbelianDualityAndLifting §1.1 (its
clause (g): tangent modules). 2.4 needs 1.1, 1.2, 2.3, PCurvature §2.3, GaussManinAndKatzPCurvature
§2.5 (for (6)–(10)) and ReductiveGroupsPartII §RG2.3.11 (for (5)); of the family it uses
CrystalsAndSyntomicWindows §2.3 (its clause (g): tangent bases). 2.7 needs 1.2 and 2.4. 2.8 needs 2.3,
2.4 (the class (Cross), in its consequences), ShimuraCompactifications §6.18 and
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1; of the family it uses AbelianDualityAndLifting
§3.5 (its clause (a): Verschiebung) and CrystalsAndSyntomicWindows §2.3 (its clauses (a) and (b):
tangent maps, Frobenius and Verschiebung on fibres).

## Layer 3: The pulse of a biextension and the differential of Verschiebung

### 3.5 Notes, pulses and the restricted p-power of a dual pair

**Data.** `X`, `Y` are commutative groups over `Spec k`, `B = (L, l, r)` a biextension of `(X, Y)` by
`𝔾_m` in frame coordinates (AbelianDualityAndLifting §3.6(a)), and `U = (E, q, i)` a universal vector
extension of `X` of rank `n` in cocycle form (AbelianDualityAndLiftingPartII §1.2(b), (c)), compared
with `E(A)` of AbelianSchemesAndArithmeticModuli §A4.2 by the Comparison of
AbelianDualityAndLiftingPartII §1.2. Points over `R` are read over `R[ε]` by the inclusion; a tangent
vector `v ∈ Tan_s Y` is a point of `Y` over `R[ε]`; `tick` is that of the Conventions.

**(a) Notes.** An *ink note* of `(B, U)` assigns to every local ring `R`, `s : k → R` and `e ∈ E(s)` an
`R`-linear form `N(e)` on `Tan_s Y`, such that

- `N(E(φ)e)(φ_*v) = tick(gap(L, φ[ε], q e, v)) + φ(N(e)(v))` for ring maps `φ` of local rings, and
- `N(e + e′)(v) = tick(l(q e, q e′, v)) + N(e)(v) + N(e′)(v)`.

In the terms of AbelianSchemesAndArithmeticModuli §A4.15, `e ↦ (q e, N(e))` is a homomorphism over `X`
from `E` to the extension `G_B`, read in frames. A *Lie note* is an ink note with a tangent basis of `Y`
on `{1, …, n}` such that `N(i(w))(v) = w·coord_s(v)` for `w ∈ Rⁿ`. Statements, for `Spec k` locally
Noetherian:

- (i) if `Y` has a tangent basis on a finite set `I`, there are an ink note `N` and an `n × I` matrix
  `Q` over `k` with `N(i(w))(v) = w·(s(Q)·coord_s v)`;
- (ii) given (Dual), if `(X, Y, [B])` is a dual pair (AbelianDualityAndLifting §1.1(b)) and `Y` has a
  tangent basis on `{1, …, n}`, a Lie note exists.

Route (the library's). (i) In the frames of AbelianDualityAndLifting §3.6(a), with the vectors `v_j` of
the tangent basis of `Y`: a point of `G_B` (AbelianSchemesAndArithmeticModuli §A4.15(d), whose
hypothesis the tangent basis gives, `Lie(Y_T) ≅ O_T^I` naturally in `T` over `Spec k`; `Y` need not be
smooth) over a local ring `R` is `(x, c)` with `c ∈ R^I` read in a frame; moving along `φ : R → R′` adds
to `φ(c)` the values `tick(gap(L, φ[ε], x, v_j))`, and the sum of `(x, c)` and `(x′, c′)` adds to
`c + c′` the values `tick(l(x, x′, v_j))`, a symmetric 2-cocycle on `X` with values in `ω_Y`. This
description is realised by a commutative group over `Spec k` (AbelianSchemesAndArithmeticModuli
§A4.15(c)), smooth if `X` is (the formal library has only this model on local-ring points; that its
points are the tangent splittings of AbelianSchemesAndArithmeticModuli §A4.15(a), (d) is the dictionary
of AbelianDualityAndLifting §3.6, not a statement of the library), and the universality of `U`
(CrystalsAndSyntomicWindows §2.3(d)) gives `E → G_B` over `X`, linear on vectors with matrix `Q`. (ii)
Let `K` be a field over `k` and `v` a tangent vector of `Y` over `K` with `N(i(w))(v) = 0` for all `w`
over all local `K`-algebras. The note then gives frames trivialising the row of the point `v` of `Y`
over `K[ε]`, so `v = 0`: a point of `Y` over `K[ε]` whose row is trivialised by frames is `0` (the
library's lemma, which takes (Dual): faithfulness of the pair over `K`, AbelianDualityAndLifting
§1.1(f), carried to `K[ε]`). So `Q` is injective at every field point, hence invertible, and the basis
is changed by `Q`.

**(b) The pulse of a note.** For an ink note `N` (the formal library defines it for Lie notes and uses
only their ink part), `R` local, `D` a derivation of `R` fixing `s`, `e ∈ E(s)`, `y ∈ Y(s)` and a frame
value `a`, put

    τ_D(e, y, a) = dlog_D a − tick(r(q e, y, dlog_D y)) − N(e)(dlog_D y),

where `dlog_D y ∈ Tan_s Y` (1.1(e)). For `q e` fixed by `D` and `a` a frame of `B` at `(q e, y)` it is
the logarithmic derivative of `a` along `D`, measured against the tangent splitting `N(e)`. For `R`
local with `p = 0`, `t = Frob ∘ s`, any derivation `D` of `R` (it fixes `t`), `e ∈ E(s)`, `y ∈ Y(t)`:
`pulse_D(e, y, a) = τ_D(E(Frob)e, y, a)`, taken at `t`.

**(c) The structure.** A *pulse of `(B, U)` for `p`* consists of a tangent basis of `Y` on
`{1, …, n}` and, for every local ring `R` with `p = 0`, `s : k → R`, `t = Frob ∘ s`, derivation `D` of
`R`, `e ∈ E(s)`, `y ∈ Y(t)` and frame value `a`, an element `P_D(e, y, a)` of `R` such that, with
`ē = X(Frob)(q e) ∈ X(t)`:

- (move) for `φ : R → R′` between such rings and `D′ ∘ φ = φ ∘ D`:
  `P_(D′)(E(φ)e, Y(φ)y, gap(L, φ, ē, y) + φ(a)) = φ(P_D(e, y, a))`;
- (left) `P_D(e + e′, y, l(ē, ē′, y) + a + a′) = P_D(e, y, a) + P_D(e′, y, a′)`;
- (right) `P_D(e, y + y′, r(ē, y, y′) + a + a′) = P_D(e, y, a) + P_D(e, y′, a′)`;
- (ink) `P_D(e, y, a + b) = P_D(e, y, a) + dlog_D b`;
- (Frobenius) `P_D(e, Y(Frob)(y_0), Frob(a)) = 0` for `y_0 ∈ Y(s)`;
- (vectors) `P_D(i(w), y, a) = dlog_D a − w^(p)·coord_t(dlog_D y)` for `w ∈ Rⁿ`;
- (Verschiebung) if `p = 0` in `k`: for Cartesian arrows `c : X′ → X` and `d : Y′ → Y` along the
  absolute Frobenius of `Spec k`, `B′` the base change of `B` to `(X′, Y′)`, every bend `σ` from `B′` to
  `B` over `(V_c, F_d)` (`V_c : X′ → X` the Verschiebung, `F_d : Y → Y′` the relative Frobenius),
  `x ∈ X′(s)`, so that `c x ∈ X(t)`, and `y ∈ Y(t)`: `P_D(ṽ(c x), y, σ(X′(Frob)x, y) + Frob(a)) = 0`,
  with `ṽ` of CrystalsAndSyntomicWindows §2.3(i);
- (Cartier) if `D^p = D`: `P − D^(p−1)P − P^p = (pc(e)·coord_t(dlog_D y))^p` for `P = P_D(e, y, a)`,
  with `pc` of CrystalsAndSyntomicWindows §2.3(h);

and, for every ring `R` with `p = 0`, local or not, `s : k → R` and `t = Frob ∘ s`:

- (pc on vectors) `pc(i(w))·coord_t(v) = w^(p)·coord_t(v) − w·coord_s(dV v)` for `w ∈ Rⁿ` and
  `v ∈ Tan_t Y`;
- (restricted power) `v^[p] = dV(Frob_* v)` for `v ∈ Tan_s Y`;

where `dV : Tan_t Y → Tan_s Y` is the tangent map (CrystalsAndSyntomicWindows §2.3(a)) of
`V : (Y, t) → (Y, s)` (CrystalsAndSyntomicWindows §2.3(b)). As `pc(i(w)) = w^(p) − M w`
(CrystalsAndSyntomicWindows §2.3(h)), (pc on vectors) says `(M w)·coord_t(v) = w·coord_s(dV v)`: the
matrix of the lifted Frobenius on the vector part of `U` is the transpose of that of `dV`.

**(d) Statement, the class (Pulse).** For every principal ideal domain `k`, commutative groups `X`, `Y`
over `Spec k`, biextension `B` of `(X, Y)`, universal vector extension `U` of `X`, with `(X, Y, [B])` a
dual pair (AbelianDualityAndLifting §1.1(b); so `X` and `Y` are abelian schemes, for which `V`, `ṽ` and
`pc` are those of CrystalsAndSyntomicWindows §2.3(b), (h), (i)), and every prime `p` with `p = 0` in
`k`, a pulse of `(B, U)` for `p` exists.

**Theorem.** (Pulse) holds given (Dual), (Rig), (FV) and (AS); it is proved in the formal library. The
closed terms of (Dual) and (AS) there pass through the resolution statement (R₀) of
DivisorClassesOnSurfacesOverFiniteFields §10.6, as AbelianDualityAndLifting records; that of (FV) takes
only that of (Rig).

Route (the library's).

1. *Basis.* `Y` is an abelian scheme, so its tangent module at the identity of `k` is finitely generated
   projective, hence free over `k`; its rank is the dimension of the generic fibre of `Y`, that of `X`
   by (Dual), which is `n` (CrystalsAndSyntomicWindows §2.3(f)); CrystalsAndSyntomicWindows §2.3(g)
   extends a basis to a tangent basis.
2. A Lie note `N` by (a).
3. *Bends.* (FV) gives the two identities of classes for `(F, V)` and `(V, F)`, and
   AbelianDualityAndLifting §3.6(c), given (Rig), gives bends `σ : B → B′` over `(F_c, V_d)` and
   `σ′ : B′ → B` over `(V_c, F_d)`.
4. `P` is the pulse of `N`. (move), (left), (right), (ink) and (vectors) follow from the laws of `N` and
   `B`: `tick` is linear in `v` on `l` and `gap` and vanishes on `r` at two tangent vectors.
   (Frobenius): `Y(Frob)(y_0)` is fixed by `D` and `D(u^p) = 0`.
5. (Verschiebung): `N(ṽ(c x))` is the derivative of `σ′` at `x`, their difference being a natural scalar
   function on the abelian scheme `X′` vanishing at `0`, which is `0` given (Rig); so
   `τ_D(ṽ(c x), y, a) = dlog_D(a − σ′(x, y))` for `x` fixed by `D`.
6. (pc on vectors): `e ↦ N(F̃r e) − N(e) ∘ dV − (the derivative of σ at q e)`, `F̃r` the lift of `Fr`
   (CrystalsAndSyntomicWindows §2.3(e)), is a natural scalar function on `E`, zero at `0` and affine
   along vectors, so `0` (CrystalsAndSyntomicWindows §2.3(d)); evaluate at `i(w)`. In the terms of
   AbelianSchemesAndArithmeticModuli §A4.15: the homomorphism `G_B → G_(B′)` over `F_c` that `σ` induces
   has vector part the transpose of `dV` (its (b)), and the identity says that `F̃r` has the same vector
   part.
7. (restricted power), with (AS): by 2.3(a), after an injective local extension, `v = dlog_D y` with
   `Y(Frob)(y) = 0` and `dlog_(D^p) y = v^[p]`; test against the `w` with `pc(i(w)) = 0`, for which
   `i(w)` is `ṽ` of a point by (AS); steps 5, 6 and 1.1(b)(ii) for the frame give
   `w·coord(v^[p] − dV(Frob_* v)) = 0`, and the totality clause of (AS) concludes.
8. (Cartier): for `e` fixed by `D`, `τ_(D^p) − D^(p−1)τ_D − τ_D^p = pc(e)·coord(Frob_* dlog_D y)`. After
   an injective local extension of differential rings, `e = ṽ(c x) + i(w)` with `x` fixed: `p = V ∘ F`
   on `X` is an isogeny ((Dual)), so flat and surjective, and fixed points lift (below). On `ṽ(c x)` use
   step 5, for `D` and for `D^p`, 1.1(b)(ii) and that `pc` vanishes on the image of the lift of
   Verschiebung (CrystalsAndSyntomicWindows §2.3(i)); on `i(w)` use (vectors), 2.3(d), step 7 and (pc on
   vectors), `D^(p−1)` passing through the dot product with `w` because `D` kills the entries of `w`
   (`e` and the first summand are fixed, and `i` is injective). Apply this to `E(Frob)e`, which is
   fixed, with `D^p = D`.

*Lifting of fixed points*, used in step 8: for `R` local, a derivation `D` of `R`, a flat surjective
morphism of schemes `f : X → Y` and `y ∈ Y(R)` fixed by `D`, there are a local ring `S`, an injective
`i : R → S`, a derivation `E` of `S` with `E ∘ i = i ∘ D` and `x ∈ X(S)` fixed by `E` with
`f(x) = Y(i)(y)`. (`S` is a local ring of `X ×_Y Spec R` at a point over the closed point; that `y` is
fixed identifies the two pullbacks of this fibre product to `R[ε]`, which is a derivation above `D`
fixing the tautological point.)

**(e) Statement, the class (RV).** For every principal ideal domain `k`, dual pair `(Y, X, P)` over
`Spec k`, ring `R`, prime `p` with `p = 0` in `k` and in `R`, `s : k → R`, `t = Frob ∘ s` and
`v ∈ Tan_t Y`: `v^[p] = Frob_*(dV(v))`, with `dV : Tan_t Y → Tan_s Y` as in (c). In the language of 2.4,
(Cross) holds for `A = Y`, `s′ = t` and `J = dV`. Only members of a dual pair over a principal ideal
domain are covered.

**Theorem.** (RV) holds given (Dual), (Rig), (UV) and (Pulse); it is proved in the formal library. What
the closed term of (UV) there takes is recorded in AbelianDualityAndLiftingPartII §1.2(e): (Rig), the
class (BC) of AbelianDualityAndLiftingPartII §1.2(d) and the lower bound of AbelianDualityAndLifting
§1.2(b). It also follows from 2.8, for every ring `R` with `p = 0` and with no class argument, `Y` being
an abelian scheme, hence smooth.

Route (complete, given (d)): `(X, Y, P^t)` is a dual pair ((Dual), exchange); `P^t` is the class of a
biextension of `(X, Y)` (AbelianDualityAndLifting §3.6(c), given (Rig)); `X` has a universal vector
extension by (UV); take a pulse. Its law (restricted power) at `(t, Frob ∘ t)` reads
`v^[p] = dV′(Frob_* v)`, with `dV′ : Tan_(Frob∘t) Y → Tan_t Y`, and `V` commutes with base change along
`Frob` (CrystalsAndSyntomicWindows §2.3(b)), so `dV′ ∘ Frob_* = Frob_* ∘ dV`.

The manuscript OAI26TCD has no counterpart of this section; it cites the Poincaré biextension and its
bilinearity (its §13.2.2, in the proof of Lemma 13.7).

**Checks.**

- `X = Y = 0`, `n = 0`, `B` trivial: `P_D(e, y, a) = dlog_D a`; (Frobenius) is `D(u^p) = 0`, and
  (Cartier) is 1.1(b)(ii) with `D^p = D`: for `P = u⁻¹Du`, `P − D^(p−1)P − P^p = 0`.
- Both sides of (RV) are `p`-semilinear in `v`: `(a·v)^[p] = a^p·v^[p]` by 2.3(c), and
  `Frob_*(dV(a·v)) = a^p·Frob_*(dV v)` by the linearity of `dV`.
- (ink) and (vectors) agree at `w = 0`: `P_D(0, y, a + b) = dlog_D a + dlog_D b − 0`.
- (a)(i) does not ask `Y` to be smooth: for `k = 𝔽_p`, `X = 0`, `B` trivial, `n = 0` and `Y = α_p`,
  which has the tangent basis `Tan_s α_p = {εa : a ∈ R} ≅ R` (as `(εa)^p = 0`) and is not smooth,
  `G_B = 𝔾_a` by AbelianSchemesAndArithmeticModuli §A4.15(d), `N = 0` is an ink note and `Q` is the
  empty `0 × 1` matrix; AbelianSchemesAndArithmeticModuli §A4.15(a), which asks `Y` to be smooth, does
  not apply.

*Status.* (a), (d) the library's route; (b), (c) definitions; (e) complete, given (d), and complete from
2.8 with no class argument.

*Needs:* §§1.1, 2.3, 2.4 and 2.8; AbelianSchemesAndArithmeticModuli §§A4.2 and A4.15;
AbelianSchemesAndArithmeticModuli Layer A2 (its section A2.12 on biextensions by `𝔾_m`, which
AbelianDualityAndLifting adds at the end of that layer); AbelianDualityAndLifting §§1.1, 2.4, 3.5 and
3.6; and the sections of CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII that the
Dependencies of this layer list for this section.

### Examples

- For `X = Y = 0` the pulse is `dlog_D a`, and (Cartier) is the vanishing
  `u⁻¹Du − D^(p−1)(u⁻¹Du) − (u⁻¹Du)^p = 0` for `D^p = D`, the case `a = u⁻¹Du` of 1.1(b)(ii).
- For an elliptic curve `X = Y = C` over a principal ideal domain `k` with `p = 0`, with the class of
  its principal polarisation, `n = 1`, the matrix `M` of CrystalsAndSyntomicWindows §2.3(h) is `1 × 1`,
  and (pc on vectors) says that it is the matrix of `dV` in the coordinates at `t` and `s`; by 2.8 and
  ShimuraCompactifications §6.18 it is nonzero at a field point of `k` exactly when the fibre there is
  ordinary.

### Dependencies

3.5 needs 1.1, 2.3, 2.4, 2.8 and AbelianSchemesAndArithmeticModuli §§A2.12, A4.2 and A4.15 (the
biextensions by `𝔾_m` with their row extensions and Baer sums, the section that AbelianDualityAndLifting
adds at the end of Layer A2 there; the universal vector extension; and the vector extension of a
biextension, which rests on the first, for (a) and step 6 of (d)); of the family it uses
CrystalsAndSyntomicWindows §2.3 (its clauses (a), (b) and (d)–(i): tangent maps, Frobenius and
Verschiebung on fibres, the universal lifting problem, maps of universal vector extensions, dimensions,
coordinates, `pc` and `ṽ`), CrystalsAndSyntomicWindows §3.4 (the class (AS)), AbelianDualityAndLifting
§1.1 (its clauses (b) and (f): pairings and representing classes), AbelianDualityAndLifting §2.4 (the
class (Dual)), AbelianDualityAndLifting §3.5 (its clauses (a) and (b): Verschiebung and the class (FV)),
AbelianDualityAndLifting §3.6 (its clauses (a) and (c): biextensions in frame coordinates and the
existence of bends) and AbelianDualityAndLiftingPartII §1.2 (its clauses (b), (c) and (e): universal
vector extensions in cocycle form, their universality and the class (UV)).

## Downstream consumers

- CrystalsAndSyntomicWindowsPartIII uses edges, fixed points and logarithmic derivatives (1.1(c)–(e));
  the Cartier sequence (2.4) is named in its scope only.
- CrystalsAndSyntomicWindowsPartIV uses 1.1(c)–(e) and the paragraph *Dual numbers* of 1.2.
- CrystalsAndSyntomicWindowsPartVI uses `dlog` (1.1(e)), unit `p`-bases (1.2(a), (e)), the paragraphs
  *Lifting* and *Laurent examples* of 1.2, the class (Cart) and its clause (5) (2.4),
  ReductiveGroupsPartII §RG2.3.11 in the case of `𝔾_aⁿ`, and (RV) (3.5(e)).
- AbelianDualityOnToriPartII uses 1.1(e), 1.2(a), (b), (e), the *Laurent examples*, 2.4 with
  GaussManinAndKatzPCurvature §2.5, pulses and the classes (Pulse) and (RV) (3.5(c)–(e)), the étale form
  2.7 and the identity 2.8.
- FunctionFieldLeadingTermsPartIV uses (Cart), (Pulse) and (RV) (2.4, 3.5(d), (e)) through the closed
  terms of the formal library's assembly file.

Through them this roadmap reaches DivisorClassesOnSurfacesOverFiniteFields §10.7, where the joints of
the formal route are stated.

## Provenance: the formal library

The formal library OAI26lib (folder lean/OAI at commit 25d68c0; machine-written, not refereed, read as
text) proves the statements of 1.1–3.5. Folders: FF is AlgebraicGeometry/FunctionFieldBSD, SY is
FF/SyntomicCohomology, BX is FF/Biextensions, TR is NumberTheory/Transcendence, PH is
TR/PeriodRelations/PadicHeights.

- 1.1: SY/DerPower.lean (iterate_prime_mul, frobIter, frobIter_map, frobIter_smul) for (a);
  SY/DerScale.lean (iterate_prime_chain with its scale and unit forms) for (b); SY/Edge.lean for (c);
  SY/Dlog.lean (Fixed) and SY/FixedLocal.lean for (d); SY/Dlog.lean (dlogD and its laws),
  SY/DlogAdd.lean (dlogD_add) and SY/ADer.lean for (e); RingTheory/AbsoluteDerivation/Localization.lean
  (DetectsLinearTerms) for (f).
- 1.2: SY/PB.lean (the structure PB, exists_δ, δ_iterate) and RingTheory/Frobenius/PBasis.lean
  (IsPBasis, bijectivity of the `p`-monomial sum) for (a), (b); SY/PBBasis.lean (pushout_iff,
  faithfullyFlat) and SY/PBFro.lean for (c); SY/EulerBasis.lean for (d); SY/PBFixed.lean,
  SY/PBEtale.lean (stalk) and TR/PeriodRelations/Crystalline/RadicialLift.lean for (e); SY/PBFixed.lean
  for (f); SY/PBLaurent.lean, SY/PBPad.lean and SY/DualPad.lean for the three named paragraphs.
- 2.3: SY/Integrator.lean and SY/LocalIntegrator.lean for (a); SY/PAction.lean (pAction) and
  SY/PFormula.lean for (b), (d); SY/Restricted.lean (rpower) for (c); SY/GMTan.lean and SY/GM.lean for
  (e); SY/PBIntegrate.lean (integrate) for (f).
- 2.4: SY/CartierSpec.lean (Cross and the class Cartier with its ten fields), SY/Cartier.lean (its
  instance), SY/PBLog.lean (the units), SY/Lang.lean (the case of ReductiveGroupsPartII §RG2.3.11 for
  vector groups), TR/Deep/Et/Hensel.lean (StrictHenselian, Tau Ceti's
  `TauCeti.IsStrictlyHenselianLocalRing`); closed term Syn.Cartier.functionBSD in
  FF/Assembly/BirchSwinnertonDyer.lean, with no class argument.
- 3.5: BX/PulseSpec.lean (the structure Pulse with its basis and ten laws, the class PulseTheory),
  BX/PulseProof.lean (the instance pulseTheory, given DualTheory, RigidTheory, FVAdjunction and
  Crystal.AS), BX/Note.lean, BX/TwillLift.lean, BX/NoteMatrix.lean, BX/FrameDetect.lean,
  BX/NoteDetect.lean, BX/NotePerfect.lean, BX/NoteUnique.lean, BX/TickForm.lean, BX/NoteTick.lean,
  BX/NoteV.lean, BX/NoteF.lean, BX/Tau.lean, BX/NotePulse.lean, BX/NotePower.lean, BX/Cartier.lean,
  BX/Horizontal.lean, PH/FrameDerivative.lean, PH/IntegralModels.lean and FF/WeakCompletion/HomFrob.lean
  for the steps; BX/RestrictedSpec.lean (the class RestrictedV) and BX/RestrictedProof.lean (its
  instance, given DualTheory, RigidTheory, UVExists and PulseTheory); closed terms
  PulseTheory.functionBSD and RestrictedV.functionBSD in FF/Assembly/BirchSwinnertonDyer.lean.

Sections 1.6, 2.7 and 2.8, the case of `𝔾_a` in 1.1(e), the comparison of 2.3(c), and the statements
of GaussManinAndKatzPCurvature §2.5, ReductiveGroupsPartII §RG2.3.11 and
AbelianSchemesAndArithmeticModuli §A4.15 in the generality stated there, are not in the library. The
manuscript OAI26TCD that the library accompanies has no counterpart of any statement of this roadmap;
its §13.2.1 and §13.2.2 are the two contacts named in 2.3(c) and 3.5(e).

## Scope and ownership

This roadmap owns: the chain formula and the clause on commuting ring maps of 1.1(a), (b); edges,
derivations fixing a point and the logarithmic derivative of a point of a commutative group along a
derivation (1.1(c)–(e)); families detecting linear terms (1.1(f)); rings with a unit `p`-basis (the
hypothesis (PB)), `π`, the Euler derivation and the constants of a derivation with `D^p = D`, with
stability, descent of fixed points and the three named paragraphs (1.2), and finite families of units
that are `p`-bases (1.6); the transport `Θ_D`, the restricted `p`-power of tangent vectors with its
comparison to the `p`-map of invariant derivations, the coordinate formula and integration (2.3); the
Cartier sequence of a commutative group with the classes (Cross) and (Cart) (2.4) and its étale form
(2.7); the identity of the restricted `p`-power with the Frobenius pull-back of the differential of
Verschiebung for smooth commutative groups (2.8); notes, pulses, the classes (Pulse) and (RV), and the
lifting of fixed points (3.5).

It leaves to the named roadmaps, which state them:

- PCurvature: the `p`-th power of a derivation with Hochschild's formula (§0.3), restricted Lie algebras
  (§0.2), the rank-one `p`-curvature (§1.4), Cartier descent for smooth algebras (§§2.0, 2.1) and
  horizontal units over a local ring (§2.3). The first and last clauses of 1.1(a), 1.1(b)(i) with
  `S = R`, and 1.1(b)(ii) are its statements, cited there.
- CrystalsAndSyntomicWindows: points over ring maps, homomorphisms of fibres, `Frob` and `t`; tangent
  maps (its §2.3(a)); Frobenius and Verschiebung on fibres (§2.3(b)); the universal lifting problem and
  lifts to universal vector extensions (§2.3(d), (e)); dimensions (§2.3(f)); tangent bases (§2.3(g));
  the map `pc` (§2.3(h)); the lift `ṽ` of Verschiebung (§2.3(i)); the class (AS) (§3.4); the rings of
  the punctured line and its ends (§1.1(a), (c), (h)). Its own logarithm of §2.3(a), a point over `R[ε]`
  minus the lift of its reduction, is another notion than `dlog` here.
- AbelianDualityAndLifting: commutative groups over a base, abelian schemes and Cartesian arrows
  (its Conventions), with the comparison of its good projective groups with abelian varieties and
  abelian schemes (§1.1(a)); pairings and dual pairs (§1.1(b)); faithfulness over a field (§1.1(f));
  tangent modules (§1.1(g)); the class (Dual) (§2.4); Verschiebung and the class (FV) (§3.5(a), (b));
  frames, biextensions, gauges and bends (§3.6, with §3.6(a), (c)); the rigidity class (Rig).
- AbelianDualityAndLiftingPartII: reductions (§1.1(b)); vector extensions with coordinates and
  universality, with the Comparison with `E(A)` (§1.2(b), (c)); the class (UV) (§1.2(e)).
- GaussManinAndKatzPCurvature §2.5: the logarithmic sequence of units over a ring with a unit
  `p`-basis, from which 1.2(a), (b) cite the laws of `x ↦ x^p`, `π` and `δ` and 2.4(6)–(10) follow.
- ReductiveGroupsPartII §RG2.3.11: Lang's theorem over strictly henselian rings, whose case of a vector
  group gives 2.4(5).
- AbelianSchemesAndArithmeticModuli: the universal vector extension `E(A)` (§A4.2), biextensions by
  `𝔾_m` of commutative group schemes over a base (§A2.12, the section that AbelianDualityAndLifting adds
  at the end of that roadmap's Layer A2) and the vector extension `G_B` of a biextension (§A4.15), on
  which the notes of 3.5(a) rest.
- DerivedDeRhamCohomology §0.23: `p`-bases of fields. DerivedDeRhamCohomology §0.27 (*p-bases of local
  rings and regularity over a perfect field*): the `p`-basis of a ring, for any family, with its Cartier
  coefficients and their laws, of which (PB), the coefficient map of 1.2(a) and the hypothesis of 1.6
  are cases. The section *p-bases of rings* of DerivedDeRhamCohomology Layer 0: reducedness,
  localisation and derivations on a `p`-basis, of which clauses of 1.2(a), (b), (e) and of 1.6 are
  cases, and lifting along a surjection whose kernel has vanishing `p`-th powers (its clause (d)), a
  step of the route of *Lifting* in 1.2. SchemeAndStackFoundations §0.29: the relative
  Frobenius of an étale morphism is an isomorphism. ShimuraCompactifications §6.18 and
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1: Frobenius and Verschiebung of flat commutative
  group schemes, by symmetric tensors on affine groups.

Tau Ceti already has the extension of derivations to localisations and `D(I^(n+1)) ⊂ Iⁿ`
(`Derivation.extendOfIsLocalization`, `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`), the
automorphism form of edges (`Derivation.toDualNumberAut`), invariant derivations of affine groups
(`TauCeti.Bialgebra.leftInvariantDerivation`) and strict henselisations; they are cited where 1.1(c),
(f), 2.3(c) and 2.7 use them.

Comparisons named in the text, with no statement derived from them: KTheoryFiniteLocalFields §3.0
(`dlog` identifies `K_n^M(F)/p` with the kernel of `1 − C⁻¹` for every field `F` of characteristic `p`,
which for `n = 1` and a field with a one-element `p`-basis is GaussManinAndKatzPCurvature §2.5(3), (4));
CrystallineCohomology §CR.4.8 (the logarithmic sequence `0 → Ω^q_log → Ω^q → Ω^q/dΩ^(q−1) → 0` on the
small étale site of a regular locally Noetherian `𝔽_p`-scheme, whose case `q = 1` at a strictly
henselian regular Noetherian ring is GaussManinAndKatzPCurvature §2.5(4), (5)); ReductiveGroups §7a.2
and Layer 9E (Lang's theorem for affine groups over algebraically closed fields and for endomorphisms a
power of which is a Frobenius); AbelianSchemesAndArithmeticModuliPartII §P1.1 (the Poincaré bundle on
`A × E(A^∨)` with its universal connection; `G_B` of AbelianSchemesAndArithmeticModuli §A4.15 is not
compared with it); GroupSchemesOverABase, which does not treat the restricted Lie algebra of a group
scheme over a base; Milne's sequence for groups of height one (2.4, Nearest text). For a dual pair with
its Poincaré class, `G_B` of AbelianSchemesAndArithmeticModuli §A4.15 and `E(X)` of
AbelianSchemesAndArithmeticModuli §A4.2 are both vector extensions of `X` by `V(ω_Y)`; 3.5(a)(ii) makes
the universal map between them invertible on vectors, and no statement here depends on a comparison of
the two. Crystals, weak universality, windows, Selmer complexes and `Ш` are not treated here; the later
parts of CrystalsAndSyntomicWindows, AbelianDualityOnToriPartII and FunctionFieldLeadingTermsPartIV
build them on this roadmap.

## Exact supplier contracts

### From Mathlib

- `Derivation`, `DualNumber`, `IsLocalization`, `Module.Free`, `TensorProduct`.
- `derivationToSquareZeroEquivLift` (derivations into a square-zero ideal `I` of `B` correspond to the
  lifts to `B` of the map to `B/I`), for the sections of 1.1(c).
- `Algebra.IsPushout` and `IsBaseChange.basis` (a base change of a module with a basis has the image
  basis), for the transfer of bases in 1.2(c).
- `AlgebraicGeometry.Flat.epi_of_flat_of_surjective` (a flat surjective morphism of schemes is an
  epimorphism) and `AlgebraicGeometry.isRegularEpi_of_flat_of_surjective_of_isAffine` (a flat surjective
  morphism of affine schemes is a regular epimorphism), for 1.2(f) and 1.6.
- `AlgebraicGeometry.Scheme.pointSmallEtale` and
  `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` (the geometric points of the small étale
  site form a conservative family), and `CommRingCat.preservesFilteredColimits_coyoneda` (maps out of a
  finitely presented algebra commute with filtered colimits), for 2.7.
- `Algebra.Smooth.of_smooth_tensorProduct_of_faithfullyFlat` (smoothness descends along a faithfully
  flat ring map), for 2.3(f).

### From Tau Ceti

- Derivations: `Derivation.pPow`, `Derivation.pPow_smul`, `Derivation.pow_add_iterate_eq_of_unit`,
  `Derivation.exists_unit_horizontal_iff`, `Derivation.toDualNumberAut`,
  `TauCeti.derivationEquivInfinitesimalDualNumberAut`, `Derivation.extendOfIsLocalization`,
  `Derivation.extendOfIsLocalization_algebraMap`, `IsLocalization.eq_of_leibniz`,
  `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`.
- `p`-bases: `TauCeti.IsPBasis` (fields), `TauCeti.IsPBasis.coordDerivation`,
  `TauCeti.sum_pow_mul_pMonomial_injective`, `TauCeti.sum_pow_mul_pMonomial_bijective` (instances of
  1.6).
- Frobenius of étale morphisms: `AlgebraicGeometry.Scheme.Hom.isIso_relativeFrobenius`.
- Strictly henselian rings: `TauCeti.IsStrictlyHenselianLocalRing`,
  `TauCeti.StrictHenselization.algebra`, `TauCeti.StrictHenselization.algebraIsoColimitDiagram`,
  `TauCeti.StrictHenselization.isStrictlyHenselianLocalRing_algebra_of_residueField`,
  `TauCeti.HenselianLocalRing.comp_surjective_of_smooth` (over a henselian local ring, every algebra map
  from a smooth algebra to the residue field lifts to the ring, for 2.3(f)).
- Invariant derivations: `TauCeti.Bialgebra.leftInvariantDerivation`,
  `TauCeti.Bialgebra.counit_leftInvariantDerivation`, `TauCeti.Bialgebra.eq_leftInvariantDerivation`,
  `TauCeti.Bialgebra.iterate_leftInvariantDerivation_apply`.
- Read for comparison only: `TauCeti.MilnorK.dlog` with `TauCeti.MilnorK.dlog_ofUnit_eq_zero_iff`
  (the differential symbol of a field), `TauCeti.KaehlerDeRham.inverseCartier_units_inv_smul_ι_D` (the
  inverse Cartier operator fixes the class of `a⁻¹·da`, read through which this is
  `(π − 1)(a⁻¹δa) = 0`), `LaurentSeries.sum_single_mul_contract_pow_card` (the decomposition
  `f = Σ_r X^r·(Λ_r f)^q` over a field of `q` elements),
  `TauCeti.GroupScheme.surjective_qPowerFrobeniusCommGrpHom_comp_sub_id` and
  `TauCeti.GroupScheme.etale_qPowerFrobeniusCommGrpHom_comp_sub_id` (Lang over a finite field),
  `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection` and
  `TauCeti.CommHopfAlgCat.IsShortExact.vectorFactorSet` (sections and factor sets of affine vector
  extensions, the direction opposite to AbelianSchemesAndArithmeticModuli §A4.15(c)).

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

Its §1.1(a), (c), (h) (the rings of the punctured line and of its ends, with `δ` on the lifts), the
conventions of its §2.3 on points over ring maps and homomorphisms of fibres, its §2.3(a), (b), (d)–(i)
(tangent maps, `Fr` and `V` on fibres, the universal lifting problem, lifts to universal vector
extensions, dimensions, tangent bases, `pc` with `pc(i w) = w^(p) − M w` and totality, `ṽ` with
`pc ∘ ṽ = 0`), and its class (AS) (§3.4).

### From TauCetiRoadmap.AbelianDualityAndLifting

Its Conventions (groups over a base, Cartesian arrows, abelian schemes), its §1.1(a) (the comparison
of good projective groups with abelian varieties and abelian schemes), its §1.1(b), (f), (g) (pairings,
dual pairs, faithfulness over a field, tangent modules with equality tested at local rings), §2.4
((Dual)), §3.5(a), (b) (Verschiebung, unique with `V ∘ F = [p]`, and (FV)), §3.6 with §3.6(a), (c)
(frames, biextensions `(L, l, r)`, gauges, bends, and the existence of biextensions and bends given
(Rig)), and the class (Rig). The biextensions by `𝔾_m` of
commutative group schemes over a base, with their row extensions and Baer sums, are the section
AbelianSchemesAndArithmeticModuli §A2.12 that it adds at the end of that roadmap's Layer A2, and its
§3.6(a) reads the biextensions `(L, l, r)` as biextensions of that section.

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

Its §1.1(b) (reductions at `p`), §1.2(b), (c) (vector extensions with coordinates, universality, and
the Comparison with `E(A)`), and §1.2(e) ((UV)).

### From TauCetiRoadmap.PCurvature

§0.2 (restricted Lie algebras), §0.3 (`Derivation.pPow`, `Derivation.pPow_smul`, base change and
localisation), §1.4 (`Derivation.rankOne_pCurvature_eq`, `Derivation.pow_add_iterate_eq_of_unit`),
§§2.0 and 2.1 (Frobenius image and Cartier descent, the comparison in 1.2(d)), §2.3
(`Derivation.exists_unit_horizontal_iff`: over a local ring with `D^p = 0` and `Dx = 1`, `D + a` has a
horizontal unit if and only if `a^p + D^(p−1)(a) = 0`).

### From TauCetiRoadmap.DerivedDeRhamCohomology

§0.23: `p`-bases of fields, the case of 1.2(a) and 1.6 for a field.

§0.27 (*p-bases of local rings and regularity over a perfect field*, the section that
ResolutionInPositiveCharacteristicPartV adds at the end of Layer 0): for a ring `R` with `p = 0`, a
family `x` is a `p`-basis when `(c_e) ↦ Σ_e c_e^p·x^e`, on finitely supported families indexed by the
exponents of finite support with `0 ≤ e_i < p`, is bijective, and the inverse gives the Cartier
coefficients, additive with `c_e(a^p·r) = a·c_e(r)`; 1.2(a) and 1.6 use the cases of one unit and of
finitely many units.

The section *p-bases of rings*, which ResolutionInPositiveCharacteristicPartII adds at the end of
Layer 0: its clause (a) (a ring with a `p`-independent family is reduced, and `p`-bases pass to every
localisation) and its clause (b) (for a `p`-basis, a derivation into an `R`-module is determined by its
values on the members, which may be prescribed freely), used in 1.2(a), (b), (e) and 1.6; and its
clause (d) (for a surjection `σ : S → T` with `p = 0` in `S` whose kernel has vanishing `p`-th powers, a
ring map `f` from a ring with a `p`-basis `x` to `T` and lifts `y_i` of the `f(x_i)`, exactly one ring
map `g` into `S` with `σ ∘ g = f` and `g(x_i) = y_i`), used in the route of *Lifting* in 1.2.

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.29 (`AlgebraicGeometry.Scheme.Hom.isIso_relativeFrobenius`: the relative Frobenius of an étale
morphism is an isomorphism).

### From TauCetiRoadmap.ShimuraCompactifications

§6.18: for a flat commutative group scheme of finite presentation over an `𝔽_p`-scheme, `F` and `V` with
`V ∘ F = [p]` and `F ∘ V = [p]`, natural and compatible with base change, agreeing with
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 on affine groups; for `G` smooth, `ker F` finite
locally free and `V` unique with `V ∘ F = [p]`; `V = id` on `𝔾_m`, `V = 0` on `𝔾_a`.

### From TauCetiRoadmap.FiniteFlatGroupsAndIntegralPadicHodgeTheory

§R07.1.1: for a flat affine commutative group over a ring of characteristic `p`, the ring map of `V` is
the iterated comultiplication into symmetric tensors, followed by the projection modulo the image of
the symmetrisation and the inverse of `λ(h ⊗ c) = c·h^(⊗p)`.

### From TauCetiRoadmap.GaussManinAndKatzPCurvature

§2.5 (the logarithmic sequence of units over a ring with a unit `p`-basis): for a ring `R` with `p = 0`
and a unit `t` that is a one-element `p`-basis, with `π` and `δ` given by the formulas of 1.2, the laws
of `x ↦ x^p`, `π` and `δ` used in 1.2(a), (b) (its clause (1)); the complex `R^× → R^× → R → R` with the
maps `a ↦ a^p`, `a ↦ a⁻¹δa` and `π − 1`, with the injectivity of the first and the kernel of the second
(its clause (3)); every `b` with `πb = b` is `a⁻¹δa` for a unit `a` when finitely generated projective
modules of rank one are free, in particular over a local ring (its clause (4)); and `π − 1` is onto
over a strictly henselian local ring (its clause (5)). They give 2.4(6)–(10).

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.3.11 (Lang's theorem over strictly henselian rings): for a strictly henselian local ring `R`, a
smooth group scheme `G` over `R` with connected closed fibre and an endomorphism `f` of `G` whose
differential along the unit section is `0`, the morphism `x ↦ x·f(x)⁻¹` is étale and onto on
`R`-points. 2.4(5) uses its case `G = 𝔾_aⁿ` with `p = 0` in `R` and `f(x) = L(x^(p))` for an `R`-linear
`L`: the map `x ↦ x − L(x^(p))` is onto `Rⁿ`.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A4.2 (the universal vector extension `E(A)` of an abelian scheme, with its universal property among
vector extensions); §A2.12 (biextensions by `𝔾_m` of commutative group schemes over a base and their row
extensions, with, in its clause (2), the Baer sum of the rows at `x` and `x′` as the row at `x + x′` and
the identification of rows under morphisms of biextensions; the section that AbelianDualityAndLifting
adds at the end of Layer A2); and §A4.15 (the vector extension of a biextension, resting on §A2.12): for
commutative group schemes `X`, `Y` over a scheme and a biextension `B` of
`(X, Y)` by `𝔾_m`, the pairs `(x, σ)` with `σ` a splitting of the tangent sequence of the row of `B` at
`x` form a commutative extension `G_B` of `X` by `V(ω_Y)`, affine and smooth over `X` and compatible
with base change, for `Y` smooth (its (a)) and for `Y` whose Lie algebra is finite locally free and
compatible with base change (its (d)); a morphism of biextensions `(1 × g)^*B → (f × 1)^*C` over a
pair of homomorphisms `(f : X → X′, g : Y′ → Y)` induces a homomorphism `G_B → G_C` over `f` that is
the transpose of `dg` on the vector parts (its (b)); and a symmetric associative factor set on a
Zariski-locally trivial torsor under a vector group gives exactly one commutative group structure (its
(c)). They are used in 3.5(a) and in step 6 of 3.5(d).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints,
  github.com/openai/math, folder lean/OAI, commit 25d68c0, 2026 (Apache License 2.0; machine-written,
  not refereed, read as text). Files as in the Provenance section.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, edition of
  December 19, 2026, same repository: §13.2.1 (p. 64), §13.2.2 and Lemma 13.7 (pp. 64–65).
- [MilneADT] J. S. Milne, *Arithmetic Duality Theorems*, 2nd ed., BookSurge, 2006: III, Theorem 5.6
  (p. 268), Lemma 5.8 (pp. 269–270), Example 5.9 (p. 270); Appendix B, Proposition B.4 and Corollary B.5
  (pp. 314–315).
- [SGA3-VIIA] P. Gabriel, *Étude infinitésimale des schémas en groupes*, SGA 3, Exposé VII_A, re-edition
  by P. Gille and P. Polo, Documents Mathématiques 7, SMF, 2011: 4.2.1 (p. 470, the map from symmetric
  tensors), 4.3 (p. 471, Verschiebung of a flat commutative group through symmetric tensors), 4.3.3 (pp.
  472–473, its algebra map for a finite locally free group), 6.1 (p. 482, the `p`-Lie algebra of a
  group scheme: the `p`-th power of a left-invariant derivation is the left-invariant derivation of the
  `p`-th power in the distribution algebra) and 6.2 (pp. 483–484, the `p`-th power of a derivation at
  the origin through the product of `p` points over the `p`-fold product of the dual numbers).
