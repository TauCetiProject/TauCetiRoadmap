<!--tauceti-status:v1 {"roadmap":"ArithmeticRamseyTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"hjNumber_congr, vdWNumber_congr, monotonicity of vdWNumber in k and κ, and the hjNumber Checks for k = 1, 2","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"last-digit colourings (5.2), ColumnsCondition.exists_mpc and Rado's equivalence (5.3), one equation (5.4), consistency (5.5)","state":"partial"}],"readme_sha":"6e4b4ca2f9d8086c5653bfe2d2980dd3dc6657e441e120ba4de72f63e1241680","roadmap":"ArithmeticRamseyTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ArithmeticRamseyTheory

This file documents the status of the ArithmeticRamseyTheory roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (simultaneous and ordered Ramsey) and Layer 3 (Deuber's and Brauer's theorems) are done. Layer 2 is done except for invariance and monotonicity lemmas. Layer 5 has its definitions and basic invariances, but neither direction of Rado's theorem. Layer 4, Folkman's theorem and finite unions, has not begun.

### Named results

- **Deuber's theorem** — for `c ≥ 1`, every colouring of the positive integers with finitely many colours has a monochromatic `(m, p, c)`-set ([`exists_mono_mpcSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Deuber.html#TauCeti.exists_mono_mpcSet)). The bound is explicit: the `(m, p, c)` number is at most the row-monochromatic number for `#κ · m + 1` rows ([`mpcNumber_le_mpcRowMonoNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Deuber.html#TauCeti.mpcNumber_le_mpcRowMonoNumber)), and that number is bounded recursively by van der Waerden numbers ([`mpcRowMonoNumber_succ_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Deuber.html#TauCeti.mpcRowMonoNumber_succ_le)).
- **Brauer's theorem** — every finite colouring has `a, d ≥ 1` such that `d` and the progression `a, a + d, …, a + k d` all have one colour, with `a + k d` at most the `(2, k, 1)` number ([`exists_mono_ap_and_diff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Deuber.html#TauCeti.exists_mono_ap_and_diff)).
- **The simultaneous Ramsey theorem** — a large enough finite set, coloured at every uniformity up to `k`, has a `t`-element subset on which a set's colour depends only on its size. This is Sanders' iterated Ramsey theorem, with an explicit recursive bound ([`Finset.exists_simultaneous_ramsey`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Simultaneous.html#Finset.exists_simultaneous_ramsey)). Its [ordered form](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Simultaneous.html#Fin.exists_orderEmbedding_simultaneous_ramsey) is the version for increasing tuples.
- **Van der Waerden's theorem in finite form** — every finite colouring of `{1, …, n}` has a monochromatic `k`-term progression exactly when `n` is at least the van der Waerden number ([`isVdWBound_iff_vdWNumber_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/VanDerWaerden.html#Combinatorics.isVdWBound_iff_vdWNumber_le)), which is at most `k` times the Hales–Jewett number plus one ([`vdWNumber_succ_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/VanDerWaerden.html#Combinatorics.vdWNumber_succ_le)).
- **A non-partition-regular equation** — `2x − y = 0` has no monochromatic positive solution for some finite colouring ([`Matrix.not_isPartitionRegular_two_neg_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Rado.html#Matrix.not_isPartitionRegular_two_neg_one)). This is the first instance of the necessity half of Rado's theorem.

### Notable definitions and infrastructure

- **`(m, p, c)`-sets** ([`mpcSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.mpcSet)) — every nonempty subset sum of the generators lies in the row of its least index ([`finsetSum_mem_mpcRow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.finsetSum_mem_mpcRow)). A positive set has superincreasing generators ([`lt_of_mpcSet_pos`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.lt_of_mpcSet_pos)). These are the two facts Folkman's theorem rests on.
- **The columns condition and partition regularity** ([`Matrix.ColumnsCondition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Rado.html#Matrix.ColumnsCondition), [`Matrix.IsPartitionRegular`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Rado.html#Matrix.IsPartitionRegular)) — both are invariant under left multiplication by matrices with injective `mulVec`, column permutations and deleting zero rows. The condition can be witnessed with at most `#κ` blocks, and the Schur and Brauer systems satisfy it. These are the two sides Rado's theorem will connect.
- **Hales–Jewett numbers** ([`hjNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/HalesJewett.html#Combinatorics.hjNumber)) — the bounds are exactly the dimensions at least this number. These numbers feed the van der Waerden bound.

### Roadmap coverage

Layers 1 and 3 are done. Every item from 1.1 to 1.3 and from 3.1 to 3.4 is in the tree index; scaling is stated for rows ([`mpcRow_smul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.mpcRow_smul)) rather than for whole sets. Layer 2 is partial. The bound predicates, the numbers, their characterisations, the Hales–Jewett bound and the values for one- and two-term progressions are all present. Still missing are `hjNumber_congr` and `vdWNumber_congr`, monotonicity of `vdWNumber` in the length and in the colour type, and the Hales–Jewett value Checks for `k = 1, 2`. Layer 5 is partial. Item 5.1 is done, including all its Checks. Items 5.2 to 5.5 have not started: a search for last-digit colourings, `exists_mpc`, Rado's equivalence, the single-equation criterion and consistency found nothing. Layer 4 is untouched. Searches for Folkman numbers, finite unions and ordered products of blocks found nothing.

## The frontier

- **Folkman's theorem (4.1)** — define `folkmanNumber` and bound it by `mpcNumber m 1 1 κ`, with the superincreasing strong form and the min-colour form. Every ingredient is now in the tree index: Deuber's numbers, the subset-sum lemma and `lt_of_mpcSet_pos`.
- **Sufficiency in Rado's theorem (5.3, first part)** — `ColumnsCondition.exists_mpc` and the monochromatic solution bounded by `mpcNumber` depend only on 3.1, 3.3 and 5.1, all of which are done. The full equivalence also needs 5.2.
- **Last-digit colourings (5.2)** — define `lastDigit` and show that a matrix with monochromatic solutions for infinitely many primes satisfies the columns condition. This depends only on 5.1.
- **Finite products and finite unions (4.2, 4.3)** — both follow once 4.1 lands. The finite unions theorem also uses the simultaneous Ramsey theorem, which is already proved. Products of ordered blocks in monoids (4.4) come after 4.3.
- **Layer 2 tidying** — the `Nat.card` invariance lemmas, monotonicity of `vdWNumber`, and the `hjNumber 1` and `hjNumber 2` values.
