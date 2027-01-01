# Roadmap: self-dual automorphic representations with prescribed ramification

**Summary.** For a finite set `S` of primes, `ℚ_S` is the maximal extension of `ℚ` unramified
outside `S` and the archimedean place, and `G_S = Gal(ℚ_S/ℚ)`. A prime `p ∈ S` and an embedding
`ℚ_S → ℚ̄_p` give a map `Gal(ℚ̄_p/ℚ_p) → G_S`. Chenevier and Clozel prove that this map is injective
as soon as `S` has a second prime [CC09, Thm. 5.1]. Equivalently, the closure of `ℚ_S` in `ℚ̄_p` is all
of `ℚ̄_p`, and the decomposition group of `G_S` at `p` is the full local Galois group. The proof
constructs Galois representations with prescribed local behaviour at `p`. Their source is cuspidal
self-dual automorphic representations of `GL_{2n}` over `ℚ` with prescribed local components at
`∞`, at one prime `ℓ ≠ p` and at `p`, and unramified elsewhere [CC09, Thm. 3.2]. This roadmap
builds that existence theorem, the twisted harmonic analysis and twisted trace formula it rests
on, and its Galois-theoretic consequence over `ℚ`.

The headline theorems are these. Fix distinct primes `ℓ` and `p`, an integer `n ≥ 1`, and an
irreducible unitary supercuspidal representation `ω` of `GL_n(ℚ_p)` whose contragredient `ω̌` is not
an unramified twist of `ω`. For an unramified character `χ` of `GL_n(ℚ_p)` let `I(χ)` be the
normalized parabolic induction of `(ω ⊗ χ) ⊠ (ω̌ ⊗ χ⁻¹)` from the upper parabolic of type `(n, n)`.
Unitarity of `ω` costs no generality: every supercuspidal representation is an unramified twist of a
unitary one, and replacing `ω` by `ωχ_0` for an unramified `χ_0` only re-indexes the family,
`I(χ)` becoming `I(χ_0χ)`.

- **Existence** [CC09, Thm. 3.2]: there is a cuspidal automorphic representation `Π` of
  `GL_{2n}(𝔸_ℚ)` with `Π̌ ≅ Π`, with `Π_∞|det|^{(2n−1)/2}` algebraic and regular, unramified at
  every prime other than `ℓ` and `p`, with `Π_p ≅ I(χ)` for some unramified `χ`, and with `Π_ℓ`
  the Steinberg representation.
- **Non-vanishing of a twisted orbital integral** [CC09, Thms. 3.3, 4.3]: a positive
  pseudo-coefficient of the family `I(χ)` has non-zero twisted orbital integral at
  `γ₀ = diag(1_n, −1_n)`, whose twisted centralizer is `Sp_{2n}`.
- **Full local Galois groups** [CC09, Thm. 5.1, Cor. 5.2, Rem. 5.3(ii)]: if `|S| ≥ 2`, the map
  `Gal(ℚ̄_p/ℚ_p) → G_S` is injective for every `p ∈ S`. Consequently the supernatural order of `G_S`
  is that of `Ẑ`, and the closure of `ℚ_S` in `ℚ̄_p` contains `ℚ_p^{nr}`. The same holds for an
  infinite set `S` of primes with at least two elements, through the quotient
  `G_{ℚ,S} → G_{ℚ,{ℓ,p}}`. This is the case `K = ℚ` of the fullness statement that [Shimizu 2022,
  Prop. 2.2] quotes from [CC09, Rem. 5.3].

The method is the twisted trace formula for `GL_{2n}` and the outer automorphism
`θ(g) = J ᵗg⁻¹ J⁻¹`. The test function has these local factors:

- at `∞`, a twisted pseudo-coefficient of a cohomological `θ`-discrete series;
- at `ℓ`, a twisted Euler–Poincaré function, which isolates the Steinberg representation;
- at `p`, a positive pseudo-coefficient of the family `I(χ)`;
- elsewhere, the unit of the spherical Hecke algebra.

The geometric side reduces to a finite sum of twisted orbital integrals at `θ`-semisimple
`ℚ`-elliptic elements. The archimedean twisted orbital integrals are values of characters of the
compact group `SO(2n+1, ℝ)` at the norms of these elements, times a factor in `{0, ±1}` that does
not depend on the weight. As the weight `λ` of the archimedean
component tends to infinity away from the walls, the class of `γ₀`, the unique class of trivial
norm, dominates, and its contribution is a non-zero constant times `dim V_λ`. The non-vanishing at
`p` is itself proved with the stabilized twisted trace formula, the Whittaker normalization of
intertwining operators, a positivity argument on compact Lie groups and temperedness of the
relevant local components.

The roadmap builds on the following roadmaps:

- EndoscopicTransferAndUnitaryTraceComparison, for twisted endoscopic data, norms, `κ`-orbital
  integrals, twisted invariant distributions on a component, the real twisted Paley–Wiener
  theorem and `p`-adic twisted characters;
- AutomorphicSpectralTheory, for the trace-formula machinery, the residual spectrum of `GL_n` and
  cyclic base change;
- SmoothRepresentationsOfLocalGroups, for parabolic induction, the Bernstein centre, the Steinberg
  representation and the classical local Langlands correspondence;
- ReductiveGroupsPartII, for the Bruhat–Tits building;
- AutomorphicLFunctionsAndLocalFactors, for Whittaker models and strong multiplicity one;
- AutomorphicGaloisRepresentationsPartII, for Galois representations attached to polarized
  representations over totally real fields, their local–global compatibility, and temperedness
  over CM fields;
- the compact Lie group roadmaps (LieGroups, CompactGroups, CompactGroupsPartII, LieHighestWeight, ClassicalGroups);
- ClassFieldTheory, for local class field theory.

The theorem feeds the Neukirch–Uchida theorem with restricted ramification [Shimizu 2022], whose
proof uses fullness of the local Galois groups inside `G_{ℚ,S}`.

The layers are as follows.

- Layer 0 proves two facts about characters of compact Lie groups:
  - at non-central elements, characters are negligible against the degree away from the walls;
  - a positivity criterion for finite combinations of class measures.
- Layer 1 sets up twisted conjugacy in `GL_{2n}`, the norm to `SO_{2n+1}`, the principal element
  `γ₀`, the Whittaker-adapted automorphism `θ₀` and `θ`-stability of automorphic representations.
- Layer 2 treats the real place: cohomological `θ`-discrete series, twisted characters on the
  elliptic set, twisted pseudo-coefficients and their twisted orbital integrals.
- Layer 3 constructs twisted Euler–Poincaré functions over a non-archimedean local field, through
  the Bruhat–Tits building and Lefschetz numbers in smooth cohomology, and computes their twisted
  orbital integrals.
- Layer 4 treats the place `p`: the representations `I(χ)`, positive pseudo-coefficients,
  stability of their twisted characters, and the twisted trace Paley–Wiener theorem.
- Layer 5 states the invariant twisted trace formula for `GL_N ⋊ θ` over a totally real field,
  its simple and cuspidal forms, and the stabilization of its strongly regular elliptic terms.
- Layer 6 proves the existence theorems:
  - an existence theorem from the stable formula;
  - temperedness;
  - constancy of the archimedean Whittaker sign;
  - the non-vanishing of `TO_{γ₀}`;
  - Theorem 3.2 of [CC09].
- Layer 7 deduces the Galois-theoretic theorems over `ℚ`.

## Conventions

- **Sources.** [CC09] is cited by the numbering of its arXiv version 0706.3336v2 (published in
  J. Amer. Math. Soc. 22 (2009), 467–519). Where a section follows [CC09] but changes the argument,
  or corrects a statement of [CC09], the section says so.
- **The groups.** `n ≥ 1` and `N = 2n`. `G = GL_{2n}`, over `ℚ`, over a totally real field `F` or
  over a local field. `J` is the antidiagonal matrix with entries `1`, and
  `θ(g) = J ᵗg⁻¹ J⁻¹`, an involution preserving the upper Borel subgroup `B` and the diagonal torus
  `T`. `G⁺ = G ⋊ ⟨θ⟩` and `Gθ` is its non-identity component. `D = diag(1, −1, 1, …, −1)`,
  `J₀ = DJ` and `θ₀(g) = J₀ ᵗg⁻¹ J₀⁻¹`. The involution `θ₀` fixes a pinning of `(B, T)`
  [CC09, §4.7]; `θ` does not. On `GL_n` the same letters denote the analogous automorphisms.
- **Twisted conjugacy.** `g` acts on `Gθ` by `γθ ↦ g⁻¹γθ(g)θ`. An element `γ ∈ G` is
  `θ`-semisimple when `γθ ∈ G⁺` is semisimple, equivalently when `θ(γ)γ` is semisimple. Then
  `I_γ` is the identity component of its twisted centralizer `{g : g⁻¹γθ(g) = γ}`. The element
  `γ` is strongly `θ`-regular when this centralizer is a torus. A `θ`-semisimple `γ` is
  `θ`-elliptic (over a field `k`) when the `k`-split part of the centre of `I_γ` is trivial. Stable
  twisted conjugacy is twisted conjugacy over the algebraic closure, as in
  EndoscopicTransferAndUnitaryTraceComparison §1.16.
- **Twisted orbital integrals.** For `f ∈ C_c^∞(G(k))` and `θ`-semisimple `γ`,
  `TO_γ(f) = ∫_{I_γ(k)\G(k)} f(g⁻¹γθ(g))`, for chosen Haar measures. For strongly `θ`-regular `γ`,
  `STO_γ(f)` is the sum of `TO_{γ′}(f)` over the twisted classes `γ′` in the stable twisted class
  of `γ`, with measures transported. For general `θ`-semisimple `γ` it is Labesse's stable twisted
  orbital integral, EndoscopicTransferAndUnitaryTraceComparison §2.11. Adelic integrals use a
  fixed adelic Haar measure, and `v_γ = vol(I_γ(ℚ)\I_γ(𝔸))` is the volume taken modulo
  `A_G = ℝ_{>0}` where the centre is concerned.
- **Twisted representations.** A smooth (or admissible `(𝔤, K)`-) representation `π` of `G(k)`
  is `θ`-stable when `π ∘ θ ≅ π`. An intertwiner `A : π → π ∘ θ` with `A² = 1` extends `π` to
  `G⁺(k)`, and its twisted trace is `f ↦ tr(π(f)A)`. For `GL_N`, `π ∘ θ` is isomorphic to the
  composite of `π` with `g ↦ ᵗg⁻¹`.
- **The weights.** `H = SO_{2n+1}` is split, with dual group `Sp_{2n}(ℂ)`, and `H_c = SO(2n+1, ℝ)`
  is its compact form. `V_λ` is the irreducible representation of `H_c` of highest weight `λ`,
  `θ_λ = tr V_λ` and `P(λ) = dim V_λ`. "λ tends to infinity away from the walls" means
  `λ → ∞` in `X^*(T_H) ⊗ ℝ` with `⟨λ, α^∨⟩ → ∞` for every positive coroot `α^∨`.
- **Galois groups.** `G_{ℚ,S} = Gal(ℚ_S/ℚ)` for a set `S` of primes, possibly infinite. `ℚ_S` is
  Tau Ceti's `TauCeti.RestrictedRamification.maxUnramifiedOutside ℚ (AlgebraicClosure ℚ) S`,
  which imposes nothing at the archimedean place. The decomposition and inertia groups at a
  maximal ideal `Q` above `p` of the integral closure of `ℤ` in `ℚ̄` are
  `TauCeti.GaloisRep.decompositionGroup ℚ Q` and `TauCeti.GaloisRep.inertiaGroup ℚ Q`.

## Layer 0: characters of compact Lie groups

### 0.1 Character values away from the walls

Let `K` be a compact connected Lie group with maximal torus `T`, character lattice `X` and a
positive system. For every `γ ∈ K` there are finitely many pairs `(E_i(γ, ·), P_i)` with the
following properties. Each `P_i` is a polynomial on `X ⊗ ℝ`, and `E_i(γ, λ)` is bounded uniformly
in the dominant weight `λ`. For every dominant `λ`,
`θ_λ(γ) = Σ_i E_i(γ, λ) P_i(λ)`. When `γ` is not central, each `P_i` has degree strictly less than
that of the Weyl dimension polynomial `P`. Consequently `θ_λ(γ)/P(λ) → 0` as `λ` tends to infinity
away from the walls, for every non-central `γ` [CC09, Prop. 1.9, Lemmas 1.10–1.11, Cor. 1.12].

The proof passes to a finite connected cover with simply connected derived group, so that
centralizers are connected. It then conjugates `γ` into `T` with centralizer `M`, writes each
`w ∈ W` uniquely as `w_s w_u` with `w_s ∈ W_M` and `w_u ∈ W^M`, and regroups the Weyl character
formula into a Kostant-type sum. Each summand is the product of a bounded factor and a Weyl
dimension polynomial of `M`. For a non-central `γ`, `M` is a proper subgroup and has fewer positive
roots. The explicit ratio `P_M(λ_u)/P(λ)` then tends to `0` away from the walls [CC09, proof of
Cor. 1.12]. The statement is needed for `SO(2n+1, ℝ)` and for products of copies of it.

*Needs:* LieGroups §§6.1–6.9; CompactGroupsPartII
§§6.6–6.8; LieHighestWeight §6.2; ClassicalGroups §5.1.

**Checks.**

- `K = SU(2)`, `γ = diag(e^{iφ}, e^{−iφ})` with `φ ∉ πℤ`: `θ_m(γ) = sin((m+1)φ)/sin φ` is bounded,
  while `P(m) = m + 1`.
- At central `γ = −1 ∈ SU(2)`, `θ_m(−1) = (−1)^m (m+1)` and the ratio does not tend to `0`.

### 0.2 Positive combinations of class measures

Let `K` be a compact Lie group, `γ_0 = 1, γ_1, …, γ_N` distinct conjugacy classes and
`λ_0, …, λ_N ∈ ℂ`. Suppose that `Σ_i λ_i tr ρ(γ_i)` is real and `≥ 0` for every irreducible
representation `ρ`, and `> 0` for one `ρ_0`. Then `λ_0` is real and `> 0` [CC09, Prop. 4.15].

Expand the central distribution `μ = Σ λ_i μ_{O_i}` in characters with coefficients `a_ρ ≥ 0`, and
`a_{ρ_0} > 0`, by the orthogonality relations. Evaluate `μ` on `f * f^*` for a smooth `f` with
`supp(f * f^*)` disjoint from the classes `O_i`, `i > 0`. This gives
`λ_0 ‖f‖² = Σ_ρ a_ρ tr ρ(f * f^*) ≥ 0`, with strict inequality for suitable `f`.

The Fourier expansion of central distributions is built here. It is the statement that a central
distribution on `K` is `Σ_ρ a_ρ χ_ρ` with `a_ρ = μ(χ̄_ρ)/dim ρ` of polynomial growth, converging
weakly.

*Needs:* CompactGroups Layer 5; CompactGroups §6.3;
LieGroups §6.8; Mathlib `MeasureTheory.Measure.haar`.

**Checks.**

- `K` finite, `N = 0`: the hypothesis says `λ_0 dim ρ ≥ 0` for all `ρ`, so `λ_0 > 0`.
- `K = {±1}`, `γ_1 = −1`, `λ_0 = λ_1 = 1`: the sums are `2` and `0`, and `λ_0 = 1 > 0`. With
  `λ_0 = 0` and `λ_1 = 1` the sum for the sign character is negative, so the hypothesis fails.

## Layer 1: twisted conjugacy in `GL_{2n}` and the norm

### 1.1 Twisted classes, centralizers and ellipticity

Over a field `k` of characteristic `0`, the following hold.

- `γ` is `θ`-semisimple if and only if `θ(γ)γ` is semisimple.
- The twisted centralizer of a `θ`-semisimple element is reductive.
- For strongly `θ`-regular `γ`, `I_γ` is a torus of dimension `n`, and its twisted centralizer is
  connected.
- `θ`-ellipticity of `γ` is invariant under twisted conjugacy.

For `k = ℝ`, a strongly `θ`-regular `γ` that is not `θ`-elliptic is twisted-conjugate into the Levi
subgroup `M` of a proper `θ`-stable parabolic subgroup `P = MN` [CC09, Lemma 2.8]. The proof puts
`δ = θ(γ)γ` in the standard Levi of type `(i, 2n − 2i, i)`, `i ∈ {1, 2}`, using an eigenvalue of
modulus `≠ 1`.

Let `γ` be `θ`-semisimple, `δ = θ(γ)γ` and `δ′ = γθ(γ) = γδγ⁻¹`, which has the minimal polynomial
of `δ`. The full twisted centralizer `{g : g⁻¹γθ(g) = γ}` is the group of `g` with
`g (γJ) ᵗg = γJ`, and it commutes with `δ′`. Let `k[δ′]` be the commutative semisimple subalgebra
of `M_{2n}(k)` generated by `δ′`, and `z ↦ z̄` its involution with `δ̄′ = δ′⁻¹`. The following
hold.

- **The centre.** The centre of the full twisted centralizer is the group of `z ∈ k[δ′]^×` with
  `z z̄ = 1`. Its `k`-split part is trivial if and only if every `k`-irreducible
  factor of the minimal polynomial of `δ` is self-reciprocal; over `ℝ`, if and only if every
  eigenvalue of `δ` has modulus `1`.
- **The block decomposition.** As a `k`-group, the twisted centralizer is the product, over the
  `k`-irreducible factors `P` of the minimal polynomial of `δ`, of the following groups: the
  restriction of scalars of a general linear group over `k[X]/(P)` for each pair `{P, P*}` with
  `P ≠ P*`, where `P*` is the reciprocal polynomial; the restriction of scalars of a unitary group
  of `k[X]/(P)` over its subfield fixed by the bar, for each self-reciprocal `P ≠ X ± 1`; a
  symplectic group on the `−1`-eigenspace of `δ′`; and an orthogonal group `O(V_1, q_1)` of a
  non-degenerate quadratic form `q_1` on the `1`-eigenspace `V_1` of `δ′`. Both eigenspaces have
  even dimension.
- **Ellipticity.** `γ` is `θ`-elliptic over `k` if and only if every `k`-irreducible factor of the
  minimal polynomial of `δ` is self-reciprocal and `(V_1, q_1)` is not a hyperbolic plane. When
  `dim V_1 = 2`, `SO(V_1, q_1)` is a one-dimensional torus, central in `I_γ`, and `k`-split exactly
  when `q_1` is isotropic. The split parts of the centre of `I_γ` and of the centre of the full
  twisted centralizer differ only through this torus, and the Conventions use the centre of `I_γ`.

[CC09, footnote 11] writes the centre of the centralizer of `δ` as `G_m·D`, with `D` the Zariski
closure of the group generated by `δ`, and concludes that the centre of the twisted centralizer is
`{±1}·D`; the centre of the centralizer of `δ` is `k[δ]^×`, and the description above corrects
the conclusion. The set of `θ`-semisimple classes over a local field is given its usual topology,
and `TO_γ` is continuous in `f`.

*Needs:* EndoscopicTransferAndUnitaryTraceComparison §1.16.

**Checks.**

- `n = 1`: `θ(g) = J ᵗg⁻¹ J⁻¹ = (det g)⁻¹ g′`, where `g′` is the conjugate of `g` by
  `diag(1, −1)`. Then `θ(J) = J`, so `θ(J)J = 1`, and the twisted centralizer of `J` is `O(2)`, so
  `J` is `θ`-elliptic over `ℝ`.
- `γ = 1 ∈ GL_{2n}`: its twisted centralizer `{g : θ(g) = g}` is the orthogonal group of the
  symmetric form `J`, of dimension `n(2n − 1)`, which is not a torus. For `n = 1` this form is a
  hyperbolic plane, `I_1 = SO(1, 1) ≅ G_m` is split, and `1` is not `θ`-elliptic over any `k`; for
  `n ≥ 2`, `I_1 = SO(J)` has finite centre and `1` is `θ`-elliptic.
- `n = 1`, `k = ℝ`, `γ = J R_α` with `2α = 2π/3` (notation of §1.2): `δ` is a rotation of order
  `3`, the twisted centralizer is `SO(2)`, and its centre `SO(2)` is not the six-element group
  `{±1}·D`.

### 1.2 The norm to `SO_{2n+1}`

Let `k` be `ℝ`, a `p`-adic field or a number field. For strongly `θ`-regular `γ ∈ G(k)`, the
eigenvalues `Λ` of `θ(γ)γ` are distinct and form a set stable under `x ↦ x⁻¹`. A norm of `γ` is a
strongly regular semisimple `h ∈ H(k)` whose eigenvalues are `−Λ ∪ {1}`.

**Theorem (Waldspurger).** The norm is a bijection from stable `θ`-conjugacy classes of strongly
`θ`-regular elements of `G(k)` onto stable conjugacy classes of strongly regular semisimple
elements of `H(k)` [CC09, Prop. 2.4].

It extends to `θ`-semisimple elements: the class of `Nγ` in `SO_{2n+1}(k̄)` has spectrum
`{−x_1^{±1}, …, −x_n^{±1}, 1}` when `θ(γ)γ` is conjugate to `diag(x_1, …, x_n, x_n⁻¹, …, x_1⁻¹)`.
Over `ℝ`, `Nγ` meets `SO(2n+1, ℝ)` if and only if every eigenvalue of `θ(γ)γ` has modulus `1`, and
then in a single conjugacy class; we say that `γ` has elliptic norm. A `θ`-elliptic `γ` has
elliptic norm (§1.1). Conversely, a `γ` of elliptic norm is `θ`-elliptic when `1` is not an
eigenvalue of `θ(γ)γ`, in particular when `γ` is strongly `θ`-regular, but not in general: the
identity of `GL_2(ℝ)` has elliptic norm and is not `θ`-elliptic. The sentence of [CC09, §2.7]
before Lemma 2.10 states the equivalence without this restriction. For `γ ∈ G(ℝ)` of elliptic
norm we regard `Nγ` as a conjugacy class of `H_c`. The same statements hold
for `θ₀` with the norm `N₀(δ) = N(δD)` [CC09, §4.7].

Over a number field `F`, stable `θ₀`-classes of `θ₀`-semisimple elements of `G(F)` correspond to
stable classes of semisimple elements of the quasi-split `SO_{2n+1}(F)`. These are classified by
the reciprocal polynomials `P(X) ∈ F[X]` of degree `2n` with `P(X) = X^{2n}P(X⁻¹)` [CC09, proof of
Prop. 4.12].

The real elliptic norm is explicit [CC09, §2.5]. Let `R_α` be the rotation by
`(α_1, …, α_n)` in the planes `(e_i, e_{2n+1−i})`. Then
`N(J R_α) = (−e^{2iα_1}, …, −e^{2iα_n})` in the maximal torus `(U(1))^n` of `H_c`.

*Needs:* §1.1; EndoscopicTransferAndUnitaryTraceComparison §§1.4, 1.16; ReductiveGroupsPartII
§RG2.5.1.

**Checks.**

- `n = 1`, `k = ℝ`, `γ = J R_α`: `N(γ) = −e^{2iα} ∈ SO(2)`, and `N(J) = diag(−1, −1, 1) ∈ SO(3)`.
- `N(1) = diag(−1, …, −1, 1)`, not `1`: the identity has `θ(1)·1 = 1`, while the class of norm
  `1` is that of the `δ` with `θ(δ)δ = −1`.
- `n = 1`: `1` and `J` have the same norm `diag(−1, −1, 1)`, a class of `SO(3, ℝ)`, but only `J` is
  `θ`-elliptic (§1.1): the twisted centralizer of `1` is `O(1, 1)` and that of `J` is `O(2)`.

### 1.3 The principal element `γ₀`

Let `γ₀ = diag(1_n, −1_n) ∈ G(ℚ)`.

- `γ₀θ(γ₀) = −1`.
- Up to twisted conjugacy over any field `k` of characteristic `0`, `γ₀` is the unique
  `θ`-semisimple element with `γθ(γ) = −1`.
- Its twisted centralizer is the symplectic group of the alternating form `γ₀J`, so `γ₀` is
  `θ`-elliptic over every `k`.
- Its stable twisted class equals its twisted class, since every invertible alternating matrix is
  congruent to `γ₀J` and `H¹(k, Sp_{2n}) = 0`.
- Its norm is `1`, and it is the unique `θ`-semisimple class over `ℚ` of trivial norm.

[CC09, Lemma 3.16 and §3.15.1.] The element `δ₀ = γ₀D` plays the same role for `θ₀`, locally and
globally [CC09, §4.7].

*Needs:* §§1.1–1.2; Mathlib `Matrix.symplecticGroup`.

**Checks.**

- `n = 1`: `γ₀ = diag(1, −1)`, `γ₀J = [[0, 1], [−1, 0]]`, and the twisted centralizer is
  `SL_2 = Sp_2`.
- `γ = 1` satisfies `γθ(γ) = JJ⁻¹ = 1 ≠ −1`, so it is not in the class of `γ₀`.

### 1.4 The Whittaker automorphism `θ₀` and Whittaker-normalized intertwiners

Let `α` be a non-trivial additive character of a local field, or of `𝔸/F`. Let `ψ` be the generic
character of the upper unipotent `U` given by `ψ(u) = α(u_{12} + ⋯ + u_{2n−1,2n})`. Then
`ψ(θ₀ u) = ψ(u)`. Let `π` be an irreducible generic `θ₀`-stable representation. There is a unique
involutive intertwiner `A^W : π → π ∘ θ₀` fixing the `ψ`-Whittaker functional; this is the
Whittaker normalization.

The following hold [CC09, §4.7, Lemma 4.9].

- On `p`-adic `I(χ)`, `A_{θ₀} = π(D)A_θ` is an involutive intertwiner for `θ₀`.
- The translation `h(g) = f(gD)` satisfies `TO^{θ₀}_{γD}(h) = TO^θ_γ(f)` and
  `tr(A_{θ₀}π(h)) = tr(A_θπ(f))`.
- On a self-dual unramified principal series `ind(χ_1, …, χ_n, χ_n⁻¹, …, χ_1⁻¹)`, the operator
  `f(g) ↦ f(θ₀(g))` is `A^W` and fixes the spherical vector.

Globally, the Whittaker functional `ϕ ↦ ∫_{U(F)\U(𝔸)} ψ⁻¹(u)ϕ(u) du` on cusp forms is
`θ₀`-invariant. Hence on a `θ₀`-stable cuspidal `Π`, `I_{θ₀}ϕ = ϕ ∘ θ₀` is
`⊗_{v ∈ S} A^W_v ⊗ A^{W,S}`, where `A^{W,S}` is the tensor product of the unramified operators
[CC09, §4.13]. The Whittaker-normalized operator on the holomorphic family `I(δ_i ⊗ χ_i)` has
constant sign relative to any algebraic involutive family, because the normalized intertwining
operator is holomorphic.

*Needs:* §§1.1–1.3; AutomorphicLFunctionsAndLocalFactors §§AL.3.1.1, AL.3.1.2, AL.3.4.1, AL.3.4.2;
SmoothRepresentationsOfLocalGroups §§SR.2.3, SR.4.3.

**Checks.**

- `n = 1`: `J₀ = [[0, 1], [−1, 0]]`, `J₀² = −1`, and `θ₀(g) = (det g)⁻¹ g`; the generic character
  `u ↦ α(x)` is `θ₀`-invariant because `θ₀` fixes `u`.
- Replacing `A^W` by `−A^W` changes the sign of every twisted trace. The normalization is a
  choice of sign, not a scalar ambiguity.

### 1.5 `θ`-stable automorphic representations

For a cuspidal automorphic `Π` of `GL_N(𝔸_F)`, the following are equivalent:

- `Π ∘ θ ≅ Π`;
- `Π ∘ θ₀ ≅ Π`;
- `Π̌ ≅ Π`.

Indeed `ϕ ↦ ϕ ∘ θ` preserves cusp forms. At every unramified place, `π_v ∘ θ` is the unramified
representation with inverted Satake parameter, which is that of `π̌_v`. Strong multiplicity one
then identifies `Π ∘ θ` with `Π̌`. On the cuspidal spectrum, `I_θ ϕ = ϕ ∘ θ` permutes the
isotypic components, and the twisted trace of `R(f)I_θ` is the sum over `θ`-stable cuspidal `Π`
of `tr(Π(f)I_θ|_Π)`.

*Needs:* §1.4; AutomorphicLFunctionsAndLocalFactors §§AL.3.4.3, AL.3.7.1;
SmoothRepresentationsOfLocalGroups §SR.4.3; AutomorphicSpectralTheory §§4.3–4.6.

**Checks.**

- `N = 1`: `θ(x) = x⁻¹`, and a Hecke character `χ` is `θ`-stable if and only if `χ² = 1`.
- A cuspidal `Π` with non-trivial central character `ω` and `ω² ≠ 1` is not `θ`-stable, since
  `Π ∘ θ` has central character `ω⁻¹`.

## Layer 2: the real place

### 2.1 Cohomological `θ`-discrete series of `GL_{2n}(ℝ)`

For `p ∈ ½ + ℤ`, `δ(p)` is the discrete series of `GL_2(ℝ)` with Langlands parameter the induction
to `W_ℝ` of `z ↦ z^p z̄^{−p}`. It has trivial central character. For `p_1 > ⋯ > p_n > 0` in
`½ + ℤ`, let `π = ind_P^G(δ(p_1) ⊗ ⋯ ⊗ δ(p_n))`, unitarily induced from the parabolic of type
`(2, …, 2)`. The following hold [CC09, §2.1, §2.7].

- `π` is irreducible, tempered, self-dual and `θ`-stable.
- `π` has non-zero `(𝔤, K)`-cohomology with coefficients in the algebraic representation of
  highest weight
  `m(π) = (p_1 − (2n−1)/2, …, p_n − ½, −p_n + ½, …, −p_1 + (2n−1)/2)`.
  In particular `π` is regular algebraic in the sense of AutomorphicGaloisRepresentationsPartII
  §AG2.0.2, and `π|det|^{(2n−1)/2}` has integral infinitesimal character.
- The Langlands parameter of `π` factors through `Sp_{2n}(ℂ)` and is discrete for `H`. It
  therefore defines a finite-dimensional representation `π_H` of `H_c` with highest weight
  `(p_1, …, p_n) − ρ_H`, where `ρ_H = ((2n−1)/2, …, ½)`.
- `π ↦ π_H` is a bijection from these `π` to the irreducible representations of `H_c`. We write
  `π_λ` for the `π` with `π_H = V_λ`.
- `π_λ` is `θ`-discrete: it is isolated among the irreducible tempered `θ`-stable representations.
- An irreducible unitary generic `θ`-stable representation with the infinitesimal character of
  `π_λ` is isomorphic to `π_λ`.

*Needs:* AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.2; ArithmeticLocallySymmetricSpaces
§§ALS.F.5, ALS.F.7; AutomorphicSpectralTheory §§0.48–0.49; §1.5.

**Checks.**

- `n = 1`, `p_1 = ½`: `π = δ(½)`, the discrete series of weight `2`, with cohomology in the trivial
  representation (`m(π) = (0, 0)`) and `π_H` the trivial representation of `SO(3)`.
- `n = 1`, `p_1 = 3/2`: `m(π) = (1, −1)` and `π_H` is the adjoint representation of `SO(3)`, of
  dimension `3`.

### 2.2 Twining characters of algebraic representations

Let `V` be an irreducible algebraic representation of `GL_{2n}(ℂ)` with `θ`-invariant highest
weight `m`, extended to `G⁺(ℂ)`. Let `V_H` be the representation of `H_c` attached to it as in
§2.1. Then, for a suitable extension and every `θ`-regular `g`,
`tr(gθ | V) = tr(Ng | V_H)` [CC09, (2.5)].

The proof realizes `V` by Borel–Weil in the cohomology of the line bundle `L_m` on
`G(ℂ)/B(ℂ)` and applies the holomorphic Atiyah–Bott fixed-point formula to `gθ`. The fixed points
are indexed by the centralizer of `θ` in `W(G(ℂ)) = S_{2n}`, which is `W_H`, and the local
contributions are the terms of the Weyl character formula of `H` at `Ng` [CC09, proof of
Thm. 2.12].

*Needs:* §1.2; §0.1; ClassicalGroups Layer 3A;
LieHighestWeight §6.2.

**Checks.**

- `V` trivial: both sides equal `1`.
- `n = 1`, `V = det^0 ⊗ Sym²(std) ⊗ det⁻¹` (the adjoint representation of `PGL_2`) at `g = J`:
  `Nγ = diag(−1, −1, 1) ∈ SO(3)` has trace `−1` on `V_H = ℂ³`, and `Jθ` acts on the adjoint
  representation with trace `−1`.

### 2.3 Twisted characters on the elliptic set

Let `π = π_λ`. Its twisted character `Θ_{π,θ}(g) = Θ_{π⁺}(θg)` is an analytic function on the
strongly `θ`-regular set. For a suitable involutive `A : π → π ∘ θ`, and every `g` with strongly
regular elliptic norm, `Θ_{π,θ}(g) = Θ_{π_H}(Ng)` [CC09, Thm. 2.6]. In particular `Θ_{π,θ}` is
invariant under stable twisted conjugacy on that set.

The proof is Bouaziz's character formula for non-connected real reductive groups [Bou,
Prop. 6.1.2], built here for `G⁺(ℝ)` and the representations `π_λ`. Let `f ∈ 𝔤^*` be the form
attached to `π` by the orbit method, with stabilizer `T_ℂ ∪ θJT_ℂ`. Let `τ` be the character of the
metaplectic double cover of that stabilizer with `τ(ε) = −1` and `τ|_{T_ℂ} = ∏ z^{p_i} z̄^{−p_i}`.
On `s = θJR_α`, Bouaziz's formula gives `Θ_{π,θ}(JR_α) = Σ_{w ∈ W_H} ε(w)·wτ(s)ρ_l(s)/D(s)`.
Here `D(s) = det(1 − s)|_{l ∩ q}` for a `s`-stable Lagrangian `l`. On the representative
`θx` with
`x = diag(x_1, …, x_n, x_n⁻¹, …, x_1⁻¹)` one has
`D = ∏_i (1 + x_i²) ∏_{i<j}(1 − x_i²/x_j²)(1 − x_i²x_j²)`, the Weyl denominator of `H` at `Nx`. By
the Weyl character formula of `H_c` the formula becomes `±Θ_{π_H}(Nx)` [CC09, §2.5].

This section is Bouaziz's theory of characters of non-connected real reductive groups,
specialized to `GL_{2n}(ℝ) ⋊ ⟨θ⟩`. It is the largest analytic input of Layer 2 and is built here
because no roadmap owns twisted characters of real groups.

*Needs:* §2.1; §2.2; §1.2; §0.1; EndoscopicTransferAndUnitaryTraceComparison §6.13;
AutomorphicSpectralTheory §§0.48–0.49.

**Checks.**

- `n = 1`: `θ` is inner up to the central character, `π = δ(p)`, `π_H` has dimension `2p`, and
  the identity is the value of the discrete-series character of `PGL_2(ℝ)` on the compact torus.
- Replacing `A` by `−A` changes the sign of `Θ_{π,θ}`. The statement fixes `A`, and the sign is
  made explicit in §1.4 and §6.3.

### 2.4 Twisted pseudo-coefficients and non-elliptic vanishing

There is a `K_∞`-finite `f_π ∈ C_c^∞(G(ℝ))` with `tr(π(f_π)A) = 1` and `tr(ρ(f_π)A_ρ) = 0` for
every irreducible tempered `θ`-stable `ρ ≇ π`. Its supports can be chosen in one compact set as `λ`
varies [CC09, (2.2)–(2.3), §3.15.1]. This is Mezo's twisted Paley–Wiener theorem, owned by
EndoscopicTransferAndUnitaryTraceComparison §6.13.

Two tools of real harmonic analysis are built here.

- **Real semisimple descent.** Let `γ ∈ G(ℝ)` be `θ`-semisimple and `I = I_γ`. There is an open
  neighbourhood `V` of `1` in `I(ℝ)`, stable under conjugation by `I(ℝ)`, such that for every
  `x ∈ V` the identity component of the twisted centralizer of `xγ` is contained in `I`, and equals
  the centralizer of `x` in `I` when `xγ` is strongly `θ`-regular. For every
  `f ∈ C_c^∞(G(ℝ))` there is `h ∈ C_c^∞(I(ℝ))` with `TO_{xγ}(f) = O^I_x(h)` for `x ∈ V` with `xγ`
  `θ`-semisimple, and `h(1) = TO_γ(f)`, for compatible Haar measures. This is the real form of the
  argument of §3.4 ([CC09, Lemma 3.11 and proof of Prop. 3.10], which [CC09, proof of Lemma 2.10]
  applies over `ℝ`): Labesse's analytic submersion `Y × V → γG(ℝ)`, `(y, u) ↦ y⁻¹uγθ(y)`
  [La1, Lemma 3.1.1], the twisted compactness lemma [A3, Lemma 2.1], and the comparison of
  centralizers [La1, Cor. 3.1.5].
- **Harish-Chandra's limit formula.** Let `I` be a connected reductive group over `ℝ` and `T` a
  fundamental (maximally compact) maximal torus of `I`. There are a constant `c ≠ 0` and a
  differential operator `ϖ` on `T(ℝ)` with constant coefficients such that, for every
  `h ∈ C_c^∞(I(ℝ))`, `h(1) = c · lim ϖ(Δ(t)O^I_t(h))` as `t → 1` through the regular elements of
  `T(ℝ)`, where `Δ` is the Weyl discriminant factor [HC66, pp. 33–34]. In particular `h(1) = 0`
  when the orbital integrals of `h` at the regular elements of `T(ℝ)` near `1` vanish.

The following hold [CC09, (2.4), Lemmas 2.9–2.10].

- **Parabolic descent.** For a `θ`-stable parabolic `P = MN` and strongly `θ`-regular `γ ∈ M`,
  `TO_γ(f) = D(γ)⁻¹ TO^M_γ(f^{(P)})`, with `D(m) = |det(1 − Ad(m)∘θ)|_𝔫|`.
- **Non-elliptic regular elements.** `TO_γ(f_π) = 0` for strongly `θ`-regular, non-`θ`-elliptic
  `γ`. Descend to `M`, then use the twisted character support theorem of Kottwitz–Rogawski and
  the twisted Harish-Chandra lemma `tr(π_M(h)A) = tr(Ind π_M(f)A_G)`, together with (2.3).
- **Semisimple elements without a compact maximal torus.** `TO_γ(f_π) = 0` for `θ`-semisimple `γ`
  such that `I_γ(ℝ)` has no compact maximal torus. This includes every non-`θ`-elliptic `γ`, since
  every maximal torus of `I_γ` contains the identity component of the centre of `I_γ`. Apply the
  real descent at `γ`. For `x ∈ V` with `xγ` strongly `θ`-regular, the identity component of the
  twisted centralizer of `xγ` is a maximal torus of `I_γ`, which has a non-trivial split part, so
  `xγ` is not `θ`-elliptic and `O^{I_γ}_x(h) = TO_{xγ}(f_π) = 0` by the previous bullet. These `x`
  are dense among the regular elements of `V`, so the limit formula gives `TO_γ(f_π) = h(1) = 0`.

[CC09, Lemma 2.10] proves the third bullet for non-`θ`-elliptic `γ`; the same argument applies
whenever `I_γ(ℝ)` has no compact maximal torus, which can happen at `θ`-elliptic `γ` (§2.6).

*Needs:* §2.1; §1.1; EndoscopicTransferAndUnitaryTraceComparison §§6.13, 6.17;
AutomorphicSpectralTheory §6.18.

**Checks.**

- Changing `f_π` by a function all of whose tempered twisted traces vanish changes no twisted
  orbital integral (twisted Kazhdan density, EndoscopicTransferAndUnitaryTraceComparison §6.13).
- For `n = 1`, `f_π` is an ordinary pseudo-coefficient of a discrete series of `PGL_2(ℝ)`, and its
  orbital integrals at split regular elements vanish.

### 2.5 Labesse's twisted Lefschetz function for trivial coefficients

Let `π_0` be the unique tempered representation of `G(ℝ)` with cohomology in the trivial
representation, namely `p(π_0) = ((2n−1)/2, …, ½)`. Construct its twisted pseudo-coefficient
`f_0` by the cohomological method of Labesse [La1, App. A]. Its twisted traces are twisted
Lefschetz numbers of `(𝔤, K)`-cohomology. Its twisted orbital integrals vanish at non-`θ`-elliptic
`θ`-semisimple elements. At a `θ`-elliptic `θ`-semisimple `γ` they equal `e(γ)`, for Labesse's
measure normalization [La1, §A.1]. Here `e(γ)` depends on `γ` and not on any coefficient. It is
`0` when `I_γ(ℝ)` has no compact maximal torus (§2.4), `±1` when it has one, and `1` at strongly
`θ`-regular `θ`-elliptic `γ`, whose twisted centralizer is `U(1)^n` [CC09, proof of Thm. 2.12;
La1, Thm. A.1.1]. EndoscopicTransferAndUnitaryTraceComparison §6.10 records that Clozel–Labesse
correct a missing centralizer sign in [La1, Thm. A.1.1], and that their integral vanishes when the
centralizer has no discrete series; the value `e(γ)` here is the corrected one.

*Needs:* §2.4; EndoscopicTransferAndUnitaryTraceComparison §§2.10, 6.10, 6.13;
ArithmeticLocallySymmetricSpaces §ALS.F.7.

**Checks.**

- `n = 1`: `f_0` is the Euler–Poincaré function of `PGL_2(ℝ)` for the trivial coefficient, up to
  the sign `(−1)^{q}`, and its orbital integral at a regular elliptic element is a positive
  constant.

### 2.6 Elliptic twisted orbital integrals of pseudo-coefficients

The first statement is [CC09, Thm. 2.12]. Let `γ ∈ G(ℝ)` be `θ`-semisimple.

- (i) If `γ` is not `θ`-elliptic, `TO_γ(f_π) = STO_γ(f_π) = 0`.
- (ii) If `γ` is `θ`-elliptic, then `TO_γ(f_π) = e(γ)Θ_{π_H}(Nγ)` for a choice of positive measures
  on `G(ℝ)` and `I_γ(ℝ)` independent of `π`, with `e(γ)` the value of §2.5, independent of `π`:
  `e(γ) = ±1` when `I_γ(ℝ)` has a compact maximal torus, and `e(γ) = 0` otherwise. In particular
  these integrals are stable.

[CC09, Thm. 2.12(ii)] states `e(γ) = ±1` at every `θ`-elliptic `γ`; the case without a compact
maximal torus, where the integral vanishes by §2.4, is the correction.

The second is [CC09, Cor. 2.13]. For `κ ≠ 1` in the dual of `D(T, G, ℝ) = H¹(ℝ, T)`, the
`κ`-orbital integral `TO_{δ,κ}(f_π) = Σ_d ⟨κ, d⟩ TO_{dδ}(f_π)` vanishes. By descent the same holds
at every `δ` of elliptic norm, so `f_π` is stabilizing in Labesse's sense.

The proof of (ii) sets `g_π = Θ_{ρ,θ}·f_0`, with `ρ` the algebraic representation of §2.1, and
computes `TO_γ(g_π) = Θ_{ρ,θ}(γ)TO_γ(f_0) = e(γ)·tr(Nγ | V_H)` by §2.5 and §2.2. It remains to
show that `g_π` has the twisted traces of `f_π` on all tempered `θ`-stable `τ`.

- For cohomological `τ`, the twisted Weyl integration formula, §2.3 and the orthogonality
  relations of `H_c` give `δ(τ, π)`.
- For the remaining `τ`, the trace is that of `f_0` on `τ ⊗ ρ`. No constituent of `τ ⊗ ρ` has the
  trivial infinitesimal character, so the trace vanishes [CC09, (2.6)–(2.9)].

In the `θ₀` normalization of §1.4, write `h_π(g) = f_π(gD)`. Then `TO_{δ₀}(h_π) = ε(π) dim π_H`
for a sign `ε(π)`, and for `δ` of elliptic norm `TO_δ(h_π) = ε(δ)·tr π_H(N₀δ)` with
`ε(δ) ∈ {0, ±1}` independent of `λ` [CC09, (4.5), Prop. 4.14]. Here `ε(δ) = 0` when `δ` is not
`θ₀`-elliptic (§1.2) or its twisted centralizer has no compact maximal torus over `ℝ`.

*Needs:* §§2.2–2.5; §1.2; EndoscopicTransferAndUnitaryTraceComparison §§2.4, 2.11;
LieGroups §6.9.

**Checks.**

- At `γ = J` (`n = 1`, `Nγ = diag(−1, −1, 1) ∈ SO(3)`, the rotation by `π`) and `π_H = V_λ`, the
  integral is `±θ_λ(Nγ) = ±(−1)^λ`, bounded in `λ`, while at `γ₀` it is `±(2λ + 1)`. This is the
  dichotomy that §0.1 and §6.5 use.
- `n = 3`, `γ = 1 ∈ GL_6(ℝ)`: `I_γ = SO(3, 3)` has finite centre, so `γ` is `θ`-elliptic, but its
  rank `3` exceeds the rank `2` of its maximal compact subgroup `S(O(3) × O(3))`. So
  `TO_γ(f_π) = 0` and `e(γ) = 0`, although `Θ_{π_H}(Nγ) = 1` for `π_H` trivial.
- `κ`-orbital integrals of a function that is not stabilizing need not vanish; the conclusion uses
  the specific `f_π`.

## Layer 3: twisted Euler–Poincaré functions at a non-archimedean place

In this layer `F` is a non-archimedean local field of characteristic `0` and `G` is a connected
reductive group over `F`. `θ` is an `F`-automorphism of `G` of finite order `h`, and `G⁺` is
`G ⋊ ℤ/h`. `S` is the maximal split central torus, `S^θ` its largest `θ`-fixed subtorus,
`P(z) = det(1 − zθ | X^*(S))`, and `q(G)` is the split rank of `G/S`. `St` is the Steinberg
representation, the unique irreducible quotient of `C^∞(B(F)\G(F))` for a minimal parabolic `B`,
extended to `G⁺(F)` through an element `θ_B ∈ G(F)θ` with `θ_B(B) = B`. `ε(θ)` is the sign by which
such a `θ_B`, normalizing a maximal split torus `S′` of `B`, acts on `Λ^{q(G)}X^*(S′/S)`
[CC09, §3.4.1].

### 3.1 Smooth cohomology of `p`-adic reductive groups

`H^i(G(F), V) = Ext^i(1, V)` in the category of smooth representations. Build the following.

- **Computation by the building.** For smooth `V`, `H^i(G(F), V)` is computed by the complex of
  `G(F)`-equivariant alternating functions on oriented polysimplices of the Bruhat–Tits building
  [Casselman–Wigner; BW, X.2]. It is finite-dimensional for admissible `V`, and zero for
  `i > q(G) + dim S`.
- **Tori.** `H^i(S(F), 1) ≅ Λ^i(X^*(S) ⊗ ℂ)` canonically, through the valuation
  `S(F)/S(F)^0 ≅ X_*(S)` [BW, X.2.6].
- **Hochschild–Serre.** For smooth `V` there is a spectral sequence
  `E_2^{p,q} = H^p(G(F)/S(F), H^q(S(F), V)) ⇒ H^{p+q}(G(F), V)`. When `V` is the restriction of a
  representation of `G⁺(F)`, `G⁺(F)/G(F)` acts on it compatibly with its action on the abutment.
  When `S(F)` acts trivially on `V`, `E_2^{p,q} = H^q(S(F), 1) ⊗ H^p(G(F)/S(F), V)`. This is the
  form in which [CC09, proof of Prop. 3.6] uses [Hitta].
- **Shapiro.** `H^i(G(F), Ind_P W) ≅ H^i(M(F), W)` for smooth induction from a parabolic
  `P = MN`, equivariant for an element normalizing `(P, M)` [BW, X.4.2].
- **Borel–Casselman.** An irreducible `W` with `H^i(G(F), W) ≠ 0` for some `i` is a constituent of
  `C^∞(B(F)\G(F))` [BW, X.2.4, X.4.3].
- **Casselman.** Suppose `G(F)` has compact centre. If `V` is irreducible tempered and
  `H^i(G(F), V) ≠ 0`, then `i = q(G)` and `V = St`. `H^i(G(F), 1) ≠ 0` only for `i = 0`. If `G` is
  quasi-simple and `V` is irreducible unitary with non-zero cohomology, then `V ∈ {St, 1}`
  [BW, XI.3.8–3.9].

The last two items are Casselman's computation of the cohomology of the Steinberg representation
and its vanishing theorem. Together with the building complex, they are a separate body of
theory, built here because no roadmap owns smooth cohomology of `p`-adic groups beyond compact
open subgroups.

*Needs:* SmoothRepresentationsOfLocalGroups §§SR.0d.1, SR.0d.2, SR.2.1, SR.2.2, SR.3.1, SR.3.3,
SR.3.4; SmoothRepresentationsOfLocalGroups §SR.2a.1; ReductiveGroupsPartII §§RG2.2.1–RG2.2.3.

**Checks.**

- `G = G_m`: `H^0 = H^1 = ℂ` and `H^i = 0` for `i ≥ 2`, matching `Λ^i(ℂ)`.
- `G = PGL_2(F)`: the tree computes `H^0(G, 1) = ℂ`, `H^1(G, 1) = 0` and `H^1(G, St) = ℂ`.

### 3.2 Lefschetz numbers of an automorphism

For an admissible representation `V` of `G⁺(F)`,
`Lef_G(θ, V) = Σ_i (−1)^i tr(θ | H^i(G(F), V))`. Then `Lef(θ, ·)` is not identically zero if and only if
`S^θ = 1`, if and only if `P(1) ≠ 0`. Assume `P(1) ≠ 0`, and let `V` be an irreducible unitary
representation of `G⁺(F)`. The following hold [CC09, Prop. 3.6].

- (i) `Lef(θ, 1) = P(1)` and `Lef(θ, St) = P(1)(−1)^{q(G)}ε(θ)`.
- (ii) If `V` is essentially tempered, `Lef(θ, V) ≠ 0` if and only if `V = St`.
- (iii) If `G/S` is quasi-simple, `Lef(θ, V) ≠ 0` if and only if `V ∈ {St, 1}`.

Moreover `Lef_G(θ, Ind_P W) = Lef_M(θ_M, Wδ_P^{1/2})` for a `θ`-stable pair `(P, M)` normalized by
`θ_M ∈ G(F)θ`. This vanishes when `W` is unitary and `P ≠ G` [CC09, Rem. 3.7].

The proof proceeds in three steps.

- Hochschild–Serre gives `Lef_G = Lef_S(θ, 1)·Lef_{G/S}` (3.1) for representations on which
  `S(F)` acts trivially.
- The torus case is (3.2).
- In the compact-centre case use Casselman's theorems. The sign comes from Shapiro's lemma for
  `C^∞(B(F)\G(F))` and the torus case for `S′` [CC09, proof of Prop. 3.6].

[BLS, Prop. 8.2(2)] asserts a non-vanishing that fails when `S^θ ≠ 1` [CC09, footnote 15]; the
statement here is the corrected one.

For `F = ℚ_ℓ`, `G = GL_{2n}` and `θ` of §1.1: `S = G_m`, `θ` inverts it, `S^θ = 1`, `P(1) = 2`,
`q(G) = 2n − 1` and `ε(θ) = (−1)^{n−1}` [CC09, Ex. 3.5]. The quotient `G/S = PGL_{2n}` is
quasi-simple.

*Needs:* §3.1; SmoothRepresentationsOfLocalGroups §§SR.3.3, SR.3.4.

**Checks.**

- `G = G_m`, `θ` trivial: `P(z) = 1 − z`, `P(1) = 0`, and indeed `Lef(1, 1) = 1 − 1 = 0`.
- `G = G_m`, `θ = inversion`: `P(1) = 2` and `Lef(θ, 1) = 1 − (−1) = 2`.

### 3.3 Twisted Euler–Poincaré functions

Assume `P(1) ≠ 0`. Define `f_EP` as follows.

- Fix a Haar measure on `G⁺(F)`. For each `G(F)`-orbit `s` of polysimplices of the building with
  `θ(s) = s`, choose `p_s ∈ s`. Let `f_s` be the function equal to the orientation character
  `sign_{p_s}` on `G⁺_{p_s} ∩ θG(F)` and zero elsewhere.
- Put `f_EP = Σ_{s, θ(s)=s} (−1)^{dim s} μ(G_{p_s})⁻¹ f_s`, as in (3.3) of [CC09].

The orientation character of a polysimplex is not the signature of a vertex permutation in
general [CC09, footnote 16].

Then `f_EP ∈ C_c^∞(θG(F))`, and `tr(π(f_EP)) = Lef_G(θ, V)` for every admissible representation
`(π, V)` of `G⁺(F)`. Moreover [CC09, Prop. 3.8]:

- (i) `f′_EP = ε(θ)(−1)^{q(G)}P(1)⁻¹ f_EP` is a pseudo-coefficient of `St`: its twisted trace is
  `1` on `St` and `0` on every other irreducible essentially tempered representation. If `G/S` is
  quasi-simple, it is also `0` on every irreducible unitary representation other than `St` and
  `1`.
- (ii) For semisimple `γ ∈ θG(F)`, the twisted orbital integral `O_γ(f_EP)` is non-zero if and only
  if `I_γ(F)` has compact centre. In that case `O_γ(f_EP)μ_I = μ_{EP, I_γ}`, Serre's Euler–Poincaré
  measure of `I_γ(F)`, whose sign is `(−1)^{q(I_γ)}`.

The proof of (ii) follows Kottwitz [K1, Thm. 2.2]. It uses the following facts.

- The fixed-point set `B^γ` is non-empty when the centre of `I_γ(F)` is compact, by the
  Bruhat–Tits fixed-point theorem applied to the orbit of a point fixed by a central power of `γ`.
- `B^γ` is a closed, contractible polysimplicial complex on which `I_γ(F)` acts with compact open
  stabilizers.
- Serre's theorem: the signed measure `Σ_p (−1)^{dim p} μ_I/μ_I(I_γ(F) ∩ G_p)` is non-zero if and
  only if `I_γ(F)` has compact centre, with sign `(−1)^{q(I_γ)}` [S1, §3.3, Prop. 28].
- For `p ∈ F(γ)`, `sign_p(γ) = (−1)^{dim p − dim(p ∩ B^γ)}`.

Serre's Euler–Poincaré measure is built here for `p`-adic groups.

*Needs:* §§3.1–3.2; ReductiveGroupsPartII §§RG2.2.1–RG2.2.3; SmoothRepresentationsOfLocalGroups
§§SR.1.1, SR.0.4; EndoscopicTransferAndUnitaryTraceComparison §6.4.

**Checks.**

- `G = PGL_2(ℚ_ℓ)`, `θ = 1`: `f_EP = μ(K)⁻¹1_K − μ(I′)⁻¹1_{I′}`, with `K` a vertex stabilizer and
  `I′` the stabilizer of an edge, taken with its orientation character. Its trace on the trivial
  representation is `1` and on `St` is `−1`.
- `GL_{2n}(ℚ_ℓ)`, `θ` of §1.1, `γ = γ₀`: `I_{γ₀} = Sp_{2n}` has compact (finite) centre, so
  `TO_{γ₀}(f_EP) ≠ 0`, with sign `(−1)^n`.

### 3.4 Non-semisimple twisted orbital integrals

If `f ∈ C_c^∞(θG(F))` has `O_γ(f) = 0` at every semisimple non-elliptic `γ ∈ θG(F)`, then
`O_γ(f) = 0` at every non-semisimple `γ` [CC09, Prop. 3.10]. In particular `O_γ(f_EP) = 0` at every
non-semisimple `γ` [CC09, Cor. 3.13].

The proof starts from the Jordan decomposition `γ = νσ` and writes `O_γ(f)` as an iterated
integral of ordinary orbital integrals of `f^M_g(m) = f(g⁻¹mσg)` on `M = I_σ`. It then uses the
following inputs.

- Arthur's compactness lemma in the twisted case [A3, Lemma 2.1].
- The analytic submersion `Y × V → σG(F)`, `(y, u) ↦ y⁻¹uσy` [La1, Lemma 3.1.1], which gives
  [CC09, Lemma 3.11].
- Descent: `O_{uσ}(f) = O^M_u(h)` for `u` near `1`.
- Rogawski's theorem: unipotent orbital integrals vanish when the regular orbital integrals vanish
  on a non-compact maximal torus [K1, p. 636].

[CC09, Rem. 3.12] notes that this result is used as well known but has no published proof; the
proof above is the target.

*Needs:* §3.3; EndoscopicTransferAndUnitaryTraceComparison §§2.16, 2.20, 6.17;
AutomorphicSpectralTheory §6.10.

**Checks.**

- `θ = 1`, `G = PGL_2(ℚ_ℓ)`: the regular unipotent orbital integral of `f_EP` is `0`, while that of
  the characteristic function `1_K` of `PGL_2(ℤ_ℓ)` is positive. The hypothesis of the
  proposition fails for `1_K`, whose split regular orbital integrals are positive.

## Layer 4: the place `p`

In this layer `G = GL_{2n}(ℚ_p)`, `P` is the upper parabolic of type `(n, n)` with Levi
`M = GL_n × GL_n`, `ω` is the unitary supercuspidal representation of the Summary, with `ω̌` not
an unramified twist of `ω`, and `X_nr ≅ ℂ^×` is the torus of unramified characters of `ℚ_p^×`.
`Γ ⊂ X_nr` is the finite group of `χ` with `ωχ ≅ ω`. Unitarity of `ω` is used in §4.1 and, through
it, in §6.4; it costs nothing in §6.5, since an unramified twist of `ω` re-indexes the family
`I(χ)`, and the `ω` of §7.3 is unitary.

### 4.1 The representations `I(χ_1, χ_2)`

Define `I(χ_1, χ_2) = ind_P^G(ωχ_1 ⊗ ω̌χ_2)`, with normalized induction. The following hold.

- **Irreducibility.** Every `I(χ_1, χ_2)` is irreducible. This is the Bernstein–Zelevinsky
  criterion for a product `ρ × ρ′` of two cuspidal representations, irreducible unless
  `ρ′ ≅ νρ` or `ρ ≅ νρ′` with `ν = |det|` [Zel80, Prop. 1.11; BZ77, Thm. 4.2], in the case where
  `ω̌` is not an unramified twist of `ω`. It is built here from derivatives and the geometric lemma.
- **The component.** The Bernstein component `s` of `I(1, 1)` is the set of all `I(χ_1, χ_2)`. Its
  Bernstein variety is `(X_nr/Γ)²`, and its centre `Z_s` is all of `ℂ[(X_nr/Γ)²]`, since no Weyl
  element preserves the cuspidal datum.
- **Self-duality.** `I(χ_1, χ_2)` is self-dual if and only if `χ_2 = χ_1⁻¹` modulo `Γ`; write
  `I(χ) = I(χ, χ⁻¹)`.
- **Unitarity.** `I(χ)` is unitary if and only if `χ` is unitary [CC09, §4.1]. The proof uses that
  `ω` is isomorphic to its conjugate-contragredient, that is, that `ω` is unitary, which [CC09]
  does not state.
- **The intertwiner.** Realize `I(χ)` as `ind_P^G(ωχ ⊗ (ωχ)^θ)` on functions with values in
  `V ⊗ V`. Then `A_θ f(g) = A_M f(θg)`, with `A_M(v ⊗ w) = w ⊗ v`, is an involutive intertwiner
  `I(χ) → I(χ) ∘ θ`. In the compact realization it is independent of `χ`.
- **The Langlands parameter.** `rec(I(χ)) = rec(ωχ) ⊕ rec(ω̌χ⁻¹)`.

*Needs:* SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.2.3, SR.3.1, SR.3.2, SR.5.1, SR.5.2;
SmoothRepresentationsOfLocalGroups §SR.2a.1; AutomorphicLFunctionsAndLocalFactors §AL.3.1.1.

**Checks.**

- `n = 1`, `ω` a unitary ramified character `ω_0` of `ℚ_p^×` with `ω_0² ≠ 1` on `ℤ_p^×`: `I(χ)`
  is the principal series `ω_0χ × ω_0⁻¹χ⁻¹`, irreducible because `ω_0²χ²` is never `|·|^{±1}`.
- Unitarity of `ω` is needed. For `n = 1` and `ω = ω_0|·|^s` with `s ≠ 0` real, `ω̌` is still not
  an unramified twist of `ω`, but `I(1) = ω_0|·|^s × ω_0⁻¹|·|^{−s}` is neither tempered nor a
  complementary series, so it is not unitary, while `I(|·|^{−s})` is unitary.
- `n = 1`, `ω` an unramified character: the hypothesis fails, and `ω × ω⁻¹` can be reducible
  (`ω = |·|^{1/2}`).

### 4.2 Positive pseudo-coefficients

There is `f_p ∈ C_c^∞(G)` with the following properties [CC09, Prop. 4.2].

- (ii) `χ ↦ tr(A_θ I(χ)(f_p))` is algebraic on `X_nr` and `> 0` on unitary characters.
- (iii) For every irreducible `θ`-stable `π` and every intertwiner `A : π ≅ π ∘ θ`,
  `tr(Aπ(f_p)) = 0` unless `π` is some `I(χ)`.

The same holds with `A_θ` replaced by any algebraic family of involutive intertwiners on `I(χ)`.
In particular it holds for the Whittaker-normalized family for `θ₀` of §1.4, after the translation
`f ↦ f(·D)`.

The proof takes `f` with `tr(A_θ I(1)(f)) ≠ 0` and projects it to `s`, which gives (iii). Write
`F(z) = Σ a_n z^n` for its twisted trace on the diagonal torus `X_nr/Γ ≅ ℂ^×`. Convolve with
`h ∈ Z_s` whose image is `H(z) = Σ ā_n z^{−n}`. The result has trace `|F|²` on the unitary circle,
and a finite sum of such functions is strictly positive there.

*Needs:* §4.1; SmoothRepresentationsOfLocalGroups §§SR.3.2, SR.0.4; §1.4.

**Checks.**

- The construction does not give positivity at non-unitary `χ`: there `H(z)F(z)` is not `|F(z)|²`.
- (iii) needs the projection to `s`. The characteristic function of `GL_{2n}(ℤ_p)`, which is
  `θ`-stable, has twisted trace `1` on every spherical `θ`-stable principal series, since `A` fixes
  the spherical vector (§1.4). The unramified representations would then contribute at `p`.

### 4.3 Stability of the twisted character of `I(χ)`

The twisted character `Θ_{χ,θ}` of `(I(χ), A_θ)` is a locally integrable function, smooth on the
`θ`-regular set and invariant under twisted conjugacy
(EndoscopicTransferAndUnitaryTraceComparison §6.4(d)). It is invariant under stable twisted
conjugacy on the strongly `θ`-regular set [CC09, Prop. 4.5].

Its support lies in the elements twisted-conjugate into `M`, by the Atiyah–Bott formula for
twisted characters of induced representations [Clo1, Prop. 6]. For strongly `θ`-regular `g ∈ M`,
the twisted centralizers in `M` and `G` coincide. In `M`, `θ` acts as `(m_1, m_2) ↦ (θm_2, θm_1)`,
which is conjugate to the swap of the two factors. That is base change at a split place
[AC, Ch. I.5], and these centralizers are tori of `GL_n`, which are cohomologically trivial.

Consequently, for a positive pseudo-coefficient `f`, the stable twisted orbital integrals at
strongly `θ`-regular elements are not identically zero [CC09, Cor. 4.6]. Apply the twisted Weyl
integration formula to `f·Θ_{χ,θ}`.

*Needs:* §4.2; EndoscopicTransferAndUnitaryTraceComparison §§6.4, 2.16; AutomorphicSpectralTheory
§7.0a.

**Checks.**

- `n = 1`, `ω = ω_0` a character: `I(χ)` is a principal series and `Θ_{χ,θ}` vanishes off the
  elements twisted-conjugate into the diagonal torus.

### 4.4 The twisted trace Paley–Wiener theorem at a finite place

For `G = GL_N` over a `p`-adic field and `θ` of §1.1 or `θ₀`, the twisted trace map
`f ↦ (π ↦ tr(A_π π(f)))` sends `C_c^∞(G)` onto the twisted Paley–Wiener space. The target is
the space of functions on `θ`-stable standard modules that are regular on each unramified-twist
family, are compatible with the chosen intertwiners, and are supported on finitely many Bernstein
components. In particular, a regular function prescribed on the `θ`-stable families
`I(δ_1χ_1, …, δ_rχ_r)` of one component, vanishing on the others, is the twisted trace of a
compactly supported smooth function.

This statement is this roadmap's formulation of Rogawski's twisted trace Paley–Wiener theorem
[Ro], for an automorphism of finite order and no character twist, as [CC09, §§4.1, 4.13] uses it.
It is the surjectivity half of [HL, §3.1, Théorème], whose conditions (i) (finitely many Bernstein
components) and (ii) (regularity on each family of parabolically induced representations) are the
conditions above; [HL] prove it for every automorphism and character. It is built here because no
roadmap owns the trace Paley–Wiener theorem of `p`-adic groups, twisted or not.

*Needs:* SmoothRepresentationsOfLocalGroups §§SR.3.2, SR.3.3, SR.2.2; SmoothRepresentationsOfLocalGroups
§SR.2a.1; EndoscopicTransferAndUnitaryTraceComparison §§6.4, 2.20.

**Checks.**

- For `θ = 1` and `N = 1`, the statement is that every Laurent polynomial on each component of
  `Hom(ℚ_p^×, ℂ^×)` is the Mellin transform of a compactly supported smooth function.

### 4.5 Positive twisted pseudo-coefficients of tempered generic families

Let `π_q = ind_P(δ_1 ⊗ ⋯ ⊗ δ_r)` be a generic tempered `θ₀`-stable representation of
`GL_{2n}(ℚ_q)`, with `δ_i` square-integrable. Order the blocks so that `δ_i = δ_{r+1−i} ∘ θ₀` for
`i ≤ t` and `δ_i ≅ δ_i ∘ θ₀` for `t < i < r + 1 − t`. Construct the Whittaker-normalized intertwiner
`A^W` on the families `I(δ_i ⊗ χ_i)`, with `χ_i` unramified and the induced representation
`θ₀`-stable. On each family `A^W` has constant sign relative to the normalized intertwining
operator. There is `f_q ∈ C_c^∞(GL_{2n}(ℚ_q))` with the following properties [CC09, Lemma 4.16].

- (i) Among generic `θ₀`-stable representations, only the `I(δ_i ⊗ χ_i)` have non-zero twisted
  trace against `f_q`.
- (ii) `tr(A^W I(δ_i ⊗ χ_i)(f_q)) > 0` for unitary `χ_i`.

The function is built by applying §4.4 to the function `|F|²` of §4.2, written on the compact
torus of unitary `χ_i`.

*Needs:* §4.4; §1.4; SmoothRepresentationsOfLocalGroups §SR.3.3.

**Checks.**

- `π_q` unramified: `f_q` can be the unit of the spherical Hecke algebra, which has twisted trace
  `1` on every unramified `θ₀`-stable representation (§1.4).

## Layer 5: the twisted trace formula for `GL_N ⋊ θ`

In this layer `F` is a totally real number field, `G = Res_{F/ℚ}GL_N`, and `θ` is the automorphism
of §1.1 or `θ₀` applied at each place. Test functions are `K_∞`-finite at the real places, and the
quotient is by `A_G = ℝ_{>0}` embedded diagonally at the archimedean places.

### 5.1 The invariant twisted trace formula

On the component `Gθ`, construct the invariant distributions `I_geom(fθ)` and `I_spec(fθ)` and
prove `I_geom = I_spec`. The geometric side is the sum over Levi subsets and rational classes of
Arthur's coefficients times the invariant twisted orbital distributions. The spectral side is the
sum over `t ≥ 0`, in increasing order of `t`, of the discrete parts plus the intertwiner terms
[A2, Thms. 3.3, 4.4, §6]. The construction is that of
EndoscopicTransferAndUnitaryTraceComparison §6.19 for the unitary base-change spaces, applied to
the component `GL_N θ`. Its local inputs are the following:

- the twisted invariant distributions of EndoscopicTransferAndUnitaryTraceComparison §6.17;
- character support (Kottwitz–Rogawski);
- the real twisted Paley–Wiener theorem (Mezo, Delorme–Mezo),
  EndoscopicTransferAndUnitaryTraceComparison §6.13.

The Galois-cohomological hypothesis of [A1, p. 330] and [A2, p. 528] holds by [KR].

*Needs:* EndoscopicTransferAndUnitaryTraceComparison §§6.13, 6.17, 6.19; AutomorphicSpectralTheory
§§6.6, 6.12, 6.13, 6.15, 6.16.

**Checks.**

- `N = 1`: `θ(x) = x⁻¹`, and the formula is the twisted Poisson summation on
  `F^×\𝔸_F^1`. The geometric side is the sum over `γ ∈ F^×/(F^×)²` of `TO_γ`; the spectral side is
  the sum over quadratic Hecke characters.
- `θ = 1` in place of `θ` reduces to AutomorphicSpectralTheory §6.16.

### 5.2 The simple form with cuspidal places

A function `f` on `Gθ(F_v)` is cuspidal when its twisted orbital integrals at strongly
`θ`-regular elements that are not `F_v`-elliptic vanish. Ellipticity is defined for `θ`-semisimple
elements (Conventions); a twisted class, semisimple or not, has elliptic semisimple part when the
`θ`-semisimple part of its Jordan decomposition is `θ`-elliptic. The twisted analogues of
[A2, Thm. 7.1, Cors. 7.2–7.4] hold as follows.

- (a) If `f` is cuspidal at two places, every term of the geometric side with `M ≠ G` vanishes.
  Then `I_geom(f)` is a sum of `a^G(γ)I_G(γ, f)` over twisted classes `γ` with `F`-elliptic
  semisimple part, including non-semisimple classes, and `I_spec(f) = Σ_t I_{disc,t}(f)`.
- (b) Suppose moreover that at one cuspidal place `v_1` the twisted orbital integrals vanish at
  every element that is not semisimple and `F_{v_1}`-elliptic. Then
  `I_geom(f) = Σ_{γ θ-ss elliptic} v_γ TO_γ(f)`, a finite sum.
- (c) Suppose that at one place the twisted traces vanish on every constituent of a properly
  induced unitary `θ`-stable representation. Then `I_spec(f)` is the trace of `fθ` on the
  discrete spectrum `L²_disc(A_G G(F)\G(𝔸))`.

The proofs use the splitting formula, descent and the vanishing of `d_M^G(L_1, L_2)` for
`M ≠ G` [A2, §7]. For `GL_N`, [A2, Cor. 7.5] needs only cuspidality at two places, because
cuspidality at one place gives the hypothesis of (b) there [A2, p. 541]. Every element of
`GL_N(F_v)` that is not semisimple and `F_v`-elliptic lies in a class induced from a proper Levi
subgroup `M`, so its invariant orbital integral is that of the constant term `f_{v,M}`, which
vanishes. This uses that the centralizer of an elliptic semisimple element of `GL_N` is a general
linear group over a field, all of whose unipotent classes are induced. For `GL_N ⋊ θ` this fails:
the twisted centralizer of `γ₀` is `Sp_{2n}`, and for `n ≥ 2` the minimal unipotent class of
`Sp_{2n}` (partition `(2, 1^{2n−2})`) is induced from no proper Levi subgroup. The corresponding
non-semisimple twisted classes with semisimple part `γ₀` are not twisted-induced, and cuspidality
does not remove their terms. So (b) needs a separate hypothesis.

*Needs:* §5.1; AutomorphicSpectralTheory §§6.12, 6.13, 6.15.

**Checks.**

- The hypothesis of (b) holds at a place with a twisted Euler–Poincaré function (§3.4). It is not
  claimed for a real twisted pseudo-coefficient. The condition of (c) holds at a place with a
  twisted Euler–Poincaré function by §3.2 (Remark 3.7 of [CC09]).

### 5.3 The cuspidal form with an Euler–Poincaré place

Let `S_∞` be the real places of `F` and `w` a finite place. Let `f = ⊗f_v` with the following
local factors:

- at each `v ∈ S_∞`, a twisted pseudo-coefficient `f_{λ_v}` of §2.4, or its translate `h_{λ_v}`;
- at `w`, the twisted Euler–Poincaré function of §3.3;
- at the finite places outside a finite set, the unit of the spherical Hecke algebra.

Assume moreover one of the following:

- `λ_v ≠ 0` for some `v ∈ S_∞`;
- at some finite place `v`, the twisted traces of `f_v` vanish on every one-dimensional
  representation, as they do for the function `f_p` of §4.2.

Then `Σ_{γ θ-ss F-elliptic} v_γ TO_γ(f) = Σ_Π tr(R(f)I_θ, Π)`, the sum over `θ`-stable cuspidal
`Π`. The left side is a finite sum over a set of classes determined by a compact set containing
the support of `f` [CC09, Prop. 3.15, (4.6)].

The proof applies §5.2(b) at `w` (§3.4) with cuspidality at `S_∞` (§2.6). It applies §5.2(c) at `w`
(§3.2, Remark 3.7 of [CC09]). The discrete non-cuspidal spectrum is then excluded as follows.

- A residual `Π` of `GL_N` has `Π_w` non-generic unitary. By AutomorphicSpectralTheory §4.14a it
  is a Speh representation or a character of `det`.
- The twisted Euler–Poincaré function has zero trace on it unless `Π_w = 1` (§3.3(i), since `PGL_N`
  is quasi-simple).
- The remaining residual representations are one-dimensional, `χ ∘ det`, with archimedean
  infinitesimal character `ρ`. Under the first assumption `f_{λ_v}` kills them; under the second,
  `f_v` does.

Without either assumption the identity fails. For `n = 1`, `F = ℚ`, `λ = 0` and spherical units
away from `w`, the trivial representation contributes: the archimedean pseudo-coefficient has
twisted trace `−1` on it, the twisted Euler–Poincaré function `P(1) = 2` (§3.2(i)), and the units
`1`. [CC09, footnote 21] likewise asks for a sufficiently regular weight when the exclusion is
made at `∞`.

The infinitesimal-character sum over `t` reduces to a single `t`. This section replaces the
argument of [CC09, Prop. 3.15], which excludes the residual spectrum at `p` by Mœglin–Waldspurger.
Both exclusions apply in Theorem 3.2. Only this one applies in §6.3, where no place carries the
function of Layer 4 and the first assumption holds.

*Needs:* §§5.1–5.2; §§2.4, 2.6; §§3.2–3.4; §1.5; AutomorphicSpectralTheory §4.14a.

**Checks.**

- If `f_w` is replaced by the unit of the spherical Hecke algebra, (b) is not available and the
  geometric side keeps the non-semisimple elliptic terms of §5.2(a).

### 5.4 Stabilization of the strongly regular elliptic terms

Let `F = ℚ`, `f = ⊗f_v` as in §5.3 with `w = ℓ`. Let `f_∞` be stabilizing (§2.6), and `f_q`
supported on strongly `θ`-regular elements at a prime `q ≠ ℓ, p`. Then
`Σ_γ v_γ TO_γ(f) = α(G) Σ_δ STO_δ(f)`, the second sum over the same classes modulo stable twisted
conjugacy, with a constant `α(G) > 0`. The sum is uniformly finite for `f` of fixed support
[CC09, Lemma 4.11; KS, Ch. 7, (7.4.3), p. 106].

The proof proceeds as follows.

- For strongly regular `δ`, the rational classes in the stable class are parametrized by
  `ker[H¹(ℚ, I_δ) → H¹(ℚ, G)]`, and the adelic ones by the local `H¹(ℚ_v, I_δ)`.
- Poitou–Tate for the torus `I_δ` and the Kottwitz sign identity give the sum over `κ`.
- The terms with `κ ≠ 1` vanish because `TO_{δ,κ}(f_∞) = 0` (§2.6).

*Needs:* §5.3; §2.6; §1.2; EndoscopicTransferAndUnitaryTraceComparison §§1.4, 1.16, 2.4, 2.11, 6.5;
ArithmeticGaloisDuality §§R02.4.2, R02.4.3.

**Checks.**

- For `θ = 1` and an anisotropic torus `T`, the identity reduces to Kottwitz's count of the rational
  classes in an adelic stable class, weighted by `|ker¹(ℚ, T)|`.

## Layer 6: existence theorems

### 6.1 Existence from the stable formula

For every dominant `λ` there is a `θ`-stable cuspidal `π` of `GL_{2n}(𝔸_ℚ)` with the following
local components [CC09, Prop. 4.12]:

- `π_∞ ≅ π_λ`;
- `π_ℓ ≅ St`;
- `π_p ≅ I(χ)` for an unramified `χ`.

The proof fixes the support of the test function and uses the following steps.

- Choose strongly `θ`-regular `δ_v` with `STO_{δ_v}(f_v) ≠ 0` at `v = ∞, ℓ, p`, by §2.6, §3.3 and
  §4.3.
- Choose compact neighbourhoods `ω_v` of `δ_v` on which this persists.
- By weak approximation, choose `δ′ ∈ GL_{2n}(ℚ)` in `∏_{v ∈ S} ω_v`, where `S = {∞, ℓ, p, q}`.
  Take characteristic functions of small neighbourhoods at `q` and outside `S`.
- The reciprocal polynomials `P_δ` of the contributing stable classes have bounded `S′`-integral
  coefficients, so they form a finite set. Shrinking `ω_q` leaves only the class of `δ′`.
- Then `Σ STO = STO_{δ′}(f) ≠ 0` (§5.4), and the spectral side of §5.3 gives `π`. The
  function `f_p` at `p` supplies the second assumption of §5.3, so `λ = 0` is allowed.
- Its local components are forced as follows:
  - at `∞`, by §2.1 (genericity and the infinitesimal character);
  - at `ℓ`, by §3.3(i);
  - at `p`, by §4.2(iii).

*Needs:* §5.4; §5.3; §§2.1, 2.6; §3.3; §§4.2–4.3; §1.2; AdelicAlgebraicGroups §4.1.

**Checks.**

- The constant `α(G)` and the volumes are positive, so the sign of the stable sum is that of
  `STO_{δ′}(f_∞)STO_{δ′}(f_ℓ)STO_{δ′}(f_p)`, which is non-zero by the choice of the `ω_v`.

### 6.2 Temperedness

Let `Π` be a cuspidal automorphic representation of `GL_{2n}(𝔸_ℚ)` with the following properties:

- `Π̌ ≅ Π`;
- `Π_∞ ≅ π_λ`;
- `Π_ℓ ≅ St`.

Then `Π_q` is tempered at every prime `q`. At `q = ℓ`, `Π_ℓ ≅ St` is square-integrable modulo the
centre, hence tempered. For `q ≠ ℓ`, choose an imaginary quadratic `E` in which `ℓ` is inert
and `q` splits. Then `Π ≇ Π ⊗ η_{E/ℚ}`, since `St ⊗ η_ℓ ≇ St`, so `BC_{E/ℚ}(Π)` is cuspidal. It is
regular algebraic and conjugate self-dual, and its component at a place above `q` is `Π_q`.
AutomorphicGaloisRepresentationsPartII §AG2.5.12 gives temperedness. This replaces the appeal to
Harris–Taylor in [CC09, §4.13].

*Needs:* AutomorphicSpectralTheory §§7.0b, 7.1; AutomorphicGaloisRepresentationsPartII §§AG2.0.2,
AG2.0.3, AG2.2.5, AG2.5.12; §2.1; §1.5.

**Checks.**

- If `ℓ` splits in `E`, `η_ℓ` is trivial and the argument for cuspidality of the base change at
  `ℓ` is lost. The choice of `E` matters.

### 6.3 Constancy of the archimedean Whittaker sign

For dominant `μ`, define `ε(μ) = ±1` by `A^W = ε(μ)A` on `π_μ`. Here `A^W` is Whittaker-normalized
(§1.4), and `A` is the intertwiner for which `TO_{δ₀}(h_μ) = dim V_μ` (§2.6). Then `ε(μ) = 1` for
every `μ` [CC09, Prop. 4.8(ii), §4.17].

Fix a totally real cubic field `F′ = ℚ(α)`, with `α` integral of minimal polynomial `g ∈ ℤ[x]`, and
a prime `ℓ` not dividing the discriminant of `g` such that `g` has a root modulo `ℓ`. Such `ℓ`
exist, since `g` has a root modulo infinitely many primes: if `p_1, …, p_k` were all of them, then
with `a = g(0) ≠ 0` and `P = p_1⋯p_k`, `g(aPt) = a·h(t)` with `h(t) ≡ 1` modulo `P` and
`|h(t)| > 1` for large `t`, so `h(t)` has a prime factor outside the list. Modulo `ℓ`, `g` is
separable, so the root is simple, and `ℓ` does not divide the index of `ℤ[α]` in `𝒪_{F′}`. By
Dedekind–Kummer the root gives a place `w′` of `F′` above `ℓ` with ramification index and residue
degree `1`. Let `F` be a real quadratic field in which `ℓ` splits, for instance `ℚ(√(1 + 4ℓm))`
with `m = 1` for odd `ℓ` and `m = 2` for `ℓ = 2`: then `1 + 4ℓm` is not a square, and
`x² − x − ℓm ≡ x(x − 1)` modulo `ℓ` has discriminant prime to `ℓ`. Let `∞, ∞′` be the real places of
`F`, and `w` a place of `F` above `ℓ`. Then `F_w = F′_{w′} = ℚ_ℓ`, and the twisted
Euler–Poincaré functions at `w` and `w′` are taken to be the same function `f_w` on
`GL_{2n}(ℚ_ℓ)`. Apply §5.3 over `F` with `h_μ ⊗ h_{μ′}` at `∞, ∞′`, `μ ≠ 0` (the first
assumption of §5.3), `f_w` at `w`, and the spherical unit elsewhere. The spectral side is
`ε(μ)ε(μ′)·t_w·N(μ, μ′)`, where `N ≥ 0` counts `θ₀`-stable cuspidal representations and
`t_w = tr(A^W St(f_w))` is a non-zero constant. The geometric side is
`v_{δ₀}TO_{δ₀}(f_w) dim V_μ dim V_{μ′}` plus terms `a(γ_1)θ_μ(γ)θ_{μ′}(γ′)`, finite in number,
with `γ, γ′ ≠ 1`. As `μ → ∞` away from the walls with `μ′` fixed, §0.1 gives
`sign(ε(μ)ε(μ′)) = c` for a constant `c` determined by `f_w`, the sign of
`TO_{δ₀}(f_w)/t_w`. Varying `μ′`, `ε` is constant, equal to `ε_0`, and `c = ε_0² = 1`. Over `F′`,
with `w′` in place of `w`, the same argument gives `ε_0³ = c = 1`. Hence `ε_0 = 1`.

[CC09, §4.17] applies the semisimple form (4.6) with cuspidal functions at the two real places
only. Cuspidality at two places does not by itself remove non-semisimple elliptic terms for
`GL_{2n} ⋊ θ` (§5.2). The auxiliary place `w` supplies the hypothesis of §5.2(b) and excludes the
residual spectrum (§5.3); its constant `c` is the same for `F` and `F′`, and cancels.

*Needs:* §5.3; §0.1; §§2.6, 1.4; §3.3; Mathlib `NumberField.Ideal.inertiaDeg_span_sub_intCast`,
`NumberField.Ideal.ramificationIdx_primesOverSpanEquivMonicFactorsMod_symm_apply`.

**Checks.**

- If `ε` took both signs, the geometric sides for two weights `μ_1`, `μ_2` far from the walls
  would have opposite signs against the same non-negative spectral count. This contradicts
  non-vanishing of the leading term.

### 6.4 Non-vanishing of `TO_{γ₀}` at `p`

Let `f_p` be a positive pseudo-coefficient (§4.2). Then `TO_{γ₀}(f_p) ≠ 0` [CC09, Thm. 4.3,
Thm. 3.3]. Equivalently, `TO_{δ₀}(h_p) ≠ 0` for `h_p(g) = f_p(gD)`.

The proof proceeds as follows.

- Take `π` from §6.1, and let `S` be `∞` together with the primes where `π` is ramified.
- Use the test function with the following factors:
  - `h_μ` at `∞`, with `μ` varying;
  - `f_ℓ` at `ℓ`, the twisted Euler–Poincaré function;
  - `h_p` at `p`, which supplies the second assumption of §5.3 for every `μ`, including `0`;
  - `f_q` of §4.5 at the other `q ∈ S`;
  - spherical units elsewhere.
- All contributing `Π` are tempered at `S` (§6.2) and carry `A^W` factorized as in §1.4. Each local
  twisted trace is then `≥ 0` after the fixed sign `t_ℓ` at `ℓ` is removed, by §4.2, §4.5 and §6.3.
- The geometric side (§5.3) is `a(δ₀) dim V_μ + Σ_{γ′} a(γ′)θ_μ(γ′)`, over finitely many distinct
  non-trivial classes `γ′` of `H_c`, with `a(δ₀) = v_{δ₀}∏_{v≠∞} TO_{δ₀}(f_v)`.
- It is a non-negative combination of characters of `H_c`, positive at the `μ` of `π`, so §0.2
  gives `a(δ₀)/t_ℓ > 0`.

*Needs:* §§6.1–6.3; §5.3; §0.2; §§4.2, 4.5; §1.4; §3.3.

**Checks.**

- The conclusion is about `f_p` alone, though the proof is global. Only non-vanishing is used
  later; the sign of `TO_{γ₀}(f_p)` is not a target.

### 6.5 Theorem 3.2 of [CC09]

There is a cuspidal automorphic `Π` of `GL_{2n}(𝔸_ℚ)` with the following properties:

- `Π̌ ≅ Π`;
- `Π_∞ ≅ π_λ` for some dominant `λ`, so `Π_∞|det|^{(2n−1)/2}` is algebraic regular;
- `Π` is unramified at every prime `≠ ℓ, p`;
- `Π_p ≅ I(χ)` for an unramified `χ`;
- `Π_ℓ ≅ St`.

Apply §5.3 over `ℚ` with `w = ℓ` and the test function `f^λ = f_λ ⊗ f_ℓ ⊗ f_p ⊗ f^{∞,ℓ,p}`, where
`f^{∞,ℓ,p}` is the characteristic function of `∏_{v ∉ {∞,ℓ,p}} GL_{2n}(ℤ_v)`. The geometric side is
supported on a finite set `Σ` of classes independent of `λ`. Its terms behave as follows.

- **The principal term.** By §1.3, §2.6, §3.3(ii), §6.4 and positivity of the unramified orbital
  integral, `|TO_{γ₀}(f^λ)| = c·dim V_λ` with `c > 0` [CC09, Lemma 3.17].
- **The other terms.** By §2.6, `TO_γ(f_λ) = e(γ)θ_λ(Nγ)` with `e(γ) ∈ {0, ±1}` and `Nγ`
  non-trivial for `γ ≠ γ₀`, so §0.1 gives `TO_γ(f^λ)/dim V_λ → 0` as `λ` tends to infinity away
  from the walls.

Hence the trace is asymptotic to `v_{γ₀}·c·dim V_λ ≠ 0`, and some `θ`-stable cuspidal `Π` has
non-zero trace. Its local components are those required by §2.1, §3.3(i) and §4.2(iii), and §1.5
gives `Π̌ ≅ Π` [CC09, §3.15.1]. The residual spectrum is excluded twice: at `ℓ` by §5.3, and at `p`
because Mœglin–Waldspurger exclude the inertial class of `(M, ω ⊗ ω̌)` as a component of a
residual representation [CC09, proof of Prop. 3.15].

*Needs:* §5.3; §§0.1, 1.3, 1.5, 2.1, 2.6, 3.3, 4.2; §6.4; AutomorphicSpectralTheory §4.14a.

**Checks.**

- The value `e(γ)` in `TO_γ(f_λ) = e(γ)θ_λ(Nγ)` is not needed here: the asymptotic compares
  absolute values. Its value `+1` at `γ₀` is §6.3.
- With `ω` such that `ω̌ ≅ ω ⊗ χ_0` for an unramified `χ_0`, §4.1 fails and `I(χ)` can be
  reducible. The hypothesis on `ω` is used.

## Layer 7: Galois groups unramified outside two primes

In this layer `S` is a set of primes, `p ∈ S`, and `ℚ_S ⊂ ℚ̄` is embedded in `ℚ̄_p`. The
decomposition group at `p` is taken at a maximal ideal `Q` above `p`.

### 7.1 Local Kronecker–Weber

`ℚ_p^{ab} = ℚ_p^{nr}·ℚ_p(μ_{p^∞})`. The local reciprocity map identifies `Gal(ℚ_p^{ab}/ℚ_p)` with
the profinite completion of `ℚ_p^× = p^ℤ × ℤ_p^×`. The two factors cut out `ℚ_p(μ_{p^∞})` (the
cyclotomic normalization) and `ℚ_p^{nr}`.

*Needs:* ClassFieldTheory §§7.1, 8.1.

**Checks.**

- `p = 2`: `ℚ_2(i)` lies in `ℚ_2(μ_{2^∞})`, and `ℚ_2(√5)` in `ℚ_2^{nr}`, while `ℚ_2(√2)` lies in
  `ℚ_2(μ_8)`.

### 7.2 Chenevier's lemmas

Let `M/ℚ_p` be finite and `M ⊂ L ⊂ M̄`. The following hold [Chenevier 2007, Lemma 4].

- (i) If `L/M` is Galois and `M^{nr}L = M̄`, then `L = M̄`.
- (ii) An element of `G_M` acting trivially by conjugation on the tame inertia of `I_M` lies in
  `I_M`.
- (iii) If `L` contains every finite Galois `K/M` whose Galois group has a faithful irreducible
  complex representation, then `L = M̄`.

Proof of (ii): let `q` be the cardinality of the residue field of `M` and `ν(σ)` the image of `σ`
in `Gal(M^{nr}/M) ≅ Ẑ`. Conjugation acts on `I_M^t ≅ ∏_{l≠p} ℤ_l(1)` through `q^{ν(σ)}`. For
every `r ≥ 1` there are infinitely many primes `l` with `r` dividing the order of `q` in `𝔽_l^×`,
by prime divisors of cyclotomic values. Hence `ν(σ) = 0`.

(i) follows from (ii). `H = Gal(M̄/L)` is normal and meets `I_M` trivially, so `I_M H ≅ I_M × H`.

For (iii), the kernels of the irreducible representations of a finite group `G` intersect
trivially: the Wedderburn isomorphism `ℂ[G] ≃ ∏ᵢ Matₙᵢ(ℂ)` embeds `G` in the units of the product,
and each factor `ℂ[G] → Matₙᵢ(ℂ)` is surjective, so it is an irreducible representation.

*Needs:* Tau Ceti `TauCeti.tameInertia`, `TauCeti.tameQuotientEquiv`; ClassFieldTheory §9.1;
CharacterTheory §2.1; Mathlib `IsGalois`, `IntermediateField.fixingSubgroup`.

**Checks.**

- (iii) fails without the hypothesis on all such `K`. For `K/M` with group `ℤ/2 × ℤ/2`, there is no
  faithful irreducible representation, but `K` is the compositum of its three quadratic subfields,
  which have one.

### 7.3 Twisting a Weil representation away from its dual

Let `ψ : W_{ℚ_p} → GL_n(ℂ)` be irreducible with bounded image and open kernel on inertia; in §7.5
it has finite image. There is a smooth character `η` of `W_{ℚ_p}`, factoring through
`Gal(ℚ_p(μ_{p^∞})/ℚ_p)`, such that `(ψ ⊗ η)^∗` is not an unramified twist of `ψ ⊗ η`. Choose
`g ∈ I ∩ ker ψ` acting with infinite order on `μ_{p^∞}`, and `η` with `η(g)² ≠ 1`. The kernel of
`ψ ⊗ η` on `W_{ℚ_p} ∩ Gal(ℚ̄_p/ℚ_p^{ab})` is that of `ψ`. Let `ω = rec⁻¹(ψ ⊗ η)`. Then `ω` is
supercuspidal, and `ω̌` is not an unramified twist of `ω` [CC09, proof of Thm. 5.1]. Moreover `ω`
is unitary, as Layer 4 requires: `η` is unitary, being a character of a compact group, so
`det(ψ ⊗ η)` is unitary; `rec` matches the central character of `ω` with this determinant, and a
supercuspidal representation with unitary central character is unitary.

*Needs:* §7.1; SmoothRepresentationsOfLocalGroups §SR.5.2; ClassFieldTheory §9.1.

**Checks.**

- `n = 1`, `ψ` unramified: every `g ∈ I` lies in `ker ψ`, and `η` with `η(g)² ≠ 1` makes
  `(ψη)^{−1} ≠ ψη·(unramified)` on `g`.

### 7.4 Galois representations attached to `Π` and their fields

For `Π` of §6.5 and the coefficient prime `ℓ`, let `r = r_{ℓ,ι}(Π) : G_ℚ → GL_{2n}(ℚ̄_ℓ)` be the
representation of AutomorphicGaloisRepresentationsPartII §AG2.3.2, for the polarized pair `(Π, 1)`.
It has the following properties.

- `r` is unramified at every prime `≠ ℓ, p`. At such `q`,
  `WD(r|_{G_{ℚ_q}})^{ss} ≅ ι⁻¹rec(Π_q|det|^{(1−2n)/2})^{ss}` is unramified. The monodromy bound of
  §AG2.5.2 forces `N = 0`, so inertia acts trivially.
- `r` factors through `G_{ℚ,{ℓ,p}}`.
- On `Gal(ℚ̄_p/ℚ_p^{ab})`, which lies in inertia, `r` and `rec(I(χ)) = ψηχ ⊕ (ψη)^∗χ⁻¹` have the
  same kernel, by §AG2.5.2 at `p`, since semisimplification does not change restriction to
  inertia.
- Hence the fixed field `ℚ(Π)` of `ker r` satisfies `ℚ(Π)ℚ_p^{ab} ⊇ Kℚ_p^{ab}`, where `K` is cut
  out by `ψ` [CC09, proof of Thm. 5.1].

*Needs:* §6.5; §7.3; §4.1; AutomorphicGaloisRepresentationsPartII §§AG2.0.2, AG2.0.3, AG2.3.2,
AG2.5.2; SmoothRepresentationsOfLocalGroups §SR.5.2.

**Checks.**

- Changing `χ` by an unramified character changes `r|_{G_{ℚ_p}}` by an unramified twist, and the
  fixed field over `ℚ_p^{ab}` is unchanged; the argument cannot see `χ`.

### 7.5 Full local Galois groups

If `S` contains a prime `ℓ ≠ p`, then `Gal(ℚ̄_p/ℚ_p) → G_{ℚ,S}` is injective. Equivalently,
`GaloisRep.decompositionGroup ℚ Q ⊓ Gal(ℚ̄/ℚ_S) = ⊥` for every `Q` above `p`, and the closure of
`ℚ_S` in `ℚ̄_p` is `ℚ̄_p` [CC09, Thm. 5.1]. This holds for every set `S`, finite or not.

For `S = {ℓ, p}`, let `E = ℚ_p·ℚ_S`. It contains `ℚ_p(μ_{p^∞})`, so by §7.2(i) and §7.1 it suffices
that `ℚ_p^{ab}E = ℚ̄_p`. By §7.2(iii) it suffices that every `K` with a faithful irreducible
representation lies in `Eℚ_p^{ab}`, which is §7.4. For `S ⊇ {ℓ, p}`, use `ℚ_{{ℓ,p}} ⊆ ℚ_S`
(monotonicity, ArithmeticGaloisDuality §R02.3.1).

Two consequences follow [CC09, Rem. 5.3(ii), Cor. 5.2].

- The closure of `ℚ_S` in `ℚ̄_p` contains `ℚ_p^{nr}`.
- The supernatural order of `G_{ℚ,S}` is that of `Ẑ`. For every `m ≥ 1`, there is a finite
  extension of `ℚ` inside `ℚ_S` of degree divisible by `m`. Hence no continuous injective
  `G_{ℚ,S} → GL_d(L)` exists for a local field `L`.

[CC09, Rem. 5.3(i)] states the analogue over a totally real field `F`, for finite `S` with
`S ∖ {v}` containing all places above some prime. [Shimizu 2022, Prop. 2.2] quotes it over a
totally real `K` for any set `S` of primes, finite or not, containing the archimedean places and
all places above a prime `l`, with fullness at the primes of `S` not above `l`. Only the case
`F = ℚ` is a target here.

*Needs:* §§7.1–7.4; ArithmeticGaloisDuality §R02.3.1; ArithmeticGaloisRepresentations §2.1;
Mathlib `IntermediateField.fixingSubgroup`.

**Checks.**

- `S = {p}` is not covered. The method needs `ℓ ∈ S ∖ {p}` for the Steinberg place, and
  [CC09, Rem. 5.3(iii)] leaves this case open.
- `S = {2, 3}` and `m = 5`: the theorem gives a number field unramified outside `{2, 3}` of degree
  divisible by `5`. No abelian such field exists, since the abelian ones lie in the fields
  `ℚ(μ_{2^a 3^b})`, whose degrees are products of powers of `2` and `3`.

## Downstream consumers

The Neukirch–Uchida theorem with restricted ramification [Shimizu 2022] uses §7.5, with `K = ℚ`
and `S` possibly infinite, to know that the decomposition groups of `G_{ℚ,S}` at primes of `S` are
the full local Galois groups. A roadmap for that theorem cites §7.5 in place of [Shimizu 2022,
Prop. 2.2] over `ℚ`. Layers 3 and 5 are general enough for other existence theorems for
self-dual representations with an Euler–Poincaré place. These include Arthur-type
globalizations of local self-dual representations with a Steinberg component.

## Scope and ownership

This roadmap owns:

- §§0.1–0.2, character values of compact connected Lie groups away from the walls, and the
  positivity criterion for combinations of class measures;
- §§1.1–1.5, twisted conjugacy, the norm, the principal element `γ₀`, the Whittaker automorphism
  `θ₀` and `θ`-stability for `GL_{2n}`;
- §§2.1–2.6, the cohomological `θ`-discrete series of `GL_{2n}(ℝ)`, their twisted characters on
  the elliptic set, real twisted semisimple descent, Harish-Chandra's limit formula for real
  reductive groups, Labesse's Lefschetz function and the twisted orbital integrals of twisted
  pseudo-coefficients;
- §§3.1–3.4, smooth cohomology of `p`-adic reductive groups to the extent of Casselman's theorems,
  Lefschetz numbers of an automorphism, twisted Euler–Poincaré functions, Serre's Euler–Poincaré
  measure of a `p`-adic group, and the vanishing of non-semisimple twisted orbital integrals;
- §§4.1–4.5, the representations `I(χ)`, positive pseudo-coefficients, stability of twisted
  characters at `p`, and Rogawski's twisted trace Paley–Wiener theorem for `GL_N`;
- §§5.1–5.4, the invariant twisted trace formula for `Res_{F/ℚ}GL_N ⋊ θ` over totally real `F`,
  its simple and cuspidal forms and the stabilization of its strongly regular elliptic terms;
- Layer 6, Theorem 3.2 of [CC09] and the theorems leading to it;
- Layer 7, Theorem 5.1, Corollary 5.2 and Remark 5.3(ii) of [CC09] over `ℚ`, for finite and
  infinite `S`, with Chenevier's lemmas and local Kronecker–Weber for `ℚ_p`.

No other roadmap specifies these. §2.3 (Bouaziz's character formula), §3.1 (smooth cohomology),
§4.4 (Rogawski's Paley–Wiener theorem) and §5.1 (the twisted trace formula for `GL_N ⋊ θ`) are
separate bodies of theory. They are specified here at the generality the proof uses.

It does not own:

- **Twisted endoscopic data, norms, `κ`-orbital integrals, the twisted invariant distributions on a
  component, `p`-adic twisted characters and the real twisted Paley–Wiener theorem**:
  EndoscopicTransferAndUnitaryTraceComparison §§1.4, 1.16, 2.4, 2.11, 6.4, 6.13, 6.17.
- **The invariant twisted trace formula for the unitary base-change spaces**, whose construction §5.1
  repeats for `GL_N ⋊ θ`: EndoscopicTransferAndUnitaryTraceComparison §6.19.
- **The connected trace formula machinery, the residual spectrum of `GL_n` and cyclic base
  change**: AutomorphicSpectralTheory Layer 6, §4.14a and §§7.0a–7.1.
- **Parabolic induction, the Bernstein decomposition and centre, the Steinberg representation,
  derivatives and the classical local Langlands correspondence**:
  SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3, SR.3.1–SR.3.4, SR.5.1–SR.5.2.
- **The Bruhat–Tits building**: ReductiveGroupsPartII §§RG2.2.1–RG2.2.3.
- **Whittaker models, the cuspidal Fourier expansion and strong multiplicity one**:
  AutomorphicLFunctionsAndLocalFactors §§AL.3.1.1–AL.3.1.2, AL.3.4.1–AL.3.4.3, AL.3.7.1.
- **Galois representations attached to polarized representations over totally real fields, their
  local–global compatibility, and temperedness over CM fields**:
  AutomorphicGaloisRepresentationsPartII §§AG2.3.2, AG2.5.2, AG2.5.12.
- **Local class field theory and the Weil group**: ClassFieldTheory §§7.1, 8.1, 9.1.
- **`G_{K,S}` and its monotonicity in `S`**: ArithmeticGaloisDuality §R02.3.1.
- **The untwisted existence theorem** with a supercuspidal place and discrete series at `∞`
  [CC09, Ch. 1, Thm. 1.3], whose only use here is the character asymptotics of §0.1, and the local
  factors of self-dual representations [CC09, §4.18, Thms. 4.20, 4.22, Conj. 4.24].
- **The totally real form of [CC09, Rem. 5.3(i)]** and the case `S = {p}` [CC09, Rem. 5.3(iii)].
- **Pseudo-coefficients of general discrete series** of `p`-adic groups, and anything over local
  function fields: §3.3 gives pseudo-coefficients of the Steinberg representation only, over
  `p`-adic fields of characteristic `0`.
- **Shin's automorphic Plancherel density theorem.** Theorem 3.2 is an existence theorem of the
  same kind for one twisted family, proved by the method that Shin's theorem generalizes.

## Exact supplier contracts

### From EndoscopicTransferAndUnitaryTraceComparison

- §1.4: twisted endoscopic data, here the principal datum `(SO_{2n+1}, θ)` of `GL_{2n}`.
- §1.16: images and norms of strongly regular classes for a twisted datum; §1.2 specializes them
  to Waldspurger's norm.
- §2.4 and §2.11: `κ`-orbital integrals and stable orbital integrals, untwisted and twisted.
- §2.10: real Euler–Poincaré functions and their elliptic orbital integrals, used in §2.5 as the
  untwisted model.
- §6.4(a), (c), (d): twisted characters of `θ`-stable representations of `p`-adic groups for a
  quasi-semisimple automorphism of finite order, their local integrability and the twisted Weyl
  integration formula.
- §6.5: Tamagawa numbers, for the constant `α(G)` of §5.4.
- §6.10: the Clozel–Labesse correction of the sign in [La1, Thm. A.1.1].
- §6.13: twisted character support (Kottwitz–Rogawski) and the real twisted Paley–Wiener theorem
  (Delorme–Mezo).
- §6.17: invariant twisted orbital and character distributions on a component.
- §6.19: the invariant twisted trace formula for the unitary base-change spaces, the model of §5.1.
- §§2.16, 2.20: Harish-Chandra's character theorem and Kazhdan density over `p`-adic fields.

### From AutomorphicSpectralTheory

- §§0.48–0.49: real reductive representations and their globalizations.
- §§4.3–4.6: spectral completeness, the discrete spectrum and its multiplicities.
- §4.14a: the number-field `GL_n` residual blocks (Mœglin–Waldspurger).
- §§6.6, 6.10, 6.12, 6.13, 6.15, 6.16: the coarse formula, weighted orbital integrals, the fine
  expansions, invariantization and the invariant trace formula.
- §6.18: real pseudo-coefficients.
- §§7.0a–7.0b and §7.1: cyclic twisted `GL_n` and solvable base change, used for temperedness in
  §6.2.

### From SmoothRepresentationsOfLocalGroups

- §§SR.0.4, SR.0d.1–SR.0d.2: admissibility, characters, the derived smooth category and `Ext`.
- §§SR.1.1, SR.2.1–SR.2.3, SR.2a.1: Hecke algebras, induction, Jacquet functors, Whittaker
  functionals and second adjointness.
- §§SR.3.1–SR.3.4: cuspidal support, the Bernstein decomposition and centre, tempered
  representations and the Steinberg representation.
- §SR.4.3: the Satake isomorphism for `GL_n`.
- §SR.5.1: derivatives.
- §SR.5.2, *classical-llc-normalization*: the classical correspondence `rec` and the Weil–Deligne
  functor. §4.1, §7.3 and §7.4 use the standard properties of `rec`:
  - it is a bijection from supercuspidals to irreducible representations of `W_{ℚ_p}`;
  - it commutes with unramified twists and with contragredients;
  - it matches the central character of `π` with the determinant of `rec(π)`;
  - `rec` of an irreducible product of supercuspidals is the direct sum.

### From ReductiveGroupsPartII

- §§RG2.2.1–RG2.2.3: the building, its metric and contractibility, the fixed-point theorem,
  facets, compact open fixers, the chamber fundamental domain, and finite automorphism groups
  acting on the building.
- §RG2.5.1: the dual group and its Galois action.

### From AutomorphicLFunctionsAndLocalFactors

- §§AL.R.1–AL.R.2: archimedean Whittaker comparisons and `GL_n(ℝ)` parameters.
- §§AL.3.1.1–AL.3.1.2: local Whittaker uniqueness and the Whittaker realization.
- §§AL.3.4.1–AL.3.4.3: the cuspidal Fourier expansion, global Whittaker factorization and
  multiplicity one.
- §AL.3.7.1: strong multiplicity one.

### From AutomorphicGaloisRepresentationsPartII

- §§AG2.0.2–AG2.0.3: regular algebraic and polarized automorphic representations.
- §AG2.2.5: attachment under cuspidal solvable base change.
- §AG2.3.2: the representation `r_{ℓ,ι}(π)` for a regular algebraic cuspidal polarized pair over
  a totally real field, with no discrete-series hypothesis.
- §AG2.5.2: `WD(r|_{G_{F_v}})^{ss} ≅ ι⁻¹rec(π_v|det|^{(1−n)/2})^{ss}` for `v ∤ ℓ`, with the
  monodromy bound.
- §AG2.5.12: temperedness of regular algebraic conjugate self-dual cuspidal representations over
  CM fields.

### From the compact Lie group roadmaps

- LieGroups §§6.1–6.9: maximal tori, conjugacy, the Weyl group and the Weyl
  integration formula.
- CompactGroups Layer 5 and §6.3: Peter–Weyl and class functions.
- CompactGroupsPartII §§6.6–6.8: highest-weight representations, restriction
  to the maximal torus and classical global forms.
- LieHighestWeight §6.2: the rational Weyl character identity.
- ClassicalGroups §5.1 and Layer 3A: the Weyl dimension formula and the
  rational highest-weight classification of `SO_{2n+1}`.
- CharacterTheory §2.1: the Wedderburn decomposition of `ℂ[G]`.

### From ClassFieldTheory, ArithmeticGaloisDuality and the rest

- ClassFieldTheory §7.1, §8.1 and §9.1: the local Artin map with its cyclotomic normalization
  (`cyclotomicCharacter_artinMap`), local existence, and the local Weil group.
- ArithmeticGaloisDuality §R02.3.1: `maxUnramifiedOutside`, `galoisGroupS` and monotonicity in `S`.
- ArithmeticGaloisDuality §§R02.4.2–R02.4.3: Poitou–Tate duality, used for the tori of §5.4.
- ArithmeticGaloisRepresentations §2.1: decomposition and inertia groups of `G_ℚ`.
- AdelicAlgebraicGroups §4.1: weak approximation.
- ArithmeticLocallySymmetricSpaces §ALS.F.5: relative Lie algebra cohomology `H^*(𝔤, K; W)`.
- ArithmeticLocallySymmetricSpaces §ALS.F.7: the algebraic representations `V_λ` and
  cohomological representations at infinity.
- Tau Ceti: `TauCeti.RestrictedRamification.maxUnramifiedOutside`,
  `TauCeti.GaloisRep.decompositionGroup`, `TauCeti.GaloisRep.inertiaGroup`, `TauCeti.tameInertia`,
  `TauCeti.tameQuotientEquiv`.

## References

- [CC09] G. Chenevier and L. Clozel, *Corps de nombres peu ramifiés et formes automorphes
  autoduales*, J. Amer. Math. Soc. **22** (2009), 467–519; read as arXiv:0706.3336v2. Cited:
  Ch. 1 (Prop. 1.9, Lemmas 1.10–1.11, Cor. 1.12); Ch. 2 (§§2.1–2.7, Prop. 2.4, Thm. 2.6,
  Lemmas 2.8–2.10, Thm. 2.12, Cor. 2.13); Ch. 3 (Thms. 3.2–3.3, §3.4, Ex. 3.5, Prop. 3.6,
  Rem. 3.7, Prop. 3.8, (3.3), Prop. 3.10, Lemma 3.11, Rem. 3.12, Cor. 3.13, Prop. 3.15,
  Lemmas 3.16–3.17); Ch. 4 (§4.1, Prop. 4.2, Thm. 4.3, Prop. 4.5, Cor. 4.6, §4.7, Prop. 4.8,
  Lemma 4.9, (4.6), Lemma 4.11, Prop. 4.12, Props. 4.14–4.15, Lemma 4.16, §4.17); Ch. 5 (Thm. 5.1,
  Cor. 5.2, Rem. 5.3); footnotes 11, 15, 16, 21.
- [Chenevier 2007] G. Chenevier, *On number fields with given ramification*, Compos. Math. **143**
  (2007); read as arXiv:math/0409141v2. Cited: Lemma 4.
- [Shimizu 2022] R. Shimizu, *The Neukirch–Uchida theorem with restricted ramification*, J. reine
  angew. Math. **785** (2022), 187–217. Cited: Prop. 2.2.
- [A1] J. Arthur, *The invariant trace formula I. Local theory*, J. Amer. Math. Soc. **1** (1988),
  323–383. Cited after [CC09]: p. 330.
- [A2] J. Arthur, *The invariant trace formula II. Global theory*, J. Amer. Math. Soc. **1** (1988),
  501–554. Cited: Thms. 3.3, 4.4, §6, §7 (Thm. 7.1, Cors. 7.2–7.5), pp. 528, 541.
- [A3] J. Arthur, *The local behaviour of weighted orbital integrals*, Duke Math. J. **56** (1988),
  223–293. Cited after [CC09]: Lemma 2.1.
- [AC] J. Arthur and L. Clozel, *Simple algebras, base change, and the advanced theory of the trace
  formula*, Ann. of Math. Stud. **120** (1989). Cited after [CC09]: Ch. I.5.
- [BLS] A. Borel, J.-P. Labesse and J. Schwermer, *On the cuspidal cohomology of S-arithmetic
  subgroups of reductive groups over number fields*, Compos. Math. **102** (1996). Cited after
  [CC09]: Prop. 8.2(2).
- [Bou] A. Bouaziz, *Sur les caractères des groupes de Lie réductifs non connexes*, J. Funct.
  Anal. **70** (1987). Cited after [CC09]: Prop. 6.1.2.
- [BW] A. Borel and N. Wallach, *Continuous cohomology, discrete subgroups, and representations of
  reductive groups*, Ann. of Math. Stud. **94** (1980). Cited after [CC09]: X.2, X.2.4, X.2.6,
  X.4.2–X.4.3, XI.3.8–XI.3.9.
- [BZ77] I. N. Bernstein and A. V. Zelevinsky, *Induced representations of reductive p-adic groups.
  I*, Ann. Sci. ÉNS **10** (1977), 441–472. Cited: Thm. 4.2.
- [Clo1] L. Clozel, *Théorème d'Atiyah–Bott pour les variétés p-adiques et caractères des groupes
  réductifs*, Mém. Soc. Math. France **15** (1984). Cited after [CC09]: Prop. 6.
- [HC66] Harish-Chandra, *Discrete series for semisimple Lie groups II. Explicit determination of
  the characters*, Acta Math. **116** (1966), 1–111. Cited after [Harris 2012, §3]: pp. 33–34.
- [Harris 2012] B. Harris, *Fourier transforms of nilpotent coadjoint orbits for GL(n, ℝ)*,
  arXiv:1209.4122v1. Cited: §3.
- [Hitta] A. Hitta, *On the continuous (co)homology of locally profinite groups and the Künneth
  theorem*, J. Algebra **163** (1994), 481–494. Cited after [CC09], which gives no locator.
- [HL] G. Henniart and B. Lemaire, *La transformée de Fourier pour les espaces tordus sur un groupe
  réductif p-adique*, Astérisque **386** (2017); read as arXiv:1309.2500v1. Cited: §1.4, §3.1.
- [K1] R. Kottwitz, *Tamagawa numbers*, Ann. of Math. **127** (1988), 629–646. Cited after [CC09]:
  Thm. 2.2, p. 636.
- [KR] R. Kottwitz and J. Rogawski, *The distributions in the invariant trace formula are supported
  on characters*, Canad. J. Math. **52** (2000). Cited after [CC09].
- [KS] R. Kottwitz and D. Shelstad, *Foundations of twisted endoscopy*, Astérisque **255** (1999).
  Cited after [CC09]: Ch. 7, (7.4.3), p. 106.
- [La1] J.-P. Labesse, *Cohomologie, stabilisation et changement de base*, Astérisque **257**
  (1999). Cited after [CC09]: Lemma 3.1.1, Cor. 3.1.5, App. A (Thm. A.1.1).
- [Ro] J. Rogawski, *Trace Paley–Wiener theorem in the twisted case*, Trans. Amer. Math. Soc.
  **309** (1988), 215–229. Cited after [CC09] and [HL, §1.4], neither of which gives a locator.
- [S1] J.-P. Serre, *Cohomologie des groupes discrets*, in *Prospects in Mathematics*, Ann. of Math.
  Stud. **70** (1971). Cited after [CC09]: §3.3, Prop. 28.
- [Zel80] A. Zelevinsky, *Induced representations of reductive p-adic groups II. On irreducible
  representations of GL(n)*, Ann. Sci. ÉNS **13** (1980), 165–210. Cited: Prop. 1.11.

"Cited after [X]" marks a reference whose statement and locator are those that [X] gives for it.
