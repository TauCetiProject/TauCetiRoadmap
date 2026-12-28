# Roadmap: quantum groups at roots of unity and their fusion categories

**Summary.** Let `G` be a root datum of finite type in the sense of Lusztig: free abelian
groups `X` and `Y` of finite rank in perfect duality, with simple roots `αᵢ ∈ X` and simple
coroots `hᵢ ∈ Y` whose Cartan matrix is of finite type. Equivalently, `G` is the root datum of a
split connected reductive group, and we use the same letter for that group. This covers `SL_n`,
`GL_n`, `PGL_n`, the adjoint and intermediate forms, and tori. Let `k` be a field and `q ∈ kˣ` a
root of unity, with `q ≠ ±1` when `k` has characteristic zero. The finite-dimensional type-1
modules over Lusztig's divided-power quantum group `U_q(G)` form a braided, pivotal category
`Rep_q(G)`, not semisimple in general. This roadmap builds that category and,
inside it, the tilting modules: the modules with both a Weyl and a dual Weyl filtration. They are
closed under tensor product. The quotient of the tilting modules by the negligible morphisms is a
spherical braided semisimple category `C(G, q, s)`, where `s` is a chosen root of `q` used to
define the braiding. When the order of `q²` satisfies Sawin's bound on each simple factor (below)
and either `k` has characteristic zero or `q² ≠ 1` in characteristic `p` (the mixed case), and
when `q = ±1` and the characteristic of `k` is at least the Coxeter number of each simple factor,
it is a fusion category exactly when `G` is semisimple.

The headline theorems are these. For every root of unity, the simple objects of `C(G, q, s)` are
the indecomposable tilting modules of nonzero quantum dimension. When the order of `q²` is at
least the bound of Sawin on each simple factor (equivalently, when `0` lies in the level-`ℓ`
alcove), they are indexed by the dominant weights in that alcove, in characteristic zero and in
the mixed case alike; in the mixed case the argument follows Andersen's sketch. On each
simple factor the alcove is cut out by the highest root or by the highest short root, according to
whether the lacing number divides `ℓ`; the central directions of `X` are unconstrained, so for
`GL_n` the alcove is `{λ₁ ≥ ⋯ ≥ λ_n, λ₁ − λ_n ≤ ℓ − n}`. Their quantum dimensions are the values of
the quantum Weyl dimension formula. In characteristic zero, and at `q = ±1` in characteristic `p`,
the fusion rules are given by the Kac–Walton formula, an alternating sum of classical tensor
multiplicities over the affine Weyl group. Along the way the roadmap builds the generic-`q` theory
it needs (simplicity of Weyl modules and complete reducibility, from KacMoody, Part II). It proves that the integral form
`V_A(λ₁) ⊗_A ⋯ ⊗_A V_A(λ_r)` over `A = ℤ[v, v⁻¹]` has a filtration by `A`-direct summands with
Weyl-lattice subquotients, by Lusztig's canonical bases and based modules, so that by base change
tensor products of Weyl modules have Weyl filtrations over every field and at every `q`. It proves
the strong linkage principle for every field and every root of unity, including `q² ≠ 1` in
characteristic `p`, through quantum induction and Kempf vanishing. It compares the semisimple
rank-one cases `SL₂`, `PGL₂` and `GL₂` with Temperley–Lieb.

Everything is stated once, per root datum. A change of root datum (1.7) identifies `Rep_q(G)`
with the full monoidal subcategory of `Rep_q(G̃)` on the modules with weights in `X`, for any
datum `G̃` with the same roots and coroots and a larger weight lattice; in particular every
`Rep_q(G)` sits inside `Rep_q` of a simply connected semisimple datum times a torus. Several
routes (linkage, the `z_V` scalars) are proved there and transported back.

The construction is uniform in the parameter: Layers 1, 2, 4–6 and 8, the general theorem 9.1
and the Temperley–Lieb comparisons of 10.2–10.3 hold for every field `k` and every `q ∈ kˣ`,
including `q = ±1`, and Layer 7 for every root of unity in every characteristic, because
everything is built from Lusztig's integral form `U_A` and its specializations. At `q = 1`, `U_k` modulo the `K_y − 1` is the hyperalgebra `Dist(G)` of the split
reductive group `G` with this root datum (QuantumEnvelopingAlgebras 3.3, ReductiveGroups §9C), and
its type-1 modules are the representations of `G` (1.8, from the integration equivalence of
ReductiveGroups §10A.2 and QuantumEnvelopingAlgebras 3.3 and 4.2). So `Tilt_1(G)` is the
category of tilting modules for the algebraic group `G`, all of `Rep(G)` in characteristic zero,
and its semisimplification in characteristic `p` at least the Coxeter number of every simple
factor is the Verlinde category of `G`. At `q = −1` the sign comparison of
QuantumEnvelopingAlgebras 5.3 identifies `Rep_(−1)(G)` with `Rep_1(G)` as a `k`-linear category
(1.6), though not as a monoidal one. In semisimple rank one, 10.2 gives
`Karoubi (Mat_ TL(k, −[2]_q)) ≌ Tilt_q(SL₂)` for every `q ∈ kˣ`, and 10.3 identifies
`Tilt_q(PGL₂)` with its even part and `Tilt_q(GL₂)` with its parity-matched `ℤ`-graded objects.
At `q = ±1`, 10.4–10.7 derive from them, over every field, the Rumer–Teller–Weyl basis and the
equivalences of the Temperley–Lieb envelopes (at `δ = ∓2`, determinant-graded, and even) with the
tilting modules of the algebraic groups `SL₂`, `GL₂` and `PGL₂`, and in characteristic zero with
all of `Rep(SL₂)` (twisted by the sign 3-cocycle of its centre at `δ = 2`), `Rep(GL₂)` and
`Rep(PGL₂)`, with the Jones–Wenzl projections as symmetrizers and the Clebsch–Gordan rule.

The algebra comes from QuantumEnvelopingAlgebras, which works with a full root datum throughout
(its 0.1): the generic quantum group, its Hopf structure,
its integral form `U_A`, PBW bases, braid automorphisms and Weyl lattices. The categorical
vocabulary, pivotal and spherical structures, traces and the fusion-category hypotheses, comes from
PivotalSpherical, and the quotient machinery, tensor ideals and monoidal quotients, from
TemperleyLieb Layer 7. The crystal and global bases behind the canonical bases of Layer 5, with
Saito's PBW theorem, come from KacMoody, Part II, as do Lusztig's quasi-R-matrix over `ℚ(v)`, the
bar involution of the modified form, based modules and the canonical bases of tensor products of
the modules `V(λ)`, which Layers 2, 5 and 6 consume in finite type. ReductiveGroups supplies the
hyperalgebra, the identification of its modules with representations of `G`, and the classical
highest-weight theory used at `q = ±1`. Tau Ceti's root-system library supplies the affine Weyl
group and its alcoves, and its Lie-theory library the Weyl character and dimension formulas.
Specific examples of the fusion categories are not computed here.

Layer 0 is alcove combinatorics. Layers 1 and 2 build the module category with its braiding and
twist over any field, for every root datum, with the change of datum in 1.7. Layer 3 treats generic `q`. Layers 4 to 6 prove that tensor products of Weyl
modules are Weyl-filtered: elementarily when `X⁺` is generated by minuscule weights and
characters, as for `GL_n` and `SL_n` (Layer 4), and in general through canonical
bases (Layer 5) and based modules over `ℤ[v, v⁻¹]`, specialized to every field (Layer 6). Layer 7
is quantum induction and the strong linkage principle, Layer 8 the tilting
modules, and Layer 9 the semisimplification, the alcove description and the Kac–Walton formula.
Layer 10 instantiates everything in semisimple rank one, compares `SL₂`, `PGL₂` and `GL₂` with
Temperley–Lieb at every `q`, and derives the classical comparisons at `q = ±1` as corollaries.

Suggested home: `TauCeti/QuantumGroups/RootOfUnity/`.

## How to read the build

Each layer has numbered subsections `k.n` in dependency order, each with its *Needs:* clause,
followed by Checks where they earn their place, and the layer's Dependencies.

The work is sequenced in three milestones.

- **Milestone A (semisimple rank one, no canonical bases):** Layers 0–4 with 1.7, then Layers
  7–10, for the data `SL₂`, `PGL₂` and `GL₂`.
  This needs QuantumEnvelopingAlgebras Layers 0, 1, 3 and 4 in rank one only, with 5.3's sign
  comparison and 1.8 (from ReductiveGroups §10A.2) for `q = ±1`, and KacMoodyPartII §7.5 for the
  quasi-R-matrix of 2.1, which uses no crystal bases. In rank one, 7.1 is a direct
  computation with `H^•_q` of `B_k(sl₂)` and needs no crystal bases. 10.4–10.7 then need only
  10.2, 10.3, 1.8 and TemperleyLieb's evaluation functors (its §§8.4–8.6).
- **Milestone B (type `A`, no canonical bases):** the same route for `SL_n`, `GL_n` and, through
  1.7, `PGL_n` and the intermediate forms, with 4.1's reduction to generators of `X⁺`.
- **Milestone C (all types):** Layers 5 and 6, then Layers 7–9 in general. Layer 5 takes the PBW lattices,
  the canonical basis and its compatibility with Weyl lattices from KacMoody, Part II, and Layers
  5 and 6 take `ψ` on `U̇_A` and `V_A(λ)`, the relation of `Θ` with `ψ`, based modules and the
  based modules `V(λ₁) ⊗ ⋯ ⊗ V(λ_r)` from its Layer 7, so their own work is `ψ` on `U_A` and
  `U_A^±`, the comparison of Lusztig's form with `p`, the transport of `𝐁` to `U⁺`, the based
  tensor product of two finite-dimensional based modules, the filtration theorem and base change.
  Within Layer 6 the long pole is the filtration theorem (6.3), and within Layer 7 Kempf vanishing
  (7.1).

Layers 5–6 depend only on Layers 1–3 here, QuantumEnvelopingAlgebras Layers 1–4 and 5.3, and
KacMoodyPartII §§0.1, 1.3, 5.2, 5.4–5.6, 6.3–6.4, 7.1–7.5 and 7.8, so they can proceed in parallel
with Layers 7–9. Layer 7 depends on Layers 0–3 and KacMoodyPartII §§2.2, 3.2, 5.5 and 6.4, not on
Layers 4–6. The general theorem 9.1 depends only on PivotalSpherical and
TemperleyLieb Layer 7.

`Suggested.lean` suggests Lean forms for some targets. It models one simple factor with an
arbitrary weight lattice `ℤΦ ⊆ X ⊆ P` (the full datum of QuantumEnvelopingAlgebras 0.1 is not at
the pins). It gives real definitions for the data of Layer 0 (the alcove `C_ℓ`, Sawin's bound, the walls and translations of `W_ℓ`, and `d_λ`), for
the strong linkage relation `↑` of 7.2 and for the Kac–Walton numbers. It states the alcove and dimension facts of 0.3–0.4, that `μ ↑ λ` puts `μ` in the
`W_ℓ`-dot orbit of `λ` (7.2), the general theorem 9.1 for an abstract category with the hypotheses named
there, and the rank-one fusion rules of 10.1. The headline of 9.3–9.5, with the twist of 2.3, appears as
the existence of a fusion category with simple classes `C_ℓ`, dimensions `d_λ(q)`, twists
`q^((λ, λ+2ρ))` and Kac–Walton fusion rules. Statements about `Rep_q(G)` and `Tilt_q(G)`
themselves wait for the integral form `U_A`. Five classical corollaries of 10.4–10.5, whose
statements need no `U_A`, are stated on Tau Ceti's spin model and binary forms: the Temperley–Lieb
algebra at `δ = −2` acts faithfully on `(k²)^⊗n` over every field, with image the commutant of the
diagonal action of `SL₂(k)` over every infinite field; and in characteristic zero the Jones–Wenzl
projection acts as the symmetrizer, the Clebsch–Gordan rule holds in `Rep(SL₂)`, and every simple
object of `Rep(SL₂)` is isomorphic to the binary forms of exactly one degree.

## Conventions

- **Datum.** `G = (X, Y, (αᵢ), (hᵢ))` is a root datum of finite type (Lusztig 1993, Chapter 2, restated as McGerty, Definition 2.1): a
  QuantumEnvelopingAlgebras 0.1 `CartanDatum` whose Cartan matrix, in its row convention
  `aᵢⱼ = ⟨αⱼ, hᵢ⟩`, is of finite type. `X` and `Y` are full lattices; neither is replaced by the
  root or coroot lattice, and the Cartan matrix may be decomposable. It is the root datum of the
  split connected reductive group of ReductiveGroups §9B, also written `G`.
  - `I = I₁ ⊔ ⋯ ⊔ I_r` is the decomposition into connected components of the Dynkin diagram, the
    simple factors. `G` is semisimple when the `αᵢ` span `X_ℚ`, and simply connected
    semisimple when moreover the `hᵢ` are a basis of `Y` (`X = P`, `Y = Q^∨`).
  - The symmetrizer is normalized on each simple factor, `dᵢ = 1` on its short simple roots
    (QuantumEnvelopingAlgebras 5.1's `d_norm`).
  - The lacing number of a simple factor `I_c` is `m_c = max_(i ∈ I_c) dᵢ ∈ {1, 2, 3}`.
  - `X⁺ = {λ ∈ X : ⟨λ, hᵢ⟩ ≥ 0}`. The characters `X^W = {λ : ⟨λ, hᵢ⟩ = 0 for all i}` form a
    subgroup of `X⁺`, of rank `rank X − |I|`.
  - Examples: `SL₂` (`X = ℤω`, `α = 2ω`, `Y = ℤh`), `PGL₂` (`X = ℤα`, `Y = ℤϖ`, `h = 2ϖ`),
    `GL_n` (`X = Y = ℤⁿ`, `αᵢ = εᵢ − εᵢ₊₁`, `hᵢ = εᵢ* − εᵢ₊₁*`), the checks of
    QuantumEnvelopingAlgebras 0.1.
- **Form.** `(−,−)` is a `W`-invariant symmetric bilinear form on `X_ℚ` with
  `(αᵢ, x) = dᵢ⟨x, hᵢ⟩` for all `x ∈ X` and `i ∈ I`.
  - On the span of the roots it is determined: `(αᵢ, αⱼ) = dᵢaᵢⱼ`, so short roots of each simple
    factor have `(α, α) = 2` and long roots `2m_c`. `X_ℚ` is the orthogonal sum of that span and
    `X^W_ℚ`, and on `X^W_ℚ` the form is a choice, part of the data of the braiding. For `GL_n` the
    standard choice is the trace form `(εᵢ, εⱼ) = δᵢⱼ`.
  - The alcove, linkage, characters, dimensions and fusion rules do not depend on this choice;
    the braiding and twist do.
  - `β^∨ = 2β/(β, β)` is the coroot of the root `β`, an element of `Y`; through the form,
    `⟨x, β^∨⟩ = 2(x, β)/(β, β)`.
  - `L` is the least positive integer with `L·(X, X) ⊆ ℤ`. For simply connected simple data it is
    `n+1` for `A_n`; `2` or `1` for `B_n` with `n` odd or even; `1` for `C_n`; `2` or `4` for `D_n`
    with `n` even or odd; `3` for `E₆`; `2` for `E₇`; `1` for `E₈`, `F₄`, `G₂`. For `PGL₂` it is
    `1`, and for `GL_n` with the trace form it is `1`.
  - `ρ = ½ Σ_(β>0) β ∈ X_ℚ`; it need not lie in `X` (for `PGL₂`, `ρ = α/2`), but `2ρ ∈ X` and
    `⟨ρ, hᵢ⟩ = 1`, so the dot action `w·λ = w(λ+ρ) − ρ` preserves `X`. `θ_c` is the highest root
    of the simple factor `I_c` (`RootPairing.Base.highestRoot` of that factor).
  - The highest short root `θ_(s,c)` of `I_c` is the root whose coroot is the highest root of the
    flipped pairing.
  - `h_c − 1 = ⟨ρ, θ_(s,c)^∨⟩` and `h_c^∨ − 1 = ⟨ρ, θ_c^∨⟩` (`RootPairing.Base.dualCoxeterNumber`;
    the Coxeter number `h_c` is ReflectionInvariantTheory 4.4's).
  - When `G` has one simple factor the index `c` is dropped.
- **Parameter.** `q` is the image of Lusztig's `v`, and `qᵢ = q^dᵢ`. `K_y` acts on weight `μ` by
  `q^⟨μ,y⟩`, so `Kᵢ = K_(dᵢhᵢ)` acts by `q^(μ,αᵢ)`.
  - `q ∈ kˣ` is arbitrary unless a layer says otherwise; in particular `q = ±1` is allowed.
  - For `q² ≠ 1`, `ℓ = ord(q²)` (`∞` if `q` is not a root of unity) is QuantumEnvelopingAlgebras'
    `L`, Sawin's `l'` and Rowell's `ℓ`. Sawin's `l` is `ord(q)`. For a root `β`,
    `d_β = (β, β)/2` and `ℓ_β = ℓ/gcd(ℓ, d_β)`.
  - For `q² = 1`, the order of `q²` carries no information: `[n]_(±1) = (±1)^(n−1) n` vanishes in
    `k` exactly when `char k` divides `n`. Put `ℓ = char k` (`∞` in characteristic zero) and
    `ℓ_β = ℓ` for every root `β`; then `ℓ` plays the role that `ord(q²)` plays at `q² ≠ 1`
    (Andersen 2017, §4, opening paragraph, for `sl₂`). With all `ℓ_β` equal, the formulas of
    0.1–0.3 for the case `m_c ∤ ℓ` apply on every simple factor for every `p`: `W_ℓ` is Jantzen's
    `W_p = W ⋉ pℤΦ` acting by the dot action, `C_ℓ = {λ ∈ X⁺ : ⟨λ+ρ, θ_(s,c)^∨⟩ < p for all c}` is
    the lowest `p`-alcove, and `0 ∈ C_ℓ` exactly when `p ≥ h_c` for every `c` (Jantzen 1987, Part
    II, 5.5 and 6.1–6.2, for a reductive `G`).
  - In semisimple rank one `ℓ = TauCeti.quantumOrder (q + q⁻¹)` in every case, the least `n ≥ 1` with
    `[n]_q = 0` (`TauCeti.quantumOrder_add_inv_eq_orderOf_sq` for `q² ≠ 1`,
    `TauCeti.qInt_two_left` and `TauCeti.qInt_neg_two_left` for `q = ±1`).
  - The alcove, dimensions and fusion rules depend only on `q²` (and, when `q² = 1`, on
    `char k`). The braiding and twist also depend on `q` and `s`.
  - For a simple factor `I_c`, integer level `k` means `m_c ∣ ℓ` and `ord(q) = 2ℓ`, with
    `ℓ = m_c(k + h_c^∨)`. For example, `F₄` at level `4` and `B₆` (`so(13)`) at level `2` both have
    `ℓ = 26`.
- **Sawin's bound.** On every simple factor `I_c`: for `q² ≠ 1`, `ℓ ≥ m_c h_c^∨` when `m_c ∣ ℓ`,
  and `ℓ > h_c` when `m_c ∤ ℓ` (Sawin, Theorem 2, for a simple factor); for `q² = 1`, `p ≥ h_c`.
  Since `m ∣ h` in every simple type with `m > 1`, this is exactly the condition `0 ∈ C_ℓ` of 0.3,
  which is how it is used below. A torus (`I = ∅`) satisfies it vacuously.
- **Root for the braiding.** `s ∈ kˣ` with `s^L = q`. Write `q^((x, y)) := s^(L(x, y))` for
  `x, y ∈ X`. For a torus `X` with no roots, `c` is `τ` times the bicharacter `q^((μ, ν))`.
- **Hopf structure.** QuantumEnvelopingAlgebras 1.2: `Δ(Eᵢ) = Eᵢ ⊗ 1 + Kᵢ ⊗ Eᵢ`,
  `Δ(Fᵢ) = Fᵢ ⊗ Kᵢ⁻¹ + 1 ⊗ Fᵢ`, `S(Eᵢ) = −Kᵢ⁻¹Eᵢ`. The dual is `M*_μ = (M_(−μ))*`, with
  `(uφ)(m) = φ(S(u)m)`.
- **Pivotal element.** `g = K_(−2ρ)`, where `K_(2ρ) = K_y` for `y = Σ_(β>0) d_β β^∨`.
  - It is group-like, and `S²(u) = g u g⁻¹`.
  - The pivotal structure is that of QuantumGroups 8.5 for this `g`: the double-dual isomorphism
    `TauCeti.FiniteHopfModuleCat.unitEvalNatIso`, monoidal because `g` is group-like
    (`TauCeti.FiniteHopfModuleCat.unitEvalNatIso_isMonoidal`), with the rigid structure
    `TauCeti.FiniteHopfModuleCat.rigidCategory`. For `SL₂`, `g = K⁻¹`; for `GL₂`, `g = K_(−h)`, which
    acts trivially on the determinant.
- **Braiding.** `c_(M,N) = τ ∘ D ∘ Θ`.
  - `Θ = Σ_(ν ∈ Q⁺) Θ_ν`, with `Θ_ν ∈ U_A^-_(−ν) ⊗ U_A^+_ν`, is applied first.
  - `D` multiplies `M_μ ⊗ N_ν` by `q^((μ, ν))`, and `τ` is the flip.
  - Normalization: `Θ₀ = 1 ⊗ 1` and `Θ_(αᵢ) = (qᵢ − qᵢ⁻¹) Fᵢ ⊗ Eᵢ`. This `Θ` is the inverse of
    Lusztig's quasi-R-matrix of KacMoodyPartII §7.5 (2.1, 5.1).
  - Checks: `c(v_λ ⊗ v_μ) = q^((λ, μ)) v_μ ⊗ v_λ`. For `SL₂`, `c` on `V(ω) ⊗ V(ω)` has eigenvalue
    `s` on the three-dimensional summand and `−s⁻³` on the one-dimensional summand.
- **Twist and signs.** The twist `θ` acts on `Δ(λ)` by `q^((λ, λ+2ρ))`. `ε(w) = det w` on the
  linear part, and the dot action is `w·λ = w(λ+ρ) − ρ`.

## Layer 0: level-`ℓ` alcove geometry

This layer is pure root-system combinatorics, for the root datum `G`. Everything decomposes over
the simple factors `I_c`; the central directions `X^W` are inert.

### 0.1 The level-`ℓ` pairing

On `X_ℚ`, `P_ℓ` has roots `x ↦ ⟨x, β^∨⟩/ℓ_β` and coroots `ℓ_β β`, for `β ∈ Φ`.

- It is a reduced crystallographic root pairing, the orthogonal sum of its restrictions to the
  simple factors; its roots span `X_ℚ` only when `G` is semisimple.
- On a simple factor `I_c` it is isomorphic to `P.flip` scaled by `1/ℓ` when `m_c ∤ ℓ`, and to
  `P` through the form when `m_c ∣ ℓ`.
- The `hᵢ/ℓᵢ` form a base. This uses the fact that, in `Φ^∨`, short simple roots occur in long
  roots with coefficients divisible by `m_c`.

*Needs:* Mathlib `RootPairing`, `RootPairing.Base`.

### 0.2 The affine Weyl group

`W_ℓ := RootPairing.affineWeylGroup P_ℓ`, acting on `X` by the dot action.

- It is generated by `s_(β,n) : λ ↦ λ − (⟨λ+ρ, β^∨⟩ − nℓ_β)β`.
- It equals `W ⋉ M_ℓ`, with `M_ℓ` the lattice spanned by the `ℓ_β β`. On a simple factor this is
  `ℓℤΦ_c` if `m_c ∤ ℓ` and `ℓℤΦ_c^∨` (through the form) if `m_c ∣ ℓ` (Sawin, Lemma 1).
- `W_ℓ` is the product of the groups of the simple factors, and its action commutes with
  translation by `X^W`: `w·(λ + χ) = w·λ + χ` for `χ ∈ X^W`, since `⟨χ, β^∨⟩ = 0` for every root
  `β`.

*Needs:* 0.1; Tau Ceti `RootPairing.affineWeylGroup`.

### 0.3 The alcove

`C_ℓ := {λ ∈ X⁺ : ⟨λ+ρ, β^∨⟩ < ℓ_β for every positive root β}`.

- For `x ∈ X_ℚ` and a simple factor `I_c`, the projection of `x` to `I_c` is the `x_c ∈ ℚΦ_c` with
  `⟨x_c, β^∨⟩ = ⟨x, β^∨⟩` for all `β ∈ Φ_c`. The restriction of `P_ℓ` to `I_c`, on the spans of its
  roots and of its coroots (the latter is `ℚΦ_c`), is an irreducible pairing. For `λ ∈ X⁺`, the
  definition says that, for every `I_c`, `(λ + ρ)_c` lies in the `fundamentalAlcove` of this pairing.
- The theorems of Tau Ceti for irreducible pairings are applied to this pairing and this projection.
  On all of `X_ℚ` the pairing of a factor is not irreducible unless `ℚΦ_c = X_ℚ`; for `GL₂` the line
  `X^W_ℚ` is stable. Nor may `fundamentalAlcove` be applied to `P_ℓ` itself when there are several
  simple factors, since it bounds a single root of maximal height: for `SL₂ × SL₂` and `ℓ ≥ 2` it
  leaves one of the two coordinates of `λ` unbounded.
- Explicitly, `C_ℓ` is the set of `λ ∈ X⁺` such that, for every simple factor `I_c`,
  `⟨λ+ρ, θ_c^∨⟩ < ℓ/m_c` if `m_c ∣ ℓ`, and `⟨λ+ρ, θ_(s,c)^∨⟩ < ℓ` if `m_c ∤ ℓ`. These conditions
  only see the pairing of `λ` with coroots, so `C_ℓ + X^W = C_ℓ`.
- At integer level `k` on a simple factor, its condition is `⟨λ, θ_c^∨⟩ ≤ k`.
- `C_ℓ` is stable under `−w₀`, and `C_ℓ/X^W` is finite. If `G` is semisimple, `C_ℓ` is finite;
  if not, `X^W ≠ 0` and `C_ℓ + X^W = C_ℓ`, so `C_ℓ` is empty or infinite. Hence a nonempty `C_ℓ`
  is finite if and only if `G` is semisimple.
- `0 ∈ C_ℓ` if and only if, on every simple factor, `ℓ ≥ m_c h_c^∨` (when `m_c ∣ ℓ`) or
  `ℓ ≥ h_c` (when `m_c ∤ ℓ`).
- Every regular `W_ℓ`-dot orbit in `X` meets `C_ℓ` exactly once.

*Needs:* 0.2; Tau Ceti `RootPairing.componentPairing`,
`RootPairing.isIrreducible_componentPairing`, `RootPairing.componentCoweight` and
`RootPairing.root'_componentCoweight` (the projection, for the flipped datum, defined on `X` and
extended ℚ-linearly to `X_ℚ`), `RootPairing.fundamentalAlcove`,
`RootPairing.mem_fundamentalAlcove_iff_forall_isPos`,
`RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq`.

**Checks.**

- `SL₂`: `C_ℓ = {0, …, ℓ−2}` (as multiples of `ω`). `PGL₂`: `C_ℓ = {aα : 0 ≤ 2a ≤ ℓ − 2}`, the
  even part. `GL₂`: `C_ℓ = {(a, b) ∈ ℤ² : 0 ≤ a − b ≤ ℓ − 2}`, infinite, stable under the
  determinant `(1, 1)`.
- `SL₂ × SL₂`: `C_ℓ = {0, …, ℓ−2}²`, with `(ℓ−1)²` elements for `ℓ ≥ 1`.
- `GL_n`: `C_ℓ = {λ ∈ ℤⁿ : λ₁ ≥ ⋯ ≥ λ_n, λ₁ − λ_n ≤ ℓ − n}`, empty for `ℓ < n` (Andersen–Stroppel,
  §3.1, arXiv numbering, for odd `ord(q)`). For `GL₃` at `ℓ = 2` it is empty, hence finite,
  although `GL₃` is not semisimple: the finiteness criterion needs `C_ℓ ≠ ∅`.
- `B₂` at `ℓ = 7`: the alcove is `2a + b ≤ 3` for `aω₁ + bω₂`, with `ω₁` long. That is 6
  weights, the same number as `SL₂` at `ℓ = 7`.
- `F₄` at `ℓ = 26`: `k = 4`.

### 0.4 The quantum Weyl dimension

In `ℤ[v, v⁻¹]`, for every `λ ∈ X`,
`Σ_μ ch_λ(μ) v^((2ρ, μ)) = Π_(β>0) [⟨λ+ρ, β^∨⟩]_(v_β) / [⟨ρ, β^∨⟩]_(v_β)`, where `v_β = v^(d_β)`
and `ch_λ` is the Weyl character (signed for non-dominant `λ`). Write `d_λ(q)` for its value at
`q`.

- Under Sawin's bound (`0 ∈ C_ℓ`): `d_(w·λ)(q) = ε(w) d_λ(q)` for `w ∈ W_ℓ`, and `d_λ(q) = 0` if
  and only if `λ + ρ` lies on a wall of `W_ℓ` (Sawin, Lemma 9, whose proof divides by the
  `q`-Weyl denominator at `q`). Both fail below the bound, even when every `ℓ_β ≥ 2`.
- `d_λ` depends only on the pairings `⟨λ, hᵢ⟩`, so `d_(λ+χ) = d_λ` for `χ ∈ X^W`; the
  exponents `(2ρ, μ)` lie in `ℤ` and do not depend on the form on `X^W`.
- At `q = ±1`, `d_λ(±1) = ±dim Δ(λ)` with sign `(±1)^((λ, 2ρ))`, and under `p ≥ h_c` for all `c`
  the same two statements hold with `ℓ = p`: the denominators `⟨ρ, β^∨⟩ ≤ h_c − 1` are units in
  `k`, and a
  numerator `⟨λ+ρ, β^∨⟩` vanishes in `k` exactly when `λ + ρ` lies on a wall of `W_p`.

*Needs:* 0.3; Tau Ceti `TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator`,
`TauCeti.finrank_eq_prod_coweightPairing_div`, `TauCeti.quantumInteger`.

**Checks.**

- Below the bound: `SL₃` at `ℓ = 2` (`q = i`) has `ρ` on a wall, yet `d_0 = 1`, and
  `d_((4,−2))(i) = 2 ≠ d_0` although `(4,−2) = 0 + 2α₁` is a translation in `W_ℓ`.

### Dependencies

Mathlib `RootPairing`; Tau Ceti's root-system and Lie-theory library (supplier contracts);
QuantumEnvelopingAlgebras 5.1 for `d_norm`.

## Layer 1: type-1 modules and Weyl modules (any field, any `q ∈ kˣ`)

### 1.1 The category `Rep_q(G)`

Objects are finite-dimensional `U_k`-modules `M = ⊕_(μ∈X) M_μ` satisfying the weight laws of
QuantumEnvelopingAlgebras 7.1 (stated there for odd nondivisible order; imposed here at every
`ℓ`). Morphisms are graded `U_k`-linear maps. Here `U_k = k ⊗_A U_A` (QuantumEnvelopingAlgebras
3.2) for the full root datum `G`, with toral generators `K_y` and binomials `[K_y; c choose m]` for
every `y ∈ Y` (QuantumEnvelopingAlgebras 3.1); this is Lusztig's `U` of a root datum (Lusztig 1993,
Chapter 3, and 31.1.3 for the presentation of `U̇` over a ring, as restated in McGerty, Lemma 2.2).

- These are equivalently the finite-dimensional unital `k U̇`-modules (QuantumEnvelopingAlgebras
  5.3).
- The forgetful functor to `TauCeti.FiniteHopfModuleCat k U_k` is faithful, strong monoidal and
  preserves duals.
- `Rep_q(G)` is abelian, Hom-finite, `MonoidalLinear k`, rigid, and pivotal for `g`.
- With `char k = 0`, every `U_k`-linear map is graded.
- At `q = 1` every `K_y` acts as `1`, so a type-1 module is a module over
  `U_k/(K_y − 1) ≅ k ⊗ U_ℤ ≅ Dist(G)` (QuantumEnvelopingAlgebras 3.3, ReductiveGroups §9C), for
  `G` the split connected reductive group over `k` with root datum `(X, Y)` (ReductiveGroups §9B),
  with an `X`-grading on which the toral binomials act by `binom(⟨μ, y⟩, m)`. 1.8 makes
  `Rep_1(G) ≌ TauCeti.FGComoduleCat k O(G)` a `k`-linear, rigid, symmetric monoidal equivalence
  compatible with the forgetful functors and duals, for every root datum. The `X`-grading is part
  of the data: for `G` not simply connected semisimple, a `Dist(G)`-module need not carry one
  (ReductiveGroups §10A.2, Checks, for `PGL₂`).

*Needs:* QuantumEnvelopingAlgebras §§0.1, 3.1–3.3, 5.3, 7.1; QuantumGroups 8.5; ReductiveGroups
§§9B, 9C; Tau Ceti `TauCeti.FiniteHopfModuleCat`.

### 1.2 Characters

`ch M ∈ AddMonoidAlgebra ℤ X` is additive, multiplicative and `W`-invariant.

- Route: Lusztig's operators `T''_(i,1)` on integrable modules (Lusztig 1993, Chapter 5). Their
  divided-power formula is integral, so their invertibility, proved in `U̇_A`, specializes.
- A primitive vector (one killed by every `Eᵢ^(n)`, `n ≥ 1`) of non-dominant weight is zero.

*Needs:* 1.1; QuantumEnvelopingAlgebras 2.1.

### 1.3 Weyl modules

`Δ(λ) := k ⊗_A V_A(λ)` for `λ ∈ X⁺`.

- `ch Δ(λ)` is the Weyl character (QuantumEnvelopingAlgebras 4.1 and 2.3).
- Universal property: `Hom(Δ(λ), M)` is the space of primitive vectors in `M_λ`. Route:
  Andersen–Polo–Wen 1991, §1.20 and Proposition 1.22, with `W`-invariance. At `q = 1` this is
  Jantzen 1987, Part II, Lemma 2.13 (through 1.8); its proof uses only the integral form, and the
  same argument works at every `q`.
- `End Δ(λ) = k`.

*Needs:* 1.2; QuantumEnvelopingAlgebras 4.1.

### 1.4 Dual Weyl modules and simples

`∇(λ) := Δ(−w₀λ)*`.

- `Hom(Δ(λ), ∇(μ))` is `k` if `λ = μ` and `0` otherwise.
- `L(λ)` is the image of `Δ(λ) → ∇(λ)`, and `λ ↦ L(λ)` is a bijection
  `X⁺ ≃ SimpleClasses (Rep_q(G))`.
- Over a subfield of `ℂ`, `L(λ)` is QuantumEnvelopingAlgebras 6.1's `L_ζ(λ)`.

*Needs:* 1.3; Tau Ceti `TauCeti.SimpleClasses`.

### 1.5 Highest-weight structure

- A surjection onto `Δ(λ)` from a module with no weight above `λ` splits (Sawin, Lemma 5).
- Every `0 → ∇(μ) → E → Δ(λ) → 0` splits.
- Hence `Ext¹(M, N) = 0` for `M` Weyl-filtered and `N` dual-Weyl-filtered (Sawin, Lemma 6).
- `(M : Δ(λ)) = dim Hom(M, ∇(λ))` (Andersen–Stroppel–Tubbenhauer, Corollary 2.3).
- `M` has a Weyl filtration if and only if `Ext¹(M, ∇(μ)) = 0` for all `μ` (Donkin's criterion:
  Andersen–Stroppel–Tubbenhauer, Proposition 2.4, which is Proposition 3.5 of their supplementary
  notes).
- The kernel of a surjection between Weyl-filtered modules is Weyl-filtered, and dually the
  cokernel of an injection between dual-Weyl-filtered modules is dual-Weyl-filtered: the long
  exact `Ext` sequence and Donkin's criterion, as in the proof of Claim 3.10.2 of the
  supplementary notes.
- The last three are not in Sawin, and Andersen–Stroppel–Tubbenhauer state them under their
  Assumption 2.1 (a root of unity `q` has odd order, prime to 3 in type `G₂`). Route: the
  standard highest-weight argument from the `Ext¹` vanishing, by induction on the weights of `M`;
  kernel closure also uses `Ext²(M, ∇(μ)) = 0` for Weyl-filtered `M`, proved the same way.
  At `q = 1`, through 1.8, the `Ext` vanishing and Donkin's criterion are those that
  LanglandsParameterStacks §4.1 states for the algebraic group `G`. In Jantzen 1987, Part II they
  are 4.13 (`Extⁱ(Δ(λ), ∇(μ))` is `k` for `i = 0`, `λ = μ` and `0` otherwise), 4.16 (the
  multiplicity formula and Donkin's criterion) and 4.17 (closure under cokernels), stated there for
  good filtrations, the dual Weyl filtrations.

*Needs:* 1.4; Mathlib `CategoryTheory.Abelian.Ext`.

### 1.6 The sign comparison

For every `q ∈ kˣ`, QuantumEnvelopingAlgebras 5.3's isomorphism
`Ψ : k ⊗_(v↦−q) U̇_A → k ⊗_(v↦q) U̇_A` (finite type has no odd cycles) induces, by pullback, a
`k`-linear equivalence `Ψ^* : Rep_q(G) ≌ Rep_(−q)(G)`.

- `Ψ^*` is the identity on underlying `X`-graded vector spaces (`Ψ` fixes every `1_λ`), so it
  preserves characters.
- It preserves primitive vectors (`Ψ(Eᵢ^(n)1_λ) = ±Eᵢ^(n)1_λ`), hence, by the universal property of
  1.3, sends `Δ(λ)` to `Δ(λ)`; by duality and 1.4 it sends `∇(λ)` to `∇(λ)` and `L(λ)` to `L(λ)`,
  and it preserves Weyl filtrations, dual Weyl filtrations and the `T(λ)` of 8.1.
- It is not monoidal: in rank one at `q = 1` the two sides are TemperleyLieb's `δ = −2` and
  `δ = +2` categories (10.2), which differ by the sign 3-cocycle of TemperleyLieb §8.3.

Every statement of this roadmap about the abelian category `Rep_q(G)` (characters, filtrations,
linkage, multiplicities, the classification of tilting modules) therefore holds at `−q` as soon as
it holds at `q`; this is how `q = −1` is reduced to `q = 1` below.

*Needs:* 1.1, 1.3, 1.4; QuantumEnvelopingAlgebras 5.3 (the sign comparison).

### 1.7 Change of root datum

Let `G'` be a second root datum with the same Cartan matrix, and `ι : X → X'` an injective
homomorphism with `ι(αᵢ) = α'ᵢ` and `⟨ι(x), h'ᵢ⟩ = ⟨x, hᵢ⟩` for all `x` and `i` (its transpose
`Y' → Y` sends `h'ᵢ` to `hᵢ`): a map of data in the sense of QuantumEnvelopingAlgebras 0.1, with
the roles of the two data exchanged.

- Coset decomposition: `Rep_q(G)` is the product of its full subcategories `Rep_q(G)_c` of modules
  with weights in a coset `c ∈ X/ℤΦ`, since each `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ` moves weights within a
  coset. Every `Hom` and `Ext` between modules in different factors vanishes.
- The relations of QuantumEnvelopingAlgebras 5.3's presentation of `U̇_A` among the idempotents of
  one coset involve only the `αᵢ` and the integers `⟨λ, hᵢ⟩`. So `ι` identifies the block of
  `U̇_A(G)` on a coset `c` with the block of `U̇_A(G')` on `ι(c)`, and pullback along `ι` is a
  `k`-linear equivalence from `Rep_q(G)` to the full subcategory `Rep_q(G')_X` of modules with
  weights in `ι(X)`, a sum of coset factors of `Rep_q(G')`.
- This equivalence is monoidal (the coproducts of the blocks agree), preserves duals and the
  pivotal element (`K_(−2ρ)` acts on weight `μ` by `q^(−(2ρ, μ))` on both sides), and sends `Δ(λ)`,
  `∇(λ)`, `L(λ)` and the `T(λ)` of 8.1 to `Δ(ιλ)`, `∇(ιλ)`, `L(ιλ)`, `T(ιλ)`; it preserves `Ext`
  groups, Weyl and dual Weyl filtrations, characters and quantum dimensions. If the form on `X'`
  restricts to that on `X`, then `L ∣ L'`, and for `s'^(L') = q` and `s = s'^(L'/L)` it is braided
  and ribbon.
- The simply connected cover times a torus: put `P_G = {x ∈ ℚΦ : ⟨x, hᵢ⟩ ∈ ℤ for all i}` and let
  `X̄` be the image of `X` under the projection `X_ℚ = ℚΦ ⊕ X^W_ℚ → X^W_ℚ` (the sum is direct
  because the Cartan matrix is invertible). Then `X ⊆ X̃ := P_G ⊕ X̄` with the same roots and
  pairings, and `G̃ = (X̃, X̃^∨)` is a simply connected semisimple datum `G_sc = (P_G, Q^∨)` times
  the torus `X̄`. `Rep_q(G̃)` is the category of finitely supported `X̄`-graded objects of
  `Rep_q(G_sc)`, with the graded tensor product and, when braided, the braiding of `G_sc` times the
  bicharacter `q^((x̄, ȳ))` of the form on `X^W_ℚ`.
- Hence every statement about `Rep_q(G)` that is a statement about each coset factor and does not
  involve the braiding (characters, filtrations, linkage, tilting multiplicities) follows from the
  same statement for `G_sc`, and conversely each statement below proved directly for `G` specializes
  to `G_sc`.
- The twist and the double-braiding scalars follow in the same way if `k` contains `s̃` with
  `s̃^L̃ = q` and `s = s̃^(L̃/L)`, where `L̃` is the integer `L` of `G̃` (a multiple of `L`, since
  `X ⊆ X̃`). Such an `s̃` need not lie in `k`. It exists in a finite extension of `k`, and extending
  `k` changes neither the characters of the `Δ(λ)` nor these scalars, so the reduction is made there.

*Needs:* 1.1, 1.3–1.5 (and 2.2–2.3 and 3.4 for the braided statements, which are used only from
Layer 3 on); QuantumEnvelopingAlgebras §§0.1 (maps of data), 5.3 (the presentation of `U̇_A`).

**Checks.**

- `PGL₂ → SL₂`, `α ↦ 2ω`: `Rep_q(PGL₂)` is the full subcategory of `Rep_q(SL₂)` on modules with
  even weights, the coset `ℤα` of `X(SL₂)/ℤα = ℤ/2`. The standard module `Δ(ω)` is not in it.
- `GL₂`: `P_G = ℤω` with `ω = (ε₁ − ε₂)/2`, `X̄ = ℤζ` with `ζ = (ε₁ + ε₂)/2`, and
  `X = {nω + cζ : n ≡ c (mod 2)}` (the weight `(a, b)` is `(a − b)ω + (a + b)ζ`). So `Rep_q(GL₂)`
  is the category of `ℤ`-graded objects `M = ⊕_c M_c` of `Rep_q(SL₂)` with the weights of `M_c`
  congruent to `c` mod `2`. The standard module `Δ(ε₁)` is `Δ(ω)` in degree `1`, and the
  determinant `Δ(ε₁ + ε₂)` is the trivial module in degree `2`.
- `SL₂ × 𝔾_m` and `GL₂` have the same `G̃`, but `X(GL₂)` is a proper sublattice of
  `ℤω ⊕ ℤζ` of index `2`.
- Over `k = ℚ(v)` with `q = v`, `GL₂` with the trace form has `L = 1`, and its braiding is defined
  over `k`. Here `(ω, ω) = 1/2`, so `SL₂` has `L = 2`, and `v` has no square root in `k`: no
  bicharacter `β : ℤω × ℤω → kˣ` has `β(2ω, ω) = q`, since `β(2ω, ω) = β(ω, ω)²`.

### 1.8 The comparison at `q = 1`

For every root datum `(X, Y)` and every field `k`, let `G` be the split connected reductive group
over `k` with root datum `(X, Y)` (ReductiveGroups §9B). Prove that there is a `k`-linear
equivalence `Rep_1(G) ≌ TauCeti.FGComoduleCat k O(G)` that commutes with the forgetful functors to
`X`-graded `k`-vector spaces, is strong monoidal with identity structure maps, preserves duals, and
is symmetric for the flip on `Rep_1(G)` (which is `U_k`-linear at `q = 1`, the action factoring
through the cocommutative `Dist(G)`; it is the braiding `c` of 2.2 at `s = 1`, 2.3's Checks) and
`TauCeti.FGComoduleCat.instSymmetricCategory`. It sends `Δ(λ)`, `∇(λ)` and `L(λ)` of 1.3–1.4 to the
Weyl module, the induced module and the simple module of highest weight `λ` of ReductiveGroups
§10B, for every `λ ∈ X⁺`.

Route, in three steps.

- On a type-1 module at `q = 1` every `K_y` acts on `M_μ` by `1^⟨μ, y⟩ = 1` (the weight laws of
  1.1), so the action factors through `U_k/(K_y − 1)`, which is `k ⊗_ℤ U_ℤ` by base change of
  QuantumEnvelopingAlgebras 3.3, compatibly with the Hopf structures, and `k ⊗_ℤ U_ℤ ≅ Dist(G)`
  (ReductiveGroups §9C). Under these isomorphisms `Eᵢ^(m) ↦ Xᵢ^(m)`, `Fᵢ^(m) ↦ Yᵢ^(m)` and
  `[K_y; 0 choose m] ↦ binom(H_y, m)`, so the weight laws become conditions (i) and (ii) of
  ReductiveGroups §10A.2: `binom(H_y, m)` acts on `M_μ` by `binom(⟨μ, y⟩, m)`, and the root vectors
  of every root move weights by multiples of that root (they are integral combinations of
  products of simple divided powers of the same total weight, by the PBW basis of
  QuantumEnvelopingAlgebras 3.2 carried to Kostant's basis by 3.3). Graded `U_k`-linear maps are
  `Dist(G)`-`T`-module maps. Hence `Rep_1(G)` is isomorphic, as a category over `X`-graded vector
  spaces, to the category of finite-dimensional `Dist(G)`-`T`-modules, monoidally and compatibly
  with duals, because 3.3 intertwines the coproducts, counits and antipodes.
- ReductiveGroups §10A.2, item 1, identifies finite-dimensional `Dist(G)`-`T`-modules with
  `TauCeti.FGComoduleCat k O(G)` over the forgetful functors, and item 2 makes this strong
  monoidal, rigid and symmetric. The composite is the equivalence.
- Weyl modules: by the universal property of 1.3, `Δ(λ)` represents primitive vectors of weight
  `λ`, and the first step matches primitive vectors on both sides (`Eᵢ^(n) ↦ Xᵢ^(n)`), so the image
  of `Δ(λ)` is the Weyl module of ReductiveGroups §10B, which has the same universal property
  (Jantzen 1987, Part II, Lemma 2.13). Explicitly, the base change to `k` of
  QuantumEnvelopingAlgebras 4.2's `Φ_λ : V₁(λ) ≅ V_ℤ(λ)` identifies the underlying lattices,
  `k ⊗_A V_A(λ) ≅ k ⊗_ℤ V_ℤ(λ)`, with §10B's integral Weyl lattice specialized to `k`. Duality
  (the equivalence preserves duals) gives `∇(λ)`, and images of `Δ(λ) → ∇(λ)` give `L(λ)`.

So at `q = 1` every target of this roadmap is a statement about the algebraic group `G`: `SL_n`,
`GL_n`, `PGL_n`, or any other split reductive group. For `G` semisimple and simply connected,
ReductiveGroups §10A.2, item 3, removes the grading from the comparison: `Rep_1(G)` is then the
category of finite-dimensional `Dist(G)`-modules. At `q = −1`, 1.6 composed with this
equivalence identifies `Rep_(−1)(G)` with `TauCeti.FGComoduleCat k O(G)` as a `k`-linear category,
preserving characters, `Δ(λ)`, `∇(λ)` and `L(λ)`, though not monoidally.

*Needs:* 1.1, 1.3, 1.4, 1.6; QuantumEnvelopingAlgebras §§3.2, 3.3, 4.2, 7.1; ReductiveGroups §§9B,
9C, 10A.2 (items 1–3) and 10B; Tau Ceti `TauCeti.FGComoduleCat` with its monoidal, rigid and
symmetric structure.

**Checks.**

- `SL₂`: `Δ(ω)` has basis `v₀`, `v₁ = Fv₀` and goes to the standard module `k²` with `v₀ ↦ e₀`,
  `v₁ ↦ e₁`; `E` acts by `E₁₂` and `E^(2)` by `0`, and on `Δ(ω) ⊗ Δ(ω)` the coproduct
  `Δ(E^(2)) = E^(2) ⊗ 1 + E ⊗ E + 1 ⊗ E^(2)` at `v = 1` (no `K` factors survive) sends
  `v₁ ⊗ v₁` to `v₀ ⊗ v₀`, matching ReductiveGroups §10A.2's Check.
- The empty root datum with `X = ℤ`: `U_k/(K − 1)` is `k ⊗ ℤ[binom(H, n)]`, `Rep_1` is the
  category of finite-dimensional `ℤ`-graded vector spaces, and `O(𝔾_m) = k[t, t⁻¹]`: a comodule is
  the same grading. A finite-dimensional `k ⊗ ℤ[binom(H, n)]`-module need not come from a
  grading (ReductiveGroups §10A.2's Check for `𝔾_m`, in characteristic `2`), which is why
  `Rep_1(G)` keeps the `X`-grading as data.
- `PGL₂`: `Rep_1(PGL₂)` contains no module with weight `ω`, matching ReductiveGroups §10A.2's
  Check that the standard module of `SL₂` is not a `PGL₂`-module.

### 1.9 Ordinary generators and short strings

For `i ∈ I` let `rᵢ ∈ {2, 3, …} ∪ {∞}` be the least `n ≥ 1` with `[n]_(qᵢ) = 0` in `k`. For
`qᵢ² ≠ 1` it is `ord(qᵢ²) = ℓᵢ`; for `qᵢ² = 1` it is `char k`, or `∞` in characteristic zero. (If
`q² ≠ 1` and `qᵢ² = 1` then `ℓᵢ = 1`, which is not `rᵢ`.) For `n < rᵢ` the divided powers are
`Eᵢ^(n) = Eᵢⁿ/[n]ᵢ!` and `Fᵢ^(n) = Fᵢⁿ/[n]ᵢ!`. An object `M` of `Rep_q(G)` has *short strings* if
`Eᵢ^(n)` and `Fᵢ^(n)` act on it by `0` for every `i ∈ I` and every `n ≥ rᵢ`.

- **Primitive vectors, pointwise.** Let `0 ≠ x ∈ M_ν` with `Eᵢx = 0` for all `i`, and
  suppose `M_(ν+nαᵢ) = 0` for all `i` and all `n ≥ rᵢ`. Then `x` is primitive, so `ν ∈ X⁺` (1.2),
  and `x` is the image of the highest-weight vector under a unique morphism `Δ(ν) → M` (1.3). No condition is put on the other
  weight spaces of `M`.
- **Objects with short strings.** If `M` has short strings, every vector killed by all `Eᵢ` is
  killed by all `Eᵢ^(n)`, `n ≥ 1`, and a graded subspace stable under all `Eᵢ` and `Fᵢ` is a
  subobject. If `M` and `N` have short strings, a graded linear map `M → N` that commutes with all
  `Eᵢ` and `Fᵢ` is a morphism. Route: `U_k` is generated by its toral part, which acts through the
  grading, and the divided powers.
- **Criterion.** `M` has short strings if, for every `i`, no two weights of `M` differ by `nαᵢ` with
  `n ≥ rᵢ`. For `Δ(λ)`, and so for its subquotients, it is enough that `⟨λ, β^∨⟩ < rᵢ` for every
  `i ∈ I` and every root `β` in the `W`-orbit of `αᵢ`: the weights of `Δ(λ)` are stable under `W`,
  and the longest `αᵢ`-string of weights has `1 + max_(w ∈ W) ⟨wλ, hᵢ⟩` members. This holds when `ℓ`
  is finite, `λ ∈ X⁺` and `⟨λ+ρ, β^∨⟩ ≤ ℓ_β` for every positive root `β`.
- **Weight spaces of a simple module from the raising operators.** Let `L = L(λ)` have short
  strings, and let `μ ≠ λ` be a weight in `X`. The map `⊕_j L_(μ+αⱼ) → L_μ`, `(xⱼ) ↦ Σ Fⱼxⱼ`, is
  surjective, and `L_μ → ⊕_i L_(μ+αᵢ)`, `x ↦ (Eᵢx)`, is injective. So `L_μ` is identified with the
  image of their composite `C_μ`, whose entries are
  `EᵢFⱼ|_(L_(μ+αⱼ)) = FⱼEᵢ + δᵢⱼ [⟨μ+αⱼ, hᵢ⟩]_(qᵢ)`. Under this identification `Fⱼ` is the
  restriction of `C_μ` to the summand `j` and `Eᵢ` is the projection to the summand `i`, and
  `dim L(λ)_μ = rank C_μ`. The matrix `C_μ` involves only the weight spaces `L_ν` with `ν > μ`. So
  `L(λ)`, with its ordinary generators and its chosen highest-weight vector, is determined up to a
  unique graded isomorphism by the recursion on the height of `λ − μ` with `L_λ = k`, `L_μ = 0` for
  `μ ≰ λ`, and `L_μ = im C_μ` for `μ < λ`. Equivalently, `L_μ` is the quotient of the
  space of formal sums `Σ Fⱼxⱼ` by the common kernel of the raising operators.

*Needs:* 1.1, 1.2, 1.3, 1.4; QuantumEnvelopingAlgebras §§3.1, 3.2; Tau Ceti
`TauCeti.quantumInteger`.

**Checks.**

- `SL₂` with `q² = −1`, so `r = 2`: `L(2)` has weights `2` and `−2`, on which `E` and `F` act by `0`
  while `E^(2)` maps the lowest vector to a nonzero multiple of the highest one. The lowest vector
  is killed by `E` and is not primitive. The recursion gives `C₀ = [2] = 0` and returns a
  one-dimensional space, so the hypothesis on strings is needed there.
- `SL₂` and `n < r`: on the weight space of weight `n − 2j + 2`, `C_(n−2j)` is multiplication by
  `[j]·[n−j+1]`. This is nonzero for `1 ≤ j ≤ n` and zero for `j = n + 1`, and the
  recursion returns the `n+1` weights of `L(n) = Δ(n)`.

### 1.10 Highest components in a tensor product

Let `A` be an object of `Rep_q(G)` with `A_λ = k·a`, `a ≠ 0`, all of whose weights are `≤ λ`, and
let `N` be any object. Define the linear map `τ_A : A ⊗ N → N` by `τ_A(a ⊗ n) = n` and
`τ_A(A_μ ⊗ N) = 0` for `μ ≠ λ`; it lowers weights by `λ`.

- **Injectivity.** If every primitive vector of `A` is a multiple of `a`, then `τ_A` is injective on
  the primitive vectors of each weight in `A ⊗ N`. If every weight vector of `A` killed by all the
  `Eᵢ` is a multiple of `a`, then `τ_A` is injective on the vectors of each weight in `A ⊗ N` killed
  by all the `Eᵢ`. Route: let `x_μ ∈ A_μ ⊗ N` be a nonzero component of `x` with `μ` maximal. The
  component of `Eᵢ^(n)x` in `A_(μ+nαᵢ) ⊗ N` is `(Eᵢ^(n) ⊗ 1)x_μ`, so `x_μ` lies in the primitive
  vectors of `A` tensored with `N`, and `μ = λ`. The first hypothesis holds for `L(λ)` and for
  `∇(λ)` (1.4), and the second for `L(λ)` when it has short strings (1.9).
- **Lowering operators.** `τ_A(Fⱼ^(n) x) = Fⱼ^(n) τ_A(x)` for every `x ∈ A ⊗ N`, `j ∈ I` and
  `n ≥ 0`. `τ_A` does not commute with the `Eⱼ` in general, because `Eⱼ ⊗ 1` maps
  `A_(λ−αⱼ) ⊗ N` to `A_λ ⊗ N`.
- **Naturality.** `τ_A ∘ (id_A ⊗ f) = f ∘ τ_A` for every linear map `f : N → N'`.
- **Two steps.** Let `V` be an object, `φ : B → A ⊗ V` a linear map and `x ∈ B ⊗ N`. The
  `V ⊗ N`-valued highest component of `(φ ⊗ id_N)(x)` is `((τ_A ∘ φ) ⊗ id_N)(x)`. If `φ` is a
  morphism and `b ∈ B` is a vector, then `τ_A(φ(ub)) = u·τ_A(φ(b))` for `u ∈ U_k^-`. So for
  `x = Σ uᵢb ⊗ nᵢ` with `uᵢ ∈ U_k^-` the component is `Σ uᵢ τ_A(φ(b)) ⊗ nᵢ`, and it is determined by
  the one vector `τ_A(φ(b)) ∈ V`. This describes composites `B' → B ⊗ N → A ⊗ V ⊗ N`, and by
  iteration composites of any length, inside tensor products that do not involve `A`.
- **Image.** For `A = ∇(λ)`, every object `N` and every weight `ν`, `τ_A` identifies the space of
  primitive vectors of weight `ν` in `∇(λ) ⊗ N` with
  `{n ∈ N_(ν−λ) : Eᵢ^(m) n = 0 for all i ∈ I and all m > ⟨λ, hᵢ⟩}`. The same holds for `Δ(λ)`
  whenever `Δ(λ) ≅ ∇(λ)`. Route: through duality a primitive vector `x` is a map
  `f : ∇(λ)* = Δ(−w₀λ) → N` that is linear over `U_k^+` up to units coming from the `Kᵢ`, and
  `τ_A(x) = f(ξ)` for the vector `ξ` of weight `−λ`. As a `U_k^+`-module, `Δ(−w₀λ)` is generated by
  `ξ` with the relations `Eᵢ^(m)ξ = 0` for `m > ⟨λ, hᵢ⟩`. This presentation is part of the target.
  The left ideal of `U_k^+` generated by these `Eᵢ^(m)` is stable under the lowering operators of
  the module generated by a vector of weight `−λ` that every `Fⱼ^(n)` kills, because `Fᵢ^(n)Eᵢ^(m)ξ`
  is the multiple `binom(⟨λ,hᵢ⟩−m+n, n)_(qᵢ)` of `Eᵢ^(m−n)ξ`, and it vanishes when
  `m − n ≤ ⟨λ, hᵢ⟩ < m`. The quotient `Q` is finite-dimensional, as in Andersen–Polo–Wen 1991, §1.20
  and Proposition 1.22. Its weights are `≥ −λ` and stable under `W`, so they are `≤ −w₀λ` and lie in
  the convex hull of `W(−λ)`, and the weight spaces in the orbit of `−λ` are lines. Let `Q_μ` be
  such a line with `c = −⟨μ, hᵢ⟩ ≥ 0`. For `n ≥ 1` the weight `μ − nαᵢ` is longer than `μ`, so it is
  outside this hull and every `Fᵢ^(n)` kills `Q_μ`. It is not enough here that `μ − αᵢ` is not a
  weight, because strings can have gaps (1.9, Checks). Hence `Fᵢ^(c)Eᵢ^(c)` is the identity on
  `Q_μ`. Along a reduced word for
  `w₀` this shows that `ξ` and a vector of weight `−w₀λ` generate each other. So `Q` is generated by
  a primitive vector of weight `−w₀λ`, and 1.3 gives a surjection `Δ(−w₀λ) → Q`. In the same way the
  lowest-weight vector of `Δ(−w₀λ)` generates it and satisfies the relations, which gives a
  surjection `Q → Δ(−w₀λ)`. Both are isomorphisms by dimension.

*Needs:* 1.1, 1.2, 1.3, 1.4, 1.9; QuantumEnvelopingAlgebras §§1.2, 3.1, 3.2.

**Checks.**

- `λ = 0`: `τ` is the identity of `N`, and the image is the space of primitive vectors of `N`.
- `SL₂` with `q² = −1` and `A = Δ(2)`, `N` the unit object: `Fv₂` is primitive of weight `0` in `A`,
  and `τ_A` kills it. The hypothesis on `A` is needed, and `Δ(λ)` does not always satisfy it.
- `SL₂`, `A = Δ(1)` and `N = Δ(1)`, for every `q`: the image is `N_1` for `ν = 2` and `N_(−1)` for
  `ν = 0`, so the primitive vectors of each of these weights form a line.

### Dependencies

Layer 0 for weights; QuantumEnvelopingAlgebras §§0.1, 1.2, 2.1, 2.3, 3.1, 3.2, 3.3, 4.1, 4.2, 5.3,
7.1;
QuantumGroups 8.5; ReductiveGroups §§9B, 9C, 10A.2 (items 1–3), 10B; Tau Ceti
`TauCeti.FiniteHopfModuleCat`; Mathlib `CategoryTheory.Abelian.Ext`.

## Layer 2: quasi-R-matrix, braiding and twist (any field containing `s`, any `q`)

### 2.1 The quasi-R-matrix `Θ`

- Existence and uniqueness over `ℚ(v)`: `Θ = (ψ ⊗ ψ)(Θ^L)` for Lusztig's quasi-R-matrix `Θ^L`
  (`Θ^L_(αᵢ) = −(vᵢ − vᵢ⁻¹) Fᵢ ⊗ Eᵢ`), so `Θ` is the unique family `Θ_ν ∈ U⁻_(−ν) ⊗ U⁺_ν` with
  `Θ₀ = 1 ⊗ 1` and `Θ Δ(u) = Δ̄(u) Θ`, where `Δ̄ = (ψ ⊗ ψ) ∘ Δ ∘ ψ`, and `Θ⁻¹ = Θ^L`. Owned by
  KacMoodyPartII §7.5.
- `τ ∘ D ∘ Θ` is `U`-linear on weight modules. Route: `D Δ̄(u) D⁻¹ = τ Δ(u) τ` on the generators
  (`D(Eᵢ ⊗ 1)D⁻¹ = Eᵢ ⊗ Kᵢ` and `D(Kᵢ⁻¹ ⊗ Eᵢ)D⁻¹ = 1 ⊗ Eᵢ`, and similarly for `Fᵢ`), together
  with the intertwining identity of the previous item.
- Integrality: `Θ_ν ∈ U_A^- ⊗_A U_A^+`. Route: the product formula of `Θ` over a convex order of
  the positive roots, with the root vectors of QuantumEnvelopingAlgebras 2.2, whose rank-one
  factors are `Σ_n c_n F_β^(n) ⊗ E_β^(n)` with each `c_n` a unit of `A` times
  `(q_β − q_β⁻¹)^n [n]_(q_β)!`, hence in `A` (Jantzen 1996, Chapter 8). Lusztig 1993, Chapter 4
  proves existence; integrality in finite type is Lusztig 1993, 24.1.6, as cited by Bao–Wang
  2016, §1.
- The linearity and hexagon identities hold in `U̇_A^(⊗2)` and `U̇_A^(⊗3)`, so they specialize to
  every `k`.

*Needs:* QuantumEnvelopingAlgebras §§1.2, 1.4, 3.1, 5.3; KacMoodyPartII §§0.1, 7.5.

### 2.2 The braiding

`c` is a `BraidedCategory` structure on `Rep_q(G)`. *Needs:* 2.1, 1.1; Mathlib `BraidedCategory`.

### 2.3 Ribbon structure and twist

- `Rep_q(G)` is `SphericalCategory`. Proof: both traces are `tr(K_(∓2ρ) ∘ f)`. They agree on
  identities by `W`-invariance, and on nilpotent endomorphisms because those commute with `K`.
- The twist of `TauCeti.pivotalBalancedEquiv` is ribbon and acts on `Δ(λ)` by `q^((λ, λ+2ρ))`
  (Rowell, §3, with the balancing convention `θ_(X⊗Y) = c_(Y,X) c_(X,Y) (θ_X ⊗ θ_Y)` of his §2).
  Route: with Tau Ceti's `balancedOfBraidedPivotal`, `θ` is the action of `u⁻¹ g`, where
  `u = Σ S(R₂) R₁` is the Drinfeld element. Evaluate `u` on the lowest-weight vector, where only
  `Θ₀` contributes, so that `u` acts by `q^(−(λ,λ))` and `g` by `q^((λ,2ρ))`; equivalently,
  evaluate `S(u)` on `v_λ`.
- `quantumDim Δ(λ) = d_λ(q)`.

*Needs:* 2.2, 1.3, 0.4; QuantumGroups 8.5 (the traces); Tau Ceti `TauCeti.SphericalCategory`,
`TauCeti.pivotalBalancedEquiv`, `TauCeti.balancedOfBraidedPivotal`, `TauCeti.RibbonCategory`,
`TauCeti.quantumDim`.

**Checks.**

- For `SL₂`, `θ` acts on `Δ(ω)` by `s³`. For `GL₂` with the trace form, `θ` acts on the
  determinant `Δ(ε₁ + ε₂)` by `q^((ε₁+ε₂, ε₁+ε₂)) = q²`, while its quantum dimension is `1`; with
  the zero form on `X^W_ℚ` it acts by `1`.
- At `q = ±1` every factor `(q_β − q_β⁻¹)ⁿ [n]_(q_β)!` with `n ≥ 1` vanishes, so `Θ = 1 ⊗ 1` and
  `c = τ ∘ D`. At `q = 1` and `s = 1`, `c` is the flip, the symmetric braiding of `Rep(G)` under
  1.8. For `SL₂` (`L = 2`, `(ω, ω) = 1/2`), `D` multiplies `Δ(a)_μ ⊗ Δ(b)_ν` by `s^(2(μ, ν))`,
  and `2(μ, ν) ≡ ab (mod 2)`: at `q = 1`, `s = −1` gives the Koszul sign `(−1)^(ab)`, which is
  TemperleyLieb §8.3's super braiding `β^s`. At `q = −1`, `s = ±i`, the factor `s^(2(μ, ν))`
  depends on the weights; it is not the scalar braiding `β^i` of TemperleyLieb §8.3 on the nose,
  and the two are matched only through 10.2.

### Dependencies

Layer 1; QuantumEnvelopingAlgebras §§1.2, 1.4, 3.1, 5.3; KacMoodyPartII §§0.1, 7.5;
QuantumGroups 8.5; Tau Ceti's pivotal, spherical and balanced categories (supplier contracts).

## Layer 3: the semisimple case `ℓ = ∞` (`q` not a root of unity, or `q = ±1` in characteristic `0`)

Here every quantum integer `[n]_(qᵢ)` is nonzero. Simplicity and complete reducibility at generic
`q` are owned by KacMoody, Part II (its 1.2, 1.3 and, for the signed modules, 1.5); at `q = ±1` in
characteristic `0` they are the classical theorems for `G`, owned by ReductiveGroups. This layer
translates them to `Rep_q(G)` and adds the statements that need the braiding.

### 3.1 Simplicity

`Δ(λ) = L(λ) = ∇(λ)` for every `λ ∈ X⁺`.

- At `q` not a root of unity, the generic algebra over `(k, q)` maps onto `U_k`, and divided powers
  are `Fᵢⁿ/[n]ᵢ!`. So `Δ(λ)` is a finite-dimensional integrable highest-weight module of highest
  weight `λ`, hence the module `V(λ)` of KacMoody, Part II 1.2, which states that `V(λ)` is the
  unique such module and is simple.
- `∇(λ) = Δ(−w₀λ)*` is then simple too, so `L(λ) = Δ(λ) = ∇(λ)`.
- At `q = 1` in characteristic `0`: through 1.8, `Δ(λ)` and `∇(λ)` are the Weyl and induced
  modules of `G`, equal to `L(λ)` by characteristic-zero complete reducibility (ReductiveGroups
  §10B, with its Layer 6). At `q = −1` apply 1.6.

*Needs:* 1.3, 1.4, 1.6, 1.8; KacMoodyPartII §1.2; QuantumEnvelopingAlgebras 3.2; ReductiveGroups
§10B.

**Checks.**

- For `q` not a root of unity the twist gives an independent argument: if `L(μ)` were a factor of
  `Δ(λ)` with `μ < λ`, then `q^((μ, μ+2ρ)) = q^((λ, λ+2ρ))` (2.3), but
  `(λ+ρ, λ+ρ) − (μ+ρ, μ+ρ) = (λ+μ+2ρ, λ−μ) > 0` and `s` is not a root of unity. At `q = ±1` the
  twist is a root of unity and this argument fails.

### 3.2 Complete reducibility

Every object of `Rep_q(G)` is a finite direct sum of `Δ(λ)`'s, and `Rep_q(G)` is
`IsFiniteSemisimpleCategory` with `SimpleClasses ≃ X⁺`: KacMoody, Part II 1.3 (and 1.5 for the
signed modules), through 3.1; at `q = ±1` in characteristic `0`, the linear reductivity of `G`
(ReductiveGroups Layer 6) through 1.8 and 1.6. In particular every object is tilting, so
`Tilt_q(G) = Rep_q(G)`. *Needs:* 3.1, 1.6, 1.8; KacMoodyPartII §§1.3, 1.5; ReductiveGroups Layer 6;
Tau Ceti `TauCeti.IsFiniteSemisimpleCategory`.

### 3.3 Tensor multiplicities

`Δ(λ) ⊗ Δ(μ) ≅ ⊕_ν Δ(ν)^(N_(λμ)^ν)`, with `N_(λμ)^ν` the classical multiplicities
(Racah–Speiser). For a root datum, `N_(λμ)^ν` is `0` unless `λ + μ − ν ∈ ℤΦ`, and is then the
multiplicity for the semisimple Lie algebra of the Cartan matrix at the dominant weights
`(⟨λ, hᵢ⟩)ᵢ`, `(⟨μ, hᵢ⟩)ᵢ`, `(⟨ν, hᵢ⟩)ᵢ`, which is the form of Tau Ceti's formula (through 1.7, the
central parts add). *Needs:* 3.2, 1.3; Tau Ceti
`TauCeti.tensorMultiplicity_eq_sum_weylSign_mul_formalCharacter_coeff`.

### 3.4 Double-braiding scalars

For `V = Δ(μ)`, set `z_V := (𝟙 ⊗ trace_V)(β_(V,−) ∘ β_(−,V))`, an endomorphism of the identity
functor.

- It acts on `Δ_(A')(λ)` by `χ_μ(λ) := Σ_ν dim Δ(μ)_ν q^((2ν, λ+ρ))`. This is computed over
  `ℚ(s)` with `s` transcendental, using complete reducibility and the twists.
- It is defined over `A' = ℤ[s, s⁻¹]`, so the same formula holds after every specialization.

*Needs:* 3.2, 2.3.

### 3.5 The quasi-minuscule tensor rule

Let `I_c` be a simple factor and `V = Δ(θ_(s,c))`, with `θ_(s,c)` its highest short root. For
`λ ∈ X⁺` put `z_c(λ) := #{i ∈ I_c : αᵢ is short and ⟨λ, hᵢ⟩ > 0}`, where every root is short in the
simply laced case.

- The nonzero weights of `V` are the short roots of `I_c`, each of multiplicity one, and `V₀` has
  dimension the number of short simple roots of `I_c`.
- For `λ, ν ∈ X⁺` with `ν ≠ λ`, `N_(λ,θ_(s,c))^ν` is `1` if `ν − λ` is a short root of `I_c` and `0`
  otherwise. For `ν = λ` it is `z_c(λ)`.
- Route: by Racah–Speiser, `N_(λ,θ_(s,c))^ν` is the sum over the weights `τ` of `V`, with
  multiplicity, of the sign `ε(w)` when `λ + τ + ρ = w(ν + ρ)`, and singular `λ + τ + ρ` contribute
  `0`. Since `⟨τ, hᵢ⟩ ≥ −1` for a short root `τ ≠ −αᵢ`, the weight `λ + τ + ρ` is dominant unless
  `τ = −αᵢ` with `αᵢ` short and `⟨λ, hᵢ⟩ = 0`. In that case `sᵢ` carries it to `λ + ρ`, which
  contributes `−1` to `ν = λ`. So `N_(λ,θ_(s,c))^λ` is `dim V₀` minus the number of short simple
  roots `αᵢ` of `I_c` with `⟨λ, hᵢ⟩ = 0`. At `λ = 0` the left side is `0`, which gives `dim V₀`.
- This is a statement about the classical numbers `N_(λμ)^ν`. It is the companion of the minuscule
  rule `TauCeti.minuscule_pieri`, and it applies to every simple type, including `E₈`, `F₄` and
  `G₂`, which have no nonzero minuscule weight. It belongs beside that rule, with the tensor
  multiplicities of LieHighestWeight §6.1, and is stated here because 8.5 and 9.6 use it.
- The hypothesis of the dimension-count lemma 4.2 for `λ` and this `V` is that every `λ + τ` is
  dominant or has `λ + τ + ρ` on a wall of `W`. By the route above it holds exactly when
  `⟨λ, hᵢ⟩ > 0` for every short simple root `αᵢ` of `I_c`.

*Needs:* 3.3; Tau Ceti `TauCeti.tensorMultiplicity_eq_sum_weylSign_mul_formalCharacter_coeff`,
`TauCeti.minuscule_pieri`.

**Checks.**

- `SL₂`: `Δ(n) ⊗ Δ(2)` is `Δ(2)` for `n = 0`, `Δ(3) ⊕ Δ(1)` for `n = 1` and `Δ(n+2) ⊕ Δ(n) ⊕ Δ(n−2)`
  for `n ≥ 2`.
- `F₄`, `V = Δ(ω₄)` of dimension `26`: the short roots whose sum with `ω₄` is dominant, and
  `z(ω₄) = 1`, give `V ⊗ V = Δ(2ω₄) ⊕ Δ(ω₃) ⊕ Δ(ω₁) ⊕ Δ(ω₄) ⊕ Δ(0)`, of dimensions
  `324 + 273 + 52 + 26 + 1 = 26²`. For `λ = ω₃ + ω₄` the multiplicity of `Δ(λ)` in `Δ(λ) ⊗ V` is
  `2`, and for `λ = ω₁` it is `0`.

### 3.6 The braiding on a tensor square

Let `λ ∈ X⁺` and `C(x) := (x, x + 2ρ)`. For `μ ∈ X⁺` with `N_(λλ)^μ ≠ 0` put
`e_μ := (C(μ) − 2C(λ))/2`.

- **The exponent.** With `γ = 2λ − μ ∈ Q⁺`, `e_μ = (λ, λ) − 2(λ, γ) + ½(γ, γ) − (γ, ρ)`, which lies
  in `(λ, λ) + ℤ`. So `L e_μ ∈ ℤ`, and `q^(e_μ) := s^(L e_μ)` is defined, although `C(μ)` and
  `2C(λ)` are halved.
- **The square.** On `H_μ := Hom(Δ(μ), Δ(λ) ⊗ Δ(λ))`, composition with `c = c_(Δ(λ),Δ(λ))` has
  square `q^(2e_μ)`, by the balancing identity and the twists of 2.3. The twist determines `c` on
  `H_μ` only up to signs.
- **The signs.** Work over `ℚ(s)` with `s` transcendental. Then `c` is diagonalizable on `H_μ` with
  eigenvalues in `{q^(e_μ), −q^(e_μ)}`. The multiplicity `a_μ^+` of `q^(e_μ)` is the multiplicity of
  the classical module `V(μ)` in `S²V(λ)`, and the multiplicity `a_μ^-` of `−q^(e_μ)` is that in
  `Λ²V(λ)`, for the simple modules of highest weights `λ` and `μ` over `ℚ`. In particular
  `a_μ^+ + a_μ^- = N_(λλ)^μ` and `a_(2λ)^+ = 1`.
- Route: let `R` be the localization of `ℚ[s]` at `(s − 1)` and `H_μ,R` the module of primitive
  vectors of weight `μ` in `V_R(λ) ⊗_R V_R(λ)`. It is a saturated submodule of a free module, so it
  is free and its reduction at `s = 1` embeds in the space of primitive vectors at `q = 1`. Both
  have dimension `N_(λλ)^μ` (3.3), so the embedding is an isomorphism. The operators
  `½(1 ± q^(−e_μ) c)` are complementary idempotents of `H_μ,R`, so their ranks are the same over
  `ℚ(s)` and at `s = 1`. There `Θ = 1 ⊗ 1` and `D = 1`, and `c` is the flip (2.3, Checks).
- **At `ℓ = ∞`.** For every field `k` with `ℓ = ∞` and every `s ∈ kˣ` with `s^L = q`, the
  characteristic polynomial of `c` on `H_μ` is `(t − q^(e_μ))^(a_μ^+) (t + q^(e_μ))^(a_μ^-)`. Route:
  the characteristic polynomial of `c` on a weight space of `V_(A')(λ) ⊗ V_(A')(λ)`,
  `A' = ℤ[s, s⁻¹]`, is a product over `μ` of powers of these polynomials, with exponents the weight
  multiplicities of `Δ(μ)`, and it specializes to `k`. Descending induction on `μ` isolates one
  factor at a time, because `Δ(μ)_μ` has dimension one.

*Needs:* 1.3, 2.2, 2.3, 3.1, 3.2, 3.3; QuantumEnvelopingAlgebras §§4.1, 4.2.

**Checks.**

- `SL₂`, `λ = ω`, `L = 2`: `e_(2ω) = 1/2` and `e_0 = −3/2`, and the eigenvalues are `s` and `−s⁻³`,
  as in the Conventions.
- `F₄`, `λ = ω₄`, with `(ω₄, ω₄) = 2` and `C(ω₄) = 24`: on `Δ(μ)` for `μ = 0, ω₄, 2ω₄, ω₃, ω₁` the
  braiding is `q⁻²⁴, q⁻¹², q², −1, −q⁻⁶`. Here `C(μ) = 0, 24, 52, 48, 36`. For the signs,
  `dim S²V = 351` and `Δ(2ω₄)` lies in `S²`; from the dimensions of 3.5's Check the only way to
  complete `324` to `351` is `324 + 26 + 1`. The twists of `Δ(0)` and `Δ(2ω₄)` are `1` and `q⁵²`, so
  they coincide when `q⁵² = 1`, and the eigenvalues of the braiding still differ unless `q²⁶ = 1`.

### Dependencies

Layers 1 and 2; KacMoodyPartII §§1.2, 1.3, 1.5; QuantumEnvelopingAlgebras §§3.2, 4.1, 4.2;
ReductiveGroups Layer 6 and §10B; Tau Ceti `TauCeti.IsFiniteSemisimpleCategory`, the Racah–Speiser
formula, `TauCeti.minuscule_pieri`.

## Layer 4: Weyl filtrations of tensor products, elementary part (any field, any `q`)

**Target.** `Δ(λ) ⊗ Δ(μ)` has a Weyl filtration, with `(Δ(λ) ⊗ Δ(μ) : Δ(ν)) = N_(λμ)^ν`.
Equivalently, `∇ ⊗ ∇` has a dual Weyl filtration.

No elementary proof in all types is known: all known general proofs use crystal or canonical
bases (Andersen–Stroppel–Tubbenhauer, supplementary notes, Claim 3.10.1). Sawin's elementary
argument does not supply one. His Proposition 3 says that every `U_A`-lattice `W` in a sum of Weyl
modules over `ℚ(q)` specializes to a Weyl-filtered module. That is false as stated: for the
dual-Weyl lattice of `V(λ)` the specialization is `∇(λ)`, which is not Weyl-filtered for `SL₂`,
`λ = ℓ`. The proof assumes that `U_A · w` is saturated in `W`. His Corollary 3 (the target) is
true, but by the based-module results of Layer 6, not by that argument. This layer proves the
target where an elementary argument exists, and Layer 6 proves it in general.

### 4.1 Reduction to the simply connected case and to fundamental weights

For every root datum `G`, the target for `G` follows from the target for the simply connected
semisimple datum `G_sc` of 1.7: through `X ⊆ X̃ = P_G ⊕ X̄`, `Δ(λ) ⊗ Δ(μ)` is the module
`Δ(λ̄_sc) ⊗ Δ(μ̄_sc)` of `Rep_q(G_sc)` placed in degree `λ̄ + μ̄` of the `X̄`-grading, where
`λ = λ_sc + λ̄`, and Weyl filtrations, multiplicities and the numbers `N_(λμ)^ν` (3.3) correspond.
For simply connected `G`: if `Δ(λ) ⊗ Δ(ωᵢ)` is Weyl-filtered for all `λ ∈ X⁺` and all `i`, the
target holds.

- Route: induction on the second factor `λ`, for the order `μ ≤_ℚ λ`, meaning
  `λ − μ ∈ ℚ_(≥0)Φ⁺`.
- For `λ ≠ 0` pick `i` with `⟨λ, hᵢ⟩ > 0`, so that `λ − ωᵢ` is dominant and `λ − ωᵢ <_ℚ λ`.
  Then there is `0 → Δ(λ) → Δ(λ − ωᵢ) ⊗ Δ(ωᵢ) → M → 0` with `M` Weyl-filtered by factors `<_ℚ λ`.
- Tensor on the left with `Δ(λ')`, and use that the kernel of a surjection of Weyl-filtered
  modules is Weyl-filtered (1.5).
- This is Andersen–Stroppel–Tubbenhauer, supplementary notes to arXiv:1503.00224, Claim 3.10.2,
  in dual form.

*Needs:* 1.5, 1.7.

### 4.2 The dimension-count lemma

In all types: let `V` be finite-dimensional with weights `ν₁ ≥ … ≥ ν_n` listed with multiplicity,
and suppose each `λ + ν_j` is dominant or has `λ + ν_j + ρ` on a wall of `W`. Then `Δ(λ) ⊗ V` has
a Weyl filtration with factors `Δ(λ + ν_j)` for dominant `λ + ν_j`, and likewise `V ⊗ Δ(λ)`.

- Route: `M_j := U·{v_λ ⊗ w₁, …, v_λ ⊗ w_j}` is a filtration whose subquotients are generated by
  primitive vectors of weight `λ + ν_j`. They are therefore quotients of `Δ(λ + ν_j)`, or zero
  when `λ + ν_j` is not dominant.
- Brauer–Klimyk, `ch Δ(λ) · ch V = Σ_j ch_(λ+ν_j)` (signed Weyl characters), makes the
  dimensions add up only if every quotient map is an isomorphism.
- It applies to minuscule `ωᵢ` for every `λ`, and to every `V` once `λ` is far enough inside the
  dominant chamber.

*Needs:* 1.3, 1.2.

### 4.3 Type `A`

For every root datum whose Cartan matrix is of type `A` (on each simple factor): the
fundamental weights of `G_sc` are minuscule, so 4.1 and 4.2 prove the target, with no further
input. This includes `SL_n`, `GL_n`, `PGL_n` and the intermediate forms, and in particular `SL₂`,
`PGL₂` and `GL₂`. *Needs:* 4.1, 4.2.

**Checks.**

- `PGL₂`, where `X⁺ = ℕα` and `α` is not minuscule: for `λ = nα` with `n ≥ 1`, every
  `λ + ν` (`ν ∈ {α, 0, −α}`) is dominant, so 4.2 also applies directly to `Δ(λ) ⊗ Δ(α)`.

### Examples

- The non-minuscule fundamental weights, where 4.2 does not apply and Layer 6 is needed, are:
  `B_n`: `i < n`; `C_n`: `i > 1`; `D_n`: `2 ≤ i ≤ n−2`; `E₆`: `i ∉ {1, 6}`; `E₇`: `i ≠ 7`;
  `E₈`, `F₄`, `G₂`: all `i`.

### Dependencies

Layer 1.

## Layer 5: canonical bases in finite type

The canonical basis, its PBW characterization and its compatibility with Weyl lattices come from
KacMoody, Part II, together with Lusztig's bar involution `ψ` and the involutions `ψ_λ`; Lusztig's
form comes from QuantumEnvelopingAlgebras 1.0; `ψ` on `U̇_A` and on `V_A(λ)` and the relation of
`Θ` with `ψ` are the finite-type cases of KacMoody, Part II's Layer 7, recorded in 5.1. This layer
adds what Layer 6 needs on top: `ψ` on `U_A` and `U_A^±`, the comparison of Lusztig's form with
QuantumEnvelopingAlgebras' pairing `p`, and the transport of `𝐁` to `U⁺`. The output is exactly
the input of Lusztig's based-module theorem, which is the route of Paradowski (1994, Theorem 3.3)
and Kaneda (1998, Corollary 1.9) to good filtrations, as cited by Andersen–Stroppel–Tubbenhauer
(supplementary notes, Claim 3.10.1). The involution on tensor products is built from Layer 2's
`Θ`.

In the sources, Saito's PBW theorem for non-simply-laced types (5.3) uses Kashiwara's crystal
lattice `L(∞)`, and Lusztig 1993 proves the compatibility of the canonical basis with Weyl
lattices (5.5) geometrically (Chapter 14, the signed basis of `f`, through the geometric
realization of `f`; see also Lusztig 1991). KacMoody, Part II supplies both in finite type,
through Kashiwara's global bases together with the unitriangularity of the bar involution on PBW
bases (its 5.5–5.6 and 6.3): this layer consumes its contracts (P), (G1), (G2) and (W), listed under
Exact supplier contracts.

### 5.1 The bar involution and `Θ`

`ψ` is Lusztig's ring involution of `U` with `v ↦ v⁻¹`, `Eᵢ ↦ Eᵢ`, `Fᵢ ↦ Fᵢ`, `K_y ↦ K_(−y)`
(KacMoodyPartII §0.1), and `ψ_λ(u v_λ) = ψ(u) v_λ` its involution of `V(λ)` (KacMoodyPartII
§5.2). This roadmap's own target:

- `ψ` preserves `U_A` and `U_A^±`.

The rest of this section is the finite-type case of KacMoodyPartII Layer 7:

- `ψ` preserves `U̇_A`, with `ψ(u1_λ) = ψ(u)1_λ`. Owned by KacMoodyPartII §7.3.
- `ψ_λ` preserves `V_A(λ)`: `V(λ)` with the basis `{G⁻_λ(b)}` is a based module over `ℤ` with
  `M_A = V_A(λ)` and `ψ_M = ψ_λ`, and `ψ_M` preserves `M_A`. Owned by KacMoodyPartII §§7.4, 7.8.
- `Θ` satisfies `Θ · (ψ ⊗ ψ)(Θ) = 1` and `Θ Δ(u) = Δ̄(u) Θ`, where `Δ̄ = (ψ ⊗ ψ) ∘ Δ ∘ ψ`. So
  `Θ⁻¹ = (ψ ⊗ ψ)(Θ)` is Lusztig's quasi-R-matrix, which satisfies `Δ(u) Θ⁻¹ = Θ⁻¹ Δ̄(u)` (Lusztig
  1993, Theorem 4.1.2 and Corollary 4.1.3; his `Θ_(αᵢ) = −(vᵢ − vᵢ⁻¹) Fᵢ ⊗ Eᵢ`). Owned by
  KacMoodyPartII §7.5, through `Θ = (ψ ⊗ ψ)(Θ^L)` (2.1).

*Needs:* 2.1; KacMoodyPartII §§0.1, 5.2, 7.3, 7.4, 7.5, 7.8;
QuantumEnvelopingAlgebras §§3.1, 4.1, 5.3.

**Checks.**

- For `sl₂` with the coproduct of the Conventions, `Θ = 1 ⊗ 1 + (v − v⁻¹) F ⊗ E + ⋯` satisfies
  `Θ Δ(u) = Δ̄(u) Θ`, and not `Δ(u) Θ = Θ Δ̄(u)`.

### 5.2 The form

Lusztig's symmetric form `(−,−)` on `U^-`, normalized by `(Fᵢ, Fᵢ) = (1 − vᵢ⁻²)⁻¹` (Lusztig 1993,
Proposition 1.2.3), and its nondegeneracy in each degree are QuantumEnvelopingAlgebras 1.0's, on
`f`, identified with `U^-` by `θᵢ ↦ Fᵢ` (QuantumEnvelopingAlgebras 1.3). KacMoody, Part II writes
it `(·,·)_L` (its Conventions) and relates it to Kashiwara's form (its 5.4). This roadmap's own
target is the comparison:

- Comparison with QuantumEnvelopingAlgebras 1.4's pairing `p` (`p(Eᵢ, Fⱼ) = δᵢⱼ (vᵢ − vᵢ⁻¹)⁻¹`):
  for the Chevalley anti-involution `τ` (`Fᵢ ↦ Eᵢ`, reversing products) and `y, y' ∈ U^-_(−ν)`,
  `p(τ(y), y') = v^(−(ν,ν)/2) · (y, y')`, where `(ν, ν)/2 ∈ ℤ`.

*Needs:* KacMoodyPartII §5.4; QuantumEnvelopingAlgebras §§1.0, 1.3, 1.4.

**Checks.**

- In rank one, `p(E², F²) / (F², F²) = vᵢ⁻⁴`.

### 5.3 PBW bases

For each reduced expression `𝐢` of `w₀`, let `F̄_𝐢^(c) = F̄_(β₁)^(c₁) ⋯ F̄_(β_N)^(c_N)` be the
PBW monomials built from the barred braid automorphisms `T̄ᵢ = ψTᵢψ`, where `Tᵢ` and the root
vectors are those of QuantumEnvelopingAlgebras 2.1–2.2 and the monomials are those of 3.2 after
applying `ψ`.

- The `ℤ[v⁻¹]`-span `𝓛⁻` of `{F̄_𝐢^(c)}` does not depend on `𝐢`, and equals
  `U⁻_A ∩ ψ(L(∞))⁻`.
- The classes of the `F̄_𝐢^(c)` in `𝓛⁻/v⁻¹𝓛⁻` form a `ℤ`-basis that does not depend on `𝐢` as a set.

Both are KacMoody, Part II's contract (P) (its 6.3), Saito's theorem in all finite types. With
the unbarred `Tᵢ` of QuantumEnvelopingAlgebras the same holds for `ℤ[v]` and `v → 0`, but not for
`ℤ[v⁻¹]`. In simply-laced types there is also the algebraic route of Lusztig 1990 (JAMS 3),
§§2–3, and Lusztig 1993, Chapter 42 (the ADE case). *Needs:* 5.1, 5.2; KacMoodyPartII §6.3;
QuantumEnvelopingAlgebras §§2.2, 3.2.

**Checks.**

- In type `A₂` the lattices built from the unbarred `Tᵢ` over `ℤ[v⁻¹]` differ for the words `121`
  and `212`: `T₁(F₂) = F₂F₁ − vF₁F₂`, and `F₂F₁ = (F₂F₁ − vF₁F₂) + v·F₁F₂` needs the coefficient
  `v`.

### 5.4 The canonical basis `𝐁`

- For each `c` there is a unique `ψ`-invariant `b(c) ∈ F̄_𝐢^(c) + v⁻¹𝓛⁻`, and it is Kashiwara's
  lower global basis element `G(b_𝐢(c))⁻` (KacMoody, Part II's contract (G2)).
- `𝐁 = {b(c)}` does not depend on `𝐢`. It is an `A`-basis of `U_A^-`, weight-homogeneous, and
  contains every `Fᵢ^(n)` (contract (G1)).
- Characterization: `𝐁 ∪ −𝐁 = {x ∈ U_A^- : ψ x = x, (x, x) ∈ 1 + v⁻¹ℤ[[v⁻¹]]}` (contract (G1)).
- The same holds for `U^+` through the Chevalley involution.

*Needs:* 5.3; KacMoodyPartII §§5.6, 6.3.

### 5.5 Compatibility with Weyl lattices

For `λ ∈ X⁺` put `𝐁(λ) := {b ∈ 𝐁 : b v_λ ≠ 0}`. Then:

- `{b v_λ : b ∈ 𝐁(λ)}` is an `A`-basis of `V_A(λ)`;
- the kernel of `U_A^- → V_A(λ)`, `x ↦ x v_λ`, is spanned by `𝐁 ∖ 𝐁(λ)`;
- each `b v_λ` is `ψ_λ`-invariant.

This is KacMoody, Part II's contract (W) (its 5.6 and 6.4), through the global basis. The
geometric proof is Lusztig 1993, Chapter 14 (the signed basis of `f`), with Chapters 16–19.
*Needs:* 5.4; KacMoodyPartII §§5.6, 6.4; QuantumEnvelopingAlgebras 4.1.

### Dependencies

Layer 2; KacMoodyPartII §§0.1, 5.2, 5.4–5.6, 6.3, 6.4, 7.3–7.5, 7.8;
QuantumEnvelopingAlgebras §§1.0, 1.3, 1.4, 2.1–2.2, 3.1–3.2, 4.1, 5.3.

## Layer 6: based modules and Weyl filtrations, integrally (all types)

Everything in this layer is stated over `A = ℤ[v, v⁻¹]` for Lusztig's based modules (Lusztig 1993,
Chapter 27), and every statement over a field is obtained by base change (6.4). The generic
algebra `U` is over `ℚ(v)`, and `U̇_A` is the modified integral form (QuantumEnvelopingAlgebras
5.3). The Chapter 27 locators below were checked against secondary sources that restate the
cited statements, not against Lusztig 1993 itself: Bao–Wang 2016 (§2, with Theorem 2.7 for 27.3.2
and Remark 2.10 listing 27.1.1–27.1.8 and 27.2.1–27.2.2 as finite-type results), Bao–Song (§2) and
Lan (§2), all in arXiv numbering.

Based modules, `V(λ)` as a based module and the canonical bases of `V(λ₁) ⊗ ⋯ ⊗ V(λ_r)` are
KacMoody, Part II's (its Layer 7, for every symmetrizable datum, over `ℤ` in finite type); 6.1 and
the last item of 6.2 record the finite-type cases used here. This layer's own targets are the
integrality of the involution of a tensor product of two finite-dimensional based modules and
their based tensor product (6.2), the filtration theorem (6.3) and base change (6.4).

### 6.1 Based modules

(Lusztig 1993, 27.1.2, conditions (a)–(d), restated as Lan, §2, conditions (1)–(4).) In this
layer a based module is a finite-dimensional based module over `ℤ` in the sense of KacMoodyPartII
§7.4: a finite-dimensional type-1 `U`-module `M` with a `ℚ(v)`-basis `B` of weight vectors whose
`A`-span `M_A` is stable under `U̇_A`, whose antilinear map `ψ_M` fixing every `b ∈ B` satisfies
`ψ_M(u m) = ψ(u) ψ_M(m)`, and whose `(ℚ[[v⁻¹]] ∩ ℚ(v))`-span, with the classes of `B` modulo
`v⁻¹`, is a basis at `v = ∞` for Lusztig's operators. Morphisms are those of KacMoodyPartII §7.4
(27.1.3): `U`-linear maps `f` with `f(B) ⊆ B' ∪ {0}` such that `B ∩ ker f` is a basis of
`ker f`. Owned by KacMoodyPartII §7.4.

- `(V(λ), 𝐁(λ)v_λ)` is a based module, with `M_A = V_A(λ)` and `ψ_M = ψ_λ` (Bao–Wang 2016, §2,
  "a basic example"). Owned by KacMoodyPartII §7.8; its basis `{G⁻_λ(b)}` is `𝐁(λ)v_λ`, the
  nonzero `G(b')⁻v_λ` (KacMoodyPartII §7.1, and 5.4 for `𝐁 = {G(b')⁻}`).

*Needs:* 5.5; KacMoodyPartII §§7.1, 7.4, 7.8.

### 6.2 Tensor products of based modules

(Lusztig 1993, 27.3.1–27.3.2 and 27.3.6, modelled on 24.3.3, which treats
`^ωΛ_(λ₁) ⊗ Λ_(λ₂)`; restated, and extended beyond finite type when one factor is `V(λ)`, as
Bao–Wang 2016, Theorem 2.7 and the paragraph before Theorem 2.9.)
For based modules `(M, B)` and `(M', B')`:

- `ψ := Θ⁻¹ ∘ (ψ_M ⊗ ψ_(M'))`, with `Θ⁻¹ = (ψ ⊗ ψ)(Θ)` Lusztig's quasi-R-matrix (5.1), is the
  antilinear involution `Ψ` of `M ⊗ M'` with `ψ(u m) = ψ(u) ψ(m)` of KacMoodyPartII §7.5, which
  owns it. It preserves `M_A ⊗_A M'_A`, because `Θ` is integral (2.1).
- For each `(b, b') ∈ B × B'` there is a unique `ψ`-invariant
  `b ◇ b' ∈ b ⊗ b' + Σ v⁻¹ℤ[v⁻¹] · (b₁ ⊗ b₁')`, the sum over pairs below `(b, b')` in Lusztig's
  partial order (27.3.1).
- `B ◇ B'` is an `A`-basis of `M_A ⊗_A M'_A`, and `(M ⊗ M', B ◇ B')` is a based module (27.3.2).
- For `λ₁, …, λ_r ∈ X⁺` the module `V(λ₁) ⊗ ⋯ ⊗ V(λ_r)` is a based module whose `A`-form is
  `V_A(λ₁) ⊗_A ⋯ ⊗_A V_A(λ_r)` (27.3.6), its basis being the canonical basis
  `{b₁ ◇ ⋯ ◇ b_r}`. Owned by KacMoodyPartII §7.8 (its `T^λ` with no factor `^ωV(λ_j)`).

*Needs:* 6.1, 5.1, 2.1; KacMoodyPartII §§7.2, 7.5, 7.8.

### 6.3 The filtration theorem

(Lusztig 1993, 27.1.8 and 27.2.3, with 27.1.4 for quotients; the proof goes through 27.1.7 and
the canonical basis of `U̇`, Chapters 25–26. Restated as Bao–Song, §2, statement (a), and Lan, §2,
the Proposition citing 27.1.8.) Let
`(M, B)` be a based module. For `λ ∈ X⁺` let `M[≥λ]` (respectively `M[>λ]`) be the sum of the
isotypic components of `M` of types `ν ≥ λ` (respectively `ν > λ`), which exist by KacMoody,
Part II's contract (C).

- `B ∩ M[≥λ]` is a basis of `M[≥λ]`, and `B ∩ M[>λ]` a basis of `M[>λ]` (27.1.8). So `M[≥λ]` and
  `M[>λ]` are based submodules, `M/M[≥λ]` with the image of `B ∖ M[≥λ]` is a based module
  (27.1.4), and `M[≥λ] ∩ M_A` is an `A`-direct summand of `M_A`, stable under `U̇_A`.
- `M[≥λ]/M[>λ]` is isomorphic, as a based module, to `(V(λ), 𝐁(λ)v_λ)^⊕n_λ`, the summands indexed
  by the subset `B[λ]^hi ⊆ B` of 27.2.3, where `n_λ = |B[λ]^hi|` is the multiplicity of `V(λ)` in
  `M`.
- Hence, for every upward-closed `S ⊆ X⁺` the sum `M_S` of the isotypic components of types in
  `S` is spanned by `B ∩ M_S`, and if `S' = S ⊔ {ν}` is also upward closed then
  `M_(S') ∩ M_A / M_S ∩ M_A ≅ V_A(ν)^⊕n_ν` as `U̇_A`-modules (since `M_S ∩ M[≥ν] = M[>ν]`).
  Ordering the types of `M` compatibly with `≤`, larger weights first, gives a filtration
  `0 = F₀ ⊂ F₁ ⊂ ⋯ ⊂ F_n = M_A` by `U̇_A`-submodules that are `A`-direct summands, with
  `F_j/F_(j−1) ≅ V_A(λ_j)^⊕n_(λ_j)`.
- Lusztig's proof of 27.1.8 passes through the canonical basis of `U̇` (Lusztig 1993, Chapters
  25–26) and its compatibility with `^ωΛ_λ ⊗ Λ_μ`. These are part of this target.

*Needs:* 6.1, 6.2, 5.5; KacMoodyPartII §1.3; QuantumEnvelopingAlgebras 5.3.

### 6.4 Base change: every ring, every field and every `q`

Let `R` be a commutative `A`-algebra, for instance a field `k` with `v ↦ q` for any `q ∈ kˣ`.

- For every based module `(M, B)`, `R ⊗_A M_A` is a unital `R U̇`-module with a filtration by
  `R`-direct summands whose subquotients are `R ⊗_A V_A(λ_j)^⊕n_(λ_j)`, by 6.3 (a filtration by
  `A`-direct summands stays one after `R ⊗_A −`).
- For `R = k` and `M = V(λ₁) ⊗ ⋯ ⊗ V(λ_r)` (the last item of 6.2), `R ⊗_A V_A(λ_j) = Δ(λ_j)`
  (1.3), so `Δ(λ₁) ⊗ ⋯ ⊗ Δ(λ_r)` has a Weyl filtration whose multiplicities are the generic ones. For
  `r = 2` they are the `N_(λμ)^ν` of 3.3: this is Layer 4's target in all types (Paradowski 1994,
  Theorem 3.3; Kaneda 1998, Corollary 1.9; as cited by Andersen–Stroppel–Tubbenhauer,
  supplementary notes, Claim 3.10.1). Dually, by 1.4, `∇(λ) ⊗ ∇(μ)` has a dual Weyl
  filtration.
- For `R = ℤ` with `v ↦ 1`, `R ⊗_A V_A(λ)` is the Weyl lattice of the split group over `ℤ`
  (QuantumEnvelopingAlgebras 4.2), and the filtration of `V_ℤ(λ) ⊗_ℤ V_ℤ(μ)` by `ℤ`-direct summands
  with Weyl-lattice subquotients specializes to every field; this is Kaneda's theorem at `v = 1`.

*Needs:* 6.3, 1.3, 1.4, 3.3; QuantumEnvelopingAlgebras 4.2.

**Checks.**

- For `sl₂` with `μ = 1`, `B ◇ B'` and the filtration of `V_A(n) ⊗ V_A(1)` agree with 4.2: the
  subquotients are `V_A(n+1)` and, for `n ≥ 1`, `V_A(n−1)`.

### Dependencies

Layers 1, 2, 3 and 5; KacMoodyPartII §§1.3, 7.1, 7.2, 7.4, 7.5, 7.8;
QuantumEnvelopingAlgebras §§4.2, 5.3.

## Layer 7: linkage (any field, `ℓ` finite)

This layer proves the strong linkage principle once, for every field `k`, every root of unity
`q ∈ kˣ` and every root datum, with `ℓ` and the `ℓ_β` as in the Conventions: `ℓ = ord(q²)` for
`q² ≠ 1` (in any characteristic, including the mixed case `q² ≠ 1`, `char k = p > 0`) and
`ℓ = p` for `q = ±1` in characteristic `p`. The route is Andersen's quantum version of Jantzen's
proof for algebraic groups, through induction from the quantum Borel subalgebra.

### 7.1 Quantum induction and the vanishing theorems

Let `B_k ⊆ U_k` be the subalgebra generated by the `Fᵢ^(n)` and the toral generators `K_y`,
`[K_y; c choose m]`, and call a `B_k`-module (a `U_k`-module) type 1 when it is the sum of its
weight spaces for the characters `μ ∈ X` (as in 1.1) and, for each `i`, every vector is killed by
`Fᵢ^(n)` (and `Eᵢ^(n)`) for all large `n` (Hodge–Karuppuchamy–Scott, §2.5). For a type-1
`B_k`-module `N`, `H⁰_q(N)` is the largest type-1 `U_k`-submodule of `Hom_(B_k)(U_k, N)`, and
`H^i_q` are its right derived functors (Andersen 2003, §1, as restated in
Hodge–Karuppuchamy–Scott, §2.5, arXiv numbering). Write `H^i_q(λ)` for
`N = k_λ`.

- Frobenius reciprocity `Hom_(U_k)(M, H⁰_q(N)) ≅ Hom_(B_k)(M, N)`, and the tensor identity
  `H^i_q(M ⊗ N) ≅ M ⊗ H^i_q(N)` for `M` in `Rep_q(G)`.
- `H⁰_q(λ) ≅ ∇(λ)` for `λ ∈ X⁺` (Andersen–Polo–Wen 1991, Proposition 3.3, as cited by
  QuantumEnvelopingAlgebras), and `H⁰_q(λ) = 0` for `λ ∉ X⁺`.
- Kempf vanishing: `H^i_q(λ) = 0` for `i > 0` and `λ ∈ X⁺`, for every field and every `q ∈ kˣ`
  (Ryom-Hansen, Theorem 5.5, arXiv numbering, stated for `char k > 0` and every order of `q`,
  with the opposite sign convention for dominance; its §1 records that Kaneda's universal
  coefficient theorems give the vanishing over `A` itself, hence after every specialization).
  Route (Ryom-Hansen, §§2–5): factor `H⁰_q` along a reduced expression of `w₀` into rank-one
  Demazure functors, and use the Demazure-module theorem of the next item to show that the
  Demazure modules of `V_A(λ)` have `A`-free filtrations compatible with each step. Ryom-Hansen
  computes the derived functors of Joseph's induction, and through them `H^•_q`, from resolutions
  by modules `E ⊗ k_ν` with `E` in `Rep_q(G)` (his Lemmas 4.4–4.5), which exist by the ampleness
  item below.
- Demazure modules (Kashiwara 1993, as restated over `A` by Ryom-Hansen, §§3.2–3.6; part of this
  target). Let `λ ∈ X⁺`, let `{G_λ(b) : b ∈ B(λ)}` be the global basis of `V_A(λ)` (KacMoody,
  Part II 5.5, with 6.4 identifying `V_A(λ)`), with the crystal `B(λ)`, its operators `ẽᵢ`,
  `f̃ᵢ` and its functions `εᵢ`, `φᵢ` (KacMoody, Part II 2.2 and 3.2), and for `w ∈ W` let `v_(wλ)`
  be the extremal vector of weight `wλ` (KacMoody, Part II 5.5) and `V_(A,w)(λ) := U⁺_A v_(wλ)` the
  Demazure module. Then there is `B_w(λ) ⊆ B(λ)` such that `{G_λ(b) : b ∈ B_w(λ)}` is an
  `A`-basis of `V_(A,w)(λ)`; `ẽᵢ B_w(λ) ⊆ B_w(λ) ⊔ {0}` for
  every `i`; `B_w(λ) = ⋃_(k ≥ 0) f̃ᵢ^k B_(sᵢw)(λ) ∖ {0}` when `ℓ(sᵢw) < ℓ(w)`; and every `i`-string of
  `B(λ)` meets `B_w(λ)` in the whole string, in its highest element alone, or not at all
  (Ryom-Hansen, (3.5.1)–(3.5.4), the last citing Kashiwara 1993, Theorem 3.3.3). Consequently, for
  each `i`, the intersections of `V_(A,w)(λ)` with the sums `W^l_i` of the isotypic components of
  `V(λ)` of highest weight at least `l` for the rank-one subalgebra of `i` filter it by
  `A`-direct summands stable under the `Eᵢ^(n)` and the toral generators, whose subquotients are
  direct sums of Weyl lattices of the rank-one subalgebra of `i` and of free modules of rank one
  on which `hᵢ` has weight `l > 0` (Ryom-Hansen, Lemma 3.4 and its proof); the filtration stays
  one after base change to every `k` (his §3.7). Route (Ryom-Hansen,
  Lemmas 3.1–3.3, from Kashiwara 1993): `W^l_i ∩ V_A(λ)` is the `A`-span of the `G_λ(b)` with
  `εᵢ(b) + φᵢ(b) ≥ l`; modulo `W^(l+1)_i`, the divided powers `Eᵢ^(k)` and `Fᵢ^(k)` act on the
  classes of the `G_λ(b)` with `εᵢ(b) + φᵢ(b) = l` by the rank-one formulas along `i`-strings, up
  to units of `A`, refining the string property of KacMoody, Part II 5.5; and if a subspace
  `N ⊆ V(λ)` stable under the `Eᵢ^(n)` and the toral generators is spanned by the `G_λ(b)`,
  `b ∈ B_N`, then `Σ_n Fᵢ^(n) N` is spanned by the `G_λ(b)`, `b ∈ ⋃_n f̃ᵢⁿ B_N ∖ {0}`, over
  `ℚ(v)`, and its intersection with `V_A(λ)` over `A`. Induct on `ℓ(w)`, starting from
  `V_(A,1)(λ) = A v_λ`.
- Ampleness (part of this target): there is `c ≥ 0` such that `H^i_q(μ) = 0` for every `i > 0`
  and every `μ ∈ X` with `⟨μ, hᵢ⟩ ≥ c` for all `i`. Ryom-Hansen takes it from Andersen–Wen 1992
  (his (4.4.1), with his sign convention), under their restriction on `ord(q)` (next item); his
  §§1.6 and 3.7 record that Andersen–Paradowski 1995, which removes that restriction, is
  incorrect in the generality stated there, and that Kaneda filled the gap (Kaneda 2000, and
  Kaneda's cohomology of quantum algebras over `A`, both as cited there).
- Grothendieck vanishing: for every finite-dimensional type-1 `B_k`-module `N`, `H^i_q(N)` is
  finite-dimensional and vanishes for `i > |Φ⁺|`. For `N = k_μ`, `μ ∈ X`, this is Andersen 2003,
  Theorems 2.1 and 3.9, as restated in Hodge–Karuppuchamy–Scott, Proposition 2.7; the general case
  follows by induction on `dim N`, since a nonzero vector of minimal weight spans a submodule
  `k_μ`. Route: the factorization of `H⁰_q` into `|Φ⁺|` rank-one functors of the Kempf item, each
  of cohomological dimension at most one and preserving finite dimension. Andersen 2003 takes
  this theorem from Andersen–Wen 1992, whose standing hypothesis is that `ord(q)` is odd and
  prime to `3` in type `G₂` (Hodge–Karuppuchamy–Scott, §2.5); here it is a target for every `q`,
  by this route.
- Every statement holds for `G` as soon as it holds for `G_sc`, by the coset decomposition of 1.7
  applied to `B_k`.
- At `q = 1`, through 1.8 and the same identification for the Borel subgroup, `H^i_1(λ)` is the cohomology of the line bundle of weight `λ` on the
  flag variety of `G`, and Kempf vanishing is SchubertGeometry S5.5–S5.6, with S3.2 identifying the sections with the `∇(λ)` of ReductiveGroups §10B. At
  `q = −1` the sign comparison of 1.6 extends to `B_k` (`Ψ` fixes every `1_λ`).

*Needs:* 1.1, 1.3, 1.4, 1.6, 1.7, 1.8; KacMoodyPartII §§2.2, 3.2, 5.5, 6.4;
QuantumEnvelopingAlgebras §§3.2, 5.3; ReductiveGroups §10B; SchubertGeometry S3.2, S5.5–S5.6;
Mathlib `CategoryTheory.Abelian.Ext`.

**Checks.**

- The type-1 condition cannot be weakened to local nilpotence of each `Fᵢ^(n)`: at `q = 1` in
  characteristic `p`, `(Fᵢ^(n))^p = ((np)!/(n!)^p)·Fᵢ^(np) = 0`, since `p` divides that
  multinomial coefficient, so every weight module would qualify, among them `U_k^- ⊗ k_μ` with
  `B_k` acting by left multiplication, which is not type 1 because `Fᵢ^(n)·(1 ⊗ 1) ≠ 0` for every
  `n`.
- `SL₂`, `λ = nω`: `B(λ)` is one `1`-string `b₀, …, b_n`, `B_1(λ) = {b₀}` and `B_s(λ) = B(λ)`, and
  `V_(A,s)(λ) = U⁺_A F^(n)v_λ` is all of `V_A(λ)`, since `E^(k)F^(n)v_λ = F^(n−k)v_λ`.

### 7.2 The strong linkage principle

For `λ, μ ∈ X`, `μ` is strongly linked to `λ`, written `μ ↑ λ`, if there are positive roots
`β₁, …, β_r` and integers `n₁, …, n_r` with `λ = λ₀ ≥ λ₁ ≥ ⋯ ≥ λ_r = μ`, where
`λ_j = s_(β_j, n_j) · λ_(j−1)` for the generators `s_(β,n)` of `W_ℓ` (0.2). Then `μ ↑ λ` implies
`μ ∈ W_ℓ · λ` and `μ ≤ λ`. Let `k` be any field and `q ∈ kˣ` a root of unity, with `ℓ` finite.

- Strong linkage: let `λ ∈ X` with `λ + ρ` dominant, `w ∈ W` and `i ≥ 0`. If `L(μ)` is a
  composition factor of `H^i_q(w · λ)`, then `μ ↑ λ`. In particular, if `L(μ)` is a composition
  factor of `∇(λ)` or of `Δ(λ)` (by duality, 1.4), then `μ ↑ λ`.
- Linkage: if `Ext¹(L(λ), L(μ)) ≠ 0` then `λ ∈ W_ℓ · μ` and `λ ≠ μ`. So the highest weights of
  the composition factors of an indecomposable module lie in one `W_ℓ`-dot orbit, and `Rep_q(G)`
  is the direct sum of its blocks over the `W_ℓ`-dot orbits in `X⁺`.
- Sources, with these hypotheses: for `q² ≠ 1` and `k` of any characteristic, Andersen 2003,
  Theorems 3.1 and 3.13 (strong linkage) and Theorem 4.3 and Corollary 4.4 (linkage), restated
  with these locators and hypotheses as the strong linkage theorem of Hodge–Karuppuchamy–Scott,
  §2.5, Theorem 3. Andersen's group, generated by the `s_(β, nℓ_β)` with `ℓ = ord(q²)` and
  `ℓ_β = ℓ/gcd(ℓ, d_β)`, is the `W_ℓ` of 0.2 (Hodge–Karuppuchamy–Scott, §2.4.3); for even
  `ord(q)` see also Andersen–Stroppel–Tubbenhauer, Assumption 2.1, which refers the even case to
  Andersen 2003. For `q = 1` in characteristic `p` this is Jantzen 1987, Part II, 6.13 (strong
  linkage) and 6.17 (linkage), for the reductive group `G` through 1.8; for `q = −1` apply 1.6.
- Route (uniform in `q`; Jantzen 1987, Part II, 6.15–6.16, and Andersen 2003, §3): induction on
  `λ` along `≤`, comparing `H^•_q(w · λ)` and `H^•_q(s w · λ)` through the rank-one induction from
  the minimal parabolic of a simple root, where the rank-one computation (in `U_k(sl₂)` with
  parameter `qᵢ`) produces exactly the reflections `s_(β, nℓ_β)`; the inputs are 7.1 and the
  Euler characteristic `Σ_i (−1)^i ch H^i_q(λ) = ch_λ` (signed Weyl character, 1.2).
- In characteristic `0` the block decomposition also follows from the `z_V` scalars (Sawin,
  Corollary 6, through 3.4, for simply connected simple data, and for every `G` by 1.7 and the
  factorwise argument of 9.5).

*Needs:* 7.1, 0.2, 1.2, 1.4, 1.6, 1.7.

**Checks.**

- `SL₂` with `q² ≠ 1` a root of unity of any order, in any characteristic: `ℓ = ord(q²)` and
  `W_ℓ · n = {n + 2ℓm} ∪ {−n − 2 + 2ℓm}`. In `Δ(ℓ)`, `E F^(j)v = [ℓ−j+1]_q F^(j−1)v`, so `Fv` is
  primitive and spans with the `F^(j)v`, `1 ≤ j ≤ ℓ − 1`, a submodule `L(ℓ − 2)`; the quotient
  is `L(ℓ)`, two-dimensional. Both factors are strongly linked to `ℓ`: `ℓ − 2 = s_(α,1) · ℓ`.

### 7.3 Consequences

For every field and every `ℓ` finite. Let
`C̄_ℓ := {λ ∈ X⁺ : ⟨λ+ρ, β^∨⟩ ≤ ℓ_β for every positive root β}`. For `λ ∈ X⁺`
this says that, for every simple factor, the projection of `λ + ρ` to the factor (0.3) lies in
`closedFundamentalAlcove` of the level-`ℓ` pairing of the factor.

- `Δ(λ) = L(λ) = ∇(λ)` for `λ ∈ C̄_ℓ`, since no `μ ∈ X⁺` other than `λ` satisfies `μ ↑ λ`
  (Andersen 2003, Corollaries 4.4 and 4.6, as restated for odd `ord(q)` in
  Andersen–Stroppel–Tubbenhauer, supplementary notes, Theorem 3.21; Jantzen 1987, Part II,
  5.5–5.6, at `q = 1`). In particular this holds on
  `C_ℓ`.
- Under Sawin's bound (in its form `p ≥ h_c` when `q² = 1`), every module in a block on a wall has
  quantum dimension `0`: its character is an integer combination of the `ch_μ` for `μ` in the
  block (7.2, inverting the unitriangular decomposition matrix), and `d_μ(q) = 0` for those `μ`
  (0.4). Below the bound this fails: the trivial module of `SL₃` at `ℓ = 2` lies in a wall block
  (0.4, Checks).

*Needs:* 7.2, 0.3, 0.4, 2.3; Tau Ceti `RootPairing.closedFundamentalAlcove`.

### Dependencies

Layers 0–3; KacMoodyPartII §§2.2, 3.2, 5.5, 6.4; ReductiveGroups §10B and SchubertGeometry
S3.2, S5.5–S5.6 for 7.1 at `q = 1`.

## Layer 8: tilting modules (any field)

`M` is tilting if it has both a Weyl and a dual Weyl filtration. `Tilt_q(G)` is the full
subcategory of tilting modules.

### 8.1 Classification

(Ringel's construction by universal extensions; Andersen 1992; Sawin, Proposition 4, for
uniqueness.)

- For each `λ ∈ X⁺` there is an indecomposable `T(λ)` with unique maximal weight `λ`, of
  multiplicity one.
- Every tilting module is uniquely a finite sum of `T(λ)`'s.
- `End T(λ)` is local with residue field `k`.
- `Tilt_q(G)` is a Krull–Schmidt category in the sense of ArtinAlgebras §0.2.

*Needs:* 1.5; ArtinAlgebras §0.2.

### 8.2 Closure

- Under summands and duals (`T(λ)* ≅ T(−w₀λ)`).
- Under `⊗`, by 6.4 (in type `A` already by 4.3).
- Hence `Tilt_q(G)` is a Krull–Schmidt rigid, spherical monoidal category, braided and ribbon when
  `s ∈ k`.

- At `q = 1`, through 1.8, `Tilt_1(G)` is the category of finite-dimensional tilting modules for
  the algebraic group `G` (good and Weyl filtrations, Jantzen 1987, Part II, 4.16); for `k = F̄_p`
  it is the category of rational tilting modules of SheafTheoreticSmithTheory §3.3, and closure
  under `⊗` is its §3.4. Over every field, closure under `⊗` is also the tensor theorem for good
  filtrations of LanglandsParameterStacks §4.1 and its dual (Wang, Donkin and Mathieu; Jantzen
  1987, Part II, 4.19 states it with characteristic `2` excluded in types `E₇` and `E₈`); the
  based-module proof of 6.4, which is Kaneda's at `v = 1`, has no exception. At `q = −1` apply
  1.6.

*Needs:* 8.1, 6.4, 2.3, 1.1, 1.6, 1.8.

### 8.3 `ℓ` finite (any field)

`(T(λ) : Δ(μ)) ≠ 0` implies `μ ↑ λ`, in particular `μ ∈ W_ℓ · λ` and `μ ≤ λ`, and
`T(λ) = Δ(λ) = L(λ) = ∇(λ)` for `λ ∈ C̄_ℓ` (7.3). The first statement is the block decomposition
of 7.2 together with the inductive construction of 8.1 (for strong linkage, Andersen,
arXiv:1802.08706, §6.1, citing Andersen 2003). *Needs:* 8.1, 7.2, 7.3.

### 8.4 `ℓ = ∞`

`T(λ) = Δ(λ) = L(λ)` and `Tilt_q(G) = Rep_q(G)` (3.2), including `q = ±1` in characteristic `0`.
*Needs:* 8.1, 3.2.

### 8.5 Tensor products that stay in the closed alcove

(`ℓ` finite, any field.) For `λ ∈ X⁺` and an object `V` of `Rep_q(G)` let the integers `n_ν`,
`ν ∈ X⁺`, be defined by `ch Δ(λ) · ch V = Σ_ν n_ν ch Δ(ν)` (Brauer–Klimyk, 4.2).

- If `n_ν ≠ 0` only for `ν ∈ C̄_ℓ` (7.3), then `Δ(λ) ⊗ V ≅ ⊕_ν Δ(ν)^(n_ν)`. In particular every
  `n_ν ≥ 0`, and `Δ(λ) ⊗ V` is semisimple and tilting. Route: `Δ(ν) = L(ν) = ∇(ν)` on `C̄_ℓ` (7.3),
  and the characters of the simple modules are linearly independent, so the composition factors of
  `Δ(λ) ⊗ V` are the `L(ν)` with multiplicity `n_ν`; and `Ext¹(L(ν), L(ν')) = Ext¹(Δ(ν), ∇(ν')) = 0`
  for `ν, ν' ∈ C̄_ℓ` (1.5). No filtration theorem for tensor products (4.1, 6.3) and no closure of
  tilting modules under `⊗` (8.2) is used.
- **Criterion.** For each simple factor let `θ'_c` be `θ_c` or `θ_(s,c)`, whichever defines the
  condition of 0.3 on `I_c`. The hypothesis holds if `⟨λ+ρ, θ'_c^∨⟩ + max_τ ⟨τ, θ'_c^∨⟩ ≤ ℓ_(θ'_c)`
  for every `c`, the maximum over the weights `τ` of `V`. Route: a `ν` with `n_ν ≠ 0` has
  `ν + ρ = w(λ + τ + ρ)` with `w ∈ W`; pair with `θ'_c^∨` and use that `w⁻¹θ'_c` is a root of the
  same length.
- So the hypothesis holds for every `λ ∈ C_ℓ` when `⟨τ, θ'_c^∨⟩ ≤ 1` for all weights `τ` of `V` and
  all `c`. Examples are `V = Δ(ω)` with `ω` minuscule, and, on a simple factor with `m_c > 1` and
  `m_c ∣ ℓ` for `q² ≠ 1`, `V = Δ(θ_(s,c))`, whose multiplicities are those of 3.5.

*Needs:* 0.3, 1.2, 1.4, 1.5, 3.5, 4.2, 7.3.

**Checks.**

- `SL₂`, `V = Δ(1)`, `n = ℓ − 2`: `Δ(ℓ−2) ⊗ Δ(1) ≅ Δ(ℓ−1) ⊕ Δ(ℓ−3)` for `ℓ ≥ 3`, and
  `Δ(0) ⊗ Δ(1) = Δ(1)` for `ℓ = 2`, with `Δ(ℓ−1)` on the wall. For `n = ℓ − 1` the weight `ℓ` is not in `C̄_ℓ`, and `Δ(ℓ−1) ⊗ Δ(1)` is the indecomposable `T(ℓ)`, not
  a direct sum of Weyl modules.
- `SL₂`, `V = Δ(2)`, `n = ℓ − 2 ≥ 1`: the maximum is `2`, the criterion fails, and the weight `ℓ`
  occurs.

### 8.6 The braiding on a square at a root of unity

Let `ℓ` be finite, `k` any field with `s ∈ k`, and `λ ∈ X⁺` such that 8.5 applies to `Δ(λ) ⊗ Δ(λ)`.
For `μ ∈ C̄_ℓ` the characteristic polynomial of `c` on `Hom(Δ(μ), Δ(λ) ⊗ Δ(λ))` is
`(t − q^(e_μ))^(a_μ^+) (t + q^(e_μ))^(a_μ^-)`, with `e_μ` and `a_μ^±` as in 3.6. If `char k ≠ 2`,
then `c` is diagonalizable there.

- Route: the characteristic polynomials on weight spaces specialize from `ℤ[s, s⁻¹]` as in 3.6, and
  `Δ(λ) ⊗ Δ(λ) ≅ ⊕_μ Δ(μ) ⊗ Hom(Δ(μ), Δ(λ) ⊗ Δ(λ))` because the `Δ(μ)`, `μ ∈ C̄_ℓ`, are pairwise
  non-isomorphic simple modules with endomorphism ring `k`. The square of `c` is `q^(2e_μ)` by 2.3.
- For different `μ` the eigenvalues can coincide after specialization; the sign belongs to `μ`, not to
  the eigenvalue.

*Needs:* 2.2, 2.3, 3.6, 7.3, 8.5.

**Checks.**

- `SL₂`, `λ = ω`, `ℓ = 2`: 8.5 does not apply, because the weight `2` is not in `C̄_ℓ`. Here `s⁴ = −1`,
  so the two values `s` and `−s⁻³` coincide, and `c` on `Δ(ω) ⊗ Δ(ω) = T(2)` is not diagonalizable:
  `c − s` is a nonzero multiple of the composite `T(2) → Δ(0) → T(2)`, whose square is `0`.

### Dependencies

Layers 0, 1, 2, 3, 4, 6 and 7; ArtinAlgebras §0.2.

## Layer 9: semisimplification and the fusion category

### 9.1 The general theorem

(Barrett–Westbury; Etingof–Ostrik, §§2.2–2.3; any field `k`.) Let `C` be `k`-linear, Hom-finite,
Krull–Schmidt (ArtinAlgebras §0.2) and rigid, with a `TauCeti.PivotalCategory` structure. Assume:

- indecomposables have local endomorphism rings with residue field `k`;
- `leftTrace` vanishes on nilpotent endomorphisms;
- `leftDim X = 0 ↔ rightDim X = 0` for indecomposable `X`.

Then:

- the negligible morphisms form a `TauCeti.MonoidalIdeal`, characterized componentwise between
  indecomposables (Lean: `exists_monoidalIdeal_negligible`);
- the semisimplification, the `MonoidalQuotient` by that ideal, is idempotent complete, abelian
  and `IsFiniteSemisimpleCategory` (Lean: `semisimplification`);
- its simple classes are the indecomposables of nonzero dimension;
- braided, spherical and ribbon structures descend.

*Needs:* TemperleyLieb Layer 7; ArtinAlgebras §0.2; Tau Ceti `TauCeti.MonoidalIdeal`,
`TauCeti.MonoidalQuotient`, `TauCeti.PivotalCategory`.

### 9.2 Definition

`C(G, q, s) := Semisimplification (Tilt_q(G))`, and `C(G, q)` without the braiding. Its simple
objects are the `T(λ)` with `quantumDim T(λ) ≠ 0`, for every `ℓ` and every `q ∈ kˣ`.

- For `ℓ = ∞` (Layer 3), including `q = ±1` in characteristic `0`, nothing is negligible except
  `0` and `C(G, q) = Rep_q(G)`.
- At `q = 1` in characteristic `p`, through 1.8, `C(G, 1)` is the semisimplification of the
  tilting modules of `G`, which for `p ≥ h_c` on every simple factor is the Verlinde category
  `Ver_p(G)` of Etingof–Ostrik (§6, opening paragraphs: defined there for simple `G` with
  `Ver_p(SL(2)) = Ver_p`, and for connected reductive `G` with `p` at least every `h_c`, where it
  has finitely many simple objects exactly when `G` is semisimple); with `s = 1` its braiding is
  symmetric. At `q = −1` the underlying `k`-linear category is the same (1.6).

*Needs:* 9.1, 8.2, 1.1, 1.6, 1.8.

### 9.3 The alcove description

(`char k = 0`, Sawin's bound.) `T(λ)` is non-negligible if and only if `λ ∈ C_ℓ`.

- Route: Andersen 1992; Sawin, Theorem 2. Reduce first to simply connected simple factors by 1.7, as
  in 9.5: for `PGL₂` at `ℓ = 4` no wall carries a weight of `X`. Weights on walls have dimension `0`
  by 7.3. For a simply connected simple factor, except `E₈` at `ℓ = 30`, every other alcove meeting
  `X⁺` has a lower wall whose open facet contains `λ + ρ` for some `λ ∈ X⁺`. For each `ν ∈ X⁺` with
  `ν + ρ` in that alcove, `T(ν) ∣ T(λ) ⊗ T(γ)`, where `γ ∈ X⁺` is the `W`-conjugate of `ν − λ`: this
  is translation off the wall (7.2, 8.2). Here `γ` need not lie in `C_ℓ` (Sawin's Lemma 11 is for
  `γ ∈ C_ℓ`, which gives only `γ = 0` when `C_ℓ = {0}`).
- The exception: for `E₈` at `ℓ = 30` the bound holds and `C_ℓ = {0}`, but the only lower wall of the
  alcove of `θ + ρ` is `⟨x, θ^∨⟩ = 30`, and it carries no `λ + ρ` with `λ ∈ X⁺`. There
  `T(ω₁), …, T(ω₇)` (Bourbaki numbering, `θ = ω₈`) are negligible by the two steps above:
  `ω₁ + ρ`, `ω₂ + ρ`, `ω₃ + ρ` lie on walls, and for `i = 4, …, 7` the alcove of `ωᵢ + ρ` has a lower
  wall whose open facet contains `(9 − i)ω₈ + ρ`. On the basis `Fᵢx_(αᵢ)` of `Δ(θ)₀` the Gram matrix
  of the contravariant form is, up to units, the quantum Cartan matrix, of determinant
  `v⁻⁸Φ₆₀(v)`; its minor without node 2 is `[8]`, nonzero at `q`, so it has corank one at `q` and the
  radical of `Δ(θ)` is `L(0)`. Hence
  `dim Ext¹(Δ(0), Δ(θ)) = 1`, `T(θ)` has Weyl factors `Δ(θ)` and `Δ(0)`, and
  `quantumDim T(θ) = −1 + 1 = 0`. For `0 ≠ λ ∈ X⁺`, `T(λ)` is a summand of a tensor product of
  `T(ωᵢ)`'s, so it is negligible (9.1).
- Sawin's proofs of Theorem 2 and Lemma 10 use his Corollary 3 for the closure of tilting modules
  under `⊗`. That corollary rests on his Proposition 3, which is false as stated (Layer 4), so here
  tensor closure is taken from 8.2.
- At `q = ±1` in characteristic `p ≥ h_c` (every `c`) the same holds with `ℓ = p`: `T(λ)` is
  non-negligible if and only if `λ ∈ C_p`, and the fusion rules of `C(G, ±1)` are the Kac–Walton
  numbers of 9.5 with `ℓ = p`, `Σ_(w ∈ W_p) ε(w) N_(λμ)^(w·ν)`. This is Georgiev–Mathieu (1994, and
  their 1992 note), restated in Ostrik 2020, §4.3.2 (arXiv numbering): for semisimple `G` with
  Coxeter number less than `p` the semisimplification of the tilting modules is a symmetric
  fusion category, and for `SL₂` its Grothendieck ring is that of `Ver_p`, with the same
  dimensions. Route, as in characteristic `0`: weights on walls have dimension `0` by 0.4 and 7.3;
  the alternating-sum formula `(Q : T(λ)) = Σ_(w ∈ W_ℓ, w·λ ∈ X⁺) ε(w) (Q : ∇(w·λ))` for tilting
  `Q` and `λ ∈ C_ℓ` follows from linkage (7.2, 8.3), `T(λ) = ∇(λ)` on `C_ℓ`, and the construction
  of the `T(w·λ)` by translation functors (Andersen 1992); it is stated, with this proof sketch,
  in its quantum form as Andersen–Stroppel, Theorem 2.1 (arXiv numbering), citing
  Andersen–Paradowski and Georgiev–Mathieu, and with Brauer–Klimyk it gives the fusion rule
  (their Corollary 2.2). The proof is the same at `q = ±1` in characteristic `p`.
- **The mixed case** (`char k = p > 0`, `q² ≠ 1` a root of unity, so that `ℓ = ord(q²)` is prime to
  `p`; Sawin's bound in its `q² ≠ 1` form). The same holds: `T(λ)` is non-negligible if and only if
  `λ ∈ C_ℓ`, with `quantumDim T(λ) = d_λ(q)`, and the quotient is semisimple with simple objects
  the `T(λ)`, `λ ∈ C_ℓ`. The argument follows Andersen's sketch: Andersen,
  arXiv:1802.08706v3, §6 (where `k` is an arbitrary field and `q` a root of unity) and §6.1,
  Theorem 6.1, whose proof is "the exact same arguments as in the modular case", namely the proof
  of its Theorem 3.3. This roadmap makes that sketch a target, in these steps:
  - for `λ ∈ C_ℓ`, `T(λ) = Δ(λ) = L(λ)` (7.3, valid for every field and every finite `ℓ`), and
    `d_λ(q) ≠ 0` in `k`: the evaluation of 0.4 at `q` is the same over every field, its
    denominators are units under Sawin's bound, and a numerator `[m]_(q_β)` with `0 < m < ℓ_β`
    vanishes only if `q_β^(2m) = 1`, which needs `ℓ_β ∣ m`;
  - for `λ` on a wall of `W_ℓ`, `T(λ)` lies in a wall block and has quantum dimension `0` (7.3);
  - for `λ ∉ C_ℓ` regular, `T(λ)` is a summand of the translation, onto the orbit of `λ`, of a
    tilting module in a wall block (Andersen 1992, §5, the argument cited in the proof of
    Andersen's Theorem 3.3); translation is `pr ∘ (− ⊗ Δ(ν))` on tilting modules (7.2, 8.2), and
    negligible modules form a thick tensor ideal (9.1), so `T(λ)` is negligible. This is applied
    after the reduction to simply connected simple factors; for `E₈` at `ℓ = 30` use the argument
    for that exception above, which holds over every field.
  Andersen states the alcove for simple `𝔤` according to the parity of `ord(q)`; the alcove here is
  the `C_ℓ` of 0.3, which agrees with it for odd `ord(q)` (prime to `3` in type `G₂`), and every
  root datum reduces to simply connected simple factors by 1.7, factor by factor as in 9.5. The
  modular case of the same argument is Andersen's Theorem 3.3 with Remark 1, the statement at
  `q = 1` above.

*Needs:* 9.2, 7.2, 7.3, 8.3, 0.4, 1.7.

### 9.4 The fusion hypotheses

(Sawin's bound, and one of: `char k = 0`; `char k = p > 0` with `q² ≠ 1` (the mixed case, through
9.3's mixed-case item); `q = ±1` with `p ≥ h_c` for every `c`.) `C(G, q)` satisfies the instance
hypotheses carried by PivotalSpherical's fusion-level statements (PivotalSpherical has no bundled
fusion-category class; it takes `IsFiniteSemisimpleCategory`, `SimpleClasses` and `fusionCoeff` from
Tau Ceti):

- `[Abelian]`, `[Linear k]`, `[MonoidalLinear k]`;
- `IsFiniteSemisimpleCategory`, `Simple (𝟙_)`, Hom-finiteness;
- `[RigidCategory]`, `SphericalCategory`;
- `SimpleClasses ≃ C_ℓ`, and `quantumDim T(λ) = d_λ(q) ≠ 0`.

Under Sawin's bound `0 ∈ C_ℓ`, so `C_ℓ` is finite exactly when `G` is semisimple (0.3), and
`C(G, q)` is a fusion category exactly then; for `GL_n` its simple objects are the `T(λ)`,
`λ₁ − λ_n ≤ ℓ − n`, and tensoring with the invertible determinant `T(ε₁ + ⋯ + ε_n)` permutes
them.

*Needs:* 9.3; Tau Ceti `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`.

### 9.5 The Kac–Walton formula

(`char k = 0`, Sawin's bound, `k` algebraically closed.) For `λ, μ, ν ∈ C_ℓ`,
`fusionCoeff T(λ) T(μ) T(ν) = Σ_(w ∈ W_ℓ) ε(w) N_(λμ)^(w·ν)`, a finite sum. Equivalently, it is
`Σ_w ε(w) dim Δ(λ)_(w·ν − μ)`.

- Route: Sawin §5 (Proposition 5, Corollary 8, the quantum Racah formula). A negligible tilting `X`
  has `trace(z_V|X) = 0` for all `V`. Then `ν ↦ d_ν(q) χ_μ'(ν)` is `W_ℓ`-alternating, and the
  functionals `χ_μ'` (with the `X/ℤΦ` grading) separate `C_ℓ`. Sawin proves this for simply
  connected simple data. For a product of simply connected simple data, `U̇_A` is the tensor
  product of the factors' (QuantumEnvelopingAlgebras 5.3's presentation), so `Δ(λ)` and `T(λ)` are
  external tensor products and the formula holds factor by factor; for every `G` it then follows
  from `G_sc` by 1.7.
- Corollary: `C(G, q)` and `C(G, q')` have the same fusion rules whenever `q² = q'²`.
- At `q = ±1` in characteristic `p` the fusion rules are the same alternating sums with `ℓ = p`
  (Georgiev–Mathieu; see 9.3). In the mixed case no published statement of the fusion rules is
  known; they are not a target here.

*Needs:* 9.4, 3.3, 3.4, 1.7; QuantumEnvelopingAlgebras 5.3; Tau Ceti `TauCeti.fusionCoeff`.

**Checks.**

- `GL_n` at odd `ord(q) = ℓ`: for `λ = ω_i = ε₁ + ⋯ + εᵢ` (minuscule), the formula reduces to the
  Pieri rule `[ωᵢ][μ] = Σ [ε_(j₁) + ⋯ + ε_(jᵢ) + μ]` over the `i`-subsets with the sum in `C_ℓ`
  (Andersen–Stroppel, §3.1, arXiv numbering).

### 9.6 The truncated quasi-minuscule rule

(The hypotheses of 9.5; `G` has one simple factor, of lacing number `m`, and `θ_s ∈ C_ℓ`.) Let
`λ, ν ∈ C_ℓ`, and let `z(λ)` be the number of short simple roots `αᵢ` with `⟨λ, hᵢ⟩ > 0`, as in 3.5.

- For `ν ≠ λ`, `fusionCoeff T(λ) T(θ_s) T(ν)` is `1` if `ν − λ` is a short root and `0` otherwise.
- If `m > 1` and `m ∣ ℓ`, then `fusionCoeff T(λ) T(θ_s) T(λ) = z(λ)`.
- If `m = 1` or `m ∤ ℓ`, it is `z(λ)` when `⟨λ+ρ, θ_s^∨⟩ < ℓ − 1` and `z(λ) − 1` when
  `⟨λ+ρ, θ_s^∨⟩ = ℓ − 1`.
- Route: apply 9.5 as in 3.5, with one more wall. Since `⟨τ, θ^∨⟩ ≤ 1` for a short root `τ` when `θ`
  is long, in the second case no `λ + τ + ρ` crosses the upper wall. In the third case only
  `τ = θ_s` does, and only when `⟨λ+ρ, θ_s^∨⟩ = ℓ − 1`; the reflection in the upper wall then
  carries `λ + θ_s + ρ` to `λ + ρ`.

*Needs:* 3.5, 9.5, 0.3.

**Checks.**

- `SL₂`: `T(n) ⊗ T(2)` contains `T(n)` once for `1 ≤ n ≤ ℓ − 3` and not at all for `n = 0` and
  `n = ℓ − 2`.
- `F₄` at `ℓ = 26`: `T(λ)` occurs in `T(λ) ⊗ T(ω₄)` twice for `λ = ω₃ + ω₄`, which lies in `C_ℓ`
  because `⟨ω₃ + ω₄, θ^∨⟩ = 3 ≤ 4`.

### 9.7 The quotient generated by one module

(`ℓ` finite, any field, Sawin's bound.) Let `V ≅ V*` be an object of `Rep_q(G)` such that `Δ(λ) ⊗ V`
is a finite direct sum of modules `Δ(ν)`, `ν ∈ C̄_ℓ`, for every `λ ∈ C_ℓ`; 8.5 gives a criterion. A
module that is not self-dual is replaced by `V ⊕ V*`. Write `n_(λν)` for the multiplicity of `Δ(ν)`.
This section uses neither the closure of tilting modules under `⊗` (8.2) nor the classification 9.3.

- **Walls are negligible.** For `ν ∈ C̄_ℓ ∖ C_ℓ`, `End Δ(ν) = k` and `quantumDim Δ(ν) = d_ν(q) = 0`
  (2.3, 0.4), so `Δ(ν)` is a negligible object of the spherical category `Rep_q(G)`, and so are
  `Δ(ν) ⊗ N` and its summands for every object `N`. For `ν ∈ C_ℓ`, `d_ν(q) ≠ 0`.
- **Decomposition.** For `λ ∈ C_ℓ` and `n ≥ 0`, `Δ(λ) ⊗ V^⊗n ≅ O_n ⊕ N_n`, with `O_n` a direct sum
  of modules `Δ(ν)`, `ν ∈ C_ℓ`, and `N_n` negligible. `N_n` need not be semisimple. Route: induction
  on `n`, tensoring `O_n` and `N_n` with `V` separately.
- **Path bases.** For `λ, ν ∈ C_ℓ` choose a basis of `Hom(Δ(ν), Δ(λ) ⊗ V)`. A path from `λ` to `ν`
  of length `n` in `C_ℓ` is a sequence `λ = λ₀, λ₁, …, λ_n = ν` in `C_ℓ` with a chosen basis element
  at each step, and it defines a composite `Δ(ν) → Δ(λ) ⊗ V^⊗n`. These composites are linearly
  independent modulo negligible morphisms and span `Hom(Δ(ν), Δ(λ) ⊗ V^⊗n)` modulo negligible
  morphisms.
- **The discarded span.** The negligible morphisms `Δ(ν) → Δ(λ) ⊗ V^⊗n` are exactly the sums of
  composites `Δ(ν) → Δ(κ) ⊗ V^⊗(n−j) → Δ(λ) ⊗ V^⊗n`, with `1 ≤ j ≤ n` and `κ ∈ C̄_ℓ ∖ C_ℓ`, whose
  second map is `f ⊗ id` for some `f : Δ(κ) → Δ(λ) ⊗ V^⊗j`.
- **The quotient.** Let `C_V` be the idempotent completion of the additive closure of the objects
  `V^⊗n`, `n ≥ 0`, modulo negligible morphisms. It is `IsFiniteSemisimpleCategory`, with split
  simple objects the `Δ(ν)`, `ν ∈ C_ℓ`, reached from `0` by a path in `C_ℓ`; it is rigid and
  spherical, and braided and ribbon when `s ∈ k`; and `[Δ(λ)]·[V] = Σ_(ν ∈ C_ℓ) n_(λν) [Δ(ν)]` in
  its Grothendieck ring.

*Needs:* 0.3, 0.4, 1.4, 1.5, 2.3, 7.3, 8.5, 9.1; TemperleyLieb §§7.1, 7.2; Tau Ceti
`TauCeti.SphericalCategory`, `TauCeti.IsFiniteSemisimpleCategory`.

**Checks.**

- `SL₂`, `V = Δ(1)`: the paths in `C_ℓ` are the walks on `{0, …, ℓ−2}` with steps `±1`. For `ℓ = 3`
  there is one path of length `n` from `0`, the simple objects are `Δ(0)` and `Δ(1)`, and
  `Δ(1) ⊗ Δ(1) = Δ(0)` in `C_V`, the summand `Δ(2)` being on the wall.
- `SL₂`, `ℓ = 2`: `V = Δ(1)` lies on the wall, `V ⊗ V` is the indecomposable `T(2)`, which is
  negligible and not semisimple, and the only simple object of `C_V` is the unit. The coevaluation
  `Δ(0) → V ⊗ V` is negligible and nonzero. It factors through `Δ(1) ⊗ V` but through no direct sum of
  copies of `Δ(1)`, so the factor `V^⊗(n−j)` in the discarded span is needed.
- `F₄` at `ℓ = 26`, `V = Δ(ω₄)`: the hypothesis holds by 8.5, since `m = 2` divides `ℓ`. For
  `λ = 4ω₄ ∈ C_ℓ`, the summand `Δ(5ω₄)` of `Δ(λ) ⊗ V` is on the wall, because `⟨5ω₄, θ^∨⟩ = 5`.

### 9.8 Comparison with `C(G, q, s)`

Under the hypotheses of 9.7, `V = Δ(0) ⊗ V` is a sum of modules `Δ(ν)`, `ν ∈ C̄_ℓ`, so it is tilting
(8.3), and:

- the inclusion of the summands of the `V^⊗n` in `Tilt_q(G)` induces a fully faithful monoidal
  functor `C_V → C(G, q)`, spherical, and braided to `C(G, q, s)` when `s ∈ k`. Its image is the
  full subcategory on the finite direct sums of the `T(ν)`, `ν ∈ C_ℓ`, reached from `0` by a path in
  `C_ℓ`;
- when 9.4 applies, this functor is an equivalence if and only if every `ν ∈ C_ℓ` is reached from
  `0` by a path in `C_ℓ`.

*Needs:* 8.2, 8.3, 9.2, 9.4, 9.7.

### Dependencies

Layers 0, 1, 2, 3, 7 and 8; TemperleyLieb Layer 7; PivotalSpherical (finite semisimple categories
and fusion coefficients); ArtinAlgebras §0.2.

## Layer 10: semisimple rank one and Temperley–Lieb

### 10.1 `SL₂`, `PGL₂` and `GL₂`

Layers 0–4 and 7–9 are instantiated for the root data `SL₂`, `PGL₂` and `GL₂`; 4.2 replaces
Layers 5–6. Here `ℓ = TauCeti.quantumOrder (q + q⁻¹)` for every `q ∈ kˣ` (Conventions),
and `T(n)` is the tilting module of `SL₂` of highest weight `nω`.

- For `ℓ` finite, the simple objects of `C(SL₂, q)` are `T(n)` for `0 ≤ n ≤ ℓ − 2`, with
  `d_n = [n+1]_q`. Route, for every finite `ℓ`, including `q² ≠ 1` a root of unity in
  characteristic `p`: `T(n) = Δ(n) = L(n)` for `n ≤ ℓ − 1`, since `E F^(j)v = [n−j+1]_q F^(j−1)v`
  in `Δ(n)` and `[m]_q ≠ 0` for `0 < m < ℓ`; `d_n = [n+1]_q` is nonzero for `n ≤ ℓ − 2`, while
  `d_(ℓ−1) = [ℓ]_q = 0`, and every `T(n)` with `n ≥ ℓ − 1` is a summand of
  `T(ℓ−1) ⊗ Δ(1)^⊗(n−ℓ+1)` (8.1–8.2), hence negligible (9.1).
- The fusion rules are the `A_(ℓ−1)` rules: `|a−b| ≤ c ≤ min(a+b, 2ℓ−4−a−b)`, with
  `c ≡ a+b (mod 2)`. For every finite `ℓ` they follow from `T(m) ⊗ Δ(1) ≅ T(m−1) ⊕ T(m+1)` for
  `1 ≤ m ≤ ℓ − 2` (4.2, split by 1.5 because `Δ(m+1) = ∇(m+1)`) and the negligibility of
  `T(ℓ−1)`, which express each class `[T(n)]` as a polynomial in `[T(1)]`. In characteristic `0`
  this is also 9.5. At `q = ±1` in characteristic `p` (so
  `ℓ = p`, `d_n = (±1)ⁿ(n+1)`) this is the Verlinde category `Ver_p`, by the rule
  `T(m) ⊗ Δ(1) = T(m−1) ⊕ T(m+1)` for `m < p − 2` and `T(p−3)` for `m = p − 2` modulo negligibles
  (Andersen 2017, §4.8, Proposition 4.13 for `T(m) ⊗ V`, and Corollary 4.14 comparing with the
  quantum case).
- For `ℓ = ∞`, including `q = ±1` in characteristic `0`, `Rep_q(SL₂)` is semisimple with simple
  objects `Δ(n)`, `n ≥ 0`, and the Clebsch–Gordan rule
  `Δ(a) ⊗ Δ(b) ≅ ⊕_(c = |a−b|, |a−b|+2, …, a+b) Δ(c)` (3.3).
- `PGL₂` (through 1.7): for `ℓ` finite the simple objects of `C(PGL₂, q)` are the `T(n)` with `n`
  even, `0 ≤ n ≤ ℓ − 2`, with the even part of the `A_(ℓ−1)` rules; for `ℓ = ∞`, the `Δ(n)`, `n`
  even.
- `GL₂` (through 1.7): `T(a, b)` is `T(a − b)` in degree `a + b`. For `ℓ` finite the simple objects
  of `C(GL₂, q)` are the `T(a, b)` with `0 ≤ a − b ≤ ℓ − 2`, infinitely many; the fusion rules are
  the `A_(ℓ−1)` rules in `a − b` with the degrees `a + b` adding, and the determinant
  `T(1, 1)` is invertible of quantum dimension `1`.

*Needs:* 9.1–9.2, 9.5, 8.1–8.2, 4.3, 3.3, 1.5, 7.2–7.3, 1.7.

### 10.2 Comparison with Temperley–Lieb

With `δ = −[2]_q`:

- A `k`-linear monoidal functor `TL(k, δ) → Tilt_q(SL₂)` sends the generator to `Δ(1)` (basis
  `v₀`, `v₁ = Fv₀`). It sends the cup to `1 ↦ v₀ ⊗ v₁ − q v₁ ⊗ v₀`, and the cap to the functional
  with `v₀ ⊗ v₁ ↦ −q⁻¹`, `v₁ ⊗ v₀ ↦ 1` and `0` on the other basis vectors.
- It induces a monoidal equivalence `Karoubi (Mat_ TL(k, δ)) ≌ Tilt_q(SL₂)`, for every field
  `k` and every `q ∈ kˣ`, including `q = ±1`. Route: the functor is full and faithful because
  `TL_n(q + q⁻¹) ≅ End(Δ(1)^⊗n)` for every field and every `q ∈ kˣ` (stated as well known in
  Andersen 2017, §1 and §6.1, for Lusztig's divided-power form at an arbitrary `q`, §2),
  together with the cup and cap isomorphisms
  `Hom(Δ(1)^⊗m, Δ(1)^⊗n) ≅ End(Δ(1)^⊗((m+n)/2))` on both sides (`TL(k, δ)` and
  `TL(k, −δ)` are isomorphic by `eᵢ ↦ −eᵢ`); it is essentially surjective on the Karoubi
  envelope because every `T(m)` is a summand of `Δ(1)^⊗m` (Layer 8 and 4.2).
- It sends the Kauffman braiding (TemperleyLieb 3.5) with `A = s` to `c`.
- It matches TL's planar pivotal structure with `g` twisted by `λ ↦ (−1)^⟨λ,h⟩`.
- For `k` algebraically closed of characteristic `0` and `ℓ` finite, after semisimplification it
  is an equivalence with TemperleyLieb 7.5's root-of-unity quotient. This is the comparison with
  tilting modules for `U_q(sl₂)` that TemperleyLieb's Scope leaves to this roadmap.
- At `q = 1` (`δ = −2`), composed with 1.8, it is a `k`-linear monoidal equivalence
  `Karoubi (Mat_ TL(k, −2)) ≌ Tilt(SL₂)` onto the tilting modules of the algebraic group `SL₂`, for
  every field `k`; in characteristic `0`, `Tilt(SL₂)` is all of
  `TauCeti.FGComoduleCat k O(SL₂)` (3.2). At `q = −1` (`δ = 2`) it identifies
  `Karoubi (Mat_ TL(k, 2))` with `Tilt_(−1)(SL₂)`, which has the same underlying `k`-linear
  category (1.6). The classical consequences (the Rumer–Teller–Weyl basis in every
  characteristic, `Rep(SL₂)` in characteristic zero, the symmetrizers, Clebsch–Gordan and the
  twisted case `δ = 2`) are 10.4–10.6, and the `GL₂` and `PGL₂` forms are 10.3 and 10.7.

*Needs:* 10.1, 8.2, 1.1, 1.6, 1.8; TemperleyLieb Layers 3 and 7; Mathlib `Karoubi`, `Mat_`.

**Checks.**

- Both maps are `U_k`-linear, the zigzags hold, and the loop is `−[2]_q`.
- At `q = 1`, with `v₀ = e₀` and `v₁ = Fv₀ = e₁` in the standard representation of `SL₂`, the cup
  is `e₀ ⊗ e₁ − e₁ ⊗ e₀` and the cap is minus the determinant form: TemperleyLieb §8.4's pair
  `(η, ω)` up to the sign `(cup, cap) ↦ (−cup, −cap)`, an automorphism of `TL(k, δ)`.
- Twist: with the untwisted pivotal structure `θ_ω = s³` (2.3). Twisting the pivotal structure
  by `λ ↦ (−1)^⟨λ,h⟩` multiplies the twist on `Δ(1)` by `−1`, giving `−s³`, which equals TL's
  twist `−A³` at `A = s`.

### 10.3 `PGL₂` and `GL₂`

For every field `k` and every `q ∈ kˣ`, including `q = ±1`:

- **`PGL₂`.** 1.7 for `α ↦ 2ω` identifies `Rep_q(PGL₂)` with the full monoidal subcategory of
  `Rep_q(SL₂)` on the modules with even weights (braided for `s_(PGL₂) = s_(SL₂)²`, since
  `L = 1` for `PGL₂` and `L = 2` for `SL₂`), and `Tilt_q(PGL₂)` with the sums of the `T(n)`, `n`
  even. Composed with 10.2 this is a `k`-linear monoidal equivalence
  `Karoubi (Mat_ TL(k, −[2]_q)_even) ≌ Tilt_q(PGL₂)`, where `TL(k, δ)_even` is the full subcategory
  on the even objects: the functor of 10.2 sends `of n` to `Δ(ω)^⊗n`, whose weights are even
  exactly when `n` is, and every `T(n)` with `n` even is a summand of `Δ(ω)^⊗n`.
- **`GL₂`.** 1.7 identifies `Rep_q(GL₂)` with the `ℤ`-graded objects of `Rep_q(SL₂)` whose degree-`c`
  part has weights congruent to `c` mod `2`, monoidally, and `Tilt_q(GL₂)` with those whose
  components are tilting. The standard module `V = Δ(ε₁)` is `Δ(ω)` in degree `1`, and the
  determinant `D = Δ(ε₁ + ε₂)` is the unit object in degree `2`, invertible with `D^⊗d` in degree
  `2d` for `d ∈ ℤ`. So `Hom(V^⊗n ⊗ D^⊗d, V^⊗m ⊗ D^⊗e)` is `Hom_(SL₂)(Δ(ω)^⊗n, Δ(ω)^⊗m)` when
  `n + 2d = m + 2e` and `0` otherwise, and the cup and cap of 10.2 become maps `D → V ⊗ V` and
  `V ⊗ V → D`, the quantum exterior square. Every indecomposable tilting `GL₂`-module is
  `T(a, b)`, a summand of `V^⊗(a−b) ⊗ D^⊗b`. TemperleyLieb §8.6's determinant-graded
  Temperley–Lieb category is graded exactly as these Hom spaces are, and 10.7 identifies its
  Karoubi envelope with `Tilt_q(GL₂)`.
- At `q = 1`, 1.8 for the root data of `PGL₂` and `GL₂` turns these into statements about the
  tilting modules of the algebraic groups `PGL₂` and `GL₂`, over every field; in characteristic
  `0` (3.2) every module is tilting, so they describe all of `Rep(PGL₂)` and `Rep(GL₂)`. Through
  1.8 the embeddings of 1.7 are restriction along the isogenies
  `SL₂ → PGL₂` and `SL₂ × 𝔾_m → GL₂`: both functors are the identity on `X`-graded vector spaces
  and on the divided-power actions. At `q = −1` apply 1.6.

*Needs:* 10.1, 10.2, 1.7, 1.8, 8.1, 3.2.

**Checks.**

- The pivotal element of `GL₂` is `K_(−h)`, which acts on `D` by `1` and on `V` by `q^(∓1)` on
  its two weights, as for `SL₂`: the loop on `V` in `Tilt_q(GL₂)` is the loop of 10.2, and `D` has
  quantum dimension `1`.
- `Hom(V ⊗ V, 𝟙) = 0` in `Rep_q(GL₂)` (degrees `2 ≠ 0`), while `Hom(V ⊗ V, D)` is
  one-dimensional, spanned by the image of the cap.
- `T(1)` is not an object of `Tilt_q(PGL₂)`, and `X(PGL₂)⁺ = ℕα` is generated by the weight of
  `T(2)`, which for `ℓ = 2` (`[2]_q = 0`, for instance `q = i`, or `q = ±1` in characteristic `2`)
  is not `Δ(2)`.

### 10.4 `SL₂` at `q = 1`: tilting modules and the Rumer–Teller–Weyl basis, over every field

Here and in 10.5–10.7, `Rep(G)` for `G = SL₂, GL₂, PGL₂` is Tau Ceti's
`TauCeti.FGComoduleCat k O(G)` over the coordinate Hopf algebra
(`TauCeti.SpecialLinear.coordinateHopfAlgebra k 2`, `TauCeti.GeneralLinear.coordinateHopfAlgebra k 2`,
`TauCeti.ProjectiveGeneralLinear.coordinateHopfAlgebra 2 k`; note the argument order of the last),
`V` is the standard comodule, `ω(x, y) = x₀ y₁ − x₁ y₀` its determinant form and
`η = e₁ ⊗ e₀ − e₀ ⊗ e₁`, and `Γ : TL(k, −2) ⥤ Rep(SL₂)` is TemperleyLieb §8.4's evaluation
functor, `of n ↦ V^⊗n`, cup `η`, cap `ω`. `TLKar k δ` is `Karoubi (Mat_ TL(k, δ))`.

Over every field `k`, prove that the extension `Γ̃ : TLKar k (−2) ⥤ Rep(SL₂)` of `Γ` along
TemperleyLieb §8.1 is a fully faithful `k`-linear monoidal functor whose essential image is the full
subcategory of tilting `SL₂`-modules. *Route.* 10.2 at `q = 1`, composed with 1.8, is a `k`-linear
monoidal equivalence `TLKar k (−2) ≌ Tilt_1(SL₂)`; 1.8 sends `Δ(ω)` to `V` with `v₀ ↦ e₀`,
`Fv₀ ↦ e₁`, and the tilting objects of `Rep_1(SL₂)` to the tilting `SL₂`-modules (8.2). The
composite sends the cup to `−η` and the cap to `−ω` (10.2's Checks), so it is `Γ̃` precomposed with
the automorphism `(cup, cap) ↦ (−cup, −cap)` of `TL(k, −2)`, which is the identity on objects and a
sign on each diagram.

Corollaries, over every field `k`:

- **Rumer–Teller–Weyl.** `Γ : (of n ⟶ of m) ≃ₗ[k] (V^⊗n ⟶ V^⊗m)`: the images of the planar
  matchings of `n + m` points are a basis of `Hom_SL₂(V^⊗n, V^⊗m)`, of dimension `catalan ((n + m)/2)`
  for `n + m` even and `0` otherwise; in particular the noncrossing matchings of `2j` points are a
  basis of the invariants `(V^⊗2j)^SL₂`. This is the theorem of Rumer–Teller–Weyl, stated with
  this normalization (circle `−2`, join as tensor product, stitch as contraction) as Kuperberg,
  Theorem 2.2 (arXiv numbering), over a field of characteristic zero; the derivation here gives it
  in every characteristic.
- **The algebra-level forms**, on Tau Ceti's spin model `TauCeti.TemperleyLieb.spinRep` at `q = 1`
  (through the basis of `(k²)^⊗n` indexed by `Fin n → Bool`, with `false` the vector `e₀`; its cap
  is `−ω` and its cup `−η`, so its generators act by `η ∘ ω`): `injective_spinRep_one` over every
  field, and, over every infinite field, `range_spinRep_one_eq_centralizer`, the image being the
  commutant of the points `Matrix.SpecialLinearGroup Bool k`. The latter also needs that over an
  infinite field the `k`-points of `SL_n` separate `O(SL_n)`. Prove that separation: pull a
  function back along the retraction `GL_n → SL_n`, `g ↦ g · diag(det g⁻¹, 1, …, 1)`, and apply
  Tau Ceti's `TauCeti.GeneralLinear.eq_of_forall_generalLinearToPoint_apply_eq`; so over an
  infinite field a linear map between finite-dimensional `SL_n`-comodules is a comodule map iff it
  commutes with every point of `SL_n(k)`.
- The essential image contains every `V^⊗n` and is closed under summands, and the indecomposable
  objects of the envelope (the images of the Jones–Wenzl idempotents where they exist,
  TemperleyLieb §7.4, and in general the summands `T(n)` of `V^⊗n` with highest weight `n`) go to
  the indecomposable tilting modules.

*Needs:* 10.2, 8.2, 1.8; TemperleyLieb §§3.4, 7.4, 8.1, 8.2, 8.4; Tau Ceti
`TauCeti.PlanarMatching.isEmpty_of_not_even`, `TauCeti.PlanarMatching.card_planarMatching`,
`TauCeti.Comodule.endOfPoint`, `TauCeti.GeneralLinear.eq_of_forall_generalLinearToPoint_apply_eq`,
`TauCeti.TemperleyLieb.spinRep`; Mathlib `Matrix.SpecialLinearGroup`, `Subalgebra.centralizer`.

**Checks.**

- `n = m = 2`: `End_SL₂(V ⊗ V)` has dimension `2 = catalan 2` in every characteristic, spanned by
  `1` and `η ∘ ω`; the flip is `1 + η ∘ ω`, not a new element. In characteristic `2`, `V ⊗ V` is the
  indecomposable tilting module `T(2)` (`η ∘ ω` is nilpotent there, `(η ∘ ω)² = −2 η ∘ ω = 0`), and
  `End(T(2))` is local of dimension `2`.
- `n = 0`, `m = 4`: `(V^⊗4)^SL₂` has dimension `2 = catalan 2`, while there are three perfect
  matchings of four points; the crossing one is `θ₁₃θ₂₄ = θ₁₂θ₃₄ + θ₁₄θ₂₃` (the Plücker relation for
  `θ = η`), a combination of the two noncrossing ones. A basis "by all matchings" would be
  dependent.
- The SchurWeyl roadmap's §9.3 proves that the commutant of `Sp₂ = SL₂` on `V^⊗n` is the image of
  the Brauer algebra `B_n(−2)`; this agrees, since there the crossing acts as minus the flip,
  `−1 − Γ(e_i)`, which already lies in the image of `TL_n(−2)`. At `n = 2` the Brauer algebra has
  dimension `3` and its image dimension `2`.
- In characteristic `2` the binary quadratic forms `TauCeti.SpecialLinear.binaryForms k 2` are not
  simple (`TauCeti.SpecialLinear.isAtom_binaryForms_iff_of_charP`) and are indecomposable
  (`TauCeti.SpecialLinear.eq_bot_or_eq_bot_of_le_binaryForms_of_disjoint`), so they are not a
  direct sum of simples. Of dimension `3`, they are the induced module `∇(2)`, not tilting, so they
  are not in the essential image of `Γ̃`.

### 10.5 Characteristic zero: `Rep(SL₂)`, symmetrizers and Clebsch–Gordan

Over a field `k` of characteristic zero every object of `Rep(SL₂)` is tilting: this is 8.4 at
`q = 1` (`ℓ = ∞`) through 1.8, equivalently the linear reductivity of `SL₂`
(`TauCeti.SpecialLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`). Hence (10.4)
`Γ̃ : TLKar k (−2) ⥤ Rep(SL₂)` is a `k`-linear monoidal equivalence sending the generating object
to `V`, and every object of `Rep(SL₂)` is a direct summand of a finite biproduct of tensor powers
`V^⊗n`. The equivalence transports TemperleyLieb §7.4's classification: the simple objects of
`Rep(SL₂)` are the images of the `X_n`, pairwise non-isomorphic, each with endomorphism algebra
`k`. The hom-spaces of the envelope between the `X_n` are Kuperberg's clasped web spaces (§2.2,
arXiv numbering), whose clasps are the Jones–Wenzl projections; with Kuperberg's Theorem 2.2 this
is the classical form of the equivalence.

Prove that `Γ(f_n)` (`f_n` transported by TemperleyLieb's presentedTLEquiv, its §4.2) is the
symmetrizer `(n!)⁻¹ ∑_(σ ∈ S_n) σ` of `V^⊗n`, the action of `TauCeti.permTensorAction`. *Route.*
The symmetrizer `s` is idempotent and `(σ_i − 1) s = 0`; with `σ_i = 1 + Γ(e_i)` (TemperleyLieb
§8.4) it lies in `Γ(TL_n)` (10.4), and its preimage is idempotent, killed on both sides by every
`e_i` (`Γ` is faithful) and has augmentation `1` (each permutation is a product of the `1 + e_i`);
Tau Ceti's `TauCeti.TemperleyLieb.existsUnique_jonesWenzl` identifies it with `f_n`. On the spin
model this is `spinRep_one_jonesWenzl`. Prove that the image of `Γ(f_n)` is isomorphic in
`Rep(SL₂)` to `TauCeti.SpecialLinear.binaryForms k n`: the map `v₁ ⊗ ⋯ ⊗ vₙ ↦ ∏ᵢ ℓ(vᵢ)` with
`ℓ(v) = v₀ X₁ − v₁ X₀` (the linear form `ω(v, ·)`; Tau Ceti's binary forms are polynomial
functions, acted on contragrediently) is a comodule map `V^⊗n → binaryForms k n`
(`TauCeti.SpecialLinear.polynomialComodule` is a comodule algebra); it is nonzero on the symmetric
tensor `e₀^⊗n ↦ X₁ⁿ`, and both sides are simple
(`TauCeti.SpecialLinear.isAtom_binaryForms_of_charZero`, and the classification above), so it
restricts to an isomorphism. Transport TemperleyLieb §7.4's Clebsch–Gordan rule:
`Sym^a V ⊗ Sym^b V ≅ ⊞ Sym^c V` over `c = |a − b|, |a − b| + 2, …, a + b`, and the fusion ring of
`Rep(SL₂)` is `ℤ[X]` with `[Sym^n V] ↦ S_n` (Mathlib's `Polynomial.Chebyshev.S` at `X`). Hence
every simple `SL₂`-comodule over `k` is isomorphic to exactly one `binaryForms k d`.
`Suggested.lean` states these two on `TauCeti.FGComoduleCat` as
`nonempty_tensor_iso_biproduct_binaryFormsRep` and `existsUnique_nonempty_iso_binaryFormsRep`,
with `binaryFormsRep k d` the object `TauCeti.FGComoduleCat.of (binaryForms k d)`. This is 10.1's
Clebsch–Gordan bullet at `q = 1`, made explicit.

*Needs:* 10.4, 8.4, 3.2, 1.8; TemperleyLieb §§4.2, 7.4, 8.4; Tau Ceti
`TauCeti.SpecialLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`,
`TauCeti.TemperleyLieb.existsUnique_jonesWenzl`, `TauCeti.TemperleyLieb.aug`,
`TauCeti.permTensorAction`, `TauCeti.SpecialLinear.binaryForms`,
`TauCeti.SpecialLinear.polynomialComodule`, `TauCeti.SpecialLinear.isAtom_binaryForms_of_charZero`,
`TauCeti.FGComoduleCat.of`; Mathlib `Polynomial.Chebyshev.S`.

**Checks.**

- `X_1 ⊗ X_1 ≅ X_0 ⊞ X_2` becomes `V ⊗ V ≅ 𝟙 ⊞ Sym² V`, dimensions `4 = 1 + 3`.
- At `δ = −2` the quantum dimension `[n + 1] = (−1)ⁿ (n + 1)` of `X_n` (`TauCeti.qInt_neg_two_left`)
  is `(−1)ⁿ dim Sym^n V`, the trace of the central involution `z` (TemperleyLieb §8.2) on
  `Sym^n V`: the planar pivotal structure of TemperleyLieb §3.2 corresponds to the standard pivotal
  structure of `Rep(SL₂)` twisted by `z`, as in 10.2, and the parity-twisted one of that section's
  Check to the standard one.
- `n = 2`: `f₂ = 1 − [2]⁻¹ e₁ = 1 + e₁/2` at `δ = −2`, and `1 + (σ − 1)/2 = (1 + σ)/2` is the
  symmetrizer. At `δ = +2` (the B-form, 10.6) the same formula `1 − e₁/2` is not the symmetrizer of
  the B-form action: there `e₁ = 1 − J₂σJ₂`, and `f₂` is the symmetrizer conjugated by `J₂`.
- Dimensions: `dim Sym^n V = n + 1 = finrank (binaryForms k n)`, and
  `(a + 1)(b + 1) = ∑_c (c + 1)`, for instance `3 · 3 = 1 + 3 + 5`. The same decomposition for the
  Lie algebra `sl₂` is Tau Ceti's `TauCeti.Sl2Std.isInternal_cgSummand` with
  `TauCeti.Sl2Std.nonempty_lieModuleEquiv_cgSummand`, with the same multiplicities.
- The classification agrees with 1.8 and 3.1: in characteristic zero `binaryForms k d` is
  `Δ(d) = L(d)`, the simple module of highest weight `d`.

### 10.6 `δ = +2`: the twisted equivalence and its braiding

Let `k` be a field of characteristic not `2` (in characteristic `2`, `δ = 2 = −2` and this is
10.4), and let `Γ⁺ : TL(k, 2) ⥤ Rep(SL₂)^z` be TemperleyLieb §8.5's twisted evaluation functor,
with `Rep(SL₂)^z` the twist of TemperleyLieb §8.3 by the central involution `z`. Prove that its
extension along TemperleyLieb §8.1 is a fully faithful `k`-linear monoidal functor
`TLKar k 2 ⥤ Rep(SL₂)^z`, sending the generator to `V` with cap `−ω` and cup `η`, with essential
image the tilting modules, hence, in characteristic zero, a `k`-linear monoidal equivalence
`TLKar k 2 ≌ Rep(SL₂)^z`. *Route.* The objects and hom-spaces of `Rep(SL₂)^z` are those of
`Rep(SL₂)`, and `Γ⁺` sends each planar matching to `±` its image under `Γ` (TemperleyLieb §8.5), so
10.4 and 10.5 apply verbatim. This is 10.2 at `q = −1` (`δ = −[2]_(−1) = 2`), which identifies
`TLKar k 2` with `Tilt_(−1)(SL₂)`: the sign comparison (1.6) gives the same underlying `k`-linear
category as at `q = 1`, and the twist `^z` is the difference of the monoidal structures. If `k`
contains `i` with `i² = −1`, the equivalence is braided for the Kauffman braiding at `A = i` and the
braiding `β^i` (TemperleyLieb §8.5); it is not symmetric.

For the B-form of TemperleyLieb §3.6 at `q = 1` (circle `2`), TemperleyLieb §8.5's conjugation by
`J_n` and 10.4 give: over every field the B-form images of the planar matchings are linearly
independent, and over every infinite field they span the commutant of the conjugated action
`g ↦ J_n g^⊗n J_n` of `SL₂(k)`.

*Needs:* 10.4, 10.5, 10.2, 1.6; TemperleyLieb §§8.1, 8.3, 8.5.

**Checks.**

- No `k`-linear monoidal equivalence `TLKar k 2 ≌ Rep(SL₂)` exists in characteristic zero: it would
  send `X_1` to a simple object `X` with `X ⊗ X` the biproduct of two simples, which by
  Clebsch–Gordan (10.5) is `V`, and carry the self-duality of `X_1`, with circle `2`, to one of `V`,
  whose circle is always `−2` (TemperleyLieb §8.4's Check). The twist is needed.

### 10.7 `GL₂` and `PGL₂` through Temperley–Lieb

**`GL₂`, every `q`.** Let TLDetCat k δ be TemperleyLieb §8.6's determinant-graded Temperley–Lieb
category. Over every field `k` and for every `q ∈ kˣ`, including `q = ±1`, prove that
`Karoubi (Mat_ (TLDetCat k (−[2]_q))) ≌ Tilt_q(GL₂)` as `k`-linear monoidal categories, sending
`(n, a)` to `V^⊗n ⊗ D^⊗a`, where `V = Δ(ε₁)` and `D = Δ(ε₁ + ε₂)` is the invertible determinant
module. *Route.* 10.3 identifies `Tilt_q(GL₂)` with the parity-matched `ℤ`-graded objects of
`Tilt_q(SL₂)`, so that `Hom(V^⊗n ⊗ D^⊗a, V^⊗m ⊗ D^⊗b)` is `Hom_(SL₂)(Δ(ω)^⊗n, Δ(ω)^⊗m)` when
`n + 2a = m + 2b` and `0` otherwise, with the cup and cap of 10.2 becoming `D → V ⊗ V` and
`V ⊗ V → D`. The functor is defined on diagrams by 10.2's functor with the determinant lines
inserted (TLDetCat is graded exactly as these Hom spaces are), it is fully faithful by 10.2, and
every indecomposable tilting `GL₂`-module `T(a, b)` is a summand of `V^⊗(a−b) ⊗ D^⊗b` (10.3), so
TemperleyLieb §8.1's recognition criterion applies.

**`GL₂`, `q = 1`, every field.** Let `Ψ : TLDetCat k (−2) ⥤ Rep(GL₂)` be TemperleyLieb §8.6's
functor, `(n, a) ↦ V^⊗n ⊗ D_a` with `D_a` the comodule of `detᵃ`. Over every field `k`, prove that
its extension `Ψ̃ : Karoubi (Mat_ (TLDetCat k (−2))) ⥤ Rep(GL₂)` along TemperleyLieb §8.1 is fully
faithful with essential image the tilting `GL₂`-modules. *Route.* 1.8 for the root datum of `GL₂`
identifies `Tilt_1(GL₂)` with the tilting `GL₂`-modules, `V` with the standard comodule and `D`
with `D_1`; composed with the previous paragraph at `q = 1` this is `Ψ̃` precomposed with the
automorphism `(cup, cap) ↦ (−cup, −cap)`, as in 10.4. Corollaries, over every field `k`:

- **Rumer–Teller–Weyl for `GL₂`.** The images of the planar matchings of `n + m` points are a basis
  of `Hom_GL₂(V^⊗n ⊗ D_a, V^⊗m ⊗ D_b)` when `n + 2a = m + 2b`, and this space is `0` otherwise.
- In characteristic zero every `GL₂`-module is tilting (8.4 through 1.8 for the root datum of
  `GL₂`, equivalently
  `TauCeti.GeneralLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`), so `Ψ̃` is a
  `k`-linear monoidal equivalence `Karoubi (Mat_ (TLDetCat k (−2))) ≌ Rep(GL₂)`, and the simple
  objects are the `Sym^j V ⊗ D_a`.
- At `δ = +2` (`q = −1`, characteristic not `2`), TLDetCat k 2 is the twist of TLDetCat k (−2) by
  the parity of `n` (TemperleyLieb §8.6), and its envelope is `Tilt_(−1)(GL₂)` (the first paragraph
  at `q = −1`).

**`PGL₂`.** For every `q ∈ kˣ`, `Karoubi (Mat_ TL(k, −[2]_q)_even) ≌ Tilt_q(PGL₂)` is 10.3, with
`TL(k, δ)_even` the even part of TemperleyLieb §8.6. At `q = 1`, over every field `k`, prove that
the restriction of `Γ` to `TL(k, −2)_even` factors, up to isomorphism, through restriction along
`TauCeti.SpecialLinear.conjugationMap 2 k : O(PGL₂) → O(SL₂)` as a fully faithful monoidal functor
`TL(k, −2)_even ⥤ Rep(PGL₂)`, whose extension along TemperleyLieb §8.1 has essential image the
tilting `PGL₂`-modules. *Route.* Restriction along `conjugationMap`
(`TauCeti.FGComoduleCat.corestrict`, monoidal by TemperleyLieb §8.2) is fully faithful, because the
map is injective (`TauCeti.SpecialLinear.injective_conjugationMap`) and `k` is a field. Its
essential image contains `V^⊗2j`: the image of `conjugationMap` contains all products of two matrix
coefficients of `V` (the coordinates of `g ⊗ (g⁻¹)ᵀ`, with the antipode of `SL₂` permuting the
coefficients up to sign), and these are the matrix coefficients of `V ⊗ V`. Choosing preimages of
the `V^⊗2j`, the restriction of `Γ` factors as claimed, fully faithfully by 10.4. Its essential
image is identified by 1.8 for the root datum of `PGL₂` with 10.3 at `q = 1`: through 1.8 the
embedding of 1.7 is restriction along the isogeny `SL₂ → PGL₂`, so the tilting `PGL₂`-modules are
the summands of biproducts of the `V^⊗2j`. Corollaries, over every field `k`: the planar
matchings of `2i + 2j` points are a basis of `Hom_PGL₂(V^⊗2i, V^⊗2j)`; and in characteristic zero,
where every `PGL₂`-module is tilting (8.4 through 1.8, equivalently
`TauCeti.ProjectiveGeneralLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`),
`Karoubi (Mat_ TL(k, −2)_even) ≌ Rep(PGL₂)` as `k`-linear monoidal categories. The same holds for
`δ = 2` through the isomorphism of even parts of TemperleyLieb §8.5, which is also `q = −1` of 10.3.

*Needs:* 10.2, 10.3, 10.4, 8.4, 1.7, 1.8; TemperleyLieb §§8.1, 8.2, 8.3, 8.5, 8.6; Tau Ceti
`TauCeti.GeneralLinear.standardComodule`, `TauCeti.GeneralLinear.determinantGroupLike`,
`TauCeti.Comodule.ofGroupLike`, `TauCeti.FGComoduleCat.corestrict`,
`TauCeti.GeneralLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`,
`TauCeti.SpecialLinear.conjugationMap`, `TauCeti.SpecialLinear.injective_conjugationMap`,
`TauCeti.ProjectiveGeneralLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`.

**Checks.**

- The simple objects of `Rep(GL₂)` in characteristic zero are `Sym^j V ⊗ D_a`, `j ∈ ℕ`, `a ∈ ℤ`.
- In characteristic `2`, `V ⊗ V` is the indecomposable tilting `GL₂`-module `T(2, 0)`, with
  `End(V ⊗ V)` two-dimensional (10.4's Check, in degree `2`), and it is not `Sym² V ⊞ D_1`.
- The simple objects of `Rep(PGL₂)` in characteristic zero are the `Sym^(2j) V`, of odd dimension
  `2j + 1`: the adjoint representation is `Sym² V`, and `V` itself is not a `PGL₂`-representation
  (`z_V = −1`).
- In characteristic `2` the `PGL₂`-module `V ⊗ V` is the indecomposable tilting module `T(2)`, not
  simple, and the binary quadratic forms, a `PGL₂`-module (even weights), are `∇(2)` and not
  tilting (10.4's Checks), so they are not in the essential image.

### 10.8 Bounded tilting complexes and the derived category

For every field `k` and every `q ∈ kˣ`, construct the triangulated strong monoidal equivalence `Kᵇ(Tilt_q(SL₂)) ≌ Dᵇ(Rep_q(SL₂))` induced by inclusion. Use finite saturated weight ideals in the highest-weight structure: prove higher `Ext` vanishing between tiltings, construct finite tilting resolutions in each finite ideal, and extend the comparison to every bounded complex using a common finite ideal. Prove independence of the ideal. Equip the bounded derived side with the monoidal structure of BoundedTensorHomotopyCategories §1.4, using biexact tensor in `Rep_q(SL₂)`, and prove that inclusion and localization give the equivalence’s tensorator and coherence. No finite global dimension of the entire infinite-weight category or universal projectivity of tiltings is assumed. Identify the standard t-structure on the bounded derived side. At `q = 1` and `k = F̄_p`, compare through §1.8 with SheafTheoreticSmithTheory §3.5. This section states the rank-one equivalence; the corresponding equivalence for general root data is not a target of this roadmap.

Source: Ostrik, *Module categories over representations of SL_q(2) in the non-semisimple case*, arXiv:math/0509530, §2.4, Proposition 2.7, citing Beilinson–Bezrukavnikov–Mirković §1.5. The arbitrary-field version is obtained here by the split highest-weight and finite-ideal construction of §§1.5 and 8.1–8.2, not by silently widening Ostrik’s algebraically closed-field convention.

*Needs:* §§1.1, 1.5, 1.8, 8.1–8.2, 10.2; BoundedTensorHomotopyCategories §§0.1–0.2, 1.1, 1.4; SheafTheoreticSmithTheory §3.5 for the `q = 1` comparison; Mathlib `DerivedCategory.Bounded` and native t-structures; Tau Ceti `TauCeti.DerivedCategory.Bounded.Qh`.

### 10.9 Steinberg detection and non-semisimple blocks

Let `k` have characteristic zero and let `q ∈ kˣ` be a root of unity with `q ≠ ±1`; no algebraic-closure hypothesis is needed. Put `ℓ = order(q²)` and `St = T(ℓ−1)`. Prove `St` projective, `St ⊗ Y` projective for every finite-dimensional representation `Y`, and every indecomposable projective tilting. For `0 ≤ n₀ ≤ ℓ−2`, define `n_(2j) = n₀ + 2jℓ` and `n_(2j+1) = 2(j+1)ℓ−2−n₀`, and write `Bᵢ = T(nᵢ)` to distinguish these tiltings from the simple modules `L(λ)` of §1.4. Prove `B₀ = Δ(n₀)` and, for `i > 0`, the Weyl factors of `Bᵢ` are `Δ(nᵢ)` and `Δ(nᵢ₋₁)`. Deduce `End(B₀)=k`, `dim End(Bᵢ)=2` for `i>0`, `dim Hom(Bᵢ,Bⱼ)=1` for `|i−j|=1`, and zero for `|i−j|≥2`. Construct neighboring generators `αᵢ:Bᵢ→Bᵢ₊₁`, `βᵢ:Bᵢ₊₁→Bᵢ`, with `β₀α₀=0`, `αᵢαᵢ₋₁=0`, `βᵢ₋₁βᵢ=0`, and `βᵢαᵢ=αᵢ₋₁βᵢ₋₁` for `i>0` in right-to-left composition; prove the common loop is nonzero and square zero. The singleton blocks are `T(mℓ−1)=Δ(mℓ−1)`, `m≥1`, and are negligible and projective. In an infinite block the `Bᵢ` with `i>0` are the indecomposable projectives with negligible identity.

Transport this full block description through §10.2 to the indecomposables of `Karoubi (Mat_ TL(k, −(q+q⁻¹)))`, keeping endpoints, arrows and pivotal signs. Using §§9.1 and 10.1, prove each negligible tilting is a retract of `St ⊗ Y` for a tilting `Y`; after exact tensoring, `St ⊗ K` splits into its projective cohomology for every bounded tilting complex. Characterize the standard t-structure transported along §10.8 by `Hom(K,Bᵢ[n])=0` for `i>0,n<0` in its `≤0` part and for `i>0,n>0` in its `≥0` part; singleton blocks test their sole object. Prove finite length of block hearts, enough projectives and generation by subquotients of finite sums of powers of the standard representation. Include the positive-loop convention `δ=q+q⁻¹` via the parameter `−q`.

Source: Comes–Ostrik arXiv:1304.3491v1, §2.3 (Definition 2.8, Proposition 2.9, Lemma 2.11) and §4.3.3; Andersen–Polo–Wen Theorem 9.8 and Lemma 9.10, as cited there. These projectivity and retract statements are targets, not consequences of a zero-dimensional trace alone.

*Needs:* §§1.5, 8.1–8.3, 9.1, 10.1–10.2, 10.8; TemperleyLieb §§6.4–6.5, 6.8, 7.1, 7.5; BoundedTensorHomotopyCategories §§1.1–1.4; Mathlib `CategoryTheory.Projective`, derived homology and native shifts.

**Check.** For `ℓ=3,n₀=0`, the weights are `0,4,6,10,…`, and `dim T(4)=5+1=6=2ℓ`; the endpoint loop vanishes but the loop at `B₁` does not.

### Examples

- `(V^⊗4)^SL₂` has the basis `θ₁₂θ₃₄`, `θ₁₄θ₂₃` of noncrossing matchings, `θ = η`, over every field;
  in characteristic zero `Hom_SL₂(V, V^⊗3)` has dimension `catalan 2 = 2` and
  `V^⊗3 ≅ Sym³ V ⊞ V ⊞ V`.
- In characteristic zero `Γ(f₃)` is the symmetrizer of `V^⊗3`, with image
  `Sym³ V ≅ binaryForms k 3` of dimension `4`.

### Dependencies

Layers 0–4 and 7–9, with 1.6, 1.7 and 1.8; TemperleyLieb Layers 3, 4 and 7 and §§8.1–8.6 (the
monoidal extension along `Mat_` and `Karoubi`, the monoidal comodule categories, the sign twist and
the evaluation functors); Tau Ceti's comodule categories, the coordinate Hopf algebras of `SL₂`,
`GL₂` and `PGL₂` with their standard comodules, linear reductivity in characteristic zero, binary
forms, `GL_n` point separation, the permutation action on tensor powers and the spin model; the
SchurWeyl roadmap's §9.3 for a comparison Check; BoundedTensorHomotopyCategories §§0.1–0.2, 1.1–1.4 for §§10.8–10.9 and TemperleyLieb §§6.4–6.5, 6.8 for negligible/projective detection.

## Scope and ownership

- **Root datum.** Every root datum of finite type (Lusztig 1993, Chapter 2), that is, every
  QuantumEnvelopingAlgebras 0.1 datum with a finite-type Cartan matrix: the root datum of any split
  connected reductive group, semisimple or not, simply connected, adjoint or intermediate, and
  with decomposable Cartan matrix. QuantumEnvelopingAlgebras builds `U`, `U_A`, `U̇_A`, `V_A(λ)`
  and the comparison at `v = 1` for full lattices `(X, Y)`, and KacMoody, Part II states its
  generic-`q` theory for them, so no supplier is restricted to the simply connected case.
  Sawin's arguments, written for simply connected simple data, are transported by 1.7. Data of
  infinite type are excluded.
- **The quantum group.** Only the big quantum group is used: Lusztig's divided-power form
  `U_k = k ⊗_A U_A` (QuantumEnvelopingAlgebras 3.2). Quantum Frobenius, the Steinberg theorem and
  Frobenius contraction (QuantumEnvelopingAlgebras Layers 5–7) are not used; of those layers only
  5.1, 5.3 and the weight laws of 7.1 are consumed. The braiding is
  defined on weight modules, so no completed Hopf algebra is built.
- **Parameters.**
  - `k` is a field and `q ∈ kˣ` is arbitrary, including `q = ±1`, an `A`-algebra by `v ↦ q`.
  - `ℓ` is as in the Conventions: `ord(q²)` for `q² ≠ 1`, `char k` for `q² = 1`. Layers 7–9 use
    `ℓ` finite; Layers 1, 2, 4–6 and 8 hold for every `q`.
  - All `ℓ` are covered: `q` of order `ℓ` or `2ℓ`, with the lacing number dividing `ℓ` or not,
    and `q = ±1` in every characteristic. Strong linkage (Layer 7) is proved for every field and
    every root of unity, including the mixed case `q² ≠ 1` in characteristic `p`. The alcove
    description (9.3) and the fusion hypotheses (9.4) are targets in characteristic `0`, at
    `q = ±1` in characteristic `p`, and in the mixed case, where the argument follows Andersen's
    sketch (arXiv:1802.08706, Theorem 6.1).
  - Weyl filtrations of tensor products are proved over `ℤ[v, v⁻¹]` for every based module
    (6.3), and every statement over a field or at a value of `q` is its base change (6.4).
  - A characteristic-zero hypothesis appears only on the targets that use it, and is stated there.
  - Below Sawin's bound, Layer 9 constructs the semisimplification and characterizes its simple
    objects (9.2) but does not list them.
  - In the mixed case the fusion rules are not established: Andersen's §6 gives the alcove
    description and the semisimple quotient but no multiplicity formula, and the alternating-sum
    formula of 9.3 is proved only in characteristic `0` and at `q = ±1`.
- **Owned here:** for every root datum `G` of finite type, the category `Rep_q(G)` of type-1
  modules at every `q ∈ kˣ` with its braiding and twist, the change of root datum (1.7), Weyl, dual
  Weyl and tilting modules of `Rep_q(G)` at every `q`, the translation of generic-`q` simplicity and
  complete reducibility to `Rep_q(G)` (Layer 3), the integrality of the `Θ_ν` (2.1), `ψ` on `U_A`
  and `U_A^±`, the comparison of Lusztig's form with `p`, the transport of `𝐁` to `U⁺`, the based
  tensor product of two finite-dimensional based modules over `ℤ[v, v⁻¹]` and the integral
  filtration theorem with its base change to every ring (Layers 5–6), induction from the
  quantum Borel subalgebra with Kempf and Grothendieck vanishing at every `q`, together with
  Kashiwara's Demazure-module theorem over `ℤ[v, v⁻¹]` and the ampleness of `H^•_q` that the route
  to Kempf vanishing needs (7.1; KacMoody, Part II does not treat Demazure crystals), the strong
  linkage principle for every field and every root of unity (7.2), the general
  semisimplification theorem, `C(G, q, s)`, the alcove description and the Kac–Walton formula, the
  computation of Hom spaces with the ordinary generators and of highest components in tensor products
  (1.9–1.10), the quasi-minuscule tensor rule and its truncation (3.5, 9.6), the eigenvalues of the
  braiding on a tensor square with their signs (3.6, 8.6), tensor products that stay in the closed
  alcove and the quotient generated by one module (8.5, 9.7–9.8), the
  sign comparison of `Rep_q(G)` with `Rep_(−q)(G)` as `k`-linear categories (1.6), the
  identification of `Rep_1(G)` with `TauCeti.FGComoduleCat k O(G)`, monoidally and symmetrically,
  with `Δ(λ)`, `∇(λ)`, `L(λ)` going to the Weyl, induced and simple modules of `G` (1.8), and the
  comparison of `Tilt_q(SL₂)` with Temperley–Lieb for every `q ∈ kˣ`, which is the one place where
  Temperley–Lieb is compared with representations of `SL₂`, with its restriction to the even part
  for `PGL₂` and the description of `Tilt_q(GL₂)` by `Tilt_q(SL₂)` and the determinant (10.3), and
  its classical corollaries at `q = ±1` (10.4–10.7): over every field, the equivalences of the
  Karoubi envelopes of `TL(k, ∓2)`, of the determinant-graded category and of the even part with
  the tilting modules of the algebraic groups `SL₂`, `GL₂` and `PGL₂`, the Rumer–Teller–Weyl basis
  for each, and its algebra-level form on the spin model; in characteristic zero, the equivalences
  with `Rep(SL₂)`, its twist by the sign 3-cocycle, `Rep(GL₂)` and `Rep(PGL₂)`, tensor-power
  generation, the Jones–Wenzl projections as symmetrizers, the binary forms as the simple
  `SL₂`-modules and the Clebsch–Gordan rule.
- **Owned elsewhere:**
  - the coordinate Hopf algebra `O(SL_q(2))` and its reconstruction from `Tilt_q(sl₂)`: NonsymmetricTannakaReconstruction §2.6, consuming §10.2. The equivalence of its finite-dimensional comodules with `Rep_q(SL₂)` is outside this roadmap and is stated by no roadmap; §10.8 works directly in `Rep_q(SL₂)` and does not use it;
  - the generic algebra, `U_A`, PBW bases, braid automorphisms, Weyl lattices `V_A(λ)` and the
    root-of-unity modules `Δ_ζ(λ)`, `L_ζ(λ)` over subfields of `ℂ`: QuantumEnvelopingAlgebras;
  - simplicity and complete reducibility of quantum `O_int` for the generic algebra, including
    finite-dimensional modules in finite type and the signed modules, Kashiwara operators, crystal
    and global bases, and Saito's PBW theorem: KacMoody, Part II, whose contracts (C) and (S)
    Layer 3 consumes, (P), (G1), (G2) and (W) Layer 5 consumes, and whose crystals `B(λ)`, global
    bases of `V(λ)` and extremal vectors (its 2.2, 3.2, 5.5, 6.4) 7.1 consumes;
  - Lusztig's quasi-R-matrix over `ℚ(v)` with `ΘΘ̄ = 1` and its intertwining identity, the
    involution `Ψ` of a tensor product, `ψ` on `U̇_A` and on `V_A(λ)`, based modules and their
    morphisms, `V(λ)` as a based module, and the canonical bases of `V(λ₁) ⊗ ⋯ ⊗ V(λ_r)` with
    their `A`-forms: KacMoodyPartII §§7.3–7.5 and 7.7–7.8, for every symmetrizable datum (over `ℤ`
    in finite type), which 2.1, 5.1, 6.1 and 6.2 consume in finite type;
  - pivotal, spherical and balanced categories, traces, dimensions and the fusion-category
    hypotheses: PivotalSpherical;
  - morphism ideals, monoidal ideals and monoidal quotients, and the Temperley–Lieb category:
    TemperleyLieb;
  - the complex rank-one `U_q(sl₂)`, `FiniteHopfModuleCat` and its pivotal structure for a
    group-like pivot: QuantumGroups Layer 8;
  - Krull–Schmidt categories: ArtinAlgebras;
  - the hyperalgebra `Dist(G)`, its identification with `k ⊗ U_ℤ`, the identification of
    representations of `G` with locally finite `Dist(G)`-`T`-modules, and the classical
    highest-weight theory of `G` (induced and Weyl modules, linear reductivity in characteristic
    zero): ReductiveGroups (§§9C, 10A.2, 10B, Layer 6); the identification of `U_1/(K_μ − 1)` with
    the Kostant form and of the specialized Weyl lattices with the classical ones:
    QuantumEnvelopingAlgebras 3.3 and 4.2;
  - for the algebraic group `G`: Kempf vanishing, SchubertGeometry S5.5–S5.6; good filtrations,
    the `Ext` vanishing between Weyl and induced modules, Donkin's criterion and the tensor theorem
    for good filtrations, LanglandsParameterStacks §4.1; rational tilting modules over `F̄_p`,
    their classification and their tensor closure, SheafTheoreticSmithTheory §§3.3–3.4; for
    `G = GL_N` over a field of characteristic `p`, the isomorphism of the Weyl module with the
    induced module, both simple, on the open lowest alcove (the case `q = 1`, `λ ∈ C_p` of 7.3's
    first item), and linkage in multiset form for the reductions of the dual Weyl lattices (implied
    by 7.2 at `q = 1`), IntegralWeylModulesOfGeneralLinearGroups §0.2 and §2.1 (d). The
    targets here are the `U_q` statements at every `q`, proved uniformly through `U_A`; at `q = 1`
    they agree with these through 1.8;
  - the comparison of the modified forms at `ζ` and `−ζ`: QuantumEnvelopingAlgebras 5.3;
  - the evaluation functors of Temperley–Lieb into `Rep(SL₂)`, its twist and `Rep(GL₂)`, the
    determinant-graded Temperley–Lieb category and the even part, with the monoidal extension
    along `Mat_` and `Karoubi`, the monoidal comodule categories and the sign twist: TemperleyLieb
    Layer 8.
- **Excluded:**
  - modular data: the `S`-matrix, transparency, the Müger and Bruguières criterion, balancing,
    the Kac–Peterson formula, the modularity criterion across all `ℓ`, intermediate-lattice
    subcategories, fields of definition, the Galois action and integral models. These are for a
    separate modular-data roadmap, which would consume `C(G, q, s)` with its braiding, twist and
    `quantumDim`, the `z_V` scalars and the Weyl-filtration multiplicities;
  - the Kazhdan–Lusztig and Finkelberg equivalences with affine Lie algebras. At integer level and
    `q = e^(πi/ℓ)`, Finkelberg's theorem identifies `C(G, q)` with the fusion category of level-`k`
    integrable representations of the affine Lie algebra;
  - unitarity;
  - category `O_int` and canonical bases beyond finite type (KacMoody, Part II);
  - computations of specific examples.

## Exact supplier contracts

### From Mathlib

- Root pairings: `RootPairing`, `RootPairing.Base`, `RootPairing.weylGroup`.
- Cartan matrices: `CartanMatrix.F₄` and the rest of `Mathlib/LinearAlgebra/Matrix/Cartan/Basic.lean`.
- Algebra: `IsPrimitiveRoot`, `LaurentPolynomial`, `AddMonoidAlgebra`.
- Categories: `BraidedCategory`, `RigidCategory`, `MonoidalPreadditive`, `MonoidalLinear`,
  `Karoubi`, `Mat_`, `CategoryTheory.Abelian.Ext`, `Simple`, `Indecomposable`,
  `Functor.IsEquivalence`, `SymmetricCategory`, `CategoryTheory.ObjectProperty.FullSubcategory`;
  for §§10.8–10.9, `DerivedCategory.Bounded`, native t-structures and `CategoryTheory.Projective`.
- For 10.4–10.5: `Matrix.SpecialLinearGroup`, `Subalgebra.centralizer`, `Polynomial.Chebyshev.S`,
  `catalan`.

### From Tau Ceti

- For §10.8, `TauCeti.HomotopyCategory.Bounded` and the localization `TauCeti.DerivedCategory.Bounded.Qh` into Mathlib `DerivedCategory.Bounded`; the bounded derived tensor is supplied by BoundedTensorHomotopyCategories §1.4.

- Root systems (`TauCeti/LinearAlgebra/RootSystem/`): `RootPairing.affineWeylGroup`,
  `RootPairing.fundamentalAlcove`, `RootPairing.closedFundamentalAlcove`,
  `RootPairing.mem_fundamentalAlcove_iff_forall_isPos`, `RootPairing.componentPairing`,
  `RootPairing.isIrreducible_componentPairing`, `RootPairing.componentCoweight`,
  `RootPairing.root'_componentCoweight`,
  `RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq`,
  `RootPairing.Base.highestRoot`, `RootPairing.Base.dualCoxeterNumber`, `TauCeti.longestElement`.
- Characters (`TauCeti/Algebra/Lie/HighestWeight/`):
  `TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator`,
  `TauCeti.finrank_eq_prod_coweightPairing_div`,
  `TauCeti.tensorMultiplicity_eq_sum_weylSign_mul_formalCharacter_coeff` (Racah–Speiser).
- Quantum integers (`TauCeti/QuantumGroups/QuantumInteger/`): `TauCeti.quantumInteger`,
  `TauCeti.quantumOrder`.
- Hopf modules (`TauCeti/Algebra/Category/FiniteHopfModuleCat/`): `TauCeti.FiniteHopfModuleCat k H`,
  with `FiniteHopfModuleCat.rigidCategory`, the double-dual isomorphism
  `FiniteHopfModuleCat.unitEvalNatIso` and its monoidality for a group-like `g`,
  `FiniteHopfModuleCat.unitEvalNatIso_isMonoidal`.
- Pivotal and spherical categories: `TauCeti.PivotalCategory`, `TauCeti.SphericalCategory`,
  `TauCeti.quantumDim`, `leftTrace`, `leftDim`, `rightDim`; `TauCeti.BalancedCategory`,
  `TauCeti.RibbonCategory`, `TauCeti.pivotalBalancedEquiv`, `TauCeti.balancedOfBraidedPivotal`;
  `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`, `TauCeti.fusionCoeff`.
- Ideals and quotients: `TauCeti.MorphismIdeal`, `TauCeti.MonoidalIdeal`,
  `TauCeti.MonoidalQuotient`, `TauCeti.toMonoidalQuotient`.
- Comodule categories and the classical groups (`TauCeti/Algebra/Coalgebra/Comodule/`,
  `TauCeti/Algebra/AlgebraicGroup/`), for 1.8 and 10.4–10.7: `TauCeti.FGComoduleCat` with its
  monoidal, symmetric (`TauCeti.FGComoduleCat.instSymmetricCategory`), rigid and abelian
  structure, `TauCeti.FGComoduleCat.of`, `TauCeti.FGComoduleCat.corestrict`,
  `TauCeti.Comodule.endOfPoint`, `TauCeti.Comodule.ofGroupLike`; for `SL₂`:
  `TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.standardComodule`,
  `TauCeti.SpecialLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`,
  `TauCeti.SpecialLinear.polynomialComodule`, `TauCeti.SpecialLinear.binaryForms`,
  `TauCeti.SpecialLinear.isAtom_binaryForms_of_charZero`,
  `TauCeti.SpecialLinear.isAtom_binaryForms_iff_of_charP`,
  `TauCeti.SpecialLinear.eq_bot_or_eq_bot_of_le_binaryForms_of_disjoint`,
  `TauCeti.SpecialLinear.conjugationMap` (`O(PGL_n) → O(SL_n)`),
  `TauCeti.SpecialLinear.injective_conjugationMap`; for `GL₂`:
  `TauCeti.GeneralLinear.coordinateHopfAlgebra`, `TauCeti.GeneralLinear.standardComodule`,
  `TauCeti.GeneralLinear.determinantGroupLike`,
  `TauCeti.GeneralLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`,
  `TauCeti.GeneralLinear.eq_of_forall_generalLinearToPoint_apply_eq` (over an infinite field the
  points of `GL_n` separate `O(GL_n)`); for `PGL₂`:
  `TauCeti.ProjectiveGeneralLinear.coordinateHopfAlgebra` (arguments `n k`),
  `TauCeti.ProjectiveGeneralLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`.
- Temperley–Lieb and tensor powers (`TauCeti/Algebra/TemperleyLieb/`,
  `TauCeti/Combinatorics/PlanarMatching/`, `TauCeti/RepresentationTheory/Symmetric/TensorAction/`,
  `TauCeti/Algebra/Lie/Sl2/ClebschGordan.lean`), for 10.4–10.5: the spin model
  `TauCeti.TemperleyLieb.spinRep q hδ` for `δ = −(q + q⁻¹)`, `TauCeti.TemperleyLieb.jonesWenzl`,
  `TauCeti.TemperleyLieb.existsUnique_jonesWenzl`, `TauCeti.TemperleyLieb.aug`;
  `TauCeti.PlanarMatching.isEmpty_of_not_even`, `TauCeti.PlanarMatching.card_planarMatching`;
  `TauCeti.qInt_neg_two_left`; `TauCeti.permTensorAction`; `TauCeti.Sl2Std.isInternal_cgSummand`,
  `TauCeti.Sl2Std.nonempty_lieModuleEquiv_cgSummand` (a comparison Check of 10.5).

### From TauCetiRoadmap.QuantumEnvelopingAlgebras

- 0.1: the `CartanDatum` on full lattices `(X, Y)`, which is a root datum in Lusztig's sense, and
  maps of data. Every item below is stated there for full lattices.
- Layers 0, 1, 3 and 4: the datum, Gaussians, Lusztig's form on `f` (generator norms
  `(1 − vᵢ⁻²)⁻¹`), nondegenerate in each degree (1.0), the generic algebra and its Hopf structure
  (1.2), the identification of `f` with `U^-` (1.3), the pairing `p` (1.4), `U_A` with its PBW
  basis and base change (3.1–3.2), and `V_A(λ)` with its comparison at `v = 1` (4.1–4.2).
- 2.1–2.3: the braid automorphisms `Tᵢ`, the root vectors, and the character formula.
- 3.3: the isomorphism `U_1/(K_μ − 1) ≅ U_ℤ` with the full-`Y` Kostant form, by
  `Eᵢ^(m) ↦ Xᵢ^(m)`, `Fᵢ^(m) ↦ Yᵢ^(m)`, `[K_y; 0 choose m] ↦ binom(H_y, m)`, compatible with the
  Hopf structures and with base change (used in 1.1 and 1.8).
- 4.2: the `U_ℤ`-isomorphism `Φ_λ : V₁(λ) ≅ V_ℤ(λ)` onto the highest-generated classical lattice,
  natural under base change to every commutative ring (used in 1.8 for Weyl modules).
- 5.1: the normalized symmetrizer `d_norm`; 5.3: the modified form `U̇_A` and its presentation, and
  the sign comparison `Ψ : R ⊗_(v↦−ζ) U̇_A ≅ R ⊗_(v↦ζ) U̇_A` fixing every `1_λ` and multiplying each
  `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ` by a sign (used in 1.6).
- 6.1: `Δ_ζ(λ)` and `L_ζ(λ)`; 7.1: the weight laws of a type-1 module.

### From TauCetiRoadmap.KacMoodyPartII

- (C), 1.2–1.3: simplicity of the irreducible integrable modules `V(λ)` and complete reducibility
  of `O_int` for the generic algebra, in particular of finite-dimensional type-1 modules in finite
  type; `V(λ)` is the unique finite-dimensional integrable highest-weight module of highest weight
  `λ`.
- (S), 1.5: the same for the signed modules in finite type.

- 0.1: Lusztig's bar involution `ψ` of `U`; 5.2: the involution `ψ_λ(x v_λ) = ψ(x) v_λ` of
  `V(λ)`; Conventions and 5.4: the notation `(·,·)_L` for Lusztig's form of
  QuantumEnvelopingAlgebras 1.0, and its relation to Kashiwara's form.
- 2.2 and 3.2: the crystal `B(λ)` of `V(λ)`, with `ẽᵢ`, `f̃ᵢ`, `εᵢ` and `φᵢ`; 5.5: the global basis
  `G_λ(b)` of `V(λ)`, an `A`-basis of `V_A(λ)` by 5.5 (with 6.4 identifying `V_A(λ)`), its string
  property (`fᵢ^m V(λ)` is spanned by the `G_λ(b)` with `εᵢ(b) ≥ m`), and the extremal vectors
  `u_(wλ)`, which are global basis vectors. Used in 7.1, which proves from them the Demazure-module
  theorem behind Kempf vanishing.

In Lusztig's normalization, with Part II's `ψ`, `U⁻_A` and `v_λ`:

- (P), 6.3: for every reduced expression `𝐢` of `w₀`, the `ℤ[v⁻¹]`-span `𝓛⁻` of the barred PBW
  monomials `F̄_𝐢^(c)` is independent of `𝐢` and equals `U⁻_A ∩ ψ(L(∞))⁻`; their classes in
  `𝓛⁻/v⁻¹𝓛⁻` form a `ℤ`-basis independent of `𝐢` as a set.
- (G1), 5.6: `𝐁 = {G(b)⁻ : b ∈ B(∞)}` is `ψ`-invariant, an `A`-basis of `U⁻_A`, weight-homogeneous,
  contains every `Fᵢ^(n)`, and `𝐁 ∪ −𝐁 = {x ∈ U⁻_A : ψx = x, (x, x) ∈ 1 + v⁻¹ℤ[[v⁻¹]]}`.
- (G2), 6.3: `G(b_𝐢(c))⁻` is the unique `ψ`-invariant element of `F̄_𝐢^(c) + v⁻¹𝓛⁻`.
- (W), 5.6 and 6.4: `{bv_λ : b ∈ 𝐁, bv_λ ≠ 0}` is an `A`-basis of `V_A(λ)`, the kernel of
  `U⁻_A → V_A(λ)` is spanned by the other elements of `𝐁`, and each `bv_λ` is `ψ_λ`-invariant.

From its Layer 7, in finite type, with `𝕜 = ℤ` and with `Θ^L` for its `Θ`:

- 7.1: the vectors `G⁻_λ(b)`, `b ∈ B(λ)`, which are the nonzero `G(b')⁻v_λ`, so that
  `{G⁻_λ(b)} = 𝐁(λ)v_λ`; bases at `v = ∞` for Lusztig's operators. Used in 6.1.
- 7.2: for integrable modules `M`, `M'` with bases at `v = ∞` `(L, B)` and `(L', B')`, the
  tensor product of the lattices with `B ⊗ B'` is a basis at `v = ∞` of `M ⊗ M'`. Used in 6.2.
- 7.3: `ψ` on `U̇` with `ψ(u1_λ) = ψ(u)1_λ`, preserving `U̇_A`. Used in 5.1.
- 7.4: based modules over `ℤ` and their morphisms; `ψ_M` is an involution preserving `M_A`. Used
  in 5.1 and 6.1.
- 7.5: Lusztig's quasi-R-matrix `Θ^L = Σ_ν Θ^L_ν`, `Θ^L_ν ∈ U⁻_(−ν) ⊗ U⁺_ν`, the unique family
  with `Θ^L_0 = 1 ⊗ 1` and `Δ(u)Θ^L = Θ^L Δ̄(u)`, with `Θ^L_(αᵢ) = −(vᵢ − vᵢ⁻¹)Fᵢ ⊗ Eᵢ` and
  `Θ^L Θ̄^L = Θ̄^L Θ^L = 1`; its action on tensor products of finite-dimensional modules, and the
  involution `Ψ = Θ^L ∘ (ψ_M ⊗ ψ_(M'))` with `Ψ(um) = ψ(u)Ψ(m)`. Used in 2.1, 5.1 and 6.2.
- 7.8: `(V(λ), {G⁻_λ(b)})` is a based module over `ℤ` with `M_A = V_A(λ)` and `ψ_M = ψ_λ`; for
  `λ₁, …, λ_r ∈ X⁺`, `V(λ₁) ⊗ ⋯ ⊗ V(λ_r)` with its canonical basis (7.7) is a based module over
  `ℤ` whose `A`-form is `V_A(λ₁) ⊗_A ⋯ ⊗_A V_A(λ_r)`. Used in 5.1, 6.1 and 6.2.

### From TauCetiRoadmap.ReductiveGroups

- §9B: the split connected reductive group of a root datum `(X, Y)`, its torus, root subgroups
  and big cell. §9C: the distribution algebra `Dist(G)` of the split group and
  `A ⊗_ℤ U_ℤ ≃ Dist_A(G_A)`.
- §10A.2, items 1–3: for the split connected reductive `G` of any root datum `(X, Y)` over a
  field `k`, differentiation is an equivalence from `TauCeti.FGComoduleCat k O(G)` to
  finite-dimensional `Dist(G)`-`T`-modules (`X`-graded `Dist(G)`-modules on which `binom(H_y, n)`
  acts on `M_λ` by `binom(⟨λ, y⟩, n)` and `E_α^(n)` maps `M_λ` to `M_(λ+nα)`), commuting with the
  forgetful functors, strong monoidal, rigid and symmetric; for `G` semisimple simply connected
  the grading is unique (Jantzen 1987, Part II, 1.20). Used in 1.8 and, through it, at `q = 1`
  everywhere, in particular for `GL₂` and `PGL₂` in 10.3.
- §10B: induced modules `∇(λ)`, Weyl modules `Δ(λ)`, their simple heads and socles, and
  `Δ = ∇ = L` in characteristic zero; Layer 6: linear reductivity in characteristic zero. Used in
  3.1–3.2 and 7.1.

### From TauCetiRoadmap.SchubertGeometry

- S3.2: the identification of the induced module `∇(λ)` with the sections of its line bundle on
  the flag variety; S5.5–S5.6: Kempf vanishing, the vanishing of the higher cohomology of that
  line bundle for dominant `λ`, over every field. Used in 7.1, which agrees with them at `q = 1`.

### From TauCetiRoadmap.PivotalSpherical

- The finite semisimple categories `IsFiniteSemisimpleCategory` and `SimpleClasses`, verified in
  9.4, and the fusion coefficients `fusionCoeff`, used in 9.5: Tau Ceti declarations that
  PivotalSpherical's Tau Ceti contract lists and its fusion-level statements carry.

### From TauCetiRoadmap.TemperleyLieb

- §§6.4–6.5 and 6.8 provide traces, negligible morphisms and their generation for §10.9; they do not independently supply the block quiver, which is stated in §10.9.

- Layer 7: the Karoubi envelope and its root-of-unity quotient, the morphism and monoidal ideals
  and monoidal quotients with their braided, rigid, pivotal, spherical and ribbon descents, the
  `Karoubi` and `Mat_` lifts, and the criterion that a `K`-linear, additive, idempotent-complete
  category with a pairwise orthogonal family `Xᵢ`, `End(Xᵢ) ≃ₐ K`, decomposing every object, is
  abelian and Hom-finite.
- 3.5: the Kauffman braiding; 3.4: corner-dragging; 3.2: the planar pivotal structure; 4.2:
  presentedTLEquiv, identifying Tau Ceti's presented algebra with the diagram algebra; 7.4: the
  generic classification of the envelope (the `X_n`, Clebsch–Gordan).
- Layer 8, used in 10.4–10.7: §8.1, the strong monoidal extension of an additive strong monoidal
  functor along `Mat_` and `Karoubi`, and the recognition criterion (fully faithful, every object a
  summand of a biproduct of images) for an equivalence; §8.2, the `k`-linear monoidal structure on
  `TauCeti.FGComoduleCat`, the strong monoidal corestriction along bialgebra maps, and the central
  involution `z` of `Rep(SL₂)`; §8.3, the twist `C^z` of a linear monoidal category by a monoidal
  involution, its braidings `β^s` and `β^i`, and `TL(R, −δ) ≅ TL(R, δ)^z`; §8.4, the evaluation
  functor `Γ : TL(R, −2) ⥤ Rep(SL₂)` (cup `η`, cap `ω`, `1 + Γ(e_i)` the flip, `Γ(z) = z`); §8.5,
  the twisted functor `Γ⁺ : TL(R, 2) ⥤ Rep(SL₂)^z`, braided at `A = i`, the isomorphism of even
  parts and the B-form as the `J_n`-conjugate of `Γ`; §8.6, the determinant-graded category
  TLDetCat R δ, its functor `Ψ : TLDetCat R (−2) ⥤ Rep(GL₂)`, and the even part `TL(R, δ)_even`.

### From TauCetiRoadmap.QuantumGroups

- Layer 8: the complex `U_q(sl₂)` (8.1) and `FiniteHopfModuleCat` (8.5), with the pivotal
  structure of a group-like `g` implementing `S²` and its traces, `rightTrace f = tr(g f)` and
  `leftTrace f = tr(g⁻¹ f)` (8.5), used in the Conventions, 1.1 and 2.3.

### From TauCetiRoadmap.ArtinAlgebras

- §0.2: Krull–Schmidt categories, those in which every object is a finite biproduct of objects
  with local endomorphism rings, used in 8.1 and 9.1.

### From TauCetiRoadmap.RepresentationTheory.SchurWeyl

- §9.3: the symplectic first fundamental theorem for `Sp₂ = SL₂`, which 10.4's Checks compare with.

### From TauCetiRoadmap.ReflectionInvariantTheory

- 4.4: the Coxeter number `h`.

### From TauCetiRoadmap.BoundedTensorHomotopyCategories

- §§0.1–0.2 and 1.1–1.4 supply bounded homotopy categories, triangles, signed tensor, splitting, exact nonzero-object detection and the bounded derived tensor product for §§10.8–10.9.

### From TauCetiRoadmap.SheafTheoreticSmithTheory

- §3.5 supplies, for its coefficient field `k = F̄_p`, the equivalence `Kᵇ(Tilt_k(Ĥ)) ≌ Dᵇ(Rep_k(Ĥ))` with which §10.8 is compared at `q = 1`; §3.3 supplies the rational tilting modules cited in 8.2.

## References

- V. Ostrik, *Module categories over representations of SL_q(2) in the non-semisimple case*, arXiv:math/0509530, §2.4, Proposition 2.7.
- J. Comes and V. Ostrik, *On Deligne’s category Repᵃᵇ(S_d)*, arXiv:1304.3491v1, §2.3 and §4.3.3.
- A. Beilinson, R. Bezrukavnikov and I. Mirković, *Tilting exercises*, §1.5, as cited in Ostrik §2.4; the finite-ideal comparison is a target in §10.8.

- G. Lusztig, *Introduction to Quantum Groups*, Progress in Mathematics 110, Birkhäuser, 1993.
  Numbered locators are as restated by McGerty (31.1.3), Bao–Wang 2016 (4.1.2, 24.1.6, 24.3.3 and
  Chapter 27), Bao–Song and Lan (Chapter 27).
- G. Lusztig, *Canonical bases arising from quantized enveloping algebras*, J. Amer. Math. Soc. 3
  (1990), 447–498.
- G. Lusztig, *Quivers, perverse sheaves, and quantized enveloping algebras*, J. Amer. Math. Soc. 4
  (1991), 365–421.
- J. C. Jantzen, *Lectures on Quantum Groups*, Graduate Studies in Mathematics 6, AMS, 1996.
- H. H. Andersen, P. Polo, K. Wen, *Representations of quantum algebras*, Invent. Math. 104
  (1991), 1–59.
- H. H. Andersen, *Tensor products of quantized tilting modules*, Comm. Math. Phys. 149 (1992),
  149–159.
- H. H. Andersen, *Simple modules for Temperley–Lieb algebras and related algebras*, J. Algebra
  520 (2019), 276–308, arXiv:1709.00248. Numbering as in the arXiv source.
- J. W. Barrett, B. W. Westbury, *Spherical categories*, Adv. Math. 143 (1999), 357–375.
- C. M. Ringel, *The category of modules with good filtrations over a quasi-hereditary algebra has
  almost split sequences*, Math. Z. 208 (1991), 209–223.
- H. H. Andersen, J. Paradowski, *Fusion categories arising from semisimple Lie algebras*, Comm.
  Math. Phys. 169 (1995), 563–588.
- J. Paradowski, *Filtrations of modules over the quantum algebra*, in *Algebraic groups and their
  generalizations*, Proc. Sympos. Pure Math. 56, AMS, 1994, 93–108.
- Y. Saito, *PBW basis of quantized universal enveloping algebras*, Publ. Res. Inst. Math. Sci. 30
  (1994), 209–232.
- M. Kaneda, *Based modules and good filtrations in algebraic groups*, Hiroshima Math. J. 28
  (1998), 337–344.
- M. Kaneda, *Cohomology of infinitesimal quantum algebras*, J. Algebra 226 (2000), 250–282, as
  cited by Ryom-Hansen, §1.6.
- H. H. Andersen, C. Stroppel, D. Tubbenhauer, *Cellular structures using `U_q`-tilting modules*,
  Pacific J. Math. 292 (2018), 21–59, arXiv:1503.00224, and its supplementary notes in the arXiv
  source.
- S. F. Sawin, *Quantum groups at roots of unity and modularity*, J. Knot Theory Ramifications 15
  (2006), 1245–1277, arXiv:math/0308281. Numbering as in the arXiv source.
- J. C. Jantzen, *Representations of Algebraic Groups*, Pure and Applied Mathematics 131,
  Academic Press, 1987. Numbering as in this first edition.
- G. Georgiev, O. Mathieu, *Fusion rings for modular representations of Chevalley groups*, in
  *Mathematical aspects of conformal and topological field theories and quantum groups*, Contemp.
  Math. 175, AMS, 1994, 89–100.
- G. Georgiev, O. Mathieu, *Catégorie de fusion pour les groupes de Chevalley*, C. R. Acad. Sci.
  Paris Sér. I Math. 315 (1992), 659–662.
- V. Ostrik, *On symmetric fusion categories in positive characteristic*, Selecta Math. (N.S.) 26
  (2020), Paper 36, arXiv:1503.01492. Numbering as in the arXiv source.
- H. H. Andersen, C. Stroppel, *Fusion rings for quantum groups*, Algebr. Represent. Theory 17
  (2014), 1869–1888, arXiv:1212.5736. Numbering as in the arXiv source.
- K. McGerty, *Hall algebras and quantum Frobenius*, arXiv:math/0601150. Numbering as in the arXiv
  source.
- E. C. Rowell, *From quantum groups to unitary modular tensor categories*, Contemp. Math. 413,
  AMS, 2006, 215–230, arXiv:math/0503226.
- P. Etingof, V. Ostrik, *On semisimplification of tensor categories*, arXiv:1801.04409.
- H. H. Andersen, *The strong linkage principle for quantum groups at roots of 1*, J. Algebra 260
  (2003), 2–15. Locators and hypotheses as restated by Hodge–Karuppuchamy–Scott and by
  Andersen–Stroppel–Tubbenhauer; the published text was not available to this roadmap.
- H. H. Andersen, K. Wen, *Representations of quantum algebras. The mixed case*, J. Reine Angew.
  Math. 427 (1992), 35–50.
- T. L. Hodge, P. Karuppuchamy, L. L. Scott, *Remarks on the ABG induction theorem*,
  arXiv:1603.05699. Numbering as in the arXiv source.
- S. Ryom-Hansen, *A q-analogue of Kempf's vanishing theorem*, Mosc. Math. J. 3 (2003), 173–187,
  arXiv:0905.0236. Numbering as in the arXiv source.
- M. Kashiwara, *The crystal base and Littelmann's refined Demazure character formula*, Duke Math.
  J. 71 (1993), 839–858. Numbering as cited by Ryom-Hansen.
- H. H. Andersen, *Higher Jones algebras and their simple modules*, arXiv:1802.08706v3. Numbering
  as in the arXiv v3 PDF: Remark 1, p. 4 (the bottom alcove in the modular case); Theorem 3.3 and
  its proof, pp. 7–8; §6, opening, p. 20 (the quantum group over an arbitrary field at a root of
  unity); §6.1 and Theorem 6.1, p. 21.
- H. Bao, W. Wang, *Canonical bases in tensor products revisited*, Amer. J. Math. 138 (2016),
  1731–1738, arXiv:1403.0039. Numbering as in the arXiv source.
- H. Bao, J. Song, *Coordinate rings on symmetric spaces*, arXiv:2402.08258. Numbering as in the
  arXiv source.
- Y. Lan, *Lusztig sheaves, decomposition rule and restriction rule*, arXiv:2504.14911. Numbering
  as in the arXiv source.
- G. Rumer, E. Teller and H. Weyl, *Eine für die Valenztheorie geeignete Basis der binären
  Vektorinvarianten*, Nachr. Ges. Wiss. Göttingen, Math.-Phys. Kl. (1932), 499–504: the
  noncrossing basis of the `SL₂`-invariants of `V^⊗2j` (10.4), located through Kuperberg,
  Theorem 2.2.
- G. Kuperberg, *Spiders for rank 2 Lie algebras*, Comm. Math. Phys. 180 (1996), 109–151,
  arXiv:q-alg/9712003. Numbering as in the arXiv source: the `A₁` spider at circle value `−2` and
  the Rumer–Teller–Weyl theorem in that normalization (§2, Theorem 2.2), and the symmetric powers
  as clasped web spaces (§2.2) (10.4, 10.5).
