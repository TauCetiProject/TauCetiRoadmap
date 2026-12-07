<!--tauceti-status:v1 {"roadmap":"GaussianLinearModels","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"confirm 1.1 normal equations and 1.3 estimability; tr H = p and leverages in [0,1] (1.2); nested models and constraints (1.4)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"}],"readme_sha":"bfc6c661ddd700812a030400afed7f06ddb2b49be1124c264f5113bdb03aa75b","roadmap":"GaussianLinearModels","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: GaussianLinearModels

This file documents the status of the GaussianLinearModels roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the first report for this roadmap, and it only covers a short recent stretch. In that stretch, one piece of the least-squares layer was established: the leverage identity of the hat operator. Nothing reported so far settles any of the headline theorems (Gauss–Markov and Aitken, Cochran's theorem, the `t` and `F` laws), and the state of Layers 2 to 4 is not established here.

### Notable definitions and infrastructure

- **The leverage sum** — projecting each vector of a finite orthonormal basis onto a subspace `U` gives squared lengths that add up to `dim U`. With `U` the mean space `L`, this says the leverages `⟪eᵢ, H eᵢ⟫ = ‖H eᵢ‖²` of a design sum to its rank `p`, which is the trace fact behind the `n − p` degrees of freedom of the residual ([`Submodule.sum_norm_sq_starProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/Trace.html#Submodule.sum_norm_sq_starProjection)).
- **Projector diagonals and the Laplacian of a projected norm** — two companion statements that come from the same trace identity were reworked alongside it: the diagonal of the orthogonal projector onto `U` sums to `dim U` ([`Submodule.sum_projectorDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/Diagonal.html#Submodule.sum_projectorDiagonal)), and `Δ ‖P_K y‖² = 2 dim K` ([`Submodule.laplacian_norm_starProjection_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Laplacian/Projection.html#Submodule.laplacian_norm_starProjection_sq)).

### Roadmap coverage

Layer 1 (least squares) is partial. The leverage sum of 1.2 is established. The library has modules named for least squares and for estimability, but no report has yet recorded their contents, so the normal equations (1.1), the rest of 1.2, estimable functionals (1.3), and nested models and linear constraints (1.4) are not confirmed here. Layers 2 (second-order theory), 3 (exact Gaussian theory) and 4 (classical layouts) are unassessed: nothing for them landed in the window covered, and no earlier report exists to say whether anything did before.

## The frontier

- **Confirm Layer 1** — check the existing least-squares and estimability modules against 1.1 and 1.3: least squares holds exactly when `X† X b = X† y`, which in turn means `X b = P_L y`, for a design of any rank, and `c` is estimable exactly when `c ∈ range X†`.
- **Finish the hat operator (1.2)** — `tr H = p` and `tr (id − H) = n − p` for the rank `p`, each leverage lies in `[0, 1]`, and `H = X (X† X)⁻¹ X†` when `X` is injective. The leverage sum now available does most of the trace work.
- **Sums of squares for nested models (1.4)** — the Pythagorean splitting `RSS₀ = RSS + ‖P_L y − P_{L₀} y‖²` and the multiplier form of constrained least squares. The `F`-test of 3.6 needs both.
- **Gauss–Markov and Aitken (2.3, 2.4)** — the variance identity `Var ⟪b, Y⟫ = Var ⟪P_L a, Y⟫ + σ² ‖b − P_L a‖²` and its form for a singular covariance operator. These need the definition of `IsCenteredWithCovariance` from 2.1.
- **Cochran's theorem, algebraic form (3.1)** — the three conditions are equivalent for endomorphisms summing to the identity in characteristic zero. It uses only linear algebra and opens the Gaussian layer.
