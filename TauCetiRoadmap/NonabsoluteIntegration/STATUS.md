<!--tauceti-status:v1 {"roadmap":"NonabsoluteIntegration","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"closure passage in §3.1; Denjoy–Lusin and the converse of ACG* = VBG* + (N); primitives are ACG*, the descriptive characterization and monotonicity","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"incompleteness of the Alexiewicz norm and the identification of its completion","state":"partial"}],"readme_sha":"565c8df6e1849b55d17dc7ae813f3d2ea3cebf58ff8d6879a4259940a8504c7b","roadmap":"NonabsoluteIntegration","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: NonabsoluteIntegration

This file documents the status of the NonabsoluteIntegration roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4 are done. These cover the indefinite integral, the comparison with the Lebesgue and McShane integrals, and the equality of the Perron and Henstock–Kurzweil integrals. Layer 5 has integration by parts and bounded-variation multipliers but not the Alexiewicz norm. Layer 3 has its classes, property (N) and uniqueness for ACG* functions, but not the Denjoy–Lusin theorem or the descriptive characterization.

### Named results

- **Perron equals Henstock–Kurzweil** — for `a ≤ b`, a function has Perron integral `y` on `[a, b]` exactly when it has gauge integral `y` there ([`hasPerronIntegral_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Perron.html#TauCeti.hasPerronIntegral_iff)).
- **Hake's theorem** — the integral contains its own improper extensions, at either endpoint and in a [two-sided form](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Improper.html#TauCeti.BoxIntegral.hasHenstockIntervalIntegral_iff_tendsto_prod): `f` integrates to `y` on `[a, b]` exactly when its integrals over `[c, b]` tend to `y` as `c → a⁺` ([`hasHenstockIntervalIntegral_iff_tendsto_left`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Hake.html#TauCeti.BoxIntegral.hasHenstockIntervalIntegral_iff_tendsto_left)), and likewise at `b`.
- **The McShane integral is the Lebesgue integral** — for `a < b`, a function has McShane integral `y` on `[a, b]` exactly when it is Lebesgue integrable there with integral `y` ([`hasIntegral_mcShane_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/McShane.html#TauCeti.BoxIntegral.hasIntegral_mcShane_iff)). So the Henstock–Kurzweil integral is strictly larger.
- **Bounded variation multipliers** — an integrable function times a function of bounded variation is integrable ([`mul_of_boundedVariationOn`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Multiplier.html#TauCeti.BoxIntegral.HenstockIntervalIntegrable.mul_of_boundedVariationOn)). An example built from `t² sin(t⁻²)` shows that boundedness and measurability alone do not suffice.
- **Integration by parts** — if `F` is the primitive of `f` and `g` is absolutely continuous on `[a, b]`, then `∫ f g = F(b) g(b) − ∫ F g'`, where the last integral is a Lebesgue integral ([`hasHenstockIntervalIntegral_mul_of_absolutelyContinuousOnInterval`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/Multiplier.html#TauCeti.BoxIntegral.hasHenstockIntervalIntegral_mul_of_absolutelyContinuousOnInterval)). A Stieltjes form covers monotone right-continuous `g`.

### Notable definitions and infrastructure

- **The strong Saks–Henstock lemma** ([`sum_abs_sub_le_of_hasHenstockIntervalIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Oriented/SaksHenstock.html#TauCeti.BoxIntegral.sum_abs_sub_le_of_hasHenstockIntervalIntegral)) — the absolute discrepancies between Riemann terms and increments of the primitive are uniformly small over fine prepartitions. Hake's theorem, measurability, the multiplier theorem and the Perron comparison all use it.
- **The restricted variation classes** ([`IsACGStarOn`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/RestrictedVariation.html#TauCeti.IsACGStarOn) and its siblings VB*, VBG*, AC*) — ACG* functions now [have property (N)](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/LusinN.html#TauCeti.IsACGStarOn.hasLusinN), and hence [are determined by their derivative almost everywhere](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Descriptive/LusinN.html#TauCeti.IsACGStarOn.eq_of_ae_hasDerivAt_zero). These are the uniqueness half of the descriptive characterization and the key input for the Alexiewicz example.
- **The Perron integral** ([`HasPerronIntegral`](https://taucetiproject.org/docs/TauCeti/Analysis/BoxIntegral/Perron.html#TauCeti.HasPerronIntegral)) — defined by Dini major and minor functions, with no continuity assumed. It rests on monotonicity without continuity for two-sided lower Dini derivatives.

### Roadmap coverage

**Layers 1, 2 and 4 are done.** This includes the two-sided Hake corollary, both convergence theorems, both McShane statements and the Perron comparison. **Layer 3 is partial.** In §3.1, the classes, passage to subsets, closure under sums and AC* = AC on intervals are proved, but passage to the closure of the set is not. In §3.2, uniqueness and the forward half of "ACG* is VBG* with (N)" are proved, but the converse and the Denjoy–Lusin theorem are not. In §3.3, only the result that differentiable functions are ACG* is proved: there is no theorem that primitives are ACG*, no descriptive characterization and no monotonicity corollary. **Layer 5 is partial.** Integration by parts and the multiplier theorem have landed, with the multiplier check. A search found no Alexiewicz incompleteness statement and nothing on the uniform closure of the primitives.

## The frontier

- **AC* and VB* pass to the closure** — the remaining piece of §3.1, which is elementary given continuity of `F`. The descriptive characterization uses it, because it needs the AC* pieces to be closed.
- **Primitives are ACG*** (`isACGStarOn_henstockPrimitive`) — the first headline of §3.3. The README's route proves VB* on pieces and property (N) through the Saks–Henstock lemma and a Vitali cover, then appeals to §3.2.
- **The converse of ACG* = VBG* + (N), and the Denjoy–Lusin theorem** — the rest of §3.2. Both go through Thomson's variational measure. The forward half is already proved.
- **The descriptive characterization** — primitives are exactly the ACG* functions with the right derivative almost everywhere. Uniqueness is now in place. It still needs the two items above and the closure statement, and the monotonicity corollary follows from it.
- **Incompleteness of the Alexiewicz norm** — the Cantor function is a uniform limit of primitives but has no property (N). ACG* functions are now known to have (N), so this needs only "primitives are ACG*". Identifying the completion is a separate target in prose.
