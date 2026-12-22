<!--tauceti-status:v1 {"roadmap":"ArithmeticRamseyTheory","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"hjNumber_congr, vdWNumber_congr, monotonicity of vdWNumber in k and κ, and the hjNumber Checks for k = 1, 2","state":"partial"},{"id":"Layer 3","remaining":"mpcSet_comp_orderEmbedding and lt_of_mpcSet_pos (3.1); Deuber's theorem with mpcNumber (3.3); Brauer's theorem (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"6e4b4ca2f9d8086c5653bfe2d2980dd3dc6657e441e120ba4de72f63e1241680","roadmap":"ArithmeticRamseyTheory","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: ArithmeticRamseyTheory

This file documents the status of the ArithmeticRamseyTheory roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the simultaneous and ordered Ramsey theorems, is done. Layer 2 has Hales–Jewett and van der Waerden numbers and the bound linking them, and is missing only invariance and monotonicity lemmas. Layer 3 now has the row-monochromatic half of Deuber's construction, but Deuber's and Brauer's theorems have not landed. Nothing has begun for Folkman's theorem, finite unions or Rado's theorem (Layers 4 and 5).

### Named results

- **The simultaneous Ramsey theorem** — for every `k` and `t`, a large enough finite set, coloured at every uniformity up to `k`, has a `t`-element subset on which a set's colour depends only on its size. This is Sanders' iterated Ramsey theorem, proved with an explicit recursive bound ([`Finset.exists_simultaneous_ramsey`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Simultaneous.html#Finset.exists_simultaneous_ramsey)).
- **The ordered simultaneous Ramsey theorem** — the same conclusion for colourings of increasing tuples, with an order embedding `Fin t ↪o Fin B` along which every colouring of short increasing tuples is constant ([`Fin.exists_orderEmbedding_simultaneous_ramsey`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Simultaneous.html#Fin.exists_orderEmbedding_simultaneous_ramsey)).
- **Deuber's recursion for row-monochromatic sets** — the row-monochromatic `(m + 1, p, c)` number is at most `c` times the van der Waerden number for progressions of length `2mpM + 1`, where `M` is the `(m, p, c)` number ([`mpcRowMonoNumber_succ_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Deuber.html#TauCeti.mpcRowMonoNumber_succ_le)).
- **Van der Waerden's theorem in finite form** — every finite colouring of `{1, …, n}` has a monochromatic `k`-term progression with positive difference exactly when `n` is at least the van der Waerden number ([`isVdWBound_iff_vdWNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/VanDerWaerden.html#Combinatorics.isVdWBound_iff_vdWNumber_le)), and that number is at most `k` times the Hales–Jewett number plus one ([`vdWNumber_succ_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/VanDerWaerden.html#Combinatorics.vdWNumber_succ_le)).
- **Ramsey's theorem on an arbitrary finite set** — the hypergraph Ramsey number, transported from `Fin n` to any finite set of that size ([`Finset.exists_monochromatic_subset_of_hypergraphRamseyNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Hypergraph.html#Finset.exists_monochromatic_subset_of_hypergraphRamseyNumber_le)). This is the roadmap's 1.1, under a different name from the one the README proposes.

### Notable definitions and infrastructure

- **`(m, p, c)`-sets and their rows** ([`mpcSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.mpcSet), [`mpcRow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.mpcRow)). Every nonempty subset sum of the generators lies in the row of its least index, which is the bridge to Folkman's theorem. Scaling rows and splitting off the first generator are what the recursion step uses.
- **Row-monochromatic `(m, p, c)` numbers** ([`mpcRowMonoNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Deuber.html#TauCeti.mpcRowMonoNumber)), defined as an infimum of bounds and characterised in the roadmap's convention. Deuber's theorem (3.3) and the min-colour form of Folkman's theorem are both stated in terms of them.
- **Hales–Jewett numbers** ([`hjNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/HalesJewett.html#Combinatorics.hjNumber)), with the dimensions that are bounds characterised as exactly those at least this number ([`isHJBound_iff_hjNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/HalesJewett.html#Combinatorics.isHJBound_iff_hjNumber_le)).

### Roadmap coverage

Layer 1 is done (1.1–1.3). Layer 2 is partial. The bound predicates, the numbers, their characterisations and the Hales–Jewett bound for van der Waerden numbers are all in the tree index, along with the values for one- and two-term progressions. Still missing are `hjNumber_congr`, `vdWNumber_congr`, monotonicity of `vdWNumber` in the length and the colour type, and the Hales–Jewett value Checks for `k = 1, 2`. Layer 3 is partial. Item 3.2 is done. Item 3.1 has the definitions, monotonicity in `p`, scaling of rows, the subset-sum lemma and the bound `c ≥ 1` with generators in `[1, n]`, but no `mpcSet_comp_orderEmbedding` and no superincreasing inequality `p Σ_{i>j} xᵢ < c xⱼ` of `lt_of_mpcSet_pos`. Items 3.3 (Deuber) and 3.4 (Brauer) are not in the tree index. Layers 4 and 5 are untouched: searches for Folkman numbers, finite unions, ordered products, the columns condition, partition regularity and last-digit colourings found nothing.

## The frontier

- **Deuber's theorem (3.3)** — define `mpcNumber` and bound it by `mpcRowMonoNumber (#κ · m + 1)` with a pigeonhole over the rows. This needs `mpcSet_comp_orderEmbedding`, the one 3.1 lemma it depends on that is missing.
- **Brauer's theorem (3.4)** — the `(2, k, 1)` specialisation of Deuber, giving a monochromatic progression together with its common difference. It is immediate once 3.3 lands.
- **Folkman's theorem and its product form (4.1, 4.2)** — the subset-sum lemma is already in place. It also needs Deuber's numbers and the positivity lemma `lt_of_mpcSet_pos` for distinctness. The min-colour form needs only 3.2, which is done.
- **The finite unions theorem (4.3)** — both ingredients exist once 4.1 lands, since the simultaneous Ramsey theorem it uses is now proved.
- **The columns condition and last-digit colourings (5.1, 5.2)** — these depend on nothing in Layers 1–4 and could start in parallel.
