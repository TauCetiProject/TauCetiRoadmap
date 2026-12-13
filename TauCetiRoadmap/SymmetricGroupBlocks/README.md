# Roadmap: modular representations and blocks of symmetric groups

**Summary.** Let `k` be any field of prime characteristic `p`. The simple
modules of `k[𝔖_n]` are indexed by partitions of `n` in which each part occurs
fewer than `p` times. For each such partition `μ`, the simple `D^μ` is the
quotient of the row Specht module by the radical of its tabloid form.
For any partition `λ` of `n`, moving its boxes to the tops of their
`p`-ladders gives its regularization. The simple with this label occurs once in `S^λ`, and
every constituent label dominates it.
The same simples are the socles `D_λ` of the `S^λ` with
`λ_i − λ_(i+1) < p` for all `i`, and `D_λ ≅ D^{λ′} ⊗ sgn`. Two Specht
modules belong to the same block exactly when their partitions have the
same `p`-core. If the core has size `n−pw`, the defect groups are the
conjugates of a Sylow `p`-subgroup of `𝔖_(pw)`.

SchurWeyl supplies the ordinary Specht representations and their characters.
ModularCharactersAndBlocks supplies Brauer’s count of simples, reduction of
stable lattices and the Brauer homomorphism. GrothendieckEulerForms supplies
the Cartan map and projective/simple pairing. A planned roadmap on branching and
block equivalences would use the labelled modules and block idempotents for
residue branching and Scopes equivalences. ModularSchurWeyl uses the lower
labels to identify the images of simple polynomial modules under the Schur
functor.

Layer 0 constructs cores and ordered quotients on the abacus. Layer 1
constructs integral Specht lattices, classifies the modular simples in
both labellings and identifies the decomposition and Cartan matrices.
These two layers can be developed independently. Layer 2 identifies the
blocks by their central characters, computes the Brauer images of their
idempotents, and proves James’s regularization theorem from the residue
weights of Specht modules.

## Conventions

- Write `A_n(R) = R[Equiv.Perm (Fin n)]`. Use finite-dimensional left modules
  over a field and the equivalence with group representations. Tabloids are
  ordered by row, including rows of equal length. If `b_t` is the signed sum
  of the column group, the row polytabloid is `e_t = b_t {t}`. The group acts
  on the dual by `(g f)(v) = f(g⁻¹v)`. Inversion `g ↦ g⁻¹` extends to the
  anti-involution for translating right actions. With this convention the tower
  uses `A_(n+1) ⊗_(A_n) M` for induction, as in Ellis's left-module convention.
- A partition is a `Nat.Partition n` and its shape is `YoungDiagram.ofPartition λ`.
  Write `λ ⊴ μ` for `Nat.Partition.Dominates μ λ`. A box in row `a`, column `b`
  has integral content `b−a` and residue its image in `ZMod p`. The cycle
  types of permutations of order prime to `p` have **no part divisible by** `p`.
- A partition is `p`-**regular** when no positive part occurs `p` or more
  times, and `p`-**restricted** when `λ_i − λ_(i+1) < p` for every `i ≥ 1`,
  the last positive part included. Transposition exchanges the two
  conditions. Mathlib’s `Nat.Partition.countRestricted n p` is the set of
  `p`-**regular** partitions, despite its name.
- An upper index is James’s: `S^λ` is the row Specht submodule of `M^λ`, and
  `D^λ` is its form quotient, defined for every partition and nonzero exactly
  for `p`-regular `λ`. A lower index is the dual one: `S_λ` is the
  contragredient dual of `S^λ`, and `D_λ` is the socle of `S^λ` for
  `p`-restricted `λ` (§1.5). Each family lists every simple once.
  Kleshchev–Nakano and Hemmer–Nakano use these simple labels.
  Hemmer–Nakano write `S_λ` for the dual Specht module.
  In Kleshchev–Mathas–Ram the Specht indices are reversed. Their row Specht module `S^λ`
  is `S_λ` here, and their column Specht module `S_λ` is the row Specht
  module `S^λ` here, named after the row tabloids.
  Decomposition matrices have ordinary labels as rows and nonzero simple
  labels as columns, upper labels unless stated. `G₀` denotes the exact
  group of finite modules and `K₀` the split group of finite projectives.

## Layer 0: abaci, cores and ordered quotients

Take `r` at least the number of nonzero rows. Put beads at the existing
beta numbers `λ_j+r−j` for `1 ≤ j ≤ r`, padding the partition with zeros.
In Lean, row `j−1` has position `YoungDiagram.betaNumber shape r (j−1)`.
Position `i+ph` lies at level `h ≥ 0` on runner `0 ≤ i < p`. Prove that
an occupied position `b ≥ p` with a gap at `b−p` can move to that gap
exactly when the corresponding removable rim hook has size `p`. Use the
native rim-hook and beta-number correspondence in both directions. Sorting
the positions recovers the rows, so this move and its reverse determine the
two diagrams.

Compress each runner with `a_i` beads to the levels `0,…,a_i−1`. Show that
successive moves remove `p` boxes each and that every maximal removal sequence
ends at this same diagram `core_p(λ)`. The number of moves is its **block weight** (or `p`-weight)
`w = (|λ| − |core_p(λ)|)/p`.
When the levels on runner `i` in decreasing order are `h₁,…,h_a`, its quotient
partition has parts `h_j−(a−j)`. Adding one bead replaces the position set
`B` by `{0} ∪ (B+1)` and rotates the runner labels by one. Take `p ∣ r`
for the **ordered** quotient and prove independence under `r ↦ r+p`.
Given a core and a `p`-tuple of partitions, increase `r` by multiples of `p`
until every runner has enough beads, then add the prescribed parts to its
packed levels. Prove both inverse identities and
`|λ| = |core_p(λ)| + p Σ_i |quotient_i(λ)|`.

Let `c_λ(i)` be the **natural number** of boxes of residue `i`. Removing a
`p`-rim hook subtracts one from every residue count. Prove, in integers,
`a_i−r/p = c_λ(i)−c_λ(i+1)` for `p ∣ r`, with cyclic runner indices.
Adding a box of residue `i` moves a bead from runner `i−1` to runner `i`,
which proves the formula starting from the empty diagram. The runner counts
determine the packed diagram. Thus at fixed `n`,
`c_λ = c_μ ↔ core_p(λ) = core_p(μ)`. The admissible block labels are exactly
the cores `κ` with `|κ| ≤ n` and `p ∣ n−|κ|`.

**Checks.** With `p=r=3`, the partition `(4,1)` has positions `6,2,0`,
core `(1,1)` and quotient `((1),∅,∅)`. Increasing to six beads gives the
same ordered quotient. For `p=2`, the partitions `(3)` and `(1,1,1)` have
core `(1)` and weight one, while `(2,1)` has weight zero.

## Layer 1: modular Specht and simple modules

### 1.1 Integral basis and coefficient change

Over any commutative ring `R`, realize the row Specht module as the
image of a map of Young permutation modules. Fix a tableau `t` of shape
`λ`, with column stabilizer `C_t` and row stabilizer `R_t` in `G = 𝔖_n`.
Use the sign character on the column subgroup and the trivial character
on the row subgroup. In the tabloid model of the target the map is

    Ind_{C_t}^G sgn → Ind_{R_t}^G 1 = M^λ_R,
    g ⊗ 1 ↦ g e_t,     e_t = Σ_{c ∈ C_t} sgn(c) {ct}.

Prove well-definedness from `c e_t = sgn(c) e_t`. Its image is exactly
the existing polytabloid subrepresentation: as `g` varies, `g e_t = e_{gt}`
runs over all polytabloids. In partition notation the source is the
signed Young permutation module `M^{λ′}_R ⊗ sgn`. The formula uses
integral coefficients and commutes with scalar extension.

Prove the standard basis theorem integrally. The signed Garnir
shuffle relations straighten every polytabloid with integer coefficients.
In the tabloid expansion of a standard polytabloid its own tabloid has
coefficient one, and the other tabloids are strictly lower in tabloid
dominance. The resulting triangular minor proves independence after every
change of coefficients. Give the basis vectors, their coordinates and the
finite free module structure over each commutative ring `R`. Over a field,
`dim S^λ_R = f^λ`, the number of standard tableaux.

For every ring map `R → T` of commutative rings construct the equivariant
isomorphism `T ⊗_R S^λ_R ≅ S^λ_T` taking `1 ⊗ e_t` to `e_t`. Prove
compatibility with the tabloid inclusions, identity and composite scalar
extensions, and the form for which tabloids are orthonormal. In the standard
basis the Gram matrix is the image of one integral matrix `G^λ`. Taking
`R=ℤ` supplies the lattice used for reduction of the ordinary character.

Prove over every commutative ring `R` that the column antisymmetrizer
satisfies `b_t v = ⟨v,e_t⟩ e_t` for every tabloid vector `v`, the tabloids
being orthonormal. A tabloid with two entries of one row in one column of
`t` is killed by a factor `1 − τ` of `b_t`, and every other tabloid is
`{ct}` for a unique `c ∈ C_t`. If the **column stabilizer** `C_t` acts on
`v` by the sign, then `b_t v = |C_t| v`, so `|C_t| v = ⟨v,e_t⟩ e_t`. When
`|C_t| = ∏_j λ′_j!` is a nonzerodivisor of `R`, comparing coefficients of
`{t}` gives `v = v_t e_t`: the sign-isotypic part of `M^λ_R` for `C_t` is
the line `R e_t`, with generator normalized by coefficient one on the row
tabloid `{t}`, since only the identity in `C_t` fixes `{t}`. Over
`ℤ ⊂ ℂ` the integral tabloid lattice meets the complex sign line in
`ℤ e_t`, and the integral Specht
lattice inside its complexification is exactly `ℤ[𝔖_n] e_t`, by the orbit
description above.

**Check.** For `λ = (3,1)` over `𝔽₂` the group `C_t` has order two, and
its sign-isotypic part has dimension three in `M^λ` and two in `S^λ`. The
line statement fails there.

### 1.2 The invariant form, radical and quotient

Restrict the tabloid form to `S^λ`. Inside the Specht module its radical is
the kernel of the map to the linear dual. Its image inside `M^λ` is
`S^λ ∩ (S^λ)⊥`. Identify these two submodules equivariantly. Over a field
the quotient `D^λ` has dimension `rank_k G^λ` and receives a nondegenerate
invariant form, hence a contragredient self-duality. For a field extension,
flatness and the finite free basis identify both the radical and its quotient
with their scalar extensions.

Prove the duality with the transposed shape over every commutative ring
`R`. Fix a base tableau `t₀` of shape `λ`, and write `t′` for the transpose
of a tableau, so that the row group of `t′` is the column group of `t`.
In tabloid notation the map of §1.1 is

    Θ_λ : M^{λ′}_R ⊗ sgn → M^λ_R,     {t′} ⊗ 1 ↦ ε_t e_t,

where `ε_t` is the sign of the permutation carrying `t₀` to `t`. Prove that
`Θ_λ` and the map `Θ_{λ′}` built from `t₀′` are adjoint for the tabloid
forms: `⟨Θ_λ({t′} ⊗ 1), {s}⟩ = ⟨{t′}, Θ_{λ′}({s} ⊗ 1)⟩` for `λ`-tableaux
`s,t`. Both sides vanish unless `c t = ρ s` with `c` in the column group
of `t` and `ρ` in the row group of `s`, and then both equal
`ε_t sgn(c) = ε_s sgn(ρ)`. The image of `Θ_{λ′}` is `S^{λ′}`, so the kernel
of `Θ_λ` is `(S^{λ′})⊥ ⊗ sgn`. By §1.1 the standard polytabloids extend to
an `R`-basis of the tabloid module, so every functional on `S^{λ′}_R` is
the pairing with a tabloid vector. Conclude the equivariant isomorphism

    S^λ_R ≅ Hom_R(S^{λ′}_R, R) ⊗ sgn,

compatible with coefficient change. The suggested signature
`exists_linearEquiv_dual_transpose` puts the sign on the dual action in the
intertwining identity. [Suggested.lean](Suggested.lean)

James states the field case as `S^λ ⊗ sgn ≅ (S^{λ′})*` in Theorem 8.15
(p. 33). He reduces the integral tabloid coefficients of the map from
Theorem 6.7 modulo `p`. Lemma 8.14 (p. 32) puts `(S^{λ′})⊥` in its kernel
over `𝔽_p`, and equality follows by dimensions. [James, §8](https://doi.org/10.1007/BFb0067716)

Prove James’s submodule theorem over every field. By the identity
`b_t v = ⟨v,e_t⟩ e_t` of §1.1, a submodule `U ≤ M^λ` pairs
to zero with all polytabloids or contains a polytabloid and its whole orbit.
When `D^λ ≠ 0`, this makes the radical the unique maximal submodule of
`S^λ` and `D^λ` its simple head. The same argument over every extension
gives absolute simplicity and `End_(k[𝔖_n])(D^λ) = k` for a nonzero quotient.

Prove that `p` equal positive rows force `D^λ = 0`. In the integral pairing
`⟨e_s,e_t⟩`, cyclically permuting those rows acts freely on the tabloids
common to the two expansions. It multiplies both column signs by the same
sign, so each orbit contributes a multiple of `p`. The converse follows
from the count in §1.3.

**Check.** In characteristic three, `W = S^((2,1))` is the sum-zero plane
of the three-point permutation module. The constants span a trivial line.
The `−1`-eigenspaces of `(12)` and `(23)` are respectively `k(1,−1,0)` and
`k(0,1,−1)`, so `W` contains no sign line. Twisting the constants gives a
sign line in `W ⊗ sgn`. Thus `W ⊗ sgn ≇ W`, while the displayed duality
for the self-transpose shape `(2,1)` gives `W ⊗ sgn ≅ W*`.

### 1.3 Dominance, permutation filtrations and the simple labels

For adjacent nonempty rows `d,d+1` and `0 ≤ t < λ_(d+1)`, define the
tabloid homomorphism that sums over choices of `t` entries to leave in row
`d+1` and moves the rest into row `d`. The resulting composition, sorted
into a partition `ν`, strictly dominates `λ`. Identify the permutation
modules before and after sorting by reordering their rows. Prove James’s
kernel intersection theorem over a field, that the common kernel of all
these maps is `S^λ`. It embeds `M^λ/S^λ` in a direct sum of such `M^ν`.
Also construct Young’s Specht filtration of `M^α`. Its sections are indexed
by semistandard tableaux of content `α`, with section `S^λ` for a tableau
of shape `λ`. Thus the number of those sections is the Kostka number
`K_(λ,α)`. This is a filtration by submodules in characteristic `p`.

Give the following dominance induction. The radical of `S^λ` lies in
`(S^λ)⊥ ≅ (M^λ/S^λ)*`, and permutation modules are self-dual. Thus all
constituents of both `M^λ/S^λ` and the radical occur in permutation modules
with strictly dominating labels. Descending induction shows that every
constituent of `M^λ` is one of the nonzero `D^μ` with `λ ⊴ μ`. The only
possible contribution with label `λ` comes from the single quotient `D^λ`.
Taking `M^(1ⁿ)`, the regular module, accounts for every simple.

Over an algebraic closure, Brauer’s count is the number of conjugacy classes
of elements of order prime to `p`. By the cycle-type dictionary and Glaisher’s
theorem this equals the number of partitions in `countRestricted n p`. The
exhaustion just proved and the vanishing for repeated rows imply that all
these labels give nonzero, pairwise nonisomorphic simples. For an arbitrary
`k` of characteristic `p`, use §1.2 under `k → k̄` for nonvanishing and
distinctness, and apply the same exhaustion over `k`. Package the labelled
family for the exhaustive-simple-family API. In particular `k` splits
`𝔖_n`.

### 1.4 Decomposition numbers, projectives and Cartan matrices

For `μ` an upper simple label put `d_(λ,μ) = [S^λ:D^μ]`, written
`decompositionNumber k λ μ` in Lean. Prove
`d_(λ,μ) ≠ 0 → λ ⊴ μ` and `d_(μ,μ) = 1` by the preceding induction and
distinctness. Extending a composition series preserves these multiplicities
by absolute simplicity. Taking scalar extensions from the prime field proves
independence of `k`. Over a splitting modular system, extending the integral
lattice of §1.1 to its valuation ring and reducing identifies this array
with the supplier’s decomposition matrix. In `G₀` it gives
`[S^λ] = Σ_μ d_(λ,μ)[D^μ]`.

Take projective covers `P^μ → D^μ`. They form the exhaustive family of
indecomposable projectives, up to isomorphism. Prove that
`dim Hom(P^μ,D^ν) = δ_(μ,ν)` and `dim Hom(P^μ,M) = [M:D^μ]` for finite
modules. Brauer reciprocity gives the ordinary character of the lifted
projective as `Σ_λ d_(λ,μ) χ^λ`. With projectives indexing rows, the
Cartan entry is `C_(μ,ν) = [P^μ:D^ν] = Σ_λ d_(λ,μ)d_(λ,ν)`. The native
integer matrix of the Cartan map has entry `[P^μ:D^ν]` in **row ν, column μ**.
Identify it with the transpose in these labels before using the symmetry of
`DᵀD`.

**Checks.** The integral polytabloid for `(1,1)` has self-pairing `2`.
Over `𝔽₂` its form quotient vanishes although the Specht module itself
is the one-dimensional trivial simple. Reduction of the integral zero
radical and the radical of the reduced form differ here. For `n < p`
the decomposition matrix is the identity. For `𝔖₃`, in the row order
`(3),(2,1),(1,1,1)` and column order `(3),(2,1)`, the checks are

| Characteristic | Decomposition matrix | Cartan matrix |
| --- | --- | --- |
| 2 | `[[1,0],[0,1],[1,0]]` | `diag(2,1)` |
| 3 | `[[1,0],[1,1],[0,1]]` | `[[2,1],[1,2]]` |

In characteristic two identify the labelled simples with the native trivial
and standard representations. In characteristic three the sum-zero plane in
the three-point permutation module contains the constant line. Its quotient
is the sign line `D^((2,1))`.

### 1.5 Dual Specht modules and restricted labels

Put `S_λ = Hom_R(S^λ_R, R)` with the contragredient action. The tabloid
form identifies it with the quotient `M^λ_R / (S^λ_R)⊥` of the permutation
module, and §1.2 with `S^{λ′}_R ⊗ sgn`. Over a field of characteristic `p`
and for `p`-restricted `λ`, deduce that `S^λ` has a simple socle and `S_λ`
a simple head, both isomorphic to

    D_λ := soc S^λ ≅ D^{λ′} ⊗ sgn.

Indeed `λ′` is `p`-regular, the head `D^{λ′}` of `S^{λ′}` is self-dual by
§1.2, and tensoring with the sign line preserves simplicity. Prove that
the `D_λ` for `p`-restricted `λ` are pairwise nonisomorphic and exhaust
the simples, and that `[S_λ : D_ν] = [S^λ : D_ν] = d_(λ′,ν′)`. Thus
`[S^λ : D_ν] ≠ 0` forces `ν ⊴ λ`, and `D_λ` occurs once in `S^λ`. The
bijection between the upper and the lower label of the same simple is
`λ ↦ m(λ′)`, where `m` is the Mullineux involution `D^μ ⊗ sgn ≅ D^{m(μ)}`.
Its combinatorial description is not part of this roadmap.

Compare with the cellular Specht modules of TypeAHeckeAlgebras §§1.2 and
1.4 at `q = 1`, transported along `groupAlgebraEquiv`. That roadmap writes
`S^λ` and `D^λ` for its cell module and cellular simple. Its cell module
of `λ` is generated by the image of the row symmetrizer `x_λ` modulo the
span of the basis elements of shapes strictly dominating `λ`, so it is a
quotient of `A_n(R) x_λ ≅ M^λ`. The kernel lies in the two-sided ideal
generated by the `x_ν` with `ν` strictly dominating `λ`. Every column
antisymmetrizer `b_t` of shape `λ` kills that ideal: for such `ν`, two
entries of some row of any `ν`-tabloid lie in one column of `t` (James,
Lemma 4.6), and the pairing-off of §1.1 applies. So the kernel pairs to
zero with every polytabloid and lies in `(S^λ)⊥`. Both quotients of `M^λ`
are free of rank `f^λ`. Hence over every commutative ring the cell module
of `λ` is `S_λ`, the **dual** of the row Specht module.

Over a field of characteristic `p` write `C_λ` for this cell module and
`L_μ` for a nonzero cell form quotient. Prove, for a cellular algebra over a
field, the composition-factor bound (Graham–Lehrer, Proposition 3.6). This is
general cellular-algebra theory and should move to a cellular-algebras
supplier if one is written. Strictly dominating partitions are
lower in the supplier’s cell order, so `[C_λ : L_μ] ≠ 0 → μ ⊴ λ`.
Write `L_μ ≅ D_ν` for its restricted label. It occurs in `C_μ = S_μ`, hence
`ν ⊴ μ` by the lower-label multiplicities above. It also occurs in
`C_ν = S_ν`, whose head is `D_ν`, so the cellular bound gives `μ ⊴ ν`.
Thus `μ = ν`. Since the nonzero cell form quotients exhaust the simples,
the cell form of `λ` is nonzero exactly for restricted `λ` and then has
quotient `D_λ`.

Dualizing Murphy’s integral cell module recovers James’s row Specht
lattice, compatibly with change of coefficients. In the cell module’s
tableau basis the additive Jucys–Murphy element `X_j` acts triangularly,
with diagonal entry the content of the box containing `j`. The addable
boxes of a shape have distinct contents, so over `ℚ` the joint eigenvalues
recover the tableau one box at a time. This gives the Okounkov–Vershik
seminormal line for each path in the symmetric-group tower (§2.1).
Modulo `p`, several tableaux of shape `λ` can share a residue sequence.
The dimension of its simultaneous generalized eigenspace counts them
(§2.4), on both the cell module and its dual since inversion fixes each
`X_j`. The sum over sequences ending in `i` is the `i`-restriction in
Kleshchev’s modular branching rule. Identifying this sum with the
`i`-restriction functor is left to a planned roadmap on branching.
The content of a box is its column minus its row. The bijection between
standard tableaux and content vectors is Vershik–Okounkov, Proposition 5.3,
the identification of the joint spectrum of `X₁,…,X_n` with tableaux is
their Theorem 5.8, and the seminormal form is their Proposition 6.1.
[Okounkov–Vershik on tableau paths](https://arxiv.org/abs/math/0503040)

**Checks.** At `p = 2`, `S^((1,1))` is the trivial module with zero form
quotient: `D^((1,1)) = 0`, while `D_((1,1)) = D^((2))`. The cell form
`x_(2)² = 2 x_(2)` vanishes there, and `(2)` is not 2-restricted. At
`p = 3`, `n = 3` the restricted labels are `(2,1)` and `(1,1,1)`. The
socle of the sum-zero plane is the constant line, so
`D_((2,1)) = D^((3))`, and `D_((1,1,1)) = D^((2,1))` is the sign line.
In the Murphy cell of `(2,1)` the three row cosets sum to zero because
their sum is the row symmetrizer of `(3)`. The cell is the three-point
permutation module modulo constants, with sign socle and trivial head.
In particular `[S_((2,1)) : D_((1,1,1))] = d_((2,1),(3)) = 1`, while
`d_((3),(2,1)) = 0`. For `n = 4`, `p = 3` the lower labels
`(3,1), (2,2), (2,1,1), (1,1,1,1)` name the same
simples as the upper labels `(3,1), (4), (2,1,1), (2,2)` in that order.

## Layer 2: Nakayama’s theorem, defect groups and regularization

### 2.1 Integral central characters

For the letters numbered `1,…,n` put `X_j = Σ_(a<j) (a,j)`, in particular
`X₁ = 0`. Conjugation by `𝔖_(j−1)` permutes the summands, which gives
commutation with the earlier elements. Prove the polynomial identity in
the integral group algebra

```text
Z_n(T) = ∏_(j=1)^n (T + X_j) = Σ_(σ ∈ 𝔖_n) T^(number of cycles of σ) σ .
```

Count fixed points as cycles. The induction inserts the last letter either
as a new cycle or immediately next to one of the preceding letters. Each
coefficient is a sum of conjugacy classes and hence central. Identify the
`X_j` with the additive Jucys–Murphy elements at Hecke parameter one using
their recursion.

Prove that these coefficients generate the **integral** centre. Class sums
are indexed by reduced cycle types, obtained by subtracting one from each
cycle length and deleting zeros. For each occurring type `ρ`, expand the
monomial symmetric polynomial `m_ρ(X₁,…,X_n)`. Its leading class sum is
the class of type `ρ` with coefficient one. The other terms have smaller
transposition length, or equal length and fewer nontrivial cycles. Indeed,
in a minimal transposition factorization the edge graph is a forest.
Factors with the same larger endpoint form a star. Disjoint stars give a
unique factorization of each cycle about its largest letter, and merging
stars gives fewer cycles. This triangular change of basis and the elementary
symmetric generators give the assertion over `ℤ`. Class sums remain a basis
of the centre after arbitrary coefficient change.

On the ordinary row Specht module `S^λ`, prove that `Z_n(T)` acts by
`P_λ(T) = ∏_(b ∈ λ)(T + content(b))`. The transposition class sum acts by
the sum of the box contents. Apply it to `e_t` and read the coefficient
of `{t}`, which counts row transpositions positively and column
transpositions negatively.
The ordinary restriction rule gives a line for each standard tableau along
the subgroup tower. Subtracting consecutive transposition sums on that line
gives the content of the newly added box as the eigenvalue of `X_j`. The
integral lattice in §1.1 transports the polynomial identity to every field.
In characteristic `p`, unique factorization of the monic polynomial
recovers **each multiplicity** `c_λ(i)` as the exponent of `T+i`.

### 2.2 The core idempotents and decomposition linkage

Use the general congruence criterion for ordinary central characters in a
splitting modular system. By §2.1 two labels give the same reduced central
character exactly when their residue multisets agree. Layer 0 identifies this
with equality of cores at fixed degree. This proves Nakayama’s theorem. The
quotient bijection produces a partition of each admissible core and weight.

Construct the primitive central idempotent `e_κ(n)` for each admissible
core. The predicate `IsCoreBlock` specifies its action on modular Specht
modules. Prove orthogonality, sum one, exhaustiveness and naturality under
relabelling the underlying finite set. Over the fraction field, the lifted
idempotent acts on `S^λ` as the identity for core `κ` and as zero for each
other core. The same holds on the stable lattice over the valuation ring
by inclusion, and then on the modular Specht module by reduction and on
its form quotient. All simples split over `𝔽_p` by Layer 1. The supplier’s
scalar-extension bijection on blocks therefore identifies the idempotents
over `𝔽_p`, the residue field of a splitting system, and any field `k` of
characteristic `p` via their common prime field.

Prove that components of the bipartite graph with edges `d_(λ,μ) ≠ 0`
are the core classes. Each edge lies in one block by the action just
computed. Connectedness within a block is the general statement that the
ordinary characters of a block form one component of the Brauer graph,
ModularCharactersAndBlocksPartII §6.1. Apply it through the identification
of `d` with the supplier’s decomposition matrix in §1.4.

### 2.3 Brauer images and defect groups

For a `p`-subgroup `Q` of the permutations of a finite set `Ω`, let
`F = Ω^Q`. Embed permutations of `F` by fixing its complement. Prove the
fixed-set formula of Puig and Marichal in `k[C_(𝔖_Ω)(Q)]`. Chuang–Rouquier
quote it without proof as their Theorem 7.8, and the proof below is
self-contained. Take the idempotent on the right to be zero when the core
is inadmissible for `|F|`.

```text
Br_Q(e_κ(Ω)) = e_κ(F).
```

First take a cyclic group generated by a product of `s` disjoint `p`-cycles.
Its centralizer is `(C_p ≀ 𝔖_s) × 𝔖_F`. Apply the coefficient projection
to `Z_n(T)` and pass to the quotient by the base group `C_p^s`. The image
is `(T^p−T)^s Z_|F|(T)`, supported on the identity of the `𝔖_s` factor.
For a cycle of length `l` in a permutation of the `s` orbits, there are
`p^(l−1)` choices of translations with each prescribed total translation.
Total zero gives `p` cycles on the letters and every nonzero total gives
one. Thus only `l=1` survives in characteristic `p`, contributing `T^p−T`.

The normal base `p`-group acts trivially on every simple centralizer module
`V`. Choose a simple constituent `D^τ` of its restriction to `𝔖_F`. In the
quotient group algebra the displayed coefficient generators act through
the centre of `k[𝔖_F]`. On that constituent their polynomial adds `s` copies
of every residue to the multiset of `τ`. Appending
`sp` boxes to its first row realizes that multiset and preserves its core
(for the empty shape take the single row). By §§2.1–2.2 this computes the
central character on every coefficient generator. Each of the two central
idempotents acts by zero or one on `V`, so comparison on the constituent
suffices. Their equality on all simples gives equality of the idempotents.
For general nontrivial `Q`, choose a central element of order
`p` in `Q`. Projection first to its centralizer and then to `C_(𝔖_Ω)(Q)`
just restricts coefficients twice. On its fixed set the image of `Q` has
smaller order, so induction gives the formula, starting from `Q=1`.

In particular `Br_Q(e_κ(n)) ≠ 0 ↔ |Ω^Q| ≥ |κ|`, since the number of moved
letters is divisible by `p`. Equivalently, `Q` is contained in a conjugate
of a Sylow `p`-subgroup `P` of `𝔖_(pw)` embedded on the first `pw` letters.
The base-`p` expansion of `pw` has last digit zero, so `P` fixes none of
those letters, `|Ω^P| = |κ|` and `Br_P(e_κ(n)) ≠ 0`. The maximal
`p`-subgroups with nonzero Brauer image are therefore the conjugates of
`P`, which is the supplier’s `IsDefectGroup`.
Their order is `p^d` with `d = v_p((pw)!) = Σ_(j≥1) ⌊pw/p^j⌋`. Thus weight
zero is equivalent to defect zero. In this case prove that `κ` is
`p`-regular, the quotient `S^κ → D^κ` is an isomorphism, and the action
identifies the block algebra with `End_k(S^κ)`. Its unique simple is
projective.

**Checks.** For `𝔖₃` at `p=2` the core `(1)` has a transposition defect
group and the core `(2,1)` gives a two-by-two matrix algebra. At `p=3`
there is one block with defect group `A₃`. For `𝔖₄` at `p=2` the empty-core
block has weight two and defect group of order **eight**. For `n=0` the
empty partition gives one simple, one block and the trivial defect group.

### 2.4 Residue weights and James’s regularization theorem

Number rows and columns from one. The ladders are the level sets of
`r + (p−1)(c−1)`, and every node of ladder `m` has residue `1−m`. Define
`λʳᵉᵍ` by moving the nodes of each ladder to its highest positions
(smallest row indices). Prove that a partition is `p`-regular exactly when
every ladder meets it in a segment starting at the top, that `λʳᵉᵍ` is a
`p`-regular partition of the same size, and that it equals `λ` when `λ` is
already `p`-regular. The predicate `IsRegularization p λ μ` characterizes
this `p`-regular label `μ` by equality of ladder counts.

For a finite `k[𝔖_n]`-module `V` and `i ∈ (ZMod p)^n` let `V_i` be the
simultaneous generalized eigenspace of `X_1,…,X_n` with eigenvalues
`i_1,…,i_n`. By §2.1, `∏_(|c|<n) (X_j − c) = 0` already in the integral
group algebra. So `V` is the direct sum of the `V_i`, each the image of an
idempotent polynomial in the commuting `X_j`, and `dim V_i` is additive on
short exact sequences. Prove that `dim (S^λ)_i` is the number of standard
`λ`-tableaux with residue sequence `i`. By §2.1 the rational Specht module
has a basis of simultaneous eigenvectors indexed by the standard tableaux
`T`, on which `X_j` acts by the content `c_T(j)` of the box containing
`j`. Hence for every integer polynomial `f` the characteristic polynomial
of `f(X_1,…,X_n)` on the lattice of §1.1 is `∏_T (x − f(c_T))`. Reduce it
modulo `p` for an `f` that is one at `i` and zero elsewhere on `𝔽_p^n`.
The generalized `1`-eigenspace of `f(X_1,…,X_n)` is exactly `(S^λ)_i` by
the simultaneous primary decomposition, so its dimension is the
multiplicity of `1` as a root of the reduced characteristic polynomial.

For `p`-regular `μ` let `a_m(μ)` be the number of nodes of `μ` on ladder
`m`, and let `i^μ` list the residue `1−m` with multiplicity `a_m(μ)` for
`m = 1,2,…`. Let `c(λ,μ)` count the chains `∅ = λ⁰ ⊆ λ¹ ⊆ ⋯` of
partitions ending at `λ` in which `λ^m` adds `a_m(μ)` nodes of residue
`1−m` to `λ^(m−1)`. Nodes of equal residue are never adjacent, so the
standard `λ`-tableaux with residue sequence `i^μ` number
`c(λ,μ) ∏_m a_m(μ)!`. Prove the two ladder lemmas

    c(λ,λʳᵉᵍ) = 1,        c(λ,μ) ≠ 0 → λʳᵉᵍ ⊴ μ.

In such a chain every node of `λ^m` lies on a ladder of index at most `m`.
A node added below the first row lies one ladder after the node above it.
A node added in the first row lies `p−1` ladders after its left neighbour,
on a ladder congruent to `m` modulo `p`. So `λ^m` is contained in the part
of `λ` on the first `m` ladders, with equality for every `m` when
`μ = λʳᵉᵍ`, which is the first lemma. For the second let `μ^m` be the part
of `μ` on the first `m` ladders and prove `(λ^m)ʳᵉᵍ ⊴ μ^m` by induction on
`m`, the step being empty when `a_m(μ) = 0`. If the lowest node of `μ` on
ladder `m` is in row `f`, each of the first `f` rows of `μ^m` consists of
all positions of that row on ladders of index at most `m`. This bounds the
partial sums up to row `f`. Below row `f` use the inductive hypothesis:
all `a_m(μ)` new nodes of `μ^m` lie in the first `f` rows.

Deduce James’s regularization theorem for the row Specht modules of §1.2:
`d_(λ,λʳᵉᵍ) = 1`, and `d_(λ,μ) ≠ 0 → λʳᵉᵍ ⊴ μ`. Put
`w_ν(μ) = dim (D^ν)_(i^μ)` for `p`-regular `ν,μ`. As `D^ν` is a quotient of
`S^ν`, the second lemma gives `w_ν(μ) ≠ 0 → ν ⊴ μ`. A composition series
of `S^μ`, the unitriangularity of §1.4 and the first lemma then give
`w_μ(μ) = ∏_m a_m(μ)!`. For every `λ`, additivity gives
`c(λ,μ) ∏_m a_m(μ)! = Σ_ν d_(λ,ν) w_ν(μ)`. If `d_(λ,ν) ≠ 0`, the case
`μ = ν` shows `c(λ,ν) ≠ 0`, hence `λʳᵉᵍ ⊴ ν`. In the case `μ = λʳᵉᵍ` only
`ν = λʳᵉᵍ` then contributes, and the first lemma gives `d_(λ,λʳᵉᵍ) = 1`.
This identifies the least constituent label in dominance order even when
the form quotient of `S^λ` vanishes. The argument uses §§1.1, 1.4 and 2.1
only. It is the restriction-side form of the proof by `r`-induction of
projective characters in James–Kerber, 6.3.50–6.3.57. The chain bound and
diagonal uniqueness are the iterated forms of their one-step dominance
lemma 6.3.54 and unique-predecessor lemma 6.3.55, respectively.

**Checks.** At `p = 3` the bottom node of `(1,1,1)` moves from `(3,1)` to
`(1,2)`, giving `(2,1)`, and `(2,1,1,1,1,1,1)ʳᵉᵍ = (4,3,1)`. The ladder
sequence of `(2,1)` is `(0,2,1)`. Exactly one standard tableau of each of
the shapes `(2,1)` and `(1,1,1)` has this residue sequence and none of
shape `(3)`, in agreement with the `(2,1)` column of the §1.4 matrix. The
sign module has weight `(0,2,1)` and the trivial module `(0,1,2)`: the
opposite sign of the content would attach the ladder sequence of `(2,1)`
to the trivial module. At `p = 2` the ladder sequence of `(2,1)` is
`(0,1,1)` with `a_2 = 2`, and both standard tableaux of shape `(2,1)`
have it.

## Scope and ownership

This roadmap owns modular Specht and decomposition theory in both
labellings, ordered abaci, the integral symmetric-group centre calculation
used for Nakayama’s theorem, the block and defect formulas, and
regularization. It identifies the Murphy cell modules of TypeAHeckeAlgebras
at `q = 1` with the dual row Specht modules. ModularCharactersAndBlocks
supplies the general block theory.

This roadmap proves the transpose duality of §1.2 over every commutative
ring. Over a characteristic-zero field, tensoring by `sgn` and using the
tabloid-form self-duality of `S^{λ′}` gives `S^λ ⊗ sgn ≅ S^{λ′}`. SchurWeyl
constructs its normalized intertwiner, proves the self-duality and supplies
the ordinary characters.
[SchurWeyl §4.2](../RepresentationTheory/SchurWeyl/README.md#42-the-sign-transpose-intertwiner-t_%CE%BB)
· [§4.3](../RepresentationTheory/SchurWeyl/README.md#43-the-character-identity-and-specht-self-duality)

A planned roadmap on branching and block equivalences would take the
labelled modules, additive elements `X_j` and block projectors from here for
categorical branching, the Mullineux involution, the graded Hecke/KLR
comparison and the Scopes and RoCK equivalences. ModularSchurWeyl identifies
`S^λ`, `S_λ` and, for restricted
`λ`, `D_λ` as the multilinear parts of the costandard, Weyl and simple
polynomial modules, respectively, and compares decomposition numbers.
[ModularSchurWeyl](../ModularSchurWeyl/README.md)

## Exact supplier contracts

### From Mathlib

Use `Nat.Partition.countRestricted` for the upper simple labels, the
`p`-regular partitions, and
`Nat.Partition.card_restricted_eq_card_countRestricted` for the count
in §1.3. Use `Representation`, `Subrepresentation.quotient`,
`Representation.IsIrreducible`, `MonoidAlgebra`, the centre as a
`Subalgebra.center`, and `Sylow`.
[Glaisher’s theorem](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Combinatorics/Enumerative/Partition/Glaisher.html)

### From SchurWeyl and the symmetric-group library

Use Layers 0–5 for tableaux, the tabloid form, ordinary simple characters
and the rational standard basis. §7.3 supplies the rim-hook character rule
at a one-cycle, which gives the ordinary restriction rule used in §2.1.
Use `YoungDiagram.cellContent`, `betaNumber`,
`IsRimHook.card_add_betaNumber` and `exists_isRimHook_rimHookRows_eq_Icc`
for Layer 0. Use `TauCeti.partitionEquivConjClasses` for cycle types,
including fixed points. In `Nat.Partition.Dominates μ λ`, declared in
`TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`, the sum of
the first `t` parts of `μ` is at least that of `λ` for every `t`, with both
lists in decreasing order. [SchurWeyl](../RepresentationTheory/SchurWeyl/README.md)

Use `TauCeti.spechtModule`, `tabloidForm` and `orthogonalSubrepresentation`.
The form on the Specht module is the restriction of `tabloidForm` along the
existing inclusion. Sign twists use `TauCeti.signLinearCharacter`. The
integral standard basis and
field-general submodule theorem extend the rational
`TauCeti.spechtModuleStandardBasis` and
`TauCeti.spechtSubrepresentation_le_or_le_orthogonal`. Use
`Representation.IsIrreducible.nonempty_equiv_trivial_or_standard_perm_fin_three`
for the characteristic-two comparison.

### From ModularCharactersAndBlocks

Use §§1.2–1.3 for lattice reduction and lifting block idempotents, §2.2 for
Brauer’s count over an algebraically closed field, §2.4 for the decomposition
map, §3.1 for Brauer reciprocity, and §§0.2 and 4.2 for primitive central
idempotents, central-character congruences and the block partitions. For
§2.3 above use §§6.1–6.2 for projection to centralizer coefficients,
multiplicativity on invariants, scalar extension of blocks over a splitting
field, `IsDefectGroup` and the defect-zero criterion.
The trivial action of a normal `p`-subgroup on simples is §8.1, also applied
to the base group in the wreath product.
[ModularCharactersAndBlocks](../RepresentationTheory/ModularCharactersAndBlocks/README.md)

### From ModularCharactersAndBlocksPartII

Use §6.1 in §2.2 above to identify the ordinary characters of a block
with one connected component of the Brauer graph.
[ModularCharactersAndBlocksPartII](../ModularCharactersAndBlocksPartII/README.md)

### From GrothendieckEulerForms

Use Layers 2 and 4 for the exact and projective groups and the Cartan map.
The module-theoretic entries are `TauCeti.jordanHolderMultiplicity`,
`TauCeti.IsProjectiveCover` and `TauCeti.cartanMatrix_apply`.
[GrothendieckEulerForms](../GrothendieckEulerForms/README.md)

### From TypeAHeckeAlgebras

For the normalization comparison in §2.1, specialize the additive recursion
of §1.6 at `q = 1`. The classical polynomial, centre and block
calculations take place in the group algebra. For §1.5 use the cellular
basis and cell modules of §1.2, the cellular simples of §1.4 and the
triangular action of the additive elements on the tableau basis in §1.6, at
`q = 1`, in the form over every commutative ring stated there for the
additive elements. No supplier states the cellular composition-factor bound
(Graham–Lehrer, Proposition 3.6), so §1.5 proves it for the cell order of §1.2
to obtain the dominance bound used to identify these simples. The value
`q = −1` also has `Q = 1` and differs by the sign twist
of §1.1 there, which would exchange `S_λ` with `S^{λ′}`.
[TypeAHeckeAlgebras](../TypeAHeckeAlgebras/README.md)

### Existing formalizations

Ellis’s induction by tensoring on the left and his distinction between
projective and module Grothendieck groups fix the conventions for the
graded comparison downstream. Holman develops ordinary Specht theory.
ZeroFree provides explicit abacus arithmetic and states the literature
inputs to its main results. Coordinate with the authors before integrating
code from these projects. [Ellis](https://github.com/apellis/categorification-lean)
· [SymmetricGroupRep](https://github.com/blake-holman/SymmetricGroupRep)
· [ZeroFree](https://github.com/AxiomMath/ZeroFree)

## References

- G. James, *The Representation Theory of the Symmetric Groups*, LNM 682
  (1978), §§4, 7–8, 10–12 and 17 for the submodule theorem, basis,
  simple labels, composition factors and a Specht series for a permutation
  module, and Theorem 8.15 for the duality with the transposed shape.
  [Book](https://doi.org/10.1007/BFb0067708)
- G. James, *On the decomposition matrices of the symmetric groups. II*,
  J. Algebra **43** (1976), 45–54, Theorem A, p. 47, for regularization.
  [Article](https://doi.org/10.1016/0021-8693(76)90143-5)
- G. James and A. Kerber, *The Representation Theory of the Symmetric
  Group* (1981), §2.7, pp. 76–78, for the abacus, Theorem 6.2.39 for the shape
  of a defect group, Theorem 6.2.45 for the defect groups of the block of
  weight `w`, and 6.3.45–6.3.59 for ladders and regularization. Section 2.4
  adapts their proof by residue induction of projective characters to residue
  restriction. [Chapter 2](https://doi.org/10.1017/CBO9781107340732.007)
  · [Chapter 6](https://doi.org/10.1017/CBO9781107340732.011)
- A. Kleshchev and D. Nakano, *On comparing the cohomology of general
  linear and symmetric groups*, Pacific J. Math. **201** (2001), 339–355,
  §2.1, (2.1.1), for the two simple labellings. D. Hemmer and D. Nakano,
  *Specht filtrations for Hecke algebras of type A*, J. London Math. Soc.
  **69** (2004), 623–638, §2.2, p. 625, give `D_λ = soc S^λ` and
  write `S_λ = (S^λ)*`. A. Kleshchev,
  A. Mathas and A. Ram, *Universal graded Specht modules for cyclotomic
  Hecke algebras*, Proc. London Math. Soc., introduction and Theorem 7.25,
  use the opposite Specht positions after forgetting the grading.
  [Kleshchev–Nakano](https://doi.org/10.2140/pjm.2001.201.339)
  · [Hemmer–Nakano](https://doi.org/10.1112/S0024610704005186)
  · [Kleshchev–Mathas–Ram](https://doi.org/10.1112/plms/pds019)
- A. M. Vershik and A. Yu. Okounkov, *A new approach to the representation
  theory of the symmetric groups. II*, arXiv:math/0503040 (2005), Proposition 5.3,
  Theorem 5.8 and Proposition 6.1 for the content vectors of standard
  tableaux, the joint spectrum of the Jucys–Murphy elements and the
  seminormal form. [arXiv](https://arxiv.org/abs/math/0503040)
- J. J. Graham and G. I. Lehrer, *Cellular algebras*, Invent. Math.
  **123** (1996), 1–34, Proposition 3.6 for the order on the composition
  factors of a cell module. [Article](https://doi.org/10.1007/BF01232365)
- G. E. Murphy, *The idempotents of the symmetric group and Nakayama’s
  conjecture*, J. Algebra **81** (1983), 258–265. C. Ryba, *Stable
  centres I: wreath products*, Proposition 3.11 for the triangular
  class-sum expansion in the integral centre and Theorem 3.15 for the
  residue proof of Nakayama’s theorem. [Murphy](https://doi.org/10.1016/0021-8693(83)90219-3)
  · [Ryba](https://arxiv.org/abs/2107.03752)
- M. Wildon, *Vertices of Specht modules and blocks of the symmetric
  group*, Theorems 3.3–3.4 and §6 for the classical block and defect
  statements and the hook-length calculation of the order.
  [Article](https://arxiv.org/abs/0907.0811)
- J. Chuang and R. Rouquier, *Derived equivalences for symmetric groups and
  `sl₂`-categorification*, Ann. of Math. **167** (2008), §7.1, Theorem 7.8
  for the statement of the Brauer image on the fixed letters, given there
  without proof and with references to L. Puig, *The Nakayama conjecture
  and the Brauer pairs*, Publ. Math.
  Univ. Paris 7, vol. 25 (1987), 171–189, and M. Broué, *Les `ℓ`-blocs des
  groupes `GL(n,q)` et `U(n,q²)` et leurs structures locales*, Astérisque
  **133–134** (1986), §2, p. 166, Theorem (2.2) and Proposition (2.4).
  [Chuang–Rouquier](https://doi.org/10.4007/annals.2008.167.245)
  · [Broué](https://www.numdam.org/item/SB_1984-1985__27__159_0/)
