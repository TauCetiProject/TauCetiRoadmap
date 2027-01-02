# Roadmap: products of subspaces in field extensions

**Summary.** Let `L/K` be any field extension. Choose nonzero finite-dimensional
`K`-subspaces `A` and `B` of `L`. How small can the span `AB` of their products
be? The answer depends on the field `H` of scalars `x ∈ L` with `xAB ⊆ AB`.
The linear Kneser inequality gives

    dim AB + [H : K] ≥ dim A + dim B.

In prime degree `d` this gives `dim AB ≥ min(d, dim A + dim B − 1)`.
In degree six, subspaces of dimensions four and two can have a product of
dimension four. A quadratic intermediate field accounts for the difference.

There is a further bound when `A` contains `1` and generates `L` over `K`.
Unless `AB = L`, multiplication by `A` increases the dimension of `B` by at
least `⌈dim A / 2⌉`.

Mathlib's submodule operations supply products and quotients. Its field
theory supplies intermediate fields and their degrees. Tau Ceti's theory
of orders gives the algebra of scalars preserving a subspace, and its
linear algebra gives a criterion for a unit to stabilize that subspace.

Layer 1 identifies the stabilizer field. Layer 2 proves the linear Kneser
inequality. Layer 3 derives the prime-degree and generating-factor bounds.

## Conventions

Let `L/K` be an extension of commutative fields. Throughout, `A` and `B`
are nonzero finite-dimensional `K`-subspaces of `L`. Write `AB` for the
`K`-span of the products `ab` and `aB` for the image of `B` under
multiplication by `a`. Identify an intermediate field with its underlying
`K`-subspace. Unmarked dimensions are over `K`. Use `d = [L : K]` only
when the extension is finite.

Use `Submodule K L`, `IntermediateField K L` and `Module.finrank`.
Write `C / D` for the submodule of scalars carrying `D` into `C`, and
`C ⧸ D` for a quotient vector space when `D ⊆ C`.
[Suggested.lean](Suggested.lean) gives signatures for the three main
bounds. The Kneser inequality is additive in Lean. In the prime-degree
bound both dimensions are positive, so subtracting one is exact.

## Layer 1: product spaces and fields of scalars

### 1.1 Multiplication and change of scalars

Prove that `AB` is nonzero and finite-dimensional. For `a ≠ 0`, prove
`dim aA = dim A` and use `(aA)B = a(AB)` to transport products under
rescaling. Deduce `max(dim A, dim B) ≤ dim AB` by taking a nonzero
element of each factor in turn.

For an intermediate field `H`, identify `HA` with the restriction to `K`
of the `H`-span of `A` in `L`. For `[H : K]` finite, deduce

    dim HA = [H : K] dim_H span_H(A).

*Needs:* Mathlib submodule products, finite generation, linear images,
restriction of scalars and the tower law. Tau Ceti products of submodules.

*Check:* For `x, y ≠ 0`, the product of the lines `Kx` and `Ky` is `K(xy)`.

### 1.2 The stabilizer field

For a finite-dimensional subspace `C`, identify the underlying submodule
of its left order with `C / C`. For `x ≠ 0`, the inclusion `xC ⊆ C`
forces equality, so `x⁻¹` also preserves `C`. Bundle the left order as
an intermediate field `H(C)` and prove

    x ∈ H(C)  ↔  ∀ c ∈ C, xc ∈ C.

Show that `H(C)` is the largest intermediate field `H` with `HC = C`,
that `H(aC) = H(C)` for `a ≠ 0` and that `H(C) = L` exactly when
`C = 0` or `C = L`.

For `C ≠ 0`, multiplication by a fixed nonzero `c ∈ C` embeds `H(C)`
linearly into `C`. Deduce that `[H(C) : K]` is finite and divides
`dim C`. When `L/K` is finite it also divides `d`.

*Needs:* §1.1, Mathlib submodule quotients and intermediate fields.
Tau Ceti left orders and stabilizers of finite-dimensional subspaces.

*Check:* `H(0) = L`, even in infinite degree. For every intermediate
field `F` finite over `K`, the stabilizer of its underlying subspace is `F`.

## Layer 2: the linear Kneser theorem

### 2.1 A transform with a distinguished vector

Fix `0 ≠ a ∈ A` and a finite-dimensional subspace `C` containing `AB`.
Prove that some intermediate field `H` finite over `K` satisfies

    dim A + dim B ≤ dim C + [H : K],    H · (aB) ⊆ C.

Induct on `dim A` using the transform of [HLX, Lemma 2.1]. If
`(x/a)B ⊆ B` for every `x ∈ A`, take `H = H(B)`. The dimension bound
follows from `a⁻¹A ⊆ H` and `aB ⊆ C`.

Otherwise choose `x ∈ A` and `y ∈ B` with `(x/a)y ∉ B`. Then `y ≠ 0`.
Put `u = y/a`, `A′ = A ∩ u⁻¹B` and `B′ = uA + B`. Prove `a ∈ A′`,
`x ∉ A′` and `A′B′ ⊆ AB`. Since `uA′ = uA ∩ B`, the dimension formula
for a sum gives `dim A′ + dim B′ = dim A + dim B`. Apply the induction
hypothesis to `A′, B′` with the same `a, C` and use `B ⊆ B′`.

*Needs:* §§1.1–1.2, Mathlib dimensions of sums and intersections.

### 2.2 One field for the whole product

Put `C = AB`. Prove the linear Kneser inequality for every extension `L/K`.

    dim A + dim B ≤ dim C + [H(C) : K].

[HLX, Theorem 2.4] and [EKL, Theorem 3.1] assume that every element of
`L` algebraic over `K` is separable over `K`. [BSZ, Theorem 3] removes
this hypothesis.

**The covering argument.** Suppose `K` is infinite and `L/K` is finite
separable. For each intermediate field `H` with
`dim A + dim B ≤ dim C + [H : K]`, form the subspace of all `a ∈ A`
with `H · (aB) ⊆ C`. By §2.1 these subspaces cover `A`. The primitive
element theorem gives only finitely many intermediate fields. Over an
infinite field one member of this finite cover must be all of `A`.
Its field satisfies `HC = C`, hence `H ⊆ H(C)`.

**The general argument.** Prove the following form of [BSZ, Theorem 3].
Fix a nonzero finite-dimensional subspace `S`. If any nonzero
finite-dimensional `T` satisfies

    dim ST + 1 < dim S + dim T,

then a single intermediate field `F` strictly containing `K` stabilizes
`ST` for every such `T`. Call this inequality small growth. It implies
`dim S ≥ 2`. Rescale `S` to contain `1` and put `M = K(S)`.

First prove the assertion for `T ⊆ M`. If `H(S) ≠ K`, take `F = H(S)`.
If all products with small growth fill `M`, take `F = M`. In the
remaining case `H(S) = K` and some product with small growth is proper.

**Saturation and duality [BSZ, §2].** For a subspace `X ⊆ M` define
its saturation `sat(X) = (XS) / S` and, when the quotient is
finite-dimensional, its boundary `∂X = dim (XS ⧸ X)`. Prove
`X ⊆ sat(X)`, `sat(X)S = XS` and `∂sat(X) ≤ ∂X`. For spaces of
finite boundary prove

    ∂(X + Y) + ∂(X ∩ Y) ≤ ∂X + ∂Y.

For each nonzero `K`-linear functional `ℓ : M → K`, write `X★` for
the orthogonal complement of `XS` under the nondegenerate pairing
`(x,y) ↦ ℓ(xy)`. Prove the duality statements for every such `ℓ`.
The dual can vary with `ℓ`, while saturation and boundary depend only
on `X` and `S`. Prove `∂X★ ≤ ∂X` for finite boundary and
`X★★ = sat(X)` for finite-dimensional `X`.

Work with the family of saturated finite-dimensional spaces
`X = sat(X)` and their duals. These duals have finite codimension
even when `M/K` has infinite degree. Prove closure under intersections
and `(X + Y)★★`, and show that duality is involutive and preserves
both boundary and stabilizing scalars on this family.

Show that every nonzero proper member has positive boundary. For
finite-dimensional `X`, a zero boundary gives `XS = X`, hence
`S ⊆ H(X)`. Since `K(S) = M`, this forces `X = 0` or `X = M`.
Use duality for the infinite-dimensional members.

Prove the properness criterion of [BSZ, Lemma 12]. If `X` is
finite-dimensional, `∂X < dim S`, `0 ≠ x ∈ X ∩ Y` and `X` embeds
linearly in `Y★`, then `(X + Y)★★ ≠ M`. Indeed, pairing with `XS`
maps `Y★` into the linear dual of `XS ⧸ xS`, of dimension less than
`dim X`. The kernel `(X + Y)★` is therefore nonzero.

**Kernels [BSZ, §3].** List in increasing order the positive boundary
values `λᵢ < dim S − 1` attained by saturated finite-dimensional
subspaces of `M` and their duals. An `i`-kernel is a member of this
family of least dimension among those with boundary `λᵢ`. Every
infinite-dimensional member has a finite-dimensional dual with the
same boundary. Thus the saturated finite-dimensional spaces alone
determine the boundary values and kernels, independently of `ℓ`.

For each `i`, rescale an `i`-kernel to obtain `Fᵢ` containing `1`.
Prove that the `Fᵢ` are intermediate fields strictly containing `K`,
nested in decreasing order as the boundary increases, and that `Fᵢ`
stabilizes every member of the family with boundary `λᵢ`
[BSZ, Theorem 15].

For a member `X` with boundary `λ₁`, take `0 ≠ x ∈ X` and intersect
`X` with `xF₁`. The properness criterion and submodularity force the
intersection to have boundary `λ₁`. Minimality gives `xF₁ ⊆ X`.
For each successive kernel prove containment in its predecessor,
the field property, then stabilization [BSZ, Propositions 20–22].

For the field property [BSZ, Proposition 21], fix `0 ≠ x ∈ Fᵢ`.
By saturation it suffices to show `xFᵢS ⊆ FᵢS`. If this fails, take
`y ∈ xFᵢS ∖ FᵢS` and choose a new functional `ℓ` vanishing on `FᵢS`
with `ℓ(y) = 1`. For this choice `1 ∈ Fᵢ★` and `x ∉ Fᵢ★`.

Put `Z = (Fᵢ + Fᵢ★)★★`. The properness criterion gives `Z ≠ M`,
so `0 ≠ Z★ ⊆ Fᵢ`. Since each earlier `Fⱼ` strictly contains `Fᵢ`,
minimality gives `∂Z = ∂Z★ ≥ λᵢ`. Submodularity now forces
`∂(Fᵢ ∩ Fᵢ★) ≤ λᵢ`, impossible for a nonzero member of the family
strictly contained in `Fᵢ`.

If `ST ≠ M` has small growth, `sat(T)` is nonzero and proper.
Thus `0 < ∂sat(T) ≤ ∂T < dim S − 1`. The smallest kernel stabilizes
`sat(T)` and therefore `ST`.

**Return to the ambient field [BSZ, §4].** For `T ⊆ L` and `0 ≠ t ∈ T`,
let `Tₜ = t⁻¹(T ∩ tM)`. A complement of `T ∩ tM` in `T` lies in `ST`
and meets `t(STₜ)` trivially. Thus `dim STₜ − dim Tₜ ≤ dim ST − dim T`.
Small growth passes to every `Tₜ` in `M`. The same field `F` stabilizes
all the spaces `t(STₜ)`, which together span `ST`.

Finally change the base to `E = H(C)`. The `E`-spans `EA, EB` have
product `C`, and no field strictly larger than `E` stabilizes `C`.
The result just proved gives

    dim_E EA + dim_E EB ≤ dim_E C + 1.

Multiply by `[E : K]` and use `A ⊆ EA` and `B ⊆ EB` to conclude.

*Needs:* §§1.1–1.2, §2.1, Mathlib primitive elements, finite covers by
subspaces, quotient spaces, bilinear forms and orthogonal complements.

*Check:* For `A = B = F` with `F` finite over `K`, both sides equal
`2[F : K]`. This includes the purely inseparable tower
`𝔽₂(t⁴) ⊊ 𝔽₂(t²) ⊊ 𝔽₂(t)` with `F` the middle field.

*Check:* In `K(t)` take `A = B = span{1, t}`. Then `C = span{1, t, t²}`.
A stabilizing scalar belongs to `C` and takes `t²` into `C`, so it is
constant. The inequality is sharp with `H(C) = K`.

## Layer 3: dimension bounds

### 3.1 Rounding over the stabilizer

Put `m = dim A`, `b = dim B`, `C = AB`, `H = H(C)` and `h = [H : K]`.
Since `(HA)(HB) = HC = C`, apply §2.2 to `HA, HB`. Their dimensions
are multiples of `h`, at least `m` and `b` respectively. Round up as
in [EKL, proof of Theorem 1.1, §3] to obtain

    dim C ≥ h (⌈m/h⌉ + ⌈b/h⌉ − 1).

Deduce the lower bound given by the minimum of the right-hand side
over the degrees of all intermediate fields finite over `K` [EKL, §1].
Take the least attained value in `ℕ`. The set is nonempty since `K`
gives degree one, even when the set of degrees is infinite.

When `L/K` is finite, allowing all positive divisors of `d` gives a
lower bound even if some divisors do not occur as degrees. For prime
`d` the choices `1` and `d` give

    dim C ≥ min(d, m + b − 1).

*Needs:* §§1.1–1.2, §2.2, Mathlib ceiling division, least natural numbers,
divisors and finite minima.

### 3.2 A factor that generates the extension

In the notation of §3.1 suppose `1 ∈ A`, `K(A) = L` and `C ≠ L`.
Then `H` is proper by §1.2. An `H`-line containing `1` is `H` itself,
so `dim_H HA = 1` would put all the generators in `H`. Use
`dim_H HA ≥ 2` in the rounding argument to obtain

    dim C ≥ h (max(2, ⌈m/h⌉) + ⌈b/h⌉ − 1).

The gain over `b` is at least `h` since `dim HA ≥ 2h`, and at least
`m − h` since `dim HA ≥ m`. Adding the two estimates gives

    dim C ≥ b + ⌈m/2⌉.

For finite `L/K`, properness of `H` gives `h < d`. Include the case
`C = L` by taking the minimum of `d` and the first displayed expression
over all positive proper divisors `h` of `d`. This recovers [H, Lemma 4]
when `K = ℚ`.

*Needs:* §§1.1–1.2, §2.2, §3.1, Mathlib intermediate field adjunction.

*Check:* Take `K = 𝔽₂`, `F = 𝔽₄`, `L = 𝔽₆₄` and a generator `α`
of `L/K`. Put `A = F + Fα` and `B = F`. Then `AB = A` and the three
dimensions are `4, 2, 4`. The divisor `2` gives the sharp bound `4`.
Using only the divisor `1` would give `5`.

## Scope and ownership

The targets concern products of linear subspaces in a field extension.
*Fourier-analytic additive combinatorics* treats sums of sets in additive
groups. The transcendence degree estimates in [H] use §3.2 over the
rationals. The product bounds require no hypothesis on exponentials.

## Exact supplier contracts

### From Mathlib

- `Submodule.span_mul_span`, `Submodule.mul_le`,
  `Submodule.mem_div_iff_forall_mul_mem` and `Submodule.le_div_iff_mul_le`
  in `Mathlib.Algebra.Algebra.Operations` supply products and quotients.
  Use `Submodule.FG.mul` for finite generation of the product.
- `Submodule.restrictScalars`, `Module.finrank_mul_finrank` and
  `Submodule.finrank_sup_add_finrank_inf_eq` give the dimension formulas.
  Use `Submodule.submoduleOf` for the inclusion in the boundary quotient
  and `LinearMap.BilinForm.orthogonal` for the pairing in §2.2.
- `Subalgebra.toIntermediateField` bundles the stabilizer once inverse
  closure is proved. `IntermediateField.adjoin` expresses generation.
- For the covering argument, `Field.exists_primitive_element` and
  `Field.finite_intermediateField_of_exists_primitive_element` give
  finiteness of the set of intermediate fields. Apply
  `Subspace.exists_eq_top_of_iUnion_eq_univ` to the cover.
- Use natural ceiling division `⌈/⌉` and `Nat.find` for the general
  minimum, and positive divisors and `Finset.min'` in finite degree.

### From Tau Ceti

- `Submodule.mul_map_mulLeft` in `TauCeti.Algebra.Algebra.Operations`
  moves a scalar through a product. Represent `aA` by
  `A.map (LinearMap.mulLeft K a)`.
- `Submodule.leftOrder`, `Submodule.mem_leftOrder_iff`,
  `Submodule.le_leftOrder_iff` and `Submodule.leftOrder_smul` in
  `TauCeti.RingTheory.IntegralOrder.LeftOrder` give the stabilizer
  algebra, its universal property and invariance under rescaling.
- Apply `Submodule.pointwise_smul_eq_of_le` from
  `TauCeti.LinearAlgebra.FiniteDimensional.Stabilizer` to a unit of `L`
  to turn inclusion into equality in §1.2.

## References

- [HLX] Xiang-Dong Hou, Ka Hin Leung and Qing Xiang,
  [*A Generalization of an Addition Theorem of Kneser*](https://doi.org/10.1006/jnth.2002.2793),
  *Journal of Number Theory* 97 (2002), 1–9.
  [PDF](https://bpb-us-w2.wpmucdn.com/sites.udel.edu/dist/a/6387/files/2017/08/Kneser-167tfeu.pdf),
  Lemma 2.1 and Theorem 2.4.
- [EKL] Shalom Eliahou, Michel Kervaire and Cédric Lecouvey,
  [*On the product of vector spaces in a commutative field extension*](https://arxiv.org/abs/0802.4186),
  2008. Section 3 gives the lower bound by rounding over the stabilizer.
- [BSZ] Christine Bachoc, Oriol Serra and Gilles Zémor,
  [*Revisiting Kneser's Theorem for Field Extensions*](https://doi.org/10.1007/s00493-016-3529-0),
  *Combinatorica* 38 (2018), 759–777. Numbering follows
  [arXiv:1510.01354v2](https://arxiv.org/abs/1510.01354v2).
- [H] Adam Henriksson, [*The minimum transcendence degree of an exponential grid*](https://zenodo.org/records/25138511),
  Zenodo v2, 12 December 2026. Lemma 4 on pp. 2–3 gives the
  generating-factor estimates over the rationals. The preprint credits
  GPT-6.3 Astra for the main AI contributions to the proof.
- [L] [Accompanying Lean 4 formalization](https://github.com/ad-he-nx/exponential-grid-lean/blob/cb256ad1d36c356d9537cbbdd1df0d08bfc012c4/Solution.lean),
  Lean v4.36.0, [CC BY 4.0](https://github.com/ad-he-nx/exponential-grid-lean/blob/cb256ad1d36c356d9537cbbdd1df0d08bfc012c4/LICENSE).
  `Grid.kneser`, `Grid.product` and `Grid.product_gain` treat the rational
  case in finite degree. Use them as references for an independent
  implementation.
