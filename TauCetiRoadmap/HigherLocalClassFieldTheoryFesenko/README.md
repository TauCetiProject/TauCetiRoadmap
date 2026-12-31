# Roadmap: higher local class field theory — Fesenko's topological theory

**Summary.** An `n`-dimensional local field is a complete discretely valued field whose residue
field is an `(n − 1)`-dimensional local field, the chain `F = K_n, K_{n−1}, …, K_0` ending in a
finite field `K_0 = 𝔽_q`. Higher local class field theory describes the abelian extensions of
such a field through its Milnor K-group in the degree equal to the dimension, as those of a
classical local field are described through `Fˣ = K_1(F)`. This roadmap builds Fesenko's
topological version of it, through the **topological Milnor K-group** `K_n^top(F)`, for fields
whose first residue field `K_{n−1}` has characteristic `p`: every field of characteristic `p`,
every one-dimensional field of mixed characteristic, and every field of mixed characteristic of
dimension `n ≥ 2` with `p` odd. In mixed characteristic with `p = 2` and `n ≥ 2` it builds the
topologies, the generators and separation of `K_n^top(F)`, and stops. The class field theory of
those fields, as of every higher local field, is Kato's cohomological theory in
HigherLocalClassFieldTheoryKato, which uses its own notion of an open subgroup of `K_n(F)` in
place of these topologies (Scope and ownership).

The main objects are the higher topology on `F`, which for `n ≥ 2` is coarser than the valuation
topology and makes multiplication only sequentially continuous; Fesenko's sequential topology on
`K_n(F)` and the quotient `K_n^top(F)` by the intersection of its neighbourhoods of zero; and the
reciprocity map `Ψ_F : K_n^top(F) → Gal(F^ab/F)`, due to Parshin in characteristic `p` and to
Kato in general, constructed here by Fesenko's explicit method. The headline theorems are: for
every finite Galois `L/F`, `Ψ_F` induces an isomorphism
`K_n^top(F)/N_{L/F}K_n^top(L) ≅ Gal(L/F)^ab`, it sends the symbol of a system of local
parameters to the arithmetic Frobenius, and in dimension one it is the local Artin map; for
`n ≥ 2`, the existence theorem, that `L ↦ N_{L/F}K_n^top(L)` is a bijection from finite abelian
extensions to open subgroups of finite index of `K_n^top(F)`; and for `n ≥ 2`, injectivity of
`Ψ_F`. On the way it proves Fesenko's identification of the neighbourhood intersection with
`⋂_{l ≥ 1} l K_n(F)` and builds three explicit pairings: the tame pairing away from `p`, the
Artin–Schreier–Witt pairing with Parshin's residue formula in characteristic `p`, and the Hilbert
pairing with Vostokov's formula in mixed characteristic.

HigherLocalClassFieldTheoryFoundations supplies the higher local fields, their local parameters,
standard fields, finite and purely unramified extensions, the degree map `v_F : K_n(F) → ℤ` and
Bloch and Kato's graded quotients of `K_m(F)/p`. Milnor K-theory, its residue maps and Kato's
norm come from K2SymbolsBrauer. Artin–Schreier–Witt theory and the one-dimensional Schmid–Witt
symbol come from FunctionFieldArithmetic. In dimension one, the reciprocity map is compared with
the local Artin map of ClassFieldTheory, through its characterization of `artinMap`, whose
Frobenius convention it follows. FormalLaurentPuiseux supplies derivatives and residues of
Laurent series for Parshin's formula.

Layer 1 builds the topologies on `F` and on `Fˣ`. Layer 2 builds `K_n^top(F)`, its generators and
structure, the residue pairings of Parshin and Vostokov defined by their formulas, Fesenko's
identification of the neighbourhood intersection, and norms, and proves that the open subgroups
of finite index separate its points. Layer 3 proves Fesenko's class field axioms for `K_n^top`.
Layer 4 constructs the reciprocity map at finite level, in mixed characteristic through
Artin–Schreier trees, and passes to the limit. Layer 5 identifies the three pairings with the
reciprocity map and proves the existence theorem and injectivity.

## Conventions

- **Universe.** Fields are `F : Type`, as in `TauCeti.ClassFieldTheory.artinMap`, which 4.7
  compares with.
- **Higher local fields** are those of HigherLocalClassFieldTheoryFoundations, with its
  conventions: `IsHigherLocalField n F`, the chain `F = K_n, …, K_0`, `q = |K_0|`,
  `p = char K_0`, local parameters `t_1, …, t_n` with the **last** one the uniformizer of `F`,
  the standard fields built from `LaurentField K` and `K{{t}}` with no topology instance, the
  set `R` of multiplicative representatives, the principal units `V_F`, the purely unramified
  extensions `F_d`, `F^pur` and `Frob_F`, and the degree map `v_F : K_n(F) → ℤ`, the composite of
  the residues along the chain, with `v_F{t_1, …, t_n} = 1`.
- **The class field hypothesis.** Let `m` be the largest index with `char K_m = p`. Layers 1–5
  assume `n ≥ 1` and `m ≥ n − 1`, that is, `char K_{n−1} = p`: either `char F = p` (`m = n`) or
  `F` is of **mixed characteristic** (`m = n − 1`). Statements bind `p` explicitly, through
  `[Fact p.Prime] [CharP 𝓀[F] p]` with `p` occurring in the statement, so that the hypothesis
  survives elaboration.
- **`p` is odd in mixed characteristic of dimension `n ≥ 2` from 2.7 on.** For `F` of mixed
  characteristic with `n ≥ 2`, the statements of 2.7, 2.8 and 2.9 and of Layers 3–5 assume
  `p ≠ 2`, carried in Lean as a hypothesis `p ≠ 2 ∨ n = 1`. The routes run through Vostokov's
  map (2.6), which is defined for odd `p`. The case `p = 2`, `n ≥ 2` is not in this roadmap: its
  class field theory is HigherLocalClassFieldTheoryKato (Scope and ownership). For `n = 1` these
  items hold for every `p`, and each says which classical input replaces Vostokov's map at
  `p = 2`. Vostokov's map itself (2.6) and its identification with the Hilbert pairing (5.3) are
  for odd `p` in every dimension.
- **No valuation uniformity instance.** `F` never carries `Valued F _` as an instance. In
  dimension at least two the topology of `F` is the higher topology (1.1), which is strictly
  coarser than the valuation topology. The topologies of Layers 1 and 2 are definitions,
  installed with `letI`. A statement about the valuation topology of `K⸨X⸩` uses the type
  `LaurentSeries K` itself, where `LaurentSeries.valued` applies.
- **Milnor K-groups** are those of K2SymbolsBrauer §5.4, with integral coefficients, `K_m(F)` the
  degree-`m` part and `{a_1, …, a_m}` a symbol. **Residues put the uniformizer last**:
  `∂{u_1, …, u_{m−1}, π} = {ū_1, …, ū_{m−1}}` (K2SymbolsBrauer §§9.11 and 9.16).
- **Arithmetic Frobenius.** `Ψ_F({t_1, …, t_n})` acts on `F^pur` as `Frob_F`, matching
  Conventions C.6 of ClassFieldTheory. Every explicit formula below is normalized by this.
- **Pairings put the Kummer or Artin–Schreier–Witt entry first.** For `μ_l ⊂ F`,
  `(a, α)_l = Ψ_F(α)(a^{1/l})/a^{1/l}`; in characteristic `p`, `[w, α)_r = Ψ_F(α)(y) − y` for
  `℘y = w`, `y ∈ W_r`. In dimension one these are the Hilbert symbol of [Serre, *Local Fields*,
  XIV] and the Schmid–Witt symbol of FunctionFieldArithmetic §4.3. The first is the transpose of
  the norm-residue symbol of ClassicalArithmeticCompletion §1.14: `(a, α)_l = (α, a)_{F,l}`.

## Layer 1: topologies

From here on `F` satisfies the class field hypothesis.

### 1.1 The higher topology

[Parshin 1984; Zhukov 2000, §§1.3.1–1.3.2]. On `K((X))` with `K` topologized, the basic
neighbourhoods of `0` are the sets `∑_i U_i X^i` with `U_i` open in `K` and `U_i = K` for
`i ≫ 0`. Starting from the discrete topology on `K_0`, this defines the topology of every field of
characteristic `p`. In mixed characteristic, the basic neighbourhoods are the sets
`∑_i h(a_i) π^i`, `a_i ∈ U_i`, for `h` the canonical lifting of HigherLocalClassFieldTheoryFoundations §0.4 and `π` a uniformizer, and on
`E{{X}}` the alternative description of [Zhukov 2000, §1.3.1, Remark 3] applies. On a finite
extension of a standard field it is the product topology through a basis. The theorems: the
topology does not depend on the presentation, the parameters or the basis; `F` is a complete
Hausdorff topological additive group; for `n ≥ 2` no base of neighbourhoods of `0` is countable
and `UU = F` for every open subgroup `U`, so multiplication is not continuous; multiplication is
sequentially continuous; `x ↦ cx` is a homeomorphism for `c ≠ 0`; for finite `L/F` the topology
of `F` is induced from `L`. In dimension one it is the valuation topology. Every element of `F` is
uniquely a convergent sum `∑_{𝐢 ∈ Ω} b_𝐢 t_1^{i_1} ⋯ t_n^{i_n}` over an admissible
`Ω ⊂ ℤⁿ` with `b_𝐢 ∈ R` [Zhukov 2000, §1.3.4].

Provide the following API.

- The higher topology on `F`, as a definition installed with `letI`, and its basic
  neighbourhoods on standard fields.
- Independence of the presentation.
- Completeness, Hausdorffness, `IsTopologicalAddGroup`, sequential continuity of multiplication
  (Mathlib `SeqContinuous`), and the failure of continuity for `n ≥ 2`.
- Agreement with the valuation topology in dimension one.
- The power series expansion.

**Checks.**

- On `F = LaurentField (LaurentField 𝔽_p)`, with `t_1` the inner variable, `t_1^k → 0` for the
  higher topology. But `v(t_1^k) = 0` for every `k`, so on the same element of
  `LaurentSeries (LaurentField 𝔽_p)` it does not tend to `0` for `LaurentSeries.valued`, the
  `t_2`-adic topology. Every neighbourhood of `0` contains some `t_2^i𝒪[F]`, so the valuation
  topology is strictly finer.
- In dimension one the two topologies agree.
- Outside the hypothesis the construction is not canonical. On `ℚ_p((X))` a nonzero derivation
  `D` of `ℚ_p` gives a second coefficient field `E' = {a + D(a)X + ⋯}`; `D` is discontinuous, so
  some `e_k → 0` in `ℚ_p` has `D(e_k) ↛ 0`. The constants `e_k` tend to `0` for the topology read
  through `ℚ_p`, but their `X`-coefficient in `E'`-coordinates is `−D(e_k)`, so they do not tend
  to `0` for the topology read through `E'` [Zhukov 2000, §1.3.1(c)].

*Needs:* HigherLocalClassFieldTheoryFoundations §§0.2–0.5.

### 1.2 The topology on `Fˣ`

[Zhukov 2000, §1.4.2]. The topology `τ` on `Fˣ = ⟨t_1⟩ × ⋯ × ⟨t_n⟩ × Rˣ × V_F` is the product of
the discrete topology on the first factors and the topology induced by 1.1 on `V_F`. It does not
depend on the parameters; Cauchy sequences converge; multiplication is sequentially continuous.
For `n ≤ 2`, `Fˣ` is a topological group with a countable base of open subgroups; for `n ≥ 3`
it is not a topological group. [Zhukov 2000, §1.4.2, Property (3)] states the last for `m ≥ 3`;
for `m = 2`, `n = 3` (mixed characteristic) its proof applies unchanged, since it uses only that
`U_1U_2 = K_{n−1}` for neighbourhoods `U_1, U_2` of `0` in the residue field `K_{n−1}`, of
dimension at least two [Zhukov 2000, §1.3.2, (3)].

**Checks.**

- For `n = 2`, the sets `1 + t_2^i𝒪[F] + t_1^jA[[t_1, t_2]]`, `i, j ≥ 1`, with `A = K_0` or
  `W(K_0)`, form a base at `1` [Zhukov 2000, §1.4.1].
- For `n ≥ 3`, every `τ`-open subgroup `A` of `Fˣ` satisfies
  `1 + t_n^2𝒪[F] ⊆ (1 + t_n^3𝒪[F])A` [Zhukov 2000, §1.4.2, Remark 1]; the sequential saturation
  of 1.3 has open subgroups without this property.

*Needs:* §1.1; HigherLocalClassFieldTheoryFoundations §0.3.

### 1.3 Sequential saturations

[Fesenko 2000a, §6.2]. The sequential saturation of a topology is the finest topology with the
same convergent sequences. `λ` on `F` and `λ_*` on `Fˣ` are the sequential saturations of 1.1 and
1.2, and the `∗`-product topology on `X_1 × ⋯ × X_j` is the sequential saturation of the product
topology. Theorems, the properties (1)–(7) of the source: subtraction and division are
sequentially continuous; `α_i^{p^i} → 1` for every sequence of principal units `α_i ∈ V_F`; every fundamental sequence
converges; `V_F` and `F^{×m}` are closed in `Fˣ`; and the intersection of the open subgroups of
finite index containing a closed subgroup `H` is `H`. For finite `L/F`, `N_{L/F} : Lˣ → Fˣ` and
the trace are sequentially continuous.

**Checks.**

- On `𝔽_p((t₁))((t₂))`, `F ∖ {t_2^i t_1^{−j} + t_2^{−i} t_1^j : i, j ≥ 1}` is open for `λ` but not
  for the higher topology: `λ` is strictly finer for `n ≥ 2`.
- For `n = 1`, `λ_*` restricted to `V_F` is the topology induced from `λ`.

*Needs:* §§1.1–1.2; Mathlib `SeqContinuous`, `SequentialSpace`.

### Examples

The Checks of 1.1 and 1.3 on `𝔽_p((t₁))((t₂))` separate the three topologies: valuation, higher,
and `λ`.

### Dependencies

HigherLocalClassFieldTheoryFoundations Layer 0.

## Layer 2: topological Milnor K-groups

### 2.1 Definition

[Fesenko 2000a, §6.3]. `λ_m` is the finest topology on `K_m(F)` for which subtraction and the
symbol map `(Fˣ)^m → K_m(F)`, `(Fˣ)^m` with the `∗`-product of `λ_*`, are sequentially
continuous. `Λ_m(F)` is the intersection of the `λ_m`-neighbourhoods of `0`; it is a closed
subgroup contained in `VK_m(F) = ⟨{V_F}·K_{m−1}(F)⟩`. The **topological Milnor K-group** is
`K_m^top(F) = K_m(F)/Λ_m(F)` with the quotient topology, and `VK_m^top(F)` is the image of
`VK_m(F)`. `K_1^top(F) = Fˣ` with `λ_*`. A sequentially continuous symbolic map from `(Fˣ)^m` to
a discrete group has a kernel on `K_m(F)` that is open for `λ_m`, so it factors through
`K_m^top(F)`.

Provide the following API.

- `λ_m`, `Λ_m(F)`, `K_m^top(F)` with its topology, and its functoriality in field embeddings.
- `Λ_m(F)` closed, `Λ_m(F) ⊆ VK_m(F)`, `K_1^top(F) = Fˣ`.
- The factorization of sequentially continuous symbolic maps to discrete groups.

**Checks.**

- `K_1^top(F) = Fˣ`. Outside the hypothesis this fails: if `char K_{n−1} = 0` the uniquely
  divisible group of principal units `1 + 𝔪` of the discrete valuation ring of `F` (for
  `F = ℚ_p((X))`, `1 + Xℚ_p[[X]]`) lies in `Λ_1` [Fesenko 2000a, §6.3].
- For a one-dimensional `F`, `K_3(F)` is a nonzero uniquely divisible group
  [Fesenko 2000a, §6.1] while `K_3^top(F) = 0` (2.3): `Λ_3(F)` is all of `K_3(F)`.

*Needs:* §1.3; K2SymbolsBrauer §5.4.

### 2.2 The degree map

[Fesenko 2000a, §6.4.1]. The degree map `v_F : K_n(F) → ℤ` of
HigherLocalClassFieldTheoryFoundations §1.1 kills `Λ_n(F)`, descends to `K_n^top(F)`, and is
continuous for the discrete topology on `ℤ`: it is the composite of residues, each sequentially
continuous for `λ_*`, so its kernel is open. This is the valuation of Fesenko's axiom (A2)
[Fesenko 2000c, §10.1].

**Checks.**

- `v_F{t_1, …, t_n} = 1` and `v_F{θ, t_2, …, t_n} = 0` for `θ ∈ Rˣ` hold on `K_n^top(F)`, so
  `{t_1, …, t_n}` has infinite order there.
- For `n = 1`, `K_1^top(F) = Fˣ` and `v_F` is the valuation, continuous because `𝒪_Fˣ` is open.

*Needs:* §2.1; HigherLocalClassFieldTheoryFoundations §1.1.

### 2.3 Generators and structure

[Fesenko 2000a, §§6.5, 6.7.1; Fesenko 2001, §§4.2–4.3, 4.7].

- **Generators** [Fesenko 2001, §4.2]. For `α_1 ∈ V_F` and `α_2, …, α_m ∈ Fˣ`, the symbol `{α_1, …, α_m}` is, modulo
  `Λ_m(F)`, a convergent sum `∑_J {β_J, t_{j_1}, …, t_{j_{m−1}}}` with `β_J ∈ V_F` depending
  sequentially continuously on the `α_i`, `J` running over the `(m − 1)`-subsets of
  `{1, …, n}`. So `VK_m^top(F)` is topologically generated by the symbols
  `{1 + θ t_n^{i_n} ⋯ t_1^{i_1}, t_{j_1}, …, t_{j_{m−1}}}`, `θ ∈ R`, and `K_m^top(F) = 0` for
  `m ≥ n + 2`.
- **Structure.** Through `v_F` and the composite residues `∂^{(m)}` of K2SymbolsBrauer §9.11,
  `K_m^top(F) ≅ VK_m^top(F) ⊕ ℤ^{a(m)} ⊕ (ℤ/(q − 1))^{b(m)}`, the free part spanned by the
  symbols `{t_{j_1}, …, t_{j_m}}`, `j_1 < ⋯ < j_m`, and the torsion part by symbols with one
  entry `θ ∈ Rˣ`. In degree `n`: `K_n^top(F) = ℤ{t_1, …, t_n} ⊕ (ℤ/(q − 1))^n ⊕ VK_n^top(F)`,
  and the kernel of `v_F` on `K_n^top(F)` is `VK_n^top(F) ⊕ (ℤ/(q − 1))^n`.
- **Away from `p`.** For a prime `ℓ ≠ p`, `V_F` is `ℓ`-divisible, so
  `K_m(F)/ℓ = K_m^top(F)/ℓ ≅ (ℤ/ℓ)^{a(m)} ⊕ (ℤ/d)^{b(m)}`, `d = gcd(q − 1, ℓ)`.
- **Divisible elements are in `Λ`.** `⋂_{l ≥ 1} lK_m(F) ⊆ Λ_m(F)` [Fesenko 2000a, §6.5, Lemma]:
  write `x ∈ VK_m(F)` as `∑ {α_J, t_{j_1}, …}` modulo `Λ_m(F)` and apply property (3) of 1.3.
- **Torsion prime to `p`.** If a primitive `l`-th root of unity `ζ_l` lies in `F` and `p ∤ l`,
  the `l`-torsion of `K_m^top(F)` is `{ζ_l}·K_{m−1}^top(F)` [Fesenko 2000a, §6.6, proof of
  Theorem 3; Fesenko 2001, §4.7, proof of (ii)], from the structure above and the previous
  bullet.

**Checks.**

- For `ℓ ∣ q − 1`, `K_2^top(𝔽_q((t₁))((t₂)))/ℓ ≅ (ℤ/ℓ)^3`, spanned by `{t_1, t_2}`, `{θ, t_2}`,
  `{t_1, θ}`.
- For `ℓ ∤ q(q − 1)`, `K_n^top(F)/ℓ ≅ ℤ/ℓ` through `v_F`.
- `{θ, t_2, …, t_n}` with `θ` a generator of `Rˣ` has order `q − 1`, matching
  `{ζ_{q−1}}·K_{n−1}^top(F)`.

*Needs:* §1.3, §§2.1–2.2; HigherLocalClassFieldTheoryFoundations §0.3; K2SymbolsBrauer §§9.11, 9.17.

### 2.4 Separation

[Fesenko 2000a, §6.6, Theorem 1 and Corollary; Fesenko 2001, §4.6, Theorem]. Under the class
field hypothesis, the homomorphism
`g : ∏_J V_F → VK_m(F)`, `(β_J) ↦ ∑_J {β_J, t_{j_1}, …, t_{j_{m−1}}}`, `J` running over the
`(m − 1)`-subsets of `{1, …, n}`, induces a homeomorphism of `∏_J V_F/g^{−1}(Λ_m(F))`, with the
quotient of the `∗`-product topology, onto `VK_m^top(F)`, and `g^{−1}(Λ_m(F))` is closed.
Consequently `Λ_m(F)` is the intersection of the open subgroups of finite index of `K_m(F)`:
the open subgroups of finite index of `K_m^top(F)` have zero intersection.

**Checks.**

- For `n = 1`, this says that the open subgroups of finite index of `Fˣ` have trivial
  intersection.
- `ℓ^r K_n^top(F)` is open of finite index for `ℓ ≠ p`, and contains `VK_n^top(F)`; these alone
  do not separate `VK_n^top(F)`, so the `p`-part of the theorem is not formal.

*Needs:* §1.3, §2.1, §2.3.

### 2.5 Parshin's residue pairing in characteristic `p`

[Parshin 1984; Fesenko 2000a, §6.4.3; Fesenko 2001, §3.1]. Let `char F = p` and fix an
isomorphism `F ≅ 𝔽_q⸨t_1⸩⋯⸨t_n⸩` of HigherLocalClassFieldTheoryFoundations §0.4, the `t_i` local parameters. Let
`A_r = W_r(𝔽_q)⸨t_1⸩⋯⸨t_n⸩`, the iterated Laurent series ring over `W_r(𝔽_q)` (Mathlib
`LaurentSeries` over a commutative ring). Modulo `℘W_r(F)`, every class of `W_r(F)` is a
convergent `ℤ/p^r`-combination of Teichmüller monomials `[c t_1^{i_1} ⋯ t_n^{i_n}]`, `c ∈ 𝔽_q`,
since `V x ≡ Fr(V x) = p x` modulo `℘`, `Fr` the Witt vector Frobenius. Its lift `w̃ ∈ A_r` replaces each `[c t^𝐢]` by
`[c] t^𝐢`; for `b ∈ Fˣ` written `t^𝐚 θ ∏(1 + θ_𝐢 t^𝐢)` with `θ, θ_𝐢 ∈ R` (1.1), its lift `b̃`
puts `[·]` on the coefficients. **Parshin's pairing** is

`P_r(w, {b_1, …, b_n}) = Tr_{W_r(𝔽_q)/(ℤ/p^r)} Res(w̃ · dlog b̃_1 ∧ ⋯ ∧ dlog b̃_n) ∈ ℤ/p^r`,

where `Res` takes the coefficient of `t_1^{−1} ⋯ t_n^{−1}` in front of
`dt_1 ∧ ⋯ ∧ dt_n`. At `r = 1` it reads
`P_1(a, {b_1, …, b_n}) = Tr_{𝔽_q/𝔽_p} res(a · det(∂b_i/∂t_j)/(b_1 ⋯ b_n))`, and for `n = 1` it is
the residue formula of FunctionFieldArithmetic §4.3. A Witt vector of characteristic `p` is not
determined by its ghost components, so the value at length `r` is computed on these lifts and
not through ghost components in `F`. Two targets make the formula statable:

- **coefficientwise derivations**: a derivation `D` of a commutative ring `A` extends to
  `LaurentSeries A` by `D(∑ a_i X^i) = ∑ D(a_i)X^i`. It is a derivation, continuous for the
  higher topology when `A` is a field, and commutes with the outer `LaurentSeries.derivative`.
  Starting from `LaurentSeries.derivative` on the innermost variable and extending outward gives
  the partial derivatives `∂/∂t_j` on `A_r` and on `LaurentField (⋯ (LaurentField 𝔽_q))`;
- **the iterated residue**: the coefficient of `t_1^{−1} ⋯ t_n^{−1}`, `coeff_{−1}` taken from the
  outermost variable inward. It is `W_r(𝔽_q)`-linear and kills the partial derivatives `∂f/∂t_j`.

Targets: `P_r` does not depend on the isomorphism, the representative or the lifts; it kills
`℘W_r(F)` and is additive in `w`; it is multilinear and symbolic in the `b_i` and sequentially
continuous in each, so it induces `P_r : W_r(F)/℘ × K_n^top(F)/p^r → ℤ/p^r` (2.1); and it has
properties (1)–(3) of [Fesenko 2000a, §6.4.3]:
`P_r(Vw, α) = V P_{r−1}(w, α)`, compatibility with the restriction `W_{r+1} → W_r`, and the
triangular values `P_1(θ_0, {t_1, …, t_n}) = Tr θ_0` and
`P_1(θ_0 θ^{−1} i_l^{−1} t_1^{−i_1} ⋯ t_n^{−i_n}, {1 + θ t_n^{i_n} ⋯ t_1^{i_1}, t_1, …, t̂_l, …, t_n}) = (−1)^{l−1} Tr θ_0`
for `p ∤ i_l`, the sign coming from moving `dt_l/t_l` into place.

**Checks.**

- For `a ∈ 𝔽_q`, `P_1(a, α) = v_F(α) · Tr_{𝔽_q/𝔽_p}(a)`.
- On `𝔽_p((t₁))((t₂))`, `P_1(t_1^{−1}, {1 − t_1, t_2}) = −1`, the residue of
  `−t_1^{−1}(1 − t_1)^{−1} dt_1 ∧ dt_2/t_2`; and `P_1(t_1^{−1}t_2^{−1}, {t_1, t_2}) = 0`.
- At `r = 2`, `w = (0, a) = V[a]` with `Tr_{𝔽_q/𝔽_p}(a) ≠ 0` has both ghost components `0` in
  characteristic `p`, while `w̃ = p[a]` gives `P_2(w, {t_1, …, t_n}) = p·Tr(a) ≠ 0` in `ℤ/p^2`.
- Swapping two entries of `{b_1, …, b_n}` changes the sign of the determinant, matching
  `v_F{t_2, t_1} = −1`.

*Needs:* §§1.1–1.3, §§2.1–2.2; HigherLocalClassFieldTheoryFoundations §0.4; FunctionFieldArithmetic §§3.1, 4.3; FormalLaurentPuiseux L2–L3;
Mathlib `WittVector`, `LaurentSeries`.

### 2.6 Vostokov's map in mixed characteristic

[Vostokov 1985; Vostokov 2000, §8.3, Theorem 1; Fesenko 2001, §3.2]. Let `F` be of mixed
characteristic, `p > 2` and `μ_{p^r} ⊂ F`. Vostokov's map
`V(·,·)_r : (Fˣ)^{n+1} → μ_{p^r}`, defined by the residue formula of §8.3 on lifts to
`k_0{{X_1}}⋯{{X_n}}`, is well defined, independent of the lifts and of the parameters,
multilinear and symbolic, and sequentially continuous, so it induces
`V(·,·)_r : K_n^top(F)/p^r × Fˣ/F^{×p^r} → μ_{p^r}` (2.1), which is nondegenerate. The
Shafarevich basis `t_1, …, t_n`, `ε_J = 1 + θ t_n^{j_n} ⋯ t_1^{j_1}` (`p ∤ gcd(𝐣)`,
`0 < 𝐣 < p𝐞/(p − 1)`) and `ω = ω(a)` computes it: `V({t_1, …, t_n}, ε_J)_r = 1`,
`V({t_1, …, t_n}, ω)_r = ζ_{p^r}`, and for every `θ ∈ Rˣ` there is `θ' ∈ Rˣ` with
`V({1 + θ t_n^{i_n} ⋯ t_1^{i_1}, t_1, …, t̂_l, …, t_n}, 1 + θ' t_n^{pe_n/(p−1) − i_n} ⋯ t_1^{pe_1/(p−1) − i_1})_r = ζ_{p^r}`
for `p ∤ i_l`, `0 < 𝐢 < p𝐞/(p − 1)`. Vostokov's primary elements `E(χ)`, principal units with
prescribed values `V({t_1, …, t_n}, E(χ))_r`, are part of this target [Fesenko 2001, §3.2].

**Checks.**

- `V({t_1, …, t_n}, t_i)_r = 1`: `{t_1, …, t_n, t_i}` is `±{…, −1, …}` by `{t_i, t_i} = {t_i, −1}`,
  so it is `2`-torsion, and `p` is odd. A formula that is not symbolic fails this.

*Needs:* §§1.1–1.3, §2.1, §2.3; HigherLocalClassFieldTheoryFoundations §§0.3–0.4; Mathlib `WittVector`, `PowerSeries.exp`.

### 2.7 The groups `K_n^top(F)/p`

[Fesenko 2000a, §§6.4, 6.7.2; Fesenko 2000b, §7.2; Fesenko 2001, §§4.3, 4.5]. By the method of
§6.4 (a pairing whose values on the generators are triangular), `K_n^top(F)/p` has the following
topological bases. In characteristic `p`, from the triangular values of 2.5: the symbols
`{1 + θ t_n^{i_n} ⋯ t_1^{i_1}, t_n, …, t̂_l, …, t_1}` with `p ∤ gcd(i_1, …, i_n)`,
`l = min{k : p ∤ i_k}`, `θ` in an `𝔽_p`-basis of `K_0`, together with `{t_1, …, t_n}`. In mixed
characteristic with `p > 2` and `ζ_p ∈ F`, from 2.6: the same symbols with
`0 < 𝐢 < p𝐞/(p − 1)`, `𝐞 = 𝐯(p)`, together with the symbols `ω_*(j)` of §6.7.2 and with
`{t_1, …, t_n}`. §6.7.2 omits `{t_1, …, t_n}` in both cases, but the other symbols lie in
`VK_n^top(F)` and `v_F` maps `K_n^top(F)/p` onto `ℤ/p`. If `ζ_p ∉ F`, pass to `F(ζ_p)`, of
degree prime to `p`, and back.

In every degree `1 ≤ m ≤ n + 1` the bases have the same shape, the last entries running over
subsets. For `J = {j_1 < ⋯ < j_{m−1}} ⊆ {1, …, n}` write `t_J` for the entries
`t_{j_1}, …, t_{j_{m−1}}`. Then `K_m^top(F)/p` has the topological basis:

- the symbols `{1 + θ t_n^{i_n} ⋯ t_1^{i_1}, t_J}` with `|J| = m − 1`, `p ∤ gcd(𝐢)`,
  `l = min{k : p ∤ i_k} ∉ J` and `θ` in an `𝔽_p`-basis of `K_0`, with `𝐢 > 0`, and
  moreover `𝐢 < p𝐞/(p − 1)` in mixed characteristic;
- in mixed characteristic with `ζ_p ∈ F`, the symbols
  `{1 + θ_* t_n^{pe_n/(p−1)} ⋯ t_1^{pe_1/(p−1)}, t_J}` for every `J` with `|J| = m − 1`, where
  `θ_* ∈ μ_{q−1}` is chosen as in §6.7.2;
- the symbols `{t_{J'}}` with `|J'| = m`.

The symbols `{θ, t_J}` with `θ ∈ R` vanish modulo `p`, as `q − 1` is prime to `p`. The symbols
listed generate by [Fesenko 2001, §4.3] and §4.6, Theorem there (the map
`∏_J V_F → VK_m^top(F)`, `(β_J) ↦ Σ_J {β_J, t_J}`). In characteristic `p` independence is
Parshin's theorem below. In mixed characteristic it is checked with Vostokov's map against
`K_{n+1−m}^top(F)/p` [Fesenko 2001, §4.3; Fesenko 1991a, §§3–4]. For `m = n` this is the list
above, `ω_*(j)` being the symbol with `J = {1, …, n} ∖ {j}`. For `m = n + 1` it is the single
symbol `{1 + θ_* t_n^{pe_n/(p−1)} ⋯ t_1^{pe_1/(p−1)}, t_1, …, t_n}` when `ζ_p ∈ F`, and nothing
otherwise, matching `K_{n+1}^top(F)/p ≅ Hom(Gal(F^pur/F), μ_p)` for `ζ_p ∈ F` [Fesenko 2001,
§4.7]. The torsion step of 2.8 uses the basis in degree `m − 1`. §6.7.2 states the bases without
a condition on `p` but derives them from Vostokov's map, so in mixed characteristic with `n ≥ 2`
this target is for odd `p` (Conventions).

For `n = 1` and every `p` the bases are classical and need no pairing. The degrees are
`m = 1, 2`. In degree one the basis is a uniformizer `π` of `F` together with the principal
units of [Fesenko–Vostokov 2002, Ch. I, Proposition (6.4)]: `1 + θπ^i` with `p ∤ i`,
`0 < i < pe/(p − 1)`, and, when `(p − 1) ∣ e`, the units `1 + ηπ^{pe/(p−1)}` of that
Proposition. They form a topological basis of `U_{1,F}/U_{1,F}^p` by Corollary (1) of (6.5)
there when `ζ_p ∉ F`. When `ζ_p ∈ F`, Corollary (2) there makes them a basis modulo `p^r`, for
the largest `r` with `ζ_{p^r} ∈ F`, and reducing modulo `p` gives the basis. In degree two,
Moore's theorem (KTheoryFiniteLocalFields §3.5) identifies `K_2^top(F)` with `μ(F)` through
the Hilbert symbol of order `|μ(F)|`. So `K_2^top(F)/p` is `ℤ/p` when `ζ_p ∈ F` and `0`
otherwise, and its basis is the single symbol `{1 + θ_* π^{pe/(p−1)}, π}` listed above for
`m = n + 1`.

In characteristic `p` the basis refines to Parshin's structure theorem [Fesenko 2000b, §7.2,
Theorem 1; Fesenko 2001, §4.5]: for the subgroups `E_J ⊆ V_F` generated by the `1 + θ t^𝐢`,
`p ∤ gcd(𝐢)`, whose smallest index `l` with `p ∤ i_l` is not in `J`, `∏_J E_J → VK_m^top(F)` is
an isomorphism and a homeomorphism. So `K_m^top(F)` has no `p`-torsion in characteristic `p`
[Fesenko 2000b, §7.2, Corollary].

**Checks.**

- In characteristic `p`, `K_n^top(F)/p` is not finitely generated, unlike `K_n^top(F)/ℓ` for
  `ℓ ≠ p`.
- On `𝔽_p((t₁))((t₂))`, `{1 − t_1, t_2} ∉ pK_2^top(F)`, since `P_1(t_1^{−1}, {1 − t_1, t_2}) = −1`
  (2.5).
- `n = 1`, `F = ℚ_2`: `π = 2`, `e = 1`, `pe/(p − 1) = 2`, and the basis is `2`, `3 = 1 + 2` and
  `5 = 1 + 2²`, so `|ℚ_2ˣ/ℚ_2^{×2}| = 8`, the classical order `p · |μ_p(F)| · p^{[F:ℚ_p]}`.
- `m = 1`: the list is `t_1, …, t_n` (the symbols `{t_{J'}}`, `|J'| = 1`) and principal units, a
  topological basis of `Fˣ/Fˣᵖ`. For `n = 1` it is the classical basis.

*Needs:* §§2.3–2.6; HigherLocalClassFieldTheoryFoundations §0.3; KTheoryFiniteLocalFields §3.5.

### 2.8 Fesenko's theorem

[Fesenko 2000a, §6.6, Theorems 2–3; Fesenko 2001, §4.5, Theorem, and §4.7, Theorem]. For `F`
of characteristic `p`, and for `F` of mixed characteristic with `p > 2` or `n = 1`,
`Λ_m(F) = ⋂_{l ≥ 1} lK_m(F)`, and it is a divisible group, so `K_m^top(F)` has no nonzero
infinitely divisible elements. In characteristic `p`, `K_m^top(F)` has no `p`-torsion (2.7). In
mixed characteristic with `p > 2` or `n = 1`, if `ζ_{p^r} ∈ F`, the `p^r`-torsion of
`K_m^top(F)` is `{ζ_{p^r}}·K_{m−1}^top(F)`. One inclusion is the bullet *Divisible elements are
in `Λ`* of 2.3.

- **Characteristic `p`** [Fesenko 2000a, §6.6, Theorem 2]. The differential symbol
  `K_m(F)/p → Ω^m_F` is injective and continuous, and `Ω^m_F` is Hausdorff, so
  `Λ_m(F) ⊆ pK_m(F)`. Since `K_m^top(F)` has no `p`-torsion (2.7), `Λ_m(F) = pΛ_m(F)`.
- **Mixed characteristic, first step** [Fesenko 2001, §4.7, proof of (i), case `r = 1`].
  `Λ_m(F) ⊆ pVK_m(F)`. After adjoining `μ_p` (its degree is prime to `p`, and `VK_m(F)` is
  `l`-divisible for `l` prime to `p`), the intersection of the open subgroups of `VK_m(F)`
  containing `pVK_m(F)` is `pVK_m(F)`. Comparing the topological basis of `VK_m^top(F)/p` (2.7)
  with Bloch and Kato's description of the quotients `U^iK_m(F) + pK_m(F)/U^{i+1}K_m(F) + pK_m(F)`
  (HigherLocalClassFieldTheoryFoundations §2.3) gives `VK_m(F)/p = VK_m^top(F)/p`, and the basis of 2.7 then shows that the intersection
  is `pVK_m(F)`. [Fesenko 2000a, §6.6, proof of Theorem 3] derives this step from Bloch and Kato's description alone,
  without saying where the open subgroups come from; they come from the basis of 2.7.
- **Mixed characteristic, induction on `r`** [Fesenko 2001, §4.7, proof of the Theorem]. The
  claim is that `p^r VK_m(F)` is the intersection of the open subgroups of `VK_m(F)` that contain
  it. Use the pairing
  `(α, χ)_r : K_m(F)/p^r × H^{n+1−m}(F, μ_{p^r}^{⊗(n−m)}) → H^{n+1}(F, μ_{p^r}^{⊗n})`: the norm
  residue symbol `K_m(F)/p^r → H^m(F, μ_{p^r}^{⊗m})` followed by the cup product. The symbol is
  KTheoryFiniteLocalFields §3.0a (in characteristic `0`, `p` is invertible in `F`; Bloch and
  Kato's Theorem (5.12) is this case), and the cup product is ProfiniteCohomology Layer 12. An
  element `α` of the intersection lies in `A_χ = {α : (α, χ)_r = 0}` for every `χ`. Take
  `L = F(μ_{p^r})` with `[L : F] = p^s`. By induction `α = N_{L/F} β` with `β ∈ VK_m(L)`, so `β`
  is orthogonal to `res H^{n+1−m}(F)`. Over `L`, `K_{n+1}(L)/p^r = K_{n+1}^top(L)/p^r ≅ μ_{p^r}`
  through `V(·,·)_r`, by induction on `r` with the primary elements of 2.6, and with the norm
  residue isomorphism in degree `n + 1` this identifies `(·,·)_{r,L}` with `V(·,·)_r` up to these
  identifications. So `β` is annihilated by `i_{F/L}K_{n+1−m}(F)` under `V(·,·)_r`,
  hence `β ∈ (σ − 1)K_m(L) + p^{r−s} i_{F/L}K_m(F) + p^r K_m(L)` for a generator `σ` of
  `Gal(L/F)`, and `α ∈ p^r K_m(F)`. As `K_m(F)/VK_m(F)` has no `p`-torsion (2.3),
  `α ∈ p^r VK_m(F)`.
- **The torsion.** The coefficient sequence `0 → μ_{p^s}^{⊗m} → μ_{p^{s+1}}^{⊗m} → μ_p^{⊗m} → 0`,
  compared with the symbol, gives `px ∈ Λ_m(F) ⇒ px ∈ ⋂_r p^r K_m(F)`, so
  `x = {ζ_p}·a_r + p^{r−1}b_r`; the `a_r` form a Cauchy sequence in a complete quotient of
  `K_{m−1}^top(F)`, read in the topological basis of 2.7 in degree `m − 1`, whose limit gives
  `x = {ζ_p}·y` [Fesenko 2001, §4.7, proof of (ii)].

This target builds four things:

- that `A_χ` is open [Fesenko 2001, §4.7, Lemma];
- the projection formula `(N_{L/F} β, χ)_{r,F} = (β, res χ)_{r,L}`, from §3.0a's compatibility of
  the symbol with norms and corestriction and Layer 12's projection formula;
- the identification `K_{n+1}(L)/p^r ≅ μ_{p^r}` through `V(·,·)_r` for `μ_{p^r} ⊂ L`;
- the annihilator of `i_{F/L}K_{n+1−m}^top(F)` under `V(·,·)_r` on `K_m^top(L)/p^r`, which is
  `(σ − 1)K_m^top(L) + p^{r−s} i_{F/L}K_m^top(F) + p^r K_m^top(L)` [Fesenko 2001, §4.3, Lemma].

The proof in [Fesenko 2001] runs through `V(·,·)_r`, which §3.2 there defines for odd `p`,
from the first step on. The statement of [Fesenko 2001, §4.7, Theorem] is made for every `p`,
but in mixed characteristic with `n ≥ 2` this target is for `p > 2` (Conventions). For `n = 1`
it holds for every `p` and needs no pairing, degree by degree:

- `m = 1`: `Λ_1(F) = 1`, since `Fˣ` has no nonzero infinitely divisible elements, and the
  `p^r`-torsion of `Fˣ` is `μ_{p^r}`, which is `{ζ_{p^r}}` times `K_0^top(F) = ℤ`.
- `m = 2`: Moore's theorem (KTheoryFiniteLocalFields §3.5). `K_2(F)` is the direct sum of its
  maximal divisible subgroup, the kernel of the Hilbert symbol `h` of order `w = |μ(F)|`, and a
  torsion subgroup that `h` maps onto `μ(F)`. The Hilbert symbol is continuous on `Fˣ × Fˣ`,
  so `ker h` is open and contains `Λ_2(F)`; being divisible, it lies in `Λ_2(F)` (2.3). So
  `Λ_2(F) = ker h = ⋂_l lK_2(F)` is divisible, and `K_2^top(F) ≅ μ(F)`. The `p^r`-torsion is
  `{ζ_{p^r}}·Fˣ`: write `ζ_{p^r} = ζ_w^{w/p^r}`, so `h{ζ_{p^r}, a} = h{ζ_w, a}^{w/p^r}`, and
  `a ↦ h{ζ_w, a}` is onto `μ_w` by nondegeneracy of `h`, since `ζ_w` has order `w` in
  `Fˣ/F^{×w}`: a `w`-th root of `ζ_w^{w/ℓ}`, for a prime `ℓ ∣ w`, would be a root of unity of
  order not dividing `w`.
- `m ≥ 3`: `K_m(F)` is uniquely divisible (KTheoryFiniteLocalFields §6.10), so
  `Λ_m(F) = K_m(F)` and `K_m^top(F) = 0`.

**Checks.**

- `F = ℚ_2`, `m = 2`: `K_2^top(ℚ_2) ≅ μ(ℚ_2) = {±1}`, generated by `{5, 2}` since
  `(5, 2)_2 = −1`, and its `2`-torsion is `{−1}·ℚ_2ˣ` since `(−1, −1)_2 = −1`.

*Needs:* §2.1, §§2.3–2.4, §§2.6–2.7; HigherLocalClassFieldTheoryFoundations §2.3; K2SymbolsBrauer §10.24; KTheoryFiniteLocalFields §§3.0,
3.0a, 3.5, 6.10; ProfiniteCohomology Layers 10 and 12.

### 2.9 Norms

[Fesenko 2000a, §6.8; Fesenko 2001, §4.8]. For finite `L/F`, Kato's norm
`N_{L/F} : K_n(L) → K_n(F)` (K2SymbolsBrauer §10.24) maps `Λ_n(L) = ⋂ lK_n(L)` into
`Λ_n(F) = ⋂ lK_n(F)` (2.8) and descends to `N_{L/F} : K_n^top(L) → K_n^top(F)`. It is transitive,
and `v_F ∘ N_{L/F} = f(L/F) · v_L` (HigherLocalClassFieldTheoryFoundations §1.2), which is the formula
`v(N_{L/F}K_n^top(L)) = |L ∩ F^pur : F| v(K_n^top(F))` of axiom (A2). The inclusion
`i_{F/L} : K_n^top(F) → K_n^top(L)` is induced by `F ⊆ L`, and `N_{L/F} ∘ i_{F/L} = [L : F]`.
`Gal(L/F)` acts on `K_n^top(L)` for Galois `L/F`, compatibly with norms.

- **Norms of units** [Fesenko 2000a, §6.8.1, Proposition]. Let `L/F` be cyclic of prime degree
  `ℓ` with `f(L/F) = 1`. Then `L = F(t_{s,L})` for some `s` and a local parameter `t_{s,L}` of
  `L` replacing `t_s`. If `ℓ = p` and `σt_{s,L}/t_{s,L} = 1 + θ_0 t_n^{r_n} ⋯ t_{s,L}^{r_s} ⋯ t_1^{r_1} + ⋯`,
  the field norm on the graded pieces `u_𝐢` of the rank-`n` unit filtration (HigherLocalClassFieldTheoryFoundations §0.3) is: below `𝐫`,
  `θ ↦ θ^p` onto `u_{(pi_1, …, i_s, …, pi_n)}`; at `𝐫`, `θ ↦ θ^p − θθ_0^{p−1}`; above `𝐫`,
  `θ ↦ −θθ_0^{p−1}`, from `u_{(j_1 + r_1, …, pj_s + r_s, …, j_n + r_n)}` to
  `u_{(j_1 + pr_1, …, j_s + r_s, …, j_n + pr_n)}`.
- **Openness** [Fesenko 2000a, §6.8.2, Corollary 2; Fesenko 2001, §4.8, (1)–(2)]. Under
  `N_{L/F}`, images of closed subgroups are closed, preimages of open subgroups are open, and
  images of open subgroups are open; so `N_{L/F}K_n^top(L)` is open. The proof reduces to prime degree and uses
  the previous bullet and 2.4.

**Checks.**

- In degree one `N_{L/F}` is the field norm.
- `v_F ∘ N_{F_d/F} = d · v_{F_d}`, so `{t_1, …, t_n}` is not a norm from `F_d` for `d ≥ 2`.

*Needs:* §1.3, §2.2, §2.4, §2.8; HigherLocalClassFieldTheoryFoundations §§0.3, 0.5, 1.2; K2SymbolsBrauer §10.24.

### Examples

For `F = 𝔽_p((t₁))((t₂))` and `ℓ ∣ p − 1`, `K_2^top(F)/ℓ ≅ (ℤ/ℓ)^3` (2.3), and
`{1 − t_1, t_2} ∉ pK_2^top(F)`, detected by Parshin's pairing (2.5, 2.7).

### Dependencies

Layer 1; HigherLocalClassFieldTheoryFoundations Layers 0–2; K2SymbolsBrauer §§5.4, 9.11, 9.16, 9.17, 10.24; KTheoryFiniteLocalFields §§3.0,
3.0a, 3.5, 6.10; ProfiniteCohomology Layers 10 and 12; FunctionFieldArithmetic §3.1;
FormalLaurentPuiseux L2–L3.

## Layer 3: the class field axioms

Fesenko's axioms [Fesenko 2000c, §10.1] for the pair `F^pur/F` and `F ↦ K_n^top(F)`: (A1) is
HigherLocalClassFieldTheoryFoundations §0.6, (A2) is 2.2 with 2.9, and this layer proves (A3) and (A4).

### 3.1 Purely unramified extensions

For `L = F_d` with generator `σ = Frob_F`:

- (A3a) `|K_n^top(F) : N_{L/F}K_n^top(L)| = d`, and `N_{L/F}K_n^top(L) = {α : d ∣ v_F(α)}`;
- (A3b) in characteristic `p`, the sequence `0 → K_n^top(F) →(i_{F/L}) K_n^top(L) →(1−σ) K_n^top(L)`
  is exact [Fesenko 2000c, §10.2, Theorem 1; Fesenko 2000b, §7.5 for `p`-extensions;
  Fesenko 1991b, Theorem 3.3 for degree prime to `p`].

Every element of `VK_n^top(F)` is a norm from `VK_n^top(F_d)`. So is every symbol
`{θ, t_{j_1}, …, t_{j_{n−1}}}` with `θ ∈ Rˣ`: `θ = N_{F_d/F}θ'` for some `θ' ∈ μ_{q^d−1}`, and
`{θ, t_{j_1}, …} = N_{F_d/F}{θ', t_{j_1}, …}` by the projection formula. By 2.3 these generate
the kernel of `v_F`, which is `VK_n^top(F) ⊕ (ℤ/(q − 1))^n` and not `VK_n^top(F)` alone, so the
norm group is the preimage of `dℤ` under `v_F`. ([Fesenko 2000c, §10.1] names the kernel as
`VK_n^top(F)`; the conclusion is unaffected.)

**Checks.**

- (A3b) fails in mixed characteristic. For `k = ℚ_p(ζ_p)`, `ω ∈ k` a `p`-primary element and `π`
  a prime of `k` with `{ω, π}` generating `K_2(k)/p`, put `F = k{{t}}`: then
  `{ω, π} ∉ pK_2^top(F)`, but its image in `K_2^top(F(ω^{1/p}))` is `0`, while `F(ω^{1/p})/F` is
  purely unramified of degree `p` [Fesenko 2000c, §10.3.2, Example]. This is why Layer 4 takes
  another route in mixed characteristic.
- `{t_1, …, t_n}` generates `K_n^top(F)/N_{F_d/F}K_n^top(F_d) ≅ ℤ/d`.

*Needs:* §§2.2–2.3, §2.5, §2.7, §2.9; HigherLocalClassFieldTheoryFoundations §0.6.

### 3.2 Cyclic extensions of prime degree

[Fesenko 2000a, §6.8; Fesenko 2001, §4.8]. Let `L/F` be cyclic of prime degree `ℓ` with
generator `σ`.

- (a) `K_n^top(L) = {Lˣ}·i_{F/L}K_{n−1}^top(F)` [§6.8.2].
- (b) `K_n^top(F)/ℓ ⊕ K_n^top(L)/ℓ →(i_{F/L} ⊕ (1−σ)) K_n^top(L)/ℓ →(N_{L/F}) K_n^top(F)/ℓ` is
  exact [§6.8.3, Theorem 4; Fesenko 2001, §4.8, Theorem], by explicit calculation in the bases of
  2.3 (`ℓ ≠ p`) and 2.7 (`ℓ = p`), adjoining `ζ_ℓ` if necessary. Hence (A4a)
  `K_n^top(L) →(1−σ) K_n^top(L) →(N_{L/F}) K_n^top(F)` is exact [Fesenko 2001, §4.8], using the
  description of the torsion of `K_n^top` (2.3 away from `p`, 2.8 at `p`). For `n = 1` and every
  `p`, (b) and (A4a) are Hilbert's Theorem 90 for `L/F`: if `N_{L/F}x = a^ℓ` with `a ∈ Fˣ`, then
  `N_{L/F}(x/a) = 1` and `x/a = σy/y`. Axiom (A4) asks for prime degree only
  [Fesenko 2000c, §10.1]. [§6.8.3, Corollary] states (A4a) for every cyclic
  `L/F` without proof; this roadmap needs the composite case only for `F_d`, which 3.5 proves.
- (c) (A4b) `|K_n^top(F) : N_{L/F}K_n^top(L)| = ℓ` [§6.8.2, Corollary 1]. If `f(L/F) = ℓ`, `L` is
  `F_ℓ` and 3.1(A3a) applies, with generator `{t_1, …, t_n}`. If `f(L/F) = 1` and `ℓ ≠ p`, a
  generator is `{θ_*, t_1, …, t̂_s, …, t_n}` with `θ_* ∈ μ_{q−1} ∖ μ_{q−1}^ℓ`. If `f(L/F) = 1`
  and `ℓ = p`, then `L = F(t_{s,L})` for a local parameter `t_{s,L}` of `L` replacing `t_s`, and
  `σt_{s,L}/t_{s,L} = 1 + θ_0 t_n^{r_n} ⋯ t_{s,L}^{r_s} ⋯ t_1^{r_1} + ⋯`. The norm on the graded
  pieces `u_𝐢` of the rank-`n` unit filtration is given by the three cases of 2.9
  [Fesenko 1991a, Proposition 4.1; Fesenko 1991b, Proposition 3.1]. The class of
  `{1 + θ_* t_n^{pr_n} ⋯ t_s^{r_s} ⋯ t_1^{pr_1}, t_1, …, t̂_s, …, t_n}`, with `θ̄_*` outside the image
  of `θ ↦ θ^p − θθ_0^{p−1}` on `K_0`, generates the quotient. For `n = 1` this is the classical
  computation of [Fesenko–Vostokov 2002, Ch. IV, (1.5)], for every `p`.

**Checks.**

- For the Artin–Schreier extension `y^p − y = t_1^{−1}` of `𝔽_p((t₁))((t₂))`, the symbol
  `{1 − t_1, t_2}` is not a norm (5.2 detects it), so it generates the quotient of order `p`.
- The filtration by powers of `t_n𝒪_F` cannot carry the computation for `ℓ = p`: by the Check
  of HigherLocalClassFieldTheoryFoundations §0.3 it does not separate the generators `1 + θ t_n^{i_n} ⋯ t_1^{i_1}` of `V_F`.

*Needs:* §2.3, §2.7, §§2.8–2.9, §3.1; HigherLocalClassFieldTheoryFoundations §0.3.

### 3.3 Norm groups determine cyclic extensions in characteristic `p`

(A4c) In characteristic `p`, for cyclic `L/F` and `L'/F` of the same prime degree,
`N_{L/F}K_n^top(L) = N_{L'/F}K_n^top(L')` implies `L = L'` [Fesenko 2000c, §10.2, by the
Proposition of §6.8.1; Fesenko 1991b, pp. 1118–1119].

**Checks.**

- `F_ℓ` and an Artin–Schreier extension of degree `ℓ = p` have different norm groups: the first
  is `v_F^{−1}(pℤ)`, which contains `{1 − t_1, t_2}`.

*Needs:* §§3.1–3.2.

### 3.4 The prime-to-`p` axioms in mixed characteristic

[Fesenko 2000c, §10.3.1]. For `F` of mixed characteristic, `VK_n^top(F) = ⋂_{(l,p)=1} lK_n^top(F)`,
and the axioms (A1)–(A4), including (A3b), hold for `K'_n(F) = K_n^top(F)/VK_n^top(F)` and the
extensions of degree prime to `p`. `K'_n(F) ≅ ℤ ⊕ (ℤ/(q − 1))^n` by 2.3, and the axioms are
computed in this basis and with the tame symbol.

**Checks.**

- `K'_n(F)/ℓ = K_n^top(F)/ℓ` for every prime `ℓ ≠ p`, and `K'_n(F)/p ≅ ℤ/p` through `v_F`: the
  quotient keeps exactly the prime-to-`p` information.

*Needs:* §2.3, §2.9, §§3.1–3.2.

### 3.5 The third axiom for purely unramified extensions

Axiom (A3c) is the exactness of `K_n^top(L) →(1−σ) K_n^top(L) →(N_{L/F}) K_n^top(F)` for
`L = F_d`. For `d` prime it is (A4a) of 3.2. For composite `d`, induct along
`F ⊂ M = F_{d'} ⊂ L` with `d' ∣ d` and `1 < d' < d`. If `N_{L/F}x = 0`, the case `M/F` gives
`N_{L/M}x = (1 − σ)y` with `y ∈ K_n^top(M)`. Subtracting a multiple of `i_{F/M}{t_1, …, t_n}`,
which is fixed by `σ` and has `v_M = 1`, makes `v_M(y) = 0`, so `y = N_{L/M}z` by 3.1 for `L/M`.
Then `N_{L/M}(x − (1 − σ)z) = 0`, because `N_{L/M}` commutes with `σ`. The case `L/M` gives
`x − (1 − σ)z ∈ (1 − σ^{d'})K_n^top(L)`, which lies in `(1 − σ)K_n^top(L)`.

**Checks.**

- For `d = 4` the induction runs through `M = F_2`: the case `d = 2` is used for `F_2/F` and for
  `F_4/F_2`, and `1 − σ^2 = (1 + σ)(1 − σ)` puts the correction in `(1 − σ)K_n^top(F_4)`.

*Needs:* §3.1, §3.2.

### Examples

For `F = 𝔽_p((t₁))((t₂))` and `L = F(y)`, `y^p − y = t_1^{−1}`: `|K_2^top(F) : N_{L/F}K_2^top(L)| = p`,
with `{1 − t_1, t_2}` outside the norm group and `{t_1, t_2}` inside it.

### Dependencies

Layers 1–2; HigherLocalClassFieldTheoryFoundations Layers 0–1.

## Layer 4: reciprocity

### 4.1 The Neukirch–Fesenko map

[Fesenko 2000c, §10.1]. For `L/F` finite Galois and `σ ∈ Gal(L/F)`, choose
`σ̃ ∈ Gal(LF^pur/F)` with `σ̃|_L = σ` and `σ̃|_{F^pur} = Frob_F^i`, `i ≥ 1`; let `Σ` be its fixed
field, a finite extension of `F`, and put
`Υ_{L/F}(σ) = N_{Σ/F}Π_Σ mod N_{L/F}K_n^top(L)`, where `Π_Σ ∈ K_n^top(Σ)` is any element with
`v_Σ(Π_Σ) = 1`, for instance the symbol of a system of local parameters of `Σ`. It does not
depend on `Π_Σ`: two choices differ by an element of the kernel of `v_Σ`, `ΣL/Σ` is purely
unramified, and that kernel lies in `N_{ΣL/Σ}K_n^top(ΣL)` (3.1). Nor does it depend on `σ̃`. It is compatible with norms: for
`F ⊆ E ⊆ L`, `N_{E/F} ∘ Υ_{L/E} = Υ_{L/F}` on `Gal(L/E)`.

**Checks.**

- `Υ_{F_d/F}(Frob_F) = {t_1, …, t_n}`: take `σ̃ = Frob_F` on `F_dF^pur = F^pur`, so `Σ = F`.
- With `σ̃ = Frob_F^{1+d}` instead, `Σ = F_{1+d}` and `N_{Σ/F}{t_1, …, t_n} = (1 + d){t_1, …, t_n}`,
  the same class modulo `N_{F_d/F}K_n^top(F_d) = v_F^{−1}(dℤ)`.

*Needs:* §2.9, §3.1; HigherLocalClassFieldTheoryFoundations §0.6.

### 4.2 Reciprocity by the class field axioms

[Fesenko 2000c, §§10.1–10.2]. If (A1)–(A3) hold, `Υ_{L/F}` is a homomorphism; if moreover (A4)
holds, it induces an isomorphism `Υ^ab_{L/F} : Gal(L/F)^ab → K_n^top(F)/N_{L/F}K_n^top(L)` for
every finite Galois `L/F`. The proof defines, after Hazewinkel, an explicit inverse
`Ψ_{L/F} : K_n^top(F)/N_{L/F}K_n^top(L) → Gal(L/F)^ab` and shows `Ψ_{L/F} ∘ Υ^ab_{L/F} = id`. In characteristic `p` all axioms hold (Layer 3; [§10.2, Theorem 1]); in mixed
characteristic they hold for `K'_n` and extensions of degree prime to `p` (3.4).

**Checks.**

- For `L = F_d` the isomorphism sends `Frob_F` to the class of `{t_1, …, t_n}`, a generator of
  `ℤ/d` (3.1).

*Needs:* §4.1, Layer 3.

### 4.3 Artin–Schreier trees in mixed characteristic

[Fesenko 2000c, §10.4]. Let `F` be of mixed characteristic. A `p`-extension `L/F` is an
**Artin–Schreier tree** if there is a tower `F = F_0 ⊂ ⋯ ⊂ F_r = L` with each `F_i/F_{i−1}`
cyclic of degree `p` generated by a root of `X^p − X − a`, `a ∈ F_{i−1}`; it is **strong** if
every cyclic subextension `M/E` of degree `p` with `F ⊆ E ⊆ M ⊆ L` is of that form. `L/F` is
totally ramified if `L ∩ F^pur = F`. Targets:

- the properties (1)–(4) of §10.4.1: if `μ_p ⊄ F` every `p`-extension is an Artin–Schreier tree,
  and if `μ_p ⊂ F`, `F(a^{1/p})/F` is one exactly when `aF^{×p} ⊆ V_F F^{×p}`; every totally
  ramified cyclic `L/F` of degree `p` lies in a totally ramified Galois Artin–Schreier tree; for
  every totally ramified finite Galois `p`-extension `L/F` there is a totally ramified finite
  `p`-extension `Q/F` with `LQ/Q` a strong Artin–Schreier tree and `L^pur ∩ Q^pur = F^pur`; and
  for a totally ramified Artin–Schreier tree `L/F` of degree `p`,
  `v_{L^pur}(K_n^top(L^pur)^{Gal(L/F)}) = pℤ`;
- Proposition 1: for a strong Artin–Schreier tree `L/F`, the sequence
  `1 → Gal(L/F)^ab →(g) VK_n^top(L^pur)/I(L|F) →(N) VK_n^top(F^pur) → 0` is exact, where
  `g(σ) = σΠ − Π` for `v_L(Π) = 1` and `I(L|F) = ⟨σα − α : α ∈ VK_n^top(L^pur)⟩`, and
  `K_n^top(L^pur)` is the colimit over finite subextensions;
- the Corollary: the map `Ψ_{L/F} : VK_n^top(F)/N_{L/F}VK_n^top(L) → Gal(L/F)^ab`,
  `α ↦ g^{−1}((Frob_L − 1)β)` for `N_{L^pur/F^pur}β = i_{F/F^pur}α`;
- Proposition 2: `Ψ_{L/F} ∘ Υ^ab_{L/F}` is the identity for strong Artin–Schreier trees;
- Theorem 2: `Υ^ab_{L/F}` is an isomorphism for every finite Galois `p`-extension `L/F`,
  through the norm square from `LQ/Q` to `L/F` given by property (3), and induction on the
  degree for surjectivity.

**Checks.**

- If `μ_p ⊂ F` and `F` is two-dimensional with parameters `t_1, t_2`, `F(t_1^{1/p})/F` is not an
  Artin–Schreier tree, and the construction of property (2) embeds it in one.
- `Ψ_{L/F}` cannot be defined for Artin–Schreier trees that are not strong; the example of 3.1 is
  the obstruction [§10.4.2, Remark].

*Needs:* §2.9, §§3.1–3.2, §4.1.

### 4.4 Reciprocity at finite level

For every finite Galois `L/F`, `Υ^ab_{L/F} : Gal(L/F)^ab → K_n^top(F)/N_{L/F}K_n^top(L)` is an
isomorphism. In characteristic `p` this is 4.2. In mixed characteristic, 4.2 for `K'_n` gives it
for `ℓ`-extensions with `ℓ ≠ p`, and 4.3 for `p`-extensions; the general case follows by
restriction to the Sylow fixed fields `L_ℓ` of `L`, through the norm compatibility of 4.1 and
`N_{L_ℓ/F} ∘ i_{F/L_ℓ} = [L_ℓ : F]`, prime to `ℓ`. Consequences:

- **norm limitation**: `N_{L/F}K_n^top(L) = N_{L'/F}K_n^top(L')` for `L'` the largest abelian
  subextension of `L/F`;
- for abelian `L/F`, `Ψ_{L/F} = (Υ^ab_{L/F})^{−1}` composed with the quotient map, compatible
  with restriction for `L ⊆ L'`;
- `L ↦ N_{L/F}K_n^top(L)` is injective and inclusion-reversing on finite abelian extensions, and
  `N_{LL'/F} = N_{L/F} ∩ N_{L'/F}`, `N_{L∩L'/F} = N_{L/F} + N_{L'/F}`;
- for finite separable `M/F`, `N_{M/F}K_n^top(M)` is open (2.9) of finite index, as it contains
  the norm group of the Galois closure;
- every subgroup of `K_n^top(F)` containing `N_{M/F}K_n^top(M)` for a finite separable `M/F` is
  `N_{L/F}K_n^top(L)` for a unique finite abelian `L/F`.

**Checks.**

- `|K_n^top(F) : N_{L/F}K_n^top(L)| = [L : F]` for abelian `L/F`; for `L = F(μ_3, t_1^{1/3})`
  with `q ≡ 2 mod 3`, `Gal(L/F) ≅ S_3` and the index is `2`, that of `F_2 = F(μ_3)`.

*Needs:* §2.9, §§4.1–4.3.

### 4.5 The absolute map

`Ψ_F : K_n^top(F) → Gal(F^ab/F)` is the limit of the `Ψ_{L/F}`: for every finite abelian `L/F`,
`α ∈ N_{L/F}K_n^top(L)` exactly when `Ψ_F(α)` is trivial on `L`, and every element of
`Gal(L/F)` is such a restriction. `Ψ_F` is continuous, with dense image [Fesenko 2000c, §10.4].

**Checks.**

- `Ψ_F` is not onto: its image misses the elements of `Gal(F^pur/F) ≅ Ẑ` outside `ℤ`, by 4.6.

*Needs:* §4.4.

### 4.6 Normalization and functoriality

`Ψ_F(α)|_{F^pur} = Frob_F^{v_F(α)}`; for finite separable `L/F`, `Ψ_F ∘ N_{L/F}` is `Ψ_L`
followed by `Gal(L^ab/L) → Gal(F^ab/F)`; for `τ ∈ G_F`, `Ψ_{τL}(τα) = τΨ_L(α)τ^{−1}`. The residue
`∂ : K_n^top(F) → K_{n−1}^top(K_{n−1})` is compatible with `Ψ_F` and `Ψ_{K_{n−1}}` through the
map from `Gal(F^ab/F)` to the Galois group of the maximal abelian extension of `K_{n−1}`, read on
the extensions of `F` unramified for its discrete valuation [Fesenko 2000c, §10.5, Theorem 3].

**Checks.**

- `Ψ_F({t_1, …, t_n})|_{F^pur} = Frob_F`, and `Ψ_F({t_2, t_1})|_{F^pur} = Frob_F^{−1}` for `n = 2`.
- `Ψ_F({t_1, …, t_n})` fixes `F_d` only for `d = 1`, matching 2.9.

*Needs:* §2.2, §2.9, §4.5; K2SymbolsBrauer §9.11.

### 4.7 Dimension one

For `n = 1`, `Ψ_F({x}) = TauCeti.ClassFieldTheory.artinMap F x`, by the characterization of the
local Artin map (ClassFieldTheory §7.3): `x ↦ Ψ_F({x})` is a homomorphism `Fˣ → G_F^ab` that sends
every uniformizer to a lift of arithmetic Frobenius (4.6), and for every finite abelian `L/F` it
is trivial on `L` exactly on `N_{L/F}Lˣ` (4.5).

**Checks.**

- For `F` a finite extension of `ℚ_p` or of `𝔽_p⸨X⸩`, `K_1^top(F) = Fˣ`, `v_F` is the valuation,
  and `Ψ_F` is `artinMap F`.

*Needs:* §§4.5–4.6; ClassFieldTheory §7.3.

### Examples

On `F = 𝔽_p((t₁))((t₂))`, `Ψ_F({1 − t_1, t_2})` sends a root `y` of `y^p − y = t_1^{−1}` to
`y − 1` (5.2), and `Ψ_F({t_1, t_2})` fixes it.

### Dependencies

Layers 1–3; HigherLocalClassFieldTheoryFoundations Layers 0–1; ClassFieldTheory §7.3.

## Layer 5: pairings, existence and injectivity

### 5.1 The tame pairing

[Fesenko 2000a, §6.4.2]. For `ℓ^r ∣ q − 1`, `a ∈ Fˣ` and `α ∈ K_n^top(F)`,
`(a, α)_{ℓ^r} = (∂^{(n)}{a, α})^{(q−1)/ℓ^r}`, where `∂^{(n)} : K_{n+1}(F) → K_1(K_0) = K_0ˣ` is
the composite of the residues, and `μ_{ℓ^r}(K_0)` is identified with `μ_{ℓ^r}(F)` through `R`.
The source gives the Hilbert symbol as this power of the tame symbol up to sign
[Vostokov 2000, §8.3, Remark]; the conventions fix the sign, as the Checks show. The pairing
`Fˣ/ℓ^r × K_n^top(F)/ℓ^r → μ_{ℓ^r}` is perfect, both sides being finite of order `ℓ^{r(n+1)}`
(2.3). Fesenko's explicit formula for the tame symbol in terms of the matrix `(v_i(α_j))` is part
of this target.

**Checks.**

- On `ℚ_p{{t}}` with `t_1 = t`, `t_2 = p` and `ℓ ∣ p − 1`: `(u, {t, p})_ℓ = u^{(p−1)/ℓ}` for
  `u ∈ μ_{p−1}`, from `Frob_F(u^{1/ℓ}) = u^{p/ℓ}`; and `(t, {t, p})_ℓ = (−1)^{(p−1)/ℓ}`, since
  `∂{t, t, p} = {t̄, t̄} = {t̄, −1}` and `∂{t̄, −1} = −1`. Reversing the residue normalization would
  invert the first value.
- In dimension one this is the tame Hilbert symbol `(u, π)_ℓ = ū^{(q−1)/ℓ}`.

*Needs:* §2.3, §4.6; K2SymbolsBrauer §§9.11, 9.16.

### 5.2 The Artin–Schreier–Witt pairing and Parshin's formula

[Parshin 1984; Fesenko 2000a, §6.4.3; Fesenko 2000b, §§7.2–7.3]. In characteristic `p`,
`[w, α)_r` for `w ∈ W_r(F)/℘W_r(F)` (`aswQuotient`, FunctionFieldArithmetic §3.1).
**Parshin's formula**: `[w, α)_r = P_r(w, α)`, the residue pairing of 2.5. In dimension one this
is the residue formula of FunctionFieldArithmetic §4.3. The pairing
`W_r(F)/℘ × K_n^top(F)/p^r → ℤ/p^r` is nondegenerate on both sides, and the annihilators of
finite subgroups of `W_r(F)/℘` are exactly the open subgroups of finite index of `K_n^top(F)`
containing `p^rK_n^top(F)`.

The sources state nondegeneracy only [Fesenko 2000a, §6.4.3; Fesenko 2000b, §7.2], and [Fesenko
2000c, §10.5] uses the case `r = 1` of the last clause without proof, so its route is this
roadmap's own and does not use 5.4. An annihilator of a finite subgroup is open of finite index,
by the sequential continuity of 2.5. Conversely, let `χ : K_n^top(F)/p → ℤ/p` be a character
vanishing on an open subgroup. The basis symbols of 2.7 with exponent `i` tend to `0` as
`t^i → 0` in `F`, so the exponents `i` with `χ ≠ 0` on the symbol of exponent `i` are, after
negation, the support of an element of `F`. Solving the triangular system of the values of 2.5
term by term, in the order of the exponents, gives `w ∈ F` with `χ = P_1(w, ·)`; the value on
`{t_1, …, t_n}` is matched by a constant `a ∈ 𝔽_q`, by the first Check below. For `r > 1`,
induct along `0 → W_{r−1} → W_r → W_1 → 0` (by `V`), with property (1) of 2.5.

**Checks.**

- For `a ∈ 𝔽_q`, `[a, α)_1 = v_F(α) · Tr_{𝔽_q/𝔽_p}(a)`, both from Parshin's formula (2.5) and
  from `Frob_F(y) − y = Tr(a)` for `y^p − y = a`.
- On `𝔽_p((t₁))((t₂))`, `[t_1^{−1}, {1 − t_1, t_2})_1 = −1`, the two-dimensional reading of the
  Schmid–Witt value `[t^{−1}, 1 − t) = −1` through `∂{1 − t_1, t_2} = 1 − t_1`.
- "Open" alone does not suffice for `n ≥ 2`: on `𝔽_p((t₁))((t₂))` the annihilator of all
  `t_1^k t_2^{−1}`, `k ≥ 1`, is open and contains `pK_2^top(F)`, but has infinite index, since
  for `k` prime to `p`, `t_1^k t_2^{−1}` takes the value `−k ≠ 0` on `{1 + t_2 t_1^{−k}, t_2}` and `0` on
  `{1 + t_2 t_1^{−k'}, t_2}` for `k' ≠ k`.

*Needs:* §§2.4–2.5, §2.7, §§4.5–4.6; FunctionFieldArithmetic §§3.1, 4.3.

### 5.3 The Hilbert pairing for `p > 2`

[Vostokov 1985; Vostokov 2000, §8.3, Theorem 2 and Remark; Fesenko 2000a, §6.4.4]. Let `F` be
of mixed characteristic, `p > 2` and `μ_{p^r} ⊂ F`. Every open subgroup of finite index of
`K_n^top(F)` containing `p^rK_n^top(F)` is the annihilator under Vostokov's map (2.6) of a
subgroup of `Fˣ/F^{×p^r}` [§8.3, Theorem 2]. The Hilbert pairing of the conventions is
`(a, α)_{p^r} = V(α, a)_r^{ε}` for a sign `ε ∈ {±1}`; the source states the agreement up to
sign [§8.3, Remark]. The target determines `ε` by evaluating both sides on
`(ω, {t_1, …, t_n})`: `V({t_1, …, t_n}, ω)_r = ζ_{p^r}` (2.6), against
`(ω, {t_1, …, t_n})_{p^r} = Ψ_F({t_1, …, t_n})(ω^{1/p^r})/ω^{1/p^r}`.

*Needs:* §§2.6–2.7, §§4.5–4.6.

### 5.4 The existence theorem

[Fesenko 2000c, §10.5]. For `n ≥ 2` and `char K_{n−1} = p`, `L ↦ N_{L/F}K_n^top(L)` is an
inclusion-reversing bijection from the finite abelian extensions of `F` in `AlgebraicClosure F`
to the open subgroups of finite index of `K_n^top(F)`. Let `N` be open of prime index `ℓ`.

- If `ℓ ∤ q(q − 1)`, then `K_n^top(F)/ℓ ≅ ℤ/ℓ` through `v_F` (2.3) and `N` is the norm group of
  `F_ℓ` (3.1).
- If `ℓ ∣ q − 1`, `N` is the annihilator of some `⟨a⟩` under the tame pairing (5.1).
- If `char F = p = ℓ`, `N` is the annihilator of some `⟨w⟩` under `[·,·)_1` (5.2).
- If `F` is of mixed characteristic, `ℓ = p` and `μ_p ⊂ F`, `N` is the annihilator of some `⟨a⟩`
  under the Hilbert pairing (5.3; `p > 2` by the conventions) [Fesenko 1991a, Proposition 3.3].
  If `μ_p ⊄ F`, the preimage of `N`
  under `N_{F'/F}`, `F' = F(μ_p)`, has index `p` because `[F' : F]` is prime to `p`, and the
  result for `F'` descends through 4.4.

By Kummer theory (`TauCeti.kummerMap`) or Artin–Schreier theory (FunctionFieldArithmetic §3.1),
and 4.4, such an annihilator is `N_{L/F}K_n^top(L)` for a cyclic `L/F` of degree `ℓ`. A general
`N` of finite index lies in an open subgroup `N_1 = N_{L/F}K_n^top(L)` of prime index; the
preimage of `N` under `N_{L/F}` is open (2.9) of smaller index in `K_n^top(L)`, hence by
induction a norm group from some `M/L`, so `N` contains `N_{M/F}K_n^top(M)` and is an abelian
norm group by 4.4.

**Checks.**

- For `ℓ ≠ p`, `ℓ^rK_n^top(F)` is the norm group of the maximal abelian extension of exponent
  `ℓ^r`.
- `v_F^{−1}(dℤ)` is the norm group of `F_d`.

*Needs:* §2.3, §2.9, §3.1, §4.4, §§5.1–5.3; FunctionFieldArithmetic §3.1; Tau Ceti `TauCeti.kummerMap`.

### 5.5 Injectivity

[Fesenko 2000c, §10.5, Corollary 1]. For `n ≥ 2` and `char K_{n−1} = p`, `Ψ_F` is injective. By
4.5 its kernel is the intersection of the norm groups of the finite abelian extensions, which by
5.4 is the intersection of the open subgroups of finite index of `K_n^top(F)`, which is zero by
2.4. With 2.8, the kernel of `K_n(F) → Gal(F^ab/F)` is `⋂_{l ≥ 1} lK_n(F)`.

**Checks.**

- `{1 − t_1, t_2} ≠ 0` in `K_2^top(𝔽_p((t₁))((t₂)))` and `Ψ_F` moves a root of
  `y^p − y = t_1^{−1}` (5.2).

*Needs:* §2.4, §2.8, §4.5, §5.4.

### Examples

On `ℚ_p{{t}}`, `(u, {t, p})_ℓ = u^{(p−1)/ℓ}` for `u ∈ μ_{p−1}` and `ℓ ∣ p − 1` (5.1); on
`𝔽_p((t₁))((t₂))`, `[t_1^{−1}, {1 − t_1, t_2})_1 = −1` (5.2).

### Dependencies

Layers 1–4; FunctionFieldArithmetic §§3.1, 4.3; Tau Ceti `TauCeti.kummerMap`.

## Scope and ownership

This roadmap owns, for fields satisfying the class field hypothesis: the higher topology on
`F`, the topology on `Fˣ` and their sequential saturations; `K_n^top(F)`, the identification of
`Λ_n(F)`, the descent and continuity of the degree map on `K_n^top(F)`, generators and
structure, norms on `K_n^top` and separation; the class field axioms; the
  Neukirch–Fesenko map, Artin–Schreier trees, reciprocity at finite level and the absolute map
  `Ψ_F` with its normalization, functoriality and dimension-one comparison; the tame,
  Artin–Schreier–Witt and Hilbert pairings with their explicit formulas; and, for `n ≥ 2`, the
  existence theorem and injectivity of `Ψ_F`.

In mixed characteristic with `n ≥ 2` the items from 2.7 on are for odd `p` (Conventions); in
dimension one they hold for every `p`.

It does not own:

- Higher local fields, local parameters, standard fields, the classification, finite and purely
  unramified extensions, the degree map `v_F : K_n(F) → ℤ` and its value on norms, and Bloch and
  Kato's graded quotients of `K_m(F)/p`: HigherLocalClassFieldTheoryFoundations.
- Higher local fields of mixed characteristic with `p = 2` and `n ≥ 2` beyond Layer 1,
  2.1–2.4, which hold for every `p`. Their class field theory (reciprocity, the
  isomorphism theorem and the existence theorem, for open subgroups of `K_n(F)` in Kato's sense)
  is HigherLocalClassFieldTheoryKato. Fesenko's statements of the bases (2.7), the
  identification of `Λ_m` (2.8) and the existence theorem for `K_n^top(F)` are made for every
  `p`, but their proofs [Fesenko 1991a, Propositions 3.2–3.3; Fesenko 2001, §4.7], from the case
  `r = 1` of 2.8 on, run through Vostokov's map, which [Fesenko 2001, §3.2] defines for odd `p`
  only. No published proof covers `p = 2`, and these statements are in no roadmap; nor is the
  comparison of Kato's open subgroups with the topologies of Layer 1. [Beliaeva–Vostokov 1998]
  states a 2-adic Vostokov map, but by its own Correction proves the symbol property only on
  special symbols. [Fesenko 2001, §4.7, Remark to the proof] indicates a route to the induction
  of 2.8 on `r` through Kurihara's exponential map [Kurihara 1998] that avoids the pairing, but it
  starts from the case `r = 1` and does not reach the bases of 2.7 or the existence theorem.

- Milnor K-theory of a field, its residue maps, rigidity modulo integers prime to the residue
  characteristic, Kato's norm and the norm–residue square: K2SymbolsBrauer.
- The differential symbol `K_m(F)/p → Ω^m_F` in characteristic `p`, and the norm residue
  isomorphism `K_m(F)/l ≅ H^m(F, μ_l^{⊗m})` for `l` invertible in `F`: KTheoryFiniteLocalFields.
- Cup products and the projection formula in continuous cohomology: ProfiniteCohomology.
- Artin–Schreier–Witt theory of fields of characteristic `p` and the one-dimensional Schmid–Witt
  symbol: FunctionFieldArithmetic.
- Local class field theory of one-dimensional local fields, and the characterization of the local
  Artin map by Frobenius and norm groups (§7.3): ClassFieldTheory. Its existence
  theorem and injectivity (Layer 8, `localAbelianExistence`, `injective_artinMap`) are for
  characteristic `0`, and 5.4–5.5 are stated for `n ≥ 2`. For one-dimensional fields of
  characteristic `p`, existence and injectivity are FunctionFieldArithmetic §4.2.
- Derivatives and residues of one-variable Laurent series: FormalLaurentPuiseux.
- Kato's cohomological class field theory, for every higher local field, `char K_{n−1} = 0`
  included: HigherLocalClassFieldTheoryKato. It is not an input here. The comparison of its
  reciprocity map with `Ψ_F` is in no roadmap.
- Nonabelian higher reciprocity and ramification theory of higher local fields. Neither is an
  input here, and neither is in this roadmap.

## Exact supplier contracts

### From HigherLocalClassFieldTheoryFoundations

- §§0.1–0.6: `IsHigherLocalField n F`, the chain `K_n, …, K_0`, `LaurentField K` and `K{{t}}`,
  local parameters, the rank-`n` valuation and its unit filtration, the set `R`, the
  decomposition of `Fˣ`, the classification with the canonical lifting, finite extensions with
  `e_i` and `f`, and `F_d`, `F^pur`, `Frob_F` with `Gal(F^pur/F) ≅ Ẑ`.
- §1.1: the degree map `v_F : K_n(F) → ℤ`, onto, with `v_F{t_1, …, t_n} = 1`; §1.2:
  `v_F ∘ N_{L/F} = f(L/F) · v_L`.
- §2.3: `gr^m k_q(F) ≅ Ω^{q−1}_k` (`p ∤ m`) and
  `≅ Ω^{q−1}_k/Z^{q−1}_1 ⊕ Ω^{q−2}_k/Z^{q−2}_1` (`p ∣ m`) for `0 < m < e'`, through the symbol
  maps `ρ_m`, in mixed characteristic.

### From K2SymbolsBrauer

- §5.4: `MilnorK F`, `MilnorK.symbol`, `MilnorK.degree F n`, functoriality, degree one is `Fˣ`.
- §9.11: the residue `∂_v : K_m(F) → K_{m−1}(k)` and specialization of a discretely valued field,
  with the uniformizer-last normalization of §9.16.
- §9.17: rigidity, `K_m(F)/l ≅ K_m(k)/l ⊕ K_{m−1}(k)/l` for `F` complete and `l` prime to
  `char k`.
- §10.24: Kato's norm `N_{E/F}` for every finite `E/F`, transitive, the field norm in degree
  one.

### From KTheoryFiniteLocalFields

- §3.0a: for `l` invertible in a field `F`, the norm residue isomorphism
  `K_m(F)/l ≅ H^m(F, μ_l^{⊗m})`, sending `{a_1, …, a_m}` to `κ(a_1) ∪ ⋯ ∪ κ(a_m)`, with its
  compatibility with restriction and with norms and corestriction along finite extensions
  (2.8).
- §3.0: for a field of characteristic `p`, `dlog : K_m(F)/p ≅ ν_F(m) ⊆ Ω^m_F`, in particular the
  injectivity of the differential symbol.
- §3.5: Moore's theorem `moore_localK2` and its normalization `moore_normResidue`: for a local
  field `E`, `K_2(E)` is the direct sum of its maximal divisible subgroup, the kernel of the
  Hilbert symbol of order `|μ(E)|`, and a torsion subgroup mapped isomorphically onto `μ(E)`
  (2.7, 2.8 for `n = 1`).
- §6.10: `localMilnor_uniqueDivisible`, `K_m(E)` uniquely divisible for a local field `E` and
  `m ≥ 3` (2.8 for `n = 1`).

### From ProfiniteCohomology

- Layer 12: the graded cup product on continuous cohomology in all degrees, its compatibility with
  connecting maps, and (with Layer 10) the projection formula `cor(res(x) ∪ y) = x ∪ cor(y)`
  (2.8).

### From FunctionFieldArithmetic

- §3.1: the Artin–Schreier–Witt operator `℘`, `aswQuotient p F r = W_r(F)/℘W_r(F)`, Witt
  additive Hilbert 90 and `artinSchreierWitt_galois`, the perfect pairing
  `Gal(F^ab/F)/p^r × W_r(F)/℘W_r(F) → ℤ/p^r` for every field of characteristic `p`.
- §4.2: local existence and injectivity in equal characteristic, dimension one.
- §4.3: the Schmid–Witt symbol and its residue formula, the dimension-one case of 2.5 and 5.2.

### From ClassFieldTheory and Tau Ceti

- `TauCeti.ClassFieldTheory.artinMap` and
  `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer`; the Frobenius convention, Conventions C.6.
- §7.3: a homomorphism `Kˣ → G_K^ab` sending every uniformizer to a lift of arithmetic Frobenius
  and trivial on each finite abelian `L/K` exactly on `N_{L/K}Lˣ` is `artinMap K`.
- `TauCeti.kummerMap`, Kummer theory over any field; `TauCeti.zHat`.

### From FormalLaurentPuiseux

- L2–L3: `LaurentSeries.derivative`, the residue `Res(f dt) = coeff_{−1} f` and its invariance
  under change of uniformizer, in every characteristic.

### From Mathlib

- `ValuativeRel` with `valuation`, `IsDiscrete`, `IsNontrivial`, `IsRankLeOne`, `𝒪[F]`, `𝓀[F]`,
  `Valued.mk'`; `IsNonarchimedeanLocalField`; `LaurentSeries` with `LaurentSeries.valued`;
  `WittVector`; `spectralNorm_unique`; `GaloisField`; `SeqContinuous`; `Field.absoluteGaloisGroup`,
  `Field.absoluteGaloisGroupAbelianization`, `AlgEquiv.restrictNormal`, `IntermediateField`,
  `IsGalois`.

## References

- A. N. Parshin, *Local class field theory*, Trudy Mat. Inst. Steklov **165** (1984), 143–170;
  Proc. Steklov Inst. Math. 1985, no. 3, 157–185 [Parshin 1984].
- S. V. Vostokov, *Explicit construction of class field theory for a multidimensional local
  field*, Izv. Akad. Nauk SSSR Ser. Mat. **49** (1985), 283–308; Math. USSR Izv. **26** (1986),
  263–288 [Vostokov 1985].
- S. Bloch and K. Kato, *p-adic étale cohomology*, Publ. Math. IHÉS **63** (1986), 107–152
  [Bloch–Kato 1986].
- I. B. Fesenko, *Class field theory of multidimensional local fields of characteristic 0 with
  residue field of positive characteristic*, St. Petersburg Math. J. **3** (1992), 649–678
  [Fesenko 1991a].
- I. B. Fesenko, *Multidimensional local class field theory II*, St. Petersburg Math. J. **3**
  (1992), 1103–1126 [Fesenko 1991b].
- I. B. Fesenko, *Sequential topologies and quotients of Milnor K-groups of higher local
  fields*, Algebra i Analiz **13** (2001), no. 3, 198–221 [Fesenko 2001].
- M. Kurihara, *The exponential homomorphisms for the Milnor K-groups and an explicit
  reciprocity law*, J. reine angew. Math. **498** (1998), 201–221 [Kurihara 1998].
- T. B. Beliaeva and S. V. Vostokov, *An explicit formula for the Hilbert symbol in a
  multidimensional local field*, Publ. Math. Besançon, Théorie des nombres 1996/97–1997/98
  [Beliaeva–Vostokov 1998].
- I. Fesenko and M. Kurihara (eds.), *Invitation to higher local fields*, Geom. Topol. Monogr.
  **3** (2000), Part I:
  - I. Zhukov, *Higher dimensional local fields*, section 1, pp. 5–18 [Zhukov 2000];
  - I. Fesenko, *Topological Milnor K-groups of higher local fields*, section 6, pp. 61–74
    [Fesenko 2000a];
  - I. Fesenko, *Parshin's higher local class field theory in characteristic p*, section 7,
    pp. 75–79 [Fesenko 2000b];
  - S. V. Vostokov, *Explicit formulas for the Hilbert symbol*, section 8, pp. 81–89
    [Vostokov 2000];
  - I. Fesenko, *Explicit higher local class field theory*, section 10, pp. 95–101
    [Fesenko 2000c].
- I. B. Fesenko and S. V. Vostokov, *Local fields and their extensions*, 2nd ed., Transl. Math.
  Monogr. 121, AMS, 2002: Ch. I, (6.4)–(6.5), and Ch. IV, (1.5) [Fesenko–Vostokov 2002].
- J.-P. Serre, *Local Fields*, GTM 67: XIV [Serre, *Local Fields*].
