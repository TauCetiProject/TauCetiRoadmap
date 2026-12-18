# Roadmap: Virtual fibering

**Summary.** A compact `3`-manifold *fibres over the circle* when it is the mapping torus of a
homeomorphism of a compact surface. Each fibration gives a class in `H¹(M; ℤ)`, a homomorphism
`π₁(M) → ℤ` whose kernel is the fundamental group of the fibre. This roadmap is about two questions:
which classes come from fibrations, and when does a manifold acquire a fibration after passing to a
finite cover. The first has a group-theoretic answer through the invariant `Σ¹` of Bieri, Neumann
and Strebel and a topological one through Thurston's norm. The second is Agol's criterion: a
residual property of `π₁(M)` called RFRS forces fibrations in finite covers. Agol's criterion is the
fibering half of the virtual Haken theorem.

The roadmap builds the theory of `Σ¹` for finitely generated groups. For a nonzero homomorphism `χ :
G → ℝ`, `χ` lies in `Σ¹(G)` when the elements with `χ ≥ 0` span a connected subgraph of a Cayley
graph. The headline theorems are these.

- *The Bieri–Neumann–Strebel theorem.* `Σ¹(G)` is an open subset of the sphere of characters, and
  does not depend on the generating set. A normal subgroup `N ⊇ [G, G]` of a finitely generated
  group is finitely generated exactly when every character vanishing on `N` lies in `Σ¹(G)`. In
  particular the kernel of a surjection `χ : G → ℤ` is finitely generated exactly when `χ` and `−χ`
  both lie in `Σ¹(G)`; and `χ ∈ Σ¹(G)` exactly when `G` is an ascending HNN extension, with finitely
  generated base in `ker χ` and stable letter of value one.
- *Stallings' fibration theorem.* Let `M` be a compact connected orientable irreducible `3`-manifold
  whose boundary is empty or a union of tori, and `φ : π₁(M) → ℤ` a surjection with finitely
  generated kernel. Then `φ` is induced by a fibration of `M` over the circle.
- *Fibred cones and `Σ¹` of `3`-manifold groups.* For such `M`, the classes of `H¹(M; ℝ)` induced by
  fibrations, and their positive multiples, fill the open cones over a symmetric union of top
  dimensional faces of the unit ball of the Thurston norm (the fibred faces), and `Σ¹(π₁(M))` is
  exactly the set of characters in these cones (Bieri–Neumann–Strebel). In particular `Σ¹(π₁(M))` is
  symmetric.
- *Agol's virtual fibering theorem.* Let `M` be compact, connected, orientable and irreducible, with
  boundary empty or a union of tori (equivalently `χ(M) = 0`), and with `π₁(M)` virtually RFRS.
  Every nonzero class `φ ∈ H¹(M; ℚ)` pulls back, in some finite cover `M̃`, into the closure of a
  fibred cone of `M̃`. If `π₁(M)` is infinite, `M` has a finite cover that fibres over the circle.
  So does every such `M` whose fundamental group is a subgroup of a right-angled Artin or Coxeter
  group on a finite graph, or is virtually compact special.
- *Many fibred faces and virtual depth one.* A compact orientable `M` with empty or toral boundary
  whose interior is a finite-volume hyperbolic manifold, and whose `π₁` is virtually RFRS, has
  finite covers with at least `k` pairwise inequivalent fibred faces, for every `k`. A taut sutured
  manifold with RFRS fundamental group has a finite cover carrying a taut foliation of depth at most
  one (Agol).

The roadmap builds chiefly on four others. RightAngledArtinGroupsAndSpecialCubeComplexes supplies
the RFRS property, its closure properties and the virtual RFRS of right-angled Artin and Coxeter
groups and of virtually special groups. SuturedManifoldsAndTautFoliations supplies taut surfaces,
sutured decompositions, depth-one foliations, the cover formula for the Thurston norm, and the
normal-surface theory of least-weight taut surfaces with Agol's lemmas on guts.
GeometricTopologyPartII §11.1 supplies the Thurston norm, its polyhedral unit ball, Thurston's
fibred face theorem for fibrations whose fibres have negative Euler characteristic, and Tischler's
theorem. GeometricTopology supplies the carriers of fibrations and of virtual fibering, and the
sphere and loop theorems. VirtualPropertiesOfThreeManifoldGroups consumes Agol's theorem to prove
that closed and cusped hyperbolic `3`-manifolds are virtually fibred.

Layer 1 is the theory of `Σ¹` for finitely generated groups. Layer 2 proves Stallings' theorem and
the behaviour of fibred classes under covers. Layer 3 identifies the fibred classes with the fibred
cones in all cases, and `Σ¹(π₁(M))` with them. Layer 4 is the homological side of RFRS: positive
Betti numbers, detection of elements and subgroups in abelian quotients, and growth of Betti
numbers. Layer 5 proves Agol's theorem through least-weight taut surfaces and the guts of their
branched surfaces, and its corollaries. Layer 6 proves the existence of many fibred faces and Agol's
virtual depth-one theorem for taut sutured manifolds.

## Conventions

- **Manifolds.** Three-manifolds are smooth, compact, connected and oriented unless a statement says
  otherwise, with Mathlib's `ModelWithCorners` charts (`𝓡 3`, and `𝓡∂ 3` with boundary). Irreducible
  means Tau Ceti's `TauCeti.IsSphereBoundsBall`. Surfaces in a `3`-manifold are smooth, compact,
  oriented and properly embedded, and may be disconnected. "Toral boundary" means boundary empty or
  a union of tori.
- **Characters.** A *character* of a group `G` is a homomorphism `χ : G → ℝ`. In Lean it is a `G →*
  Multiplicative ℝ`, read through `Multiplicative.toAdd`, with `1` the zero character and `χ⁻¹` the
  character `−χ`. Its *rank* is the rank of the free abelian group `χ(G)`; a character of rank one
  is *discrete*, a positive multiple of a surjection `G → ℤ`. For finitely generated `G`, `Hom(G,
  ℝ)` is a finite-dimensional real vector space, and the *character sphere* is `S(G) = (Hom(G, ℝ) ∖
  {0}) / ℝ_{>0}`; for `N ⊆ G`, `S(G, N)` is the subsphere of characters vanishing on `N` (Strebel,
  *Notes on the Sigma invariants*, §A1).
- **The sign of `Σ¹`.** `Σ¹(G)` is defined by the submonoid `G_χ = {g : χ(g) ≥ 0}` (Strebel,
  (A2.1)–(A2.2)). With this sign, for the Baumslag–Solitar group `⟨a, u | u a u⁻¹ = a²⟩` and `χ(u) =
  1`, `χ ∉ Σ¹` and `−χ ∈ Σ¹` (§1.2). The invariant `Σ_{G'}(G)` of Bieri–Neumann–Strebel's paper is
  the antipodal set; on `3`-manifold groups the two agree (§3.4).
- **Fibred classes.** A fibration of `M` over the circle is a smooth submersion `p : M → S¹`, a
  locally trivial bundle by Ehresmann's theorem. Its class `φ_p ∈ H¹(M; ℤ) = Hom(π₁(M), ℤ)` is `p_*`
  on fundamental groups. A class `φ ∈ H¹(M; ℚ)` is *fibred* when some positive multiple `nφ` is
  `φ_p` for a fibration `p` (Friedl–Kitayama, §2.1). A class `φ ∈ H¹(M; ℝ)` is *fibred* when it is
  represented by a nowhere-vanishing closed `1`-form; on rational classes the two definitions agree
  by Tischler's theorem (§3.3).
- **The Thurston norm.** `x` is the Thurston norm of GeometricTopologyPartII §11.1 on `H₂(M, ∂M;
  ℝ)`, transported to `H¹(M; ℝ)` by Poincaré–Lefschetz duality with the sign fixed by the
  orientation and the outward-normal-first convention. A *Thurston cone* is either the open cone
  `ℝ_{>0} · F` over an open face `F` of the unit ball `B_x`, or a maximal connected subset of `H¹(M;
  ℝ) ∖ {0}` on which `x` vanishes (Friedl–Kitayama, §2.1). The Thurston cones are disjoint, cover
  `H¹(M; ℝ) ∖ {0}`, and are closed under addition and positive scaling. A class `φ` is *subordinate*
  to a nonzero class `ψ` when `φ` lies in the closure of the Thurston cone of `ψ`
  (Friedl–Kitayama, §2.2, whose notation suppresses the closure). A *fibred cone* is a Thurston cone
  all of whose rational points are fibred; a *fibred face* is a face of `B_x` whose open cone is a
  fibred cone.
- **RFRS.** `G_r^{(1)}`, the rational derived subgroup (elements with a positive power in `[G, G]`),
  RFRS sequences and the predicates `IsRFRS` and `IsVirtuallyRFRS` are those of
  RightAngledArtinGroupsAndSpecialCubeComplexes (Conventions and §8.1, after Agol 2008, Definition
  2.1). An RFRS sequence is `G = G₀ ≥ G₁ ≥ ⋯`, with each `Gᵢ` normal of finite index in `G`, `⋂ Gᵢ =
  1`, and `(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁`.
- **Covers.** A finite cover is Tau Ceti's `TauCeti.IsFiniteCover`; virtually fibred is
  `TauCeti.IsVirtuallyFibered` (a connected finite cover fibres over the circle); fibring over the
  circle is `TauCeti.FibersOverCircle` (homeomorphic to a mapping torus).

## Layer 1: the BNS invariant of a finitely generated group

### 1.1 Characters and the character sphere

For a finitely generated group `G`, prove: `Hom(G, ℝ)` is a real vector space of dimension `b₁(G) =
dim_ℚ H₁(G; ℚ)`, every character factors through `G → H₁(G; ℤ)/torsion ≅ ℤ^{b₁}`, and `S(G)` is
homeomorphic to the sphere of dimension `b₁(G) − 1` (empty when `b₁(G) = 0`). Define the rank of a
character, prove that characters of rank one are exactly the positive multiples of surjections onto
`ℤ`, and that the classes of rank-one characters are dense in `S(G)`. For `N ⊆ G`, `S(G, N)` is a
great subsphere. A homomorphism `f : G → H` of finitely generated groups induces `f* : Hom(H, ℝ) →
Hom(G, ℝ)`; for `f` surjective, or the inclusion of a subgroup of finite index, `f*` is injective
(Strebel, Lemma B1.1 and Corollary B1.3).

*Needs:* Mathlib `Group.FG`, `Group.Abelianization`, `CommGroup.torsion`, `Module.finrank`,
`Subgroup.FiniteIndex`.

**Checks.**
- *Finite abelianization.* For `SL₂(ℤ)` the abelianization is `ℤ/12`, so `S(SL₂(ℤ))` is empty.
- *Rank.* On `ℤ²`, `χ(m, n) = m + n√2` has rank two and `χ(m, n) = m + 2n` rank one.

### 1.2 The invariant `Σ¹` and its independence of generators

For a finite generating set `X` of `G`, let `Γ = Γ(G, X)` be the Cayley graph (Mathlib's
`SimpleGraph.mulCayley`) and, for a nonzero character `χ`, `Γ_χ` its full subgraph on `G_χ`. Define
`Σ¹(G)` as the set of `[χ] ∈ S(G)` with `Γ_χ` connected (Strebel, (A2.2)). Prove that it depends
neither on `X` (Strebel, Theorem A2.3, through the valuation `v_χ` of paths, (A2.5)–(A2.6)) nor on
the representative of `[χ]`, and that an isomorphism `G ≅ H` carries `Σ¹(H)` onto `Σ¹(G)`.
`Suggested.lean` states the independence as `nonnegSubgraph_connected_iff`.

*Needs:* §1.1; Mathlib `SimpleGraph.mulCayley`, `SimpleGraph.induce`, `SimpleGraph.Connected`,
`Subgroup.closure`.

**Checks.**
- *`ℤ²`.* Every nonzero character lies in `Σ¹(ℤ²)`: `G_χ` is the set of lattice points in a closed
  half-plane, and the grid restricted to it is connected (Strebel, Example 1 of A2.1a).
- *The sign.* For `G = ⟨a, u | u a u⁻¹ = a²⟩ ≅ ℤ[1/2] ⋊ ℤ` and `χ(u) = 1`, the vertices of `Γ_χ` are
  the pairs `(x, m)` with `m ≥ 0`, and the `a`-edges at height `m` add `2^m`, so `(1/2, 0)` is not
  joined to `(0, 0)`: `χ ∉ Σ¹(G)`. For `−χ` the `a`-edges at height `−n` add `2^{−n}`, every point
  of `ℤ[1/2] × {0}` is reached from below, and `−χ ∈ Σ¹(G)`. So `Σ¹(G) = {[−χ]}` (Strebel, (A2.4)),
  and `Σ¹` need not be symmetric.
- *Free groups.* For `F₂ = ⟨a, b⟩` and `χ(a) > 0`, choose `ε = ±1` with `εχ(b) ≥ 0`. The Cayley
  graph is a tree, and the unique reduced path from `1` to `a⁻¹ b^ε a ∈ G_χ` passes through `a⁻¹ ∉
  G_χ`, so `Γ_χ` is disconnected; the cases `χ(a) < 0` and `χ(a) = 0` are symmetric. So `Σ¹(F₂) = ∅`
  (Strebel, Example 3 of A2.1a).

### 1.3 The `Σ¹`-criterion and openness

Prove Bieri's `Σ¹`-criterion: for a finite generating set `X`, a nonzero `χ` and `t ∈ X^{±1}` with
`χ(t) > 0`, `Γ_χ` is connected exactly when every `y ∈ X^{±1}` has a path `p_y` in `Γ` from `t` to
`y t` with `v_χ(p_y) > v_χ((1, y))` (Strebel, Theorem A3.1). Deduce that `Σ¹(G)` is open in `S(G)`
(Strebel, Theorem A3.3): the finitely many strict inequalities persist under small changes of `χ`.
`Suggested.lean` states openness as `exists_forall_mem_sigmaOne`.

*Needs:* §1.2.

**Checks.**
- *A zero-dimensional sphere.* For `G = BS(1, 2)`, `S(G)` is two points and `Σ¹(G)` is one of them,
  open because `S(G)` is discrete; openness carries content only when `b₁ ≥ 2`.

### 1.4 Discrete characters and ascending HNN extensions

Let `χ : G → ℤ` be surjective and `t ∈ G` with `χ(t) = 1`. Prove: `[χ] ∈ Σ¹(G)` exactly when `ker χ`
contains a finitely generated subgroup `H` with `t⁻¹ H t ⊆ H` and `⋃_{ℓ ≥ 0} t^ℓ H t^{−ℓ}` equal to
`ker χ` (Strebel, Proposition A3.4), that is, `G` is an ascending HNN extension with finitely
generated base and stable letter `t`. Deduce that `ker χ` is finitely generated exactly when `[χ]`
and `[−χ]` both lie in `Σ¹(G)` (Strebel, Corollary A4.3). `Suggested.lean` states these as
`realCharacter_mem_sigmaOne_iff` and `fg_ker_iff`.

*Needs:* §1.3; Mathlib `MonoidHom.ker`, `Subgroup.FG`, `MulAut.conj`.

**Checks.**
- *Baumslag–Solitar.* In `⟨a, u | u a u⁻¹ = a²⟩` the base `⟨a⟩` satisfies `u ⟨a⟩ u⁻¹ ⊆ ⟨a⟩`, so the
  criterion holds for `−χ` with stable letter `u⁻¹`, and `ker χ = ℤ[1/2]` is not finitely generated,
  matching `Σ¹ = {[−χ]}` (§1.2).
- *Surface bundles.* For the mapping torus group `π₁(F) ⋊_h ℤ` of a closed surface `F`, with `χ` the
  projection, `H = π₁(F)` works for both `t` and `t⁻¹`, so `±χ ∈ Σ¹`.

### 1.5 The Bieri–Neumann–Strebel theorem

Prove: for a finitely generated `G` and a normal subgroup `N` with `G/N` abelian, `N` is finitely
generated exactly when `S(G, N) ⊆ Σ¹(G)` (Strebel, Theorem A4.1; Bieri–Neumann–Strebel, Theorem B1).
Route: Strebel's §A4.2, after Bieri, using compactness of `S(G, N)` and the openness of §1.3 to
cover it by finitely many criterion neighbourhoods. Deduce that `[G, G]` is finitely generated
exactly when `Σ¹(G) = S(G)`, and that the set of surjections `G → ℤ` with finitely generated kernel
is the set of rank-one points of `Σ¹(G) ∩ −Σ¹(G)`, an open subset of `S(G)` (Strebel, Corollary
A5.2's argument). `Suggested.lean` states the theorem as `fg_iff_forall_mem_sigmaOne`.

*Needs:* §1.4; Mathlib `commutator`, `Subgroup.FG`.

**Checks.**
- *Finite index.* If `N ⊇ [G, G]` has finite index, `S(G, N)` is empty and `N` is finitely generated
  by Schreier's lemma, consistent with the theorem.
- *`F₂`.* `[F₂, F₂]` is not finitely generated, consistent with `Σ¹(F₂) = ∅ ≠ S(F₂)`.

### 1.6 Products, centres, free products and finite index

Prove: if the centre `ζ(G)` of finitely generated `G` contains an element with `χ ≠ 0`, then `[χ] ∈
Σ¹(G)` (Strebel, Proposition A2.4); so `Σ¹(G) = S(G)` for `G` finitely generated abelian
(`sigmaOne_of_comm`), and more generally if `[G, G]` is finitely generated (Strebel, Proposition
A2.6). For `G = G₁ × G₂`, `Σ¹(G)^c` is the union of the images of `Σ¹(G₁)^c` and `Σ¹(G₂)^c` under
the projections (Strebel, Proposition A2.7). A free product of two nontrivial finitely generated
groups has empty `Σ¹` (Strebel, Example 3 of A2.1a), in particular every free group of rank at least
two (`sigmaOne_freeGroup`). For a subgroup `H` of finite index, restriction carries `S(G)` onto
`S(H, H ∩ [G, G])` and `Σ¹(G)^c` onto `Σ¹(H)^c ∩ S(H, H ∩ [G, G])` (Strebel, Proposition B1.11);
`Suggested.lean` states the consequence `mem_sigmaOne_iff_comp_subtype`.

*Needs:* §1.2, §1.3, §1.5; Mathlib `Subgroup.center`, `Subgroup.FiniteIndex`,
`Subgroup.fg_of_index_ne_zero`, `Monoid.Coprod`.

**Checks.**
- *`F₂ × ℤ`.* By the product formula, `Σ¹(F₂ × ℤ)` is the set of characters nonzero on the `ℤ`
  factor; the characters killing it are not in `Σ¹`, since `Σ¹(F₂) = ∅`.
- *The subsphere is needed.* For `G = F₂ × ℤ` and `H = K × ℤ` with `K ≤ F₂` of index two, `K ≅ F₃`,
  so `b₁(H) = 4 > b₁(G) = 3`. Restriction lands in the great subsphere `S(H, H ∩ [G, G])` of
  dimension two, and points of `Σ¹(H)` off it say nothing about `Σ¹(G)`.

### 1.7 One-relator groups and Brown's algorithm

Prove Brown's theorem: for `G = ⟨a, b | r⟩` with `r = s₁ ⋯ s_k` cyclically reduced and involving
both generators, a nonzero character `χ` lies in `Σ¹(G)` exactly when the sequence `(χ(s₁), χ(s₁s₂),
…, χ(s₁ ⋯ s_k))` attains its minimum twice if `χ(a) = 0` or `χ(b) = 0`, and once otherwise (Strebel,
Theorem B4.1; Brown, *Trees, valuations, and the Bieri–Neumann–Strebel invariant*, Invent. Math. 90
(1987)). Route: Strebel's §B4.1, from the algebraic form of the criterion (Strebel, Proposition
B2.5), Magnus' method for one-relator groups and openness. Magnus' rewriting of a one-relator group
as an HNN extension of a one-relator group with a shorter relator is proved here, as part of the
route.

*Needs:* §1.3, §1.4; FreeGroupsAndLimitGroups §4.5 for HNN extensions; Mathlib `PresentedGroup`.

**Checks.**
- *Trefoil.* `⟨a, b | a b a b⁻¹ a⁻¹ b⁻¹⟩` with `χ(a) = χ(b) = 1`: the partial sums are `1, 2, 3, 2,
  1, 0`, minimum `0` attained once, so `χ ∈ Σ¹`; for `−χ` they are `−1, −2, −3, −2, −1, 0`, minimum
  attained once, so `−χ ∈ Σ¹` and the commutator subgroup is finitely generated (§1.4), as it must
  be for a fibred knot.
- *Baumslag–Solitar.* `⟨a, u | u a u⁻¹ a⁻²⟩` with `χ(u) = 1`, `χ(a) = 0`: the partial sums are `1,
  1, 0, 0, 0`, minimum `0` attained three times, so `χ ∉ Σ¹`; for `−χ` they are `−1, −1, 0, 0, 0`,
  minimum `−1` attained twice, so `−χ ∈ Σ¹`, as in §1.2.

### 1.8 Right-angled Artin groups

For a finite graph `Δ` and the right-angled Artin group `A_Δ` of
RightAngledArtinGroupsAndSpecialCubeComplexes (Conventions), define the living subgraph `L(χ)` (the
full subgraph on the vertices `v` with `χ(v) ≠ 0`). Prove the theorem of Meier–VanWyk and Meinert:
for `Δ` not complete, `[χ] ∈ Σ¹(A_Δ)` exactly when `L(χ)` is connected and dominating (every vertex
outside it is adjacent to one in it), and `Σ¹(A_Δ)^c` is the union of the subspheres `S(A_Δ, ⟨S⟩)`
over the minimal separating vertex sets `S` (Strebel, Theorem B1.17).

*Needs:* §1.6; RightAngledArtinGroupsAndSpecialCubeComplexes §1.2.

**Checks.**
- *Free and free abelian.* For `Δ` with two vertices and no edge, `A_Δ = F₂` and the empty set
  separates, so `Σ¹ = ∅`; for `Δ` complete, `A_Δ` is free abelian and `Σ¹ = S`.

### Dependencies

Mathlib's finitely generated groups, abelianizations, Cayley graphs and presented groups;
FreeGroupsAndLimitGroups §4.5 and RightAngledArtinGroupsAndSpecialCubeComplexes §1.2 for §1.7
and §1.8.

## Layer 2: fibrations over the circle and Stallings' theorem

### 2.1 Fibrations and their classes

For a fibration `p : M → S¹` of a compact connected `3`-manifold, prove: the fibre `F` is a compact
surface, two-sided, and `M` is homeomorphic to the mapping torus of a monodromy `h : F → F`, so
`TauCeti.FibersOverCircle M` (with `TauCeti.MappingTorusPresentation` and
`TauCeti.MappingTorus.proj` corresponding to `p`); each component of `∂M` is a torus fibred by the
components of `∂F` (for orientable `M`); the long exact sequence of the fibration gives `1 → π₁(F_0)
→ π₁(M) → π₁(S¹)`, with `F_0` a component, and the image of `p_*` is `dℤ` with `d` the number of
components of `F`. So the fibre is connected exactly when `φ_p` is primitive, and then `ker φ_p ≅
π₁(F)` is finitely generated. Prove conversely that a space homeomorphic to the mapping torus of a
homeomorphism of a compact surface is a topological `3`-manifold carrying, by
GeometricTopology §11.2, a smooth structure and a smooth fibration with that fibre. Prove that the
fibre of a fibration of an orientable `M` with `χ(F) < 0` is incompressible
(`TauCeti.IsIncompressible`) and that `M` is then irreducible.

*Needs:* GeometricTopology §7.4, GeometricTopology §8.1, GeometricTopology §11.2; Tau Ceti
`TauCeti.FibersOverCircle`, `TauCeti.MappingTorusPresentation`, `TauCeti.MappingTorus.proj`,
`TauCeti.IsIncompressible`; Mathlib `FundamentalGroup`, `IsCoveringMap`.

**Checks.**
- *Disconnected fibres.* The composite of `Σ₂ × S¹ → S¹` with the double cover `z ↦ z²` of the
  circle is a fibration with fibre two copies of `Σ₂` and class twice a primitive class.
- *Not every fibre is incompressible.* `S¹ × D²` fibres with fibre `D²` and `S² × S¹` with fibre
  `S²`; the latter is reducible, so the hypothesis `χ(F) < 0` matters.

### 2.2 Products detected by fundamental groups

Prove the sutured form of the `I`-bundle theorem: let `(W, γ)` be a compact irreducible sutured
manifold whose sutures `γ` are annuli, with `R₋` and `R₊` incompressible and each component of `R₋`
meeting `γ`, or `γ` empty, and suppose `π₁(R₋) → π₁(W)` is an isomorphism (`R₋` connected). Then
`(W, γ)` is the product sutured manifold `R₋ × [0, 1]`. Route: double `W` along `γ`; the double `DW`
is irreducible with incompressible boundary (CharacteristicSubmanifoldsOfThreeManifolds §3.1), its
boundary component `DR₋` has `π₁(DR₋) → π₁(DW)` an isomorphism (the amalgams of isomorphic pieces
over the same annulus groups), so `DW ≅ DR₋ × [0, 1]`
(CharacteristicSubmanifoldsOfThreeManifolds §2.3, the case `n = 1`); the doubling annuli are
essential vertical annuli of this product, isotopic to vertical ones
(CharacteristicSubmanifoldsOfThreeManifolds §2.2), and cutting along them leaves `W` as a product.
The closed form is Hempel, *3-Manifolds*, Theorem 10.5; the passage through the double is this
roadmap's.

*Needs:* CharacteristicSubmanifoldsOfThreeManifolds §2.2,
CharacteristicSubmanifoldsOfThreeManifolds §2.3, CharacteristicSubmanifoldsOfThreeManifolds §3.1;
SuturedManifoldsAndTautFoliations §2.1.

**Checks.**
- *Index three on an annulus.* An annulus in `∂(S¹ × D²)` winding three times along the core, with
  complementary annulus, is not a product region although its `π₁` has finite index; the hypothesis
  asks for an isomorphism.

### 2.3 Stallings' fibration theorem

Prove: let `M` be a compact connected orientable irreducible `3`-manifold with toral boundary, and
`φ : π₁(M) → ℤ` surjective with finitely generated kernel. Then there is a fibration `p : M → S¹`
with `φ_p = φ`, and its fibre is connected (Stallings, *On fibering certain 3-manifolds*, 1962;
Hempel, *3-Manifolds*, Chapter 11). Route: represent `φ` by a map `M → S¹` transverse to a point,
and replace the preimage by an incompressible surface `S` dual to `φ` with `M ∖∖ S` connected and
`S` connected (compressing and discarding components, Hempel, Chapter 11). Then `π₁(M)` is an HNN
extension of `π₁(M ∖∖ S)` over `π₁(S)` with stable letter of `φ`-value one, and `ker φ` is the
infinite iterated amalgam of copies of `π₁(M ∖∖ S)` over `π₁(S)`. A finitely generated subgroup of
it lies in a finite stretch, so finite generation forces both maps `π₁(S_±) → π₁(M ∖∖ S)` to be
onto, hence isomorphisms (`S` incompressible). By §2.2, `M ∖∖ S` is a product `S × [0, 1]`, and
regluing gives the fibration. `Suggested.lean` states the closed case as
`fibersOverCircle_of_fg_ker`.

*Needs:* §2.1, §2.2; GeometricTopology §8.1, GeometricTopology §8.3; FreeGroupsAndLimitGroups §4.5.

**Checks.**
- *Toral boundary.* For a genus-two handlebody, `π₁ = F₂` and no surjection to `ℤ` has finitely
  generated kernel (`Σ¹(F₂) = ∅`, §1.6), consistent with its boundary not being a union of tori.
- *Reducible manifolds.* `(Σ₂ × S¹) # (S² × S¹)` has `π₁ = (π₁Σ₂ × ℤ) ∗ ℤ`, a free product with
  empty `Σ¹` (§1.6), so no surjection to `ℤ` has finitely generated kernel and the manifold does not
  fibre, although `Σ₂ × S¹` does. Irreducibility is used in the route to keep `M ∖∖ S` irreducible
  for §2.2.

### 2.4 Fibred classes under finite covers

For a finite cover `q : M̃ → M` of manifolds as in §2.3 and `φ ∈ H¹(M; ℚ)`, prove: `φ` is fibred
exactly when `q*φ` is fibred (Aschenbrenner–Friedl–Wilton, *3-manifold groups*, Proposition 8.11,
first statement). Route: `ker(q*φ) = ker φ ∩ π₁(M̃)` has finite index in `ker φ`, so one is finitely
generated exactly when the other is, and §2.3 applies on both sides.

*Needs:* §2.3; GeometrizationAndItsConsequences §4.1; Tau Ceti `TauCeti.IsFiniteCover`.

### 2.5 Polycyclic fundamental groups

Prove: if `M` is as in §2.3 and admits a fibration whose fibre has Euler characteristic `0` or `1`
(a torus, an annulus or a disc), then every subgroup of `π₁(M)` is finitely generated, every nonzero
class of `H¹(M; ℚ)` is fibred, and every fibre of every fibration of `M` is a torus, an annulus or a
disc, so `x ≡ 0`. Route: `π₁(M)` is `ℤ`, or an extension of `ℤ` by `ℤ` or by `ℤ²`, and the class of
groups all of whose subgroups are finitely generated contains `ℤⁿ` and is closed under extensions;
then §2.3 makes every surjection to `ℤ` a fibration, and a fibre group that is a surface group with
every subgroup finitely generated has `χ ≥ 0`. The manifolds concerned are `S¹ × D²`, `T² × [0, 1]`,
the twisted `I`-bundle over the Klein bottle and the torus bundles.

*Needs:* §2.3.

**Checks.**
- *`T³` and the Heisenberg manifold.* Every nonzero class of `H¹(T³; ℤ)` is fibred, by the tori of a
  linear map `T³ → S¹`. The Heisenberg nilmanifold, the circle bundle of Euler number one over `T²`,
  has `b₁ = 2`, and every primitive class factors through the base `T² → S¹`, with torus fibres.

### Dependencies

Layer 1 for §2.3's checks; GeometricTopology §§7.4, 8.1, 8.3, 11.2;
CharacteristicSubmanifoldsOfThreeManifolds §§2.2, 2.3, 3.1; SuturedManifoldsAndTautFoliations §2.1;
GeometrizationAndItsConsequences §4.1 for §2.4.

## Layer 3: fibred cones and `Σ¹` of `3`-manifold groups

### 3.1 Thurston cones and subordination

For `M` compact connected orientable irreducible with toral boundary, prove the properties of
Thurston cones of the Conventions: they partition `H¹(M; ℝ) ∖ {0}`, are convex cones, and `x` is
additive exactly on the closure of each, `x(φ + ψ) = x(φ) + x(ψ)` exactly when `φ, ψ` lie in the
closure of one Thurston cone (Friedl–Kitayama, §2.1, (1)–(3)). Prove Friedl–Kitayama's Lemma 2.1:
subordination is transitive; for nonzero `φ, ψ` there is `m` with `φ` subordinate to `mφ + ψ`, and
then to `kφ + ψ` for all `k ≥ m`; and for a finite cover `q` of degree `d`, `x(q*φ) = d · x(φ)`
(SuturedManifoldsAndTautFoliations §7.2), so `q*` maps Thurston cones into Thurston cones and `φ` is
subordinate to `ψ` exactly when `q*φ` is subordinate to `q*ψ`.

*Needs:* GeometricTopologyPartII §11.1; SuturedManifoldsAndTautFoliations §7.2.

**Checks.**
- *`Σ₂ × S¹`.* With `b = φ(pt × S¹)`, `x(φ) = 2|b|`: classes with `b = 0` are carried by vertical
  tori. `H¹` has dimension five, and the Thurston cones are `{b > 0}`, `{b < 0}` and `{b = 0} ∖
  {0}`, connected since `{b = 0}` has dimension four.

### 3.2 The fibred cone theorem

Prove: for `M` compact connected orientable irreducible with toral boundary, the fibred classes of
`H¹(M; ℚ)` are the rational points of a union of top-dimensional Thurston cones, the fibred cones,
and this union is invariant under `φ ↦ −φ`. Route: if some fibration has a fibre of nonnegative
Euler characteristic, §2.5 gives that every nonzero class is fibred and `x ≡ 0`, so the fibred cones
are the components of `H¹(M; ℝ) ∖ {0}`. Otherwise every fibration has fibre of negative Euler
characteristic (a sphere fibre is excluded by irreducibility), and the integral case is Thurston's
fibred face theorem of GeometricTopologyPartII §11.1; rational classes follow by scaling. Symmetry:
reversing the circle.

*Needs:* §2.1, §2.5, §3.1; GeometricTopologyPartII §11.1.

**Checks.**
- *Trefoil.* The exterior of the trefoil has `b₁ = 1`, `x = 1` on a generator, and both cones
  fibred.
- *A non-fibred knot.* The exterior of `5₂` has Alexander polynomial `2t² − 3t + 2`, not monic, so
  its commutator subgroup is not finitely generated and neither cone is fibred.

### 3.3 Real fibred classes and closed `1`-forms

Prove: a class of `H¹(M; ℝ)` is represented by a nowhere-vanishing closed `1`-form exactly when it
lies in a fibred cone, and on rational classes this agrees with fibredness in the sense of the
Conventions (Tischler, *On fibering certain foliated manifolds over S¹*, Topology 9 (1970);
Thurston, *A norm for the homology of 3-manifolds*, Theorem 5, in the form of Kielak, *The
Bieri–Neumann–Strebel invariants via Newton polytopes*, Theorem 5.33). Route: Tischler's
approximation of a nonsingular closed form by ones with rational periods, consumed from
GeometricTopologyPartII §11.1, gives the rational case; a class in an open fibred cone is a positive
combination of rational fibred classes of one fibred face, and Thurston's argument produces a
nonsingular form for it; conversely a nonsingular form has nonsingular rational perturbations, whose
classes lie in fibred cones, and the norm is linear near the class. Deduce that the set of real
fibred classes is open.

*Needs:* §3.2; GeometricTopologyPartII §11.1.

### 3.4 The BNS invariant of a `3`-manifold group

Prove the theorem of Bieri–Neumann–Strebel: for `M` compact connected orientable irreducible with
toral boundary and `G = π₁(M)`, `Σ¹(G)` is the image in `S(G)` of the union of the fibred cones; in
particular `Σ¹(G) = −Σ¹(G)` (Bieri–Neumann–Strebel, Theorem E and Corollary F, as stated by
Dunfield, *Alexander and Thurston norms of fibered 3-manifolds*, Theorem 1.6, and by
Aschenbrenner–Friedl–Wilton, (K.9)). Route: a character in a fibred cone is represented by a
nonsingular closed `1`-form `ω` (§3.3); flowing along a vector field `v` with `ω(v) > 0` in the
universal cover moves each path of the Cayley graph to one on which `χ` has increased, which gives
the criterion of §1.3 (Bieri–Neumann–Strebel; Levitt, *1-formes fermées singulières et groupe
fondamental*, Invent. Math. 88 (1987), for the use of closed `1`-forms). For the converse inclusion
and the symmetry, the proof of Bieri–Neumann–Strebel, which at rational points combines §1.4 with
Stallings' theorem (§2.3), and then uses the openness of §1.3 and the density of rational points.
Deduce: a discrete character in `Σ¹(G)` is fibred (`fibersOverCircle_of_realCharacter_mem_sigmaOne`
in the closed case), and the fibred cones are open. `Suggested.lean` states the symmetry in the
closed case as `inv_mem_sigmaOne_fundamentalGroup`.

*Needs:* §1.3, §1.4, §2.3, §3.2, §3.3.

**Checks.**
- *Baumslag–Solitar.* `BS(1, 2)` has asymmetric `Σ¹` (§1.2), so it is the fundamental group of no
  compact orientable irreducible `3`-manifold with toral boundary.
- *Pants times circle.* For `P × S¹`, `P` a pair of pants, `π₁ = F₂ × ℤ`, and `Σ¹` is the set of
  characters nonzero on the circle (§1.6); these are exactly the fibred classes, with fibres
  covering `P`, while the classes killing the circle are represented by vertical tori and annuli,
  where `x` vanishes, and are not fibred.
- *Knots.* For a knot exterior, `S(G)` is two points and `Σ¹` is both of them when the knot is
  fibred and empty otherwise: the trefoil and figure-eight have both, `5₂` neither.

### Dependencies

Layers 1 and 2; GeometricTopologyPartII §11.1; SuturedManifoldsAndTautFoliations §7.2.

## Layer 4: RFRS groups and homology

### 4.1 Positive Betti numbers and detection

For an RFRS sequence `(Gᵢ)` of a group `G`, prove: `G/Gᵢ` is solvable of derived length at most `i`;
`Gᵢ/Gᵢ₊₁` is abelian and a quotient of `H₁(Gᵢ; ℤ)/torsion`; if `G` is finitely generated and
nontrivial then `b₁(G) > 0` (if `b₁(G) = 0` then `G_r^{(1)} = G`, so every `Gᵢ = G`, contradicting
`⋂ Gᵢ = 1`), so `G` maps onto `ℤ` (`IsRFRS.exists_surjective_int`). Prove the detection property:
for every nontrivial subgroup `Γ ≤ Gₖ` there is `ℓ ≥ 0` with `Γ ≤ G_{k+ℓ}` and `H₁(Γ; ℤ) →
H₁(G_{k+ℓ}; ℤ)/torsion` nonzero; the least such `ℓ` is the *invisibility* of `Γ`
(Friedl–Kitayama, §5.1). In particular an element `g ≠ 1` of `Gₖ` has infinite order in `H₁(Gⱼ; ℤ)`
for the `j` with `g ∈ Gⱼ ∖ Gⱼ₊₁`. Prove that the regular covers `Mᵢ → M` of a space `M` with `π₁(M)
= G` corresponding to an RFRS sequence form a tower of abelian covers.

*Needs:* RightAngledArtinGroupsAndSpecialCubeComplexes §8.1; Mathlib `Group.Abelianization`,
`derivedSeries`.

**Checks.**
- *Finite generation.* `ℤ[1/3]` is RFRS, with the sequence `2^i ℤ[1/3]` (it is torsion-free abelian,
  so its rational derived subgroup is trivial), and `dim_ℚ H₁(ℤ[1/3]; ℚ) = 1`, but it has no nonzero
  homomorphism to `ℤ`: the conclusion needs finite generation.
- *`ℤ`.* The sequence `2^i ℤ` is RFRS, and each `g ≠ 0` leaves it at the `2`-adic valuation of `g`.

### 4.2 Virtual retractions and growth of Betti numbers

Prove: an RFRS group virtually retracts onto each of its cyclic subgroups (Aschenbrenner–Friedl–
Wilton, (G.18)), that is, has property (VRC) of ResidualFinitenessAndSubgroupSeparability §6.2; and
an infinite torsion-free group that virtually retracts onto every cyclic subgroup and is not
virtually abelian has finite-index subgroups of arbitrarily large first Betti number
(Aschenbrenner–Friedl–Wilton, (G.19), after Long–Reid, *Subgroup separability and virtual
retractions of groups*, Topology 47 (2008), Theorem 2.14). Route for the second: a transfer
argument; given a finite-index `K` with `b₁(K) = b`, pick `g ∈ K` whose image in `H₁(K; ℚ)` is zero
(any `g ≠ 1` in `[K, K]`, which is nontrivial as `K` is not abelian), retract a finite-index
subgroup of `K` onto `⟨g⟩` and count dimensions. Deduce: a virtually RFRS group that is not
virtually abelian has virtually infinite first Betti number.

*Needs:* §4.1; ResidualFinitenessAndSubgroupSeparability §6.2.

**Checks.**
- *`ℤ²`.* RFRS and virtually abelian; every finite-index subgroup has `b₁ = 2`, so the conclusion
  fails without the hypothesis.

### 4.3 Finite covers of irreducible manifolds

Prove: for `M` compact connected orientable irreducible with toral boundary and infinite `π₁(M)`,
every connected finite cover of `M` is irreducible with toral boundary, `π₁(M)` is torsion-free and
`M` is aspherical (GeometricTopology §8.1; GeometrizationAndItsConsequences §4.1). Deduce: if
`π₁(M)` is RFRS and nontrivial, `b₁(M) > 0`; if it is virtually RFRS and infinite, `M` has a
connected finite cover `M'` with `π₁(M')` RFRS and `b₁(M') > 0`.

*Needs:* §4.1; GeometricTopology §8.1; GeometrizationAndItsConsequences §4.1.

**Checks.**
- *Finite groups.* A nontrivial finite group is not RFRS
  (RightAngledArtinGroupsAndSpecialCubeComplexes §8.1), but the trivial group is, and every finite
  group is virtually RFRS; `S³` and `ℝP³` are irreducible with virtually RFRS `π₁` and `b₁ = 0` in
  every cover.

### Dependencies

RightAngledArtinGroupsAndSpecialCubeComplexes §8.1; ResidualFinitenessAndSubgroupSeparability §6.2;
GeometricTopology §8.1; GeometrizationAndItsConsequences §4.1.

## Layer 5: Agol's virtual fibering theorem

Throughout this layer `M` is compact, connected, orientable and irreducible with toral boundary,
with a fixed triangulation `T` lifted to every finite cover, and the normal surfaces, least-weight
taut surfaces, complete lw-taut faces `C_f`, canonical surfaces, branched surfaces `B^f ⊆ N^f`, `B_f
⊆ N_f` and guts are those of SuturedManifoldsAndTautFoliations Layer 8 (after Agol, §4, and
Tollefson–Wang, *Taut normal surfaces*).

### 5.1 Perturbing a class in a finite cover

Prove the inductive step of Agol's construction (Agol, *Criteria for virtual fibering*, proof of
Theorem 5.1): given a finite cover `q : M' → M`, a class `f ∈ H¹(M; ℤ)` whose canonical lw-taut
surface `F` lies in the interior of a maximal complete lw-taut face `C_f`, and `f` in a maximal face
of `B_x(M)`, there is `f' ∈ H¹(M'; ℤ)` such that: the ray of `f'` is arbitrarily close to that of
`q*f`; `C_{q*f}` is a facet of `C_{f'}`; `f'` lies in a maximal face of `B_x(M')`, with `q*f`
subordinate to `f'`; and some lw-taut representative of a multiple of `f'` lies in the interior of
the maximal face `C_{f'}`. Route: the complete lw-taut faces of `M'` containing `C_{q*f}` are
finitely many faces of the projective solution space (SuturedManifoldsAndTautFoliations §8.1), the
classes of `[C_g]` lie in the cone over one face of `B_x` (SuturedManifoldsAndTautFoliations §8.2),
and integral classes in the interior of a maximal one, close to `q*f`, have these properties;
subordination by §3.1. Prove the base case: every nonzero `f ∈ H¹(M; ℤ)` is subordinate to a class
`f₀` with these properties on `M` itself.

*Needs:* §3.1; SuturedManifoldsAndTautFoliations §8.1, SuturedManifoldsAndTautFoliations §8.2,
SuturedManifoldsAndTautFoliations §8.3.

### 5.2 The descent lemma

Let `(Gᵢ)` be a decreasing sequence of finite-index normal subgroups of `π₁(M)` with `(Gᵢ)_r^{(1)} ≤
Gᵢ₊₁`, `Mᵢ` the corresponding covers, and `f₀ ∈ H¹(M; ℤ)` as in §5.1. Suppose that for every
component `Q` of `Guts(B_{f₀})` with `π₁(Q) ≠ 1`, `⋂ᵢ (π₁(Q) ∩ Gᵢ) = 1` (Friedl–Kitayama, Lemma 5.4,
which states this form for their complexity). Let `fᵢ₊₁` be produced from `fᵢ` by §5.1 for `Mᵢ₊₁ →
Mᵢ`. Prove that `fᵢ` is fibred for all large `i`. Route (Agol, proof of Theorem 5.1):
- by Agol's Lemma 4.1 (SuturedManifoldsAndTautFoliations §8.4) `H¹(Mᵢ) → H¹(Guts(B_{fᵢ}))` is zero,
  so every component of the guts lifts to `Mᵢ₊₁`;
- a component `Q` with `π₁(Q) ≠ 1` injects on `π₁` (Oertel, SuturedManifoldsAndTautFoliations §8.3),
  and by the hypothesis and §4.1 there is `j` with `π₁(Q) ≤ Gⱼ` and some `g ∈ π₁(Q)` of infinite
  order in `H₁(Mⱼ)`;
- the preimage of the canonical lw-taut surface of `fᵢ` in `Mⱼ` is lw-taut (Tollefson,
  SuturedManifoldsAndTautFoliations §8.2) and `B^{q*fᵢ} ⊆ B^{fⱼ}`
  (SuturedManifoldsAndTautFoliations §8.4); Agol's Corollary 4.2 for `fⱼ` forbids `Q` from remaining
  a component of `Guts(B^{fⱼ})`, so a new normal disc type of `C_{fⱼ}` cuts every lift of `Q` and
  the complexity `c` of SuturedManifoldsAndTautFoliations §8.4 drops strictly on every lift (the
  cover is regular);
- the complexity takes values in `ℕ` and does not increase, so it stabilizes; once it is stable,
  every component of the guts is simply connected, hence a taut sutured ball
  (SuturedManifoldsAndTautFoliations §2.1), so `Guts(B_{fᵢ})` is a product and `fᵢ` is fibred by
  Agol's Lemma 4.3 (SuturedManifoldsAndTautFoliations §8.4).

Prove also that the guts of later stages embed in those of `f₀` under the covering maps, which is
why the hypothesis is needed only on the guts of `f₀`.

*Needs:* §4.1, §5.1; SuturedManifoldsAndTautFoliations §2.1, SuturedManifoldsAndTautFoliations §8.2,
SuturedManifoldsAndTautFoliations §8.3, SuturedManifoldsAndTautFoliations §8.4.

### 5.3 Agol's theorem

Prove: let `M` be compact, connected, orientable and irreducible with toral boundary, and suppose
`π₁(M)` is virtually RFRS. For every nonzero `φ ∈ H¹(M; ℚ)` there is a finite cover `q : M̃ → M`
such that `q*φ` is subordinate to a fibred class of `M̃`, that is, lies in the closure of a fibred
cone; in particular it is a limit of fibred classes (Agol, *Criteria for virtual fibering*, Theorem
5.1; Friedl–Kitayama, Theorems 1.1 and 5.1). If `π₁(M)` is RFRS, the cover can be taken among the
covers `Mᵢ` of any RFRS sequence (Agol, Theorem 5.1). Route: pass to the RFRS finite-index
subgroup (§3.1 transports subordination, §4.3 irreducibility); apply §5.1 to a multiple of `φ`
and §5.2 to an RFRS sequence, whose terms meet every subgroup in a sequence with trivial
intersection; `qᵢ*φ` is subordinate to `fᵢ` at every stage (§3.1, transitivity), hence to the fibred
`fᵢ`.

Agol states the theorem for `M` with `χ(M) = 0`. For compact orientable irreducible `M` this is
equivalent to toral boundary, `B³` aside: a boundary sphere bounds a ball, making `M = B³` with `χ =
1`, and otherwise `χ(M) = χ(∂M)/2 = Σ (1 − gⱼ)` over boundary components of genus `gⱼ ≥ 1`.

*Needs:* §3.1, §3.2, §4.3, §5.1, §5.2; RightAngledArtinGroupsAndSpecialCubeComplexes §8.1,
RightAngledArtinGroupsAndSpecialCubeComplexes §8.3.

**Checks.**
- *Fibred classes.* If `φ` is already fibred the identity cover works.
- *Torus bundles.* For `T³` every nonzero class is fibred (§2.5). A `Sol` torus bundle fibres, but
  its `π₁` is not virtually RFRS: it is not virtually abelian and every finite cover is again a
  `Sol` torus bundle with `b₁ = 1`, against §4.2 (Agol, §9, states this). The hypothesis is
  sufficient, not necessary.
- *Not virtually fibred.* The unit tangent bundle of a closed surface of genus two is irreducible
  with `χ = 0` and infinite `π₁`. Every finite cover is Seifert fibred with nonzero Euler number
  over a base of negative Euler characteristic, so its first cohomology is pulled back from the
  base, every class is carried by vertical tori with `x = 0`, and no class is fibred. By §5.4 its
  `π₁` is not virtually RFRS (Agol, §9).

### 5.4 Virtually fibred manifolds

Deduce: `M` compact, connected, orientable and irreducible with toral boundary, with `π₁(M)`
infinite and virtually RFRS, is virtually fibred (`TauCeti.IsVirtuallyFibered`): by §4.3 a finite
cover has `b₁ > 0`, and §5.3 applied to a nonzero class gives a further cover with a fibred class,
since `q*φ` subordinate to a fibred class means in particular that `M̃` has a fibred class.
`Suggested.lean` states the closed case as `isVirtuallyFibered_of_isVirtuallyRFRS`. Deduce, through
RightAngledArtinGroupsAndSpecialCubeComplexes §8.3: such `M` with `π₁(M)` isomorphic to a subgroup
of a right-angled Artin or Coxeter group on a finite graph is virtually fibred (Agol, Theorem 1.1,
with infinite `π₁` added); and so is such `M` with `π₁(M)` virtually compact special, or finitely
generated and virtually special (with the stand-ins `IsVirtuallyConvexInRAAG` and
`IsVirtuallyRAAGSubgroup` of RightAngledArtinGroupsAndSpecialCubeComplexes).

*Needs:* §4.3, §5.3; RightAngledArtinGroupsAndSpecialCubeComplexes §8.3; Tau Ceti
`TauCeti.IsVirtuallyFibered`, `TauCeti.FibersOverCircle`, `TauCeti.IsFiniteCover`.

**Checks.**
- *Infinite fundamental group is needed.* `S³` and `ℝP³` are irreducible with `χ = 0` and `π₁`
  trivial or `ℤ/2`, a subgroup of a right-angled Coxeter group; they are not virtually fibred
  (GeometricTopology §7.4), so Agol's Theorem 1.1 needs the hypothesis that `π₁` is infinite.
- *`S¹ × D²`.* `π₁ = ℤ` is RFRS, and the manifold fibres with disc fibre.

### Dependencies

Layers 3 and 4; SuturedManifoldsAndTautFoliations Layer 8 and §2.1;
RightAngledArtinGroupsAndSpecialCubeComplexes §§8.1, 8.3.

## Layer 6: many fibred faces and virtual depth one

### 6.1 Finite covers with many fibred faces

Prove: let `M` be compact orientable with toral boundary, with interior a finite-volume hyperbolic
manifold, and `π₁(M)` virtually RFRS. For every `k` there is a finite cover whose Thurston unit ball
has at least `k` fibred faces no two of which are equal or opposite. Route
(Aschenbrenner–Friedl–Wilton, Propositions 8.12 and 8.14, after Agol, Theorem 7.2):
- `π₁(M)` is not virtually abelian (a finite-index abelian subgroup would be `ℤ`, `ℤ²` or `ℤ³`, and
  no finite cover with such `π₁` has hyperbolic interior of finite volume, GeometricTopology §7.3),
  so §4.2 gives a finite cover `N` with `b₁(N) ≥ k`;
- every finite cover of `M` has finite-volume hyperbolic interior, so it is irreducible, atoroidal
  (GeometricTopology §7.3) and anannular: an essential annulus would have a core curve parabolic in
  two cusp subgroups, which then share a fixed point and coincide, and the annulus would be parallel
  into the boundary (CharacteristicSubmanifoldsOfThreeManifolds §1.3). So `x` is a norm on `H¹(N;
  ℝ)` (GeometricTopologyPartII §11.1), whose unit ball, a centrally symmetric polytope of dimension
  at least `k`, has at least `k` pairwise non-opposite facets;
- choose classes `φ₁, …, φ_k` in the interiors of such facets, apply §5.3 to each, and pass to a
  common finite cover: pullbacks stay subordinate to fibred classes (§2.4, §3.1), and two of them in
  the closure of one fibred cone, or of opposite ones, would make `x` additive on `±φᵢ, φⱼ` (§3.1),
  impossible for interior points of distinct non-opposite facets.

**Checks.**
- *The hyperbolic hypothesis.* `Σ₂ × S¹` is irreducible with `χ = 0` and virtually RFRS `π₁`
  (RightAngledArtinGroupsAndSpecialCubeComplexes §§8.1, 8.3), not virtually abelian, but every
  finite cover is a product `Σ × S¹`, whose unit ball has exactly two faces
  (Aschenbrenner–Friedl–Wilton, Remark (1) after Proposition 8.15). Agol's Theorem 7.2, which
  assumes only that `π₁` is virtually RFRS and not virtually abelian, is false as stated, and this
  section replaces it.

*Needs:* §2.4, §3.1, §4.2, §5.3; GeometricTopology §7.3; GeometricTopologyPartII §11.1;
CharacteristicSubmanifoldsOfThreeManifolds §1.3.

### 6.2 Virtual depth one

Prove Agol's theorem: a connected taut sutured manifold `(M, γ)` with `π₁(M)` RFRS has a finite
cover `(M̃, γ̃)` carrying a taut transversely oriented foliation of depth at most one (Agol,
*Criteria for virtual fibering*, Theorem 6.1). Route (Agol, proof of Theorem 6.1): double `M` along
`R(γ)` to `DM_γ`, with toral boundary from `T(γ)` and the doubled annuli; choose a triangulation in
which `R₊ ∪ R₋` is, up to isotopy, the only lw-taut surface of its class (Agol's stellar
subdivision); pull back an RFRS sequence of `π₁(M)` along the retraction `r : DM_γ → M`; every
component of the guts of the surface `F = R₊ ∪ R₋` has `π₁` conjugate into `π₁(M)` up to the
involution, so the hypothesis of §5.2 holds; §5.2 gives a cover `N` and a fibred class `f`
perturbing the pullback of `[F]`, each component of `N ∖∖ p⁻¹(F)` covers `M`, and the spiralling
construction (Agol, Theorem 3.7; SuturedManifoldsAndTautFoliations §2.3, §2.4 and §4.4) gives the
foliation. Deduce Agol's Theorem 6.2: a taut sutured compression body has a finite cover with a taut
foliation of depth at most one, since its fundamental group, a free product of surface groups and a
free group, is virtually RFRS (RightAngledArtinGroupsAndSpecialCubeComplexes §§8.1, 8.3, the free
product of finite-index RFRS subgroups giving one of finite index by the Kurosh theorem).

*Needs:* §5.2; SuturedManifoldsAndTautFoliations §2.3, SuturedManifoldsAndTautFoliations §2.4,
SuturedManifoldsAndTautFoliations §4.4, SuturedManifoldsAndTautFoliations §8.4;
RightAngledArtinGroupsAndSpecialCubeComplexes §8.1,
RightAngledArtinGroupsAndSpecialCubeComplexes §8.3; FreeGroupsAndLimitGroups §4.11.

**Checks.**
- *Not every taut sutured manifold has depth one.* Brittenham's taut sutured genus-two handlebodies
  admit no depth-one taut oriented foliation (Agol, Remark after Theorem 6.2), so the cover in
  Theorem 6.2 is needed.
- *Products.* A product sutured manifold carries the product foliation, of depth zero; this is why
  the conclusion says depth at most one.

### Dependencies

Layer 5; GeometricTopology §7.3; GeometricTopologyPartII §11.1;
CharacteristicSubmanifoldsOfThreeManifolds §1.3; SuturedManifoldsAndTautFoliations §§2.3, 2.4, 4.4,
8.4; RightAngledArtinGroupsAndSpecialCubeComplexes §§8.1, 8.3; FreeGroupsAndLimitGroups §4.11.

## Downstream consumers

- **VirtualPropertiesOfThreeManifoldGroups** proves that closed hyperbolic `3`-manifolds, and
  compact ones with toral boundary and finite-volume hyperbolic interior, are virtually fibred (Agol
  2013, Theorem 9.2, discharging `TauCeti.VirtualFiberingConjecture`), from their virtual compact
  specialness and §5.4 in exactly its hypotheses: compact, connected, orientable, irreducible, toral
  boundary, `π₁` infinite and virtually RFRS. It may use §6.1 for the abundance of fibrations
  and §3.4 for `Σ¹`.
- **GeometricTopology** §7.4 states `TauCeti.VirtualFiberingConjecture`; its proof is assembled in
  VirtualPropertiesOfThreeManifoldGroups from §5.4.
- **SuturedManifoldsAndTautFoliations** lists Agol's criterion as the consumer of its Layer 8; that
  use is §§5.1, 5.2 and 6.2 here.

## Scope and ownership

This roadmap owns: the invariant `Σ¹` of finitely generated groups, its independence of generators,
openness, the ascending HNN characterization, the Bieri–Neumann–Strebel theorem, the product,
centre, free product and finite-index formulas, Brown's theorem for one-relator groups and the
computation for right-angled Artin groups (Layer 1); fibrations of `3`-manifolds over the circle and
their classes, the sutured product criterion detected by `π₁`, Stallings' fibration theorem, fibred
classes under covers, and the polycyclic case (Layer 2); Thurston cones and subordination, the
fibred cone theorem in all cases, real fibred classes, and `Σ¹` of `3`-manifold groups (Layer 3);
the homological consequences of RFRS, growth of Betti numbers and irreducibility of finite covers in
the form used (Layer 4); Agol's virtual fibering theorem and its corollaries (Layer 5); many fibred
faces and virtual depth one (Layer 6).

Stated elsewhere and used here, not restated:

- RFRS, its closure properties and cofinal criterion, Agol's Theorem 2.2 and Corollary 2.3, and
  virtual RFRS of virtually (compact) special groups: RightAngledArtinGroupsAndSpecialCubeComplexes
  Layer 8;
- the Thurston norm on `H₂(M, ∂M; ℝ)`, polyhedrality, Thurston's fibred face theorem for fibres of
  negative Euler characteristic and Tischler's theorem: GeometricTopologyPartII §11.1;
- taut surfaces, sutured manifolds and decompositions, the spiralling construction, the cover
  formula, normal and branched surfaces, least-weight taut surfaces, guts and Agol's Lemmas 4.1, 4.3
  and Corollary 4.2 (Agol 2008, §§3–4): SuturedManifoldsAndTautFoliations;
- the `I`-bundle theorem and gluing along incompressible surfaces:
  CharacteristicSubmanifoldsOfThreeManifolds;
- irreducibility of finite covers: GeometrizationAndItsConsequences §4.1;
- the carriers `TauCeti.FibersOverCircle`, `TauCeti.IsVirtuallyFibered`,
  `TauCeti.VirtualFiberingConjecture` and the sphere theorem: GeometricTopology §§7.4, 8.1.

Left to other roadmaps: the virtual fibering of hyperbolic `3`-manifolds, and the virtual compact
specialness of their fundamental groups on which it rests (VirtualPropertiesOfThreeManifoldGroups
and the cubulation roadmaps it consumes); separability of fibre subgroups
(ResidualFinitenessAndSubgroupSeparability).

Not treated here: Kielak's `L²` criterion for virtual algebraic fibring and the Friedl–Kitayama
proof through Gabai's sutured complexity as a second proof; the higher invariants `Σⁿ` and `Σⁿ(G;
ℤ)`; Brown's `ℝ`-tree characterization of `Σ¹`; reflection orbifolds that are not right-angled and
arithmetic groups (Agol's Theorem 5.2, which needs Coxeter groups beyond the right-angled case);
virtual fibering of graph manifolds (Liu, Przytycki–Wise); the Alexander norm and twisted Alexander
polynomials; Fried's suspension flows and the Teichmüller polynomial.

## Exact supplier contracts

### From Mathlib

- Groups: `Group.FG`, `Subgroup.FG`, `Subgroup.closure`, `Subgroup.FiniteIndex`,
  `Subgroup.fg_of_index_ne_zero`, `Subgroup.center`, `Subgroup.normalCore`, `MonoidHom.ker`,
  `MulAut.conj`, `commutator`, `derivedSeries`, `Group.Abelianization`, `CommGroup.torsion`,
  `Monoid.Coprod`, `FreeGroup`, `PresentedGroup`, `Multiplicative`, `AddMonoidHom.toMultiplicative`,
  `Int.castAddHom`, `Module.finrank`.
- Graphs: `SimpleGraph.mulCayley`, `SimpleGraph.induce`, `SimpleGraph.Connected`.
- Topology and manifolds: `FundamentalGroup`, `IsCoveringMap`, `ModelWithCorners`, `𝓡`, `𝓡∂`,
  `IsManifold`, `ChartedSpace`.

### From Tau Ceti

- `TauCeti.IsSphereBoundsBall` (`TauCeti/Geometry/Manifold/Irreducible.lean`), `TauCeti.Orientable`
  (`TauCeti/Geometry/Manifold/Orientation/Basic.lean`).
- `TauCeti.MappingTorus`, `TauCeti.MappingTorus.proj`, `TauCeti.MappingTorusPresentation`,
  `TauCeti.FibersOverCircle` (`TauCeti/Topology/MappingTorus/Basic.lean`).
- `TauCeti.IsFiniteCover` (`TauCeti/Topology/Covering/IsFiniteCover.lean`),
  `TauCeti.IsVirtuallyFibered`, `TauCeti.FibersOverCircle.isVirtuallyFibered`
  (`TauCeti/Topology/VirtuallyFibered.lean`), `TauCeti.VirtualFiberingConjecture`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/VirtualFibering.lean`).
- `TauCeti.IsIncompressible` (`TauCeti/AlgebraicTopology/FundamentalGroup/Incompressible.lean`).

### From TauCetiRoadmap.RightAngledArtinGroupsAndSpecialCubeComplexes

- Conventions and §8.1: `rationalDerivedSubgroup`, `IsRFRS` (copied verbatim into `Suggested.lean`),
  torsion-freeness, subgroups, the cofinal criterion, products and free products of RFRS groups.
- §8.3: `IsVirtuallyRFRS` (copied verbatim), its closure under subgroups and finite-index
  overgroups, virtual RFRS of right-angled Artin groups on finite graphs, of closed surface groups,
  of `IsVirtuallyConvexInRAAG` groups and of finitely generated `IsVirtuallyRAAGSubgroup` groups.
- §8.2: Agol's Theorem 2.2, the commutator subgroup of a finitely generated right-angled Coxeter
  group is RFRS.
- §1.2 and Conventions: right-angled Artin groups `A_Δ` and standard subgroups, for §1.8.

### From TauCetiRoadmap.SuturedManifoldsAndTautFoliations

- §1.3, §1.4: the norm on `H₂(M, K)` and taut surfaces.
- §2.1: product sutured manifolds, complementary sutured manifolds `M ∖∖ S`, taut sutured balls.
- §2.3, §2.4, §2.5: tautness of decompositions, double-curve sums, decompositions of products,
  fibres as product complements.
- §4.4: depth, spiralling and depth-one foliations.
- §7.2: `x(q^! z) = d · x(z)` for covers of degree `d`, and lifting of taut surfaces.
- §8.1–§8.4: normal coordinates, `P_T`, lw-taut surfaces and Tollefson's lifting, complete lw-taut
  faces `C_f`, branched surfaces `B^f`, `B_f`, Oertel's `π₁`-injectivity, guts and their complexity,
  Agol's Lemma 4.1, Corollary 4.2, Lemma 4.3, and the behaviour of `B^f` under covers.

### From TauCetiRoadmap.GeometricTopologyPartII

- §11.1: the Thurston norm on `H₂(M, ∂M; ℝ)` and `H¹(M; ℝ)`, its polyhedral unit ball, the criterion
  for it to be a norm, Thurston's fibred face theorem when no fibre is a sphere, disc, annulus or
  torus, and Tischler's correspondence between fibrations and nonsingular closed `1`-forms.

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

- §1.3: anannular and atoroidal manifolds. §2.2: essential surfaces in `I`-bundles are vertical or
  horizontal up to isotopy. §2.3: the `I`-bundle theorem. §3.1: gluing along incompressible surfaces
  preserves irreducibility.

### From TauCetiRoadmap.GeometrizationAndItsConsequences

- §4.1: finite covers of compact orientable irreducible `3`-manifolds with toral boundary are
  irreducible.

### From TauCetiRoadmap.GeometricTopology

- §7.3: finite-volume hyperbolic `3`-manifolds are irreducible and atoroidal. §7.4: the carriers of
  fibring and virtual fibring and `S³` not virtually fibred. §8.1: the sphere theorem and
  asphericity of irreducible orientable manifolds with infinite `π₁`. §8.3: incompressible
  surfaces. §11.2: triangulations and smoothing of `3`-manifolds.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §4.5: one-edge graphs of groups as Mathlib's amalgams and HNN extensions. §4.11: the Kurosh
  subgroup theorem.

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

- §6.2: virtual retracts and property (VRC).

## References

- I. Agol, *Criteria for virtual fibering*, J. Topol. 1 (2008), 269–284, arXiv:0707.4522.
- M. Aschenbrenner, S. Friedl and H. Wilton, *3-manifold groups*, EMS Series of Lectures in
  Mathematics (2015), arXiv:1205.0202.
- R. Bieri, W. D. Neumann and R. Strebel, *A geometric invariant of discrete groups*, Invent. Math.
  90 (1987), 451–477.
- K. S. Brown, *Trees, valuations, and the Bieri–Neumann–Strebel invariant*, Invent. Math. 90
  (1987), 479–504.
- N. M. Dunfield, *Alexander and Thurston norms of fibered 3-manifolds*, Pacific J. Math. 200
  (2001), 43–58.
- S. Friedl and T. Kitayama, *The virtual fibering theorem for 3-manifolds*, Enseign. Math. 60
  (2014), arXiv:1210.4799.
- D. Gabai, *Foliations and the topology of 3-manifolds*, J. Differential Geom. 18 (1983), 445–503.
- J. Hempel, *3-Manifolds*, Ann. of Math. Studies 86, Princeton (1976).
- D. Kielak, *The Bieri–Neumann–Strebel invariants via Newton polytopes*, Invent. Math. 219 (2020),
  arXiv:1802.07049.
- G. Levitt, *1-formes fermées singulières et groupe fondamental*, Invent. Math. 88 (1987).
- D. D. Long and A. W. Reid, *Subgroup separability and virtual retractions of groups*, Topology 47
  (2008).
- J. Stallings, *On fibering certain 3-manifolds*, in *Topology of 3-manifolds and related topics*,
  Prentice-Hall (1962), 95–100.
- R. Strebel, *Notes on the Sigma invariants, Part 1*, arXiv:1204.0214.
- W. P. Thurston, *A norm for the homology of 3-manifolds*, Mem. Amer. Math. Soc. 59 (1986), no.
  339.
- D. Tischler, *On fibering certain foliated manifolds over S¹*, Topology 9 (1970), 153–154.
- J. L. Tollefson and N. Wang, *Taut normal surfaces*, Topology 35 (1996), 55–75.
