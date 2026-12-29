<!--tauceti-status:v1 {"roadmap":"HabiroCyclotomicCompletions","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.1: the ℚ and ⊕ℤ counterexamples to the tensor comparison, and the reduction isomorphism H_ℤ/2H_ℤ ≃ H_𝔽₂","state":"partial"},{"id":"Layer 6","remaining":"Kontsevich coefficients at −1 and ω (§6.1), precision-five recovery and projector digits (§6.2), ℤ[1/2] and ℚ projector representatives (§6.3)","state":"partial"}],"readme_sha":"80d8a03b7c2b5a77d409256278112e7d9afb090f72f9732c5cc701fbcb684e48","roadmap":"HabiroCyclotomicCompletions","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: HabiroCyclotomicCompletions

This file documents the status of the HabiroCyclotomicCompletions roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–4 are done. The Taylor determinant formula closed the last gap in Layer 4. Layer 5 now has its module comparisons, the factorial-completion counterexample and the domain factors over `ℤ[1/Δ]`, but a few explicit tests in §5.1 are still missing. Layer 6 has its values and the `𝔽_2` checks. The matrix-recovery and projector calculations of §§6.2–6.3 have not begun.

### Named results

- **Habiro's rigidity theorem** — for a domain `R` and a set of orders `S` connected over `R`, Taylor expansion of `R[q]^S` at a root of `Φ_n`, `n ∈ S`, is injective. So connected completions, including the Habiro ring over ℤ, are domains ([taylorAt_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.taylorAt_injective)).
- **Habiro's evaluation uniqueness theorems (6.1 and 6.2)** — over a ring algebraic over ℤ with `S` connected, an element is determined by its residues at infinitely many orders adjacent to one order, and also by its values at selected roots of those orders ([pi_evalRoot_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/UniversalValues/SelectedRoots.html#TauCeti.CycloCompletion.pi_evalRoot_injective)).
- **The rational Taylor isomorphism** — when every factorial is a unit, the joint Taylor map is an algebra isomorphism `H_R ≃ TaylorProduct R` that carries the factorial filtration onto the weighted one ([iotaEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Graded.html#TauCeti.CycloCompletion.iotaEquiv)).
- **The integral Taylor image and the determinant formula** — over a ℤ-torsion-free ring, a Taylor collection lies in the image exactly when `δ_N` divides every coordinate of `M_N^* γ_N(f)` for all `N` ([mem_range_iota_iff](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Adjugate.html#TauCeti.CycloCompletion.mem_range_iota_iff)). Here `δ_N = ∏_{1≤n<N} D_1(n)D_2(n)` ([taylorAbsDet_eq_prod](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Determinant.html#TauCeti.CycloCompletion.taylorAbsDet_eq_prod)).
- **The Habiro ring over `ℤ[1/Δ]`** — it is the product of its completions at the valuation classes ([valuationOrdersEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/ValuationClass.html#TauCeti.CycloCompletion.valuationOrdersEquiv)). Each factor is a domain on which Taylor expansion at any of its orders is injective ([taylorAt_localizationAway_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/ValuationClass.html#TauCeti.CycloCompletion.taylorAt_localizationAway_injective)).

### Notable definitions and infrastructure

- **The cyclotomic completion** ([CycloCompletion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Basic.html#TauCeti.CycloCompletion)) has factorial, order-adic and Laurent presentations, and `q` is a unit in every completion.
- **The Taylor matrix and its signed adjugate** ([taylorMatrix](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Matrix.html#TauCeti.CycloCompletion.taylorMatrix), [taylorSignedAdjugate](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Adjugate.html#TauCeti.CycloCompletion.taylorSignedAdjugate)) are integral and block triangular. The adjugate recovers `δ_N` times the digits from the jets, which is what the recovery calculations of §6.2 need.
- **Module completion** `M[q]^S` ([CycloCompletionModule](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module.html#TauCeti.CycloCompletionModule)) is exact. It is base change `R[q]^S ⊗ M` for finitely presented `M` ([ofTensorProductEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module/TensorProduct.html#TauCeti.CycloCompletionModule.ofTensorProductEquiv)) and commutes algebraically with arbitrary products. Restriction along chains of orders adjacent over `M` is injective.

### Roadmap coverage

- **Layers 1–4** are done. In §4.7 the graded determinant `D_1(n)D_2(n)`, the product formula for `δ_N` and its values through `N = 6` are proved. §4.4 now also has Habiro's Proposition 7.4: restriction to fewer orders is not surjective, and Taylor maps have proper image.
- **Layer 5** is done except for parts of §5.1:
  - §§5.2–5.5 are done. §5.3 was reached without the proposed Galois descent: the valuation-class factors are [domains](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/ValuationClass.html#TauCeti.CycloCompletion.isDomain_localizationAway_valuationOrders) and their Taylor maps are injective. §5.5 has the factorial completion of arbitrary `R[q]`-modules, its null-family description and its [failure of exactness](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module/Factorial.html#TauCeti.FactorialCompletionModule.not_exact_map_factorialDiagonal).
  - §5.1 has the product and tensor comparisons, module adjacency and the topology test. Not stated are the `ℚ` and `⊕ℤ` counterexamples to the tensor comparison and the reduction isomorphism `H_ℤ/2H_ℤ ≃ H_{𝔽_2}`.
- **Layer 6** is partial:
  - §6.1 has the value `F(−1) = 3` but not the Kontsevich coefficients at `−1` and `ω`.
  - §6.2 has nothing beyond the precision-three examples of §4.7.
  - §6.3 has the `𝔽_2` idempotent but not the `ℤ[1/2]` and `ℚ` projector representatives.

## The frontier

- **Matrix recovery and projector digits** (§6.2): the rational isomorphism, `M_N`, its adjugate and now the closed formula for `δ_N` are all available. What remains is the precision-five computation for `F`, its altered non-integral jet, and the odd-order projector over `ℤ[1/2]` with its digits.
- **Tensor-comparison counterexamples** (§5.1): the image of the comparison is characterised for factorial series, and no finitely generated subgroup of `ℚ` contains every `1/n!` ([not_exists_fg_forall_inv_factorial_mem](https://taucetiproject.org/docs/TauCeti/Data/Rat/ZMultiples.html#Rat.not_exists_fg_forall_inv_factorial_mem)). Together these should give the `M = ℚ` case directly. The `⊕ℤ` example is still to be written.
- **Reduction modulo two** (§5.1, then §6.3): state `H_ℤ/2H_ℤ ≃ H_{𝔽_2}` from exactness. Then combine it with the `𝔽_2` idempotent to show that `2H_ℤ` is not prime.
- **Projector representatives** (§6.3): the `ℤ[1/2]` odd projector modulo `P_2` and `P_3`, and the `ℚ` singleton projector `e_1` with `(q−1)e_1`.
- **Kontsevich coefficients** (§6.1): the first coefficients of `F` at `−1` and at `ω`.
