# Roadmap: residual finiteness and subgroup separability

**Summary.** Every group `G` carries a profinite topology. Its basic open sets are the cosets of
the subgroups of finite index. A subset of `G` is *separable* when it is closed in this
topology. Equivalently, every element outside it is separated from it in some finite quotient.
`G` is *residually finite* (RF) when the trivial subgroup is separable. It is *LERF*, or
subgroup separable, when every finitely generated subgroup is separable. These properties turn
infinite problems into finite ones. They give solutions of the word and generalized word
problems for finitely presented groups, and Malcev's theorem that finitely generated RF groups
are Hopfian. In low-dimensional topology, through Scott's criterion, they promote immersed
surfaces and complexes to embedded ones in finite covers. This roadmap builds the classical,
purely group-theoretic theory: everything that needs no hyperbolic or cubical geometry beyond
the hyperbolic plane.

The headline theorems are these.

- *Finite index.* Let `G₀ ≤ G` have finite index. A subset of `G₀` is closed in the profinite
  topology of `G₀` exactly when it is closed in that of `G`. So `H ≤ G` is separable in `G`
  exactly when `H ∩ G₀` is separable in `G₀`, and RF and LERF are invariants of commensurability.
  Virtual retracts of RF groups are separable.
- *Linear groups (Malcev).* Every finitely generated subgroup of `GL_n(R)`, `R` a commutative
  ring, is residually finite, and hence Hopfian. With Selberg's lemma, every finitely generated
  subgroup of `GL_n(F)`, `F` a field of characteristic `0`, is virtually torsion-free. So are
  finitely generated subgroups of `PSL(2, ℂ)` and `PSL(2, ℝ)`.
- *Polycyclic groups (Hirsch, Malcev).* Virtually polycyclic groups, in particular finitely
  generated virtually nilpotent groups, are LERF.
- *Virtual fibres.* Let `G₀ ≤ G` have finite index and let `N ⊴ G₀` be finitely generated with
  `G₀/N` virtually polycyclic (for instance `G₀/N ≅ ℤ`). Then every finite-index subgroup of `N`
  is separable in `G`.
- *Free groups and free products (M. Hall; Burns, Romanovskii).* Every finitely generated
  subgroup of a free group is a free factor of a subgroup of finite index. Free groups and
  virtually free groups are LERF. A free product of LERF groups is LERF, and a free product of
  RF groups is RF.
- *Graphs of groups (Hempel's criterion).* The fundamental group of a finite graph of finite
  groups is virtually free. Consider a finite graph of groups with vertex groups `A_v`. Suppose
  each `A_v` carries a family of finite-index normal subgroups, with trivial intersection, in
  whose topology the edge groups are closed. Suppose also that the families can be shrunk
  compatibly along every edge. Then the fundamental group is RF and its vertex groups are
  separable. In particular amalgams and HNN extensions of RF groups over finite groups are RF.
- *Scott's criterion.* Let `X` be a connected, locally path-connected, semilocally simply
  connected space and let `H ≤ π₁(X)`. Then `H` is separable exactly when every compact subset
  of the cover `X_H` maps injectively into an intermediate finite cover.
- *Right-angled Coxeter groups (Haglund).* Let `W` be a right-angled Coxeter group and `H ≤ W`.
  Let `E ⊆ W` be wall-convex, containing `1` and left `H`-invariant, with `H\E` finite. Then
  every element of `E` outside `H` is separated from `H` by a subgroup of finite index.
- *Scott's theorem.* The fundamental group of every compact surface is LERF, and so is every
  cocompact discrete subgroup of `PSL(2, ℝ)`. The route is Scott's: the reflection group of the
  regular right-angled pentagon is LERF, and it contains the genus-two surface group with
  finite index. Along the way: every torsion-free cocompact Fuchsian group is a closed
  orientable surface group.

The roadmap builds on Mathlib's `Group.ResiduallyFinite`, profinite completion and Coxeter
groups. It uses Tau Ceti's residual finiteness of free groups and Malcev's Hopf theorem, its
Stallings graphs, graphs of groups and covering-space classification, and its hyperbolic plane.
FreeGroupsAndLimitGroups supplies Stallings graphs, Bass–Serre theory and the combinatorial
surface groups. FuchsianOrbifolds and FuchsianOrbifoldsPartII supply Poincaré's polygon theorem
and Nielsen cores. BallQuotientsAndComplexHyperbolicLattices supplies Selberg's lemma. This
roadmap belongs to the family on the path to Agol's virtual Haken theorem. Its results feed:

- RightAngledArtinGroupsAndSpecialCubeComplexes and CubulatedHyperbolicGroupsAreVirtuallySpecial
  (virtual retracts, Scott's criterion, finite-index transfer);
- the roadmap that proves Hempel's theorem that 3-manifold groups are RF (Malcev, Hempel's
  criterion);
- VirtualPropertiesOfThreeManifoldGroups (finite-index transfer, Selberg, the virtual-fibre
  lemma, Burns–Romanovskii).

Layer 1 sets up the profinite topology, separability, RF and LERF. Layer 2 treats finite index.
Layer 3 is linear groups and Layer 4 polycyclic groups. Layer 5 is the virtual-fibre lemma and
Layer 6 retracts. Layers 7–9 treat free groups, free products and graphs of groups. Layer 10 is
Scott's criterion. Layer 11 is right-angled Coxeter groups, and Layer 12 is Scott's theorem.

## Conventions

- **Groups.** `G` is a `Group`; no finiteness is assumed unless stated. "Finitely generated"
  means Mathlib's `Group.FG` for groups and `Subgroup.FG` for subgroups. "Finite index" means
  `Subgroup.FiniteIndex`.
- **The profinite topology.** `profiniteTopology G : TopologicalSpace G` is the topology
  generated by the left cosets `g • (K : Set G)` of the finite-index subgroups `K`. It is a type
  synonym's topology, never an instance on `G`. A set is *separable* when it is closed in it:
  `IsSeparable (S : Set G) := IsClosed[profiniteTopology G] S`, and for a subgroup
  `Subgroup.IsSeparable H := IsSeparable (H : Set G)`. "Closed" and "open" without qualification
  refer to this topology.
- **RF.** Residual finiteness is Mathlib's class `Group.ResiduallyFinite`. No second RF
  predicate is introduced.
- **LERF.** `Group.IsLERF G : Prop := ∀ H : Subgroup G, H.FG → H.IsSeparable`. "Subgroup
  separable" is a synonym used in prose only.
- **Virtual properties.** `G` is *virtually P* when some finite-index subgroup has P. Virtually
  polycyclic and virtually free are defined in Layers 4 and 7.
- **Retracts.** `H ≤ G` is a retract when there is `ρ : G →* H` with `ρ h = h` for `h ∈ H`. It
  is a virtual retract when it is a retract of a finite-index subgroup containing it (Minasyan,
  Definition 1.1).
- **Coverings.** Coverings are Mathlib's `IsCoveringMap`. The cover attached to
  `H ≤ π₁(X, x₀)` is Tau Ceti's `UniversalCover.subgroupQuotientProj x₀ H`.
- **Surface groups.** `S⁺(g, m)` and `S⁻(g, m)` are Tau Ceti's presented groups
  `TauCeti.SurfaceGroup.Orientable g m` and `TauCeti.SurfaceGroup.Nonorientable g m`
  (FreeGroupsAndLimitGroups §6.1).
- **The hyperbolic plane.** It is Mathlib's `UpperHalfPlane`, with its isometry group
  `ℍ ≃ᵢ ℍ ≃* PGL(2, ℝ)` (Tau Ceti `TauCeti.UpperHalfPlane.pglEquivIsometryEquiv`). Geodesic lines
  are Tau Ceti's `geodesicLine g`, and reflections in them are Tau Ceti's `geodesicReflection g`.
  A *Fuchsian group* is a discrete subgroup of `PSL(2, ℝ)`.
- **Coxeter groups.** A Coxeter group is Mathlib's `CoxeterMatrix.Group` with its
  `CoxeterSystem`. It is *right-angled* when every off-diagonal entry of the matrix is `2` or `0`
  (the latter meaning no relation). Walls and half-spaces follow Mathlib's reflections
  `CoxeterSystem.IsReflection` and length: the reflection `t` *separates* `w` from `1` when
  `ℓ(t w) < ℓ(w)`.
- "Proved here" means the route is written out in full in this README; it claims no novelty.

## Layer 1: the profinite topology

### 1.1 The profinite topology

Define `profiniteTopology G`. Prove the following.

- The cosets `g K` of finite-index subgroups `K`, equivalently of finite-index normal subgroups,
  form a basis. Every such coset is clopen.
- Left and right multiplication and inversion are continuous, so this is a group topology.
- Every homomorphism `G →* G'` is continuous for the two profinite topologies.
- Every homomorphism to a finite group, with the discrete topology, is continuous. The profinite
  topology is the coarsest topology with this property (AFW (A.17)).
- A subgroup is open if and only if it has finite index. A subgroup is closed if and only if it
  is the intersection of the finite-index subgroups containing it (Minasyan §2.3).

*Needs:* Mathlib `TopologicalSpace.generateFrom`, `Subgroup.FiniteIndex`,
`Subgroup.normalCore`, `Subgroup.finiteIndex_normalCore`, `FiniteIndexNormalSubgroup`.

**Checks.**

- On `ℤ` the closed subgroups are `0` and the `nℤ`, `n ≥ 1`: every subgroup of `ℤ` is closed.
- On a finite group the topology is discrete.
- On `ℚ`, which has no proper subgroup of finite index, the topology is indiscrete. So `{0}` is
  not closed and the topology is not Hausdorff.

### 1.2 Separable subsets and subgroups

Define `IsSeparable` and `Subgroup.IsSeparable`. Prove the equivalences of Wilton, Lemma 1.2,
for a subgroup `H`:

- `H` is separable;
- for every `g ∉ H` there is a finite-index `K ≤ G` with `H ≤ K` and `g ∉ K`;
- for every `g ∉ H` there is a finite-index normal `N` with `g ∉ H N`;
- for every `g ∉ H` there is a homomorphism `f` to a finite group with `f g ∉ f(H)`.

For subsets, prove: `S` is separable if and only if for every `g ∉ S` there is a finite-index
normal `N` with `g ∉ S N`. Separable sets are closed under finite unions and arbitrary
intersections. They are closed under left and right translation and inversion, and under
preimages by homomorphisms. Finite unions of cosets of a separable subgroup are separable.
Every finite-index subgroup is separable. A normal subgroup `N` is separable if and only if
`G ⧸ N` is RF.

Prove the following, with a proof. Let `H ≤ A ≤ G` with `[A : H]` finite and `H` separable in
`G`. Then there is a finite-index `L ≤ G` with `A ∩ L = H` (Minasyan, Lemma 2.4).

*Needs:* §1.1; Mathlib `Group.ResiduallyFinite`, `residuallyFinite_iff_exists_finiteIndex`,
`QuotientGroup.mk`.

**Checks.**

- The criterion "`G ⧸ N` is RF" characterizes separability only for normal `N`. In `F₂` the
  subgroup `⟨a⟩` is separable (Layer 7), but this says nothing about its normal closure: a
  definition of separability through the quotient by the normal closure tests the wrong
  subgroup.
- In `ℚ` the subgroup `ℤ` is not separable, since the only finite-index subgroup is `ℚ`.

### 1.3 Residual finiteness

Mathlib's `Group.ResiduallyFinite` is the definition. Prove the following.

- `G` is RF if and only if `profiniteTopology G` is Hausdorff, if and only if `{1}` is separable.
- If `G` is RF, every finite subset of `G` is separable.
- RF passes to subgroups and to finite products (Mathlib instances) and to arbitrary direct
  products `Π i, G i` of RF groups.
- If a finite-index subgroup of `G` is RF, so is `G` (the normal core argument).
- If `G` is RF and `F ⊴ G` is finite, then `G ⧸ F` is RF: for `g ∉ F`, separate `g` from the
  finite set `F`.
- *Finitely many subgroups of each index.* A finitely generated group has finitely many
  subgroups of each finite index `n`. The subgroups of index `n` correspond to the transitive
  actions on `Fin n` with a marked point. These are homomorphisms to the finite group
  `Equiv.Perm (Fin n)`, finitely many by Tau Ceti `IsMulFG.finite_monoidHom`. So the
  intersection of all subgroups of index `n` is characteristic, of finite index, and contained in
  each of them.
- Malcev's Hopf theorem is Tau Ceti's `Group.ResiduallyFinite.injective_of_surjective`; it is
  restated nowhere here.

*Needs:* §§1.1–1.2; Mathlib `Group.ResiduallyFinite`; Tau Ceti `IsMulFG.finite_monoidHom`.

**Checks.**

- `ℚ` and the Prüfer group `ℤ[1/p]/ℤ` are not RF: they have no proper finite-index subgroups.
  `BS(1, 2) = ℤ[1/2] ⋊ ℤ` is RF, by Layer 3, since it is
  `⟨[[2, 0], [0, 1]], [[1, 1], [0, 1]]⟩ ≤ GL₂(ℤ[1/2])`.
- `BS(2, 3)` is finitely generated and not Hopfian (the surjection `a ↦ a²`, `t ↦ t`), hence not
  RF, although it has nontrivial finite quotients: a definition of RF asking only for some
  nontrivial finite quotient would admit it.

### 1.4 The profinite completion

Prove: for `G : GrpCat`, `H ≤ G` is separable if and only if `H` is the preimage under Mathlib's
`ProfiniteGrp.ProfiniteCompletion.eta G` of the closure of its image in
`ProfiniteGrp.ProfiniteCompletion.completion G`. Prove also that `G` is RF if and only if `eta`
is injective; this is Mathlib's `etaFn_injective_iff_residuallyFinite`, restated nowhere. More
generally, the profinite topology on `G` is the topology induced by `eta`. (Proved here: both
topologies have the preimages of the open normal subgroups of the completion as a basis at `1`,
and these are exactly the finite-index normal subgroups of `G`, by
`ProfiniteGrp.ProfiniteCompletion.preimage` and the projections of the limit.)

*Needs:* §1.2; Mathlib `ProfiniteGrp.ProfiniteCompletion.completion`,
`ProfiniteGrp.ProfiniteCompletion.etaFn_injective_iff_residuallyFinite`,
`ProfiniteGrp.ProfiniteCompletion.denseRange`.

### 1.5 LERF

Define `Group.IsLERF`. Prove the following.

- LERF implies RF.
- LERF passes to subgroups. Let `A ≤ G` and `H ≤ A` be finitely generated, and `a ∈ A ∖ H`. Then
  `K ∩ A` separates `a` from `H` whenever the finite-index `K ≤ G` does.
- LERF passes to retracts: a retract of a LERF group is LERF, as a subgroup.
- LERF is invariant under isomorphism.
- *Separability is inherited by subgroups.* If `H ≤ G` is separable and `A ≤ G`, then `H ∩ A`
  is separable in `A`: the inclusion is continuous.

Finite-index overgroups are §2.2.

*Needs:* §§1.1–1.3.

**Checks.**

- Finite groups and `ℤⁿ` are LERF. Every subgroup of a finitely generated abelian group is
  closed, because quotients of finitely generated abelian groups are RF.
- `F₂ × F₂` is RF but not LERF (Allenby–Gregorac, through Mihailova's subgroups). LERF is not
  closed under direct products. This is a remark, not a target.

### Examples

In `ℤ`, `{0}` and `5ℤ` are closed. The set `ℕ` is not closed: every coset `a + kℤ` meets it, so
its closure is `ℤ`.

### Dependencies

Mathlib and Tau Ceti only.

## Layer 2: finite index

### 2.1 The topology on a finite-index subgroup

Prove MMP Lemma 2.2. Let `G₀ ≤ G` have finite index and `C₀ ⊆ G₀`. The following are
equivalent: `C₀` is closed in the profinite topology of `G₀`; `C₀` is closed in that of `G`;
`C₀ = C ∩ G₀` for some closed `C ⊆ G`. Hence the profinite topology of `G₀` is the subspace
topology, and `G₀` is clopen in `G`. Route: MMP Lemma 2.2 and Claim 2.3. A finite-index subgroup
of `G₀` has finite index in `G`, and `gK ∩ G₀` is a finite union of cosets of `K ∩ G₀`.

*Needs:* §§1.1–1.2; Mathlib `Subgroup.FiniteIndex`, `Subgroup.index_inf_le`.

### 2.2 Separability across finite index

Prove MMP Corollary 2.4. For `H, G₀ ≤ G` with `G₀` of finite index, `H` is separable in `G` if
and only if `H ∩ G₀` is separable in `G₀`. The route: `H` is a finite union of cosets of
`H ∩ G₀`, then apply §2.1. Deduce the following.

- If `G` has a finite-index subgroup that is RF, then `G` is RF.
- If `G` has a finite-index subgroup that is LERF, then `G` is LERF (Wilton, Lemma 1.4). For `H`
  finitely generated, `H ∩ G₀` is finitely generated by Mathlib's Schreier lemma
  `Subgroup.fg_of_index_ne_zero`.
- RF and LERF are commensurability invariants: if `G` and `G'` have isomorphic finite-index
  subgroups, then `G` is LERF if and only if `G'` is.

*Needs:* §2.1; §1.5; Mathlib `Subgroup.fg_of_index_ne_zero`, `Subgroup.subgroupOf`.

**Checks.**

- `ℤ ⋊ ℤ/2 = D_∞` is LERF, as an index-2 overgroup of `ℤ`.
- The Klein bottle group `S⁻(2, 0)` contains `ℤ²` with index 2, so it is LERF.

### 2.3 Subgroups with a normal finite-index piece

Prove the following. Let `H ≤ G`, `G₀ ≤ G` of finite index, `H ∩ G₀` normal in `G₀`, and
`G₀ ⧸ (H ∩ G₀)` RF. Then `H` is separable in `G`. This is the step "H₀ is obviously separable
in G₀, so H is separable in G" of MMP §5.1 (proof of Corollary 1.5, Case 1). Route: §1.2 (a
normal subgroup with RF quotient is separable) and §2.2.

*Needs:* §§1.2, 2.2.

### Examples

The finite-index subgroup `2ℤ × ℤ` of `ℤ²` meets the subgroup `H = ⟨(1, 0)⟩` in `2ℤ × 0`, which
is normal with RF quotient `ℤ/2 × ℤ`. §2.3 applies, and so does the abelian Check of §1.5.

### Dependencies

Layer 1.

## Layer 3: linear groups

### 3.1 Ideals of finite index in finitely generated rings

Prove the following. Let `A` be a commutative ring that is finitely generated as a ring, that is
a finite-type `ℤ`-algebra. Then the ideals `I` with `A ⧸ I` finite have intersection `0`.
Route, proved here:

- `A` is Noetherian (Hilbert basis theorem) and Jacobson. For every maximal ideal `𝔪`, `A ⧸ 𝔪`
  is a field finitely generated as a `ℤ`-algebra, hence finite, by
  `finite_of_finite_type_of_isJacobsonRing`.
- Then `A ⧸ 𝔪ᵏ` is finite for every `k`: each `𝔪ⁱ/𝔪ⁱ⁺¹` is a finite-dimensional `A/𝔪`-vector
  space.
- For `a ≠ 0` pick a maximal ideal `𝔪` containing the annihilator of `a`, so that `a ≠ 0` in the
  localization `A_𝔪`. Krull's intersection theorem `Ideal.iInf_pow_eq_bot_of_isLocalRing` in
  `A_𝔪` gives `k` with `a ∉ 𝔪ᵏ A_𝔪`, hence `a ∉ 𝔪ᵏ`.

*Needs:* Mathlib `Algebra.FiniteType`, `isJacobsonRing_of_finiteType`,
`finite_of_finite_type_of_isJacobsonRing`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`,
`IsLocalization.AtPrime`, `Algebra.FiniteType.isNoetherianRing`.

**Checks.**

- `A = ℤ`: the ideals `nℤ`, with intersection `0`.
- `A = ℚ` is not finitely generated as a ring, and its only ideal of finite index is `ℚ`: the
  finite-generation hypothesis is needed.

### 3.2 Malcev's theorem

Prove: let `R` be a commutative ring, `ι` a finite type and `Γ ≤ GL ι R` a finitely generated
subgroup. Then `Γ` is residually finite. Route (Malcev; AFW (C.25); Wehrfritz, Theorem 4.3).
The entries of the generators and of their inverses generate a finitely generated subring `A`,
and `Γ ≤ GL ι A`. For an ideal `I` of finite index the reduction `GL ι A → GL ι (A ⧸ I)` has
finite target. By §3.1 a nontrivial `γ` has an entry of `γ − 1` outside some such `I`.

Corollaries:

- finitely generated linear groups are Hopfian (Tau Ceti
  `Group.ResiduallyFinite.injective_of_surjective`);
- the same for subgroups of `SL ι R` and of `PSL(2, R)` for a field `R`: the image of a finitely
  generated `Γ ≤ PSL(2, R)`. Route: its preimage in `SL(2, R)` is finitely generated, being an
  extension of `Γ` by `{±1}`. Then `Γ ≅ Γ̃ ⧸ (Γ̃ ∩ {±1})` with `Γ̃ ∩ {±1}` finite and central;
  a quotient of an RF group by a finite normal subgroup is RF by §1.3.

*Needs:* §3.1; §1.3; Mathlib `Matrix.GeneralLinearGroup`, `Matrix.ProjectiveSpecialLinearGroup`,
`RingHom.mapMatrix`; Tau Ceti `Group.ResiduallyFinite.injective_of_surjective`.

**Checks.**

- `SL(n, ℤ)` is RF through the congruence quotients `SL(n, ℤ/m)`.
- `BS(1, 2) ≤ GL₂(ℤ[1/2])` is RF, as in §1.3.
- `BS(2, 3)` is not linear over any commutative ring, since it is not Hopfian.

### 3.3 Consequences of Selberg's lemma

Selberg's lemma in eigenvalue form is BallQuotientsAndComplexHyperbolicLattices §6.3
(`selberg_lemma`): the normal finite-index subgroup it produces is neat in the sense of
AdelicAlgebraicGroups §4.3, hence torsion-free in characteristic `0`. Deduce the following.

- Every finitely generated `Γ ≤ GL ι F`, `F` a field of characteristic `0`, has a torsion-free
  normal subgroup of finite index.
- The same for finitely generated subgroups of `SL(2, ℂ)`, `PSL(2, ℂ)` and `PSL(2, ℝ)`. Route
  for `PSL(2, F)`: take the preimage `Γ̃ ≤ SL(2, F)` and a torsion-free finite-index normal
  `Λ ≤ Γ̃`. Then `-1 ∉ Λ`, so `Λ` maps isomorphically to its image. If `λ̄` has finite order `n`,
  then `λ^(2n) = 1`, so `λ = 1`. The image is torsion-free, normal and of finite index.
- A finitely generated linear group in characteristic `0` that is virtually LERF is LERF (§2.2).

This is the form in which MMP §5.1 and VirtualPropertiesOfThreeManifoldGroups use Selberg's
lemma for Kleinian groups.

*Needs:* BallQuotientsAndComplexHyperbolicLattices §6.3; AdelicAlgebraicGroups §4.3; §§2.2, 3.2; Mathlib
`Matrix.ProjectiveSpecialLinearGroup`, `IsOfFinOrder`.

**Checks.**

- `SL(2, ℤ)` has the torsion-free normal subgroup `Γ(3)` of index 24.
- In characteristic `p` the conclusion fails: the group of Check 4 of
  BallQuotientsAndComplexHyperbolicLattices §6.3 has `p`-torsion in every finite-index subgroup.

### Dependencies

Layers 1–2; Mathlib commutative algebra; BallQuotientsAndComplexHyperbolicLattices §6.3 for §3.3.

## Layer 4: polycyclic groups

### 4.1 Polycyclic groups

Define `Group.IsPolycyclic G`. It holds when there is a finite chain
`⊥ = G₀ ≤ G₁ ≤ ⋯ ≤ G_n = ⊤` of subgroups with each `G_i` normal in `G_{i+1}` and each quotient
`G_{i+1} ⧸ G_i` cyclic. Write it with `Fin (n + 1) → Subgroup G` and Mathlib's `subgroupOf` and
`IsCyclic`. Define `Group.IsVirtuallyPolycyclic G`: some finite-index subgroup is polycyclic.
Prove the following.

- Subgroups and quotients of polycyclic groups are polycyclic.
- Extensions of polycyclic groups by polycyclic groups are polycyclic.
- Polycyclic groups are solvable (`IsSolvable`), and every subgroup is finitely generated.
- Conversely, a solvable group all of whose subgroups are finitely generated is polycyclic
  (Hirsch). Write the subgroup condition as Mathlib's `WellFoundedGT (Subgroup G)`, the maximal
  condition; prove its equivalence with "every subgroup is finitely generated". Route: the
  derived series has finitely generated abelian factors, and a finitely generated abelian group
  has a series with cyclic factors.
- Finitely generated abelian groups are polycyclic. Finite solvable groups are polycyclic.
- Virtually polycyclic groups: the class is closed under subgroups, quotients and extensions,
  and every virtually polycyclic group has a polycyclic normal subgroup of finite index (the
  normal core).

*Needs:* Mathlib `IsSolvable`, `derivedSeries`, `IsCyclic`, `Subgroup.subgroupOf`,
`Subgroup.FG`, `Subgroup.normalCore`; Tau Ceti `MonoidHom.wellFoundedGT_subgroup`.

**Checks.**

- `ℤ²`, the integer Heisenberg group and `ℤ² ⋊_A ℤ` for `A ∈ SL(2, ℤ)` are polycyclic.
- `BS(1, 2)` is solvable but not polycyclic: its subgroup `ℤ[1/2]` is not finitely generated. So
  "solvable and finitely generated" is not a correct definition.
- `S₃` is polycyclic; `A₅` is virtually polycyclic but not polycyclic.

### 4.2 Hirsch length

Prove: the number of infinite factors in a series as in §4.1 does not depend on the series.
Define `Group.hirschLength G` for polycyclic `G` as this number. Prove:

- it is additive on extensions;
- it is unchanged on passing to a subgroup of finite index;
- it is `0` exactly for finite groups.

Extend it to virtually polycyclic groups through any polycyclic finite-index subgroup. Route:
Schreier's refinement theorem for subnormal series, as in Tau Ceti's composition series files
(`TauCeti/GroupTheory/CompositionSeries/Refinement.lean`). A refinement of a cyclic factor has
exactly one infinite factor if the factor was infinite and none otherwise.

*Needs:* §4.1; Tau Ceti `TauCeti/GroupTheory/CompositionSeries/Refinement.lean`.

**Checks.**

- `h(ℤⁿ) = n`; `h(Heisenberg) = 3`; `h(ℤ² ⋊_A ℤ) = 3`.
- `h(N) < h(G)` whenever `N ⊴ G` and `G ⧸ N` is infinite; this is the induction step of §4.5.

### 4.3 Finitely generated nilpotent groups

Prove that a finitely generated nilpotent group is polycyclic. Route: the factors
`γ_i ⧸ γ_{i+1}` of the lower central series are abelian and generated by the images of the
left-normed commutators of length `i` in the generators, hence finitely generated. Deduce that
finitely generated virtually nilpotent groups are virtually polycyclic.

*Needs:* §4.1; Mathlib `lowerCentralSeries`, `Group.IsNilpotent`.

### 4.4 Infinite abelian normal subgroups

Prove: every infinite virtually polycyclic group `G` has an infinite finitely generated abelian
normal subgroup. Route, proved here:

- Let `G₀ ⊴ G` be polycyclic of finite index and `D_k` its derived series. Each `D_k` is
  characteristic in `G₀`, hence normal in `G`.
- Let `k` be largest with `D_k` infinite, so that `D_{k+1}` is finite. Let `C` be the centralizer
  of `D_{k+1}` in `D_k`; it is normal in `G` and of finite index in `D_k`, hence infinite.
- `[C, C] ≤ C ∩ D_{k+1}`, which is central in `C`, so `C` has class at most `2` and finite
  derived subgroup.
- With `N = 2 · |[C, C]|`, the map `x ↦ x^N` is a homomorphism on `C`, by the class-2 identity
  `(xy)^N = x^N y^N [y, x]^(N(N−1)/2)`. Its image `A` is abelian, since
  `[x^N, y^N] = [x, y]^(N²) = 1`. It is characteristic in `C`, hence normal in `G`, and finitely
  generated.
- `A` is infinite. Otherwise every element of `C` would have order dividing `N · |A|`, and a
  finitely generated nilpotent periodic group is finite (§4.3).

*Needs:* §§4.1–4.3; Mathlib `Subgroup.centralizer`, `commutatorElement`.

### 4.5 Virtually polycyclic groups are LERF

Prove Malcev's theorem: every virtually polycyclic group is LERF. In particular it is RF
(Hirsch), and so is every finitely generated virtually nilpotent group. By §2.2 it suffices to
treat `G` virtually polycyclic and `H ≤ G` arbitrary; every subgroup is finitely generated.
Show that `H` is the intersection of the subgroups `HN` with `N ⊴ G` of finite index. Proved
here by induction on `h(G)`:

- If `h(G) = 0`, `G` is finite.
- Otherwise §4.4 gives an infinite finitely generated abelian `A ⊴ G`. Let `A^m` be the subgroup
  of `m`-th powers, characteristic in `A` and of finite index in it. Then `h(G ⧸ A^m) < h(G)`,
  so by induction `HA^m` is an intersection of finite-index subgroups.
- It remains to show `⋂_m HA^m = H`. If `g = ha` lies in every `HA^m`, then
  `a ∈ (H ∩ A) A^m` for every `m`. In the finitely generated abelian group `A ⧸ (H ∩ A)` the
  subgroups `m · (A ⧸ (H ∩ A))` meet in `0`. So `a ∈ H ∩ A` and `g ∈ H`.

*Needs:* §§2.2, 4.2, 4.4; §1.2.

**Checks.**

- The Heisenberg group is LERF; its center `ℤ` is separable.
- `BS(1, 2)` is RF but not LERF: `⟨a⟩ = ℤ` is not separable. The element `t⁻¹ a t` (a "square
  root" of `a` in `ℤ[1/2]`) lies in its closure, since in every finite quotient the image of `a`
  has odd order and so is a power of the image of `a²`. A route that tried to drop polycyclicity
  for solvability would fail here.

### Dependencies

Layers 1–2; Mathlib; Tau Ceti's composition series.

## Layer 5: virtual fibres

### 5.1 Finite-by-virtually-polycyclic groups

Prove: if `F ⊴ E` is finite and `E ⧸ F` is virtually polycyclic, then `E` is virtually
polycyclic. Route: the centralizer `C` of `F` has finite index. `C ∩ F` is finite abelian and
central in `C`, and `C ⧸ (C ∩ F)` embeds in `E ⧸ F`. So `C` is (finite abelian)-by-(virtually
polycyclic), and §4.1 concludes.

*Needs:* §4.1.

### 5.2 The virtual-fibre separability lemma

Prove the following. Let `G₀ ≤ G` have finite index and let `N ⊴ G₀` be finitely generated with
`G₀ ⧸ N` virtually polycyclic. Then every finite-index subgroup `K` of `N` is separable in `G`.
In particular every `H ≤ G` containing some such `K` with finite index, for instance `H ∩ G₀ = N`
with `G₀ ⧸ N ≅ ℤ` as for virtual fibres of fibred 3-manifolds, is separable in `G`. Proved here.

- Let `K'` be the intersection of all subgroups of `N` of index `[N : K]`. It has finite index,
  is characteristic in `N` (§1.3) and contained in `K`, hence normal in `G₀`.
- `G₀ ⧸ K'` is finite-by-(virtually polycyclic), hence virtually polycyclic (§5.1), hence LERF
  (§4.5).
- So the finite subgroup `K ⧸ K'` is separable in `G₀ ⧸ K'`. Its preimage `K` is separable in
  `G₀` (§1.2) and so in `G` (§2.2).
- A subgroup `H` containing `K` with finite index is a finite union of cosets of `K`, hence
  separable.

This is the separability of virtual fibre subgroups in MMP §5.1 (proof of Corollary 1.5, Case 1)
and Proposition 5.3. It is consumed by VirtualPropertiesOfThreeManifoldGroups through
TamenessAndTheCoveringTheorem's dichotomy.

*Needs:* §§1.2, 1.3, 2.2, 4.5, 5.1.

**Checks.**

- `G = F₂ ⋊_φ ℤ` (a free-by-cyclic group), `N = F₂`: every finite-index subgroup of `F₂` is
  separable in `G`. So is `N` itself.
- Finite generation of `N` is used. In `F₂ = ⟨a, b⟩` the kernel `N` of `F₂ → ℤ`, `a ↦ 1`,
  `b ↦ 0`, is infinitely generated. Its subgroups of index `2` are infinitely many, so the
  characteristic-subgroup step fails. The conclusion still holds for this `N`, since `F₂` is
  LERF, but the lemma's proof does not apply.

### Dependencies

Layers 1, 2 and 4.

## Layer 6: retracts

### 6.1 Retracts and virtual retracts are separable

Prove the following.

- In an RF group a retract `H` is separable. It is the equalizer `{g | ρ g = g}` of two
  continuous maps to a Hausdorff space (§1.3).
- Virtual retracts of RF groups are separable (Minasyan, Lemma 2.2), by §2.2.
- The calculus of Minasyan, Lemma 3.2: virtual retracts restrict to intermediate subgroups. They
  pull back along homomorphisms injective on `H`. They are preserved by automorphisms and
  conjugation, by composition (`F ≤vr H ≤vr G` gives `F ≤vr G`), and by products.
- Minasyan Remark 3.1: `H ≤vr G` if and only if some `N ≤ G` normalized by `H` has `H ∩ N = 1`
  and `HN` of finite index.

*Needs:* §§1.3, 2.2.

### 6.2 Groups in which finitely generated subgroups are virtual retracts

Define property (LR), every finitely generated subgroup is a virtual retract, and (VRC), every
cyclic subgroup is a virtual retract (Minasyan, Definition 1.2). Prove Minasyan, Lemma 2.3: (VRC)
implies RF. Prove Lemma 5.1: (LR) and (VRC) pass to subgroups, and (LR) implies LERF.

*Needs:* §6.1.

**Checks.**

- `ℤⁿ` has (LR): every subgroup `B` is a virtual retract. Take a complement of the saturation of
  `B` and a finite-index subgroup of the saturation containing `B` as a direct summand.
- The integer Heisenberg group is LERF (§4.5) but not (VRC). Suppose `ρ : K → ⟨z⟩` retracts a
  finite-index `K` onto the center `⟨z⟩`. Some power `z^m`, `m ≥ 1`, is a commutator `[x, y]`
  with `x, y ∈ K`. Then `z^m = ρ(z^m) = [ρ x, ρ y] = 1`, a contradiction. So (LR) is strictly
  stronger than LERF.

### Dependencies

Layers 1–2.

## Layer 7: free groups

### 7.1 M. Hall's theorem

Prove M. Hall's theorem (Wilton, Corollary 3.4). Let `F` be a free group of finite rank and
`H ≤ F` finitely generated. Then there is a finite-index `F' ≤ F` with `H ≤ F'` and `H` a free
factor of `F'`. Moreover, for any finite `S ⊆ F ∖ H`, `F'` can be chosen with `S ∩ F' = ∅`.
Route: the Stallings graph `Γ(H)` is finite and folded (FreeGroupsAndLimitGroups §2.7). For
each `s ∈ S`, the path reading `s` from the base vertex is either not closed or not defined; add
it to `Γ(H)` as a hanging path where it leaves the graph and fold. Every letter then labels a
partial injection of the finite vertex set; extend each to a permutation. The result is a
finite, complete, folded graph `Γ'` containing `Γ(H)` as a subgraph, in which no `s ∈ S` reads a
closed path at the base vertex. Its subgroup `F'` has finite index
(FreeGroupsAndLimitGroups §2.11). A maximal tree of `Γ(H)` extends to one of `Γ'`, so the basis
of §2.8 for `H` is part of a basis for `F'`.

*Needs:* FreeGroupsAndLimitGroups §2.7, §2.8, §2.11; Tau Ceti
`Subgroup.finiteIndex_iff_finite_and_isComplete_subgroupGraph`, `Subgroup.subgroupGraph`.

**Checks.**

- `H = ⟨a²⟩ ≤ F(a, b)`: one completion is the 2-vertex graph with an `a`-cycle and a `b`-loop at
  each vertex, giving `F' = ⟨a², b, a b a⁻¹⟩` of index 2 with `H` a free factor.
- `H = ⟨a, b a b⁻¹⟩` has infinite index and rank 2; its completion to index 2 is
  `⟨a, b a b⁻¹, b²⟩`.

### 7.2 Free and virtually free groups are LERF

Prove the following.

- Free groups of any rank are LERF and have (LR). A finitely generated subgroup of `FreeGroup α`
  lies in `FreeGroup β` for a finite `β ⊆ α`, which is a retract, and §§6.1, 7.1 apply
  (Minasyan, Corollary 5.3).
- Define `Group.IsVirtuallyFree G`: some finite-index subgroup satisfies Mathlib's
  `IsFreeGroup`. Virtually free groups are LERF (§2.2).
- Surface groups with nonempty boundary `S±(g, m + 1)` are LERF, being free
  (FreeGroupsAndLimitGroups §6.2, Tau Ceti `TauCeti/GroupTheory/SurfaceGroup/Free.lean`).

*Needs:* §§2.2, 6.2, 7.1; FreeGroupsAndLimitGroups §6.2; Mathlib `IsFreeGroup`,
`FreeGroup.map`.

**Checks.**

- `SL(2, ℤ)` and `PSL(2, ℤ) ≅ ℤ/2 ∗ ℤ/3` are virtually free, hence LERF. The commutator subgroup
  of `PSL(2, ℤ)` is free of rank 2 and of index 6.

### Dependencies

Layers 1–2 and 6; FreeGroupsAndLimitGroups Layer 2.

## Layer 8: free products

### 8.1 Finite actions of free products

Prove: for groups `A`, `B` and a set `Ω`, actions of `Monoid.Coprod A B` on `Ω` correspond
bijectively to pairs of an `A`-action and a `B`-action on `Ω`. The same holds for
`Monoid.CoprodI` over any family. So a finite-index subgroup of `A ∗ B` is the stabilizer of a
point in a finite set with arbitrary independent actions of `A` and `B`. Route: Mathlib's
universal property `Monoid.Coprod.lift` into `Equiv.Perm Ω`.

*Needs:* Mathlib `Monoid.Coprod.lift`, `Monoid.CoprodI.lift`, `MulAction.stabilizer`.

### 8.2 The Burns–Romanovskii theorem

Prove: a free product of LERF groups (over any index type) is LERF (Burns; Romanovskii; Wilton,
Theorem 3.5). Proved here by the permutation form of Wilton's argument, for `G = A ∗ B`. The
general case is the same with one replacement set per orbit of each factor. Let `H ≤ G` be
finitely generated and `g ∉ H`. Let `Ω_∞ = H\G`, the right cosets with the right action.

- Let `Ω₀ ⊆ Ω_∞` be the finite set of cosets `Hw`, with `w` running over the prefixes of the
  reduced words (Mathlib's normal form of `Monoid.Coprod`) of a finite generating set of `H` and
  of `g`.
- For each `A`-orbit `O` of `Ω_∞` meeting `Ω₀`, choose `Hw ∈ O`. Then `O ≅ (A ∩ w⁻¹Hw)\A`. The
  subgroup `A ∩ w⁻¹Hw` is a vertex stabilizer of `H` acting on the Bass–Serre tree of `A ∗ B`. It
  is conjugate in `H` to a free factor of `H` (Kurosh, FreeGroupsAndLimitGroups §4.11), hence a
  retract of a finitely generated group, hence finitely generated. By LERF of `A` choose a
  finite-index `A_O ⊇ A ∩ w⁻¹Hw` such that the finitely many points of `Ω₀ ∩ O` have distinct
  images in `A_O\A`. Do the same for `B`.
- Let `Ω` be the union of the finite `A`-sets `A_O\A` and `B`-sets `B_O\B`, glued along the
  images of `Ω₀`. Let `A` act trivially on points in no `A`-replacement, and likewise `B`. By
  §8.1 this is a finite `G`-set.
- Its partial maps agree with `Ω_∞` along every step between points of `Ω₀`. So the base point
  `H` is fixed by the generators of `H` and moved by `g`. The stabilizer is the required
  finite-index subgroup.

Deduce:

- a free product of RF groups is RF (Gruenberg), the case `H = 1`, where LERF of the factors is
  only used for the trivial subgroups `A ∩ w⁻¹w = 1`;

*Needs:* §8.1; §§1.2, 1.5; FreeGroupsAndLimitGroups §4.5, §4.7, §4.11; Mathlib
`Monoid.Coprod`, `Monoid.CoprodI`.

**Checks.**

- `ℤ/2 ∗ ℤ/2 = D_∞` and `ℤ² ∗ ℤ` are LERF.
- `F₂ × F₂` is not LERF, so the theorem is special to free products.

### Dependencies

Layers 1, 7; FreeGroupsAndLimitGroups Layer 4.

## Layer 9: graphs of groups

### 9.1 Finite graphs of finite groups are virtually free

Prove Serre, *Trees*, II.2.6, Proposition 11. Let `𝔸` be a graph of groups (Tau Ceti
`TauCeti.GraphOfGroups`) over a finite connected graph with finite vertex groups. Then
`π₁(𝔸, T)` has a homomorphism to a finite group that is injective on every vertex group. Its
kernel is free of finite index, so `π₁` is virtually free, LERF (§7.2) and RF. Proved here.

- Let `n = ∏_v |A_v|`. Every `A_v` acts freely on a set `Ω` of size `n`. Its restriction to any
  edge group is a free action on `n` points, and any two free actions of a finite group on sets
  of the same size are isomorphic.
- So along the edges of a maximal tree the actions can be chosen to agree on edge groups. For
  each remaining edge `e`, a bijection `t_e` of `Ω` conjugates the `α_e`-action to the
  `ω_e`-action.
- Tau Ceti's `GraphOfGroups.π₁Tree.lift` gives `π₁ → Equiv.Perm Ω`, injective on vertex groups.
- Its kernel meets every conjugate of every vertex group trivially, so it acts freely on the
  Bass–Serre tree and is free (FreeGroupsAndLimitGroups §4.8).

*Needs:* §7.2; FreeGroupsAndLimitGroups §§4.2, 4.7, 4.8; Tau Ceti `TauCeti.GraphOfGroups`,
`TauCeti.GraphOfGroups.π₁Tree`, `TauCeti.GraphOfGroups.π₁Tree.lift`.

**Checks.**

- `SL(2, ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6`: the construction gives a homomorphism to `Sym(24)` injective on
  `ℤ/4` and `ℤ/6`, with free kernel.
- `BS(1, 2)` is a graph of groups with infinite vertex group `ℤ` and is not virtually free:
  finiteness of vertex groups is used.

### 9.2 Hempel's criterion

Prove the following group form of Hempel's argument (Hempel 1987; Wilton–Zalesskii, proof of
Theorem 3.7). Let `𝔸` be a graph of groups over a finite connected graph, with
`G = π₁(𝔸, T)`. Suppose that for each vertex `v` there is a family `𝒩_v` of finite-index normal
subgroups of `A_v` such that:

- (H1) `𝒩_v` is closed under finite intersections and `⋂ 𝒩_v = 1`;
- (H2) for each dart `e` at `v` and each `a ∈ A_v ∖ α_e(A_e)` there is `N ∈ 𝒩_v` with
  `a ∉ α_e(A_e) N`;
- (H3) for every family `(N_v ∈ 𝒩_v)` there is a family `(M_v ∈ 𝒩_v)` with `M_v ≤ N_v` and
  `α_e⁻¹(M_{src e}) = ω_e⁻¹(M_{tgt e})` for every dart `e`.

Then `G` is RF, and every vertex group is separable in `G`. Proved here.

- Let `g ∈ G` be nontrivial or outside `A_v`. Its normal form (Tau Ceti
  `TauCeti.GraphOfGroups.normalForm`) involves finitely many vertex-group letters, each outside
  the relevant edge group when the path has positive length.
- (H1) and (H2) give `N_v` keeping these letters nontrivial and outside the edge groups. (H3)
  shrinks them to a compatible family `M_v`.
- The quotient graph of finite groups `A_v ⧸ M_v`, with edge groups `A_e ⧸ α_e⁻¹(M)`, receives
  `G`. The image of the normal form is still reduced, so `g` survives (FreeGroupsAndLimitGroups
  §4.3).
- The quotient group is RF by §9.1.

*Needs:* §9.1; FreeGroupsAndLimitGroups §4.3; Tau Ceti `TauCeti.GraphOfGroups.normalForm`,
`TauCeti.GraphOfGroups.π₁Tree.lift`.

**Checks.**

- For an amalgam `A ∗_C B` of RF groups with `C` finite, (H3) holds with families meeting `C`
  trivially. (H2) holds because `C` is finite, hence separable.
- (H2) cannot be dropped. Let `A = BS(1, 2)` and `C = ⟨a⟩`, which is not separable (§4.5 Check),
  and let `D = A ∗_C A` be the double. For `x` in the closure of `C` but not in `C`, the element
  `x x̄⁻¹` (with `x̄` the copy of `x` in the second factor) is nontrivial in `D`. Every
  homomorphism to a finite group agrees on the two copies of `C`, hence on `x` and `x̄`, and so
  kills it. So `D` is not RF.

### 9.3 Amalgams and HNN extensions over finite groups

Deduce from §9.2:

- `A ∗_C B` and `A ∗_C` are RF whenever `A`, `B` are RF and `C` is finite (Baumslag).
- The fundamental group `G` of a finite graph of virtually free groups with finite edge groups is
  virtually free, hence LERF (§7.2).
  - Route: choose free normal finite-index `N_v ⊴ A_v` meeting the finite edge-group images
    trivially. They are compatible, so `G` maps onto `π₁` of the finite graph of finite groups
    `A_v ⧸ N_v`, injectively on edge groups.
  - The preimage `G'` of a free finite-index subgroup of the target (§9.1) acts on the
    Bass–Serre tree of `G` with trivial edge stabilizers and vertex stabilizers inside
    conjugates of the `N_v`.
  - So `G'` is a free product of free groups and a free group (FreeGroupsAndLimitGroups §4.8,
    §4.11), hence free.
- In particular a free product of finitely many virtually free groups is virtually free.

*Needs:* §§7.2, 9.1, 9.2; FreeGroupsAndLimitGroups §4.5, §4.8, §4.11; Mathlib `Monoid.PushoutI`,
`HNNExtension`.

### Dependencies

Layers 1, 7 and 8; FreeGroupsAndLimitGroups Layer 4; Tau Ceti graphs of groups.

## Layer 10: Scott's criterion

### 10.1 Covers attached to finite-index subgroups

Tau Ceti classifies connected covers of a path-connected, locally path-connected, semilocally
simply connected `X` by subgroups of `π₁(X, x₀)`. The cover of `H` is
`UniversalCover.subgroupQuotientProj x₀ H`. It covers that of `K` exactly when `H ≤ K`
(`TauCeti.UniversalCover.exists_isCoveringMap_subgroupQuotientProj_comp_eq_iff_le`). The number of
sheets is the index (`IsCoveringMap.card_fiber_eq_index`). Prove the dictionary the criterion
uses: for `H ≤ K` of finite index there is an intermediate cover `X_H → X_K → X` with `X_K → X`
finite-sheeted. A based loop at `x₀` lifts to a closed loop in `X_K` exactly when its class lies
in `K`.

*Needs:* Tau Ceti `TauCeti.UniversalCover.subgroupQuotientProj`,
`TauCeti.UniversalCover.exists_isCoveringMap_subgroupQuotientProj_comp_eq_iff_le`,
`IsCoveringMap.card_fiber_eq_index`; Mathlib `IsCoveringMap`.

### 10.2 Scott's criterion

Prove Scott's criterion (Scott 1978, Lemma 1.4; Wilton, Lemma 1.3; AGM 2016, §5.5) for `X` as in
§10.1 and `H ≤ π₁(X, x₀)`. The following are equivalent:

1. `H` is separable;
2. for every compact `C ⊆ X_H` there is a finite-index `K ⊇ H` such that the projection
   `X_H → X_K` is injective on `C`;
3. for every `g ∉ H` there is a finite-sheeted cover `X̂ → X` in which the lift of a loop
   representing `g` ends at a point different from the ends of the lifts of all loops in `H`.

Route: Wilton, Lemma 1.3, with compact sets in place of finite subcomplexes. For (1) ⇒ (2),
cover `C` by finitely many evenly covered path-connected open sets. Two points of `C` with the
same image in `X` differ by the class of a loop, one for each of finitely many pairs of these
sets. Separate these finitely many classes from `H`.

State also the form AGM 2016 §5.5 uses. For a connected CW complex `X` and a finite subcomplex
`Δ ⊆ X_H`, there is an intermediate finite-sheeted cover into which `Δ` embeds. This is (2)
with `C = Δ`, compact by Mathlib.

*Needs:* §§10.1, 1.2.

**Checks.**

- `X = S¹ ∨ S¹`, `H = ⟨a²⟩`: `X_H` contains a circle reading `a²`, and the index-2 cover of
  §7.1 Check embeds it.
- For `X` with `π₁(X) = BS(1, 2)` and `H = ⟨a⟩`, the compact set consisting of the lift of the
  loop `t⁻¹ a t` together with the base point does not embed in any intermediate finite cover.

### Dependencies

Layer 1; Tau Ceti covering spaces.

## Layer 11: right-angled Coxeter groups

### 11.1 Walls, half-spaces and convexity

For a Coxeter system `(W, s)` (Mathlib `CoxeterSystem`), a reflection `t` separates `w` from `w'`
when exactly one of `ℓ(t w) < ℓ(w)` and `ℓ(t w') < ℓ(w')` holds. Prove:

- `t` separates `w` from `w t'` for the simple reflection `t' = s i` exactly when
  `t = w s_i w⁻¹`;
- the reflections separating `w` from `w'` are finite in number, `ℓ(w⁻¹w')` of them. Route via
  Mathlib's left inversion sequences and Tau Ceti's strong exchange condition
  `TauCeti/GroupTheory/Coxeter/StrongExchange.lean`.

A set `E ⊆ W` is *wall-convex* when it contains every `w` for which no single reflection
separates `w` from all elements of `E`. Equivalently, `E` is an intersection of half-spaces
`{w | ℓ(t w) < ℓ(w)}` and their complements. Prove that a wall-convex set contains every `w`
lying on a minimal gallery between two of its points: `ℓ(e⁻¹w) + ℓ(w⁻¹e') = ℓ(e⁻¹e')`.

*Needs:* Mathlib `CoxeterSystem`, `CoxeterSystem.IsReflection`, `CoxeterSystem.length`,
`CoxeterSystem.leftInvSeq`; Tau Ceti `TauCeti/GroupTheory/Coxeter/StrongExchange.lean`.

**Checks.**

- In `D_∞ = ⟨s₁, s₂⟩` the wall-convex sets are the intervals of the line of chambers.
- In the right-angled `ℤ/2 × ℤ/2 = ⟨s₁, s₂⟩` the wall-convex sets are `∅`, the singletons, the
  four pairs of adjacent elements and the whole group. The diagonal pairs `{1, s₁s₂}` and
  `{s₁, s₂}` are not, nor is any set of three elements.

### 11.2 The folding action

Let `(W, s)` be right-angled, `H ≤ W`, and `E ⊆ W` wall-convex and left `H`-invariant. Define,
for `w ∈ E` and a simple reflection `s_i`, `w ⋆ s_i = w s_i` if `w s_i ∈ E`, and `w ⋆ s_i = w`
otherwise. Prove that this extends to a right action of `W` on `E` commuting with left
multiplication by `H`, hence to a right action on `H\E`. Proved here: check the Coxeter
relations.

- `s_i²`: both cases return `w`.
- `(s_i s_j)² = 1` for commuting `s_i ≠ s_j`: the residue `{w, w s_i, w s_j, w s_i s_j}` meets
  `E` in `1`, `2` or `4` elements. By convexity it never meets it in `3`, nor in a diagonal pair
  (Check of §11.1). In each case the composite is the identity.

Right-angledness is used: in a dihedral residue of order `2m`, a convex arc of length `k` folds
to an action in which `s_i s_j` has order `k`. This divides `m` for every possible `k` only when
`m = 2`.

*Needs:* §11.1; Mathlib `CoxeterMatrix.Group`, `CoxeterSystem.simple`, `PresentedGroup.toGroup`.

### 11.3 Separation in right-angled Coxeter groups

Prove (Haglund 2008; the combinatorial core of Scott 1978): let `(W, s)` be right-angled,
`H ≤ W`, `E ⊆ W` wall-convex with `1 ∈ E`, left `H`-invariant and with `H\E` finite. Then for
every `g ∈ E ∖ H` there is a finite-index `K ≤ W` with `H ≤ K` and `g ∉ K`. Proved here: `K` is
the stabilizer of the class `H·1` in the action of §11.2.

- `H ≤ K`: a reduced word for `h ∈ H` spells a minimal gallery from `1` to `h`. It stays in `E`
  by §11.1, so the folding action follows the true right action at each step.
- `[W : K] ≤ |H\E|`.
- For `g ∈ E ∖ H` the same argument gives `H·1 ⋆ g = Hg ≠ H·1`.

*Needs:* §§11.1, 11.2.

**Checks.**

- `W = D_∞`, `H = ⟨s₁⟩`, `E = {1, s₁, s₂, s₁s₂}`: `|H\E| = 2`, and the resulting `K` has index 2
  and excludes `s₂`.
- For `E = W` and `H = 1` with `W` infinite, `H\E` is infinite: the finiteness hypothesis is
  used.

### Dependencies

Mathlib Coxeter groups; Tau Ceti `TauCeti/GroupTheory/Coxeter/`.

## Layer 12: Scott's theorem

### 12.1 Torsion-free cocompact Fuchsian groups are surface groups

Prove: let `Γ ≤ PSL(2, ℝ)` be discrete, torsion-free and cocompact. Then `Γ ≅ S⁺(g, 0)` with
`4π(g − 1) = area(Γ\ℍ)`, and `g ≥ 2`. Route.

- FuchsianOrbifolds §2.4 (Tau Ceti
  `Subgroup.IsCofinite.exists_sidePairing_relatorQuotientTo_bijective`) gives a finite-sided
  convex Dirichlet polygon `D` with a side pairing presenting `Γ`. The generators are the
  side-pairing maps; the relations are the pairing relations and one vertex-cycle relation per
  finite vertex cycle.
- Since `Γ` is cocompact there are no ideal vertices. Since it is torsion-free, every cycle
  transformation is trivial and every cycle angle sum is `2π`.
- The dual polygonal complex has one vertex, one edge per pair of sides and one face per vertex
  cycle, with boundary word the cycle word. It is a `SurfaceModel` (FreeGroupsAndLimitGroups
  §6.0a): its vertex link is the boundary circle of `D`. It is orientable, since the pairings
  preserve orientation, and its face presentation (§6.0c) is the Poincaré presentation.
- FreeGroupsAndLimitGroups §6.1a gives `Γ ≅ S⁺(g, 0)`. Euler characteristic
  `1 − #(side pairs) + #(cycles) = 2 − 2g`.
- Gauss–Bonnet for `D` (FuchsianOrbifolds §4.5, Tau Ceti
  `TauCeti/Analysis/Complex/UpperHalfPlane/Polygon/GaussBonnet.lean`) gives
  `area(D) = −2πχ`, which is positive, so `g ≥ 2`.

*Needs:* FuchsianOrbifolds §2.3, §2.4, §4.5; FreeGroupsAndLimitGroups §6.0a, §6.0c, §6.1a; Tau Ceti
`Subgroup.IsCofinite.exists_sidePairing_relatorQuotientTo_bijective`.

**Checks.**

- The regular octagon with angles `π/4` and the standard pairing `a b a⁻¹ b⁻¹ c d c⁻¹ d⁻¹` has one
  vertex cycle of 8 vertices. Its dual complex is the standard genus-2 polygon reversed, and the
  area is `4π`.

### 12.2 The right-angled pentagon group

Let `M₅` be the right-angled Coxeter matrix on `Fin 5`: `M i i = 1`, `M i j = 2` when `j = i ± 1`
mod 5, and `0` otherwise. Let `W₅ = M₅.Group`. Fix a regular right-angled pentagon `P ⊂ ℍ` with
sides on the geodesic lines `geodesicLine g_i`, `i ∈ Fin 5`, in cyclic order. It exists: its
circumradius is determined by the angle condition. Prove the following.

- Sending `s_i` to `geodesicReflection g_i` gives `ρ : W₅ →* (ℍ ≃ᵢ ℍ)`. Adjacent sides meet at
  right angles, so the products of adjacent reflections are rotations by `π`.
- `ρ` is injective with discrete image, and `P` is a fundamental domain: the tiles `ρ(w) P` cover
  `ℍ` and have disjoint interiors.
- Route: the orientation-preserving subgroup `W₅⁺ = ρ⁻¹(PSL(2, ℝ))`, of index 2. Its fundamental
  polygon is `Q = P ∪ r₁P`, an octagon after marking the midpoints of the two straight sides
  through the corners of the reflected side. Its side pairings are
  `geodesicReflectionComp g₁ g_i`, taking the side on line `i` to its mirror image. Its vertex
  cycles satisfy the angle condition. Each corner of `P` off side `1` forms, with its mirror
  image, a cycle of two right angles whose transformation is a rotation by `π`. Each marked
  midpoint is a cycle of angle `π` with transformation of order 2.
- Tau Ceti's Poincaré polygon theorem
  (`TauCeti.UpperHalfPlane.ConvexPolygon.SidePairing.isFundamentalDomain_carrier_of_isParabolic`,
  `…relatorQuotientTo_bijective_of_isParabolic`) presents `W₅⁺`. Comparing presentations with the
  Reidemeister–Schreier presentation of the kernel of `W₅ → ℤ/2`, `s_i ↦ 1`, gives injectivity.
  This is the pattern Tau Ceti uses for triangle groups
  (`TauCeti/Analysis/Complex/UpperHalfPlane/Polygon/SidePairing/DoubleTriangle.lean`).
- The stabilizer in `W₅` of a point of `P` is generated by the reflections in the sides of `P`
  containing it: it is trivial, some `⟨s_i⟩`, or some `⟨s_i, s_{i+1}⟩`.
- The *walls* are the fixed lines of the reflections `ρ(t)`, `t` a reflection of `W₅`. Each wall
  is a union of sides of tiles, since angles are right. `t` separates `w` from `w'` in the sense
  of §11.1 exactly when the wall of `ρ(t)` separates the interiors of `ρ(w)P` and `ρ(w')P`.

*Needs:* §11.1; FuchsianOrbifolds §§2.2–2.3; Tau Ceti
`TauCeti.UpperHalfPlane.geodesicReflection`, `TauCeti.UpperHalfPlane.geodesicReflectionComp`,
`TauCeti.UpperHalfPlane.pglEquivIsometryEquiv`; Mathlib `CoxeterMatrix.Group`.

**Checks.**

- The area of `P` is `3π − 5 · π/2 = π/2`, so `W₅⁺` has covolume `π`. Its orbifold Euler
  characteristic is `1 − 5/2 + 5/4 = −1/4` for `W₅`.
- No regular Euclidean right-angled pentagon exists; the construction is hyperbolic.

### 12.3 Walls approximate convex sets, and convex cocompactness

Prove the following.

- *Wall separation.* There is `D > 0` such that for every closed convex `C ⊆ ℍ` and every `x`
  with `d(x, C) > D`, some wall separates `x` from `C`. Route: let `p` be the nearest point of
  `C`. Every vertex of the tiling is within the diameter `δ` of `P` of the midpoint `m` of
  `[p, x]`. Of the two perpendicular walls through a vertex near `m`, one makes angle at least
  `π/4` with `[p, x]`. When `d(p, x)` is large compared with `δ`, the angle of parallelism shows
  that this wall meets neither the line perpendicular to `[p, x]` at `p` nor the one at `x`. Hence
  it separates `x` from `C`, which lies beyond the first line.
- *Convex cocompactness.* Let `H ≤ W₅` be finitely generated and `F ⊂ W₅` finite. There is a
  closed convex `H`-invariant `C ⊆ ℍ` with `C/H` compact containing `ρ(H F) x₀` (`x₀` the centre
  of `P`). Route: let `H⁺ = H ∩ W₅⁺`. If `H⁺` is nonelementary, take a closed neighbourhood of
  its Nielsen core (FuchsianOrbifoldsPartII §0.2–§0.3). The core is `H`-invariant, since `H`
  normalizes `H⁺`, and it has compact quotient because `W₅⁺` has no parabolic elements. If `H⁺`
  is finite, take the convex hull of the finite set `ρ(H F) x₀`. If it is virtually cyclic and
  infinite, take a neighbourhood of the axis.
- Consequently, let `Ĉ` be the intersection of the closed half-planes bounded by walls that
  contain `C`, and `E = {w | ρ(w) P ⊆ Ĉ}`.
  - A tile's interior meets no wall, so a tile meeting the interior of `Ĉ` lies in `Ĉ`.
  - `E` is wall-convex (§12.2), left `H`-invariant, and contains `H F`.
  - `Ĉ` lies within `D` of `C`, by wall separation. Since `C/H` is compact and the tiling is
    locally finite, `H\E` is finite.

*Needs:* §12.2; FuchsianOrbifoldsPartII §0.2, §0.3; Tau Ceti
`TauCeti/Analysis/Complex/UpperHalfPlane/HalfPlane.lean`,
`TauCeti/Analysis/Complex/UpperHalfPlane/ConvexHull.lean`; Mathlib `UpperHalfPlane.dist_eq`.

### 12.4 The pentagon group is LERF

Prove: `W₅` is LERF (Scott 1978). Route: given finitely generated `H` and `g ∉ H`, apply §12.3
with `F = {1, g}` and §11.3.

*Needs:* §§11.3, 12.3.

### 12.5 Surface groups and cocompact Fuchsian groups are LERF

Prove (Scott 1978; Wilton, Corollary 3.8) the following.

- *Every surface group `S±(g, m)` is LERF.* Route.
  - For `m ≥ 1`, this is §7.2.
  - The closed groups with `χ ≥ 0` are trivial, `ℤ/2`, `ℤ²` or the Klein bottle group (§2.2
    Check). Each is LERF.
  - Let `W₅ → (ℤ/2)³` send `s₀, …, s₄` to `e₁, e₂, e₁, e₂, e₃`. It is onto and injective on
    every `⟨s_i, s_{i+1}⟩`. Its kernel `K₅` has index 8.
  - `K₅` lies in `W₅⁺`, since the sum of the coordinates is the orientation character
    `s_i ↦ 1`.
  - `K₅` is torsion-free. A nontrivial element of finite order in `W₅⁺` is elliptic and fixes a
    point of `ℍ`. That point lies in a tile, so by §12.2 the element is conjugate to some
    `s_i s_{i+1}`, whose image `e_a + e_b` is nonzero.
  - `K₅` is cocompact with quotient area `8 · π/2 = 4π`, so `K₅ ≅ S⁺(2, 0)` by §12.1. Hence
    `S⁺(2, 0)` is LERF (§§1.5, 12.4).
  - For `g ≥ 2`, the kernel of `S⁺(2, 0) → ℤ/(g − 1)`, `a₁ ↦ 1`, other generators `↦ 0`, is
    `S⁺(g, 0)` by FreeGroupsAndLimitGroups §6.4.
  - For `g ≥ 3`, the kernel of `S⁻(g, 0) → ℤ/2`, `c_i ↦ 1`, is `S⁺(g − 1, 0)`. By
    FreeGroupsAndLimitGroups §6.4 it is a closed surface group with `χ = 4 − 2g`. Its lifted
    polygon model consists of two copies of the `2g`-gon `c₁c₁⋯c_gc_g`, and every `c_i`-side
    joins the two copies. After reversing the orientation of the second copy, every edge is
    traversed once in each direction by the two face words, so the model is orientable (FreeGroupsAndLimitGroups §6.0a,
    `SurfaceModel.IsOrientable`), and its genus is `g − 1`.
  - §§1.5 and 2.2 conclude.
- *Every cocompact Fuchsian group is LERF.* Route: it is finitely generated (FuchsianOrbifolds
  §2.4). By §3.3 it has a torsion-free finite-index subgroup, which is `S⁺(g, 0)` by §12.1.

*Needs:* §§1.5, 2.2, 3.3, 7.2, 12.1, 12.2, 12.4; FreeGroupsAndLimitGroups §6.0a, §6.4;
FuchsianOrbifolds §2.4.

**Checks.**

- `S⁺(2, 0)` is not virtually free (it is one-ended), so §7.2 alone does not give it.
- The triangle groups `Δ(2, 3, 7)` and `Δ(2, 4, 5)` are cocompact Fuchsian, hence LERF.

### Dependencies

Layers 1–3, 7 and 11; FuchsianOrbifolds Layer 2 and §4.5; FuchsianOrbifoldsPartII Layer 0;
FreeGroupsAndLimitGroups Layer 6.

## Downstream consumers

- **RightAngledArtinGroupsAndSpecialCubeComplexes** (planned): virtual retracts are separable
  (§6.1), for the Haglund–Wise canonical retraction; separability across finite index (§2.2);
  Scott's criterion (§10.2); RF of linear groups (§3.2).
- **CubulatedHyperbolicGroupsAreVirtuallySpecial** (planned): Scott's criterion in the form of
  AGM 2016 §5.5 (§10.2); finite-index transfer (§2.2); §1.2 (Minasyan Lemma 2.4).
- **RelativelyHyperbolicGroupsAndDehnFilling** (planned): §§1.2, 2.2 for MMP §2.
- **Hempel's theorem** that π₁ of every compact 3-manifold is RF: Malcev (§3.2) and Hempel's
  criterion (§9.2). The theorem is assigned to a later 3-manifold roadmap; it is not in
  GeometricTopologyPartII (TauCetiRoadmap PR #3784).
- **VirtualPropertiesOfThreeManifoldGroups** (planned): separability across finite index and
  LERF of subgroups and finite-index overgroups (§§1.5, 2.2); Selberg's lemma for Kleinian groups
  (§3.3); the virtual-fibre lemma (§5.2).
- **VirtualHakenTheorem** (planned): the 3-manifold LERF assembly (closed case, MMP
  Proposition 5.3, Corollary 9.4) uses LERF of subgroups and finite-index overgroups
  (§§1.5, 2.2), Selberg's lemma for Kleinian groups (§3.3) and Scott's criterion (§10.2).
- **TamenessAndTheCoveringTheorem** (planned): Burns–Romanovskii (§8.2), for reducing Cor 9.4 to
  freely indecomposable groups.
- **SeifertFiberedSpacesAndGraphManifolds** (being written): LERF of surface groups and cocompact
  Fuchsian groups (§12.5), virtually free (§7.2) and virtually polycyclic groups (§4.5); Malcev
  (§3.2); finite-index transfer (§2.2).

## Scope and ownership

This roadmap owns the profinite topology of discrete groups; separable sets; residual finiteness
beyond Mathlib's definition; LERF; finite-index transfer; Malcev's theorems for linear and
polycyclic groups; polycyclic groups and Hirsch length; the virtual-fibre lemma; retracts and
properties (LR), (VRC); M. Hall's theorem; Burns–Romanovskii; virtual freeness of finite graphs of
finite groups; Hempel's criterion; Scott's criterion; the folding argument for right-angled
Coxeter groups; Scott's theorem for surface groups and cocompact Fuchsian groups; and
"torsion-free cocompact Fuchsian groups are closed orientable surface groups".

Already in the pinned libraries and not restated: `Group.ResiduallyFinite` and its instances
(Mathlib); the profinite completion and `etaFn_injective_iff_residuallyFinite` (Mathlib); RF of
free groups (Tau Ceti `FreeGroup.instResiduallyFinite`); Malcev's Hopf theorem (Tau Ceti
`Group.ResiduallyFinite.injective_of_surjective`); Stallings graphs, the Schreier formula and
Howson's theorem (Tau Ceti); covering-space classification (Tau Ceti).

Left to other roadmaps:

- Selberg's lemma itself: BallQuotientsAndComplexHyperbolicLattices §6.3. Neat elements and
  neat levels of adelic groups: AdelicAlgebraicGroups §4.3 (`Neat.IsNeatAut`,
  `Neat.IsNeatLevel`). §3.3 uses only the torsion-free consequence.
- Residually free and fully residually free groups, and `G`-separation by a group `H`:
  FreeGroupsAndLimitGroups §§5.3, 8.1. Residual freeness implies RF through
  `FreeGroup.instResiduallyFinite`; this roadmap does not restate it.
- Special and virtually special groups: PolyhedralAndCubicalComplexesDictionary §9.4
  (TauCetiRoadmap PR #6414, open). Their separability properties are
  RightAngledArtinGroupsAndSpecialCubeComplexes's.
- Bass–Serre theory, Kurosh, surface-group presentations and their finite-index subgroups:
  FreeGroupsAndLimitGroups Layers 2, 4 and 6.
- Poincaré's polygon theorem, Dirichlet polygons and Nielsen cores: FuchsianOrbifolds,
  FuchsianOrbifoldsPartII.
- Separability that needs hyperbolicity or cube complexes, including QCERF, Haglund–Wise
  canonical completion and retraction, and separability of quasiconvex subgroups of virtually
  special groups: RightAngledArtinGroupsAndSpecialCubeComplexes, CubicalHierarchiesAndCombination
  and CubulatedHyperbolicGroupsAreVirtuallySpecial. MMP's relatively quasiconvex separation:
  RelativelyHyperbolicGroupsAndDehnFilling.
- Hempel's theorem that 3-manifold groups are RF: a later 3-manifold roadmap, which consumes
  §§3.2 and 9.2. This roadmap states only the group-theoretic criterion.
- LERF of Seifert fibred manifold groups: SeifertFiberedSpacesAndGraphManifolds. All 3-manifold LERF
  assembly: VirtualPropertiesOfThreeManifoldGroups.
- RFRS: RightAngledArtinGroupsAndSpecialCubeComplexes.
- Profinite groups and their cohomology: Mathlib and ProfiniteCohomology.

Not treated here: conjugacy separability; double-coset and product separability
(Ribes–Zalesskii, Niblo); profinite rigidity and Grothendieck pairs; residual `p`-finiteness
beyond Tau Ceti's free-group result.

Open prior art. The Office Hours roadmap RightAngledArtinGroups (TauCetiRoadmap PR #6806, open)
treats right-angled Coxeter groups through Mathlib's `CoxeterMatrix.Group`, as Layer 11 does. It
has no separability content. The Dictionary roadmaps (CoarseGeometryOfGroupsDictionary, merged;
PolyhedralAndCubicalComplexesDictionary, PR #6414, open) define no object of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/GroupTheory/ResiduallyFinite.lean`: `Group.ResiduallyFinite`,
  `Group.residuallyFinite_iff_exists_finiteIndex`,
  `Group.residuallyFinite_iff_forall_finiteIndexNormalSubgroup`, the instances for finite groups,
  subgroups and products; used in Layer 1 and throughout.
- `Mathlib/GroupTheory/FiniteIndexNormalSubgroup.lean`: `FiniteIndexNormalSubgroup`; Layer 1.
- `Mathlib/GroupTheory/Index.lean`: `Subgroup.FiniteIndex`, `Subgroup.index`,
  `Subgroup.normalCore`, `Subgroup.finiteIndex_normalCore`; Layers 1–2.
- `Mathlib/GroupTheory/Schreier.lean`: `Subgroup.fg_of_index_ne_zero` (Schreier's lemma); §2.2.
- `Mathlib/Topology/Algebra/Category/ProfiniteGrp/Completion.lean`:
  `ProfiniteGrp.ProfiniteCompletion.completion`, `.eta`, `.etaFn`, `.denseRange`,
  `.etaFn_injective_iff_residuallyFinite`, `.preimage`; §1.4.
- `Mathlib/RingTheory/Jacobson/Ring.lean`: `isJacobsonRing_of_finiteType`,
  `finite_of_finite_type_of_isJacobsonRing`; `Mathlib/RingTheory/Filtration.lean`:
  `Ideal.iInf_pow_eq_bot_of_isLocalRing`; §3.1.
- `Matrix.GeneralLinearGroup`, `Matrix.SpecialLinearGroup`,
  `Matrix.ProjectiveSpecialLinearGroup`, `RingHom.mapMatrix`; Layer 3.
- `IsSolvable`, `derivedSeries`, `lowerCentralSeries`, `Group.IsNilpotent`, `IsCyclic`,
  `Subgroup.centralizer`; Layer 4.
- `IsFreeGroup`, `FreeGroup`, `Monoid.Coprod`, `Monoid.CoprodI`, `Monoid.PushoutI`,
  `HNNExtension`; Layers 7–9.
- `IsCoveringMap`; Layer 10.
- `Mathlib/GroupTheory/Coxeter/`: `CoxeterMatrix`, `CoxeterMatrix.Group`, `CoxeterSystem`,
  `CoxeterSystem.length`, `CoxeterSystem.IsReflection`, `CoxeterSystem.leftInvSeq`; Layer 11.
- `UpperHalfPlane`, `UpperHalfPlane.dist_eq`, `IsometryEquiv`; Layer 12.

### From Tau Ceti

- `TauCeti/GroupTheory/ResiduallyFinite.lean`: `Group.ResiduallyFinite.injective_of_surjective`
  (Malcev's Hopf theorem); §§1.3, 3.2.
- `TauCeti/GroupTheory/FreeGroup/ResiduallyP.lean`: `FreeGroup.instResiduallyFinite`; Layer 7.
- `TauCeti/GroupTheory/Finiteness.lean`: `IsMulFG.finite_monoidHom`; §1.3.
- `TauCeti/Combinatorics/Graph/Stallings/Coset/`: `Subgroup.subgroupGraph`,
  `Subgroup.finiteIndex_iff_finite_and_isComplete_subgroupGraph`,
  `Subgroup.index_eq_natCard_subgroupGraph`; §7.1.
- `TauCeti/GroupTheory/GraphOfGroups/`: `TauCeti.GraphOfGroups`,
  `TauCeti.GraphOfGroups.π₁Tree`, `TauCeti.GraphOfGroups.π₁Tree.lift`,
  `TauCeti.GraphOfGroups.normalForm`; Layer 9.
- `TauCeti/GroupTheory/SurfaceGroup/`: `TauCeti.SurfaceGroup.Orientable`,
  `TauCeti.SurfaceGroup.Nonorientable`, `Free.lean`; Layers 7, 12.
- `TauCeti/GroupTheory/CompositionSeries/Refinement.lean`; §4.2.
- `TauCeti/Algebra/Group/Subgroup/Map.lean`: `MonoidHom.wellFoundedGT_subgroup`; §4.1.
- `TauCeti/AlgebraicTopology/UniversalCover/`: `TauCeti.UniversalCover.subgroupQuotientProj`,
  `TauCeti.UniversalCover.exists_isCoveringMap_subgroupQuotientProj_comp_eq_iff_le`,
  `IsCoveringMap.card_fiber_eq_index`; Layer 10.
- `TauCeti/GroupTheory/Coxeter/StrongExchange.lean`; §11.1.
- `TauCeti/Analysis/Complex/UpperHalfPlane/`: `TauCeti.UpperHalfPlane.pglEquivIsometryEquiv`
  (`Isometry.lean`), `TauCeti.UpperHalfPlane.geodesicReflection` and
  `TauCeti.UpperHalfPlane.geodesicReflectionComp` (`Geodesic/Reflection.lean`), half-planes
  (`HalfPlane.lean`), convex hulls (`ConvexHull.lean`), Poincaré's polygon theorem
  (`Polygon/SidePairing/`), Gauss–Bonnet (`Polygon/GaussBonnet.lean`),
  `Subgroup.IsCofinite.exists_sidePairing_relatorQuotientTo_bijective`; Layer 12.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- Layer 2: §§2.4–2.6 (folds and the Stallings graph), 2.7, 2.8, 2.10, 2.11 (Stallings
  correspondence, bases, Howson, finite index); the substrate of M. Hall's theorem, §7.1.
- §§4.2, 4.3, 4.5, 4.7, 4.8, 4.11 (graphs of groups, normal forms, Bass–Serre tree, structure
  theorem, Kurosh); Layers 8–9.
- §§6.0a, 6.0c, 6.1, 6.1a, 6.2, 6.4 (surface models and presentations, surface groups with
  boundary are free, finite-index subgroups of surface groups); §§7.2, 12.1, 12.5.

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

- §6.3 (Selberg's lemma in eigenvalue form, `selberg_lemma`); §3.3.

### From TauCetiRoadmap.AdelicAlgebraicGroups

- §4.3 (neat elements, `Neat.IsNeatAut`); §3.3.

### From TauCetiRoadmap.FuchsianOrbifolds

- §§2.2–2.4 (convex polygons and side pairings, Poincaré's polygon theorem, Dirichlet polygons
  of cofinite groups) and §4.5 (polygon area formula); Layer 12.

### From TauCetiRoadmap.FuchsianOrbifoldsPartII

- §§0.2–0.3 (Nielsen core of a nonelementary discrete subgroup of `PSL(2, ℝ)`; finite area and
  compactness after removing cusps for finitely generated groups); §12.3.

## References

- [AFW] M. Aschenbrenner, S. Friedl, H. Wilton, *3-manifold groups*, EMS Series of Lectures in
  Mathematics, 2015; arXiv:1205.0202. Items (A.17)–(A.20), (C.25), (C.26), (H.2), (I.5).
- [MMP] J. F. Manning, E. Martínez-Pedroza, *Separation of relatively quasiconvex subgroups*,
  Pacific J. Math. 244 (2010), 309–334; arXiv:0811.4001. Lemma 2.2, Corollary 2.4, §5.1, Proposition
  5.3.
- [AGM 2016] I. Agol, D. Groves, J. F. Manning, *An alternate proof of Wise's malnormal special
  quotient theorem*, Forum Math. Pi 4 (2016); arXiv:1405.0726. §5.5 (Scott's criterion).
- [Minasyan] A. Minasyan, *Virtual retraction properties in groups*, Int. Math. Res. Not. 2021;
  arXiv:1810.02654. Definitions 1.1–1.2, Lemmas 2.2–2.4, Remark 3.1, Lemma 3.2, Lemma 5.1,
  Corollary 5.3.
- [Wilton] H. Wilton, *Elementarily free groups are subgroup separable*, Proc. London Math. Soc.
  95 (2007), 473–496; arXiv:math/0511414. Lemmas 1.2–1.4, Corollaries 3.3, 3.4, 3.8, Theorem 3.5.
- [WZ] H. Wilton, P. Zalesskii, *Profinite properties of graph manifolds*, Geom. Dedicata 147
  (2010), 29–45; arXiv:0807.3727. Definition 1.7, proof of Theorem 3.7.
- P. Scott, *Subgroups of surface groups are almost geometric*, J. London Math. Soc. (2) 17
  (1978), 555–565; correction, ibid. 32 (1985), 217–220. Lemma 1.4 and the surface theorem (not
  consulted; cited through AFW (C.23), Wilton and AGM 2016).
- M. Hall, *Coset representations in free groups*, Trans. Amer. Math. Soc. 67 (1949), 421–432
  (cited through Wilton).
- R. G. Burns, *On finitely generated subgroups of free products*, J. Austral. Math. Soc. 12
  (1971), 358–364; N. S. Romanovskii, *On the residual finiteness of free products with respect to
  subgroups*, Izv. Akad. Nauk SSSR 33 (1969), 1324–1329 (cited through Wilton).
- J. Hempel, *Residual finiteness for 3-manifolds*, in *Combinatorial Group Theory and
  Topology*, Ann. of Math. Stud. 111 (1987), 379–396 (not consulted; cited through WZ and AFW).
- A. I. Malcev, *On isomorphic matrix representations of infinite groups*, Mat. Sb. 8 (1940),
  405–422; *On homomorphisms onto finite groups*, Uchen. Zap. Ivanovskogo Gos. Ped. Inst. 18
  (1958), 49–60 (not consulted).
- B. A. F. Wehrfritz, *Infinite Linear Groups*, Springer, 1973, Theorem 4.3 (not consulted;
  cited through AFW (C.25)).
- D. Segal, *Polycyclic Groups*, Cambridge University Press, 1983, Chapter 1 (the standard
  reference for Layer 4; not consulted).
- F. Haglund, *Finite index subgroups of graph products*, Geom. Dedicata 135 (2008), 167–209
  (separability of convex subgroups of right-angled Coxeter groups; not consulted).
- J.-P. Serre, *Trees*, Springer, 1980, Chapter II, §2.6, Proposition 11 (not consulted).
