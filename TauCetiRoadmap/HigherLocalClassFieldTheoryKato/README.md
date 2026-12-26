# Roadmap: higher local class field theory — Kato's cohomological theory

**Summary.** Kato's class field theory describes the abelian extensions of an `n`-dimensional
local field `F` through the Milnor K-group `K_n(F)` by Galois cohomology. It covers every such
field: equal or mixed characteristic, any residue characteristics along the chain
`F = K_n, …, K_0 = 𝔽_q`, and every prime, `p = 2` included. Its cohomology groups are Kato's
groups `H^q(k)`: Galois cohomology of `ℚ/ℤ(q − 1)` away from the characteristic, and, in
characteristic `p`, groups built from Witt vectors and logarithmic differentials, with
`H^1(k)` the characters of `Gal(k^ab/k)` and `H^2(k)` the Brauer group.

The main objects are the groups `H^q(k)` with their product `{w, a}` by Milnor K-groups; Kato's
residue theorem, which computes the cohomology of a complete discretely valued field from that of
its residue field; the invariant `inv_F : H^{n+1}(F) ≅ ℚ/ℤ` of an `n`-dimensional local field;
the reciprocity map `Ψ_F : K_n(F) → Gal(F^ab/F)`, characterized by
`χ(Ψ_F(α)) = inv_F{χ, α}`; and Kato's categories `F_n` of iterated ind- and pro-objects, in which
`F` is a ring object, and which say when a subgroup of `K_q(F)` is open and when a character is
continuous. The headline theorems are: `H^q(F) = 0` for `q > n + 1` and `inv_F` is an
isomorphism; the isomorphism theorem `K_n(F)/N_{L/F}K_n(L) ≅ Gal(L/F)` for every finite abelian
`L/F`; the openness of norm groups of cohomology classes; Kato's duality, that `H^r(F)` is the
group of continuous characters of finite order of `K_{n+1−r}(F)` for `0 ≤ r ≤ n + 1`; and the
existence theorem, that `L ↦ N_{L/F}K_n(L)` is a bijection from the finite abelian extensions of
`F` to the open subgroups of finite index of `K_n(F)`. "Open" and "continuous" are Kato's notions
throughout; they are not the topologies of HigherLocalClassFieldTheoryFesenko.

HigherLocalClassFieldTheoryFoundations supplies higher local fields, their finite and purely
unramified extensions, the degree map and Bloch and Kato's graded quotients of `K_q(F)/p`.
HigherLocalClassFieldTheoryFesenko builds Fesenko's topological theory on the same foundations;
in mixed characteristic with `p = 2` and `n ≥ 2` it does not reach class field theory, and this
roadmap is the class field theory of those fields. K2SymbolsBrauer supplies Milnor K-theory,
residues and Kato's norm, and KTheoryFiniteLocalFields the norm residue isomorphism and the
differential symbol. ProfiniteCohomology supplies cup products and corestriction, and
ClassFieldTheory the local invariant and the Artin map, with which `inv_F` and `Ψ_F` agree in
dimension one.

Layer 0 defines Kato's groups and their products. Layer 1 computes the cohomology of complete
discretely valued fields: the graded quotients of `K_q/p`, the residue theorem, the invariant
and Kato's filtration with its graded pairing. Layer 2 defines the reciprocity map and proves the
isomorphism theorem. Layer 3 builds the categories `F_n`, the ring object of a higher local
field, additive duality, and Kato's openness and continuity. Layer 4 proves that norm groups of
cohomology classes are open. Layer 5 proves Kato's duality and the existence theorem.

## Conventions

- **Fields.** Fields are `F : Type`. An `n`-dimensional local field is a field with
  `IsHigherLocalField n F` (HigherLocalClassFieldTheoryFoundations §0.1), with chain
  `F = K_n, K_{n−1}, …, K_0`, `q = |K_0|` and `p = char K_0`. No hypothesis on the
  characteristics along the chain is made anywhere in this roadmap.
- **Milnor K-groups** are those of K2SymbolsBrauer §5.4, `{a_1, …, a_r}` a symbol, `K_r(k)/m` the
  quotient; residues put the uniformizer last, `∂{u_1, …, u_{r−1}, π} = {ū_1, …, ū_{r−1}}`
  (K2SymbolsBrauer §9.11); `N_{L/F}` is Kato's norm (K2SymbolsBrauer §10.24).
- **Twists.** For `m` invertible in `k`, `ℤ/m(j)` is the `G_k`-module `μ_m^{⊗j}` for `j ≥ 0` and
  its `ℤ/m`-dual for `j < 0` (EtaleCohomologyFoundations §F.0.3, read on `Spec k` as a Galois
  module through SchemeAndStackFoundations §2.15). For `m ∣ m'` the inclusion
  `ℤ/m(j) → ℤ/m'(j)` is `(ℤ/m → ℤ/m', 1 ↦ m'/m)` tensored with
  `Ẑ'(j) = lim_m μ_m^{⊗j}`; for `j = 1` it is `μ_m ⊆ μ_{m'}`. `ℚ/ℤ(j)` is the colimit.
  Galois cohomology is continuous cohomology of `G_k = Gal(k^sep/k)` with discrete coefficients
  (ProfiniteCohomology Layer 10).
- **Kato's groups.** `H^q_m(k)` is defined in §0.1, and
  `H^q(k) = colim_m H^q_m(k)`, `m` running over the positive integers ordered by divisibility.
  For `q ≥ 1`, `H^q_m(k)` is the `m`-torsion of `H^q(k)` (§0.4). In Lean the `p`-part `H^q_{p^i}(k)`
  of §0.1, `q ≥ 1`, is `KatoHp p i (q − 1) k`.
- **Products put the class first.** `{w, a} ∈ H^{q+r}_m(k)` for `w ∈ H^q_m(k)` and
  `a ∈ K_r(k)` (§0.2), and `{w, a_1, …, a_r} = {w, {a_1, …, a_r}}`. This matches the
  HigherLocalClassFieldTheoryFesenko convention that pairings put the Kummer or Artin–Schreier–Witt
  entry first.
- **Normalization of the invariant.** `inv_{𝔽_q} : H^1(𝔽_q) ≅ ℚ/ℤ` is `χ ↦ χ(Frob)` for the
  arithmetic Frobenius `x ↦ x^q`. For `F` of dimension `n ≥ 1` with residue field `k`,
  `inv_F({i_F^k(b), π}) = inv_k(b)` for `b ∈ H^n(k)` and any uniformizer `π` (§1.4).
- **Reciprocity.** `Ψ_F(α)` is the element of `Gal(F^ab/F)` with `χ(Ψ_F(α)) = inv_F{χ, α}` for
  every `χ ∈ H^1(F) = Hom_cont(G_F, ℚ/ℤ)` (§2.1). With the normalization above,
  `Ψ_F{t_1, …, t_n}` acts on the purely unramified extension `F^pur` as `Frob_F`, as in
  HigherLocalClassFieldTheoryFesenko and ClassFieldTheory Conventions C.6.
- **Openness is Kato's.** "Open subgroup" of `K_q(F)` and "continuous character" mean the
  notions of §3.4, defined through the categories `F_n`. They are never read through the
  topologies of HigherLocalClassFieldTheoryFesenko Layers 1–2.
- **Ind- and pro-objects stay in one universe.** `F_0` is the category of finite sets in `Type`
  (Mathlib `FintypeCat`), and `F_{n+1} = ind(pro(F_n))` is built from directed systems indexed by
  directed types in `Type`, with morphisms given by the usual limit–colimit formula (§3.1). So every
  `F_n` has objects in `Type 1` and morphisms in `Type`, and `F_n` is a full subcategory of
  `F_{n+1}`. A morphism "of `F_∞`" between objects of `F_n` is a morphism of `F_n`.

## Layer 0: Kato's groups `H^q`

### 0.1 Definition

[Kato 2000, §0 and Definition 9; Kurihara 2000, §5.1]. Let `k` be a field and `m ≥ 1`.

- If `m` is invertible in `k`, `H^q_m(k) = H^q(k, ℤ/m(q − 1))`, for every `q ≥ 0`.
- If `char k = p > 0` and `m = m'p^i` with `p ∤ m'`, `H^q_m(k) = H^q_{m'}(k) ⊕ H^q_{p^i}(k)`,
  where `H^0_{p^i}(k) = 0` and, for `q ≥ 1`,
  `H^q_{p^i}(k) = W_i(k) ⊗_ℤ (kˣ)^{⊗(q−1)} / J`.
  Here `W_i(k)` is the ring of `p`-typical Witt vectors of length `i` (Mathlib
  `TruncatedWittVector p i k`), the tensor powers are of `kˣ` as a `ℤ`-module, and `J` is
  generated by:
  - `w ⊗ b_1 ⊗ ⋯ ⊗ b_{q−1}` with `b_j = b_l` for some `j ≠ l`;
  - `V^s[a] ⊗ a ⊗ b_2 ⊗ ⋯ ⊗ b_{q−1}` for `0 ≤ s < i` and `a ∈ kˣ`, where `V^s[a]` is the Witt
    vector with `a` in position `s` and `0` elsewhere;
  - `(F − 1)(w) ⊗ b_1 ⊗ ⋯ ⊗ b_{q−1}`, `F` the Witt vector Frobenius.

  The class of `w ⊗ b_1 ⊗ ⋯ ⊗ b_{q−1}` is written `[w, b_1, …, b_{q−1}]`.
- For `m ∣ m'` the transition map `H^q_m(k) → H^q_{m'}(k)` is induced by
  `ℤ/m(q − 1) → ℤ/m'(q − 1)` on the prime-to-`p` part and by `V^{i'−i} : W_i(k) → W_{i'}(k)` on
  the `p`-part, for `p^i ∣ m`, `p^{i'} ∣ m'`.

`H^q(k) = colim_m H^q_m(k)`, and `H^q(k)` is the direct sum over primes `ℓ` of its `ℓ`-primary
parts `H^q(k, ℚ_ℓ/ℤ_ℓ(q − 1))`. Targets: the three relation families are stable under the
transition maps, and the colimit is a torsion abelian group with these `ℓ`-parts.

**Checks.**

- `k = 𝔽_q`, `q = p^f`: `H^1_p(𝔽_q) = 𝔽_q/(F − 1)𝔽_q ≅ ℤ/p` through `Tr_{𝔽_q/𝔽_p}`, and
  `H^2_p(𝔽_q) = 0`, since `𝔽_q ⊗_ℤ 𝔽_qˣ = 0`: the second factor has order prime to `p`.
- `H^1_{p^i}(k) = W_i(k)/(F − 1)W_i(k)` for every `k` of characteristic `p`, through
  `[w] ↦ w` (`exists_katoHp_zero_equiv` in `Suggested.lean`).

*Needs:* ProfiniteCohomology Layer 10; EtaleCohomologyFoundations §F.0.3;
SchemeAndStackFoundations §2.15; Mathlib `WittVector`, `TruncatedWittVector`, `TensorProduct`.

### 0.2 Products with Milnor K-groups

[Kato 2000, §4.2; Kato 1980, §3.1, as cited there]. `⊕_q H^q_m(k)` is a right graded module over
`⊕_r K_r(k)`:

- for `m` invertible in `k`, `{w, a} = w ∪ h(a)`, where `h : K_r(k)/m → H^r(k, ℤ/m(r))` is the
  Galois symbol (KTheoryFiniteLocalFields §3.0a), `∪` the cup product (ProfiniteCohomology
  Layer 12) and `ℤ/m(q − 1) ⊗ ℤ/m(r) ≅ ℤ/m(q + r − 1)`;
- for the `p`-part in characteristic `p`,
  `{[w, b_1, …, b_{q−1}], {a_1, …, a_r}} = [w, b_1, …, b_{q−1}, a_1, …, a_r]`.

The targets are that the second formula is well defined, which includes the Steinberg relation:
`[w, …, a, 1 − a, …] = 0`; that both are compatible with the transition maps, so `H^*(k)` is a
right `K_*(k)`-module; and that `{w, a} = 0` when `a ∈ mK_r(k)` and `w ∈ H^q_m(k)`.

**Checks.**

- For `char k = p` and `w ∈ W_1(k) = k`, `{[w], a}` for `a ∈ kˣ` is the class in
  `H^2_p(k) ⊆ Br(k)` of the cyclic algebra of the Artin–Schreier extension `y^p − y = w` and `a`
  (§0.3).

*Needs:* §0.1; KTheoryFiniteLocalFields §3.0a; ProfiniteCohomology Layer 12; K2SymbolsBrauer
§5.4.

### 0.3 Low degrees and the logarithmic description

[Kurihara 2000, §5.1; Kato 2000, proof of Lemma 21]. For every field `k`:

- `H^1(k) = Hom_cont(G_k, ℚ/ℤ)`. Away from `p` this is the definition; for the `p`-part in
  characteristic `p`, `H^1_{p^i}(k) = W_i(k)/(F − 1) ≅ Hom_cont(G_k, ℤ/p^i)` by
  Artin–Schreier–Witt theory (FunctionFieldArithmetic §3.1).
- `H^2(k) ≅ Br(k)`: on `m`-torsion for `m` invertible, by the Kummer sequence and Hilbert 90
  (ProfiniteCohomology Layer 9); on the `p`-part in characteristic `p`, by the logarithmic
  description below and the sequence `0 → (k^sep)ˣ →(p^i) (k^sep)ˣ → (k^sep)ˣ/p^i → 0`. The
  composite with `TauCeti.ClassFieldTheory.brauerGroupEquivBr` sends `{χ, a}`, for
  `χ ∈ H^1(k)` and `a ∈ kˣ`, to the class of the cyclic algebra `(χ, a)`.
- **The logarithmic description.** In characteristic `p`, for `q ≥ 1`,
  `H^q_{p^i}(k) ≅ H^1(k, W_iΩ^{q−1}_{k^sep, log})`, with the logarithmic de Rham–Witt sheaf of
  CrystallineCohomology §CR.4.8 on the étale site of `k`, read as a Galois module, sending
  `[w, b_1, …, b_{q−1}]` to the image of `w` under the Artin–Schreier–Witt boundary, cupped with
  `dlog[b_1] ∧ ⋯ ∧ dlog[b_{q−1}]`.
- **The differential presentation.** In characteristic `p`, for `q ≥ 1`, with `Ω^j_k` the
  `j`-th exterior power of Mathlib's `KaehlerDifferential` of `k` over `𝔽_p` (zero for `j < 0`)
  and `F − 1 : Ω^{q−1}_k → Ω^{q−1}_k/dΩ^{q−2}_k` the map
  `x·dlog b_1 ∧ ⋯ ∧ dlog b_{q−1} ↦ (x^p − x)·dlog b_1 ∧ ⋯ ∧ dlog b_{q−1}` (well defined, the
  inverse Cartier operator of KTheoryFiniteLocalFields §3.0 minus the identity),
  `[x, b_1, …, b_{q−1}] ↦ x·dlog b_1 ∧ ⋯ ∧ dlog b_{q−1}`, `x ∈ W_1(k) = k`, is an isomorphism
  `H^q_p(k) ≅ Ω^{q−1}_k/((F − 1)Ω^{q−1}_k + dΩ^{q−2}_k)` [Kato 2000, Definition 9 with `i = 1`,
  where `C^·_1 = Ω^·`]. Its inverse composed with the projection is written
  `δ = δ_k : Ω^{q−1}_k → H^q_p(k)` [Kato 2000, Definition 14 (1)]. For `p = 2` the target is
  the group `H₂^q(k)` of QuadraticFormInvariantsPartII §3.1, with the same `℘ = F − 1`; the
  isomorphism of this item identifies the two definitions, and the products of §0.2 agree with
  that section's symbols.
- **Kato's presentation by characters.** In characteristic `p`,
  `H^q_{p^i}(k) ≅ (H^1_{p^i}(k) ⊗ (kˣ)^{⊗(q−1)})/J'`, where `J'` is generated by
  `χ ⊗ a_1 ⊗ ⋯ ⊗ a_{q−1}` with `a_j = a_l` for some `j ≠ l`, or with some `a_j` a norm from the
  cyclic extension cut out by `χ` [Kato 1980, §2.2, Corollary 4 to Proposition 2, as cited in
  Kato 2000, proof of Lemma 21].

**Checks.**

- For `k = 𝔽_q((t))` and `χ` unramified of order `d`, `{χ, t}` is the cyclic algebra of the
  unramified extension of degree `d` with `t`, of invariant `χ(Frob)` (ClassFieldTheory §5.1).

- `q = 1`: the differential presentation is `H^1_p(k) = k/(F − 1)k`, the Artin–Schreier group.
  For `k = 𝔽_p(t)` and `q = 2`, `δ(dt) = δ(t·dlog t) = [t, t] = 0` by the second relation of
  §0.1 (`s = 0`, `a = t`), and `dt = d(t)` is exact, as the presentation requires.

*Needs:* §§0.1–0.2; FunctionFieldArithmetic §3.1; ProfiniteCohomology Layer 9;
CrystallineCohomology §CR.4.8; KTheoryFiniteLocalFields §3.0; ClassFieldTheory §5.1;
QuadraticFormInvariantsPartII §3.1; Mathlib `KaehlerDifferential`, `exteriorPower`;
Tau Ceti `TauCeti.ClassFieldTheory.brauerGroupEquivBr`.

### 0.4 Functoriality, torsion and the `p`-dimension

[Kato 1982, §1; Kato 2000, proof of Proposition 1; Kurihara 2000, §5.2]. Let `k` be a field.

- **Restriction.** For every field extension `k ⊆ k'`, `res : H^q_m(k) → H^q_m(k')`: on the
  part prime to `p` the pullback along `G_{k'} → G_k`, on the `p`-part in characteristic `p`
  the map `[w, b_1, …, b_{q−1}] ↦ [w, b_1, …, b_{q−1}]` induced by `W_i(k) → W_i(k')` and
  `kˣ → k'ˣ`. It is functorial, compatible with the transition maps, and
  `res{w, a} = {res w, res a}`. For `k'/k` purely inseparable, `G_{k'} = G_k` and `res` is an
  isomorphism on the part prime to `p`.
- **Corestriction.** For finite `k'/k`, `cor : H^q_m(k') → H^q_m(k)` is
  `cor_{k_s/k} ∘ cor_{k'/k_s}`, `k_s` the separable closure of `k` in `k'`:
  - for `k'/k` separable, the corestriction of ProfiniteCohomology §10.5 for the open subgroup
    `G_{k'} ⊆ G_k`: on the part prime to `p` directly, and on the `p`-part through the
    logarithmic description of §0.3, the `G_k`-module `W_iΩ^{q−1}_{k^sep,log}` being the same for
    `k` and `k'`;
  - for `k'/k` purely inseparable, where `G_{k'} = G_k` and §10.5 would give the separable degree
    `1` rather than `[k' : k]`: on the part prime to `p`, `[k' : k]` times the inverse of `res`;
    on the `p`-part, the map induced, through the logarithmic description, by the
    `G_k`-equivariant norm `W_iΩ^{q−1}_{k'^sep,log} → W_iΩ^{q−1}_{k^sep,log}`, that is Kato's norm
    `K_{q−1}(k'^sep)/p^i → K_{q−1}(k^sep)/p^i` (K2SymbolsBrauer §10.24) transported by the
    logarithmic extension of the differential symbol (KTheoryFiniteLocalFields §3.0), with
    `k'^sep = k' ⊗_k k^sep`.

  Targets, for every finite `k'/k`: `cor ∘ res = [k' : k]` and the projection formula
  `cor{res w, a'} = {w, N_{k'/k}a'}` for `a' ∈ K_r(k')`; in particular `{w, N_{k'/k}a'} = 0`
  when `res w = 0`. For `k'/k` Galois, `Gal(k'/k)` acts and `res ∘ cor` is the norm of the
  action. On the `p`-part of a purely inseparable step, the projection formula is
  `cor{res χ, b'} = {χ, N_{k'/k}b'}` for `χ ∈ H^1_{p^i}(k)` and `b' ∈ K_{q−1}(k')`, from the
  construction and the presentation by characters (§0.3), together with the projection formula
  for Kato's norm and `N_{k'/k} ∘ res = [k' : k]` on Milnor K-groups.
- **Torsion.** For `q ≥ 1`, the transition maps are injective and `H^q_m(k)` is the `m`-torsion
  of `H^q(k)`. In characteristic `p` this is the exact sequence
  `0 → H^q_{p^i}(k) → H^q_{p^{i+j}}(k) → H^q_{p^j}(k)` [Kato 1982, cited as [11] in Kato 2000].
- **The `p`-dimension.** If `char k = p` and `[k : k^p] = p^d`, then `H^q_{p^i}(k) = 0` for
  `q > d + 1`: for `i = 1` by the differential presentation of §0.3, since then
  `Ω^{q−1}_k = 0`, and for every `i` by the exact sequence of the previous item; and `K_r(k)`
  is `p`-divisible for `r > d` by the differential symbol (KTheoryFiniteLocalFields §3.0).
- **Coprime descent.** For `k'/k` finite of degree prime to `ℓ`, `res` is injective on the
  `ℓ`-primary part, by `cor ∘ res = [k' : k]`.

**Checks.**

- For a finite field, `H^q(𝔽_q) = 0` for `q ≥ 2`: away from `p` because `cd G_{𝔽_q} = 1`, at `p`
  because `[𝔽_q : 𝔽_q^p] = 1`.

*Needs:* §§0.1–0.3; ProfiniteCohomology §10.5; K2SymbolsBrauer §10.24; KTheoryFiniteLocalFields
§§3.0–3.0a; DerivedDeRhamCohomology §0.23.

### Examples

For `k = 𝔽_p`, `H^1(𝔽_p) = ℚ/ℤ` through `χ ↦ χ(Frob)`, and the class `[1] ∈ H^1_p(𝔽_p)` is the
character of `y^p − y = 1`, with value `1/p` on Frobenius.

### Dependencies

ProfiniteCohomology Layers 9, 10, 12; KTheoryFiniteLocalFields §§3.0–3.0a;
FunctionFieldArithmetic §3.1; CrystallineCohomology §CR.4.8.

## Layer 1: complete discrete valuation fields

From here on `K` is a complete discrete valuation field with valuation ring `𝒪_K`, maximal ideal
`𝔪_K`, uniformizer `π` and residue field `k`; `K_ur` is its maximal unramified extension, with
`Gal(K_ur/K) ≅ G_k` (LocalFieldsRamificationPartII §2.2).

### 1.1 Graded quotients of `K_q(K)/p`

[Kato 2000, Lemma 8, Definition 12 and §5.1, items (1)–(5); Bloch–Kato 1986, §§4–5; Kato 1982].
Let `char k = p`, `e = v_K(p)` (`e = ∞` if `char K = p`), `e' = ep/(p − 1)`, and
`k_q(K) = K_q(K)/p`. `U^0 = k_q(K)`, and for `m ≥ 1`, `U^m` is the image of the subgroup
generated by `{1 + π^m x, y_1, …, y_{q−1}}`, `x ∈ 𝒪_K`, `y_j ∈ Kˣ`. Through
`(x, y) ↦ ρ^q_m(x) + {ρ^{q−1}_m(y), π}`, with `ρ^q_m(x dy_1/y_1 ∧ ⋯ ∧ dy_{q−1}/y_{q−1})` the
class of `{1 + π^m x̃, ỹ_1, …, ỹ_{q−1}}`, and with `ρ^q_0` the class of the lifted symbol:

1. `U^0/U^1 ≅ k_q(k) ⊕ k_{q−1}(k)`;
2. `U^m/U^{m+1} ≅ Ω^{q−1}_k` for `0 < m < e'`, `p ∤ m`;
3. `U^m/U^{m+1} ≅ Ω^{q−1}_k/Z^{q−1}_1 ⊕ Ω^{q−2}_k/Z^{q−2}_1` for `0 < m < e'`, `p ∣ m`,
   `Z_1 = ker d`;
4. if `char K = 0` and `e'` is an integer,
   `U^{e'}/U^{e'+1} ≅ Ω^{q−1}_k/D_a ⊕ Ω^{q−2}_k/D_a`, `a` the residue of `pπ^{−e}` and `D_a`
   generated by `dΩ` and the forms `(x^p + ax) dy_1/y_1 ∧ ⋯`;
5. `U^m = 0` for `m > e'`.

In mixed characteristic, the filtration, the surjective maps `ρ`, (1) and (5) are
HigherLocalClassFieldTheoryFoundations §2.1 for every residue field, and (2)–(3) are
HigherLocalClassFieldTheoryFoundations §2.3 when `k` is the residue field of a higher local field.
This section owns (4) as an isomorphism; (2)–(3) in mixed characteristic for every other residue
field (such as the separably closed residue field of `K̂_ur` in §1.2, and the fields with
`[k : k^p]` finite of §§1.5 and 4.4), by the limit argument of [Bloch–Kato 1986, §5, proof of
(5.2)], which reduces injectivity of `ρ_m` to residue fields finitely generated over `𝔽_p`, and
by embedding such a field `k`, of transcendence degree `d` with a separating transcendence basis
`t_1, …, t_d`, into a finite separable extension `k''` of `𝔽_p((t_1))⋯((t_d))`, which keeps the
`p`-basis, so that `Ω_k → Ω_{k''}` and `Ω_k/Z_1 → Ω_{k''}/Z_1` are injective, and `K` into a
complete discretely valued field `K'' ⊇ K` with uniformizer `π` and residue field `k''`, which
exists by the residue-field extension below, a
`(d + 1)`-dimensional local field to which HigherLocalClassFieldTheoryFoundations §2.3 applies;
and the case `char K = p`, where `k_q(K) ≅ ν_K(q) ⊆ Ω^q_K` by the differential symbol
(KTheoryFiniteLocalFields §3.0) and the computation is one of differential forms on
`K = k((π))`. Surjectivity of each `ρ` is symbol calculus [Kato 2000, Lemma 8 (1), (3)].

**Extension of the residue field.** A target of this section: for a complete discretely valued
field `K` with residue field `k` and any field extension `k''/k`, there is a complete discretely
valued field `K'' ⊇ K` with `e(K''|K) = 1`, so that a uniformizer of `K` is one of `K''`, and
residue field `k''` over `k`. [Matsumura, *Commutative Ring Theory*, Theorem 29.1] gives a
discrete valuation ring `B ⊇ 𝒪_K` whose maximal ideal is `π B` and whose residue field is `k''`
over `k`; `K''` is the fraction field of the completion of `B`.

**Checks.**

- `char K = p`, `q = 1`: `U^m/U^{m+1}` is `k` for `p ∤ m` and `k/k^p` for `p ∣ m`, the
  classical structure of `U^{(m)}Kˣᵖ/U^{(m+1)}Kˣᵖ`.
- If `[k : k^p] = p^d` and `q = d + 2`, then `Ω^{d+1}_k = 0` and `Z^d_1 = Ω^d_k`, so every graded
  piece below `e'` vanishes and `k_{d+2}(K) = U^{e'}`. For `K` a `(d + 1)`-dimensional local field
  of mixed characteristic with `μ_p ⊂ K` this group has order `p` [Kurihara 2000, §5.2].

*Needs:* HigherLocalClassFieldTheoryFoundations §§0.4–0.5, 2.1, 2.3; KTheoryFiniteLocalFields §3.0;
K2SymbolsBrauer §§5.4, 10.25;
DerivedDeRhamCohomology §0.23.

### 1.2 Kato's residue theorem

[Kato 1982, Theorem 3; Kurihara 2000, §5.1]. The map `i_K^k : H^q(k) → H^q(K)` is: on the part
prime to `char k`, inflation along `G_K → Gal(K_ur/K) = G_k`; if `char K = p`, on the `p`-part,
`[w, b_1, …, b_{q−1}] ↦ [w̃, b̃_1, …, b̃_{q−1}]` for lifts `w̃ ∈ W_i(𝒪_K)` of `w` and
`b̃_j ∈ 𝒪_Kˣ` of `b_j`; in mixed characteristic `(0, p)`, on the `p`-part,
`[w, b_1, …, b_{q−1}] ↦ {ι(w), b̃_1, …, b̃_{q−1}}`, where `ι : W_i(k) → H^1(k, ℤ/p^i) →
H^1(K, ℤ/p^i)` is Artin–Schreier–Witt theory followed by inflation and `b̃_j` lift `b_j`.
Targets:

- `i_K^k` is well defined, independent of the lifts (in characteristic `p` because
  `W_i(𝔪_K) ⊆ (F − 1)W_i(𝔪_K)` by completeness, and `[w̃, 1 + 𝔪_K, …] = 0`), and a
  homomorphism of right `K_*(𝒪_K)`-modules through `K_*(𝒪_K) → K_*(k)`;
- **the residue theorem**: `i = (i_K^k, {i_K^k(·), π}) : H^q(k) ⊕ H^{q−1}(k) → H^q(K)` is
  bijective on the part prime to `char k`; if `char k = p`, it is injective on the `p`-part with
  image the `p`-part of `ker(H^q(K) → H^q(K_ur))`;
- the exact sequence of [Kato 2000, Lemma 11 (1)],
  `0 → H^q_m(k) → H^q_{m,ur}(K) → H^{q−1}_m(k) → 0`, `H^q_{m,ur}(K) = ker(H^q_m(K) → H^q_m(K_ur))`,
  on the `char k`-primary part for every `q ≥ 1` and on the part prime to `char k` for `q ≥ 2`,
  where `H^q_m(K_ur) = 0` because `cd_ℓ G_{K_ur} ≤ 1` for `ℓ ≠ char k`, so that
  `H^q_{m,ur}(K) = H^q_m(K)`. For `q = 1` and `m` prime to `char k` it fails:
  `H^1_{m,ur}(K) = i_K^k(H^1_m(k))` is the first summand of
  `H^1_m(K) ≅ H^1_m(k) ⊕ H^0_m(k)`, and the second summand, the tame characters, is ramified.
  [Kato 2000, Lemma 11 (1)] states the sequence for every `q ≥ 1`;
- **the top degree**: if `char k = p` and `[k : k^p] = p^{d−1}`, then `H^{d+1}(K_ur)` has no
  `p`-torsion, so `i` is onto in degree `d + 1` and `H^{d+1}(K) ≅ H^{d+1}(k) ⊕ H^d(k)`
  [Kurihara 2000, §5.1, Corollary]. In mixed characteristic this comes from §1.1 (4)–(5) over
  the completion `K̂_ur` of `K_ur`, whose residue field is separably closed, transported to
  `K_ur` by §1.3, and the norm residue isomorphism.

**Checks.**

- `K = ℚ_p`, `q = 2`: `H^2(ℚ_p) ≅ H^2(𝔽_p) ⊕ H^1(𝔽_p) = 0 ⊕ ℚ/ℤ`, the classical
  `Br(ℚ_p) ≅ ℚ/ℤ`.
- The residue theorem does not say `H^q(K) = H^q(k) ⊕ H^{q−1}(k)` on the `p`-part: for
  `K = 𝔽_p((t))`, `q = 1`, the Artin–Schreier character of `y^p − y = t^{−1}` is ramified, not in
  the image.

*Needs:* §§0.1–0.4, §§1.1, 1.3; LocalFieldsRamificationPartII §2.2; FunctionFieldArithmetic §3.1;
KTheoryFiniteLocalFields §3.0a.

### 1.3 Henselian fields and completion

[Kato 2000, Lemma 21]. For a henselian discrete valuation field `K` with completion `K̂`,
`H^r_m(K) → H^r_m(K̂)` is an isomorphism for every `r` and `m`: away from the characteristic
through `G_{K̂} ≅ G_K`, and for `m = p^i` in characteristic `p` through Kato's presentation by
characters (§0.3) and `Kˣ/(1 + 𝔪_K^n) ≅ K̂ˣ/(1 + 𝔪_{K̂}^n)`, `1 + 𝔪^n` lying in the norm groups
of cyclic extensions for large `n`.

*Needs:* §0.3; LocalFieldsRamificationPartII §1.2.

### 1.4 The invariant of a higher local field

[Kato 1980, §3, Proposition 1, as cited in Kato 2000, §5; Kurihara 2000, §5.2]. Let `F` be an
`n`-dimensional local field. Then `H^q(F) = 0` for `q > n + 1`, and there is a unique isomorphism
`inv_F : H^{n+1}(F) ≅ ℚ/ℤ` with `inv_{𝔽_q}(χ) = χ(Frob)` for `n = 0` and
`inv_F({i_F^k(b), π}) = inv_k(b)` for `n ≥ 1`, `k = K_{n−1}`, `b ∈ H^n(k)`, `π` any uniformizer.
By induction on `n` with §1.2: `H^{n+1}(K_{n−1}) = 0`, so `i` restricts to
`H^n(K_{n−1}) ≅ H^{n+1}(F)`, and the value does not depend on `π` since
`{i(b), u} = i{b, ū} ∈ i(H^{n+1}(K_{n−1})) = 0` for units `u`. When `char K_{n−1} = 0`, every
part is prime to the residue characteristic and §1.2 applies whole. Targets:

- `inv_L ∘ res_{L/F} = [L : F] · inv_F` for every finite `L/F`, and `inv_F ∘ cor_{L/F} = inv_L`
  for finite separable `L/F` (§0.4);
- for `n = 1`, `inv_F` is `TauCeti.ClassFieldTheory.invMap` under `H^2(F) ≅ Br F` (§0.3): every
  class is `{χ, π}` with `χ` unramified [Serre, *Local Fields*, XII §3], and both give
  `χ(Frob)`.

**Checks.**

- For every system of local parameters `t_1, …, t_n` and every `χ ∈ H^1(F)` that is purely
  unramified (inflated from `G_{K_0}`), `inv_F{χ, t_1, …, t_n} = χ(Frob_F)`: induct with
  `π = t_n` and `{χ, t_1, …, t_{n−1}} = i{χ̄, t̄_1, …, t̄_{n−1}}`.
- `F = 𝔽_p((t₁))((t₂))`: `inv_F[1, t_1, t_2] = 1/p`, and `[1, t_2, t_1]` has invariant `−1/p`.
- `F = 𝔽_q((t))`, `n = 1`: `H^3(F) = 0`, on the `p`-part by §0.4 since `[F : F^p] = p`, and
  away from `p` by the residue theorem of §1.2, `H^3(F) ≅ H^3(𝔽_q) ⊕ H^2(𝔽_q) = 0` (§0.4).

*Needs:* §§1.2–1.3, §0.4; HigherLocalClassFieldTheoryFoundations §0.1; ClassFieldTheory §5.1;
Tau Ceti `TauCeti.ClassFieldTheory.invMap`.

### 1.5 Kato's filtration and the graded pairing

[Kato 2000, Definition 14, Remark and Lemma 22]. Let `char k = p`, `r ≥ 1`. The subgroups
`T_i H^r_p(K)`, `i ≥ 0`: if `char K = p`, generated by
`δ(x dy_1/y_1 ∧ ⋯ ∧ dy_{r−1}/y_{r−1})` with `v_K(x) ≥ −i`, `δ = δ_K : Ω^{r−1}_K → H^r_p(K)` the
map of the differential presentation (§0.3); if `char K = 0`, the preimage, under the injection `H^r_p(K) → H^r_p(L)`,
`L = K(ζ_p)`, of `U_j H^r_p(L)`, the image of `U^j k_r(L)` under the cohomological symbol, for
`j = (pe_K/(p − 1) − i)e(L|K)`, with `U_j H^r_p(L) = H^r_p(L)` for `j ≤ 0`. Targets:

- `T_i H^1_p(K)` is the group of characters whose cyclic extensions of degree `p` have
  ramification number at most `i`;
- for `[k : k^p] = p^{q+r−2}`, under the pairing `H^r_p(K) × k_q(K) → H^{q+r}_p(K) ≅
  H^{q+r−1}_p(k)` (§§1.2, 1.4), `T_i` annihilates `U^{i+1}` (§1.1);
- the graded pairings of [Lemma 22 (1)–(4)]: `T_0 = H^r_{p,ur}(K) ≅ H^r_p(k) ⊕ H^{r−1}_p(k)`
  pairs with `U^0/U^1` through the pairings of `k`; for `0 < i < e'`, `p ∤ i`,
  `T_i/T_{i−1} ≅ Ω^{r−1}_k` and the pairing with `U^i/U^{i+1} ≅ Ω^{q−1}_k` is
  `(w, v) ↦ δ(w ∧ v)`; for `p ∣ i`, `(w_1 ⊕ w_2, v_1 ⊕ v_2) ↦ δ(dw_1 ∧ v_2 + dw_2 ∧ v_1)`; at
  `i = e'`, through `ν_s(a, k) = ker(Ω^s_{k,d=0} → Ω^s_k, w ↦ C(w) + aw)`,
  `(w_1 ⊕ w_2, v_1 ⊕ v_2) ↦ δ(w_1 ∧ v_2 + w_2 ∧ v_1)`, `C` the Cartier operator.

In mixed characteristic the proof passes to `K(ζ_p)`, where the cohomological symbol
`K_r/p → H^r_p` is onto, and computes `K_r/p × K_q/p → K_{q+r}/p` there.

*Needs:* §0.3, §§1.1–1.2, §1.4; KTheoryFiniteLocalFields §§3.0–3.0a; DerivedDeRhamCohomology
§0.23.

### Examples

For `F = ℚ_2{{t}}`, `H^3(F) ≅ H^2(𝔽_2((t))) ≅ ℚ/ℤ`, and `inv_F{χ, t, 2} = χ(Frob)` for the
unramified characters `χ` (§1.4).

### Dependencies

Layer 0; HigherLocalClassFieldTheoryFoundations §§0.1, 2.1, 2.3; LocalFieldsRamificationPartII
§§1.2, 2.2.

## Layer 2: reciprocity

### 2.1 The reciprocity map

[Kurihara 2000, §5.2; Kato 1980, §3]. Let `F` be an `n`-dimensional local field. For finite
abelian `L/F`, `Ψ_{L/F} : K_n(F) → Gal(L/F)` is defined by `χ(Ψ_{L/F}(α)) = inv_F{χ, α}` for the
characters `χ` of `Gal(L/F)`, viewed in `H^1(F)`; this uses only duality for the finite abelian
group `Gal(L/F)`. The `Ψ_{L/F}` are compatible under restriction and define
`Ψ_F : K_n(F) → Gal(F^ab/F)` (Mathlib `Field.absoluteGaloisGroupAbelianization`). Targets:

- `Ψ_{L/F}` is a homomorphism and kills `N_{L/F}K_n(L)`, by the projection formula of §0.4 and
  `inv_F ∘ cor_{L/F} = inv_L`;
- **functoriality**: for finite separable `E/F`, `Ψ_F ∘ N_{E/F} = Ψ_E` followed by
  `Gal(E^ab/E) → Gal(F^ab/F)`; for `τ ∈ G_F`, `Ψ_{τE}(τα) = τΨ_E(α)τ^{−1}`;
- **normalization**: `Ψ_F(α)` acts on `F^pur` as `Frob_F^{v_F(α)}`, `v_F : K_n(F) → ℤ` the
  degree map (HigherLocalClassFieldTheoryFoundations §1.1), by the first Check of §1.4.

**Checks.**

- `Ψ_F{t_1, …, t_n}|_{F^pur} = Frob_F`, and for `n = 2`, `Ψ_F{t_2, t_1}|_{F^pur} = Frob_F^{−1}`.

*Needs:* §§0.4, 1.4; HigherLocalClassFieldTheoryFoundations §§0.3, 0.6, 1.1; K2SymbolsBrauer §§10.24, 10.26;
Mathlib `Field.absoluteGaloisGroupAbelianization`.

### 2.2 Norms in cyclic extensions of prime degree

[Kurihara 2000, §5.2; Kato 1979, §1; Kato 1980, p. 669; Kato 2000, Lemma 17; Serre, *Local Fields*,
V §3]. Let `K` be a complete discrete valuation field with residue field `k` of characteristic
`p`, and `L/K` cyclic of degree `p` with generator `σ`, not unramified. Either `L/K` is totally
ramified (case (i)), `h` a uniformizer of `L`, `f = 1`; or the residue extension is purely
inseparable of degree `p` (case (ii)), `h ∈ 𝒪_L` with residue outside `k`, `f = p`. Put
`a = σ(h)h^{−1} − 1`, `b = N_{L/K}(a)`, `t = v_K(b)`. Targets:

- `N(1 + x) ≡ 1 + N(x)` modulo `𝔪_K^{i+1}` for `x ∈ 𝔪_L^{i/f}`, `f ∣ i`, `1 ≤ i < t`;
- `N(1 + xa) ≡ 1 + (x^p − x)b` modulo `𝔪_K^{t+1}` for `x ∈ 𝒪_K`; in case (ii) also
  `N(1 + xh^r a) ≡ 1 + x^p N(h)^r b` for `p ∤ r`;
- `1 + 𝔪_K^{t+1} ⊆ N(1 + 𝔪_L^{t/f+1})`;
- for `[k : k^p] = p^{d−1}`, the surjection from `Ω^{d−1}_k/((F − 1)Ω^{d−1}_k + dΩ^{d−2}_k)`,
  which is `H^d_p(k)` by §0.3, to `K_d(K)/N_{L/K}K_d(L)`,
  `x dlog y_1 ∧ ⋯ ∧ dlog y_{d−1} ↦ {1 + x̃b, ỹ_1, …, ỹ_{d−1}}` in case (i), and the analogous map
  with `dlog N(h)` and `π` in case (ii).

**Checks.**

- `K = ℚ_2`, `L = ℚ_2(i)`, `h = 1 + i`: `a = (1 − i)/(1 + i) − 1 = −1 − i`, `b = N(a) = 2`,
  `t = 1`, and for `x ∈ ℤ_2`, `N(1 + xa) = (1 − x)^2 + x^2 = 1 + (x^2 − x)·2` exactly. Also
  `5 = N(1 + 2i) ∈ N(1 + 𝔪_L^2)`, as the third bullet requires of `1 + 4ℤ_2`.

*Needs:* §0.3, §1.1; HigherLocalClassFieldTheoryFoundations §0.5; K2SymbolsBrauer §10.24.

### 2.3 The isomorphism theorem

[Kato 1980, §3, Theorem 1; Kurihara 2000, §5.2]. For every `n`-dimensional local field `F` and
finite abelian `L/F`, `Ψ_{L/F}` induces an isomorphism `K_n(F)/N_{L/F}K_n(L) ≅ Gal(L/F)`.

- **Index.** For `L/F` cyclic of prime degree `ℓ`, `|K_n(F) : N_{L/F}K_n(L)| ≤ ℓ`. If `L/F` is
  unramified, `U^1K_n(F)` is a norm and the index is that of the residue fields, by induction on
  `n`; as `ℓK_n(F)` is a norm, it suffices to work modulo `ℓ`, with
  `K_n(F)/ℓ ≅ K_n(k)/ℓ ⊕ K_{n−1}(k)/ℓ` (K2SymbolsBrauer §§9.11, 9.17) for `ℓ ≠ char k` and
  `U^0/U^1 ≅ k_n(k) ⊕ k_{n−1}(k)` (§1.1 (1)) for `ℓ = char k`. If `L/F` is totally ramified
  and `ℓ ≠ char k`, likewise through `N_{L/F}π_L`. If `ℓ = p = char k`, by §2.2 and
  `H^n(k, ℤ/p(n − 1))` having order `p` (§1.4). For abelian `L/F`, the index is at most
  `[L : F]` by a tower of cyclic steps.
- **Surjectivity.** `Ψ_{L/F}` is onto when every nonzero character `χ` of `Gal(L/F)` has
  `{χ, α} ≠ 0` for some `α ∈ K_n(F)`; replacing `χ` by a multiple, `χ` has prime order `ℓ`. For
  `ℓ = p = char k` and `char F = 0`, adjoin `ζ_p` (degree prime to `p`, §0.4); then `χ` is
  Kummer, `a` its radicand, and `{a, x} ≠ 0` in `k_{n+1}(F) = U^{e'}k_{n+1}(F)`, which has order
  `p`, for some `x ∈ K_n(F)`, by the symbol computations of [Kurihara 2000, §5.2] in the cases
  `a ∉ U^1`, `a ∈ U^i ∖ U^{i+1}` with `p ∤ i` or `p ∣ i`, and `a ∈ U^{e'}`. For `ℓ ≠ char k`,
  through `K_{n+1}(F)/ℓ = K_n(k)/ℓ`; for `char F = p = ℓ`, by Artin–Schreier theory and the same
  computation.
- **Consequences.** For finite abelian `L, L'`, `L ⊆ L'` exactly when
  `N_{L'/F}K_n(L') ⊆ N_{L/F}K_n(L)`; `N_{LL'/F} = N_{L/F} ∩ N_{L'/F}`; and `Ψ_F(α)` is trivial on
  `L` exactly when `α ∈ N_{L/F}K_n(L)`.

**Checks.**

- `L = F_d` purely unramified: `N_{F_d/F}K_n(F_d) = v_F^{−1}(dℤ)`, and `{t_1, …, t_n}` generates
  the quotient.
- `F = ℚ_2{{t}}`, `L = F(√t)`: `{−t, x} = N_{L/F}{√t, x}` for every `x ∈ Fˣ` by the projection
  formula, and correspondingly `{χ, −t} = 0` in `H^2(F)` for the character `χ` of `L`, `−t` being
  a norm from `L`.

*Needs:* §§2.1–2.2, §§1.1, 1.4, §0.4; HigherLocalClassFieldTheoryFoundations §0.6; K2SymbolsBrauer §§9.11,
9.17; KTheoryFiniteLocalFields §3.0a; FunctionFieldArithmetic §3.1.

### 2.4 Dimension one

For `n = 1`, `Ψ_F(x) = TauCeti.ClassFieldTheory.artinMap F x` for `x ∈ Fˣ`, by the
characterization of the local Artin map (ClassFieldTheory §7.3): `Ψ_F` restricted to
`K_1(F) = Fˣ` is a homomorphism `Fˣ → G_F^ab` that sends every uniformizer `π` to a lift of
arithmetic Frobenius, as `Ψ_F(π)` acts on `F^pur` as `Frob_F^{v_F(π)} = Frob_F` (§2.1), and for
every finite abelian `L/F` it is trivial on `L` exactly on `N_{L/F}Lˣ` (§2.3).

**Checks.**

- For `F = ℚ_p`, `Ψ_F(p)` fixes `ℚ_p(μ_{p^∞})` and `Ψ_F(u)` acts on it through `u^{−1}` for
  `u ∈ ℤ_pˣ`, as `artinMap` does under Conventions C.6.

*Needs:* §§2.1, 2.3; ClassFieldTheory §7.3.

### Examples

On `F = ℚ_2{{t}}`, `Ψ_F{t, 2}` is `Frob_F` on `F^pur` and moves `√5`, and
`Ψ_F` maps `K_2(F)/N_{L/F}K_2(L)` onto `Gal(L/F)` for every quadratic `L/F`, including the
ramified ones, which HigherLocalClassFieldTheoryFesenko does not reach at `p = 2`.

### Dependencies

Layers 0–1; HigherLocalClassFieldTheoryFoundations §§0.3, 0.5, 0.6, 1.1; ClassFieldTheory §7.3.

## Layer 3: Kato's continuity

### 3.1 The categories `F_n`

[Kato 2000, §§0–1; Deligne 1966]. For a category `C` with objects in `Type 1` and morphisms in
`Type`, `ind(C)` has objects `(I, X)` with `I` a directed type in `Type` and `X : I ⥤ C`, and
morphisms `Hom((I, X), (J, Y)) = lim_i colim_j Hom(X_i, Y_j)`; `pro(C) = ind(Cᵒᵖ)ᵒᵖ`. `F_0` is
`FintypeCat`, `F_{n+1} = ind(pro(F_n))`, and the constant systems embed `F_n` fully in
`F_{n+1}`. Targets: these are categories in the stated universes; `ind(C)` has filtered
colimits of its objects indexed by types in `Type` and finite colimits when `C` does, dually for
`pro`; every `F_n` has finite limits; the embeddings are full and faithful; and for `C`
essentially small, `ind(C)` is equivalent to Mathlib's `CategoryTheory.Ind C` and `pro(C)` to the
`Pro` of AdicSpacesPartII §R0.19.9. The final object of `F_n` is the one-point set `e`, and
`[e, X]` is the set of points of `X`.

- **Fine and cofine objects** [Definition 1]: by induction on `n`, `X ∈ F_{n+1}` is fine (resp.
  cofine) when it is `"colim" X_λ`, `X_λ = "lim" X_{λμ}` with `X_{λμ}` fine (resp. cofine) and
  all `[e, X_λ] → [e, X_{λμ}]` onto (resp. all `[e, X_λ] → [e, X]` injective).
- **Lemma 1 (2)**: for `X` fine and `Y` cofine, two morphisms `X → Y` with the same map on points
  are equal.

**Checks.**

- A set `S`, as the object `"colim"` of its finite subsets of `ind(F_0) ⊆ F_1`, is fine and
  cofine, and `[e, S] = S`.

*Needs:* AdicSpacesPartII §R0.19.9; Mathlib `CategoryTheory.Ind`, `FintypeCat`.

### 3.2 Ring objects lifted along nilpotent thickenings

[Kato 2000, Proposition 2]. Let `C` have a final object and finite products, `R` a ring object
of `C` with `p R = 0` such that, through `x ↦ x^p`, `R` is a free module of finite rank over
itself, `R = [e, R]`, and `A` a ring with a nilpotent ideal `I`, `A/I = R`, with every
`I^i/I^{i+1}` free of finite rank over `R`. Then there is a ring object `A` with `j : A ≅ [e, A]`
and `θ : A → R` such that `[e, θ] ∘ j` is the projection `A → A/I = R`, and `[X, A]` is
formally étale over `A` with `[X, A]/I[X, A] ≅ [X, R]` for every `X`; the triple is unique up to
unique isomorphism; `A` is
isomorphic, as an object, to a finite power of `R`; and with finite limits in `C`, "free of
finite rank" can be weakened to "direct summand of a free module of finite rank". The
construction is `W_n([X, R]) ⊗_{W_n(R)} A`.

*Needs:* §3.1; Mathlib `WittVector`, `Algebra.FormallyEtale`.

### 3.3 The ring object of a higher local field

[Kato 2000, §1.2, Lemma 1 (1) and Lemma 2]. Let `F` be an `n`-dimensional local field. For each
`i` with `char K_{i−1} = 0`, fix a ring section `s_i : K_{i−1} → 𝒪_{K_i}` of the residue map. By
induction on `n` there is a ring object `𝐅` of `F_n` with `[e, 𝐅] = F`: `𝒪_F/𝔪^r` is the ring
object of `F_{n−1}` given by §3.2 if `char K_{n−1} = p`, and by
`X ↦ 𝒪_F/𝔪^r ⊗_{K_{n−1}} [X, 𝐊_{n−1}]` through `s_n` if `char K_{n−1} = 0`; `𝒪_F` is
`"lim" 𝒪_F/𝔪^r` in `pro(F_{n−1})`; and `𝐅` represents `X ↦ F ⊗_{𝒪_F} [X, 𝒪_F]`. `𝐅ˣ`
represents `X ↦ [X, 𝐅]ˣ`. Targets: the construction; that `𝐅^a × (𝐅ˣ)^b` is fine and cofine;
and that a change of sections `s_i` gives an isomorphic ring object, though not in general one
inducing the identity on points.

*Needs:* §§3.1–3.2; HigherLocalClassFieldTheoryFoundations §0.1.

### 3.4 Open subgroups and continuous characters

[Kato 2000, §0 and Lemma 2]. A subgroup `N ⊆ K_q(F)` is **open** if the symbol map
`(Fˣ)^q → K_q(F)/N` is the map on points of a morphism `(𝐅ˣ)^q → K_q(F)/N` of `F_n`, where the
set `K_q(F)/N` is an object of `ind(F_0)`. A homomorphism `φ : K_q(F) → ℚ/ℤ` is **continuous** if
`(x_1, …, x_q) ↦ φ{x_1, …, x_q}` is the map on points of such a morphism. Such morphisms are
unique (Lemma 1 (2)). Targets: openness of a subgroup of finite index and continuity of a
character of finite order do not depend on the sections `s_i` [Lemma 2]; the open subgroups are
closed under finite intersection and under enlargement; a character of finite order is
continuous exactly when its kernel is open. Proposed Lean names (declared nowhere yet):
`IsKatoOpen`, `IsKatoContinuous`.

**Checks.**

- For `n = 1` and `q = 1`, a subgroup of finite index of `Fˣ` is open in this sense exactly when
  it is open for the valuation topology.

*Needs:* §§3.1, 3.3; K2SymbolsBrauer §5.4.

### 3.5 Additive duality

[Kato 2000, §2, Definitions 2–3, Lemma 3 and Proposition 3]. For a category `C`, `C̃` is the full
subcategory of `ind(pro(C))` of objects `"colim"_j "lim"_i X(i, j)` with surjective transitions
in `i`, injective transitions in `j`, and cartesian and cocartesian squares; it is equivalent to
the corresponding subcategory of `pro(ind(C))`. `A_0` is the category of finite abelian groups
and `A_{n+1} = Ã_n`; `A_n` is a full subcategory of the abelian group objects of `F_n`. Targets:

- Pontryagin duality `D_n : A_nᵒᵖ ≅ A_n`, `D_0 = Hom(·, ℚ/ℤ)`, with `D ∘ D = id`;
- Lemma 3: for `ℚ/ℤ` in `ind(A_0)`, `[X, ℚ/ℤ] ≅ [e, D(X)]`, and `[X, D(Y)]` is the group of
  biadditive morphisms `X × Y → ℚ/ℤ`;
- Proposition 3: for a finite-dimensional `F`-vector space `V`, the object `𝐕` representing
  `X ↦ V ⊗_F [X, 𝐅]` lies in `A_n`; `[𝐅, ℚ/ℤ]` is one-dimensional over `F`, and a nonzero element
  gives `Hom_F(V, F) ≅ D(𝐕)`.

**Checks.**

- `A_1` contains the locally compact totally disconnected torsion groups with an open compact
  subgroup, such as `𝔽_p((t))`, and `D_1` is Pontryagin duality on them: `𝔽_p((t))` is self-dual
  through `(x, y) ↦ Res(xy dt) ∈ 𝔽_p ≅ (1/p)ℤ/ℤ`.

*Needs:* §§3.1, 3.3; Mathlib `PontryaginDual`.

### 3.6 Rings of `F`-valued morphisms

[Kato 2000, §3: Proposition 4, Lemmas 4–8, Definitions 4–5]. Targets:

- Proposition 4: for `A` complete for `π ≠ 0`, `R = A/π`, `B = A[π^{−1}]`, with `R` reduced
  with a ring section `R → A`, or `pR = 0` and `R` finite projective over itself through
  Frobenius, `Bˣ ≅ Aˣ × Γ(Spec R, ℤ)`;
- `lcf(X, S) = colim_I [X, I]` over finite `I ⊆ S`, and Lemma 5: `[X, 𝐅]` is reduced and
  `lcf(X, S) ≅ Γ(Spec [X, 𝐅], S)`;
- Lemma 6: in characteristic `p`, `[X, 𝐅]ˣ` is generated by the `[X, F^p(π^{(s)})]ˣ`;
- Lemma 7: in characteristic `p`, a morphism `(θ_1, θ_2) : Ω^n_𝐅 → Ω^n_𝐅 × 𝐤_0` of `A_n` with
  `x = (1 − C)θ_1(x) + θ_2(x) dπ_1/π_1 ∧ ⋯ ∧ dπ_n/π_n`;
- Definition 5: `Γ_q(R) = (Rˣ)^{⊗q}/J_q` over `Γ(Spec R, ℤ)`, `J_q` generated by tensors with
  `x_i + x_j ∈ {0, 1}`, so `Γ_q(k) = K_q(k)` for a field;
- Lemma 8: for `B = [X, 𝐅]`, the maps `ρ^q_0` and `ρ^q_i` on `Γ_q(B)` and their surjectivity and
  bijectivity statements (1)–(3), the extension of §1.1 to rings of `F`-valued morphisms.

*Needs:* §§3.3, 3.5, §1.1; Mathlib `KaehlerDifferential`.

### Examples

For `F = 𝔽_q((t))`, the open subgroups of finite index of `Fˣ = K_1(F)` are those of the
valuation topology, and those of `K_2(F)` are exactly the `mK_2(F)` with `m ∣ q − 1`: by §5.3
with `r = 0`, the continuous characters of finite order of `K_2(F)` are `H^0(F)`, which is
`Hom(μ_{q−1}, ℚ/ℤ)` through the tame symbol `K_2(F) → μ_{q−1}`, whose kernel is divisible.

### Dependencies

Layers 0–1; AdicSpacesPartII §R0.19.9; HigherLocalClassFieldTheoryFoundations §0.1.

## Layer 4: norm groups

### 4.1 Norm groups of cohomology classes

[Kato 2000, §0 and §4.1: Definitions 6–8, Lemmas 9–10]. For a field `k`, `E(k)` is the set of
finite extensions of `k` in a fixed algebraic closure, ordered by inclusion, and a functor on
`E(k)` is a functor `H : E(k) → Ab` with `colim_{k' ∈ E(k)} H(k') = 0`. For `k' ∈ E(k)`, `H` also
denotes its restriction to `E(k')`.

- **Norm groups.** For `w_1, …, w_g ∈ H(k)` and `q ≥ 0`, `N_q(w_1, …, w_g) ⊆ K_q(k)` is the
  subgroup generated by the `N_{k'/k}K_q(k')` over the `k' ∈ E(k)` in which every `w_j` maps
  to `0`.
- **Norm trees.** Let `R` be a `k`-algebra, `q ≥ 1` and `x ∈ Γ_q(R)` (§3.6). A norm tree for
  `x` is a finite rooted tree `J` with root `0` and parent map `f : J ∖ {0} → J`, with fields
  `E_j ∈ E(k)` and elements `x_j ∈ Γ_q(E_j ⊗_k R)`, such that `E_0 = k`, `x_0 = x`,
  `E_{f(t)} ⊆ E_t`, and at every node `j` with children there are `y_t ∈ (E_t ⊗_k R)ˣ` and
  `z_t ∈ Γ_{q−1}(E_j ⊗_k R)`, for the children `t` of `j`, with `x_t = {y_t, z_t}` (`z_t` mapped
  to `E_t ⊗_k R`) and `x_j = Σ_t {N(y_t), z_t}`, where `N : (E_t ⊗_k R)ˣ → (E_j ⊗_k R)ˣ` is the
  norm of the finite free extension. For `w ∈ H(k)`, `N_q(w, R)` is the set of `x` with a norm
  tree in which `w` maps to `0` in `H(E_j)` at every leaf `j`, and `L_q(w, R)` the set of `x`
  with a norm tree in which, at every leaf `j`, either `w` maps to `0` in `H(E_j)` or `x_j` is
  in the image of the locally constant functions `Γ(Spec(E_j ⊗_k R), K_q(E_j)) → Γ_q(E_j ⊗_k R)`.
  Targets: both are subgroups, `N_q(w, R) ⊆ L_q(w, R)`, `N_q(w, k) ⊆ N_q(w)` and
  `N_1(w, k) = N_1(w)`.
- **Classes of functors.** For `q ≥ 0`, `N_{q,k}` is the class of functors `H` on `E(k)` with
  `N_q(w) = K_q(k')` for every `k' ∈ E(k)` and `w ∈ H(k')`. For an `n`-dimensional local field
  `K` and `q ≥ 1`, `N^∞_{q,K}` (resp. `L^∞_{q,K}`) is the class of functors `H` on `E(K)` with
  `N_q(w, [X, 𝐊']) = Γ_q([X, 𝐊'])` (resp. `L_q(w, [X, 𝐊']) = Γ_q([X, 𝐊'])`) for every
  `K' ∈ E(K)`, `w ∈ H(K')` and object `X` of `F_∞`, with `𝐊'` the ring object of §3.3 and
  `[X, 𝐊']` a `K'`-algebra. Kato writes `N_{q,K}` and `L_{q,K}` for the last two.
- **Admissible families.** A family `(C_{k'})_{k' ∈ E(k)}`, with `C_{k'}` a class of functors on
  `E(k')`, is admissible when: each `C_E` is closed under subobjects, quotients, extensions and
  filtered colimits; for `E ⊆ E'` in `E(k)`, the restriction to `E(E')` of a functor in `C_E` is
  in `C_{E'}`; and a functor `H` on `E(E)` is in `C_E` as soon as, for some prime `p`, its
  restriction to `E(E')` is in `C_{E'}` for some `E' ∈ E(E)` of degree prime to `p`, and
  `colim_{E' ∈ S} H(E') = 0` for every directed `S ⊆ E(E)` whose union has finite extensions
  only of degrees a power of one prime `ℓ ≠ p`.

Targets:

- Lemma 9: for `H` in `L^∞_{q,K}` and `w ∈ H(K)`, `N_q(w)` is an open subgroup of finite index
  of `K_q(K)` (§3.4);
- Lemma 10 (1): `(N_{q,k'})_{k'}` is admissible, and for an `n`-dimensional local field `K`, so
  are `(N^∞_{q,K'})_{K'}` and `(L^∞_{q,K'})_{K'}`;
- Lemma 10 (2): if `(C_{k'})_{k'}` is admissible, `r ≥ 1`, and for every prime `p` there is
  `E ∈ E(k)` of degree prime to `p` with `H^r(·, ℤ/p)` in `C_E`, then `H^i(·, M)` is in
  `C_{k'}` for every `k' ∈ E(k)`, every discrete torsion `G_{k'}`-module `M` and every `i ≥ r`.

**Checks.**

- For `H = H^1` and characters `χ_1, …, χ_g`, `N_q(χ_1, …, χ_g) = N_{k'/k}K_q(k')` for `k'` the
  abelian extension cut out by `⋂ ker χ_j`.
- For `H = H^2` and `w ∈ Br(k)`, `N_1(w)` is the group of reduced norms of the central simple
  algebra of class `w`.

*Needs:* §§3.3, 3.4, 3.6, §0.4; HigherLocalClassFieldTheoryFoundations §0.5; K2SymbolsBrauer §10.24;
ProfiniteCohomology Layer 10.

### 4.2 Reduction to the residue field

[Kato 2000, §0 and §4.1: Definition 10, Lemmas 11 and 13]. Let `K` be a complete discrete
valuation field with residue field `k`, `m ≠ 0`, and write `k'` for the residue field of
`K' ∈ E(K)`.

- **The condition `(N^r_q, k)`**, for a field `k` and `q, r ≥ 0`: for every `k' ∈ E(k)`, every
  discrete torsion `G_{k'}`-module `M`, every `i > r` and all `w_1, …, w_g`, either all in
  `H^i(k')` or all in `H^i(k', M)`, `N_q(w_1, …, w_g) = K_q(k')`; and `[k : k^p] ≤ p^{q+r}` if
  `char k = p > 0`. For `k` perfect, `(N^r_0, k)` is equivalent to `cd k ≤ r`.
- **Functors on `E(K)`.** `H^r_{m,ur}(K') = ker(H^r_m(K') → H^r_m(K'_ur))` and the quotient
  `H^r_m/H^r_{m,ur}`; `I^r_m(K') = H^r_m(k')` with the restrictions `res_{k''/k'}` as transition
  maps, and `J^r_m(K') = H^r_m(k')` with transition maps `e(K''|K') · res_{k''/k'}`.
- **Lemma 11.** (1) The sequence `0 → I^r_m → H^r_{m,ur} → J^{r−1}_m → 0` of §1.2 is an exact
  sequence of functors on the `p`-primary part for `r ≥ 1` and on the part prime to `p` for `r ≥ 2`;
  on the part prime to `p` with `r = 1`, `H^1_{m,ur} = I^1_m` (§1.2). (2) `J^r_m` is in `N_{1,K}`
  for `r ≥ 0`. (3) For `q, r ≥ 1`, `I^r_m` is in `N_{q,K}` exactly when `H^r_m`, as a functor on
  `E(k)`, is in `N_{q−1,k}`: by `1 + 𝔪_K ⊆ N_{L/K}Lˣ` for unramified `L/K` and the split exact
  sequence `0 → K_q(k) → K_q(K)/U^1K_q(K) → K_{q−1}(k) → 0`.
- **Lemma 13.** For a finite field `K` and an object `X` of `F_∞`, `Γ_q([X, 𝐊]) = 0` for `q ≥ 2`,
  and the norm `[X, 𝐋]ˣ → [X, 𝐊]ˣ` is onto for every finite `L/K`.

*Needs:* §4.1, §§1.1–1.2, §3.6; LocalFieldsRamificationPartII §2.2; K2SymbolsBrauer §9.11.

### 4.3 The top degree

[Kato 2000, Lemma 12 and Corollary]. Let `F` be an `n`-dimensional local field, `X` an object of
`F_∞`, `x ∈ Γ_q([X, 𝐅])` and `m ≠ 0`. If `q > n + 1`, or `q = n + 1`, `char F = p` and `m` is a
power of `p`, then `x` has a norm tree (§4.1, with `k = F` and `R = [X, 𝐅]`) in which every leaf
`x_j` lies in `mΓ_q([X, 𝐄_j])`; if `q = n + 1`, it has one in which every leaf lies in
`mΓ_q([X, 𝐄_j])` or in the image of `lcf(X, K_q(E_j))`. Corollary: `mK_{n+1}(F)` is open of
finite index for every `m ≠ 0`. In mixed characteristic the proof uses the surjection
`[X, Ω^{n−1}_k]/(1 − C) → U^1Γ_{n+1}([X, 𝐅])/p`,
`x dy_1/y_1 ∧ ⋯ ↦ {1 + x̃(ζ − 1)^p, ỹ_1, …, π}`, and Lemma 7.

*Needs:* §§4.1–4.2, §3.6.

### 4.4 Standard classes and the ramified part

[Kato 2000, §4.2: Definitions 11–13, Lemma 14, Proposition 6]. Let `K` be a complete discrete
valuation field with residue field `k` of characteristic `p`, `π` a uniformizer and `r ≥ 1`.

- **Standard classes.** `w ∈ H^r_p(K)` is standard if either (i) `w = {χ, a_1, …, a_{r−1}}`
  with `χ ∈ H^1_p(K)` the character of a totally ramified cyclic extension of degree `p` and
  `a_j ∈ 𝒪_Kˣ` with `[k^p(ā_1, …, ā_{r−1}) : k^p] = p^{r−1}`; or (ii) `r ≥ 2` and
  `w = {χ, a_1, …, a_{r−2}, π}` with `χ` the character of a cyclic extension of degree `p`
  whose residue extension is purely inseparable of degree `p`, and `a_j ∈ 𝒪_Kˣ` with
  `[k^p(ā_1, …, ā_{r−2}) : k^p] = p^{r−2}`.
- **Lemma 14.** If `[k : k^p] = p^{r−1}`, then every `w ∈ H^r_p(K) ∖ H^r_{p,ur}(K)` has
  standard image in `H^r_p(L)` for some finite `L/K` of degree prime to `p`. In mixed
  characteristic, after adjoining `ζ_p`, this uses
  `coker(U^1K_r(K) → H^r_p(K)) ≅ ν_{r−1}(k)` [Kato 1982], where
  `ν_s(k) = ker(F − 1 : Ω^s_k → Ω^s_k/dΩ^{s−1}_k)` (§0.3), which the differential symbol of
  KTheoryFiniteLocalFields §3.0 identifies with `K_s(k)/p`.
- **Proposition 6.** For `q, r ≥ 1` and `m ≠ 0`, if `[k : k^p] ≤ p^{q+r−2}`, then `H^r_m/H^r_{m,ur}`
  is in `N_{q,K}`, and, if `K` is an `n`-dimensional local field with `n ≥ 1`, in `N^∞_{q,K}`. For
  `m` prime to `p` and `r ≥ 2`, `H^r_m = H^r_{m,ur}` (§1.2). For `m = ℓ` a prime `≠ p` and `r = 1`,
  the quotient `H^1_ℓ/H^1_{ℓ,ur} ≅ H^0_ℓ(k)` is the group of tame characters, and it is in
  `N^∞_{q,K}` for every `q ≥ 1`: after adjoining `ζ_ℓ` (degree prime to `ℓ`, Lemma 10 (1)) it is
  generated by the class of the Kummer character of a uniformizer `π`, which maps to `0` over
  `K(π'^{1/ℓ})` for every uniformizer `π' = uπ`, `u ∈ 𝒪_Kˣ`, since the Kummer character of `u` is
  unramified. `U^1Γ_q([X, 𝐊])` is `ℓ`-divisible (Lemma 8 (2)), so it lies in `N_{K(π'^{1/ℓ})/K}Γ_q`.
  The norm of `{π'^{1/ℓ}, y_2, …, y_q}` is `{π', y_2, …, y_q} + {(−1)^{ℓ−1}, y_2, …, y_q}`; the
  difference of two such norms for `π'` and `π` is `{u, y_2, …, y_q}`, so every symbol with a unit
  first entry is in the norm group, and then so is every `{π', y_2, …, y_q}`. These symbols generate
  `Γ_q([X, 𝐊])`, by `[X, 𝐊]ˣ ≅ [X, 𝒪_K]ˣ × Γ(Spec R, ℤ)`, `R = [X, 𝒪_K]/π` (Proposition 4 of §3.6).
  Otherwise the proof reduces to `m = p`, proves `U^1Γ_q([X, 𝐊]) ⊆ N_q(w, [X, 𝐊])` for standard `w`
  from the norm computations of §2.2 carried out for the rings `[X, 𝐋]` in place of `L`, together
  with Lemma 7 of §3.6, and reduces a general `w` to standard ones along towers of `p`-th roots of a
  `p`-basis of `k`, by Lemma 14 and §1.3 [Kato 2000, §4.2, Steps 1–5, Lemmas 15–20].

**Checks.**

- Lemma 14 needs its hypothesis. For `r = 1`, `K = 𝔽_p(u)((t))` (so `[k : k^p] = p`) and `χ`
  the character of `y^p − y = ut^{−p}`, the residue extension is `k(u^{1/p})`, purely
  inseparable of degree `p`, and it stays so after every extension of degree prime to `p`;
  a standard class with `r = 1` is of type (i), with a totally ramified extension.

*Needs:* §§4.1–4.2, §0.3, §§1.1–1.3, 2.2, 3.6; KTheoryFiniteLocalFields §3.0.

### 4.5 Openness of norm groups

[Kato 2000, Theorem 3, Propositions 1 and 5 and the Corollary to Proposition 1]. Targets:

- **Proposition 5.** For an `n`-dimensional local field `K`, `q, r ≥ 1` and `m ≠ 0`, `H^r_m`
  is in `L^∞_{q,K}` if `q + r = n + 1` and in `N^∞_{q,K}` if `q + r > n + 1`: for finite `K` by
  Lemma 13; for `n ≥ 1`, `H^r_{m,ur}` by Lemma 11 (1), the induction hypothesis for `I^r_m` and
  `J^{r−1}_m`, Lemma 8 of §3.6 and `U^1Γ_q([X, 𝐊]) ⊆ N_{L/K}Γ_q([X, 𝐋])` for unramified `L/K`,
  and `H^r_m/H^r_{m,ur}` by Proposition 6, including, for `r = 1`, its tame characters.
- **Proposition 1.** For a complete discrete valuation field `K` with residue field `k`, `q ≥ 1`
  and `r ≥ 0`, `(N^r_q, K)` holds exactly when `(N^r_{q−1}, k)` does: from Proposition 6,
  Lemma 10 and Lemma 11, using that `H^r_{p^i}(k)` is the `p^i`-torsion of `H^r(k)` (§0.4).
  Also `(N^r_0, K)` is equivalent to `(N^{r−1}_0, k)` for `r ≥ 1` [Kato 1982, as cited in
  Kato 2000, §0]. **Corollary**: for an `n`-dimensional local field `F`, `(N^r_q, F)` holds
  exactly when `q + r ≥ n + 1`.
- **Theorem 3.** For an `n`-dimensional local field `F` and `r ≥ 1`: `N_{n+1−r}(w_1, …, w_g)` is
  open of finite index in `K_{n+1−r}(F)` for `w_j ∈ H^r(F)`, and `N_{n+1−r}(w)` is open of finite
  index for `w ∈ H^r(F, M)`, `M` any discrete torsion `G_F`-module: by Proposition 5 for `m`
  prime, Lemma 10 (2) with the admissible family `L^∞_{n+1−r}` and Lemma 9. In particular
  `N_{L/F}K_n(L)` is open of finite index for finite abelian `L/F` (`r = 1`).

**Checks.**

- `r = 2`, `n = 1`: `N_1(w)` for `w ∈ Br(F)` is the group of reduced norms, which is `Fˣ`.
- The Corollary for `n = 0`: `(N^r_q, 𝔽_q)` holds for all `q + r ≥ 1`, since `cd 𝔽_q = 1`,
  `𝔽_q` is perfect, `K_q(𝔽_q) = 0` for `q ≥ 2` and the norm `𝔽_{q^d}ˣ → 𝔽_qˣ` is onto.

*Needs:* §§4.1–4.4, §0.4; ProfiniteCohomology Layer 10.

### Dependencies

Layers 0–3.

## Layer 5: the existence theorem

### 5.1 Continuity of the cohomological characters

[Kato 2000, §5]. For `0 ≤ r ≤ n + 1`, `Φ^r_F : H^r(F) → Hom(K_{n+1−r}(F), ℚ/ℤ)`,
`Φ^r_F(w)(a) = inv_F{w, a}`. `Φ^r_F(w)` kills `N_{n+1−r}(w)` (`r ≥ 1`): its generators are
`N_{k'/F}a'` with `a' ∈ K_{n+1−r}(k')` for finite `k'/F` in which `w` dies, separable or not,
and `{w, N_{k'/F}a'} = cor{res w, a'} = 0` by the projection formula of §0.4. It kills
`mK_{n+1}(F)` for `w` of order `m` (`r = 0`). Both subgroups are open (§§4.3, 4.5), so
`Φ^r_F(w)` is a continuous character of finite order.

*Needs:* §§0.4, 1.4, 4.3, 4.5.

### 5.2 Characters of prime order

[Kato 2000, §5.1, Lemma 23; Graham 1972, Lemma 6]. For every prime `p`, `Φ^r_F` restricts to a
bijection from `H^r_p(F)` to the continuous characters of order `p` of `K_{n+1−r}(F)`.

- If `char K_{n−1} ≠ p`, by induction on `n` from `H^r_p(K) ≅ H^r_p(k) ⊕ H^{r−1}_p(k)` (§1.2) and
  `K_q(K)/p ≅ K_q(k)/p ⊕ K_{q−1}(k)/p` (K2SymbolsBrauer §9.17).
- If `char K_{n−1} = p`: injectivity by induction on `n` from the injectivity of
  `T_i/T_{i−1} → Hom(U^i/U^{i+1}, ℤ/p)` (§1.5). Surjectivity: a continuous `φ` of order `p` kills
  `{1 + 𝔪^i, …}` for some `i`, so `φ(U^i) = 0` by Graham's method; downward induction on `i`
  through additive duality on `k` (§3.5), Lemma 23 (the residue map `Ω^{n−1}_k → ℤ/p` comes from
  a morphism of `A_∞`, through Lemma 7) and the graded pairing of §1.5, with the case `i = 0` by
  induction on `n`.

*Needs:* §§5.1, 1.5, 3.5, 3.6; K2SymbolsBrauer §9.17.

### 5.3 Kato's duality

[Kato 2000, §5.2, Proposition 7 and Theorem 2]. Proposition 7: for `char F ≠ p` and `ζ_p ∈ F`,
`w ∈ H^r(F)` is divisible by `p` exactly when `{w, ζ_p} = 0` in `H^{r+1}(F)`; the case `r = n`
from the injectivity of `Φ^1_F` and the image of `ζ_{p^i}`, the general case from it and the
injectivity of `Φ^{r+1}_F`. **Theorem 2**: `H^r(F) = 0` for `r > n + 1`, and for
`0 ≤ r ≤ n + 1`, `Φ^r_F` is an isomorphism onto the continuous characters of finite order of
`K_{n+1−r}(F)`, by induction on the order: if `pφ = Φ(w)`, `w ∈ pH^r(F)` (in characteristic `p`
since `H^r(F)` is `p`-divisible; otherwise after adjoining `ζ_p` by Proposition 7, and back by
§0.4), and `φ − Φ(w')` has order `p` (§5.2).

**Checks.**

- `r = n + 1`: `H^{n+1}(F) ≅ ℚ/ℤ` is the group of characters of finite order of `K_0(F) = ℤ`.
- `r = 0`: in characteristic `p`, `K_{n+1}(F)` is `p`-divisible, matching `H^0_{p^i}(F) = 0`.

*Needs:* §§5.1–5.2, §0.4.

### 5.4 The existence theorem

[Kato 2000, Theorem 1]. For every `n`-dimensional local field `F`, `L ↦ N_{L/F}K_n(L)` is an
inclusion-reversing bijection from the finite abelian extensions of `F` in `AlgebraicClosure F`
to the open subgroups of finite index of `K_n(F)`: Theorem 2 for `r = 1` identifies the
continuous characters of finite order of `K_n(F)` with `H^1(F)`, and §2.3 identifies the
kernels. Consequently the kernel of `Ψ_F` is the intersection of the open subgroups of finite
index of `K_n(F)`.

**Checks.**

- For `n = 1` this is the local existence theorem, by §§2.4 and 3.4, the open subgroups of finite
  index being those of the valuation topology.
- For `n ≥ 2` and `ℓ ≠ p`, `ℓK_n(F)` is the norm group of the maximal abelian extension of
  exponent `ℓ`.

*Needs:* §§5.3, 2.3; Mathlib `AlgebraicClosure`.

### Examples

For `F = ℚ_2{{t}}`, the open subgroups of index `2` of `K_2(F)` are exactly the norm groups of
the quadratic extensions of `F`. Among them are `F(√a)` for the seven nontrivial classes
`a ∈ {−1, 2, −2, 5, −5, 10, −10}` of `ℚ_2ˣ/ℚ_2^{×2}`, and `F(√t)`.

### Dependencies

Layers 0–4.

## Scope and ownership

This roadmap owns:

- Kato's groups `H^q_m(k)` and `H^q(k)` for every field `k`, their products with Milnor K-groups,
  their low-degree identifications, the logarithmic and differential descriptions and the
  presentation by characters, and their restriction, corestriction (inseparable extensions
  included) and torsion;
- for complete discrete valuation fields: the graded quotients of `K_q/p` in characteristic `p`,
  the top graded piece in mixed characteristic, and the other graded pieces in mixed
  characteristic when the field is not a higher local field, Kato's residue theorem, the comparison of
  henselian fields with their completions, and Kato's filtration with its graded pairing;
- for every `n`-dimensional local field: `inv_F`, the vanishing of `H^q(F)` for `q > n + 1`,
  Kato's reciprocity map `Ψ_F`, the norm computations for cyclic extensions of prime degree, the
  isomorphism theorem and its comparison with `artinMap` in dimension one;
- the categories `F_n` and `A_n`, ring objects and the ring object of a higher local field, Kato's
  openness and continuity, additive duality and the rings of `F`-valued morphisms;
- norm groups of cohomology classes and their openness, Kato's duality (Theorem 2) and the
  existence theorem (Theorem 1).

It does not own:

- higher local fields, their finite and purely unramified extensions, the degree map, Bloch and
  Kato's filtration and symbol maps in mixed characteristic, the nonvanishing of `K_{n+1}(F)/p`
  for `μ_p ⊂ F`, and the graded quotients of `K_q(F)/p` below the top for a higher local field
  `F`: HigherLocalClassFieldTheoryFoundations. For other complete discrete valuation fields the
  graded quotients below the top are §1.1 here.
- Topological Milnor K-groups, Fesenko's reciprocity map and the topological existence theorem:
  HigherLocalClassFieldTheoryFesenko.
- The comparison of Kato's openness with the topologies of HigherLocalClassFieldTheoryFesenko, and the
  topological statements of that roadmap in mixed characteristic with `p = 2` and `n ≥ 2` (the
  bases of `K_n^top(F)/p`, `Λ_m(F) = ⋂ lK_m(F)` and existence for `K_n^top(F)`). No published
  proof covers them, and they are in no roadmap.
- The comparison of `Ψ_F` with Fesenko's map of HigherLocalClassFieldTheoryFesenko where both are
  defined. It is in no roadmap.
- Kato's group in characteristic two defined by differential forms,
  `H₂^q(k) = Ω^{q−1}_k/(dΩ^{q−2}_k + ℘Ω^{q−1}_k)`, with its symbols: QuadraticFormInvariantsPartII
  §3.1. This roadmap owns its identification with `H^q_2(k)` of §0.1 (§0.3).
- Milnor K-theory, residues, rigidity and Kato's norm: K2SymbolsBrauer. The norm residue
  isomorphism and the differential symbol: KTheoryFiniteLocalFields. Continuous cohomology, cup
  products and corestriction: ProfiniteCohomology. Logarithmic de Rham–Witt sheaves:
  CrystallineCohomology. Artin–Schreier–Witt theory: FunctionFieldArithmetic. Pro-categories:
  AdicSpacesPartII. The Brauer group, the local invariant and the Artin map of a one-dimensional
  local field: ClassFieldTheory.
- Kato's conjectures in [Kato 2000] (the equivalence of `(N^r_q, k)` and `(N^{r'}_{q'}, k)` for
  `q + r = q' + r'`, and Proposition 7 for every field), duality theorems for the Galois
  cohomology of higher local fields beyond Theorem 2, ramification theory of higher local fields
  and nonabelian reciprocity.

## Exact supplier contracts

### From HigherLocalClassFieldTheoryFoundations

- §0.1: `IsHigherLocalField n F`, the chain `K_n, …, K_0`, and the uniqueness of the residue
  valuative relation.
- §0.3: local parameters.
- §0.4: the classification, in particular `K_{n−1} ≅ 𝔽_q((t_1))⋯((t_{n−1}))` in mixed
  characteristic.
- §0.5: finite extensions of higher local fields are higher local fields of the same dimension.
- §0.6: the purely unramified extensions `F_d` and `Frob_F`.
- §1.1: the degree map `v_F : K_n(F) → ℤ`.
- §2.1: for every henselian discretely valued field of mixed characteristic, the filtration
  `U^m k_q`, the surjective symbol maps `ρ_m`, `U^m = 0` for `m > e'`, the relations at `e'`,
  and `gr^0 k_q ≅ k_q(k) ⊕ k_{q−1}(k)`.
- §2.3: the graded quotients `gr^m k_q(F)` for `0 < m < e'`, for a higher local field `F` of
  mixed characteristic.

### From K2SymbolsBrauer

- §5.4: Milnor K-theory of a field and its functoriality.
- §9.11: residues and specialization of a discretely valued field, uniformizer last.
- §9.17: rigidity `K_m(F)/l ≅ K_m(k)/l ⊕ K_{m−1}(k)/l` for `l` prime to `char k`.
- §10.24: Kato's norm, transitive, the field norm in degree one; §10.25, its filtered-colimit
  compatibility: Milnor K-groups, residues and the norms of §10.24 commute with filtered
  colimits of fields, used by the limit argument of §1.1; §10.26: the norm–residue square.

### From KTheoryFiniteLocalFields

- §3.0: the differential symbol `dlog : K_r(k)/p ≅ ν_k(r)` in characteristic `p`, the Cartier
  operator and the logarithmic extension `K_r(k)/p^i ≅ W_iΩ^r_{k,log}`.
- §3.0a: the norm residue isomorphism `K_r(k)/m ≅ H^r(k, ℤ/m(r))` for `m` invertible in `k`,
  with its compatibility with restriction and with norms and corestriction.

### From ProfiniteCohomology

- Layer 9: Kummer theory and Hilbert 90.
- Layer 10: continuous cohomology in all degrees, long exact sequences; §10.5: corestriction.
- Layer 12: the graded cup product and the projection formula.

### From CrystallineCohomology

- §CR.4.8: the logarithmic Hodge–Witt sheaves `W_iΩ^q_log` and their exact sequence with `1 − F`.

### From FunctionFieldArithmetic

- §3.1: `aswQuotient p k i = W_i(k)/℘W_i(k)` and `artinSchreierWitt_galois`, the identification
  with `Hom_cont(G_k, ℤ/p^i)` for every field of characteristic `p`.

### From LocalFieldsRamificationPartII

- §1.2: henselizations; §2.2: the inertia group and `D/I ≅ G_κ`, giving `Gal(K_ur/K) ≅ G_k`.

### From EtaleCohomologyFoundations and SchemeAndStackFoundations

- EtaleCohomologyFoundations §F.0.3: the finite Tate twists `ℤ/m(j)`.
- SchemeAndStackFoundations §2.15: étale cohomology of a field is Galois cohomology.

### From QuadraticFormInvariantsPartII

- §3.1: Kato's group `H₂^q(k) = Ω^{q−1}_k/(dΩ^{q−2}_k + ℘Ω^{q−1}_k)` for `char k = 2`, with
  `℘(a·dlog b_1 ∧ ⋯) = (a² − a)·dlog b_1 ∧ ⋯`, and its symbols.

### From DerivedDeRhamCohomology

- §0.23: `p`-bases and `dim_k Ω^1_k = log_p[k : k^p]`.

### From AdicSpacesPartII

- §R0.19.9: `Pro(C) = Ind(Cᵒᵖ)ᵒᵖ`, `Pro.mk`, `Pro.homEquiv`.

### From ClassFieldTheory and Tau Ceti

- §7.3: a homomorphism `Kˣ → G_K^ab` sending every uniformizer to a lift of arithmetic Frobenius
  and trivial on each finite abelian `L/K` exactly on `N_{L/K}Lˣ` is `artinMap K`.
- §5.1 and Layer 7: `TauCeti.ClassFieldTheory.Br`, `brauerGroupEquivBr`, `invMap`, `artinMap`,
  `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer`, `exists_openSubgroup_artinMap_mem_iff`;
  Conventions C.6.

### From Mathlib

- `WittVector`, `TruncatedWittVector`, `TensorProduct`, `KaehlerDifferential`, `exteriorPower`,
  `Algebra.FormallyEtale`, `CategoryTheory.Ind`, `FintypeCat`, `PontryaginDual`,
  `Field.absoluteGaloisGroup`, `Field.absoluteGaloisGroupAbelianization`, `AlgebraicClosure`.

## References

- K. Kato, *A generalization of local class field theory by using K-groups* I, J. Fac. Sci. Univ.
  Tokyo Sec. IA **26** (1979), 303–376 [Kato 1979]; II, **27** (1980), 603–683 [Kato 1980]; III,
  **29** (1982), 31–42.
- K. Kato, *Galois cohomology of complete discrete valuation fields*, in *Algebraic K-theory,
  Part II* (Oberwolfach, 1980), Lecture Notes in Math. **967**, Springer, 1982, 215–238
  [Kato 1982].
- S. Bloch and K. Kato, *p-adic étale cohomology*, Publ. Math. IHÉS **63** (1986), 107–152
  [Bloch–Kato 1986].
- J. Graham, *Continuous symbols on fields of formal power series*, in *Algebraic K-theory II*,
  Lecture Notes in Math. **342**, Springer, 1973, 474–486 [Graham 1972].
- P. Deligne, *Cohomologie à support propre et construction du foncteur f^!*, appendix to
  R. Hartshorne, *Residues and duality*, Lecture Notes in Math. **20**, Springer, 1966, 404–421
  [Deligne 1966].
- I. Fesenko and M. Kurihara (eds.), *Invitation to higher local fields*, Geom. Topol. Monogr.
  **3** (2000):
  - M. Kurihara, *Kato's higher local class field theory*, Part I, section 5, pp. 53–60
    [Kurihara 2000];
  - K. Kato, *Existence theorem for higher local fields*, pp. 165–195 [Kato 2000].
- J.-P. Serre, *Local Fields*, GTM 67: V §3 and XII [Serre, *Local Fields*].
- H. Matsumura, *Commutative Ring Theory*, Cambridge Studies in Advanced Mathematics **8**,
  Cambridge University Press, 1986: Theorem 29.1 [Matsumura, *Commutative Ring Theory*].
