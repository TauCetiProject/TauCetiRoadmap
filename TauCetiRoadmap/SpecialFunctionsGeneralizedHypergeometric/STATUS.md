<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsGeneralizedHypergeometric","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"not established here; the principal branch on the cut plane (1.2) is the roadmap's first main theorem","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"4.1 poisedness definitions and Lerch's sum; 4.3 Pfaff-Saalschutz and Dougall; 4.4 Dixon, Watson, Dzrbasjan; 4.5 Whipple and Sheppard","state":"partial"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"89e6a1438c81e25aa67b180f8fb5c14d95f7bf26fffd3a94896d15fb3d9d28a0","roadmap":"SpecialFunctionsGeneralizedHypergeometric","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsGeneralizedHypergeometric

This file documents the status of the SpecialFunctionsGeneralizedHypergeometric roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One milestone is in: the reversal of terminating series (4.2), the first item of the terminating-identities layer. This is the first report on the roadmap, so the other layers are not assessed here. In particular, it does not establish the summit objects: the principal branch of `ₚF_{p−1}` on the cut plane, the differential equation, the Thomae symmetry group and the connection formula at infinity.

### Named results

- **Reversal of a terminating series** — reading `∑_{k ≤ m} (−m)ₖ (𝐚)ₖ/((𝐛)ₖ k!) zᵏ` backwards turns it into `(𝐚)ₘ (−z)ᵐ/(𝐛)ₘ` times a terminating series in `(−1)^{p+q}/z` with parameters `1 − m − 𝐛` over `1 − m − 𝐚`. It holds for all `p` and `q`, given `z ≠ 0` and nonvanishing `(𝐛)ₘ` and `(1 − m − 𝐚)ₘ` (DLMF 16.2.3; [`List.terminatingSum_reverse_16_2_3`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Terminating.html#List.terminatingSum_reverse_16_2_3)).
- **Reversal of a partial sum** — the same reversal for any truncation `∑_{k ≤ m} (𝐚)ₖ/((𝐛)ₖ k!) zᵏ`, which becomes `(𝐚)ₘ zᵐ/((𝐛)ₘ m!)` times a terminating `_{q+2}F_p` in `(−1)^{p+q+1}/z` (DLMF 16.2.4; [`List.partialSum_reverse_16_2_4`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Terminating.html#List.partialSum_reverse_16_2_4)).

Both are identities of finite sums over lists of parameters in a field of characteristic zero, which is the form the roadmap asks for.

### Notable definitions and infrastructure

- **Terminating sums as Mathlib's series** — when no lower parameter is a nonpositive integer, `Γ(b₁) ⋯ Γ(b_q)` times Mathlib's `regularizedHGFun ({−m} + a) b z` equals the Pochhammer sum on the left of the reversal. Later finite identities can use this to reach the analytic function ([`Complex.prod_map_Gamma_mul_regularizedHGFun_neg_natCast_cons`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RegularizedHypergeometric/Basic.html#Complex.prod_map_Gamma_mul_regularizedHGFun_neg_natCast_cons)).
- **Reflection of rising factorials** — `(x)ⱼ (1 − m − x)ₘ₋ⱼ = (−1)^{m−j} (x)ₘ` for `j ≤ m`, also stated as a product over a list of parameters. This is the identity behind reindexing `k ↦ m − k` in any terminating sum ([`TauCeti.ascPochhammer_eval_mul_ascPochhammer_eval_one_sub_sub`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pochhammer.html#TauCeti.ascPochhammer_eval_mul_ascPochhammer_eval_one_sub_sub)).

### Roadmap coverage

Layer 4 is partial. Reversal (4.2) is done. Balance and well-poisedness with Lerch's sum (4.1), Pfaff–Saalschütz and Dougall (4.3), the Dixon, Watson and Džrbasjan sums (4.4) and the Whipple and Sheppard transformations (4.5) are not established. Layers 1–3 and 5–7 are unassessed: no earlier report covers them, and nothing for them landed in the window reported so far.

## The frontier

- **Lerch's sum and the poisedness definitions (4.1)** — the definitions of well-poised, very-well-poised and `k`-balanced lists, and Lerch's telescoping sum with its digamma form. These are finite and self-contained, and 4.3–4.5 rely on them.
- **The Pfaff–Saalschütz sum (4.3)** — the balanced terminating `₃F₂` at `1`, obtained by comparing coefficients in Euler's transformation of the Gauss function and applying Chu–Vandermonde. It needs SpecialFunctionsHypergeometric 4.2 and 5.1. Dougall's `₇F₆` and the Rogers–Dougall `₅F₄` then follow by recurrence and a termwise limit.
- **The WZ-pair sums (4.4)** — the terminating Dixon, Watson and Džrbasjan sums. Each is a finite identity proved by a first-order recurrence, independent of the analytic layers.
- **The principal branch (1.2)** — the continuation of Mathlib's series for `p = q + 1` to the cut plane, through Euler's integral and the two parameter shifts, and its uniqueness. Layers 2, 3, 5 and 7, and the Thomae transformation in Layer 6, are stated for it. The roadmap's first main theorem has not been established here.
- **Whipple's and Sheppard's transformations (4.5)** — these come after the Pfaff–Saalschütz sum, from which Whipple's `₄F₃` transformation follows by interchanging finite sums.
