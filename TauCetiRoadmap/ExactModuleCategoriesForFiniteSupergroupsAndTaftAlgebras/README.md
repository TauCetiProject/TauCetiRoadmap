# Roadmap: exact module categories for finite supergroups and Taft algebras

**Summary.** This roadmap classifies indecomposable exact module categories
over two basic nonsemisimple finite tensor categories.  For a finite
supergroup tensor category `Rep(G ⋉ W, u)`, the classification data are an
`H`-stable subspace `Y ⊂ W`, an invariant quadratic form `B` on `Y`, a
subgroup `H ≤ G` and a projective factor set `ψ`.  The resulting module
category is built from the Clifford algebra of `(Y,B)` and the twisted group
algebra of `(H,ψ)`.  For the Taft Hopf algebra `H_ℓ`, every divisor `d ∣ ℓ`
supports one nonsemisimple indecomposable exact module category and a
one-parameter family of semisimple ones, all with `d` simple objects.

The proofs classify simple algebra objects through their module categories,
using internal Ends and filtrations by odd or skew derivations.  They retain
the module action, exactness witness and equivalence relation; a list of
ordinary algebras is not the categorical conclusion.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication.  The roadmap was developed with **Muse Spark and
Codex**, from EGNO §7.25.1 and the primary Etingof--Ostrik paper cited below.
This attribution does not claim independent expert review.

## Conventions and ownership boundary

- The base `k` is algebraically closed.  In the supergroup layers
  `char(k) ≠ 2`.  The Taft layers fix `ℓ ≥ 2` and a primitive `ℓ`-th root
  `ζ ∈ kˣ`, so `char(k) ∤ ℓ`.
- A finite supergroup datum is a finite group `G`, a finite-dimensional
  representation `W`, and a central element `u ∈ G` with `u²=1` acting as
  `−1` on `W`.  The category `Rep(G ⋉ W,u)` consists of superrepresentations
  on which `u` is the parity automorphism.  It is not ordinary `Rep(G)`.
- `Cl(Y,B)` uses the relation `y²=B(y,y)`.  Tensor products of its graded
  algebras and modules use the Koszul sign.  An ordinary ungraded Clifford
  algebra cannot silently replace this carrier.
- `FiniteTensorAndExactModuleCategories` supplies finite tensor categories,
  exact module categories, internal Homs and their algebra realization.
  `TensorMoritaAndCentres` §3.3 supplies the characteristic-independent
  theorem that simple algebra objects are exact and its categorical radical
  criterion.  Those general results are consumed, not reproved.
- `TensorMoritaAndCentres` §4.4--§4.5 proposed in PR #6631 owns the ordinary
  finite-group classification by `(H,ψ)`.  This roadmap imports it as the
  `W=0` boundary case and owns only the supergroup and Taft extensions.
- `HopfologicalAlgebra` supplies finite Hopf-module categories, module
  algebras and smash products.  Its Taft and Sweedler examples do not classify
  their exact module categories.  The pointed-Hopf and distinguished-object
  targets proposed in PR #6418 are likewise suppliers, not competing owners.
- A right-simple algebra means an algebra object with no nonzero proper right
  ideal object.  This is stronger than having no ordinary invariant right
  ideal after forgetting the tensor-category structure; every comparison
  below proves the dictionary it uses.

## Layer 0: super and algebra carriers

### 0.1 Super vector spaces and odd linear algebra

Construct finite-dimensional `ℤ/2`-graded vector spaces as a symmetric
monoidal category with Koszul braiding.  Supply even morphisms, parity shift,
graded tensor products, graded algebras and their module categories.  Prove
that the tensor product of homogeneous maps has the required sign and that
the parity automorphism is monoidal.

Construct the graded Clifford algebra `Cl(Y,B)` of a finite-dimensional
space with quadratic form.  Identify its even/odd grading with Mathlib's
`CliffordAlgebra.evenOdd`, including the generator and universal-property
comparisons.  Give the supermodule carrier and restriction along an
isometric inclusion.  Do not infer the super tensor product from the
ordinary multiplication on `CliffordAlgebra`.

*Needs:* Mathlib `CliffordAlgebra`, its `Grading` and `Even` files;
`TensorProductCombinatorics` §1.1.  Source: [EO] §4.2, pp. 20--21.

### 0.2 Finite supergroup tensor categories

For `(G,W,u)` as above construct the Hopf superalgebra representing
`G ⋉ W`, with the odd primitive action of `W`, and its finite-dimensional
superrepresentation category `Rep(G ⋉ W,u)`.  Prove the tensor product action

`v · (s ⊗ z) = (v · s) ⊗ z + (−1)^|s| s ⊗ (v · z)`

and the restriction to representations on which `u` acts by parity.  Supply
the finite abelian, rigid and symmetric monoidal structures and compare the
case `W=0` with ordinary `Rep(G)`.

*Needs:* §0.1; `FiniteTensorAndExactModuleCategories` §§0.1--0.4;
`HopfologicalAlgebra` §§2.1, 7.1.  Source: [EO] §4.2, p. 20.

### 0.3 Right-simple internal Ends

For an indecomposable exact module category `M` and a simple object `m`,
prove that `A=internalEnd(m)` has no nontrivial right ideal object.  Conversely,
use `TensorMoritaAndCentres` §3.3 to prove that a right-simple algebra gives
an exact module category and identify the distinguished simple regular
module.  State precisely the hypotheses under which the two constructions
are mutually inverse up to Morita equivalence.

For a Hopf or Hopf-superalgebra representation category, identify categorical
right ideals with ordinary right ideals stable under the full action.  This
dictionary is required before the filtration arguments below.

*Needs:* `FiniteTensorAndExactModuleCategories` §§2.1--2.3, 3.1--3.2;
`TensorMoritaAndCentres` §3.3.  Source: [EO] Lemma 4.2 and §4.

## Layer 1: finite-supergroup module categories

### 1.1 Clifford--projective construction

Let `H ≤ G`, let `Y ⊂ W` be `H`-stable, let `B` be an `H`-invariant
quadratic form on `Y`, and let `ψ` be a normalized multiplicative
`kˣ`-valued factor set on `H`.  Construct the graded smash product

`k_ψ[H] ⋉ Cl(Y,B)`

and its finite-dimensional supermodule category `M₀(Y,B,H,ψ)`.  An object
has compatible Clifford operators `∂ᵥ` and projective `H`-operators, with
`h∂ᵥ=∂_(hv)h`.  Construct the `Rep(G ⋉ W,u)`-action by the formulas of
[EO] §4.2, together with its associator and unit constraints.

Prove exactness directly: projectivity is equivalent to the stated
projectivity over `k_ψ[H]` and freeness over the exterior algebra on
`ker(B)`.  No semisimplicity of the ambient finite tensor category is used.

*Needs:* §§0.1--0.3; `InductionRestriction` §§7.2--7.3 for factor sets and
twisted group algebras; Mathlib Clifford algebras.  Source: [EO] §4.2,
pp. 20--21.

### 1.2 Indecomposable summand and simple objects

Put `r=dim(Y/ker(B))`.  If `r` is odd, retain `M₀(Y,B,H,ψ)` as the
indecomposable category `M(Y,B,H,ψ)`.  If `r` is even, construct its two
equivalent indecomposable summands and choose one only up to module
equivalence.  Prove that the definition is independent of auxiliary
splittings.

For the unique irreducible graded or ungraded Clifford module `S` in the
appropriate parity, construct the spin factor set `ψ₀` of the `H`-action.
Classify the simple objects as `V ⊗ S`, where `V` runs over irreducible
projective `H`-representations with factor set `ψ ψ₀⁻¹`.  Keep the factor-set
orientation explicit.

*Needs:* §1.1; `InductionRestriction` §7.3; Mathlib
`CliffordAlgebra.even`.  Source: [EO] §4.2, pp. 21--22.

### 1.3 Internal-End formula

For a simple `V ⊗ S`, compute its internal End as the induced algebra built
from `End(V)` and the Clifford algebra on `(W/ker(B))∗`, with the actual
`G ⋉ W` action.  Prove it is right-simple and recover the input datum from
it.  This is an algebra-object isomorphism, not merely a vector-space
dimension formula.

*Needs:* §§0.3, 1.1--1.2; `InductionRestriction` §§0.1, 7.2--7.3, 7.7;
`FiniteTensorAndExactModuleCategories` §3.2.  Source: [EO] §4.2, formula
preceding Theorem 4.5.

## Layer 2: supergroup classification

### 2.1 Derivation filtration and reconstruction

Let `A` be a right-simple algebra in `Rep(G ⋉ W,u)`.  Define

`A₋₁=0`, `Aᵢ={a | ∂ᵥ(a)∈Aᵢ₋₁ for every v∈W}`.

Prove that this filtration is exhaustive, multiplicative and `G`-stable, and
that its bottom algebra `A₀` is semisimple with no nontrivial `G`-stable
right ideals.  Recover the stabilizer `H`, the projective representation
with factor set `ψ`, and the effective quotient `W/W′`.

Identify the odd degree-one intertwiners with `(W/W′)∗`.  Their squares are
central scalars, defining the invariant quadratic form `B`; prove that `A`
is the corresponding induced Clifford algebra rather than only a quotient.

*Needs:* §§0.3, 1.3; ordinary finite-group classification from PR #6631;
finite filtrations and semisimple finite-dimensional algebras.  Source: [EO]
proof of Theorem 4.5, pp. 22--24.

### 2.2 Classification and equivalence relation

Prove every indecomposable exact module category over `Rep(G ⋉ W,u)` is
equivalent to some `M(Y,B,H,ψ)`.  Prove
`M(Y,B,H,ψ) ≃ M(Y′,B′,H′,ψ′)` exactly when some `g∈G` transports `Y` to
`Y′`, `B` to `B′`, `H` to `H′`, and the transported factor set differs from
`ψ′` by a coboundary.  Construct the module equivalence and its inverse in
the forward direction, and recover the conjugacy witness from internal Ends
in the reverse direction.

*Needs:* §§1.1--1.3, 2.1.  Source: [EO] Theorem 4.5.

### 2.3 Fibre functors and triangular Hopf algebras

Prove `M(Y,B,H,ψ)` is equivalent to finite-dimensional vector spaces exactly
when `B` is nondegenerate and `k_ψ[H]` is simple.  Identify the latter with
nondegeneracy of `ψ` and construct the irreducible projective representation.
Classify the resulting fibre functors.

In characteristic zero, compare this output with finite-dimensional
triangular Hopf algebras with the Chevalley property.  Keep the statement
restricted to the source's hypotheses; Theorem 4.5 alone does not classify
all triangular Hopf algebras in positive characteristic.

*Needs:* §2.2; `TensorFibreFunctorsAndReconstruction` §§1.1--2.3;
`TannakianCategories` §4.  Source: [EO] pp. 23--24 and [EG].

## Layer 3: Taft module categories

### 3.1 Taft Hopf algebra and module-algebra action

Construct `H_ℓ` with generators `g,x` and relations

`g^ℓ=1`, `x^ℓ=0`, `gxg⁻¹=ζx`,

`Δg=g⊗g`, `Δx=x⊗1+g⊗x`, `εg=1`, `εx=0`,
`Sg=g⁻¹`, `Sx=−g⁻¹x`.

For an `H_ℓ`-module algebra `A`, identify the action of `g` with an
automorphism and the action of `x` with a `g`-skew derivation `∂` satisfying
`∂^ℓ=0` and `∂g=ζ⁻¹g∂`.  Prove that stable right ideals are exactly right
ideal objects in `Rep(H_ℓ)`.

*Needs:* `HopfologicalAlgebra` §§2.1, 3.1, 7.3; the Taft/Nichols carrier
proposed in PR #6418.  Source: [EO] §4.3, p. 24.

### 3.2 Filtration and normal forms

For a right-simple `H_ℓ`-module algebra define
`A₋₁=0`, `Aᵢ={a | ∂a∈Aᵢ₋₁}`.  Prove the filtration is exhaustive,
multiplicative and `g`-stable.  Show `A₀≅k[G/H]`, where
`G=⟨g⟩` and `H` is its unique subgroup of order `d` for a divisor `d∣ℓ`.

Separate the two cases.  If `A=A₀`, obtain the unique nonsemisimple module
category with `d` simple objects.  Otherwise construct the normalized
degree-one generator `y` with `∂y=1` and `g(y)=ζ⁻¹y`, derive all covariance
relations with the primitive idempotents of `k[G/H]`, and prove
`y^ℓ=λ·1` for a unique `λ∈k`.  Define the resulting algebra as `A(d,λ)`;
the relations must be derived with the source's left-action convention.

*Needs:* §§0.3, 3.1; finite cyclic actions and idempotent decompositions.
Source: [EO] proof of Theorem 4.10, pp. 24--25.

### 3.3 Classification theorem

Prove `A(d,λ)` is right-simple, projective as an object of `Rep(H_ℓ)`, and
has a semisimple module category with exactly `d` simple objects.  Prove the
algebras for different `(d,λ)` are pairwise nonisomorphic as module algebras
and the resulting module categories are pairwise inequivalent.  Include the
internal-End argument showing independence from the chosen simple object.

Conclude: for every `d∣ℓ` there is exactly one nonsemisimple indecomposable
exact module category with `d` simples, and exactly one `k`-parameter family
of semisimple indecomposable module categories with `d` simples.

*Needs:* §§0.3, 3.2; `FiniteTensorAndExactModuleCategories` §3.2.  Source:
[EO] Theorem 4.10.

## Layer 4: checks and comparisons

### 4.1 Boundary and low-rank checks

- At `W=0`, prove §2.2 reduces to the finite-group `(H,ψ)` classification
  owned by PR #6631.
- For `G=⟨u⟩≅C₂`, check the two parity types in [EO] Example 4.7 and prove
  semisimplicity is equivalent to nondegeneracy of `B`.
- At `ℓ=2`, identify `H₂` with Sweedler's Hopf algebra and enumerate the
  `d=1,2` families.  Keep the scalar parameter `λ`; scaling `y` is not
  automatically an allowed module-algebra equivalence.
- For `d=ℓ`, check `A(ℓ,λ)` against the Montgomery--Schneider algebra named
  in [EO] Remark 4.11.
- Verify exactness in a genuinely nonsemisimple case.  It must follow from
  the projective-action criterion, not from semisimplicity of `Rep(H_ℓ)`.

*Needs:* §§2.2, 3.3; `HopfologicalAlgebra` §7.3.  Source: [EO] Examples 4.7,
4.9 and Remark 4.11.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Mathlib supplies quadratic forms, Clifford algebras and their `ℤ/2` grading,
finite-dimensional linear algebra, subgroups and cyclic groups.  Tau Ceti
supplies factor sets, projective representations, twisted group algebras,
finite Hopf-module categories, module algebras and smash products.  Neither
library currently supplies the assembled supergroup category, the Taft
classification data or the classification theorems; Layers 0--3 build them.

### From existing roadmaps and live suppliers

`FiniteTensorAndExactModuleCategories` supplies exact-module and internal-End
interfaces.  `TensorMoritaAndCentres` §3.3 supplies simple-algebra exactness.
PR #6631 supplies the ordinary finite-group boundary.  `HopfologicalAlgebra`
and PR #6418 supply the underlying Hopf/Taft infrastructure.  Publication
must rebase on any live supplier it cites and use its landed section names.

## References

- [EO] P. Etingof and V. Ostrik, *Finite tensor categories*, Moscow
  Mathematical Journal 4 (2004), 627--654,
  [arXiv:math/0301027v2](https://arxiv.org/abs/math/0301027), especially §4,
  Proposition 4.1 and Theorems 4.5 and 4.10.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor
  Categories*, AMS, 2015, §7.25.1.
- [CSZ] K. Coulembier, M. Stroiński and T. Zorman, *Simple algebras and exact
  module categories*, [arXiv:2501.06629v2](https://arxiv.org/abs/2501.06629),
  Theorem 7.1; consumed through `TensorMoritaAndCentres` §3.3.
- [EG] P. Etingof and S. Gelaki, *Classification of finite-dimensional
  triangular Hopf algebras with the Chevalley property*, Mathematical
  Research Letters 8 (2001), 249--255.
