# Roadmap: conjugacy classes in orthogonal groups over a field

**Summary.** Let `V` be a finite-dimensional vector space with a nondegenerate quadratic form over a field `K` of characteristic different from two. This roadmap classifies the semisimple and unipotent elements of the orthogonal group `O(V)` and the semisimple and nilpotent elements of its Lie algebra `so(V)` up to conjugacy by `O(V)` and by `SO(V)`, over `K` itself and not only over an algebraic closure.

Two isometries with the same elementary divisors are conjugate in `GL(V)` but need not be conjugate in `O(V)`. What separates them is a finite list of smaller forms. A semisimple isometry is described by quadratic forms on its eigenspaces for `1` and `−1`, one hermitian form for each self-reciprocal irreducible factor of degree at least two, and the multiplicities of the remaining irreducible factors; this yields Witt cancellation and extension for quadratic spaces equipped with a semisimple isometry. A nilpotent element of `so(V)` — and, via the Cayley transform, a unipotent element of `O(V)` — is described by a partition and one quadratic form for each odd part.

The same analysis computes centralizers. It shows which `O(V)`-classes split into two `SO(V)`-classes, gives the dimension of the centralizer in `so(V)` of a semisimple or nilpotent element, and proves that a commuting pair of absolutely semisimple elements, one in `SO(V)` and one in `so(V)`, has centralizer of dimension at least `⌊dim V / 2⌋`, with equality exactly when the centralizer is commutative. The regular nilpotent elements are listed: they exist exactly when the anisotropic part of `V` has dimension at most two, and in even dimension at least four their classes correspond to the square classes represented by a two-dimensional form.

QuadraticFormInvariants supplies the invariants of the forms that occur here. ReductiveGroups treats centralizers of semisimple elements in general reductive groups, and LieHighestWeightPartII the nilpotent orbits of classical Lie algebras over an algebraically closed field of characteristic zero; neither treats conjugacy over `K`. EndoscopicTransferAndUnitaryTraceComparison compares rational and stable conjugacy for general groups in characteristic zero. TwistedAutomorphicDescents uses rational nilpotent orbits of orthogonal groups.

Layer 1 sets up quadratic spaces with an operator. Layer 2 classifies semisimple elements and Layer 3 the gradings and split tori of a quadratic space. Layer 4 relates the group and the Lie algebra by the Cayley transform, and Layer 5 classifies nilpotent and unipotent elements.

## How to read the build

Layers 1, 2, 4 and 5 are to be read in order, except that §§5.1–5.5 do not use Layers 2 and 4. Layer 3 uses only §§1.1–1.2. [Suggested.lean](Suggested.lean) states target Lean signatures across all five layers against the pinned Mathlib and Tau Ceti.

## Conventions

- **Base field.** `K` is a field with `[Invertible (2 : K)]`. No other hypothesis on `K` is made unless a statement names one; `K` may be finite or imperfect. All vector spaces are finite-dimensional.
- **Forms.** `(V, Q)` is a quadratic space with `QuadraticMap.Nondegenerate Q`, and `b = QuadraticMap.associated Q` is its symmetric bilinear form, normalised by `b(x, x) = Q(x)`. The polar form is `2b`. Dimension zero is allowed. `⟨a⟩` is the line with form `a x²`, `H` is the hyperbolic plane, `mq` is the orthogonal sum of `m` copies of `q`, and `cq` for a unit `c` written as such is the scaled form.
- **Groups and Lie algebra.** `O(V)` is `TauCeti.QuadraticMap.orthogonalGroup Q` and `SO(V)` is `TauCeti.QuadraticMap.specialOrthogonalGroup Q`. `so(V)` is `skewAdjointLieSubalgebra (QuadraticMap.polarBilin Q)`, the endomorphisms `X` with `b(Xv, w) = −b(v, Xw)` for all `v, w ∈ V`. `O(V)` acts on `so(V)` by conjugation.
- **Centralizers.** For a set `S` or an indexed family `A` of endomorphisms of `V`, `O(V)_S`, `SO(V)_S`, `so(V)_S` (and `O(V)_A`, `SO(V)_A`, `so(V)_A`) are the elements of `O(V)`, `SO(V)` and `so(V)` that commute with every endomorphism in `S` or `A`.
- **Semisimple.** An endomorphism is semisimple in the sense of `Module.End.IsSemisimple`; over a field this says that its minimal polynomial is squarefree. It is **absolutely semisimple** if its minimal polynomial is separable, that is, if it is diagonalisable over an algebraic closure. Over a perfect field the two agree.
- **Dual polynomials.** For a monic irreducible `p` of degree `d` with `p(0) ≠ 0`, `p*(X) = p(0)⁻¹ X^d p(1/X)`; its roots are the inverses of the roots of `p`. For any monic irreducible `p`, `p†(X) = (−1)^d p(−X)`; its roots are the negatives. The only self-reciprocal irreducible polynomials of odd degree are `X − 1` and `X + 1`, and the only irreducible polynomial of odd degree with `p† = p` is `X`.
- **Hermitian forms.** For a field `E` with an involution `σ`, a hermitian space is a `TauCeti.SignedHermitianSpace E M σ 1`: the form is `σ`-semilinear in the first variable and linear in the second.
- **Classes that split.** An `O(V)`-class *splits* if it is the union of two distinct `SO(V)`-classes.

## Layer 1: quadratic spaces with an operator

### 1.1 The objects and their isomorphisms

For a set `S`, a **quadratic space with operators** indexed by `S` is a nondegenerate `(V, Q)` with a family `A = (A_s)_(s ∈ S)` of endomorphisms of `V`. An isomorphism `(V, Q, A) ≅ (V′, Q′, A′)` is an isometry `g : V → V′` with `g A_s = A′_s g` for every `s`. The two cases used throughout are one isometry `T ∈ O(V)` and one element `X ∈ so(V)`.

Prove the following.

- Identities, composites and inverses of isomorphisms are isomorphisms. An isomorphism conjugates `O(V)_A`, `SO(V)_A` and `so(V)_A` to the corresponding objects of `(V′, Q′, A′)`.
- For families `A`, `A′` on the same `(V, Q)`: `(V, Q, A) ≅ (V, Q, A′)` if and only if some `g ∈ O(V)` has `A′_s = g A_s g⁻¹` for all `s`.
- Orthogonal sums `(V, Q, A) ⊥ (V′, Q′, A′)`, with their associativity, commutativity and compatibility with isomorphisms. If a subspace `U` is nondegenerate and stable under every `A_s` and every adjoint of `A_s`, then so is `U^⊥`, and `(V, Q, A) ≅ (U, …) ⊥ (U^⊥, …)`.
- Extension of scalars along a field extension `L/K`, compatible with isomorphisms and orthogonal sums. It preserves the conditions `T ∈ O(V)`, `X ∈ so(V)` and "nilpotent", and `so(V)_A ⊗_K L = so(V_L)_(A_L)`; in particular `dim_K so(V)_A = dim_L so(V_L)_(A_L)`.

The last equality holds because `so(V)_A` is the solution space of a system of linear equations over `K`. For `S` a point and `T ∈ O(V)` the objects are the quadratic spaces with an isometry of Scharlau, Chapter 7, Example 11.6, p. 278, where isomorphism is identified with conjugacy in `O(V)`; the statements for a family follow in the same way from the definitions.

*Needs:* Mathlib `QuadraticMap.IsometryEquiv`, `QuadraticForm.baseChange`; Tau Ceti `TauCeti.QuadraticMap.orthogonalGroup`, `TauCeti.QuadraticMap.orthogonalGroup.restrict`, `QuadraticMap.IsometryEquiv.skewAdjointLieSubalgebraCongr`.

**Checks.**

- For `S = ∅` an isomorphism is an isometry and `so(V)_A = so(V)`.
- When `−1` is not a square in `K`, on `V = ⟨1⟩ ⊥ ⟨−1⟩` the isometries `diag(1, −1)` and `diag(−1, 1)` are conjugate in `GL(V)` and not in `O(V)`: their eigenspaces for `1` are `⟨1⟩` and `⟨−1⟩`, which are not isometric.
- The stability of `U` under the adjoints cannot be dropped for a general operator: for `V = ⟨1⟩ ⊥ ⟨1⟩` with basis `e₁, e₂` and `A e₂ = e₁`, `A e₁ = 0`, the line `K e₁` is nondegenerate and stable but its orthogonal complement is not.

### 1.2 Conjugacy under `O(V)` and under `SO(V)`

Let `V ≠ 0` and let `A` be a family of endomorphisms of `V`. Prove that the `O(V)`-class of `A` is a single `SO(V)`-class if `O(V)_A` contains an element of determinant `−1`, and that it is the union of exactly two `SO(V)`-classes otherwise. For `V = 0` there is one class. (Jantzen §1.12, Observation, p. 13.)

A nonzero `V` has an anisotropic vector, whose reflection has determinant `−1`, so `SO(V)` has index two in `O(V)`. The rest is the general statement on the orbits of a subgroup of index two.

*Needs:* §1.1; Tau Ceti `TauCeti.QuadraticMap.reflection`, `TauCeti.QuadraticMap.det_reflection`, `TauCeti.QuadraticMap.specialOrthogonalGroup`.

**Checks.**

- If `dim V` is odd, `−1` has determinant `−1` and commutes with everything, so no class splits.
- Let `V` be the plane `⟨1⟩ ⊥ ⟨1⟩` over `ℝ` and `T` the rotation by `90°`. Then `O(V)_T = SO(V)`, so the class splits: `T` and `T⁻¹` are conjugate by a reflection and by no rotation.
- For `V = 0` no element has determinant `−1`, yet there is one class, not two; the hypothesis `V ≠ 0` is needed.

### 1.3 The primary decomposition

Let `T ∈ O(V)`. For a monic irreducible `p` let `V_(p)` be the subspace of vectors killed by a power of `p(T)`. Prove the following.

- `V` is the direct sum of the `V_(p)`, and `p(0) ≠ 0` whenever `V_(p) ≠ 0`.
- `V_(p)` is orthogonal to `V_(q)` unless `q = p*`. Hence `V_(p)` is nondegenerate if `p = p*`. If `p ≠ p*`, then `V_(p)` and `V_(p*)` are totally isotropic, and `b` puts them in duality.
- Consequently `V` is the orthogonal sum of the `V_(p)` with `p = p*` and of the `V_(p) ⊕ V_(p*)`, one for each pair `{p, p*}` with `p ≠ p*`, and every element of `O(V)_T` and of `so(V)_T` preserves each `V_(p)`.
- The restriction of `T` to `V_(p) ⊕ V_(p*)`, `p ≠ p*`, is determined up to isomorphism by its restriction to `V_(p)`: every automorphism `T₀` of a vector space `U` gives the isometry `T₀ ⊕ (T₀⁻¹)^∨` of the hyperbolic space `U ⊕ U^∨`, and every such pair arises in this way.

For `X ∈ so(V)` the same statements hold with `p†` in place of `p*`, without the condition `p(0) ≠ 0`, and with `X₀ ⊕ (−X₀^∨)` in place of `T₀ ⊕ (T₀⁻¹)^∨`. In particular the generalised kernel `V_0` of `X` (the primary component for the irreducible polynomial `p(t) = t`) is nondegenerate, and `V` is its orthogonal sum with a subspace on which `X` is invertible. (Springer–Steinberg IV, 2.2 and 2.10, pp. E-87 and E-89.)

For orthogonality, `b(p(T)^k x, y) = b(x, p(T⁻¹)^k y)`, and `p(T⁻¹)` is `p*(T)` up to an invertible factor, so it is invertible on `V_(q)` when `q ≠ p*`.

*Needs:* §1.1; Mathlib `Module.End.maxGenEigenspace`, `Submodule.torsionBy`; Tau Ceti `LinearMap.IsAdjointPair.aeval`.

**Checks.**

- For `T = diag(t, t⁻¹)` on `H`, with `t² ≠ 1`, the two eigenlines are isotropic and dual to each other. A decomposition into orthogonal eigenspaces would be false here.
- For `T = −1`, `V = V_(X+1)`; for `T = 1`, `V = V_(X−1)`.
- On the plane `x² + y²` over `ℚ`, the rotation by `90°` has the single self-reciprocal factor `X² + 1`, and `V = V_(X²+1)`.

### 1.4 Determinants of commuting isometries

Let `T ∈ O(V)`, let `V₊` and `V₋` be the generalised eigenspaces of `T` for `1` and `−1`, and let `g ∈ O(V)_T`. Prove that

`det g = det(g | V₊) · det(g | V₋)`.

Deduce that `det T = (−1)^(dim V₋)`; that `dim V₋` is even for `T ∈ SO(V)`; and that `T ∈ SO(V)` if `−1` is not an eigenvalue of `T`. For `X ∈ so(V)` and `g ∈ O(V)_X` prove that `det g = det(g | V₀)`, where `V₀` is the generalised kernel of `X`, and that `dim V − dim V₀` is even.

By §1.1 one may pass to an algebraic closure. There `g` preserves the generalised eigenspaces of `T`, those for `μ` and `μ⁻¹` are dual when `μ² ≠ 1`, and `g` acts on the second by the inverse transpose of its action on the first. (For semisimple `T` over a finite field this computation is in De Franceschi–Liebeck–O'Brien, proof of Proposition 6.1.7(ii), p. 123; the general statement is proved by the argument just given.)

*Needs:* §1.1, §1.3; Mathlib `LinearMap.det_baseChange`, `Module.End.maxGenEigenspace`.

**Checks.**

- For `T = 1` the formula reads `det g = det g`. For `T = −1` in odd dimension, `det T = −1`.
- For the rotation `T` of §1.2 both `V₊` and `V₋` are zero, and `O(V)_T ⊆ SO(V)`.
- The formula fails for `g ∈ GL(V)` commuting with `T`: on `H` with `T = diag(t, t⁻¹)`, `t² ≠ 1`, take `g = diag(2, 1)`, which is not an isometry.

### Examples

- The isometry `T = diag(1, −1, −1)` of `⟨1⟩ ⊥ ⟨1⟩ ⊥ ⟨1⟩` has determinant one, `V₋` of dimension two, and `O(V)_T = O(1) × O(2)`.

### Dependencies

Layer 1 uses Mathlib's linear algebra and Tau Ceti's orthogonal group.

## Layer 2: semisimple classes

### 2.1 Forms over an extension field and their transfers

Let `E/K` be a finite field extension with a `K`-algebra involution `σ` (a `K`-algebra automorphism of `E` with `σ² = id`), possibly the identity, and `λ : E → K` a nonzero `K`-linear map with `λ ∘ σ = λ`. Let `M` be a finite-dimensional `E`-space. Prove the following.

- Such a `λ` exists.
- `h ↦ λ ∘ h` is a bijection from the nondegenerate hermitian forms on `M` for `σ` to the nondegenerate symmetric `K`-bilinear forms `β` on `M` with `β(ax, y) = β(x, σ(a)y)` for `a ∈ E`.
- The bijection is compatible with orthogonal sums. An `E`-linear bijection is an isometry for the hermitian forms if and only if it is one for the `K`-bilinear forms.
- An `E`-linear map is adjoint to another for `h` if and only if it is for `λ ∘ h`.
- Every other nonzero `λ′` with `λ′ ∘ σ = λ′` is `λ′(x) = λ(cx)` for a unique `c ∈ E^×`, and `σ(c) = c`. If `λ ∘ h = λ′ ∘ h′`, then `h = c h′`.

(Springer–Steinberg IV, 2.4–2.6, p. E-88.) For existence take `μ + μ ∘ σ` with `μ(1) = 1/2`; its value at `1` is `1`. For fixed `x` and `y` the map `a ↦ β(x, ay)` is `K`-linear on `E`, so it equals `a ↦ λ(a h(x, y))` for a unique `h(x, y) ∈ E`, because `(a, c) ↦ λ(ac)` is a perfect pairing on `E`. No separability is used, and the trace cannot replace `λ`: it vanishes when `E/K` is inseparable.

*Needs:* Mathlib `LinearMap.BilinForm`; Tau Ceti `TauCeti.SignedHermitianSpace`, `LinearMap.isFrobeniusFunctional_iff_ne_zero`, `TauCeti.SignedHermitianSpace.traceForm`, `TauCeti.signedHermitianAdjoint`.

**Checks.**

- For `E = K` and `λ = id` the bijection is the identity.
- For `ℂ/ℝ` with conjugation and `λ = ½ Tr`, the form `h(x, y) = x̄ y` corresponds to the plane `⟨1⟩ ⊥ ⟨1⟩`, and `−h` to `⟨−1⟩ ⊥ ⟨−1⟩`.
- For `ℂ/ℝ` with conjugation, `λ(z) = Im z` does not satisfy `λ ∘ σ = λ`; it makes `x̄ y` correspond to an alternating form.
- `λ = 0` is excluded: it gives the zero form.

### 2.2 Classification of semisimple isometries

For any monic irreducible `p` let `E_p = K[X]/(p)`. When `p = p*` has degree at least two, `E_p` carries the involution `σ` that sends the class of `X` to its inverse; it is not the identity. Fix a functional `λ_p` as in §2.1. Let `T ∈ O(V)` be semisimple. Its **invariants** are

- the quadratic spaces `V₊ = ker(T − 1)` and `V₋ = ker(T + 1)`, with the restrictions of `Q`;
- for each irreducible `p = p*` of degree at least two, the hermitian space `(V_(p), h_p)` over `E_p` that corresponds to `b` by §2.1, where the class of `X` acts by `T`;
- for each pair `{p, p*}` with `p ≠ p*` and `p(0) ≠ 0`, the nonnegative integer `r_p = dim V_(p) / deg p = r_(p*)`.

Prove the following.

- **Uniqueness.** `(V, Q, T) ≅ (V′, Q′, T′)`, both isometries semisimple, if and only if `V₊ ≅ V′₊`, `V₋ ≅ V′₋`, `h_p ≅ h′_p` for all `p = p*` of degree at least two, and `r_p = r′_p` for all other `p`.
- **Existence.** Every family of such data — nondegenerate quadratic spaces `V₊`, `V₋`, nondegenerate hermitian spaces `h_p` over `E_p` for `p = p*` of degree at least two, and nonnegative integers `r_p = r_(p*)` for pairs `{p, p*}` with `p ≠ p*` and `p(0) ≠ 0`, zero for almost all `p` — is the family of invariants of some `(V, Q, T)`, and `Q` is then isometric to the orthogonal sum of `V₊`, `V₋`, the forms `λ_p ∘ h_p` and `Σ r_p deg p` hyperbolic planes, the last sum over the pairs.
- The invariants of an orthogonal sum are the orthogonal sums of the hermitian and quadratic spaces and the sums of the integers.

(Springer–Steinberg IV, 2.7 and 2.14, pp. E-89 and E-91.) By §1.3 it suffices to treat one factor. If `p = p*`, an isomorphism is an `E_p`-linear bijection that preserves `b`, and §2.1 applies. If `p ≠ p*`, the last item of §1.3 applies.

*Needs:* §1.3, §2.1; Mathlib `AdjoinRoot`, `Module.End.IsSemisimple.minpoly_squarefree`.

**Checks.**

- Over `ℝ` with `λ_p = ½ Tr`, a semisimple isometry of the plane `⟨1⟩ ⊥ ⟨1⟩` with `p = X² + 1` has `h_p` positive definite of rank one. The isometry of `⟨−1⟩ ⊥ ⟨−1⟩` with the same matrix has `h_p` negative definite.
- Over an algebraically closed field only `V₊`, `V₋` and the `r_p` remain, all forms are determined by their dimensions, and two semisimple isometries of `V` are conjugate in `O(V)` if and only if they have the same characteristic polynomial.
- Let `V = ⟨1⟩ ⊥ ⟨1⟩` over `ℚ` and `T = 1`, `V′ = ⟨3⟩ ⊥ ⟨3⟩` and `T′ = 1`. The characteristic polynomials and discriminants agree, but the pairs are not isomorphic, since `3` is not a sum of two rational squares.
- On an anisotropic space every `r_p` is zero.

### 2.3 Centralizers of semisimple isometries

With the notation of §2.2 prove that restriction to the summands is an isomorphism of groups

`O(V)_T ≅ O(V₊) × O(V₋) × ∏_(p = p*, deg p ≥ 2) U(V_(p), h_p) × ∏_({p, p*}, p ≠ p*) GL_(E_p)(V_(p))`,

where `U(V_(p), h_p)` is the isometry group of `h_p`. The determinant of an element is the product of the determinants of its first two components. Prove the corresponding decomposition of `so(V)_T`, with `so(V₊)`, `so(V₋)`, the skew-adjoint endomorphisms of `h_p`, and `End_(E_p)(V_(p))`. With `m₊ = dim V₊`, `m₋ = dim V₋` and `r_p = dim_(E_p) V_(p)`, deduce

`dim_K so(V)_T = m₊(m₊ − 1)/2 + m₋(m₋ − 1)/2 + Σ_(p = p*, deg p ≥ 2) (deg p / 2) r_p² + Σ_({p, p*}, p ≠ p*) (deg p) r_p²`.

Deduce that the `O(V)`-class of a semisimple `T` splits if and only if `V ≠ 0` and `V₊ = V₋ = 0`. (Springer–Steinberg IV, 2.8, p. E-89, for `O(V)_T`; De Franceschi–Liebeck–O'Brien, Proposition 6.1.7(ii), p. 123, for the splitting criterion over a finite field of odd characteristic.)

The statements on `so(V)_T` and on splitting are corollaries of the description of `O(V)_T`. The decomposition of `so(V)_T` follows from §1.3 and §2.1 by the argument used for the group; when `T` is absolutely semisimple, `so(V)_T` becomes over an algebraic closure the Lie algebra of the centralizer of `T` (Humphreys, §1.10, Proposition, p. 18). The splitting criterion follows from §1.2 and §1.4: `O(V₊)` and `O(V₋)` contain elements of determinant `−1` when they are not trivial, and the other factors lie in `SO(V)`.

*Needs:* §1.2, §1.4, §2.1, §2.2; Tau Ceti `LinearMap.isometryGroup`, `TauCeti.SignedHermitianSpace.finrank_skewAdjointSubmodule`.

**Checks.**

- `T = 1` gives `O(V)` and `dim so(V) = n(n − 1)/2` (where `n = dim V`).
- For the rotation by `90°` of `⟨1⟩ ⊥ ⟨1⟩` over `ℝ` the group is `U(1)` and the dimension is `1`.
- For `T = diag(t, t⁻¹)` on `H`, `t² ≠ 1`, the group is `K^×` and the class splits.

### 2.4 Witt's theorems with a semisimple isometry

Let `T`, `T₁`, `T₂`, `T′` be semisimple isometries of nondegenerate quadratic spaces `U`, `V₁`, `V₂`, `V`. Prove the following.

- **Cancellation.** If `(U, T) ⊥ (V₁, T₁) ≅ (U, T) ⊥ (V₂, T₂)`, then `(V₁, T₁) ≅ (V₂, T₂)`.
- **Extension.** Let `W`, `W′ ⊆ V` be nondegenerate `T′`-stable subspaces and `f : W → W′` an isometry that commutes with `T′`. Then `f` is the restriction of an element of `O(V)_(T′)`.

By §2.2 cancellation reduces to Witt cancellation for quadratic forms over `K` and for hermitian forms over the fields `E_p`. Extension follows by cancelling `W ≅ W′` from `V = W ⊥ W^⊥ = W′ ⊥ W′^⊥`. (Scharlau, Chapter 7, Theorem 9.1, p. 265, Corollary 9.2, p. 268, Corollary 11.3, p. 277, and Example 11.6, p. 278, for cancellation; the extension statement is its corollary by the argument just given.)

*Needs:* §1.1, §2.2; Tau Ceti `TauCeti.equivalent_of_equivalent_prod`, `TauCeti.SignedHermitianSpace.equivalent_of_equivalent_prod`.

**Checks.**

- For `T = 1` these are Witt's cancellation theorem and Witt's extension theorem for nondegenerate subspaces.
- The extension need not lie in `SO(V)`: for `T′ = 1` and `W = W′ = V` take `f` a reflection.

### 2.5 Semisimple elements of the Lie algebra

Let `X ∈ so(V)` be semisimple. Prove that `V = ker X ⊥ im X` and that `dim im X` is even. Prove §§2.2–2.4 for semisimple elements of `so(V)`, with the following changes. There is one quadratic space, `V₀ = ker X`, instead of two. Writing `t` for the polynomial indeterminate, the polynomials `p = p†` other than `t` have even degree, and the involution of `E_p = K[t]/(p)` sends the class of `t` to its negative. The pairs are the `{p, p†}` with `p ≠ p†`, each carrying a nonnegative integer `r_p = r_(p†)`. The centralizer is

`O(V)_X ≅ O(V₀) × ∏_(p = p† ≠ t) U(V_(p), h_p) × ∏_({p, p†}, p ≠ p†) GL_(E_p)(V_(p))`,

and `dim_K so(V)_X = m₀(m₀ − 1)/2 + Σ_(p = p† ≠ t) (deg p / 2) r_p² + Σ_({p, p†}, p ≠ p†) (deg p) r_p²` with `m₀ = dim V₀`. The class of `X` splits if and only if `V ≠ 0` and `X` is invertible. (Springer–Steinberg IV, 2.10, p. E-89, for the classification and `O(V)_X`; the statements on `so(V)_X` and on splitting follow as in §2.3.)

*Needs:* §§1.2–1.4, §§2.1–2.4.

**Checks.**

- For `X = 0` the centralizer is `O(V)`.
- On `⟨1⟩ ⊥ ⟨1⟩` over `ℝ`, `X = [[0, −1], [1, 0]]` has `p = X² + 1` and centralizer `U(1)`; it is conjugate to `−X` by a reflection and by no rotation.
- Semisimplicity is needed for `V = ker X ⊥ im X`: a nonzero nilpotent `N ∈ so(V)` has `ker N ∩ im N ≠ 0`.

### 2.6 Commuting semisimple pairs

Let `T ∈ SO(V)` and `X ∈ so(V)` commute, both absolutely semisimple, and let `𝔠 = so(V)_(T, X)`. Put `n = dim V`. Prove the following.

- `dim_K 𝔠 ≥ ⌊n/2⌋`.
- `dim_K 𝔠 = ⌊n/2⌋` if and only if `𝔠` is commutative.
- If `𝔠` is commutative, every element of `𝔠` is absolutely semisimple, so `𝔠` contains no nonzero nilpotent endomorphism, and the only unipotent element of `O(V)` commuting with `T` and `X` is `1`.

These statements are a corollary of published theorems on the centralizer of one semisimple element. For `n ≤ 2` one has `𝔠 = so(V)`, of dimension `⌊n/2⌋`. Let `n ≥ 3`, and let `K̄` be an algebraic closure of `K`.

- *Reduction to one element.* For all but finitely many `s ∈ K̄` the element `T′ = T(1 − sX)(1 + sX)⁻¹` of `SO(V_K̄)` is defined and semisimple and has the same commutant as the pair `(T, X)`: on the joint eigenspace of `T` and `X` for `(μ, ν)` it acts by `μ(1 − sν)/(1 + sν)`, and for two different pairs these scalars agree for only finitely many `s`. The group `SO(V_K̄)` is connected and semisimple of rank `⌊n/2⌋`, and `𝔠 ⊗ K̄` is the Lie algebra of the centralizer `Z` of `T′` in it (Humphreys, §1.10, Proposition, p. 18). Over a `p`-adic field Waldspurger passes in the same way from `(T, X)` to `T exp(X)`, for `X` near `0` (Waldspurger 2010, §3.1, p. 1192).
- *The bound.* The centralizer of any element has dimension at least the rank (Steinberg, §1, p. 49; Humphreys, §1.6, Proposition, p. 16).
- *Equality.* For a semisimple element, equality holds if and only if the identity component `Z°` is a maximal torus, and if and only if `Z` consists of semisimple elements (Steinberg, 2.11, p. 53; Humphreys, §2.3, Proposition, p. 27). The Lie algebra of a torus is commutative and consists of semisimple elements. If `Z°` is not a torus, it contains a maximal torus and a root subgroup for some root `α` (Humphreys, §2.2, Theorem, p. 26), and its Lie algebra is not commutative, because `dα ≠ 0` in characteristic different from two (Jantzen §13.3, pp. 187–188).

The sources state the bound and the equality criterion for one element of a semisimple group over an algebraically closed field of any characteristic; the form for a pair over `K` is the corollary just derived.

A direct proof, which does not use algebraic groups, can proceed as follows. By §1.1 the first two statements may be checked over an algebraic closure `K̄`, and commutativity of `𝔠` is likewise equivalent to that of `𝔠 ⊗ K̄`. Decompose `V` into joint eigenspaces `V_(μ,ν)` of `T` and `X`. The form pairs `V_(μ,ν)` with `V_(μ⁻¹,−ν)`, so `𝔠` is a product of algebras `gl_d`, one for each pair of distinct dual eigenspaces of dimension `d`, and of `so_m` and `so_(m′)` for `m = dim V_(1,0)` and `m′ = dim V_(−1,0)`. By §1.4 applied to `T` and to `X | V₋`, both `dim V₋` and `dim V₋ − m′` are even, so `m′` is even. Now `d² ≥ d`, with equality if and only if `d ≤ 1`, and `m(m − 1)/2 ≥ ⌊m/2⌋`, with equality if and only if `m ≤ 2`; these are also the conditions for `gl_d` and `so_m` to be commutative. In the case of equality `𝔠` and `O(V)_(T, X)` act on lines, and on planes through `so_2` and `O_2`, whose elements are semisimple.

*Needs:* §1.1, §1.3, §1.4; Mathlib `Polynomial.Separable`, `Module.End.IsSemisimple`.

**Checks.**

- `T = 1` and `X = 0`: `𝔠 = so(V)`, of dimension `n(n − 1)/2`, which equals `⌊n/2⌋` exactly for `n ≤ 2`.
- `det T = 1` cannot be dropped: for `T = diag(1, −1)` on `⟨1⟩ ⊥ ⟨1⟩` and `X = 0` one has `𝔠 = 0`, while `⌊n/2⌋ = 1`.
- For a regular rotation in dimension three, `𝔠` is one-dimensional.
- The absence of nilpotent elements does not imply commutativity: `so_3` for a positive definite real form contains no nonzero nilpotent endomorphism.

### Examples

- Over `ℝ`, let `V` have signature `(2, 2)` and let `T ∈ O(V)` be semisimple with characteristic polynomial `(X² + 1)²`. The hermitian form `h_p` over `ℂ` has rank two and signature `(1, 1)`, so there is one `O(V)`-class. It splits, and `O(V)_T ≅ U(1, 1)`.
- Over a finite field with `q` elements every nondegenerate hermitian form is determined by its rank, so the classes of semisimple isometries `T` with given characteristic polynomial are separated by the discriminants of `V₊` and `V₋`.

### Dependencies

Layer 2 uses Layer 1, and Tau Ceti's Witt theorems for quadratic and hermitian forms.

## Layer 3: gradings and split tori

### 3.1 Isometry gradings

An **isometry grading** of `V` is a decomposition `V = ⨁_(i ∈ ℤ) V_i` with `b(V_i, V_j) = 0` whenever `i + j ≠ 0`. Prove the following.

- `V_0` is nondegenerate, and `V_i` and `V_(−i)` are totally isotropic and dual to each other for `i ≠ 0`. For `t ∈ K^×` the map `μ(t)` that acts on `V_i` by `t^i` lies in `SO(V)`, and `μ : K^× → SO(V)` is a homomorphism. The endomorphism that acts on `V_i` by `i` lies in `so(V)`.
- **Classification.** Two isometry gradings of `V` are conjugate under `O(V)` if and only if `dim V_i = dim V′_i` for all `i > 0`. A family `(d_i)_(i > 0)` of nonnegative integers, almost all zero, occurs if and only if `Σ_(i > 0) d_i` is at most the Witt index of `V`.
- The subgroup of `O(V)` that preserves the grading is `O(V_0) × ∏_(i > 0) GL(V_i)`, where `g ∈ GL(V_i)` acts on `V_(−i)` by the inverse of its adjoint. The determinant of an element is that of its component in `O(V_0)`.
- An `O(V)`-class of gradings is a single `SO(V)`-class, except when `V ≠ 0` and `V_0 = 0`; then it splits into two.

For the classification, choose bases of the `V_i` and `V′_i` for `i > 0` and the dual bases of `V_(−i)` and `V′_(−i)`. This gives an isometry between the sums of the nonzero degrees, and Witt cancellation gives `V_0 ≅ V′_0` (Scharlau, Chapter 1, §5, Corollary 5.8, p. 17). The remaining statements follow from this duality and §1.2.

*Needs:* §1.2; Mathlib `DirectSum.IsInternal`; Tau Ceti `TauCeti.equivalent_of_equivalent_prod`, `TauCeti.RegularFormClass.wittIndex`.

**Checks.**

- The grading with `V = V_0` is the only one on an anisotropic space.
- On `H`, spanned by isotropic lines `L` and `L′`, the gradings with `V_1 = L` and with `V_1 = L′` are conjugate under `O(V)` and not under `SO(V)`.
- The number `Σ_(i > 0) d_i` for a grading of `⟨1⟩ ⊥ ⟨1⟩ ⊥ ⟨−1⟩` over `ℝ` is at most one.

### 3.2 Hyperbolic frames and their tori

A **hyperbolic frame** of size `r` in `V` is a pair of families `(x_i)`, `(y_i)`, `1 ≤ i ≤ r`, with `b(x_i, x_j) = b(y_i, y_j) = 0` and `2b(x_i, y_j) = δ_ij`. Let `F` be a frame, `P_F` its span, and `S_F ⊆ SO(V)` the group of the maps that act by `t_i` on `x_i`, by `t_i⁻¹` on `y_i`, and trivially on `P_F^⊥`, for `(t_i) ∈ (K^×)^r`. Prove the following.

- `x_1, …, x_r, y_1, …, y_r` are linearly independent, `P_F ≅ rH`, and `V = P_F ⊥ P_F^⊥`. A frame of size `r` exists if and only if `r` is at most the Witt index of `V`. Every basis of a totally isotropic subspace is the first half of a frame. The first half of a frame of maximal size spans a maximal totally isotropic subspace, and then `P_F^⊥` is anisotropic.
- `S_F ≅ (K^×)^r`, and `S_F` is generated by the tori of the hyperbolic pairs `(x_i, y_i)`. An element of `O(V)` carries `S_F` to the group of the transported frame.
- If `K` has more than three elements, the centralizer of `S_F` in `O(V)` consists of the `g` that preserve each line `K x_i` and `K y_i`; it is `S_F × O(P_F^⊥)`.
- For `r` at most the Witt index of `V`, `O(V)` acts transitively on the frames of size `r`; `SO(V)` acts transitively on them unless `2r = dim V > 0`, in which case it has two orbits.
- For frames `F` and `F′` of the same size, `S_F` and `S_(F′)` are conjugate under `SO(V)`.

Transitivity of `O(V)` is Witt's extension theorem (Scharlau, Chapter 1, §4, Theorem 4.5, pp. 12–13, and §5, Theorem 5.3, p. 15, and Corollary 5.11, p. 17, for hyperbolic spaces, Witt extension and Witt decomposition). When `2r = dim V > 0`, exchanging `x_1` and `y_1` has determinant `−1` and does not change `S_F`, which gives the last statement. For a frame of maximal size, Bruhat–Tits 1987, §1.14, pp. 156–157, describes the torus and its centralizer as algebraic groups over an arbitrary field, by the equations `s x_i ∈ K x_i`, `s y_i ∈ K y_i`, with `s = 1` on `P_F^⊥` for the torus. The statement on `K`-points, with its condition on `K`, and the count of `SO(V)`-orbits are deduced here from the action on the lines and from Witt's theorem.

*Needs:* §1.2, §3.1; Tau Ceti `QuadraticMap.IsometryEquiv.exists_extension`, `TauCeti.QuadraticMap.hyperbolicPairTorus`, `TauCeti.RegularFormClass.wittDecomposition`, `TauCeti.hyperbolicTorusEquiv`.

**Checks.**

- The frames `(x, y)` and `(y, x)` of `H` are conjugate under `O(H)` and not under `SO(H)`, and they have the same group `S_F = SO(H)`.
- The hypothesis on `K` is needed: over the field with three elements and `V = H`, `S_F = {1, −1}` is centralized by all of `O(H)`, which exchanges the two isotropic lines.
- For `r = 0`, `S_F = 1` and its centralizer is `O(V)`.

### Examples

- In dimension `2r + 1` with Witt index `r`, `P_F^⊥` is a line, and for `K` with more than three elements the centralizer of `S_F` in `SO(V)` is `S_F`.

### Dependencies

Layer 3 uses §§1.1–1.2 and Tau Ceti's Witt theory of quadratic forms.

## Layer 4: the Cayley transform

### 4.1 The equivariant bijection

For an endomorphism `X` of `V` with `1 + X` invertible put `c(X) = (1 − X)(1 + X)⁻¹`; this is `TauCeti.cayleyCoord 1 X`. Prove the following.

- `1 + c(X) = 2(1 + X)⁻¹`, so `1 + c(X)` is invertible, and `c(c(X)) = X`.
- `c` restricts to mutually inverse bijections between `{X ∈ so(V) : 1 + X invertible}` and `{g ∈ O(V) : 1 + g invertible}`, and the second set is contained in `SO(V)`.
- `c(gXg⁻¹) = g c(X) g⁻¹` for `g ∈ GL(V)`. Hence `c` induces a bijection of `O(V)`-classes, and of `SO(V)`-classes, between the two sets.
- `X` and `c(X)` have the same commutant in `End(V)`. In particular `O(V)_X = O(V)_(c(X))` and `so(V)_X = so(V)_(c(X))`.
- `c(X)` is semisimple, or absolutely semisimple, if and only if `X` is. `c(X)` is unipotent if and only if `X` is nilpotent.

Skew-adjointness and orthogonality correspond by the identities already in Tau Ceti (Springer–Steinberg III, 3.14(b), p. E-64, and IV, 2.22, p. E-94, for the Cayley parametrization on orthogonal groups). `c(X)` has determinant one by §1.4, since `−1` is not an eigenvalue. Each of `X` and `c(X)` is a polynomial in the other, which gives the statements on commutants and on semisimplicity.

*Needs:* §1.1, §1.4; Tau Ceti `TauCeti.cayleyCoord`, `LinearMap.BilinForm.cayleyCoord_one_mem_skewAdjointLieSubalgebra_iff_isOrthogonal`, `LinearMap.BilinForm.isOrthogonal_cayleyCoord_one`.

**Checks.**

- `c(0) = 1`.
- On `H` with `X = diag(a, −a)`, `a² ≠ 1`, `c(X) = diag((1 − a)/(1 + a), (1 + a)/(1 − a))`.
- `−1 ∈ SO(V)` for `V` of even positive dimension is not in the image, although its determinant is one.
- In characteristic two `c(X) = 1` for every `X` with `1 + X` invertible; the invertibility of `2` is needed.

### 4.2 Realising centralizers in the group

Let `K` be infinite and `X ∈ so(V)`. Prove that there is `t ∈ K^×` with `1 + tX` invertible, and that `g = c(tX)` is then an element of `SO(V)` with the same commutant as `X`. Hence every centralizer `O(V)_X` with `X ∈ so(V)` is the centralizer of an element of `SO(V)`.

Only finitely many `t` make `1 + tX` singular.

*Needs:* §4.1.

**Checks.**

- For nilpotent `X` every `t` is allowed, and no hypothesis on `K` is needed.
- Over the field with three elements, `X = diag(1, −1) ∈ so(H)` has `1 + tX` singular for `t = 1` and for `t = −1`. The hypothesis on `K` is needed for the first statement.

### Examples

- On the plane `⟨1⟩ ⊥ ⟨1⟩` over `ℝ`, `X = [[0, −a], [a, 0]]` goes to the rotation with cosine `(1 − a²)/(1 + a²)` and sine `−2a/(1 + a²)`; every rotation except `−1` occurs.

### Dependencies

Layer 4 uses Layer 1.

## Layer 5: nilpotent and unipotent classes

### 5.1 Multiplicity spaces and their forms

Let `N ∈ so(V)` be nilpotent. For `i ≥ 1` put `W_i = ker N^i / (ker N^(i−1) + N(ker N^(i+1)))`, and let `m_i = dim W_i`. Prove the following.

- `m_i` is the number of parts equal to `i` in the Jordan partition of `N`.
- `(x, y) ↦ b(x, N^(i−1) y)` on `ker N^i` induces a nondegenerate bilinear form `b_i` on `W_i`. It is symmetric for `i` odd and alternating for `i` even. Hence `m_i` is even for `i` even.
- An isomorphism `(V, Q, N) ≅ (V′, Q′, N′)` induces isometries `W_i ≅ W′_i`. The construction is compatible with orthogonal sums and with extension of scalars.

For `i` odd let `q_i` be the quadratic form `q_i(x) = b(x, N^(i−1) x)` on `W_i`. (Springer–Steinberg IV, 2.11–2.14, pp. E-89–E-91; Jantzen §3.7, p. 28; Waldspurger 2001, I.6, pp. 20–21, with another sign.)

*Needs:* §1.1; Tau Ceti `Module.End.jordanPartition`, `Module.End.JordanChainBasis`.

**Checks.**

- For `N = 0`, `W_1 = V`, `q_1 = Q`, and all other `W_i` vanish.
- The partition `[2]` does not occur: a nilpotent element of `so(V)` with `dim V = 2` is zero.
- The factor `N^(i−1)` matters: for `N` with partition `[3]` in dimension three, `W_3 = V / NV`, and `b` does not descend to `W_3`, since `b(NV, V) ≠ 0`; `b(x, N² y)` does.

### 5.2 Classification of nilpotent elements

For `i ≥ 1` and a nondegenerate bilinear form `β` on `M`, symmetric for `i` odd and alternating for `i` even, let `J_i(β)` be the space `⨁_(0 ≤ a < i) N^a M`, a sum of `i` copies of `M`, with the operator `N` that shifts the copies and the form given by `b(N^a x, N^c y) = (−1)^a β(x, y)` if `a + c = i − 1` and `0` otherwise. Prove the following.

- `J_i(β)` is a nondegenerate quadratic space on which `N` is skew-adjoint and nilpotent. Its only multiplicity space is `W_i = M`, with form `β`. If `i` is even, its quadratic form is `(i m/2) H` with `m = dim M`. If `i` is odd, it is `((i − 1)m/2) H ⊥ (−1)^((i−1)/2) q`, where `q(x) = β(x, x)`.
- **Normal form.** `(V, Q, N) ≅ ⊥_i J_i(b_i)`.
- **Uniqueness.** `(V, Q, N) ≅ (V′, Q′, N′)` if and only if `m_i = m′_i` for all even `i` and `q_i ≅ q′_i` for all odd `i`.
- **Existence.** Let `m_i`, for `i ≥ 1`, be nonnegative integers, almost all zero, with `Σ i m_i = dim V` and `m_i` even for `i` even, and let `q_i`, for `i` odd, be nondegenerate quadratic forms of dimension `m_i`. They are the invariants of a nilpotent element of `so(V)` if and only if `Q` and `⊥_(i odd) (−1)^((i−1)/2) q_i` have isometric anisotropic parts.

(Springer–Steinberg IV, 2.13, 2.14 and 2.19, pp. E-90–E-93; Waldspurger 2001, I.6, pp. 20–21.)

A proof can proceed as follows. Let `i` be the largest block size, and lift `W_i` to a complement `M` of `ker N^(i−1)`. For `j = 1, …, i − 1` in turn, the form `β_j(x, y) = b(x, N^(i−1−j) y)` on `M` is made zero by replacing each `x ∈ M` by `x + N^j s(x)`, where `b_i(x, s(y)) = −½ β_j(x, y)`; this does not change the forms already treated. Then `⨁ N^a M ≅ J_i(b_i)` is nondegenerate, so it splits off, and induction applies. The form of `J_i(β)` for `i` odd is the sum of the dual pairs `N^a M`, `N^(i−1−a) M` with `a ≠ (i − 1)/2` and of the middle copy.

*Needs:* §1.1, §5.1; Tau Ceti `TauCeti.equivalent_of_equivalent_prod`, `LinearMap.BilinForm.IsAlt.exists_isometryEquiv_extend`, `TauCeti.RegularFormClass.anisotropicPart`.

**Checks.**

- `dim V = 3` and `N ≠ 0`: the partition is `[3]`, `q_3 = ⟨a⟩`, and `V ≅ H ⊥ ⟨−a⟩`. So `so(V)` has a nonzero nilpotent element exactly when `V` is isotropic. Without the sign one would find `H ⊥ ⟨a⟩`.
- Over an algebraically closed field the classes under `O(V)` correspond to the partitions of `dim V` in which every even part has even multiplicity.
- For `K = ℝ` and `V` of signature `(2, 2)`, the partition `[3, 1]` gives `q_3 = ⟨a⟩` and `q_1 = ⟨d⟩` with `⟨−a⟩ ⊥ ⟨d⟩ ≅ H`; the two solutions `a = d = ±1` are two classes. For signature `(3, 1)` there is one, `a = −1` and `d = 1`.

### 5.3 Determinants and the classes that split

Let `N ∈ so(V)` be nilpotent and `g ∈ O(V)_N`, and let `g_i` be the isometry of `W_i` induced by `g`. Prove that `g ↦ (g_i)_i` is a surjective homomorphism from `O(V)_N` to `∏_(i odd) O(W_i, q_i) × ∏_(i even) Sp(W_i, b_i)`, that every element of its kernel is unipotent, and that

`det g = ∏_(i odd) det g_i`.

Deduce that the `O(V)`-class of `N` splits if and only if `V ≠ 0` and all parts of the partition of `N` are even. In that case `V` is hyperbolic and `dim V` is divisible by four. (Springer–Steinberg IV, 2.25 and 2.27, pp. E-95–E-96; Jantzen §1.12, p. 13, and §3.13, pp. 34–35; Collingwood–McGovern, proof of Theorem 5.1.4, pp. 73–74.)

`V` has a filtration, stable under `O(V)_N`, whose graded pieces are `i` copies of `W_i` for each `i`; this gives the determinant as `∏ det(g_i)^i`, and symplectic maps have determinant one. Surjectivity follows from the normal form.

*Needs:* §1.2, §5.1, §5.2; Tau Ceti `TauCeti.BilinForm.IsIsometry.det_eq_one_of_isAlt`.

**Checks.**

- For `N = 0` the map is the identity of `O(V)`, and the class does not split.
- In dimension four, `[2, 2]` splits and `[3, 1]` does not.
- In dimension eight, `[4, 4]` and `[2, 2, 2, 2]` split, and `[3, 3, 1, 1]` and `[2, 2, 1, 1, 1, 1]` do not.

### 5.4 The dimension of the centralizer

Let `N ∈ so(V)` be nilpotent with partition `λ_1 ≥ λ_2 ≥ …` of `n = dim V` and dual partition `λ′`, and let `o` be the number of odd parts. Prove that

`dim_K so(V)_N = ½(Σ_j (λ′_j)² − o) = ½(n − o) + Σ_i (i − 1) λ_i`,

that `dim_K so(V)_N ≥ ⌊n/2⌋`, and that equality holds if and only if

- `n` is odd and the partition is `[n]`; or
- `n` is even and positive and the partition is `[n − 1, 1]`; or
- `n = 0`.

(Springer–Steinberg IV, 2.25 and 2.28, pp. E-95–E-96, for the dimension formula; Jantzen §3.2, (3)–(5), pp. 24–25, and §6.3, p. 64, for the bound and the equality cases when `n ≥ 3` and `K` is algebraically closed; Collingwood–McGovern, Theorem 6.1.3, p. 89.) By §1.1 the bound and the equality cases over `K` follow from those over an algebraic closure, and for `n ≤ 2` the only nilpotent element is `0`.

`so(V)_N` is the skew part of the commutant of `N` for the adjoint involution, and the normal form §5.2 computes it block by block. For the inequality, `o ≡ n mod 2`, so the difference of the two sides is `Σ_i (i − 1)λ_i − ⌊o/2⌋`. It is zero for one part (which must be odd by §5.1). For two parts it is `λ_2 − ⌊o/2⌋`; since `⌊o/2⌋ ≤ 1` and even parts have even multiplicity (§5.1), this vanishes if and only if `λ_2 = 1` and `o = 2` (so `λ_1` is also odd and `n` is even). For `r ≥ 3` parts it is at least `r(r − 1)/2 − ⌊r/2⌋ > 0`.

*Needs:* §5.1, §5.2; Tau Ceti `Module.End.finrank_centralizer_eq_sum_sq_conjugate_jordanPartition`.

**Checks.**

- `N = 0`: the formula gives `n(n − 1)/2`.
- `n = 4`: `[3, 1]` gives `2`, `[2, 2]` gives `4`, and `[1, 1, 1, 1]` gives `6`.
- `n = 2`: the only partition is `[1, 1]`, and it attains the bound `1`.

### 5.5 Regular nilpotent elements

A nilpotent `N ∈ so(V)` is **regular** if `dim_K so(V)_N = ⌊dim V / 2⌋`. Let `V_an` be the anisotropic part of `V` and `n = dim V`. Prove the following.

- For `n ≥ 1`, `N` is regular if and only if `N^(n−1) ≠ 0` when `n` is odd, and if and only if `N^(n−2) ≠ 0` when `n` is even.
- `so(V)` has a regular nilpotent element if and only if `dim V_an ≤ 2`.
- If `n` is odd and `dim V_an = 1`, or if `n ≤ 2`, the regular nilpotent elements form one `SO(V)`-class.
- Let `n = 2k + 2 ≥ 4` and `dim V_an ≤ 2`, and let `P` be the two-dimensional form with `V ≅ kH ⊥ P`. For `N` regular the square class `ν(N)` of `Q(N^k v)` does not depend on the vector `v` with `N^(2k) v ≠ 0`. It is represented by `P`. The map `N ↦ ν(N)` induces a bijection from the `SO(V)`-classes of regular nilpotent elements to the square classes of `K^×` represented by `P`; when `V` is a sum of hyperbolic planes these are all square classes.
- Let `n = 2k + 2 ≥ 4` and `dim V_an ≤ 2`, let `N` be regular, and let `V = D ⊥ U` with `D` a line killed by `N` and `U` stable under `N` with `N` regular on `U`. Such a decomposition exists, and `U ≅ kH ⊥ ⟨ν(N)⟩` for each of them. Moreover `ν(cN) = ν(N)` for `c ∈ K^×`.

(Waldspurger 2010, §7.1, p. 1211, for existence, the classification and the decomposition `V = D ⊥ U` over a `p`-adic field, with `Q(v) = ½ q(v, v)`; Jantzen §6.3, p. 64, for the partitions.) Over `K` the statements are a corollary of the classification in §5.2 (Springer–Steinberg IV, 2.13, 2.14 and 2.19, pp. E-90–E-93), as follows.

By §5.4 the partition is `[n]` or `[n − 1, 1]`. In the second case `q_(n−1) = ⟨a⟩`, `q_1 = ⟨d⟩`, `Q(N^k v) = (−1)^k b(v, N^(2k) v)` has the class of `(−1)^k a`, and §5.2 gives `P ≅ ⟨(−1)^k a⟩ ⊥ ⟨d⟩`. So `ν(N)` is represented by `P`, it determines `d`, and every class represented by `P` occurs. The classes do not split by §5.3, since `n − 1` is odd.

*Needs:* §§5.2–5.4; Tau Ceti `QuadraticMap.unitValueSet`, `TauCeti.RegularFormClass.wittDecomposition`.

**Checks.**

- Over `ℝ`: signature `(2, 2)` has two regular classes, signature `(3, 1)` has one, and signature `(4, 0)` has none.
- Over a finite field, `dim V_an ≤ 2` always holds and every nondegenerate `P` represents both square classes, so there are two regular classes for every `V` of even dimension at least four.
- For `n = 2` the only nilpotent element is `0`. It is regular, and there is one class although `P = V` may represent several square classes; the hypothesis `n ≥ 4` is needed.
- Over an algebraically closed field there is one regular class for every `V`.

### 5.6 Unipotent classes

Prove that `u ↦ c(u)` is an `O(V)`-equivariant bijection from the unipotent elements of `O(V)` to the nilpotent elements of `so(V)`, that all unipotent elements of `O(V)` lie in `SO(V)`, and that `u − 1` and `c(u)` have the same Jordan partition. Deduce the classification of the unipotent classes of `O(V)` and `SO(V)` from §5.2 and §5.3, and the dimension of `so(V)_u` from §5.4.

`1 + u = 2 + (u − 1)` is invertible, and `c(u)` is `−(u − 1)` times an invertible polynomial in `u`. (Springer–Steinberg IV, 2.22, p. E-94, for the passage from unipotent to nilpotent elements via the Cayley transform.)

*Needs:* §4.1, §§5.2–5.4.

**Checks.**

- `u = 1` corresponds to `N = 0`.
- For `dim V = 3` and `V` isotropic, the unipotent elements other than `1` have partition `[3]` and form one `SO(V)`-class; `(u − 1)² ≠ 0`.
- In characteristic two the statement fails: a reflection of a plane is unipotent and `1 + u` is not invertible.

### Examples

- `dim V = 5`, `V ≅ 2H ⊥ ⟨1⟩`. The possible partitions are `[5]`, `[3, 1, 1]`, `[2, 2, 1]` and `[1⁵]`. The class with partition `[2, 2, 1]` is unique. The classes with partition `[3, 1, 1]` correspond to the pairs `(q_3, q_1)` of dimensions one and two with `−q_3 ⊥ q_1 ≅ H ⊥ ⟨1⟩`; by Witt cancellation they correspond to the square classes of `K^×`, by `q_3 = ⟨−a⟩` and `q_1` the form with `⟨a⟩ ⊥ q_1 ≅ H ⊥ ⟨1⟩`. Every `a` occurs because `H ⊥ ⟨1⟩` represents everything.

### Dependencies

Layer 5 uses Layer 1, and §5.6 uses Layer 4.

## Worked examples

- **Dimension three.** Let `V ≅ H ⊥ ⟨a⟩`. The nilpotent elements of `so(V)` are `0` and one regular class. If `V` is anisotropic, `0` is the only one. An element `T ≠ 1` of `SO(V)` has `V₊` a line if it is semisimple; its class is determined by `V₊` together with a hermitian line over `E_p` for a quadratic `p = p*`, a pair `{p, p*}` of degree-one factors (`r_p = 1`), or a plane `V₋`.
- **Dimension four over `ℝ`, signature `(2, 2)`.** The nilpotent `O(V)`-classes are `[1⁴]`; `[2, 2]`; and two with partition `[3, 1]`. Under `SO(V)` the class `[2, 2]` splits, so there are five classes. In signature `(3, 1)` there are two, `[1⁴]` and `[3, 1]`, since the partition `[2, 2]` needs a hyperbolic space.
- **From the Lie algebra to the group.** For `V ≅ H ⊥ ⟨a⟩` over an infinite field and `X ∈ so(V)` semisimple and nonzero, `𝔠 = so(V)_X` is one-dimensional, §2.6 holds with equality for `T = 1`, and §4.2 gives `g ∈ SO(V)` with `O(V)_g = O(V)_X`.

## Downstream consumers

- TwistedAutomorphicDescents §0.3 compares Bessel data with rational nilpotent orbits of orthogonal groups. §§1.1, 5.1–5.5 (§1.1 for scalar extension) give the rational nilpotent orbits of `so(V)`, their multiplicity-space forms, and their two `SO`-labels in the very even case.
- EndoscopicTransferAndUnitaryTraceComparison §1.14 describes the rational classes in a stable class for general groups in characteristic zero. §2.2 and §5.2 make the rational classification explicit for orthogonal groups and extend it to every field in which `2` is invertible.

## Scope and ownership

This roadmap owns the classification of semisimple and unipotent isometries and of semisimple and nilpotent skew-adjoint endomorphisms of a nondegenerate quadratic space over a field of characteristic different from two, together with their centralizers in `O(V)`, `SO(V)` and `so(V)`.

It does not treat general elements outside the semisimple and unipotent or nilpotent classes, fields of characteristic two, symplectic or unitary groups, spin groups, Galois cohomology of orthogonal groups, orbits over rings, or the topology and measures of orbits.

- QuadraticFormInvariants owns the invariants of quadratic forms and their classification over special fields; it is used only through Tau Ceti.
- GeometryOfNumbersAndQuadraticArithmetic §2.9 owns signed hermitian forms, their adjoints and twists, and the transfer along a finite extension and its effect on Witt groups over local fields. §2.1 here is the statement that a form with compatible operators is a transfer.
- ReductiveGroups §7.5 owns centralizers of semisimple elements as algebraic groups, and §9B.6 the group schemes `O` and `SO`. Here centralizers are groups of points and subspaces of `so(V)`.
- LieHighestWeightPartII §§2.1–2.4 owns `sl₂`-triples of classical Lie algebras over an algebraically closed field of characteristic zero, their partitions and the very even classes, and NilpotentOrbits the orbits as varieties with their closure order. Here there are no triples, and `K` is arbitrary.
- EndoscopicTransferAndUnitaryTraceComparison §§1.3 and 1.14 owns stable conjugacy, and §1.17 the unitary Lie algebras.
- SelfDualAutomorphicRepresentationsWithPrescribedRamification §1.1 owns the twisted centralizers in `GL_(2n)`.

## Exact supplier contracts

### From Mathlib

- `QuadraticMap`, `QuadraticMap.Nondegenerate`, `QuadraticMap.associated`, `QuadraticMap.polarBilin`, `QuadraticMap.IsometryEquiv`, `QuadraticForm.baseChange`: quadratic forms, their bilinear forms, isometries and extension of scalars.
- `skewAdjointLieSubalgebra`: the Lie algebra of skew-adjoint endomorphisms of a bilinear form.
- `Module.End.IsSemisimple`, `Module.End.IsSemisimple.minpoly_squarefree`, `Module.End.maxGenEigenspace`, `Polynomial.Separable`, `AdjoinRoot`, `DirectSum.IsInternal`, `Submodule.torsionBy`, `LinearMap.det_baseChange`: the linear algebra of one endomorphism.

### From Tau Ceti

- `TauCeti.QuadraticMap.orthogonalGroup`, `TauCeti.QuadraticMap.specialOrthogonalGroup`, `TauCeti.QuadraticMap.reflection`, `TauCeti.QuadraticMap.det_reflection`, `TauCeti.QuadraticMap.orthogonalGroup.restrict`, `QuadraticMap.IsometryEquiv.skewAdjointLieSubalgebraCongr`: the groups, reflections with their determinant, restriction to stable subspaces, and transport of `so(V)`.
- `TauCeti.equivalent_of_equivalent_prod`, `QuadraticMap.IsometryEquiv.exists_extension`, `TauCeti.RegularFormClass.wittDecomposition`, `TauCeti.RegularFormClass.wittIndex`, `TauCeti.RegularFormClass.anisotropicPart`, `QuadraticMap.unitValueSet`: Witt's theorems and the basic invariants, with `2` invertible.
- `TauCeti.QuadraticMap.hyperbolicPairTorus`, `TauCeti.hyperbolicTorusEquiv`: the torus of a hyperbolic pair, normalised by polar form `1`, and `SO(H) ≅ K^×`.
- `TauCeti.SignedHermitianSpace`, `TauCeti.signedHermitianAdjoint`, `TauCeti.SignedHermitianSpace.traceForm`, `TauCeti.SignedHermitianSpace.finrank_skewAdjointSubmodule`, `LinearMap.isometryGroup`, `TauCeti.SignedHermitianSpace.equivalent_of_equivalent_prod`: hermitian spaces over a field with involution. The cancellation theorem assumes that the involution is not the identity, which is the case for every `E_p` used here.
- `LinearMap.isFrobeniusFunctional_iff_ne_zero`: a nonzero functional on a finite field extension defines a perfect pairing.
- `LinearMap.BilinForm.IsAlt.exists_isometryEquiv_extend`, `TauCeti.BilinForm.IsIsometry.det_eq_one_of_isAlt`: Witt's extension theorem for alternating forms (for the zero subspace, nondegenerate alternating forms of the same dimension are isometric) and determinant one for symplectic maps.
- `LinearMap.IsAdjointPair.aeval`: polynomials in adjoint endomorphisms are adjoint.
- `Module.End.jordanPartition`, `Module.End.JordanChainBasis`, `Module.End.finrank_centralizer_eq_sum_sq_conjugate_jordanPartition`: the partition of a nilpotent endomorphism and the dimension of its commutant.
- `TauCeti.cayleyCoord`, `LinearMap.BilinForm.cayleyCoord_one_mem_skewAdjointLieSubalgebra_iff_isOrthogonal`, `LinearMap.BilinForm.isOrthogonal_cayleyCoord_one`: the Cayley transform and its effect on bilinear forms.

## Provenance

This section is secondary; the targets above are specified by their mathematics. Lean proofs of parts of Layers 1–5, most of them under stronger hypotheses, exist in the public repository [GSpinGGP](https://github.com/SamPease/GSpinGGP) (Apache 2.0). It is cited as an existing implementation that may be reused, not as the source of the mathematics: the sources of the statements are the publications cited in each section. Paths are relative to `GSpinGGP/` in that repository.

| Targets | Files | Hypotheses there |
| --- | --- | --- |
| 1.4 | `Foundations/IsometryDet.lean` | semisimple, characteristic zero |
| 2.4 (cancellation) | `Foundations/EquivWittCancel.lean` | characteristic zero |
| 2.5 (`V = ker X ⊥ im X`) | `Foundations/SkewSemisimple.lean` | parity in characteristic zero |
| 2.6 | `GGP/JointRank.lean`, `GGP/JointRankDescent.lean` | characteristic zero |
| 3.1, 3.2 | `Foundations/IsometryGrading.lean`, `Foundations/HypFrame.lean` | mostly as here |
| 4.1, 4.2 | `Foundations/CayleyTransform.lean` | as here; 4.2 for infinite fields |
| 5.1, 5.2 (one block) | `Foundations/SingleBlock.lean`, `GGP/RegularOrbitClass.lean` | as here |
| 5.4 (bound, equality) | `Foundations/SoCentralizerRank.lean`, `GGP/SoRegularNilpotent.lean` | algebraically closed, characteristic zero |
| 5.5 | `GGP/RegularOrbitClass.lean`, `GGP/RegularNilpotentConverse.lean` | even dimension over local fields |

## References

- T. A. Springer and R. Steinberg, *Conjugacy classes*, in A. Borel et al., *Seminar on Algebraic Groups and Related Finite Groups*, Lecture Notes in Mathematics 131, Springer, 1970, Part E, pp. 167–266 (E-1–E-100). Chapter IV, §2 treats unitary, orthogonal and symplectic groups over a field; it assumes characteristic different from two in the orthogonal case. Items are cited by number, pages as E-n.
- R. Steinberg, *Regular elements of semisimple algebraic groups*, Publications Mathématiques de l'IHÉS 25 (1965), 49–80. The base field is algebraically closed, of any characteristic.
- J. E. Humphreys, *Conjugacy Classes in Semisimple Algebraic Groups*, Mathematical Surveys and Monographs 43, American Mathematical Society, 1995. The base field is algebraically closed, of any characteristic.
- J. C. Jantzen, *Nilpotent orbits in representation theory*, in *Lie Theory: Lie Algebras and Representations* (eds. J.-P. Anker and B. Ørsted), Progress in Mathematics 228, Birkhäuser, 2004, pp. 1–211. §§1–3, 6 and 13 assume an algebraically closed field; for the orthogonal groups the characteristic is different from two.
- D. H. Collingwood and W. M. McGovern, *Nilpotent Orbits in Semisimple Lie Algebras*, Van Nostrand Reinhold, 1993. §5.1 is over `ℂ`; §9.3 treats the real classical algebras.
- J.-L. Waldspurger, *Intégrales orbitales nilpotentes et endoscopie pour les groupes classiques non ramifiés*, Astérisque 269, Société Mathématique de France, 2001. Cited as Waldspurger 2001.
- J.-L. Waldspurger, *Une formule intégrale reliée à la conjecture locale de Gross–Prasad*, Compositio Mathematica 146 (2010), 1180–1290. Cited as Waldspurger 2010.
- W. Scharlau, *Quadratic and Hermitian Forms*, Grundlehren der mathematischen Wissenschaften 270, Springer, 1985. Chapter 1, §§4–5 treat hyperbolic spaces and Witt's theorems; Chapter 7, Theorem 9.1 (p. 265), Corollary 9.2 (p. 268), Corollary 11.3 (p. 277) and Example 11.6 (p. 278) treat Witt cancellation for hermitian forms and quadratic spaces with an isometry.
- F. Bruhat and J. Tits, *Schémas en groupes et immeubles des groupes classiques sur un corps local. II: groupes unitaires*, Bulletin de la Société Mathématique de France 115 (1987), 141–195. Cited as Bruhat–Tits 1987; §§1.1–1.14 are over an arbitrary field.
- G. De Franceschi, M. W. Liebeck and E. A. O'Brien, *Conjugacy in Finite Classical Groups*, Springer Monographs in Mathematics, Springer, 2025. Items and pages are those of [arXiv:2401.07557v2](https://arxiv.org/abs/2401.07557v2).
