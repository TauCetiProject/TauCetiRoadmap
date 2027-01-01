# Roadmap: anabelian geometry of `p`-adic local fields

**Summary.** For finite extensions `K, K'` of `ℚ_p`, Mochizuki's theorem says that the natural map

```text
{ field isomorphisms K ≅ K' }  →  Out_Filt(G_K, G_{K'})
```

to the outer isomorphisms of absolute Galois groups that respect the upper ramification
filtrations is a bijection. Hyeon's `m`-step solvable form replaces `G_K` by the solvable quotients
`G_K^m = G_K/G_K^[m]`, the quotients by the closed derived series: a filtered isomorphism
`G_K^2 ≅ G_{K'}^2` forces `K ≅ K'`, and for `m ≥ 0` a filtered isomorphism
`G_K^{m+3} ≅ G_{K'}^{m+3}` induces on `G^{m+1}` conjugation by a field isomorphism
`K^{m+1} ≅ K'^{m+1}`, where `K^{m+1}` is the fixed field of `G_K^[m+1]`; this field isomorphism is
unique for `m ≥ 1`. Without the filtration both statements fail: non-isomorphic finite extensions
of `ℚ_p` with isomorphic absolute Galois groups exist (Yamagata; Jarden–Ritter).

The proof has two halves, joined by a criterion for geometricity. The first half is group theory.
On an abstract (filtered) profinite group it defines numerical invariants of the abelianization,
Tate modules along Kummer sequences, inertia and wild inertia, an additive module built from
transfers, and its integral structure and completion. It then compares each of these with the
corresponding invariant of `K` when the group is `G_K^{m+1}`. The filtration is needed only for
the integral structure and the completion. The second half has no group-theoretic constructions.
Call an isomorphism of solvable quotients *of Hodge–Tate type* when it is compatible with some
isomorphism of the completions `ℂ_{K^m} ≅ ℂ_{K'^m}` as topological `ℚ_p`-modules, not necessarily
as rings, following Mochizuki's criteria for geometricity. Such an isomorphism preserves Hodge–Tate
numbers, hence carries uniformizing characters to uniformizing characters, hence comes from field
isomorphisms over the finite subextensions, which glue. The comparisons show that a filtered
isomorphism is of Hodge–Tate type, and the theorems follow.

It builds on FilteredLocalGaloisGroups, which supplies the solvable quotients, filtrations,
filtered isomorphisms, coordinates on `G_K^ab` and centre-freeness of `G_K^m`; on ClassFieldTheory,
which supplies the Artin map, its functoriality and unit-filtration reciprocity; on
PadicPeriodRings, which supplies the Galois action on `ℂ_p`, Ax–Sen–Tate and Tate's computation of
`ℂ_p(i)^{G_K}`; and on FiniteFlatGroupsAndIntegralPadicHodgeTheory, which supplies Hodge–Tate
weights and the local character criterion. AnabelianGeometryAndNonabelianChabauty supplies
centre-freeness of `G_K` and owns the anabelian geometry of curves. ColemanIntegration supplies the
product law of the logarithm on principal units.

Layer 0 builds the tools: a model of `G_K` inside `Gal(ℚ̄_p/ℚ_p)`, the continuous transfer and its
reciprocity form, the images of the unit filtration in `G_K^ab`, the kernel and image of the
logarithm on principal units, and the spanning lemma for open subgroups of units. Layer 1 makes the
group-theoretic constructions on abstract groups. Layer 2 compares them with `K` without the
filtration, and Layer 3 compares those that use the filtration. Layer 4 is about one field: its
Hodge–Tate numbers and its uniformizing characters. Layer 5 proves the criteria: an isomorphism of
Hodge–Tate type is geometric. Layer 6 shows that filtered isomorphisms are of Hodge–Tate type and
proves the theorems.

## Conventions

- **Fields.** `K` is a nonarchimedean local field that is a finite extension of `ℚ_p`:
  `(p : ℕ) [Fact p.Prime] [Field K] [ValuativeRel K] [TopologicalSpace K]
  [IsNonarchimedeanLocalField K] [FinitePadicExtension K p]`. Tau Ceti's `FinitePadicExtension`
  supplies `Algebra ℚ_[p] K` and `Module.Finite ℚ_[p] K`, hence `CharZero K`, the hypothesis of
  ClassFieldTheory's `injective_artinMap`, and is what `deepUnitExpLogEquiv` takes. Every statement
  about fields carries these binders, including statements whose conclusion does not mention `p`;
  local fields of positive characteristic are never in scope. A second field `K'` carries the same
  structure for a prime `p'`; that `p = p'` is a theorem (2.1), so statements comparing `K` and
  `K'` take two primes unless an earlier result has identified them.
- **Notation of FilteredLocalGaloisGroups.** `G_K = Field.absoluteGaloisGroup K`, `G^[n]` the
  closed derived series, `G^n = G/G^[n]` (`SolvableQuotient`), `G^1 = G^ab`. The upper filtration of
  `G_K` is `G_K(u)`; `G_K^m` carries the quotient filtration. `K^m` is the fixed field
  `IntermediateField.fixedField (closedDerivedSeries G_K m)` in `AlgebraicClosure K`. In
  characteristic `0` it is Galois over `K`, and Mathlib's infinite Galois correspondence identifies
  `G_K^m` with `Gal(K^m/K)` and `G_K^[m]/G_K^[m+1]` with `Gal(K^{m+1}/K^m)`. For a continuous
  isomorphism `α : G_K^{m+1} ≃ₜ* G_{K'}^{m+1}` and `n ≤ m + 1`, `α_n` is the induced isomorphism of
  `G^n`.
- **Index sets.** Every filtered statement names its index set `S`. The theorems are stated for
  `S = (0, ∞)` (`Set.Ioi 0`), the convention of [Mochizuki 1997, Def. 2.3], which is the weaker
  hypothesis; 2.3 shows that a `(0, ∞)`-filtered isomorphism of `G_K^{m+1}`, `m ≥ 1`, or of `G_K`
  is `[0, ∞)`-filtered, which is the convention of [Hyeon 2025, §2] and what restriction to open
  subgroups needs.
- **"Recovered" means invariant.** An invariant of `K` is *recovered from* a (filtered) group
  attached to `K` when every isomorphism (respectively `S`-filtered isomorphism) of these groups
  for `K` and `K'` carries the invariant of `K` to that of `K'`. Every reconstruction theorem here
  is stated in this form. The constructions of Layer 1 are definitions on abstract topological
  groups, built from open subgroups, abelianizations, transfers, cardinalities and the filtration
  steps only, so they are invariant under isomorphisms by transport of structure; their content is
  the comparison with the field-theoretic invariant in Layers 2 and 3. There is no notion of
  "group-theoretic algorithm".
- **Reciprocity is arithmetic**, as in ClassFieldTheory: `Art_K` sends a uniformizer to an
  arithmetic Frobenius lift, and `χ_cyc(Art_K(u)) = N_{K/ℚ_p}(u)⁻¹` for units (ClassFieldTheory
  Layer 7). On `ℚ_p` this reads `χ_cyc(Art(u)) = u⁻¹` for `u ∈ ℤ_p^×` and `χ_cyc(Art(p)) = 1`.
  Hodge–Tate weights are those of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.1, with
  `HT(χ_cyc) = +1`.
- **Hodge–Tate numbers.** For a finite-dimensional continuous `ℚ_p`-representation `V` of `G_K`,
  `d^i_K(V) = dim_K (ℂ_p ⊗_{ℚ_p} V(χ_cyc^{−i}))^{G_K}`, the dimension over `K` (not over `ℚ_p`),
  computed in the `p`-adic model 0.1. So `d^1_K(ℚ_p(1)) = 1`, and `d^i_K(V)` counts the weight `i`.
  `V` is **`m`-step solvable** when `G_K^[m]` acts trivially [Hyeon 2025, Def. 5.2], that is, when
  it is a representation of `G_K^m`. The sign of the Hodge–Tate criterion 4.6 follows the
  arithmetic normalization: a uniformizing character has its nonzero Hodge–Tate number at `i = −1`
  (the computed Check in 4.6). This is a choice of sign, not a difference in content: with `Art_K`
  normalized geometrically (the character of 4.5 on `ℚ_p` is then `χ_cyc`), or with the twist
  `V(χ_cyc^{i})` in place of `V(χ_cyc^{−i})` in the definition of `d^i`, the nonzero number sits at
  `i = 1`.
- **Parity index.** `ε_p = 1` for `p` odd and `ε_2 = 2`. It enters only through the depth
  `ε_p·e_L`, at which the logarithm is an isomorphism `U_L^{(ε_p e_L)} ≅ p^{ε_p} 𝒪_L`.
- **Field isomorphisms** are ring isomorphisms. Between finite extensions of `ℚ_p` every ring
  homomorphism is continuous and `ℚ_p`-linear (0.6), so `K ≃+* K'`, `K ≃ₐ[ℚ_[p]] K'` and the
  continuous ring isomorphisms of FilteredLocalGaloisGroups §2.4 are the same set.

Suggested home: `TauCeti/NumberTheory/LocalField/Anabelian/`.

## Layer 0: tools

Nothing in Mathlib or Tau Ceti identifies `Field.absoluteGaloisGroup K` with a subgroup of
`Gal(PadicAlgCl p/ℚ_p)`, descends the transfer to topological abelianizations, states the transfer
square for the absolute Artin map, or describes the kernel and image of the logarithm on `U(K,1)`.
This layer builds them; the product law of the logarithm on `U(K,1)` comes from ColemanIntegration
L0.13.

### 0.1 The `p`-adic model

For `K` a finite extension of `ℚ_p`, a `ℚ_p`-isomorphism
`ι : AlgebraicClosure K ≃ₐ[ℚ_[p]] PadicAlgCl p` exists, `AlgebraicClosure K` being an algebraic
closure of `ℚ_p`. It restricts to an embedding of `K` with image an intermediate field
`K_ι ⊆ PadicAlgCl p`, and `σ ↦ ι σ ι⁻¹` is an isomorphism of topological groups
`G_K ≃ₜ* K_ι.fixingSubgroup ≤ Gal(PadicAlgCl p/ℚ_p)`. Composed with
`IntermediateField.fixingSubgroupEquiv` it lands in `PadicAlgCl p ≃ₐ[K_ι] PadicAlgCl p`, the `G_K`
of PadicPeriodRings §2.1. Two choices of `ι` differ by an element of `Gal(PadicAlgCl p/ℚ_p)`, which
conjugates one model onto the other, so every dimension of invariants below is independent of `ι`.
Through the model, `G_K` acts continuously on `ℂ_p` (PadicPeriodRings §1.1), and
`localCyclotomicCharacter p K` is the cyclotomic character of PadicPeriodRings §0.6: both are
Mathlib's `cyclotomicCharacter` on roots of unity, which `ι` preserves.

**Checks.**

- For `K = ℚ_p`, `K_ι = ℚ_p` for every `ι`, and the model is all of `Gal(PadicAlgCl p/ℚ_p)`.
- For `p` odd and `K = ℚ_p(√p)`, the two embeddings of `K` give the same fixing subgroup, `K`
  being Galois over `ℚ_p`; for `K = ℚ_p(p^{1/3})`, `p ≡ 2 mod 3`, the three embeddings give three
  distinct conjugate subgroups, so the model depends on `ι` up to conjugation and not better.

*Needs:* Mathlib `PadicAlgCl`, `IsAlgClosed.lift`, `IntermediateField.fixingSubgroupEquiv` and the
Krull topology; PadicPeriodRings §1.1.

### 0.2 The continuous transfer

For a compact topological group `G` and an open subgroup `H`, the transfer
`Ver_{G,H} : G^ab → H^ab` between topological abelianizations is Mathlib's `MonoidHom.transfer` of
`H → H^ab`, continuous by `continuous_transfer`, descended to the topological abelianization of `G`
(its target is Hausdorff, so the continuous homomorphism kills the closure of the commutator
subgroup). It is built exactly as Tau Ceti's pro-`p` transfer `abelianizationProPTransfer`, with
`continuous_abelianizationProPTransfer` and `abelianizationProPTransfer_eq_one_of_mk_eq_one` as the
models for continuity and descent, the full abelianization in place of its maximal pro-`p` quotient.
It is transitive for `H' ≤ H ≤ G` (Tau Ceti's `transfer_transfer`), natural for continuous
isomorphisms (`α(H) = H'` gives `Ver_{G',H'} ∘ α^ab = (α|_H)^ab ∘ Ver_{G,H}`, from
`transfer_apply_of_mulEquiv`), and for `H` normal its image lies in the invariants of the
conjugation action of `G` on `H^ab`.

**Checks.**

- For `H = G` the transfer is the identity of `G^ab`.
- For `G` abelian the transfer is `x ↦ x^{[G : H]}`: for `G = ℤ_p` and `H = pℤ_p`, written
  additively, `Ver(x) = px`, an isomorphism `ℤ_p ≅ pℤ_p`, while the map induced by the inclusion
  `H ≤ G` goes the other way.

*Needs:* Mathlib `MonoidHom.transfer`, `TopologicalAbelianization`; Tau Ceti
`continuous_transfer`, `transfer_transfer`.

### 0.3 Reciprocity and the transfer

For `L/K` finite inside `AlgebraicClosure K`, with `G_L` the open subgroup of
FilteredLocalGaloisGroups §2.0, `Ver(Art_K(x)) = Art_L(x)` for `x ∈ Kˣ ⊆ Lˣ`. At each finite
abelian level this is `ClassFormation.artinMap_groundInclusion` for the local class formation, and
`artinMap_restrict` passes it to the limit, `G_L^ab` being the limit of its finite quotients.
Together with norm functoriality (`artinMap_norm`) and naturality (`artinMap_congr`) these are the
three reciprocity squares used below.

**Checks.**

- For `L/K` unramified of degree `n` and `π` a uniformizer of `K`, `Ver(Art_K(π)) = Art_L(π)` is
  the arithmetic Frobenius of `L`; the norm square sends `Art_L(π)` to `Art_K(π^n)`, the `n`-th
  power of that of `K`. The two squares are not interchangeable.

*Needs:* 0.2; ClassFieldTheory Layers 4 and 7; FilteredLocalGaloisGroups §2.0.

### 0.4 Units and the filtration in `G_K^ab`

For every integer `n ≥ 0`, the upper filtration group `G_K(n)` of FilteredLocalGaloisGroups §2.1 is
ClassFieldTheory's `localAbsoluteUpperRamificationGroup K n`: both are closed subgroups of `G_K`
with the same image in every finite Galois quotient, the upper ramification group of that
quotient, and a closed subgroup of a profinite group is the intersection of the preimages of its
finite images. So `Art_K` restricts to an isomorphism of topological groups from `𝒪_K^×` onto the
image of `G_K(0)` (inertia) in `G_K^ab`, and from `U_K^(n)` onto the image of `G_K(n)` for every
integer `n ≥ 1`: injectivity and closedness from FilteredLocalGaloisGroups §3.1, the images from
`map_artinMap_unitFiltration_eq_upper`. Only integer steps are used. The image of wild inertia
`G_K(0+)` in `G_K^ab` is `Art_K(U_K^(1))`: it is compact, so closed; it lies in the image of
`G_K(0)`, which is `Art_K(𝒪_K^×) ≅ μ_{q−1} × U_K^(1)`, and is pro-`p`, so it lies in
`Art_K(U_K^(1))`; and it contains the image of `G_K(1) ≤ G_K(0+)`, which is `Art_K(U_K^(1))`.
The torsion subgroup of `G_K^ab` is `Art_K(μ(K))`, `μ(K)` the roots of unity of `K`.

**Checks.**

- For `K = ℚ_p`, `p` odd, the image of inertia is `Art(ℤ_p^×) ≅ μ_{p−1} × (1 + pℤ_p)` and the
  image of wild inertia is `Art(1 + pℤ_p) ≅ ℤ_p`; for `K = ℚ_2` they coincide, both being
  `Art(ℤ_2^×)`, since `q − 1 = 1`.
- In `ℚ_3(ζ_9)/ℚ_3` the upper group at `2` is trivial and the image of `U^(2) = 1 + 9ℤ_3` is the
  kernel of `ℤ_3^× → (ℤ/9)^×`, the unit part of the norm group of `ℚ_3(ζ_9)`, while the lower group
  at `2` has order `3`: the indexing is upper, not lower (ClassFieldTheory Layer 7 Checks).

*Needs:* ClassFieldTheory Layer 7 (`map_artinMap_unitFiltration_eq_upper`,
`map_artinMap_unitFiltration_zero`); FilteredLocalGaloisGroups §§2.1, 3.1.

### 0.5 The logarithm on principal units

`log : U(K,1) → K` is a continuous homomorphism that vanishes on roots of unity: this is
ColemanIntegration L0.13, for `K` with the norm extending `|·|_p`, which induces the valuative
topology of `K`. This roadmap keeps only what L0.13 does not give. First, its reading on Tau Ceti's
`unitFiltration K 1` and valuative carrier (`log_mul_of_mem_unitFiltration_one`), which can also be
proved without a norm: for `u` in `U(K,1)` some `u^{p^k}` is deep, so `log u = p^{−k} log(u^{p^k})`
and the deep case is `log_mul_of_mem_unitFiltration`. Second, the converse to vanishing on roots of
unity: the kernel is the group of `p`-power roots of unity of `K`
(`log_eq_zero_iff`), and it induces a `ℚ_p`-linear isomorphism `U(K,1) ⊗_{ℤ_p} ℚ_p ≃ K`
(`deepUnitExpLogEquiv` and `exists_mem_unitFiltration_log_eq_smul`). Third, `ℤ_p`-linearity: here
and below an abelian pro-`p` group `A` carries Tau Ceti's `IsProP.module`, the
`Module ℤ_[p] (Additive A)` acting by `IsProP.padicPow`, which is `x ↦ x ^ᶻ a` through the
`ℤ_p`-component of `Ẑ` (`zpowHat_eq_padicPow_component`); its continuity is
`IsProP.continuousSMul_module` and its naturality `IsProP.map_padicPow`. The target is that `log` on
all of `U(K,1)` is `ℤ_p`-linear for this structure; Tau Ceti has it only on deep units and for the
structure transported through the logarithm (`log_padicInt_smul_deepUnit`). For `L/K` finite,
`log` commutes with `K ⊆ L` and with the Galois action.

**Checks.**

- For `K = ℚ_2`, `log(−1) = 0` and `−1 ∈ U(ℚ_2, 1)`: the kernel is `μ_{2^∞}(ℚ_2) = {±1}`, not
  trivial. For `K = ℚ_3(μ_3)` the kernel is `μ_3`.
- For `p` odd and `K = ℚ_p`, `log(1 + pℤ_p) = pℤ_p`, so the image of `U(ℚ_p, 1)` spans `ℚ_p` and
  `U(ℚ_p,1) ⊗_{ℤ_p} ℚ_p` is one-dimensional.

*Needs:* ColemanIntegration L0.13; Tau Ceti `log_mul_of_mem_unitFiltration`, `deepUnitExpLogEquiv`,
`exists_mem_unitFiltration_log_eq_smul`, `hasSum_log_of_mem_unitFiltration_one`,
`log_padicInt_smul_deepUnit`, `zpowHat_eq_padicPow_component`, `IsProP.module`.

### 0.6 Open subgroups of units span

For an open subgroup `I` of `𝒪_K^×`, the `ℚ_p`-span of `I` in `K` is `K` (`span_units_eq_top`)
[Mochizuki 1997, Lem. 4.1; Hyeon 2025, Lem. 6.1]: `I` contains `1 + p^n 𝒪_K` for some `n`, so its
span contains `p^n 𝒪_K`. Consequently two `ℚ_p`-algebra homomorphisms `K → Ω` that agree on `I`
are equal (`algHom_ext_of_eqOn_units`). Every ring homomorphism between finite extensions of `ℚ_p`
is `ℚ_p`-linear and continuous (`algebraMap_comp_ringHom`); the argument, by divisibility of
values, is the one given for automorphisms in [Neukirch–Schmidt–Wingberg, footnote to (12.2.7)].
Let `f : K →+* K'`; it is injective and `ℚ`-linear. For `x ∈ ℤ_p` the unit `1 + p x` of `ℤ_p` has an `n`-th root in `ℚ_p` for every
`n` prime to `p` (Hensel's lemma, `X^n − (1 + p x)` being separable modulo `p`), so
`f(1 + p x) ∈ K'^×` has an `n`-th root in `K'` for every such `n`. Its valuation in the normalized
valuation of `K'` is then divisible by every `n` prime to `p`, hence is `0`: `f(1 + p x)` is a unit
of `𝒪_{K'}`, and `f(x) = p⁻¹(f(1 + p x) − 1) ∈ p⁻¹𝒪_{K'}`. So `f` maps `ℤ_p` into the bounded set
`p⁻¹𝒪_{K'}`, and by `ℚ`-linearity `p^k ℤ_p` into `p^{k−1}𝒪_{K'}`: `f` is continuous on `ℚ_p`, so
agrees there with `algebraMap ℚ_[p] K'`, both being continuous and equal on the dense `ℚ`. A
`ℚ_p`-linear map of finite-dimensional spaces is continuous.

**Checks.**

- For `p` odd and `K = ℚ_p(√p)`, the subgroup `μ_{p−1}` of `𝒪_K^×` spans `ℚ_p ≠ K`: openness is
  needed.
- `ℚ_p` has no ring endomorphism other than the identity, while `ℂ_p`, which is not a finite
  extension, has discontinuous field automorphisms (PadicPeriodRings §1.1 Checks): finiteness is
  needed for continuity.

*Needs:* Mathlib `Submodule.span`, `PadicInt`; Tau Ceti `unitFiltration`.

### Examples

For `K = ℚ_p`, `p` odd, `G_{ℚ_p}^ab ≅ μ_{p−1} × ℤ_p × Ẑ`, with inertia `μ_{p−1} × ℤ_p × 0` and wild
inertia `ℤ_p × 0` (0.4). The logarithm identifies the wild part with `pℤ_p` (0.5).

### Dependencies

ClassFieldTheory Layers 4 and 7; FilteredLocalGaloisGroups §§2.0, 2.1 and 3.1; PadicPeriodRings
§1.1. 0.1, 0.5 and 0.6 need nothing beyond Mathlib, Tau Ceti and PadicPeriodRings.

## Layer 1: constructions on abstract groups

Every construction of this layer is a definition on an abstract profinite group, or on a filtered
one. Each comes with its transport-of-structure statement: a continuous isomorphism (respectively
an `S`-filtered isomorphism, for the `S` named) carries the construction for the source to the
construction for the target. These statements say nothing about fields. Their comparisons with
`K` are Layers 2 and 3.

### 1.1 Numerical invariants of a profinite abelian group

For a profinite commutative group `A`, with torsion subgroup `A_tor` and `A_{/tor} = A/A_tor`:

- `p(A)`: the unique prime `ℓ` with `#(A_{/tor}/ℓ) ≥ ℓ²`, when it exists and is unique, else `0`;
- `d(A) = log_{p(A)} #(A_{/tor}/p(A)) − 1`;
- `f(A) = log_{p(A)} (#((A_tor)^{(p(A)')}) + 1)`, `(A_tor)^{(p')}` the prime-to-`p(A)` part;
- `a(A) = log_{p(A)} #((A_tor)^{(p(A))})`, the order of the `p(A)`-part;
- `e(A) = d(A)/f(A)` in `ℚ`, which is `0` when `f(A) = 0`.

A continuous isomorphism `A ≃ₜ* A'` preserves all five.

**Checks.**

- `A = ℤ/2 × ℤ_2 × Ẑ`: `#(A_{/tor}/2) = 4` and `#(A_{/tor}/ℓ) = ℓ` for `ℓ` odd, so `p(A) = 2`,
  and `d = f = a = e = 1`.
- `A = μ_2 × μ_3 × ℤ_3^2 × Ẑ`: `p = 3`, `d = 2`, `f = 1`, `a = 1`, `e = 2`.
- The boundary: for `A = μ_{p−1} × ℤ_p × Ẑ`, `#(A_{/tor}/p) = p²` exactly. With `>` in place of
  `≥` in the definition of `p(A)`, `p(A)` would be `0`.
- `f` uses only the prime-to-`p` torsion: for `A = ℤ/2 × ℤ_2 × Ẑ` the whole torsion has order
  `2`, and `log_2 (2 + 1)` is not an integer.

*Needs:* Mathlib `Nat.card`, `CommGroup.torsion`.

### 1.2 Kummer sequences and their Tate modules

Let `G` be a profinite group and `ℓ` a prime. A **Kummer sequence** is a decreasing sequence
`G = H_0 ⊇ H_1 ⊇ …` of open normal subgroups with `G/H_ν` abelian, `H_ν^ab[ℓ^ν]` cyclic of
order `ℓ^ν`, and the transfer restricting to isomorphisms `H_ν^ab[ℓ^ν] ≅ H_{ν+1}^ab[ℓ^ν]`. Along
it `T_ℓ(G) = lim_ν H_ν^ab[ℓ^ν]`, with transition maps `x ↦ Ver⁻¹(x^ℓ)`, is a `ℤ_ℓ`-module with `G`
acting by conjugation. When it is free of rank one, `χ^{(ℓ)}(G, (H_ν)) : G → ℤ_ℓ^×` is the scalar
by which `G` acts. Both are attached to the pair `(G, (H_ν))`, and a continuous isomorphism
`α : G ≃ₜ* G'` carries a Kummer sequence `(H_ν)` to a Kummer sequence `(α H_ν)` with
`χ^{(ℓ)}(G', (α H_ν)) ∘ α = χ^{(ℓ)}(G, (H_ν))`.

**Checks.**

- The constant sequence `H_ν = G` is not Kummer when `G^ab` has bounded `ℓ`-power torsion, for
  example `G^ab = μ_{p−1} × ℤ_p × Ẑ` with `ℓ ∤ p − 1`. Without the order condition, `T_ℓ` along it
  would be the Tate module of a finite group, `0`.
- A sequence with some `H_ν^ab[ℓ^ν]` not cyclic is not Kummer: for `G = (ℤ/2)^2` and `H_ν = G`,
  `H_1^ab[2] = G` is not cyclic.

*Needs:* 0.2; FilteredLocalGaloisGroups Layer 0.

### 1.3 The subgroups `I(G)` and `P(G)`

For a profinite group `G`, let `I(G)` be the intersection of the open subgroups `H ⊇ G^[1]` with
`e(H^ab) = e(G^ab)` (1.1), and `P(G)` the intersection of all Sylow pro-`p(G^ab)` subgroups of
`I(G)` (Tau Ceti's `IsProPSylow`, `Profinite/Sylow/Basic.lean`). A continuous isomorphism
`G ≃ₜ* G'` carries `I(G)` onto `I(G')` and `P(G)` onto `P(G')`. Hoshi defines both on groups
isomorphic to some `G_K` by conditions on `e` of open normal subgroups [Hoshi 2021, Def. 3.5]. The
Sylow form used here also applies to `G_K^2`. A definition of `P(G)` by ramification indices of
tame extensions would not: in `G_K^2` the open subgroup `H` cut out by a non-abelian tame extension
`L` does not contain `G^[1]`, so `e(H^ab)` does not compute `e_L`; that definition needs
`G_K^{m+1}` with `m ≥ 2` [Hyeon 2025, Remark after Lem. 4.1].

*Needs:* 1.1; Tau Ceti `IsProPSylow`.

### 1.4 The additive module `(k^m)_+(G)`

Let `m ≥ 1` and `G` a profinite group, `p = p(G^ab)`. Let `𝓗_m(G)` be the open normal subgroups of
`G` containing `G^[m]`, directed by reverse inclusion. For `H ∈ 𝓗_m(G)`, `U(H)` is the image of
`H ∩ P(G)` in `H^ab`, a profinite abelian group, a `Ẑ`-module by `zpowHat`, and a `G`-module by
conjugation. The transfer restricts to `U(H_1) → U(H_2)` for `H_1 ⊇ H_2` (0.2), and

```text
(k^m)_+(G) = colim_{H ∈ 𝓗_m(G)} U(H) ⊗_Ẑ ℚ_p ,
```

a `ℚ_p`-vector space with a `G`-action. When `U(H)` is pro-`p`, `U(H) ⊗_Ẑ ℚ_p = U(H) ⊗_{ℤ_p} ℚ_p`
for the `ℤ_p`-module structure of 0.5. A continuous isomorphism `α : G ≃ₜ* G'` induces a
`ℚ_p`-linear isomorphism `(k^m)_+(G) ≃ (k^m)_+(G')` carrying the action of `σ` to that of `α(σ)`.

**Checks.**

- The transition maps are transfers. For `H_2 ≤ H_1` the maps `H_2^ab → H_1^ab` induced by the
  inclusion go the other way, and along them the `U(H)` form an inverse system, not a direct one.

*Needs:* 1.3; 0.2, 0.5; FilteredLocalGaloisGroups Layer 0.

### 1.5 The integral and complete modules

Let `m ≥ 1` and `(G, F)` a profinite group with a filtration indexed by `[0, ∞)`, `p = p(G^ab)`
and `ε = ε_p`. For `H ∈ 𝓗_m(G)` give `H` the restricted filtration `F.restrict H`
(FilteredLocalGaloisGroups Layer 1), and let `U'(H)` be the image of `H(ε·e(H^ab)) ∩ P(G)` in
`H^ab`. Define

```text
(𝒪_{k^m})_+(G) = p^{−ε} · ⟨ image of U'(H) in (k^m)_+(G) : H ∈ 𝓗_m(G) ⟩_{ℤ_p},
(ℂ_{k^m})_+(G) = (p-adic completion of (𝒪_{k^m})_+(G)) ⊗_{ℤ_p} ℚ_p .
```

A `[0, ∞)`-filtered isomorphism `α : G ≃ₜ* G'` induces isomorphisms of both, compatible with 1.4,
and the second is a homeomorphism for the `p`-adic topologies.

*Needs:* 1.4; FilteredLocalGaloisGroups Layer 1.

### Dependencies

Layer 0 (0.2, 0.5); FilteredLocalGaloisGroups Layers 0–1; Tau Ceti `IsProPSylow`, `zpowHat`.

## Layer 2: comparison without the filtration

Here `G = G_K^{m+1}` or `G_K`, and every isomorphism is a continuous isomorphism of topological
groups with no condition on filtrations.

### 2.1 Numerical invariants

From FilteredLocalGaloisGroups §3.1 and the structure of `𝒪_K^×`,
`G_K^ab ≅ μ_{q−1} × μ_{p^a} × ℤ_p^d × Ẑ` with `q = p^f` and `d = [K : ℚ_p]`, whence
`p(G_K^ab) = p`, `d(G_K^ab) = [K : ℚ_p]`, `f(G_K^ab) = f(K/ℚ_p)`,
`e(G_K^ab) = absoluteRamificationIndex K p` and `a(G_K^ab)` is the largest `a` with `μ_{p^a} ⊆ K`
[Hoshi 2021, Lem. 3.4 and Prop. 3.6; Mochizuki 1997, Prop. 1.2; Hyeon 2025, Prop. 3.1].

**Recovery.** A continuous isomorphism `G_K^ab ≃ₜ* G_{K'}^ab` forces `p = p'`,
`[K : ℚ_p] = [K' : ℚ_p]`, equal residue-field cardinalities and absolute ramification indices, and
`#μ_{p^∞}(K) = #μ_{p^∞}(K')` (`eq_of_continuousMulEquiv_abelianization`). The same holds for
`G_K^m`, `m ≥ 1`, and `G_K`, through `G^ab`.

**Checks.**

- `G_{ℚ_2}^ab ≅ ℤ/2 × ℤ_2 × Ẑ` and `G_{ℚ_3(μ_3)}^ab ≅ μ_2 × μ_3 × ℤ_3^2 × Ẑ` are the groups of the
  Checks of 1.1, with the invariants of `ℚ_2` and `ℚ_3(μ_3)`.
- For `K = ℚ_p` the boundary case of 1.1 occurs: `#(A_{/tor}/p) = p²` exactly.

*Needs:* 1.1; 0.4; FilteredLocalGaloisGroups Layer 0 and §3.1; Tau Ceti
`absoluteRamificationIndex`.

### 2.2 The cyclotomic character

**Comparison, for every Kummer sequence of `G_K^2`.** Let `(H_ν)` be one, with `H_ν` the image of
`G_{L_ν}`. Since `G_K^2/H_ν` is abelian, `L_ν/K` is finite abelian, so `L_ν ⊆ K^1`, and
`H_ν^ab = G_{L_ν}^ab` (FilteredLocalGaloisGroups Layer 0). The torsion of `G_{L_ν}^ab` is
`Art_{L_ν}(μ(L_ν))` (0.4), so `H_ν^ab[ℓ^ν] = Art_{L_ν}(μ(L_ν)[ℓ^ν])`, and its being cyclic of
order `ℓ^ν` forces `μ_{ℓ^ν} ⊆ L_ν`. The transfer is the inclusion `μ(L_ν) ⊆ μ(L_{ν+1})` (0.3).
Hence `T_ℓ(G_K^2, (H_ν)) ≅ lim_ν μ_{ℓ^ν} = ℤ_ℓ(1)` as `G_K^2`-modules, conjugation being the
Galois action (`artinMap_congr`), and `χ^{(ℓ)}(G_K^2, (H_ν))` is the `ℓ`-adic cyclotomic
character [Hyeon 2025, Prop. 3.2]. Kummer sequences exist: for `ℓ = p` the images in `G_K^2` of
`G_{K(μ_{p^ν})}` form one, and for `ℓ ≠ p` the images of `G_{K(μ_{ℓ^ν})}`, an unramified tower.

**Recovery.** For every prime `ℓ` and every continuous isomorphism `α : G_K^2 ≃ₜ* G_{K'}^2`, the
`ℓ`-adic cyclotomic characters satisfy `χ_{K'} ∘ α = χ_K`: apply 1.2 to a Kummer sequence of
`G_K^2` and the comparison to both it and its image. The same holds for `G_K^m`, `m ≥ 2`, and for
`G_K` (`localCyclotomicCharacter_comp_continuousMulEquiv`), through the induced isomorphisms of
`G^2`. Mochizuki recovers the cyclotomic character of `G_K` by local duality instead
[Mochizuki 1997, Prop. 1.1].

**Frobenius lifts.** Let `q` be the cardinality of the residue field of `K`. An element `σ ∈ G_K`
is an arithmetic Frobenius lift (Tau Ceti's `IsArithFrobeniusLift`) if and only if
`χ^{(ℓ)}(σ) = q` for every prime `ℓ ≠ p`
(`isArithFrobeniusLift_iff_forall_localCyclotomicCharacter`). The forward implication is Tau
Ceti's `IsArithFrobeniusLift.coe_localCyclotomicCharacter`. Conversely, if `χ^{(ℓ)}(σ) = q` for
every `ℓ ≠ p`, then `σ` raises every root of unity of order prime to `p` to its `q`-th power, and
these generate the maximal unramified extension of `K`: every root of `X^{q^f} − X` is `0` or such
a root of unity, so `σ` is a Frobenius lift by Tau Ceti's `isArithFrobeniusLift_iff`. Both sides
depend only on the image of `σ` in `G_K/I_K ≅ Ẑ`, and the criterion amounts to the injectivity of
`Ẑ → ∏_{ℓ ≠ p} ℤ_ℓ^×`, `1 ↦ q`. Since the tame inertia `I_K/P_K` is `∏_{ℓ ≠ p} ℤ_ℓ(1)`, this is
the condition that `σ` acts on `I_K/P_K` by `q`, which is how Hoshi 2021, Def. 3.8 and Prop. 3.9,
recover the Frobenius element of `G_K/I_K`. No finite set `S` of primes `ℓ ≠ p` suffices: for a
prime `r ∉ S ∪ {p}`, the closure of `q^ℤ` in `∏_{ℓ ∈ S} ℤ_ℓ^×` has finite `r`-part, so the
`χ^{(ℓ)}`, `ℓ ∈ S`, are trivial on an open subgroup of the factor `ℤ_r` of `Ẑ`. With the
Recovery above and `q` from 2.1, every continuous isomorphism `G_K ≃ₜ* G_{K'}` carries Frobenius
lifts to Frobenius lifts.

**Checks.**

- For `K = ℚ_p` and `ℓ = p`, `χ^{(p)}(Art(u)) = u⁻¹` for `u ∈ ℤ_p^×` and `χ^{(p)}(Art(p)) = 1`
  (ClassFieldTheory's `localCyclotomicCharacter_artinMap_padic` and
  `localCyclotomicCharacter_artinMap_padic_uniformizer`), not `u`: the group-theoretic character
  agrees with the library's arithmetic normalization.
- For `ℓ ≠ p`, `χ^{(ℓ)}` is unramified, and sends an arithmetic Frobenius to `q`.
- One `ℓ` does not suffice: for `K = ℚ_5` and `ℓ = 2`, the closure of `5^ℤ` in `ℤ_2^×` is pro-`2`,
  so an element acting on the maximal unramified extension as Frobenius times a nontrivial element
  of the factor `ℤ_3` of `Ẑ` has `χ^{(2)} = 5` without being a Frobenius lift.
- The constant sequence `H_ν = G_{ℚ_p}^2` is not Kummer: `G_{ℚ_p}^ab[ℓ^ν] = Art(μ(ℚ_p)[ℓ^ν])` is
  bounded in `ν` (the first Check of 1.2).

*Needs:* 1.2; 0.3–0.4; 2.1; ClassFieldTheory Layer 7 (`artinMap_congr`); FilteredLocalGaloisGroups
Layer 0; Tau Ceti `IsArithFrobeniusLift`, `isArithFrobeniusLift_iff`,
`IsArithFrobeniusLift.coe_localCyclotomicCharacter`.

### 2.3 Inertia and wild inertia

**Comparison** [Hoshi 2021, Prop. 3.6; Mochizuki 1997, Cor. 1.3; Hyeon 2025, Lem. 4.1]. For
`m ≥ 1`, `I(G_K^{m+1})` is the image of inertia and `P(G_K^{m+1})` the image of wild inertia. For
an open `H ⊇ G^[1]`, `H^ab ≅ G_L^ab` for the corresponding finite abelian `L/K`
(FilteredLocalGaloisGroups Layer 0), so 2.1 applies to `H^ab`: `e(L) = e(K)` exactly when `L/K` is
unramified, and the maximal unramified extension lies in `K^1`. The image of wild inertia is a
normal Sylow pro-`p` subgroup of `I`: it is the image of Tau Ceti's
`isProPSylow_wildInertiaSubgroup`, closed, pro-`p`, with pro-prime-to-`p` quotient. By
`IsProPSylow.eq_of_normal` (`Profinite/Sylow/Conjugacy.lean`) it is the only one, so it equals
`P(G_K^{m+1})`; for `G_K` itself this is Tau Ceti's
`eq_subgroupOf_wildInertiaSubgroup_of_isProPSylow`.

**Recovery.** Every continuous isomorphism `G_K^{m+1} ≃ₜ* G_{K'}^{m+1}`, `m ≥ 1`, carries inertia
onto inertia and wild inertia onto wild inertia. So does every continuous isomorphism
`G_K ≃ₜ* G_{K'}` (`map_inertiaSubgroup`, `map_wildInertiaSubgroup`): the preimage of the inertia
of `G_K^{m+1}` is `I_K · G_K^[m+1]`, and `⋂_m I_K · G_K^[m+1] = I_K` because `G_K` is compact and
the closed `G_K^[m]` decrease to `1` (prosolvability, FilteredLocalGaloisGroups Layer 0); likewise
for wild inertia. Consequently a `(0, ∞)`-filtered isomorphism of `G_K^{m+1}`, `m ≥ 1`, or of
`G_K` is `[0, ∞)`-filtered, `G(0)` being inertia.

**Checks.**

- For `K = ℚ_p`, `p` odd, `m ≥ 1`: the open subgroup cut out by `ℚ_p(√p)` has `e(H^ab) = 2 ≠ 1`
  and is excluded, while that of the unramified quadratic extension has `e(H^ab) = 1` and is kept.
- For `K = ℚ_p`, `p` odd, `P(G) ≠ I(G)`: their quotient is the image of `μ_{p−1}`. For `K = ℚ_2`
  the image of inertia in `G^ab` is pro-`2`, but `I(G) ≠ P(G)` in `G_{ℚ_2}^{m+1}`, `m ≥ 1`, since
  tame inertia `∏_{ℓ ≠ 2} ℤ_ℓ(1)` survives in `G^{m+1}`.
- At `m = 0` no construction from the topological group gives inertia: example 1 below.

*Needs:* 1.3; 2.1; FilteredLocalGaloisGroups Layers 0–1; Tau Ceti `IsProPSylow.eq_of_normal`,
`isProPSylow_wildInertiaSubgroup`, `eq_subgroupOf_wildInertiaSubgroup_of_isProPSylow`.

### 2.4 The additive module

**Comparison** [Mochizuki 1997, Prop. 2.1; Hyeon 2025, Prop. 4.2]. Let `m ≥ 1`. For `H` the image
of `G_L`, `L ⊆ K^m` finite Galois over `K`, `U(H)` is the image of wild inertia in `G_L^ab` (2.3),
which is `Art_L(U_L^(1))` (0.4, for `L`); the transfer is the inclusion `U_L^(1) ⊆ U_{L'}^(1)` (0.3)
and conjugation is the Galois action (`artinMap_congr`). With 0.5,
`(k^m)_+(G_K^{m+1}) ≅ ⋃_L L = K^m` as `ℚ_p`-linear `G_K^{m+1}`-modules. At a single level, for
`G_K` itself, Hoshi gives the same identification of `K` with the image of `𝒪_K^×` in `G_K^ab`
made divisible [Hoshi 2021, Def. 3.10, Prop. 3.11(iv)].

**Recovery.** A continuous isomorphism `α : G_K^{m+1} ≃ₜ* G_{K'}^{m+1}` induces a `ℚ_p`-linear
isomorphism `K^m ≃ K'^m` carrying the action of `σ` to that of `α(σ)`. For `G_K`, the same with
`AlgebraicClosure K = ⋃_m K^m` (prosolvability). The multiplication of `K^m` is not recovered here.

**Checks.**

- For `K = ℚ_p` and `H = G`, `U(G) ⊗ ℚ_p ≅ ℚ_p` is one-dimensional. Using the whole pro-`p` part
  `ℤ_p × ℤ_p` of `G^ab` (`p` odd) in place of `U(G)` would add the unramified line.
- Along the maps induced by inclusions, the norms (`artinMap_norm`), the inverse limit of the
  `U(H)` is not `K^m` (1.4 Check).

*Needs:* 1.4; 2.3; 0.2–0.5; ClassFieldTheory Layer 7 (`artinMap_congr`).

### Examples

1. **`G^ab` does not see inertia.** For `p` odd, `G_{ℚ_p}^ab ≅ μ_{p−1} × ℤ_p × Ẑ` with inertia
   `μ_{p−1} × ℤ_p × 0` (0.4). Writing `Ẑ = ℤ_p × ∏_{ℓ ≠ p} ℤ_ℓ`, the automorphism exchanging the two
   factors `ℤ_p` is continuous and does not preserve the image of inertia. So 2.3 needs `m ≥ 1`,
   and 2.1 is all that `G^ab` recovers without the filtration.
2. For `m = 1` and `K = ℚ_p`, the colimit of 2.4 runs over the finite abelian `L/ℚ_p`, and
   `(k^1)_+` is `ℚ_p^ab` as a `ℚ_p`-linear `Gal(ℚ_p^ab/ℚ_p)`-module.

### Dependencies

Layers 0–1; ClassFieldTheory Layer 7; FilteredLocalGaloisGroups Layers 0–1 and §3.1.

## Layer 3: comparison with the filtration

### 3.1 Integers and completion

**Comparison** [Mochizuki 1997, Prop. 2.2; Hyeon 2025, Prop. 4.3]. Let `m ≥ 1` and give
`G_K^{m+1}` its upper filtration. For `H` the image of `G_L`, the filtration on `H` is the upper
filtration of `G_L` (FilteredLocalGaloisGroups §2.2), so `U'(H) = Art_L(U_L^{(ε e_L)})` (0.4, 2.3)
and `log U_L^{(ε e_L)} = 𝓂_L^{ε e_L} = p^ε 𝒪_L` (`deepUnitExpLogEquiv`, valid since
`e_L < (p − 1) ε e_L`). So the isomorphism of 2.4 carries `(𝒪_{k^m})_+(G_K^{m+1})` onto the
integral closure `𝒪_{K^m}` of `𝒪_K` in `K^m`, and `(ℂ_{k^m})_+(G_K^{m+1})` onto `ℂ_{K^m}`, the
closure of `K^m` in `ℂ_p` through 0.1, as `G_K^{m+1}`-modules; the second is a homeomorphism, the
`p`-adic topology of `𝒪_{K^m}` being the one induced from `ℂ_p`.

**Checks.**

- `K = ℚ_p`, `p` odd: `ε = e = 1`, `log U^(1) = pℤ_p` and `p^{−1}·pℤ_p = ℤ_p`.
- `K = ℚ_2`: `ε = 2`, `log U^(2) = log(1 + 4ℤ_2) = 4ℤ_2` and `2^{−2}·4ℤ_2 = ℤ_2`. With `ε = 1` the
  depth-one group `ℤ_2^×` contains `−1 ∈ ker log`, and `2^{−1}·log(ℤ_2^×) = 2ℤ_2 ≠ ℤ_2`.
- `K = ℚ_3(μ_3)`: `e = 2`, and at depth `2` `log(1 + 3𝒪_K) = 3𝒪_K`, scaled to `𝒪_K`. At depth `1`
  the logarithm is not injective, `μ_3 ⊆ U^(1)`: the depth is `ε e`, not `ε`.
- `(ℂ_{k^m})_+(G_K^{m+1}) ≠ (k^m)_+(G_K^{m+1})` for `m ≥ 1`: `K^m` is not complete, having
  countably infinite dimension over `ℚ_p` (the argument of PadicPeriodRings §1.2 Checks).

*Needs:* 1.5; 2.3–2.4; 0.4–0.5; FilteredLocalGaloisGroups §2.2; PadicPeriodRings §1.2; Tau Ceti
`deepUnitExpLogEquiv`.

### 3.2 Recovery

A `(0, ∞)`-filtered isomorphism `α : G_K^{m+1} ≃ₜ* G_{K'}^{m+1}`, `m ≥ 1`, which is
`[0, ∞)`-filtered by 2.3, induces `ℚ_p`-linear isomorphisms `𝒪_{K^m} ≃ 𝒪_{K'^m}` and
`ℂ_{K^m} ≃ ℂ_{K'^m}`, the second a homeomorphism, carrying the action of `σ` to that of `α(σ)` and
compatible with 2.4. For `G_K`: `𝒪_{AlgebraicClosure K}` and `ℂ_p` [Mochizuki 1997, Prop. 2.2].

*Needs:* 1.5; 2.3; 3.1.

### Examples

For `m = 1`, `K = ℚ_p`: `(𝒪_{k^1})_+` is the ring of integers of `ℚ_p^ab` and `(ℂ_{k^1})_+` its
completion `\widehat{ℚ_p^ab}`.

### Dependencies

Layers 0–2; FilteredLocalGaloisGroups §2.2; PadicPeriodRings §1.2.

## Layer 4: Hodge–Tate numbers and uniformizing characters

This layer is about one field `K` and involves no isomorphism of Galois groups. Let `E/ℚ_p` be
finite with an embedding of `K`. From 4.6 on, `E` is Galois over `ℚ_p`, so that `E` contains every
embedding of `K`; 4.4 and 4.5 do not use this.

### 4.1 Bounds

`Σ_i d^i_K(V) ≤ dim_{ℚ_p} V`, with equality exactly when `V` is Hodge–Tate in the sense of
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.1: `Σ_i d^i_K(V) = dim_K D_HT(V)`.

**Checks.**

- `V = ℚ_p(1) ⊕ ℚ_p`: `d^1 = d^0 = 1`, the sum is `2 = dim V`.
- `V = ℚ_p^2` with `σ ↦ [[1, log χ_cyc(σ)], [0, 1]]`, a `1`-step solvable representation: `d^0 = 1`,
  since `log χ_cyc` is a nonzero class in `H¹(G_K, ℂ_p)` (PadicPeriodRings §1.9), and `d^i = 0`
  for `i ≠ 0`. The sum is `1 < 2`: `V` is not Hodge–Tate.

*Needs:* 0.1; PadicPeriodRings §§1.1, 1.9; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.1.

### 4.2 Lines with coefficients

For `E/ℚ_p` finite Galois with an embedding of `K`, and `V` an `E`-linear Hodge–Tate representation
of `E`-dimension `1`, `d^i_K(V) = [E : K] · #{τ : K → E | HT_τ(V) = i}`: decompose
`ℂ_p ⊗_{ℚ_p} V = ∏_{τ' : E → ℂ_p} ℂ_p ⊗_{E,τ'} V`, whose factors are permuted by `G_K` in
`[K : ℚ_p]` orbits of size `[E : K]`, and use `tateSen_H0` (PadicPeriodRings §1.9)
[Serre, *Abelian ℓ-adic representations*, III, App. §5; Mochizuki 2012, Prop. 3.2].

*Needs:* 4.1; PadicPeriodRings §1.9; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.1.

### 4.3 Descent of invariants

With `F` the fixed field of `ker ρ`, `(ℂ_p ⊗ V)^{G_K} = (ℂ_F ⊗ V)^{G_K}`, `ℂ_F` the closure of `F`,
by Ax–Sen–Tate for the closed subgroup `ker ρ` (PadicPeriodRings §1.2) [Hyeon 2025, Lem. 5.1]. For
`V` `m`-step solvable, `F ⊆ K^m`, so the invariants may be computed in `ℂ_{K^m} ⊗ V(χ^{−i})`. This
applies to each twist: for `m ≥ 1`, `V(χ^{−i})` is `m`-step solvable whenever `V` is, because `χ`
factors through `G_K^ab = G_K^1`, and so through `G_K^m`. Likewise, for `m' ≤ m`,
`ℂ_{K^{m'}} = ℂ_{K^m}^{G_K^[m']}`.

*Needs:* PadicPeriodRings §1.2.

### 4.4 Uniformizing characters

A continuous `ρ : G_K^ab → E^×` is **uniformizing** (`IsUniformizing`)
[Mochizuki 1997, Def. 3.2; Hyeon 2025, §5] if there are an open subgroup `I ≤ 𝒪_K^×` and a
`ℚ_p`-algebra homomorphism `ι : K → E` with `ρ(Art_K(u)) = ι(u)` for `u ∈ I`. An `E`-linear
representation of `G_K` on a line is the same as a character `G_K → E^×`, which factors through
`G_K^ab`. Agreement on an open subgroup of inertia is Serre's inertial equivalence
[Serre, *Abelian ℓ-adic representations*, III, App. §5; Mochizuki 2012, Def. 3.1(i);
Hoshi 2013, Def. 1.2(i)]; the quasi-Lubin–Tate characters of Mochizuki 2012, Def. 3.1(iii), are
the same notion with `E` mapping into a finite extension of `K` instead of `K` into `E`.

**Checks.** On `K = E = ℚ_p`:

- the trivial character is not uniformizing: `u = 1` fails on every open subgroup of `ℤ_p^×`;
- `χ_cyc` is not uniformizing: `χ_cyc(Art(u)) = u⁻¹` (`localCyclotomicCharacter_artinMap_padic`),
  and `u⁻¹ = u` fails on every open subgroup;
- `χ_cyc⁻¹` is uniformizing, with `I = ℤ_p^×` and `ι = id`;
- `χ_cyc⁻¹` times an unramified character is uniformizing too: the definition constrains `ρ` on
  units only.

*Needs:* ClassFieldTheory Layer 7 (`artinMap`).

### 4.5 Existence

(`exists_isUniformizing`) For `K ⊆ E`, the composite
`G_K^ab → G_E^ab → (image of inertia) ≅ 𝒪_E^× ⊆ E^×` of the transfer, the projection along the
coordinates of FilteredLocalGaloisGroups §3.1 for a uniformizer of `E`, and `Art_E⁻¹` (0.4) is
continuous and sends `Art_K(u)` to `u` for every `u ∈ 𝒪_K^×` (0.3). It is uniformizing with `ι` the
inclusion. This is the Lubin–Tate character of `E` restricted to `G_K`
[Serre, *Abelian ℓ-adic representations*, III, App. §4, Prop. 4; Hyeon 2025, Ex. 5.4].

**Checks.**

- For `K = E = ℚ_p` and the uniformizer `p`, the character sends `Art(u)` to `u` on `ℤ_p^×` and
  `Art(p)` to `1`, so it is `χ_cyc⁻¹`: the two agree on the dense image of `Art`
  (`denseRange_artinMap`, `localCyclotomicCharacter_artinMap_padic`,
  `localCyclotomicCharacter_artinMap_padic_uniformizer`). For the uniformizer `ϖ = p v`,
  `v ∈ ℤ_p^×`, it sends `Art(p) = Art(ϖ)·Art(v⁻¹)` to `v⁻¹`: it is `χ_cyc⁻¹` times an unramified
  character.

*Needs:* 4.4; 0.2–0.4; FilteredLocalGaloisGroups §3.1.

### 4.6 The Hodge–Tate criterion

`ρ` is uniformizing if and only if `d^{−1}_K(ρ) = [E : K]` and
`d^0_K(ρ) = [E : K]([K : ℚ_p] − 1)`, for `ρ` viewed as a `ℚ_p`-representation on `E`
[Hyeon 2025, Prop. 5.5; compare Mochizuki 2012, Prop. 3.3]. If `ρ` is uniformizing with `ι`, it is
locally algebraic with `m_ι = 1` and `m_τ = 0` otherwise, so `HT_ι = −1` and `HT_τ = 0`
(FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3), and 4.2 gives the numbers. Conversely the
two numbers add up to `dim_{ℚ_p} E`, so `ρ` is Hodge–Tate (4.1), hence locally algebraic, and 4.2
leaves exactly one `τ` with `HT_τ = −1` and all others `0`.

**Checks.**

- The sign, computed on `K = E = ℚ_p`: the character of 4.5 for the uniformizer `p` is
  `ρ = χ_cyc⁻¹` (4.5 Check; for another uniformizer it is an unramified twist, with the same
  Hodge–Tate numbers), so `ℂ_p ⊗ ρ(χ_cyc^{−i}) = ℂ_p(−1 − i)`, which has nonzero
  `G_{ℚ_p}`-invariants exactly for `i = −1` (`tateSen_H0`): `d^{−1}_{ℚ_p}(ρ) = 1` and
  `d^1_{ℚ_p}(ρ) = d^0_{ℚ_p}(ρ) = 0`, matching the criterion with `[E : K] = [K : ℚ_p] = 1`. The
  non-uniformizing `χ_cyc` has `d^1 = 1` and `d^{−1} = 0`.

*Needs:* 4.1–4.2, 4.4; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3.

### Examples

For `K = ℚ_p`, `d^i_{ℚ_p}(ℚ_p(n)) = 1` exactly for `i = n` (`tateSen_H0`). Every Check of 4.4 is an
instance of 4.6: on `ℚ_p` the trivial character has `d^0 = 1`, `χ_cyc` has `d^1 = 1`, and only the
characters with `d^{−1} = 1` are uniformizing.

### Dependencies

Layer 0 (0.1–0.4); ClassFieldTheory Layer 7; FilteredLocalGaloisGroups §3.1; PadicPeriodRings
§§1.1–1.2, 1.9; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1, R07.P7.3.

## Layer 5: geometricity criteria

No filtration appears in this layer. Its hypothesis is a compatibility of a group isomorphism with
the completions `ℂ_{K^m}`, after Mochizuki's criteria for geometricity [Mochizuki 2012, §3].

### 5.1 Isomorphisms of Hodge–Tate type

Let `m ≥ 1` and `α : G_K^{m+1} ≃ₜ* G_{K'}^{m+1}` a continuous isomorphism; `p = p'` by 2.1. `α` is
**of Hodge–Tate type at level `m`** if there is a `ℚ_p`-linear homeomorphism
`h : ℂ_{K^m} → ℂ_{K'^m}` with `h(σ x) = α_m(σ) h(x)` for `σ ∈ G_K^m`. A continuous isomorphism
`α : G_K ≃ₜ* G_{K'}` is **of Hodge–Tate type** if there is a `ℚ_p`-linear homeomorphism
`h : ℂ_p → ℂ_p` with `h(σ x) = α(σ) h(x)`, `G_K` and `G_{K'}` acting through the models 0.1
[Mochizuki 2012, Def. 3.1(iv), "HT-type"]. `h` is not required to be multiplicative. Mochizuki's
"CHT-type" adds `χ_{K'} ∘ α = χ_K`, which holds for every isomorphism by 2.2.

Of Hodge–Tate type at level `m` implies of Hodge–Tate type at every level `m' ≤ m`, for the induced
isomorphism of `G^{m'+1}`: `h` restricts to `ℂ_{K^{m'}} = ℂ_{K^m}^{G_K^[m']} → ℂ_{K'^{m'}}` (4.3).
Of Hodge–Tate type implies of Hodge–Tate type at every level `m ≥ 1`, for the same reason.

**Checks.**

- For `K = K'` and `α` conjugation by `τ ∈ G_K^{m+1}`, the action of `τ` on `ℂ_{K^m}` is an `h`.

*Needs:* 0.1; 2.1–2.2; 4.3; PadicPeriodRings §§1.1–1.2.

### 5.2 Hodge–Tate numbers are preserved

If `α : G_K^{m+1} ≃ₜ* G_{K'}^{m+1}` is of Hodge–Tate type at level `m`, then
`d^i_{K'}(V ∘ α_m⁻¹) = d^i_K(V)` for every `m`-step solvable `V` and every `i`
[Mochizuki 2012, Thm. 3.5, proof of (a) ⇒ (b); Mochizuki 1997, Cor. 3.1; Hyeon 2025, Prop. 5.3].
By 4.3, `(ℂ_p ⊗ V(χ^{−i}))^{G_K} = (ℂ_{K^m} ⊗ V(χ^{−i}))^{G_K^m}`, and `h ⊗ id` carries it onto
the corresponding space for `K'` and `V ∘ α_m⁻¹`, because `χ_{K'} ∘ α_1 = χ_K` (2.2). Its
`ℚ_p`-dimension is `[K : ℚ_p]·d^i_K(V)` on one side and `[K' : ℚ_p]·d^i_{K'}(V ∘ α_m⁻¹)` on the
other, and `[K : ℚ_p] = [K' : ℚ_p]` (2.1). The same holds for `α : G_K ≃ₜ* G_{K'}` of Hodge–Tate
type and every `V`.

**Checks.**

- For `p` odd, `K = ℚ_p(√p)` and `V = ℚ_p` trivial, the invariants are `K`, of `ℚ_p`-dimension
  `2 = [K : ℚ_p]·d^0_K(V)`. `h` is only `ℚ_p`-linear, so the `ℚ_p`-dimension is what it preserves,
  and the division by the degree is needed.

*Needs:* 5.1; 2.1–2.2; 4.3.

### 5.3 Uniformizing characters are preserved

Let `α : G_K^{m+1} ≃ₜ* G_{K'}^{m+1}`, `m ≥ 1`, be of Hodge–Tate type at level `m`, with `K, K'`
embedded in `E` finite Galois over `ℚ_p`. Then `ρ ∘ α_1⁻¹` is uniformizing for `K'` if and only if
`ρ` is uniformizing for `K` [Hyeon 2025, Cor. 5.6; Mochizuki 2012, Thm. 3.5, proof of (b) ⇒ (c)]:
characters of `G^ab` are `1`-step, hence `m`-step, solvable, so 5.2 applies; with
`[K : ℚ_p] = [K' : ℚ_p]` (2.1), the numbers of 4.6 agree.

*Needs:* 5.2; 2.1; 4.6.

### 5.4 The criterion over the base

Let `m ≥ 1` and `α : G_K^{m+1} ≃ₜ* G_{K'}^{m+1}` of Hodge–Tate type at level `m`. By 2.3, `α_1`
carries the image of inertia onto the image of inertia, which is `Art(𝒪^×)` (0.4); let
`α_U = Art_{K'}⁻¹ ∘ α_1 ∘ Art_K : 𝒪_K^× ≃ₜ* 𝒪_{K'}^×`. There are a field isomorphism
`f : K ≃+* K'` and an open subgroup `I ≤ 𝒪_K^×` with `f(u) = α_U(u)` for `u ∈ I`; by 0.6, `f` is
determined by `α` [Mochizuki 1997, §4; Hoshi 2013, Thm. 3.3, Claim 3.3.A]. Proof: choose `E/ℚ_p`
finite Galois containing both `K` and `K'`. 4.5 gives `ρ` for `K`, and 5.3 makes `ρ ∘ α_1⁻¹`
uniformizing for `K'` with some `ι'`. On a common open subgroup `ι = ι' ∘ α_U`, so
`ι(K) = ι'(K')` (0.6) and `f = ι'⁻¹ ∘ ι`.

*Needs:* 5.3; 2.3; 0.4, 0.6; 4.5.

### 5.5 Uniqueness

If two ring isomorphisms `θ_1, θ_2 : K^{m+1} ≃+* K'^{m+1}` both induce the same
`α_{m+1} : G_K^{m+1} ≃ G_{K'}^{m+1}` by conjugation, then `θ_1|_K = θ_2|_K`, and `θ_1 = θ_2` when
`m ≥ 1` [Hyeon 2025, Thm. 1.5(i)–(ii)]. The automorphism `γ = θ_2⁻¹θ_1` of `K^{m+1}` commutes with
`G_K^{m+1}`, so it preserves `K`, and `Art_K(γ x) = Art_K(x)` (`artinMap_congr`) gives
`γ|_K = id` (`injective_artinMap`). Then `γ ∈ Z(G_K^{m+1})`, trivial for `m ≥ 1`
(`center_solvableQuotient_eq_bot`, FilteredLocalGaloisGroups §3.4). The same argument with
`Z(G_K) = 1` (AnabelianGeometryAndNonabelianChabauty §3.5) gives uniqueness of a ring isomorphism
`AlgebraicClosure K ≃+* AlgebraicClosure K'` inducing a given `α : G_K ≃ G_{K'}`
[Mochizuki 1997, proof of Thm. 4.2].

*Needs:* ClassFieldTheory Layers 7–8; FilteredLocalGaloisGroups §3.4;
AnabelianGeometryAndNonabelianChabauty §3.5.

### 5.6 Restriction to open subgroups

Let `m ≥ 0` and `α : G_K^{m+3} ≃ₜ* G_{K'}^{m+3}` of Hodge–Tate type at level `m + 2`. Let
`L ⊆ K^{m+1}` be finite Galois over `K` and `H` the image of `G_L`. Then `α(H)` is the image of
`G_{L'}` for some `L' ⊆ K'^{m+1}` finite Galois over `K'`, since `α` preserves
`(G^{m+3})^[m+1]` and normality. As `G_L ⊇ G_K^[m+1]`, `G_L^[2] ⊇ G_K^[m+3]`
(`closedDerivedSeries_add_le`), so `H^2 ≅ G_L^2` (FilteredLocalGaloisGroups Layer 0), and `α`
induces `α_L : G_L^2 ≃ₜ* G_{L'}^2`. `α_L` is of Hodge–Tate type at level `1`: `L^1 ⊆ K^{m+2}`, and
`ℂ_{L^1}` is the subspace of `ℂ_{K^{m+2}}` fixed by the image of `G_L^[1]` (Ax–Sen–Tate,
PadicPeriodRings §1.2), so `h` restricts to `ℂ_{L^1} → ℂ_{L'^1}`. Mochizuki's conditions on open
homomorphisms are likewise imposed on all pairs of open subgroups [Mochizuki 2012, Def. 3.1(iv);
Hoshi 2013, Lem. 1.4].

**Checks.**

- For `L = K`, `α_L` is the induced isomorphism `α_2` of `G^2`, and the restriction of `h` is the
  one of 5.1.

*Needs:* 5.1; FilteredLocalGaloisGroups Layer 0; PadicPeriodRings §1.2.

### 5.7 The criterion over `K^{m+1}`

Let `m ≥ 0` and `α : G_K^{m+3} ≃ₜ* G_{K'}^{m+3}` of Hodge–Tate type at level `m + 2`. There is a
ring isomorphism `θ : K^{m+1} ≃+* K'^{m+1}` with `α_{m+1}(σ) = θ σ θ⁻¹` for all
`σ ∈ G_K^{m+1}`; it is unique for `m ≥ 1`, and `θ|_K` is unique for `m = 0` (5.5). Proof: for each
finite Galois `L/K` inside `K^{m+1}`, 5.6 gives `α_L`, and 5.4 with `m = 1` gives `θ_L : L ≃ L'`
extending the unit map on an open subgroup. For `L_1 ⊆ L_2` the transfer square 0.3 and 0.6 give
`θ_{L_2}|_{L_1} = θ_{L_1}`, so the `θ_L` glue to `θ` on `K^{m+1}`. The conjugation identity holds on
an open subgroup of units of each `L`, by naturality of the transfer and `artinMap_congr` (on
`I ∩ γ⁻¹ I` for the conjugating `γ`), hence on `L` by 0.6 [Mochizuki 1997, §4; Hyeon 2025, proof of
Thm. 1.5].

*Needs:* 5.4–5.6; 0.2–0.3, 0.6.

### 5.8 The criterion for `G_K`

A continuous isomorphism `α : G_K ≃ₜ* G_{K'}` of Hodge–Tate type is conjugation by a unique ring
isomorphism `θ : AlgebraicClosure K ≃+* AlgebraicClosure K'` with `θ(K) = K'`
[Mochizuki 2012, Thm. 3.5(ii)]. Proof: by 5.1, every induced `α_{m+3}` is of Hodge–Tate type at
level `m + 2`, and 5.7 gives `θ_{m+1}`, compatible in `m` by 5.5 (`m ≥ 1`). They glue to
`θ : AlgebraicClosure K = ⋃_m K^m → AlgebraicClosure K' = ⋃_m K'^m` with `α = θ (·) θ⁻¹` on every
`G_K^{m+1}`, hence on `G_K` (prosolvability). Uniqueness is 5.5.

*Needs:* 5.1, 5.5, 5.7; FilteredLocalGaloisGroups Layer 0.

### Examples

1. **`m = 0` in 5.7.** For `K = K' = ℚ_p` and `α` the identity of `G_{ℚ_p}^3`, every
   `σ ∈ G_{ℚ_p}^1 = Gal(ℚ_p^ab/ℚ_p)` gives a solution `θ = σ` at level `1`, since `G^1` is abelian;
   `θ|_{ℚ_p}` is the identity in every case. Uniqueness on `K^1` fails, as 5.5 allows.

### Dependencies

Layers 0, 2 and 4; ClassFieldTheory Layers 7–8; FilteredLocalGaloisGroups Layer 0 and §3.4;
PadicPeriodRings §§1.1–1.2; AnabelianGeometryAndNonabelianChabauty §3.5.

## Layer 6: the theorems

### 6.1 Filtered isomorphisms are of Hodge–Tate type

For `m ≥ 1`, a `(0, ∞)`-filtered isomorphism `α : G_K^{m+1} ≃ₜ* G_{K'}^{m+1}` is of Hodge–Tate type
at level `m`, with `h` the isomorphism `ℂ_{K^m} ≃ ℂ_{K'^m}` of 3.2. A `(0, ∞)`-filtered isomorphism
`α : G_K ≃ₜ* G_{K'}` is of Hodge–Tate type, with `h : ℂ_p ≃ ℂ_p` of 3.2.

*Needs:* 3.2; 5.1.

### 6.2 The weak theorem

[Hyeon 2025, Thm. 1.4] If `α : G_K^2 ≃ₜ* G_{K'}^2` is `(0, ∞)`-filtered, there are a field
isomorphism `f : K ≃+* K'` and an open subgroup `I ≤ 𝒪_K^×` with `f(u) = α_U(u)` for `u ∈ I`, and
`f` is determined by `α`: 6.1 with `m = 1`, and 5.4.

*Needs:* 5.4; 6.1.

### 6.3 The strong theorem

[Hyeon 2025, Thm. 1.5] Let `m ≥ 0` and `α : G_K^{m+3} ≃ₜ* G_{K'}^{m+3}` be `(0, ∞)`-filtered. There
is a ring isomorphism `θ : K^{m+1} ≃+* K'^{m+1}` with `α_{m+1}(σ) = θ σ θ⁻¹` for all
`σ ∈ G_K^{m+1}`, unique for `m ≥ 1`, with `θ|_K` unique for `m = 0`: 6.1 at level `m + 2`, and 5.7.

*Needs:* 5.7; 6.1.

### 6.4 Mochizuki's theorem

[Mochizuki 1997, Thm. 4.2; Neukirch–Schmidt–Wingberg, (12.2.7)] The map of FilteredLocalGaloisGroups
§2.4, from field isomorphisms `K ≃+* K'` to `Out_Filt(G_K, G_{K'}; S)`, is bijective for
`S = (0, ∞)` and for `S = [0, ∞)`. More precisely, for a continuous isomorphism
`α : G_K ≃ₜ* G_{K'}` the following are equivalent [Mochizuki 2012, Thm. 3.5(ii), Cor. 3.7]:

1. `α` is `(0, ∞)`-filtered;
2. `α` is `[0, ∞)`-filtered;
3. `α` is of Hodge–Tate type;
4. `α` is conjugation by a ring isomorphism `θ : AlgebraicClosure K ≃+* AlgebraicClosure K'` with
   `θ(K) = K'`, and this `θ` is unique.

(4) ⇒ (2) is the well-definedness of the map of FilteredLocalGaloisGroups §2.4, (2) ⇒ (1) restricts
the index set, (1) ⇒ (3) is 6.1 and (3) ⇒ (4) is 5.8. Injectivity of the map: an automorphism of
`K` inducing an inner automorphism of `G_K` acts trivially on `G_K^ab`, so is the identity
(`injective_artinMap`, as in 5.5). Surjectivity: (1) ⇒ (4), and the class of `α` is the image of
`θ|_K`. So every filtered isomorphism is itself, not only up to inner automorphisms, conjugation by
a field isomorphism of the algebraic closures.

*Needs:* 5.5, 5.8; 6.1; FilteredLocalGaloisGroups §2.4.

### Examples

1. **Inner automorphisms only.** Every `(0, ∞)`-filtered automorphism of `G_{ℚ_p}` is inner (6.4,
   `ℚ_p` having no nontrivial automorphisms). Without the filtration the corresponding statement
   fails over quadratic extensions: for `p` odd and `K/ℚ_p` quadratic, `G_K` has an outer
   automorphism `α` such that no nonzero power of `α` is induced by an automorphism of `K`, since
   for every `n ≠ 0` the automorphism that `αⁿ` induces on the group-theoretically reconstructed
   `K⁺` does not preserve `ℚ_p⁺` [Hoshi–Nishio 2022, Lem. 2.4: `p` odd, `[K : ℚ_p] = 2`]; by 6.4
   no such power is `(0, ∞)`-filtered. For `G_{ℚ_p}` itself this example makes no claim: the
   construction of an outer automorphism of `G_{ℚ_p}` in Neukirch–Schmidt–Wingberg, VII §5,
   pp. 422–423, which Hoshi 2013, Rem. 3.3.1, uses, contains a mistake [Ishii 2026], as the
   official NSW errata record.

### Dependencies

Layers 3 and 5; FilteredLocalGaloisGroups §2.4.

## Scope and ownership

This roadmap owns:

- the `p`-adic model of `G_K`, the continuous transfer `G^ab → H^ab` of an open subgroup, its
  reciprocity form, the comparison of the unit filtration with the upper filtration in `G_K^ab`,
  the kernel, image and `ℤ_p`-linearity of the logarithm on principal units (its product
  law is ColemanIntegration L0.13), and the spanning lemma for open subgroups of
  units (Layer 0);
- the group-theoretic constructions on abstract (filtered) profinite groups (Layer 1), and their
  comparison with the numerical invariants, the cyclotomic character and the Frobenius lifts it
  characterizes, inertia, the additive module `K^m`, and the ring of integers and completion of
  `K^m` of a finite extension of `ℚ_p`, stated as invariance under isomorphisms (Layers 2–3);
- the Hodge–Tate numbers `d^i_K` and the uniformizing characters of a finite extension of `ℚ_p`
  (Layer 4);
- isomorphisms of Hodge–Tate type between solvable quotients and between absolute Galois groups,
  and the criteria that they are geometric (Layer 5);
- the theorems of Mochizuki and Hyeon (Layer 6).

It does not own:

- **Filtered profinite groups and the filtered local Galois groups**: the closed derived series,
  solvable quotients `G^m`, filtrations, filtered isomorphisms relative to an index set,
  `Out_Filt`, quotient filtrations, restriction to open subgroups, the upper filtration on `G_K^m`,
  and centre-freeness of `G_K^m`, `m ≥ 2`: FilteredLocalGaloisGroups.
- **Centre-freeness of `G_K`**: AnabelianGeometryAndNonabelianChabauty §3.5.
- **Local class field theory**: the Artin map, its norm functoriality, naturality, injectivity,
  the finite-level transfer square and unit-filtration reciprocity: ClassFieldTheory.
- **`ℂ_p` and Hodge–Tate theory**: the Galois action on `ℂ_p`, Ax–Sen–Tate and Tate's computation
  of `ℂ_p(i)^{G_K}`: PadicPeriodRings. `D_HT`, labelled Hodge–Tate weights and the local character
  criterion: FiniteFlatGroupsAndIntegralPadicHodgeTheory.
- **Local fields of positive characteristic.** The anabelian theorems for `𝔽_q((t))` and its
  finite extensions are proved by a different method (Abrashkin) and are not here.
- **Anabelian geometry of curves** over `p`-adic and number fields:
  AnabelianGeometryAndNonabelianChabauty.
- **The unfiltered counterexamples.** Non-isomorphic finite extensions of `ℚ_p` with isomorphic
  absolute Galois groups exist [Yamagata 1976; Jarden–Ritter 1979]. Their proof needs the
  Jannsen–Wingberg presentation of `G_K`, which no roadmap builds; they are cited, not targets.
  Layer 2, example 1, is the provable form of the same phenomenon that this roadmap needs.
- **Open homomorphisms.** The criteria of Layer 5 are for isomorphisms. Geometricity of open
  homomorphisms `G_K → G_{K'}` that are not isomorphisms [Mochizuki 2012, Thm. 3.5(i); Hoshi 2013]
  is not in this roadmap.

## Exact supplier contracts

### From FilteredLocalGaloisGroups

[FilteredLocalGaloisGroups](../FilteredLocalGaloisGroups/README.md):

- **Layer 0.** `closedDerivedSeries`, `SolvableQuotient`, functoriality, the derived series of a
  closed subgroup above `G^[m]` (`closedDerivedSeries_add_le`, and the isomorphism `H^n ≅ H̄^n`),
  the commutator of an intersection, prosolvability `iInf_closedDerivedSeries_eq_bot`.
- **Layer 1.** `GroupFiltration`, `IsFiltered`, `FilteredOut`, `GroupFiltration.quotient`,
  `GroupFiltration.restrict`, the Herbrand functions `ψ_H`, and `exists_isFiltered_restrict`.
- **Layer 2.** The open-subgroup model `exists_continuousMulEquiv_fixingSubgroup` (§2.0), the upper
  filtration on `G_K` and `G_K^m` (§2.1), its restriction to open subgroups (§2.2), and the map from
  continuous field isomorphisms to `Out_Filt` (§2.4).
- **Layer 3.** The coordinates `artinCoordinateHom` (§3.1), the Galois action and norms in
  coordinates (§3.2), and centre-freeness `center_solvableQuotient_eq_bot`, `m ≥ 2` (§3.4).

### From ClassFieldTheory

[ClassFieldTheory](../ClassFieldTheory/README.md), implemented in Tau Ceti:
`TauCeti.ClassFieldTheory.artinMap`, `artinMap_restrict`, `artinMap_norm`, `artinMap_congr`,
`continuous_artinMap`, `denseRange_artinMap`, `injective_artinMap` (Layer 8, under `CharZero K`), `unramifiedCoordinate_artinMap`,
`map_artinMap_unitFiltration_zero`, `localCyclotomicCharacter_artinMap_padic`,
`localCyclotomicCharacter_artinMap_padic_uniformizer`,
`abelianizedLocalCyclotomicCharacter_artinMap_norm`, and the finite-level transfer square
`TauCeti.ClassFieldTheory.ClassFormation.artinMap_groundInclusion`
(`TauCeti/NumberTheory/ClassFieldTheory/Formation/ArtinMap.lean`, Layer 4). Targets:
`cyclotomicCharacter_artinMap` (Layer 7, the unit normalization for every finite `ℚ_p`-algebra
structure); **absolute unit-filtration reciprocity** `map_artinMap_unitFiltration_eq_upper`
(Layer 7): for a nonarchimedean local field `K` and every integer `n ≥ 0`, the image of `U(K,n)`
under `artinMap` is the image of `localAbsoluteUpperRamificationGroup K n` in `G_K^ab`.

### From ColemanIntegration

[ColemanIntegration](../ColemanIntegration/README.md) L0.13, with L0.10 for the convergence it uses:
for `K` complete, nontrivially normed, ultrametric and of characteristic zero (a finite extension of
`ℚ_p` with the norm extending `|·|_p` is one), `log(1 + u) + log(1 + v) = log((1 + u)(1 + v))` for
`‖u‖, ‖v‖ < 1`, so `u ↦ log u` is a continuous group homomorphism `1 + 𝓂_K → (K, +)` vanishing on
the roots of unity in `1 + 𝓂_K`. A README target, with no declaration in its `Suggested.lean`; the
kernel being exactly `μ_{p^∞}(K)` is not part of it.

### From PadicPeriodRings

[PadicPeriodRings](../PadicPeriodRings/README.md):

- §§1.1, 2.1: the continuous action of `G_K` on `ℂ_p = PadicComplex p`, for `K` a finite intermediate
  field of `PadicAlgCl p` (`completedGaloisAction`, `completedGaloisAction_continuous`).
- §1.2: Ax–Sen–Tate, `padicComplex_fixed_eq` and `padicComplex_fixed_closure_eq` (the fixed points
  of a closed subgroup `H ≤ G_{ℚ_p}` are the closure of its fixed field).
- §1.9: Tate's `tateSen_H0`, `ℂ_p(i)^{G_K} = 0` for `i ≠ 0` and `K` for `i = 0`, and the class of
  `log χ` in `H¹(G_K, ℂ_p)` from `tateSen_H1`.

### From FiniteFlatGroupsAndIntegralPadicHodgeTheory

[FiniteFlatGroupsAndIntegralPadicHodgeTheory](../FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md):

- §R07.P7.1: `D_HT(V) = (B_HT ⊗_{ℚ_p} V)^{G_K}`, its dimension bound, Hodge–Tate representations,
  and the labelled weight multisets `HT_τ(V)`, `τ : K → E`, for `E`-linear `V`, `E` containing all
  embeddings of `K`, with `HT_τ(χ_cyc) = +1`.
- §R07.P7.3: the local character criterion: a continuous `ψ : G_K → E^×` is Hodge–Tate if and only
  if it is locally algebraic, `ψ(Art_K(u)) = ∏_τ τ(u)^{m_τ}` on an open subgroup of `𝒪_K^×`, and
  then `HT_τ(ψ) = −m_τ`, under arithmetic reciprocity.

### From AnabelianGeometryAndNonabelianChabauty

[AnabelianGeometryAndNonabelianChabauty](../AnabelianGeometryAndNonabelianChabauty/README.md)
§3.5, Local Galois centre-freeness: `Z(G_K) = 1` for `K/ℚ_p` finite.

### From LocalGaloisGroups and LocalFieldsRamification

[LocalGaloisGroups](../../Completed/LocalGaloisGroups/README.md) Layer 5 and
[LocalFieldsRamification](../../Completed/LocalFieldsRamification/README.md), implemented in Tau
Ceti:

- `TauCeti.unitFiltration K i`, `TauCeti.absoluteRamificationIndex K p`, `deepUnitExpLogEquiv`
  (`log : U(K,i) ≃ₜ* 𝓂[K]^i` for `e < (p − 1)i`), `log_mul_of_mem_unitFiltration`,
  `exists_mem_unitFiltration_log_eq_smul`, and the convergence of `log` on `U(K,1)`
  (`hasSum_log_of_mem_unitFiltration_one`, `continuous_log_unitFiltration`).
- `TauCeti.inertiaSubgroup`, `TauCeti.wildInertiaSubgroup`, `TauCeti.maximalUnramifiedExtension`,
  and the Sylow statements `isProPSylow_wildInertiaSubgroup` and
  `eq_subgroupOf_wildInertiaSubgroup_of_isProPSylow` (`TauCeti/NumberTheory/LocalField/WildInertia/Basic.lean`):
  wild inertia is the unique Sylow pro-`p` subgroup of inertia, the `G_K` case of 2.3.
- `TauCeti.localCyclotomicCharacter`, agreeing with Mathlib's `cyclotomicCharacter` (LocalGaloisGroups
  Layer 5).
- `TauCeti.IsArithFrobeniusLift`, `isArithFrobeniusLift_iff` (Frobenius lifts through the roots of
  `X^{q^f} − X`) and `IsArithFrobeniusLift.coe_localCyclotomicCharacter` (`χ^{(ℓ)} = q` on them for
  `ℓ ≠ p`), the inputs of the Frobenius criterion in 2.2.

### From the rest of Tau Ceti

- `TauCeti.zHat` and `TauCeti.zpowHat` (`zpowHat_eq_padicPow_component` on pro-`p` groups).
- `TauCeti.IsProP.module`, `IsProP.continuousSMul_module` and `IsProP.map_padicPow`
  (`TauCeti/Topology/Algebra/Group/Profinite/ProP/PadicPow.lean`): the `ℤ_p`-module structure of
  an abelian pro-`p` group, its continuity and its naturality.
- `TauCeti.continuous_transfer` (`TauCeti/Topology/Algebra/Group/Transfer.lean`): Mathlib's
  `MonoidHom.transfer` from an open finite-index subgroup preserves continuity; `transfer_transfer`
  and `transfer_apply_of_mulEquiv` (`TauCeti/GroupTheory/Transfer/Basic.lean`).
- The pro-`p` transfer `abelianizationProPTransfer`, `continuous_abelianizationProPTransfer` and
  `abelianizationProPTransfer_eq_one_of_mk_eq_one`
  (`TauCeti/RepresentationTheory/Homological/ContCohomology/CohomologicalDimension/ClassModule/Transfer/Basic.lean`),
  the model for 0.2.
- `IsProPSylow` and `IsProPSylow.eq_of_normal` (`TauCeti/Topology/Algebra/Group/Profinite/Sylow/`).
- `TauCeti.absoluteGaloisGroupExtend`, `TauCeti.galoisSubgroup` and the structure adapters that
  make a finite subextension a local field.

### From Mathlib

`MonoidHom.transfer`, `TopologicalAbelianization`, `PadicAlgCl`, `PadicComplex`, `IsAlgClosed.lift`,
`IntermediateField.fixedField`, `IntermediateField.fixingSubgroupEquiv`, the infinite Galois
correspondence, `AdicCompletion`, `cyclotomicCharacter`, `NormedSpace.log`.

## References

- S. Mochizuki, *A version of the Grothendieck conjecture for p-adic local fields*, Internat. J.
  Math. **8** (1997), 499–506 — Props. 1.1–1.2, Cor. 1.3, Props. 2.1–2.2, Def. 2.3, Cor. 3.1,
  Def. 3.2, Cor. 3.3, Lem. 4.1, Thm. 4.2. Prop. 1.1 there recovers the cyclotomic character by
  local duality instead of Layer 2's Tate modules.
- S.-H. Hyeon, *The m-step solvable anabelian geometry of mixed-characteristic local fields*,
  J. London Math. Soc. (2) **112** (2025), e70402 — Props. 3.1–3.2, Lem. 4.1, Props. 4.2–4.3,
  Lem. 5.1, Def. 5.2, Prop. 5.3, Ex. 5.4, Prop. 5.5, Cor. 5.6, Lem. 6.1, Thms. 1.4–1.5.
- S. Mochizuki, *Topics in absolute anabelian geometry I: generalities*, J. Math. Sci. Univ. Tokyo
  **19** (2012), 139–242 — §3: Def. 3.1, Props. 3.2–3.3, Thm. 3.5 (criteria for geometricity),
  Cor. 3.7.
- Y. Hoshi, *A note on the geometricity of open homomorphisms between the absolute Galois groups of
  p-adic local fields*, Kodai Math. J. **36** (2013), 284–298 — Def. 1.2, Lem. 1.4, Thm. 3.3,
  Rem. 3.3.1.
- Y. Hoshi and Y. Nishio, *On the outer automorphism groups of the absolute Galois groups of
  mixed-characteristic local fields*, Res. Number Theory **8** (2022), Paper 56 — Lem. 2.4.
- J. Neukirch, A. Schmidt and K. Wingberg, *Errata for Cohomology of Number Fields* (maintained
  by A. Schmidt), https://www.mathi.uni-heidelberg.de/~schmidt/papers/errata-nsw2e.pdf — entry
  "p. 422–423 (noticed by S. Ishii)": the homomorphism `ψ` of p. 422 does not induce the claimed
  automorphisms, and Ishii showed that it cannot.
- S. Ishii, *Note on the last portion of Chapter 7 of Neukirch–Schmidt–Wingberg* (2026),
  https://sishii1214.github.io/notes/NSW7-5.pdf — the construction of NSW VII §5, pp. 422–423, for
  `G_{ℚ_p}` is mistaken.
- Y. Hoshi, *Introduction to mono-anabelian geometry*, Publ. Math. Besançon Algèbre Théorie
  Nr. (2021), 5–44 — §3: Lem. 3.4, Def. 3.5, Prop. 3.6, Def. 3.8, Prop. 3.9, Def. 3.10,
  Prop. 3.11.
- J. Neukirch, A. Schmidt and K. Wingberg, *Cohomology of number fields*, 2nd ed., Grundlehren
  **323**, Springer, 2008 — VII §5 ((7.5.14), the Jannsen–Wingberg presentation, and
  pp. 422–423), XII §2, (12.2.7) and its footnote (continuity of automorphisms).
- J.-P. Serre, *Local Fields*, GTM 67 — VII §8 (transfer), XI §3 (functoriality of reciprocity),
  XV §2 (the unit filtration).
- J.-P. Serre, *Abelian ℓ-adic representations and elliptic curves*, III, Appendix, §5 — locally
  algebraic abelian representations.
- J. Tate, *p-divisible groups*, Proc. Conf. Local Fields (Driebergen 1966), 1967 — §3.3.
- J. Neukirch, *Algebraic Number Theory*, II §5 (the logarithm).
- H. Yamagata, *A counterexample for the local analogy of a theorem by Iwasawa and Uchida*, Proc.
  Japan Acad. **52** (1976), 276–278.
- M. Jarden and J. Ritter, *On the characterization of local fields by their absolute Galois
  groups*, J. Number Theory **11** (1979), 1–13.
