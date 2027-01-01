<!--tauceti-status:v1 {"roadmap":"SpectralPointsOfPlacedTensors","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"grouping along maps of party types, placed tensors, multiplexing and the slice restriction","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the converse of 4.2, the laws of 4.3, the subset and sum bounds of 4.4, and the closure and slice inequalities of 4.5","state":"partial"},{"id":"Layer 5","remaining":"the tree and transport laws of 5.1, finite models (5.2), and rescaling, pull-back and metric quotient (5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"9de60ae8d59af614d1d951d587f4e723ec997d4f380727f80e31ceab509b3773","roadmap":"SpectralPointsOfPlacedTensors","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: SpectralPointsOfPlacedTensors

This file documents the status of the SpectralPointsOfPlacedTensors roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The normalisation lemma, one of the roadmap's headline theorems, is proved, and price systems are defined. Layers 1, 4 and 5 are partial. Strict comparison, border restriction, the upper price, the shared-bit laws, the five-law characterisation of the first intrinsic volume and the four-point criterion (Layers 2, 3 and 6–9) have not begun.

### Named results

- **The normalisation lemma** — on at least two parties, a price (monotone under restriction, additive under ⊗, with a sum constant) is δ·log₂ F on nonzero tensors, where δ is its value at Δ(2) and F is a spectral point ([`IsPrice.exists_mem_asymptoticSpectrum_eq_mul_logb`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/SpectralPoint.html#TauCeti.IsPrice.exists_mem_asymptoticSpectrum_eq_mul_logb)). A price of scale zero vanishes on nonzero tensors ([`IsPrice.apply_eq_zero_of_apply_diagonal_one_two_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/SpectralPoint.html#TauCeti.IsPrice.apply_eq_zero_of_apply_diagonal_one_two_eq_zero)).
- **The criterion for spectral points** — in any Strassen preorder, a monotone multiplicative function that is correct on numerals and additive up to a constant factor is additive, and so is a spectral point ([`IsStrassenPreorder.mem_asymptoticSpectrum_of_map_add_le_mul_max`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.html#TauCeti.IsStrassenPreorder.mem_asymptoticSpectrum_of_map_add_le_mul_max)). This is the binomial-block argument of 4.2, separated from tensors.
- **The value of a label** — a price gives the label Δ(q) on all parties the value δ·log₂ q ([`IsPrice.apply_diagonal_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/SpectralPoint.html#TauCeti.IsPrice.apply_diagonal_one)).
- **Local prices are spectral** — for the trivial absolute value, on at least two sites, a local price is the width W(S) times log₂ of a spectral point ([`IsLocalPrice.exists_mem_asymptoticSpectrum_eq_mul_logb`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/OfLocalPrice.html#TauCeti.IsLocalPrice.exists_mem_asymptoticSpectrum_eq_mul_logb)).

### Notable definitions and infrastructure

- **Prices** ([`IsPrice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/Basic.html#TauCeti.IsPrice), with the sum constant [`HasSumConst`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/Basic.html#TauCeti.HasSumConst)) are the predicate of 4.1, stated on any finite type of parties. The normalisation lemma and every later layer are phrased in terms of them.
- **Price systems** ([`PriceSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/System.html#TauCeti.PriceSystem)) are the structure of 5.1, stated through padding, together with extensionality, the shared-bit price, and the fact that the binary wire costs the distance ([`PriceSystem.price_pad_wire`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/System.html#TauCeti.PriceSystem.price_pad_wire)). The local prices of a neighbouring development already give examples ([`IsLocalPrice.priceSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Price/OfLocalPrice.html#TauCeti.IsLocalPrice.priceSystem)).
- **Padding and labels** ([`CoordTensor.pad`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Pad.html#TauCeti.CoordTensor.pad), padded diagonal tensors, their flattening ranks as in [`flatRank_pad_diagonal_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Flattening/Label.html#TauCeti.CoordTensor.flatRank_pad_diagonal_one)) supply the injective case of grouping and the labels Δ_S(q) of 1.2.

### Roadmap coverage

Layer 1 is partial. Padding, labels as padded diagonal tensors, the identification of labels with unit tensors and the flattening ranks of labels exist. Grouping along arbitrary maps of party types (1.1), placed tensors (1.3), multiplexing (1.5) and the slice restriction (1.6) were not found in the index. Layer 4 is partial: 4.1 and the direct statement of 4.2 are done. Still open are the converse of 4.2 (c·log₂ F is a price), the laws of 4.3 for general prices (wire pseudometric, tree bound, transport), the subset and ordinary-sum bounds of 4.4, and the closure and slice inequalities of 4.5. Layer 5 is partial: the definition of 5.1 and its basic API are in place, but not its tree and transport laws, the finite models of 5.2, or the constructions of 5.3. A search of the index found nothing for Layers 2, 3, 6, 7, 8 and 9: no strict comparison in power form, no border restriction or bound by border rank, no supplies or upper price, no intersecting submodularity, no first intrinsic volume of point sets, and no crossing tensor.

## The frontier

- **Laws of a price (4.3)** — the label law on subsets, the wire pseudometric, the tree bound and transport for an arbitrary price. The normalisation lemma is now available. The local-price analogues already proved show the shape of the argument.
- **The converse of normalisation and finite models (4.2, 5.2)** — show that c·log₂ F is a price with sum constant c, then that a spectral point on J gives a price system on J with pseudometric c·d_F. The first part needs only that ordinary sums are restrictions of direct sums.
- **Strict comparison (2.1, 2.2)** — the power form aⁿ ≤ k·bⁿ from a strict inequality at every spectral point. Duality, compactness, nonemptiness of the spectrum and cancellation are all in Tau Ceti, so this is self-contained.
- **Grouping along maps (1.1)** — needed for placed tensors, pull-backs of price systems (5.3) and the copying inequality (7.2). Padding covers only the injective case.
- **Border restriction (3.3)** — the Zariski-closure route through the span and curve lemmas. It is a prerequisite for 4.5, 7.2 and the border-rank bound 3.4.
