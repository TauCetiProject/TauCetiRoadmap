# Roadmap: Birman–Hilden theory

**Summary.** This roadmap builds the theory relating the mapping class group of a surface to that
of a surface it branched-covers. For a finite branched cover `p : S → X` of surfaces, with the
branch points marked in `X` and their preimages unmarked in `S`, a homeomorphism of `S` is
*fibre preserving* (or *symmetric*) when it carries fibres of `p` to fibres. The symmetric mapping
class group `SMod(S)` is the subgroup of `Mod(S)` of classes with a fibre-preserving
representative, the liftable mapping class group `LMod(X)` the subgroup of `Mod(X)` of classes
with a representative that lifts, and lifting gives a surjection `Φ : LMod(X) → SMod(S)/D`, `D`
the group of deck transformations. The cover has the *Birman–Hilden property* when `Φ` is
injective, equivalently when two isotopic fibre-preserving homeomorphisms are isotopic through
fibre-preserving homeomorphisms, equivalently when `SMod(S)/D ≅ LMod(X)`.

The headline theorems are as follows.

- *Winarski's theorem.* A finite branched cover `p : S → X` of surfaces (closed surfaces minus
  finitely many punctures) with `χ(S) < 0` that is *fully ramified*, no branch point having an
  unramified preimage, has the Birman–Hilden property. Regular covers are fully ramified, so this
  contains the theorem of MacLachlan and Harvey (every finite regular branched cover with
  `χ(S) < 0`) and that of Birman and Hilden (regular covers that are unbranched or solvable), and
  unbranched covers are fully ramified, so it contains the unbranched theorem of Aramayona,
  Leininger and Souto. The hypothesis `χ(S) < 0` is needed (the hyperelliptic cover of the torus
  fails), and full ramification cannot simply be dropped: the Birman–Hilden property forces the
  weak curve lifting property, which a simple cover of degree at least three with at least two
  branch points violates when `χ(S) < 0` and the base minus the branch points is not a
  thrice-punctured sphere.
- *The hyperelliptic case.* For the cover `S_g → S_{0,2g+2}` of a hyperelliptic involution `ι`,
  `g ≥ 2`, every homeomorphism of the sphere preserving the `2g + 2` branch points lifts, each
  half twist lifting to a Dehn twist, so `SMod(S_g)/⟨ι⟩ ≅ Mod(S_{0,2g+2})`. In genus two every
  mapping class is symmetric, so `Mod(S_2)/⟨ι⟩ ≅ Mod(S_{0,6})`, and Magnus' presentation of
  `Mod(S_{0,6})` lifts to the Birman–Hilden presentation of `Mod(S_2)`; the symmetric
  representatives define an injection `Mod(S_2) → Mod(S_{2,6})` splitting the forgetful map.
- *Braid groups.* For the hyperelliptic covers of discs, `SMod(S_g^1) ≅ B_{2g+1}` and
  `SMod(S_g^2) ≅ B_{2g+2}`, so the braid groups `B_{2g+1}` and `B_{2g+2}` embed in the mapping class
  groups of the surfaces of genus `g` with one and two boundary circles, and `Mod(S_1^1) ≅ B_3`.
  For every `n` and `k ≥ 2` the Artin action of `B_n` on the free group `F_n` remains faithful on
  the free product `F_n/⟨⟨x_1^k, …, x_n^k⟩⟩` of `n` cyclic groups of order `k` (Magnus' question,
  answered by Birman and Hilden).
- *Liftable groups of cyclic covers of the sphere.* For the cyclic branched cover of the sphere
  defined by an admissible tuple `(a_1, …, a_k)` in a cyclic group `A`, every homeomorphism of the
  sphere lifts exactly when, for an isomorphism `δ : A ≅ ℤ/n`, all `δ(a_i) = 1` and `n ∣ k`, or
  `k = 2` and `δ(a_1) = 1 = −δ(a_2)` with `n ≥ 3` (Ghaswala–Winarski); in the first case with
  `(n, k) ∉ {(2, 2), (2, 4), (3, 3)}`, `SMod(Σ)/A ≅ Mod(Σ_0)`.

In Tau Ceti the roadmap rests on the topological branched covers `TauCeti.IsBranchedCover` and the
ambient mapping class groups `TauCeti.AmbientMappingClassGroup` of Tau Ceti, on the mapping class
groups with punctures, Dehn twists, lifting of homeomorphisms to covers and the Birman exact
sequence of MordellLawrenceVenkatesh Layer LV.5 with the conventions and capping sequences of
MappingClassGroupsAndCanonicalRepresentations Layer 0, and on the curves, bigon criterion and
Lickorish generation of GeometricTopology Layers 1.7 and 9.3. From TeichmullerGeometry it takes
the trivial automorphism kernel, the Alexander method, Nielsen realization and the injectivity of
the Dehn–Nielsen–Baer map for closed surfaces, and owns their finite-type forms. The braid group
statements take Artin's theorem, the half twists, the capping of the disc and the presentation of
`Mod(S_{0,n})` from the SurfaceBundlesAndMappingClassGroupsOfSpheres roadmap and the Artin action
on `F_n` from GeometricTopology §4.2.8.

Layer 0 sets up branched covers with punctures, fibre-preserving homeomorphisms, lifting, the groups
`SMod`, `LMod` and `D`, and the equivalent forms of the Birman–Hilden property. Layer 1 proves the
unbranched case and the inputs that the general proof uses: a mapping class fixing every curve has
finite order, finite subgroups of marked mapping class groups are realized by conformal
automorphisms, a finite-order lift isotopic to the identity is the identity, and a homeomorphism of
a punctured surface acting on its fundamental group by an inner automorphism is isotopic to the
identity. Layer 2 proves Winarski's theorem through the isotopy projection property, derives the
regular, solvable and unbranched cases, constructs the symmetric section to the marked mapping class
group, and records the necessary conditions and failures. Layer 3 treats hyperelliptic covers of
closed surfaces, genus two and genus one with a marked point. Layer 4 treats the hyperelliptic
covers of discs, the braid group embeddings and Magnus' question. Layer 5 classifies the cyclic
covers of the sphere to which every homeomorphism lifts.

## Conventions

- **Surfaces.** A *surface* is a compact connected Hausdorff space charted on
  `EuclideanHalfSpace 2`, as in `TauCeti.IsBranchedCover`. `Σ_{g,b,p}` is
  MordellLawrenceVenkatesh §5.1's surface of genus `g` with `b` boundary circles and `p` punctures,
  `S_g = Σ_{g,0,0}`, `S_{0,n}` the sphere with `n` marked points, `S_g^b = Σ_{g,b,0}`, and `D_n` the
  disc with `n` marked points. A marked point and a puncture give the same mapping class group
  (SurfaceBundlesAndMappingClassGroupsOfSpheres §1.1); the README uses whichever reads better.
  `χ` is the Euler characteristic of the punctured surface, `TauCeti.eulerChar` minus the number
  of punctures.
- **Branched covers with punctures.** The data of a *cover* are closed surfaces `S`, `X`, disjoint
  finite sets `B`, `Q ⊆ X`, and a branched cover `p : S → X` in the sense of
  `TauCeti.IsBranchedCover p (B ∪ Q) e`, whose marked values need not be branch values; `Q` is the
  set of *punctures*, with `S° = S ∖ p⁻¹(Q)` and `X° = X ∖ Q`. The *branch set* is `B`; Layers 0 to
  2 assume every point of `B` has a preimage with exponent at least two (a *branch point*). Points
  of `p⁻¹(B)` are *ramified* when their exponent is at least two and *unramified* otherwise. Over a
  puncture the cover may ramify or not; it does not matter, since punctures are removed. With
  `Q = ∅` this is Winarski's setting for closed surfaces (Winarski, §2.1); in general it is her
  setting of surfaces with punctures (Winarski, §1).
- **Mapping class groups.** `Mod(X°, B)` is the group of isotopy classes of orientation-preserving
  homeomorphisms of `X°` preserving `B`, the isotopies preserving `B` (hence fixing it pointwise),
  read as MordellLawrenceVenkatesh §5.9's group of `X ∖ (B ∪ Q)` (SurfaceBundlesAndMappingClassGroupsOfSpheres
  §1.1); `Mod(S°)` has no marked points: preimages of branch points are not marked.
  `Mod^±` allows orientation reversal (SurfaceGroupCharacterVarieties §2.1). On closed surfaces
  isotopy is ambient isotopy, `TauCeti.ambientIsotopicToIdSubgroup`, and marked classes are read on
  the complement through `TauCeti.restrictComplHomeomorph` and
  `TauCeti.restrictComplAmbientMappingClassHom`. In Layer 4, surfaces have boundary and
  homeomorphisms and isotopies fix the boundary pointwise (MordellLawrenceVenkatesh §5.9).
- **Fibre preserving, lifts, deck group.** A homeomorphism `f` of `S°` is a *lift* of a
  homeomorphism `h` of `X°` preserving `B` when `p ∘ f = h ∘ p`; it is *fibre preserving*
  (*symmetric*) when it is a lift of some `h`, which is then unique and denoted `p_*(f)`. The
  *deck group* `Deck(p)` is the group of lifts of the identity. A *regular* cover is one whose deck
  group acts transitively on every fibre (Winarski, §2.1).
- **The groups.** `LMod(X°, B) ≤ Mod(X°, B)` is the subgroup of classes with a representative that
  has a lift, `SMod(S°) ≤ Mod(S°)` the subgroup of classes with a fibre-preserving representative,
  isotopies in `Mod(S°)` being arbitrary, and `D ≤ SMod(S°)` the image of `Deck(p)`.
  `Φ : LMod(X°, B) → SMod(S°)/D` sends the class of `h` to the class of any lift (§0.3).
- **Twists and half twists.** Dehn twists are positive in GeometricTopology §1.7.2's convention,
  half twists `H_α` and the braid generators `σ_i` are those of SurfaceBundlesAndMappingClassGroupsOfSpheres
  *Conventions* and §1.3, with `H_α² = T_{∂N}` for a disc neighbourhood `N` of the arc `α`, and the
  braid group is `TauCeti.BraidGroup n` with generators `TauCeti.BraidGroup.sigma i`, indexed from
  `0`.
- **The Artin action.** `ρ_n : TauCeti.BraidGroup n →* MulAut (FreeGroup (Fin n))` is GeometricTopology
  §4.2.8's (Artin.A): `σ_i` acts by `x_a ↦ x_a x_b x_a⁻¹`, `x_b ↦ x_a`, `x_j ↦ x_j`, with
  `a = strand i`, `b = strandSucc i`.

## Layer 0: fibre-preserving homeomorphisms and the symmetric and liftable groups

### 0.1 Covers, ramification and the predicates

Define for a cover (*Conventions*) the predicates: *regular*; *cyclic*, *abelian*, *solvable*
(regular with deck group of that kind); *unbranched* (`B = ∅`); *fully ramified* (every point of
`p⁻¹(B)` is ramified; Winarski's property NU, `IsFullyRamified` in `Suggested.lean`); *totally
ramified* (every fibre over `B` is a single point); and *simple* (`B ≠ ∅`, and every fibre over a
point of `B` has exactly one point of exponent two and all others unramified). Define
`IsFiberPreserving` (`Suggested.lean`). Prove: every regular cover is fully ramified (the deck group
permutes the fibre transitively and preserves exponents, by `TauCeti.IsLocalPowerAt.unique`); every
unbranched cover is fully ramified (vacuously); a totally ramified cover is fully ramified; a simple
cover of degree at least three is not; and the exponent function is preserved by lifts: for a lift
`f` of `h`, `e(f s) = e(s)`. Consequently a fibre-preserving homeomorphism preserves `p⁻¹(B)` and
its ramified points, and `h` preserves the set of branch points.

*Needs:* Tau Ceti `TauCeti.IsBranchedCover`; Tau Ceti `TauCeti.IsBranchedCover.unique`; Tau Ceti
`TauCeti.IsLocalPowerAt.unique`; Tau Ceti `TauCeti.IsLocalPowerAt.exists_ncard_inter_preimage_eq`.

**Checks.**
- `z ↦ z^n` on the Riemann sphere is cyclic, regular and totally ramified over `{0, ∞}`.
- A simple cover of degree three over a point of `B` has fibre `{s₁, s₂}` with exponents `2, 1`:
  it is not fully ramified, and a definition of full ramification as "some preimage of each
  branch point is ramified" would accept it.

### 0.2 Lifting homeomorphisms and isotopies

Prove the lifting criterion: a homeomorphism `h` of `X°` preserving `B` has a lift exactly when
`h_*` carries the conjugacy class of `p_*π₁(S° ∖ p⁻¹(B))` in `π₁(X° ∖ B)` to itself, and two lifts
of `h` differ by an element of `Deck(p)`. This is MordellLawrenceVenkatesh §5.24 applied to the
unbranched cover `S° ∖ p⁻¹(B) → X° ∖ B`, with the extension of a lift over the points of
`p⁻¹(B)`: near a point of `p⁻¹(B)` the lift of the punctured-disc cover extends continuously over
the filled point by the local power map model, and its inverse likewise.

Prove isotopy lifting: an isotopy `h_t` of `X°` preserving `B`, starting at `h`, and a lift `f` of
`h` determine a unique isotopy `f_t` of `S°` through lifts of the `h_t` starting at `f`. Route:
Mathlib's `IsCoveringMap.liftHomotopy` on `S° ∖ p⁻¹(B)`, applied to the homotopy
`(t, s) ↦ h_t(p s)` with initial lift `f`, then the extension over `p⁻¹(B)` as above, uniformly in
`t`; each `f_t` is a homeomorphism, its inverse being the lift of `h_t⁻¹` obtained the same way.
In particular a symmetric isotopy, one through fibre-preserving homeomorphisms, projects to an
isotopy of `X°` preserving `B` at all times, by §0.1.

*Needs:* §0.1; MordellLawrenceVenkatesh §5.24; Mathlib `IsCoveringMap.liftHomotopy`; Mathlib
`IsCoveringMap.existsUnique_continuousMap_lifts`.

**Checks.**
- For the double cover `z ↦ z²` of the sphere over `{0, ∞}`, `z ↦ 2z` lifts to `w ↦ ±√2 w`, the
  two lifts differing by the deck transformation `w ↦ −w`.
- For the unbranched double cover of the torus `(x, y) ↦ (2x, y)` of `(ℝ/ℤ)²`, the shear
  `(x, y) ↦ (x + y, y)` has no lift: it acts on `π₁ = ℤ²` by `(a, b) ↦ (a + b, b)` and carries
  `(0, 1)`, in the index-two subgroup `{(a, b) : a even}`, to `(1, 1)`, outside it.

### 0.3 The symmetric and liftable groups

Define `LMod(X°, B)`, `SMod(S°)` and `D` (*Conventions*) and prove:

1. `LMod(X°, B)` has finite index in `Mod(X°, B)`: it is the stabilizer of the conjugacy class of
   a subgroup of index `d = deg p` in the finitely generated group `π₁(X° ∖ B)` (free or a surface
   group, MappingClassGroupsAndCanonicalRepresentations §0.1), which has finitely many subgroups
   of index `d` (each is the stabilizer of a point in a transitive action on `Fin d`, and there are
   finitely many such actions of a finitely generated group).
2. `SMod(S°)` is a subgroup: composites and inverses of fibre-preserving homeomorphisms are fibre
   preserving, with `p_*(f f') = p_*(f) p_*(f')`.
3. `Φ : LMod(X°, B) → SMod(S°)/D` is a well-defined surjective homomorphism: by §0.2, isotopic
   liftable homeomorphisms have isotopic lifts up to `Deck(p)`.

*Needs:* §0.2; MappingClassGroupsAndCanonicalRepresentations §0.1; Mathlib `Subgroup.FiniteIndex`;
Mathlib `MulAction.stabilizer`.

**Checks.**
- For the identity cover, `LMod = Mod`, `SMod = Mod`, `D = 1` and `Φ` is the identity.
- For the cyclic cover of the sphere of degree five branched at three points of
  Ghaswala–Winarski's genus-two example (admissible tuple `(1, 1, 3)` in `ℤ/5`), a homeomorphism
  exchanging the first and third branch points and fixing the second lifts only if some
  `ψ ∈ Aut(ℤ/5)` has `ψ(1) = 3` and `ψ(1) = 1` (§5.1), which is impossible: `LMod` is a proper
  subgroup.

### 0.4 Deck transformations as mapping classes

Prove that `Deck(p) → Mod(S°)` is injective when `χ(S°) < 0` (Winarski, §1, citing Farb–Margalit,
Proposition 7.7). Route, which is the roadmap's own: give `X` a Riemann surface structure, from a
smooth structure (GeometricTopology §11.2.1) and an orientation-compatible almost complex
structure, integrable by TeichmullerGeometry §1.1; pull it back along `p`, using at a point of
`p⁻¹(B)` with exponent `e` a holomorphic `e`-th root of a holomorphic coordinate centred at its
image, so that `p` is holomorphic and every deck transformation is biholomorphic. By
ComplexCurveModuli §0.4, `S°` carries a unique complete finite-area hyperbolic metric in its
conformal class, for which deck transformations are isometries. An isometry of `S°` isotopic to
the identity lifts to the universal cover `ℍ` commuting with the nonabelian, hence nonelementary,
deck group of `S°`, so it is the identity by TeichmullerGeometry §0.5's centralizer argument (for
closed `S°` this is TeichmullerGeometry §0.5 itself; prove the finite-area case by the same
argument). State this as: *a conformal automorphism of a finite-type Riemann surface of negative
Euler characteristic that is isotopic to the identity is the identity*, which §1.4 reuses.

*Needs:* §0.1; ComplexCurveModuli §0.4; TeichmullerGeometry §0.5; TeichmullerGeometry §1.1;
GeometricTopology §11.2.1; Mathlib `IsCoveringMap.existsUnique_continuousMap_lifts_of_range_le`.

**Checks.**
- The hyperelliptic involution of `S_g`, `g ≥ 1`, acts by `−1` on `H₁(S_g; ℤ)`, so it is not
  isotopic to the identity, as the theorem predicts for `g ≥ 2`.
- `χ(S°) < 0` is needed: on the torus the translation by `(1/2, 0)` is a deck transformation of
  `(x, y) ↦ (2x, y)` isotopic to the identity.

### 0.5 The Birman–Hilden property

Define the **Birman–Hilden property** of a cover as the injectivity of `Φ`
(`HasBirmanHildenProperty` in `Suggested.lean` for `Q = ∅`, stated as: if `h` preserves `B` and has
a lift isotopic to the identity, then `h` is isotopic to the identity relative to `B`). Prove the
equivalence of the formulations of Margalit–Winarski, Proposition 3.1, for covers with `χ(S°) < 0`:

1. `Φ` is injective;
2. every fibre-preserving homeomorphism of `S°` isotopic to the identity is isotopic to the
   identity through fibre-preserving homeomorphisms;
3. `p_* : SMod(S°) → LMod(X°, B)`, the class of `f` to the class of `p_*(f)`, is well defined, and
   then `SMod(S°)/D ≅ LMod(X°, B)`.

Route: (1) ⇒ (2): if `f` is fibre preserving and isotopic to the identity, `p_*(f)` is isotopic to
the identity relative to `B` by (1); lift that isotopy from `f` (§0.2); it ends at a deck
transformation isotopic to the identity, which is the identity by §0.4. (2) ⇒ (3): a symmetric
isotopy projects to an isotopy relative to `B` (§0.2). (3) ⇒ (1): `p_*` is inverse to `Φ` on
`SMod(S°)/D`, `p_*` being trivial on `D`.

*Needs:* §§0.2–0.4.

**Checks.**
- The torus fails (Margalit–Winarski, §2, the paragraph after Theorem 2.3): for the hyperelliptic
  cover `T² → S²` with four branch points, the translation by `(1/2, 0)` is fibre preserving and
  isotopic to the identity, while `p_*` of it permutes the four branch points without fixed
  points, so it is nontrivial in `Mod(S_{0,4})`; it is SurfaceBundlesAndMappingClassGroupsOfSpheres
  §3.4's element of the Klein four-group `V`.

## Layer 1: the unbranched case and inputs from the base

### 1.1 Unbranched covers

Prove that an unbranched finite cover `p : S° → X°` of surfaces with punctures, `χ(X°) < 0`, has the
Birman–Hilden property, and more precisely Aramayona–Leininger–Souto, Proposition 3: a lift isotopic
to the identity covers a homeomorphism isotopic to the identity, and lifting is an isomorphism from
the identity component of the liftable homeomorphisms onto that of the base (Corollary 4:
`1 → Deck(p) → SMod(S°) → LMod(X°) → 1` is exact). Route (their proof): choose base points and a
path, so that `π₁(p)` intertwines the actions; the action of the lift is inner, so the action of
`h`, conjugated by the same element, is the identity on the finite-index subgroup `p_*π₁(S°)`; roots
are unique in `π₁(X°)`, so it is the identity. Roots: for `Q ≠ ∅` the group is free
(FreeGroupsAndLimitGroups §6.2) and FreeGroupsAndLimitGroups §1.4 applies; for closed `X°` this
roadmap owns the statement, by the argument that if `y^m = x^m` with `x ≠ 1`, then `x` and `y` lie
in the centralizer of `x^m` in the torsion-free Fuchsian group `π₁(X°)` (ComplexCurveModuli §0.4;
torsion-free by FreeGroupsAndLimitGroups §6.3 item 4), which is the infinite cyclic stabilizer of
the axis of the hyperbolic element `x^m`, so `y = x`; by the injectivity of the Dehn–Nielsen–Baer
map (§1.5), `h` is isotopic to the identity. Injectivity of lifting on identity components is §0.4.

*Needs:* §§0.2–0.5; §1.5; ComplexCurveModuli §0.4; FreeGroupsAndLimitGroups §1.4;
FreeGroupsAndLimitGroups §6.2; FreeGroupsAndLimitGroups §6.3.

**Checks.**
- For the unbranched double cover of a closed surface of genus two by one of genus three, a
  deck transformation is a fixed-point-free involution, nontrivial in `Mod(S_3)` by §0.4.

### 1.2 Mapping classes fixing every curve

For a closed surface `X` with a finite marked set `M`, `2g − 2 + |M| > 0`, prove: a homeomorphism
`φ` of `X` preserving `M` such that `φ(γ)` is isotopic relative to `M` to `γ` for every essential
simple closed curve `γ` in `X ∖ M` has finite order in `Mod^±(X ∖ M)`. This is the case `k = 1` of
the theorem of Casson–Bleiler that Winarski uses (Winarski, Theorem 4.3), and follows from the
Alexander method (Farb–Margalit, Proposition 2.8). Route: for `X ∖ M` a thrice-punctured sphere the
group is finite (`Mod(S_{0,3}) ≅ S_3`, SurfaceBundlesAndMappingClassGroupsOfSpheres §1.4, has index at
most two in `Mod^±`).
Otherwise choose a finite filling system of essential curves in minimal position, pairwise
non-isotopic, no three through a point, with complementary regions discs and once-marked discs
(GeometricTopology §9.3 items 1–3 give pants decompositions, and adding a dual curve to each cuff
gives such a system); `φ` fixes each curve's class, so after an isotopy relative to `M` it
preserves the union, inducing an automorphism of the finite graph it forms; a power of `φ` fixes
every vertex, edge and orientation, and by the Alexander trick on the complementary discs and
once-marked discs (Tau Ceti `Homeomorph.alexanderIsotopyClosedBall`) that power is isotopic to
the identity. Own the marked version of TeichmullerGeometry §5.5's alignment statement used in the
second step, with the bigon criterion of GeometricTopology §9.3 item 7 on the compact surface
obtained by removing open discs about `M`.

*Needs:* GeometricTopology §9.3; GeometricTopology §1.7.2; TeichmullerGeometry §5.5;
SurfaceBundlesAndMappingClassGroupsOfSpheres §1.4; Tau Ceti `Homeomorph.alexanderIsotopyClosedBall`.

**Checks.**
- The conclusion is finite order, not triviality: the hyperelliptic involution of `S_2` fixes every
  curve class (each curve can be isotoped to be `ι`-invariant), and so does every element of the
  Klein four-group of `Mod(S_{0,4})` (SurfaceBundlesAndMappingClassGroupsOfSpheres §3.4).
- A Dehn twist `T_c` fixes `c` but not a curve meeting `c` essentially, consistent with its infinite
  order.

### 1.3 Realization of finite subgroups of marked mapping class groups

For a closed oriented surface `X` with a nonempty finite marked set `M`, `2g − 2 + |M| > 0`, prove
**Kerckhoff's theorem** for the surface of finite type `X ∖ M` (Kerckhoff, Theorem 5, as restated
by Afton–Calegari–Chen–Lyman, Theorem 1 and the introduction): every finite subgroup `F` of the
mapping class group of `X ∖ M`, the group of homotopy classes of all homeomorphisms of `X ∖ M`
(orientation reversing ones and arbitrary permutations of the punctures included), is realized as
a group of isometries of a complete finite-area hyperbolic metric on `X ∖ M`, mapping isomorphically
onto `F`.
Route: Kerckhoff's proof. For `M = ∅` the statement is TeichmullerGeometry §8.2, which owns it; the
target here is the case `M ≠ ∅`.

Derive the form that §2.1 uses: every finite subgroup `F ≤ Mod^±(X ∖ M)` (isotopy classes) is
realized by a group of conformal and anticonformal automorphisms, preserving `M`, of a Riemann
surface structure on `X`, each isotopic relative to `M` to the element of `F` it realizes. Route:
the orientation-preserving isometries of the metric are conformal for its conformal structure,
which extends over the punctures to a Riemann surface structure on `X` (ComplexCurveModuli §0.4:
the metric is the uniformizing metric of that structure, each cusp having a neighbourhood
conformal to a punctured disc), and the orientation-reversing ones are anticonformal. Homotopy
classes and isotopy classes agree: homotopic homeomorphisms of `X ∖ M` induce the same outer
automorphism of `π₁(X ∖ M)`, so they are isotopic by §1.5.

*Needs:* §1.5; TeichmullerGeometry §8.2; ComplexCurveModuli §0.4.

**Checks.**
- `X ∖ M = S_{0,3}`: `Mod^±` is `S_3 × ℤ/2`, realized on `ℂ ∪ {∞}` with `M = {0, 1, ∞}` by the six
  Möbius maps permuting `M` and complex conjugation.
- The half twist of `S_{0,4}` has infinite order and is not realized; each nontrivial element of
  the Klein four-group is realized by a translation of `T²` by a half period, descended to the
  pillowcase `T²/±1`.

### 1.4 Finite-order lifts isotopic to the identity

Prove: for a cover with `χ(S°) < 0`, if `h` is a conformal or anticonformal automorphism of finite
order of a Riemann surface structure on `X` preserving `B` and `Q`, and a lift `f` of `h` is isotopic
to the identity of `S°`, then `f` and `h` are the identity. Route (Winarski, Proposition 4.2): `f`
is conformal or anticonformal for the pulled-back structure of §0.4; isotopic to the identity, it
preserves orientation, so it is conformal; `f^{ord h}` is a deck transformation, so `f` has finite
order, and §0.4's statement about conformal automorphisms isotopic to the identity gives `f = id`,
hence `h = id`.

*Needs:* §0.4.

### 1.5 The Dehn–Nielsen–Baer injectivity for punctured surfaces

For a closed oriented surface `X` of genus `g` with a finite marked set `M`, `2g − 2 + |M| > 0`,
prove that a homeomorphism `φ` of `X ∖ M` acting on `π₁(X ∖ M)` by an inner automorphism (after a
path from the base point to its image) is isotopic to the identity; equivalently, the map from
`Mod^±(X ∖ M)` to `Out(π₁(X ∖ M))` is injective (Farb–Margalit, Theorem 8.8). For `M = ∅` this is
the injectivity of TeichmullerGeometry §5.4's `dehn_nielsen_baer`, which owns it; the target here is
the case `M ≠ ∅`, whose orientation-preserving part in genus zero is
SurfaceBundlesAndMappingClassGroupsOfSpheres §3.3. Route: `φ` carries each peripheral loop `c_j` of
MappingClassGroupsAndCanonicalRepresentations §0.1 to a conjugate of `c_j`, whereas a homeomorphism
moving some puncture or reversing orientation carries some `c_j` to a conjugate of `c_k^{±1}` with
`k ≠ j`, or of `c_j⁻¹`, and neither is conjugate to `c_j` (for `c_j⁻¹`,
MappingClassGroupsAndCanonicalRepresentations §0.2, Checks; for `c_k^{±1}`, the abelianization, and
for `|M| = 2` the cyclically reduced words of the free group); so `φ` extends to `X` fixing each
point of `M` and preserving orientation. After an isotopy relative to `M` it is the identity on
disjoint closed discs `D_j` about the points of `M` (Epstein's isotopy theorems of
TeichmullerGeometry §0.0d, then Alexander's lemma, Tau Ceti `Homeomorph.alexanderIsotopyClosedBall`,
whose isotopy fixes the centre of the ball when the homeomorphism does), so it restricts to
`F = X ∖ ⋃ int D_j` fixing `∂F` pointwise. Composing it with powers of twists supported in collars
of the `∂D_j`, which are isotopic to the identity in `X ∖ M`, makes it act trivially on `π₁(F)` at a
base point of `∂D_1` and carry each arc from that point to `∂D_j` to an arc homotopic to it relative
to its endpoints: the conjugating elements centralize the `c_j`, and the centralizer of `c_j` in the
free group `π₁(F)` is `⟨c_j⟩` (FreeGroupsAndLimitGroups §§1.4, 1.5, 6.2). As `F` is aspherical the
composite is then homotopic to the identity relative to `∂F`, and TeichmullerGeometry §0.0d's
`isotopicRel_of_homotopicRel` makes the homotopy an isotopy relative to `∂F`.

*Needs:* MappingClassGroupsAndCanonicalRepresentations §0.1;
MappingClassGroupsAndCanonicalRepresentations §0.2; TeichmullerGeometry §0.0d; TeichmullerGeometry
§5.4; FreeGroupsAndLimitGroups §1.4; FreeGroupsAndLimitGroups §1.5; FreeGroupsAndLimitGroups §6.2;
Tau Ceti `Homeomorph.alexanderIsotopyClosedBall`.

## Layer 2: the Birman–Hilden theorem for fully ramified covers

### 2.1 The isotopy projection property

A cover has the **isotopy projection property** when for essential simple closed curves `α`, `β`
in `X° ∖ B` whose preimages are isotopic multicurves in `S°` (isotopic through multicurves with
the same number of components), `α` and `β` are isotopic in `X° ∖ B` (Winarski, §4.1). Prove that
for `χ(S°) < 0` the isotopy projection property implies the Birman–Hilden property, for `Mod^±`
as well as `Mod` (Winarski, Proposition 4.1, the direction proved there, and Proposition 4.2).
Route: if `h` is in the kernel of `Φ`, its lift `f` isotopic to the identity carries `p⁻¹(γ)` to a
multicurve isotopic to `p⁻¹(γ)`, so `h(γ)` is isotopic to `γ` for every essential `γ`; by §1.2,
`h` has finite order in `Mod^±(X° ∖ B)`; by §1.3 the cyclic group it generates is realized by a
conformal or anticonformal automorphism `h'` of finite order isotopic to `h`, whose lift isotopic
to the identity (lift the isotopy from `h` to `h'` starting at `f`, §0.2) is the identity by §1.4,
so `h' = id` and `h` is trivial. The orientation-reversing case uses only the anticonformal half
of §1.3 and the observation in §1.4 that a lift isotopic to the identity preserves orientation.

*Needs:* §0.2; §0.5; §§1.2–1.4.

### 2.2 Innermost bigons and parallel lifts

For a cover with `χ(S°) < 0`, transverse simple closed curves `α`, `β` in `X° ∖ B` and their
preimages `α̃`, `β̃`, prove (Winarski, Lemmas 4.4 and 4.5; item 2 carries hypotheses that Lemma 4.5
omits and that the Checks show are needed):

1. an innermost bigon `B̃` bounded by `α̃` and `β̃` maps injectively onto an innermost bigon
   bounded by `α` and `β` in `X°` (branch points forgotten), and contains no ramified point;
2. if the cover is fully ramified, `α` and `β` are essential in `X° ∖ B` and disjoint, and `α̃` and
   `β̃` are isotopic, then `α` and `β` are isotopic in `X° ∖ B`.

Route for 1 (Winarski's proof): the two vertices of `B̃` have opposite intersection signs, so their
images are distinct; each edge maps injectively; `p(∂B̃)` bounds the innermost bigon `p(B̃)`;
`B̃` is a component of `p⁻¹(p(B̃))`, so `p` restricted to it is a branched cover of degree one,
hence unbranched. Route for 2, which is the roadmap's own. First, under full ramification every
component of the preimage of an essential curve is essential in `S°`. Otherwise an innermost
inessential component of `α̃` bounds a disc `Δ ⊆ S` that meets `p⁻¹(Q)` in at most one point and
contains no other component of `α̃`; its interior is a component of `S ∖ α̃`, so `p` maps `Δ`, with
some degree `m`, onto the closure `Y` of a component of `X ∖ α`, a compact surface of genus `h`
whose boundary is the one circle `α`, and each of the `r` branch points `b` in `Y` has
`n_b ≤ m/2` preimages in `Δ`, all of them ramified. If `Δ` misses `p⁻¹(Q)`, `Y` contains no
puncture, and the Riemann–Hurwitz formula (TeichmullerGeometry §0.0g) gives
`1 = m(1 − 2h) − Σ_b (m − n_b) ≤ m(1 − 2h) − rm/2`, so `h = 0` and `r ≤ 1`; if `Δ` contains a point
of `p⁻¹(Q)`, `Y` contains exactly one puncture, whose only preimage in `Δ` is that point, of
exponent `m`, and the formula gives `0 = −2hm − Σ_b (m − n_b)`, so `h = r = 0`. Either way `α`
bounds a disc in `X` containing at most one point of `B ∪ Q`, against its essentiality. Next, a
component of `α̃` and an isotopic component of `β̃` are disjoint and essential, so they cobound an
annulus in `S°` (Epstein's annulus lemma, TeichmullerGeometry §0.0d, on the compact surface
obtained by removing open discs about the punctures). The components of `α̃ ∪ β̃` inside it are
essential, hence core curves, so two consecutive ones, one in `α̃` and one in `β̃`, cobound an
annulus `Ã` whose interior is a component of `S ∖ (α̃ ∪ β̃)` containing no point of `p⁻¹(Q)`. Then
`p` maps `Ã`, with some degree `m`, onto a component `Y` of `X` cut along `α ∪ β` that contains no
puncture and has two boundary circles, the images of those of `Ã`, one a copy of `α` and the other
of `β`; for `Y` of genus `h` the formula gives `0 = −2hm − Σ_b (m − n_b)` over the branch points
`b` in `Y`, each term at least `m/2`, so `h = 0` and `Y` contains no branch point: it is an annulus
in `X° ∖ B` bounded by `α` and `β`. Use the bigon criterion of
GeometricTopology §9.3 item 7 for the minimal-position statements on the compact surfaces obtained
by removing open discs about the punctures and marked points.

*Needs:* §0.1; GeometricTopology §9.3; TeichmullerGeometry §0.0d; TeichmullerGeometry §0.0g.

**Checks.**
- Without full ramification, item 1 does not make `p(B̃)` free of branch points: an innermost bigon
  upstairs can contain an unramified preimage of a branch point, and its image is then a bigon
  containing a marked point, across which `α` cannot be pushed relative to `B`.
- In item 2, an annulus `A` containing `r ≥ 1` branch points, every one with a ramified preimage,
  has preimage of Euler characteristic `−d r + |p⁻¹(B ∩ A)| < 0` for a restriction of degree `d`,
  since `|p⁻¹(b)| < d` for each branch point `b`; a disjoint union of annuli has `χ = 0`.
- Item 2 needs essential curves: for the hyperelliptic cover `S_2 → S²` and the boundaries `α`, `β`
  of disjoint small discs about two different branch points, each preimage is one circle bounding a
  disc about a Weierstrass point, so `α̃` and `β̃` are disjoint and isotopic in `S_2`, while `α` and
  `β` enclose different branch points and are not isotopic in `S² ∖ B`.
- Item 2 needs full ramification: for the simple threefold cover `S_g → S²`, `g ≥ 2`, with
  monodromy `(12), (23), (23), (12)` at four branch points and `(12)` at `2g` more, let `α` enclose
  the first two branch points and `β` the next two. Each has a 3-cycle as monodromy, so its
  preimage is one circle bounding the preimage of the enclosed disc, of Euler characteristic
  `3·1 − 2 = 1`, a disc; `α̃` and `β̃` are disjoint and isotopic in `S_g`, while `α` and `β` are
  essential and not isotopic in `S² ∖ B`.

### 2.3 Winarski's theorem and its corollaries

Prove **Winarski's theorem** (Winarski, Theorem 1.1; Margalit–Winarski, Theorem 2.3): a fully
ramified cover with `χ(S°) < 0` has the Birman–Hilden property, for `Mod` and for `Mod^±`
(`hasBirmanHildenProperty_of_isFullyRamified` in `Suggested.lean` for closed surfaces,
`hasBirmanHildenProperty_of_isFullyRamified_punctured` with punctures). Route (Winarski,
§4.2): by §2.1 it suffices to prove the isotopy projection property; if `α̃` and `β̃` are isotopic
and not disjoint they bound an innermost bigon, which by §2.2 item 1 and full ramification
projects to an innermost bigon free of branch points; pushing `α` across it lowers `|α ∩ β|`; when
they are disjoint, §2.2 item 2 applies. Derive:

1. (MacLachlan–Harvey; Margalit–Winarski, Theorem 2.2) every regular cover with `χ(S°) < 0` has
   the Birman–Hilden property;
2. (Birman–Hilden; Margalit–Winarski, Theorem 2.1) in particular every regular cover with
   `χ(S°) < 0` that is unbranched or solvable;
3. (Aramayona–Leininger–Souto) every unbranched cover with `χ(S°) < 0`, which is §1.1 again;
4. for every such cover, `SMod(S°)/D ≅ LMod(X° , B)` and symmetric isotopies exist
   (`exists_fiberPreserving_ambientIsotopy` in `Suggested.lean`, for closed surfaces), by §0.5.

*Needs:* §§0.1, 0.5, 2.1, 2.2.

**Checks.**
- `χ(S°) < 0` cannot be dropped: §0.5's torus example is a regular, hence fully ramified, cover
  without the property.
- The Ghaswala–Winarski cover of degree five of the sphere by `S_2` with tuple `(1, 1, 3)` is
  cyclic, hence has the property, although `LMod` is proper (§0.3, Checks).

### 2.4 The symmetric section to the marked mapping class group

For a cover with the Birman–Hilden property and `χ(S°) < 0`, let `R ⊆ S` be the set of ramified
points. Prove that sending the class of a fibre-preserving homeomorphism `f` to its class in
`Mod(S° , R)` (marked at `R`) is a well-defined injective homomorphism
`s : SMod(S°) → Mod(S°, R)` splitting the forgetful map `Mod(S°, R) → Mod(S°)` over `SMod(S°)`
(Margalit–Winarski, §4, last paragraph, for the genus-two case). Route: two fibre-preserving
representatives of one class differ by a fibre-preserving homeomorphism isotopic to the identity,
which by §0.5 item 2 is isotopic to the identity through fibre-preserving homeomorphisms; these
preserve `R` (§0.1), so the class in `Mod(S°, R)` is well defined; it is a homomorphism by
§0.3 item 2 and injective since the forgetful map composed with it is the identity.

*Needs:* §0.1; §0.3; §0.5.

**Checks.**
- For the hyperelliptic cover of `S_2`, `R` is the set of six Weierstrass points and `s` is
  `Mod(S_2) → Mod(S_{2,6})` of §3.3; Mod(S_2) is thereby both a quotient (forgetting the points,
  MordellLawrenceVenkatesh §5.21) and a subgroup of `Mod(S_{2,6})`.

### 2.5 Necessary conditions and failures

A cover has the **weak curve lifting property** when the preimage of every essential simple closed
curve of `X° ∖ B` has an essential component in `S°`. Prove (Winarski, Proposition 1.2) that a cover
with `χ(S°) < 0` and the Birman–Hilden property has the weak curve lifting property. Route
(Winarski, §3.1): if every component of `p⁻¹(γ)` is inessential, a power of `T_γ` lifts
(MordellLawrenceVenkatesh §5.25) to a product of twists about inessential curves, which is
isotopic to the identity, while `T_γ` has infinite order in `Mod(X° , B)`. Prove (Winarski,
Theorem 1.3) that a simple cover of degree `n ≥ 3` with at least two branch points, `χ(S°) < 0`
and `X° ∖ B` not a thrice-punctured sphere does not have the Birman–Hilden property, by Winarski's
colouring of the preimages of the branch points and her choice of a curve all of whose lifts are
inessential (Winarski, §5).

*Needs:* §§0.1–0.5; MordellLawrenceVenkatesh §5.25; MordellLawrenceVenkatesh §5.11.

**Checks.**
- The simple threefold cover `S_g → S²` branched over `2g + 4` points (Margalit–Winarski, §11,
  Figure 1; Winarski, §3.2) has an essential curve `a` whose preimage is three inessential curves,
  so `T_a` lies in the kernel of `Φ`.
- Full ramification is sufficient, not necessary: Margalit–Winarski, §11, describe a cover with an
  unramified preimage of a branch point that has the property (after Aramayona–Leininger–Souto);
  this roadmap does not characterize the covers with the property.

## Layer 3: hyperelliptic covers

### 3.1 Hyperelliptic involutions and the lifts of half twists

A **hyperelliptic involution** of a surface `S` of genus `g ≥ 1`, closed or with boundary, is an
orientation-preserving homeomorphism `ι` of order two acting by `−1` on `H₁(S; ℤ)`
(Margalit–Winarski, §4); for closed `S` the quotient map `S → S/ι` is a regular branched cover of
degree two over the sphere with `2g + 2` branch points. Construct the model: `S_g` as the double
cover of `S²` branched over `2g + 2` points defined by the homomorphism `H₁(S_{0,2g+2}; ℤ) → ℤ/2`
sending every puncture loop to `1` (the admissible tuple `(1, …, 1)`, §5.1), with `ι` the deck
transformation; prove it has genus `g` (TeichmullerGeometry §0.0g) and that `ι` acts by `−1` on
`H₁`. Prove that for every branched cover of degree two over the sphere all of whose marked values
are branch points (for degree two, every fully ramified one) every homeomorphism of the sphere
preserving the branch set lifts (`exists_lift_of_degree_two_of_sphere` in `Suggested.lean`): it
permutes the conjugacy classes of puncture loops, up to inversion, and so preserves the kernel of
that homomorphism (§0.2; the case `n = 2` of Ghaswala–Winarski, Theorem 1.1).

Prove that the lift fixing the boundary of `p⁻¹(N)` of a half twist `H_α` about an arc `α` joining
two branch points is the Dehn twist `T_c` about the simple closed curve `c = p⁻¹(α)`
(Margalit–Winarski, §4). Route, which is the roadmap's own: `p⁻¹(N)` is an annulus with core `c`; in
the Joukowski model `z = (w + w⁻¹)/2`, a double cover, branched at `±1`, of the closed region
bounded by the ellipse with foci `±1` that is the image of `|w| = r`, by the annulus `r⁻¹ ≤ |w| ≤ r`
with deck transformation `w ↦ w⁻¹`, the rotation `z ↦ −z` of the inner region lifts to `w ↦ −w`, and
the lift of `H_α` commuting with `w ↦ w⁻¹` and fixing `|w| = r` rotates the circle `|w| = ρ` by an
angle rising from `0` at `ρ = r` to `π` at `ρ = 1` and to `2π` at `ρ = r⁻¹`, which is the positive
twist `T_c` (GeometricTopology §1.7.2's convention).

*Needs:* §0.2; §5.1; TeichmullerGeometry §0.0g; SurfaceBundlesAndMappingClassGroupsOfSpheres §1.3;
GeometricTopology §1.7.2.

**Checks.**
- Consistency with MordellLawrenceVenkatesh §5.25: `∂N` has trivial monodromy in `ℤ/2`, so its
  preimage is two curves `e₁`, `e₂`, both isotopic to `c`, and `T_{∂N} = H_α²` lifts to
  `T_{e₁} T_{e₂} = T_c²`.
- For `g = 1` and four branch points the chain of three arcs between consecutive branch points
  lifts to curves of slopes `1/0`, `0/1`, `1/0` meeting once in sequence; the half twists lift to
  `T_a`, `T_b`, `T_a` (SurfaceBundlesAndMappingClassGroupsOfSpheres §3.4 item 2 for the matrices).

### 3.2 The symmetric mapping class group of a closed hyperelliptic surface

For `g ≥ 2` prove `SMod(S_g)/⟨ι⟩ ≅ Mod(S_{0,2g+2})` (Margalit–Winarski, §4), from §2.3 (the cover is
regular) and §3.1 (`LMod = Mod`), and that `SMod(S_g)` is generated by the lifts
`T_{c_0}, …, T_{c_{2g}}` of the half twists `H_0, …, H_{2g}` together with `ι`
(SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2: the `H_i` generate `Mod(S_{0,2g+2})`). Prove
that `ι` is central in `SMod(S_g)` (a symmetric class commutes with the deck group up to isotopy,
`D` being normal of order two). Pull back the presentation of
SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2 for `n = 2g + 2` to a presentation of `SMod(S_g)`
on `T_{c_0}, …, T_{c_{2g}}` (Birman–Hilden 1971, mentioned in Margalit–Winarski, §4): the braid
relations, the chain relation `(T_{c_0} ⋯ T_{c_{2g}})^{2g+2} = 1` (the two boundary curves of a
regular neighbourhood of the chain `c_0, …, c_{2g}` bound discs in `S_g`), and
`ι = T_{c_0} ⋯ T_{c_{2g}} T_{c_{2g}} ⋯ T_{c_0}` with `ι² = 1` and `ι` central; prove each relator
lifts as stated by evaluating on `H₁` (MappingClassGroupsAndCanonicalRepresentations Layer 0
conventions) and on the deck group.

*Needs:* §2.3; §3.1; SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2; Mathlib `PresentedGroup`.

**Checks.**
- The relator `T_{c_0} ⋯ T_{c_{2g}} T_{c_{2g}} ⋯ T_{c_0}` acts by `−1` on `H₁(S_g; ℤ)` for `g = 1`,
  where `c_0`, `c_1`, `c_2` have slopes `1/0`, `0/1`, `1/0`: with `T_a = [[1, 1], [0, 1]]` and
  `T_b = [[1, 0], [−1, 1]]`, `T_a T_b T_a = [[0, 1], [−1, 0]]` and its square is `−I` (by
  evaluation).
- The generators `T_{c_i}` satisfy the braid relations of `B_{2g+2}` in `Mod(S_g)`: curves meeting
  once give `T_a T_b T_a = T_b T_a T_b`, disjoint curves commuting twists (GeometricTopology
  §1.7.2).

### 3.3 Genus two

Prove `SMod(S_2) = Mod(S_2)` (Margalit–Winarski, §4): GeometricTopology §1.7.2 generates `Mod(S_2)`
by the twists about Lickorish's `3g − 1 = 5` standard curves, which form a chain of five curves,
each isotopic to a lift `c_i` of an arc between consecutive branch points for a suitable
hyperelliptic involution; hence `Mod(S_2)/⟨ι⟩ ≅ Mod(S_{0,6})`, and the Birman–Hilden presentation:
`Mod(S_2)` is generated by `T_1, …, T_5` (the chain twists) with relations
`T_i T_j = T_j T_i` for `|i − j| ≥ 2`, `T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}`,
`(T_1 T_2 T_3 T_4 T_5)^6 = 1`, `(T_1 T_2 T_3 T_4 T_5 T_5 T_4 T_3 T_2 T_1)² = 1` and
`[T_1 T_2 T_3 T_4 T_5 T_5 T_4 T_3 T_2 T_1, T_1] = 1` (Margalit–Winarski, §4; Birman–Hilden 1971).
Prove that the symmetric section of §2.4 is an injection `Mod(S_2) → Mod(S_{2,6})` splitting the
forgetful map. Identify `ι` with TeichmullerGeometry §8.5's genus-two kernel generator.

*Needs:* §2.4; §3.2; GeometricTopology §1.7.2; TeichmullerGeometry §8.5.

**Checks.**
- The relations give `|Mod(S_2)^{ab}| = 10`: abelianizing, all `T_i` become one generator `t`, and the
  relations reduce to `t^{30} = 1` and `t^{20} = 1`, so `t^{10} = 1` (by evaluation).
- `T_1 ⋯ T_5 T_5 ⋯ T_1` maps to `σ_0 ⋯ σ_4 σ_4 ⋯ σ_0`, trivial in `Mod(S_{0,6})` by
  SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2, consistent with its lift being `ι`.

### 3.4 Genus one with a marked point

Let `x̂ ∈ T²` be a fixed point of `ι = −id`, over `∞ ∈ S²`. Apply §2.3 to the cover
`T² ∖ {x̂} → S² ∖ {∞}` branched over the three other points (`Q = {∞}`, `χ(T² ∖ {x̂}) = −1`) and
prove `SMod(T² ∖ {x̂}) = Mod(T² ∖ {x̂})`, so that `Mod(Σ_{1,0,1})/⟨ι⟩ ≅ Mod(S_{0,4})_∞`, the
stabilizer of `∞`. With `Mod(Σ_{1,0,1}) ≅ SL₂(ℤ)` (MappingClassGroupsAndCanonicalRepresentations
§0.4, Checks) and `Mod(S_{0,4})_∞ ≅ B_3/⟨Δ_3²⟩` (SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2),
this gives `PSL₂(ℤ) ≅ B_3/⟨Δ_3²⟩`, the half twists `H_0`, `H_1` corresponding to the classes of
`[[1, 1], [0, 1]]` and `[[1, 0], [−1, 1]]`.

*Needs:* §2.3; §3.1; MappingClassGroupsAndCanonicalRepresentations §0.4;
SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2.

**Checks.**
- This agrees with SurfaceBundlesAndMappingClassGroupsOfSpheres §3.4 item 4, which reaches the same
  isomorphism through the linear action on the pillowcase.
- Without the marked point the cover `T² → S²` fails the property (§0.5, Checks): marking `x̂`
  removes the translations by half periods from the symmetric homeomorphisms over `Mod(S_{0,4})_∞`.

## Layer 4: braid groups

### 4.1 One boundary circle: `SMod(S_g^1) ≅ B_{2g+1}`

Let `p : S_g^1 → D` be the double cover of the disc branched over `2g + 1` points `P`, with deck
involution `ι`; since `2g + 1` is odd, `∂S_g^1` is connected and double covers `∂D`. Prove
(Margalit–Winarski, §6): every homeomorphism of `D` preserving `P` and fixing `∂D` pointwise has
exactly one lift fixing `∂S_g^1` pointwise (lifts exist by §3.1's argument; two lifts differ by
`ι`, which rotates `∂S_g^1`); isotopies lift likewise (§0.2), so lifting defines a homomorphism
`L : Mod(D_{2g+1}) → Mod(S_g^1)` with image `SMod(S_g^1)`; and `L` is injective. With Artin's theorem
(SurfaceBundlesAndMappingClassGroupsOfSpheres §2.3) this gives an injection
`B_{2g+1} → Mod(S_g^1)`, `σ_i ↦ T_{c_i}`, an isomorphism onto `SMod(S_g^1)` (Perron–Vannier;
Margalit–Winarski, §6).

Route for injectivity, which is the roadmap's own: cap `∂D` by a disc with centre `∞` and
`∂S_g^1` by a disc with centre `x̂` on which `ι` extends as the rotation by `π`; the capped cover
`S_g ∖ {x̂} → S² ∖ {∞}`, branched over `P`, is regular, so by §2.3 it has the Birman–Hilden
property. If `L(b) = 1`, the capped class of `b` in `Mod(S_{0,2g+2})_∞` has a lift isotopic to the
identity of `S_g ∖ {x̂}` (capping is a homomorphism, MordellLawrenceVenkatesh §5.21), so it is
trivial, and `b` lies in the kernel `⟨T_{∂D}⟩` of capping (SurfaceBundlesAndMappingClassGroupsOfSpheres
§3.2). `L(T_{∂D})² = T_{∂S_g^1}` (lift the twist on a collar, a connected double cover of a collar,
by MordellLawrenceVenkatesh §5.25), and `T_{∂S_g^1}` has infinite order
(MappingClassGroupsAndCanonicalRepresentations §0.4), so `L(T_{∂D}^m) = 1` forces `m = 0`.

*Needs:* §0.2; §2.3; §3.1; SurfaceBundlesAndMappingClassGroupsOfSpheres §2.3;
SurfaceBundlesAndMappingClassGroupsOfSpheres §3.2; MordellLawrenceVenkatesh §5.21;
MordellLawrenceVenkatesh §5.25; MappingClassGroupsAndCanonicalRepresentations §0.4.

**Checks.**
- `L(Δ_{2g+1}²)` is the lift of `T_{∂D}` (SurfaceBundlesAndMappingClassGroupsOfSpheres §2.4), a
  square root of `T_{∂S_g^1}`, so `(T_{c_0} ⋯ T_{c_{2g−1}})^{4g+2} = T_{∂S_g^1}` (the chain relation
  for an even chain).
- `g = 0`: `S_0^1` is a disc, `B_1 = 1` and `Mod(D²) = 1`.

### 4.2 Two boundary circles: `SMod(S_g^2) ≅ B_{2g+2}`

Let `p : S_g^2 → D` be the double cover branched over `2g + 2` points; `∂D` lifts to two circles
exchanged by `ι`. Prove `SMod(S_g^2) ≅ Mod(D_{2g+2}) ≅ B_{2g+2}` (Margalit–Winarski, §6) by the
route of §4.1: lifts fixing `∂S_g^2` pointwise are unique since `ι` exchanges the boundary circles;
capping `∂D` by a disc with a puncture `∞` gives the regular cover of `S² ∖ {∞}` by `S_g` minus two
punctures, branched over the `2g + 2` points; `T_{∂D}` lifts to `T_{d_1} T_{d_2}`, the product of
the two boundary twists, of infinite order (MappingClassGroupsAndCanonicalRepresentations §0.4).

*Needs:* §4.1; MappingClassGroupsAndCanonicalRepresentations §0.4.

**Checks.**
- `g = 0`: `S_0^2` is an annulus, `B_2 ≅ ℤ`, and the generator lifts to the core twist; `L` is the
  isomorphism `Mod(D_2) ≅ Mod(annulus) ≅ ℤ` (GeometricTopology §1.7.2), although `χ(annulus) = 0`:
  the capped cover has `χ(S_0 ∖ {2 points}) = 0` and §2.3 does not apply, so prove the case `g = 0`
  directly from these two computations.

### 4.3 The torus with one boundary circle

Prove `Mod(S_1^1) ≅ B_3` (Margalit–Winarski, §6): `L` of §4.1 for `g = 1` is surjective. Route:
`Mod(S_1^1)` maps onto `Mod(Σ_{1,0,1}) ≅ SL₂(ℤ)` with kernel `⟨T_∂⟩`
(MappingClassGroupsAndCanonicalRepresentations §0.4); the images of `L(σ_0) = T_a` and
`L(σ_1) = T_b` are `[[1, 1], [0, 1]]` and `[[1, 0], [−1, 1]]`, which generate `SL₂(ℤ)`: the first is
`ModularGroup.T`, and their product `T_a T_b T_a = [[0, 1], [−1, 0]]` is `ModularGroup.S⁻¹`, so Mathlib
`SpecialLinearGroup.SL2Z_generators` applies; and `T_∂ = L(Δ_3²)² = L(Δ_3⁴)` lies in the image by §4.1's
Checks.

*Needs:* §4.1; MappingClassGroupsAndCanonicalRepresentations §0.4; Mathlib
`Matrix.SpecialLinearGroup`; Mathlib `SpecialLinearGroup.SL2Z_generators`.

**Checks.**
- The relation `(σ_0 σ_1)^6 = Δ_3^4` in `B_3` maps to `(T_a T_b)^6 = T_∂`, the two-chain relation.
- Capping identifies `B_3/⟨Δ_3⁴⟩ ≅ SL₂(ℤ)`, matching §3.4's `B_3/⟨Δ_3²⟩ ≅ PSL₂(ℤ)`, `Δ_3²`
  going to `−I`.

### 4.4 Magnus' question

For `n ≥ 1` and `k ≥ 2` let `F_{n,k}` be the normal closure in `F_n` of `x_0^k, …, x_{n−1}^k`, so that
`F_n/F_{n,k}` is the free product of `n` cyclic groups of order `k` (Mathlib `Monoid.CoprodI`), and
`ρ_n` (*Conventions*) preserves `F_{n,k}`. Prove that the induced action of `B_n` on `F_n/F_{n,k}` is
faithful (`eq_one_of_artin_action_quotient_trivial` in `Suggested.lean`; Birman–Hilden 1973, as
explained in Margalit–Winarski, §7).

Route, the capping form of Margalit–Winarski's argument: let `H_{n,k}` be the kernel of
`F_n → ℤ/k`, `x_j ↦ 1`, which `ρ_n` preserves. It defines the cyclic cover of `S² ∖ {∞}` of degree
`k` branched over the `n` marked points, totally ramified there, whose total space `S°` has
`π₁(S°) ≅ H_{n,k}/F_{n,k}` (van Kampen: filling a preimage of a marked point kills the `k`-th power
of the corresponding meridian) and `χ(S°) = n + k − nk`. Suppose `b` acts trivially on
`F_n/F_{n,k}`. Its capped class `b̄ ∈ Mod(S_{0,n+1})_∞` has a lift to `S°` acting trivially on
`π₁(S°)`; for `(n − 1)(k − 1) ≥ 2`, `χ(S°) < 0`, so the lift is isotopic to the identity (§1.5) and
§2.3 gives `b̄ = 1`, so `b ∈ ⟨Δ_n²⟩` (SurfaceBundlesAndMappingClassGroupsOfSpheres §§2.4, 3.2).
`ρ_n(Δ_n²)` is conjugation by the boundary word `∂ = x_0 ⋯ x_{n−1}` (from the boundary-word
statement of GeometricTopology §4.2.8, Artin.A, and SurfaceBundlesAndMappingClassGroupsOfSpheres
§2.2, Checks); prove that for `n ≥ 2` the free product of `n` nontrivial groups has trivial centre
and that the image of `∂`, a cyclically reduced word with one letter from each factor, has infinite
order (Mathlib `Monoid.CoprodI.Word` normal forms); so `b = Δ_n^{2m}` acting trivially forces
`m = 0`. The cases `n = 1` (`B_1 = 1`) and `n = k = 2` (`B_2 ≅ ℤ` and `σ_0²` acting by conjugation by
`x_0 x_1`, of infinite order in the infinite dihedral group `ℤ/2 ∗ ℤ/2`, which is centreless) are
direct.

*Needs:* §1.5; §2.3; GeometricTopology §4.2.8; SurfaceBundlesAndMappingClassGroupsOfSpheres §2.2;
SurfaceBundlesAndMappingClassGroupsOfSpheres §2.4; SurfaceBundlesAndMappingClassGroupsOfSpheres
§3.2; Mathlib `Monoid.CoprodI`; Mathlib `Subgroup.normalClosure`; Tau Ceti `TauCeti.BraidGroup`.

**Checks.**
- `n = 3`, `k = 2`: `S°` is a torus minus one point (`χ = −1`), and the theorem includes that the
  action of `B_3` on `ℤ/2 ∗ ℤ/2 ∗ ℤ/2` is faithful.
- `k = 1` is excluded: `F_{n,1} = F_n` and the action on the trivial group is not faithful for
  `n ≥ 2`.
- `ρ_2(σ_0)` on `F_2/F_{2,2}` sends `x_0 ↦ x_0 x_1 x_0`, `x_1 ↦ x_0`, and its square is conjugation
  by `x_0 x_1` (by evaluation, `x_0⁻¹ = x_0` in the quotient).

## Layer 5: liftable mapping classes of cyclic covers of the sphere

### 5.1 Admissible tuples and the lifting criterion

For a finite abelian group `A` an **admissible `k`-tuple** is `(a_1, …, a_k) ∈ (A ∖ {0})^k` with
`Σ a_i = 0` generating `A`; it defines the regular cover of `S_{0,k}` given by
`H₁(S_{0,k}; ℤ) → A`, `x_i ↦ a_i`, and by filling the punctures a regular branched cover
`Σ → Σ_0 = S²` with deck group `A` (Ghaswala–Winarski, §1). Prove: tuples define equivalent covers
exactly when they differ by an automorphism of `A`; and (Ghaswala–Winarski, Lemma 2.1) a
homeomorphism of `Σ_0` preserving the branch set and inducing the permutation `σ` of the branch
points lifts exactly when there is `ψ ∈ Aut(A)` with `ψ(a_i) = a_{σ(i)}` for all `i`, from §0.2 and
the fact that surjections with equal kernels differ by an automorphism of the target; for
orientation-reversing homeomorphisms compose with `a ↦ −a`.

*Needs:* §0.2; Mathlib `QuotientGroup`; Mathlib `MulEquiv`.

**Checks.**
- The hyperelliptic cover is the tuple `(1, …, 1)` in `ℤ/2` with `k = 2g + 2`.
- The tuple `(1, 1, 3)` in `ℤ/5` is admissible (`1 + 1 + 3 = 5`), each branch point is totally
  ramified since each `a_i` generates `ℤ/5`, and Riemann–Hurwitz gives
  `χ(Σ) = 5·2 − 3·(5 − 1) = −2`, genus two (by evaluation).

### 5.2 Covers to which every homeomorphism lifts

Prove (Ghaswala–Winarski, Theorem 1.1, through their Lemma 2.2): for cyclic `A` and an admissible
`k`-tuple, every homeomorphism of `Σ_0` preserving the branch set lifts exactly when either there
is an isomorphism `δ : A ≅ ℤ/n` with `n ∣ k` and `δ(a_i) = 1` for all `i`, or `k = 2` and there is
`δ : A ≅ ℤ/n`, `n ≥ 3`, with `δ(a_1) = 1` and `δ(a_2) = −1`. Route: the necessity is
Ghaswala–Winarski's proof of Lemma 2.2 and Theorem 1.1, applying the criterion of §5.1 to
homeomorphisms realizing transpositions of branch points (SurfaceBundlesAndMappingClassGroupsOfSpheres
§1.1), with `Aut(ℤ/n) = (ℤ/n)ˣ` acting by multiplication; in the first case `Σ a_i = k·1 = 0` is
`n ∣ k`. Sufficiency is §5.1 with `ψ = id` in the first case and `ψ = −1` in the second.

*Needs:* §5.1; SurfaceBundlesAndMappingClassGroupsOfSpheres §1.1.

**Checks.**
- `(1, 1, 3)` in `ℤ/5` is neither: the `a_i` are not all equal and `k = 3`.
- `(1, −1)` in `ℤ/n` with `k = 2` gives `z ↦ z^n`, and the swap of `0` and `∞` lifts to `w ↦ 1/w`.

### 5.3 The symmetric mapping class group of a superelliptic cover

Prove (Ghaswala–Winarski, Theorem 1.3, correcting Birman–Hilden 1973, Theorem 5): for cyclic `A`, an
admissible tuple with `δ(a_i) = 1` for all `i` and `n ∣ k`, and `(n, k) ∉ {(2, 2), (2, 4), (3, 3)}`,
`SMod(Σ)/A ≅ Mod(Σ_0)`, from §5.2 and §2.3; the excluded pairs are exactly those with `Σ` of genus
at most one (TeichmullerGeometry §0.0g).

*Needs:* §2.3; §5.2; TeichmullerGeometry §0.0g.

**Checks.**
- `(n, k) = (2, 2g + 2)`, `g ≥ 2`, is §3.2.
- `(n, k) = (3, 6)`: `χ(Σ) = 3·2 − 6·2 = −6`, genus four (by evaluation).

## Scope and ownership

In scope: branched covers of surfaces with punctures, fibre-preserving homeomorphisms, lifting of
homeomorphisms and isotopies, the symmetric and liftable mapping class groups and the deck group,
the injectivity of deck groups into mapping class groups, the formulations of the Birman–Hilden
property, the unbranched theorem, the finite-order criterion for mapping classes fixing every curve,
the realization of finite subgroups and the Dehn–Nielsen–Baer injectivity for surfaces with marked
points, the isotopy projection property, Winarski's theorem and its regular, solvable and
unbranched corollaries, the symmetric section, the weak curve lifting property and the failure for
simple covers, hyperelliptic covers of closed surfaces and the genus-two presentation, the
hyperelliptic covers of discs and the braid group embeddings, Magnus' question, and the liftability
classification for cyclic covers of the sphere.

Not in scope, with owners:

- Mapping class groups with punctures, Dehn twists, the Birman exact sequence, capping, lifting
  homeomorphisms and twists to covers: MordellLawrenceVenkatesh Layer LV.5,
  MappingClassGroupsAndCanonicalRepresentations Layer 0, GeometricTopology §1.7.2. `Mod^±` of a
  space and punctures: SurfaceGroupCharacterVarieties §§2.1–2.3.
- Braid groups, half twists, Artin's theorem, `Mod(S_{0,n})` and the four-punctured sphere: the
  SurfaceBundlesAndMappingClassGroupsOfSpheres roadmap (Layers 1–3) and GeometricTopology §§4.2.8,
  4.12. Its §3.4, which proves the structure of `Mod(S_{0,4})` directly, is consistent with §3.4
  here and is not derived from it, since that roadmap is a supplier of this one.
- Nielsen realization, the Alexander method, the trivial automorphism kernel and the
  Dehn–Nielsen–Baer theorem for closed surfaces: TeichmullerGeometry §§0.5, 5.4, 5.5, 8.2; this
  roadmap owns the forms for surfaces with marked points that §§0.4, 1.2, 1.3 and 1.5 need, §1.3 by
  citing Kerckhoff's theorem for surfaces of finite type. For punctured surfaces
  MappingClassGroupsAndCanonicalRepresentations §0.2 gives the image of the Dehn–Nielsen–Baer map
  and SurfaceBundlesAndMappingClassGroupsOfSpheres §3.3 its injectivity on orientation-preserving
  classes in genus zero; the injectivity in general is §1.5. Uniformization: ComplexCurveModuli
  §0.4.
- Finite group actions on Riemann surfaces, signatures and generating vectors: the
  GroupActionsOnRiemannSurfaces roadmap.
- Not targets: a characterization of the covers with the Birman–Hilden property (open,
  Margalit–Winarski, Question 11.1); the identification of `SMod(S)` with the normalizer of `D` in
  `Mod(S)`; the index of `SMod(S_g)` in `Mod(S_g)` and the hyperelliptic Torelli group; the integral
  Burau representation and its image; Birman–Hilden theory for orbifolds and 3-manifolds; Heegaard
  splittings of branched covers of `S³` (Birman–Hilden 1975); the mapping class groups of
  nonorientable surfaces through orientation double covers.

## Exact supplier contracts

### From Mathlib

`IsCoveringMap`, `IsCoveringMap.liftHomotopy`, `IsCoveringMap.existsUnique_continuousMap_lifts`,
`IsCoveringMap.existsUnique_continuousMap_lifts_of_range_le`; `Homeomorph`; `FreeGroup`, `MulAut`,
`Subgroup.normalClosure`, `QuotientGroup`, `Monoid.CoprodI`, `Monoid.CoprodI.Word`;
`PresentedGroup`; `Subgroup.FiniteIndex`, `MulAction.stabilizer`; `Matrix.SpecialLinearGroup`,
`SpecialLinearGroup.SL2Z_generators`, `ModularGroup.S`, `ModularGroup.T`;
`BoundarylessManifold`, `EuclideanHalfSpace`, `Metric.sphere`.

### From Tau Ceti

`TauCeti.IsBranchedCover`, `TauCeti.IsBranchedCover.unique`, `TauCeti.IsBranchedCover.exists_degree`,
`TauCeti.IsLocalPowerAt`, `TauCeti.IsLocalPowerAt.unique`,
`TauCeti.IsLocalPowerAt.exists_ncard_inter_preimage_eq`; `TauCeti.AmbientIsotopy`,
`TauCeti.ambientIsotopicToIdSubgroup`, `TauCeti.AmbientMappingClassGroup`,
`TauCeti.homeomorphPreservingSet`, `TauCeti.restrictComplHomeomorph`,
`TauCeti.restrictComplAmbientMappingClassHom`; `TauCeti.eulerChar`, `TauCeti.FiniteCWType`;
`TauCeti.Orientable`; `TauCeti.BraidGroup`, `TauCeti.BraidGroup.sigma`,
`TauCeti.BraidGroup.strand`, `TauCeti.BraidGroup.strandSucc`;
`Homeomorph.alexanderIsotopyClosedBall`.

### From MordellLawrenceVenkatesh

Layer LV.5: §5.1 (surfaces of type `(g, b, p)`), §5.9 (mapping class groups with punctures and
boundary), §5.11 (Dehn twists), §5.21 (capping and forgetting points), §5.24 (lifting
homeomorphisms to covers, including branched covers away from the branch points), §5.25 (lifting
powers of Dehn twists).

### From MappingClassGroupsAndCanonicalRepresentations

§0.1 (presented surface groups and their peripheral loops), §0.2 (the image of the pure mapping
class group in the automorphisms of the surface group, and its Checks that no peripheral loop is
conjugate to its inverse), §0.4 (capping boundary circles, infinite order of boundary twists,
`Mod(Σ_{1,0,1}) ≅ SL₂(ℤ)`).

### From SurfaceBundlesAndMappingClassGroupsOfSpheres

§1.1 (marked points and punctures, realization of permutations), §1.3 (half twists,
`H_α² = T_{∂N}`), §1.4 (low-complexity groups), §2.2 (the free-group action and its Checks), §2.3
(Artin's theorem `B_n ≅ Mod(D_n)`), §2.4 (`Δ_n² ↦ T_{∂D}`), §3.2 (capping the disc, kernel
`⟨T_{∂D}⟩`, the presentation of `Mod(S_{0,n})`), §3.3 (Dehn–Nielsen–Baer in genus zero, which §1.5
generalizes), §3.4 (compared in Checks only).

### From GeometricTopology

§1.7.2 (mapping class groups of compact surfaces, twist conventions, Lickorish's generators,
`Mod(annulus) ≅ ℤ`), §4.2.8 (the Artin action `ρ_n`, Artin.A), §9.3 (pants decompositions and the
bigon criterion, item 7), §11.2.1 (smoothing of surfaces).

### From TeichmullerGeometry

§0.0d (Epstein's isotopy theorems for curves, his annulus lemma and `isotopicRel_of_homotopicRel`), §0.0g (branched
covers and the Riemann–Hurwitz formula), §0.5 (the trivial automorphism kernel and the centralizer
argument), §1.1 (complex structures from almost complex structures), §5.4 (`dehn_nielsen_baer` for
closed surfaces), §5.5 (the Alexander method on closed surfaces), §8.2 (Nielsen realization for
closed surfaces), §8.5 (the genus-two kernel).

### From ComplexCurveModuli

§0.4 (uniformization of finite-type surfaces by complete finite-area hyperbolic metrics).

### From FreeGroupsAndLimitGroups

§1.4 (maximal roots and their uniqueness in free groups), §1.5 (commuting elements of a free group
are powers of a common element), §6.2 (surface groups with boundary are free), §6.3 item 4 (closed
surface groups with `χ ≤ 0` are torsion-free).

## References

- J. S. Birman and H. M. Hilden, *On the mapping class groups of closed surfaces as covering
  spaces*, in *Advances in the theory of Riemann surfaces*, Ann. of Math. Studies 66 (1971),
  81–115. Cited through Margalit–Winarski, §4.
- J. S. Birman and H. M. Hilden, *On isotopies of homeomorphisms of Riemann surfaces*, Ann. of
  Math. (2) 97 (1973), 424–439; erratum, Ann. of Math. (2) 185 (2017). Cited through
  Margalit–Winarski, §§2, 7, 10, 11, and Ghaswala–Winarski, §1.
- C. Maclachlan and W. J. Harvey, *On mapping-class groups and Teichmüller spaces*, Proc. London
  Math. Soc. (3) 30 (1975), 496–512. Cited through Margalit–Winarski, Theorem 2.2.
- D. Margalit and R. R. Winarski, *Braid groups and mapping class groups: The Birman–Hilden
  theory*, Bull. London Math. Soc. 53 (2021), 643–659; cited version
  [arXiv:1703.03448v1](https://arxiv.org/abs/1703.03448v1), titled *The Birman–Hilden theory*:
  Theorems 2.1–2.3 (§2), Proposition 3.1 (§3), §4 (hyperelliptic covers and the genus-two
  presentation), §6 (braid groups), §7 (Magnus' question), §§9–10 (proofs), §11 (open questions,
  Question 11.1, the simple threefold cover).
- R. R. Winarski, *Symmetry, isotopy, and irregular covers*, Geom. Dedicata 177 (2015), 213–227;
  cited version [arXiv:1309.3650v1](https://arxiv.org/abs/1309.3650v1): Theorem 1.1, Proposition
  1.2, Theorem 1.3, §2.1 (definitions), §3, Propositions 4.1 and 4.2, Theorem 4.3, Lemmas 4.4 and
  4.5, §5.
- J. Aramayona, C. J. Leininger and J. Souto, *Injections of mapping class groups*, Geom. Topol. 13
  (2009), 2523–2541; cited version [arXiv:0811.0841](https://arxiv.org/abs/0811.0841): Proposition 3
  and Corollary 4 (§2).
- T. Ghaswala and R. R. Winarski, *Lifting homeomorphisms and cyclic branched covers of spheres*,
  Michigan Math. J. 66 (2017); cited version [arXiv:1607.06060v2](https://arxiv.org/abs/1607.06060v2):
  Theorem 1.1, Theorem 1.3, Lemmas 2.1 and 2.2.
- B. Perron and J.-P. Vannier, *Groupe de monodromie géométrique des singularités simples*, C. R.
  Acad. Sci. Paris Sér. I Math. 315 (1992), 1067–1070. Cited through Margalit–Winarski, §6.
- S. P. Kerckhoff, *The Nielsen realization problem*, Ann. of Math. (2) 117 (1983), 235–265,
  Theorem 5. Cited through Afton–Calegari–Chen–Lyman, Theorem 1.
- S. Afton, D. Calegari, L. Chen and R. A. Lyman, *Nielsen realization for infinite-type
  surfaces*, Proc. Amer. Math. Soc. 149 (2021), 1791–1799; cited version
  [arXiv:2002.09760v3](https://arxiv.org/abs/2002.09760v3): Theorem 1 (Kerckhoff's theorem for
  surfaces of finite type with negative Euler characteristic) and the introduction (the mapping
  class group as homotopy classes of all homeomorphisms; hyperbolic structures of finite volume).
- B. Farb and D. Margalit, *A Primer on Mapping Class Groups*, Princeton University Press, 2012:
  Proposition 2.8 (the Alexander method) and Theorem 8.8 (the Dehn–Nielsen–Baer theorem for
  punctured surfaces); Proposition 7.7 (deck transformations) and Theorem 9.2 (the hyperelliptic
  case), as cited by Winarski.
