# Progress log: CertifiedFourierApproximation

An append-only record of what landed on the CertifiedFourierApproximation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"fbadb16158cc307b38ccd963df5f74c8e23177b0","prs":[59784],"roadmap":"CertifiedFourierApproximation","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
## CertifiedFourierApproximation: 2026-12-14 to 2026-12-14 (`fbadb16` to `a1cd441`)

The roadmap's first piece has landed: the normalized coefficient bounds of §1.1 (TauCeti#59784). The [L¹ bound for Fourier coefficients on an interval](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.norm_fourierCoeffOn_le_integral_norm) bounds every coefficient on `[a, b]` by the mean `(b - a)⁻¹ ∫ ‖g‖` of the function's norm. From it follows an [almost-everywhere version](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.norm_fourierCoeffOn_le_of_ae_le): an a.e. bound `‖g‖ ≤ B` on `(a, b]` bounds every coefficient by `B`. This sits alongside the existing [pointwise bound](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.norm_fourierCoeffOn_le), which the same change touched. A companion identity [writes the coefficient with the exponential spelled out](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierCoeffOn.html#TauCeti.fourierCoeffOn_eq_integral_exp), giving the DLMF-style integral `(b - a)⁻¹ ∫ e^{-2πinx/(b-a)} g(x) dx` that the roadmap uses as its convention.

That is all of the roadmap so far. The uniform geometric Taylor tail on a smaller disk, the alias-error and perturbed-sample bounds of Layer 2, and the norm transports and coefficient enclosure of Layer 3 have not started.
