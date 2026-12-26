# Roadmap: Galois groups of polynomials, part III — transitive groups through degree eleven, radicals, Kummer theory, arithmetic equivalence and densities of factorization patterns

**Summary.** The Galois group of a separable irreducible polynomial of degree `n` permutes its roots
transitively, so once the roots are numbered it is a transitive subgroup of `Sₙ`, well defined up to
conjugacy. This roadmap continues [Galois groups of
polynomials](../../Completed/PolynomialGaloisGroups/README.md), the completed *base roadmap*, which
classifies these groups for `n ≤ 5`, builds resolvents and realizes `Sₙ` over `ℚ`. Part III takes up
three questions that the base roadmap leaves aside. Which transitive groups occur in degrees six to
eleven? When are the roots of a polynomial expressible by radicals? Does the zeta function of a
number field determine the field?

For `n = 1, …, 11` the transitive subgroups of `Sₙ` fall into `1, 1, 2, 5, 5, 16, 7, 50, 34, 45, 8`
conjugacy classes, the counts of Butler and McKay. Conjugacy is taken in the full symmetric group,
not as abstract isomorphism: the subgroups `6T7` and `6T8` of `S₆` are both isomorphic to `S₄` and
count twice. The labels `nTj` follow the numbering of Hulpke's TransGrp library, and completeness is
proved by descent through transitive maximal subgroups. As a consequence, every separable
irreducible polynomial of degree at most eleven has exactly one label. For instance `X⁶ − 2` over
`ℚ` has the dihedral label `6T3`, not the even label `6T4` of the same order, because its
discriminant is not a square.

Mathlib proves that an irreducible polynomial with a root expressible by radicals has a solvable
Galois group. This roadmap proves the converse in characteristic zero: for a finite Galois extension
`E/F`, the Galois group is solvable exactly when every element of `E`, embedded in an algebraic
closure of `F`, is expressible by radicals over `F`. The radicals must be taken in the algebraic
closure, not inside `E`, because adjoining roots of unity can leave `E`. Likewise every polynomial
over a field of characteristic zero, reducible or not, has solvable Galois group exactly when all of
its roots are expressible by radicals.

For quintics, Dummit's test asks whether a resolvent sextic has a root in the base field; its roots
are the values of an invariant on the six cosets of the Frobenius group `F₂₀` of order 20 in `S₅`.
The base roadmap proves the test only when the sextic is separable. Following Chapman, this roadmap
shows that over a field in which `5 ≠ 0` the sextic of a monic separable irreducible quintic is
separable; over `𝔽₅` the quintic `X⁵ − X − 1` shows that `5 ≠ 0` is needed. Hence, in characteristic
zero, the roots of a monic irreducible quintic are expressible by radicals exactly when its sextic
has a root in the base field.

The formulas of Cardano and Ferrari are proved over every field where they make sense: if `ω` is a
primitive cube root of unity, `u³ + v³ = −q` and `uv = −p/3`, the roots of `X³ + pX + q` are
`u + v`, `ωu + ω²v` and `ω²u + ωv`, and every factorization arises this way from the Lagrange
resolvents of the roots; the roots of a depressed quartic are half-sums of square roots of the roots
of Ferrari's cubic `X³ + 2bX² + (b² − 4d)X − c²`.

Two subgroups of a finite group are *almost conjugate* when they meet every conjugacy class in the
same number of elements. Gassmann's theorem says: if `E` is a number field Galois over `ℚ`, the
fixed fields of two almost-conjugate subgroups of its Galois group have the same number of ideals of
each norm, hence the same Dedekind zeta function. Moreover, for a finite Galois extension `E/F`, the
fixed fields of two subgroups are isomorphic as `F`-algebras exactly when the subgroups are
conjugate. An almost-conjugate, nonconjugate pair in `S₁₆`, placed in a Galois extension of `ℚ` with
group `S₁₆`, then yields two nonisomorphic number fields with the same zeta function. The converse
of Gassmann's theorem belongs to the Finite Group Invariants roadmap.

Layers 5, 6 and 7 build the classical theory of equations on top of Galois theory. For an
automorphism `σ` of order `n` of a field `E/F`, where `F` contains a primitive `n`-th root of unity,
the Lagrange resolvents `(η, y) = ∑_{k<n} ηᵏ σᵏ(y)` satisfy `σ((η, y)) = η⁻¹ (η, y)`, have `n`-th
powers in `F` when `σ` generates `Gal(E/F)`, recover `y` as `(1/n) ∑_η (η, y)`, and a nonzero
resolvent at a primitive `n`-th root of unity generates the cyclic extension. Kummer theory is
completed into a correspondence: in an algebraic closure, if `F` contains a primitive `n`-th root of
unity, `B ↦ F(B^{1/n})` is an inclusion-preserving bijection from the subgroups `F^{×n} ⊆ B ⊆ F^×`
onto the abelian extensions whose Galois group has exponent dividing `n`, and `Gal(F(B^{1/n})/F)` is
isomorphic to `Hom(B/F^{×n}, μₙ)` through the Kummer pairing when `B/F^{×n}` is finite.

Every field isomorphism `σ : K → K'` extends to an isomorphism between a splitting field of `f` over
`K` and one of `σ(f)` over `K'`, and the degree of a splitting field of a polynomial of degree `n`
divides `n!`, with no separability hypothesis. Over every field `F` the fixed field of `Sₙ` acting
on `F(t₁, …, tₙ)` is `F(s₁, …, sₙ)`, over which `F(t₁, …, tₙ)` is Galois of degree `n!`; the general
polynomial `Xⁿ + a₁Xⁿ⁻¹ + ⋯ + aₙ` over `F(a₁, …, aₙ)` is irreducible for `n ≥ 1` and has Galois
group `Sₙ` for every `n`, and for `n ≥ 5` none of its roots is expressible by radicals
(Abel–Ruffini).

Finally, for a monic integer polynomial `f` that is separable over `ℚ`, the proportion of primes
`p ≤ N` for which `f mod p` is separable with a given factorization pattern tends to the proportion
of elements of `Gal(f/ℚ)` with that cycle type.

Besides the base roadmap, this roadmap builds on Representation Theory, which provides
almost-conjugacy and the pair in `S₁₆`, and on Number Field Arithmetic, which describes the primes
of a fixed field through double cosets. In turn, the Belyi maps roadmap uses the reference groups
through degree eleven, and Finite Group Invariants uses the two fixed-field theorems.

Section 3.4 and Layers 5, 6 and 7 rest on Mathlib's splitting fields, Galois correspondence,
Dedekind's independence of characters and the field `solvableByRad` of elements expressible by
radicals. From Tau Ceti they take the Galois groups of polynomials of the
[Galois groups of polynomials] roadmap (the faithful action on roots, the cubic and quartic
classification, the resolvent cubic, factorization patterns modulo primes), Dedekind's reduction
theorem of [Number field arithmetic] 3.10, the Kummer fields `F(B^{1/n})` with their degree and
their intermediate fields when `B` is finite modulo `n`-th powers, and the natural-density
Chebotarev theorem of the [Chebotarev] roadmap, with Tau Ceti's density of splitting types in a
subfield of a Galois extension, of which the density of factorization patterns is the polynomial
form. The fixed field of `Sₙ` is in Tau Ceti in the vocabulary of symmetric algebras: the Galois
theory of `Sym M` over its invariants for a faithful representation of a finite group, part of which
[Reflection invariant theory] 2.4 uses, and the invariants of the permutation representation of
`Sₙ`, an Example of its Layer 2. 6.3 states it on `F(t₁, …, tₙ)`. Galois's theorem that a polynomial
in characteristic zero is solvable by radicals exactly when its Galois group is solvable is 3.1–3.2;
3.4 and Layer 6 supply the classical formulas and the general polynomial that make that theorem
concrete. The general polynomial of degree `n` has Galois group `Sₙ`, for every `n` and every field:
6.4 states it and derives it from the fixed field of `Sₙ`, and the theorem of Abel and Ruffini
follows from it. For `n ≥ 2` and `(n, char F) ≠ (2, 2)` the same group is the first level of Odoni's
theorem, [Arithmetic dynamics] 5.59. Lagrange resolvents for arbitrary characters of a finite Galois
group, with their equivariance and their value at the trivial character, are
[ClassicalArithmeticCompletion] 7.71; the cyclic resolvents here are their explicit form, and what
7.71 states is not a target here.

Layer 1 is pure finite group theory: it counts the classes and extends the labels through degree
eleven. Layer 2 carries the classification over to polynomials and needs only Layer 1. Layer 3
(radicals) and Layer 4 (arithmetic equivalence) depend neither on Layers 1 and 2 nor on each other.
Layer 3 uses the base roadmap's quintic resolvent; Layer 4 uses its realization of `S₁₆` and the
pair in `S₁₆`. Section 3.4, at the end of Layer 3, states the formulas of Cardano and Ferrari, with
proofs in `Suggested.lean`. Layer 5 builds the Lagrange resolvents of a cyclic extension and the
Kummer correspondence. Layer 6 extends isomorphisms to splitting fields, bounds their degree, and
treats the action of `Sₙ` on rational functions, the general polynomial and the theorem of Abel and
Ruffini. Layer 7 proves the density theorem for factorization patterns modulo primes. Layers 5, 6
and 7 use none of Layers 1–4, except that a Check of 6.4 cites 3.2.

## Conventions

- **Permutations.** `Equiv.Perm (Fin n)` multiplies by composition, `(σ * τ) x = σ (τ x)`. Points
  are zero-based. A subgroup `G` is conjugated by `τ` as
  `Subgroup.map (MulAut.conj τ).toMonoidHom G`, the subgroup `τ G τ⁻¹`; this is the convention of
  `TauCeti.TransitiveGroupLabel`, and it agrees with the pointwise action of
  `ConjAct (Equiv.Perm (Fin n))` on `Subgroup (Equiv.Perm (Fin n))` (scoped `Pointwise`).
- **Labels.** An index `j : TauCeti.TransitiveGroupIndex n = Fin (TauCeti.numTransitiveGroups n)`
  displays as the label `nT(j+1)`. The rows of degree six to eleven are those of the TransGrp
  library at commit `165fc21` (file `lib/trans.grp` for degrees six and seven,
  `data/trans8.grp` to `data/trans11.grp` for degrees eight to eleven), in the library's order. Its
  one-based cycles are translated to zero-based ones by subtracting one from every point.
- **Classes.** "Conjugacy class of transitive subgroups" always means conjugacy in the full
  `Equiv.Perm (Fin n)`, never in a smaller normalizer.
- **Radicals.** The radical closure of `F` is `solvableByRad F (AlgebraicClosure F)`. A
  polynomial is solvable by radicals when **all** of its roots in `AlgebraicClosure F` lie in it;
  this is the notion of Milne's Theorem 5.34 (a radical tower containing a splitting field).
- **Almost-conjugacy.** Subgroups `H, K` of a finite group `G` are almost conjugate when they meet
  every conjugacy class of `G` in the same number of elements. This is Tau Ceti's
  `Subgroup.AlmostConjugate`, which quantifies over Mathlib's `ConjClasses G` and counts with
  `Nat.card` (the relation Induction–Restriction Layer 2.1 plans); Sutherland calls the same
  relation rational or Gassmann equivalence (Proposition 2.6 (ii)).
- **Zeta coefficients.** `TauCeti.dedekindZetaCoeff K n` is the number of ideals of `𝓞 K` of
  absolute norm `n`, the coefficient sequence of Mathlib's `NumberField.dedekindZeta K`. It counts
  the zero ideal, so its value at `n = 0` is `1`.
- **Polynomials and Galois groups.** "Galois group `Sₙ`" is Tau Ceti's
  `Polynomial.HasFullSymmetricGaloisGroup`: `f` is separable and every permutation of its roots in a
  splitting field comes from a Galois automorphism.
- **Rational functions.** `F(t₁, …, tₙ)` is `FractionRing (MvPolynomial (Fin n) F)` with
  `tᵢ₊₁` the variable `i : Fin n`; `sⱼ` is the elementary symmetric polynomial
  `MvPolynomial.esymm (Fin n) F j`. The general polynomial uses the same field: it is Mathlib's
  free monic polynomial `Polynomial.freeMonic F n` read over the field of fractions, so the
  variable `k : Fin n` is the coefficient of `Xᵏ` and `aⱼ` is the variable `n − j`.
- **Kummer fields.** For a subgroup `B` of `F^×`, `F(B^{1/n})` is Tau Ceti's
  `TauCeti.kummerField Ω n B`, the subfield of `Ω` generated by the `n`-th roots of the elements of
  `B`; `F^{×n}` is the range of `powMonoidHom n`, and `μₙ` is `rootsOfUnity n F`.
- **Resolvents.** `(η, y)` is `lagrangeResolvent σ n η y`, an `F`-linear map in `y`. The sum runs
  over `k < n` for the given `n`, which the statements tie to the order of `σ`; at `n = 0` the
  resolvent is `0`.
- **Factorization patterns.** For `f ∈ ℤ[X]` and a prime `p`, `Polynomial.factorDegrees f p` is
  the multiset of degrees of the monic irreducible factors of `f mod p`, with multiplicity, and
  `Equiv.Perm.fullCycleType` is the cycle type of a permutation with fixed points counted as
  cycles of length `1`.
- **Characteristic.** Each statement of 3.4 and Layers 5 to 7 carries the characteristic hypothesis
  its route needs and no more: Cardano needs a primitive cube root of unity (so `3 ≠ 0`), Ferrari's
  factorization a nonzero `w` with `w² = 2u` (so `2 ≠ 0`); the irreducibility of the general
  polynomial, its Galois group `Sₙ` and the Abel–Ruffini theorem hold over every field, since
  neither Mathlib's direction of Galois's theorem nor the fixed field of `Sₙ` of 6.3 has a
  characteristic hypothesis.

**Checks for the conventions.**

- On `Fin 3`, `((0 1) * (1 2)) 0 = (0 1) ((1 2) 0) = 1`, while `((1 2) * (0 1)) 0 = 2`: the product
  is composition, applied right to left.
- Conjugating the subgroup `⟨(0 1)⟩ ≤ Equiv.Perm (Fin 3)` by `τ = (1 2)` gives `⟨(0 2)⟩`, since
  `τ (0 1) τ⁻¹ = (τ 0 τ 1) = (0 2)`. Conjugating by `τ⁻¹` gives the same subgroup here, so the
  direction is pinned by the next Check instead.
- The TransGrp row `6T6` has one-based generators `(3,6)` and `(1,3,5)(2,4,6)`; zero-based they are
  `(2 5)` and `(0 2 4)(1 3 5)`. Conjugating `(2 5)` by `r = (0 2 4)(1 3 5)` gives
  `(r(2) r(5)) = (4 1)`, and by `r²` gives `(0 3)`: a direction error would exchange these two.
- `TauCeti.dedekindZetaCoeff ℚ 0 = 1` (the zero ideal) and `TauCeti.dedekindZetaCoeff ℚ n = 1` for
  every `n ≥ 1` (the ideal `nℤ`); for `ℚ(i)` the coefficient at `5` is `2`, from `(2 + i)` and
  `(2 − i)`.

## Layer 1: transitive subgroups of `Sₙ` in degrees six to eleven

### 1.1 Conjugacy classes of transitive subgroups

Define `TauCeti.TransitiveSubgroupClass (Fin n)` as the set of orbits of
`ConjAct (Equiv.Perm (Fin n))`, acting pointwise on `Subgroup (Equiv.Perm (Fin n))`, that contain a
subgroup acting transitively on `Fin n`.

- Transitivity is a conjugation invariant, so an orbit that contains one transitive subgroup
  consists of transitive subgroups.
- For a finite type `α` with `Nat.card α = n`, an equivalence `α ≃ Fin n` induces a bijection
  between the conjugacy classes of transitive subgroups of `Equiv.Perm α` and
  `TauCeti.TransitiveSubgroupClass (Fin n)`, and the bijection does not depend on the equivalence,
  since two equivalences differ by an element of `Equiv.Perm (Fin n)`.
- For `1 ≤ n ≤ 5`, sending a label `j` to the class of `TauCeti.referenceSubgroup n j` is a
  bijection from `TauCeti.TransitiveGroupIndex n` onto `TauCeti.TransitiveSubgroupClass (Fin n)`;
  this is the native classification of the base roadmap (Layer 6) in counting form.

*Needs:* Mathlib `ConjAct`, `MulAction.orbitRel`, `MulAction.IsPretransitive`; the native
classification for `n ≤ 5` (Tau Ceti `TauCeti.existsUnique_transitiveGroupLabel_five` and its
degree-three and degree-four forms).

*In Tau Ceti:* `TauCeti.TransitiveSubgroupClass` (on any type), `TauCeti.TransitiveSubgroupClass.isPretransitive_of_mk_eq`, `TauCeti.TransitiveSubgroupClass.congr` with `TauCeti.TransitiveSubgroupClass.congr_eq_congr` (for any equivalence `α ≃ β`), `TauCeti.TransitiveSubgroupClass.reference_bijective`, and for the Checks `TauCeti.natCard_transitiveSubgroupClass_fin` (`1 ≤ n ≤ 5`) and `TauCeti.natCard_transitiveSubgroupClass_fin_zero`.

**Checks.**

- `n = 4`: the transitive subgroups of `S₄` are the three conjugates of `C₄`, the normal Klein
  group, the three conjugates of `D₄`, `A₄` and `S₄`, nine subgroups in five classes. A definition
  counting subgroups instead of classes gives 9.
- `n = 0`: `Fin 0` is empty, the trivial subgroup acts transitively vacuously, and there is one
  class, whereas `TauCeti.numTransitiveGroups 0 = 0`. The count of 1.4 is therefore stated from
  `n = 1`, and the class count is not the native row count at `n = 0`.
- `n = 2`: the trivial subgroup does not act transitively on two points, so the only class is
  `S₂`. A definition that dropped the transitivity condition would count 2.

### 1.2 Completeness by descent through transitive maximal subgroups

Let `α` be finite and let `𝓡` be a finite set of transitive subgroups of `Equiv.Perm α` containing
`⊤`, such that for every `R ∈ 𝓡` every maximal subgroup of `R` that acts transitively on `α` is
conjugate in `Equiv.Perm α` to a member of `𝓡`. Prove that every transitive subgroup of
`Equiv.Perm α` is conjugate to a member of `𝓡`. The proof is a strong induction on `|R|` over the
members `R` that contain a conjugate of the given group `G`: if that conjugate is `R` there is
nothing to prove; otherwise it lies in a maximal subgroup `M` of `R` (`Finite.to_isCoatomic`),
`M` acts transitively because it contains a transitive group, and `M` is conjugate to a member
of `𝓡` of smaller order.

Prove the invariants that separate rows: conjugate subgroups of `Equiv.Perm α` have the same
order, the same parity (containment in `alternatingGroup α`), the same primitivity, and the same
number of elements of each full cycle type.

*Needs:* Mathlib `Finite.to_isCoatomic`, `Subgroup.closure`, `alternatingGroup`,
`MulAction.IsPreprimitive`, `Equiv.Perm.cycleType`; 1.3 for the rows.

*In Tau Ceti:* `TauCeti.exists_map_conj_mem_of_isPretransitive` (for any set `𝓡` containing `⊤`); for the invariants, `Equiv.conj_eq_permCongrHom` with `Equiv.map_permCongrHom_le_alternatingGroup_iff` and `Equiv.isPreprimitive_map_permCongrHom_iff`, and `Subgroup.almostConjugate_conj_smul` with `Subgroup.almostConjugate_iff_forall_natCard_cycleType_eq` (counts by cycle type, which on a fixed `α` determine the counts by full cycle type).

**Checks.**

- Degree 3 with `𝓡 = {S₃, A₃}`: the maximal subgroups of `S₃` are `A₃` and three subgroups of order
  2, which fix a point; the only maximal subgroup of `A₃` is trivial. The hypothesis holds and the
  criterion classifies degree three, the orders descending `6 → 3`.
- Degree 4 with `𝓡 = {S₄, A₄, D₄, C₄}`: the hypothesis fails at `A₄` and at `D₄`, which both have
  the normal Klein group as a transitive maximal subgroup, conjugate to no member. Adding it gives the five
  classes of 1.1; the omitted class is exactly the one the failed hypothesis points at.
- Separation by invariants in degree 6: `6T1` and `6T2` have order 6 and differ in cycle types
  (`6T1` contains a 6-cycle); `6T3`/`6T4` and `6T9`/`6T10` are separated by parity; among the
  three rows of order 24, `6T7` is even, and `6T6 ≅ A₄ × C₂` has no element of order 4 while
  `6T8 ≅ S₄` does.

### 1.3 The reference family through degree eleven

Extend the native family in place, without a second index type or subgroup family:

- `TauCeti.numTransitiveGroups n` takes the values `16, 7, 50, 34, 45, 8` for `n = 6, …, 11` and
  stays `0` for `n > 11`; the values for `n ≤ 5` do not change.
- For `6 ≤ n ≤ 11` and `j : TauCeti.TransitiveGroupIndex n`, `TauCeti.referenceSubgroup n j` is the
  closure of the zero-based translations of the generators of row `j + 1` of degree `n` in the
  TransGrp library at commit `165fc21`. The rows of degree at most five, and every native theorem
  about them, do not change.
- `TauCeti.TransitiveGroupLabel` keeps its definition, ambient conjugacy to the reference row.

Its API:

- every row acts transitively; its order, parity, primitivity and solvability are theorems row by
  row (the values for degrees 6, 7 and 11 are the Checks below; for degrees 8 to 10 they are
  computed from the generators);
- the column theorems `TauCeti.isPreprimitive_referenceSubgroup_iff`,
  `TauCeti.isSolvable_referenceSubgroup_iff` and `TauCeti.referenceSubgroup_le_alternatingGroup_iff`
  stay restricted to `n ≤ 5`, as they are at the pinned Tau Ceti, and
  `TauCeti.numTransitiveGroups_eq_zero_of_six_lt` is replaced by the vanishing of the count above
  eleven; their consumers are refactored. Unrestricted, the
  primitivity column would assert that `6T6` is primitive (it has `n ≠ 4`) and the solvability
  column that `6T16 = S₆` is solvable (it has `n ≠ 5`); both are false;
- **the `6T6` comparison**: for `r = (0 2 4)(1 3 5)` and `t = (2 5)`, the closure of `{r, t}` is
  `TauCeti.referenceSubgroup 6 5` (the label `6T6`). It has order 24, acts transitively, preserves
  the block system `{{0,3},{1,4},{2,5}}`, acts on the three blocks through the cyclic group of
  order 3 (the label `3T1`), and is isomorphic to `A₄ × C₂`: the conjugates `(2 5), (1 4), (0 3)`
  of `t` generate an elementary abelian group of order 8 that `r` permutes cyclically, its
  diagonal `(0 3)(1 4)(2 5)` is central, and the even part with `r` is `V₄ ⋊ C₃ ≅ A₄`.

For degrees seven to eleven these statements are not expressible at the pinned Tau Ceti, where
`TauCeti.TransitiveGroupIndex n` is empty for `n > 6`; they are targets of the evolved family.

*Needs:* the TransGrp generator input; Mathlib `Subgroup.closure`, `alternatingGroup`,
`MulAction.IsBlock`, `MulAction.IsPreprimitive`; Tau Ceti's native family and its degree-at-most-five
theorems.

*In Tau Ceti:* for degree six, `TauCeti.numTransitiveGroups_six`, the rows `TauCeti.referenceSubgroup_six_zero` to `TauCeti.referenceSubgroup_six_fifteen` (the `6T6` row is `TauCeti.referenceSubgroup_six_five`), `TauCeti.isPretransitive_referenceSubgroup`, and the parity, primitivity and solvability columns `TauCeti.referenceSubgroup_six_le_alternatingGroup_iff`, `TauCeti.isPreprimitive_referenceSubgroup_six_iff` and `TauCeti.isSolvable_referenceSubgroup_six_iff`, with their label forms `TauCeti.TransitiveGroupLabel.le_alternatingGroup_iff_label_six`, `TauCeti.TransitiveGroupLabel.isPreprimitive_iff_label_six` and `TauCeti.TransitiveGroupLabel.isSolvable_iff_label_six`.

**Checks.** The degree-six rows, computed from the TransGrp generators (order, parity `+` for even,
primitive, solvable):

| label | group | order | parity | primitive | solvable |
|---|---|---|---|---|---|
| `6T1` | `C₆` | 6 | − | no | yes |
| `6T2` | `S₃` (regular) | 6 | − | no | yes |
| `6T3` | `D₆` | 12 | − | no | yes |
| `6T4` | `A₄` | 12 | + | no | yes |
| `6T5` | `C₃ × S₃` | 18 | − | no | yes |
| `6T6` | `A₄ × C₂` | 24 | − | no | yes |
| `6T7` | `S₄` | 24 | + | no | yes |
| `6T8` | `S₄` | 24 | − | no | yes |
| `6T9` | `S₃ × S₃` | 36 | − | no | yes |
| `6T10` | `C₃² ⋊ C₄` | 36 | + | no | yes |
| `6T11` | `S₄ × C₂` | 48 | − | no | yes |
| `6T12` | `A₅` | 60 | + | yes | no |
| `6T13` | `C₃² ⋊ D₄` | 72 | − | no | yes |
| `6T14` | `S₅` | 120 | − | yes | no |
| `6T15` | `A₆` | 360 | + | yes | no |
| `6T16` | `S₆` | 720 | − | yes | no |

- Four rows are primitive, matching the primitive count 4 of Conway–Hulpke–McKay Table 2; five
  are even and twelve solvable.
- Degree 7: `7T1 = C₇` (7, +), `7T2 = D₇` (14, −), `7T3 = F₂₁` (21, +), `7T4 = F₄₂` (42, −),
  `7T5 = PSL(3,2)` (168, +), `7T6 = A₇` (+), `7T7 = S₇` (−); all primitive, the first four
  solvable.
- Degree 11: `11T1 = C₁₁`, `11T2 = D₁₁`, `11T3 = F₅₅`, `11T4 = F₁₁₀`, `11T5 = PSL(2,11)` (order
  660), `11T6 = M₁₁` (order 7920), `11T7 = A₁₁`, `11T8 = S₁₁`; all primitive, the first four
  solvable; `11T2`, `11T4` and `11T8` are odd (a reflection is a product of five transpositions,
  and `x ↦ 2x` is a 10-cycle) and the other five are even (`F₅₅` is generated by an 11-cycle and a
  product of two 5-cycles; `PSL(2,11)` and `M₁₁` are simple).
- The primitive rows number `7, 7, 11, 9, 8` in degrees `7, 8, 9, 10, 11` (Conway–Hulpke–McKay
  Table 2); a primitivity column that kept the degree-five formula would make every row of degree
  6 to 11 primitive and give `16, 7, 50, 34, 45, 8`.
- `6T6` is odd, imprimitive and solvable; `6T16` is odd, primitive and not solvable. These are the
  two rows at which the unrestricted degree-five columns fail.

### 1.4 Completeness and separation of the rows through degree eleven

For each degree `6 ≤ n ≤ 11`, the rows of 1.3 satisfy the hypothesis of the descent criterion,
and any two distinct rows of the same degree are not conjugate. Both are finite statements about
explicitly generated subgroups; for each row they consist of the list of its transitive maximal
subgroups up to conjugacy in the row, each matched by an explicit conjugating permutation to a
row of smaller order, and, for each pair of rows, a separating invariant or a direct argument.
How a finite statement is proved is not prescribed.

- **the labelled classification**: for `1 ≤ n ≤ 11`, every transitive subgroup of
  `Equiv.Perm (Fin n)` has exactly one label `j` of 1.3, and distinct labels are not conjugate.
  With 1.1 this is the count read through the rows.
- **The count** (`card_transitiveSubgroupClass`). For `n = 1, …, 11`,
  `Nat.card (TauCeti.TransitiveSubgroupClass (Fin n))` is `1, 1, 2, 5, 5, 16, 7, 50, 34, 45, 8` (Butler–McKay,
  the classification through degree eleven, uncertified; the numbers for degrees 2 to 11 are Table
  2 of Conway–Hulpke–McKay, p. 7, `conway-hulpke-mckay` lines 282–285). The proof is 1.2 applied to the
  rows of 1.3, together with their pairwise nonconjugacy.

*Needs:* 1.1 (the classes and the native classification for `n ≤ 5`); 1.2 (the descent criterion
and the invariants that separate rows); 1.3 (the rows).

**Checks.**

- Conjugacy, not abstract isomorphism: the two subgroups `6T7` and `6T8` are isomorphic to
  `S₄` and have different parity (1.3), so they are not conjugate and count twice; abstract
  isomorphism types would count them once.

### Examples

- `6T6`, with its blocks and quotient `3T1`, as above.
- `6T7` and `6T8`: the two faithful transitive actions of `S₄` on six points, on the six edges of a
  tetrahedron (point stabilizer a non-normal Klein group; every element acts evenly) and on the
  cosets of a cyclic subgroup of order 4. They are not conjugate in `S₆`.

### Dependencies

Mathlib permutation groups and group actions; Tau Ceti `TauCeti.numTransitiveGroups`,
`TauCeti.referenceSubgroup`, `TauCeti.TransitiveGroupLabel` and their degree-at-most-five theorems;
the base roadmap Layers 1 and 6; the TransGrp generator input.

## Layer 2: Galois labels through degree eleven

### 2.1 The unique label

For a field `F` and a separable irreducible `f : F[X]` with `1 ≤ f.natDegree ≤ 11`, prove that
there is exactly one `j : TauCeti.TransitiveGroupIndex f.natDegree` with
`TauCeti.HasGaloisLabel f j`. The Galois image, read through any numbering of the roots, is
transitive (`TauCeti.isPretransitive_map_range_galActionHom_iff`); its label exists and is unique
by the labelled classification of 1.4; independence of the numbering is the native API. The label
determines the order of `f.Gal`, the parity of its action on the roots, primitivity and
solvability, by the comparison lemmas of `TauCeti.HasGaloisLabel` extended to the new rows. Like
1.3, this is not expressible at the pinned Tau Ceti for `f.natDegree ≥ 7`.

*Needs:* Tau Ceti `TauCeti.HasGaloisLabel`, `TauCeti.isPretransitive_map_range_galActionHom_iff`;
1.3 and 1.4.

**Checks.**

- `X⁶ − 2` over `ℚ` is irreducible (Eisenstein at 2); its splitting field `ℚ(2^{1/6}, ζ₆)` has
  degree 12, the Galois group acts on the six roots `2^{1/6} ζ₆^k` as the symmetries of a hexagon,
  and its discriminant `−6⁶ · (−2)⁵ = 2¹¹ · 3⁶` is not a square: the label is `6T3`, not the
  even `6T4` of the same order.
- `X⁶ + X⁵ + X⁴ + X³ + X² + X + 1 = Φ₇` over `ℚ`: the Galois group `(ℤ/7)ˣ ≅ C₆` acts regularly, so
  the label is `6T1`.
- `(X² − 2)(X⁴ + 1)` is separable and reducible, so it has no label: the image is intransitive.
- `(X² − 2)³` has two distinct roots and is not separable; it has no label of degree 6.

### Examples

`X⁶ − 2` and `Φ₇` as above.

### Dependencies

Layer 1; Tau Ceti's polynomial label API (the base roadmap Layer 6).

## Layer 3: radicals in characteristic zero

### 3.1 The radical criterion for finite Galois extensions

Let `F` have characteristic zero, let `E/F` be finite Galois, and let
`ι : E →ₐ[F] AlgebraicClosure F`. Prove

```text
Group.IsSolvable (E ≃ₐ[F] E) ↔ ∀ x : E, ι x ∈ solvableByRad F (AlgebraicClosure F)
```

(Milne, *Fields and Galois Theory* v5.10, Theorem 5.34, p. 77, `milne-fields` line 3409). The radical
closure is taken in the algebraic closure: adjoining roots of unity can leave `E`, and
`solvableByRad F E` can be smaller.

Route. For the forward direction put `N = Nat.card (E ≃ₐ[F] E)` and choose a primitive `N`-th root
of unity `ζ` in `Ω = AlgebraicClosure F` (`HasEnoughRootsOfUnity.exists_isPrimitiveRoot`; `N ≠ 0` in
`F` by characteristic zero); `ζ ∈ solvableByRad F Ω` by `solvableByRad.rad_mem`. In
`L = ι(E) ⊔ F(ζ)` the extension `L/F(ζ)` is Galois (`IsGalois.sup_right`) and its group embeds in
`E ≃ₐ[F] E` (`IntermediateField.restrictRestrictAlgEquivMapHom_injective`), so it is solvable.
Induct on `[L : K]` over intermediate fields `F(ζ) ⊆ K ⊆ L` contained in the radical closure: a
nontrivial solvable `Gal(L/K)` has a normal subgroup of prime index `p`
(`Group.IsSolvable.exists_normal_index_prime`), `p` divides `N`, so `K` contains a primitive `p`-th
root of unity, and the fixed field `M` is cyclic of degree `p` over `K`
(`IsGalois.normalAutEquivQuotient`), hence `M = K(α)` with `αᵖ ∈ K` (`isCyclic_tfae`) and
`M` lies in the radical closure. For the reverse direction take a primitive element of `E/F`
(`Field.exists_primitive_element`); `E` is the splitting field of its minimal polynomial, and
`isSolvable_gal_minpoly` gives solvability.

*Needs:* Mathlib `solvableByRad`, `solvableByRad.rad_mem`, `isSolvable_gal_minpoly`,
`isCyclic_tfae`, `HasEnoughRootsOfUnity.exists_isPrimitiveRoot`,
`AlgebraicClosure.hasEnoughRootsOfUnity`, `IsGalois.sup_right`,
`IntermediateField.restrictRestrictAlgEquivMapHom_injective`, `IsGalois.normalAutEquivQuotient`,
`Field.exists_primitive_element`; Tau Ceti `Group.IsSolvable.exists_normal_index_prime`.

*In Tau Ceti:* `TauCeti.isSolvable_iff_forall_mem_solvableByRad` (`TauCeti/FieldTheory/AbelRuffini.lean`).

**Checks.**

- `E = F`: the group is trivial and every element of `F` is in the radical closure; both sides
  hold.
- `E` the splitting field of `X⁵ − 2` over `ℚ`: the group is the Frobenius group of order 20,
  solvable, and `E = ℚ(2^{1/5}, ζ₅)` is generated by radicals.
- `E` the splitting field of `X⁵ − 4X + 2` over `ℚ`: the group is `S₅` (three real roots, prime
  degree), not solvable, and no root of this polynomial is in the radical closure.
- The statement is false with `solvableByRad F E` in place of the radical closure in the algebraic
  closure. For the cyclic cubic field `E` of `X³ − 3X + 1` over `ℚ` the group is `C₃`, solvable;
  but `E` is real and cubic, so no `x ∈ E ∖ ℚ` has a power in `ℚ` (its conjugates `ζx` would need
  nonreal roots of unity `ζ`), hence `solvableByRad ℚ E = ℚ` contains no root, while the radical
  closure in the algebraic closure contains all three.

### 3.2 Polynomial forms

- **All roots.** For `F` of characteristic
  zero and any `q : F[X]`, `Group.IsSolvable q.Gal` holds exactly when every root of `q` in
  `AlgebraicClosure F` lies in `solvableByRad F (AlgebraicClosure F)`. Route: the splitting field
  of `q` is normal (`Normal.of_isSplittingField`) and separable because the characteristic is zero
  (`Algebra.IsSeparable.of_integral`), even when `q` has repeated factors, so it is finite Galois;
  it embeds in the algebraic closure with image generated by the roots of `q`, and 3.1 applies.
- **Some root, for irreducible polynomials.** If `q` is irreducible, the condition holds as soon as
  one root lies in the radical closure, by `isSolvable_gal_of_irreducible`.
- **Prime degree.** If `q ∈ ℚ[X]` is irreducible of prime degree `p ≥ 5` and has exactly two
  nonreal roots, no root of `q` lies in `solvableByRad ℚ (AlgebraicClosure ℚ)`
  (`Polynomial.Gal.galActionHom_bijective_of_prime_degree`, `Equiv.Perm.not_isSolvable`).

*Needs:* 3.1; Mathlib `Normal.of_isSplittingField`, `Algebra.IsSeparable.of_integral`,
`isSolvable_gal_of_irreducible`, `Polynomial.Gal.galActionHom_bijective_of_prime_degree`,
`Equiv.Perm.not_isSolvable`.

*In Tau Ceti:* `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad` (the all-roots form).

**Checks.**

- `q = 0` and constant `q`: `q.Gal` is trivial and there are no roots; both sides hold.
- `(X⁵ − 4X + 2)(X − 1)` over `ℚ`: the root `1` is in the radical closure but the Galois group
  contains `S₅`, so a some-root form fails for reducible polynomials.
- `X⁵ − 4X + 2` has three real and two nonreal roots, so none of its roots is a radical expression;
  `X³ − 2` (prime degree 3, two nonreal roots) is solvable, which is why the prime-degree
  statement needs `p ≥ 5`.

### 3.3 The quintic resolvent: separation and Dummit's criterion

- **Separation.** Let `F` be a field in which `5 ≠ 0`
  and `f : F[X]` monic, separable and irreducible of degree five. Prove that the specialized sextic
  `TauCeti.quinticF20Spec.specialize F f` is separable, so that the base roadmap's criterion
  `TauCeti.isSolvable_gal_iff_exists_isRoot_specialize_quinticF20Spec` applies with no separation
  hypothesis. Route (Chapman's note, `chapman-quintics` lines 16–30, written over `ℚ`; the
  argument uses only `5 ≠ 0`). The six roots of the sextic are the values `θ₁, …, θ₆` of Dummit's
  invariant on the six cosets of `F₂₀` in `S₅`. The Galois group contains a 5-cycle `c`; number the
  roots `x₁, …, x₅` so that `c = (1 2 3 4 5)`. Then `c` fixes `θ₁` and permutes `θ₂, …, θ₆` in one
  cycle, so a coincidence `θᵢ = θⱼ` with `i ≠ j` propagates under powers of `c` to
  `θ₂ = θ₃ = θ₄ = θ₅ = θ₆`. The polynomial identities
  `θ₂ − θ₃ = (x₁ − x₄)(x₃ − x₅)[(x₂ − x₁)(x₂ − x₄) − (x₂ − x₃)(x₂ − x₅)]` and
  `θ₄ − θ₅ = (x₃ − x₄)(x₁ − x₅)[(x₂ − x₃)(x₂ − x₄) − (x₂ − x₁)(x₂ − x₅)]` (with Dummit's
  `θ₂ = (1 2 3)θ₁`, `θ₃ = (1 3 2)θ₁`, `θ₄ = (1 2)θ₁`, `θ₅ = (2 3)θ₁`, `θ₆ = (1 3)θ₁`, `dummit-quintics`
  lines 53–74) and the distinctness of the roots then force `2x₂ = x₁ + x₃ = x₄ + x₅` (in
  characteristic 2 they force `x₁ = x₃` or `x₄ = x₅` directly), so `5x₂` is the sum of the roots, an
  element of `F`, and `x₂ ∈ F` contradicts irreducibility.
- **Dummit's criterion, group form.** Under the same hypotheses (`5 ≠ 0` in `F`, `f` monic,
  separable and irreducible of degree five), `Group.IsSolvable f.Gal` holds exactly when the
  sextic has a root in `F`: the separation just proved is the separation hypothesis of the native
  criterion `TauCeti.isSolvable_gal_iff_exists_isRoot_specialize_quinticF20Spec`, so this form
  is that criterion applied to the separation theorem.
- **Dummit's criterion, radical form.** For `F` of characteristic zero
  and `f` monic irreducible of degree five, the roots of `f` lie in
  `solvableByRad F (AlgebraicClosure F)` exactly when `TauCeti.quinticF20Spec.specialize F f` has
  a root in `F` (Dummit, Theorem 1, p. 389, `dummit-quintics` lines 102–105, stated over `ℚ`; the
  proof uses only characteristic zero). When it does, the sextic is a linear factor times an
  irreducible quintic: the 5-cycle permutes the other five roots transitively and they are
  distinct.

*Needs:* Tau Ceti `TauCeti.quinticF20Spec`, `TauCeti.ResolventSpec.specialize`,
`TauCeti.isSolvable_gal_iff_exists_isRoot_specialize_quinticF20Spec`; the base roadmap Layer 4;
Mathlib Cauchy's theorem (`exists_prime_orderOf_dvd_card`); 3.2.

*In Tau Ceti:* `TauCeti.separable_specialize_quinticF20Spec` (with no separability hypothesis on `f`, which irreducibility and `5 ≠ 0` give), `TauCeti.isSolvable_gal_iff_exists_isRoot_specialize_quinticF20Spec_of_five_ne_zero`, `TauCeti.forall_rootSet_mem_solvableByRad_iff_exists_isRoot_specialize_quinticF20Spec`, `TauCeti.exists_irreducible_eq_X_sub_C_mul_of_isRoot_specialize_quinticF20Spec` (the linear factor times an irreducible quintic, for `5 ≠ 0`).

**Checks.**

- The two identities above hold in `ℤ[x₁, …, x₅]`, and the stabilizer of `θ₁` in `S₅` has order 20,
  generated by `(1 2 3 4 5)` and `(2 3 5 4)`; under the substitution action `(1 2 3 4 5)` sends
  `θ₂ ↦ θ₆ ↦ θ₃ ↦ θ₄ ↦ θ₅ ↦ θ₂`.
- `X⁵ − 2`: the sextic is `X⁶ − 50000 X` (Dummit's (2′) with `a = 0`, `b = −2`), separable, with the
  rational root `0`; the roots `2^{1/5} ζ₅^k` are radical.
- `X⁵ − 5X − 12`: the sextic has the rational root `40`; the Galois group is `D₅`.
- `X⁵ − X − 1`: the sextic has constant term `256 + 9375 = 9631`, which is prime, and neither
  `±1` nor `±9631` is a root; the group is `S₅` and the roots are not radical.
- `X⁵ − X` is separable and reducible; its sextic is `(X − 2)⁴ (X² + 16)`, which is not separable,
  and its rational root `2` does not put the Galois group (generated by a transposition) in a
  conjugate of `F₂₀`. The separation theorem is false without irreducibility; this is the native
  collision example.
- Over `𝔽₅` the Artin–Schreier quintic `X⁵ − X − 1` is irreducible and separable, with roots
  `α, α + 1, …, α + 4` and Galois group `C₅`. For this progression the bracket
  `(x₂ − x₁)(x₂ − x₄) − (x₂ − x₃)(x₂ − x₅)` is `(1)(−2) − (−1)(−3) = −5 = 0`, so `θ₂ = ⋯ = θ₆`, and
  the sextic is `(X − 3)(X − 2)⁵`, inseparable although the group is solvable and `3` is a root
  in `𝔽₅`. The hypothesis `5 ≠ 0` cannot be dropped: the last step of the argument divides by `5`.

### 3.4 Cardano's and Ferrari's formulas

*Needs:* Tau Ceti `Polynomial.isSplittingField_comp_X_add_C_iff`, `TauCeti.quartic_comp_X_sub_C`,
`TauCeti.resolventCubic`, `TauCeti.quarticD4Spec_specialize_depressed`; Mathlib `IsPrimitiveRoot`,
`IsAlgClosed`, `Polynomial.discr`; PolynomialGaloisGroups Layer 3, PolynomialGaloisGroups Layer 6.

*Cardano's formula.* The substitution `X ↦ X − a/3` turns `X³ + aX² + bX + c` into `X³ + pX + q`
with the same splitting field (Tau Ceti `Polynomial.isSplittingField_comp_X_add_C_iff`), and the
discriminant of `X³ + pX + q` is `−4p³ − 27q²` (Mathlib `Polynomial.discr`). The Galois group of a
cubic is classified in [Galois groups of polynomials] Layers 3 (the discriminant test) and 6 (the
labels). The three statements below are proved in `Suggested.lean`; they are API, not targets.

- **Cardano's formula** (`cardano`): over a field, if `ω` is a primitive cube root of unity,
  `u³ + v³ = −q` and `uv = −p/3`, then
  `X³ + pX + q = (X − (u + v))(X − (ωu + ω²v))(X − (ω²u + ωv))` (Stewart, §1.4, (1.3)–(1.8),
  pp. 25–26, and the three roots, p. 27; Stewart's `u`, `v` are the cubes of the `u`, `v` here,
  so that his (1.7) reads `uv = −p³/27`).
- **Existence** (`exists_cardano`): over an algebraically closed field with `3 ≠ 0`, every `p, q`
  admit such `u, v`: `u³` is a root of `t² + qt − p³/27` (Stewart, §1.4, (1.6)–(1.7), pp. 25–26,
  with the same change of notation). The hypothesis `3 ≠ 0` keeps `−p/3` a quotient: if `3 = 0`,
  Lean's `−p/3` is `0`, and `u = 0`, `v³ = −q` would satisfy both equations without giving the
  roots of the cubic.
- **Resolvent form** (`exists_cardano_of_roots`): if `X³ + pX + q = (X − α₀)(X − α₁)(X − α₂)` and
  `3u = α₀ + ωα₁ + ω²α₂`, `3v = α₀ + ω²α₁ + ωα₂`, then `u³ + v³ = −q`, `uv = −p/3`,
  `α₀ = u + v`, `α₁ = ω²u + ωv` and `α₂ = ωu + ω²v` (Escofier, §10.7, pp. 184–186).

*Proof route.* Expand the product: the coefficient of `X²` is `(1 + ω + ω²)(u + v) = 0`, that of
`X` is `−3uv` and the constant is `−(u³ + v³)`, using `ω³ = 1` and `1 + ω + ω²= 0`. A primitive
cube root of unity forces `3 ≠ 0`, so `/3` is honest. For existence pick a root `t` of the
quadratic and `u` with `u³ = t`; if `u ≠ 0` put `v = −p/(3u)`, else `p = 0` and `v` is a cube root
of `−q`. The resolvent form is Vieta's formulas (`α₀ + α₁ + α₂ = 0`) and the same expansion.

*Remarks.* When the cyclic permutation `α₀ ↦ α₁ ↦ α₂` of the roots is induced by an automorphism
`σ` of the splitting field, `3u` and `3v` are the Lagrange resolvents `(ω, α₀)` and `(ω², α₀)`
of 5.1; the statement itself needs no automorphism. The Mathlib Archive has Cardano's formula
in the form of an equivalence for the roots (`Theorems100.cubic_eq_zero_iff`, under
`Invertible 2` and `Invertible 3`, in `Archive/Wiedijk100Theorems/SolutionOfCubicQuartic.lean`);
the Archive is not part of Mathlib and cannot be imported. The statements here are
factorizations, hold in characteristic `2`, and include `p = 0`.

**Checks.**
- The symbolic identities, including the resolvent form, reduce to `0` modulo `ω² + ω + 1`.
- `X³ − 3X + 1` (discriminant `81`) and `X³ − X + 1` (discriminant `−23`) over `ℚ`: irreducible by
  the rational root test, with groups `A₃` and `S₃` by [Galois groups of polynomials] Layers 3
  and 6.
- `p = 0`: `u = 0`, `v³ = −q`, and the roots are the three cube roots of `−q`.
- Negative control: in the resolvent form, `α₁ = ωu + ω²v` is false (the difference reduces to
  `α₀ + 2α₁` modulo `ω² + ω + 1`); the powers of `ω` must be paired as stated.
- Over `𝔽₄`, which contains a primitive cube root of unity `ω`, the formula holds: Cardano needs
  only `3 ≠ 0`.

*Ferrari's method.* Substituting `X − a/4` removes the cubic term of a quartic (Tau Ceti
`TauCeti.quartic_comp_X_sub_C`).
Let `X⁴ + bX² + cX + d = ∏ⱼ (X − αⱼ)` over a commutative ring. Comparing coefficients gives
Vieta's formulas `∑ αⱼ = 0`, `b = ∑_{j<k} αⱼαₖ`, `c = −∑_{j<k<l} αⱼαₖαₗ` and `d = ∏ αⱼ`
(`vieta_of_X_pow_four_add`), which the statements below use. All statements of 3.4 are proved in
`Suggested.lean`; they are API, not targets.

- **Ferrari's cubic** (`ferrari_prod_X_sub_C_sq`): for each `i`, the squares `(αᵢ + αⱼ)²`,
  `j ≠ i`, are the roots of `X³ + 2bX² + (b² − 4d)X − c²` (Escofier, §10.8, pp. 186–188, whose
  resolvent cubic `y³ − 2py² + (p² − 4r)y + q²`, p. 188, has the roots `−(αᵢ + αⱼ)²`).
- **Product** (`ferrari_prod`): `∏_{j ≠ i} (αᵢ + αⱼ) = −c`.
- **Sum** (`ferrari_sum`): `∑_{j ≠ i} (αᵢ + αⱼ) = 2αᵢ`. Over a field with `2 ≠ 0` this gives
  `αᵢ = ½ ∑_{j ≠ i} (αᵢ + αⱼ)`: the roots of a quartic are half-sums of square roots of the roots
  of a cubic, with signs fixed by the product.
- **Factorization** (`ferrari_factorization`): over a field, if
  `8u³ + 8pu² + (2p² − 8r)u − q² = 0`, `w² = 2u` and `w ≠ 0`, then `X⁴ + pX² + qX + r` is the
  product of `X² − wX + (p/2 + u + q/(2w))` and `X² + wX + (p/2 + u − q/(2w))` (Stewart, §1.4,
  (1.11)–(1.12), pp. 28–29). The hypotheses force `2 ≠ 0`, since `w² = 2u` and `w ≠ 0`. The
  cubic is Stewart's (1.12) with the coefficient `2p² − 8r` that his derivation gives; the
  printed (1.12) has `2p − 8r`.

*Proof route.* Ferrari's cubic, like the product and the sum, is a polynomial identity in the
roots after eliminating one root through `∑ αⱼ = 0` with Vieta's formulas
(`vieta_of_X_pow_four_add`); for instance
`(α₀ + α₁)² = −(α₀ + α₁)(α₂ + α₃) = θ − b` with `θ = α₀α₁ + α₂α₃` a root of the resolvent cubic.
For the factorization the product is `(X² + p/2 + u)² − (wX − q/(2w))²`, whose constant term is
`(p/2 + u)² − q²/(8u)`, equal to `r` exactly by the cubic equation.

*Remark.* The Mathlib Archive has Ferrari's method in the form of an equivalence for the roots
(`Theorems100.quartic_eq_zero_iff`, under `Invertible 2`, in
`Archive/Wiedijk100Theorems/SolutionOfCubicQuartic.lean`), through the resolvent cubic
`u³ − pu² − 4ru + 4pr − q²`, which is the form of `TauCeti.resolventCubic`; the Archive cannot
be imported. The statements here are identities between polynomials: Ferrari's cubic through
the roots over every commutative ring, and Stewart's factorization.

**Checks.**
- The identities hold symbolically for `i = 0, 1, 2, 3`.
- Ferrari's cubic is Tau Ceti's resolvent cubic `X³ − bX² − 4dX + 4bd − c²`
  (`TauCeti.resolventCubic`) shifted by `X ↦ X + b`.
- `X⁴ − 10X² + 1` (roots `±√2 ± √3`): Ferrari's cubic is `X³ − 20X² + 96X = X(X − 8)(X − 12)`;
  for `α₀ = √2 + √3` the squares `(α₀ + αⱼ)²` are `(2√2)² = 8`, `(2√3)² = 12` and `0`. The
  Galois group is `V₄` by [Galois groups of polynomials] Layer 4 (the resolvent cubic splits over
  `ℚ`).
- Negative control: with `w = 0` the factorization fails: `u = 0`, the cubic equation forces
  `q = 0`, and `(X² + p/2)²` equals `X⁴ + pX² + r` only if `r = p²/4`.

### Examples

The quintics `X⁵ − 2` (`F₂₀`, radical), `X⁵ − 5X − 12` (`D₅`, radical) and `X⁵ − X − 1` (`S₅`, not
radical), and the reducible `(X⁵ − 4X + 2)(X − 1)`.

### Dependencies

Mathlib Abel–Ruffini, Kummer theory, roots of unity and Galois correspondence; Tau Ceti
`Group.IsSolvable.exists_normal_index_prime` and the quintic resolvent; the base roadmap Layer 4.

For 3.4: Tau Ceti depression and resolvent cubic, named for the reductions; no other section of this
roadmap. The reading of the resolvent form of 3.4 through 5.1 is a remark. 3.4 has no target: its
statements are proved in `Suggested.lean`.

## Layer 4: arithmetic equivalence

### 4.1 Gassmann's theorem

Let `E` be a number field, Galois over `ℚ`, and let `H, K ≤ Gal(E/ℚ)` be almost conjugate. Prove
that for every `n`,

```text
TauCeti.dedekindZetaCoeff (fixedField H) n = TauCeti.dedekindZetaCoeff (fixedField K) n,
```

hence `NumberField.dedekindZeta` of the two fixed fields agree (Perlis, Theorem 1, sufficient
direction, uncertified; the theorem is restated as Sutherland's Theorem 2.10, p. 7,
`sutherland-arith-equiv` lines 252–256).

Route. Prove two lemmas first.

- *Local counts.* For a number field `L` the coefficient `TauCeti.dedekindZetaCoeff L` is
  multiplicative on coprime arguments, and its value at `p^k` is the number of families
  `(k_𝔮)` of natural numbers, indexed by the primes `𝔮` of `L` above `p`, with
  `Σ f(𝔮/p) k_𝔮 = k`. So the coefficients are determined, prime by prime, by the multiset of
  residue degrees above `p`.
- *Residue degrees from the Galois group.* Fix a prime `Q` of `E` above `p` with decomposition
  group `D` and inertia group `I`. The primes of `E^H` above `p` correspond to the `D`-orbits on
  `Gal(E/ℚ) ⧸ H`, the coset `τH` going to `τ⁻¹Q ∩ E^H`, with `e·f` the orbit size
  (`Ideal.orbitQuotientEquivPrimesOver`,
  `Ideal.map_card_orbit_stabilizer_eq_map_ramificationIdx_mul_inertiaDeg`). The `I`-orbit of `τH`
  has `[I : I ∩ τHτ⁻¹]` elements, which is the ramification index `e` of `τ⁻¹Q ∩ E^H`
  (`Ideal.ramificationIdx_under_smul_eq_relIndex_inertia_of_isIntegralClosure` at `σ = τ⁻¹`,
  after conjugating by `τ`; residue fields of number fields are finite, so the residue extension
  is separable). Since `I` is normal in `D`, the `I`-orbits inside one `D`-orbit all have `e`
  elements, so the residue degree `f` of the prime of a `D`-orbit is the number of `I`-orbits it
  contains. The quotient `D/I` is the Galois group of the finite residue extension
  (`Ideal.Quotient.stabilizerHom_surjective`, `Ideal.Quotient.ker_stabilizerHom`), hence cyclic,
  generated by a Frobenius element `φ`, and the `I`-orbits inside one `D`-orbit form a single
  `φ`-cycle. So the multiset of residue degrees is the full cycle type of `φ` acting on the
  `I`-orbits of `Gal(E/ℚ) ⧸ H`. This extends the pinned
  `Ideal.fullCycleType_toPerm_quotient_eq_map_inertiaDeg` from unramified primes to all primes
  by passing to the `I`-orbits: when `Q` is unramified, `I = 1`, the `I`-orbits are the cosets
  and the statement is the pinned one.

Almost-conjugacy gives equivalent complex permutation representations of `Gal(E/ℚ)` on the cosets
of `H` and of `K` (`TauCeti.almostConjugate_iff_nonempty_equiv_ofMulAction`); restricting to `D`
(`Gassmann.restrictEquiv`; the restrictions are the permutation representations of `D` on the
cosets, `Representation.ofMulAction_comp_subtype`) and taking `I`-invariants
(`Gassmann.normalInvariantEquiv`) gives equivalent representations of `D/I` on the permutation
modules of the `I`-orbits (`TauCeti.orbitSumEquiv`, built on `TauCeti.invariantOrbitSumBasis`
and `TauCeti.ofMulAction_invariantOrbitSumBasis_mk`). Equal characteristic
polynomials of `φ` give equal products `∏ (1 − Zᵈ)` over the full cycle types
(`Representation.reverse_charpoly_ofMulAction`), and such a product determines its multiset of
exponents: its lowest nonconstant term is `−m Z^{d₀}`, where `d₀` is the least exponent and
`m ≥ 1` its multiplicity, so strip `(1 − Z^{d₀})` and induct. So the residue degrees above every
`p` agree, and the local counts finish.

*Needs:* Tau Ceti `TauCeti.dedekindZetaCoeff`, `Subgroup.AlmostConjugate`,
`TauCeti.almostConjugate_iff_nonempty_equiv_ofMulAction`,
`Representation.reverse_charpoly_ofMulAction`, `Representation.ofMulAction_comp_subtype`,
`TauCeti.invariantOrbitSumBasis`, `TauCeti.ofMulAction_invariantOrbitSumBasis_mk`,
`TauCeti.orbitSumEquiv`, `Ideal.orbitQuotientEquivPrimesOver`,
`Ideal.map_card_orbit_stabilizer_eq_map_ramificationIdx_mul_inertiaDeg`,
`Ideal.ramificationIdx_under_smul_eq_relIndex_inertia_of_isIntegralClosure`,
`Ideal.fullCycleType_toPerm_quotient_eq_map_inertiaDeg` (the unramified case of the second
lemma); Mathlib
`Ideal.absNorm`, `NumberField.dedekindZeta`, `Ideal.Quotient.stabilizerHom_surjective`,
`Ideal.Quotient.ker_stabilizerHom`; Number Field Arithmetic Layer 1.4; Induction–Restriction
Layer 2.1 (`Gassmann.restrictEquiv`, `Gassmann.normalInvariantEquiv`).

*In Tau Ceti:* `Subgroup.dedekindZetaCoeff_fixedField_eq_of_almostConjugate`, and for the zeta functions `Subgroup.dedekindZeta_fixedField_eq_of_almostConjugate`.

**Checks.**

- `n = 0`: both coefficients are `1`, the zero ideal.
- Equal order is not enough. In `Gal(ℚ(√2, √3)/ℚ) ≅ V₄` the three subgroups of order 2 are
  pairwise not almost conjugate (the group is abelian, so its conjugacy classes are points and
  almost-conjugate subgroups are equal), and their fixed fields `ℚ(√2)`, `ℚ(√3)`, `ℚ(√6)` have
  coefficients `0, 1, 1` at 3 (3 is inert, ramified, ramified) and `0, 0, 2` at 5 (inert, inert,
  split).
- Residue degrees from the Galois group: for `E = ℚ(i)`, `H = 1` and `p = 5`, `D = I = 1`, the two
  `D`-orbits on `Gal(E/ℚ)` give two primes of residue degree 1, and the coefficient of `ℚ(i)` at 5
  is 2.
- The `I`-orbits cannot be replaced by the cosets at a ramified prime: for `E = ℚ(i)`, `H = 1`
  and `p = 2`, `D = I = Gal(E/ℚ)` has order 2, there is one `I`-orbit, `φ` is trivial in `D/I`
  and its full cycle type on the `I`-orbits is `1`, the one prime `(1 + i)` of residue degree 1
  (coefficient 1 at 2). The cycle type of an element of `D` on the two cosets is `2` or `1, 1`,
  which would give an inert or a split prime.

### 4.2 Isomorphic fixed fields and conjugate subgroups

For a finite Galois extension `E/F` and subgroups `H, K ≤ E ≃ₐ[F] E`, prove
that `fixedField H` and `fixedField K`
are isomorphic as `F`-algebras exactly when `H` and `K` are conjugate, `K = g H g⁻¹` for some
`g : E ≃ₐ[F] E` in the convention of the Conventions section (stated
for number fields with a common Galois closure in Sutherland, introduction, p. 1,
`sutherland-arith-equiv` lines 30–31). An `F`-isomorphism `fixedField H → fixedField K` extends to an automorphism `g` of `E`
(`AlgHom.liftNormal`), `g` carries `fixedField H` onto `fixedField (g H g⁻¹)`
(`Subgroup.fixedField_map_conj`), and the Galois correspondence is injective
(`IntermediateField.fixingSubgroup_fixedField`).

*Needs:* Mathlib `AlgHom.liftNormal`, `IntermediateField.fixingSubgroup_fixedField`; Tau Ceti
`Subgroup.fixedField_map_conj`.

*In Tau Ceti:* `Subgroup.nonempty_fixedField_algEquiv_iff_exists_map_conj_eq` (for finite subgroups of the automorphism group of a normal extension).

**Checks.**

- `E` the splitting field of `X³ − 2` over `ℚ`, `H, K` two distinct subgroups of order 2: they are
  conjugate, and `ℚ(∛2) ≅ ℚ(ζ₃ ∛2)` although the fields are distinct.
- `H = 1`, `K = E ≃ₐ[F] E` for `E ≠ F`: not conjugate, and `E ≇ F` as `F`-algebras, by degree.
- Isomorphic subgroups are not enough. For the splitting field `E` of `X⁴ + X + 1` over `ℚ`
  (group `S₄`), the normal Klein group and a non-normal Klein group are isomorphic and not
  conjugate; the first fixes a Galois sextic field and the second a non-Galois one, so the fixed
  fields are not isomorphic.

### 4.3 Nonisomorphic number fields with the same zeta function

Prove that there are number fields `K` and `L` with
`TauCeti.dedekindZetaCoeff K n = TauCeti.dedekindZetaCoeff L n` for every `n` and no ring
isomorphism `K ≃+* L` (Gassmann's phenomenon, recounted in Sutherland, introduction, p. 1,
`sutherland-arith-equiv` lines 22–29). Route:
take a monic `f : ℤ[X]` of degree 16 whose image in `ℚ[X]` is irreducible and satisfies
`Polynomial.HasFullSymmetricGaloisGroup` (`TauCeti.exists_monic_int_polynomial_hasFullSymmetricGaloisGroup`),
let `E` be the splitting field of that image (a number field by `Polynomial.SplittingField.instNumberField`, Galois by
`IsGalois.of_separable_splitting_field`), and identify `E ≃ₐ[ℚ] E` with `Equiv.Perm (Fin 16)` by
the root action and a numbering of the roots. Pull back the pair of
`TauCeti.exists_S16_gassmann_pair` along this isomorphism (`Subgroup.AlmostConjugate.comap` for
almost-conjugacy, `Subgroup.exists_map_conj_comap_eq_iff` for nonconjugacy), take `K` and `L` to
be the two fixed fields, and apply 4.1 and 4.2; a ring isomorphism of number fields is a
`ℚ`-algebra isomorphism.

*Needs:* 4.1, 4.2; Tau Ceti `TauCeti.exists_monic_int_polynomial_hasFullSymmetricGaloisGroup`,
`Polynomial.HasFullSymmetricGaloisGroup`, `Polynomial.SplittingField.instNumberField`,
`TauCeti.exists_S16_gassmann_pair`, `Subgroup.AlmostConjugate.comap`,
`Subgroup.exists_map_conj_comap_eq_iff`; Mathlib `IsGalois.of_separable_splitting_field`,
`IntermediateField.finrank_eq_fixingSubgroup_index`; PolynomialGaloisGroups Layer 9.

*In Tau Ceti:* `TauCeti.exists_dedekindZetaCoeff_eq_not_isomorphic`.

**Checks.**

- Degree: both fields have degree `[S₁₆ : H] = 16!/16 = 15! = 1307674368000` over `ℚ`
  (`IntermediateField.finrank_eq_fixingSubgroup_index`).
- In the regular representations of `C₄ × C₄` and `Q₈ × C₂` on 16 points, both groups have one
  element of full cycle type `1¹⁶`, three of type `2⁸` and twelve of type `4⁴`, so they are almost
  conjugate in `S₁₆`; `C₄ × C₄` is abelian and `Q₈ × C₂` is not, so they are not conjugate.
- The pair is not a pair of isomorphic fields in disguise: by 4.2 an isomorphism would conjugate
  the two subgroups of `S₁₆`, and nonconjugacy is part of the supplier's statement.

### Examples

The fixed fields of the `S₁₆` pair; the conjugate cubic fields `ℚ(∛2)` and `ℚ(ζ₃ ∛2)` as the
trivial case of 4.1.

### Dependencies

Tau Ceti number-field, Dirichlet-series, fixed-field, double-coset, Frobenius cycle-type,
orbit-sum and almost-conjugacy API, with
the pair in `S₁₆`; Mathlib decomposition and inertia groups; Induction–Restriction Layer 2.1;
Number Field Arithmetic Layer 1.4; the base roadmap Layer 9.

## Layer 5: Lagrange resolvents, cyclic extensions and the Kummer correspondence

Throughout 5.3–5.5, `Ω` is an algebraic closure of `F`, `n ≥ 1`, and `F` contains a primitive `n`-th
root of unity (`HasEnoughRootsOfUnity F n`), which forces `n ≠ 0` in `F`.

### 5.1 Resolvents

*Needs:* Mathlib `IsPrimitiveRoot.card_nthRootsFinset`, `IsGalois`, `Polynomial.nthRootsFinset`.

**Definition** (`lagrangeResolvent`): for `σ : E ≃ₐ[F] E`, `n : ℕ` and `η : F`, the `F`-linear map
`y ↦ (η, y) = ∑_{k<n} ηᵏ σᵏ(y)` (Escofier, §10.6.1, p. 183), with the defining formula
`lagrangeResolvent_apply`, proved in `Suggested.lean`.

- **Eigenvector** (`lagrangeResolvent_apply_mul`): if `σⁿ = 1` and `ηⁿ = 1`, then
  `η σ((η, y)) = (η, y)`, that is `σ((η, y)) = η⁻¹ (η, y)` (Escofier, §10.6.2, property 1,
  p. 183), for every automorphism `σ` of an extension `E/F`, Galois or not. It is proved in
  `Suggested.lean` by shifting the sum and is API, not a target.
- **Values in the base field** (`lagrangeResolvent_mem_range`): if `E/F` is finite Galois, `σ`
  generates `Gal(E/F)`, `orderOf σ = n` and `ηⁿ = 1`, then `(η, y)ⁿ` and `(η, y)(η⁻¹, y)` lie in
  `F` (Escofier, §10.6.2, properties 3 and 4, p. 183). It is proved in `Suggested.lean` from the
  eigenvector identity and is API, not a target.
- **Inversion** (`sum_inv_pow_mul_lagrangeResolvent`): if `ζ ∈ F` is a primitive `n`-th root of
  unity and `r < n`, then `∑_{η ∈ μₙ} η⁻ʳ (η, y) = n σʳ(y)` for every `σ`, the sum over the `n`-th
  roots of unity in `F` (Escofier, §10.6.2, property 5, p. 183). The case `r = 0` recovers `y`
  as `(1/n) ∑_η (η, y)` when `n ≠ 0` in `F`.

*Remarks.* Two statements about the Galois case are [ClassicalArithmeticCompletion] 7.71 and are
not targets here. Let `E/F` be finite Galois and let `σ` generate `Gal(E/F)`, of order `n`, with
`ηⁿ = 1`. Then `(η, y)` is the resolvent `⟨y | χ⟩ = ∑_τ χ(τ⁻¹) τ(y)` of 7.71 for the character
`χ(σᵏ) = η⁻ᵏ`. The eigenvector identity is the equivariance `⟨σ(y) | χ⟩ = χ(σ) ⟨y | χ⟩` of 7.71,
because `σ((η, y)) = (η, σ(y))`. Escofier's property 2, `(1, y) ∈ F`, is the statement of 7.71
that the resolvent at the trivial character is the trace: `(1, y) = ∑_τ τ(y)` is the trace of `y`
from `E` to `F`.

*Proof route.* The eigenvector identity is the shift `η σ(ηᵏ σᵏ(y)) = ηᵏ⁺¹ σᵏ⁺¹(y)` summed over
`k < n`, with `ηⁿ σⁿ = 1` closing the cycle. Every element fixed by `σ` is fixed by `Gal(E/F)`,
hence lies in `F` (`IsGalois`); `(η, y)ⁿ` and `(η, y)(η⁻¹, y)` are fixed by the eigenvector
identity. For the inversion exchange the sums: `∑_η η^{k−r} = n` if `k = r` and `0`
otherwise, because `μₙ` consists of the `n` distinct powers of `ζ`
(`IsPrimitiveRoot.card_nthRootsFinset`) and `∑_{j<n} ζ^{jm} = 0` for `n ∤ m`.

**Checks.** In `E = ℚ(i)(β)`, `β⁴ = 2`, over `F = ℚ(i)` with `σ(β) = iβ`:
- `(−i, β) = 4β` and `(i, β³) = 4β³`, while `(i, β) = 0`.
- For `y = 3 − β + (2 + i)β² + (5/7)β³` and every `η ∈ {1, i, −1, −i}`, `η σ((η, y)) = (η, y)`,
  `(η, y)⁴ ∈ F` and `(η, y)(η⁻¹, y) ∈ F`.
- For the same `y` and `r = 0, 1, 2, 3`, `∑_η η⁻ʳ (η, y) = 4σʳ(y)`.
- For the same `y`, `(1, y) = 12`, the trace of `y` from `E` to `F` (the powers `β`, `β²`, `β³`
  have trace `0`), as the second remark says.
- Negative control: `(i, 1) = 1 + i − 1 − i = 0`, so not every element has a nonzero resolvent at
  a given `η ≠ 1`; 5.2 has to choose `y`.

### 5.2 Cyclic extensions are generated by resolvents

*Needs:* §5.1; Mathlib `linearIndependent_toLinearMap`, `isCyclic_tfae`, `IsGalois`.

- **A nonzero resolvent exists** (`exists_lagrangeResolvent_ne_zero`): if `σ` has finite order
  `n > 0`, then for every `η ∈ F` some `y` has `(η, y) ≠ 0`. It is proved in `Suggested.lean`
  from Dedekind's independence and is API, not a target.
- **The resolvent generates** (`adjoin_lagrangeResolvent_eq_top`): if `E/F` is finite Galois, `σ`
  generates `Gal(E/F)`, `ζ ∈ F` is a primitive root of unity of order `n = orderOf σ` and
  `r = (ζ, y) ≠ 0`, then `E = F(r)` and `rⁿ ∈ F` (Escofier, §10.5, p. 182; Lang, Chapter VI,
  Theorem 6.2 (i), p. 289). The route differs from both sources, which obtain a generator from
  Hilbert's Theorem 90; Escofier's commentary in §10.6.1, p. 183, identifies that generator
  with a Lagrange resolvent. The route here is that of Milne, Proposition 5.27, p. 74, whose
  generator is the resolvent `∑ ζⁱ σⁱ(γ) ≠ 0` given by Dedekind's independence.

*Proof route.* The automorphisms `σᵏ`, `k < n`, are distinct, so by Dedekind's independence
(`linearIndependent_toLinearMap`) the combination `∑ ηᵏ σᵏ` is not the zero map. For the
generator, `σᵏ(r) = ζ⁻ᵏ r` by 5.1, and these `n` conjugates are distinct, so
`[F(r) : F] ≥ n = [E : F]`; `rⁿ ∈ F` is 5.1. This is the explicit form of the characterization of
cyclic extensions in Mathlib's `isCyclic_tfae`, which this layer does not restate.

**Checks.**
- For `E = ℚ(i)(β)` above, `r = (−i, β) = 4β` generates `E` and `r⁴ = 512 ∈ F`.
- The cyclic cubic field of `X³ − 3X + 1` over `ℚ(ω)`: with `σ(α) = α² − 2`, the resolvent
  `(ω, α)` is nonzero and its cube lies in `ℚ(ω)`; this is the computation of Escofier, §10.7,
  pp. 184–186, carried out for a cubic with group `A₃`, and the conjugate `α² − 2` is computed in
  Escofier, Exercise 7.3(2), p. 114, with its solution, pp. 116–117.
- Negative control: without roots of unity in `F` the conclusion fails: `ℚ(2^{1/3})/ℚ` is
  generated by a cube root but is not Galois (`X³ − 2` has a single root in it), and the cyclic
  cubic field of `X³ − 3X + 1` over `ℚ` contains no `x ∉ ℚ` with `x³ ∈ ℚ`.

### 5.3 Abelian extensions of exponent dividing `n`

*Needs:* §5.2; Mathlib `IsAbelianGalois`, `HasEnoughRootsOfUnity`,
`CommGroup.equiv_prod_multiplicative_zmod_of_finite`, the Galois correspondence.

- **Generation by `n`-th roots** (`adjoin_pow_eq_algebraMap_eq_top`): a finite abelian extension
  `M/F` whose Galois group has exponent dividing `n` is generated by the elements `x ∈ M` with
  `xⁿ ∈ F` (Lang, Chapter VI, proof of Theorem 8.2, p. 295; open account: Milne, proof of
  Theorem 5.30, p. 76).

*Proof route.* Lang's route: a finite abelian group is a product of cyclic groups
(`CommGroup.equiv_prod_multiplicative_zmod_of_finite`), so `M` is the
compositum of the fixed fields of the complements of the cyclic factors, each cyclic over `F` of
degree dividing `n`; by 5.2 (with the `d`-th roots of unity, `d ∣ n`) each is `F(x)` with
`xᵈ ∈ F`, hence `xⁿ ∈ F`.

**Checks.**
- `ℚ(√2, √3)/ℚ`, `n = 2`: the group is `V₄` of exponent `2`, and `√2, √3, √6` have squares in `ℚ`.
- `ℚ(i, 2^{1/4})/ℚ(i)`, `n = 4`: cyclic of order `4`, generated by `2^{1/4}`.
- Negative control: `ℚ(ζ₅)/ℚ` is cyclic of order `4`, but `ℚ` lacks `i`. The elements
  `x ∈ ℚ(ζ₅)` with `x⁴ ∈ ℚ` generate only `ℚ(√5)`: if `x⁴ = a`, then `x² = ±√a` lies in a field
  with the single quadratic subfield `ℚ(√5)`, and `ℚ(x)` would be `ℚ(a^{1/4})`, not Galois over
  `ℚ` unless it is at most quadratic. The roots of unity in `F` are needed.

### 5.4 The correspondence

*Needs:* §5.3; Tau Ceti `TauCeti.kummerField`, `TauCeti.kummerField_mono`,
`TauCeti.kummerField_le_iff`, `TauCeti.finrank_kummerField`, `TauCeti.kummerField_inf_comap_eq`,
`TauCeti.finrank_eq_relIndex_inf_comap`, `TauCeti.isAbelianGalois_kummerField`,
`TauCeti.exponent_algEquiv_kummerField_dvd`; Mathlib `IsAlgClosed.exists_pow_nat_eq`.

For a subgroup `Δ` of `F^×` with `Δ/(Δ ∩ F^{×n})` finite, Tau Ceti has the correspondence inside
the finite Kummer field `F(Δ^{1/n})`: every intermediate field `L` of `F(Δ^{1/n})/F` is
`F((Δ ∩ L^{×n})^{1/n})` (`TauCeti.kummerField_inf_comap_eq`), of degree
`[Δ ∩ L^{×n} : Δ ∩ F^{×n}]` (`TauCeti.finrank_eq_relIndex_inf_comap`). That is the image
statement below for the subfields of a finite Kummer field, and it is not restated. The content
of the two statements below is the passage to every abelian extension of exponent dividing `n`,
not assumed to lie in a Kummer field (through 5.3), and to subgroups `B` of infinite index over
`F^{×n}`; the route for inclusions uses the Tau Ceti degree formulas.

- **Inclusions** (`kummerField_le_kummerField_iff`): for subgroups `B, B'` of `F^×` with
  `F^{×n} ⊆ B'`, `F(B^{1/n}) ⊆ F(B'^{1/n})` exactly when `B ⊆ B'` (Lang, Chapter VI, Theorem 8.2,
  p. 295, for `B` and `B'` both containing `F^{×n}`; the route uses no hypothesis on `B`). In
  particular `B ↦ F(B^{1/n})` is injective on the subgroups containing `F^{×n}`.
- **Image** (`exists_eq_kummerField_iff`): an intermediate field `L` of `Ω/F`, finite or not, is
  `F(B^{1/n})` for some `F^{×n} ⊆ B ⊆ F^×` exactly when `L/F` is abelian (`IsAbelianGalois F L`)
  and its Galois group has exponent dividing `n` (Lang, Chapter VI, Theorem 8.2, p. 295).
- Open account of both: Milne, Theorem 5.30, pp. 75–76, the correspondence between finite
  abelian extensions of exponent dividing `n` and the `B` of finite index over `F^{×n}`, with
  `[F(B^{1/n}) : F] = [B : F^{×n}]`; the statements here also cover infinite index.

*Proof route.* Every element of `F^×` has an `n`-th root in `Ω` (`IsAlgClosed.exists_pow_nat_eq`),
which is the root hypothesis of the Tau Ceti theorems. For inclusions, `B ⊆ B'` gives the
inclusion of the fields by `TauCeti.kummerField_mono`. Conversely let `b ∈ B` and `βⁿ = b`;
`β` lies in `L = F(B₂^{1/n})` for a subgroup `F^{×n} ⊆ B₂ ⊆ B'` with `B₂/F^{×n}` finite. Put
`Δ = ⟨B₂, b⟩`. Then `L ⊆ F(Δ^{1/n})` and every element of `Δ` is an `n`-th power in `L`, so
`[L : F] = [Δ : F^{×n}]` by `TauCeti.finrank_eq_relIndex_inf_comap`, while
`[L : F] = [B₂ : F^{×n}]` by `TauCeti.finrank_kummerField`; hence `Δ = B₂` and `b ∈ B'`. For the
image, `F(B^{1/n})` is abelian of exponent dividing `n` by Tau Ceti
(`TauCeti.isAbelianGalois_kummerField`, `TauCeti.exponent_algEquiv_kummerField_dvd`). Conversely,
given `L`, take `B` the elements of `F^×` with an `n`-th root in `L`; all their `n`-th roots
lie in `L`, since `F` contains a primitive `n`-th root of unity, so `F(B^{1/n}) ⊆ L` by
`TauCeti.kummerField_le_iff`. Every element of `L` lies in a finite Galois subextension `M`, which
is abelian of exponent dividing `n` and so, by 5.3, is generated by elements `x` with `xⁿ ∈ F`;
then `xⁿ ∈ B`, so `x ∈ F(B^{1/n})` and `M ⊆ F(B^{1/n})`.

**Checks.**
- `F = ℚ`, `n = 2`: `B = ⟨2, 3⟩ ℚ^{×2}` gives `ℚ(√2, √3)` of degree `4 = [B : ℚ^{×2}]`, and
  `B = ⟨−1, 2⟩ ℚ^{×2}` gives `ℚ(i, √2)`, also of degree `4`.
- `B = ⟨2, 8⟩ ℚ^{×2} = ⟨2⟩ ℚ^{×2}` gives `ℚ(√2)` of degree `2`: the correspondence sees the
  subgroup, not its generators.
- The whole group `B = F^×` corresponds to the maximal abelian extension of exponent dividing `n`.
- Negative control: without the hypothesis `F^{×n} ⊆ B'` the inclusion is not reflected:
  `⟨2⟩` and `⟨2, 9⟩` (as subgroups of `ℚ^×`) give the same field `ℚ(√2)` for `n = 2`, since
  `√9 ∈ ℚ`, so `B = ⟨2, 9⟩` and `B' = ⟨2⟩` have `F(B^{1/2}) ⊆ F(B'^{1/2})` but `B ⊄ B'`.

### 5.5 The Galois group and the Kummer pairing

*Needs:* §5.4; Tau Ceti `AlgEquiv.apply_div_self_eq_of_pow_eq`, `TauCeti.finrank_kummerField`;
Mathlib `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`.

- **Galois group** (`exists_algEquiv_kummerField_mulEquiv`): if `F^{×n} ⊆ B` and `F^{×n}` has finite
  index in `B` (`Subgroup.IsFiniteRelIndex`, the hypothesis of `TauCeti.finrank_kummerField`), there
  is an isomorphism `e : Gal(F(B^{1/n})/F) ≃* Hom(B/F^{×n}, μₙ)` with `τ(β) = e(τ)(b) · β` for every
  `τ`, every `b ∈ B` and every `β` with `βⁿ = b` (Lang, Chapter VI, Theorem 8.1, pp. 294–295;
  open account: Milne, the isomorphism in the proof of Theorem 5.30, p. 76, and the pairing of
  Remark 5.32, p. 76). Hence
  `[F(B^{1/n}) : F] = |B/F^{×n}|`, which is Tau Ceti's `TauCeti.finrank_kummerField`.

*Proof route.* The pairing `⟨τ, b⟩ = τ(β)/β` does not depend on the choice of `β` and is bilinear
(`AlgEquiv.apply_div_self_eq_of_pow_eq`). Its left kernel is trivial because the `β`
generate `F(B^{1/n})`, so `τ ↦ ⟨τ, ·⟩` is injective; both sides have `[B : F^{×n}]` elements, the
group by Tau Ceti's degree formula and `Hom(B/F^{×n}, μₙ)` by Mathlib's count of the characters of
a finite abelian group with enough roots of unity
(`CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`; a homomorphism from a group of exponent
dividing `n` to `F^×` has values in `μₙ`), so it is bijective. Lang states the isomorphism of
`B/F^{×n}` with the dual of the Galois group; the two forms are equivalent by the duality of
finite abelian groups.

**Checks.**
- `F = ℚ`, `n = 2`, `B = ⟨2, 3⟩ ℚ^{×2}`: `Hom(B/ℚ^{×2}, {±1})` has four elements, matching
  `Gal(ℚ(√2, √3)/ℚ) ≅ V₄`; the automorphism `√2 ↦ −√2`, `√3 ↦ √3` is the character with values
  `−1` at `2` and `1` at `3`.
- `F = ℚ(ω)`, `n = 3`, `B = ⟨2⟩ F^{×3}`: the group is cyclic of order `3` and
  `τ(2^{1/3}) = ω 2^{1/3}` for a generator.
- Negative control: over `ℚ`, which lacks `ω`, and `B = ⟨2⟩ ℚ^{×3}`, the field generated by all
  cube roots of the elements of `B` is `ℚ(2^{1/3}, ω)`, of degree `6` with the nonabelian group
  `S₃`, while `[B : ℚ^{×3}] = 3` and `Hom(B/ℚ^{×3}, μ₃(ℚ))` is trivial; without the roots of unity
  neither the degree nor the group matches.

### Dependencies

Mathlib Galois theory and roots of unity; 5.2 uses 5.1. For 5.1–5.2, the targets are the
inversion formula of 5.1 and the generation statement of 5.2.

5.1–5.2 (for 5.3); Tau Ceti Kummer fields; 5.4 uses 5.3, 5.5 uses 5.4. For 5.3–5.5, the targets
are the generation by `n`-th roots of 5.3, the inclusions and the image of 5.4 and the Galois
group of 5.5.

## Layer 6: the general polynomial and the theorem of Abel and Ruffini

### 6.1 Extension of isomorphisms to splitting fields

*Needs:* Mathlib `Polynomial.IsSplittingField.lift`, `Polynomial.IsSplittingField.algEquiv`,
`Polynomial.Splits`.

- **Extension of homomorphisms** (`IsSplittingField.exists_ringHom_extend`): if `L` is a
  splitting field of `f` over `K`, `σ : K →+* K'` and `σ(f)` splits over a `K'`-algebra `M` that
  is a field, then there is `τ : L →+* M` with `τ ∘ algebraMap K L = algebraMap K' M ∘ σ`
  (Stewart, Lemma 9.5, p. 131). It is proved in `Suggested.lean` from
  `Polynomial.IsSplittingField.lift` and is API, not a target.
- **Extension of isomorphisms** (`IsSplittingField.exists_ringEquiv_extend`): if `σ : K ≃+* K'`,
  `L` is a splitting field of `f` over `K` and `L'` one of `σ(f)` over `K'`, then `σ` extends to
  an isomorphism `τ : L ≃+* L'` (Stewart, Theorem 9.6, p. 131; for `σ` the identity, Lang,
  Chapter V, Theorem 3.1, p. 236; open account: Conrad, *Splitting fields*, Theorem 3.1, p. 3).
  The case `σ = id` is Mathlib's uniqueness of splitting fields
  over `K` (`Polynomial.IsSplittingField.algEquiv`). It is proved in `Suggested.lean` from that
  uniqueness and is API, not a target.

*Proof route.* View `K'` and `M` as `K`-algebras through `σ`. Then `M` is a `K`-algebra over which
`f` splits, so `Polynomial.IsSplittingField.lift` gives a `K`-algebra map `L → M`, which is the
required `τ`. For the isomorphism view `L'` as a `K`-algebra through `σ`: since `σ` is onto, the
image of `K` in `L'` is that of `K'`, so `L'` is generated over `K` by the roots of `f` and is a
splitting field of `f` over `K`; `τ` is the composite of the two isomorphisms of
`Polynomial.IsSplittingField.algEquiv` with Mathlib's model splitting field.

**Checks.**
- `K = K' = ℚ`, `σ = id`, `f = X² − 2`: the extensions of `id` to `ℚ(√2)` are the two
  automorphisms, so `τ` exists but is not unique.
- `K = ℚ(√2)`, `σ` the conjugation `√2 ↦ −√2`, `f = X² − √2`: `σ(f) = X² + √2`, and `τ` maps a
  root `2^{1/4}` of `f` to a root `±i 2^{1/4}` of `σ(f)`; the splitting fields are `ℚ(2^{1/4})`
  and `ℚ(i 2^{1/4})`, distinct subfields of `ℂ` of degree `2` over `ℚ(√2)`, neither containing
  `i`, and `τ` is an isomorphism between them that is not the identity on `ℚ(√2)`.
- `f = 0` or `f` constant: `L = K`, `L' = K'` and `τ = σ`.
- Negative control: if `L'` is only an extension of `K'` in which `σ(f)` splits but which is not
  generated by its roots (say `L' = ℂ` for `f = X² + 1` over `ℚ`), the homomorphism exists but is
  not onto; generation is what makes `τ` an isomorphism.

### 6.2 The degree of a splitting field divides `n!`

*Needs:* Mathlib `Polynomial.IsSplittingField`,
`IntermediateField.adjoin_rootSet_isSplittingField`; Tau Ceti
`Polynomial.natCard_gal_dvd_factorial_natDegree` (for the comparison).

- **Splitting fields of cofactors** (`IsSplittingField.of_map_eq_mul`): if `L` is a splitting
  field of `f ≠ 0` over `K`, `E` is an intermediate field and `f = r q` over `E` with every root of
  `r` in `L` lying in `E`, then `L` is a splitting field of `q` over `E`. It is proved in
  `Suggested.lean` and is API, not a target.
- **Degree bound** (`IsSplittingField.finrank_dvd_factorial_natDegree`): for every `f ∈ K[X]` of
  degree `n`, `[L : K]` divides `n!` (Lang, Chapter V, Exercise 8, p. 253; Milne, Proposition
  2.7, p. 29, has the weaker bound `[L : K] ≤ n!`). No separability is assumed; for separable `f`
  this is Tau Ceti's `Polynomial.natCard_gal_dvd_factorial_natDegree`, since then
  `[L : K] = |Gal(f/K)|`.

*Proof route.* Strong induction on `n`, over all fields at once. If `n ≤ 1`, `L = K`. If `f` has
an irreducible factor `g` of degree `k`, `1 ≤ k ≤ n`, adjoin a root `α` of `g` in `L`:
`[K(α) : K] = k`, and `L` is a splitting field over `K(α)` of `f/(X − α)` by the cofactor
statement, so `[L : K(α)]` divides `(n − 1)!`; if `k = n` this gives `n · (n − 1)! = n!`. If
`k < n`, let `E ⊆ L` be the subfield generated by the roots of `g`, a splitting field of `g`
(`IntermediateField.adjoin_rootSet_isSplittingField`); `[E : K]` divides `k!`, `L` is a splitting
field over `E` of the cofactor of degree `n − k`, and `k! (n − k)!` divides `n!`.

**Checks.**
- `X³ − 2` over `ℚ`: `[L : ℚ] = 6 = 3!`.
- Over `𝔽₂(s, t)`, `f = (X² − s)(X² − t)` is inseparable, its splitting field `𝔽₂(√s, √t)` has
  degree `4`, and `4` divides `4! = 24`; Tau Ceti's statement bounds the group, of order `1`
  here, not the degree.
- `X^p − t` over `𝔽_p(t)`: the splitting field has degree `p`, which divides `p!`, while the Galois
  group is trivial; the degree, not the group order, is what the theorem bounds.
- Negative control: `[L : K] ≤ n` is false (`X³ − 2` over `ℚ` gives `6 > 3`); divisibility of
  `n!` is the right bound.

### 6.3 The symmetric group acting on rational functions

*Needs:* Mathlib `IsFractionRing.fieldEquivOfAlgEquivHom`, `IsGaloisGroup.to_isFractionRing`,
`MvPolynomial.esymmAlgHom_surjective`, `FixedPoints.finrank_eq_card`, `IsGalois.of_fixed_field`;
Tau Ceti `Representation.isGaloisGroup_fractionRing_symmetricAlgebraInvariants`,
`Representation.isGalois_fractionRing_symmetricAlgebraInvariants`,
`Representation.finrank_fractionRing_symmetricAlgebraInvariants`,
`Representation.map_symmetricAlgebraInvariants_ofMulAction_perm_dual`,
`Representation.esymmSymmetricAlgebraInvariantsEquiv`.

The Tau Ceti declarations are the same theorem for symmetric algebras; they belong to the material
of [Reflection invariant theory] 2.4 and of the Examples of its Layer 2. 6.2 is used for the
alternative route only.

**Definitions.** `MvPolynomial.permAlgEquivHom F n : Sₙ →* Aut_F F(t₁, …, tₙ)` renames the
variables; `MvPolynomial.symmetricSubfield F n` is `F(s₁, …, sₙ)`. On a polynomial the action
is the renaming of its variables, which holds by unfolding the definition. The API
`MvPolynomial.permAlgEquivHom_injective` (the action is faithful) is proved in `Suggested.lean`.

Tau Ceti has the content of this section for symmetric algebras. For a faithful representation
`ρ` of a finite group `G` on `M` with `Sym M` a domain, `Frac(Sym M)` is Galois over
`Frac(Sym(M)^G)` with group `G` and degree `|G|`
(`Representation.isGaloisGroup_fractionRing_symmetricAlgebraInvariants`,
`Representation.isGalois_fractionRing_symmetricAlgebraInvariants`,
`Representation.finrank_fractionRing_symmetricAlgebraInvariants`); for the permutation
representation of `Sₙ`, over every commutative ring, the coordinates carry the invariants onto
the symmetric polynomials, a polynomial algebra on `e₁, …, eₙ`
(`Representation.map_symmetricAlgebraInvariants_ofMulAction_perm_dual`,
`Representation.esymmSymmetricAlgebraInvariantsEquiv`). 6.3 owns the form of that theorem on
`FractionRing (MvPolynomial (Fin n) F)`, the field over which 6.4 states the general polynomial:
the action `MvPolynomial.permAlgEquivHom` and the fixed field as the intermediate field
`MvPolynomial.symmetricSubfield` generated by `s₁, …, sₙ`.

- **Fixed field** (`MvPolynomial.fixedField_range_permAlgEquivHom`): the fixed field of `Sₙ` is
  `F(s₁, …, sₙ)` (Lang, Chapter VI, §2, Example 4, p. 272; Escofier, §12.5.4, p. 211, over `ℚ`;
  open account: Milne, Theorem 5.38, p. 79). This is the target of 6.3.
- **Galois of degree `n!`** (`MvPolynomial.isGalois_symmetricSubfield`):
  `F(t₁, …, tₙ)/F(s₁, …, sₙ)` is Galois and `[F(t) : F(s)] = n!` (Stewart, Theorem 18.15,
  p. 210; Milne, Corollary 5.39, p. 80). It is derived in `Suggested.lean` from the fixed field
  and is not a separate target: the action is faithful, so Artin's theorem
  (`FixedPoints.finrank_eq_card`, `IsGalois.of_fixed_field`) gives both conclusions over the fixed
  field.

*Proof route.* The route of the Tau Ceti theorem, on `F[t₁, …, tₙ]`. `Sₙ` acts on `F[t]` by
renaming, faithfully, and the invariants are the symmetric polynomials by definition, so `Sₙ` is
a Galois group of `F[t]` over the symmetric polynomials in the sense of Mathlib's `IsGaloisGroup`.
`IsGaloisGroup.to_isFractionRing` passes to the fraction fields: an element of `F(t)` fixed by
`Sₙ` is a quotient of two symmetric polynomials. The symmetric polynomials are the polynomials in
`s₁, …, sₙ` (`MvPolynomial.esymmAlgHom_surjective`), so the quotient lies in `F(s)`; the inclusion
`F(s) ⊆ F(t)^{Sₙ}` holds because the `sⱼ` are symmetric. What remains beyond the pinned theorems
is this bookkeeping: the action on `F(t)` induced from `F[t]` is `MvPolynomial.permAlgEquivHom`
(it renames the variables of a polynomial), and the fraction field of the symmetric
polynomials, embedded in `F(t)`, is the intermediate field `F(s)`. Alternatively, transport the
Tau Ceti theorems along the coordinate isomorphism of `Sym` with `F[t]`. A third route is
Escofier's count: `[F(t) : F(t)^{Sₙ}] = n!` by Artin's theorem, `F(t)` is a splitting field of
`∏(X − tᵢ)` over `F(s)`, so `[F(t) : F(s)]` divides `n!` by 6.2, and `F(s) ⊆ F(t)^{Sₙ}`.

**Checks.**
- `n = 0, 1`: `F(t) = F(s)` and the group is trivial.
- `n = 2`: `[F(t₁, t₂) : F(t₁ + t₂, t₁t₂)] = 2`, and the fixed field of the transposition is
  `F(s₁, s₂)` in every characteristic, including `2`.
- Negative control: the fixed field of `Aₙ` is larger than `F(s)` for `n ≥ 2` (it contains
  `∏_{i<j}(tᵢ − tⱼ)` when `2 ≠ 0`), so the fixed-field statement depends on taking all of `Sₙ`.

### 6.4 The general polynomial and Abel–Ruffini

*Needs:* §6.1 (the extension of isomorphisms) and §6.3 (the Galois group `Sₙ`); Mathlib
`Polynomial.freeMonic`, `Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map`,
`Polynomial.Monic.irreducible_of_irreducible_map`, `Polynomial.irreducible_of_eisenstein_criterion`,
`Polynomial.Gal.card_of_separable`, `isSolvable_gal_of_irreducible`, `Equiv.Perm.not_isSolvable`;
Tau Ceti `MvPolynomial.algebraicIndependent_esymm`, `Polynomial.HasFullSymmetricGaloisGroup`,
`Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree`,
`Polynomial.HasFullSymmetricGaloisGroup.nonempty_mulEquiv`,
`Polynomial.isSolvable_gal_of_natDegree_le_four`; §3.2.

`Polynomial.isSolvable_gal_of_natDegree_le_four` and 3.2 (Tau Ceti's
`TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad`) are for the Checks.

Over every commutative ring `R`, `s₁, …, sₙ ∈ R[t₁, …, tₙ]` are algebraically independent
(Stewart, Lemma 18.13, p. 210, over a field; Milne, footnote 6, p. 81, over a field). This is
Tau Ceti's `MvPolynomial.algebraicIndependent_esymm`
(`TauCeti/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`, for `n` elementary
symmetric polynomials in at least `n` variables), proved there from Mathlib's
`MvPolynomial.esymmAlgHom_injective` (the fundamental theorem of symmetric polynomials) through
`algebraicIndependent_iff_injective_aeval`; it is consumed, not a target.

**Definition** (`genericPolynomial F n`): `Xⁿ + a₁Xⁿ⁻¹ + ⋯ + aₙ` over `F(a₁, …, aₙ)`, the image
of Mathlib's `Polynomial.freeMonic F n` in the polynomial ring over the field of fractions.

- **Irreducibility** (`irreducible_genericPolynomial`): over every field `F` and for `n ≥ 1`, the
  general polynomial is irreducible. The sources do not state it; it follows from the Galois
  group `Sₙ` of the next item, which is transitive on the roots, and the route below is direct.
- **Galois group `Sₙ`** (`hasFullSymmetricGaloisGroup_genericPolynomial`): for every `n` and over
  every field `F`, the general polynomial has Galois group `Sₙ` (Lang, Chapter VI, §2, Example 4,
  p. 272; Stewart, Theorem 18.15, p. 210; Escofier, §12.5.4, p. 211, over `ℚ`; open account:
  Milne, Theorem 5.40, pp. 80–81, for `Xⁿ − t₁Xⁿ⁻¹ + ⋯ + (−1)ⁿtₙ`).
- **Abel–Ruffini** (`notMem_solvableByRad_of_mem_rootSet_genericPolynomial`): for `n ≥ 5`, no root
  of the general polynomial in an algebraic closure of `F(a₁, …, aₙ)` is expressible by radicals
  (Stewart, Theorem 18.16, p. 211, in characteristic `0`; Escofier, §12.5.4, p. 211, over `ℚ`; Milne,
  p. 80, before Theorem 5.40, through his Theorem 5.34, p. 77; the statement here holds over
  every field). It is derived in `Suggested.lean` from the two items
  above and is not a separate target.

*Proof route.* The Galois group follows from `MvPolynomial.algebraicIndependent_esymm`, 6.3 and 6.1
by the criterion by the order `n!`. By `MvPolynomial.algebraicIndependent_esymm` the isomorphism
`aⱼ ↦ (−1)ʲ sⱼ` of `F(a₁, …, aₙ)` with `F(s₁, …, sₙ)` carries the general polynomial to
`∏ᵢ (X − tᵢ)`. The `tᵢ` are distinct, so this polynomial is separable, and so is the general
polynomial; `F(t₁, …, tₙ)` is generated over `F(s)` by the `tᵢ`, so it is a splitting field of
`∏ᵢ (X − tᵢ)` over `F(s)`, of degree `n!` by 6.3. By 6.1 the isomorphism extends to one of a
splitting field of the general polynomial with `F(t)`, so that splitting field has degree `n!` over
`F(a)`. For a separable polynomial this degree is the order of the Galois group
(`Polynomial.Gal.card_of_separable`), the general polynomial has degree `n`, and
`Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree` concludes. No case
is exceptional: the argument covers `n ≤ 1` and `(n, char F) = (2, 2)`. For `n ≥ 2` and
`(n, char F) ≠ (2, 2)` the same group is the first level of Odoni's theorem, [Arithmetic dynamics]
5.59, read through its 5.42; the route here does not use it.

The route to irreducibility does not use the Galois group and is not taken from the sources,
which do not state irreducibility. The free monic polynomial is monic over the unique
factorization domain `F[a₁, …, aₙ]`, so by Gauss's lemma
(`Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map`) it is enough that it is
irreducible there. Sending `a₁, …, aₙ₋₁` to `0` and `aₙ` to `t` is a ring homomorphism to `F[t]`
that maps it to `Xⁿ + t`, and a monic polynomial with an irreducible image is irreducible
(`Polynomial.Monic.irreducible_of_irreducible_map`); `Xⁿ + t` is irreducible by Eisenstein's
criterion at the prime ideal `(t)` (`Polynomial.irreducible_of_eisenstein_criterion`). For
Abel–Ruffini, a root in `solvableByRad` of the irreducible general polynomial would make its
Galois group solvable (Mathlib `isSolvable_gal_of_irreducible`, with no characteristic
hypothesis). The Galois group is isomorphic to the group of permutations of `n` points, by
`hasFullSymmetricGaloisGroup_genericPolynomial` and
`Polynomial.HasFullSymmetricGaloisGroup.nonempty_mulEquiv`, and for `n ≥ 5` that group is not
solvable (`Equiv.Perm.not_isSolvable`).

**Checks.**
- `n = 1`: `X + a₁` is irreducible. `n = 0`: the general polynomial is `1`, which is not
  irreducible; `n ≥ 1` is needed.
- `n = 2` and `2 ≠ 0` in `F`: the discriminant `a₁² − 4a₂` is not a square in `F(a₁, a₂)`, so the
  group is `S₂`.
- `n = 3` and `2 ≠ 0` in `F`: the discriminant `a₁²a₂² − 4a₂³ − 4a₁³a₃ + 18a₁a₂a₃ − 27a₃²` is not
  a square and the cubic is irreducible, so the group is `S₃`.
- `n = 2` in characteristic `2`: the discriminant `a₁²` is a square, and the group is still `S₂`:
  `X² + a₁X + a₂` is separable and irreducible. The discriminant test of the two Checks above
  needs `2 ≠ 0`; in characteristic `2` the discriminant of the general polynomial is a square for
  every `n`, since `∏_{i<j} (tᵢ − tⱼ) = ∏_{i<j} (tᵢ + tⱼ)` is symmetric.
- `n = 0, 1`: the general polynomial is `1` or `X + a₁`, separable with at most one root; its
  splitting field is `F(a)` itself, of degree `1 = 0! = 1!`, and the Galois group is trivial.
- `n ≤ 4` over a field `F` of characteristic `0`: the Galois group is solvable (Tau Ceti's
  `Polynomial.isSolvable_gal_of_natDegree_le_four`), so the roots are expressible by radicals by 3.2
  (Tau Ceti's `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad`), and `n ≥ 5` cannot be
  weakened there.
- Negative control: specializing coefficients can shrink the group and destroy irreducibility
  (`X³ − 3X + 1` over `ℚ` has group `A₃`, and `X² − 1` is reducible); the statements are about
  independent indeterminates.
- `MvPolynomial.algebraicIndependent_esymm` at `n = 0`: the empty family is independent.
- `MvPolynomial.algebraicIndependent_esymm` at `n = 2`: `s₁ = t₁ + t₂`, `s₂ = t₁t₂`, and `t₁, t₂` are
  roots of `X² − s₁X + s₂`, so `R[s₁, s₂] → R[t₁, t₂]` is injective with image the symmetric
  polynomials.
- Negative control for the same lemma: the power sums `p₁, p₂` over `𝔽₂` are not independent, since
  `p₂ = p₁²`; the statement is about the elementary symmetric polynomials.

### Dependencies

Mathlib splitting fields. 6.1 has no target; the target of 6.2 is the degree bound, and its
route uses the cofactor statement.

Tau Ceti's Galois theory of symmetric algebras for 6.3, whose route is the one of that theorem; 6.2
enters 6.3 only through the alternative route, and 6.1 enters 6.4; 6.4 uses
`MvPolynomial.algebraicIndependent_esymm` and 6.3 for the Galois group of the general polynomial.

## Layer 7: densities of factorization patterns

### 7.1 Counting primes over `ℚ`

*Needs:* Tau Ceti `NumberField.Set.HasNaturalDensity`, `TauCeti.primeCount`,
`TauCeti.image_absNorm_primesLE_rat`, `TauCeti.primeCount_rat_univ`; Mathlib
`Rat.HeightOneSpectrum.primesEquiv`.

- **Densities as proportions of rational primes**
  (`tendsto_card_filter_div_of_hasNaturalDensity`): if `P` holds only for primes and the primes
  of `𝓞 ℚ` whose norm satisfies `P` have natural density `δ`, then the proportion of the primes
  `p ≤ N` with `P p` tends to `δ`.
- **Class functions** (`sum_natCard_carrier_filter`): for a class function `φ` on a finite group,
  the sizes of the conjugacy classes on which `φ = b` add up to the number of elements with
  `φ = b`. It is proved in `Suggested.lean` and is API, not a target.

*Proof route.* Mathlib's `Rat.HeightOneSpectrum.primesEquiv` identifies the primes of `𝓞 ℚ` with
the rational primes through their norms, and Tau Ceti's `TauCeti.image_absNorm_primesLE_rat`
carries the primes of norm at most `x` onto the rational primes `p ≤ ⌊x⌋`. So
`TauCeti.primeCount` of the set counts the `p ≤ N` with `P p`, and the denominator is
`π(N)` by `TauCeti.primeCount_rat_univ`; pass from the real cutoff to integer `N`. The
class-function sum is a partition of `{φ = b}` into conjugacy classes.

**Checks.**
- `P` true on all primes: both sides give density `1`.
- `P p ↔ p ≡ 1 mod 4`: density `1/2` by the Chebotarev theorem for `ℚ(i)`.
- Negative control: `P n ↔ n` odd gives prime-ideal density `1`, but the proportion of odd
  `n ≤ N` among the primes `p ≤ N` tends to infinity; `P` must hold only for primes.

### 7.2 The Frobenius density theorem

*Needs:* §7.1; NumberFieldArithmetic §3.10 (Dedekind's theorem, through the Tau Ceti
declaration below); Tau Ceti `NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`,
`NumberField.Chebotarev.frobeniusPrimeSet`,
`NumberField.Chebotarev.pairwise_disjoint_frobeniusPrimeSet`,
`NumberField.Chebotarev.mem_frobeniusPrimeSet_iff_artinSymbol_eq`,
`NumberField.Chebotarev.ramifiedPrimes`,
`NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq` (the model of the density
step), `NumberField.Set.hasNaturalDensity_biUnion_finset`,
`NumberField.Set.HasNaturalDensity.of_finite_symmDiff`,
`TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees`,
`Equiv.Perm.fullCycleType_eq_of_isConj`, `Polynomial.factorDegrees`.

- **Factorization patterns** (`tendsto_card_primes_factorDegrees`): if `f ∈ ℤ[X]` is monic and
  separable over `ℚ`, then for every multiset `λ` the proportion of primes `p ≤ N` for which
  `f mod p` is separable with `Polynomial.factorDegrees f p = λ` tends, as `N → ∞`, to the
  proportion of elements of `Gal(f/ℚ)` whose full cycle type on the complex roots of `f` is `λ`
  (Pohst–Zassenhaus, p. 130, stated without proof as a consequence of Chebotarev's theorem;
  Prasolov, p. 218, reports Frobenius's theorem for irreducible `f` without the value of the
  density; open account: Stevenhagen–Lenstra, §3, Theorem of Frobenius, p. 11, for separable
  `f` and natural density). `f` may be reducible.

Tau Ceti has this density in the vocabulary of residue degrees
(`NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq`): for an intermediate field
`E` of a finite Galois extension `L/K` of number fields, the primes of `K` whose multiset of
residue degrees in `E` is `μ` have natural density `∑ #C/#Gal(L/K)`, over the conjugacy classes
`C` that act on the cosets of `Gal(L/E)` with full cycle type `μ`. For irreducible `f` and
`E = ℚ(α)` the statement above follows from it by the theorem of Dedekind and Kummer and the
identification of the cosets with the roots. The target adds the polynomial form: factor degrees
of `f mod p` in place of residue degrees, reducible `f` (several orbits of roots, where no
single field `E` carries the pattern), the count of group elements in place of the sum over
classes, and, by 7.1, the proportion among the rational primes `p ≤ N`.

*Proof route.* The route does not pass through the residue-degree theorem, because Tau Ceti's form
of Dedekind's theorem is stated for factor degrees and covers reducible `f`; it repeats the
density step of that theorem for another family of classes. Let `L` be the splitting field of `f`
and `U` the union of the Frobenius prime sets of the conjugacy classes of `Gal(L/ℚ)` whose
restriction to the roots has full cycle type `λ`; by Chebotarev
(`NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`), disjointness
(`NumberField.Chebotarev.pairwise_disjoint_frobeniusPrimeSet`) and finite additivity
(`NumberField.Set.hasNaturalDensity_biUnion_finset`), `U` has density the stated proportion (with
7.1 for the class sum). Outside the finitely many primes ramified in `L` or dividing the
discriminant of `f`, Dedekind's theorem ([Number field arithmetic] 3.10, in the Tau Ceti form
`TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees`) says that a prime is in
`U` exactly when `f mod p` has factor degrees `λ`, and separability mod `p` holds there. Finitely
many primes do not change a density (`NumberField.Set.HasNaturalDensity.of_finite_symmDiff`), and
7.1 converts to rational primes.

**Checks.** Proportions among the `2262` primes below `20000`:
- `X² + 1` (group `S₂`): patterns `(1, 1)` and `(2)` at `0.497` and `0.502`, limits `1/2` each.
- `X³ − 2` (group `S₃`): `(1, 1, 1)`, `(1, 2)`, `(3)` at `0.163`, `0.502`, `0.334`, limits `1/6`,
  `1/2`, `1/3`, as in the table of Pohst–Zassenhaus, Example (9.43), p. 130.
- `X³ − 3X + 1` (group `A₃`): `(1, 1, 1)` and `(3)` at `0.330` and `0.669`, limits `1/3`, `2/3`;
  the pattern `(1, 2)` never occurs.
- `X⁴ − 10X² + 1` (group `V₄`): `(1, 1, 1, 1)` and `(2, 2)` at `0.243` and `0.756`, limits `1/4`
  and `3/4`, although `X⁴ − 10X² + 1` is irreducible over `ℚ`.
- Negative control: the limit is not uniform over the partitions of `n` (for `X³ − 2` it would be
  `1/3` each), and patterns outside the cycle types of the group have density `0`.

### Dependencies

7.2 uses 7.1; Tau Ceti's Chebotarev theorem and Dedekind's theorem ([Number field arithmetic]
3.10). The targets are the passage to rational primes of 7.1 and the density theorem of 7.2.

## Downstream consumers

- BelyiMaps Layer 1.6 and its `6T6` record comparison use the reference family through degree
  eleven and the `6T6` comparison of 1.3.
- Finite Group Invariants Layer 7 uses 4.1 for the sufficient direction of Perlis' theorem in its
  7.4 (the equality of zeta functions follows from the equality of coefficients by
  `TauCeti.dedekindZeta_eq_LSeries_dedekindZetaCoeff`), and 4.2 for the step of its 7.6 that two
  fixed fields are isomorphic exactly when their subgroups are conjugate.

## Scope and ownership

**Where the base roadmap stops.** The base roadmap proves its Layers 0–6 and 9: the faithful
root action and the orbit/factor dictionary (Layer 0); blocks, the wreath embedding and the
recognition theorems (Layer 1); the block/intermediate-field dictionary (Layer 2); the
discriminant test (Layer 3); resolvents, including the quintic `F₂₀` resolvent sextic and the
quintic solvability criterion under a separation hypothesis (Layer 4); Frobenius specialization
(Layer 5); the classification and labels for `n ≤ 5` (Layer 6); and `Sₙ` over `ℚ` (Layer 9). Its
scope section excludes the classification of transitive subgroups in degrees 6 to 11, and for
radicals it records only the implication from radicals to a solvable group, which Mathlib proves.
Nothing of the base roadmap is planned again here: its results are consumed by section and by
native declaration.

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved. The statements that `Suggested.lean` proves are part of the
roadmap as API and move to Tau Ceti with their proofs; the targets are the statements it admits.

**This roadmap owns:**

- the number of conjugacy classes of transitive subgroups of `Sₙ` for `1 ≤ n ≤ 11`, the descent
  criterion that proves completeness, and the pairwise nonconjugacy of the reference rows;
- the extension of the native reference family `TauCeti.numTransitiveGroups`,
  `TauCeti.referenceSubgroup` and its label predicate `TauCeti.TransitiveGroupLabel` to degrees
  six through eleven, with the restriction of the base roadmap's degree-at-most-five column
  theorems that the extension makes necessary;
- the unique Galois label of a separable irreducible polynomial of degree at most eleven;
- the radical criterion in characteristic zero for finite Galois extensions and for polynomials;
- the separation of the quintic `F₂₀` resolvent for irreducible quintics, and Dummit's criterion
  without a separation hypothesis;
- the formulas of Cardano and Ferrari (3.4);
- the sufficient direction of Gassmann's theorem, stated coefficient by coefficient for
  `TauCeti.dedekindZetaCoeff` (almost-conjugate subgroups have fixed fields with the same number
  of ideals of every norm, 4.1), the conjugacy criterion for isomorphic fixed fields (4.2), and the
  existence of nonisomorphic arithmetically equivalent number fields (4.3);
- `lagrangeResolvent` with its identities and the generation of cyclic extensions by resolvents
  (5.1, 5.2); the Kummer correspondence as an inclusion-preserving bijection with its image, and the
  Galois group of a Kummer extension as the character group with the explicit pairing (5.3–5.5);
- the extension of isomorphisms to splitting fields and the degree bound `[L : K] ∣ n!` (6.1, 6.2);
- `MvPolynomial.permAlgEquivHom`, `MvPolynomial.symmetricSubfield` and the fixed field of `Sₙ` in
  the form on rational functions, `genericPolynomial` with its irreducibility and its Galois group
  `Sₙ` for every `n` and every field, and the Abel–Ruffini theorem for it over every field (6.3,
  6.4);
- the density theorem for factorization patterns (Layer 7).

**Imported, not planned again.** The wreath embedding, blocks and recognition theorems (base
roadmap Layer 1); the quintic `F₂₀` resolvent and its criterion under separation (base roadmap
Layer 4); the label predicates and classification for `n ≤ 5` (base roadmap Layer 6); the
realization of `Sₙ` over `ℚ` (base roadmap Layer 9); almost-conjugacy, its transport along group
isomorphisms, its permutation-representation criterion, the determinant of a permutation module
and the nonconjugate almost-conjugate pair in `S₁₆` (planned by RepresentationTheory,
Induction–Restriction Layers 2.1 and 2.2, and consumed in their pinned Tau Ceti form), with the
orbit-sum basis of the invariants of a permutation module and its equivariance (the same Layer
2.1, in the pinned form `TauCeti.invariantOrbitSumBasis`, `TauCeti.orbitSumEquiv`); the
restriction and quotient-invariant adapters (Induction–Restriction Layer 2.1); the double-coset
law for primes of a fixed field (Number Field Arithmetic Layer 1.4). Galois groups
of polynomials, part II (ramified merging and random partitions) is a separate continuation of the
same base; neither part uses the other.

**Not owned here.**

- The action of `Sₙ` on polynomials by renaming the variables, with the stabilizer of a polynomial
  (`MvPolynomial.renameStabilizer`), is used in the base roadmap for resolvents; 6.3 owns the action
  on the field of rational functions over a field.
- Dedekind's reduction theorem, that for a monic `f ∈ ℤ[X]` and a prime `p` not dividing its
  discriminant the degrees of the irreducible factors of `f mod p` are the cycle lengths of an
  element of the Galois group, is [Number field arithmetic] 3.10
  (`TauCeti.NumberField.exists_gal_fullCycleType_eq_factorizationType`); 7.2 consumes its form
  for an arithmetic Frobenius and does not restate it.
- The algebraic independence of the elementary symmetric polynomials is Tau Ceti's
  (`MvPolynomial.algebraicIndependent_esymm`, from Mathlib's fundamental theorem of symmetric
  polynomials `MvPolynomial.esymmAlgHom_injective`); 6.4 consumes it for the Galois group of the
  general polynomial.
- The intermediate fields of a finite Kummer extension `F(Δ^{1/n})/F`, each the Kummer field of
  `Δ ∩ L^{×n}` with degree `[Δ ∩ L^{×n} : Δ ∩ F^{×n}]`, are Tau Ceti's
  (`TauCeti.kummerField_inf_comap_eq`, `TauCeti.finrank_eq_relIndex_inf_comap`), as are the degree
  `[F(Δ^{1/n}) : F] = [Δ : Δ ∩ F^{×n}]` and the Kummer pairing. 5.3–5.5 add the extensions that are
  not given inside a Kummer field, the subgroups of infinite index, and the Galois group as the
  character group.
- Lagrange resolvents `⟨a | χ⟩ = ∑_σ χ(σ⁻¹) σ(a)` for a character `χ` of an arbitrary finite Galois
  group, with the equivariance `⟨τ(a) | χ⟩ = χ(τ) ⟨a | χ⟩` and normal bases, are
  [ClassicalArithmeticCompletion] 7.71, as is the trace as the resolvent at the trivial character.
  When `σ` generates `Gal(E/F)` of order `n`, `(η, y)` is `⟨y | χ⟩` for the character `χ(σᵏ) = η⁻ᵏ`;
  the eigenvector identity of 5.1 is then that equivariance at `τ = σ`, and `(1, y) ∈ F` is the
  trace. Neither is a target of 5.1, which names 7.71 for both; the eigenvector identity is proved
  there for every automorphism with `σⁿ = 1` of an arbitrary extension. The other statements of 5.1
  and 5.2 are what 7.71 does not state: `(η, y)ⁿ` and `(η, y)(η⁻¹, y)` in `F`, the inversion
  formula, and the cyclic generation of 5.2; the last two are their targets.
- The cohomological Kummer theory of [Local Galois groups] (Kummer isomorphisms with coefficients in
  `μₙ`) is a different formulation; 5.3–5.5 are field-theoretic.
- The Chebotarev density theorem, in natural and Dirichlet density, is the [Chebotarev] roadmap;
  Layer 7 is its consequence for polynomials over `ℚ`. Tau Ceti also has the density of splitting
  types: the primes with a given multiset of residue degrees in a subfield `E` of a Galois extension
  have natural density the proportion of the Galois group acting on the cosets of `Gal(L/E)` with
  that cycle type (`NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq`). 7.2 does not
  restate it; it owns the form for factor degrees of a monic integer polynomial, reducible or not,
  as a proportion of rational primes.
- For a faithful representation of a finite group `G`, that `Frac(Sym M)` is Galois over
  `Frac(Sym(M)^G)` with group `G` and degree `|G|`, and that the invariants of the permutation
  representation of `Sₙ` are a polynomial algebra on the elementary symmetric polynomials, are
  Tau Ceti's (`Representation.isGaloisGroup_fractionRing_symmetricAlgebraInvariants`,
  `Representation.esymmSymmetricAlgebraInvariantsEquiv`). [Reflection invariant theory] 2.4 uses the
  Galois correspondence of the same Tau Ceti module, and the Examples of its Layer 2 state the
  second. 6.3 owns only the form on `FractionRing (MvPolynomial (Fin n) F)`, with the action by
  renaming and the fixed field as an intermediate field, which 6.4 uses.
- The Mathlib Archive contains the root forms of Cardano's and Ferrari's formulas (see *Prior
  formalization*). The Archive cannot be imported, so 3.4 is stated and proved here in the form of
  factorizations.
- Hilbert irreducibility and the specialization of the general polynomial to number fields with
  group `Sₙ` are [Inverse Galois] IG.2.4 and IG.2.6; 6.3 and 6.4 are over the field of rational
  functions.
- The splitting field and Galois group of `Xⁿ − 1`, `[ℚ(ζₙ) : ℚ] = φ(n)` and the Galois group of
  `Xⁿ − a` (cyclic of degree dividing `n` when `F` contains a primitive `n`-th root of unity) are
  Mathlib and Tau Ceti (`TauCeti.isCyclic_of_pow_eq_of_adjoin_eq_top`,
  `TauCeti.finrank_eq_of_pow_eq_of_adjoin_eq_top`). So is the converse step that an automorphism
  multiplying a nonzero element by a primitive `[L : K]`-th root of unity generates `Gal(L/K)`
  (`TauCeti.forall_mem_zpowers_of_apply_eq_mul`, `TauCeti.isGalois_of_apply_eq_mul`, in
  `TauCeti/FieldTheory/Kummer/Cyclic.lean`); 5.2 owns the generation of `E` by a resolvent.
- Odoni's theorem, that every iterate of the general polynomial of degree `d ≥ 2` over
  `k(s₀, …, s_{d−1})` has the full iterated wreath product of `S_d` as Galois group when
  `(d, char k) ≠ (2, 2)`, is [Arithmetic dynamics] 5.59. Its first level is the Galois group `S_d`
  of the general polynomial under those hypotheses, which 5.59 has in prose, as the case of level
  `1` and among its Checks, and not in Lean. The target of 6.4 differs in three ways: it holds for
  every `n` and every field, with `n = 0, 1` and `(n, char F) = (2, 2)` included; it has a Lean
  statement, on Tau Ceti's predicate for Galois group `Sₙ`; and its route is the fixed field of `Sₙ`
  (`MvPolynomial.algebraicIndependent_esymm` and 6.3), not the critical orbits and the
  specialization of 5.59. No route here uses 5.59. 6.4 also owns the irreducibility, by a route that
  does not use the Galois group, and the theorem of Abel and Ruffini; 6.3 owns the fixed field of
  `Sₙ` on `F(t₁, …, tₙ)` and the degree `n!`, which 5.59 does not state.
- Multiquadratic extensions `K(√d₁, …, √dₙ)` with radicands in the base field, their degree `2ⁿ`
  under square-class independence and their Galois group are the [Multiquadratic] roadmap; the
  Checks of 5.4 and 5.5 at `n = 2` (`ℚ(√2, √3)`, of degree `4` with group `V₄`) agree with its
  Layer 0.
- The Galois group over a finite field of a polynomial, of order the least common multiple of
  the degrees of its distinct irreducible factors, is [PolynomialsOverFiniteFields] 6.1, whose
  Scope leaves the density of factorization patterns modulo primes to 7.2 here.
- Symmetric polynomials in finitely many variables beyond the algebraic independence of the
  elementary ones are [SymmetricPolynomialsAndBinaryForms]: its Layer 1 has the generation of the
  symmetric polynomials by the complete homogeneous polynomials and by power sums, and its Layer 3
  the alternating polynomials, with the invariants of the alternating group (3.3) behind the
  negative control of 6.3. It states neither the fixed field of `Sₙ` on rational functions nor the
  general polynomial, and nothing of it is used here.

**Outside this roadmap.**

- Classification of transitive groups above degree eleven.
- Programs, searches, stored certificates and claims that a search terminates. The theorems above
  are statements about explicit finite groups; how an implementation proves a finite statement is
  its own choice and is not a target.
- Names of abstract groups (the name column of the TransGrp library and of Conway–Hulpke–McKay)
  beyond the identifications that a Check states.
- The converse of Gassmann's theorem (equal zeta functions force almost-conjugacy), which needs
  Chebotarev density, Bauer's theorem, the invariants that arithmetically equivalent fields share,
  and the number of fields arithmetically equivalent to a given one: these are Finite Group
  Invariants Layer 7 (the necessary direction of Perlis' theorem and Bauer's theorem in 7.4, the
  shared invariants in 7.5 and the count of arithmetically equivalent fields in 7.6). This roadmap
  consumes none of these. The sufficient direction of Perlis' theorem has one owner, this
  roadmap's 4.1, and the conjugacy criterion for isomorphic fixed fields has one owner, 4.2:
  Finite Group Invariants takes the sufficient half of its 7.4 from 4.1 and the step of its 7.6
  that isomorphic fixed fields come from conjugate subgroups from 4.2, and plans neither again.
  Here 4.1 is proved from the pinned almost-conjugacy and orbit-sum API, Induction–Restriction
  Layer 2.1 and Number Field Arithmetic Layer 1.4, 4.2 from the Mathlib and Tau Ceti fixed-field
  API, and the existence theorem (4.3) from 4.1, 4.2, the pinned pair in `S₁₆` and the base
  roadmap's Layer 9.
- Radicals in positive characteristic, Hilbert irreducibility, and the realization of `Aₙ` over `ℚ`.
  6.4 states the theorem of Abel and Ruffini for the general polynomial over every field, and no
  radical criterion in positive characteristic.
- The quintics `X⁵ − aX + b` are the Mathlib Archive's (`AbelRuffini.gal_Phi`, in
  `Archive/Wiedijk100Theorems/AbelRuffini.lean`) and not a target.

## Exact supplier contracts

### From Mathlib

- `Mathlib/FieldTheory/AbelRuffini.lean`: `solvableByRad`, `solvableByRad.rad_mem`,
  `isSolvable_gal_minpoly` and `isSolvable_gal_of_irreducible` (an irreducible polynomial with a
  root in `solvableByRad F E` has solvable Galois group); the converse is absent and is owned
  here.
- `Mathlib/FieldTheory/KummerExtension.lean`: `isCyclic_tfae`, the equivalence between cyclic
  Galois extensions of degree `n` and radical extensions `K(α)/K` with `αⁿ ∈ K`, assuming the base
  contains a primitive `n`-th root of unity.
- `Mathlib/RingTheory/RootsOfUnity/`: `AlgebraicClosure.hasEnoughRootsOfUnity` and
  `HasEnoughRootsOfUnity.exists_isPrimitiveRoot`.
- `Mathlib/FieldTheory/Galois/Basic.lean`: `IsGalois.normalAutEquivQuotient`,
  `IsGalois.sup_right`, `IntermediateField.restrictRestrictAlgEquivMapHom_injective`,
  `IntermediateField.fixingSubgroup_fixedField`, `IntermediateField.finrank_eq_fixingSubgroup_index`
  and `IsGalois.of_separable_splitting_field`; `Field.exists_primitive_element`;
  `AlgHom.liftNormal` (`Mathlib/FieldTheory/Normal/Basic.lean`).
- `Mathlib/Analysis/Complex/Polynomial/Basic.lean`:
  `Polynomial.Gal.galActionHom_bijective_of_prime_degree` (an irreducible rational polynomial of
  prime degree with exactly two nonreal roots has the full symmetric group);
  `Equiv.Perm.not_isSolvable` (`Mathlib/GroupTheory/Solvable.lean`).
- Permutation groups: `MulAction.IsBlock`, `MulAction.IsPreprimitive`, `Subgroup.closure`,
  `ConjAct`, `MulAction.orbitRel`, `Equiv.Perm.cycleType`, `Equiv.Perm.sign`, `alternatingGroup`,
  and `Finite.to_isCoatomic` (`Mathlib/Order/Atoms/Finite.lean`), which puts every proper subgroup
  of a finite group inside a maximal one.
- Number fields: `NumberField.dedekindZeta`, `Ideal.absNorm` with its multiplicativity (bundled as
  a monoid-with-zero homomorphism in `Mathlib/RingTheory/Ideal/Norm/AbsNorm.lean`).
- Decomposition and inertia: `Ideal.Quotient.stabilizerHom_surjective`
  (`Mathlib/RingTheory/Invariant/Basic.lean`: the decomposition group of a prime `Q` maps onto the
  automorphisms of the residue extension) and `Ideal.Quotient.ker_stabilizerHom`
  (`Mathlib/RingTheory/Ideal/Over.lean`: the kernel is the inertia group), so that `D/I` is the
  Galois group of the residue extension; for finite residue fields that group is cyclic (the
  `IsCyclic` instance for Galois groups of finite fields in
  `Mathlib/FieldTheory/Finite/Basic.lean`).
- `Polynomial.IsSplittingField.lift`, `Polynomial.IsSplittingField.algEquiv`, `Polynomial.Splits`:
  splitting fields (6.1). `IntermediateField.adjoin_rootSet_isSplittingField`: the subfield
  generated by the roots of a polynomial that splits is a splitting field of it (6.2).
- `IsPrimitiveRoot.card_nthRootsFinset`, `Polynomial.nthRootsFinset`: roots of unity (5.1).
- `linearIndependent_toLinearMap`: Dedekind's independence of algebra maps (5.2).
- `isCyclic_tfae`: cyclic extensions generated by an `n`-th root (5.2).
- `IsAbelianGalois`, `HasEnoughRootsOfUnity`: abelian extensions and roots of unity in the base
  (5.3–5.5). `CommGroup.equiv_prod_multiplicative_zmod_of_finite`: a finite abelian group is a
  product of cyclic groups (5.3).
- `Subgroup.IsFiniteRelIndex`: finite index of one subgroup in another (5.5).
- `IsAlgClosed.exists_pow_nat_eq`: `n`-th roots in the algebraic closure (5.4, 5.5).
- `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`: a finite abelian group `G` has `|G|`
  homomorphisms to the units of a commutative monoid with enough roots of unity of order the
  exponent of `G` (5.5).
- `Polynomial.discr`: discriminants (3.4). `IsAlgClosed`: roots of a quadratic and cube roots (3.4,
  existence).
- `MvPolynomial.esymmAlgHom_injective`, `algebraicIndependent_iff_injective_aeval`: the fundamental
  theorem of symmetric polynomials and the criterion for algebraic independence, from which Tau Ceti
  proves the statement 6.4 consumes (named in 6.4).
- `IsFractionRing.fieldEquivOfAlgEquivHom`: the automorphisms of a fraction field induced by those
  of the ring (6.3, the definition).
- `IsGaloisGroup.to_isFractionRing`: if a finite group `G` is a Galois group of a ring `B` over `A`
  (faithful action with invariants `A`), it is a Galois group of the fraction field of `B` over that
  of `A`; `MvPolynomial.esymmAlgHom_surjective`: every symmetric polynomial in `n` variables is a
  polynomial in `s₁, …, sₙ` (6.3, the route).
- `FixedPoints.finrank_eq_card`, `IsGalois.of_fixed_field`: Artin's theorem, that a field has degree
  `|G|` over the fixed field of a finite group `G` acting faithfully and is Galois over it (6.3, the
  degree `n!`).
- `Polynomial.freeMonic`: the free monic polynomial of degree `n` over `R[X₀, …, X_{n−1}]`, whose
  coefficient of `Xᵏ` is the variable `k`; `genericPolynomial` is its image over the field of
  fractions (6.4).
- `Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map`,
  `Polynomial.Monic.irreducible_of_irreducible_map`,
  `Polynomial.irreducible_of_eisenstein_criterion`: Gauss's lemma for monic polynomials over an
  integrally closed domain, irreducibility of a monic polynomial from that of its image under a ring
  homomorphism of domains, and Eisenstein's criterion at a prime ideal (6.4, irreducibility).
- `Polynomial.Gal.card_of_separable`: the Galois group of a separable polynomial has as many
  elements as the degree of its splitting field (6.4, the Galois group).
- `isSolvable_gal_of_irreducible`, `Equiv.Perm.not_isSolvable`: Abel–Ruffini (6.4).
- `Rat.HeightOneSpectrum.primesEquiv`: the primes of `𝓞 ℚ` are the rational primes (7.1).

### From Tau Ceti

- `GroupTheory/Perm/TransitiveGroupLabel/Basic.lean`: `TauCeti.numTransitiveGroups` (values `0, 1,
  1, 2, 5, 5, 16` in degrees `0` to `6`, then `0`), `TauCeti.TransitiveGroupIndex`,
  `TauCeti.referenceSubgroup`, `TauCeti.TransitiveGroupLabel` (ambient conjugacy to the reference
  row) and `TauCeti.numTransitiveGroups_eq_zero_of_six_lt`.
- The column theorems `TauCeti.isPreprimitive_referenceSubgroup_iff` (`Primitive.lean`, line 114:
  primitive iff `n ≠ 4 ∨ 3 ≤ j`), `TauCeti.isSolvable_referenceSubgroup_iff` (`Solvable.lean`,
  line 142: solvable iff `n ≠ 5 ∨ j < 3`) and `TauCeti.referenceSubgroup_le_alternatingGroup_iff`
  (`Parity.lean`, line 37), each restricted to `n ≤ 5`.
- `Classification.lean`: `TauCeti.existsUnique_transitiveGroupLabel_three`,
  `TauCeti.existsUnique_transitiveGroupLabel_four`, `TauCeti.existsUnique_transitiveGroupLabel_five`.
- `Classes.lean`: `TauCeti.TransitiveSubgroupClass` (the conjugacy classes of transitive subgroups
  of `Equiv.Perm α`), on which the count of 1.4 is stated for `α = Fin n`.
- `FieldTheory/GaloisGroups/Label.lean`: `TauCeti.HasGaloisLabel` (separable, of degree `n`, and
  some numbering of the roots carries the Galois image to a group with label `j`) and
  `TauCeti.isPretransitive_map_range_galActionHom_iff` (the image is transitive iff the separable
  polynomial of positive degree is irreducible).
- `GroupTheory/Perm/Imprimitivity.lean`: `MulAction.IsBlock.toWreathProduct_injective_iff`, the
  wreath embedding of a transitive group with a block system.
- `FieldTheory/GaloisGroups/Resolvent/`: `TauCeti.quinticF20Invariant` (Dummit's invariant
  `Σ_a x_a² (x_{a+1} x_{a−1} + x_{a+2} x_{a−2})` on `ℤ/5`), `TauCeti.quinticF20Spec`, its
  specialization `TauCeti.ResolventSpec.specialize` (the orbit product with the elementary
  symmetric polynomials replaced by signed coefficients, meaningful for monic input),
  `TauCeti.isSolvable_gal_iff_exists_isRoot_specialize_quinticF20Spec` (monic, separable,
  irreducible, degree five, **specialized sextic separable**: solvable iff the sextic has a root in
  the base field) and the collision example
  `TauCeti.not_forall_exists_le_map_conj_of_isRoot_specialize_quinticF20Spec`.
- `GroupTheory/Solvable/Basic.lean`: `Group.IsSolvable.exists_normal_index_prime` (a nontrivial finite
  solvable group has a normal subgroup of prime index).
- `FieldTheory/Galois/FixedField.lean`: `Subgroup.fixedField_map_conj` (for a subgroup `H` of
  `E ≃ₐ[F] E` and an automorphism `g`, the fixed field of `g H g⁻¹` is the image of `fixedField H`
  under `g`, with no hypothesis on `E/F`).
- `NumberTheory/ArithmeticDirichletSeries/Trivial.lean`: `TauCeti.dedekindZetaCoeff` and
  `TauCeti.dedekindZeta_eq_LSeries_dedekindZetaCoeff`.
- `NumberTheory/RamificationInertia/DoubleCoset/IntegralClosure.lean`, for a Dedekind base `A`
  with fraction field `K`, a finite Galois `M/K` with group `G`, the integral closures `B` of `A`
  in `M` and `C` in `M^H`, and a prime `Q` of `B` over `p` with decomposition group `D` and inertia
  group `I`: `Ideal.doubleCosetQuotientEquivPrimesOverOfIsIntegralClosure` (the primes of `C` over
  `p` are indexed by `H\G/D`, the class of `σ` going to `σQ ∩ C`) and
  `Ideal.ramificationIdx_under_smul_eq_relIndex_inertia_of_isIntegralClosure` (for `Q` maximal
  with separable residue extension, `e(σQ ∩ C / p) = [σIσ⁻¹ : H ∩ σIσ⁻¹]`).
- `NumberTheory/RamificationInertia/DoubleCoset/Invariant/DecompositionOrbits.lean`:
  `Ideal.orbitQuotientEquivPrimesOver` (the same law on the left cosets: the `D`-orbits on
  `G ⧸ H` are the primes of `C` over `p`, the coset `τH` going to `τ⁻¹Q ∩ C`) and
  `Ideal.map_card_orbit_stabilizer_eq_map_ramificationIdx_mul_inertiaDeg` (the multiset of the
  sizes of those orbits is the multiset of the products `e·f` over those primes). Rings of
  integers of number fields satisfy the hypotheses of both files.
- `GroupTheory/AlmostConjugate.lean`: `Subgroup.AlmostConjugate` (the definition of the
  Conventions, with no finiteness hypothesis), `Subgroup.almostConjugate_iff` (its defining
  property) and `Subgroup.AlmostConjugate.comap` (almost-conjugacy pulls back along a group
  isomorphism); `Algebra/Group/Subgroup/Conjugates.lean`: `Subgroup.exists_map_conj_comap_eq_iff`
  (the preimages of two subgroups under a group isomorphism are conjugate exactly when the
  subgroups are, so nonconjugacy pulls back as well).
- `RepresentationTheory/CharacterTable/FixedPointCount.lean`:
  `TauCeti.almostConjugate_iff_nonempty_equiv_ofMulAction` (subgroups `H, K` of a finite group `G`
  are almost conjugate exactly when, over a field of characteristic zero, the permutation
  representations on `G ⧸ H` and `G ⧸ K` are equivalent).
- `RepresentationTheory/OfMulAction.lean`: `Representation.ofMulAction_comp_subtype` (the
  restriction of the permutation representation of `G` on a `G`-set `X` to a subgroup `S` is the
  permutation representation of `S` on `X`), `TauCeti.invariantOrbitSumBasis` (for a group `I`
  acting on a finite set `X` and a commutative ring `k`, the `I`-invariants of the permutation
  module `k[X]` are free on the orbit space, the basis vector at an orbit being the orbit sum),
  `TauCeti.ofMulAction_invariantOrbitSumBasis_mk` (an element of `D` normalizing `I` sends the sum
  over the `I`-orbit of `x` to the sum over the `I`-orbit of `d • x`) and `TauCeti.orbitSumEquiv`
  (for `I` normal in `D` and `X` a finite `D`-set, the permutation representation of `D ⧸ I` on
  the `I`-orbits is equivalent to the representation of `D ⧸ I` on the `I`-invariants of `k[X]`,
  Mathlib's `Representation.quotientToInvariants`).
- `NumberTheory/NumberField/Frobenius/FixedField/`, for a Galois extension `L/K` of number
  fields, a prime `Q` of `L` over `p` and a subgroup `H` of `Gal(L/K)`:
  `Ideal.fullCycleType_toPerm_quotient_eq_map_inertiaDeg` (for `Q` **unramified** over `p` and
  `σ` an arithmetic Frobenius at `Q`, the full cycle type of `σ` on `Gal(L/K) ⧸ H` is the multiset
  of residue degrees of the primes of `L^H` above `p`) and
  `Ideal.ramificationIdx_under_fixedField_eq_relIndex` (the number-field form of the inertia
  formula, `e(Q ∩ L^H / p) = [I(Q) : I(Q) ∩ H]`, for every `Q`).
- `LinearAlgebra/Charpoly/Permutation.lean`: `Representation.reverse_charpoly_ofMulAction` (over
  any commutative ring, the reversed characteristic polynomial of `g` on the permutation module of
  a finite set is `∏ (1 − Zᵈ)` over the full cycle type of `g`, fixed points included).
- `GroupTheory/AlmostConjugate/GassmannPair.lean`: `TauCeti.exists_S16_gassmann_pair`, two
  subgroups of `Equiv.Perm (Fin 16)` of order 16 (the regular actions of `C₄ × C₄` and `Q₈ × C₂`)
  that are almost conjugate and not conjugate, `¬ ∃ σ, H.map (MulAut.conj σ) = K`.
- `NumberTheory/NumberField/SplittingField.lean`: `Polynomial.SplittingField.instNumberField`;
  `FieldTheory/GaloisGroups/Symmetric/`: `Polynomial.HasFullSymmetricGaloisGroup` and
  `TauCeti.exists_monic_int_polynomial_hasFullSymmetricGaloisGroup`.
- `Polynomial.natCard_gal_dvd_factorial_natDegree` (`TauCeti/FieldTheory/GaloisGroups/Degree.lean`):
  `|Gal(f/K)|` divides `n!` (6.2, comparison).
- `TauCeti.kummerField`, `TauCeti.kummerField_mono`, `TauCeti.kummerField_le_iff`,
  `TauCeti.finrank_kummerField`, `TauCeti.isAbelianGalois_kummerField`,
  `TauCeti.exponent_algEquiv_kummerField_dvd`, `AlgEquiv.apply_div_self_eq_of_pow_eq`
  (`TauCeti/FieldTheory/Kummer/Degree.lean`): the Kummer field `F(B^{1/n})`, monotone in `B`,
  contained in an intermediate field exactly when that field contains every `n`-th root of every
  element of `B`, abelian of exponent dividing `n` and of degree `[B : B ∩ F^{×n}]` when that index
  is finite (`Subgroup.IsFiniteRelIndex`), and the Kummer pairing (5.4, 5.5).
- `TauCeti.kummerField_inf_comap_eq`, `TauCeti.finrank_eq_relIndex_inf_comap`
  (`TauCeti/FieldTheory/Kummer/IntermediateField.lean`): if `Δ ∩ F^{×n}` has finite index in `Δ`,
  every intermediate field `L` of `F(Δ^{1/n})/F` is the Kummer field of `Δ ∩ L^{×n}`, of degree
  `[Δ ∩ L^{×n} : Δ ∩ F^{×n}]` (5.4, and *Scope*).
- `TauCeti.isCyclic_of_pow_eq_of_adjoin_eq_top`, `TauCeti.finrank_eq_of_pow_eq_of_adjoin_eq_top`,
  `TauCeti.forall_mem_zpowers_of_apply_eq_mul`, `TauCeti.isGalois_of_apply_eq_mul`
  (`TauCeti/FieldTheory/Kummer/Cyclic.lean`): radical extensions `F(α)`, `αⁿ ∈ F`, are cyclic of
  degree dividing `n`, and an automorphism multiplying a nonzero element by a primitive `[L : K]`-th
  root of unity generates `Gal(L/K)` (named in *Scope*).
- `Polynomial.isSplittingField_comp_X_add_C_iff`, `TauCeti.quartic_comp_X_sub_C`
  (`TauCeti/FieldTheory/GaloisGroups/Depression.lean`): depression of cubics and quartics (3.4).
- `TauCeti.resolventCubic`, `TauCeti.quarticD4Spec_specialize_depressed`
  (`TauCeti/FieldTheory/GaloisGroups/Resolvent/Quartic/Basic.lean`): the resolvent cubic of a
  depressed quartic (3.4).
- `Polynomial.HasFullSymmetricGaloisGroup`,
  `Polynomial.HasFullSymmetricGaloisGroup.nonempty_mulEquiv`,
  `Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree`
  (`TauCeti/FieldTheory/GaloisGroups/Symmetric/Basic.lean`): Galois group `Sₙ`, that is, a separable
  polynomial whose Galois group induces every permutation of the roots; the isomorphism of the
  Galois group with the permutations of the roots; and the criterion by the order `n!` for a
  separable polynomial of degree `n` (6.4).
- `MvPolynomial.algebraicIndependent_esymm`
  (`TauCeti/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`): for `n ≤ |σ|`, the
  elementary symmetric polynomials `e₁, …, eₙ` in the variables `σ` are algebraically independent
  over every commutative ring (consumed by 6.4).
- `MvPolynomial.renameStabilizer` (`TauCeti/FieldTheory/GaloisGroups/Resolvent/Symmetric.lean`): the
  stabilizer of a polynomial under renaming of the variables (named in *Scope*).
- `Representation.isGaloisGroup_fractionRing_symmetricAlgebraInvariants`,
  `Representation.isGalois_fractionRing_symmetricAlgebraInvariants`,
  `Representation.finrank_fractionRing_symmetricAlgebraInvariants`
  (`TauCeti/RepresentationTheory/SymmetricAlgebra/Galois.lean`): for a representation `ρ` of a
  finite group `G` on `M` with `Sym M` a domain, `Frac(Sym M)` is Galois over `Frac(Sym(M)^G)`, and
  for faithful `ρ` it has Galois group `G` and degree `|G|`.
  `Representation.map_symmetricAlgebraInvariants_ofMulAction_perm_dual`,
  `Representation.esymmSymmetricAlgebraInvariantsEquiv`
  (`TauCeti/RepresentationTheory/SymmetricAlgebra/Permutation.lean`): over a commutative ring, the
  invariants of the permutation representation of the symmetric group of a finite set are carried by
  the coordinates onto the symmetric polynomials, and form a polynomial algebra on the elementary
  symmetric invariants. Together they are the theorem of which 6.3 is the form on `F(t₁, …, tₙ)`
  (6.3, and *Scope*).
- `Polynomial.isSolvable_gal_of_natDegree_le_four` (`TauCeti/FieldTheory/GaloisGroups/Degree.lean`):
  degree at most four (6.4, Checks).
- `NumberField.Set.HasNaturalDensity`, `NumberField.Set.hasNaturalDensity_biUnion_finset`,
  `NumberField.Set.HasNaturalDensity.of_finite_symmDiff`
  (`TauCeti/NumberTheory/ArithmeticDirichletSeries/NaturalDensity.lean`), `TauCeti.primeCount`
  (`TauCeti/NumberTheory/ArithmeticDirichletSeries/Counting.lean`): natural density of prime ideals
  and the count of the primes of norm at most `x` in a set (Layer 7).
  `TauCeti.image_absNorm_primesLE_rat`, `TauCeti.primeCount_rat_univ`
  (`TauCeti/NumberTheory/ArithmeticDirichletSeries/Prime/Rat.lean`): over `ℚ` the norm carries the
  primes of norm at most `x` onto the rational primes `p ≤ ⌊x⌋`, and their number is `π(⌊x⌋)` (7.1).
- `NumberField.Chebotarev.frobeniusPrimeSet`,
  `NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`,
  `NumberField.Chebotarev.pairwise_disjoint_frobeniusPrimeSet`,
  `NumberField.Chebotarev.mem_frobeniusPrimeSet_iff_artinSymbol_eq`,
  `NumberField.Chebotarev.ramifiedPrimes` (`TauCeti/NumberTheory/Chebotarev/`): Chebotarev's theorem
  in natural density (7.2).
- `NumberField.Chebotarev.hasNaturalDensity_setOf_map_inertiaDeg_eq`
  (`TauCeti/NumberTheory/Chebotarev/PrimeCounting/SplittingType.lean`): for an intermediate field
  `E` of a finite Galois extension `L/K` of number fields and a multiset `μ`, the primes of `K`
  whose residue degrees in `E` form `μ` have natural density the sum of `#C/#Gal(L/K)` over the
  conjugacy classes `C` whose representative acts on `Gal(L/K)/Gal(L/E)` with full cycle type `μ`.
  It is the residue-degree form of 7.2 and the model of its density step; the route of 7.2 does not
  apply it (7.2, and *Scope*).
- `TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees`,
  `TauCeti.NumberField.exists_gal_fullCycleType_eq_factorizationType`
  (`TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean`), `Polynomial.factorDegrees`
  (`TauCeti/RingTheory/Polynomial/FactorDegrees.lean`), `Equiv.Perm.fullCycleType`,
  `Equiv.Perm.fullCycleType_eq_of_isConj` (`TauCeti/GroupTheory/Perm/Partition.lean`): Dedekind's
  theorem for an arithmetic Frobenius and factorization patterns (7.2).

### From TauCetiRoadmap.PolynomialGaloisGroups

The completed base roadmap, by layer: Layer 1 (blocks, the wreath embedding of Dixon–Mortimer
Theorem 2.6A, recognition theorems), Layer 4 (the quintic `F₂₀` resolvent and its criterion under
separation), Layer 6 (the reference family and labels for `n ≤ 5`, with their classification) and
Layer 9 (`Sₙ` over `ℚ`). Each is implemented by the Tau Ceti declarations listed above, and this
roadmap uses them in that form.

- Layers 3 and 6 (the discriminant test and the labels of cubics), Layer 4 (the resolvent cubic and
  the quartic classification), Layer 5 (`Polynomial.factorDegrees`) and Layer 9 (`Sₙ` over `ℚ`): the
  statement of 7.2, Checks of 3.4 and 7.2, and *Scope*.

### From TauCetiRoadmap.RepresentationTheory

Induction–Restriction Layer 2.1, for the two adapters that the pinned Tau Ceti does not contain:
`Gassmann.restrictEquiv` (an equivalence of representations restricts along a group
homomorphism) and `Gassmann.normalInvariantEquiv` (it induces an equivalence of the
representations of `D ⧸ I` on the `I`-invariants, for `I` normal in `D`). The rest of Layer 2.1
(almost-conjugacy, its transport, the permutation-representation criterion, the orbit-sum basis
with its equivariance and the determinant of a permutation module) and the pair of Layer 2.2 are implemented by the Tau Ceti declarations listed above, and this
roadmap uses them in that form.

### From TauCetiRoadmap.NumberFieldArithmetic

The completed Layer 1.4, the double-coset law for primes of a fixed field, with its `e·f` formula;
it is implemented by the Tau Ceti declarations listed above.

- 3.10: Dedekind's reduction theorem, for a monic `f ∈ ℤ[X]` and a prime `p` not dividing the
  discriminant of `f`, consumed in the route of 7.2 through the Tau Ceti declarations of
  `TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean` above.

### From TauCetiRoadmap.Chebotarev

- The natural-density Chebotarev theorem, consumed through the Tau Ceti declarations above (7.2).

### Named, not used

- [Multiquadratic] Layer 0: multiquadratic fields with radicands in the base field, named in
  *Scope*.
- [Reflection invariant theory] 2.4 uses the Galois correspondence of `Sym M` over `Sym(M)^G` from
  `TauCeti/RepresentationTheory/SymmetricAlgebra/Galois.lean`, and the Examples of its Layer 2 state
  the invariants of the permutation representation of `Sₙ`
  (`Representation.esymmSymmetricAlgebraInvariantsEquiv`). 6.3 is the form on rational functions of
  the fraction-field theorems of that module, listed above under Tau Ceti; no statement of that
  roadmap is used in a route.
- [ClassicalArithmeticCompletion] 7.71: for a finite Galois extension `L/K` with group `G`, a field
  `E` containing `L` and a character `χ : G → E^×`, the resolvent `⟨a | χ⟩ = ∑_σ χ(σ⁻¹) σ(a)`, its
  equivariance `⟨τ(a) | χ⟩ = χ(τ) ⟨a | χ⟩` and its value at the trivial character, the trace. The
  remarks of 5.1 name it for the eigenvector identity in the Galois case and for `(1, y) ∈ F`, which
  are not targets here; no route uses it.
- [Inverse Galois] (InverseGaloisAndArithmeticFundamentalGroups) IG.2.4, IG.2.6: Hilbert
  irreducibility and full-group specialization, named in *Scope*; not used.
- [Local Galois groups]: cohomological Kummer theory, named in *Scope*; not used.
- [Arithmetic dynamics] 5.59: for `d ≥ 2` and a field `k` with `(d, char k) ≠ (2, 2)`, every iterate
  of `x^d + s_{d−1} x^{d−1} + ⋯ + s₀` over `k(s₀, …, s_{d−1})` is separable and its Galois group is
  the full automorphism group of the preimage tree of `0`. At the first level, read through 5.42
  (the level group is `Polynomial.Gal` acting on the roots), this is the Galois group `Sₙ` of the
  general polynomial, which 6.4 states for every `n` and every field, as a target of its own with
  the route through `MvPolynomial.algebraicIndependent_esymm` and 6.3. Named in the Summary, in 6.4
  and in *Scope*; not used.
- [PolynomialsOverFiniteFields] 6.1: the order of the Galois group of a polynomial over a finite
  field, named in *Scope*; not used.
- [SymmetricPolynomialsAndBinaryForms] Layers 1 and 3: generators of the symmetric polynomials and
  alternating polynomials, named in *Scope*; not used.

## Beyond this roadmap

- **Solvability by radicals in positive characteristic**, where Artin–Schreier steps join the
  radicals, and the explicit radical formulas for solvable quintics.
- **Effective Chebotarev**: error terms for the density of factorization patterns, which need
  zero-free regions of Artin `L`-functions.

## Prior formalization

[lean-POLY](https://github.com/bjbraams/lean-POLY) (Apache-2.0), at commit `ee86ee8`, proves without
`sorry` the statements of 3.4 and Layers 5 to 7 in other forms. It is cited as a source, not as the
specification:
- POLY/Galois/SplittingField.lean: exists_ringEquiv_extend, of_map_eq_mul and
  finrank_dvd_factorial_natDegree; the homomorphism form of 6.1 is not stated separately.
- POLY/Galois/Kummer.lean: lagrangeResolvent as a function rather than a linear map, with
  lagrangeResolvent_apply_mul, lagrangeResolvent_pow_mem_range and sum_lagrangeResolvent (the case
  `r = 0` of the inversion formula); kummerField_le_kummerField_iff, exists_eq_kummerField_iff,
  adjoin_pow_eq_algebraMap_eq_top (with commutation hypotheses in place of `IsAbelianGalois`) and
  nonempty_algEquiv_kummerField_mulEquiv, an isomorphism without the explicit pairing of 5.5.
  Escofier's properties 2 and 4 and 5.2 are not there.
- POLY/Galois/Cubic.lean and Quartic.lean: cardano, ferrari_prod_X_sub_C_sq, ferrari_prod,
  ferrari_sum and ferrari_root_eq, with the examples of the Checks; exists_cardano,
  exists_cardano_of_roots and ferrari_factorization are not there.
- POLY/Galois/GeneralPolynomial.lean and QuinticExamples.lean: permAlgEquivHom, symmetricSubfield,
  genericPolynomial, fixedField_range_permAlgEquivHom, isGalois_symmetricSubfield,
  exists_irreducible_hasFullSymmetricGaloisGroup, hasFullSymmetricGaloisGroup_genericPolynomial (the
  Galois group of 6.4, for every degree and field, by the route given there through the fixed field
  of 6.3) and not_solvableByRadicals_genericPolynomial (in characteristic `0`, through its own
  radical-tower predicate).
- POLY/Galois/Reduction.lean and FrobeniusDensity.lean: tendsto_card_primes_factorDegrees,
  tendsto_card_filter_div_of_hasNaturalDensity and sum_natCard_carrier_filter.

The Mathlib Archive, which is not part of Mathlib and cannot be imported from Tau Ceti, contains
two of the hundred theorems of Wiedijk's list:
- `Archive/Wiedijk100Theorems/SolutionOfCubicQuartic.lean`: `Theorems100.cubic_eq_zero_iff` and
  `Theorems100.quartic_eq_zero_iff`, the roots of the general cubic over a field in which `2` and
  `3` are invertible and of the general quartic over a field in which `2` is invertible, with their
  depressed forms. 3.4 states factorizations instead, with the hypotheses each formula needs, and
  Ferrari's cubic through the roots.

## References

- G. Butler and J. McKay, *The transitive groups of degree up to eleven*, Comm. Algebra 11 (1983)
  863–911: the whole article is the list of transitive groups of degree at most eleven (1.3,
  1.4). Uncertified (paywalled): cited by its locator, not read; the counts used are those of
  Conway–Hulpke–McKay, Table 2.
- J. H. Conway, A. Hulpke and J. McKay, *On transitive permutation groups*, LMS J. Comput. Math. 1
  (1998) 1–8, `conway-hulpke-mckay`. Table 2, p. 7 (lines 282–285): the numbers of transitive and
  of primitive groups of each degree up to 31, in particular `1, 2, 5, 5, 16, 7, 50, 34, 45, 8`
  and `1, 2, 2, 5, 4, 7, 7, 11, 9, 8` in degrees 2 to 11.
- A. Hulpke, the TransGrp library for GAP, files `lib/trans.grp` and `data/trans8.grp` to
  `data/trans11.grp` at commit
  [`165fc21`](https://github.com/hulpke/transgrp/tree/165fc21ff497b24b7a5975582b331e6692ba04f1)
  (`transgrp`, `transgrp-11`): the generator input of 1.3. The file is an input; none of its
  classification assertions is used as a proof.
- [LMFDB, transitive group `6T6`](https://www.lmfdb.org/GaloisGroup/6T6): the same group, as a
  comparison for the Checks of 1.3.
- J. D. Dixon and B. Mortimer, *Permutation Groups*, GTM 163, Springer, 1996. Theorem 2.6A: the
  wreath embedding of an imprimitive group, consumed through the base roadmap's Layer 1.
- J. S. Milne, *Fields and Galois Theory*, v5.10 (2022), `milne-fields`. Theorem 5.34, p. 77 (line
  3409): in characteristic zero a polynomial is solvable in radicals iff its Galois group is
  solvable (3.1, 3.2, and Galois's theorem in characteristic `0` in 6.4). Also used, with the page
  numbers printed in the PDF ([jmilne.org][Milne FT], CC BY-NC-SA 4.0): Proposition 2.7, p. 29 (the
  bound `[L : K] ≤ n!`, 6.2); Proposition 5.27, p. 74 (cyclic extensions generated by a resolvent,
  5.2); Theorem 5.30 and Remark 5.32, pp. 75–76 (the Kummer correspondence for finite index and the
  pairing, 5.3–5.5); Theorem 5.38 and Corollary 5.39, pp. 79–80 (the fixed field of `Sₙ`, 6.3);
  Theorem 5.40 and footnote 6, pp. 80–81 (the general polynomial and the algebraic independence of
  the elementary symmetric polynomials, 6.4).
- D. S. Dummit, *Solving solvable quintics*, Math. Comp. 57 (1991) 387–401, `dummit-quintics`.
  §2, p. 388 (lines 45–74): the invariant `θ₁`, its stabilizer `F₂₀` and the conjugates
  `θ₂, …, θ₆`; equation (2′), p. 389 (lines 99–101): the sextic of `x⁵ + ax + b`; Theorem 1, p. 389
  (lines 102–105): an irreducible rational quintic is solvable by radicals iff the sextic has a
  rational root, and then the sextic is a linear factor times an irreducible quintic (3.3).
- R. Chapman, *Note on "Solving solvable quintics" by D. Dummit* (1992), on Dummit's author page,
  `chapman-quintics`, lines 16–30: the two factorizations of `θ₂ − θ₃` and `θ₄ − θ₅` and the
  argument that the sextic of an irreducible quintic has distinct roots (3.3).
- R. Perlis, *On the equation ζ_K(s) = ζ_K′(s)*, J. Number Theory 9 (1977) 342–360. Theorem 1:
  the fields are arithmetically equivalent iff the subgroups are almost conjugate (4.1, sufficient
  direction). Uncertified: cited by its locator, through Sutherland.
- A. V. Sutherland, *Stronger arithmetic equivalence*, Discrete Analysis 2021:23,
  arXiv:2104.01956, `sutherland-arith-equiv`. Introduction, p. 1 (lines 22–31): Gassmann's first
  nonisomorphic arithmetically equivalent fields and his group-theoretic criterion, and
  isomorphism of the fields iff conjugacy of the subgroups (4.2, 4.3); Proposition 2.6, p. 5
  (lines 195–201): equivalent forms of almost-conjugacy; Theorem 2.10, p. 7 (lines 252–256): equal
  zeta functions iff almost conjugate Galois groups, citing Perlis's Theorem 1 (4.1).
- J.-P. Escofier, *Galois Theory*, Graduate Texts in Mathematics 204, Springer, 2001. Used:
  Exercise 7.3(2), p. 114, and its solution, pp. 116–117; §10.5, p. 182; §10.6, pp. 183–184;
  §10.7, pp. 184–186; §10.8, pp. 186–188; §12.5.4, p. 211.
- S. Lang, *Algebra*, revised 3rd ed., Graduate Texts in Mathematics 211, Springer, 2002. Used:
  Chapter V, Theorem 3.1, p. 236; Chapter V, Exercise 8, p. 253; Chapter VI, §2, Example 4, p. 272;
  Theorem 6.2, p. 289; Theorem 8.1, pp. 294–295; Theorem 8.2, p. 295.
- M. Pohst and H. Zassenhaus, *Algorithmic Algebraic Number Theory*, Cambridge University Press,
  1989. Used: p. 130, with Example (9.43).
- V. V. Prasolov, *Polynomials*, Algorithms and Computation in Mathematics 11, Springer, 2004.
  Used: p. 218 (the remark on Frobenius's theorem).
- I. Stewart, *Galois Theory*, 4th ed., CRC Press, 2015. Used: §1.4, (1.3)–(1.8), pp. 25–27, and
  (1.11)–(1.12), pp. 28–29; Lemma 9.5 and Theorem 9.6, p. 131; Lemma 18.13 and Theorem 18.15,
  p. 210; Theorem 18.16, p. 211.

Open-access accounts (secondary sources, for readers without the books above; each was read in
the version named, and the headlines cite them beside the primary locators):
- K. Conrad, *Splitting fields*, expository note, [kconrad.math.uconn.edu][Conrad SF]. Used:
  Theorem 3.1, p. 3 (extension of an isomorphism `σ : K → K'` to splitting fields, 6.1).
- P. Stevenhagen and H. W. Lenstra, Jr., *Chebotarëv and his density theorem*, Math.
  Intelligencer 18 (1996), no. 2, 26–37; preprint version of 23 March 1995,
  [math.leidenuniv.nl][SL], whose page numbers are used. Used: §3, Theorem of Frobenius,
  p. 11 (the density of the primes with a given decomposition type of a monic separable
  `f ∈ ℤ[X]` is the proportion of the Galois group with that cycle pattern, 7.2).

The Cardano and Ferrari formulas of 3.4 and the Lagrange resolvents of 5.1 have no open account
cited here; 3.4 and the identities of 5.1 other than the inversion are proved in `Suggested.lean`.

[Milne FT]: https://www.jmilne.org/math/CourseNotes/FT.pdf
[Conrad SF]: https://kconrad.math.uconn.edu/blurbs/galoistheory/splittingfields.pdf
[SL]: https://www.math.leidenuniv.nl/~hwl/papers/cheb.pdf

[Galois groups of polynomials]: ../../Completed/PolynomialGaloisGroups/README.md
[ClassicalArithmeticCompletion]: ../ClassicalArithmeticCompletion/README.md
[Chebotarev]: ../../Completed/Chebotarev/README.md
[Number field arithmetic]: ../../Completed/NumberFieldArithmetic/README.md
[Inverse Galois]: ../InverseGaloisAndArithmeticFundamentalGroups/README.md
[Local Galois groups]: ../../Completed/LocalGaloisGroups/README.md
[Arithmetic dynamics]: ../ArithmeticDynamics/README.md
[Reflection invariant theory]: ../ReflectionInvariantTheory/README.md
[PolynomialsOverFiniteFields]: ../PolynomialsOverFiniteFields/README.md
[SymmetricPolynomialsAndBinaryForms]: ../SymmetricPolynomialsAndBinaryForms/README.md
[Multiquadratic]: ../../Completed/Multiquadratic/README.md
