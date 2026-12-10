# Roadmap: Breuil–Kisin modules of semistable lattices, their Galois refinements and their recognition

**Summary.** Fix a complete discretely valued field `K` of characteristic `0` with perfect residue
field `k` of characteristic `p`, a uniformiser `π` with Eisenstein polynomial `E(u)`, the ring
`𝔖 = W(k)⟦u⟧` with Frobenius `u ↦ u^p`, and a compatible system `π♭` of `p`-power roots of `π`, which
embeds `𝔖` into Fontaine's ring `A_inf` by `u ↦ [π♭]`. A Breuil–Kisin module is a finite free
`𝔖`-module whose Frobenius becomes an isomorphism after inverting `E(u)`. Every prime `p` is allowed,
the residue field need not be finite, and every Hodge–Tate weight occurs. The roadmap attaches a
Breuil–Kisin module to every lattice in a semistable representation and builds the Galois structures
that recover the lattice from it. Its headline theorems are these.

- If `V` is a semistable representation of `G_K` with Hodge–Tate weights in `[−a, b]` and `T ⊂ V` is a
  lattice stable under `G_{K_∞}`, `K_∞ = K(π^{1/p^∞})`, there is a Breuil–Kisin module `𝔐(T)`, unique
  up to unique isomorphism, whose étale realisation is `T`; its Frobenius has zeros of order at most
  `a` and poles of order at most `b` along `E(u)`, and both bounds are attained when `−a` and `b` are
  Hodge–Tate weights of `V`.
- A free `𝔖`-submodule of `W(C♭) ⊗ T` of rank `rk T`, fixed pointwise by `G_{K_∞}`, carried by
  Frobenius into its localisation at `E(u)` and spanning the same `A_inf`-module as `𝔐(T)` is
  `𝔐(T)`. If `T` is `G_K`-stable and `V` crystalline, the `A_inf`-span of the Frobenius-twisted copy
  of `𝔐(T)` consists of the vectors of `T ⊗ A_inf[1/μ]` all of whose Frobenius translates lie in
  `D_dR(V) ⊗ B⁺_dR`.
- (Liu; Du–Liu) `G_K`-stable lattices in semistable representations are equivalent to
  `(φ, Ĝ)`-modules: Breuil–Kisin modules `𝔐` with a semilinear action of `Gal(K_∞(μ_{p^∞})/K)` on
  `A^{(2)}_st ⊗ 𝔐` commuting with Frobenius, fixing `𝔐` under `Gal(K_∞(μ_{p^∞})/K_∞)` and trivial
  modulo the augmentation ideal, where `A^{(2)}_st` is the self-product of the Breuil–Kisin log prism.
  The lattice is crystalline exactly when a fixed `τ` with `τ(π^{1/pⁿ}) = ζ_{pⁿ}π^{1/pⁿ}` for all `n`
  moves `𝔐` inside `A^{(2)} ⊗ 𝔐`, where `A^{(2)}` is the self-coproduct of the Breuil–Kisin prism.
- (Du–Liu) The same lattices are equivalent to prismatic F-crystals on the absolute logarithmic
  prismatic site of `(Spf 𝒪_K, 𝒪_K ∖ {0})`. (Liu) The Breuil–Kisin modules of a semistable lattice
  for two choices of `(π, π♭)` become isomorphic, compatibly with Frobenius and `G_K`, over an explicit
  subring of `A_inf`.

Four neighbours place it. FiniteFlatGroupsAndIntegralPadicHodgeTheory supplies Kisin's rings, modules
of finite `E`-height, Fontaine's étale equivalence, Breuil's ring `S` and the crystalline functor of
Bhatt–Morrow–Scholze, which this roadmap extends to semistable lattices. PrismaticCohomologyPartIII
supplies F-crystals over a prism, the Breuil–Kisin prism with its Čech nerve, the full faithfulness
of the étale realisation and the crystalline prismatic equivalence, which the logarithmic theory here
generalises. PrismaticCohomologyPartIV supplies log prisms and the absolute log prismatic site.
AInfCohomology supplies Breuil–Kisin–Fargues modules and Fargues' classification, used in the
recognition over `A_inf`.

## How to read the build

- Layer 1 builds the Breuil–Kisin module `𝔐(T)` of a semistable lattice in every weight, embeds it in
  `W(C♭) ⊗ T` in the two normalisations of the literature, and fixes the dictionary between them.
- Layer 2 proves the two recognition criteria, over `𝔖` and, for crystalline lattices, over `A_inf`.
- Layer 3 brings in Breuil's filtered `(φ, N)`-modules over `S` and proves the monodromy formula for the
  `G_K`-action on `A_cris ⊗ 𝔐`, on which Layers 5 and 6 rest.
- Layer 4 constructs the prismatic and logarithmic self-products `A^{(2)}`, `A^{(2)}_st` of the
  Breuil–Kisin prism, Liu's ring `R̂`, the strict logarithmic prismatic site of `𝒪_K`, and descent of
  étale `φ`-modules over these rings.
- Layer 5 proves the classification of semistable lattices by `(φ, Ĝ)`-modules and its crystalline
  criterion; Layer 6 the independence of the uniformiser; Layer 7 the classification by logarithmic
  prismatic F-crystals.

## Conventions

- **The base.** `K`, `k`, `W = W(k)`, `K₀ = W[1/p]`, `e = [K : K₀]`, `π`, `E(u)` (monic, Eisenstein,
  `E(π) = 0`), `𝔖`, `φ`, `𝒪_ℰ`, `𝔖^ur`, `𝒪`, `λ = ∏_{n≥0} φⁿ(E(u)/E(0))` and Breuil's ring `S` are
  those of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1. `π_n` are compatible `pⁿ`-th roots
  of `π`, `π♭ = (π_n)_n ∈ 𝒪_C♭`, `K_∞ = ⋃_n K(π_n)`, `G_∞ = Gal(K̄/K_∞)`. `C` is the completion of
  `K̄`, `A_inf = W(𝒪_C♭)`, `ε = (1, ζ_p, ζ_{p²}, …) ∈ 𝒪_C♭`, `μ = [ε] − 1`, `ξ = μ/φ^{−1}(μ)`, which
  generates `ker θ`, and `ξ̃ = φ(ξ)`, which generates `ker θ̃` for `θ̃ = θ ∘ φ^{−1}`; `t = log[ε]`.
  `B⁺_dR` is the completion of `A_inf[1/p]` at `ker θ` (Mathlib's `BDeRhamPlus`); `A_cris`, `B⁺_cris`,
  `B_st` are those of PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.5.
- **The Galois tower.** `L = K_∞(μ_{p^∞})`, `Ĝ = Gal(L/K)`, `H_K = Gal(L/K_∞)`. Fix `τ ∈ Ĝ` such that
  `τ` and `H_K` topologically generate `Ĝ` and `τ(π_n) = ζ_{pⁿ}π_n` for a compatible system of primitive
  `pⁿ`-th roots of unity `ζ_{pⁿ}`, and take `ε` to be that system. For `p > 2`,
  `K_∞ ∩ K(μ_{p^∞}) = K`, and `τ` is taken to be the topological generator of
  `Gal(L/K(μ_{p^∞})) ≅ ℤ_p` with `τ(π♭) = επ♭`; for `p = 2` a `τ` with the two conditions exists after
  this choice of `ε`, although it need not lie in `Gal(L/K(μ_{2^∞}))` (Liu 2010, §4.1; Du–Liu, §3.2).
  `χ = χ_cyc : G_K → ℤ_p^×` is the cyclotomic character, `g(ε) = ε^{χ(g)}`, so that
  `g(μ) = [ε]^{χ(g)} − 1` and `g(t) = χ(g)t`. For `g ∈ G_K` put `ε(g) = g(π♭)/π♭ ∈ 𝒪_C♭`, a compatible
  system of `p`-power roots of unity, so that `g([π♭]) = [ε(g)][π♭]` in `A_inf`, and write
  `ε(g) = ε^{c(g)}`, `log[ε(g)] = c(g)·t` with `c(g) ∈ ℤ_p`; the Kummer cocycle `c` satisfies
  `c(gh) = c(g) + χ(g)c(h)` and vanishes exactly on `G_∞`.
- **Two embeddings.** `ι₀ : 𝔖 → A_inf` is `u ↦ [π♭]`, the coefficient inclusion on `W`, and
  `θ(ι₀(E)) = 0`. `ι₁ = φ ∘ ι₀` is `u ↦ [π♭]^p`, Frobenius on `W`; it is the map of prisms
  `(𝔖, (E)) → (A_inf, ker θ̃)` and `θ̃(ι₁(E)) = 0`. These are the maps `ι₀, ι₁` of
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16. Unless a statement says otherwise,
  `𝔖`, `𝒪_ℰ` and `𝔖^ur` are embedded in `W(C♭)` by `ι₀`, as in Kisin's theory. Kisin's and Liu's
  `W(R) ⊗_{φ,𝔖} 𝔐` is `A_inf ⊗_{𝔖,ι₁} 𝔐`; Gao's and Du–Liu's `W(R) ⊗_𝔖 𝔐` is `A_inf ⊗_{𝔖,ι₀} 𝔐`.
- **Breuil–Kisin modules** are the objects of `Vect^φ(𝔖)` of PrismaticCohomologyPartIII §7.4 with
  finite free underlying module: a finite free `𝔖`-module `𝔐` with an isomorphism
  `φ_𝔐 : (𝔖 ⊗_{φ,𝔖} 𝔐)[1/E] ≅ 𝔐[1/E]`. Write `φ(𝔐)` for the `𝔖`-span of the image of `𝔖 ⊗_{φ,𝔖} 𝔐`.
  `𝔐` has **zero order** `≤ a` and **pole order** `≤ b` when `E^a 𝔐 ⊆ φ(𝔐)` and `E^b φ(𝔐) ⊆ 𝔐`. It
  is **effective** when `φ(𝔐) ⊆ 𝔐`; effective modules with zero order `≤ h` are the Kisin modules of
  `E`-height `≤ h` of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2.
- **Covariance.** The étale realisation of a Breuil–Kisin module is the covariant
  `T(𝔐) = (W(C♭) ⊗_{𝔖,ι₀} 𝔐)^{φ=1}`, a finite free `ℤ_p`-module of rank `rk 𝔐` with continuous
  `G_∞`-action and `W(C♭) ⊗_{ℤ_p} T(𝔐) ≅ W(C♭) ⊗_{𝔖,ι₀} 𝔐`. Replacing `ι₀` by `ι₁` gives the same
  `T(𝔐)`, because `φ` is bijective on `W(C♭)`. Kisin's contravariant `V_𝔖(𝔐) = Hom_{𝔖,φ}(𝔐, 𝔖^ur)`
  of an effective module is `T(𝔐)^∨` (PrismaticCohomologyPartIII §7.25 (2)). Every functor of this
  roadmap is covariant; Kisin, Liu and Du–Liu state theirs contravariantly, and each target says how
  its statement translates.
- **Hodge–Tate weights** are normalised by `HT(χ_cyc) = +1`, as in
  FiniteFlatGroupsAndIntegralPadicHodgeTheory (*Conventions*). Gao uses `HT(χ_cyc) = −1` with
  covariant functors. With `HT(χ_cyc) = +1` and covariant modules, a lattice with weights
  in `[−a, b]` has a Breuil–Kisin module with zero order `≤ a` and pole order `≤ b`, and the module is
  effective exactly when all weights are `≤ 0`.
- **The Breuil–Kisin twist.** `𝔖{1}` is the rank-one Breuil–Kisin module of
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15, the limit of the conormal lines of
  `𝔖 → 𝔖/E·φ(E)⋯φ^{r−1}(E)`, and `𝔖{n} = 𝔖{1}^{⊗n}`. Its Frobenius has a simple pole along `E`: in a
  basis `e`, `φ(e) = c_E·E^{−1}e` with `c_E ∈ 𝔖^×`. The witness: `𝔖{1}` realises `ℤ_p(1)` and
  `𝔖{1} ⊗_{𝔖,ι₁} A_inf = μ^{−1}(A_inf ⊗ ℤ_p(1))` (§R07.4.16, *Checks*), on which Frobenius sends the
  basis `μ^{−1} ⊗ ε` to `φ(μ)^{−1} ⊗ ε = ξ̃^{−1}·(μ^{−1} ⊗ ε)`, because `φ(μ) = ξ̃μ`; and `ι₁(E)` is a
  unit multiple of `ξ̃`. Hence `𝔖{−1}` is effective with zero order exactly `1`, and `𝔖{1}` has pole
  order exactly `1`.
- **Monodromy.** On `S` the monodromy is Breuil's `N(u) = −u`, and on `Â_st` it is `N(X) = 1 + X`
  (3.1). On `B_st` Layer 3 uses the same normalisation, `N(log[π♭]) = 1`; it is `−e` times the
  absolute monodromy of PadicHodgeTheory §0.5, which has `N(log[π♭]) = −1/e` (PadicHodgeTheory §0.6
  records `N = −N_π/e`). `D_st(V) = (V ⊗ B_st)^{G_K}` carries the monodromy induced by this
  normalisation.
- **The filtration of `D_st`.** The filtration of `K ⊗_{K₀} B_st`, and so of
  `D_K = K ⊗_{K₀} D_st(V)` and of `B⁺_st` in the comparisons of Layer 3, is pulled back along the
  embedding `K ⊗_{K₀} B_st → B_dR` of PadicPeriodRings §§5.4–5.5 for the branch of the logarithm with
  `log π = 0`: it sends `log[π♭]` to `log([π♭]/π)`, an element of `Fil¹B⁺_dR`, and it depends on `π`.
  This is the branch of Kisin's and Breuil's theory (Kisin 2006, (1.1.1) and the proof of
  Proposition 2.1.5), and the one for which 3.1 and 3.2 (b) hold. The branch `log_K(p) = 0` of
  PadicHodgeTheory §0.5 sends `log[π♭]` to `log([π♭]/π) + log_K(π)`; on `D_K` it is the first
  composed with `exp(log_K(π)N)`, so its filtration is `exp(−log_K(π)N)` applied to the one used
  here. The two agree when `N = 0` or `log_K(π) = 0` (for instance `π = p`); the last Check of 3.2
  separates them.
- **Lattices.** A lattice is a finite free `ℤ_p`-module with a continuous action of the group named;
  "semistable lattice" means a `G_K`-stable lattice `T` with `T[1/p]` semistable, and "crystalline
  lattice" one with `T[1/p]` crystalline. For a finite extension `F/ℚ_p` with ring of
  integers `𝒪_F`, an `𝒪_F`-lattice is a `ℤ_p`-lattice with a commuting `𝒪_F`-action; every functor here
  is `ℤ_p`-linear and carries that action.

| Object | `ℤ_p` | `ℤ_p(1)` | `ℤ_p(−1)` |
|---|---|---|---|
| Hodge–Tate weight | `0` | `1` | `−1` |
| `φ` on the Breuil–Kisin module, basis `e` | `e` | `c_E E^{−1} e` | `c_E^{−1} E e` |
| zero order, pole order | `0, 0` | `0, 1` | `1, 0` |
| `A_inf ⊗_{ι₀} 𝔐` inside `W(C♭) ⊗ T` | `A_inf ⊗ T` | `φ^{−1}(μ)^{−1}(A_inf ⊗ T)` | `φ^{−1}(μ)(A_inf ⊗ T)` |
| `A_inf ⊗_{ι₁} 𝔐` inside `W(C♭) ⊗ T` | `A_inf ⊗ T` | `μ^{−1}(A_inf ⊗ T)` | `μ(A_inf ⊗ T)` |
| Gao's weight | `0` | `−1` | `1` |

## Layer 1: Breuil–Kisin modules of semistable lattices

The layer attaches a Breuil–Kisin module to every lattice of finite `E`-height and shows that
lattices in semistable representations have finite `E`-height in every weight, with exact pole and
zero orders. It then embeds the module in the period modules and fixes the dictionary with the
normalisations of the literature.

### 1.1 Lattices of finite `E`-height and their Breuil–Kisin modules

The étale realisation `T(𝔐) = (W(C♭) ⊗_{𝔖,ι₀} 𝔐)^{φ=1}` of *Conventions* is Fontaine's functor applied
to the étale `φ`-module `𝒪_ℰ ⊗_𝔖 𝔐` (PrismaticCohomologyPartIII §7.25 (1);
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.5), and PrismaticCohomologyPartIII §7.23 (2)–(3),
with §7.25 (2) for modules with poles, makes `𝔐 ↦ T(𝔐)` a fully faithful functor from Breuil–Kisin
modules to `G_∞`-lattices (Bhatt–Scholze, Theorem 7.2; on effective modules Kisin 2006,
Proposition 2.1.12, which is FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.11).

Define: a `G_∞`-lattice `T` **has finite `E`-height** when `T ≅ T(𝔐)` for some Breuil–Kisin module
`𝔐`. By that full faithfulness such an `𝔐`, written `𝔐(T)`, is unique up to unique isomorphism, and
`T ↦ 𝔐(T)` is a functor on lattices of finite `E`-height, quasi-inverse to `T` on its essential image.
The notion allows poles: `T` has it exactly when some twist `T(−n)`, `n ≥ 0`, is `T(𝔑)` for an
effective `𝔑`, which is finite `E`-height in the sense of Gao 2023, Definition 1.1.15; in the
contravariant sense of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.12 it says that
`T(−n)^∨ = V_𝔖(𝔑)` has finite `E`-height. So `ℤ_p(1) = T(𝔖{1})` has finite `E`-height here but not in
Gao's effective sense, while in the sense of §R07.4.12 it is `ℤ_p(1) = V_𝔖(𝔖{−1})` that has
`E`-height `1`. Prove the following. *Needs:* PrismaticCohomologyPartIII §§7.4, 7.23, 7.25;
FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.5, R07.4.15, R07.4.16.

- `T(𝔐 ⊗ 𝔐′) ≅ T(𝔐) ⊗ T(𝔐′)` and `T(𝔐^∨) ≅ T(𝔐)^∨`, with the inverse transpose Frobenius on `𝔐^∨`;
  `T(𝔖{n}) ≅ ℤ_p(n)` for every `n ∈ ℤ` (for `n = 1` this is the value of the crystalline functor of
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 at `ℤ_p(1)`). Hence lattices of finite
  `E`-height are closed under `⊗`, duals and Tate twists, and `𝔐(T(n)) = 𝔐(T) ⊗ 𝔖{n}`.
- `T` carries short exact sequences of Breuil–Kisin modules to short exact sequences of lattices, and
  `T ↦ 𝔐(T)` carries injective maps to injective maps. It is not exact: on crystalline lattices it is
  the functor of §R07.4.16 (1.2 (a)), which is not exact.
- The rank of `𝔐(T)` is the rank of `T`.

**Checks.**

- `𝔐(ℤ_p) = (𝔖, φ)` and `𝔐(ℤ_p(n)) = 𝔖{n}`.
- An unramified character of `G_K` has `𝔐 = 𝔖e` with `φ(e) = a e` for a unit `a ∈ W^×`, and every such
  rank-one module realises an unramified character (Lang's theorem, as in §R07.4.5, *Checks*); its
  zero and pole orders are `0`.
- The `𝔖`-submodule `u𝔖 ⊂ 𝒪_ℰ` is `φ`-stable and spans the étale module of `ℤ_p`, but its Frobenius
  has cokernel `u𝔖/u^p𝔖`, which no power of `E` kills (`E(0) ≠ 0`); it is not a Breuil–Kisin module, so
  the uniqueness does not extend to `φ`-stable lattices without the condition on `E`.

### 1.2 Semistable lattices have finite `E`-height in every weight

Let `V` be a semistable representation of `G_K` with Hodge–Tate weights in `[−a, b]`, `a, b ≥ 0`, and
`T ⊂ V` a `G_∞`-stable lattice. Prove that `T` has finite `E`-height, that `𝔐(T)` has zero order
`≤ a` and pole order `≤ b`, and that the least such `a` and `b` are `max(0, −w_min)` and
`max(0, w_max)` for the least and largest weights `w_min`, `w_max` of `V` when `V ≠ 0` (and `0, 0`
for `V = 0`) (Kisin 2006,
Proposition 2.1.5, Lemma 2.1.15 and Lemma 1.2.2; Liu 2010, Theorem 2.1.1; Gao 2023, §7.1). Prove
moreover:

- (a) for crystalline `V` and `T` stable under `G_K`, `𝔐(T)` is the module of the functor of
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16;
- (b) for weights in `[−h, 0]`, `𝔐(T)` is effective of `E`-height `≤ h` and is Kisin's lattice of
  finite `E`-height attached to `T^∨`: `V_𝔖(𝔐(T)) = T^∨`. This is §R07.4.13 (b), stated there
  contravariantly for `T^∨`, read through `V_𝔖(𝔐) = T(𝔐)^∨` (PrismaticCohomologyPartIII §7.25 (2));
  it is the case `b = 0` of the statement above, and the proof route starts from it.

*Proof route.* `T(−b)^∨ = T^∨(b)` is a `G_∞`-stable lattice in a semistable representation with
weights in `[0, a + b]`; by §R07.4.13 (b) and §R07.4.12 (2) it is `V_𝔖(𝔑)` for a Kisin module `𝔑` of
`E`-height `≤ a + b`, so `T(−b) = T(𝔑)` and `𝔐(T) = 𝔑 ⊗ 𝔖{b}`. Twisting by `𝔖{b}` multiplies the
Frobenius by `(c_E E^{−1})^b`, which gives the two bounds. Optimality: by Kisin's cokernel formula
(§R07.4.6 (1)) the cokernel of `1 ⊗ φ` on `𝔑 ⊗_𝔖 𝒪` is `⊕_i (𝒪/E^i)^{h_i}` with `h_i` the multiplicity of
`i` as a filtration jump of `D*_st(V(−b)^∨)`, so `E^{a+b−1}` does not kill it when some weight equals
`−a`; the dual statement gives optimality of `b`. (a) is PrismaticCohomologyPartIII §7.25 (3) with
uniqueness of 1.1. *Needs:* 1.1; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.6, R07.4.12,
R07.4.13, R07.4.15, R07.4.16; gap:bk-twist-frobenius-pole; PrismaticCohomologyPartIII §7.25.

**Checks.**

- `ℤ_p(1) ⊕ ℤ_p(−1)` has weights `{1, −1}`: its module `𝔖{1} ⊕ 𝔖{−1}` has zero order and pole
  order both exactly `1`, so neither bound can be lowered.
- Rank zero: the zero lattice has the zero module, of zero and pole order `0`.
- `T_p` of a Tate curve over `K` has weights `{0, 1}` and is semistable and not crystalline; its
  module has pole order `1`, zero order `0`, as for the crystalline `ℤ_p ⊕ ℤ_p(1)`: the orders do not
  detect crystallinity.
- Restriction to `G_∞` is not full on semistable lattices. The Kummer extension
  `0 → ℤ_p(1) → T_π → ℤ_p → 0` of the class of `π` is semistable and not split over `G_K`, but splits
  over `G_∞` because `π` has compatible `p`-power roots in `K_∞`. So
  `𝔐(T_π) ≅ 𝔖{1} ⊕ 𝔖 = 𝔐(ℤ_p(1) ⊕ ℤ_p)`, while `T_π ≇ ℤ_p(1) ⊕ ℤ_p` as `G_K`-lattices. This is why
  Layers 5 and 7 add Galois structure.

### 1.3 The embedded modules and the period comparisons

Define `𝔐₀(T) ⊂ W(C♭) ⊗ T` as the image of `1 ⊗ 𝔐(T)` under the comparison
`W(C♭) ⊗_{𝔖,ι₀} 𝔐(T) ≅ W(C♭) ⊗ T`, and `𝔐₁(T) = (φ ⊗ 1)(𝔐₀(T))`, the image of `1 ⊗ 𝔐(T)` under the
`ι₁`-comparison. Write `M₀(T)` and `M₁(T)` for their `A_inf`-spans. Prove for `T` as in 1.2, with
weights in `[−a, b]`:

- (a) `𝔐₀(T)` is a free `ι₀(𝔖)`-submodule of rank `rk T`, fixed pointwise by `G_∞`, with
  `(φ ⊗ 1)(𝔐₀(T)) ⊆ ι₀(E)^{−b} ι₀(𝔖)·𝔐₀(T)`; `A_inf ⊗_{𝔖,ι₀} 𝔐(T) → M₀(T)` is an isomorphism;
- (b) `M₀(T)[1/φ^{−1}(μ)] = (A_inf ⊗ T)[1/φ^{−1}(μ)]` and `M₁(T)[1/μ] = (A_inf ⊗ T)[1/μ]`;
- (c) if the weights lie in `[−h, 0]`, then `φ^{−1}(μ)^h (A_inf ⊗ T) ⊆ M₀(T) ⊆ A_inf ⊗ T`, and
  `𝔐₀(T) ⊆ 𝔖^ur ⊗ T`.

(Bhatt–Morrow–Scholze, Lemma 4.26 and Remark 4.5 (i); Liu 2010, Lemma 3.1.2 and Proposition 3.1.3, in
contravariant form; Kisin 2006, Lemma 2.1.10.)

*Proof route.* `M₁(T)` is a finite free Breuil–Kisin–Fargues module (Bhatt–Morrow–Scholze,
Proposition 4.32; flatness of `ι₁` is AInfCohomology §AI.7.1) with étale realisation `T`, so (b) for
`M₁` is the étale realisation statement of AInfCohomology §AI.2.2 (Bhatt–Morrow–Scholze, Lemma 4.26);
apply `φ^{−1}` for `M₀`. For (c), the inclusion `M₀(T) ⊆ A_inf ⊗ T` for effective modules is the dual
of the first step of the proof of that lemma (which gives `A_inf ⊗ T ⊆ M` when the inverse Frobenius
preserves `M`), applied to `M₁(T)^∨` and transported by `φ^{−1}`. Applied to the effective module
`𝔐(T^∨(−h)) = 𝔐(T)^∨ ⊗ 𝔖{−h}` and dualised, this inclusion gives `φ^{−1}(μ)^h(A_inf ⊗ T) ⊆ M₀(T)`,
because `M₀(ℤ_p(−1)) = φ^{−1}(μ)(A_inf ⊗ ℤ_p(−1))` (*Conventions*). `𝔐₀(T) ⊆ 𝔖^ur ⊗ T` is Kisin's
Lemma 2.1.10 (§R07.4.11) through 1.2 (b). *Needs:* 1.1, 1.2; AInfCohomology §§AI.2.2, AI.7.1; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.11,
R07.4.16.

**Checks.**

- `T = ℤ_p(−1)`, `h = 1`: `M₀(T) = φ^{−1}(μ)(A_inf ⊗ T)`, so the left inclusion of (c) is an equality
  and the right one is strict, because `φ^{−1}(μ)` is not a unit of `A_inf` (`θ(φ^{−1}(μ)) = ζ_p − 1`);
  for `T = ℤ_p` and `h = 0` both are equalities.
- `T = ℤ_p(1)`: `M₀(T) = φ^{−1}(μ)^{−1}(A_inf ⊗ T)` and `M₁(T) = μ^{−1}(A_inf ⊗ T)`. These differ by
  `ξ = μ/φ^{−1}(μ)`, a non-unit, so `𝔐₀(T) ≠ 𝔐₁(T)`: the two normalisations embed the same
  `𝔖`-module differently.
- `M₀(ℤ_p(1))` is not contained in `A_inf ⊗ T`: (c) needs the weights `≤ 0`.

### 1.4 The dictionary with other normalisations

Prove the following identifications for a semistable lattice `T` (Gao 2023, §1.4.6, Definition 1.1.5,
Remark 1.1.6 and Definition 1.1.15; Bhatt–Morrow–Scholze, Theorem 4.4; PrismaticCohomologyPartIII
§7.25):

- Gao's Breuil–Kisin module of `T`, with its non-`φ`-twisted Breuil–Kisin–Fargues module
  `W(R) ⊗_𝔖 𝔐`, is `𝔐(T)` with `M₀(T)`; Gao's "non-negative weights" and "non-negative `E`-height" are
  weights `≤ 0` and effectivity here.
- The module of Bhatt–Morrow–Scholze's Theorem 4.4, embedded by its `W(C♭)`-identification, is
  `𝔐₁(T)` for crystalline `T`, and its Breuil–Kisin–Fargues module is `M₁(T)`.
- For crystalline `T`, the value at the Breuil–Kisin prism of the prismatic F-crystal of `T`
  (PrismaticCohomologyPartIII §7.21) is `𝔐(T)`, and its value at `A_inf` is `M₁(T)`.

*Needs:* 1.2, 1.3; PrismaticCohomologyPartIII §§7.12, 7.21, 7.25.

**Checks.**

- `ℤ_p(−1)` has weight `−1` here and weight `+1` for Gao; its module `𝔖{−1}` is effective with zero
  order exactly `1`, which is Gao's statement that the Breuil–Kisin module of `χ_cyc^{−1}` has
  `E`-height `1`; dually `𝔖{1}`, the module of `ℤ_p(1)`, is not effective.

### Examples

- The cyclotomic and Tate-curve lattices of 1.2, *Checks*, and the Kummer lattice `T_π`.
- `T_p(G)^∨` for a `p`-divisible group `G` over `𝒪_K`: weights in `[−1, 0]`, effective of height
  `≤ 1`; it is Kisin's module of `G` (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16, last
  paragraph, and §R07.4.21).

### Dependencies

FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1–R07.4.16 (with gap:bk-twist-frobenius-pole);
PrismaticCohomologyPartIII §§7.4, 7.12, 7.21, 7.23, 7.25; AInfCohomology §§AI.2.2, AI.7.1.

## Layer 2: Recognising the Breuil–Kisin module

Two criteria identify a given submodule of `W(C♭) ⊗ T` with the Breuil–Kisin module: one over `𝔖`,
for every lattice of finite `E`-height, and one over `A_inf`, by de Rham lattices, for crystalline
lattices.

### 2.1 Recognition over `𝔖`

Let `T` be a `G_∞`-lattice of finite `E`-height and rank `d`, `ι ∈ {ι₀, ι₁}`, and `𝔐_ι(T)` the
corresponding embedded module (`𝔐₀(T)` or `𝔐₁(T)`). Let `N ⊂ W(C♭) ⊗ T` be an `ι(𝔖)`-submodule such
that (i) every element of `N` is fixed by `G_∞`, (ii) `(φ ⊗ 1)(N) ⊆ ι(𝔖)[1/ι(E)]·N`, and (iii) `N` is
free of rank `d` over `ι(𝔖)`. Prove:

- (a) if `A_inf·N = A_inf·𝔐_ι(T)`, then `N = 𝔐_ι(T)`;
- (b) if `W(C♭)·N = W(C♭) ⊗ T` and `ι(E)^m N ⊆ ι(𝔖)·(φ ⊗ 1)(N)` for some `m`, then `N = 𝔐_ι(T)`.

(The uniqueness argument of Bhatt–Morrow–Scholze, proof of Theorem 4.4; Kisin 2006,
Proposition 2.1.12 and Lemma 2.1.15; Bhatt–Scholze, Theorem 7.2.)

*Proof route.* By (iii) and the spanning hypothesis (in (a) it follows from
`A_inf·N = A_inf·𝔐_ι(T)`), `W(C♭) ⊗_{ι(𝔖)} N → W(C♭) ⊗ T` is an isomorphism of free `W(C♭)`-modules of
rank `d`, so `𝒪_ℰ ⊗ N` is an étale `φ`-module (faithful flatness of the local map `𝒪_ℰ → W(C♭)`) whose
realisation is `T` as a `G_∞`-lattice by (i). By Fontaine's equivalence it is the étale module of
`T`, embedded as `𝒪_ℰ ⊗ 𝔐_ι(T)`. For (b), `N` is then a Breuil–Kisin module with realisation `T`, and
full faithfulness (1.1) gives `N = 𝔐_ι(T)` inside `𝒪_ℰ ⊗ 𝔐_ι(T)`. For (a),
`N ⊆ (𝒪_ℰ ⊗ 𝔐_ι(T)) ∩ (A_inf ⊗ 𝔐_ι(T)) = 𝔐_ι(T)`, using `𝒪_ℰ ∩ A_inf = 𝔖` inside `W(C♭)`: reduce
modulo `p`, where `k((u)) ∩ 𝒪_C♭ = k⟦u⟧` because `π♭` has positive valuation, and lift using that
`W(C♭)/A_inf` has no `p`-torsion. The matrix of `N ⊆ 𝔐_ι(T)` becomes invertible over `A_inf`, so its determinant is a unit
of `𝔖`, because `ι` is a local homomorphism. *Needs:* 1.1, 1.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory
§§R07.4.1, R07.4.5; PrismaticCohomologyPartIII §7.23.

**Checks.**

- For `T ≠ 0`, `N = u^k 𝔐_ι(T)`, `k ≥ 1`, satisfies (i)–(iii) and spans `W(C♭) ⊗ T`, but not the
  hypothesis of (a), since `A_inf·N = ι(u)^k A_inf·𝔐_ι(T)`, and not that of (b): if `𝔐 = 𝔐_ι(T)` has
  pole order `≤ b`, then `ι(E)^m N ⊆ ι(𝔖)·(φ ⊗ 1)(N)` would give `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐`, impossible
  because `E(0) ≠ 0`. Frobenius-stability up to `E` does not recognise the module.
- Hypothesis (iii) is needed. Let `T ≠ 0` and let `v ∈ A_inf` be a `G_∞`-fixed `p`-th root of `ι(u)` (`[π♭]^{1/p}` for
  `ι₀`, `[π♭]` for `ι₁`), so `φ(v) = ι(u)`. Then `N = 𝔐_ι(T) + v·𝔐_ι(T)` satisfies (i), (ii) and
  `A_inf·N = A_inf·𝔐_ι(T)`, but `N` has rank `2d` over `ι(𝔖)`.
- Hypothesis (ii) is needed: for `T = ℤ_p`, `N = ι₀(𝔖)·(1 + [π♭]^{1/p})` satisfies (i), (iii) and (a)'s
  hypothesis (`1 + [π♭]^{1/p}` is a unit of `A_inf`), but `φ(1 + [π♭]^{1/p}) = 1 + [π♭]` is not in
  `ι₀(𝔖)[1/ι₀(E)]·(1 + [π♭]^{1/p})`, and `N ≠ 𝔖`.
- Hypothesis (i) asks for pointwise fixedness; stability under `G_∞` is not enough. Let `k` be finite,
  `a ∈ ℤ_p^×` not a root of unity, and `x ∈ W(k̄)^× ⊂ A_inf` with `φ(x) = ax` (Lang's theorem). For
  `T = ℤ_p` and `ι = ι₀`, `N = ι₀(𝔖)·x` is free of rank one, `(φ ⊗ 1)(N)` spans `N` over `ι₀(𝔖)` and
  `A_inf·N = A_inf`; `G_∞` acts on `x` through `Gal(k̄/k)`, by scalars `a^{fν} ∈ ℤ_p^×` (`|k| = p^f`,
  `ν ∈ Ẑ`), so `N` is `G_∞`-stable. But `N ≠ ι₀(𝔖)`: otherwise `x ∈ ι₀(𝔖) ∩ W(k̄) = W(k)`, whereas
  `φ^f(x) = a^f x ≠ x`.

### 2.2 Recognition over `A_inf` by de Rham lattices

Let `T` be a crystalline lattice, `V = T[1/p]`, and `Ξ = D_dR(V) ⊗_K B⁺_dR ⊂ T ⊗ B_dR`, where
`D_dR(V) = (V ⊗ B_dR)^{G_K}` and `A_inf[1/μ] → B_dR` is the natural map. Prove:

- (a) `M₁(T) = {x ∈ T ⊗ A_inf[1/μ] : (1 ⊗ φ^n)(x) ∈ Ξ for every n ≥ 0}`;
- (b) equivalently, `x ∈ M₁(T)` if and only if `λ((1 ⊗ φ^n)(x)) ∈ B⁺_dR` for every `n ≥ 0` and every
  `G_K`-equivariant `ℤ_p`-linear `λ : T → B_dR`, extended `B_dR`-linearly;
- (c) `M₀(T) = {x ∈ T ⊗ A_inf[1/φ^{−1}(μ)] : (1 ⊗ φ^n)(x) ∈ Ξ for every n ≥ 1}`, and the condition at
  `n = 0` cannot be added.

(Bhatt–Morrow–Scholze, Proposition 4.34, Remark 4.29 and Lemma 3.23; Bhatt–Scholze,
Proposition 5.3.)

*Proof route.* By Proposition 4.34 of Bhatt–Morrow–Scholze, which is PrismaticCohomologyPartIII
§7.14 (2)–(3) after the identification of 1.4, `M₁(T) ⊗_{A_inf} B⁺_dR = Ξ`. Necessity in (a): for
`x ∈ M₁(T)`, `(1 ⊗ φ^n)(x)` lies in `M₁(T)[1/φ(ξ)⋯φ^n(ξ)]`, and each `φ^j(ξ)`, `j ≥ 1`, is a unit of
`B⁺_dR`. Sufficiency is the argument of Remark 4.29: if `x ∈ μ^{−m}M₁(T)` with `m` minimal and positive,
the conditions at `n = 0, 1, 2, …` show inductively that `x ∈ φ^{−r}(μ)^{−1}·μ^{1−m}M₁(T)` for every `r`,
and `⋂_r φ^{−r}(μ)^{−1}A_inf = A_inf` (AInfCohomology §AI.0.2, Lemma 3.23 of the source) contradicts the
minimality. (b): `Ξ` is the `B⁺_dR`-dual of `D_dR(V^∨) ⊗ B⁺_dR`, and `D_dR(V^∨)` is the space of
`G_K`-equivariant maps `V → B_dR`. (c): apply `φ^{−1}` to (a). *Needs:* 1.3, 1.4; AInfCohomology
§§AI.0.2, AI.2.2, AI.2.3; PrismaticCohomologyPartIII §§7.13, 7.14;
PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 6.1, 7.3.

**Checks.**

- `T = ℤ_p(1)`: `Ξ = ξ^{−1}(T ⊗ B⁺_dR)`. The element `μ^{−1} ⊗ ε` satisfies every condition of (a):
  `φ^n(μ) = μ·φ(ξ)⋯φ^n(ξ)` has valuation `1` in `B⁺_dR`. The element `(μ·φ^{−1}(μ))^{−1} ⊗ ε` of
  `T ⊗ A_inf[1/μ]` satisfies the condition at `n = 0` but fails at `n = 1`, where
  `φ(μ)μ` has valuation `2`; it is not in `M₁(T)`.
- `T = ℤ_p`: the set in (a) is `A_inf`, by the intersection lemma of AInfCohomology §AI.0.2.
- `T = ℤ_p(−1)`: `M₀(T) = φ^{−1}(μ)(A_inf ⊗ T)` and `Ξ = ξ(T ⊗ B⁺_dR)`; `φ^{−1}(μ) ⊗ ε^∨` lies in
  `M₀(T)` but not in `Ξ`, because `φ^{−1}(μ)` is a unit of `B⁺_dR`. So (c) starts at `n = 1`.

### Examples

- For `T = T_p(G)^∨` of a `p`-divisible group `G` over `𝒪_K`, `D_dR(V) = K ⊗_{K₀} D(G_k)(W(k))[1/p]`,
  with `D` the contravariant Dieudonné crystal (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19),
  and 2.2 (a) describes `M₁(T)` as the vectors of `T ⊗ A_inf[1/μ]` whose Frobenius translates lie in
  the `B⁺_dR`-span of the rational Dieudonné module.

### Dependencies

Layer 1; AInfCohomology §§AI.0.2, AI.2.2, AI.2.3; PrismaticCohomologyPartIII §§7.13, 7.14, 7.23;
PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 6.1, 7.3.

## Layer 3: Breuil's filtered modules over `S` and the Galois action on `A_cris ⊗ 𝔐`

For a semistable lattice the Frobenius twist `𝔖 ⊗_{φ,𝔖} 𝔐` becomes, after inverting `p` over Breuil's
ring `S`, the filtered `(φ, N)`-module of the representation, and the monodromy then writes the
`G_K`-action on `A_cris ⊗_{ι₁} 𝔐` explicitly. Layers 5 and 6 rest on this formula. Throughout, `V` is
semistable with Hodge–Tate weights in `[−h, 0]`, `T ⊂ V` is a lattice, `𝔐 = 𝔐(T)` (effective of
`E`-height `≤ h` by 1.2) and `D = D_st(V) = (V ⊗ B_st)^{G_K}`, an effective weakly admissible
filtered `(φ, N)`-module with filtration jumps in `[0, h]`; its monodromy and its filtration (the
branch `log π = 0`) are those of *Conventions*. In the contravariant sources this is the lattice `T^∨`
with weights in `[0, h]` and `D = D*_st(T^∨[1/p])`. Liu 2008 fixes `p > 2` at the outset, and
Hodge–Tate weights in `[0, p − 2]` from its §2.3 on. Neither restriction is used in the proofs of the
statements cited from it in this layer (its Theorem 2.2.1 is Breuil's theorem, quoted there; its
Remark 3.4.4 (2) notes the point for Lemma 3.4.3), and Liu 2018 (§2.3, Theorem 2.3.2) uses them for
every `p` and every weight. Its Corollary 5.2.2, stated for the lattices of its Theorem 4.3.4, is cited
in the rational form of Liu 2018, Theorem 2.3.2 (2).

### 3.1 Breuil's filtered `(φ, N)`-modules over `S`

Use Breuil's ring `S` of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1. Define, for `i ≥ 0`,
`Fil^i S` as the `p`-adic closure of the ideal generated by the `E^j/j!` with `j ≥ i`; then
`φ(Fil^i S) ⊆ p^i S` for `0 ≤ i ≤ p − 1` (for finite `K/ℚ_p` these are the ideals and divided Frobenii
`φ_i` of §R07.4.31), the continuous `W`-derivation `N` with `N(u) = −u` satisfies `Nφ = pφN` and
`N(Fil^i S) ⊆ Fil^{i−1} S`, and `S_{K₀} = S[1/p]`, `I₊S = S ∩ uK₀⟦u⟧`.

Define the category of **filtered `(φ, N)`-modules over `S_{K₀}`** (Breuil's category; Liu 2018 calls its
objects Breuil modules, a name FiniteFlatGroupsAndIntegralPadicHodgeTheory gives to the `S`-modules of
its §R07.4.18 and §R07.4.34): finite free `S_{K₀}`-modules `𝒟` with a `φ`-semilinear
`φ_𝒟` of invertible determinant, a decreasing filtration `(Fil^i 𝒟)_{i∈ℤ}` with `Fil⁰𝒟 = 𝒟` and
`Fil^i S_{K₀}·Fil^j 𝒟 ⊆ Fil^{i+j} 𝒟`, and a `K₀`-linear `N_𝒟` over `N` with `N_𝒟 φ_𝒟 = pφ_𝒟 N_𝒟` and
`N_𝒟(Fil^i 𝒟) ⊆ Fil^{i−1}𝒟`. Write `f_π : 𝒟 → 𝒟/Fil¹S_{K₀}·𝒟` for the reduction along `u ↦ π`
(`S_{K₀}/Fil¹S_{K₀} = K`). For an effective filtered `(φ, N)`-module `D` over `K`
(PadicLocalLanglandsForGL2Qp §0.2) put `𝒟(D) = S_{K₀} ⊗_{K₀} D` with `φ ⊗ φ_D`, `N ⊗ 1 + 1 ⊗ N_D`,
`Fil⁰ = 𝒟(D)` and inductively `Fil^{i+1} = {x : N(x) ∈ Fil^i and f_π(x) ∈ Fil^{i+1} D_K}`, where
`f_π : 𝒟(D) → 𝒟(D)/Fil¹S_{K₀}·𝒟(D) = D_K`.

Breuil's ring `Â_st` is the `p`-adic completion of the divided-power polynomial algebra `A_cris⟨X⟩`,
with `g(X) = [ε(g)](1 + X) − 1` for `g ∈ G_K`, `φ(X) = (1 + X)^p − 1`, the `A_cris`-linear derivation
`N` with `N(X) = 1 + X`, the filtration whose degree-`r` part is generated by the `Fil^a A_cris·γ_b(X)`
with `a + b ≥ r`, and the `S`-algebra structure `u ↦ [π♭](1 + X)^{−1}`; `B̂⁺_st = Â_st[1/p]`. These are
the rings of PadicHodgeTheory §0.6 (gap:breuil-ast-general-K) and, for finite `K/ℚ_p`, of
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.31.

Prove Breuil's theorem in the following form. `D ↦ 𝒟(D)` is fully faithful; `D` with `φ` and `N` is
recovered from `𝒟(D)` as `𝒟(D)/I₊S_{K₀}·𝒟(D)` through the unique `φ`-equivariant section, which is
`N`-stable, and the filtration of `D_K` as `Fil^i D_K = f_π(Fil^i 𝒟(D))`. Hence the essential image
consists of the filtered `(φ, N)`-modules `𝒟` over `S_{K₀}` with `f_π(Fil^i 𝒟) = 0` for large `i` and
`Fil^{i+1}𝒟 = {x : N(x) ∈ Fil^i 𝒟 and f_π(x) ∈ f_π(Fil^{i+1}𝒟)}` for every `i ≥ 0`. For every
effective `D` there is a `G_K`-equivariant isomorphism
`Hom_{S,Fil,φ,N}(𝒟(D), B̂⁺_st) ≅ Hom_{Fil,φ,N}(D, B⁺_st)`, with the filtration of `K ⊗_{K₀} B⁺_st` of
*Conventions* (Liu 2008, §2.2 and Theorem 2.2.1; Liu 2018,
§2.3 and the proof of Lemma 3.1.1; Breuil 1997, §6 and Proposition 6.2.1.1; Breuil 1998,
Proposition 4.1.1.2, the case `K = K₀`).

*Proof route.* Breuil's construction: the `φ`-equivariant section of `𝒟 → 𝒟/I₊S_{K₀}𝒟` (unique, since
`φ` is topologically nilpotent on `I₊S`) recovers `D` with `φ` and `N` (Breuil 1997,
Proposition 6.2.1.1). `f_π(Fil^i 𝒟(D)) = Fil^i D_K`: identify `S_{K₀}/Fil^i S_{K₀}` with
`K[u − π]/(u − π)^i`, on which `N = −u d/du`, and lift `v ∈ Fil^i D_K` to an `x ∈ 𝒟(D)` congruent
modulo `Fil^i S_{K₀}·𝒟(D)` to `exp(ℓN_D)v`, `ℓ = log(u/π)`; then `N(x) ∈ Fil^{i−1}S_{K₀}·𝒟(D)`
because `N(ℓ) = −1`. A morphism `𝒟(D) → 𝒟(D′)` carries the section to the section, so it is
`S_{K₀} ⊗ f` for a `(φ, N)`-map `f : D → D′`, which respects the filtrations of `D_K`, `D′_K` because
`f_π` recovers them; the essential image follows by building `𝒟(D)` from the recovered `D`. For the
Galois comparison, a homomorphism `𝒟(D) → B̂⁺_st` sends `D`, on which `N` is nilpotent, into `B⁺_st`, the
union of the kernels of the powers of `N` on `B̂⁺_st` (PadicHodgeTheory §0.6); compatibility with the
filtrations is proved by induction on the filtration degree, and surjectivity by extending a map on `D`
`S`-linearly (the argument of Breuil 1998, proof of Proposition 4.1.1.2, written there for `K = K₀`
and a strongly divisible lattice). *Needs:* FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.1,
R07.4.1, R07.4.31; PadicLocalLanglandsForGL2Qp §0.2; PadicHodgeTheory §§0.5, 0.6;
gap:breuil-ast-general-K; PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.4–5.5, 6.1–6.2.

**Checks.**

- `D = K₀` with `φ = σ`, `N = 0` and its only jump at `0`: `𝒟(D) = S_{K₀}` with `Fil^i = Fil^i S_{K₀}`.
- `D = K₀e` with its only jump at `1`: the induction gives `Fil¹𝒟 = 𝒟` and `Fil^i𝒟 = Fil^{i−1}S_{K₀}·e`
  for `i ≥ 1`; a jump shifts the filtration of `S`.
- `D = K₀e₀ ⊕ K₀e₁` with `N(e₁) = e₀`, `N(e₀) = 0`: `N_𝒟(1 ⊗ e₁) = 1 ⊗ e₀` while
  `N_𝒟(u ⊗ e₁) = −u ⊗ e₁ + u ⊗ e₀`; the monodromy of `𝒟(D)` is a derivation over `N`, as Breuil's
  definition requires, and not `S_{K₀}`-linear.
- The functor is not essentially surjective onto the category as defined. `𝒟 = S_{K₀}` with `φ`, `N`
  and `Fil^i 𝒟 = 𝒟` for every `i` satisfies every axiom (the determinant of `φ` is `1`), but
  `f_π(Fil^i 𝒟) = K` for every `i`, whereas `f_π(Fil^i 𝒟(D)) = Fil^i D_K` is `0` for large `i`; so it is
  no `𝒟(D)`, and the condition `f_π(Fil^i 𝒟) = 0` for large `i` of the essential image excludes it.
  So Liu 2008, Theorem 2.2.1, and Liu 2018, §2.3, which state an equivalence with the category as
  defined, are to be read with this essential image.

### 3.2 Kisin modules give filtered `(φ, N)`-modules over `S_{K₀}`

Let `𝓜 = 𝒪 ⊗_𝔖 𝔐` with Kisin's operator `N_∇` over `−uλ d/du`, transported from Kisin's `𝓜(D)`
through the identification of `𝓜` with `𝓜(D)` (FiniteFlatGroupsAndIntegralPadicHodgeTheory
§§R07.4.6, R07.4.10, R07.4.13). The operator is attached to `T`, not to `𝔐` alone: `T_π(−1)` and
`ℤ_p ⊕ ℤ_p(−1)` have the same Breuil–Kisin module `𝔖 ⊕ 𝔖{−1}` (1.2, *Checks*), and the monodromy
of `D_st` is nonzero for the first and zero for the second, so the two operators `N_∇` on the same
`𝓜` differ. Define `𝒟_𝔐 = S_{K₀} ⊗_{φ,𝔖} 𝔐 = S_{K₀} ⊗_{φ,𝒪} 𝓜`, with
`Fil^i 𝒟_𝔐 = {x : (1 ⊗ φ_𝔐)(x) ∈ Fil^i S_{K₀} ⊗_𝔖 𝔐}` and
`N = N ⊗ 1 + (p/φ(λ))·(1 ⊗ N_∇)` (`φ(λ)` is a unit of `S_{K₀}`). Prove:

- (a) `𝒟_𝔐` is a filtered `(φ, N)`-module over `S_{K₀}` (Liu 2008, Proposition 3.2.1);
- (b) there is a unique isomorphism `ι_S : 𝒟_𝔐 ≅ 𝒟(D)` of filtered `(φ, N)`-modules over `S_{K₀}`,
  compatible with Kisin's identification of `D` with `𝓜/u𝓜` (Liu 2008, Corollary 3.2.3 and §3.4;
  Liu 2018, Theorem 2.3.2 (1); Du–Liu, §3.1 (2)–(3));
- (c) with `φ_𝔐(e) = eA` in a basis `e` of `𝔐` and `AB = E^h` (`B` over `𝔖`), the vectors
  `α = (1 ⊗ e)B` form an `𝔖`-basis of `Fil^h(𝔖 ⊗_{φ,𝔖} 𝔐) = {x : (1 ⊗ φ_𝔐)(x) ∈ E^h𝔐}` and lie in
  `Fil^h 𝒟_𝔐`; every `x ∈ 𝒟_𝔐` is uniquely `Σ_j y_j α_j` with `y_j ∈ E^{−h}S_{K₀}`, and `x` lies in
  `Fil^h 𝒟_𝔐` if and only if every `y_j` lies in `E^{−h}Fil^h S_{K₀}` (Du–Liu, proof of Theorem 3.2.1,
  which also calls `α` an `S_{K₀}`-basis of `Fil^h 𝒟_𝔐`; the second Check below shows that it is not).

*Proof route.* (a): `det φ` divides `φ(E)^{hd}`, a unit times a power of `p` in `S`; Griffiths
transversality from `E·(1 ⊗ φ)(N x) = (E(0)/φ(λ))·N_∇((1 ⊗ φ)(x))` and the division property
`E^j x ∈ Fil^{i+j} ⟹ x ∈ Fil^i` (Liu 2008, Lemma 3.2.2, through `S ⊂ B⁺_dR`). (b): Kisin's
`φ`-equivariant `ξ : D ⊗ 𝒪_{[0,r)} ≅ φ*𝓜 ⊗ 𝒪_{[0,r)}` (§R07.4.6, Kisin's Lemma 1.2.6) extends to
`S_{K₀}`, which contains `𝒪_{[0,r)}` for `p^{−1/((p−1)e)} < r < p^{−1/(pe)}` (Liu 2008, (3.1.1)); the
filtrations agree by 3.1. (c): `BA = AB = E^h`, so `Av ∈ E^h𝔖^d` exactly when `v ∈ B𝔖^d`; for
`x = (1 ⊗ e)v` the coordinates on `α` are `y = E^{−h}Av`, and `(1 ⊗ φ_𝔐)(x) = eAv` lies in
`Fil^h S_{K₀} ⊗_𝔖 𝔐` exactly when `y` has entries in `E^{−h}Fil^h S_{K₀}`. *Needs:* 1.2; 3.1;
FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.6, R07.4.10, R07.4.13.

**Checks.**

- `T = ℤ_p(−1)`, `𝔐 = 𝔖{−1}` with `φ(e) = c_E^{−1}Ee`: `Fil¹𝒟_𝔐 = 𝒟_𝔐` because `E ∈ Fil¹S`, and
  `Fil²𝒟_𝔐 = Fil¹S_{K₀}·(1 ⊗ e)` by the division property, matching 3.1, *Checks*, for the jump at `1`
  of `D_st(ℚ_p(−1))`. Read with `h = 2`, (c) agrees: `α = c_E E·(1 ⊗ e)`, and `s·(1 ⊗ e)` has coordinate
  `s/(c_E E)`, which lies in `E^{−2}Fil²S_{K₀}` exactly when `s ∈ Fil¹S_{K₀}`.
- `α` need not span `Fil^h 𝒟_𝔐` over `S_{K₀}`. For `T = ℤ_p ⊕ ℤ_p(−1)` and `h = 1`,
  `A = diag(1, c_E^{−1}E)`, `B = diag(E, c_E)` and `Fil¹𝒟_𝔐 = Fil¹S_{K₀}·(1 ⊗ e₁) ⊕ S_{K₀}·(1 ⊗ e₂)`,
  while `α` spans
  `E·S_{K₀}·(1 ⊗ e₁) ⊕ S_{K₀}·(1 ⊗ e₂)`. The two differ: every element of `S` is uniquely `Σ_j b_j E^j/j!`
  with `b_j ∈ W[u]` of degree `< e` and `b_j → 0`; `f = Σ_{m≥0} p^{⌊m/2⌋}E^{p^m}/(p^m)!` lies in `Fil¹S`,
  but `f = Eg` would give `g` the coefficient `p^{⌊m/2⌋−m}` at `j = p^m − 1`, unbounded denominators, so
  `f ∉ E·S_{K₀}`. The criterion of (c) gives the right module: `x₁(1 ⊗ e₁) + x₂(1 ⊗ e₂)` has coordinates
  `y₁ = x₁/E`, `y₂ = x₂/c_E`; `y₁ ∈ E^{−1}Fil¹S_{K₀}` says `x₁ ∈ Fil¹S_{K₀}`, and `y₂ ∈ E^{−1}Fil¹S_{K₀}`
  holds for every `x₂ ∈ S_{K₀}`.
- `T = ℤ_p`: `𝔐 = 𝔖` and `N_∇ = −uλ d/du` kills `1`, so `N(s ⊗ 1) = N(s) ⊗ 1` and `𝒟_𝔐 = 𝒟(K₀)`.
- The branch of *Conventions* is forced. Let `K = ℚ_p`, `π = p(1 + p)` and `T = T_π(−1)`, with basis
  `f₀` (spanning `ℤ_p(1) ⊗ ℤ_p(−1)`) and `f₁`, where `g(f₀) = f₀` and `g(f₁) = χ(g)^{−1}(f₁ + c(g)f₀)`.
  Then `D_st(V)` has the basis `y₀ = f₀`, `y₁ = f₀ ⊗ log[π♭] − f₁ ⊗ t`, with `φ(y₀) = y₀`, `φ(y₁) = py₁`
  and `N(y₁) = y₀`. With the branch `log π = 0`, `y₁` goes to `f₀ ⊗ log([π♭]/π) − f₁ ⊗ t ∈ V ⊗ Fil¹B_dR`,
  so `Fil¹D_K = ℚ_p·y₁`; with the branch `log p = 0` it is `ℚ_p·(y₁ − log(1 + p)·y₀)`, and
  `log(1 + p) ≠ 0`. Now `𝔐(T) = 𝔖 ⊕ 𝔖{−1}` is also the module of `ℤ_p ⊕ ℤ_p(−1)` (1.1; 1.2,
  *Checks*), and `Fil^i 𝒟_𝔐` and the `φ`-equivariant section of `𝒟_𝔐 → 𝒟_𝔐/I₊𝒟_𝔐` depend on `𝔐`
  and `φ_𝔐` only; for `ℤ_p ⊕ ℤ_p(−1)` the line `Fil¹D_K` is the eigenline `φ = p`, which every
  `φ`-isomorphism preserves. So (b) forces `Fil¹D_K = ℚ_p·y₁`: the line of the other branch is not `φ`-stable.

### 3.3 The Galois action on `A_cris ⊗ 𝒟` and the semistable comparison

Assume `T` is `G_K`-stable. Prove:

- (a) for `g ∈ G_K`, `a ∈ A_cris`, `x ∈ 𝒟(D)`,
  `g(a ⊗ x) = Σ_{i≥0} g(a) γ_i(−log[ε(g)]) ⊗ N^i(x)` defines an `A_cris`-semilinear `G_K`-action on
  `A_cris ⊗_S 𝒟(D)` that extends the natural `G_∞`-action and commutes with `φ` and the filtration
  (Liu 2008, Lemma 5.1.1; Liu 2018, (2.3.1));
- (b) the composite `A_cris ⊗_S 𝒟(D) ≅ (A_cris ⊗_{𝔖,ι₁} 𝔐)[1/p] ↪ T ⊗ B⁺_cris`, of `ι_S` (3.2) and of
  the inclusion `M₁(T) ⊆ A_inf ⊗ T` (1.3 (c) with `φ` applied: `M₁(T) = A_inf·(φ ⊗ 1)(M₀(T))`), is
  injective and `G_K`-equivariant (Liu 2018, Theorem 2.3.2 (2)–(3); Liu 2008, Lemma 5.2.1 and
  Corollary 5.2.2; Liu 2010, (3.2.1); Du–Liu, §3.1 (5)–(6), with `N` of the opposite sign, since their
  `N_S = u·d/du`);
- (c) hence for `g ∈ G_K` and `x ∈ 𝔖 ⊗_{φ,𝔖} 𝔐 ⊂ T ⊗ A_cris`, `g(x) = Σ_i γ_i(−log[ε(g)]) N^i(x)`;
- (d) the image of `1 ⊗ D` under (b) is `s(D) = {Σ_n γ_n(−log[π♭]) N^n(y) : y ∈ D_st(V)} ⊂ V ⊗ B⁺_cris`,
  and `y ↦ Σ_n γ_n(−log[π♭]) N^n(y)` is a `φ`- and `N`-compatible isomorphism `D_st(V) ≅ s(D)`
  (Liu 2018, proof of Lemma 3.1.1, (3.1.2)).

*Proof route.* (a) is a direct computation: `γ_i(log[ε(g)]) → 0` in `A_cris`, `log[ε(g)] ∈ Fil¹A_cris`
and `φ(log[ε(g)]) = p log[ε(g)]`, with Griffiths transversality. (d): `N(log[π♭]) = 1` gives
`N(Σ_n γ_n(−log[π♭])N^n y) = 0`, so the sum lies in `V ⊗ B⁺_cris`, and
`g(log[π♭]) = log[π♭] + log[ε(g)]` gives the transformation law of (a). (b): by 3.1,
`V^∨ = Hom_{S,Fil,φ,N}(𝒟(D), B̂⁺_st)`; specialising `X ↦ 0` is a `G_∞`-equivariant bijection onto
`Hom_{A_cris,Fil,φ}(A_cris ⊗_S 𝒟(D), B⁺_cris)` (Liu 2008, Lemma 3.4.3), and it is `G_K`-equivariant for
the action (a) because `g(X) = [ε(g)]X + [ε(g)] − 1` in `Â_st` (Liu 2008, Lemma 5.2.1); dualising gives an
embedding which agrees with the one induced by `M₁(T)` on `𝔖 ⊗_{φ,𝔖} 𝔐`, because both restrict to
Kisin's `G_∞`-equivariant comparison of §R07.4.13. *Needs:* 1.3; 3.1; 3.2;
FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.13, R07.4.31; PadicHodgeTheory §§0.5, 0.6, 3.5;
gap:breuil-ast-general-K; PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.4–5.5, 6.1–6.2.

**Checks.**

- For `g ∈ G_∞`, `log[ε(g)] = 0` and (a) is the natural action.
- For crystalline `V` (`N = 0` on `D`), (a) reads `g(a ⊗ x) = g(a) ⊗ x` for `x ∈ 1 ⊗ D`: `D` is fixed
  by `G_K`.
- The sign is pinned by `N(log[π♭]) = 1`: for `y` with `N(y) ≠ 0` and `N²(y) = 0`,
  `g(y − log[π♭]N(y)) = y − (log[π♭] + log[ε(g)])N(y) = (y − log[π♭]N(y)) − log[ε(g)]·N(y)`, the
  `i = 1` term of (a). Expressed with the absolute monodromy `N_abs = −N/e` of PadicHodgeTheory §0.5,
  for which `y + e·log[π♭]N_abs(y)` is the `N`-invariant vector, the same computation gives
  `g(s(y)) = s(y) + e·log[ε(g)]·N_abs(y)`: formula (a) with `N_abs` in place of `N` has the wrong sign
  and misses the factor `e`.

### Examples

- The Kummer lattice `T_π(−1)` (weights `{0, −1}`): `D_st` has a basis `y₀, y₁` with `N(y₁) = y₀`, and
  3.3 (a) and (d) show that `τ` moves `s(y₁)` by `−t·s(y₀)`, a nonzero multiple of `t`.

### Dependencies

Layer 1; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.1, R07.4.1, R07.4.6, R07.4.10, R07.4.13,
R07.4.31; PadicLocalLanglandsForGL2Qp §0.2; PadicHodgeTheory §§0.5, 0.6, 3.5 (with
gap:breuil-ast-general-K); PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.4–5.5, 6.1–6.2.

## Layer 4: Prismatic and logarithmic self-products of the Breuil–Kisin prism

The Galois structures of Layers 5 and 7 live over two rings: the self-coproduct `A^{(2)}` of the
Breuil–Kisin prism in the absolute prismatic site, and `A^{(2)}_st`, its self-product in the absolute
logarithmic prismatic site. The layer builds them, embeds them in `A_inf` compatibly with the Galois
action, and proves the descent statements for étale `φ`-modules over them.

### 4.1 The self-coproduct `A^{(2)}` and its divided-power hull

Use the Čech nerve `𝔖^{(•)}` of the Breuil–Kisin prism of PrismaticCohomologyPartIII §7.12 (3); write
`A^{(2)} = 𝔖^{(1)}`, the `(p, E)`-completed prismatic envelope of `W⟦x, y⟧` along `(E(x), y − x)`,
`z = (y − x)/E(x)`, and `A^{(3)} = 𝔖^{(2)}`; the `𝔖`-algebra structure is `u ↦ x`. Define `O_max` as
the `p`-adic completion of `𝔖[E/p]` and `A^{(2)}_max` as the `p`-adic completion of the
`𝔖`-subalgebra of `𝔖[z, 1/p]` generated by `E/p` and the `γ_i(z)`. For a subring `B ⊆ A^{(2)}_max[1/p]`
put `Fil^i B = B ∩ E^i A^{(2)}_max[1/p]`, `i ≥ 0`. Prove (Du–Liu, Definition 2.2.1,
Lemmas 2.2.2–2.2.3, Proposition 2.2.8, Corollary 2.2.9, Lemma 2.2.10, Proposition 2.2.13, Lemma 2.3.2):

- (a) `η = φ(E)/p` is a unit of `O_max`, Frobenius extends to `A^{(2)}_max`, and every element of
  `A^{(2)}_max` is uniquely `Σ_i b_i γ_i(z)` with `b_i ∈ O_max`, `b_i → 0`;
- (b) `A^{(2)} → A^{(2)}_max` is injective with closed image, `A^{(2)}/E ≅ D_z` (the `p`-adic completion
  of `𝒪_K[γ_i(z)]`), `A^{(2)} ∩ E^i A^{(2)}_max[1/p] = E^i A^{(2)}`, and `A^{(2)}`, `A^{(3)}` are flat
  over `𝔖`;
- (c) if `Y ∈ M_d(A^{(2)}_max)` and `E^h Y = Bφ(Y)C` with `B, C ∈ M_d(A^{(2)})`, then
  `Y ∈ M_d(A^{(2)}[1/p])`;
- (d) with `B^{(2)}` the `p`-adic completion of `A^{(2)}[1/E]`, `A^{(2)} ⊂ B^{(2)}` and
  `B^{(2)} ∩ A^{(2)}[1/p] = A^{(2)}`.

*Needs:* PrismaticCohomologyPartIII §7.12; PrismaticCohomology §0.76.

**Checks.**

- `A^{(2)}/E ≅ D_z` is `ℤ_p`-flat, which is what gives `Fil^i = E^i A^{(2)}`.
- `φ` on `A^{(2)}_max` is not a Frobenius lift: `φ(E/p) − (E/p)^p ∉ p·A^{(2)}_max` (Du–Liu,
  Remark 2.2.4).

### 4.2 The ring `A^{(2)}_st`

On `W⟦x, 𝔶⟧` put `δ(x) = 0` and `φ(𝔶) = (1 + 𝔶)^p − 1`, let `w = 𝔶/E(x)`, and define
`A^{(2)}_st = W⟦x, 𝔶⟧{w}^∧_δ`, the `(p, E)`-completed free `δ`-algebra with `w` adjoined;
`A^{(3)}_st` similarly with two variables; `A^{(2)}_st,max` the `p`-adic completion of
`W⟦x, 𝔶⟧[w, E/p, γ_i(w)]`; and for a subring `B ⊆ A^{(2)}_st,max[1/p]`,
`Fil^i B = B ∩ E^i A^{(2)}_st,max[1/p]`, `i ≥ 0`. Prove (Du–Liu, §2.3, Proposition 2.3.1, Lemmas 2.3.2
and 2.3.4):

- (a) the analogues of 4.1 (a)–(d) with `z` replaced by `w`: `A^{(2)}_st ⊂ A^{(2)}_st,max` closed,
  `A^{(2)}_st/E ≅ D_w`, `Fil^i = E^i A^{(2)}_st`, the boundedness statement 4.1 (c), and
  `B^{(2)}_st ∩ A^{(2)}_st[1/p] = A^{(2)}_st`;
- (b) `A^{(2)}_st` and `A^{(3)}_st` are flat over `𝔖`, hence bounded prisms with ideal `(E)`;
- (c) `W⟦x, y⟧ → W⟦x, 𝔶⟧`, `y ↦ x(1 + 𝔶)`, induces an injective map of prisms `A^{(2)} → A^{(2)}_st`
  with `z ↦ xw` and `A^{(2)}_max ⊂ A^{(2)}_st,max`;
- (d) the perfections `(A^{(2)})_perf` and `(A^{(2)}_st)_perf` are flat over `𝔖`.

*Needs:* 4.1.

**Checks.**

- `𝔶 ↦ 0`, `w ↦ 0`, `x ↦ u` defines a map of `δ`-rings `A^{(2)}_st → 𝔖` (it respects
  `φ(𝔶) = (1 + 𝔶)^p − 1` and `E·w = 𝔶`) retracting `𝔖 → A^{(2)}_st`: the diagonal of the logarithmic
  self-product. Under `ι_st` it corresponds to `φ^{−1}(μ) ↦ 0`, since `ι_st(w) = μ/ι₀(E)` is a unit
  multiple of `φ^{−1}(μ)` (4.3).
- In `A^{(2)}_st,max`, `φ(w) = η^{−1}Σ_{i=1}^{p−1} ((p choose i)/p) 𝔶^i + η^{−1}E^p w^p/p`, with
  `E^p/p = p^{p−1}(E/p)^p ∈ O_max`; this is the identity behind the analogue of 4.1 (a).

### 4.3 Embeddings into `A_inf` and the Galois action

For `γ ∈ G_K` let `ι^{(2)}_γ : A^{(2)} → A_inf` be the map of prisms induced by the two maps
`𝔖 → A_inf`, `u ↦ [π♭]` and `u ↦ γ([π♭]) = [ε(γ)][π♭]`, and `ι_A = ι^{(2)}_τ`. Let
`ι_st : A^{(2)}_st → A_inf` send `x ↦ [π♭]`, `𝔶 ↦ μ` and `w ↦ μ/ι₀(E)` (`μ ∈ ker θ = ι₀(E)A_inf`).
Prove (Du–Liu, §2.4, Proposition 2.4.3, Lemma 2.4.4, Corollary 2.4.5, Lemma 3.3.1, Remark 2.4.2 and
the proof of Theorem 3.2.1):

- (a) `ι_A` and `ι_st` are injective, compatible with `φ` and with `A^{(2)} ⊂ A^{(2)}_st`; they extend
  to injections `A^{(2)}_max ⊂ A^{(2)}_st,max ↪ A_max` with
  `Fil^i B⁺_dR ∩ A^{(2)}_st,max = Fil^i A^{(2)}_st,max`, where `A_max` is the `p`-adic completion of
  `A_inf[ι₀(E)/p]` inside `B⁺_dR`;
- (b) `ι_st(A^{(2)}_st) ⊂ A_inf` is stable under `G_K`, which acts through `Ĝ`; `H_K` fixes `ι₀(𝔖)`;
- (c) `A^{(2)}_st/I₊A^{(2)}_st = W(k)` for `I₊ = A^{(2)}_st ∩ W(𝔪_{C♭})`, and
  `I₊A^{(2)} ⊆ u·A^{(2)}_st`;
- (d) for `g ∈ G_K`, `g(ι₀(E))/ι₀(E)` is a unit of `A^{(2)}_st`.

*Proof route.* (a): `w` maps to `μ/ι₀(E)`, a unit multiple of `φ^{−1}(μ)` (because `ξ = μ/φ^{−1}(μ)`
and `ι₀(E)` generate `ker θ`), and the divided powers `γ_i(w)` land in `A_max` by the norm estimate of
Proposition 2.4.3; injectivity reduces to the transcendence of `θ(μ/ι₀(E))` over `K` (Lemma 2.4.4).
(b)–(c): `g(μ) = [ε]^{χ(g)} − 1` and `g(w) = (E/g(E))·([ε]^{χ(g)} − 1)/E`; `δ` commutes with `g`, and
`u`, `μ` and all `δ^i(w)` lie in `W(𝔪_{C♭})`. (d): writing `[ε(g)] = [ε]^{c(g)}`,
`g(E)/E = 1 + Σ_{i≥1} (E^{(i)}(u)/i!)·u^i([ε]^{c(g)} − 1)^{i−1}·([ε]^{c(g)} − 1)/E` lies in `A^{(2)}_st`,
because `([ε]^{c(g)} − 1)/E` is `w` times an element of `ℤ_p⟦μ⟧`; `g(E)` is distinguished and divisible
by `E`, so the ratio of two distinguished elements is a unit (PrismaticCohomology §0.62). *Needs:* 4.1,
4.2; PadicHodgeTheory §0.5 (`A_max`); PadicPeriodRings §§3.1–3.3, 5.2; PrismaticCohomology §§0.62, 0.73,
0.76.

**Checks.**

- `ι_A(z) = ([ε][π♭] − [π♭])/ι₀(E) = [π♭]μ/ι₀(E) = ι_st(xw)`: the two embeddings are compatible with
  `z ↦ xw`, and the value lies in `A_inf` because `μ ∈ ker θ = ι₀(E)A_inf`.
- `τ` acts on `ι₀(u) = [π♭]` by `[π♭] ↦ [ε][π♭]`, which is not in `ι₀(𝔖)`: `ι₀(𝔖)` is not `G_K`-stable,
  while `ι_st(A^{(2)}_st)` is.

### 4.4 Liu's rings `R_{K₀}` and `R̂`

For `i = (p − 1)q(i) + r(i)` with `0 ≤ r(i) < p − 1` put `t^{{i}} = t^{r(i)} γ_{q(i)}(t^{p−1}/p) ∈ A_cris`.
Define `R_{K₀} = {Σ_i f_i t^{{i}} : f_i ∈ S_{K₀}, f_i → 0}` inside `B⁺_cris` and `R̂ = R_{K₀} ∩ A_inf`.
Prove (Liu 2010, §2.2, Lemma 2.2.1 and Remark 2.2.2; Du–Liu, Lemma 3.3.1 (4)):

- (a) `R_{K₀}` and `R̂` are `φ`-stable `S`- (resp. `𝔖`-)algebras, stable under `G_K`, which acts
  through `Ĝ` by `g(f) = Σ_i N^i(f)γ_i(−log[ε(g)])` on `f ∈ S`;
- (b) `R̂/I₊R̂ ≅ W(k)` and `R_{K₀}/I₊R_{K₀} ≅ K₀`;
- (c) `u ↦ x`, `t ↦ y` embeds `R_{K₀}` in `K₀⟦x, y⟧`: every element has a unique such expansion;
- (d) `φ(ι_st(A^{(2)}_st)) ⊆ R̂`.

*Proof route.* (a)–(b) from `φ(t) = pt`, `g(t) = χ(g)t` and the formula for `g` on `S`. (c) is Liu's
Lemma 7.1.2 of the 2007 paper, as cited in Liu 2010, Remark 2.2.2. (d): `φ(E) = pη` with `η` the unit
of 4.1 (a), which lies in `𝔖⟦E^p/p⟧ ⊂ S`, so `φ(w) = η^{−1}μ·Σ_{i=1}^{p} ((p choose i)/p)μ^{i−1}` is a polynomial in
`η^{−1}` and the `γ_i(μ)` (the term `i = p` is `μ^p/p = (p − 1)!·γ_p(μ)`), which lie in `R_{K₀}`. *Needs:* 3.1, 4.3.

**Checks.**

- `t ∈ R_{K₀}` but `t ∉ A_inf`, so `t ∉ R̂`; `μ = exp(t) − 1 ∈ R̂`, since `t^n/n! = t^{{n}}·p^{q(n)}q(n)!/n!`
  with `p`-adically integral coefficients tending to `0`.
- In `K₀⟦x, y⟧`, `u·R_{K₀}` lies in `x·K₀⟦x, y⟧`, which meets `K₀⟦y⟧` in `0`: by (c) a nonzero power series
  in `t` alone is never divisible by `u` in `R_{K₀}`. This is the form in which (c) is used in 5.5.

### 4.5 Étale `φ`-modules with descent data and evaluation at Galois elements

Let `i₁, i₂ : 𝒪_ℰ → B^{(2)}` be induced by the two maps `𝔖 → A^{(2)}`. An **étale `φ`-module with
descent data over `B^{(2)}`** is an étale `φ`-module `M` over `𝒪_ℰ` with a `φ`-compatible isomorphism
`ψ : M ⊗_{i₁} B^{(2)} ≅ M ⊗_{i₂} B^{(2)}` satisfying the cocycle condition over `B^{(3)}`. Prove
(Du–Liu, Definition 4.2.1 and Theorem 4.2.11):

- (a) these form a category equivalent to finite free `ℤ_p`-modules with continuous `G_K`-action, by
  `(M, ψ) ↦ (W(C♭) ⊗_{𝒪_ℰ} M)^{φ=1}` with `G_K` acting through `ψ`; forgetting `ψ` is restriction to
  `G_∞` followed by Fontaine's equivalence;
- (b) for `γ ∈ Ĝ` there is an evaluation `e_γ : B^{(2)} → W(L̂♭)` extending `ι^{(2)}_γ`, and the base
  change of `ψ` along `e_γ`, an isomorphism `W(L̂♭) ⊗_{ι₀} M ≅ W(L̂♭) ⊗_{γ∘ι₀} M`, is the inverse of the
  linearisation `a ⊗ m ↦ a·γ(m)` of the semilinear action of `γ` on `M` inside
  `W(C♭) ⊗ M ≅ W(C♭) ⊗ T` (Du–Liu's diagram (14), in their §4.3, sends the first of the two maps
  `𝔖 → A^{(2)}` through `γ`, the reverse of the order of 4.3 and of their Remark 2.4.2, and so their
  Theorem 4.2.11 (2) obtains the linearised action itself); two descent data agree if and only if their
  evaluations at `τ` agree.

*Proof route.* Laurent F-crystals on `Spf 𝒪_K` are `ℤ_p`-lattices with `G_K`-action
(PrismaticCohomologyPartIII §7.8 (5)), and Laurent F-crystals are étale `φ`-modules over
`𝔖[1/E]^∧_p = 𝒪_ℰ` with descent data along the Breuil–Kisin cover (§7.12 (5), §7.25 (1)). The
evaluation maps come from `(A^{(2)})_perf[1/E]^∧_p ≅ W` of the self-coproduct of `K̂_∞` in perfectoid
`K`-algebras (Du–Liu, Lemmas 4.2.6–4.2.8). *Needs:* 4.1, 4.3; PrismaticCohomologyPartIII §§7.6, 7.8,
7.12, 7.25.

**Checks.**

- For `γ ∈ H_K`, `ι^{(2)}_γ` equalises the two maps from `𝔖`, so the base change of any descent datum
  along it is the identity (Du–Liu, Lemma 4.3.3): `G_∞` fixes `M`.
- The unit object `(𝒪_ℰ, identity)` corresponds to `ℤ_p`.

### 4.6 The absolute logarithmic prismatic site of `𝒪_K`

Give `X = Spf 𝒪_K` the log structure of `ℕ → 𝒪_K`, `1 ↦ π`. Define `(X, M_X)_{Δ,log}` as the opposite of
the category of bounded log prisms `(A, I, M_A)` of PrismaticCohomologyPartIV §8.7 with integral log
structure and a map `Spf(A/I) → X` such that `(Spf(A/I), f*M_X) → (Spf A, M_A)^a` is an exact closed
immersion, with covers the `(p, I)`-completely faithfully flat maps inducing isomorphisms on log
structures; this is the strict variant of the integral absolute log prismatic site of §8.20, with the
strict flat topology. Prove (Du–Liu, Definition 5.0.6, Proposition 5.0.8, Example 5.0.9,
Lemma 5.0.10 and Proposition 5.0.16):

- (a) it is a site;
- (b) every object has a chart `ℕ → A`, `n ↦ u_A^n`, with `u_A ≡ π` modulo `I`;
- (c) the Breuil–Kisin log prism `(𝔖, (E), ℕ)^a`, `1 ↦ u`, is an object and covers the final object of
  the topos, and its map to its perfection, with `1 ↦ [π♭]` on `𝔖_perf = W(𝒪_{K̂_∞}^♭)`, is a cover.

*Proof route.* (c): for `(B, J, ℕ)^a` with `1 ↦ u_B`, the product with the Breuil–Kisin log prism is
`C = B⟦u⟧[u_B/u, u/u_B]{(u_B/u − 1)/J}^∧_δ`, and `B/(p, J) → C/(p, J)` is free by the computation of
the divided Frobenius relations. *Needs:* PrismaticCohomologyPartIV §§8.7, 8.20.

**Checks.**

- The Breuil–Kisin prism with the trivial log structure is not an object: the exactness condition
  asks that the log structure of `𝔖` restrict on `𝔖/E = 𝒪_K` to `f*M_X`, generated by `π`, while the
  trivial log structure restricts to the trivial one.
- PrismaticCohomologyPartIV §8.20 records the covering property of the Breuil–Kisin log prism for its
  own site; (c) is the statement for the strict flat topology used here.

### 4.7 `A^{(2)}_st` as the logarithmic self-product, and descent over it

Prove (Du–Liu, Lemmas 5.0.11–5.0.13, Proposition 4.3.1 and Theorem 5.0.14):

- (a) the self-product and self-triple product of the Breuil–Kisin log prism in `(X, M_X)_{Δ,log}`
  exist and their underlying prisms are `A^{(2)}_st` and `A^{(3)}_st`, with log structure
  `M₂ = {(m, n) ∈ ℤ² : m + n ≥ 0}` given by `(1, 0) ↦ x`, `(0, 1) ↦ x(1 + 𝔶)`, `(±1, ∓1) ↦ (1 + 𝔶)^{∓1}`;
- (b) the map `A^{(2)} → A^{(2)}_st` of 4.2 (c) is the comparison map from the prismatic to the
  logarithmic self-product, and it induces an isomorphism of perfections
  `(A^{(2)})_perf ≅ (A^{(2)}_st)_perf`;
- (c) base change `B^{(2)} → A^{(2)}_st[1/E]^∧_p` is an equivalence on étale `φ`-modules, with and
  without `p` inverted;
- (d) étale `φ`-modules over `𝒪_ℰ` with descent data over `A^{(2)}_st[1/E]^∧_p` are equivalent to
  `ℤ_p`-lattices with continuous `G_K`-action, with evaluations `e_γ : A^{(2)}_st[1/E]^∧_p → W(L̂♭)`
  satisfying 4.5 (b), and the equivalence is compatible with 4.5 through (c).

*Proof route.* (a): Koshikawa's exactification (PrismaticCohomologyPartIV §8.0a) of
`(W⟦u, v⟧, ℕ²) → (𝒪_K, ℕ)` along the sum map `ℕ² → ℕ`, with monoid `M₂`, gives `W⟦u, v/u − 1⟧`,
whose prismatic envelope along `(v/u − 1)/E` is `A^{(2)}_st`. (b): in `(A^{(2)})_perf`, `u₂ = [μ′]u₁`
for a unit `μ′`, which gives a log structure on the perfection and inverse maps by the universal
properties. (c) follows from (b) and the invariance of étale
`φ`-modules under perfection (PrismaticCohomologyPartIII §7.8 (1)). (d) follows from 4.5 (a) and (c),
applied to the self-products and triple products. It is proved this way rather than deduced from
PrismaticCohomologyPartIV §8.74 (Laurent F-crystals on the absolute saturated log prismatic site
and `p`-Kummer local systems) for `(Spf 𝒪_K, ℕ)`: that route would need the comparison of the strict
site of 4.6 with the saturated site and the log diamond generic fibre, which nothing else here
uses. *Needs:* 4.2, 4.5, 4.6;
PrismaticCohomologyPartIII §7.8; PrismaticCohomologyPartIV §§8.0a, 8.7.

**Checks.**

- The monoid `M₂` is generated by `(1, 0), (0, 1), (1, −1), (−1, 1)`, and `x(1 + 𝔶)/x = 1 + 𝔶` is a unit:
  the second coordinate differs from the first by a unit, which is what the logarithmic product
  allows and the prismatic product `A^{(2)}` does not (there `y/x` is not defined).

### Examples

- `A^{(2)}_st → A_inf` sends `𝔶` to `μ`; the image contains `W⟦[π♭], μ⟧` and the divided powers of
  `μ/ι₀(E)`.

### Dependencies

Layer 3 (for 4.4); PrismaticCohomology §§0.62, 0.73, 0.76; PrismaticCohomologyPartIII §§7.6, 7.8, 7.12,
7.25; PrismaticCohomologyPartIV §§8.0a, 8.7, 8.20; PadicHodgeTheory §0.5; PadicPeriodRings §§3.1–3.3, 5.2.

## Layer 5: `(φ, Ĝ)`-modules and the classification of semistable lattices

The Breuil–Kisin module forgets the action of `G_K` (1.2, *Checks*). Liu's `(φ, Ĝ)`-modules, in Du and
Liu's prismatic form over `A^{(2)}_st`, add exactly the action needed, and classify semistable lattices
in every weight. Statements are covariant; Liu and Du–Liu state the same theorems for the dual
lattice with weights in `[0, h]` and the contravariant `T̂(M̂) = Hom_{A^{(2)}_st,φ}(A^{(2)}_st ⊗_𝔖 𝔐, A_inf)`.

### 5.1 `(φ, Ĝ)`-modules and their realisation

A **`(φ, Ĝ)`-module** is a Breuil–Kisin module `𝔐` with an `A^{(2)}_st`-semilinear action of `Ĝ` on
`M̂ = A^{(2)}_st ⊗_𝔖 𝔐` such that (1) it commutes with `φ_{M̂} = φ ⊗ φ_𝔐` on `M̂[1/E]` (which `Ĝ`
preserves by 4.3 (d)); (2) `𝔐 ⊆ M̂^{H_K}`; (3) `Ĝ` acts trivially on `M̂/I₊M̂ = W(k) ⊗_𝔖 𝔐`. Morphisms
are morphisms of Breuil–Kisin modules whose extension to `M̂` is `Ĝ`-equivariant. The **realisation**
is `T̂(M̂) = (W(C♭) ⊗_{A^{(2)}_st, ι_st} M̂)^{φ=1}` with `g ∈ G_K` acting by `g ⊗ g`. A module is of
height `≤ h` when `𝔐` is effective of `E`-height `≤ h`. Prove that `T̂(M̂)` is a finite free
`ℤ_p`-module with a `G_K`-action whose restriction to `G_∞` is `T(𝔐)` (continuity is part of 5.3), and
that `M̂ ↦ R̂ ⊗_{φ,A^{(2)}_st} M̂` (4.4 (d)) carries `(φ, Ĝ)`-modules of height `≤ h` to Liu's
`(φ, Ĝ)`-modules over `R̂`, whose contravariant realisation is `T̂(M̂)^∨` (Du–Liu, Definition 3.3.2 and
§3.3; Liu 2010, Definition 2.2.3 and Lemma 3.1.1). *Needs:* 1.1; 4.2, 4.3, 4.4; 5.2 (for the
twist in the API).

The API:

- `T̂` is compatible with `⊗` and duals (with the inverse transpose action), and with the twist by
  `𝔖{n}` carrying the `(φ, Ĝ)`-structure of `ℤ_p(n)` built from the one 5.2 gives for `ℤ_p(−1)` (the
  action of `G_K` on `ι_st(A^{(2)}_st)·𝔐₀(ℤ_p(−1))`) and its dual.
- A morphism of `(φ, Ĝ)`-modules is determined by its underlying morphism of Breuil–Kisin modules.

**Checks.**

- The unit: `𝔐 = 𝔖`, `M̂ = A^{(2)}_st` with its own `Ĝ`-action, `T̂ = ℤ_p`.
- Axiom (3) is needed. For `K = ℚ_p(ζ_p)` and `π = ζ_p − 1`, `K₁ = K(π^{1/p})` is Galois over `K` and
  contained in `K_∞`; `T = 𝒪_{K₁}` with `G_K` acting through `Gal(K₁/K)` is trivial on `G_∞`, so
  `𝔐 = 𝔖 ⊗ T` and `G_K` acts on `A^{(2)}_st ⊗ T` diagonally, satisfying (1) and (2); on `W(k) ⊗ T` the
  action is the nontrivial action on `T`, so (3) fails, and indeed `T[1/p]` is ramified, hence not
  semistable over `K` (Liu 2010, Example 4.2.1).

### 5.2 The Galois orbit of the Breuil–Kisin module

Let `T` be a semistable lattice with weights in `[−h, 0]` and `𝔐₀ = 𝔐₀(T) ⊂ A_inf ⊗ T` (1.3 (c)). Prove
that for every `g ∈ G_K`, acting diagonally on `W(C♭) ⊗ T`, `g(𝔐₀) ⊆ ι_st(A^{(2)}_st)·𝔐₀`; and that if
`T` is crystalline, `τ̃(𝔐₀) ⊆ ι_A(A^{(2)})·𝔐₀` for every lift `τ̃ ∈ G_K` of `τ` (Du–Liu, Theorem 3.2.1,
Proposition 3.2.2 and Lemma 3.2.3).

*Proof route.* Write `g(e) = eX_g` in a basis `e` of `𝔐₀`. (i) By 3.3 (c),
`g(α_j) = Σ_i γ_i(−ℓ_g)N^i(α_j)` for the vectors `α = (1 ⊗ e)B` of 3.2 (c), `ℓ_g = log[ε(g)]`; write the
term `i` as `γ_i(−ℓ_g/E)·E^iN^i(α_j)` for `i ≤ h` and as `(−ℓ_g/E)^i·γ_i(E)N^i(α_j)` for `i > h`. By
Griffiths transversality `E^iN^i(α_j)` and `γ_i(E)N^i(α_j)` lie in `Fil^h 𝒟_𝔐`, so by 3.2 (c) their
coordinates on `α` lie in `E^{−h}Fil^h S_{K₀}`, and in `p^{−n₀−h}O_max` for one `n₀ ≥ 0` independent of
`i`:
through `ι_S` the `N^i(α_j)` stay in one `S`-lattice of `𝒟_𝔐` (`N` is nilpotent on `D` and `N(S) ⊆ S`),
and `E^{−h}Fil^h S ⊆ p^{−h}O_max` because `E^{j−h}/j! = (E/p)^{j−h}·p^{j−h}/j!` with
`v_p(p^{j−h}/j!) ≥ −h`. As `ℓ_g/E` lies in `A^{(2)}_st,max[1/p]` and its powers tend to `0` there, `g`
acts on `α` by a matrix `Y_g` over `A^{(2)}_st,max[1/p]`. (ii) `Aφ(X_g) = X_g g(A)` and `AB = E^h` give
`E^h X_g = r^{−h}Aφ(X_g)g(B)` with `r = g(E)/E` a unit (4.3 (d)), so 4.2 (a) puts `X_g` over
`A^{(2)}_st[1/p]`. (iii) `G_K` is topologically generated by `G_∞` and `τ̃`, and `X_{τ̃^{pⁿ}} → 1` in
the closed subring `A^{(2)}_st` of `A^{(2)}_st,max`, so it suffices to treat `τ̃`. Its linearised action
is a `φ`-equivariant isomorphism over `A^{(2)}_st[1/p]` whose inverse is the evaluation at `τ` of the
descent datum over `B^{(2)}` of the étale `φ`-module of `T` (4.5 (b)), transported by 4.7 (c); hence
`X_τ̃` has entries in `B^{(2)}_st ∩ A^{(2)}_st[1/p] = A^{(2)}_st`. Crystalline case: the prismatic
F-crystal of `T` (PrismaticCohomologyPartIII §7.21) has a descent datum over `A^{(2)} = 𝔖^{(1)}` (§7.12
(5)), whose base change along `ι^{(2)}_τ̃ = ι_A` is the inverse of the linearised action of `τ̃` (4.5
(b)). *Needs:* 1.3, 1.4; 3.2, 3.3; 4.1–4.3, 4.5, 4.7; PrismaticCohomologyPartIII §§7.12, 7.21.

**Checks.**

- `T = ℤ_p(−1)`: `𝔐₀ = ι₀(𝔖)·𝔱 ⊗ ε^∨` with `𝔱 = φ^{−1}(μ)·λ₀`, `λ₀ ∈ A_inf^×` (1.3), and
  `g(𝔱 ⊗ ε^∨) = χ(g)^{−1}(g(𝔱)/𝔱)·(𝔱 ⊗ ε^∨)`; the theorem says `g(𝔱)/𝔱 ∈ ι_st(A^{(2)}_st)^×`. For `g ∈ G_∞`
  the cocycle `χ(g)^{−1}g(𝔱)/𝔱` is `1`, that is `g(𝔱) = χ(g)𝔱`, because `𝔐₀` is fixed by `G_∞`.
- For `T = T_π(−1)`, which is semistable and not crystalline, `τ̃(𝔐₀) ⊄ ι_A(A^{(2)})·𝔐₀`, by 5.5.

### 5.3 Realisations of `(φ, Ĝ)`-modules are semistable

Prove that for every `(φ, Ĝ)`-module `M̂`, `T̂(M̂)[1/p]` is semistable, with Hodge–Tate weights in
`[−h, 0]` when `M̂` has height `≤ h`, and that `T̂` is fully faithful (Liu 2010, Theorem 2.3.1 with
Lemma 3.1.1, Proposition 3.1.3, §3.1 and, for `p = 2`, §§4.2–4.3; Du–Liu, proof of Theorem 3.3.3).

*Proof route.* It suffices to treat effective modules. If `𝔐` has pole order `≤ b`, give `𝔖{−1}` the
`(φ, Ĝ)`-structure that 5.2 gives for `ℤ_p(−1)`, the action of `G_K` on `ι_st(A^{(2)}_st)·𝔐₀(ℤ_p(−1))`
(axiom (2) by 1.3 (a), axiom (3) by 3.3 (a)); then `M̂ ⊗ 𝔖{−b}` is effective and
`T̂(M̂ ⊗ 𝔖{−b}) = T̂(M̂)(−b)` (5.1). For effective `M̂`, pass to Liu's module over `R̂` (5.1). (i) The
comparison `A_inf ⊗_{R̂} (R̂ ⊗_{φ} M̂) ↪ A_inf ⊗ T̂(M̂)` is injective, `G_K`-equivariant, with cokernel
killed by `φ(𝔱)^h` (1.3 (c) through `φ`: `μ^h(A_inf ⊗ T) ⊆ M₁(T) ⊆ A_inf ⊗ T`). (ii) `R_{K₀} ⊗_{φ,𝔖} 𝔐`
is then `G_K`-stable inside `B⁺_cris ⊗ T̂(M̂)`, and on the `φ`-equivariant section
`D̄ ⊂ S_{K₀} ⊗_{φ,𝔖} 𝔐` of `𝒟/I₊𝒟` the group `Ĝ` acts with coefficients in `K₀⟦t⟧ ∩ R_{K₀}` (by
4.4 (c); Liu's 2007 Lemmas 7.1.3 and 7.3.1, as cited in Liu 2010, §3.1). (iii) For `p > 2`, `τ` acts
on `D̄` by a matrix `A(t)` with `A(χ(g)t) = A(t)^{χ(g)}` for `g ∈ H_K`, and `A(0) = 1` by axiom (3);
so `log A(t) = −N·t` defines `N` with `Nφ = pφN`, with the sign of 3.3 (a): `τ` acts on `D̄` by
`exp(−tN)`, while `τ(log[π♭]) = log[π♭] + t`. Hence the vectors
`Σ_i γ_i(log[π♭]) ⊗ N^i(x)`, `x ∈ D̄`, are fixed by `τ` and by `H_K`, and span a `K₀`-subspace of
`(B⁺_st ⊗ T̂(M̂))^{G_K}` of dimension `rk 𝔐`, so `T̂(M̂)[1/p]` is semistable. For `p = 2`, Liu's §4.2
shows semistability over `K(π_l)` for large `l` and descends it (§4.3). Full faithfulness: a `G_K`-map
`T̂(M̂) → T̂(M̂′)` comes from a unique morphism of Breuil–Kisin modules (1.1), which is `Ĝ`-equivariant
after extension because (i) is injective and `G_K`-equivariant. *Needs:* 1.1, 1.3; 3.1, 3.3; 4.4; 5.1,
5.2; PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.5, 6.1–6.2, 7.1–7.3.

**Checks.**

- Without axiom (3) the realisation can be potentially semistable and not semistable: the module
  of 5.1, *Checks*, is semistable only over `K₁` (Liu 2010, Theorem 4.2.2).
- The sign in (iii): on `D̄ = K₀e₀ ⊕ K₀e₁` with `N(e₁) = e₀`, `N(e₀) = 0`, `log A(t) = −N·t` gives
  `τ(e₁) = e₁ − t e₀`, so `τ(e₁ + log[π♭]e₀) = e₁ − t e₀ + (log[π♭] + t)e₀ = e₁ + log[π♭]e₀`; with
  `log A(t) = N·t` the same vector would move to `e₁ + (log[π♭] + 2t)e₀`.
- `A(0) = 1` is what makes `log A(t)` defined; for the module of 5.1, *Checks*, `A(0)` is the matrix
  of a generator of `Gal(K₁/K)`, of order `p`.

### 5.4 The classification theorem

Prove that `T̂` is an equivalence from `(φ, Ĝ)`-modules to semistable lattices, under which height
`≤ h` corresponds to Hodge–Tate weights in `[−h, 0]`, with quasi-inverse
`T ↦ (𝔐(T), the action of G_K on ι_st(A^{(2)}_st)·𝔐₀(T) ⊂ W(C♭) ⊗ T of 5.2)`, extended to all weights
by twisting with `𝔖{n}`; and that it is compatible with `⊗`, duals and twists, and with Liu's
equivalence over `R̂` through 5.1 (Du–Liu, Theorem 3.3.3; Liu 2010, Theorem 2.3.1; Gao 2023,
Theorem 1.1.11 and its footnote, for the reduction to non-negative weights by twisting).

*Proof route.* Well defined and fully faithful: 5.3. Essential surjectivity: for `T` with weights in
`[−h, 0]`, 5.2 makes `ι_st(A^{(2)}_st)·𝔐₀(T)` a `G_K`-stable module; axiom (2) holds because `G_∞` fixes
`𝔐₀(T)` (1.3 (a)), axiom (3) because `G_K` acts trivially on `D̄` modulo `I₊` (3.3 (a), where
`log[ε(g)] ∈ I₊A_cris`), and `T̂` of the result is `T` by the comparison of 1.3. General weights: `T(−b)`
has weights `≤ 0`, and `𝔖{b}` carries the structure obtained from 5.2 for `ℤ_p(−1)` by duality.
*Needs:* 1.2, 1.3; 3.3; 5.1, 5.2, 5.3.

**Checks.**

- `T_π` and `ℤ_p(1) ⊕ ℤ_p` have the same Breuil–Kisin module `𝔖{1} ⊕ 𝔖` (1.2, *Checks*), whose
  decomposition is canonical because `Hom_{G_∞}(ℤ_p, ℤ_p(1)) = 0` and `Hom_{G_∞}(ℤ_p(1), ℤ_p) = 0`;
  on the `(φ, Ĝ)`-module of `ℤ_p(1) ⊕ ℤ_p` the action of `τ` preserves it, on that of `T_π` it does
  not, since `T_π` is not split.
- Rank zero: the zero module corresponds to the zero lattice.

### 5.5 The crystalline criterion

Prove that `T̂(M̂)` is crystalline if and only if `τ(𝔐) ⊆ A^{(2)} ⊗_𝔖 𝔐` inside `M̂` (Du–Liu,
Corollary 3.3.4).

*Proof route.* Necessity is 5.2. Sufficiency: the entries of `X_τ − 1` lie in `I₊A^{(2)} ⊆ u·A^{(2)}_st`
(axiom (3) and 4.3 (c)); applying `φ`, `(τ − 1)(𝔖 ⊗_{φ,𝔖} 𝔐) ⊆ u^p R̂ ⊗_{φ,𝔖} 𝔐` (4.4 (d)). For `y ∈ D_st`
and the vector `s(y)` of 3.3 (d), `(τ − 1)s(y)` then has coefficients in `u·R_{K₀}` in the basis
`1 ⊗ e_j` of `𝒟` (`e` the basis of 5.2), because `τ(f) − f = Σ_{i≥1} N^i(f)γ_i(−t)` lies in `u·R_{K₀}`
for `f ∈ S_{K₀}`; so it has such coefficients also in the basis `s(d_j)` given by a `K₀`-basis `d_j` of
`D_st` (3.3 (d)), which differs from `1 ⊗ e_j` by a matrix over `S_{K₀}`. By 3.3 (a) the same vector is
`Σ_{i≥1} γ_i(−t) s(N^i y)`, with coefficients in `K₀⟦t⟧` in the basis `s(d_j)`. By the unique
expansion 4.4 (c) both sides vanish, and the coefficient of `t` gives `N(y) = 0`; so `N = 0` on `D_st`
and `T̂(M̂)[1/p]` is crystalline. *Needs:* 3.3; 4.3, 4.4; 5.2, 5.4; PadicHodgeTheory §3.5.

**Checks.**

- For the Kummer lattice `T_π(−1)`, `N(y₁) = y₀ ≠ 0`, and the `t`-coefficient of `(τ − 1)s(y₁)` is
  `−s(y₀) ≠ 0`, so `τ(𝔐) ⊄ A^{(2)} ⊗ 𝔐`.
- For crystalline `T`, 3.3 (a) with `N = 0` gives `τ(s(y)) = s(y)`.

### Examples

- `T_p(G)^∨` for a `p`-divisible group `G` over `𝒪_K`: a `(φ, Ĝ)`-module of height `≤ 1` satisfying
  the crystalline criterion; for the Tate module of a Tate curve, height `≤ 1` without it.

### Dependencies

Layers 1, 3 and 4; PrismaticCohomologyPartIII §§7.12, 7.21; PadicHodgeTheory §3.5; PadicPeriodRings
§§3.1–3.3, 4.1–4.3, 5.1, 5.5, 6.1–6.2, 7.1–7.3.

## Layer 6: Independence of the uniformiser

The module `𝔐(T)` depends on `(π, π♭)` through the embedding `𝔖 → A_inf`. For semistable lattices
the dependence disappears over an explicit subring of `A_inf`, compatibly with Frobenius and `G_K`,
and two lattices in the filtered `(φ, N)`-module built from `𝔐(T)` do not depend on the choice.
Throughout, `(π, π♭)` and `(π′, π′♭)` are two choices, objects attached to the second carry a prime,
and `T` is a semistable lattice with weights in `[−h, 0]`.

### 6.1 The comparison over `A_cris` does not depend on the uniformiser

Write `π♭ = ν·π′♭` with `ν ∈ (𝒪_C♭)^×`, and `log[ν] ∈ B⁺_cris` for the logarithm of PadicHodgeTheory
§0.5 on `(𝒪_C♭)^×`, which is the series `log[x]` on `1 + 𝔪_C♭` and zero on the lifts of `k̄^×`, so that
`log[π♭] = log[ν] + log[π′♭]` in `B_st`; let `S_π ⊂ A_cris` be the image of `S` under `u ↦ [π♭]`.
Define `𝒮̃_{π,π′} ⊂ B⁺_cris` as the smallest subring containing `S_π[1/p]`, `S_{π′}[1/p]` and `log[ν]`,
`𝒮_{π,π′}` the smallest containing `S_π[1/p]` and `S_{π′}[1/p]`, and `S̃_{π,π′} = 𝒮̃_{π,π′} ∩ A_inf`,
`S_{π,π′} = 𝒮_{π,π′} ∩ A_inf`. Prove (Liu 2018, §2.2, Lemma 3.1.1, Corollary 3.1.2 and Lemma 3.1.3;
Liu 2010, Lemma 3.2.2):

- (a) there is an `A_cris`-linear isomorphism `A_cris ⊗_{S_π} 𝒟_π ≅ A_cris ⊗_{S_{π′}} 𝒟_{π′}`, compatible
  with `φ`, `G_K` (3.3 (a)) and the embeddings into `T ⊗ B⁺_cris` (3.3 (b));
- (b) the matrix relating an `S_π[1/p]`-basis of `𝒟_π` to an `S_{π′}[1/p]`-basis of `𝒟_{π′}` has entries in
  `𝒮̃_{π,π′}`, and in `𝒮_{π,π′}` when `T` is crystalline;
- (c) if `a ∈ B⁺_cris` and `μ^r a ∈ A_inf` for some `r ≥ 0`, then `a ∈ A_inf`.

*Proof route.* (a): by 3.3 (d) both `s(D)` and `s′(D′)` are images of `D_st(V)`, and the bases
`exp(−log[π♭]N)ỹ` and `exp(−log[π′♭]N)ỹ` differ by `exp(−log[ν]N)`, a finite sum with coefficients in
`B⁺_cris`; for crystalline `T`, `N = 0`. (c): `x ∈ A_inf` with `φ^n(x) ∈ ker θ` for all `n` lie in `μA_inf`
(AInfCohomology §AI.0.2), and `μ` is a unit multiple of `φ(𝔱)`, the generator used in Liu's argument.
*Needs:* 3.3; AInfCohomology §AI.0.2; PadicPeriodRings §§4.1–4.3; PadicHodgeTheory §0.5.

**Checks.**

- If `π′ = π` and `π′♭ = ε^a π♭` (a change of roots only), then `ν = ε^{−a}` and `log[ν] = −a·t`; the
  two images in `T ⊗ B⁺_cris` coincide and (a) is the identity there, while any `g ∈ G_K` with
  `g(π♭) = ε^a π♭` carries the image of `𝒟_π` onto that of `𝒟_{π′}`.
- If `π = [ν̄]π′` for the Teichmüller representative `[ν̄] ∈ W(k)` of some `ν̄ ∈ k^×`, choose
  `π_n = [ν̄^{1/pⁿ}]π′_n`; then `π♭ = ν̄·π′♭` and `[π♭] = [ν̄][π′♭]`. The `W`-algebra automorphism
  `u ↦ [ν̄]u` of `W[u]` carries the kernel of `u ↦ π` onto that of `u ↦ π′`, hence Breuil's ring for `π`
  onto that for `π′` compatibly with the two embeddings into `A_cris`, so `S_π = S_{π′}` and
  `𝒮_{π,π′} = S_π[1/p]` (Liu 2018, Remark 2.2.2 (1), which asserts this for every `π/π′ ∈ W(k)^×`);
  as `ν = ν̄` is a lift of `k̄^×`, `log[ν] = 0` and `𝒮̃_{π,π′} = 𝒮_{π,π′}`.
- A unit ratio that is not a Teichmüller representative does not give this. For `K = ℚ_p`, `p` odd,
  `π′ = p` and `π = p(1 + p)`, no choice of roots gives `[π♭] = [ν̄][π′♭]` with `ν̄ ∈ k^×`, since `θ` would
  give `1 + p = [ν̄]`. Nor is `S_π = S_{π′}`: `p` and `1 + p` are independent modulo `p`-th powers in
  `ℚ_p^×`, and stay so in `F^×` for `F = ℚ_p(ζ_{p^m})` (the kernel is `H¹(Gal(F/ℚ_p), μ_p) = 0`), so by
  Kummer theory over `F` the field `ℚ_p(p^{1/p^m})` contains no `p`-th root of `1 + p`. Hence
  `π_1 ∉ K′_∞`, and some element of `G_{K′_∞}`, which fixes `S_{π′}` pointwise, moves `[π♭] ∈ S_π`.

### 6.2 Liu's compatibility theorem

Prove that, inside `T ⊗ A_inf`, `S̃_{π,π′}·𝔐_{1,π}(T) = S̃_{π,π′}·𝔐′_{1,π′}(T)` (with `𝔐₁` of 1.3 for each
choice), that `S̃_{π,π′}` may be replaced by `S_{π,π′}` when `T` is crystalline, and hence that there is
an `A_inf`-linear isomorphism `A_inf ⊗_{𝔖,ι₁} 𝔐_π(T) ≅ A_inf ⊗_{𝔖,ι′₁} 𝔐_{π′}(T)` compatible with `φ` and
`G_K` (the actions of 5.4 transported by `φ`); extend to all weights by twisting, both twists giving
`A_inf{1} = μ^{−1}(A_inf ⊗ ℤ_p(1))` (Liu 2018, Theorems 1.0.1 and 2.2.1). For crystalline `T` the
`A_inf`-statement is PrismaticCohomologyPartIII §7.24 (4), which this target refines to `S_{π,π′}`.

*Proof route.* By 6.1 (b) the bases of `𝔐_{1,π}` and `𝔐′_{1,π′}` differ by a matrix `X` over
`𝒮̃_{π,π′}`. The `(φ, Ĝ)`-comparison for `π′` (5.3 (i)) gives `φ(𝔱′)^h X` over `A_inf`, and 6.1 (c)
removes `φ(𝔱′)^h`. *Needs:* 1.3; 5.3, 5.4; 6.1; PrismaticCohomologyPartIII §7.24.

**Checks.**

- `T = ℤ_p(1)`: both sides are `A_inf{1}`, embedded as `μ^{−1}(A_inf ⊗ ℤ_p(1))` for either choice; the
  isomorphism is the identity there.
- For a change of roots only (6.1, *Checks*), an element `g ∈ G_K` with `g(π♭) = ε^aπ♭` carries
  `𝔐_{1,π}(T)` onto `𝔐′_{1,π′}(T)`, by the uniqueness of 1.1 applied to the transported choices.

### 6.3 Lattices in `D_st` and `D_dR`

Define `M_st(T) ⊂ D_st(V)` as the image of `𝔐/u𝔐` under `𝔐/u𝔐 → 𝒟/I₊𝒟 ≅ s(D) ≅ D_st(V)` (3.3 (d)), and
`M_dR(T) ⊂ D_dR(V) = (V ⊗ B_dR)^{G_K}` as the image of `𝔖 ⊗_{φ,𝔖} 𝔐` in
`𝒟/Fil¹S·𝒟 ≅ D_K ≅ D_dR(V)`, which is `φ*𝔐/E·φ*𝔐`; the last isomorphism is induced by the embedding
`K ⊗_{K₀} B_st → B_dR` of *Conventions*, which depends on `π`. Prove that `M_st(T)` is a `φ`-stable
`W(k)`-lattice in `D_st(V)`, `M_dR(T)` an `𝒪_K`-lattice in `D_dR(V)`, and that neither depends on
`(π, π♭)` (Liu 2018, §§4.1–4.2 and Proposition 4.2.1 with `K′ = K`; Gao 2023, Proposition 7.1.11, for
the lattice `φ*𝔐/Eφ*𝔐`, its statement only: the independence is Liu 2018, Proposition 4.2.1). Read in
`D_K` instead, the lattices for `π` and for a second uniformiser `π′` differ by `exp(−log(π/π′)·N)`,
`log` the logarithm of `𝒪_K^×` that vanishes on the Teichmüller lifts: the identification
`D_K ≅ D_dR(V)` for `π′` is the one for `π` composed with `exp(log(π/π′)·N)`.

*Proof route.* By 6.1 (a) the isomorphism `A_cris ⊗ 𝒟_π ≅ A_cris ⊗ 𝒟′_{π′}` is compatible with the two
identifications of `D_st(V)`, and 6.2 identifies the integral structures; reduce modulo `I₊`, and
modulo `Fil¹B⁺_dR` inside `V ⊗ B⁺_dR`, where `A_cris ⊂ B⁺_dR` does not depend on `π`. *Needs:* 3.2, 3.3;
6.1, 6.2; PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.4–5.5.

**Checks.**

- `T = ℤ_p`: `M_st = W(k) ⊂ K₀` and `M_dR = 𝒪_K ⊂ K`.
- `T = ℤ_p(−1)`: `D_st(V) = K₀·(t ⊗ ε^∨)`, with its jump at `1`; `M_dR(T) = φ*𝔐/Eφ*𝔐` is free of rank
  one over `𝒪_K`, generated by the image of `1 ⊗ e` for a basis `e` of `𝔖{−1}`.

### Examples

- For `T = T_p(G)^∨`, `S ⊗_{φ,𝔖} 𝔐 ⊂ 𝒟_𝔐` with `Fil¹` its intersection with `Fil¹𝒟_𝔐` (3.2) is the
  Breuil module of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.18 (i) attached to Kisin's module
  of `G`, and `M_dR(T)` is its reduction modulo `Fil¹S`.

### Dependencies

Layers 1, 3 and 5; AInfCohomology §AI.0.2; PrismaticCohomologyPartIII §7.24;
PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.4–5.5; PadicHodgeTheory §0.5.

## Layer 7: Logarithmic prismatic F-crystals and semistable lattices

Bhatt and Scholze identify crystalline lattices with prismatic F-crystals on `Spf 𝒪_K`
(PrismaticCohomologyPartIII §7.22). On the absolute logarithmic prismatic site of Layer 4, whose
Breuil–Kisin object has self-product `A^{(2)}_st`, the same construction classifies semistable
lattices.

### 7.1 Prismatic F-crystals on the logarithmic site

Define a **log prismatic crystal** as a finite locally free `O_Δ`-module `ℳ` on `(X, M_X)_{Δ,log}`
whose transition maps `ℳ(A) ⊗_A B → ℳ(B)` are isomorphisms, and a **log prismatic F-crystal** as a log
prismatic crystal with an isomorphism `φ_ℳ : (φ*ℳ)[1/I_Δ] ≅ ℳ[1/I_Δ]`; it is effective of height `≤ h`
when `φ_ℳ` carries `φ*ℳ` into `ℳ` with cokernel killed by `I_Δ^h`. Tensor products, duals and the twist
`O_Δ{n}` (the pullback of the Breuil–Kisin twist of PrismaticCohomologyPartIII §7.5 along the functor
forgetting log structures) are defined termwise. Du–Liu, Definition 5.0.17, defines the effective
crystals of height `≤ h`; the general notion, with poles, is the logarithmic form of the prismatic
F-crystals of PrismaticCohomologyPartIII §7.5, and the two agree after a twist: if the value at the
Breuil–Kisin log prism has pole order `≤ b`, then `ℳ ⊗ O_Δ{−b}` is effective, because that prism
covers the final object (4.6 (c)) and effectivity descends along covers. *Needs:* 4.6;
PrismaticCohomologyPartIII §§7.1, 7.4, 7.5; PrismaticCohomologyPartII §3.9.

**Checks.**

- The unit `(O_Δ, φ)` is effective of height `0`; `O_Δ{1}` is not effective, its value at the
  Breuil–Kisin log prism being `𝔖{1}`.

### 7.2 Evaluation at the Breuil–Kisin log prism

Prove that evaluation at `(𝔖, (E), ℕ)^a` and at its self-products identifies log prismatic F-crystals
with Breuil–Kisin modules `𝔐` with a `φ`-compatible descent datum
`f : 𝔐 ⊗_{𝔖,i₁} A^{(2)}_st ≅ 𝔐 ⊗_{𝔖,i₂} A^{(2)}_st` satisfying the cocycle condition over `A^{(3)}_st`, and
effective ones of height `≤ h` with effective Breuil–Kisin modules of height `≤ h` (Du–Liu, §5,
Proposition 5.0.16, Lemma 5.0.12, and the logarithmic form of Corollary 4.1.9). *Needs:* 4.6, 4.7; 7.1.

**Checks.**

- The unit corresponds to `(𝔖, φ)` with the identity descent datum.
- Pulling back along the diagonal `A^{(2)}_st → 𝔖` of 4.2, *Checks*, any descent datum becomes the
  identity of `𝔐`, by the cocycle condition.

### 7.3 The logarithmic prismatic classification

Prove that there is an equivalence of symmetric monoidal categories from log prismatic F-crystals to
semistable lattices, under which effective crystals of height `≤ h` correspond to lattices with
Hodge–Tate weights in `[−h, 0]` and `O_Δ{n}` to `ℤ_p(n)`, such that (Du–Liu, Theorem 5.0.18 and §5;
Theorem 1.1.3 of the introduction; these give the equivalence, (a) and (b), and Du–Liu do not state
(c), which is proved here):

- (a) the value of the crystal of `T` at the Breuil–Kisin log prism is `𝔐(T)`;
- (b) its descent datum over `A^{(2)}_st`, evaluated at `τ` (4.7 (d)), is the inverse of the linearised
  action of `τ` on `A^{(2)}_st ⊗ 𝔐(T)` of the `(φ, Ĝ)`-module of `T` (5.4);
- (c) for crystalline `T`, the crystal of `T` is the pullback, along the functor forgetting log
  structures, of the prismatic F-crystal of `T` of PrismaticCohomologyPartIII §7.22, its descent datum
  being the base change along `A^{(2)} → A^{(2)}_st` of the descent datum over `A^{(2)}`.

*Proof route.* Given a crystal, 7.2 gives `(𝔐, f)`; `f` defines an étale descent datum over
`A^{(2)}_st[1/E]^∧_p`, hence a `G_K`-lattice `T` with `T|_{G_∞} = T(𝔐)` (4.7 (d)), and the evaluations
`f_γ` make `A^{(2)}_st ⊗ 𝔐` a `(φ, Ĝ)`-module: axiom (2) because `ι^{(2)}_γ` equalises the two maps for
`γ ∈ H_K`, axiom (3) because both maps agree after reduction to `W(k̄)` (Du–Liu, Lemma 4.3.3 and §4.3);
so `T` is semistable by 5.3. Full faithfulness: 1.1 and 4.5 (b). Essential surjectivity: for a
semistable `T`, 5.2 and 5.4 give the `G_K`-action on `A^{(2)}_st·𝔐₀(T)`; the inverse of the
linearisation of `τ` is a descent datum over `A^{(2)}_st` by 4.7 (c)–(d), with the cocycle condition
checked after the faithful evaluations of 4.5 (b). (c): both crystals have value `𝔐(T)` (1.4) and
descent data inducing the same `τ`-action (5.2, crystalline case). *Needs:* 1.1, 1.4; 4.5–4.7; 5.2–5.4;
7.1, 7.2; PrismaticCohomologyPartIII §§7.12, 7.21, 7.22.

**Checks.**

- `T_π` is semistable and not crystalline, so it corresponds to a log prismatic F-crystal that is not
  the pullback of any prismatic F-crystal on `Spf 𝒪_K` (by §7.22 and (c)).
- A ramified character of finite order is not semistable over `K` and corresponds to no log prismatic
  F-crystal, as in PrismaticCohomologyPartIII §7.21, *Checks*.

### Examples

- The Kummer lattice `T_π`: its log prismatic F-crystal has value `𝔖{1} ⊕ 𝔖` at the Breuil–Kisin log
  prism (1.2, *Checks*) and a descent datum over `A^{(2)}_st` that does not come from `A^{(2)}`.

### Dependencies

Layers 1, 4 and 5; PrismaticCohomologyPartII §3.9; PrismaticCohomologyPartIII §§7.1, 7.4, 7.5, 7.12,
7.21, 7.22.

## Downstream consumers

- **CrystallineRepresentationsAndKisinModules.** Its module `M(L)` and value-field module `N(L)`
  (§5.6) play the parts of `M₀(L)` and `𝔐₀(L)` on the Kummer chart of a uniformiser (§7.6), with
  `Γ = Γ′ = G_K` and a lattice `L` with continuous crystalline action. Identifying them is a statement
  about that roadmap's objects and belongs there. Its inputs from here are 2.2 (c), applied with the forms
  of its §5.9 (a), which are the `G_K`-equivariant maps `L → B_dR`, and 2.1 (a), whose hypotheses its
  §5.8 (c), (i) supply together with the `G_∞`-invariance of `N(L)`. Once the identification is made,
  1.2 contains its §5.8 (h) inclusion `E^{a(L)}φ(N(L)) ⊆ N(L)` (weights in `[−a, a]`) and adds the reverse
  inclusion `E^{a(L)}N(L) ⊆ 𝔖·φ(N(L))`. Its Hodge–Tate jumps are minus the weights used here: `ℤ_p(1)`
  has the single jump `−1` there, and jumps in `[−a, b]` are weights in `[−b, a]`.
- **SelmerBoundsForAnticyclotomicTwists** uses localised value-field modules built the same way
  (its §3.3a).
- Roadmaps that cite FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.13 for lattices in semistable
  representations (AutomorphicGaloisRepresentations, HeckeStacksAndLocalShtukas,
  HilbertModularVarietiesAndShimuraCurves) can take covariant, all-weight statements from Layer 1 and
  the Galois refinements from Layers 5 and 7.

## Scope and ownership

**Owned here.** Layers 1–7 above:

- the notion of a lattice of finite `E`-height in every weight and the Breuil–Kisin module of a
  semistable lattice, covariant, in every weight, with exact pole and zero orders, its embeddings `𝔐₀`,
  `𝔐₁` and the dictionary of normalisations (Layer 1);
- the recognition criteria over `𝔖` and over `A_inf` (Layer 2);
- the filtered `(φ, N)`-modules over `S_{K₀}` attached to Kisin modules, Breuil's full faithfulness
  and recovery theorem, and the monodromy formula for the `G_K`-action on `A_cris ⊗ 𝒟` (Layer 3);
- the rings `A^{(2)}_max`, `A^{(2)}_st`, `A^{(2)}_st,max`, `R_{K₀}`, `R̂`, their embeddings into `A_inf`, the
  strict absolute logarithmic prismatic site of `𝒪_K`, the logarithmic self-products of the
  Breuil–Kisin log prism and descent of étale `φ`-modules over them (Layer 4);
- `(φ, Ĝ)`-modules, their classification theorem and crystalline criterion (Layer 5);
- the independence of the uniformiser for semistable lattices (Layer 6);
- log prismatic F-crystals and their classification of semistable lattices (Layer 7).

**Stated by other roadmaps and used above.**

- The full faithfulness of the étale realisation `𝔐 ↦ T(𝔐)` on Breuil–Kisin modules, poles allowed,
  and its identification with Fontaine's functor: PrismaticCohomologyPartIII §§7.23 (2)–(3) and
  7.25 (1)–(2). 1.1 defines `𝔐(T)` through it and does not restate it.
- Kisin's contravariant lattice of finite `E`-height of a semistable representation with weights in
  `[0, h]`: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.13 (b); 1.2 (b) is its covariant reading,
  and 1.2 adds every weight and the exact orders. The uniqueness of an `𝔖`-lattice of finite `E`-height
  inside an étale `φ`-module: §R07.4.12 (1); 2.1 is the recognition inside `W(C♭) ⊗ T`, which adds the
  Galois condition (i) and the non-effective case. The crystalline functor and its `A_inf[1/μ]`
  comparison: §R07.4.16; 1.2 (a) and 1.3 extend them to semistable lattices.
- Kisin modules, Fontaine's equivalence, Kisin's finite-height and full-faithfulness theorems,
  Breuil–Kisin modules with torsion and the twist `𝔖{1}`: FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §§R07.4.1–R07.4.16. The ring `S` with `Fil¹S`, `φ₁` and `N` is that of §R07.4.1, for every `K` of
  *Conventions*; the ideals `Fil^{k−1}S` for `k ≤ p` and `Â_st` with its filtration are stated there for
  finite `K/ℚ_p` (§R07.4.31). Breuil's `S`-modules of Kisin modules of height `≤ 1`: §R07.4.18.
  Strongly divisible modules in weight two with tame descent data: §§R07.4.31–R07.4.35. Wach and
  Kisin–Ren modules: §R07.4.26.
- F-crystals over a prism, Laurent F-crystals, the Breuil–Kisin and `A_inf` prisms with the Čech nerve
  `𝔖^{(•)}` (so `A^{(2)} = 𝔖^{(1)}` and `A^{(3)} = 𝔖^{(2)}`), the crystalline prismatic equivalence and the
  crystalline independence of the uniformiser over `A_inf`: PrismaticCohomologyPartIII §§7.4–7.25, in
  particular §7.22 (which Layer 7 generalises) and §7.24 (4) (which 6.2 refines to the ring `S_{π,π′}`).
- Log prisms and the integral and saturated absolute log prismatic sites: PrismaticCohomologyPartIV
  §§8.7, 8.20; Layer 4 uses the strict variant of §8.20 with the strict flat topology. Laurent
  F-crystals on the absolute saturated log prismatic site and `p`-Kummer local systems:
  PrismaticCohomologyPartIV §§8.73–8.74, which for `(Spf 𝒪_K, ℕ)` give `G_K`-lattices of the same kind
  as 4.7 (d); 4.7 (d) is proved above from 4.5 and 4.7 (b)–(c) on the strict site, without the
  comparison of the two sites and the log diamond generic fibre that deducing it from §8.74 would need.
- Breuil–Kisin–Fargues modules and Fargues' classification: AInfCohomology §§AI.2.1–AI.2.3.
- Filtered `(φ, N)`-modules, weak admissibility and the semistable equivalence:
  PadicLocalLanglandsForGL2Qp §0.2 and PadicHodgeTheory §§3.4–3.5. Breuil's ring `Â_st` and `B̂⁺_st`:
  PadicHodgeTheory §0.6, asked for every `K` of *Conventions* by gap:breuil-ast-general-K. Period rings
  and period functors: PadicPeriodRings §§1.1–1.2, 3.1–3.3, 4.1–4.3, 5.1, 5.5, 6.1–6.2, 7.1–7.3.
- `(φ, Γ)`-modules: PhiGammaModulesAndIwasawaCohomology.

**Outside this roadmap.** Each of the following rests on theory that nothing above needs.

- Gao's Breuil–Kisin `G_K`-modules and the classification of representations of finite `E`-height
  (Gao 2023, Theorem 6.2.4), Gee's theorem that a lattice of finite `E`-height for every choice of
  `(π, π♭)` is semistable (Gao 2023, Theorem 7.3.1), and Gao's crystalline and de Rham criteria
  (Propositions 7.1.10–7.1.11): they rest on overconvergent `(φ, τ)`-modules and locally analytic
  vectors.
- Breuil's strongly divisible `S`-lattices in weights `≤ p − 2` and Liu's proof of Breuil's conjecture
  (Liu 2008, Theorem 2.3.5): they rest on Breuil's theory of torsion filtered `φ`-modules over `S` and on
  Caruso's duality.
- Liu's recovery of the Wach module from the `(φ, Ĝ)`-module (Liu 2018, Theorem 1.0.2): it concerns Wach
  modules over the cyclotomic tower (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26), which
  nothing above uses.
- Relative bases, imperfect residue fields and other Frobenius lifts: Brinon–Trihan (Corollary 4.18),
  Kim (Corollary 6.3.1), Gao's imperfect-residue-field theory (Theorem 4.4.4), Liu–Moon (Theorem 1.2),
  Du–Liu–Moon–Shimizu (Theorem 3.29) and Cais–Liu (Theorem 1.0.2); they rest on relative period rings
  and Frobenius lifts other than `u ↦ u^p`.
- Torsion `(φ, Ĝ)`-modules and limits of torsion representations: they rest on torsion Kisin modules
  with Galois action, which the integral classification above does not use.

## Exact supplier contracts

### From Mathlib (pinned at `1b1ccf4`)

- `PreTilt` (`RingTheory/Perfection.lean`), `WittVector.fontaineTheta`
  (`RingTheory/Perfectoid/FontaineTheta.lean`): `𝒪_C♭`, `A_inf = W(𝒪_C♭)` and `θ`.
- `WittVector.teichmuller` (`RingTheory/WittVector/Teichmuller.lean`) and `WittVector.frobenius`
  (`RingTheory/WittVector/Frobenius.lean`): the elements `[π♭]`, `[ε]` and the Frobenius of `A_inf`.
- `BDeRhamPlus`, `BDeRham` (`RingTheory/Perfectoid/BDeRham.lean`): `B⁺_dR` is the `ker θ`-adic
  completion of `A_inf[1/p]` and `B_dR` its localisation at the generators of `ker θ`; for `R = 𝒪_C`
  these are the classical rings. Mathlib gives them no topology and no Galois action; both come from
  PadicPeriodRings §§3.1–3.3 for every `K` of this roadmap’s *Conventions*, with its §2.1
  comparison whenever a valued embedding `K → ℂ_p` is specified.
- `PowerSeries`, `WittVector`, `Polynomial.IsEisensteinAt`: `𝔖 = W(k)⟦u⟧` and the Eisenstein polynomial.

### From Tau Ceti (pinned at `2fd255d`)

Nothing: the pinned Tau Ceti has no Breuil–Kisin, Kisin or `(φ, Ĝ)`-module material.

### From TauCetiRoadmap.FiniteFlatGroupsAndIntegralPadicHodgeTheory

- *Conventions* (Hodge–Tate weights, Breuil–Kisin conventions).
- §R07.4.1 (`𝔖`, `𝒪_ℰ`, `𝔖^ur`, `𝒪`, `λ`, `S` with `Fil¹S`, `φ₁`, the monodromy ideal and `N(u) = −u`),
  §R07.4.2 (Kisin modules of finite `E`-height), §R07.4.5 (Fontaine's equivalence over `𝒪_ℰ`),
  §R07.4.6 (Kisin's `(φ, N_∇)`-modules, the cokernel formula and the comparison `ξ` of Kisin's
  Lemma 1.2.6), §R07.4.10, §R07.4.11 (full faithfulness and Kisin's Lemma 2.1.10), §R07.4.12,
  §R07.4.13 (semistable representations have finite `E`-height), §R07.4.15 (the twist `𝔖{1}`),
  §R07.4.16 (the maps `ι₀, ι₁` and the crystalline functor), §R07.4.18 (Breuil modules of Kisin
  modules of height `≤ 1`), §R07.4.19, §R07.4.21, §R07.4.31 (for finite `K/ℚ_p`: `Fil^{k−1}S`,
  `φ_{k−1}`, `Â_st` with its `G_K`-action, Frobenius, monodromy and filtration), §R07.3.1.
- Assumed of §R07.4.15: the Frobenius of `𝔖{1}` has a simple pole along `E`, as its construction from
  the divided conormal transitions gives, as §R07.4.16 (*Checks*) and AInfCohomology §AI.7 use, and as
  *Conventions* pins.
- What FiniteFlatGroupsAndIntegralPadicHodgeTheory must provide (gap:bk-twist-frobenius-pole):
  §R07.4.15 must state the Frobenius of `𝔖{1}` in a basis as `x ↦ c_E E^{−1} φ(x)`, a simple pole along
  `E`. Needed first by 1.2.

### From TauCetiRoadmap.PrismaticCohomologyPartIII

- §§7.1, 7.4, 7.5 (crystals, F-crystals over a prism and on a formal scheme, `O_Δ{n}`), §§7.6, 7.8
  (Laurent F-crystals, invariance under perfection, `ℤ_p`-lattices of `G_K`), §7.12 (the Breuil–Kisin and
  `A_inf` prisms, the Čech nerve `𝔖^{(•)}`, evaluation and descent), §§7.13–7.14 (Fargues' functor, de Rham
  lattices of crystalline lattices), §§7.21–7.22 (the prismatic F-crystal of a crystalline lattice and
  the crystalline equivalence), §7.24 (4) (dependence on the uniformiser over `A_inf`).
- §7.23 (2)–(3): `Vect^φ(𝔖) → Vect^φ(𝒪_ℰ)` is fully faithful on all Breuil–Kisin modules, poles allowed,
  and `Vect^φ(𝒪_ℰ)` is equivalent to `ℤ_p`-lattices with continuous `G_∞`-action. §7.25 (1)–(3): through
  `ι₀ = ι_K`, this étale realisation is Fontaine's covariant functor, Kisin's `V_𝔖(𝔐)` is its dual,
  every Breuil–Kisin module becomes effective after multiplying its Frobenius by a power of `E`, and on
  crystalline lattices the value at the Breuil–Kisin prism is Kisin's module. 1.1 rests on these
  statements as written.

### From TauCetiRoadmap.PrismaticCohomologyPartIV

- §8.0a (exactification of a surjection of integral monoids), §8.7 (log prisms and prelog prisms, the
  associated log prism), §8.20 (the absolute log prismatic site and its strict variant; the covering
  property of the Breuil–Kisin log prism).

### From TauCetiRoadmap.AInfCohomology

- §AI.0.2 (`⋂_r (μ/φ^{−r}(μ))A_inf = μA_inf`), §AI.2.2 (Breuil–Kisin–Fargues modules, lattice pairs,
  étale realisation and the `A_inf[1/μ]` comparison), §AI.2.3 (Fargues' classification and its full
  faithfulness), §AI.7.1 (flatness of `𝔖 → A_inf`).

### From TauCetiRoadmap.PrismaticCohomology and PrismaticCohomologyPartII

- PrismaticCohomology §0.62 (factors of distinguished elements), §§0.73, 0.76 (prisms, the Breuil–Kisin prism);
  PrismaticCohomologyPartII §3.9 (the Breuil–Kisin twist of a prism).

### From TauCetiRoadmap.PadicPeriodRings, PadicHodgeTheory and PadicLocalLanglandsForGL2Qp

- PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.5, 6.1–6.2, 7.1–7.3 (`B⁺_dR`, `A_cris`, `B⁺_cris`,
  `B_st`, `D_st`, `D_dR`, the semistable and crystalline comparison-isomorphism predicates);
  from §§5.4–5.5 also the embedding `K ⊗_{K₀} B_st → B_dR` for a chosen branch
  of the logarithm, used here with `log π = 0` (*Conventions*), and its change under a change of branch.
- PadicHodgeTheory §0.5 (`A_max`, `B_st` and its absolute monodromy, the logarithm on `(𝒪_C♭)^×` used
  in 6.1), §0.6 (Breuil's ring, the inverse limit `A_cris⟨X⟩^∧` with `g`, `φ` and `N_π`, and `B̂⁺_st`,
  its `G_K`-invariants, `B⁺_st` as the union of the kernels of the powers of `N`, and the normalisation
  `N = −N_π/e`), §§3.4–3.5 (filtered `(φ, N)`-modules and the semistable classification).
- What PadicHodgeTheory must provide (gap:breuil-ast-general-K): Breuil's ring `Â_st = A_cris⟨X⟩^∧`
  with `g(X) = [ε(g)](1 + X) − 1`, `φ(X) = (1 + X)^p − 1`, `N_π(X) = 1 + X`, the `S`-algebra structure
  `u ↦ [π♭](1 + X)^{−1}`, the filtration generated by the `Fil^a A_cris·γ_b(X)` with `a + b ≥ r`, and
  `B̂⁺_st = Â_st[1/p]` with `B⁺_st` the union of the kernels of the powers of `N`, for every complete
  discretely valued `K` of characteristic `0` with perfect residue field, not only finite `K/ℚ_p`
  (§0.6). Needed by 3.1 and 3.3.
- PadicLocalLanglandsForGL2Qp §0.2 (the carrier of filtered `(φ, N)`-modules and weak admissibility).

## References

- [BMS2018] B. Bhatt, M. Morrow, P. Scholze, *Integral p-adic Hodge theory*, Publ. Math. IHÉS 128
  (2018), 219–397; arXiv:1602.03148v3. Cited: Lemma 3.23; Theorem 4.4 and its proof; Remark 4.5;
  Lemma 4.26; Remark 4.29; Proposition 4.32; Proposition 4.34.
- [BhattScholze2023] B. Bhatt, P. Scholze, *Prismatic F-crystals and crystalline Galois
  representations*, arXiv:2106.14735v2. Cited: Proposition 5.3; Theorem 7.2.
- [Breuil1997] C. Breuil, *Représentations p-adiques semi-stables et transversalité de Griffiths*,
  Math. Ann. 307 (1997), 191–224. Cited: §6, Proposition 6.2.1.1.
- [Breuil1998] C. Breuil, *Construction de représentations p-adiques semi-stables*, Ann. Sci. ÉNS (4)
  31 (1998), 281–327. Cited: Proposition 4.1.1.2 and its proof (the case `K = K₀`).
- [DuLiu2026] H. Du, T. Liu, *A prismatic approach to (φ, Ĝ)-modules and F-crystals*, J. Eur. Math.
  Soc. 28 (2026); arXiv:2107.12240v3. Cited: §§2–5, Definitions 2.2.1, 3.3.2, 4.2.1, 5.0.6, 5.0.17;
  Lemmas 2.2.2–2.2.3, 2.2.10, 2.3.2, 2.3.4, 2.4.4, 3.2.3, 3.3.1, 4.2.6–4.2.8, 4.3.3, 5.0.10–5.0.13;
  Remarks 2.2.4, 2.4.2; Example 5.0.9; Propositions 2.2.8, 2.2.13, 2.3.1, 2.4.3, 3.2.2, 4.3.1, 5.0.8,
  5.0.16; Corollaries 2.2.9, 2.4.5, 3.3.4, 4.1.9; Theorems 1.1.3, 3.2.1, 3.3.3, 4.2.11, 5.0.14, 5.0.18.
- [Gao2023] H. Gao, *Breuil–Kisin modules and integral p-adic Hodge theory*, J. Eur. Math. Soc. 25
  (2023), 3979–4032; arXiv:1905.08555v6. Cited: §1.4.6, Definitions 1.1.5, 1.1.15, Remark 1.1.6,
  Theorem 1.1.11, §7.1, Proposition 7.1.11; and, for what lies outside this roadmap, Theorem 6.2.4,
  Propositions 7.1.10–7.1.11, Theorem 7.3.1.
- [Kisin2006] M. Kisin, *Crystalline representations and F-crystals*, Progr. Math. 253 (2006),
  459–496 (author's version). Cited: (1.1.1); Lemmas 1.2.2, 1.2.6, 2.1.10, 2.1.15; Propositions 2.1.5,
  2.1.12.
- [Liu2007] T. Liu, *Torsion p-adic Galois representations and a conjecture of Fontaine*, Ann. Sci. ÉNS
  40 (2007), 633–674. Cited, through Liu 2010: Lemmas 7.1.2, 7.1.3, 7.3.1.
- [Liu2008] T. Liu, *On lattices in semi-stable representations: a proof of a conjecture of Breuil*,
  Compos. Math. 144 (2008), 61–88 (author's version). Cited: §2.2, Theorem 2.2.1, (3.1.1),
  Proposition 3.2.1, Lemma 3.2.2, Corollary 3.2.3, §3.4, Lemma 3.4.3, Lemma 5.1.1, Lemma 5.2.1,
  Corollary 5.2.2; and, for what lies outside this roadmap, Theorem 2.3.5.
- [Liu2010] T. Liu, *A note on lattices in semi-stable representations*, Math. Ann. 346 (2010), 117–138
  (author's version). Cited: Theorem 2.1.1; §2.2, Lemma 2.2.1, Remark 2.2.2, Definition 2.2.3;
  Theorem 2.3.1; Lemmas 3.1.1, 3.1.2, 3.2.2; Proposition 3.1.3; §3.1; (3.2.1); §4.1; Example 4.2.1;
  Theorem 4.2.2; §§4.2–4.3.
- [Liu2018] T. Liu, *Compatibility of Kisin modules for different uniformizers*, J. reine angew. Math.
  740 (2018), 1–24; arXiv:1302.1888v1. Cited: Theorems 1.0.1, 1.0.2, 2.2.1, 2.3.2; §2.2, Remark 2.2.2;
  §2.3, (2.3.1); Lemmas 3.1.1, 3.1.3; Corollary 3.1.2; (3.1.2); §§4.1–4.2, Proposition 4.2.1.
- Works on relative bases, imperfect residue fields and other Frobenius lifts, named in *Scope and
  ownership* as outside this roadmap: [BrinonTrihan2008] O. Brinon, F. Trihan, *Représentations
  cristallines et F-cristaux : le cas d'un corps résiduel imparfait*, Rend. Sem. Mat. Univ. Padova 119
  (2008), 141–172, Corollary 4.18; [Kim2015] W. Kim, *The relative Breuil–Kisin classification of
  p-divisible groups and finite flat group schemes*, arXiv:1201.0121v4, Corollary 6.3.1;
  [GaoImperfect] H. Gao, *Integral p-adic Hodge theory in the imperfect residue field case*,
  arXiv:2007.06879v2, Theorem 4.4.4; [LiuMoon2020] T. Liu, Y. S. Moon, *Relative crystalline
  representations and p-divisible groups in the small ramification case*, Algebra Number Theory 14
  (2020), 2773–2789, Theorem 1.2; [DuLiuMoonShimizu2024] H. Du, T. Liu, Y. S. Moon, K. Shimizu,
  *Completed prismatic F-crystals and crystalline ℤ_p-local systems*, arXiv:2203.03444v2,
  Theorem 3.29; [CaisLiu2016] B. Cais, T. Liu, *On F-crystalline representations*, Doc. Math. 21
  (2016); arXiv:1502.01604v1, Theorem 1.0.2.
