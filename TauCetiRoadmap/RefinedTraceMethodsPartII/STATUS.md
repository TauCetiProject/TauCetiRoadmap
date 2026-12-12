<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethodsPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"threshold B(p,e,n) (§1.5), coprime-part restriction (§1.2), p-typical index functions (§1.3), cyclic words (§1.4), conductor remark","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"e2f0fe89b1f7b07452e5fb2c7a2b0459ccd2c1fc9c12d9da63cb0522f749f8c5","roadmap":"RefinedTraceMethodsPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: RefinedTraceMethodsPartII

This file documents the status of the RefinedTraceMethodsPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the arithmetic layer has started. Its cusp-counting section is essentially complete, up to and including Sylvester's count, and the exponent-indicator part of the finite-chain-ring section has landed. The rest of Layer 1, all of the trace machinery (Layers 2–4), the three calculations (Layers 5–7) and the prismatic theory and finite chain rings (Layers 8–9) have not begun.

### Named results

- **Sylvester's count** — for coprime positive a and b, the coprime part T(a,b,r) of the cusp truncation set has ½(2r+1)(a−1)(b−1) elements. Over a perfect field this number becomes the length of the cusp K-group K_{2r} in Layer 6 ([`ncard_cuspCoprimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.ncard_cuspCoprimeSet)).
- **The size of the cusp truncation set** — S(a,b,r) is finite with ½(a+1)(b+1) − 1 + rab elements, stated without subtraction or halving ([`ncard_cuspTruncationSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.ncard_cuspTruncationSet)).
- **Periodicity of the cusp counting function** — ℓ(a,b,m+ab) = ℓ(a,b,m) + 1 for coprime positive a, b and m ≥ 1. Every later count on the cusp reduces to the first period through this ([`cuspCount_add_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.cuspCount_add_mul)).
- **The exponent-indicator sum** — summed over 1 ≤ j′ < in, the finite-chain-ring indicator ε(i,j′) gives i(n−1). This is the exponent in the ratio q^{i(n−1)} of the orders of the odd and even K-groups ([`sum_epsilon_eq_mul_sub_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/FiniteChainRing.html#TauCeti.FiniteChainRing.sum_epsilon_eq_mul_sub_one)).

### Notable definitions and infrastructure

- **The cusp counting function** ℓ(a,b,m) counts solutions of ai + bj = m in positive integers ([`cuspCount`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.cuspCount)). Its positivity is tied to the numerical semigroup ⟨a, b⟩, and it is monotone along divisibility, which closes S(a,b,r) under divisors.
- **The cusp truncation set** S(a,b,r) = {m ≥ 1 : ℓ(a,b,m) ≤ r} ([`cuspTruncationSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet.html#TauCeti.cuspTruncationSet)). Its quotients by a, b and ab are computed as explicit intervals. It is the index set of the big Witt vectors in the Hesselholt–Nikolaus cusp formula.
- **Dividing a truncation set by n**: S/n has as many elements as there are multiples of n in S ([`ncard_coe_div`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/TruncationSet.html#TauCeti.BigWitt.TruncationSet.ncard_coe_div)). This is the cardinality bookkeeping behind the Verschiebung images V_a W_{S/a}.

### Roadmap coverage

Layer 1 is partial. §1.1 is done, except that the conductor reformulation, every m ≥ (a−1)(b−1) being a combination of a and b, is not visibly stated. In §1.5 the indicator ε and its sum have landed, but the threshold B(p,e,n) and its bounds have not. Untouched are §1.2 (restricting Witt vectors to the coprime part), §1.3 (the p-typical index functions, including the cusp's h-sum) and §1.4 (cyclic words and the axes indices). Layers 2 through 9 are untouched.

## The frontier

- **The even-vanishing threshold B(p,e,n)** — define it, and prove j − n/e ∈ [0,1), the bound p²(p^j − 1)/(p−1)², and the closed form for n ≤ e. This needs only Mathlib's ceiling and rationals, and it finishes §1.5.
- **Cyclic words without repetitions** — the count (d−1)^m + (−1)^m(d−1) of cyclic words in d letters, its Möbius inversion to cyc_d, and the t_ev/t_od index functions of §1.4. These are purely combinatorial and independent of the cusp work.
- **Restriction to the coprime part** — prove that W_S(R) → W_T(R) is surjective with kernel the sum of the V_{n_i}-images, which identifies the cusp quotient with W_{T(a,b,r)}(k). This needs the coordinate expansion x = Σ V_dτ(x_d) from QWittVectors §1.4.
- **The p-typical index functions** — Σ s_S(d) = #S, and the cusp's h(a,b,r,p,m′) = s_{T(a,b,r)}(m′). Together with Sylvester's count these give the p-typical length ½(2r+1)(a−1)(b−1).
- **Pointed-monoid algebras** — k(Π) = k[Π]/k·[0], with its basis, universal property and smash-product formula (§2.1). This is the entry point to Layer 2 and is algebraic, unlike the cyclic bar constructions that follow.
