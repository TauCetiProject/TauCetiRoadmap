# Roadmap: socles of primitive permutation groups and Burnside's theorem on 2-transitive groups

**Summary.** A permutation group is *regular* when it is transitive and only the identity fixes a
point, *primitive* when it is transitive and preserves no partition of the points other than the two
trivial ones, and *2-transitive* when it carries every ordered pair of distinct points to every
other. This roadmap determines the minimal normal subgroups of finite primitive and 2-transitive
groups. Its main objects are regular normal subgroups, the affine group of a vector space as a
permutation group of its vectors, and almost simple groups as permutation groups.

The headline theorems are these.

- **Regular normal subgroups.** Let a group `G` act on a nonempty set `Ω` and let `N` be a normal
  subgroup that is regular on `Ω`. For each point `α`, the map `n ↦ nα` is a bijection from `N` to
  `Ω` which carries the action of the stabilizer `G_α` on `N` by conjugation to its action on `Ω`,
  and `G` is the semidirect product of `N` by `G_α`. So `G` is primitive exactly when no subgroup of
  `N` other than `1` and `N` is invariant under `G_α`, and 2-transitive exactly when `G_α` is
  transitive on the nonidentity elements of `N`. If `Ω` is finite and `G` is 2-transitive, `N` is
  elementary abelian. If `G` is 3-transitive on at least four points, every element of `N` has
  square `1`, and if `G` is 4-transitive on at least four points, there are exactly four points.
- **The socle of a primitive group.** Let `G` be a group acting faithfully and primitively on `Ω`.
  Every minimal normal subgroup of `G` is transitive. Two distinct minimal normal subgroups are
  each the centralizer of the other, both are regular and nonabelian, they are isomorphic, and
  there is no third. An abelian minimal normal subgroup is regular, equals its own centralizer,
  and is the only minimal normal subgroup. All of this holds more generally when `G` is
  quasi-primitive, that is, transitive with every nontrivial normal subgroup transitive.
- **Affine groups.** For a vector space `V` over a field `K`, the group of affine transformations
  `v ↦ Av + b` acts 2-transitively on `V`, and its translations form a regular normal subgroup. A
  group of affine transformations containing every translation is determined by the group `H` of
  its linear parts; it is 2-transitive exactly when `H` is transitive on the nonzero vectors, and
  primitive exactly when no additive subgroup of `V` other than `0` and `V` is invariant under `H`.
  Conversely, a faithful permutation group with a regular normal subgroup that is abelian of prime
  exponent `p` is, after choosing a base point, a group of affine transformations of a vector space
  over the field with `p` elements, containing every translation; the same holds over the ring
  of integers modulo `n` when the regular normal subgroup is abelian of exponent dividing `n`.
- **Burnside's theorem.** Let `G` be a finite group acting faithfully and 2-transitively on a set
  with at least two points. Then `G` has a unique minimal normal subgroup `N`, contained in every
  nontrivial normal subgroup, and exactly one of two cases holds. Either `N` is regular and
  elementary abelian of order `p^d`, and `G` is a group of affine transformations of a
  `d`-dimensional vector space over the field with `p` elements whose point stabilizer is
  transitive on the nonzero vectors. Or `N` is a nonabelian simple group that acts primitively and
  not regularly, its centralizer in `G` is trivial, and `G` embeds in the automorphism group of `N`.
  The simple group `N` need not be 2-transitive: for the group of order 1512 acting on 28 points it
  has rank four.

The classification of finite simple groups is not used anywhere in this roadmap.

The [FiniteGroupInvariants](../FiniteGroupInvariants/README.md) roadmap supplies minimal normal
subgroups, the socle and the predicate for almost simple groups, with their theory for finite
groups, and this roadmap proves their properties for permutation groups, together with the facts
of abstract group theory it needs, without a finiteness hypothesis. Mathlib supplies transitive,
multiply transitive and primitive actions, blocks, and affine equivalences. The Tau Ceti library
supplies Frobenius's theorem on the kernel of a Frobenius group, which enters the proof of
Burnside's theorem once, and the one-dimensional affine group of a field.
The FiniteTwoTransitiveGroups roadmap takes the two cases of Burnside's theorem as the frame for
the list of finite 2-transitive groups.
[ArithmeticDynamicsPartII](../ArithmeticDynamicsPartII/README.md) states the alternatives for the
socle of a finite primitive group for its application to the permutation groups of Markoff
triples; Layer 2 here proves the statements on minimal normal subgroups for arbitrary groups,
finite or not, acting faithfully and quasi-primitively.

Layer 1 treats regular actions, centralizers of transitive groups and regular normal subgroups.
Layer 2 proves the theorem on the socle of a primitive group. Layer 3 builds the affine group as a
permutation group and proves the recognition theorem. Layer 4 treats almost simple groups acting on
sets. Layer 5 proves Burnside's theorem and its consequences.

## Conventions

- **Actions.** Groups act on the left: `MulAction G Ω`. A *permutation group* is a group with a
  faithful action, `FaithfulSMul G Ω`, or a subgroup of `Equiv.Perm Ω` with its inherited action.
  Theorems are stated for a group acting on a set, with faithfulness as an explicit hypothesis
  where it is used, so that they apply to a subgroup `N ≤ G` through the action `N` inherits.
  Products of permutations follow Mathlib, `(σ * τ) x = σ (τ x)`.
- **Transitivity.** *Transitive* is
  [`MulAction.IsPretransitive`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Action/Pretransitive.html#MulAction.IsPretransitive),
  which holds for every action on the empty type. *`k`-transitive* is
  `MulAction.IsMultiplyPretransitive G Ω k`, transitivity on the injections `Fin k ↪ Ω`; it holds
  vacuously when `Ω` has fewer than `k` points, so every theorem whose conclusion would be false
  in a vacuous case carries an explicit lower bound on the number of points. *Primitive* is
  `MulAction.IsPreprimitive`, which also holds on a type with at most one point.
- **Semiregular and regular.** An action is *semiregular* (free) when it satisfies Mathlib's
  [`IsCancelSMul G Ω`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Group/Action/Defs.html#IsCancelSMul),
  equivalently every stabilizer is trivial (`isCancelSMul_iff_stabilizer_eq_bot`). It is *regular*
  when it is transitive and semiregular. No class or predicate named "regular" is introduced:
  statements carry the two Mathlib hypotheses `[IsPretransitive G Ω] [IsCancelSMul G Ω]`. Every
  group is regular on the empty type under these two classes, so each construction that needs a
  base point takes a point `a : Ω` as an argument.
- **Conjugation.** `MulAut.conj g h = g * h * g⁻¹`, and `MulAut.conjNormal g` is its restriction to
  a normal subgroup. The centralizer of a subgroup `N` in `G` is `Subgroup.centralizer (N : Set G)`,
  and the centralizer of a permutation group `H ≤ Equiv.Perm Ω` is taken in `Equiv.Perm Ω`.
- **Minimal normal subgroups, socle, almost simple.** These are the `IsMinimalNormal N`, `socle G`
  and `IsAlmostSimple G` of FiniteGroupInvariants §§0.3, 0.7 and 1.5, used unchanged. A minimal
  normal subgroup is nontrivial by definition, and `IsAlmostSimple G` says that `G` has a normal
  subgroup that is simple, not commutative, and has trivial centralizer in `G`.
- **Elementary abelian.** A group is *elementary abelian* when it is commutative and every element
  has order dividing one prime `p`. Mathlib has no predicate for this, and none is introduced: a
  statement carries Mathlib's `IsMulCommutative N` and `∀ n : N, n ^ p = 1` with `p` prime, the form
  consumed by Mathlib's `AddCommGroup.zmodModule`. Under this convention the trivial group is
  elementary abelian for every prime.
- **Affine groups.** The affine group of a module `V` over a ring `K` is Mathlib's group
  `V ≃ᵃ[K] V` of affine equivalences of `V` regarded as an affine space over itself, with
  `(g * h) v = g (h v)`. Its linear part is `AffineEquiv.linearHom`, valued in `V ≃ₗ[K] V`, and its
  translations are the range of `AffineEquiv.constVAddHom K V`. The group written `V ⋊ H` for a
  subgroup `H ≤ (V ≃ₗ[K] V)` is the preimage `H.comap AffineEquiv.linearHom`; no separate type is
  introduced for it.
- **Finiteness.** Finite groups are `[Finite G]` and orders are `Nat.card`. A theorem is stated
  without a finiteness hypothesis whenever its proof does not use one.
- **Homes.** `TauCeti/GroupTheory/GroupAction/Regular.lean` and `RegularNormal.lean` for Layer 1,
  `TauCeti/GroupTheory/GroupAction/Primitive/Socle.lean` for Layer 2,
  `TauCeti/LinearAlgebra/AffineSpace/AffineGroup/` for Layer 3,
  `TauCeti/GroupTheory/GroupAction/AlmostSimple.lean` for Layer 4 and
  `TauCeti/GroupTheory/GroupAction/Burnside2Transitive.lean` for Layer 5.

## Layer 1: regular actions and regular normal subgroups

### 1.1 Semiregular and regular actions

For a regular action of `N` on `Ω` and a point `a`, define the **base-point bijection**
`regularEquiv N a : N ≃ Ω`, `n ↦ n • a`. Prove its basic API.

- `regularEquiv N a 1 = a`, and `(regularEquiv N a).symm b` is the unique `n` with `n • a = b`.
- It is equivariant for left multiplication: `regularEquiv N a (m * n) = m • regularEquiv N a n`.
  So every regular action of `N` is isomorphic, as an `N`-set, to `N` acting on itself by left
  multiplication, which is regular (`MulAction.Regular.isPretransitive` and Mathlib's
  `IsCancelSMul` instance for a cancellative monoid acting on itself).
- Change of base point: `regularEquiv N (m • a) n = regularEquiv N a (n * m)`.
- If `N` is regular on a nonempty `Ω` then `Nat.card N = Nat.card Ω`. Conversely, for finite
  `Ω`, a transitive action with `Nat.card N = Nat.card Ω` is regular (Tau Ceti
  `TauCeti.stabilizer_eq_bot_of_natCard_eq`), and so is a semiregular action with
  `Nat.card N = Nat.card Ω`.
- If `N` is semiregular on `Ω`, then `Nat.card N` divides `Nat.card Ω`: this is Tau
  Ceti's `TauCeti.MulAction.natCard_dvd_natCard_of_isCancelSMul`, consumed and not proved again.
- Semiregularity passes to subgroups and, more generally, along any injective homomorphism into
  the acting group; transitivity passes to overgroups.
- A commutative group acting faithfully and transitively is regular: the stabilizers of a
  transitive action are conjugate, so in a commutative group they are equal, and their common
  value fixes every point.

*Needs:* Mathlib `IsCancelSMul`, `isCancelSMul_iff_stabilizer_eq_bot`,
`MulAction.IsPretransitive`, `MulAction.stabilizer`, `MulAction.Regular.isPretransitive`; Tau Ceti
`TauCeti.MulAction.natCard_dvd_natCard_of_isCancelSMul`,
`TauCeti.stabilizer_eq_bot_of_natCard_eq`.

**Checks.**

- In `Equiv.Perm (Fin 4)` the subgroup `{1, (0 1)(2 3), (0 2)(1 3), (0 3)(1 2)}` is regular. The
  subgroup `{1, (0 1), (2 3), (0 1)(2 3)}` also has four elements but is neither transitive nor
  semiregular, since `(0 1)` fixes `2`: a definition of regularity by `Nat.card N = Nat.card Ω`
  alone would accept it.
- The symmetric group on three points is transitive and not semiregular (order `6`, degree `3`);
  its subgroup of order `3` is regular.
- The cyclic group of order `4` acting on two points through its quotient of order `2` is
  commutative and transitive but not semiregular: faithfulness is needed in the last item.
- Every group is regular on `Empty`, which is why `regularEquiv` takes a base point.

### 1.2 Centralizers of transitive groups

Let `H` be a subgroup of `Equiv.Perm Ω` and `C` its centralizer in `Equiv.Perm Ω`. Prove
(Dixon–Mortimer, §4.2, Lemma 4.2A and Theorem 4.2A, pp. 108–109):

- If `H` is transitive then `C` is semiregular, and for finite `Ω` its order divides the number
  of points. These are Tau Ceti's `Subgroup.centralizer_stabilizer_eq_bot` and
  `Subgroup.natCard_centralizer_dvd`, consumed and not proved again; the remaining items are
  targets.
- If `H` is transitive and `a : Ω`, the orbit of `a` under `C` is the set of points `b` with
  `stabilizer H b = stabilizer H a`; when `stabilizer H a` is finite, in particular for finite `Ω`,
  this is the set of fixed points of `stabilizer H a`. There is an isomorphism from the quotient of
  the normalizer of `stabilizer H a` in `H` by `stabilizer H a` onto `C`, sending the class of `n`
  to the permutation `h • a ↦ (h * n⁻¹) • a`.
- If `H` is regular then `C` is regular, the isomorphism above is an isomorphism `H ≃* C`, and
  the centralizer of `C` is `H`. For `H` the image of a group `G` acting on itself by left
  multiplication, `C` is the group of right multiplications `x ↦ x * g⁻¹`.
- If `H` is transitive and `Ω` is nonempty, then `C = ⊥` if and only if `stabilizer H a` is its
  own normalizer in `H`.
- `isPretransitive_centralizer_of_isCancelSMul`: if `H` is semiregular then `C` is transitive.
  If `H` is transitive, then `C` is transitive if and only if `H` is regular.
- If `H` is commutative and transitive then `C = H`.
- `centralizer_eq_bot_of_isPreprimitive`: if `H` is primitive and not semiregular then `C = ⊥`.
  Route: a nontrivial stabilizer `stabilizer H a` fixes only `a` (Tau Ceti
  `TauCeti.MulAction.fixedPoints_stabilizer_eq_singleton`), every element of `C` permutes the
  fixed points of `stabilizer H a`, and `C` is semiregular.

State the first item also inside a group: if `G` acts faithfully on `Ω` and `K ≤ G` is transitive,
then `Subgroup.centralizer (K : Set G)` is semiregular. *Needs:* §1.1; Mathlib
`Subgroup.centralizer`, `Subgroup.normalizer`, `MulAction.fixedPoints`; Tau Ceti
`Subgroup.centralizer_stabilizer_eq_bot`, `Subgroup.natCard_centralizer_dvd`,
`TauCeti.MulAction.fixedPoints_stabilizer_eq_singleton`.

**Checks.**

- The regular subgroup `{1, (0 1)(2 3), (0 2)(1 3), (0 3)(1 2)}` of `Equiv.Perm (Fin 4)` is its own
  centralizer, of order `4`.
- For the symmetric group `S₃` acting on itself by left multiplication, a subgroup of order `6` in
  the symmetric group on six points, the centralizer is the group of right multiplications. It
  also has order `6` and meets the left multiplications in the image of the centre of `S₃`, which
  is trivial: the two regular groups are isomorphic and distinct.
- The dihedral group of order `8` on the four vertices of a square: a vertex stabilizer has order
  `2` and its normalizer has order `4`, so the centralizer has order `4 / 2 = 2`. It is generated
  by the rotation `(0 2)(1 3)`. A formula `|C| = |N_H(H_a)|` without the quotient would give `4`.
- The symmetric group on three points is primitive with stabilizers of order `2`, and its
  centralizer is trivial. Its subgroup of order `3` is primitive and regular, and has centralizer
  of order `3`: the hypothesis "not semiregular" in the last item is needed.

### 1.3 Regular normal subgroups

Let `G` act on `Ω`, let `N` be a normal subgroup of `G` that is regular on `Ω`, and let `a : Ω`.
Prove (Cameron, *Permutation Groups*, §1.7; Dixon–Mortimer, Exercise 1.6.16 and the opening of
§7.2):

- `N` and `stabilizer G a` are complements (`Subgroup.IsComplement'`), by Mathlib's
  `Subgroup.isComplement'_stabilizer` applied to the base point `a`; this holds for every
  subgroup `N` of `G` that is regular on `Ω`, normal or not, and gives
  `Nat.card N * Nat.card (stabilizer G a) = Nat.card G`. For normal `N`,
  `G ≃* N ⋊[φ] stabilizer G a` by Mathlib's `SemidirectProduct.mulEquivSubgroup`, where `φ` is
  conjugation; under it `g` corresponds to the pair of the unique `n : N` with `n • a = g • a`
  and the element `n⁻¹ * g` of `stabilizer G a`.
- `smul_regularEquiv_of_mem_stabilizer`: for `g ∈ stabilizer G a` and `n : N`,
  `g • regularEquiv N a n = regularEquiv N a (MulAut.conjNormal g n)`. Hence `regularEquiv N a`
  restricts to an isomorphism of `stabilizer G a`-sets from the nonidentity elements of `N` under
  conjugation onto `SubMulAction.ofStabilizer G a`, the points other than `a`.
- **The action on the nonidentity elements.** No new action of `stabilizer G a` on `N` is
  introduced. The group that acts is the image `(stabilizer G a).map MulAut.conjNormal`, a
  subgroup of `MulAut N`, through Mathlib's action `MulAut.applyMulDistribMulAction` of
  `MulAut N` on `N`. For any group acting on any type and any point fixed by every element of
  the group, the other points form a `SubMulAction` (`complFixedPoint`); the elements of `N` other
  than `1` are the case of the point `1`, which is fixed because the action is by automorphisms
  (`nonidentity H` for a subgroup `H` of `MulAut N`), and the nonzero
  vectors of §3.2 are the case of the point `0`. The bijection of the previous item is
  equivariant along the surjection from `stabilizer G a` onto this image. "By conjugation on the
  nonidentity elements of `N`" always refers to this action.
- For every `k`, `G` is `(k + 1)`-transitive on `Ω` if and only if `stabilizer G a` is
  `k`-transitive by conjugation on the nonidentity elements of `N`, by Mathlib's
  `SubMulAction.ofStabilizer.isMultiplyPretransitive`. In particular
  (`isMultiplyPretransitive_two_iff_of_regular_normal`) `G` is 2-transitive if and only if any two
  nonidentity elements of `N` are conjugate under `stabilizer G a`.
- For every `k ≥ 1`, `G` is `(k + 1)`-primitive on `Ω`, in the sense of Mathlib's
  `MulAction.IsMultiplyPreprimitive G Ω (k + 1)`, if and only if `stabilizer G a` is `k`-primitive
  by conjugation on the nonidentity elements of `N`, by Mathlib's
  `MulAction.isMultiplyPreprimitive_succ_iff_ofStabilizer`, which carries the same bound on `k`.
- The blocks of `G` containing `a` correspond to the subgroups of `N` invariant under conjugation
  by `stabilizer G a`: `M ↦ regularEquiv N a '' M` is an order isomorphism, with inverse
  `B ↦ {n | n • a ∈ B}`. Hence (`isPreprimitive_iff_of_regular_normal`) `G` is primitive if and
  only if `⊥` and `⊤` are the only such subgroups of `N`.
- **The converse construction.** For a group `N`, a group `H` and `φ : H →* MulAut N`, the
  semidirect product `N ⋊[φ] H` acts on `N` by `⟨n, h⟩ • x = n * φ h x`. The image of `N` is a
  regular normal subgroup, the stabilizer of `1` is the image of `H`, and the action is faithful
  if and only if `φ` is injective. For `H = MulAut N` this is the action of the holomorph of `N`.
  Tau Ceti's action of `TauCeti.AffineGroup F` on `F`, `x ↦ b + a * x`, is this action for the
  additive group of `F` and `φ = TauCeti.affineAction F`.

*Needs:* §1.1; Mathlib `Subgroup.IsComplement'`, `Subgroup.isComplement'_stabilizer`,
`SemidirectProduct`, `SemidirectProduct.mulEquivSubgroup`, `MulAut.conjNormal`,
`MulAut.applyMulDistribMulAction`, `MulAction.block_stabilizerOrderIso`,
`SubMulAction.ofStabilizer`, `SubMulAction.ofStabilizer.isMultiplyPretransitive`,
`MulAction.IsMultiplyPreprimitive`, `MulAction.isMultiplyPreprimitive_succ_iff_ofStabilizer`,
`MulAction.isCoatom_stabilizer_iff_preprimitive`.

**Checks.**

- The alternating group on four points with `N` the regular subgroup of order `4`: a point
  stabilizer has order `3` and permutes the three involutions of `N` cyclically, so the group is
  2-transitive. There are six ordered pairs of distinct involutions and the stabilizer has order
  `3`, so it is not 2-transitive on them and the group is not 3-transitive.
- The dihedral group of order `8` on the vertices of a square with `N` the rotations: a vertex
  stabilizer acts on `N` by inversion, the subgroup of order `2` of `N` is invariant, and the
  corresponding block is a pair of opposite vertices. The group is imprimitive.
- The same dihedral group also contains the regular normal subgroup
  `{1, (0 1)(2 3), (0 2)(1 3), (0 3)(1 2)}`: a regular normal subgroup need not be unique.
- The symmetric group on five points has no regular normal subgroup: its normal subgroups have
  orders `1`, `60` and `120`.
- The cyclic group of order `4` acting on itself, with `N` the whole group: the stabilizer is
  trivial and every action is `0`-primitive (Mathlib `MulAction.is_zero_preprimitive`), but the
  cosets of the subgroup of order `2` are blocks, so the group is not primitive. The equivalence
  for multiple primitivity fails at `k = 0`.

### 1.4 Multiply transitive groups with a regular normal subgroup

Let `G` act on a nonempty set `Ω` with a regular normal subgroup `N`. Prove the following. The
first two items are Cameron, *Permutation Groups*, Theorem 1.6, and Dixon–Mortimer,
Exercise 7.2.3; the last is Dixon–Mortimer, Theorem 7.2A; the third is proved by the stated
route.

- `exists_prime_pow_eq_one_of_regular_normal`: if `Ω` is finite and `G` is 2-transitive, then
  `N` is elementary abelian, and `Nat.card Ω` is a power of the prime `p` when `Ω` has at least
  two points. Route: all nonidentity elements of `N` are conjugate in `G` by §1.3, so they have
  one order, which is a prime `p`; `N` is a `p`-group, its centre is nontrivial and invariant under
  conjugation by `G`, so it is all of `N`.
- `sq_eq_one_of_regular_normal_of_three_pretransitive`: if `G` is 3-transitive and `Ω` has at
  least four points, then every element of `N` has square `1`. Route: otherwise some `x` has
  `x ≠ x ^ 2 ≠ 1`, there is `y ∉ {1, x, x ^ 2}`, and no automorphism of `N` fixes `x` and sends
  `x ^ 2` to `y`.
- `natCard_eq_four_of_regular_normal_of_four_pretransitive`: if `G` is 4-transitive and `Ω` has
  at least four points, then `Ω` has exactly four points. Route: for distinct nonidentity `x`,
  `y`, an automorphism fixing `x` and `y` fixes `x * y`.
- `sq_eq_one_of_regular_normal_of_two_preprimitive`: if `G` is 2-primitive, in the sense of
  Mathlib's `MulAction.IsMultiplyPreprimitive G Ω 2`, and `Ω` has at least four points, then
  every element of `N` has square `1` (Dixon–Mortimer, Theorem 7.2A). Route: for `x ≠ 1` in `N`
  the set `{x, x⁻¹}` is a block for the conjugation action of `stabilizer G a` on the nonidentity
  elements of `N`, which is primitive by §1.3, and the block is not everything.

The four items are instances of statements about a group `N` and its automorphisms, which are
targets in their own right; in the last three, `H` is a subgroup of `MulAut N` acting on the
nonidentity elements of `N` (§1.3) and `N` has at least four elements. The cited sources state
the case in which the automorphisms are the conjugations by a point stabilizer; the proofs use
only that they are automorphisms.

- `exists_prime_pow_eq_one_of_forall_exists_mulAut`: a finite group `N` in which, for all
  nonidentity `m` and `n`, some automorphism of `N` sends `m` to `n`, is elementary abelian.
- `sq_eq_one_of_two_pretransitive_mulAut`: if `H` is 2-transitive, every element of `N` has
  square `1`.
- `natCard_eq_four_of_three_pretransitive_mulAut`: if `H` is 3-transitive, `N` has exactly four
  elements.
- `sq_eq_one_of_isPreprimitive_mulAut`: if `H` is primitive, every element of `N` has square
  `1`.

*Needs:* §§1.1, 1.3; Mathlib `IsPGroup.center_nontrivial`, `orderOf`, `Subgroup.center`,
`MulAction.IsMultiplyPreprimitive`, `MulAction.isMultiplyPreprimitive_ofStabilizer`.

**Checks.**

- The symmetric group on three points is 3-transitive with regular normal subgroup of order `3`,
  whose elements do not have square `1`: the bound of four points in the second item is needed.
- The symmetric group on four points is 4-transitive with a regular normal subgroup, and has
  degree four.
- The affine group of `𝔽₂³` is 3-transitive on `8` points with regular normal subgroup the
  translations. Its order `8 · 168 = 1344` is not divisible by `8 · 7 · 6 · 5 = 1680`, so it is
  not 4-transitive, in agreement with the third item.
- The alternating group on four points is 2-transitive with elementary abelian regular normal
  subgroup of order `2²`. It is also 2-primitive, since its point stabilizer of order `3` is
  primitive on the other three points.
- The affine group of `ZMod 5` is 2-transitive on five points with regular normal subgroup of
  order `5`, in which no nonidentity element has square `1`. Its point stabilizer, cyclic of
  order `4`, is regular and imprimitive on the other four points, so the group is not
  2-primitive, and the fourth item does not apply.

### Examples

The symmetric group on four points is the smallest group to which all of this layer applies: its
normal subgroup `N` of order `4` is regular and elementary abelian, a point stabilizer is the
symmetric group on the three involutions of `N`, and the group is 2-, 3- and 4-transitive.

### Dependencies

Mathlib's actions, stabilizers, blocks, semidirect products and multiple transitivity; Tau
Ceti's lemmas on transitive and primitive actions and its one-dimensional affine group. No other
layer.

## Layer 2: the socle of a primitive group

### 2.1 Normal subgroups of primitive groups

For an arbitrary group `G`, with no action and no finiteness, prove that two distinct minimal
normal subgroups `K` and `L` intersect trivially and commute elementwise: `K ⊓ L` is a normal
subgroup contained in both, so it is trivial by minimality, and every commutator
`k * l * k⁻¹ * l⁻¹` with `k ∈ K`, `l ∈ L` lies in `K ⊓ L`.

Let `G` act faithfully and quasi-primitively on `Ω`: the hypothesis is Mathlib's
`MulAction.IsQuasiPreprimitive G Ω`, a transitive action in which every normal subgroup that does
not fix every point is transitive. Every primitive action is quasi-primitive
(`MulAction.IsPreprimitive.isQuasiPreprimitive`), so this section and §2.2 apply to every
faithful primitive action. Prove:

- A nontrivial normal subgroup of `G` is transitive. This is Mathlib's
  `MulAction.IsQuasiPreprimitive.isPretransitive_of_normal` once faithfulness has turned `N ≠ ⊥`
  into `MulAction.fixedPoints N Ω ≠ Set.univ`.
- The centralizer in `G` of a nontrivial normal subgroup is semiregular (§1.2).
- If `N` is a normal subgroup with `N ≠ ⊥` and `Subgroup.centralizer (N : Set G) ≠ ⊥`, then `N`
  and its centralizer are both regular.
- `IsMinimalNormal.isPretransitive`: a minimal normal subgroup `K` is transitive.
  `IsMinimalNormal.isCancelSMul_centralizer`: its centralizer in `G` is semiregular.

*Needs:* §1.2; Mathlib `MulAction.IsQuasiPreprimitive`,
`MulAction.IsPreprimitive.isQuasiPreprimitive`,
`MulAction.IsQuasiPreprimitive.isPretransitive_of_normal`, `Subgroup.normal_centralizer`;
FiniteGroupInvariants §0.3.

**Checks.**

- The dihedral group of order `8` on four points is transitive and faithful, and its centre, of
  order `2`, is a normal subgroup with two orbits: quasi-primitivity is needed.
- The symmetric group on three points acting on two points through its sign is primitive, and its
  normal subgroup of order `3` fixes both points: faithfulness is needed.
- The alternating group on five letters acting on the `20` cosets of a subgroup of order `3` is
  faithful and quasi-primitive, since it is simple, and it is not primitive, since a subgroup of
  order `3` lies in a subgroup of order `12`. Its only minimal normal subgroup, the whole group,
  is transitive: the statements of this layer do not require primitivity.

### 2.2 The socle theorem

Let `G` act faithfully and quasi-primitively on `Ω`. Prove the following. The cited sources state
the primitive case (Dixon–Mortimer, Theorem 4.3B and Corollary 4.3B; Cameron, *Permutation Groups*,
Theorem 4.4); the quasi-primitive form is proved by the same argument, which uses primitivity
only to make nontrivial normal subgroups transitive.

- `IsMinimalNormal.regular_of_commutative`: if `K` is a commutative minimal normal subgroup,
  then `K` is regular, `Subgroup.centralizer (K : Set G) = K`, and `K` is the only minimal normal
  subgroup of `G`, so `socle G = K`. No finiteness is assumed.
- If `K ≠ L` are minimal normal subgroups, then each is the centralizer of the other in `G`
  (`IsMinimalNormal.eq_centralizer_of_ne`: `L = Subgroup.centralizer (K : Set G)`, and the same with
  `K` and `L` exchanged), both are regular (`IsMinimalNormal.isCancelSMul_of_ne`), neither is
  commutative (`IsMinimalNormal.not_isMulCommutative_of_ne`), and every minimal normal subgroup is
  `K` or `L` (`IsMinimalNormal.eq_or_eq_of_ne`). The centralizer in `Equiv.Perm Ω` of the image of
  `K` is the image of `L`. For each point `a` there is an isomorphism `K ≃* L`, the base-point
  isomorphism at `a`, sending `k` to the unique `l : L` with `l • a = k⁻¹ • a`
  (`IsMinimalNormal.exists_mulEquiv_of_ne`); it depends on `a`. No finiteness is assumed. Route:
  `K` and `L` commute elementwise (§2.1), so the
  transitive group `L` lies in the semiregular centralizer of `K`, and a transitive subgroup of a
  semiregular group is the whole group; the isomorphism is §1.2 for the regular group `K`.

*Needs:* §§1.1, 1.2, 2.1; FiniteGroupInvariants §0.3 (`IsMinimalNormal`) and §0.7 (`socle`).

**Checks.**

- The symmetric group on four points: the socle is the regular subgroup of order `4`, equal to
  its own centralizer, and it is the only minimal normal subgroup.
- The symmetric group on five points: the socle is the alternating group, which is not regular,
  and its centralizer is trivial.
- Let `T` be the alternating group on five letters and let `T × T` act on `T` by
  `(g, h) • x = g * x * h⁻¹`. The stabilizer of `1` is the diagonal, which is a maximal subgroup
  because `T` is simple, so the action is primitive of degree `60`. Its minimal normal subgroups
  are `T × 1` and `1 × T`: two, both regular and nonabelian, each the centralizer of the other.
- The same action with `T` the symmetric group on three letters has degree `6`, and the minimal
  normal subgroups of `T × T` have order `3`, hence are not transitive. The action is not
  quasi-primitive, and not primitive: the diagonal is not maximal here.
- A cyclic group of prime order `p` acting on itself: the socle is the whole group.

### Examples

`S₄` (abelian socle), `S₅` on five points (a unique nonabelian minimal normal subgroup, here
simple) and `A₅ × A₅` on sixty points (two minimal normal subgroups) realize the three cases of
§2.2. A unique nonabelian minimal normal subgroup need not be simple.

### Dependencies

Layer 1; FiniteGroupInvariants §§0.3, 0.7.

## Layer 3: affine groups

### 3.1 The affine group and its action

Let `K` be a ring, `V` a `K`-module and `P` an affine space over `V` (`AddTorsor V P`). Give
`P ≃ᵃ[K] P` its action `applyMulAction` on `P` by evaluation, `g • x = g x`, and prove, for every
such `P`:

- The action is faithful.
- The translations: `AffineEquiv.constVAddHom K P` is injective; its range is the kernel of
  `AffineEquiv.linearHom`, hence a normal subgroup; it is regular on `P`
  (`regular_range_constVAddHom`: transitive and free); and conjugation acts on
  it through the linear part, `g * constVAdd K P v * g⁻¹ = constVAdd K P (linearHom g v)`.

The remaining items are for `P = V`, the module as an affine space over itself, where `0` is a
base point.

- The stabilizer of `0` is the range of `LinearEquiv.toAffineEquiv`, and `linearHom` restricts to
  an isomorphism from it onto `V ≃ₗ[K] V`.
- `isComplement'_range_constVAddHom_stabilizer_zero`, and the resulting isomorphism
  `(V ≃ᵃ[K] V) ≃* Multiplicative V ⋊[φ] (V ≃ₗ[K] V)` with `φ` the natural action, under which
  `g` corresponds to the pair of the translation by `g 0` and the linear part of `g`.
- `Nat.card (V ≃ᵃ[K] V) = Nat.card V * Nat.card (V ≃ₗ[K] V)`. No finiteness is assumed: for
  infinite `V` both sides are `0`.
- `isMultiplyPretransitive_two_affineEquiv`: for `K` a division ring, the affine group is
  2-transitive on `V`.
- `isMultiplyPretransitive_three_affineEquiv_zmod_two`: for `K = ZMod 2` it is 3-transitive.
  For a division ring `K` with at least three elements and `V` with at least four elements it is
  not 3-transitive: affine maps preserve collinearity when `V` has dimension at least two, and when
  `V` has dimension one the stabilizer of two points is trivial while two further points exist.
- `exists_affineGroup_mulEquiv_affineEquiv`: for a commutative ring `F`, an isomorphism
  `TauCeti.AffineGroup F ≃* (F ≃ᵃ[F] F)` compatible with the two actions on `F`.

*Needs:* §§1.1, 1.3; Mathlib `AffineEquiv.group`, `AffineEquiv.linearHom`,
`AffineEquiv.constVAddHom`, `AffineEquiv.constVAdd`, `LinearEquiv.toAffineEquiv`,
`SemidirectProduct`; Tau Ceti `TauCeti.AffineGroup`, `TauCeti.AffineGroup.smul_def`.

**Checks.**

- For `V = K = ZMod 5` the affine group has order `5 · 4 = 20`. For `V = (ZMod 2)²` it has order
  `4 · 6 = 24` and is the whole symmetric group on four points. For `V = (ZMod 2)³` it has order
  `8 · 168 = 1344`.
- The affine group depends on the scalars: for the field `𝔽₄` with four elements, `𝔽₄ ≃ᵃ[𝔽₄] 𝔽₄`
  has order `4 · 3 = 12` and is 2-transitive but not 3-transitive, while `𝔽₄ ≃ᵃ[ZMod 2] 𝔽₄` has
  order `4 · 6 = 24`.
- For `V = K = ZMod 3` the affine group is the symmetric group on three points, which is
  3-transitive: the bound of four elements in the non-3-transitivity statement is needed.
- For `V = (ZMod 3)²` the points `(0,0), (1,0), (2,0)` are collinear and `(0,0), (1,0), (0,1)`
  are not, so no affine map carries the first triple to the second.

### 3.2 Subgroups containing the translations

For a subgroup `H ≤ (V ≃ₗ[K] V)` write `V ⋊ H` for `H.comap AffineEquiv.linearHom`. It is the
case `L = ⊤` of Tau Ceti's `AffineEquiv.semidirectSubgroup H L`, the affine maps with linear part
in `H` and value at `0` in an `H`-stable additive subgroup `L`, as unfolding membership shows.
Use Tau Ceti's `AffineEquiv.apply_eq_linear_add`, `f x = f.linear x + f 0`, for the normal form of
an affine map. Prove:

- `V ⋊ H` contains every translation, and a subgroup `G` of the affine group containing every
  translation equals `V ⋊ (G.map AffineEquiv.linearHom)`. So `H ↦ V ⋊ H` is an order isomorphism
  from the subgroups of `V ≃ₗ[K] V` onto the subgroups of the affine group that contain the
  translations.
- The stabilizer of `0` in `V ⋊ H` is the image of `H` under `LinearEquiv.toAffineEquiv`; `V ⋊ H`
  is transitive and faithful on `V`.
- `V ⋊ H` and `V ⋊ H'` are conjugate in the affine group if and only if `H` and `H'` are conjugate
  in `V ≃ₗ[K] V`.
- Primitivity (`isPreprimitive_comap_linearHom_iff`): `V ⋊ H` is primitive on `V` if and only if
  `⊥` and `⊤` are the only additive subgroups `W` of `V` with `h w ∈ W` for all `h ∈ H`, `w ∈ W`
  (§1.3). For `K = ZMod p` the additive subgroups are the submodules
  (`AddSubgroup.toZModSubmodule`), so the condition says that `V = 0` or `H` is *irreducible on
  `V`*: the representation `Representation.ofDistribMulAction (ZMod p) H V` has exactly two
  subrepresentations, `IsSimpleOrder (Subrepresentation _)`, which for `p` prime is Mathlib's
  `Representation.IsIrreducible`. The zero module is not irreducible.
- Multiple transitivity: `V ⋊ H` is `(k + 1)`-transitive on `V` if and only if `H` is
  `k`-transitive on the nonzero vectors (§1.3); for `k = 1`
  (`isMultiplyPretransitive_two_comap_linearHom_iff`), if and only if for all nonzero `v`, `w`
  there is `h ∈ H` with `h v = w`.

*Needs:* §§1.3, 3.1; Mathlib `Subgroup.comap`, `Subgroup.map`, `AddSubgroup.toZModSubmodule`,
`Representation.ofDistribMulAction`, `Subrepresentation`, `Representation.IsIrreducible`.

**Checks.**

- `H = ⊥`: `V ⋊ H` is the group of translations, primitive exactly when `V` has no additive
  subgroup other than `0` and `V`, that is, when `V` is zero or of prime order.
- An invariant additive subgroup need not be a `K`-submodule. For `V = K = 𝔽₄` and `H = ⊥`, the
  prime field is an invariant additive subgroup, and the translation group of `𝔽₄` is imprimitive
  although `𝔽₄` has no `𝔽₄`-submodule other than `0` and itself. A criterion phrased with
  `K`-submodules would call it primitive.
- `V = K = ZMod p` with `p` an odd prime and `H = {1, −1}`: `V ⋊ H` is dihedral of order `2p`,
  primitive, and 2-transitive only for `p = 3`, since the orbit `{v, −v}` has two elements and
  there are `p − 1` nonzero vectors. For `V = K = ZMod 9` and the same `H`, the multiples of `3`
  are an invariant additive subgroup other than `0` and `V`, and `V ⋊ H`, dihedral of order `18`,
  is imprimitive: an odd modulus is not enough.
- `V = (ZMod 2)²` and `H` of order `3`: `H` permutes the three nonzero vectors transitively, and
  `V ⋊ H` is the alternating group on four points.
- `V = (ZMod 3)²` and `H` the diagonal matrices: the first coordinate axis is invariant and
  `V ⋊ H` is imprimitive.
- `V = 0`: `V ⋊ H` is primitive on the one point, and `H` is not irreducible on `V`, since the
  zero module has one subrepresentation. The clause `V = 0` in the criterion is needed.

### 3.3 Recognition of affine groups

Let `G` act on `Ω` with a regular normal subgroup `N`, let `p` be a natural number, and suppose
`N` is commutative with `n ^ p = 1` for all `n : N`. Let `a : Ω`. Give `V = Additive N` its module
structure over `ZMod p` (Mathlib `AddCommGroup.zmodModule`), under which every automorphism of
`N` is linear (Tau Ceti `TauCeti.mulAutEquivZModLinearEquiv`). When `p` is prime, `V` is a vector
space over the field with `p` elements; this is the case of the corollaries below and of Layer 5.
The construction and the six statements that follow do not use that `p` is prime, and are stated
for every `p`. Define the homomorphism
`ρ : G →* (V ≃ᵃ[ZMod p] V)`, which we call the affine representation of `G` at `a`, sending `g`
to the affine map whose linear part is conjugation by the `stabilizer G a` component of `g`
(§1.3) and whose value at `0` is `(regularEquiv N a).symm (g • a)`. Prove:

- Equivariance: `(regularEquiv N a).symm (g • x) = ρ g ((regularEquiv N a).symm x)`.
- The kernel of `ρ` is the kernel of the action, so `ρ` is injective for a faithful action.
- `N.map ρ` is the group of all translations, and the image of `stabilizer G a` lies in the
  stabilizer of `0`.
- `ρ.range = V ⋊ H` with `H` the group of linear parts of the image of `stabilizer G a`.
- Changing the base point from `a` to `m • a` with `m : N` conjugates `ρ` by a translation.
- `exists_affine_of_regular_normal`, the statement with the module, bijection and embedding
  existentially quantified, for a faithful action on a nonempty `Ω`; the module is taken in
  the universe of `Ω`, as `Ω` itself with the structure carried over from `Additive N`.

Prove the two comparisons with the ring `ℤ`, which let a group of additive automorphisms be
handled without naming a modulus.

- For every `n : ℕ` and every `ZMod n`-module `V`, restriction of scalars is an isomorphism
  `(V ≃ₗ[ZMod n] V) ≃* (V ≃ₗ[ℤ] V)`, and likewise `(V ≃ᵃ[ZMod n] V) ≃* (V ≃ᵃ[ℤ] V)`. Both are
  the identity on underlying functions, and they commute with `AffineEquiv.linearHom` and with
  `AffineEquiv.constVAddHom`. Route: an additive map between `ZMod n`-modules is `ZMod n`-linear
  (Mathlib `ZMod.map_smul`), and an affine map is its linear part followed by a translation.
- **Recognition over `ℤ`.** If `N` is a regular normal subgroup of `G` that is commutative, with
  no hypothesis on its exponent, the affine representation over `ℤ`,
  `ρ' : G →* (Additive N ≃ᵃ[ℤ] Additive N)`, is `ρ` for `p = 0`: `ZMod 0` is `ℤ`, and `n ^ 0 = 1`
  for every `n`. It is not a second construction; its five properties (equivariance, kernel,
  image of `N`, image of the group, change of base point) are those of `ρ` at `p = 0`, and
  `exists_affine_int_of_regular_normal` is `exists_affine_of_regular_normal` at `p = 0`, named
  for use over `ℤ`. The one further target is the comparison: when `n ^ p = 1` for all `n : N`,
  `ρ'` is `ρ` followed by the isomorphism above.

Corollaries, for a finite group `G` acting faithfully on `Ω`:

- If `G` is primitive and has a commutative minimal normal subgroup, then `Ω` has `p^d` points for a
  prime `p`, and `G` is isomorphic as a permutation group to `V ⋊ H` for `V` of dimension `d` over
  `ZMod p` and `H` irreducible on `V`, in the sense of §3.2:
  `(Representation.ofDistribMulAction (ZMod p) H V).IsIrreducible` (§§2.2, 3.2; the minimal normal
  subgroup is a direct power of a simple group by FiniteGroupInvariants §0.3, hence elementary
  abelian).
- If `Ω` is nonempty and `G` is 2-transitive with a regular normal subgroup, the same holds
  with `H` transitive on the nonzero vectors (§§1.4, 3.2).

*Needs:* §§1.1, 1.3, 1.4, 2.2, 3.1, 3.2; FiniteGroupInvariants §0.3 (first corollary);
Mathlib `AddCommGroup.zmodModule`, `ZMod.map_smul`, `AddEquiv.toIntLinearEquiv`,
`Representation.IsIrreducible`; Tau Ceti
`TauCeti.mulAutEquivZModLinearEquiv`.

**Checks.**

- The symmetric group on four points with `N` of order `4` and `p = 2`: `ρ` is an isomorphism
  onto the affine group of `(ZMod 2)²`, since both have order `24`.
- The alternating group on four points: the image has index `2`, with `H` of order `3`. `H`
  permutes the three nonzero vectors cyclically, so no line is invariant and `H` is irreducible
  on `(ZMod 2)²`, as the first corollary requires of this primitive group.
- The symmetric group on three points with `p = 3`: the image is the whole affine group of
  `ZMod 3`, of order `6`.
- The dihedral group of order `8` on four points with `N` its cyclic subgroup of order `4`: `N`
  is commutative and regular, but no prime `p` has `n ^ p = 1` on `N`, so `N` is not a vector
  space over a prime field. `ρ` applies with `p = 4` and with `p = 0`, where it is `ρ'`: it
  embeds the group in the affine maps of `ZMod 4` over `ZMod 4` and over `ℤ`, groups of order
  `4 · 2 = 8`, so both are isomorphisms.
  With `N` its regular subgroup `{1, (0 1)(2 3), (0 2)(1 3), (0 3)(1 2)}` the theorem applies with
  `p = 2`, and `H` has order `2` and fixes a nonzero vector, whose span is an invariant line:
  `H` is not irreducible, in agreement with the group being imprimitive.

### Examples

For a field `F` with `q` elements, `TauCeti.AffineGroup F` is `V ⋊ H` for `V = F` over its prime
field and `H` the multiplications by nonzero elements; `H` is regular on the nonzero vectors, and
the group is 2-transitive of order `q (q − 1)`, in agreement with Tau Ceti's
`TauCeti.AffineGroup.isMultiplyPretransitive_two` and `TauCeti.card_affineGroup`.

### Dependencies

Layers 1 and 2; Mathlib's affine equivalences; Tau Ceti's one-dimensional affine group.

## Layer 4: almost simple groups acting on sets

### 4.1 The socle of an almost simple group

Let `G` be a group and `T` a normal subgroup that is simple and not commutative, with
`Subgroup.centralizer (T : Set G) = ⊥`; this is the witness in `IsAlmostSimple G`. Prove, without
any finiteness hypothesis (for finite `G`, FiniteGroupInvariants §1.5 has the second item and,
in `isAlmostSimple_iff`, a form of the fourth):

- Every nontrivial normal subgroup of `G` contains `T`. Route: for `M` normal, `M ⊓ T` is normal
  in `T`; if it is trivial then `M` and `T` commute elementwise, so `M` lies in the centralizer
  of `T`.
- Hence `T` is the unique minimal normal subgroup of `G`, `socle G = T`, and any two subgroups
  witnessing `IsAlmostSimple G` are equal.
- Every subgroup `H` of `G` containing `T` is almost simple, with the same `T`.
- Conjugation `MulAut.conjNormal : G →* MulAut T` is injective, and it carries `T` onto the inner
  automorphisms of `T`.

*Needs:* FiniteGroupInvariants §§0.3, 0.7, 1.5; Mathlib `MulAut.conjNormal`, `IsSimpleGroup`,
`Subgroup.centralizer`.

**Checks.**

- The symmetric group on five letters is almost simple with `T` the alternating group, and so is
  the alternating group itself.
- The direct product of the alternating group on five letters with a group of order `2` contains
  a simple nonabelian normal subgroup whose centralizer has order `2`; it is not almost simple,
  and its factor of order `2` is a normal subgroup not containing `T`.

### 4.2 Primitive actions and the normalizer in the symmetric group

Prove:

- If a group `G` acts faithfully and quasi-primitively on `Ω` and `T` is a normal subgroup of `G`
  that is not commutative, then either `Subgroup.centralizer (T : Set G) = ⊥`, or the centralizer is
  a minimal normal subgroup of `G` different from `T`, and then `T` and its centralizer are both
  regular (§2.1). Neither simplicity nor minimality of `T` is assumed. If `T` is a minimal normal
  subgroup, in particular if `T` is simple, the second case is that of §2.2 for `T` and its
  centralizer, which are isomorphic. If `T` is simple, then in the first case `G` is almost simple.
- Let `T ≤ Equiv.Perm Ω` be primitive and not semiregular, and let `N` be its normalizer in
  `Equiv.Perm Ω`. The centralizer of `T` is trivial (§1.2), so `Subgroup.normalizerMonoidHom T` is
  an injective homomorphism `N →* MulAut T`, and every subgroup of `Equiv.Perm Ω` in which `T` is
  normal lies in `N`. If `T` is simple and not commutative then `N`, and every group between `T` and
  `N`, is almost simple with socle `T`. `Nat.card N` divides `Nat.card (MulAut T)`, with no
  finiteness hypothesis.
- If a group `G` acts on `Ω` and a subgroup `T` of `G` is transitive, then
  `T ⊔ stabilizer G a = ⊤` for every point `a`, and `Ω` is isomorphic as a `T`-set to the cosets
  of `stabilizer T a`. No hypothesis on `T` beyond transitivity is used; the case of this layer
  is `G` almost simple with socle `T`.

*Needs:* §§1.2, 2.1, 2.2, 4.1; Mathlib `Subgroup.normalizer`,
`Subgroup.normalizerMonoidHom`.

**Checks.**

- The alternating group on five points: its normalizer in the symmetric group on five points is
  the whole group, of order `120 = Nat.card (MulAut T)`.
- The simple group of order `168` acting on the seven points of the Fano plane as its group of
  collineations: its normalizer in the symmetric group on seven points is itself, of order `168`,
  while its automorphism group has order `336`. The embedding `N →* MulAut T` need not be
  surjective; here the outer automorphism exchanges points and lines.
- A cyclic group of order `5` acting on itself is primitive and regular, and its centralizer is
  itself: the hypothesis "not semiregular" is needed for the injectivity of
  `Subgroup.normalizerMonoidHom`.

### Examples

`S₅` on five points is the normalizer of `A₅` and is almost simple; `A₅` on the six points of the
projective line over `𝔽₅` has normalizer of order `120`.

### Dependencies

Layers 1 and 2; FiniteGroupInvariants §§0.3, 0.7, 1.5.

## Layer 5: Burnside's theorem

### 5.1 Minimal normal subgroups of 2-transitive groups

Let `G` be a finite group acting faithfully and 2-transitively on `Ω`, where `Ω` has at least
two points, and let `N` be a minimal normal subgroup. Prove **Burnside's theorem**
(Burnside, *Theory of Groups of Finite Order*, 2nd ed., §154; Cameron, *Finite permutation
groups and finite simple groups*, Proposition 5.2; Dixon–Mortimer, Theorem 4.1B;
Cameron, *Permutation Groups*, Theorem 4.3): either `N` is regular and elementary abelian, or `N`
is simple, not commutative, primitive and not regular. The proof has four steps, each a target.

- **Equal suborbits.** For any group `A` acting transitively on a set `X` and any normal
  subgroup `B` of `A`, the orbits of `B` are permuted transitively by `A`, so they have one size,
  and that size divides `Nat.card X` (Mathlib `MulAction.IsBlock.orbit_of_normal`,
  `MulAction.IsBlock.ncard_dvd_card`). This is used for `A = stabilizer G a` acting on the points
  other than `a`, transitively because `G` is 2-transitive: for a normal subgroup `M` of `G`, the
  orbits of `stabilizer M a` on the points other than `a` have one size.
- **Regular or primitive.** `N` is regular or primitive (Dixon–Mortimer, Theorem 7.2C and the proof
  of Theorem 7.2E; Cameron, proof of Theorem 4.3). Suppose `N` is not primitive and let `B` be a
  block of `N` that is minimal among the blocks with at least two points. The translates `g • B`,
  `g ∈ G`, are blocks of `N`; two distinct translates meet in at most one point by minimality, and
  by 2-transitivity any two distinct points lie in exactly one translate. The stabilizer
  `stabilizer N a` fixes every translate through `a`, so the stabilizer in `N` of two distinct
  points `a`, `b`
  fixes every point off the translate through `a` and `b`. Since `B ≠ Ω` there is a point `c` off
  that translate, and the same argument for the pair `a`, `c` shows that it fixes the remaining
  points too. So two-point stabilizers in `N` are trivial. If `stabilizer N a` is nontrivial, it is
  a trivial-intersection subgroup of `N` in the sense of Tau Ceti's `TauCeti.IsTISubgroup`, and
  Frobenius's theorem (`TauCeti.frobeniusKernelSubgroup_normal`,
  `TauCeti.card_frobeniusKernelSubgroup`) gives a normal subgroup of `N` of order `Nat.card Ω`,
  consisting of `1` and the elements of `N` with no fixed point. This set is invariant under
  conjugation by `G`, so it is a normal subgroup of `G` properly contained in `N`, which contradicts
  minimality.
- **One simple factor.** If `N` is primitive and not regular, then `N` is simple and not
  commutative (Dixon–Mortimer, proof of Theorem 7.2E). By FiniteGroupInvariants §0.3, `N` is a
  direct product of `k` copies of a simple group `T`, and `T` is not commutative because a
  commutative transitive group is regular (§1.1). The simple direct factors are minimal normal
  subgroups of `N`, which acts faithfully and primitively on `Ω`. If `k ≥ 2`, §2.2 applied to `N`
  shows that there are exactly two of them and that both are regular, so
  `Nat.card N = (Nat.card Ω) ^ 2` and `stabilizer N a` has order `Nat.card Ω`. By the first step
  its orbits on the points other than `a` have a common size, which divides both `Nat.card Ω` and
  `Nat.card Ω − 1`, hence is `1`. Then `stabilizer N a` fixes every point and is trivial, a
  contradiction.
- **Assembly.** If `N` is regular, it is elementary abelian by §1.4. If not, it is primitive by
  the second step and simple by the third.

Prove the consequences:

- The centralizer of `N` in `G` is `N` in the first case (§2.2) and trivial in the second (§1.2).
- `N` is the only minimal normal subgroup of `G`, `socle G = N`, and every nontrivial normal
  subgroup of `G` contains `N`.
- `exists_regular_or_almostSimple_of_two_pretransitive`, the statement with the subgroup
  existentially quantified.

*Needs:* §§1.1 to 1.4, 2.1, 2.2; FiniteGroupInvariants §§0.3, 0.7; Mathlib
`MulAction.isPreprimitive_of_is_two_pretransitive`, `MulAction.IsBlock`,
`MulAction.IsBlock.orbit_of_normal`, `MulAction.IsBlock.ncard_dvd_card`,
`MulAction.IsBlock.inter`; Tau Ceti
`TauCeti.IsTISubgroup`, `TauCeti.frobeniusKernelSubgroup`,
`TauCeti.frobeniusKernelSubgroup_normal`, `TauCeti.mem_frobeniusKernelSubgroup`,
`TauCeti.card_frobeniusKernelSubgroup`.

**Checks.**

- The symmetric and alternating groups on four points: `N` has order `4` and is regular. The
  symmetric group on five points: `N` is the alternating group, simple and primitive.
- The group `PΓL₂(8)` of order `1512` acts 2-transitively on `28` points. Its minimal normal
  subgroup `PSL₂(8)`, of order `504`, has point stabilizers dihedral of order `18`, which are
  maximal subgroups, so it is primitive; a point stabilizer has orbits of sizes `1, 9, 9, 9`, so
  it is not 2-transitive. The conclusion "primitive" cannot be replaced by "2-transitive".
- `A₅ × A₅` on sixty points (§2.2) is primitive with two minimal normal subgroups. A point
  stabilizer, the diagonal, has one orbit for each of the five conjugacy classes of `A₅`, so the
  group is not 2-transitive, and Burnside's theorem does not apply.
- The simple group of order `168` is 2-transitive on `8` points, the projective line over `𝔽₇`,
  and so is the affine group of `(ZMod 2)³`. The first has a simple minimal normal subgroup and
  the second a regular one: the degree being a prime power does not decide the case.
- The equal-suborbit step needs 2-transitivity: for `A₅ × A₅` on sixty points the stabilizer has
  order `60` and its orbits on the other `59` points have the sizes `12, 12, 15, 20` of the
  nonidentity conjugacy classes of `A₅`, which are not equal.

### 5.2 The two cases

Let `G` be a finite group acting faithfully and 2-transitively on `Ω` with at least two points.
Prove:

- **Affine case.** The following are equivalent: `socle G` is commutative; `G` has a nontrivial
  commutative normal subgroup; `G` has a nontrivial solvable normal subgroup; `G` has a regular
  normal subgroup. When they hold, `Nat.card Ω = p^d` for a prime `p`, and for every point `a`
  the affine representation of §3.3 for `N = socle G` at `a` is an isomorphism of permutation
  groups from `G` onto `V ⋊ H`, where `V = Additive (socle G)` has dimension `d` over `ZMod p`
  and `H` is transitive on the nonzero vectors. The implication from a nontrivial commutative
  normal subgroup to the affine embedding is
  `exists_affine_of_two_pretransitive_of_abelian_normal`.
- **Almost simple case.** Otherwise `socle G` is simple, not commutative, primitive and not
  regular, its centralizer in `G` is trivial, and `G` is almost simple (`IsAlmostSimple G`). The
  embedding of `G` in the automorphism group of its socle is conjugation:
  `MulAut.conjNormal : G →* MulAut (socle G)` is injective and carries `socle G` onto the inner
  automorphisms (§4.1). The image of `G` in `Equiv.Perm Ω` lies in the normalizer of the image
  of `socle G`, and `Subgroup.normalizerMonoidHom` of that image is injective on the normalizer
  (§4.2).
- The two cases exclude one another.
- A finite solvable group acting faithfully and 2-transitively is in the affine case.
- Every nontrivial normal subgroup of `G` is transitive, and in the almost simple case it is
  primitive (Tau Ceti `MulAction.IsPreprimitive.of_le`).

*Needs:* §§3.3, 4.1, 4.2, 5.1; FiniteGroupInvariants §§0.7, 1.5; Tau Ceti
`MulAction.IsPreprimitive.of_le`.

**Checks.**

- `S₃` on three points and `A₄`, `S₄` on four points are in the affine case; `A₅` and `S₅` on
  five points and `A₅` on six points are in the almost simple case.
- The groups `PSL₂(2) ≃ S₃` on three points, `PSL₂(3) ≃ A₄` on four points, the group `PSU₃(2)`
  of order `72` on nine points and the Suzuki group `Sz(2)` of order `20` on five points are
  2-transitive and solvable, so they are in the affine case, although the other members of their
  families are in the almost simple case.
- The trivial group on one point has no minimal normal subgroup: the bound of two points is
  needed.

### Examples

For the 2-transitive group `AGL₁(𝔽₅)` of order `20` on five points, `socle G` has order `5`,
`V = ZMod 5`, and `H` is the group of the four nonzero scalars. For `S₅` on five points,
`socle G = A₅` and the normalizer of the image of `A₅` is the whole symmetric group.

### Dependencies

Layers 1 to 4; FiniteGroupInvariants §§0.3, 0.7, 1.5; Tau Ceti's Frobenius kernel.

## Downstream consumers

The FiniteTwoTransitiveGroups roadmap states the list of finite 2-transitive groups in the two
cases of §5.2: the affine case through the groups `H` of §3.2, and the almost simple case through
the socle and the normalizer of §4.2.

## Scope and ownership

This roadmap owns:

- the base-point bijection of a regular action, the theory of centralizers of transitive
  permutation groups, and regular normal subgroups with their correspondence between blocks and
  invariant subgroups (Layer 1);
- the theorem on the minimal normal subgroups and the socle of a primitive group, proved for
  quasi-primitive groups and with no finiteness hypothesis (Layer 2);
- the action of the affine group `P ≃ᵃ[K] P` on an affine space `P`, the subgroups of
  `V ≃ᵃ[K] V` containing the translations,
  and the recognition theorem (Layer 3);
- almost simple groups as permutation groups, and the normalizer of a primitive group in the
  symmetric group (Layer 4);
- Burnside's theorem on 2-transitive groups and its two cases (Layer 5).

The following belong elsewhere.

- Minimal normal subgroups, the socle, the predicate `IsAlmostSimple` and the outer automorphism
  group, with their theory for finite abstract groups, belong to FiniteGroupInvariants §§0.3,
  0.7, 1.5 and 3.1. This roadmap proves statements about them for groups acting on sets and,
  without a finiteness hypothesis, the facts of abstract group theory those statements use: that
  distinct minimal normal subgroups commute (§2.1; for finite groups FiniteGroupInvariants §0.3)
  and the structure of an almost simple group around its simple normal subgroup (§4.1; in part
  FiniteGroupInvariants §1.5 for finite groups).
- The socle of a finite primitive group belongs to ArithmeticDynamicsPartII §7.5a: its
  transitivity, the three alternatives for its structure, the elementary abelian regular socle of
  the affine case, and the trivial centralizer of a unique nonabelian minimal normal subgroup.
  Layer 2 here proves the statements on minimal normal subgroups for every faithful
  quasi-primitive action, with no finiteness hypothesis and including the centralizer in the
  symmetric group.
  The quantitative section bounds of §7.5a are not part of this roadmap.
- The list of finite 2-transitive groups, the semilinear groups, and every statement about a
  particular family of groups belong to FiniteTwoTransitiveGroups.
- Frobenius groups are used only through Tau Ceti's Frobenius kernel in §5.1. Their general
  theory, sharply 2-transitive groups and near-fields are not part of this roadmap.
- Whether the socle of a finite almost simple primitive group can be regular is not part of this
  roadmap: the known proof that it cannot uses the solvability of the outer automorphism groups
  of the finite simple groups.
- The O'Nan–Scott theorem is not part of this roadmap: beyond §2.2 it requires the diagonal action,
  the product action of a wreath product and twisted wreath products, and it classifies the
  primitive groups whose socle is neither commutative nor simple. Tau Ceti's
  `TauCeti.WreathProduct.isPreprimitive_product` on the primitivity of the product action is not
  used here.
- No statement here depends on the classification of finite simple groups or on the Schreier
  conjecture.
- Infinite permutation groups are covered exactly as far as the stated hypotheses allow. The
  theorems of §§1.4 and 5.1 that assume finiteness fail for infinite groups (Cameron,
  *Permutation Groups*, §§1.6, 1.8 and 4.2).

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/Group/Action/Pretransitive.lean`: `MulAction.IsPretransitive`,
  `MulAction.exists_smul_eq`. `Mathlib/Algebra/Group/Action/Defs.lean`: `IsCancelSMul`.
  `Mathlib/GroupTheory/GroupAction/Basic.lean`: `isCancelSMul_iff_stabilizer_eq_bot`,
  `IsCancelSMul.stabilizer_eq_bot`.
- `Mathlib/GroupTheory/GroupAction/MultipleTransitivity.lean`:
  `MulAction.IsMultiplyPretransitive`, `MulAction.is_two_pretransitive_iff`,
  `MulAction.isPreprimitive_of_is_two_pretransitive`,
  `SubMulAction.ofStabilizer.isMultiplyPretransitive`.
- `Mathlib/GroupTheory/GroupAction/Primitive.lean`: `MulAction.IsPreprimitive`,
  `MulAction.IsQuasiPreprimitive`, `MulAction.IsQuasiPreprimitive.isPretransitive_of_normal`,
  `MulAction.IsPreprimitive.isQuasiPreprimitive`,
  `MulAction.isCoatom_stabilizer_iff_preprimitive`.
- `Mathlib/GroupTheory/GroupAction/Blocks.lean`: `MulAction.IsBlock`,
  `MulAction.IsBlock.orbit_of_normal`, `MulAction.IsBlock.ncard_dvd_card`,
  `MulAction.IsBlock.inter`, `MulAction.block_stabilizerOrderIso`.
- `Mathlib/GroupTheory/GroupAction/MultiplePrimitivity.lean`: `MulAction.IsMultiplyPreprimitive`,
  `MulAction.isMultiplyPreprimitive_ofStabilizer`,
  `MulAction.isMultiplyPreprimitive_succ_iff_ofStabilizer`, `MulAction.is_zero_preprimitive`.
  `Mathlib/GroupTheory/PGroup.lean`:
  `IsPGroup.center_nontrivial`.
- `Mathlib/GroupTheory/Complement.lean`: `Subgroup.IsComplement'`,
  `Subgroup.isComplement'_stabilizer`.
  `Mathlib/GroupTheory/SemidirectProduct.lean`: `SemidirectProduct`,
  `SemidirectProduct.mulEquivSubgroup`.
- `Mathlib/GroupTheory/GroupAction/ConjAct.lean`: `MulAut.conjNormal`.
  `Mathlib/Algebra/Group/Action/End.lean`: `MulAut.applyMulDistribMulAction`.
  `Mathlib/GroupTheory/Subgroup/Centralizer.lean`: `Subgroup.centralizer`,
  `Subgroup.normal_centralizer`, `Subgroup.normalizerMonoidHom`.
- `Mathlib/GroupTheory/Subgroup/Simple.lean`: `IsSimpleGroup`, which includes nontriviality.
- `Mathlib/LinearAlgebra/AffineSpace/AffineEquiv.lean`: `AffineEquiv.group`,
  `AffineEquiv.linearHom`, `AffineEquiv.constVAdd`, `AffineEquiv.constVAddHom`. Mathlib has no
  action of `P ≃ᵃ[K] P` on `P`; §3.1 supplies it.
- `Mathlib/Algebra/Module/ZMod.lean`: `AddCommGroup.zmodModule`, `AddSubgroup.toZModSubmodule`.
- `Mathlib/RepresentationTheory/Basic.lean`: `Representation.ofDistribMulAction`.
  `Mathlib/RepresentationTheory/Subrepresentation.lean`: `Subrepresentation`.
  `Mathlib/RepresentationTheory/Irreducible.lean`: `Representation.IsIrreducible`, for a
  representation over a field.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/GroupTheory/GroupAction/Transitive.lean`: `TauCeti.stabilizer_eq_bot_of_natCard_eq`.
  `TauCeti/GroupTheory/GroupAction/Free.lean`:
  `TauCeti.MulAction.natCard_dvd_natCard_of_isCancelSMul`.
- `TauCeti/GroupTheory/Perm/Centralizer.lean`: `Subgroup.centralizer_stabilizer_eq_bot`,
  `Subgroup.natCard_centralizer_dvd`, for a transitive subgroup of `Equiv.Perm α`.
- `TauCeti/LinearAlgebra/AffineSpace/AffineEquiv.lean`: `AffineEquiv.semidirectSubgroup`,
  `AffineEquiv.mem_semidirectSubgroup_iff`, `AffineEquiv.apply_eq_linear_add`.
- `TauCeti/GroupTheory/GroupAction/Primitive.lean`: `MulAction.IsPreprimitive.of_le`,
  `TauCeti.MulAction.fixedPoints_stabilizer_eq_singleton`, for a faithful primitive action on a
  nontrivial type and a nontrivial stabilizer.
- `TauCeti/GroupTheory/TrivialIntersection.lean`: `TauCeti.IsTISubgroup`.
  `TauCeti/RepresentationTheory/FrobeniusGroup/Basic.lean`: `TauCeti.frobeniusKernelSubgroup`,
  `TauCeti.frobeniusKernelSubgroup_normal`, `TauCeti.mem_frobeniusKernelSubgroup`,
  `TauCeti.card_frobeniusKernelSubgroup`, for a finite group and a trivial-intersection subgroup.
- `TauCeti/Algebra/Module/ZMod/MulAut.lean`: `TauCeti.mulAutEquivZModLinearEquiv`.
- `TauCeti/GroupTheory/SpecificGroups/Affine/Basic.lean`: `TauCeti.AffineGroup`,
  `TauCeti.affineAction`, `TauCeti.AffineGroup.smul_def`, `TauCeti.card_affineGroup`.
  `TauCeti/GroupTheory/SpecificGroups/Affine/Primitive.lean`:
  `TauCeti.AffineGroup.isMultiplyPretransitive_two`.

### From TauCetiRoadmap.FiniteGroupInvariants

FiniteGroupInvariants states its theorems for finite groups; its definitions carry no finiteness
hypothesis, and this roadmap uses them for arbitrary groups.

- §0.3: `IsMinimalNormal`; `exists_mulEquiv_pi_of_isMinimalNormal`, a minimal normal subgroup of
  a finite group is a direct power of a simple group.
- §0.7: `socle`, the join of the minimal normal subgroups; it is characteristic, and for a finite
  group it is the internal direct product of a subfamily of the minimal normal subgroups.
- §1.5: `IsAlmostSimple` and, for a finite group, `isAlmostSimple_iff`.

## References

- W. Burnside, *Theory of Groups of Finite Order*, 2nd ed., Cambridge University Press, 1911,
  §154.
- P. J. Cameron, *Permutation Groups*, London Mathematical Society Student Texts 45, Cambridge
  University Press, 1999: §1.7 (regular normal subgroups), §1.8 (Theorem 1.6), §4.2, Theorems 4.3
  and 4.4.
- P. J. Cameron, *Finite permutation groups and finite simple groups*, Bull. London Math. Soc.
  13 (1981), 1–22, [doi:10.1112/blms/13.1.1](https://doi.org/10.1112/blms/13.1.1):
  Proposition 5.2.
- J. D. Dixon and B. Mortimer, *Permutation Groups*, Graduate Texts in Mathematics 163, Springer,
  1996: Exercise 1.6.16; Theorem 4.1B (p. 107); §4.2, Lemma 4.2A and Theorem 4.2A (pp. 108–109);
  Theorem 4.3B and Corollary 4.3B (pp. 114–115); §7.2, Theorems 7.2A, 7.2C and 7.2E
  (pp. 213–217).

### Existing formalizations

- [MarotiOrdersOfPrimitiveGroups](https://github.com/mahdi-jfri/MarotiOrdersOfPrimitiveGroups)
  contains Lean proofs of the transitivity of normal subgroups of primitive groups, of the
  semiregularity of centralizers, and of the simple factors of a nonabelian minimal normal
  subgroup, written for its own reduction. Coordinate with its author before integrating code,
  as required by the repository's contribution rules; it is not a dependency of these targets.
