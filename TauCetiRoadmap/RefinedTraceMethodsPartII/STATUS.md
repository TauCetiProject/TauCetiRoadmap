<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethodsPartII","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"threshold B(p,e,n) (§1.5), p-typical index functions (§1.3), cyclic words and t_ev/t_od (§1.4), conductor remark (§1.1)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"2670cecae998f4d839498adce471dacc5d2df7cabbf04f8e5c3d88ede3d82e82","roadmap":"RefinedTraceMethodsPartII","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: RefinedTraceMethodsPartII

This file documents the status of the RefinedTraceMethodsPartII roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the arithmetic layer has started, and most of it is now done. Three sections are complete: the cusp truncation sets with Sylvester's count, restricting big Witt vectors to the coprime part, and the exponent indicator for finite chain rings. Still missing from Layer 1 are the even-vanishing threshold, the p-typical index functions and the cyclic-word counts. Nothing has begun in the trace machinery (Layers 2–4), the three calculations (Layers 5–7), or the prismatic theory and finite chain rings (Layers 8–9).

### Named results

- **Sylvester's count**: for coprime positive a and b, the coprime part T(a,b,r) of the cusp truncation set has ½(2r+1)(a−1)(b−1) elements. Over a perfect field this number becomes the length of the cusp K-group K_{2r} in Layer 6 ([`ncard_cuspCoprimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.ncard_cuspCoprimeSet)).
- **The kernel of restriction**: let T be the indices in S that no element of N divides. Restriction W_S(R) → W_T(R) is surjective, and its kernel is the sum of the Verschiebung images V_nW_{S/n}(R) for n ∈ N. When only finitely many elements of N lie in S, the quotient is isomorphic to W_T(R) ([`ker_restrict_withoutMultiples`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/RestrictionKernel.html#TauCeti.BigWittVector.ker_restrict_withoutMultiples), [`quotientISupVerschiebungIdealEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/RestrictionKernel.html#TauCeti.BigWittVector.quotientISupVerschiebungIdealEquiv)).
- **The cusp quotient**: W_S(R)/(V_aW_{S/a}(R) + V_bW_{S/b}(R)) ≅ W_{T(a,b,r)}(R) for S = S(a,b,r). This is the Witt-vector group that appears in the Hesselholt–Nikolaus cusp formula ([`cuspQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/CuspQuotient.html#TauCeti.BigWittVector.cuspQuotientEquiv)).
- **Periodicity of the cusp counting function**: ℓ(a,b,m+ab) = ℓ(a,b,m) + 1 for coprime positive a, b and m ≥ 1. Every later count on the cusp reduces to the first period through this ([`cuspCount_add_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.cuspCount_add_mul)).
- **The exponent-indicator sum**: summed over 1 ≤ j′ < in, the finite-chain-ring indicator ε(i,j′) gives i(n−1). This is the exponent in the ratio q^{i(n−1)} of the orders of the odd and even K-groups ([`sum_epsilon_eq_mul_sub_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/FiniteChainRing.html#TauCeti.FiniteChainRing.sum_epsilon_eq_mul_sub_one)).

### Notable definitions and infrastructure

- **The cusp truncation set** S(a,b,r) = {m ≥ 1 : ℓ(a,b,m) ≤ r} ([`cuspTruncationSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.cuspTruncationSet)), with its coprime part T(a,b,r) ([`cuspCoprimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.cuspCoprimeSet)). Its quotients by a, b and ab are computed as explicit intervals. It is the index set of every Witt-vector answer about the cusp.
- **Verschiebung images as ideals**: the ideal V_nW_{S/n}(R) of W_S(R) ([`verschiebungIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/RestrictionKernel.html#TauCeti.BigWittVector.verschiebungIdeal)) is characterised as the vectors supported on the multiples of n. It is compatible with restriction and with changing the coefficients, so quotients by it can be carried along base change.
- **Selecting coordinates**: [`select`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/Select.html#TauCeti.BigWittVector.select) keeps the coordinates in a chosen set of indices and sets the others to zero. Two vectors with disjoint supports are added coordinate by coordinate. This is what splits a Witt vector into a piece in the kernel and a piece that restricts faithfully.

### Roadmap coverage

Layer 1 is partial. §1.1 is done, except for the conductor remark: Mathlib's `frobeniusNumber_pair` is not restated for the cusp as "every m ≥ (a−1)(b−1) is a combination of a and b". §1.2 is done in full generality. The truncated-polynomial instance W_{re}(R)/V_eW_r(R) ≅ W_{T_{r,e}}(R) follows from the [one-index quotient](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/RestrictionKernel.html#TauCeti.BigWittVector.quotientVerschiebungIdealEquiv) and [the interval quotient](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/TruncationSet.html#TauCeti.BigWitt.TruncationSet.Ioc_div), but it is not stated on its own. In §1.5 the indicator ε and its sum are done, while the threshold B(p,e,n) and its bounds are missing. §1.3 (the p-typical index functions) and §1.4 (cyclic words and the axes indices) have not begun. Layers 2 through 9 are untouched.

## The frontier

- **The even-vanishing threshold B(p,e,n)**: define it, then prove j − n/e ∈ [0,1), the bound p²(p^j − 1)/(p−1)², and the closed form p²n/((p−1)e) for n ≤ e. This needs only ceilings and rationals, and it finishes §1.5.
- **The p-typical index functions**: Σ_{d ∈ S∩J_p} s_S(d) = #S for finite truncation sets, and the cusp's h(a,b,r,p,m′) = s_{T(a,b,r)}(m′). With Sylvester's count these give the p-typical length ½(2r+1)(a−1)(b−1). The cusp truncation set and its coprime part are already in place.
- **Cyclic words without repetitions**: the count (d−1)^m + (−1)^m(d−1) of maps Fin m → Fin d with no cyclic repetition, its Möbius inversion to cyc_d, and the t_ev/t_od index functions. This count is the number of proper d-colourings of a cycle, so the [chromatic polynomial of a cycle](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Cycle.html#SimpleGraph.chromaticPolynomial_cycleGraph), already elsewhere in Tau Ceti, may give most of it after translation.
- **Pointed-monoid algebras**: k(Π) = k[Π]/k·[0], with its basis, universal property and smash-product formula (§2.1). This is the entry point to Layer 2, and it is algebraic, unlike the cyclic bar constructions that follow.
- **The conductor remark**: restate `frobeniusNumber_pair` for the cusp. This is a short corollary and closes §1.1.
