# Roadmap: realization functors, stable hulls and simple-minded collections

**Summary.** This roadmap builds the theory relating a triangulated or stable ∞-category with a
bounded t-structure to the bounded derived category of its heart, and the theory of hearts of
finite length and the simple objects that determine them.

The first half is about hearts of finite length. Let `D` be a triangulated category and `t` a
bounded t-structure on `D` whose heart `A` is a length category (every object has finite length).
Every object of `D` has a finite filtration by distinguished triangles whose factors are shifted
simple objects `L[−n]` of `A`, refining its filtration by t-cohomology, and the multiplicity of
each `L[−n]` is an invariant. These *perverse composition series* give degree estimates: a
triangulated functor that sends every simple object of `A` into t-degrees `[a, b]` sends objects of
t-amplitude `[m, n]` into `[m + a, n + b]`, and Hom spaces are bounded by sums over pairs of
composition factors. A family `S = (Sᵢ)` of objects of `D` is *simple-minded* (Koenig–Yang) when
`Hom(Sᵢ, Sⱼ[m]) = 0` for `m < 0`, `Hom(Sᵢ, Sⱼ)` vanishes for `i ≠ j` and is a division ring for
`i = j`, and `S` generates `D` as a thick subcategory. The headline theorem is the bijection
between simple-minded collections, up to reindexing and isomorphism, and bounded t-structures with
length heart: the collection is the set of simple objects of the heart, and the aisle and heart are
the extension closures of the nonnegative shifts of `S` and of `S` itself. It holds in every
triangulated category, for collections of any cardinality (Schnürer, Theorem 4.6). Without the
generation condition, such a family is the set of simple objects of a bounded length heart on the
triangulated subcategory it generates, which is thick (Schnürer, Theorem 4.4). Underneath both
sits Dyer's theorem: a full additive extension-closed subcategory of a triangulated category with no
maps of degree `−1` between its objects is a Quillen exact category whose conflations are the
distinguished triangles with vertices in it, with `Ext¹(Z, X) ≅ Hom(Z, X[1])`; the heart of a
t-structure is the abelian case. For a finite-dimensional algebra `Λ`,
every simple-minded collection in `Dᵇ(mod Λ)` has as many members as `Λ` has simple modules. When
`D` has a dg enhancement, a finite simple-minded collection `S` makes `D` the perfect derived
category of the dg algebra `E = REnd(⊕ Sᵢ)`, which has no cohomology in negative degrees and
`H⁰` a finite product of division algebras, and every such dg algebra arises this way.

The second half is about realization. Beilinson defined filtered triangulated categories and
showed that a bounded t-structure on a triangulated category `D` with a filtered enhancement has a
t-exact *realization functor* `real : Dᵇ(A) → D` extending the inclusion of the heart; the proof
that `real` is triangulated uses an extra compatibility axiom (fcat7) on the filtered category
(Schnürer; Cabezuelo Fernández–Schnürer), which holds in the filtered derived category and in
filtered objects of a stable ∞-category and is part of the definition here. It induces
isomorphisms `Extⁱ_A(X, Y) → Hom_D(X, Y[i])` for `i ≤ 1` and injections for `i = 2`, and it is an
equivalence exactly when positive-degree maps between objects of the heart are effaceable (BBD,
§3.1). In the ∞-categorical setting the realization functor is a consequence of a universal
property. Every small exact ∞-category `E` in Barwick's sense has a *stable hull* `E → H^st(E)`:
restriction along it is an equivalence from exact functors `H^st(E) → C` to exact functors
`E → C` for every stable ∞-category `C`, and it is fully faithful, preserves and reflects exact
sequences and has extension-closed image (Klemenc). For a small Quillen exact category `E` the
stable hull is the bounded derived ∞-category `Dᵇ(E)`; for a small abelian category `A` this says
that exact functors `Dᵇ(A) → C` are the functors `A → C` carrying short exact sequences to fiber
sequences. The universal property has a multi-variable form, for functors exact in each variable,
and hence an operadic form: a monoidal, braided monoidal or symmetric monoidal
structure on `A` whose tensor product is exact in each variable extends uniquely to an `E₁`, `E₂`
or `E_∞`-monoidal structure on `Dᵇ(A)` exact in each variable, and the realization functor of a
monoidal t-structure is monoidal.

The roadmap rests on Mathlib's triangulated categories, t-structures, hearts and bounded derived
categories. BridgelandStability supplies bounded hearts, the Grothendieck group of a heart and
Jordan–Hölder multiplicities in finite-length abelian categories; EtaleDualityAndPerverseSheaves
supplies the abelian structure on the heart and the cohomology functors of a t-structure. The
InfinityCategoryTheory family supplies stable ∞-categories, their t-structures, filtered objects,
Verdier quotients and the derived ∞-categories `D⁻(A)`, with Lurie's universal property of
`D⁻(A)`, which Layer 5 extends to the bounded case without projectives.
GrothendieckEulerForms supplies Quillen exact structures (Tau Ceti `TauCeti.ExactStructure`) for
§0.6 and Layer 5. DGAInfinity supplies dg categories, perfect modules and derived Morita theory for
Layer 3,
GeneralizedCohomology supplies the ∞-operads of Layer 6, and TiltingTheory supplies the derived
equivalence of a classical tilting module, along which Layer 2 transports simple-minded
collections.

Layer 0 treats extension closures, length hearts, perverse composition series, degree
estimates and Dyer's exact structure on an extension-closed subcategory. Layer 1 proves the local
theorem and the bijection between simple-minded collections and bounded length hearts. Layer 2
specializes to finite-dimensional algebras. Layer 3 gives the dg endomorphism
algebra description. Layer 4 builds Beilinson's filtered triangulated categories and the
realization functor with its equivalence criterion. Layer 5 builds `Dᵇ(E)` of a small exact
category as a stable ∞-category, constructs the stable hull of an exact ∞-category with its
universal property, identifies `Dᵇ(E)` with the stable hull of `E` (abelian `A` being the case used
for hearts), and derives the realization functor of a bounded t-structure on a stable ∞-category.
Layer 6 proves the multi-variable and operadic universal properties and the monoidal realization
functor.

## How to read the build

Each section names the objects it fixes and the facts later sections use, then lists targets. Each
*Needs:* line names the inputs of the statement and of the route sketched; a target proved by
another route is not blocked behind an unrelated section. Layers 0–2 and 4 are 1-categorical and
rest on Mathlib and Tau Ceti; Layer 3 rests on DGAInfinity; Layers 5–6 rest on the
InfinityCategoryTheory family. Layers 0–2 do not depend on Layers 3–6, and Layer 4 does not depend
on Layers 0–3 apart from §0.6, which §4.4 uses to name its `Ext¹` comparison (one Check of §4.5
uses examples from §§3.2 and 5.5). §0.6 depends only on §0.1.

`Suggested.lean` prototypes extension closures, length hearts and simple-minded collections
(Layers 0–1), states Dyer's exact structure (§0.6), the local theorem and the bijection of Layer 1
and the count of Layer 2, and prototypes middling good morphisms of triangles, filtered
triangulated categories with (fcat7), filtered enhancements, the realization functor and the effaceability criterion (Layer 4).
The prototypes are suggested forms; the README is the specification. Names in
code font that are neither in `Suggested.lean` nor in a supplier, such as `perverseMultiplicity` or
`stableHull`, are proposed names for the objects a target constructs.

## Conventions

These choices are part of the specification.

1. **Ambient triangulated categories.** A triangulated category is a pretriangulated category in
   Mathlib's sense with the octahedral axiom: `[Category C] [Preadditive C] [HasZeroObject C]`
   `[HasShift C ℤ] [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C] [IsTriangulated C]`.
   Triangulated functors are `F.CommShift ℤ` with `F.IsTriangulated`. Composition is `f ≫ g`,
   `f` first.
2. **Object properties and extension closures.** Subcategories are `CategoryTheory.ObjectProperty`.
   For `P : ObjectProperty C`, `extensionClosure P` is the least object property that contains `P`
   and the zero objects, is closed under isomorphisms, and is closed under extensions in
   distinguished triangles (Mathlib's `ObjectProperty.IsTriangulatedClosed₂`). For a family
   `S : ι → C` and a set `I ⊆ ℤ`, `shifts S I` is the property "isomorphic to `Sᵢ[n]` for some `i`
   and some `n ∈ I`". The *thick closure* of `P`, the least triangulated subcategory containing `P`
   and closed under retracts, consists of the zero objects and the objects of Mathlib's
   `ObjectProperty.triangEnvelope P` (closed under shifts, finite sums, retracts and extensions);
   the zero objects are added because `triangEnvelope` closes under binary products only, so the
   envelope of the empty property is empty. `P` *generates* `C` when its thick closure is all of
   `C`: every object is zero or lies in `P.triangEnvelope`, which for nonempty `P` is Mathlib's
   `ObjectProperty.IsClassicalTriangulatedGenerator`. `extensionClosure` does not include retracts;
   §1.3 proves that for a simple-minded collection the two closures of all shifts agree.
3. **t-structures.** t-structures are Mathlib's `CategoryTheory.Triangulated.TStructure`, with
   cohomological indexing: `t.le n` is `D^{≤ n}`, `t.ge n` is `D^{≥ n}`, `t.le n ⊆ t.le (n + 1)`, and
   the heart is `t.heart = t.le 0 ⊓ t.ge 0`. A t-structure is *bounded* when `∀ X, t.bounded X`.
   The abelian structure on the heart, whose short exact sequences are the distinguished triangles
   with vertices in the heart, and the cohomology functors `Hⁿ_t(X) = H⁰_t(X[n])` are those of
   EtaleDualityAndPerverseSheaves §2.1. The *t-amplitude* of a nonzero bounded `X` is the least
   interval `[m, n]` with `X ∈ t.ge m ⊓ t.le n`.
4. **Length categories.** An abelian category is a *length category* when every object is
   Artinian and Noetherian (Mathlib's `IsArtinianObject` and `IsNoetherianObject`). A t-structure
   has *length heart* when its heart is a length category (`HasLengthHeart` in `Suggested.lean`).
   No finiteness of the set of simple isomorphism classes is assumed unless stated. Composition
   series, their uniqueness and the multiplicity `[X : L]` of a simple object `L` in `X` are those of
   BridgelandStability §3.3.
5. **Simple-minded collections.** A collection is a family `S : ι → C` indexed by a type `ι`. Two
   collections `S : ι → C` and `S' : ι' → C` are *equivalent* when there is a bijection
   `σ : ι ≃ ι'` with `Sᵢ ≅ S'_{σ i}` for every `i`. Statements about "the set of simple objects"
   of a heart mean a collection containing exactly one object from each isomorphism class of simple
   objects; it exists when the heart is essentially small, which holds whenever `C` is.
6. **Bounded derived categories.** For an abelian category `A`, `Dᵇ(A)` in Layers 0–4 is Mathlib's
   `DerivedCategory.Bounded A`, with the t-structure `(DerivedCategory.TStructure.t).onBounded`, and
   `A` sits in its heart through Tau Ceti's `TauCeti.DerivedCategory.Bounded.singleFunctor A 0`,
   the lift of Mathlib's `DerivedCategory.singleFunctor A 0`. The homotopy category of
   bounded complexes is Tau Ceti's `TauCeti.HomotopyCategory.Bounded`, with localization functor
   `TauCeti.DerivedCategory.Bounded.Qh`. In Layers 5–6 `Dᵇ(A)` means the stable ∞-category of §5.1,
   whose homotopy category is identified with Mathlib's there.
7. **Filtered triangulated categories.** These follow Beilinson's Appendix with decreasing
   filtrations. A filtered triangulated category is `(DF, DF(≥ 0), DF(≤ 0), s, α)` with `s` a
   triangulated autoequivalence that *raises* the filtration index and `α : 𝟭 ⟶ s`; `DF(≥ n)` and
   `DF(≤ n)` are the essential images of `DF(≥ 0)` and `DF(≤ 0)` under `sⁿ`. In the model of a
   filtered complex `F^• X` (§4.2), `(sX)^n = F^{n−1} X`, `α` is the inclusion `F^n X ⊆ F^{n−1} X`,
   `gr^n X = cofib(F^{n+1} X → F^n X)`, and `DF(≥ 0)` (resp. `DF(≤ 0)`) consists of the `X` with
   `gr^n X = 0` for `n < 0` (resp. `n > 0`). This is the convention of DerivedDeRhamCohomology
   §1.14 for `DF(A)`. The natural transformation `α` is compatible with the shifts
   (`NatTrans.CommShift α ℤ`). The axioms are those of Schnürer, *Homotopy categories and
   idempotent completeness, weight structures and weight complex functors* (Definition 6.1, which
   makes Beilinson's precise), together with his axiom (fcat7) (§7.2 there; §4.1 here). Lurie's
   filtered objects (InfinityCategoryTheory, Part StableInfinityCategories §4.1.3) are increasing,
   functors `N(ℤ) → C`; §5.5 converts by `n ↦ −n`.
8. **∞-categories.** ∞-categories, stability, exact functors, t-structures on stable ∞-categories
   and hearts are those of InfinityCategoryTheory, Parts InfinityCategoryFoundations
   and StableInfinityCategories: quasicategories `C : SSet.{u}`, `IsStable C`, exact functors of
   Part StableInfinityCategories §2.3, and a t-structure on a stable `C` is a t-structure on its
   homotopy category (§3.1.2 there). Part StableInfinityCategories indexes t-structures
   homologically; this roadmap states every t-structure in Mathlib's cohomological indexing through
   its dictionary `C_{≥ n} = t.le (−n)`, `C_{≤ n} = t.ge (−n)`. Small abelian categories are
   `[SmallCategory A] [Abelian A]` in the universe `u` of the simplicial sets, so that `N(A)` (Mathlib's
   `CategoryTheory.nerve`) and all functor ∞-categories live in one universe.
9. **Exact ∞-categories and short-exact functors.** An *exact ∞-category* is Barwick's (Barwick,
   Definition 3.1; Klemenc, Definition 1.14): an additive ∞-category `E` (Part
   PrestableInfinityCategories §2.4.2) with two subcategories, the *cofibrations* `↣` and the
   *fibrations* `↠`, such that every morphism out of a zero object is a cofibration and every
   morphism into one is a fibration; pushouts of cofibrations and pullbacks of fibrations exist and
   are again cofibrations, resp. fibrations; and a square with top edge `f` and left edge `g` is a
   pushout with `f` a cofibration and `g` a fibration iff it is a pullback whose bottom edge is a
   cofibration and whose right edge is a fibration. An *exact sequence* is a bicartesian square
   `x ↣ y`, `y ↠ z` with the other two vertices zero (Klemenc, Definition 1.15). A functor of exact
   ∞-categories is *exact* when it preserves zero objects, cofibrations, fibrations, pushouts along
   cofibrations and pullbacks along fibrations (Barwick, Definition 4.1; Klemenc, Definition 3.18);
   one preserving finite coproducts is exact iff it preserves exact sequences (Klemenc, Proposition
   3.20). The nerve of a Quillen exact category (Tau Ceti `TauCeti.ExactStructure`,
   GrothendieckEulerForms §0.2), with inflations and deflations as cofibrations and fibrations, is an
   exact ∞-category whose exact sequences are the conflations (Klemenc, Example 1.16); a stable
   ∞-category with all morphisms as cofibrations and fibrations is one (Example 1.17), and exact
   functors between stable ∞-categories in this sense are the exact functors of Part
   StableInfinityCategories §2.3. For a small abelian `A` with its abelian exact structure
   (`TauCeti.ExactStructure.abelian`) and a stable `C`, a functor `F : N(A) → C` is *short-exact*
   when it sends zero objects to zero objects and sends the square of every short exact sequence
   `0 → X → Y → Z → 0` (vertices `X`, `Y` on the top row and `0`, `Z` on the bottom) to a pushout
   square, hence a fiber sequence `F X → F Y → F Z`. Short-exact functors are additive (finite sums
   are split short exact sequences), so they are exactly the exact functors `N(A) → C`. For exact
   ∞-categories `E₁, …, Eₙ` and `C`, a functor `E₁ × ⋯ × Eₙ → C` is *exact in each variable* when
   it is exact in each variable with the others fixed; for abelian sources this reads "short-exact
   in each variable".
10. **dg algebras.** dg conventions are DGAInfinity's: cohomological grading, differential of degree
    `+1`, right modules primary, `D(E)` and `Perf(E)` of DGAInfinity §§5.1, 5.5. A dg algebra `E`
    over a field `k` is *positive* when `Hⁿ(E) = 0` for `n < 0` and `H⁰(E)` is a finite product of
    division algebras `D₁ × ⋯ × D_r`; its *primitive summands* are the direct summands
    `P₁, …, P_r` of `E` in `Perf(E)` cut out by the central idempotents of `H⁰(E)`.
11. **Finite-dimensional algebras.** `Λ` is a finite-dimensional algebra over a field `k`, with no
    splitness or algebraic closure assumed; modules are left modules; `mod Λ` is
    `FGModuleCat Λ`, abelian because `Λ` is Noetherian. `End(L)` of a simple module is a division
    algebra finite over `k`, not assumed to be `k`.

## Layer 0: extension closures, length hearts and perverse composition series

### 0.1 Extension closures and filtrations

Define `extensionClosure P` (Convention 2) and prove:

- `X ∈ extensionClosure P` exactly when `X` is zero or has a *`P`-filtration*: objects
  `0 = X₀ → X₁ → ⋯ → X_r = X` with distinguished triangles `X_{k−1} → X_k → F_k → X_{k−1}[1]` and
  every `F_k ∈ P`. Equivalently `X` lies in Mathlib's `ObjectProperty.extensionProductIter P r` for
  some `r`, up to isomorphism and zero objects.
- *Cofiltrations* (Schnürer, *Simple-minded subcategories and t-structures*, Lemma 3.2): `X` has a
  `P`-filtration with factors `F₁, …, F_r` iff it has a cofiltration
  `X = X⁰ → X¹ → ⋯ → X^r = 0` with distinguished triangles `F_k → X^{k−1} → X^k → F_k[1]`; and the
  cone of `X_j → X` has a filtration with factors `F_{j+1}, …, F_r`. The route is the octahedral
  axiom applied to `X_{k−1} → X_k → X`.
- Monotonicity, idempotence, `extensionClosure (P ⊔ Q) ⊇ extensionClosure P`, and compatibility with
  shifts: `X ∈ extensionClosure P` iff `X[n] ∈ extensionClosure (P shifted by n)`.
- If `P` is closed under all shifts, `extensionClosure P` is a triangulated subcategory
  (Mathlib's `ObjectProperty.IsTriangulated`): the cone of `f : X → Y` is an extension of `X[1]`
  by `Y`.
- A triangulated functor `F` sends `extensionClosure P` into `extensionClosure (P.map F)`.

*Needs:* Mathlib `ObjectProperty`, `ObjectProperty.IsTriangulatedClosed₂`,
`ObjectProperty.extensionProduct`, `ObjectProperty.extensionProductIter`,
`ObjectProperty.IsTriangulated`, `ObjectProperty.map`.

**Checks.**
- In `Dᵇ(Vect_k^{fd})`, `extensionClosure (shifts {k} {0})` is the heart (complexes with cohomology in
  degree 0), while `extensionClosure (shifts {k} {0, 1})` contains `k ⊕ k[1]` and is not closed
  under the cone of the zero map `k[1] → k`, whose cone `k[2] ⊕ k` has a factor in degree `−2`;
  it is extension-closed but not triangulated, so the shift-closure hypothesis above cannot be
  dropped.
- The extension closure does not add retracts in general: in `Dᵇ(Vect_k^{fd})` the closure of
  `{k ⊕ k}` consists of the even-dimensional vector spaces in degree 0, which do not contain the
  summand `k`.

### 0.2 Length hearts and their simple objects

Let `t` be a bounded t-structure on `C` with length heart `A` and let `L` range over the simple
objects of `A`. Prove:

- `A = extensionClosure (simple objects)` inside `C`, using composition series and the
  identification of short exact sequences of `A` with distinguished triangles.
- `t.le 0` is the extension closure of `{L[n] : n ≥ 0}` and `t.ge 0` that of `{L[n] : n ≤ 0}`: the truncation triangles of a bounded object,
  refined by composition series of its cohomology objects.
- Every object of `C` lies in `extensionClosure {L[n] : n ∈ ℤ}`, so the simple objects generate `C`
  as a thick subcategory.
- *Schur.* For simple `L, L'`, `Hom(L, L') = 0` unless `L ≅ L'`, `End(L)` is a division ring, and
  `Hom(L, L'[m]) = 0` for `m < 0`.

*Needs:* §0.1; BridgelandStability §1.1 (bounded hearts, the filtration of a bounded object by its
cohomology) and §3.3 (composition series); EtaleDualityAndPerverseSheaves §2.1 (the abelian heart
and its short exact sequences); Mathlib `CategoryTheory.Simple`, `IsArtinianObject`,
`IsNoetherianObject`.

### 0.3 Detection by simple objects

For `t` bounded with length heart, prove (`le_zero_iff_of_hasLengthHeart` in `Suggested.lean`;
for `t = t_S` of §1.4 these are Schnürer, Corollary 4.5, and by §1.5 every such `t` has this form,
but the route below does not use Layer 1):

- `X ∈ t.le n` iff `Hom(X, L[m]) = 0` for every simple `L` and every `m < −n`.
- `X ∈ t.ge n` iff `Hom(L[m], X) = 0` for every simple `L` and every `m > −n`.
- `X ≅ 0` iff `Hom(X, L[m]) = 0` for every simple `L` and every `m ∈ ℤ`.
- If `X ∈ t.le n` and `L` is a simple quotient of `Hⁿ_t(X)`, the composite
  `X → Hⁿ_t(X)[−n] → L[−n]` is nonzero.

The route: the top cohomology object of a bounded `X` has a simple quotient, and the truncation
triangle maps `X` onto it.

*Needs:* §0.2; EtaleDualityAndPerverseSheaves §2.1 (cohomology detects bounded objects).

**Checks.**
- The length hypothesis is needed: in `Dᵇ(Ab)` with the standard t-structure, `ℚ` has no simple
  quotient, and `Hom(ℚ, L) = 0` for every simple abelian group `L = ℤ/p`, although `ℚ ∉ t.le (−1)`.
- The direction of shifts is fixed by the cohomological convention: for `X = L[1]`, which lies in
  `t.le (−1)`, the nonzero identity map sits in `Hom(X, L[1])`, with `m = 1 ≥ 1`, consistent with
  the first item at `n = −1`; a reading with `m > n` would forbid it.

### 0.4 Perverse composition series and multiplicities

Let `t` be bounded with length heart. A *perverse composition series* of `X` is a
filtration as in §0.1 whose factors are `L_k[−n_k]` with `L_k` simple and `n₁ ≤ n₂ ≤ ⋯ ≤ n_r`
(the first factor has the least cohomological degree, as in the truncation tower `τ_{≤ n−1} X → X`
read from the sub to the quotient). Define `perverseMultiplicity X L n := [Hⁿ_t(X) : L]`. Prove:

- Every object has a perverse composition series: splice composition series of the `Hⁿ_t(X)` into
  the filtration by truncations.
- In every perverse composition series of `X`, the number of factors isomorphic to `L[−n]` is
  `perverseMultiplicity X L n`.
- For a distinguished triangle `X → Y → Z → X[1]` with `Y`'s cohomology long exact sequence,
  `perverseMultiplicity Y L n ≤ perverseMultiplicity X L n + perverseMultiplicity Z L n`.
- In `K₀`: `[X] = Σ_{n, L} (−1)ⁿ perverseMultiplicity X L n · [L]`, through the isomorphism
  `AbelianK0 A ≃+ TriangulatedK0 C` of BridgelandStability §1.1, for essentially small `C`.

*Needs:* §§0.2–0.3; BridgelandStability §§1.1, 3.3; Tau Ceti `TauCeti.TriangulatedK0`,
`TauCeti.AbelianK0`.

**Checks.**
- The ordering hypothesis is needed for invariance: the triangle `L → 0 → L[1] → L[1]` is an
  unordered filtration of `0` with factors `L` and `L[1]`, whose multiplicities are not those of
  `0`; only the alternating sum in `K₀` survives.
- For `X = L ⊕ L[−1]`, `perverseMultiplicity X L 0 = perverseMultiplicity X L 1 = 1` and the
  class in `K₀` is `[L] − [L] = 0`, though `X ≠ 0`.

### 0.5 Degree estimates

Let `t` on `C` be bounded with length heart and `t'` any t-structure on `C'`. Prove:

- *Amplitude by factors.* `X ∈ t.ge m ⊓ t.le n` iff every factor `L[−p]` of one (equivalently
  every) perverse composition series of `X` has `m ≤ p ≤ n`.
- *Functor estimate.* If a triangulated `F : C → C'` sends every simple `L` of the heart into
  `t'.ge a ⊓ t'.le b`, then `F` sends `t.ge m ⊓ t.le n` into `t'.ge (m + a) ⊓ t'.le (n + b)`. In
  particular `F` is t-exact iff it sends every simple object into the heart of `t'`.
- *Hom estimate.* If `C` is `k`-linear over a field with finite-dimensional Hom spaces, then for all
  `X, Y` and `n`,
  `dim_k Hom(X, Y[n]) ≤ Σ perverseMultiplicity X L p · perverseMultiplicity Y L' q · dim_k Hom(L, L'[n + p − q])`,
  the sum over isomorphism classes of simple objects `L, L'` and integers `p, q`.
- *Vanishing.* If `X ∈ t.le a` and `Y ∈ t.ge b`, then `Hom(X, Y[n]) = 0` for `n < b − a`.

The route for the first three is induction on the length of a perverse composition series, with
the long exact Hom sequences of its triangles.

*Needs:* §0.4; Mathlib `CategoryTheory.Linear`, `Module.finrank`; EtaleDualityAndPerverseSheaves
§2.2 (t-exact functors).

**Checks.**
- The Hom estimate is sharp for `X = Y = L` and `n = 0`: both sides are `dim_k End(L)`.
- For `F = [1]` on `Dᵇ(Vect_k^{fd})`, simple objects go to `t.ge (−1) ⊓ t.le (−1)`, so `a = b = −1`,
  and `F` sends amplitude `[m, n]` to `[m − 1, n − 1]`; a sign error in the convention would give
  `[m + 1, n + 1]`.

### 0.6 Exact subcategories of triangulated categories

Let `P` be a full subcategory of a triangulated `C` that contains the zero objects, is closed under
isomorphisms, binary sums and extensions (`ObjectProperty.IsTriangulatedClosed₂`), and satisfies
`Hom(X, Y[−1]) = 0` for all `X, Y ∈ P`. No t-structure, finiteness or enhancement is assumed.
Prove (Dyer, *Exact subcategories of triangulated categories*, Theorem 2.1; the first item is
`exists_exactStructure_of_extensionClosed` in `Suggested.lean`):

- *Exact structure.* `P` carries a Quillen exact structure
  (`TauCeti.ExactStructure P.FullSubcategory`) whose conflations are the sequences `X → Y → Z` in
  `P` that extend to a distinguished triangle `X → Y → Z → X[1]`. The extension is unique: for such
  a triangle the third morphism `w` is the only one making it distinguished (Dyer, Lemma 1.4(f),
  from `Hom(X, Z[−1]) = 0`). The route checks Bühler's axioms: kernels and cokernels from the long
  exact Hom sequences and the vanishing in degree `−1`; composites of inflations from the octahedral
  axiom and closure under extensions; pushouts of inflations from the octahedral axiom applied to
  `X → Z ⊕ W → Z` (Dyer, §2.2).
- *`Ext¹`.* Sending a conflation `X ↣ Y ↠ Z` to its connecting morphism `w : Z → X[1]` is a bijection
  from equivalence classes of conflations to `Hom_C(Z, X[1])`, natural in `X` and `Z`, sending split
  conflations to `0` and the Baer sum to the sum; so it identifies the Yoneda `Ext¹_P(Z, X)` with
  `Hom_C(Z, X[1])` (Dyer, Theorem 2.1(b) and §2.3). Under this identification the connecting maps
  `Hom(M, Z) → Ext¹_P(M, X)` and `Hom(X, M) → Ext¹_P(Z, M)` of a conflation are composition with
  `w` (Dyer, Theorem 2.1(c)). In degree `0` the identification is the identity of `Hom_C(Z, X)`.
- *Extension closures.* For a family `S` with `Hom(Sᵢ, Sⱼ[−1]) = 0` for all `i, j`,
  `extensionClosure (shifts S {0})` satisfies the hypotheses (Dyer, Remarks after the statement):
  the vanishing in degree `−1` passes to extensions by the long exact Hom sequences of §0.1.
- *Hearts.* For a t-structure `t`, `t.heart` satisfies the hypotheses, and its exact structure is
  the abelian one (`TauCeti.ExactStructure.abelian` of the abelian structure of
  EtaleDualityAndPerverseSheaves §2.1), since both have as conflations the distinguished triangles
  with vertices in the heart. In particular `Ext¹_A(Z, X) ≅ Hom(Z, X[1])` for the heart `A`.

*Needs:* §0.1; GrothendieckEulerForms §0.2; EtaleDualityAndPerverseSheaves §2.1 (for the last item);
Tau Ceti `TauCeti.ExactStructure`, `TauCeti.ExactStructure.abelian`; Mathlib
`ObjectProperty.IsTriangulatedClosed₂`, `ObjectProperty.IsClosedUnderBinaryProducts`.

**Checks.**
- In `Dᵇ(Ab)`, the finitely generated free abelian groups in degree 0 satisfy the hypotheses: an
  extension of `ℤᵃ` by `ℤᵇ` is classified by `Ext¹(ℤᵃ, ℤᵇ) = 0`, so it is `ℤ^{a+b}`. The exact
  structure is the split one, and `Ext¹ = 0 = Hom(ℤᵃ, ℤᵇ[1])`. This exact category is not abelian:
  `2 : ℤ → ℤ` is a monomorphism and an epimorphism in it but not an isomorphism, so the theorem
  reaches beyond hearts.
- The vanishing in degree `−1` cannot be dropped: in `Dᵇ(Vect_k^{fd})` the extension closure of
  `{k, k[1]}` contains the distinguished triangle `k → 0 → k[1] → k[1]`, which would make the
  sequence `k → 0 → k[1]` a conflation, though `k → 0` is not a kernel of `0 → k[1]`. Here
  `Hom(k, k[1][−1]) = k ≠ 0`.
- For a simple-minded `S` (§1.1), the heart `extensionClosure (shifts S {0})` of §1.4 is the case of
  the third item, and its exact structure is abelian by the fourth.

## Layer 1: simple-minded collections and length hearts

### 1.1 Simple-minded collections

Define `IsSimpleMinded S` for `S : ι → C` (Koenig–Yang, Definition 3.2, there for finite
collections; `Suggested.lean`): every `Sᵢ` is nonzero;
`Hom(Sᵢ, Sⱼ[m]) = 0` for all `i, j` and `m < 0`; `Hom(Sᵢ, Sⱼ) = 0` for `i ≠ j`; every nonzero
endomorphism of `Sᵢ` is invertible; and `S` generates `C` as a thick subcategory (Convention 2).
Prove:

- Invariance under equivalence of collections (Convention 5) and under triangulated equivalences
  `C ≌ C'`.
- `S[n] = (Sᵢ[n])ᵢ` is simple-minded for every `n`.
- The members are pairwise non-isomorphic, and `End(Sᵢ)` is a division ring.

*Needs:* Mathlib `ObjectProperty.ofObj`, `ObjectProperty.triangEnvelope`, `Limits.IsZero`.

**Checks.**
- In `Dᵇ(Vect_k^{fd})`, `{k[n]}` is simple-minded for every `n`, and `{k, k[1]}` is not: with
  `Sᵢ = k`, `Sⱼ = k[1]` and `m = −1`, `Hom(Sᵢ, Sⱼ[m]) = Hom(k, k) ≠ 0`. Both objects are simple in
  some heart, but in different ones.
- `{k ⊕ k}` in `Dᵇ(Vect_k^{fd})` satisfies every condition but the division-ring one, since
  `End(k ⊕ k) = M₂(k)`.
- In the zero triangulated category the empty family is simple-minded: it is the set of simple
  objects of the heart of the only t-structure there, as §1.5 requires. Reading generation as
  Mathlib's `IsClassicalTriangulatedGenerator` alone would reject it, since the `triangEnvelope`
  of the empty property is empty and so does not contain the zero object.

### 1.2 Reordering filtrations

For `S` satisfying the first four conditions of §1.1 (not necessarily generating), prove
(Schnürer, Lemma 3.3, which swaps two adjacent factors `F_k, F_{k+1}` of any filtration whenever the
composite `F_{k+1} → X_k[1] → F_k[1]` vanishes, and Lemma 4.2, the ordered filtration):

- *Swap lemma.* Let `A → Y → B → A[1]` be distinguished with `A ≅ Sᵢ[a]`, `B ≅ Sⱼ[b]` and `a < b`.
  If `b > a + 1`, the triangle splits and `Y ≅ A ⊕ B`. If `b = a + 1`, then either `i = j` and the
  connecting map `B → A[1]` is an isomorphism or zero, or `i ≠ j` and it is zero; so `Y` is zero or
  `A ⊕ B`.
- *Ordered filtrations.* Every object of `extensionClosure (shifts S Set.univ)` has an
  `S`-filtration with factors `S_{i_k}[n_k]` and `n₁ ≥ n₂ ≥ ⋯ ≥ n_r`. The route is a bubble sort on
  adjacent factors using the swap lemma and the octahedral axiom; each step either removes an
  inversion or shortens the filtration.

*Needs:* §0.1; Mathlib `Pretriangulated`, `IsTriangulated`, `Triangle.mk`.

### 1.3 Idempotent completeness

Prove that a triangulated category with a bounded t-structure is idempotent complete (Mathlib
`IsIdempotentComplete`; Le–Chen, *Karoubianness of a triangulated category*, main theorem).
Deduce: if a triangulated subcategory `E ⊆ C` (an `ObjectProperty.IsTriangulated` closed under
isomorphisms) carries a bounded t-structure, then `E` is closed under retracts in `C`, since an
idempotent of an object of `E` splits in `E` and its image in `C` is unique up to isomorphism.

*Needs:* Mathlib `IsIdempotentComplete`, `ObjectProperty.IsStableUnderRetracts`,
`ObjectProperty.IsTriangulated`.

### 1.4 From a simple-minded collection to a t-structure

*The local theorem* (Schnürer, Theorem 4.4). Let `S : ι → C` satisfy the first four conditions of
§1.1 (nonzero members, no maps to negative shifts, Schur orthogonality in degree zero), with no
generation hypothesis, and let `E = extensionClosure (shifts S Set.univ)`, a triangulated
subcategory (§0.1) with Mathlib's pretriangulated structure on `E.FullSubcategory`. Prove
`exists_tStructure_on_extensionClosure` (`Suggested.lean`): `E` is the thick closure of `S`
(Convention 2);
`extensionClosure (shifts S (Set.Ici 0))` and `extensionClosure (shifts S (Set.Iic 0))` are the
aisle and coaisle of a bounded t-structure `t_S` on `E`; and its heart
`extensionClosure (shifts S {0})` is a length category whose simple objects are exactly the `Sᵢ` up
to isomorphism.

*The generating case.* Prove (Koenig–Yang, Proposition 5.4, there for finite collections in
`Dᵇ(mod Λ)` and in Hom-finite Krull–Schmidt triangulated categories; Al-Nofayee, *Simple objects in
the heart of a t-structure*; Schnürer, Theorem 4.4 with `E = C`; the statement here is for
arbitrary index types and arbitrary triangulated categories):
`exists_tStructure_of_isSimpleMinded` and `tStructure_eq_of_isSimpleMinded` of `Suggested.lean`.
For `S` simple-minded, `E = C` and `t.le 0 = extensionClosure (shifts S (Set.Ici 0))` and
`t.ge 0 = extensionClosure (shifts S (Set.Iic 0))` define a bounded t-structure; its heart is
`extensionClosure (shifts S {0})`, a length category whose simple objects are exactly the `Sᵢ` up to
isomorphism; and it is the only t-structure, bounded or not, whose heart contains every `Sᵢ`.

The route: let `E = extensionClosure (shifts S Set.univ)`, a triangulated subcategory (§0.1).
Orthogonality `Hom(t.le 0, (t.ge 0)[−1]) = 0` follows from the first condition of §1.1; truncation
triangles come from cutting an ordered filtration (§1.2) at the first factor of negative shift; so
the two properties form a bounded t-structure on `E`. By §1.3 `E` is closed under retracts, so it is
the thick closure of `S`, which is `C` when `S` generates. In an ordered filtration the first factor
maps nonzero to the object and the object maps nonzero to the last factor (Schnürer, Lemma 4.3), so
an object of the heart has a filtration with all shifts `0`; in the heart, a nonzero subobject of
`Sᵢ` has a first factor `Sⱼ` mapping nonzero to `Sᵢ`, so `j = i` and it is all of `Sᵢ`. Uniqueness:
a t-structure `t'` whose heart contains every `Sᵢ` has `t.le 0 ⊆ t'.le 0` and `t.ge 0 ⊆ t'.ge 0`,
since aisles and coaisles are closed under extensions; as `t'.le 0` is the left orthogonal of
`t'.ge 1 ⊇ t.ge 1`, also `t'.le 0 ⊆ t.le 0`, and dually `t'.ge 0 ⊆ t.ge 0`.

*Needs:* §§0.1, 1.1–1.3.

### 1.5 The bijection

Prove `isSimpleMinded_of_hasLengthHeart` (`Suggested.lean`): for a bounded t-structure with
length heart, the set of simple objects is simple-minded (§0.2). For an essentially small `C`
(Schnürer, Theorem 4.6, with no finiteness, Hom-finiteness, linearity or enhancement hypotheses),
deduce that `S ↦ t_S` and `t ↦ (simple objects of t.heart)` are mutually inverse bijections between
equivalence classes of simple-minded collections in `C` and bounded t-structures on `C` with length
heart. Prove equivariance: `t_{S[1]}` is `t_S` shifted by one (`t_{S[1]}.le 0 = t_S.le (−1)`), and a
triangulated autoequivalence `Φ` sends `t_S` to `t_{Φ S}`.

*Needs:* §§0.2, 1.4.

**Checks.**
- For `C = Dᵇ(A)` with `A` a length category with essentially small skeleton, the simple objects of
  `A` in degree zero form a simple-minded collection whose t-structure is the standard one.
- `Dᵇ(Ab)` has the standard bounded t-structure, but its heart is not a length category, and
  `{ℤ/p : p prime}` is not simple-minded: it does not generate, since `ℤ` is not in its thick
  closure (every object of the closure is torsion in each cohomological degree).

## Layer 2: finite-dimensional algebras

### 2.1 Simple-minded collections in `Dᵇ(mod Λ)`

Let `Λ` be a finite-dimensional algebra over `k` (Convention 11) with simple modules
`L₁, …, L_n` up to isomorphism. Prove:

- `mod Λ` is an essentially small length category with `n` simple objects, and `Dᵇ(mod Λ)` is
  essentially small with finite-dimensional Hom spaces over `k`.
- `(Lᵢ)` is a simple-minded collection in `Dᵇ(mod Λ)` whose t-structure is the standard one
  (§1.5).
- *Count* (`card_eq_of_isSimpleMinded` in `Suggested.lean`; Koenig–Yang, Corollary 5.5 with
  Proposition 5.4, there for finite collections; the route below also rules out infinite ones):
  every simple-minded collection in `Dᵇ(mod Λ)` has exactly `n` members. The route: its heart `A`
  has `AbelianK0 A ≅ ℤ^{#S}` when `S` is finite (BridgelandStability §8.2),
  `AbelianK0 A ≅ TriangulatedK0 (Dᵇ(mod Λ)) ≅ AbelianK0 (mod Λ) ≅ ℤⁿ` (BridgelandStability
  §1.1); if `S` had `n + 1` distinct members, their classes would be
  linearly independent in `K₀ ≅ ℤⁿ`, as the Jordan–Hölder multiplicities `[− : Sᵢ]` of the heart
  (BridgelandStability §3.3) are additive on short exact sequences and separate them.
- Every member of a simple-minded collection has `End(Sᵢ)` a division algebra finite over `k`.

*Needs:* Layer 1; §0.4; BridgelandStability §§1.1, 8.2; Mathlib `FGModuleCat`, its abelian
instance and `FGModuleCat` essential smallness; Tau Ceti `TauCeti.simpleClassBasis`,
`TauCeti.finiteModulesExactStructure_eq_abelian`.

**Checks.**
- For `Λ = k`, the simple-minded collections are the `{k[m]}`, `m ∈ ℤ`, and the bounded t-structures
  with length heart are the shifts of the standard one.
- Let `Λ` be the path algebra of the quiver with two vertices and one arrow, with simple modules
  `L, L'` such that `Ext¹(L, L') ≅ k` and `Ext¹(L', L) = 0`. Then `{L', L[1]}` is simple-minded
  (its degree-zero condition holds because `Hom(L', L[1]) = Ext¹(L', L) = 0`), while `{L, L'[1]}`
  is not, since `Hom(L, L'[1]) = Ext¹(L, L') ≠ 0`. A definition omitting the degree-zero
  orthogonality for distinct members would accept both.
- In the same algebra the indecomposable projectives `{P, P'}` are not simple-minded:
  `Hom(P', P) ≠ 0` for the projective cover `P` of `L` and `P'` of `L'` (the inclusion of the radical
  `L' = P'` into `P`).

### 2.2 Transport along derived equivalences

For a classical tilting module `T` with `Γ = End_Λ(T)ᵒᵖ` and the triangle equivalence
`Φ : Dᵇ(mod Γ) ≃ Dᵇ(mod Λ)` of TiltingTheory T3.3, prove that `Φ` carries the simple `Γ`-modules
to a simple-minded collection in `Dᵇ(mod Λ)` whose heart is the essential image of `mod Γ`
(§1.5 equivariance). For `T = Λ`, it is the standard collection.

*Needs:* §§1.5, 2.1; TiltingTheory T3.3.

## Layer 3: the dg endomorphism algebra of a simple-minded collection

### 3.1 Classical generators of algebraic triangulated categories

Let `𝒜` be a pretriangulated dg category over a field `k` (its `H⁰` is closed under the cones and
shifts of DGAInfinity §5.4 up to homotopy equivalence) with `H⁰(𝒜)` idempotent complete, and `G`
an object generating `H⁰(𝒜)` as a thick subcategory. Prove that the dg Yoneda functor
`Hom_𝒜(G, −) : 𝒜 → Mod(End_𝒜(G))` induces a triangle equivalence `H⁰(𝒜) ≃ Perf(End_𝒜(G))`
sending `G` to the free module (Keller, *On differential graded categories*, Theorem 3.8(b)). This
is the classical-generator form of the compact-generator theorem of DGAInfinity §6.4 (Keller,
*Deriving DG categories*, §4.3, for stable categories of Frobenius categories).

*Needs:* DGAInfinity §§5.4–5.5 (the Yoneda embedding of the pretriangulated envelope, `Perf` as
thick closure of the representables), §6.1; Mathlib `IsIdempotentComplete`.

### 3.2 Positive dg algebras

For a positive dg algebra `E` with primitive summands `P₁, …, P_r` (Convention 10), prove that
`(P₁, …, P_r)` is a simple-minded collection in `Perf(E)`: `Hom(Pᵢ, Pⱼ[m]) = eⱼ Hᵐ(E) eᵢ`, which
vanishes for `m < 0`, and for `m = 0` is `δᵢⱼ Dᵢ`; generation because `E = ⊕ Pᵢ`. The heart of
§1.4 is `extensionClosure {Pᵢ}`, and `⊕_{m} Hom(⊕Pᵢ, ⊕Pᵢ[m]) = H^*(E)` (Keller–Nicolás, *Weight
structures and simple dg modules for positive dg algebras*, Theorem 8.1, there for semisimple
`H⁰(E)` with each `Hᵖ(E)` finitely generated over `H⁰(E)`; §1.4 makes the finiteness unnecessary).

*Needs:* §§1.1, 1.4; DGAInfinity §§5.1, 5.5.

### 3.3 The dg description

For `𝒜` as in §3.1 and a finite simple-minded collection `S = (S₁, …, S_r)` in `H⁰(𝒜)`, prove that
`E = End_𝒜(S₁ ⊕ ⋯ ⊕ S_r)` is positive with `H⁰(E) ≅ ∏ End(Sᵢ)`, and that the equivalence of §3.1
for `G = ⊕ Sᵢ` sends `Sᵢ` to `Pᵢ` and `t_S` to `t_{(Pᵢ)}`. Conversely every positive dg algebra
arises from the collection of §3.2 in the dg enhancement of `Perf(E)` by DGAInfinity's perfect dg
modules, with `End(⊕ Pᵢ)` quasi-isomorphic to `E`. Prove the instance: for a finite-dimensional
`Λ`, `Dᵇ(mod Λ)` is `H⁰` of the dg quotient of bounded complexes of finitely generated modules by
the acyclic ones (DGAInfinity §§7.1–7.2), so §3.3 applies to the simple-minded collections of
Layer 2.

*Needs:* §§3.1–3.2; DGAInfinity §§6.3, 7.1–7.2.

**Checks.**
- For `Λ = k[x]/(x²)`, `S = {k}` and `E ≃ k[y]` with `|y| = 1` and zero differential (the Koszul
  dual, DGAInfinity Layer 11), so `Dᵇ(mod Λ) ≃ Perf(k[y])`; `Hom(k, k[m]) = k` for every `m ≥ 0`,
  which the nonnegativity of `E` reflects.
- `E = k[y]` with `|y| = 2` is positive, so `{E}` is simple-minded in `Perf(E)`, with heart
  equivalent to `Vect_k^{fd}`; here `Hom(E, E[2]) = k` while `Ext²` in the heart vanishes (§5.4
  Checks).

## Layer 4: filtered triangulated categories and Beilinson's realization functor

### 4.1 Filtered triangulated categories

A morphism of distinguished triangles `φ : T₁ → T₂` is *middling good* (`IsMiddlingGood` in
`Suggested.lean`; Neeman, *Some new axioms for triangulated categories*, Definition 2.4, as quoted in
Psaroudakis–Vitória, Remark 3.10) when there are a distinguished triangle `T₃` and a morphism
`ψ : T₂ → T₃` such that the three columns `T₁.objₖ → T₂.objₖ → T₃.objₖ → T₁.objₖ[1]` are
distinguished for suitable third maps, every square of the resulting `3 × 3` diagram commutes, and
the square at `T₃.obj₃ → T₁.obj₁[2]` anticommutes (BBD, 1.1.11).

Define `IsFilteredTriangulated ge0 le0 s α` (Beilinson, Appendix, the definition of an f-category;
Schnürer, *Homotopy categories and idempotent completeness, weight structures and weight complex
functors*, Definition 6.1 and §7.2; Psaroudakis–Vitória, Definition 3.1 and Remark 3.10;
`Suggested.lean`) for a triangulated category `DF`, object properties `DF(≥ 0)`, `DF(≤ 0)`, a
triangulated autoequivalence `s` and `α : 𝟭 ⟶ s` compatible with the shifts, with `DF(≥ n)`,
`DF(≤ n)` as in Convention 7: `DF(≥ 0)` and `DF(≤ 0)` are triangulated subcategories;
`DF(≥ 1) ⊆ DF(≥ 0)` and `DF(≤ 0) ⊆ DF(≤ 1)`; every object lies in some `DF(≤ n)` and some
`DF(≥ −n)`; `Hom(DF(≥ 1), DF(≤ 0)) = 0`; every object is an extension `A → X → B` with
`A ∈ DF(≥ 1)`, `B ∈ DF(≤ 0)`; `α_{sX} = s(α_X)`; for `X ∈ DF(≤ 0)` and `Y ∈ DF(≥ 0)`, composition
with `α_Y` is a bijection `Hom(X, Y) → Hom(X, sY)` (Schnürer's (fcat6), written for `s⁻¹Y`;
equivalently, precomposition with `α_X` is a bijection `Hom(sX, Y) → Hom(X, Y)` for `Y ∈ DF(≥ 1)`);
and (fcat7): for every `f : X → Y`, the morphism from a truncation triangle `A_X → X → B_X → A_X[1]`
of `X` (as in the extension axiom) to `s` of one of `Y`, whose components are `α` composed with the
induced maps `A_X → A_Y`, `f` and `B_X → B_Y`, is middling good (Schnürer, §7.2). The induced maps
exist and are unique by the vanishing axiom. Define a *filtered enhancement* of `D`
(`IsFilteredEnhancement`) as such a `DF` with a fully faithful triangulated `i : D → DF` whose
essential image is `DF(≥ 0) ⊓ DF(≤ 0)`.

Construct, following Beilinson's Appendix:

- the truncations `σ_{≥ n}`, `σ_{≤ n}`, right and left adjoint to the inclusions of `DF(≥ n)` and
  `DF(≤ n)`, with functorial triangles `σ_{≥ n+1} X → X → σ_{≤ n} X → σ_{≥ n+1} X [1]`;
- the graded pieces `grⁿ : DF → D`, `grⁿ X = i⁻¹(s^{−n} σ_{≤ n} σ_{≥ n} X)`, triangulated;
- the forgetful functor `ω : DF → D`, the unique triangulated functor with `ω ∘ i ≅ 𝟭` and
  `ω(α_X)` invertible for every `X`, with `Hom_D(ωX, Y) ≅ Hom_DF(X, iY)` for `X ∈ DF(≤ 0)` and
  `Hom_D(Y, ωX) ≅ Hom_DF(iY, X)` for `X ∈ DF(≥ 0)`.

*Needs:* Mathlib `Pretriangulated`, `IsTriangulated`, `Functor.CommShift`,
`Functor.IsTriangulated`, `Functor.IsEquivalence`, `ObjectProperty.map`, `Functor.essImage`.

**Checks.**
- In the model of §4.2, `ω` is the underlying complex `F^{−∞} X` and `gr⁰` of the filtration with
  `F^n X = X` for `n ≤ 0` and `0` for `n > 0` is `X`.
- In the model over `Vect_k^{fd}`, take `X = i(k) ∈ DF(≤ 0)` and `Y = s(i(k)) ∈ DF(≥ 1)`. Then
  `Hom(X, Y) = k`, `Hom(X, sY) = k` and composition with `α_Y` is the identity of `k`, while
  `Hom(Y, X) = 0`. An axiom system with the roles of `DF(≥ 1)` and `DF(≤ 0)` exchanged in the
  vanishing axiom would force `Hom(X, Y) = 0` and exclude the model.
- The bijectivity axiom must allow `Y ∈ DF(≥ 0)`, not only `Y ∈ DF(≥ 1)`. For a nonzero
  triangulated `D`, let `DF` be the ℤ-graded objects of `D` with finitely many nonzero components,
  `DF(≥ 0)` and `DF(≤ 0)` those concentrated in degrees `≥ 0` and `≤ 0`, `s` the degree shift and
  `α = 0`. Every other axiom holds, (fcat7) included (a zero morphism of triangles is middling good),
  and for `Y ∈ DF(≥ 1)` both `Hom(X, Y)` and `Hom(X, sY)` vanish when `X ∈ DF(≤ 0)`. But for `X = Y`
  nonzero in degree 0, `Hom(X, Y) ≠ 0 = Hom(X, sY)`. This `DF` has no forgetful functor: `ω(α_X)`
  invertible and `ω ∘ i ≅ 𝟭` would force `D = 0`.

### 4.2 The filtered derived category of an abelian category

For an abelian `A` with `[HasDerivedCategory (ℤᵒᵖ ⥤ A)]`, define `DFᵇ(A)` as the full subcategory
of `DerivedCategory (ℤᵒᵖ ⥤ A)` on objects `X` with each `X^n` bounded, `X^n ≅ 0` for `n ≫ 0`, and
`X^{n+1} → X^n` an isomorphism for `n ≪ 0`, with `(sX)^n = X^{n−1}` and `α` the transition maps.
Prove that it is a filtered enhancement of `Dᵇ(A)`, with `i` the constant filtration in degree 0,
`ω X = X^n` for `n ≪ 0` and `grⁿ X = cofib(X^{n+1} → X^n)` (Beilinson, Appendix, the example of
filtered complexes; Schnürer, *Homotopy categories …*, §6.1, Proposition 6.3;
DerivedDeRhamCohomology §1.14 for the conventions). In particular prove (fcat7) for `DFᵇ(A)`
(Schnürer, *Homotopy categories …*, Lemma 7.4, for the model by filtered complexes). The route:
replace a diagram functorially by one with monomorphic transition maps (the mapping telescope);
then the truncations and `α` are induced by functors on complexes of diagrams, the truncation
triangle of `X` is the triangle of a short exact sequence of complexes, and the morphism of
truncation triangles induced by `f` is the image of a morphism of short exact sequences, which the
mapping cones of its three components complete to a `3 × 3` diagram.

*Needs:* §4.1; Mathlib `DerivedCategory`, `HasDerivedCategory`; DerivedDeRhamCohomology §1.14.

### 4.3 The filtered t-structure

For a filtered enhancement of `D` and a t-structure `t` on `D` with heart `A`, prove that
`t_F.le 0 = {X : grⁿ X ∈ t.le n ∀ n}`, `t_F.ge 0 = {X : grⁿ X ∈ t.ge n ∀ n}` is a t-structure on
`DF`, bounded if `t` is, and that `X ↦ (grⁿ X [n], dⁿ)`, with `dⁿ` the connecting map of the
triangle `gr^{n+1} X → (σ_{≤ n+1} σ_{≥ n} X) → grⁿ X`, is an equivalence from its heart to bounded
cochain complexes in `A` (Beilinson, Appendix; BBD, §3.1).

*Needs:* §4.1; Mathlib `TStructure`, `CochainComplex`, `HomologicalComplex`.

**Checks.**
- In `DFᵇ(A)` with the standard `t`, the heart consists of the filtered complexes isomorphic to
  complexes with their stupid filtration `Fⁿ K = σ^{≥ n} K`, and the equivalence sends `K` to `K`;
  using `t.le (−n)` in place of `t.le n` would exclude the stupid filtration of a complex `K`
  concentrated in degree 1 with `K¹ ≠ 0`, whose `gr¹ = K¹[−1]` lies in degree 1 rather than −1.

### 4.4 The realization functor

Let `t` be bounded on `D` with heart `A` (identified through `e : A ≌ t.heart.FullSubcategory`) and
let `D` have a filtered enhancement. Define `real` as the composite of the equivalence of §4.3 with
the inclusion of the heart and `ω`, on bounded complexes; prove that it factors through
`TauCeti.HomotopyCategory.Bounded A` and then through `Qh` to a functor `real : Dᵇ(A) → D`. Prove
(BBD, §3.1, the construction of `real` and its exactness; Psaroudakis–Vitória, Theorem 3.11; the
first two items are `exists_realization` in `Suggested.lean`):

- `real` is triangulated, t-exact for `(DerivedCategory.TStructure.t).onBounded` and `t`, and
  `real ∘ singleFunctor A 0 ≅ e.functor ⋙ t.heart.ι`;
- for `X, Y ∈ A` the maps `Extⁱ_A(X, Y) = Hom_{Dᵇ(A)}(X, Y[i]) → Hom_D(X, Y[i])` are bijective for
  `i ≤ 1` and injective for `i = 2` (BBD, Remark 3.1.17; the case `i ≤ 1` is restated in
  Psaroudakis–Vitória, Theorem 3.11(ii)); for `i = 1` the composite with the
  identification of Yoneda `Ext¹_A` with `Hom_{Dᵇ(A)}(X, Y[1])` is Dyer's bijection of §0.6 for the
  heart of `t`;
- for the enhancement `DFᵇ(A)` of §4.2 and `D = Dᵇ(A)`, `real ≅ 𝟭`.

Triangulatedness is where (fcat7) enters (Psaroudakis–Vitória, Appendix A by Cabezuelo Fernández
and Schnürer, Proposition A.2 and Theorem A.3). The construction gives a functor of categories with
translation. For a morphism `f : X → Y` in the heart of `t_F`, complete `f ∘ α : s⁻¹X → Y` to a
distinguished triangle `s⁻¹X → Y → Z → (s⁻¹X)[1]`; by induction on the filtration length, using
(fcat7) for the inductive step, the equivalence of §4.3 sends `Y → Z → (s⁻¹X)[1]` to the mapping
cone sequence of the complex map of `f`. So `real` sends the standard triangles of
`TauCeti.HomotopyCategory.Bounded A` to distinguished triangles. Psaroudakis–Vitória (Remark
3.12(ii)) take triangulatedness to be implicit in Beilinson's Appendix, whose axioms do not
include (fcat7), and know of no proof of it that does without (fcat7).

*Needs:* §§4.1–4.3; §0.6 (to name the `Ext¹` comparison); Tau Ceti
`TauCeti.HomotopyCategory.Bounded`, `TauCeti.DerivedCategory.Bounded.Qh`,
`TauCeti.DerivedCategory.Bounded.singleFunctor`;
Mathlib `DerivedCategory.Bounded`, `DerivedCategory.singleFunctor`, `Functor.TExact`,
`TStructure.onBounded`, `Abelian.Ext`.

### 4.5 When realization is an equivalence

For `real` as in §4.4, and more generally for any triangulated `F : Dᵇ(A) → D` extending the
inclusion of the heart, prove (BBD, Proposition 3.1.16, restated with the effaceability conditions as Psaroudakis–Vitória,
Theorem 3.11(iii)–(iv); `isEquivalence_iff_effaceable` in
`Suggested.lean`) that the following are equivalent: `F` is an equivalence; `F` is fully faithful;
the maps `Extⁱ_A(X, Y) → Hom_D(X, Y[i])` are bijective for all `i`; for all `X, Y ∈ A`, `n > 0` and
`f : X → Y[n]` there is a monomorphism `j : Y ↪ Y'` in `A` with `j[n] ∘ f = 0`; and the dual
condition with an epimorphism `X' ↠ X`. The route: dévissage on the amplitude through §0.1-type
induction for full faithfulness, the effaceability condition giving surjectivity on `Extⁿ` by
induction on `n`, and essential surjectivity because `t` is bounded and `F` is t-exact.

*Needs:* §4.4; BridgelandStability §1.1; EtaleDualityAndPerverseSheaves §2.1.

**Checks.**
- For `D = Dᵇ(A)` every `f : X → Y[n]` with `n > 0` is effaced by the embedding of `Y` into the first
  middle term `E₁` of a Yoneda extension `0 → Y → E₁ → ⋯ → E_n → X → 0` representing it, so
  `F = 𝟭` passes.
- For `D = Perf(k[y])`, `|y| = 2`, with the t-structure of §3.2 (heart `≃ Vect_k^{fd}`) and the
  filtered enhancement of §5.5, the class `y : E → E[2]` is not effaceable, since every
  monomorphism in `Vect_k^{fd}` splits; so realization is not an equivalence. This Check uses
  §§3.2 and 5.5 as examples; they are not inputs of §4.5.

## Layer 5: stable hulls and the bounded derived ∞-category

### 5.1 The bounded derived ∞-category

For a small exact category `E` (a small additive category with `TauCeti.ExactStructure E`), let
`Chᵇ(E)` be the full dg subcategory of Tau Ceti's dg category of cochain complexes
(`TauCeti.linearHomComplexEnrichedCategory`, `TauCeti.DGFullSubcategory`) on bounded complexes, and
`Acᵇ(E) ⊆ Chᵇ(E)` that of bounded acyclic complexes: those spliced from conflations of `E`, each
differential factoring as a deflation followed by an inflation (Bühler, §10). Prove that
`N_dg(Chᵇ(E))` (Tau Ceti's `TauCeti.dgNerve`) is stable, as a stable subcategory of the stable
`N_dg(Ch(E))` (DerivedInfinityCategories §2.4.1, with the closure criterion of Part
StableInfinityCategories §2.1). Define `Dᵇ(E) := N_dg(Chᵇ(E)) / ⟨Acᵇ(E)⟩`, the Verdier quotient of
Part StableInfinityCategories §6.3 by the thick subcategory generated by `N_dg(Acᵇ(E))` (BCKW,
§7.4, before Proposition 7.4.11), with `ι_E : N(E) → Dᵇ(E)` the composite of the inclusion in degree
0 with the quotient. Prove:

- `Dᵇ(E)` is stable. For the split exact structure `Acᵇ(E)` consists of contractible complexes and
  `Dᵇ(E) ≃ N_dg(Chᵇ(E))`.

For a small abelian `A` with its abelian exact structure, prove further:

- `N_dg(Acᵇ(A))` is itself a stable subcategory, and the quotient is the localization at
  quasi-isomorphisms.
- Its homotopy category is equivalent, as a triangulated category, to Mathlib's
  `DerivedCategory.Bounded A`, compatibly with `ι_A` and `singleFunctor A 0`: combine
  DerivedInfinityCategories §2.4.3 (the homotopy category of the dg nerve is Mathlib's homotopy
  category of complexes), Part StableInfinityCategories §6.3.1 (`h(C/D)` is the Verdier quotient)
  and Tau Ceti's `TauCeti.DerivedCategory.Bounded.Qh`.
- The standard t-structure on `Dᵇ(A)` (Part StableInfinityCategories §3.1.2 applied to Mathlib's
  t-structure through this equivalence) is bounded with heart the essential image of `ι_A`, and
  `ι_A` is an equivalence onto the heart (Part StableInfinityCategories §3.3.3).
- If `A` has enough projectives, `Dᵇ(A)` is equivalent, t-exactly and compatibly with `ι_A`, to the
  full subcategory of `D⁻(A)` (DerivedInfinityCategories §4.2.1) on its bounded objects.

*Needs:* GrothendieckEulerForms §0.2; DerivedInfinityCategories §§2.4.1, 2.4.3, 4.2.1, 4.5.1; Part
StableInfinityCategories §§2.1, 3.1.2, 3.3.3, 6.3.1–6.3.3, 8.1.1; Tau Ceti `TauCeti.ExactStructure`,
`TauCeti.ExactStructure.abelian`, `TauCeti.dgNerve`, `TauCeti.dgNerve.quasicategory`,
`TauCeti.dgNerve.homotopyCategoryEquiv`, `TauCeti.DGFullSubcategory`,
`TauCeti.linearHomComplexEnrichedCategory`, `TauCeti.DerivedCategory.Bounded.Qh`; Mathlib
`DerivedCategory.Bounded`.

**Checks.**
- For `A = Vect_k^{fd}` (a small skeleton), every object of `Dᵇ(A)` is equivalent to a finite sum of
  shifts of `k`, and `π₀ Map(k, k[n])` is `k` for `n = 0` and zero otherwise.
- `N_dg(Chᵇ(A))` itself is not `Dᵇ(A)`: for `A = Ab^{fg}`, the acyclic complex `ℤ → ℤ → ℤ/2`
  is nonzero in `N_dg(Chᵇ(A))` and zero in `Dᵇ(A)`.

### 5.2 Bounded complexes as the stable envelope of an additive category

For a small additive `𝒜` and a stable `C`, prove that restriction along the inclusion in degree 0
is an equivalence from exact functors `N_dg(Chᵇ(𝒜)) → C` to functors `N(𝒜) → C` preserving finite
coproducts (Bunke–Cisinski–Kasprowski–Winges, Theorem 7.4.9; Sosnilo, Proposition 3.3(2), the
weight-complex form). GeneralAlgebraicKTheoryPartII §3.2 owns, for a small idempotent-complete
additive ∞-category, the idempotent-complete stable envelope `Stab`, the thick closure of the
additive spectral Yoneda objects, with its universal property for idempotent-complete stable
targets. Write `𝒜^♮` for the idempotent completion of `𝒜` (Mathlib's `Karoubi`). This subsection
owns the refinement without idempotent completion: `N_dg(Chᵇ(𝒜))` is the smallest stable
subcategory of `Stab(N(𝒜^♮))` containing the representables of objects of `𝒜`, its idempotent
completion is `Stab(N(𝒜^♮))`, and the universal property above holds for every stable `C`.
The route is that of Bunke–Cisinski–Kasprowski–Winges. The Yoneda functor
identifies `N_dg(Chᵇ(𝒜))` with the smallest stable subcategory `K` of the stable `P_Σ(N(𝒜); Sp)`
containing the representables (their Proposition 7.4.5 and its proof, through additive presheaves
of abelian groups on `𝒜`). For small `C`, to which the general case reduces because the image of a
functor out of a small category lies in a small stable subcategory, `Ind(C)` is presentable and
stable, and since `P_Σ(N(𝒜); Sp)` is compactly generated by the shifts of the representables,
exact functors `K → C` are the colimit-preserving functors `P_Σ(N(𝒜); Sp) → Ind(C)` that send the
representables into `C`. By the universal property of the stable `P_Σ` (Part
StableInfinityCategories §10.4; Sosnilo, Lemma 3.2) these are the functors `N(𝒜) → C` preserving
finite coproducts.

*Needs:* §5.1; GeneralAlgebraicKTheoryPartII §3.2; DerivedInfinityCategories §2.4.1; Part
StableInfinityCategories §§1.1, 2.1, 2.3, 6.1, 10.2–10.4; Part PresentableInfinityCategories §1.6.1; Part PresheavesAndCompletions §6.5.3.

### 5.3 The stable hull of an exact ∞-category, and the universal property of `Dᵇ`

*The stable hull* (Klemenc, *The stable hull of an exact ∞-category*). For a small exact
∞-category `E` (Convention 9), let `P_{Σ,f}(E)` be the smallest full subcategory of `P_Σ(E)`
containing the representables and closed under finite colimits (Klemenc, Definition 2.1); it is
prestable (Proposition 2.5), and restriction to `E` is an equivalence from right exact functors out
of it to finite-coproduct-preserving functors (Proposition 2.2). The *acyclic* objects of the
Spanier–Whitehead envelope `SW(P_{Σ,f}(E))` (Part PrestableInfinityCategories §2.2) form the stable
subcategory generated by the *primitive acyclic* objects, the cofibers of `cofib(î) → ẑ` for the
exact sequences `x ↣ y ↠ z` of `E`, and their positive and negative suspensions and cofibers
(Definitions 2.7, 2.14, Proposition 2.8). Define the stable hull
`H^st(E)` as the Verdier quotient of `SW(P_{Σ,f}(E))` by the acyclic objects, with
`η_E : E → H^st(E)` (Definition 3.1, Remark 3.3). Prove (Klemenc, Theorem 1):

- *Universal property* (Proposition 3.22): for every stable `C`, restriction along `η_E` is an
  equivalence `stableHull : Fun^{ex}(H^st(E), C) ≃ Fun^{ex}(E, C)`, natural in exact functors
  `C → C'`. Hence `H^st` is left adjoint to the inclusion of small stable ∞-categories into small
  exact ∞-categories, with unit `η` (Corollary 3.24).
- *Embedding* (Propositions 3.17 and 3.25, Corollary 3.21): `η_E` is fully faithful, exact, and
  reflects exact sequences, and its essential image is closed under extensions. Consequently
  (Klemenc, Corollary in the introduction) an additive ∞-category with two subcategories is exact
  iff it embeds fully faithfully and extension-closed in a stable ∞-category so that cofibrations,
  resp. fibrations, are the maps whose cofiber, resp. fiber, lies in the image.
- *Size* (Klemenc, §3.1, Lemmas 3.9–3.10 and Proposition 3.11): `H^st(E)` is essentially small
  when `E` is small, since `SW(P_{Σ,f}(E))` is generated by `E` under finite suspensions and
  extensions and its mapping spaces are small.

The input that `P_Σ(E)` of a small additive ∞-category is prestable, with heart the additive
presheaves of abelian groups on `hE` (Klemenc, Proposition 1.13; SAG, Proposition C.1.5.7), is a
target of this subsection for additive ∞-categories in general; Part PrestableInfinityCategories
§2.4.3 proves the case of nerves of additive categories, which suffices for `E = N(E₀)` below.

*Ordinary exact categories* (Klemenc, Corollary 3.29; BCKW, Corollary 7.4.12). For a small exact
category `E`, prove that `ι_E : N(E) → Dᵇ(E)` (§5.1) is a stable hull: there is an equivalence
`Dᵇ(E) ≃ H^st(N(E))` under `N(E)`, so that restriction along `ι_E` is an equivalence
`stableHull : Fun^{ex}(Dᵇ(E), C) ≃ Fun^{ex}(N(E), C)` onto the functors preserving finite
coproducts and sending conflations to cofiber sequences. The route (BCKW, Proposition 7.4.11 and
Corollary 7.4.12): the universal property of the Verdier quotient (Part StableInfinityCategories
§6.3.3) and §5.2 identify the left side with additive functors `N(E) → C` whose extension to
`N_dg(Chᵇ(E))` kills `Acᵇ(E)`; by induction on the amplitude, using the stupid truncations, the
extension sends short exact sequences of bounded complexes that are degreewise conflations to
cofiber sequences as soon as `F` sends conflations to cofiber sequences, and a bounded acyclic
complex of amplitude `N` is an extension of an acyclic complex of amplitude `< N` by a contractible
two-term one, so the extension kills `Acᵇ(E)` iff `F` sends conflations to cofiber sequences.

*Abelian categories.* For a small abelian `A` with its abelian exact structure, the exact functors
`N(A) → C` are the short-exact functors (Convention 9), so restriction along `ι_A` is an equivalence
`stableHull : Fun^{ex}(Dᵇ(A), C) ≃ Fun^{sex}(N(A), C)` (Klemenc, Theorem 1 and Corollary 3.29;
BCKW, Corollary 7.4.12).

Prove the API: the equivalences are natural in exact functors `C → C'`; for an exact functor
`f : E → E'` of exact categories, `Dᵇ(f)` is the extension of `ι_{E'} ∘ N(f)`, and for abelian
categories it agrees on homotopy categories with Tau Ceti's `Functor.mapBoundedDerivedCategory`;
`Dᵇ(E × E') ≃ Dᵇ(E) × Dᵇ(E')` and `H^st(E × E') ≃ H^st(E) × H^st(E')`.

*Needs:* §§5.1–5.2; Part PrestableInfinityCategories §§2.1–2.4 (prestable ∞-categories, the
Spanier–Whitehead envelope and its universal property, additive ∞-categories, `P_Σ` of an additive
category); Part PresentableInfinityCategories §7.1 (`P_Σ`); Part StableInfinityCategories §§2.1,
2.3, 6.3.1–6.3.3 (Verdier quotients and their universal property); GrothendieckEulerForms §0.2; Tau
Ceti `TauCeti.ExactStructure`, `TauCeti.ExactStructure.abelian`,
`CategoryTheory.Functor.mapBoundedDerivedCategory`.

**Checks.**
- The inclusion `ι_A` is short-exact. For `A = Ab^{fg}` (a small skeleton), `ι_A ∘ (− ⊗ ℤ/2)` is
  additive but not short-exact: it sends `0 → ℤ → ℤ → ℤ/2 → 0` (first map `2`) to a square whose
  top map is zero, with cofiber `ℤ/2 ⊕ ℤ/2[1]` rather than `ℤ/2`. So no exact functor
  `Dᵇ(A) → Dᵇ(A)` restricts to it; the derived tensor product restricts to a different functor.
- For `A = 0`, `Dᵇ(A) ≃ 0` and both sides are contractible.
- For a small additive `𝒜` with the split exact structure every additive functor is exact, and the
  universal property is that of `N_dg(Chᵇ(𝒜))` in §5.2, consistently with `Dᵇ(𝒜) ≃ N_dg(Chᵇ(𝒜))`
  of §5.1. For `𝒜` the finitely generated free abelian groups, with the exact structure inherited
  from `Ab` (which is the split one), `Dᵇ(𝒜) ≃ Dᵇ(Ab^{fg})`, since `ℤ` has global dimension 1.
- For a stable `C` with all maps as cofibrations and fibrations, `η_C` is an equivalence, since
  `C` itself has the universal property.

### 5.4 Realization for stable ∞-categories

Let `C` be a small stable ∞-category with a bounded t-structure and heart `C♥ ≃ N(A)`,
`A = h(C♥)` (Part StableInfinityCategories §3.3.3). Prove that the inclusion `N(A) → C` is
short-exact (Part StableInfinityCategories §3.3.1), and define `real_C : Dᵇ(A) → C` as its image
under `stableHull⁻¹`. Prove:

- `real_C` is t-exact, restricts to the inclusion of the heart, and is unique up to a contractible
  space of choices among exact functors with this restriction (Bunke–Cisinski–Kasprowski–Winges,
  Remark 7.4.13).
- On homotopy categories it induces bijections on `Extⁱ` for `i ≤ 1` and injections for `i = 2`;
  it is an equivalence iff it is fully faithful iff positive-degree maps between heart objects are
  effaceable (the conditions of §4.5).
- *Naturality.* For a t-exact `F : C → C'`, `F ∘ real_C ≃ real_{C'} ∘ Dᵇ(hF♥)`.
- *Recognition.* `C` is equivalent to `Dᵇ(A)` by a t-exact equivalence extending the identity of
  the heart iff the effaceability condition holds; when `A` has enough projectives this agrees with
  DerivedInfinityCategories §5.6.1 restricted to bounded objects (HA, Proposition 1.3.3.7).

The second item uses no filtered enhancement. Through §5.1, `h(real_C)` is a triangulated functor
`F : DerivedCategory.Bounded A → hC` (Part StableInfinityCategories §2.3) with
`F ∘ singleFunctor A 0` isomorphic to the inclusion of the heart, and the comparison holds for
every such `F`. In negative degrees both sides vanish; in degree 0 the comparison is bijective
because `singleFunctor A 0` and `F ∘ singleFunctor A 0` are fully faithful. In degree 1, `F` sends
the triangle of a short exact sequence of `A` to a distinguished triangle on the same sequence,
whose third map is unique (Dyer, Lemma 1.4(f)); so, with both sides identified with Yoneda
`Ext¹_A` by §0.6, the comparison is the identity. In degree 2, every `α ∈ Ext²_A(X, Y)` is the
connecting map `X → L[1]` of a short exact sequence `0 → L → M → X → 0` of `A` followed by a class
`δ ∈ Ext¹_A(L, Y)`; if `F(α) = 0`, the degree-1 bijections for `(M, Y)` and `(L, Y)` make `δ` the
restriction of a class in `Ext¹_A(M, Y)`, so `α = 0` (the injectivity step of the proof of
Psaroudakis–Vitória, Theorem 3.11(iii), at `n = 2`, which uses only these properties of `F`). The
equivalence criterion is §4.5 for `F`.

*Needs:* §§0.6, 4.5, 5.1, 5.3; Part StableInfinityCategories §§1.7, 2.3, 3.3.1, 3.3.3, 3.5.1,
8.1.1; DerivedInfinityCategories §5.6.1.

**Checks.**
- For `C = Dᵇ(A)`, `real_C ≃ 𝟭`.
- For `C` the stable ∞-category of perfect modules over the formal dg algebra `k[y]`, `|y| = 2`
  (the dg nerve of DGAInfinity's perfect dg modules, with the t-structure of §3.2), `real_C` is
  not full: `Ext²_{Vect_k^{fd}}(k, k) = 0 → Hom(k, k[2]) = k`, injective and not surjective, as
  the second item allows.

### 5.5 Filtered objects as a filtered enhancement

For a small stable `C`, let `Filᵇ(C)` be the full subcategory of Lurie's filtered objects
(Part StableInfinityCategories §4.1.3), reindexed by `n ↦ −n` to decreasing filtrations, on the
filtrations that are zero for `n ≫ 0` and constant for `n ≪ 0`. Prove that `h(Filᵇ(C))`, with the
reindexing autoequivalence and its natural map, is a filtered enhancement of `hC` in the sense of
§4.1, and that for a bounded t-structure on `C` the realization functor of §4.4 for this
enhancement is isomorphic to `h(real_C)`. The route for (fcat7): the truncations and `α` are
functors of ∞-categories, so the morphism of truncation triangles induced by `f` is the image of a
morphism of cofiber sequences in `Filᵇ(C)`; the cofibers of its three components form a third
cofiber sequence, and the resulting `3 × 3` diagram of cofiber sequences has distinguished rows and
columns in the homotopy category, with the anticommuting corner of §4.1.

*Needs:* §§4.1, 4.4; §5.4 (the definition of `real_C`); Part StableInfinityCategories §§1.7,
4.1.1–4.1.3, 2.1.

## Layer 6: multi-variable and monoidal stable hulls

### 6.1 The multi-variable universal property

For small exact ∞-categories `E₁, …, Eₙ` and small stable `C`, prove that restriction along
`η_{E₁} × ⋯ × η_{Eₙ}` is an equivalence from functors `H^st(E₁) × ⋯ × H^st(Eₙ) → C` exact in each
variable to functors `E₁ × ⋯ × Eₙ → C` exact in each variable (Convention 9). The route is
induction on `n` by currying (Mathlib's cartesian closed structure on `SSet`, `ihom`):
`Fun^{ex}(H^st(E₂), C)` is stable (Part StableInfinityCategories §2.1), and §5.3 is natural in `C`
and identifies it with `Fun^{ex}(E₂, C)`, so
`Fun^{ex}(H^st(E₁), Fun^{ex}(H^st(E₂), C)) ≃ Fun^{ex}(E₁, Fun^{ex}(E₂, C))`. For small abelian
`A₁, …, Aₙ`, with `H^st(N(Aᵢ)) ≃ Dᵇ(Aᵢ)` (§5.3), this is the equivalence between functors
`Dᵇ(A₁) × ⋯ × Dᵇ(Aₙ) → C` exact in each variable and functors `N(A₁) × ⋯ × N(Aₙ) → C` short-exact
in each variable.

*Needs:* §5.3; Part StableInfinityCategories §2.1; Mathlib `SSet` cartesian closed structure,
`ihom`.

**Checks.**
- A functor exact in each variable need not be exact on the product:
  `⊗ : Dᵇ(Vect_k^{fd}) × Dᵇ(Vect_k^{fd}) → Dᵇ(Vect_k^{fd})` sends `(X, 0)` and `(0, Y)` to `0` but
  their sum `(X, Y)` to `X ⊗ Y`, so it is not additive on the product; a universal property stated
  for exact functors out of the product would not see the tensor product.

### 6.2 The ∞-operads of exact categories

Construct, using the ∞-operads of GeneralizedCohomology G2.11 (finite pointed sets, ∞-operads as
fibrations over `N(Fin_*)`, `Assoc^⊗`, algebras as inert-preserving sections) and the O-monoidal
∞-categories and operadic algebras of EnhancedDerivedSheaves E5:abstract.1–E5:abstract.2:

- the cartesian ∞-operad `Cat_∞^×` of small ∞-categories (HA, §2.4.1, the cartesian structure);
- its sub-∞-operad `Exc^⊗` whose colours are the small exact ∞-categories (Convention 9) and whose
  multimorphisms are the functors exact in each variable;
- its full sub-∞-operads `Ab^{ex,⊗}` (the colours `N(A)`, `A` small abelian with its abelian exact
  structure, whose multimorphisms are the functors short-exact in each variable) and `Cat^{Ex,⊗}`
  (the small stable colours, whose multimorphisms are the functors exact in each variable, HA,
  §4.8.1).

Prove that `Ab^{ex,⊗}` is equivalent to the operadic nerve (HA, §2.1.1) of the simplicial
coloured operad of small abelian categories, multi-exact functors and natural isomorphisms.

*Needs:* GeneralizedCohomology G2.11 (*Categorical model and functor spaces*, and the
monoidal/fibration foundations); EnhancedDerivedSheaves E5:abstract.1–E5:abstract.2;
Part StableInfinityCategories §§1.1, 2.3.

### 6.3 The operadic stable hull

Prove that `Cat^{Ex,⊗} ⊆ Exc^⊗` is reflective at the level of multimorphisms: for every colour `E`
the map `η_E` exhibits `H^st(E)` as a localization, and for colours `E₁, …, Eₙ` and a stable colour
`C`, precomposition with the units is an equivalence on multimorphism spaces (§6.1; for a stable
colour `η` is an equivalence, §5.3). Deduce, by the argument of HA, Proposition 2.2.1.9 (stated
there for a coCartesian fibration of ∞-operads, which the proof of its part (1) uses only to
recognise the localizing maps; here the multimorphism condition above recognises them), that for
every ∞-operad `O` the inclusion `Alg_O(Cat^{Ex,⊗}) ⊆ Alg_O(Exc^⊗)` has a left adjoint whose
underlying functor on colours is `H^st`, and whose unit on an `O`-algebra `E` is an `O`-algebra map
`E → H^st(E)`; on an `O`-algebra `N(A)` in `Ab^{ex,⊗}` it is an `O`-algebra map `N(A) → Dᵇ(A)`.

*Needs:* §§5.3, 6.1–6.2; GeneralizedCohomology G2.11; EnhancedDerivedSheaves E5:abstract.2.

### 6.4 The little cubes operads and monoidal abelian categories

Construct the little `k`-cubes ∞-operads `E_k^⊗` (HA, Definition 5.1.0.2) as operadic nerves of
the topological operads of rectilinear embeddings, and the equivalence `E₁^⊗ ≃ Assoc^⊗` of
GeneralizedCohomology G2.11 (HA, Example 5.1.0.7); write `E_∞^⊗` for the commutative ∞-operad
`N(Fin_*)`. Prove that `E₁`, `E₂` and `E_∞`-algebras in `Ab^{ex,⊗}` are equivalent to monoidal,
braided monoidal and symmetric monoidal structures (Mathlib's `MonoidalCategory`,
`BraidedCategory`, `SymmetricCategory`) on small abelian categories with tensor product exact in each
variable (HA, Example 5.1.2.4 for `E₂`; Joyal–Street, *Braided tensor categories*).

*Needs:* §6.2; GeneralizedCohomology G2.11; Mathlib `MonoidalCategory`, `BraidedCategory`,
`SymmetricCategory`, `TopCat`, `SSet` singular functor.

### 6.5 Monoidal bounded derived ∞-categories

Combine §§6.3–6.4: for a small abelian `A` with a monoidal (braided, symmetric) structure whose
tensor product is exact in each variable, `Dᵇ(A)` carries an `E₁` (`E₂`, `E_∞`) monoidal structure
with tensor product exact in each variable, and `ι_A` is monoidal (braided, symmetric), initial
among such functors into `E₁` (`E₂`, `E_∞`) monoidal small stable ∞-categories with tensor product
exact in each variable. Prove that the induced monoidal structure on `h(Dᵇ(A)) ≃
DerivedCategory.Bounded A` is the tensor product of complexes (Mathlib's monoidal structure on
`HomologicalComplex`), which preserves quasi-isomorphisms in each variable because the tensor
product of `A` is exact in each variable.

*Needs:* §§5.1, 6.3–6.4; Mathlib monoidal structure on `HomologicalComplex`.

**Checks.**
- `Vect_k^{fd}` with its symmetric structure gives the symmetric monoidal `Dᵇ(Vect_k^{fd})` with
  `k[m] ⊗ k[n] ≃ k[m + n]` and symmetry acting by `(−1)^{mn}`.
- For `Γ = ℤ/n` and `q` a primitive `n`-th root of unity with `q² ≠ 1`, the category of
  finite-dimensional `Γ`-graded vector spaces with braiding `q^{ab}` on degrees `a, b` is braided
  and not symmetric; the extension to `Dᵇ` is `E₂` and its double braiding on `k_1 ⊗ k_1` is `q² ≠ 1`,
  so it is not `E_∞`.
- `Ab^{fg}` with `⊗_ℤ` is not an `E_∞`-algebra in `Ab^{ex,⊗}`: `ℤ/2 ⊗ −` does not preserve the
  monomorphism `2 : ℤ → ℤ`. The derived tensor product on `Dᵇ(Ab^{fg})` is not produced by this
  layer.

### 6.6 Monoidal realization

Let `C` be a small stable ∞-category with an `O`-monoidal structure exact in each variable, for
`O ∈ {E₁, E₂, E_∞}`, and a bounded t-structure whose heart contains the unit and is closed under the
tensor product. Prove that the heart is a sub-`O`-algebra (HA, §2.2.1, full subcategories closed
under the tensor product), that its tensor product is exact in each variable (Convention 9 and Part
StableInfinityCategories §3.3.1), and that `real_C` of §5.4 is `O`-monoidal, by §6.3 applied to the
inclusion of the heart.

*Needs:* §§5.4, 6.3–6.5.

## Downstream consumers

- StratifiedAlgebras S7.4 compares the bounded derived category of an abelian category with that of
  a finite highest weight category; §§4.4–4.5 and 5.4 give a realization functor and an equivalence
  criterion that such a comparison can use.

## Scope and ownership

This roadmap owns: extension closures and perverse composition series with their multiplicities and
degree estimates, and Dyer's exact structure on an extension-closed subcategory without negative
self-extensions with its `Ext¹` comparison (Layer 0); simple-minded collections in triangulated
categories, the reordering lemma, the idempotent completeness of triangulated categories with
bounded t-structures, the local theorem for non-generating families, and the bijection with bounded
length hearts (Layer 1); the specialization to finite-dimensional algebras and the transport along
tilting equivalences (Layer 2); the classical-generator form of Keller's theorem, positive dg
algebras and the dg endomorphism algebra description (Layer 3); middling good morphisms of
triangles, filtered triangulated categories with axiom (fcat7), filtered enhancements, the filtered
derived category `DFᵇ(A)` and its axiom (fcat7), the filtered t-structure, the realization functor
and its equivalence criterion (Layer 4); the bounded derived ∞-category `Dᵇ(E)` of a small exact
category, bounded complexes as the stable (not idempotent completed) envelope of an additive
category, exact ∞-categories in Barwick's sense and their exact functors, the stable hull of an
exact ∞-category with its universal property and embedding properties, the prestability of `P_Σ`
of a small additive ∞-category, the identification of `Dᵇ(E)` with the stable hull of `E`, the
realization functor of a bounded t-structure on a stable ∞-category and filtered objects as a
filtered enhancement (Layer 5); and the multi-variable universal property, the ∞-operads
`Cat_∞^×`, `Exc^⊗`, `Ab^{ex,⊗}`, `Cat^{Ex,⊗}`, the operadic stable hull, the little cubes operads
`E_k^⊗`, monoidal bounded derived ∞-categories and monoidal realization (Layer 6).

Not owned here: t-structures, hearts, truncations and t-exact functors (Mathlib); the abelian
structure on the heart and the cohomology functors of a t-structure (EtaleDualityAndPerverseSheaves
§2.1); bounded hearts, `K₀` of a heart, Jordan–Hölder multiplicities in finite-length abelian
categories and stability conditions (BridgelandStability); stable ∞-categories, their t-structures,
filtered objects, Verdier quotients, `D⁻(A)`, `D(A)` and their universal properties
(InfinityCategoryTheory); dg categories, perfect modules, dg quotients, Morita theory and Koszul
duality (DGAInfinity); ∞-operads, `Assoc^⊗` and operadic algebras (GeneralizedCohomology G2.11,
EnhancedDerivedSheaves E5:abstract); classical tilting modules and their derived equivalences
(TiltingTheory); the idempotent-complete stable envelope `Stab(C)` of an additive ∞-category and its
universal property (GeneralAlgebraicKTheoryPartII §3.2); filtered derived categories of rings
(DerivedDeRhamCohomology §1.14); Quillen exact structures and their calculus
(GrothendieckEulerForms Layer 0); prestable ∞-categories, the Spanier–Whitehead envelope and `P_Σ`
of nerves of additive categories (InfinityCategoryTheory, Part PrestableInfinityCategories);
Waldhausen ∞-categories and the theorem of the heart (GeometryOfNumbersAndQuadraticArithmetic,
GeneralAlgebraicKTheoryPartII §3.3); silting objects, co-t-structures, mutation, and the
remaining Koenig–Yang correspondences between silting objects, simple-minded collections and
co-t-structures, including Rickard's construction of tilting complexes from simple-minded
collections over symmetric algebras (no roadmap states them; this roadmap does not build them); the
∞-categorical weight structures of GeometryOfNumbersAndQuadraticArithmetic, which are a different
notion in a different setting.

**Already in the library.** No target above is in Tau Ceti as stated. The cited inputs are the
declarations listed under "From Tau Ceti" and "From Mathlib".

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Pretriangulated`, `CategoryTheory.IsTriangulated`,
  `CategoryTheory.Pretriangulated.Triangle.mk`, `distTriang`, `CategoryTheory.Functor.CommShift`,
  `CategoryTheory.Functor.IsTriangulated`, `CategoryTheory.Functor.IsEquivalence`.
- `CategoryTheory.ObjectProperty`, `ObjectProperty.ofObj`, `ObjectProperty.map`,
  `ObjectProperty.FullSubcategory`, `ObjectProperty.ContainsZero`,
  `ObjectProperty.IsClosedUnderIsomorphisms`, `ObjectProperty.IsTriangulatedClosed₂`,
  `ObjectProperty.IsTriangulated`, `ObjectProperty.extensionProduct`,
  `ObjectProperty.extensionProductIter`, `ObjectProperty.triangEnvelope`,
  `ObjectProperty.IsClassicalTriangulatedGenerator`, `ObjectProperty.IsStableUnderRetracts`,
  `ObjectProperty.IsClosedUnderBinaryProducts`, `Functor.essImage`, `CategoryTheory.Limits.IsZero`.
- `CategoryTheory.NatTrans.CommShift`, `CategoryTheory.Functor.mapTriangle`, the pretriangulated
  structure on `ObjectProperty.FullSubcategory` of a triangulated subcategory.
- `CategoryTheory.Triangulated.TStructure` with `le`, `ge`, `heart`, `bounded`, `truncLE`,
  `truncGE`, `TStructure.onBounded`; `Functor.TExact`, `Functor.LeftTExact`,
  `Functor.RightTExact`.
- `HasDerivedCategory`, `DerivedCategory`, `DerivedCategory.Bounded`,
  `DerivedCategory.TStructure.t`, `DerivedCategory.singleFunctor`, `Abelian.Ext`.
- `CategoryTheory.Abelian`, `CategoryTheory.Simple`, `IsArtinianObject`, `IsNoetherianObject`,
  `CategoryTheory.Linear`, `IsIdempotentComplete`, `FGModuleCat` with its `Abelian` instance for
  Noetherian rings, `MonoidalCategory`, `BraidedCategory`, `SymmetricCategory`, the monoidal
  structure on `HomologicalComplex`.
- `SSet`, `SSet.Quasicategory`, `CategoryTheory.nerve`, `ihom`, `TopCat`.

### From BridgelandStability

- §1.1 (*Bounded t-structures and their hearts*): a bounded t-structure is determined by its heart;
  the filtration of a bounded object by its cohomology; `AbelianK0 A ≃+ TriangulatedK0 C` for a
  bounded heart.
- §3.3 (*Jordan–Hölder filtrations*): composition series in abelian categories, their uniqueness,
  and multiplicities of simple objects.
- §8.2 (*Finite-length hearts*): `AbelianK0 A ≃+ (Fin n → ℤ)` for a finite-length heart with `n`
  simple objects.

### From EtaleDualityAndPerverseSheaves

- §2.1 (*The abstract heart and its cohomology*): the abelian structure on the heart, whose short
  exact sequences are the distinguished triangles with vertices in the heart; `H⁰_t` and `Hⁿ_t`,
  homological, valued in the heart, detecting bounded objects and their aisles.
- §2.2 (*Exact functors and recollement*): left, right and t-exact functors.

### From GrothendieckEulerForms

- §0.2 (*Exact structures*): Quillen exact structures `TauCeti.ExactStructure` with the E0/E1/E2
  axioms and their dual forms, conflations, inflations and deflations; split conflations and the
  pushout and pullback calculus. Used in §0.6, §5.1 and §5.3.

### From DerivedDeRhamCohomology

- §1.14 (*Filtered derived categories*): the diagram model `DerivedCategory (ℤᵒᵖ ⥤ −)` of filtered
  derived categories, with `grⁱ = cofib(F^{i+1} → Fⁱ)` and filtration shifts.

### From TiltingTheory

- T3.3 (*Equivalence and ordinary-module restrictions*): the triangle equivalence
  `Dᵇ(mod Γ) ≃ Dᵇ(mod Λ)` of a classical tilting module.

### From DGAInfinity

- §5.1 (*Derived categories of DG and `A∞` modules*), §5.4 (*The pretriangulated envelope*), §5.5
  (*Triangulated closure, perfect modules and compact objects*): `D(E)`, `Perf(E)` as thick closure,
  the Yoneda embedding of the pretriangulated envelope.
- §6.1 (*Invariance under quasi-equivalence*), §6.3 (*Morita equivalences*), §6.4 (*Compact
  generators*).
- §7.1 (*DG quotients*), §7.2 (*The Verdier comparison*).
- Layer 11 (*relative quadratic and derived Koszul duality*): the Koszul dual of `k[x]/(x²)`, used in
  a Check.

### From InfinityCategoryTheory

Part StableInfinityCategories:
- §1.1 (stable ∞-categories), §1.7 (the triangulated homotopy category), §2.1 (stable subcategories
  and functor ∞-categories), §2.3 (exact functors), §3.1.2 (t-structures on stable ∞-categories),
  §3.3.1 and §3.3.3 (the abelian heart, short exact sequences as fiber sequences, the heart as a
  nerve), §3.5.1 (t-exact functors), §§4.1.1–4.1.3 (complexes and filtered objects), §6.1 (`Ind` of
  a small stable ∞-category is stable), §§6.3.1–6.3.3 (Verdier quotients, their homotopy categories
  and universal property), §8.1.1 (bounded t-structures), §§10.2–10.4 (the stable `P_Σ`, its compact
  generators and its universal property).

Part DerivedInfinityCategories:
- §2.4.1 and §2.4.3 (stability of `N_dg(Ch(A))` and the comparison with Mathlib's homotopy
  category), §4.2.1 and §4.5.1 (`D⁻(A)`, its t-structure and heart), §5.6.1 (the recognition
  criterion for `D⁻`, HA Proposition 1.3.3.7).

Part PresentableInfinityCategories §1.6.1 (`Ind` of a small ∞-category with finite colimits is
presentable), §7.1 (`P_Σ`). Part PresheavesAndCompletions §6.5.3 (the universal property of `Ind`).

Part PrestableInfinityCategories:
- §2.1 (prestable ∞-categories), §2.2 (the Spanier–Whitehead envelope `SW` and its universal
  property among right exact functors to stable ∞-categories), §2.3 (prestability via stable
  envelopes), §2.4 (additive ∞-categories; `P_Σ` of the nerve of a small additive category is
  prestable, with heart its additive presheaves). Used in §5.3.

### From GeneralAlgebraicKTheoryPartII

- §3.2 (*Stable envelopes and additive nonconnective K-theory*): for a small idempotent-complete
  additive ∞-category `C`, `Stab(C) = Fun^{add}(C^op, Sp)^ω` with its fully faithful additive
  Yoneda functor and the equivalence, by restriction, between exact functors `Stab(C) → D` and
  additive functors `C → D` for stable idempotent-complete `D`; used in §5.2 (for a small additive
  `𝒜`, applied to `N(𝒜^♮)`).

### From GeneralizedCohomology

- G2.11 (*Enriched, quasicategorical and monoidal foundations*): ∞-operads over `N(Fin_*)`,
  `Assoc^⊗`, symmetric monoidal ∞-categories and algebras as inert-preserving sections.

### From EnhancedDerivedSheaves

- E5:abstract.1 (*Symmetric monoidal ∞-categories and ∞-operads*): O-monoidal ∞-categories.
- E5:abstract.2 (*Algebras, modules and the monoidal envelope*): operadic algebras `Alg_O`.

### From Tau Ceti

Paths are under `TauCeti/`.

- *Grothendieck groups*: `TauCeti.TriangulatedK0`, `TauCeti.AbelianK0`, `TauCeti.simpleClassBasis`,
  `TauCeti.finiteModulesExactStructure_eq_abelian`.
- *Exact structures* (`CategoryTheory/Exact/`): `TauCeti.ExactStructure`,
  `TauCeti.ExactStructure.abelian`, and the instance giving binary biproducts on a full
  subcategory closed under binary products (`CategoryTheory/Exact/ExtensionClosed.lean`).
- *Bounded homotopy and derived categories*
  (`Algebra/Homology/HomotopyCategory/Bounded/Basic.lean`,
  `Algebra/Homology/DerivedCategory/Bounded/`): `TauCeti.HomotopyCategory.Bounded`,
  `TauCeti.DerivedCategory.Bounded.Qh`, `TauCeti.DerivedCategory.Bounded.singleFunctor`,
  `CategoryTheory.Functor.mapBoundedDerivedCategory`.
- *DG categories and the dg nerve*: `TauCeti.linearHomComplexEnrichedCategory`,
  `TauCeti.DGFullSubcategory`, `TauCeti.dgNerve`, `TauCeti.dgNerve.quasicategory`,
  `TauCeti.dgNerve.homotopyCategoryEquiv`.

## References

- **[AN]** M. Al-Nofayee, *Simple objects in the heart of a t-structure*, J. Pure Appl. Algebra 213
  (2009).
- **[Ba]** C. Barwick, *On exact ∞-categories and the theorem of the heart*, Compos. Math. 151
  (2015), 2160–2186; cited by the numbering of arXiv:1212.5232v4: Definition 2.2 (additive
  ∞-categories), Definition 3.1 (exact ∞-categories), Example 3.5, Definition 4.1 (exact functors).
- **[BBD]** A. Beilinson, J. Bernstein, P. Deligne, *Faisceaux pervers*, Astérisque 100 (1982),
  1.1.11 (the `3 × 3` diagram), §1.3 (t-structures and hearts) and §3.1 (filtered derived
  categories, the realization functor, Proposition 3.1.16 and Remark 3.1.17); these numbers are
  cited as quoted in [PV], Remark 3.10, Theorem 3.11 and its proof.
- **[Be]** A. Beilinson, *On the derived category of perverse sheaves*, in K-theory, Arithmetic and
  Geometry, Lecture Notes in Math. 1289 (1987), Appendix (f-categories, the forgetful functor, the
  filtered t-structure and the realization functor).
- **[BCKW]** U. Bunke, D.-C. Cisinski, D. Kasprowski, C. Winges, *Controlled objects in left-exact
  ∞-categories and the Novikov conjecture*, arXiv:1911.02338v3 (whose numbering is cited), §7.4: the
  universal properties of bounded complexes and of bounded derived ∞-categories.
- **[Bü]** T. Bühler, *Exact categories*, Expo. Math. 28 (2010), 1–69; §10 (acyclic complexes).
- **[Dy]** M. J. Dyer, *Exact subcategories of triangulated categories*, unpublished note dated
  21 October 2005, https://academicweb.nd.edu/~dyer/papers/extri.pdf: Lemma 1.4(f), Theorem 2.1
  and its proof (§§2.2–2.4), and the Remarks after the statement in the introduction.
- **[HA]** J. Lurie, *Higher Algebra*, version of 18 September 2017: §1.3.3 (universal property of
  `D⁻(A)`, Proposition 1.3.3.7), §2.1.1 (operadic nerve), §2.2.1 (subcategories and localizations of
  O-monoidal ∞-categories, Proposition 2.2.1.9), §2.4.1 (cartesian structures), §4.8.1 (tensor products of ∞-categories),
  §5.1 (little cubes, Definition 5.1.0.2, Example 5.1.0.7, Example 5.1.2.4).
- **[JS]** A. Joyal, R. Street, *Braided tensor categories*, Adv. Math. 102 (1993).
- **[K94]** B. Keller, *Deriving DG categories*, Ann. Sci. ÉNS 27 (1994).
- **[K06]** B. Keller, *On differential graded categories*, Proc. ICM 2006; cited by the numbering
  of arXiv:math/0601185v5.
- **[KN]** B. Keller, P. Nicolás, *Weight structures and simple dg modules for positive dg
  algebras*, Int. Math. Res. Not. (2013); cited by the numbering of arXiv:1009.5904v3.
- **[Kl]** J. Klemenc, *The stable hull of an exact ∞-category*, Homology Homotopy Appl. 24(2)
  (2022), 195–220; cited by the numbering of arXiv:2010.04957v2.
- **[KY]** S. Koenig, D. Yang, *Silting objects, simple-minded collections, t-structures and
  co-t-structures for finite-dimensional algebras*, Doc. Math. 19 (2014); cited by the numbering of
  arXiv:1203.5657v4.
- **[LC]** J. Le, X.-W. Chen, *Karoubianness of a triangulated category*, J. Algebra 310 (2007).
- **[Ne]** A. Neeman, *Some new axioms for triangulated categories*, J. Algebra 139 (1991), 221–255,
  Definition 2.4 (middling good morphisms of triangles), as quoted in [PV], Remark 3.10.
- **[PV]** C. Psaroudakis, J. Vitória, *Realisation functors in tilting theory*, Math. Z. (2018),
  doi:10.1007/s00209-017-1923-y, with Appendix A by E. Cabezuelo Fernández and O. M. Schnürer; cited by the numbering of
  arXiv:1511.02677v3: Definition 3.1, Remarks 3.10 and 3.12, Theorem 3.11, Appendix A (axiom (fcat7),
  Proposition A.2, Theorem A.3).
- **[R]** J. Rickard, *Equivalences of derived categories for symmetric algebras*, J. Algebra 257
  (2002).
- **[SAG]** J. Lurie, *Spectral Algebraic Geometry*, Appendix C: Proposition C.1.5.7 (`P_Σ` of an
  additive ∞-category is prestable).
- **[Sch11]** O. M. Schnürer, *Homotopy categories and idempotent completeness, weight structures
  and weight complex functors*, arXiv:1107.1227: Definition 6.1 (filtered triangulated categories),
  §6.1 and Proposition 6.3 (the filtered derived category), §7.2 (axiom (fcat7)), Lemma 7.4 ((fcat7)
  for the filtered derived category).
- **[Sch]** O. M. Schnürer, *Simple-minded subcategories and t-structures*, unpublished note,
  https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG-Algebra/Notes/simple-minded-subcategories-and-t-structures.pdf:
  Lemmas 3.2, 3.3, 4.2, 4.3, Theorem 4.4, Corollary 4.5, Theorem 4.6. The note credits the earlier
  literature, in particular Al-Nofayee.
- **[So]** V. Sosnilo, *Theorem of the heart in negative K-theory for weight structures*, Doc. Math.
  24 (2019); cited by the numbering of arXiv:1705.07995v2.
