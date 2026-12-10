<!--tauceti-status:v1 {"roadmap":"ZagierConjecturePolylogarithms","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 unit specialization on U(F(t)); §§1.3–1.7: presentations of L₃ and L₄, the isomorphism L₃ ≅ B₃, and both cobrackets","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"3979debda652e246ef64e00a0ad31f15ae7a74a3f2a3f3e01a50f83ef810bed3","roadmap":"ZagierConjecturePolylogarithms","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ZagierConjecturePolylogarithms

This file documents the status of the ZagierConjecturePolylogarithms roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first two sections of Layer 1 exist: the raw symbol modules (§1.1) and their one-parameter specialization (§1.2). No presentation, cobracket, cluster map, correlator, Grassmannian formula or period comparison has landed. Layers 2 through 6 have not begun, and neither main theorem is in sight.

### Named results

There are no headline theorems yet. The nearest thing is the **retraction property of specialization** — [specialization fixes symbols with constant arguments](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.specialization_comp_map_C), so it is a left inverse of the map induced by F → F(t). This is the "identity on constant symbols" item of §1.2's API, and [its general form](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.specializeAlong_comp_map) holds for any order function and leading-unit retraction.

### Notable definitions and infrastructure

- **The raw polylogarithm symbol module** — [the free ℚ-space on single symbols {x} and double symbols {x, y} of units](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/RawSymbol.html#TauCeti.RawPolylogSymbols). It has a basis, a universal property for linear maps out of it, and functoriality in field embeddings. Every later presentation of L₃ and L₄ is a quotient of it. A single module covers both weights, rather than separate Raw₃ and Raw₄.
- **The Goncharov–Rudenko specialization table** — [read along an arbitrary order function and leading-unit function](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.specializeAlong), with the weight-dependent coefficients (2 or 3 at equal poles, −1 or +1 when the first argument vanishes). Because the table is not tied to F(t), it can be reused for specialization along discrete valuations (§3.14).
- **The leading coefficient at zero of a rational function** — [the value u(0) in f = Xᵃ·u](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/RatFunc.html#RatFunc.leadingCoeffAtZero), defined via the Laurent expansion. It is what makes the [t-adic specialization](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.specialization) concrete.

### Roadmap coverage

Layer 1 is partial. In §1.1 the raw module has its full API: the tagged generators, the unique linear extension and embedding functoriality. §1.2 has the symbol specialization with its five order cases, linearity and the constant case. The accompanying specialization on U(F(t)) has not landed. §§1.3–1.7 are untouched: the weight-three and weight-four presentations, the isomorphism L₃ ≅ B₃, and both cobrackets. Layers 2–6 are untouched: Stasheff cells and cluster maps, the extension theorem and correlators, Grassmannian and flag formulas, periods and the Chern cocycle, and the Zagier theorem itself.

## The frontier

- **The weight-three presentation L₃(F) (§1.3)** — quotient the raw module by symmetry of D₂₁, the six-point relation Q₃ and all its iterated specializations. The hard part is the relation family closed under specialization across all infinite fields. The specialization map is now available for that closure.
- **The weight-four presentation L₄(F) (§1.4)** — the same construction with the heptagon relation Q₄. It does not depend on §1.3, so it can be built in parallel.
- **Specialization of units (§1.2)** — the unit-part map ℚ ⊗ F(t)ˣ → ℚ ⊗ Fˣ, x ↦ u(u₀). The cobracket compatibility statements of §1.6 and §3.14 need it alongside the symbol map. The leading-coefficient machinery for it is in place.
- **The raw weight-four cobracket (§1.7)** — this needs L₃ (§1.3) and the pre-Bloch group B₂ from K3BlochGroups. It is the input to every cluster identity of Layer 2.
- **Stasheff cells (§2.1)** — the cellular complex of polygon dissections is purely combinatorial and has no prerequisites in this roadmap. It could start now.
