# Roadmap: quantum groups at roots of unity and their fusion categories

**Summary.** Let `g` be a simple Lie algebra and `q` a root of unity. The finite-dimensional
type-1 modules over Lusztig's divided-power quantum group at `q` form a braided, pivotal,
non-semisimple category. This roadmap builds that category and, inside it, the tilting modules:
the modules with both a Weyl and a dual Weyl filtration. They are closed under tensor product. The
quotient of the tilting modules by the negligible morphisms is a spherical braided fusion category
`C(g, q, s)`, where `s` is a chosen root of `q` used to define the braiding.

The headline theorems are these. For every root of unity, the simple objects of `C(g, q, s)` are
the indecomposable tilting modules of nonzero quantum dimension. In characteristic zero, and when
the order of `q²` is at least the bound of Sawin (equivalently, when `0` lies in the level-`ℓ`
alcove), they are indexed by the dominant weights in that alcove. The alcove is cut out by the
highest root or by the highest short root, according to whether the lacing number divides `ℓ`.
Their quantum dimensions are the values of the quantum Weyl dimension formula, and the fusion rules
are given by the Kac–Walton formula, an alternating sum of classical tensor multiplicities over
the affine Weyl group. Along the way the roadmap builds the generic-`q` theory it needs (simplicity
of Weyl modules and complete reducibility, from KacMoody, Part II), proves that tensor products of Weyl modules have Weyl
filtrations in every type, by Lusztig's canonical bases and based modules, and compares the rank-one
case with Temperley–Lieb.

The construction is uniform in the parameter: Layers 1, 2, 4–6 and 8, the general theorem 9.1
and the Temperley–Lieb comparison 10.2 hold for every field `k` and every `q ∈ kˣ`, including
`q = ±1`, because everything is built from Lusztig's integral form `U_A` and its specializations.
At `q = 1`, `U_k` modulo the `K_μ − 1` is the hyperalgebra `Dist(G)` of the split simply connected
group `G` of type `g` (QuantumEnvelopingAlgebras 3.3, ReductiveGroups §9C), and its type-1
modules are the representations of `G` (ReductiveGroups §10A.2). So `Tilt_1(g)` is the category of
tilting modules for the algebraic group `G`, all of `Rep(G)` in characteristic zero, and its
semisimplification in characteristic `p ≥ h` is the Verlinde category of `G`. At `q = −1` the sign
comparison of QuantumEnvelopingAlgebras 5.3 identifies `Rep_(−1)(g)` with `Rep_1(g)` as a
`k`-linear category, though not as a monoidal one. In rank one, 10.2 gives
`Karoubi (Mat_ TL(k, −[2]_q)) ≌ Tilt_q(sl₂)` for every `q ∈ kˣ`; TemperleyLieb Layer 8 derives the
classical consequences at `δ = ±2` from it.

The algebra comes from QuantumEnvelopingAlgebras: the generic quantum group, its Hopf structure,
its integral form `U_A`, PBW bases, braid automorphisms and Weyl lattices. The categorical
vocabulary, pivotal and spherical structures, traces and the fusion-category hypotheses, comes from
PivotalSpherical, and the quotient machinery, tensor ideals and monoidal quotients, from
TemperleyLieb Layer 7. The crystal and global bases behind the canonical bases of Layer 5, with
Saito's PBW theorem, come from KacMoody, Part II. ReductiveGroups supplies the hyperalgebra, the
identification of its modules with representations of `G`, and the classical highest-weight
theory used at `q = ±1`. Tau Ceti's root-system library supplies the affine Weyl group and its
alcoves, and its Lie-theory library the Weyl character and dimension formulas. Specific examples
of the fusion categories are not computed here.

Layer 0 is alcove combinatorics. Layers 1 and 2 build the module category with its braiding and
twist over any field. Layer 3 treats generic `q`. Layers 4 to 6 prove that tensor products of Weyl
modules are Weyl-filtered: elementarily in type `A` (Layer 4), and in general through canonical
bases (Layer 5) and based modules (Layer 6). Layer 7 is the linkage principle, Layer 8 the tilting
modules, and Layer 9 the semisimplification, the alcove description and the Kac–Walton formula.
Layer 10 instantiates everything in rank one and compares it with Temperley–Lieb, at every `q`.

Suggested home: `TauCeti/QuantumGroups/RootOfUnity/`.

## How to read the build

Each layer has numbered subsections `k.n` in dependency order, each with its *Needs:* clause,
followed by Checks where they earn their place, and the layer's Dependencies.

The work is sequenced in three milestones.

- **Milestone A (rank one, no canonical bases):** Layers 0–4, then Layers 7–10, all for `sl₂`.
  This needs QuantumEnvelopingAlgebras Layers 0, 1, 3 and 4 in rank one only, with 5.3's sign
  comparison and ReductiveGroups §10A.2 for `q = ±1`. 10.2 at every `q` is what TemperleyLieb
  Layer 8 consumes.
- **Milestone B (type `A`, no canonical bases):** the same route in type `A`, with 4.1's
  reduction to fundamental weights.
- **Milestone C (all types):** Layers 5 and 6, then Layers 7–9 in general. Layer 5 takes the PBW lattices,
  the canonical basis and its compatibility with Weyl lattices from KacMoody, Part II, so its own
  work is the integral and modified forms of `ψ`, the relation of `Θ` with `ψ`, the comparison of
  Lusztig's form with `p`, and the transport of `𝐁` to `U⁺`. Within Layer 6 the long pole is the
  filtration theorem (6.2).

Layers 5–6 depend only on QuantumEnvelopingAlgebras Layers 1–4 and 5.3, KacMoody, Part II 0.1,
5.2, 5.4 and 6.3–6.4, and Layers 1–3 here, so they can proceed in parallel with Layers 7–9. The general theorem 9.1 depends only on PivotalSpherical and
TemperleyLieb Layer 7.

`Suggested.lean` suggests Lean forms for some targets. It gives real definitions for the data of
Layer 0 (the alcove `C_ℓ`, Sawin's bound, the walls and translations of `W_ℓ`, and `d_λ`) and for
the Kac–Walton numbers. It states the alcove and dimension facts of 0.3–0.4, the general theorem 9.1 for an abstract category with the hypotheses named
there, and the rank-one checks of 10.1. The headline of 9.3–9.5, with the twist of 2.3, appears as
the existence of a fusion category with simple classes `C_ℓ`, dimensions `d_λ(q)`, twists
`q^((λ, λ+2ρ))` and Kac–Walton fusion rules. Statements about `Rep_q(g)` and `Tilt_q(g)`
themselves wait for the integral form `U_A`.

## Conventions

- **Datum.** Cartan matrix in QuantumEnvelopingAlgebras' row convention `aᵢⱼ = ⟨αⱼ, hᵢ⟩`.
  - The symmetrizer is normalized, `dᵢ = 1` on short simple roots (QuantumEnvelopingAlgebras
    5.1's `d_norm`).
  - The lacing number is `m = max dᵢ ∈ {1, 2, 3}`.
  - `X = P` has basis the `ωᵢ`, and `Y` has basis the `hᵢ`. This is a Cartan datum in the sense
    of QuantumEnvelopingAlgebras 0.1.
- **Form.** `(−,−)` is the `W`-invariant form on `X_ℚ` with `(αᵢ, αⱼ) = dᵢaᵢⱼ`, so short roots
  have `(α, α) = 2` and long roots `2m`.
  - `β^∨ = 2β/(β, β) ∈ X_ℚ`, and `hᵢ ↦ αᵢ^∨` identifies `Y` with `Q^∨ ⊂ X_ℚ`.
  - `L` is the least positive integer with `L·(X, X) ⊆ ℤ`. It is `n+1` for `A_n`; `2` or `1` for
    `B_n` with `n` odd or even; `1` for `C_n`; `2` or `4` for `D_n` with `n` even or odd; `3` for
    `E₆`; `2` for `E₇`; `1` for `E₈`, `F₄`, `G₂`.
  - `ρ = Σ ωᵢ`, and `θ` is the highest root (`RootPairing.Base.highestRoot`).
  - The highest short root `θ_s` is the root whose coroot is the highest root of the flipped
    pairing.
  - `h − 1 = ⟨ρ, θ_s^∨⟩` and `h^∨ − 1 = ⟨ρ, θ^∨⟩` (`RootPairing.Base.dualCoxeterNumber`; the
    Coxeter number `h` is ReflectionInvariantTheory 4.4's).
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
    0.1–0.3 for the case `m ∤ ℓ` apply for every `p`: `W_ℓ` is Jantzen's `W_p = W ⋉ pQ` acting by
    the dot action, `C_ℓ = {λ : ⟨λ+ρ, θ_s^∨⟩ < p}` is the lowest `p`-alcove, and `0 ∈ C_ℓ` exactly
    when `p ≥ h` (Jantzen 1987, Part II, 5.5 and 6.1–6.2).
  - In rank one `ℓ = TauCeti.quantumOrder (q + q⁻¹)` in every case, the least `n ≥ 1` with
    `[n]_q = 0` (`TauCeti.quantumOrder_add_inv_eq_orderOf_sq` for `q² ≠ 1`,
    `TauCeti.qInt_two_left` and `TauCeti.qInt_neg_two_left` for `q = ±1`).
  - The alcove, dimensions and fusion rules depend only on `q²` (and, when `q² = 1`, on
    `char k`). The braiding and twist also depend on `q` and `s`.
  - Integer level `k` means `m ∣ ℓ` and `ord(q) = 2ℓ`, with `ℓ = m(k + h^∨)`. For example,
    `C(F₄, 4)` and `C(so(13), 2)` both have `ℓ = 26`.
- **Sawin's bound.** For `q² ≠ 1`: `ℓ ≥ mh^∨` when `m ∣ ℓ`, and `ℓ > h` when `m ∤ ℓ` (Sawin,
  Theorem 2); for `q² = 1`: `p ≥ h`. Since
  `m ∣ h` in every type with `m > 1`, this is exactly the condition `0 ∈ C_ℓ` of 0.3, which is how
  it is used below.
- **Root for the braiding.** `s ∈ kˣ` with `s^L = q`. Write `q^((x, y)) := s^(L(x, y))` for
  `x, y ∈ X`.
- **Hopf structure.** QuantumEnvelopingAlgebras 1.2: `Δ(Eᵢ) = Eᵢ ⊗ 1 + Kᵢ ⊗ Eᵢ`,
  `Δ(Fᵢ) = Fᵢ ⊗ Kᵢ⁻¹ + 1 ⊗ Fᵢ`, `S(Eᵢ) = −Kᵢ⁻¹Eᵢ`. The dual is `M*_μ = (M_(−μ))*`, with
  `(uφ)(m) = φ(S(u)m)`.
- **Pivotal element.** `g = K_(−2ρ)`, where `K_(2ρ) = K_y` for `y = Σ_(β>0) d_β β^∨`.
  - It is group-like, and `S²(u) = g u g⁻¹`.
  - The pivotal structure is that of QuantumGroups 8.5 for this `g`: the double-dual isomorphism
    `TauCeti.FiniteHopfModuleCat.unitEvalNatIso`, monoidal because `g` is group-like
    (`TauCeti.FiniteHopfModuleCat.unitEvalNatIso_isMonoidal`), with the rigid structure
    `TauCeti.FiniteHopfModuleCat.rigidCategory`. For `sl₂`, `g = K⁻¹`.
- **Braiding.** `c_(M,N) = τ ∘ D ∘ Θ`.
  - `Θ = Σ_(ν ∈ Q⁺) Θ_ν`, with `Θ_ν ∈ U_A^-_(−ν) ⊗ U_A^+_ν`, is applied first.
  - `D` multiplies `M_μ ⊗ N_ν` by `q^((μ, ν))`, and `τ` is the flip.
  - Normalization: `Θ₀ = 1 ⊗ 1` and `Θ_(αᵢ) = (qᵢ − qᵢ⁻¹) Fᵢ ⊗ Eᵢ`. This `Θ` is the inverse of
    Lusztig's quasi-R-matrix (5.1).
  - Checks: `c(v_λ ⊗ v_μ) = q^((λ, μ)) v_μ ⊗ v_λ`. For `sl₂`, `c` on `V(ω) ⊗ V(ω)` has eigenvalue
    `s` on the three-dimensional summand and `−s⁻³` on the one-dimensional summand.
- **Twist and signs.** The twist `θ` acts on `Δ(λ)` by `q^((λ, λ+2ρ))`. `ε(w) = det w` on the
  linear part, and the dot action is `w·λ = w(λ+ρ) − ρ`.

## Layer 0: level-`ℓ` alcove geometry

This layer is pure root-system combinatorics.

### 0.1 The level-`ℓ` pairing

On the weight space, `P_ℓ` has roots `x ↦ ⟨x, β^∨⟩/ℓ_β` and coroots `ℓ_β β`.

- It is a reduced crystallographic root pairing.
- It is isomorphic to `P.flip` scaled by `1/ℓ` when `m ∤ ℓ`, and to `P` through the form when
  `m ∣ ℓ`.
- The `hᵢ/ℓᵢ` form a base. This uses the fact that, in `Φ^∨`, short simple roots occur in long
  roots with coefficients divisible by `m`.

*Needs:* Mathlib `RootPairing`, `RootPairing.Base`.

### 0.2 The affine Weyl group

`W_ℓ := RootPairing.affineWeylGroup P_ℓ`, acting by the dot action.

- It is generated by `s_(β,n) : λ ↦ λ − (⟨λ+ρ, β^∨⟩ − nℓ_β)β`.
- It equals `W ⋉ M_ℓ`, with `M_ℓ = ℓQ` if `m ∤ ℓ` and `ℓQ^∨` if `m ∣ ℓ` (Sawin, Lemma 1).

*Needs:* 0.1; Tau Ceti `RootPairing.affineWeylGroup`.

### 0.3 The alcove

`C_ℓ := {λ ∈ X⁺ : λ + ρ ∈ fundamentalAlcove P_ℓ}`.

- Explicitly, `C_ℓ = {λ : (λ+ρ, θ) < ℓ}` if `m ∣ ℓ`, and `{λ : ⟨λ+ρ, θ_s^∨⟩ < ℓ}` if `m ∤ ℓ`.
- At integer level, `C_ℓ = {λ : ⟨λ, θ^∨⟩ ≤ k}`.
- `C_ℓ` is finite and stable under `−w₀`.
- `0 ∈ C_ℓ` if and only if `ℓ ≥ mh^∨` (when `m ∣ ℓ`) or `ℓ ≥ h` (when `m ∤ ℓ`).
- Every regular `W_ℓ`-dot orbit meets `C_ℓ` exactly once.

*Needs:* 0.2; Tau Ceti `RootPairing.fundamentalAlcove`,
`RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq`.

**Checks.**

- `sl₂`: `C_ℓ = {0, …, ℓ−2}`.
- `B₂` at `ℓ = 7`: the alcove is `2a + b ≤ 3` for `aω₁ + bω₂`, with `ω₁` long. That is 6
  weights, the same number as `sl₂` at `ℓ = 7`.
- `F₄` at `ℓ = 26`: `k = 4`.

### 0.4 The quantum Weyl dimension

In `ℤ[v, v⁻¹]`, for every `λ ∈ X`,
`Σ_μ ch_λ(μ) v^((2ρ, μ)) = Π_(β>0) [⟨λ+ρ, β^∨⟩]_(v_β) / [⟨ρ, β^∨⟩]_(v_β)`, where `v_β = v^(d_β)`
and `ch_λ` is the Weyl character (signed for non-dominant `λ`). Write `d_λ(q)` for its value at
`q`.

- Under Sawin's bound (`0 ∈ C_ℓ`): `d_(w·λ)(q) = ε(w) d_λ(q)` for `w ∈ W_ℓ`, and `d_λ(q) = 0` if
  and only if `λ + ρ` lies on a wall of `W_ℓ` (Sawin, Lemma 9, whose proof divides by the
  `q`-Weyl denominator at `q`). Both fail below the bound, even when every `ℓ_β ≥ 2`.
- At `q = ±1`, `d_λ(±1) = ±dim Δ(λ)` with sign `(±1)^((λ, 2ρ))`, and under `p ≥ h` the same two
  statements hold with `ℓ = p`: the denominators `⟨ρ, β^∨⟩ ≤ h − 1` are units in `k`, and a
  numerator `⟨λ+ρ, β^∨⟩` vanishes in `k` exactly when `λ + ρ` lies on a wall of `W_p`.

*Needs:* 0.3; Tau Ceti `TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator`,
`TauCeti.finrank_eq_prod_coweightPairing_div`, `TauCeti.quantumInteger`.

**Checks.**

- Below the bound: `sl₃` at `ℓ = 2` (`q = i`) has `ρ` on a wall, yet `d_0 = 1`, and
  `d_((4,−2))(i) = 2 ≠ d_0` although `(4,−2) = 0 + 2α₁` is a translation in `W_ℓ`.

### Dependencies

Mathlib `RootPairing`; Tau Ceti's root-system and Lie-theory library (supplier contracts);
QuantumEnvelopingAlgebras 5.1 for `d_norm`.

## Layer 1: type-1 modules and Weyl modules (any field, any `q ∈ kˣ`)

### 1.1 The category `Rep_q(g)`

Objects are finite-dimensional `U_k`-modules `M = ⊕_(μ∈X) M_μ` satisfying the weight laws of
QuantumEnvelopingAlgebras 7.1 (stated there for odd nondivisible order; imposed here at every
`ℓ`). Morphisms are graded `U_k`-linear maps. Here `U_k = k ⊗_A U_A` (QuantumEnvelopingAlgebras
3.2).

- These are equivalently the finite-dimensional unital `k U̇`-modules (QuantumEnvelopingAlgebras
  5.3).
- The forgetful functor to `TauCeti.FiniteHopfModuleCat k U_k` is faithful, strong monoidal and
  preserves duals.
- `Rep_q(g)` is abelian, Hom-finite, `MonoidalLinear k`, rigid, and pivotal for `g`.
- With `char k = 0`, every `U_k`-linear map is graded.
- At `q = 1` every `K_μ` acts as `1`, so a type-1 module is a module over
  `U_k/(K_μ − 1) ≅ k ⊗ U_ℤ ≅ Dist(G)` (QuantumEnvelopingAlgebras 3.3, ReductiveGroups §9C), for
  `G` the split simply connected group over `k` with root datum `(P, Q^∨)`, with an `X`-grading on
  which the toral binomials act by `binom(⟨μ, y⟩, m)`. ReductiveGroups §10A.2, item 4, makes
  `Rep_1(g) ≌ TauCeti.FGComoduleCat k O(G)` a `k`-linear monoidal equivalence compatible with the
  forgetful functors and duals. So at `q = 1` every target of this roadmap is a statement about
  the algebraic group `G`.

*Needs:* QuantumEnvelopingAlgebras 3.2, 3.3, 5.3, 7.1; QuantumGroups 8.5; ReductiveGroups §9C and
§10A.2; Tau Ceti `TauCeti.FiniteHopfModuleCat`.

### 1.2 Characters

`ch M ∈ AddMonoidAlgebra ℤ X` is additive, multiplicative and `W`-invariant.

- Route: Lusztig's operators `T''_(i,1)` on integrable modules (Lusztig 1993, §5.2). Their
  divided-power formula is integral, so their invertibility, proved in `U̇_A`, specializes.
- A primitive vector (one killed by every `Eᵢ^(n)`, `n ≥ 1`) of non-dominant weight is zero.

*Needs:* 1.1; QuantumEnvelopingAlgebras 2.1.

### 1.3 Weyl modules

`Δ(λ) := k ⊗_A V_A(λ)` for `λ ∈ X⁺`.

- `ch Δ(λ)` is the Weyl character (QuantumEnvelopingAlgebras 4.1 and 2.3).
- Universal property: `Hom(Δ(λ), M)` is the space of primitive vectors in `M_λ`. Route:
  Andersen–Polo–Wen 1991, §1.20 and Proposition 1.22, with `W`-invariance. At `q = 1` this is
  Jantzen 1987, Part II, Lemma 2.13 (through 1.1); its proof uses only the integral form, and the
  same argument works at every `q`.
- `End Δ(λ) = k`.

*Needs:* 1.2; QuantumEnvelopingAlgebras 4.1.

### 1.4 Dual Weyl modules and simples

`∇(λ) := Δ(−w₀λ)*`.

- `Hom(Δ(λ), ∇(μ))` is `k` if `λ = μ` and `0` otherwise.
- `L(λ)` is the image of `Δ(λ) → ∇(λ)`, and `λ ↦ L(λ)` is a bijection
  `X⁺ ≃ SimpleClasses (Rep_q(g))`.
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
  At `q = 1` these are Jantzen 1987, Part II, 4.13 (`Extⁱ(Δ(λ), ∇(μ))` is `k` for `i = 0`,
  `λ = μ` and `0` otherwise), 4.16 (the multiplicity formula and Donkin's criterion) and 4.17
  (closure under cokernels), stated there for good filtrations, the dual Weyl filtrations.

*Needs:* 1.4; Mathlib `CategoryTheory.Abelian.Ext`.

### 1.6 The sign comparison

For every `q ∈ kˣ`, QuantumEnvelopingAlgebras 5.3's isomorphism
`Ψ : k ⊗_(v↦−q) U̇_A → k ⊗_(v↦q) U̇_A` (finite type has no odd cycles) induces, by pullback, a
`k`-linear equivalence `Ψ^* : Rep_q(g) ≌ Rep_(−q)(g)`.

- `Ψ^*` is the identity on underlying `X`-graded vector spaces (`Ψ` fixes every `1_λ`), so it
  preserves characters.
- It preserves primitive vectors (`Ψ(Eᵢ^(n)1_λ) = ±Eᵢ^(n)1_λ`), hence, by the universal property of
  1.3, sends `Δ(λ)` to `Δ(λ)`; by duality and 1.4 it sends `∇(λ)` to `∇(λ)` and `L(λ)` to `L(λ)`,
  and it preserves Weyl filtrations, dual Weyl filtrations and the `T(λ)` of 8.1.
- It is not monoidal: in rank one at `q = 1` the two sides are TemperleyLieb's `δ = −2` and
  `δ = +2` categories (10.2), which differ by the sign 3-cocycle of TemperleyLieb §8.3.

Every statement of this roadmap about the abelian category `Rep_q(g)` (characters, filtrations,
linkage, multiplicities, the classification of tilting modules) therefore holds at `−q` as soon as
it holds at `q`; this is how `q = −1` is reduced to `q = 1` below.

*Needs:* 1.1, 1.3, 1.4; QuantumEnvelopingAlgebras 5.3 (the sign comparison).

### Dependencies

Layer 0 for weights; QuantumEnvelopingAlgebras 2.1, 2.3, 3.2, 3.3, 4.1, 5.3, 7.1; QuantumGroups 8.5;
ReductiveGroups §§9C, 10A.2; Tau Ceti `TauCeti.FiniteHopfModuleCat`; Mathlib
`CategoryTheory.Abelian.Ext`.

## Layer 2: quasi-R-matrix, braiding and twist (any field containing `s`, any `q`)

### 2.1 The quasi-R-matrix `Θ`

- Existence and uniqueness over `ℚ(v)` with `Θ₀ = 1 ⊗ 1`, characterized by `U`-linearity of
  `τ ∘ D ∘ Θ` on weight modules (Lusztig 1993, Theorem 4.1.2, for the inverse, see 5.1).
- Integrality: `Θ_ν ∈ U_A^- ⊗_A U_A^+`. Route: the product formula of `Θ` over a convex order of
  the positive roots, with the root vectors of QuantumEnvelopingAlgebras 2.2, whose rank-one
  factors are `Σ_n c_n F_β^(n) ⊗ E_β^(n)` with each `c_n` a unit of `A` times
  `(q_β − q_β⁻¹)^n [n]_(q_β)!`, hence in `A` (Jantzen 1996, Chapter 8). Lusztig 1993, Chapter 4
  proves existence but not integrality.
- The linearity and hexagon identities hold in `U̇_A^(⊗2)` and `U̇_A^(⊗3)`, so they specialize to
  every `k`.

*Needs:* QuantumEnvelopingAlgebras 1.2, 1.4, 3.1, 5.3.

### 2.2 The braiding

`c` is a `BraidedCategory` structure on `Rep_q(g)`. *Needs:* 2.1, 1.1; Mathlib `BraidedCategory`.

### 2.3 Ribbon structure and twist

- `Rep_q(g)` is `SphericalCategory`. Proof: both traces are `tr(K_(∓2ρ) ∘ f)`. They agree on
  identities by `W`-invariance, and on nilpotent endomorphisms because those commute with `K`.
- The twist of `TauCeti.pivotalBalancedEquiv` is ribbon and acts on `Δ(λ)` by `q^((λ, λ+2ρ))`
  (Rowell, §3, with the same balancing convention `θ_(X⊗Y) = c_(Y,X) c_(X,Y) (θ_X ⊗ θ_Y)`).
  Route: with Tau Ceti's `balancedOfBraidedPivotal`, `θ` is the action of `u⁻¹ g`, where
  `u = Σ S(R₂) R₁` is the Drinfeld element. Evaluate `u` on the lowest-weight vector, where only
  `Θ₀` contributes, so that `u` acts by `q^(−(λ,λ))` and `g` by `q^((λ,2ρ))`; equivalently,
  evaluate `S(u)` on `v_λ`.
- `quantumDim Δ(λ) = d_λ(q)`.

*Needs:* 2.2, 1.3, 0.4; QuantumGroups 8.5 (the traces); Tau Ceti `TauCeti.SphericalCategory`,
`TauCeti.pivotalBalancedEquiv`, `TauCeti.balancedOfBraidedPivotal`, `TauCeti.RibbonCategory`,
`TauCeti.quantumDim`.

**Checks.**

- For `sl₂`, `θ` acts on `Δ(ω)` by `s³`.
- At `q = ±1` every factor `(q_β − q_β⁻¹)ⁿ [n]_(q_β)!` with `n ≥ 1` vanishes, so `Θ = 1 ⊗ 1` and
  `c = τ ∘ D`. At `q = 1` and `s = 1`, `c` is the flip, the symmetric braiding of `Rep(G)` under
  1.1. For `sl₂` (`L = 2`, `(ω, ω) = 1/2`), `D` multiplies `Δ(a)_μ ⊗ Δ(b)_ν` by `s^(2(μ, ν))`,
  and `2(μ, ν) ≡ ab (mod 2)`: at `q = 1`, `s = −1` gives the Koszul sign `(−1)^(ab)`, which is
  TemperleyLieb §8.3's super braiding `β^s`. At `q = −1`, `s = ±i`, the factor `s^(2(μ, ν))`
  depends on the weights; it is not the scalar braiding `β^i` of TemperleyLieb §8.3 on the nose,
  and the two are matched only through 10.2.

### Dependencies

Layer 1; QuantumEnvelopingAlgebras 1.2, 1.4, 3.1, 5.3; QuantumGroups 8.5; Tau Ceti's pivotal,
spherical and balanced categories (supplier contracts).

## Layer 3: the semisimple case `ℓ = ∞` (`q` not a root of unity, or `q = ±1` in characteristic `0`)

Here every quantum integer `[n]_(qᵢ)` is nonzero. Simplicity and complete reducibility at generic
`q` are owned by KacMoody, Part II (its 1.2, 1.3 and, for the signed modules, 1.5); at `q = ±1` in
characteristic `0` they are the classical theorems for `G`, owned by ReductiveGroups. This layer
translates them to `Rep_q(g)` and adds the statements that need the braiding.

### 3.1 Simplicity

`Δ(λ) = L(λ) = ∇(λ)` for every `λ ∈ X⁺`.

- At `q` not a root of unity, the generic algebra over `(k, q)` maps onto `U_k`, and divided powers
  are `Fᵢⁿ/[n]ᵢ!`. So `Δ(λ)` is a finite-dimensional integrable highest-weight module of highest
  weight `λ`, hence the module `V(λ)` of KacMoody, Part II 1.2, which states that `V(λ)` is the
  unique such module and is simple.
- `∇(λ) = Δ(−w₀λ)*` is then simple too, so `L(λ) = Δ(λ) = ∇(λ)`.
- At `q = 1` in characteristic `0`: through 1.1, `Δ(λ)` and `∇(λ)` are the Weyl and induced
  modules of `G`, equal to `L(λ)` by characteristic-zero complete reducibility (ReductiveGroups
  §10B, with its Layer 6). At `q = −1` apply 1.6.

*Needs:* 1.3, 1.4, 1.6; KacMoody, Part II 1.2; QuantumEnvelopingAlgebras 3.2; ReductiveGroups
§10B.

**Checks.**

- For `q` not a root of unity the twist gives an independent argument: if `L(μ)` were a factor of
  `Δ(λ)` with `μ < λ`, then `q^((μ, μ+2ρ)) = q^((λ, λ+2ρ))` (2.3), but
  `(λ+ρ, λ+ρ) − (μ+ρ, μ+ρ) = (λ+μ+2ρ, λ−μ) > 0` and `s` is not a root of unity. At `q = ±1` the
  twist is a root of unity and this argument fails.

### 3.2 Complete reducibility

Every object of `Rep_q(g)` is a finite direct sum of `Δ(λ)`'s, and `Rep_q(g)` is
`IsFiniteSemisimpleCategory` with `SimpleClasses ≃ X⁺`: KacMoody, Part II 1.3 (and 1.5 for the
signed modules), through 3.1; at `q = ±1` in characteristic `0`, the linear reductivity of `G`
(ReductiveGroups Layer 6) through 1.1 and 1.6. In particular every object is tilting, so
`Tilt_q(g) = Rep_q(g)`. *Needs:* 3.1, 1.6; KacMoody, Part II 1.3, 1.5; ReductiveGroups Layer 6;
Tau Ceti `TauCeti.IsFiniteSemisimpleCategory`.

### 3.3 Tensor multiplicities

`Δ(λ) ⊗ Δ(μ) ≅ ⊕_ν Δ(ν)^(N_(λμ)^ν)`, with `N_(λμ)^ν` the classical multiplicities
(Racah–Speiser). *Needs:* 3.2, 1.3; Tau Ceti
`TauCeti.tensorMultiplicity_eq_sum_weylSign_mul_formalCharacter_coeff`.

### 3.4 Double-braiding scalars

For `V = Δ(μ)`, set `z_V := (𝟙 ⊗ trace_V)(β_(V,−) ∘ β_(−,V))`, an endomorphism of the identity
functor.

- It acts on `Δ_(A')(λ)` by `χ_μ(λ) := Σ_ν dim Δ(μ)_ν q^((2ν, λ+ρ))`. This is computed over
  `ℚ(s)` with `s` transcendental, using complete reducibility and the twists.
- It is defined over `A' = ℤ[s, s⁻¹]`, so the same formula holds after every specialization.

*Needs:* 3.2, 2.3.

### Dependencies

Layers 1 and 2; KacMoody, Part II 1.2, 1.3, 1.5; QuantumEnvelopingAlgebras 3.2; ReductiveGroups
Layer 6 and §10B; Tau Ceti `TauCeti.IsFiniteSemisimpleCategory`, the Racah–Speiser formula.

## Layer 4: Weyl filtrations of tensor products, elementary part (any field, any `q`)

**Target.** `Δ(λ) ⊗ Δ(μ)` has a Weyl filtration, with `(Δ(λ) ⊗ Δ(μ) : Δ(ν)) = N_(λμ)^ν`.
Equivalently, `∇ ⊗ ∇` has a dual Weyl filtration.

No elementary proof in all types is known: all known general proofs use crystal or canonical
bases (Andersen–Stroppel–Tubbenhauer, supplementary notes, Claim 3.10.1). Sawin's elementary
argument does not supply one. His Proposition 3 says that every `U_A`-lattice `W` in a sum of Weyl
modules over `ℚ(q)` specializes to a Weyl-filtered module. That is false as stated: for the
dual-Weyl lattice of `V(λ)` the specialization is `∇(λ)`, which is not Weyl-filtered for `sl₂`,
`λ = ℓ`. The proof assumes that `U_A · w` is saturated in `W`. His Corollary 3 (the target) is
true, but by the based-module results of Layer 6, not by that argument. This layer proves the
target where an elementary argument exists, and Layer 6 proves it in general.

### 4.1 Reduction to fundamental weights

In all types: if `Δ(λ) ⊗ Δ(ωᵢ)` is Weyl-filtered for all `λ ∈ X⁺` and all `i`, the target holds.

- Route: induction on the second factor `λ`, for the order `μ ≤_ℚ λ`, meaning
  `λ − μ ∈ ℚ_(≥0)Φ⁺`.
- Pick `ωᵢ ≤ λ`. Then there is `0 → Δ(λ) → Δ(λ − ωᵢ) ⊗ Δ(ωᵢ) → M → 0` with `M` Weyl-filtered by
  factors `<_ℚ λ`.
- Tensor on the left with `Δ(λ')`, and use that the kernel of a surjection of Weyl-filtered
  modules is Weyl-filtered (1.5).
- This is Andersen–Stroppel–Tubbenhauer, supplementary notes to arXiv:1503.00224, Claim 3.10.2,
  in dual form.

*Needs:* 1.5.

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

All fundamental weights are minuscule, so 4.1 and 4.2 prove the target, with no further input.
This includes `sl₂`. *Needs:* 4.1, 4.2.

### Examples

- The non-minuscule fundamental weights, where 4.2 does not apply and Layer 6 is needed, are:
  `B_n`: `i < n`; `C_n`: `i > 1`; `D_n`: `2 ≤ i ≤ n−2`; `E₆`: `i ∉ {1, 6}`; `E₇`: `i ≠ 7`;
  `E₈`, `F₄`, `G₂`: all `i`.

### Dependencies

Layer 1.

## Layer 5: canonical bases in finite type

The canonical basis, its PBW characterization and its compatibility with Weyl lattices come from
KacMoody, Part II, together with Lusztig's bar involution `ψ` and the involutions `ψ_λ`; Lusztig's
form comes from QuantumEnvelopingAlgebras 1.0. This layer adds what Layer 6 needs on top: `ψ` on
the integral and modified forms, the relation of `Θ` with `ψ`, the comparison of Lusztig's form with QuantumEnvelopingAlgebras' pairing
`p`, and the transport of `𝐁` to `U⁺`. The output is exactly the input of Lusztig's based-module
theorem, which is the route of Paradowski (1994,
Theorem 3.3) and Kaneda (1998, Corollary 1.9) to good filtrations, as cited by
Andersen–Stroppel–Tubbenhauer (supplementary notes, Claim 3.10.1). The involution on tensor
products is built from Layer 2's `Θ`.

In the sources, Saito's PBW theorem for non-simply-laced types (5.3) uses Kashiwara's crystal
lattice `L(∞)`, and Lusztig 1993 proves the compatibility of the canonical basis with Weyl
lattices (5.5) geometrically (in its Part II, the geometric realization of `f`; the alternative
cited there is Lusztig 1991, Lemma 6.4 and Theorem 11.7). KacMoody, Part II supplies both in
finite type, through Kashiwara's global bases together with the unitriangularity of the bar
involution on PBW bases (its 6.3): this layer consumes its contracts (P), (G1), (G2) and (W),
listed under Exact supplier contracts.

### 5.1 The bar involution and `Θ`

`ψ` is Lusztig's ring involution of `U` with `v ↦ v⁻¹`, `Eᵢ ↦ Eᵢ`, `Fᵢ ↦ Fᵢ`, `K_y ↦ K_(−y)`
(KacMoody, Part II 0.1), and `ψ_λ(u v_λ) = ψ(u) v_λ` its involution of `V(λ)` (KacMoody, Part II
5.2). This roadmap's own targets:

- `ψ` preserves `U_A`, `U_A^±` and `U̇_A` (with `1_λ ↦ 1_λ`), and `ψ_λ` preserves `V_A(λ)`.
- `Θ` satisfies `Θ · (ψ ⊗ ψ)(Θ) = 1` and `Θ Δ(u) = Δ̄(u) Θ`, where `Δ̄ = (ψ ⊗ ψ) ∘ Δ ∘ ψ`. So
  `Θ⁻¹ = (ψ ⊗ ψ)(Θ)` is Lusztig's quasi-R-matrix, which satisfies `Δ(u) Θ⁻¹ = Θ⁻¹ Δ̄(u)` (Lusztig
  1993, Theorem 4.1.2 and Corollary 4.1.3; his `Θ_(αᵢ) = −(vᵢ − vᵢ⁻¹) Fᵢ ⊗ Eᵢ`).

*Needs:* 2.1; KacMoody, Part II 0.1, 5.2; QuantumEnvelopingAlgebras 3.1, 4.1, 5.3.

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

*Needs:* KacMoody, Part II 5.4; QuantumEnvelopingAlgebras 1.0, 1.3, 1.4.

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
§§2–3, and Lusztig 1993, 42.1.5. *Needs:* 5.1, 5.2; KacMoody, Part II 6.3;
QuantumEnvelopingAlgebras 2.2, 3.2.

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

*Needs:* 5.3; KacMoody, Part II 6.3.

### 5.5 Compatibility with Weyl lattices

For `λ ∈ X⁺` put `𝐁(λ) := {b ∈ 𝐁 : b v_λ ≠ 0}`. Then:

- `{b v_λ : b ∈ 𝐁(λ)}` is an `A`-basis of `V_A(λ)`;
- the kernel of `U_A^- → V_A(λ)`, `x ↦ x v_λ`, is spanned by `𝐁 ∖ 𝐁(λ)`;
- each `b v_λ` is `ψ_λ`-invariant.

This is KacMoody, Part II's contract (W) (its 6.3 and 6.4), through the global basis. The
geometric proof is Lusztig 1993, Theorem 14.3.2 and Proposition 14.4.11, with Chapters 16–19
(in particular 19.3.3, 19.3.5 and 22.1.7). *Needs:* 5.4; KacMoody, Part II 6.3, 6.4;
QuantumEnvelopingAlgebras 4.1.

### Dependencies

Layer 2; KacMoody, Part II 0.1, 5.2, 5.4, 6.3, 6.4; QuantumEnvelopingAlgebras 1.0, 1.3, 1.4,
2.1–2.2, 3.1–3.2, 4.1, 5.3.

## Layer 6: based modules and Weyl filtrations of tensor products (all types)

Fix `λ, μ ∈ X⁺`, and let `M = V(λ) ⊗ V(μ)` over `ℚ(v)`, with lattice `M_A = V_A(λ) ⊗_A V_A(μ)`.

### 6.1 The tensor-product involution and basis

(Lusztig 1993, 27.3.1–27.3.2, modelled on 24.1.2 and 24.3.3, which treat `^ωΛ_(λ₁) ⊗ Λ_(λ₂)`.)

- `ψ_M := Θ⁻¹ ∘ (ψ_λ ⊗ ψ_μ)`, with `Θ⁻¹ = (ψ ⊗ ψ)(Θ)` Lusztig's quasi-R-matrix (5.1), is an
  involution of `M` with `ψ_M(u m) = ψ(u) ψ_M(m)`. It preserves `M_A`.
- For each `(b, b') ∈ 𝐁(λ) × 𝐁(μ)` there is a unique `ψ_M`-invariant
  `b ◇ b' ∈ b v_λ ⊗ b' v_μ + Σ v⁻¹ℤ[v⁻¹] · (b₁v_λ ⊗ b₁'v_μ)`.
- These elements form an `A`-basis `𝐁_M` of `M_A`.

*Needs:* 5.1, 5.5.

### 6.2 The filtration theorem

(Lusztig 1993, Chapter 27, for the based module `(M, 𝐁_M)`.)

- For every upward-closed `S ⊆ X⁺`, let `M_S` be the sum of the isotypic components of `M` of
  types in `S` (these components exist by 3.2).
- Then `M_S ∩ M_A` is spanned by `𝐁_M ∩ M_S`.
- If `S' = S ⊔ {ν}` is also upward closed, then
  `(M_(S') ∩ M_A)/(M_S ∩ M_A) ≅ V_A(ν)^(⊕ N_(λμ)^ν)` as `U_A`-modules, and the image of `𝐁_M` is a
  disjoint union of copies of `{b v_ν : b ∈ 𝐁(ν)}`.
- Lusztig's proof passes through the canonical basis of `U̇` (Lusztig 1993, Chapters 25–26) and
  its compatibility with `V(λ) ⊗ V(μ)`. These are part of this target.

*Needs:* 6.1, 3.2, 3.3; QuantumEnvelopingAlgebras 5.3.

### 6.3 Weyl filtrations for every field and every `q`

- `M_A` has a filtration by `A`-direct summands with subquotients `V_A(ν)`, so `Δ(λ) ⊗ Δ(μ)` has a
  Weyl filtration with multiplicities `N_(λμ)^ν`. This is Layer 4's target in all types
  (Paradowski 1994, Theorem 3.3; Kaneda 1998, Corollary 1.9).

*Needs:* 6.2, 1.3.

**Checks.**

- For `sl₂` with `μ = 1`, `𝐁_M` and the filtration agree with 4.2.

### Dependencies

Layers 1, 3 and 5; QuantumEnvelopingAlgebras 5.3.

## Layer 7: linkage (characteristic `0`, `ℓ` finite)

### 7.1 The linkage principle

(Sawin, Corollary 6.) If `char k = 0` and `L(μ)` is a composition factor of `Δ(λ)`, then
`μ ∈ W_ℓ · λ` and `μ ≤ λ`. `Rep_q(g)` is the direct sum of its blocks over the `W_ℓ`-dot orbits.

- Route (Sawin, Propositions 1–2, Lemma 4, Theorem 1, with `z_V` in place of the centre):
  - `χ_μ'(λ) = χ_μ'(μ)` for all `μ'`;
  - the functions `x ↦ Σ_ν dim Δ(μ')_ν q^((2ν, x))` separate orbits of
    `W ⋉ (ord(q)/2)Q^∨` on `X`;
  - the grading by `X/Q` cuts these orbits down to `W_ℓ`-orbits.

*Needs:* 3.4, 0.2, 1.4.

### 7.2 Consequences

In characteristic `0`:

- `Δ(λ) = L(λ) = ∇(λ)` for `λ ∈ C_ℓ`.
- Under Sawin's bound, every module in a block on a wall has quantum dimension `0`. Below the
  bound this fails: the trivial module of `sl₃` at `ℓ = 2` lies in a wall block (0.4, Checks).

*Needs:* 7.1, 0.4, 2.3.

### 7.3 `q = ±1` in characteristic `p`

With `ℓ = p` (Conventions), for `λ, μ ∈ X⁺`:

- Strong linkage: if `L(μ)` is a composition factor of `∇(λ)` (equivalently of `Δ(λ)`), then
  `μ ∈ W_p · λ` and `μ ≤ λ` (Jantzen 1987, Part II, 6.13, for `G`).
- Linkage: if `Ext¹(L(λ), L(μ)) ≠ 0` then `λ ∈ W_p · μ` (Jantzen 1987, Part II, 6.17), so
  `Rep_(±1)(g)` is the direct sum of its blocks over the `W_p`-dot orbits.
- `Δ(λ) = L(λ) = ∇(λ)` for `λ` in the closure `{λ : 0 ≤ ⟨λ+ρ, β^∨⟩ ≤ p for all β > 0}` of the
  lowest alcove (Jantzen 1987, Part II, 5.5–5.6).
- At `q = 1` these are statements about `G` through 1.1; at `q = −1` they follow by 1.6. Sawin's
  route through `z_V` (7.1) does not apply here; the proofs are Jantzen's, through Kempf
  vanishing and translation functors, which ReductiveGroups' induced modules support.

The mixed case (`q² ≠ 1` a root of unity, `char k = p > 0`) is not treated.

*Needs:* 1.1, 1.4, 1.6; ReductiveGroups §§10A.2, 10B; 0.2 (with `ℓ = p`).

### Dependencies

Layers 0–3; ReductiveGroups §§10A.2, 10B for 7.3.

## Layer 8: tilting modules (any field)

`M` is tilting if it has both a Weyl and a dual Weyl filtration. `Tilt_q(g)` is the full
subcategory of tilting modules.

### 8.1 Classification

(Ringel's construction by universal extensions; Andersen 1992; Sawin, Proposition 4, for
uniqueness.)

- For each `λ ∈ X⁺` there is an indecomposable `T(λ)` with unique maximal weight `λ`, of
  multiplicity one.
- Every tilting module is uniquely a finite sum of `T(λ)`'s.
- `End T(λ)` is local with residue field `k`.
- `Tilt_q(g)` is a Krull–Schmidt category in the sense of ArtinAlgebras §0.2.

*Needs:* 1.5; ArtinAlgebras §0.2.

### 8.2 Closure

- Under summands and duals (`T(λ)* ≅ T(−w₀λ)`).
- Under `⊗`, by 6.3 (in type `A` already by 4.3).
- Hence `Tilt_q(g)` is a Krull–Schmidt rigid, spherical monoidal category, braided and ribbon when
  `s ∈ k`.

- At `q = 1`, through 1.1, `Tilt_1(g)` is the category of finite-dimensional tilting modules for
  the algebraic group `G` (good and Weyl filtrations, Jantzen 1987, Part II, 4.16), and closure
  under `⊗` is the theorem of Wang and Donkin (Jantzen 1987, Part II, 4.19, which excludes
  characteristic `2` in types `E₇` and `E₈`; the based-module proof of 6.3, which is Kaneda's at
  `v = 1`, has no exception). At `q = −1` apply 1.6.

*Needs:* 8.1, 6.3, 2.3, 1.1, 1.6.

### 8.3 Characteristic `0`

For `ℓ` finite, `(T(λ) : Δ(μ)) ≠ 0` implies `μ ∈ W_ℓ · λ`, and `T(λ) = Δ(λ)` for `λ ∈ C_ℓ`. For
`ℓ = ∞`, including `q = ±1`, `T(λ) = Δ(λ) = L(λ)` and `Tilt_q(g) = Rep_q(g)` (3.2).
*Needs:* 8.1, 7.1, 3.2.

### 8.4 `q = ±1` in characteristic `p`

`(T(λ) : Δ(μ)) ≠ 0` implies `μ ∈ W_p · λ` and `μ ≤ λ`, and `T(λ) = Δ(λ) = L(λ)` for `λ` in the
closure of the lowest `p`-alcove. *Needs:* 8.1, 7.3.

### Dependencies

Layers 1, 2, 4, 6 and 7; ArtinAlgebras §0.2.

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

`C(g, q, s) := Semisimplification (Tilt_q(g))`, and `C(g, q)` without the braiding. Its simple
objects are the `T(λ)` with `quantumDim T(λ) ≠ 0`, for every `ℓ` and every `q ∈ kˣ`.

- For `ℓ = ∞` (Layer 3), including `q = ±1` in characteristic `0`, nothing is negligible except
  `0` and `C(g, q) = Rep_q(g)`.
- At `q = 1` in characteristic `p`, through 1.1, `C(g, 1)` is the semisimplification of the
  tilting modules of `G`, which for `p ≥ h` is the Verlinde category `Ver_p(G)` of Etingof–Ostrik
  (§6, opening paragraph, with `Ver_p(SL(2)) = Ver_p`); with `s = 1` its braiding is symmetric.
  At `q = −1` the underlying `k`-linear category is the same (1.6).

*Needs:* 9.1, 8.2, 1.1, 1.6.

### 9.3 The alcove description

(`char k = 0`, Sawin's bound.) `T(λ)` is non-negligible if and only if `λ ∈ C_ℓ`.

- Route: Andersen 1992; Sawin, Theorem 2. Weights on walls have dimension `0` by 7.2. Every other
  alcove meeting `X⁺` has a lower wall carrying a dominant weight `λ`, and
  `T(λ + σγ) ∣ T(λ) ⊗ T(γ)` (Sawin, Lemma 11, for `γ ∈ C_ℓ`).
- Sawin's proofs of Theorem 2 and Lemma 10 use his Corollary 3 for the closure of tilting modules
  under `⊗`. That corollary rests on his Proposition 3, which is false as stated (Layer 4), so here
  tensor closure is taken from 8.2.
- At `q = ±1` in characteristic `p ≥ h` the same holds with `ℓ = p`: `T(λ)` is non-negligible if
  and only if `λ ∈ C_p`, and the fusion rules of `C(g, ±1)` are the Kac–Walton numbers of 9.5 with
  `ℓ = p` (Georgiev–Mathieu 1994). Weights on walls have dimension `0` by 0.4 and 7.3.

*Needs:* 9.2, 7.2, 7.3, 8.3, 8.4.

### 9.4 The fusion hypotheses

(`char k = 0`, Sawin's bound.) `C(g, q)` satisfies the instance hypotheses carried by
PivotalSpherical's fusion-level statements (PivotalSpherical has no bundled fusion-category
class; `IsFiniteSemisimpleCategory` and `SimpleClasses` are its Layer 3, `fusionCoeff` its
Layer 4):

- `[Abelian]`, `[Linear k]`, `[MonoidalLinear k]`;
- `IsFiniteSemisimpleCategory`, `Simple (𝟙_)`, Hom-finiteness;
- `[RigidCategory]`, `SphericalCategory`;
- `SimpleClasses ≃ C_ℓ`, and `quantumDim T(λ) = d_λ(q) ≠ 0`.

*Needs:* 9.3; Tau Ceti `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`.

### 9.5 The Kac–Walton formula

(`char k = 0`, Sawin's bound, `k` algebraically closed.) For `λ, μ, ν ∈ C_ℓ`,
`fusionCoeff T(λ) T(μ) T(ν) = Σ_(w ∈ W_ℓ) ε(w) N_(λμ)^(w·ν)`, a finite sum. Equivalently, it is
`Σ_w ε(w) dim Δ(λ)_(w·ν − μ)`.

- Route: Sawin §5 (Proposition 5, Corollary 8, the quantum Racah formula). A negligible tilting `X`
  has `trace(z_V|X) = 0` for all `V`. Then `ν ↦ d_ν(q) χ_μ'(ν)` is `W_ℓ`-alternating, and the
  functionals `χ_μ'` (with the `X/Q` grading) separate `C_ℓ`.
- Corollary: `C(g, q)` and `C(g, q')` have the same fusion rules whenever `q² = q'²`.

*Needs:* 9.4, 3.3, 3.4; Tau Ceti `TauCeti.fusionCoeff`.

### Dependencies

Layers 2, 3, 7 and 8; TemperleyLieb Layer 7; PivotalSpherical Layers 3 and 4; ArtinAlgebras §0.2.

## Layer 10: rank one and Temperley–Lieb

### 10.1 `sl₂`

Layers 0–4 and 7–9 are instantiated in rank one; 4.2 replaces Layers 5–6. Here
`ℓ = TauCeti.quantumOrder (q + q⁻¹)` for every `q ∈ kˣ` (Conventions).

- For `ℓ` finite, the simple objects of `C(sl₂, q)` are `T(n)` for `0 ≤ n ≤ ℓ − 2`, with
  `d_n = [n+1]_q`.
- The fusion rules are the `A_(ℓ−1)` rules: `|a−b| ≤ c ≤ min(a+b, 2ℓ−4−a−b)`, with
  `c ≡ a+b (mod 2)`. In characteristic `0` this is 9.5. At `q = ±1` in characteristic `p` (so
  `ℓ = p`, `d_n = (±1)ⁿ(n+1)`) this is the Verlinde category `Ver_p`, by the rule
  `T(m) ⊗ Δ(1) = T(m−1) ⊕ T(m+1)` for `m < p − 2` and `T(p−3)` for `m = p − 2` modulo negligibles
  (Andersen 2017, §4.8, Proposition on `T(m) ⊗ V`, and its Corollary comparing with the quantum
  case).
- For `ℓ = ∞`, including `q = ±1` in characteristic `0`, `Rep_q(sl₂)` is semisimple with simple
  objects `Δ(n)`, `n ≥ 0`, and the Clebsch–Gordan rule
  `Δ(a) ⊗ Δ(b) ≅ ⊕_(c = |a−b|, |a−b|+2, …, a+b) Δ(c)` (3.3).

*Needs:* 9.5, 4.3, 3.3, 7.3.

### 10.2 Comparison with Temperley–Lieb

With `δ = −[2]_q`:

- A `k`-linear monoidal functor `TL(k, δ) → Tilt_q(sl₂)` sends the generator to `Δ(1)` (basis
  `v₀`, `v₁ = Fv₀`). It sends the cup to `1 ↦ v₀ ⊗ v₁ − q v₁ ⊗ v₀`, and the cap to the functional
  with `v₀ ⊗ v₁ ↦ −q⁻¹`, `v₁ ⊗ v₀ ↦ 1` and `0` on the other basis vectors.
- It induces a monoidal equivalence `Karoubi (Mat_ TL(k, δ)) ≌ Tilt_q(sl₂)`, for every field
  `k` and every `q ∈ kˣ`, including `q = ±1`. Route: the functor is full and faithful because
  `TL_n(q + q⁻¹) ≅ End(Δ(1)^⊗n)` for every field and every `q ∈ kˣ` (stated as well known in
  Andersen 2017, §1 and §6.1, for Lusztig's divided-power form at an arbitrary `q`, §2),
  together with the cup and cap isomorphisms
  `Hom(Δ(1)^⊗m, Δ(1)^⊗n) ≅ End(Δ(1)^⊗((m+n)/2))` on both sides (`TL(k, δ)` and
  `TL(k, −δ)` are isomorphic by `eᵢ ↦ −eᵢ`); it is essentially surjective on the Karoubi
  envelope because every `T(m)` is a summand of `Δ(1)^⊗m` (Layer 8 and 4.2).
- It sends the Kauffman braiding (TemperleyLieb 3.5) with `A = s` to `c`.
- It matches TL's planar pivotal structure with `g` twisted by `λ ↦ (−1)^⟨λ,h⟩`.
- After semisimplification it is an equivalence with TemperleyLieb Layer 7's root-of-unity
  quotient. This is the comparison with tilting modules for `U_q(sl₂)` that TemperleyLieb's Scope
  leaves to this roadmap.
- At `q = 1` (`δ = −2`), composed with 1.1, it is a `k`-linear monoidal equivalence
  `Karoubi (Mat_ TL(k, −2)) ≌ Tilt(SL₂)` onto the tilting modules of the algebraic group `SL₂`, for
  every field `k`; in characteristic `0`, `Tilt(SL₂)` is all of
  `TauCeti.FGComoduleCat k O(SL₂)` (3.2). At `q = −1` (`δ = 2`) it identifies
  `Karoubi (Mat_ TL(k, 2))` with `Tilt_(−1)(sl₂)`, which has the same underlying `k`-linear
  category (1.6). TemperleyLieb Layer 8 derives the classical consequences (the Rumer–Teller–Weyl
  basis, Clebsch–Gordan, the twisted case `δ = 2`, `GL₂` and `PGL₂`) from these two cases.

*Needs:* 10.1, 8.2, 1.1, 1.6; TemperleyLieb Layers 3 and 7; Mathlib `Karoubi`, `Mat_`.

**Checks.**

- Both maps are `U_k`-linear, the zigzags hold, and the loop is `−[2]_q`.
- At `q = 1`, with `v₀ = e₀` and `v₁ = Fv₀ = e₁` in the standard representation of `SL₂`, the cup
  is `e₀ ⊗ e₁ − e₁ ⊗ e₀` and the cap is minus the determinant form: TemperleyLieb §8.4's pair
  `(η, ω)` up to the sign `(cup, cap) ↦ (−cup, −cap)`, an automorphism of `TL(k, δ)`.
- Twist: with the untwisted pivotal structure `θ_ω = s³` (2.3). Twisting the pivotal structure
  by `λ ↦ (−1)^⟨λ,h⟩` multiplies the twist on `Δ(1)` by `−1`, giving `−s³`, which equals TL's
  twist `−A³` at `A = s`.

### Dependencies

Layers 0–4 and 7–9; TemperleyLieb Layers 3 and 7; ReductiveGroups §10A.2 through 1.1.

## Scope and ownership

- **Lie type.** `g` is simple: a finite-type Cartan datum with indecomposable Cartan matrix. Root
  datum: the simply connected one, `X = P` and `Y = Q^∨`. Other QuantumEnvelopingAlgebras data
  `(X, Y)` are excluded.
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
    and `q = ±1` in every characteristic. In characteristic `0` linkage and the alcove
    description are proved for every root of unity (Layers 7 and 9); in characteristic `p` they
    are proved at `q = ±1` (7.3, 9.3). The mixed case, `q² ≠ 1` a root of unity in
    characteristic `p`, has its own linkage theory, which is not treated; Layers 1, 2, 4–6, 8,
    9.1–9.2 and 10.2 cover it.
  - A characteristic-zero hypothesis appears only on the targets that use it, and is stated there.
  - Below Sawin's bound, Layer 9 constructs the semisimplification and characterizes its simple
    objects (9.2) but does not list them.
- **Owned here:** the category `Rep_q(g)` of type-1 modules at every `q ∈ kˣ` with its braiding and
  twist, Weyl, dual Weyl and tilting modules, the translation of generic-`q` simplicity and
  complete reducibility to `Rep_q(g)` (Layer 3), the bar involution on the integral and
  modified forms, the relation of `Θ` with `ψ`, the comparison of Lusztig's form with `p`, the
  transport of `𝐁` to `U⁺`, the tensor-product involution and the based-module filtration of
  `V(λ) ⊗ V(μ)` (Layers 5–6), linkage, the general
  semisimplification theorem, `C(g, q, s)`, the alcove description and the Kac–Walton formula, the
  sign comparison of `Rep_q(g)` with `Rep_(−q)(g)` as `k`-linear categories (1.6), and the
  comparison of `Tilt_q(sl₂)` with Temperley–Lieb for every `q ∈ kˣ`, which is the one place where
  Temperley–Lieb is compared with representations of `SL₂`.
- **Owned elsewhere:**
  - the generic algebra, `U_A`, PBW bases, braid automorphisms, Weyl lattices `V_A(λ)` and the
    root-of-unity modules `Δ_ζ(λ)`, `L_ζ(λ)` over subfields of `ℂ`: QuantumEnvelopingAlgebras;
  - simplicity and complete reducibility of quantum `O_int` for the generic algebra, including
    finite-dimensional modules in finite type and the signed modules, Kashiwara operators, crystal
    and global bases, and Saito's PBW theorem: KacMoody, Part II, whose contracts (C) and (S)
    Layer 3 consumes and (P), (G1), (G2) and (W) Layer 5 consumes;
  - pivotal, spherical and balanced categories, traces, dimensions and the fusion-category
    hypotheses: PivotalSpherical;
  - morphism ideals, monoidal ideals and monoidal quotients, and the Temperley–Lieb category:
    TemperleyLieb;
  - the complex rank-one `U_q(sl₂)`, `FiniteHopfModuleCat` and its pivotal structure for a
    group-like pivot: QuantumGroups Layer 8;
  - Krull–Schmidt categories: ArtinAlgebras;
  - the hyperalgebra `Dist(G)`, its identification with `k ⊗ U_ℤ`, the identification of
    representations of `G` with locally finite `Dist(G)`-`T`-modules and with type-1
    `U_1`-modules, and the classical highest-weight theory of `G` (induced and Weyl modules,
    linear reductivity in characteristic zero): ReductiveGroups (§§9C, 10A.2, 10B, Layer 6);
  - the comparison of the modified forms at `ζ` and `−ζ`: QuantumEnvelopingAlgebras 5.3;
  - the classical consequences of 10.2 at `q = ±1` (the Rumer–Teller–Weyl basis,
    Clebsch–Gordan, `Rep(SL₂)`, the twisted case `δ = 2`, `Rep(GL₂)`, `Rep(PGL₂)`): TemperleyLieb
    Layer 8.
- **Excluded:**
  - modular data: the `S`-matrix, transparency, the Müger and Bruguières criterion, balancing,
    the Kac–Peterson formula, the modularity criterion across all `ℓ`, intermediate-lattice
    subcategories, fields of definition, the Galois action and integral models. These are for a
    separate modular-data roadmap, which would consume `C(g, q, s)` with its braiding, twist and
    `quantumDim`, the `z_V` scalars and the Weyl-filtration multiplicities;
  - the Kazhdan–Lusztig and Finkelberg equivalences with affine Lie algebras. At integer level and
    `q = e^(πi/ℓ)`, Finkelberg's theorem identifies `C(g, q)` with the fusion category of level-`k`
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
  `Karoubi`, `Mat_`, `CategoryTheory.Abelian.Ext`, `Simple`, `Indecomposable`.

### From Tau Ceti

- Root systems (`TauCeti/LinearAlgebra/RootSystem/`): `RootPairing.affineWeylGroup`,
  `RootPairing.fundamentalAlcove`, `RootPairing.closedFundamentalAlcove`,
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

### From TauCetiRoadmap.QuantumEnvelopingAlgebras

- Layers 0, 1, 3 and 4: the datum, Gaussians, Lusztig's form on `f` (generator norms
  `(1 − vᵢ⁻²)⁻¹`), nondegenerate in each degree (1.0), the generic algebra and its Hopf structure
  (1.2), the identification of `f` with `U^-` (1.3), the pairing `p` (1.4), `U_A` with its PBW
  basis and base change (3.1–3.2), and `V_A(λ)` with its comparison at `v = 1` (4.1–4.2).
- 2.1–2.3: the braid automorphisms `Tᵢ`, the root vectors, and the character formula.
- 3.3: the isomorphism `U_1/(K_μ − 1) ≅ U_ℤ` with the full-`Y` Kostant form, compatible with the
  Hopf structures and with base change (used in 1.1 at `q = 1`).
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

In Lusztig's normalization, with Part II's `ψ`, `U⁻_A` and `v_λ`:

- (P), 6.3: for every reduced expression `𝐢` of `w₀`, the `ℤ[v⁻¹]`-span `𝓛⁻` of the barred PBW
  monomials `F̄_𝐢^(c)` is independent of `𝐢` and equals `U⁻_A ∩ ψ(L(∞))⁻`; their classes in
  `𝓛⁻/v⁻¹𝓛⁻` form a `ℤ`-basis independent of `𝐢` as a set.
- (G1), 6.3: `𝐁 = {G(b)⁻ : b ∈ B(∞)}` is `ψ`-invariant, an `A`-basis of `U⁻_A`, weight-homogeneous,
  contains every `Fᵢ^(n)`, and `𝐁 ∪ −𝐁 = {x ∈ U⁻_A : ψx = x, (x, x) ∈ 1 + v⁻¹ℤ[[v⁻¹]]}`.
- (G2), 6.3: `G(b_𝐢(c))⁻` is the unique `ψ`-invariant element of `F̄_𝐢^(c) + v⁻¹𝓛⁻`.
- (W), 6.3 and 6.4: `{bv_λ : b ∈ 𝐁, bv_λ ≠ 0}` is an `A`-basis of `V_A(λ)`, the kernel of
  `U⁻_A → V_A(λ)` is spanned by the other elements of `𝐁`, and each `bv_λ` is `ψ_λ`-invariant.

### From TauCetiRoadmap.ReductiveGroups

- §9C: the distribution algebra `Dist(G)` of the split group and `A ⊗_ℤ U_ℤ ≃ Dist_A(G_A)`.
- §10A.2 (ReductiveGroups extension, PR 3917), item 4: for split simply connected `G` over a field
  `k`, the finite-dimensional type-1 modules over `k ⊗_(A, v↦1) U_A` form a category equivalent,
  as a `k`-linear monoidal category compatible with forgetful functors and duals, to
  `TauCeti.FGComoduleCat k O(G)` (Jantzen 1987, Part II, 1.20). Used in 1.1 and, through it, at
  `q = 1` everywhere.
- §10B: induced modules `∇(λ)`, Weyl modules `Δ(λ)`, their simple heads and socles, and
  `Δ = ∇ = L` in characteristic zero; Layer 6: linear reductivity in characteristic zero. Used in
  3.1–3.2 and 7.3.

### From TauCetiRoadmap.PivotalSpherical

- Layer 3 (in the library): `IsFiniteSemisimpleCategory` and `SimpleClasses`, verified in 9.4.
- Layer 4 (in the library): `fusionCoeff`, used in 9.5.

### From TauCetiRoadmap.TemperleyLieb

- Layer 7: the Karoubi envelope and its root-of-unity quotient, the morphism and monoidal ideals
  and monoidal quotients with their braided, rigid, pivotal, spherical and ribbon descents, the
  `Karoubi` and `Mat_` lifts, and the criterion that a `K`-linear, additive, idempotent-complete
  category with a pairwise orthogonal family `Xᵢ`, `End(Xᵢ) ≃ₐ K`, decomposing every object, is
  abelian and Hom-finite.
- 3.5: the Kauffman braiding.

### From TauCetiRoadmap.QuantumGroups

- Layer 8: the complex `U_q(sl₂)` (8.1) and `FiniteHopfModuleCat` (8.5), with the pivotal
  structure of a group-like `g` implementing `S²` and its traces, `rightTrace f = tr(g f)` and
  `leftTrace f = tr(g⁻¹ f)` (8.5), used in the Conventions, 1.1 and 2.3.

### From TauCetiRoadmap.ArtinAlgebras

- §0.2: Krull–Schmidt categories, those in which every object is a finite biproduct of objects
  with local endomorphism rings, used in 8.1 and 9.1.

### From TauCetiRoadmap.ReflectionInvariantTheory

- 4.4: the Coxeter number `h`.

## References

- G. Lusztig, *Introduction to Quantum Groups*, Progress in Mathematics 110, Birkhäuser, 1993.
- G. Lusztig, *Canonical bases arising from quantized enveloping algebras*, J. Amer. Math. Soc. 3
  (1990), 447–498.
- G. Lusztig, *Quivers, perverse sheaves, and quantized enveloping algebras*, J. Amer. Math. Soc. 4
  (1991), 365–421.
- J. C. Jantzen, *Lectures on Quantum Groups*, Graduate Studies in Mathematics 6, AMS, 1996.
- H. H. Andersen, P. Polo, K. Wen, *Representations of quantum algebras*, Invent. Math. 104
  (1991), 1–59.
- H. H. Andersen, *Tensor products of quantized tilting modules*, Comm. Math. Phys. 149 (1992),
  149–159.
- H. H. Andersen, *Simple modules for Temperley–Lieb algebras and related algebras*,
  arXiv:1709.00248 (2017).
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
- H. H. Andersen, C. Stroppel, D. Tubbenhauer, *Cellular structures using `U_q`-tilting modules*,
  Pacific J. Math. 292 (2018), 21–59, arXiv:1503.00224, and its supplementary notes in the arXiv
  source.
- B. Bakalov, A. Kirillov Jr., *Lectures on Tensor Categories and Modular Functors*, University
  Lecture Series 21, AMS, 2001.
- S. F. Sawin, *Quantum groups at roots of unity and modularity*, J. Knot Theory Ramifications 15
  (2006), 1245–1277, arXiv:math/0308281. Numbering as in the arXiv source.
- J. C. Jantzen, *Representations of Algebraic Groups*, Pure and Applied Mathematics 131,
  Academic Press, 1987. Numbering as in this first edition.
- G. Georgiev, O. Mathieu, *Fusion rings for modular representations of Chevalley groups*, in
  *Mathematical aspects of conformal and topological field theories and quantum groups*, Contemp.
  Math. 175, AMS, 1994, 89–100.
- E. C. Rowell, *From quantum groups to unitary modular tensor categories*, Contemp. Math. 413,
  AMS, 2006, 215–230, arXiv:math/0503226.
- P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, Mathematical Surveys and
  Monographs 205, AMS, 2015.
- P. Etingof, V. Ostrik, *On semisimplification of tensor categories*, arXiv:1801.04409.
