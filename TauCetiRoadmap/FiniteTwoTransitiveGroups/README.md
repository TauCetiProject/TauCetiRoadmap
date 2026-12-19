# Roadmap: the finite 2-transitive groups

**Summary.** A permutation group is *2-transitive* when it carries every ordered pair of distinct
points to every other. By Burnside's theorem a finite 2-transitive group `G` has a unique minimal
normal subgroup `N`, and either `N` is elementary abelian and regular, so that `G` is a group of
affine transformations of a vector space over a prime field (the *affine* case), or `N` is a
nonabelian simple group and `G` lies between `N` and its automorphism group (the *almost simple*
case). The finite 2-transitive groups are known: the list is a consequence of the classification
of finite simple groups, through work of Huppert, Hering, Maillet, Curtis, Kantor, Seitz and
others. This roadmap builds every group on the list as a permutation group, proves that it is
2-transitive, and states the completeness of the list as explicit propositions. It does not prove
completeness.

The list has two parts. In the almost simple case the socle `N` and the number of points are one
of the following.

- The alternating group `A_n` on `n ≥ 5` points.
- `PSL_d(q)` on the `(q^d − 1)/(q − 1)` points of the projective space of dimension `d − 1` over
  the field with `q` elements, for `d ≥ 2` and `(d, q)` not `(2, 2)` or `(2, 3)`.
- The unitary group `PSU_3(q)`, `q ≥ 3`, on the `q³ + 1` isotropic points of a Hermitian form in
  three variables over the field with `q²` elements.
- The Suzuki group `Sz(q)`, `q = 2^(2m+1) ≥ 8`, on `q² + 1` points, and the Ree group `²G₂(q)`,
  `q = 3^(2m+1) ≥ 27`, on `q³ + 1` points.
- The symplectic group `Sp_2m(2)`, `m ≥ 3`, on `2^(m−1)(2^m + 1)` points and on
  `2^(m−1)(2^m − 1)` points: the two kinds of quadratic forms with a given polarization.
- Eleven further cases: `PSL_2(11)` on 11 points; `PSL_2(8)` on 28 points; `A_7` on 15 points;
  the Mathieu groups `M11`, `M12`, `M22`, `M23`, `M24` on 11, 12, 22, 23 and 24 points; `M11` on
  12 points; the Higman–Sims group on 176 points; and the Conway group `Co3` on 276 points.

In every case the socle itself is 2-transitive, except `PSL_2(8)` on 28 points, where the
2-transitive group is the extension of order 1512 by the field automorphisms.

In the affine case `G` consists of the maps `v ↦ hv + b` of a vector space `V` with `p^d`
elements, where `b` runs over `V` and `h` over a group `H` of automorphisms of `V` that is
transitive on the nonzero vectors. Such a group `H` satisfies one of the following.

- `V` is a field `K` and `H` consists of maps `x ↦ a·σ(x)` with `a` a nonzero element and `σ` an
  automorphism of `K`.
- `V` is a vector space over a field `K` and `H` has as a normal subgroup the special linear group
  of `V` (dimension at least two), the symplectic group of an alternating form on `V` (dimension
  at least four), or, in characteristic two and dimension six, the derived group of `G₂(K)`.
- `p^d` is `5²`, `7²`, `11²` or `23²` and `H` has a normal quaternion subgroup of order `8`; or
  `p^d = 3⁴` and `H` has a normal extraspecial subgroup of order `32`.
- `p^d = 2⁴` and `H` is `A_6` or `A_7`; `p^d = 3⁶` and `H` is `SL_2(13)`; or `p^d` is `9²`, `11²`,
  `19²`, `29²` or `59²` and `H` has a normal subgroup isomorphic to `SL_2(5)`.

The headline results are these.

- **The groups exist.** Every group named in the two lists is constructed, with its action, and
  proved 2-transitive of the stated degree, with one exception: for `q ≥ 4` the six-dimensional
  module of `G₂(q)` in characteristic two is not constructed, and the affine list is not shown to
  be attained there. For each almost simple case the roadmap
  proves the exact degree of transitivity of the socle, and the largest degree of transitivity,
  at most the number of points, of a group normalizing it. For example `M12` is 5-transitive
  and not 6-transitive, and no 3-transitive group has socle `PSU_3(q)`.
- **The statements.** The roadmap defines a proposition for the almost simple case and one for
  the affine case, each saying that every finite 2-transitive group of that kind is on the list.
  The almost simple proposition has two forms: one gives the socle with its action up to
  isomorphism of permutation groups, the other only the isomorphism type of the socle and the
  number of points. The roadmap proves that the conjunction of the affine and almost simple
  propositions is equivalent to a single proposition about all finite 2-transitive groups. None
  of these propositions is proved; a user of the classification assumes one of them, as a user of
  the classification of finite simple groups assumes its statement.
- **Consequences.** Assuming the almost simple proposition: a finite 4-transitive group on at least
  four points contains the alternating group of its set of points, or its socle is one of `M11`,
  `M12`, `M23`, `M24` in its action on 11, 12, 23 or 24 points; in particular a finite 6-transitive
  group on at least six points is symmetric or alternating.

[PrimitiveGroupSocles](../PrimitiveGroupSocles/README.md) supplies Burnside's theorem, the
description of affine groups by their linear parts, and the theorem that a regular normal subgroup
of a 2-transitive group is elementary abelian. [SporadicOrders](../SporadicOrders/README.md)
supplies the permutation models of the Mathieu, Higman–Sims and Conway groups, and
[CFSGBasicProperties](../CFSGBasicProperties/README.md) the simplicity of the unitary, Suzuki,
Ree and sporadic socles and the identification of the presented sporadic groups with their
permutation models.
[CFSGStatement](../CFSGStatement/README.md) supplies the index of finite simple groups in which
the socles are named. The Tau Ceti library supplies the special linear, symplectic and unitary
groups over finite fields and the Suzuki groups with their Bruhat decomposition. The Ree groups
are built here from explicit matrices and identified with the Ree groups of the index.

Layer 1 collects the tools: double cosets, sharp transitivity, and three obstructions to higher
transitivity. Layer 2 builds the semilinear groups and the transitive linear groups of the affine
list. Layer 3 treats the infinite families of the almost simple list and Layer 4 the eleven
further cases. Layer 5 defines the table, the propositions, and proves their equivalence and
consequences.

## Conventions

- **Actions and transitivity.** The conventions of PrimitiveGroupSocles are in force: left
  actions `MulAction G Ω`; *transitive* is `MulAction.IsPretransitive`; *`k`-transitive* is
  `MulAction.IsMultiplyPretransitive G Ω k`, which holds vacuously when `Ω` has fewer than `k`
  points; *regular* is the pair `[IsPretransitive G Ω] [IsCancelSMul G Ω]`. A group is *exactly
  `k`-transitive* when it is `k`-transitive and not `(k + 1)`-transitive; no predicate is
  introduced for this.
- **Sharp transitivity.** A group is *sharply `k`-transitive* on `Ω` when it is regular on the
  injections `Fin k ↪ Ω`: `[IsMultiplyPretransitive G Ω k] [IsCancelSMul G (Fin k ↪ Ω)]`.
- **Normal subgroups of permutation groups.** "`G` normalizes `T`" and "`T ⊴ G ≤ Sym(Ω)`" mean:
  `G` acts faithfully on `Ω` and `T` is a normal subgroup of `G`. Two pairs `(T, Ω)` and
  `(T', Ω')` are *isomorphic as permutation groups* when there are a group isomorphism
  `e : T ≃* T'` and a bijection `f : Ω ≃ Ω'` with `f (t • x) = e t • f x`. The isomorphism `e` is
  not required to be compatible with any chosen generators, so two actions of one group that
  differ by an automorphism are isomorphic in this sense.
- **Fields and vectors.** `q = p^e` denotes a prime power and `K` a field with `q` elements; the
  model is Mathlib's `GaloisField p e`, and statements are made for an arbitrary finite field
  where possible. Vectors are functions `Fin n → K`, matrices act on them by `Matrix.mulVec`,
  the nonzero vectors are Tau Ceti's `TauCeti.nonzeroVectors (Fin n) K`, and the projective
  space is Mathlib's `ℙ K (Fin n → K)`
  ([`Projectivization`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/LinearAlgebra/Projectivization/Basic.html#Projectivization)).
- **Linear groups on an additive group.** In the affine case the vector space `V` is a finite
  commutative additive group, and the linear group is a subgroup `H` of `V ≃ₗ[ℤ] V`, the group of
  additive automorphisms of `V` under composition. Mathlib's `AddAut` is the same set with its
  composition written additively, so it has no `Subgroup`; it is not used. A structure of vector
  space over a field `K` on `V` is an instance `Module K V` for the given addition. `H` is
  *transitive on the nonzero vectors* when for all nonzero `v`, `w` there is `h ∈ H` with
  `h v = w`. The group `V ⋊ H` is the group of PrimitiveGroupSocles §3.2 for the ring `ℤ`: the
  affine maps `v ↦ b + h v` of `V` with `h ∈ H`, a subgroup of `V ≃ᵃ[ℤ] V` acting on `V`.
- **Socles named through the classification index.** In the table of §5.1 the socles of the
  unitary, Suzuki, Ree and sporadic rows are the groups `TauCeti.CFSGIndex.Group` of
  CFSGStatement at the corresponding index, so that their finiteness and simplicity are the
  theorems of CFSGBasicProperties. The other socles are Mathlib's `alternatingGroup (Fin n)` and
  `Matrix.ProjectiveSpecialLinearGroup`, and Tau Ceti's symplectic group
  `TauCeti.GLSymplecticFin m (ZMod 2)`. The actions of Layers 3 and 4 are built on concrete
  models: matrix groups, among them the Ree groups `reeGroup m` of §3.5, Tau Ceti's
  `TauCeti.suzukiGroup`, and the permutation models of SporadicOrders. They reach the socles of
  the table through the equivalences named in §5.1.
- **Propositions that are not proved.** The almost simple statement, `AlmostSimpleDegreeStatement`,
  `AffineStatement` and the combined statement of Layer 5 are definitions of propositions. No
  target of this roadmap proves one of them, and no target outside §§5.2 to 5.5 mentions them.
- **Homes.** `TauCeti/GroupTheory/GroupAction/TwoTransitive/` for Layers 1 and 5,
  `TauCeti/LinearAlgebra/SemilinearGroup/` for Layer 2, and
  `TauCeti/GroupTheory/SpecificGroups/TwoTransitive/` for Layers 3 and 4.

## Layer 1: tools for multiple transitivity

### 1.1 Double cosets

For a subgroup `H` of a group `G`, prove: `G` is 2-transitive on `G ⧸ H` if and only if for all
`g, g' ∉ H` there are `h₁, h₂ ∈ H` with `g' = h₁ * g * h₂`; equivalently `G = H ∪ H g H` for
every `g ∉ H`, in terms of Mathlib's `DoubleCoset.doubleCoset g H H`
(`isMultiplyPretransitive_two_quotient_iff`). Route: for a transitive action and a point `a`, the
orbits of `stabilizer G a` on `Ω` correspond to the double cosets of `stabilizer G a` in `G` by
Tau Ceti's `TauCeti.orbitRel_smul_iff_mem_doubleCoset_stabilizer` and
`TauCeti.mem_doubleCoset_iff_mk_mem_orbit`, and a transitive action is 2-transitive exactly when
the stabilizer of a point is transitive on the other points.

Prove the rank-one criterion (the argument of Tits, *Les groupes simples de Suzuki et de Ree*,
§2, after Théorème 3, p. 68). Let `B` and `U` be subgroups of `G` with `U ≤ B`, and let `n ∈ G`
with `n ∉ B` and `G = B ∪ U n B`, that is, every element outside `B` is a product `u * n * b`.
Then `G` is 2-transitive on the left cosets `G ⧸ B`, and `U` is transitive on the cosets other
than `B`. If in addition `u * n * b = u' * n * b'` with `u, u' ∈ U`, `b, b' ∈ B` implies
`u = u'`, then `U` is regular on the cosets other than `B`, and
`Nat.card (G ⧸ B) = 1 + Nat.card U` for finite `U`. The action on `G ⧸ B` is faithful exactly
when `B.normalCore = ⊥`. A decomposition `G = B ∪ B n U` gives `G = B ∪ U n⁻¹ B` by inversion.

*Needs:* Mathlib `DoubleCoset.doubleCoset`, `MulAction.is_two_pretransitive_iff`,
`SubMulAction.ofStabilizer.isMultiplyPretransitive`, `Subgroup.normalCore`; Tau Ceti
`TauCeti.orbitRel_smul_iff_mem_doubleCoset_stabilizer`, `TauCeti.mem_doubleCoset_iff_mk_mem_orbit`,
which give the correspondence between orbits of a stabilizer and double cosets.

**Checks.**

- The symmetric group on three letters and `H` of order `2`: for `g ∉ H` the double coset
  `H g H` has `4` elements, the whole complement of `H`, and the action on three cosets is
  2-transitive.
- The cyclic group of order `4` and `H = ⊥`: `H g H = {g}` is not the whole complement of `H`,
  and the regular action on four points is not 2-transitive.
- `G = SL₂(𝔽_q)`, `B` the upper triangular matrices, `U` the upper unitriangular matrices and
  `n = !![0, 1; −1, 0]`: `G = B ∪ U n B`, the factor `u` of `u * n * b` is unique, and
  `Nat.card (G ⧸ B) = 1 + q`.
- The order of the factors matters for left cosets: from `G = B ∪ B n U` the cosets other than
  `B` are the `b n B` with `b ∈ B`, an orbit of `B`; the statement about `U` needs the factor
  from `U` on the left.

### 1.2 Sharp transitivity and counting

For a group `G` acting on a set `Ω`, prove the following. The first two items count, with
`n = Nat.card Ω`; for `k ≥ 1` their hypothesis `k ≤ n` makes `Ω` finite, and `G` is not assumed
finite. The last three hold for sets of every cardinality: "`Ω` has at least `j` points" is
`(j : ℕ∞) ≤ ENat.card Ω`, the form of Mathlib's `MulAction.isMultiplyPretransitive_of_le'`.

- If `G` is `k`-transitive and `k ≤ n` then `n.descFactorial k ∣ Nat.card G`.
- For `k ≤ n`, a `k`-transitive group `G` is sharply `k`-transitive if and only if
  `Nat.card G = n.descFactorial k` (`isCancelSMul_embedding_iff_natCard`).
- If `Ω` has at least `k` points and `G` acts freely on the injections `Fin k ↪ Ω`, then `G` acts
  faithfully on `Ω` (`faithfulSMul_of_isCancelSMul_embedding`); in particular a sharply
  `k`-transitive group on at least `k` points does.
- If `Ω` has at least `k + 1` points, then for every point `a`, `G` is sharply
  `(k + 1)`-transitive if and only if it is transitive and the stabilizer of `a` is sharply
  `k`-transitive on the other points (`isMultiplyPretransitive_succ_and_isCancelSMul_iff`).
- If `Ω` has at least `k + 2` points and `G` acts freely on the injections `Fin k ↪ Ω`, then `G`
  is not `(k + 1)`-transitive (`not_isMultiplyPretransitive_succ_of_isCancelSMul_embedding`);
  in particular a sharply `k`-transitive group on at least `k + 2` points is not.

*Needs:* Mathlib `MulAction.IsMultiplyPretransitive.index_of_fixingSubgroup_mul`,
`Nat.descFactorial`, `SubMulAction.ofStabilizer.isMultiplyPretransitive`,
`MulAction.isMultiplyPretransitive_of_le'`, `ENat.card`.

**Checks.**

- `PGL₂(K)` is sharply 3-transitive on the projective line (Cameron, *Notes on classical
  groups*, §2.1, Corollary 2.5, pp. 16–17): Tau Ceti's
  `OnePoint.existsUnique_pgl_smul_zero_one_infty_eq`. For `K` with `q` elements its order is
  `(q + 1) q (q − 1)`. For an infinite field `K` the last three items still apply: `PGL₂(K)` is
  faithful on the projective line and is not 4-transitive (`Nat.card` of the projective line is
  `0` there, and the bounds are on `ENat.card`).
- Tau Ceti's `TauCeti.AffineGroup F` is sharply 2-transitive on `F` for every field `F`, and has
  order `q (q − 1)` for a field with `q` elements.
- The alternating group on `n ≥ 3` points is sharply `(n − 2)`-transitive: `n! / 2` is
  `n.descFactorial (n − 2)`. The symmetric group is sharply `(n − 1)`-transitive and also
  `n`-transitive, so the hypothesis of at least `k + 2` points in the last item is needed.
- The orders `7920 = 11 · 10 · 9 · 8` and `95040 = 12 · 11 · 10 · 9 · 8` are those of sharply
  4- and 5-transitive groups of degrees 11 and 12.

### 1.3 Normal subgroups and stabilizers of several points

Let `G` act on `Ω`, let `T` be a normal subgroup of `G`, and let `s` be a finite set of `k`
points. Write `T_s` for `fixingSubgroup T s` and `G_s` for `fixingSubgroup G s`. Prove the
three obstructions.

- **Unequal orbits.** If `G` is `(k + 1)`-transitive, then the orbits of `T_s` on the points
  outside `s` all have the same cardinality (`ncard_orbit_fixingSubgroup_eq`). Route: `G_s` is
  transitive on the points outside `s` and normalizes `T_s`, so it permutes the orbits of `T_s`
  transitively.
- **Regular subgroups of stabilizers.** If `Ω` is finite, `G` is faithful and `(k + 2)`-transitive,
  and `Q` is a subgroup of `T_s` that is normal in `G_s` and regular on the points outside `s`, then
  `Q` is elementary abelian (`commutative_of_regular_of_normal_in_fixingSubgroup`, which needs no
  `T`). The normality holds when `Q` is characteristic in `T_s`, in particular
  when `Q` is `T_s` itself or a normal Sylow subgroup of `T_s`. Route: `G_s` is 2-transitive on the
  points outside `s` with regular normal subgroup `Q`; apply PrimitiveGroupSocles §1.4.
- **Transitive stabilizers.** If `G` is `(k + 2)`-transitive and `T_s` moves some point, then
  `T_s` is transitive on the points outside `s` (`G` need not be faithful). Route: `G_s` is
  2-transitive, hence primitive, on the points outside `s`, and `T_s` is normal in `G_s` and
  does not fix every point there; apply Mathlib's
  `MulAction.IsQuasiPreprimitive.isPretransitive_of_normal`. (That a 2-transitive group is
  primitive, and that a nontrivial normal subgroup `N` of a faithful primitive group `G`
  satisfies `N G_α = G` for the stabilizer `G_α` of a point, so is transitive, are in Cameron,
  *Notes on classical groups*, §2.3, p. 20, the second in the proof of Theorem 2.7.)

*Needs:* PrimitiveGroupSocles §1.4; Mathlib `fixingSubgroup`,
`SubMulAction.ofFixingSubgroup`, `SubMulAction.ofFixingSubgroup.isMultiplyPretransitive`,
`MulAction.isPreprimitive_of_is_two_pretransitive`,
`MulAction.IsQuasiPreprimitive.isPretransitive_of_normal`.

**Checks.**

- The Mathieu group `M22` on 22 points: the stabilizer of three points has order `48` and orbits
  of sizes `3` and `16` on the other 19 points, so no group normalizing `M22` is 4-transitive.
- The Mathieu group `M11` on 11 points: the stabilizer of three points is a quaternion group of
  order `8`, regular on the other 8 points, so no group normalizing `M11` is 5-transitive. The
  first obstruction does not apply here, since `M11` is sharply 4-transitive and the stabilizer
  of four points has seven orbits of size `1`.
- `PSL₂(q)` for odd `q ≥ 5` on the projective line: the stabilizer of two points is cyclic of
  order `(q − 1)/2` with two orbits of that size on the other `q − 1` points. The orbits are
  equal, as they must be because `PGL₂(q)` is 3-transitive; they are not one orbit, so by the
  third obstruction no group normalizing `PSL₂(q)` is 4-transitive.

### Examples

For `G = PGL₂(K)` and `B` the image of the upper triangular matrices, §1.1 gives the
2-transitivity on the projective line and §1.2 the order.

### Dependencies

PrimitiveGroupSocles §1.4; Mathlib's multiple transitivity, primitivity and double cosets.

## Layer 2: semilinear groups and transitive linear groups

### 2.1 The semilinear group

For a field `K` and a `K`-module `V`, define `semilinearGroup K V : Subgroup (V ≃ₗ[ℤ] V)`, the
additive automorphisms `f` of `V` for which there is a ring automorphism `σ` of `K` with
`f (c • v) = σ c • f v` for all `c`, `v`, the invertible semilinear maps of Cameron, *Notes on
classical groups*, §1.3, pp. 8–9. This is the group `ΓL(V)`. Prove:

- It contains the image of `V ≃ₗ[K] V` under the embedding `linearToInt K V` into `V ≃ₗ[ℤ] V`,
  the group `GL(V)`, as a normal subgroup.
- If `V ≠ 0` the automorphism `σ` is unique, `f ↦ σ` is a homomorphism
  `semilinearGroup K V →* RingAut K` with kernel `GL(V)`, and it is surjective when `V` is free:
  for `V = (Fin n → K)` the maps `v ↦ σ ∘ v` split it.
- For `K` with `p^e` elements and `V ≠ 0`,
  `Nat.card (semilinearGroup K V) = e * Nat.card (V ≃ₗ[K] V)` (`natCard_semilinearGroup`). When
  `V` has infinite dimension both groups are infinite and both sides are `0`.
- The scalar multiplications by nonzero elements of `K` form a normal subgroup of
  `semilinearGroup K V`.
- Define `specialLinearInt K V`, the group `SL(V)` as a subgroup of `V ≃ₗ[ℤ] V`, to be the image
  under `linearToInt K V` of the kernel of `LinearEquiv.det : (V ≃ₗ[K] V) →* Kˣ`. It is the image
  of Mathlib's `SpecialLinearGroup K V`, whose elements are the linear automorphisms of
  determinant one, and for `V = (Fin n → K)` it is the image of
  `Matrix.SpecialLinearGroup (Fin n) K` acting by `Matrix.mulVec`; prove both. It is a normal
  subgroup of `semilinearGroup K V` (`specialLinearInt_le_semilinearGroup`).
- For `V` of finite dimension at least two, the normalizer in `V ≃ₗ[ℤ] V` of `SL(V)` is
  `semilinearGroup K V` (`normalizer_specialLinearInt`). Route: the
  additive span of `SL(V)` in the endomorphisms of `V` is the ring of all `K`-linear
  endomorphisms, whose centre is `K`.
- `semilinearGroup K V` acts on `ℙ K V` through Mathlib's `Projectivization.map`; define
  `PΓL(V)` as the image in `Equiv.Perm (ℙ K V)`. For `V` of dimension at least two the kernel of
  the action is the group of scalar multiplications, and the image of `SL(V)` is a normal
  subgroup of `PΓL(V)` isomorphic to the quotient of `SL(V)` by its centre.

*Needs:* Mathlib `RingAut`, `LinearEquiv`, `AddEquiv.toIntLinearEquiv`, `SpecialLinearGroup`,
`Projectivization.map`, `frobenius`, `GaloisField`.

**Checks.**

- For `K = 𝔽₄` and `V = K`: `GL(V)` has order `3` and `ΓL(V)` has order `6`, the whole of
  `(V ≃ₗ[ℤ] V) ≃ GL₂(𝔽₂)`.
- For `K = 𝔽₉` and `V = K`: `ΓL(V)` has order `8 · 2 = 16`, a subgroup of index `3` in
  `(V ≃ₗ[ℤ] V) ≃ GL₂(𝔽₃)`, of order `48`.
- For `V = 0` every pair `(f, σ)` satisfies the condition, and `σ` is not unique when `K` has a
  nontrivial automorphism: the homomorphism to `RingAut K` needs `V ≠ 0`.
- For a prime field `K` the only ring automorphism is the identity and `ΓL(V) = GL(V)`.

### 2.2 One-dimensional semilinear groups

Let `K` be a finite field with `q = p^e` elements, regarded as a vector space over itself. Prove:

- `semilinearGroup K K` is the group of maps `x ↦ a * σ x` with `a ≠ 0` and `σ ∈ RingAut K`
  (`mem_semilinearGroup_self_iff`, which holds for every field), of order `(q − 1) e`; write it
  `ΓL₁(K)`. The order is the product of the orders of `Kˣ`, cyclic of order `q − 1`, and of
  `RingAut K`, cyclic of order `e` (Cameron, *Notes on classical groups*, §1.2, Theorem 1.5(b)
  and (c), p. 5).
- The multiplications by nonzero elements form a cyclic normal subgroup, regular on the nonzero
  elements of `K`. Every subgroup of `ΓL₁(K)` containing it is transitive on the nonzero elements.
- **Normalizer of a Singer cycle.** The normalizer in `K ≃ₗ[ℤ] K` of the group of multiplications
  by nonzero elements is `ΓL₁(K)` (`normalizer_range_toModuleAut`, which holds for every field).
- `K ⋊ ΓL₁(K)`, the group `AΓL₁(K)` of maps `x ↦ a * σ x + b`, is 2-transitive on `K` of order
  `q (q − 1) e`, and its subgroup of maps `x ↦ a * x + b` is sharply 2-transitive and is
  isomorphic, as a permutation group, to Tau Ceti's `TauCeti.AffineGroup K`.
- A subgroup `H` of `V ≃ₗ[ℤ] V`, for `V` a finite additive group with more than one element,
  lies in `ΓL₁(K)` for some field structure `K` on `V` (a field `K` with a `Module K V` of
  dimension one) if and only if `H` normalizes a cyclic subgroup of `V ≃ₗ[ℤ] V` that leaves no
  subgroup of `V` other than `0` and `V` invariant. Route: by Schur's lemma the subring generated
  by such a cyclic group is a field over which `V` has dimension one.

*Needs:* §2.1; Mathlib `frobenius`, `isCyclic_of_injective_ringHom` (behind Mathlib's instance
`IsCyclic Kˣ` for finite `Kˣ`); Tau Ceti
`TauCeti.AffineGroup`, `TauCeti.card_affineGroup`.

**Checks.**

- `ΓL₁(𝔽₄)` has order `6` and `AΓL₁(𝔽₄)` has order `24`: it is the symmetric group on four
  points, which is 4-transitive.
- `ΓL₁(𝔽₉)` has order `16`. It contains a quaternion group of order `8`, regular on the eight
  nonzero elements, in addition to the cyclic group of multiplications.
- `ΓL₁(𝔽₂₅)` has order `48`, and its transitive subgroups have orders `24`, `24` and `48`.
- Not every subgroup of `ΓL₁(K)` is transitive: the subgroup of order `2` generated by the
  Frobenius map of `𝔽₄` fixes `1`.

### 2.3 The special linear and symplectic groups

Prove, for a field `K`:

- **Transport to coordinates.** For `V` of finite dimension `n` over `K` and a basis of `V`, the
  induced isomorphism `V ≃ₗ[K] (Fin n → K)` carries `SL(V)` onto the image of
  `Matrix.SpecialLinearGroup (Fin n) K`. For `V` of finite dimension with a nondegenerate
  alternating `K`-bilinear form `B`, the dimension is even, say `2m`, and there is a basis in
  which `B` has the matrix `TauCeti.JFin m K` (Tau Ceti
  `LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J`, after reindexing); the induced
  isomorphism carries the isometry group of `B` onto the image of `TauCeti.GLSymplecticFin m K`.
  Statements about `SL(V)` and about isometry groups below are proved in coordinates and moved
  along these two isomorphisms.
- For `n ≥ 2`, `Matrix.SpecialLinearGroup (Fin n) K` is transitive on the nonzero vectors of
  `Fin n → K`. Hence every subgroup `H` of `V ≃ₗ[ℤ] V` with `SL(V) ≤ H`, for `V` of finite
  dimension at least two over `K`, is transitive on the nonzero vectors
  (`exists_mem_specialLinearInt_apply_eq`).
- Every subgroup `H` of `V ≃ₗ[ℤ] V` containing the isometry group of a nondegenerate alternating
  bilinear form on a finite-dimensional `V ≠ 0` is transitive on the nonzero vectors. Route: in
  coordinates this is Tau Ceti's `TauCeti.GLSymplecticFin.exists_mulVec_eq`, the transitivity of
  `TauCeti.GLSymplecticFin m K` on the nonzero vectors of `Fin (m + m) → K` for `m ≥ 1`.
- For `V` of finite dimension at least two with a nondegenerate alternating `K`-bilinear form, the
  normalizer in `V ≃ₗ[ℤ] V` of the isometry group of the form is contained in
  `semilinearGroup K V`: its elements are the semilinear maps that multiply the form by a scalar
  and twist it by the field automorphism. Route: as in §2.1, the additive span of the isometry
  group, which contains the symplectic transvections, is the ring of all `K`-linear
  endomorphisms.
- For finite `K` with `q` elements, `n ≥ 2` and `m ≥ 1`, the stabilizer of a nonzero vector in
  `SL_n(K)` has order `Nat.card (SL_n(K)) / (q^n − 1)`, and in `Sp_2m(K)` it has order
  `Nat.card (Sp_2m(K)) / (q^(2m) − 1)`.
- For `m ≥ 2`, `TauCeti.GLSymplecticFin m K` is transitive on the ordered pairs `(v, w)` with
  `ω v w = 1`, and on the ordered pairs of linearly independent vectors with `ω v w = 0`, a case
  of Witt's lemma (Cameron, *Notes on classical groups*, §3.6, Theorem 3.15, p. 44). Route:
  extend the pair to a symplectic basis (Tau Ceti
  `LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J`).
- For `K = ZMod 2`, the group `AGL_d(2) = V ⋊ GL(V)` is 3-transitive on `2^d` points
  (PrimitiveGroupSocles §3.1), and for `d ≥ 3` it is not 4-transitive.

*Needs:* PrimitiveGroupSocles §3.1; Mathlib `Matrix.SpecialLinearGroup`; Tau Ceti
`TauCeti.nonzeroVectors`, `TauCeti.isPretransitive_nonzeroVectors`, `TauCeti.GLSymplecticFin`,
`TauCeti.GLSymplecticFin.exists_mulVec_eq`.

**Checks.**

- `SL₁(K)` is trivial and is not transitive on the nonzero elements of `K` when `K` has more than
  two elements: the bound `n ≥ 2` is needed.
- `SL₂(𝔽₃)` has order `24` and the stabilizer of a nonzero vector has order `24 / 8 = 3`.
- `Sp₄(𝔽₂)` has order `720` and is transitive on `15` nonzero vectors, with stabilizers of order
  `48`.
- In `AGL₃(2)` the four points `0, e₁, e₂, e₁ + e₂` form an affine plane and `0, e₁, e₂, e₃` do
  not, so no affine map carries one quadruple to the other.

### 2.4 The exceptional transitive linear groups

Each item concerns explicit groups of matrices over a prime field or over `𝔽₉`. Prove:

- **Quaternion normalizers.** For an odd prime `p` and `x, y` in `ZMod p` with `x² + y² = −1`,
  the matrices `!![0, −1; 1, 0]` and `!![x, y; y, −x]` generate a subgroup `R` of `GL₂(ZMod p)`
  isomorphic to `QuaternionGroup 2`. For `p ∈ {3, 5, 7, 11, 23}`, with `(x, y)` equal to
  `(1, 1)`, `(0, 2)`, `(2, 3)`, `(1, 3)`, `(2, 8)`, its normalizer has order `24 (p − 1)` and is
  transitive on the `p² − 1` nonzero vectors. For every odd prime `p`, a subgroup of
  `GL₂(ZMod p)` of order `24 (p − 1)` can be transitive on the nonzero vectors only if `p + 1`
  divides `24`.
- **The extraspecial normalizer.** In `GL₂(ZMod 3)` let `Q` be the quaternion group above and
  `D` the group of order `8` generated by `!![0, 1; 1, 0]` and `!![1, 0; 0, −1]`. The Kronecker
  products `a ⊗ 1` and `1 ⊗ d` with `a ∈ Q`, `d ∈ D` generate a subgroup `R` of `GL₄(ZMod 3)` of
  order `32`, with centre and derived subgroup `{1, −1}` and with eleven elements of order two.
  Its normalizer `N` has order `3840`, `N ⧸ R` is isomorphic to the symmetric group on five
  letters, and `N` is transitive on the `80` nonzero vectors. A subgroup `H` with `R ≤ H ≤ N` is
  transitive on the nonzero vectors if and only if `5` divides the order of `H ⧸ R`; up to
  conjugacy in `N` there are five such `H`, of orders `160`, `320`, `640`, `1920` and `3840`.
- **`SL₂(5)` normalizers.** For `q ∈ {11, 19, 29, 59}` let `A = !![0, −1; 1, 0]` and let `B` be
  the matrix over `ZMod q` of the table of data below. Then `A² = B³ = (A * B)⁵ = −1`, the
  subgroup `S` of `SL₂(ZMod q)` generated by `A` and `B` has order `120`, and the product of `S`
  with the scalar matrices has order `60 (q − 1)` and is transitive on the `q² − 1` nonzero
  vectors. `S` is isomorphic to `SL₂(ZMod 5)` by `A ↦ !![0, −1; 1, 0]`, `B ↦ !![0, −1; 1, 1]`.
- **`SL₂(5)` over the field with nine elements.** Model `𝔽₉` inside the `4 × 4` matrices over
  `ZMod 3` as the subring `(ZMod 3)[J]` of the nine matrices `a + b J`, for the matrix `J` of the
  data below, with `J² = −1`. The centralizer of `J` is the ring of the `2 × 2` matrices over
  `𝔽₉ = (ZMod 3)[J]`, of dimension eight over `ZMod 3`, and a `4 × 4` matrix over `ZMod 3`
  commuting with `J` is read as such a matrix. The matrices `A` and
  `B` of the data commute with `J`, satisfy `A² = B³ = (A * B)⁵ = −1`, and generate a subgroup
  `S` of `GL₄(ZMod 3)` of order `120`, isomorphic to `SL₂(ZMod 5)` by the same assignment as
  above. `S` has two orbits of size `40` on the `80` nonzero vectors. With the matrix `Z` of the
  data, which commutes with `J` and has order `8`, the group generated by `S` and `Z` has order
  `480` and is transitive on the nonzero vectors.
- **Regular examples.** For each of the seven pairs `(5², SL₂(3))`, `(7², 2·S₄)`,
  `(11², C₅ × SL₂(3))`, `(11², SL₂(5))`, `(23², C₁₁ × 2·S₄)`, `(29², C₇ × SL₂(5))` and
  `(59², C₂₉ × SL₂(5))` there is a subgroup of `GL₂(ZMod p)` of the stated isomorphism type that
  is regular on the nonzero vectors; here `2·S₄` is the normalizer of the quaternion group in
  `SL₂(ZMod p)`, of order `48` for `p = 7` and `p = 23`, and the cyclic factors consist of scalar
  matrices. None of them lies in `ΓL₁(K)` for a field structure on the vector space. These are
  the stabilizers of the seven exceptional sharply 2-transitive groups (Dixon–Mortimer, §7.6 and
  Table 7.1; Huppert–Blackburn III, Chapter XII, Theorems 9.4 and 9.8).
- **`A₆` and `A₇` in dimension four.** Over `ZMod 2`, the matrices

  `!![1,1,1,1; 0,0,1,1; 1,0,1,0; 0,1,0,0]` and `!![1,1,0,0; 1,0,0,0; 0,0,1,1; 0,0,1,0]`

  have orders `7` and `3` and generate a subgroup of `GL₄(ZMod 2)` isomorphic to
  `alternatingGroup (Fin 7)`, and the matrices

  `!![0,0,0,1; 1,1,1,1; 0,1,0,0; 0,0,1,0]` and `!![1,1,0,0; 1,0,0,0; 1,1,1,1; 0,1,1,0]`

  have orders `5` and `3` and generate a subgroup isomorphic to `alternatingGroup (Fin 6)`. Both
  subgroups are transitive on the `15` nonzero vectors, and the first is 2-transitive on them.
- **`SL₂(13)` in dimension six.** Over `ZMod 3`, the matrices

  `!![1,1,0,2,1,1; 2,1,2,0,0,2; 0,1,1,0,2,1; 0,0,1,0,0,0; 0,0,0,1,0,0; 0,0,0,0,1,0]` and
  `!![1,0,0,0,1,1; 1,0,0,0,0,0; 1,2,1,1,0,2; 1,1,0,2,1,2; 2,0,2,0,2,0; 0,1,0,0,0,0]`

  both have order `26` and generate a subgroup of `GL₆(ZMod 3)` isomorphic to
  `Matrix.SpecialLinearGroup (Fin 2) (ZMod 13)`, of order `2184`, transitive on the `728`
  nonzero vectors.

- **`PSU₃(3)` in dimension six.** Over `ZMod 2`, the matrices

  `!![0,1,0,1,1,1; 0,0,1,0,0,1; 1,1,0,0,1,1; 0,0,1,0,0,0; 0,1,0,0,0,0; 0,0,0,1,0,0]` and
  `!![0,0,1,1,0,0; 1,0,0,0,0,0; 1,1,1,0,1,1; 0,0,0,1,1,1; 0,0,0,1,0,0; 0,0,0,0,1,0]`

  have orders `8` and `4`, their product has order `8`, and they generate a subgroup of
  `GL₆(ZMod 2)` of order `6048`, transitive on the `63` nonzero vectors and isomorphic to the
  group `SU₃(3)` of §3.3, which has trivial centre.

Each isomorphism above is given by its values on two generators, and is proved by the same
route: the subgroup of the product of the two groups generated by the two pairs (generator,
image) has the order of each factor, by the stabilizer chains of SporadicOrders Layer 0 on the
disjoint union of the two sets acted on, so it is the graph of an isomorphism. The remaining
isomorphisms are:

- for `A₇`: the first matrix maps to `c[3, 2, 4, 5, 6, 1, 0]` and the second to `c[4, 3, 2]`
  in `alternatingGroup (Fin 7)`;
- for `A₆`: the first matrix maps to `c[3, 5, 1, 4, 0]` and the second to `c[3, 2, 0]` in
  `alternatingGroup (Fin 6)`;
- for `SL₂(13)`: the first matrix maps to `!![12, 3; 0, 12]` and the second to
  `!![10, 9; 1, 1]` in `Matrix.SpecialLinearGroup (Fin 2) (ZMod 13)`, and the group has order
  `2184`;
- for `PSU₃(3)`: with `𝔽₉ = (ZMod 3)[i]`, `i² = −1`, and the Hermitian form of §3.3, the first
  matrix maps to `!![2i, 1+i, 2+i; i, 1+2i, i; 2+2i, 1, 2]` and the second to
  `!![1+i, 2, 2+2i; 2+2i, 1+2i, 2i; 2, 2, 2]` in `SU₃(3)`.

**Data.** The matrices `B` for `SL₂(5) ≤ SL₂(ZMod q)`:

| `q` | `B` |
| --- | --- |
| `11` | `!![0, 2; 5, 1]` |
| `19` | `!![2, 16; 1, 18]` |
| `29` | `!![2, 7; 12, 28]` |
| `59` | `!![2, 28; 2, 58]` |

The matrices over `ZMod 3` for the field with nine elements:

- `J = !![0,2,0,0; 1,0,0,0; 0,0,0,2; 0,0,1,0]`
- `A = !![0,0,2,0; 0,0,0,2; 1,0,0,0; 0,1,0,0]`
- `B = !![0,2,0,2; 1,0,1,0; 1,0,1,1; 0,1,2,1]`
- `Z = !![1,2,0,0; 1,1,0,0; 0,0,1,2; 0,0,1,1]`

In every item of this section the orbit statements hold both for the action on column vectors
by `Matrix.mulVec` and for the action on row vectors by `Matrix.vecMul`: a finite group of
matrices has the same number of orbits on the two, and the orbit sizes stated here are the same
for both. *Needs:* §3.3 for the item on `PSU₃(3)`; SporadicOrders Layer 0 for the
isomorphisms; Mathlib `QuaternionGroup`, `Matrix.GeneralLinearGroup`,
`Matrix.SpecialLinearGroup`, `Matrix.kroneckerMap`, `alternatingGroup`; Tau Ceti
`TauCeti.nonzeroVectors`.

**Checks.**

- For `p = 13` the quaternion normalizer has order `288`, not divisible by `168`, and has orbits
  of sizes `72` and `96` on the nonzero vectors. For `p = 23` it has order `528 = 23² − 1` and is
  regular.
- For `p = 3` the quaternion normalizer is all of `GL₂(ZMod 3)`, of order `48`.
- For `q = 31`, with `A` as above and `B = !![0, 15; 2, 1]` over `ZMod 31`, one has
  `A² = B³ = (A * B)⁵ = −1`, the group `S` generated by `A` and `B` has order `120`, and its
  normalizer in `GL₂(ZMod 31)`, the product of `S` with the scalar matrices, has order `1800` and
  orbits of sizes `360` and `600` on the `960` nonzero vectors. For `q = 59` the product of `S`
  with the scalar matrices has order `3480 = 59² − 1` and is regular.
- The matrix `diag(1, 1, 0, 0)` over `ZMod 3` commutes with `J` and is an idempotent other than
  `0` and `1`, so the centralizer of `J` is not a field.
- `2184 = 3 · 728`: the stabilizer of a nonzero vector in the `SL₂(13)` of the last item has
  order `3`.
- The subgroup of `GL₄(ZMod 2)` of order `2520` has index `8` in `GL₄(ZMod 2)`, of order `20160`.

### 2.5 Affine 2-transitive groups

For each group `H` of §§2.2 to 2.4 that is transitive on the nonzero vectors, `V ⋊ H` is
2-transitive on `V` by PrimitiveGroupSocles §3.2. Prove in addition:

- `V ⋊ H` is 3-transitive if and only if `H` is 2-transitive on the nonzero vectors
  (PrimitiveGroupSocles §1.3). This holds for `H = ⊤` with `V` an elementary abelian 2-group,
  and for `H` the group `A₇` of §2.4 on `2⁴` points (these two are the affine groups among the
  3-transitive groups of the list in Kantor, *Homogeneous designs and geometric lattices*, §5,
  proof of Theorem 3, p. 73). It fails for `H ≤ semilinearGroup K V` with
  `K` of more than two elements and `V` of dimension at least two over `K`, since `H` permutes
  the lines of `V`; for `H ≤ ΓL₁(K)` with `K` of more than four elements, since `(q − 1) e` is
  less than `(q − 1)(q − 2)`; for `H` the symplectic group of dimension at least four over
  `ZMod 2`, since it preserves the form; and for `H` the group `A₆` of §2.4.
- `V ⋊ H` is 4-transitive on a set of at least four points only for four points
  (PrimitiveGroupSocles §1.4).
- A finite sharply 2-transitive group on at least two points is of the form `V ⋊ H` with `H` regular
  on the nonzero vectors. Route: by PrimitiveGroupSocles §5.1 its minimal normal subgroup is
  regular, because a nonabelian simple minimal normal subgroup would be primitive and not regular
  with trivial two-point stabilizers, which the Frobenius kernel excludes.
- If `V` has `2⁶` elements and `H ≤ V ≃ₗ[ℤ] V` has a normal subgroup `N` isomorphic to the group
  of the index `²A₂(3)`, of order `6048`, then `H` is not 2-transitive on the nonzero vectors.
  Route: otherwise `63 · 62` divides the order of `H`, so `H` has an element `h` of order `31`.
  Conjugation by `h` is the identity on `N`: for each `p ∈ {2, 3, 7}` the number of Sylow
  `p`-subgroups of `N` divides `6048 = 2⁵ · 3³ · 7` and is prime to `31`, so `h` normalizes one of
  them, `P`; the orbits of `h` on `P` have size `1` or `31`, so `h` centralizes `P` when `P` has
  order `27` or `7`, and also when `P` has order `32`: `N` has an element of order `8`, so `P`
  has one, the Sylow 2-subgroups being conjugate, and the `31` elements of `P` other than `1` do
  not all have the same order. (The group of the index `²A₂(3)` is `PSU₃(3)` by the
  identification of §3.3, `PSU₃(3)` is `SU₃(3)` because the centre has order `gcd(3, 4) = 1`,
  and `SU₃(3)` contains `h(a)` of §3.3, of order `8` for `a` a generator of the units of `𝔽₉`.)
  The three Sylow subgroups generate `N`, so `h` centralizes `N`. The vectors fixed by `h`
  form a subgroup of `V`, of order a power of `2`, and the number of nonzero ones is congruent
  to `63` modulo `31`, so it is `1`, `32` or `63`; it is not `32`, since `33` is not a power of
  `2`, and not `63`, since `h` is not the identity. So `h` fixes exactly one nonzero vector `v`.
  Since `N` commutes with `h`, it fixes `v`, and a normal subgroup of a transitive group that
  fixes one nonzero vector fixes all, so `N` is trivial.

*Needs:* §§1.2, 2.2 to 2.4, 3.3; PrimitiveGroupSocles §§1.3, 1.4, 3.2, 5.1; Mathlib `Sylow`,
`exists_prime_orderOf_dvd_card`; Tau Ceti `TauCeti.IsTISubgroup`,
`TauCeti.frobeniusKernelSubgroup_normal`.

**Checks.**

- The group `V ⋊ A₇` on `16` points has order `16 · 2520 = 40320` and is 3-transitive:
  `16 · 15 · 14 = 3360` divides `40320`, with quotient `12`, the order of the stabilizer of two
  nonzero vectors in `A₇`.
- `V ⋊ A₆` on `16` points is 2-transitive and not 3-transitive: `A₆` has order `360`, not
  divisible by `15 · 14`.
- In degree `25` the groups `H = SL₂(5)` and `H = GL₂(5)`, of orders `120` and `480`, and the
  quaternion normalizer of order `96` give 2-transitive groups `V ⋊ H`; only a group `H` of order
  `24` can give a sharply 2-transitive one.

### Examples

For degree `3⁴` the constructions of this layer give 2-transitive groups `V ⋊ H` with `H` in
`ΓL₁(𝔽₈₁)`, with `H ⊇ SL₂(𝔽₉)`, with `H ⊇ SL₄(𝔽₃)`, with `H ⊇ Sp₄(𝔽₃)`, with `H` between the
extraspecial group `R` and its normalizer, and with `H` normalizing `SL₂(5)`.

### Dependencies

Layer 1; §3.3 for the last items of §§2.4 and 2.5; PrimitiveGroupSocles Layers 1, 3 and 5;
SporadicOrders Layer 0; Tau Ceti's linear and symplectic groups.

## Layer 3: the infinite families of almost simple 2-transitive groups

For each family the targets are: the action and its degree; 2-transitivity; the exact degree of
transitivity of the socle; and the largest `k`, at most the number of points, for which some group
normalizing the socle is `k`-transitive. The bound on `k` is needed because, by the convention on
`k`-transitivity, every action is `k`-transitive for `k` greater than the number of points.
Simplicity of the socle is cited from its owner, except for the symplectic
groups of §3.6, where it is proved.

### 3.1 Alternating groups

For `n ≥ 5`, `alternatingGroup (Fin n)` acts on `Fin n`. It is `(n − 2)`-transitive (Mathlib
`alternatingGroup.isMultiplyPretransitive`), not `(n − 1)`-transitive (Mathlib
`Equiv.Perm.eq_top_of_isMultiplyPretransitive`), and simple (Mathlib
`alternatingGroup.isSimpleGroup`). It is normal in `Equiv.Perm (Fin n)` (Mathlib
`alternatingGroup.normal`), so its normalizer there is the whole symmetric group
(`Subgroup.normalizer_eq_top`), which is `k`-transitive for every `k`. This section has no target
of its own: the row `alternating n` of §5.1 cites these declarations.

**Checks.** For `n = 5` the alternating group has order `60 = 5 · 4 · 3`, is sharply
3-transitive, and is not 4-transitive.

### 3.2 Projective special linear groups

Let `K` be a field with `q` elements and `d ≥ 2`. The group
`Matrix.ProjectiveSpecialLinearGroup (Fin d) K` acts faithfully on `ℙ K (Fin d → K)` (Mathlib),
and `Nat.card (ℙ K (Fin d → K)) = (q^d − 1)/(q − 1)` by Mathlib's `Projectivization.card''`.
Prove (Cameron, *Notes on classical groups*, §2.1, Theorem 2.4, p. 16, and Exercise 2.4, p. 18,
which characterizes the 3-transitive cases):

- The action is 2-transitive, from Mathlib's 2-transitivity of the special linear group on the
  projective space; this holds over every field
  (`isMultiplyPretransitive_two_projectiveSpecialLinearGroup`).
- For `d = 2` the action is isomorphic to the action on the projective line `OnePoint K` of Tau
  Ceti, and `PGL₂(K)` is sharply 3-transitive there. `PSL₂(K)` is 3-transitive if and only if
  `q` is even, and it is sharply 3-transitive in that case.
- For `d ≥ 3` the stabilizer in `PSL_d(K)` of two points has exactly two orbits on the other
  points: the `q − 1` other points of the line through them and the points off that line. So
  `PSL_d(K)` is exactly 2-transitive, and by §1.3 no group normalizing it is 3-transitive. That
  `PSL_d(K)` is not 3-transitive for `d ≥ 3` holds over every field, since it preserves
  collinearity and a line has at least three points
  (`not_isMultiplyPretransitive_three_projectiveSpecialLinearGroup`).
- For `d = 2` and `q ≥ 5` no group normalizing `PSL₂(K)` is 4-transitive on the `q + 1`
  points. Route: for odd `q ≥ 5` use the third obstruction of §1.3. For even `q ≥ 8` the
  stabilizer `G_{ab}` of two points in such a group acts faithfully on the group of order `q`
  that is regular on the points other than `a`, and normalizes the cyclic group of order `q − 1`
  there; by §2.2 it has order at most `(q − 1) e`, which is less than `(q − 1)(q − 2)`.
- For `q = 4` the group `PΓL₂(𝔽₄)` on five points is the symmetric group, and `PSL₂(𝔽₄)` on five
  points is isomorphic as a permutation group to the alternating group on five points.
- **The dual action.** `PSL_d(K)` acts on the hyperplanes of `Fin d → K`, that is, on the
  projective space of the dual. The inverse transpose automorphism (Tau Ceti
  `Matrix.GeneralLinearGroup.inverseTranspose`) carries the action on points to the action on
  hyperplanes, so the two are isomorphic as permutation groups. For `d ≥ 3` they are not
  isomorphic as `PSL_d(K)`-sets (Tau Ceti
  `TauCeti.conj_smul_lineStabilizer_ne_hyperplaneStabilizer` for the stabilizers in `GL_d(K)`,
  and the same argument for those in `PSL_d(K)`).
- `PΓL_d(K)` of §2.1 contains `PSL_d(K)` as a normal subgroup, of index `gcd(d, q − 1) · e` for
  `q = p^e`.

Simplicity for `(d, q) ∉ {(2, 2), (2, 3)}` is Tau Ceti's
`Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_three_le_card` and
`Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard`. *Needs:* §§1.2, 1.3, 2.1,
2.2; Mathlib `Mathlib/LinearAlgebra/Projectivization/Action.lean`; Tau Ceti
`OnePoint.instIsMultiplyPretransitivePGL`, `OnePoint.existsUnique_pgl_smul_zero_one_infty_eq`,
`TauCeti.lineStabilizer`, `TauCeti.hyperplaneStabilizer`.

**Checks.**

- `PSL₂(𝔽₇)` has order `168` and degree `8`; `8 · 7 · 6 = 336` does not divide `168`, so it is
  not 3-transitive. `PSL₂(𝔽₈)` has order `504 = 9 · 8 · 7` and is sharply 3-transitive.
- `PSL₃(𝔽₂)` has order `168` on `7` points; the stabilizer of two points has order `4`, fixes
  the third point of their line and is regular on the other four points.
- `PSL₂(𝔽₂)` and `PSL₂(𝔽₃)` are 2-transitive on `3` and `4` points and solvable, of orders `6`
  and `12`: the excluded pairs are in the affine case.
- `PΓL₂(𝔽₉)` has order `1440 = 10 · 9 · 8 · 2` and is 3-transitive on ten points;
  `10 · 9 · 8 · 7` does not divide `1440`.

### 3.3 Unitary groups in dimension three

Let `q` be a prime power, `K` a field with `q²` elements, `x ↦ x̄ = x^q`, and `φ` the Hermitian
form `φ(u, v) = u₁ v̄₃ + u₂ v̄₂ + u₃ v̄₁` on `Fin 3 → K`. Let `SU₃(q)` be the group of matrices of
determinant one preserving `φ` and `PSU₃(q)` its quotient by its centre. Tau Ceti's finite
special unitary group in rank two, the fixed subgroup of
`TauCeti.ValidLieTypeIndex.galoisFieldTwistedFrobenius`, is the group of determinant-one
isometries of the form with the signed reversal Gram matrix; the two groups are conjugate in
`GL₃(K)` because any two nondegenerate Hermitian forms on a space over `K` are isometric
(PotentialAutomorphyDworkMotivesPartII §0.7). Write `Q⁻` for the group of the transposes of
the matrices `t_{α,β}` below, and `h(a) = diag(a, ā/a, ā⁻¹)` for `a ≠ 0`; the `h(a)` form the
group `H` of diagonal matrices of `SU₃(q)`, of order `q² − 1`. Let `Ω` be the set
of points `⟨u⟩` of `ℙ K (Fin 3 → K)` with `φ(u, u) = 0`. Prove (Dixon–Mortimer, §7.7,
pp. 248–250):

- `Ω` consists of `⟨(1, 0, 0)⟩` and the points `⟨(α, β, 1)⟩` with `α + ᾱ + β β̄ = 0`, so
  `Nat.card Ω = q³ + 1`.
- For `α + ᾱ + β β̄ = 0` the matrix `t_{α,β} = !![1, −β̄, α; 0, 1, β; 0, 0, 1]` lies in `SU₃(q)`.
  These matrices form a group `Q` of order `q³`, which fixes `⟨(1, 0, 0)⟩` and is regular on the
  other points of `Ω`. `Q` is not commutative.
- `Q⁻` is contained in `SU₃(q)`, fixes `⟨(0, 0, 1)⟩` and is regular on the other points of `Ω`.
  Hence the subgroup `L` generated by `Q` and `Q⁻` is 2-transitive on `Ω`, and so are `SU₃(q)`
  and `PSU₃(q)`; the action of `PSU₃(q)` is faithful.
- For `q ≥ 3` and Tau Ceti's group `TauCeti.fixedSubgroup (d.galoisFieldTwistedFrobenius 2)`, `d`
  the index `²A₂(q)`, the orbit of `⟨(1, 0, 0)⟩` is the set of isotropic points of its form, has
  `q³ + 1` points, and the group is 2-transitive and not 3-transitive on it
  (`isMultiplyPretransitive_two_specialUnitaryGroup`). Route: transport the previous items along
  the conjugation of the two forms; 3-transitivity would need `(q³ + 1) q³ (q³ − 1)` to divide
  the order of the image of the group in the permutations of the orbit. That order divides the
  order `q³ (q² − 1)(q³ + 1)` of the group, so `q³ − 1` would divide `q² − 1`, which is smaller
  and positive.
- The stabilizer in `SU₃(q)` of the two points `⟨(1, 0, 0)⟩` and `⟨(0, 0, 1)⟩` is `H`, so
  `SU₃(q) = L · H` and `Nat.card SU₃(q) = q³ (q² − 1)(q³ + 1)`, in agreement with
  PotentialAutomorphyDworkMotivesPartII §0.5. The centre of `SU₃(q)` is its group of scalar
  matrices, of order `gcd(3, q + 1)`.
- **Generation.** `SU₃(q)` is generated by `Q` and `Q⁻`. Route: it suffices that `H ≤ L`. For
  `t = t_{α,β} ≠ 1`, one has `α ≠ 0`, and there are unique `s, s' ∈ Q⁻` with `s * t * s'`
  exchanging `⟨(1, 0, 0)⟩` and `⟨(0, 0, 1)⟩`: `s` carries `t ⟨(0, 0, 1)⟩` to `⟨(1, 0, 0)⟩`, and
  `s'` carries `⟨(1, 0, 0)⟩` to `t⁻¹ ⟨(0, 0, 1)⟩`. A matrix of `SU₃(q)` exchanging these two
  points is antidiagonal, and the entry of `s * t * s'` in the first row and third column is
  `α`, so `s * t * s' = n(α)`, the antidiagonal matrix with entries `α`, `−ᾱ/α`, `ᾱ⁻¹` from the
  top right. Then `n(α) * n(α₀)⁻¹ = h(α/α₀)` lies in `L`, and every nonzero `α` occurs, because
  `α + ᾱ = −β β̄` has a solution `β` for every `α`.
- **Perfectness.** For `q ≥ 3`, `SU₃(q)` is perfect, so the derived central quotient of
  `SU₃(q)` is `PSU₃(q)`. Route: `h(a) * t_{α,β} * h(a)⁻¹ = t_{a^(q+1) α, a^(2q−1) β}`. If
  `a^(q+1) ≠ 1`, then `h(a)` fixes no element of `Q` other than `1`, so `t ↦ h(a) t h(a)⁻¹ t⁻¹`
  is injective on the finite set `Q`, hence onto, and `Q` consists of commutators. A generator
  `a` of `Kˣ`, of order `q² − 1`, has `a^(q+1) ≠ 1` exactly when `q ≥ 3`. The same holds for
  `Q⁻`, and generation concludes.
- `Q` is the normal Sylow `p`-subgroup of the stabilizer of `⟨(1, 0, 0)⟩` in `PSU₃(q)`. By the
  second obstruction of §1.3, no group normalizing `PSU₃(q)` on `Ω` is 3-transitive.

For `q ≥ 3`, `PSU₃(q)` is simple: it is the group of the index `²A₂(q)` of CFSGStatement, through
Tau Ceti's `TauCeti.TypeALieIndex.specialUnitaryEquivFixedPoints`, and its simplicity is
CFSGBasicProperties T2. *Needs:* §§1.1, 1.3;
PotentialAutomorphyDworkMotivesPartII §§0.5, 0.7; Tau Ceti
`TauCeti.ValidLieTypeIndex.galoisFieldTwistedFrobenius`, `TauCeti.fixedSubgroup`,
`TauCeti.ValidLieTypeIndex.mem_fixedSubgroup_galoisFieldTwistedFrobenius_iff`,
`TauCeti.TypeALieIndex.specialUnitaryEquivFixedPoints`; CFSGBasicProperties T2.

**Checks.**

- `q = 2`: `Ω` has `9` points and `PSU₃(2)` has order `72`. It is 2-transitive and solvable, and
  belongs to the affine case; `Q` is the quaternion group.
- `q = 3`: `Ω` has `28` points and `PSU₃(3)` has order `27 · 8 · 28 = 6048`; the stabilizer of
  two points has order `8`.
- `q = 4`: `Ω` has `65` points and `PSU₃(4)` has order `64 · 15 · 65 = 62400`; the stabilizer of
  two points has order `15`, with orbits of sizes `3, 15, 15, 15, 15` on the other `63` points.
- The equation `α + ᾱ = 0` has `q` solutions in `K`, so for each of the `q²` values of `β` there
  are `q` values of `α`: `q³` matrices `t_{α,β}`.

### 3.4 Suzuki groups

For `m ≥ 1` and `q = 2^(2m+1)`, the Suzuki group is Tau Ceti's `TauCeti.suzukiGroup m`, a
subgroup of `GL₄(K)` for `K = GaloisField 2 (2m+1)`, with its subgroup
`TauCeti.Suzuki.borelSubgroupOf m` and Weyl element `TauCeti.Suzuki.weylOf m`. Prove (Cameron,
*Notes on classical groups*, §7.2, Theorem 7.4 and the remarks after it, p. 80):

- `TauCeti.suzukiGroup m` is 2-transitive on the cosets of `TauCeti.Suzuki.borelSubgroupOf m`, by
  §1.1 from Tau Ceti's Bruhat decomposition `TauCeti.Suzuki.mem_borelSubgroupOf_or_mem_doubleCoset`,
  and the action is faithful (`TauCeti.Suzuki.normalCore_borelSubgroupOf`)
  (`isMultiplyPretransitive_two_suzukiGroup`).
- The unipotent subgroup `Q`, Tau Ceti's `TauCeti.Suzuki.unipotentSubgroupOf m`, is the normal
  Sylow 2-subgroup of the Borel subgroup; it has order `q²`, is not commutative, and is regular
  on the cosets other than the Borel subgroup. The Borel subgroup has order `q² (q − 1)`. Hence
  there are `q² + 1` points and `Nat.card (TauCeti.suzukiGroup m) = q² (q² + 1)(q − 1)`
  (`natCard_suzukiGroup_quotient_borelSubgroupOf`, `natCard_suzukiGroup`).
- The action is isomorphic to the action of `TauCeti.suzukiGroup m` on the orbit in
  `ℙ K (Fin 4 → K)` of the point fixed by the Borel subgroup, the Suzuki–Tits ovoid.
- The stabilizer of two points is cyclic of order `q − 1`, and by the second obstruction of §1.3
  no group normalizing the Suzuki group on these points is 3-transitive; in particular the
  Suzuki group is not (`not_isMultiplyPretransitive_three_suzukiGroup`).

Simplicity is Tau Ceti's `TauCeti.Suzuki.isSimpleGroup_suzukiGroup`. *Needs:* §§1.1, 1.3; Tau Ceti
`TauCeti.suzukiGroup`, `TauCeti.Suzuki.borelSubgroupOf`, `TauCeti.Suzuki.weylOf`,
`TauCeti.Suzuki.mem_borelSubgroupOf_or_mem_doubleCoset`,
`TauCeti.Suzuki.normalCore_borelSubgroupOf`, `TauCeti.Suzuki.isSimpleGroup_suzukiGroup`,
`TauCeti.Suzuki.unipotentSubgroupOf`.

**Checks.**

- `m = 1`: `q = 8`, `65` points, order `64 · 65 · 7 = 29120`; the stabilizer of two points has
  order `7` and nine orbits of size `7` on the other `63` points. The orbits are equal, so the
  first obstruction of §1.3 does not apply; the second does, because `Q` is not commutative.
- `m = 0` is excluded: the corresponding group of order `20` on five points is the affine group
  of `ZMod 5`.

### 3.5 Ree groups

For `m ≥ 0` let `q = 3^(2m+1)`, `θ = 3^m` and `K = GaloisField 3 (2m+1)`, so that
`x^(3θ²) = x` for every `x` in `K`. Define, for `t, u, v` in `K`, the upper unitriangular matrix
`x(t, u, v)`, the matrix `reeRoot m t u v`, with rows

1. `1`, `t^θ`, `−u^θ`, `(tu)^θ − v^θ`, `−u − t^(3θ+1) − (tv)^θ`,
   `−v − (uv)^θ − t^(3θ+2) − t^θ u^(2θ)`, `N(t, u, v)`;
2. `0`, `1`, `t`, `u^θ + t^(θ+1)`, `−t^(2θ+1) − v^θ`, `−u^(2θ) + t^(θ+1) u^θ + t v^θ`,
   `v + tu − t^(2θ+1) u^θ − (uv)^θ − t^(3θ+2) − t^(θ+1) v^θ`;
3. `0`, `0`, `1`, `t^θ`, `−t^(2θ)`, `v^θ + (tu)^θ`, `u + t^(3θ+1) − (tv)^θ − t^(2θ) u^θ`;
4. `0`, `0`, `0`, `1`, `t^θ`, `u^θ`, `(tu)^θ − v^θ`;
5. `0`, `0`, `0`, `0`, `1`, `−t`, `u^θ + t^(θ+1)`;
6. `0`, `0`, `0`, `0`, `0`, `1`, `−t^θ`;
7. `0`, `0`, `0`, `0`, `0`, `0`, `1`;

where `N(t, u, v) = t^θ v − u^(θ+1) + t^(4θ+2) − v^(2θ) − t^(3θ+1) u^θ − (tuv)^θ`. For `λ ≠ 0`
let `h(λ)`, the matrix `reeTorus m λ`, be the diagonal matrix with entries `λ^θ`, `λ^(1−θ)`,
`λ^(2θ−1)`, `1`, `λ^(1−2θ)`, `λ^(θ−1)`, `λ^(−θ)`, and let `r`, the matrix `reeWeyl m`, be the
matrix with `−1` on the antidiagonal and `0` elsewhere.
These matrices, and the multiplication law below, are those of Kemper, Lübeck and Magaard,
*Matrix generators for the Ree groups `²G₂(q)`*, where `x(t, u, v)` is written `x_S(t, u, v)`
and `r` is written `n`; they are the generators of the matrix group `Ree(q)` of the GAP library
(file `grp/ree.gi`).
Define `reeGroup m`, a subgroup of `GL₇(K)`, as the subgroup generated by all `x(t, u, v)`, all
`h(λ)` and `r`. Write `U` for the set of the `x(t, u, v)`, `T` for the set of the `h(λ)`,
`∞ = ⟨e₁⟩` and `0 = ⟨e₇⟩` for the points of `ℙ K (Fin 7 → K)` spanned by the first and last
basis vectors, and `Ω` for the set consisting of `∞` and the points `x(t, u, v) • 0`, spanned by
the last columns of the matrices `x(t, u, v)`. Prove:

- **The root group.** `x(t, u, v) * x(t', u', v') =
  x(t + t', u + u' − t t'^(3θ), v + v' − t' u + t t'^(3θ+1) − t² t'^(3θ))` (`reeRoot_mul`), and
  `x(t, u, v)⁻¹ = x(−t, −u − t^(3θ+1), −v − tu + t^(3θ+2))`. Hence `U` is a subgroup of order
  `q³`; its centre is the set of the `x(0, 0, v)`; the `x(0, u, v)` form a commutative normal
  subgroup of order `q²`; and `U` is not commutative.
- **The torus.** `h` is a homomorphism, injective on `Kˣ`, so `T` is cyclic of order `q − 1`;
  `h(λ) * x(t, u, v) * h(λ)⁻¹ = x(λ^(2−3θ) t, λ^(3θ−1) u, λ v)`; `r² = 1`; and
  `r * h(λ) * r = h(λ⁻¹)`. Hence `B = U · T` is a subgroup of order `q³ (q − 1)`, with `U`
  normal in it.
- **The norm.** `N(t, u, v) = 0` only for `t = u = v = 0` (`reeRoot_zero_six_eq_zero_iff`: `N` is
  the entry of `x(t, u, v)` in the first row and last column), and `N` takes every nonzero value.
  Write `σ` for the automorphism `x ↦ x^(3θ)` of `K`; then `σ (σ x) = x³` and `σ (x^θ) = x`.
  The route has four steps. The scaling law of step 1 and the expression of `N(1, u, v)` in
  step 3 are identities in `K`, which use `x^q = x`; the later identities of step 3 are
  polynomial identities over `ZMod 3`.
  1. *Reduction.* `N(λ^(2−3θ) t, λ^(3θ−1) u, λ v) = λ^(2θ) N(t, u, v)` for `λ ≠ 0`, and `3θ − 2`
     is prime to `q − 1`, because `q − 1 = θ (3θ − 2) + (2θ − 1)`,
     `3θ − 2 = (2θ − 1) + (θ − 1)` and `2θ − 1 = 2 (θ − 1) + 1`. So `λ ↦ λ^(2−3θ)` is a
     bijection of `Kˣ`, and it suffices to treat `t = 0` and `t = 1`.
  2. *The case `t = 0`.* `N(0, u, v) = −u^(θ+1) − v^(2θ)`. If it vanishes with `v ≠ 0`, then
     `−1 = u^(θ+1) / v^(2θ)` is a square, since `θ + 1` is even; but `−1` is not a square in
     `K`, because `q ≡ 3` modulo `4`. If `v = 0` then `u = 0`.
  3. *The case `t = 1`.* Put `a = u^θ`, `b = v^θ`, `s = b + a − a²`, `c = σ a`, `S = σ s`,
     `k = a (a + 1)` and `e = c + (a + 1)³`. Then
     `N(1, u, v) = S − s² + k s + c² − c − a c + a³ − a⁴ − a + 1`; call this `F`, and suppose
     `F = 0`. Applying `σ` to `F = 0` gives `(S + c² + c)² = s³ + e²`, and `F = 0` gives
     `S + c² + c = s² − k s + (a − 1) e`. Substituting,
     `((a + 1) e + s (s − (a + 1)²)) * (a e + s (s − a²)) = 0`. The expression `F` is unchanged
     when `(a, c)` is replaced by `(−a − 1, −c − 1)`, which exchanges the two factors, so one
     may assume `a e = s (a² − s)`. If `a = 0`, then `s = 0` and `c = 0`, so `F = 1`. If `a ≠ 0`,
     put `ρ = −s − a²`. The assumption becomes `ρ² = −a (c + 1)`, and `F = 0` becomes
     `σ ρ = −a ρ − c + 1`. Applying `σ` to the first and using the second,
     `(a ρ + c − 1)² = −c (a³ + 1)`, which simplifies to `a ρ (c − 1) = (c + 1)² − a³`. Squaring
     and eliminating `ρ²` gives `(a³ + c + 1) * (a³ + (c + 1)³) = 0`. If `a³ = −c − 1`, applying
     `σ` gives `c³ = −a³ − 1`, hence `a⁹ = a³`; if `a = −c − 1`, applying `σ` gives
     `c = −a³ − 1`, hence `a³ = a`. In both cases `a` lies in the prime field, `c = a`, and
     `a = −a − 1`, so `a = c = 1`. Then `ρ² = 1`, so `σ ρ = ρ`, while `σ ρ = −a ρ − c + 1 = −ρ`:
     a contradiction.
  4. *Surjectivity.* `N(t, 0, 0) = t^(4θ+2)` takes every nonzero square, because `2θ + 1` is
     prime to `q − 1`; `N(0, 0, v) = −v^(2θ)` takes every nonzero non-square, because `−1` is
     not a square in `K`.
- **The rank-one relation.** For `(t, u, v) ≠ 0` let `c` be the last column of `x(t, u, v)` and
  put `φ(t, u, v) = (t', u', v')` with `t' = (−c₂/c₁)^(3θ)`, `u' = (c₃/c₁ − t'^(θ+1))^(3θ)`,
  `v' = ((t' u')^θ − c₄/c₁)^(3θ)`; here `c₁ = N(t, u, v)`. Then `r • (x(t, u, v) • 0) =
  x(φ(t, u, v)) • 0`, and, writing `x = x(t, u, v)`, `x' = x(φ(x))` and
  `x'' = x(φ(x⁻¹))⁻¹`, one has `r * x * r = x' * h((−N(t, u, v))^(−3θ)) * r * x''`.
- **The action.** `Ω` has `q³ + 1` points and is invariant under `reeGroup m`; it is the orbit
  of `∞`. `U` fixes `∞` and is regular on the other points, and `r` exchanges `∞` and `0`, so
  `reeGroup m` is 2-transitive on `Ω` (`isMultiplyPretransitive_two_reeGroup`, which states the
  number of points and the failure of 3-transitivity as well). By the rank-one relation,
  `reeGroup m = B ∪ U r B`, the stabilizer of `∞` is `B`, the stabilizer of `∞` and `0` is `T`,
  the action on `Ω` is faithful, and `Nat.card (reeGroup m) = q³ (q³ + 1)(q − 1)`
  (`natCard_reeGroup`).
- **No higher transitivity.** `U` is the normal Sylow 3-subgroup of `B` and is not commutative,
  so by the second obstruction of §1.3 no group normalizing `reeGroup m` on `Ω` is 3-transitive.
- **Perfectness.** For `m ≥ 1`, `reeGroup m` is perfect; this is a statement about the matrix
  group, proved from its own relations. Route: let `λ` generate `Kˣ`. Since
  `3θ − 2` is prime to `q − 1`, and `gcd(3θ − 1, q − 1) = 2` (`q − 1 = θ (3θ − 1) + (θ − 1)`,
  `3θ − 1 = 3 (θ − 1) + 2`, and `θ − 1` is even), which is less than `q − 1` because `m ≥ 1`,
  none of `λ^(2−3θ)`, `λ^(3θ−1)`, `λ` is `1`, so by the torus law `h(λ)` commutes with no
  element of `U` other than `1`. Then `x ↦ h(λ) x h(λ)⁻¹ x⁻¹` is injective on the finite set
  `U`, hence onto, and `U` consists of commutators; so does `r U r`. The subgroup `L` generated
  by `U` and `r U r` is normalized by `U`, `T` and `r`. By the rank-one relation
  `h((−N(t, u, v))^(−3θ)) * r` lies in `L` for every `(t, u, v) ≠ 0`, and `N` takes every
  nonzero value, so `h(μ) * r ∈ L` for every `μ ≠ 0`; hence `T ≤ L`, `r ∈ L` and
  `L = reeGroup m`.
- **The generators in the carrier.** Let `F̄` be the algebraic closure of `ZMod 3`, fix an
  embedding of `K` in `F̄`, and read the matrices of `reeGroup m` over `F̄`. Let `C` be the group
  `TauCeti.G2ShortRoot.PrimeField.points F̄` of points of Tau Ceti's short-root carrier of type
  `G₂`, a subgroup of `GL₇(F̄)`, and `τ` its special isogeny, which on matrices is the map
  `Matrix.g2SpecialIsogeny` of signed `2 × 2` minors
  (`TauCeti.G2ShortRoot.PrimeField.coe_specialIsogeny`). Let `Φ = τ^(2m+1)`, an endomorphism of
  `C`, and let `H` be its group of fixed points; for `m ≥ 1` these are the Steinberg
  endomorphism `TauCeti.ReeG2LieIndex.steinberg` of the index `reeG2 m` and
  `TauCeti.ReeG2LieIndex.FixedPoints` (`TauCeti.ReeG2LieIndex.steinberg_def`,
  `TauCeti.ReeG2LieIndex.halfFrobenius_def`). Let `D = diag(1, 1, 1, −1, −1, 1, −1)`, so that
  `D⁻¹ = D`. Call the matrices `TauCeti.G2ShortRoot.crossUnipotentMatrix a b c d e f` *normal
  forms*. Every normal form over `F̄` lies in `C`: it is a product of the points
  `crossUnipotentMatrix s 0 0 0 0 0` and `crossUnipotentMatrix 0 s 0 0 0 0` of the two positive
  simple root subgroups
  (`TauCeti.G2ShortRoot.PrimeField.coe_rootSubgroupPoints_inl_zero_eq_crossUnipotentMatrix`,
  `TauCeti.G2ShortRoot.PrimeField.coe_rootSubgroupPoints_inl_one_eq_crossUnipotentMatrix`), by
  the product formula `TauCeti.G2ShortRoot.crossUnipotentMatrix_mul_crossUnipotentMatrix` and
  the argument of Tau Ceti's
  `TauCeti.G2ShortRoot.PrimeField.comap_upperUnitriangularGroup_eq_closure`, which uses an
  element `l` of `F̄` with `l³ − l ≠ 0`. Prove, for every `m ≥ 0`:
  1. `D * x(t, u, v) * D` is the normal form with `a = t^θ`, `b = t`, `c = −u^θ`,
     `d = (tu)^θ − v^θ`, `e = u + t^(3θ+1) + (tv)^θ` and
     `f = −v − (uv)^θ − t^(3θ+2) − t^θ u^(2θ)`. It is fixed by `Φ`, by the formula for `τ`.
  2. `h(λ)` commutes with `D` and is the point `(λ^θ, λ)` of the weight torus
     `TauCeti.G2ShortRoot.PrimeField.weightTorusPoints`, the diagonal matrix with entries `s₀`,
     `s₁/s₀`, `s₀²/s₁`, `1`, `s₁/s₀²`, `s₀/s₁`, `1/s₀` at `(s₀, s₁) = (λ^θ, λ)`. Since `τ`
     carries the point `(s₀, s₁)` to `(s₁, s₀³)` (Tau Ceti
     `TauCeti.G2ShortRoot.PrimeField.specialIsogeny_weightTorusPoints`), `Φ` carries it to
     `(s₁^θ, s₀^(3θ))`, and `h(λ)` is fixed by `Φ`.
  3. With `x_i` and `y_i` the root subgroups `TauCeti.G2ShortRoot.PrimeField.rootSubgroupPoints`
     at `.inl i` and `.inr i`, and `n_i = x_i(1) * y_i(−1) * x_i(1)`, one has
     `D * r * D = (n₀ * n₁)³ = (n₁ * n₀)³`, and `τ` exchanges `n₀` and `n₁`
     (`TauCeti.G2ShortRoot.PrimeField.specialIsogeny_rootSubgroupPoints`). So `D * r * D` lies in
     `C` and is fixed by `Φ`.

  Hence `g ↦ D * g * D` is an injective homomorphism from `reeGroup m` into `H`.
- **The Ree group of the index.** For `m ≥ 1`, with `hv` the validity of the index `reeG2 m`,
  `reeGroup m` is isomorphic to the group `TauCeti.CFSGIndex.Group (.lie ⟨.reeG2 m, hv⟩)` of the
  classification index (`nonempty_mulEquiv_reeGroup`), which is the derived subgroup of `H`
  modulo the centre of that derived subgroup. Route: it suffices that the homomorphism
  `g ↦ D * g * D` of the previous item is onto `H`; then `H` is perfect, because `reeGroup m`
  is, and its centre is trivial, because a nontrivial central subgroup of the 2-transitive
  group `reeGroup m` would be regular on `Ω`, hence elementary abelian of order `q³ + 1` by
  PrimitiveGroupSocles §1.4, while `q³ + 1` is not a prime power; so the derived subgroup of
  `H` modulo its centre is `H`. That the homomorphism is onto follows from three statements
  about `H`, in which `B_H` and `U_H` are the groups of upper triangular and of upper
  unitriangular matrices in `H`, `T_H` is the group of points of the weight torus in `H`, and
  `w₀ = (n₀ * n₁)³`:

  - (S1) `U_H` has order `q³`;
  - (S2) `B_H = U_H T_H`, and `T_H` is the set of the points `(λ^θ, λ)` with `λ ∈ Kˣ`;
  - (S3) `H = B_H ∪ U_H * w₀ * B_H`.

  Indeed `D U D ≤ U_H` has `q³` elements, so `U_H = D U D`; `T_H = T`; and `w₀ = D * r * D`.
  The twisted root group, the Borel subgroup and the Bruhat cells of the fixed points of this
  carrier, and the statements on `C` they rest on, belong to CFSGBasicProperties §5.1; (S1) to
  (S3) are the form in which this route uses them, for the Borel subgroup of upper triangular
  points, and no target of this roadmap is a statement about the structure of `C` or of `H`.
  They are reached on this carrier as follows. Write `B_C`, `U_C` for the upper triangular and
  upper unitriangular elements of `C` and `T_C` for the points of the weight torus;
  `t(s₀, s₁)` for the point `(s₀, s₁)` of the weight torus; `e₁, …, e₇` for the basis vectors;
  `Q(v) = v₁ v₇ − v₂ v₆ + v₃ v₅ − v₄²`; `W` for the set of twelve matrices consisting of the
  alternating products of `n₀` and `n₁` with at most five factors (the empty product `1`, and
  five beginning with each of `n₀` and `n₁`) and of `w₀`; and `E` for the subgroup of `C`
  generated by `T_C` and the four root subgroups. The elements of `U_C` are the normal forms
  (`TauCeti.G2ShortRoot.PrimeField.preservesG2Cross_of_mem_points`,
  `TauCeti.G2ShortRoot.eq_crossUnipotentMatrix_of_preservesG2Cross`); `B_C` is generated by
  `T_C`, `x₀` and `x₁` (`TauCeti.G2ShortRoot.PrimeField.comap_upperTriangularGroup_eq_closure`);
  and every element of `C` preserves the cross product of `TauCeti.G2ShortRoot.crossOperator`
  and the form `Q` (`TauCeti.G2ShortRoot.PrimeField.preservesDualForm_of_mem_points`: with `M`
  the matrix of `TauCeti.G2ShortRoot.invariantDualForm` it gives `g * M * gᵀ = M`, hence
  `gᵀ * M⁻¹ * g = M⁻¹`, and over `F̄` the matrix `M⁻¹` is the negative of the matrix of the
  polar form `Q(v + w) − Q(v) − Q(w)`, which determines `Q` because `2` is invertible).
  1. *(S1).* Let `U′` be the normal forms with `a = b = 0` and `U″` those with
     `a = b = c = e = 0`. By the product formula, `U_C ⊇ U′ ⊇ U″` is a central series of `U_C`,
     and `(a, b)` on `U_C`, `(c, e)` on `U′`, `(d, f)` on `U″` are homomorphisms to `F̄ × F̄`
     with kernels `U′`, `U″`, `1`. The map `τ` carries normal forms to normal forms and
     preserves `U′` and `U″`, acting on the three quotients by `(a, b) ↦ (b, a³)`,
     `(c, e) ↦ (−e, −c³)` and `(d, f) ↦ (f, d³)`; so `Φ` acts by `(a, b) ↦ (b^θ, a^(3θ))`,
     `(c, e) ↦ (−e^θ, −c^(3θ))` and `(d, f) ↦ (f^θ, d^(3θ))`. A fixed pair has second coordinate
     `y` with `y^q = y` and first coordinate determined by it, so each quotient has at most `q`
     fixed points and there are at most `q³` fixed normal forms.
  2. *(S2).* An upper triangular element of `C` is uniquely the product of an upper
     unitriangular element of `C` and a point of the weight torus (Tau Ceti
     `TauCeti.G2ShortRoot.PrimeField.existsUnique_weightTorusPoints_isUpperUnitriangular`); `Φ`
     preserves both kinds of factor, so both factors of a fixed element are fixed. A point
     `(s₀, s₁)` is fixed exactly when `s₀ = s₁^θ` and `s₁ = s₀^(3θ)`, that is, `s₁^q = s₁` and
     `s₀ = s₁^θ`.
  3. *Rank one.* `n₀ * t(s₀, s₁) * n₀⁻¹ = t(s₁/s₀, s₁)` and
     `n₁ * t(s₀, s₁) * n₁⁻¹ = t(s₀, s₀³/s₁)`; `n₀² = t(−1, 1)` and `n₁² = t(1, −1)`;
     `n_i * x_i(s) * n_i⁻¹ = y_i(−s)`; for `s ≠ 0`,
     `y₀(s) = x₀(s⁻¹) * t(−s⁻¹, 1) * n₀ * x₀(s⁻¹)` and
     `y₁(s) = x₁(s⁻¹) * t(1, −s⁻¹) * n₁ * x₁(s⁻¹)`; and `n_i` normalizes the group `U_i` of the
     normal forms with `a = 0` (for `i = 0`) or `b = 0` (for `i = 1`), a normal subgroup of
     `U_C` with `U_C = U_i * x_i(F̄)`:
     `n₀ * crossUnipotentMatrix 0 b c d e f * n₀⁻¹ =
     crossUnipotentMatrix 0 (−e) (−d) c b (f − c d − b e)` and
     `n₁ * crossUnipotentMatrix a 0 c d e f * n₁⁻¹ = crossUnipotentMatrix c 0 (−a) d f (−e)`.
  4. *The twelve monomial matrices.* Each element of `W` has one nonzero entry in each row and
     column, and the twelve permutations of the coordinates so obtained are pairwise distinct.
     Each `w ∈ W` normalizes `T_C`, and `n_i * w ∈ W * T_C`: if the word `w` begins with `n_i`
     this is because `n_i² ∈ T_C` and the remaining word normalizes `T_C`, and `w₀` has a word
     beginning with either of `n₀`, `n₁`, because `(n₀ * n₁)³ = (n₁ * n₀)³`. For `w ∈ W` and
     `i ∈ {0, 1}`: if `w ≠ w₀` and the word `w` does not begin with `n_i`, then
     `w⁻¹ * x_i(s) * w ∈ U_C` for all `s`; otherwise `w = n_i * w′`, where `w′ ∈ W` is the word
     left after deleting the first factor `n_i`, and `w′⁻¹ * x_i(s) * w′ ∈ U_C` for all `s`.
  5. *The union of the cells.* `E` is the union `S` of the twelve double cosets
     `B_C * w * B_C`, `w ∈ W`: `S` lies in `E`, contains the generators of `E` by step 3, and
     is closed under left multiplication by `B_C`, so it suffices that `n_i * S ⊆ S`. By step
     3, `n_i * B_C * w ⊆ B_C * n_i * x_i(F̄) * w * B_C`. In the first case of step 4,
     `n_i * x_i(s) * w = n_i * w * (w⁻¹ * x_i(s) * w)` lies in `B_C * (n_i * w) * B_C`. In the
     second, `n_i * x_i(s) * w = (n_i * x_i(s) * n_i) * w′`, and
     `n_i * x_i(s) * n_i = y_i(−s) * n_i²` lies in `B_C ∪ B_C * n_i * x_i(F̄) * T_C` by step 3,
     so `n_i * x_i(s) * w` lies in `B_C * w′ * B_C ∪ B_C * n_i * x_i(F̄) * w′ * B_C`, and the
     first case applies to `w′`.
  6. *`C = E`.* (a) `E` is transitive on the lines `⟨v⟩` with `Q(v) = 0`. The last column of
     the normal form with parameters `a, b, c, d, e, f` is
     `(af − ce + d², abd − cd − be + f, ad − e, d, ab − c, a, 1)`, and for `v` with `Q(v) = 0`
     and `v₇ = 1` the parameters `a = v₆`, `b = 0`, `c = −v₅`, `d = v₄`, `e = v₄ v₆ − v₃`,
     `f = v₂ − v₄ v₅` give the column `v`; so `⟨v⟩` is in `U_C • ⟨e₇⟩`. If `v₇ = 0` and `j < 7`
     is the last index with `v_j ≠ 0`, then `j ≠ 4`, because `Q(v) = −v₄²` when
     `v₅ = v₆ = v₇ = 0`; for `i = 0` when `j ∈ {1, 3, 6}` and `i = 1` when `j ∈ {2, 5}` the
     coordinate `j + 1` of `y_i(1) • v` is `v_j`; repeating, `⟨v⟩` is in `E • ⟨e₇⟩`. Since `w₀`
     exchanges `⟨e₁⟩` and `⟨e₇⟩` and `Q(e₁) = 0`, the orbit `C • ⟨e₁⟩` is `E • ⟨e₁⟩`. (b) The
     stabilizer of `⟨e₁⟩` in `C` lies in `E`. An element `g` of it preserves the kernel
     `Z = ⟨e₁, e₂, e₃⟩` of `v ↦ e₁ × v`. The elements `x₁(s)` and `y₁(s)` fix `e₁`, preserve `Z`
     and act on `Z ⧸ ⟨e₁⟩`, in the basis `e₂, e₃`, by `!![1, s; 0, 1]` and `!![1, 0; s, 1]`, so
     for some `p` in the group they generate `p * g` preserves `⟨e₁, e₂⟩`: if the entry of `g`
     in the third row and second column is `0` take `p = 1`; otherwise, after replacing `g` by
     `x₁(1) * g` if its entry `α` in the second row and second column is `0`, take
     `p = y₁(−β/α)` with `β` the entry in the third row and second column. Then `p * g`
     preserves `⟨e₁⟩`, `⟨e₁, e₂⟩`, `Z` and their orthogonal spaces for the polar form of `Q`,
     which are `⟨e₁, …, e₆⟩`, `⟨e₁, …, e₅⟩` and `⟨e₁, …, e₄⟩`; so it is upper triangular, and
     lies in `B_C ≤ E`. (c) For `g ∈ C` choose `h ∈ E` with `h • ⟨e₁⟩ = g • ⟨e₁⟩`; then
     `h⁻¹ * g` is in the stabilizer, so `g ∈ E`.
  7. *The cells are disjoint.* `B_C * w * B_C` and `B_C * w′ * B_C` are disjoint for `w ≠ w′` in
     `W`: for a `7 × 7` matrix and `1 ≤ i, j ≤ 7`, the rank of the block of rows `i` to `7`
     and columns `1` to `j` is unchanged by left and right multiplication by invertible upper
     triangular matrices, and for a matrix with one nonzero entry in each row and column these
     ranks determine the permutation.
  8. *(S3).* `Φ` preserves `B_C` and `U_C`, exchanges `n₀` and `n₁`, and fixes `w₀`. So `Φ`
     maps `B_C * w * B_C` into `B_C * w̃ * B_C`, with `w̃ ∈ W` obtained from `w` by exchanging
     `n₀` and `n₁`, and by steps 4 and 7 these two cells are equal only for `w = 1` and
     `w = w₀`. By steps 5 and 6 an element `g` of `H` therefore lies in `B_C`, hence in `B_H`,
     or in `B_C * w₀ * B_C = U_C * w₀ * B_C`. There the factorization `g = u * w₀ * b` with
     `u ∈ U_C`, `b ∈ B_C` is unique, because `w₀⁻¹ * U_C * w₀` consists of lower unitriangular
     matrices; `Φ g = Φ u * w₀ * Φ b` is another such factorization, so `u` and `b` are fixed
     by `Φ`.

  Steps 5 to 7 are the Bruhat decomposition of `C`. The Bruhat decomposition of a connected
  reductive group with a split maximal torus is ReductiveGroups Layer 7, and Tau Ceti proves
  this carrier reductive
  (`TauCeti.G2ShortRoot.PrimeField.reductiveCommHopfAlgProperty_finiteTypeCarrierAlgebra`);
  steps 5 to 7 may be replaced by that decomposition over `F̄`, for `B_C` and `W`. Beyond
  reductivity, the replacement needs that the weight torus is a maximal torus, that `B_C` is the
  group of points of a Borel subgroup containing it, and that the elements of `W` represent the
  Weyl group of that torus.
- **Simplicity.** For `m ≥ 1`, `reeGroup m` is simple, through the previous item, by the
  simplicity of the group of the index `reeG2 m` (CFSGBasicProperties §5.1).

*Needs:* §§1.1, 1.3; PrimitiveGroupSocles §1.4; CFSGBasicProperties §5.1; Mathlib `GaloisField`,
`Projectivization`, `AlgebraicClosure`; Tau Ceti `TauCeti.CFSGIndex.Group`,
`TauCeti.ReeG2LieIndex.steinberg`, `TauCeti.ReeG2LieIndex.FixedPoints`,
`TauCeti.ReeG2LieIndex.steinberg_def`, `TauCeti.ReeG2LieIndex.halfFrobenius_def`,
`Matrix.g2SpecialIsogeny`, `TauCeti.G2ShortRoot.crossUnipotentMatrix`,
`TauCeti.G2ShortRoot.crossUnipotentMatrix_mul_crossUnipotentMatrix`,
`TauCeti.G2ShortRoot.eq_crossUnipotentMatrix_of_preservesG2Cross`,
`TauCeti.G2ShortRoot.crossOperator`, `TauCeti.G2ShortRoot.invariantDualForm`, and, in the
namespace `TauCeti.G2ShortRoot.PrimeField`: `points`, `rootSubgroupPoints`, `weightTorusPoints`,
`specialIsogeny`, `coe_specialIsogeny`, `specialIsogeny_rootSubgroupPoints`,
`specialIsogeny_weightTorusPoints`, `preservesG2Cross_of_mem_points`,
`preservesDualForm_of_mem_points`, `coe_rootSubgroupPoints_inl_zero_eq_crossUnipotentMatrix`,
`coe_rootSubgroupPoints_inl_one_eq_crossUnipotentMatrix`,
`comap_upperUnitriangularGroup_eq_closure`, `comap_upperTriangularGroup_eq_closure`,
`existsUnique_weightTorusPoints_isUpperUnitriangular`; as an alternative to steps 5 to 7 of the
route identifying `reeGroup m` with the group of the index, ReductiveGroups Layer 7 and
`TauCeti.G2ShortRoot.PrimeField.reductiveCommHopfAlgProperty_finiteTypeCarrierAlgebra`.

**Checks.**

- `m = 0`: `q = 3`, `θ = 1`, and `reeGroup 0` has order `27 · 28 · 2 = 1512` and is 2-transitive
  on `28` points, with point stabilizer of order `54`. Its derived subgroup has order `504`, so
  it is not simple; the index has no Ree group for `m = 0`, and the identification with the index
  is stated for `m ≥ 1` only. Here `h(−1)` fixes `x(0, 1, 0)`, since `(−1)^(3θ−1) = 1`.
- `m = 1`: `q = 27`, `θ = 3`, `19684` points, order `27³ · 19684 · 26 = 10073444472`.
- `x(1, 0, 0)` and `x(0, 1, 0)` do not commute: by the multiplication law
  `x(1, 0, 0) * x(0, 1, 0) = x(1, 1, 0)` and `x(0, 1, 0) * x(1, 0, 0) = x(1, 1, −1)`, the term
  `−t' u` being `0` in the first product and `−1` in the second.
- `D * x(1, 0, 0) * D = crossUnipotentMatrix 1 1 0 0 1 (−1)`, and `D * x(0, 0, 1) * D =
  crossUnipotentMatrix 0 0 0 (−1) 0 (−1)`. Without the conjugation by `D` the matrix `x(1, 0, 0)`
  has entries `1` and `1` in the first row, second column and in the third row, fourth column,
  while every normal form has `a` and `2a` there, so `x(1, 0, 0)` is not in `C`.
- For `m = 0` the map `Φ` is `τ`, and `g ↦ D * g * D` carries `reeGroup 0`, of order `1512`,
  into the fixed points of `τ`; among the `3⁶ = 729` normal forms over `ZMod 3` the fixed ones
  are the `27` matrices `D * x(t, u, v) * D`.
- Writing the permutation `π` of a monomial matrix, `e_j ↦ ±e_{π(j)}`, as the list
  `π(1) … π(7)`: `n₀` gives `2154376`, `n₁` gives `1324657`, and `D * r * D = (n₀ * n₁)³` gives
  `7654321`.
- For `m = 0` the group `reeGroup 0` is not perfect and `h(−1)` commutes with `x(0, 1, 0)`: the
  bound `m ≥ 1` in the perfectness item is needed.
- `N(0, 0, 1) = −1` and `N(1, 0, 0) = 1`. A torus law with `λ^(3θ−2)` in place of `λ^(2−3θ)`
  agrees with the stated one for `q = 3` and fails for `q = 27`.

### 3.6 Symplectic groups over the field with two elements

Let `m ≥ 2`, `V = Fin (m + m) → ZMod 2`, `G = TauCeti.GLSymplecticFin m (ZMod 2)` and `ω` the
alternating form it preserves. Let `Ω` be the set of quadratic forms `θ` on `V` with polar form
`ω`, that is, `θ (u + v) = θ u + θ v + ω u v`; `G` acts on `Ω` by `(g • θ) v = θ (g⁻¹ v)`. Let
`θ₀` be the form `θ₀ (x, y) = ∑ i, x i * y i` in the coordinates `(x, y)` of the two blocks of
`Fin m`, in which `ω ((x, y), (x', y')) = ∑ i, (x i * y' i + y i * x' i)` is the form of Tau
Ceti's `TauCeti.JFin m (ZMod 2)`. Prove
(Dixon–Mortimer, §7.7, Lemmas 7.7A and 7.7B, Corollary 7.7A and Theorem 7.7A, pp. 245–248,
with Exercises 7.7.7 and 7.7.8 for `m = 2`; Cameron, *Notes on classical groups*, §6.2,
pp. 70–71):

- `Ω = {θ₀ + ω a · | a ∈ V}`, with `2^(2m)` elements.
- For the transvection `t_c v = v + ω v c • c`, `t_c • (θ₀ + ω a ·)` is `θ₀ + ω a ·` if
  `θ₀ c + ω a c = 1` and `θ₀ + ω (a + c) ·` otherwise.
- `G` has exactly two orbits on `Ω`: `Ω⁺ = {θ₀ + ω a · | θ₀ a = 0}`, with `2^(m−1)(2^m + 1)`
  elements, and `Ω⁻ = {θ₀ + ω a · | θ₀ a = 1}`, with `2^(m−1)(2^m − 1)` elements.
- `G` is 2-transitive on `Ω⁺` and on `Ω⁻`, and acts faithfully on each. For `m ≥ 3` this, the
  number of points, and the failure of 3-transitivity of the next item are
  `isMultiplyPretransitive_two_GLSymplecticFin_quadraticForm`, which reads a form `θ` as a
  function `V → ZMod 2` with `θ (u + v) = θ u + θ v + ω u v` (over `ZMod 2` such a function is a
  quadratic form with polar form `ω`) and lets `G` act on these functions by Mathlib's
  `arrowAction`.
- For `m ≥ 3` the stabilizer of two points of `Ω^ε` has exactly two orbits on the other points,
  of sizes `2^(2m−2)` and `2^(2m−2) + ε 2^(m−1) − 2`. Route: the stabilizer of `θ` is its
  isometry group, the other points of `Ω^ε` are the `θ + ω a ·` with `a ≠ 0` and `θ a = 0`, and
  the following holds. **Target:** the isometry group of `θ` is transitive on the ordered pairs
  `(a, b)` of nonzero vectors with `θ a = θ b = 0` and `ω a b = 1`, and on the ordered pairs of
  linearly independent vectors with `θ a = θ b = 0` and `ω a b = 0`. Route: in both cases the
  linear map between the spans carrying one pair to the other is an isometry for `θ`, and it
  extends to an isometry of `V` by the extension theorem of QuadraticFormInvariantsPartII §0.3,
  whose hypothesis holds because the polar form `ω` is nondegenerate. Hence `G` is exactly
  2-transitive on each of `Ω⁺` and `Ω⁻`, and by §1.3 no group normalizing `G` there is
  3-transitive.
- For `m ≥ 3`, `G` is simple. Route: Iwasawa's criterion (Mathlib
  `MulAction.IwasawaStructure.isSimpleGroup`) with Tau Ceti's
  `TauCeti.GLSymplecticFin.iwasawaStructure` on the points of `ℙ (ZMod 2) V`, which are the
  nonzero vectors; perfectness is `TauCeti.GLSymplecticFin.commutator_eq_top_of_three_le`, the
  centre is trivial, and the action is primitive because by §2.3 the stabilizer of `v` has
  orbits of sizes `2^(2m−1)` and `2^(2m−1) − 2` on the other vectors and neither `2^(2m−1) + 1` nor
  `2^(2m−1) − 1` divides `2^(2m) − 1`.

*Needs:* §§1.3, 2.3; QuadraticFormInvariantsPartII §0.3; Mathlib `QuadraticMap.polar`,
`arrowAction`, `MulAction.IwasawaStructure.isSimpleGroup`; Tau Ceti `TauCeti.GLSymplecticFin`,
`TauCeti.JFin`, `TauCeti.GLSymplecticFin.iwasawaStructure`,
`TauCeti.GLSymplecticFin.commutator_eq_top_of_three_le`, `TauCeti.GLSymplecticFin.exists_mulVec_eq`.

**Checks.**

- `m = 3`: `G` has order `1451520`, `Ω⁻` has `28` points and `Ω⁺` has `36`. The stabilizer of
  two points of `Ω⁻` has orbits of sizes `10` and `16` on the other `26`; of `Ω⁺`, sizes `16` and
  `18` on the other `34`.
- `m = 4`: `Ω⁻` has `120` points and `Ω⁺` has `136`; the corresponding orbit sizes are `54, 64`
  and `64, 70`.
- `m = 2`: `G` has order `720` and is isomorphic to the symmetric group on six letters; `Ω⁻` has
  `6` points and `Ω⁺` has `10`. `G` is 2-transitive on both and is not simple, and on `Ω⁺` the
  two sizes of the formula are both `4`.
- `2^(m−1)(2^m + 1) + 2^(m−1)(2^m − 1) = 2^(2m)`.

### Examples

`PSL₂(𝔽₄)` on `5` points, `PSU₃(3)` on `28` points, `Sz(8)` on `65` points and `Sp₆(2)` on `28`
and `36` points are the smallest members of their families. Degree `28` is shared by `PSU₃(3)`,
`Sp₆(2)`, `PSL₂(27)` and the group of §4.6, four pairwise nonisomorphic socles.

### Dependencies

Layer 1 and §§2.1 to 2.3; Mathlib's alternating and projective groups; Tau Ceti's symplectic,
unitary and Suzuki groups and its short-root carrier of type `G₂`; PrimitiveGroupSocles §1.4;
PotentialAutomorphyDworkMotivesPartII §§0.5 and 0.7; QuadraticFormInvariantsPartII §0.3;
CFSGBasicProperties T2 and §5.1; and, as an alternative to steps 5 to 7 of the route of §3.5
identifying `reeGroup m` with the group of the index, ReductiveGroups Layer 7.

## Layer 4: the eleven further almost simple cases

### 4.1 The Mathieu groups in their natural actions

For the SporadicOrders models `M11`, `M12`, `M22`, `M23`, `M24`, subgroups of `Equiv.Perm (Fin n)`
for `n = 11, 12, 22, 23, 24`, prove:

- `M11` is sharply 4-transitive (`isMultiplyPretransitive_four_M11`), `M12` is sharply
  5-transitive (`isMultiplyPretransitive_five_M12`), `M22` is exactly 3-transitive, `M23` exactly
  4-transitive and `M24` exactly 5-transitive (`isMultiplyPretransitive_five_M24`). Mathieu
  constructs the 4-fold transitive groups of degrees 11 and 23 and the 5-fold transitive groups
  of degrees 12 and 24 (*Sur la fonction cinq fois transitive de 24 quantités*, pp. 34–35, 41
  and 45); all five groups are 3-transitive (Kantor, *Homogeneous designs and geometric
  lattices*, §3, p. 69).
- The stabilizer of three points in `M11`, and of four points in `M12`, is isomorphic to
  `QuaternionGroup 2` and regular on the other eight points. The stabilizer of three points in
  `M22`, of four in `M23` and of five in `M24` has order `48` and orbits of sizes `3` and `16`
  on the other `19` points.
- By §1.3, no group normalizing `M11`, `M12`, `M22`, `M23`, `M24` in the symmetric group of its
  degree is 5-, 6-, 4-, 5- or 6-transitive, respectively: the second obstruction applies to
  `M11` and `M12`, since the quaternion group is not commutative, and the first to the others.
  For `M24` this is `not_isMultiplyPretransitive_six_of_M24_normal`.

Simplicity is CFSGBasicProperties P1. *Needs:* §§1.2, 1.3; SporadicOrders Layers 0 and 1;
CFSGBasicProperties P1.

**Checks.** `7920 = 11 · 10 · 9 · 8`; `95040 = 12 · 11 · 10 · 9 · 8`;
`443520 = 22 · 21 · 20 · 48`; `10200960 = 23 · 22 · 21 · 20 · 48`;
`244823040 = 24 · 23 · 22 · 21 · 20 · 48`.

### 4.2 `PSL₂(11)` on eleven points and `M11` on twelve points

Prove:

- Let `L` be the image in `PSL₂(ZMod 11)` of the subgroup of `SL₂(ZMod 11)` generated by
  `!![0, −1; 1, 0]` and `!![0, 2; 5, 1]`, the group `S` of §2.4 for `q = 11`. It has order `60`
  and index `11`. The action
  of `PSL₂(ZMod 11)` on the `11` cosets of `L` is faithful and exactly 2-transitive
  (`isMultiplyPretransitive_two_psl_two_eleven`); the stabilizer of two points has order `6` and
  orbits of sizes `3` and `6` on the other nine, so no group normalizing it is 3-transitive
  (Kantor, *Homogeneous designs and geometric lattices*, §2, list (A), item (7), p. 67, and §3,
  p. 69, for these orbits).
- The group of permutations of `ZMod 11` that permute the eleven translates of the set
  `{1, 3, 4, 5, 9}` of nonzero squares has order `660`, and the action above is isomorphic to its
  action on `ZMod 11`.
- Let `a'`, `b'` be the permutations of `Fin 12` given by the ATLAS files `M11G1-p12B0.m1` and
  `M11G1-p12B0.m2`, read by the conventions of SporadicOrders, and `a`, `b` the generators of
  the SporadicOrders model `M11` on `Fin 11`. The subgroup of
  `Equiv.Perm (Fin 11) × Equiv.Perm (Fin 12)` generated by `(a, a')` and `(b, b')` has order
  `7920`, by SporadicOrders Layer 0 on the `23` points; so `a ↦ a'`, `b ↦ b'` extends to an
  isomorphism from `M11` onto the subgroup of `Equiv.Perm (Fin 12)` generated by `a'` and `b'`.
  This action of `M11` on `Fin 12` is exactly 3-transitive; the stabilizer of a point has order
  `660`; the stabilizer of three points has order `6` and orbits of sizes `3` and `6` on the
  other nine, so no group normalizing it is 4-transitive.

*Needs:* §§1.1, 1.3, 2.4; SporadicOrders Layers 0 and 1; Mathlib
`Matrix.ProjectiveSpecialLinearGroup`.

**Checks.**

- `660 / 11 = 60` and `7920 / 12 = 660`.
- On `Fin 12`, `a'` has order `2` with four fixed points, `b'` has order `4` with no fixed point,
  and `a' * b'` has order `11`; `a' 0 = 5`, `b' 0 = 5` and `b'⁻¹ 0 = 3`.
- The eleven translates of `{1, 3, 4, 5, 9}` in `ZMod 11` have size `5` and any two meet in
  exactly two points.
- `PSL₂(ZMod 11)` also acts on the `12` points of the projective line, by §3.2; that action is
  a different row of the table of §5.1.

### 4.3 `A₇` on fifteen points

The subgroup of `GL₄(ZMod 2)` isomorphic to `alternatingGroup (Fin 7)` of §2.4 acts on the `15`
nonzero vectors of `Fin 4 → ZMod 2`. (An embedding of `A₇` in `GL₄(𝔽₂)` that is transitive on
the fifteen points of the projective space is constructed in Cameron, *Notes on classical
groups*, §2.5, proof of Theorem 2.11(d), pp. 24–25.) Prove that the action is faithful and
exactly 2-transitive (`isMultiplyPretransitive_two_nonzeroVectors_A7`, with the isomorphism to
`alternatingGroup (Fin 7)` of §2.4); the stabilizer of two points has order `12`, fixes their
sum and is transitive on the other twelve points, so by §1.3 no group normalizing it is
3-transitive.

*Needs:* §§1.3, 2.4; Mathlib `alternatingGroup`; Tau Ceti `TauCeti.nonzeroVectors`.

**Checks.** `2520 / 15 = 168` and `168 / 14 = 12`.

### 4.4 The Higman–Sims group on 176 points

Let `a`, `b` be the generators of the SporadicOrders model `HS` on `Fin 100`, of order
`44352000`, and let `a'`, `b'` be the permutations of `Fin 176` given by the ATLAS files
`HSG1-p176bB0.m1` and `HSG1-p176bB0.m2`, read by the conventions of SporadicOrders. Prove:

- The subgroup of `Equiv.Perm (Fin 100) × Equiv.Perm (Fin 176)` generated by `(a, a')` and
  `(b, b')` has order `44352000`, by SporadicOrders Layer 0 on the `276` points. So `a ↦ a'`,
  `b ↦ b'` extends to an isomorphism from `HS` onto the subgroup of `Equiv.Perm (Fin 176)`
  generated by `a'` and `b'`.
- This action of `HS` on `Fin 176` is faithful and exactly 2-transitive. The stabilizer of a
  point has order `252000` and is transitive on the `100` points of the model. The stabilizer of
  two points has order `1440` and orbits of sizes `12`, `72` and `90` on the other `174` points,
  so no group normalizing it is 3-transitive (Kantor, *Homogeneous designs and geometric
  lattices*, §2, list (A), item (11), p. 67, and §3, p. 69, for these orbits).

Simplicity is CFSGBasicProperties P1. *Needs:* §1.3; SporadicOrders Layers 0 and 1.

**Checks.**

- `44352000 = 176 · 252000` and `252000 = 175 · 1440`; `12 + 72 + 90 = 174`.
- On `Fin 176`, `a'` has order `2` with `16` fixed points, `b'` has order `5` with one fixed
  point, and `a' * b'` has order `11`; `a' 0 = 1`, `b' 0 = 2` and `b'⁻¹ 0 = 18`.
- The action of `HS` on the `100` points of its model has a point stabilizer with orbits of sizes
  `1, 22, 77` and is not 2-transitive.

### 4.5 The Conway group `Co3` on 276 points

For the SporadicOrders model `Co3`, a subgroup of `Equiv.Perm (Fin 276)`, prove that it is
exactly 2-transitive: the stabilizer of a point has order `1796256000` and is transitive on the
other `275` points, and the stabilizer of two points has order `6531840` and orbits of sizes
`112` and `162` on the other `274`, so no group normalizing it is 3-transitive (Kantor,
*Homogeneous designs and geometric lattices*, §2, list (A), item (12), p. 67, and §3, p. 69, for
these orbits).

Simplicity is CFSGBasicProperties P1. *Needs:* §1.3; SporadicOrders Layers 0 and 1.

**Checks.** `495766656000 = 276 · 1796256000`, `1796256000 = 275 · 6531840`, and
`112 + 162 = 274`.

### 4.6 The group of order 1512 on 28 points

Let `T = Matrix.ProjectiveSpecialLinearGroup (Fin 2) (GaloisField 2 3)`, of order `504`, and let
`G` be the subgroup of `MulAut T` generated by the inner automorphisms and the automorphism
induced by the Frobenius map of the field. Prove:

- `G` has order `1512` and `T`, as inner automorphisms, is a normal subgroup of index `3`.
- `G` is all of `MulAut T`. Route: `MulAut T` acts on the nine Sylow 2-subgroups of `T`, on which
  `T` acts as on the projective line, sharply 3-transitively; the kernel meets the inner
  automorphisms trivially, so commutes with them, and is trivial because `T` has trivial centre.
  An automorphism fixing three Sylow 2-subgroups `P`, `P'`, `P''` is determined by its restriction
  to `P`, an additive automorphism of a group of order `8` that normalizes the multiplications
  induced by the cyclic subgroup of order `7` normalizing `P` and `P'`, and fixes the element of
  `P` carrying `P'` to `P''`; by §2.2 there are at most three such restrictions, so
  `Nat.card (MulAut T) ≤ 9 · 8 · 7 · 3 = 1512`.
- `T` has `28` Sylow 3-subgroups, cyclic of order `9`, with normalizers dihedral of order `18`.
- `G` acts on `Sylow 3 T` faithfully and 2-transitively, and not 3-transitively
  (`isMultiplyPretransitive_two_mulAut_psl_two_eight`, which states this for `MulAut T` acting
  through Mathlib's action of a group of automorphisms on Sylow subgroups, with the order `1512`
  and the `28` points).
- `T` is primitive and not 2-transitive on `Sylow 3 T`: a point stabilizer in `T` has three
  orbits of size `9` on the other `27` points. (Kantor, *Homogeneous designs and geometric
  lattices*, §2, list (A), item (5) with `q = 3`, p. 67; §3, p. 68, names `²G₂(3) = PΓL₂(8)` as
  the one case of the list whose simple normal subgroup is not 2-transitive.)

*Needs:* §§1.1, 2.2, 3.2; Mathlib `Sylow`, `Sylow.pointwiseMulAction`, `MulAut.conj`,
`frobenius`; Tau Ceti `Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard`.

**Checks.** `504 / 18 = 28`, `1512 / 28 = 54` and `54 / 27 = 2`: the stabilizer of two points in
`G` has order `2`, too small to be transitive on `26` points.

### Examples

By degree, the eleven cases are: 11 (`PSL₂(11)`, `M11`), 12 (`M11`, `M12`), 15 (`A₇`), 22, 23,
24, 28, 176 and 276.

### Dependencies

Layers 1 to 3; SporadicOrders Layers 0 and 1; CFSGBasicProperties P1.

## Layer 5: the classification statements

### 5.1 The table of almost simple 2-transitive groups

Define the index type `AlmostSimpleRow` with the eighteen constructors of the table below. For
each row `r` define its socle `r.Socle`, a type with a group structure, and its degree
`r.degree`. Construct its point set, a type we call the point set of `r`, with an action of
`r.Socle`, from the action of the section named in the last column. The socles are:

- `alternatingGroup (Fin n)` for `alternating n`, and `alternatingGroup (Fin 7)` for `a7`;
- `Matrix.ProjectiveSpecialLinearGroup (Fin d) (GaloisField p e)` for `psl d q` with `q = p^e`,
  `Matrix.ProjectiveSpecialLinearGroup (Fin 2) (ZMod 11)` for `psl2_11`, and
  `Matrix.ProjectiveSpecialLinearGroup (Fin 2) (GaloisField 2 3)` for `psl2_8`;
- `TauCeti.GLSymplecticFin m (ZMod 2)` for `spPlus m` and `spMinus m`;
- the group `TauCeti.CFSGIndex.Group` of the classification index for the other rows: the
  indices `²A₂(q)`, `²B₂(2^(2m+1))`, `²G₂(3^(2m+1))` and the sporadic names `M11`, `M12`, `M22`,
  `M23`, `M24`, `HS`, `Co3`.

For a row whose socle is a group of the classification index, the action on the point set of the
row is that of the concrete model, transported along an isomorphism which is part of the
construction: Tau Ceti's `TauCeti.SuzukiLieIndex.groupEquivSuzukiGroup` for the Suzuki groups; the
isomorphism of the derived central quotient of `SU₃(q)` with `PSU₃(q)` built on
`TauCeti.TypeALieIndex.specialUnitaryEquivFixedPoints` for the unitary groups; the isomorphism of
§3.5 between `reeGroup m` and the group of the index `reeG2 m` for the Ree groups; and the
isomorphisms of the presented sporadic groups with the SporadicOrders models, from
CFSGBasicProperties P1, for the sporadic rows.

In the table, the fourth column is the exact degree of transitivity of the socle, and the fifth
is the largest `k`, at most the degree, such that some group normalizing the socle on these
points is `k`-transitive.

| Row | Socle | Degree | Transitivity of socle | Largest | Where |
| --- | --- | --- | --- | --- | --- |
| `alternating n`, `n ≥ 5` | `A_n` | `n` | `n − 2` | `n` | §3.1 |
| `psl d q`, `d ≥ 2`, `(d, q) ∉ {(2,2), (2,3)}` | `PSL_d(q)` | `(q^d − 1)/(q − 1)` | `3` if `d = 2` and `q` even, else `2` | `5` if `(d, q) = (2, 4)`; `3` if `d = 2`, `q ≠ 4`; `2` if `d ≥ 3` | §3.2 |
| `psu q`, `q ≥ 3` | `PSU₃(q)` | `q³ + 1` | `2` | `2` | §3.3 |
| `suzuki m`, `m ≥ 1` | `Sz(2^(2m+1))` | `q² + 1` | `2` | `2` | §3.4 |
| `ree m`, `m ≥ 1` | `²G₂(3^(2m+1))` | `q³ + 1` | `2` | `2` | §3.5 |
| `spPlus m`, `m ≥ 3` | `Sp_2m(2)` | `2^(m−1)(2^m + 1)` | `2` | `2` | §3.6 |
| `spMinus m`, `m ≥ 3` | `Sp_2m(2)` | `2^(m−1)(2^m − 1)` | `2` | `2` | §3.6 |
| `psl2_11` | `PSL₂(11)` | `11` | `2` | `2` | §4.2 |
| `psl2_8` | `PSL₂(8)` | `28` | `1` | `2` | §4.6 |
| `a7` | `A₇` | `15` | `2` | `2` | §4.3 |
| `m11` | `M11` | `11` | `4` | `4` | §4.1 |
| `m11_12` | `M11` | `12` | `3` | `3` | §4.2 |
| `m12` | `M12` | `12` | `5` | `5` | §4.1 |
| `m22` | `M22` | `22` | `3` | `3` | §4.1 |
| `m23` | `M23` | `23` | `4` | `4` | §4.1 |
| `m24` | `M24` | `24` | `5` | `5` | §4.1 |
| `hs` | `HS` | `176` | `2` | `2` | §4.4 |
| `co3` | `Co3` | `276` | `2` | `2` | §4.5 |

The table is that of Cameron, *Finite permutation groups and finite simple groups*, §5, and of
Cameron, *Permutation Groups*, Table 7.4, with the row `(d, q) = (2, 4)` made explicit. Prove,
as the summary of Layers 3 and 4:

- For every row `r`, `r.Socle` is a finite simple group that is not commutative
  (`AlmostSimpleRow.isSimpleGroup_socle`), it acts faithfully on the point set of `r`, and the
  point set has `r.degree` elements.
- For every row other than `psl2_8`, the socle is exactly `k`-transitive for the `k` of the
  fourth column. For `psl2_8` the socle is primitive and not 2-transitive.
- For every row, some group normalizing the socle on its point set is `k`-transitive for the `k` of
  the fifth column, and when `k` is less than the degree none is `(k + 1)`-transitive. The value
  `k` equals the degree exactly for `alternating n` and for `psl 2 4`, where the symmetric group
  normalizes the socle.

*Needs:* Layers 3 and 4; CFSGBasicProperties T2, T3 and P1 for the simplicity of the socles
named through the classification index; the identification of §3.5 for the Ree rows.

**Checks.**

- The rows `alternating 5` and `psl 2 4` are isomorphic as permutation groups, and this is the
  only coincidence between rows. The isomorphisms `PSL₂(5) ≃ A₅`, `PSL₂(7) ≃ PSL₃(2)`,
  `PSL₂(9) ≃ A₆` and `PSL₄(2) ≃ A₈` relate rows of different degrees: `6` and `5`, `8` and `7`,
  `10` and `6`, `15` and `8`.
- Degree `12` occurs in four rows, with socles `A₁₂`, `M11`, `M12` and `PSL₂(11)`; the last
  three have orders `7920`, `95040` and `660`.
- The 2-transitive groups of degree `28` other than the symmetric and alternating groups have
  the socles `PSL₂(8)`, `PSU₃(3)`, `Sp₆(2)` and `PSL₂(27)`.

### 5.2 The almost simple statement

Define the proposition we call the *almost simple statement*: for every finite group `G` acting
faithfully and 2-transitively on a type `Ω`, and every normal subgroup `T` of `G` that is simple,
not commutative, and has trivial centralizer in `G`, there is a row `r` such that `T` on `Ω` and
`r.Socle` on the point set of `r` are isomorphic as permutation groups (for the socles and
degrees, list (A) of Kantor, *Homogeneous designs and geometric lattices*, §2, p. 67).

Define its numerical form `AlmostSimpleDegreeStatement`: under the same hypotheses there is a row
`r` with `T ≃* r.Socle` and `Nat.card Ω = r.degree`. Prove:

- The almost simple statement implies `AlmostSimpleDegreeStatement`.
- Each of the two propositions for groups and sets in `Type` implies it in every universe, since
  a finite group acting faithfully and transitively on a set is isomorphic, with its action, to
  one in `Type` (for `AlmostSimpleDegreeStatement`: `almostSimpleDegreeStatement_of_zero`).
- The converse to the statement: for every row `r` other than `psl2_8`, `r.Socle` is
  2-transitive on the point set of `r`; for `psl2_8` the group `G` of §4.6 is.

*Needs:* §5.1.

**Checks.**

- For `G` the symmetric group on five points, `T` is the alternating group and the row is
  `alternating 5` or `psl 2 4`: the row need not be unique.
- For `G = PGL₂(ZMod 11)` on the `12` points of the projective line, `T = PSL₂(ZMod 11)` and the
  row is `psl 2 11`, of degree `12`, not `psl2_11`, of degree `11`.
- The statement says nothing about a 2-transitive group with a regular normal subgroup: such a
  group has no normal subgroup `T` as in the hypothesis.

### 5.3 The affine statement

Let `V` be a finite commutative additive group with `p^d > 1` elements and `H` a subgroup of
`V ≃ₗ[ℤ] V`. Define the predicate `IsHeringClass H`, the disjunction of the following conditions
(Liebeck, *The affine permutation groups of rank three*, Appendix 1, Hering's Theorem, classes
(A), (B), (C) with Tables 10 and 11; for the normality of the quaternion and extraspecial
subgroups in classes B1 and B2, Liebeck–Praeger–Saxl, Lemma 3.1).

| Class | Condition |
| --- | --- |
| A1 | there is a field `K` and a `Module K V` of dimension one with `H ≤ semilinearGroup K V` |
| A2 | there is a field `K` and a `Module K V` of dimension `a ≥ 2` with `SL(V)` a normal subgroup of `H` |
| A3 | there is a field `K`, a `Module K V` of dimension `2a ≥ 4` and a nondegenerate alternating `K`-bilinear form `B` on `V` whose isometry group `isometryInt B` is a normal subgroup of `H` |
| A4 | there is a field `K` of characteristic two with `q` elements and a `Module K V` of dimension six such that `H ≤ semilinearGroup K V` and `H` has a normal subgroup isomorphic to the group of the index `G₂(q)` of CFSGStatement if `q ≥ 4`, and to that of `²A₂(3)` if `q = 2` |
| B1 | `p^d ∈ {5², 7², 11², 23²}` and `H` has a normal subgroup isomorphic to `QuaternionGroup 2` |
| B2 | `p^d = 3⁴` and `H` has a normal subgroup `R` of order `32` that is the product of two subgroups, isomorphic to `QuaternionGroup 2` and `DihedralGroup 4`, which commute elementwise |
| C1 | `p^d = 2⁴` and `H` is isomorphic to `alternatingGroup (Fin 6)` or `alternatingGroup (Fin 7)` |
| C2 | `p^d = 3⁶` and `H` is isomorphic to `Matrix.SpecialLinearGroup (Fin 2) (ZMod 13)` |
| C3 | `p^d ∈ {9², 11², 19², 29², 59²}` and `H` has a normal subgroup isomorphic to `Matrix.SpecialLinearGroup (Fin 2) (ZMod 5)` |

Define the proposition `AffineStatement`: for every finite commutative additive group `V` with
more than one element and every subgroup `H` of `V ≃ₗ[ℤ] V` that is transitive on the nonzero
elements of `V`, `IsHeringClass H` holds. Prove:

- In classes A2 and A3 the group `H` is contained in `semilinearGroup K V`, by the normalizer
  theorems of §§2.1 and 2.3.
- The converse statements: a group `H` in class A2 or A3 is transitive on the nonzero vectors
  (§2.3); a group in class A1 containing the multiplications by nonzero elements is (§2.2); each
  of the classes B1, B2, C1, C2, C3 contains a transitive group for each of its values of `p^d`,
  and for B2 the transitive groups are those of §2.4; class A4 with `q = 2` contains a
  transitive group, the group of order `6048` of §2.4, which is isomorphic to the group of the
  index `²A₂(3)` through §3.3. Class A4 with
  `q ≥ 4` has no converse target in this roadmap: no group in it is exhibited, and the
  proposition `AffineStatement` does not depend on one.
- `IsHeringClass` is invariant under an additive isomorphism `e : V ≃+ V'`: `IsHeringClass H`
  holds if and only if it holds for the conjugate of `H` by `e`.
- `AffineStatement` for `V` in `Type` implies it in every universe (`affineStatement_of_zero`).

*Needs:* §§2.1 to 2.4; CFSGStatement `TauCeti.CFSGIndex.Group`; Mathlib `QuaternionGroup`,
`DihedralGroup`, `LinearMap.BilinForm`.

**Checks.**

- `V` of order `9` and `H` all of `V ≃ₗ[ℤ] V`, of order `48`: `H` is in class A2 with `K = ZMod 3`
  and `a = 2`. Its subgroup of order `8` isomorphic to the quaternion group is transitive and
  lies in class A1 with `K = 𝔽₉`.
- `V` of order `16` and `H` of order `720`: `H` is the symplectic group of class A3 with
  `K = ZMod 2`. Its subgroup of index two is isomorphic to `A₆`, contains no symplectic group of
  a form, and is in class C1.
- `V` of order `64` and `H` transitive on the nonzero vectors and isomorphic to `PSU₃(3)`, of
  order `6048`: class A4 with `q = 2`, where the normal subgroup is `H` itself, the group of the
  index `²A₂(3)`.
- The group `V = 0` has no nonzero element, every `H` is transitive on the empty set, and no
  class holds: the hypothesis that `V` has more than one element is needed.
- `V` of order `25` and `H` of order `24` isomorphic to `SL₂(3)`: `H` is regular on the nonzero
  vectors, its quaternion subgroup is normal, and `H` is in class B1 and not in class A1.
- `V` of order `81` and `H` the product of a subgroup `SL₂(5)` of `SL₂(𝔽₉)` with the scalars, of
  order `480`: `H` is transitive, is in class C3, and has no normal subgroup of order `32`.
- The conditions of classes B1, B2 and C3 are necessary and not sufficient: the quaternion group
  itself is in class B1 for `p^d = 5²` and is not transitive on the `24` nonzero vectors.

### 5.4 The combined statement

Define the proposition we call the *combined statement*: for every finite group `G` acting
faithfully and 2-transitively on a type `Ω` with at least two points, one of the following holds
(the two parts (B) and (A) of the list in Kantor, *Homogeneous designs and geometric lattices*,
§2, pp. 67–68).

- There are a finite commutative additive group `V`, in the universe of `G`, a subgroup `H` of `V
  ≃ₗ[ℤ] V` with `IsHeringClass H`, and a bijection `f : Ω ≃ V` under which the permutations of `Ω`
  induced by `G` are exactly the maps `v ↦ b + h v` with `b ∈ V` and `h ∈ H`.
- `G` has a normal subgroup `T` that is simple, not commutative, and has trivial centralizer,
  and there is a row `r` of the table such that `T` on `Ω` and `r.Socle` on the point set of `r`
  are isomorphic as permutation groups.

Prove, without assuming any of these propositions:

- **Universes.** Each of the four propositions has the universes of its groups and sets as
  parameters. Each of them, for groups and sets in `Type`, implies itself in all universes; for
  the combined statement this holds because a finite group acting faithfully and transitively
  on a set is isomorphic, with its action, to one in `Type`, and `IsHeringClass` is invariant
  under additive isomorphisms.
- For groups and sets in `Type`, the combined statement holds if and only if `AffineStatement`
  and the almost simple statement both hold; with the previous item this gives the equivalence
  of the three in all universes. The forward direction
  applies the statement to the groups `V ⋊ H` and to the given almost simple group; the reverse
  direction is Burnside's theorem with the recognition over `ℤ` of PrimitiveGroupSocles §3.3,
  the group `H` being the group of linear parts of the image of a point stabilizer. In the forward
  direction, a bijection as in the first alternative for a group `V ⋊ H` is the composite of an
  additive isomorphism and a translation, because the translations are the only regular normal
  subgroup, and the invariance of `IsHeringClass` of §5.3 applies; the second alternative fails
  for `V ⋊ H`, which has a nontrivial commutative normal subgroup.
- The two alternatives of the combined statement exclude one another.
- The form with degrees: assuming `AffineStatement` and `AlmostSimpleDegreeStatement`, every
  finite group acting faithfully and 2-transitively on at least two points satisfies the first
  alternative above, or has a normal subgroup `T` that is simple, not commutative, with trivial
  centralizer, and a row `r` with `T ≃* r.Socle` and `Nat.card Ω = r.degree`
  (`affine_or_almostSimple_of_statements`).

The derivation of `AffineStatement` and the almost simple statement from
`TauCeti.ClassificationStatement` is not a target of this roadmap; see Scope and ownership.

*Needs:* §§5.2, 5.3; PrimitiveGroupSocles §§1.3, 3.2, 3.3, 5.1, 5.2.

**Checks.**

- The symmetric group on four points satisfies the first alternative with `V` of order `4` and
  `H` all of `V ≃ₗ[ℤ] V`, in class A2; the symmetric group on five points satisfies the second
  with the row `alternating 5`.
- The trivial group on one point satisfies neither alternative: the bound of two points is
  needed.
- The equivalence does not make either side true: with `IsHeringClass` replaced by a predicate
  that is always false, the same proof gives an equivalence between two false propositions.

### 5.5 Consequences of the statements

Prove, assuming the almost simple statement:

- **4-transitive groups.** If a finite group `G` acts faithfully and 4-transitively on a set
  `Ω` with at least four points, then the image of `G` in `Equiv.Perm Ω` contains the
  alternating group of `Ω`, or `G` has a simple normal subgroup `T` with trivial centralizer such
  that `(T, Ω)` is isomorphic as a permutation group to `M11` on 11 points, `M12` on 12 points,
  `M23` on 23 points or `M24` on 24 points. Route: by PrimitiveGroupSocles §1.4 a 4-transitive
  group with a regular normal subgroup has degree four and is then the symmetric group; otherwise
  read the fifth column of the table. (Kantor, *Homogeneous designs and geometric lattices*, §5,
  proof of Theorem 3, p. 73, reads the 3- and 4-transitive groups off the list in this way.)
- **5- and 6-transitive groups.** With at least five points and 5-transitivity, the image of `G`
  contains the alternating group, or `(T, Ω)` is `M12` on 12 points or `M24` on 24 points. With
  at least six points and 6-transitivity, the image of `G` contains the alternating group.

Prove, assuming `AlmostSimpleDegreeStatement`:

- If a finite group `G` acts faithfully and 2-transitively on `n ≥ 2` points and has no
  nontrivial commutative normal subgroup, then `socle G` is a nonabelian simple group and there
  is a row `r` with `socle G ≃* r.Socle` and `n = r.degree`. In particular, if `n` is not of one
  of the forms `(q^d − 1)/(q − 1)`, `q³ + 1`, `q² + 1`, `2^(m−1)(2^m ± 1)` with the parameters of
  the table, and is not one of `11, 12, 15, 22, 23, 24, 28, 176, 276`, then `socle G` is
  isomorphic to the alternating group on `n` letters.

Prove, assuming `AffineStatement`:

- If `V ⋊ H` is 3-transitive on a set `V` of at least four points, then `V` has `2^d` elements,
  and `H = ⊤` or `d = 4` and `H` is isomorphic to `alternatingGroup (Fin 7)`.

*Needs:* §§2.5, 5.1 to 5.3; PrimitiveGroupSocles §§1.4, 5.2; FiniteGroupInvariants §0.7.

**Checks.**

- The alternating group on six points is 4-transitive and on five points it is not; both contain
  the alternating group, and the statement is an implication only.
- `M22` is 3-transitive and not 4-transitive, and is absent from the first list.
- The symmetric group on three points is 3-transitive with regular normal subgroup of order
  `3`: the bound of four points in the last item is needed.
- For the group of all affine maps of `(ZMod 2)²`, the symmetric group on four points, `H` has
  order `6` and is all of `V ≃ₗ[ℤ] V`.

### Examples

The symmetric group on four points and the group `PΓL₂(8)` on 28 points are instances of the two
alternatives of §5.4: the first with `V` of order `4`, the second with the row `psl2_8`.

### Dependencies

Layers 1 to 4; PrimitiveGroupSocles Layers 1, 3 and 5; CFSGStatement for the index;
CFSGBasicProperties T2, T3 and P1; FiniteGroupInvariants §0.7.

## Downstream consumers

A result that uses the classification of the finite 2-transitive groups takes one of the
propositions of Layer 5 as an explicit hypothesis, in the way that a result using the
classification of finite simple groups takes `TauCeti.ClassificationStatement`. These
propositions are not derived from `TauCeti.ClassificationStatement` in this roadmap, so such a
result is conditional on the proposition it names and on nothing else from here.

- A consumer that needs only the isomorphism type of the socle and the number of points of a
  2-transitive group with no commutative normal subgroup assumes `AlmostSimpleDegreeStatement`.
- A consumer that needs the linear part of an affine 2-transitive group assumes
  `AffineStatement`.
- A consumer that treats all 2-transitive groups assumes both, and uses the combined theorem
  with degrees of §5.4.
- A consumer that needs the action of the socle up to isomorphism of permutation groups assumes
  the almost simple statement or the combined statement.

`AffineStatement`, `AlmostSimpleDegreeStatement` and the combined theorem with degrees are
stated against the pinned libraries in `Suggested.lean`. The almost simple statement and the
combined statement mention the point sets of the rows, which exist once Layers 3 and 4 are
built.

## Scope and ownership

This roadmap owns:

- the double coset criterion for 2-transitivity, sharp transitivity, and the obstructions to
  higher transitivity of §1.3;
- the semilinear group `semilinearGroup K V`, the groups `ΓL₁(K)`, `PΓL(V)` and `AΓL₁(K)`, and
  the transitive linear groups of §§2.2 to 2.4;
- the 2-transitive actions of Layers 3 and 4, with their degrees and degrees of transitivity;
- the index `AlmostSimpleRow`, the predicate `IsHeringClass`, the almost simple statement,
  `AlmostSimpleDegreeStatement`, `AffineStatement` and the combined statement, their equivalence
  and their consequences;
- the Ree groups `reeGroup m` of §3.5 as matrix groups, with their order, their action, their
  perfectness and their identification with the Ree groups of the classification index.

The following belong elsewhere or are not part of this roadmap.

- **The proof of completeness.** No target proves the almost simple statement or `AffineStatement`,
  or derives either from `TauCeti.ClassificationStatement`. The known derivations treat the
  socles family by family: Maillet for the alternating groups; Curtis, Kantor and Seitz, *The
  2-transitive permutation representations of the finite Chevalley groups*, for the groups of
  Lie type; the individual sporadic groups; and, for the affine case, Hering's theorem in the
  form of Liebeck's Appendix 1, which rests on the subgroup structure of the classical groups and
  on lower bounds for the degrees of projective representations of the simple groups. None of
  these inputs is in Mathlib, Tau Ceti or a roadmap, and this roadmap does not ask for them.
- **Solvable and sharply 2-transitive groups.** Huppert's theorem, that a solvable 2-transitive
  group of degree `p^d` outside `{3², 5², 7², 11², 23², 3⁴}` lies in `AΓL₁`, and Zassenhaus's
  classification of the finite sharply 2-transitive groups and of the finite near-fields, are
  independent of the classification of finite simple groups (Huppert–Blackburn III, Chapter XII,
  §§7 to 9). They are not targets here. §2.4 constructs the seven exceptional regular groups, and
  §2.5 proves that a sharply 2-transitive group is affine.
- **The module of `G₂(q)` in characteristic two.** Class A4 names the group through the
  classification index, whose model of `G₂(q)` is the adjoint one, of dimension fourteen. For
  `q ≥ 4` the action of `G₂(q)` on a six-dimensional symplectic space and its transitivity on
  the nonzero vectors are outside this roadmap. Tau Ceti has the seven-dimensional module of
  type `G₂` over the integers (`TauCeti/Algebra/Lie/G2/ShortRoot/Basic.lean`) and group
  carriers on it over the integers and over `ZMod 3`; in characteristic two the six-dimensional
  module is the quotient of the reduction of that module by its invariant line, and neither
  that quotient, nor its alternating form, nor a group of `G₂` acting on it over a field of
  characteristic two is in a supplier. Class A4 for `q ≥ 4` is therefore a necessary condition
  in `AffineStatement` and is not shown here to be attained. For `q = 2` the group is
  `PSU₃(3)`, and its transitivity on the `63` nonzero vectors is the converse target of §5.3.
- **Full normalizers.** Except for the alternating groups, the roadmap does not determine the
  normalizer in the symmetric group of a socle of the table; it proves which degrees of
  transitivity a group normalizing the socle can have. This is why the consequences of §5.5 are
  stated for the socle. The automorphism groups of the simple groups belong to no roadmap.
- **Burnside's theorem, regular normal subgroups, the affine group of a vector space and almost
  simple groups as permutation groups** belong to PrimitiveGroupSocles.
- **The groups themselves.** The permutation models of the Mathieu, Higman–Sims and Conway
  groups, with their orders, belong to SporadicOrders Layer 1, and their simplicity to
  CFSGBasicProperties P1. The Suzuki groups, their Bruhat decomposition and simplicity belong to
  CFSGBasicProperties T3 (§5.1) and are in the Tau Ceti library; the simplicity of the unitary
  groups belongs to CFSGBasicProperties T2. The Ree groups of the classification index
  belong to CFSGBasicProperties T3 (§5.1): the twisted root groups, the Weyl representatives
  and the Bruhat cells of the fixed points of their carrier, the statements on the carrier
  these rest on, and their simplicity. That roadmap identifies the Suzuki groups with a matrix
  model and makes no such identification for the Ree groups. Owned here are the matrix groups
  `reeGroup m`, with their order, action and perfectness, the membership of their generators
  in the carrier, and their identification with the group of the index; the route of that
  identification in §3.5 uses the structure of the fixed points in a stated form and claims
  no statement about it. The simplicity of `reeGroup m` is taken through the identification.
  The Golay code description of `M24` is CFSGBasicProperties §8.1. This roadmap proves only
  the transitivity properties of these groups, with, for the Ree groups, their order, their
  perfectness and that identification.
- **Designs and geometries.** The Steiner systems, unitals, ovoids and the Higman–Sims design on
  which these groups act are not constructed, beyond the point sets needed for the actions.
- **Small degrees.** The transitive groups of degrees six to eleven are classified in
  PolynomialGaloisGroupsPartIII Layer 1 by reference subgroups; no comparison with its labels is
  a target here.

## Exact supplier contracts

### From Mathlib

- `Mathlib/GroupTheory/GroupAction/MultipleTransitivity.lean`:
  `MulAction.IsMultiplyPretransitive`, `MulAction.is_two_pretransitive_iff`,
  `MulAction.isMultiplyPretransitive_of_le'`,
  `SubMulAction.ofStabilizer.isMultiplyPretransitive`,
  `SubMulAction.ofFixingSubgroup.isMultiplyPretransitive`,
  `MulAction.IsMultiplyPretransitive.index_of_fixingSubgroup_mul`,
  `Equiv.Perm.eq_top_of_isMultiplyPretransitive`, `alternatingGroup.isMultiplyPretransitive`.
- `Mathlib/GroupTheory/GroupAction/Primitive.lean`:
  `MulAction.IsQuasiPreprimitive.isPretransitive_of_normal`.
  `Mathlib/GroupTheory/GroupAction/MultipleTransitivity.lean`:
  `MulAction.isPreprimitive_of_is_two_pretransitive`.
  `Mathlib/GroupTheory/Perm/Cycle/Type.lean`: `exists_prime_orderOf_dvd_card`.
  `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`: `AlgebraicClosure`.
  `Mathlib/SetTheory/Cardinal/Finite.lean`: `ENat.card`.
- `Mathlib/GroupTheory/DoubleCoset.lean`: `DoubleCoset.doubleCoset`.
- `Mathlib/GroupTheory/GroupAction/Iwasawa.lean`: `MulAction.IwasawaStructure`,
  `MulAction.IwasawaStructure.isSimpleGroup`.
- `Mathlib/GroupTheory/SpecificGroups/Alternating/Simple.lean`: `alternatingGroup.isSimpleGroup`.
  `Mathlib/GroupTheory/SpecificGroups/Alternating.lean`: `alternatingGroup.normal`.
  `Mathlib/Algebra/Group/Subgroup/Basic.lean`: `Subgroup.normalizer_eq_top`.
  `Mathlib/GroupTheory/SpecificGroups/Quaternion.lean`: `QuaternionGroup`.
  `Mathlib/GroupTheory/SpecificGroups/Dihedral.lean`: `DihedralGroup`.
- `Mathlib/LinearAlgebra/Projectivization/Action.lean`: the action of
  `Matrix.ProjectiveSpecialLinearGroup ι K` on `ℙ K (ι → K)`, its faithfulness, and the
  2-transitivity of `Matrix.SpecialLinearGroup ι K` on `ℙ K (ι → K)`.
  `Mathlib/LinearAlgebra/Projectivization/Basic.lean`: `Projectivization`, `Projectivization.map`.
- `Mathlib/Algebra/Module/Equiv/Basic.lean`: the group `V ≃ₗ[ℤ] V` and
  `AddEquiv.toIntLinearEquiv`. `Mathlib/Algebra/Ring/Aut.lean`: `RingAut`.
  `Mathlib/LinearAlgebra/SpecialLinearGroup.lean`: `SpecialLinearGroup`.
- `Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`: `QuadraticMap.polar`.
  `Mathlib/Algebra/Group/Action/Basic.lean`: `arrowAction`, the action `(g • F) a = F (g⁻¹ • a)`
  on functions.
- `Mathlib/GroupTheory/Sylow.lean`: `Sylow` and its action by automorphisms.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/NonzeroVectors.lean`:
  `TauCeti.nonzeroVectors`, `TauCeti.isPretransitive_nonzeroVectors`.
- `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/`: `TauCeti.GLSymplecticFin` and
  `TauCeti.JFin` (`Basic.lean`), `TauCeti.GLSymplecticFin.exists_mulVec_eq` (`Transitivity.lean`),
  `TauCeti.GLSymplecticFin.iwasawaStructure` (`Iwasawa.lean`),
  `TauCeti.GLSymplecticFin.commutator_eq_top_of_three_le` (`Perfect.lean`).
- `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/InverseTranspose.lean`:
  `Matrix.GeneralLinearGroup.inverseTranspose`.
  `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/LineHyperplane.lean`:
  `TauCeti.lineStabilizer`, `TauCeti.hyperplaneStabilizer`,
  `TauCeti.conj_smul_lineStabilizer_ne_hyperplaneStabilizer`.
- `TauCeti/LinearAlgebra/Projectivization/PSL/Simple.lean`:
  `Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_three_le_card`,
  `Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard`.
- `TauCeti/Topology/Compactification/OnePoint/MultipleTransitivity.lean`:
  `OnePoint.instIsMultiplyPretransitivePGL`, `OnePoint.existsUnique_pgl_smul_zero_one_infty_eq`.
- `TauCeti/GroupTheory/SpecificGroups/Affine/Basic.lean`: `TauCeti.AffineGroup`,
  `TauCeti.card_affineGroup`.
- `TauCeti/GroupTheory/SpecificGroups/CFSG/Suzuki/`: `TauCeti.suzukiGroup` (`Generated.lean`);
  `TauCeti.Suzuki.borelSubgroupOf`, `TauCeti.Suzuki.weylOf`,
  `TauCeti.Suzuki.mem_borelSubgroupOf_or_mem_doubleCoset`,
  `TauCeti.Suzuki.normalCore_borelSubgroupOf`, `TauCeti.Suzuki.isSimpleGroup_suzukiGroup`
  (`Torus.lean`, `Generated.lean` and `Simple.lean`); `TauCeti.Suzuki.unipotentSubgroupOf`
  (`Generated.lean`);
  `TauCeti.SuzukiLieIndex.groupEquivSuzukiGroup` (`Candidate.lean`).
- `TauCeti/GroupTheory/SpecificGroups/CFSG/SpecialUnitaryFrobenius.lean` and
  `BasicProperties/TwistedA.lean`: `TauCeti.ValidLieTypeIndex.galoisFieldTwistedFrobenius`,
  `TauCeti.ValidLieTypeIndex.mem_fixedSubgroup_galoisFieldTwistedFrobenius_iff`,
  `TauCeti.TypeALieIndex.specialUnitaryEquivFixedPoints`.
- `TauCeti/GroupTheory/SpecificGroups/CFSG/`: `TauCeti.PrimePower`, `TauCeti.LieTypeIndex`,
  `TauCeti.ValidLieTypeIndex`, `TauCeti.SporadicName` (`Index.lean`);
  `TauCeti.ValidLieTypeIndex.FixedPoints`, `TauCeti.ValidLieTypeIndex.Group`
  (`Assembly/LieType.lean`); `TauCeti.SporadicName.Group` (`Sporadic/Presentation.lean`);
  `TauCeti.CFSGIndex.Group`, `TauCeti.ClassificationStatement` (`Classification.lean`).
- `TauCeti/GroupTheory/SpecificGroups/CFSG/ReeG2/`: the short-root carrier of type `G₂` over
  `ZMod 3` and its points `TauCeti.ReeG2LieIndex.AmbientGroup` (`Carrier.lean`); the Steinberg
  endomorphism `TauCeti.ReeG2LieIndex.steinberg`, an odd power of the special isogeny
  (`TauCeti.ReeG2LieIndex.steinberg_def`, `TauCeti.ReeG2LieIndex.halfFrobenius_def`), and its
  fixed points `TauCeti.ReeG2LieIndex.FixedPoints` (`Basic.lean`).
  `TauCeti/GroupTheory/FixedSubgroup.lean`: `TauCeti.fixedSubgroup`.
- `TauCeti/Algebra/Lie/G2/ShortRoot/`: `Matrix.g2SpecialIsogeny` (`SpecialIsogeny.lean`);
  `TauCeti.G2ShortRoot.crossOperator` and `TauCeti.G2ShortRoot.invariantDualForm`
  (`CrossProduct/Basic.lean`); `TauCeti.G2ShortRoot.crossUnipotentMatrix`,
  `TauCeti.G2ShortRoot.crossUnipotentMatrix_mul_crossUnipotentMatrix` and
  `TauCeti.G2ShortRoot.eq_crossUnipotentMatrix_of_preservesG2Cross`
  (`CrossProduct/Unitriangular.lean`). In the namespace `TauCeti.G2ShortRoot.PrimeField`, under
  `PrimeField/`: `points`, `rootSubgroupPoints`, `weightTorusPoints` (`PointsFunctor.lean`);
  `specialIsogeny`, `coe_specialIsogeny`, `specialIsogeny_rootSubgroupPoints`,
  `specialIsogeny_weightTorusPoints` (`SpecialIsogeny.lean`);
  `preservesG2Cross_of_mem_points`, `preservesDualForm_of_mem_points`
  (`PreservesTensors.lean`); `coe_rootSubgroupPoints_inl_zero_eq_crossUnipotentMatrix`,
  `coe_rootSubgroupPoints_inl_one_eq_crossUnipotentMatrix`,
  `comap_upperUnitriangularGroup_eq_closure`, `comap_upperTriangularGroup_eq_closure`
  (`UpperTriangular.lean`); `existsUnique_weightTorusPoints_isUpperUnitriangular`
  (`DiagonalFactor.lean`); `reductiveCommHopfAlgProperty_finiteTypeCarrierAlgebra`
  (`Reductive.lean`).
- `TauCeti/GroupTheory/SpecificGroups/Sporadic/` and `CFSG/Sporadic/Mathieu/TwentyFour/`: the
  models `TauCeti.Sporadic.M11`, `TauCeti.Sporadic.M12`, `TauCeti.Sporadic.M24` and
  `TauCeti.Sporadic.HS` of SporadicOrders that are in the library.
- `TauCeti/LinearAlgebra/BilinearForm/SymplecticBasis.lean`:
  `LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J`.
- `TauCeti/GroupTheory/DoubleCoset/Orbits.lean`:
  `TauCeti.orbitRel_smul_iff_mem_doubleCoset_stabilizer`,
  `TauCeti.mem_doubleCoset_iff_mk_mem_orbit`.

### From TauCetiRoadmap.PrimitiveGroupSocles

- §1.3: regular normal subgroups, the action of `N ⋊[φ] H` on `N`, and the correspondence
  between multiple transitivity and the conjugation action of a point stabilizer.
- §1.4: a regular normal subgroup of a finite 2-transitive group is elementary abelian; a
  4-transitive group of degree at least four with a regular normal subgroup has degree four.
- §§3.1 to 3.3: the affine group, its subgroups containing the translations, and the
  recognition theorem.
- §§5.1 and 5.2: Burnside's theorem and its two cases.

### From TauCetiRoadmap.FiniteGroupInvariants

§0.7: `socle`, used in §5.5.

### From TauCetiRoadmap.SporadicOrders

Layer 0 (stabilizer chains: the order formula, orbits of a generated group, membership along a
base) and Layer 1: the carriers `M11`, `M12`, `M22`, `M23`, `M24`, `HS`, `Co3` with their orders
and the basic orbits of its table.

### From TauCetiRoadmap.CFSGBasicProperties

T2 (simplicity of the ordinary and graph-twisted groups, used for `²A₂(q)`); T3, §5.1 (the
simplicity of the Suzuki groups; and, for the Ree groups `²G₂(3^(2m+1))` with `m ≥ 1`,
`IsSimpleGroup` of the group of the index `reeG2 m`, together with the twisted root group, the
Borel subgroup and the Bruhat cells of the fixed points `H` of the Steinberg endomorphism on the
designated carrier, used in §3.5 in the form (S1) to (S3) stated there: the upper unitriangular
elements of `H` number `q³`; the upper triangular elements of `H` are the products of these
with the points `(λ^θ, λ)` of the weight torus; and `H = B_H ∪ U_H * (n₀ * n₁)³ * B_H`);
P1 (recognition and simplicity of the sporadic groups with permutation models).

### From TauCetiRoadmap.ReductiveGroups

Layer 7: the Bruhat decomposition of a connected reductive group with a split maximal torus,
named in the route of §3.5 for the carrier of type `G₂` as an alternative to its steps 5 to 7.

### From TauCetiRoadmap.PotentialAutomorphyDworkMotivesPartII

§0.5 (finite unitary groups and the order of `SU_n`) and §0.7 (any two nondegenerate Hermitian
forms over a finite field are isometric).

### From TauCetiRoadmap.QuadraticFormInvariantsPartII

§0.3: the extension theorem for quadratic forms in characteristic two, in the case of the field
with two elements.

### From TauCetiRoadmap.CFSGStatement

The index `TauCeti.CFSGIndex`, its groups, and the proposition
`TauCeti.ClassificationStatement`, which this roadmap mentions and does not use.

## References

- P. J. Cameron, *Finite permutation groups and finite simple groups*, Bull. London Math. Soc.
  13 (1981), 1–22, [doi:10.1112/blms/13.1.1](https://doi.org/10.1112/blms/13.1.1): Theorem 5.3
  and the table and notes that follow it.
- P. J. Cameron, *Permutation Groups*, London Mathematical Society Student Texts 45, Cambridge
  University Press, 1999: Theorem 4.11 and Tables 7.3 and 7.4.
- P. J. Cameron, *Notes on classical groups*, lecture notes, Queen Mary and Westfield College,
  2000, <https://webspace.maths.qmul.ac.uk/p.j.cameron/class_gps/cg.pdf>: §1.2 (Theorem 1.5,
  finite fields), §1.3 (semilinear maps), §2.1 (Theorem 2.4, Corollary 2.5 and Exercise 2.4),
  §2.3 (primitivity of 2-transitive groups, and the proof of Theorem 2.7), §2.5 (the proof of
  Theorem 2.11(d), `A₇` in `PSL₄(2)`), §3.6 (Theorem 3.15, Witt's lemma), §6.2 (the 2-transitive actions of `Sp_2m(2)` on quadratic forms) and §7.2 (Theorem 7.4, the
  Suzuki groups).
- C. W. Curtis, W. M. Kantor and G. M. Seitz, *The 2-transitive permutation representations of
  the finite Chevalley groups*, Trans. Amer. Math. Soc. 218 (1976), 1–59,
  [doi:10.1090/S0002-9947-1976-0422440-8](https://doi.org/10.1090/S0002-9947-1976-0422440-8):
  Main Theorem.
- J. D. Dixon and B. Mortimer, *Permutation Groups*, Graduate Texts in Mathematics 163, Springer,
  1996: §7.6 with Table 7.1 (sharply 2-transitive groups) and §7.7 (the finite 2-transitive
  groups), pp. 236–253.
- C. Hering, *Transitive linear groups and linear groups which contain irreducible subgroups of
  prime order*, Geom. Dedicata 2 (1974), 425–460, and II, J. Algebra 93 (1985), 151–164.
- B. Huppert and N. Blackburn, *Finite Groups III*, Springer, 1982: Chapter XII, §7
  (Theorem 7.3) and §9 (Theorems 9.1, 9.4, 9.8 and 9.10).
- W. M. Kantor, *Homogeneous designs and geometric lattices*, J. Combin. Theory Ser. A 38 (1985),
  66–74, [doi:10.1016/0097-3165(85)90022-6](https://doi.org/10.1016/0097-3165(85)90022-6): §2,
  the list of 2-transitive groups (pp. 67–68); §3, the orbits of the stabilizer of two points
  (pp. 68–69); §5, the proof of Theorem 3 (p. 73).
- M. W. Liebeck, *The affine permutation groups of rank three*, Proc. London Math. Soc. (3) 54
  (1987), 477–516, [doi:10.1112/plms/s3-54.3.477](https://doi.org/10.1112/plms/s3-54.3.477):
  Appendix 1, Hering's Theorem, with Tables 10 and 11.
- É. Mathieu, *Sur la fonction cinq fois transitive de 24 quantités*, J. Math. Pures Appl. (2) 18
  (1873), 25–46, <https://www.numdam.org/item/JMPA_1873_2_18__25_0/>: pp. 34–35 (degrees 11
  and 12), p. 41 (degree 24) and p. 45 (degree 23).
- G. Kemper, F. Lübeck and K. Magaard, *Matrix generators for the Ree groups `²G₂(q)`*,
  preprint of 24 October 2000, published in Communications in Algebra: the matrices
  `x_S(t, u, v)`, `h(t)` and `n`, and the group law of the root group (pp. 3–5 of the preprint).
- J. Tits, *Les groupes simples de Suzuki et de Ree*, Séminaire Bourbaki, tome 6 (1960–1961),
  exposé 210, pp. 65–82: §2, after Théorème 3 (p. 68), the 2-transitive action on the cosets of
  the Borel subgroup; §5 and Théorème 6 (p. 76), the Ree groups as groups of a polarity and
  their 2-transitive action.
- The GAP Group, *GAP: Groups, Algorithms, and Programming*, version 4.15, library file
  `grp/ree.gi`: the matrices `x(t, u, v)`, `h(λ)` and `r` of §3.5.
- R. A. Wilson, R. A. Parker, J. N. Bray et al., *ATLAS of Finite Group Representations*,
  version 3, <https://brauer.maths.qmul.ac.uk/Atlas/v3/>: the files `HSG1-p176bB0` and
  `M11G1-p12B0`.
- M. W. Liebeck, C. E. Praeger and J. Saxl, *Regular subgroups of primitive permutation groups*,
  Mem. Amer. Math. Soc. 203 (2010), no. 952: Lemma 3.1.

### Existing formalizations

- [finite-simple-groups-lean](https://github.com/KitaKen1/finite-simple-groups-lean) contains
  permutation models of the Mathieu groups, `HS` and `Co3`, and uses the 2-transitivity of `Co3`
  on 276 points in its simplicity proof.
- [AxiomMath/CFSG](https://github.com/AxiomMath/CFSG) contains sharply 3-transitive actions of
  `PGL₂`, split BN-pairs of rank one, and right near-fields.

Coordinate with the authors before integrating code from either, as required by the repository's
contribution rules; neither is a dependency of these targets.
