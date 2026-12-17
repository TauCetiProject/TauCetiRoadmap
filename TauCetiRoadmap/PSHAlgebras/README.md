# Roadmap: positive self-adjoint Hopf algebras

**Summary.** A positive self-adjoint Hopf algebra (PSH-algebra), introduced by Zelevinsky to
unify the character rings of symmetric groups, wreath products, and finite general linear groups,
is a connected graded bialgebra over `ℤ` equipped with a distinguished homogeneous `ℤ`-basis `Ω`
in which the structure constants of multiplication and comultiplication are nonnegative integers
and coincide under the bilinear form making `Ω` orthonormal.

Zelevinsky's structure theorem splits any PSH-algebra uniquely as a tensor product of atomic
(*universal*) PSH-algebras indexed by its primitive basis elements, and proves that up to the
canonical involution `ω` (and dividing degrees by `deg ρ`) there is a unique universal PSH-algebra,
isomorphic to the ring `Λ_ℤ` of symmetric functions with its Schur basis and Hall inner product.

The headline consequences are these:
- **Decomposition theorem (Layer 1).** Every PSH-algebra `H` with primitive basis elements
  `𝒞 = Ω ∩ ker Δ̃` is automatically commutative and cocommutative, carries a unique antipode, and
  splits canonically as `H ≅ ⊗_{ρ ∈ 𝒞} H(ρ)`, where each `H(ρ)` is a universal PSH-algebra
  supported on `ρ`.
- **Rigidity of the universal PSH-algebra (Layer 2).** Every universal PSH-algebra (after dividing
  degrees by `deg ρ`) has a unique pair of canonical generating sequences `{x_n}` and `{y_n}`, its
  basis elements are the Jacobi–Trudi determinants `s_λ = det(x_{λ_i − i + j})`, it has exactly two
  PSH-automorphisms (`id` and `ω`), and it is isomorphic as a PSH-algebra to `Λ_ℤ`.
- **Symmetric-group consistency and wreath-product character theory (Layer 3).** The Grothendieck
  ring `R(S_*) = ⊕_{n ≥ 0} R(S_n)` with induction and restriction satisfies the PSH axioms
  compatibly with the Frobenius characteristic, and for every finite group `G` the wreath-product
  Grothendieck ring `R(G ≀ S_*) = ⊕_{n ≥ 0} R(G ≀ S_n)` is a PSH-algebra whose primitive basis
  elements are the irreducible characters of `G`, yielding `R(G ≀ S_*) ≅ ⊗_{ρ ∈ Irr(G)} Λ_ℤ`, the
  partition-valued parametrization of `Irr(G ≀ S_n)`, and its degree formula.

This roadmap builds on `RepresentationTheory/SchurWeyl` (which supplies the stable symmetric
function ring `Λ_ℤ`, its Hopf structure, and the Frobenius characteristic `ch_n` on `S_n`), on
`SymmetricFunctions` (which supplies the self-duality of `Λ` under the Hall form), and directly on
Tau Ceti's existing permutation wreath-product, tensor-induction, virtual-character,
class-function, Frobenius-reciprocity, and hook-length libraries.

Layer 1 develops the PSH axioms over Mathlib's `Bialgebra`, the primitive adjoint operators, and
Zelevinsky's decomposition theorem. Layer 2 constructs the canonical generating sequences and
polynomial generation abstractly (§2.1), establishes the PSH-isomorphism with `Λ_ℤ` and transports
the Jacobi–Trudi classification, Pieri rule, and `ω(s_λ) = s_{λ'}` from `Λ_ℤ` (§2.2), and deduces
abstract rigidity and the general layer-cardinality corollary (§2.3). Layer 3 certifies the
symmetric-group PSH axioms and builds the full wreath-product character theory `R(G ≀ S_*)`,
including the hyperoctahedral check `G = C₂`.

## Conventions

- A PSH-algebra is a Mathlib `Bialgebra ℤ H` (over `[Semiring H] [Bialgebra ℤ H]`, matching
  Mathlib's `Bialgebra` / `HopfAlgebra` signatures so `Algebra ℤ H` supplies the unique
  `Module ℤ H` instance without a diamond against `AddCommGroup.toIntModule`; negation on `H` is
  `(-1 : ℤ) • x`, and concrete `Ring` carriers equip `Bialgebra ℤ` over `Ring.toIntAlgebra`)
  equipped with a distinguished homogeneous `ℤ`-basis `basis : Module.Basis Ω ℤ H`, a degree map
  `deg : Ω → ℕ` with finite homogeneous layers `Ω_n = {α ∈ Ω | deg α = n}`, and a distinguished
  degree-0 basis element `one ∈ Ω_0` with `basis one = 1` and `Ω_0 = {one}`. Unlike
  Grinberg–Reiner Definition 3.0.1, which does not require finite homogeneous layers, this roadmap
  restricts to PSH-algebras of *finite type* so that the adjoint `x*` is definable as a finite sum
  over layers of degree `≤ deg γ` and the layer-cardinality statements in §1.3(2) and §2.3(3) are
  finite (a universal PSH-algebra is automatically of finite type by the proof of Theorem 3.3.1).
- The bilinear form `⟨−, −⟩ : H × H → ℤ` is defined by making `basis` orthonormal, and
  `H ⊗_ℤ H` carries the orthonormal basis `basis.tensorProduct basis`.
- Homogeneity, positivity, and self-adjointness are expressed directly in `basis.repr`:
  - `basis.repr (basis α * basis β) γ = 0` unless `deg α + deg β = deg γ`;
  - `0 ≤ basis.repr (basis α * basis β) γ` for all `α, β, γ ∈ Ω`;
  - `(basis.tensorProduct basis).repr (Coalgebra.comul (basis γ)) (α, β) = basis.repr (basis α * basis β) γ`.
  Writing `c(α, β, γ) := basis.repr (basis α * basis β) γ ∈ ℕ`, associativity and bialgebra
  compatibility in `Bialgebra ℤ H` immediately yield the standard structure-constant identities.
- The counit `ε = Coalgebra.counit : H →ₗ[ℤ] ℤ` projects onto `H_0 = ℤ · 1`, and the reduced
  comultiplication is `Δ̃(x) = Δ(x) − x ⊗ 1 − 1 ⊗ x`. A basis element `ρ ∈ Ω` is *primitive* if
  `deg ρ > 0` and `Δ(ρ) = ρ ⊗ 1 + 1 ⊗ ρ`; the set of primitive basis elements is `𝒞`.
- A PSH-algebra is *universal* (or *atomic*) if `|𝒞| = 1`. When the unique `ρ ∈ 𝒞` has degree `d`,
  regrading by dividing degrees by `d` reduces to the case `deg ρ = 1`.
- For a finite group `G` and `n : ℕ`, the wreath product `G ≀ S_n` is Tau Ceti's
  `TauCeti.WreathProduct G (Fin n)` (`TauCeti.GroupTheory.Perm.WreathProduct.Basic`), i.e.
  `(Fin n → G) ⋊ Equiv.Perm (Fin n)` where `σ ∈ S_n` acts on `f : Fin n → G` by
  `(σ · f)(i) = f(σ⁻¹ i)`, which already supplies `WreathProduct.card`, `emptyEquiv`,
  `finOneEquiv`, and `congr`. Mathlib's `RegularWreathProduct`
  (`Mathlib.GroupTheory.RegularWreathProduct`) is not used here because it models the regular
  wreath product `(H → G) ⋊ H` via the left regular action of `H` on itself rather than the
  permutation action of `S_n` on `Fin n`.
- Partitions `λ ⊢ n` are Mathlib's `Nat.Partition n`, and `λ'` denotes the conjugate partition.
  For `λ = (λ_1 ≥ ⋯ ≥ λ_r > 0)`, `f^λ` is the number of standard Young tableaux of shape `λ`.

## Layer 1: PSH-algebra axioms, primitives and Zelevinsky's decomposition theorem

### 1.1 Axioms, automatic commutativity, and antipode

Package the PSH-algebra structure (Grinberg–Reiner, Definition 3.0.1, restricted to finite type as
in Conventions) over `Bialgebra ℤ H` and `Module.Basis Ω ℤ H`, derive the coordinate-level
associativity and bialgebra-compatibility identities for the structure constants `c(α, β, γ)`, and
prove:
1. **Automatic commutativity and cocommutativity.** Every PSH-algebra satisfies Mathlib's
   `IsMulCommutative H` and `Coalgebra.IsCocomm ℤ H` (equivalently `c(α, β, γ) = c(β, α, γ)`).
   Following Grinberg–Reiner (Proposition 3.1.2 and Lemma 3.1.4), positive definiteness implies
   `𝒫 = (I²)^⊥` inside the augmentation ideal `I = ⊕_{n ≥ 1} H_n`, hence `𝒫 ∩ I² = 0`; induction
   on `deg x + deg y` then shows every commutator `[x, y]` lies in `𝒫 ∩ I² = 0`, yielding
   commutativity directly from the axioms (without needing §1.3), and self-duality yields
   cocommutativity.
2. **Antipode.** By connectedness, `H` carries a unique antipode making it a Mathlib
   `HopfAlgebra ℤ H` (Grinberg–Reiner, Proposition 1.4.16).

*Needs:* Mathlib `Bialgebra`, `HopfAlgebra`, `Coalgebra`, `Coalgebra.IsCocomm`,
`IsMulCommutative`, `Module.Basis`, `Finset`, `Finsupp`.

### 1.2 Primitive elements and the adjoint operators `ρ*`

For each `x ∈ H`, define its adjoint multiplication operator `x* : H →ₗ[ℤ] H` by
`⟨x* y, z⟩ = ⟨y, x · z⟩`. Prove:
1. `ρ ∈ Ω` with `deg ρ > 0` lies in `𝒞` (is primitive) if and only if `c(α, β, ρ) = 0` whenever
   `deg α > 0` and `deg β > 0` (direct from Grinberg–Reiner, Definition 3.0.1: comultiplication
   homogeneity and self-adjointness).
2. For every `ρ ∈ 𝒞`, `ρ*` is a graded derivation of degree `−deg ρ`:
   `ρ*(x · y) = (ρ* x) · y + x · (ρ* y)` for all `x, y ∈ H` (Grinberg–Reiner, Proposition
   2.8.2(iv)), and once §1.1 supplies commutativity it bundles as a Mathlib `Derivation ℤ H H`.
3. **Heisenberg / Weyl relations** (following from Grinberg–Reiner, Proposition 2.8.2(iv)). For
   `ρ, ρ' ∈ 𝒞`:
   - if `ρ ≠ ρ'`, then `ρ*(ρ' · x) = ρ' · (ρ* x)`;
   - for `ρ = ρ'`, `ρ*(ρ · x) = ρ · (ρ* x) + x`.
4. Every positive-degree basis element `α ∈ Ω` (more generally, any nonzero nonnegative
   `ℤ`-combination of positive-degree elements of `Ω`) satisfies `ρ* α ≠ 0` for at least one
   `ρ ∈ 𝒞` (the exhaustion step in the proof of Grinberg–Reiner, Proposition 3.2.7; equation
   (3.3.1) in the universal case).

*Needs:* §1.1.

### 1.3 Zelevinsky's decomposition theorem

For each `ρ ∈ 𝒞`, define the `ρ`-primary basis
`Ω(ρ) = {α ∈ Ω | (ρ')* α = 0 for all ρ' ∈ 𝒞 \ {ρ}}` and the `ρ`-primary component
`H(ρ) = span_ℤ Ω(ρ)`. Prove
(Grinberg–Reiner, Theorem 3.2.3 and Propositions 3.2.7–3.2.8):
1. Each `H(ρ)` is a universal PSH-subalgebra of `H` with unique primitive basis element `ρ` and
   orthonormal basis `Ω(ρ)`.
2. Multiplication induces an isomorphism of PSH-algebras
   `⊗_{ρ ∈ 𝒞} H(ρ) ≃ H`
   (the restricted tensor product over finite subsets of `𝒞`), carrying products of basis elements
   `∏_{ρ} α_ρ` (`α_ρ ∈ Ω(ρ)`, almost all `1`) bijectively onto `Ω` (in particular, degree-`n`
   basis elements `Ω_n` correspond bijectively to assignments `ρ ↦ α_ρ ∈ Ω(ρ)` on primitives of
   degree `≤ n` with `∑_ρ deg(α_ρ) = n`).
3. Every `H(ρ)` is supported in degrees divisible by `deg ρ`. Moreover, `Ω(ρ)` coincides with
   Grinberg–Reiner Definition 3.2.1 (`Σ(ρ)`, the basis elements appearing in powers `ρ^n`), via
   the `ℕ^𝒞`-grading of Proposition 3.2.7.

*Needs:* §§1.1–1.2.

**Checks.**

- **Two distinct degree-1 primitives `ρ₁ ≠ ρ₂`.** By §1.2(3),
  `⟨ρ₁ · ρ₂, ρ₁ · ρ₂⟩ = ⟨ρ₂, ρ₁*(ρ₁ · ρ₂)⟩ = ⟨ρ₂, ρ₁ · (ρ₁* ρ₂) + ρ₂⟩ = ⟨ρ₂, ρ₂⟩ = 1`.
  Since `ρ₁ · ρ₂` is a nonnegative combination of elements of `Ω_2`, `ρ₁ · ρ₂` is itself a single
  basis element in `Ω_2`.
- **Square of a single primitive `ρ ∈ 𝒞`.** By §1.2(2)–(3),
  `ρ*(ρ²) = (ρ* ρ) · ρ + ρ · (ρ* ρ) = 2 ρ`, so `⟨ρ², ρ²⟩ = ⟨ρ, 2 ρ⟩ = 2`. Since `ρ²` has
  nonnegative integer coefficients in `Ω`, `ρ² = x_2 + y_2` for two distinct basis elements
  `x_2 ≠ y_2` in `Ω_{2 deg ρ}`.

### Dependencies

Mathlib `Bialgebra`, `HopfAlgebra`, `Coalgebra`, `BialgEquiv`, `Module.Basis`, `Finset`,
`Finsupp`, `DirectSum`, `TensorProduct`.

## Layer 2: Rigidity of the universal PSH-algebra

Throughout §§2.1–2.3, let `H` be a universal PSH-algebra with unique primitive basis element
`ρ ∈ 𝒞`, normalized to `deg ρ = 1` by regrading along `deg ρ` (§1.3(3)).

### 2.1 The canonical sequences `x_n` and `y_n`

Prove (Grinberg–Reiner, Theorem 3.3.1 and Theorem 3.3.3(e)):
1. Starting from `x_0 = y_0 = 1`, `x_1 = y_1 = ρ`, and the decomposition `ρ² = x_2 + y_2` with
   `x_2 ≠ y_2` in `Ω_2`, there exist unique sequences `x_n, y_n ∈ Ω_n` (`n ≥ 0`, unique up to
   swapping `x` and `y`) such that `ρ* x_n = x_{n−1}`, `ρ* y_n = y_{n−1}` for all `n ≥ 1`, and
   `x_n ≠ y_n` for all `n ≥ 2`. This characterization is equivalent to Grinberg–Reiner Theorem
   3.3.1(b) (`e_2^⊥ h_n = 0 = h_2^⊥ e_n`), via `(ρ*)^{n−2} e_2^⊥ x_n = e_2^⊥ x_2 = 0` and (3.3.1).
2. For every `n ≥ 0`, `Δ(x_n) = ∑_{k=0}^n x_k ⊗ x_{n−k}` and
   `Δ(y_n) = ∑_{k=0}^n y_k ⊗ y_{n−k}`.
3. For every `n ≥ 1`, `∑_{k=0}^n (−1)^k x_k · y_{n−k} = 0`.
4. The elements `{x_n}_{n ≥ 1}` are algebraically independent over `ℤ` and generate `H` as a ring:
   `H = ℤ[x_1, x_2, …]`, and likewise `H = ℤ[y_1, y_2, …]`.

*Needs:* Layer 1.

### 2.2 Jacobi–Trudi elements and classification of `Ω_n`

First observe (using only Layer 1 and the `Λ_ℤ` suppliers below, with no cycle) that the stable
ring of symmetric functions `Λ_ℤ` (`RepresentationTheory/SchurWeyl` §§7.2, 7.5, 7.7 and
`SymmetricFunctions` §2.1) with its Schur basis `{s_λ}` is a universal PSH-algebra with unique
degree-1 primitive `s_{(1)}` (positivity of multiplication structure constants is the nonnegativity
of the Littlewood–Richardson coefficients in `RepresentationTheory/SchurWeyl` §7.2).

For each partition `λ = (λ_1 ≥ ⋯ ≥ λ_r > 0) ⊢ n`, define the abstract Schur element
`s_λ := det(x_{λ_i − i + j})_{1 ≤ i, j ≤ r} ∈ H_n` (with `x_0 = 1` and `x_m = 0` for `m < 0`).
Following Grinberg–Reiner (Theorem 3.3.3(f)–(g), Lemma 3.3.4, and Theorem 2.4.6 ((2.4.16)–(2.4.17)),
together with the Pieri rule in `Λ`), establish the PSH-isomorphism `H ≃ Λ_ℤ` sending `x_n ↦ h_n`
and `y_n ↦ e_n`, and transport from `Λ_ℤ` (`RepresentationTheory/SchurWeyl` §7.5):
1. **Pieri rule for `ρ`.** `ρ · s_λ = ∑_{μ = λ + □} s_μ` and `ρ* s_λ = ∑_{ν = λ − □} s_ν`.
2. **Basis classification.** `Ω_n = {s_λ | λ ⊢ n}` for every `n ≥ 0`, and `s_λ ≠ s_μ` for
   `λ ≠ μ`.
3. **Dual Jacobi–Trudi and involution.** The unique ring automorphism `ω : H → H` sending
   `x_n ↦ y_n` is an involutive PSH-automorphism satisfying `ω(s_λ) = s_{λ'}` and
   `s_{λ'} = det(y_{λ_i − i + j})`.

*Needs:* §2.1; `RepresentationTheory/SchurWeyl` §§7.2, 7.5, 7.7; `SymmetricFunctions` §2.1; Mathlib
`Nat.Partition`, `Matrix.det`; `TauCeti.Combinatorics.Enumerative.Partition.Conjugate`.

### 2.3 Rigidity theorem and comparison with `Λ_ℤ`

1. **Abstract rigidity (Grinberg–Reiner, Theorem 3.3.3(f)–(g) and Proposition 3.3.5).** Between
   any two universal PSH-algebras `H, H'` (with `deg ρ = deg ρ' = 1`), there are exactly two
   PSH-algebra isomorphisms `H ≃ H'` (`BialgEquiv ℤ H H'` preserving the positive basis and
   grading), differing by pre- or post-composition with `ω`. In particular,
   `Aut_PSH(H) = {id, ω} ≅ C₂`.
2. **Comparison with `Λ_ℤ`.** Combining §2.2 with abstract rigidity, every universal PSH-algebra
   (normalized to `deg ρ = 1`) is canonically isomorphic up to `ω` to the ring of symmetric
   functions `Λ_ℤ` (`RepresentationTheory/SchurWeyl` §§7.2, 7.5, 7.7; `SymmetricFunctions` §2.1),
   matching `x_n ↔ h_n`, `y_n ↔ e_n`, and `s_λ ↔ s_λ`.
3. **General layer-cardinality corollary.** Combining §1.3 with §2.2 (Grinberg–Reiner, Theorems
   3.2.3 and 3.3.3), for any PSH-algebra `H` and every `n ≥ 0`, `|Ω_n|` equals the number of
   partition-valued assignments `λ` on primitive basis elements of degree `≤ n` satisfying
   `∑_{ρ} deg(ρ) · |λ(ρ)| = n`.

*Needs:* §1.3, §§2.1–2.2; `RepresentationTheory/SchurWeyl` §§7.2, 7.5, 7.7;
`SymmetricFunctions` §2.1.

**Checks.**

- **Degree 3 in a universal PSH-algebra.** `Ω_3 = {s_{(3)}, s_{(2,1)}, s_{(1,1,1)}}` has size
  `p(3) = 3`, with `x_3 = s_{(3)}` and `y_3 = s_{(1,1,1)}`. By §2.2(1):
  `ρ · x_2 = s_{(3)} + s_{(2,1)}`, `ρ · y_2 = s_{(2,1)} + s_{(1,1,1)}`, and
  `ρ³ = s_{(3)} + 2 s_{(2,1)} + s_{(1,1,1)}`, giving `⟨ρ³, ρ³⟩ = 1² + 2² + 1² = 6 = 3!`.
- **Antipode / alternating relation at `n = 2, 3`.**
  `x_2 − x_1 y_1 + y_2 = x_2 − (x_2 + y_2) + y_2 = 0`;
  `x_3 − x_2 y_1 + x_1 y_2 − y_3 = s_{(3)} − (s_{(3)} + s_{(2,1)}) + (s_{(2,1)} + s_{(1,1,1)}) − s_{(1,1,1)} = 0`.

### Dependencies

Layer 1; Mathlib `Nat.Partition`, `Matrix.det`, `BialgEquiv`;
`TauCeti.Combinatorics.Enumerative.Partition.Conjugate`;
`RepresentationTheory/SchurWeyl` §§7.2, 7.5, 7.7 and `SymmetricFunctions` §2.1.

## Layer 3: Group-theoretic PSH instances — symmetric groups and wreath products

### 3.1 PSH axioms for `R(S_*)` and consistency with `SchurWeyl` §7.6

Let `R(S_n) := TauCeti.virtualCharacters ℂ (Equiv.Perm (Fin n))` be the abelian group of virtual
complex characters of `S_n` with basis `Ω_n = Irr(S_n)` (under the standard character inner
product), and form the graded direct sum
`R(S_*) := DirectSum ℕ (fun n ↦ TauCeti.virtualCharacters ℂ (Equiv.Perm (Fin n)))`. Using the
block embedding `Equiv.Perm.finSumPermHom m n : S_m × S_n →* S_{m+n}`
(`TauCeti.GroupTheory.Perm.SumCongr`), endow `R(S_*)` with multiplication
`m : R(S_m) ⊗ R(S_n) → R(S_{m+n})` given by induction `Ind_{S_m × S_n}^{S_{m+n}}` and
comultiplication `Δ : R(S_k) → ⊕_{m+n=k} R(S_m) ⊗ R(S_n)` given by restriction
`Res_{S_m × S_n}^{S_k}`.

Prove (Grinberg–Reiner, Proposition 4.3.7, Corollary 4.3.10, and Theorem 4.4.1):
1. **PSH axioms for `R(S_*)`.** By Frobenius reciprocity, `m` and `Δ` are adjoint with identical
   nonnegative integer structure constants; by transitivity of induction, `m` makes `R(S_*)` a
   graded ring; and by Mackey's double-coset formula for `(S_p × S_q) \ S_{p+q} / (S_r × S_s)`,
   `R(S_*)` satisfies bialgebra compatibility, endowing the `DirectSum` carrier `R(S_*)` with
   `Bialgebra ℤ R(S_*)` and `PSHAlgebra` structures.
2. **Universality.** The unique primitive basis element of `R(S_*)` is the trivial character
   `1_{S_1} ∈ Irr(S_1)` (since every `χ ∈ Irr(S_n)` for `n ≥ 2` has nonzero restriction to
   `S_{n−1} × S_1`).
3. **Check (consistency with `SchurWeyl` §7.6).** The PSH isomorphism `R(S_*) ≃ Λ_ℤ` of §2.3
   sending `triv_{S_n} ↦ h_n` coincides with the Frobenius characteristic `ch` of
   `RepresentationTheory/SchurWeyl` §7.6 (which already supplies `ch_n`, isometry, and
   `ch(Ind(f ⊠ g)) = ch f · ch g`; this item consumes §7.6 and does not re-own it).

*Needs:* Layers 1–2; `RepresentationTheory/SchurWeyl` §7.6 (consumed for (3));
`TauCeti.GroupTheory.Perm.SumCongr`;
`TauCeti.RepresentationTheory.CharacterTable.VirtualCharacter`;
`TauCeti.RepresentationTheory.CharacterTable.Completeness`;
`TauCeti.RepresentationTheory.CharacterTable.ClassFunction`;
`TauCeti.RepresentationTheory.Induction.ClassFunction`;
`TauCeti.RepresentationTheory.Induction.FrobeniusReciprocity`.

### 3.2 Wreath products `G ≀ S_n`: induction, restriction and Mackey's formula

For a finite group `G`, let `G_n := TauCeti.WreathProduct G (Fin n)` (whose order `|G|^n · n!`,
base identifications `G_0 ≃ 1`, `G_1 ≃ G`, and functoriality in the index type are already
supplied by `WreathProduct.card`, `emptyEquiv`, `finOneEquiv`, and `congr`). For `m + n = k`,
construct the block-embedding homomorphism `G_m × G_n ↪ TauCeti.WreathProduct G (Fin m ⊕ Fin n)`
(from `Equiv.Perm.sumCongr` on the permutation factors and `Sum.elim` on the function factors) and
transport it to `G_k` via `WreathProduct.congr` along `Fin m ⊕ Fin n ≃ Fin (m + n)`. Form the
graded direct-sum carrier
`R(G ≀ S_*) := DirectSum ℕ (fun n ↦ TauCeti.virtualCharacters ℂ G_n)` with basis
`Ω_n = Irr(G_n)`, and endow it with multiplication `Ind_{G_m × G_n}^{G_{m+n}}` and
comultiplication `Res_{G_m × G_n}^{G_k}`.

Prove (Grinberg–Reiner, Proposition 4.3.7, Corollary 4.3.10, and §4.5):
1. Double cosets `(G_p × G_q) \ G_{p+q} / (G_r × G_s)` are parameterized by the same `2 × 2`
   nonnegative integer contingency tables `(i, j; k, l)` as for `S_{p+q}`, with intersection
   subgroups conjugate to `G_i × G_j × G_k × G_l`.
2. Transitivity of induction and Mackey's formula for `(G_p × G_q, G_r × G_s)` inside `G_{p+q}`
   endow the `DirectSum` carrier `R(G ≀ S_*)` with `Ring`, `Bialgebra ℤ R(G ≀ S_*)`, and
   `PSHAlgebra` structures.
3. The primitive basis elements of `R(G ≀ S_*)` are precisely `Irr(G_1) = Irr(G)` (all of
   degree 1).

*Needs:* Layer 1; `TauCeti.GroupTheory.Perm.WreathProduct.Basic`;
`TauCeti.RepresentationTheory.CharacterTable.VirtualCharacter`;
`TauCeti.RepresentationTheory.CharacterTable.Completeness`;
`TauCeti.RepresentationTheory.CharacterTable.ClassFunction`;
`TauCeti.RepresentationTheory.Induction.ClassFunction`;
`TauCeti.RepresentationTheory.Induction.FrobeniusReciprocity`.

### 3.3 Classification and degree formula for `Irr(G ≀ S_n)`

Apply Zelevinsky's decomposition (§1.3) and rigidity (§2.3) to `R(G ≀ S_*)`, using
`Representation.wreathTensor` (`TauCeti.RepresentationTheory.Tensor.Induction.Basic`) for the
wreath tensor-power representation `ρ^{⊗ n}` of `G ≀ S_n` (Grinberg–Reiner, Definition 4.5.1 and
Theorem 4.5.2):
1. **PSH isomorphism.** `R(G ≀ S_*) ≃ ⊗_{ρ ∈ Irr(G)} Λ_ℤ` as PSH-algebras.
2. **Parametrization of `Irr(G ≀ S_n)` and conjugacy classes.** The irreducible characters of
   `G ≀ S_n` are in bijection with partition-valued functions `λ : Irr(G) → Partition` satisfying
   `∑_{ρ ∈ Irr(G)} |λ(ρ)| = n` (Grinberg–Reiner, Theorem 4.5.2). Combined with the complete
   conjugacy-class-indexed family of irreducible characters over `ℂ` supplied by
   `TauCeti.ClassFunction.exists_basis_ofCharacter` and
   `TauCeti.ClassFunction.exists_nonempty_equiv`
   (`TauCeti.RepresentationTheory.CharacterTable.Completeness`), the number of conjugacy classes
   `|ConjClasses(G ≀ S_n)|` equals the number of partition-valued functions on `ConjClasses(G)` of
   total size `n`.
3. **Degree formula.** Deduced in one line from the induced description in Grinberg–Reiner,
   Theorem 4.5.2 (subgroup index `n! / ∏_ρ |λ(ρ)|!` times `∏_ρ (dim ρ)^{|λ(ρ)|} · f^{λ(ρ)}`),
   the irreducible character `χ^λ` corresponding to `(λ(ρ))_{ρ ∈ Irr(G)}` has degree
   `dim χ^λ = (n! / ∏_{ρ} |λ(ρ)|!) · ∏_{ρ ∈ Irr(G)} ((dim ρ)^{|λ(ρ)|} · f^{λ(ρ)})`.

*Needs:* Layer 2, §3.2; `TauCeti.RepresentationTheory.Tensor.Induction.Basic`;
`TauCeti.RepresentationTheory.CharacterTable.Completeness`;
`TauCeti.Combinatorics.Young.HookLength.Formula`.

**Checks.**

- **Symmetric group `S_3` (§3.1).** `Ind_{S_2 × S_1}^{S_3}(triv ⊠ triv) = triv_{S_3} + std_{S_3}`
  (degrees `1 + 2 = 3 = [S_3 : S_2 × S_1]`), and by Frobenius reciprocity
  `Res_{S_2 × S_1}^{S_3}(std_{S_3}) = (triv ⊠ triv) + (sgn ⊠ triv)`.
- **Hyperoctahedral group `B_n = C₂ ≀ S_n` (§§3.2–3.3).**
  For `G = C₂` (`Irr(C₂) = {1, ε}`, both of degree 1), `C₂ ≀ S_n` is isomorphic to the
  hyperoctahedral Weyl group `Sym(Bool) ≀ Sym(n)`. Irreducible characters of `B_n` are indexed by
  bipartitions `(λ, μ)` with `|λ| + |μ| = n`, with `dim χ^{(λ, μ)} = (n choose |λ|) · f^λ · f^μ`:
  - `n = 1` (`|B_1| = 2`): 2 irreps of degrees `1, 1` (`1² + 1² = 2`).
  - `n = 2` (`|B_2| = 8`, dihedral `D_8`): 5 irreps `((2), ∅), ((1,1), ∅), ((1), (1)), (∅, (2)), (∅, (1,1))`
    of degrees `1, 1, 2, 1, 1` (`1² + 1² + 2² + 1² + 1² = 8`).
  - `n = 3` (`|B_3| = 48`): 10 irreps of degrees `1, 1, 1, 1, 2, 2, 3, 3, 3, 3`
    (`4 · 1² + 2 · 2² + 4 · 3² = 4 + 8 + 36 = 48`).

### Dependencies

Layers 1–2; `RepresentationTheory/SchurWeyl` §7.6;
`TauCeti.GroupTheory.Perm.SumCongr`;
`TauCeti.GroupTheory.Perm.WreathProduct.Basic`;
`TauCeti.RepresentationTheory.Tensor.Induction.Basic`;
`TauCeti.RepresentationTheory.CharacterTable.VirtualCharacter`;
`TauCeti.RepresentationTheory.CharacterTable.Completeness`;
`TauCeti.RepresentationTheory.CharacterTable.ClassFunction`;
`TauCeti.RepresentationTheory.Induction.ClassFunction`;
`TauCeti.RepresentationTheory.Induction.FrobeniusReciprocity`;
`TauCeti.Combinatorics.Young.HookLength.Formula`.

## Scope and ownership

- **Owned here:** the axiomatic theory of PSH-algebras over Mathlib's `Bialgebra`, Zelevinsky's
  decomposition theorem, rigidity of the universal PSH-algebra (Layers 1–2), certification of the
  PSH axioms (including restriction/comultiplication and Mackey compatibility) for `R(S_*)`, and
  the wreath-product character theory `R(G ≀ S_*) ≃ ⊗_{ρ ∈ Irr(G)} Λ_ℤ` with its parametrization
  and degree formula (Layer 3).
- **Not owned here:**
  - The ring of symmetric functions `Λ_R`, Schur basis, Hall form, `ω`, Hopf structure, and the
    Frobenius characteristic `ch_n` for `S_n`: owned by `RepresentationTheory/SchurWeyl`
    Layer 7 and `SymmetricFunctions` (consumed in §§2.2–2.3 and 3.1(3)).
  - Harish-Chandra induction/restriction, Mackey's formula for finite reductive groups, Green
    functions, cuspidal characters, and the character parametrization of `GL_n(𝔽_q)`: owned by
    `ReductiveGroups` Layer 7d, `RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups`
    Layers 1, 4, 5 (in particular §5.5), and
    `ShortGRH/IntegralRepresentationsOfGeneralLinearGroups` Layers 4–5.
  - The group-theoretic models `SwapWreath` (`InductionRestrictionPartII` §6.9) and the
    symplectic Weyl group `Sym(Bool) ≀ Sym(g)` (`ClassicalGroupsPartII`).
  - Hall numbers and Hall polynomials of finite abelian `p`-groups
    (`HallAlgebraOfFiniteAbelianPGroups`).

## Exact supplier contracts

### From Mathlib

- `Bialgebra`, `BialgEquiv` (`Mathlib.RingTheory.Bialgebra.Basic`,
  `Mathlib.RingTheory.Bialgebra.Equiv`)
- `HopfAlgebra` (`Mathlib.RingTheory.HopfAlgebra.Basic`)
- `Coalgebra`, `Coalgebra.IsCocomm`, `CoalgebraStruct.comul`, `CoalgebraStruct.counit`
  (`Mathlib.RingTheory.Coalgebra.Basic`)
- `IsMulCommutative` (`Mathlib.Algebra.Group.Semigroup`)
- `Derivation` (`Mathlib.RingTheory.Derivation.Basic`)
- `Module.Basis`, `Module.Basis.tensorProduct` (`Mathlib.LinearAlgebra.Basis.Defs`,
  `Mathlib.LinearAlgebra.TensorProduct.Basis`)
- `SemidirectProduct` (`Mathlib.GroupTheory.SemidirectProduct`)
- `Equiv.Perm` (`Mathlib.Logic.Equiv.Defs`; group structure in `Mathlib.GroupTheory.Perm.Basic`)
- `ConjClasses` (`Mathlib.Algebra.Group.Conj`)
- `Nat.Partition` (`Mathlib.Combinatorics.Enumerative.Partition.Basic`)
- `Matrix.det` (`Mathlib.LinearAlgebra.Matrix.Determinant.Basic`)
- `Finsupp`, `Finset`, `Fintype`, `DirectSum`

### From Tau Ceti

- `TauCeti.GroupTheory.Perm.SumCongr` (`Equiv.Perm.finSumPermHom`)
- `TauCeti.GroupTheory.Perm.WreathProduct.Basic` (`TauCeti.WreathProduct`,
  `TauCeti.WreathProduct.card`, `TauCeti.WreathProduct.emptyEquiv`,
  `TauCeti.WreathProduct.finOneEquiv`, `TauCeti.WreathProduct.congr`)
- `TauCeti.RepresentationTheory.Tensor.Induction.Basic` (`Representation.wreathTensor`)
- `TauCeti.Combinatorics.Enumerative.Partition.Conjugate` (conjugate partitions `λ'`)
- `TauCeti.Combinatorics.Young.HookLength.Basic` and
  `TauCeti.Combinatorics.Young.HookLength.Formula` (hook lengths and the hook-length formula
  `TauCeti.standardCount_eq_factorial_div_prod_hookLength` for `f^λ`)
- `TauCeti.RepresentationTheory.CharacterTable.VirtualCharacter` (`TauCeti.virtualCharacters`),
  `TauCeti.RepresentationTheory.CharacterTable.Completeness`
  (`TauCeti.ClassFunction.exists_basis_ofCharacter`,
  `TauCeti.ClassFunction.exists_nonempty_equiv`, over algebraically closed `k` with `|G|`
  invertible),
  `TauCeti.RepresentationTheory.CharacterTable.ClassFunction` (`TauCeti.ClassFunction`,
  restriction via `TauCeti.ClassFunction.comap`),
  `TauCeti.RepresentationTheory.Induction.ClassFunction` (`Subgroup.indClassFun`),
  `TauCeti.RepresentationTheory.Induction.Restriction` (`Subgroup.resFDRep`), and
  `TauCeti.RepresentationTheory.Induction.FrobeniusReciprocity`
  (`TauCeti.frobenius_reciprocity_classFunction`)

### From TauCetiRoadmap.RepresentationTheory.SchurWeyl

- §§7.2, 7.5–7.7: nonnegativity of Littlewood–Richardson coefficients (§7.2), the stable ring
  `Λ_ℤ`, its Schur basis, Jacobi–Trudi identities, Pieri rules, Hall form, involution `ω`, Hopf
  structure, and the Frobenius characteristic `ch_n` on `S_n` (§§7.5–7.7).

### From TauCetiRoadmap.SymmetricFunctions

- §2.1: self-duality of `Λ` under the Hall form (`⟨f g, h⟩ = ⟨f ⊗ g, Δ h⟩`).

## References

- D. Grinberg and V. Reiner, *Hopf Algebras in Combinatorics*, arXiv:1409.8356v7 (§2.8, §3, and
  §§4.3–4.5).
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford University Press,
  1995 (Chapter I, Appendix B, *Characters of wreath products*).
- A. V. Zelevinsky, *Representations of Finite Classical Groups: A Hopf Algebra Approach*,
  Lecture Notes in Mathematics 869, Springer, 1981.
