# Roadmap: exact module categories for finite supergroups and Taft algebras

**Summary.** Classify indecomposable exact module categories over `Rep(G ⋉ W,u)` and
over the Taft Hopf algebra `H_ℓ`. Supergroup data consist of `H ≤ G`, an `H`-stable
`Y ⊂ W`, an invariant quadratic form `B` and a projective factor set. The classification
objects are **right modules in the tensor category over the right-simple normal-form
algebras**, with their tensor action. Their identification with graded or ungraded
Clifford-projective modules is a further comparison involving both Clifford rank and `u ∈ H`.
For every positive divisor `d ∣ ℓ`, the Taft classification has one nonsemisimple category
and one scalar-parameter family of semisimple categories, each with `d` simple objects.

Retain the full algebra-object structure, exactness, internal Ends and module equivalences;
an ordinary algebra list or a count of simples is not the categorical classification.

The primary source is Etingof–Ostrik [EO] §4, with EGNO §7.25.1 as the book-level target.

## Conventions and ownership

- `k` is algebraically closed; supergroup layers assume `char(k) ≠ 2`.
  Taft layers assume `ℓ ≥ 2` and a primitive `ℓ`-th root `ζ`, hence `char(k) ∤ ℓ`.
- `FiniteSupergroupDatum` consists of a finite group `G`, finite-dimensional representation
  `W`, and central `u` with `u² = 1` and `u|_W = −1`. Objects of `Rep(G ⋉ W,u)` have
  `u` equal to parity. At `W = 0` this is ordinary `Rep(G)` as a tensor category;
  its symmetry differs when `u ≠ 1`.
- `StableSubdatum` records the subgroup and stable subspace; `StableQuadraticSubdatum` adds
  the invariant form. `Cl(Y,B)` has `y² = B(y,y)`;
  all super tensor products use the Koszul sign. Graded and ungraded module categories
  must be compared with their tensor actions, not identified by changing a parity convention.
- `SupergroupModuleAlgebraData` records the actual group automorphisms, odd derivations,
  signed Leibniz law and covariance. A right ideal object is a linear subspace closed under
  **right multiplication** and stable under every group action and odd derivation.
  This is not the ordinary two-sided-simple or ordinary semisimple condition.
- HopfologicalAlgebra §7.3 owns the super graded ambient, Nichols and Taft constructions;
  Mathlib owns Clifford grading and graded tensor products. This roadmap owns their modules
  and right-ideal comparisons, not a second construction of those carriers.
- Section 0.2 below owns the supergroup carrier `k[G] ⋉ ΛW` and its superrepresentation
  category over `char(k) ≠ 2`, the wider hypothesis, so a roadmap that needs only the
  characteristic-zero case cites 0.2 rather than building the carrier a second time. The
  triangular and septuple classifications are not owned here; 2.3 supplies their
  fibre-functor input only.
- FiniteTensorAndExactModuleCategories supplies finite exact-module and internal-End
  interfaces; TensorMoritaAndCentres §3.3 supplies the simple-algebra exactness theorem.
  The ordinary right-simple finite-group lemma needed here is stated in 2.1, not attributed
  to TensorMoritaAndCentres §§4.4–4.5, which do not classify such algebras.

## Layer 0: super and algebra carriers

### 0.1 Supermodules and odd linear algebra

Consume the bicharacter category of HopfologicalAlgebra §7.3 with `G = ℤ/2` and
`χ(i,j) = (−1)^(ij)`. Supply parity shift, supermodules over its graded algebras and
restriction along isometric inclusions. Consume Mathlib `CliffordAlgebra.evenOdd`,
`CliffordAlgebra.gradedAlgebra` and `GradedTensorProduct`, proving the generator and
universal-property adapters to the categorical supermodule carrier.

*Needs:* HopfologicalAlgebra §7.3;
Mathlib `LinearAlgebra/CliffordAlgebra/Grading.lean` and
`LinearAlgebra/TensorProduct/Graded/Internal.lean`. Source: [EO] §4.2, pp. 20–21.

### 0.2 Finite supergroup tensor categories

Construct the Hopf superalgebra `k[G] ⋉ ΛW` from the bicharacter category of 0.1 and the
group algebra, over an algebraically closed field with `char(k) ≠ 2`. Construct its
parity-restricted superrepresentation category `Rep(G ⋉ W,u)`, and prove it finite, abelian
and rigid, with the symmetric tensor structure and the tensor action
`v(s ⊗ z) = (vs) ⊗ z + (−1)^|s| s ⊗ vz`.
Construction over `char(k) ≠ 2` asserts no super Kostant theorem and no triangular
classification in positive characteristic; both are stated elsewhere and neither is used below.
At `W = 0`, compare ordinary `Rep(G)` with the transported super symmetry.

*Needs:* 0.1;
FiniteTensorAndExactModuleCategories §§0.1–0.4; HopfologicalAlgebra §§2.1, 3.1, 7.3.
Source: [EO] §4.2, p. 20.

### 0.3 Right-simple internal Ends

For an indecomposable exact module category and simple object `m`, identify
`A = internalEnd(m)` with a right-simple algebra object and `m` with its regular right module.
Conversely, a nonzero right-simple algebra has no nontrivial two-sided ideal object, so
TensorMoritaAndCentres §3.3 supplies exactness; use the regular module and reconstruction to
prove indecomposability. Keep these implications separate from the ordinary radical argument.
For reconstruction through FiniteTensorAndExactModuleCategories §3.2, establish both
that `[m,−]` is right exact and that every object is a quotient of `X ⋅ m` for some `X`.
For the simple object in an indecomposable exact module category, prove the module-generator
condition; exactness alone must not replace it.

In supergroup or Hopf representation categories, prove that right ideal objects are exactly
ordinary right ideals stable under the complete action. `SupergroupModuleAlgebraData.IsRightSimple`
is the native linear-subspace contract for this comparison; it never uses left ideals instead.

For a homogeneous right module element `m` and odd generator `t`, keep the actual right
action `R_t(m) = m·t`. Its compatibility is `D(m·t) = D(m)·t + (−1)^|m|m·δ(t)`.
If converting to a left graded-opposite operator, put `T_t(m) = (−1)^|m|m·t`; then
`t² = c` gives `T_t² = −c`, and `δ(t) = 1` gives `DT_t + T_tD = 1`.
This sign must be transported in every Clifford realization; a left matrix with square
`c` is not automatically a right module for that same quadratic form. The tensor action
is the action on `S ⊗ M`, with right multiplication on the second factor and the odd
operator `D_S ⊗ 1 + parity_S ⊗ D_M`; verify its associator and full `G`-covariance.

*Needs:* FiniteTensorAndExactModuleCategories §§2.1–2.2, 3.1–3.2;
TensorMoritaAndCentres §3.3. Source: [EO] Lemma 4.2, p. 20; the converse consumes the supplier.

## Layer 1: finite-supergroup module categories

The dependency order is 1.1 → 1.3 → 1.2; the algebra construction does not depend on an
asserted decomposition of the raw supermodule category.

### 1.1 Raw Clifford–projective supermodules

For stable `Y`, invariant `B` and normalized factor set `ψ_raw` on `H`, construct
`M₀(Y,B,H,ψ_raw)`, the finite supermodules of `k_ψ_raw[H] ⋉ Cl(Y,B)`.
The even projective `H`-operators and odd Clifford operators satisfy
`h∂ᵥ = ∂_(hv)h`. Give the tensor action of [EO] §4.2 with its associator and unit.
Prove exactness using projectivity over the twisted group algebra and freeness over
`Λ(ker B)`, with all hypotheses stated. Do not declare this category indecomposable.

*Needs:* 0.1–0.3; RepresentationTheory/InductionRestriction §§7.2–7.3.
Source: [EO] §4.2, p. 21.

### 1.2 The classification object and realization problem

Define `M(Y,B,H,ψ) = RightMod_C(A(Y,B,H,V))`, where `C = Rep(G ⋉ W,u)` and
`A` is the right-simple algebra of 1.3. Here `V` is an irreducible projective
`H`-representation of multiplier `ψ` in the **normal-form algebra convention**.
Prove independence of `V` up to module equivalence and of auxiliary splittings.

Give the complete realization dictionary to graded or ungraded modules over
`k_ψ_raw[H] ⋉ Cl(Y,B)`. Its cases involve both `r = dim(Y/ker B)` modulo two
and `u ∈ H`, with projective lifts, the spin multiplier and the extension to `Ĥ` retained.
Prove the conversion between `ψ` and `ψ_raw`, including the factor orientation
`ψ_raw ψ₀⁻¹` in the applicable spinor convention. Do not assume the raw and normal-form
factor sets have identical meanings before that comparison is proved.
In a fixed compatible spinor lift, diagonal tensor actions multiply multipliers:
`ψ_raw = ψ_V ψ_S`, hence `ψ_V = ψ_raw ψ_S⁻¹`. This elementary identity does not
prove the general realization dictionary: parity-homogeneous lifts, right/left conversion
and the `u ∈ H` branches must first be constructed. Do not use it as a new assumption
or identify the normal-form class with the raw class without that construction.

The parity-only rule in [EO] p. 21 is contradicted by the C₂ checks in 4.1.
The definition here therefore uses the right-module carrier, not that rule, a reversed rule,
or an arbitrary summand of `M₀`. Classify simples and supply the complete realization
equivalences as targets; the general case table is not inferred from the C₂ computation.

*Needs:* 1.1, 1.3; RepresentationTheory/InductionRestriction §7.3;
Mathlib Clifford grading. Source: [EO] §4.2, pp. 21–22, with the source issue stated above.

### 1.3 Normal-form algebra and internal-End formula

Put `K = ker B ⊂ Y ⊂ W`, `X = W/K`, and `Ĥ = ⟨H,u⟩`. The nondegenerate form on
`Y/K` induces its dual form; pull it back along `X∗ → (Y/K)∗` to obtain `q` on `X∗`.
Construct the algebra object

`A(Y,B,H,V) = Ind_Ĥ^G(Ind_H^Ĥ End(V) ⊗ₛ Cl(X∗,q))`.

`End(V)` is an ordinary algebra with its honest conjugation action; induced algebras are
function algebras with pointwise multiplication. The `u`-action on `Ind_H^Ĥ End(V)` supplies
its grading, the Clifford generators are odd, and the tensor product is the signed one.
The `W`-action is the odd derivation obtained by evaluation on `X∗`, compatible with the
group action and the quadratic relations. Prove the algebra-object equations and right
simplicity directly. The difference between `Ĥ = H` and `[Ĥ:H] = 2` is part of the carrier.

After 1.2's realization comparison, identify this normal form with the internal End of a
simple object, with its complete action. The converse recovery of data belongs to 2.1–2.2.

*Needs:* 0.3, 1.1; RepresentationTheory/InductionRestriction §§0.1, 7.2–7.3, 7.7;
FiniteTensorAndExactModuleCategories §3.2. Source: [EO] formula immediately before
Theorem 4.5, pp. 21–22. Projective-factor conventions are compared in 1.2.

## Layer 2: supergroup classification

### 2.1 Ordinary core and derivation reconstruction

State the ordinary core explicitly: over an algebraically closed field of any characteristic,
a nonzero right-simple algebra in `Rep_k(G)` is `Ind_H^G End(V)`, with `V` irreducible
projective over `H`. Prove [EO] Lemma 4.3, p. 20: the radical vanishes by invariance;
the group acts transitively on central primitive idempotents; a block is a matrix algebra;
its projective stabilizer representation is irreducible by right simplicity.
This is the `W = 0` core, not a supplied classification from TensorMoritaAndCentres.

For a right-simple supergroup algebra, define `A₋₁ = 0` and
`Aᵢ = {a | ∂ᵥa ∈ Aᵢ₋₁ for every v ∈ W}`. Prove exhaustion, multiplicativity and
group stability, and apply the ordinary core to `A₀`. Recover the stabilizer, projective
multiplier, quotient `W/W′` and odd intertwiners. Their squares produce the invariant form.
Prove generation, right simplicity and identification with the normal form of 1.3, not
merely a surjection onto the algebra. Preserve the `Ĥ` reduction in the source's proof.

*Needs:* 0.3, 1.3; finite filtrations and semisimple algebra blocks.
Source: [EO] Lemma 4.3 and proof of Theorem 4.5, pp. 22–23.

### 2.2 Classification and equivalence relation

Every indecomposable exact module category is equivalent to a right-module category `M`
of 1.2. In the normal-form parameter convention, equivalence holds exactly when some
`g ∈ G` transports `H,Y,B` and the projective multiplier class to the corresponding primed
data. Construct the module equivalence and inverse; recover the conjugacy and cohomology
witnesses from internal Ends and Morita comparison. The dictionary to the raw `M₀` tuples
is part of 1.2, not an assumed identification of incorrectly selected summands.

*Needs:* 1.2–1.3, 2.1. Source: [EO] Theorem 4.5 with the corrected carrier.

### 2.3 Fibre functors and the triangular comparison

Classify which right-module categories `M` are equivalent to finite-dimensional vector spaces.
Prove the criterion in the normal-form convention: nondegenerate `B` and nondegenerate
projective factor set (`k_ψ[H]` simple), including the spin/factor conversion from 1.2.
Construct the resulting fibre functors and prove the converse using the actual module carrier.

In characteristic zero compare these fibre functors with the triangular Hopf algebras having
the given representation category. This section supplies the fibre-functor side of that
comparison only: the classification of triangular Hopf algebras with the Chevalley property,
by the septuple of [EG], is not a target of this roadmap, and nothing stated here depends on
it. No positive-characteristic triangular classification follows from Theorem 4.5 alone.

*Needs:* 1.2, 2.2; TensorFibreFunctorsAndReconstruction §0.2;
TannakianCategories §4.4.
Source: [EO] pp. 23–24; [EG].

## Layer 3: Taft module categories

### 3.1 Supplied Taft algebra and right ideals

Consume the Taft algebra of HopfologicalAlgebra §7.3 with dictionary
`g = K`, `x = d`, `ζ = q`, `ℓ = N`. Its relations and coproduct are
`g^ℓ = 1`, `x^ℓ = 0`, `gxg⁻¹ = ζx`,
`Δg = g ⊗ g`, `Δx = x ⊗ 1 + g ⊗ x`, `Sx = −g⁻¹x`.
For its module algebras, identify `g` with an automorphism and `x` with a skew derivation
`∂(ab) = ∂(a)b + g(a)∂(b)`, `∂^ℓ = 0`, `∂g = ζ⁻¹g∂`.
Prove the stable-right-ideal/right-ideal-object dictionary.

*Needs:* HopfologicalAlgebra §§2.1, 3.1, 7.3; 0.3.
Source: [EO] §4.3, p. 24. No second Taft or unspecified Nichols carrier is planned here.

### 3.2 Filtration and normal forms

For a right-simple Taft module algebra use `A₋₁ = 0`, `Aᵢ = {a | ∂a ∈ Aᵢ₋₁}`.
Prove exhaustion, multiplicativity and `g`-stability, and
`A₀ ≅ k[G/H]` for the subgroup of order `d ∣ ℓ` in `G = ⟨g⟩`.
If `A = A₀`, obtain the nonsemisimple family. Otherwise construct the normalized generator
`y`, with `∂y = 1`, `g(y) = ζ⁻¹y` and the source's idempotent covariance relations.
Prove `y^ℓ = λ·1` and define `A(d,λ)` with the actual module-algebra action.
`TaftRank` records the positive divisor and `TaftSemisimpleParameter` its scalar label.

*Needs:* 0.3, 3.1; finite cyclic actions and idempotents.
Source: [EO] proof of Theorem 4.10, pp. 24–25.

### 3.3 Classification theorem

Prove `A(d,λ)` is right-simple and projective as a Taft representation and has a semisimple
module category with `d` simples, including `λ = 0`. Distinct `(d,λ)` give inequivalent
module categories; preserve the internal-End argument and independence of the chosen simple.
For each positive divisor there is exactly one nonsemisimple category and one `k`-parameter
semisimple family. Normalization `∂y = 1` forbids arbitrary rescaling of the parameter.

*Needs:* 0.3, 3.2; FiniteTensorAndExactModuleCategories §3.2.
Source: [EO] Theorem 4.10, pp. 24–25.

## Layer 4: checks and comparisons

### 4.1 Boundary and C₂ controls

- At `W = 0`, reduce 2.2 to the ordinary core of 2.1 and [EO] Proposition 4.1.
- For `G = C₂ = ⟨u⟩`, `W` a line, trivial factor set, the corrected right-module objects
  have the following cases (the scalar `b` is nonzero in the nondegenerate cases).

```text
H   Y  B     Realization                    Simples  Semisimple
C₂  0  zero  super vector spaces            2        yes
C₂  W  zero  super exterior modules Rep(W)  2        no
C₂  W  b≠0   ungraded Clifford modules      2        yes
1   0  zero  ungraded vector spaces         1        yes
1   W  zero  ungraded exterior modules      1        no
1   W  b≠0   graded Clifford modules        1        yes
```

  Prove these by the right-module algebra and odd derivation, including the induced algebra
  at `[Ĥ:H] = 2`. They are not a general parity rule. In raw `M₀(0,0,1,1) = sVec`, the
  tensor odd line interchanges the two simples, so it is indecomposable but is not the
  one-simple classification object. For raw `M₀(W,b,C₂,1)`, `u·parity` is a module
  automorphism with both eigenvalues, so it splits despite odd Clifford rank.
- Example 4.7 has two kinds, with one and two simple objects; semisimplicity corresponds
  to nondegenerate `B`. The six cases above also distinguish the zero form's nonsemisimple
  categories from the nondegenerate ones.
- At `ℓ = 2`, retain all four Taft families: `d = 1,2`, nonsemisimple and semisimple
  `λ ∈ k`, including zero. Match the four right-simple supergroup algebra families
  `k`, `Cl₁` with zero derivation, `k[x]/(x²−c)` with `∂x = 1`, and its signed product
  with `Cl₁`; the parity-only rule misses one family.
- Compare `d = ℓ` with the Montgomery–Schneider algebra in Remark 4.11. Check exactness
  in a nonsemisimple category using projective action, not semisimplicity of the ambient.

*Needs:* 1.2–1.3, 2.1–2.3, 3.3; HopfologicalAlgebra §7.3.
Source: [EO] Examples 4.7, 4.9 and Remark 4.11; the corrected C₂ controls are derived here.

## Exact supplier contracts

- Mathlib owns Clifford grading and `GradedTensorProduct`; HopfologicalAlgebra §7.3 owns
  the bicharacter ambient and Taft algebra. Sections 0.1, 3.1 supply their module adapters.
- FiniteTensorAndExactModuleCategories §§2.1–2.2, 3.1–3.2 supplies exactness and internal
  Ends; TensorMoritaAndCentres §3.3 supplies categorical simple-algebra exactness.
- RepresentationTheory/InductionRestriction §§0.1, 7.2–7.3, 7.7 supplies induction,
  projective factor sets, twisted algebras and the action adapters. Section 2.1 owns the
  ordinary right-simple finite-group classification used by the super derivation proof.
- Section 0.2 owns the supergroup carrier over `char(k) ≠ 2`, which covers the
  characteristic-zero case, so no other roadmap is needed for it here. The triangular and
  septuple classifications are outside this roadmap; 2.3 supplies fibre functors to them.
- TensorFibreFunctorsAndReconstruction §0.2 supplies ordinary reconstruction;
  TannakianCategories §4.4 supplies the super fibre-functor comparison.

## References

- [EO] P. Etingof and V. Ostrik, *Finite tensor categories*, Moscow Mathematical Journal
  4 (2004), 627–654, [arXiv:math/0301027v2](https://arxiv.org/abs/math/0301027v2).
  Every page locator above refers to **arXiv v2**, not the journal pagination;
  the proof of Theorem 4.5 is on pp. 22–23.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS, 2015,
  §7.25.1.
- [CSZ] K. Coulembier, M. Stroiński, T. Zorman, *Simple algebras and exact module
  categories*, [arXiv:2501.06629v2](https://arxiv.org/abs/2501.06629v2), Theorem 7.1;
  consumed through TensorMoritaAndCentres §3.3.
- [EG] P. Etingof and S. Gelaki, *Classification of finite-dimensional triangular Hopf
  algebras with the Chevalley property*, Mathematical Research Letters 8 (2001), 249–255.
