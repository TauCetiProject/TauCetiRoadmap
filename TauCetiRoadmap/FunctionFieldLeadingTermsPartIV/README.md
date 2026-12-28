# Roadmap: function-field leading terms, part IV: Euler products, rational continuation, the sign of the leading coefficient and the formula from one finite primary part of Ш

**Summary.** The result this part serves is the theorem of Birch and Swinnerton-Dyer over global
function fields (for an abelian variety over the function field of a curve over a finite field, `Ш`
is finite and the L-function at `s = 1` has the order and leading coefficient the formula predicts),
which DivisorClassesOnSurfacesOverFiniteFields states given named inputs, one of them that the formula
follows once one primary part of `Ш` is finite. This last part of FunctionFieldLeadingTerms writes the
route of that input over the torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]`, deduces it over every base through the
transfer class, and compares the result with the statement of DivisorClassesOnSurfacesOverFiniteFields.

Throughout, a base is a smooth projective geometrically connected curve `X` over a finite field `k`
of characteristic `p`, `q = #k`, with function field `K` and places `v` with `q_v` elements; `A` is
an abelian variety over `K` with a dual `D` and a Néron model `N`. The headline theorems:

- *Euler products and continuation.* Let `A` be an abelian scheme over a window `U ⊂ X` and `L` a
  quotient of rational polynomials with constant terms `1` whose `n`-th ghost component is the sum of
  the Frobenius traces of the fibres of `A` at the `𝔽_(p^n)`-points of `U` for every `n ≥ 1`. Near
  `z = 0` the product over the closed points `v` of `U` of `P_v(z^(deg v))⁻¹`, `P_v` the reversed
  Frobenius polynomial of the fibre at `v`, converges unconditionally to `L(z)`. When such a product
  over all places is a quotient `F` near `0`, contracting its numerator and denominator by `log_p q`
  continues `∏_v P_v(q_v^(1−s))⁻¹` in `q^(1−s)`; if `F` has order `r ≥ 0` and leading coefficient `a`
  at `1`, every continuation has leading term `a·(log p)^r` at `s = 1`.
- *Two main terms and the sign over the torus.* A smooth projective geometrically connected variety
  `V` of dimension `d + 1` over `k` with a `k`-point has a fraction `L` over `ℚ` with `L(1) > 0` and a
  constant `C` with `|#V(k_n)/q^(nd) − q^n − gh_n(L)| ≤ C` for every `n ≥ 1`, `k_n` the extension
  of degree `n`. Given the resolution statement (R₀) over `𝔽_p`, every L-fraction of an abelian scheme
  over `𝕋_p` has a positive leading coefficient at `1`.
- *The formula from one primary part.* For every base and every `A` with one finite `ℓ`-primary part
  of `Ш(A)` (`ℓ = p` allowed): `Ш(A)` is finite, `A(K)` is finitely generated, heights, regulators
  and local polynomials exist and are unique, a continuation exists, and `L(s)/(s − 1)^(rank A)` tends
  to `#Ш(A)·Reg/(#A(K)_tors·#D(K)_tors)·q^(χ(Lie N))·∏_v c_v`. The torus route gives this given the
  transfer class (the reduction from every base to families over windows), and the theorem of Kato
  and Trihan gives it with no further hypothesis.
- *Comparison.* Given the local setup at every place, heights on proper models and the internal
  statement (the conclusions above for every base and every `A`), the function-field statement of
  DivisorClassesOnSurfacesOverFiniteFields holds.

It supplies DivisorClassesOnSurfacesOverFiniteFields, whose Parts II and III give it bases, windows,
`Ш` and Picard varieties; it takes fractions, ghost components, L-fractions, families and the class of
the sign from FunctionFieldLeadingTerms; Néron models, volumes, Frobenius and local polynomials and
heights from NeronModelsAndHeights and its Part II; Weil's theorems in the arithmetic normalisation from
DeligneWeightsAndPurity; and (R₀) with its compactification from ResolutionInPositiveCharacteristic.

## How to read the build

Layer 1 below defines the predicates of the internal statement and states the one-primary class.
Layer 2 is analysis on rational functions: point counts, the incomplete Euler product near `0`,
ghost components with positivity, and the passage to `q^(1−s)` with the leading term. Layer 3 proves
the sign over the torus by point counts of the total space of an abelian scheme, two main terms from
Weil's theorems with the degree-one term of the Picard variety, and bounded ghost components. Layer 4
states the leading-term statement `KT(f)` of a family over a window with the torus and transfer
classes, deduces the one-primary class over every base from the transfer class, and the internal
statement from it. Layer 5 compares the internal objects with the statement file, records the
headline and the formal library's assembly, and derives the one-primary class from the theorem of
Kato and Trihan.

## Conventions

- **Numbering.** The family cites this part as `§N(x)`, the section with minor id `N` in the layer
  that holds it, with its clause letters: Layer 1 holds 1.1–1.2 (`§§1–2`), Layer 2 holds 2.3–2.5
  (`§§3–5`), Layer 3 holds 3.6–3.9 (`§§6–9`), Layer 4 holds 4.10–4.11 (`§§10–11`) and Layer 5 holds
  5.12–5.14 (`§§12–14`); so `§9(b)` is 3.9(b) and `§12(h)` is 5.12(h). The statement the family
  cites as `§7` is 3.7(a). Section 5.15 and the clauses 2.3(d), 2.5(d), 3.6(c), 3.7(b), 3.8(c),
  3.8(d), 3.9(c) and 4.10(j) are general forms beside the statements they generalise, which follow
  from them.
  Sections 4.16 (the leading value and the leading-term statement of a family) and 4.17 (the torus
  class and the transfer class) hold the vocabulary in which 4.10 is stated; they stand before 4.10 in
  the text.
- **Bases and windows.** A *base* `B`, its finite field `k` of characteristic `p`, `q = #k`, the curve
  `X`, the function field `K`, the generic point `η`, the places `v` (closed points) with residue
  fields `k_v`, `q_v = #k_v`, local rings `O_v`, completions `Ô_v` and `K_v = Frac Ô_v`, and the
  degrees `deg B = log_p q`, `deg v = log_p q_v` with `deg B | deg v`, are those of
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1. A *window* `w` is an open immersion
  `U → X` through which `η` factors; its *ends* are the finitely many places outside `U` and its
  *inner places* those in `U`; for an inner place `v`, `x_v : Spec k_v → U` is the `k_v`-point at `v`.
  The torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]` is the window of the line `ℙ¹_(𝔽_p)` with ends `0`, `∞`
  (NeronModelsAndHeights §1.1).
- **Groups.** A *commutative group* over a scheme `S`, *good* groups (smooth with geometrically
  connected fibres) and *abelian varieties over `S`* (good and H-projective) are those of
  AbelianDualityAndLifting and NeronModelsAndHeights (their Conventions); over a field these are
  Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety` (AbelianDualityAndLifting §1.1, clause (a1)).
  We call an abelian variety over a window an *abelian scheme*. `A(K)` is the group of `K`-points,
  `rank A = finrank_ℤ A(K)` (Mathlib `Module.finrank`, `0` when the rank is infinite) and, for an
  abelian group `M`, `torOrd M = #(torsion of M)` (Mathlib `Nat.card`, `0` when infinite). `A` and
  `D` are *in duality by* `P ∈ Pic(A × D)` in the sense of AbelianDualityAndLifting §1.1, clause (b).
- **Arithmetic objects.** `Ш(A)` is the group of DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  §1.2 on Mathlib's small étale site, and `Ш(A)[ℓ^∞]` its `ℓ`-primary part (Mathlib
  `AddCommGroup.primaryComponent`). Néron models and the component count `c_v(N)` are those of
  NeronModelsAndHeights §2.2 (a); the Lie bundle `Lie N`, the Euler characteristic
  `χ(Lie N) = dim_k H⁰(X, Lie N) − dim_k H¹(X, Lie N)`, the local volumes and `volume(N, E)` are those
  of NeronModelsAndHeights §3.4. The Frobenius polynomial `P_G` of a commutative group over a finite
  field, its trace `tr G`, its arithmetic polynomial and the Frobenius-polynomial hypothesis are those
  of NeronModelsAndHeightsPartII §1.1; local polynomials those of its §2.2 (b); heights, height
  witnesses and regulators `IsHeight`, `HeightWitness`, `IsRegulator` those of its §3.3.
- **Fractions.** Fractions over a commutative ring (pairs `(num, den)` of polynomials with constant
  term `1`), their products, inverses, maps, cross-equality, series, ghost components `gh_n` (the
  coefficient of `X^n` in `X·S′/S` for the series `S`), values `F(x)` over a field (`0` where the
  denominator vanishes) and leads `(r, a)` (`r ∈ ℤ`, the order at `X = 1`, and `a` the leading
  coefficient in powers of `1 − X`) are those of FunctionFieldLeadingTerms §1.1 (a) and §1.3 (a) (the
  Lean file's `ghost` and `IsLead` restate the last two on pairs of polynomials over a field); trace
  sums and the predicate `IsL(p, A, L)` (for every `n > 0`, `gh_n(L)` is the sum of `tr A_x` over the
  morphisms `x` from the spectrum of a field of `p^n` elements to the base) are those of its §1.26; their
  calculus (additivity of ghost components, products of leads) is its §§1.1 (b), (c) and 1.3 (a).
- **Families.** A *family* `f` over a window `w` (a dual pair `(A, D, P)` of projective abelian
  schemes over `U`, groups `A_η`, `D_η` over `Spec K`, Néron models `N` of `A_η` and `M` of `D_η`, and
  Cartesian arrows `A → N`, `D → M`), its abelian scheme `A_f = A` and its generic triple
  `(A_η, D_η, P_η)` are those of FunctionFieldLeadingTerms §1.27; the window of the line over `𝔽_p`
  has the open `𝕋_p`.
- **Analysis.** For a prime power `q` and `s ∈ ℂ`, `q^(1−s) = exp((1 − s)·log q)` with the real
  logarithm. The logarithm of a nonzero complex number is the principal one. Unconditional
  convergence of products and sums over an index set is Mathlib's `HasProd` and `HasSum`.
- **`ℓ`-adic cohomology.** For a scheme `Y` and a prime `ℓ` invertible on `Y`,
  `H^i(Y, ℚ_ℓ) = ℚ_ℓ ⊗_(ℤ_ℓ) lim_n H^i(Y, ℤ/ℓ^n)` with Mathlib's `CategoryTheory.Sheaf.H` on the small
  étale site and pullback of SchemeAndStackFoundations §2.1, as in
  DivisorClassesOnSurfacesOverFiniteFields (Conventions) and NeronModelsAndHeightsPartII §2.2 (a); for
  `Y` proper over an algebraically closed field the groups `H^i(Y, ℤ/ℓ^n)` are finite
  (EtaleCohomologyFoundations §F.3), the limit has no `lim¹` term, and this is the finite-dimensional
  rational cohomology of EtaleCohomologyFoundations §F.4.5 (through `RΓ(Y, K_(ℤ_ℓ)) ≅ Rlim RΓ(Y, K_n)`
  of its §F.4.2).
- **Frobenius.** For a finite field `k` and an algebraically closed `Ω` with `i : k → Ω`, `σ` is the
  arithmetic Frobenius `a ↦ a^(#k)` of `Ω`, and for `X` over `k` and `Y = X ⊗_k Ω`, `f : Y → Y` is the
  base change of the identity of `X` along `Spec σ`. Pullback by `f` is the inverse of the geometric
  Frobenius on cohomology (EtaleCohomologyFoundations §F.10.2). When `X` is smooth and projective over
  `k`, the eigenvalues of `f^*` on `H^i` are algebraic with every complex conjugate of absolute value
  `(#k)^(−i/2)` (DeligneWeightsAndPurity §4.8). Witness: for `X = ℙ¹_k`, `H²(Y, ℚ_ℓ) = ℚ_ℓ(−1)`, on
  which `f^*` acts by `1/q`; `Σ_i (−1)^i tr(f^* | H^i) = 1 + 1/q = #ℙ¹(k)/q`, and `|1/q|² = q^(−2)`, the
  weight `2`. The geometric Frobenius would give `1 + q`, which is not `#ℙ¹(k)/q`. Off the smooth
  projective case the weight sentence fails: for the torus `X = 𝔾_m` over `𝔽₂` and `ℓ = 3`, the Kummer
  class of the coordinate, fixed by `f^*`, spans `H¹(Y, ℚ₃(1))`, so `H¹(Y, ℚ₃) = ℚ₃(−1)`, on which `f^*`
  acts by `1/2` (it raises roots of unity to the square), and `|1/2|² = 1/4`, not `2^(−1)`.
- **Normalisations.** The incomplete L-function over a window is a fraction in `z = p^(1−s)`, so that
  `q_v^(1−s) = z^(deg v)`; continuations are in `q^(1−s) = z^(deg B)`; leading terms are coefficients
  of `(s − 1)^r`; heights are rational, measured with logarithms to base `p`, and the factor `log p`
  enters through the regulator. Witness (a constant elliptic curve, 1.1): for `E` over `𝔽_p` with
  `#E(𝔽_p) = N₀` and `A = E ⊗ 𝔽_p(T)` over `ℙ¹`, the leading value and the formula are both `p/N₀²`.
- **Classes and statuses.** A *class* is a proposition stated as a definition; a statement that assumes
  one names it. *T1*: the route written is complete from Mathlib, the pinned Tau Ceti, the cited sections
  of other roadmaps (among them DeligneWeightsAndPurity §4.8 and SchemeAndStackFoundations §2.27) and
  earlier sections, the classes named being hypotheses. *T2*: the statement is exact and the route names
  the formal library's steps in order with what each takes, its side conditions being the library's.
  *Proved in the collection's Lean development* is said of a statement whose class has a closed term in
  the assembly file of the formal library OAI26lib (FunctionFieldBSD, Assembly/BirchSwinnertonDyer.lean);
  that library works in universe `0` with objects of its own (its étale site, Godement cohomology, line
  classes and groups given by points), the status refers to those objects, and its closed terms pass
  through the library's resolution term. The statements below are made on the objects of these
  Conventions, and two objects of the library are carried to them, in 5.12 (c) and (h): its étale
  cohomology and its cohomology of `O_X`-modules are *Godement cohomology* `H^n_God(X, F)`, the `n`-th
  cohomology of the global sections of the Godement resolution of an abelian sheaf `F`, built from the
  stalks of `F` at the geometric points of `X` on the small étale site and at the points of `X` on the
  Zariski site, its sheaves being given by their stalks and the germs of their sections, with groups in
  the universe of the schemes.
- **Acceptance test.** The Lean file states the headline statements the pinned libraries carry with a
  few simple definitions: the incomplete Euler product in the unconditional form 2.3 (d)
  (`incomplete_euler_product`), the continuation from a germ and the leading term of every continuation
  in the general form 2.5 (d) (`continuation_of_germ`, `leading_of_germ`), positivity of a lead with
  bounded ghost components after a positive factor is removed, 2.4 (e) (`lead_pos_of_bounded_ghost_add`),
  the two main terms of 3.8 (c) (`two_main_terms`) and the sign over the torus in the form 3.9 (c)
  (`sign_on_torus`). It defines, on pairs of rational polynomials, the ghost components (`ghost`) and
  leads (`IsLead`) of FunctionFieldLeadingTerms §§1.1 (a) and 1.3 (a) (a roadmap's Lean file imports no
  other roadmap's), the value at the shift (`shiftValue`) and the quotient `L` of 1.1 (a) (`lValue`),
  continuations (`Continuation`, 1.1 (b)), leading terms (`Leading`, 1.1 (c)), germs (`Germ`, 2.5), the
  point count `#X(k_n)` (`pointCount`, 3.8) and the torus `𝕋_p` (`torus`). It restates, with the bodies
  of their homes, the points of a scheme with values in a ring (`pointOver`) and the polynomials fitted
  to the point counts of a group over a finite field (`IsFittedToCounts`) of NeronModelsAndHeightsPartII
  §1.1 (a), by which the Frobenius polynomials and traces of the fibres of an abelian scheme are given
  (the trace being minus the subleading coefficient), and the H-projective morphisms of the Groups
  bullet (`IsHProjective`) and the statement (R₀)_k of ResolutionInPositiveCharacteristic §8.1
  (`ResolutionByProjectiveModifications`), with the bodies that roadmap's Lean file gives them. An
  abelian scheme is there Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme` with an H-projective
  structure morphism; 2.3 (d) and 3.9 (c) are stated in universe `0`, where the fields
  `GaloisField p n` of the trace sums lie. The other headlines (4.10, 4.11, 5.12 and 5.15) need the
  local polynomials of an abelian variety at the places of a base, which the pinned libraries do not
  carry; its docstring says so.

## Layer 1: The internal statement

The predicates of this layer are the internal form of the predicate BSD(A) of
DivisorClassesOnSurfacesOverFiniteFields §4.5 for the objects of the Conventions, with the existence,
uniqueness and finiteness statements on which it rests.

### 1.1 The predicates of the internal statement

Fix a base `B` and abelian varieties `A`, `D` over `Spec K`.

(a) *Values at the shift.* For a prime power `q`, `P ∈ ℚ[t]` and `s ∈ ℂ`, the value of `P` at the
shift `s` is `P(q^(1−s))` (the Lean file's `shiftValue`). For `num, den ∈ ℚ[t]` put
`L(s) = num(q^(1−s))/den(q^(1−s))`, with `q = #k`, read as `0` where the denominator vanishes (the Lean
file's `lValue`). This is the function of the clause on continuations of
DivisorClassesOnSurfacesOverFiniteFields §10.4, recalled.

(b) *Continuations.* For a family `P = (P_v)` of polynomials in `ℚ[t]` indexed by the places,
`Continuation(P, num, den)` is the predicate of DivisorClassesOnSurfacesOverFiniteFields §10.4,
recalled: `den ≠ 0`, and for some real `c` and every `s` with `Re s > c`, `P_v(q_v^(1−s)) ≠ 0` for every
`v`, `den(q^(1−s)) ≠ 0`, `L(s) ≠ 0`, and the product over all places of `P_v(q_v^(1−s))⁻¹` converges
unconditionally to `L(s)` (the Lean file's `Continuation`, with `q` and the `q_v` as parameters over any
index set).

(c) *Leading terms.* For `L : ℂ → ℂ`, `r ∈ ℕ` and `a ∈ ℂ`, `Leading(L, r, a)` says that `a ≠ 0` and
`L(s)/(s − 1)^r → a` as `s → 1` with `s ≠ 1` (the Lean file's `Leading`). It asks neither meromorphy
nor an order; 5.12 (f) supplies both for the functions of (a).

- `Leading(L, r, a)` and `Leading(L, r′, a′)` imply `r = r′` and `a = a′`: if `r′ > r` then
  `L(s)/(s − 1)^(r′)` is `L(s)/(s − 1)^r` divided by `(s − 1)^(r′−r) → 0`, so it has no finite limit.
- `Leading(L, r, a)` and `Leading(M, r′, b)` imply `Leading(L·M, r + r′, ab)`.

(d) *Finite cohomology.* For an `O_X`-module `M`, `FiniteCoh(M)` says that every `H^i(X, M)` (Tau
Ceti `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, Mathlib's `Sheaf.H` of the underlying
abelian sheaf, a `k`-vector space with `k` acting through the endomorphisms of `M` by functoriality) is
finite-dimensional over `k` and that `H^i(X, M) = 0` for `i > 1`.

(e) *Local polynomials and rank.* For a family `P = (P_v)` in `ℚ[t]`, `LocalPolynomials(A, P)` says
that for every place `v`, `P_v` is a local polynomial of `A` at `loc_v : K → K_v` for `q_v`
(NeronModelsAndHeightsPartII §2.2 (b)). `rank A = finrank_ℤ A(K)`.

(f) *Regulators.* For a biadditive `h : A(K) × D(K) → ℚ` and `r ∈ ℝ`, `Regulator(h, r)` says that there
are `n` and `x_1, …, x_n ∈ A(K)`, `y_1, …, y_n ∈ D(K)` whose images are bases of `A(K)/tors` and
`D(K)/tors` with `r = |det(log p·h(x_i, y_j))|`, the empty determinant being `1`. The factor is
`log p`, not `log q_v`: the heights are rational and weight a place by `log_p q_v`.

- `Regulator(h, r)` holds exactly when `r` is a regulator of the real pairing `log p·h` in the sense
  of DivisorClassesOnSurfacesOverFiniteFields §10.4, which takes `n = rank A`: a basis of `A(K)/tors`
  with `n` elements makes `A(K)/tors` free of rank `n`, so `rank A = n`.
- If `r` is a regulator of `h` in the sense of NeronModelsAndHeightsPartII §3.3 (d), then
  `Regulator(h, r′)` holds exactly for `r′ = (log p)^(rank A)·r` (4.10 (c)).

(g) *The formula.* For a Néron model `N` of `A` and `reg ∈ ℝ`,
`formula(A, D, N, reg) = (#Ш(A)·reg)/(torOrd A(K)·torOrd D(K))·q^(χ(Lie N))·∏ᶠ_v c_v(N)`, with
`Nat.card` for the orders (`0` for an infinite group) and Mathlib's `finprod` for the product (`1` if
infinitely many factors differ from `1`).

(h) *Heights.* For a class `P` on `A × D`, `Heights(A, D, P)` says: `rank A = rank D`; a height witness
for `(A, D, P)` exists; exactly one `h` satisfies `IsHeight(A, D, P, h)`; and for each such `h` exactly
one `r` satisfies `Regulator(h, r)`.

(i) *Finiteness.* For a Néron model `N` of `A`, `Finiteness(N)` says: `FiniteCoh(Lie N)`; `c_v(N) ≠ 0`
for every `v`; and `c_v(N) = 1` for all but finitely many `v`.

(j) *The claim.* `Claim(A)` is the conjunction of ten fields:

1. `Ш(A)` is finite;
2. `A(K)` is finitely generated;
3. `torOrd A(K) ≠ 0`;
4. some `(D, P)` has `A` and `D` in duality by `P`;
5. `Heights(A, D, P)` for every such `(D, P)`;
6. a Néron model of `A` exists;
7. `Finiteness(N)` for every Néron model `N` of `A`;
8. exactly one family `P` satisfies `LocalPolynomials(A, P)`;
9. every such `P` has some `(num, den)` with `Continuation(P, num, den)`;
10. for every `(D, P)` in duality, every `h` with `IsHeight(A, D, P, h)`, every `reg` with
    `Regulator(h, reg)`, every family `P′` with `LocalPolynomials(A, P′)`, every `(num, den)` with
    `Continuation(P′, num, den)` and every Néron model `N`:
    `Leading(L, rank A, formula(A, D, N, reg))`, with `L` the function of (a) for `(num, den)`.

(k) *Coverage.* `Covers` says: for every field `k` and every `k`-scheme `Y` with a group-object
structure over `Spec k`, proper and geometrically integral over `k`, there is a commutative group `G`
over `Spec k` that is an abelian variety, with underlying `k`-scheme `Y` and the same group structure.
`Covers` holds: it is the coverage clause (a2) of AbelianDualityAndLifting §1.1 (Tau Ceti
`TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`, with commutativity from Mathlib's
`AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` and projectivity from
JacobianChallenge §E.2).

(l) *The internal statement.* The class of the internal statement says: `Covers`; `FiniteCoh(L)` for
every line bundle `L` on the curve of every base; and `Claim(A)` for every base `B` and every abelian
variety `A` over `Spec K`.

`Claim(A)` is the form, for the objects of the Conventions, of BSD(A) of
DivisorClassesOnSurfacesOverFiniteFields §4.5 (fields 1 and 10) with the existence, uniqueness and
finiteness statements of its §§4.1–4.5 on which BSD(A) rests (the other eight); 5.12 compares the
objects with those of the statement file of DivisorClassesOnSurfacesOverFiniteFields §10.4, which
that roadmap compares with those of its §§4.1–4.5. Status: definitions (T1). (OAI26lib,
FunctionFieldBSD/BirchSwinnertonDyer.lean: atShift, lValue, Continuation, Leading, FiniteCoh,
LocalPolynomials, rank, Regulator, formula, Heights, Finiteness, Claim, Covers and the class
TheoremA.)

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2;
DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4;
AbelianDualityAndLifting §1.1 (clauses (a1), (a2) and (b)); NeronModelsAndHeights §§2.2 and 3.4;
NeronModelsAndHeightsPartII §§2.2 and 3.3; JacobianChallenge §E.2; Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`,
`TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`; Mathlib
`AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`, `HasProd`, `Module.finrank`,
`Nat.card`, `finprod`, `AddCommGroup.primaryComponent`.

**Checks.**

- *The zero abelian variety.* For `A = 0`: `A(K) = 0`, `Ш(A) = 0`, `torOrd = 1`, every `P_v = 1`,
  `num = den = 1` is a continuation (the product is `1`), the Néron model is `X` with Lie bundle `0`,
  `χ = 0`, every `c_v = 1`, `rank A = 0`, the empty bases give `reg = 1`, `formula = 1`, and `L ≡ 1`
  has `Leading(L, 0, 1)`.
- *A constant elliptic curve.* Let `E` over `𝔽_p` have `#E(𝔽_p) = N₀ = p + 1 − a`, let `α`, `β` be the
  roots of `X² − aX + p`, and `A = E ⊗ K` over `B = ℙ¹_(𝔽_p)` (`q = p`). Then `A(K) = E(𝔽_p)` (a map
  `ℙ¹ → E` is constant), `rank A = 0`, `reg = 1`, both torsion orders are `N₀`, `Ш(A) = 0`
  (DivisorClassesOnSurfacesOverFiniteFields §4.2, Checks), the Néron model is `E × ℙ¹` with `Lie N = O`,
  `χ = 1` and `c_v = 1`: `formula = p/N₀²`. At a place of degree `e`, `P_v(t) = (1 − α^(−e)t)(1 − β^(−e)t)`,
  and `P_v(q_v^(1−s)) = (1 − α^e p^(−es))(1 − β^e p^(−es))`; the product over all places is
  `Z(ℙ¹, αp^(−s))·Z(ℙ¹, βp^(−s))` with `Z(ℙ¹, t) = 1/((1 − t)(1 − pt))`, which is `1/den(p^(1−s))` for
  `(num, den) = (1, (1 − at + pt²)(1 − (a/p)t + t²/p))`, a continuation. `L(1) = 1/(N₀·N₀/p) = p/N₀²`, so
  `Leading(L, 0, p/N₀²)` holds. For `p = 2`, `a = 1`: `N₀ = 2` and both sides are `1/2`.
- *The factor `log p` in (f).* For a base with `deg B = 2` and `A(K)/tors = ℤx`, `D(K)/tors = ℤy`,
  `h(x, y) = 2`: `Regulator(h, r)` holds for `r = 2 log p`, and weighting by `log q = 2 log p` would give
  `4 log p`. The leading term of a continuation carries `(log p)^r` (the variable `p^(1−s)` has
  `(1 − p^(1−s))/(s − 1) → log p`), and the formula must carry the same power.
- *Non-example for (c).* `L(s) = s − 1` has `Leading(L, 1, 1)` and no `Leading(L, 0, a)`: the limit at
  `r = 0` is `0`, which `a ≠ 0` excludes; this is why `Claim(A)` forces the formula to be nonzero, and
  so `Ш(A)` and both torsion groups to be finite.

### 1.2 The one-primary class

The *one-primary class* says: for every base `B`, every abelian variety `A` over `Spec K` and every
prime `ℓ` (`ℓ = p` allowed) such that `Ш(A)[ℓ^∞]` is finite, `Claim(A)` (1.1 (j)) holds.

Status: a statement (class); 4.10 proves it given six classes, 4.10 (j) given the transfer class
alone, and 5.15 from the theorem of Kato and Trihan. It is the form, for the objects of the
Conventions, of the theorem of Kato and Trihan with the passage from the product over a dense open to
BSD(A) (DivisorClassesOnSurfacesOverFiniteFields §5.3; KT03, the main theorem of Chapter I, p. 541),
with `Claim(A)` in place of BSD(A). For the Jacobian of the generic fibre of a proper map from a
regular surface with smooth geometrically connected generic fibre of index one at every place, the
finiteness of one primary part, the vanishing of `L` at `1` to order equal to the rank of `A(K)`, and the
finiteness of `Ш` with the formula are equivalent (MilneADT, III, Corollary 9.7, p. 298, with the
hypotheses stated before Proposition 9.6, p. 297). The manuscript states the finiteness of all of `Ш` and
the formula (OAI26TCD, Theorem 1.2, p. 2), proves it by another route (§13.5, pp. 73–74), names the
theorem of Kato and Trihan as its reference for the conditional form (§1, p. 2; §13.2, p. 63), and
derives the identity it needs directly so as not to use the leading-coefficient formula (§13.4, p. 70).
(OAI26lib, LFunctions/KatoTrihan.lean, the class KatoTrihan.)

*Needs:* §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; DivisorClassesOnSurfacesOverFiniteFields
§4.2.

**Checks.**

- For `A = 0`, `Ш(A) = 0`, every primary part is finite, and the class asks the values of the first
  Check of 1.1.
- *`ℓ = p` is allowed.* A primary part at `ℓ = p` is the `p`-primary part of the étale-cohomological
  `Ш(A)`, which is the flat one for the smooth `A` (DivisorClassesOnSurfacesOverFiniteFields §4.2); the
  theorem of Kato and Trihan allows it, and the class keeps it.

### Examples

The zero abelian variety; a constant elliptic curve over `𝔽_p(T)` with formula `p/N₀²`.

### Dependencies

1.1 needs DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 (bases, `Ш`),
DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 (`Ш` of a constant curve; values at the shift,
continuations, regulators of the statement file), AbelianDualityAndLifting §1.1 (groups, duality, coverage),
NeronModelsAndHeights §§2.2 and 3.4 (Néron models, `c_v`, the Lie bundle),
NeronModelsAndHeightsPartII §§2.2 and 3.3 (local polynomials, heights, witnesses) and
JacobianChallenge §E.2. 1.2 needs 1.1, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and
DivisorClassesOnSurfacesOverFiniteFields §4.2.

## Layer 2: Euler products and rational continuation

### 2.3 Point counts and the incomplete Euler product

(a) *A crude bound.* Let `Y` be a scheme, quasi-compact and locally of finite type over `𝔽_p`, of
Krull dimension at most `d`. There is `C` with `#Y(k) ≤ C·(#k)^d` for every finite field `k`, where
`Y(k)` is the set of morphisms `Spec k → Y`. If moreover `Y` is irreducible of dimension at most
`d + 1` and `j : U → Y` is an open immersion with `U` nonempty, there is `C` with
`#U(k) ≤ #Y(k) ≤ #U(k) + C·(#k)^d` for every finite field `k`.

Route (T1). `Y` is covered by finitely many affine opens `Spec R_i`, `R_i` of finite type over `𝔽_p`
and of dimension at most `d`; a morphism from `Spec k` lands in one of them, so it suffices to bound
`#Hom(R, k)` for one `R`. Noether normalisation gives a finite injective `𝔽_p[y_1, …, y_e] → R` with
`e = dim R ≤ d` (Mathlib `exists_finite_inj_algHom_of_fg`); if `R` is generated by `m` elements as a
module over it, the ring maps `R → k` over a fixed `φ : 𝔽_p[y] → k` are `k`-linearly independent maps
on `R ⊗ k`, of dimension at most `m` over `k` (Dedekind's independence of characters, Mathlib
`linearIndependent_algHom_toLinearMap`), so there are at most `m` of them and
`#Hom(R, k) ≤ m·(#k)^e ≤ m·(#k)^d`. For the second clause, the complement `Z` of `U` with its reduced
structure is quasi-compact and locally of finite type; the generic point of `Y` lies in the nonempty
open `U`, so every chain of irreducible closed subsets of `Z` lengthens by `Y` itself, and `dim Z ≤ d`;
every `k`-point of `Y` lies in `U` or factors through `Z`. The upper bound of SieveMethodsAndPrimePatterns
§5.4 (its *uniform algebraic point counts*: `#W(𝔽_q) ≤ C·q^e` for every affine variety `W` of dimension
at most `e` presented by at most `r` equations of degree at most `δ` in `n` variables) gives the first
clause too, applied to the charts base-changed to `k`. (OAI26lib, LFunctions/Count.lean, ring, affine,
bound, open_bound.)

(b) *Points over a window.* For a window `w` with open `U` and a finite field `k`, the morphisms
`Spec k → U` correspond bijectively to the pairs of an inner place `v` and a ring map `k_v → k`; and
`#Hom(k_v, 𝔽_(p^n))` is `deg v` if `deg v | n` and `0` otherwise.

Route (T1). A morphism from the spectrum of a field is a point with a map of its residue field
(Mathlib `AlgebraicGeometry.Scheme.SpecToEquivOfField`); a point of `X` is the generic point or a
closed point, and `K` is infinite (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (a)), so it
does not map to the finite `k`; the closed points of `U` are the inner places. Ring maps between
finite fields are `𝔽_p`-algebra maps, which exist exactly when `deg v | n`, and then number `deg v`
(Mathlib `FiniteField.nonempty_algHom_iff_finrank_dvd`, `FiniteField.natCard_algHom_of_finrank_dvd`).
WeilConjectures §0.2 states the same count for closed points as Frobenius orbits. (OAI26lib,
LFunctions/Closed.lean, closedEquiv.)

(c) *The incomplete Euler product.* Given the Frobenius-polynomial hypothesis: let `w` be a window of
a base with open `U`, `A` an abelian scheme over `U`, `P = (P_v)` a family with `P_v` the reverse of
the Frobenius polynomial of `A_(x_v)` at every inner place `v`, and `L` a fraction over `ℚ` with
`IsL(p, A, L)`. Then for all `z ∈ ℂ` near `0` the product over the inner places of
`P_v(z^(deg v))⁻¹` converges unconditionally to `L(z)`.

Route (T1 given the Frobenius-polynomial hypothesis). (i) The fibres of `A` have one dimension `d`
(`A` is good and `U` connected), and for every point `x` of `U` over a finite field `F` the fibre `A_x`
is an abelian variety of dimension `d`; by NeronModelsAndHeightsPartII §1.1 (b), clauses (i), (v),
its Frobenius polynomial has `2d` roots `α`, each with `|α|² ≤ 1/#F ≤ 1`, so `|tr A_x| ≤ 2d`. (ii) By
(a) for `U` (dimension one), `#U(𝔽_(p^n)) ≤ C·p^n`, so
`Σ_n Σ_(x∈U(𝔽_(p^n))) |tr A_x/n · z^n| ≤ 2dC·Σ_n (p|z|)^n < ∞` for `p|z| < 1`. (iii) Near `0`,
`Σ_n gh_n(L)/n·z^n` converges to `log L(z)` (2.4 (a)), and by `IsL` its `n`-th term is
`Σ_(x∈U(𝔽_(p^n))) tr A_x/n · z^n`; the family indexed by the pairs `(n, x)` is summable by (ii), with
sum `log L(z)`. (iv) Regroup by (b): the terms at the inner place `v` are those with `n = m·deg v`,
`deg v` of them for each `m`, and there `A_x` is the base change of `A_(x_v)` to the extension of
degree `m`, so `tr A_x = Σ_α α^m` over the roots of `P_(A_(x_v))` (NeronModelsAndHeightsPartII §1.1
(d), extension of the field). The row of `v` is therefore `Σ_m Σ_α α^m/m·(z^(deg v))^m =
Σ_α −log(1 − α z^(deg v))` for `|z| < 1` (Mathlib `Complex.hasSum_taylorSeries_neg_log`). (v)
Exponentiate (Mathlib `HasSum.cexp`): the products over finite sets of inner places of the
exponentials of the rows converge to `exp(log L(z)) = L(z)`, which is nonzero near `0` since `L(0) = 1`;
and `exp(row_v) = ∏_α (1 − α z^(deg v))⁻¹ = P_v(z^(deg v))⁻¹`, the reverse of `P_(A_(x_v))` being
`∏_α (1 − αX)` (NeronModelsAndHeightsPartII §1.1 (d)). The point counts and the Weil estimate behind
the hypothesis are DeligneWeightsAndPurity §§1.4 and 1.5. (OAI26lib, LFunctions/Euler.lean, exponential,
roots, incomplete, with the hypothesis FFPoly.Available.)

(d) *Unconditional form.* The conclusion of (c) holds with no hypothesis: NeronModelsAndHeightsPartII
§1.6 proves the Frobenius-polynomial hypothesis. (The Lean file's `incomplete_euler_product`: the window
is an open immersion of a nonempty scheme `U` into the curve of the base; the Frobenius polynomials of
the fibres of `A` at the inner places and at the morphisms from `Spec GaloisField p n` are given as
polynomials fitted to their counts, NeronModelsAndHeightsPartII §1.1 (a), which §1.6 makes unique;
and `deg v = log_p q_v`.)

*Needs:* §2.4; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
NeronModelsAndHeightsPartII §§1.1 and 1.6; FunctionFieldLeadingTerms §§1.1 and 1.26;
AbelianDualityAndLifting §1.1; WeilConjectures §0.2; DeligneWeightsAndPurity §1.5;
SieveMethodsAndPrimePatterns §5.4; Mathlib `exists_finite_inj_algHom_of_fg`,
`linearIndependent_algHom_toLinearMap`, `AlgebraicGeometry.Scheme.SpecToEquivOfField`,
`FiniteField.nonempty_algHom_iff_finrank_dvd`, `FiniteField.natCard_algHom_of_finrank_dvd`,
`Complex.hasSum_taylorSeries_neg_log`, `HasSum.cexp`, `closedPoints`, `AlgebraicGeometry.Scheme.residueField`,
`AlgebraicGeometry.Scheme.fromSpecResidueField`, `CategoryTheory.Over.pullback`, `GaloisField`, `finsum`,
`Polynomial.reverse`, `Polynomial.nextCoeff`; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`.

**Checks.**

- *The bound of (a) is in `#k`, not in `p`.* For `Y = 𝔸¹_(𝔽_p)` (`d = 1`), `#Y(𝔽_(p^n)) = p^n`, so
  `C = 1`; a bound `C·p^d` independent of `k` fails for `n ≥ 2`. For `U = 𝔾_m ⊂ Y = 𝔸¹` (`d = 0`), the
  second clause holds with `C = 1`: `#𝔸¹(k) − #𝔾_m(k) = 1 ≤ (#k)^0`.
- *Counting in (b).* For the place `v` of `ℙ¹_(𝔽_2)` at `T² + T + 1` (`deg v = 2`): two points over
  `𝔽_4` and none over `𝔽_2` or `𝔽_8`, as in WeilConjectures §0.2.
- *The zero abelian scheme.* For `A = U` every `tr A_x = 0`, so `IsL` makes every `gh_n(L) = 0` and `L`
  cross-equal to `1` (FunctionFieldLeadingTerms §1.1 (c)); every `P_v = 1`, and the product is `1 = L(z)`.
- *A constant elliptic curve on the torus.* Let `E` over `𝔽_p` have `#E(𝔽_p) = p + 1 − a` and let `α`,
  `β` be the roots of `X² − aX + p`, so that the Frobenius polynomial of `E ⊗ 𝔽_(p^e)` has the roots
  `α^(−e)`, `β^(−e)`. For `A = E × 𝕋_p` the trace sum over `𝔽_(p^n)` is `(p^n − 1)(α^n + β^n)/p^n`, which
  is `gh_n` of `L = (1 − (a/p)X + X²/p, 1 − aX + pX²)`, so `IsL(p, A, L)`; and the product over the closed
  points of `𝕋_p` of `P_v(z^(deg v))⁻¹` is `Z(𝕋_p, z/α)·Z(𝕋_p, z/β)` with `Z(𝕋_p, t) = (1 − t)/(1 − pt)`,
  which is `L(z)`. Dropping the multiplicity `deg v` of the points over `v` in the regrouping (iv) would
  give, at each place, the logarithm of `∏_ρ (1 − ρ z^(deg v))^(−1/deg v)` over the roots `ρ` of
  `P_(A_(x_v))`, the `(deg v)`-th root of the right factor, which differs from it at every place of degree
  `> 1`, `P_v` having degree `2`. For `E : y² + y = x³` over `𝔽_2` (three points, `a = 0`,
  `α² = β² = −2`) and the place `T² + T + 1` of degree `2`, `ρ = −1/2` twice: the right factor is
  `(1 + z²/2)^(−2)`, which is `64/81` at `z = 1/2`, and the multiplicity-free one is `(1 + z²/2)^(−1)`,
  which is `8/9` there.

### 2.4 Ghost components and positivity

Let `F` be a fraction over `ℂ` (respectively `ℝ`, `ℚ`), with `num(0) = den(0) = 1`.

(a) Near `0`, `Σ_n gh_n(F)/n·z^n` converges to `log F(z)`. If the series converges for every `|z| < r`,
then `den(z)·exp(Σ_n gh_n(F)/n·z^n) = num(z)` for every `|z| < r`.

(b) If `|gh_n(F)| ≤ C` for all `n`, the series of (a) converges for `|z| < 1`; and for `F` over `ℝ`,
`F(x) ≥ 0` for real `|x| < 1`.

(c) If `(r, a)` is a lead of `F`, then `F(z)/(1 − z)^r → a` as `z → 1`, `z ≠ 1`. If `F(1) ≠ 0`, then
`(0, F(1))` is a lead of `F`. Both hold, with the same words, for fractions over every topological field.

(d) Over `ℝ`: if `(r, a)` is a lead of `F` and `|gh_n(F)| ≤ C` for all `n`, then `a > 0`. The same
holds over `ℚ`.

(e) *Removal of a positive factor.* Over `ℚ`: if `(r, a)` is a lead of `F`, `G` is a fraction with
`G(1) > 0`, `C ≥ 0`, and `|gh_n(F) + gh_n(G)| ≤ C` for all `n > 0`, then `a > 0` (the Lean file's
`lead_pos_of_bounded_ghost_add`; (d) over `ℚ` is the case `G = 1`).

Route (T1). (a) `F(0) = 1` lies in the slit plane, so `log F` is analytic at `0` with derivative
`F′/F`; the coefficient of `X^(n−1)` in the Taylor series of `F′/F` is `gh_n(F)` (`n ≥ 1`), so the
`n`-th Taylor coefficient of `log F` is `gh_n(F)/n` (and `0` at `n = 0`), and the Taylor series of an
analytic function converges to it near `0` (Mathlib `Complex.hasSum_taylorSeries_on_ball`). The sum `g`
of the series is analytic on the disc of radius `r`; `den·exp(g)` and `num` are analytic there and agree
near `0`, where `g = log F` and `den ≠ 0`, so they agree on the connected disc (Mathlib
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`). (b) `|gh_n/n·z^n| ≤ C·|z|^n`. For real
`|x| < 1` apply (a) to the image of `F` over `ℂ`, ghost components commuting with ring maps
(FunctionFieldLeadingTerms §1.1 (b)): `den(x)·exp(g(x)) = num(x)` with `g(x)` real; where `den(x) ≠ 0`,
`F(x) = exp(g(x)) > 0`, and where `den(x) = 0`, `F(x) = 0` by the convention. (c) With
`num = (1 − X)^m P`, `den = (1 − X)^n Q`, `F(z)/(1 − z)^r = P(z)/Q(z)` for `z ≠ 1` near `1`, and
`P/Q` is continuous at `1`; for `F(1) ≠ 0` take `m = n = 0`. (d) By (c) over `ℝ`, `F(x)/(1 − x)^r → a`
as `x ↑ 1`, each value `≥ 0` by (b) since `1 − x > 0`; so `a ≥ 0`, and `a ≠ 0` (FunctionFieldLeadingTerms
§1.3 (a)). Over `ℚ` map to `ℝ`. (e) `gh_n(F·G) = gh_n(F) + gh_n(G)` and `gh_0 = 0`; `(0, G(1))` is a
lead of `G` by (c), so `(r, a·G(1))` is a lead of `F·G` (FunctionFieldLeadingTerms §1.3 (a)); (d) gives
`a·G(1) > 0`, hence `a > 0`. (OAI26lib, LFunctions/Analytic.lean, eventually_hasSum_log, exp_sum_eq,
summable_of_bounded_ghost, eval_nonneg_of_bounded_ghost, IsLead.tendsto, IsLead.pos, IsLead.pos_rat,
lead_of_nonzero, IsLead.pos_rat_mul.)

*Needs:* FunctionFieldLeadingTerms §§1.1 and 1.3 (clause (a) of the second); Mathlib
`Complex.hasSum_taylorSeries_on_ball`, `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

**Checks.**

- *Euler factor.* For `F = (1, 1 − X)`, `gh_n = 1` for `n ≥ 1`, the series is `Σ z^n/n = −log(1 − z)`,
  and `den·exp = (1 − z)·(1 − z)⁻¹ = 1 = num` on `|z| < 1`.
- *Boundedness is needed in (b) and (d).* `F = (1 − 2X, 1)` has `gh_n = −2^n`, unbounded, `F(0.9) =
  −0.8 < 0`, and lead `(0, −1)`.
- *Two signs.* `F = (1 + X, 1)` has `gh_n = (−1)^(n−1)`, bounded, `F(x) = 1 + x ≥ 0` on `(−1, 1)` and
  lead `(0, 2)`; `F = (1 − X, 1)` has `gh_n = −1` and lead `(1, 1)`, with `F(x)/(1 − x) = 1`.
- *`G(1) > 0` is needed in (e).* For `F = (1 − 2X, 1)` and `G = F⁻¹ = (1, 1 − 2X)`,
  `gh_n(F) + gh_n(G) = 0` is bounded but `G(1) = −1 < 0`, and the lead of `F` is `(0, −1)`.

### 2.5 Continuation in `q^(1−s)` and the leading term

For a base `B`, a family `P = (P_v)` in `ℚ[X]` over all places and a fraction `F` over `ℚ`, `Germ(P, F)`
says that for all `z ∈ ℂ` near `0` the product over all places of `P_v(z^(deg v))⁻¹` converges
unconditionally to `F(z)` (the Lean file's `Germ`, for any index set with a degree).

(a) *Rotation.* For `d > 0`, `ζ ∈ ℂ` a primitive `d`-th root of unity, `Q ∈ ℚ[X]` and `z ∈ ℂ`:
`Σ_(i<d) Q(ζ^i z) = d·(contract_d Q)(z^d)`, where `contract_d Q` keeps the coefficients of the exponents
divisible by `d` (Mathlib `Polynomial.contract`). The same identity holds over every domain `R`
containing a primitive `d`-th root of unity, for `Q ∈ R[X]` and `z ∈ R`, and the case above follows.

(b) If `Germ(P, F)`, then with `N = contract_(deg B)(num F)` and `D = contract_(deg B)(den F)`,
`Continuation(P, N, D)` holds (1.1 (b)).

(c) If `Germ(P, F)`, `Continuation(P, N′, D′)` for some `N′`, `D′`, `r ∈ ℕ` and `(r, a)` is a lead of `F`
with `a ∈ ℚ`, then `Leading(L′, r, a·(log p)^r)` with `L′(s) = N′(q^(1−s))/D′(q^(1−s))`.

(d) *General form.* Let `p > 1` be an integer, `V` a set with a degree `deg : V → ℕ`, every
`deg v` positive and divisible by one `e > 0`, `P = (P_v)` a family in `ℚ[X]`, and put `q = p^e`,
`q_v = p^(deg v)`. Define `Germ` and `Continuation` with these data. Then (b) and (c) hold with
`contract_e` in place of `contract_(deg B)` (the Lean file's `continuation_of_germ` and
`leading_of_germ`); (b) and (c) are the case of the places of a base, `p` its characteristic and
`e = deg B`.

Route (T1). (a) Compare the coefficients of `X^n`: `Σ_(i<d) ζ^(in)` is `d` if `d | n` and `0` otherwise,
a geometric sum in the domain `R`. (b) Put `z(s) = p^(1−s)`; `|z(s)| = p^(1−Re s) → 0` as `Re s → ∞`,
`q^(1−s) = z(s)^(deg B)` and `q_v^(1−s) = z(s)^(deg v)`. Every `deg v` is divisible by `deg B`
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (a)), so the Euler product at `ζz` is the one at
`z` when `ζ^(deg B) = 1`; hence near `0`, `num(ζ^i z) = den(ζ^i z)·F(z)` for each `i < deg B`, and summing
with (a) over a primitive root of unity in `ℂ`, `N(z^(deg B)) = D(z^(deg B))·F(z)`. `D(0) = 1`, so `D ≠ 0`
and `D(z(s)^(deg B)) ≠ 0` for `Re s` large; there `L(s) = N(q^(1−s))/D(q^(1−s))` equals `F(z(s)) ≠ 0`,
the Euler product converges to it, and no factor vanishes, since a zero factor makes the inverse `0`
and the product `0 ≠ L(s)`. (c) The four functions `N′(q^(1−s))`, `D′(q^(1−s))`, `num(z(s))`,
`den(z(s))` are entire in `s`. On a right half-plane the product converges both to `L′(s)` and to
`F(z(s))`, so `N′(q^(1−s))·den(z(s)) = num(z(s))·D′(q^(1−s))` on a nonempty open set, hence everywhere
(identity theorem); `D′(q^(1−s))` and `den(z(s))` are not identically `0`, so they vanish nowhere on a
punctured neighbourhood of `1` (Mathlib `AnalyticAt.eventually_eq_zero_or_eventually_ne_zero`), and
there `L′(s) = F(z(s))`. `z(1) = 1` and `z′(1) = −log p ≠ 0`, so `z(s) ≠ 1` for `s ≠ 1` near `1` and
`(1 − z(s))/(s − 1) → log p`. Then `L′(s)/(s − 1)^r = F(z)/(1 − z)^r·((1 − z)/(s − 1))^r → a·(log p)^r`
by 2.4 (c), and `a·(log p)^r ≠ 0`. (d) The same words, with `e` for `deg B`. (OAI26lib,
LFunctions/Continue.lean, Germ, rotation, descend, shift, Germ.continuation, unique, Germ.leading.)

*Needs:* §§1.1 and 2.4; DivisorClassesOnSurfacesOverFiniteFields §10.4;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
FunctionFieldLeadingTerms §§1.1 and 1.3 (clause (a) of each); Mathlib `Polynomial.contract`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, `AnalyticAt.eventually_eq_zero_or_eventually_ne_zero`,
`HasProd`.

**Checks.**

- *Rotation.* `d = 2`, `ζ = −1`, `Q = 1 + X + X²`: `Q(z) + Q(−z) = 2 + 2z² = 2·(1 + z²)`, and
  `contract_2 Q = 1 + X`. For `d = 1`, `contract_1 Q = Q`.
- *Two normalisations of the leading term agree.* Let `deg B = 2` (`q = p²`) and `F = (1 − X², 1)`,
  with lead `(1, 2)`. Then `N = contract_2(1 − X²) = 1 − X`, `D = 1`, `L′(s) = 1 − q^(1−s)`, and
  `L′(s)/(s − 1) → log q = 2 log p = a·(log p)^1` with `a = 2`. The lead of `(N, D)` is `(1, 1)` and
  `1·log q` is the same number; the mixture `2·log q = 4 log p` is wrong.
- *Contraction is needed in (b).* With `deg B = 2` and `F = (1, 1 − X²)`, the pair `(1, 1 − X²)` read in
  `q^(1−s) = z²` gives `1/(1 − z⁴) ≠ F(z)`; the contracted pair `(1, 1 − X)` gives `1/(1 − z²) = F(z)`.
- *The zero quotient is not a continuation.* For every `P_v = 1`, `Germ(P, 1)` holds and `(1, 1)` is the
  continuation of (b); `(0, 1)` is not one, `L(s) = 0` violating `L(s) ≠ 0`
  (DivisorClassesOnSurfacesOverFiniteFields §10.4, Checks).

### Examples

The Euler factor `1/(1 − X)`; the incomplete L-fraction of a constant elliptic curve over `𝕋_p`; the
complete fraction `1/((1 − aX + pX²)(1 − (a/p)X + X²/p))` of a constant elliptic curve over `ℙ¹`, whose
value at `1` is `p/N₀²`.

### Dependencies

2.3 needs 2.4 (the logarithm of a fraction), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1
(windows, places, degrees), NeronModelsAndHeightsPartII §§1.1 and 1.6 (Frobenius polynomials, traces,
extension of the field, the hypothesis), FunctionFieldLeadingTerms §§1.1 and 1.26 (fractions, ghost
components, `IsL`), AbelianDualityAndLifting §1.1 (abelian schemes), WeilConjectures §0.2 (closed points
as Frobenius orbits), DeligneWeightsAndPurity §1.5 (point counts of abelian varieties) and
SieveMethodsAndPrimePatterns §5.4 (uniform point counts). 2.4 needs FunctionFieldLeadingTerms §§1.1 and
1.3 (fractions, ghost components under ring maps and products, leads). 2.5 needs 1.1, 2.4,
DivisorClassesOnSurfacesOverFiniteFields §10.4, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 and
FunctionFieldLeadingTerms §§1.1 and 1.3 (fractions and leads).

## Layer 3: The sign over the torus

### 3.6 Point counts on the torus

Let `d ≥ 0` and `k` a finite field of characteristic `p`.

(a) Let `S` be a scheme, `A` an abelian scheme over `S` with every fibre of relative dimension `d`, and
`x ∈ S(k)` with fibre `A_x`. Given the Frobenius-polynomial hypothesis,
`|#A_x(k)/(#k)^d − (1 − tr A_x)| ≤ 3^(2d)/#k`; here `tr A_x` is rational, the trace of
NeronModelsAndHeightsPartII §1.1 (a).

(b) For `A` an abelian scheme over `𝕋_p` of relative dimension `d`, given the Frobenius-polynomial
hypothesis, `|#A(k)/(#k)^d − (#k − 1 − Σ_(x∈𝕋_p(k)) tr A_x)| ≤ 3^(2d)`, where `#A(k)` counts the
morphisms from `Spec k` to the total space.

(c) *General form.* For every scheme `S` with finitely many `k`-points and every abelian scheme `A` over
`S` with fibres of relative dimension `d`, `|#A(k)/(#k)^d − (#S(k) − Σ_(x∈S(k)) tr A_x)| ≤ #S(k)·3^(2d)/#k`,
with no hypothesis (NeronModelsAndHeightsPartII §1.6); (b) is the case `S = 𝕋_p`, `#𝕋_p(k) = #k − 1`.

Route (T1 given the Frobenius-polynomial hypothesis). (a) By NeronModelsAndHeightsPartII §1.1 (b),
`#A_x(k)/(#k)^d = ∏_α (1 − α)` over the `2d` roots, each `|α| ≤ ρ := (#k)^(−1/2) ≤ 1`, and `tr A_x = Σ α`.
For a multiset `S` of `n` complex numbers of absolute value at most `ρ ≤ 1`,
`|∏(1 − α) − (1 − Σα)| ≤ 3^n ρ²`, by induction: with `x = ∏_S (1 − α)` and `s = Σ_S α`,
`(1 − a)x − (1 − a − s) = (1 − a)(x − (1 − s)) + a s`, `|1 − a| ≤ 2` and `|s| ≤ nρ ≤ 3^n ρ`, so the bound
is `2·3^n ρ² + ρ·3^n ρ = 3^(n+1) ρ²`; take `n = 2d`, `ρ² = 1/#k`. (b) and (c): `#A(k) = Σ_(x∈S(k)) #A_x(k)`,
and the error is the sum of the errors of (a). For `𝕋_p`, `𝕋_p(k) = k^×`, so `(#k − 1)·3^(2d)/#k ≤ 3^(2d)`.
(OAI26lib, LFunctions/Sign.lean, product_estimate, fiber_estimate, total_estimate.)

*Needs:* NeronModelsAndHeightsPartII §§1.1 and 1.6; NeronModelsAndHeights §1.1;
AbelianDualityAndLifting §1.1.

**Checks.**

- *An elliptic curve.* For `E` over `𝔽_q` with `#E = q + 1 − a`, `tr E = a/q` and
  `#E/q − (1 − a/q) = 1/q ≤ 9/q`. The trace `a` in place of `a/q` would give `#E/q − (1 − a)`, which is
  unbounded as `q` grows with `a ≈ 2√q`.
- *The induction.* For `S = {ρ, ρ}` with `ρ = 1/2`, `∏(1 − α) = 1/4`, `1 − Σα = 0`, and
  `1/4 ≤ 3²·(1/4)`.
- *`d = 0`.* `A = S`, `#A_x = 1`, `tr = 0`: the error `|1 − (1 − 0)|` vanishes, and the estimate of (a)
  reads `0 ≤ 1/#k`, the bound being kept coarse rather than exact.
- *The constant elliptic curve over the torus.* For `A = E × 𝕋_p`, `#A(𝔽_(p^n))/p^n = (p^n + 1 − a_n)(p^n − 1)/p^n`
  and `#k − 1 − Σ tr = (p^n − 1)(1 − a_n/p^n)`; the difference is `(p^n − 1)/p^n ≤ 1 ≤ 9`.

### 3.7 The degree-one correction

(a) Assume the Picard-variety class (the statement of DivisorClassesOnSurfacesOverFiniteFieldsPartII
§3.8 (b)) and the Frobenius-polynomial hypothesis. Let `k` be finite, `Ω` algebraically closed, `X`
smooth, projective and geometrically connected over `k` with a `k`-point, `i : k → Ω`, `Y = X ⊗_k Ω`
with `Y → Spec Ω` universally closed, `σ(a) = a^(#k)` on `Ω`, and `ℓ` a prime invertible in `k` with
`H¹(Y, ℚ_ℓ)` finite-dimensional. Then there are `f : Y → Y` and a fraction `L` over `ℚ` such that `f`
lies over `Spec σ` and over the identity of `X`, `L(1) > 0`, and
`gh_n(L) = −(#k)^n·tr((f^* | H¹(Y, ℚ_ℓ))^n)` in `ℚ_ℓ` for every `n > 0`.

(b) *Unconditional form.* The conclusion of (a) holds with neither class as a hypothesis: the
Picard-variety class is DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 (b), and the
Frobenius-polynomial hypothesis is NeronModelsAndHeightsPartII §1.6; and `H¹(Y, ℚ_ℓ)` is
finite-dimensional for every `ℓ` invertible in `k` (EtaleCohomologyFoundations §§F.3 and F.4.5).

Route (T1 given the classes). Take `f` the base change of the identity of `X` along `Spec σ`. The
Picard-variety class gives an abelian variety `A` over `k` and an injective map `g : A(Ω) → Pic(Y)`,
compatible with `σ` (transport of points against pullback by `f`), whose image contains `m` times every
torsion class for some `m ≠ 0`. Then `g` induces a bijection of rational Tate modules
`V_ℓ A(Ω) → V_ℓ Pic(Y)`: injective since `g` is, and onto because `m·y` lifts level by level and one
divides by `m` in `V_ℓ`; it carries the map `T` induced by `σ` on `V_ℓ A(Ω)` to pullback by `f`. Kummer
step: `Γ(Y, O_Y) = Ω` (`Y` proper, connected and reduced over the algebraically closed `Ω`), so its
units are `ℓ`-divisible, and the Kummer sequences (SchemeAndStackFoundations §2.11, `ℓ` invertible)
give isomorphisms `H¹(Y, μ_(ℓ^n)) → Pic(Y)[ℓ^n]`, compatible in `n` and with pullback by `f`; in the
limit, after inverting `ℓ`, `H¹(Y, ℚ_ℓ(1)) ≅ V_ℓ Pic(Y)`. A compatible system `(z_n)` of primitive
`ℓ^n`-th roots of unity in `Ω` identifies `ℤ/ℓ^n` with `μ_(ℓ^n)`, hence `H¹(Y, ℚ_ℓ)` with `H¹(Y, ℚ_ℓ(1))`;
as `f` lies over `Spec σ` and `σ(z_n) = z_n^(#k)`, pullback by `f` on the twisted side is `#k·f^*` on
`H¹(Y, ℚ_ℓ)`. So `#k·f^*` is conjugate to `T`. By NeronModelsAndHeightsPartII §1.1 (d) the
characteristic polynomial of `T` is the arithmetic polynomial of `A`, whose value at `1` is `#A(k) > 0`.
The fraction `L` of the reverse of the arithmetic polynomial has `gh_n(L) = −tr(T^n) = −(#k)^n·tr((f^*)^n)`
(FunctionFieldLeadingTerms §1.2) and `L(1) = #A(k)`. (OAI26lib, LFunctions/Correction.lean,
bijective_tate, rdim, ghost, correction; KummerCohomology/AdicCoord.lean, expQ, semilinear_expQ;
KummerCohomology/PicTate.lean, toPicQ, toPicQ_pull, toPicQ_bijective.)

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8; NeronModelsAndHeightsPartII §§1.1 and 1.6;
FunctionFieldLeadingTerms §§1.1 and 1.2 (clause (a) of the first); SchemeAndStackFoundations §§2.1 and 2.11;
EtaleCohomologyFoundations §§F.3 and F.4.5; Tau Ceti `TauCeti.TateModule`.

**Checks.**

- *An elliptic curve.* For `X = E` over `𝔽_p` with `#E(𝔽_p) = p + 1 − a`, the Picard variety is `E`,
  `L = (1 − aX + pX², 1)`, `L(1) = #E(𝔽_p) > 0`, and `gh_n(L) = −(α^n + β^n)` for the roots `α`, `β` of
  `X² − aX + p`. The eigenvalues of `f^*` on `H¹` are `1/α`, `1/β`, and
  `p^n(α^(−n) + β^(−n)) = α^n + β^n` since `αβ = p`. With the geometric Frobenius in place of `f^*` the
  right side would be `−p^n(α^n + β^n)`, of size `p^(3n/2)`, while `gh_n(L)` has size `p^(n/2)`: the two
  differ by the factor `p^n` with which 3.8 separates the degree-one term from the main term `#K`.
- *Degenerate cases.* For `X = Spec k` or `X = ℙ¹_k`, the Picard variety is `0`, `H¹ = 0`, `L = (1, 1)`
  and `L(1) = 1 > 0`.

### 3.8 Two main terms for a smooth projective variety

(a) *The class of Weil's theorems* has three fields, each quantified over primes `ℓ` invertible in the
field:

- *high*: for `X` smooth projective of relative dimension `d` over an algebraically closed field,
  `H^i(X, ℚ_ℓ) = 0` for `i > 2d`;
- *semi*: for such `X` in characteristic `p`, `n > 0`, `σ` an endomorphism of the field with
  `σ(x)^(p^n) = x` for all `x`, and `f : X → X` lying over `Spec σ`, the set of `σ`-semilinear fixed points
  (sections `x` of `X` over the field with `f∘x = x∘Spec σ`) is finite, and its number is
  `Σ_(i≤2d) (−1)^i tr(f^* | H^i(X, ℚ_ℓ))`;
- *arith*: for `k` finite, `X` smooth projective of relative dimension `d` over `k`, `Ω` algebraically
  closed with `i : k → Ω`, `Y = X ⊗_k Ω`, `σ(a) = a^(#k)` on `Ω` and `f : Y → Y` over the identity of `X`
  and over `Spec σ`: `Σ_(i≤2d) (−1)^i tr(f^* | H^i(Y, ℚ_ℓ)) = #X(k)/(#k)^d`, and for every `i` with
  `H^i(Y, ℚ_ℓ)` finite-dimensional, every root `x` of the characteristic polynomial of `f^*` on `H^i`,
  under every ring map `ℚ_ℓ → ℂ`, has `|x|² = (#k)^(−i)`.

(b) Given the class of Weil's theorems, the Frobenius-polynomial hypothesis, the Picard-variety class
and the finiteness class of étale cohomology (every `H^i(Y, ℚ_ℓ)` of a proper `Y` over an algebraically
closed field is finite-dimensional): for `X` smooth, projective and geometrically connected of relative
dimension `d + 1` over `𝔽_p` with an `𝔽_p`-point, there are a fraction `L` over `ℚ` with `L(1) > 0` and
`C ≥ 0` such that for every finite field `K` of characteristic `p` and every `n > 0` with `#K = p^n`,
`|#X(K)/(#K)^d − (#K + gh_n(L))| ≤ C`.

(c) *General form.* For every finite field `k` with `q` elements and every `X` smooth, projective and
geometrically connected of relative dimension `d + 1` over `k` with a `k`-point, with no hypothesis,
there are a fraction `L` over `ℚ` with `L(1) > 0` and `C ≥ 0` such that, for every `n > 0` and the
extension `k_n` of `k` of degree `n`, `|#X(k_n)/q^(nd) − (q^n + gh_n(L))| ≤ C`, with `X(k_n)` the
`k`-morphisms `Spec k_n → X` (the Lean file's `two_main_terms`, with `#X(k_n)` its `pointCount`, read
for every finite field extension of `k`). The four classes of (b) are theorems: arith is
DeligneWeightsAndPurity §4.8, read in the cohomology of the Conventions through
EtaleCohomologyFoundations §§F.4.2 and F.4.5, high is EtaleCohomologyFoundations §F.3.0, the
Frobenius-polynomial hypothesis is NeronModelsAndHeightsPartII §1.6, the Picard-variety class is
DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 (b), and finiteness is EtaleCohomologyFoundations
§§F.3 and F.4.5. (b) is the case `k = 𝔽_p`.

(d) *The class of Weil's theorems holds.* high: EtaleCohomologyFoundations §F.3.0 gives
`H^i(X, ℤ/ℓ^n) = 0` for `i > 2d = 2 dim X`, hence the limit and `H^i(X, ℚ_ℓ)` vanish. semi: put
`g = F_X^n ∘ f`, with `F_X` the absolute `p`-Frobenius of `X`; it lies over the identity of the field,
since `σ` inverts the `p^n`-th power, and acts on cohomology as `f^*`, absolute Frobenius acting as the
identity (EtaleCohomologyFoundations §F.10.2); naturality of absolute Frobenius makes the
`σ`-semilinear fixed points of `f` the fixed points of `g`; `g` has zero differential, so its fixed
locus is finite and étale over the field, and the Lefschetz–Verdier formula for the graph of `g`, whose
local term at an isolated fixed point is the stalk trace `1` (GL2AutomorphicRepresentationsAndTransfer
§§R17.6.3a and R17.6.3b), counts them by the alternating trace. arith: DeligneWeightsAndPurity §4.8,
whose statement is arith for `X` of pure dimension `d`.

Route of (b) (T1 given the classes and 3.7). Choose `ℓ ≠ p` and the arithmetic Frobenius `σ(a) = a^p` on
an algebraic closure `Ω` of `𝔽_p`; take `f` and `L` from 3.7 (every `H^i(Y, ℚ_ℓ)` is finite-dimensional
by the finiteness class). For `K` with `p^n` elements let `Z = X ⊗ K`, so `#X(K) = #Z(K)`, and let
`g = f^n`, which lies over the identity of `Z` and over `σ^n`, with `g^* = (f^*)^n` on cohomology
(OAI26lib, LFunctions/Arith.lean, arith_power_lift). Write `t_i = tr(g^* | H^i)`, `s_i = (−1)^i t_i`,
`q = #K`, `N = #Z(K)`. By arith in relative dimension `d + 1`, `Σ_(i≤2d+2) s_i = N/q^(d+1)`; `t_0 = 1`
(`H⁰` is spanned by the unit class, which `g^*` fixes); by 3.7, `gh_n(L) = −q·t_1`. Hence
`N/q^d − (q + gh_n(L)) = q·Σ_(i<2d+1) s_(i+2)`. For `i ≥ 2` the roots of the characteristic polynomial on
`H^i` have absolute value `q^(−i/2) ≤ 1/q`, so `q·|t_i| ≤ dim H^i`, the trace being the sum of the roots;
take `C = Σ_(i<2d+1) dim H^(i+2)(Y, ℚ_ℓ)`, independent of `n`. Route of (c): the same words over `k`, with
`σ(a) = a^q` and `k_n` for `K`. (OAI26lib, KummerCohomology/Weil.lean, semiFixed, ArithResults, the class
Weil; LFunctions/MainTerms.lean, trace_le, trace_zero, estimate, two_terms.)

Status of (b): T1 given the class of Weil's theorems, the Picard-variety class, the Frobenius-polynomial
hypothesis, the finiteness class and 3.7. The class of Weil's theorems is closed in the formal library
from its orientation, cycle-class, fixed-point, purity and proper-base-change classes (5.14), with the
weight statement that TwistedBundlesAndHermitianPencils §5.1 uses (DeligneWeightsAndPurity §§0.12 and
1.7, purity of `H¹` of a curve; DeligneWeightsAndPurity §4.3 is the statement for every smooth projective
variety).

*Needs:* §3.7; DeligneWeightsAndPurity §§4.3 and 4.8; EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2,
F.4.5 and F.10.2; GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b; NeronModelsAndHeightsPartII §1.6;
DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8; FunctionFieldLeadingTerms §1.1 (clause (a)); Mathlib
`AlgebraicGeometry.SmoothOfRelativeDimension`, `AlgebraicGeometry.GeometricallyConnected`; Tau Ceti
`TauCeti.AlgebraicGeometry.IsProjective`.

**Checks.**

- *`ℙ¹ × ℙ¹` (`d = 1`).* `H⁰`, `H⁴` and `H²` of dimensions `1`, `1`, `2`, odd degrees `0`; the Picard
  variety is `0`, `L = 1`, and `#X(K)/q − q = (q + 1)²/q − q = 2 + 1/q`, bounded by
  `C = dim H² + dim H⁴ = 3`.
- *A curve (`d = 0`).* `#X(K) = q + 1 − Σ α_i^n` with `α_i` the roots of the arithmetic polynomial of
  the Jacobian, `gh_n(L) = −Σ α_i^n`, and the difference is `1 = dim H²`.
- *arith with the witness of the Conventions.* For `X = ℙ¹_k` (`d = 1`) the alternating trace is
  `1 + 1/q = (q + 1)/q`. The geometric normalisation would give `1 + q`, which is the count `#ℙ¹(k)`
  itself, not divided by `q^d`.
- *semi on a point.* For `X = Spec Ω` there is one semilinear fixed point and `H⁰ = ℚ_ℓ`, trace `1`.

### 3.9 Smooth quasi-projective varieties and the sign

(a) With the classes of 3.8 (b) and the resolution class (the statement (R₀)_k of
ResolutionInPositiveCharacteristic §8.1 for `k = 𝔽_p`): for `U` quasi-projective, geometrically
connected and smooth of relative dimension `d + 1` over `𝔽_p` with an `𝔽_p`-point, the conclusion of
3.8 (b) holds for `U`.

(b) *The class of the sign on the torus* (FunctionFieldLeadingTerms §1.5 (b): for every prime `p`, every
abelian scheme `A` over `𝕋_p`, every `L` with `IsL(p, A, L)` and every lead `(r, a)` of `L`, `a > 0`)
holds given the class of Weil's theorems, the Frobenius-polynomial hypothesis, the Picard-variety class,
the finiteness class and the resolution class.

(c) *General form.* For every finite field `k` for which (R₀)_k of ResolutionInPositiveCharacteristic
§8.1 holds, the conclusion of 3.8 (c) holds for every `U` quasi-projective, geometrically connected and
smooth of relative dimension `d + 1` over `k` with a `k`-point, with no other hypothesis; and the class
of the sign on the torus holds given (R₀)_(𝔽_p) for every prime `p` alone (3.8 (c), (d)): for each prime
`p`, (R₀)_(𝔽_p) gives the statement of (b) for that `p` (the Lean file's `sign_on_torus`, with the
Frobenius polynomials of the fibres given as polynomials fitted to their counts,
NeronModelsAndHeightsPartII §1.1 (a)).

Route (T1 given the classes). (a) `U` is smooth, hence regular, with integral local rings, and connected;
so it is irreducible and integral. ResolutionInPositiveCharacteristic §9.4 (c), given (R₀)_(𝔽_p), gives a
dense open immersion `U → Y` with `Y` integral, smooth and projective over `𝔽_p`, of relative dimension
`d + 1` at every point (locally constant on the connected `Y`). `Y` is geometrically connected: for a field
extension `K/𝔽_p`, `U_K → Y_K` is dominant, flat base change preserving the scheme-theoretic density of a
quasi-compact map into a reduced target, so `Y_K` is the closure of the connected image. The point of `U`
gives a point of `Y`. 3.8 (b) gives `L`, `C` for `Y`; 2.3 (a) for `U ⊂ Y` (`Y` irreducible of dimension
`d + 1`) gives `D` with `#U(K) ≤ #Y(K) ≤ #U(K) + D·(#K)^d`; so (a) holds with `C + D`. (b) Let `X` be the
total space of `A`, with `X → 𝕋_p → Spec 𝔽_p`. `𝕋_p` is geometrically irreducible and quasi-projective
over `𝔽_p`; `A → 𝕋_p` is projective and smooth with geometrically connected fibres; so `X` is
quasi-projective, geometrically connected and smooth of relative dimension `d + 1` (`d` the relative
dimension of `A`, constant on `𝕋_p`; the torus is open in the line), and the zero section at `T = 1` is an
`𝔽_p`-point. (a) gives `F` with `F(1) > 0` and `C`. For `n > 0` and `K = 𝔽_(p^n)`, `q = p^n`:
`gh_n(L) = Σ_(x∈𝕋_p(K)) tr A_x` by `IsL`; 3.6 (b) gives `|#X(K)/q^d − (q − 1 − gh_n(L))| ≤ 3^(2d)`, and (a)
gives `|#X(K)/q^d − (q + gh_n(F))| ≤ C`; so `|gh_n(L) + gh_n(F)| ≤ C + 3^(2d) + 1`, and 2.4 (e) gives `a > 0`.
(c) The same routes with 3.8 (c) in place of 3.8 (b) and 3.6 (c). (OAI26lib, LFunctions/NonProper.lean,
geom_target, smooth_qp; LFunctions/Special.lean, the class GmSign; LFunctions/Sign.lean, line_geom and the
instance.)

The route above, bounded ghost components after removing a positive factor, is the formal library's. The
manuscript fixes the sign of its own leading value otherwise: its factor `R` is positive because Frobenius
has finite order on the Lang–Néron group (OAI26TCD, §13.2, p. 63), and `N(1/q)` is positive by purity and
the conjugate pairing of the roots (§13.5, p. 74); it has no estimate by point counts of a total space.
Status: T1 given the classes; the instance (b) is proved in the collection's Lean development (the closed
term GmSign.functionBSD of the assembly file, from the five classes).

*Needs:* §§2.3, 2.4, 3.6 and 3.8; ResolutionInPositiveCharacteristic §§8.1 and 9.4;
FunctionFieldLeadingTerms §§1.5 and 1.26 (clause (b) of the first); NeronModelsAndHeightsPartII §1.1;
NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1; Mathlib `LaurentPolynomial`, `GaloisField`,
`finsum`, `CategoryTheory.Over.pullback`, `Polynomial.nextCoeff`; Tau Ceti
`TauCeti.AlgebraicGeometry.AbelianScheme`, `AlgebraicGeometry.Scheme.IsProjectiveOver`.

**Checks.**

- *The constant elliptic curve on the torus.* `X = E × 𝕋_p ⊂ Y = E × ℙ¹`, the Picard variety of `Y` is
  `E`, `F = (1 − aX + pX², 1)` with `gh_n(F) = −a_n` (`a_n = α^n + β^n`), and `gh_n(L) = (p^n − 1)a_n/p^n`
  for the torus fraction `L` of 2.3; `gh_n(L) + gh_n(F) = −a_n/p^n`, bounded by `2`, and the lead of `L`
  is `(0, 1/p)`, positive.
- *Removing the factor is needed.* `gh_n(L)` alone is `(p^n − 1)a_n/p^n`, of size up to `2p^(n/2)`: 2.4 (d)
  does not apply to `L` directly.
- *The zero abelian scheme.* `A = 𝕋_p`, `X = 𝕋_p`, `d = 0`; `F = (1, 1)` (the Picard variety of `ℙ¹` is
  `0`), `L` cross-equal to `1` with lead `(0, 1)`.

### Examples

An elliptic curve over `𝔽_p` with its degree-one correction; `ℙ¹ × ℙ¹` for the two main terms; the
constant elliptic curve over the torus, with lead `(0, 1/p)`.

### Dependencies

3.6 needs NeronModelsAndHeightsPartII §§1.1 and 1.6, NeronModelsAndHeights §1.1 (the torus) and
AbelianDualityAndLifting §1.1. 3.7 needs DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 (the Picard
variety), NeronModelsAndHeightsPartII §§1.1 and 1.6, FunctionFieldLeadingTerms §§1.1 and 1.2 (fractions,
determinant fractions), SchemeAndStackFoundations §§2.1 and 2.11 (pullback, Kummer sequences) and
EtaleCohomologyFoundations §§F.3 and F.4.5. 3.8 needs 3.7, DeligneWeightsAndPurity §§4.3 and 4.8 (purity;
Weil's theorems in the arithmetic normalisation), EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5
and F.10.2, GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b, NeronModelsAndHeightsPartII
§1.6, DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 and FunctionFieldLeadingTerms §1.1. 3.9 needs
2.3, 2.4, 3.6, 3.8, ResolutionInPositiveCharacteristic §§8.1 and 9.4, FunctionFieldLeadingTerms §§1.5 and
1.26 (the class of the sign, `IsL`), NeronModelsAndHeightsPartII §1.1 (fitted polynomials, traces),
NeronModelsAndHeights §1.1 and AbelianDualityAndLifting §1.1.

## Layer 4: The deductions

The deduction of 4.10 runs through families over windows: the leading-term statement of a family
(4.16) is the form of the formula for the incomplete L-function of its abelian scheme, and the transfer
class (4.17) carries a statement proved for every family with that property to every abelian variety
over the function field. Sections 4.16 and 4.17 come first in the text.

### 4.16 The leading value and the leading-term statement of a family

Let `B` be a base with function field `K`, `w` a window of `B` with open `U`, and `f` a family over `w`
(FunctionFieldLeadingTerms §1.27 (a)) with abelian scheme `A = A_f` over `U`, generic triple
`(A_η, D_η, P_η)` (its §1.27 (b)) and Néron models `N` of `A_η` and `M` of `D_η`.

(a) *The leading value.* For `d ∈ ℚ`,
`lead(f, d) = d·#Ш(A_η)·volume(N, ends of w)/(torOrd A_η(K)·torOrd D_η(K)) ∈ ℚ`, with `Nat.card` for
the orders (`0` for an infinite group, and the quotient read as `0` when a torsion order is `0`) and
`volume(N, E)` of NeronModelsAndHeights §3.4 for the finite set `E` of ends.

(b) *The leading-term statement.* `KT(f)` says: if some prime `ℓ` (`ℓ = p` allowed) has `Ш(A_η)[ℓ^∞]`
finite and the groups `A_η(K)` and `D_η(K)` are finitely generated, then for every biadditive
`h : A_η(K) × D_η(K) → ℚ` with `IsHeight(A_η, D_η, P_η, h)` and every `d ∈ ℚ` with `d > 0` and
`IsRegulator(h, d)` (NeronModelsAndHeightsPartII §3.3), `Ш(A_η)` is finite and some fraction `L` over
`ℚ` with `IsL(p, A, L)` (FunctionFieldLeadingTerms §1.26), `p` the characteristic, has the lead
`(rank A_η, lead(f, d))` (its §1.3 (a)).

The conclusion is asked for every height and every positive regulator, and is empty when there is none:
the existence and uniqueness of the height and the positivity of a regulator are the Mordell–Weil package
(NeronModelsAndHeightsPartII §3.4 (b)), not part of `KT(f)`. `L` is the incomplete L-function of `A` over
`U` in the variable `p^(1−s)` (2.3 (c)), with no factor at the ends; 4.10 (e), (f) restore the end
factors and turn `lead(f, d)` into the formula of 1.1 (g). Status: definitions (T1). (OAI26lib,
LFunctions/KT.lean, Family.leading, Family.KT.)

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2; NeronModelsAndHeights §§2.2 and 3.4;
NeronModelsAndHeightsPartII §§3.3 and 3.4;
FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 (clause (a) of the first); Mathlib `Nat.card`,
`Module.finrank`, `AddCommGroup.primaryComponent`.

**Checks.**

- *The zero family.* For `A = D = U` with `P = 0` (FunctionFieldLeadingTerms §1.27, Checks),
  `A_η(K) = D_η(K) = 0`, `Ш = 0`, the Néron model `X` has Lie bundle `0`, so `χ = 0` and every local
  volume is `1`, and `lead(f, d) = d`. The zero pairing has the regulator `1` (the empty determinant), so
  `d = 1`; `L = 1` is an L-fraction with lead `(0, 1) = (rank, lead(f, 1))`: `KT(f)` holds.
- *The constant elliptic curve over the torus.* For `E` over `𝔽_p` with `#E(𝔽_p) = N₀` and the family
  `E × 𝕋_p` over the window of the line with Néron model `E × ℙ¹`: `A_η(K) = E(𝔽_p)` has rank `0` and
  torsion order `N₀`, `Ш = 0`, the regulator is `1`, `volume(N, {0, ∞}) = p·(N₀/p)² = N₀²/p`, and
  `lead(f, 1) = N₀²/(p·N₀²) = 1/p`, the lead of the torus fraction `(1 − (a/p)X + X²/p, 1 − aX + pX²)`
  (2.3, Checks): `KT(f)` holds there.
- *Torsion orders, not orders.* Reading `lead(f, d)` with the orders of `A_η(K)` and `D_η(K)` in place of
  their torsion orders would give `0` for every family of positive rank, which is the lead of no fraction.

### 4.17 The torus class and the transfer class

(a) *The torus class*: for every prime `p` and every family `f` over the window of the line over `𝔽_p`
(FunctionFieldLeadingTerms §1.27 (a); its open is `𝕋_p`, NeronModelsAndHeights §1.1), `KT(f)` (4.16 (b)).

(b) *The transfer class*: for every base `B` with function field `K` and every predicate `Φ(A, D, P, N, M)`
on commutative groups `A`, `D` over `Spec K`, classes `P ∈ Pic(A × D)` and Néron models `N` of `A` and `M`
of `D`: if `Φ(A_η, D_η, P_η, N, M)` holds for the generic triple and the Néron models of every family `f`
over every window of `B` with `KT(f)`, then `Φ(A, D, P, N, M)` holds whenever `A` and `D` are in duality by
`P` (AbelianDualityAndLifting §1.1, clause (b)) and `N`, `M` are Néron models of `A`, `D`.

(b) is the elimination form of the statement that every dual triple over `K` with Néron models is the
generic data of a family over some window that satisfies `KT`. Status: statements (classes). 4.10 assumes
(b); (a) is not used by any statement of this roadmap and is stated here as the class the formal library
places beside (b): there the transfer class is obtained from ten class arguments, among them (a) and a
volume transfer along covers of bases (5.14). (OAI26lib, LFunctions/KT.lean, GmKT, SpreadKT.)

*Needs:* §4.16; FunctionFieldLeadingTerms §1.27; NeronModelsAndHeights §§1.1 and 2.2;
AbelianDualityAndLifting §1.1 (clause (b)); DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1.

**Checks.**

- *The zero triple.* `A = D = Spec K`, `P = 0` and `N = M = X` are the generic data of the zero family over
  every window, which satisfies `KT` (4.16, Checks); (b) asks nothing beyond `Φ` of these data for them.
- *The constant elliptic curve.* `E ⊗ 𝔽_p(T)` with its principal polarisation and Néron model `E × ℙ¹` is
  the generic data of the family `E × 𝕋_p` over the window of the line, which satisfies `KT` (4.16,
  Checks), as (a) asks of every family over that window.

### 4.10 The one-primary class from the torus

Under the local factors class (the statement of NeronModelsAndHeightsPartII §2.2 (c)), the
Frobenius-polynomial hypothesis (its §1.1 (c)), the Mordell–Weil package (its §3.4 (b)), the class of Néron
models (NeronModelsAndHeights §2.2 (b)), the transfer class (4.17 (b)) and the class of the dual
(AbelianDualityAndLifting §2.4), the one-primary class of 1.2 holds.

Route (T1 given the classes), in steps:

(a) A finitely presented `O_X`-module `M` has `FiniteCoh(M)`: the cohomology of a coherent module on the
proper curve `X` over `k` is finite-dimensional (SchemeAndStackFoundations §2.6) and vanishes above the
dimension `1` (Grothendieck vanishing on a Noetherian space, SchemeAndStackFoundations §2.5).

(b) For `A` an abelian variety over `K` exactly one `P` satisfies `LocalPolynomials(A, P)`: the local
factors class, place by place.

(c) If `IsRegulator(h, d)` then `Regulator(h, r)` holds exactly when `r = (log p)^(rank A)·d`: for bases
`x`, `y` modulo torsion, `det(log p·h(x_i, y_j)) = (log p)^n·det h(x_i, y_j)` with `n = rank A`, `|det h| = d`
for every pair of bases (two bases differ by matrices of determinant `±1`, and `h` vanishes on torsion,
`ℚ` being torsion-free), and `log p > 0`.

(d) For a dual `(D, P_η)`, `Heights(A, D, P_η)`: the Mordell–Weil package gives the unique height, a
witness and, for each height, a regulator `d > 0` in the sense of NeronModelsAndHeightsPartII §3.3 (d),
which forces `rank A = rank D`; (c) gives exactly one `r` with `Regulator(h, r)`.

(e) *Ends restored.* Let `w` be a window, `A` an abelian scheme over `U`, `P` a family with `P_v(0) = 1`
for all `v`, `u = ∏_(v∈ends) P_v(1) ≠ 0`, `P_v` the reverse of the Frobenius polynomial of `A_(x_v)` at
every inner place, `IsL(p, A, L)` and `(r, a)` a lead of `L`. With `R = ∏_(v∈ends) P_v(X^(deg v))`
(`R(0) = 1`) and `Q = (1, R)`, the fraction `F = L·Q` satisfies `Germ(P, F)` and has the lead `(r, a/u)`:
2.3 (c) times the finitely many end factors, which do not vanish near `0`; and `(0, 1/u)` is the lead
of `Q` (2.4 (c), `Q(1) = 1/u`), multiplied by `(r, a)` (FunctionFieldLeadingTerms §1.3 (a)).

(f) *The transferred value is the formula.* Let `f` be a family over `w` (FunctionFieldLeadingTerms §1.27),
with Néron model `N` of `A_η`, such that at every place `P_v` satisfies the conclusions of the local
factors class for `N` (`P_v(0) = 1`, `P_v(1) > 0`, `c_v ≠ 0`, the local volume of `N` at `v` is
`P_v(1)·c_v`, and at a place with good fibre `P_v` is the reverse of its Frobenius polynomial and
`c_v = 1`). Then at the inner places `P_v` is the reverse Frobenius polynomial of the fibre of `A`
(the Cartesian arrow from `A` identifies the fibres) and `c_v = 1`; `Finiteness(N)` holds ((a) for the
finite locally free `Lie N`; `c_v ≠ 0`; `c_v ≠ 1` only at the finitely many ends); and for `d ∈ ℚ`,
with `r = rank A_η` and the leading value `lead(f, d)` of 4.16 (a),
`(lead(f, d)/u)·(log p)^r = formula(A_η, D_η, N, (log p)^r·d)`. Indeed
`volume(N, ends) = q^(χ(Lie N))·∏_(v∈ends) P_v(1)·c_v = q^(χ(Lie N))·u·∏_(v∈ends) c_v`, the product
`∏ᶠ_v c_v` is `∏_(v∈ends) c_v`, and both sides equal
`(log p)^r·d·#Ш(A_η)·q^(χ(Lie N))·∏_(v∈ends) c_v/(torOrd A_η(K)·torOrd D_η(K))`.

(g) For such `f` with `KT(f)` (4.16 (b)), one finite primary part of `Ш(A_η)` and
`LocalPolynomials(A_η, P)`: `Ш(A_η)` is finite, `Finiteness(N)` holds, `(contract num F, contract den F)`
is a continuation (2.5 (b) for the germ of (e)), and for every height `h`, regulator `reg` of `h` and
continuation `(N′, D′)`, `Leading(L′, rank A_η, formula(A_η, D_η, N, reg))`. Here the Mordell–Weil package
gives finite generation of `A_η(K)` and `D_η(K)`, the height and a regulator `d > 0`; `KT(f)` gives the
finiteness of `Ш(A_η)` and an `L` with `IsL` and lead `(rank A_η, lead(f, d))`; `h` is the unique height,
`reg = (log p)^r·d` by (c), and 2.5 (c) with (f) gives the value.

(h) The transfer class extends (g) from families to every abelian variety `A` over `K` with a dual
`(D, P_η)`, a Néron model `N` of `A` and one of `D` (the class of Néron models), applied to the
predicate "if one primary part of `Ш(A)` is finite and `LocalPolynomials(A, P)`, then the conclusions of
(g) hold".

(i) `Claim(A)` for `A` with one finite primary part: a dual from the class of the dual, a Néron model from
its class, `P` from (b), `A(K)` finitely generated from the Mordell–Weil package and hence `torOrd A(K) ≠ 0`;
finiteness of `Ш(A)`, `Finiteness(N)` for every Néron model, the continuation and the leading term from
(h); heights from (d).

(j) *General form.* The one-primary class holds given the transfer class alone. The other five
hypotheses are theorems at their homes: NeronModelsAndHeightsPartII §1.6 (the Frobenius-polynomial
hypothesis), §2.2 (c) (local factors) and §3.4 (b) (the Mordell–Weil package), NeronModelsAndHeights
§2.2 (b), clause (1) (the only clause of the class of Néron models the route uses), and
AbelianDualityAndLifting §2.4 (the class of the dual, the input of the first two).

Status: T1 given the six classes of the statement, behind which resolution enters through the closed
terms listed in 5.14; proved in the collection's Lean development (the closed term KatoTrihan.functionBSD).
(OAI26lib, LFunctions/BirchSwinnertonDyer.lean, finiteCoh, polys, reg, heights, unitValue, complete, good,
fin, scale, Results, family, spread, claim and the instance of KatoTrihan; LFunctions/KT.lean,
Family.leading, Family.KT, GmKT, SpreadKT.)

*Needs:* §§1.1, 1.2, 2.3, 2.4, 2.5, 4.16 and 4.17; NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4;
NeronModelsAndHeights §§2.2 and 3.4; AbelianDualityAndLifting §2.4;
FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 (clause (a) of the first);
SchemeAndStackFoundations §§2.5 and 2.6; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1.

**Checks.**

- *The constant elliptic curve over the torus.* For `A = E × 𝕋_p` with ends `0`, `∞`: `χ(Lie N) = 1`,
  `vol_v(N) = N₀/p` at each end, `volume(N, ends) = p·(N₀/p)² = N₀²/p`, `lead(f, 1) = N₀²/(p·N₀²) = 1/p`,
  which is the lead of the torus fraction (2.3, Checks); `u = (N₀/p)²`, `a/u = p/N₀²`, and the formula is
  `1·1·p·1/N₀² = p/N₀²` (1.1, Checks). Forgetting `u` would give `1/p`, the incomplete value.
- *(c) on a rank-one example.* `h(x, y) = 2` on generators: `d = 2`, `Regulator(h, r)` exactly for
  `r = 2 log p`; with the torsion generator added to a basis (`M = ℤ ⊕ ℤ/2`) the value is unchanged.
- *`A = 0`.* `u = 1` (no factor), `lead(f, d) = d·1·volume/1` with `volume = 1`, `d = 1`, and the
  identity of (f) reads `1 = 1`.

### 4.11 The internal statement

The one-primary class (1.2) and the minimal finiteness statement at every prime
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3: for every base and every abelian variety `A` over
`K`, some prime `ℓ ≠ p` has `Ш(A)[ℓ^∞]` finite) give the internal statement (1.1 (l)).

Route (T1 given the two). Coverage: `Covers` holds (1.1 (k)). Lines: 4.10 (a), line bundles being finitely
presented. The claim: the minimal finiteness statement gives `ℓ`, and 1.2 gives `Claim(A)`. Status: T1
given the class of 1.2, the minimal finiteness statement and the coverage theorem; proved in the
collection's Lean development (the closed term TheoremA.functionBSD, from KatoTrihan.functionBSD and
MinSha.functionBSD). (OAI26lib, LFunctions/BirchSwinnertonDyer.lean, the instance theoremA;
NumberTheory/Transcendence/MixedTate/AV/CoverageProper.lean for coverage.)

*Needs:* §§1.1, 1.2 and 4.10; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3;
AbelianDualityAndLifting §1.1 (clause (a2)).

**Checks.**

- For `A = 0` the minimal finiteness statement holds with any `ℓ ≠ p`, and `Claim(0)` is the first Check
  of 1.1.

### Examples

The constant elliptic curve over the torus and over `ℙ¹`, where the transferred value `1/p` becomes the
formula `p/N₀²` after the two end factors are restored.

### Dependencies

4.16 needs DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 (bases, windows, `Ш`),
NeronModelsAndHeights §§2.2 and 3.4 (Néron models, volumes), NeronModelsAndHeightsPartII §§3.3 and 3.4
(heights, regulators, the Mordell–Weil package) and FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 (leads,
`IsL`, families). 4.17 needs 4.16, FunctionFieldLeadingTerms §1.27, NeronModelsAndHeights §§1.1 and 2.2,
AbelianDualityAndLifting §1.1 (duality) and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1. 4.10
needs 1.1, 1.2, 2.3, 2.4, 2.5, 4.16, 4.17, NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4 (local
factors, the Mordell–Weil package), NeronModelsAndHeights §§2.2 and 3.4 (Néron models, volumes),
AbelianDualityAndLifting §2.4 (the dual), FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 (products of
leads, `IsL`, families), SchemeAndStackFoundations §§2.5 and 2.6 and
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1. 4.11 needs 1.1, 1.2, 4.10,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 and AbelianDualityAndLifting §1.1.

## Layer 5: Comparison with the statement file

### 5.12 The comparison with the statement file

Given the local setup (NeronModelsAndHeightsPartII §2.2 (g)), the proper-height class (its §3.5) and the
internal statement (1.1 (l)), the function-field headline of the statement file holds in the form
DivisorClassesOnSurfacesOverFiniteFields §10.8 gives it: there are a Picard package `P` and a system `T`
of `H¹`-packages (DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4) such that every base of
DivisorClassesOnSurfacesOverFiniteFields §10.4 is good and, with `K` its function field, there are
completions and degrees `d` with `Setup(v)` for every place `v`, and for every abelian variety `A` over `K`
there are restriction data `R` and volume data `V(M)` for every Néron model `M` with the clauses (1)–(9) of
DivisorClassesOnSurfacesOverFiniteFields §10.7 (among them, `Ш(A/K; R)` is finite and the continued
L-function has order `rank A` at `1` with leading coefficient the formula).

Route, clause by clause. Each step compares an object of the Conventions with the statement file's object
of the same name in DivisorClassesOnSurfacesOverFiniteFields §10.4, and (c) and (h) also carry to it the
formal library's object, defined through Godement cohomology (Conventions); (a), (b), (e), (f), (g) and (j)
are complete, and (c), (d), (h) and (i) are outlines of the formal library's steps, with the statements of
the tree that carry them.

(a) *Curves, places, completions.* A base is a base of DivisorClassesOnSurfacesOverFiniteFields §10.4
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII, Conventions), and every such base is good: `X` is
integral and locally Noetherian, and its places have coheight one and finite residue fields
(DivisorClassesOnSurfacesOverFiniteFields §10.4; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (a)).
`K`, `η` and the maps `O_v → K` are those of the base; `Ô_v` is the adic completion of `O_v` and `K_v` its
fraction field, with `K → K_v` compatible with `O_v → Ô_v`, as the clause on completions asks
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (b)).

(b) *Abelian varieties.* An abelian variety over `K` of the Conventions gives its group object over
`Spec K`, proper and geometrically integral (AbelianDualityAndLifting §1.1, clause (a1)): an abelian
variety of the statement file. Conversely, `Covers` says that every abelian variety of the statement file
arises so, with its group structure.

(c) *`Ш`.* The sheaves `A_K`, `A_(K_v)` of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 are
restriction data `R_A`, and `Ш(A)` is `Ш(A/K; R_A)` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (e));
for every restriction data `R`, `Ш(A/K; R)` is that group (DivisorClassesOnSurfacesOverFiniteFields §10.4).
The formal library's `Ш` is carried to the same group. Its source is `Ш_God(A/K)`, the intersection over
the places `v` of the kernels of the maps `H¹_God(Spec K, A_K) → H¹_God(Spec K_v, A_(K_v))`, each Godement
pullback along `Spec loc_v` followed by the map of coefficients of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (c); the library's sheaf of points of `A`, given by
the stalks `A(O^sh)` at the geometric points and the families of germs of the `K`-morphisms `U → A`, is
`A_K` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (a)), since a section of an abelian sheaf on
the small étale site is determined by its germs, the stalk functors at geometric points meeting every point
being jointly conservative (Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`). Its target
is `Ш(A/K; R_A)`, formed with Mathlib's `Sheaf.H` of `A_K` and `A_(K_v)`, whose groups lie in the larger
universe in which Mathlib's sheaf cohomology of the small étale site is formed (the formal library lifts
them from universe `0` to universe `1`); the Godement complex, a product of stalks in each degree, commutes
with this lift. The identification is the isomorphism `H^n_God(X, F) ≅ Sheaf.H F n` on the small étale site
of a scheme `X`, the identity in degree `0`, independent of the family of geometric points used, and an
isomorphism of `δ`-functors, so natural in the coefficients and compatible with the connecting maps of
short exact sequences of sheaves (SchemeAndStackFoundations Layer 2, its section on Godement cochains on
the small étale site); it is compatible with pullback along morphisms of schemes
(SchemeAndStackFoundations §2.27). Naturality and compatibility with pullback carry each
Godement restriction map to the restriction map of `R_A`, so the isomorphism in degree one restricts to an
additive bijection `Ш_God(A/K) → Ш(A/K; R_A)`; with the comparison above, the formal library's `Ш` is
`Ш(A)`. (OAI26lib, StatementComparison/EtalePullback.lean, isoH, isoH_map, isoH_pull, isoH_conn;
StatementComparison/TateShafarevich.lean, shaEquiv.)

(d) *Points and heights.* Rational points, rank, torsion and finite generation are those of the same group
`A(K)`. For the unique height `h₀` of a dual `(A, D, P)` (NeronModelsAndHeightsPartII §3.4 (b)), the
statement file's `NT(log p·h₀)` holds for the degrees of (e): its three clauses are (model), (extend) and
(bound) of NeronModelsAndHeightsPartII §3.5, since `height(s_n) = log p·absdeg(s_n^*L)` and
`|absdeg(s_n^*L) − h₀(nx, ny)| ≤ C` with `h₀(nx, ny) = n²h₀(x, y)` give `height(s_n)/n² → log p·h₀(x, y)`;
a limit is unique, so the statement file's height is `log p·h₀`, and its `Regulator(log p·h₀, reg)` is
`Regulator(h₀, reg)` of 1.1 (f). The Néron–Tate pairing over global function fields by Néron models, with
its limit of model heights, is the section of HeightsRationalPointsAndObstructions Layer 1 on the
Néron–Tate pairing over the function field of a curve by Néron models; HeightsRationalPointsAndObstructions
§0.31 has such limits over algebraically closed constant fields.

(e) *Duals and degrees.* For abelian varieties `A`, `D` and a class `L` on `A × D`, `Dual(D, L)` of the
statement file, for the Picard package of (i), is the duality of `A` and `D` by `L`: the statement file's
`0`-families are the neutral classes based at `0`, and its `Dual(D, L)` is "`D` is dual to `A` with Poincaré
class `L`" (DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (d)), which is the duality of
AbelianDualityAndLifting §1.1, clause (b). Degrees: `deg = log p·absdeg` (NeronModelsAndHeightsPartII
§3.3 (a)); for a line `L` and `a ∈ K^×`, the order at `v` of `a` times the frame at `η` read in the frame
at `v` is the order at `v` of that rational section of `L`, nonzero at finitely many `v`; the absolute
degree is `Σ_v ord_v·deg v` and `log q_v = deg v·log p`, so `deg(cl L) = Σ_v log q_v·ord_v`, the clause on
degrees.

(f) *L-function, given the local setup.* By NeronModelsAndHeightsPartII §2.2 (g), at every place the
integral closure of `Ô_v` in the chosen algebraic closure `C_v` of `K_v` is local, the inertia and
geometric elements of the statement file are those of §2.2 (a) there, and a geometric element exists;
the algebraic closure of `K` in `C_v` is an algebraic closure of `K`; this is `Setup(v)`. For the packages
of (i), `HQ(A_v)` is `H_ℓ(A)` and `I_v` its inertia invariants, so `(P_v)` is a family of local polynomials
of the statement file exactly when `LocalPolynomials(A, P)`: both are `det(1 − (t/q_v)σ)` on the inertia
invariants for every geometric element `σ` (NeronModelsAndHeightsPartII §2.2 (b)). Continuations are
the same predicate (1.1 (b)), over the same places. The statement file's clause on the leading term
is `Leading` with two more clauses, `L` meromorphic on `ℂ` and of meromorphic order `r` at `1`
(Mathlib `meromorphicOrderAt`): `L′ = N′(q^(1−s))/D′(q^(1−s))` is a quotient of entire functions with
`D′(q^(1−s))` not identically `0`, hence meromorphic, and `L′/(s − 1)^r`, meromorphic at `1` with a nonzero
limit there, has order `0`, so `L′` has order `r`.

(g) *Néron models and `c_v`.* A Néron model of the Conventions is one of the statement file and
conversely, with the same `c_v` (NeronModelsAndHeights §2.2 (d)): both ask a commutative group scheme over
`X`, smooth, separated and of finite type, with `A` as generic fibre as groups and the mapping property for
smooth `X`-schemes.

(h) *Lie bundle and volume.* The statement file's volume data for a Néron model `M` are supplied by the
Lie bundle of the Néron model `N` of the Conventions corresponding to `M` by (g): the sections of `Lie N`
over an affine open correspond additively and bijectively, compatibly with restriction, to the dual-number
points of `N` over that open reducing to the zero section (AbelianDualityAndLifting §1.1, clause (g)); its
cohomology is Mathlib's `Sheaf.H` of the underlying abelian sheaf (Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`), so `#H^i = q^(dim H^i)`, `d_i = dim_k H^i(X, Lie N)`
vanishes for `i > 1` and `χ = d₀ − d₁ = χ(Lie N)`; `c_v(M) ≠ 0` for every `v` and `c_v(M) = 1` for almost
every `v` by `Finiteness(N)`. The formal library's cohomology of `Lie N` gives the same numbers. Its source
is `H^n_God(X, Lie N)` on the Zariski site, the cohomology of the global sections of the Godement
resolution of `Lie N` regarded as a sheaf of `k`-modules on the underlying space of `X` (Tau Ceti
`TauCeti.Topology.godementResolution`); its target is Mathlib's `Sheaf.H` of the underlying abelian sheaf,
which is `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`; and the identification, additive and natural
in the sheaf, is the inverse of Tau Ceti's `TauCeti.Topology.rightDerivedΓIsoGodement` (which goes from
derived global sections to the cohomology of the Godement sections), after forgetting the module
structure, followed by `TauCeti.Topology.moduleCohomologyForgetComparison` (which goes from the underlying
abelian group of derived global sections to `Sheaf.H` of the underlying abelian sheaf); the two
isomorphisms have the derived global sections as their common source, and SchemeAndStackFoundations
§2.27 states the compatibility of the composite with connecting maps and pullback. So
`#H^i_God(X, Lie N) = #H^i(X, Lie N) = q^(d_i)`, and the library's `χ` is `χ(Lie N)`. (OAI26lib,
StatementComparison/Volume.lean, isoZar, card, volume, exists_volume.)

(i) *Packages.* The statement file's Picard package is supplied by line bundles with their framings on the
charts of an atlas, and its system of `H¹`-packages, for every prime `ℓ` an adic package of degree one with
coefficients the constant sheaves `ℤ/ℓ^n`, by the towers of these constant sheaves: the standard packages
of DivisorClassesOnSurfacesOverFiniteFields §10.2, which also proves that any two choices give the same
conclusions. The Kummer packages of degree two of DivisorClassesOnSurfacesOverFiniteFields §10.1 do not
enter this statement.

(j) *Assembly, given (c), (d), (h), (i).* Let `B` be a base, `A` an abelian variety over `K` and `c` the
`Claim(A)` of the internal statement. Take `R_A` from (c) and, for each Néron model `M` of the statement
file, `V(M)` from (h), with a Néron model `N` of the Conventions with `χ = χ(Lie N)` and the same products of
the `c_v`. The nine clauses: `Ш(A/K; R_A)` is finite (field 1 of `c`, (c)); `A(K)` is finitely generated
with finite torsion (fields 2 and 3, (d)); a dual exists (field 4, (e)); the heights package for every dual
`(D, L)` of the statement file, `D` being an abelian variety of the Conventions by (b) (field 5, (d), (e)); a
Néron model (field 6, (g)); exactly one family of local polynomials and a continuation of it (fields 8 and 9,
(f)); the leading term: for a dual `(D, L)`, `h` with `NT(h)`, `reg` with `Regulator(h, reg)`, local
polynomials, a continuation and `M`, (d) gives `h = log p·h₀` for the height `h₀` of the Conventions and
`Regulator(h₀, reg)` in the sense of 1.1 (f); the statement file's formula equals that of 1.1 (g) (`#Ш` by
(c), the torsion orders by (d), `χ` and `∏ c_v` by (h)); and field 10 of `c` gives `Leading`, upgraded by (f).
By (a) every base of the statement file arises and is good, with the completions of (a), the degrees of (e)
and `Setup(v)` by (f); the packages are those of (i).

Status: T2 given the local setup, the proper-height class and the internal statement, with (c), (d), (h)
and (i) outlines as above. (OAI26lib, StatementComparison/BirchSwinnertonDyer.lean, formula_eq, result,
for_curve, birch; with StatementComparison/Base.lean, Projective.lean, TateShafarevich.lean,
EtalePullback.lean, Height.lean, Dual.lean, Degrees.lean, LSeries.lean, Neron.lean, Volume.lean,
LineBundles.lean, Adic.lean and AdicOne.lean for the clauses.)

*Needs:* §§1.1 and 4.10; DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2;
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2;
NeronModelsAndHeightsPartII §§2.2, 3.3, 3.4 and 3.5; NeronModelsAndHeights §2.2;
AbelianDualityAndLifting §1.1 (clauses (a1), (a2), (b) and (g)); SchemeAndStackFoundations §2.27 and
SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site); Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `TauCeti.Topology.godementResolution`,
`TauCeti.Topology.rightDerivedΓIsoGodement`, `TauCeti.Topology.moduleCohomologyForgetComparison`; Mathlib
`meromorphicOrderAt`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`.

**Checks.**

- *`A = 0`.* `Ш(A/K; R) = 0`, `num = den = 1`, the Néron model `X` with `Lie = 0` and `χ = 0`, every `c_v = 1`:
  the order is `0` and the formula is `1`, the Check of DivisorClassesOnSurfacesOverFiniteFields §10.4.
- *Degrees.* On `ℙ¹` over `𝔽_4` (`p = 2`), `O(1)` has absolute degree `2` and statement-file degree
  `2 log 2 = log 4`, the weight `log q_v` of a place of degree one over `𝔽_4`; with `log q` in place of
  `log p` the factor would be `2 log 4`.
- *Order from `Leading`.* `L′(s) = 1 − p^(1−s)` has `Leading(L′, 1, log p)`, a simple zero at `1`, and
  `meromorphicOrderAt L′ 1 = 1`.
- *The transport of (c) in degree `0`.* `H⁰_God(X, F)` is the equaliser of the two cofaces
  `Γ(X, G(F)) ⇉ Γ(X, G²(F))`, which is `Γ(X, F)`, and the identification is the identity there, as
  `Sheaf.H F 0 = Γ(X, F)` (Mathlib `CategoryTheory.Sheaf.H.equiv₀`). The first Godement term alone would not
  do: for `X = Spec 𝔽_p`, `F = ℤ` and all geometric points, `Γ(X, G(F))` is a product of copies of `ℤ`, one
  for each geometric point, while `H⁰ = ℤ`.

### 5.13 The headline

The headline of the statement file is DivisorClassesOnSurfacesOverFiniteFields §10.8, stated there given
`(P_L)` (its §6.3), (R) (its §10.6) and its §10.7 (a), (b); this section states nothing beyond it. The
formal library's headline term applies 5.12 to the closed terms of the local setup, the proper-height class
and the internal statement of its assembly file. Read with DivisorClassesOnSurfacesOverFiniteFields §10.7:
4.10 is the route, for the objects of the Conventions and given its classes, of the class that §10.7 (a)
transcribes; 4.11 combines it with the class that §10.7 (b) transcribes (DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.3); and 5.12 carries this combination to the statement file. The passage between `Ш(A)` and
`Ш(A/K; R)` for every restriction data `R` rests on DivisorClassesOnSurfacesOverFiniteFields §10.4. Status:
T1 given 4.10–5.12 and the closed terms of 5.14; the headline is a closed term of the collection's Lean
development (OAI26lib, ArithmeticGeometry/FunctionField/BirchSwinnertonDyerTheorem.lean,
birch_swinnerton_dyer).

*Needs:* DivisorClassesOnSurfacesOverFiniteFields §10.8.

### 5.14 Assembly

Every class of the function-field side of this family is closed in the formal library's assembly file by a
term built from the terms above it. The classes this part states or uses, the term that closes each, and the
section of the tree that states the class:

- the one-primary class (1.2): KatoTrihan.functionBSD, from LocalFactors, FFPoly.Available, MWPackage,
  Neron, SpreadKT and AGp.DualTheory (4.10);
- the internal statement (1.1 (l)): TheoremA.functionBSD, from KatoTrihan and MinSha (4.11;
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 for MinSha);
- the class of the sign (FunctionFieldLeadingTerms §1.5 (b)): GmSign.functionBSD, from Mu.Weil,
  FFPoly.Available, PicCore.PicVar, the finiteness class and Resolution.Available (3.9 (b));
- the local factors class, the Mordell–Weil package, the proper-height class and the local setup:
  LocalFactors, MWPackage, ProperHeights and StatementComparison.LocalSetup (NeronModelsAndHeightsPartII
  §§2.2 (c), 3.4 (b), 3.5 and 2.2 (g)), with the statements of FFPoly.Available (its §1.1 (c)) and WeakMW
  (its §3.4 (a)), and WeilTheory, the Weil-restriction class that its §3.4 names, with its home;
- the class of Néron models and the base tools: Neron, NeronIdentity and BaseTools (NeronModelsAndHeights
  §§2.2, 2.3 and 1.1);
- the class of the dual and its companions: AGp.DualTheory, RigidTheory, IsogenyTheory, Lift.AVUpper,
  Lift.AVLower, FVAdjunction, VerschDegree, ExtensionCriteria and PairSpreadTheory (AbelianDualityAndLifting),
  and Lift.UVBC and Lift.UVExists (AbelianDualityAndLiftingPartII §1.2 (d), (e)), Lift.Hilbert (its
  §2.3 (c)) and Lift.ModelExists (its §3.5 (e));
- the Picard package and the Picard variety: PicCore.Picard (DivisorClassesOnSurfacesOverFiniteFieldsPartII
  §2.3), PicCore.Tangent (its §2.4), and PicVar and JacobianRetract (its §3.8);
- the transfer: SpreadKT, the transfer class (4.17 (b)), with the statement of GmKT, the torus class
  (4.17 (a)), and VolumeTransfer, the volume of a Weil restriction along a cover of bases
  (which TransferToTheTorus plans);
- the classes on `Ш` over windows: ShaOpen (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3) and MinSha
  (its §1.3);
- the other parts of FunctionFieldLeadingTerms: GmRational (FunctionFieldLeadingTerms §4.15), CellTheory (its
  §2.7) and TwistTheory (its §5.20), with GmSign above (its §1.5 (b)); HeightCalibration
  (FunctionFieldLeadingTermsPartII §2.7), Sel.Arithmetic (its §3.12) and Depth.Package (its §4.21); the
  closed term of GmKT (FunctionFieldLeadingTermsPartIII §3.10);
- the crystals and syntomic windows: Crystal.AS (CrystalsAndSyntomicWindows §3.4); Syn.Cartier
  (CrystalsAndSyntomicWindowsPartII §2.4), PulseTheory and RestrictedV (its §3.5 (d), (e)); WeakUniversality
  (CrystalsAndSyntomicWindowsPartIII §1.1); Crystal.Theory, a definition (CrystalsAndSyntomicWindowsPartIV
  §3.4 (g), (h)); CrystalTrace (CrystalsAndSyntomicWindowsPartV §2.2 (e)); Syn.Comparison
  (CrystalsAndSyntomicWindowsPartVI §3.7 (e)); TailPackage (CrystalsAndSyntomicWindowsPartVII §3.7 (e));
- duality on the torus: TameTheory (AbelianDualityOnTori §1.3), TopTheory (its §1.4) and Flat.Theory (its
  §3.9);
- known results with a home that the library closes by its own proofs: FPQC
  (DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3), Mu.Weil (3.8 (a)), Fld.Gysin.Available,
  FFPoly.Determinant, Elle.BridgeTheory, BoundsTheory, CoinvTheory, SkeletonTrace, QCEt and Mu.SurfaceBr
  (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, a term of the assembly of its §5.2);
- twenty-two terms from the surface assembly of DivisorClassesOnSurfacesOverFiniteFields and its parts: HS,
  Mu.Curves, Mu.Descent, Mu.HOne, Mu.Purity, Mu.SurfaceStrong, RationalEt, Resolution.Available,
  EtCoherence, EtHomotopy, EtIntegralBC, EtLineLocalSurj, EtLocalBC, EtProperBaseChange, CycleThm,
  EtaleBundleFormula, EtaleOrientation, FixedPointThm, AffineVanishing, the finiteness class,
  SiteTower.Continuity and Spread.BasicFacts.

Resolution.Available enters PicCore.Picard, Neron, FFPoly.Determinant, FFPoly.Available, ShaOpen, MinSha and
GmSign. This section is provenance: none of the roadmaps it names is a prerequisite through it. Status: T1
(closed terms; the roadmaps named are those that state the classes). (OAI26lib,
FunctionFieldBSD/Assembly/BirchSwinnertonDyer.lean.)

*Needs:* nothing beyond the libraries.

### 5.15 The one-primary class from the theorem of Kato and Trihan

(a) The one-primary class holds: for every base `B`, every abelian variety `A` over `K` and every prime `ℓ`
(`ℓ = p` allowed) with `Ш(A)[ℓ^∞]` finite, `Claim(A)`.

(b) Consequently the internal statement (1.1 (l)) holds given the minimal finiteness statement at every
prime (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3) alone.

Route (T1 given 5.12; T2 through its clauses (c), (d) and (h)). (a)
DivisorClassesOnSurfacesOverFiniteFields §10.7 (c), the theorem of Kato and Trihan in the notions of the
statement file (its §5.3; KT03, the main theorem of Chapter I, p. 541), gives, for the standard packages and
completions, restriction data `R` and, as `Ш(A/K; R) = Ш(A)` has a finite `ℓ`-primary part by 5.12 (c),
volume data `V(M)` for every Néron model with (1)–(9). Read back through 5.12, each step of which is an
equivalence: `Ш(A)` is finite by (1) and 5.12 (c); `A(K)` is finitely generated with `torOrd A(K) ≠ 0` by
(2), (3); a dual exists by (4), 5.12 (b), (e); `Heights` for every dual is 4.10 (d) from the Mordell–Weil
package (NeronModelsAndHeightsPartII §3.4 (b)); a Néron model exists (NeronModelsAndHeights §2.2 (b), clause
(1)); `Finiteness(N)` for every Néron model by 4.10 (a) and the volume data of `N` (5.12 (g), (h)); exactly
one family of local polynomials and a continuation of each by (7), (8) and 5.12 (f); and the leading term by
(9), with the statement file's height `log p·h₀` and its regulator read by 5.12 (d), its formula equal to
that of 1.1 (g) by 5.12 (c), (d), (h), and `Leading` the last clause of (9). (b) As 4.11, with (a) in place
of 1.2. With DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.2 (c), which proves the minimal finiteness
statement given the strong property Strong(p) and the Jacobian retracts JR(K), and JR(K) for the infinite
fields `K` being DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 (a), the internal statement holds given
Strong(p) for every prime `p`.

This route replaces the six classes of 4.10 and the whole torus route by the published theorem; 4.10 is
the formal library's route, independent of Kato and Trihan.

*Needs:* §§1.1, 1.2, 4.10, 4.11 and 5.12; DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2;
DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8; NeronModelsAndHeightsPartII §§2.2, 3.4 and 3.5;
NeronModelsAndHeights §2.2.

**Checks.**

- *The constant elliptic curve over `ℙ¹`.* `Ш(A) = 0`, so every primary part is finite; (a) gives
  `Leading(L, 0, p/N₀²)`, the computation of 1.1, Checks, and of DivisorClassesOnSurfacesOverFiniteFields
  §4.5, Checks.
- *Volume data carry `c_v`.* For an elliptic curve with nonsplit multiplicative reduction of type `I₅` at
  `v`, `c_v = 1` (NeronModelsAndHeights §2.2, Checks), which the statement file's volume data and
  `Finiteness(N)` both record; the number `3` of components of the fibre over `k_v` would not be `c_v`.

### Examples

The zero abelian variety; the constant elliptic curve over `ℙ¹_(𝔽_p)`, through the statement file's
formula `q^χ·∏ c_v·#Ш/#tors² = p/N₀²`.

### Dependencies

5.12 needs 1.1 and 4.10 (finite cohomology of `Lie N`), DivisorClassesOnSurfacesOverFiniteFields §§10.1,
10.2, 10.4, 10.7 and 10.8 (the statement-file notions and packages), DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§§1.1 and 1.2 (bases, `Ш` and its comparison), DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (duals),
NeronModelsAndHeightsPartII §§2.2, 3.3, 3.4 and 3.5 (the local setup, local polynomials, heights),
NeronModelsAndHeights §2.2 (Néron models), AbelianDualityAndLifting §1.1 (coverage, tangent modules), the
section of SchemeAndStackFoundations Layer 2 on Godement cochains on the small étale site and
SchemeAndStackFoundations §2.27 (the transport of the formal library's `Ш`), and Tau Ceti's Godement
comparison on topological spaces (that of its Lie-bundle cohomology). 5.13 needs
DivisorClassesOnSurfacesOverFiniteFields §10.8. 5.14 needs nothing. 5.15 needs 1.1, 1.2, 4.10, 4.11, 5.12,
DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7, DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§§1.3 and 5.2, DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8, NeronModelsAndHeightsPartII §§2.2, 3.4
and 3.5 and NeronModelsAndHeights §2.2.

## Downstream consumers

- DivisorClassesOnSurfacesOverFiniteFields §§10.7 (a) and 10.8 are the statement-file forms of 1.2 and of
  the conclusion of 5.12; that roadmap proves them through the theorem of Kato and Trihan (its §§5.3 and
  10.7 (c)), and the link to 4.10 is provenance.
- The other parts of the family name this part as the place where their objects meet the formula:
  FunctionFieldLeadingTerms (the class of the sign of its §1.5 (b), proved in 3.9 given (R₀) over every
  prime field), NeronModelsAndHeights
  (Néron models and volumes in 5.12 (g), (h)), NeronModelsAndHeightsPartII (the height, the local setup and
  heights on proper models in 5.12 (d), (f)) and AbelianDualityAndLifting (coverage and duals in 5.12 (b),
  (e)).
- FunctionFieldLeadingTermsPartIII derives the torus class of 4.17 (a), with `KT(f)` of 4.16 (b), from
  twelve classes (its §3.10); 4.16 and 4.17 state `KT(f)`, the torus class and the transfer class for the
  whole family. TransferToTheTorus plans the reduction of the leading-term statement from
  every base to families over windows by Weil restriction along covers of bases étale over a window,
  which is the transfer class of 4.17 (b), and 4.10 (h) applies that class to one predicate.

## Provenance: the formal library and the manuscript

The statements of this part restate, in its own words and on the objects of the Conventions, declarations of
the formal library OAI26lib (folder lean/OAI at commit 25d68c0, machine-written, not refereed, read as text):
FunctionFieldBSD/BirchSwinnertonDyer.lean (1.1); LFunctions/KatoTrihan.lean (1.2); LFunctions/Count.lean,
Closed.lean and Euler.lean (2.3); Analytic.lean (2.4); Continue.lean (2.5); Sign.lean (3.6, 3.9 (b));
Correction.lean with KummerCohomology/AdicCoord.lean and PicTate.lean (3.7); KummerCohomology/Weil.lean,
LFunctions/Arith.lean and MainTerms.lean (3.8); NonProper.lean and Special.lean (3.9);
LFunctions/KT.lean (4.16, 4.17); LFunctions/BirchSwinnertonDyer.lean and KT.lean (4.10, 4.11);
StatementComparison (5.12); the theorem of
ArithmeticGeometry/FunctionField/BirchSwinnertonDyerTheorem.lean (5.13); and Assembly/BirchSwinnertonDyer.lean
(5.14). The general forms 2.3 (d), 2.5 (d), 3.6 (c), 3.7 (b), 3.8 (c), (d), 3.9 (c), 4.10 (j) and 5.15 have no
declaration there. The manuscript OAI26TCD, from which the library comes, states the formula for all abelian
varieties over global function fields (Theorem 1.2, p. 2) and fixes the sign of its leading value by the
finite order of Frobenius on the Lang–Néron group and by purity (§13.2, p. 63; §13.5, p. 74).

## Scope and ownership

This part owns the sections above: the predicates of the internal statement and the one-primary class
(Layer 1); point counts over finite fields, the incomplete Euler product near `0`, ghost components with
positivity, germs, rotation and the continuation in `q^(1−s)` with its leading term (Layer 2); point counts on
the torus, the degree-one correction, the class of Weil's theorems with two main terms, the compactification
step and the instance of the class of the sign (Layer 3); the leading value and the leading-term statement
`KT(f)` of a family over a window, the torus class and the transfer class, and the deduction of the
one-primary class over every base and of the internal statement (Layer 4); and the comparison with the
statement file, its provenance and the one-primary class from the theorem of Kato and Trihan (Layer 5). Two
statements it uses are sections of other roadmaps, DeligneWeightsAndPurity §4.8 and
SchemeAndStackFoundations §2.27, listed under their roadmaps in the supplier contracts below.

It leaves to named roadmaps:

- bases, places, windows, `Ш` and its comparison with the statement file, and the minimal finiteness
  statement: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1–1.3;
- the statement-file notions (continuations, regulators of real pairings, Néron models, volume data,
  restriction data, packages), the joints and the headline: DivisorClassesOnSurfacesOverFiniteFields §§10.1,
  10.2, 10.4, 10.7 and 10.8; 1.1 (a), (b) recall its continuations, and 1.1 (f) is its regulator of the real
  pairing `log p·h`; the theorem of Kato and Trihan: its §§5.3 and 10.7 (c);
- the Picard variety: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 (b); duals of the statement file:
  its §1.2 (d);
- groups over a base, duality and the coverage statement `Covers` (1.1 (k) restates its clause (a2)):
  AbelianDualityAndLifting §1.1; the class of the dual: its §2.4;
- Néron models, `c_v`, the Lie bundle and volumes: NeronModelsAndHeights §§2.2 and 3.4; the torus:
  its §1.1;
- Frobenius polynomials and the Frobenius-polynomial hypothesis, local polynomials and the local factors
  class, the local setup, heights, witnesses, regulators, the Mordell–Weil package and heights on proper models:
  NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2 and 3.3–3.5;
- fractions, ghost components, values, leads and their calculus, determinant fractions, trace sums, `IsL`,
  families over windows and the statement of the class of the sign: FunctionFieldLeadingTerms §§1.1–1.3,
  1.5, 1.26 and 1.27;
- the proof of the transfer class (4.17 (b)) by Weil restriction along covers of bases and the proof of the
  torus class (4.17 (a)) are not treated here; 4.10 takes the transfer class as a hypothesis;
- the resolution statement and compactification: ResolutionInPositiveCharacteristic §§8.1 and 9.4 (c);
- Weil's theorems for the geometric Frobenius and in the arithmetic normalisation:
  DeligneWeightsAndPurity §§4.3 and 4.8 (the route of the second uses the trace formula of
  InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 and the comparisons and duality of
  EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2 and F.10.2b); vanishing above twice the dimension,
  finiteness, the derived limit, rational realisation and the action of absolute Frobenius:
  EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5 and F.10.2; the Lefschetz–Verdier formula:
  GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b;
- coherent and étale cohomology foundations, Kummer sequences: SchemeAndStackFoundations §§2.1, 2.5, 2.6 and
  2.11; Godement cochains on the small étale site, with their isomorphism of `δ`-functors with `Sheaf.H`:
  SchemeAndStackFoundations Layer 2, its section on them, which RankGapsOnThickCrosses contributes to that
  layer; the compatibility of the Godement comparison with pullback, and on the Zariski site with connecting
  maps: SchemeAndStackFoundations §2.27; uniform point counts: SieveMethodsAndPrimePatterns §5.4.

The headline of the statement file is DivisorClassesOnSurfacesOverFiniteFields §10.8, which 5.13 cites and
does not restate. The other parts of FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows,
AbelianDualityOnTori and TransferToTheTorus enter only the provenance of 5.14.

## Exact supplier contracts

### From Mathlib

`HasProd`, `HasSum`, `HasSum.cexp` (a sum gives the product of exponentials), `Complex.hasSum_taylorSeries_neg_log`
(`Σ_(m≥1) w^m/m = −log(1 − w)` for `|w| < 1`), `Complex.hasSum_taylorSeries_on_ball`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` (identity theorem),
`AnalyticAt.eventually_eq_zero_or_eventually_ne_zero` (isolated zeros), `meromorphicOrderAt`,
`Polynomial.contract` (`coeff n (contract d Q) = coeff (n·d) Q`), `exists_finite_inj_algHom_of_fg` (Noether
normalisation), `linearIndependent_algHom_toLinearMap` (Dedekind), `AlgebraicGeometry.Scheme.SpecToEquivOfField`,
`FiniteField.nonempty_algHom_iff_finrank_dvd`, `FiniteField.natCard_algHom_of_finrank_dvd`,
`AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`, `AddCommGroup.primaryComponent`,
`Module.finrank`, `Nat.card`, `finprod`, `CategoryTheory.Sheaf.H` with `CategoryTheory.Sheaf.H.equiv₀`
(degree `0` is global sections), `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` (the stalk
functors at geometric points meeting every point are jointly conservative);
`AlgebraicGeometry.SmoothOfRelativeDimension`, `AlgebraicGeometry.GeometricallyConnected` (in 3.8 (c));
`PowerSeries.derivative` and the inverse of a power series over a field (the ghost components of the Lean
file's `ghost`); in the Lean statements of 2.3 (d) and 3.9 (c), `closedPoints`,
`AlgebraicGeometry.Scheme.residueField`, `AlgebraicGeometry.Scheme.fromSpecResidueField` (the inner places
and their points `x_v`), `CategoryTheory.Over.pullback` (fibres), `GaloisField`, `finsum` (trace sums),
`LaurentPolynomial` (the torus), `Polynomial.aroots`, `Polynomial.reverse` and `Polynomial.nextCoeff`
(fitted polynomials, their reverses and traces).

### From Tau Ceti

`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (Mathlib's `Sheaf.H` of the underlying abelian sheaf
on the Zariski site), `TauCeti.AlgebraicGeometry.AbelianVariety` with
`TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`, `TauCeti.TateModule`;
`TauCeti.Topology.godementResolution`, `TauCeti.Topology.rightDerivedΓIsoGodement` and
`TauCeti.Topology.moduleCohomologyForgetComparison` (on a topological space, Godement cohomology of a sheaf
of modules is its derived global sections and these are `Sheaf.H` of the underlying abelian sheaf,
naturally in the sheaf), in 5.12 (h); `TauCeti.AlgebraicGeometry.IsProjective` (a closed immersion over the
base into the projective bundle of a finite-type quasi-coherent module), in 3.8 (c) and for the base in
2.3 (d); `TauCeti.AlgebraicGeometry.AbelianScheme` (a group object over the base, proper and smooth with
geometrically connected fibres), with an H-projective structure morphism the abelian schemes of 2.3 (d)
and 3.9 (c); `AlgebraicGeometry.Scheme.IsProjectiveOver` (projective over a ring), in the body of
(R₀)_k.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

§4.2 (`Ш` of a constant elliptic curve, Checks), §4.5 (BSD(A)), §5.3 (Kato and Trihan), §§10.1–10.2
(packages, their existence and uniqueness), §10.4 (bases, completions, degrees, abelian varieties, duals,
`NT`, regulators of real pairings, local data, `Setup(v)`, local polynomials, continuations, Néron models,
volume data, restriction data, the formula, with the comparison to its Layer 4), §10.6 ((R), (R₀)), §10.7
(clauses (1)–(9) and the joints, (c) proved), §10.8 (the headline on the formal route).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII

§1.2 (b), (d) (duality by a Poincaré class; the statement file's `Dual`), §3.8 (a), (b) (Jacobian retracts;
`exists_picVar`, the Picard variety of a smooth projective geometrically connected variety with a rational
point, injective on points with image containing `n` times every torsion class).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

§1.1 (bases, places, completions, windows, `deg B | deg v`), §1.2 (the sheaf of points and `Ш`, with (e) the
comparison with restriction data), §1.3 (the minimal finiteness statement), §5.2 (c) (the minimal finiteness
statement given Strong(p) and JR(K)).

### From TauCetiRoadmap.ResolutionInPositiveCharacteristic

§8.1 ((R₀)_k, restated in the Lean file as `ResolutionByProjectiveModifications`, with the H-projective
morphisms of its Layer 8 as `IsHProjective`, both with that roadmap's bodies), §9.4 (c) (dense open
immersion of an integral smooth quasi-projective variety into an integral smooth projective one, given
(R₀)_k).

### From TauCetiRoadmap.NeronModelsAndHeights

§1.1 (the torus and the window of the line), §2.2 (a) (Néron models, `c_v`), (b) (the class of Néron models;
clause (1) existence), (d) (comparison with the statement file), §3.4 (b), (c) (the Lie bundle, `χ`, local
volumes, `volume(G, E)`).

### From TauCetiRoadmap.NeronModelsAndHeightsPartII

§1.1 (a)–(d) (fitted and Frobenius polynomials, the theorem for `G`, the hypothesis, consequences with the
extension of the field and the arithmetic polynomial; fittedness restated in the Lean file as
`IsFittedToCounts` with `pointOver`), §1.6 (the hypothesis holds), §2.2 (a)–(c), (g) (local
Galois data, local polynomials, the local factors theorem with `P(0) = 1`, `P(1) > 0`, `c_v ≠ 0`,
`vol_v = P(1)·c_v` and good places, the local setup),
§3.3 (absolute degrees, heights, witnesses, regulators), §3.4 (b) (the Mordell–Weil package), §3.5 (model,
extend, bound).

### From TauCetiRoadmap.AbelianDualityAndLifting

§1.1 (a1), (a2), (b), (g) (groups, abelian varieties, coverage, duality, tangent modules),
§2.4 (the class of the dual: existence, isogenies, (product), (descent) and the other clauses).

### From TauCetiRoadmap.FunctionFieldLeadingTerms

§1.1 (a) (fractions over a commutative ring, their products, inverses, maps, cross-equality, series, ghost
components and values over a field), (b), (c) (additivity of ghost components, ring maps, uniqueness),
§1.2 (`gh_n(det(1 − X·A)) = −tr(A^n)`), §1.3 (a) (leads: existence, uniqueness, products, inverses, maps),
§1.5 (b) (the class of the sign on the torus), §1.26 (trace sums and `IsL(p, A, L)`; two L-fractions are
cross-equal), §1.27 (families over a window, their abelian scheme and generic triple).

### From TauCetiRoadmap.DeligneWeightsAndPurity

§§1.4–1.5 (the Weil estimate and point counts of abelian varieties), §4.3 (purity of geometric Frobenius on
`H^i` of a smooth projective variety over `𝔽_q`).

§4.8 (Weil's theorems in the arithmetic normalisation: for `X₀` smooth and projective of pure dimension
`d` over a finite field `k`, `Ω` algebraically closed containing `k`, `ℓ` invertible in `k` and `g` the
base change of the identity of `X₀` along `Spec` of `a ↦ a^(#k)` on `Ω`, the alternating trace of `g^*` on
`H^*(X₀ ⊗_k Ω, ℚ_ℓ)` is `#X₀(k)/(#k)^d`, and the eigenvalues of `g^*` on `H^i` have absolute value
`(#k)^(−i/2)` under every embedding into `ℂ`), the field arith of 3.8 (a).

### From TauCetiRoadmap.WeilConjectures

§0.2 (closed points as Frobenius orbits).

### From TauCetiRoadmap.EtaleCohomologyFoundations

§F.3.0 (`H^q(X, F) = 0` for `q > 2 dim X`), §F.3 (finiteness), §F.4.2
(`RΓ(X, K_(ℤ_ℓ)) ≅ Rlim RΓ(X, K_n)`), §F.4.5 (rational realisation, finite-dimensional cohomology), §F.10.2
(absolute Frobenius acts as the identity; pullback by the base change of the identity along the arithmetic
Frobenius is the inverse of the geometric action).

### From TauCetiRoadmap.GL2AutomorphicRepresentationsAndTransfer

§§R17.6.3a and R17.6.3b (the Lefschetz–Verdier formula; local terms of contracting correspondences at
isolated fixed points), for the field semi.

### From TauCetiRoadmap.SchemeAndStackFoundations

§2.1 (pullback on étale cohomology), §2.5 (Godement resolutions, Grothendieck vanishing), §2.6 (coherent
cohomology of a proper scheme over a field is finite-dimensional), §2.11 (Kummer sequences for `n`
invertible); the section of Layer 2 on Godement cochains on the small étale site (the Godement
resolution along geometric points, its acyclicity, the
isomorphism of `δ`-functors with `Sheaf.H` that is the identity in degree `0`, and independence of the
family of geometric points), in 5.12 (c); §2.27 (the comparison of the cohomology of the Godement complex
with `Sheaf.H` is, on the Zariski site, natural in the sheaf and compatible with connecting maps, and, on
the Zariski site and on the small étale site, compatible with pullback along morphisms of schemes), in
5.12 (c), (h).

### From TauCetiRoadmap.SieveMethodsAndPrimePatterns

§5.4 (its uniform algebraic point counts), an alternative route to the first clause of 2.3 (a).

### From TauCetiRoadmap.JacobianChallenge

§E.2 (abelian varieties are projective), through the coverage clause.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

§0.31 (limits of model heights over algebraically closed constant fields) and the section of its Layer 1
on the Néron–Tate pairing over the function field of a curve by Néron models (its clause (c), the limit of
model heights over `n²`), compared in 5.12 (d).

## References

- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December 19,
  2026 edition, github.com/openai/math (not peer reviewed): Theorem 1.2 and §1 (p. 2), §13.2 (p. 63), §13.4
  (p. 70), §13.5 (pp. 73–74).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, github.com/openai/math,
  folder lean/OAI, commit 25d68c0 (machine-written, not refereed): the files named in the section on
  provenance.
- [KT03] K. Kato and F. Trihan, *On the conjectures of Birch and Swinnerton-Dyer in characteristic p > 0*,
  Invent. Math. 153 (2003), 537–592: the main theorem of Chapter I (p. 541).
- [MilneADT] J. S. Milne, *Arithmetic Duality Theorems*, second edition, 2006: III, Proposition 9.6 and
  Corollary 9.7 (pp. 297–298).
