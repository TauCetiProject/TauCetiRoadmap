# Roadmap: crystals and syntomic windows, part V: degrees of isogenies, frobenius traces and the crystalline trace identity

**Summary.** The result this roadmap serves is the Birch–Swinnerton-Dyer theorem over global function
fields: for every abelian variety over a global function field the Tate–Shafarevich group is finite and
the rank and leading-coefficient formula holds, which DivisorClassesOnSurfacesOverFiniteFields states
given named inputs. One of those inputs, that the formula follows once one primary part of the
Tate–Shafarevich group is finite, is reached at the characteristic through FunctionFieldLeadingTermsPartIII,
which applies the trace identity of this roadmap, and FunctionFieldLeadingTermsPartIV, which takes that
identity among the inputs of its assembly; both rest on the crystal of a universal vector extension that
CrystalsAndSyntomicWindowsPartIV constructs. This roadmap compares degrees and Frobenius traces of
abelian varieties over finite fields with matrices on that crystal. Throughout, `p` is a prime, groups are
commutative group schemes given by their points, and the crystal enters only through its comparisons:
additive maps from homomorphisms of fibres to matrices over a test ring, compatible with identities,
composition, tangent maps modulo `p` and Verschiebung.

The headline theorems are these.

- *Degree against determinant.* Let `π : R → k` be a reduction at `p` onto a field that is a local
  homomorphism, and `m` a model over `π` of a universal vector extension of an abelian variety `A` over
  `k`. Given the image and degree theorems for isogenies, the injectivity of the lift of Verschiebung in
  the Artin–Schreier sequence, and a model over `π` for every abelian variety over `k`, the degree of every
  isogeny `f : A → A` divides the determinant of its matrix on the crystal at `π`.
- *Traces from matrix realisations.* Let `G` be an abelian variety of dimension `g` over a field with `q`
  elements, `R` a nonzero ring in which nonzero integers are non-zero-divisors, with a ring map `ℤ_p → R`
  and an endomorphism `s` whose fixed elements come from `ℤ_p`, and `ρ : End G → M_2g(R)` a ring
  homomorphism with `deg f ∣ det ρ(f)` for every isogeny `f`. If `v ∈ End G` acts on geometric points as
  `q` times the geometric Frobenius and `s` fixes the characteristic polynomial of `ρ(v)`, then that
  polynomial is `q^(2g) P_G(X/q)`, `P_G` the Frobenius polynomial of `G`, so `trace ρ(v) = q · tr G`. The
  formal library takes three inputs here (the Frobenius-polynomial hypothesis, degrees as determinants on
  Tate modules, the isogeny theorems); they hold for abelian varieties over finite fields, so the theorem
  holds with none of them assumed.
- *The crystalline trace identity.* Let `A` be an abelian scheme of relative dimension `g` over
  `𝔾 = Spec 𝔽_p[T, T⁻¹]` with a model of its universal vector extension over the weak completion `GW` of
  `ℤ[T, T⁻¹]`, `V` the Verschiebung matrix of the crystal for the Frobenius lift `T ↦ T^p`, and `k` a field
  with `p^d` elements. Given the six inputs of the first two headlines, in the fraction field of `W(k)`,
  `p^d · Σ_(x ∈ 𝔾(k)) tr(A_x) = Σ_(a ∈ k^×) trace(e_a(V) · e_(a^p)(V) ⋯ e_(a^(p^(d−1)))(V))`, where `e_b`
  sends `T` to the Teichmüller lift of `b`; the ordered product at `a` has characteristic polynomial
  `p^(2dg) P_(A_a)(X/p^d)`.
- *Height one.* An isogeny over a field of characteristic `p` whose kernel is killed by Frobenius has
  degree `p^(dim ker Tan f)`.

Two theorems of commutative algebra stand beside these: the determinant of a square matrix of size `N`
over a commutative ring lies in `𝔪^(N − r)` when its reduction modulo the maximal ideal `𝔪` has rank `r`;
and a monic polynomial fixed by a Frobenius-like endomorphism is the image of a monic rational polynomial
of the same degree, with `p`-integral coefficients, whenever every nonzero resultant of the latter with an
integer polynomial is an integer dividing the corresponding resultant of the former. The degree headline
uses the local case of the first; the trace headline rests on the second.

CrystalsAndSyntomicWindows supplies the ring `GW`, Teichmüller evaluations, maps of universal vector
extensions and the Artin–Schreier sequence; CrystalsAndSyntomicWindowsPartIV the crystal theories and
their comparisons; AbelianDualityAndLifting and its Part II groups, isogenies, universal vector extensions
and models; NeronModelsAndHeightsPartII the Frobenius polynomial. Layer 0 below holds the two theorems of
commutative algebra; Layer 1 proves that degrees of isogenies divide determinants on the crystal; Layer 2
reads Frobenius traces off matrix realisations, computes the matrices of composites of Verschiebung at
Teichmüller points, and proves the trace identity.

## Conventions

- **Numbering.** Section numbers run through the roadmap: §1.1 is in Layer 1, §2.2 in Layer 2 and
  §§0.3 and 0.4 in Layer 0. §1.1 has clauses (a)–(f) and §2.2 clauses (a)–(g); a clause is cited with
  its section, the trace identity as §2.2 (e).
- **Rings at `p`.** `p` is a prime. A *reduction at `p`* is a surjective ring map `π : R → k` with
  `π(x) = 0` exactly when `p` divides `x` (AbelianDualityAndLiftingPartII §1.1 (b)); weak completeness at
  `p` and dagger-finiteness are those of AbelianDualityAndLiftingPartII §1.1 (a), and a *good test ring*
  is a ring weakly complete at `p` on which `p` is a non-zero-divisor (CrystalsAndSyntomicWindowsPartIII,
  Conventions). A *Frobenius lift* of a ring `T` is a ring endomorphism `σ` with `p ∣ σ(t) − t^p` for every
  `t` (Tau Ceti `TauCeti.DeltaRing.IsFrobeniusLift`; CrystalsAndSyntomicWindows §1.1 (l)).
- **Groups.** For a ring `S`, a *group over `S`* is a commutative group over `Spec S` in the sense of
  AbelianDualityAndLifting §1.1, with its points `A(s)` for every point `s` of `Spec S` with values in a
  ring; abelian varieties and abelian schemes, tangent modules at the identity and the tangent map
  `Tan f` are those of AbelianDualityAndLifting §1.1 (g); isogenies and their degrees over a field are
  those of AbelianDualityAndLifting §2.3. For a homomorphism of rings `r : S → k` the *fibre* `A_r` is the
  base change of `A` along `Spec k → Spec S`, and homomorphisms of fibres are those of
  AbelianDualityAndLiftingPartII §1.1 (c). Frobenius `Fr` and Verschiebung of fibres over the `p`-power
  map, with `Ver ∘ Fr = p`, are those of CrystalsAndSyntomicWindows §2.3 (b), which writes `V` for the
  Verschiebung; here it is `Ver`, and the letter `V` is kept for matrices.
- **Universal vector extensions and models.** A universal vector extension `U` of a group `A` over `S`
  is an extension `E → A` by the vector group of rank `n` with coordinates `i : Tⁿ → E(s)`, universal on
  all test rings (AbelianDualityAndLiftingPartII §1.2 (c)); then `A` is an abelian scheme of relative
  dimension `n`. A homomorphism `f` lifts to a map `f̃` of universal vector extensions with a linear map
  `f_vec : kⁿ → kᵐ` on vector parts, the map `L_f` of CrystalsAndSyntomicWindows §2.3 (e); dimensions,
  coordinates and the tangent sequence are CrystalsAndSyntomicWindows §2.3 (f), (g); the maps `pc` and `ṽ`
  are CrystalsAndSyntomicWindows §2.3 (h), (i). A *model* `m` of `U` over a ring map `π : R → k`
  (AbelianDualityAndLiftingPartII §3.5 (e)) has `R` weakly complete and dagger-finite at `p` with `p` a
  non-zero-divisor, `π` a reduction at `p`, `k` a principal ideal domain, a group `B` over `R` with a
  universal vector extension, and homomorphisms `h : A → B_k`, `r : B_k → A` with `r ∘ h = id` (the
  supplier writes `i` for `h`; here `i` is the inclusion of vector points). Its *index set* `Idx` is two
  copies of `{1, …, n}`, the Lie block and the vector block. A *point* of `m` at a ring map
  `ρ : T → S′` is a pair `x = (s : R → T, r : k → S′)` with `ρ ∘ s = r ∘ π`; its fibre is `A_(x.r)`. The
  *identity point* of a model over `π` is `o = (id_R, id_k)`.
- **The crystal.** CrystalsAndSyntomicWindowsPartIV §3.4 (e) attaches to every model `m` *packages*: for
  every good test ring `T`, ring map `s : R → T` and Frobenius lift `σ` of `T`, matrices `P(s, σ)`
  (invertible) and the *Verschiebung matrix* `V(s, σ) = P(s, σ) · E` over `T`, with
  `E = diag(1 on the Lie block, p on the vector block)` (CrystalsAndSyntomicWindows §1.1 (l)), and `P`
  natural along ring maps of good test rings that intertwine Frobenius lifts. A *comparison at* a
  reduction `ρ : T → S′` for a family of packages (CrystalsAndSyntomicWindowsPartIV §3.4 (g)) assigns to
  points `x` of a model `m` and `y` of a model `m′` at `ρ` (any rings and groups) an additive map
  `f ↦ c(x, y)(f)` from homomorphisms `A_(x.r) → A′_(y.r)` to `Idx′ × Idx` matrices over `T`, with
  (C1) `c(x, x)(id) = 1`; (C2) `c(x, z)(g ∘ f) = c(y, z)(g) · c(x, y)(f)`; (C3) modulo `ρ`, `c(x, y)(f)`
  carries the coordinate vector in the package's basis of a tangent vector of `E` at `x.r` to that of its
  image under `f̃`; (C4) for points `x`, `y` of one model, a Frobenius lift `σ` of `T` with
  `σ ∘ x.s = y.s` and `y.r = Frob ∘ x.r`, `c(y, x)(Ver) = V(x.s, σ)`. A *crystal theory*
  (CrystalsAndSyntomicWindowsPartIV §3.4 (g)) is a family of packages with a comparison at every reduction
  of every good test ring. In §1.1 and §2.2 (c) a comparison is one at a single reduction for any family
  of packages, not necessarily from a crystal theory. For a model `m` over the reduction `rGW` below,
  `V_m` is the Verschiebung matrix of its package at `(id_GW, σGW)`, an `Idx × Idx` matrix over `GW`.
  Two names are qualified: the *Verschiebung condition* of §2.2 (c) is a property of a homomorphism of
  fibres, not the Verschiebung of CrystalsAndSyntomicWindows §2.3 (b); a *comparison* here is the
  comparison of the crystal at one test, not the syntomic window comparison of
  CrystalsAndSyntomicWindowsPartVI.
- **Rings of the punctured line.** `G_p = 𝔽_p[T, T⁻¹]`, `𝔾 = Spec G_p`. `GW` is the weak completion of
  `ℤ[T, T⁻¹]` at `p`, Tau Ceti's `TauCeti.Dagger.weakCompletion` with `π = p` over `ℤ`, with its reduction
  `rGW : GW → G_p` and its Frobenius lift `σGW` sending `T` to `T^p` (CrystalsAndSyntomicWindows §1.1 (c)).
  For a finite field `k` of characteristic `p`, `W = W(k)` is Mathlib's ring of Witt vectors, `σ_W` its
  Frobenius (`WittVector.frobenius`; written `a_W` in CrystalsAndSyntomicWindows §1.1 (f)), `π_W : W → k`
  the constant coefficient, a reduction at `p`, and `[a]` the Teichmüller lift (`WittVector.teichmuller`)
  (CrystalsAndSyntomicWindows §1.1 (f)). For `a ∈ k^×`, `e_a : GW → W` is the ring map with `e_a(T) = [a]`,
  lifting the evaluation `ev_a : G_p → k` at `a`, with `σ_W ∘ e_a = e_a ∘ σGW = e_(a^p)`
  (CrystalsAndSyntomicWindows §1.1 (e), which writes `ev_a` for the map called `e_a` here); for a model `m`
  over `rGW`, `t_a = (e_a, ev_a)` is a point of `m` at `π_W`. The `k`-points of `𝔾` are the ring maps
  `G_p → k`, that is the `ev_a` for `a ∈ k^×`.
- **Frobenius polynomials.** For a finite field `k` with `q` elements and a group `G` over `k`, `P_G ∈ ℚ[X]`
  is the Frobenius polynomial of NeronModelsAndHeightsPartII §1.1 (a), and `tr G` is minus its
  next-to-leading coefficient (`0` in degree `0`). Given the theorem for `G` (NeronModelsAndHeightsPartII
  §1.1 (b)), `P_G` is the characteristic polynomial of `τ_*` on the rational `ℓ`-adic Tate module `V_ℓ` of
  `G(Ω)`, for `Ω` algebraically closed over `k`, `ℓ` a prime nonzero in `k` and `τ` a ring endomorphism of
  `Ω` fixing `k` with `τ(x)^q = x` (the geometric Frobenius); for an abelian variety of dimension `g` it has
  degree `2g` and `P_G(0) = q^(−g)`. Put `b_G = q^(2g) · P_G(X/q)`, the characteristic polynomial of
  `q · τ_*`. For an elliptic curve with `a = q + 1 − #E(𝔽_q)`, `P_E = X² − (a/q)X + 1/q`, `tr E = a/q` and
  `b_E = X² − aX + q`, the characteristic polynomial of the dual of the `q`-Frobenius endomorphism; for
  `E : y² = x³ + x + 1` over `𝔽_5`, `#E(𝔽_5) = 9`, `a = −3`, `tr E = −3/5`, `5 · tr E = −3` and
  `b_E = X² + 3X + 5`. The roots of `P_G` are the inverses of the eigenvalues of the `q`-Frobenius
  endomorphism, not those eigenvalues.
- **Resultants.** `Res(P, F)` is Mathlib's `Polynomial.resultant`, by default at the natural degrees of
  `P` and `F`; for `F ∈ ℤ[X]` and a ring `R`, `Res(P, F)` means the resultant with the image `F_R` of `F`
  in `R[X]`. For monic `P` with roots `a_i` in an extension field, `Res(P, F) = ∏_i F(a_i)` with no sign
  (Mathlib `Polynomial.resultant_eq_prod_eval`): `Res(X + p, X + p²) = p² − p`.
- **Inputs.** Six statements enter as hypotheses where named, as in the formal library:
  - (FP), the Frobenius-polynomial hypothesis: the theorem for `G` of NeronModelsAndHeightsPartII
    §1.1 (b) for every finite field and every good commutative group `G` (smooth with geometrically
    connected fibres) (NeronModelsAndHeightsPartII §1.1 (c));
  - (Det), the determinant identity: for every finite field `k`, abelian variety `G` over `k` of relative
    dimension `g`, prime `ℓ` nonzero in `k`, algebraically closed `Ω` over `k` and `f ∈ End G`, `V_ℓ` of
    `G(Ω)` has dimension `2g` over `ℚ_ℓ`, `det V_ℓ(f) ≠ 0` implies that `f` is surjective, and if `f` is
    finite and flat of constant rank `N` then `det V_ℓ(f) = N`;
  - (Isog), the image and degree theorems for isogenies over a field, AbelianDualityAndLifting §2.3: its
    clauses (image), (surjectivity criterion), (dim), (positive degree), (degree of a composite) and
    (rank);
  - (AS), the Artin–Schreier sequence of CrystalsAndSyntomicWindows §3.4, of which only the first
    statement of its headline is used: for rings `k`, `R` with `p = 0` in `R`, a group `A` over `k` with
    universal vector extension `E`, `s : k → R` and `t = Frob_R ∘ s`, the map `ṽ : A(t) → E(s)` induced by
    Verschiebung is injective;
  - (UV), every abelian scheme over a principal ideal domain has a universal vector extension
    (AbelianDualityAndLiftingPartII §1.2 (e));
  - (Mod), for every ring `R` weakly complete and dagger-finite at `p` on which `p` is a
    non-zero-divisor and every reduction `π : R → k` at `p` onto a field, every group over `k` with a
    universal vector extension has a model over `π` (AbelianDualityAndLiftingPartII §3.5 (e)).

  AbelianSchemesAndArithmeticModuli states the content of (Det) as theorems on the degree and the
  characteristic polynomial on Tate modules (§§A6.1, A6.10 and A6.11 there); the statements here take the
  six inputs as hypotheses, as the formal library does, and §2.2 (f) also records its form without
  (FP), (Det) and (Isog).
- **Statuses.** Each statement records its status. *T1*: the route written is complete from Mathlib, the
  pinned Tau Ceti, the cited sections of other roadmaps (among them AbelianSchemesAndArithmeticModuli
  §A6.44 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45) and earlier statements; it reaches
  the formal library's own objects only through the identifications of
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, which no section here asserts. *T2*: the
  statement is exact and the route is the formal library's, outlined in its order. "Proved in the
  collection's Lean development" means that OAI26lib has a closed term, by the repository's own account;
  this roadmap reads that development as text. The formal library works in universe `0` with rings in
  `Type`, so it proves the case of that universe.
- **The family's suppliers.** CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartIII,
  CrystalsAndSyntomicWindowsPartIV, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and
  NeronModelsAndHeightsPartII are cited by section and clause (`CrystalsAndSyntomicWindows §2.3 (e)`). The
  *Needs:* lines cite CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV and
  AbelianDualityAndLifting by section and name the other three, and the `### Dependencies` of each layer
  list, section by section and clause by clause, the ids each section uses.
- **Acceptance test.** `Suggested.lean` states the two theorems of Layer 0, §0.3 and §0.4, on Mathlib's
  matrices, ideals, polynomials, resultants and `p`-adic integers, and the height-one headline §1.1 (b) for
  abelian varieties, on Tau Ceti's abelian varieties, isogenies, tangent maps at the identity and absolute
  Frobenius, with the degree the rank of `f` at the origin (Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`),
  and the trace headline §2.2 (f) in its form without (FP), (Det) and (Isog), on Tau Ceti's abelian
  varieties, their endomorphism ring and multiplication maps, with the polynomial fitted to the point
  counts, the points with values in a ring and the transport of points of NeronModelsAndHeightsPartII
  §1.1 restated with that roadmap's bodies (`IsFittedToCounts`, `pointOver`, `transportHom`). The first
  and third headlines of the Summary are not statable at the pins, and the file's module docstring names each
  with the carriers it lacks: groups given by their points with universal vector extensions with
  coordinates, their models, and the packages and comparisons of the crystal. The degree of
  an isogeny is at the pins (also as Tau Ceti's `TauCeti.GroupScheme.degree`); what §1.1 (b) lacks beyond
  abelian varieties is a tangent map at the identity, linear over the base field, for a homomorphism of
  commutative group schemes over a field.

## Layer 0: Determinants modulo a maximal ideal and recognition by resultant tests

### 0.3 The determinant lies in the power of a maximal ideal given by the corank

Let `R` be a commutative ring, `𝔪` a maximal ideal with residue field `κ = R/𝔪`, and `M` an `N × N` matrix
over `R`. Then `det M ∈ 𝔪^(N − r)`, where `r` is the rank over `κ` of the reduction of `M` modulo `𝔪`. If
`R` is local with maximal ideal `ϖR`, this says that `ϖ^(dim_κ ker(M mod 𝔪))` divides `det M`, which is
Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det`; §0.3 drops the hypotheses that `R` be local and `𝔪`
principal (the last Check is over a ring that is not local). Lean: `det_mem_maximalIdeal_pow_of_rank`
states it. §0.3 is the general form of the bound and stands on its own: the sections below use only its
local case, through Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det` in §1.1 (a).

Route. If `r = N` (in particular if `N = 0`), then `𝔪^(N − r) = 𝔪^0 = R` and there is nothing to prove;
so let `N − r ≥ 1`. Mathlib's `Matrix.exists_rank_normal_form` gives invertible `Ȳ`, `Z̄` over `κ` and a
permutation `e` with `Ȳ · M̄ · Z̄` the block matrix with `1_r` in the corner and zeros elsewhere, read through
`e`. Lift `Z̄` entrywise to `Z` over `R`; `det Z` reduces to `det Z̄ ≠ 0`. The `N − r` columns of `M · Z`
indexed by the zero block reduce to `0` modulo `𝔪`, so Tau Ceti's `Matrix.det_mem_prod_col_ideals` (with the
ideal `𝔪` on those columns and `R` on the others) gives `det M · det Z ∈ 𝔪^(N − r)`. As `N − r ≥ 1`, the ring
`R/𝔪^(N − r)` is nonzero and local with maximal ideal `𝔪/𝔪^(N − r)` (a prime ideal containing `𝔪^(N − r)`
contains `𝔪`), so the image of `det Z` is a unit there and `det M ∈ 𝔪^(N − r)`. Status: T1.

*Needs:* nothing beyond the libraries: Mathlib `Matrix.exists_rank_normal_form`, `Matrix.rank`,
`Matrix.det`; Tau Ceti `Matrix.det_mem_prod_col_ideals`.

**Checks.**

- `N = 0`: `det M = 1 ∈ 𝔪^0 = R`. Full rank, `r = N`: for `M = [1]` over `ℤ` with `𝔪 = 2ℤ`,
  `det M = 1 ∈ 𝔪^0 = ℤ`, while `ℤ/𝔪^0` is the zero ring, which is not local; so the route treats `r = N`
  before it passes to the quotient. For `R` a field (`𝔪 = 0`), the statement says that a singular matrix has
  determinant `0` and says nothing for an invertible one.
- *The exponent is sharp.* Over `ℤ_p` with `𝔪 = pℤ_p`, `diag(1, …, 1, p)` has `r = N − 1` and determinant
  `p ∉ p²ℤ_p`; `diag(p, p)` has `r = 0` and determinant `p² ∈ 𝔪²`.
- *Locality is not needed.* Over `ℤ` with `𝔪 = 2ℤ`, `M = [[2, 1], [2, 3]]` reduces to a matrix of rank `1`
  and `det M = 4 ∈ 2ℤ`; the lifted factor `Z` is invertible only modulo `𝔪^(N − r)`, which is all the route
  uses.

### 0.4 Recognition of a polynomial over a ring with a Frobenius-like endomorphism

Let `R` be a nonzero commutative ring in which every nonzero integer is a non-zero-divisor, `ι : ℤ_p → R` a
ring map and `s` a ring endomorphism of `R` whose fixed elements all lie in `ι(ℤ_p)`. Let `P ∈ R[X]` be
monic with `s(P) = P` (coefficientwise) and `Q ∈ ℚ[X]` monic of the same degree, such that for every
`F ∈ ℤ[X]` with `Res(Q, F) ≠ 0` the rational number `Res(Q, F)` is an integer `n` and `n` divides
`Res(P, F)` in `R`. Then the coefficients of `Q` lie in `ℚ ∩ ℤ_p` and `P = ι(Q)`: some `Q₀ ∈ ℤ_p[X]` has image
`Q` in `ℚ_p[X]` and image `P` under `ι`. In particular `j(P) = Q` in `S[X]` for every ring map `j` from `R`
to a commutative `ℚ`-algebra `S`. The map `ι` is injective (its kernel is an ideal of `ℤ_p` containing no
power of `p`); neither `s` nor `j` need be injective, and `R` need not be a domain. Lean:
`eq_map_of_resultant_tests_of_fixed` states it.

Route. The coefficients of `P` are fixed by `s`, so `P = ι(P₀)` with `P₀ ∈ ℤ_p[X]` monic of the same degree.
Let `F ∈ ℤ[X]` with `Res(Q, F) = n ≠ 0`. The maps `ℤ → R` (a nonzero integer is a non-zero-divisor of the
nonzero ring `R`, so it is not `0`) and `ι` are injective, so `F` and its images in `ℤ_p[X]` and `R[X]` have
the same natural degree, also when `F = 0` (possible only for `P = Q = 1`, where `Res(Q, 0) = 1`); hence
`Res(P, F) = ι(Res(P₀, F))` at these degrees (Mathlib `Polynomial.resultant_map_map`). `Res(P, F)` is a
polynomial with integer coefficients in the coefficients of `P` and `F`, so `s` fixes it; writing
`Res(P, F) = n·y`, `n·(s(y) − y) = 0`, so `s(y) = y`, `y = ι(z)`, and `Res(P₀, F) = n·z` by injectivity of
`ι`. Hence `|Res(P₀, F)|_p ≤ |n|_p = |Res(Q, F)|_p` for every such `F`, and the one-sided recognition of
AbelianSchemesAndArithmeticModuli §A6.44 gives `P₀ = Q` in `ℚ_p[X]`. Last, `j ∘ ι` agrees on `ℚ ∩ ℤ_p`, a
localisation of `ℤ`, with the only ring map from it to `S`. Status: T1, given
AbelianSchemesAndArithmeticModuli §A6.44. The two-sided integer-test form, for monic polynomials over `ℤ_p`
with equal valuations of both resultants at every monic test in `ℤ[X]` at which both are nonzero, is
AbelianSchemesAndArithmeticModuliPartII §F2.3 (Tau Ceti's
`Polynomial.Monic.eq_of_forall_valuation_resultant_eq`); the route needs the one-sided form, since it knows
only that `Res(Q, F)` divides.

*Needs:* AbelianSchemesAndArithmeticModuli §A6.44; Mathlib `Polynomial.resultant`,
`Polynomial.resultant_map_map`, `Polynomial.lifts`, `PadicInt`, `Padic`.

**Checks.**

- Degree `0`: `P = Q = 1`, and every test, `F = 0` included, has `Res(Q, F) = Res(P, F) = 1` (at the degrees
  `0` and `0`, `Res(1, 0) = 0^0 = 1`); so the zero test enters the hypothesis, and the route does not assume
  that the leading coefficient of a test is nonzero.
- *The divisibility is needed.* `R = ℤ_p`, `s = id`, `P = X − 1`, `Q = X`: `F = X + p` has `Res(Q, F) = F(0) = p`
  and `Res(P, F) = F(1) = 1 + p`, not divisible by `p`, as `P ≠ Q` requires.
- *Integrality is forced.* For `Q = X − 1/p`, the test `F = X` gives `Res(Q, F) = 1/p`, not an integer, so no
  `P` satisfies the hypothesis.
- *A ring that is not a domain.* `R = W(κ) × W(κ)` for a field `κ` of characteristic `p`, `ι` diagonal and
  `s(x, y) = (F(y), x)`, `F` the Witt vector Frobenius: nonzero integers are non-zero-divisors (`W(κ)` is a
  domain of characteristic `0`, Mathlib `WittVector.instIsDomain`), the fixed elements are the pairs
  `(x, x)` with `F(x) = x`, that is the diagonal image of `ℤ_p` (FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §R07.2.18), and `s` is not surjective when `κ` is imperfect. The formal library's form of the lemma, for a
  domain `R` of characteristic `0` with `s`, `ι`, `j` injective, does not apply to it.

### Examples

- For `R = W(𝔽_(p^d))`, `ι` the `p`-adic constants and `s = σ_W`, §0.4 is the form in which §2.2 uses it;
  the hypothesis "`s(P) = P`" is then the invariance that the proof of
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19 derives from its conjugation hypothesis.

### Dependencies

§0.3 needs only Mathlib and Tau Ceti. §0.4 needs AbelianSchemesAndArithmeticModuli §A6.44.

## Layer 1: Degrees of isogenies against determinants on the crystal

### 1.1 The degree of an isogeny divides the determinant of its matrix

(a) *Determinants over a lift of a field.* Let `π : R → k` be a reduction at `p` onto a field `k` that is a
local homomorphism, and `M` an `N × N` matrix over `R`. Then `p^(dim_k ker(M mod π))` divides `det M`.
The field `k` has characteristic `p`, since `π(p) = 0`; and if `0 < n ≤ p^d` for natural numbers `n`, `d`,
then `n` divides `p^d` in `R`. The first claim is Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det` with
`ϖ = p`: an element `x` of `R` is a unit exactly when `π(x) ≠ 0` (`π` is local and `k` a field), so `R` is local with
maximal ideal `ker π = pR`, and `π` identifies `k` with its residue field and `M mod π` with the reduction
of `M` modulo that ideal. (§0.3 is the form of that bound over a maximal ideal of any commutative ring.)
Route of the second claim: write `n = p^a·b` with `p ∤ b`; `π(b) ≠ 0`, so `b` is a unit of `R` (`π` is
local), and `p^a ≤ n ≤ p^d` gives `a ≤ d`; hence `p^d = n · b⁻¹ · p^(d−a)`. Status: T1.

(b) *Isogenies whose kernel is killed by Frobenius.* Let `k` be a field of characteristic `p`, `A`, `B`
groups over `k` and `f : A → B` an isogeny such that for every ring `T` of characteristic `p`, every point
`s` of `Spec k` with values in `T` and every `x ∈ A(s)` with `f(x) = 0`, the image of `x` under the
`p`-power map of `T` is `0`. Then `deg f = p^(dim_k ker Tan f)`. In particular
`deg f ≤ p^(dim_k ker Tan f)`, the form the formal library proves for `k` finite and the tangent space of
`A` finite over `k`, and the only form (d)–(f) use. For abelian varieties `A`, `B`, the case (d) uses, Lean:
`isogeny_degree_eq_pow_of_frobenius_kills_kernel` states the equality, with Tau Ceti's isogenies and tangent
map at the identity of abelian varieties, the degree the rank of `f` at the origin of `B`, and the
hypothesis on the kernel quantified over schemes on which `p` vanishes, which is equivalent, the condition
being local on `T`. The general form is not stated in Lean: the pins have no tangent map at the identity,
linear over `k`, for a homomorphism of commutative group schemes over `k`. Route. Let `Λ` be the coordinate
ring of the kernel of `f` (CrystalsAndSyntomicWindows §3.4 (b)): a finite `k`-algebra with `dim_k Λ = deg f`
and a point `x ∈ A(Λ)` with `f(x) = 0` such that every `y ∈ A(T)` with `f(y) = 0`, `T` a `k`-algebra, is the
image of `x` under exactly one `k`-algebra map `Λ → T`. Let `ι : Λ → k` be the map for `y = 0` and
`𝔪 = ker ι`. So `N = Spec Λ` is the kernel of `f`, a finite group scheme over `k` of order `deg f`, with
counit `ι` and with comultiplication the map for the sum of the two pullbacks of `x` to `Λ ⊗_k Λ`. (1) The
hypothesis at `T = Λ` says that the `p`-power map of `Λ` sends `x` to `0`; so does the composite of `ι`, the
`p`-power map of `k` and `k → Λ`, since `ι` sends `x` to `0`. Both are `k`-algebra maps `Λ → Λ` for the
structure through the `p`-power map of `k` on the target and send `x` to the same point, so by the
uniqueness in the universal property they are equal: `a^p = ι(a)^p` for all `a ∈ Λ`, that is, the Frobenius
of `N` is trivial. (2) By the universal property the points of `N` with values in a `k`-algebra `T` are the
points of `A` with values in `T` that `f` kills; so the tangent space `Lie N`, the kernel of
`N(k[ε]) → N(k)` with `c ∈ k` acting through `ε ↦ cε`, is `ker Tan f` (AbelianDualityAndLifting §1.1 (g)).
(3) FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 gives `dim_k Λ = p^(dim_k Lie N)`, so
`deg f = p^(dim_k ker Tan f)`. Status: T1, given FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45.

(c) *Kernels killed by `p` on points over a perfect field.* Let `K` be a perfect field of characteristic
`p`, `k` a field, `s : k → K`, and `f : A → B` a homomorphism of groups over `k` with universal vector
extensions `U`, `U′` of ranks `n`, `m`, such that every element of the kernel of `f` on `A(s)` is killed by
`p`. Then that kernel has at most `p^(dim_k ker f_vec)` elements (Mathlib's cardinality, `0` for an infinite
set; the route shows it is finite). Given (AS); only the injectivity of `ṽ` is used. Route. (1)
`dim_k ker f_vec = dim_K ker(f_vec ⊗ K)`: the matrix over `K` is the image under `s` of the matrix over `k`
(CrystalsAndSyntomicWindows §2.3 (e)), and the rank of a matrix over a field does not change under a field
homomorphism (Tau Ceti `Matrix.rank_map`). (2) For `x` in the kernel choose `x̃ ∈ E(K)` over `x` (`E → A` is
onto on points with values in a field); `p·x̃` lies over `p·x = 0`, so `p·x̃ = i(y)` for one `y ∈ Kⁿ`, which
does not depend on the choice of `x̃` because `p = 0` on the vector group. As `f̃(x̃)` lies over `f(x) = 0`,
`f̃(x̃) = i′(w)` and `i′(f_vec(y)) = f̃(p·x̃) = i′(p·w) = 0`; so `y ∈ ker(f_vec ⊗ K)`. (3) `x ↦ y` is injective:
`p·x̃ = ṽ(A(Frob)(x))` (CrystalsAndSyntomicWindows §2.3 (i)), `ṽ` is injective by (AS), and `A(Frob)` is
injective on `A(K)`, a point with values in a field being determined by its image along a field
homomorphism. (4) `pc` is additive with `pc(i(v)) = v^(p) − M·v`, `M` the matrix of
CrystalsAndSyntomicWindows §2.3 (h); so `0 = p·pc(x̃) = pc(p·x̃) = pc(i(y)) = y^(p) − M·y`, that is
`y = σ(M·y)` coordinatewise, `σ` the inverse of the `p`-power map of `K`: `y` is fixed by the `σ`-semilinear
map `Φ(y) = σ(M·y)` of `Kⁿ`. (5) Let `b` be a subset of the vectors `y` obtained that is a basis of their
`K`-span. For `y = Σ_(z ∈ b) c_z·z`, `Φ(y) = Σ σ(c_z)·z = y` gives `σ(c_z) = c_z`, so `c_z^p = c_z` and `c_z`
is one of the `p` elements of `𝔽_p`. As `y ↦ (c_z)` is injective, the kernel has at most
`p^(#b) ≤ p^(dim_K ker(f_vec ⊗ K)) = p^(dim_k ker f_vec)` elements. Status: T1.

(d) *A small factor of an isogeny of degree divisible by `p`.* Given (Isog), let `k` be a finite field of
characteristic `p`, `A`, `B` abelian varieties over `k`, `f : A → B` an isogeny with `p ∣ deg f`, and `Ω` an
algebraically closed field with a ring map `s : k → Ω`. Then `f = r ∘ q` with `D` an abelian variety,
`q : A → D` and `r : D → B` isogenies, `deg q > 1`, and either `deg q ≤ p^(dim ker Tan q)`, or the kernel of
`q` on `A(Ω)` has exactly `deg q` elements, all killed by `p`. Route, in the formal library's order. `f` is
étale exactly when `Tan f` is injective (the dimensions being equal). If `f` is étale, `q` is the image of
`(f, p·1) : A → B × A` (Isog, image) and `r` the restriction of the first projection; `q` is étale, its
kernel on `A(Ω)` is `ker f(Ω) ∩ A[p](Ω)` and has `deg q` elements; if `deg q = 1`, `q` is an isomorphism, while
`#ker f(Ω) = deg f` is divisible by `p` and Cauchy's theorem (Mathlib `exists_prime_orderOf_dvd_card`)
gives a point of order `p` in `ker f(Ω) ∩ A[p](Ω)`, a contradiction. Otherwise `q` is the image of
`(f, Fr)`, `Fr` the relative Frobenius (CrystalsAndSyntomicWindows §2.3 (b)); its kernel is killed by
Frobenius, so (b) gives `deg q ≤ p^(dim ker Tan q)`; `deg q = 1` would make `Tan f` injective, a tangent
vector killed by `Tan f` being a point with values in `k[ε]` killed by `f` and by Frobenius, hence by the
isomorphism `q`. Three facts enter. (i) For an isogeny of abelian varieties, `f` is étale exactly when its
tangent map at the identity is bijective, equivalently injective: the differentials of a group are pulled
back from the identity (SchemeAndStackFoundations §3.8; the isomorphism there is built from translations,
which a homomorphism respects), a group over a field is faithfully flat over it, the map of tangent modules
at a point with values in a nonzero ring is the base change of the one at the identity
(CrystalsAndSyntomicWindows §2.3 (g)), one direction is the ingredient of CrystalsAndSyntomicWindows
§3.4 (a), and a morphism of smooth schemes is étale exactly when it induces an isomorphism on differentials
(SchemeAndStackFoundations §4.1, étale exactly when formally étale, with Tau Ceti
`TauCeti.formallyEtale_iff_bijective_mapBaseChange` on affine opens: for `T` formally smooth over `R` in a
tower `R → S → T`, `T` is formally étale over `S` exactly when `T ⊗_S Ω_(S/R) → Ω_(T/R)` is bijective).
(ii) An étale isogeny `f` has exactly `deg f` points in its kernel over `Ω`: the kernel is finite locally free
of rank `deg f` (AbelianSchemesAndArithmeticModuli §A3.1) and étale, so its algebra over `Ω` is a product of
`deg f` copies of `Ω`. (iii) An isogeny of abelian varieties of degree `1` is an isomorphism, being a torsor
under its kernel (AbelianSchemesAndArithmeticModuli §A3.1). Status: T2.

(e) *Degree divides determinant.* Let `k` be a finite field of characteristic `p`, `π : R → k` a local
homomorphism, `m` a model over `π` of a universal vector extension `U` of an abelian variety `A` over `k`,
and `c` a comparison at the single reduction `π` for any family of packages. Given (Isog) and (AS), and
that every abelian variety over `k` has a universal vector extension with a model over `π`, the map
`ρ_m : End A → M_Idx(R)`, `f ↦ c(o, o)(f)`, is a ring homomorphism (additivity of `c`, (C1), (C2)), and for
every isogeny `f ∈ End A`, `deg f` divides `det ρ_m(f)` in `R`. More generally, for an isogeny `f : A → B`
of abelian varieties with models `m`, `n` over `π` and bijections of a common index set with their index
sets, `deg f` divides the determinant of the reindexed matrix `c(o_m, o_n)(f)`; this is the form the
induction proves. Route. `#Idx = 2 dim A` (CrystalsAndSyntomicWindows §2.3 (f)). *Kernel comparison:* for
`f : A → B` with `dim A = dim B` and `M = c(o_m, o_n)(f)`, both `dim ker Tan f` and `dim ker f_vec` are at
most `dim_k ker(M mod π)`. Indeed, with `Θ` the tangent map of `f̃`, (C3) says that the coordinate
isomorphisms carry `ker Θ` into `ker(M mod π)`; the vector inclusion is injective
(CrystalsAndSyntomicWindows §2.3 (g)) and intertwines `f_vec` with `Θ` (CrystalsAndSyntomicWindowsPartIII
§3.3 (d)), so `dim ker f_vec ≤ dim ker Θ`; the projections of tangent spaces of the universal vector
extensions onto those of `A`, `B` are onto (CrystalsAndSyntomicWindows §2.3 (g)) and intertwine `Θ` with
`Tan f` (CrystalsAndSyntomicWindowsPartIII §3.3 (d)), and the tangent spaces of `E_A`, `E_B`, respectively
`A`, `B`, have equal dimensions `2 dim A`, respectively `dim A` (CrystalsAndSyntomicWindows §2.3 (f)), so
the induced map from the cokernel of `Θ` onto that of `Tan f` is onto and `dim ker Tan f ≤ dim ker Θ`.
*Induction on `deg f`*, for all abelian varieties at once. If `p ∤ deg f`, `deg f` is a unit of `R` (`π`
local, `k` of characteristic `p`). If `p ∣ deg f`, take (d) with `Ω` an algebraic closure: `f = r ∘ q`;
choose a model of `D` over `π` and reindex by a bijection of index sets (all have `2 dim A` elements); by
(C2) the matrix of `f` is that of `r` times that of `q`, and `deg f = deg q · deg r` (Isog, degree of a
composite). As `deg q > 1`, `deg r < deg f`, and the induction gives `deg r ∣ det`. For `q`, let `e` be the
dimension of the kernel of its matrix modulo `π`. In the first case of (d), `deg q ≤ p^(dim ker Tan q) ≤ p^e`;
in the second, `deg q = #ker ≤ p^(dim ker q_vec) ≤ p^e` by (c), `Ω` being perfect. So `deg q ∣ p^e` by (a),
second claim, and `p^e ∣ det` by (a), first claim. The products divide. Status: T1, from (a)–(d), the
tangent facts of CrystalsAndSyntomicWindowsPartIII §3.3 (d) and (C1)–(C3).

(f) *Over every field of characteristic `p`.* The statements (d) and (e) hold with "`k` a finite field of
characteristic `p`" replaced by "`k` a field of characteristic `p`", with the same routes: (b) and (c) hold
over every field, the étale case of (d) counts points over `Ω`, and (e) uses only that `π` is local with
residue characteristic `p`. The formal library's proof of the inequality of (b) counts additive derivations
and so needs `k` finite; the route of (b) above does not. (d) and (e) are the case `k` finite. Status: T2
for the form of (d), T1 for the form of (e) given it.

*Needs:* CrystalsAndSyntomicWindowsPartIII §3.3; CrystalsAndSyntomicWindowsPartIV §3.4;
AbelianDualityAndLifting §§1.1 and 2.3; the sections of CrystalsAndSyntomicWindows and
AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this section;
AbelianSchemesAndArithmeticModuli §A3.1; SchemeAndStackFoundations §§3.8 and 4.1;
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45; Mathlib `Matrix.rank`, `Matrix.det`,
`exists_prime_orderOf_dvd_card`, `AlgebraicGeometry.Scheme.Hom.finrank`; Tau Ceti
`Matrix.pow_finrank_residueKer_dvd_det`, `Matrix.rank_map`,
`TauCeti.formallyEtale_iff_bijective_mapBaseChange`, `TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny`,
`TauCeti.AlgebraicGeometry.AbelianVariety.tangentSpaceMap`, `AlgebraicGeometry.Scheme.frobenius`.

**Checks.**

- *(a), locality.* For `p = 2`, `n = 3`, `d = 2`: `3 ∣ 4` in `ℤ_(2)`, where `3` is a unit, but not in `ℤ`, where
  `π : ℤ → 𝔽_2` is a reduction at `2` that is not local; the second claim needs locality. `n ≤ p^d` is
  needed: `8 ∤ 4` in `ℤ_(2)`.
- *(b), degenerate and sharp cases.* For `f = id`, `deg f = 1 = p^0`. For the relative Frobenius
  `Fr : E → E^(p)` of an elliptic curve, the kernel is killed by Frobenius, `Tan Fr = 0` and `deg Fr = p = p^1`.
- *(b), the Frobenius hypothesis is needed.* `[p]` on an elliptic curve in characteristic `p` has `Tan [p] = 0`,
  so `p^(dim ker Tan [p]) = p`, but `deg [p] = p²`. Its kernel is not killed by Frobenius: for `E` ordinary its
  coordinate ring has an idempotent `e ≠ 0` vanishing at the identity, the complement of the identity
  component (over an algebraic closure the kernel contains the constant group `ℤ/p`), and
  `e^p = e ≠ 0 = ι(e)^p`; for `E` supersingular its coordinate ring is `k[u]/(u^(p²))`, local with
  one-dimensional cotangent space, and `u^p ≠ 0`.
- *(b), the characteristic is needed.* Over a field of characteristic `0` no ring of characteristic `p`
  receives a ring map from `k`, so the hypothesis holds vacuously, while `[2]` on an elliptic curve over `ℚ`
  has degree `4` and injective tangent map.
- *(c), the bound is attained and the hypothesis is needed.* For an ordinary elliptic curve `E` over `𝔽_p`,
  `K = 𝔽̄_p` and `f = [p]`, the kernel on `E(K)` is `ℤ/p`, killed by `p`, and `f_vec` is multiplication by
  `p`, which is `0` on `k¹`: the bound `p^1` is attained. For `f = [p²]` the kernel `ℤ/p²` has `p²` elements
  and is not killed by `p`, while `p^(dim ker f_vec) = p`.
- *(d), the two cases.* For `E` ordinary over `𝔽_p` and `f = [p]` (not étale), `q` is the image of `([p], Fr)`,
  with kernel `ker Fr`, of degree `p ≤ p^(dim ker Tan q) = p`, and `r` is the Verschiebung of `E`. For the
  Verschiebung `f = Ver : E^(p) → E` (étale, of degree `p`), `q` is the image of `(Ver, p·1)`, with kernel
  `ker Ver`, which has `p` points over `Ω`, all killed by `p`, and `r` is an isomorphism.
- *(e), multiplication maps.* `ρ_m([n]) = n · 1` by additivity and (C1), so `det ρ_m([n]) = n^(2g) = deg [n]`
  (`g = dim A`), `p` included. For `dim A = 0`, `Idx` is empty, `det = 1` and every endomorphism has degree
  `1`. The zero endomorphism of an abelian variety of positive dimension is not an isogeny and is excluded.

### Examples

- For an elliptic curve `E` over `𝔽_q`, `q = p^e`, with a model over `π_W : W(𝔽_q) → 𝔽_q` and the
  `q`-Frobenius endomorphism `π_E` (degree `q`), (e) gives `q ∣ det ρ_m(π_E)` and `q ∣ det ρ_m(π̂_E)`, `π̂_E`
  the dual, and `det ρ_m([n]) = n²`.
- For the Verschiebung of fibres, (C4) gives the matrix `P · E`, whose determinant is a unit times
  `p^(dim A)`; the degree of the Verschiebung is `p^(dim A)` (AbelianDualityAndLifting §3.5 (c)), and it
  divides that determinant, `det(P · E) = det P · p^(dim A)` with `P` invertible, in agreement with the
  divisibility of (e).

### Dependencies

§1.1 (a) needs Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` and AbelianDualityAndLiftingPartII
§1.1 (b). §1.1 (b) needs CrystalsAndSyntomicWindows §3.4 (b), AbelianDualityAndLifting §§1.1 (g) and 2.3
and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45. §1.1 (c) needs CrystalsAndSyntomicWindows
§§2.3 (e), 2.3 (h), 2.3 (i) and 3.4, AbelianDualityAndLiftingPartII §1.2 (c) and Tau Ceti `Matrix.rank_map`.
§1.1 (d) needs §1.1 (b), CrystalsAndSyntomicWindows §§2.3 (b), 2.3 (g) and 3.4 (a), AbelianDualityAndLifting
§2.3, AbelianSchemesAndArithmeticModuli §A3.1 and SchemeAndStackFoundations §§3.8 and 4.1. §1.1 (e) needs
§1.1 (a)–(d), CrystalsAndSyntomicWindows §§2.3 (e), 2.3 (f) and 2.3 (g), CrystalsAndSyntomicWindowsPartIII
§3.3 (d), CrystalsAndSyntomicWindowsPartIV §3.4 (g), AbelianDualityAndLifting §2.3 and
AbelianDualityAndLiftingPartII §§1.1 (b), 1.2 (c) and 3.5 (e). §1.1 (f) needs what (d) and (e) need. The
second Example uses AbelianDualityAndLifting §3.5 (c) and CrystalsAndSyntomicWindowsPartIV §3.4 (e).

## Layer 2: Frobenius traces from matrix realisations and the crystalline trace identity

### 2.2 The resultant criterion and the trace

(a) *Determinants of polynomials in a matrix realisation.* For a ring `Λ`, a commutative ring `R`, a ring
homomorphism `ρ : Λ → M_N(R)`, `x ∈ Λ` and `F ∈ ℤ[X]` with image `F_R ∈ R[X]`:
`det ρ(F(x)) = Res(χ, F_R)`, `χ` the characteristic polynomial of `ρ(x)`, with Mathlib's
`Polynomial.resultant` at the degrees `N` and `m` for any `m` at least the degree of `F_R` (by default that
degree), `χ` in the first place; for monic `χ` with roots `λ_i` in an extension field this is
`∏_i F_R(λ_i)`, with no sign. This is Tau Ceti's `Matrix.det_aeval_eq_resultant` applied to `ρ(x)`, since
`ρ(F(x)) = F_R(ρ(x))` (Mathlib `Polynomial.aeval_algHom_apply` for the `ℤ`-algebra map underlying `ρ`); the
product form is Mathlib's `Polynomial.resultant_eq_prod_eval` and, for determinants over an algebraically
closed field, the second lemma of AbelianSchemesAndArithmeticModuli §A6.9. The same holds for an
endomorphism of a finite free module, in a basis.

(b) *The resultant criterion, in the formal library's form.* Given (FP), (Det) and (Isog), let `R` be a
domain of characteristic `0`, `S` a field of characteristic `0` with an injective `j : R → S`,
`ι : ℤ_p → R` injective and `s : R → R` an injective ring endomorphism whose fixed elements lie in
`ι(ℤ_p)`; `G` an abelian variety over a finite field `k` with `q` elements (`p` need not be the
characteristic of `k`); `I` a finite set with `#I = 2 dim G`; `ρ : End G → M_I(R)` a ring homomorphism with
`deg f ∣ det ρ(f)` for every isogeny `f`; `v ∈ End G` such that for every algebraically closed `Ω`, ring map
`u : k → Ω`, ring endomorphism `τ` of `Ω` with `τ(x)^q = x` for all `x`, and `x ∈ G(Ω)`, `v(x) = q · τ_*(x)`;
and the characteristic polynomial of `ρ(v)` fixed by `s`. Then `q · tr G = j(trace ρ(v))` in `S`. It is the
case of (f) below in which `R` is a domain of characteristic `0` and `S` a field; (f) holds the route.
Status: T1, from (f).

(c) *The trace at a Witt-vector point of a model.* A homomorphism `v : A_(r′) → A_r` of fibres
(`r, r′ : S → k`) satisfies the *Verschiebung condition of exponent `q`* if for every field `Ω`, ring map
`u : k → Ω` and `x ∈ A(u ∘ r)` there are `φ : Ω → Ω` with `φ(z) = z^q` and `y ∈ A(u ∘ r′)` with `y = φ_*(x)`
and `v(y) = q·x`. Given the six inputs, let `k` be a finite field of characteristic `p`, `W = W(k)`, `A` a
group over a ring `S` with universal vector extension `U` and a model `m` over some `ρ`, `c` a comparison at
`π_W` for any family of packages, `x` a point of `m` at `π_W`, and `v ∈ End(A_(x.r))` with the Verschiebung
condition of exponent `#k` and with the characteristic polynomial of `c(x, x)(v)` fixed by `σ_W`. Then
`#k · tr(A_(x.r)) = trace c(x, x)(v)` in the fraction field of `W`. Route. Every abelian variety over `k` has
a universal vector extension with a model over `π_W` by (UV) and (Mod): `W` is weakly complete, `p` is a
non-zero-divisor on it and `π_W` is a reduction at `p` (CrystalsAndSyntomicWindows §§1.1 (e) and 1.1 (f)), and `W` is
dagger-finite, a weakly complete ring with a reduction onto a finite ring being so
(AbelianDualityAndLiftingPartII §1.1 (a)). The fibre `G = A_(x.r)` is an abelian variety; take a model `n` of
`G` over `π_W` and its identity point `o`, and the identification `a` of `G` with the fibre. Then
`B = c(o, x)(v ∘ a)` and `D = c(x, o)(a⁻¹)` satisfy `B·D = c(x, x)(v)` and `D·B = ρ_n(a⁻¹ ∘ v ∘ a)` by (C2);
their traces agree (Mathlib `Matrix.trace_mul_comm`), and `X^(#I)·χ(BD) = X^(#J)·χ(DB)`, `I` the index set of
`n` and `J` that of `m` (Mathlib `Matrix.charpoly_mul_comm'`), carries the `σ_W`-invariance from `χ(BD)` to
`χ(DB)`, `X^(#J)` being a non-zero-divisor. The map `ι : ℤ_p ≅ W(𝔽_p) → W` is injective and its image is
the set of `σ_W`-fixed Witt vectors (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18; Tau Ceti
`TauCeti.WittVector.padicConstants`, `TauCeti.WittVector.padicConstants_injective`,
`TauCeti.WittVector.frobenius_eq_self_iff`); `σ_W` is injective (`k` is perfect,
`WittVector.frobeniusEquiv`); `W` is a domain of characteristic `0`; `π_W` is a local homomorphism (`W` is
local and `π_W` onto), as §1.1 (e) requires. The Verschiebung condition gives the hypothesis on `v` in (b):
for `τ` with `τ(z)^q = z` apply it to `τ_*x`; then `φ ∘ τ = id`. Apply (b) with `R = W`, `s = σ_W`,
`S = Frac W`, `ρ = ρ_n` and the divisibility of §1.1 (e). Status: T1, from (b) and §1.1 (e).

(d) *Ordered products at Teichmüller lifts.* For a square matrix `V` over `GW`, a finite field `k` of
characteristic `p`, `a ∈ k^×` and `d ≥ 0`, let `O(V, d, a) = e_a(V) · e_(a^p)(V) ⋯ e_(a^(p^(d−1)))(V)`, in this
order, over `W = W(k)`, with `O(V, 0, a) = 1`. For the `σ_W`-semilinear map `Ψ(y) = e_a(V) · σ_W(y)` on column
vectors over `W`, `Ψ^d(y) = O(V, d, a) · σ_W^d(y)`, because `σ_W^i(e_a(V)) = e_(a^(p^i))(V)`; so when `#k = p^d`,
`O(V, d, a)` is the matrix of the `W`-linear map `Ψ^d`. Prove:

- *recursion:* `O(V, n+1, a) = e_a(V) · σ_W(O(V, n, a)) = O(V, n, a) · e_(a^(p^n))(V)`;
- *invariance:* if `a^(p^n) = a`, the characteristic polynomial of `O(V, n, a)` is fixed by `σ_W`;
- *twisted conjugation:* if `a^(p^d) = a` and `U` is an invertible square matrix over `GW`, then
  `O(U · V · σGW(U)⁻¹, d, a) = e_a(U) · O(V, d, a) · e_a(U)⁻¹`; so the trace and the characteristic polynomial of
  `O(V, d, a)` do not change when `V` is replaced by `U · V · σGW(U)⁻¹`;
- *the first matrix:* for a model `m` over `rGW` of a universal vector extension of a group `A` over `𝔾`, any
  family of packages with a comparison `c` at `π_W`, and `a ∈ k^×`,
  `c(t_(a^p), t_a)(Ver) = e_a(V_m)`, `Ver : A_(ev_(a^p)) → A_(ev_a)` the Verschiebung of fibres;
- *composites of Verschiebung:* for `a^(p^n) = b` there is `v : A_(ev_b) → A_(ev_a)` with the Verschiebung
  condition of exponent `p^n` and `c(t_b, t_a)(v) = O(V_m, n, a)`.

Route. The recursion: `e_(a^(p^i)) = σ_W ∘ e_(a^(p^(i−1)))` (CrystalsAndSyntomicWindows §1.1 (e)). Invariance:
`σ_W(O(n+1)) = σ_W(O(n)) · e_(a^(p^(n+1)))(V) = σ_W(O(n)) · e_a(V)` while `O(n+1) = e_a(V) · σ_W(O(n))`, and
`χ(XY) = χ(YX)` (Mathlib `Matrix.charpoly_mul_comm`); `σ_W` commutes with `χ` (Mathlib `Matrix.charpoly_map`).
When `e_a(V)` is invertible over `W[1/p]`, the two equalities give `T = B · σ_W(T) · B⁻¹` for `T = O(n+1)` and
`B = e_a(V)`, the hypothesis of Tau Ceti's `TauCeti.WittVector.exists_padic_charpoly`
(FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19), which then descends `χ(T)` to a monic polynomial over
`ℤ_p`; the argument here needs no inverse. Twisted conjugation: the `i`-th factor is
`e_(a^(p^i))(U) · e_(a^(p^i))(V) · e_(a^(p^(i+1)))(U)⁻¹`, as `e_c ∘ σGW = e_(c^p)`, and the product telescopes
to `e_a(U) · O(V, d, a) · e_(a^(p^d))(U)⁻¹`. The first matrix: (C4) at the good test ring `W` (weakly complete,
`p` a non-zero-divisor) with its Frobenius lift `σ_W` (`σ_W(x) ≡ x^p` modulo `p`; `σ_W ∘ e_a = e_(a^p)`,
`Frob ∘ ev_a = ev_(a^p)`) gives `V(e_a, σ_W) = P(e_a, σ_W) · E`, and the naturality of `P` along the map
`e_a : GW → W` of good test rings, which intertwines `σGW` and `σ_W`, gives `P(e_a, σ_W) = e_a(P(id, σGW))`,
so `V(e_a, σ_W) = e_a(V_m)`, `E` having integer entries (CrystalsAndSyntomicWindowsPartIV §3.4 (e)). Composites,
by induction on `n`: for `n = 0`, the identity and (C1); for `n + 1`, compose `v` with the Verschiebung
`g = Ver : A_(ev_(a_n^p)) → A_(ev_(a_n))`, `a_n = a^(p^n)`; given `x`, take `φ`, `y` for `v`, then
`y′ = Fr(y)` and `φ′ = Frob ∘ φ`; `g(Fr(y)) = p·y` (CrystalsAndSyntomicWindows §2.3 (b)) gives
`(v ∘ g)(y′) = p^(n+1)·x`, and by (C2) and the first matrix the matrix of `v ∘ g` is
`O(V_m, n, a) · e_(a_n)(V_m) = O(V_m, n+1, a)`. Status: T1, from the naturality law of
CrystalsAndSyntomicWindowsPartIV §3.4 (e) and (C1), (C2), (C4).

The product `O(V, d, a)` is the linear Frobenius of a `σ`-semilinear map over `W(𝔽_(p^d))`, its `d`-th power,
as in FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19 for a Dieudonné module, and the ordered product
`C(ã) C(ã^q) ⋯ C(ã^(q^(d−1)))` at the Teichmüller lift `ã` of a closed point of degree `d` in
KloostermanSheavesAndBesselIsocrystals §4.4, there for a Frobenius structure `C` over the lift `x ↦ x^q`, in
the column convention of its Conventions; here `q = p`, the lift is `σGW`, `V` is any square matrix and, as in
the Checks of that §4.4, all `d` factors are taken when `a` lies in a smaller field.

(e) *The crystalline trace identity.* Given the six inputs, for every crystal theory, every prime `p`, every
group `A` over `𝔾` with a universal vector extension `U` (so `A` is an abelian scheme), every model `m` of `U`
over `rGW`, and every finite field `k` of characteristic `p` with `#k = p^d`, in the fraction field of `W(k)`:
`p^d · Σ_(x ∈ 𝔾(k)) tr(A_x) = Σ_(a ∈ k^×) trace O(V_m, d, a)`, where the left side is `p^d` times the sum, over
the `p^d − 1` ring maps `ev_a : G_p → k`, of the rational traces `tr(A_(ev_a))`, and `V_m` is the Verschiebung
matrix of the theory's package of `m`. The order of the factors matters (Checks). Route. The `k`-points of
`𝔾` are the `ev_a`, `a ∈ k^×`. For each `a`, `a^(p^d) = a`; the theory gives a comparison `c` at `π_W` (`W` is a
good test ring, `π_W` a reduction at `p`); (d) with `n = d`, `b = a` gives `v` with the Verschiebung condition
of exponent `#k` and matrix `O(V_m, d, a)`, whose characteristic polynomial is fixed by `σ_W`; (c) gives
`#k · tr(A_(ev_a)) = trace O(V_m, d, a)`; sum over `a`. Status: T1, from (c) and (d). Proved in the
collection's Lean development: the closed term of the assembly file applies the formal library's instance to
the closed terms of the six inputs.

(f) *The criterion recovers the characteristic polynomial.* Given (FP), (Det) and (Isog), let `R` be a nonzero
commutative ring in which every nonzero integer is a non-zero-divisor, `ι : ℤ_p → R` a ring map, `s` a ring
endomorphism of `R` whose fixed elements lie in `ι(ℤ_p)`, `G` an abelian variety of dimension `g` over a finite
field `k` with `q` elements, `I` a finite set with `#I = 2g`, `ρ : End G → M_I(R)` a ring homomorphism with
`deg f ∣ det ρ(f)` for every isogeny `f`, and `v ∈ End G` as in (b), with the characteristic polynomial of
`ρ(v)` fixed by `s`. Then `b_G` has coefficients in `ℚ ∩ ℤ_p` and `χ(ρ(v)) = ι(b_G)`; so for every ring map `j`
from `R` to a commutative `ℚ`-algebra `S`, `j(χ(ρ(v))) = b_G`, `j(trace ρ(v)) = q · tr G` and
`j(det ρ(v)) = q^g`. Route. Take a prime `ℓ ∈ {2, 3}` nonzero in `k`, `Ω` an algebraic closure of `k` and `τ` the
inverse of the `q`-power automorphism of `Ω`, so that `τ(x)^q = x`; `τ` fixes the image of `k`. By (FP), `P_G` is
the characteristic polynomial of `τ_*` on `V_ℓ`; `v` acts there as `q·τ_*`, and the characteristic polynomial of
`q·y` is `q^(deg) · χ_y(X/q)`; so `b_G` is the characteristic polynomial of `V_ℓ(v)`, monic of degree
`dim V_ℓ = 2g = #I` by (Det). Let `F ∈ ℤ[X]` with `Res(b_G, F) ≠ 0` and `w = F(v)`. By (a) on `V_ℓ`,
`det V_ℓ(w) = Res(b_G, F) ≠ 0`, so `w` is surjective by (Det), an isogeny (Isog, surjectivity criterion), finite
and flat of constant rank `deg w` (Isog, rank), and `Res(b_G, F) = deg w` by (Det), a natural number; by
hypothesis and (a), `deg w ∣ det ρ(w) = Res(χ(ρ(v)), F)`. §0.4 with `P = χ(ρ(v))` and `Q = b_G` gives the first
claims. The trace is minus the next-to-leading coefficient (Mathlib `Matrix.trace_eq_neg_charpoly_coeff`), and
that coefficient of `b_G` is `q` times that of `P_G`; the determinant is `χ(0)` (`#I` even) and
`b_G(0) = q^(2g) · P_G(0) = q^g`. For `g = 0`, `I` is empty and both sides are `1`, traces `0`. Status: T1, from
§0.4 and the named inputs.

*Without the inputs.* The route uses (FP), (Det) and (Isog) only at `G` and its endomorphisms, and they
hold for every abelian variety over a finite field: the theorem for `G` is NeronModelsAndHeightsPartII
§1.6; the dimension `2g` of `V_ℓ`, the equality of `det V_ℓ(f)` with the degree of `f`, and the vanishing
of both off isogenies are AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10 and A6.11 (for `Ω`
algebraically closed over the finite field `k`, the `ℓ`-power torsion of `G(Ω)` is that of `G(k^sep)`, the
kernels of `ℓ^r` being finite étale), so `det V_ℓ(f) ≠ 0` makes `f` an isogeny, hence surjective; and
(Isog) is AbelianDualityAndLifting §2.3. So (f) holds with none of the three assumed, `P_G` being then the
only polynomial fitted to the counts of `G` (NeronModelsAndHeightsPartII §§1.1 (a) and 1.6). Lean:
`charpoly_eq_scaleRoots_of_degree_dvd_det` states this form, with any polynomial `P` fitted to the
counts of `G` in place of `P_G` (`IsFittedToCounts`, with the points `pointOver` and the transport
`transportHom` of NeronModelsAndHeightsPartII §1.1), `b_G` as Mathlib's `Polynomial.scaleRoots P q`, the
condition on `v` as `v ∘ x = [q] ∘ τ_*(x)` with `[q]` Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety.mulBy`
and `τ` fixing the image of `k` (which `τ(z)^q = z` forces), the degree as the rank of `f` at the origin,
and the polynomial and trace clauses. Status: T1, from (f) and the sections named.

(g) *Characteristic polynomials at Teichmüller points.* Under the hypotheses of (c), the characteristic
polynomial of `c(x, x)(v)` is the image of `b_(A_(x.r))` in `W[X]`, with `q = #k`. Under the hypotheses of (e),
for every `a ∈ k^×`, `χ(O(V_m, d, a))` is the image of `b_(A_(ev_a))` in `W(k)[X]`, with `q = p^d`; in particular
`det O(V_m, d, a) = p^(dg)`, `g` the relative dimension of `A`, and `trace O(V_m, d, a) = p^d · tr(A_(ev_a))`.
Route: the route of (c) with (f) in place of (b), applied with `R = W`, `s = σ_W`; `#I = #J = 2 dim A`, so
`X^(#I)·χ(BD) = X^(#J)·χ(DB)` gives `χ(BD) = χ(DB)`; then (d) with `n = d`, `b = a`, as in (e). Status: T1, from
(c), (d) and (f).

*Relation to Dieudonné theory and to the manuscript.* This roadmap does not identify the matrices `V_m` or
`ρ_n` with the Dieudonné module of a fibre; such an identification would set the comparison of
CrystalsAndSyntomicWindowsPartIV §3.4 (g) at `R = W(k)` against the contravariant Dieudonné module of
AbelianSchemesAndArithmeticModuliPartII §§F1.1 and F1.3 (variance, Frobenius, and the vector block against
the Hodge summand). The degree and the determinant on `V_ℓ` are AbelianSchemesAndArithmeticModuli §§A6.1,
A6.10 and A6.11, used here through (Det); the point counts over every finite extension through the roots
`α_i` of the polynomial of the Frobenius endomorphism are AbelianVarietiesOverFiniteFields §1.2 (for abelian
varieties; the roots of `P_G` are the `α_i⁻¹`), with the form for commutative groups in
NeronModelsAndHeightsPartII §1.1; the degree against the `p`-adic realisation is
AbelianSchemesAndArithmeticModuliPartII §§F1.1 and F1.3 over a perfect field, with slopes at
AbelianVarietiesOverFiniteFields §6.2. The route of (b) and (f) is the one §F1.3 describes (degree against
determinant, integer resultant tests, descent to `ℤ_p` by Frobenius invariance), with a divisibility where
§F1.1 has an equality of lengths; point counts enter only through (FP) and (Det). For crystalline and rigid
cohomology the corresponding statements are the agreement of crystalline and `ℓ`-adic Weil factors
(PadicDifferentialEquationsAndRigidCohomology §RD.7.7) and the rigid Lefschetz trace formula
(PadicDifferentialEquationsAndRigidCohomology §RD.6.23). The manuscript OAI26TCD has no counterpart of the
trace identity: it states that at good reduction `P_v(1)` counts the points of the reduced abelian variety
(§1.2), and its Lemma 13.12 states that the polynomial `N(t)` of its Definition 13.5 is independent of `ℓ` and
integral, with `det(1 − tF^f)` on the rational typical curves of its Definition 13.10 a product over the
reciprocal roots of slope below `1`, by a correspondence on a surface (§13.4.1); its (13.2) is a valuation of
`det V^f` on the typical curves of a formal group. The identity here is fibre by fibre, for abelian varieties
over finite fields, by degrees and resultants.

*Needs:* §0.4; §1.1; CrystalsAndSyntomicWindowsPartIV §3.4; AbelianDualityAndLifting §2.3; the sections
of CrystalsAndSyntomicWindows, AbelianDualityAndLiftingPartII and NeronModelsAndHeightsPartII that the
Dependencies of this layer list for this section; AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.9,
A6.10 and A6.11; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18; Tau Ceti `Matrix.det_aeval_eq_resultant`,
`TauCeti.WittVector.padicConstants`, `TauCeti.WittVector.padicConstants_injective`,
`TauCeti.WittVector.frobenius_eq_self_iff`, `TauCeti.Dagger.weakCompletion`,
`TauCeti.AlgebraicGeometry.AbelianVariety.End`, `TauCeti.AlgebraicGeometry.AbelianVariety.mulBy`; Mathlib
`Polynomial.scaleRoots`, `Polynomial.aroots`, `Polynomial.nextCoeff`, `Polynomial.resultant`,
`Polynomial.resultant_eq_prod_eval`, `Polynomial.aeval_algHom_apply`, `Matrix.charpoly_mul_comm'`,
`Matrix.charpoly_mul_comm`, `Matrix.charpoly_map`, `Matrix.trace_mul_comm`,
`Matrix.trace_eq_neg_charpoly_coeff`, `WittVector.frobenius`, `WittVector.frobeniusEquiv`,
`WittVector.teichmuller`.

**Checks.**

- *(a), a rotation.* For `Λ = ℤ[i]`, `ρ(i) = [[0, −1], [1, 0]]` over `ℤ` and `F = X`, `det ρ(i) = 1` and
  `Res(X² + 1, X) = i · (−i) = 1`, with no sign; for `F = X − 1`, `det(ρ(i) − 1) = 2 = (i − 1)(−i − 1)`.
- *(b), (f), an elliptic curve.* For `E : y² = x³ + x + 1` over `𝔽_5`, `b_E = X² + 3X + 5`, so (f) says that
  `χ(ρ(v)) = X² + 3X + 5`, `trace ρ(v) = −3 = 5 · tr E` and `det ρ(v) = 5`. The `5`-Frobenius endomorphism `π_E`
  does not satisfy the hypothesis on `v`: it acts on points as `φ_*`, not as `5·τ_* = 5·φ_*⁻¹`; the dual
  `π̂_E = −3 − π_E` does, as `π̂_E ∘ π_E = 5`.
- *(c), the Verschiebung condition singles out the dual of Frobenius.* For `E` as above and `r = r′`, `v = π̂_E`
  satisfies the condition of exponent `5` with `y = π_E(x)`; `v = π_E` would need `π_E² = 5`, while
  `π_E² = −3π_E − 5` and `π_E ∉ ℤ`.
- *(d), the order of the factors.* For `V = [[1, T], [T², 0]]` over `ℤ[T] ⊂ GW` and matrices `V(x)`, `V(y)`, `V(z)`
  at three values, `trace V(x)V(y)V(z) − trace V(z)V(y)V(x) = (y − x)(z − x)(z − y)`; at `x = [a]`, `y = [a^p]`,
  `z = [a^(p²)]` for `a ∈ 𝔽_(p³)` outside `𝔽_p` this is nonzero in the domain `W(𝔽_(p³))`, so `O(V, 3, a)` and the
  product in the reverse order have different traces. For `d ≤ 2` the two traces agree by `trace(XY) = trace(YX)`.
- *(e), (g), a constant family.* For `A = E × 𝔾` with `E` as above and `k = 𝔽_5` (`d = 1`), every fibre is `E`,
  so the left side is `5 · 4 · (−3/5) = −12`; by (g) each `trace e_a(V_m) = −3` and `det e_a(V_m) = 5`, the trace
  and determinant of `π̂_E` on `V_ℓ`. Omitting the factor `p^d` gives `−12/5`, and using the trace `a = −3` of the
  arithmetic Frobenius polynomial in place of `tr E` gives `−60`. Over `k = 𝔽_25` (`d = 2`), `#E(𝔽_25) = 27`, the
  trace of the fibre is `−1/25`, and both sides are `25 · 24 · (−1/25) = −24`.
- *(g), determinants.* `det O(V_m, d, a) = p^(dg) · ∏_(i<d) e_(a^(p^i))(det P)`, so (g) says that the product of
  the `σ_W`-conjugates of `e_a(det P)` is `1`, `P = P(id, σGW)` the matrix of the package of `m`; the condition
  is unchanged when `det P` is multiplied by `u / σGW(u)` for a unit `u` of `GW`, the product of the
  `e_(a^(p^i))(u / σGW(u))` over `i < d` telescoping to `e_a(u) / e_(a^(p^d))(u) = 1`.

### Examples

- *Elliptic curves over `𝔽_p`.* For a constant family `E × 𝔾` with `E` over `𝔽_p`, Frobenius eigenvalues `α`,
  `ᾱ` and `k = 𝔽_(p^d)`, (e) reads `p^d · (p^d − 1) · tr(E_k) = Σ_a trace O(V_m, d, a)` with
  `p^d · tr(E_k) = α^d + ᾱ^d`, and (g) gives `χ(O(V_m, d, a)) = X² − (α^d + ᾱ^d)X + p^d` at every `a`.

### Dependencies

§2.2 (a) needs Tau Ceti `Matrix.det_aeval_eq_resultant` and AbelianSchemesAndArithmeticModuli §A6.9. §2.2 (b)
needs §2.2 (f). §2.2 (c) needs §2.2 (b), §1.1, CrystalsAndSyntomicWindows §§1.1 (e) and 1.1 (f),
CrystalsAndSyntomicWindowsPartIV §3.4 (g), AbelianDualityAndLiftingPartII §§1.1 (a), 1.2 (e) and 3.5 (e) and
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18. §2.2 (d) needs CrystalsAndSyntomicWindows §§1.1 (c),
1.1 (e), 2.3 (b) and CrystalsAndSyntomicWindowsPartIV §§3.4 (e) and 3.4 (g). §2.2 (e) needs §2.2 (c), §2.2 (d),
NeronModelsAndHeightsPartII §1.1 (a) and CrystalsAndSyntomicWindowsPartIV §3.4 (g). §2.2 (f) needs §0.4, §2.2 (a),
NeronModelsAndHeightsPartII §§1.1 (a), 1.1 (b) and 1.1 (c) and AbelianDualityAndLifting §2.3; its form without the
inputs also needs NeronModelsAndHeightsPartII §1.6 and AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10
and A6.11. §2.2 (g) needs
§2.2 (c), (d) and (f). The inputs (AS) and (Isog) enter through §1.1 and the statements that assume them
(CrystalsAndSyntomicWindows §3.4, AbelianDualityAndLifting §2.3).

## Downstream consumers

- FunctionFieldLeadingTermsPartIII applies the trace identity §2.2 (e) in its input at the
  characteristic (the Teichmüller moments of the Verschiebung matrix).
- FunctionFieldLeadingTermsPartIV lists the statement of §2.2 (e) among the inputs of its assembly.

## Provenance: the formal library and the manuscript

The formal library OAI26lib (folder lean/OAI, read as text, machine-written and not refereed) states the
statements of §§1.1 and 2.2 on its own groups, models, packages and comparisons. Paths are under
lean/OAI/AlgebraicGeometry/FunctionFieldBSD unless they begin otherwise.

- §0.3: the case `𝔪 = pR` of a local ring is FrobeniusPolynomials/Corank.lean, corank, and Tau Ceti's
  `Matrix.pow_finrank_residueKer_dvd_det` has the case of any local ring with principal maximal ideal; the
  general form over a maximal ideal is this roadmap's.
- §0.4: FrobeniusPolynomials/Recover.lean, frobenius_recovery, which assumes `R` a domain of characteristic
  `0`, `S` a field of characteristic `0`, `s`, `ι`, `j` injective and a natural number for the integer; §0.4
  weakens these.
- §1.1, in FrobeniusPolynomials: (a) Corank.lean, corank and cast_dvd_power; (b) Height.lean, degree_height
  (the inequality for `k` finite, by counting derivations along the counit and the `p`-spanning criterion of
  lean/OAI/RingTheory/Frobenius/Finite.lean, with lean/OAI/RingTheory/AbsoluteDerivation/Evaluation.lean);
  the equality and the route through the structure of height-one group schemes are this roadmap's;
  (c) VecBound.lean, vec_bound, with CrystallineCohomology/Vtil.lean, CrystallineCohomology/PC.lean and
  lean/OAI/NumberTheory/Transcendence/MixedTate/AV/FieldDescent.lean; (d) SmallFactor.lean, smallFactor,
  with lean/OAI/NumberTheory/Transcendence/Geo/Scheme/FlatRank.lean,
  lean/OAI/NumberTheory/Transcendence/MixedTate/AV/HomSmooth.lean and AbelianVarieties/Degree.lean;
  (e) CDegree.lean, fieldRep, field_div and the induction statement detDiv; (f) is this roadmap's.
- §2.2, in FrobeniusPolynomials: (a) Criterion.lean, det_matrix (over a domain, through an algebraic closure
  of its fraction field); (b) Criterion.lean, criterion; (c) CrystalInstance.lean, VCondition and fibreTrace;
  (d) CrystalSpec.lean, orbitProd, and CrystalInstance.lean, realize_one, orbit_succ, orbit_shift,
  fixed_orbit and realize; (e) CrystalSpec.lean, the class CrystalTrace, with the instance
  instCrystalTrace of CrystalInstance.lean and the closed term CrystalTrace.functionBSD of
  Assembly/BirchSwinnertonDyer.lean; the trace sum is LFunctions/L.lean, traceSum; the packages and
  comparisons are CrystallineCohomology/Theory.lean. (f), (g) and the twisted conjugation of (d) are this
  roadmap's.
- The inputs: (FP) is the class Available of FrobeniusPolynomials/Spec.lean, (Det) the class Determinant of
  FrobeniusPolynomials/DetSpec.lean, (Isog) the class IsogenyTheory of AbelianVarieties/IsogenySpec.lean,
  (AS) the class AS of CrystallineCohomology/ASSpec.lean, (UV) the class UVExists of
  InfinitesimalLifting/UVSpec.lean and (Mod) the class ModelExists of InfinitesimalLifting/ModelSpec.lean.
  The closed terms of (Det) and (FP) in the assembly file take among their arguments the formal library's
  Weil statements, its Gysin sequence and its resolution statement in every dimension (the last enters at
  FrobeniusPolynomials/Devissage.lean); §1.1 uses none of them.
- The one-sided recognition of AbelianSchemesAndArithmeticModuli §A6.44 restates
  FrobeniusPolynomials/Recover.lean, recovery. The structure of height-one group schemes of
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 is not in the formal library.
- The manuscript OAI26TCD is cited at §1.2, Definitions 13.5 and 13.10, (13.2), §13.4.1 and Lemma 13.12, as
  described at the end of §2.2.

## Scope and ownership

This roadmap owns §§0.3, 0.4, 1.1 and 2.2 above. Two general results it uses are stated in its suppliers,
where they belong: the one-sided recognition of a `p`-adic polynomial by integer resultant tests,
AbelianSchemesAndArithmeticModuli §A6.44, and the structure of finite group schemes of height one,
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 (Exact supplier contracts, below). §0.3 is owned here
as the general form of the determinant bound over a maximal ideal: it generalises Tau Ceti's
`Matrix.pow_finrank_residueKer_dvd_det` (a local ring with principal maximal ideal), and §1.1 (a) uses the
library's case. §0.4 is owned here because §2.2 is its only use and its hypotheses (a ring with a
Frobenius-like endomorphism) are those of this roadmap.

The left side of the trace identity §2.2 (e) is written out above as a finite sum over the points of the
torus `𝔾` with values in `k`. The trace sums of abelian schemes over the points of a window such as the
torus belong to the subject of TransferToTheTorus; this roadmap writes out the one sum it needs and takes
nothing from that roadmap.

Stated by other roadmaps and cited, not stated again:

- CrystalsAndSyntomicWindows: the ring `GW`, its reduction and Frobenius lift (§1.1 (c)), Teichmüller
  evaluations (§1.1 (e)), Witt vectors of finite fields (§1.1 (f)), Frobenius lifts and the matrices `D`, `E`
  (§1.1 (l)); Frobenius and Verschiebung of fibres, maps of universal vector extensions, dimensions,
  coordinates, the tangent sequence, `pc` and `ṽ` (§2.3 (b), (e)–(i)); the Artin–Schreier sequence with its
  fibrewise criterion and the coordinate ring of the kernel of an isogeny (§3.4, §3.4 (a), §3.4 (b)).
- CrystalsAndSyntomicWindowsPartIII: tangent maps of lifted homomorphisms in coordinates (§3.3 (d)) and good
  test rings (its Conventions).
- CrystalsAndSyntomicWindowsPartIV: packages, the Verschiebung matrix and the naturality of `P` (§3.4 (e)),
  comparisons and the class of crystal theories (§3.4 (g)). Its construction of a crystal theory (§3.4 (h)) is
  not used.
- AbelianDualityAndLifting: groups over a base, abelian schemes and tangent modules (§1.1, §1.1 (g)),
  isogenies with the image and degree theorems (§2.3), the degree of Verschiebung (§3.5 (c), in an example of
  Layer 1).
- AbelianDualityAndLiftingPartII: weak completeness and dagger-finiteness (§1.1 (a)), reductions (§1.1 (b)),
  homomorphisms after base change (§1.1 (c)), universal vector extensions and their existence (§1.2 (c),
  (e)), models and their existence (§3.5 (e)).
- NeronModelsAndHeightsPartII: the Frobenius polynomial, its trace, the theorem for `G` and the
  Frobenius-polynomial hypothesis (§1.1 (a)–(c)); the proof that the hypothesis holds is that roadmap's
  (§1.6), used by the form of §2.2 (f) without the inputs.
- AbelianSchemesAndArithmeticModuli: isogenies over a base, their kernels and degree-one isogenies (§A3.1);
  the product form of determinants of polynomials (§A6.9); Tate modules, the degree and the characteristic
  polynomial on `V_ℓ` (§§A4.1, A6.1, A6.10 and A6.11), used by the form of §2.2 (f) without the inputs.
- SchemeAndStackFoundations: invariant differentials (§3.8) and the étale criterion (§4.1).
- FiniteFlatGroupsAndIntegralPadicHodgeTheory: Frobenius-fixed Witt vectors (§R07.2.18).
- Already in the library: for a square matrix `A` over a local ring whose maximal ideal is generated by `ϖ`,
  `ϖ^(dim ker Ā)` divides `det A`, `Ā` the reduction of `A` (Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det`),
  which §1.1 (a) cites and §0.3 generalises; the determinant of a polynomial in a matrix as a resultant (Tau Ceti
  `Matrix.det_aeval_eq_resultant`), which §2.2 (a) cites; the descent of the characteristic polynomial of a
  `σ`-conjugation-invariant matrix (Tau Ceti `TauCeti.WittVector.exists_padic_charpoly`), which §2.2 (d) does
  not need.

This roadmap does not identify the crystal with Dieudonné modules or with crystalline cohomology; the
sections compared in §0.4 and at the end of §2.2 (AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3 and F2.3,
AbelianVarietiesOverFiniteFields §§1.2 and 6.2, PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and
RD.7.7, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19, KloostermanSheavesAndBesselIsocrystals §4.4) are
comparisons, not suppliers. It does not treat the formal library's instance routes of (FP) and (Det); the
form of §2.2 (f) without the inputs takes both from the sections named there.

## Exact supplier contracts

### From Mathlib

`Matrix.exists_rank_normal_form` (for a square matrix over a field, invertible `V`, `U` and a permutation with
`V·M·U` the block matrix `1_r ⊕ 0`), `Matrix.rank`, `Matrix.det`, `Matrix.charpoly_mul_comm'`
(`X^(#n)·χ(AB) = X^(#m)·χ(BA)` for `A` of size `m × n`), `Matrix.charpoly_mul_comm`, `Matrix.charpoly_map`,
`Matrix.trace_mul_comm`, `Matrix.trace_eq_neg_charpoly_coeff` (for a nonempty index type),
`Polynomial.resultant` (explicit degrees, by default the natural degrees), `Polynomial.resultant_eq_prod_eval`
(over a domain, for split `f`: `Res(f, g) = lc(f)^n ∏ g(roots)`), `Polynomial.resultant_map_map`,
`Polynomial.aeval_algHom_apply`, `Polynomial.lifts`, `Polynomial.scaleRoots` (`scaleRoots P q` has the
coefficients `q^(deg P − i)·P_i`, so it is `q^(deg P)·P(X/q)`), `Polynomial.aroots`, `Polynomial.nextCoeff`
(`0` in degree `0`), `exists_prime_orderOf_dvd_card` (Cauchy), `WittVector`,
`WittVector.frobenius`, `WittVector.frobeniusEquiv` (over a perfect ring), `WittVector.teichmuller`,
`WittVector.constantCoeff`, `WittVector.instIsDomain`, `PadicInt`, `Padic`, `nonZeroDivisors`,
`AlgebraicGeometry.Scheme.Hom.finrank` (the rank of a morphism at a point of its target, for a finite flat
morphism the rank of the pushforward of the structure sheaf; at the origin of the target it is the degree
of an isogeny, as AbelianDualityAndLifting §2.3 defines it, in the Lean form of §1.1 (b)).

### From Tau Ceti

- `Matrix.pow_finrank_residueKer_dvd_det`: for a local ring `R` whose maximal ideal is generated by `ϖ` and a
  square matrix `A` over `R`, `ϖ` to the dimension over the residue field of the kernel of the reduction of `A`
  (`Matrix.residueKer`) divides `det A`; with `ϖ = p` it is the first claim of §1.1 (a).
- `Matrix.rank_map`: the rank of a matrix over a field is unchanged by a ring homomorphism to another field.
- `Matrix.det_mem_prod_col_ideals`: if every entry of column `j` lies in an ideal `J_j`, then
  `det A ∈ ∏_j J_j`.
- `Matrix.det_aeval_eq_resultant`: for a square matrix `A` of size `n` over a commutative ring and `f` of degree
  at most `m`, `det f(A) = Res(χ_A, f)` at the degrees `n`, `m`.
- `TauCeti.formallyEtale_iff_bijective_mapBaseChange`: for `T` formally smooth over `R`, `T` is formally étale
  over `S` exactly when `T ⊗_S Ω_(S/R) → Ω_(T/R)` is bijective.
- `TauCeti.WittVector.padicConstants`, `TauCeti.WittVector.padicConstants_injective`,
  `TauCeti.WittVector.frobenius_eq_self_iff`: the `p`-adic constants `ℤ_p → W(k)` for `k` of characteristic `p`,
  injective for `k` nontrivial, with image the Frobenius-fixed Witt vectors for `k` a domain.
- `TauCeti.WittVector.exists_padic_charpoly`, cited for comparison in §2.2 (d).
- `TauCeti.Dagger.weakCompletion`: the weak completion of a finitely generated algebra, here `ℤ[T, T⁻¹]` at
  `p`, which is `GW`.
- `TauCeti.DeltaRing.IsFrobeniusLift`: the predicate `p ∣ σ(x) − x^p`.
- `TauCeti.AlgebraicGeometry.AbelianVariety`, `TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny` (a
  homomorphism whose scheme morphism is finite and surjective),
  `TauCeti.AlgebraicGeometry.AbelianVariety.tangentSpaceMap` (the tangent map at the identity, linear over
  the base field, dual to the map of cotangent spaces of the local rings at the identity) and
  `AlgebraicGeometry.Scheme.frobenius` (the absolute Frobenius of a scheme on which `p` vanishes): the
  carriers of the Lean form of §1.1 (b). The degree of a homomorphism of group schemes as the rank of its
  kernel, `TauCeti.GroupScheme.degree`, agrees with the rank at the origin for finite, flat and surjective
  ones (`TauCeti.GroupScheme.finrank_hom_hom_left`).
- `TauCeti.derivationLinearEquivTangentKer`: for a commutative Hopf algebra, derivations at the counit are
  linearly equivalent to the tangent kernel at the identity; used by
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45.
- `TauCeti.AlgebraicGeometry.AbelianVariety.End` (the endomorphism ring, multiplication being
  composition), `TauCeti.AlgebraicGeometry.AbelianVariety.mulBy` (the endomorphism `[n]`) and
  `TauCeti.AlgebraicGeometry.AbelianVariety.Hom.toOverHom` (a homomorphism as a morphism over `Spec k`):
  the carriers of the Lean form of §2.2 (f).
- `Polynomial.Monic.eq_of_forall_valuation_resultant_eq`, the two-sided integer tests over `ℤ_p`, cited for
  comparison in §0.4.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

§1.1 (c), (e), (f), (l); §2.3 (b), (e), (f), (g), (h), (i); §3.4, of which only the first statement of its
headline (the injectivity of `ṽ`), §3.4 (a) and §3.4 (b): as listed in Scope and ownership above.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII

§3.3 (d): the tangent map of the map `f̃` of universal vector extensions covers `Tan f` and is `f_vec` on the
vector block; the notion of good test ring (its Conventions).

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV

§3.4 (e): packages of a model, the Verschiebung matrix `V = P · E` and the naturality of `P` along ring maps of
good test rings intertwining Frobenius lifts; §3.4 (g): comparisons at a reduction with (C1)–(C4) and the class
of crystal theories, which is data. Nothing of its construction is used.

### From TauCetiRoadmap.AbelianDualityAndLifting

§1.1 (groups over a base, abelian schemes; §1.1 (g), tangent modules and tangent maps at the identity); §2.3
(isogenies and degrees over a field; the clauses (image), (surjectivity criterion), (dim), (positive
degree), (degree of a composite) and (rank) form the input (Isog)); §3.5 (c) (for an abelian variety `A` over
a field of characteristic `p`, the Verschiebung is an isogeny of degree `p^(dim A)`; used only in the second
example of Layer 1).

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

§1.1 (a) (weak completeness, dagger-finiteness, and the dagger-finiteness of a weakly complete ring with a
reduction at `p` onto a finite ring); §1.1 (b) (reductions at `p`); §1.1 (c) (homomorphisms after base
change); §1.2 (c), (e) (universal vector extensions, and (UV)); §3.5 (e) (models, and (Mod)).

### From TauCetiRoadmap.NeronModelsAndHeightsPartII

§1.1 (a) (the Frobenius polynomial in `ℚ[X]` and its trace), §1.1 (b) (the theorem for `G`), §1.1 (c) (the
Frobenius-polynomial hypothesis (FP)), §1.6 (the theorem holds for every good commutative group over every
finite field; for the form of §2.2 (f) without the inputs). The fitted predicate, the points with values in
a ring and the transport of points of its §1.1 are restated in `Suggested.lean` with that roadmap's bodies.

### From TauCetiRoadmap.SchemeAndStackFoundations

§3.8 (`Ω¹_(G/S) ≅ f^* e^* Ω¹_(G/S)` for a group scheme), §4.1 (a morphism locally of finite presentation is
étale exactly when it is formally étale).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A3.1 (the kernel of an isogeny is finite locally free of rank the degree; an isogeny is a torsor under its
kernel), §A6.9 (the second lemma: `det G(M) = ∏ G(a_i)` over the eigenvalues); for the form of §2.2 (f)
without the inputs, §A4.1 (`T_ℓ` free of rank `2g` for `ℓ` invertible), §A6.1 (the degree, `0` off
isogenies), §A6.10 (the characteristic polynomial `P_α`, whose constant coefficient is `deg α`) and §A6.11
(`P_α = det(X − V_ℓ α)`).

§A6.44, *one-sided integer resultant tests for a `p`-adic polynomial*: for a prime `p` and monic `P`, `Q` in
`ℚ_p[X]` of the same degree, if `|Res(P, F)|_p ≤ |Res(Q, F)|_p` for every `F ∈ ℤ[X]` with `Res(Q, F) ≠ 0`,
then `P = Q`; §0.4 uses it. It sits beside the first lemma of §A6.9, which needs equality of the absolute
values for every test.

### From TauCetiRoadmap.FiniteFlatGroupsAndIntegralPadicHodgeTheory

§R07.2.18 (`ι_k : ℤ_p → W(k)` is injective, natural, with image the Frobenius-fixed Witt vectors, for every
field `k` of characteristic `p`).

§R07.1.45, *finite group schemes of height one*: for a field `k` of characteristic `p` and a finite group
scheme `N = Spec Λ` over `k`, not necessarily commutative, with counit `ι` and `𝔪 = ker ι`, whose relative
Frobenius is trivial (`a^p = ι(a)^p` for all `a ∈ Λ`), lifts `u_1, …, u_r ∈ 𝔪` of a basis of `𝔪/𝔪²` give
`k[X_1, …, X_r]/(X_1^p, …, X_r^p) ≅ Λ`, `r = dim_k Lie N`, and `N` has order `p^(dim_k Lie N)`. §1.1 (b)
uses the order.

## References

- **Demazure 1972.** Michel Demazure, *Lectures on p-divisible groups*, Lecture Notes in Mathematics 302,
  Springer (1972), Chapter II, §5.
- **OAI26lib.** OpenAI, formal library accompanying the OpenAI Math Release preprints, github.com/openai/math,
  folder lean/OAI, commit 25d68c0 (2026), Apache License 2.0; machine-written and not refereed, read as text.
  Files under AlgebraicGeometry/FunctionFieldBSD: FrobeniusPolynomials (Corank, Height, VecBound, SmallFactor,
  CDegree, Criterion, Recover, CrystalSpec, CrystalInstance, Defs, Spec, DetSpec, API, Devissage), LFunctions/L,
  CrystallineCohomology (Theory, Vtil, PC, KernelAlgebra, TanOver, ASSpec), AbelianVarieties (Degree,
  IsogenySpec), InfinitesimalLifting (UVSpec, ModelSpec), Assembly/BirchSwinnertonDyer; outside it,
  RingTheory/Frobenius/Finite, RingTheory/AbsoluteDerivation/Evaluation and NumberTheory/Transcendence
  (Geo/Scheme/FlatRank, MixedTate/AV/HomSmooth, MixedTate/AV/LieMap, MixedTate/AV/FieldDescent).
- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release
  preprint, December 19, 2026 edition, github.com/openai/math; not peer reviewed. §1.2 (p. 2), Definition 13.5
  (p. 64), Definition 13.10 (p. 68), (13.2) (p. 69), Lemma 13.12 and §13.4.1 (p. 70).
- **Stix 2012.** Jakob Stix, *A course on finite flat group schemes and p-divisible groups*, course notes,
  revised 18 September 2012, Proposition 48 (structure of Frobenius height one), p. 43.
