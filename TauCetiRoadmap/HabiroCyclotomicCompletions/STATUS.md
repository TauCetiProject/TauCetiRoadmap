<!--tauceti-status:v1 {"roadmap":"HabiroCyclotomicCompletions","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"graded determinant D_1(N)D_2(N) and the product formula δ_N = ∏_{n\u003cN} D_1(n)D_2(n), with the δ_4 = 216 check (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"product and tensor comparisons and module adjacency (§5.1); Galois-descent domain components (§5.3); §5.5","state":"partial"},{"id":"Layer 6","remaining":"Kontsevich coefficients at −1 and ω (§6.1), precision-five recovery and projector digits (§6.2), ℤ[1/2] and ℚ projector representatives (§6.3)","state":"partial"}],"readme_sha":"80d8a03b7c2b5a77d409256278112e7d9afb090f72f9732c5cc701fbcb684e48","roadmap":"HabiroCyclotomicCompletions","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: HabiroCyclotomicCompletions

This file documents the status of the HabiroCyclotomicCompletions roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–3 are done. Layer 4 has every theorem: the rational Taylor isomorphism, the integral image criterion and its local detection. Only the closed product formula for the Taylor determinant is missing. Layer 5 has exactness of module completion but not its product and tensor comparisons, the Galois-descent domain components or §5.5. Layer 6 has its values and the `𝔽_2` checks, but not the matrix and projector calculations of §6.2.

### Named results

- **Habiro's rigidity theorem**: for a domain `R` and a set of orders `S` connected over `R`, Taylor expansion of `R[q]^S` at a root of `Φ_n`, `n ∈ S`, is injective. So connected completions, including the Habiro ring over ℤ, are domains ([taylorAt_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.taylorAt_injective)).
- **Habiro's evaluation uniqueness theorems (6.1 and 6.2)**: over a ring algebraic over ℤ with `S` connected, an element is determined by its residues at infinitely many orders adjacent to one order. Its values at selected roots of those orders also determine it ([universalValues_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/UniversalValues/Injective.html#TauCeti.CycloCompletion.universalValues_injective), [pi_evalRoot_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/UniversalValues/SelectedRoots.html#TauCeti.CycloCompletion.pi_evalRoot_injective)).
- **The rational Taylor isomorphism**: when every factorial is a unit, the joint Taylor map is an algebra isomorphism `H_R ≃ TaylorProduct R` that matches the factorial and weighted filtrations ([iotaEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Graded.html#TauCeti.CycloCompletion.iotaEquiv)). Its inverse is shown continuous only when the root algebras are discrete.
- **The integral Taylor image and its local detection**: over a ℤ-torsion-free ring, a Taylor collection lies in the image exactly when `δ_N` divides every coordinate of `M_N^* γ_N(f)` for all `N` ([mem_range_iota_iff](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Adjugate.html#TauCeti.CycloCompletion.mem_range_iota_iff)). Over `ℤ[1/Δ]` this is tested in `ℤ_p` for each `p ∤ Δ` ([mem_range_iota_iff_forall_toPadicInt](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/LocalDetection.html#TauCeti.CycloCompletion.mem_range_iota_iff_forall_toPadicInt)).
- **The Habiro ring over `ℤ[1/Δ]`**: it is the product of its completions at the valuation classes, so it has infinitely many idempotents ([valuationOrdersEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/ValuationClass.html#TauCeti.CycloCompletion.valuationOrdersEquiv)).

### Notable definitions and infrastructure

- **The cyclotomic completion** ([CycloCompletion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Basic.html#TauCeti.CycloCompletion)) has factorial, order-adic and Laurent presentations. In every completion, `q` is now a unit.
- **The Taylor matrix and its signed adjugate** ([taylorMatrix](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Matrix.html#TauCeti.CycloCompletion.taylorMatrix), [taylorSignedAdjugate](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Adjugate.html#TauCeti.CycloCompletion.taylorSignedAdjugate)) are integral, block triangular and change coefficients by entrywise cast. The adjugate recovers `δ_N` times the digits from the jets, which is what the recovery calculations of §6.2 need.
- **Module completion** `M[q]^S` ([CycloCompletionModule](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module.html#TauCeti.CycloCompletionModule)) has its kernel theorem, topology and functoriality. It also has [digit expansions along monic cofinal chains](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/FamilyLimit/Module/Digits.html#TauCeti.PolyFamilyLimitModule.digitsEquiv), from which [exactness](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module/Exact.html#TauCeti.CycloCompletionModule.map_exact) follows.

### Roadmap coverage

- **Layers 1–3** are done. The convergent shift `τ_c` of §3.3 is realised by [adic translation of power series](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Translation.html#PowerSeries.adicTaylorAlgHom). It has the zero-shift, composition and naturality laws, and the inverse shift comes from [taylorEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Translation.html#PowerSeries.taylorEquiv).
- **Layer 4** is done except for one piece of §4.7: the graded determinant `D_1(N)D_2(N)` and the product formula `δ_N = ∏_{n<N} D_1(n)D_2(n)`, with its check `δ_4 = 216`. Only `D_2(N)` and the divisibility of `δ_N` into a power of `(N−1)!` are proved. The isomorphism case of the one-step theorem is in.
- **Layer 5** is partial:
  - §§5.2 and 5.4 are done.
  - §5.1 has exactness and the chain digit decomposition. It lacks the product comparison, the tensor comparison for finitely presented modules, and module adjacency.
  - §5.3 lacks `componentTaylor_injective` and `component_isDomain`.
  - §5.5 has not begun.
- **Layer 6** is partial:
  - §6.1 lacks the Kontsevich coefficients at `−1` and `ω`.
  - §6.2 has nothing beyond the precision-three examples of §4.7.
  - §6.3 has the `𝔽_2` idempotent but not the `ℤ[1/2]` and `ℚ` projector representatives.

## The frontier

- **Matrix recovery and projector digits** (§6.2): the rational isomorphism, `M_N` and the adjugate are all available. What remains is the precision-five computation for `F`, its altered non-integral jet, and the odd-order projector over `ℤ[1/2]` with its digits.
- **The determinant formula** (§4.7): prove that the graded comparison has absolute determinant `D_1(N)D_2(N)`, then use block triangularity to get `δ_N` as the product over `n < N`.
- **Module comparisons** (§5.1, then §5.5): the product comparison, the tensor comparison `M ⊗ R[q]^S → M[q]^S` for finitely presented `M` together with the `ℚ` and `⊕ℤ` counterexamples, and module adjacency. After these, the factorial completion of arbitrary `R[q]`-modules.
- **Domain components over `ℤ[1/Δ]`** (§5.3): neither statement is in the tree. A connected completion at an irreducible `Φ_n` is already a [domain](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.isDomain_of_isCycloAdjConnected_of_irreducible), which may bypass Galois descent. That route has not been checked.
- **Smaller gaps**: the Kontsevich coefficients at `−1` and `ω` (§6.1), and the §6.3 projector representatives.
