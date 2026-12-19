# Roadmap: noncongruence subgroups of the modular group and their modular forms

**Summary.** Not every subgroup of finite index in the modular group is a congruence subgroup,
one containing the kernel Γ(N) of reduction modulo some N ≥ 1; in PSL₂(ℤ) = SL₂(ℤ)/{±1} the
smallest index of a noncongruence subgroup is 7. As PSL₂(ℤ) is a free product of cyclic groups
of orders two and three, a subgroup of index n amounts to a transitive action on n points with a
marked point, given by two permutations of orders dividing two and three. From these the roadmap
reads off the subgroup's invariants and whether it is congruence. It also treats modular forms on
such subgroups, as far as the noncongruence tables of the L-functions and modular forms database
(LMFDB) require.

The first main result is Millington's theorem: conjugacy classes of subgroups of index n
correspond to such pairs up to simultaneous conjugation. The cusps of a subgroup
Γ̄ are the cycles of the permutation of T: τ ↦ τ + 1, fixed points included, with their
lengths as widths. With c cusps and ε₂, ε₃ elliptic orbits of periods two and three,
counted by the fixed points of the two permutations, the genus g of the compact Riemann surface
X(Γ̄) satisfies 12g + 3ε₂ + 4ε₃ + 6c = 12 + n.

The second decides congruence by a finite computation involving the level N of Γ̄, the least
common multiple of the cusp widths. Hsu's theorem: Γ̄ is congruence (that is, its preimage ±Γ̄
in SL₂(ℤ) is) exactly when the permutations of T and `[[1,0],[1,1]]` satisfy one, three or seven
relations, according as N is odd, a power of two above 1, or neither. It rests on
Wohlfahrt's theorem, proved here also for subgroups Γ of SL₂(ℤ) without −1, which can be
noncongruence while ±Γ is congruence: a finite-index Γ is congruence exactly when it contains
Γ(M), for M the least positive integer with every conjugate of T^M in Γ. For instance, the class
of index 7 with cusp widths 4 and 3 is noncongruence: its level is 12, and congruence subgroups
of PSL₂(ℤ) of level 12 have index dividing 576, the order of SL₂(ℤ/12)/{±1}.

The third is the unbounded-denominators theorem of Calegari, Dimitrov and Tang: a modular form on
a finite-index subgroup of SL₂(ℤ) whose Fourier coefficients a_m at ∞ have bounded denominators
(some integer D ≠ 0 makes every D·a_m an integer) is modular for a congruence subgroup.
ModularFormsPartII proves it for weak forms; this roadmap transfers it to holomorphic forms and
proves the converse for congruence forms with coefficients in a number field.

The fourth is Scholl's theorem on the Atkin–Swinnerton-Dyer congruences. Suppose X(Γ̄) with
j/1728 has a model over ℚ in which the cusp ∞ is rational (odd weight needs more); let k ≥ 2
and d = dim S_k(Γ). For each p outside a finite set of primes there are integers
A_1(p), …, A_2d(p), coefficients of a polynomial with complex roots of absolute value
`p^((k−1)/2)`, such that for every f in an integral lattice of S_k(Γ) and every m ≥ 1 the sum
`Σ_i A_i(p) a_{m p^(d−i)}(f)`, with A_0(p) = 1, is divisible by `p^((k−1)(1+v_p(m)))`, in a
sense Layer 8 makes precise.

The roadmap builds on FuchsianOrbifolds for the hyperbolic geometry, and on BelyiMaps for
permutation triples, monodromy of covers of the thrice-punctured sphere and descent of Belyi
pairs. ModularForms proves the dimension formulas for congruence subgroups by an argument run
here at every finite index. ModularFormsPartII provides Wohlfahrt's theorem for the
preimages ±Γ̄.

Layer 0 identifies PSL₂(ℤ) with the triangle group of signature (3, 2, ∞). Layers 1 to 4 build
the dictionary, its invariants and levels, and the congruence tests, Hsu's also for subgroups
without −1.
Layer 5 develops Kulkarni's Farey symbols, describing fundamental polygons whose side
pairings generate a given subgroup. In Layer 6, j/1728 makes X(Γ̄) a cover of the
projective line unramified outside 0, 1 and ∞, with the monodromy of the mirror subgroup. Layer 7
treats cusp expansions, dimensions and algebraic coefficients, and proves Berger's theorem: at
primes not dividing the strict level, Hecke operators factor through the trace to the smallest
congruence subgroup containing Γ. Layer 8 treats denominators and Scholl's congruences; Layer 9
matches invariants with LMFDB columns.

## Conventions

- **Matrices and generators.** `S := !![0, −1; 1, 0]` and `T := !![1, 1; 0, 1]` are Mathlib's
  `ModularGroup.S` and `ModularGroup.T`. This roadmap names R := S * T = !![0, −1; 1, 1]
  (order six in `SL₂(ℤ)`, `R³ = −1`; it fixes `ρ = e^{2πi/3}`) and
  `U := S * T⁻¹ = !![0, −1; 1, −1]` (order three in `SL₂(ℤ)`, `U³ = 1`; it fixes `e^{πi/3}`).
  Bars denote images in `PSL₂(ℤ)`: `S̄² = 1`, R̄³ = Ū³ = 1, and Ū = S̄ R̄⁻¹ S̄⁻¹. Other
  sources use `TS`, `(TS)⁻¹` or `(ST)⁻¹` as the order-three generator; each is conjugate in
  `PSL₂(ℤ)` to R̄ or to R̄⁻¹, and Layer 1 records the translation.
- **The triangle group.** `PSL₂(ℤ)` is identified with Tau Ceti's
  `TriangleGroup 3 2 0 = ⟨x, y, z | x³, y², z⁰, z·y·x⟩` by `x ↦ Ū`, `y ↦ S̄`, `z ↦ T̄`
  (`Suggested.lean`: `modularHom`, `modularHom_bijective`). The parameter order `(3, 2, ∞)` rather
  than `(2, 3, ∞)` is forced by the Belyi convention below: the branch point `0` of
  `j/1728` carries the order-three stabilizer. `TriangleGroup 2 3 0` is reached through
  Tau Ceti's `rotate` whenever a source needs it.
- **Cosets and the action.** For `Γ̄ ≤ PSL₂(ℤ)` the coset space is Mathlib's
  `PSL(2, ℤ) ⧸ Γ̄` of **left** cosets `g Γ̄` with the left-multiplication action
  `h • (g Γ̄) = (h g) Γ̄`, and a **numbering** is an equivalence
  `e : PSL(2, ℤ) ⧸ Γ̄ ≃ Fin n`. The permutation of `h ∈ PSL₂(ℤ)` is
  `e.permutationRepresentation h : Equiv.Perm (Fin n)` (Tau Ceti's
  `Equiv.permutationRepresentation`), a group homomorphism, so permutations compose as
  functions: `(στ)(i) = σ(τ(i))`. The **base point** is `e ⟦1⟧`, and `Γ̄` is its stabilizer.
  Sources that act on right cosets `Γ̄ g` on the right produce the same permutations read in
  the opposite composition order; the translation is the anti-automorphism `g ↦ g⁻¹`, which
  fixes every invariant of Layer 2.
- **The modular triple.** `modularTriple Γ̄ e : TauCeti.PermutationTriple n` is
  `(σ0, σ1, σinf) := (ρ Ū, ρ S̄, ρ T̄)` with `ρ := e.permutationRepresentation`. It satisfies
  Tau Ceti's relation `σinf * σ1 * σ0 = 1` because `T̄ S̄ Ū = T̄ S̄ S̄ T̄⁻¹ = 1`, and
  `σ0³ = σ1² = 1`. The names `permS := ρ S̄ = σ1`, `permT := ρ T̄ = σinf` and
  permR := ρ R̄ = σ1⁻¹ σ0⁻¹ σ1 = permS * permT are the LMFDB's, but its rows (the
  Berghaus–Monien–Radchenko database) are written in the **opposite** convention: right cosets
  `Γ̄ g`, the right action, permutations composed left to right. Read as elements of
  `Equiv.Perm`, a row satisfies permR = permT * permS, not `permS * permT` (their entry
  `15_1_2_1_0_2_a` has `σ_T = σ_R ∘ σ_S ≠ σ_S ∘ σ_R`). A row enters the library through
  `equivOppositeConvention` (1.1): under the numbering of left cosets induced from the row's
  numbering of right cosets by `g Γ̄ ↦ Γ̄ g⁻¹`, the modular triple is
  `(σ0, σ1, σinf) = (permS * permT, permS, permT⁻¹)`, and ρ R̄ = permR⁻¹.
- **Cusp widths are cycle lengths of `σinf`, fixed points included.** A fixed point of
  `σinf` is a cusp of width `1`. The multiset `cuspWidths` therefore has sum `n` and
  cardinality the number of cusps; Mathlib's `Equiv.Perm.cycleType` omits fixed points and is
  never used as the width multiset without the correction `n − cycleType.sum` of width-one
  cusps. The number of cusps is Tau Ceti's `orbitCount σinf`.
- **Elliptic points.** `ε₂ := #Fix(σ1)` and `ε₃ := #Fix(σ0)`, the numbers of fixed points
  of `ρ S̄` and `ρ Ū`. These count `Γ̄`-orbits of elliptic points of `ℍ` of periods `2` and
  `3`, and are the `nu2`, `nu3` of the literature and the `n_e2`, `n_e3` of the LMFDB.
- **Genus** is Tau Ceti's `PermutationTriple.genus` of the modular triple, defined from the
  Euler characteristic `χ = orbitCount σ0 + orbitCount σ1 + orbitCount σinf − n` by
  `χ = 2 − 2g`. That this is the genus of the compact Riemann surface `X(Γ̄)` is a theorem of
  Layer 2, not a definition.
- **Finite reduction.** For N ≥ 1 write Q_N = SL₂(ℤ/N)/⟨−I⟩, the quotient by the
  image of the two integral scalar matrices. It need not be Mathlib's quotient by
  the full center: at N = 8 the two orders are 192 and 96, respectively.
- **The general level** `N(Γ̄) := orderOf σinf`, equal to the least common multiple of the
  cusp widths (Layer 3). For `Γ ≤ SL₂(ℤ)` the **strict level** `N_s(Γ)` is the least common
  multiple of the strict widths, the least `h > 0` with `σ T^h σ⁻¹ ∈ Γ` at the cusp `σ∞`;
  `N_s(Γ) ∈ {N(Γ̄), 2 N(Γ̄)}`, and the two agree when `−1 ∈ Γ`.
- **Congruence** is Mathlib's `IsCongruenceSubgroup` on `Subgroup SL(2, ℤ)`. For
  `Γ̄ ≤ PSL₂(ℤ)` the statement "`Γ̄` is a congruence subgroup" means
  `IsCongruenceSubgroup (±Γ̄)` where `±Γ̄ := Γ̄.comap (QuotientGroup.mk' _)` is `lift Γ̄` in
  `Suggested.lean`. A subgroup `Γ ≤ SL₂(ℤ)` with `−1 ∉ Γ` may fail to be congruence while
  `±Γ` is congruence; the two notions are never conflated.
- **Hsu's generators.** Hsu's test is stated in terms of `L := T` and `R_H := !![1, 0; 1, 1]`,
  and `R_H = S⁻¹ T⁻¹ S`, so that `ρ L̄ = σinf` and ρ R̄_H = ρ(Ū S̄) = σ0 * σ1. The names
  `L`, `R_H` are reserved for this layer; R without subscript is `S T`.
- **Farey symbols** are written as increasing sequences of reduced fractions with the two
  ends `−∞ = (−1)/0` and `∞ = 1/0`, consecutive terms unimodular, and side labels `even`,
  `odd` or a free label occurring exactly twice, with the nondegeneracy condition of §5.1; the generator attached to a side is the
  explicit matrix of Layer 5, and the polygon lies **above** the broken boundary.
- **Modular forms** on `Γ ≤ SL₂(ℤ)` are Mathlib's `ModularForm (Γ.map (mapGL ℝ)) k` and
  `CuspForm (Γ.map (mapGL ℝ)) k`, with the slash action and all conventions of the modular
  forms roadmap. The **expansion at `∞`** of `f` is `qExpansion w f` with
  `w := (Γ.map (mapGL ℝ)).strictWidthInfty`, the strict width (so an irregular cusp in odd
  weight expands in `q^{1/2w}` with only odd exponents, exactly as in ModularForms Layer 1),
  and the expansion at a cusp `c = σ∞`, `σ ∈ SL₂(ℤ)`, is the expansion at `∞` of
  `f ∣[k] σ`, a form on `σ⁻¹ Γ σ`. "Fourier coefficients of `f`" without qualification means
  the coefficients `a_m(f)` of `qExpansion w f` at `∞`.
- **Bounded denominators** means: there is `D ∈ ℕ`, `D ≠ 0`, with `D · a_m(f) ∈ ℤ` for all
  `m`. It is stated inline as that hypothesis, never as a named predicate.
- **The Belyi map** of `Γ̄` is `J := j/1728 : X(Γ̄) → ℙ¹`, unramified outside `{0, 1, ∞}`, with
  `j` the normalized level-one invariant of ModularForms (`j(ρ) = 0`, `j(i) = 1728`), so that
  its monodromy triple in the Belyi maps roadmap's ordering `(σ0 over 0, σ1 over 1, σinf
  over ∞)` is the mirror `(σ1 σ0⁻¹ σ1⁻¹, σ1, σinf⁻¹)` of the modular triple.
  The fibre identification is `g Γ̄ ↦ Γ̄ g⁻¹τ₀`. A positive loop at infinity in the
  coordinate `1/J = 1728q + O(q²)` lifts to `τ ↦ τ + 1`, so acts by `T̄⁻¹` on left
  cosets. With the compatible basepoint paths of §6.2 the other components act by
  R̄ and S̄, of orders three and two (BelyiMaps §5.8; §1.1's mirror formula).
- **Permutations in prose** are written in cycle notation on `{1, …, n}`; the worked examples
  number the cosets so that the base coset is point `1` unless stated otherwise.

## Layer 0: the modular group as a triangle group

### 0.1 The pinned generators

Define R := S * T and `U := S * T⁻¹` in `SL(2, ℤ)`, and prove by computation (`decide`
works on `SL(2, ℤ)` equalities, as Mathlib's `S_inv` shows): `S ^ 2 = -1`, `S ^ 4 = 1`,
R ^ 3 = -1, R ^ 6 = 1, `U ^ 3 = 1`, S * R⁻¹ * S⁻¹ = -U, T = S⁻¹ * R = -S * R,
`T⁻¹ = S⁻¹ * U`, R * U⁻¹ = S * T ^ 2 * S⁻¹, so that each of S, T, R, U is expressed in the
others with its sign recorded. Prove `-1 ∈ Subgroup.center SL(2, ℤ)`
and that the center is exactly `{1, -1}` (`Matrix.SpecialLinearGroup.mem_center_iff`;
`Nat.card (Subgroup.center SL(2, ℤ)) = 2`). Define the images S̄, T̄, R̄, Ū : PSL(2, ℤ) through
`toPSL := QuotientGroup.mk' (Subgroup.center SL(2, ℤ))` and prove `S̄ ^ 2 = 1`, R̄ ^ 3 = 1,
`Ū ^ 3 = 1`, `T̄ * S̄ * Ū = 1`, R̄ = S̄ * T̄, Ū = S̄ * R̄⁻¹ * S̄⁻¹, and that `S̄, T̄` generate
`PSL(2, ℤ)` (image of `SL2Z_generators`). Prove `orderOf S̄ = 2`, orderOf R̄ = 3,
`orderOf T̄ = 0`.

*Needs:* Mathlib only.

The projection and the three projective generators are `toPSL`, `Sbar`, `Tbar` and `Ubar`; the integral order-three generator is `U`.

**Checks.**

- S² = −I, U³ = I and TSU = −I; after projection these are all identity relations.
- R³ = −I while U³ = I, distinguishing the two integral lifts of order-three projective generators.
- T² = [[1,2],[0,1]] differs from I in PSL₂(ℤ); no finite-order relation is imposed on the cusp generator.

### 0.2 The homomorphism from the triangle group

`modularHom : TriangleGroup 3 2 0 →* PSL(2, ℤ)` is Tau Ceti's `TriangleGroup.lift Ū S̄ T̄`
with the four relations of 0.1 (`z ^ 0 = 1` is trivial). Prove `modularHom x = Ū`,
`modularHom y = S̄`, `modularHom z = T̄`, and surjectivity from the generation statement of
0.1 together with `TriangleGroup.range_eq_closure`.

*Needs:* 0.1; Tau Ceti `TriangleGroup.lift`, `range_eq_closure`.

**Checks.**

- The images of x, y, z have projective orders 3, 2, ∞ respectively.
- The reversed product TSU projects from −I to 1; the integral product is not I.
- The trivial homomorphism sends T to 1, whereas this map sends it to the nonidentity translation T̄.

### 0.3 Injectivity: `PSL₂(ℤ) = ℤ/2 ∗ ℤ/3`

Prove `Function.Injective modularHom`, hence an isomorphism TriangleGroup 3 2 0 ≃* PSL(2, ℤ)
by `MulEquiv.ofBijective`. The route is the ping-pong lemma on the action of `PSL₂(ℤ)` on
`ℙ¹(ℚ) = OnePoint ℚ`, in Alperin's form: with `X₊ := {q > 0}` and `X₋ := {q < 0}`, `S̄`
maps `X₋` into `X₊`, while R̄ and R̄² both map `X₊` into `X₋` (for `q > 0`,
R̄ • q = −1/(q + 1) ∈ (−1, 0) and R̄² • q = −1 − 1/q < −1). The two disjoint nonempty sets
and the two cyclic subgroups `⟨S̄⟩ ≅ ℤ/2`, ⟨R̄⟩ ≅ ℤ/3 satisfy the hypotheses of Mathlib's
`Monoid.CoprodI.lift_injective_of_ping_pong` (its cardinality hypothesis is met by `|ℤ/3| = 3`),
which gives that
`Monoid.CoprodI (fun i : Fin 2 ↦ [Multiplicative (ZMod 2), Multiplicative (ZMod 3)] i) →* PSL(2, ℤ)`
is injective; compose with the isomorphism of the free product with the two-generator
presentation `⟨x, y | x³, y²⟩`, which is `TriangleGroup 3 2 0` by Tau Ceti's
`equivTwoGenerator` (the relator `(y·x)⁰` is trivial). The exact ping-pong sets must be
checked by computation on `OnePoint ℚ`: `S̄ • q = -1/q`, R̄ • q = -1/(q+1),
R̄² • q = -(q+1)/q. A reduced-word argument in the style of Serre, *Trees*, I.4.2, is an
acceptable alternative; the statement is the same.

Corollaries, each a named theorem: `PSL(2, ℤ) ≃* Monoid.CoprodI` of `ℤ/2` and `ℤ/3`; every
element of finite order in `PSL(2, ℤ)` is conjugate to `1`, `S̄`, R̄ or R̄² (torsion in a
free product); every torsion-free subgroup of finite index is free, of rank `1 + n/6` where
`n` is its index (not needed below but the standard companion statement, and the
`n ≡ 0 (mod 6)` constraint it carries); and the abelianization `PSL(2, ℤ)ᵃᵇ ≃+ ZMod 6`.

*Needs:* 0.2; Mathlib `Monoid.CoprodI.lift_injective_of_ping_pong`; Tau Ceti
`equivTwoGenerator`; FreeGroupsAndLimitGroups §4.11 (Kurosh). *Source:* Serre, *Trees*, Chapter I, §4.2; Alperin 1993.

The freeness headline is `exists_freeGroupBasis_of_torsionFree`.

### 0.4 Lifts and the projective index

For `Γ̄ : Subgroup PSL(2, ℤ)` define `lift Γ̄ := Γ̄.comap toPSL` (the group written `±Γ̄`) and
prove: `-1 ∈ lift Γ̄`; `(lift Γ̄).map toPSL = Γ̄`; `(lift Γ̄).index = Γ̄.index`
(`Subgroup.index_comap_of_surjective`); `lift` is an order embedding from subgroups of
`PSL(2, ℤ)` onto the subgroups of `SL(2, ℤ)` containing `-1`, with inverse `map toPSL`;
`lift` commutes with conjugation. For `Γ : Subgroup SL(2, ℤ)` define
psl2Index Γ := (Γ.map toPSL).index and prove psl2Index Γ = Γ.index if `-1 ∈ Γ`
(`Subgroup.index_map_eq`) and 2 * psl2Index Γ = Γ.index otherwise (`Γ ⊔ center` has index
`2` over `Γ`). `Γ.FiniteIndex ↔ (Γ.map toPSL).FiniteIndex`. The LMFDB's `psl2z_index` is
psl2Index.

*Needs:* 0.1; Mathlib index API.

**Checks.**

- The lift of the full projective group is SL₂(ℤ), with both indices 1.
- The lift of the trivial projective group is {±I}, not {I}; both I and −I project to 1.
- Γ(3) excludes −I: its integral index is 24 and its projective index is 12; adjoining −I gives integral index 12.

### Examples

The projective image of Γ(2) is torsion-free of index 6 and free rank 2. Its lift contains −I; Γ(3) has integral index 24 and projective index 12.

### Dependencies

Mathlib matrix groups; Tau Ceti TriangleGroup; FreeGroupsAndLimitGroups §4.11 for the Kurosh proof route.

## Layer 1: the coset dictionary

### 1.1 The modular triple

For `Γ̄ : Subgroup PSL(2, ℤ)` with `[Γ̄.FiniteIndex]` and a numbering
`e : PSL(2, ℤ) ⧸ Γ̄ ≃ Fin n`, define `modularTriple Γ̄ e : PermutationTriple n` as in the
conventions, with `ρ := e.permutationRepresentation`. Prove `σ0 ^ 3 = 1`, `σ1 ^ 2 = 1`,
`σinf = ρ T̄`, the three LMFDB permutations `permS := ρ S̄ = σ1`, `permT := ρ T̄ = σinf`,
permR := ρ R̄ with the identities permR = permS * permT (since R̄ = S̄ T̄) and
permR = permS⁻¹ * σ0⁻¹ * permS (since R̄ = S̄⁻¹ Ū⁻¹ S̄), `n = Γ̄.index`
(`Subgroup.index_eq_card` and `Fintype.card_fin`), and `n ≠ 0`.

- *Comparison with `cosetTriple`.* Through the isomorphism of §0.3,
  `modularTriple Γ̄ e = TriangleGroup.cosetTriple (Γ̄.comap modularHom) e'` for the numbering
  `e'` of `TriangleGroup 3 2 0 ⧸ Γ̄.comap modularHom` obtained from `e` through the coset
  coset bijection along that isomorphism (`Γ̄` need not be normal); in particular `modularTriple` is connected
  (`isConnected_cosetTriple`), its base point `e ⟦1⟧` has stabilizer `Γ̄` under
  `toPerm` (`comap_stabilizer_toPerm_cosetTriple`), and the kernel of `ρ` is `Γ̄.normalCore`
  (`ker_toPerm_cosetTriple`, Mathlib `normalCore_eq_ker`).
- *Independence of the numbering.* `(modularTriple Γ̄ e).Equivalent (modularTriple Γ̄ e')`
  for any two numberings (`equivalent_cosetTriple`), so modularIsoClass Γ̄ : IsoClass n is
  well defined.
- *Monodromy group.* `(modularTriple Γ̄ e).monodromyGroup = ρ.range ≅ PSL(2, ℤ) ⧸ Γ̄.normalCore`
  (first isomorphism theorem), of order `[PSL₂(ℤ) : core(Γ̄)]`; it is the LMFDB's
  `monodromy_group`. `Γ̄` is normal iff the monodromy group has order `n` iff the triple is
  regular in the sense of the Belyi maps roadmap's 4.6.
- *The opposite conventions.* Under the bijection `g Γ̄ ↦ Γ̄ g⁻¹` from left to right cosets,
  the right action of `h` on right cosets corresponds to the left action of `h⁻¹`, so the
  permutations a source reading right cosets `Γ̄ g` with the right action attaches to
  `S̄, Ū, T̄` are componentwise the inverses of `σ1, σ0, σinf` (transported along that
  bijection), composed in the opposite order; this is Tau Ceti's `equivOppositeConvention`,
  and it is the translation an LMFDB row goes through: the row (permS, permR, permT) gives
  `(permS * permT, permS, permT⁻¹)` (Conventions).
  The triple of the mirror `J Γ̄ J⁻¹`, `J = diag(1, −1) ∈ GL₂(ℤ)`, is equivalent to
  `(σ1 σ0⁻¹ σ1⁻¹, σ1, σinf⁻¹)`, because `J⁻¹ S J = S⁻¹`, `J⁻¹ T J = T⁻¹` and
  J⁻¹ U J = -R. Both are proved as equalities of triples after the stated relabeling,
  since every source uses one of them.

*Needs:* Layer 0; Tau Ceti `cosetTriple` and its theorems; `Equiv.permutationRepresentation`.

The action homomorphism is `ρ`; its specializations are `modularTriple`, `permS` and `permT`.

**Checks.**

- On the full group the triple is (1,1,1), with one marked coset.
- On Γ₀(2), with the numbering in the worked examples, σ₁ = (1 2), σ₀ = (1 3 2), σ∞ = (1 3), and σ∞σ₁σ₀ = 1.
- The normal index-3 subgroup has σ₁ = 1 and σ∞ a 3-cycle; thus the monodromy group has order 3 = index, whereas Γ₀(2) has monodromy order 6 > 3.

### 1.2 Millington's theorem

- **Conjugacy.** For finite-index `Γ̄, Γ̄'` with numberings `e, e'` of the same degree `n`,
  `(modularTriple Γ̄ e).Equivalent (modularTriple Γ̄' e') ↔ ∃ g : ConjAct PSL(2, ℤ), g • Γ̄ = Γ̄'`.
  Forward: an equivalence `τ` conjugates `ρ` to `ρ'`; the stabilizer of `τ (e ⟦1⟧)` under
  `ρ'` is `Γ̄`, and point stabilizers of a transitive action are conjugate
  (`MulAction.stabilizer_smul_eq_stabilizer_map_conj`). Backward: conjugation by `g` carries
  cosets to cosets and gives a relabeling.
- **Surjectivity.** Every connected `t : PermutationTriple n` with `t.σ0 ^ 3 = 1` and
  `t.σ1 ^ 2 = 1` is equivalent to `modularTriple Γ̄ e` for `Γ̄` the stabilizer of a point under
  `toPerm t` transported along the isomorphism of §0.3 (`equivalent_cosetTriple_of_comap_stabilizer_eq`),
  and `Γ̄.index = n`.
- **The bijection.** Conjugacy classes of subgroups of index `n` in `PSL(2, ℤ)` biject with
  isomorphism classes of connected triples of degree `n` with `σ0 ^ 3 = σ1 ^ 2 = 1`; stated as
  an `Equiv` between the quotient of `{Γ̄ // Γ̄.index = n}` by conjugacy and the subtype of
  `IsoClass n` cut out by the (class-invariant) order conditions.
- **Subgroups, not classes.** The finer statement: subgroups of index `n` biject with
  connected triples of degree `n` with the order conditions **and a marked point**, modulo
  relabelings fixing the marked point, i.e. with transitive `PSL₂(ℤ)`-sets of size `n` with a
  marked point. Record the count: the number of subgroups of index `n` is
  `Σ_{classes} n / #Aut`, with `#Aut` the automorphism group of the triple, which is the
  normalizer quotient `N(Γ̄)/Γ̄`.

*Needs:* 1.1; Mathlib stabilizer-conjugacy lemmas. *Source:* Millington 1969, Theorem 2, pp.351–357; Kurth–Long, arXiv:0710.1835v1, §4.

The headline signatures are `millington`, `exists_modularTriple_equivalent` and `card_subgroups_of_class`.

### 1.3 Finiteness at fixed index

Prove that the conjugacy classes of index n subgroups form a finite set, by the
bijection of §1.2 with a subset of the finite permutation triples. This is a
classification statement; the following small counts are Checks:

```text
index n                    1  2  3  4  5  6  7  8
conjugacy classes          1  1  2  2  1  8  6  7
of which noncongruence     0  0  0  0  0  0  4  2
```

The first row checks the finite-action classification; the second checks Layer 4. The complete lists for `n ≤ 7` are stated, each class by a
representative pair (permS, permR) and its invariant vector `(ε₂, ε₃, cusp widths, g)`,
as in the worked examples.

*Needs:* 1.2; finiteness of permutations of a finite set.

### Examples

The degrees 1, 2 and 3 have respectively 1, 1 and 2 conjugacy classes. The marked-point count weights each class by n divided by its automorphism order.

### Dependencies

Layer 0; Tau Ceti permutation representations and connected permutation triples.

## Layer 2: the invariants read from the permutations

Throughout, `Γ̄`, `e`, `n`, `(σ0, σ1, σinf)` are as in 1.1 and `Γ_ℝ := (lift Γ̄).map (mapGL ℝ)`
is the arithmetic subgroup of `GL(2, ℝ)` carrying the analytic statements.

### 2.1 Cusp widths and the number of cusps

Define `cuspWidths Γ̄ e : Multiset ℕ := σinf.fullCycleType`
and `cuspCount Γ̄ e := orbitCount σinf`. The generic sum and positivity laws are
`Equiv.Perm.sum_fullCycleType` and `Equiv.Perm.pos_of_mem_fullCycleType`; the card
is the orbit count. Prove the geometric identifications below; both specializations are
independent of `e` and invariant under conjugation of `Γ̄`, and `cuspWidths` is determined by
the isomorphism class of the modular triple.

- **The width at `∞`.** The length of the cycle of `σinf` through the base point is
  `Subgroup.integerCuspWidth Γ_ℝ`, which equals `Γ_ℝ.strictWidthInfty = Γ_ℝ.widthInfty` (the
  group contains `-1`): the coset `T̄^j Γ̄` equals `Γ̄` iff `T^j ∈ lift Γ̄` iff
  `integerCuspWidth ∣ j` (`T_pow_mem_iff`).
- **The width at a cusp.** For `σ ∈ SL(2, ℤ)` the length of the cycle of `σinf` through
  the coset `e ⟦σ̄⁻¹ Γ̄⟧` equals the integer width at `∞`
  of the conjugate `(σ⁻¹ (lift Γ̄) σ).map (mapGL ℝ)`, which is the width of the cusp `σ∞` of
  `Γ̄` in the sense of Fuchsian orbifolds' `CuspDatum.width` for the cusp datum of the image
  of `Γ̄` in `PSL(2, ℝ)` at `σ∞` whose scaling is the projective image of σ⁻¹. The cycle of a coset `g Γ̄` under `σinf` corresponds to the
  double coset `Γ̄ g⁻¹ ⟨T̄⟩`: the map from cycles of `σinf` to `Γ̄\PSL₂(ℤ)/⟨T̄⟩` is a bijection
  carrying cycle length to the number of right cosets in the double coset.
- **Cusps are cusp orbits.** `cuspCount Γ̄ e = Nat.card (CuspOrbits Γ_ℝ)`: Mathlib's
  `cosetToCuspOrbit` is the surjection `SL(2, ℤ) ⧸ Γ_ℝ.comap (mapGL ℝ) → CuspOrbits Γ_ℝ`,
  `⟦g⟧ ↦ [g⁻¹ • ∞]`, and two cosets have the same image iff they differ by left
  multiplication by `±T^j`, i.e. lie in the same cycle of `σinf`. The
  same count equals `Nat.card (CuspOrbit Γ_ℙ)` for the image `Γ_ℙ` of `Γ̄` in `PSL(2, ℝ)`,
  through Fuchsian orbifolds' `CuspOrbit` and the theorem that the cusp points of a
  finite-index subgroup of `PSL₂(ℤ)` are exactly `ℙ¹(ℚ)` (`isCusp_iff_isCusp_SL2Z`,
  `isCusp_SL2Z_iff`, and `isCuspPoint_iff_of_isFiniteRelIndex`).
- **Width ratios.** For `Γ̄' ≤ Γ̄` of finite index and a cusp `c`, using the same scaling
  for both cusp data, the width of `c` for `Γ̄'`
  is the width for `Γ̄` times the ramification index of `X(Γ̄') → X(Γ̄)` over `c`, the
  Fuchsian roadmap's `exists_width_eq_nat_mul`; in permutation terms, the cycles of `σinf'`
  over a cycle of `σinf` have lengths that are multiples of it, summing to its length times
  the fibre size.

*Needs:* 1.1; Mathlib `CuspOrbits`; Tau Ceti `integerCuspWidth`, Fuchsian cusp data.
*Source:* Diamond–Shurman §3.8; Shimura §1.6.

The geometric signatures are `period_permT_coset` and `cuspCount_eq_card_cuspOrbits`.

**Checks.**

- A transposition on three points has full cycle partition {2,1}, sum 3 and cusp count 2.
- The identity on three points gives {1,1,1}, sum 3 and cusp count 3, rather than the empty cycle type.
- For the full group with integral scaling 1 the width and cycle length are 1; scaling by diag(2,1/2) gives width 4 = 4·1. Such a datum cannot enter the unscaled equality.

### 2.2 Elliptic points

Define `ellipticTwo Γ̄ e := #{i | σ1 i = i}` and `ellipticThree Γ̄ e := #{i | σ0 i = i}`. Prove
independence of `e`, conjugation invariance, and the congruences `ellipticTwo ≡ n (mod 2)`,
`ellipticThree ≡ n (mod 3)` (the non-fixed points of an involution pair up; those of an
element of order three come in threes).

- **Elliptic orbits.** The `Γ̄`-orbits of points of `ℍ` with nontrivial stabilizer in the
  image of `Γ̄` in `PSL(2, ℝ)` are in bijection with the fixed points of `σ1` (period `2`,
  orbit of a `PSL₂(ℤ)`-translate of `i`) and of `σ0` (period `3`, orbit of a translate of
  `e^{πi/3}`, equivalently of `ρ`): the coset `g Γ̄` is fixed by `σ1` iff `g⁻¹ S̄ g ∈ Γ̄` iff
  `g⁻¹ i` has stabilizer of order `2` in `Γ̄`. This uses 0.3's classification of torsion
  (every element of order `2` is conjugate to `S̄`, every element of order `3` to R̄ or R̄⁻¹)
  and Fuchsian orbifolds' stabilizer theory (`Fuchsian.Stabilizer`, `Elliptic.Basic`).
- **Comparison at congruence level.** For `Γ̄ = Γ̄₀(N)` prove here the formulas
  `ε₂ = ∏_{p | N} (1 + (−1/p))` (`0` if `4 ∣ N`) and `ε₃ = ∏_{p | N} (1 + (−3/p))` (`0` if
  `9 ∣ N`) of Diamond–Shurman Corollary 3.7.2, with that corollary's conventions
  `(−1/2) := 0`, `(−3/2) := −1` and `(−3/3) := 0` for the symbols at `2` and `3`, by
  counting the fixed points of `σ1` and `σ0` on `ℙ¹(ℤ/N)` (2.5) one prime power at a time
  through the Chinese remainder theorem. Tau Ceti has no elliptic-point count for `Γ₀(N)`.

*Needs:* 1.1, 0.3; Fuchsian orbifolds Layers 0–1. *Source:* Diamond–Shurman §3.7,
Corollary 3.7.2.

**Checks.**

- The full group has ε₂ = ε₃ = 1.
- The Γ₀(2) action on three points has ε₂ = 1 and ε₃ = 0, with 1 ≡ 3 mod 2 and 0 ≡ 3 mod 3.
- Γ(2) has ε₂ = ε₃ = 0 at index 6; omitting torsion-freeness would incorrectly give the full-group counts.

### 2.3 The genus

`genus Γ̄ e := (modularTriple Γ̄ e).genus`, Tau Ceti's genus of the triple. Prove the integral
form of the genus formula

```text
12 · genus + 3 · ellipticTwo + 4 · ellipticThree + 6 · cuspCount = 12 + n ,
```

from `eulerChar = orbitCount σ0 + orbitCount σ1 + orbitCount σinf − n` with
`orbitCount σ1 = ε₂ + (n − ε₂)/2` and `orbitCount σ0 = ε₃ + (n − ε₃)/3`, so that
`6χ = 3ε₂ + 4ε₃ + 6ε∞ − n`, and `χ = 2 − 2g`. This is Diamond–Shurman Theorem 3.1.1 read
combinatorially. Then the **comparison theorem**: `genus Γ̄ e` equals the topological genus
`RiemannSurface.genus` (FuchsianOrbifolds 5.1) of the compact Riemann surface
`CompactifiedQuotient Γ_ℙ`, by the Fuchsian Riemann–Hurwitz formula (FuchsianOrbifolds 5.3,
5.5–5.6) for the degree-`n` map `X(Γ̄) → X(1)`, with its local multiplicities identified
with the cusp widths of 2.1 and the elliptic counts of 2.2, and `X(1) ≃ ℙ¹` of genus `0`
(FuchsianOrbifolds 6.4); the result is `1 + n/12 − ε₂/4 − ε₃/3 − ε∞/2`, the computation
ModularForms Layer 10B(vi) makes for congruence subgroups. Corollaries: (i) `genus` is an
isomorphism invariant of the triple (Tau Ceti's `PermutationTriple.genus_eq_of_equivalent`) and a conjugacy invariant of
`Γ̄`; (ii) for torsion-free `Γ̄` (`ε₂ = ε₃ = 0`), `n = 6(2g − 2 + ε∞)`, so `6 ∣ n`; (iii)
`genus = 0` iff `3ε₂ + 4ε₃ + 6ε∞ = 12 + n`, and `genus ≥ 1` forces `n ≥ 6` (the index-`6`
commutator subgroup is the first genus-one class, 1.3).

*Needs:* 2.1, 2.2; Tau Ceti `PermutationTriple.eulerChar`, `PermutationTriple.genus`;
FuchsianOrbifolds Layers 4–6. *Source:* Diamond–Shurman Theorem 3.1.1; Shimura Proposition 1.40.

The integral identity is `genus_formula`.

**Checks.**

- The full group gives 0 + 3 + 4 + 6 = 13 = 12 + 1 and genus 0.
- Γ₀(11) gives 12 + 0 + 0 + 12 = 24 = 12 + 12 and genus 1.
- Γ(2) gives 0 + 0 + 0 + 18 = 18 = 12 + 6 and genus 0; replacing the cusp count by the number of nontrivial cycles fails on Γ₀(2).

### 2.4 The invariant vector and the mirror

Define invariants Γ̄ e := (n, genus, ellipticTwo, ellipticThree, cuspWidths) and prove it is
a conjugacy invariant and is unchanged by the mirror `Γ̄ ↦ J Γ̄ J⁻¹` and by the opposite coset
convention. It does not determine the conjugacy class: the two index-`7` classes with cusp
widths `{6, 1}` (worked examples) have the same vector and are mirror images; and the four
index-`8` classes with vector `(8, 0, 2, 2, {8})` split as two congruence and two
noncongruence classes. Both statements are worked Checks.

*Needs:* 2.1–2.3, 1.3.

**Checks.**

- The full-group vector is (1,0,1,1,{1}).
- Γ₀(11) has vector (12,1,0,0,{11,1}); summing widths recovers 12.
- The mirror pair of index 7 with widths {6,1} has identical vector (7,0,1,1,{6,1}) but distinct conjugacy classes.

### 2.5 Congruence subgroups as permutation data

For `N ≠ 0`, `PSL₂(ℤ)` acts on `ℙ¹(ℤ/N)` (pairs `(x : y)` with `gcd(x, y, N) = 1` modulo
units) through reduction, and the stabilizer of `(1 : 0)` is `Γ̄₀(N)`; so
`modularTriple Γ̄₀(N)` is the triple of that action under a numbering of `ℙ¹(ℤ/N)`, with
`σinf = (x : y) ↦ (x + y : y)`, `σ1 = (x : y) ↦ (−y : x)`, `σ0 = (x : y) ↦ (−y : x − y)`.
Prove it, and derive from it: `[PSL₂(ℤ) : Γ̄₀(N)] = [SL₂(ℤ) : Γ₀(N)] = N ∏_{p ∣ N} (1 + 1/p)`
(the first equality by 0.4, since `−1 ∈ Γ₀(N)`; the prime-power case `pᵏ⁻¹(p + 1)` is
Tau Ceti's `CongruenceSubgroup.Gamma0_prime_index` and
`CongruenceSubgroup.Gamma0_prime_power_index`, and the composite case is a target here:
`ℙ¹(ℤ/N)` is the product of the `ℙ¹(ℤ/pᵏ)` over `pᵏ ∥ N` by the Chinese remainder
theorem, so the index is multiplicative in coprime factors); the cusp widths of `Γ̄₀(N)`,
a target here: the cusps of `Γ̄₀(N)` correspond to pairs `(d, u)` with `d ∣ N` and
`u ∈ (ℤ/gcd(d, N/d))ˣ`, the cusp `u/d` having width `N/gcd(d², N) = N/(d · gcd(d, N/d))`,
so there are `Σ_{d ∣ N} φ(gcd(d, N/d))` cusps (Diamond–Shurman Corollary 3.7.2 for the
count, §3.8 for the widths; the cycles of `σinf` on `ℙ¹(ℤ/N)` through `(x : y)` with
`gcd(y, N) = d` have length `N/(d · gcd(d, N/d))`) — and the elliptic counts of 2.2.
Likewise for `Γ̄(N)`:
cosets are `Q_N`, so `n = |Q_N|`, every cusp has width `N` and there are
`n/N` of them, `ε₂ = ε₃ = 0` for `N ≥ 2`, and `|Q_N| = (N³/2) ∏_{p ∣ N} (1 − p⁻²)` for
`N ≥ 3`, `= 6` for `N = 2`, `= 1` for `N = 1`; these are the theorems index Gamma,
card SL zmod and `index_Gamma_map_toPSL` the order obstruction of 3.5 uses. The comparison with the adelic-images roadmap's cusp data is
the statement that for `Γ̄ ⊇ Γ̄(N)` the modular triple is the triple of the action of
`Q_N` on the cosets of the image of `Γ̄`, so both roadmaps compute the same multiset.

*Needs:* 1.1, 2.1–2.3; Mathlib `Gamma`, `Gamma0`, `ZMod`. *Source:* Diamond–Shurman §3.8,
§1.2 (the index of `Γ(N)`); Shimura §1.6.

**Checks.**

- At N = 1 and 2, Q_N has order 1 and 6; the division by two formula is used only for N ≥ 3.
- At N = 8, SL₂ has order 384; quotienting by ±I gives 192, whereas quotienting by the four-element center gives 96.
- At N = 12, SL₂ has order 1152; the two quotient orders are 576 and 288.

### Examples

Γ₀(2) has (n,g,ε₂,ε₃,c) = (3,0,1,0,2), with widths {2,1}. Γ₀(11) has (12,1,0,0,2), with widths {11,1}.

### Dependencies

Layer 1; FuchsianOrbifolds Layers 0–6 for the geometric comparisons; Mathlib cusp orbits and Tau Ceti full cycle partitions.

## Layer 3: the general level and Wohlfahrt's theorem

### 3.1 The level

`generalLevel Γ̄ e := orderOf σinf`. Prove `generalLevel = (cuspWidths Γ̄ e).lcm`, that it is
positive, independent of `e` and conjugation-invariant, that `T^N ∈ lift Γ̄` for `N` the level,
that every conjugate `σ T^N σ⁻¹` (`σ ∈ SL₂(ℤ)`) lies in `lift Γ̄`, and that `N` is the least
positive integer with that property: `generalLevel Γ̄ e` is the least `N > 0` such that the
normal closure of `T^N` in `SL(2, ℤ)` is contained in `lift Γ̄`. Record `N ≤ n` is false in
general (`{4, 3}` at index `7` has level `12`) and `N ∣ lcm(1, …, n)` is true.

For `Γ : Subgroup SL(2, ℤ)` of finite index define the **strict level** `strictLevel Γ` as the
least `N > 0` with `σ T^N σ⁻¹ ∈ Γ` for all `σ`, prove it exists, equals `lcm` over the cusps
of the strict widths (the `strictWidthInfty` of the conjugates), equals `generalLevel` of the
image when `-1 ∈ Γ`, and in general divides `2 · generalLevel (Γ.map toPSL)` with quotient
`1` or `2` (`relIndex_strictPeriods`). The width of the image `Γ.map toPSL` at `σ∞` is the
least `m > 0` with `σ T^m σ⁻¹ ∈ ±Γ`, equivalently `±σ T^m σ⁻¹ ∈ Γ` (the *signed* width of
`Γ`), and the strict width of `Γ` at `σ∞` is that number or twice it; so `N(Γ.map toPSL)` is
the `lcm` of the signed widths of `Γ`, and adjoining `−1` does not change it.

**Intersections and normal cores.** The level is the order of `T̄` in `PSL₂(ℤ)/core(Γ̄)`
(`ker ρ = Γ̄.normalCore`, 1.1), and `core(Γ̄₁ ⊓ Γ̄₂) = core(Γ̄₁) ⊓ core(Γ̄₂)`. The cuspwise
`lcm` of signed widths, `N(Γ̄₁ ⊓ Γ̄₂) = lcm(N(Γ̄₁), N(Γ̄₂))` and `N(Γ̄.normalCore) = N(Γ̄)`
are ModularFormsPartII W1.5 and W1.6 on the lifts `±Γ̄`, which contain `−1`; 3.2 transports
them and nothing is reproved here. Owned here is the strict analogue, for finite-index
`Γ, Γ₁, Γ₂ ≤ SL(2, ℤ)` with no hypothesis on `−1` (W1.5 assumes `−1 ∈ Γ`): the strict
width of `Γ₁ ⊓ Γ₂` at each cusp `σ∞` is the `lcm` of the strict widths of `Γ₁` and `Γ₂` at
`σ∞`, `N_s(Γ₁ ⊓ Γ₂) = lcm(N_s(Γ₁), N_s(Γ₂))` and `N_s(Γ.normalCore) = N_s(Γ)`:
`{m ∈ ℤ | σ T^m σ⁻¹ ∈ Γ}` is a subgroup of `ℤ` generated by the strict width, the subgroup
for `Γ₁ ⊓ Γ₂` is the intersection of the two, and the finite-index normal core is the finite
intersection of the conjugates `gΓg⁻¹`, whose strict width at `σ∞` is that of `Γ` at `g⁻¹σ∞`.

*Needs:* 2.1, 0.4, 1.1; Mathlib `strictPeriods`, `IsRegularAtInfty`, `Subgroup.normalCore`.

**Checks.**

- For the full group both levels are 1; for Γ(2) both are 2.
- The width multiset {4,3} has sum 7 and lcm 12, refuting a level-at-most-index bound.
- The subgroup {γ ∈ Γ(2) : aγ ≡ 1 mod 4} has signed level 2 and strict level 4, distinguishing the two definitions.
- Strict laws: that subgroup meets Γ(2) in itself, with strict level 4 = lcm(4, 2); its normal core lies between Γ(4) and it, so has strict level 4 as well.

### 3.2 Comparison with the geometric level

Identify `generalLevel` with ModularFormsPartII W1.3's geometric level on `lift Γ̄`:
the latter is the lcm of the signed cusp widths, and §2.1 identifies those with the
cycles of cusp monodromy. Transport W1.5 and W1.6 to projective intersections and
normal cores: the laws for `Γ̄₁ ⊓ Γ̄₂` and `Γ̄.normalCore` are those of W1.5 and W1.6 at
`±Γ̄₁ ⊓ ±Γ̄₂ = ±(Γ̄₁ ⊓ Γ̄₂)` and `(±Γ̄).normalCore = ±(Γ̄.normalCore)`, read through 0.4.
The strict-level laws are 3.1's, not transported.

*Needs:* §§0.4, 2.1, 3.1; ModularFormsPartII §1.3, §§1.5–1.6.

### 3.3 The permutation form of Wohlfahrt

Transport ModularFormsPartII W1.8 to obtain, for N = `generalLevel Γ̄ e`,
`IsCongruenceSubgroup (lift Γ̄) ↔ Gamma N ≤ lift Γ̄`.
The signed theorem concerns the full inverse image, not an arbitrary lift.
For arbitrary finite-index Γ ≤ SL₂(ℤ), prove the strict version
`IsCongruenceSubgroup Γ ↔ Gamma (strictLevel Γ) ≤ Γ` (`wohlfahrt_strict`). The
backward direction is the definition of a congruence subgroup, `strictLevel Γ` being
positive at finite index. The forward direction is Kiming–Schütt–Verrill's elementary
matrix reduction (§3, Proposition 3 and Remark 8) run with `N_s := strictLevel Γ` in
place of their `2N`: if `Gamma ν ≤ Γ` then every strict width divides `ν`, so `N_s ∣ ν`,
and the reduction of a matrix of `Gamma N_s` to one of `Gamma ν` multiplies only by
`T^{N_s m}`, its transposes and conjugates, all in `Γ` by the definition of the strict
level. Kiming–Schütt–Verrill's own conclusion, `Gamma (2N) ≤ Γ` for `N` the signed
level, follows because `N_s ∣ 2N` (3.1). The statement retains the possibility that a
projective congruence group has noncongruence lifts.

**Checks.**

- The full group has geometric and strict levels 1 and contains Γ(1).
- Γ(2) has level 2, while {γ ∈ Γ(2) : aγ ≡ 1 mod 4} excludes −I,
  has geometric level 2 and strict level 4: T² belongs but its conjugate by [[1,−1],[1,0]]
  does not. It contains Γ(4) and not Γ(2) (−I ∉), so the strict version holds with both
  sides true, whereas the inclusion of Γ(signed level) fails: the signed level is the wrong
  modulus for lifts.
- Γ₁(5) has odd strict level 5 and contains Γ(5): both sides true, with no doubling of the
  modulus in the strict version.
- The index-24 noncongruence lifts of Γ₀(6) have strict level 12 and do not contain
  Γ(12); their projective group has level 6 and is congruence (Kiming–Schütt–Verrill,
  §5, the Γ₀(6) example). Thus projective congruence does not imply congruence of a lift.

*Needs:* §3.2; ModularFormsPartII §1.8; Mathlib `Gamma` and `Subgroup.normalClosure`.
*Source:* Kiming–Schütt–Verrill 2011, §3, Lemma 7, Proposition 3 and Remark 8;
Wohlfahrt 1964, Theorem 2.

The strict headline is `wohlfahrt_strict`.

### 3.4 The congruence closure

`congruenceClosure Γ := ⨅ {Δ | IsCongruenceSubgroup Δ ∧ Γ ≤ Δ}` for `Γ ≤ SL(2, ℤ)` of finite
index. Prove it is a congruence subgroup containing `Γ`, that
`congruenceClosure Γ = Γ ⊔ Gamma (strictLevel Γ)` (every congruence `Δ ⊇ Γ` has cusp widths
dividing those of `Γ`, hence level dividing `strictLevel Γ`, hence contains
`Gamma (strictLevel Γ)` by 3.3), that `Γ` is congruence iff `congruenceClosure Γ = Γ`, and
that the closure's image in `SL₂(ℤ/N_s)` is the image of `Γ`. Record the two extreme
behaviours with witnesses from the worked examples: the index-`8` noncongruence classes have
congruence closure the whole of `SL(2, ℤ)` (their image in `Q_8` is everything), while
a noncongruence lift `Γ` of a congruence `Γ̄` has closure `±Γ`.

*Needs:* 3.3, 3.1.

**Checks.**

- For Γ = SL₂(ℤ), the closure is Γ and the trace has one summand.
- For Γ = Γ(3), strict level 3 gives Γ ∨ Γ(3) = Γ; excluding −I does not force a larger closure.
- For either noncongruence index-8 example, the closure has index 1 while Γ has index 8; an identity closure operation would fail this test.

### 3.5 The order obstruction

If `lift Γ̄` is congruence of level `N`, then `Γ̄ ⊇ Γ̄(N)` and `Γ̄.index ∣ [PSL₂(ℤ) : Γ̄(N)]`, so

```text
IsCongruenceSubgroup (lift Γ̄) → Γ̄.index ∣ ((Gamma N).map toPSL).index ,
```

Here `N := generalLevel Γ̄ e` is positive, and the right-hand side is `|Q_N|` by 2.5.
Contrapositive: whenever `n ∤ |Q_N|`, `Γ̄` is noncongruence. Use `|Q_1| = 1`,
`|Q_2| = 6`, and `|Q_N| = (N³/2) ∏_{p ∣ N} (1 − p⁻²)` only for `N ≥ 3`. This settles every noncongruence class of
index `7`: their levels are `6, 6, 10, 12` and `7 ∤ 72, 360, 576`. It does **not** settle the
index-`8`, level-`8` classes (`8 ∣ 192`); the two forms below, which read the monodromy group
rather than the index, settle the noncongruence ones, and since no obstruction ever proves a
subgroup congruent, Layer 4 is the criterion. State also the
group-theoretic form: when `Γ̄` is congruence of level `N`, the monodromy group of `Γ̄` is a
quotient of `Q_N`, hence its order divides `|Q_N|`; in every case it is
generated by `σ1` and `σ0`, of orders dividing `2` and `3`, with `orderOf (σ1 * σ0) = N`
(as `σ1 σ0 = σinf⁻¹`, 3.1).

**The composition-factor obstruction.** If `lift Γ̄` is congruence of level `N`, then every
nonabelian simple composition factor of the monodromy group `PSL₂(ℤ)/core(Γ̄)` is isomorphic
to `PSL₂(𝔽_ℓ)` for a prime `ℓ ≥ 5` dividing `N`, and the factors of one composition series
come from distinct primes. In Lean a composition factor is a section `H ⧸ K` of the monodromy
group with `H` subnormal (Mathlib's `Subgroup.IsSubnormal`), `K ≤ H` normal in `H` and
`IsSimpleGroup (H ⧸ K)` (`compositionFactor_of_isCongruenceSubgroup`). Proof: the monodromy
group is a quotient of `PSL₂(ℤ)/Γ̄(N) ≅ SL₂(ℤ/N)/{±1}` (3.3, and `ker ρ = core(Γ̄)` of 1.1),
so by Jordan–Hölder its composition factors are among those of
`SL₂(ℤ/N) ≅ ∏_{p^e ∥ N} SL₂(ℤ/p^e)`; the kernel of `SL₂(ℤ/p^e) → SL₂(𝔽_p)` is a `p`-group,
`SL₂(𝔽₂) ≅ S₃` and `SL₂(𝔽₃)` are solvable, and for `p ≥ 5` the composition factors of
`SL₂(𝔽_p)` are `ℤ/2` and `PSL₂(𝔽_p)`, simple by Mathlib's
`Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`. Contrapositive: a nonabelian simple
composition factor of the monodromy group that is not some `PSL₂(𝔽_ℓ)` with `ℓ ∣ N` makes `Γ̄`
noncongruence. Two cases recur: `A_n` for `n ≥ 6` (simple by Mathlib's
`alternatingGroup.isSimpleGroup`) is no `PSL₂(𝔽_ℓ)`, since `ℓ ∣ n!/2` forces `ℓ ≤ n` and then
`ℓ(ℓ² − 1)/2 < n³ ≤ n!/2`, so a subgroup of index `n ≥ 6` with monodromy group `A_n` or `S_n`
is noncongruence; and `PSL₂(𝔽_ℓ)` with `ℓ ∤ N` is excluded even when its order divides
`|Q_N|` (`A₅ ≅ PSL₂(𝔽₅)` has order `60 ∣ 660 = |PSL₂(𝔽₁₁)|`, yet is no composition
factor of a quotient of `PSL₂(ℤ/11)`).

*Needs:* 3.3, 2.5, 1.1; Mathlib `Subgroup.IsSubnormal`, `IsSimpleGroup`,
`Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`, `alternatingGroup.isSimpleGroup`.

**Checks.**

- For the full group, N = 1 and n = 1 divide |Q₁| = 1; no obstruction occurs.
- For Γ̄(2), N = 2 and n = 6 divide |Q₂| = 6. Using the product at N = 2
  would give 3 and falsely reject this congruence subgroup.
- At index 7 and levels 6, 10, 12, the quotient orders are 72, 360, 576;
  their remainders modulo 7 are 2, 3, 2, so all three give obstructions.

### Examples

The index-7 class with widths {4,3} has level 12 and 7 does not divide 576. The order obstruction therefore detects noncongruence.

### Dependencies

Layers 0–2; ModularFormsPartII W1.2–W1.3, W1.5–W1.6 and W1.8; Mathlib congruence subgroups.

## Layer 4: Hsu's congruence test

Let `N := generalLevel Γ̄ e`, `L := σinf = ρ L̄` and R_H := σ0 * σ1 = ρ R̄_H
(`R_H = !![1, 0; 1, 1] = S⁻¹ T⁻¹ S`, so `L` and `R_H` generate the monodromy group). Write
`a^{1/k}` for `a^{h}` where `h` is the inverse of `k` modulo the relevant modulus
(`(k : ZMod m)⁻¹.val`); `L^N = R_H^N = 1`.

### 4.1 The principle

`IsCongruenceSubgroup (lift Γ̄)` iff `Γ̄.normalCore ⊇ Γ̄(N)` iff the monodromy group
`⟨L, R_H⟩ ≅ PSL₂(ℤ)/core(Γ̄)` is a quotient of `Q_N` compatibly with the generators,
iff `L, R_H` satisfy the defining relations of a presentation of `Q_N` on the
generators L̄, R̄_H (with `L^N = R_H^N = 1` automatic). The first equivalence is 3.3 and the
normality of `Gamma N`; the second is the universal property of a presented group. This
identifies the congruence question to **finitely many word equalities in `Equiv.Perm (Fin n)`**,
hence to a finite relation criterion.

*Needs:* 3.3, 1.1.

### 4.2 The presentations of `Q_N` and the test

The milestone owns the three presentations (odd `N`, `N = 2^k`, mixed) in the generators
`L, R_H`, including `L^N = 1` and the ambient modular-group relations in addition
to the test words below. In the projective presentation the ambient relations are
`(L R_H⁻¹ L)² = (R_H⁻¹ L)³ = 1`; in the signed presentation they are
`(L R_H⁻¹ L)² = (R_H⁻¹ L)³` and `(L R_H⁻¹ L)⁴ = 1`.
Prove that this full list presents `Q_N` in the projective case and `SL₂(ℤ/N)`
in the signed even cases. The level relation is automatic on the actions of §4.1,
so the resulting theorem is `hsu : IsCongruenceSubgroup (lift Γ̄) ↔ hsuTest L R_H N`
where `hsuTest` is the conjunction of the following equalities. Modular inverses
are inverses in `ZMod`; the mixed exponents are CRT residues, not search procedures:

- **`N` odd:** `(R_H² · L^{−1/2})³ = 1`, with `1/2` the inverse of `2` modulo `N`.
- **`N = 2^k`, `k ≥ 1`:** with `S_H := L^{20} R_H^{1/5} L^{−4} R_H^{−1}` (`1/5` the inverse of
  `5` modulo `N`),
  - (A1) `(L R_H⁻¹ L)⁻¹ · S_H · (L R_H⁻¹ L) · S_H = 1`,
  - (A2) `S_H⁻¹ R_H S_H = R_H^{25}`,
  - (A3) `(S_H R_H⁵ L R_H⁻¹ L)³ = (L R_H⁻¹ L)²`.
- **`N = e · m` with `e = 2^k ≥ 2` and `m ≥ 3` odd:** let `c ≡ 1 (mod m)`, `c ≡ 0 (mod e)`,
  `d ≡ 0 (mod m)`, `d ≡ 1 (mod e)` (Chinese remainder), `a := L^c`, `b := R_H^c`, `l := L^d`,
  `r := R_H^d`, `s := l^{20} r^{1/5} l^{−4} r^{−1}` (`1/5` modulo `e`), and `1/2` modulo `m`;
  - (B1) `a⁻¹ r⁻¹ a r = 1`,
  - (B2) `(a b⁻¹ a)⁴ = 1`,
  - (B3) `(a b⁻¹ a)² · (a⁻¹ b)³ = 1`,
  - (B4) `(a b⁻¹ a)² = (b² a^{−1/2})³`,
  - (B5) `(l⁻¹ r l⁻¹) · s · (l r⁻¹ l) · s = 1`,
  - (B6) `s⁻¹ r s = r^{25}`,
  - (B7) `(l r⁻¹ l)² = (s r⁵ l r⁻¹ l)³`.

The words are read in the group `Equiv.Perm (Fin n)` with Mathlib's multiplication, where
`ρ` is a homomorphism, so a word evaluates to `ρ` of the same word in the matrices. The test
is insensitive to the coset convention: in the right-coset convention, with permutations
composed left to right, a word evaluates to the inverse of its left-convention value
(transported along `g Γ̄ ↦ Γ̄ g⁻¹`), so each relation holds in one convention iff it holds
in the other. The 2-power and mixed relations use
`R_H^{25}` and `L^{20}`, not misprints: they come from Behr–Mennicke-style presentations of
`SL₂(ℤ/2^k)`. In the odd case the single relation is the whole test; the word
`(R_H² L^{−1/2})³` evaluates to `−1` in `SL₂(ℤ/N)` for the generating matrices, so it is a
relator of `Q_N` and not of `SL₂(ℤ/N)`, which is why 4.4 doubles the modulus. The sign of the
exponent `−1/2` matters: `(R_H² L^{+1/2})³` is not central in `SL₂(ℤ/N)`.

Acceptance: the test holds on every class of index `≤ 6`, on the two index-`7`
classes with cusp widths `{7}` and on `Γ̄₀(11)`, and `false` on the four other index-`7`
classes (by (B1)–(B7) at `N = 6, 10, 12`) and on the two noncongruence index-`8` classes (by
(A1) at `N = 8`); these are Checks on the explicit permutations of the worked
examples, with the witness of §4.3 as the independent check in the index-`8`
case.

*Needs:* 4.1; Mathlib `ZMod`, Chinese remainder. *Source:* Hsu 1996, Theorem 3.1,
pp. 1353–1357 (the three cases, in the projective form, with the letters `L`, `R` as
here); Hamilton–Loeffler 2014, Theorem 2 and the displayed list of relations, p. 2 (the
same list in the signed form used in 4.4: its third 2-power relation has right-hand side
`(L R_H⁻¹ L)²` where Hsu's has `1`). Two slips of that list are corrected here: it names
`L` the matrix `!![1, 0; 1, 1]` and `R` the matrix `!![1, 1; 0, 1]`, interchanging Hsu's
letters, which is harmless because conjugation by `!![0, 1; 1, 0] ∈ GL₂(ℤ)` exchanges the
two matrices and preserves every `Gamma N`; and it reads the inverse of `5` in the mixed
case modulo the odd part `m`, where the 2-power part `e` is meant: with the exponent taken
modulo `m` the relations (B5) and (B7) fail in `SL₂(ℤ/12)` and `SL₂(ℤ/24)`, and at `N = 40`
the inverse does not exist.

The relation predicate is `hsuTest`, and the projective criterion is `hsu`.

### 4.3 Noncongruence witnesses

For a projective subgroup of level N, prove that it is noncongruence precisely when
some g ∈ Γ(N) moves the base coset. Generation by S and T gives a word representing
each such g; the witness is the matrix and its action, independent of any word-finding
procedure (Wohlfahrt's criterion, §3.3; `SpecialLinearGroup.SL2Z_generators`).

**Checks.**

- The matrix g = [[73, −32], [16, −7]] has determinant −511 + 512 = 1 and is
  congruent to I modulo 8. The word T⁴ S T⁻² S T⁻⁵ S T⁻² S T⁻¹ evaluates to −g.
- On the index-8 noncongruence pair below this word sends 1 to 6; on the congruence
  pair with the same signature it sends 1 to 1. Only the first gives a witness.
- The identity and −I fix every projective coset and therefore cannot witness
  noncongruence, even though both belong to Γ(2).

*Needs:* §3.3; §1.1; Mathlib `SpecialLinearGroup.SL2Z_generators`.

### 4.4 Subgroups of `SL₂(ℤ)` not containing `−1`

For `Γ ≤ SL(2, ℤ)` with `-1 ∉ Γ` the permutations of `SL(2, ℤ)` on `SL(2, ℤ) ⧸ Γ` have
`ρ S` of order `4` and `ρ(−1) ≠ 1`, and the test of 4.2 applies with its relations unchanged
at the **even modulus** `2 · strictLevel Γ`:

```text
IsCongruenceSubgroup Γ ↔ hsuTest (ρ T) (ρ R_H) (2 · strictLevel Γ) ,
```

with `strictLevel Γ ∈ {N, 2N}` by 3.1 (`hsu_strict`; the statement is also true, and
redundant, when `-1 ∈ Γ`). The modulus is doubled for one reason: Hsu's odd-`N` relation
`(R_H² L^{−1/2})³` evaluates to `−1` in `SL₂(ℤ/N)`, so it is a relator of `Q_N` and
not of `SL₂(ℤ/N)`, and on `SL(2, ℤ) ⧸ Γ` with `ρ(−1) ≠ 1` it fails for congruence subgroups
of odd strict level (`Γ₁(5)`, strict level `5`); the relations of the two even cases evaluate
to `1` in `SL₂(ℤ/N)`. The proof is 4.1 with `Gamma (2 N_s)` in place of `Gamma N`
(`Gamma N_s ≤ Γ` by `wohlfahrt_strict`, hence `Gamma (2 N_s) ≤ Γ.normalCore`) and
the presentation underlying Hamilton–Loeffler's Proposition 3: at an even modulus `M`,
`T^M` together with the test words of 4.2 normally generates `Gamma M` in `SL(2, ℤ)`.
A free presentation also includes the ambient signed relations of 4.2. The action
already kills `T^M`, since `orderOf (ρ T) = N_s` and `N_s ∣ M`; thus only the short
list needs testing (Hsu, proof of Theorem 3.1, equations (3.31)–(3.33), pp.1356–1357;
Hamilton–Loeffler, arXiv:1307.0625v1, Proposition 3 and subsequent list, p.2).
Any even modulus `M` with
`N_s ∣ M` therefore serves; Hamilton–Loeffler state the test at `M = 2 N(Γ̄)`, twice the
signed level, which is such a modulus because `N_s ∣ 2 N(Γ̄)` (3.1), and `2 N_s ∈ {2N(Γ̄),
4N(Γ̄)}` is another. This is the layer in which 3.3(iii)'s witness is verified: its
`SL(2, ℤ)`-permutations on `24` points, read at modulus `2 · 12 = 24`, fail the mixed-case
relations.

*Needs:* 4.2, 3.3, 3.1. *Source:* Kiming–Schütt–Verrill 2011; Hamilton–Loeffler 2014.

The signed criterion is `hsu_strict`.

**Checks.**

- At M = 2, the homomorphism SL₂(ℤ) → ℤ/4 with T ↦ 1 and R_H ↦ −1
  sends all three short test relators to 0, but T² to 2. The full list kills T²
  and excludes this quotient, which the short list alone would admit.
- At M = 4 the level relator is T⁴, with image 0 in that quotient, rather than
  T² with image 2; the full presentations at levels 2 and 4 are different.
- For Γ₁(5), N_s = 5 and M = 10 give (ρT)¹⁰ = 1; the central −I acts
  nontrivially, so the odd-modulus shortcut at 5 cannot replace the even test.

### Examples

At index 8 the common level 8 and divisibility 8 ∣ 192 do not separate the four one-cusp classes; the displayed Hsu relators do.

### Dependencies

Layer 3 and §1.1; native permutations and ZMod inverses.

## Layer 5: Farey symbols

### 5.1 The datum

A **Farey symbol** is a list `x_0 < x_1 < ⋯ < x_m` of rationals `x_i = a_i/b_i` in lowest
terms with `b_i > 0`, extended by `x_{−1} := −∞ = (−1)/0` and `x_{m+1} := ∞ = 1/0`, such that
consecutive terms are unimodular, `a_{i+1} b_i − a_i b_{i+1} = 1` for `−1 ≤ i ≤ m` (so `x_0`
and `x_m` are integers), together with a label on each of the `m + 2` sides
`s_i := (x_{i−1}, x_i)`, `0 ≤ i ≤ m + 1`, from `inductive SideLabel | even | odd | free (j : ℕ)`,
each free label occurring on exactly two sides. Require nondegeneracy: either the list
has at least two entries, or an odd side occurs. Equivalently, 6r + 3e₂ + 4e₃ > 6.
This condition is part of `FareySymbol`, not a finite-index hypothesis on its generated group.
Write `e₂`, `e₃`, `r` for the numbers of even
sides, odd sides and free pairs (`e₂ + e₃ + 2r = m + 2`).

- Equality is equality of fractions and labels; proof fields do not change the datum.
- For fixed natural numbers A, B ≥ 1 and L, the symbols with |aᵢ| ≤ A,
  bᵢ ≤ B and every free label less than L form a finite set. A strictly increasing
  list draws without repetitions from the finite set of eligible rationals, so no
  separate length bound is needed.
- Reflection x ↦ −x reverses the list and labels and conjugates the subgroup by
  diag(1,−1); translation by j ∈ ℤ conjugates it by Tʲ. Translation is an operation,
  not an identification of distinct symbols.

**Checks.**

- The even/even singleton at 0 has score 6 and is excluded: its two matrices both
  equal [[0,1],[-1,0]], generating C₂, of infinite index.
- The singleton with two occurrences of one free label also has score 6; its free
  matrices are −I and I in the two orientations, both projectively trivial. It is excluded, while even/odd has score 7 and odd/odd score 8.
- With A = B = 1 the eligible fractions are exactly −1, 0, 1. A denominator bound
  alone admits [j] with even/odd labels for every integer j; an unbounded free-label
  alphabet also gives infinitely many literal labelings of the Γ(2) example.

*Needs:* Mathlib `ℚ`.

The counts are `FareySymbol.evenCount`, `FareySymbol.oddCount` and `FareySymbol.freePairs`; the label type is `SideLabel`.

### 5.2 The generators

To a side with endpoints `a/b < c/d` (unimodular, `bc − ad = 1`) attach, with
`M := !![a, c; b, d]` of determinant `−1`:

- even: `g_even := M · S · M⁻¹ = !![−(ab + cd), a² + c²; −(b² + d²), ab + cd]`, of trace `0`,
  swapping the endpoints and fixing the point `M · (−i)` of the geodesic `(a/b, c/d)` (since
  `det M = −1`, `M` maps `ℍ` to the lower half-plane, so the fixed point in `ℍ` is
  `M · (−i)`, not `M · i`; for `(−1/0, 0/1)` it is `i`);
- odd: `g_odd := M · !![1, −1; 1, 0] · M⁻¹ = !![−(ab + ad + cd), a² + ac + c²; −(b² + bd + d²), ab + bc + cd]`,
  of trace `1`, cycling `a/b ↦ (a + c)/(b + d) ↦ c/d ↦ a/b` and fixing `M · e^{−πi/3} ∈ ℍ`;
- a free pair of sides `(a/b, c/d)`, `(a'/b', c'/d')`:
  `g_free := M' · S · M⁻¹ = !![−(a'b + c'd), aa' + cc'; −(bb' + dd'), ab' + cd']`, mapping
  `a/b ↦ c'/d'` and `c/d ↦ a'/b'`.

Prove the determinants are `1`, the stated traces, the stated action on the endpoints, and
that in `PSL(2, ℤ)` the even generator has order `2`, the odd generator order `3`, and the
free generator is hyperbolic or parabolic (parabolic exactly when the two sides share an
endpoint, and then it generates the stabilizer of that cusp up to the width computed in
5.4). Define `FareySymbol.group F : Subgroup PSL(2, ℤ)` as the subgroup generated by the
images under `SL(2, ℤ) → PSL(2, ℤ)` of `g_even` for every even side, `g_odd` for every odd side
and `g_free` for every free pair, each side `(x_{i−1}, x_i)` read with its endpoints in lowest
terms with nonnegative denominators and with `x_{−1} = (−1)/0`, `x_{m+1} = 1/0`. Listing a free
pair in the other order replaces `g_free` by `−g_free⁻¹`, so the group does not depend on the
order. Define the special polygon of F as the region of `ℍ` above the broken boundary (the
full geodesics on even and free sides; on an odd side the two geodesic segments from the
endpoints to the fixed point of `g_odd`). `FareySymbol.endpoints` is the list of homogeneous endpoints with signed infinities;
`FareySymbol.group` is `Subgroup.closure` of the projected side matrices. The acceptance
file states `FareySymbol.group_finiteIndex`, `FareySymbol.exists_group_eq` and
`FareySymbol.group_index`. The special-polygon carrier and its presentation are
geometric construction targets here.

**Checks.**

- `x = [0]`, sides `(even, odd)`: the generators are `S⁻¹` and `−U`, and the group is all of
  `PSL(2, ℤ)`.
- `x = [0, 1]`, pairings `(free 1, even, free 1)`: the generators are `−T` (the pair
  `(−∞, 0) ∼ (1, ∞)`) and `!![−1, 1; −2, 1]`, and the preimage of the group in `SL(2, ℤ)` is
  Mathlib's `Gamma0 2`.
- `x = [0, 1, 2]`, pairings `(free 2, free 1, free 1, free 2)`: the generators are `−T²` and
  `−!![3, −2; 2, −1]`, and the preimage of the group is Mathlib's `Gamma 2` (which contains `−1`).
- `x = [0, 1, 2]`, pairings `(even, free 1, odd, free 1)`: the generators are `S⁻¹`,
  `−!![3, −1; 1, 0]` and `!![−4, 7; −3, 5]`, and the group is the index-`7` class with cusp
  widths `{4, 3}`, whose preimage is not a congruence subgroup (`IsCongruenceSubgroup` fails).

*Needs:* 5.1; Mathlib matrices. *Source:* Kulkarni 1991 §§2–3; Kurth–Long, arXiv:0710.1835v1, §3.3, Theorem 3, p.7.

The three matrix formulas are `FareySymbol.evenGenerator`, `FareySymbol.oddGenerator` and `FareySymbol.freeGenerator`.

### 5.3 Kulkarni's theorem

(i) For every Farey symbol `F`, the special polygon of F is a fundamental domain for
`FareySymbol.group F`, which has finite index, and the generators with the relations
`g_even² = 1`, `g_odd³ = 1` present it; this is an instance of the Poincaré polygon theorem
of FuchsianOrbifolds Layer 2.3. Before applying it, prove the special-polygon
admissibility theorem: successive unimodular intervals have disjoint interiors;
their even half-sides and the two odd segments bound a convex region, with angles
π at even midpoints, 2π/3 at odd vertices and zero at ideal vertices. When the list
has at least two entries its ideal hull has positive area; for a singleton an odd
side encloses positive area, while two non-odd sides collapse to the same geodesic.
The matrices in §5.2 reverse the oriented paired sides, the finite vertex cycles
have exactly orders 2 and 3, and each ideal vertex cycle is a nonidentity parabolic
with positive translation length equal to §5.4's width sum. Thus the cycles satisfy
the polygon theorem, and Gauss–Bonnet gives area (6r+3e₂+4e₃−6)π/3.
Nondegeneracy alone is not used as a replacement for these geometric proofs.
(ii) Every finite-index `Γ̄ ≤ PSL(2, ℤ)` is `FareySymbol.group F` for some `F`
; prove existence of a special polygon in the Farey tessellation whose paired
sides generate Γ̄, with area [PSL₂(ℤ):Γ̄]π/3 (Kurth–Long, §3.1, Theorem 2).
(iii) Two symbols define the same subgroup iff they are related
by the moves Kulkarni lists (relabeling of free pairs, change of basepoint along the Farey
graph); conjugate subgroups correspond to symbols related additionally by `PSL₂(ℤ)`-moves.
For (iii), passing to the modular triple (§5.5) is a possible proof route. The index formula of (i) is
`index + 6 = 6 r + 3 e₂ + 4 e₃` (5.4).

**Checks.**

- The index formula on the worked symbols: `x = [0]` gives `0 + 3 + 4 = 7`, index `1`;
  `Γ̄₀(2)` gives `6 + 3 = 9`, index `3`; `Γ̄(2)` gives `12`, index `6`; `Γ̄₀(11)` (`r = 3`)
  gives `18`, index `12`; the `{4, 3}` class gives `6 + 3 + 4 = 13`, index `7`.
- Presentation at the smallest case: the symbol `x = [0]` presents `PSL(2, ℤ)` as
  `⟨g_even, g_odd | g_even², g_odd³⟩`, the free product `ℤ/2 ∗ ℤ/3` of 0.3.
- (ii) on a congruence example: `Γ̄₀(11)` is the group of the symbol
  `x = [0, 1/3, 1/2, 2/3, 1]` with pairings `(free 1, free 2, free 3, free 2, free 3, free 1)`.

*Needs:* 5.2; FuchsianOrbifolds Layer 2 (polygon theorem), Layer 3 (cusp data).
*Source:* Kulkarni 1991, Theorems 3.2–3.3 and §6; Kurth–Long, arXiv:0710.1835v1, §3.1, Theorems 1–2, p.5.

### 5.4 Invariants of a Farey symbol

Let t be the number of classes of the vertices
`{∞, x_0, …, x_m}`, the two ends `−∞` and `∞` counting as the single vertex `∞`, under the
equivalence relation generated by `a/b ∼ c/d` across each even and each odd side `(a/b, c/d)`
and by `a/b ∼ c'/d'`, `c/d ∼ a'/b'` across each free pair `(a/b, c/d)`, `(a'/b', c'/d')`. Then:

```text
index + 6   = 6 r + 3 e₂ + 4 e₃
genus       = (r + 1 − t) / 2
cusps       = t
ε₂ = e₂ ,   ε₃ = e₃
```

and the width of the cusp class `C` is

```text
width(C) = [∞ ∈ C] · (x_m − x_0) + Σ_{x_i ∈ C, 0 ≤ i ≤ m} (b_{i−1} + b_{i+1}) / b_i + #{odd sides with endpoints in C} ,
```

where `b_{−1} = b_{m+1} = 0`. Each formula is a theorem about `FareySymbol.group F`; the
proofs count Farey triangles in the polygon (each full triangle contributes one translate of
the standard fundamental domain at each of its three ideal vertices; the third of a triangle
cut off by an odd side contributes one translate to the class of its two endpoints) and
compute the Euler characteristic of the quotient cell complex (`V = t + e₂ + e₃`,
`E = r + e₂ + e₃`, `F = 1`). Every formula is verified against the worked examples below.
Neither `t` nor the formulas are in `Suggested.lean`.

**Checks.**

- `x = [0]`: one class `{∞, 0}` of width `0 + 0 + 1 = 1`, so `t = 1` and `genus = 0`.
- `Γ̄₀(2)`: classes `{∞}` of width `x_1 − x_0 = 1` and `{0, 1}` of width `2`, so `t = 2` and
  `genus = (1 + 1 − 2)/2 = 0`, matching `cuspWidths = {2, 1}` of 2.1.
- `Γ̄₀(11)`: classes `{∞}` and `{0, 1/3, 1/2, 2/3, 1}` of widths `1` and `3 + 1 + 3 + 1 + 3 = 11`,
  so `t = 2` and `genus = (3 + 1 − 2)/2 = 1`.
- The `{4, 3}` class: classes `{∞, 0}` of width `2 + 1 = 3` and `{1, 2}` of width
  `2 + 1 + 1 = 4`; the last `1` is the odd side's term, and a width formula without it gives a
  multiset not summing to the index `7`.
- Comparison with Layer 2: `t`, `e₂`, `e₃` and the widths agree with `cuspCount`, `ellipticTwo`,
  `ellipticThree` and `cuspWidths` of the modular triple of `FareySymbol.group F`.

*Needs:* 5.3, 2.1–2.3. *Source:* Kulkarni 1991 §6; Kurth–Long, arXiv:0710.1835v1, §3.4, p.8.

### 5.5 Farey symbols and finite actions

For an admissible Farey symbol F, prove that its polygon decomposes into exactly
[PSL₂(ℤ) : FareySymbol.group F] standard-domain tiles. The induced action on those tiles is the modular
triple of the generated subgroup. Conversely, every connected modular triple has
an admissible Farey symbol realizing its marked stabilizer. The invariant formulas
of §5.4 agree with the cycle formulas of Layer 2. These are existence and comparison
theorems, with no executable conversion or termination target (Kurth–Long,
arXiv:0710.1835v1, §5.1 and §5.3).

*Needs:* §§5.3–5.4; §1.2.

**Checks.**

- The even/odd singleton gives one tile, trivial permutations and index 1.
- The Γ(2) symbol has six tiles and cusp cycles {2,2,2}, whose sum is 6.
- The symbol with counts (r,e₂,e₃) = (1,1,1) has seven tiles and widths {4,3}; changing its odd side to even would change the tile count to 6.

### Examples

The even/odd singleton, Γ₀(2), Γ(2) and the index-7 {4,3} symbol in §5.2 realize indices 1, 3, 6 and 7.

### Dependencies

Layers 1–2; FuchsianOrbifolds Layers 2–3; §5.3 supplies the hypotheses needed by the tile correspondence.

## Layer 6: the modular curve as a Belyi cover

### 6.1 The covering off the orbifold locus

Let `Γ_ℙ := Γ̄.map psl2zToPSL2R`, a discrete subgroup of `PSL(2, ℝ)` of finite covolume
(covolume `n · π/3`, a theorem resting on Mathlib's fundamental domain for `SL₂(ℤ)` and
FuchsianOrbifolds Layer 2.1), and let `Y(Γ̄) := Γ_ℙ \ ℍ` and `X(Γ̄) := CompactifiedQuotient Γ_ℙ`.
Removing the `PSL₂(ℤ)`-orbits of `i` and `ρ` from `ℍ` gives `ℍ°`, on which `PSL₂(ℤ)` acts
freely; `ℍ° → Γ̄\ℍ° → PSL₂(ℤ)\ℍ°` are coverings (FuchsianOrbifolds Layer 0.5), the second
finite of degree `n`. Choose a lift τ₀ of the base point and identify the fibre with
`PSL(2, ℤ) ⧸ Γ̄` by `g Γ̄ ↦ Γ̄ g⁻¹τ₀`. If a based loop lifts from τ₀ to hτ₀,
its lift from g⁻¹τ₀ ends at g⁻¹hτ₀, hence sends gΓ̄ to h⁻¹gΓ̄.
Thus the surjection from the fundamental group to PSL₂(ℤ) used for the left
monodromy action sends the loop to h⁻¹. This agrees with the endpoint definition of
Mathlib's `IsCoveringMap.monodromy` and the BelyiMaps §6.2 covering classification;
it fixes the inverse needed in the peripheral comparison.

*Needs:* Layer 0, 1.1; FuchsianOrbifolds Layers 0, 2, 4; UniversalCovers.

### 6.2 `j/1728` is a Belyi map with the mirror monodromy triple

The normalized `j` of ModularForms (`JInputs`) descends to `X(1) ≃ ℙ¹` (FuchsianOrbifolds
Layer 6) and `J := j/1728 ∘ (X(Γ̄) → X(1))` is a finite holomorphic map `X(Γ̄) → ℙ¹` of degree
`n`, unramified outside `{0, 1, ∞}`, with ramification indices `3` or `1` over `0`, `2` or
`1` over `1`, and the cusp widths over `∞`. Its restriction over `ℙ¹ ∖ {0, 1, ∞}` is the
covering of 6.1 composed with the homeomorphism `PSL₂(ℤ)\ℍ° ≃ ℙ¹ ∖ {0, 1, ∞}`, and the
positive peripheral loops of BelyiMaps §§5.2, 5.8 act, after compatible basepoint
transport, by R̄ (around `0`), S̄ (around `1`) and T̄⁻¹ (around `∞`). Their product in
Tau Ceti's order is T̄⁻¹ S̄ R̄ = 1. Prove the simultaneous comparison, using the
fibre numbering of §6.1, not just separate conjugacies of the three permutations.
Thus `IsCoveringMap.monodromyTriple` of `J` is equivalent to the mirror
`(σ1 σ0⁻¹ σ1⁻¹, σ1, σinf⁻¹)` of `modularTriple Γ̄ e` — the central theorem of the
layer — and `J` is the Belyi map of that dessin. The mirror preserves cycle partitions
and the generated permutation subgroup, so the passport and group invariants remain
those of the modular triple. Corollaries: the
`passport` of `Γ̄` is `passportOf (modularTriple Γ̄ e)` (reference subgroup the monodromy
group, cycle partitions `(ε₃ ones and (n − ε₃)/3 threes; ε₂ ones and (n − ε₂)/2 twos;
cuspWidths)`), its `monodromy_group` is the monodromy group of 1.1 as a permutation
group of degree `n` up to conjugacy in `Sₙ`, named by the transitive-group label of
PolynomialGaloisGroups Layer 6 when `n ≤ 5` (in larger degrees the `nTk` name is not a
target, Scope and ownership; the group is, and the worked examples identify it as an
abstract group: `AGL₁(𝔽₇)`, `S₇`, `PSL₂(𝔽₇)`, `PGL₂(𝔽₇)`, `GL₂(𝔽₃)`), and the genus of 2.3
is the genus of the dessin (Belyi maps 2.5).

*Needs:* 6.1; §1.1's mirror identity; BelyiMaps Layers 5–6, 2.5;
FuchsianOrbifolds Layer 6; ModularForms `JInputs`.

**Checks.**

- A positive cusp loop has Δτ = 1 and sends gΓ̄ to T̄⁻¹gΓ̄. For
  s = (2 3)(4 5)(6 7), t = (1 3 2 5 7 4), it sends 1 to 4;
  the unmirrored t would send 1 to 3.
- For that degree-7 pair there are 48 permutations commuting with s and none
  conjugating t to t⁻¹. Its geometric triple is equivalent to the mirror row
  with s = (2 3)(4 6)(5 7), t = (1 3 7 2 6 4) in the worked examples,
  not to its original modular triple.
- Mirroring twice returns (σ0, σ1, σinf), since σ1² = 1. In degree 1 all three
  components are 1; for Γ₀(2) both triples have partitions ({3},{2,1},{2,1}).

### 6.3 Descent and passports

The pair `(X(Γ̄), J)` is the analytic Belyi pair (BelyiMaps 8.4) that analytic Riemann
existence (8.6) attaches to the isomorphism class of the mirror triple of §6.2; its algebraization
(9.5) is an algebraic Belyi pair over `ℂ`, which descends to a number field (10.7). Its field
of moduli (11.3) is contained in every field of definition (11.5), and is one when the
automorphism group `N(Γ̄)/Γ̄` of the triple is trivial (11.6); no milestone here assumes the
two fields agree. The LMFDB's `K`, `belyi_map`, `passport_reps` and `passport_embeddings`
columns are that roadmap's objects evaluated at this mirror triple, with `K` a stored field
of definition. This milestone states the specialization only: the noncongruence curve of
`Γ̄` is the algebraic Belyi pair of the class of the mirror triple, up to isomorphism, with the
theorem that its analytic realization is `X(Γ̄)` with `J`. Nothing about models is proved
here.

*Needs:* 6.2; BelyiMaps 8.4, 8.6, 9.5, 10.7, 11.3, 11.5–11.6 (specified there for its
successors `BelyiAnalyticCovers` and `BelyiAlgebraicAndDescent`).

**Checks.**

- The identity cover X(1) has degree 1, trivial monodromy and field of definition ℚ.
- Γ₀(2) has passport ({3},{2,1},{2,1}); the sum of all three deficits is 4, giving genus 0 in degree 3.
- The two noncongruence degree-7 mirror classes with widths {6,1} share partitions ({3,3,1},{2,2,2,1},{6,1}); identical partitions do not give a marked isomorphism.

### Examples

For Γ₀(2), the partitions over 0, 1 and ∞ are {3}, {2,1} and {2,1}; their total ramification is 4 = 2·3−2.

### Dependencies

Layers 1–2; FuchsianOrbifolds Layers 4–6; BelyiMaps §§8.4, 8.6, 9.1, 9.5, 10.7 and 11.3–11.6; ModularForms for j.

## Layer 7: modular forms on finite-index subgroups

Throughout `Γ : Subgroup SL(2, ℤ)` with `[Γ.FiniteIndex]`, `Γ_ℝ := Γ.map (mapGL ℝ)`,
`k : ℤ`, and `M_k(Γ) := ModularForm Γ_ℝ k`, `S_k(Γ) := CuspForm Γ_ℝ k`.

### 7.1 The carrier facts, assembled

Record as instances and theorems on `Γ_ℝ`: `HasDetOne`, `IsArithmetic`,
`IsFiniteRelIndex 𝒮ℒ`, `DiscreteTopology`, `IsCusp ∞`, `0 < strictWidthInfty`,
`strictWidthInfty = integerCuspWidth` (a natural number), `Module.Finite ℂ M_k(Γ)` and
`Module.Finite ℂ S_k(Γ)` (Tau Ceti's instances), the Sturm bound
`sturm_bound_finiteIndex_SL2Z` with the bound `k · Γ.index / 12` on the order of
`qExpansion w f`, `w` the strict width, and its projective sharpening k · psl2Index Γ / 12
(ModularForms Layer 1's remark on the projective index), which bounds the order at `∞` read
in the width parameter and is therefore a bound on the order of `qExpansion w f` exactly
when `∞` is regular (Mathlib's `IsRegularAtInfty`, automatic when `-1 ∈ Γ`): at an irregular
`∞` the strict-width order is twice the width-parameter order, and the sharpening fails
there in every weight (`Γ = σ⁻¹ Γ₁(4) σ` with `σ ∞ = 1/2`, `k = 2`, `f = θ⁴ ∣[2] σ`, of
strict-width order `2 > 2 · 6/12`); and Mathlib's `ModularForm.eq_zero_of_neg_one_mem`,
`M_k(Γ) = 0` for odd `k` when `-1 ∈ Γ`. These library applications stay in the README.

*Needs:* Mathlib; Tau Ceti `SturmBound`, `Cusps.Basic`; ModularForms Layer 1.

### 7.2 Expansions at every cusp

For `σ ∈ SL(2, ℤ)` the slash `f ↦ f ∣[k] σ` is a linear isomorphism
`M_k(Γ) ≃ₗ[ℂ] M_k(σ⁻¹ Γ σ)` preserving cusp forms (Mathlib's `conjGL`/`ConjAct` action on
subgroups and the slash action's multiplicativity), and the **expansion of `f` at the cusp
`σ∞`** is `qExpansion w_σ (f ∣[k] σ)` with `w_σ := ((σ⁻¹ Γ σ).map (mapGL ℝ)).strictWidthInfty`,
the strict width of `Γ` at `σ∞`. Prove: independence of the choice of `σ` with the same
`σ∞` up to the substitution `q^{1/w} ↦ ζ q^{1/w}`, `ζ` a `w`-th root of unity (and a sign
`(−1)^k` when the representative differs by `−1`), exactly as in FuchsianOrbifolds Layer
3.4; `f = 0` iff its expansion at one cusp vanishes; `f` is a cusp form iff every cusp
expansion has zero constant term; the order of `f` at a cusp in the width parameter
(ModularForms Layer 1's dictionary, the Diamond–Shurman errata convention) is the order of
the power series at a regular cusp and half of it at an irregular one, where the strict
width is twice the width (in either parity of `k`: in even weight only even exponents
occur, in odd weight only odd ones); and the **valence bound**
Σ_cusps ord_c(f) ≤ k · psl2Index Γ / 12 for `f ≠ 0`, orders read in the width parameter,
the inequality shadow of the valence formula of ModularForms Layer 1, which is consumed, not
reproved. The LMFDB's `cusp_width` and `valuation` of a form are `w_σ` at `σ = 1` and the
order at `∞` (its groups contain `−1`, so every cusp is regular there).

*Needs:* 7.1, 2.1; Mathlib slash action; FuchsianOrbifolds Layer 3; ModularForms Layer 1.

The expansion signature is `cuspExpansion`.

**Checks.**

- At σ = 1 on the full group, Δ has expansion q − 24q² + ⋯ with width 1.
- At a regular cusp of width 2 the same function Δ expands as t² − 24t⁴ + ⋯ for t = q^(1/2); using width 1 would halve the exponents.
- At an irregular cusp in odd weight, translation by signed width acts by −1, so even coefficients in the strict-width coordinate vanish: a₀ = a₂ = 0.

### 7.3 Dimensions

ModularForms Layer 10C proves the dimension formulas for congruence subgroups (its Layer 10A
specializes the Fuchsian curve to them). Its argument uses no congruence property: the
weight-`k` automorphy line bundle is built chart by chart on the compactified quotient from
the elliptic and cusp charts of FuchsianOrbifolds Layers 1, 3 and 4, the Riemann–Roch chain
and the genus comparison of 10B hold on every compact Riemann surface, the upper bounds are
Layer 1's valence formula, which quantifies over every finite-index `Γ`, and the reference
meromorphic section in even weight is a quotient of level-one forms. This milestone owns the
statement for every finite-index `Γ`, proved by that argument on `X(Γ̄)` (6.1), and
instantiates it on the invariants of Layer 2 — for even `k ≥ 4`, with `g, ε₂, ε₃, ε∞` those
of `Γ̄ = Γ.map toPSL` (`g` the genus of 2.3, equal to `RiemannSurface.genus X(Γ̄)` there),

```text
dim M_k(Γ) = (k − 1)(g − 1) + ⌊k/4⌋ ε₂ + ⌊k/3⌋ ε₃ + (k/2) ε∞
dim S_k(Γ) = (k − 1)(g − 1) + ⌊k/4⌋ ε₂ + ⌊k/3⌋ ε₃ + (k/2 − 1) ε∞ ,   dim S_2(Γ) = g ,
```

For odd k ≥ 3 and −I ∉ Γ, let r = `regularCuspCount Γ`, the number of cusp orbits
whose integral scaling gives `IsRegularAtInfty`, and s = ε∞ − r. Its API is:

- The regularity property is independent of the integral scaling and of the cusp representative.
- The count r is at most ε∞, and ε∞ − r counts precisely the irregular orbits.
- If −I ∈ Γ then r = ε∞; if −I ∉ Γ, r is even by the weight-one dimension identity.

Then

    dim M_k = (k−1)(g−1) + floor(k/3) ε₃ + (k/2)r + ((k−1)/2)s
    dim S_k = (k−1)(g−1) + floor(k/3) ε₃ + ((k−2)/2)r + ((k−1)/2)s.

Here only floor(k/3) is rounded; the cusp fractions are rational. The headline
`finrank_odd` doubles both equalities in ℤ. In weight one, `finrank_one` asserts
2(dim M₁ − dim S₁) = r and dim S₁ = 0 if r > 2g−2. In the other case,
Riemann–Roch and Clifford give 0 ≤ dim S₁ ≤ (2g+2−r)/4; retain the actual
automorphy line to distinguish weight-one spaces with the same signature.
If −I ∈ Γ, all odd-weight spaces vanish by the native parity theorem
(Diamond–Shurman Theorem 3.6.1; ModularForms Layer 10C). The LMFDB's
`noncong_modular_form_space.dim` is `Module.finrank ℂ S_k(Γ)` or `M_k(Γ)` according to the
space's kind, and the roadmap records both. A corollary wanted for Layer 8: `dim S_k(Γ) > 0`
for every even `k ≥ 4` with `(k − 1)(g − 1) + ⌊k/4⌋ ε₂ + ⌊k/3⌋ ε₃ + (k/2 − 1) ε∞ > 0`, hence
for all sufficiently large even `k`, since the coefficient of `k` in that expression is
`(g − 1) + ε₂/4 + ε₃/3 + ε∞/2 = n/12 > 0` by 2.3.

*Needs:* 2.1–2.3, 6.1, 7.1; ModularForms Layers 1, 10B and 10C; FuchsianOrbifolds
Layers 1, 3, 4.

The even-weight signatures are `finrank_modularForm` (also valid at k = 2), `finrank_cuspForm` and `finrank_cuspForm_two`.

**Checks.**

- On SL₂(ℤ), k = 12 gives dim M = −11+3+4+6 = 2 and dim S = −11+3+4+5 = 1; at k = 2, dim M = 0 and dim S = g = 0.
- For Γ₁(3), g = 0, ε₃ = 1, r = 2, s = 0: at k = 3 the doubled dimensions are 2M = −4+2+6 = 4 and 2S = −4+2+2 = 0; at k = 1 they give M = 1, S = 0.
- For Γ₁(4), g = 0, ε₃ = 0, r = 2, s = 1: k = 3 gives 2M = −4+6+2 = 4 and 2S = −4+2+2 = 0. Adjoining −I instead makes both odd-weight spaces zero.

### 7.4 Restriction, the congruence closure, and the Hecke operators

For `Γ ≤ Γ'` the inclusion `M_k(Γ') ↪ M_k(Γ)` (Mathlib's restriction along `≤`), and for
`Γ^c := congruenceClosure Γ` the **congruence part** `M_k(Γ^c) ⊆ M_k(Γ)` and its Petersson
orthogonal complement `S_k(Γ)^{nc}` inside `S_k(Γ)` (ModularForms Layer 3's Petersson product,
built there for every finite-index subgroup). **The operators.** For `α := !![1, 0; 0, p]`,
`p` prime, `Γ ∩ α⁻¹ Γ α` has finite index in `Γ` (`Γ` and `α⁻¹ Γ α` have finite index in
`SL(2, ℤ)` and `α⁻¹ SL(2, ℤ) α`, which meet in `Γ⁰(p)`, of finite index in both), so
`Γ α Γ = ⊔ᵢ Γ αᵢ` is a finite union of right cosets, and `Tₚ f := Σᵢ f ∣[k] αᵢ` (the
slash by `GL₂(ℚ)⁺`, normalized as ModularForms Layer 2 normalizes its `Tₚ`) is a
well-defined `ℂ`-linear endomorphism of `M_k(Γ)` preserving `S_k(Γ)`, built on Mathlib's
double-coset objects (`HeckeCoset`). Use Tau Ceti's
`HeckeRing.GL2.heckeSlashModularFormEnd` and `HeckeRing.GL2.heckeSlashCuspFormEnd`;
this milestone proves the required finite commensurability and the comparison with
ModularForms Layer 2 at Γ₁(N), p ∤ N.
**Berger's theorem**: for a prime `p` not dividing the strict level of `Γ`, `Tₚ` equals the
trace from `Γ` to `Γ^c` followed by the operator `Tₚ` of `Γ^c`, so its image lies in
`M_k(Γ^c)`; consequently it annihilates `S_k(Γ)^{nc}`, and for a noncongruence `Γ` with
`S_k(Γ^c) = 0` every good `Tₚ` is zero on `S_k(Γ)`. The proof is Berger's; its inputs are
Wohlfahrt's theorem (3.3), the description of the congruence closure (3.4) and the coset
decomposition of `Γ α Γ` above, and the noncongruence comparison is proved here. This
is the theorem that makes the Hecke-eigenform vocabulary of ModularForms **unavailable** on
the noncongruence part, and it is why Layer 8 speaks of congruences and not of eigenvalues.
The headline `berger` uses the native double-coset endomorphisms. Its trace is the
unnormalized sum over right cosets Γaᵢ in Γᶜ; it asserts existence of a form on Γᶜ
with that underlying function and equality of the two resulting operators on ℍ.
Finiteness of both double-coset decompositions and positivity of their representatives
are explicit hypotheses of the signature, discharged by the commensurability target.

**Checks.**

- Comparison with Tau Ceti: `Tₚ` is `HeckeRing.GL2.heckeSlashModularFormEnd` at the double
  coset of `!![1, 0; 0, p]`, Tau Ceti's double-coset action on `ModularForm (G.map (mapGL ℝ)) k`
  for any `G` with arithmetic image, once the coset decomposition is shown finite; at
  `Γ = Γ₁(N)`, `p ∤ N`, it is ModularForms Layer 2's `Tₚ`.
- Normalization: at `Γ = SL(2, ℤ)`, `k = 12`, `T₂ Δ = −24 Δ` (Ramanujan's `τ(2) = −24`).
- Berger at the smallest case: for the two noncongruence index-`8` classes, `Γ^c` is all of
  `SL(2, ℤ)` (3.4) and `S_4(SL(2, ℤ)) = 0`, so every `Tₚ` with `p` odd is zero on `S_4(Γ)`,
  which has dimension `2` (worked examples).

*Needs:* 7.1, 3.4; Mathlib `HeckeCoset`, slash action; ModularForms Layers 2–3.
*Source:* Berger 1994; Long 2008, §3; Li–Long 2014 (the trace factorization).

### 7.5 Algebraic coefficients

`M_k(Γ)` has a basis of forms whose Fourier coefficients at every cusp lie in a number
field: the `q`-expansion principle on an algebraic model of `X(Γ̄)` over a number field
(Scholl 1985 §§1–2, from the descended Belyi pair of 6.3 and the identification of `M_k`
with sections of the automorphy line bundle of 7.3). The field is in general larger than a
field of definition `K` of the pair: at a cusp of width `w` the standard parameter `q^{1/w}`
has formal expansion q^(1/w) = κt + O(t²) for an algebraic uniformizer t
at the cusp (extend K to its residue field). Prove κʷ ∈ Kˣ and
κ⁻¹q^(1/w) ∈ t K[[t]] with leading coefficient 1: invert the rational j-series,
then take the unique w-th root of its unit part with constant term 1.
This formal coordinate need not be a rational function. For a section defined over K,
with the corresponding algebraic trivialization of the automorphy line, changing to
this coordinate gives coefficients a_m = u^m b_m, where u = κ⁻¹ and b_m ∈ K — the presentation the
LMFDB stores (Layer 9). State the milestone as:
`∃ (K : IntermediateField ℚ ℂ) (_ : FiniteDimensional ℚ K), ∃ basis of M_k(Γ), ∀ b ∈ basis,
∀ σ ∈ SL(2, ℤ), ∀ m, coefficient m of the expansion of b at σ∞ ∈ K`. Use ModularForms Layer 8's coefficient field, generated by the coefficients at ∞, and prove it is a number field for f in the K-span of the basis.

*Needs:* 7.2, 7.3, 6.3. *Source:* Scholl 1985; Berghaus–Monien–Radchenko 2023 (the
`u^m b_m` presentation).

The basis theorem is `exists_basis_coeff_mem_numberField`.

**Checks.**

- With t = 1/j on X(1), q = t + 744t² + ⋯, so κ = 1 but q is not equal to t.
- If q^(1/w) = κt + ⋯ and a section is t + ⋯, its first coefficient in q^(1/w) is κ⁻¹, fixing u = κ⁻¹.
- For Δ/11 the coefficient field is ℚ and its first two coefficients are 1/11 and −24/11; algebraicity does not assert integrality.

### Examples

The full group has dim M₁₂ = 2 and dim S₁₂ = 1. For Γ₁(4), the odd-weight formula at k = 3 gives dimensions 2 and 0.

### Dependencies

Layer 2; §6.1 for dimensions, §6.3 for algebraic coefficients, §3.4 for Berger; ModularForms Layers 1–3 and 10B–10C; native Hecke endomorphisms.

## Layer 8: unbounded denominators and the Atkin–Swinnerton-Dyer congruences

### 8.1 Bounded denominators for congruence forms

*Consumed: the rational case.* AlgebraicModularFormsAndSerreWeights §2.9's
`TauCetiRoadmap.AlgebraicModularFormsAndSerreWeights.KatzModularForms.boundedDenominators`: for a form of integer weight on a subgroup
containing `Gamma N`, `N ≥ 1`, whose width-`N` expansion has rational coefficients `a_n`,
`∃ D ≥ 1, ∀ n, D · a_n ∈ ℤ`, the primes dividing `N` included. On this roadmap's carrier: a
congruence `Γ` contains `Gamma N` for `N = N_s(Γ)` (3.3), so `T^N ∈ Γ`, the strict width `w`
at `∞` divides `N`, and the width-`N` coefficients are the `a_m(f)` placed at the exponents
`(N/w) m`, zero elsewhere; the hypothesis "every `a_m(f) ∈ ℚ`" and the conclusion read the same
on both expansions.

*Owned here: coefficients in a number field.* If `Γ` is a congruence subgroup and
`f ∈ M_k(Γ)` has Fourier coefficients in a number field `K`, then the coefficients have bounded
denominators: there is an integer `D ≠ 0` with `D · a_m(f) ∈ 𝒪_K` for all `m`
(`exists_bounded_denominators_numberField`). The rational case does not give this by
restriction of scalars, since the coefficientwise `ℚ`-components of `f` are modular only once
its Galois conjugates are, so the route proves it directly. Route (for `k ≥ 1`; `M_0` is the
constants and `M_k = 0` for `k < 0`): `Γ ⊇ Gamma N`, and `τ ↦ Nτ` carries `M_k(Gamma N)`
into `M_k(Γ₁(N²))` (the standard conjugation `!![N, 0; 0, 1]`). The space `M_k(Γ₁(N²))` is
spanned by forms with coefficients in number fields and bounded denominators: by the
nebentypus and cusp–Eisenstein decompositions of ModularForms Layer 0 it is spanned by that
layer's Eisenstein series, whose coefficients it gives by generalized Bernoulli numbers and
twisted divisor sums, together with `S_k(Γ₁(N²))`; by the newform decomposition (Layers 3–4)
the latter is spanned by the level raises `g(dτ)` of newforms `g` of level dividing `N²`,
whose coefficients are algebraic integers in `CoefficientField g` by Layer 8 (8W in weight
`1`). (Layer 8's integral object is the modular-symbol module, not a lattice of forms; it
enters only through the integrality of the eigenvalues.) A form with coefficients in `K`
lying in the `ℂ`-span of finitely many forms with coefficients in a number field `L` lies in
their `KL`-span (a linear system over `KL`, finitely many coefficients by the Sturm bound of
7.1), hence has bounded denominators. This is the elementary direction of the dichotomy and
it is stated as a separate milestone because 8.2 is its converse.

*Needs:* 7.1, 3.3; ModularForms Layers 0, 3, 4, 8; AlgebraicModularFormsAndSerreWeights
§2.9 (the rational case). *Source:* Shimura 1971, §3.5; Diamond–Shurman §4 and Theorem 5.8.3.

The number-field transport is `exists_bounded_denominators_numberField`.

**Checks.**

- For Δ/11 the first coefficients are 1/11 and −24/11; D = 11 gives 1 and −24, retaining the level prime.
- For the zero form D = 1 clears every coefficient, all equal to 0.
- For a constant α ∈ K, only a₀ = α can be nonzero; a positive integer clearing its algebraic denominator works, while D = 0 is excluded.

### 8.2 The unbounded-denominators theorem

**Theorem (Calegari–Dimitrov–Tang).** Let `f ∈ M_k(Γ)`, `Γ ≤ SL(2, ℤ)` of finite index,
`k ∈ ℤ`, with Fourier coefficients `a_m(f)` at `∞` (in `q^{1/w}`, `w` the strict width) such
that `D · a_m(f) ∈ ℤ` for all `m` and some `D ≠ 0`. Then there is a congruence subgroup
`Γ' ≤ SL(2, ℤ)` and `g ∈ M_k(Γ')` with `g = f` as functions on `ℍ`. Equivalently
(with 8.1): for `f` with rational coefficients, `f` is modular for a congruence subgroup iff
its coefficients have bounded denominators; and for a noncongruence `Γ` every
`f ∈ M_k(Γ) ∖ M_k(Γ^c)` with rational coefficients has unbounded denominators. The
coefficient field `ℚ` is the source's main statement; the source records that it holds with
`ℚ` replaced by any number field (its Remark 6.3.1), and the milestone states that form too,
as `∃ D ∈ 𝒪_K ∖ {0}, ∀ m, D a_m ∈ 𝒪_K`. The source's meromorphy-at-cusps theorem is supplied by ModularFormsPartII W6.3–W6.5.
Prove the transport: embed the native holomorphic form into its weak-form carrier;
compare the actual Fourier germs after enlarging a strict period (coefficients are
inserted at multiple exponents, with zeros elsewhere); apply the rational or number-field
supplier theorem; and transport holomorphy back along equality on ℍ. At each cusp,
passing between commensurable groups changes a local coordinate by a positive power,
so a pole cannot disappear on pullback. This gives the native `ModularForm` conclusion,
not merely a weak form with possible poles.

*Needs:* §§7.2, 8.1; ModularFormsPartII §1.2, §6.3, §6.4, §6.6. *Source:* Calegari–Dimitrov–Tang, *The unbounded denominators
conjecture*, Theorem 1.0.1 and Remark 6.3.1 (numbering of arXiv:2109.09040v4).

The signatures on native forms are `unbounded_denominators` and `unbounded_denominators_numberField`.

**Checks.**

- The zero form is the zero form on SL₂(ℤ); all cleared coefficients are 0.
- Δ/11 has a congruence extension and clearing denominator 11; demanding D coprime to the level would reject it.
- At a width-2 cusp, the width-6 expansion sends coefficients a₁,a₂ to exponents 3,6 and inserts zero at 1,2,4,5; boundedness is unchanged in both directions.

### 8.3 The Atkin–Swinnerton-Dyer congruences

**Hypothesis (Scholl's).** `(X(Γ̄), J)` has a model over `ℚ` in which the cusp `∞` is a
`ℚ`-rational point: in the vocabulary of 6.3, `ℚ` is a field of definition of the Belyi pair
(BelyiMaps 11.5) by a model in which the point of `X(Γ̄)` at `∞` is rational. A condition on
the coefficients of one form does not replace it. Under it, a `ℚ`-rational local parameter
`t` at `∞` has `q^{1/w} = κ t + O(t²)` for a constant `κ` with `κ^w ∈ ℚˣ` (`w` the width,
since `j = q^{−1} + ⋯` lies in `ℚ(X(Γ̄))`). In even weight use ±Γ, whose
form space is the same as Γ's and whose strict width is this projective width w.
Distinguish the original Fourier
coefficients a_m in q^(1/w) from the coefficients b_m in z = κ⁻¹q^(1/w):
`f = Σ a_m q^{m/w} = Σ b_m z^m`, so `b_m = κ^m a_m`.
The coordinate z belongs to ℚ[[t]] and starts with t, but need not equal t.
Thus a_m = u^m b_m with u = κ⁻¹ agrees with §7.5; the rational integral lattice
below is defined by the b_m, while the constant-coefficient ASD formula uses the a_m
(Scholl §5.2, Proposition 5.2, pp.69–70; §5.4, p.71).

For odd k, require in addition a ℚ-model of the signed weight-(k−2) coefficient system and
its cusp trivialization, obtained from a fine elliptic cover with descent data.
At an irregular marked cusp use the degree-two formal cusp cover and its rational
marked point; its parameter has the strict width. The coarse uniformizer has the
signed width and cannot serve as a strict-width parameter. For the odd-weight
assertion let h be the strict width of this signed datum, choose its algebraic
scaling constant κ ≠ 0, and use the same convention: a_m are the coefficients
in q^(1/h), and b_m = κ^m a_m are the coefficients in its rational formal
coordinate z = κ⁻¹q^(1/h), with C = κ^h ∈ ℚˣ. The transported formula below
uses this h and C also at an irregular cusp.
The coarse Belyi pair alone does not specify that sign or its possible quadratic
twist. Prove the even-weight descent from the pair, and the odd-weight comparison
for this additional datum; do not discard the central action on odd symmetric powers
(Li–Long–Yang, arXiv:math/0311287v3, §5, Proposition 5.1, pp.11–13).

**Theorem (Scholl).** Let `k ≥ 2`, let `Γ` have finite index with Scholl's hypothesis, and
`d := dim S_k(Γ)`. Then there is `M ≥ 1` such that `S_k(Γ)` has a basis with
rescaled coefficients b_m in ℤ[1/M]. Enlarge M to include the Fourier period h
and make C = κ^h a unit in ℤ[1/M] (h = w in the even-weight assertion).
There is a finite set of primes `T ⊇ {p ∣ M}`, depending only on the
model, signed datum and weight, such that for every prime `p ∉ T` there
are integers `A_1(p), …, A_{2d}(p)`, with `X^{2d} + A_1 X^{2d−1} + ⋯ + A_{2d}` having all
complex roots of absolute value `p^{(k−1)/2}` (so `A_{2d}(p) = ±p^{d(k−1)}`), such that for
every `f ∈ S_k(Γ)` with all b_m in ℤ[1/M] and every `m ≥ 1`

```text
|Σ_{i=0}^{2d} A_i(p) · a_{m p^{d−i}}(f)|_p ≤ p^{−(k−1)(1 + v_p(m))},   A_0(p) = 1.
```

For algebraic κ the norm of this formal expression has Scholl's prescribed
interpretation, rather than an arbitrary choice of a root of C in a p-adic field.
For p outside T, let γ_p be the unique element of 1 + pℤ_p with
`γ_p^h = C^(p−1)`. It exists because p does not divide h, C is a p-adic unit,
and C^(p−1) belongs to 1 + pℤ_p: apply `hensels_lemma` to X^h − C^(p−1)
at 1, where the derivative h has norm 1 and the polynomial value has norm less than 1.
Put r_i = m p^(d−i), interpreted as a rational
number. The precise assertion on the rational rescaled coefficients is

```text
|Σ_{0 ≤ i ≤ 2d, r_i ∈ ℕ} A_i(p) · γ_p^((m p^d − r_i)/(p−1)) · b_(r_i)(f)|_p
  ≤ p^{−(k−1)(1 + v_p(m))},   r_i = m p^(d−i).
```

The norm is the usual one on ℚ_p, normalized by |p|_p = p⁻¹. Every exponent in
this sum is a nonnegative integer: for integral r_i, m p^d = r_i p^i, so the
numerator is r_i(p^i − 1). Nonintegral indices contribute zero, and no fractional
power is evaluated. When κ is rational, γ_p = κ^(p−1), and the factor is exactly
κ^(m p^d − r_i). In that case multiplying the original coefficient sum by
κ^(m p^d), a p-adic unit, proves the equivalence directly. For general algebraic
κ, the γ_p formula specifies the branch in the original formal-coefficient
notation (Scholl §5.4, the interpretation following Theorem 5.4, p.71).

For `d = 1` this is the three-term congruence: an integer `A_p` with `|A_p| ≤ 2 p^{(k−1)/2}` and a sign
`ε_p ∈ {±1}` with

```text
|a_(mp) − A_p · a_m + ε_p · p^(k−1) · a_(m/p)|_p ≤ p^{−(k−1)(1 + v_p(m))}.
```

where `a_{m/p} := 0` if `p ∤ m`, with the same formal interpretation. On the b_m
this is `b_(mp) − A_p γ_p^m b_m + ε_p p^(k−1) γ_p^(m(p+1)/p) b_(m/p)`,
with the last summand omitted entirely when p does not divide m. For rational κ
its two factors become κ^(mp − m) and κ^(mp − m/p), respectively.
The sign is not pinned to `+1`: the source gives `A_{2d}(p)`
only through `|A_{2d}(p)| = p^{d(k−1)}`, the Atkin–Swinnerton-Dyer form carries a root of
unity `μ_p` there, and for a congruence `Γ` with `d = 1` the recurrence has `ε_p = χ(p)` for
the nebentypus `χ`. The integers `A_i(p)` are the coefficients of the characteristic
polynomial of geometric Frobenius on the cohomological realization constructed below;
in the coefficient theorem they are existentially quantified integers, and the statement is nonvacuous because the congruences must hold for
**all** `m` and all `f` simultaneously with a single `A_i(p)`. The congruence is a statement
about the coefficients `a_m` indexed by `m`; it is **not** the Hecke recurrence (7.4 shows
`Tₚ` need not act). For d = 1 on the standard congruence model with its usual
Fourier normalization, it reduces to the Hecke recurrence with A_p = a_p when a₁ = 1.
The coefficient theorem is an output of the following owned noncongruence comparison,
not a bibliographic input. Its arithmetic-model and parabolic-cohomology carriers are
not present at the pins, as recorded in the acceptance-file docstring.

**The noncongruence realization.** Over the field of definition, normalize the pullback
of a fine modular curve along J, pull back its universal elliptic curve and the
rank-two degree-one coefficient system, and form its (k−2)-nd symmetric power.
The parabolic space is the image of compactly supported H¹ in ordinary H¹;
construct the descent data for Γ, including the central sign in odd weight, and prove
independence of the fine cover and compatibility with pullback and trace. Its Betti
realization is S_k(Γ) ⊕ conjugate(S_k(Γ)), so has dimension 2d; in weight two it
is H¹ of X(Γ̄). The construction specializes ModularCurvesPartII §§14.1–14.4,
whose generic coefficient, boundary and comparison constructions are imported;
the noncongruence normalization and signed descent are owned here.

**The integral de Rham realization.** Construct the logarithmic Gauss–Manin connection
on that pullback, its symmetric powers and the parabolic de Rham image. Prove the
Eichler–Shimura comparison with the form space and the rational structure determined
by the chosen formal cusp coordinate. Construct a finite free lattice after a single
localization ℤ[1/M], retaining the denominator ideals of the descent projector and
of all cusp-coordinate maps before localization. Use CrystallineCohomology CR.2.3
and CR.DDR.6.11–CR.DDR.6.14 for smooth and logarithmic crystalline–de Rham comparison;
prove here that it identifies the actual parabolic images and their Frobenius actions,
not just ambient rational cohomology. In the integral comparison, include all
primes p ≤ k−1 in T: Scholl's Theorem 5.4, p.71, uses p > k−1 in this roadmap's
weight-k convention (the source writes the weight as k+2).

**The common Frobenius polynomial.** Prove independence of ℓ and equality of the
étale and crystalline characteristic polynomials for this descended realization,
using the geometric trace comparison on the fine cover and compatibility with its
projector. Prove that the polynomial is monic of degree 2d and lies in ℤ[X].
DeligneWeightsAndPurity §6.4 supplies purity of parabolic curve cohomology for
pure weight-(k−2) coefficients; identify our elliptic coefficient system with that
input, giving absolute values p^((k−1)/2). None of these claims is an assumption
on freely chosen integers Aᵢ.

**The Fourier comparison.** Prove that Cayley–Hamilton on the integral parabolic
realization implies the displayed congruence, with the denominator bound
(k−1)(1+v_p(m)), in Scholl's formal interpretation of a_m and the precise
γ_p formula on b_m = κ^m a_m. This is the noncongruence integral comparison of Scholl
§5, Theorem 5.4, with Li–Long §2, equation (2.4), p.5; it is a target here on
the constructed lattice. The same Frobenius polynomial supplies the A_i for every
form in the rescaled integral lattice and every m; changing the Fourier coordinate
changes the displayed coordinate factors, not this polynomial. The exceptional set
is determined by the models, descent and weight, not chosen
separately for a form or a coefficient.

**Checks.**

- At d = 0 the space and its parabolic realization are zero, H_p = 1 and the
  coefficient sum is a_m(0) = 0; its p-adic norm is 0.
- At d = 1, H_p = X² − A_p X + ε_p p^(k−1) yields exactly
  a_(mp) − A_p a_m + ε_p p^(k−1)a_(m/p); at p ∤ m the last term is 0.
  At p = 2, k = 12 on Δ, A₂ = −24 and ε₂ = 1: −24 − (−24)·1 + 2048·0 = 0.
- With t = 1/(2j), κ = 2 and f = Δ/2, the q/2 coefficients are b₁ = 1
  and b₁₁ = 547442688, while A₁₁ = 534612. The untwisted difference is
  546908076 = 11 · 49718916 with 11 not dividing 49718916, so its valuation is 1,
  below the required 11. The transported difference is
  547442688 − 2¹⁰ · 534612 · 1 = 0, whose valuation is infinite. At p = 13,
  within Scholl's stated weight range, A₁₃ = −577738 and b₁₃ = −2366414848;
  the untwisted difference −2365837110 has valuation 1, whereas
  b₁₃ − 2¹²A₁₃b₁ = 0. Thus the discrepancy also occurs beyond the weight cutoff.
- At p = 3, m = 1, d = 2, the integral indices are 9, 3, 1; the transported
  sum is b₉ + A₁ γ₃³ b₃ + A₂ γ₃⁴ b₁. For rational κ these factors are
  κ⁶ and κ⁸. The indices 1/3 and 1/9 contribute zero; for κ = 1 both factors are 1.
- For h = 2, C = 2 and p = 3, the distinguished root is γ₃ = −2:
  (−2)² = 4 = C^(p−1) and −2 ≡ 1 modulo 3. The other root 2 is not in
  1 + 3ℤ₃. Thus replacing γ₃ by κ² = 2 for κ = √2 would choose the wrong branch.
- At p = 2, h = 1, C = 3, γ₂ = 3 lies in 1 + 2ℤ₂ and solves γ₂ = C.
  Dropping p ∤ h would admit h = 2, C = 3, where every odd square is 1 modulo 8
  and cannot equal 3; inclusion of the width primes in M excludes this case.
- Geometric Frobenius on ℚ_ℓ(−1) has eigenvalue p; on a pure weight-one
  rank-two H¹ its determinant is p, fixing the convention. Arithmetic inverse
  Frobenius would give p⁻¹ and would fail the k = 2 determinant check.
- On an odd symmetric power, −I acts by −1; on an even one it acts by +1.
  Taking invariants of the wrong full deck action can therefore turn a nonzero
  odd-weight realization into zero. The signed descent datum excludes that model.

*Needs:* §§6.3, 7.2–7.3, 7.5; Mathlib `hensels_lemma`;
ModularCurvesPartII §§14.1–14.4;
CrystallineCohomology CR.2.3, CR.DDR.6.11–CR.DDR.6.14; DeligneWeightsAndPurity §6.4. *Source:* Atkin–Swinnerton-Dyer 1971 (the conjecture and the
examples); Scholl 1985, §5 (the theorem); Li–Long, arXiv:1303.6228v3, §2, p.5 (the even-weight statement with its hypotheses,
the root of unity `μ_p`, and `p > k − 2`, absorbed here into `T`); Li–Long–Yang 2005.

### 8.4 Examples with `d = 1`

For each of the four index-`7` noncongruence classes, `dim S_4(Γ̄) = 1` (7.3 with
`g = 0, ε₂ = ε₃ = 1, ε∞ = 2`: `−3 + 1 + 1 + 2 = 1`); and `dim S_4 = 2` for the four
index-`8` level-`8` classes (`g = 0, ε₂ = ε₃ = 2, ε∞ = 1`: `−3 + 2 + 2 + 1 = 2`). Scholl's
hypothesis holds for the classes with widths `{4, 3}` and `{5, 2}`: each is the only class
of index `7` with its cusp widths, so its dessin is fixed by every automorphism of `ℂ`
(field of moduli `ℚ`, BelyiMaps 11.3); its automorphism group `N(Γ̄)/Γ̄` is trivial (`Γ̄` is
not normal, of prime index), so `ℚ` is a field of definition (11.6); and its two cusps have
different widths, so each is a rational point. For these two 8.3's `d = 1` statement applies
to `S_4`. It does **not** apply to the two classes with widths `{6, 1}`: they are each
other's mirror (2.4), the mirror `τ ↦ −τ̄` induces complex conjugation on the Belyi pair
since `j` has rational coefficients, and they are not conjugate, so complex conjugation
moves the dessin and the field of moduli is not `ℚ`. The milestone is the `finrank`
equalities and the applicability of 8.3 to the classes `{4, 3}` and `{5, 2}`; the numerical
verification of a congruence for a specific `p` is an acceptance check of the LMFDB layer,
not a theorem of this roadmap.

*Needs:* 2.4, 6.3, 7.3, 8.3.

### Examples

Δ/11 clears its denominator by 11; the zero cusp space has Frobenius polynomial 1. In dimension one the polynomial produces the three-term ASD relation.

### Dependencies

Layer 7 and §6.3; AlgebraicModularFormsAndSerreWeights §2.9; ModularFormsPartII W6.3–W6.5; the cohomological supplier contracts for §8.3.

## Layer 9: the LMFDB invariant layer

### 9.1 The LMFDB columns and the intrinsic label prefix

Each item names the LMFDB column it realizes and its mathematical definition.

- **`noncong_modular_curve`.** `psl2z_index` — `Γ̄.index` (0.4, 1.1). `permS`, permR,
  `permT` — 1.1, read through the opposite convention (Conventions): a row satisfies
  permR = permT * permS in `Equiv.Perm` and gives the modular triple
  `(permS * permT, permS, permT⁻¹)`. Its geometric Belyi triple is the mirror
  `(permS * permT⁻¹, permS, permT)` by §6.2, so the infinity permutation of
  the geometric cover is the row's permT itself. `genus` — 2.3. `n_c` — `cuspCount`
  (2.1). `n_e2`, `n_e3` — 2.2. `cusp_widths` — `cuspWidths` (2.1). `is_congruence` —
  `IsCongruenceSubgroup (lift Γ̄)`, decided by 4.2 and certified by 3.5 or 4.3.
  `monodromy_group` — the monodromy group of 1.1 as a permutation group of degree `n` up
  to conjugacy in `Sₙ`, with its transitive-group label for `n ≤ 5` (6.2); the `nTk` name
  in larger degrees is a table convention and not a target.
  `passport_reps`, `passport_embeddings`, `belyi_map`, `K`, `L`, `v_L` — the Belyi pair of
  6.3, consumed from BelyiMaps. `elliptic_curve`, `hyperelliptic_curve` — models, not owned
  here. `label`, `friends` — not targets.
- **`noncong_modular_form_space`.** `weight` — `k`; `dim` — 7.3; `mf_curve` — the curve
  above.
- **`noncong_modular_form`.** `weight`; `cusp_width` — `w` of 7.2 at `∞`; `valuation` — the
  order at `∞` (7.2); `coefficient_numerators`, `coefficient_denominators`, `K` — the
  factors `b_m ∈ K` of the presentation `a_m = u^m b_m` of the coefficients at `∞` (7.5).
  8.2 speaks of the `a_m`: they have bounded denominators exactly on the congruence part,
  and the stored `b_m` differ from them by the powers `u^m`. `u`, `u_str`, `v` — the
  rescaling constant and the embedding data of the LMFDB's presentation of `K`, a database
  convention, not a target.
- **The intrinsic label prefix.** A `noncong` label is the signature
  `(psl2z_index, genus, n_c, n_e2, n_e3)` followed by a passport index and a Galois-orbit
  letter (Berghaus–Monien–Radchenko's labels, e.g. `15_1_2_1_0_2_a`), so
  labelPrefix Γ̄ := (psl2z_index, genus, n_c, n_e2, n_e3), with `n_c = cuspCount` of 2.1:
  a conjugacy invariant and a mirror invariant. The cusp widths enter the label only through
  the passport index, which is enumerative and not a target. The prefix does
  **not** determine the conjugacy class (not even the finer invariant vector of 2.4 does),
  which is why the label needs the enumerative tail. Nor does it determine the level (the
  prefix `(7, 0, 2, 1, 1)` is shared by the four index-`7` noncongruence classes, of levels
  `6, 6, 10, 12`) or the congruence flag (the index-`8` quadruple with prefix
  `(8, 0, 1, 2, 2)`, two congruence and two not, which share even the invariant vector).

*Needs:* Layers 1–8.

**Checks.**

- The full group has intrinsic prefix (1,0,1,1,1).
- The four index-7 noncongruence classes share prefix (7,0,2,1,1), while their levels are 6,6,10,12.
- The four index-8 classes with prefix (8,0,1,2,2) have the same widths {8}, but two pass Hsu and two fail.

### Examples

The prefixes (7,0,2,1,1) and (8,0,1,2,2) in §9.1 distinguish neither all conjugacy classes nor all levels and congruence flags.

### Dependencies

Layers 1–8; no subsequent roadmap supplies a construction used here.

## Downstream consumers

AdelicImagesAndModularCurves compares the congruence finite-quotient data with its
adelic curve data; it is a consumer of that comparison, not a supplier here.
The noncongruence curve and form tables consume the intrinsic invariants of Layer 9.
Belyi-map applications consume the identification in §6.2 with its stated orientation.

## Worked examples (acceptance criteria)

Permutations are in the pinned convention (left cosets, functions composed right to left;
`permS = σ1`, `permT = σinf`, permR = permS · permT, `σ0 = permS · permT⁻¹`), on `{1, …, n}`,
base coset `1` unless stated; an LMFDB row of the same subgroup is in the opposite convention
(Conventions). Every number below was recomputed from the permutations and
checked against an independent computation of the same group.

- **`PSL₂(ℤ)` itself** (`n = 1`): all permutations trivial; `ε₂ = ε₃ = 1`, `cuspWidths = {1}`,
  `genus = 0`, level `1`, congruence; `12·0 + 3 + 4 + 6 = 13 = 12 + 1` (2.3). Its Farey symbol
  has `x = [0]`, sides `(−∞, 0)` even and `(0, ∞)` odd, `r = 0`, with generators `S̄` (5.2's
  `g_even` for `a/b = −1/0`, `c/d = 0/1` is `S⁻¹`) and `Ū` (`g_odd` for `0/1`, `1/0` is
  `!![0, 1; −1, 1] = −U`): `index + 6 = 0 + 3 + 4 = 7`, `t = 1`, `g = (0 + 1 − 1)/2 = 0`,
  width `= 0 + (0 + 0)/1 + 1 = 1` (5.4).
- **The index-`2` subgroup** `Γ̄² = ker(PSL₂(ℤ) → ℤ/2)`: `permS = (1 2)`, permR = (),
  `permT = (1 2)`; `ε₂ = 0`, `ε₃ = 2`, widths `{2}`, `g = 0`, level `2`, congruence (the
  unique class of index `2`, 1.3).
- **`Γ̄₀(2)`** (`n = 3`, cosets `ℙ¹(ℤ/2) = {(0:1), (1:0), (1:1)}` numbered `1, 2, 3`; the base
  coset of `Γ̄₀(2)` is point `2`): `permS = (1 2)`, permR = (1 3 2), `permT = (1 3)`,
  `σ0 = (1 3 2)`; `ε₂ = 1`, `ε₃ = 0`, widths `{2, 1}`, `g = 0`, level `2`, congruence.
  Farey symbol `x = [0, 1]`, pairings `(free 1, even, free 1)`: `index + 6 = 6 + 3 = 9`,
  `t = 2`, `g = (1 + 1 − 2)/2 = 0`; the even generator of side `(0, 1)` is
  `!![−1, 1; −2, 1] = −!![1, −1; 2, −1]`, trace `0`, and the free generator of the ordered pair
  `(−∞, 0) ∼ (1, ∞)` is `−T`; the free pair identifies `∞ ∼ ∞` and `0 ∼ 1`, the even side
  identifies `0 ∼ 1`, so the vertex classes are `{∞}`, of width `x_1 − x_0 = 1`, and `{0, 1}`,
  of width `(0 + 1)/1 + (1 + 0)/1 = 2`.
- **The other index-`3` class**, `permS = ()`, permR = (1 2 3), `permT = (1 2 3)`: `ε₂ = 3`,
  `ε₃ = 0`, widths `{3}`, `g = 0`, level `3`, congruence (the preimage of the Klein
  four-group of `PSL₂(ℤ/3) ≅ A₄`); together with `Γ̄₀(2)` it exhausts index `3`.
- **`Γ̄₀(4)`** (`n = 6`): `permS = (1 2)(3 5)(4 6)`, permR = (1 5 2)(3 4 6),
  `permT = (1 3 6 5)`; `ε₂ = ε₃ = 0`, widths `{4, 1, 1}`, `g = 0`, level `4`, congruence;
  `dim M_2 = −1 + 0 + 0 + 3 = 2`, `dim S_2 = 0`.
- **`Γ̄(2)`** (`n = 6`, cosets `PSL₂(ℤ/2) ≅ S₃`): `permS = (1 3)(2 5)(4 6)`,
  permR = (1 4 5)(2 6 3), `permT = (1 6)(2 4)(3 5)`; widths `{2, 2, 2}`, `ε₂ = ε₃ = 0`,
  `g = 0`; Farey symbol `x = [0, 1, 2]`, pairings `(free 2, free 1, free 1, free 2)`:
  `index + 6 = 12`, `t = 3`, `g = (2 + 1 − 3)/2 = 0`, generators `−T²` and `−!![3, −2; 2, −1]`, with the same projective images as their negatives.
- **Index `6`, all eight classes** (1.3), by `(ε₂, ε₃, widths, g)`: `(4, 0, {6}, 0)`,
  `(2, 0, {5, 1}, 0)`, `(2, 0, {3, 3}, 0)`, `(2, 0, {4, 2}, 0)`, `(0, 3, {6}, 0)`,
  `(0, 0, {4, 1, 1}, 0) = Γ̄₀(4)`, `(0, 0, {6}, 1)` (the commutator subgroup, the unique
  genus-one class of index `≤ 7`), `(0, 0, {2, 2, 2}, 0) = Γ̄(2)`. All eight are congruence
  (4.2), consistent with 3.5: their levels `6, 5, 3, 4, 6, 4, 6, 2` all have `6 ∣ |Q_N|`.
- **`Γ̄₀(11)`** (`n = 12`, cosets `ℙ¹(ℤ/11)` numbered `(0:1) = 1`, `(1:0) = 2`, `(1:x) = x + 2`;
  base coset `2`): `permS = (1 2)(3 12)(4 7)(5 9)(6 10)(8 11)`,
  permR = (1 12 2)(3 11 7)(4 6 9)(5 8 10), `permT = (1 3 8 6 5 11 4 10 9 7 12)`;
  `ε₂ = ε₃ = 0` (`−1` and `−3` are non-squares mod `11`), widths `{11, 1}`, `g = 1`
  (`12 + 0 + 0 + 12 = 24 = 12 + 12`), level `11`, congruence; `dim S_2 = 1` and
  `dim S_4 = 2`, the space of the elliptic curve `11.a`. Farey symbol `x = [0, 1/3, 1/2, 2/3, 1]`,
  pairings `(free 1, free 2, free 3, free 2, free 3, free 1)`, `r = 3`: `index + 6 = 18`,
  classes `{∞}` and `{0, 1/3, 1/2, 2/3, 1}`, `g = (3 + 1 − 2)/2 = 1`, widths `1` and
  `3 + 1 + 3 + 1 + 3 = 11`; the free generator of the pair `(0, 1/3) ∼ (1/2, 2/3)` is
  `!![−7, 2; −11, 3]` and that of `(1/3, 1/2) ∼ (2/3, 1)` is `!![−8, 3; −11, 4]`.
- **Index `7`: the six classes** (1.3), the smallest index with a noncongruence subgroup.
  Two congruence classes, mirror images of each other, with `(ε₂, ε₃, widths, g) =
  (3, 1, {7}, 0)`, level `7`: `permS = (3 4)(5 6)`, `permR = (1 2 3)(4 5 7)`,
  `permT = (1 2 4 6 5 7 3)`, and `permS = (3 4)(6 7)`, permR = (1 2 3)(4 5 6),
  `permT = (1 2 4 5 7 6 3)` (preimages of the two classes of `S₄ ≤ PSL₂(F₇)`, Hsu's odd
  test at `N = 7` holds). Four **noncongruence** classes, all with `ε₂ = ε₃ = 1`,
  `g = 0`, two cusps:
  - widths `{6, 1}`, level `6`: `permS = (2 3)(4 5)(6 7)`, permR = (1 2 4)(5 6 7),
    `permT = (1 3 2 5 7 4)`;
  - widths `{6, 1}`, level `6`: `permS = (2 3)(4 6)(5 7)`, permR = (1 2 4)(3 5 7),
    `permT = (1 3 7 2 6 4)` — the mirror of the previous class and not conjugate to it
    (2.4);
  - widths `{4, 3}`, level `12`: `permS = (2 3)(4 5)(6 7)`, permR = (1 2 4)(3 5 6),
    `permT = (1 3 4)(2 5 7 6)`, self-mirror; Farey symbol `x = [0, 1, 2]`, pairings
    `(even, free 1, odd, free 1)`: `index + 6 = 6 + 3 + 4 = 13`, classes `{∞, 0}` of width
    `2 + 1 = 3` and `{1, 2}` of width `2 + 1 + 1 = 4` (the odd side contributes `1`),
    generators `S`, `!![3, −1; 1, 0]`, `!![−4, 7; −3, 5]`;
  - widths `{5, 2}`, level `10`: `permS = (2 3)(4 6)(5 7)`, permR = (1 2 4)(3 5 6),
    `permT = (1 3 7 5 4)(2 6)`, self-mirror.
  Each is noncongruence by the order obstruction (3.5): `7 ∤ 72 = |Q_6|`,
  `7 ∤ 360 = |Q_10|`, `7 ∤ 576 = |Q_12|`. Their monodromy groups are
  `AGL₁(𝔽₇) = C₇ ⋊ C₆` (order `42`, solvable) for the two level-`6` classes and `S₇` for the
  classes of levels `12` and `10`, whose composition factor `A₇` gives the composition-factor
  obstruction of 3.5 as a second proof; the two congruence classes have monodromy group
  `PSL₂(𝔽₇)` of order `168`, and `7 ∣ 7`. Hsu's mixed test (B1)–(B7) fails on each
  of the four. For each of the four, `dim M_2 = 1`, `dim S_4 = 1`, `dim S_6 = 2` (7.3, 8.4).
- **Index `8`: the seven classes.** `(0, 2, {7, 1}, 0) = Γ̄₀(7)` (`permS = (1 2)(3 8)(4 5)(6 7)`,
  permR = (1 8 2)(3 7 5), `permT = (1 3 6 7 4 5 8)` on `ℙ¹(ℤ/7)`), `(0, 2, {4, 4}, 0)` of
  level `4`, `(0, 2, {6, 2}, 0)` of level `6`, all congruence; and **four classes with the
  same invariant vector** `(2, 2, {8}, 0)`, level `8`:
  - congruence: `permS = (2 3)(4 6)(5 7)`, permR = (1 2 4)(3 5 8),
    `permT = (1 3 7 5 8 2 6 4)`; and `permS = (2 3)(4 5)(7 8)`, permR = (1 2 4)(5 6 7),
    `permT = (1 3 2 5 6 8 7 4)`;
  - noncongruence: `permS = (3 4)(5 6)(7 8)`, permR = (1 2 3)(4 5 7),
    `permT = (1 2 4 6 5 8 7 3)`; and `permS = (2 3)(4 5)(6 7)`, permR = (1 2 4)(5 6 8),
    `permT = (1 3 2 5 7 6 8 4)`.
  Here `8 ∣ 192 = |Q_8|`, so the index form of 3.5 is silent; its monodromy forms are
  not: the two noncongruence classes have monodromy group `PGL₂(𝔽₇)`, of order `336 ∤ 192` and
  with composition factor `PSL₂(𝔽₇)`, `7 ∤ 8`, while the two congruence classes have monodromy
  group `GL₂(𝔽₃)` of order `48 ∣ 192`. Hsu's relation (A1) at `N = 8` fails for the
  two noncongruence classes and all of (A1)–(A3) hold for the two congruence ones; the
  witness `!![73, −32; 16, −7] ∈ Γ(8)` sends the base coset of the first noncongruence
  class to coset `6` (4.3); its congruence closure is all of `PSL₂(ℤ)` (3.4). For all four,
  `dim M_2 = 0`, `dim S_4 = 2`, `dim M_4 = 3`.
- **Hsu's degree-10 example.** Hsu, Example 1.1, p.1352, specifies
  E = (1 2)(3 4)(5 6)(7 8)(9 10), V = (1 3 5)(2 7 4)(6 8 9),
  and L = (1 4)(2 5 9 10 8)(3 7 6). Its cusp widths are {2,5,3}, so its
  level is 30; ε₂ = 0, ε₃ = 1 and c = 3 give 12g + 4 + 18 = 12 + 10,
  hence g = 0. It is noncongruence: Hsu's Example 2.5, p.1353, shows that
  L² and R_H¹⁵ do not commute; the mixed test of §4.2 also fails.
- **Boundary checks.** (i) The pair (permS, permR) = ((1 2), (1 2 3)) on three points has
  `permS² = 1`, `permR³ = 1` and is transitive, so it **is** a class: index `3`,
  permT = permS · permR = (2 3), a relabeling of `Γ̄₀(2)`; whereas `((1 2), (1 2 3 4))` is
  rejected by `permR³ ≠ 1`, and `((1 2), (3 4 5))` on five points is rejected by
  intransitivity (its two orbits give the index-`2` subgroup and the index-`3` normal
  subgroup, not a subgroup of index `5`).
  (ii) The number `ε₂ = 3` at index `3` is consistent with `ε₂ ≡ n (mod 2)` and `ε₂ = 2` at
  index `3` is rejected by 2.2. (iii) A cusp-width multiset not summing to the index is
  rejected by 2.1. (iv) `cuspWidths` with lcm `12` at index `7` shows `N ≤ n` is false (3.1).
  (v) The lift witness of 3.3(iii): a subgroup `Γ ≤ SL₂(ℤ)` with `±Γ = Γ₀(6)` and `-1 ∉ Γ`
  that is not congruence, while `Γ₀(6)` is.

## Scope and ownership

### Owned here

- The identification `Δ(3, 2, ∞) ≅ PSL₂(ℤ)` of the modular group with a triangle group, with
  the generators `S`, `T`, R = ST, `U = ST⁻¹` pinned (Layer 0).
- The **coset dictionary** between finite-index subgroups `Γ̄ ≤ PSL₂(ℤ)` and transitive
  permutation triples `(σ_U, σ_S, σ_T)` with `σ_U³ = σ_S² = 1`, `σ_T σ_S σ_U = 1`, with
  conjugacy of subgroups corresponding to simultaneous conjugation of the permutations
  (Millington), and finiteness of its classes at fixed index (Layer 1).
- The **invariants read from permutations**: cusp widths, number of cusps, elliptic points of
  orders two and three, genus, the monodromy group `PSL₂(ℤ)/core(Γ̄)`, and the theorems
  identifying each with its analytic counterpart on `Γ̄\ℍ` (Layer 2).
- The permutation interpretation of the geometric level, its comparison with signed and
  strict widths, the congruence closure and finite-quotient obstructions (Layer 3).
  ModularFormsPartII W1.3, W1.5–W1.6 and W1.8 own geometric level, intersection/core
  laws and signed Wohlfahrt. The strict-level extension retains signs in SL₂(ℤ): the
  strict level, its intersection and normal-core laws, and the strict form of Wohlfahrt's
  theorem (`wohlfahrt_strict`) for subgroups that need not contain `−1`.
- **Hsu's congruence criterion** as a finite list of relations on the permutation pair, with the
  Hamilton–Loeffler extension to subgroups of `SL₂(ℤ)` (Layer 4).
- **Farey symbols**: the datum, its generators, Kulkarni's correspondence, and the invariant
  formulas, with the translation to and from the permutation triple (Layer 5).
- The modular curve `X(Γ̄)` of an arbitrary finite-index `Γ̄` as a **Belyi cover** of
  `X(1) ≅ ℙ¹`, with the theorem that its positive-loop monodromy triple is the mirror of the modular triple of `Γ̄`
  (Layer 6).
- **Modular forms on finite-index subgroups**: the cusp expansions in `q^{1/w_c}` at every cusp,
  the dimension formulas for `M_k(Γ)` and `S_k(Γ)` at every finite-index `Γ` (ModularForms
  Layer 10C's argument, which that layer runs for congruence subgroups), the congruence
  closure's role, the double-coset operators `Tₚ` on `M_k(Γ)` and Berger's theorem on them
  (Layer 7).
- **Bounded denominators** for congruence forms with coefficients in a number field, the
  statement of the **unbounded-denominators theorem** on this roadmap's carrier, and the
  **Atkin–Swinnerton-Dyer congruences** (Layer 8).
- The **LMFDB invariant layer** for the `noncong` tables: every column of
  `noncong_modular_curve`, `noncong_modular_form_space` and `noncong_modular_form` that is a
  mathematical invariant, and the intrinsic label prefix (Layer 9).

### Consumed, not redefined

- From Mathlib: everything under *From Mathlib* in Exact supplier contracts. In particular `IsCongruenceSubgroup`
  is Mathlib's predicate `∃ N ≠ 0, Gamma N ≤ Γ` on `Subgroup SL(2, ℤ)`; the projective notion
  is `IsCongruenceSubgroup (±Γ̄)` for the preimage `±Γ̄`, never a second predicate.
- From the permutation-triple library built to the Belyi maps roadmap (Layers 0.1–0.7, 2.5,
  3.1, 4.1–4.2): `TauCeti.PermutationTriple` with its relation `σinf * σ1 * σ0 = 1`, the
  relabeling action and `Equivalent`, `IsoClass`, `monodromyGroup`, `IsConnected`,
  `automorphismGroup`, `TauCeti.orbitCount`, `eulerChar`, `genus`, `cycleCounts`,
  `orderTriple`, `connectedTriples`/`isoClasses`, `TauCeti.TriangleGroup` with
  `lift`, `rotate`, `toPerm`, `permutationTripleEquiv`, `cosetTriple`,
  `comap_stabilizer_toPerm_cosetTriple`, `ker_toPerm_cosetTriple`,
  `equivalent_cosetTriple_of_comap_stabilizer_eq`; and `IsCoveringMap.monodromyTriple` with
  `TauCeti.ThricePuncturedSphere.permutationTriple`. The modular triple of Layer 1 is
  `cosetTriple` transported along the isomorphism of Layer 0; no second triple carrier is
  introduced.
- From the Fuchsian orbifolds roadmap (Layers 0, 3, 4, 5): the effective action of
  `PSL(2, ℝ)`, `Subgroup.CuspDatum` with its `width`, `CuspOrbit`, the width ratio
  `exists_width_eq_nat_mul` for a finite-index inclusion, `CompactifiedQuotient`, its compact
  Riemann-surface structure, the finite-index map `X(Γ̄') → X(Γ̄)` with its degree, elliptic
  and cusp local multiplicities, and Riemann–Hurwitz. The embedding `PSL(2, ℤ) → PSL(2, ℝ)`
  is Tau Ceti's `psl2zToPSL2R`, discrete by `TauCeti.Topology.Algebra.Matrix.ProjectiveSpecialLinearGroup`.
- From the modular forms roadmap: the carrier conventions of its *Standing hypotheses*; its
  Layer 1 valence formula and order dictionary, which quantify over every finite-index `Γ`
  (orders at cusps read in the width parameter, the errata convention at irregular cusps);
  its Layer 3 Petersson product on `S_k(Γ)`, built there for every finite-index subgroup; its
  Layer 10B Riemann–Roch chain and genus comparison
  `the analytic/topological genus comparison of ModularForms Layer 10B`, stated for compact Riemann surfaces;
  its Layer 10C automorphy line bundle and dimension formulas, which that layer proves for
  congruence subgroups and 7.3 extends to every finite-index `Γ`; its Layers 0, 3, 4 and 8
  (Eisenstein series, newform decomposition, algebraic-integer coefficients) for 8.1; its
  Layer 2 operators `Tₚ` on `M_k(Γ₁(N))`, the comparison point of 7.4's operator;
  and, landed in Tau Ceti, `TauCeti.ModularForm.sturm_bound_finiteIndex`,
  `sturm_bound_finiteIndex_SL2Z`, `eq_of_sturm_bound`,
  `finiteDimensional_modularForm_finiteIndex`, `finiteDimensional_cuspForm_finiteIndex`, and
  `Subgroup.integerCuspWidth` with `T_pow_mem_iff` and `isCusp_infty_of_finiteRelIndex`.
- From the Belyi maps roadmap, beyond the library above: its Layer 1 passports
  (`PassportSpec`, `passportOf`, `passportSize`), its Layer 2 dessins and the branch-point
  action, its Layers 5–6 (the thrice-punctured sphere, peripheral loops, the monodromy triple
  of a finite cover), and the Belyi pairs its Layers 8–11 specify for its successors: the
  analytic Belyi pair (8.4) and analytic Riemann existence (8.6), owned by
  `BelyiAnalyticCovers`; the algebraic Belyi pair (9.1), algebraization (9.5), descent to a
  number field (10.7), the field of moduli (11.3) and fields of definition (11.5, 11.6), owned
  by `BelyiAlgebraicAndDescent`. Layer 6 here instantiates them at the map
  `j/1728 : X(Γ̄) → ℙ¹`.
- From Mathlib, for odd weight: `ModularForm.eq_zero_of_neg_one_mem` (`M_k(Γ) = 0` for odd
  `k` when `-1 ∈ Γ`), for every `Γ` with `HasDetOne`.
- From the [algebraic modular forms and Serre weights
  roadmap](../AlgebraicModularFormsAndSerreWeights/README.md), §2.9, *All-prime bounded
  denominators*: `TauCetiRoadmap.AlgebraicModularFormsAndSerreWeights.KatzModularForms.boundedDenominators`, bounded denominators at every
  prime for a form on Mathlib's `ModularForm` carrier on a subgroup containing `Gamma N` with
  rational coefficients in its width-`N` expansion. It is the rational case of 8.1.
- From the polynomial Galois groups roadmap: `fullCycleType`, `TransitiveGroupLabel` and the
  reference subgroups for degrees `≤ 5` (its Layer 6), used to name the monodromy group of a
  modular triple of small degree.

### Not owned here

- **Congruence subgroups as open subgroups of `SL₂(Ẑ)` and `GL₂(Ẑ)`**, the LMFDB's
  `gps_sl2zhat`/`gps_gl2zhat` tables and the `psl2level`, `psl2index` columns of
  `modcurve`: the adelic-images roadmap `AdelicImagesAndModularCurves` (the `psl2label` string
  itself is not a target). For a congruence
  `Γ̄` of level `N` the data agree with the data computed here (Layer 2 states the comparison
  as a theorem through the image of `Γ̄` in `Q_N`), and the comparison is the only
  contact.
- **Labels**: the enumerative tail of every `noncong` label — the index of a subgroup among
  those sharing its invariants, the ordering of cusps and of passport representatives, the
  canonical choice of a permutation pair inside a conjugacy class — is not a target. Layer 9
  states the intrinsic prefix only. Likewise the `nTk` name of the monodromy group: the
  mathematical content of the `monodromy_group` column, the monodromy group of 1.1 as a
  permutation group of degree `n` up to conjugacy in `Sₙ`, is a target in every degree, and
  for `n ≤ 5` it is named by the reference family of PolynomialGaloisGroups Layer 6; in
  larger degrees the `nTk` numbering is a convention of the transitive-group tables and is
  not a target.
- **Plane models** of `X(Γ̄)` (the `elliptic_curve`, `hyperelliptic_curve` columns): the
  elliptic-curves and hyperelliptic-curves roadmaps own the models; Layer 6 supplies the
  curve as a compact Riemann surface with a Belyi map, and the Belyi maps roadmap's Layers
  10–11 (its successor `BelyiAlgebraicAndDescent`) own the descent of that map to a number
  field.
- **Hecke theory, newforms, L-functions and the dimension formulas** for congruence
  subgroups: ModularForms. Tau Ceti supplies the general double-coset action; this roadmap proves its
  congruence-closure factorization (7.4), and
  extends the dimension formulas to finite-index `Γ` by ModularForms' own argument (7.3).
- **The hyperbolic geometry**: fundamental domains, Poincaré's polygon theorem, cusp data,
  the compactification and Riemann–Hurwitz: FuchsianOrbifolds. Farey symbols (Layer 5) are a
  combinatorial presentation whose polygon is handed to that roadmap's Layer 2 for the
  presentation theorem.
- Executable enumeration, word reduction and conversion procedures are outside the scope.
  Layers 1, 4 and 5 state finite-action classification, relation criteria and existence.
- **The proof of the unbounded-denominators theorem**: ModularFormsPartII W6.3–W6.5
  owns it on weak forms. Section 8.2 owns the transport to native holomorphic forms,
  including the expansion and cusp-holomorphy comparison.
- **Modularity of Scholl representations** is outside the scope. Section 8.3 owns their
  noncongruence realization, descent and integral Fourier comparison needed for ASD;
  generic étale and crystalline cohomology remain with their named suppliers.
- The Rademacher–Dennin–Thompson finiteness of congruence subgroups of a given genus, the
  asymptotic count of subgroups of index `n`, and the classification of genus-zero
  congruence subgroups (Sebbar, Cummins–Pauli) are not targets; the enumeration of Layer 1
  is at fixed index.

## Exact supplier contracts

### From Mathlib

| Need | Mathlib |
| --- | --- |
| the groups | `Matrix.SpecialLinearGroup (Fin 2) ℤ`, `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ` with notations `SL(2, ℤ)`, `PSL(2, ℤ)`; `Subgroup.center`, `Matrix.SpecialLinearGroup.mem_center_iff`; `QuotientGroup.mk'` |
| generators | `ModularGroup.S`, `ModularGroup.T`, `coe_S`, `coe_T`, `coe_T_zpow`, `S_mul_S_eq`, `S_inv`, `T_S_rel`, `SpecialLinearGroup.SL2Z_generators : closure {S, T} = ⊤`; `ModularGroup.exists_eq_T_zpow_of_c_eq_zero` |
| congruence subgroups | `CongruenceSubgroup.Gamma`, `Gamma0`, `Gamma1`, `Gamma_mem`, `IsCongruenceSubgroup`, `isCongruenceSubgroup_trans`, `Gamma_is_cong_sub`, `Gamma_normal`, `conj_cong_is_cong`, `conjGL` |
| index | `Subgroup.index`, `index_eq_card`, `index_comap_of_surjective`, `index_map_eq`, `index_map_of_injective`, `relIndex`, `FiniteIndex`, `IsFiniteRelIndex`, `normalCore`, `normalCore_eq_ker`, `finiteIndex_normalCore` |
| actions | `MulAction.quotient` (the left action on `G ⧸ H`), `MulAction.stabilizer_quotient`, `MulAction.IsPretransitive`, `MulAction.orbitRel`, `ConjAct` |
| permutations | `Equiv.Perm`, `cycleType`, `cycleType_conj`, `sum_cycleType`, `card_cycleType_eq_one`, `cycleOf`, `support`, `orderOf`, `Equiv.Perm.exists_with_cycleType_iff` |
| composition factors | `Subgroup.IsSubnormal`, `IsSimpleGroup`, `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple` (`PSL₂(𝔽_q)` simple for `q ≥ 4`), `alternatingGroup.isSimpleGroup` |
| presentations | `PresentedGroup`, `PresentedGroup.toGroup`, `FreeGroup`, `Monoid.CoprodI`, `Monoid.CoprodI.lift_injective_of_ping_pong` |
| cusps | `IsCusp`, `isCusp_SL2Z_iff`, `Subgroup.IsArithmetic.isCusp_iff_isCusp_SL2Z`, `CuspOrbits` with its `Finite` instance, `cosetToCuspOrbit`, `surjective_cosetToCuspOrbit`, `Subgroup.strictPeriods`, `periods`, `strictWidthInfty`, `widthInfty`, `IsRegularAtInfty`, `relIndex_strictPeriods`, `strictWidthInfty_SL2Z` |
| arithmetic subgroups | `Subgroup.IsArithmetic`, the instance for `Γ : Subgroup SL(2, ℤ)` with `[Γ.FiniteIndex]`, `IsArithmetic.isFiniteRelIndexSL`, `Subgroup.IsArithmetic.discreteTopology`, `HasDetOne` for `Γ.map (mapGL ℝ)` |
| forms | `ModularForm`, `CuspForm`, `ModularFormClass`, `SlashAction`, `ModularForm.qExpansion`, `qExpansion_coeff`, `qExpansion_injective`, `qExpansionRingHom`, `cuspFunction`, `IsBoundedAt`, `IsZeroAt`, `ModularForm.sturm_bound_levelOne`, the level-one graded ring and `Δ`, `j` inputs (`Mathlib.NumberTheory.ModularForms.LevelOne.*`, `Discriminant`) |
| p-adic root lifting | `hensels_lemma` (`Mathlib/NumberTheory/Padics/Hensel.lean`), existence and uniqueness near an approximate root under the derivative-norm inequality |
| arithmetic | `padicNorm`, `padicValNat`, `ZMod`, `ZMod.inv`, `Nat.Coprime`, `Multiset.lcm`, `Nat.primeFactors` |

### From Tau Ceti

| Need | Tau Ceti module | Declarations |
| --- | --- | --- |
| permutation triples | `TauCeti.Combinatorics.PermutationTriple.Basic`, `.EulerCharacteristic`, `.CycleData`, `.Orders`, `.Enumeration`, `.ComputedInvariants`, `.IsoClass` | `PermutationTriple`, `ofTwo`, `ext_of_two`, `transport`, `equivOppositeConvention`, the `MulAction (Perm (Fin n))`, `Equivalent`, `IsoClass`, `monodromyGroup`, `closure_pair_eq_monodromyGroup`, `IsConnected`, `automorphismGroup`, `eulerChar`, `genus`, `PermutationTriple.genus_eq_of_equivalent`, `cycleCounts`, `orderTriple`, `connectedTriples`, `isoClasses`, `computedGenus_eq`, `computedCycleCounts_eq` |
| full cycle partitions | `TauCeti.GroupTheory.Perm.Partition` | `Equiv.Perm.fullCycleType`, `Equiv.Perm.sum_fullCycleType`, `Equiv.Perm.pos_of_mem_fullCycleType` |
| double-coset actions | `TauCeti.NumberTheory.ModularForms.HeckeSlash.ModularForm` | `HeckeRing.GL2.heckeSlashModularFormEnd`, `HeckeRing.GL2.heckeSlashCuspFormEnd`, with arithmetic image, finite decomposition and positive determinant |
| cycle counts | `TauCeti.GroupTheory.Perm.OrbitCount.Basic` | `TauCeti.orbitCount` (cycles with fixed points), `orbitCount_conj`, `orbitCount_one` |
| triangle groups | `TauCeti.GroupTheory.TriangleGroup.Basic`, `.PermutationRepresentation`, `.Hyperbolic` | `TriangleGroup`, `x`, `y`, `z`, `lift`, `homEquiv`, `hom_ext`, `rotate`, `equivTwoGenerator`, `toPerm`, `range_toPerm`, `permutationTripleEquiv`, `cosetTriple`, `isConnected_cosetTriple`, `comap_stabilizer_toPerm_cosetTriple`, `ker_toPerm_cosetTriple`, `equivalent_cosetTriple`, `equivalent_cosetTriple_of_comap_stabilizer_eq`, `infinite_of_inv_add_inv_add_inv_le_one` |
| coset numberings | `TauCeti.Algebra.GroupAction.PermutationRepresentation` | `Equiv.permutationRepresentation`, `permutationRepresentation_eq_conj`, `ker_permutationRepresentation`, `comap_stabilizer_permutationRepresentation`, `isPretransitive_range_permutationRepresentation_iff` |
| `PSL(2, ℤ) → PSL(2, ℝ)` | `TauCeti.Topology.Algebra.Matrix.ProjectiveSpecialLinearGroup` | `psl2zToPSL2R`, `isEmbedding_psl2zToPSL2R`, the `DiscreteTopology` of its range |
| cusps of Fuchsian groups | `TauCeti.Analysis.Complex.Fuchsian.Cusp.Datum`, `.Finite`, `.FiniteIndex`, `.WidthRatio`, `.Coordinate` | `Subgroup.CuspDatum` (`cusp`, `scaling`, `generator`, `width`), `CuspOrbit`, `IsCuspPoint.exists_cuspDatum`, `IsCofinite.finite_cuspOrbit`, `cuspOrbitMap_surjective`, `exists_width_eq_nat_mul`, `coordinate_pow_eq` |
| compactification | `TauCeti.Analysis.Complex.Fuchsian.Compactification.Basic`, `.Manifold`, `.Compactness`, `.Map`, `.Degree`, `.Cusp.Ramification`, `.Elliptic.Ramification` | `CompactifiedQuotient` with `ofQuotient`, `ofCusp`, its charted-space and compactness instances, the finite-index map, its degree, the cusp and elliptic local multiplicities |
| monodromy of covers | `TauCeti.AlgebraicTopology.ThricePuncturedSphere.MonodromyTriple`, `.PeripheralLoops`, `.FundamentalGroup` | `IsCoveringMap.monodromyTriple`, `monodromyGroup_monodromyTriple`, `isConnected_monodromyTriple_iff`, `isoClass_monodromyTriple_eq`, `ThricePuncturedSphere.permutationTriple` |
| Sturm bound, finite dimension | `TauCeti.NumberTheory.ModularForms.SturmBound` | `TauCeti.ModularForm.sturm_bound_finiteIndex`, `sturm_bound_finiteIndex_SL2Z`, `eq_of_sturm_bound`, `finiteDimensional_modularForm_finiteIndex`, `finiteDimensional_cuspForm_finiteIndex` |
| width at `∞` | `TauCeti.NumberTheory.ModularForms.Cusps.Basic` | `Subgroup.integerCuspWidth`, `integerCuspWidth_pos`, `T_pow_integerCuspWidth_mem`, `T_pow_mem_iff`, `natCast_mem_strictPeriods_iff`, `quotient_T_pow_integerCuspWidth_injective`, `exists_pos_nat_integerCuspWidth_eq_mul_strictWidthInfty`, `isCusp_infty_of_finiteRelIndex` |
| index of `Γ₀(pᵏ)` | `TauCeti.NumberTheory.ModularForms.CongruenceSubgroups.Basic` | `CongruenceSubgroup.Gamma0_prime_index` (`[SL₂(ℤ) : Γ₀(p)] = p + 1`), `CongruenceSubgroup.Gamma0_prime_power_index` (`[SL₂(ℤ) : Γ₀(pᵏ)] = pᵏ⁻¹(p + 1)` for `k ≥ 1`); the index for composite `N`, the cusp widths and the elliptic counts of `Γ₀(N)` are not in Tau Ceti and are targets of 2.2 and 2.5 |
| transitive-group labels | `TauCeti.GroupTheory.Perm.TransitiveGroupLabel.*`, `TauCeti.FieldTheory.GaloisGroups.Label` | `TauCeti.TransitiveGroupLabel`, `TauCeti.referenceSubgroup` for degrees `≤ 5` |

### From TauCetiRoadmap.ModularFormsPartII

The supplier contract is its design targets W1.2–W1.3 (bounded denominators and
geometric level), W1.5–W1.6 (intersection and normal core for groups containing −I),
W1.8 (signed Wohlfahrt), and W6.3–W6.5 (integral, rational and number-field unbounded
denominators for weak forms). These are mathematical contracts, not compiled declarations.
The required export identifies its strict-period Fourier germ with Mathlib's q-expansion;
§8.2 transports its weak-form conclusion to the holomorphic carrier. Its geometric level
on the full inverse image of a projective subgroup must equal the permutation level of §3.1.

### From TauCetiRoadmap.AlgebraicModularFormsAndSerreWeights

Section 2.9, All-prime bounded denominators, supplies
`TauCetiRoadmap.AlgebraicModularFormsAndSerreWeights.KatzModularForms.boundedDenominators`:
for N ≥ 1, Γ containing Γ(N), integer weight and rational coefficients in the width-N
expansion, one positive integer clears all denominators, including level primes.
Section 8.1 transports between that expansion and the strict-width expansion.

### From the geometric and group-theoretic suppliers

- FreeGroupsAndLimitGroups §4.11 supplies Kurosh's subgroup theorem for §0.3;
  the finite-index Euler characteristic then gives rank 1 + n/6.
- FuchsianOrbifolds Layers 0–6 supply the discrete quotient, polygon theorem,
  cusp charts with their chosen scaling, compactification, finite-index maps and
  the level-one j identification. Width ratios require the same scaling at the cusp.
- ModularForms Layers 1, 3 and 10B–10C supply valence, Petersson duality,
  Riemann–Roch and the automorphy-line construction used in §7.3.
- BelyiMaps §§4.1–4.2, 5–6, 8.4, 8.6, 9.1, 9.5, 10.7 and 11.3–11.6 supply
  triangle-group monodromy, analytic covers, algebraization and descent, with the
  marked branch points and field-of-definition hypotheses retained.
- PolynomialGaloisGroups, Layers 0 and 6, supplies full cycle partitions
  and transitive-group label semantics through degree 5. In larger degrees no
  label is a target (Scope and ownership); the monodromy group itself is.

### From the cohomological suppliers

- ModularCurvesPartII §§14.1–14.4 supplies the universal elliptic symmetric-power
  coefficients on a fine curve, parabolic images, boundary sequence and Betti/étale
  comparisons; §8.3 here supplies their noncongruence pullback and signed descent.
- CrystallineCohomology CR.2.3 supplies smooth-lift comparison with its crystal and
  connection; CR.DDR.6.11–CR.DDR.6.14 supplies the logarithmic comparison under
  the stated log-smooth Cartier-type hypotheses. Section 8.3 must verify those
  hypotheses on its models and compare the parabolic projectors.
- DeligneWeightsAndPurity §6.4 supplies purity of H¹(C,j_*L), identified with the
  parabolic image for a smooth projective finite-field curve and a pure lisse
  coefficient system on its dense open. It supplies no noncongruence realization
  or integral Fourier comparison.

## References

- A. O. L. Atkin, H. P. F. Swinnerton-Dyer, *Modular forms on noncongruence subgroups*,
  Proc. Sympos. Pure Math. 19 (Combinatorics), AMS, 1971, 1–25.
- G. Berger, *Hecke operators on noncongruence subgroups*, C. R. Acad. Sci. Paris Sér. I 319
  (1994), 915–919.
- C. Berghaus, H. Monien, D. Radchenko, *A database of modular forms on noncongruence
  subgroups*, arXiv:2301.02135v1, §2, equation (2.5), p.2 (the source of the LMFDB's `noncong` data: right-coset
  permutation triples, labels, the `u^m b_m` coefficient presentation); and *On the
  computation of modular forms on noncongruence subgroups*, arXiv:2207.13365, §2 (right
  cosets, `σ_T = σ_S σ_R` composed left to right).
- F. Calegari, V. Dimitrov, Y. Tang, *The unbounded denominators conjecture*, J. Amer. Math.
  Soc. (2025), doi:10.1090/jams/1053; Theorem 1.0.1 and Remark 6.3.1 in the
  numbering of arXiv:2109.09040v4.
- F. Diamond, J. Shurman, *A First Course in Modular Forms*, GTM 228, Springer, 2005:
  Theorem 3.1.1 (genus), §3.7 and Corollary 3.7.2 (elliptic points and cusps of `Γ₀(N)`),
  §3.8 (cusp widths, regular and irregular cusps), §1.2 (the index of `Γ(N)`), Chapter 4
  (Eisenstein series), Theorems 3.5.1, 3.6.1 (dimension formulas, consumed through
  ModularForms).
- T. Hamilton, D. Loeffler, *Congruence testing for odd subgroups of the modular group*,
  LMS J. Comput. Math. 17 (2014), 206–208.
- T. Hsu, *Identifying congruence subgroups of the modular group*, Proc. Amer. Math. Soc. 124
  (1996), 1351–1359; Theorem 3.1.
- G. A. Jones, *Congruence and non-congruence subgroups of the modular group: a survey*,
  in *Proceedings of Groups — St Andrews 1985*, LMS Lecture Note Series 121, 1986, 223–234.
- I. Kiming, M. Schütt, H. Verrill, *Lifts of projective congruence groups*, J. London Math.
  Soc. (2) 83 (2011), 96–120.
- R. S. Kulkarni, *An arithmetic-geometric method in the study of the subgroups of the
  modular group*, Amer. J. Math. 113 (1991), 1053–1133.
- C. A. Kurth, L. Long, *Computations with finite index subgroups of `PSL₂(ℤ)` using Farey
  symbols*, arXiv:0710.1835v1 (2007), §§3.1–3.4 and 5.1, 5.3;
  published in *Advances in Algebra and Combinatorics* (2008), 225–242. Locators here use v1.
- W.-C. W. Li, L. Long, *Atkin and Swinnerton-Dyer congruences and noncongruence modular
  forms*, RIMS Kôkyûroku Bessatsu B51 (2014); arXiv:1303.6228v3, §2, pp.4–5 (Scholl's theorem with its
  hypotheses; Berger's trace factorization).
- W.-C. W. Li, L. Long, Z. Yang, *On Atkin–Swinnerton-Dyer congruence relations*,
  J. Number Theory 113 (2005), 117–148.
- L. Long, *Finite index subgroups of the modular group and their modular forms*, in
  *Modular Forms on Schiermonnikoog*, Cambridge Univ. Press, 2008, 83–102.
- M. H. Millington, *Subgroups of the classical modular group*, J. London Math. Soc. (2) 1
  (1969), 351–357.
- A. J. Scholl, *Modular forms and de Rham cohomology; Atkin–Swinnerton-Dyer congruences*,
  Invent. Math. 79 (1985), 49–77.
- J.-P. Serre, *Trees*, Springer, 1980, Chapter I, §4.2; R. C. Alperin, *`PSL₂(ℤ) = ℤ₂ ∗ ℤ₃`*,
  Amer. Math. Monthly 100 (1993), 385–386.
- G. Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions*, Princeton,
  1971: §1.6 and Proposition 1.40 (genus), §3.5 (rationality of Fourier coefficients).
- K. Wohlfahrt, *An extension of F. Klein's level concept*, Illinois J. Math. 8 (1964),
  529–535.
- E. Girondo, G. González-Diez, *Introduction to Compact Riemann Surfaces and Dessins
  d'Enfants*, LMS Student Texts 79, 2012: Theorems 2.31 and 2.34 (the triangle groups
  `Γ_{2,3,∞}` and `Γ_{∞,∞,∞}`), cited through the Belyi maps roadmap.
- S. Katok, *Fuchsian Groups*, University of Chicago Press, 1992, Chapters 3–4 (cusps,
  signatures), cited through the Fuchsian orbifolds roadmap.
