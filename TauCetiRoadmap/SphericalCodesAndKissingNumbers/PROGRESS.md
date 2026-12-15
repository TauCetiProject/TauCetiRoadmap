# Progress log: SphericalCodesAndKissingNumbers

An append-only record of what landed on the SphericalCodesAndKissingNumbers roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"e0e204198ef87ec91b7a9ce8bd982d8ba8e8a326","prs":[55439],"roadmap":"SphericalCodesAndKissingNumbers","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
## SphericalCodesAndKissingNumbers: 2026-12-08 to 2026-12-08 (`e0e2041` to `d5573ad`)

The roadmap's first layer landed in a single pull request (TauCeti#55439). Its headline is [the minimal vectors of a lattice form a spherical code](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/MinimalVectors.html#TauCeti.IntegralLattice.exists_isSphericalCode_card_eq_kissingNumber): for a positive definite integral lattice of rank `n`, the nonzero vectors of minimal norm, realised in `ℝⁿ` and scaled to unit length, give a spherical code with inner-product bound `1/2` whose size is the lattice's kissing number. The key input is a small lattice fact, [two distinct minimal vectors have form value at most half the minimum](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/Minimum.html#TauCeti.IntegralLattice.IsPosSemidef.two_mul_form_le_minimum), because their difference is itself a nonzero lattice vector.

Underneath sit the definitions of a [spherical code](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.IsSphericalCode) and a [kissing configuration](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.IsKissingConfiguration), with their basic API. They also come with [the correspondence between them](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalCode/Basic.html#TauCeti.isKissingConfiguration_iff_isSphericalCode_image): a set is a kissing configuration exactly when its halved points form a code with bound `1/2`. The roadmap had planned to leave this as an inline computation. Stating it separately gives Layer 3 a direct way to turn its kissing-number bounds into code bounds.

Nothing has landed yet for the linear programming bound or anything after it. The kissing numbers of `ℝ²`, `ℝ⁸` and `ℝ²⁴`, and the inner-product rigidity of the optimal codes, all wait on that bound.
