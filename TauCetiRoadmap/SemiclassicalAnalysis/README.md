# Roadmap: semiclassical analysis

**Summary.** Semiclassical analysis studies operators that depend on a small parameter h > 0, the
Planck constant, in the limit h → 0, and relates them to Hamiltonian dynamics on phase space
T*ℝⁿ = ℝⁿ × ℝⁿ. This roadmap builds the Weyl calculus with an explicit h on ℝⁿ and the analysis of Lagrangian (WKB) states, the Maslov correction and
spectral asymptotics that rest on it. Its objects are families of symbols a(x, ξ; h) in classes
S_δ(m) defined by an order function m, their Weyl quantizations

    a^w(x, hD) u(x) = (2πh)^{−n} ∫∫ e^{i⟨x − y, ξ⟩/h} a((x + y)/2, ξ) u(y) dy dξ,

Schrödinger operators P(h) = −h²Δ + V with confining potentials, semiclassical defect measures,
oscillatory integrals with nondegenerate phase functions, and the Lagrangian states they define.

The headline theorems are these.

- **The symbol calculus.** For a ∈ S_δ(m₁), b ∈ S_δ(m₂) and 0 ≤ δ ≤ 1/2, a^w b^w = (a # b)^w
  with a # b ∈ S_δ(m₁m₂) given by the Moyal expansion a # b = ab + (h/2i){a, b} + ⋯, the
  remainder after N terms lying in h^{N(1−2δ)} S_δ(m₁m₂). For a ∈ S_δ(1) the operator norm of
  a^w on L² is bounded uniformly in h (Calderón–Vaillancourt), and ‖a^w‖ ≤ sup |a| + O(h^{1/2})
  for a ∈ S(1). For real a ∈ S(1) with a ≥ 0, ⟨a^w u, u⟩ ≥ −Ch‖u‖² (sharp Gårding).
- **Functional calculus and Weyl's law.** For P(h) = −h²Δ + V with V smooth, of polynomial growth
  and bounded below by c⟨x⟩^k (k > 0) outside a ball, P(h) is essentially self-adjoint on Schwartz
  space with discrete spectrum; for f ∈ C_c^∞(ℝ) the operator f(P(h)) is the Weyl quantization of
  a symbol f(|ξ|² + V) + h² S, and the number of eigenvalues in [a, b] is
  (2πh)^{−n} (|{a ≤ |ξ|² + V(x) ≤ b}| + o(1)).
- **Egorov's theorem.** For a ∈ C_c^∞(ℝ^{2n}) and κ_t the Hamiltonian flow of p = |ξ|² + V,
  e^{itP/h} a^w e^{−itP/h} = (a ∘ κ_t)^w + O(h) in operator norm, uniformly for |t| ≤ T.
- **Semiclassical measures.** Every family u(h) bounded in L² has, along a subsequence h_j → 0,
  a Radon measure μ on ℝ^{2n} with ⟨a^w u, u⟩ → ∫ a dμ for every a ∈ C_c^∞; if ‖P u‖ = o(1) then
  μ is carried by p⁻¹(0), and if ‖P u‖ = o(h) then μ is invariant under the Hamiltonian flow.
- **Stationary phase with clean critical manifolds** and amplitudes in symbol classes, extending
  the nondegenerate stationary phase of AsymptoticExpansions.
- **Lagrangian states and Bohr–Sommerfeld.** Oscillatory integrals with nondegenerate phase
  functions define states attached to a Lagrangian submanifold Λ, with iterated regularity
  ‖b₁^w ⋯ b_k^w u‖ = O(h^k) for symbols vanishing on Λ, principal symbols, and the transport
  equation as a Lie derivative of half-densities. If Λ is a compact connected Lagrangian
  submanifold of p⁻¹(E) carrying an invariant density and h satisfies the Maslov quantization
  condition (2πh)⁻¹ ∮_γ ξ dx + μ(γ)/4 ∈ ℤ for every loop γ in Λ, there is a normalized state u
  with ‖(P − E)u‖ = O(h²). For the harmonic oscillator this gives its exact eigenvalues
  h(2k + 1).
- **The Morse index along a trajectory** equals minus the Maslov index of the vertical Lagrangian
  transported by the linearized flow, minus n/2; and the low-lying eigenvalues of −h²Δ + V near
  nondegenerate wells are h times the eigenvalues of the harmonic approximation, up to O(h^{6/5}).

The roadmap builds on [AsymptoticExpansions](../AsymptoticExpansions/README.md), which supplies
nondegenerate stationary phase with parameters; on
[TimeFrequencyAnalysis](../TimeFrequencyAnalysis/README.md), whose h-free Weyl correspondence and
Hilbert–Schmidt Plancherel theorem become the h = 1 case after rescaling; on
[SchrodingerOperatorsAndSpectralTypes](../SchrodingerOperatorsAndSpectralTypes/README.md) for the
min–max principle; on [GeometricQuantization](../GeometricQuantization/README.md) for the
half-density bundle; and on Tau Ceti's classical pseudodifferential calculus, Hamiltonian flows,
Morse–Bott normal forms and Maslov indices.

Layer 1 sets up order functions, the symbol classes and the quantizations on Schwartz space.
Layer 2 is the calculus: composition, L² bounds, ellipticity and Beals' theorem, and the Gårding
inequalities. Layer 3 realizes Schrödinger operators and elliptic symbols as self-adjoint operators
and builds the Helffer–Sjöstrand functional calculus and the trace formula. Layer 4 is propagation:
Hamiltonian flows of symbols and Egorov's theorem. Layer 5 is semiclassical defect measures and the
semiclassical wavefront set. Layer 6 adds stationary phase with symbol amplitudes and Morse–Bott
phases, and the Morse index theorem in Maslov form. Layer 7 is Lagrangian states: WKB states and
transport, oscillatory integrals, the Maslov index and Bohr–Sommerfeld quasimodes. Layer 8 is
spectral asymptotics: Weyl's law and the harmonic approximation. Layer 9 quantizes canonical
transformations.

## Conventions

**Space and parameter.** n ≥ 1, ℝⁿ is `EuclideanSpace ℝ (Fin n)` with Lebesgue measure, and phase
space is ℝ^{2n} = ℝⁿ × ℝⁿ with points z = (x, ξ). The parameter h ranges over (0, h₀] for some
h₀ ∈ (0, 1]; a *family* is a function of h, and *uniform* means with constants independent of h.
Statements "for h small" mean for 0 < h ≤ h₁ with some h₁ > 0. ⟨z⟩ = (1 + |z|²)^{1/2}.

**Symplectic form and Hamiltonian flows.** ω is Tau Ceti's `TauCeti.stdSymplecticForm`
on ℝⁿ × ℝⁿ, ω((x, ξ), (y, η)) = ⟨x, η⟩ − ⟨ξ, y⟩, that is Σ dx_j ∧ dξ_j. The Hamiltonian vector
field of p is defined by ω(H_p, ·) = dp, Tau Ceti's `TauCeti.SymplecticForm.hamiltonianVectorField`,
so H_p = ⟨∂_ξ p, ∂_x⟩ − ⟨∂_x p, ∂_ξ⟩, Zworski's H_p (Zworski, §2.2, p. 20). The Poisson bracket is
{p, q} = H_p q = ⟨∂_ξ p, ∂_x q⟩ − ⟨∂_x p, ∂_ξ q⟩, Zworski's. Tau Ceti's
`TauCeti.SymplecticForm.poissonBracket ω F G` is dF(X_G), so {p, q} is
`ω.poissonBracket q p` (`poissonBracket_eq_stdSymplecticForm`); SymplecticGeometry's bracket
df(X_g) is likewise {g, f} here. κ_t = exp(tH_p) is the flow. Hamilton's equations read
ẋ = ∂_ξ p, ξ̇ = −∂_x p; for p = x² + ξ² on ℝ² the flow turns clockwise in the (x, ξ)-plane.

**Fourier transform and quantization.** D = −i∂. The semiclassical Fourier transform is
F_h u(ξ) = ∫ e^{−i⟨x, ξ⟩/h} u(x) dx; in terms of Mathlib's `𝓕` (with e^{−2πi⟨x, ζ⟩}) it is
F_h u(ξ) = 𝓕u(ξ/(2πh)). For 0 ≤ t ≤ 1,

    Op_t(a) u(x) = (2πh)^{−n} ∫∫ e^{i⟨x − y, ξ⟩/h} a(t x + (1 − t) y, ξ) u(y) dy dξ,

so Op_1(a) = a(x, hD) is the standard (left) quantization and Op_{1/2}(a) = a^w(x, hD) the Weyl
quantization (Zworski, (4.1.1)–(4.1.4), p. 56). Two comparisons fix the normalizations. Tau Ceti's
`TauCeti.quantizeSchwartzValue` is the h-free left quantization in angular frequency, so
Op_1(a) is `TauCeti.quantizeSchwartzValue` applied to (x, ξ) ↦ a(x, hξ). TimeFrequencyAnalysis
§3.1 quantizes with frequency in cycles, ∫∫ σ((x + y)/2, ω) e^{2πi⟨x − y, ω⟩} f(y) dy dω, so
a^w(x, hD) is its operator for σ(x, ω) = a(x, 2πhω).

**Order functions and symbols.** An order function is a measurable m : ℝ^{2n} → (0, ∞) with
m(w) ≤ C⟨z − w⟩^N m(z) for all z, w (Zworski, (4.4.1), p. 72). For 0 ≤ δ ≤ 1/2, S_δ(m) is the set
of families a(·; h) of smooth complex functions on ℝ^{2n} with |∂^α a| ≤ C_α h^{−δ|α|} m for all
multi-indices α, uniformly in h (Zworski, (4.4.2)–(4.4.3), p. 72); S(m) = S_0(m) and S_δ = S_δ(1).
For families r, "r = O_{S_δ(m)}(h^N)" means h^{−N} r ∈ S_δ(m). A symbol a ∈ S(m) has *principal
symbol* a₀ if a₀ ∈ S(m) is independent of h and a − a₀ = O_{S(m)}(h). Operators: O_{L²→L²}(h^N)
denotes a family of bounded operators of norm at most C h^N.

**Confining potentials.** V ∈ C^∞(ℝⁿ; ℝ) is *confining of degree k*, for a real k > 0, if
|∂^α V(x)| ≤ C_α ⟨x⟩^k for all α and V(x) ≥ c⟨x⟩^k for |x| ≥ R, with c, R > 0 (Zworski, (6.2.1),
p. 124). Then p(x, ξ) = |ξ|² + V(x) lies in S(m_k), m_k(x, ξ) = ⟨ξ⟩² + ⟨x⟩^k is an order function,
and C + p ≥ c m_k. P(h) = −h²Δ + V = p^w(x, hD).

**Maslov index.** ℝⁿ × ℝⁿ is identified with ℂⁿ by ι(x, ξ) = x + iξ; ι carries ω to
Im⟨·, ·⟩, so it carries Lagrangian subspaces to Lagrangian, hence maximal totally real, subspaces.
For a loop γ in a Lagrangian submanifold Λ ⊂ ℝ^{2n}, μ(γ) is Tau Ceti's
`TauCeti.TotallyRealLoop.maslovIndex` of t ↦ ι(T_{γ(t)}Λ): the half-turn e^{iπt}ℝ has index 1, so
the tangent loop of the circle {x² + ξ² = 1} has μ = 2 counterclockwise and μ = −2 along the
Hamiltonian flow of x² + ξ², which turns clockwise. The quantization condition is stated as
(2πh)⁻¹ ∮_γ ξ dx + μ(γ)/4 ∈ ℤ, which is invariant under reversing γ. Hörmander's convention for the
same loop, counting crossings with the vertical along the Hamiltonian orientation, is −μ(γ); for
loops with μ(γ) even, which includes every loop in an orientable Λ, the two conventions give the
same condition. The path index of a Lagrangian path relative to a fixed Lagrangian is Tau Ceti's
Robbin–Salamon index `Matrix.UnitaryGroup.maslovIndex`, in the same identification ι.

**Half-densities.** Half-densities on a manifold are sections of the real half-density bundle of
GeometricQuantization §5.1, with its Lie derivative L_v. On an open subset of ℝⁿ a half-density is
a |dx|^{1/2}, and L_v(a |dx|^{1/2}) = (v · ∇a + ½ (div v) a) |dx|^{1/2}.

## Layer 1: symbols and quantization

### 1.1 Order functions and symbol classes

Define order functions and the classes S_δ(m), with their seminorms
|a|_{α} = sup_{h, z} h^{δ|α|} |∂^α a(z; h)| / m(z), and build their basic API (Zworski, §4.4.1,
pp. 72–73).

- Order functions are closed under products, positive real powers and maxima; ⟨z⟩^s, ⟨ξ⟩^s,
  ⟨x⟩^s for real s, and m_k of the conventions, are order functions. If m is an order function, so
  is 1/m.
- S_δ(m₁) · S_δ(m₂) ⊆ S_δ(m₁m₂); ∂^α maps S_δ(m) to h^{−δ|α|} S_δ(m); S_δ(m₁) ⊆ S_δ(m₂) when
  m₁ ≤ C m₂; S_{δ}(m) ⊆ S_{δ′}(m) for δ ≤ δ′.
- If a ∈ S(m) is real with a ≥ γ m for some γ > 0, then 1/a ∈ S(1/m), and f ∘ a ∈ S(1) for every
  f ∈ C^∞(ℝ) with bounded derivatives when a ∈ S(1).
- **Comparison with Tau Ceti's global symbols** (`mem_symbolClass_of_isSemiclassicalSymbol`). If a
  family satisfies Tau Ceti's `TauCeti.IsSemiclassicalSymbol I δ s a` on E = ℝ^{2n} (the seminorms
  `TauCeti.semiclassicalSymbolSeminorm`, which gain one power of ⟨z⟩ per derivative), then a lies in
  S_δ(⟨z⟩^s) on I. The converse fails: S_δ(m) asks for no gain.

*Needs:* Mathlib `ContDiff`, `iteratedFDeriv` and `EuclideanSpace`; Tau Ceti
`TauCeti.IsSemiclassicalSymbol` and `TauCeti.semiclassicalSymbolSeminorm`.

**Checks.**

- ⟨z⟩^s is an order function with N = |s|, by Peetre's inequality
  ⟨z + w⟩^s ≤ 2^{|s|/2} ⟨z⟩^s ⟨w⟩^{|s|}; e^{|z|} is not one, since at z = 0 it would need
  e^{|w|} ≤ C⟨w⟩^N.
- a(z; h) = e^{−|z|²/h} lies in S_{1/2}(1) and not in S_δ(1) for δ < 1/2: its first derivative
  has supremum (2/(e h))^{1/2}, attained at |z| = (h/2)^{1/2}.
- e^{i⟨x, ξ⟩} lies in no class S_δ(m): ∂_x^α e^{i⟨x, ξ⟩} = (iξ)^α e^{i⟨x, ξ⟩}, so membership would
  need m ≥ c_α |ξ^α| for every α, while an order function grows at most like ⟨z⟩^N.
- p = |ξ|² + V lies in S(m_k) for V confining of degree k, but C + p ≥ c m_k needs C > 0 when V
  takes negative values: for V = |x|² − 1, p(0, 0) = −1.

### 1.2 Asymptotic sums

**Borel summation in h**. Given a_j ∈ S_δ(m), j ≥ 0, there is
a ∈ S_δ(m) with a − Σ_{j<N} h^j a_j = O_{S_δ(m)}(h^N) for every N, unique modulo h^∞ S_δ(m)
(Zworski, Theorem 4.15, p. 74). Write a ∼ Σ h^j a_j.

*Proof route.* Zworski's: a = Σ_j h^j χ(h/ε_j) a_j with χ ∈ C_c^∞(ℝ), χ = 1 near 0, and ε_j ↓ 0
chosen so that the j-th term is at most 2^{−j} in the first j seminorms of h^{j−1} S_δ(m). This is
the h-parameter analogue of PseudodifferentialOperators §2.2, which sums in the order of ξ.

*Needs:* §1.1; Mathlib `ContDiffBump`.

**Checks.**

- If every a_j vanishes, a ∈ h^∞ S_δ(m), for example a = e^{−1/h} b with b ∈ S_δ(m).
- The sum is not unique: a and a + e^{−1/h} both sum Σ h^j a_j.

### 1.3 Quantization on Schwartz space and tempered distributions

Define the quantization Op_t(a) for 0 ≤ t ≤ 1 and `weylQuantization h a` = a^w on
Schwartz space, as the iterated oscillatory integral of the conventions (the y-integral first,
which decays rapidly in ξ), and prove its basic theory (Zworski, §§4.1–4.2 and Theorems 4.1, 4.16,
pp. 56–75).

- For a ∈ S_δ(m), Op_t(a) (`exists_schwartz_weylQuantization` for t = 1/2 and δ = 0) is a continuous
  linear map 𝓢(ℝⁿ) → 𝓢(ℝⁿ), with seminorm bounds uniform in h ∈ (0, h₀] up to a factor h^{−M} for
  some M depending on the seminorm, and extends by duality to a continuous linear map
  𝓢′(ℝⁿ) → 𝓢′(ℝⁿ) (Zworski, Theorem 4.16, p. 75).
- Its Schwartz kernel is (2πh)^{−n} ∫ e^{i⟨x − y, ξ⟩/h} a(tx + (1 − t)y, ξ) dξ, a partial inverse
  Fourier transform in ξ, for a ∈ 𝓢(ℝ^{2n}); Op_t is injective on symbols.
- Adjoints: ⟨Op_t(a) u, v⟩ = ⟨u, Op_{1−t}(ā) v⟩ for u, v ∈ 𝓢; in particular a^w is symmetric on
  𝓢 when a is real (Zworski, Theorem 4.1, p. 58).
- Explicit symbols (Zworski, Theorems 4.3–4.6, pp. 59–61): Op_t(a(x)) is multiplication by a;
  Op_t(ξ^α) = (hD)^α; for a = Σ_{|α|≤N} a_α(x) ξ^α, a(x, hD) = Σ a_α(x)(hD)^α; for linear
  l(x, ξ) = ⟨x*, x⟩ + ⟨ξ*, ξ⟩, l^w = ⟨x*, x⟩ + ⟨ξ*, hD⟩ and [l^w, a^w] = (h/i){l, a}^w exactly;
  (|ξ|² + V)^w = −h²Δ + V.
- Comparisons: Op_1(a) is `TauCeti.quantizeSchwartzValue` of (x, ξ) ↦ a(x, hξ) whenever that
  function is a Tau Ceti `TauCeti.Symbol` (for instance a polynomial in ξ with coefficients
  bounded with all derivatives), and a^w is TimeFrequencyAnalysis §3.1's Weyl operator of
  a(x, 2πhω) for a ∈ 𝓢(ℝ^{2n}).
- Standard rescaling (Zworski, (4.1.9)–(4.1.11), p. 57): with x̃ = h^{−1/2}x and
  U_h u(x̃) = h^{n/4} u(h^{1/2} x̃), unitary on L², U_h a^w(x, hD) U_h⁻¹ = a_h^w(x̃, D) for
  a_h(x̃, ξ̃) = a(h^{1/2} x̃, h^{1/2} ξ̃). For a ∈ S_δ(1) with δ ≤ 1/2 the family a_h has all
  derivatives bounded uniformly in h.

*Needs:* §1.1; TimeFrequencyAnalysis §3.1; Mathlib `SchwartzMap`, `TemperedDistribution` and
`SchwartzMap.fourierTransformCLM`; Tau Ceti `TauCeti.quantizeSchwartzValue`, `TauCeti.Symbol`,
`SchwartzMap.partialFourierSndCLE` and `SchwartzMap.prodSMul`.

**Checks.**

- n = 1, a = xξ: Op_1(a) = x hD, Op_0(a) = hD x = x hD − ih, and a^w = ½(x hD + hD x) = x hD − ih/2
  (Zworski, (4.1.8), p. 57; the last is `weylQuantization_mul_fst_snd`). A quantization without the
  factor 1/h in the phase gives [x, Op(ξ)] = i instead of ih.
- [x^w, ξ^w] = [x, hD] = ih = (h/i){x, ξ}, since {x, ξ} = −1 in the bracket convention.
- (x² + ξ²)^w = −h²∂² + x², whose eigenfunctions are the scaled Hermite functions
  h^{−1/4} ψ_k(h^{−1/2}x) with eigenvalues (2k + 1)h, by Tau Ceti `TauCeti.hermiteFunction_oscillator`
  (Zworski, Theorem 6.2, p. 120).

### 1.4 Changing quantizations

**Change of quantization**. For a ∈ S_δ(m) and
0 ≤ s, t ≤ 1, Op_t(a_t) = Op_s(a_s) exactly when a_t = e^{i(t − s)h⟨D_x, D_ξ⟩} a_s (Zworski,
Theorem 4.13, p. 70). The operator e^{ih⟨QD, D⟩/2}, for a real symmetric Q, maps S_δ(m) to itself,
and for every N

    e^{ih⟨QD, D⟩/2} a = Σ_{k<N} (1/k!) (ih⟨QD, D⟩/2)^k a + O_{S_δ(m)}(h^{N(1−2δ)})

(Zworski, Theorem 4.17, p. 77). In particular Op_t(a) = Op_s(b) with b ∈ S_δ(m), and the Weyl and
standard quantizations of a ∈ S(m) differ by the quantization of a symbol in h S(m).

*Proof route.* For Schwartz symbols the identity is Zworski's computation on exponentials of linear
symbols; the expansion is the quadratic-phase expansion of AsymptoticExpansions §6.3 applied to the
Fourier representation of e^{ih⟨QD, D⟩/2}, and the extension to S_δ(m) is Zworski's proof of
Theorem 4.17, splitting the convolution kernel near and away from the origin.

*Needs:* §§1.1–1.3; AsymptoticExpansions §6.3.

**Checks.**

- n = 1, A = x hD: a_1 = xξ and a_{1/2} = xξ + ih/2, and e^{i(1/2)h D_x D_ξ}(xξ + ih/2) = xξ since
  D_x D_ξ (xξ) = −1. The opposite sign of the exponent gives xξ + ih, which is wrong.
- For a polynomial of degree d the expansion terminates after ⌊d/2⌋ + 1 terms and is exact.

### Examples

- The harmonic oscillator (x² + ξ²)^w = −h²Δ + |x|² and its Hermite eigenbasis (§1.3).
- Linear symbols quantize to the Heisenberg generators, with exact commutators (§1.3).

### Dependencies

TimeFrequencyAnalysis §3.1; AsymptoticExpansions §6.3; Mathlib's Schwartz space, tempered
distributions and Fourier transform; Tau Ceti's symbol classes, `TauCeti.quantizeSchwartzValue`,
partial Fourier transforms and Hermite functions.

## Layer 2: the symbol calculus

### 2.1 Composition and the Moyal product

**Composition** (`weylQuantization_comp` states δ = 0 and the expansion to second order). For
a ∈ S_δ(m₁), b ∈ S_δ(m₂), 0 ≤ δ ≤ 1/2, there is a # b ∈ S_δ(m₁m₂) with a^w ∘ b^w = (a # b)^w on 𝓢,
given by

    a # b (x, ξ) = e^{ihA(D)} (a(x, ξ) b(y, η)) |_{y = x, η = ξ},
    A(D) = ½ (⟨D_ξ, D_y⟩ − ⟨D_x, D_η⟩),

(Zworski, Theorems 4.11, 4.18, pp. 66, 79), and for every N

    a # b = Σ_{k<N} (1/k!) (ihA(D))^k (a(x, ξ) b(y, η)) |_{y = x, η = ξ} + O_{S_δ(m₁m₂)}(h^{N(1−2δ)}).

In particular a # b = ab + (h/2i){a, b} + O_{S_δ}(h^{2(1−2δ)}), and for δ = 0,
[a^w, b^w] = (h/i){a, b}^w + O_{S(m₁m₂)}(h³) (Zworski, Theorem 4.12, p. 68). The product is
associative; (a # b)‾ = b̄ # ā; the support of every term of the expansion lies in supp a ∩ supp b,
and if supp a and supp b are a positive distance apart, uniformly in h, then a # b = O_{S}(h^∞)
(Zworski, Theorem 4.25, p. 86).

*Proof route.* Zworski's: Fourier decomposition of a and b into exponentials of linear symbols, for
which the product is explicit (Theorem 4.7), then the expansion of §1.4 with the quadratic form
2A on ℝ^{4n}.

*Needs:* §§1.1–1.4.

**Checks.**

- n = 1: x # ξ = xξ + ih/2 and ξ # x = xξ − ih/2, so [x^w, ξ^w] = ih.
- x² # ξ² = x²ξ² + 2ihxξ − h²/2, so the expansion stops at k = 2; the h² term is
  (ih)²/2 · A(D)²(x²η²) = −h²/2.
- For quadratic a and arbitrary b ∈ S(m), [a^w, b^w] = (h/i){a, b}^w exactly, since the odd
  terms of order ≥ 3 involve third derivatives of a.

### 2.2 L² bounds

- **Calderón–Vaillancourt, uniform in h** (`norm_weylQuantization_le`). There are C and M
  depending only on n such that for a ∈ S_δ(1), 0 ≤ δ ≤ 1/2, and u ∈ 𝓢,
  ‖a^w u‖_{L²} ≤ C Σ_{|α| ≤ Mn} h^{|α|/2} sup |∂^α a| · ‖u‖_{L²} (Zworski, Theorem 4.23, p. 85);
  so a^w extends to a bounded operator on L², of norm bounded uniformly in h.
- **Norm bound by the supremum.** For a ∈ S(1), ‖a^w‖ ≤ C_n sup |a| + O(h^{1/2}) (Zworski,
  Theorem 5.1, (5.1.2), p. 100).
- **Compactness.** If a ∈ S_δ(m) and m(z) → 0 as |z| → ∞, then a^w is compact on L² for each h
  (Zworski, Theorem 4.28, p. 89).

*Proof route.* By the standard rescaling of §1.3 and §1.4 it suffices to bound the standard
quantization at h = 1 of a symbol whose derivatives up to order 4n in x and in ξ separately are
bounded. That is Tau Ceti's `TauCeti.Symbol.exists_forall_eLpNorm_quantizeSchwartzValue_le`: apply
it to a(x, ξ)χ(εξ), χ ∈ C_c^∞ equal to 1 near 0, which is a Tau Ceti `TauCeti.Symbol` of order 0
since its ξ-support is compact, with bounds uniform in ε ≤ 1, and let ε → 0 for fixed u ∈ 𝓢 by
dominated convergence. The supremum bound follows from the same estimate applied to a_h, whose
derivatives of order ≥ 1 are O(h^{1/2}). Compactness: a^w is a norm limit of the quantizations of
a χ(εz), which are Hilbert–Schmidt by TimeFrequencyAnalysis §3.3.

*Needs:* §§1.3–1.4; TimeFrequencyAnalysis §3.3; Tau Ceti
`TauCeti.Symbol.exists_forall_eLpNorm_quantizeSchwartzValue_le`; Mathlib `MeasureTheory.eLpNorm`
and `IsCompactOperator`.

**Checks.**

- a = 1 gives the identity, of norm 1 = sup |a|.
- a = e^{i⟨x*, x⟩/h} (linear phase, in S_1(1) but not S_δ(1) for δ ≤ 1/2) quantizes to multiplication
  by e^{i⟨x*, x⟩/h}, unitary; the theorem does not apply and does not need to.
- a = 2e^{−(x² + ξ²)/h} on ℝ² lies in S_{1/2} and not in S; its Weyl quantization is the
  orthogonal projection onto the ground state (πh)^{−1/4} e^{−x²/2h}, of norm 1, and every term
  h^{|α|/2} sup |∂^α a| of the Calderón–Vaillancourt bound is of order 1, so for δ = 1/2 the bound
  is uniform but does not improve as h → 0.

### 2.3 Ellipticity, parametrices and Beals' theorem

- **Elliptic parametrix**. If a ∈ S_δ(m), δ < 1/2, is
  elliptic, |a| ≥ γ m, then there is b ∈ S_δ(1/m), b ∼ Σ h^{j(1−2δ)} b_j with b₀ = 1/a, such that
  a # b − 1 and b # a − 1 lie in h^∞ S_δ(1). If m ≥ 1, ‖u‖ ≤ C ‖a^w u‖ for u ∈ 𝓢 and h small; if
  m = 1, a^w is invertible on L² for h small (Zworski, Theorem 4.29, p. 91).
- **Symbols from operator norms.** There are C, M depending only on n such that for 0 < h ≤ 1 and
  every a ∈ 𝓢′(ℝ^{2n}) with (∂^α a)^w(x, hD) bounded on L² for |α| ≤ M,
  sup|a| ≤ C Σ_{|α| ≤ M} h^{|α|/2} ‖(∂^α a)^w(x, hD)‖_{L²→L²} (Zworski, Theorem 8.1, p. 171, for
  h = 1; the general case by the rescaling (x, ξ) ↦ (h^{1/2}x, h^{1/2}ξ), which conjugates a^w(x, hD)
  unitarily to b^w(x, D) with b(x, ξ) = a(h^{1/2}x, h^{1/2}ξ)). Norms of iterated commutators with
  linear symbols, unweighted, do not bound sup|a| uniformly in h: for a(z) = φ(z/h) with
  φ ∈ C_c^∞, ad_{l^w} a^w = (h/i){l, a}^w keeps the size of the symbol, so every such commutator
  has norm O(h^{n/2}), the Hilbert–Schmidt size of a^w, while sup|a| = sup|φ|.
- **Semiclassical Beals theorem**. A family of operators
  A : 𝓢 → 𝓢′ is a^w for some a ∈ S(1) if and only if for every N and all linear symbols
  l₁, …, l_N, ‖ad_{l₁^w} ⋯ ad_{l_N^w} A‖_{L²→L²} = O(h^N) (Zworski, Theorem 8.3, p. 174).
- **Consequences.** For m = 1 the inverse in the parametrix item is b′^w with b′ ∈ S(1),
  b′ − b ∈ h^∞ S. For a real p ∈ S(m), m ≥ 1, with C + p ≥ c m, the operators (p^w ± i)⁻¹ on L² are
  r_±^w with r_± ∈ S(1/m) for h small (Zworski, Theorem 10.2, proof, p. 222; Guillemin–Sternberg,
  §13.6, p. 377).

*Needs:* §§2.1–2.2; Mathlib `ContinuousLinearMap` and `Ring.inverse`.

**Checks.**

- a = 1 + x² + ξ² is elliptic in S(⟨z⟩²); its quantization 1 − h²∂² + x² has inverse of norm
  1/(1 + h) ≤ 1, consistent with ‖u‖ ≤ ‖a^w u‖.
- Without ellipticity the parametrix fails: a = x² + ξ² has a^w with lowest eigenvalue h, so no
  uniform bound ‖u‖ ≤ C‖a^w u‖ holds.
- Multiplication by e^{ix/h} commutes with x and has [hD, ·] of norm 1 = O(h⁰), not O(h): Beals'
  criterion correctly rejects it.

### 2.4 Gårding inequalities

- **Easy Gårding**. If a ∈ S(1) is real and a ≥ γ > 0, then for
  each ε > 0, ⟨a^w u, u⟩ ≥ (γ − ε)‖u‖² for u ∈ L² and h small (Zworski, Theorem 4.30, p. 92).
- **Sharp Gårding** (`weylQuantization_inner_ge_neg`). If a ∈ S(1) is real and a ≥ 0, there is C
  with ⟨a^w u, u⟩ ≥ −Ch‖u‖² for u ∈ L² and h small (Zworski, Theorem 4.32, p. 93; Lemma 4.31,
  p. 92).
- **Sharp norm bound.** For a ∈ S(1), ‖a^w‖ ≤ sup |a| + O(h^{1/2}), from sharp Gårding applied to
  sup|a|² − |a|² and ā # a = |a|² + O_S(h).

*Proof route.* Easy Gårding: b = (a − λ)⁻¹ for λ < γ − ε is an approximate inverse of a^w − λ, since
the h-term of (a − λ) # b vanishes; so the spectrum of a^w lies in [γ − ε, ∞). Sharp Gårding:
Zworski's proof, localizing at scale h^{1/2} with a symbol in S_{1/2} and Lemma 4.31, the gradient
bound |∂f| ≤ (2 sup|∂²f| f)^{1/2} for f ≥ 0.

*Needs:* §§2.1–2.3; Tau Ceti `IsSelfAdjoint.isGLB_spectralBottom_of_hasCore`.

**Checks.**

- a = x² + ξ² on ℝ² is in S(⟨z⟩²), not S(1); its quantization has ⟨a^w u, u⟩ ≥ h‖u‖², positive.
  For a = (x² + ξ²)χ with χ ∈ C_c^∞, χ = 1 near 0, a ≥ 0 lies in S(1).
- Weyl quantization does not preserve positivity: a = x²ξ² ≥ 0 has
  a^w = ((xξ)^w)² − h²/4 by §2.1, and (xξ)^w = ½(x hD + hD x) has spectrum ℝ, so a^w has
  spectrum [−h²/4, ∞). (This a is not in S(1); it shows only that some loss is unavoidable.)

### Examples

- The commutator [a^w, b^w] = (h/i){a, b}^w + O(h³) is the correspondence principle behind §4.2.
- The ground state projection of the oscillator has Weyl symbol 2e^{−(x² + ξ²)/h} (§2.2).

### Dependencies

Layer 1; TimeFrequencyAnalysis §3.3; Tau Ceti's Calderón–Vaillancourt estimate and spectral bottom.

## Layer 3: self-adjoint realizations and the functional calculus

### 3.1 Self-adjoint realizations

- **Elliptic symbols**. If m ≥ 1 is an order function and
  p ∈ S(m) is real with C + p ≥ c m, then for h small p^w with domain 𝓢 is essentially self-adjoint
  on L², and its closure has domain (p^w + i)⁻¹ L² (Zworski, Theorem 10.2, p. 222;
  Guillemin–Sternberg, Proposition 13.6.1, p. 377).
- **Schrödinger operators**. For V confining of degree k > 0,
  P(h) = −h²Δ + V is essentially self-adjoint on 𝓢 and on C_c^∞, bounded below, with compact
  resolvent; its spectrum is a sequence of eigenvalues E₁(h) ≤ E₂(h) ≤ ⋯ → ∞ of finite
  multiplicity, with an orthonormal basis of eigenfunctions in 𝓢 (Zworski, Theorem 6.7, p. 129).
- **Localization of eigenfunctions**. If P(h)u = E(h)u with
  E(h) ≤ E₀ and χ ∈ C^∞ has bounded derivatives and vanishes near p⁻¹((−∞, E₀]), then
  ‖χ^w u‖ = O(h^∞)‖u‖ (Zworski, Theorem 6.4, p. 125).
- **Propagators.** e^{−itP/h} is a strongly continuous unitary group, by Stone's theorem.

*Needs:* §§2.1–2.4; SchrodingerOperatorsAndSpectralTypes §2.1; Tau Ceti
`IsSelfAdjoint.existsUnique_isUnitary_complexGenerator_eq_I_smul`; Mathlib `LinearPMap` and
`LinearPMap.isSelfAdjoint_def`.

**Checks.**

- V(x) = |x|²: P(h) is the oscillator, eigenvalues (2|α| + n)h with multiplicity
  #{α : |α| = j} (Zworski, (6.1.10), p. 122).
- V(x) = x on ℝ (degree 1 but not bounded below at −∞) is not confining: −h²∂² + x has purely
  continuous spectrum ℝ (Airy), so the compact-resolvent conclusion fails without the lower bound.
- V(x) = −|x|⁴ is not confining, and −h²Δ − |x|⁴ is not essentially self-adjoint on C_c^∞(ℝ):
  the sign condition is not cosmetic.

### 3.2 Almost analytic extensions and the Helffer–Sjöstrand formula

- **Almost analytic extension**. Every f ∈ C_c^∞(ℝ) has an
  extension f̃ ∈ C_c^∞(ℂ) with f̃|_ℝ = f and |∂_z̄ f̃(z)| ≤ C_N |Im z|^N for every N (Zworski,
  Theorem 3.6, p. 34), for instance a Borel-type sum χ(y) Σ_k f^{(k)}(x)(iy)^k χ(λ_k y)/k! with
  χ ∈ C_c^∞(ℝ) equal to 1 near 0 and λ_k → ∞ fast enough.
- **Helffer–Sjöstrand formula**. For a self-adjoint operator A on a Hilbert
  space and f ∈ C_c^∞(ℝ),

      f(A) = (1/π) ∫_ℂ ∂_z̄ f̃(z) (A − z)⁻¹ dm(z),

  the integral converging in operator norm, where f(A) is the Borel functional calculus (Zworski,
  Theorem 14.8, (14.3.10), p. 358, stated there for Schrödinger operators on compact manifolds, with a proof
  that uses only self-adjointness; Guillemin–Sternberg, Proposition 13.7.1, p. 379, for the
  derivatives f^{(j)}(A)).

*Proof route.* For A a real number λ the formula is the Cauchy–Pompeiu formula
u(λ) = −(1/π) ∫ ∂_z̄ u(z) (z − λ)⁻¹ dm(z), Tau Ceti
`HasCompactSupport.two_pi_inv_smul_integral_sub_inv_smul_fderiv_apply_one_add_I_smul_apply_I`, with
‖(λ − z)⁻¹‖ ≤ |Im z|⁻¹ against |∂_z̄ f̃| = O(|Im z|^∞); for self-adjoint A integrate this scalar
identity against the spectral measure.

*Needs:* Tau Ceti
`HasCompactSupport.two_pi_inv_smul_integral_sub_inv_smul_fderiv_apply_one_add_I_smul_apply_I`,
`LinearPMap.spectralPVM`, `TauCeti.ProjValMeasure.integral` and `TauCeti.ProjValMeasure.spectralIntegral`.

**Checks.**

- A = 0 on ℂ: the formula reduces to f(0) = (1/π) ∫ ∂_z̄ f̃ / (−z) dm = −(1/π) ∫ ∂_z̄ f̃ / z dm,
  which is Cauchy–Pompeiu at λ = 0.
- For a scalar A the formula holds for every compactly supported C¹ extension, almost analytic or
  not, for example f̃(x + iy) = f(x)χ(y). What almost analyticity buys is convergence for operators:
  the integral is bounded by (1/π) ∫ |∂_z̄ f̃| |Im z|⁻¹ dm, which diverges for f(x)χ(y): near ℝ,
  where χ = 1, its ∂_z̄ f̃ is f′(x)/2, which does not vanish identically.

### 3.3 The functional calculus in the symbol class

**Functions of P**. Let p ∈ S(m), m ≥ 1, be real,
independent of h, with C + p ≥ c m, and P = p^w its self-adjoint realization (§3.1). For
f ∈ C_c^∞(ℝ), f(P) = a_f^w with a_f ∈ S(m^{−N}) for every N, a_f ∼ Σ h^j a_j,
a₀ = f ∘ p, a₁ = 0, and supp a_j ⊆ p⁻¹(supp f) (Guillemin–Sternberg, Theorem 13.6.1, p. 378,
citing Dimassi–Sjöstrand, Theorem 8.7; Zworski, Theorem 14.9, p. 358, for the manifold case). In
particular if p⁻¹(supp f) is compact, a_f is compactly supported up to O_{S(⟨z⟩^{−∞})}(h^∞).

*Proof route.* By §2.3 the resolvent (P − z)⁻¹ is r_z^w with r_z ∈ S(1/m) and seminorms
O(|Im z|^{−K}) for Im z ≠ 0, with r_z ∼ (p − z)⁻¹ + Σ h^j r_{j,z} and r_{j,z} a finite sum of terms
c(x, ξ)(p − z)^{−ℓ}; insert into §3.2 and integrate term by term, using
(1/π)∫ ∂_z̄ f̃ (p − z)^{−ℓ} dm = (−1)^{ℓ−1} f^{(ℓ−1)}(p)/(ℓ − 1)!, the case ℓ = 1 of which is §3.2 at
A = p, the others its derivatives in p. The term a₁ vanishes because the Weyl symbol
of a real h-independent p has no h¹ term.

*Needs:* §§2.3, 3.1–3.2.

**Checks.**

- p = x² + ξ² on ℝ²: f(P) is diagonal in the Hermite basis with entries f((2k + 1)h), and its Weyl
  symbol tends to f(x² + ξ²) as h → 0.
- p = x² + ξ² + 1 and supp f ⊆ (−∞, 1): the spectrum of P lies in [1 + h, ∞), so f(P) = 0, and
  every a_j vanishes, as supp a_j ⊆ p⁻¹(supp f) = ∅ requires.

### 3.4 Trace class operators and the trace formula

- **Trace class Weyl operators**. If a ∈ S(⟨z⟩^{−K}) with K > 2n,
  then a^w is trace class for h small and tr a^w = (2πh)^{−n} ∫ a(z) dz.
- **Trace formula**. With P as in §3.3 and p⁻¹(supp f) compact,
  f(P) is trace class and tr f(P) = (2πh)^{−n} (∫ f(p(z)) dz + O(h²)) (Zworski, Theorem 14.10,
  p. 361, for the manifold case; Guillemin–Sternberg, §13.6.1, p. 378, for trace class).

*Proof route.* Put N = K/2 > n. By §2.3 the elliptic symbol ⟨z⟩^N ∈ S(⟨z⟩^N) has, for h small, an
inverse quantization e^w with e ∈ S(⟨z⟩^{−N}), so a^w = e^w (⟨z⟩^N # a)^w with both symbols in
S(⟨z⟩^{−N}) ⊂ L². Weyl operators with L² symbols are Hilbert–Schmidt with
⟨b₁^w, b₂^w⟩_{HS} = (2πh)^{−n} ∫ b̄₁ b₂ (TimeFrequencyAnalysis §3.3 after the rescaling of the
conventions), so a^w is trace class and tr(b₁^w b₂^w) = (2πh)^{−n} ∫ b₁ b₂ = (2πh)^{−n} ∫ b₁ # b₂,
since every term of order k ≥ 1 of the Moyal product is a divergence and integrates to zero. The
trace formula follows from §3.3, with a₁ = 0.

*Needs:* §§2.1, 2.3, 3.3; TimeFrequencyAnalysis §3.3; Tau Ceti `TauCeti.traceClassTraceCLM` and
`TauCeti.OperatorIdealFamily.traceClass`.

**Checks.**

- Oscillator on ℝ: tr f(P) = Σ_k f((2k + 1)h), and (2πh)⁻¹ ∫ f(x² + ξ²) dx dξ = (2h)⁻¹ ∫₀^∞ f(E) dE;
  the difference is O(h²) by the midpoint rule, which is why the h¹ term is absent.
- The Weyl symbol of a rank-one projection |ψ⟩⟨ψ| integrates to (2πh)^n, consistent with trace 1.

### Examples

- For the oscillator every object of the layer is explicit in the Hermite basis (§§3.1, 3.3, 3.4).

### Dependencies

Layers 1–2; SchrodingerOperatorsAndSpectralTypes §2.1; TimeFrequencyAnalysis §3.3; Tau Ceti's Stone
theorem, spectral measures, Cauchy–Pompeiu formula and trace-class ideal.

## Layer 4: propagation and Egorov's theorem

### 4.1 Hamiltonian flows of symbols

- **Compactly supported Hamiltonians.** For q ∈ C^∞(ℝ × ℝ^{2n}; ℝ) with q_t supported in a fixed
  compact set for t in compact intervals, the time-dependent flow κ_t (∂_t κ_t = H_{q_t} ∘ κ_t,
  κ₀ = id) exists for all t, is a smooth family of symplectomorphisms equal to the identity outside
  a compact set, preserves Lebesgue measure, and κ_t^* = (· ∘ κ_t) maps S(m) to S(m) and C_c^∞ to
  C_c^∞ (Zworski, Theorems 2.10–2.11, pp. 21–22, and Theorem 11.1, proof step 2, p. 247).
- **Confining Hamiltonians.** For V confining of degree k, the flow κ_t of p = |ξ|² + V is
  complete, preserves p and Lebesgue measure, and on p⁻¹((−∞, E]) agrees with the flow of g ∘ p for
  every g ∈ C_c^∞(ℝ) with g(λ) = λ near (−∞, E] ∩ p(ℝ^{2n}).
- For a ∈ C_c^∞(ℝ^{2n}), t ↦ a ∘ κ_t is smooth with ∂_t(a ∘ κ_t) = H_p(a ∘ κ_t) = {p, a ∘ κ_t}.

*Proof route.* For compact support, Tau Ceti's `TauCeti.SymplecticForm.exists_lipschitzWith_hamiltonianVectorField`
and `TauCeti.SymplecticForm.hamiltonianFlow`, with `TauCeti.SymplecticForm.apply_fderiv_hamiltonianFlow`
for symplecticity and `TauCeti.IsFlowOn.measurePreserving` for volume, since H_p has divergence
zero; the time-dependent case uses Tau Ceti's nonautonomous flow `TauCeti.flowOfLipschitz` in the
extended phase space. For confining p, p is proper and conserved
(`TauCeti.SymplecticForm.hamiltonianFlow_conserves`), and H_{g∘p} = g′(p) H_p.

*Needs:* Tau Ceti `TauCeti.SymplecticForm.hamiltonianFlow`,
`TauCeti.SymplecticForm.exists_lipschitzWith_hamiltonianVectorField`,
`TauCeti.SymplecticForm.apply_fderiv_hamiltonianFlow`, `TauCeti.SymplecticForm.hamiltonianFlow_conserves`,
`TauCeti.flowOfLipschitz` and `TauCeti.IsFlowOn.measurePreserving`.

**Checks.**

- p = x² + ξ² on ℝ²: κ_t(x, ξ) = (x cos 2t + ξ sin 2t, −x sin 2t + ξ cos 2t), clockwise.
- p = |ξ|²: κ_t(x, ξ) = (x + 2tξ, ξ); a ∘ κ_t for a ∈ C_c^∞ stays compactly supported, while
  p = |ξ|² is not confining and its energy shells are not compact.

### 4.2 Egorov's theorem for compactly supported Hamiltonians

Let q_t be as in §4.1, Q(t) = q_t^w (bounded and self-adjoint on L²), and F(t) the unitary solution
of hD_t F(t) + Q(t)F(t) = 0, F(0) = I.

**Egorov's theorem**. For a ∈ S(m) and T > 0, F(t)⁻¹ a^w F(t) = b_t^w with b_t ∈ S(m),
b_t = a ∘ κ_t + O_{S(m)}(h), uniformly for 0 ≤ t ≤ T (Zworski, Theorem 11.1, p. 247). If
a ∈ C_c^∞, moreover b_t ∼ Σ h^j b_{t,j} with b_{t,0} = a ∘ κ_t and supp b_{t,j} ⊆ κ_t⁻¹(supp a), the
remainder after N terms being O_{S(⟨z⟩^{−K})}(h^N) for every K. The same holds for h-dependent
q = q⁰ + h q¹ with q¹ a family in C_c^∞ supported in a fixed compact set and bounded in S, κ_t
being the flow of q⁰.

*Proof route.* For q independent of t, Zworski's: B(t) = F(t)⁻¹ A F(t) and B₀(t) = (a ∘ κ_t)^w
satisfy ∂_t B₀ = (i/h)[Q, B₀] + O_{L²→L²}(h) by §2.1, so B − B₀ = O(h) by Duhamel. For q_t
depending on t that equation fails, since ∂_t B = (i/h) F⁻¹[Q(t), A] F is then not (i/h)[Q(t), B];
argue in the initial time instead. Fix t, let κ_{t,s} = κ_t ∘ κ_s⁻¹ be the flow from time s to
time t and c_s = a ∘ κ_{t,s}, so that ∂_s c_s = −{q_s, c_s}. Then

    ∂_s (F(s)⁻¹ c_s^w F(s)) = F(s)⁻¹ ((i/h)[Q(s), c_s^w] + (∂_s c_s)^w) F(s) = O_{L²→L²}(h)

by §2.1, and integrating over 0 ≤ s ≤ t gives F(t)⁻¹ a^w F(t) − (a ∘ κ_t)^w = O(h). The same
argument for ad_{l^w}-commutators gives the Beals bounds of §2.3, so F(t)⁻¹ a^w F(t) = b_t^w with
b_t ∈ S(m). For the full expansion, take c_s ∼ Σ h^j c_{s,j} with c_{t,0} = a and c_{t,j} = 0 for
j ≥ 1, solving ∂_s c_{s,j} = −{q_s, c_{s,j}} − r_{s,j} with r_{s,j} a finite sum of derivatives of
q_s times derivatives of c_{s,i}, i < j, taken from the higher terms of §2.1, so that the
derivative above is O(h^N); by transport along κ_{t,s}, supp c_{s,j} ⊆ κ_{t,s}⁻¹(supp a), and
b_{t,j} = c_{0,j}.

*Needs:* §§2.1–2.3, 4.1; Mathlib `ContinuousLinearMap` and `HasDerivAt`.

**Checks.**

- For quadratic q, which is not compactly supported and is treated in §9.1, the conclusion holds
  with b_t = a ∘ κ_t exactly: F(t)⁻¹ x F(t) = x cos 2t + hD sin 2t for q = x² + ξ².
- For q = 0, F(t) = I, κ_t = id and b_t = a.
- The equation ∂_t (a ∘ κ_t)^w = (i/h)[Q(t), (a ∘ κ_t)^w] + O(h) fails for q_t depending on t: on
  ℝ, for q_t = (1 − t)x²/2 + tξ²/2 and a = x, ∂_t(a ∘ κ_t) = tξ − t²x + O(t³) while
  {q_t, a ∘ κ_t} = tξ − t²x/2 + O(t³), and both sides are exact for quadratic symbols.

### 4.3 Egorov's theorem for Schrödinger propagators

**Egorov for P(h) = −h²Δ + V**. Let V be confining, κ_t the flow of
p = |ξ|² + V, a ∈ C_c^∞(ℝ^{2n}) and T > 0. Then, uniformly for |t| ≤ T,

    e^{itP/h} a^w e^{−itP/h} = b_t^w + O_{L²→L²}(h^∞),

with b_t ∈ C_c^∞(ℝ^{2n}) supported in a fixed compact set, b_t ∼ Σ h^j b_{t,j},
b_{t,0} = a ∘ κ_t and supp b_{t,j} ⊆ κ_t⁻¹(supp a). In particular
‖e^{itP/h} a^w e^{−itP/h} − (a ∘ κ_t)^w‖ = O(h).

*Proof route.* Choose ψ ∈ C_c^∞(ℝ) equal to 1 near p(supp a), and g ∈ C_c^∞(ℝ) with g(λ) = λ near
supp ψ. By §§2.1, 3.3, a^w = ψ(P) a^w ψ(P) + O(h^∞), since the symbol of 1 − ψ(P) vanishes to all
orders on a neighbourhood of supp a. As ψ(P) commutes with P and e^{−itP/h}ψ(P) = e^{−itg(P)/h}ψ(P),
the left side is e^{itG/h} a^w e^{−itG/h} + O(h^∞) for G = g(P). By §3.3, G = q^w + O(h^∞) with q
compactly supported up to O(h^∞), q = g ∘ p + O(h²); apply §4.2 to q, whose principal flow agrees
with κ_t on supp a by §4.1.

*Needs:* §§3.1, 3.3, 4.1–4.2.

**Checks.**

- V = |x|²: e^{itP/h} x e^{−itP/h} = x cos 2t + hD sin 2t exactly, and for a ∈ C_c^∞ the error
  is O(h^∞) beyond the terms b_{t,j} (here the b_{t,j} vanish for j ≥ 1).
- The confining hypothesis is used: for a potential with trajectories escaping to infinity in
  finite time (V = −|x|⁴), the flow is incomplete and the statement has no meaning for large t.

### Examples

- The oscillator: propagation is the rotation κ_t of phase space, and Egorov's theorem is exact.

### Dependencies

Layers 2–3; Tau Ceti's Hamiltonian flows and volume preservation.

## Layer 5: semiclassical measures and wavefront sets

### 5.1 Positive functionals and vague limits

- **Extension and representation**. Let X = ℝ^{d}. A linear functional
  L on C_c^∞(X; ℝ) with |L(a)| ≤ C sup |a| and L(a) ≥ 0 for a ≥ 0 extends uniquely to a positive
  functional on C_c(X; ℝ), and there is a unique finite Radon measure μ with L(a) = ∫ a dμ and
  μ(X) ≤ C.
- **Diagonal extraction**. For a sequence of linear functionals
  L_j on C_c^∞(X; ℂ) with |L_j(a)| ≤ C sup |a| + ε_j(a), ε_j(a) → 0, there is a subsequence along
  which L_j(a) converges for every a ∈ C_c^∞.

*Proof route.* C_c^∞(ℝ^d) contains a countable subset that is dense, for the supremum norm, in
{a : supp a ⊆ B_R} for each R; diagonal extraction gives convergence on it and the bound extends
it. The representation is Mathlib's Riesz–Markov–Kakutani theorem `RealRMK.rieszMeasure` with
`RealRMK.integral_rieszMeasure`.

*Needs:* Mathlib `RealRMK.rieszMeasure`, `RealRMK.integral_rieszMeasure`,
`CompactlySupportedContinuousMap` and `ContDiffBump`.

**Checks.**

- L(a) = a(0) gives μ = δ₀; L(a) = a′(0) on ℝ is bounded by no C sup |a| and is not a measure.
- Mass can be lost: L_j(a) = a(j) on ℝ satisfies the bound with C = 1 and tends to 0.

### 5.2 Existence of semiclassical defect measures

**Existence** (`exists_semiclassicalMeasure`). Let h_j → 0 and u_j ∈ L²(ℝⁿ) with ‖u_j‖ ≤ C. There
are a subsequence and a finite Radon measure μ on ℝ^{2n}, the *semiclassical defect measure*, with

    ⟨a^w(x, h_j D) u_j, u_j⟩ → ∫ a dμ  for every a ∈ C_c^∞(ℝ^{2n}),

and μ(ℝ^{2n}) ≤ liminf ‖u_j‖² (Zworski, Theorem 5.2, p. 100). The limit also holds for a ∈ S(1)
independent of h with a → 0 at infinity. Moreover μ(ℝ^{2n}) = lim ‖u_j‖² exactly when the family is
*compact in phase space*: for every ε > 0 there is χ ∈ C_c^∞ with 0 ≤ χ ≤ 1 and
limsup ⟨(1 − χ)^w u_j, u_j⟩ ≤ ε.

*Proof route.* By the sharp norm bound of §2.4, L_j(a) = ⟨a^w u_j, u_j⟩ satisfies the hypothesis
of §5.1 with C = sup ‖u_j‖²; by sharp Gårding the limit is nonnegative on a ≥ 0. Apply §5.1.

*Needs:* §§2.4, 5.1.

**Checks.** (Zworski, Examples, pp. 102–104.)

- *Coherent states.* u_h(x) = (πh)^{−n/4} e^{i⟨x − x₀, ξ₀⟩/h} e^{−|x − x₀|²/2h} has μ = δ_{(x₀, ξ₀)}.
- *WKB states.* u_h = e^{iφ(x)/h} b(x) with φ real smooth and b ∈ C_c^∞ has
  μ = |b(x)|² dx ⊗ δ_{ξ = ∇φ(x)}.
- *Fixed functions.* u_h = f ∈ L² independent of h has μ = |f(x)|² dx ⊗ δ_{ξ = 0}.
- *Escaping mass.* u_h = e^{i⟨x, ξ₀⟩/h²} f has μ = 0 although ‖u_h‖ = ‖f‖: the frequency |ξ₀|/h
  escapes to infinity, and the family is not compact in phase space.
- A coherent state at scale h^{1/2} centred at (0, ξ₀/h^{1/2}) also escapes and has μ = 0.

### 5.3 Support, invariance and total mass

Let p ∈ S(m) be real and independent of h, with |p| ≥ γ⟨ξ⟩^k for |ξ| ≥ R (Zworski, (5.2.1),
p. 104), P = p^w, and μ a defect measure of a bounded family u_j as in §5.2.

- **Support**. If ‖P u_j‖ = o(1), then
  supp μ ⊆ p⁻¹(0) (Zworski, Theorem 5.3, p. 104).
- **Invariance** (`semiclassicalMeasure_invariant` states its first sentence, with the support and
  total-mass bullets, for P = −h²Δ + V − E with V confining). If ‖P u_j‖ = o(h_j), then
  ∫ {p, a} dμ = 0 for every a ∈ C_c^∞ (Zworski, Theorem 5.4, p. 105). If moreover the
  Hamiltonian flow κ_t of p is complete, as it is for the confining symbols of §4.1 and when
  ∂^α p = O(⟨ξ⟩^k) for |α| = 1, then μ is invariant under κ_t for every t: (κ_t)_* μ = μ. Without
  completeness the flow need not exist: p = ξ(1 + x²) on ℝ, |p| ≥ |ξ|, has the trajectories
  x = tan(t + c) on p⁻¹(0), and u = π^{−1/2}(1 + x²)^{−1/2} has p^w u = 0 and defect measure
  dx/(π(1 + x²)) ⊗ δ_{ξ=0}.
- **Total mass for confining Schrödinger operators.** If V is confining, ‖u_j‖ = 1 and
  ‖(P − E)u_j‖ = o(1) for P = −h²Δ + V, then μ is a probability measure carried by the compact set
  p⁻¹(E).

*Proof route.* Support: for a ∈ C_c^∞ with supp a ∩ p⁻¹(0) = ∅, a = b # p + O_S(h) with
b = a/p ∈ C_c^∞, so ⟨a^w u, u⟩ = ⟨b^w P u, u⟩ + O(h) → 0. Invariance:
⟨(i/h)[P, a^w] u, u⟩ = (i/h)(⟨a^w u, P u⟩ − ⟨a^w P u, u⟩) → 0, and (i/h)[P, a^w] = {p, a}^w + O(h) by
§2.1; for complete κ_t, a ∘ κ_t ∈ C_c^∞ and d/dt ∫ a ∘ κ_t dμ = ∫ {p, a ∘ κ_t} dμ = 0 by §4.1. Total mass: take χ ∈ C_c^∞ equal to 1
near p⁻¹(E); p − E is elliptic in S(m_k) on supp(1 − χ), so ‖(1 − χ)^w u‖ ≤ C‖(P − E)u‖ + O(h) by
§2.3, and the family is compact in phase space (§5.2).

*Needs:* §§2.1, 2.3, 4.1, 5.2.

**Checks.**

- Oscillator eigenfunctions u_h with E_k(h) = h(2k + 1) → E > 0 (k ∼ E/2h) have measures carried by
  the circle x² + ξ² = E and invariant under rotation, hence equal to the normalized arc length.
- For the oscillator, a coherent state at z₀ ≠ 0 has ‖(P − |z₀|²)u‖ of order h^{1/2}, which is
  o(1) but not o(h): its measure δ_{z₀} lies in p⁻¹(|z₀|²), as the support statement requires, and is
  not rotation invariant, which the invariance statement does not forbid.

### 5.4 The semiclassical wavefront set

A family u = u(h) in 𝓢′(ℝⁿ) is *tempered* if ‖u‖_{L²} = O(h^{−N}) for some N. Its semiclassical
wavefront set WF_h(u) ⊆ ℝ^{2n} is the complement of the set of (x₀, ξ₀) having some a ∈ C_c^∞ with
a(x₀, ξ₀) ≠ 0 and ‖a^w u‖_{L²} = O(h^∞) (Zworski, §8.4.2, pp. 188–191).

- WF_h(u) is closed; (x₀, ξ₀) ∉ WF_h(u) exactly when ‖b^w u‖ = O(h^∞) for every b ∈ C_c^∞
  supported in some neighbourhood of (x₀, ξ₀) (Zworski, Theorem 8.13, p. 191).
- For b ∈ S(m), WF_h(b^w u) ⊆ WF_h(u) (Zworski, Theorem 8.15, p. 192); for p ∈ S(m) independent of
  h, WF_h(u) ⊆ p⁻¹(0) ∪ WF_h(p^w u) (elliptic regularity).
- **Propagation.** For V confining and u bounded in L², WF_h(e^{−itP/h} u) = κ_t(WF_h(u)).
- For a bounded family, the support of every defect measure is contained in WF_h(u).

*Needs:* §§2.1–2.3, 4.3, 5.2.

**Checks.**

- WF_h of a coherent state at (x₀, ξ₀) is {(x₀, ξ₀)}; WF_h of e^{iφ/h}b is the graph of ∇φ over
  supp b.
- WF_h(u) = ∅ for u = e^{−1/h}f; WF_h(u) does not see the frequency of an h-independent
  oscillation: for u = e^{ix}f with f ∈ 𝓢 independent of h, WF_h(u) ⊆ {ξ = 0}. For f merely
  in L² this fails: f = 1_{[0,1]} gives WF_h(u) ⊇ {0, 1} × (ℝ ∖ 0).

### Examples

- Coherent states, WKB states and oscillator eigenfunctions realize point masses, Lagrangian
  measures and invariant measures on energy shells (§§5.2–5.3).

### Dependencies

Layers 2–4; Mathlib's Riesz–Markov–Kakutani theorem.

## Layer 6: stationary phase and the Morse index

### 6.1 Stationary phase with symbol amplitudes

Let φ, x₀, H, K be as in AsymptoticExpansions §6.4 on ℝ^m, and a(·; h) a family of smooth functions
supported in K with |∂^α a| ≤ C_α h^{−δ|α|}, 0 ≤ δ < 1/2.

- **Expansion**. For every k,

      ∫ e^{iφ/h} a dx = e^{iφ(x₀)/h} (2πh)^{m/2} |det H|^{−1/2} e^{iπ sgn H/4}
                         Σ_{j<k} h^j criticalPointCoeff i φ a x₀ j + O(h^{m/2 + k(1−2δ) − δ(m+1)}),

  where the j-th term is O(h^{j(1−2δ)}).
- **Nonstationary phase.** If ∇φ ≠ 0 on K, the integral is O(h^∞) for every 0 ≤ δ < 1.
- **With parameters.** The same holds for φ(x, y) and a(x, y; h) as in AsymptoticExpansions §6.5,
  uniformly in y.

For amplitudes in S_δ, δ < 1/2, depending continuously on a parameter, this is Duistermaat,
Proposition 1.2.4, p. 14.

*Proof route.* AsymptoticExpansions §6.4 with λ = 1/h and S = C h^{−δ(2k + m + 1)}, and §6.5 for the
parameters; nonstationary phase from Tau Ceti's
`TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower` with S = C h^{−δN}.

*Needs:* AsymptoticExpansions §§6.4–6.5; Tau Ceti `TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower`.

**Checks.**

- m = 1, φ = x²/2, a = e^{−x²/2}χ(x) with χ ∈ C_c^∞ equal to 1 near 0: the integral is
  (2πh/(h − i))^{1/2} up to O(h^∞), with expansion (2πh)^{1/2} e^{iπ/4}(1 − ih/2 + O(h²)); for
  a(x; h) = b(x/h^δ) the j-th term really is of size h^{j(1−2δ)}.
- δ = 1/2 is excluded: for a = e^{−x²/h} the integral is (2πh/(2 − i))^{1/2}, of order h^{1/2} like
  the leading term (2πh)^{1/2} e^{iπ/4} but different from it.

### 6.2 Stationary phase with a Morse–Bott phase

Let U ⊆ ℝ^m be open, φ ∈ C^∞(U; ℝ), and C ⊆ U a closed submanifold of dimension d such that dφ = 0
on C, the Hessian of φ is nondegenerate on the normal bundle N C (φ is *Morse–Bott* along C), and
dφ ≠ 0 on K ∖ C for a compact K ⊆ U. Then φ is constant, = φ_r, on each component C_r of C, and the
signature σ_r of the normal Hessian is constant on C_r.

**Clean stationary phase** (`stationaryPhase_morseBott` states the leading term in adapted
coordinates). For every k there are differential
operators L_{r,j} of order 2j on C_r, with L_{r,0} a = a |det Hess_N φ|^{−1/2}, such that for every
amplitude a ∈ C_c^∞(K) and h small

    ∫ e^{iφ/h} a dx = Σ_r e^{iφ_r/h} (2πh)^{(m−d)/2} e^{iπσ_r/4}
                       (Σ_{j<k} h^j ∫_{C_r} L_{r,j} a dσ + O(h^k)),

with dσ the induced Riemannian measure on C_r, Hess_N φ the Hessian on an orthonormal frame of NC,
and the O(h^k) bounded by C sup_{|α| ≤ 2k + m + 1} |∂^α a| (Guillemin–Sternberg, §11.2, (11.7),
p. 278). The version with amplitudes as in §6.1 and with parameters holds as in §6.1.

*Proof route.* Tau Ceti's Morse–Bott lemma `TauCeti.exists_morseBott_chart_of_contDiffOn` (and
`TauCeti.exists_normalized_morseBott_chart_of_contDiffOn`) gives local coordinates (c, v) with
φ = φ_r + ½⟨Q(c)v, v⟩ near C_r; in them the v-integral is the parametric quadratic phase of
AsymptoticExpansions §6.5 with parameter c, then integrate in c. A partition of unity and §6.1
away from C finish.

*Needs:* §6.1; AsymptoticExpansions §§6.3, 6.5; Tau Ceti `TauCeti.exists_morseBott_chart_of_contDiffOn`,
`TauCeti.exists_normalized_morseBott_chart_of_contDiffOn` and `Matrix.IsHermitian.signature`.

**Checks.**

- φ(x) = x₁²/2 on ℝ², C = {x₁ = 0}: ∫ e^{iφ/h} a = (2πh)^{1/2} e^{iπ/4} ∫ a(0, x₂) dx₂ + O(h^{3/2}).
- φ(z) = (|z|² − 1)²/4 on ℝ² and a supported away from 0: C is the unit circle, the normal Hessian
  is φ″(1) = 2, and the leading term is (πh)^{1/2} e^{iπ/4} ∫₀^{2π} a(e^{iθ}) dθ; for radial
  a = b(|z|) this is 2π b(1)(πh)^{1/2} e^{iπ/4}, as the one-variable computation with s = r − 1,
  φ ≈ s², confirms.
- d = 0 recovers AsymptoticExpansions §6.4. A degenerate normal Hessian changes the order:
  φ = x₁⁴ gives h^{1/4} instead of h^{1/2}.

### 6.3 The Morse index along a trajectory

Let V ∈ C^∞(ℝⁿ; ℝ), p = |ξ|² + V, κ_t its flow and γ(t) = (x(t), ξ(t)) = κ_t(z₀), 0 ≤ t ≤ T, a
trajectory. Let 𝒱 = {0} × ℝⁿ be the vertical Lagrangian subspace and Λ(t) = dκ_t(z₀) 𝒱. A time
t ∈ (0, T] is *conjugate* if Λ(t) ∩ 𝒱 ≠ 0, with multiplicity ν(t) = dim(Λ(t) ∩ 𝒱). Let μ_𝒱(Λ) be the
Robbin–Salamon index of t ↦ Λ(t) relative to 𝒱: Tau Ceti's `Matrix.UnitaryGroup.maslovIndex` of a
unitary frame path U(t) with U(t)ℝⁿ = −i·ι(Λ(t)) (multiplication by −i is unitary and symplectic and
carries ι(𝒱) = iℝⁿ to ℝⁿ).

- **Crossings.** Conjugate times are isolated; every crossing of Λ with 𝒱, including t = 0, is
  regular with negative definite crossing form (by the Legendre condition ∂_ξ²p = 2I > 0), so
  μ_𝒱(Λ) = −n/2 − Σ_{0<t<T} ν(t) − ν(T)/2.
- **Morse index theorem**. If T is not conjugate, the Morse index
  of the second variation of the action A(c) = ∫₀^T (¼|ċ|² − V(c)) dt at x(·), on H¹₀([0, T]; ℝⁿ),
  that is the number of negative eigenvalues of the Dirichlet realization of
  −½ d²/dt² − Hess V(x(t)), equals Σ_{0<t<T} ν(t) = −μ_𝒱(Λ) − n/2 (Robbin–Salamon, Proposition 6.3
  and Corollary 6.6, pp. 30–31, for −d²/ds² − Q(s)).

*Proof route.* The crossing form of Λ with 𝒱 at t, computed from the variational equation of κ_t,
is a negative multiple of |η|² on the vectors (0, η) of the intersection, and HeegaardFloer §3.4's
crossing-form formula, Tau Ceti's `Matrix.UnitaryGroup.maslovIndex_eq_lagrangianCrossingForm_add_finsum`
with endpoint crossings counting one half, sums the crossings. For the Morse index, the index i(s) of the Dirichlet problem on [0, s] is
0 for small s (Poincaré), nondecreasing in s, and jumps exactly at conjugate times by ν(s): Dirichlet
null vectors on [0, s] are the x-components of Jacobi fields in Λ vanishing at 0 and s; count with
the min–max principle.

*Needs:* §4.1; HeegaardFloer §3.4; SchrodingerOperatorsAndSpectralTypes §1.6; Tau Ceti
`Matrix.UnitaryGroup.maslovIndex` and `Matrix.UnitaryGroup.maslovIndex_eq_lagrangianCrossingForm_add_finsum`.

**Checks.**

- Free particle, V = 0, n = 1: Λ(t) = span(2t, 1), the only crossing is at t = 0, μ_𝒱 = −1/2, and
  the second variation ∫ ¼|u̇|² is positive: index 0 = −(−1/2) − 1/2.
- Oscillator, V = x², n = 1: Λ(t) = span(sin 2t, cos 2t) rotates clockwise, conjugate times are
  kπ/2, and for T ∈ (π/2, π) the Dirichlet operator −½u″ − 2u on [0, T] has exactly one negative
  eigenvalue (u = sin(πt/T), eigenvalue π²/(2T²) − 2 < 0), while μ_𝒱 = −1/2 − 1 = −3/2.
- Sign control: with Hörmander's convention, which counts the same crossings positively, the
  formula reads ind = μ_H − n/2; using it with the Tau Ceti index gives a negative "index".

### Examples

- The oscillator: conjugate points at multiples of π/2, Morse index jumping by one at each (§6.3).
- Clean phase with a circle of critical points (§6.2).

### Dependencies

Layer 4; AsymptoticExpansions §§6.3–6.5; HeegaardFloer §3.4; SchrodingerOperatorsAndSpectralTypes
§1.6; Tau Ceti's Morse–Bott charts and Robbin–Salamon index.

## Layer 7: Lagrangian states, the Maslov index and Bohr–Sommerfeld quasimodes

### 7.1 WKB states and the transport operator

**WKB action of a Weyl operator**. Let p ∈ S(m) be real and independent
of h, U ⊆ ℝⁿ open, φ ∈ C^∞(U; ℝ), and a = a(·; h) a family in C_c^∞(U) supported in a fixed compact
set and bounded in C^∞. Put v(x) = ∂_ξ p(x, ∇φ(x)), the projection to ℝⁿ of H_p along the graph
Λ_φ = {(x, ∇φ(x))}. Then

    p^w(x, hD)(e^{iφ/h} a) = e^{iφ/h} ( p(x, ∇φ) a + (h/i)(v · ∇a + ½ (div v) a) + h² r_h ),

with r_h bounded in L² and supported, up to O_{𝓢}(h^∞), in any fixed neighbourhood of supp a. In
half-density form the h-term is (h/i) L_v(a |dx|^{1/2}): for Λ_φ ⊆ p⁻¹(0) the transport operator
is the Lie derivative of half-densities along the Hamiltonian flow restricted to Λ_φ
(Guillemin–Sternberg, §8.7.5, (8.38), pp. 206–207, whose subprincipal term vanishes for the Weyl
quantization of an h-independent symbol; §1.3, Proposition 1.3.1, p. 10, for differential
operators).

*Proof route.* Write the kernel integral of p^w(e^{iφ/h}a) at x and split the amplitude
p((x + y)/2, ξ) a(y) with a cutoff in ξ equal to 1 near ∇φ(supp a): away from it the phase is
nonstationary in y, and the integrations by parts in y of §1.3 make that part O_𝓢(h^∞); to the
compactly supported part apply §6.1 with parameters in the variables (y, ξ), whose phase ⟨x − y, ξ⟩ + φ(y) has the nondegenerate critical point y = x,
ξ = ∇φ(x) up to the Taylor remainder of φ; the second-order coefficient of the expansion is the
transport term.

*Needs:* §§1.3, 6.1; GeometricQuantization §5.1.

**Checks.**

- p = |ξ|², P = −h²Δ: P(e^{iφ/h}a) = e^{iφ/h}(|∇φ|²a − ih(2∇φ · ∇a + (Δφ)a) − h²Δa), with
  v = 2∇φ, div v = 2Δφ, and r_h = −Δa exactly; `schrodinger_wkb` adds V, which enters only the
  eikonal term.
- p = xξ on ℝ: p^w = x hD − ih/2 and p^w(e^{iφ/h}a) = e^{iφ/h}(xφ′a + (h/i)(x a′ + ½ a)), with
  v = x and div v = 1; the ½ comes from the Weyl quantization, and the standard quantization x hD
  would give (h/i) x a′ instead.

### 7.2 Eikonal and transport equations for Schrödinger operators

Let V ∈ C^∞(ℝⁿ; ℝ), P = −h²Δ + V and E ∈ ℝ.

- **Hamilton–Jacobi**. Let Γ ⊂ ℝⁿ be an embedded hypersurface,
  φ₀ ∈ C^∞(Γ) and ξ₀ a smooth covector field along Γ with ξ₀|_{TΓ} = dφ₀, |ξ₀|² + V = E on Γ and ξ₀
  transverse to Γ. Then every compact K ⊂ Γ has a neighbourhood U ⊂ ℝⁿ carrying a unique
  φ ∈ C^∞(U) with φ|_Γ = φ₀, ∇φ|_Γ = ξ₀ and |∇φ|² + V = E; its graph Λ_φ is the flow-out under κ_t of
  the isotropic submanifold {(x, ξ₀(x)) : x ∈ K} (Guillemin–Sternberg, §§1.2.7–1.2.10, pp. 5–8;
  Zworski, Lemma 10.5, p. 228).
- **Transport**. For b_j ∈ C^∞(Γ) there are unique a_j ∈ C^∞(U) with
  a_j|_Γ = b_j and 2∇φ · ∇a_j + (Δφ) a_j = iΔa_{j−1} (a_{−1} = 0), and then exactly

      (P − E)(e^{iφ/h} Σ_{j<N} h^j a_j) = −h^{N+1} e^{iφ/h} Δa_{N−1}  on U.

  The first transport equation says that a₀² |dx| is invariant under the flow of 2∇φ.

*Proof route.* Flow out the initial isotropic manifold by §4.1; transversality and the inverse
function theorem make the projection to ℝⁿ a local diffeomorphism near K, and the flow-out is
Lagrangian and exact, hence a graph of ∇φ (CotangentLagrangian §2.2). The transport equations are
linear ordinary differential equations along the integral curves of ∇φ, which cross Γ
transversally. The identity is the computation of the first check of §7.1, summed.

*Needs:* §§4.1, 7.1; CotangentLagrangian §2.2; Mathlib `HasStrictFDerivAt.toOpenPartialHomeomorph`.

**Checks.**

- n = 1, V = 0, E = 1, Γ = {0}, ξ₀ = 1: φ(x) = x, a₀ constant, and e^{ix/h} is an exact solution.
- n = 1, V = x², E > 0: φ′(x) = (E − x²)^{1/2} on (−√E, √E), a₀ = (E − x²)^{−1/4}, which blows
  up at the turning points ±√E where Λ_φ stops being a graph; this is the caustic that §§7.3–7.6
  handle.

### 7.3 Oscillatory integrals and Lagrangian states

A *nondegenerate phase function* on an open W ⊆ ℝⁿ × ℝ^N is φ ∈ C^∞(W; ℝ) such that the
differentials d(∂_{θ₁}φ), …, d(∂_{θ_N}φ) are linearly independent on C_φ = {∂_θ φ = 0}. Then C_φ is a
submanifold of dimension n and λ_φ(x, θ) = (x, ∂_x φ(x, θ)) is a Lagrangian immersion of C_φ into
ℝ^{2n}, with image Λ_φ (Bates–Weinstein, Theorem 4.15, p. 47; Guillemin–Sternberg, §5.1, p. 103).
For a ∈ C_c^∞(W) (a family with an expansion a ∼ Σ h^j a_j) put

    I_h(φ, a)(x) = (2πh)^{−N/2} ∫ e^{iφ(x, θ)/h} a(x, θ; h) dθ.

For an embedded Lagrangian submanifold Λ ⊆ ℝ^{2n} and a compact K ⊆ Λ, the space I⁰_K(Λ) of
*Lagrangian states* consists of the families that are finite sums of I_h(φ_k, a_k) with
λ_{φ_k} an embedding on C_{φ_k} ∩ supp a_k and λ_{φ_k}(C_{φ_k} ∩ supp a_k) ⊆ K, plus O_𝓢(h^∞).

- **Local generating functions.** Every point of a Lagrangian submanifold has a neighbourhood in Λ
  equal to Λ_φ for a phase function of the form φ(x, θ) = S(x_I, θ) + ⟨x_J, θ⟩ with
  I ⊔ J = {1, …, n} and θ ∈ ℝ^{|J|} (Guillemin–Sternberg, Theorem 5.9.2, p. 122; Zworski,
  Theorem 2.14, p. 24).
- **Wavefront set.** WF_h(u) ⊆ K for u ∈ I⁰_K(Λ).
- **Module property and iterated regularity**. For b ∈ C_c^∞(ℝ^{2n})
  independent of h, b^w I_h(φ, a) = I_h(φ, c) + O_𝓢(h^∞) with c − (b ∘ λ_φ) a = O(h) on C_φ; so
  b^w maps I⁰_K(Λ) to itself, and to h I⁰_K(Λ) when b vanishes on Λ. Consequently, for
  b₁, …, b_k ∈ C_c^∞ vanishing on Λ, ‖b₁^w ⋯ b_k^w u‖ = O(h^k) (Guillemin–Sternberg, (8.35)–(8.36),
  pp. 205–206).

*Proof route.* Nondegeneracy and the rank computation are linear algebra on the derivative of
∂_θφ. The generating function comes from a choice of coordinates in which Λ projects
diffeomorphically to (x_I, ξ_J) (a Lagrangian plane is transverse to one of the 2ⁿ coordinate
Lagrangians). Wavefront set by nonstationary phase (§6.1). The module property is stationary phase
in (y, ξ) with parameters (x, θ), as in §7.1.

*Needs:* §§5.4, 6.1, 7.1; Tau Ceti `TauCeti.SymplecticForm.IsLagrangian`.

**Checks.**

- N = 0: I_h(φ, a) = e^{iφ/h}a is the WKB state of §7.1, with Λ_φ the graph of ∇φ.
- *Airy state at a fold.* n = N = 1, φ(x, θ) = xθ − θ³/3: C_φ = {x = θ²}, Λ_φ = {x = ξ²}, and
  with a = χ(θ), χ = 1 on a large interval, I_h(φ, a) = (2π)^{1/2} h^{−1/6} Ai(−h^{−2/3}x) + O(h^∞)
  locally uniformly, an exact solution of (h²D² − x)u = 0 there; Λ_φ projects to ℝ with a fold at
  x = 0.
- Nondegeneracy matters: φ(x, θ) = θ³ has ∂_θ φ = 3θ², whose differential vanishes on C_φ = {θ = 0}.

### 7.4 Principal symbols and transport

For u = I_h(φ, a), the *principal symbol* is the half-density on Λ_φ

    σ_φ(u) = e^{iπ sgn(∂_θ²φ)/4} (a₀ |d_φ|^{1/2}) ∘ λ_φ⁻¹ ⊗ e^{iψ_φ/h},

where d_φ is the density on C_φ with |dx dθ| = d_φ ⊗ |d(∂_θφ)|, ψ_φ = φ ∘ λ_φ⁻¹ is a primitive of
ξ dx on Λ_φ, and sgn(∂_θ²φ) is evaluated where it is defined (Bates–Weinstein, §4.4, pp. 57–59).

- **Independence of the phase**. Two pairs (φ, a), (φ̃, ã) that
  generate the same piece of Λ give states agreeing up to O(h) if and only if their principal
  symbols agree (Bates–Weinstein, Theorem 4.27, p. 58; Guillemin–Sternberg, the Hörmander–Morse
  lemma, Theorem 5.11.1, p. 126).
- **Projectable pieces.** Where Λ_φ is the graph of ∇ψ over an open set, I_h(φ, a) =
  e^{iψ/h} e^{iπ sgn(∂_θ²φ)/4} |det ∂_θ²φ|^{−1/2} a₀ + O(h) by §6.1, which identifies σ_φ with the WKB
  half-density of §7.1.
- **Norm and measure.** ‖u‖² = ∫_Λ |σ(u)|² + O(h), and the defect measure of u along any sequence
  h_j → 0 is the density |σ(u)|² on Λ.
- **Transport**. If p ∈ S(m) is real, independent of h, and
  vanishes on Λ, then p^w u ∈ h I⁰_K(Λ) and its principal symbol is (1/i) L_{H_p} σ(u) at order h
  (Guillemin–Sternberg, (8.38), p. 207).

*Proof route.* The Hörmander–Morse lemma, whose core is the Morse lemma with parameters
(Duistermaat, Lemma 1.2.2, p. 12; Tau Ceti `TauCeti.exists_parametric_morse_chart`), reduces two phase functions for the same Λ to each other by
fibre-preserving changes of variables and stable equivalence, under which sgn ∂_θ²φ changes by a
locally constant amount and the half-density transforms covariantly; the projectable case and the
measure are stationary phase (§6.1); the transport statement is §7.1 in a projectable chart, moved
to arbitrary charts by the independence of the phase.

*Needs:* §§5.2, 6.1, 7.1, 7.3; GeometricQuantization §5.1; Tau Ceti `Matrix.IsHermitian.signature` and
`TauCeti.exists_parametric_morse_chart`.

**Checks.**

- For the Airy state of §7.3, the symbol on the branch ξ = ±√x, x > 0, has phase e^{∓iπ/4}
  relative to e^{±2i x^{3/2}/(3h)}, and the two branches differ by e^{−iπ/2}, which is the
  asymptotic Ai(−y) ∼ π^{−1/2} y^{−1/4} sin(2y^{3/2}/3 + π/4) as y → +∞.
- The phase factor cannot be dropped: without e^{iπ sgn/4} the two branches would differ by 1 and
  the sum would be a cosine with the wrong phase.

### 7.5 The Maslov index and global Lagrangian states

Let Λ ⊆ ℝ^{2n} be a compact connected embedded Lagrangian submanifold. For a loop γ in Λ, μ(γ) is the
Maslov index of the conventions; both μ(γ) and ∮_γ ξ dx depend only on the homology class of γ, the
latter because ξ dx is closed on Λ. Call h *admissible for Λ* if

    (2πh)⁻¹ ∮_γ ξ dx + μ(γ)/4 ∈ ℤ   for every loop γ in Λ

(Bates–Weinstein, Definition 4.28, p. 59, and p. 45; Guillemin–Sternberg, §8.5, pp. 193–196).

- **Maslov index as a signature cocycle.** If two phase functions φ, φ̃ generate overlapping pieces
  of Λ, then ½(sgn ∂_θ²φ − sgn ∂_θ²φ̃) is locally constant on the overlap, and around any loop γ in
  Λ, covered by a chain of such pieces, with φ the earlier and φ̃ the later piece on each overlap
  along γ, the sum of these jumps is μ(γ) (Guillemin–Sternberg, §§5.13–5.14, pp. 132–139;
  Bates–Weinstein, Example 4.13, p. 44). The factors e^{iπ sgn/4} of §7.4 thus change by
  e^{iπμ(γ)/2} around γ, the μ/4 of the admissibility condition.
- **Global states**. If h is admissible, then for every smooth
  half-density ρ on Λ there is u_h ∈ I⁰_Λ(Λ) with principal symbol ρ, unique up to O(h) and up to a
  constant unimodular factor, and ‖u_h‖² = ∫_Λ |ρ|² + O(h), uniformly in admissible h.

*Proof route.* Cover Λ by finitely many charts generated by phase functions φ_k (§7.3) with
partition of unity ρ_k; on each chart use I_h(φ_k, a_k) with a_k determined by ρ_k ρ through §7.4,
and multiply by constants e^{ic_k/h}. On overlaps the states agree up to O(h) exactly when
e^{i(c_k − c_l)/h} cancels the jumps of the primitives ψ_k and of the signature factors; these
constants exist exactly when the cocycle of jumps is trivial modulo 2πh, which is admissibility by
the first item. The Maslov index is Tau Ceti's `TauCeti.TotallyRealLoop.maslovIndex`, computed for
the signature cocycle by `Matrix.UnitaryGroup.maslovIndex_eq_signature_sub_of_isUnit_det_one_add_souriau`
in graph charts.

*Needs:* §§7.3–7.4; Tau Ceti `TauCeti.TotallyRealLoop.maslovIndex` and
`Matrix.UnitaryGroup.maslovIndex_eq_signature_sub_of_isUnit_det_one_add_souriau`.

**Checks.**

- Circle Λ = {x² + ξ² = E} oriented by the flow of x² + ξ²: μ = −2 and ∮ ξ dx = πE, so h is
  admissible exactly when E = h(2k + 1), k ∈ ℤ.
- The cocycle on the same circle: cover it by the graph pieces ξ < 0 and ξ > 0 (N = 0, signature
  0) and a fold piece at each of x = ±√E. At x = −√E the phase (x + √E)θ − θ³/(6√E) has
  ∂_θ²φ = −θ/√E and ξ = θ, so its signature is +1 on the incoming branch ξ < 0 and −1 on the
  outgoing branch ξ > 0; its two overlaps contribute ½(0 − 1) + ½(−1 − 0) = −1, likewise at
  x = √E, and the total is −2 = μ.
- A Lagrangian graph Λ = graph ∇ψ over a compact manifold is not possible in ℝ^{2n}; the simplest
  compact examples are products of circles, with μ = −2 on each flow-oriented factor loop.
- Reversing γ changes the signs of both ∮_γ ξ dx and μ(γ), and the condition is unchanged; for the
  circle, replacing +μ/4 by −μ/4 also gives E = h(2k + 1), since μ/2 is an integer.

### 7.6 Bohr–Sommerfeld quasimodes

- **Quasimodes**. Let p ∈ S(m) be real and independent of h,
  E ∈ ℝ, and Λ ⊆ p⁻¹(E) a compact connected Lagrangian submanifold (then H_p is tangent to Λ)
  carrying a positive half-density ρ with L_{H_p} ρ = 0. For admissible h, the state u_h of §7.5
  with symbol ρ, normalized, satisfies ‖(p^w − E) u_h‖ = O(h²). If p^w is self-adjoint (§3.1),
  then dist(E, spec p^w) = O(h²).
- **One degree of freedom** (`bohrSommerfeld_quasimode_one_dim`). Let n = 1, P = −h²∂² + V with V
  confining, and [E₁, E₂] a window such that for each E in it {V ≤ E} = [a(E), b(E)],
  {V < E} = (a(E), b(E)) and V′(a(E)) ≠ 0 ≠ V′(b(E)); then p⁻¹(E) is a smooth closed curve. The
  second condition excludes barrier tops: for V = (x² − 1)² and [E₁, E₂] = [1, 2] the first and
  third hold, but p⁻¹(1) is a figure eight through (0, 0). Put S(E) = ∫_{a(E)}^{b(E)} (E − V)^{1/2} dx. There is C such that every
  E ∈ [E₁, E₂] with S(E) = πh(k + ½) for an integer k satisfies dist(E, spec P) ≤ C h².

*Proof route.* Λ ⊆ p⁻¹(E) is invariant, p vanishes on Λ after subtracting E, so by §7.4 (p^w − E)u_h
∈ h I⁰(Λ) with principal symbol (1/i)L_{H_p}ρ = 0, hence ∈ h² I⁰(Λ). For self-adjoint P,
dist(E, spec P) ≤ ‖(P − E)u‖/‖u‖. In one dimension Λ = p⁻¹(E) is a closed curve, ρ = |dt|^{1/2} for
the time t of the flow, μ = −2 along the flow, and ∮ ξ dx = 2S(E); the constants are uniform on the
window because all data depend smoothly on E.

*Needs:* §§3.1, 4.1, 7.4–7.5.

**Checks.**

- Oscillator V = x²: S(E) = πE/2, so the rule gives E = h(2k + 1), the exact eigenvalues
  (Zworski, Theorem 6.2, p. 120); the quasimode error is in fact 0.
- The rule without the Maslov term, S(E) = πhk, misses the oscillator eigenvalues by h, which is
  not O(h²).
- Two degrees of freedom, p = |ξ|² + |x|² on ℝ⁴, Λ the torus {x_j² + ξ_j² = E_j}: admissibility is
  E_j = h(2k_j + 1), so E = E₁ + E₂ = h(2(k₁ + k₂) + 2), again exact eigenvalues.
- TurningPointsAndUniformAiryExpansions §7.1 proves the converse direction in one dimension, that
  every eigenvalue in the window satisfies the rule up to O(h²); together the two give the
  eigenvalues in the window up to O(h²).

### Examples

- The Airy state at a fold (§7.3), with its Maslov phase (§7.4).
- Oscillator energy curves and tori and their Bohr–Sommerfeld energies (§§7.5–7.6).

### Dependencies

Layers 3–6; GeometricQuantization §5.1; CotangentLagrangian §2.2; Tau Ceti's Maslov indices.

## Layer 8: spectral asymptotics

### 8.1 Weyl's law

**Weyl's law** (`weyl_law`). Let V be confining and E₁(h) ≤ E₂(h) ≤ ⋯ the eigenvalues of
P(h) = −h²Δ + V (§3.1). For a < b,

    #{j : a ≤ E_j(h) ≤ b} = (2πh)^{−n} (|{(x, ξ) : a ≤ |ξ|² + V(x) ≤ b}| + o(1))  as h → 0

(Zworski, Theorem 6.8, p. 132). The same holds with strict inequalities, since the level sets of
|ξ|² + V have measure zero.

*Proof route.* For ε > 0 choose f, g ∈ C_c^∞(ℝ; [0, 1]) with f ≤ 1_{[a,b]} ≤ g, f = 1 on
[a + ε, b − ε] and supp g ⊆ (a − ε, b + ε). Then tr f(P) ≤ #{a ≤ E_j ≤ b} ≤ tr g(P), and by §3.4 both
traces are (2πh)^{−n}(∫ f(p) + O(h²)) and (2πh)^{−n}(∫ g(p) + O(h²)); let ε → 0 using that
|{a − ε ≤ p ≤ a + ε}| → 0. Zworski's proof uses min–max (SchrodingerOperatorsAndSpectralTypes §1.6)
and finite-rank approximation instead.

*Needs:* §§3.1, 3.4; Mathlib `MeasureTheory.measure_prod_null` and `MeasureTheory.tendsto_measure_iInter_atTop`.

**Checks.**

- n = 1, V = x²: #{(2k + 1)h ≤ b} = b/(2h) + O(1), and (2πh)⁻¹ |{x² + ξ² ≤ b}| = b/(2h).
- n = 2, V = |x|²: the eigenvalue (2j + 2)h has multiplicity j + 1, so #{E ≤ b} ∼ b²/(8h²), and
  (2πh)^{−2} |{|x|² + |ξ|² ≤ b}| = (2πh)^{−2} π²b²/2 = b²/(8h²).
- Endpoints do not matter: for V = x² on ℝ and h = b/(2k + 1), the endpoint b is an eigenvalue,
  and the counts for [a, b] and [a, b) differ by 1, which is o(h⁻¹).

### 8.2 The harmonic approximation

Let V be confining with min V = 0, attained exactly at finitely many points x₁, …, x_K, each a
nondegenerate critical point (Tau Ceti `TauCeti.IsNondegenerateCriticalPoint`, here a minimum,
Hess V(x_k) > 0). Let e₁ ≤ e₂ ≤ ⋯ be the eigenvalues, with multiplicity, of the direct sum over k of
the harmonic oscillators −Δ + ½⟨Hess V(x_k) y, y⟩ on L²(ℝⁿ); the oscillator with Hessian
eigenvalues λ₁, …, λ_n has eigenvalues Σ_i (λ_i/2)^{1/2}(2α_i + 1), α ∈ ℕⁿ.

**Harmonic approximation** (`groundEnergy_harmonicApproximation` states the case j = 1 at a single
minimum). For each j,
E_j(h) = h e_j + O(h^{6/5}) as h → 0 (Simon 1983, in the scaling −Δ + λ²V = h⁻²(−h²Δ + V) with
λ = 1/h: Theorem 1.1, p. 298, for the limit E_j(h)/h → e_j; (14), p. 300, with the Rayleigh–Ritz
principle for the upper bound with the rate; the proof of Theorem 3.2, p. 301, whose localization
errors are O(λ^{4/5}), for the lower bound).

*Proof route.* Upper bound by min–max (SchrodingerOperatorsAndSpectralTypes §1.6) with test
functions built from Hermite functions (Tau Ceti `TauCeti.hermiteFunctionPiBasis`) rescaled to
scale h^{1/2} at each x_k and cut off at scale h^{2/5}. Lower bound by the IMS localization formula
for a partition of unity at scale h^{2/5} around the minima: on the pieces near x_k compare V with
its quadratic Taylor polynomial (error h^{6/5} on the support), the localization error is
h² · h^{−4/5}, and away from the minima V ≥ c h^{4/5} pushes the spectrum above every fixed multiple
of h.

*Needs:* §3.1; SchrodingerOperatorsAndSpectralTypes §1.6; Tau Ceti `TauCeti.hermiteFunctionPiBasis`,
`TauCeti.hermiteFunction_oscillator` and `TauCeti.IsNondegenerateCriticalPoint`.

**Checks.**

- V = |x|²: e_j are the numbers 2|α| + n and E_j(h) = h e_j exactly.
- Double well V = (x² − 1)² on ℝ: V″(±1) = 8, each well's oscillator −∂² + 4y² has eigenvalues
  2(2α + 1), so e₁ = e₂ = 2, e₃ = e₄ = 6, and E₁(h), E₂(h) = 2h + O(h^{6/5}); their difference is
  exponentially small (tunnelling), which the theorem neither asserts nor contradicts.
- A degenerate minimum changes the scale: V = x⁴ has E₁(h) of order h^{4/3}, not h.

HeegaardFloer §1.10 develops the Witten Laplacian of a Morse function on a closed manifold, its
harmonic-oscillator model, the localization and gap estimates, and the Morse inequalities; §8.2 is
the scalar statement for Schrödinger operators on ℝⁿ, and neither uses the other.

### Examples

- Oscillator and double-well spectra (§§8.1–8.2).

### Dependencies

Layer 3; SchrodingerOperatorsAndSpectralTypes §1.6; Tau Ceti's Hermite functions.

## Layer 9: quantized canonical transformations

### 9.1 Quadratic Hamiltonians and linear symplectic maps

- **Quadratic propagators.** For a real quadratic form q on ℝ^{2n}, q^w is essentially self-adjoint
  on 𝓢, e^{−itq^w/h} maps 𝓢 to 𝓢, and for every a ∈ S(m)

      e^{itq^w/h} a^w e^{−itq^w/h} = (a ∘ κ_t)^w  exactly,

  κ_t = exp(tH_q) linear symplectic (Zworski, Lemma 11.8, p. 259).
- **Linear symplectic maps**. For every K in the real
  symplectic group (Mathlib `Matrix.symplecticGroup`, in the coordinates of ω) there is a unitary F
  on L² with F⁻¹ a^w F = (a ∘ K)^w for all a ∈ S(m), unique up to a unimodular constant (Zworski,
  Theorem 11.9, p. 260); F_h quantizes J(x, ξ) = (ξ, −x) (Zworski, (11.3.1), p. 257).

*Proof route.* [q^w, a^w] = (h/i){q, a}^w exactly (§2.1), so ∂_t of e^{itq^w/h} (a ∘ κ_{−t})^w
e^{−itq^w/h} vanishes. For K, write K = exp B exp A with A, B infinitesimally symplectic (Zworski,
Theorem 11.2, p. 252) and compose two quadratic propagators. Uniqueness: an operator commuting with
all x_j and hD_j is a scalar.

*Needs:* §§1.3, 2.1, 3.1, 4.1; Mathlib `Matrix.symplecticGroup`.

**Checks.**

- q = x² + ξ², t = π/4: κ_{π/4}(x, ξ) = (ξ, −x) = J, and e^{−iπq^w/4h} is F_h up to normalization
  and the phase e^{−inπ/4} (Zworski, (11.3.4), p. 259).
- q = xξ: κ_t(x, ξ) = (e^{t}x, e^{−t}ξ), and e^{−itq^w/h} u(x) = e^{−t/2} u(e^{−t}x), unitary
  dilation.

### 9.2 Local quantization of symplectomorphisms

Let U₀ ⊆ ℝ^{2n} be a bounded open set, star-shaped with respect to 0, and κ a symplectomorphism
from a neighbourhood of its closure onto its image with κ(0) = 0.

- **Deformation** (Zworski, Theorems 11.3–11.4, pp. 254–255). κ embeds in a piecewise smooth family
  κ_t, κ₀ = id, κ₁ = κ on U₀, generated by Hamiltonians q_t that can be taken compactly supported, so
  that κ_t extends to ℝ^{2n} as the identity outside a compact set.
- **Quantization**. There is a unitary F on L² with
  F⁻¹ a^w F = b^w for every a ∈ S(m), with b ∈ S(m) and b|_{U₀} = κ^*(a|_{κ(U₀)}) + O_{S(m)}(h)
  (Zworski, Theorem 11.5, p. 256), and in microlocal form near κ(U₀) × U₀ (Zworski, Theorem 11.6,
  p. 256).

*Proof route.* The deformation is Zworski's: linear part by §9.1's decomposition, then rescaling
κ_t(z) = t⁻¹κ(tz) and the Poincaré lemma for the generating Hamiltonian; extension by a cutoff of
the Hamiltonian. Quantization is §4.2 applied to q_t.

*Needs:* §§4.1–4.2, 9.1; DifferentialGeometry §1.4; Tau Ceti
`StarConvex.exists_contDiffOn_forall_extDeriv_eq`.

**Checks.**

- κ = J restricted to a ball: F can be taken as F_h, with b = a ∘ J exactly.
- Star-shapedness is used: for κ defined near a non-simply-connected set the closed form
  ι_{∂_tκ_t}ω need not be exact, and no global q_t exists.

### 9.3 Oscillatory representation of short-time propagators

**Fourier integral representation**. For p_t ∈ S(m), |t| < t₀,
and (x₀, ξ₀) ∈ ℝ^{2n}, there are t₁ > 0, a phase φ(t, x, η) solving the Hamilton–Jacobi equation
∂_t φ + p_t(x, ∂_x φ) = 0 with φ(0, x, η) = ⟨x, η⟩, and an amplitude b(t, x, η; h) ∼ Σ h^j b_j, both
defined near (x₀, ξ₀) for |t| < t₁, such that

    U(t)u(x) = (2πh)^{−n} ∫∫ e^{i(φ(t, x, η) − ⟨y, η⟩)/h} b(t, x, η; h) u(y) dy dη

solves (hD_t + P(t))U(t)u = O_{L²}(h^∞), U(0)u = u + O(h^∞), for every u with WF_h(u) in a small
neighbourhood of (x₀, ξ₀); for m = 1, U(t) = F(t) microlocally there (Zworski, Theorem 10.4 and
Lemma 10.5, pp. 227–228). The graph of κ_t is generated by φ(t, ·, ·) in the sense of
CotangentLagrangian §3.0a, and b₀ solves the transport equation of §7.1 along it (Zworski,
Theorem 10.6, p. 231).

*Proof route.* Zworski's: the phase is the generating function of the local symplectomorphism κ_t,
which for small t projects diffeomorphically to (x, η) coordinates; the amplitudes solve transport
equations obtained from §7.1 with parameter η; the error is controlled by Duhamel's formula.

*Needs:* §§4.1, 5.4, 7.1; CotangentLagrangian §3.0a.

**Checks.**

- p = |ξ|²: φ(t, x, η) = ⟨x, η⟩ − t|η|² and b = 1 give U(t) = e^{ith∆} exactly, for all t.
- p = x² + ξ² on ℝ: the projection to (x, η) degenerates at t = π/4, where κ_t = J, so t₁ ≤ π/4
  for any phase of this form; the representation cannot be global in time.

### Examples

- Fourier transform, dilations and the oscillator propagator as quantized linear maps (§9.1).

### Dependencies

Layers 4, 5 and 7; CotangentLagrangian §3.0a; DifferentialGeometry §1.4; Tau Ceti's flat Poincaré
lemma.

## Worked examples

**The harmonic oscillator threads through every layer.** p = x² + ξ² on ℝ² has Weyl quantization
−h²∂² + x² (§1.3), eigenvalues (2k + 1)h with the scaled Hermite functions (§3.1), flow the
clockwise rotation (§4.1), exact Egorov (§§4.2, 9.1), defect measures of eigenfunctions equal to
normalized arc length on circles (§5.3), conjugate points at multiples of π/2 (§6.3),
Bohr–Sommerfeld energies equal to the exact eigenvalues (§7.6), Weyl law b/(2h) (§8.1), and
harmonic approximation with no error (§8.2). Each is a check on the conventions: a sign error in ω,
in the bracket, in the Maslov index or in the Fourier normalization breaks one of them.

**The Airy fold.** Λ = {x = ξ²} is the simplest caustic. Its Lagrangian state is Ai(−h^{−2/3}x)
(§7.3), whose two WKB branches differ by the Maslov phase e^{−iπ/2} (§7.4), the jump that gives
the ½ in the Bohr–Sommerfeld rule of a potential well (§7.6) and the −2 of each closed energy curve
(§7.5).

## Scope and ownership

This roadmap owns the semiclassical Weyl calculus on ℝⁿ with an explicit parameter h: order
functions and the classes S_δ(m), quantization, composition, L² bounds, ellipticity, Beals' theorem
and Gårding inequalities (Layers 1–2); self-adjoint realizations of elliptic symbols and confining
Schrödinger operators, the Helffer–Sjöstrand formula, the symbol-class functional calculus and the
trace formula (Layer 3); Egorov's theorem (Layer 4); semiclassical defect measures and the
semiclassical wavefront set (Layer 5); stationary phase with symbol amplitudes and Morse–Bott phases,
and the Maslov form of the Morse index theorem for mechanical trajectories (Layer 6); WKB and
Lagrangian states, their principal symbols, the Maslov quantization condition and Bohr–Sommerfeld
quasimodes (Layer 7); Weyl's law and the harmonic approximation for Schrödinger operators on ℝⁿ
(Layer 8); and quantized linear and local canonical transformations (Layer 9).

It does not restate:

- the classical (h-free, Kohn–Nirenberg) pseudodifferential calculus, the Schwartz kernel theorem,
  classical wavefront sets and elliptic theory on manifolds, owned by
  [PseudodifferentialOperators](../PseudodifferentialOperators/README.md) and implemented in Tau
  Ceti's `Analysis/Pseudodifferential`; §1.3 compares with it and §2.2 consumes its
  Calderón–Vaillancourt estimate;
- the h-free Weyl correspondence, Wigner and ambiguity functions and Hilbert–Schmidt and trace-class
  Weyl operators with Feichtinger-algebra symbols, owned by TimeFrequencyAnalysis;
- nondegenerate stationary phase with full expansion and parameters, and the Morse lemma in integral
  form, owned by AsymptoticExpansions Layers 5–6; Layer 6 adds only symbol amplitudes and Morse–Bott
  phases;
- Morse and Morse–Bott normal forms, owned by MorseTheory Layers 1 and 5 and implemented in Tau
  Ceti's `Analysis/Calculus/Morse`; the index theorem for geodesics, owned by RiemannianGeometry R3;
- the Witten Laplacian, its semiclassical localization and the Morse inequalities, owned by
  HeegaardFloer §1.10; the path Maslov and Conley–Zehnder conventions and the crossing-form theory,
  owned by HeegaardFloer §3.4;
- one-dimensional turning-point theory, Airy approximations with error bounds and the
  eigenvalue side of the one-dimensional Bohr–Sommerfeld rule, owned by
  TurningPointsAndUniformAiryExpansions;
- symplectic geometry of cotangent bundles and generating functions, owned by SymplecticGeometry
  and its sub-roadmaps; half-density bundles and geometric (Kostant–Souriau) quantization with its
  Bohr–Sommerfeld leaves, owned by GeometricQuantization;
- abstract spectral theory, min–max and Schrödinger operators with bounded potentials, owned by
  SchrodingerOperatorsAndSpectralTypes;
- the Weil representation and metaplectic group over local fields, owned by
  MetaplecticAutomorphicForms; §9.1 quantizes linear symplectic maps only up to a unimodular constant
  and does not build the metaplectic cover.

Its objects live on ℝⁿ. Semiclassical calculus on manifolds, global semiclassical Fourier integral
operators and their composition, trace formulas of Gutzwiller type, and exponential (Agmon)
estimates are not part of it.

## Exact supplier contracts

### From Mathlib

Schwartz space and tempered distributions (`SchwartzMap`, `TemperedDistribution`,
`SchwartzMap.fourierTransformCLM`), the Fourier transform with `Real.fourierChar`, Lebesgue
measure and `MeasureTheory.eLpNorm`, `ContDiff` and `iteratedFDeriv`, `ContDiffBump`, the
Laplacian `Laplacian.laplacian` (instance `InnerProductSpace.instLaplacian`), unbounded operators `LinearPMap`, `IsCompactOperator`,
`CompactlySupportedContinuousMap` and the Riesz–Markov–Kakutani theorem `RealRMK.rieszMeasure`,
`RealRMK.integral_rieszMeasure`, `Matrix.symplecticGroup`, and the inverse function theorem
`HasStrictFDerivAt.toOpenPartialHomeomorph`.

### From Tau Ceti

- Symbols and quantization: `TauCeti.Symbol`, `TauCeti.quantizeSchwartzValue`,
  `TauCeti.Symbol.exists_forall_eLpNorm_quantizeSchwartzValue_le` (the uniform order-zero
  Calderón–Vaillancourt bound with 4n separate derivatives in x and in ξ), `TauCeti.IsSemiclassicalSymbol`
  and `TauCeti.semiclassicalSymbolSeminorm`; partial Fourier transforms
  `SchwartzMap.partialFourierSndCLE` and `SchwartzMap.prodSMul`.
- Oscillatory integrals and Morse theory: `TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower`,
  `TauCeti.IsNondegenerateCriticalPoint`, `TauCeti.exists_parametric_morse_chart`,
  `TauCeti.exists_morseBott_chart_of_contDiffOn`, `TauCeti.exists_normalized_morseBott_chart_of_contDiffOn`,
  `Matrix.IsHermitian.signature`.
- Hamiltonian dynamics: `TauCeti.stdSymplecticForm`,
  `TauCeti.SymplecticForm.hamiltonianVectorField`, `TauCeti.SymplecticForm.poissonBracket`,
  `TauCeti.SymplecticForm.hamiltonianFlow`, `TauCeti.SymplecticForm.exists_lipschitzWith_hamiltonianVectorField`,
  `TauCeti.SymplecticForm.apply_fderiv_hamiltonianFlow`, `TauCeti.SymplecticForm.hamiltonianFlow_conserves`,
  `TauCeti.SymplecticForm.IsLagrangian`, `TauCeti.flowOfLipschitz` and
  `TauCeti.IsFlowOn.measurePreserving`.
- Maslov indices: `TauCeti.TotallyRealLoop.maslovIndex` (loops, half-turn normalization) and
  `Matrix.UnitaryGroup.maslovIndex` (Robbin–Salamon paths relative to ℝⁿ, endpoint crossings
  counting one half), with its crossing-form formula
  `Matrix.UnitaryGroup.maslovIndex_eq_lagrangianCrossingForm_add_finsum` and
  `Matrix.UnitaryGroup.maslovIndex_eq_signature_sub_of_isUnit_det_one_add_souriau`.
- Spectral theory: `LinearPMap.spectralPVM`, `TauCeti.ProjValMeasure.integral`,
  `TauCeti.ProjValMeasure.spectralIntegral`, Stone's theorem
  `IsSelfAdjoint.existsUnique_isUnitary_complexGenerator_eq_I_smul`, the spectral bottom
  `IsSelfAdjoint.isGLB_spectralBottom_of_hasCore`, trace class `TauCeti.OperatorIdealFamily.traceClass`
  and `TauCeti.traceClassTraceCLM`.
- Complex analysis: the Cauchy–Pompeiu formula
  `HasCompactSupport.two_pi_inv_smul_integral_sub_inv_smul_fderiv_apply_one_add_I_smul_apply_I`.
- Differential forms: the flat Poincaré lemma `StarConvex.exists_contDiffOn_forall_extDeriv_eq`.
- Hermite functions: `TauCeti.hermiteFunction`, `TauCeti.hermiteFunction_oscillator`,
  `TauCeti.hermiteHilbertBasis` and `TauCeti.hermiteFunctionPiBasis`.

### From TauCetiRoadmap.AsymptoticExpansions

§6.3 (quadratic phase), §6.4 (`norm_stationaryPhase_remainder_le`, with `criticalPointCoeff`) and
§6.5 (`exists_stationaryPhase_parametric`), with remainders uniform in the amplitude.

### From TauCetiRoadmap.TimeFrequencyAnalysis

§3.1 (the weak Weyl correspondence, frequency in cycles) for the comparison of §1.3, and §3.3 (the
Hilbert–Schmidt Plancherel theorem for Weyl operators) for §§2.2 and 3.4.

### From TauCetiRoadmap.SchrodingerOperatorsAndSpectralTypes

§1.6 (min–max below the essential spectrum) and §2.1 (the bottom of the spectrum).

### From TauCetiRoadmap.GeometricQuantization

§5.1: the real half-density bundle, its pullback, L² pairing and Lie derivative.

### From TauCetiRoadmap.HeegaardFloer

§3.4: the crossing-form formula for the Robbin–Salamon index of Lagrangian paths.

### From TauCetiRoadmap.SymplecticGeometry

CotangentLagrangian §2.2 (exact Lagrangian graphs) and §3.0a (generating functions and the local
symplectomorphisms they generate).

### From TauCetiRoadmap.DifferentialGeometry

§1.4: Cartan's formula, used in §9.2 to show that the generator of a deformation of
symplectomorphisms is closed. The Poincaré lemma on star-shaped sets is Tau Ceti's
`StarConvex.exists_contDiffOn_forall_extDeriv_eq`.

## References

- M. Zworski, *Semiclassical Analysis*, Graduate Studies in Mathematics 138, AMS, 2012. Chapters
  2–6, 8, 10, 11 and 14, with the theorem and page numbers cited above.
- V. Guillemin and S. Sternberg, *Semi-Classical Analysis*, International Press, 2013: §§1.2–1.3
  (eikonal and transport equations), §§5.9–5.14 (generating functions, the Hörmander–Morse lemma,
  the Maslov bundle), Chapter 8 (oscillatory half-densities, (8.35)–(8.38)), §11.2 ((11.7), clean
  stationary phase) and §13.6 (functional calculus and trace class), with the page numbers cited
  above.
- S. Bates and A. Weinstein, *Lectures on the Geometry of Quantization*, Berkeley Mathematics
  Lecture Notes 8, AMS, 1997: §4.2 (the Maslov correction, pp. 41–45), §4.3–4.4 (Morse families,
  Theorems 4.15 and 4.27, Definition 4.28, pp. 46–59).
- J. Robbin and D. Salamon, *The spectral flow and the Maslov index*, Bull. London Math. Soc. 27
  (1995), 1–33: §6, Propositions 6.3–6.4 and Corollary 6.6 (the Morse index theorem), pp. 28–31 of
  the preprint.
- J. J. Duistermaat, *Fourier Integral Operators*, Progress in Mathematics 130, Birkhäuser, 1996:
  Lemma 1.2.2 (the Morse lemma with parameters), p. 12, and Proposition 1.2.4 (stationary phase with
  parameters and amplitudes in S_δ), p. 14.
- B. Simon, *Semiclassical analysis of low lying eigenvalues. I. Non-degenerate minima: asymptotic
  expansions*, Ann. Inst. H. Poincaré Sect. A 38 (1983), 295–308: Theorem 1.1, (14) and
  Theorem 3.2.
- M. Dimassi and J. Sjöstrand, *Spectral Asymptotics in the Semi-Classical Limit*, LMS Lecture Note
  Series 268, Cambridge University Press, 1999: Theorem 8.7 (functional calculus), as cited by
  Guillemin–Sternberg.
