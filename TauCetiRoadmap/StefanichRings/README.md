# Roadmap: Stefanich rings and the classes of their maps

**Summary.** Fix a regular cardinal κ. In the theory of Gestalten of Scholze and Stefanich, a Stefanich ring is a
sequence A = (A_0, A_1, A_2, …) in which A_n is a commutative algebra in the presentable n-categories `nPr` and each
term is the endomorphisms of the unit of the next, `A_n ≅ End_{A_{n+1}}(1)`. Stefanich rings form the colimit
`StRing` of the tower `CAlg(0Pr) → CAlg(1Pr) → CAlg(2Pr) → ⋯` in κ-compactly generated ∞-categories, and Gestalten,
the geometric objects of the theory, form its opposite. A commutative algebra C of `1Pr`, for instance the derived
∞-category `D(R)` of a commutative ring, gives the Stefanich ring `(End(1), C, Mod_C(1Pr), …)`. A map `f : A → B` has
relative algebras `(B/A)_n ∈ CAlg(A_{n+1})`, and five classes of maps organise the geometry: n-affine, n-prim,
n-proper, n-suave and n-étale. This roadmap makes these definitions for every regular κ over an arbitrary base, and
adds base change of relative algebras, κ-presented algebras, Gestalten of anima, the coalgebras of suave maps and
their limits, lowering the level of affineness, and two bridges.

The headline theorems are these; all assume κ uncountable.

- *Lowering the level of affineness.* A map of Gestalten that is (n + 1)-affine and n-prim and is a section of an
  (n + 1)-affine map is n-affine; hence the diagonal of an (n + 1)-affine map whose diagonal is n-prim is n-affine.
- *Limits of suave algebras.* Over every Stefanich ring A, the n-suave A-algebras are stable under κ-small limits,
  and for m ≥ n the coalgebra `(B/A)^!_m` of a limit is the colimit of the coalgebras.
- *Gestalten of anima.* Over every Gestalt X, the constant Gestalten of κ-small anima are 0-étale and 1-proper
  over X, and those of κ-small sets are 1-affine. If G is a nonzero finite abelian group and R a nonzero commutative
  ring in which the order of G is invertible, then over the Gestalt of `D(R)` the classifying anima `B^{n+1}(G)` is
  0-proper and not n-affine, so no single level of affineness covers all Stefanich rings.
- *The two-level classes.* For a stable commutative algebra V of `1Pr` and a κ-presented map `D(X) → D(Y)` of
  commutative algebras of V-linear categories, the map is 0-prim, 0-proper, 1-suave, 1-étale or 0-étale in the sense
  of AnalyticStacks if and only if the corresponding map of Gestalten is so here, and 0-suave there if and only if
  0-suave and 1-étale here.

RationalAnalyticPrismatization supplies Stefanich rings, Gestalten, the five classes and their stability and
ambidexterity for the uncountable κ it fixes. PresentableNCategories supplies `Pr^L_κ`, the tower `nPr`, the
existence of `StRing`, dualizable objects and the homotopy bicategories in which adjoints are taken.
EnhancedDerivedSheaves supplies commutative algebras and modules, descendable algebras, and the commutative
coalgebras and internal duals that describe suave maps. AnalyticStacks states two-level versions of the classes for algebras in
linear categories, which the last layer identifies with the ones here.

A guide to the layers below: Layer 0 makes the definitions, with κ-presented algebras and base change; Layer 1
proves the laws of the initial ring, limits, Gestalten of anima and shifting, with lemmas on presentable
2-categories and on local systems over connected anima; Layers 2, 3 and 4 define the five classes and add lowering
along sections, rigidity and the coalgebras of suave maps; Layer 5 lowers the level of affineness and computes the
Gestalten of anima; Layer 6 holds the bridges to the two-level classes of AnalyticStacks and to descendable algebras.

## Conventions

**Higher categories.** "∞-category" means a quasicategory (Mathlib `SSet.Quasicategory`) with the conventions of
EnhancedDerivedSheaves and PresentableNCategories: `Ani` and `Cat∞` are Tau Ceti `SSet.spaces` and
`SSet.catInfty`, commutative algebras and modules are those of EnhancedDerivedSheaves §E5:abstract.2, and
`Pr^L_κ = 1Pr`, `(n+1)Pr = Mod_{nPr}(1Pr)` and `κ-good` are those of PresentableNCategories §§0.2, 5.1. For
n ≥ 1 and `R ∈ CAlg(nPr)`, `Mod_R(nPr) = Mod_R(1Pr)` (PresentableNCategories §3.4), and for a Stefanich ring
the functor `Mod_{A_n}(nPr) → A_{n+1}` is the counit of the embedding `C ↦ Mod_C(nPr)` of
PresentableNCategories §5.2 at `A_{n+1}`, whose right adjoint takes `A_{n+1}` to `End_{A_{n+1}}(1) ≅ A_n`.
A commutative coalgebra of a symmetric monoidal ∞-category C is a commutative algebra of `Cᵒᵖ` with the opposite
symmetric monoidal structure (EnhancedDerivedSheaves §E5:abstract.6, *commutativeCoalgebras*).

**Two kinds of Hom.** For an object M of `nPr`, n ≥ 1, and objects X, Y of M, `Hom_M(X, Y)` is the object of
`(n−1)Pr` of PresentableNCategories §§3.5, 5.1, whose objects are the 1-cells `X → Y` of M. When M is moreover a
commutative algebra of `nPr`, its internal Hom, the right adjoint of `− ⊗ X : M → M` (PresentableNCategories §3.5
with C = D = M), is an object of M and is written `[X, Y]_M`; the internal dual is `X^* = [X, 1]_M`. The first is
the image of the second under the right adjoint of the unit map `(n−1)Pr → M`. Witness: for n = 1, `M = D(k)`,
`X = k` and `Y = k[1]`, `[X, Y]_M = k[1]` is a complex, while `Hom_M(X, Y) = Map_{D(k)}(k, k[1])` is the anima with
`π_1 = k` and no other homotopy.

**Derived ∞-categories of rings.** For a commutative ring R, `D(R)` is the enhanced derived ∞-category of
EnhancedDerivedSheaves (*enhancedDerived*, §E1.3), with the symmetric monoidal structure of the derived tensor
product (*derivedTensor_symmetricMonoidal*, §E5:abstract.4). It is compactly generated with
compact unit, and the derived tensor product of perfect complexes is perfect, so `D(R)` is a commutative algebra of
`1Pr` for every regular κ (PresentableNCategories §3.1 and its Checks, Layer 0 Examples). `Gest(D(R))` is its
Gestalt (§1.1).

**The cardinal.** κ is a regular cardinal of the fixed universe, as in PresentableNCategories (Conventions). A
statement marked *every regular κ* holds for all of them; every other theorem assumes κ uncountable. The notes
work with `κ = ℵ₁` and are read with "countably presented", "countable" and "ℵ₁-compact" replaced by
"κ-presented", "κ-small" and "κ-compact" (Gest, paragraph after Theorem 7.1, p. 60). No universe is enlarged.
RationalAnalyticPrismatization states Layer 0 for the uncountable regular cardinal fixed in its Conventions, on
which nothing there depends; its statements are cited here for every uncountable κ.

**Indexing.** `A_n ∈ CAlg(nPr)`; `A_0` is only a commutative monoid in anima. A map `f : A → B` has components
`f^*_{n−1} : A_n → B_n` for n ≥ 1, covariant in the rings despite the notation, with right adjoints
`f_{n−1,*}`, and `(B/A)_n = f_{n,*}(1) ∈ CAlg(A_{n+1})` for n ≥ 0. For a Gestalt X = Gest(A), `O(X)_n = A_n`, so
`O(X)_1` is the ∞-category of 1-sheaves on X. Witness: for X = Gest(D(k)), k a field, `O(X)_0` is the
multiplicative monoid of k, `O(X)_1 = D(k)` and `O(X)_2 = Mod_{D(k)}(1Pr)`; for `S = k[x]` and
`Y = Gest(D(S))`, `f^*_0 : D(k) → D(k[x])` is `− ⊗_k k[x]` and `(Y/X)_0 = k[x] ∈ CAlg(D(k))`, while
`(Y/X)_1 = D(k[x])` as a `D(k)`-linear ∞-category.

**Adjoints in `A_{m+1}`.** "A 1-morphism of `A_{m+1}` has a right (left) adjoint in `A_{m+1}`" means an adjunction
in the homotopy bicategory `h₂^κ(A_{m+1})` of PresentableNCategories §7.1, with Mathlib's
`CategoryTheory.Bicategory.Adjunction` and its order of composition, never an adjunction in the underlying
∞-category. It does not depend on the level kPr in which `A_{m+1}` is regarded (PresentableNCategories
§§7.1–7.2). For `A_{m+1} = Mod_V(1Pr)` it is a κ-good V-linear adjoint (PresentableNCategories §7.4), and for a
0-prim map it gives a colimit-preserving, κ-good, `O(X)_1`-linear right adjoint of pullback.

**Diagonals.** For `f : A → B`, `Δf : B ⊗_A B → B` is the multiplication; the iterated diagonals are
`Δ^{(0)}f = f` and `Δ^{(k+1)}f = Δ(Δ^{(k)}f)`. In Gestalten, `Δ^{(k)}` of `Y → X` is `Y → Y^{S^{k−1}/X}`, the
map to the cotensor with the (k − 1)-sphere over X, with `S^{−1} = ∅` (§3.3).

**Statement level.** The roadmap states definitions and theorems, each with its locator. The
inputs of the cited proof are listed on the *Needs:* line; a proof may take another route.

**Sources and locators.** Gest is Scholze's lecture notes *Geometry and higher category theory* (author copy,
February 2026; printed page equals PDF page). HA is Lurie's *Higher Algebra* (author version of 18 September 2017;
printed page equals PDF page). HTT is Lurie's *Higher Topos Theory* (author version of 9 April 2017), cited by printed
page. RC26a, Mat16, Gai15 and Ste23 are cited by their arXiv numbering (References).
Italic identifiers such as *IsDescendable* name targets of other roadmaps.

**Formal statements.** No headline theorem is statable at the pinned libraries, and
[Suggested.lean](Suggested.lean) states none. The pins have quasicategories, `Cat∞`, anima, symmetric monoidal
∞-categories, small limits and colimits and κ-filtered colimits in a quasicategory, and bicategories with their
adjunctions; they have no κ-compact objects, presentable ∞-categories, commutative algebras or module ∞-categories
in an ∞-category, which are the objects of EnhancedDerivedSheaves and PresentableNCategories that every statement
here uses.

## Layer 0: Stefanich rings, Gestalten and their maps

This layer names the ∞-category whose existence PresentableNCategories §5.3 proves, and defines maps, relative
algebras and the ∞-category of Stefanich algebras over a base.

### 0.1 Stefanich rings and Gestalten

*Every regular κ.* Define `StRing` as the colimit, formed in `Pr^L_κ`, of the tower
`CAlg(Ani) → CAlg(1Pr) → CAlg(2Pr) → ⋯` of the embeddings `C ↦ Mod_C(nPr)`; its existence, its description as
the limit of ∞-categories along `D ↦ End_D(1)`, and its description by sequences `(A_0, A_1, …)` with
`A_n ∈ CAlg(nPr)` and `A_n ≅ End_{A_{n+1}}(1)` are PresentableNCategories §5.3 (Gest Definitions 3.13 and 6.1,
pp. 28, 47). The term `A_0` is a commutative monoid in anima (Gest footnote 17, p. 47). Define the ∞-category of
Gestalten `Gest = StRingᵒᵖ`, write `Gest(A)` for the Gestalt of A and `O(X)_n = A_n` for X = Gest(A) (Gest
Definition 1.26, p. 14; §7.4, p. 65), so that a map of Gestalten Y → X is a map of Stefanich rings
`O(X) → O(Y)` and the slice `Gest_{/X}` is `(StRing_{O(X)/})ᵒᵖ`. For uncountable κ these are the ∞-category
`StRing`, the Gestalten and the rings `O(X)_n` of RationalAnalyticPrismatization §0.1.

- `StRing` is κ-compactly generated, each projection `A ↦ A_n` is right adjoint to the fully faithful insertion
  `CAlg(nPr) → StRing`, and the insertions are κ-good (PresentableNCategories §5.3).
- A Stefanich ring is determined by any tail `(A_n, A_{n+1}, …)` of its sequence, the earlier terms being
  iterated endomorphisms of units.

*Needs:* PresentableNCategories §§5.2–5.3; RationalAnalyticPrismatization §0.1 (the case of uncountable κ); for the
Check only, §5.5 (c) and PresentableNCategories §1.4 (Checks).

**Checks.**

- The tower's colimit is not the union of the `CAlg(nPr)`: the Stefanich ring of §5.5 (c), below, lies in the image of
  no insertion, as the colimit of PresentableNCategories §1.4 is larger than the union there.

### 0.2 Maps of Stefanich rings and relative algebras

*Every regular κ.* A map `f : A → B` of Stefanich rings is a compatible family of maps
`f^*_{n−1} : A_n → B_n` of `CAlg(nPr)`, n ≥ 1 (Gest, paragraph after Definition 6.1, p. 47, and footnote 18).
Each `f^*_{n−1}` preserves colimits, so it has a right adjoint `f_{n−1,*} : B_n → A_n`, which is lax symmetric
monoidal (GeneralizedCohomology §2.11) and induces `f_{n−1,*} : CAlg(B_n) → CAlg(A_n)`. Define the relative
algebras `(B/A)_n = f_{n,*}(1) ∈ CAlg(A_{n+1})`, n ≥ 0. Under the forgetful functor `CAlg(A_{n+1}) → CAlg(nPr)`,
right adjoint to the structure map `nPr → A_{n+1}` of `A_{n+1} ∈ CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}`
(PresentableNCategories §5.1), `(B/A)_n` maps to `B_n` (Gest p. 47). For uncountable
κ these are the maps and relative algebras of RationalAnalyticPrismatization §0.1; the statements below are added
here.

- Naturality: a map `B → B′` of A-algebras induces maps `(B/A)_n → (B′/A)_n` of `CAlg(A_{n+1})`, functorially;
  `(A/A)_n = 1`.
- Transitivity: for `A → B → C`, `(C/A)_n ≅ f_{n,*}((C/B)_n)` in `CAlg(A_{n+1})`, compatibly with the maps
  `(B/A)_n → (C/A)_n` given by naturality.
- The components `f^*_{n−1}`, their right adjoints and the relative algebras are functorial in f and compatible
  with composition.

*Needs:* §0.1; GeneralizedCohomology §2.11 (the right adjoint of a symmetric monoidal
functor is lax symmetric monoidal); EnhancedDerivedSheaves §E5:abstract.2 (*commutativeAlgebras*);
PresentableNCategories §§3.4, 5.1 (the structure maps); RationalAnalyticPrismatization §0.1 (the case of uncountable κ).

**Checks.**

- For commutative rings `R → S`, A = O(Gest(D(R))) and B = O(Gest(D(S))): `f^*_0 = − ⊗_R S`, its right adjoint is
  restriction, and `(B/A)_0 = S ∈ CAlg(D(R))`; reading `(B/A)_0` as `f_{0,*}` of the unit gives S, not R, which
  pins the direction of the index shift.
- For the identity, `(A/A)_n` is the unit of `A_{n+1}` for every n ≥ 0.

### 0.3 Stefanich algebras over a base

*Every regular κ:* for a Stefanich ring A, prove that `B ↦ ((B/A)_0, (B/A)_1, …)` identifies `StRing_{A/}` with the
limit of ∞-categories `CAlg(A_1) ← CAlg(A_2) ← ⋯` along the functors `R ↦ End_R(1)`, the transition at level
n being the composite of `CAlg(A_{n+1}) → CAlg(Mod_{A_n}(1Pr))` (right adjoint to `Mod_{A_n}(1Pr) → A_{n+1}`) and
`End(1) : CAlg(Mod_{A_n}(1Pr)) → CAlg(A_n)`; each transition has the left adjoint
`R ↦ (image of Mod_R(A_n) under Mod_{A_n}(1Pr) → A_{n+1})`. The limit is formed along accessible right adjoints
between presentable ∞-categories, so each projection `B ↦ (B/A)_{n−1}` to `CAlg(A_n)`, n ≥ 1, has a left adjoint
`CAlg(A_n) → StRing_{A/}`, compatible with the left adjoints of the transitions (PresentableNCategories §1.4).
These are the functors through which §2.1 defines n-affine algebras for every regular κ.

*κ uncountable:* for n ≥ 1 these left adjoints `CAlg(A_n) → CAlg(A_{n+1})` are fully faithful, the induced functor
`CAlg(A_n) → StRing_{A/}` is fully faithful and left adjoint to `B ↦ (B/A)_{n−1}`, and `StRing_{A/}` is the colimit
in `Pr^L_κ` of `CAlg(A_1) → CAlg(A_2) → ⋯`: this is Gest Proposition 6.2 (pp. 47–48) as RationalAnalyticPrismatization
§0.1 states it, cited here. Prove moreover:

- `StRing_{A/}` is κ-compactly generated, and each `CAlg(A_n) → StRing_{A/}` is κ-good.
- For A the initial Stefanich ring, the image `(∗, Ani, 1Pr, 2Pr, …)` of the initial object of `CAlg(Ani)` under
  the insertion, a left adjoint (PresentableNCategories §5.3, Checks), `A_n = (n−1)Pr` and this is the description
  of `StRing` in PresentableNCategories §5.3.

*Needs:* §§0.1–0.2; RationalAnalyticPrismatization §0.1 (Gest Proposition 6.2);
PresentableNCategories §§1.4, 3.3, 3.4, 4.1, 5.3 (with its Checks: the initial ring), 6.3.

**Checks.**

- For A = O(Gest(D(R))) and n = 1 the embedding sends a commutative R-algebra S to O(Gest(D(S))), and `S ↦ (B/A)_0` is
  the identity on such B.
- The embedding is not essentially surjective: for C = `Fun(Δ[1], D(R))` with the pointwise tensor product,
  B = O(Gest(C)) has `(B/A)_0 = End_C(1) = R` (the limit over Δ[1] of the constant diagram R), so the image of
  `(B/A)_0` is A itself, while `B_1 = C ≠ D(R)`.

### 0.4 κ-presented algebras

*Every regular κ.* Call a Stefanich A-algebra κ-presented when it is a κ-compact object of `StRing_{A/}`, and a
map of Gestalten κ-presented when the corresponding algebra is. For κ uncountable prove: for n ≥ 1 and
`R ∈ CAlg(A_n)`, the image of R in `StRing_{A/}` is κ-presented if and only if R is κ-compact in `CAlg(A_n)`,
if and only if the underlying object of R is κ-compact in `A_n` (Gest proof of Proposition 6.2, p. 48;
paragraph after Theorem 7.1, p. 60).

*Needs:* §0.3; PresentableNCategories §3.3.

**Checks.**

- For a field k and κ uncountable, `k[x]` over Gest(D(k)) is κ-presented, its underlying object `⊕_ℕ k` being a
  countable colimit of compact objects.
- For κ uncountable and `|I| ≥ κ`, `k[x_i : i ∈ I]` over Gest(D(k)) is not κ-presented: its underlying vector space
  has dimension `|I|` and is not κ-compact in `D(k)` (PresentableNCategories §5.5, Checks).

### 0.5 Base change

*Every regular κ.* For a map `g : A → C`, define base change `g^* : StRing_{A/} → StRing_{C/}`,
`B ↦ B ⊗_A C`, as the pushout; it is left adjoint to restriction along g. Construct the comparison maps
`g^*_m (B/A)_m → (B ⊗_A C/C)_m` of `CAlg(C_{m+1})`, m ≥ 0, adjoint under `g^*_m ⊣ g_{m,*}` to the map
`(B/A)_m → (B ⊗_A C/A)_m ≅ g_{m,*}(B ⊗_A C/C)_m` given by naturality and transitivity (§0.2). The notes
describe `B ⊗_A C` as the universal sequence of relative algebras obtained from the levelwise sequence
`(g^*_m (B/A)_m)_m` (Gest §6.2, p. 50). For κ uncountable, the comparison maps are equivalences for m ≥ n when B is
n-affine or n-prim over A (§§2.2 (ii), 3.2 (iii), below). For κ uncountable and n-suave B they are the canonical maps
into the internal duals of the base-changed coalgebras, equivalences at the levels m ≥ n at which `(B/A)^!_m` is
dualizable and not in general at m = n (§4.3, below).

- Base change is functorial in g and compatible with composition, and `id^*` is the identity.

*Needs:* §§0.2–0.3.

**Checks.**

- Pushouts are not computed levelwise. For A = O(Gest(D(k))), O(Gest(D(k[x]))) ⊗_A O(Gest(D(k[y]))) is
  O(Gest(D(k[x, y]))), whose 0-th term is the multiplicative monoid of `k[x, y]`. The pushout of the 0-th terms in
  commutative monoids in anima has `π_0` the monoid of products `p(x)q(y)`, and the comparison map misses `x + y`.

### Examples

- For commutative rings `R → S`, Gest(D(S)) → Gest(D(R)) is the map with relative algebras `(B/A)_0 = S`,
  `(B/A)_1 = D(S)`, `(B/A)_2 = Mod_{D(S)}(1Pr)`, …, commutative algebras of `D(R)`, `Mod_{D(R)}(1Pr)`,
  `Mod_{Mod_{D(R)}(1Pr)}(2Pr)`, … respectively.
- Over the initial ring, `StRing_{A/} = StRing`, and the embeddings of §0.3 are those of PresentableNCategories
  §5.3.

### Dependencies

PresentableNCategories §§1.4, 3.3–3.4, 4.1, 5.1–5.3, 5.5 (Checks, for the Check of §0.4), 6.3; GeneralizedCohomology
§2.11; EnhancedDerivedSheaves §E5:abstract.2; RationalAnalyticPrismatization §0.1; §5.5 (c) (for the Check of §0.1
only).

## Layer 1: Limits, shifting and lemmas on presentable 2-categories

### 1.1 The initial ring and the rings of commutative algebras of 1Pr

*Every regular κ.* Prove that `(∗, Ani, 1Pr, 2Pr, …)` is the initial Stefanich ring, so its Gestalt is the
final Gestalt, and that every Stefanich ring A receives compatible symmetric monoidal κ-good maps
`(n−1)Pr → A_n`, through which `A_n ∈ CAlg(nPr) = CAlg(1Pr)_{(n−1)Pr/}` (Gest p. 47; the sequence is the image of
the initial object of `CAlg(Ani)`, PresentableNCategories §5.3, Checks). For `C ∈ CAlg(1Pr)` define Gest(C) as
the Gestalt of the Stefanich ring `(End_C(1), C, Mod_C(1Pr), Mod_{Mod_C(1Pr)}(2Pr), …)`, the image of C under the
insertion of `CAlg(1Pr)`, which is fully faithful (Gest Remark 3.14, p. 28; PresentableNCategories §5.3 at
n = 1). For uncountable κ the initial ring, its maps `(n−1)Pr → A_n` and Gest(C) are laws of
RationalAnalyticPrismatization §0.1.

*Needs:* §0.1; PresentableNCategories §§3.4, 5.1, 5.3; RationalAnalyticPrismatization §0.1 (the case of uncountable
κ); for the Checks only, §1.6 and PresentableNCategories §0.2.

**Checks.**

- For C = Ani, the unit of `CAlg(1Pr)`, the ring is `(∗, Ani, 1Pr, 2Pr, …)`, so Gest(Ani) is the final Gestalt.
  For C = `1Pr` the ring is `((Ani^κ)^≃, 1Pr, 2Pr, …)`, whose 0-th term is the core of the κ-compact anima
  (`Map_{1Pr}(Ani, Ani)`, PresentableNCategories §0.2) and not Ani; it is the shift of the initial ring (§1.6, below).
- For C = `D(k)`, Gest(C) is the ring of the Conventions' witness, with first term `D(k)` and 0-th term the
  multiplicative monoid of k.

### 1.2 Limits of Stefanich rings and colimits of Gestalten

*Every regular κ.* Prove that `StRing` has small limits computed levelwise, `(lim_i B_i)_n = lim_i (B_i)_n` in
`CAlg(nPr)`, the limits in `CAlg(nPr)` being computed in `nPr` and in `1Pr` (PresentableNCategories §1.3); dually,
small colimits of Gestalten are computed levelwise on their rings (Gest §6.2, p. 50; proofs of Propositions 7.5
and 7.9, pp. 62, 65); for uncountable κ this is a law of RationalAnalyticPrismatization §0.1. For a base A, limits
in `StRing_{A/}` are computed in `StRing`, and `(lim_i B_i/A)_n = lim_i (B_i/A)_n` in `CAlg(A_{n+1})`.

- A Gestalt presented as a small colimit `colim_i Gest(B_i)` of Gestalten has ring `lim_i B_i`; no descent
  statement is needed to form it.
- Coproducts of Gestalten correspond to products of rings, `O(⊔_i X_i)_n = ∏_i O(X_i)_n`.

*Needs:* §0.1; PresentableNCategories §§1.3, 3.3, 5.3; EnhancedDerivedSheaves §E5:presentability.2
(*presentable_limit*); RationalAnalyticPrismatization §0.1 (the case of uncountable κ).

**Checks.**

- The empty limit is the terminal ring `(∗, 0, 0, …)`, with 0 the zero ∞-category (PresentableNCategories §5.3,
  Checks); its Gestalt ∅ is the initial Gestalt (Gest §8.2, p. 66).
- For κ uncountable, over A = O(Gest(D(k))) the limit of the A-algebras `O(Gest(D(k[t]/t^j)))`, j ≥ 1, has first term
  `lim_j D(k[t]/t^j)` along extension of scalars and relative algebra `(B/A)_0 = lim_j k[t]/t^j = k[[t]]`; the
  first term is not `D(k[[t]])`, as the module `k((t))` maps to zero in every `D(k[t]/t^j)`. Its Gestalt, the
  formal completion of the affine line at the origin, is used in the Checks of §§2.2 and 3.2.

### 1.3 Gestalten of κ-small anima

For a Gestalt X = Gest(A) and a κ-small anima K, define the constant Gestalt `K_X` as the colimit in `Gest_{/X}` of
the constant K-diagram at X (Gest §§8.3–8.5, p. 66). By §1.2 its ring has `O(K_X)_m = Fun(K, A_m)`, the limit of
the constant diagram, which for κ-small K is the functor ∞-category in `Cat∞` (PresentableNCategories §1.3). A map
of κ-small anima `φ : L → M` induces a map `L_X → M_X`, functorially.

- The ring map `O(M_X) → O(L_X)` is restriction along φ at every level, and the relative algebras are the right
  Kan extensions `(L_X/M_X)_m = φ_*(1) ∈ CAlg(Fun(M, A_{m+1}))`.
- For a κ-small set I, `O(I_X)_m = ∏_I A_m`, and `(⊔_j K_j)_X` is the coproduct of the `(K_j)_X` for every
  κ-small family.

*Needs:* §1.2; PresentableNCategories §1.3.

**Checks.**

- For X = Gest(D(ℚ)) and K = `B(ℤ/2)`, `O(K_X)_1 = Fun(B(ℤ/2), D(ℚ)) ≃ D(ℚ) × D(ℚ)` (the two characters of ℤ/2) and
  `(K_X/X)_0 = ℚ^{hℤ/2} = ℚ`, the unit: the relative algebra at level 0 does not see K.
- For K a point, `K_X = X`.

### 1.4 Local systems over κ-small anima in presentable 2-categories

This section states general facts about presentable 2-categories that PresentableNCategories does not state; it
belongs with that roadmap's Layers 1 and 7 (Scope and ownership).

Let N be an object of `2Pr` (PresentableNCategories §5.1) and `φ : L → M` a map of κ-small anima. Prove that
`Fun(M, N)`, the limit in `2Pr` of the constant M-diagram at N, is an object of `2Pr` with underlying ∞-category the
functor ∞-category; that restriction `φ^* : Fun(M, N) → Fun(L, N)` has a left adjoint `φ_!` and a right adjoint
`φ_*`, computed on each fibre by the colimit and the limit over the homotopy fibre of φ; and that there is an
equivalence `φ_! ≃ φ_*` under which, for every object x of `Fun(M, N)`, the counit `φ_!φ^* x → x` of `φ_! ⊣ φ^*` is
left adjoint in `h₂^κ(Fun(M, N))` to the unit `x → φ_*φ^* x` of `φ^* ⊣ φ_*` (Gest Theorem 3.4 and Example 3.5 (1κ)–(2κ),
p. 23, for N = `1Pr` and φ a map of sets; §§8.3–8.4, p. 66, where `1Pr` is used as κ-semiadditive).

- In particular N is pointed, and κ-small products and coproducts in N agree.
- The left and right adjoints are N-local: they commute with every morphism `N → N′` of `2Pr`, and with base change
  along pullback squares of κ-small anima.
- A 1-cell of `Fun(M, N)` has a right (left) adjoint in `h₂^κ(Fun(M, N))` if and only if each of its components has
  one in `h₂^κ N`, the transition maps of a local system over an anima being equivalences.

*Proof route.* For N = `1Pr` the colimit over a κ-small anima F of a local system of κ-compactly generated
∞-categories is the limit of the diagram of right adjoints (PresentableNCategories §1.4), which over an anima are
the inverses of the transition equivalences; so it is the limit of the same diagram in `Cat∞`, which is the limit
in `1Pr` for κ uncountable (PresentableNCategories §1.3). The colimit functor `Fun(F, C) → C` is then left adjoint
to the constant functor, both being κ-good. For a general N, `Fun(M, N) ≃ Fun(M, Ani) ⊗ N` (PresentableNCategories
§2.2), and for an object x of `Fun(M, N)` the `Fun(M, 1Pr)`-linear functor `c ↦ c ⊗ x` carries the unit to x and
the adjunctions of the case N = `1Pr` to those of x, through a pseudofunctor `h₂^κ(Fun(M, 1Pr)) → h₂^κ(Fun(M, N))`
(Mathlib `CategoryTheory.Pseudofunctor.mapAdjunction`). The functor `c ↦ c ⊗ x` preserves colimits and is
`1Pr`-linear, but it is κ-good only when x is κ-compact (for N = `1Pr`, M = ∗ and x = `Fun(I, Ani)` with `|I| ≥ κ`
it is not, PresentableNCategories §1.5, Examples), so the pseudofunctor is built here as PresentableNCategories §7.2
builds it for morphisms of `2Pr`, from the maps of internal Homs that PresentableNCategories §3.5 (first bullet) gives
for every linear colimit-preserving functor; these maps are morphisms of `1Pr`, hence κ-good, so they carry κ-compact
1-cells to κ-compact 1-cells.

*Needs:* PresentableNCategories §1.3 (κ-small limits in `Pr^L_κ` computed in `Cat∞`), §1.4 (colimits in `Pr^L_κ` as
limits along right adjoints), §1.5, §2.2 (the tensor product `Fun(K, Ani) ⊗ D ≃ Fun(K, D)`), §3.4 (module base change
in `Mod_C(Pr^L_κ)`), §3.5 (first bullet: the maps of internal Homs induced by a linear colimit-preserving functor),
§5.1, §§7.1–7.2, §7.4; Mathlib `CategoryTheory.Pseudofunctor.mapAdjunction`.

**Checks.**

- N = `1Pr`, M = ∗ and L a two-point set: `φ_!φ^* Ani = Ani × Ani`, the counit is the fold `(a, b) ↦ a ⊔ b` and the
  unit is the diagonal, and the fold is left adjoint to the diagonal, both functors being κ-good. The right adjoint
  of the diagonal, the product, does not preserve colimits, so the adjunction in the other order fails.
- The hypothesis that N is an object of `2Pr` is needed: `Ani` is an object of `1Pr` and not of `2Pr`, and in it
  `∗ ⊔ ∗ ≠ ∗ × ∗`, so products and coproducts of two objects differ.
- For N = `1Pr`, M = ∗ and L = `B(ℤ/2)`, the colimit and the limit of the constant diagram at Ani are both
  `Fun(B(ℤ/2), Ani)`, the transition functors being equivalences (PresentableNCategories §1.4).
- The uncountability of κ is needed. For κ = ℵ₀, N = `1Pr`, M = ∗ and L = `S¹`, a finite anima, the colimit of the
  constant diagram at Ani is `Fun(S¹, Ani)`, while the limit in `Pr^L_{ℵ₀}` is `Ind(Fun(S¹, Ani^ω))`, the
  Ind-completion of the limit of the compact objects (PresentableNCategories §1.3). The universal cover of S¹, the
  free ℤ-anima ℤ, is compact in `Fun(S¹, Ani)` and receives no map from a nonempty local system of compact anima, a
  finite set with a permutation having no equivariant map to ℤ with translation. So the limit is not the functor
  ∞-category and `φ_* ≠ φ_!`.

### 1.5 Full faithfulness on dualizable objects

For every Stefanich ring A and n ≥ 0, prove that the functor `Mod_{A_n}(nPr) → A_{n+1}` of the Conventions is fully
faithful on dualizable objects, and on κ-filtered colimits of dualizable objects; for κ uncountable, n ≥ 1 and
`R ∈ CAlg(A_n)`, `Mod_R(A_n)` is such a κ-filtered colimit, and it is dualizable when R is κ-compact (Gest Lemma
6.3, p. 49, and the paragraph after Definition 6.5, p. 51). This is PresentableNCategories §6.2 for the functor
whose right adjoint takes the unit to `End_{A_{n+1}}(1) ≅ A_n`, with PresentableNCategories §6.3 for module
categories.

*Needs:* §0.1; PresentableNCategories §§5.2, 6.2, 6.3.

**Checks.**

- For A = O(Gest(V)) with `V ∈ CAlg(1Pr)` and n = 1, `A_2 = Mod_V(1Pr)` and the functor is the identity.

### 1.6 Shifting

*Every regular κ.* For a Stefanich ring A define its shift σA by `(σA)_m = A_{m+1}`, regarded in `CAlg(mPr)`
through the forgetful functor `(m+1)Pr → mPr` (PresentableNCategories §5.1), for m ≥ 1, the 0-th term being the
endomorphisms of the unit. Prove that σ is an equivalence `StRing ≃ StRing_{σ𝟙/}` onto Stefanich rings under the
shift `σ𝟙 = (1Pr, 2Pr, …)` of the initial ring 𝟙, and that its n-fold iterate is an equivalence
`StRing ≃ StRing_{(nPr, (n+1)Pr, …)/}` (Gest Proposition 6.4, p. 49); for uncountable κ the n-fold shift is a law of
RationalAnalyticPrismatization §0.1.

- `(σB/σA)_m = (B/A)_{m+1}` for every map A → B and m ≥ 0, and σ preserves limits and pushouts.
- A map f is (n + 1)-affine, (n + 1)-prim, (n + 1)-proper, (n + 1)-suave or (n + 1)-étale if and only if σf is
  n-affine, n-prim, n-proper, n-suave or n-étale (the reduction "by shifting, n = 0" of Gest's proofs of
  Propositions 6.10, 6.21 and Lemma 6.15, pp. 53, 55, 58), for the classes defined in §§2.1, 3.1, 3.3, 4.2 and 4.4
  below, whose definitions use only Layer 0 and one another.

*Needs:* §§0.2–0.3, 1.1; the definitions of §§2.1, 3.1, 3.3, 4.2 and 4.4 (second bullet only);
PresentableNCategories §§3.4, 5.1, 7.1–7.2; RationalAnalyticPrismatization §0.1 (the case of uncountable κ).

**Checks.**

- For `C ∈ CAlg(1Pr)`, σ O(Gest(C)) = O(Gest(`Mod_C(1Pr)`)) with `Mod_C(1Pr) ∈ CAlg(2Pr) = CAlg(1Pr)_{1Pr/}`; for
  C = Ani this is `σ𝟙 = O(Gest(1Pr))`. O(Gest(C)) is 1-affine over 𝟙 (§2.1, below) and its shift is 0-affine over
  `σ𝟙`, with relative algebra `(O(Gest(C))/𝟙)_1 = C`, as the second bullet predicts.

### 1.7 Adjoints and κ-small limits and colimits in presentable 2-categories

This section states two general lemmas on presentable 2-categories that PresentableNCategories does not state; they
belong with its Layer 7 (Scope and ownership).

Let C be an object of `2Pr`, I a κ-small ∞-category and `X : I → C` a diagram, with limits and colimits formed in
the underlying ∞-category of C and adjoints taken in `h₂^κ C`. Prove:

- (a) If I is filtered with an initial object 0 and every `F_i : X_0 → X_i` has a right adjoint `F_i^R`, then
  `F : X_0 → colim_I X` has a right adjoint `F^R`, with `F^R F ≅ colim_i F_i^R F_i` in `End_C(X_0)` and unit the
  colimit of the units (Gest Lemma 6.11, p. 54).
- (b) If `F : Y → lim_I X` is a map such that every composite `F_i : Y → X_i` has a left adjoint `F_i^L`, then F has
  a left adjoint `F^L`, with `F^L F ≅ colim_{i ∈ Iᵒᵖ} F_i^L F_i` and counit the colimit of the counits (Gest
  Lemma 7.6 (i), pp. 62–63).
- (c) If `F : colim_I X → Y` is a map such that every composite `F_i : X_i → Y` has a right adjoint `F_i^R`, then F
  has a right adjoint `F^R`, with `F F^R ≅ colim_{i ∈ I} F_i F_i^R` and counit the colimit of the counits (Gest
  Lemma 7.6 (ii), p. 63).

*Needs:* PresentableNCategories §§1.3–1.4, 3.5, 7.1–7.4.

**Checks.**

- (c) for C = `1Pr`, I a two-point set, `X_1 = X_2 = Ani` and `F_i` the identity: `colim_I X = Ani × Ani`, F is the
  fold, `F^R` the diagonal, and `F F^R` sends a to `a ⊔ a`, the colimit of the two identities.
- (a) for C = `Mod_{D(k)}(1Pr)`, κ uncountable, `X_i = D(k[x_1, …, x_i])` along extension of scalars: the colimit is
  `D(k[x_1, x_2, …])` (PresentableNCategories §4.1, Checks), `F^R` is restriction and `F^R F = − ⊗_k k[x_1, x_2, …]`,
  the colimit of the `− ⊗_k k[x_1, …, x_i]`.

### 1.8 Local systems on connected anima

For a group G, regarded as a discrete grouplike monoid of anima, the classifying anima `B(G)` is its bar construction,
the geometric realization of the simplicial anima `[m] ↦ G^m`, pointed by `G^0 = ∗`; it is the nerve of G regarded as
a one-object groupoid (HA Examples 5.2.6.13 and 5.2.6.14, p. 874). An abelian group G is a grouplike E_k-monoid of
anima for every k ≥ 1; put `B^0(G) = G` and let `B^k(G)`, for k ≥ 1, be its k-fold bar construction, the pointed anima
with `π_i` trivial for i < k whose k-fold loop anima is G as an E_k-monoid (HA Theorem 5.2.6.10, p. 873), so that
`B^1(G) = B(G)`. Prove that B(G) is connected and `ΩB(G) ≃ G` as grouplike monoids, so that composition of loops at
the point of B(G) is the group law of G; that for G abelian and j ≥ 0, `ΩB^{j+1}(G) ≃ B^j(G)` as pointed anima, so that
`B^j(G)` is connected for j ≥ 1, with `π_j = G` and every other homotopy group trivial; and that for G countable and κ
uncountable, B(G) and every `B^j(G)` are κ-small.

Let κ be uncountable, V a commutative algebra of `1Pr`, K a connected κ-small anima with a point `e : ∗ → K`, and
`p : K → ∗`. Restriction along e and p has left adjoints `e_!`, `p_!` and right adjoints `e_*`, `p_*` on `Fun(K, V)`,
given by the pointwise formulas over comma ∞-categories, which over an anima are homotopy fibres:
`(e_!M)_x = colim_{Path(e, x)} M` and `(e_*M)_x = lim_{Path(x, e)} M`, each path anima being equivalent to the loop
anima `ΩK` of K at e. Write `ε : e_!1 → p^*1` for the map adjoint to the identity of `1 = e^*p^*1`. Prove:

- (i) `e^*` is conservative, `e_!M ≅ e_!1 ⊗ p^*M` for M in V, and every object of `Fun(K, V)` is a geometric
  realization of objects `e_!M`.
- (ii) If ε has a section, then `p_* = lim_K` is a retract of `e^*`, compatibly with their V-linear structures, so
  `p_* : Fun(K, V) → V` preserves colimits and κ-compact objects and is V-linear.
- (iii) If the fold map `colim_{ΩK} 1 → 1` is an equivalence of V, then ε is an equivalence, pullback
  `p^* : V → Fun(K, V)` is an equivalence, and the fold map `colim_K 1 → 1` is an equivalence.
- (iv) Let R be a commutative ring, V = `D(R)` and G a finite group whose order is invertible in R. For K = B(G),
  `e_!R` is the regular representation `R[G]`, ε is its augmentation, and `1 ↦ |G|⁻¹ Σ_{g ∈ G} g` is a section of ε;
  the fold map `colim_{B(G)} R → R` is an equivalence, so the reduced R-homology of B(G) vanishes. If G is
  nontrivial and R is nonzero, `R[G]` is not in the essential image of `p^*`, as every g ≠ 1 moves the basis
  element 1, so pullback `D(R) → Fun(B(G), D(R))` is not an equivalence. If G is moreover abelian, then for every
  j ≥ 1 the fold map `colim_{B^j(G)} R → R` is an equivalence, and for every j ≥ 2 pullback
  `D(R) → Fun(B^j(G), D(R))` is an equivalence.

*Proof route.* Classifying anima: the bar construction is an equivalence from grouplike monoids of anima onto the
pointed connected anima, with inverse Ω (HA Theorem 5.2.6.10 for k = 1, p. 873, with Example 5.2.6.13 and
Remark 5.2.6.12, p. 874), which gives that B(G) is connected and `ΩB(G) ≃ G`. For G abelian and j ≥ 1, `ΩB^{j+1}(G)`
has `π_i` trivial for i < j (HA Remark 5.2.6.17, p. 875), and its j-fold loop anima is G with the E_j-structure
restricted from the `E_{j+1}`-structure, the (j + 1)-fold cobar construction being the 1-fold one followed by the j-fold
one (proof of HA Theorem 5.2.6.15, p. 875); so HA Theorem 5.2.6.10 identifies it with `B^j(G)`. Taking loops
repeatedly computes the homotopy groups, which are G or trivial, and an anima all of whose homotopy sets are κ-small
is equivalent to a κ-small Kan complex when κ is uncountable (HTT Corollary 5.4.1.5, pp. 421–422). (i): a map of local
systems over a connected anima is an equivalence when it is one at e, the transition maps being equivalences; `e^*`
preserves colimits and is conservative, so it is monadic and the bar resolution presents every object as a geometric
realization of objects `e_!M`; the projection formula holds on fibres, the tensor product of V preserving colimits in
each variable. (ii): by (i), `e^*F` and `p_*F` are the V-valued mapping objects out of `e_!1` and `p^*1`, so a section
of ε exhibits the second as a natural V-linear retract of the first; a retract inherits preservation of colimits and
of κ-compact objects and V-linearity, and `e^*` preserves κ-compact objects because `e_*` is computed by limits over
the κ-small anima `ΩK`, which commute with κ-filtered colimits in V: mapping out of a κ-compact object c of V turns
both sides into the interchange for the anima `Map(c, −)` (EnhancedDerivedSheaves §E5:presentability.6), and these
functors detect equivalences, V being generated under colimits by its κ-compact objects (PresentableNCategories §0.1).
(iii): the fibre of ε at x is the fold map over `Path(e, x) ≃ ΩK`; if ε is an equivalence,
`Map(p^*M, p^*N) ≃ Map(e_!M, p^*N) ≃ Map(M, N)`, so `p^*` is fully faithful, and its essential image is closed under
colimits and contains every `e_!M ≅ p^*M`, hence is everything by (i); then `p_!` is inverse to `p^*`, and
`colim_K 1 = p_!p^*1 ≅ 1`. (iv): with s the section, `ε ∘ s` is the identity, and `p_!(s ∘ ε)` is the identity of
`p_!e_!R = R`, the coinvariants of `R[G]` being R through the augmentation and `s(ε(g)) = |G|⁻¹ Σ_{h ∈ G} h` having
augmentation 1; so `p_!ε` is an equivalence, and the fold map, its left inverse, is one too. The case j ≥ 2 follows
from (iii) by induction on j, as `ΩB^{j+1}(G) ≃ B^j(G)`.

*Needs:* PresentableNCategories §§0.1, 1.3; GeneralizedCohomology §2.11 (the pointwise formulas for Kan extensions);
EnhancedDerivedSheaves §E5:abstract.5 (*barrBeckLurie*), §E5:presentability.6 (*kappaFiltered_limit_interchange*);
for (iv), EnhancedDerivedSheaves §E1.3 (*enhancedDerived*), §E5:abstract.4 (*derivedTensor_symmetricMonoidal*).

**Checks.**

- The invertibility of `|G|` is needed in (iv): for R = 𝔽_2 and G = ℤ/2 the invariants of `𝔽_2[ℤ/2]` are spanned by
  `1 + g`, of augmentation 0, so ε has no section, and `colim_{B(ℤ/2)} 𝔽_2` has homology `𝔽_2` in every degree
  n ≥ 0, so the fold map is not an equivalence.

### Examples

- The formal completion of the affine line at the origin over Gest(D(k)) is the colimit of the Gestalten of the
  `k[t]/t^j` (§1.2, Checks); the classifying anima `B^{n+1}(ℤ/2)` over Gest(D(ℚ)) are constant Gestalten (§1.3).
- The terminal ring `(∗, 0, 0, …)` absorbs pushouts: `(∗, 0, 0, …) ⊗_A C` is terminal for every C, a symmetric
  monoidal functor out of the zero ∞-category existing only into the zero ∞-category.

### Dependencies

§0.1 (for §§1.1, 1.2 and 1.5, which need no other section of Layer 0) and §§0.2–0.3 (for §1.6); the definitions
of §§2.1, 3.1, 3.3, 4.2 and 4.4, which use only Layer 0 and one another (for the second bullet of §1.6);
PresentableNCategories §§0.1–0.2, 1.3–1.5, 2.2, 3.3–3.5, 4.1, 5.1–5.3, 6.2–6.3, 7.1–7.4; EnhancedDerivedSheaves
§§E1.3, E5:abstract.4–5, E5:presentability.2, E5:presentability.6; GeneralizedCohomology §2.11 (for §1.8);
RationalAnalyticPrismatization §0.1; Mathlib `CategoryTheory.Pseudofunctor.mapAdjunction`.

## Layer 2: n-affine maps

### 2.1 n-affine maps and affine truncation

*Every regular κ.* For a Stefanich ring A and n ≥ 0, call `B ∈ StRing_{A/}` n-affine when it lies in the essential
image of `CAlg(A_{n+1}) → StRing_{A/}` (§0.3), and a map of Gestalten n-affine when the corresponding algebra is (Gest
Definition 6.5, p. 50); for uncountable κ this is the n-affineness of RationalAnalyticPrismatization §0.2. For
`R ∈ CAlg(O(X)_{n+1})` write `Gest_X(R)` for the n-affine Gestalt over X that it defines, and for Y over X call
`Gest_X((O(Y)/O(X))_n)` the n-affine truncation of Y, with the map `Y → Gest_X((O(Y)/O(X))_n)` given by the adjunction
of §0.3 (Gest §7.4, p. 65, for the notation; the term is that of the proof of Proposition 8.1, p. 67, and of
Corollary 8.14, p. 74).

- For κ uncountable, B is n-affine if and only if, for every m ≥ n, the counit from the image of
  `Mod_{(B/A)_m}(A_{m+1})` under `Mod_{A_{m+1}}(1Pr) → A_{m+2}` to `(B/A)_{m+1}` is an equivalence of
  `CAlg(A_{m+2})`: B is recovered from `(B/A)_n` by passing to module categories inside A (Gest p. 51). The
  condition is an equivalence in `A_{m+2}`, not of underlying ∞-categories.
- Every n-affine map is (n + 1)-affine, `CAlg(A_{n+1}) → StRing_{A/}` factoring through `CAlg(A_{n+2})`; for κ
  uncountable and an n-affine Y over X, `Y = Gest_X((O(Y)/O(X))_n)`.

*Needs:* §§0.3, 1.5; RationalAnalyticPrismatization §0.2 (the case of uncountable κ).

**Checks.**

- The identity of A is n-affine for every n, with `(A/A)_n = 1`.
- Over Gest(D(R)), Gest(D(S)) for a commutative R-algebra S is 0-affine with relative algebra S, since
  `D(S) = Mod_S(D(R))`.
- Over the initial ring 𝟙, Gest(C) is 1-affine with relative algebra C for every `C ∈ CAlg(1Pr)`. Gest(Sp) is not
  0-affine: a 0-affine Stefanich ring over 𝟙 is the insertion of a commutative monoid M in anima, with first term
  `Mod_M(Ani)` (PresentableNCategories §5.3), in which the initial and terminal objects differ, while Sp is stable
  (PresentableNCategories §5.2, Checks).
- The empty Gestalt over 𝟙 is 1-affine, being Gest of the zero algebra of `1Pr`, and not 0-affine: its relative
  algebra `(∅/𝟙)_0` is the right adjoint of `Ani → 0` applied to the unique object, the point, which is the unit of
  `CAlg(Ani)`, so its 0-affine truncation is the final Gestalt, and over 𝟙 a 0-affine Gestalt is its 0-affine
  truncation, the insertion of `CAlg(Ani)` being fully faithful (PresentableNCategories §5.3). After base change to
  Gest(`Ani_∗`), pointed anima with the smash product, the empty Gestalt is still the zero ring and is 0-affine, the
  image of the zero algebra ∗ of `Ani_∗`, which is not the unit `S⁰` (Gest §8.2, p. 66).

### 2.2 Stability of n-affine maps

For κ uncountable, a Stefanich ring A and n ≥ 0, Gest Proposition 6.6 (p. 51) is RationalAnalyticPrismatization
§0.2, which this roadmap cites by the following parts:

- n-affine A-algebras are stable under all small colimits in `StRing_{A/}`;
- (i) if B is n-affine over A, then for every m ≥ n the functor `Mod_{(B/A)_m}(A_{m+1}) → B_{m+1}` is an equivalence
  of ∞-categories, hence in `Mod_{A_{m+1}}(1Pr)`;
- (ii) for every map `g : A → C` and n-affine A-algebra B, `B ⊗_A C` is n-affine over C, and the comparison maps
  `g^*_m (B/A)_m → (B ⊗_A C/C)_m` of §0.5 are equivalences for m ≥ n;
- (iii) for composable `f : A → B` and `g : B → C` with f n-affine, g is n-affine if and only if g ∘ f is.

Hence n-affine maps of Gestalten are stable under composition, base change, diagonals, retracts and limits of
Gestalten over a fixed base, as the laws of RationalAnalyticPrismatization §0.2 say.

*Needs:* RationalAnalyticPrismatization §0.2; §§0.5 (the comparison maps), 2.1.

**Checks.**

- For commutative rings, `R → S` and `R → T`: the base change of Gest(D(S)) to Gest(D(T)) has relative algebra
  `S ⊗^L_R T`, the derived tensor product.
- n-affine maps are not stable under colimits of Gestalten. The formal completion of the affine line over Gest(D(k))
  (§1.2) is a sequential colimit of 0-affine Gestalten, and it is not 0-affine: its relative algebra is `k[[t]]`, and
  `Mod_{k[[t]]}(D(k)) → lim_j D(k[t]/t^j)` sends `k((t))` to zero, so (i) fails.

### Examples

- For a field k, `Gest(D(k[x]))` over `Gest(D(k))` is 0-affine with relative algebra `k[x]`, and its diagonal is the
  0-affine map with relative algebra `k[x]` over `k[x, y]`.

### Dependencies

Layers 0–1; RationalAnalyticPrismatization §0.2; PresentableNCategories §5.2 (Checks) and §5.3 (for the Checks of
§2.1).

## Layer 3: n-prim and n-proper maps

### 3.1 n-prim maps

*Every regular κ.* For a map `f : A → B` of Stefanich rings and n ≥ 0, call f n-prim if for every m ≥ n + 1 the map
`f^*_{m−1} : 1 → (B/A)_m` of `A_{m+1}` has a right adjoint `f_{m−1,*}` in `A_{m+1}` (Gest Definition 6.9, p. 52); for
uncountable κ this is the n-primness of RationalAnalyticPrismatization §0.3, whose laws include the case κ
uncountable of the two statements below.

- Applying `Hom_{A_{m+1}}(1, −)` to such an adjunction gives the right adjoint of `f^*_{m−1} : A_m → B_m`, which is
  therefore colimit-preserving, κ-good and `A_m`-linear: the external right adjoint refines to an internal one. In
  particular, for a 0-prim map `f : Y → X` of Gestalten, `f^* : O(X)_1 → O(Y)_1` has a colimit-preserving, κ-good,
  `O(X)_1`-linear right adjoint `f_*` (Gest p. 52).
- Every n-prim map is (n + 1)-prim, the condition being asked at fewer levels.

*Needs:* §0.2; PresentableNCategories §§7.1–7.2 (adjunctions and whiskering in `h₂^κ`), §7.4;
RationalAnalyticPrismatization §0.3 (the case of uncountable κ); for the second Check only, §3.2.

**Checks.**

- The identity is n-prim for every n.
- The internal adjoint is stronger than the external one: for κ = ℵ₀, Gest(D(k[x])) over Gest(D(k)) is not 0-prim.
  The right adjoint of `− ⊗_k k[x]`, restriction, sends `k[x]` to `⊕_ℕ k`, which is not compact, so it is not
  ℵ₀-good (PresentableNCategories §7.4, Checks); for κ uncountable the map is 0-prim (§3.2, below).

### 3.2 Stability of n-prim maps

For κ uncountable, a Stefanich ring A and n ≥ 0, Gest Proposition 6.10 (pp. 52–53) is RationalAnalyticPrismatization
§0.3, which this roadmap cites by its parts (i)–(iv) below; the relative algebras of (ii) are proved here in the form
given:

- (i) a κ-presented n-affine A-algebra is n-prim;
- (ii) n-prim A-algebras are stable under κ-small filtered colimits in `StRing_{A/}`; prove that for m ≥ n the
  relative algebra of such a colimit is the colimit of the relative algebras in `CAlg(A_{m+1})` (the notes, and
  RationalAnalyticPrismatization §0.3 after them, print `CAlg(A_m)`; the proof forms
  `(B/A)_m = colim_i (B(i)/A)_m` for m ≥ n);
- (iii) for n-prim f and any `g : A → C`, the base change `C → B ⊗_A C` is n-prim and the right adjoints `f_{m,*}`
  commute with base change for m ≥ n; at the unit, the comparison maps `g^*_m (B/A)_m → (B ⊗_A C/C)_m` of §0.5 are
  equivalences for m ≥ n;
- (iv) composites of n-prim maps are n-prim.

*Needs:* RationalAnalyticPrismatization §0.3; §§0.4–0.5, 1.7 (a) (for the relative algebras in (ii)), 3.1.

**Checks.**

- For a field k, `G_a = Gest(D(k[x]))` over `Gest(D(k))` is κ-presented and 0-affine, hence 0-prim; `f_*` is
  restriction `D(k[x]) → D(k)`, which preserves colimits and is `D(k)`-linear (Gest §8.6, p. 67).
- (ii) concerns colimits of algebras, not limits. The formal completion of the affine line (§1.2) is the limit of the
  0-prim algebras `Gest(D(k[t]/t^j))` and is not 0-prim: the right adjoint of pullback on first terms sends `(M_j)` to
  `lim_j M_j`, which does not preserve the coproduct of countably many copies of the unit, since `lim_j ⊕_ℕ k[t]/t^j`
  contains the sequence `(t^i)_i`, which is not in `⊕_ℕ k[[t]]`.

### 3.3 n-proper maps and iterated diagonals

*Every regular κ.* Call f n-proper if all iterated diagonals `Δ^{(k)}f`, k ≥ 0, are n-prim (Gest Definition 6.12,
p. 54). For a map `Y → X` of Gestalten and a finite anima K write `Y^{K/X}` for the limit in `Gest_{/X}` of the
constant K-diagram at Y. For uncountable κ this is the n-properness of RationalAnalyticPrismatization §0.3.
Prove that `Δ^{(k)}` of `Y → X` is the map `Y → Y^{S^{k−1}/X}` for k ≥ 0, with `S^{−1} = ∅`,
by induction from `S^k = ∗ ⊔_{S^{k−1}} ∗`.

- n-proper maps are n-prim, and every n-proper map is (n + 1)-proper.

*Needs:* §§0.5, 1.2, 3.1; RationalAnalyticPrismatization §0.3 (the case of uncountable κ).

**Checks.**

- `Δ^{(1)}` is `Y → Y ×_X Y` and `Δ^{(2)}` is `Y → Y ×_{Y ×_X Y} Y = Y^{S¹/X}`; for Y = X every iterated diagonal is an
  identity.
- If the diagonal of f is an isomorphism, all its iterated diagonals are, and f is n-proper if and only if it is
  n-prim.

### 3.4 Stability of n-proper maps

For κ uncountable, a Stefanich ring A and n ≥ 0, Gest Proposition 6.13 (p. 55) is RationalAnalyticPrismatization
§0.3, which this roadmap cites by its parts:

- (i) a κ-presented n-affine A-algebra is n-proper;
- (ii) n-proper A-algebras are stable under κ-small colimits in `StRing_{A/}`;
- (iii) base changes of n-proper maps are n-proper;
- (iv) for composable `f : A → B`, `g : B → C` with f n-proper, g is n-prim (respectively n-proper) if and only if
  g ∘ f is.

*Needs:* RationalAnalyticPrismatization §0.3; §3.3.

**Checks.**

- `G_a` over `Gest(D(k))` is 0-proper by (i): its diagonal, the multiplication `k[x, y] → k[x]`, is again κ-presented
  and 0-affine (Gest §8.6, p. 67).

### 3.5 Lowering the level of affineness along a section

For a map `f : A → B` of Stefanich rings and n ≥ 0, prove: if f is (n + 1)-affine and n-prim, and there is an
(n + 1)-affine map `g : B → A` with `f ∘ g = id_B`, then f is n-affine (Gest Lemma 6.15, p. 55). In Gestalten:
a map `Y → X′` that is (n + 1)-affine and n-prim, and is a section of an (n + 1)-affine map `X′ → Y`, is n-affine.
The hypothesis that f is (n + 1)-affine follows from the last one by left cancellation (§2.2 (iii)), `f ∘ g = id_B`
being (n + 1)-affine; it is kept as the notes state it.

*Needs:* §§1.6, 2.1–2.2 ((i): pushforward along a 1-affine map is conservative), 3.1; for the Check only,
PresentableNCategories §7.4.

The lemma is applied to diagonals in §5.2, where the projection `Y ×_X Y → Y` is the section's retraction.

**Checks.**

- The hypothesis that f is n-prim cannot be dropped. Let X = Gest(D(k)) for a field k and X′ the 1-affine Gestalt
  over X of `C = Fun(Δ[1], D(k))` with the pointwise tensor product. Evaluations at 0 and at 1 are symmetric monoidal,
  κ-good and `D(k)`-linear, so they give sections `s_0, s_1 : X → X′` of the 1-affine map `X′ → X`, each 1-affine by
  §2.2 (iii). The right adjoint of evaluation at 1 is the constant diagram `M ↦ (M = M)`; its lax C-linear structure
  `G ⊗ (M = M) → (G(1) ⊗ M = G(1) ⊗ M)` is at the vertex 0 the map `G(0) ⊗ M → G(1) ⊗ M`, which is `0 → k` for G
  corepresented by the vertex 1 and M = k. So `s_1` is not 0-prim (PresentableNCategories §7.4), and it is not
  0-affine: its relative algebra is the unit `(k = k)` of C, so a 0-affine `s_1` would be an isomorphism, while
  evaluation at 1 is not an equivalence `C → D(k)`. The right adjoint of evaluation at 0 is `M ↦ (M → 0)`, strictly
  C-linear, and `s_0` is 0-affine, with relative algebra the idempotent algebra `(k → 0)` of C, whose module
  ∞-category is `D(k)`.

### 3.6 Rigid commutative algebras

*Every regular κ.* For `M ∈ CAlg(2Pr)` and `R ∈ CAlg(M)`, call R rigid in M if (i) the unit `1 → R` has a right
adjoint in M, and (ii) the multiplication `R ⊗ R → R` has a right adjoint in `Mod_{R ⊗ R}(M)`, an object of `2Pr`
(Gest Proposition 6.14 (i)–(ii), p. 55). For `M = A_2`, `R = (B/A)_1` and κ uncountable, (i) and (ii) are the
conditions of the rigidity criterion of RationalAnalyticPrismatization §0.3 (§3.7). This notion is distinct from the
rigid presentable stable ∞-categories of EnhancedDerivedSheaves §E5:presentability.4 (*IsRigid*), with which it is
compared as follows. For `M = Pr^L_{κ,st} = Mod_{Sp}(1Pr)` (PresentableNCategories §6.4) and `C ∈ CAlg(M)`, prove that
C is rigid in M if and only if the unit of C is compact, the mapping-spectrum functor `map_C(1, −) : C → Sp`, right
adjoint to the unit, preserves κ-compact objects, and the
multiplication of C has a colimit-preserving, κ-good right adjoint whose lax `C ⊗ C`-linear structure is strict
(PresentableNCategories §7.4). Consequently an *IsRigid* C whose two right adjoints preserve κ-compact objects is
rigid in M, and C rigid in M and dualizable as a presentable stable ∞-category is *IsRigid*. The notes compare with
Gaitsgory–Rozenblyum's rigidity in words only (Gest p. 55).

*Needs:* PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4; EnhancedDerivedSheaves §E5:presentability.4 (*IsRigid*,
*IsDualizablePresentable*), §E5:abstract.2.

**Checks.**

- For a field k and κ uncountable, `D(k[x])` is rigid in `Mod_{D(k)}(1Pr)`: the right adjoint of the unit is
  restriction, κ-good and `D(k)`-linear, and the right adjoint of `D(k[x, y]) → D(k[x])` is restriction along the
  multiplication, `D(k[x, y])`-linear and κ-good because `k[x] = k[x, y]/(x − y)` is a perfect `k[x, y]`-module.
- For C = `Fun(Δ[1], D(k))` with the pointwise tensor product, (i) holds and (ii) fails. The right adjoint of the unit
  is evaluation at 0, which is `D(k)`-linear and κ-good. The multiplication is restriction `δ^*` along the diagonal
  `δ : Δ[1] → Δ[1] × Δ[1]`, whose right adjoint `δ_*` sends F to `(a, b) ↦ F(max(a, b))`; it preserves colimits and
  κ-compact objects, but its lax linear structure `G ⊗ δ_*F → δ_*(δ^*G ⊗ F)` at (0, 1) is `G(0, 1) ⊗ F(1) → G(1, 1) ⊗ F(1)`,
  which for G corepresented by (1, 1) and F = 1 is `0 → k`. A definition asking only for a colimit-preserving right
  adjoint of the multiplication would call C rigid.

### 3.7 The rigidity criterion

For κ uncountable, a Stefanich ring A and a κ-presented 1-affine A-algebra B, B is 0-proper over A if and only if
`(B/A)_1` is rigid in `A_2` in the sense of §3.6 (Gest Proposition 6.14, p. 55). This criterion is
RationalAnalyticPrismatization §0.3, cited here.

*Needs:* RationalAnalyticPrismatization §0.3; §3.6.

**Checks.**

- Over X = Gest(D(k)), κ uncountable, the 1-affine Gestalt `Gest_X(Fun(Δ[1], D(k)))` is κ-presented, its algebra
  being κ-compact in `Mod_{D(k)}(1Pr)` (PresentableNCategories §§2.1, 3.3). It is 0-prim, since at level m = 1 the
  condition is (i) of §3.6 and at the levels m ≥ 2 it says that the map is 1-prim, which §3.2 (i) gives. It is not
  0-proper, by the second Check of §3.6, so its diagonal is not 0-prim: n-prim maps need not be n-proper.
- `Gest(D(k[x]))` over `Gest(D(k))` is 0-proper both by §3.4 (i) and by the criterion, through the first Check of
  §3.6.

### Examples

- κ-presented 0-affine maps such as `Gest(D(S)) → Gest(D(R))`, for a commutative R-algebra S whose underlying object
  is κ-compact in `D(R)` (for instance any countably generated algebra over a Noetherian ring R), are 0-proper;
  their `f_*` is restriction of scalars.

### Dependencies

Layers 0–2; RationalAnalyticPrismatization §0.3; PresentableNCategories §§2.1, 3.2–3.4, 6.4, 7.1–7.4;
EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.4.

## Layer 4: n-suave and n-étale maps and ambidexterity

### 4.1 Duals and adjoints in symmetric monoidal presentable n-categories

This section states a general fact about symmetric monoidal presentable n-categories that PresentableNCategories does
not state; it belongs with that roadmap's Layers 6 and 7 (Scope and ownership).

*Every regular κ.* Let n ≥ 2 and `M ∈ CAlg(nPr)`. For an object X of M write `X^* = [X, 1]_M` for the internal Hom of M
into the unit, an object of M (Conventions; PresentableNCategories §3.5 with C = D = M), and `Hom_M(X, Y)` for the
object of `(n−1)Pr` whose objects are the 1-cells `X → Y`. Prove that `X ↦ X^*` extends to a pseudofunctor (Mathlib
`CategoryTheory.Pseudofunctor`) from the 1-cell opposite of `h₂^κ M` (Mathlib `Bicategory.Opposite.bicategory`) to
`h₂^κ M`. It sends a 1-cell `F : X → Y`, a morphism of M, to the morphism `F^* : Y^* → X^*` adjoint to
`Y^* ⊗ X → Y^* ⊗ Y → 1`, the second map being the evaluation, and acts on 2-cells through the maps of objects of
`(n−1)Pr` `Hom_M(X, Y) → Hom_M(Y^* ⊗ X, Y^* ⊗ Y) → Hom_M(Y^* ⊗ X, 1) ≃ Hom_M(Y^*, X^*)` given by tensoring with `Y^*`,
composing with the evaluation and the tensor–Hom adjunction, with composition and units from PresentableNCategories
§3.5. An adjunction `F ⊣ G` of `h₂^κ M` gives, with the same unit and counit, the adjunction `G ⊣ F` of the 1-cell
opposite, in which G and F are read backwards; so `G^* ⊣ F^*` for all objects X, Y, dualizable or not (Mathlib
`CategoryTheory.Pseudofunctor.mapAdjunction`).

For dualizable objects X, Y of M (PresentableNCategories §6.1), prove that `X^*` is the dual `X^∨` and that passing
to duals gives an equivalence `Hom_M(X, Y) ≃ Hom_M(Y^∨, X^∨)` of objects of `(n−1)Pr`, compatible with composition
(reversing its order) and with identities and preserving κ-compact objects, hence a biequivalence (Tau Ceti
`TauCeti.Biequivalence`) from the full sub-bicategory of `h₂^κ M` on the dualizable objects to its 1-cell opposite.
Consequently a 1-cell `F : X → Y` between dualizable objects has a right adjoint G in `h₂^κ M` if and only if `F^∨`
has a left adjoint, and then `G^∨ ⊣ F^∨` (Gest, discussion after Definition 6.16, p. 56, and proof of Proposition
6.18, p. 57, which dualizes adjunctions under internal mapping to the unit with no dualizability hypothesis).

*Needs:* PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2; Tau Ceti `TauCeti.Biequivalence`; Mathlib
`Bicategory.Opposite.bicategory`, `CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Pseudofunctor`,
`CategoryTheory.Pseudofunctor.mapAdjunction`.

**Checks.**

- M = `1Pr` (an object of `CAlg(2Pr)`), X = Ani and Y = `Ani × Ani`, self-dual with evaluation
  `(a, b) ⊗ (c, d) ↦ (a × c) ⊔ (b × d)` (PresentableNCategories §6.1, Checks). The dual of the diagonal `Δ : Ani → Ani × Ani`
  is the fold `(a, b) ↦ a ⊔ b`, since `(a × x) ⊔ (b × x) = (a ⊔ b) × x`. Δ has the left adjoint ⊔, so the fold has the
  right adjoint Δ; Δ has no right adjoint in `h₂^κ(1Pr)`, the product not preserving colimits, and correspondingly the
  fold has no left adjoint L, which would satisfy `Map(L(∗), (a, b)) ≃ a ⊔ b`, impossible at a = b = ∗. A rule keeping
  the direction of adjunctions under duality would make Δ left adjoint to the fold, which fails.

### 4.2 n-suave maps and the coalgebras `(B/A)^!_m`

*Every regular κ.* For a map `f : A → B` of Stefanich rings and n ≥ 0, call f n-suave if for every m ≥ n + 1 the map
`f^*_{m−1} : 1 → (B/A)_m` of `A_{m+1}` has a left adjoint `f_{m−1,♯}` in `A_{m+1}`, and, writing
`(B/A)^!_m = f_{m♯}(1) ∈ A_{m+1}` for m ≥ n (the value at the unit of the functor `B_{m+1} → A_{m+1}` that `f_{m♯}`
induces on `Hom(1, −)`), the natural map `f_{m−1,!} : (B/A)^!_m → 1`, the counit at the unit, has a right adjoint
`f^!_{m−1}` in `A_{m+1}` for every m ≥ n + 1 (Gest Definition 6.16, p. 56); for uncountable κ this is the
n-suaveness of RationalAnalyticPrismatization §0.4.

- `(B/A)^!_m` is a commutative coalgebra of `A_{m+1}`, the functor `f_{m♯} : B_{m+1} → A_{m+1}` being left adjoint to
  the symmetric monoidal functor `f^*_m`, so that its opposite is lax symmetric monoidal for the opposite structures
  (EnhancedDerivedSheaves §E5:abstract.6, *oplaxLeftAdjoint*). Its internal dual `[(B/A)^!_m, 1]_{A_{m+1}}` is
  `(B/A)_m` as a commutative algebra (EnhancedDerivedSheaves §E5:abstract.6, *internalDualLax*), the counit
  dualizing to the unit `1 → (B/A)_m` (Gest p. 56): `f_{m♯}` is `A_{m+1}`-linear, so
  `Map(V, [(B/A)^!_m, 1]) ≃ Map(f_{m♯}(f^*_m V), 1) ≃ Map(f^*_m V, 1) ≃ Map(V, f_{m,*}1)` for V in `A_{m+1}`.
- If `(B/A)^!_m` is dualizable, the counit `(B/A)^!_m → 1` has a right adjoint in `A_{m+1}` if and only if the unit
  `1 → (B/A)_m` has a left adjoint there (§4.1). Without dualizability a right adjoint of the counit still dualizes
  to a left adjoint of the unit (§4.1, for all objects), so the first condition is the stronger one (Gest p. 56).
- Every n-suave map is (n + 1)-suave.

*Needs:* §§0.2, 4.1; PresentableNCategories §§3.5, 7.1–7.4; EnhancedDerivedSheaves §E5:abstract.2
(*commutativeAlgebras*), §E5:abstract.6 (*commutativeCoalgebras*, *oplaxLeftAdjoint*, *internalDualLax*: the
coalgebra and its dual); RationalAnalyticPrismatization §0.4 (the case of uncountable κ); for the third Check only,
§§0.4, 2.1, 3.4 and 4.7.

**Checks.**

- The identity is n-suave for every n, with `(A/A)^!_m = 1` and the counit the identity.
- `G_a = Gest(D(k[x]))` over `Gest(D(k))` (Gest §8.6, p. 67) is not 0-suave, as RationalAnalyticPrismatization
  §0.4 (Checks) also finds: at m = 1 the unit is `− ⊗_k k[x] : D(k) → D(k[x])`, which does not preserve the product
  `∏_ℕ k`, as `(∏_ℕ k) ⊗_k k[x] ≠ ∏_ℕ k[x]`, so it has no left adjoint.
- For κ uncountable, `Gest(D(k × k))` over `Gest(D(k))` is 0-suave: at m = 1 the unit is the diagonal
  `D(k) → D(k) × D(k)`, with left adjoint the sum, so `(B/A)^!_0 = k ⊕ k`, the coalgebra whose dual is the algebra
  `(B/A)_0 = k × k`. The map is κ-presented and 0-affine, hence 0-proper (§3.4) and 1-étale (§4.7, below), which gives
  the conditions at m ≥ 2 and `(B/A)^!_1 ≅ (B/A)_1 = D(k) × D(k)`, a dualizable object; by the second bullet the counit
  condition at m = 1 is then the existence of the sum.

### 4.3 Stability of n-suave maps

For κ uncountable, a Stefanich ring A and n ≥ 0, Gest Proposition 6.18 (p. 57) is RationalAnalyticPrismatization
§0.4, which this roadmap cites by its parts:

- (i) for n-suave f and any `g : A → C`, the base change `C → B ⊗_A C` is n-suave and `f_{m♯}` commutes with base
  change for m ≥ n, so that the maps `g^*_m (B/A)^!_m → (B ⊗_A C/C)^!_m` of `C_{m+1}` are equivalences for m ≥ n;
- (ii) composites of n-suave maps are n-suave.

Prove moreover, for n-suave f, any g and m ≥ n:

- the equivalences of (i) are equivalences of commutative coalgebras, `g^*_m` being symmetric monoidal and the
  coalgebra structures those of §4.2;
- the relative algebras of the base change are the internal duals, `(B ⊗_A C/C)_m ≅ [g^*_m (B/A)^!_m, 1]_{C_{m+1}}`
  (§4.2 for the base change), and under this identification and that of §4.2 for f the comparison map of §0.5 is the
  canonical map `g^*_m [(B/A)^!_m, 1]_{A_{m+1}} → [g^*_m (B/A)^!_m, 1]_{C_{m+1}}` (Gest proof of Proposition 6.18,
  pp. 57–58). It is an equivalence when `(B/A)^!_m` is dualizable, as for m ≥ n + 1 when Δf is n-suave too (§4.7,
  below), and need not be one otherwise (Checks).

*Needs:* RationalAnalyticPrismatization §0.4; §§0.5, 4.2; EnhancedDerivedSheaves §E5:abstract.6
(*commutativeCoalgebras*, *oplaxLeftAdjoint*: the coalgebra structures and their naturality); for the Check only,
§§1.3, 4.5 (ii) and 5.3 (a) and PresentableNCategories §§1.5, 6.1.

**Checks.**

- The comparison map need not be an equivalence at m = n. Over X = Gest(D(ℚ)), κ uncountable, the constant
  Gestalt `ℕ_X` is 0-suave over X (§5.3 (a), below), with `(ℕ_X/X)_0 = ∏_ℕ ℚ` (§1.3) and `(ℕ_X/X)^!_0 = ⊕_ℕ ℚ`, the sum
  being the left adjoint of the diagonal `D(ℚ) → ∏_ℕ D(ℚ)`. For g the map to `Gest(D(ℚ[x]))`, the base change is
  the constant Gestalt ℕ over `Gest(D(ℚ[x]))` (§4.5 (ii), below), with relative algebra
  `∏_ℕ ℚ[x] = [⊕_ℕ ℚ[x], ℚ[x]]`, while `g^*_0 (∏_ℕ ℚ) = (∏_ℕ ℚ) ⊗_ℚ ℚ[x]` consists of the sequences of
  polynomials of bounded degree, so the comparison map misses `(x^i)_i`. At m = 1 it is an equivalence:
  `(ℕ_X/X)^!_1 = ⊕_ℕ D(ℚ) = ∏_ℕ D(ℚ)` is dualizable in `Mod_{D(ℚ)}(1Pr)` (PresentableNCategories §§1.5, 6.1).

### 4.4 n-étale maps

*Every regular κ.* Call f n-étale if all iterated diagonals `Δ^{(k)}f`, k ≥ 0, are n-suave (Gest Definition 6.19,
p. 58); for uncountable κ this is the n-étaleness of RationalAnalyticPrismatization §0.4.

- n-étale maps are n-suave, and every n-étale map is (n + 1)-étale.

*κ uncountable:* for a Stefanich ring A and n ≥ 0, base changes of n-étale maps are n-étale, and for composable
`f : A → B`, `g : B → C` with f n-étale, g is n-suave (respectively n-étale) if and only if g ∘ f is: this is Gest
Proposition 6.20 (p. 58) as RationalAnalyticPrismatization §0.4 states it, cited here.

*Needs:* §§3.3, 4.2; RationalAnalyticPrismatization §0.4.

### 4.5 Limits of n-suave algebras

For a Stefanich ring A and n ≥ 0, prove (Gest Proposition 7.5, p. 62):

- (i) n-suave A-algebras are stable under κ-small limits in `StRing_{A/}`, and for m ≥ n the coalgebra of a limit is
  the colimit of the coalgebras, `(lim_i B(i)/A)^!_m ≅ colim_{i ∈ Iᵒᵖ} (B(i)/A)^!_m` as commutative coalgebras of
  `A_{m+1}`;
- (ii) for every `g : A → C`, base change `− ⊗_A C` preserves κ-small limits of n-suave A-algebras.

*Needs:* §§1.2, 1.7 (b)–(c) (the left adjoint into the limit and the right adjoint of the counit out of the
colimit), 4.2–4.3; EnhancedDerivedSheaves §E5:abstract.6 (*commutativeCoalgebras*).

**Checks.**

- The empty limit is the zero ring, so the empty Gestalt is 0-suave over every base, with `(∅/X)^!_m` the initial
  object; its diagonals are isomorphisms, so it is 0-étale (Gest §8.2, p. 66).
- For the product `A × A` of two copies of A, `(A × A/A)^!_m = 1 ⊔ 1`, which for m ≥ 1 is also `1 × 1` (§1.4).

### 4.6 Linear adjoints preserve dualizable objects

Let `f^* : C → D` be a map of commutative algebras of *PrL* (EnhancedDerivedSheaves §E5:presentability.2) with a
C-linear left adjoint `f_♯` and a C-linear right adjoint `f_*`. Prove that `f_♯` and `f_*` preserve dualizable
objects, and that `(f_♯ N)^∨ ≅ f_*(N^∨)` for dualizable N (Gest Lemma 6.22, p. 59).

*Needs:* PresentableNCategories §6.1; EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.2;
GeneralizedCohomology §2.11.

**Checks.**

- For `f^* : D(k) → D(k × k) = D(k) × D(k)`, `f_♯ = f_* = ⊕` sends pairs of perfect complexes to perfect complexes.
- The left adjoint is needed: `D(k) → D(k[x])` has the `D(k)`-linear right adjoint restriction and no left adjoint
  (§4.2, Checks), and restriction sends the dualizable `k[x]` to `⊕_ℕ k`, which is not dualizable.

### 4.7 Ambidexterity for Stefanich rings

For κ uncountable, a map `f : A → B` of Stefanich rings and n ≥ 0, Gest Proposition 6.21 (p. 58) is
RationalAnalyticPrismatization §0.4, which this roadmap cites by its parts:

- (i) if f and Δf are n-prim, then f is (n + 1)-suave; in particular n-proper maps are (n + 1)-étale;
- (ii) if f and Δf are n-suave, then f is (n + 1)-prim; in particular n-étale maps are (n + 1)-proper;
- under either hypothesis, `f_{m♯} ≅ f_{m,*}` as 1-morphisms `(B/A)_{m+1} → 1` of `A_{m+2}` for m ≥ n + 1, and this
  functor preserves dualizable objects (with Gest Lemma 6.22, stated in general in §4.6).

The unit of `B_{m+1}` being dualizable, `(B/A)^!_m ≅ (B/A)_m` is then dualizable for m ≥ n + 1.
RationalAnalyticPrismatization §0.4 derives the proposition from the ambidexterity criterion of Gest Proposition 4.4,
which PresentableNCategories §8.2 states for objects of `nPr`, n ≥ 3. This is not the ambidexterity of limits and
colimits in `nPr` (PresentableNCategories, Conventions).

*Needs:* RationalAnalyticPrismatization §0.4; §§3.1, 3.3, 4.2, 4.4, 4.6.

**Checks.**

- `G_a` over `Gest(D(k))` is 0-proper (§3.4), hence 1-étale, and at m = 1 restriction
  `Mod_{D(k[x])}(1Pr) → Mod_{D(k)}(1Pr)` is both right and left adjoint to extension of scalars (Gest Corollary 4.6,
  p. 32; PresentableNCategories §8.2, Examples). At m = 0 the identification fails: `f_{0,*}` is restriction, while
  `f^*_0` has no left adjoint (§4.2), so the range m ≥ n + 1 cannot be lowered.
- The identity is 0-proper and 0-étale, with `f_{m♯} = f_{m,*}` the identity at every level.

### Examples

- Over `Gest(D(k))`, the affine line `G_a` is 0-affine, 0-proper and 1-étale (Gest §8.6, p. 67) and not 0-suave
  (§4.2, Checks); `Gest(D(k × k))` is 0-affine, 0-proper and 0-étale; the empty Gestalt is 0-affine and 0-étale (Gest
  §§8.1–8.3, p. 66).

### Dependencies

Layers 0–3; §5.3 (a) (for the Check of §4.3 only); RationalAnalyticPrismatization §0.4; PresentableNCategories
§§1.5, 3.5, 5.1, 6.1, 7.1–7.4, 8.2; EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.6, E5:presentability.2;
GeneralizedCohomology §2.11 (for §4.6); Tau Ceti `TauCeti.Biequivalence`; Mathlib `Bicategory.Opposite.bicategory`,
`CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Pseudofunctor`, `CategoryTheory.Pseudofunctor.mapAdjunction`.

## Layer 5: Levels of affineness and Gestalten of anima

### 5.1 1-affine maps

*Every regular κ.* A map is 1-affine when it is n-affine for n = 1 (§2.1): for κ uncountable, B is 1-affine over A
if and only if, for every m ≥ 1, the image of `Mod_{(B/A)_m}(A_{m+1})` in `A_{m+2}` is `(B/A)_{m+1}`, an equivalence of
commutative algebras of `A_{m+2}` and not only of underlying ∞-categories (Gest Definition 6.5 with n = 1 and the
reformulation on p. 51). The condition is asked at every level m ≥ 1. The notion of the literature, for prestacks and
DG categories, is a statement at the level of 2-categories alone, corresponding to m = 1 (Gest Warning 6.8, p. 51;
Gai15 Definition 1.3.7, p. 13).

- For κ uncountable and a 1-affine B over A, `B_{m+1} ≃ Mod_{(B/A)_m}(A_{m+1})` for every m ≥ 1 (§2.2 (i)), and
  1-affine maps are stable under composition, base change, diagonals and limits of Gestalten over a fixed base (§2.2).

*Needs:* §§2.1–2.2.

**Checks.**

- Over X = Gest(V), `V ∈ CAlg(1Pr)`, the 1-affine Gestalt of `C ∈ CAlg(Mod_V(1Pr))` has `O_2 = Mod_C(1Pr)`; for C = V it is X.

### 5.2 Diagonals and the level of affineness

For a map `f : Y → X` of Gestalten and n ≥ 0, prove: if f is (n + 1)-affine and Δf is n-prim, then Δf is n-affine
(Gest Proposition 8.1 (1), p. 67). In particular, if f is n-proper and (n + 1)-affine, then Δf is n-affine.

*Needs:* §§2.2, 3.1, 3.3, 3.5.

### 5.3 Gestalten of κ-small anima

For a Gestalt X = Gest(A) and a map `φ : L → M` of κ-small anima, prove (Gest §§8.3–8.5, p. 66):

- (a) `L_X → M_X` (§1.3) is 0-suave, with `(L_X/M_X)^!_m = φ_!(1)` in `Fun(M, A_{m+1})` for m ≥ 0;
- (b) for κ-small anima `L → M ← L′`, the map `(L ×_M L′)_X → L_X ×_{M_X} L′_X` is an isomorphism;
- (c) `L_X → M_X` is 0-étale, hence 1-proper;
- (d) for X = Gest(V) with `V ∈ CAlg(1Pr)`, `L_X → M_X` is 0-prim if and only if, for every point of M with
  homotopy fibre F of φ, the limit functor `lim_F : Fun(F, V) → V`, right adjoint to pullback, preserves colimits and
  κ-compact objects and is V-linear.

The notes assert (a)–(c) for countable sets and anima and deduce them from the topos-theoretic Corollary 7.8, which is
outside this roadmap; here (a) follows from §1.4 at the levels `A_{m+1}`, m ≥ 1, which are objects of `2Pr`, (b) from
the base change of 0-suave maps (§4.3 (i)), the duality of §4.2 and §0.3, and (c) from (a), (b) and §4.7 (ii).

*Needs:* §§0.3, 1.3–1.4, 4.2–4.4, 4.7; PresentableNCategories §7.4.

**Checks.**

- For L = ∅ and M = ∗, `L_X` is the empty Gestalt, 0-étale as in §4.5.
- Over the initial ring 𝟙 = O(Gest(Ani)), a two-point set is 0-étale and 1-proper but not 0-prim: by (d), the right
  adjoint of the diagonal `Ani → Ani × Ani` is the product, which does not preserve colimits. So 0-étale maps need not
  be 0-proper.
- For φ = id, (a)–(c) give the identity of X.

### 5.4 Finite and κ-small sets

For a Gestalt X = Gest(A) and a κ-small set I, prove (Gest §§8.3–8.4, p. 66): if `A_1` is κ-semiadditive (κ-small
products and coproducts in `A_1` agree), then `I_X` is 0-affine over X with relative algebra `∏_I 1 = ⊕_I 1`; for
finite I, semiadditivity of `A_1` suffices. In every case `I_X` is 1-affine over X.

The 1-affineness follows from the first statement through shifting (§1.6), since `σI_X = I_{σX}` and the first term
`A_2` of σA is κ-semiadditive (§1.4); the first statement uses the splitting of modules over `⊕_I 1` by its
idempotents (PresentableNCategories §6.3, Checks, for two factors).

*Needs:* §§1.3–1.4, 1.6, 2.1–2.2; PresentableNCategories §§1.5, 6.3.

**Checks.**

- Over `Gest(D(k))` finite sets are 0-affine, with relative algebra `k^I`.
- Over `Gest(D(ℚ))` the countable set ℕ is 1-affine and not 0-affine. Its relative algebra is `∏_ℕ ℚ`, and the
  comparison `Mod_{∏_ℕ ℚ}(D(ℚ)) → ∏_ℕ D(ℚ)` of §2.2 (i) sends `(∏_ℕ ℚ)/(⊕_ℕ ℚ)` to zero, every idempotent `e_j`
  killing it. `D(ℚ)` is semiadditive and not κ-semiadditive.
- Over the initial ring, a two-point set is not 0-affine: its relative algebra is `∗ × ∗ = ∗`, the unit of
  `CAlg(Ani)`, so its 0-affine truncation is the final Gestalt; Ani is not semiadditive.

### 5.5 Classifying anima of finite abelian groups

Let G be a nonzero finite abelian group, with classifying anima `B^j(G)` (§1.8), and R a nonzero commutative ring in
which `|G|` is invertible, and work over X = Gest(D(R)). Prove (Gest §8.5, pp. 66–67):

- (a) for every n ≥ 0, `B^{n+1}(G)_X → X` is 0-proper;
- (b) for every n ≥ 0, `B^{n+1}(G)_X` is not n-affine over X;
- (c) the disjoint union `(⊔_{n ≥ 0} B^{n+1}(G))_X` is not n-affine over X for any n, nor over the initial ring, so its
  Stefanich ring lies in the image of no insertion `CAlg(nPr) → StRing`.

For (a), the iterated diagonals are maps of constant Gestalten (§5.3 (b)) whose homotopy fibres are the `B^j(G)`,
0 ≤ j ≤ n + 1; the next diagonal, that of a map with discrete fibres, is a monomorphism of anima, with fibres empty
or a point, and the later ones are equivalences, with fibres a point. §5.3 (d) applies to each: over `B^0(G) = G` the
limit is a finite product; over `B(G)` it is group cohomology, a retract of the underlying object through the section
`|G|⁻¹ Σ_{g ∈ G} g` of the augmentation of `R[G]` (§1.8 (ii), (iv)); for j ≥ 2 pullback `D(R) → Fun(B^j(G), D(R))` is
an equivalence, the reduced R-homology of `B^{j−1}(G)` vanishing (§1.8 (iii)–(iv)); over the empty anima
`Fun(∅, D(R))` is the zero ∞-category, whose object goes to the zero object; over a point the limit is the identity.

For (b), argue by induction on n. At n = 0, the relative algebra of `B(G)_X` is `R^{hG} = R`, so a 0-affine `B(G)_X`
would be X, while pullback `D(R) → Fun(B(G), D(R))` is not an equivalence (§1.8 (iv)). For n ≥ 1, if `B^{n+1}(G)_X`
were n-affine over X, its diagonal, which is 0-prim by (a), would be (n − 1)-affine by §5.2, and so would its base
change along a point, the map `B^n(G)_X → X` (§5.3 (b)), against the case n − 1. For (c), the inclusion of the
summand `B^{N+1}(G)` is the base change of the inclusion of a point into `ℕ_X`, which is 1-affine (§5.4, §2.2 (iii));
so if the disjoint union were n-affine over X, every summand would be `max(n, 1)`-affine, against (b) for
N = `max(n, 1)`. Over the initial ring, X itself is 1-affine (§2.1, Checks), and left cancellation (§2.2 (iii))
reduces to the case over X.

*Needs:* §§1.3, 1.8, 2.1–2.2, 3.1, 3.3, 5.2–5.4; PresentableNCategories §3.1 (Checks) and Layer 0 (Examples)
(`D(R)` is a commutative algebra of `1Pr`); EnhancedDerivedSheaves §E1.3 (*enhancedDerived*), §E5:abstract.4
(*derivedTensor_symmetricMonoidal*).

**Checks.**

- G = ℤ/2 and R = ℚ is Gest §8.5. For n = 0, `Fun(B(ℤ/2), D(ℚ)) ≃ D(ℚ) × D(ℚ)` and the right adjoint of pullback takes
  ℤ/2-invariants, which is exact as 2 is invertible; for n ≥ 1 pullback `D(ℚ) → Fun(B^{n+1}(ℤ/2), D(ℚ))` is an
  equivalence, `B^{n+1}(ℤ/2)` being simply connected with the rational homology of a point.
- The hypotheses are needed: for R the zero ring every term is the zero ring and every map is an isomorphism; for
  G = 0 every `B^{n+1}(G)` is a point.
- (c) shows that the colimit `StRing` of the tower is not the union of the `CAlg(nPr)` (§0.1, Checks).

### Examples

- Over `Gest(D(k))`, the empty Gestalt, finite sets, the affine line and `Gest(D(k × k))` are 0-affine; ℕ is 1-affine
  and not 0-affine over `Gest(D(ℚ))`; `B^{n+1}(ℤ/2)` is 0-proper and not n-affine over `Gest(D(ℚ))`.

### Dependencies

Layers 0–4; PresentableNCategories §§1.5, 3.1, 6.3, 7.4 and Layer 0 (Examples); EnhancedDerivedSheaves §§E1.3,
E5:abstract.4.

## Layer 6: Bridges

### 6.1 Linear categories as 1-affine Gestalten

Let V be a stable object of `CAlg(1Pr)`, `Pr_V = Mod_V(Pr^L_κ)`, `1Aff_V = CAlg(Pr_V)ᵒᵖ` and `0Aff_V = CAlg(V)ᵒᵖ`, embedded
in `1Aff_V` by `R ↦ Mod_R(V)` (PresentableNCategories §4.1), and for `X ∈ 1Aff_V` write `D(X)` for its algebra and
`Pr_X = Mod_{D(X)}(Pr_V)` (RC26a §2.5.1, p. 19; AnalyticStacks §7.3). Prove that `X ↦ Gest_{Gest(V)}(D(X))` is a
fully faithful functor from `1Aff_V` to Gestalten over Gest(V), with essential image the 1-affine ones, carrying
`0Aff_V` onto the 0-affine ones and preserving finite limits; that `O(X)_1 = D(X)` and `O(X)_2 = Pr_X`; and that a map
`Y → X` of `1Aff_V` with `D(X) → D(Y)` κ-compact in `CAlg(Pr_X)` is exactly a κ-presented map of the image (Gest
Proposition 6.2 at n = 2, pp. 47–48; Proposition 6.6 (i), p. 51).

*Needs:* §§0.3–0.4, 1.1, 2.1–2.2; PresentableNCategories §§3.4, 4.1.

### 6.2 Comparison with the two-level classes

For a map `f : Y → X` of `1Aff_V` with `D(X) → D(Y)` κ-presented, and `f′` its image (§6.1), prove:

- (a) `f′` is 1-proper and 2-étale (§§3.4, 4.7; RC26a Remark 2.5.2 (2)–(3), p. 19);
- (b) f is 0-prim, respectively 0-proper, in the sense of AnalyticStacks §7.3 if and only if `f′` is so in the sense
  of §§3.1, 3.3;
- (c) f is 1-suave, respectively 1-étale, in the sense of AnalyticStacks §7.3 if and only if `f′` is so in the sense of
  §§4.2, 4.4;
- (d) f is 0-suave in the sense of AnalyticStacks §7.3 if and only if `f′` is 0-suave and 1-étale, and f is 0-étale
  there if and only if `f′` is 0-étale.

Where the definitions differ (RC26a Definition 2.5.1 and Remark 2.5.2, p. 19):

- the diagonals `Y → Y^{S^n/X}`, n ≥ 0, of RC26a, together with f, are the iterated diagonals of §3.3;
- RC26a's 0-prim asks the right adjoint at level one only; for κ-presented 1-affine maps the higher levels hold by
  §3.2 (i);
- RC26a's 1-suave asks a `Pr_X`-linear left adjoint of `f^*_1`; the remaining conditions of §4.2 at levels m ≥ 2 hold by
  (a), the counit condition at m = 2 through the dualizability of `(B/A)^!_2` (§§4.2, 4.7);
- RC26a's 0-suave includes 1-étaleness and asks a right adjoint of `f_! : f_{1,♯}D(Y) → D(X)`, which is the counit
  `(B/A)^!_1 → 1` of §4.2; §4.2 asks moreover a left adjoint of `f^*` at level one, and the two level-one conditions are
  equivalent here because `f_{1,♯}D(Y)` is dualizable with dual `D(Y)` (§4.6, RC26a Remark 2.5.2 (1)). §4.2 does not ask
  1-étaleness, which is why (d) adds it.

*Needs:* §§3.1–3.4, 4.2–4.7, 6.1; AnalyticStacks §7.3.

**Checks.**

- For V = `D(ℤ)` and `Spec ℤ[T] → Spec ℤ`, AnalyticStacks §7.3 finds f 1-suave and 0-prim and not 0-suave; on the side
  of this roadmap the map is κ-presented and 0-affine, hence 0-proper (§3.4) and 1-étale (§4.7), and not 0-suave,
  `− ⊗ ℤ[T]` not preserving products. The same holds for `k[x]` over k with V = `D(k)` (§4.2, Checks).
- The identity of X has all six properties on both sides.
- For V = `D(Λ)` and `Spec(Λ × Λ) → Spec Λ`, both sides find f 0-étale and 0-proper: the diagonal `D(Λ) → D(Λ) × D(Λ)`
  has the sum as two-sided adjoint (AnalyticStacks §7.3, Checks; §4.2, Checks).

### 6.3 Descendable maps

For a Stefanich ring A with `A_1` stable, call a map `f : A → B` descendable when the unit map `1 → (B/A)_0` of
`CAlg(A_1)` is descendable in the sense of EnhancedDerivedSheaves §E5:descent (*IsDescendable*, for C = `A_1`; Mat16
Definition 3.18), the notion of Gest Corollaries 8.15–8.16 (p. 75). Prove:

- (a) if f is 0-prim and descendable and `g : A → C` is a map with `C_1` stable, the base change `C → B ⊗_A C` is
  descendable, its relative algebra being `g^*_0 (B/A)_0` (§3.2 (iii)) and `g^*_0` exact and symmetric monoidal;
- (b) for composable `f : A → B` and `g : B → C`, if g ∘ f is descendable then so is f; if f is 0-affine and f and g are
  descendable, then g ∘ f is descendable, `B_1 = Mod_{(B/A)_0}(A_1)` being stable.

*Needs:* §§0.2, 2.2, 3.2; EnhancedDerivedSheaves §E5:descent (*IsDescendable*, *moduleDescent*).

**Checks.**

- `Gest(D(ℤ/p)) → Gest(D(ℤ))` is not descendable, `ℤ → ℤ/p` not being descendable (EnhancedDerivedSheaves
  §E5:descent, Examples); `Gest(D(ℤ[1/p] × ℤ_p)) → Gest(D(ℤ))` is descendable, through the fracture square (AnalyticStacks
  §0.12, Checks).
- Descendability sees only level 0: over `Gest(D(k))`, the 1-affine Gestalt of `Fun(Δ[1], D(k))` has `(B/A)_0 = k`, so
  it is descendable, though it is not an isomorphism. The criteria that read surjectivity from descendability need
  further hypotheses and are outside this roadmap (Scope and ownership).

### Examples

- For a commutative ring R and a finite Zariski cover `R → ∏_i R[1/f_i]`, the 0-affine map
  `Gest(D(∏_i R[1/f_i])) → Gest(D(R))` is descendable (EnhancedDerivedSheaves §E5:descent, Examples).

### Dependencies

Layers 0–5; AnalyticStacks §§0.12 (Check only), 7.3; EnhancedDerivedSheaves §E5:descent; PresentableNCategories
§§3.4, 4.1.

## Scope and ownership

RationalAnalyticPrismatization Layer 0 owns, for the uncountable regular cardinal it fixes, which may be any:
`StRing`, Gestalten and their rings `O(X)_n`, maps of Stefanich rings and their relative algebras, Gest Proposition
6.2 and the laws of the initial ring, of Gest(C), of levelwise limits and of shifting (§0.1); n-affine maps and
Proposition 6.6 (§0.2); n-prim and n-proper maps, Propositions 6.10 and 6.13 and the rigidity criterion 6.14 (§0.3);
n-suave and n-étale maps and Propositions 6.18, 6.20 and 6.21 (§0.4). This roadmap consumes them for every
uncountable κ: §§0.3, 2.2, 3.2, 3.4, 3.7, 4.3, 4.4 and 4.7 above cite these results by their parts.

This roadmap owns these forms of results of those sections: the definitions of Layer 0, of the five classes (§§2.1,
3.1, 3.3, 4.2, 4.4) and the laws of §§1.1, 1.2 and 1.6, stated here for every regular κ and agreeing with those
sections for uncountable κ, and the limit description of Stefanich algebras over a base for every regular κ (§0.3);
rigidity for every commutative algebra of an object of `CAlg(2Pr)` (§3.6), where RationalAnalyticPrismatization §0.3
states it for `(B/A)_1`; and the relative algebras of filtered colimits of n-prim algebras in `CAlg(A_{m+1})`
(§3.2 (ii)), where the notes and that section print `CAlg(A_m)`. It owns outright: the naturality and transitivity of
relative algebras (§0.2); κ-presented algebras (§0.4); base change and its comparison maps (§§0.5, 4.3); the relative
algebras of limits and the effect of shifting on the five classes (§§1.2, 1.6); Gestalten of κ-small anima (§1.3);
full faithfulness on dualizable objects for Stefanich rings (§1.5); local systems on connected anima, the classifying
anima `B(G)` and `B^j(G)` with their loop anima, and the vanishing of the reduced R-homology of `B^j(G)` when `|G|` is
invertible in R (§1.8); the affine truncation (§2.1);
iterated diagonals as cotensors with spheres (§3.3); lowering the level of affineness along a section (§3.5); the
comparison of rigidity with *IsRigid* (§3.6); the coalgebras of suave maps and their duals (§4.2); limits of n-suave
algebras (§4.5); linear adjoints preserving dualizable objects (§4.6); 1-affineness, diagonals, and the affineness of
Gestalten of anima, sets and classifying anima (Layer 5); and the two bridges of Layer 6.

Sections stated here at the generality of another roadmap. §§1.4, 1.7 and 4.1 state facts about presentable
2-categories and symmetric monoidal presentable n-categories, at the generality of PresentableNCategories, which does
not state them; they belong with that roadmap's Layers 1, 6 and 7. The opposite symmetric monoidal structure, the
commutative coalgebras of a symmetric monoidal ∞-category, the lax structure on the opposite of a left adjoint of a
symmetric monoidal functor and the lax internal dual are stated by EnhancedDerivedSheaves §E5:abstract.6, which the
Conventions and §§4.2, 4.3 and 4.5 above cite.

Coincidences and deferrals:

- PresentableNCategories §5.3 proves the existence of the colimit `StRing` for every regular κ, its description as a
  limit and by sequences, the fully faithful insertions of the `CAlg(nPr)`, and the Checks on the initial and the
  terminal sequence. §0.1 above cites that section and does not restate it; the case n = 1 of the insertions is Gest
  Remark 3.14 (§1.1).
- RationalAnalyticPrismatization, Layer 0, states for the uncountable cardinal it fixes the following results. The
  sections above cite its theorems and state its definitions again for every regular κ, as the last column
  says.

| RationalAnalyticPrismatization | Gest | Here | Relation |
| --- | --- | --- | --- |
| Conventions, indexing of `A_n`, `O(X)_n`, "κ-presented" | Definition 6.1, p. 47; §7.4, p. 65; p. 60 | Conventions, §§0.1, 0.4 | same indexing; κ-presented algebras characterized in §0.4 |
| §0.1, `StRing` (colimit, limit, sequences) | Definitions 3.13, 6.1, pp. 28, 47 | §0.1, citing PresentableNCategories §5.3 | stated here for every regular κ; agrees for uncountable κ |
| §0.1, Gestalten, `Gest(A)`, `O(X)_n` | Definition 1.26, p. 14 | §0.1 | stated here for every regular κ; agrees for uncountable κ |
| §0.1, maps, `f^*_{n−1}`, `f_{n−1,*}`, `(B/A)_n` | p. 47 | §0.2 | stated here for every regular κ; agrees for uncountable κ; naturality and transitivity added |
| §0.1, Proposition 6.2 | Proposition 6.2, pp. 47–48 | §0.3 | cited; the limit description stated here for every regular κ |
| §0.1, laws: initial ring, `Gest(C)` | p. 47; Remark 3.14, p. 28 | §1.1 | stated here for every regular κ; agrees for uncountable κ |
| §0.1, law: levelwise limits | §6.2, p. 50 | §1.2 | stated here for every regular κ, with relative algebras; agrees for uncountable κ |
| §0.1, law: shifting | Proposition 6.4, p. 49 | §1.6 | stated here for every regular κ, with the effect on the five classes; agrees for uncountable κ |
| §0.1, Check on the terminal ring | §8.2, p. 66 | §1.2, Checks | same |
| §0.2, n-affine maps and Proposition 6.6 | Definition 6.5, Proposition 6.6, pp. 50–51 | §§2.1–2.2 | definition stated here for every regular κ, with its reformulation internal to `A_{m+2}`; Proposition 6.6 cited |
| §0.2, Checks | Warning 6.7, §8.2, Remark 5.6 | §2.1, Checks; §5.5 | the Checks on ∗ → B²G_m and on the infinite-dimensional affine space are not taken (below) |
| §0.3, n-prim and n-proper maps, Propositions 6.10, 6.13, 6.14 | pp. 52–55 | §§3.1–3.4, 3.6–3.7 | definitions stated here for every regular κ, rigidity for every object of `CAlg(2Pr)`; propositions cited, the relative algebras of 6.10 (ii) stated here in `CAlg(A_{m+1})` |
| §0.3, Check on de Rham stacks | p. 53 | §3.7, Checks | replaced by a 1-affine Gestalt that is 0-prim and not 0-proper |
| §0.4, n-suave and n-étale maps, Propositions 6.18, 6.20, 6.21, Lemma 6.22 | pp. 56–59 | §§4.2–4.7 | definitions stated here for every regular κ; propositions cited; Lemma 6.22 stated in general (§4.6) |
| §0.4, Checks on the identity, the affine line, the empty Gestalt | §§8.1, 8.2, 8.6, pp. 66–67 | §§4.2, 4.5, 4.7, Checks | same |
| §0.4, Check comparing with AnalyticStacks §7.3 | RC26a Remark 2.5.2 | §6.2 | extended to the six two-level classes |
| Layer 0 Examples, first sentence | §§8.2, 8.6 | Layer 4, Examples | without the projective line |

- Not part of this roadmap: the geometry of Gestalten built on these algebraic notions, namely effective epimorphisms,
  surjectivity and images (Gest Propositions 8.6–8.11, Lemma 8.13, Corollaries 8.14–8.16), locality on the target
  (Proposition 7.9), the étale slices as countable topoi (Theorems 7.1 and 7.7, Corollary 7.8), Proposition 8.1 (2),
  whose proof uses Corollary 8.14 under an "eventually suave" hypothesis that its statement does not print, the
  projective line (§8.8), the Stefanich rings of fpqc stacks (Lectures IV–V: Theorems 4.8 and 5.2, Corollaries 5.3–5.5,
  Remark 6.17), transmutation of six-functor formalisms, six functors on Gestalten and Cartier duality (Lectures
  IX–XIII). RationalAnalyticPrismatization §0.4 (effective epimorphisms, images, locality) and §0.5 (transmutation)
  state the parts of these it uses.
- Not stated, because they need the Stefanich rings of fpqc stacks or of de Rham stacks: Gest Warning 6.7 (the map
  ∗ → B²G_m over a field, 1-affine, satisfying §2.2 (i) at every level and not 0-affine), and the assertion after
  Proposition 6.10 that the de Rham stack of a variety in characteristic 0 is 0-prim with a diagonal that is not
  (§8.10 and Proposition 8.4 describe these stacks). §3.7's Check separates n-prim from n-proper instead.
- Not stated: the claim of Gest Remark 5.6 that the infinite-dimensional affine space is n-affine for no n, which the
  notes announce and do not prove; §5.5 (c) gives a Stefanich ring that is n-affine for no n.
- Not part of this roadmap: Tannaka duality (Ste23 Theorem 1.0.3; Gest Theorem 1.9).
- Compared, not consumed:
  - Ste23 Theorems 1.0.4–1.0.5, 3.3.2 and 5.4.2 (with Corollaries 3.3.5 and 5.4.4) identify quasi-coherent sheaves of
    complete Grothendieck prestable categories (quasi-compact geometric stacks with quasi-affine diagonal) and of
    Grothendieck abelian categories (affine diagonal) with modules. They live in other 2-categories than `Pr^L_κ` and
    concern neither Stefanich rings nor the higher levels of §5.1.
  - Gai15 Theorems 2.1.1, 2.2.2 and 2.2.6 and §9.3 prove or disprove 1-affineness of algebraic spaces, classifying stacks,
    algebraic stacks and the infinite-dimensional affine space, for DG categories, at the level of 2-categories only
    and with all presentable categories (Gest Warning 6.8).
  - AnalyticStacks §0.12 (d), with its algebraic stacks of §1.2 and classifying stacks of §1.5, identifies linear
    categories over the target of a !-cover of a Künneth formalism with descent data: this is the level-two
    identification for the Gestalt of the Čech nerve, but in `Pr^L` rather than `Pr^L_κ`, and the two differ for fpqc
    covers (Gest Remark 4.9, p. 33).
  - AnalyticStacks §§0.8–0.10, suave and prim objects and maps of a six-functor formalism, whose relation to the
    classes here goes through transmutation (Gest Remark 9.6), outside this roadmap.
  - EnhancedDerivedSheaves §E5:presentability.4, rigid presentable stable ∞-categories, compared with §3.6 in the
    stable case.
  - AlgebraicTopology §§8.8c–8.8d, Eilenberg–MacLane spaces and the integral homology of `K(A, n)` modulo a Serre
    class, for topological spaces. §1.8 defines `B^j(G)` as an anima by bar constructions, and (iv) there proves the
    vanishing of its reduced R-homology from the norm element and induction on j; it needs no comparison of anima with
    topological spaces.
  - ChromaticHomotopyTheory §4.2 constructs the Hopkins–Lurie norm maps `q_! → q_*` of local systems in an ∞-category
    along π-finite maps of spaces and proves the higher semiadditivity of chromatic categories. §1.4 above is a
    statement about objects of `2Pr` and all κ-small anima, π-finite or not, whose content is the adjunction in
    `h₂^κ` between the counit of `φ_! ⊣ φ^*` and the unit of `φ^* ⊣ φ_*`; it does not use those norms.
- Not part of this roadmap: the (∞, n)-categorical meaning of adjoints in `A_{m+1}` beyond the homotopy bicategories of
  PresentableNCategories Layer 7, which needs a model of (∞, n)-categories.

## Exact supplier contracts

### From Mathlib

- `SSet.Quasicategory`: ∞-categories, as in EnhancedDerivedSheaves.
- `CategoryTheory.Bicategory.Adjunction` and `CategoryTheory.Pseudofunctor.mapAdjunction`: adjunctions in the
  homotopy bicategories, in Mathlib's diagrammatic order of composition, and their transport along pseudofunctors
  (§§1.4, 4.1).
- `Bicategory.Opposite.bicategory`: the 1-cell opposite of a bicategory, the source of dualization in §4.1, in which
  an adjunction `F ⊣ G` reads as `G ⊣ F`.
- `CategoryTheory.Pseudofunctor`: pseudofunctors, for dualization in §4.1.
- `Cardinal.IsRegular`: the cardinal κ.

### From Tau Ceti

- `SSet.spaces` and `SSet.catInfty`: the ∞-categories `Ani` and `Cat∞`.
- `TauCeti.Biequivalence`: biequivalences of bicategories (§4.1).

### From TauCetiRoadmap.PresentableNCategories

- Layer 0 (Examples: compactly generated ∞-categories such as `D(R)` are objects of every `Pr^L_κ`), §0.1 (κ-compact
  objects are closed under retracts, and every object is a κ-filtered colimit of κ-compact ones), §0.2 (`Pr^L_κ`,
  κ-good functors, `Map_{Pr^L_κ}(Ani, C) ≃ (C^κ)^≃`), §1.3 (limits in `Pr^L_κ`, preserved by passage to κ-compact
  objects, κ-small ones computed in `Cat∞` for uncountable κ), §1.4 (colimits in `Pr^L_κ` as limits along right
  adjoints), §1.5 (κ-semiadditivity of `Pr^L_κ`), §2.1 (`Fun(Δ[1], Ani)` κ-compact in `Pr^L_κ`), §2.2
  (`Pr^L_κ ∈ CAlg(Pr^L_κ)`, `Fun(S, Ani) ⊗ D ≃ Fun(S, D)`).
- §3.1 (a commutative algebra of `Pr^L_κ` is one of `Pr^L_λ` for λ ≥ κ, and its Check that `D(R)` is a commutative
  algebra of `Pr^L_{ℵ₀}`), §3.2 (module ∞-categories and κ-good extension of scalars), §3.3 (for uncountable κ, an algebra is κ-compact exactly
  when its underlying object is), §3.4 (`CAlg(Mod_A(C)) ≃ CAlg(C)_{A/}`, `Mod_B(Mod_A(C)) ≃ Mod_B(C)`, the linear
  ∞-categories `Mod_C(Pr^L_κ)`), §3.5 (internal Homs of a linear ∞-category, and the maps between them that a linear
  colimit-preserving functor induces, compatible with composition and units), §4.1 (`A ↦ Mod_A(C)`, fully faithful,
  κ-good, with right adjoint `End(1)` and compatible with base change).
- §5.1 (the tower `nPr`, its maps and forgetful functors, `End_{nPr}(1) = (n−1)Pr`), §5.2 (the embeddings
  `C ↦ Mod_C(nPr)`), §5.3 (the colimit `StRing`, its limit and sequence descriptions, the insertions, the Checks on the
  initial and terminal sequences), §5.5 (Checks on κ-compact algebras).
- §6.1 (dualizable objects), §6.2 (full faithfulness on dualizable objects and their κ-filtered colimits), §6.3
  (self-duality of module categories, module categories as κ-filtered colimits of dualizable ones, and the splitting
  `Mod_{1×1}(V) = V × V` for semiadditive V), §6.4 (`Pr^L_{κ,st} = Mod_{Sp}(Pr^L_κ)`).
- §7.1 (the homotopy bicategories `h₂M`, `h₂^κM`, and adjoints in M), §7.2 (functoriality, whiskering, the forgetful
  pseudofunctors), §7.3, §7.4 (adjoints of V-linear functors: κ-good, colimit-preserving, strictly linear), §8.1
  (right adjoints of 2-cells), §8.2 (the ambidexterity criterion for objects of `nPr`, n ≥ 3).

### From TauCetiRoadmap.EnhancedDerivedSheaves

- §E1.3 (*enhancedDerived*) and §E5:abstract.4 (*derivedTensor_symmetricMonoidal*): the derived ∞-category `D(R)` of a
  commutative ring with its symmetric monoidal structure (Conventions, §§1.8, 5.5).
- §E5:abstract.2 (*commutativeAlgebras*, *moduleObjects*, *extensionScalars*): commutative algebras and modules.
- §E5:abstract.6 (*oppositeSymmetricMonoidal*, *commutativeCoalgebras*, *oplaxLeftAdjoint*, *internalDualLax*): for
  symmetric monoidal ∞-categories C and D, the opposite `Cᵒᵖ` is symmetric monoidal with the tensor product of C on
  objects, through the involution of `Cat∞` (HA Remark 2.4.2.7, p. 294), and the commutative coalgebras of C are
  `CAlg(Cᵒᵖ)ᵒᵖ`, the commutative analogue of the associative coalgebras `Alg(Cᵒᵖ)ᵒᵖ` of HA Remark 5.2.2.19, p. 828;
  if a symmetric monoidal `F : C → D` has a left adjoint L, then `Lᵒᵖ`, the right adjoint of `Fᵒᵖ`, is lax symmetric
  monoidal, so that L is oplax symmetric monoidal, and L carries commutative coalgebras of D to commutative
  coalgebras of C (HA Corollary 7.3.2.7, p. 1292); and if C is closed, `X ↦ [X, 1]` is a lax symmetric monoidal functor
  `Cᵒᵖ → C`, strong on dualizable objects, carrying commutative coalgebras to commutative algebras (HA Remark 5.2.2.25,
  p. 830; Remarks 5.2.5.8 and 5.2.5.10, pp. 860–861). Used in the Conventions and §§4.2, 4.3 and 4.5.
- §E5:abstract.5 (*barrBeckLurie*): monadicity of a conservative colimit-preserving right adjoint, for §1.8 (i).
- §E5:presentability.2 (*PrL*, *presentable_limit*): presentable ∞-categories and their limits.
- §E5:presentability.4 (*IsRigid*, *IsDualizablePresentable*): rigid and dualizable presentable stable ∞-categories,
  compared in §3.6.
- §E5:presentability.6 (*kappaFiltered_limit_interchange*): κ-filtered colimits commute with κ-small limits of
  anima, for §1.8 (ii).
- §E5:descent (*IsDescendable*, *moduleDescent*): descendable algebras in a presentable stable symmetric monoidal
  ∞-category and the permanence of descendability under composition, intermediate algebras and exact symmetric
  monoidal functors; the Examples `ℤ → ℤ/p` (not descendable) and finite Zariski covers.

### From TauCetiRoadmap.GeneralizedCohomology

- §2.11: relative adjunctions over a simplicial base, so that the right adjoint of a symmetric monoidal functor is lax
  symmetric monoidal (§§0.2, 4.6), and the pointwise formulas for left and right Kan extensions (§1.8).

### From TauCetiRoadmap.AnalyticStacks

- §7.3: the 1-suave, 1-étale, 0-suave, 0-étale, 0-prim and 0-proper maps of `1Aff_V`, and its Checks, for §6.2.
- §0.12: the Check of §6.3 on `ℤ → ℤ[1/p] × ℤ_p`; its item (d) is compared in Scope and ownership.

### From TauCetiRoadmap.RationalAnalyticPrismatization

- §0.1: `StRing`, Gestalten, maps of Stefanich rings and their relative algebras for an uncountable κ, which §§0.1,
  0.2 extend to every regular κ; Gest Proposition 6.2 (§0.3); the laws of the initial ring, of Gest(C), of levelwise
  limits and of shifting (§§1.1, 1.2, 1.6).
- §0.2: n-affine maps and Gest Proposition 6.6 with its laws (§§2.1, 2.2).
- §0.3: n-prim and n-proper maps, Gest Propositions 6.10 and 6.13, and the rigidity criterion of Gest Proposition
  6.14 (§§3.1–3.4, 3.7), with the relative algebras of 6.10 (ii) read in `CAlg(A_{m+1})` (§3.2).
- §0.4: n-suave and n-étale maps, Gest Propositions 6.18, 6.20 and 6.21, and the preservation of dualizable objects
  (§§4.2–4.4, 4.7).
- Its statements are made for the uncountable regular cardinal of its Conventions, on which Layer 0 does not
  depend; they are used here for every uncountable κ.

## References

- **Gest:** P. Scholze, [*Geometry and higher category theory*](https://people.mpim-bonn.mpg.de/scholze/Gestalten.pdf),
  lecture notes on joint work with G. Stefanich, author copy, February 2026.
- **RC26a:** J. E. Rodríguez Camargo, [*Cartier duality for gerbes of vector
  bundles*](https://arxiv.org/abs/2512.24967v3), arXiv:2512.24967v3, 2025.
- **Mat16:** A. Mathew, [*The Galois group of a stable homotopy theory*](https://arxiv.org/abs/1404.2156v2),
  arXiv:1404.2156v2; Adv. Math. 291 (2016).
- **Gai15:** D. Gaitsgory, [*Sheaves of categories and the notion of 1-affineness*](https://arxiv.org/abs/1306.4304v4),
  arXiv:1306.4304v4; Contemp. Math. 643 (2015).
- **Ste23:** G. Stefanich, [*Tannaka duality and 1-affineness*](https://arxiv.org/abs/2311.04515v1), arXiv:2311.04515v1,
  2023.
- **HA:** J. Lurie, [*Higher Algebra*](https://www.math.ias.edu/~lurie/papers/HA.pdf), author version of 18 September
  2017.
- **HTT:** J. Lurie, [*Higher Topos Theory*](https://www.math.ias.edu/~lurie/papers/HTT.pdf), author version of 9 April
  2017; Annals of Mathematics Studies 170 (2009).
