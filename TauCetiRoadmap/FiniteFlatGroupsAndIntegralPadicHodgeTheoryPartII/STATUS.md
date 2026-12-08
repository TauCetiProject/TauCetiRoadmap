<!--tauceti-status:v1 {"roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Zink ring and Dieudonne frame D_R, PD log coordinates, tilde module and base change, displays, and the anti-equivalence with p-divisible groups","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"a8c3fb15041fbde8a1da3c9eb1f596b57eb118d77f77fe3363c03a3faae458ec","roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII

This file documents the status of the FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the bottom of Layer 0 has begun. Display frames (§0.3) are built apart from the Dieudonné frame over the Zink ring, and normal pairs (§0.6) look complete. Displays, their comparison with p-divisible groups, and all of Layers 1–6 have not started.

### Named results

- **Existence of normal decompositions** — if the frame ideal I lies in the Jacobson radical and M is finite free, then the preimage in M of a summand of M/IM splits as L ⊕ IT inside M = L ⊕ T. This is the input that makes normal pairs usable over every frame ([`Submodule.exists_normalDecomposition_comap_mkQ`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#Submodule.exists_normalDecomposition_comap_mkQ)).
- **The block criterion** — a linear map between normal pairs preserves the distinguished submodules exactly when every entry of its L → T′ block lies in I. This is the matrix description that the tilde-module formula of §0.8 will act on ([`Submodule.NormalDecomposition.le_comap_iff_toMatrix_mem`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#Submodule.NormalDecomposition.le_comap_iff_toMatrix_mem)).
- **Invariance of the normal ranks** — when S/I is nontrivial, M/M₁ is free over S/I of the rank of T, and the ranks of L and T do not depend on the chosen decomposition ([`Submodule.NormalDecomposition.finrank_quotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#Submodule.NormalDecomposition.finrank_quotient), [`Submodule.NormalDecomposition.finrank_T_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#Submodule.NormalDecomposition.finrank_T_eq)).
- **Uniqueness of the frame constant** — every frame has exactly one θ with φ(a) = θφ₁(a) on the ideal, namely Σ sᵢφ(aᵢ) when 1 = Σ sᵢφ₁(aᵢ). Strict homomorphisms preserve it ([`TauCeti.DisplayFrame.exists_unique_constant`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Basic.html#TauCeti.DisplayFrame.exists_unique_constant)).

### Notable definitions and infrastructure

- **Display frames and their category.** [`TauCeti.DisplayFrame`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Basic.html#TauCeti.DisplayFrame) allows an arbitrary frame constant, as the roadmap requires for p = 2. Strict homomorphisms form the category [`TauCeti.DisplayFrameCat`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/Basic.html#TauCeti.DisplayFrameCat), which comes with a residue-ring functor S ↦ S/I.
- **The Witt and Breuil–Kisin frames.** [`TauCeti.DisplayFrame.ofFrobeniusLift`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/FrobeniusLift.html#TauCeti.DisplayFrame.ofFrobeniusLift) turns a Frobenius lift on a ring with p a non-zero-divisor in the Jacobson radical into a p-frame with φ₁(pa) = φ(a). It yields the Witt frame of a perfect ring, where φ₁(Vx) = x, and the Breuil–Kisin frame [`TauCeti.DisplayFrame.wittVectorPowerSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/FrobeniusLift.html#TauCeti.DisplayFrame.wittVectorPowerSeries) W(R)⟦u⟧. The reduction u ↦ 0 between them is a strict map.
- **Normal pairs.** [`TauCeti.NormalPair`](https://taucetiproject.org/docs/TauCeti/RingTheory/DisplayFrame/NormalPair.html#TauCeti.NormalPair) is a module with a submodule that admits a normal decomposition with finite free summands. Its morphisms are the linear maps that preserve the submodule, so the chosen splitting is not part of the data. This is the source category for the tilde functor.

### Roadmap coverage

Layer 0 is partial. In §0.3, the general frame axioms, the frame constant, the p-frame predicate, strict maps, the residue functor and the power-series frame W(k)⟦u⟧ are done. The Dieudonné–Witt frame D_R over a general complete local ring is missing, because it needs the Zink ring of §0.1; only its perfect-ring case is present, as the Witt frame. §0.6 appears complete as far as the declarations show: existence, rank invariance, the free quotient and the block form of morphisms. The other parts of Layer 0 are untouched: §§0.1, 0.2, 0.4, 0.5 and 0.7–0.13, covering the Zink ring, perfect-ring Dieudonné theory, logarithmic Witt coordinates, the tilde module, its base change, displays, and the anti-equivalence with p-divisible groups. Layers 1–6 are untouched.

## The frontier

- **The invariant tilde module (§0.8).** All of its inputs now exist: frames with an arbitrary constant and normal pairs with the block criterion. What remains is the four-block functor [[φ(A), θφ(B)], [φ₁(C), φ(D)]] and its independence of the normal decomposition. After that come strict base change (§0.9) and the comparison map j with Frobenius pullback (§0.10).
- **The Zink coefficient ring Ŵ(R) (§0.1).** Nothing has started. The ring needs to be stable under φ and under the modified Verschiebung, which differs from V at p = 2. It blocks the Dieudonné frame D_R and everything stated over a general complete local ring.
- **The rest of §0.3: the Dieudonné frame D_R.** Once Ŵ(R) exists, D_R = (Ŵ(R), Î_R, φ, ṽ⁻¹) should be a frame with constant pu₀, which equals 2 − [4] at p = 2. That case falls outside the `ofFrobeniusLift` construction, so it needs its own proof.
- **Displays and their base change (§§0.11–0.12).** These need the tilde module first. The relative PD frame of §§0.4 and 0.7 is a separate branch that also waits on the Zink ring.
- **Displays and p-divisible groups (§0.13), with the perfect-ring theory of §§0.2 and 0.5.** These cannot be stated yet. The README notes that Mathlib and Tau Ceti have no p-divisible groups, so they wait on the first part of this roadmap.
