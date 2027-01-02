# Roadmap: tensor categories of affine Lie algebras and the Kazhdan–Lusztig–Finkelberg equivalences

**Summary.** Let `g` be a finite-dimensional complex simple Lie algebra with dual Coxeter number
`h∨`, let `k ∈ ℂ` be a level, and write `κ = k + h∨` for the shifted level. This roadmap builds the
two tensor categories of smooth level-`k` representations of the affine Lie algebra `ĝ` that
carry braided structure, and compares them with representations of quantum groups.

- When `κ ∉ ℚ_{≥0}`, the Kazhdan–Lusztig category `O_κ` of finite-length level-`k` modules whose
  composition factors are the simple quotients `L(k, λ)` of Weyl modules (`λ` dominant integral)
  is a braided tensor category with twist `e^{2πi L_0}`. For `g` simply laced, and under the
  Kazhdan–Lusztig lower bound on the numerator when `κ` is a negative rational, `O_κ` is
  braided equivalent to the category `Rep_q(G)` of finite-dimensional type-1 modules over
  Lusztig's divided-power quantum group of the simply connected group `G`, at
  `q = exp(πi/κ)` (Kazhdan–Lusztig I–IV). In particular `O_κ` is rigid and ribbon.
- When `k` is a positive integer, the category `Õ_k` of finite direct sums of the integrable modules
  `L(k, λ)`, `(λ, θ) ≤ k`, is a modular tensor category (Huang). Its modular data is computed for
  every simple `g`: the normalized `S`-matrix is the complex conjugate of the Kac–Peterson matrix
  `S^{KP}_{λμ} = i^{|Δ₊|} |P/κQ∨|^{-1/2} Σ_{w ∈ W} ε(w) exp(−2πi (w(λ+ρ), μ+ρ)/κ)`, the twist is
  `θ_λ = exp(2πi h_λ)` with `h_λ = (λ, λ+2ρ)/2κ`, the central charge is `k dim g/κ`, and the
  fusion rules are the Kac–Walton numbers (the Verlinde formula for affine Lie algebras).
- For `g` simply laced and every positive integer level `k`, `Õ_k` is braided equivalent to the
  semisimplified tilting category `C(G, q, s)` at `q = exp(πi/κ)`. Outside the four cases
  `(E₆, 1)`, `(E₇, 1)`, `(E₈, 1)`, `(E₈, 2)` this is Finkelberg's theorem, proved through the
  Kazhdan–Lusztig equivalence at the shifted level `−κ`; in the four exceptional cases it is
  proved here by classification of pointed and Ising braided fusion categories, from the modular
  data above.

The roadmap sits between four neighbours. AffineLieAlgebras supplies `ĝ`, its levels, smooth
modules, the vacuum vertex algebra and the Sugawara construction. VertexOperatorAlgebrasAndTensorCategories
supplies the Huang–Lepowsky–Zhang logarithmic tensor product theory and Huang's modular tensor
category theorem, which this roadmap applies to affine vertex operator algebras after verifying
their hypotheses. QuantumGroupsAtRootsOfUnity supplies `Rep_q(G)`, the tilting quotient
`C(G, q, s)` and the Kac–Walton formula; QuantumGroupModularData supplies the Weyl-sum formula and
modularity for `C(G, q, s)`. KacMoody supplies the integrable highest-weight modules and the
Weyl–Kac character formula behind the Kac–Peterson computation.

Layer 0 fixes levels, Weyl modules and the two categories. Layer 1 builds the affine vertex
operator algebras `V^k(g)` and `L_k(g)` and proves that `L_k(g)` satisfies Huang's hypotheses.
Layer 2 constructs the braided tensor structures on `O_κ` and `Õ_k`. Layer 3 builds the theta
functions of the coroot lattice, proves the Kac–Peterson modular transformation of affine
characters and identifies it with the categorical modular data of `Õ_k`. Layer 4 is the
Kazhdan–Lusztig equivalence. Layer 5 is the positive-level equivalence and the modular data of the
categories `C(g, k)`.

## Conventions

- **Lie algebra.** `g` is a finite-dimensional complex simple Lie algebra with Cartan subalgebra
  `h`, root system `Δ`, positive roots `Δ₊`, simple roots `α_i`, Weyl group `W` with sign `ε` and
  longest element `w₀`, highest root `θ`, Weyl vector `ρ`, weight lattice `P`, coroot lattice
  `Q∨`, dominant weights `P₊`. `h∨ = (Tau Ceti) RootPairing.Base.dualCoxeterNumber`, and the
  lacing number is `m ∈ {1, 2, 3}`.
- **Form.** `(−, −)` is the invariant form with `(θ, θ) = 2` (long roots of squared length 2).
  This is AffineLieAlgebras' `κ0`; then `Killing = 2h∨ (−, −)` (AffineLieAlgebras A2.2).
  Through it `Q∨ ⊂ h*` is spanned by `2α/(α, α)`; for `g` simply laced `Q∨ = Q`. Note that
  QuantumGroupsAtRootsOfUnity normalizes short roots to squared length 2; the two forms differ by
  the factor `m`, and every comparison below states the conversion.
- **Affine algebra and level.** `ĝ = g ⊗ ℂ[t, t⁻¹] ⊕ ℂK` with
  `[x ⊗ tᵐ, y ⊗ tⁿ] = [x, y] ⊗ t^{m+n} + m (x, y) δ_{m+n,0} K` (AffineLieAlgebras Conventions,
  `κ = k κ0` after the rescaling of A2.2). A module has level `k` if `K` acts by `k`. The shifted
  level is `κ = k + h∨`; the critical level `κ = 0` is excluded throughout. Write
  `ĝ_{≥0} = g ⊗ ℂ[t] ⊕ ℂK` and `ĝ_{>0} = g ⊗ tℂ[t]`. No degree derivation is adjoined except in
  §0.4, where the comparison with KacMoody's `ĝ ⋊ ℂd` is a target.
- **Smoothness.** A `ĝ`-module is smooth if every vector is killed by `g ⊗ tᴺℂ[t]` for some `N`
  (AffineLieAlgebras A3.1); this is the "restricted" condition of Zhang §2.
- **Conformal weights.** For `κ ≠ 0`, `L_0` is the Sugawara operator
  `L_0 = (1/2κ)(Σ_a x_a x^a + 2 Σ_{n>0} Σ_a (x_a ⊗ t^{−n})(x^a ⊗ tⁿ))` for dual bases of `g`, and
  `h_λ = (λ, λ+2ρ)/2κ` is its eigenvalue on the top of a Weyl module of highest weight `λ`.
- **Quantum parameter.** For `κ ∉ ℚ_{≥0}` (Layer 4) or `κ ∈ ℤ_{>0}` (Layer 5) put
  `q = exp(πi/(mκ))`. In QuantumGroupsAtRootsOfUnity's conventions (short roots of squared
  length 2, `L` the least positive integer with `L(P, P) ⊆ ℤ`), the root for the braiding is
  `s = exp(πi/(L m κ))`, so `s^L = q`, and its twist on a highest weight `λ` is
  `q^{(λ, λ+2ρ)_short} = exp(2πi h_λ)`. This choice of `s` is part of every statement below;
  the twist identity is the convention check that fixes the orientation of the braidings, and
  each equivalence is required to be ribbon for these twists.
- **Modular data.** `S` and `T` follow BraidedFusionAndModularData: the unnormalized
  `S_{ab} = tr(c_{b,a} c_{a,b})` and `T = diag(θ_a⁻¹)`. The normalized `S` is `S/√Dim`, with the
  positive square root, and the analytic `S` of characters is that of VertexOperatorAlgebrasAndTensorCategories
  5.3a. Each comparison states the normalization and orientation it uses.
- **Simply laced restriction.** Layer 4 and §§5.1–5.2 assume `g` simply laced (`m = 1`). This is
  the generality of the Kazhdan–Lusztig papers; see Scope and ownership.

## Layer 0: levels, Weyl modules and the two categories

### 0.1 Generalized Weyl modules and simple quotients

For a finite-dimensional `ĝ_{≥0}`-module `N` on which `K` acts by `k` and `g ⊗ tℂ[t]` acts
nilpotently, define the generalized Weyl module `N^k = U(ĝ) ⊗_{U(ĝ_{≥0})} N`, smooth of level
`k`, with its universal property. For `λ ∈ P₊` let `M(k, λ)` be the Weyl module induced from the
simple `g`-module `L(λ)` with `ĝ_{>0}` acting by zero, `J(k, λ)` its maximal proper graded
submodule and `L(k, λ) = M(k, λ)/J(k, λ)`. Prove:

- PBW: `M(k, λ) ≅ U(g ⊗ t⁻¹ℂ[t⁻¹]) ⊗ L(λ)` as `g ⊗ t⁻¹ℂ[t⁻¹]`-modules, with grading by `t`-degree
  and finite-dimensional graded pieces;
- `L(k, λ)` is the unique simple graded level-`k` module whose `ĝ_{>0}`-invariants are
  isomorphic to `L(λ)`; `L(k, λ) ≅ L(k, μ)` iff `λ = μ`;
- for `κ ≠ 0`, `L_0` acts semisimply on `M(k, λ)`, by `h_λ + n` on degree `n` (Zhang
  Proposition 5.1(a)), and on every generalized Weyl module `L_0` has finite-dimensional
  generalized eigenspaces.

*Needs:* AffineLieAlgebras A3.1, A6.2; LieHighestWeight Layer 3;
Mathlib `UniversalEnvelopingAlgebra`.

Source: Zhang, arXiv:math/0701260, §2 (generalized Weyl modules, the operators `L_k`) and §5
(`M(ℓ, λ)`, `L(ℓ, λ)`, Proposition 5.1); Huang, arXiv:1811.05123, §2.

**Checks.**

- For `g = sl₂`, `λ = jω` and `κ = k + 2`, `h_λ = j(j+2)/4κ`; at `k = 1`, `j = 1`, `h = 1/4`.
- At `k = 0`, `(y ⊗ t)(x ⊗ t⁻¹)1 = ([y, x] ⊗ 1)1 + (y, x)·k·1 = 0`, so each `(x ⊗ t⁻¹)1` is a
  singular vector and `L(0, 0) = ℂ` is the trivial module.

### 0.2 The Kazhdan–Lusztig category

For `κ ∉ ℚ_{≥0}` let `O_κ` be the full subcategory of level-`k` `ĝ`-modules that are quotients of
generalized Weyl modules (Zhang Definition 2.4). Prove:

- `O_κ` consists exactly of the level-`k` modules with a finite composition series whose factors
  are among the `L(k, λ)`, `λ ∈ P₊` (Zhang Proposition 5.1(b), from KL I);
- every object is the direct sum of the generalized `L_0`-eigenspaces `W_{[n]}`, each finite
  dimensional, and only finitely many imaginary parts of `n` occur;
- `O_κ` is an abelian, `ℂ`-linear, Hom-finite, Artinian and Noetherian category, closed under
  subquotients, finite sums and extensions inside level-`k` smooth modules;
- the contragredient `D(W) = ⊕_n (W_{[n]})*`, with `x ⊗ tⁿ` acting by
  `−(x ⊗ (−t)^{−n})*`, is an exact contravariant involution of `O_κ` (Zhang Definition 2.3 and
  Theorem 2.5), and `D(L(k, λ)) ≅ L(k, −w₀λ)`: the lowest `L_0`-eigenspace of `D(L(k, λ))` is
  the dual `g`-module `L(λ)* ≅ L(−w₀λ)`;
- for `κ ∉ ℚ`, every Weyl module `M(k, λ)` is simple and `O_κ` is semisimple with simple objects
  `L(k, λ) = M(k, λ)`, `λ ∈ P₊` (KL I).

*Needs:* §0.1; AffineLieAlgebras A3.1.

Source: Zhang, arXiv:math/0701260, §2, Definitions 2.3–2.4 and Theorem 2.5 (stated there from
KL I), and Proposition 5.1; Kazhdan–Lusztig I.

**Checks.**

- For `κ ∉ ℚ_{≥0}` the vacuum module `M(k, 0)` lies in `O_κ`, whereas at a positive integer
  level `k` the vacuum module `M(k, 0)` has the proper submodule generated by
  `(e_θ ⊗ t⁻¹)^{k+1} ⊗ 1` and `L(k, 0)` is integrable; the integrable modules are not in any
  `O_κ`, since `κ = k + h∨ ∈ ℚ_{>0}`.
- For `g = sl₃`, `−w₀` exchanges `ω₁` and `ω₂`, so `D(L(k, ω₁)) ≅ L(k, ω₂) ≇ L(k, ω₁)`, although
  both have conformal weight `4/(3κ)`; for `g = sl₂`, `−w₀ = 1` and `D` fixes every `L(k, λ)`.

### 0.3 The positive-level category

For `k ∈ ℤ_{>0}` let `P₊^k = {λ ∈ P₊ : (λ, θ) ≤ k}` and let `Õ_k` be the full subcategory of
level-`k` `ĝ`-modules isomorphic to finite direct sums of modules `L(k, λ)` with `λ ∈ P₊^k`.
Prove that `P₊^k` is finite and nonempty, that `Õ_k` is a semisimple abelian category with simple objects
the `L(k, λ)`, `λ ∈ P₊^k`, and that `L(k, λ)` is integrable (locally nilpotent `e_α ⊗ tⁿ` and
`f_α ⊗ tⁿ` for all real affine roots) exactly when `λ ∈ P₊^k`. The integrable highest-weight
`ĝ`-modules of level `k` are precisely these.

*Needs:* §0.1; KacMoody §§1.5, 3.2–3.3.

Source: Kac, *Infinite-dimensional Lie algebras*, Chapters 10 and 12; Huang, arXiv:1811.05123,
§2.

**Checks.**

- For `E₈` (Bourbaki numbering) `P₊^1 = {0}` and `P₊^2 = {0, ω₁, ω₈}`, since the marks of `ω₁`
  and `ω₈` are `2` and all other marks exceed `2`.
- For `E₆`, `P₊^1 = {0, ω₁, ω₆}`; for `E₇`, `P₊^1 = {0, ω₇}`.

### 0.4 Comparison with the Kac–Moody presentation

Identify `ĝ` with the derived algebra `[g̃, g̃]` of the untwisted affine Kac–Moody algebra
`g̃ = ĝ ⋊ ℂd` of KacMoody §1.5, and identify `L(k, λ)`, with its
`L_0`-grading, with the restriction of KacMoody's integrable module `L(kΛ₀ + λ)` with `d` acting
by `−L_0 + h_λ`. Transport KacMoody's complete reducibility of integrable category `O` to the
statement that every integrable level-`k` module in category `O` for `ĝ` with `L_0`
diagonalizable and bounded below lies in `Õ_k`.

*Needs:* §0.3; KacMoody §§1.5, 3.2, 3.3, 4.5.

## Layer 1: affine vertex operator algebras

### 1.1 The universal affine vertex operator algebra and its modules

For `κ ≠ 0` let `V^k(g) = M(k, 0)` with the vertex algebra structure, Sugawara conformal vector
and central charge `c_k = k dim g/κ` of AffineLieAlgebras A6.2, transported to the level-`k`
model by VertexOperatorAlgebrasAndTensorCategories 0.3a. Prove:

- the category of smooth level-`k` `ĝ`-modules is isomorphic to the category of weak
  `V^k(g)`-modules, with `x(z) = Σ (x ⊗ tⁿ) z^{−n−1}` (Zhang Theorem 5.2, from Frenkel–Zhu);
- under this isomorphism the objects of `O_κ` are generalized `V^k(g)`-modules in the sense of
  VertexOperatorAlgebrasAndTensorCategories 1.2, and they are `C₁`-cofinite and
  quasi-finite-dimensional (Zhang Propositions 5.10 and 5.11);
- the contragredient `D(W)` of §0.2 is the VOA contragredient `W′` of
  VertexOperatorAlgebrasAndTensorCategories 1.3;
- the Zhu algebra `A(V^k(g))` is isomorphic to `U(g)`, through `[x(−1)1] ↦ x`.

*Needs:* §§0.1–0.2; AffineLieAlgebras A6.1–A6.2; VertexOperatorAlgebrasAndTensorCategories §0.3a, §§1.1–1.3, §2.2a.

Source: Frenkel–Zhu (1992); Zhang, arXiv:math/0701260, §5, Theorem 5.2 and Propositions
5.10–5.11. Zhang's Proposition 5.8 is false (Huang, arXiv:1702.00133, §4); the closure statement
it was meant to give is §2.1's first item.

**Check.** For `sl₂` at `k = 1` the central charge is `c = 1`, and for `E₈` at `k = 1` it is
`248/31 = 8`; both agree with AffineLieAlgebras A6.2's checks.

### 1.2 The simple affine vertex operator algebra at positive integer level

For `k ∈ ℤ_{>0}` let `L_k(g) = L(k, 0)`. Prove that the maximal proper ideal of `V^k(g)` is
generated by `(e_θ ⊗ t⁻¹)^{k+1} 1`, that `L_k(g)` is a simple vertex operator algebra of CFT type
(`V_0 = ℂ1`, `V_n = 0` for `n < 0`) with `L_k(g)′ ≅ L_k(g)`, and that

- `A(L_k(g)) ≅ U(g)/⟨e_θ^{k+1}⟩`, a finite-dimensional semisimple algebra whose simple modules
  are the `L(λ)`, `λ ∈ P₊^k`;
- the irreducible ordinary `L_k(g)`-modules are exactly the `L(k, λ)`, `λ ∈ P₊^k`, and a smooth
  level-`k` `ĝ`-module is an `L_k(g)`-module iff `Y(e_θ, z)^{k+1} = 0` on it;
- the category of ordinary `L_k(g)`-modules is `Õ_k`.

*Needs:* §§0.3, 1.1; VertexOperatorAlgebrasAndTensorCategories §2.2a, §3.3a.

Source: Frenkel–Zhu (1992); Dong–Li–Mason, arXiv:q-alg/9508018, §3, the proof of Theorem 3.7
(the relation `Y_M(e_θ, z)^{ℓ+1} = 0`).

### 1.3 Regularity and Huang's hypotheses

Prove that `L_k(g)` is regular: every weak module is a direct sum of ordinary irreducible
modules (Dong–Li–Mason Theorem 3.7). Deduce complete reducibility of every `ℕ`-gradable weak
module, and `C₂`-cofiniteness (Li, Theorem 3.8: regular vertex operator algebras satisfy the
`C₂` condition). Conclude that `L_k(g)` satisfies the ordinary headline hypotheses of
VertexOperatorAlgebrasAndTensorCategories (simple, CFT type, self-dual, complete reducibility of
`ℕ`-gradable weak modules, `dim V/C₂(V) < ∞`). Prove also the direct statement that `V/C₂(V)` is
spanned by the images of monomials in the `x(−1)1` of bounded degree, from the vanishing of
`e_θ(−1)^{k+1}1` and the `g`-action, and compare it with Li's conclusion.

*Needs:* §1.2; VertexOperatorAlgebrasAndTensorCategories §4.0, §4.1, §4.2b.

Source: Dong–Li–Mason, arXiv:q-alg/9508018, Definition 3.1 and Theorem 3.7; Li, arXiv:math/9807077,
Theorem 3.8.

## Layer 2: braided tensor categories

### 2.1 The Kazhdan–Lusztig category as a logarithmic tensor category

VertexOperatorAlgebrasAndTensorCategories 9.1–9.2 assume real weights, whereas for `κ ∉ ℝ` the
generalized `L_0`-eigenvalues `h_λ + n` of objects of `O_κ` are not real (for `g = sl₂`, `κ = i`
and `λ = ω`, `h_ω = 3/(4κ) = −3i/4`). First prove the complex-weight form of 9.2: for `V` and a
full subcategory `C` satisfying the hypotheses of 9.1 with the real-weight hypothesis replaced by
finite length of every object of `C` (so that the weights of each object have finitely many
imaginary parts), the conclusion of 9.2 holds. Route: by Huang, arXiv:1702.00133, Remark 4.2,
what the real weights supply in the Huang–Lepowsky–Zhang construction is a unique expansion set
result, and Proposition 2.1 there gives one for powers with finitely many imaginary parts
(Remark 3.2 there records the resulting form of its Theorem 3.1). This statement is general
vertex-algebra theory, the subject of VertexOperatorAlgebrasAndTensorCategories Layer 9, which
states it for real weights.

For `κ ∉ ℚ_{≥0}` prove that `O_κ`, viewed as a category of generalized `V^k(g)`-modules by §1.1,
satisfies these hypotheses (those of VertexOperatorAlgebrasAndTensorCategories 9.1 when `κ ∈ ℝ`),
and construct its braided tensor category structure (9.2, or its complex-weight form when
`κ ∉ ℝ`). The verification consists of:

- closure: for `W₁, W₂ ∈ O_κ`, the Kazhdan–Lusztig double-dual product `D(W₁ ∘_{P(z)} W₂)` lies
  in `O_κ` (Zhang Theorem 2.5; KL I, Theorem 7.9, as cited by Huang, arXiv:1702.00133, §4), and
  the generalized module generated by any lower-bounded generalized `L_{P(z)}(0)`-eigenvector of
  `(W₁ ⊗ W₂)*` satisfying the `P(z)`-compatibility condition lies in `O_κ` (Huang,
  arXiv:1702.00133, Proposition 4.1);
- finite length: every object of `O_κ` has finite length (§0.2), so its weights have finitely
  many imaginary parts (arXiv:1702.00133, Remark 4.2);
- the convergence and extension property for products and iterates, from `C₁`-cofiniteness and
  quasi-finite-dimensionality (§1.1) by Huang–Lepowsky–Zhang VII, arXiv:1110.1929, Theorem 11.8;
  and from it and the first item the expansion condition (arXiv:1702.00133, Theorem 3.1, with
  Remark 3.2 when `κ ∉ ℝ`);
- the identification of the HLZ `P(z)`-tensor product with the Kazhdan–Lusztig double-dual
  product (Zhang §§4–5).

The unit is `M(k, 0)`, the twist is `θ = e^{2πi L_0}`, acting on a generalized eigenspace
`W_{[n]}` by `e^{2πi n}` times the unipotent `e^{2πi (L_0 − n)}`, and the contragredient
`D(W)` is the candidate dual. Rigidity is not proved by this route; it follows from §4.1
(Corollary §4.2).

*Needs:* §§0.2, 1.1; VertexOperatorAlgebrasAndTensorCategories §§1.6–1.7, §§9.1–9.2.

Source: Zhang, arXiv:math/0701260, Theorem 5.12; Huang, arXiv:1702.00133, §§2–4;
Huang–Lepowsky–Zhang VII, arXiv:1110.1929, Theorem 11.8; Huang, arXiv:1811.05123, §4.2.

**Check.** For `g` simply laced and `κ ∉ ℚ`, the tensor product `L(k, λ) ⊠ L(k, μ)` is
semisimple with multiplicity of `L(k, ν)` equal to the classical multiplicity of `L(ν)` in
`L(λ) ⊗ L(μ)`; this follows from §4.1 and QuantumGroupsAtRootsOfUnity 3.3 and distinguishes the
fusion product from the positive-level truncated product of §3.4.

### 2.2 The positive-level modular tensor category

For `k ∈ ℤ_{>0}` apply VertexOperatorAlgebrasAndTensorCategories Layer 10 to `L_k(g)` (§1.3) to
obtain the modular tensor category structure on `Õ_k`: tensor product, braiding, twist
`θ_λ = exp(2πi h_λ)` on `L(k, λ)`, contragredient duals `L(k, λ)′ ≅ L(k, −w₀λ)`, and categorical
`S`-matrix with `S_00 ≠ 0` and nondegeneracy. Record the explicit simple family `P₊^k`, the
vacuum label `0`, the duality involution `λ ↦ −w₀λ` and the conformal weights `h_λ`; these are
the labels used by every later comparison.

*Needs:* §§1.2–1.3; VertexOperatorAlgebrasAndTensorCategories §§10.0a–10.3b.

Source: Huang, arXiv:1811.05123, Theorem 4.3; Huang, arXiv:math/0502533 (as used in
VertexOperatorAlgebrasAndTensorCategories 10.1–10.3).

**Checks.**

- For `E₈` at `k = 1`, `Õ_1` has one simple object, so as a braided fusion category it is `Vec`
  with its unique braiding; the twist is trivial and `c = 8`.
- For `E₈` at `k = 2`, `h_{ω₈} = 60/64 = 15/16` and `h_{ω₁} = 96/64 = 3/2`, with `c = 31/2`.
- For `E₆` at `k = 1`, `h_{ω₁} = h_{ω₆} = (52/3)/26 = 2/3`; for `E₇` at `k = 1`,
  `h_{ω₇} = (57/2)/38 = 3/4`.

## Layer 3: affine characters, Kac–Peterson and the modular data of `Õ_k`

### 3.1 Theta functions of the coroot lattice

For a positive integer `n` and `μ ∈ P/nQ∨` define the level-`n` theta function on
`ℍ × h_ℂ`,

`Θ_{μ, n}(τ, z) = Σ_{γ ∈ Q∨ + μ/n} exp(πi n (γ, γ) τ − 2πi n (γ, z))`,

obtain its absolute and locally uniform convergence and its holomorphy from SpecialFunctionsTheta
§7.1: in the coordinates of a basis `β_1, …, β_r` of `Q∨` with Gram matrix `G = ((β_i, β_j))`,
`Θ_{μ, n}(τ, z) = θ[a, 0](−n((β_i, z))_i | nτG)`, where `a` is the coordinate vector of `μ/n` and
`nτG` lies in the Siegel upper half-space. Prove periodicity in `μ` modulo `nQ∨`, the
translation law `Θ_{μ, n}(τ + 1, z) = exp(πi (μ, μ)/n) Θ_{μ, n}(τ, z)` (using `(Q∨, Q∨) ⊆ 2ℤ`
in the normalization of Conventions and `(P, Q∨) ⊆ ℤ`), and the inversion law

    Θ_{μ, n}(−1/τ, z/τ) = (−iτ)^{r/2} |P/nQ∨|^{−1/2} exp(πi n (z, z)/τ)
                            Σ_{ν ∈ P/nQ∨} exp(−2πi (μ, ν)/n) Θ_{ν, n}(τ, z)

with `r = rank g` and the principal branch of `(−iτ)^{r/2}`, by Poisson summation over `Q∨`
with Gaussian test function. Prove the `W`-equivariance `Θ_{wμ, n}(τ, wz) = Θ_{μ, n}(τ, z)` and
define the alternating sums `A_{μ, n} = Σ_{w ∈ W} ε(w) Θ_{wμ, n}`.

*Needs:* SpecialFunctionsTheta §7.1; ThetaSeries §§1.1, 1.6; Tau Ceti `RootPairing.affineWeylGroup`;
Mathlib `Complex.exp`, `UpperHalfPlane`.

Source: Kac, *Infinite-dimensional Lie algebras*, Chapter 13; Kac–Peterson (1984).

**Check.** For `g = sl₂`, `Q∨ = ℤα`, `(α, α) = 2`, `P/nQ∨ ≅ ℤ/2n`, and `Θ_{j, n}` is the classical
level-`n` theta function `Σ_{m ∈ ℤ + j/2n} q^{n m²} y^{−nm}`; the inversion matrix is
`(2n)^{−1/2} exp(−πi jl/n)`, which is unitary.

### 3.2 Normalized characters

Prove the Freudenthal–de Vries strange formula `(ρ, ρ) = h∨ dim g/12`, for the form of
Conventions (`(θ, θ) = 2`). Route: the left side of the Weyl denominator identity
`Σ_{w ∈ W} ε(w) e^{(wρ, x)} = Π_{α>0} 2 sinh((α, x)/2)` on `h_ℝ` is an eigenfunction of the
Laplacian with eigenvalue `(ρ, ρ)`. Compare the terms of degree `|Δ₊|` on the two sides of
`Δ(Π_{α>0} 2 sinh((α, x)/2)) = (ρ, ρ) Π_{α>0} 2 sinh((α, x)/2)`, using that `Π_{α>0} (α, x)` is
harmonic and that `Σ_{α∈Δ} (α, x)(α, y) = 2h∨ (x, y)` (the Killing form is `2h∨ (−, −)`). This
gives `(ρ, ρ) = h∨|Δ₊|/6 + h∨ r/12` with `r = rank g`, and `dim g = r + 2|Δ₊|`.

For `k ∈ ℤ_{>0}` and `λ ∈ P₊^k` define the normalized character
`χ_λ(τ, z) = tr_{L(k, λ)} exp(2πi τ (L_0 − c_k/24)) exp(−2πi z)` (with `z ∈ h_ℂ` acting through
`h ⊗ 1`). Prove, from the Weyl–Kac formula and the denominator identity of KacMoody §4.4
transported along §0.4, that

`χ_λ = A_{λ+ρ, κ} / A_{ρ, h∨}`,

with the exponent `h_λ − c_k/24 = (λ+ρ, λ+ρ)/2κ − (ρ, ρ)/2h∨` (by the strange formula), that
the series converges on `ℍ × h_ℂ`, and that the functions `χ_λ`, `λ ∈ P₊^k`, are
linearly independent. Linear independence uses the full variable `z`: the specializations
`χ_λ(τ, 0)` satisfy `χ_λ(τ, 0) = χ_{−w₀λ}(τ, 0)`.

*Needs:* §§0.4, 3.1; KacMoody §§4.4–4.5; for the strange formula, LieHighestWeight Layer 6 (the
Weyl denominator identity) and AffineLieAlgebras A2.2 (the Killing form is `2h∨ κ0`).

Source: Kac, *Infinite-dimensional Lie algebras*, Chapters 12–13.

**Check.** For `E₆`, `E₇` and `E₈` (`h∨ = 12, 18, 30`, `dim g = 78, 133, 248`) the strange formula
gives `(ρ, ρ) = 78, 399/2, 620`, which are the values of `ρᵀ A⁻¹ ρ` for the Cartan matrix `A` in
fundamental-weight coordinates. With the form dual to the Killing form in place of `(−, −)`,
`(ρ, ρ)` would be `dim g/24`, smaller by the factor `2h∨`.

### 3.3 The Kac–Peterson transformation

Prove that for `λ ∈ P₊^k`

- `χ_λ(τ + 1, z) = exp(2πi (h_λ − c_k/24)) χ_λ(τ, z)`;
- `χ_λ(−1/τ, z/τ) = exp(πi k (z, z)/τ) Σ_{μ ∈ P₊^k} S^{KP}_{λμ} χ_μ(τ, z)`, where
  `S^{KP}_{λμ} = i^{|Δ₊|} |P/κQ∨|^{−1/2} Σ_{w ∈ W} ε(w) exp(−2πi (w(λ+ρ), μ+ρ)/κ)`.

Derive this from §3.1 applied to numerator (level `κ`) and denominator (level `h∨`), the
bijection between `P₊^k + ρ` and the regular `W ⋉ κQ∨`-orbits in `P` (Tau Ceti
`RootPairing.fundamentalAlcove`), and the vanishing of the alternating sums on walls. Prove that
`S^{KP}` is symmetric and unitary, that `(S^{KP})² = C` with `C_{λμ} = δ_{μ, −w₀λ}`, that
`(S^{KP} T^{KP})³ = (S^{KP})²` for `T^{KP} = diag(exp(2πi (h_λ − c_k/24)))`, and that
`S^{KP}_{0λ} > 0` for every `λ ∈ P₊^k`, with `S^{KP}_{0λ}/S^{KP}_{00} = Π_{α>0} sin(π(λ+ρ, α)/κ)/sin(π(ρ, α)/κ)`.

*Needs:* §§3.1–3.2; Tau Ceti `RootPairing.fundamentalAlcove`,
`RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq`.

Source: Kac–Peterson (1984); Kac, *Infinite-dimensional Lie algebras*, Chapter 13.

**Checks.**

- For `sl₂` at level `k`, `|Δ₊| = 1`, `|P/κQ∨| = 2κ` and
  `S^{KP}_{ab} = √(2/κ) sin(π(a+1)(b+1)/κ)`, the matrix `normalizedS` of QuantumGroupModularData
  §4.3.
- For `E₈` at `k = 1`, `S^{KP} = (1)` and `T^{KP} = (exp(−2πi/3))`, since `c = 8`.

### 3.4 Categorical modular data and the Verlinde formula for affine Lie algebras

Prove Miyamoto's transformation law for trace functions with a Heisenberg insertion. Let `V` be a
rational, `C₂`-cofinite vertex operator algebra of CFT type (`V_n = 0` for `n < 0`, `V_0 = ℂ1`),
with simple modules `W_1, …, W_m` and the representation `ρ` of `SL₂(ℤ)` on its one-point traces
(VertexOperatorAlgebrasAndTensorCategories 5.3a). For `v ∈ V_1` with `v(0)v = 0` write
`v(1)v = −⟨v, v⟩1` and `Z_W(v, τ) = tr_W exp(2πi v(0)) q^{L_0 − c/24}`. Prove

`Z_{W_h}(v/τ, −1/τ) = exp(−πi ⟨v, v⟩/τ) Σ_k ρ(S)_{hk} Z_{W_k}(v, τ)`.

Route (Miyamoto): express the genus-one traces with `n` insertions of the vertex operator of `v`
through the Weierstrass function `P₂`, the pairing `⟨v, v⟩` and the traces of the powers of
`v(0)`; apply their `SL₂(ℤ)` law (VertexOperatorAlgebrasAndTensorCategories 10.0a) and sum the
exponential series. This is general vertex-algebra theory, the subject of
VertexOperatorAlgebrasAndTensorCategories Layer 5, which states the one-point law without this
insertion.

For `k ∈ ℤ_{>0}` prove that the analytic `S`-matrix `ρ(S)` of `L_k(g)` equals `S^{KP}`, in the
labelling `P₊^k`. For `z ∈ h` the vector `v = −z(−1)1` of `V_1` has `v(0)v = 0` and
`⟨v, v⟩ = −k (z, z)`, so the law above reads
`χ_λ(−1/τ, z/τ) = exp(πi k (z, z)/τ) Σ_μ ρ(S)_{λμ} χ_μ(τ, z)`; the linear independence of the
`χ_λ` (§3.2) and §3.3 give `ρ(S) = S^{KP}`. Then, by
VertexOperatorAlgebrasAndTensorCategories 10.3–10.3b, prove for the modular tensor category
`Õ_k` of §2.2:

- the normalized categorical `S`-matrix of Conventions is `conj(S^{KP}) = S^{KP} C`, with
  `C_{λμ} = δ_{μ, −w₀λ}`, and `T = diag(exp(−2πi h_λ))`;
- the categorical dimensions are `d_λ = S^{KP}_{0λ}/S^{KP}_{00} > 0`, and `Dim(Õ_k) = (S^{KP}_{00})^{−2}`;
- the fusion coefficients are `N_{λμ}^ν = Σ_σ S^{KP}_{λσ} S^{KP}_{μσ} conj(S^{KP}_{νσ}) / S^{KP}_{0σ}`
  (VertexOperatorAlgebrasAndTensorCategories 10.0b; BraidedFusionAndModularData §2.2);
- these are the Kac–Walton numbers of QuantumGroupsAtRootsOfUnity 9.5 for the simply connected
  datum of `g` at `ℓ = mκ`: at `q = exp(πi/(mκ))`, after converting the form by the factor `m`,
  QuantumGroupModularData's Weyl sum `B_{λμ}` is the complex conjugate of the Kac–Peterson sum
  (reindexed by `w ↦ w⁻¹`), so `conj(S^{KP}_{λμ}) = S^{KP}_{00} B_{λμ}/B_{00}`; transport
  QuantumGroupModularData §1.3.

This is the Verlinde formula for the affine Lie algebra `ĝ` at level `k`, for every simple `g`
and every `k ∈ ℤ_{>0}`.

*Needs:* §§1.3, 2.2, 3.2–3.3; VertexOperatorAlgebrasAndTensorCategories §5.3a, §§10.0a–10.0b,
§§10.3–10.3b; BraidedFusionAndModularData §§1.1, 2.1–2.2; QuantumGroupModularData §§1.2–1.3, 2.1–2.2;
QuantumGroupsAtRootsOfUnity §§0.3–0.4, 9.5.

Source: Huang, arXiv:math/0406291 (Verlinde formula for vertex operator algebras); Miyamoto,
*A modular invariance on the theta functions defined on vertex operator algebras*,
arXiv:math/9809168, §4, Theorem A at `α = S` and the Main Theorem, which identifies its
coefficients with Zhu's; Krauel–Miyamoto, arXiv:1501.00124, Theorem 1 (the analogous statement
for conformal-vector insertions); Kac–Peterson (1984).

**Checks.**

- For `sl₃` at `k = 1` (`κ = 4`, `P₊^1 = {0, ω₁, ω₂}`, `h_{ω₁} = h_{ω₂} = 1/3`), `Õ_1` is
  pointed with fusion group `ℤ/3`, so its categorical `S_{ω₁ω₁} = θ_{ω₂}/θ_{ω₁}² = e^{−2πi/3}`,
  normalized `e^{−2πi/3}/√3`, whereas `S^{KP}_{ω₁ω₁} = e^{2πi/3}/√3`. With
  `T = diag(θ_λ⁻¹)`, the pair `(conj(S^{KP}), T)` satisfies `(ST)³ = −i S²`, and the pair
  `(S^{KP}, T)` satisfies no relation `(ST)³ = ξ S²`.
- For `sl₂` at level `k` the Verlinde coefficients are the truncated Clebsch–Gordan rule
  (QuantumGroupModularData `verlinde`).
- For `E₈` at `k = 2`: `d_{ω₈} = √2`, `d_{ω₁} = 1`, `L(2, ω₈)^{⊠2} ≅ L(2, 0) ⊕ L(2, ω₁)` and
  `L(2, ω₁)^{⊠2} ≅ L(2, 0)`: the Ising fusion rules, with `FPdim = 4`.
- For `E₆` and `E₇` at `k = 1` the simple objects are invertible with fusion group `ℤ/3` and
  `ℤ/2` respectively.

## Layer 4: the Kazhdan–Lusztig equivalence

### 4.1 The equivalence

Let `g` be simply laced, `G` the simply connected group, and let `κ ∉ ℚ_{≥0}`. When
`κ ∈ ℚ_{<0}`, write `κ = −p/r` in lowest terms with `p, r > 0`, and assume `p ≥ p_KL(g)`, the
bound of Kazhdan–Lusztig IV (Corollary 2, p. 413, as cited by Chen–Fu), which Chen–Fu tabulate as
`1` for `A_n` and `D_{2n}`, `3` for `D_{2n+1}`, `14` for `E₆`, `20` for `E₇`, and `32` for `E₈`
(following Tanisaki; Kazhdan–Lusztig IV prints `26`). With `q = exp(πi/κ)` and `s` as in
Conventions, construct a braided tensor equivalence

`F_κ : O_κ ≃ Rep_q(G)`

between the braided tensor category of §2.1 and the braided category `Rep_q(G)` of
QuantumGroupsAtRootsOfUnity Layers 1–2 over `ℂ`, sending `L(k, λ)` to the simple module of highest
weight `λ` for every `λ ∈ P₊`. Prove that `F_κ` carries the twist `e^{2πi L_0}` to the ribbon
twist of QuantumGroupsAtRootsOfUnity §2.3, and identify the two sides' contragredient and dual
functors.

The route is that of Kazhdan–Lusztig: the double-dual tensor product and associativity
constraint of KL I–II (equivalently §2.1), the Drinfeld–Kohno type comparison of the
Knizhnik–Zamolodchikov monodromy with the quantum `R`-matrix at generic `κ`, rigidity and the
quasi-Hopf reconstruction of KL III–IV, and the passage to rational `κ` in KL IV. For
`κ ∉ ℚ`, both sides are semisimple with simple objects labelled by `P₊`
(§0.2; QuantumGroupsAtRootsOfUnity Layer 3), and the generic case is proved first.

*Needs:* §§2.1, 0.2; QuantumGroupsAtRootsOfUnity §§1.1, 1.3–1.5, 2.1–2.3, 3.1–3.4;
GenericQuantumGroupTensorCategories §§0.1–0.2, 1.1–1.2.

Source: Kazhdan–Lusztig I–IV (1993–1994), with the announcement Kazhdan–Lusztig (1991);
statement in Huang, arXiv:1811.05123, Theorem 4.1; Chen–Fu, arXiv:2111.14606, §1.1 (statement of
the theorem, the condition on small roots of unity, and the table of bounds with its footnote).

**Check.** At `κ ∉ ℚ`, `F_κ` sends the fusion product `L(k, λ) ⊠ L(k, μ)` to
`V_q(λ) ⊗ V_q(μ)`, whose decomposition is the classical one (QuantumGroupsAtRootsOfUnity 3.3);
the twist on `L(k, λ)` is `exp(πi (λ, λ+2ρ)/κ) = q^{(λ, λ+2ρ)}`.

### 4.2 Consequences at negative level

Deduce from §4.1:

- `O_κ` is rigid, with dual the contragredient `D`, and ribbon with twist `e^{2πi L_0}`;
- `F_κ` sends the Weyl module `M(k, λ)` to the Weyl module `Δ_q(λ)` and its contragredient
  `D(M(k, λ))` to the dual Weyl module `∇_q(−w₀λ) = Δ_q(λ)*` of QuantumGroupsAtRootsOfUnity
  §§1.3–1.4, and `O_κ` is a highest-weight category with standard objects `M(k, λ)`
  (QuantumGroupsAtRootsOfUnity §1.5);
- for `κ ∈ ℚ_{<0}` within the bound, the tilting objects of `O_κ` (objects with Weyl and
  contragredient Weyl filtrations) form a full braided tensor subcategory, sent by `F_κ` onto
  `Tilt_q(G)`, and its semisimplification is braided equivalent to `C(G, q, s)`
  (QuantumGroupsAtRootsOfUnity §§8.1–8.2, 9.1–9.2).

*Needs:* §4.1; QuantumGroupsAtRootsOfUnity §§1.3–1.5, 8.1–8.2, 9.1–9.2.

## Layer 5: the positive-level equivalence and the modular data of `C(g, k)`

### 5.1 Finkelberg's theorem

Let `g` be simply laced, `k ∈ ℤ_{>0}`, `κ = k + h∨`, and assume
`(g, k) ∉ {(E₆, 1), (E₇, 1), (E₈, 1), (E₈, 2)}`. With `q = exp(πi/κ)` and `s` as in Conventions,
construct a braided tensor equivalence

`Φ_k : Õ_k ≃ C(G, q, s)`

from the modular tensor category of §2.2 to the semisimplified tilting category of
QuantumGroupsAtRootsOfUnity §9.2, sending `L(k, λ)` to the class of `T(λ)` for `λ ∈ P₊^k` and
matching twists (`exp(2πi h_λ) = q^{(λ, λ+2ρ)}`). Route (Finkelberg): construct a functor from
`Õ_k` to the semisimplification of the tilting subcategory of the Kazhdan–Lusztig category at
the opposite shifted level `−κ` (§4.2), by the contragredient and the Beilinson–Feigin–Mazur
description of the positive-level fusion product; prove it is a tensor functor using the fusion
rules and Verlinde formula of §3.4 and the rigidity of §4.2 (Finkelberg's erratum); compose with
§4.2's identification with `C(G, q^{−1}, s^{−1})`, and pass to `C(G, q, s)` by the orientation
reversal that matches the twists. Prove that the tensor structure on `Õ_k` used by Finkelberg is
the Huang–Lepowsky structure of §2.2, through the identification of both fusion products with
the Kazhdan–Lusztig double-dual construction at level `k`.

*Needs:* §§2.2, 3.4, 4.1–4.2; QuantumGroupsAtRootsOfUnity §§9.2–9.5.

Source: Finkelberg, *An equivalence of fusion categories* (1996) and its erratum (2013), building
on Finkelberg's thesis (1993); account of the route and of the exceptional cases in Huang,
arXiv:1811.05123, §4.3 and Problem 4.4, and in Pinzari, arXiv:2602.08348, §3, and
Ciamprone–Giannone–Pinzari, arXiv:2612.19159, §1.

### 5.2 The four exceptional cases

Prove the conclusion of §5.1 for `(E₆, 1)`, `(E₇, 1)`, `(E₈, 1)` and `(E₈, 2)` by
classification, without the Kazhdan–Lusztig equivalence:

- `(E₈, 1)`: both categories have one simple object (§0.3, QuantumGroupsAtRootsOfUnity §9.3), so
  both are braided equivalent to `Vec`.
- `(E₆, 1)` and `(E₇, 1)`: both categories are pointed with fusion group `ℤ/3`, respectively
  `ℤ/2` (§3.4 and QuantumGroupsAtRootsOfUnity §9.5). A pointed braided fusion category is
  determined up to braided equivalence by its pre-metric group `(A, q(a) = c_{a,a})`
  (ConcreteFusionCategories §2.1), and for the dimension-one spherical structure the twist equals
  `q` (ConcreteFusionCategories §2.2). Both categories have positive dimensions (§3.4 and
  QuantumGroupsAtRootsOfUnity §0.4), so both spherical structures are the dimension-one ones,
  and the twists agree: `exp(2πi h_λ) = q^{(λ, λ+2ρ)}` with `h_{ω₁} = h_{ω₆} = 2/3` for `E₆` and
  `h_{ω₇} = 3/4` for `E₇`. Hence the pre-metric groups agree.
- `(E₈, 2)`: both categories are Ising braided categories (Ising fusion rules by §3.4 and
  QuantumGroupsAtRootsOfUnity §9.5). An Ising braided category is determined up to braided
  equivalence by the scalar `ζ`, `ζ⁸ = −1`, by which `c_{X,X}` acts on `Hom(1, X ⊗ X)` (DGNO
  Corollary B.16). Prove that for a spherical structure with `d(X) = ε(ζ² + ζ⁻²)` one has
  `θ_X = εζ⁻¹` (DGNO Proposition B.20). For the positive spherical structure this determines
  `ζ` from `θ_X`; both categories have `d(X) = √2 > 0` and `θ_X = exp(2πi · 15/16)`, hence the
  same `ζ`.

In each case, a braided equivalence between braided fusion categories with positive dimensions
preserves the positive spherical structure, hence the twist, so the equivalence is ribbon.

*Needs:* §§0.3, 2.2, 3.4; QuantumGroupsAtRootsOfUnity §§0.4, 9.3–9.5; ConcreteFusionCategories
§§2.1–2.2, 3.1–3.2; BraidedFusionWittAndCores §3.2; PivotalSpherical Layer 10.

Source: Drinfeld–Gelaki–Nikshych–Ostrik, arXiv:0906.0620, §2, subsection "Pointed braided
categories and pre-metric groups" (Proposition 2.41 and the formula `θ_g = q(g)` after it), and
Appendix B (Corollaries B.13 and B.16, Proposition B.20).

**Check.** `θ_{ω₈} = exp(2πi · 15/16) = exp(−2πi/16)`, so `(E₈, 2)` is the complex conjugate of
the Ising category of the critical Ising model (`h_σ = 1/16`), consistent with
`c = 31/2 ≡ −1/2 (mod 8)`.

### 5.3 Modular data of `C(g, k)`

For `g` simply laced and `k ∈ ℤ_{>0}` deduce from §§5.1–5.2 and §3.4 that the modular data of
`C(G, exp(πi/κ), s)` computed in QuantumGroupModularData §§1.2–1.3 is
`(conj(S^{KP}), diag(exp(−2πi h_λ)))`, as for `Õ_k` in §3.4, that its multiplicative central
charge is `exp(2πi c_k/8)` with
`c_k = k dim g/κ`, and that `Õ_k` and `C(G, q, s)` have the same field of definition and Galois
action on simple objects (ModularCategoryCongruenceAndGalois, transported along `Φ_k`). For every
simple `g` (including non-simply-laced), the modular data of `Õ_k` is that of §3.4, without
`Φ_k`.

*Needs:* §§3.4, 5.1–5.2; QuantumGroupModularData §§1.2–1.3, 4.1; BraidedFusionAndModularData
§§3.1–3.2; ModularCategoryCongruenceAndGalois Layers 3–4.

**Check.** For `sl₂` at level `k`, `c_k = 3k/(k+2)` and the multiplicative central charge is
`exp(2πi · 3k/(8(k+2)))`; at `k = 1` it is `exp(πi/4)`, the semion.

## Scope and ownership

This roadmap owns:

- the categories `O_κ` and `Õ_k` of `ĝ`-modules and their module-theoretic structure (Layer 0);
- the affine vertex operator algebras `V^k(g)` and `L_k(g)` as vertex operator algebras with
  their module categories, Zhu algebras, rationality, regularity and `C₂`-cofiniteness
  (Layer 1);
- the verification that `O_κ` and `Õ_k` satisfy the hypotheses of the general logarithmic and
  ordinary tensor theories, the complex-weight form of the Huang–Lepowsky–Zhang braided tensor
  category theorem, and the resulting braided and modular structures (Layer 2);
- theta functions of the coroot lattice with elliptic variable, the strange formula, the
  Kac–Peterson modular transformation of affine characters, Miyamoto's transformation law for
  trace functions with a Heisenberg insertion, the identification with the categorical modular
  data, and the Verlinde formula for affine Lie algebras (Layer 3);
- the Kazhdan–Lusztig equivalence and its consequences (Layer 4);
- Finkelberg's equivalence, the four exceptional cases, and the modular data of `C(g, k)`
  (Layer 5).

It consumes, by section: `ĝ`, levels, smooth modules, `V_κ` and the Sugawara vector from
AffineLieAlgebras; the general vertex-algebraic tensor theory, Zhu theory and Huang's theorem
from VertexOperatorAlgebrasAndTensorCategories; `Rep_q(G)`, tilting modules, `C(G, q, s)` and the
Kac–Walton formula from QuantumGroupsAtRootsOfUnity; the Weyl-sum `S`-matrix and modularity of
`C(G, q, s)` from QuantumGroupModularData; generic modular identities from
BraidedFusionAndModularData; integrable modules and the Weyl–Kac formula from KacMoody; Poisson
summation from ThetaSeries; convergence of theta series with characteristics from
SpecialFunctionsTheta; pointed braided classification from ConcreteFusionCategories and
Ising braidings from BraidedFusionWittAndCores.

For `g = sl_N`, the integral-level statements of §§2.2, 3.4 and 5.1 are the case `v = 1` of the
admissible levels `k = −N + u/v` that FiniteTypeAVOARealization treats; this roadmap owns them,
as it owns the same statements for the other `g`.

Outside this roadmap:

- the Kazhdan–Lusztig and Finkelberg equivalences for non-simply-laced `g`. The cited literature
  states them for simply laced `g`; the modular data of `Õ_k` for non-simply-laced `g` is
  covered here by Layer 3, which does not use an equivalence;
- levels with `κ ∈ ℚ_{>0}` other than the integrable levels `k ∈ ℤ_{>0}`, in particular
  admissible levels and the Creutzig–Huang–Yang braided structure on ordinary modules of
  `L_k(g)` there;
- Iwahori-integrable and factorizable extensions of the Kazhdan–Lusztig equivalence (Chen–Fu,
  Gaitsgory), and the derived categories of `O_κ`;
- conformal blocks on curves of higher genus and the Wess–Zumino–Witten modular functor
  (ModularFunctorsAndAnomalyReconstruction), and Reshetikhin–Turaev invariants
  (ReshetikhinTuraevSurgeryInvariants);
- unitarity of `Õ_k` and of `C(G, q, s)` (Wenzl, Gui), and conformal nets;
- formal `ℏ`-adic Drinfeld–Kohno and Etingof–Kazhdan comparisons (DrinfeldAssociatorsAndQuantization);
- reconstruction of fusion categories with prescribed type-`A` Verlinde fusion rules
  (TypeAFusionReconstruction), which can consume §5.3.

## Exact supplier contracts

### From AffineLieAlgebras

- A2.1–A2.2: `ĝκ`, the rescaling between `κ = kκ0` and `K = k`, `h∨` with `Killing = 2h∨κ0`.
- A3.1: smooth modules, induction and the polynomial/formal comparison, used for generalized Weyl
  modules and for the smoothness convention.
- A6.1–A6.2: the vacuum vertex algebra `Vκ`, its PBW description, the Sugawara conformal vector and
  central charge `k dim g/(k + h∨)` for `k + h∨ ≠ 0`.

### From VertexOperatorAlgebrasAndTensorCategories

- 0.3a: the comparison of the level-`k` vacuum with A6.2's `Vκ` and its conformal structure.
- 1.1–1.3, 1.6–1.7: weak, ordinary and generalized modules, contragredients, intertwiners and
  `P(z)` completions.
- 2.2a, 3.3a: the Zhu algebra and the Zhu correspondence.
- 4.0, 4.1, 4.2b: `C₂`-cofiniteness, finite Zhu theory and the rationality comparisons.
- 5.3a, 10.0a: genus-one one-point traces and their `SL₂(ℤ)` transformation matrix `ρ`, and the
  genus-one traces with vertex-operator insertions used in the route of Miyamoto's law (§3.4).
- 9.1–9.2: the general HLZ hypotheses, with real weights, and the braided tensor category they
  produce; §2.1 states the form with complex weights of finite-length objects.
- 10.0b, 10.1–10.3b: the Verlinde formula, rigidity, ribbon structure and Huang's modular tensor
  category under the ordinary headline hypotheses, with the identification of the analytic and
  categorical `S`-matrices.

### From QuantumGroupsAtRootsOfUnity

- 0.3–0.4: the level-`ℓ` alcove and quantum Weyl dimensions; at integer level the alcove is
  `P₊^k` (its Conventions: `ℓ = m(k + h∨)`).
- 1.1, 1.3–1.5: `Rep_q(G)` over `ℂ` at any `q`, Weyl and dual Weyl modules, highest-weight
  structure.
- 2.1–2.3: quasi-`R`-matrix, braiding `c = τ ∘ D ∘ Θ` and twist `q^{(λ, λ+2ρ)}`.
- 3.1–3.4: the semisimple generic case.
- 8.1–8.2, 9.1–9.5: tilting modules, semisimplification, `C(G, q, s)`, the alcove description and
  the Kac–Walton formula.

### From GenericQuantumGroupTensorCategories

- 0.1–0.2, 1.1–1.2: the generic and divided-power models, the locally finite `R`-action and the
  ribbon comparison, used at `κ ∉ ℚ`.

### From QuantumGroupModularData

- 1.2: the Weyl alternating-sum formula for the `S`-matrix and twist of `C(G, q, s)`.
- 1.3, 2.1–2.2: transport of `S² = Dim·C` and the Verlinde formula, and full-weight-lattice
  modularity, used at integer level.
- 4.1, 4.3: the cyclotomic field and normalization, and the type `A₁` formulas.

### From BraidedFusionAndModularData

- 1.1, 2.1–2.2: trace identities, `S² = Dim·C`, the Verlinde formula.
- 3.1–3.2: Gauss sums, the multiplicative central charge and the projective modular action.

### From KacMoody

- 1.5: the untwisted affine algebra as loops plus a degree derivation.
- 3.2–3.3: integrable modules, category `O` and complete reducibility.
- 4.4–4.5: the Weyl–Kac character formula, the denominator identity and the affine homogeneous
  grading.

### From LieHighestWeight

- Layer 3: finite-dimensional simple modules `L(λ)`.
- Layer 6: Weyl character and dimension formulas: the Weyl denominator identity, from which §3.2
  proves the strange formula, and the positivity of `S^{KP}_{0λ}`.

### From ThetaSeries

- 1.1, 1.6: Poisson summation over a full lattice and Gaussian Fourier transforms, used for the
  inversion law of §3.1.

### From SpecialFunctionsTheta

- 7.1: absolute and locally uniform convergence and holomorphy of the theta series
  `θ[a, b](z|Ω)` with real characteristics on `ℂ^r` times the Siegel upper half-space, of which
  the `Θ_{μ, n}` of §3.1 are specializations. Its modular law (7.6) treats half-integer
  characteristics, so the inversion over `P/nQ∨` is proved in §3.1.

### From ConcreteFusionCategories, BraidedFusionWittAndCores and PivotalSpherical

- ConcreteFusionCategories §§2.1–2.2: classification of pointed braided fusion categories by
  pre-metric groups, and the twist of the dimension-one spherical structure.
- ConcreteFusionCategories §§3.1–3.2: Tambara–Yamagami categories, including the Ising fusion
  categories `TY(ℤ/2, χ, τ)`.
- BraidedFusionWittAndCores §3.2: classification of braidings on Ising fusion categories (DGNO
  Appendix B); the twist formula is proved in §5.2.
- PivotalSpherical Layer 10: ribbon structures and spherical structures.

### From ModularCategoryCongruenceAndGalois

- Layers 3–4: fields of definition and the Galois action on modular data, transported along `Φ_k`
  in §5.3.

## References

- I. B. Frenkel, Y. Zhu, *Vertex operator algebras associated to representations of affine and
  Virasoro algebras*, Duke Math. J. 66 (1992), 123–168.
- D. Kazhdan, G. Lusztig, *Affine Lie algebras and quantum groups*, Int. Math. Res. Notices 1991,
  no. 2, 21–29.
- D. Kazhdan, G. Lusztig, *Tensor structures arising from affine Lie algebras I, II*, J. Amer.
  Math. Soc. 6 (1993), 905–947 and 949–1011; *III, IV*, J. Amer. Math. Soc. 7 (1994), 335–381 and
  383–453.
- M. Finkelberg, *An equivalence of fusion categories*, Geom. Funct. Anal. 6 (1996), 249–267;
  *Erratum*, Geom. Funct. Anal. 23 (2013), 810–811.
- L. Zhang, *Vertex tensor category structure on a category of Kazhdan–Lusztig*, New York J. Math.
  14 (2008), 261–284, [arXiv:math/0701260](https://arxiv.org/abs/math/0701260).
- Y.-Z. Huang, *On the applicability of logarithmic tensor category theory*,
  [arXiv:1702.00133](https://arxiv.org/abs/1702.00133).
- Y.-Z. Huang, J. Lepowsky, L. Zhang, *Logarithmic tensor category theory, VII: Convergence and
  extension properties and applications to expansion for intertwining maps*,
  [arXiv:1110.1929](https://arxiv.org/abs/1110.1929).
- Y.-Z. Huang, *Affine Lie algebras and tensor categories*,
  [arXiv:1811.05123](https://arxiv.org/abs/1811.05123).
- Y.-Z. Huang, *Vertex operator algebras and the Verlinde conjecture*,
  [arXiv:math/0406291](https://arxiv.org/abs/math/0406291); *Rigidity and modularity of vertex
  tensor categories*, [arXiv:math/0502533](https://arxiv.org/abs/math/0502533).
- C. Dong, H. Li, G. Mason, *Regularity of rational vertex operator algebras*, Adv. Math. 132
  (1997), [arXiv:q-alg/9508018](https://arxiv.org/abs/q-alg/9508018).
- H. Li, *Some finiteness properties of regular vertex operator algebras*, J. Algebra 212 (1999),
  [arXiv:math/9807077](https://arxiv.org/abs/math/9807077).
- V. G. Kac, *Infinite-dimensional Lie algebras*, third edition, Cambridge University Press, 1990,
  Chapters 10, 12 and 13.
- V. G. Kac, D. Peterson, *Infinite-dimensional Lie algebras, theta functions and modular forms*,
  Adv. Math. 53 (1984), 125–264.
- M. Miyamoto, *A modular invariance on the theta functions defined on vertex operator algebras*,
  Duke Math. J. 101 (2000), [arXiv:math/9809168](https://arxiv.org/abs/math/9809168).
- M. Krauel, M. Miyamoto, *A modular invariance property of multivariable trace functions for
  regular vertex operator algebras*, J. Algebra 444 (2015),
  [arXiv:1501.00124](https://arxiv.org/abs/1501.00124).
- L. Chen, Y. Fu, *An extension of the Kazhdan–Lusztig equivalence*,
  [arXiv:2111.14606](https://arxiv.org/abs/2111.14606).
- V. Drinfeld, S. Gelaki, D. Nikshych, V. Ostrik, *On braided fusion categories I*, Selecta Math.
  16 (2010), [arXiv:0906.0620](https://arxiv.org/abs/0906.0620).
- C. Pinzari, *The braided Doplicher–Roberts program and the Finkelberg–Kazhdan–Lusztig
  equivalence*, [arXiv:2602.08348](https://arxiv.org/abs/2602.08348).
- S. Ciamprone, M. V. Giannone, C. Pinzari, *A direct construction of the
  Kazhdan–Lusztig–Finkelberg equivalence*, [arXiv:2612.19159](https://arxiv.org/abs/2612.19159).
