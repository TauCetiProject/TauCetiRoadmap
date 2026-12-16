# Roadmap: Transfer-matrix spectral gaps and the Z₂ lattice gauge field

**Summary.** This roadmap proves two finite results about spectral gaps on a discrete lattice. The first is linear algebra. For a real symmetric transfer matrix `T` whose leading eigenvalue `μ` is separated from the others, all of which lie in `[0, λ₁]` with `0 < λ₁ < μ`, the connected correlation `⟨x, Tᵏ x⟩ − μᵏ c²` decays like `exp(−k log(μ / λ₁))`, where `c` is the component of `x` along the leading eigenvector. The second is the Z₂ lattice gauge field on a finite plaquette complex. When there are no 3-cells, the Wilson loop around the boundary of a set `S` of plaquettes has expectation `tanh(β)^|S| = exp(−σ_β |S|)`, with dimensionless string tension `σ_β = −log tanh β > 0`. On every finite complex, the high-temperature expansion writes the Wilson loop as a ratio of sums over plaquette sets with a given boundary. The `2 × 2` transfer matrix of one link has eigenvalues `2 cosh β` and `2 sinh β`, whose log-ratio is `σ_β`. A degree bound together with a minimal-area bound gives a uniform area law.

The roadmap builds on Mathlib's spectral theorem for Hermitian matrices (`Matrix.IsHermitian.spectral_theorem`) and on finite sums over `ZMod 2` configurations; it needs no other roadmap. `TightBindingAlphaModel` uses the string tension and the transfer-matrix gap in its total lattice gap.

Layer 1 proves the correlation-decay bounds for a transfer matrix. Layer 2 builds the Z₂ gauge field and proves the area law, the high-temperature expansion, the transfer matrix of one link and the uniform area law. Every object is a finite sum over a finite configuration space: no continuum limit is taken, and no continuum gauge theory is formalized.

## Conventions

- **Transfer matrices.** `T : Matrix (Fin n) (Fin n) ℝ` with `hT : T.IsHermitian`, eigenvalues `hT.eigenvalues j` and orthonormal eigenvectors `hT.eigenvectorBasis`; `i0` is the leading index, and the component of `x` along it is `‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖`.
- **Plaquette complexes.** A finite plaquette complex is a pair of finite types `P` (plaquettes) and `L` (links) with an incidence `inc : P → L → ZMod 2`. A gauge configuration is `σ : L → ZMod 2`. Its plaquette variable is `plaqVar inc σ p = ∑ l, inc p l * σ l`. The Wilson weight is `z2Weight inc β σ = ∏ p, exp (β · (-1) ^ plaqVar inc σ p)`, with partition function `z2Partition inc β = ∑ σ, z2Weight inc β σ`. The boundary of a set of plaquettes `S` is `plaqBoundary inc S l = ∑ p ∈ S, inc p l`. The sign of `x : ZMod 2` is `z2Sign x = (-1) ^ x` (`1` at `0`, `-1` at `1`). The Wilson loop of `∂S` has expectation `⟨W(∂S)⟩_β = wilsonExpect inc β S = (∑ σ, z2Weight inc β σ · z2Sign (∑ l, plaqBoundary inc S l · σ l)) / z2Partition inc β`, and `stringTension β = -log (tanh β)`.

## Layer 1: Correlation decay from a transfer-matrix spectral gap

*Needs:* Mathlib (`Matrix.IsHermitian.spectral_theorem`, `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.eigenvectorBasis`, `Real.log`, `Real.exp`).
*Source:* Spectral theorem for real symmetric matrices (`Mathlib`, `Matrix.IsHermitian.spectral_theorem`).
*Context:* the Hamiltonian analogue, a spectral gap above the ground state implying exponential decay of connected correlations on a lattice, is Nachtergaele–Sims (2006), Theorem 2, eq. (13), and Hastings–Koma (2006), Theorem 2.8, eq. (2.19), both proved from a Lieb–Robinson bound (Lieb–Robinson 1972; Hastings–Koma, Theorem A.2). Cited for context only, not used in the proofs.

### 1.1 Spectral-gap bounds on connected correlations (`connected_bounds`)

For a real symmetric transfer matrix `T : Matrix (Fin n) (Fin n) ℝ` (`hT : T.IsHermitian`) with leading index `i0` and all non-vacuum eigenvalues (eigenvalues `hT.eigenvalues j` for `j ≠ i0`) in `[0, λ₁]`, prove `0 ≤ x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2 ≤ λ₁ ^ k * (x ⬝ᵥ x - ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2)`, where the connected correlation is `x ⬝ᵥ ((T ^ k) *ᵥ x) - μ_{i₀}^k c_{i₀}^2` with `μ_{i₀} = hT.eigenvalues i0` and `c_{i₀} = ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖`.

### 1.2 Exponential decay from a spectral gap (`connected_le_exp`)

In the setting of §1.1 and with `0 < λ₁ < hT.eigenvalues i0` (every non-`i0` eigenvalue lying in `[0, λ₁]`), prove `(x ⬝ᵥ ((T ^ k) *ᵥ x) - hT.eigenvalues i0 ^ k * ‖hT.eigenvectorBasis.repr (WithLp.toLp 2 x) i0‖ ^ 2) / hT.eigenvalues i0 ^ k ≤ Real.exp (-(Real.log (hT.eigenvalues i0 / λ₁) * k)) * (x ⬝ᵥ x)`.


## Layer 2: The Z₂ lattice gauge field on a finite plaquette complex

*Needs:* Mathlib `Real.tanh`, `Real.cosh`, `Real.sinh`, `Real.log`, `ZMod`.

*Source:* Wegner (1971) introduces the Z₂ lattice gauge model and Osterwalder–Seiler (1978) the area law at strong coupling; both are cited for the model only, without a locator. The statements of §§2.1–2.4 are finite computations stated here.

The objects are those of the Conventions. Every object is a finite sum over a finite configuration space: no continuum limit is taken, and `stringTension β` is a dimensionless constant of the lattice.

### 2.1 Area law with no 3-cells (`wilsonExpect_eq_tanh_pow`, `wilsonExpect_eq_exp`, `stringTension_pos`)

If `σ ↦ plaqVar inc σ` is surjective, then under the counting measure on configurations the plaquette variables are independent and uniform, so under the Gibbs weight `z2Weight` they are independent with mean sign `tanh β`. Prove `⟨W(∂S)⟩_β = tanh(β) ^ |S|`. For `β > 0`, prove `0 < stringTension β` and the area law `⟨W(∂S)⟩_β = exp (-stringTension β · |S|)`.

*Checks.*
- Two plaquettes of a planar `2 × 1` rectangle (7 links, `plaqVar` surjective): `⟨W(∂S)⟩_β = tanh β` for one plaquette and `tanh(β)²` for both.
- Negative control: on the six faces of a single cube, the sum of the six plaquette variables is identically `0` (each link lies in two faces), so `plaqVar` is not surjective. For `S` the six faces, `∂S = 0`, so `⟨W(∂S)⟩_β = 1 ≠ tanh(β)⁶`. Surjectivity is needed.

### 2.2 High-temperature expansion (`wilsonExpect_eq_highTempSum`)

With `highTempSum inc t c = ∑_{γ ⊆ P, ∂γ = c} t ^ |γ|`, prove `⟨W(∂S)⟩_β = highTempSum inc (tanh β) (∂S) / highTempSum inc (tanh β) 0` for every finite complex, with or without 3-cells. Under the surjectivity of §2.1, the only `γ` with `∂γ = 0` is `∅`, and this recovers §2.1.

### 2.3 The transfer matrix in Dirac form (`z2Transfer_isHermitian`, `z2Transfer_eigenvalues`)

On `ℓ²(ℤ/2)` let `T_β = !![e^β, e^{-β}; e^{-β}, e^β]`, `|+⟩ = (1, 1)` and `|−⟩ = (1, −1)`. Prove that `T_β` is symmetric and that its two eigenvalues are `2 cosh β` and `2 sinh β`: there is an index `i0` with `eigenvalues i0 = 2 cosh β` and `eigenvalues j = 2 sinh β` for `j ≠ i0`. For `β > 0` this gives `0 < 2 sinh β < 2 cosh β`, so `T_β` satisfies the hypotheses of `connected_le_exp` (§1.2) with `l1 = 2 sinh β` and leading eigenvalue `2 cosh β`.

*Checks* (sanity checks of `z2Transfer` and `stringTension`, stated in `Suggested.lean` as `z2Transfer_mulVec_plus`, `z2Transfer_mulVec_minus`, `z2Transfer_correlation`, `log_cosh_div_sinh_eq_stringTension`, `z2Transfer_posSemidef` and, in §2.1, `stringTension_pos`):
- `T_β |+⟩ = 2 cosh β |+⟩` and `T_β |−⟩ = 2 sinh β |−⟩`;
- `⟨−|T_βⁿ|−⟩ / ⟨+|T_βⁿ|+⟩ = tanh(β)ⁿ`;
- for `β > 0`, `log (2 cosh β / 2 sinh β) = stringTension β`, so the spectral gap of the transfer matrix, measured as a log-ratio, is the string tension of §2.1;
- for `β ≥ 0`, `T_β` is positive semidefinite.

At `n = 1`, `⟨−|T_β|−⟩ / ⟨+|T_β|+⟩ = 2 sinh β / 2 cosh β = tanh β`.

### 2.4 Minimal area and the uniform area law (`wilsonExpect_le_of_minArea`)

Let `PlaqAdj inc p q` say that `p ≠ q` share a link, and `IsSeed inc c p` that `p` touches a link of `c`. Suppose every plaquette has at most `Δ` neighbours, `0 ≤ β`, `tanh β ≤ t'`, `0 < t'`, `0 ≤ a` and `t' (1 + a) ^ Δ ≤ a`. Suppose also that every `γ` with `∂γ = ∂S` has `m ≤ |γ|`. Prove `⟨W(∂S)⟩_β ≤ (tanh β / t') ^ m · (1 + a) ^ #{seeds of ∂S}`.

The route is a polymer bound: the plaquettes of a `γ` attached to the seeds of `∂S` dominate the numerator of §2.2. It is followed by a tree bound: for a set `R` of plaquettes, the sum of `t' ^ |γ|` over the sets `γ` each of whose connected components (for `PlaqAdj`) contains a plaquette of `R` is at most `(1 + a) ^ |R|`; it then holds for `t = tanh β ≤ t'`. No source is cited for this route.

The open box `[0, A] × [0, B] × [0, C]` (`A, B, C ∈ ℕ`) is the complex whose links `L` are all unit edges with integer endpoints in the box, whose plaquettes `P` are all unit squares with integer vertices in the box (those on its faces included), and whose incidence `inc p l` is `1` exactly when `l` is one of the four edges of `p`; "open" means open boundary conditions, with no periodic identification of opposite faces. For `R ≤ A` and `T ≤ B`, the flat `R × T` rectangle is the set of the `R T` unit squares of `[0, R] × [0, T] × {0}`. On this complex, prove:
- every plaquette has at most `12` neighbours;
- every `S` with the boundary of the flat `R × T` rectangle has `R T ≤ |S|`, by projecting chains to the plane, where `ZMod 2` 2-chains have no cycles.

Hence the rectangular Wilson loop obeys `⟨W⟩_β ≤ (tanh β / t') ^ (R T) · (1 + a) ^ #{seeds}`, uniformly in the volume `A B C`. These three open-box statements are README targets only: `Suggested.lean` does not define the plaquette complex of the open box and states only the abstract bound `wilsonExpect_le_of_minArea`.


## Scope and ownership

- This roadmap owns `plaqVar`, `plaqBoundary`, `z2Sign`, `z2Weight`, `z2Partition`, `wilsonExpect`, `stringTension`, `highTempSum`, `PlaqAdj`, `IsSeed` and `z2Transfer`, and the correlation-decay bounds `connected_bounds` and `connected_le_exp`.
- The open-box statements of §2.4 (the neighbour count and the minimal area of the flat rectangle) are targets of this roadmap; `Suggested.lean` states only the abstract bound.

## References

- E. H. Lieb and D. W. Robinson, *The finite group velocity of quantum spin systems*, Commun. Math. Phys. 28 (1972), no. 3, 251–257, DOI `10.1007/BF01645779`, §3, p. 253.
- B. Nachtergaele and R. Sims, *Lieb-Robinson bounds and the exponential clustering theorem*, Commun. Math. Phys. 265 (2006), 119–130, DOI `10.1007/s00220-006-1556-1`, arXiv `math-ph/0506030`, Theorems 1 and 2.
- M. B. Hastings and T. Koma, *Spectral gap and exponential decay of correlations*, Commun. Math. Phys. 265 (2006), 781–804, DOI `10.1007/s00220-006-0030-4`, arXiv `math-ph/0507008`, Theorems 2.8 and A.2.
- F. J. Wegner, *Duality in generalized Ising models and phase transitions without local order parameters*, J. Math. Phys. 12 (1971), no. 10, 2259–2272, DOI `10.1063/1.1665530`.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), no. 2, 440–471, DOI `10.1016/0003-4916(78)90039-8`.
