<!--tauceti-status:v1 {"roadmap":"HigherRecursionTheory","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the rank checks: the one-node tree has rank 1 and the tree of sequences of length at most n has rank n + 1","state":"partial"},{"id":"Layer 1","remaining":"§1.1 arithmetical pointsets, §1.3 halting trees and Kleene normal form, §1.4 WF/Owo completeness and Kleene–Brouwer, §1.5 recursive presentations","state":"partial"},{"id":"Layer 2","remaining":"uniqueness of |a|, well-foundedness and linearity of \u003c_O, O is Π¹₁ (§2.1); §§2.2–2.6 including ω₁ᶜᵏ and the tree-to-notation compiler","state":"partial"},{"id":"Layer 3","remaining":"§§3.1–3.4: the valid-notation hierarchy, H-sets, Spector uniqueness and HYP, the bounded tree decision","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"§8.1 Gandy–Harrington topology, §8.2 hyperlow reals, §8.4 Silver's theorem for coanalytic equivalence relations","state":"partial"},{"id":"Layer 9","remaining":"§§9.1–9.5: computable infinitary formulas, definability, Barwise–Kreisel, the effective Nadel bound; §9.6 at ω₁ᶜᵏ","state":"partial"}],"readme_sha":"ac29d598cf4f81a7fd69f66f1a76e270657b1455eace7b7b120e034fd2ca49eb","roadmap":"HigherRecursionTheory","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: HigherRecursionTheory

This file documents the status of the HigherRecursionTheory roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are mostly in. Layer 0 lacks only its rank checks, the lightface classes `Σ¹₁`, `Π¹₁` and `Δ¹₁` of §1.2 are complete, and Kleene's `O` is defined. Three later pieces are also done: jump hierarchies along computable linear orders (§3.5), the Baire property of analytic sets (§8.3), and the comparison of Scott ranks (§9.6) short of its instance at `ω₁ᶜᵏ`. Three things have not begun: halting trees and the completeness results, `ω₁ᶜᵏ`, and anything hyperarithmetic. Layers 4–7 are untouched.

### Named results

- **The Lusin–Sierpiński theorem** — every analytic subset of a Hausdorff space has the Baire property, and so does every coanalytic one ([`MeasureTheory.AnalyticSet.baireMeasurableSet`](https://taucetiproject.org/docs/TauCeti/Topology/Baire/Analytic.html#MeasureTheory.AnalyticSet.baireMeasurableSet)).
- **Boldface agreement** — a subset of Baire space is analytic exactly when it is `Σ¹₁(z)` for some real `z` ([`Set.analyticSet_iff_exists_isSigma11In`](https://taucetiproject.org/docs/TauCeti/Computability/Pointclass/Analytical/Boldface.html#Set.analyticSet_iff_exists_isSigma11In)), so the lightface definition refines Mathlib's analytic sets.
- **The compactness collapse** — with witnesses in Cantor space instead of Baire space, the Kleene normal form defines exactly the `Π⁰₁` predicates ([`TauCeti.isSigma11Cantor_iff`](https://taucetiproject.org/docs/TauCeti/Computability/Pointclass/Analytical/Cantor.html#TauCeti.isSigma11Cantor_iff)). This is the roadmap's test of the definition.
- **Montalbán's comparison of Scott ranks** — for a countable structure over a finite relational language, Ash and Knight's rank satisfies `r(M) ≤ SR_{p-less}(M) ≤ r(M) + 1` ([`TauCeti.ashKnightRank_le_parameterlessScottRank`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Scott/AshKnight.html#TauCeti.ashKnightRank_le_parameterlessScottRank), [`TauCeti.parameterlessScottRank_le_ashKnightRank_add_one`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Scott/AshKnight.html#TauCeti.parameterlessScottRank_le_ashKnightRank_add_one)). At limits closed under multiplication by `ω`, Karp's rank and Ash–Knight's rank agree ([`TauCeti.selfStabilizationOrdinal_eq_iff_ashKnightRank_eq`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Scott/AshKnight.html#TauCeti.selfStabilizationOrdinal_eq_iff_ashKnightRank_eq)).
- **Jump hierarchies along well-orders** — on an indexed computable linear order that is well-founded, there is exactly one jump hierarchy ([`TauCeti.JumpHierarchy.existsUnique_isJumpHierarchyOn`](https://taucetiproject.org/docs/TauCeti/Computability/Jump/LinearOrder.html#TauCeti.JumpHierarchy.existsUnique_isJumpHierarchyOn)). Being a jump hierarchy has a uniform `Π⁰₂` normal form.

### Notable definitions and infrastructure

- **`Σ¹₁` in Kleene normal form** [`TauCeti.IsSigma11`](https://taucetiproject.org/docs/TauCeti/Computability/Pointclass/Analytical/Basic.html#TauCeti.IsSigma11) uses one oracle program for every witness real. Relativized and pointset versions sit alongside it, with closure under substitution, connectives, number quantifiers and Baire-space quantifiers. A [universal `Σ¹₁` set](https://taucetiproject.org/docs/TauCeti/Computability/Pointclass/Analytical/Universal.html#TauCeti.universalSigma11) separates `Σ¹₁` from `Π¹₁`, and arithmetical predicates are `Δ¹₁`.
- **Tree codes** [`Nat.IsTreeCode`](https://taucetiproject.org/docs/TauCeti/Computability/TreeCode.html#Nat.IsTreeCode) and [`Nat.treeOf`](https://taucetiproject.org/docs/TauCeti/Computability/TreeCode.html#Nat.treeOf) form a `Π⁰₂` set. Codes for subtrees, synchronous products and countable sums are primitive recursive, with their well-foundedness criteria.
- **Kleene's `O`** [`TauCeti.OrdinalNotation.KleeneO`](https://taucetiproject.org/docs/TauCeti/Computability/OrdinalNotation/Basic.html#TauCeti.OrdinalNotation.KleeneO) is defined relative to an oracle with the positive coding convention, along with `<*`, `<_O` and the relation "a notation denotes an ordinal". It comes with the shape lemmas for successor and limit codes, and the fact that `<*`-predecessors of notations are notations.

### Roadmap coverage

- **Layer 0** is done except for its rank checks: the one-node tree has rank `1`, and the tree of sequences of length at most `n` has rank `n + 1`. A search found neither.
- **Layer 1** is partial. §1.2 is done. §1.1 (arithmetical pointsets on Baire space), §1.3 (halting trees), §1.4 (`WF`, `Owo` and Kleene–Brouwer) and §1.5 (recursive presentations) have nothing in the tree.
- **Layer 2** is partial. Only the definitions and shape lemmas of §2.1 exist; §§2.2–2.6 have not begun, and no `omega1CK` was found.
- **Layer 3** is partial. §3.5 is done, including its one-element check. The valid-notation hierarchy, the H-sets, `HYP` and `WFLe` (§§3.1–3.4) are absent.
- **Layer 8** is partial. §8.3 is done, and the Gandy–Harrington topology of §8.1 is absent.
- **Layer 9** is partial. §9.6 is proved for general ordinals but not stated at `ω₁ᶜᵏ`. Computable infinitary formulas, computable structures and the Nadel bound (§§9.1–9.5) are absent.
- **Layers 4–7** are untouched. Searches for Spector bounding, hyperarithmetic sets, Gandy basis and Harrison orders found nothing for this roadmap.

## The frontier

- **The structure of `O` (§2.1)** — prove that each notation denotes one ordinal, that `<_O` is well-founded and linear below each notation with order type `|a|`, and that `O` is `Π¹₁`. Then comes the c.e. presentation of `<*` (§2.2) and effective transfinite recursion with `+_O` (§2.3).
- **Halting trees and Kleene normal form (§1.3)** — both prerequisites, tree codes and `Σ¹₁`, are now in place. After this come `WF` and `Owo` as `Π¹₁`-complete sets, with the Kleene–Brouwer reduction (§1.4). The indexing of computable linear orders from Montalbán's Lemma I.29 ([`TauCeti.ComputableLinearOrder.exists_index_orderIso`](https://taucetiproject.org/docs/TauCeti/Computability/LinearOrder.html#TauCeti.ComputableLinearOrder.exists_index_orderIso)) is already available for `Owo`.
- **Arithmetical pointsets (§1.1) and recursive presentations (§1.5)** — the remaining definitions of Layer 1; neither blocks §1.3.
- **The valid-notation hierarchy (§3.1)** — this needs §§2.1–2.3. The uniform `Π⁰₂` normal form from §3.5 gives the shape of the argument.
- **Layer 0's rank checks** — show that the tree of sequences of length at most `n` has rank `n + 1`. The tree and its well-foundedness already exist.
