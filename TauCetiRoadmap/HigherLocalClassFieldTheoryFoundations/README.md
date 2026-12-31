# Roadmap: higher local fields — foundations for higher local class field theory

**Summary.** An `n`-dimensional local field is a complete discretely valued field whose residue
field is an `(n − 1)`-dimensional local field, the chain `F = K_n, K_{n−1}, …, K_0` ending in a
finite field `K_0 = 𝔽_q`. The fields `𝔽_q((t₁))((t₂))` and `ℚ_p{{t}}` are two-dimensional, and
so is the field of a point on a curve on a surface: the fraction field of the completion, along
the curve, of the localization at the curve of the completed local ring at the point. This
roadmap builds the material that both class field theories of these fields start from: Fesenko's
topological theory in HigherLocalClassFieldTheoryFesenko and Kato's cohomological theory in
HigherLocalClassFieldTheoryKato.

The main objects are the higher local fields themselves, with local parameters and the rank-`n`
valuation, the standard fields `K((X))` and `K{{t}}`, Zhukov's classification, finite extensions
and the purely unramified extensions `F_d`; the degree map `v_F : K_n(F) → ℤ` on the Milnor
K-group in the degree equal to the dimension, the composite of the residue maps along the chain;
and, for `F` of mixed characteristic, Bloch and Kato's filtration of `K_q(F)/p` and its symbol
maps from differential forms on the residue field. The headline theorems are: the valuative
relation of the residue field is unique, so the chain is determined by `F`; every finite
extension of an `n`-dimensional local field is one, with `[L : F] = f ∏ e_i`; `Gal(F^pur/F) ≅ Ẑ`;
`v_F` is onto, takes the value `1` on the symbol of a system of local parameters and satisfies
`v_F ∘ N_{L/F} = f(L/F) · v_L`; for `F` of mixed characteristic containing `μ_p`, the group
`K_{n+1}(F)/p` is nonzero; and, for every `n`-dimensional local field of mixed characteristic,
Bloch and Kato's description of the graded quotients `gr^m(K_q(F)/p)` below the top step by
differential forms.

Milnor K-theory, its residue and specialization maps and Kato's norm come from K2SymbolsBrauer,
and the norm residue isomorphism and the differential symbol from KTheoryFiniteLocalFields.
ArithmeticGaloisDuality supplies the Hochschild–Serre spectral sequence and
LocalFieldsRamificationPartII the unramified extensions of a complete discretely valued field,
which together give the nonvanishing of `K_{n+1}(F)/p`. HigherLocalClassFieldTheoryFesenko and
HigherLocalClassFieldTheoryKato consume everything here.

Layer 0 defines higher local fields and their extensions. Layer 1 defines the degree map and
computes it on norms. Layer 2 builds Bloch and Kato's filtration of `K_q(F)/p` in mixed
characteristic, proves that `K_{n+1}(F)/p` is nonzero when `μ_p ⊂ F`, and from it the
description of the graded quotients below the top step.

## Conventions

- **Universe.** Fields are `F : Type`, as in `TauCeti.ClassFieldTheory.artinMap`, with which both
  consuming roadmaps compare in dimension one.
- **Higher local fields.** `IsHigherLocalField n F`, for `[Field F] [ValuativeRel F]`, is defined
  by recursion on `n`: `IsHigherLocalField 0 F` is `Finite F`, and `IsHigherLocalField (n + 1) F`
  says that the valuation is discrete (`ValuativeRel.IsDiscrete`), nontrivial and of rank one,
  that `F` is complete for the uniformity of `Valued.mk' (valuation F)`, and that `𝓀[F]` is an
  `n`-dimensional local field for some valuative relation. That relation is unique (0.1), so the
  chain `F = K_n, K_{n−1} = 𝓀[F], …, K_0` is determined by `F`. Write `q = |K_0|` and
  `p = char K_0`. `F` is of **mixed characteristic** when `char F = 0` and `char K_{n−1} = p`.
- **No valuation uniformity instance.** `F` never carries `Valued F _` as an instance, and
  `Valued.mk' (valuation F)` is installed locally only to state completeness. In dimension at
  least two the topology of `F` used by HigherLocalClassFieldTheoryFesenko is its higher topology,
  which is strictly coarser than the valuation topology, so no topology is fixed here.
- **Standard fields are a type synonym.** Mathlib's `LaurentSeries.valued` is a global instance
  on `K⸨X⸩`, so `K⸨X⸩` already carries the valuation topology and installing another topology
  on it would create a second `TopologicalSpace` instance. The standard fields are therefore
  built from `LaurentField K`, a `def` (not an `abbrev`) equal to `K⸨X⸩`, with `Field`,
  `Algebra K` and the `X`-adic `ValuativeRel` (`ValuativeRel.ofValuation`) transported by
  `inferInstanceAs`, and no `Valued`, `UniformSpace` or `TopologicalSpace` instance.
  `𝔽_q⸨X⸩⸨X⸩` is `LaurentField (LaurentField 𝔽_q)`. `K{{t}}` (0.2) is a new structure and
  carries no topology instance either. A statement about the valuation topology of `K⸨X⸩` uses
  the type `LaurentSeries K` itself, where `LaurentSeries.valued` applies.
- **Local parameters.** `t_1, …, t_n ∈ F` are local parameters when `t_n` is a uniformizer of
  `K_n = F` and, for `i < n`, `t_i` is a unit of `K_n, …, K_{i+1}` whose successive residues
  ending in `K_i` are a uniformizer of `K_i`. The **last** parameter is the uniformizer of `F`.
  For `ℚ_p{{t}}`, `t_1 = t` and `t_2 = p`; for `𝔽_q((t₁))((t₂))`, `t_i = t_i`.
- **Milnor K-groups** are those of K2SymbolsBrauer §5.4 (`TauCeti.MilnorK`), with integral
  coefficients, `K_m(F)` the degree-`m` part, `{a_1, …, a_m}` a symbol and `k_m(F) = K_m(F)/p`.
  **Residues put the uniformizer last**: `∂{u_1, …, u_{m−1}, π} = {ū_1, …, ū_{m−1}}`
  (K2SymbolsBrauer §§9.11 and 9.16, `Valuation.milnorResidue`).
- **Purely unramified extensions.** `F_d = F(μ_{q^d − 1})` inside `AlgebraicClosure F`, and
  `F^pur = ⋃_d F_d = ⋃_{(l, p) = 1} F(μ_l)`. `Frob_F ∈ Gal(F^pur/F)` is `ζ ↦ ζ^q` on roots of
  unity of order prime to `p`. These are the extensions of the last residue field, the purely
  unramified extensions of [Zhukov 2000, §1.2]; an extension unramified at the top but not over
  `K_0`, such as `𝔽_q((t₁))(t₁^{1/ℓ})((t₂))` for a prime `ℓ ≠ p`, is not purely unramified.
- **Differential forms.** For a field `k` of characteristic `p`, `Ω^j_k` is the `j`-th exterior
  power over `k` of Mathlib's `KaehlerDifferential` of `k` over `𝔽_p`, `Z^j_1 = ker d`,
  `B^j = dΩ^{j−1}_k`, `C : Z^j_1 → Ω^j_k` the Cartier operator and
  `ν_k(j) = dlog K_j(k) ⊆ Ω^j_k`, all of KTheoryFiniteLocalFields §3.0.

## Layer 0: higher local fields

Layer 0 holds for every higher local field.

### 0.1 Definition

`IsHigherLocalField n F` as in the conventions [Zhukov 2000, §1.1]. The valuative relation of
`𝓀[F]` is unique (`existsUnique_residue_valuativeRel`): for `n ≥ 1`, a field that is henselian for
two independent rank-one valuations is separably closed (F. K. Schmidt), and a higher local field
is not, having the extensions `F_d`; for `n = 0`, a finite field carries only the trivial
valuative relation. Dimension one is `IsNonarchimedeanLocalField F` for the
valuative topology (`isHigherLocalField_one_iff`), a complete discretely valued field with finite
residue field being locally compact. With `m` the largest index such that `char K_m = p`, there
are `n + 1` types: `char F = p` (`m = n`) and `char K_{m+1} = 0` for `0 ≤ m ≤ n − 1`; mixed
characteristic is `m = n − 1`.

Provide the following API.

- `IsHigherLocalField`, with the residue field's relation `existsUnique_residue_valuativeRel`.
- `isHigherLocalField_one_iff`.
- The chain `K_i` with its valuative relations, `K_0` finite of cardinality `q`, and the index
  `m`.
- `IsHigherLocalField n F → IsHigherLocalField n F'` along a field isomorphism respecting the
  valuative relations.

**Checks.**

- `𝔽_q`, `ℚ_p` and `𝔽_p⸨X⸩` have dimensions `0`, `1`, `1`.
- `ℚ_p{{t}}` is two-dimensional with `K_1 = 𝔽_p((t))`, so `m = 1 = n − 1`; `ℚ_p((X))` is
  two-dimensional with `K_1 = ℚ_p`, so `m = 0`.
- `ℚ_p` with the trivial valuative relation is not one-dimensional: nontriviality is part of the
  definition.

*Needs:* Mathlib `ValuativeRel`, `ValuativeRel.IsDiscrete`, `IsNontrivial`, `IsRankLeOne`,
`Valued.mk'`, `IsNonarchimedeanLocalField`.

### 0.2 The fields `K{{t}}` and `K((X))`

For a complete discretely valued field `K`, `K{{t}}` is the set of series `∑_{i ∈ ℤ} a_i t^i`,
`a_i ∈ K`, with `inf v(a_i) > −∞` and `v(a_i) → ∞` as `i → −∞`, with
`v(∑ a_i t^i) = min v(a_i)` [Zhukov 2000, §1.1, Example 3]. It is a complete discretely valued
field with the uniformizer of `K` and residue field `𝓀[K]((t̄))`. If `K` is `m`-dimensional,
`K{{t}}` is `(m+1)`-dimensional, and so is `LaurentField K` with its `X`-adic valuative relation
(`isHigherLocalField_laurentField`). The **standard fields** are
`k{{T_1}}⋯{{T_m}}((T_{m+2}))⋯((T_n))` for a local field `k`, `0 ≤ m ≤ n − 1`, and
`𝔽_q((T_1))⋯((T_n))`.

Provide the following API.

- `LaurentField` with its `Field`, `Algebra K` and `ValuativeRel` instances, and the inclusion of
  `K` and the variable `X`.
- `isHigherLocalField_laurentField`.
- `K{{t}}` as a field with its valuation, the embedding of `K`, its residue field, completeness,
  and its dimension.
- `K((X)){{Y}} ≅ K((Y))((X))` [Zhukov 2000, §1.1, Remark].

**Checks.**

- `∑_{i ≥ 1} p^i t^{−i}` lies in `ℚ_p{{t}}` but not in `ℚ_p((t))`, where coefficients of
  negative powers must vanish eventually.
- `∑_{i ≥ 1} t^{−i}` lies in neither: `v(a_i) = 0` does not tend to infinity.
- The residue field of `ℚ_p{{t}}` is `𝔽_p((t̄))`, not `𝔽_p`: the valuation of `K{{t}}` is
  that of `K`, not the `t`-adic one.

*Needs:* §0.1; Mathlib `LaurentSeries`, `HahnSeries`, `ValuativeRel.ofValuation`.

### 0.3 Local parameters and the rank-`n` valuation

Local parameters exist. They define the rank-`n` valuation `𝐯 = (v_1, …, v_n) : Fˣ → ℤⁿ`, with
`ℤⁿ` ordered lexicographically from the last coordinate, `v_n` the valuation of `F` and `v_i`
read on the residue of `x t_n^{−v_n(x)} ⋯` in `K_i` [Zhukov 2000, §1.1]. `𝐯(t_i)` is the `i`-th
basis vector. `𝐯` depends on the parameters, its equivalence class does not, and so neither do
`𝒪_F = {𝐯 ≥ 0}`, `𝓂_F = {𝐯 > 0}` and the principal units `V_F = 1 + 𝓂_F`. When
`char K_{n−1} = p`, `R ⊂ 𝒪_F` is the set of multiplicative (Teichmüller) representatives of
`K_0`: it is closed under multiplication, `Rˣ = μ_{q−1}(F) ≅ K_0ˣ`, and it is a subfield exactly
when `char F = p` (for `F = ℚ_p`, `R = {0} ∪ μ_{p−1}` and `1 + 1 = 2 ∉ R`). Then
`Fˣ = ⟨t_1⟩ × ⋯ × ⟨t_n⟩ × Rˣ × V_F` [Zhukov 2000, §§1.1, 1.4.2].

Provide the following API.

- Existence of local parameters, and parameters of `K{{t}}` and `K((X))` from those of `K`.
- `𝐯` as a valuation of rank `n`, its dependence on the parameters only up to equivalence.
- The filtration `U_{𝐢} = 1 + {x : 𝐯(x) ≥ 𝐢}`, `𝐢 > 0`, of `V_F` and its graded pieces
  `u_{𝐢} = U_{𝐢}/U_{𝐢+(1,0,…,0)} ≅ K_0` [Fesenko 2000a, §6.8.1].
- The set `R` with `Rˣ = μ_{q−1}(F)`, and the decomposition of `Fˣ` when `char K_{n−1} = p`.

**Checks.**

- On `𝔽_p((t₁))((t₂))`, replacing `t_2` by `t_2' = t_1t_2` changes `𝐯(t_2)` from `(0, 1)` to
  `(−1, 1)`: `𝐯` depends on the parameters.
- For `n = 2`, `1 + t_1` and `1 + t_1^2` are units of `𝒪[F]` outside `1 + t_2𝒪[F]`, so the
  filtration `1 + t_2^i𝒪[F]` puts them in the same step, while `1 + t_1 ∈ U_{(1,0)} ∖ U_{(2,0)}` and
  `1 + t_1^2 ∈ U_{(2,0)}`: the rank-`n` filtration separates them.

*Needs:* §§0.1–0.2; Mathlib Hensel's lemma (`HenselianLocalRing`).

### 0.4 Classification

[Zhukov 2000, §1.1, Classification Theorem]. If `char F = p`, then `F ≅ 𝔽_q((X_1))⋯((X_n))`,
the isomorphism sending local parameters to the variables. If `char K_1 = 0`, then
`F ≅ k((X_1))⋯((X_{n−1}))` for a local field `k`. If `char K_{m+1} = 0` and `char K_m = p`, then
`F` is a finite extension of a standard field `k{{T_1}}⋯{{T_m}}((T_{m+2}))⋯((T_n))`, and has a
finite extension which is standard. In mixed characteristic the standard subfield is
`k_0{{T_1}}⋯{{T_{n−1}}}` with `k_0` the fraction field of `W(𝔽_q)`, embedded through the
canonical lifting of [Zhukov 2000, §1.3.1].

Provide the following API.

- The three cases, the first as an isomorphism with iterated `LaurentField`.
- The canonical lifting `h_{t_1, …, t_{n−1}} : K_0((t_1))⋯((t_{n−1})) → 𝒪_F` in mixed
  characteristic, and the embedding of `k_0{{T_1}}⋯{{T_{n−1}}}` sending `T_i` to `t_i`.

**Checks.**

- `ℚ_p{{t}}` is itself standard, with `m = 1`; `ℚ_p{{t}}(p^{1/2})` is a finite extension of it.
- In characteristic `p` the isomorphism is not unique: `X_1 ↦ X_1 + X_2` is another one.

*Needs:* §§0.1–0.3; Mathlib `WittVector`.

### 0.5 Finite extensions

A finite extension `L` of an `n`-dimensional local field `F`, separable or not, is one
(`exists_valuativeRel_isHigherLocalField_of_finiteDimensional`). For a
finite extension `L` of a complete discretely valued field `K`, the valuation of `K` prolongs
uniquely to `L`, the integral closure of the valuation ring is a discrete valuation ring, free of
rank `[L : K]`, and `L` is complete [Serre, *Local Fields*, II §2, Proposition 3]; uniqueness of
the prolongation is Mathlib's `spectralNorm_unique`. So `𝓀[L]` is a finite extension of
`𝓀[F]`, and induction applies. Inseparable extensions occur: in the Check, and among the residue
extensions in the induction.
With `e_i(L/F) = e(L_i/K_i)` and `f(L/F) = [L_0 : K_0]`,
`[L : F] = f(L/F) ∏_i e_i(L/F)`, and the `e_i` do not depend on the parameters
[Zhukov 2000, §1.2].

**Checks.**

- `𝔽_p((t₁))(t₁^{1/ℓ})((t₂))` over `𝔽_p((t₁))((t₂))`, `ℓ` prime, has `e_1 = ℓ`, `e_2 = 1`,
  `f = 1`. For `ℓ = p` it is purely inseparable: the residue extension
  `𝔽_p((t₁^{1/p}))/𝔽_p((t₁))` is.

*Needs:* §§0.1–0.3; Mathlib `spectralNorm_unique`, `IsIntegralClosure`,
`IsDiscreteValuationRing`.

### 0.6 Purely unramified extensions

`F_d/F` is Galois, cyclic of degree `d`, generated by `Frob_F`; local parameters of `F` are local
parameters of `F_d`, `K_0(F_d) = 𝔽_{q^d}`, and every finite extension `L/F` contains a largest
`F_d`, with `d = f(L/F)`. `Gal(F^pur/F) ≅ Ẑ`, `Frob_F ↦ 1` (`TauCeti.zHat`). This is Fesenko's
axiom (A1) [Fesenko 2000c, §10.1].

**Checks.**

- `F(μ_ℓ) = F` for `ℓ ∣ q − 1`, and `[F(μ_ℓ) : F]` is the order of `q` modulo `ℓ` for `ℓ ≠ p`.

*Needs:* §0.5; Tau Ceti `TauCeti.zHat`; Mathlib `GaloisField`, `IsCyclotomicExtension`.

### Examples

`𝔽_q((t₁))((t₂))`, `ℚ_p{{t}}` and `ℚ_p{{t}}(p^{1/2})` have `char K_{n−1} = p`; `ℚ_p((X))`
does not.

### Dependencies

Mathlib valuative relations, Laurent series, Witt vectors and spectral norms; Tau Ceti
`TauCeti.zHat`.

## Layer 1: the degree map

### 1.1 Definition

The **degree map** `v_F : K_n(F) → ℤ` of an `n`-dimensional local field is the composite of the
residues `K_n(K_n) → K_{n−1}(K_{n−1}) → ⋯ → K_0(K_0) = ℤ` of K2SymbolsBrauer §9.11, the residue
of `K_i` taken for its discrete valuation [Fesenko 2000a, §6.4.1]. Each residue is independent of
the uniformizer (K2SymbolsBrauer §9.15), so `v_F` depends on `F` alone. Targets:

- `v_F{t_1, …, t_n} = 1` for local parameters, so `v_F` is onto;
- `v_F` is the valuation for `n = 1`, and `v_F` vanishes on symbols whose entries are units of
  the discrete valuation ring of `F`;
- `v_F` is compatible with isomorphisms of higher local fields, and for finite `L/F`,
  `v_L ∘ i_{F/L} = (∏_i e_i(L/F)) · v_F`, with `i_{F/L}` induced by `F ⊆ L` (K2SymbolsBrauer
  §9.18 along the chain).

**Checks.**

- `v_F{t_2, t_1} = −1` for `n = 2`: the order of the entries matters.
- `v_F{θ, t_2, …, t_n} = 0` for `θ ∈ Rˣ`.
- For `L = 𝔽_p((t₁))(t₁^{1/ℓ})((t₂))` over `F = 𝔽_p((t₁))((t₂))`,
  `v_L{t_1, t_2} = v_L{(t_1^{1/ℓ})^ℓ, t_2} = ℓ`, matching `e_1 = ℓ`.

*Needs:* §0.3, §0.5; K2SymbolsBrauer §§9.11, 9.15, 9.16, 9.18.

### 1.2 The degree of a norm

For finite `L/F`, `v_F ∘ N_{L/F} = f(L/F) · v_L`, `N_{L/F}` Kato's norm (K2SymbolsBrauer §10.24):
the norm–residue square `∂_F ∘ N_{L/F} = N_{L_{n−1}/K_{n−1}} ∘ ∂_L` (K2SymbolsBrauer §10.26)
applied along the chain ends in `N_{L_0/K_0} = [L_0 : K_0]` on `K_0(K_0) = ℤ`. This is the formula
`v(N_{L/F}K_n(L)) = f(L/F) v(K_n(F))` of Fesenko's axiom (A2) [Fesenko 2000c, §10.1].

**Checks.**

- `v_F ∘ N_{F_d/F} = d · v_{F_d}`, so `{t_1, …, t_n}` is not a norm from `F_d` for `d ≥ 2`.
- With 1.1, `N_{L/F} ∘ i_{F/L} = [L : F]` on `K_n(F)` is consistent with
  `[L : F] = f ∏ e_i` (0.5).

*Needs:* §0.5, §0.6, §1.1; K2SymbolsBrauer §§10.24, 10.26.

### Dependencies

Layer 0; K2SymbolsBrauer §§9.11, 9.15, 9.16, 9.18, 10.24, 10.26.

## Layer 2: Bloch–Kato's graded quotients in mixed characteristic

In this layer `K` is a henselian discretely valued field of characteristic `0` with residue field
`k` of characteristic `p`, `π` a uniformizer, `e = v_K(p)` and `e' = ep/(p − 1)`. For `m ≥ 1`,
`U^m k_q(K)` is the subgroup of `k_q(K)` generated by the symbols `{1 + π^m x, y_1, …, y_{q−1}}`
with `x ∈ 𝒪_K`, `y_i ∈ Kˣ`; `U^0 k_q(K) = k_q(K)` and `gr^m = U^m/U^{m+1}`.

### 2.1 The filtration and the symbol maps

[Bloch–Kato 1986, §4, (4.3)–(4.7), pp. 121–123, and §5, Lemma (5.1), p. 124]. Targets, for every
such `K`:

- **The symbol maps** [(4.3)]. For `m ≥ 1`,
  `ρ_m : Ω^{q−1}_k ⊕ Ω^{q−2}_k → gr^m k_q(K)`,
  `(x dy_1/y_1 ∧ ⋯ ∧ dy_{q−1}/y_{q−1}, 0) ↦ {1 + π^m x̃, ỹ_1, …, ỹ_{q−1}}` and
  `(0, x dy_1/y_1 ∧ ⋯ ∧ dy_{q−2}/y_{q−2}) ↦ {1 + π^m x̃, ỹ_1, …, ỹ_{q−2}, π}`, for lifts `x̃`,
  `ỹ_i`, is well defined and onto. It depends on `π`. The proof is the symbol calculus of
  (4.1)–(4.6), with `(1 + π^m x)^p ≡ 1 + π^{mp} x^p` modulo `π^{mp+1}` when
  `m(p − 1) < e` [(4.4)], and, for `e/(p − 1)` an integer,
  `(1 + π^{e/(p−1)} x)^p ≡ 1 + (a x + x^p) π^{e'}` modulo `π^{e'+1}`, `a` the residue of `pπ^{−e}`
  [proof of (5.1)].
- **Below the top** [(4.7)]. For `0 < m < e'`, `ρ_m` factors through `Ω^{q−1}_k` if `p ∤ m`:
  its restriction to the first summand is already onto, and
  `ρ_m(0, ω) = (−1)^{q+1} m^{−1} ρ_m(dω, 0)`, so `ρ_m` kills the pairs `(dω, (−1)^q m ω)`
  [(4.5)(ii), (4.7) with `s = 0`]; and through `Ω^{q−1}_k/Z^{q−1}_1 ⊕ Ω^{q−2}_k/Z^{q−2}_1` if
  `p ∣ m`.
- **The top and above** [(5.1)]. `U^m k_q(K) = 0` for `m > e'`. If `e'` is an integer, `ρ_{e'}`
  kills `(1 + aC)Z^{q−1}_1 ⊕ (1 + aC)Z^{q−2}_1`, where `a` is the residue of `pπ^{−e}`.
- **Depth zero.** `(λ_π, ∂) : gr^0 k_q(K) → k_q(k) ⊕ k_{q−1}(k)` is an isomorphism. Integrally, the
  kernel of `(λ_π, ∂)` on `K_q(K)` is `U^1 · K_{q−1}(K)` already at the pin
  (`Valuation.serreMap_eq_zero_iff_of_mem_degree`), so what is left is the reduction modulo `p` and
  the surjectivity. It is inverse to the lift `({ȳ_1, …, ȳ_q}, {z̄_1, …, z̄_{q−1}}) ↦ {ỹ_1, …, ỹ_q}
  + {z̃_1, …, z̃_{q−1}, π}`. The specialization `λ_π` and the residue `∂` (K2SymbolsBrauer §9.11)
  kill `U^1`, since `∂{1 + πx, y_1, …, y_{q−1}} = 0` and `λ_π{1 + πx, …} = 0`, and the lift is onto
  because `𝒪_Kˣ` is generated by lifts and `1 + π𝒪_K`. With the differential symbol
  (KTheoryFiniteLocalFields §3.0; Tau Ceti `TauCeti.MilnorK.dlog`), `gr^0 k_q(K) ≅ ν_k(q) ⊕ ν_k(q −
  1)` [Bloch–Kato 1986, (5.3)].
- **Products.** `U^m k_q(K) · U^{m'} k_r(K) ⊆ U^{m+m'} k_{q+r}(K)` for the product of Milnor
  K-groups, and on graded pieces the product is given on the images of `ρ_m` and `ρ_{m'}` by the
  symbol computation of [Bloch–Kato 1986, proof of (5.2)], which 2.3 uses.

**Checks.**

- `K = ℚ_p`, `q = 1`: `Ω^0_k = k = 𝔽_p` and `Ω^j_k = 0` for `j ≥ 1`, and the only `m` with
  `0 < m < e' = p/(p − 1)` is `m = 1`, so `gr^1(ℚ_pˣ/p)` is a quotient of `𝔽_p`; for `p` odd it
  is `𝔽_p`, spanned by the class of `1 + p`, and `ℚ_pˣ/p ≅ (ℤ/p)^2`.
- Depth zero for `q = 1`: `gr^0(Kˣ/p) ≅ kˣ/p ⊕ ℤ/p` through the residue of the unit part and the
  valuation, and `kˣ/p = 0` for `k` perfect.

*Needs:* K2SymbolsBrauer §§5.4, 9.11; KTheoryFiniteLocalFields §3.0; Mathlib `KaehlerDifferential`,
`exteriorPower`; Tau Ceti `Valuation.serreMap_eq_zero_iff_of_mem_degree`, `TauCeti.MilnorK.dlog`.

### 2.2 The top symbol is nonzero

Let `F` be an `n`-dimensional local field of mixed characteristic with `μ_p ⊂ F`, and `k = K_{n−1}`.
Then `k_{n+1}(F) ≠ 0` (`exists_mem_degree_forall_ne_nsmul`). Since `[k : k^p] = p^{n−1}`, `Ω^n_k =
0` and `Z^{n−1}_1 = Ω^{n−1}_k`, so by 2.1 every graded piece of `k_{n+1}(F)` below `e'` vanishes,
and the statement is that `U^{e'} k_{n+1}(F) = k_{n+1}(F)` is nonzero. This is the input that
[Bloch–Kato 1986, §5, proof of (5.2)] takes from [Kato 1980, §1, Theorem 2] and [Kato 1982, p. 227];
[Nakamura 2000, §4.4.1] reduces the case `n ≥ 2` to `n = 1`, where `k_2(F) = Br(F)[p] = ℤ/p`, by a
cohomological residue [Kato 1980, §1.4; Kato 1982, §3]. Those papers are not followed here. The
route below uses the norm residue isomorphism, the Hochschild–Serre spectral sequence and
differential forms on `k`, and nothing from Kato's invariant or duality. Write `G_k = Gal(k^s/k)`,
`F_ur` the maximal unramified extension of `F`, with `Gal(F_ur/F) ≅ G_k`
(LocalFieldsRamificationPartII §2.2), and `μ_p^{⊗j} ≅ ℤ/p` as `G_F`-modules through `ζ_p ∈ F`.

Targets:

- **Two columns.** For the extension `G_{F_ur} → G_F → G_k` and `A = μ_p^{⊗(n+1)}`, the
  Hochschild–Serre spectral sequence (ArithmeticGaloisDuality §R02.2.1) has
  `E_2^{a,b} = H^a(G_k, H^b(F_ur, A)) = 0` for `a ≥ 2`, the coefficients being `p`-torsion and
  `cd_p G_k ≤ 1` (ProfiniteCohomology §11.9), so
  `H^1(G_k, H^n(F_ur, A)) → H^{n+1}(F, A)` is injective.
- **The unramified layer.** `H^n(F_ur, A) ≅ k_n(F_ur)` as `G_k`-modules, by the norm residue
  isomorphism for `F_ur` (KTheoryFiniteLocalFields §3.0a) and `A ≅ μ_p^{⊗n}`. `F_ur` is a
  henselian discretely valued field, as an algebraic extension of `F`, with residue field `k^s` and
  uniformizer `π`; by depth zero (2.1) and `k_n(k^s) ≅ ν_{k^s}(n) ⊆ Ω^n_{k^s} = 0`, there is a
  `G_k`-equivariant exact sequence `0 → U^1 k_n(F_ur) → k_n(F_ur) → k_{n−1}(k^s) → 0`, the last map
  the residue. As `U^1 k_n(F_ur)` is `p`-torsion and `cd_p G_k ≤ 1`,
  `H^1(G_k, k_n(F_ur)) → H^1(G_k, k_{n−1}(k^s))` is onto. `k_n(F_ur)` is the colimit of the
  `k_n` of the finite unramified extensions of `F` (K2SymbolsBrauer §10.25), a discrete
  `G_k`-module.
- **Differential forms on the residue field.** For every field `k` of characteristic `p` and
  `r ≥ 0`, the sequence `0 → ν_{k^s}(r) → Ω^r_{k^s} → Ω^r_{k^s}/B^r_{k^s} → 0`, the second map
  `F − 1 : x·dlog y_1 ∧ ⋯ ∧ dlog y_r ↦ (x^p − x)·dlog y_1 ∧ ⋯ ∧ dlog y_r`, is exact: on the left
  and in the middle this is `ν = ker(1 − C^{−1})` of KTheoryFiniteLocalFields §3.0, and on the
  right it is Artin–Schreier in `k^s` coefficientwise in a basis of `dlog`-forms of a `p`-basis
  (DerivedDeRhamCohomology §0.23). Because `k^s/k` is separable, `k^s = k ⊗_{k^p} (k^s)^p` and the
  de Rham complex of `k^s` is that of `k` tensored over `k^p` with `(k^s)^p`, so
  `(Ω^r_{k^s})^{G_k} = Ω^r_k` and `Ω^r_k ∩ B^r_{k^s} = B^r_k`. The connecting map therefore
  induces an injection `Ω^r_k/((F − 1)Ω^r_k + B^r_k) → H^1(G_k, ν_{k^s}(r))`.
- **The residue field of a higher local field.** For `k ≅ 𝔽_q((t_1))⋯((t_{n−1}))`
  (0.4, `char k = p`), every element of `Ω^{n−1}_k` is
  `f·dlog t_1 ∧ ⋯ ∧ dlog t_{n−1}`, and `λ(f·dlog t_1 ∧ ⋯ ∧ dlog t_{n−1}) = Tr_{𝔽_q/𝔽_p}(f_0)`,
  `f_0` the coefficient of `t_1^0 ⋯ t_{n−1}^0` in `f`, kills `B^{n−1}_k` (the coefficient
  `t_i ∂g/∂t_i` of an exact form has no constant term) and `(F − 1)Ω^{n−1}_k` (the constant term
  of `f^p` is `f_0^p`, and `Tr(f_0^p − f_0) = 0`). As `λ(θ·dlog t_1 ∧ ⋯ ∧ dlog t_{n−1}) = Tr θ` for
  `θ ∈ 𝔽_q`, the group `Ω^{n−1}_k/((F − 1)Ω^{n−1}_k + B^{n−1}_k)` is nonzero.

Combining: `H^1(G_k, ν_{k^s}(n − 1)) ≠ 0`, `ν_{k^s}(n − 1) ≅ k_{n−1}(k^s)` by the differential
symbol, so `H^1(G_k, k_n(F_ur)) ≠ 0`, so `H^{n+1}(F, μ_p^{⊗(n+1)}) ≠ 0`, and by the norm residue
isomorphism `k_{n+1}(F) ≠ 0`.

**Checks.**

- `n = 1`, `F = ℚ_p(ζ_p)`: `k = 𝔽_p`, `Ω^0_k/((F − 1)k) = 𝔽_p/(x^p − x) = 𝔽_p ≠ 0`, and
  `k_2(F) ≅ Br(F)[p] ≅ ℤ/p`.
- `n = 2`, `k = 𝔽_p((t))`: `λ(dlog t) = 1` while `λ(dt) = λ(t·dlog t) = 0`, as `dt` is exact.
- The hypothesis `μ_p ⊂ F` is needed: for `p` odd, `k_2(ℚ_p) = 0`, since `K_2(ℚ_p)` is the sum
  of a divisible group and `μ(ℚ_p) = μ_{p−1}` (Moore's theorem).

*Needs:* §0.4, §2.1; KTheoryFiniteLocalFields §§3.0, 3.0a; ArithmeticGaloisDuality §R02.2.1;
LocalFieldsRamificationPartII §2.2; K2SymbolsBrauer §§10.24, 10.25; DerivedDeRhamCohomology §0.23;
ProfiniteCohomology §11.9.

### 2.3 The graded quotients below the top

[Bloch–Kato 1986, §4, (4.8), p. 123, and §5, Lemma (5.2) and its proof, p. 125]. Let `F` be an
`n`-dimensional local field of mixed characteristic and `k = K_{n−1}`. For `0 < m < e'`, `ρ_m`
induces

- `gr^m k_q(F) ≅ Ω^{q−1}_k` if `p ∤ m`;
- `gr^m k_q(F) ≅ Ω^{q−1}_k/Z^{q−1}_1 ⊕ Ω^{q−2}_k/Z^{q−2}_1` if `p ∣ m`.

Surjectivity is 2.1. Injectivity: first reduce to `μ_p ⊂ F`. For `F' = F(μ_p)`, of degree prime to
`p` with `e(F'/F)` prime to `p`, `i_{F/F'}` maps `U^m k_q(F)` into `U^{me(F'/F)} k_q(F')` and
`U^{m+1}` into `U^{me(F'/F)+1}`, `p ∣ m` exactly when `p ∣ me(F'/F)`, `m < e'(F)` exactly when
`me(F'/F) < e'(F')`, and on symbol maps it is induced by an injective map of differential forms,
`Ω_k → Ω_{k'}` being injective for the separable residue extension `k'/k`. So assume `μ_p ⊂ F`,
and `e'` is an integer. With `d = n − 1`, `[k : k^p] = p^d`, the product of 2.1 pairs `gr^m k_q(F)`
with `gr^{e'−m} k_{d+2−q}(F)` into `U^{e'} k_{d+2}(F) = k_{n+1}(F)`, and through `ρ` this pairing
is, up to an `𝔽_p^×`-multiple, the wedge product `Ω^{q−1}_k × Ω^{d+1−q}_k → Ω^d_k → Ω^d_k/B^d_k`
(and its analogue on `Ω/Z_1`-summands for `p ∣ m`) followed by `ρ_{e'}`. The wedge pairing into
`Ω^d_k/B^d_k`, a one-dimensional `k^p`-space, is perfect over `k^p`. Given `ω ≠ 0`, the functional
`η ↦ ω ∧ η` is then onto `Ω^d_k/B^d_k`; as `ρ_{e'}` is onto `k_{n+1}(F)`, which is nonzero by 2.2,
some `η` has `ρ_m(ω)·ρ_{e'−m}(η) ≠ 0`, so `ρ_m(ω) ≠ 0`.

This section owns these isomorphisms for `n`-dimensional local fields of mixed characteristic.
Their extension to other residue fields and the identification of the top step are
HigherLocalClassFieldTheoryKato §1.1.

**Checks.**

- `n = 1`, `q = 1`: `Ω^0_k = k` and `Ω^j_k = 0` for `j ≥ 1`, so `gr^m(Fˣ/p) ≅ k` for
  `p ∤ m < e'` and `gr^m = 0` for `p | m < e'`, since then `Z^0_1 = k`. This is the classical
  structure of `U_F^{(m)}/U_F^{(m+1)}(Fˣ)^p`.
- `F = ℚ_p{{t}}`, `p` odd, `q = 2`, `m = 1`: `gr^1 k_2(F) ≅ Ω^1_{𝔽_p((t))}`, the one-dimensional
  `k`-space `k·dt`, infinite over `𝔽_p`, spanned by the classes `{1 + p x, t}`.
- The second summand is not redundant when `p | m < e'`, which needs `e ≥ p`, as for
  `F = ℚ_p(μ_{p²}){{t}}` (`e' = p²`, `m = p`): for `q = 2` it is `k/Z^0_1 = k/k^p ≠ 0`, the class
  of `{1 + π^m x̃, π}` for `x ∉ k^p`. A description by `Ω^{q−1}` alone would lose it.

*Needs:* §§0.4–0.5, §§2.1–2.2; DerivedDeRhamCohomology §0.23.

### Examples

For `F = ℚ_p(ζ_p){{t}}`, `e' = p`, `k = 𝔽_p((t))`, and `k_3(F) = U^p k_3(F)` is nonzero (2.2),
detected by `λ(dlog t) = 1`; `gr^1 k_2(F) ≅ Ω^1_k` (2.3).

### Dependencies

Layers 0–1; K2SymbolsBrauer §§5.4, 9.11, 10.24, 10.25; KTheoryFiniteLocalFields §§3.0, 3.0a;
ArithmeticGaloisDuality §R02.2.1; LocalFieldsRamificationPartII §2.2; DerivedDeRhamCohomology
§0.23; ProfiniteCohomology §11.9.

## Scope and ownership

This roadmap owns:

- the predicate `IsHigherLocalField`, local parameters and the rank-`n` valuation, the fields
  `K{{t}}` and `LaurentField K`, the classification, finite extensions, and the purely
  unramified extensions `F_d`;
- the degree map `v_F : K_n(F) → ℤ` and its behaviour under field inclusions and norms;
- Bloch and Kato's filtration of `K_q(K)/p` and the surjective symbol maps `ρ_m` for every
  henselian discretely valued field `K` of mixed characteristic, with depth zero, the vanishing
  above `e'` and the relations at `e'`; the nonvanishing of `K_{n+1}(F)/p` for an `n`-dimensional
  local field of mixed characteristic; and the isomorphisms `gr^m k_q(F) ≅ …` for `0 < m < e'`
  for such `F`.

It does not own:

- Fesenko's topologies, the topological Milnor K-groups `K_n^top(F)`, the descent and continuity
  of `v_F` on them, and the topological reciprocity and existence theorems:
  HigherLocalClassFieldTheoryFesenko.
- Kato's groups `H^q`, the residue and invariant maps, cohomological reciprocity, Kato's
  continuity, norm groups and the existence theorem, and the graded quotients of `K_q(K)/p` for
  complete discretely valued fields whose residue field is not that of a higher local field, the
  identification of the top graded piece and the case `char K = p`:
  HigherLocalClassFieldTheoryKato.
- Milnor K-theory, residues, specialization and Kato's norm: K2SymbolsBrauer. The norm residue
  isomorphism and the differential symbol: KTheoryFiniteLocalFields. The Hochschild–Serre
  spectral sequence: ArithmeticGaloisDuality. The maximal unramified extension and
  `Gal(K_ur/K) ≅ G_k`: LocalFieldsRamificationPartII. Cohomological dimension, and
  `cd_p G_k ≤ 1` for fields of characteristic `p`: ProfiniteCohomology. `p`-bases: DerivedDeRhamCohomology.

## Exact supplier contracts

### From K2SymbolsBrauer

- §5.4: `MilnorK F`, `MilnorK.symbol`, `MilnorK.degree F n`, functoriality, degree one is `Fˣ`.
- §9.11: the residue `∂_v : K_m(F) → K_{m−1}(k)` and specialization `λ_t` of a discretely valued
  field, with the uniformizer-last normalization of §9.16; §9.15: the residue does not depend on
  the uniformizer; §9.18: `∂_w ∘ res = e · res ∘ ∂_v`.
- §10.24: Kato's norm `N_{E/F}` for every finite `E/F`, transitive, the field norm in degree
  one; §10.25: compatibility of Milnor K-theory, residues and norms with filtered colimits of
  fields; §10.26: the norm–residue square `∂_F ∘ N_{E/F} = N_{l/k} ∘ ∂_E` for `F` complete.

### From KTheoryFiniteLocalFields

- §3.0: for a field of characteristic `p`, the Cartier operator and
  `dlog : K_m(F)/p ≅ ν_F(m) = ker(1 − C^{−1}) ⊆ Ω^m_F`.
- §3.0a: for `l` invertible in a field `F`, the norm residue isomorphism
  `K_m(F)/l ≅ H^m(F, μ_l^{⊗m})`, compatible with field homomorphisms.

### From ArithmeticGaloisDuality

- §R02.2.1: the Hochschild–Serre spectral sequence
  `E_2^{a,b} = H^a(G/H, H^b(H, A)) ⇒ H^{a+b}(G, A)` for a closed normal subgroup `H` of a profinite
  group `G` and a discrete `G`-module `A`, with its edge maps.

### From LocalFieldsRamificationPartII

- §2.2: the maximal unramified extension `K_ur` of a henselian discretely valued field, with
  `Gal(K_ur/K) ≅ G_k`.

### From ProfiniteCohomology

- §11.9: `cd_p G_k ≤ 1` (`TauCeti.cohomologicalDimensionAt`) for every field `k` of
  characteristic `p`.

### From DerivedDeRhamCohomology

- §0.23: `p`-bases and `dim_k Ω^1_k = log_p[k : k^p]`.

### From Mathlib and Tau Ceti

- Mathlib: `ValuativeRel` with `valuation`, `IsDiscrete`, `IsNontrivial`, `IsRankLeOne`, `𝒪[F]`,
  `𝓀[F]`, `Valued.mk'`; `IsNonarchimedeanLocalField`; `LaurentSeries` with
  `LaurentSeries.valued`; `WittVector`; `spectralNorm_unique`; `GaloisField`;
  `IsCyclotomicExtension`; `KaehlerDifferential`, `exteriorPower`; `Field.absoluteGaloisGroup`.
- Tau Ceti: `TauCeti.zHat`; `TauCeti.MilnorK`, `TauCeti.MilnorK.degree`, `TauCeti.MilnorK.dlog`,
  `Valuation.milnorResidue`, `Valuation.milnorSpecialization`,
  `Valuation.serreMap_eq_zero_iff_of_mem_degree`.

## References

- S. Bloch and K. Kato, *p-adic étale cohomology*, Publ. Math. IHÉS **63** (1986), 107–152
  [Bloch–Kato 1986].
- K. Kato, *A generalization of local class field theory by using K-groups* II, J. Fac. Sci.
  Univ. Tokyo Sec. IA **27** (1980), 603–683 [Kato 1980].
- K. Kato, *Galois cohomology of complete discrete valuation fields*, in *Algebraic K-theory,
  Part II* (Oberwolfach, 1980), Lecture Notes in Math. **967**, Springer, 1982, 215–238
  [Kato 1982].
- I. Fesenko and M. Kurihara (eds.), *Invitation to higher local fields*, Geom. Topol. Monogr.
  **3** (2000), Part I:
  - I. Zhukov, *Higher dimensional local fields*, section 1, pp. 5–18 [Zhukov 2000];
  - J. Nakamura, *Cohomological symbol for henselian discrete valuation fields of mixed
    characteristic*, section 4, pp. 43–51 [Nakamura 2000];
  - I. Fesenko, *Topological Milnor K-groups of higher local fields*, section 6, pp. 61–74
    [Fesenko 2000a];
  - I. Fesenko, *Explicit higher local class field theory*, section 10, pp. 95–101
    [Fesenko 2000c].
- J.-P. Serre, *Local Fields*, GTM 67: II §2 [Serre, *Local Fields*].
