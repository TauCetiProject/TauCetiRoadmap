<!--tauceti-status:v1 {"roadmap":"ArithmeticRamseyTheory","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the simultaneous Ramsey theorem (1.2) and its ordered form for order embeddings (1.3)","state":"partial"},{"id":"Layer 2","remaining":"monotonicity of vdWNumber in k and κ, vdWNumber_congr; completeness of Hales–Jewett numbers (2.1) not established here","state":"partial"},{"id":"Layer 3","remaining":"mpcSet_comp_orderEmbedding, mpcSet_smul, lt_of_mpcSet_pos; row-monochromatic numbers (3.2), Deuber (3.3), Brauer (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"6e4b4ca2f9d8086c5653bfe2d2980dd3dc6657e441e120ba4de72f63e1241680","roadmap":"ArithmeticRamseyTheory","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: ArithmeticRamseyTheory

This file documents the status of the ArithmeticRamseyTheory roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are being laid: van der Waerden numbers and Ramsey's theorem on arbitrary finite sets are proved, and `(m, p, c)`-sets are defined. None of the headline theorems (Deuber, Brauer, Folkman, finite unions, Rado) has landed, and Layers 4 and 5 have not begun.

### Named results

- **Van der Waerden's theorem in finite form** — with finitely many colours, every colouring of `{1, …, n}` has a monochromatic `k`-term progression with positive difference exactly when `n` is at least the van der Waerden number ([`isVdWBound_iff_vdWNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/VanDerWaerden.html#Combinatorics.isVdWBound_iff_vdWNumber_le)).
- **The Hales–Jewett bound for van der Waerden numbers** — the number for progressions of length `k + 1` is at most `k` times the Hales–Jewett number plus one, read off from the letter sums along a monochromatic combinatorial line ([`vdWNumber_succ_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/VanDerWaerden.html#Combinatorics.vdWNumber_succ_le)).
- **Ramsey's theorem on an arbitrary finite set** — a finite set at least as large as the hypergraph Ramsey number has, for any finite colouring of its `m`-subsets, a subset of the demanded size all of whose `m`-subsets share a colour ([`Finset.exists_monochromatic_subset_of_hypergraphRamseyNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Hypergraph.html#Finset.exists_monochromatic_subset_of_hypergraphRamseyNumber_le)); this is the roadmap's 1.1 under a different name from the one the README proposes.

### Notable definitions and infrastructure

- **Van der Waerden numbers** ([`vdWNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/VanDerWaerden.html#Combinatorics.vdWNumber)), defined as an infimum of bounds in the roadmap's convention. Layer 3's recursive bound on row-monochromatic `(m, p, c)`-numbers is stated in terms of them.
- **`(m, p, c)`-sets and their rows** ([`mpcSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.mpcSet), [`mpcRow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.mpcRow)), with the fact that each nonempty subset sum of the generators lies in the row of its least index ([`finsetSum_mem_mpcRow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.finsetSum_mem_mpcRow)). This is the step that will turn Deuber's theorem into Folkman's.

### Roadmap coverage

Layers 1, 2 and 3 are all partial. In Layer 1, item 1.1 is done, but the simultaneous Ramsey theorem (1.2) and its ordered form (1.3) are not. In Layer 2, the core of 2.2 is done: the bound predicate, the number and its characterisation, the Hales–Jewett bound and the two-term value. Monotonicity in `k` and `κ` and `vdWNumber_congr` are missing. Hales–Jewett numbers (2.1) are used by the bound but did not land in the window this report covers, so whether 2.1 is complete, including `hjNumber_congr` and its Checks, is not established here. In Layer 3, 3.1 has the definitions, monotonicity in `p` and the subset-sum lemma, but not `mpcSet_comp_orderEmbedding`, `mpcSet_smul` or `lt_of_mpcSet_pos`. Items 3.2–3.4 are untouched. Nothing has landed for Layer 4 (Folkman, finite unions, ordered blocks) or Layer 5 (Rado).

## The frontier

- **Finish 3.1** — the order-embedding, scaling and positivity lemmas for `(m, p, c)`-sets. All three are elementary, and the next two items need them.
- **Row-monochromatic `(m, p, c)`-sets (3.2)** — define the number and prove the recursion `mpcRowMonoNumber (m + 1) ≤ c · vdWNumber (2mpM + 1)`. The van der Waerden side is now available.
- **Deuber's and Brauer's theorems (3.3, 3.4)** — a pigeonhole on rows over 3.2, then the `(2, k, 1)` specialisation. Once these land, Folkman's theorem (4.1) and the sufficiency half of Rado (5.3) are open.
- **The simultaneous Ramsey theorem (1.2) and its ordered form (1.3)** — an induction on the uniformity over the new 1.1. Layer 4's finite unions theorem needs it.
- **The columns condition and last-digit colourings (5.1, 5.2)** — these depend on nothing in Layers 1–4 and could start in parallel.
