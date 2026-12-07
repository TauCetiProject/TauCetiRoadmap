<!--tauceti-status:v1 {"roadmap":"MatrixFunctionsAndMatrixEquations","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Jordan canonical form; the primary matrix function (§1.2) and its properties (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the contour solution (§5.2) and the half-line integral solution (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"06ec2b28c94a18af16d9ddefd42b68e6d945120bdcdeeddba7f7970723e5a7be","roadmap":"MatrixFunctionsAndMatrixEquations","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: MatrixFunctionsAndMatrixEquations

This file documents the status of the MatrixFunctionsAndMatrixEquations roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Sylvester operator of §5.1 is done: its spectrum and the unique-solvability criterion are proved. Layer 1 is partial, with Jordan blocks and the index in place but neither the Jordan canonical form nor the primary matrix function. Nothing has landed for Layers 2, 3, 4, 6 or 7.

### Named results

- **The spectrum of the Sylvester map** — over an algebraically closed field, the spectrum of X ↦ AX − XB on rectangular matrices is the set of differences λ − μ of eigenvalues of A and B ([`Matrix.spectrum_sylvesterMap`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SylvesterMap.html#Matrix.spectrum_sylvesterMap)).
- **Unique solvability of the Sylvester equation** — AX − XB = C has a unique solution for every C exactly when A and B have no common eigenvalue; the direction from bijectivity to disjoint spectra holds over any field ([`Matrix.bijective_sylvesterMap_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SylvesterMap.html#Matrix.bijective_sylvesterMap_iff), [`Matrix.disjoint_spectrum_of_bijective_sylvesterMap`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SylvesterMap.html#Matrix.disjoint_spectrum_of_bijective_sylvesterMap)).
- **Polynomials at a Jordan block** — in characteristic zero, p(J_k(μ)) is the upper triangular Toeplitz matrix of the normalized derivatives p⁽ʲ⁾(μ)/j!, with a Hasse-derivative form valid in any characteristic ([`TauCeti.aeval_jordanBlock`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/Polynomial.html#TauCeti.aeval_jordanBlock), [`TauCeti.aeval_jordanBlock_apply_hasseDeriv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/Polynomial.html#TauCeti.aeval_jordanBlock_apply_hasseDeriv)).
- **The index of a Jordan block** — a Jordan block of positive order k has the single eigenvalue μ, of index k, because its minimal polynomial is (X − μ)ᵏ ([`TauCeti.spectrum_jordanBlock`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/Polynomial.html#TauCeti.spectrum_jordanBlock), [`TauCeti.minpoly_jordanBlock`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/Polynomial.html#TauCeti.minpoly_jordanBlock)).

### Notable definitions and infrastructure

- **The Sylvester map** ([`Matrix.sylvesterMap`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SylvesterMap.html#Matrix.sylvesterMap)) — the linear map X ↦ AX − XB, identified with the existing Sylvester operator on ℓ^p for every p ([`Matrix.toContinuousLinearMap_toLpLin_sylvesterMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SylvesterMap.html#Matrix.toContinuousLinearMap_toLpLin_sylvesterMap)). The Lyapunov operator of Layer 6 is its specialization B = −Aᴴ.
- **The index of an eigenvalue** ([`TauCeti.jordanIndex`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/Polynomial.html#TauCeti.jordanIndex)) — the root multiplicity of μ in the minimal polynomial, positive exactly at eigenvalues. It fixes how many derivatives a function needs for f(A) to be defined.
- **The Toeplitz matrix of a jet** ([`TauCeti.jetToeplitz`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/JordanBlock/Polynomial.html#TauCeti.jetToeplitz)) — the value of a function on a Jordan block, given its derivatives at the eigenvalue. It is the block-level ingredient of the Jordan-form definition of the primary function.

### Roadmap coverage

Layer 5 is partial: §5.1 (the Sylvester map, its spectrum, unique solvability, and the identification with the operator) is done, while the contour solution of §5.2 and the half-line solution of §5.3 have not begun. Layer 1 is partial: §1.1 has Jordan blocks, the jet Toeplitz matrix, polynomials at a block and the index of a block, but not the Jordan canonical form; §1.2 (Hermite interpolants and the primary function) and §1.3 (commutation, transposition, similarity, spectral mapping, block formulas) are untouched. Layers 2 (power series, Cauchy integral, approximation bounds), 3 (Fréchet derivative and condition number), 4 (Padé approximants and scaling and squaring), 6 (Lyapunov equation and the reachability Gramian) and 7 (nonlinear eigenvalue problems) are untouched.

## The frontier

- **The Jordan canonical form** (`exists_jordanForm`): every A is Z J Z⁻¹ with J block diagonal in Jordan blocks of positive order, with the index of each eigenvalue equal to its largest block size. This completes §1.1 and is what §1.2's Jordan-form definition, the power-series criteria of §2.1 and the circle formula of §2.2 all reduce to.
- **Unique solvability of the Lyapunov equation** (`bijective_sylvesterMap_neg_conjTranspose_iff`): X ↦ AX + XAᴴ is bijective exactly when λ + μ̄ ≠ 0 for all eigenvalues λ, μ of A. The README treats it as a specialization of the now-proved Sylvester criterion, so §6.1 is the nearest step in Layer 6.
- **The half-line solution of the Sylvester equation** (`sylvesterMap_integral`): when A has spectrum in the right half-plane and B in the left, e^(−tA) C e^(tB) is integrable on (0, ∞) and its integral solves AX − XB = C. It depends only on §5.1, and it opens the stable Lyapunov case of §6.2.
- **The primary matrix function** (`primaryFunction`, `matrixFunction`): f(A) as r(A) for a Hermite interpolant r, with independence of the interpolant and the Jordan-form formula. Its prerequisites are the Jordan form above and the Hermite interpolation of BanachAlgebras §2.2.
- **Padé approximants of the exponential** (Layer 4): an independent lane, which needs only Mathlib's exponential and the Banach-algebra power-series results of §3.3, so it can start before Layers 1–3 are finished.
