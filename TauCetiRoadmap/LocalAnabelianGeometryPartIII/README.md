# Roadmap: local anabelian geometry, Part III: higher-dimensional local fields

**Summary.** Let `K` be a two-dimensional local field of characteristic `p ≥ 3`, so
`K ≅ k((τ₀))((t₀))` with `k` finite, and fix a field of one-dimensional constants `K_c ⊂ K`, a
closed one-dimensional subfield algebraically closed in `K` (for instance `k((t₀))`). With this
F-structure, the absolute Galois group `Γ_K` carries Abrashkin's ramification filtration
`Γ_K^{(j)}`, indexed by `j ∈ J(2) = J_1 ⊔ J_2`, and each abelianization `H^ab` of an open subgroup
carries the P-topology, the topology dual to the higher topology of the field. Abrashkin's
**analogue of the Grothendieck conjecture** says that these two structures determine `K` up to
its radical closure along the constants. Every automorphism of `Γ_K` that preserves the
filtration and is P-continuous on the abelianizations is conjugation by a unique sequentially
P-continuous automorphism of the completed algebraic closure that preserves `K_c` and the
completion `R_c(K)` of `K` composed with the radical closure of `K_c`; and for two such fields,
every isomorphism `Γ_K ≅ Γ_{K'}` with these properties is conjugation by a unique isomorphism
carrying `K_c` to `K'_c` and `R_c(K)` to `R_c(K')` [Abrashkin 2003; Abrashkin 2007, Thm. 5].

The proof follows the one-dimensional proof: the image of the filtration in the class-two quotient
`Γ_K(p)/C₃(Γ_K(p))` is described explicitly [Abrashkin 2004, Thm. 5.1], and a filtered,
P-continuous automorphism of that quotient is shown to be analytic. The roadmap then builds
Abrashkin's **higher field-of-norms functor**: towers `𝒦 = (K_n)` of `N`-dimensional local fields
of characteristic `0` with controlled ramification give `N`-dimensional local fields `K` of
characteristic `p` inside Fontaine's field `R_0(N)`, with `Γ_𝒦̂ ≅ Γ_K` compatibly with the
filtrations [Abrashkin 2007, Thms. 2–3], and with the Kummer and Witt–Artin–Schreier P-topologies
[Abrashkin 2007, Thm. 4]. The headline theorem in characteristic `0` follows: for `N = 2` and
`p ≥ 3`, every filtered isomorphism `Γ_K ≅ Γ_{K'}` of two-dimensional local fields of
characteristic `0` that is P-continuous on the abelianizations of finite extensions containing
`ζ_{p^M}` is induced by a unique field isomorphism carrying `K` to `K'` [Abrashkin 2007, Thm. 6].

HigherLocalFieldRamification supplies the F-structures, the filtration, the P-topology and the
co-analogue of Epp's theorem. LocalAnabelianGeometryPartII supplies the one-dimensional theorem
of Abrashkin and Mochizuki, which is used on the first residue fields and on the constants, and the
class-two Lie theory. FieldOfNorms is the case `N = 1` of the higher field of norms, and
PerfectoidSpaces supplies Fontaine's map `θ`, through which an automorphism of `R_0(N)` that fixes
the Fontaine elements comes from an automorphism of `C(N)_p`.

Layer 0 sets up Witt–Artin–Schreier coordinates on a two-dimensional field. Layer 1 is the
ramification filtration modulo third commutators. Layer 2 is the action of analytic automorphisms
on `Γ_K^ab ⊗ 𝔽_p`, Layer 3 the constraints that the filtration puts on automorphisms of the
class-two Lie algebra, and Layer 4 the automorphism theorem and its isomorphism form. Layers 5–8
are the higher field of norms in every dimension. Layer 9 reads Layer 4 inside `R_0(2)` and proves
the theorem in characteristic `0`.

## Conventions

- **Home.** The suggested home is `TauCeti/NumberTheory/HigherLocalField/Anabelian/`, with Layers
  5–8 in `TauCeti/NumberTheory/HigherLocalField/FieldOfNorms/`.
- **The prime.** `p ≥ 3` throughout. The class-two group law of LocalAnabelianGeometryPartII §0.3
  needs `½ ∈ ℤ_p`.
- **Fields and numbering.** As in HigherLocalFieldRamification: `N`-dimensional local fields, the
  numbering of local parameters with `t_1` the first uniformizer, vector valuations in `ℚ^r` with
  the lexicographic order and the first coordinate dominant, F-structures, the index set
  `J(N) = J_1 ⊔ ⋯ ⊔ J_N`, the filtration `Γ_K^{(j)}`, and the P-topology on `Γ_E^ab(p)/p^M`.
- **Valuation rings.** As in HigherLocalFieldRamification, `O_K` is the rank-`N` valuation ring
  `{o : v_K(o) ≥ 0̄_N}` and `O_K^{(1)} ⊋ O_K` (for `N ≥ 2`) that of the first valuation. In
  Layers 5–9, `O_{C(N)_p} = {o ∈ C(N)_p : v_K(o) ≥ 0̄_N}` for the extension of the canonical
  valuation of any `K ∈ LF_0(N)`, the rank-`N` ring of [Abrashkin 2007, §5.1, p. 702], with
  maximal ideal `𝔪_{C(N)_p}`, and `O^{(1)}_{C(N)_p} = {o : v^1_K(o) ≥ 0}`. `R(N)` (6.1) is built
  from `O_{C(N)_p}`; the tilt `lim O^{(1)}_{C(N)_p}/p` of the first valuation ring is the
  valuation ring of the first valuation of `R_0(N)`, and contains `R(N)` strictly for `N ≥ 2`.
- **Coordinates for `N = 2` in characteristic `p`.** Layers 0–4 follow [Abrashkin 2003]: `t₀` is
  HigherLocalFieldRamification's `t_1` and `τ₀` its `t_2`, `K = k((τ₀))((t₀))`, `K_c = k((t₀))`,
  `k ≅ 𝔽_{p^{N₀}}`, `v_K(t₀) = (1, 0)`, `v_K(τ₀) = (0, 1)`. This is the standard F-structure.
  `K^{(1)} = k((τ₀))` is the first residue field. `σ` is the absolute Frobenius, on `k`, on Witt
  vectors and on coefficients.
- **Galois groups.** `Γ = Γ_K = Gal(K^sep/K)`, `Γ^ab_M = Γ^ab/p^MΓ^ab`, the maximal abelian
  quotient of period `p^M`. `C_s(G)` is the closed subgroup of commutators of order `≥ s`, so
  `C₂(G)` is the closed commutator subgroup.
- **Conjugation.** For a field isomorphism `f`, `f^*(τ) = f ∘ τ ∘ f⁻¹`, as in
  HigherLocalFieldRamification. [Abrashkin 2003] and [Abrashkin 2007, §9] write `ψ^*` for the same
  map or its inverse; every statement here is symmetric under the swap.
- **Lie algebras.** For a Lie `ℤ/p^M`-algebra `L` of class two, `G(L)` is `L` with the product
  `x ∘ y = x + y + ½[x, y]` (LocalAnabelianGeometryPartII §0.3). For a `ℤ_p`-module `A`,
  `A_k = A ⊗ W(k)` and `A ⊗̂ B` is the completed tensor product for the P-topology
  [Abrashkin 2003, §1.4].
- **Index sets** [Abrashkin 2003, §§1.2, 1.4]:
  - `A2 = {(i, j) ∈ ℤ² : (i, j) > (0, 0), j ≠ 0, gcd(i, j, p) = 1}`, `A1 = {(i, 0) : i ∈ ℕ, p ∤ i}`,
    `A = A2 ∪ A1`, `A0 = A ∪ {(0, 0)}`;
  - `J2 = {j ∈ ℚ² : j ≥ (0, 0)}` and
    `B2 = {(a, b) ∈ J2 : b ∈ ℤ, p ∤ b, a ∈ ℤ[1/p]}`, which is
    `{(0, b) : b ∈ ℕ, p ∤ b} ∪ {(a, b) : a ∈ ℤ[1/p]_{>0}, b ∈ ℤ, p ∤ b}`;
    `B1 = {(a, 0) : a ∈ ℕ, p ∤ a}`, `B = B2 ∪ B1`, `B0 = B ∪ {(0, 0)}`;
  - `s(a) = max{−v_p(a), 0}` for `a ≠ 0`, `s(0) = 0`, and `s(j) = s(a)` for `j = (a, b)`.

  `Suggested.lean` states `A2`, `B2` and `s` as `indexA2`, `indexB2` and `sExp`.

## Layer 0: Witt–Artin–Schreier coordinates for `N = 2`

### 0.1 Liftings

[Abrashkin 2003, §1.1]. Every `a ∈ K` is a double series `Σ_{i,j} α_{ij}τ₀^j t₀^i`, `α_{ij} ∈ k`,
convergent in the P-topology (HigherLocalClassFieldTheoryFesenko §1.1). Let `t, τ ∈ W_M(K)` be the
Teichmüller representatives of `t₀`, `τ₀`. The targets:
- for `E ⊆ K^sep` over `K`, `O_M(E) = W_M(σ^{M−1}E)[t, τ] ⊆ W_M(E)` is a flat `ℤ/p^M`-algebra with
  `O_M(E)/p = E`, stable under `σ` and under `Γ`;
- `O_M(K)` is the ring of double Laurent series `Σ_i b_i t^i`, `b_i = Σ_j w_{ij}τ^j`,
  `w_{ij} ∈ W_M(k)`, with the P-topology whose basic open submodules `B(ω)` bound the exponents
  from below as in [Abrashkin 2003, §1.1];
- `O_M(K^sep) = colim_E O_M(E)`, `O_M(K^sep)^Γ = O_M(K)`, `O_M(K^sep)^{σ = id} = ℤ/p^M`, and
  `σ − id` is surjective on `O_M(K^sep)`: Artin–Schreier for `M = 1` and induction on `M`.

This is the two-dimensional form of LocalAnabelianGeometryPartII §1.2, with the `p`-basis
`{t₀, τ₀}` in place of `{t}`.

*Needs:* HigherLocalClassFieldTheoryFesenko §1.1; HigherLocalClassFieldTheoryFoundations
§§0.3–0.4; Mathlib `TruncatedWittVector`, `WittVector.frobenius`.

### 0.2 The basis of `O_M(K)/(σ − id)` and its dual

[Abrashkin 2003, §§1.2–1.3]. Let `Ω` be the set of finite families `ω = {J_i(ω)}_{0 ≤ i ≤ I(ω)}`
of integers, `A0(ω) = {(i, j) ∈ A0 : i ≤ I(ω), j ≤ J_i(ω)}` and `A(ω) = A0(ω) \ {(0, 0)}`. Fix a
`ℤ_p`-basis `α_1, …, α_{N₀}` of `W(k)` and `α₀ ∈ W(k)` of trace `1` over `ℤ_p`. The targets:
- `U_M(ω)`, the `W_M(k)`-submodule of `O_M(K)/(σ − id)O_M(K)` P-topologically generated by the
  classes of `τ^{−j}t^{−i}`, `(i, j) ∈ A0(ω)`;
- **Prop. 1.1**: the `U_M(ω)`, `ω ∈ Ω`, are a fundamental system of sequentially P-compact
  submodules: every sequentially compact submodule is a closed submodule of some `U_M(ω)`. Their
  annihilators `U_M(ω)^D` under the Witt pairing are a basis of open submodules of `Γ^ab_M`, and
  `Γ^ab_M = lim_ω Γ^ab_M(ω)` with `Γ^ab_M(ω) = Hom(U_M(ω), ℤ/p^M)`;
- the inclusion `O_M(K) ⊂ W_M(K)` induces a P-homeomorphism
  `O_M(K)/(σ − id)O_M(K) ≅ W_M(K)/(σ − id)W_M(K)`: the case `N = 2` of
  [Abrashkin 2007, Prop. 8.2], proved there from `σ^{M−1}W_M(K) ⊂ O_M(K)`. So the P-topology here
  is that of HigherLocalFieldRamification §0.2;
- `S_M = {α_rτ^{−j}t^{−i} : (i, j) ∈ A, 1 ≤ r ≤ N₀} ∪ {α₀}` is a P-topological basis of
  `O_M(K)/(σ − id)O_M(K)`, and `S_M(ω)` one of `U_M(ω)`;
- the dual system `G_M = {D^{(r)}_{(i,j)}} ∪ {D_{(0,0)}}` of `Γ^ab_M`, the modules `M^f_M(ω)` of
  finite and `M^{pf}_M(ω)` of formal `ℤ/p^M`-combinations, with
  `M^f_M(ω) ⊂ Γ^ab_M(ω) ⊂ M^{pf}_M(ω)` (1.2), `Γ^ab_M(ω)` the profinite completion of
  `M^f_M(ω)`, and the projective systems in `ω`;
- **Prop. 1.2**: a P-continuous endomorphism `F` of `Γ^ab_M` is determined by its values on `G_M`,
  and for all `A₁, B₁` there are `A, B` such that the coefficient of `D^{(r₁)}_{(i₁,j₁)}` in
  `F(D^{(r)}_{(i,j)})` vanishes when `i₁ ≤ A₁`, `j₁ ≤ B₁` and `i > A` or `j > B`.

*Needs:* §0.1; HigherLocalFieldRamification §0.2; FunctionFieldArithmetic §3.1.

**Checks.**

- `(p, p) ∉ A2`, since `gcd(p, p, p) = p`: the class of `τ^{−p}t^{−p} = σ(τ^{−1}t^{−1})` modulo
  `σ − id` is that of `τ^{−1}t^{−1}`, so a basis indexed by all of `ℤ²` would repeat it.
- `(0, j) ∈ A2` for `j ≥ 1`, `p ∤ j`, and `(0, −1) ∉ A2`. For `M = 1` the class of `τ₀` is
  zero: `τ₀ = x^p − x` with `x = −Σ_{n ≥ 0} τ₀^{p^n} ∈ k[[τ₀]] ⊂ K`. A basis indexed by all
  `(0, j)`, `j ≠ 0`, would contain it.

### 0.3 The generators `D_{jn}` and the element `e_M`

[Abrashkin 2003, §§1.4–1.5]. The targets:
- **the reindexing** `f2 : B2 → A2`, `(a, b) ↦ (ap^{s(a)}, bp^{s(a)})` (`reindexB2`), is a
  bijection (`bijOn_reindexB2`); with the identities `f1 : B1 → A1` and `f0` on `{(0, 0)}` it
  gives `f : B0 ≅ A0`, and `B0(ω) = f⁻¹(A0(ω))`, `B(ω) = f⁻¹(A(ω))`;
- the generators `D_{(a,b),n} = Σ_r σ^{n−s}(α_r)D^{(r)}_{f(a,b)}`, `s = s(a)`, and
  `D_{(0,0),n} = σ^n(α₀)D_{(0,0)}`, for `n ∈ ℤ/N₀`, which identify `Γ^ab_M ⊗ W_M(k)` with the
  profinite completion of the free `W_M(k)`-module on `{D_{jn} : j ∈ B0, n ∈ ℤ/N₀}`; `D_{jn}` for
  `n ∈ ℤ` means `D_{j, n mod N₀}`;
- **the element** `e_M = lim_ω e_M(ω) ∈ Γ^ab_M ⊗̂ O_M(K)`, `e_M(ω) = Σ α_rτ^{−j}t^{−i}D^{(r)}_{(i,j)} +
  α₀D_{(0,0)}`, which converges in the P-topology [Abrashkin 2004, §§1.4–1.5], and its form
  `e_M(ω) = Σ_{j=(a,b) ∈ B0(ω), s = s(j)} τ^{−bp^s}t^{−ap^s}D_{js}` (1.5), where `j = (0, 0)`
  gives the term `D_{(0,0),0} = α₀D_{(0,0)}`. Its class modulo
  `σ − id` is the identity of `O_M(K)/(σ − id)` under
  `Γ^ab_M ⊗̂ O_M(K)/(σ − id) = End_{P-top}(O_M(K)/(σ − id))`, so it does not depend on the choices.
  If `(id ⊗ σ)f_M − f_M = e_M` with `f_M ∈ Γ^ab_M ⊗ O_M(K^sep)`, then
  `(τ ⊗ id)f_M − f_M` is the image of `τ` in `Γ^ab_M`;
- **Prop. 1.3** (unramified base change): for `k̃ ⊃ k` of degree `Ñ₀/N₀` and `K̃ = k̃((τ₀))((t₀))`,
  the map `Γ^ab_{K̃,M} ⊗ W_M(k̃) → Γ^ab_M ⊗ W_M(k̃)` sends `D̃_{jn} ↦ D_{j, n mod N₀}`.

*Needs:* §0.2.

**Checks.**

- `j = (1/p, 1) ∈ B2` has `s = 1` and `f2(j) = (1, p) ∈ A2`, while `(1, 1) ∈ B2` has `s = 0` and
  `f2 = id` on it. The term of `e_M` at `(1/p, 1)` is `τ^{−p}t^{−1}D_{(1/p,1),1}`: the exponent of
  `t` must be an integer, so the index `a` is scaled by `p^s` and the Frobenius twist moves to
  `n = s`.

### 0.4 Coefficients of P-continuous automorphisms

[Abrashkin 2003, §1.6]. For a P-continuous automorphism `F` of `Γ^ab_M`, write
`F_k(D_{j0}) = Σ_{j', n} α_{jj'n}D_{j'n}`, so `F_k(D_{jm}) = Σ σ^m(α_{jj'n})D_{j', n+m}`. The
targets:
- these relations determine `F` (Prop. 1.2);
- **Prop. 1.4**: for `j₁ ∈ B0` there are `A(j₁) ∈ ℕ`, `B(j₁) ∈ ℤ` such that `α_{jj₁n} ≠ 0` implies
  `ap^{s(a)} ≤ A(j₁)` and `bp^{s(a)} ≤ B(j₁)`, `j = (a, b)`;
- **the Corollary**: for `j₁ ∈ B2` and `ε > 0` there are `B(j₁, ε)` and a finite
  `A(j₁, ε) ⊂ ℤ[1/p]_{>0}` such that `α_{jj₁n} ≢ 0 mod p` with `a > ε` implies `a ∈ A(j₁, ε)` and
  `b ≤ B(j₁, ε)`.

*Needs:* §0.3.

## Layer 1: the ramification filtration modulo `C₃`

### 1.1 Nilpotent Artin–Schreier theory in class two

[Abrashkin 2003, §§3.1–3.2; Abrashkin 2004, §1.5]. Let `𝓛_M` be the free pro-finite Lie
`ℤ/p^M`-algebra on the P-topological module `Γ^ab_M`, taken modulo `C₃`, with its finite and
formal variants `𝓛^f_M`, `𝓛^{pf}_M`. The targets:
- a solution `f_M ∈ G(𝓛_M ⊗̂ O_M(K^sep))` of `(id ⊗ σ)f_M = f_M ∘ e_M`, that is
  `(−f_M) ∘ (id ⊗ σ)f_M = e_M`, by induction along `C₂` using the surjectivity of `σ − id`
  (§0.1). This is the equation of [Abrashkin 2004, §1.5 (a)] and of LocalAnabelianGeometryPartII
  §7.2;
- `ψ_M : τ ↦ ((τ⁻¹ ⊗ id)f_M) ∘ (−f_M)` is an isomorphism `Γ/Γ^{p^M}C₃(Γ) ≅ G(𝓛_M)`, compatible
  in `M`. The steps are those of LocalAnabelianGeometryPartII §7.2: the values of `ψ_M` are
  `σ`-invariant, since `e_M ∈ 𝓛_M ⊗̂ O_M(K)` is fixed by `Γ`, so they lie in `𝓛_M` and are fixed
  by `Γ`, and `ψ_M(τ₁τ₂) = ψ_M(τ₁) ∘ ψ_M(τ₂)`; it is onto because `G(𝓛_M)` is pro-`p` and
  `ψ_M^ab` is, up to sign, the Witt–Artin–Schreier isomorphism of §0.3; it is injective because
  `Γ_K(p)` is free pro-`p` (LocalAnabelianGeometryPartII §1.1) and both sides have
  `C₂/C₃ ≅ ∧̂²` of the abelianization. [Abrashkin 2004, §1.5 (b)] uses `τ ↦ ((τ ⊗ id)f_M) ∘ (−f_M)`,
  which is `τ ↦ ψ_M(τ⁻¹)`; both send a closed subgroup to the same subset, so the ideals below
  are the same for either. [Abrashkin 2003, §3.1] writes the equation as
  `(id ⊗ σ)f_M ∘ (−f_M) = e_M` with the map `τ ↦ ((τ ⊗ id)f_M) ∘ (−f_M)`; with that equation
  `σ(ψ(τ)) = e_M ∘ ψ(τ) ∘ (−e_M)`, which differs from `ψ(τ)` by `[e_M, ψ(τ)] ≠ 0` in class two,
  so the pair here is that of [Abrashkin 2004], whose Theorem 5.1 (1.2) is stated for it;
- the filtration `Γ^{(j)}`, `j ∈ J(2)`, gives closed ideals `𝓛_M^{(j)}` with
  `ψ_M(image of Γ^{(j)}) = G(𝓛_M^{(j)})`.

*Needs:* §§0.1, 0.3; LocalAnabelianGeometryPartII §§0.3, 1.1, 7.2; HigherLocalFieldRamification §2.3.

### 1.2 The elements `F_γ` and the theorem of [Abrashkin 2004]

[Abrashkin 2003, §3.2; Abrashkin 2004, §§3–5]. With `η(m₁, m₂) = 1, ½, 0` according as
`m₁ > m₂`, `m₁ = m₂`, `m₁ < m₂`, define `F_γ ∈ 𝓛^{pf}_{M,k}` for `γ = (γ₁, γ₂) ∈ J2`:
- if `γ₂ ∉ ℤ` or `γ₂ = 0`,
  `F_γ = −Σ η(n₁ − s₁, n₂ − s₂)p^{n₁}b₁[D_{j₁n₁}, D_{j₂n₂}]`, over `n₁ ≥ 0`, `n₂ ∈ ℤ`,
  `j₁ = (a₁, b₁)`, `j₂ = (a₂, b₂) ∈ B` with `p^{n₁}a₁ + p^{n₂}a₂ = γ₁`,
  `p^{n₁}b₁ + p^{n₂}b₂ = γ₂`, `s_i = s(a_i)`;
- if `γ₂ = bp^m ∈ ℤ \ {0}`, `p ∤ b`, `F_γ = bp^mD_{(a,b),m} − (the same sum)`, `a = γ₁p^{−m}`.

In these formulas `D_{jn} = 0` for `j ∉ B` [Abrashkin 2004, §4.2, p. 316] (the generator
`D_{(0,0),n}` of 0.3 does not occur in them); so the leading term
`bp^mD_{(a,b),m}` is `0` when `(a, b) ∉ B2`, for instance for `p = 5`, `γ = (1/3, 1)`.

The targets:
- `F_γ ∈ 𝓛^f_{M,k}` [Abrashkin 2004, §4.2];
- the ideal `𝓛^f_M(γ⁰)`, the smallest closed ideal with `𝓛^f_M(γ⁰) ⊗ W_M(k)` containing every
  `F_γ`, `γ ≥ γ⁰`, and its closures `𝓛_M(γ⁰)`, `𝓛^{pf}_M(γ⁰)`;
- **Theorem** [Abrashkin 2004, Thm. 5.1]: for every `γ⁰ ∈ J2`, `𝓛_M(γ⁰) = 𝓛_M^{(γ⁰)}`. Its
  proof in [Abrashkin 2004] has the following parts, each a target: §3, Artin–Schreier extensions,
  the fields `K(N^*, j^*)` and Prop. 3.2, the comparison of liftings (§3.3), the criterion
  (Prop. 3.3, Cor. 3.4) and its first applications (Props. 3.5–3.6); §4, the special generators,
  the elements `F_γ`, the ideals `𝓛(j)` (Props. 4.1–4.6, Prop. 4.2 being the statement on the
  commutators `p^s[Δ_{j₁n₁}, Δ_{j₂n₂}]` with `p^sa₁ = a⁰` used in §1.4); §5, the cases
  `j ∈ J_1` and `j = (0, v)` (§5.1), the abelian case (§5.2), and the general case through
  Lemmas 5.2–5.8 and Props. 5.9–5.10 (§§5.3–5.6).

For `j ∈ J_1` the image of `Γ^{(j)}` comes from `Γ_{K_c}` (HigherLocalFieldRamification §2.4,
constants), and [Abrashkin 2004, §5.1] describes it by the one-dimensional theorem for `K_c`
(LocalAnabelianGeometryPartII §7.3).

*Needs:* §1.1; LocalAnabelianGeometryPartII §7.3; HigherLocalFieldRamification §§2.3–2.4.

**Checks.**

- Modulo `C₂`, `F_γ` is `bp^mD_{(a,b),m}` or `0`, so for `γ⁰ ∈ J2` the ideal `𝓛^{(γ⁰)}_M mod C₂`
  is generated by the `p^mD_{jn}` with `j ∈ B2`, `p^mj ≥ γ⁰`, `n ∈ ℤ/N₀`. No `D_{(a,0),n}`,
  `(a, 0) ∈ B1`, occurs. This agrees with HigherLocalFieldRamification §2.4: `Γ^{(γ⁰)}` lies in
  `Γ^{(0̄_2)}`, which acts trivially on the Artin–Schreier extensions defined by the `t₀^{−a} ∈ K_c`.
- `p = 2` is excluded: `η` takes the value `½`.

### 1.3 The generators `Δ_{jn}`

[Abrashkin 2003, §3.3]. The targets:
- for `j = (a, b) ∈ B2` and `n ∈ ℤ`, `Δ_{jn} = b⁻¹σ^nF_j`, which is `D_{jn}` minus `b⁻¹` times the
  commutator sum of `F_j` shifted by `n`; `Δ_{jn} = D_{jn}` for `j ∈ B \ B2`; they generate
  `𝓛_{M,k}`, and `Δ_{j,n+N₀} = Δ_{jn}`;
- the formulas for `F_γ` in the `Δ_{jn}`: for `b(γ) ∉ ℤ` or `b(γ) = 0`,
  `F_γ = −Σ_{n₁ ≥ 0, p^{n₁}j₁ + p^{n₂}j₂ = γ} η(n₁ − s₁, n₂ − s₂)p^{n₁}b₁[Δ_{j₁n₁}, Δ_{j₂n₂}]`; for
  `b(γ) ∈ ℤ \ {0}`, `γ = p^mγ'` with `γ' ∈ B2` (otherwise the leading term is `0`, as in 1.2) and
  `F_γ = b(γ')p^mΔ_{γ'm} − Σ_{0 ≤ n < m, p^nj₁ + p^nj₂ = γ} η(n − s₁, n − s₂)p^nb₁[Δ_{j₁n}, Δ_{j₂n}]`.
  Only `Δ_{jn}` with `j ∈ B2` occur.

*Needs:* §1.2.

### 1.4 Trivial and admissible submodules

[Abrashkin 2003, §§3.4–3.5]. Fix `γ⁰ = (a⁰, b⁰) ∈ J2`, `a⁰ > 0`. The targets:
- `𝓛^f_{M,k}(γ⁰)_triv`, generated by (a1) `p^s[Δ_{j₁n₁}, Δ_{j₂n₂}]` with
  `max{p^sj₁, p^sj₂} ≥ γ⁰`; (a2) the same with `p^sa₁ = a⁰`, `a₂ > 0`; (a3) `p^sΔ_{jn}` with
  `p^sj ≥ 2γ⁰`. It equals `𝓛^f(2γ⁰) + [𝓛^f(γ⁰), 𝓛^f] + [𝓛^f(a⁰, −), 𝓛^f(+)]` (3.1), so it is
  defined by the filtration and lies in `𝓛^f(γ⁰)` (for (a2), [Abrashkin 2004, Prop. 4.2]);
- `𝓛^f_{M,k}(γ⁰)_adm`, the smallest `σ`-invariant submodule containing (b1) `p^sΔ_{js}`,
  `p^sj ≥ γ⁰`; (b2) `p^{n₁}[Δ_{j₁n₁}, Δ_{j₂n₂}]`, `n₁ ≥ 0 > n₂`, `p^{n₁}j₁ + p^{n₂}j₂ ≥ γ⁰`;
  (b3) `p^n[Δ_{j₁0}, Δ_{j₂0}]`, `p^n(j₁ + j₂) ≥ γ⁰`, `b₁ + b₂ ≡ 0 mod p`;
- **Prop. 3.1**: `adm ⊃ 𝓛^f(γ⁰) ⊃ triv ⊃ p·adm`. So `adm/triv` is a `k`-vector space; the
  elements (c1), (c2) of [Abrashkin 2003, §3.4] are a topological generating set, and by the Remark
  of §3.4 they are, up to sign, a topological `k`-basis;
- **Prop. 3.2**: `F_γ ≡ F_γ^{(γ⁰)} mod triv` for `γ ≥ γ⁰`, with `F_γ^{(γ⁰)}` given by (d1) and
  (d2) in the generators (c1), (c2), and the image of `𝓛^f(γ⁰)` in `adm/triv` is the smallest
  `σ`-invariant closed `k`-submodule containing the `F_γ mod triv`;
- **Prop. 3.3** (§3.5): for a pair `{Δ_{i₁m₁}, Δ_{i₂m₂}}`, `a₁ > 0`, `a₂ ≥ 0`, the conditions
  `e(γ⁰)₁` and `e(γ⁰)₂` under which the commutator occurs in some `F_γ^{(γ⁰)}`, and the coefficient
  it occurs with.

*Needs:* §1.3.

## Layer 2: analytic automorphisms

### 2.1 The radical closure along the constants

[Abrashkin 2003, §2.1]. For `K` with F-structure `K_c`, let `R(K_c)` be the `t₀`-adic completion
of the maximal purely inseparable extension of `K_c`, `R_c(K)` the `t₀`-adic completion of
`K·R(K_c)`, and `R_c(K)^alg` that of `K̄`, which contains `R(K_c)`. The targets:
- the elements of `R(K_c)` and of `R_c(K)` as series `Σ α_{ij}τ₀^jt₀^{a_i}`, `a_i ∈ ℤ[1/p]`
  increasing to `∞`; the P-topology and the valuation `v_K` extend to `R_c(K)`, and `R(K_c)` is its
  field of one-dimensional constants;
- **Γ of the radical closure**: restriction identifies `Aut(R_c(K)^alg/R_c(K))` with `Γ_K`, and
  `Γ^ab_M` with the Galois group of the maximal abelian extension of `R_c(K)` of period `p^M`. The
  route is that of [Abrashkin 2003, §2.1], citing [Jacobson, *Basic Algebra II*, §8.7] and Krasner's
  lemma: a purely inseparable extension does not change the separable closure, and completion does
  not change the absolute Galois group of a field henselian for its first valuation;
- `Aut_FP(R_c(K))`, the group of automorphisms that are P-continuous, preserve `R(K_c)` and
  preserve `v_K`; each is given by the data (a) `ψ|_k = σ^n`; (b)
  `ψ(t₀) = γ₀t₀ + Σ_{i ≥ 1} γ_it₀^{b_i}`, `γ₀ ≠ 0`, `b_i ∈ ℤ[1/p]` increasing, `b₁ > 1`; (c)
  `ψ(τ₀) = γ'₀τ₀ + ρ(τ₀) + Σ_{i ≥ 1, j} γ_{ij}τ₀^jt₀^{c_i}`, `γ'₀ ≠ 0`, `ρ ∈ τ₀²k[[τ₀]]`,
  `c_i ∈ ℤ[1/p]_{>0}` increasing to `∞`, `γ_{ij} = 0` for `j` below a bound depending on `i`
  [Abrashkin 2003, §2.1]. `ψ(K_c) = K_c` if and only if all `b_i ∈ ℤ`, and `ψ` is the identity on
  the first residue field if and only if `γ'₀ = 1`, `ρ = 0` and `n = 0`;
- `Iso_P(K_c, K, K̄)`, the group of P-continuous automorphisms `ψ` of `R_c(K)^alg` with
  `ψ(R_c(K)) = R_c(K)` and `ψ(K_c) = K_c`; restriction maps it to `Aut_FP(R_c(K))`, and
  `Co : ψ ↦ ψ^*` maps it to the automorphisms of `Γ_K`.

*Needs:* §0.1; HigherLocalFieldRamification §§2.1–2.2; HigherLocalClassFieldTheoryFesenko §1.1;
Mathlib `IsPurelyInseparable`, `Valued`.

**Checks.**

- `ψ` with `ψ|_k = id`, `ψ(t₀) = t₀ + t₀^{1+1/p}`, `ψ(τ₀) = τ₀` lies in `Aut_FP(R_c(K))` but not in
  the image of `Iso_P(K_c, K, K̄)`, since `b₁ = 1 + 1/p ∉ ℤ`. The `ψ` with `ψ|_k = id`, `ψ(t₀) = t₀`,
  `ψ(τ₀) = τ₀ + t₀` lies in `Aut¹_FP(R_c(K))` (2.4) and is not the identity.

### 2.2 The action on `Γ^ab_1 ⊗ k`

[Abrashkin 2003, §2.1]. For `ψ ∈ Aut_FP(R_c(K))` with `ψ|_k = σ^{−n₀}`, `0 ≤ n₀ < N₀`. The targets:
- **the Lemma**: `Σ_j ψ⁻¹(τ₀^{−b}t₀^{−a})D_{jn₀} ≡ Σ_j τ₀^{−b}t₀^{−a}ψ^*(D_{j0})` modulo
  `Γ^ab_1 ⊗ (σ − id)R_c(K)`, the analogue of LocalAnabelianGeometryPartII §7.1, Prop. 1 and its
  Corollary, from `R_c(e₁) = Σ τ₀^{−b}t₀^{−a}D_{(a,b),0}`, which is `σ`-equivalent to `e₁`;
- the coefficients `β_{jj'n}(ψ) ∈ k` of `ψ⁻¹(t₀^{−a}τ₀^{−b}) ≡ Σ β_{jj'n}(ψ)(t₀^{−a'}τ₀^{−b'})^{p^n}`
  modulo the `t₀`-adic valuation ring, and the **Remark**: `β_{jj'n} = 0` if `p^nj' > j`, and for
  `j' ∈ B2` also if `j ∉ B2` or `n < 0`;
- the coefficients `α_{j'jm}(ψ)` of `ψ^*(D_{j'0}) = Σ α_{j'jm}(ψ)D_{jm}`, and **Prop. 2.1**: for
  `j, j' ∈ B2`, `p^{N₀}j' > j`, `0 ≤ n < N₀`, `σ^{−n}β_{jj'n}(ψ) = α_{j'jm}(ψ)` with
  `m = n₀ − n mod N₀`; and its **Corollary**: `α_{jjm}(ψ) ≠ 0` implies `m ≡ n₀ mod N₀`.

*Needs:* §§0.3, 2.1.

### 2.3 Injectivity on `Γ^ab_1`

[Abrashkin 2003, §2.1, Prop. 2.2]. **Prop. 2.2**: if `ψ ∈ Aut_FP(R_c(K))` and `ψ^* = id` on
`Γ^ab_1`, then `ψ = id`. The route is the source's: Prop. 2.1 gives `n₀ = 0`, the vanishing of
`β_{jj'0}` for `p^{N₀}j' > j > j'` (2.1), then `ψ(t₀^{−a}τ₀^{−b}) ≡ t₀^{−a}τ₀^{−b}` to high order for
all `(a, b) ∈ B2`, and so `ψ(t₀) = t₀`, `ψ(τ₀) = τ₀`.

*Needs:* §2.2.

### 2.4 The invariants `inv₀` and `inv₁`

[Abrashkin 2003, §2.2]. The targets:
- the set `M` of pairs `(j', j)` in `B2` defined by the conditions 1)–6) of [Abrashkin 2003, §2.2]
  (for instance 1): `(1, 1) < j' < j = (p, 1)`; 4): `(p^{n−1}, 1) < j' ≤ (p^n − p^{n−1} + p^{n−2}, 1)`
  and `j = (p^n, 1)`, `n ≥ 2`), its description through `δ = j − j'` by ranges
  `(p^{n−1} − p^{n−2}, 0) ≤ δ < (p^n − p^{n−1}, 0)`, and `M₁ = {(j', j) ∈ M : δ₁ > 0}`;
- the subgroups `Aut⁰_FP(R_c(K))` (trivial on `k`) and `Aut¹_FP(R_c(K))` (trivial on the first
  residue field), and the maps `inv₀(ϕ) = (α_{(0,1),(0,1),0}(ϕ), α_{(1,1),(1,1),0}(ϕ),
  (α_{j'j0}(ϕ))_{(j',j) ∈ M})` and `inv₁(ϕ) = (α_{(1,1),(1,1),0}(ϕ), (α_{j'j0}(ϕ))_{(j',j) ∈ M₁})`;
- **Prop. 2.3**: `inv₀` and `inv₁` are injective;
- **Prop. 2.4**: `Im(inv₀) = k^* × k^* × ∏'_{M} k` and `Im(inv₁) = k^* × ∏'_{M₁} k`, where `∏'` is
  the subset of families satisfying the finiteness condition of [Abrashkin 2003, §2.2].

*Needs:* §§2.2–2.3.

### 2.5 The centralizer of `Γ_{K_c}`

[Abrashkin 2003, §2.3]. Let `Aut(R(K_c), R(K_c)^alg)` be the group of continuous automorphisms of
`R(K_c)^alg` restricting to valuation-preserving continuous automorphisms of `R(K_c)`. The targets:
- the exact sequence `1 → Γ_{K_c} → Aut(R(K_c), R(K_c)^alg) → Aut(R(K_c)) → 1`;
- **Prop. 2.5**: the centralizer of `Γ_{K_c}` in `Aut(R(K_c), R(K_c)^alg)` is trivial. The route
  is the source's, through the relation (2.4) over an unramified extension of `K_c` of degree
  chosen as there.

*Needs:* §2.1; LocalAnabelianGeometryPartII §§1.3, 7.1.

## Layer 3: automorphisms compatible with the filtration

Let `𝓛 = lim_M 𝓛_M` and `F` an automorphism of `𝓛` with `F(𝓛(γ)) = 𝓛(γ)` for all `γ ∈ J(2)`
whose abelianization `F^ab` is P-continuous. Write `F^ab(Δ_{j'0}) = Σ α_{j'jn}Δ_{jn}` (4.1).
Compatibility modulo `C₂` gives only `α_{j'jn} ≢ 0 mod p ⇒ j' ≤ j` (4.2).

### 3.1 The first normalization

[Abrashkin 2003, §4.1]. The targets:
- **N1**: `α_{j'j0} ≡ δ(j', j) mod p` for `j, j' ∈ {(0, b) : p ∤ b}`. By the **Remark**, if
  `F^ab` comes from an automorphism of `Γ` that induces the identity on the Galois group of the
  first residue field, then it satisfies N1. [Abrashkin 2003, §4.1, p. 27] states the Remark as an
  equivalence without saying for which `F^ab`; the converse, that an `F^ab` satisfying N1 comes
  from such an automorphism, is not a target, and 4.3–4.4 use only the direction stated here;
- **Prop. 4.1**: under N1, (a) `α(j) = α_{jj0} mod p` depends only on `a(j)`; (b)
  `α(j₁)α(j₂) = α(j)` when `a(j) = a(j₁) + a(j₂)`; (c) `α_{jjn} = 0` for `0 > n > −N₀`, so
  `α(j) ≠ 0`.

*Needs:* Layer 1; HigherLocalFieldRamification §2.4.

### 3.2 The second normalization and the abelian estimate

[Abrashkin 2003, §§4.2–4.3]. The targets:
- **N2**: `α_{(1,1),(1,1),0} ≡ 1 mod p`, reached by composing with the automorphism induced by
  `t₀ ↦ αt₀`, `τ₀ ↦ τ₀` for suitable `α ∈ k` (**Remark**);
- **Prop. 4.2**: under N1 and N2, `α_{j'j0} ≡ δ(j', j) mod p` whenever `a(j') = a(j)`;
- **Prop. 4.3**: if `α_{j',j,−n} ≢ 0 mod p` for `0 ≤ n < N₀`, then `p^nj' ≤ j`, with the Lemma of
  §4.3 on the commutator `[Δ_{j₁0}, Δ_{j₂,−n}]` in `F(F^{(γ⁰)}_{γ⁰})`.

*Needs:* §3.1; §0.4.

### 3.3 The invariants `δ(j)` and the alternatives

[Abrashkin 2003, §4.4]. The targets:
- `α_δ(j) = α_{j−δ,j,0} mod p` (and `0` if `j − δ ∉ B2`); `δ(j)` is the least `δ > (0, 0)` with
  `α_δ(j) ≠ 0` when there is one (the least element exists by the P-continuity of `F^ab`, through
  Prop. 1.4 and its Corollary), and `δ(j) = +∞` otherwise, as for `F = id`; by Prop. 4.2,
  `pr_1δ(j) > 0` when `a(j) > 0`. `B2,int = {(a, b) ∈ B2 : a ∈ ℕ}` and
  `B2,int(j₀) = {j ∈ B2,int : j ≥ j₀}`;
- **Prop. 4.4**: for `N₀ ≥ 3`, `j⁰ = (a⁰, b⁰)` with `a⁰ ∈ ℕ`, `b⁰ ∈ pℤ`, `j⁰ ≥ j₀ + (p + 1, 1)`, and
  `δ < min{pδ₀₁, pδ₀₂, pδ₁₁, (1 − p⁻¹)j₀}`, `α_δ(j)` depends only on `j mod pℤ²` for
  `j ∈ B2,int(j₀)`, `j < j⁰`; with Lemmas 1 and 2 of §4.4;
- **Prop. 4.5**: for `j^* ∈ B2,int`, either (a) `α_δ(j) = 0` for all `(0, 0) < δ < (1 − p⁻¹)j^*` and
  `j ∈ B2,int(j^*)`, or (b) `δ_*(j^*) = min{δ(j) : j ∈ B2,int(j^*)} < (1 − p⁻¹)j^*` and
  `α_{δ_*}(j)` depends only on `j mod pℤ²`; with the Lemma of §4.4;
- `B(F)`, the set of `j ∈ B2,int` in alternative (b), and **Prop. 4.6**: `δ_*` is constant on
  `B(F)`, and `B(F) = {j ∈ B2,int : j > δ_*(F)(1 − p⁻¹)⁻¹}`.

*Needs:* §3.2.

### 3.4 The third normalization

[Abrashkin 2003, §4.5]. The targets:
- **N3**: `α_{j'j0} = 0` for `(j', j) ∈ M₁`. By the **Remark**, an `F` satisfying N1 and N2
  satisfies N3 after composition with `ϕ^*` for a unipotent `ϕ ∈ Aut¹_FP(R_c(K))`; the route is
  Prop. 2.4 (b);
- **Prop. 4.7**: under N1–N3 with `B(F) ≠ ∅`, `N₀ ≤ 2(n₀ + 1)`, `n₀ = s(δ_*(F))`; with the Lemmas
  of §4.5.

*Needs:* §§2.4, 3.3.

### 3.5 The case `B(F) = ∅`

[Abrashkin 2003, §4.6]. The targets:
- **Prop. 4.8**: if `B(F) = ∅`, then `α_{δ₀}(j₀) = 0` for all `j₀ ∈ B2` and
  `(0, 0) < δ₀ < ⅓(1 − p⁻¹)j₀`;
- **Prop. 4.9**: if `B(F) = ∅` and `ϕ, ϕ' ∈ Aut_FP(R_c(K))` satisfy `ϕ'^*F^{ab} = F^{ab}ϕ^*` on
  `Γ^ab_1`, then `ϕ' = ϕ`.

*Needs:* §§2.2, 3.4.

## Layer 4: the automorphism theorem and its isomorphism form

`K` is a two-dimensional local field of characteristic `p` with an F-structure `K_c`, not
necessarily standard.

### 4.1 Filtered, P-continuous automorphisms

[Abrashkin 2003, Introduction]. The targets:
- `Aut^rf_P(Γ_K)`, the group of automorphisms `θ` of `Γ_K` with (a) `θ(Γ_K^{(j)}) = Γ_K^{(j)}` for
  all `j ∈ J(2)`, and (b) for every finite separable `E/K` such that `E` and the field `E'` with
  `θ(Γ_E) = Γ_{E'}` have standard F-structures, and every `M ≥ 1`, the induced
  `Γ^ab_E(p)/p^M → Γ^ab_{E'}(p)/p^M` is P-continuous; equivalently `Γ^ab_E(p) → Γ^ab_{E'}(p)` is
  P-continuous for the inverse-limit topology (HigherLocalFieldRamification §0.2). This is (b)
  of [Abrashkin 2007, Thm. 5], and by Remark (1) of §9.2 there the form that the proof of
  [Abrashkin 2003] uses; it is implied by P-continuity on `H^ab` for every open `H`, the form of
  [Abrashkin 2003]. Layer 3 applies it through `F^ab` on `𝓛 = lim_M 𝓛_M`, and 4.3 through its
  case `M = 1`;
- **the image of `Co`**: for `ψ ∈ Iso_P(K_c, K, K̄)`, `ψ^* ∈ Aut^rf_P(Γ_K)`, by
  HigherLocalFieldRamification §§0.4, 2.4 (functoriality);
- **injectivity of `Co`**: let `ψ^* = id`. `ψ` preserves the separable closure of `R_c(K)` in
  `R_c(K)^alg` and commutes with `Γ_K` there, so it preserves `R_c(E)`, the fixed field of `Γ_E`
  (2.1), for every finite separable `E/K`, and the closure `R(E_c)` of the algebraic closure of
  `R(K_c)` in it. It preserves `v_E`, the unique extension of `v_K`, as every element of
  `Iso_P(K_c, K, K̄)` preserves `v_K` [Abrashkin 2003, §2.1]. So for standard `E`,
  `ψ|_{R_c(E)} ∈ Aut_FP(R_c(E))` acts trivially on `Γ^ab_{E,1}`, and Prop. 2.2 for `E` gives
  `ψ|_{R_c(E)} = id`. Such `E` are cofinal (HigherLocalFieldRamification §2.2, Prop. 3.1), so
  `ψ = id`.

*Needs:* §§2.1, 2.3; HigherLocalFieldRamification §§0.2, 0.4, 2.2–2.4.

### 4.2 Cofinal standard extensions

[Abrashkin 2003, §5.1]. For `θ ∈ Aut^rf_P(Γ_K)`, `M(θ)` is the family of finite Galois `E/K` in
`K^sep` such that `E` and the field `E'` with `θ(Γ_E) = Γ_{E'}` have standard F-structures. The
targets:
- if `E ∈ M(θ)` and `Ẽ_c ⊃ E_c` is finite Galois over `K_c`, then `EẼ_c ∈ M(θ)`;
- **Prop. 5.1**: `M(θ)` is cofinal among the finite Galois extensions of `K`. The route is the
  source's: `θ` induces `θ_c` on `Γ_{K_c}` (HigherLocalFieldRamification §2.4, constants), Prop. 3.1
  makes `EẼ_c` and `E'Ẽ'_c` standard, and a finite Galois `M_c/K_c` with `M_c ⊃ Ẽ_c` and
  `θ_c(Γ_{M_c}) ⊂ Γ_{Ẽ'_c}` gives `EM_c ∈ M(θ)` (HigherLocalFieldRamification §1.1 (c)).

*Needs:* §4.1; HigherLocalFieldRamification §§1.1, 2.2, 2.4.

### 4.3 Normalizing along the first residue field

[Abrashkin 2003, §5.2]. For `E ∈ M(θ)`, `θ` restricts to a filtered `θ_E : Γ_E ≅ Γ_{E'}`
(HigherLocalFieldRamification §2.4, restriction and group invariance) and to P-continuous
`Γ^ab_E(p)/p^M → Γ^ab_{E'}(p)/p^M` for every `M`, among them `θ_E^ab : Γ^ab_{E,1} → Γ^ab_{E',1}`.
Fix parameters with `E = k_E((τ₀))((t₀))`, `E_c = k_E((t₀))`, and the generators `D_{jn}` of
`Γ^ab_{E,1} ⊗ k_E`. `Aut¹_rf(Γ_E)` is the group of filtered automorphisms inducing the identity
on `Γ_{E^{(1)}}`. The targets:
- **Prop. 5.2**: there is a P-continuous automorphism `ψ_E` of `R_c(K)^alg` with (a)
  `ψ_E(R_c(E)) = R_c(E')`; (b) `θ_E ∘ ψ_E^* ∈ Aut¹_rf(Γ_E)`; (c) `θ_E^ab ∘ ψ_E^{*ab}` satisfies
  N1–N3. The route is the source's: `θ` induces a filtered `Γ_{E^{(1)}} ≅ Γ_{E'^{(1)}}`
  (HigherLocalFieldRamification §2.4, first residue field), which is `ψ_{11}^*` for an isomorphism
  `ψ_{11}` of algebraic closures with `ψ_{11}(E^{(1)}) = E'^{(1)}` (LocalAnabelianGeometryPartII
  §6.5); a lift `ψ_1` of `ψ_{11}` with `ψ_1(E) = E'`, `ψ_1(E_c) = E'_c` makes N1 hold; then
  `ψ_2 ∈ Iso_P(E_c, E, Ē)`, trivial on `E^{(1)}`, makes N2 and N3 hold (Remarks of §§3.2, 3.4);
  `ψ_E = ψ_1 ∘ ψ_2`;
- the automorphism `F_E` of the Lie algebra `𝓛_E` of `Γ_E(p)/C₃(Γ_E(p))` induced by
  `θ_E ∘ ψ_E^*`: it preserves the filtration, and `F_E^ab` is P-continuous and satisfies N1–N3;
- **Prop. 5.3**: `B(F_E) = ∅`. The route: otherwise pass to the unramified extension `Ẽ` with last
  residue field of degree `Ñ₀ > 2(n₀ + 1)`, `N₀ ∣ Ñ₀`; by Prop. 1.3 the coefficients of `F_Ẽ` and
  `F_E` are related by (5.1), so `F_Ẽ` satisfies N1–N3 with `δ_*(F_Ẽ) = δ_*(F_E)`, against
  Prop. 4.7.

*Needs:* §§0.3, 3.4, 3.5, 4.2; HigherLocalFieldRamification §2.4; LocalAnabelianGeometryPartII
§6.5.

### 4.4 The automorphism theorem

[Abrashkin 2003, §§5.3–5.4]. For `E ∈ M(θ)` let `ψ_{EE'} = ψ_E|_{R_c(E)}`. The targets:
- **Prop. 5.4**: `Gal(E/K) ⊂ Aut_FP(R_c(E))`, and `θ_{E/K}(g) = ψ_{EE'}^{*−1}(g)` for
  `g ∈ Gal(E/K)`, where `θ_{E/K} : Gal(E/K) ≅ Gal(E'/K)` is induced by `θ`; from Props. 4.9 and
  5.3;
- **Prop. 5.5**: for `Ẽ ⊃ E` in `M(θ)`, `ψ_{ẼẼ'}|_{R_c(E)} = ψ_{EE'}`. The route is the source's:
  Prop. 5.4 puts `θ ∘ ψ_Ẽ^*|_{Γ_E}` in `Aut¹_rf(Γ_E)` (the one-dimensional theorem on `E^{(1)}`);
  Prop. 4.8 and the restriction property with `j(Ẽ/E)` (HigherLocalFieldRamification §2.4) make
  `F_E` for `ψ_{ẼẼ'}|_{R_c(E)}` satisfy N1–N3 with `B = ∅`; and `inv₀` (Prop. 2.3) gives the
  equality;
- **Theorem** [Abrashkin 2003, Thm. of the Introduction]: `Co : Iso_P(K_c, K, K̄) → Aut^rf_P(Γ_K)`
  is a bijection. The `ψ_{EE'}`, `E ∈ M(θ)`, glue to a P-continuous automorphism `ψ` of
  `R_c(K)^alg` with `ψ(R_c(K)) = R_c(K)` and `ψ(R(K_c)) = R(K_c)`; `ψ^*|_{Γ_{K_c}}` is filtered, so
  equals `ψ_c^*` for an isomorphism `ψ_c` with `ψ_c(K_c) = K_c` (LocalAnabelianGeometryPartII §6.5),
  and Prop. 2.5 gives `ψ|_{K_c} = ψ_c`.

*Needs:* §§2.4, 2.5, 3.5, 4.1, 4.3; HigherLocalFieldRamification §2.4; LocalAnabelianGeometryPartII
§6.5.

### 4.5 The isomorphism form

[Abrashkin 2007, Thm. 5, for `N = 2`]. **Theorem.** Let `K`, `K'` be two-dimensional local fields
of characteristic `p ≥ 3` with F-structures `K_c`, `K'_c`, and `ι : Γ_K ≅ Γ_{K'}` an isomorphism
such that (a) `ι(Γ_K^{(j)}) = Γ_{K'}^{(j)}` for all `j ∈ J(2)`, and (b) for finite separable
`E/K`, `E'/K'` with `ι(Γ_E) = Γ_{E'}` and both F-structures standard, and every `M ≥ 1`, the
induced `Γ^ab_E(p)/p^M → Γ^ab_{E'}(p)/p^M` is P-continuous. Then there is a unique P-continuous
field isomorphism `μ : R_c(K)^alg → R_c(K')^alg` with `μ(K_c) = K'_c`, `μ(R_c(K)) = R_c(K')` and
`μ^* = ι`.

[Abrashkin 2007, §9.2, p. 726] says Theorem 5 was proved in [Abrashkin 2003] for `N = 2` and
that general `N` goes along the same lines; [Abrashkin 2003] treats only the case `K = K'` (4.4).
The reduction of the isomorphism form to 4.4 is supplied here, and is a target, by these steps:
1. by 4.2, with `ι` in place of `θ`, there is a finite Galois `E/K` with `E` and the field `E'`,
   `ι(Γ_E) = Γ_{E'}`, standard; `E'/K'` is Galois, and `ι` restricts to a filtered `Γ_E ≅ Γ_{E'}`
   (HigherLocalFieldRamification §2.4);
2. as in Prop. 5.2, `ι` induces a filtered `Γ_{E^{(1)}} ≅ Γ_{E'^{(1)}}`, which is `ψ_{11}^*` for an
   isomorphism with `ψ_{11}(E^{(1)}) = E'^{(1)}` (LocalAnabelianGeometryPartII §6.5). With standard
   parameters, `E = E^{(1)}((t₀))` and `E' = E'^{(1)}((t'₀))`, and `ξ(t₀) = t'₀`, `ξ|_{E^{(1)}} = ψ_{11}`
   defines a P-continuous `ξ : E ≅ E'` with `ξ(E_c) = E'_c`. Extend it to `K^sep → K'^sep` and by
   continuity to `ξ̃ : R_c(K)^alg → R_c(K')^alg`; `ξ̃` is P-continuous (HigherLocalClassFieldTheoryFesenko
   §1.1, finite extensions) and `ξ̃(R_c(E)) = R_c(E')`;
3. `h = (ξ̃^*)⁻¹ ∘ ι|_{Γ_E}` lies in `Aut^rf_P(Γ_E)`: it is filtered by step 1 and
   HigherLocalFieldRamification §2.4 (functoriality), and P-continuous on `Γ^ab_{E₁}(p)/p^M` for
   standard `E₁` and every `M` by (b) and HigherLocalFieldRamification §0.4, since `ξ̃` preserves
   standard F-structures;
4. 4.4 for `E` gives `ψ ∈ Iso_P(E_c, E, Ē)` with `ψ^* = h`. Put `μ = ξ̃ ∘ ψ`; then
   `μ(R_c(E)) = R_c(E')`, `μ(E_c) = E'_c` and `μ^* = ι` on `Γ_E`;
5. for `τ ∈ Γ_K` put `μ' = ι(τ)⁻¹ ∘ μ ∘ τ`. `E/K` and `E'/K'` are Galois, so `μ'` also carries
   `R_c(E)` to `R_c(E')` and `E_c` to `E'_c`, and for `x ∈ Γ_E`,
   `μ'xμ'⁻¹ = ι(τ)⁻¹ι(τxτ⁻¹)ι(τ) = ι(x)`. So `μ⁻¹μ' ∈ Iso_P(E_c, E, Ē)` has trivial image under
   `Co`, and 4.1 gives `μ' = μ`, that is `μτμ⁻¹ = ι(τ)`;
6. `Γ_K` acts on `R_c(E)` through `Gal(E/K)`, with `R_c(E)^{Gal(E/K)} = R_c(K)` and
   `E_c^{Gal(E/K)} = K_c` (`K_c` is algebraically closed in `K`), and likewise for `K'`; step 5
   gives `μ(R_c(K)) = R_c(K')` and `μ(K_c) = K'_c`;
7. uniqueness is the injectivity of `Co` (4.1) applied to `μ₂⁻¹μ₁`.

*Needs:* §§4.1, 4.2, 4.4; HigherLocalFieldRamification §§0.4, 2.4; HigherLocalClassFieldTheoryFesenko
§1.1; LocalAnabelianGeometryPartII §6.5.

**Checks.**

- `K = K'` and `ι` conjugation by `g ∈ Γ_K`: (a) and (b) hold, and by step 7 the unique `μ` is the
  extension of `g` to `R_c(K)^alg`.

## Layer 5: towers of `N`-dimensional fields of characteristic `0`

`N ≥ 1`. Fields are objects of `LF_0(N)` (HigherLocalFieldRamification §2.1), realized in
`C(N)_p`.

### 5.1 The category `B(N)`

[Abrashkin 2007, §4.1]. The targets:
- objects: increasing sequences `𝒦 = (K_n)_{n ≥ 0}` in `LF_0(N)`; morphisms `𝒦 → ℒ`: sequentially
  P-continuous automorphisms `f` of `C(N)_p` compatible with the F-structure with `f(K_n) ⊂ L_n` for
  `n ≫ 0`; towers that agree for `n ≫ 0` are identified (almost equal); `𝒦(r) = (K_n(r))`;
- extensions, finite extensions of degree `d(ℒ/𝒦)`, separable extensions (almost equal to
  `E𝒦 = (EK_m)` for an algebraic `E/K_{m₀}`) and purely inseparable ones;
- for `ℒ/𝒦` finite, with `𝒦̂`, `ℒ̂` the `p`-adic completions of the unions and
  `d̃ = [ℒ̂ : 𝒦̂]`, the properties (1)–(5) of §4.1: `d̃ ≤ d`; `d̃ = d` iff separable; `d̃ = 1` iff
  purely inseparable; and the separable and purely inseparable parts;
- for separable `ℒ/𝒦`, the decomposition through `𝒦ℒ(r)`, and the stable vector index
  `ē(ℒ/𝒦)`.

*Needs:* HigherLocalFieldRamification §§2.1–2.2.

### 5.2 The category `B^a(N)`

[Abrashkin 2007, §4.2]. The targets:
- **definition**: `𝒦 ∈ B^a(N)` when there are `n^*` and `c^* > 0` with, for `n ≥ n^*`, (a)
  `[K_{n+1} : K_n] = p^N`, `ē(K_{n+1}/K_n) = (p, …, p)`; (b) `pr_1 j(K_{n+1}(r)/K_n(r)) ≥ p^nc^*` for
  `1 ≤ r ≤ N`;
- Remarks (1)–(4): constant last residue field; changing `n^*`, `c^*`; the valuation
  `v_𝒦 = lim p^{−n}v_{K_n}` and `c^*_1 = c^*/p ≤ pr_1v_𝒦(p)`; the limit Herbrand function
  `φ_𝒦 = lim φ_{K_m/K_0}`;
- **Prop. 4.1**: a separable extension of an object of `B^a(N)` is in `B^a(N)`, with Lemmas
  4.2–4.4 (`α_{m+1} ≤ max{pα_m − (p − 1)j_m, α_m}`; equal Herbrand functions of `L_m/K_m` for
  `m ≫ 0`; the ramification parameter `e_1c^*/2^N`);
- the Herbrand function `φ_{ℒ/𝒦}` of separable `ℒ/𝒦` in `B^a(N)`.

*Needs:* §5.1; HigherLocalFieldRamification §2.3.

**Checks.**

- `E_0 = L_0 = ℚ_p{{t_N}}⋯{{t_2}}` and `E_n = E_0(ζ_{p^n}, t_2^{1/p^n}, …, t_N^{1/p^n})`
  [Abrashkin 2007, §9.3.2], `n ≥ 1`: `[E_{n+1} : E_n] = p^N`. For `2 ≤ r ≤ N`, `θ = t_r^{1/p^{n+1}}`
  and `τ ≠ id` fixing `E_n(r)E_{n+1}(r − 1)` give `v(τθ − θ) = v(θ(ζ_p − 1)) = v(θ) + (p^n, 0, …, 0)`,
  since `e(ℚ_p(ζ_{p^{n+1}})/ℚ_p) = p^n(p − 1)`; so `pr_1 j = p^n`. For `r = 1`,
  `E_{n+1}(1)/E_n(1) = ℚ_p(ζ_{p^{n+1}})/ℚ_p(ζ_{p^n})` has jump `p^n − 1` [Serre, *Local Fields*,
  IV §4]. So `ℰ ∈ B^a(N)` with `n^* = 1` and `c^* = 1/2`; with `c^* = 1` condition (b) fails at
  `r = 1`.

### 5.3 The category `B^{fa}(N)`

[Abrashkin 2007, §4.3.1–§4.3.2]. The targets:
- `K_{u₁…u_N} = K_{u₁}(1)⋯K_{u_{N−1}}(N − 1)K_{u_N}` for `n^* ≤ u_N ≤ ⋯ ≤ u₁`, and
  `B^{fa}(N)`: the `𝒦 ∈ B^a(N)` with some `K_{ū⁰}` of standard F-structure;
- finite Galois tower extensions, and **Prop. 4.5**: every separable `ℒ ⊃ 𝒦` in `B^a(N)` lies in a
  finite Galois `ℒ'` in `B^{fa}(N)`; so Galois extensions in `B^{fa}(N)` are cofinal;
- **Prop. 4.6**: for `𝒦 ∈ B^{fa}(N)` and `u ≥ u⁰_N` there is `v ≥ u` with
  `(K_uK_v(N − 1), K_v(N − 1)) ∈ LC(N)` standard. Proof (§4.4): induction on `N`, using
  Corollary 4.10 in lower dimension and HigherLocalFieldRamification §1.4, Prop. 2.2, since by
  condition (b) of 5.2 `K_{v_N^n+1}K_{v̄^n}` is infernal elementary over `K_{v̄^n}`.

*Needs:* §5.2; HigherLocalFieldRamification §§1.1, 1.3, 1.4.

### 5.4 Structural functions and local parameters

[Abrashkin 2007, §§4.3.3–4.3.4]. The targets:
- **Prop. 4.7**: non-decreasing `m_r : ℤ_{≥ u⁰_{r+1}} → ℤ_{≥ u⁰_r}` with `m_r(u) ≥ u` such that
  `K_{u₁…u_N}` is standard whenever `u_{N−1} ≥ m_{N−1}(u_N)`, …, `u₁ ≥ m₁(u₂)`; and the Remark that
  the `m_r` may be taken strictly increasing and common to two towers;
- **Prop. 4.8**: chosen `r`-th parameters `t^{(r)}_{v_r}` form a system of local parameters of
  every such `K_ū`.

*Needs:* §5.3.

### 5.5 Special extensions and Condition C

[Abrashkin 2007, §§4.3.5–4.3.6]. The targets:
- with the `m_r` of 5.4 strictly increasing and `ū⁰ = (u⁰_1, …, u⁰_N)` the index parameter of
  5.3, for `n ≥ 1` the vectors `v̄^n = (v^n_1, …, v^n_N)` with `v^n_N = u⁰_N + n − 1` and
  `v^n_r = m_r(v^n_{r+1} + 1)` for `r < N`, and `ū^n = v̄^n + (1, …, 1)` [Abrashkin 2007, §4.3.5,
  pp. 699–700]; every `K_{w₁…w_N}` with `v^n_r ≤ w_r ≤ v^n_r + 1` has standard F-structure; the
  tower `O_{ū⁰} ⊂ O_{v̄¹} ⊂ O_{ū¹} ⊂ O_{v̄²} ⊂ ⋯ ⊂ O_{v̄^n} ⊂ O_{ū^n} ⊂ ⋯`, `O_{w̄} = O_{K_{w̄}}`;
  the valuation `v^1_𝒦 = pr_1v_𝒦` and the ideals `m^1_𝒦(c) = {o ∈ O_{C(N)_p} : v^1_𝒦(o) ≥ c}`;
- **Prop. 4.9**: for `c^*_1 ≤ v^1_𝒦(p)`, the `p`-th power maps `O_{ū^n} mod m^1_𝒦(c^*_1)` onto
  `O_{v̄^n} mod m^1_𝒦(c^*_1)`, and an `N`-th parameter of `K_{ū^n}` has `p`-th power congruent to
  an `N`-th parameter of `K_{v̄^n}`;
- **Cor. 4.10**: the tower `K_{ū⁰} ⊂ K_{v̄¹} ⊂ K_{ū¹} ⊂ ⋯` satisfies Condition C of
  HigherLocalFieldRamification §1.4 with `c = c^*_1`, the `K_{v̄^n}` and `K_{ū^n}` in the places
  of the `Ẽ_n` and `E_n` there;
- `U(m₁, …, m_r)` and **Prop. 4.11**: elements `τ^{(r)}_u ∈ C(r)_p`, `u ≥ u⁰_r`, with
  `τ^{(r)p}_{u+1} ≡ τ^{(r)}_u mod m^1_𝒦(c^*_1)`, giving local parameters of `K_ū(r)` for
  `ū ∈ U(m₁, …, m_{r−1})`.

*Needs:* §5.4; HigherLocalFieldRamification §1.4.

## Layer 6: the higher field of norms

### 6.1 Fontaine's field `R_0(N)`

[Abrashkin 2007, §5.1]. The targets:
- `R(N) = lim_n O_{C(N)_p}/p` along `x ↦ x^p`, an integral domain, and its fraction field
  `R_0(N)`, perfect of characteristic `p`, with the F-structure `R_0(N) ⊃ ⋯ ⊃ R_0(1) ⊃ R_0(0) = 𝔽̄_p`;
  `R_0(1)` is the tilt of `ℂ_p = C(1)_p` (PerfectoidSpaces §P1.15);
- the valuation `v_{R,𝒦}(r̄) = lim p^nv_𝒦(r̂_n)` for `𝒦 ∈ B^a(N)`, well defined up to `ℚ^N_{>0}`;
- **Prop. 5.1**: for `p ∈ m^1_𝒦(c)`, `R(N) = lim O_{C(N)_p} mod m^1_𝒦(c)`, and the `u`-th
  projection identifies `R(N) mod m^1_{R,𝒦}(p^uc)` with `O_{C(N)_p} mod m^1_𝒦(c)`;
- the P-topology on `R(N)` and `R_0(N)` induced from `O_{C(N)_p}`, for which the field operations
  are sequentially continuous (Remark of §5.1).

*Needs:* §5.2; HigherLocalFieldRamification §2.1; PerfectoidSpaces §P1.15.

### 6.2 The fields `X(𝒦)`

[Abrashkin 2007, §5.2]. For `𝒦 ∈ B^{fa}(N)` with the data of 5.4–5.5, the targets:
- `τ^{(r)} = (τ^{(r)}_u mod m^1_𝒦(c^*_1))_u ∈ R(N)`;
- **Prop. 5.2**: `T_r ↦ τ^{(r)}` defines a P-continuous identification of
  `k((T_N))⋯((T_1))` with an `N`-dimensional local subfield of `R_0(N)` with local parameters
  `τ^{(1)}, …, τ^{(N)}` and last residue field `k = k(𝒦)`; with Lemma 5.3 (unique expansions modulo
  `m^1_L(c)` in a standard `L`);
- the families `X(𝒦; m₁, …, m_{N−1})` and their limit `X(𝒦)`.

*Needs:* §6.1; §5.5.

### 6.3 The categories `LF_R(N)` and `L̃F_R(N)`

[Abrashkin 2007, §5.3]. The targets:
- `LF_R(N)`: closed `N`-dimensional subfields `K ⊂ R_0(N)` with `K(r) = R_0(r) ∩ K`; morphisms are
  sequentially P-continuous automorphisms of `R_0(N)` compatible with the F-structure carrying `K`
  into `L`;
- `R(L)`, the `v^1`-adic closure of the maximal purely inseparable extension of `L` in `R_0(N)`;
  the equivalence `K ∼ L` iff `K(r)R(K(r − 1)) = L(r)R(L(r − 1))` for all `r`; the category
  `L̃F_R(N)` of classes `cl(K)`, with morphisms the sequentially P-continuous automorphisms
  `f` of `R_0(N)` compatible with the F-structure and with `f(K(r)) ⊂ L(r)R(L(r − 1))`;
- **Prop. 5.4**: separable extensions of degree `m` transport uniquely along `∼` (Krasner's lemma
  for the first valuation), so finite separable extensions in `L̃F_R(N)` make sense.

*Needs:* §6.1; HigherLocalFieldRamification §2.1.

### 6.4 The class `cl(𝒦)`

[Abrashkin 2007, §§5.4–5.5]. The targets:
- **Prop. 5.5**: all fields of `X(𝒦)` are equivalent in `L̃F_R(N)`; their class is
  `cl(𝒦)`;
- for `K ∈ X(𝒦)` and `ū = (u_1, …, u_{N−1}, u) ∈ U(m₁, …, m_{N−1})`, the field
  `K^R_ū = K(σ^{u−u_{N−1}}K(N − 1))⋯(σ^{u−u_1}K(1)) ⊂ R_0(N)`, `σ` the `p`-th power map, with
  local parameters `σ^{u−u_1}τ^{(1)}, …, σ^{u−u_{N−1}}τ^{(N−1)}, τ^{(N)}`;
- **Cor. 5.6**: for `u > u⁰_N` and `v̄(u) ∈ U(m₁, …, m_{N−1})` with last coordinate `u`, the
  `u`-th projection identifies `O_{K^R_{v̄(u)}} mod m^1_{R,𝒦}(p^uc^*_1)` with
  `O_{K_{v̄(u)}} mod m^1_{K_u}(p^uc^*_1) = O_{K_{v̄(u)}} mod m^1_𝒦(c^*_1)`, `K_{v̄(u)}` the
  characteristic-`0` field of 5.3, carrying `v_K` to `v_{K_u}`. [Abrashkin 2007, Cor. 5.6, p. 708]
  writes `O_{K_{v̄(u)}}` on both sides; the left one is `K^R_{v̄(u)}`, as in the proof of
  Prop. 5.5 there;
- **Prop. 5.7**: if `𝒦̂ = ℒ̂`, then `R(K) = R(L)` for `K ∈ cl(𝒦)`, `L ∈ cl(ℒ)`.

*Needs:* §§6.2–6.3.

### 6.5 Separable extensions and Galois groups

[Abrashkin 2007, §6]. The targets:
- **Prop. 6.1**: for separable `ℒ ⊃ 𝒦` in `B^{fa}(N)` of degree `d`, `cl(L)` is a separable
  extension of `cl(K)` of degree `d`;
- **Cor. 6.2**: the `K`-embeddings of `L_u` into `C(N)_p` and of `L₁` into `R_0(N)` correspond, and
  `φ_{ℒ/𝒦} = φ_{L₁/K}`;
- **Prop. 6.3** with **Lemma 6.4** (`j_u > j(M_u/K_{ū_n})`): every finite separable `L/K` in
  `R_0(N)` with standard F-structure and `K(N − 1) = L(N − 1)` comes from a separable
  `ℒ ⊃ 𝒦` in `B^{fa}(N)`; **Cor. 6.5**, the same for any finite separable `L/K` with standard
  F-structure, with the ramification parameter `e_1c^*/2^N`;
- **Cor. 6.6**: `𝒦 ↦ cl(𝒦)` induces `ψ : Γ_𝒦̂ ≅ Γ_K`, `K ∈ cl(𝒦)`, with
  `Γ_{K_0}^{(φ_𝒦(j))} ∩ Γ_𝒦̂ = Γ_K^{(j)}` for all `j ∈ J(N)`;
- **Prop. 6.7**: `R_0(N) = R(K̄)`, the `v^1`-completion of the algebraic closure of `K`, compatibly
  with the P-topologies and with `ψ` (Remark of §6.3).

*Needs:* §§6.3–6.4; §5.2; HigherLocalFieldRamification §§2.3–2.5.

## Layer 7: the functors `X_𝒦` and `X`

### 7.1 Theorem 2

[Abrashkin 2007, §7.1]. For `𝒦 ∈ B^{fa}(N)`, `B^a_𝒦(N)` is the category of separable extensions of
`𝒦` in `B(N)`, with isomorphisms trivial on `𝒦`, and `L̃F_R(N)_K` that of finite
separable extensions of `cl(𝒦)`. The targets:
- `X_𝒦(ℒ) = cl(L)`, built through a finite Galois `ℰ ⊃ ℒ` in `B^{fa}(N)` (Prop. 4.5) and the Galois
  extension `E ∈ cl(ℰ)` of `K`; **Prop. 7.1**: it does not depend on the choices; and `X_𝒦` on
  morphisms;
- **Theorem 2**: (a) `X_𝒦` is an equivalence `B^a_𝒦(N) ≃ L̃F_R(N)_K`; (b) it induces
  `ψ_𝒦 : Γ_𝒦̂ ≅ Γ_K`, `K ∈ cl(𝒦)`, `K^sep` taken in `R_0(N)`; (c) `ψ_𝒦` identifies
  `Γ_{K_0}^{(φ_𝒦(j))} ∩ Γ_𝒦̂` with `Γ_K^{(j)}`.

*Needs:* Layer 6; §5.3.

**Checks.**

- `N = 1`: `cl(𝒦)` has one field `K = k((τ^{(1)}))`, whose valuation ring is
  `lim_u O_{K_u} mod m^1(c^*_1)` along `p`-th powers. This is the ring `A_{K_0}(L)` of FieldOfNorms
  §1.4 for `L = ⋃K_u`, so `K` is the field of norms `X_{K_0}(L)`, and Theorem 2 (b)–(c) is the
  isomorphism `ι_{L/K_0}` of FieldOfNorms §2.2 with the ramification statement of FieldOfNorms §3.3
  (Remark of §7.1).

### 7.2 The functor `X` and Fontaine's elements

[Abrashkin 2007, §§7.2–7.3]. The targets:
- `RLF_R(N)`, the sequentially P-closed perfect subfields of `R_0(N)`, and
  `X(𝒦) = R(L)^{Gal(ℒ/𝒦)}` for a finite Galois `ℒ ⊃ 𝒦` in `B^{fa}(N)`; **Prop. 7.2** (independence)
  and **Prop. 7.3** (`X` is faithful; `R(X_𝒦(ℒ)) = X(ℒ)`);
- Fontaine's element `ε = (ζ_{p^n} mod p)_n ∈ R(1)`, `ζ_1 = 1`, `ζ_p ≠ 1`, and the group
  `ε^{ℤ_p}`;
- **Prop. 7.4**: (a) `f ↦ f_R` identifies the group of automorphisms of `C(N)_p` with
  `f(O_{C(N)_p}) = O_{C(N)_p}` with the group of automorphisms `g` of `R_0(N)` with
  `g(R(N)) = R(N)` and `g(ε^{ℤ_p}) = ε^{ℤ_p}`; (b) `f` is sequentially P-continuous (respectively,
  compatible with the F-structures) if and only if `f_R` is. The route of (a): `C(N)_p` is a
  complete algebraically closed field for its first valuation, hence perfectoid with tilt
  `R_0(N)`; Fontaine's map `γ : W(R(N)) → O_{C(N)_p}` is onto with kernel generated by
  `1 + [ε]^{1/p} + ⋯ + [ε]^{(p−1)/p}`, so `W(g)` preserves the kernel and descends (`γ` maps
  `W(R(N))` into `O_{C(N)_p}`, which is open in `O^{(1)}_{C(N)_p}`, hence closed). The
  restriction to automorphisms preserving the valuation rings is needed: `f ↦ f_R` is
  defined through `O_{C(N)_p}/p`, and an arbitrary field automorphism of `C(N)_p`, for instance
  one extending `x ↦ x⁻¹` on a transcendence basis that contains some `x` of positive first
  valuation, induces nothing on `R(N)`. [Abrashkin 2007, §7.3, p. 718] states (a) for all
  automorphisms and (b) only from `f` to `f_R`. Its §9.3.4 uses the converse of (b), that `f` is
  sequentially P-continuous when `f_R` is, without comment; the converse is a target here, with
  the route through the identification of `R(N) mod m^1_{R,𝒦}(c)` with `O_{C(N)_p} mod m^1_𝒦(c)`
  of Prop. 5.1, which is compatible with the P-topologies (6.1), for the reduction modulo `p`, and
  through `γ` along the `p`-adic filtration. For F-structures, `γ` maps `W(R(r))` onto
  `O_{C(r)_p}`;
- sequentially P-continuous automorphisms preserve the rank-`N` valuation rings, so (a) applies
  to them: `T = {x : xⁿ → 0}` is the maximal ideal `𝔪_{C(N)_p}` of `O_{C(N)_p}` (for `x` in some
  `K ∈ LF_0(N)` this is the statement that `xⁿ → 0` in the higher topology of `K` if and only if
  `v_K(x) > 0̄_N`, HigherLocalClassFieldTheoryFesenko §1.1; for general `x` by approximation for
  the first valuation, which is part of the target), and a sequentially P-continuous `f` has
  `f(T) ⊆ T`. If `x ∉ O_{C(N)_p}`, then `x⁻¹ ∈ T`, so `f(x)⁻¹ ∈ T` and `f(x) ∉ O_{C(N)_p}`; hence
  `f⁻¹(O_{C(N)_p}) ⊆ O_{C(N)_p}`. Both are valuation rings of rank `N`, and a valuation ring
  contained in another of the same finite rank equals it, so `f(O_{C(N)_p}) = O_{C(N)_p}`. The
  same argument in `R_0(N)` shows that a sequentially P-continuous `g` preserves `R(N)`, whose
  topologically nilpotent elements form its maximal ideal by Prop. 5.1. Testing against `p` alone
  would not do: `x = t_2^{−1}` has `xy ∈ T` for every `y` with `yⁿ = p`, but `x ∉ O_{C(N)_p}`.

*Needs:* §7.1; PerfectoidSpaces §§P1.16–P1.19.

### 7.3 Theorem 3

[Abrashkin 2007, §7.4]. The targets:
- SAPF fields: `𝒦̂` for `𝒦 ∈ B^a(N)`; the category `SAPF(N)`; **Lemma 7.5** and the functor
  `X : SAPF(N) → RLF_R(N)`;
- **Theorem 3**: for `𝒦 ∈ B^a(N)`, `X` induces `ι : Γ_𝒦̂ ≅ Γ_{X(𝒦)}`; if `𝒦 ∈ B^{fa}(N)` and
  `K ∈ cl(𝒦)`, then `R(K) = X(𝒦)` and `ι` identifies `Γ_{K_0}^{(φ_𝒦(j))} ∩ Γ_𝒦̂` with
  `Γ_K^{(j)}`;
- the Remark of §7.3: for `𝒦 ∈ B^{fa}(N)` and `K ∈ cl(𝒦)`, Fontaine's map induces a
  `Γ`-equivariant surjection `γ : W(O_{R(K)}) → O_𝒦̂`.

*Needs:* §§7.1–7.2.

## Layer 8: P-continuity of the higher field of norms

### 8.1 The P-topology on `Γ^ab_𝒦̂(p)/p^M`

[Abrashkin 2007, §8.3]. For `𝒦 ∈ B^{fa}(N)` with `ζ_{p^M} ∈ K_n` for `n ≫ 0`, the targets:
- `Γ^ab_𝒦̂(p)/p^M = lim_n Γ^ab_{K_n}(p)/p^M`, and every `v ∈ K^*_{n₀}` lies in
  `(1 + pO_{K_n})^× mod K_n^{*p^M}` for `n ≫ n₀`, by the computation along the tower of §4.3.5;
  so `Γ^ab_𝒦̂(p)/p^M = lim_n Γ̃^ab_{K_n}(p)/p^M` (HigherLocalFieldRamification §0.3);
- its P-topology, with basis the annihilators of `1 + pD`, `D ∈ C_b(K_n)`, for some `n`;
- this topology is the inverse limit of the P-topologies that HigherLocalFieldRamification §0.3
  puts on the whole groups `Γ^ab_{K_n}(p)/p^M`, and also of those on the `Γ̃^ab_{K_n}(p)/p^M`.
  The topology with basis the annihilators of the `1 + pD` is the coarser of the two, as each
  `1 + pD` is sequentially compact in `K_n^×`; for the converse, the computation above, made
  uniform on a sequentially compact subset of `K^×_{n₀}`, puts its image modulo `K_n^{×p^M}`,
  `n ≫ n₀`, in the image of some `1 + pD`, `D ∈ C_b(K_n)`.
  [Abrashkin 2007, §8.3] passes between the two without comment; the comparison is a target, and
  it is what lets hypothesis (b) of Theorem 6, stated for the whole groups, feed Theorem 4 (9.3).

*Needs:* §5.5; HigherLocalFieldRamification §§0.1, 0.3.

### 8.2 Theorem 4

[Abrashkin 2007, §8.4]. For `𝒦 ∈ B^{fa}(N)` with `ζ_{p^M} ∈ K_n`, `n ≫ 0`, `K ∈ cl(𝒦)` and `ι`
from Theorem 3. **Theorem 4**: `ι mod p^M : Γ^ab_𝒦̂(p)/p^M → Γ^ab_K(p)/p^M` is a P-homeomorphism.
The targets:
- §8.4.1: the dual `ι̃_M : W_M(K)/(σ − id) → 𝒦̂^*/𝒦̂^{*p^M}` and its characterization through
  `σT − T = w` and `Z^{p^M} = v`;
- §8.4.2: `W_M(R(K))/(σ − id) = W_M(K)/(σ − id)` as P-topological groups, `ε ∈ O_{R(K)}`, and
  **Lemma 8.1**: for `w = f/([ε] − 1) mod p^M`, `f ∈ W(O_{R(K)})`,
  `ι̃_M(w̄) = exp(−pγ(σ⁻¹f) − ⋯ − p^Mγ(σ^{−M}f))`;
- §8.4.3: `O_M(K)`, `O^0_M(K)`, **Prop. 8.2** (`O_M(K) = O^0_M(K) ⊕ (σ − id)O_M(K)`, and
  `O^0_M(K) ≅ W_M(K)/(σ − id)` P-continuously), **Cor. 8.3** (P-convergent sequences lift);
  then `ι̃_M` is sequentially P-continuous, so `ι mod p^M` is P-continuous;
- **the inverse**: `(ι mod p^M)⁻¹` is P-continuous, equivalently `ι̃_M⁻¹` is sequentially
  P-continuous on the image of `(1 + pO_𝒦̂)^×`. [Abrashkin 2007, §8.4.3] omits this verification,
  and it is a target here. Its route is Lemma 8.1 read backwards: a P-convergent sequence
  `1 + pd_i`, `d_i ∈ D ∈ C_b(K_n)`, is written as `exp(−Σ_m p^mγ(σ^{−m}f_i))` with `f_i`
  convergent in `W_M(O_{R(K)})`, through the surjection `γ` of 7.3 and Cor. 5.6.

*Needs:* §§7.3, 8.1; HigherLocalFieldRamification §§0.2–0.3; PerfectoidSpaces §P1.18;
Mathlib `PowerSeries.exp`.

## Layer 9: the theorem in characteristic `0`

### 9.1 Functoriality

[Abrashkin 2007, §§9.2–9.3, first paragraphs]. The targets:
- an isomorphism `f` of `L̃F_R(N)` from `cl(K)` to `cl(K')` has `f^*` filtered and
  P-continuous on `Γ^ab_E(p)/p^M` for finite `E/K`;
- the same for a sequentially P-continuous automorphism `f` of `C(N)_p` compatible with the
  F-structure, `f(K) = K'`, `K, K' ∈ LF_0(N)`, on `Γ^ab_E(p)/p^M` for `E ∋ ζ_{p^M}`.

*Needs:* HigherLocalFieldRamification §§0.2–0.4, 2.4.

### 9.2 Theorem 5 for `N = 2` in `LF_R(2)`

[Abrashkin 2007, Thm. 5, for `N = 2`]. For `K, K' ∈ LF_R(2)`, `R_c(K)^alg` is the closure `R(K̄)`
of `K̄` in `R_0(2)`, and 4.5 gives `μ : R(K̄) → R(K̄')`. For `K ∈ cl(𝒦)` and `K' ∈ cl(𝒦')`,
`𝒦, 𝒦' ∈ B^{fa}(2)`, `R(K̄) = R(K̄') = R_0(2)` (Prop. 6.7), so `μ` is an automorphism of `R_0(2)`
and an isomorphism `cl(K) → cl(K')` of `L̃F_R(2)`. This is the statement of [Abrashkin 2007,
Thm. 5] for `N = 2` for such `K`, `K'`, and the form 9.3 uses. [Abrashkin 2007, Thm. 5] is stated
for all `K, K' ∈ L̃F_R(N)`, whose morphisms are automorphisms of `R_0(N)`; Prop. 6.7 gives
`R(K̄) = R_0(N)` only for `K ∈ cl(𝒦)`, and for other `K` it is not shown here that `μ` extends
to `R_0(2)`, so the statement for them is not a target.

*Needs:* §§4.5, 6.3, 6.5.

### 9.3 Theorem 6 for `N = 2`

[Abrashkin 2007, Thm. 6, §§9.3.1–9.3.4]. **Theorem 6.** Let `p ≥ 3`, `K, K' ∈ LF_0(2)`, and
`ι : Γ_K ≅ Γ_{K'}` with (a) `ι(Γ_K^{(j)}) = Γ_{K'}^{(j)}` for all `j ∈ J(2)`, and (b) for finite
`E/K`, `E'/K'` containing `ζ_{p^M}` with `ι(Γ_E) = Γ_{E'}`, the induced
`Γ^ab_E(p)/p^M → Γ^ab_{E'}(p)/p^M` is P-continuous, for the P-topology that
HigherLocalFieldRamification §0.3 defines on the whole group by Kummer duality. Then there is a
unique sequentially
P-continuous automorphism `f` of `C(2)_p`, compatible with the F-structure, with `f(K) = K'` and
`f^* = ι`. The targets are the steps:
- §9.3.1: `ι` induces filtered `ι(r) : Γ_{K(r)} ≅ Γ_{K'(r)}`; `ι(1)` is induced by
  `f(1) : ℂ_p → ℂ_p` with `f(1)(K(1)) = K'(1)`, by the one-dimensional theorem in characteristic `0`
  (LocalAnabelianGeometryPartII §6.5);
- §9.3.2: towers `ℱ, ℱ' ∈ B^{fa}(2)` with `F_0 ⊃ K`, `F'_0 ⊃ K'`, `ι(Γ_{F_n}) = Γ_{F'_n}` and
  `ζ_{p^n} ∈ F_n, F'_n`: from the tower `ℰ` of the Check of 5.2, `ℒ = K·ℰ` (Prop. 4.1), its image
  `ℒ'`, and Theorem 1 (HigherLocalFieldRamification §1.3) applied in each dimension as in the
  source;
- §9.3.3: for `F ∈ cl(ℱ)`, `F' ∈ cl(ℱ')`, Theorem 2 turns `ι` into a filtered `ι_F : Γ_F ≅ Γ_{F'}`;
  for standard finite `E/F` and `E'/F'` matched by `ι_F`, `E ∈ cl(ℰ)`, `E' ∈ cl(ℰ')`. Hypothesis
  (b) at the fields `E_n`, `E'_n`, `n ≫ 0`, gives a P-continuous map of the inverse limits
  `Γ^ab_ℰ̂(p)/p^M → Γ^ab_{ℰ̂'}(p)/p^M` for the limit of the topologies of
  HigherLocalFieldRamification §0.3, which is the topology of 8.1; Theorem 4 at `E` and at `E'`
  turns this into the P-continuity of `Γ^ab_E(p)/p^M → Γ^ab_{E'}(p)/p^M`. Then 9.2 gives
  `f_R : R_0(2) → R_0(2)` with `f_R^* = ι_F`;
- §9.3.4: `f_R|_{R_0(1)}` is induced by `f(1)`, so `f_R(ε^{ℤ_p}) = ε^{ℤ_p}`; `f_R` is
  sequentially P-continuous, so it preserves `R(2)` (7.2), and Prop. 7.4 (a) gives `f` with `f_R`
  its tilt, sequentially P-continuous and compatible with the F-structure by Prop. 7.4 (b) (the
  converse direction); `f` intertwines `τ` and `ι(τ)`, so
  `f(K) = f(C(2)_p^{Γ_K}) = C(2)_p^{Γ_{K'}} = K'` (HigherLocalFieldRamification §2.1, fixed
  field);
- uniqueness: let `f = f₂⁻¹f₁` with `f^* = id`. `f` commutes with `Γ_K`, so it preserves the
  fixed field `F_n` of `Γ_{F_n}` in `C(2)_p` for every `n` (HigherLocalFieldRamification §2.1), and
  is an automorphism of `ℱ` in `B^{fa}(2)`. `f` is not a morphism of `B^a_ℱ(2)`, which are trivial
  on `ℱ`, so `X_ℱ(f)` is not defined; what is used is the construction of `X` on isomorphisms in
  [Abrashkin 2007, §7.2] (7.2): `f_R` carries the fields of `cl(F)` to those of `cl(f(ℱ)) = cl(F)`,
  so it is an automorphism of `cl(F)` in `L̃F_R(2)`, that is an element of `Iso_P(F(1), F, F̄)` on
  `R(F̄) = R_0(2)`, with trivial image under `Co`, since `f^* = id` and the identification `ψ_ℱ`
  of Theorem 2 (b) is compatible with `f ↦ f_R`. 4.1 gives `f_R = id`, and Prop. 7.4 (a) gives
  `f = id` (`f` preserves `O_{C(2)_p}`, 7.2).

*Needs:* §§4.1, 5.2, 6.4, 7.1, 7.2, 8.1, 8.2, 9.1, 9.2; HigherLocalFieldRamification §§1.3, 2.1,
2.4; LocalAnabelianGeometryPartII §6.5.

**Checks.**

- `N = 1` is not the case of this theorem but its input: for `N = 1`, (b) is automatic, as
  `E^×/E^{×p^M}` is finite and the P-topology on `Γ^ab_E(p)/p^M` is the Krull topology
  (HigherLocalFieldRamification §0.3), and the statement is LocalAnabelianGeometryPartII §6.5 in
  characteristic `0`.

## Scope and ownership

This roadmap owns:

- Witt–Artin–Schreier coordinates on two-dimensional local fields of characteristic `p`, the
  explicit description of the ramification filtration modulo `C₃`, and the action of analytic
  automorphisms on the abelianized Galois group;
- the analogue of the Grothendieck conjecture for two-dimensional local fields of characteristic
  `p ≥ 3`, for automorphisms and for isomorphisms;
- Abrashkin's higher field-of-norms functor in every dimension `N`: the categories `B(N)`,
  `B^a(N)`, `B^{fa}(N)`, `LF_R(N)`, `L̃F_R(N)`, the fields `X(𝒦)`, Theorems 2–4;
- the analogue of the Grothendieck conjecture for two-dimensional local fields of characteristic
  `0`, `p ≥ 3`.

It does not own:

- **The ramification filtration, the P-topology, F-structures and the co-analogue of Epp's
  theorem**: HigherLocalFieldRamification.
- **Higher local fields and their topology**: HigherLocalClassFieldTheoryFoundations,
  HigherLocalClassFieldTheoryFesenko.
- **The one-dimensional theorem and class-two Lie theory**: LocalAnabelianGeometryPartII.
- **The field of norms of one-dimensional APF extensions**: FieldOfNorms.
- **Tilting and Fontaine's `θ`**: PerfectoidSpaces.
- **Theorems 5 and 6 of [Abrashkin 2007] for `N ≥ 3`**: not in this roadmap. Their sources state
  them as following the proof for `N = 2`, which needs the description modulo `C₃` of [Abrashkin
  2004] in dimension `N` and the analysis of Layers 2–4 in dimension `N`.
- **The case `p = 2`**: not in this roadmap.

## Exact supplier contracts

### From HigherLocalFieldRamification

- **§§0.1–0.4**: sequentially compact sets `C_b(K)`, the P-topology on `Γ^ab_K(p)/p^M` in both
  characteristics, and the P-continuity of `f^*_M` for P-continuous field isomorphisms.
- **§§1.1, 1.3, 1.4**: `LC(N)` with property (c), Theorem 1, Condition C and Prop. 2.2 of
  [Abrashkin 2007].
- **§§2.1–2.5**: `LF_0(N)`, `LF_p(N)` and the fixed fields; standard F-structures, Prop. 3.1 and
  `v_L`; the filtration `Γ_K^{(j)}`, `φ_{E/K}`, `j(E/K)`; restriction, group invariance, constants,
  the first residue field and functoriality; Krasner's lemma.

### From LocalAnabelianGeometryPartII

- **§0.3**: the class-two group `G(L)` and `F/C₃(F) ≅ G(L₂(I))`.
- **§§1.1, 1.3**: freeness of `Γ_K(p)` in characteristic `p`, and Witt–Artin–Schreier theory in
  Abrashkin's coordinates in dimension one.
- **§6.5**: the absolute one-dimensional theorem for every `p`, in both characteristics.
- **§§7.1–7.3**: the one-dimensional special bases, the class-two identification and the
  ramification ideals modulo `C₃`.

### From HigherLocalClassFieldTheoryFoundations

- **§§0.3–0.4**: local parameters (§0.3) and the classification `K ≅ k((t_N))⋯((t_1))` in
  characteristic `p` (§0.4).

### From HigherLocalClassFieldTheoryFesenko

- **§1.1**: the higher topology and its behaviour under finite extensions.

### From FunctionFieldArithmetic

- **§3.1**: the Witt–Artin–Schreier pairing.

### From FieldOfNorms

- **§§1.1, 1.4, 2.2, 3.3**: the field of norms, the ring `A_K(L)`, the isomorphism `ι_{L/K}` and
  its ramification statement, read in the Check of 7.1.

### From PerfectoidSpaces

- **§§P1.15–P1.19**: the tilt of a perfectoid field, primitive elements, Fontaine's `θ` and its
  primitive kernel, and the untilt along a primitive ideal.

### From Mathlib

- `TruncatedWittVector`, `WittVector.frobenius`, `IsPurelyInseparable`, `Valued`,
  `PowerSeries.exp`, `LieAlgebra`, `Lex`.

## References

- V. A. Abrashkin, *An analogue of the Grothendieck conjecture for two-dimensional local fields
  of finite characteristic*, Trudy Mat. Inst. Steklova **241** (2003), 8–42; English transl.
  Proc. Steklov Inst. Math. **241** (2003), 2–34 — the Theorem of the Introduction; §1 (Props.
  1.1–1.4); §2 (Lemma, Props. 2.1–2.5); §3 (Props. 3.1–3.3); §4 (N1–N3, Props. 4.1–4.9); §5
  (Props. 5.1–5.5). Cited by its Russian sections.
- V. Abrashkin, *Towards explicit description of ramification filtration in the 2-dimensional
  case*, J. Théor. Nombres Bordeaux **16** (2004), 293–333 — Thm. 5.1 and its proof, §§3–5;
  Prop. 4.2.
- V. Abrashkin, *An analogue of the field-of-norms functor and of the Grothendieck conjecture*,
  J. Algebraic Geom. **16** (2007), 671–730 — §4 (Props. 4.1–4.11, pp. 694–701); §5 (Props.
  5.1–5.7, pp. 703–708); §6 (Props. 6.1–6.7, pp. 709–715); §7 (Thm. 2, p. 716; Props. 7.1–7.4,
  pp. 716–718; Thm. 3, p. 719); §8 (Thm. 4, p. 721; Lemma 8.1, p. 722; Prop. 8.2, Cor. 8.3,
  p. 724); §9 (Thm. 5, p. 726; Thm. 6, p. 727).
- V. A. Abrashkin, *On a local analogue of the Grothendieck conjecture*, Internat. J. Math. **11**
  (2000), 133–175 — the one-dimensional theorem, through LocalAnabelianGeometryPartII.
- N. Jacobson, *Basic Algebra II*, W. H. Freeman, 1980 — §8.7, cited for the Galois group of the
  radical closure.
- J.-M. Fontaine, *Le corps des périodes p-adiques*, Astérisque **223** (1994), 59–111 — the map
  `γ = θ`.
- J.-P. Serre, *Local Fields*, Springer — IV §4 (cyclotomic extensions).
