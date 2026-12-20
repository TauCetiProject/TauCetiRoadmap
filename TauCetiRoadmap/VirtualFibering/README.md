# Roadmap: Virtual fibering

**Summary.** A compact `3`-manifold *fibres over the circle* when it is the mapping torus of a
homeomorphism of a compact surface. Each fibration gives a class in `H¹(M; ℤ)`, a homomorphism
`π₁(M) → ℤ` whose kernel is the fundamental group of the fibre. This roadmap is about two questions:
which classes come from fibrations, and when does a manifold acquire a fibration after passing to a
finite cover. The first has a group-theoretic answer through the invariant `Σ¹` of Bieri, Neumann
and Strebel and a topological one through Thurston's norm. The second is Agol's criterion: a
residual property of `π₁(M)` called RFRS forces fibrations in finite covers. Agol's criterion is the
fibering half of the virtual Haken theorem.

The roadmap builds the theory of `Σ¹` for finitely generated groups. For a nonzero homomorphism
`χ : G → ℝ`, `χ` lies in `Σ¹(G)` when the elements with `χ ≥ 0` span a connected subgraph of a
Cayley graph. The headline theorems are these.

- *The Bieri–Neumann–Strebel theorem.* `Σ¹(G)` is an open subset of the sphere of characters, and
  does not depend on the generating set. A normal subgroup `N ⊇ [G, G]` of a finitely generated
  group is finitely generated exactly when every character vanishing on `N` lies in `Σ¹(G)`. In
  particular the kernel of a surjection `χ : G → ℤ` is finitely generated exactly when `χ` and `−χ`
  both lie in `Σ¹(G)`; and `χ ∈ Σ¹(G)` exactly when `G` is an ascending HNN extension, with finitely
  generated base in `ker χ` and stable letter of value one. `Σ¹(G)` is also detected by the
  fundamental group of half of the universal abelian cover of a complex with fundamental group `G`.
- *Stallings' fibration theorem, one-sided.* Let `M` be a compact connected orientable irreducible
  `3`-manifold and `φ : π₁(M) → ℤ` a surjection with `φ ∈ Σ¹(π₁(M))`. Then `φ` is induced by a
  fibration of `M` over the circle (Bieri–Neumann–Strebel). In particular this holds when `ker φ` is
  finitely generated (Stallings).
- *Tischler's theorem and fibred cones.* A closed `1`-form vanishing nowhere on `M` and on `∂M` can
  be perturbed into one with rational periods, so `M` fibres over the circle. For `M` as above, the
  classes of `H¹(M; ℝ)` represented by such forms fill the open cones over a symmetric union of
  top-dimensional faces of the unit ball of the Thurston norm (the fibred faces), and the rational
  ones are the fibred classes (Thurston).
- *`Σ¹` of `3`-manifold groups.* For `M` as above, `Σ¹(π₁(M))` is the set of classes represented by
  such forms, hence the set of characters in the fibred cones: it is symmetric, and a finite
  disjoint union of open convex rational polyhedra (Bieri–Neumann–Strebel, with Thurston).
- *Agol's virtual fibering theorem.* Let `M` be compact, connected, orientable and irreducible, with
  boundary empty or a union of tori (equivalently `χ(M) = 0`), and with `π₁(M)` virtually RFRS.
  Every nonzero class `φ ∈ H¹(M; ℚ)` pulls back, in some finite cover `M̃`, into the closure of a
  fibred cone of `M̃`. If `π₁(M)` is infinite, `M` has a finite cover that fibres over the circle.
  So does every such `M` with infinite `π₁(M)` that is a subgroup of a right-angled Artin or Coxeter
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
GeometricTopologyPartII supplies the Thurston norm, its polyhedral unit ball and Thurston's fibred
face theorem for fibrations whose fibres have negative Euler characteristic. GeometricTopology
supplies the carriers of fibrations and of virtual fibering, finite-volume hyperbolic manifolds, and
the sphere and loop theorems. VirtualPropertiesOfThreeManifoldGroups consumes Agol's theorem to
prove that closed and cusped hyperbolic `3`-manifolds are virtually fibred.

Layer 1 is the theory of `Σ¹` for finitely generated groups, including its characterization by HNN
extensions and by abelian covers. Layer 2 proves Stallings' theorem in its one-sided form and the
behaviour of fibred classes under covers. Layer 3 proves Tischler's theorem, identifies the fibred
classes with the fibred cones in all cases, and computes `Σ¹(π₁(M))`. Layer 4 is the homological
side of RFRS: positive Betti numbers, detection of elements and subgroups in abelian quotients, and
growth of Betti numbers. Layer 5 proves Agol's theorem through least-weight taut surfaces and the
guts of their branched surfaces, and its corollaries. Layer 6 proves the existence of many fibred
faces and Agol's virtual depth-one theorem for taut sutured manifolds.

## Conventions

- **Manifolds.** Three-manifolds are smooth, compact, connected and oriented unless a statement says
  otherwise, with Mathlib's `ModelWithCorners` charts (`𝓡 3`, and `𝓡∂ 3` with boundary). Irreducible
  means Tau Ceti's `TauCeti.IsSphereBoundsBall`: every embedded sphere bounds a ball. Stallings and
  Bieri–Neumann–Strebel assume instead that `M` has no fake `3`-cells. For `M` irreducible in this
  sense, a fake cell `C ⊆ M` has boundary bounding a ball `B ≠ C`, so `M = C ∪ B` is a closed
  homotopy sphere, where `S(π₁(M)) = ∅` and every statement here about `Σ¹` or fibrations is vacuous
  or holds trivially; otherwise `M` has no fake cells, and no use of the Poincaré conjecture is
  needed. Surfaces in a `3`-manifold are smooth, compact, oriented and properly embedded, and may be
  disconnected. "Toral boundary" means boundary empty or a union of tori.
- **Characters.** A *character* of a group `G` is a homomorphism `χ : G → ℝ`. In Lean it is a
  `G →* Multiplicative ℝ`, read through `Multiplicative.toAdd`, with `1` the zero character and
  `χ⁻¹` the character `−χ`. Its *rank* is the rank of the free abelian group `χ(G)`; a character of
  rank one is *discrete*, a positive multiple of a surjection `G → ℤ`. For finitely generated `G`,
  `Hom(G, ℝ)` is a finite-dimensional real vector space, and the *character sphere* is
  `S(G) = (Hom(G, ℝ) ∖ {0}) / ℝ_{>0}`; for `N ⊆ G`, `S(G, N)` is the subsphere of characters
  vanishing on `N` (Strebel, *Notes on the Sigma invariants*, §A1). A *rational convex polyhedron*
  in `S(G)` is an intersection of finitely many hemispheres defined by rational linear forms
  (Bieri–Neumann–Strebel, Corollary F).
- **The sign of `Σ¹`.** `Σ¹(G)` is defined by the submonoid `G_χ = {g : χ(g) ≥ 0}` and the Cayley
  graph with edges joining `g` and `g s` (Strebel, (A2.1)–(A2.2); Mathlib's `SimpleGraph.mulCayley`
  has the same edges). With this sign, for the Baumslag–Solitar group `⟨a, u | u a u⁻¹ = a²⟩` and
  `χ(u) = 1`, `χ ∉ Σ¹` and `−χ ∈ Σ¹` (§1.2). Bieri–Neumann–Strebel let `G` act on modules on the
  right, `a^g = g⁻¹ a g` (Bieri–Neumann–Strebel, p. 456), and with that convention their invariant
  `Σ_{G'}(G)` is the antipodal set `−Σ¹(G)`: their example `⟨a, x | a^x = a²⟩` has `x = u⁻¹`.
  Strebel lets `G` act on `G'` on the left, by `g · a = g a g⁻¹`, and notes that the invariant of
  Bieri–Neumann–Strebel is the antipodal image of the one so defined (Strebel, condition (C1.8)
  and Remark C1.9, pp. 120–121). Statements
  quoted from Bieri–Neumann–Strebel are translated to the sign of `Σ¹` here; on `3`-manifold groups
  the two agree (§3.4).
- **Fibred classes.** A fibration of `M` over the circle is a smooth submersion `p : M → S¹` whose
  restriction to `∂M` is a submersion, a locally trivial bundle by Ehresmann's theorem in the
  boundary form of §2.1. Its class `φ_p ∈ H¹(M; ℤ) = Hom(π₁(M), ℤ)` is `p_*` on fundamental groups.
  A class `φ ∈ H¹(M; ℚ)` is *fibred* when some positive multiple `nφ` is `φ_p` for a fibration `p`
  (Friedl–Kitayama, §2.1). `Σ(M) ⊆ H¹(M; ℝ)` is the set of classes represented by a closed `1`-form
  that vanishes nowhere on `M` and whose restriction to `∂M` vanishes nowhere
  (Bieri–Neumann–Strebel, p. 453); its elements are the *real fibred classes*. On rational classes
  the two notions agree (§3.3).
- **The Thurston norm.** `x` is the Thurston norm of GeometricTopologyPartII §11.1 on
  `H₂(M, ∂M; ℝ)`, transported to `H¹(M; ℝ)` by Poincaré–Lefschetz duality with the sign fixed by the
  orientation and the outward-normal-first convention. A *Thurston cone* is either the open cone
  `ℝ_{>0} · F` over an open face `F` of the unit ball `B_x`, or a maximal connected subset of
  `H¹(M; ℝ) ∖ {0}` on which `x` vanishes (Friedl–Kitayama, §2.1). The Thurston cones are disjoint,
  cover `H¹(M; ℝ) ∖ {0}`, are closed under positive scaling, and their rational points are dense in
  them; the cones over faces and the one-dimensional kernel rays are also convex and closed under
  addition, but a kernel cone `V ∖ {0}` with `dim V ≥ 2` is not. A class `φ` is *subordinate* to a
  nonzero class `ψ` when `φ` lies in the closure of the Thurston cone of `ψ` (Friedl–Kitayama, §2.2).
  A *fibred cone* is a Thurston cone all of whose rational
  points are fibred; a *fibred face* is a face of `B_x` whose open cone is a fibred cone.
- **RFRS.** `G_r^{(1)}`, the rational derived subgroup (elements with a positive power in `[G, G]`),
  RFRS sequences and the predicates `IsRFRS` and `IsVirtuallyRFRS` are those of
  RightAngledArtinGroupsAndSpecialCubeComplexes (Conventions and §8.1, after Agol 2008, Definition
  2.1). An RFRS sequence is `G = G₀ ≥ G₁ ≥ ⋯`, with each `Gᵢ` normal of finite index in `G`,
  `⋂ Gᵢ = 1`, and `(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁`. A *rational tower* is a sequence with all these properties
  except possibly `⋂ Gᵢ = 1`.
- **Covers.** A finite cover is Tau Ceti's `TauCeti.IsFiniteCover`; virtually fibred is
  `TauCeti.IsVirtuallyFibered` (a connected finite cover fibres over the circle); fibring over the
  circle is `TauCeti.FibersOverCircle` (homeomorphic to a mapping torus).

## Layer 1: the BNS invariant of a finitely generated group

### 1.1 Characters and the character sphere

For a finitely generated group `G`, prove: `Hom(G, ℝ)` is a real vector space of dimension
`b₁(G) = dim_ℚ H₁(G; ℚ)`, every character factors through `G → H₁(G; ℤ)/torsion ≅ ℤ^{b₁}`, and
`S(G)` is homeomorphic to the sphere of dimension `b₁(G) − 1` (empty when `b₁(G) = 0`). Define the
rank of a character, prove that characters of rank one are exactly the positive multiples of
surjections onto `ℤ`, and that the classes of rank-one characters are dense in `S(G)`. For `N ⊆ G`,
`S(G, N)` is a great subsphere. A homomorphism `f : G → H` of finitely generated groups induces
`f* : Hom(H, ℝ) → Hom(G, ℝ)`; for `f` surjective, or the inclusion of a subgroup of finite index,
`f*` is injective (Strebel, Lemma B1.1 and Corollary B1.3).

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
  graph is a tree, and the unique reduced path from `1` to `a⁻¹ b^ε a ∈ G_χ` passes through
  `a⁻¹ ∉ G_χ`, so `Γ_χ` is disconnected; the cases `χ(a) < 0` and `χ(a) = 0` are symmetric. So
  `Σ¹(F₂) = ∅` (Strebel, Example 3 of A2.1a).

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

Prove the form for a given HNN decomposition (Bieri–Neumann–Strebel, Proposition 4.4, translated to
the sign of the Conventions): let `G = ⟨B, t | t⁻¹ c t = θ(c), c ∈ C⟩` be an HNN extension with
finitely generated base `B`, associated subgroups `C` and `D = θ(C)` of `B`, and `χ(B) = 0`,
`χ(t) = 1`. Then `[χ] ∈ Σ¹(G)` exactly when `C = B`. Route: if `C = B` then `t⁻¹ B t = D ⊆ B` and
`ker χ = ⋃_{ℓ ≥ 0} t^ℓ B t^{−ℓ}`, so the first part applies with `H = B`. Conversely, by the first
part `ker χ` is generated by the conjugates `t^ℓ B t^{−ℓ}` with `ℓ` bounded below; by Bass–Serre
theory `ker χ` is the iterated amalgamated product of these conjugates along the line, and it is
generated by the half-line of conjugates beyond any index only if every amalgamation is ascending in
that direction, that is, `C = B` (Bieri–Neumann–Strebel, proof of Proposition 4.4).

*Needs:* §1.3; FreeGroupsAndLimitGroups §4.5, FreeGroupsAndLimitGroups §4.7,
FreeGroupsAndLimitGroups §4.10; Mathlib `MonoidHom.ker`, `Subgroup.FG`, `MulAut.conj`.

**Checks.**
- *Baumslag–Solitar.* In `⟨a, u | u a u⁻¹ = a²⟩` the base `⟨a⟩` satisfies `u ⟨a⟩ u⁻¹ ⊆ ⟨a⟩`, so the
  criterion holds for `−χ` with stable letter `u⁻¹`, and `ker χ = ℤ[1/2]` is not finitely generated,
  matching `Σ¹ = {[−χ]}` (§1.2). In the HNN form, `t = u⁻¹` gives `t⁻¹ a t = a²`, `C = B = ⟨a⟩`, and
  the character with `t ↦ 1` is `−χ`, in `Σ¹`; `t = u` gives `t⁻¹ a² t = a`, `C = ⟨a²⟩ ≠ B`, and `χ`
  is not.
- *Surface bundles.* For the mapping torus group `π₁(F) ⋊_h ℤ` of a closed surface `F`, with `χ` the
  projection, `H = π₁(F)` works for both `t` and `t⁻¹`, so `±χ ∈ Σ¹`.

### 1.5 The Bieri–Neumann–Strebel theorem

Prove: for a finitely generated `G` and a normal subgroup `N` with `G/N` abelian, `N` is finitely
generated exactly when `S(G, N) ⊆ Σ¹(G)` (Strebel, Theorem A4.1; Bieri–Neumann–Strebel, Theorem B1).
Route: Strebel's §A4.2, after Bieri, using compactness of `S(G, N)` and the openness of §1.3 to
cover it by finitely many criterion neighbourhoods. Deduce that `[G, G]` is finitely generated
exactly when `Σ¹(G) = S(G)`. By §1.4 and §1.3 (Strebel, Corollary A4.3 and Theorem A3.3), the
surjections `G → ℤ` with finitely generated kernel are the rank-one points of the open set
`Σ¹(G) ∩ −Σ¹(G)`. `Suggested.lean` states the theorem as `fg_iff_forall_mem_sigmaOne`.

*Needs:* §1.4; Mathlib `commutator`, `Subgroup.FG`.

**Checks.**
- *Finite index.* If `N ⊇ [G, G]` has finite index, `S(G, N)` is empty and `N` is finitely generated
  by Schreier's lemma, consistent with the theorem.
- *`F₂`.* `[F₂, F₂]` is not finitely generated, consistent with `Σ¹(F₂) = ∅ ≠ S(F₂)`.

### 1.6 Products, centres, free products, quotients and finite index

Prove: if the centre `ζ(G)` of finitely generated `G` contains an element with `χ ≠ 0`, then
`[χ] ∈ Σ¹(G)` (Strebel, Proposition A2.4); so `Σ¹(G) = S(G)` for `G` finitely generated abelian
(`sigmaOne_of_comm`), and more generally if `[G, G]` is finitely generated (Strebel, Proposition
A2.6). For `G = G₁ × G₂`, `Σ¹(G)^c` is the union of the images of `Σ¹(G₁)^c` and `Σ¹(G₂)^c` under
the projections (Strebel, Proposition A2.7). A free product of two nontrivial finitely generated
groups has empty `Σ¹` (Strebel, Example 3 of A2.1a), in particular every free group of rank at least
two (`sigmaOne_freeGroup`). For an epimorphism `π : G ↠ Q` of finitely generated groups, `π*` maps
`S(Q)` onto `S(G, ker π)` and `π*(Σ¹(Q)^c) ⊆ Σ¹(G)^c`: a character of `Q` whose pullback lies in
`Σ¹(G)` lies in `Σ¹(Q)` (Strebel, Corollary B1.8; Bieri–Neumann–Strebel, Proposition 3.3(i)). For a
subgroup `H` of finite index, restriction carries `S(G)` onto `S(H, H ∩ [G, G])` and `Σ¹(G)^c` onto
`Σ¹(H)^c ∩ S(H, H ∩ [G, G])` (Strebel, Proposition B1.11); `Suggested.lean` states the consequence
`mem_sigmaOne_iff_comp_subtype`.

*Needs:* §1.2, §1.3, §1.5; Mathlib `Subgroup.center`, `Subgroup.FiniteIndex`,
`Subgroup.fg_of_index_ne_zero`, `Monoid.Coprod`.

**Checks.**
- *`F₂ × ℤ`.* By the product formula, `Σ¹(F₂ × ℤ)` is the set of characters nonzero on the `ℤ`
  factor; the characters killing it are not in `Σ¹`, since `Σ¹(F₂) = ∅`.
- *The subsphere is needed.* For `G = F₂ × ℤ` and `H = K × ℤ` with `K ≤ F₂` of index two, `K ≅ F₃`,
  so `b₁(H) = 4 > b₁(G) = 3`. Restriction lands in the great subsphere `S(H, H ∩ [G, G])` of
  dimension two, and points of `Σ¹(H)` off it say nothing about `Σ¹(G)`.
- *Quotients only in one direction.* `F₂ ↠ ℤ²` and `Σ¹(ℤ²) = S(ℤ²)`, while `Σ¹(F₂) = ∅`: the
  inclusion of complements does not reverse.

### 1.7 One-relator groups and Brown's algorithm

Prove Brown's theorem: for `G = ⟨a, b | r⟩` with `r = s₁ ⋯ s_k` cyclically reduced and involving
both generators, a nonzero character `χ` lies in `Σ¹(G)` exactly when the sequence
`(χ(s₁), χ(s₁s₂), …, χ(s₁ ⋯ s_k))` attains its minimum twice if `χ(a) = 0` or `χ(b) = 0`, and once
otherwise (Strebel, Theorem B4.1; Brown, *Trees, valuations, and the Bieri–Neumann–Strebel
invariant*, Invent. Math. 90 (1987)). Route: Strebel's §B4.1, from the algebraic form of the
criterion (Strebel, Proposition B2.5), Magnus' method for one-relator groups and openness. Magnus'
rewriting of a one-relator group as an HNN extension of a one-relator group with a shorter relator
is proved here, as part of the route.

*Needs:* §1.3, §1.4; FreeGroupsAndLimitGroups §4.5 for HNN extensions; Mathlib `PresentedGroup`.

**Checks.**
- *Trefoil.* `⟨a, b | a b a b⁻¹ a⁻¹ b⁻¹⟩` with `χ(a) = χ(b) = 1`: the partial sums are
  `1, 2, 3, 2, 1, 0`, minimum `0` attained once, so `χ ∈ Σ¹`; for `−χ` they are
  `−1, −2, −3, −2, −1, 0`, minimum attained once, so `−χ ∈ Σ¹` and the commutator subgroup is
  finitely generated (§1.4), as it must be for a fibred knot.
- *Baumslag–Solitar.* `⟨a, u | u a u⁻¹ a⁻²⟩` with `χ(u) = 1`, `χ(a) = 0`: the partial sums are
  `1, 1, 0, 0, 0`, minimum `0` attained three times, so `χ ∉ Σ¹`; for `−χ` they are
  `−1, −1, 0, 0, 0`, minimum `−1` attained twice, so `−χ ∈ Σ¹`, as in §1.2.

### 1.8 Right-angled Artin groups

For a finite graph `Δ` and the right-angled Artin group `A_Δ` of
RightAngledArtinGroupsAndSpecialCubeComplexes (Conventions), define the living subgraph `L(χ)` (the
full subgraph on the vertices `v` with `χ(v) ≠ 0`). Prove, for `Δ` not complete: `[χ] ∈ Σ¹(A_Δ)`
exactly when `L(χ)` is connected and dominating (every vertex outside it is adjacent to one in it),
a theorem of Meier–VanWyk and of Meinert; and `Σ¹(A_Δ)^c` is the union of the subspheres
`S(A_Δ, ⟨S⟩)` over the minimal separating vertex sets `S`, observed by Papadima and Suciu (Strebel,
Theorem B1.17 and Remark B1.18(a)).

*Needs:* §1.6; RightAngledArtinGroupsAndSpecialCubeComplexes §1.2.

**Checks.**
- *Free and free abelian.* For `Δ` with two vertices and no edge, `A_Δ = F₂` and the empty set
  separates, so `Σ¹ = ∅`; for `Δ` complete, `A_Δ` is free abelian and `Σ¹ = S`.

### 1.9 The abelian-cover characterization

Let `Y` be a finite connected CW complex with one `0`-cell `y₀` and `π₁(Y, y₀) = G`, and let
`p : X → Y` be the regular covering corresponding to `[G, G]` (AlgebraicTopology §5.8), with deck
group `G/[G, G]` acting on the left. Pin the conventions: paths are composed left to right
(Mathlib's `Path.trans`), a base point `x₀ ∈ p⁻¹(y₀)` is fixed, and the lift from `x₀` of a loop
representing `g ∈ G` ends at `g · x₀`. For a nonzero character `χ`, let `χ' : X → ℝ` be a continuous
map with `χ'(g · x) = χ'(x) + χ(g)`, which exists and is unique up to equivariant bounded homotopy
(Bieri–Neumann–Strebel, §5, Construction). Prove: for every `r`, `χ'⁻¹([r, ∞))` has exactly one
component on which `χ'` is unbounded (Bieri–Neumann–Strebel, Lemma 5.2), and `[χ] ∈ Σ¹(G)` exactly
when the inclusion of that component `X(χ) ⊆ X` induces an epimorphism `π₁(X(χ)) → π₁(X) = [G, G]`
(Bieri–Neumann–Strebel, Theorem G and Theorem 5.1). Bieri–Neumann–Strebel state the theorem for
`Σ_{G'}(G) = −Σ¹(G)`: they write a word as `x_k ⋯ x_1` and track `χ` on its terminal segments (p.
456), so their paths read words from right to left. Route:
- the condition depends only on the homotopy type of `Y` (Bieri–Neumann–Strebel, proof of Theorem
  5.1), so the `1`-cells of `Y` may be taken to be a finite generating set `X₀` of `G`;
- the lift from `x₀` of the edge path of a word `w = x_1 x_2 ⋯ x_k` passes through the points
  `(x_1 ⋯ x_j) · x₀`, at which `χ'` equals `χ'(x₀) + χ(x_1 ⋯ x_j)`, the prefix sums of `χ` along
  `w`, and along each edge `χ'` stays within a constant `C` of them (Bieri–Neumann–Strebel, Lemma
  5.2's constants);
- so the condition is equivalent to: there is `d ≥ 0` such that every element of `[G, G]` is joined
  to `1` by an edge path of the Cayley graph `Γ = Γ(G, X₀)` (edges `g` to `g s`) inside the full
  subgraph `Γ_{χ ≥ −d}` on `{g : χ(g) ≥ −d}`;
- the lemma: this holds exactly when `Γ_χ` is connected. One direction is immediate, `Γ_χ` lying in
  `Γ_{χ ≥ −d}` and `[G, G]` in `G_χ`. For the other, choose `t ∈ X₀^{±1}` with `χ(t) > 0` and, for
  `y ∈ X₀^{±1}`, `k` with `k χ(t) > d + |χ(y)|`. The element `e = t^{−k} y t^k y⁻¹` lies in
  `[G, G]`; the path from `t` up to `t^k` along `t`-edges, then `t^k` times a path from `1` to `e`
  in `Γ_{χ ≥ −d}`, then the `y`-edge to `t^k e y = y t^k`, then down along `t⁻¹`-edges to `y t`,
  runs from `t` to `y t` with all values of `χ` above `min(0, χ(y))`, so Bieri's criterion (§1.3)
  gives `[χ] ∈ Σ¹(G)`.

*Needs:* §1.2, §1.3; AlgebraicTopology §5.8; Mathlib `IsCoveringMap`, `FundamentalGroup`,
`Path.trans`, `SimpleGraph.mulCayley`.

**Checks.**
- *The sign.* For `G = ⟨a, u | u a u⁻¹ = a²⟩` and `χ(u) = 1`, `X` has one vertex at each height
  `n ∈ ℤ`, an `a`-loop `a_n` there, and `2`-cells giving `a_{n+1} = a_n²`, so `π₁(X) = ℤ[1/2]` with
  `a_n ↦ 2ⁿ`. `X(χ)`, the heights `≥ r`, has image `2^r ℤ`, not everything, while `X(−χ)`, the
  heights `≤ r`, has image all of `ℤ[1/2]`. So the condition holds exactly for `−χ`, matching
  `Σ¹(G) = {[−χ]}` (§1.2).
- *Circle.* `Y = S¹`, `G = ℤ`, `X = ℝ` and `χ' = id`: `X(χ) = [r, ∞)` is contractible and
  `[G, G] = 1`, so both `±χ` satisfy the condition, as `Σ¹(ℤ) = S(ℤ)`.
- *Wedge of two circles.* For `F₂ = ⟨a, b⟩`, `χ(a) = 1` and `χ(b) = 0`, `X` is the grid `ℤ² ⊆ ℝ²`,
  whose fundamental group `[F₂, F₂]` is free on loops around the unit squares; `X(χ)` is a
  half-grid, whose fundamental group is the proper free factor on the squares inside it. So neither
  `χ` nor `−χ` satisfies the condition, matching `Σ¹(F₂) = ∅` (§1.2).

### Dependencies

Mathlib's finitely generated groups, abelianizations, Cayley graphs, presented groups and covering
spaces; FreeGroupsAndLimitGroups §§4.5, 4.7, 4.10; AlgebraicTopology §5.8;
RightAngledArtinGroupsAndSpecialCubeComplexes §1.2.

## Layer 2: fibrations over the circle and Stallings' theorem

### 2.1 Fibrations, their classes and dual surfaces

Prove Ehresmann's theorem for manifolds with boundary in the form used here: a smooth submersion
`f : N → S¹` of a nonempty compact manifold whose restriction to `∂N` is a submersion is a locally
trivial fibre bundle, so that `N` is homeomorphic over the circle to the mapping torus of a
representative of its monodromy (SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3) and
`TauCeti.FibersOverCircle N`. Route: by a partition of unity build a vector field `v` on `N`,
tangent to `∂N`, with `df(v) = 1`, using that `f|∂N` is a submersion near the boundary; its flow is
complete since `N` is compact and `v` is tangent to `∂N` (DifferentialGeometry Layer 3 for flows,
with the boundary-tangent case proved here), it carries fibres to fibres, and the flow trivializes
`f` over arcs. SmoothBundlesConnections §B1.5 is the boundaryless case.

For a fibration `p : M → S¹` of a compact connected `3`-manifold, prove: the fibre `F` is a compact
surface, two-sided, and `M` is homeomorphic to the mapping torus of a monodromy `h : F → F`, so
`TauCeti.FibersOverCircle M` (with `TauCeti.MappingTorusPresentation` and
`TauCeti.MappingTorus.proj` corresponding to `p`); each component of `∂M` is a torus or Klein bottle
fibred by the components of `∂F`, a torus for orientable `M`. If `F` has `d` components, `p` is the
composite of a fibration `q : M → S¹` with connected fibre `F_0`, a component of `F`, and the
`d`-fold covering `z ↦ z^d` of the circle; the exact sequence `1 → π₁(F_0) → π₁(M) → π₁(S¹) → 1`
of `q` (SurfaceBundlesAndMappingClassGroupsOfSpheres §5.4) then shows that the image of `p_*` is
`dℤ`. So the fibre is connected exactly when `φ_p` is primitive, and then `ker φ_p ≅ π₁(F)` is
finitely generated. Prove conversely that a space
homeomorphic to the mapping torus of a homeomorphism of a compact surface is a topological
`3`-manifold carrying, by GeometricTopology §11.2, a smooth structure and a smooth fibration with
that fibre. For closed `M` and a fibre of infinite fundamental group, the fibre is incompressible
(`TauCeti.IsIncompressible`) and `M` is irreducible by GeometricTopology §7.4; prove the same for
fibres with nonempty boundary and `χ(F) ≤ 0`, through the same covering argument.

Prove the dual surface lemma: for `M` compact, connected, orientable and irreducible, every nonzero
`φ ∈ H¹(M; ℤ)` is dual to a properly embedded two-sided incompressible surface with no sphere
components. Route: realize `φ` by a smooth map `(M, ∂M) → S¹` transverse to a point, compress its
preimage along discs (each compression keeps the class), and discard sphere components, which bound
balls; the compressions terminate since each lowers a nonnegative complexity. This is the argument
behind GeometricTopology §8.3's theorem that infinite first homology makes `M` Haken.

*Needs:* GeometricTopology §7.4, GeometricTopology §8.1, GeometricTopology §8.3,
GeometricTopology §11.2; DifferentialGeometry Layer 3;
SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3,
SurfaceBundlesAndMappingClassGroupsOfSpheres §5.4; Tau Ceti `TauCeti.FibersOverCircle`,
`TauCeti.MappingTorusPresentation`,
`TauCeti.MappingTorus.proj`, `TauCeti.IsIncompressible`; Mathlib `FundamentalGroup`,
`IsCoveringMap`.

**Checks.**
- *Disconnected fibres.* The composite of `Σ₂ × S¹ → S¹` with the double cover `z ↦ z²` of the
  circle is a fibration with fibre two copies of `Σ₂` and class twice a primitive class.
- *Not every fibre is incompressible.* `S² × S¹` fibres with fibre `S²` and is reducible, so the
  hypothesis on `π₁` of the fibre matters.

### 2.2 Products detected by fundamental groups

Prove the product theorem: let `W` be a compact connected orientable irreducible `3`-manifold and
`F ⊆ ∂W` a compact connected surface, not a sphere, such that `π₁(F) → π₁(W)` is an isomorphism.
Then `(W, F) ≅ (F × [0, 1], F × {1})` (Hempel, *3-Manifolds*, Theorem 10.2; Bieri–Neumann–Strebel
use it on p. 469, attributing it to Stallings). Route: if `F` is a disc, `π₁(W) = 1`, every
component of `∂W` is then a sphere, and irreducibility makes `W` a ball, which is `D² × [0, 1]` with
`F` on the top. If `F` is closed, `F` is a component of `∂W` and the statement is
CharacteristicSubmanifoldsOfThreeManifolds §2.3 for `n = 1`. Otherwise Hempel's proof in Chapter 10.

Deduce the two-sided form (Bieri–Neumann–Strebel, p. 469): if moreover `F' ⊆ ∂W ∖ int F` is a
compact connected surface homeomorphic to `F` with `π₁(F') → π₁(W)` injective, then
`(W, F, F') ≅ (F × [0, 1], F × {1}, F × {0})`. Route: `F₂ = ∂W ∖ int F` is homeomorphic to `F` by
the first part, and `F' ⊆ F₂` is an inclusion of homeomorphic compact connected surfaces that is
injective on `π₁`; so `F₂ ∖ int F'` has no disc components and Euler characteristic zero, hence
consists of annuli and Möbius bands. Möbius bands do not occur, `F₂` being orientable. An annulus
joining two circles of `∂F'` would leave `F₂` with fewer boundary circles than `F'`, and an annulus
with both circles on `∂F₂` would make `F₂` an annulus containing no `F'`; since `F' ≅ F₂`, every
annulus joins a circle of `∂F'` to a circle of `∂F₂`, so `F₂` is `F'` with a collar added. In
sutured language: a sutured manifold `(W, γ)` with `R₋` connected and not a sphere, `π₁(R₋) → π₁(W)`
an isomorphism, `R₊` homeomorphic to `R₋` and incompressible, and `γ` annuli, is the product sutured
manifold of SuturedManifoldsAndTautFoliations §2.1.

*Needs:* CharacteristicSubmanifoldsOfThreeManifolds §2.3; SuturedManifoldsAndTautFoliations §2.1.

**Checks.**
- *Index three on an annulus.* An annulus in `∂(S¹ × D²)` winding three times along the core, with
  complementary annulus, is not a product region although its `π₁` has finite index; the hypothesis
  asks for an isomorphism.
- *Not a sphere.* `W = B³` and `F = ∂W` satisfy the `π₁` hypothesis, but `B³` is not `S² × [0, 1]`.
- *Discs.* The taut sutured ball `(D² × [0, 1], ∂D² × [0, 1])` is the disc case.

### 2.3 Stallings' fibration theorem, one-sided

Prove: let `M` be a compact connected orientable irreducible `3`-manifold and `φ : π₁(M) → ℤ`
surjective with `[φ] ∈ Σ¹(π₁(M))`, or with `[−φ] ∈ Σ¹(π₁(M))`. Then there is a fibration
`p : M → S¹` with `φ_p = φ`, and its fibre is connected (Bieri–Neumann–Strebel, proof of Theorem E,
p. 469). Deduce Stallings' theorem: if `ker φ` is finitely generated, `φ` is induced by a fibration
with connected fibre (Stallings, *On fibering certain 3-manifolds*, 1962), by §1.4. Route
(Bieri–Neumann–Strebel, p. 469), stated for `[φ] ∈ Σ¹`, the other case by replacing `φ` with `−φ`
and reversing the circle:
- by §2.1, choose an incompressible surface `F` dual to `φ` with as few components as possible, and
  let `Y₁, …, Y_m` be the components of `M ∖∖ F`. Each `Yⱼ` is irreducible: a sphere in `Yⱼ` bounds
  a ball in `M`, and the ball misses `F`, since a component of `F` inside a ball would be
  incompressible with no sphere components, hence a disc with boundary in the interior of `M`.
  `π₁(M)` is the fundamental group of a graph of groups `Γ` with vertex groups `π₁(Yⱼ)` and edge
  groups `π₁(Fᵢ)`, injective by incompressibility (GraphsOfSpaces §5.1, §6.2), and `φ` factors
  through `π₁(M) ↠ π₁(Γ)`, a free group;
- by §1.6 (quotients) the induced character of `π₁(Γ)` lies in `Σ¹(π₁(Γ))`, so `π₁(Γ) ≅ ℤ` (§1.6,
  free groups). Both `φ` and the class dual to a single component `Fᵢ` on the cycle of `Γ` factor
  through `π₁(Γ) ≅ ℤ`, the latter sending the generator to `±1`, the sign of the crossing; so `Fᵢ`,
  suitably oriented, is dual to `φ`, while components on the tree edges of `Γ` separate `M`, and by
  minimality `F` is connected, and `M ∖∖ F = Y₀` is connected with two copies `F₀, F₁` of `F` in its
  boundary;
- `π₁(M)` is the HNN extension of `π₁(Y₀)` along `π₁(F₀)` and `π₁(F₁)` with stable letter of
  `φ`-value one. By §1.4 (HNN form) it is ascending, so `π₁(F₁) → π₁(Y₀)` is an isomorphism for the
  copy `F₁` on the side fixed by the sign of `φ`;
- by §2.2, `(Y₀, F₁) ≅ (F × [0, 1], F × {1})`, and by the two-sided form of §2.2, with `F' = F₀`
  incompressible, `Y₀ ≅ F × [0, 1]` with both copies as ends; regluing `F₀` to `F₁` gives the
  fibration.

`Suggested.lean` states the two theorems, for `M` with or without boundary and with the conclusion
that `M` fibres over the circle, as `fibersOverCircle_of_fg_ker` and
`fibersOverCircle_of_realCharacter_mem_sigmaOne`.

*Needs:* §1.4, §1.6, §2.1, §2.2; GraphsOfSpaces §5.1, GraphsOfSpaces §6.2.

**Checks.**
- *Handlebodies.* For a genus-two handlebody, `π₁ = F₂` and `Σ¹(F₂) = ∅` (§1.6), so no class
  satisfies the hypothesis, and indeed the handlebody does not fibre: a fibre would be a compact
  surface with nonempty boundary whose free fundamental group is a finitely generated normal
  subgroup of infinite index in `F₂`, hence trivial, making `π₁ = ℤ`.
- *Reducible manifolds.* `(Σ₂ × S¹) # (S² × S¹)` has `π₁ = (π₁Σ₂ × ℤ) ∗ ℤ`, a free product with
  empty `Σ¹` (§1.6), so no surjection to `ℤ` has finitely generated kernel and the manifold does not
  fibre, although `Σ₂ × S¹` does.
- *One side suffices.* `BS(1, 2)` is an ascending HNN extension with `−χ ∈ Σ¹` (§1.2) and kernel
  `ℤ[1/2]`, not finitely generated. If it were `π₁(M)` for `M` as in the hypothesis, the theorem
  would make `−χ` fibred, with finitely generated kernel (§2.1); so it is not.

### 2.4 Fibred classes under finite covers

For a finite cover `q : M̃ → M` of compact connected orientable irreducible `3`-manifolds with toral
boundary and `φ ∈ H¹(M; ℚ)`, prove: `φ` is fibred exactly when `q*φ` is fibred
(Aschenbrenner–Friedl–Wilton, *3-manifold groups*, Proposition 8.11, first statement). Route:
`ker(q*φ) = ker φ ∩ π₁(M̃)` has finite index in `ker φ`, so one is finitely generated exactly when
the other is, and §2.3 applies on both sides, `M̃` being irreducible by
GeometrizationAndItsConsequences §4.1.

*Needs:* §2.3; GeometrizationAndItsConsequences §4.1; Tau Ceti `TauCeti.IsFiniteCover`.

### 2.5 Polycyclic fundamental groups

Prove: if `M` is as in §2.3 and admits a fibration whose fibre has Euler characteristic `0` or `1`
(a torus, an annulus or a disc), then every subgroup of `π₁(M)` is finitely generated, every nonzero
class of `H¹(M; ℚ)` is fibred, and every fibre of every fibration of `M` is a torus, an annulus or a
disc, so `x ≡ 0`. Route: `π₁(M)` is `ℤ`, or an extension of `ℤ` by `ℤ` or by `ℤ²`, and the class of
groups all of whose subgroups are finitely generated contains `ℤⁿ` and is closed under extensions;
then §2.3 makes every surjection to `ℤ` a fibration, and a fibre group that is a surface group with
every subgroup finitely generated has `χ ≥ 0`. The manifolds concerned are `S¹ × D²`, `T² × [0, 1]`,
the twisted `I`-bundle over the Klein bottle and the torus bundles: the irreducible manifolds of
Aschenbrenner–Friedl–Wilton, Theorem 1.20, that fibre over the circle.

*Needs:* §2.3.

**Checks.**
- *`T³` and the Heisenberg manifold.* Every nonzero class of `H¹(T³; ℤ)` is fibred, by the tori of a
  linear map `T³ → S¹`. The Heisenberg nilmanifold, the circle bundle of Euler number one over `T²`,
  has `b₁ = 2`, and every primitive class factors through the base `T² → S¹`, with torus fibres.

### Dependencies

Layer 1; GeometricTopology §§7.4, 8.1, 8.3, 11.2; DifferentialGeometry Layer 3;
SurfaceBundlesAndMappingClassGroupsOfSpheres §§5.3, 5.4;
CharacteristicSubmanifoldsOfThreeManifolds §2.3; SuturedManifoldsAndTautFoliations §2.1;
GraphsOfSpaces §§5.1, 6.2; GeometrizationAndItsConsequences §4.1.

## Layer 3: fibred cones and `Σ¹` of `3`-manifold groups

Throughout this layer `M` is compact, connected, orientable and irreducible, with arbitrary
boundary.

### 3.1 Thurston cones and subordination

Prove the properties of Thurston cones of the Conventions: they partition `H¹(M; ℝ) ∖ {0}`, have
dense rational points, the cones over faces and the one-dimensional kernel rays are convex and
closed under addition, and if `φ, ψ` lie in the closure of one Thurston cone then
`x(φ + ψ) = x(φ) + x(ψ)`; conversely, if `x(φ + ψ) = x(φ) + x(ψ) > 0` then `φ` and `ψ` lie in the
closure of one Thurston cone (Friedl–Kitayama, §2.1, (1)–(3), with the restrictions that their (1)
and (3) omit). Prove Friedl–Kitayama's Lemma 2.1: subordination is transitive; for nonzero `φ, ψ`
there is `m` with `φ` subordinate to `mφ + ψ`, and then to `kφ + ψ` for all `k ≥ m`. For `M` with
toral boundary and a finite cover `q` of degree `d`, `x(q*φ) = d · x(φ)`
(SuturedManifoldsAndTautFoliations §7.2), so `q*` maps Thurston cones into Thurston cones and `φ` is
subordinate to `ψ` exactly when `q*φ` is subordinate to `q*ψ`; Layers 5 and 6 use only this case.

*Needs:* GeometricTopologyPartII §11.1; SuturedManifoldsAndTautFoliations §7.2.

**Checks.**
- *`Σ₂ × S¹`.* With `b = φ(pt × S¹)`, `x(φ) = 2|b|`: classes with `b = 0` are carried by vertical
  tori. `H¹` has dimension five, and the Thurston cones are `{b > 0}`, `{b < 0}` and
  `{b = 0} ∖ {0}`, connected since `{b = 0}` has dimension four. The last is not convex: it contains
  `φ` and `−φ`.
- *Positivity in the converse.* On `S¹ × D²`, `x ≡ 0`, and `φ`, `−φ` satisfy
  `x(φ − φ) = x(φ) + x(−φ) = 0` while their Thurston cones, the two open rays, have closures meeting only in `0`.

### 3.2 The fibred cone theorem

Prove: the fibred classes of `H¹(M; ℚ)` are the rational points of a union of top-dimensional
Thurston cones, the fibred cones (Friedl–Kitayama, §2.1, after Thurston, *A norm for the homology
of 3-manifolds*, Theorem 5), and this union is invariant under `φ ↦ −φ`. Route: if some
fibration has a fibre of nonnegative Euler characteristic, §2.5 gives that every nonzero class is
fibred and `x ≡ 0`, so the fibred cones are the components of `H¹(M; ℝ) ∖ {0}`. Otherwise every
fibration has fibre of negative Euler characteristic (a sphere fibre is excluded by irreducibility),
and the integral case is Thurston's fibred face theorem of GeometricTopologyPartII §11.1; rational
classes follow by scaling. Symmetry: reversing the circle.

*Needs:* §2.1, §2.5, §3.1; GeometricTopologyPartII §11.1.

**Checks.**
- *Trefoil.* The exterior of the trefoil has `b₁ = 1`, `x = 1` on a generator, and both cones
  fibred.
- *A non-fibred knot.* The exterior of `5₂` has Alexander polynomial `2t² − 3t + 2`, not monic, so
  its commutator subgroup is not finitely generated and neither cone is fibred.

### 3.3 Tischler's theorem and real fibred classes

Prove Tischler's theorem: if a compact manifold `N` carries a closed `1`-form `ω` vanishing nowhere
on `N` and nowhere on `∂N`, then `N` fibres over the circle, by a fibration whose class is a
positive multiple of a rational class arbitrarily close to `[ω]` (Tischler, *On fibering certain
foliated manifolds over S¹*, Topology 9 (1970)). Here the class of a closed form is its period
homomorphism `H₁(N; ℤ) → ℝ`, through integration along paths (DeRhamCohomologyAndDuality §1.2; the
de Rham theorem of DifferentialGeometry Layer 8 identifies it with the de Rham class). Route:
realize an integral basis of `H¹(N; ℤ)` by smooth maps `gᵢ : N → S¹`, for `N` without boundary by
`H¹(N; ℤ) = [N, S¹]` (AlgebraicTopology §8.10 and §8.12) and smoothing (AlgebraicTopology §8.13),
and for `∂N ≠ ∅`, as this roadmap's own step, by applying these to the double of `N` along a collar
of `∂N`, which retracts onto `N`, and restricting to `N`. Set `αᵢ = gᵢ* dθ`, closed forms whose
period vectors span `Hom(H₁(N; ℤ), ℝ)`; by compactness `ω + Σ εᵢ αᵢ` vanishes nowhere on `N` and on
`∂N` for small `ε`, so choose `ε` making its periods rational, multiply by an integer making them
integral, and integrate to `f : N → ℝ/ℤ` (DeRhamCohomologyAndDuality §1.2), a submersion whose
restriction to `∂N` is a submersion, hence a fibration by §2.1. Deduce: `Σ(M)` is open in
`H¹(M; ℝ)`; a rational class is fibred exactly when it lies in `Σ(M)` (one direction by taking
`ε = 0` for a form with rational periods, the other by pulling back `dθ` along a fibration); and
`Σ(M) = −Σ(M)`.

Prove that `Σ(M)` is the union of the fibred cones (Thurston, *A norm for the homology of
3-manifolds*, Theorem 5, in the form of Kielak, *The Bieri–Neumann–Strebel invariants via Newton
polytopes*, Theorem 5.33). Route:
- `Σ(M)` is contained in the union of the fibred cones: let `ψ ∈ Σ(M)` lie in the Thurston cone `C`.
  Since `Σ(M)` is open and the rational points of `C` are dense in `C`, `Σ(M)` contains a rational
  point of `C`, which is fibred; by §3.2, `C` is a top-dimensional fibred cone;
- fibred cones with `x ≡ 0`: if `x ≡ 0` and some class is fibred, the fibre is norm-minimizing with
  `χ₋ = 0`, so §2.5 applies. If `b₁(M) = 1` the fibred cones are two rays and their real points are
  positive multiples of rational ones. If `b₁(M) ≥ 2`, then `M` is `T² × [0, 1]`, `T³`, or a torus
  bundle with unipotent monodromy `≠ 1`, a circle bundle over `T²` with nonzero Euler number (the
  `b₁` of a torus bundle with monodromy `A` is `1 + dim ker(A − 1)`, and the other manifolds of §2.5
  have `b₁ = 1`). Every class is then the pullback of a linear form under the projection to `T²`,
  the identity of `T³`, or the bundle projection, each a submersion restricting to a submersion on
  the boundary, so every nonzero class lies in `Σ(M)`;
- fibred cones over faces: let `C` be the open cone over a fibred face, on which `x > 0`, and `p₀`
  a fibration with class `φ₀ ∈ C` and connected fibre `F₀`; `∂M` is a union of tori, `M` being
  fibred (§2.1). Call a closed `1`-form *good* when it vanishes nowhere on `M` and on `∂M`, has its
  class in `C`, and is joined to `p₀* dθ` through such forms. The kernel of a good form is a taut
  foliation transverse to `∂M`, whose relative Euler class `e` is that of the fibres of `p₀`, the
  plane fields being homotopic (SuturedManifoldsAndTautFoliations §6.1). By Thurston's inequality
  `|⟨e, α⟩| ≤ x(α)` (SuturedManifoldsAndTautFoliations §6.3), the function `x + e`, linear on `C̄`,
  is `≥ 0` there; it vanishes at the interior point `φ₀`, where `⟨e, φ₀⟩ = χ(F₀) = −x(φ₀)`, `F₀`
  being a leaf; so `x = −e` on `C̄`. Prove, as this roadmap's own step: for a good `ω` and a
  rational `ψ ∈ C`, let `S` be the connected fibre of a fibration whose class `nψ`, `n > 0`, is
  primitive, put in Roussarie–Thurston general position with respect to `ker ω`
  (SuturedManifoldsAndTautFoliations §6.2): a leaf, or transverse to `ker ω` except at finitely
  many saddle tangencies, with `∂S` transverse to the foliation that `ker ω` induces on `∂M`, or a
  union of its leaves cooriented as `S` (possible since no class of `C` restricts to `0` on a
  boundary torus: those that do form a rational subspace, which the open cone `C` would meet in a
  rational class, fibred and so nonzero on the torus). By the index sum (SuturedManifoldsAndTautFoliations §6.1), `⟨e, nψ⟩` is the number of
  tangencies at which the coorientations of `S` and `ker ω` disagree minus the number at which they
  agree, while `χ(S)` is minus their total (for a leaf, `⟨e, nψ⟩ = ±χ(S)`); as
  `⟨e, nψ⟩ = −x(nψ) = χ(S)`, they all agree. Hence `ω + t η_S`, for `η_S ≥ 0` a closed `1`-form
  dual to `S` supported in a thin collar of `S`, is good for every `t ≥ 0`. For `β ∈ C` and small
  `ε > 0`, `β − εφ₀ ∈ C` is a positive combination of finitely many rational classes `ψᵢ ∈ C`, `C`
  being open and convex, and adding suitable positive multiples of the forms `η_{Sᵢ}` one at a time
  to `ε p₀* dθ` gives a good form in the class `β`.

*Needs:* §2.1, §2.5, §3.2; AlgebraicTopology §8.10, AlgebraicTopology §8.12,
AlgebraicTopology §8.13; DeRhamCohomologyAndDuality §1.2; SuturedManifoldsAndTautFoliations §6.1,
SuturedManifoldsAndTautFoliations §6.2, SuturedManifoldsAndTautFoliations §6.3; Tau Ceti
`TauCeti.FibersOverCircle`; Mathlib `IsManifold`.

**Checks.**
- *A kernel cone that is not convex.* On `T³` the fibred cone is `H¹ ∖ {0}`, containing `φ` and
  `−φ` but not `φ + (−φ) = 0`, so the positive combinations of the route for cones over faces leave
  it; the case `x ≡ 0` is treated separately for this reason.
- *A fixed flow does not do.* Let `h` push a point `x₀` of `Σ₂` once around a loop `γ` with
  `[γ] ≠ 0`, supported near `γ`. It is isotopic to the identity, so its mapping torus is
  `Σ₂ × S¹`, fibred over the circle with class `dθ` in the cone `C = {b > 0}` of §3.1's Check, and
  its suspension flow has closed orbits of classes `[S¹]`, through points off the support, and
  `[S¹] + [γ]`, through `x₀`. The class `ψ = dθ + α` with `α(γ) = −2` lies in `C` and takes the
  values `1` and `−1` on them; every component of a fibre of a fibration with class a positive
  multiple of `ψ` is dual to a positive multiple of `ψ`, and a connected surface transverse to a
  flow meets all its closed orbits with one sign, so no such fibre is isotopic to a surface
  transverse to this flow. The route above moves the foliation `ker ω` with the form, not a flow
  fixed in advance.
- *Openness without rationality.* On `T²`, the form `dx + √2 dy` vanishes nowhere and has irrational
  periods, and Tischler's perturbation `dx + (p/q) dy` gives fibrations of `T²` by closed curves.

### 3.4 The BNS invariant of a `3`-manifold group

Prove Bieri–Neumann–Strebel's Theorem E for orientable irreducible manifolds: for `G = π₁(M)`, the
image of `Σ(M)` in `S(G)` is `Σ¹(G)` (Bieri–Neumann–Strebel, Theorem E, stated for any smooth
compact `3`-manifold with no fake cells, with `Σ(M) = Σ_{G'}(G)` except possibly when
`π₁(M) ≅ ℤ ⊕ ℤ/2`). The exception does not arise here: `π₁(M)` is finite, when `S(G)` is empty, or
infinite, when `M` is aspherical (GeometricTopology §8.1) and so `π₁(M)` is torsion-free, a group
with a finite-dimensional `K(π, 1)` having no element of finite order (Aschenbrenner–Friedl–Wilton,
(C.2)). Route (Bieri–Neumann–Strebel, pp. 468–469):
- `Σ(M) ⊆ Σ¹(G)`: for `ω` representing `χ ∈ Σ(M)`, lift `ω` to the covering `X` of §1.9, where it is
  `df` for a map `f : X → ℝ` compatible with `χ`, its periods vanishing on `π₁(X) = [G, G]`
  (DeRhamCohomologyAndDuality §1.2), and choose a vector field `ξ` on `M` tangent to `∂M` with
  `ω(ξ) = 1`. Its flow is complete, and its lift identifies `X` with `ℝ × f⁻¹(0)`, carrying
  `f⁻¹([0, ∞))` to `[0, ∞) × f⁻¹(0)`; so the inclusion of `X(χ)` is a homotopy equivalence, and by
  §1.9, applied to a triangulation of `M` (GeometricTopology §11.2), `[χ] ∈ Σ¹(G)`. The same for
  `−ω` gives `±χ ∈ Σ¹(G)`;
- at rational points, `Σ¹(G) ⊆ Σ(M)`: a rational `χ ∈ Σ¹(G)` is fibred by §2.3, so lies in `Σ(M)`
  by §3.3;
- at irrational points: by §3.3, `Σ(M)` is the union of the fibred cones, so its complement in
  `S(G)` is the union of the images of the other Thurston cones, a closed set in which rational
  points are dense. `Σ¹(G) ∖ Σ(M)` is open in this complement (§1.3) and has no rational point, so
  it is empty.

Deduce, for these `M`: `Σ¹(G)` is the image of the union of the fibred cones (Bieri–Neumann–Strebel,
Theorem E, with Thurston's Theorem 5; Dunfield, *Alexander and Thurston norms of fibered
3-manifolds*, Theorem 1.6), so `Σ¹(G) = −Σ¹(G)`, and `Σ¹(G)` is a disjoint union of finitely many
open convex rational polyhedra (Bieri–Neumann–Strebel, Corollary F): the open cones over the
finitely many fibred faces of the polyhedron `B_x`, or, when `x ≡ 0`, the components of `S(G)` given
by §2.5. A discrete character in `Σ¹(G)` is fibred (§2.3,
`fibersOverCircle_of_realCharacter_mem_sigmaOne`). `Suggested.lean` states the symmetry as
`inv_mem_sigmaOne_fundamentalGroup`.

*Needs:* §1.3, §1.9, §2.1, §2.3, §3.3; GeometricTopology §8.1, GeometricTopology §11.2;
DeRhamCohomologyAndDuality §1.2.

**Checks.**
- *Baumslag–Solitar.* `BS(1, 2)` has asymmetric `Σ¹` (§1.2), so it is the fundamental group of no
  compact orientable irreducible `3`-manifold.
- *Pants times circle.* For `P × S¹`, `P` a pair of pants, `π₁ = F₂ × ℤ`, and `Σ¹` is the set of
  characters nonzero on the circle (§1.6); these are exactly the fibred classes, with fibres
  covering `P`, while the classes killing the circle are represented by vertical tori and annuli,
  where `x` vanishes, and are not fibred.
- *Knots.* For a knot exterior, `S(G)` is two points and `Σ¹` is both of them when the knot is
  fibred and empty otherwise: the trefoil and figure-eight have both, `5₂` neither.
- *Non-toral boundary.* For a genus-two handlebody `Σ¹(F₂) = ∅`, and `Σ(M) = ∅` since the handlebody
  does not fibre (§2.3).

### Dependencies

Layers 1 and 2; GeometricTopology §§8.1, 11.2; GeometricTopologyPartII §11.1;
SuturedManifoldsAndTautFoliations §§6.1, 6.2, 6.3, 7.2; AlgebraicTopology §§8.10, 8.12, 8.13;
DeRhamCohomologyAndDuality §1.2.

## Layer 4: RFRS groups and homology

### 4.1 Positive Betti numbers and detection

For a rational tower `(Gᵢ)` of a group `G` (Conventions), prove: `G/Gᵢ` is solvable of derived
length at most `i`; `Gᵢ/Gᵢ₊₁` is abelian and a quotient of `H₁(Gᵢ; ℤ)/torsion`. For an RFRS
sequence, if `G` is finitely generated and nontrivial then `b₁(G) > 0` (if `b₁(G) = 0` then
`G_r^{(1)} = G`, so every `Gᵢ = G`, contradicting `⋂ Gᵢ = 1`), so `G` maps onto `ℤ`
(`IsRFRS.exists_surjective_int`). Prove the detection property in relative form: for a rational
tower and a nontrivial subgroup `Γ ≤ Gₖ` with `⋂ᵢ (Γ ∩ Gᵢ) = 1`, there is `ℓ ≥ 0` with `Γ ≤ G_{k+ℓ}`
and `H₁(Γ; ℤ) → H₁(G_{k+ℓ}; ℤ)/torsion` nonzero (take the largest `j` with `Γ ≤ Gⱼ`; then
`Γ ⊄ Gⱼ₊₁ ⊇ (Gⱼ)_r^{(1)}`); the least such `ℓ` is the *invisibility* of `Γ` (Friedl–Kitayama, §5.1).
In particular, for an RFRS sequence, an element `g ≠ 1` of `Gₖ` has infinite order in `H₁(Gⱼ; ℤ)`
for the `j` with `g ∈ Gⱼ ∖ Gⱼ₊₁`. Prove that the regular covers `Mᵢ → M` of a space `M` with
`π₁(M) = G` corresponding to a rational tower form a tower of abelian covers, and that the preimage
of a rational tower under a homomorphism is a rational tower.

*Needs:* RightAngledArtinGroupsAndSpecialCubeComplexes §8.1; Mathlib `Group.Abelianization`,
`derivedSeries`.

**Checks.**
- *Finite generation.* `ℤ[1/3]` is RFRS, with the sequence `2^i ℤ[1/3]` (it is torsion-free abelian,
  so its rational derived subgroup is trivial), and `dim_ℚ H₁(ℤ[1/3]; ℚ) = 1`, but it has no nonzero
  homomorphism to `ℤ`: the conclusion needs finite generation.
- *`ℤ`.* The sequence `2^i ℤ` is RFRS, and each `g ≠ 0` leaves it at the `2`-adic valuation of `g`.
- *Relative hypothesis.* For the tower `Gᵢ = G` the intersection condition fails for every
  nontrivial `Γ`, and no detection is possible.

### 4.2 Virtual retractions and growth of Betti numbers

Prove: an RFRS group virtually retracts onto each of its cyclic subgroups
(Aschenbrenner–Friedl–Wilton, (G.18)), that is, has property (VRC) of
ResidualFinitenessAndSubgroupSeparability §6.2; and an infinite torsion-free group that virtually
retracts onto every cyclic subgroup and is not virtually abelian has finite-index subgroups of
arbitrarily large first Betti number (Aschenbrenner–Friedl–Wilton, (G.19), after Long–Reid,
*Subgroup separability and virtual retractions of groups*, Topology 47 (2008), Theorem 2.14). Route
for the second: a transfer argument; given a finite-index `K` with `b₁(K) = b`, pick `g ∈ K` whose
image in `H₁(K; ℚ)` is zero (any `g ≠ 1` in `[K, K]`, which is nontrivial as `K` is not abelian),
retract a finite-index subgroup of `K` onto `⟨g⟩` and count dimensions. Deduce: a virtually RFRS
group that is not virtually abelian has virtually infinite first Betti number.

*Needs:* §4.1; ResidualFinitenessAndSubgroupSeparability §6.2.

**Checks.**
- *`ℤ²`.* RFRS and virtually abelian; every finite-index subgroup has `b₁ = 2`, so the conclusion
  fails without the hypothesis.

### 4.3 Finite covers of irreducible manifolds

Prove: for `M` compact connected orientable irreducible with toral boundary and infinite `π₁(M)`,
every connected finite cover of `M` is irreducible with toral boundary
(GeometrizationAndItsConsequences §4.1), `M` is aspherical (GeometricTopology §8.1;
Aschenbrenner–Friedl–Wilton, (C.1)), and so `π₁(M)` is torsion-free, a group with a
finite-dimensional `K(π, 1)` having no element of finite order (Aschenbrenner–Friedl–Wilton,
(C.2)). Deduce: if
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
taut surfaces, complete lw-taut faces `C_f`, canonical surfaces, branched surfaces `B^f ⊆ N^f`,
`B_f ⊆ N_f` and guts are those of SuturedManifoldsAndTautFoliations Layer 8 (after Agol, §4, and
Tollefson–Wang, *Taut normal surfaces*).

### 5.1 Perturbing a class in a finite cover

Prove the inductive step of Agol's construction (Agol, *Criteria for virtual fibering*, proof of
Theorem 5.1): given a finite cover `q : M' → M`, a class `f ∈ H¹(M; ℤ)` whose canonical lw-taut
surface `F` lies in the interior of a complete lw-taut face `C_f`, there is `f' ∈ H¹(M'; ℤ)` such
that: the ray of `f'` is arbitrarily close to that of `q*f`; `C_{q*f}` is a facet of `C_{f'}`; `f'`
lies in a maximal face of `B_x(M')`, with `q*f` subordinate to `f'`; and some lw-taut representative
of a multiple of `f'` lies in the interior of the maximal face `C_{f'}`. Route: the complete lw-taut
faces of `M'` containing `C_{q*f}` are finitely many faces of the projective solution space
(SuturedManifoldsAndTautFoliations §8.1), the classes of `[C_g]` lie in the cone over one face of
`B_x` (SuturedManifoldsAndTautFoliations §8.2), and integral classes in the interior of a maximal
one having `C_{q*f}` as a facet, close to `q*f`, have these properties; subordination by §3.1. The
base case is the step with `q = id`: every nonzero `f ∈ H¹(M; ℤ)` is subordinate to a class `f₀` on
`M` with these properties and with `C_f` a facet of `C_{f₀}`.

*Needs:* §3.1; SuturedManifoldsAndTautFoliations §8.1, SuturedManifoldsAndTautFoliations §8.2,
SuturedManifoldsAndTautFoliations §8.3.

### 5.2 The descent lemma

Let `(Gᵢ)` be a rational tower of `π₁(M)` (Conventions), `Mᵢ` the corresponding covers, and
`f₀ ∈ H¹(M; ℤ)` as in §5.1. Suppose that for every component `Q` of `Guts(B_{f₀})` with `π₁(Q) ≠ 1`,
`⋂ᵢ (π₁(Q) ∩ Gᵢ) = 1` (after Friedl–Kitayama, Lemma 5.4, which states this form for their
complexity). Let `fᵢ₊₁` be produced from `fᵢ` by §5.1 for `Mᵢ₊₁ → Mᵢ`. Prove that `fᵢ` is fibred for
all large `i`. Route (Agol, proof of Theorem 5.1):
- by Agol's Lemma 4.1 (SuturedManifoldsAndTautFoliations §8.4) `H¹(Mᵢ) → H¹(Guts(B_{fᵢ}))` is zero,
  so with `(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁` every component of `Guts(B_{fᵢ})`, and so of
  `Guts(B^{fᵢ}) ⊆ Guts(B_{fᵢ})`, lifts homeomorphically to `Mᵢ₊₁`;
- the guts of later stages lie over those of `f₀`: `C_{q*fᵢ}` is a facet of `C_{fᵢ₊₁}`, so
  `B^{q*fᵢ} ⊆ B^{fᵢ₊₁}` and `Guts(B^{fᵢ₊₁}) ⊆ q⁻¹ Guts(B^{fᵢ})` (SuturedManifoldsAndTautFoliations
  §8.4); by the previous step and induction, each component `Q'` of a later guts maps
  homeomorphically into a component `Q` of `Guts(B_{f₀})`, with `π₁(Q') ≤ g π₁(Q) g⁻¹`, so the
  hypothesis transfers to `Q'`, each `Gⱼ` being normal;
- a component `Q` with `π₁(Q) ≠ 1` injects on `π₁` (Oertel, SuturedManifoldsAndTautFoliations §8.3),
  and by the hypothesis and §4.1 (relative form) there is `j` with `π₁(Q) ≤ Gⱼ` and some `g ∈ π₁(Q)`
  of infinite order in `H₁(Mⱼ)`;
- the preimage of the canonical lw-taut surface of `fᵢ` in `Mⱼ` is lw-taut (Tollefson,
  SuturedManifoldsAndTautFoliations §8.2) and `B^{q*fᵢ} ⊆ B^{fⱼ}`; Agol's Corollary 4.2 for `fⱼ`
  forbids `Q` from remaining a component of `Guts(B^{fⱼ})`, so a new normal disc type of `C_{fⱼ}`
  cuts every lift of `Q` and the complexity `c` of SuturedManifoldsAndTautFoliations §8.4 drops
  strictly on every lift (the cover is regular);
- the complexity takes values in `ℕ` and does not increase, so it stabilizes; once it is stable,
  every component of the guts is simply connected, hence a taut sutured ball
  (SuturedManifoldsAndTautFoliations §2.1), so `Guts(B_{fᵢ})` is a product and `fᵢ` is fibred by
  Agol's Lemma 4.3 (SuturedManifoldsAndTautFoliations §8.4).

*Needs:* §4.1, §5.1; SuturedManifoldsAndTautFoliations §2.1, SuturedManifoldsAndTautFoliations §8.2,
SuturedManifoldsAndTautFoliations §8.3, SuturedManifoldsAndTautFoliations §8.4.

### 5.3 Agol's theorem

Prove: let `M` be compact, connected, orientable and irreducible with toral boundary, and suppose
`π₁(M)` is virtually RFRS. For every nonzero `φ ∈ H¹(M; ℚ)` there is a finite cover `q : M̃ → M`
such that `q*φ` is subordinate to a fibred class of `M̃`, that is, lies in the closure of a fibred
cone; in particular it is a limit of fibred classes (Agol, *Criteria for virtual fibering*, Theorem
5.1; Friedl–Kitayama, Theorems 1.1 and 5.1). If `π₁(M)` is RFRS, the cover can be taken among the
covers `Mᵢ` of any RFRS sequence (Agol, proof of Theorem 5.1; Aschenbrenner–Friedl–Wilton, (G.20)).
Route: pass to the RFRS finite-index subgroup (§3.1 transports subordination, §4.3 irreducibility);
apply §5.1 to a multiple of `φ` and §5.2 to an RFRS sequence, whose terms meet every subgroup in a
sequence with trivial intersection; `qᵢ*φ` is subordinate to `fᵢ` at every stage (§3.1,
transitivity), hence to the fibred `fᵢ`.

Agol states the theorem for `M` with `χ(M) = 0`. For compact orientable irreducible `M` this is
equivalent to toral boundary, `B³` aside: a boundary sphere bounds a ball, making `M = B³` with
`χ = 1`, and otherwise `χ(M) = χ(∂M)/2 = Σ (1 − gⱼ)` over boundary components of genus `gⱼ ≥ 1`.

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
`Suggested.lean` states this as `isVirtuallyFibered_of_isVirtuallyRFRS`, toral boundary meaning
there that every component of `∂M` is homeomorphic to `S¹ × S¹`. Deduce, through
RightAngledArtinGroupsAndSpecialCubeComplexes §8.3: such `M` with infinite `π₁(M)` isomorphic to a
subgroup of a right-angled Artin or Coxeter group on a finite graph is virtually fibred (Agol,
Theorem 1.1, with infinite `π₁` added; Aschenbrenner–Friedl–Wilton state the corollary for
aspherical `M`, (G.20), equivalent here); and so is such `M` with `π₁(M)` infinite and virtually
compact special, or finitely generated and virtually special (with the stand-ins
`IsVirtuallyConvexInRAAG` and `IsVirtuallyRAAGSubgroup` of
RightAngledArtinGroupsAndSpecialCubeComplexes).

*Needs:* §4.3, §5.3; RightAngledArtinGroupsAndSpecialCubeComplexes §8.3; Tau Ceti
`TauCeti.IsVirtuallyFibered`, `TauCeti.FibersOverCircle`, `TauCeti.IsFiniteCover`.

**Checks.**
- *Infinite fundamental group is needed.* `S³` and `ℝP³` are irreducible with `χ = 0` and `π₁`
  trivial or `ℤ/2`, a subgroup of a right-angled Coxeter group; they are not virtually fibred
  (GeometricTopology §7.4), so Agol's Theorem 1.1 needs the hypothesis that `π₁` is infinite.
- *`S¹ × D²`.* `π₁ = ℤ` is RFRS, and the manifold fibres with disc fibre.

### Dependencies

Layers 3 and 4; SuturedManifoldsAndTautFoliations Layer 8 and
SuturedManifoldsAndTautFoliations §2.1; RightAngledArtinGroupsAndSpecialCubeComplexes §§8.1, 8.3.

## Layer 6: many fibred faces and virtual depth one

### 6.1 Finite covers with many fibred faces

Prove the facts on cusps used below, for a torsion-free discrete group `Γ` of orientation-preserving
isometries of `ℍ³` with `Γ\ℍ³` of finite volume (GeometricTopology §7.3, §7.3.1):
- a parabolic isometry has exactly one fixed point on the sphere at infinity (a nonidentity element
  of `PSL₂(ℂ)` with trace `±2`, conjugate to `z ↦ z + 1`);
- the stabilizer `Γ_p` of a parabolic fixed point `p` consists of parabolic elements and the
  identity, since a loxodromic element fixing `p` together with a parabolic one fixing `p` would
  generate a non-discrete group (conjugating the parabolic by powers of the loxodromic shrinks its
  translation to `0`);
- each cusp of `Γ\ℍ³` is `Γ_p \ (horoball at p)` for one `Γ`-orbit of parabolic fixed points, its
  peripheral subgroup is `Γ_p`, a rank-two lattice (GeometricTopology §7.3.1), and distinct cusps
  come from distinct orbits, so their peripheral subgroups are not conjugate in `Γ`.

Prove: let `M` be compact orientable with toral boundary, with interior a finite-volume hyperbolic
manifold, and `π₁(M)` virtually RFRS. For every `k` there is a finite cover whose Thurston unit ball
has at least `k` fibred faces no two of which are equal or opposite. Route
(Aschenbrenner–Friedl–Wilton, Propositions 8.12 and 8.14, after Agol, Theorem 7.2):
- `π₁(M)` is not virtually abelian (a finite-index abelian subgroup would be `ℤ`, `ℤ²` or `ℤ³`, and
  no finite cover with such `π₁` has hyperbolic interior of finite volume, GeometricTopology §7.3),
  so §4.2 gives a finite cover `N` with `b₁(N) ≥ k`;
- `x` is a norm on `H¹(N; ℝ)`: by GeometricTopologyPartII §11.1 it suffices that `N` contains no
  essential sphere, disc, torus or annulus of nonzero class in `H₂(N, ∂N)`. `N` has finite-volume
  hyperbolic interior, so it is irreducible and atoroidal (GeometricTopology §7.3), which disposes
  of spheres and tori (a boundary-parallel torus has class zero), and its boundary tori are
  `π₁`-injective, which disposes of discs. For an essential annulus `A`, its core `c` is parabolic
  and lies, up to conjugacy, in the peripheral subgroups of the tori containing the two components
  of `∂A`; by the facts above both components lie on one torus `T`, with peripheral subgroup
  `P = Γ_p`. An arc of `A` across it, closed up in `T`, gives `g` with `g c g⁻¹ ∈ P` for `c ∈ P`, so
  `g` fixes `p` and `g ∈ P`. Since `N` is aspherical (GeometricTopology §8.1) and `π₁(T)` injects,
  `π₂(N, T) = 0` and `A` is homotopic rel `∂A` into `T`, so its class in `H₂(N, ∂N)` is zero. The
  unit ball of `x` is a centrally symmetric polytope of dimension at least `k`, with at least `k`
  pairwise non-opposite facets;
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
  section replaces it in the hyperbolic case.
- *Discreteness is needed.* In the non-discrete group generated by `z ↦ 2z` and `z ↦ z + 1`, the
  stabilizer of `∞` contains a loxodromic element.

*Needs:* §2.4, §3.1, §4.2, §5.3; GeometricTopology §7.3, GeometricTopology §7.3.1,
GeometricTopology §8.1; GeometricTopologyPartII §11.1; Mathlib `Matrix.SpecialLinearGroup`.

### 6.2 Virtual depth one

Prove Agol's theorem: a connected taut sutured manifold `(M, γ)` with `R(γ) ≠ ∅` and `π₁(M)` RFRS
has a finite cover `(M̃, γ̃)` carrying a taut transversely oriented foliation of depth at most one
(Agol, *Criteria for virtual fibering*, Theorem 6.1, whose proof uses `R(γ) ≠ ∅`). When `R(γ) = ∅`,
`M` is irreducible with toral boundary `T(γ)`, and if `π₁(M)` is infinite §5.4 gives a finite cover
that fibres over the circle, whose fibres form a taut foliation of depth zero transverse to `∂M`.
Route (Agol, proof of Theorem 6.1):
- double `M` along `R(γ)` to `DM_γ`, with toral boundary from `T(γ)` and the doubled annuli of
  `A(γ)`, and an involution exchanging the copies. `DM_γ` is irreducible: the innermost-disc
  argument for gluing along incompressible surfaces
  (CharacteristicSubmanifoldsOfThreeManifolds §3.1) applies verbatim to gluing along the
  incompressible subsurface `R(γ)` of `∂M`, and this extension is proved here;
- choose a triangulation in which `R₊ ∪ R₋` is, up to isotopy, the only lw-taut surface of its class
  (Agol's stellar subdivision), and let `F = R₊ ∪ R₋`, oriented to be homologous; then
  `B_F = B^F = F` and `Guts(B^F) = DM_γ ∖∖ F`, each component of which is a copy of `M`;
- pull back an RFRS sequence of `π₁(M)` along the retraction `r : DM_γ → M`, a rational tower of
  `π₁(DM_γ)` (§4.1); let `f₀` be given by the base case of §5.1 for `[F]`, so that `C_F` is a facet
  of `C_{f₀}`. `B_{f₀}` carries a surface isotopic to `F`, since `F` is carried by `C_{f₀}`
  (SuturedManifoldsAndTautFoliations §8.3), so each component of `Guts(B_{f₀})` lies in the
  complement of an isotopic copy of `F`, hence in one copy of `M`, and the hypothesis of §5.2 holds
  since `r` is injective on each copy;
- §5.2 gives a cover `N` and a fibred class `f` perturbing the pullback of `[F]`; each component of
  `N ∖∖ p⁻¹(F)` covers `M`, and the spiralling construction (Agol, Theorem 3.7;
  SuturedManifoldsAndTautFoliations §2.3, §2.4 and §4.4) gives the foliation.

Deduce Agol's Theorem 6.2: a taut sutured compression body has a finite cover with a taut foliation
of depth at most one. Its fundamental group, a free product of surface groups and a free group, is
virtually RFRS (RightAngledArtinGroupsAndSpecialCubeComplexes §§8.1, 8.3, the free product of
finite-index RFRS subgroups giving one of finite index by the Kurosh theorem), and the finite cover
with RFRS fundamental group is taut (§6.3), so Theorem 6.1 applies to it.

*Needs:* §4.1, §5.1, §5.2, §5.4, §6.3; CharacteristicSubmanifoldsOfThreeManifolds §3.1;
SuturedManifoldsAndTautFoliations §2.3, SuturedManifoldsAndTautFoliations §2.4,
SuturedManifoldsAndTautFoliations §4.4, SuturedManifoldsAndTautFoliations §8.3,
SuturedManifoldsAndTautFoliations §8.4;
RightAngledArtinGroupsAndSpecialCubeComplexes §8.1,
RightAngledArtinGroupsAndSpecialCubeComplexes §8.3; FreeGroupsAndLimitGroups §4.11.

**Checks.**
- *Not every taut sutured manifold has depth one.* Brittenham's taut sutured genus-two handlebodies
  admit no depth-one taut oriented foliation (Agol, Remark after Theorem 6.2), so the cover in
  Theorem 6.2 is needed.
- *Products.* A product sutured manifold carries the product foliation, of depth zero; this is why
  the conclusion says depth at most one.
- *Empty `R(γ)`.* `S³` with no sutures is irreducible with trivial, hence RFRS, fundamental group,
  and carries no taut foliation (Novikov), so the case `R(γ) = ∅` needs `π₁` infinite.

### 6.3 Finite covers of taut sutured manifolds

Prove: every connected finite cover `(M̃, γ̃)` of a taut sutured manifold `(M, γ)`, with `γ̃` the
preimage of `γ`, is taut (Friedl–Kitayama, Proposition 3.3(1)). The statement belongs to
SuturedManifoldsAndTautFoliations Layer 7, beside its §7.2 on covers of manifolds with empty or
toral boundary. Route (Friedl–Kitayama, proof of Proposition 3.3(1)):
- `M̃` is irreducible: `π₂(M) = 0` by the sphere theorem, `M` being irreducible
  (GeometricTopology §8.1), so `π₂(M̃) = 0`, and a compact orientable `3`-manifold with `π₂ = 0` is
  irreducible by the Poincaré conjecture (GeometricTopology §8.6);
- `R(γ̃)` is incompressible, as `R(γ)` is (SuturedManifoldsAndTautFoliations §2.1), and minimizes
  `χ₋` in its class of `H₂(M̃, γ̃)`. When `R(γ)` is one-sided, `[R(γ)] = 0` in `H₂(M, γ)`, so
  `χ₋(R(γ)) = 0 = χ₋(R(γ̃))`. Otherwise, when `R(γ) ≠ ∅`, `R(γ̃)` is a union of compact leaves of
  the lift to `M̃` (SuturedManifoldsAndTautFoliations §4.2) of a taut foliation of `(M, γ)`
  (SuturedManifoldsAndTautFoliations §5.2), and compact leaves of a taut foliation minimize the
  norm (Thurston, Corollary 2): SuturedManifoldsAndTautFoliations §6.3 proves this for toral
  boundary, and the general case is proved here by the same index count.

*Needs:* GeometricTopology §8.1, GeometricTopology §8.6; SuturedManifoldsAndTautFoliations §2.1,
SuturedManifoldsAndTautFoliations §4.2, SuturedManifoldsAndTautFoliations §5.2,
SuturedManifoldsAndTautFoliations §6.3.

### Dependencies

Layer 5; GeometricTopology §§7.1, 7.3, 7.3.1, 8.1, 8.6; GeometricTopologyPartII §11.1;
CharacteristicSubmanifoldsOfThreeManifolds §3.1; SuturedManifoldsAndTautFoliations §§2.1, 2.3, 2.4,
4.2, 4.4, 5.2, 6.3, 8.3, 8.4; RightAngledArtinGroupsAndSpecialCubeComplexes §§8.1, 8.3;
FreeGroupsAndLimitGroups §4.11.

## Downstream consumers

- **VirtualPropertiesOfThreeManifoldGroups** proves that closed hyperbolic `3`-manifolds, and
  compact ones with toral boundary and finite-volume hyperbolic interior, are virtually fibred (Agol
  2013, Theorem 9.2, discharging `TauCeti.VirtualFiberingConjecture`), from their virtual compact
  specialness and §5.4 in exactly its hypotheses: compact, connected, orientable, irreducible, toral
  boundary, `π₁` infinite and virtually RFRS. It may use §6.1 for the abundance of fibrations
  and §3.4 for `Σ¹`.
- **GeometricTopology** §7.4 states `TauCeti.VirtualFiberingConjecture`; its proof is assembled in
  VirtualPropertiesOfThreeManifoldGroups from §5.4.
- **TamenessAndTheCoveringTheorem** uses products detected by fundamental groups (§2.2), for the
  product regions of end-manifolds, and Stallings' fibration theorem (§2.3), for its definition of
  virtual fibre subgroups.

## Scope and ownership

This roadmap owns: the invariant `Σ¹` of finitely generated groups, its independence of generators,
openness, the ascending HNN characterizations, the Bieri–Neumann–Strebel theorem, the product,
centre, free product, quotient and finite-index formulas, Brown's theorem for one-relator groups,
the computation for right-angled Artin groups and the abelian-cover characterization (Layer 1);
fibrations of `3`-manifolds over the circle and their classes, dual incompressible surfaces, the
product theorem detected by `π₁`, Stallings' fibration theorem in its one-sided form, fibred classes
under covers, and the polycyclic case (Layer 2); Thurston cones and subordination, the fibred cone
theorem in all cases, Tischler's theorem, Thurston's description of real fibred classes, and `Σ¹` of
orientable irreducible `3`-manifold groups with its polyhedrality (Layer 3); the homological
consequences of RFRS, growth of Betti numbers and irreducibility of finite covers in the form used
(Layer 4); Agol's virtual fibering theorem and its corollaries (Layer 5); many fibred faces in the
hyperbolic case, virtual depth one, and the tautness of finite covers of taut sutured manifolds
(Layer 6).

Stated elsewhere and used here, not restated:

- RFRS, its closure properties and cofinal criterion, Agol's Theorem 2.2 and Corollary 2.3, and
  virtual RFRS of virtually (compact) special groups: RightAngledArtinGroupsAndSpecialCubeComplexes
  Layer 8;
- the Thurston norm on `H₂(M, ∂M; ℝ)`, polyhedrality, and Thurston's fibred face theorem for fibres
  of negative Euler characteristic: GeometricTopologyPartII §11.1;
- taut surfaces, sutured manifolds and decompositions, the spiralling construction, the cover
  formula, lifts of taut foliations, Gabai's taut foliations of sutured manifolds, relative Euler
  classes, Roussarie–Thurston general position and Thurston's inequality for toral boundary,
  normal and branched surfaces, least-weight taut surfaces, guts and Agol's Lemmas 4.1, 4.3 and
  Corollary 4.2 (Agol 2008, §§3–4): SuturedManifoldsAndTautFoliations;
- bundles over the circle as mapping tori of their monodromy, and the exact sequence of the
  fundamental groups of a bundle with path-connected fibre:
  SurfaceBundlesAndMappingClassGroupsOfSpheres §§5.3, 5.4;
- the `I`-bundle theorem for closed surfaces and gluing along incompressible boundary components:
  CharacteristicSubmanifoldsOfThreeManifolds;
- irreducibility of finite covers of manifolds with toral boundary:
  GeometrizationAndItsConsequences §4.1;
- the carriers `TauCeti.FibersOverCircle`, `TauCeti.IsVirtuallyFibered`,
  `TauCeti.VirtualFiberingConjecture`, finite-volume hyperbolic manifolds, the sphere theorem and
  the Poincaré conjecture: GeometricTopology §§7.1, 7.3, 7.4, 8.1, 8.6.

Left to other roadmaps: the virtual fibering of hyperbolic `3`-manifolds, and the virtual compact
specialness of their fundamental groups on which it rests (VirtualPropertiesOfThreeManifoldGroups
and the cubulation roadmaps it consumes); separability of fibre subgroups
(ResidualFinitenessAndSubgroupSeparability).

Not treated here: Kielak's `L²` criterion for virtual algebraic fibring and the Friedl–Kitayama
proof through Gabai's sutured complexity as a second proof; Sikorav's characterization of `Σ¹`
through Novikov homology; the higher invariants `Σⁿ` and `Σⁿ(G; ℤ)`; Brown's `ℝ`-tree
characterization of `Σ¹`; Bieri–Neumann–Strebel's Theorem E and Corollary F for non-orientable or
reducible compact `3`-manifolds; many fibred faces in finite covers of irreducible manifolds with
toral boundary that are not graph manifolds but not hyperbolic (Aschenbrenner–Friedl–Wilton,
Propositions 8.12, 8.14 and 8.15, which need the largeness theorem of Cooper–Long–Reid and the JSJ
decomposition); reflection orbifolds that are not right-angled and arithmetic groups (Agol's Theorem
5.2, which needs Coxeter groups beyond the right-angled case); virtual fibering of graph manifolds
(Liu, Przytycki–Wise); the Alexander norm and twisted Alexander polynomials; Fried's suspension
flows and the Teichmüller polynomial.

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
- §4.2: lifts of taut foliations to finite covers are taut.
- §4.4: depth, spiralling and depth-one foliations.
- §5.2: taut foliations of finite depth on taut sutured manifolds, tangent to `R(γ)`.
- §§6.1–6.3: for toral boundary, the relative Euler class of a foliation transverse to `∂M`, its
  index sum on a surface in general position and its invariance under homotopy of plane fields;
  Roussarie–Thurston general position; Thurston's inequality `|⟨e, α⟩| ≤ x(α)` and the tautness of
  compact leaves.
- §7.2: `x(q^! z) = d · x(z)` for covers of degree `d`, and lifting of taut surfaces.
- §8.1–§8.4: normal coordinates, `P_T`, lw-taut surfaces and Tollefson's lifting, complete lw-taut
  faces `C_f`, branched surfaces `B^f`, `B_f`, Oertel's `π₁`-injectivity, guts and their complexity,
  Agol's Lemma 4.1, Corollary 4.2, Lemma 4.3, and the behaviour of `B^f` under covers.

### From TauCetiRoadmap.GeometricTopologyPartII

- §11.1: the Thurston norm on `H₂(M, ∂M; ℝ)` and `H¹(M; ℝ)` for compact oriented `M`, its polyhedral
  unit ball, the criterion for it to be a norm (no essential sphere, disc, torus or annulus of
  nonzero class), and Thurston's fibred face theorem when no fibre is a sphere, disc, annulus or
  torus.

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

- §2.3: the `I`-bundle theorem, used for closed surfaces. §3.1: gluing along incompressible boundary
  components preserves irreducibility, through the innermost-disc argument extended here to
  incompressible subsurfaces in §6.2.

### From TauCetiRoadmap.GeometrizationAndItsConsequences

- §4.1: finite covers of compact orientable irreducible `3`-manifolds with toral boundary are
  irreducible.

### From TauCetiRoadmap.GeometricTopology

- §7.3: finite-volume hyperbolic `3`-manifolds, their thick–thin decomposition into a compact core
  and cusps, irreducibility, atoroidality and torsion-free fundamental group. §7.3.1: horoball
  stabilizers of cusps are rank-two lattices. §7.4: the carriers of fibring and virtual fibring,
  incompressibility of closed fibres with infinite `π₁`, and manifolds with finite `π₁` not
  virtually fibred. §8.1: the sphere theorem and asphericity of irreducible orientable manifolds
  with infinite `π₁`. §8.3: incompressible surfaces and Haken manifolds. §8.6: the Poincaré
  conjecture. §11.2: triangulations and smoothing of `3`-manifolds.

### From TauCetiRoadmap.AlgebraicTopology

- §5.8: covering spaces corresponding to subgroups, through Tau Ceti's covering-space
  classification. §§8.10, 8.12: representability of `H¹(N; ℤ)` by maps to the circle. §8.13: smooth
  and transverse circle-valued representatives on compact boundaryless manifolds.

### From TauCetiRoadmap.DifferentialGeometry

- Layer 3: flows of vector fields. Layer 8: the de Rham theorem.

### From TauCetiRoadmap.DeRhamCohomologyAndDuality

- §1.2: integration of closed `1`-forms along continuous paths and primitives on covering spaces.

### From TauCetiRoadmap.SmoothBundlesConnections

- §B1.5: Ehresmann's fibration theorem for boundaryless manifolds, whose boundary form for maps to
  the circle is proved in §2.1.

### From TauCetiRoadmap.SurfaceBundlesAndMappingClassGroupsOfSpheres

- §5.3: a fibre bundle over the circle is isomorphic over the circle to the mapping torus of a
  representative of its monodromy.
- §5.4: for a bundle with path-connected fibre over a base with `π₂ = 0`, the exact sequence
  `1 → π₁(fibre) → π₁(total space) → π₁(base) → 1`.

### From TauCetiRoadmap.GraphsOfSpaces

- §5.1, §6.2: graphs of spaces, injectivity of vertex and edge groups, and gluing along collared
  boundary pieces, for the graph of groups of a surface in a `3`-manifold.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §4.5: one-edge graphs of groups as Mathlib's amalgams and HNN extensions. §4.7: the Bass–Serre
  tree. §4.10: induced splittings of subgroups. §4.11: the Kurosh subgroup theorem.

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
- D. D. Long and A. W. Reid, *Subgroup separability and virtual retractions of groups*, Topology 47
  (2008).
- J. Stallings, *On fibering certain 3-manifolds*, in *Topology of 3-manifolds and related topics*,
  Prentice-Hall (1962), 95–100.
- R. Strebel, *Notes on the Sigma invariants, Part 1*, arXiv:1204.0214.
- W. P. Thurston, *A norm for the homology of 3-manifolds*, Mem. Amer. Math. Soc. 59 (1986), no.
  339.
- D. Tischler, *On fibering certain foliated manifolds over S¹*, Topology 9 (1970), 153–154.
- J. L. Tollefson and N. Wang, *Taut normal surfaces*, Topology 35 (1996), 55–75.
