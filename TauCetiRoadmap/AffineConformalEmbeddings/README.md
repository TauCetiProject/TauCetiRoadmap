# Roadmap: conformal embeddings of affine vertex operator algebras

**Summary.** Let `𝔤` be a finite-dimensional complex simple Lie algebra, `𝔥 = 𝔥₁ ⊕ ⋯ ⊕ 𝔥_r` a direct
sum of simple Lie algebras, and `j : 𝔥 → 𝔤` an injective homomorphism. At a positive integer level
`k` the currents of `𝔥` generate a vertex subalgebra of the simple affine vertex operator algebra
`L_k(𝔤)`. This roadmap identifies that subalgebra with `L_{k₁}(𝔥₁) ⊗ ⋯ ⊗ L_{k_r}(𝔥_r)`, where
`k_i = k d_i` and `d_i` is the Dynkin index of `𝔥_i` in `𝔤`, decides when the two conformal vectors
agree, and describes the modules of `L_k(𝔤)` in terms of those of the subalgebra when they do. Such
an inclusion is a conformal embedding. The headline results are:

- the embedding is conformal exactly when `Σ_i C_i / (2(k_i + h_i∨))` acts as the identity on the
  orthogonal complement of `j(𝔥)` in `𝔤`, where `C_i` is the Casimir operator of `𝔥_i`;
- the adjoint representation of every simple `𝔥` other than `sl₂` gives a conformal embedding
  `L_{h∨}(𝔥) ⊂ L_1(so(𝔥))`, and block-diagonal matrices give conformal embeddings
  `L_1(so_{n₁}) ⊗ ⋯ ⊗ L_1(so_{n_r}) ⊂ L_1(so_{n₁+⋯+n_r})` for `n_i ≥ 5`;
- for a conformal embedding, `L_k(𝔤)` is a commutative algebra `A` in the modular tensor category of
  modules of the subalgebra, and restriction is a braided tensor equivalence from the modules of
  `L_k(𝔤)` to the local `A`-modules, compatible with twists;
- the restriction multiplicities intertwine the normalized `S`-matrices. They are computed for
  `L_4(sp₆) ⊂ L_1(so₂₁)`, `L_4(g₂) ⊂ L_1(so₁₄)` and `L_1(so₇)^{⊗3} ⊂ L_1(so₂₁)`.

The roadmap builds on five others. AffineLieAlgebras supplies affine Lie algebras, their vacuum
vertex algebras and the Sugawara vector. AffineLieAlgebraTensorCategories supplies the simple
quotient `L_k(𝔤)`, its regularity, and the modular tensor category of its modules with its modular
data. VertexOperatorAlgebrasAndTensorCategories supplies ordinary modules, intertwining operators
and their tensor products. TensorGroupActionsAndEquivariantization supplies local modules over a
commutative algebra and the correspondence between vertex operator algebra extensions and
commutative algebras, and FiniteTypeAVOARealization the braided tensor equivalence between the
modules of such an extension and local modules. This roadmap's main application is the Lin–Zheng
construction of a fusion category with no pivotal structure, which uses the extension algebras and
restriction multiplicities of `L_4(sp₆) ⊂ L_1(so₂₁)` and `L_4(g₂) ⊂ L_1(so₁₄)`.

Layer 1 treats tensor products of vertex operator algebras and their module categories. Layer 2
passes from a Lie algebra inclusion to an injective map of simple affine vertex operator algebras.
Layer 3 proves the criterion for equality of conformal vectors and applies it to the orthogonal
targets. Layer 4 constructs the extension algebra and the branching matrix, and identifies the
modules of the extension with local modules. Layer 5 works out the three embeddings above.

## Conventions

- **Lie algebras.** All Lie algebras are finite-dimensional over `ℂ`. For a simple Lie algebra,
  `(−,−)` is the basic invariant form, with long roots of squared length 2, `θ` is the highest root,
  `θ∨` its coroot, `h∨` the dual Coxeter number and `ρ` the Weyl vector. The Casimir operator `C` is
  taken for the basic form, so it acts on the simple module `L(λ)` by `(λ, λ+2ρ)` and on the adjoint
  module by `2h∨`, and the Killing form is `2h∨(−,−)`.
- **Inclusion.** `𝔥 = ⊕_i 𝔥_i` is a nonempty finite direct sum of simple Lie algebras,
  `j : 𝔥 → 𝔤` is injective and `𝔤` is simple. `(−,−)_i`, `C_i`, `h_i∨`, `ρ_i` and `θ_i` belong to
  `𝔥_i`, and `𝔭` is the orthogonal complement of `j(𝔥)` in `𝔤`.
- **Affine conventions.** Write `x_n = x ⊗ tⁿ` and
  `[x_m, y_n] = [x,y]_{m+n} + m(x,y)δ_{m+n,0}K`. Fields are `Y(a,z) = Σ_n a_(n) z^{−n−1}` and
  `L_n = ω_(n+1)`. `V^k(𝔤)` is the universal and `L_k(𝔤)` the simple affine vertex operator algebra,
  each with its Sugawara conformal vector; its central charge is `k dim 𝔤/(k+h∨)`. A state `x ∈ 𝔤`
  of weight one means `x_{−1}𝟙`.
- **Levels.** `k` is a positive integer throughout, and `k_i = k d_i` with `d_i` the index of §2.1.
  Put `V = L_{k₁}(𝔥₁) ⊗ ⋯ ⊗ L_{k_r}(𝔥_r)` and `U = L_k(𝔤)`.
- **Module categories.** `Ord(V)` is the category of ordinary modules of a vertex operator algebra
  `V`. When `V` satisfies the ordinary headline hypotheses of
  VertexOperatorAlgebrasAndTensorCategories it carries that roadmap's modular tensor category
  structure, with twist `θ = exp(2πi L_0)`. For `V = L_k(𝔤)` it is the category `Õ_k` of
  AffineLieAlgebraTensorCategories, with simple objects `L(k,λ)` for `(λ,θ) ≤ k` and conformal
  weights `h_λ = (λ, λ+2ρ)/2(k+h∨)`. Between two objects of one such category, `⊗` is its tensor
  product; between a module of one vertex operator algebra and a module of another it is the tensor
  product of vector spaces. `⊠` is reserved for the Deligne product of categories and of their
  objects and maps.
- **Algebras.** Modules over an algebra `A` in a braided category are right modules, and locality,
  the relative tensor product and the comparison with left modules are those of
  TensorGroupActionsAndEquivariantization §0.3. `C_A^loc` is the category of local modules.
- **Conformal embeddings.** An embedding of vertex operator algebras is an injective map of vertex
  algebras. It is conformal if it sends the conformal vector to the conformal vector.
- **Orthogonal algebras.** `so(W)` is the Lie algebra of skew endomorphisms of a complex vector space
  `W` with a nondegenerate symmetric form. For `dim W ≥ 5` its basic form is `(X,Y) = ½ tr(XY)`,
  its dual Coxeter number is `dim W − 2`, and the vector representation `W` has Casimir scalar
  `dim W − 1`.
- **Normalized `S`-matrix.** `S` is the categorical `S`-matrix divided by the positive square root of
  the global dimension, as in AffineLieAlgebraTensorCategories.

## Layer 1: tensor products of vertex operator algebras

### 1.1 The tensor product and its hypotheses

For vertex operator algebras `V₁` and `V₂` give the tensor product vertex algebra `V₁ ⊗ V₂`, with
`Y(a ⊗ b, z) = Y(a,z) ⊗ Y(b,z)`, the conformal vector `ω₁ ⊗ 𝟙 + 𝟙 ⊗ ω₂` and the total grading. Prove
that this is a vertex operator algebra with `L_n = L_n ⊗ 1 + 1 ⊗ L_n` and central charge `c₁ + c₂`,
that the two factors embed with commuting fields, and that a pair of vertex algebra maps
`V_i → W` whose images have commuting fields extends uniquely to a vertex algebra map
`V₁ ⊗ V₂ → W`. Prove this universal property for formal vertex algebras over any commutative ring
for which `V₁ ⊗ V₂` and `W` are torsion-free as abelian groups (`existsUnique_tensorProduct_lift`).
Prove the unit, associativity and symmetry isomorphisms, so that finite tensor products are defined.

Prove that the following properties pass from `V₁` and `V₂` to `V₁ ⊗ V₂`:

- being of CFT type (no negative weights, and `V_0 = ℂ𝟙`);
- being simple;
- being isomorphic to its contragredient, through `(M₁ ⊗ M₂)′ ≅ M₁′ ⊗ M₂′` for ordinary modules;
- having `V/C₂(V)` finite-dimensional, through `C₂(V₁) ⊗ V₂ + V₁ ⊗ C₂(V₂) ⊆ C₂(V₁ ⊗ V₂)`;
- being regular, that is, every weak module is a direct sum of simple ordinary modules.

Consequently a finite tensor product of simple, regular, self-dual vertex operator algebras of CFT
type with finite-dimensional `V/C₂(V)` satisfies the ordinary headline hypotheses of
VertexOperatorAlgebrasAndTensorCategories.

*Needs:* Tau Ceti `TauCeti.FormalVertexAxioms.tensorProduct`;
VertexOperatorAlgebrasAndTensorCategories Layers 0–1, 4.

Source: McRae, arXiv:2304.14023, Section 2.4 (the tensor product vertex operator algebra);
Dong–Li–Mason, arXiv:q-alg/9508018, Definition 3.1 and Proposition 3.3 (regularity).

**Checks.**

- The conformal vector `ω₁ ⊗ 𝟙` alone does not give a vertex operator algebra structure on
  `V₁ ⊗ V₂` when `V₂` is of CFT type and `V₂ ≠ ℂ𝟙`: its `L_{−1}` is `L_{−1} ⊗ 1`, while the
  translation operator is `L_{−1} ⊗ 1 + 1 ⊗ L_{−1}`, and `L_{−1}` kills no nonzero homogeneous vector
  of `V₂` of nonzero weight. For `V₂ = ℂ × ℂ` with `ω = 0`, concentrated in weight 0, the translation
  of `V₂` is 0 and `ω₁ ⊗ 𝟙` does give one.
- The universal property fails when only `V₁ ⊗ V₂` is torsion-free. Over `ℤ`, let `V₁ = ℤ[s]` and
  `V₂ = ℤ[t]` with `T = 0` and `Y(a,z)b = ab`, and let `W = 𝔽_p[x,y]/(x², y²)` with `T = 0` and
  `Y(c,z)d = cd + E(c) d z^p`, for the linear form `E` with `E(xy) = 1` and `E(1) = E(x) = E(y) = 0`.
  The ring maps with `s ↦ x` and `t ↦ y` are vertex algebra maps whose images have commuting fields.
  A lift would send `s ⊗ t` to `xy`, but `(s ⊗ t)_{(−p−1)}𝟙 = 0` while `(xy)_{(−p−1)}𝟙 = 1`.

### 1.2 Modules of a tensor product

Let `V₁` and `V₂` be as in the last paragraph of §1.1. Prove that `M₁ ⊗ M₂` is a simple ordinary
`V₁ ⊗ V₂`-module for simple ordinary modules `M_i`, that every simple ordinary `V₁ ⊗ V₂`-module is of
this form for a unique pair of isomorphism classes, and that
`Hom(M₁ ⊗ M₂, N₁ ⊗ N₂) ≅ Hom(M₁,N₁) ⊗ Hom(M₂,N₂)`. Prove the corresponding factorization of spaces of
intertwining operators,

`I(M₁ ⊗ M₂, N₁ ⊗ N₂; P₁ ⊗ P₂) ≅ I(M₁,N₁;P₁) ⊗ I(M₂,N₂;P₂)`.

Deduce that the external tensor product induces a braided tensor equivalence

`Ord(V₁) ⊠ Ord(V₂) ≃ Ord(V₁ ⊗ V₂)`

which carries `θ ⊠ θ` to `θ`. Construct its tensorator from the universal intertwining operators and
check the unit, associativity and braiding diagrams. Extend it to finitely many factors. In
particular the normalized `S`-matrix of `Ord(V₁ ⊗ V₂)` is the Kronecker product of those of the
factors, and conformal weights add.

*Needs:* §1.1; VertexOperatorAlgebrasAndTensorCategories Layers 1, 4, 6, 9–10;
FiniteTensorAndExactModuleCategories §0.4; PivotalSpherical §6.4; BraidedFusionAndModularData §0.2.

Source: McRae, arXiv:2304.14023, Proposition 2.10 (module maps), Proposition 3.5 (simple modules,
from Frenkel–Huang–Lepowsky, Proposition 4.7.2 and Theorem 4.7.4, as cited there) and Theorems 4.11
and 5.1.

**Check.** `L_1(so₇) ⊗ L_1(so₇)` has nine simple modules. The pair (spin, spin) has conformal weight
`7/8`, and the simple current (vector, vector) has weight `1` and trivial twist although neither
factor has trivial twist.

## Layer 2: from Lie algebra inclusions to simple vertex operator algebras

### 2.1 The Dynkin index

Prove that there are unique scalars `d_i` with `(j x, j y) = d_i (x,y)_i` for `x, y ∈ 𝔥_i`, that
`j(𝔥_i)` and `j(𝔥_l)` are orthogonal for `i ≠ l`, and that `d_i = ½ (jθ_i∨, jθ_i∨)`. Prove that `d_i`
is a positive integer: `jθ_i∨` acts with integral eigenvalues on every finite-dimensional `𝔤`-module,
so it is conjugate into the coroot lattice, on which the basic form is even and positive definite.
Prove that the form is nondegenerate on `j(𝔥)`, so that `𝔤 = j(𝔥) ⊕ 𝔭` as `𝔥`-modules. For composable
inclusions through a semisimple intermediate algebra `⊕_m 𝔪_m`, prove
`d(𝔥_i ⊂ 𝔤) = Σ_m d(𝔥_i → 𝔪_m) d(𝔪_m ⊂ 𝔤)`, where a zero component has index 0.

For an orthogonal representation `𝔥_i → so(W)` with `dim W ≥ 5`, prove `d_i = ¼ tr_W((θ_i∨)²)`.

*Needs:* AffineLieAlgebras §A2.2; LieHighestWeight Layer 3;
Tau Ceti `RootPairing.Base.killingForm_coroot_highestRoot`.

Source: Adamović–Perše, arXiv:1101.4484, Section 2 (the Dynkin multi-index).

**Checks.**

- The defining inclusion `sp₆ ⊂ sl₆` has index 1, and the adjoint inclusion `sp₆ ⊂ so₂₁` has index
  4: `θ∨` has eigenvalues `±2` once each and `±1` four times each, so the trace of its square is 16.
- A block inclusion `so_m ⊂ so_n` with `m ≥ 5` has index 1.

### 2.2 The map of universal vertex algebras

Prove that `x_n ↦ j(x)_n`, with the central element of the `i`th factor sent to `d_i K`, is a
homomorphism of affine Lie algebras. For every level `k`, including noninteger and critical levels,
deduce that there is a unique vertex algebra map

`V^{k₁}(𝔥₁) ⊗ ⋯ ⊗ V^{k_r}(𝔥_r) → V^k(𝔤)`

sending the current state of `x` to that of `j(x)`. It preserves the vacuum, translation and the
grading by conformal weight. Prove functoriality for composable inclusions. For one factor, prove the
map over any field of characteristic zero, for a Lie algebra map that multiplies chosen invariant
symmetric forms by a scalar `d`, from level `d k` to level `k` (`existsUnique_vacuumHom`, with
`currentState` the current state `x_{−1}𝟙`).

*Needs:* §§1.1, 2.1; AffineLieAlgebras §§A2.1, A6.1–A6.2.

Source: Adamović–Perše, arXiv:1101.4484, Section 2 (the subalgebra generated by `𝔥` in the universal
affine vertex algebra).

**Check.** If all the levels are noncritical and `j` is not surjective, the map does not send the
Sugawara vector to the Sugawara vector: the leading symbol of the target vector has a nonzero
component in the symmetric square of `𝔭`. Equality can hold only after passing to a quotient.

### 2.3 Local nilpotence of source root vectors

Let `x ∈ 𝔥_i` be a root vector and `n ∈ ℤ`. Prove that `j(x)_n` acts locally nilpotently on every
module of the affine algebra of `𝔤` on which all real root vectors `(e_α)_m` act locally nilpotently,
in particular on `L_k(𝔤)`. Route:

- choose a Cartan subalgebra of `𝔤` containing the image of a Cartan subalgebra of `𝔥`, and an element
  of the latter on which the root of `x` is positive; perturb it to a regular element of the former.
  This gives positive roots of `𝔤` for which `j(x)` is a sum of positive root vectors `e_β`;
- the elements `(e_β)_n` lie in the span of the `(e_γ)_{sn}`, for `s ≥ 1` and `e_γ` a root vector in
  the `s`th term of the lower central series of the positive nilradical. This is a
  finite-dimensional nilpotent Lie algebra with no central terms;
- its basis elements are real root vectors, so they act locally nilpotently. By the
  Poincaré–Birkhoff–Witt theorem every vector lies in a finite-dimensional invariant subspace, and by
  Lie's theorem every element of the algebra acts nilpotently there.

*Needs:* §2.1; AffineLieAlgebraTensorCategories §0.3; LieHighestWeight Layer 3.

**Check.** The statement fails for a nonzero semisimple `x` in a Cartan subalgebra: `x_{−1}` acts
injectively on `L_k(𝔤)`.

### 2.4 The embedding of simple quotients

Prove that the map of §2.2 followed by `V^k(𝔤) → L_k(𝔤)` factors through an injective vertex algebra
map

`j_* : V = L_{k₁}(𝔥₁) ⊗ ⋯ ⊗ L_{k_r}(𝔥_r) → U = L_k(𝔤)`.

Let `F = (e_{θ_i})_{−1}` and `E = (f_{θ_i})_1`, normalized by `[e_{θ_i}, f_{θ_i}] = θ_i∨`. On the
image of the vacuum prove

`E F^{n+1} 𝟙 = (n+1)(k_i − n) F^n 𝟙`.

By §2.3 some power of `F` kills the vacuum of `U`. The least such power is `k_i + 1`, so `F^{k_i+1} 𝟙`
vanishes in `U`. This vector generates the maximal ideal of `V^{k_i}(𝔥_i)`, which gives the
factorization, and simplicity of `V` gives injectivity.

*Needs:* §§1.1, 2.2–2.3; AffineLieAlgebraTensorCategories §1.2.

Source: Adamović–Perše, arXiv:1101.4484, Section 2 (the subalgebra generated by `𝔥` in `L_k(𝔤)` is
a tensor product of quotients of the universal affine vertex algebras at the levels `k d_i`).

**Check.** For the diagonal inclusion of `sl₂` in `sl₂ ⊕ sl₂` the same argument, applied to
`L_1(sl₂) ⊗ L_1(sl₂)`, gives `L_2(sl₂)`: the square of `F` on the vacuum is
`2 (e_{−1}𝟙) ⊗ (e_{−1}𝟙) ≠ 0`, and its cube is zero.

## Layer 3: equality of conformal vectors

### 3.1 The weight-one criterion

Prove that `j_*(ω_V) = ω_U` if and only if

`Σ_i C_i / (2(k_i + h_i∨)) = 1` on `𝔭`.

Equivalently, for every simple summand of `𝔭`, with highest weights `λ_i` for the factors,
`Σ_i (λ_i, λ_i + 2ρ_i)_i / (2(k_i + h_i∨)) = 1`. Route:

- for `x ∈ 𝔭` the state `x_{−1}𝟙` is killed by all positive source modes, since the central term is
  `(j(y), x) = 0`. So the source operator `L_0` acts on it by the displayed operator, while the
  target `L_0` acts by 1. This proves one direction;
- conversely put `δ = ω_U − j_*(ω_V)`, a state of weight 2. By skew symmetry and the hypothesis,
  `x_1 δ = 0` for every `x ∈ 𝔤`; `x_2 δ = 0` by the primary-field formula for `x ∈ j(𝔥)` and by
  orthogonality for `x ∈ 𝔭`; and higher modes kill `δ` by weight;
- so the submodule generated by `δ` lies in weights at least 2. It is proper, and `L_k(𝔤)` is a
  simple module, so `δ = 0`.

*Needs:* §§2.1, 2.4; AffineLieAlgebras §§A6.1–A6.2; AffineLieAlgebraTensorCategories §1.2.

Source: Adamović–Perše, arXiv:1101.4484, Theorem 1.1 (proved as Theorem 2.2), for any reductive
subalgebra with an orthogonal complement. Adamović–Kac–Möseneder Frajria–Papi–Perše,
arXiv:1509.06512, Corollary 2.2, give the numerical form for equal-rank subalgebras; their argument
does not use that hypothesis, which fails for the inclusions of §§3.3 and 5.1.

**Checks.**

- For `so₇ ⊂ so₂₁` as one block at level 1, `𝔭` contains the commuting `so₁₄`, on which the operator is
  0. The embedding is not conformal.
- For `sp₆ ⊂ sl₆` at level 1, `𝔭` is the 14-dimensional simple module with Casimir scalar 6, and the
  operator is `6/10`. The central charges are `21/5` and `5`.

### 3.2 Consequences for modules

Let `j_*` be conformal. Prove that all Virasoro modes of `V` and `U` agree on every weak `U`-module and
that the central charges are equal. Prove that restriction defines an exact faithful `ℂ`-linear
functor `Res : Ord(U) → Ord(V)` that is the identity on underlying spaces, preserves conformal weight
spaces, and carries `θ` to `θ`. Prove that `Res M` is a finite direct sum of simple modules with
multiplicities `dim Hom_V(N, Res M)`, that these multiplicities determine the graded dimension of
`M`, and that the vacuum module `V` occurs exactly once in `Res U`.

*Needs:* §§1.1–1.2, 2.4, 3.1; VertexOperatorAlgebrasAndTensorCategories Layers 1, 4, 10;
AffineLieAlgebraTensorCategories §1.3.

Source: Adamović–Perše, arXiv:1101.4484, Remark 2.3 (equality of central charges).

**Check.** Equality of central charges is a consequence, and it rules out one block `so₇ ⊂ so₂₁` at
level 1, where the charges are `7/2` and `21/2`.

### 3.3 Adjoint embeddings

Let `𝔥` be simple and not isomorphic to `sl₂`. The basic form makes `𝔥` an orthogonal representation,
giving `ad : 𝔥 → so(𝔥)`. Prove that its index is `h∨`, and that it induces a conformal embedding

`L_{h∨}(𝔥) ⊂ L_1(so(𝔥))`

with common central charge `½ dim 𝔥`. Route: identify `so(𝔥)` with `Λ²𝔥` by the form, so that `𝔭` is
the kernel of the bracket `Λ²𝔥 → 𝔥`. On `Λ²𝔥` the Casimir operator is `4h∨ + 2Ω` with
`Ω(x ∧ y) = Σ_a [e_a, x] ∧ [e^a, y]` for dual bases, and the Jacobi identity gives

`⟨Ω(x ∧ y), z ∧ w⟩ = ([x,z],[y,w]) − ([x,w],[y,z]) = ([x,y],[z,w])`

for the determinant pairing. So `Ω` vanishes on `𝔭`, where the Casimir operator is `4h∨`, and the
operator of §3.1 is `4h∨/(2(h∨ + h∨)) = 1`. In the normalization of the Killing form, where the
Casimir operator acts on `𝔥` by 1, this says that it acts by 2 on every endomorphism of `𝔥` that is
skew for the Killing form and orthogonal to `ad(𝔥)` under the trace form. Prove this identity for
every Lie algebra with nondegenerate Killing form over a field of characteristic zero
(`sum_lie_ad_lie_ad_eq_two_smul`).

*Needs:* §§2.1, 2.4, 3.1; AffineLieAlgebras §A2.2.

Source: Biswas–Mukhopadhyay, arXiv:2404.12877, §2.2 (the index `h∨` and the equality of central
charges); Lin–Zheng, arXiv:2612.20629, §4.1, for `sp₆` and `g₂` at level 4.

**Checks.**

- On `ad(𝔥) ⊂ so(𝔥)` the Casimir operator is `2h∨`, not `4h∨`: the identity for `Ω` separates the two
  summands.
- For `𝔥 = sl₃` this is `L_3(sl₃) ⊂ L_1(so₈)`, with central charge 4. Here `𝔭` is the sum of the two
  10-dimensional simple modules, each with Casimir scalar `12 = 4h∨`.

### 3.4 Block embeddings

For `n = n₁ + ⋯ + n_r` with all `n_i ≥ 5` and `r ≥ 2`, prove that block-diagonal matrices give a
conformal embedding

`L_1(so_{n₁}) ⊗ ⋯ ⊗ L_1(so_{n_r}) ⊂ L_1(so_n)`

with common central charge `n/2`. Here `𝔭 = ⊕_{i<l} W_i ⊗ W_l` for the vector representations `W_i`,
and each vector factor contributes `(n_i − 1)/(2(1 + n_i − 2)) = ½`.

*Needs:* §§2.1, 2.4, 3.1.

Source: Adamović–Kac–Möseneder Frajria–Papi–Perše, arXiv:1509.06512, Theorem 3.1 and the tables of
conformal levels after Definition 3.1 (types `B` and `D`, level 1), for two blocks of which one has
even size; the general case is the computation above.

## Layer 4: the extension algebra and local modules

### 4.1 The algebra of an extension

Let `V ⊂ U` be a conformal embedding of vertex operator algebras satisfying the ordinary headline
hypotheses of VertexOperatorAlgebrasAndTensorCategories, such that the conformal weights of every
simple ordinary `V`-module are nonnegative real numbers and weight 0 occurs only in `V`. Put
`A = Res U`, with multiplication `μ : A ⊗ A → A` the map corresponding to the vertex operator of `U`
and unit `ι` the inclusion of `V`. Prove that `A` is a commutative algebra in `Ord(V)` with
`dim Hom(𝟙, A) = 1` and `θ_A = 1`. Prove that `A` has no proper nonzero ideal, by identifying
ideals of `A` with ideals of `U`, and that for the projection `ε : A → 𝟙` normalized by `ε ∘ ι = 1`
the pairing `ε ∘ μ : A ⊗ A → 𝟙` is nondegenerate, since its radical is a proper ideal.

Prove that `dim A ≠ 0` implies that `A` satisfies the hypotheses of the rigid endpoint of
TensorGroupActionsAndEquivariantization §0.3, which in that case gives a section of `μ` as a map of
`A`-bimodules, so that `A` is separable.

For `V` and `U` as in Conventions with `j_*` conformal, verify every hypothesis: the weights
`Σ_i (λ_i, λ_i + 2ρ_i)_i/(2(k_i+h_i∨))` are nonnegative and vanish only for `λ = 0`, and `dim A` is a
sum of positive categorical dimensions.

*Needs:* §§1.1–1.2, 3.2; TensorGroupActionsAndEquivariantization §0.3 and
TensorGroupActionsAndEquivariantization Layer 4;
AffineLieAlgebraTensorCategories §§1.2–1.3, 2.2, 3.4;
VertexOperatorAlgebrasAndTensorCategories Layers 1, 6, 10.

Source: Huang–Kirillov–Lepowsky, arXiv:1406.3420, Theorem 3.2; Kirillov–Ostrik,
arXiv:math/0101219, Definition 1.11 and Theorem 3.3.

**Check.** `dim A` is the categorical dimension in `Ord(V)`, not a dimension of a graded piece. For
`L_1(so₇)^{⊗3} ⊂ L_1(so₂₁)` it is 4, since the four summands in §5.3 are invertible of
dimension 1.

### 4.2 Modules of the extension as local modules

In the situation of the first paragraph of §4.1, the algebra `A` of §4.1 is a commutative algebra in
`Ord(V)` with injective unit and `θ_A = 1`, so the braided equivalence of FiniteTypeAVOARealization
§0.5 applies to it with `C = Ord(V)`. Prove that `U` is the extension that section constructs on `A`,
and that the `U`-modules whose restrictions lie in `Ord(V)` are exactly the ordinary `U`-modules,
since `V` and `U` have the same conformal vector. That equivalence is then restriction with its
action of `A`, a braided tensor equivalence

`Ord(U) ≃ Ord(V)_A^loc`

which commutes with the forgetful functors to `Ord(V)` and carries the twist of `Ord(U)` to the twist
inherited from `Ord(V)`. Its underlying equivalence of categories is the correspondence of
TensorGroupActionsAndEquivariantization Layer 4.

Apply this to every conformal `j_*`, obtaining

`Ord(L_k(𝔤)) ≃ (Ord(L_{k₁}(𝔥₁)) ⊠ ⋯ ⊠ Ord(L_{k_r}(𝔥_r)))_A^loc`.

*Needs:* §§1.2, 3.2, 4.1; FiniteTypeAVOARealization §0.5; TensorGroupActionsAndEquivariantization
§0.3 and TensorGroupActionsAndEquivariantization Layer 4;
VertexOperatorAlgebrasAndTensorCategories Layers 1, 6, 8–10.

Source: Huang–Kirillov–Lepowsky, arXiv:1406.3420, Theorem 3.4; Creutzig–Kanade–McRae,
arXiv:1705.05017, Theorem 3.65, in the case of a purely even extension.

**Check.** For `U = V` the algebra is the unit and the equivalence is the identity.

### 4.3 The branching matrix

For a conformal `j_*` let `b_{λμ} = dim Hom_V(N_λ, Res M_μ)`, for the simple modules `N_λ` of `V` and
`M_μ` of `U`. Prove:

- `b_{λ0} = dim Hom_V(N_λ, A)`, and the vacuum row is `b_{0μ} = δ_{0μ}`;
- if `b_{λμ} ≠ 0` then `h_λ − h_μ` is a nonnegative integer;
- `S^V b = b S^U` for the normalized `S`-matrices, hence `bᵀb` commutes with `S^U`, and
  `S^U_{00} = S^V_{00} dim A`;
- `dim Res M_μ = dim A · dim M_μ` for categorical dimensions.

*Needs:* §§3.2, 4.1–4.2; AffineLieAlgebraTensorCategories §3.4; BraidedFusionAndModularData §§1.1,
2.1.

Source: Kirillov–Ostrik, arXiv:math/0101219, Theorems 1.18 (dimensions), 4.1 and 4.5.

**Check.** For `U = V` the matrix `b` is the identity and `dim A = 1`.

## Layer 5: three embeddings into orthogonal algebras

The categories of the targets are, by AffineLieAlgebraTensorCategories §§0.3 and 3.4, as follows.
`Ord(L_1(so_n))` for odd `n ≥ 5` has simple objects `𝟙`, `v`, `σ` of conformal weights `0`, `1/2`,
`n/16` and dimensions `1`, `1`, `√2`. `Ord(L_1(so₁₄))` has four invertible simple objects `𝟙`, `v`,
`s₊`, `s₋` of conformal weights `0`, `1/2`, `7/8`, `7/8`. The weight spaces of lowest weight are the
trivial, vector and spin or half-spin representations.

### 5.1 `sp₆` at level 4 in `so₂₁` at level 1

Label the simple modules of `L_4(sp₆)` by integers `4 ≥ a ≥ b ≥ c ≥ 0`, for the highest weight
`aε₁ + bε₂ + cε₃`. The conformal weight is `(a(a+6) + b(b+4) + c(c+2))/32`. Prove that §3.3 gives a
conformal embedding of central charge `21/2` whose restrictions are

| Module of `L_1(so₂₁)` | Restriction to `L_4(sp₆)` |
| --- | --- |
| `𝟙` | `000 ⊕ 310 ⊕ 431 ⊕ 444` |
| `v` | `200 ⊕ 330 ⊕ 411 ⊕ 442` |
| `σ` | `321 ⊕ 321` |

Route: the lowest weight space of `σ` is the spin representation, which restricts to two copies of the
simple module whose highest weight is the Weyl vector `321`, by Kostant's theorem. Only `321` has
conformal weight in `21/16 + ℤ`. Since `bᵀb` commutes with `S^U` and the twists of `𝟙`, `v`, `σ` are
distinct, `bᵀb` is scalar, equal to 4. The four labels of the first row are those whose conformal
weight is an integer, and `310` occurs once because `𝔭` is the simple module `310` of dimension 189. The labels
with weight in `1/2 + ℤ` are the four in the second row, and `200` occurs once because the lowest
weight space of `v` is the adjoint representation. The remaining multiplicities follow from the sums
of squares.

*Needs:* §§3.3, 4.3; AffineLieAlgebraTensorCategories §§0.3, 3.3–3.4; LieHighestWeight Layer 6;
Tau Ceti `TauCeti.SpinPolarizationData.kostantSpinRep_multiplicity`.

Source: Lin–Zheng, arXiv:2612.20629, proof of Lemma 4.1, for the rows of `𝟙` and `σ`; the row of `v`
follows from the route above.

**Check.** The conformal weights in the first row are `0, 1, 2, 3`, in the second `1/2, 3/2, 3/2, 5/2`,
and in the third `21/16`. The dimensions `1024 = 2 · 512` match on the lowest weight space of `σ`.

### 5.2 `g₂` at level 4 in `so₁₄` at level 1

Label the simple modules of `L_4(g₂)` by pairs `(a,b)` of nonnegative integers with `a + 2b ≤ 4`, for
the highest weight `aϖ₁ + bϖ₂` with `ϖ₁` the highest weight of the 7-dimensional representation and
`ϖ₂` that of the adjoint representation. The conformal weight is
`(a² + 3ab + 3b² + 5a + 9b)/24`. Prove that §3.3 gives a conformal embedding of central charge `7`
whose restrictions are

| Module of `L_1(so₁₄)` | Restriction to `L_4(g₂)` |
| --- | --- |
| `𝟙` | `(0,0) ⊕ (3,0)` |
| `v` | `(0,1) ⊕ (4,0)` |
| `s₊` and `s₋` | `(1,1)` |

Route: `𝔭` is the simple module `(3,0)` of dimension 77, and no label other than `(0,0)` and `(3,0)`
has an integer as conformal weight. Each half-spin representation restricts to the 64-dimensional simple
module whose highest weight is the Weyl vector, and `(1,1)` is the only label with weight in
`7/8 + ℤ`. Every entry of the vacuum row of `S^U` is `1/2`, and the twist of `𝟙` differs from the
other three twists, so the support of the vacuum column of `b` meets that of no other column.
Reading the vacuum row of both sides of `S^U bᵀb = bᵀb S^U` then gives every column of `bᵀb` the sum
`(bᵀb)_{𝟙𝟙}`, and the column of `s₊` shows that this sum is 2, since `(1,1)` occurs once in `s₊` and
once in `s₋`. The only labels with weight in `1/2 + ℤ` are `(0,1)` and `(4,0)`, so each occurs once
in `v`.

*Needs:* §§3.3, 4.3; AffineLieAlgebraTensorCategories §§0.3, 3.3–3.4; LieHighestWeight Layers 6 and 8;
Tau Ceti `TauCeti.SpinPolarizationData.kostantSpinRep_multiplicity`.

Source: Lin–Zheng, arXiv:2612.20629, Lemma 4.1 and its proof, for the row of `s₊` and `s₋` and for
each of the other two rows being a sum of two distinct simple modules; their labels follow from the
route above.

**Check.** `s₊` and `s₋` are not isomorphic but have isomorphic restrictions, so `Res` is not full.
The label `(0,2)` also has a 77-dimensional lowest weight space, but conformal weight `5/4`.

### 5.3 Three copies of `so₇` in `so₂₁` at level 1

Write `o`, `v`, `s` for the simple modules of `L_1(so₇)`, of conformal weights `0`, `1/2`, `7/16`, and
write `xyz` for the external product of three of them. Prove that §3.4 gives a conformal embedding of
`L_1(so₇)^{⊗3}` in `L_1(so₂₁)` of central charge `21/2` whose restrictions are

| Module of `L_1(so₂₁)` | Restriction to `L_1(so₇)^{⊗3}` |
| --- | --- |
| `𝟙` | `ooo ⊕ vvo ⊕ vov ⊕ ovv` |
| `v` | `voo ⊕ ovo ⊕ oov ⊕ vvv` |
| `σ` | `sss ⊕ sss` |

The labels in each row are the only ones with conformal weight in the required coset of `ℤ`. The
multiplicities in the first row are read off from `𝔭`, those of `voo`, `ovo`, `oov` from the vector
representation, that of `sss` from the dimension `1024 = 2 · 8³` of the spin representation, and that
of `vvv` from §4.3.

*Needs:* §§1.2, 3.4, 4.3; AffineLieAlgebraTensorCategories §§0.3, 3.4.

Source: the embedding is used, with the adjoint embedding of §5.1, in Lin–Wang–Zheng,
arXiv:2612.20813, proof of Theorem 2.1; its conformality is §3.4 with all `n_i = 7`, and the
restrictions follow from the route above.

**Check.** The algebras of §5.1 and §5.3 lie in different categories and have equivalent categories of
local modules, both being `Ord(L_1(so₂₁))`.

## Downstream consumers

- Lin–Zheng, arXiv:2612.20629, construct a fusion category of rank 48 with no pivotal structure from
  the algebras and restrictions of §§5.1 and 5.2.
- Lin–Wang–Zheng, arXiv:2612.20813, Theorem 2.1, use §§5.1 and 5.3 to compare Witt classes of the
  corresponding modular categories.
- Witt equivalence in BraidedFusionWittAndCores identifies the class of a nondegenerate braided fusion
  category with that of its local modules over a connected étale algebra; §§4.1–4.2 supply such
  algebras and identify their local modules.

## Scope and ownership

This roadmap owns:

- tensor products of vertex operator algebras with their conformal structure, the inheritance of
  the hypotheses in §1.1, and the identification of the module category with the Deligne product.
  FiniteTypeAVOARealization §0.1 states that regular, simple, self-contragredient, `C₂`-cofinite
  vertex operator algebras with lower-bounded integer grading are closed under tensor products;
  §1.1 differs in proving that each of these properties passes on its own, and in adding CFT type
  and the construction of the tensor product with its conformal vector and universal property;
- the Dynkin index, and the maps of universal and simple affine vertex operator algebras induced by an
  inclusion of Lie algebras;
- the criterion for equality of conformal vectors, and the adjoint and block embeddings into
  orthogonal algebras;
- for a conformal extension, the proof that the extension algebra satisfies the hypotheses under
  which TensorGroupActionsAndEquivariantization §0.3 makes it separable and those of the braided
  equivalence of FiniteTypeAVOARealization §0.5, the resulting description of `Ord(L_k(𝔤))` by local
  modules, and the branching matrix with its modular properties;
- the restrictions in Layer 5.

Outside this roadmap:

- the construction of `L_k(𝔤)`, its regularity, and the modular tensor category and modular data of its
  modules (AffineLieAlgebraTensorCategories);
- the general theory of local modules over a commutative algebra, and the correspondence between
  extensions and algebras as an equivalence of categories without its tensor structure
  (TensorGroupActionsAndEquivariantization);
- the braided tensor equivalence between the modules of a conformal extension and the local modules
  over its algebra (FiniteTypeAVOARealization §0.5);
- conformal embeddings at levels that are not positive integers, embeddings of reductive algebras with
  nonzero centre, and the classification of conformal embeddings;
- vertex operator superalgebra extensions and twisted modules;
- Witt groups and centre decompositions (BraidedFusionWittAndCores), Galois conjugates of modular
  categories, and the construction of fusion categories without pivotal structures.

## Exact supplier contracts

### From AffineLieAlgebras

- A2.1–A2.2: affine central extensions, the basic form, and `Killing = 2h∨(−,−)`.
- A6.1–A6.2: formal vertex algebras and skew symmetry, the vacuum vertex algebra at every level, and
  the Sugawara vector at noncritical level.

### From AffineLieAlgebraTensorCategories

- 0.3: the labels `(λ,θ) ≤ k`, and local nilpotence of real root vectors on `L(k,λ)`.
- 1.2–1.3: the generator of the maximal ideal of `V^k(𝔤)`; simplicity, CFT type, self-duality,
  regularity and `C₂`-cofiniteness of `L_k(𝔤)`; its ordinary modules.
- 2.2, 3.3–3.4: the modular tensor category, the conformal weights and twists, the normalized
  `S`-matrix and the positivity of categorical dimensions.

### From VertexOperatorAlgebrasAndTensorCategories

- 0.1–0.2, 1.1–1.3 and 4.0: conformal vertex algebras, ordinary modules, restriction along a conformal
  map, contragredients and `C₂(V)`.
- 1.6a, 6.2a, 6.3a: intertwining operators and the universal property and functoriality of the tensor
  product.
- 4.3: finite-dimensionality of spaces of module maps.
- 8.2a, 9.2a–9.2b, 10.2a: associativity, unit, braiding and twist on ordinary modules.

### From TensorGroupActionsAndEquivariantization

- 0.3: local modules, relative tensor products, the descended braiding and twist, and the rigid
  endpoint with its `A`-bimodule section of the multiplication.
- Layer 4: the correspondence between extensions and commutative algebras with trivial twist, and
  between modules of the extension and local modules.

### From FiniteTypeAVOARealization

- 0.5: for a commutative algebra `A` with injective unit and `θ_A = 1` in a category `C` of ordinary
  modules of a lower-bounded integer-graded vertex operator algebra, with the fusion product,
  associator and braiding of VertexOperatorAlgebrasAndTensorCategories, the extension vertex operator
  algebra on `A` and the braided equivalence between the extension modules whose restrictions lie in
  `C` and `C_A^loc`, with the same associator, braiding and twist.

### From FiniteTensorAndExactModuleCategories, PivotalSpherical and BraidedFusionAndModularData

- FiniteTensorAndExactModuleCategories §0.4 and PivotalSpherical §6.4: the Deligne product of finite
  tensor categories and of fusion categories.
- BraidedFusionAndModularData §0.2: the braiding on the Deligne product; §§1.1 and 2.1: trace
  identities and the square of the `S`-matrix.

### From LieHighestWeight

- Layers 3, 6 and 8: finite-dimensional simple modules, the Weyl dimension formula,
  and the exceptional Lie algebra `g₂`.

### From Tau Ceti

- `TauCeti.FormalVertexAxioms.tensorProduct`: the tensor product of formal vertex algebras, without
  grading or conformal vector.
- `TauCeti.CurrentAlgebra.vacuumFormalVertexAxioms`: the affine vacuum vertex algebra.
- `RootPairing.Base.killingForm_coroot_highestRoot`: the length of `θ∨` for the Killing form.
- `TauCeti.SpinPolarizationData.kostantSpinRep_isotypic` and
  `TauCeti.SpinPolarizationData.kostantSpinRep_multiplicity`: the restriction of the spin
  representation along the adjoint representation.

## References

- D. Adamović, V. G. Kac, P. Möseneder Frajria, P. Papi, O. Perše, *Finite vs infinite decompositions
  in conformal embeddings*, Comm. Math. Phys. 348 (2016), 445–473,
  [arXiv:1509.06512](https://arxiv.org/abs/1509.06512).
- D. Adamović, O. Perše, *Some general results on conformal embeddings of affine vertex operator
  algebras*, Algebr. Represent. Theory 16 (2013), 51–64,
  [arXiv:1101.4484](https://arxiv.org/abs/1101.4484); theorem numbers as in arXiv version 2.
- I. Biswas, S. Mukhopadhyay, *Torsors on moduli spaces of principal G-bundles on curves*,
  [arXiv:2404.12877](https://arxiv.org/abs/2404.12877).
- T. Creutzig, S. Kanade, R. McRae, *Tensor categories for vertex operator superalgebra extensions*,
  Mem. Amer. Math. Soc. 295 (2024), no. 1472, [arXiv:1705.05017](https://arxiv.org/abs/1705.05017).
- C. Dong, H. Li, G. Mason, *Regularity of rational vertex operator algebras*, Adv. Math. 132 (1997),
  [arXiv:q-alg/9508018](https://arxiv.org/abs/q-alg/9508018).
- I. B. Frenkel, Y.-Z. Huang, J. Lepowsky, *On axiomatic approaches to vertex operator algebras and
  modules*, Mem. Amer. Math. Soc. 104 (1993), no. 494.
- Y.-Z. Huang, A. Kirillov Jr., J. Lepowsky, *Braided tensor categories and extensions of vertex
  operator algebras*, Comm. Math. Phys. 337 (2015), 1143–1159,
  [arXiv:1406.3420](https://arxiv.org/abs/1406.3420).
- A. Kirillov Jr., V. Ostrik, *On a q-analog of the McKay correspondence and the ADE classification of
  `sl₂` conformal field theories*, Adv. Math. 171 (2002), 183–227,
  [arXiv:math/0101219](https://arxiv.org/abs/math/0101219).
- H. Lin, H. Zheng, *Fusion categories without pivotal structures*,
  [arXiv:2612.20629](https://arxiv.org/abs/2612.20629).
- H. Lin, Y. Wang, H. Zheng, *Pivotal and spherical structures on fusion categories*,
  [arXiv:2612.20813](https://arxiv.org/abs/2612.20813).
- R. McRae, *Deligne tensor products of categories of modules for vertex operator algebras*,
  [arXiv:2304.14023](https://arxiv.org/abs/2304.14023).
