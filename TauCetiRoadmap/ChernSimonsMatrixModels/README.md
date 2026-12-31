# Roadmap: Chern–Simons matrix integrals and torus-knot invariants

**Summary.** In three-dimensional Chern–Simons theory on the three-sphere, partition functions and
torus-knot/link Wilson-loop expectation values reduce to finite-dimensional Gaussian matrix
integrals with hyperbolic-sine Vandermonde weights, originally obtained from surgery and
quantum-group invariants by Lawrence–Rozansky and Mariño and derived by localization by
Beasley–Witten, Beasley, and Kapustin–Willett–Yaakov. This roadmap develops the
finite-dimensional theory of these SU(2) and U(N) matrix integrals over both Euclidean real
parameters and rotated steepest-descent contours, evaluates them in closed form without
fractional-power branch cuts, and proves their exact agreement with the Jones, Alexander
(Melvin–Morton–Rozansky), modular (S, T), colored Reshetikhin–Turaev, and sl_N HOMFLY invariants
of torus knots and the Hopf link.

The headline theorems are these.

- *Exact SU(2) Seifert integral, multi-component link insertions, unknot invariance, and mirror
  symmetry.* For integers `p, q ≥ 1`, `d ≥ 1`, colors `n₁, …, n_d ≥ 1`, complex coupling `g_s ≠ 0`,
  and contour angle `θ ∈ ℝ` with `Re(e^(2iθ)/g_s) > 0`, the one-dimensional Seifert partition
  integral `Z_{p,q}(g_s; θ)` and `d`-component Wilson-loop integral `W_{p,q}^{(n₁, …, n_d)}(g_s; θ)`
  are absolutely Lebesgue integrable, `Z_{p,q}(g_s; θ) ≠ 0 ↔ e^{g_s} ≠ 1`, every single-knot unknot
  presentation `(1, q)` or `(p, 1)` evaluates after canonical framing to `[n]_v` at
  `v = e^(-g_s/2)`, and mirror torus knots `T(p, -q)` on the rotated ray `θ + π/2` invert the
  quantum parameter `v ↦ v⁻¹`.
- *Morton's colored torus-knot formula and Laurent polynomiality.* For all `p, q, n ≥ 1`, the
  canonically framed expectation value `⟨W_n(T(p,q))⟩_can(g_s; θ)` equals Morton's finite sum in
  integer powers of `v = e^(-g_s/2)` (avoiding all complex branch cuts), which is unconditionally
  a Laurent polynomial `M̃_{p,q}^{(n)} ∈ ℤ[v, v⁻¹]`. When `gcd(p, q) = 1`, `[n]_v` divides
  `M̃_{p,q}^{(n)}` in `ℤ[v, v⁻¹]`, yielding the reduced colored invariant
  `M̂_{p,q}^{(n)} ∈ ℤ[t, t⁻¹]` at `t = v² = e^(-g_s)`.
- *Equivalence with the Jones polynomial of torus knots.* For coprime `p, q ≥ 1`,
  `Re(e^(2iθ)/g_s) > 0`, and `e^(2 g_s) ≠ 1`, the unknot-normalized fundamental (`n = 2`)
  expectation value equals the Jones polynomial of the closed torus braid `T(p, q)` (and its
  mirror `T(p, -q)` on the rotated ray `θ + π/2`) at `t = e^(-g_s)`, agreeing with both the
  Temperley–Lieb Markov trace (up to the exact sign of the loop value `δ = -[2]_v`) and the
  diagram Jones polynomial. Along the physical steepest-descent ray `g_s = -2πi / (k + 2)`,
  `θ = -π/4` (respectively `+π/4` for `T(p, -q)`), this holds for every integer level `k ≥ 1` at
  `t = e^(2πi/(k+2))`.
- *Melvin–Morton–Rozansky semiclassical limit and Hopf-link modular data.* For coprime `p, q ≥ 1`,
  every complex `u` with `Re(u) > 0`, and any fixed angle `θ ∈ ℝ` with `Re(e^(2iθ)/u) > 0`,

      lim_{n → ∞} Ŵ_{p,q}^{(n)}(u / n; θ) = sinh(pu/2) sinh(qu/2) / (sinh(u/2) sinh(pqu/2))
                                           = 1 / Δ_{T(p,q)}(e^u),

  where `Δ_{T(p,q)}` is the Conway-normalized Alexander polynomial. At `d = 2`, `p = q = 1`, the
  Hopf-link integral `W_{1,1}^{(a+1, b+1)}` at physical level `ℓ = k + 2` matches the unnormalized
  and normalized type-`A₁` modular `S`-matrices (`S_{ab}` and
  `S̃_{ab} = √(2/ℓ) sin((a+1)(b+1)π/ℓ)`) and inverse ribbon twists `T_{aa}`, with exact `S³`
  partition normalization `Z_{1,1}(-2πi / ℓ; -π/4) = -4πi e^(-πi/4) e^(-πi/ℓ) S̃_{00}`.
- *U(N) matrix model, general Schur Wilson loops, colored RT, and sl_N HOMFLY.* For `N, p, q ≥ 1`
  and any Young diagram `λ` with at most `N` rows (`ℓ(λ) ≤ N`), the `N`-dimensional Seifert matrix
  integral `Z_{U(N)}(p, q; g_s; θ)` and general Schur-polynomial Wilson loop
  `W_{U(N)}^λ(p, q; g_s; θ)` evaluate in closed form by the Weyl denominator, Tau Ceti's Andréief
  determinant identity, Tau Ceti's Schur polynomials and Jacobi bialternant formula, and finite
  Adams operations `c_{λ, p}^μ`, with `p ∣ κ_μ` (for the quadratic Casimir `κ_μ`) preserving
  branch-cut-free integer powers of `v = e^(-g_s/2)`. At `N = 2`, center-of-mass separation
  recovers `Z_{p,q}` and (after the exact `U(1)` shift `e^((n-1)²/4 · pq g_s)` on the unframed
  ratio cancels under canonical framing) `⟨W_n(T(p,q))⟩_can` identically for *all* `n ≥ 1`. For
  coprime `p, q ≥ 1`, `N ≥ 2`, and `ℓ(λ) ≤ N - 1`, the unknot-normalized expectation value matches
  the colored Reshetikhin–Turaev invariant at `Q = e^(-g_s)`, and at `λ = (1)` matches the `sl_N`
  specialization of the reduced HOMFLY polynomial of the closed torus braid (and its diagram
  HOMFLY polynomial).

This roadmap builds on Mathlib's complex Gaussian integration, dominated convergence, and Laurent
polynomials, on Tau Ceti's Andréief integration, Schur-polynomial/bialternant, and knot-theory
libraries (braid groups, Temperley–Lieb Jones trace, quantum integers, and reduced HOMFLY
polynomial), and on `GeometricTopology`, `QuantumGroupModularData`, and `DAHAQuantumInvariants`.

Layer 1 develops rotated complex Gaussian contour invariance, the SU(2) Seifert and
multi-component Wilson-loop integrals, nonvanishing criteria, unknot framing invariance, and
mirror symmetry. Layer 2 proves the branch-cut-free Morton evaluation, universal and coprime
reduced Laurent polynomiality, and the coprime fundamental specialization at Euclidean couplings
and physical integer levels. Layer 3 bridges the SU(2) matrix integral to the Jones trace and
diagram Jones polynomial, proves the Melvin–Morton–Rozansky Alexander limit, and connects the Hopf
link and `S³` partition integral to type-`A₁` modular data. Layer 4 evaluates the U(N) Seifert
matrix integral and general Schur-polynomial Wilson loops via Tau Ceti's Andréief and Schur
libraries plus finite Adams operations, proves the all-`n` `U(2) → SU(2)` reduction, and proves
the colored RT and `sl_N` HOMFLY comparisons.

## Conventions

1. **Contour, coupling, variables, and mirror sign.** Fix a coupling `g_s ∈ ℂ×`, integers `p ≥ 1`
   and `q ∈ ℤ \ {0}`, and a contour rotation angle `θ ∈ ℝ` parametrizing the ray `Γ_θ = e^(iθ) ℝ`
   under the strict convergence condition `Re(e^(2iθ)/(pq g_s)) > 0` (equivalently
   `Re(e^(2iθ)/g_s) > 0` when `q ≥ 1`, and `Re(e^(2iθ)/g_s) < 0` when `q ≤ -1`). For fixed `g_s`,
   the admissible rays for `T(p, q)` and its mirror `T(p, -q)` are mutually exclusive and related
   by the quarter-turn `θ ↦ θ + π/2`, which preserves
   `Re(e^(2i(θ + π/2)) / (p(-q)g_s)) = Re(e^(2iθ)/(pq g_s)) > 0`. Set

       v := e^(-g_s/2),     t := v² = e^(-g_s).

   All Laurent-polynomial identities are expressed in integer powers (`zpow`) of `v` or `t`, never
   via complex fractional powers `Complex.cpow`, so every theorem holds without branch-cut
   restrictions on `Im(g_s)`.
2. **Physical integer-level Stokes rays.** At integer level `k ∈ ℕ` (with SU(2) dual Coxeter shift
   `ℓ := k + 2`), take `g_s = -2πi / ℓ` (note that Brini–Eynard–Mariño 2012, arXiv:1105.2012, uses
   the opposite sign `g_s = +2πi / (k + y)`). For positive torus knots `T(p, q)` (`p, q ≥ 1`), take
   `θ = -π/4`, so `e^(2iθ)/g_s = ℓ/(2π) > 0`, giving `v = e^(πi / ℓ)` and `t = e^(2πi / ℓ)`. For
   mirror torus knots `T(p, -q)` (`p, q ≥ 1`) at the same `g_s`, take `θ = +π/4`.
3. **SU(2) Weyl characters and quantum integers.** For `n ∈ ℕ` (dimension of the irreducible
   representation `V_n`, spin `j = (n - 1)/2`; `n = 1` trivial, `n = 2` fundamental), use the
   division-free sums

       χ_n(z) := ∑_{m=0}^{n-1} exp((n - 1 - 2m) z),     [n]_v := ∑_{m=0}^{n-1} v^(2m - (n - 1)).

   Thus `χ₁(z) = 1`, `χ₂(z) = 2 cosh z`, `[1]_v = 1`, and `[2]_v = v + v⁻¹ = 2 cosh(g_s/2)`.
4. **SU(2) Seifert and multi-component Wilson-loop integrals.** Following Mariño (2005) and
   Brini–Eynard–Mariño (2012, eqs. (4.1)–(4.2), p. 19), for `p ≥ 1`, `q ∈ ℤ \ {0}`, and a finite
   list of colors `n = (n₁, …, n_d)` (`d ≥ 1`, `n_r ≥ 1`), define

       Z_{p,q}(g_s; θ)
         := e^(iθ) ∫_{-∞}^{∞} exp(-e^(2iθ) y² / (pq g_s)) · 4 sinh(e^(iθ) y / p) sinh(e^(iθ) y / q) dy,

       W_{p,q}^{(n₁, …, n_d)}(g_s; θ)
         := e^(iθ) ∫_{-∞}^{∞} exp(-e^(2iθ) y² / (pq g_s)) · 4 sinh(e^(iθ) y / p) sinh(e^(iθ) y / q) · ∏_{r=1}^d χ_{n_r}(e^(iθ) y) dy.

   The single-knot case `d = 1` is written `W_{p,q}^{(n)}(g_s; θ)`; the 2-component Hopf link at
   `(p, q) = (1, 1)` with alcove labels `a, b ∈ ℕ` (`n₁ = a + 1`, `n₂ = b + 1`) is
   `W_{1,1}^{(a+1, b+1)}(g_s; θ)`. For a single knot `T(p, q)`, removing the Seifert framing factor
   `e^(pq · C₂(V_n) g_s)` with `C₂(V_n) = (n² - 1)/4` defines

       ⟨W_n(T(p,q))⟩_can(g_s; θ) := exp(-(n² - 1)/4 · pq g_s) · W_{p,q}^{(n)}(g_s; θ) / Z_{p,q}(g_s; θ),

       Ŵ_{p,q}^{(n)}(g_s; θ) := ⟨W_n(T(p,q))⟩_can(g_s; θ) / ⟨W_n(T(1, sgn q))⟩_can(g_s; θ),

   where using `sgn q ∈ {±1}` ensures the unknot denominator converges on the exact same admissible
   ray `θ` for both `q ≥ 1` and `q ≤ -1` (and evaluates identically to `[n]_v = [n]_{v⁻¹}` in both
   cases). For `d ≥ 2` components, removing the product of Seifert self-framing factors
   `∏_{r=1}^d exp((n_r² - 1)/4 · pq g_s)` removes *self*-framing only (leaving mutual linking
   writhe intact; for the Hopf link `H_{a,b}`, this is the standard zero-self-framed link
   normalization matching the modular `S`-matrix). Every theorem dividing by `Z_{p,q}` carries
   `exp g_s ≠ 1`; every theorem dividing by `⟨W_n(T(1, sgn q))⟩_can` carries `[n]_v ≠ 0` (at
   `n = 2`, given `exp g_s ≠ 1`, equivalently `exp (2 * g_s) ≠ 1`).
5. **U(N) Seifert integral and general Schur-polynomial Wilson loops.** Following
   Brini–Eynard–Mariño (2012, eqs. (4.1)–(4.2), p. 19, with opposite sign convention for `g_s`),
   for `N ≥ 1`, `p ≥ 1`, and `q ∈ ℤ \ {0}`, set `a_N := e^(2iθ)/(2pq g_s)` (note
   `a_N = (1/2) a_{SU(2)}` where `a_{SU(2)} = e^(2iθ)/(pq g_s)`) and Weyl vector
   `ρ_i := (N + 1)/2 - i` for `i ∈ {1, …, N}` (`‖ρ‖² = N(N² - 1)/12`; 0-indexed as
   `(N - 1)/2 - i` for `i : Fin N`). Define

       Z_{U(N)}(p, q; g_s; θ)
         := (e^(i N θ) / N!) ∫_{ℝ^N} (∏_{i=1}^N dy_i / (2π)) exp(-a_N ∑_{i=1}^N y_i²)
            · ∏_{1 ≤ i < j ≤ N} 4 sinh(e^(iθ)(y_i - y_j)/(2p)) sinh(e^(iθ)(y_i - y_j)/(2q)).

   A partition of length at most `N` is represented by a Young diagram `λ : YoungDiagram` with
   `λ.colLen 0 ≤ N` (row lengths `λ_i := λ.rowLen i` for `i : Fin N`), with size `|λ| := λ.card`
   and quadratic Casimir invariant

       κ_λ := ∑_{i=0}^{N-1} λ_i (λ_i - 2i - 1) = 2 ∑_{□ ∈ λ} (a'(□) - l'(□)),
       C₂^{U(N)}(λ) := (κ_λ + N |λ|) / 2.

   Its `N`-variable Schur polynomial `s_λ(x₀, …, x_{N-1})` is Tau Ceti's Schur polynomial
   `TauCeti.diagramSchurPoly N ℂ λ` (and `TauCeti.schurPoly` for partitions,
   `TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic`), whose Jacobi bialternant identity
   `s_λ · a_δ = a_{λ+δ}` (`δ_j = N - 1 - j`) is Tau Ceti's theorem
   `TauCeti.diagramSchurPoly_mul_alternant` / `TauCeti.schurPoly_mul_alternant`
   (`TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Bialternant`, with `TauCeti.alternant` and
   `TauCeti.eval_alternant`). The colored U(N) Wilson-loop integral `W_{U(N)}^λ(p, q; g_s; θ)`
   inserts `MvPolynomial.eval (fun r => exp(e^(iθ) y_r)) (TauCeti.diagramSchurPoly N ℂ λ)` into the
   integrand of `Z_{U(N)}`, and the canonically framed expectation value is

       ⟨W_λ^{U(N)}(T(p,q))⟩_can(g_s; θ) := exp(-pq · C₂^{U(N)}(λ) · g_s) · W_{U(N)}^λ(p, q; g_s; θ) / Z_{U(N)}(p, q; g_s; θ).

   At the fundamental diagram `□` (single row of length `1`), `s_□(x) = ∑_r x_r`, `|□| = 1`,
   `κ_□ = 0`, and `C₂^{U(N)}(□) = N/2`.
6. **Tau Ceti knot-theory and modular-data bridges.** In Tau Ceti, `TauCeti.BraidGroup p` is the
   `p`-strand braid group with Artin generators `TauCeti.BraidGroup.sigma (i : Fin (p - 1))`; its
   total space `TauCeti.MarkovBraid` stores `predStrands = p - 1` and
   `braid : BraidGroup (predStrands + 1)`. For `p ≥ 1` and `q ∈ ℤ`, the torus braid on `p` strands
   with `q` twists is `γ_p^q := (σ_0 σ_1 ⋯ σ_{p-2})^q ∈ B_p` (with `γ_1^q = 1 ∈ B_1`; for `q < 0`,
   `γ_p^q` is conjugate via the Garside half-twist `Δ_p` to the mirror braid replacing
   `σ_i ↦ σ_i⁻¹`, so its `jonesTrace` and `reducedHomfly` equal those of `T(p, q)`, the mirror of
   `T(p, |q|)`). At `a = e^(g_s/4)`, Tau Ceti's loop value is
   `TauCeti.TemperleyLieb.jonesDelta a = -(a² + a⁻²) = -[2]_v`, so `TauCeti.MarkovBraid.jonesTrace`
   carries a minus sign relative to `⟨W₂(T(p,q))⟩_can`, while the quotient by `jonesDelta` agrees
   with `Ŵ_{p,q}^{(2)}` with no sign flip. Tau Ceti's `TauCeti.MarkovBraid.reducedHomfly` satisfies
   `a P(L_+) - a⁻¹ P(L_-) = z P(L_0)` with `P(unknot) = 1` (whose skein relation implies the mirror
   symmetry `P_{L̄}(a, z) = P_L(a⁻¹, -z)`); its `sl_N` specialization
   `TauCeti.KnotTheory.homflySpecialization` substitutes `a ↦ q^N`, `z ↦ q - q⁻¹`, and setting
   `q = v⁻¹ = e^(g_s/2)` matches the canonically framed, unknot-normalized fundamental U(N) matrix
   integral identically (with `g_s ↦ -g_s` sending `(a, z) ↦ (a⁻¹, -z)`). For modular data at level
   `k ∈ ℕ` (`ℓ = k + 2`), `QuantumGroupModularData §4.3` defines `Labels k = Fin (k + 1)`,
   `S_{ab} = sin((a+1)(b+1)π/ℓ) / sin(π/ℓ)`, `normalizedS k a b = √(2/ℓ) sin((a+1)(b+1)π/ℓ)`, and
   `inverseTwist k a = exp(-πi a(a+2) / (2ℓ))`.

## Layer 1: Rotated complex Gaussian integrals and the SU(2) Seifert integral

### 1.1 Complex Gaussian integrals on rotated rays

Build a reusable complex Gaussian contour-integral API on top of Mathlib's complex quadratic
Gaussian theorems: consume absolute Lebesgue integrability (`integrable_cexp_quadratic`) and exact
evaluation (`integral_cexp_quadratic`, with `(-a).re < 0`) of `y ↦ exp(-a y² + b y)` for
`Re(a) > 0` from `Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform`,

    ∫_{-∞}^{∞} exp(-a y² + b y) dy = (π / a)^(1/2) · exp(b² / (4a)),

using the principal square root on the open right half-plane `Re(a) > 0`. Prove nonvanishing of the
prefactor, continuity/holomorphicity in `(a, b)`, linearity over finite exponential polynomials
`y ↦ exp(-a y²) ∑_{j ∈ s} c_j exp(b_j y)`, and all three contour-rotation identities for fixed
`g_s ∈ ℂ×`:

1. **Single-integral invariance on connected components:** On any connected component of
   `{θ ∈ ℝ : Re(e^(2iθ)/g_s) > 0}` (intervals of length `π/2` modulo `π`),
   `e^(iθ) ∫_ℝ exp(-e^(2iθ) y²/g_s) ∑_j c_j exp(b_j e^(iθ) y) dy` is constant in `θ`, and shifting
   `θ ↦ θ + π` negates the integral.
2. **Unconditional ratio invariance:** For *any* two admissible angles `θ₁, θ₂ ∈ ℝ` with
   `Re(e^(2iθ_k)/g_s) > 0` (regardless of connected component), the ratio of two rotated
   exponential-polynomial Gaussian integrals (with nonvanishing denominator) is unconditionally
   independent of `θ`.
3. **Mirror quarter-turn symmetry:** Replacing `(g_s, θ) ↦ (-g_s, θ + π/2)` preserves
   `Re(e^(2iθ)/g_s) > 0` and maps `e^(2iθ)/g_s` identically to itself.

*Needs:* Mathlib `MeasureTheory.Integrable`, `integral_gaussian_complex`
(`Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral`), `integrable_cexp_quadratic`, and
`integral_cexp_quadratic` (`Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform`).

**Checks.**
- *Real positive axis.* At `θ = 0`, `a > 0`, `b = 0`, the formula specializes to `√(π / a)` (by
  evaluation).
- *Stokes rays.* At `g_s = -2πi / (k + 2)`, `θ = -π/4` gives `Re(e^(2iθ)/g_s) = (k + 2)/(2π) > 0`,
  and `θ + π/2 = +π/4` gives `Re(e^(2i(θ+π/2))/(-g_s)) = (k + 2)/(2π) > 0` for every `k ∈ ℕ`.
- *Sign flip under `θ ↦ θ + π`.* Shifting `θ` by `π` leaves `a = e^(2iθ)/(pq g_s)` unchanged while
  negating `e^(iθ)`; both `Z_{p,q}` and `W_{p,q}^{(n₁, …, n_d)}` negate, so every ratio `W / Z` is
  unconditionally invariant across all admissible `θ ∈ ℝ`.

### 1.2 The SU(2) Seifert partition integral and multi-component Wilson-loop integrals

Following Lawrence–Rozansky (1999), Mariño (2005, §2), and Brini–Eynard–Mariño (2012,
eqs. (4.1)–(4.2), p. 19), define `su2Character`, `quantumNat` (and prove its bridge
`quantumNat n v = TauCeti.quantumInteger v n` for `v ≠ 0`, `v² ≠ 1`), `su2PartitionIntegral`
(`Z_{p,q}`), and the multi-component `su2MultiWilsonIntegral` (`W_{p,q}^{(n₁, …, n_d)}`, with
single-knot specialization `su2WilsonIntegral` at `d = 1`) for `p ≥ 1`, `q ∈ ℤ \ {0}`, and
`ns : List ℕ`. Whenever `Re(e^(2iθ)/(pq g_s)) > 0`:

1. Prove Lebesgue integrability of the integrands of `Z_{p,q}(g_s; θ)` and
   `W_{p,q}^{(n₁, …, n_d)}(g_s; θ)`.
2. Prove the closed-form partition-integral evaluation, with `a := e^(2iθ)/(pq g_s)`:

       Z_{p,q}(g_s; θ) = 2 e^(iθ) (π / a)^(1/2) exp((p² + q²)/(4pq) · g_s) (e^(g_s/2) - e^(-g_s/2)).

3. Prove the exact nonvanishing criterion: `Z_{p,q}(g_s; θ) ≠ 0 ↔ e^(g_s) ≠ 1`. Deduce in particular
   `Z_{p,q}(g_s; 0) ≠ 0` for all real `g_s > 0` (`q ≥ 1`), and
   `Z_{p,q}(-2πi / (k + 2); -π/4) ≠ 0` for every `k ∈ ℕ` (`q ≥ 1`; and at `θ = +π/4` for `q ≤ -1`).
4. Prove the symmetry `Z_{p,q}(g_s; θ) = Z_{q,p}(g_s; θ)` and
   `W_{p,q}^{(n₁, …, n_d)}(g_s; θ) = W_{q,p}^{(n₁, …, n_d)}(g_s; θ)` (for `p, q ≥ 1`), permutation
   invariance in `(n₁, …, n_d)`, the trivial-representation identity
   `W_{p,q}^{(1)}(g_s; θ) = Z_{p,q}(g_s; θ)` (and dropping any `1` from `ns`), and unconditional
   independence of `W_{p,q}^{(n₁, …, n_d)} / Z_{p,q}` from the admissible contour angle `θ`.

*Needs:* §1.1; Tau Ceti `TauCeti.QuantumGroups.QuantumInteger.Basic`.

**Checks.**
- *Vanishing partition integral at `e^(g_s) = 1`.* At `g_s = 2πi` with `θ = π/4` and `p, q ≥ 1`,
  `Re(e^(2iθ)/(pq g_s)) = 1/(2π pq) > 0` so the integral converges, yet `e^(g_s) = 1` and
  `Z_{p,q}(2πi; π/4) = 0` (confirming `exp g_s ≠ 1` is genuinely necessary).
- *Trivial representation.* For all `p ≥ 1`, `q ∈ ℤ \ {0}`, and `e^(g_s) ≠ 1`,
  `W_{p,q}^{(1)}(g_s; θ) / Z_{p,q}(g_s; θ) = 1`, and
  `W_{p,q}^{(n₁, …, n_d, 1)} = W_{p,q}^{(n₁, …, n_d)}`.

### 1.3 Canonical framing, unknot invariance, and mirror symmetry

Define the canonically framed single-knot expectation value `⟨W_n(T(p,q))⟩_can(g_s; θ)` and the
unknot-normalized invariant `Ŵ_{p,q}^{(n)}(g_s; θ)` (Mariño 2005, §3; Brini–Eynard–Mariño 2012,
§4). Prove:

1. **Exact cancellation of Gaussian prefactors:** For `p ≥ 1`, `q ∈ ℤ \ {0}`, `n ≥ 1`,
   `Re(e^(2iθ)/(pq g_s)) > 0`, and `e^(g_s) ≠ 1`, the common prefactor
   `2 e^(iθ)(π/a)^(1/2) exp((p² + q²)/(4pq) · g_s)` cancels identically from
   `⟨W_n(T(p,q))⟩_can`, leaving a rational function of `v = e^(-g_s/2)` unconditionally independent
   of `θ`.
2. **All Seifert unknot presentations:** For every `q ∈ ℤ \ {0}` and `n ≥ 1` (and symmetrically for
   `(p, 1)` with `p ≥ 1`), prove by telescoping of the finite sum that

       ⟨W_n(T(1, q))⟩_can(g_s; θ) = [n]_v,     ⟨W_n(T(p, 1))⟩_can(g_s; θ) = [n]_v.

   Hence `Ŵ_{1,q}^{(n)}(g_s; θ) = Ŵ_{p,1}^{(n)}(g_s; θ) = 1` whenever `[n]_v ≠ 0`.
3. **Quantum-dimension nonvanishing:** Prove `[n]_v ≠ 0 ↔ e^(n g_s) ≠ 1` (given `e^(g_s) ≠ 1`).
   Specialize to `n = 2` (`[2]_v ≠ 0 ↔ e^(2 g_s) ≠ 1`, holding for all real `g_s > 0` and all
   physical levels `k ≥ 1`) and to the integrable alcove `1 ≤ n ≤ k + 1` at level `k`.
4. **Mirror symmetry for `T(p, -q)`:** For all `p, q, n ≥ 1`, `Re(e^(2iθ)/g_s) > 0`, and
   `e^(g_s) ≠ 1`, prove (noting that both sides share the convergent Gaussian coefficient
   `e^(2i(θ + π/2))/(-pq g_s) = e^(2iθ)/(pq g_s)` with positive real part)

       ⟨W_n(T(p, -q))⟩_can(g_s; θ + π/2) = ⟨W_n(T(p, q))⟩_can(-g_s; θ + π/2),

   and hence `Ŵ_{p, -q}^{(n)}(g_s; θ + π/2) = Ŵ_{p, q}^{(n)}(-g_s; θ + π/2)` whenever `[n]_v ≠ 0`
   (inverting `v ↦ v⁻¹` and `t ↦ t⁻¹`).

*Needs:* §1.2.

**Checks.**
- *Level `k = 0` boundary degeneracy.* At `g_s = -πi`, `θ = -π/4`, `Z_{1,1} ≠ 0` while
  `⟨W₂(T(1,1))⟩_can = [2]_i = i + i⁻¹ = 0`, confirming that `1 ≤ k` (and `exp (2 * g_s) ≠ 1`)
  cannot be dropped at `n = 2`.
- *Unknot at `n = 3`, `q = 5`.* `⟨W₃(T(1, 5))⟩_can(g_s; 0) = v⁻² + 1 + v²` for all real `g_s > 0`.
- *Mirror trefoil at physical level `k = 3`.* At `g_s = -2πi / 5`, `θ = +π/4`,
  `Ŵ_{2, -3}^{(2)}(-2πi / 5; +π/4) = t⁻¹ + t⁻³ - t⁻⁴` (`t = e^(2πi / 5)`), the complex conjugate
  of `Ŵ_{2, 3}^{(2)}(-2πi / 5; -π/4)`.

## Layer 2: Morton's colored torus-knot sum and the Jones specialization

### 2.1 Branch-cut-free evaluation against Morton's finite sum

Following Morton (1995, Theorem 1 / Equation 2) and Rosso–Jones (1993), define Morton's algebraic
torus-knot sum as a Laurent-rational expression in integer powers (`zpow`) of `v ∈ ℂ×` (with
`v² ≠ 1`):

    M_{p,q}^{(n)}(v) := (v - v⁻¹)⁻¹ · ∑_{m=0}^{n-1} v^(pq(n - 1 + 2m(n - 1 - m)))
                          · (v^((p - q)(2m - (n - 1)) + 1) - v^((p + q)(2m - (n - 1)) - 1)).

Prove:

1. **Exact matrix-integral evaluation (Morton 1995, Theorem 1 / Equation 2; Mariño 2005):** For
   all `p, q, n ≥ 1`, `Re(e^(2iθ)/g_s) > 0`, and `e^(g_s) ≠ 1`,

       ⟨W_n(T(p,q))⟩_can(g_s; θ) = M_{p,q}^{(n)}(e^(-g_s/2)),
       ⟨W_n(T(p,-q))⟩_can(g_s; θ + π/2) = M_{p,q}^{(n)}(e^(g_s/2)).

2. **Universal Laurent polynomiality and symmetry:** For **all** `p, q, n ≥ 1` (without requiring
   coprimality), prove `M_{p,q}^{(n)}(v) = M_{q,p}^{(n)}(v)` and prove that `v - v⁻¹` divides the
   numerator in `ℤ[v, v⁻¹]` (every summand vanishes at `v = 1`, and at `v = -1` the two exponents
   differ by `2q(2m - (n - 1)) - 2 ∈ 2ℤ`), yielding a canonical Laurent polynomial
   `M̃_{p,q}^{(n)} ∈ ℤ[v, v⁻¹]` whose evaluation at `e^(-g_s/2)` equals `⟨W_n(T(p,q))⟩_can(g_s; θ)`
   whenever `e^(g_s) ≠ 1`.
3. **Coprime reduced Laurent polynomiality:** For **coprime** `p, q ≥ 1` and all `n ≥ 1`, prove
   that `[n]_v` divides `M̃_{p,q}^{(n)}(v)` in `ℤ[v, v⁻¹]` and that the quotient
   `M̂_{p,q}^{(n)} := M̃_{p,q}^{(n)} / [n]_v` has exclusively even powers of `v`, hence defines a
   canonical Laurent polynomial in `ℤ[t, t⁻¹]` at `t = v² = e^(-g_s)`. Prove divisibility by
   `[n]_v` by verifying vanishing at every `v` whose square `v²` is a primitive `d`-th root of
   unity (`d ∣ n`, `d ≥ 2` — equivalently every primitive `r`-th root of unity with `r ∣ 2n`,
   `r ≥ 3`, covering both `Φ_d` and `Φ_{2d}` for odd `d`) via the Chinese Remainder Theorem when
   `d` shares prime factors with both `p` and `q` (e.g., `p = 2, q = 3, n = 6, d = 6`, where the
   two sub-sums vanish independently).
4. **Color `n = 3` Rosso–Jones cross-check (Rosso–Jones 1993):** Compute
   `M̂_{2,3}^{(3)}(t) = t² + t⁵ - t⁷ + t⁸ - t⁹ - t¹⁰ + t¹¹` (`t = v²`) and verify its agreement
   with Rosso–Jones's Adams-operation formula `t¹²(t⁻⁹ [5]_v - t⁻³ [3]_v + [1]_v) / [3]_v`.

*Needs:* §1.3; Mathlib `LaurentPolynomial`.

**Checks.**
- *Non-coprime counterexample 1 (`T(2,2)`).* At `p = q = 2, n = 2`,
  `M̃_{2,2}^{(2)}(v) = 1 + v² + v⁴ - v⁶ ∈ ℤ[v, v⁻¹]` IS a Laurent polynomial, yet
  `M̃_{2,2}^{(2)}(v)/[2]_v = v(1 + v² + v⁴ - v⁶)/(1 + v²)` has a genuine pole at `v² = -1`
  (`1 - 1 + 1 + 1 = 2 ≠ 0`), confirming that `Nat.Coprime p q` is specifically needed for
  divisibility by `[n]_v` (not by `v - v⁻¹`).
- *Non-coprime counterexample 2 (`T(3,3)`).* At `p = q = 3, n = 2`, `M̃_{3,3}^{(2)}(v)/[2]_v`
  simplifies to `t²(1 + t² - t⁴)`, which evaluates to `1` at `t = 1` rather than `(-2)^(3-1) = 4`
  (the value of the Jones polynomial of a 3-component link at `t = 1`).
- *No branch-cut restriction.* At `p = q = 1, n = 2, g_s = -2πi + 1, θ = 0`, both sides equal
  `e^(-πi + 1/2) + e^(πi - 1/2) = -(e^(1/2) + e^(-1/2))`.

### 2.2 The fundamental specialization for coprime torus knots

Specialize §2.1 to the fundamental representation `n = 2` for coprime `p, q ≥ 1` (Jones 1987,
Proposition 11.9 and Equation 12.1).

1. **Exact polynomial divisibility in `ℤ[t]`:** Prove that for coprime `p, q ≥ 1`, `(p - 1)(q - 1)`
   is even and `1 - t²` divides `1 - t^(p+1) - t^(q+1) + t^(p+q)` in `ℤ[t]`, defining the integral
   polynomial `P^Jones_{p,q} ∈ ℤ[t]` satisfying
   `(1 - t²) P^Jones_{p,q}(t) = t^((p-1)(q-1)/2) (1 - t^(p+1) - t^(q+1) + t^(p+q))`.
2. **Matrix-integral evaluation (positive and mirror; Jones 1987, Proposition 11.9):** For coprime
   `p, q ≥ 1`, `Re(e^(2iθ)/g_s) > 0`, and `e^(2 g_s) ≠ 1`, prove

       Ŵ_{p,q}^{(2)}(g_s; θ) = P^Jones_{p,q}(e^(-g_s))
                              = t^((p-1)(q-1)/2) · (1 - t^(p+1) - t^(q+1) + t^(p+q)) / (1 - t²) |_{t = e^(-g_s)},

   and on the mirror ray `θ + π/2`, `Ŵ_{p,-q}^{(2)}(g_s; θ + π/2) = P^Jones_{p,q}(e^(g_s))`.
3. **Physical-level specialization:** For coprime `p, q ≥ 1` and every integer level `k ≥ 1`,
   deduce

       Ŵ_{p,q}^{(2)}(-2πi / (k + 2); -π/4) = P^Jones_{p,q}(exp(2πi / (k + 2))),
       Ŵ_{p,-q}^{(2)}(-2πi / (k + 2); +π/4) = P^Jones_{p,q}(exp(-2πi / (k + 2))).

*Needs:* §2.1.

**Checks.**
- *Right-handed trefoil.* `P^Jones_{2,3}(t) = t + t³ - t⁴`, separating `T(2,3)` from the unknot
  (`1`) at `g_s = 1` (and at `k = 3`, `t = e^(2πi/5)`).
- *Cinquefoil and `(3,4)` torus knot.* `P^Jones_{2,5}(t) = t² + t⁴ - t⁵ + t⁶ - t⁷` and
  `P^Jones_{3,4}(t) = t³ + t⁵ - t⁸`.

## Layer 3: SU(2) topological and modular bridges

### 3.1 Torus braid closures and comparison with the Jones trace

Connect the fundamental SU(2) matrix integral of Layer 2 directly to Tau Ceti's knot invariants
(Jones 1987; Kauffman 1987; Witten 1989). For `p ≥ 1` and `q ∈ ℤ`, define the torus braid word
`w_{p,q} : TauCeti.BraidWord p` representing `γ_p^q := (σ_0 σ_1 ⋯ σ_{p-2})^q ∈ TauCeti.BraidGroup p`
(empty word when `p = 1`, repeating `(σ_0 σ_1 ⋯ σ_{p-2})` `|q|` times for `q ≥ 0`, and repeating
its reversed formal inverse `(σ_{p-2}⁻¹ ⋯ σ_1⁻¹ σ_0⁻¹)` `|q|` times for `q < 0`, matching
`TauCeti.BraidWord.toBraid_reverse_map_neg` so that `w_{p,q}.toBraid = γ_p^q` in
`TauCeti.BraidGroup p`) and its `TauCeti.MarkovBraid` representative `β_{p,q} = ⟨p - 1, γ_p^q⟩`.

1. **Comparison with Tau Ceti's Temperley–Lieb Jones trace:** Consuming the closed torus-knot
   Jones formula of `GeometricTopology §4.11` together with
   `TauCeti.BraidWord.jonesTrace_toBraid_eq_eval₂_jonesPolynomial`, prove for coprime `p, q ≥ 1`,
   `Re(e^(2iθ)/g_s) > 0`, and `e^(g_s) ≠ 1`:

       ⟨W₂(T(p,q))⟩_can(g_s; θ) = -TauCeti.MarkovBraid.jonesTrace β_{p,q} (exp (g_s / 4)),

   and for the mirror torus knot `T(p, -q)` on the rotated ray `θ + π/2`:

       ⟨W₂(T(p,-q))⟩_can(g_s; θ + π/2) = -TauCeti.MarkovBraid.jonesTrace β_{p,-q} (exp (g_s / 4)).

2. **Comparison with the normalized Jones polynomial:** Adding `e^(2 g_s) ≠ 1`, prove

       Ŵ_{p,q}^{(2)}(g_s; θ)
         = TauCeti.MarkovBraid.jonesTrace β_{p,q} (exp (g_s / 4)) / TauCeti.TemperleyLieb.jonesDelta (exp (g_s / 4))
         = LaurentPolynomial.eval₂ (algebraMap ℤ ℂ) (exp (-g_s / 2)) (w_{p,q}.closure.jonesPolynomial),

   together with its mirror counterpart at `(p, -q)` on `θ + π/2`.
3. **Physical-level bridge:** Specialize (1) and (2) to `g_s = -2πi / (k + 2)`, `θ = -π/4` (and
   `θ = +π/4` for `T(p, -q)`) for all `k ≥ 1`.

*Needs:* §2.2; GeometricTopology §4.11; Tau Ceti `TauCeti.KnotTheory.TemperleyLieb`,
`TauCeti.KnotTheory.BraidWord.Jones`.

**Checks.**
- *Direct trefoil check without `GeometricTopology §4.11`.* On `β_{2,3} = ⟨1, σ_0³⟩`,
  `TauCeti.MarkovBraid.jonesTrace_sigma_pow_three` (and on the diagram side
  `TauCeti.normalizedKauffmanBracket_rightHandedTrefoilPDCode`) gives `t + t³ - t⁴` after dividing
  by `jonesDelta`, agreeing directly with `Ŵ_{2,3}^{(2)}(g_s; θ)` and with
  `-⟨W₂(T(2,3))⟩_can / δ`.
- *Sign check on the unknot.* At `p = q = 1`, `⟨W₂(T(1,1))⟩_can = +[2]_v`, while `jonesTrace`
  gives `jonesDelta (exp (g_s / 4)) = -[2]_v`, verifying the minus sign in (1).

### 3.2 The Melvin–Morton–Rozansky semiclassical limit

Prove the exact Melvin–Morton–Rozansky (MMR) theorem for torus knots directly from the colored
matrix integral and Morton's sum (§2.1; Melvin–Morton 1995; Morton 1995, Theorem 1;
Bar-Natan–Garoufalidis 1996; Rozansky 1998), bridging the large-color semiclassical regime to the
Alexander polynomial of `GeometricTopology §4.11`.

1. **Exact double-scaling limit for all `Re(u) > 0`:** For coprime `p, q ≥ 1`, any complex `u ∈ ℂ`
   with `Re(u) > 0`, and any fixed angle `θ ∈ ℝ` with `Re(e^(2iθ)/u) > 0` (equivalently
   `Re(e^(2iθ)/(u/n)) > 0` for all `n ≥ 1`), prove

       lim_{n → ∞} Ŵ_{p,q}^{(n)}(u / n; θ) = sinh(pu/2) sinh(qu/2) / (sinh(u/2) sinh(pqu/2)).

   Prove this from §2.1 rather than naive integral dominated convergence (whose shifted Gaussian
   creates a non-integrable `y = 0` pole and diverges at `p = 1`): cancelling `(v - v⁻¹)` against
   `(v - v⁻¹)[n]_v = v^n - v^(-n)` and folding `m ↔ n - 1 - m` rewrites `Ŵ_{p,q}^{(n)}(u/n; θ)` as
   a finite sum whose `k`-th term (`0 ≤ k ≤ (n - 1)/2`) decays with exponent
   `-pq Re(u) k(n - 1 - k)/n ≤ -(1/2) pq Re(u)(k - 1)` and is therefore uniformly dominated by the
   convergent geometric series `C ∑_{k ≥ 0} exp(-(1/2) pq Re(u) k)`, so
   `tendsto_tsum_of_dominated_convergence` yields the exact limit across the entire open right
   half-plane `Re(u) > 0`.
2. **Identification with the reciprocal Conway-normalized Alexander polynomial:** Consuming the
   torus-knot Alexander polynomial of `GeometricTopology §4.11` (which is stated there up to units
   `±t^k`), fix its unique Conway normalization
   `Δ_{T(p,q)}(t) = (t^(pq/2) - t^(-pq/2))(t^(1/2) - t^(-1/2)) / ((t^(p/2) - t^(-p/2))(t^(q/2) - t^(-q/2)))`
   satisfying `Δ_{T(p,q)}(t⁻¹) = Δ_{T(p,q)}(t)` and `Δ_{T(p,q)}(1) = 1` (agreeing with the `a = 1`
   specialization of `GeometricTopology §4.6`), and prove that for all coprime `p, q ≥ 1` and
   `Re(u) > 0`,

       lim_{n → ∞} Ŵ_{p,q}^{(n)}(u / n; θ) = 1 / Δ_{T(p,q)}(e^u).

*Needs:* §2.1; GeometricTopology §§4.6, 4.11; Mathlib `tendsto_tsum_of_dominated_convergence`.

**Checks.**
- *Unknot (`p = 1`).* For `p = 1, q ≥ 1`, `Ŵ_{1,q}^{(n)}(u/n; θ) = 1` identically for every
  `n ≥ 1`, and `sinh(u/2) sinh(qu/2) / (sinh(u/2) sinh(qu/2)) = 1 = 1 / Δ_unknot(e^u)`.
- *Trefoil (`T(2,3)`).* `sinh(u) sinh(3u/2) / (sinh(u/2) sinh(3u)) = 1 / (e^u - 1 + e^(-u)) = 1 / Δ_{T(2,3)}(e^u)`,
  which is finite on `Re(u) > 0` and has simple poles on the imaginary axis at `u = ±iπ/3`
  (`Re(u) > 0` is a sufficient convergence region for the dominated-convergence proof, not a sharp
  domain of convergence).
- *Real positive axis.* Taking `θ = 0` and `u > 0` gives the purely Euclidean limit
  `lim_{n → ∞} Ŵ_{p,q}^{(n)}(u/n; 0) = 1 / Δ_{T(p,q)}(e^u)`.

### 3.3 The Hopf link and type-A1 modular data

Specialize the 2-component Seifert integral of §1.2 to the positive Hopf link `(p, q) = (1, 1)`,
`d = 2` (Witten 1989; Mariño 2005), and connect it to the type-`A₁` modular data of
`QuantumGroupModularData §4.3`.

1. **Exact Hopf-link evaluation:** For all `a, b ∈ ℕ` (`n₁ = a + 1`, `n₂ = b + 1`),
   `Re(e^(2iθ)/g_s) > 0`, and `e^(g_s) ≠ 1`, define the zero-self-framed Hopf-link expectation
   value

       ⟨H_{a,b}⟩_can(g_s; θ) := exp(-(a(a+2) + b(b+2))/4 · g_s) · W_{1,1}^{(a+1, b+1)}(g_s; θ) / Z_{1,1}(g_s; θ),

   and prove the closed-form identity

       ⟨H_{a,b}⟩_can(g_s; θ) = sinh((a+1)(b+1) g_s / 2) / sinh(g_s / 2).

2. **Bridge to `QuantumGroupModularData §4.3` at integer level `k ∈ ℕ` (`ℓ = k + 2`):** On the
   physical Stokes ray `g_s = -2πi / ℓ`, `θ = -π/4`, for all alcove labels `a, b ∈ {0, …, k}`
   (`QuantumGroupModularData.Labels k`), prove:
   - `⟨H_{a,b}⟩_can(-2πi / ℓ; -π/4) = sin((a+1)(b+1)π/ℓ) / sin(π/ℓ) = S_{ab} = normalizedS k a b / normalizedS k 0 0`;
   - The Hopf-link Seifert self-framing factor equals the product of inverse twists:
     `exp((a(a+2) + b(b+2))/4 · (-2πi / ℓ)) = inverseTwist k a · inverseTwist k b`;
   - Exact `S³` partition-function and unnormalized Hopf-link normalizations to `normalizedS`:

         Z_{1,1}(-2πi / ℓ; -π/4) = -4πi · e^(-πi/4) · e^(-πi/ℓ) · normalizedS k 0 0,

         W_{1,1}^{(a+1, b+1)}(-2πi / ℓ; -π/4)
           = -4πi · e^(-πi/4) · e^(-πi/ℓ) · (inverseTwist k a) · (inverseTwist k b) · (normalizedS k a b).

Note explicitly: for `d ≥ 2` multi-component torus links, Seifert self-framing removes only the
self-framing of each component and retains mutual linking writhe (for instance, at `a = b = 1`,
`⟨H_{1,1}⟩_can = v⁻³ + v⁻¹ + v + v³`, whereas `TauCeti.MarkovBraid.jonesTrace` on `σ_0²` equals
`+t^(3/2) ⟨H_{1,1}⟩_can` and the diagram Jones polynomial of the positive Hopf link is
`V_{H_+}(t) = -t^(1/2) - t^(5/2) = -t^(3/2) ⟨H_{1,1}⟩_can / [2]_v`, carrying an extra `t^(3/2)`
from linking number `+1`). This section therefore bridges `H_{a,b}` to modular data rather than
asserting a multi-component `jonesTrace` equality.

*Needs:* §1.2; QuantumGroupModularData §4.3.

**Checks.**
- *Unit row (`a = 0`).* `⟨H_{0, b}⟩_can(g_s; θ) = [b + 1]_v`, which at `g_s = -2πi/ℓ` equals
  `d_b = sin((b+1)π/ℓ)/sin(π/ℓ) = S_{0b}` (and `S_{00} = 1`, distinct from
  `normalizedS k 0 0 = √(2/ℓ) sin(π/ℓ)`).
- *Level `k = 0` (`ℓ = 2`).* At `a = b = 0`, `normalizedS 0 0 0 = 1`, `inverseTwist 0 0 = 1`, and
  `Z_{1,1}(-πi; -π/4) = -4πi e^(-πi/4)(-i) = -4π e^(-πi/4)` (verified by direct Gaussian
  integration).

## Layer 4: The U(N) Chern–Simons matrix model, colored RT, and sl_N HOMFLY

### 4.1 Weyl-denominator and Andréief evaluation of the U(N) partition integral

Construct the `N`-dimensional U(N) Seifert matrix integral `Z_{U(N)}(p, q; g_s; θ)` on `ℝ^N` with
`a_N := e^(2iθ) / (2pq g_s)` (`Re(a_N) > 0`), following Brini–Eynard–Mariño (2012, eqs. (4.1)–(4.2),
(4.6)–(4.9), and (4.13), pp. 19–21, with opposite sign convention for `g_s`). Consume Andréief's
integration identity directly from pinned Tau Ceti (`MeasureTheory.integral_det_mul_det` and
`MeasureTheory.integrable_det_mul_det` in `TauCeti.MeasureTheory.Integral.Determinant.Andreief`,
which hold over any `RCLike` field including `ℂ` and are stated by `RandomMatrices §8.2`).

1. **Weyl denominator identity:** Prove the `A_{N-1}` Weyl denominator identity

       ∏_{1 ≤ i < j ≤ N} 2 sinh((u_i - u_j)/2) = ∑_{σ ∈ S_N} sgn(σ) ∏_{i=1}^N exp(ρ_{σ(i)} u_i),
       ρ_i = (N + 1)/2 - i.

2. **Integrability and closed-form evaluation (Brini–Eynard–Mariño 2012, eqs. (4.6)–(4.9), (4.13)):**
   Using (1) and Tau Ceti's `MeasureTheory.integrable_det_mul_det` / `MeasureTheory.integral_det_mul_det`,
   for `N ≥ 1`, `p ≥ 1`, `q ∈ ℤ \ {0}`, and `Re(e^(2iθ)/(pq g_s)) > 0`, prove Lebesgue
   integrability of the integrand of `Z_{U(N)}` on `ℝ^N` and evaluate:

       Z_{U(N)}(p, q; g_s; θ)
         = (e^(iθ) (π / a_N)^(1/2) / (2π))^N · exp((p² + q²)/(2pq) · g_s · ‖ρ‖²)
           · ∏_{1 ≤ i < j ≤ N} 2 sinh((j - i) g_s / 2),

   with `‖ρ‖² = N(N² - 1)/12`. (Note that comparing `(-q, g_s, θ + π/2)` against
   `(q, -g_s, θ + π/2)` preserves `a_N`, the prefactor, and the `‖ρ‖²` exponent identically while
   multiplying the hyperbolic-sine product by `(-1)^(N(N-1)/2)`, which cancels in ratios
   `W_{U(N)}^λ / Z_{U(N)}`.) Deduce the exact nonvanishing criterion:
   `Z_{U(N)}(p, q; g_s; θ) ≠ 0 ↔ ∀ m ∈ {1, …, N - 1}, e^(m g_s) ≠ 1`.
3. **`N = 2` center-of-mass reduction to SU(2):** Under the linear change of variables
   `y₁ = y_cm + x`, `y₂ = y_cm - x` (Jacobian `2`, cancelling `1/2!`), prove

       Z_{U(2)}(p, q; g_s; θ) = (e^(iθ) (π / a_{SU(2)})^(1/2) / (2π)²) · Z_{p,q}(g_s; θ).

*Needs:* §1.2; Tau Ceti `TauCeti.MeasureTheory.Integral.Determinant.Andreief`
(`MeasureTheory.integral_det_mul_det`, `MeasureTheory.integrable_det_mul_det`); Mathlib
`MeasureTheory.integral_prod`, `Matrix.det`, `Equiv.Perm.sign`.

**Checks.**
- *`N = 1` base case.* `Z_{U(1)}(p, q; g_s; θ) = e^(iθ)(π / a₁)^(1/2) / (2π)` with `‖ρ‖² = 0` and
  empty product `1`.
- *`N = 2` factor check.* Comparing the general formula at `N = 2` (`‖ρ‖² = 1/2`,
  `a₂ = (1/2) a_{SU(2)}`) with `Z_{p,q}` confirms the exact factor `a₂⁻¹ = 2 a_{SU(2)}⁻¹` (ruling
  out the `2^(N/2)` mis-scaling of `a₂` vs. `a_{SU(2)}`).

### 4.2 General U(N) Schur-polynomial Wilson loops via finite Adams operations

Develop the colored U(N) Wilson-loop integral `W_{U(N)}^λ(p, q; g_s; θ)` for every Young diagram
`λ` with at most `N` rows (`λ.colLen 0 ≤ N`, i.e., `ℓ(λ) ≤ N`), consuming Tau Ceti's Schur
polynomials (`TauCeti.diagramSchurPoly`, `TauCeti.schurPoly`), alternants (`TauCeti.alternant`,
`TauCeti.eval_alternant`), and Jacobi's bialternant theorem (`TauCeti.diagramSchurPoly_mul_alternant`,
`TauCeti.schurPoly_mul_alternant`), without requiring infinite-variable symmetric functions.

1. **Finite Adams operations and branch-cut-free Casimir divisibility (Brini–Eynard–Mariño 2012,
   eqs. (2.37), (2.43), (4.10)–(4.12), pp. 8–9, 20):** Using Tau Ceti's Schur polynomial `s_λ` and
   Jacobi's bialternant identity `s_λ · a_δ = a_{λ+δ}`, define the finite Adams expansion
   coefficients `c_{λ, p}^μ ∈ ℤ` by

       s_λ(x₀^p, …, x_{N-1}^p) = ∑_{μ ⊢ p|λ|, ℓ(μ) ≤ N} c_{λ, p}^μ · s_μ(x₀, …, x_{N-1})

   (equivalently `a_δ(x) · s_λ(x^p) = ∑_μ c_{λ, p}^μ · a_{μ+δ}(x)`). Prove the elementary
   divisibility lemma: for every `μ` with `c_{λ, p}^μ ≠ 0`,

       p ∣ κ_μ.

   (Proof: every surviving alternant satisfies `μ + ρ = τ(p w + ρ)` for a weight `w ∈ ℤ^N` of
   `V_λ` with `∑ w_i = |λ|` and `τ ∈ S_N`, whence `‖τ(pw + ρ)‖² = ‖pw + ρ‖²` gives
   `κ_μ = ‖μ + ρ‖² - ‖ρ‖² - Np|λ| = p(p‖w‖² + ∑_{i=0}^{N-1} w_i(-2i - 1)) ∈ pℤ`.) Consequently
   `exp((q/(2p)) κ_μ g_s) = v^(-q (κ_μ / p))` is always an integer power (`zpow`) of
   `v = e^(-g_s/2)` with no complex branch cuts.
2. **Exact Rosso–Jones / Mariño matrix-integral evaluation (Brini–Eynard–Mariño 2012,
   eqs. (4.10)–(4.12), p. 20; Stevan 2010):** For all `N, p, q ≥ 1`, `ℓ(λ) ≤ N`,
   `Re(e^(2iθ)/g_s) > 0`, and `∀ m ∈ {1, …, N - 1}, e^(m g_s) ≠ 1`, prove via Tau Ceti's Andréief
   identity (§4.1) and bialternant theorem

       ⟨W_λ^{U(N)}(T(p,q))⟩_can(g_s; θ)
         = v^(pq κ_λ + Nq(p - 1)|λ|)
           · ∑_{μ ⊢ p|λ|, ℓ(μ) ≤ N} c_{λ, p}^μ · v^(-q (κ_μ / p)) · s_μ(e^(ρ_0 g_s), …, e^(ρ_{N-1} g_s)),

   together with the mirror identity
   `⟨W_λ^{U(N)}(T(p,-q))⟩_can(g_s; θ + π/2) = ⟨W_λ^{U(N)}(T(p,q))⟩_can(-g_s; θ + π/2)`.
3. **All-`n` `U(2) → SU(2)` center-of-mass reduction:** At `N = 2` and single-row diagram
   `λ = (n - 1)` (`n ≥ 1`, where `C₂^{U(2)}((n-1)) = n(n-1)/2 = C₂^{SU(2)}(V_n) + (n-1)²/4`),
   prove

       W_{U(2)}^{(n-1)}(p, q; g_s; θ) / Z_{U(2)}(p, q; g_s; θ)
         = exp(+(n - 1)²/4 · pq g_s) · W_{p,q}^{(n)}(g_s; θ) / Z_{p,q}(g_s; θ),

   so that `⟨W_{(n-1)}^{U(2)}(T(p,q))⟩_can(g_s; θ) = ⟨W_n(T(p,q))⟩_can(g_s; θ)` for **every**
   `n ≥ 1`.
4. **Colored unknot evaluation and fundamental Weyl-ratio corollary:** Prove
   `⟨W_λ^{U(N)}(T(1, q))⟩_can(g_s; θ) = s_λ(e^(ρ_0 g_s), …, e^(ρ_{N-1} g_s)) = dim_v(V_λ)` for all
   `N, q ≥ 1` and `ℓ(λ) ≤ N`. Specializing to `λ = □` (where `s_□(x) = ∑_r x_r` and `c_{□, p}^μ` is
   supported on hooks), deduce the direct Weyl-ratio closed form

       ⟨W_□^{U(N)}(T(p,q))⟩_can(g_s; θ)
         = exp(-(N - 1)/2 · pq g_s) · ∑_{r=0}^{N-1} exp(q g_s ρ_r) · ∏_{j ≠ r} sinh((j - r + p) g_s / 2) / sinh((j - r) g_s / 2),

   and `⟨W_□^{U(N)}(T(1, q))⟩_can(g_s; θ) = [N]_v`.

*Needs:* §4.1, §1.3; Tau Ceti `TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic`
(`TauCeti.diagramSchurPoly`, `TauCeti.schurPoly`),
`TauCeti.RingTheory.MvPolynomial.Symmetric.Alternant` (`TauCeti.alternant`,
`TauCeti.eval_alternant`), `TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Bialternant`
(`TauCeti.diagramSchurPoly_mul_alternant`, `TauCeti.schurPoly_mul_alternant`); Mathlib
`MvPolynomial`, `Matrix.det`.

**Checks.**
- *`N = 1` abelian Wilson loop.* At `N = 1`, `λ = (k)`, `C₂^{U(1)}((k)) = k²/2`, and
  `⟨W_{(k)}^{U(1)}(T(p,q))⟩_can = 1` for all `p, q ≥ 1` and `k ∈ ℕ`.
- *`N = 2`, `n = 3` (`λ = (2)`) on `T(2,3)`.* `C₂^{U(2)}((2)) = 3`, U(1) shift is `e^(pq g_s)`,
  and `⟨W_{(2)}^{U(2)}(T(2,3))⟩_can` equals `M̃_{2,3}^{(3)}(e^(-g_s/2))`.
- *Fundamental `T(2,3)` at `N = 3`.* Dividing `⟨W_□^{U(3)}(T(2,3))⟩_can` by `[3]_v` gives
  `t³(t + t⁻¹) - t⁶ = t² + t⁴ - t⁶` at `t = e^(-g_s)` (with the `r = 2` term vanishing
  identically).
- *Symmetric square `λ = (2)` at `N = 3`, `p = 2`.* All 3 surviving partitions
  `μ ∈ {(4), (2,2), (3,1)}` satisfy `2 ∣ κ_μ` (`κ = 12, 0, 4`, with Adams coefficients
  `+1, +1, -1`).

### 4.3 Bridges to colored RT and reduced HOMFLY at sl_N specializations

Connect the colored U(N) matrix integral of §4.2 to `DAHAQuantumInvariants §2.3` (`RT_red`;
Rosso–Jones 1993; Lin–Zheng 2010, Theorem 5.1; Stevan 2010) and to Tau Ceti's reduced HOMFLY
polynomial `TauCeti.MarkovBraid.reducedHomfly` via `GeometricTopology §4.6`.

1. **Colored Reshetikhin–Turaev comparison (`DAHAQuantumInvariants §2.3`):** For coprime
   `p, q ≥ 1`, `N ≥ 2`, any Young diagram `λ` with `ℓ(λ) ≤ N - 1` (`λ.colLen 0 ≤ N - 1`),
   `Re(e^(2iθ)/g_s) > 0`, `∀ m ∈ {1, …, N - 1}, e^(m g_s) ≠ 1`, and
   `s_λ(e^(ρ_0 g_s), …, e^(ρ_{N-1} g_s)) ≠ 0`, define the unknot-normalized colored invariant

       Ŵ_{U(N)}^λ(p, q; g_s; θ) := ⟨W_λ^{U(N)}(T(p,q))⟩_can(g_s; θ) / s_λ(e^(ρ_0 g_s), …, e^(ρ_{N-1} g_s)).

   Consuming the closed colored torus-knot RT formula of `DAHAQuantumInvariants §2.3`, prove that
   `Ŵ_{U(N)}^λ(p, q; g_s; θ)` equals `RT_red(T(p,q), V_λ)` evaluated at `Q = e^(-g_s)` (noting
   that the SU(N) vs. U(N) ribbon-twist shift `|λ|²/N` cancels identically because
   `|μ|²/(pN) = p|λ|²/N`, and that shifting `λ` by adding `c` full columns of height `N` leaves
   the canonically framed `⟨W_λ^{U(N)}⟩_can` and `Ŵ_{U(N)}^λ` strictly invariant — only the
   unframed ratio `W_{U(N)}^λ / Z_{U(N)}` carries a U(1) determinant shift).
2. **Uncolored `sl_N` reduced HOMFLY comparison (`DAHAQuantumInvariants §2.3` + `GeometricTopology §4.6` + pinned Tau Ceti):**
   Specialize (1) to `λ = □` (requiring `∀ m ∈ {1, …, N}, e^(m g_s) ≠ 1` so `[N]_v ≠ 0`).
   `DAHAQuantumInvariants §2.3` already owns the `λ = (1)` uncolored topological comparison of
   `RT_red(T(p,q), V_□)` via `TauCeti.KnotTheory.jimboWeightedTrace` and `GeometricTopology §4.11`.
   Consume that comparison together with Tau Ceti's pinned braid-level identification
   `TauCeti.MarkovBraid.homflySpecialization_reducedHomfly` /
   `eval₂_reducedHomfly_eq_eval₂_jimboReducedLaurent` (and `GeometricTopology §4.6`'s diagram-HOMFLY
   bridge via `homflySpecialization_jointly_injective`) to deduce that
   `Ŵ_{U(N)}^□(p, q; g_s; θ)` equals the evaluation of `TauCeti.MarkovBraid.reducedHomfly ℚ β_{p,q}`
   at `a = e^(N g_s / 2)`, `z = e^(g_s / 2) - e^(-g_s / 2)`. Own proving the braid-inversion mirror
   relation `(a, z) ↦ (a⁻¹, -z)` for `reducedHomfly` via `TauCeti.MarkovBraid.eq_of_skein`
   (`TauCeti.KnotTheory.Markov.Skein`), and deduce the corresponding mirror identity on `θ + π/2`
   identifying `Ŵ_{U(N)}^□(p, -q; g_s; θ + π/2)` with `TauCeti.MarkovBraid.reducedHomfly ℚ β_{p,-q}`
   at the same `(a, z)`.
3. **`N = 2` consistency:** Verify that setting `N = 2`, `λ = □` recovers §3.1 via
   `TauCeti.MarkovBraid.jonesDelta_mul_eval₂_reducedHomfly_jones` (noting explicitly that at
   `A = e^(g_s/4)`, `jonesDelta_mul_eval₂_reducedHomfly_jones` evaluates `reducedHomfly` at
   `a = A⁴ = e^(g_s)` and `z = A⁻² - A² = -(e^(g_s/2) - e^(-g_s/2))`, which agrees with `+z` on
   coprime torus knots precisely because a 1-component knot has exclusively even powers of `z` in
   `reducedHomfly`).

*Needs:* §4.2, §3.1; DAHAQuantumInvariants §2.3; GeometricTopology §4.6; Tau Ceti
`TauCeti.KnotTheory.Homfly.Reduced`, `TauCeti.KnotTheory.Homfly.Specialization`,
`TauCeti.KnotTheory.Homfly.Jones`, `TauCeti.KnotTheory.Jimbo.ReducedTrace`,
`TauCeti.KnotTheory.Markov.Skein`.

**Checks.**
- *Trefoil HOMFLY for all `N ≥ 2`.* Evaluating `reducedHomfly` of `T(2,3)`
  (`a⁻²(2 + z²) - a⁻⁴`) at `a = q^N`, `z = q - q⁻¹` with `q = e^(g_s/2)` gives
  `t^N(t + t⁻¹) - t^(2N)` (`t = e^(-g_s)`), matching §4.2 at `N = 2` (`t + t³ - t⁴`) and `N = 3`
  (`t² + t⁴ - t⁶`), while mirror `T(2, -3)` gives `t^(-N)(t + t⁻¹) - t^(-2N)` under
  `(a, z) ↦ (a⁻¹, -z)`.
- *Colored `N = 3`, `λ = (2)` on `T(2,3)`.* Evaluating §4.2's Adams sum and
  `DAHAQuantumInvariants §2.3`'s `RT_red` at `Q = e^(-g_s)` gives the same value.

## Scope and ownership

- **Explicit boundary with physical QFT derivations.** This roadmap formalizes the
  *finite-dimensional* Gaussian matrix integrals on `S³`, their analytic continuation along rotated
  rays, and their exact identities with Morton's formula, the Jones and Alexander polynomials,
  type-`A₁` modular data, colored Reshetikhin–Turaev invariants, and `sl_N` HOMFLY polynomials.
  It does **not** formalize:
  - the infinite-dimensional Chern–Simons functional path integral on `S³` (Witten 1989);
  - infinite-dimensional non-abelian or supersymmetric localization reducing the path integral to
    the Cartan matrix integral (Beasley–Witten 2005, Kapustin–Willett–Yaakov 2010, Beasley 2013);
  - infinite-dimensional Morse/Lefschetz-thimble decomposition of the Chern–Simons functional
    (Witten 2011);
  - large-`N` 't Hooft spectral curves and Eynard–Orantin topological recursion
    (Brini–Eynard–Mariño 2012).
- **Out of scope.** Two natural extensions lie outside this roadmap to keep the focus on torus
  knots and links in `S³`:
  - *Stieltjes–Wigert orthogonal polynomials and log-normal random-matrix ensembles* (applicable
    only to the unknot `(1, 1)` at real `g_s > 0`, involving moment-indeterminacy subtleties and
    bridging `SpecialFunctionsOrthogonalPolynomialsGeneral` and `RandomMatrices`).
  - *Seifert manifold quantum invariants* (lens spaces `L(p, 1)`, 3-fiber Seifert homology spheres
    `Σ(p₁, p₂, p₃)`, Mordell integrals with `sinh(y)` denominators, false theta functions, and
    GPPV `Ẑ` `q`-series).
- **Non-overlap with existing roadmaps and Tau Ceti.**
  - `GeometricTopology §§4.6, 4.11` owns smooth torus knots `TauCeti.torusKnot`, their ambient
    isotopy with closed braids, the closed torus-knot Jones and Alexander polynomials (§4.11), and
    the `homflySpecialization` / `jimboWeightedTrace` identification (§4.6); Layer 3 and §4.3
    consume these rather than reproving them.
  - `QuantumGroupModularData §4.3` owns the categorical construction and modular identities of the
    type-`A₁` matrices `normalizedS` and `inverseTwist`; §3.3 proves only that the Hopf-link and
    `S³` Seifert Gaussian integrals evaluate to them.
  - `DAHAQuantumInvariants §2.3` owns the quantum-group/Hecke construction of colored torus-knot
    Reshetikhin–Turaev invariants `RT_red` and its `λ = (1)` uncolored topological comparison;
    §4.2 evaluates the U(N) matrix integral into the finite Adams sum and §4.3 bridges that sum to
    `RT_red` and `reducedHomfly`.
  - Andréief's identity (`MeasureTheory.integral_det_mul_det`, stated by `RandomMatrices §8.2`)
    and `N`-variable Schur polynomials with Jacobi's bialternant formula
    (`TauCeti.diagramSchurPoly`, `TauCeti.schurPoly`, `TauCeti.diagramSchurPoly_mul_alternant`)
    are taken directly from pinned Tau Ceti rather than re-proved here.

## Exact supplier contracts

### From Mathlib

- `Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral` and
  `Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform`: complex Gaussian integration
  `integral_gaussian_complex`, `integrable_cexp_quadratic`, `integral_cexp_quadratic`, and
  `MeasureTheory.Integrable`.
- `Mathlib.Analysis.Normed.Group.Tannery`: root-namespace `tendsto_tsum_of_dominated_convergence`
  for dominated convergence of series in the Melvin–Morton–Rozansky limit (§3.2).
- `Mathlib.Algebra.Polynomial.Laurent` and `Mathlib.Algebra.MvPolynomial.Basic`:
  `LaurentPolynomial`, `LaurentPolynomial.eval₂`, and `MvPolynomial.eval`.
- `Mathlib.LinearAlgebra.Matrix.Determinant.Basic` and `Mathlib.GroupTheory.Perm.Sign`:
  determinants and permutation signs for the Weyl denominator and Adams identities.

### From Tau Ceti

- `TauCeti.MeasureTheory.Integral.Determinant.Andreief`: `MeasureTheory.integral_det_mul_det` and
  `MeasureTheory.integrable_det_mul_det`, consumed in §§4.1–4.2.
- `TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic`,
  `TauCeti.RingTheory.MvPolynomial.Symmetric.Alternant`, and
  `TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Bialternant`: `TauCeti.diagramSchurPoly`,
  `TauCeti.schurPoly`, `TauCeti.alternant`, `TauCeti.eval_alternant`,
  `TauCeti.diagramSchurPoly_mul_alternant`, and `TauCeti.schurPoly_mul_alternant`, consumed in
  §§4.2–4.3.
- `TauCeti.QuantumGroups.QuantumInteger.Basic`: `TauCeti.quantumInteger`, bridged to the
  division-free `quantumNat`.
- `TauCeti.GroupTheory.SpecificGroups.Braid.Basic` and `TauCeti.GroupTheory.SpecificGroups.Braid.Word`:
  `TauCeti.BraidGroup`, `TauCeti.BraidGroup.sigma`, `TauCeti.BraidWord`, and
  `TauCeti.BraidWord.toBraid_reverse_map_neg`.
- `TauCeti.KnotTheory.BraidWord.PDCode`: braid-word closure `TauCeti.BraidWord.closure`.
- `TauCeti.KnotTheory.Markov.Basic` and `TauCeti.KnotTheory.Markov.Skein`: `TauCeti.MarkovBraid`
  and `TauCeti.MarkovBraid.eq_of_skein`.
- `TauCeti.KnotTheory.TemperleyLieb`: `TauCeti.TemperleyLieb.jonesDelta`,
  `TauCeti.MarkovBraid.jonesTrace`, and `TauCeti.MarkovBraid.jonesTrace_sigma_pow_three`.
- `TauCeti.KnotTheory.BraidWord.Jones`, `TauCeti.KnotTheory.PDCode.Jones.Basic`, and
  `TauCeti.KnotTheory.PDCode.Trefoil`: `TauCeti.BraidWord.jonesTrace_toBraid_eq_eval₂_jonesPolynomial`,
  `jonesPolynomial`, and `TauCeti.normalizedKauffmanBracket_rightHandedTrefoilPDCode`.
- `TauCeti.KnotTheory.Jimbo.ReducedTrace`, `TauCeti.KnotTheory.Homfly.Reduced`,
  `TauCeti.KnotTheory.Homfly.Specialization`, and `TauCeti.KnotTheory.Homfly.Jones`:
  `TauCeti.MarkovBraid.jimboReducedTrace`, `TauCeti.MarkovBraid.jimboReducedLaurent`,
  `TauCeti.MarkovBraid.reducedHomfly`, `TauCeti.KnotTheory.homflySpecialization`,
  `TauCeti.KnotTheory.homflySpecialization_jointly_injective`,
  `TauCeti.MarkovBraid.homflySpecialization_reducedHomfly`,
  `TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_eval₂_jimboReducedLaurent`,
  and `TauCeti.MarkovBraid.jonesDelta_mul_eval₂_reducedHomfly_jones`.

### From GeometricTopology

- `GeometricTopology §4.6`: identification of the diagram HOMFLY polynomial on oriented PD-codes
  with `jimboWeightedTrace` at all `sl_N` specializations `homflySpecialization` (which, combined
  with Tau Ceti's `homflySpecialization_reducedHomfly` and
  `homflySpecialization_jointly_injective`, bridges diagram HOMFLY to `reducedHomfly`, and whose
  `a = 1` specialization gives the Conway-normalized Alexander polynomial), consumed in §§3.2 and
  4.3.
- `GeometricTopology §4.11`: closed torus-knot Jones polynomial formula
  `(1 - t²) V_{T(p,q)}(t) = t^((p-1)(q-1)/2) (1 - t^(p+1) - t^(q+1) + t^(p+q))` and torus-knot
  Alexander polynomial (up to units `±t^k`; Conway normalization is fixed in §3.2) for coprime
  `p, q ≥ 1` on the closure of the torus braid `γ_p^q`, consumed in §§3.1–3.2.

### From QuantumGroupModularData

- `QuantumGroupModularData §4.3`: type-`A₁` finite modular data at level `k ∈ ℕ` (`ℓ = k + 2`):
  `Labels k`, `S_{ab} = sin((a+1)(b+1)π/ℓ)/sin(π/ℓ)`,
  `normalizedS k a b = √(2/ℓ) sin((a+1)(b+1)π/ℓ)`, and
  `inverseTwist k a = exp(-πi a(a+2) / (2ℓ))`, consumed in §3.3.

### From DAHAQuantumInvariants

- `DAHAQuantumInvariants §2.3`: closed colored Reshetikhin–Turaev torus-knot formula
  `RT_red(T(p,q), V_λ)` for coprime `p, q ≥ 1`, `N ≥ 2`, and `ℓ(λ) ≤ N - 1`, together with its
  `λ = (1)` uncolored topological comparison (consuming `GeometricTopology §4.11` and
  `TauCeti.KnotTheory.jimboWeightedTrace`), consumed in §4.3.

## References

- V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*,
  Ann. of Math. **126** (1987), 335–388 (Proposition 11.9, Equation 12.1).
- L. H. Kauffman, *State models and the Jones polynomial*, Topology **26** (1987), 395–407.
- E. Witten, *Quantum field theory and the Jones polynomial*, Commun. Math. Phys. **121** (1989),
  351–399.
- N. Reshetikhin and V. G. Turaev, *Invariants of 3-manifolds via link polynomials and quantum
  groups*, Invent. Math. **103** (1991), 547–597.
- M. Rosso and V. F. R. Jones, *On the invariants of torus knots derived from quantum groups*,
  J. Knot Theory Ramifications **2** (1993), 97–112.
- P. M. Melvin and H. R. Morton, *The coloured Jones function*,
  Commun. Math. Phys. **169** (1995), 501–520.
- H. R. Morton, *The coloured Jones function and Alexander polynomial for torus knots*,
  Math. Proc. Camb. Phil. Soc. **117** (1995), 129–135 (Theorem 1 / Equation 2).
- D. Bar-Natan and S. Garoufalidis, *On the Melvin–Morton–Rozansky conjecture*, Invent. Math.
  **125** (1996), 103–133.
- L. Rozansky, *The universal R-matrix, Burau representation, and the Melvin–Morton expansion of
  the colored Jones polynomial*, Adv. Math. **134** (1998), 1–31 (`arXiv:q-alg/9604005`).
- R. Lawrence and L. Rozansky, *Witten–Reshetikhin–Turaev invariants of Seifert manifolds*,
  Commun. Math. Phys. **205** (1999), 287–314.
- M. Mariño, *Chern–Simons theory, matrix integrals, and perturbative three-manifold invariants*,
  Commun. Math. Phys. **253** (2005), 25–49 (`arXiv:hep-th/0207096`).
- C. Beasley and E. Witten, *Non-Abelian localization for Chern–Simons theory*,
  J. Diff. Geom. **70** (2005), 183–323 (`arXiv:hep-th/0503126`).
- X.-S. Lin and H. Zheng, *On the Hecke algebras and the colored HOMFLY polynomial*, Trans. Amer.
  Math. Soc. **362** (2010), 1–18 (`arXiv:math/0601267`).
- A. Kapustin, B. Willett, and I. Yaakov, *Exact results for Wilson loops in superconformal
  Chern–Simons theories with matter*, JHEP **1003** (2010), 089 (`arXiv:0909.4559`).
- C. Beasley, *Localization for Wilson loops in Chern–Simons theory*,
  Adv. Theor. Math. Phys. **17** (2013), 1–240 (`arXiv:0911.2687`).
- E. Witten, *Analytic continuation of Chern–Simons theory*,
  AMS/IP Stud. Adv. Math. **50** (2011), 347–446 (`arXiv:1001.2933`).
- S. Stevan, *Chern–Simons invariants of torus links*,
  Ann. Henri Poincaré **11** (2010), 1201–1224 (`arXiv:1003.2861`).
- A. Brini, B. Eynard, and M. Mariño, *Torus knots and mirror symmetry*,
  Ann. Henri Poincaré **13** (2012), 1873–1910 (`arXiv:1105.2012`).
