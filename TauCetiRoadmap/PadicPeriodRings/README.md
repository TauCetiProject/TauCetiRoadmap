# `p`-adic period rings

**Summary.** Let `K` be a `p`-adic field in the sense of this roadmap: a field of characteristic zero, complete for a discrete valuation, with perfect residue field `k` of characteristic `p` that need not be finite; `p = 2` is allowed. The Galois group `G_K` acts continuously on the completion `C_K` of an algebraic closure of `K`, which is isometrically identified with Mathlib's `ℂ_p` whenever a valued embedding `K→ℂ_p` is specified. The roadmap studies that action and the period rings built from `C_K`, each with a canonical topology and a continuous Galois action: the de Rham rings `B_dR^+` and `B_dR`, the crystalline rings `A_cris` and `B_cris`, the maximal period rings `A_max` and `B_max`, and the semistable ring `B_st`.

The first question is how much of `C_K` the Galois group fixes. The Ax–Sen–Tate theorem says `C_K^{G_K}=K`. More generally, for a closed subgroup `H` of `G_K` with algebraic fixed field `L⊆K̄`, the elements of `C_K` fixed by `H` form the closure of `L`. The closure is needed: `ℚ_p(μ_{p^∞})`, for instance, is not complete.

The Tate–Sen theorem computes continuous cohomology in degrees zero and one, for every such `K`. Let `χ : G_K → ℤ_p^×` be the cyclotomic character, and `C_K(i)` the twist on which `g` acts by `x ↦ χ(g)^i g(x)`. For `i ≠ 0`, both the invariants and the continuous `H¹` of `C_K(i)` vanish. For `i = 0` the invariants are `K`, and `H¹` is a one-dimensional `K`-vector space spanned by the class of `log χ`, the composite of `χ` with the `p`-adic logarithm on units. Cochains are continuous for the `p`-adic topology on `C_K`; for the discrete topology the statement is false.

More generally, let `η : G_K → O_K^×` be a continuous character whose image is finite or contains an open subgroup isomorphic to `ℤ_p`. The invariants and continuous `H¹` of `C_K` twisted by `η` are one-dimensional over `K` when `η` maps inertia to a finite set, and vanish otherwise. For `p` odd, the unramified character of `G_{ℚ_p}` sending Frobenius to `1 + p` has infinite image but one-dimensional twisted invariants.

Mathlib's `B_dR^+` is shown to be a complete discrete valuation ring with residue field `C_K`, and its localisation `B_dR` a field. A compatible system `ε` of primitive `p`-power roots of unity gives a uniformizer `t = log[ε]` with `g(t) = χ(g)t`; by the Tate–Sen theorem, no nonzero element of `C_K` transforms this way. The successive quotients of the `t`-adic filtration are the twists `C_K(i)`.

The roadmap builds on Mathlib's `ℂ_p`, de Rham rings and continuous group cohomology. PerfectoidSpaces provides the tilt of `C_K`, the ring `A_inf = W(O_C^♭)` and Fontaine's map `θ`. Ramification theory over complete discretely valued fields with perfect residue field comes from RamificationOfCompleteDiscretelyValuedFields. Downstream, FiniteFlatGroupsAndIntegralPadicHodgeTheory uses the crystalline rings, the divided-power envelope and the invariant functors, and ArithmeticGaloisDuality uses the procyclic `H¹` calculation of Layer 0.

Layer 0 supplies continuous-cochain preliminaries, logarithms, inertia and the cyclotomic tower. Layer 1 develops the completed-field theory, ramification estimates and Tate cohomology for arbitrary perfect residue fields. Layer 2 records their presentation and base-change comparisons, completed unramified descent and the character criterion. Layers 3 and 4 construct the de Rham rings and the principal divided-power envelope independently of that cohomology calculation. Layer 5 constructs the crystalline, maximal and semistable rings. Layer 6 defines their invariant functors and comparison maps. Layer 7 proves fixed fields, regularity, admissibility criteria and the fundamental exact sequence.

## Conventions

Fix a prime `p`, including `p = 2`. A general `p`-adic field `K` is a characteristic-zero field complete for a discrete valuation with arbitrary perfect residue field `k` of characteristic `p`. Choose the Cohen inclusion `W(k) ⊆ O_K`, and write `K₀ = W(k)[1/p]`. The algebraic closure has the extended valuation; `C_K` is its separated completion, with its norm topology and valuation ring `O_C`. All field-period targets use this general `K` unless their statement gives an essential extra hypothesis. Finite-dimensionality of a `ℚ_p`-representation is not finiteness of `K/ℚ_p`. With a specified valued embedding `K→Mathlib.PadicComplex p`, identify `C_K` with that carrier by the comparison in §2.1; finite extensions of `ℚ_p` and `Frac W(F̄_p)` are examples. Finite `K/ℚ_p` may additionally be presented inside Mathlib's `PadicAlgCl p`. The Galois group carries the Krull topology; every action on a completed or period coefficient is jointly continuous. Continuous cohomology means continuous cochain cohomology; for profinite groups, identify it with the underlying module of Mathlib's continuousCohomology through PerfectoidTowers P9.0. Topological assertions retain the quotient topology on cohomology.

The full cyclotomic tower `K(μ_{p^∞})` retains the finite torsion in `Γ_K`. A torsion-free procyclic stage is chosen sufficiently high, at least stage 2 when `p = 2`, and may depend on a fixed twist. Trace normalization always uses the actual extension degree. Twists are `g·x = χ(g)^i g(x)`; `g(t) = χ(g)t`, `φ(t) = pt`, `grⁱ B_dR = C_K(i)`, and the covariant realization of `ℚ_p(1)` has filtration jump `−1`. The contravariant functor is the covariant functor on `V^∨`. Choose a branch of `log` for `B_st → B_dR`. Use the `p`-normalized monodromy `N_p`, with `N_p φ = p φ N_p`; a uniformizer-normalized operator for `ord_K(π)=1` is `e N_p`, `e=ord_K(p)`.

Names in this README are target names relative to TauCetiRoadmap.PadicPeriodRings. [Suggested.lean](Suggested.lean) states headline theorems supported by the pinned libraries, with real-bodied definitions where needed; this README is the definitive specification of every target. Use Mathlib's existing carriers and API, adopting its extensions as they become available and constructing the specified missing theory in Tau Ceti.

Names in code font denote the proposed API unless explicitly attributed to a specified implementation revision; they need not be declarations at the dependency pin.

## Layer 0: Continuous cohomology and elementary preliminaries

### 0.1 `H¹` of a procyclic group

**`H¹` of a procyclic group.** Let `Γ ≅ Ẑ` with topological generator `σ` (for example `Gal(k^s/k)` for a finite field `k`, with `σ` the arithmetic Frobenius), and `C` a discrete torsion `Γ`-module, a finitely generated `ℤ_p`-module with continuous action, or a finite-dimensional `ℚ_p`-space with continuous action. Prove `procyclic_H1_equiv_coinvariants`, with `procyclic_H1_equiv_coinvariants_integral` and `procyclic_H1_equiv_coinvariants_rational` for the finitely generated integral and finite-dimensional rational domains: evaluation of continuous 1-cocycles at `σ` induces an isomorphism `H¹(Γ, C) ≅ C/(σ − 1)C`, natural in `C`. Prove this as follows. A continuous cocycle is determined by its value at `σ`, because the cocycle identity determines it on the dense subgroup `σ^ℤ`; conversely every `c ∈ C` defines a cocycle on `σ^ℤ` which extends continuously to `Γ`: for discrete torsion `C` the stabiliser of `c` is open and the partial sums `1 + σ + … + σ^{n−1}` applied to `c` are periodic, and for compact or rational coefficients pass to the finite quotients `C/p^mC` (or a lattice) and to the limit (PerfectoidTowers P9.0, *Continuous cochains into an inverse limit*). Coboundaries evaluate to `(σ − 1)C`. (Rubin (1999 draft), Appendix B, Lemma 2.8 and its proof, printed p. 153 (PDF p. 163), which reduces to finite `C` by limits and cites Serre, *Local Fields*, §XIII.1, for that case.)

**Checks** (procyclic `H¹`).

- `Γ = Ẑ`, `C = ℤ/p` trivial: `H¹ = Hom(Ẑ, ℤ/p) = ℤ/p = C/(σ − 1)C`.
- `Γ = Ẑ` acting on `C = ℤ_p` with `σ` acting by `1 + p` (through the `ℤ_p`-factor of `Ẑ`): `(σ − 1)C = pℤ_p`, so `H¹ = ℤ/p`, finite although `C` is torsion free.
- `p` odd, `Γ = Ẑ`, `C = ℚ_p` with `σ` acting by `2 ∈ ℤ_p^×`: `σ − 1` is invertible, so `H¹ = 0`, while for the trivial action `H¹ = Hom_cont(Ẑ, ℚ_p) ≅ ℚ_p`, through the `ℤ_p`-factor of `Ẑ`. In the previous check the invariants vanish while `H¹ = ℤ/p`, so `H¹` is the coinvariants and not the invariants. For `p = 2` no continuous action of `Ẑ` on `ℚ₂` has `σ` acting by 2: the image of the compact group `Ẑ` in `ℚ₂^×` is compact, hence lies in `ℤ₂^×`, which does not contain 2.

*Needs:* Mathlib topology, finite modules and continuous cocycles; the pinned `TauCeti.zHat` API (provenance ProfiniteArithmetic); ProfiniteCohomology Layers 3 and 5; the pinned `TauCeti.exists_continuous_lift` (lifting continuous cochains along the surjections onto the discrete quotients `C/p^mC`); PerfectoidTowers P9.0 (inverse-limit cochains and canonical compact-coefficient comparison); EtaleCohomologyFoundations §F.4.0 (stable lattices); Tau Ceti `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`, the six-term exact sequence in `TauCeti.Algebra.Category.ModuleCat.Tower.Exact` and the Milnor sequence in `TauCeti.Algebra.Category.ModuleCat.Tower.Milnor.Basic` under its stated hypotheses (catalogued in DerivedModuleAlgebra, Exact supplier contracts); DerivedModuleAlgebra §1.1 and §§1.2–1.5 for the module derived limit/completion description under their stated hypotheses.

### 0.2 Inflation–restriction and finite descent for topological coefficients

**Low-degree continuous descent.** For a topological group `G`, closed normal subgroup `H`, and a Hausdorff topological additive `G`-module `M` with jointly continuous action, use the subspace topology on `M^H` and the quotient topology on `G/H`. With a jointly continuous descended action, prove the exact continuous-cochain sequence
`0 → H¹(G/H,M^H) → H¹(G,M) → H¹(H,M)`.
Thus `H¹(H,M)=0` identifies `H¹(G,M)` with `H¹(G/H,M^H)`, compatibly with coefficient maps and twists trivial on `H`. This is the supplied Tau Ceti inflation–restriction theorem on its stated topological domain. Verify the descended joint continuity for the closed subgroups and invariant Banach spaces of §§1.9 and 2.8; the quotient map is open and invariants have their subspace topology. When `G` is profinite, construct the identification with Mathlib's `continuousCohomology` through PerfectoidTowers P9.0; `H` and `G/H` are then profinite as well. For an arbitrary topological group, the assertion uses the explicit continuous-cochain `H¹` supplied by Tau Ceti.

Prove that a finite group acting continuously and linearly on a topological additive module over a characteristic-zero field has zero `H¹`. For a finite quotient `F` acting continuously and linearly on a Banach coefficient module over a characteristic-zero valued field, averaging by `|F|⁻¹` gives an exact invariants functor and a continuous contracting homotopy in positive cochain degrees. Use this to prove restriction `H¹(G,M) ≅ H¹(H,M)^F` for a finite-index open normal `H` and to descend the finite cyclotomic-stage calculations to `K`, retaining the action of `F` on both coefficients and classes. No discreteness assumption on `M` is used.

*Source:* Neukirch–Schmidt–Wingberg, Cohomology of Number Fields, (1.6.7), the continuous inflation–restriction sequence; Rubin, Euler Systems, Appendix B §2, Definition 2.1, printed p. 151 (PDF p. 161), cochain exactness under a continuous-section hypothesis, and Proposition 2.5(i), printed p. 152 (PDF p. 162), inflation–restriction; Brinon–Conrad §14.3, Proposition 14.3.3 and Theorem 14.3.4, pp. 253–254, finite descent in the Tate–Sen calculation. The pinned Tau Ceti theorem supplies inflation–restriction on the larger topological-group domain stated here.

*Needs:* ProfiniteCohomology Layers 3 and 5; the pinned Tau Ceti continuous cocycle, restriction and inflation API; PerfectoidTowers P9.0 (canonical compact-coefficient comparison when `G` is profinite); Mathlib quotient topology, continuous linear maps and finite-group averaging.

**Checks.**

- `H=1`: inflation is the identity on `H¹(G,M)`, and the restriction target is zero.
- `G=H`: the image of inflation is zero and restriction is the identity.
- For `M=ℚ_p` trivial and a finite group `F` of order divisible by `p`, averaging still works since `|F|` is invertible in `ℚ_p`. For `M=ℤ/p` and `F=ℤ/p` trivial, `H¹(F,M)=ℤ/p`, so the characteristic-zero hypothesis cannot be dropped.
- For `K=ℚ₃` and its full cyclotomic `Γ_K`, the order-two quotient acts on the twist; passing directly to the `ℤ₃`-subextension loses this action.

### 0.3 Ramification over complete discretely valued fields with perfect residue field

Let `K` be a field complete for a discrete valuation with perfect residue field `k`; no finiteness of `k` and no characteristic assumption is imposed. This roadmap consumes, and does not construct, the perfect-residue Herbrand contract of RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.3 and 4a.1–4a.3, stated on the pinned lower filtration `TauCeti.IsLocalRing.ramificationGroup` of the Galois group acting on the integer ring. The part of that contract used here is the following. For a finite Galois extension `L/K` with group `G`: the lower numbering `G_u`, `u ≥ −1` real, and the lower index `i_G(g) = ord_L(g(α) − α)` for a generator `α` of `O_L` over `O_K`, with `G_0` the inertia subgroup, `G_u` trivial for `u` large, the different formula `ord_L(𝔇_{L/K}) = Σ_{g≠1} i_G(g)`, and the subgroup rule `H_u = G_u ∩ H` (§3a.1); the Herbrand function `φ_{L/K}(u) = ∫_0^u dt/[G_0 : G_t]`, its inverse `ψ_{L/K}`, the upper numbering `G^v = G_{ψ(v)}`, Herbrand's theorem `(G/H)^v = G^vH/H` for normal `H`, tower transitivity `φ_{L/K} = φ_{M/K} ∘ φ_{L/M}`, and `G^v = (G_0)^v` for `v ≥ 0` (§3a.2); Hasse–Arf, that every upper jump of an abelian `G` is an integer (§3a.3). For a Galois extension `M/K`, possibly infinite: the absolute upper filtration `Gal(M/K)^v`, the inverse limit of the finite upper filtrations, a decreasing family of closed normal subgroups with `Gal(M/K)^0` the inertia group, trivial intersection over all `v`, and surjective projection onto the upper group of every finite Galois subextension (§4a.1); and the transition functions `ψ_{L/K}` of finite separable `L/K` with `G_K^u ∩ G_L = G_L^{ψ_{L/K}(u)}` (§4a.2). With `K^un ⊆ K̄` the maximal unramified extension and `K̂^un` its completion, whose residue field is the algebraic closure of `k`: the equivalence `L ↦ L ⊗_{K^un} K̂^un` from finite separable extensions of `K^un` to those of `K̂^un`, with `L ⊗_{K^un} K̂^un ≅ L̂`; the identification of the inertia group `I_K = G_{K^un}` with `G_{K̂^un}` as profinite groups; and, for finite Galois `L/K` with inertia group `G_0`, the preservation under this base change of `ord_K(p)`, of the normalized different and of the lower and nonnegative upper filtrations of `G_0` (§4a.3). When `K` is a nonarchimedean local field, the contract agrees with the pinned `TauCeti.LocalFieldsRamification.herbrand`, `TauCeti.LocalFieldsRamification.inverseHerbrand` and `TauCeti.LocalFieldsRamification.upperRamificationGroup` (§3a.2), on which the reciprocity consumed in §1.3 is stated.

*Source of the consumed statements:* Serre, Local Fields, Chapter III, §6 and Chapter IV, §§1–3, whose standing hypothesis is a separable residue extension; Brinon–Conrad, Definition 1.3.1, p. 7, Exercise 1.4.4(2)–(3), p. 10, and §13.1, pp. 200–201.

**Checks** (of the consumed contract, recomputed where it is used).

- `K=Frac W(𝔽_p(s)^perf)`, `p` odd, `L=K(√p)`: the residue field is infinite, `G_0=G` of order 2, `G_1=1`, `i_G(σ)=ord_L(2√p)=1`, so `ord_L(𝔇_{L/K})=1`; `φ_{L/K}(u)=u/2` for `u≥0` and the unique upper break is 0.
- For `M=ℚ_p(μ_{p^∞})` and every prime `p`, `Gal(M/ℚ_p)≅ℤ_p^×` through `χ`, and `Gal(M/ℚ_p)^v` corresponds to `1+p^{⌈v⌉}ℤ_p` for `v>0`, with `Gal(M/ℚ_p)^0=ℤ_p^×`; the intersection over all `v` is trivial. At `p=2` the image in `Gal(ℚ₂(ζ₈)/ℚ₂)=(ℤ/8)^×` is everything for `v≤1`, `{1,5}` for `1<v≤2` and trivial for `v>2`.
- For finite unramified `L/K` the base change to `K̂^un` splits completely and inertia is trivial; for `L=K(√p)` the inertia filtration `G_0=G`, `G_1=1` is unchanged by the base change, and `ord(p)` is preserved.

### 0.4 The logarithm on p-adic units

**The logarithm on `p`-adic units — `padicUnitLog`.** For `x∈ℤ_p^×` put `m=2(p−1)` and define
`padicUnitLog(x) = m⁻¹·Σ_{n≥1} (−1)^{n−1}(x^m−1)^n/n`,
that is, `m⁻¹·log(x^m)` for the power series of `log(1+y)`. Since `x^{p−1}≡1 mod p`, and `x²≡1 mod 8` when `p=2`, the element `x^m−1` has positive valuation (at least 3 when `p=2`), so the series converges for every prime; one exponent serves all primes. Prove that `padicUnitLog` is a continuous homomorphism `ℤ_p^×→ℚ_p`, from the multiplicative to the additive group, that it vanishes exactly on the roots of unity in `ℤ_p`, that it agrees with the series `log(x)` whenever `x≡1 mod p`, and that it takes values in `ℤ_p` with image `pℤ_p` for odd `p` and `4ℤ₂` for `p=2`. Composed with `χ` it is the homomorphism `log χ : G_K→ℚ_p` of `tateSen_H1`.

*Source:* Brinon–Conrad, §9.2, p. 139 (the logarithm on units that kills Teichmüller lifts and is the series on principal units) and §1.3, p. 8 (the images `pℤ_p` and `4ℤ₂`).

**Checks.**

- `padicUnitLog(1)=0`, and `padicUnitLog(−1)=0` for every `p`, including `p=2`, since `(−1)^m=1`.
- For `p=3`, `x=4`: `padicUnitLog(4)=log(4)=3−9/2+9−⋯` has valuation 1 and `padicUnitLog(4)/3≡7 mod 9`. Omitting the factor `m⁻¹` gives `log(4⁴)/3≡1 mod 9`.
- For odd `p` the power `x^m` is needed: at `p=3`, `x=−1`, the plain series in `x−1=−2`, a unit, diverges, whereas `padicUnitLog(−1)=0`.

*Needs:* Mathlib p-adic logarithm, nonarchimedean series and the unit group of ℤ_p.

### 0.5 Inertia as the kernel of the residue action

**Inertia as residue-trivial automorphisms — `residueInertia`.** For a normed algebraic extension `L/K` of a complete nonarchimedean field `K`, define `residueInertia` as the set of `g∈Aut_K(L)` with `‖g(x)−x‖<1` for every `x` with `‖x‖≤1`. Prove that it is a normal subgroup, closed for the Krull topology when `L/K` is Galois, that it equals the kernel of the action on the residue field of the valuation ring of `L`, and that for an algebraic closure it is the inertia group `I_K=Gal(K̄/K^un)`; it is the pinned `TauCeti.IsLocalRing.ramificationGroup` in degree 0 for the action on the valuation ring.

*Source:* Serre, Local Fields, Chapter I, §7 (inertia group as the kernel of the residue action).

**Checks.**

- The identity lies in `residueInertia`.
- For `K=ℚ₃`, an automorphism of `K̄` fixing `ℚ₃^un` and sending `√3` to `−√3` lies in `residueInertia`, and moves `√3` by `‖2√3‖=3^{−1/2}<1`: tame inertia is included.
- A lift of Frobenius sending a primitive 8th root of unity `ζ` to `ζ³` is excluded, since `ζ³−ζ=ζ(ζ²−1)` is a unit.

*Needs:* §0.3; Mathlib valuation rings, residue fields and the Krull topology.

### 0.6 The full cyclotomic tower

**The full cyclotomic extension — `cyclotomicTower`.** For a field `K`, an extension `L` and a prime `p`, `cyclotomicTower p K L` is the subfield of `L` generated over `K` by all `x` with `x^{p^n}=1` for some `n≥0`. Prove that it is the increasing union of the subfields `K(μ_{p^n})`, that it is Galois over `K` when `L` is algebraically closed of characteristic different from `p`, and that the cyclotomic character embeds its Galois group in `ℤ_p^×`, with image open for every `K` of the Conventions; its fixing subgroup in `G_K` is the kernel of `χ`.

*Source:* Serre, Local Fields, Chapter IV, §4 (cyclotomic extensions of `ℚ_p`); Brinon–Conrad, §1.3, p. 8. For general `K`, every finite extension still has discrete value group and therefore contains p-power roots of unity only of bounded order; the cyclotomic tower cannot be finite. Its cyclotomic image is a closed infinite subgroup of `ℤ_p^×`, hence open. This uses discreteness, not a finite residue field.

**Checks.**

- At `n=0` the only root is `1`, which contributes nothing.
- For `K=ℚ₂`, `μ₂={±1}⊆ℚ₂`, so the first level is `ℚ₂` itself.
- For `K=ℚ₂`, adjoining `μ₄` gives the quadratic extension `ℚ₂(i)`, since `−1` is not a square in `ℚ₂`; the tower has infinite degree over `ℚ₂`.

*Needs:* Mathlib roots of unity and cyclotomicCharacter; LocalGaloisGroups Layer 5.

## Layer 1: The completed field, ramification estimates and Tate cohomology

Throughout, `K` has the generality of the Conventions. Put `C_K=completion(K̄)` and `G_K=Gal(K̄/K)` with its Krull topology. The cyclotomic character is `χ:G_K→ℤ_p^×`; for `i∈ℤ`, the twist `C_K(i)` has action `g·x=χ(g)^i g(x)`. Mathlib's fixed `PadicComplex p` is a presentation of `C_K` when a valued embedding is supplied, not a restriction on these targets. The finite-intermediate-field signatures in Suggested.lean illustrate specializations only.

### 1.1 The Galois action on `ℂ_p`

**The Galois action on the completed algebraic closure.** Construct `PadicFieldCompletion`, the valued completion `C_K` of a normed algebraic closure `K̄`, with its valuation ring. Every `K`-automorphism of `K̄` preserves its unique extended valuation. Extend it by `UniformSpace.Completion.map`, as in `completedGaloisAction`; prove uniqueness, isometry, identity, composition and joint continuity `G_K×C_K→C_K` for the Krull and norm topologies. Joint continuity uses the isometry and the open stabilizers of algebraic elements. Use the spectral norm and its uniqueness for finite extensions, then their algebraic union. No finite-residue-field or local-compactness assumption is used. Under the comparison of §2.1, this gives the existing `completedGaloisAction_continuous` specialization on Mathlib's `PadicComplex`.

(Brinon–Conrad, *CMI summer school notes on `p`-adic Hodge theory*, §2.1, p. 12; Fontaine–Ouyang, *Theory of `p`-adic Galois representations*, §4.1.2, p. 91, paragraph before Question 4.8.)

**Checks.**

- `σ = id` extends to the identity, and every `σ` fixes the image of `ℚ_p` in `ℂ_p`. Continuity of each single extension `x ↦ σ(x)` does not give joint continuity: that uses the isometry together with the openness of the stabilizer of each algebraic element.
- For `p` odd and `σ ∈ G_{ℚ_p}` with `σ(√p) = −√p`, its extension to `ℂ_p` is not the identity, although it is continuous and isometric.
- `ℂ_p` has field automorphisms that are not continuous (as an abstract field it is isomorphic to `ℂ`); the action is by the isometric extensions of Galois automorphisms only, and an arbitrary field automorphism of `ℂ_p` is not an element of `G_K`.

*Needs:* Mathlib PadicAlgCl, PadicComplex, spectralNorm, UniformSpace.Completion.map and Krull topology; LocalGaloisGroups Layer 5 (cyclotomic character).

### 1.2 Ax–Sen–Tate fixed points

**Ax–Sen–Tate.** For every `K` of the Conventions prove `C_K^{G_K}=K`. For every closed subgroup `H⊆G_K`, prove `C_K^H=closure(K̄^H)` inside `C_K`. Approximate an invariant by algebraic elements and apply the Ax–Sen valuation estimate over complete discretely valued fields with perfect residue field; the loss is bounded in terms of p. Taking limits gives the completed algebraic fixed field. The names `padicComplex_fixed_eq` and `padicComplex_fixed_closure_eq` in Suggested.lean are the finite-intermediate-field and closed-subgroup presentations over `ℚ_p`; the general theorem is primary and does not assume that `K` embeds in `ℂ_p`.

(Fontaine–Ouyang, §4.1.2, Proposition 4.3 (Ax–Sen lemma), p. 89, and Proposition 4.9, p. 91; Brinon–Conrad, Proposition 2.1.2, p. 12; Ax, *Zeros of polynomials over local fields — the Galois action*, J. Algebra 15 (1970).)

**Checks.**

- `H = 1`: the fixed points are all of `ℂ_p`.
- `H = G_{ℚ_p}`: the fixed points are `ℚ_p`; `ℂ_p` has no transcendental Galois invariants.
- `H = Gal(PadicAlgCl p/ℚ_p(μ_{p^∞}))`: the fixed points are the completion of `ℚ_p(μ_{p^∞})`, which strictly contains `ℚ_p(μ_{p^∞})`: an infinite-dimensional normed `ℚ_p`-space of countable dimension is not complete (Baire), so the closure cannot be dropped.

*Needs:* §1.1; Mathlib algebraic closures, nonarchimedean completions and closed subgroups. The Ax–Sen valuation estimate is a proof target here for every K of the Conventions; the local-field valuation API supplies its finite-residue specialization only.

### 1.3 Reciprocity and upper-break spacing

**Unit-filtration reciprocity, consumed.** Let `F` be a nonarchimedean local field, `U_F^0=O_F^×` and `U_F^n=1+𝔪_F^n` for `n≥1`. ClassFieldTheory Layer 7's unit-filtration reciprocity (`normResidue_map_unitFiltration`) supplies, for every finite abelian extension `L/F` inside the fixed separable closure and every integer `n≥0`, in either characteristic, that the pinned finite Artin map `TauCeti.ClassFieldTheory.localArtinMap` sends `U_F^n` onto the upper ramification group `Gal(L/F)^n` of `TauCeti.LocalFieldsRamification.upperRamificationGroup`, and the absolute form: the compact image of `U_F^n` under `TauCeti.ClassFieldTheory.artinMap` is the image in `G_F^ab` of the absolute upper group `G_F^n` of §0.3, with `TauCeti.ClassFieldTheory.artinMap_restrict` recovering the finite-level equality. Since the upper jumps are integers (Hasse–Arf, RamificationOfCompleteDiscretelyValuedFields §3a.3), the image of `Gal(L/F)^v` for every real `v≥0` is the image of `U_F^{⌈v⌉}`; this consequence is drawn here, where the Sen tower estimates use it.

**Checks** (of the consumed reciprocity, in the depth convention used below).

- For `ℚ₃(ζ₃)/ℚ₃`, totally and tamely ramified of degree 2: `U^0=ℤ₃^×` maps onto the order-two inertia group, since `Art(−1)` acts on `μ₃` by `ζ↦ζ^{−1}`, and `U^1=1+3ℤ₃` maps to 1. The depth-zero equality is not supplied by continuity of the Artin map.
- For unramified `L/F`, `Gal(L/F)^0=1` and every `U_F^n`, `n≥0`, maps to 1, while a uniformizer maps to the arithmetic Frobenius; the restriction `n≥0` is essential.
- For `ℚ₃(ζ₉)/ℚ₃`, `Gal≅(ℤ/9)^×` and `U^n` maps onto `ker((ℤ/9)^×→(ℤ/3^n)^×)` for `n=0,1,2`. The lower numbering has `G_2` of order 3, whereas `U^2` maps to 1: the comparison holds for the upper numbering only.

*Needs:* §0.3; ClassFieldTheory Layer 7 (unit-filtration reciprocity); RamificationOfCompleteDiscretelyValuedFields §3a.3 (Hasse–Arf).

**General perfect-residue input.** For the main targets of this roadmap use the following geometric reciprocity construction at general `K`. The preceding Artin-map assertions are the local-field specialization: an Artin map on `F^×` is not asserted for arbitrary infinite residue fields.

**Eventual upper-break spacing — senUpperBreaks.** For a totally ramified `ℤ_p`-extension `K_∞/K` of a general `p`-adic field, use the finite and absolute upper filtrations and Herbrand functions of RamificationOfCompleteDiscretelyValuedFields §§3a.2 and 4a.1 (recorded in §0.3), identify `Γ` with `ℤ_p` and put `y_m=max{y≥0 : Γ^y⊄p^{m+1}Γ}`, using upper numbering. Use the completed maximal unramified comparison of RamificationOfCompleteDiscretelyValuedFields §4a.3 to pass to `F=completion of K^un`, preserving the inertia filtration and these breaks. For `F` with algebraically closed residue field, take its proalgebraic unit group `U_F`, with the principal-unit subgroups `U_F^n`, norm-kernel components and the isomorphisms `H^ab≅π₀(ker N_{E/F})` for finite Galois `E/F`, from RamificationOfCompleteDiscretelyValuedFields §3a.3; construct here its fundamental group `π₁(U_F)` as the limit over finite isogenies of connected proalgebraic covers, and the surjective geometric reciprocity map `π₁(U_F)→Gal(F^ab/F)` assembled from those isomorphisms. Prove that for every real `v≥0` the image of `π₁(U_F^{⌈v⌉})` is the upper ramification group at `v`, and identify the conductor with the least integer depth annihilated by the finite abelian quotient, equal to its last upper break plus 1 for a nontrivial quotient; that the upper jumps of abelian extensions are integers is the consumed Hasse–Arf of RamificationOfCompleteDiscretelyValuedFields §3a.3, applied to `F` and carried back to `K` by the inertia comparison. Prove senUpperBreaks: the breaks `y_m` are integers, `y_m→∞`, and there is `m₀` such that `y_{m+1}=y_m+ord_K(p)` for every `m≥m₀`; apply geometric reciprocity to `Γ` with the deep-unit exponential and multiplication-by-`p` maps to obtain the eventual spacing.

*Source:* Brinon–Conrad, §13.1, Lemma 13.1.6 and proof, p. 201, and Exercise 1.4.4 (unramified completion); Serre, Sur les corps locaux à corps résiduel algébriquement clos, §§1–2 (proalgebraic units and geometric reciprocity), §3.1 (ramification and Herbrand theory), §3.2, Theorem 1, p. 129 (ramification compatibility), and §3.6, Proposition 9, p. 137, and §3.7, Theorem 2, p. 138 (integral conductors).

**Checks.**

- `K=Frac W(𝔽_p(s)^perf)` is allowed; passing to the completed maximal unramified extension preserves `ord_K(p)` and the totally ramified tower's upper breaks. For `L=K(√p)`, `p` odd, the abelian quadratic extension has its single upper jump at the integer 0, as the consumed Hasse–Arf gives on this infinite-residue base.
- For the cyclotomic `ℤ₂`-tower over `ℚ₂(ζ₄)`, eventual spacing is `ord_K(2)=2`. Neither `p=2` nor a ramified finite base changes the increment to 1.
- An unramified `ℤ_p`-extension has `Γ^y = 1` for all `y ≥ 0`, so the set defining `y_m` is empty and no break exists. Total ramification is essential.
- For `F=Frac W(F̄_p)`, a positive unit graded quotient is the perfected additive group. Its Artin–Schreier isogeny `x↦xᵖ−x` is surjective on `F̄_p`-points and has kernel `ℤ/p`; this isogeny supplies a nontrivial quotient of its fundamental group despite surjectivity on points. Geometric reciprocity uses `π₁(U_F)` and its unit filtration, rather than an Artin map on `Fˣ` (Serre, §§1.6 and 2.1–2.3).

*Needs:* §0.3; RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.3 and 4a.1–4a.3; Mathlib Witt vectors, inverse limits and p-adic exponential.


### 1.4 Trace ideals and Sen tower estimates

**Trace ideals and Sen tower estimates.** For finite extensions `L/F` of fields satisfying the Conventions, prove periodTraceIdeal: with integer-normalized `ord_L`, ramification index `e(L/F)`, different exponent `d(L/F)` and every `r ∈ ℤ`,
`Tr_{L/F}(𝔪_L^r)=𝔪_F^{⌊(r+d(L/F))/e(L/F)⌋}`.
Fractional ideals are allowed. For the common valuation `v(p)=1` this gives
`v(Tr(x)) ≥ v(x)+v(𝔇_{L/F})−(e(L/F)−1)/ord_L(p)`;
the rounding term is retained.

Prove senTowerEstimates for every infinitely ramified Galois extension `L_∞/F` whose group contains an open `ℤ_p`-subgroup. After a finite base stage `F′`, index its totally ramified `ℤ_p`-tower by `L_0=F′` and `[L_n:F′]=pⁿ`. There are `c` and a bounded sequence `a_n` with `v(𝔇_{L_n/F′})=n+c+p⁻ⁿa_n`. Deduce `v(Tr_{L_{n+1}/L_n}(x)) ≥ v(x)+1−Cp⁻ⁿ` with `C` independent of `n`. For every `δ>0`, sufficiently deep degree-normalized traces satisfy `v(R_n(x)) ≥ v(x)−δ` uniformly over all finite stages. For a fixed finite Galois extension `E/F′`, prove `v(𝔇_{EL_n/L_n})=O(p⁻ⁿ)`, giving the almost trace estimate in the splitting tower. Apply the perfect-residue different and ramification contracts of RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.3 and 4a.1–4a.3. The geometric reciprocity and `senUpperBreaks` of §1.3 give eventual upper-break spacing without local compactness. On a local field the classical unit-filtration reciprocity proof is an alternative calculation of the same spacing. Sections 2.2–2.4 record compatibility under base change, not extensions of a more restricted theorem.

*Source:* Serre, Local Fields, III §3, Proposition 7 (trace ideals); Brinon–Conrad §13.1, Lemmas 13.1.6 and 13.1.8, Proposition 13.1.9 and Lemma 13.1.10, pp. 201–205; §14.1, Lemma 14.1.4, p. 238. The trace-dual formula gives the rounded exponent, and the different estimates make its rounding error tend to zero in the tower.

**Checks.**

- For unramified `L/F`, `e=1` and `d=0`, so `Tr(𝔪_L^r)=𝔪_F^r`. Normalization in the unramified `ℤ_p`-tower is unbounded and does not satisfy the Sen estimate.
- For `L=ℚ₂(√2)`, `F=ℚ₂`, `e=2` and `d=3`: `Tr(O_L)=2ℤ₂` and `Tr(𝔪_L)=4ℤ₂`. Dropping the floor gives an incorrect exponent.
- For `L_∞=ℚ_p(μ_{p^∞})`, pass beyond its finite torsion, including stage 2 at `p=2`. The estimates apply at every higher finite stage and normalize the trace of 1 to 1 using the actual degree.

*Needs:* §§0.3, 1.3; RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.3 and 4a.1–4a.3; Mathlib field traces and fractional ideals.

### 1.5 Algebraic descent and exact trace preimages

**Algebraic descent of the trace ideal — tate_algebraicTraceDescent.** Let `K` satisfy the Conventions, `F=K(μ_{p^∞})` and `M/F` finite inside the chosen algebraic closure. Construct finite-stage descent of its normal closure `N/F`: after a finite cyclotomic base stage `L_0`, there is a finite Galois `E/L_0`, linearly disjoint from `F` over `L_0`, with `N=EF`. For the subsequent totally ramified stages `L_n`, indexed by `[L_n:L_0]=pⁿ`, put `E_n=EL_n`. Prove `[E_n:L_n]=[N:F]`, `N=F⊗_{L_n}E_n` and compatibility of field trace with this scalar extension.

For every `a∈𝔪_F`, prove that some stage containing a has an integral `x∈E_n` with `Tr_{E_n/L_n}(x)=a`. Indeed, if `e_n` and `d_n` are the relative ramification index and different exponent, periodTraceIdeal gives `Tr(O_{E_n})=𝔪_{L_n}^{q_n}`, `q_n=⌊d_n/e_n⌋`. Its least valuation `q_n/ord_{L_n}(p)` is at most `v(𝔇_{E_n/L_n})`, which tends to zero by senTowerEstimates. Choose `n` with this bound less than `v(a)`. Scalar-extension compatibility gives the exact trace a in `N/F`; `Tr_{N/M}(x)` is integral and has trace a in `M/F`. This includes non-Galois `M`. Thus the uncompleted trace ideal contains `𝔪_F`. Also prove the uniform consequence: for every `δ>0` and every finite `M/F` there is `α∈M` with `Tr(α)=1` and `v(α)>−δ`, with `v(p)=1`. Choose `r∈F` with `0<v(r)<δ`, take an integral preimage of `r` and divide by `r`.

*Source:* Brinon–Conrad, §13.1, Lemma 13.1.10 and the proof of Theorem 13.1.2, pp. 204–206; Exercise 13.7.2 (finite-stage descent); §14.1, Lemma 14.1.3, p. 237 (arbitrarily small loss for a trace-one element). This is the algebraic trace-ideal argument before completion.

**Checks.**

- For `M=F`, the trace preimage of `a∈𝔪_F` is a itself, and `α=1` satisfies every `δ>0` bound.
- For `a≠0` of arbitrarily small positive valuation, the stage depends on a; the floor in `q_n` gives exact ideal membership, rather than membership only in the closure of the trace image. For non-Galois `M`, the relative trace from `N` supplies an integral preimage in `M`.
- With `F` the unramified `ℤ_p`-extension of `ℚ_p` and `M=F(p^{1/p²})`, `Tr(O_M)=p²O_F`. Hence no `α` of trace 1 can have `v(α)>−δ` for `δ<1`: `pα` would be integral and have trace `p`. The ramified tower and its vanishing relative different are essential.

*Needs:* §1.4; Mathlib finite Galois extensions, scalar extension and field traces.

### 1.6 Normalized cyclotomic traces and almost trace surjectivity

**Tate's normalized traces.** Let `K` satisfy the Conventions, `K_∞ = K(μ_{p^∞})` the full cyclotomic extension, `K_n = K(μ_{p^n})`, and `Γ_K = Gal(K_∞/K)`, identified by `χ` with an open subgroup of `ℤ_p^×`. Retain its finite torsion subgroup. For `n` sufficiently large (`n ≥ 2` at `p = 2`), `Γ_n = Gal(K_∞/K_n)` is torsion-free and procyclic; let `γ_n` generate it. Prove tate_normalizedTrace: the maps `R_n = [K_m : K_n]^{−1} Tr_{K_m/K_n}` on `K_m` (independent of `m ≥ n`) define a `K_n`-linear, `Γ_K`-equivariant retraction `R_n : K_∞ → K_n` that is bounded uniformly in `n` for `n` large and extends to `K̂_∞`; `X_n = ker R_n` is closed, `K̂_∞ = K_n ⊕ X_n`, and `γ_n − 1` is invertible on `X_n` with an inverse bounded independently of `n`. Prove this as follows. The general periodTraceIdeal and senTowerEstimates targets give `v(Tr_{K_{n+1}/K_n}(x)) ≥ v(x) + 1 − c p^{−n}`, which bounds `R_n`; the invertibility of `γ_n − 1` on `X_n` is the estimate `v((γ_n − 1)x) ≤ v(x) + c′` on `ker R_n`, proved on `X_n∩K_m` for every `m≥n` by induction on `m`, with a constant independent of `m` and of sufficiently large `n` (Brinon–Conrad Proposition 14.1.7, pp. 240–241). Finite-dimensional injectivity gives bijectivity at each stage. The union `X_n∩K_∞` is dense in `X_n`, so the uniformly bounded inverse extends to the completion. Also prove `tate_almostEtale`, stated in Suggested.lean using `cyclotomicTower` for the full cyclotomic extension and on this same general base: for every finite extension `M/K_∞`, the trace `Tr_{M/K_∞}(𝒪_M)` contains the maximal ideal of `𝒪_{K_∞}`. Apply tate_algebraicTraceDescent to obtain each trace preimage in the uncompleted field.

(Fontaine–Ouyang, §1.4, Theorem 1.92 (Sen's filtration theorem), Corollary 1.96 (the trace statement), Corollary 1.99, Definition 1.100 and Proposition 1.104, pp. 35–39; Brinon–Conrad, Theorem 13.1.2, p. 199, with Faltings's argument in Exercise 13.7.4, and Lemmas 14.1.3–14.1.4, pp. 237–238, with Proposition 14.1.7, pp. 240–241; Tate, *`p`-divisible groups*, Proceedings of a Conference on Local Fields (1967), §3.1.)

**Checks.**

- `R_n` restricted to `K_n` is the identity, and an element of `K_{n+1}` of trace zero to `K_n` lies in `X_n`.
- For the unramified `ℤ_p`-extension of `K` the normalized traces are not uniformly bounded: `Tr_{K_m/K_n}` maps `𝒪_{K_m}` onto `𝒪_{K_n}`, so `R_n` has norm `p^{m−n}` on `K_m`. Deep ramification is essential.
- For `K = ℚ_p`, the unramified `ℤ_p`-extension `K′_∞` in place of `K_∞` and `M = K′_∞(p^{1/p²})`, the Eisenstein polynomial `X^{p²} − p` gives a different of valuation `3p² − 1` in `M`, so `Tr_{M/K′_∞}(𝒪_M) = p²𝒪_{K′_∞}`, which does not contain `p`: the trace statement fails without deep ramification.
- A single `K_{n+1}` is closed in `K̂_∞` and cannot provide the density step. The union of `X_n∩K_m` over all `m≥n` is dense in `X_n`: apply `1−R_n` to algebraic approximations.

*Needs:* §§0.6, 1.1–1.2, 1.4–1.5; Mathlib nonarchimedean completion.

### 1.7 Finite-cochain approximation and trace homotopies

**Finite cochain approximation and controlled trace homotopy — tate_finiteCochainControl.** Put `F=K(μ_{p^∞})` for `K` of the Conventions and `H=Gal(K̄/F)`. Use `v(p)=1`, `v(0)=+∞` and `v_∞(f)=inf_{g∈H}v(f(g))` for a continuous cochain, with the analogous definition on `H²`. Write `db(g)=g(b)−b` and `df(g,h)=g(f(h))−f(gh)+f(g)`. For every continuous 1-cochain `f:H→C_K` and every real A, construct an open normal `U⊂H` and a cochain a:`H/U→K̄^U` with `v_∞(f−a)≥A`. Uniform continuity on compact `H` gives a finite coset partition; approximate its finitely many values algebraically, then refine `U` to fix all of them. In particular `da` is a cochain of the same finite quotient and `v_∞(df−da)≥A`. Approximants are cochains; their cocycle defect is retained.

For `Q=H/U` and any `δ>0`, use tate_algebraicTraceDescent to choose `α∈K̄^U` with `Σ_{τ∈Q}τ(α)=1` and `v(α)>−δ`. Define `b=−Σ_{τ∈Q}τ(α)a(τ)`. Prove `v(b)≥v_∞(a)−δ` and
`db(g)−a(g)=−Σ_{τ∈Q}gτ(α) da(g,τ)`,
so `v_∞(db−a)≥v_∞(da)−δ`, uniformly in `U` and `Q`. This finite sum and its defect identity hold for any finite group acting by field automorphisms, with `Σ_τ τ(α)=1`. With an isometric action on a nonarchimedean normed field and the same trace-one hypothesis, prove `‖b‖≤‖α‖B` and `‖db(g)−a(g)‖≤‖α‖D` when `‖a(g)‖≤B` and `‖da(g,h)‖≤D` for all `g,h`, with `B,D≥0`. These finite-group statements apply on `K̄^U` with its inherited norm.

*Source:* Brinon–Conrad, §14.1, Lemma 14.1.3, p. 237, and §14.3, Lemma 14.3.1(1)–(2) and its proof, pp. 251–252, specialized to degree one. Algebraic approximation and the finite trace sum give the stated bounds.

**Checks.**

- For `a=0` the finite trace homotopy gives `b=0` and zero defect. For an actual finite-quotient cocycle `da=0`, the same identity gives `db=a` exactly.
- For `a(g)=g(x)−x` in `K̄^U`, `b=x−Σ_τ τ(αx)`; the second term is `Q`-invariant, so `db=a` with the stated sign.
- Algebraic approximations to a continuous cocycle can have `da≠0`. The estimate bounds this defect and its correction with the same `δ` for every quotient, even when `|Q|` is divisible by `p`; dividing by `|Q|` would instead give an unbounded loss.

*Needs:* §§0.2, 1.1, 1.5; Mathlib compact uniform continuity and nonarchimedean norm estimates.

### 1.8 Convergent correction of continuous cocycles

**Complete limits of controlled primitives — tate_cocycleLimit.** For the same `F,H` and norm topology, prove that for every continuous cocycle `f:H→C_K` and every `δ>0` there is `b∈C_K` with `f(g)=g(b)−b` for all `g` and `v(b)≥v_∞(f)−δ`. For `f=0` take `b=0`. Otherwise fix `0<c<δ`. The finite-cochain target applied to a residual cocycle `r` supplies an approximation a with `v_∞(r−a)≥v_∞(r)+1+c` and a trace homotopy increment `u` with `v(u)≥v_∞(r)−c`. Since `dr=0`, the defect estimate gives `v_∞(r−du)≥v_∞(r)+1`.

Construct residuals `r_j=f−d(Σ_{k<j}u_k)` with `v_∞(r_j)≥v_∞(f)+j` and `v(u_j)≥v_∞(f)+j−c`; if a residual is zero, all further increments may be zero. Prove that their partial primitive sums are Cauchy, their limit `b` exists in `C_K`, and `d` is continuous for the uniform cochain norm because the action is isometric. Thus `r_j→0` uniformly implies `db=f`, with the claimed bound. This proves `H¹_cont(H,C_K)=0` and the same assertion for `C_K(i)`, since `χ|_H=1`. Restriction sends a primitive to a primitive of the restricted cocycle, and twists trivial on `H` use the same primitive. A primitive is unique modulo `C_K^H=F̂`.

*Source:* Brinon–Conrad, §14.3, Lemma 14.3.1 and Proposition 14.3.2, pp. 251–252, and Proposition 14.3.3, p. 253. Successive residuals with shrinking correction terms supply the completeness argument.

**Checks.**

- The zero cocycle has `b=0`. Two primitives for the same cocycle differ by an element of `F̂`, in agreement with Ax–Sen–Tate.
- With `c=1/2` and `v_∞(f)=0`, the increment bound `v(u_j)≥j−1/2` makes `Σ_j u_j` converge, and `v_∞(r_j)≥j` forces equality `db=f`. A bound on the primitives of independent approximants alone gives no Cauchy conclusion; adding alternating constants from `F` to those primitives preserves their coboundaries and can destroy convergence.
- The bound is uniform in the finite quotient used at each step, including `p=2`. On the whole `G_K` with the untwisted coefficient `C_K`, `log χ` is not a coboundary; the kernel-of-the-full-cyclotomic-character hypothesis is essential.

*Needs:* §§0.2, 1.1–1.2, 1.7; Mathlib completeness and nonarchimedean series.

### 1.9 Tate cohomology and the cyclotomic Banach calculation

**Tate's calculation of `H⁰` and `H¹(G_K, C_K(i))`.** For `K` of the Conventions and `i ∈ ℤ`, with continuous cohomology for the Krull topology on `G_K` and the norm topology on `C_K` (Mathlib `continuousCohomology`), prove `tateSen_H0` and `tateSen_H1`: `H⁰(G_K, C_K(i)) = K` for `i = 0` and 0 for `i ≠ 0`; `H¹(G_K, C_K(i))` is a one-dimensional `K`-space spanned by the class of `log χ` for `i = 0`, and 0 for `i ≠ 0`. Prove this as follows. For `H_K = Gal(K̄/K_∞)`, `χ` is trivial on `H_K`, so tate_cocycleLimit gives `H¹(H_K, C_K(i)) = 0`. Its controlled primitives use the algebraic trace-one bound of tate_algebraicTraceDescent and tate_finiteCochainControl. Degree-one inflation–restriction for continuous cocycles (proved directly for topological coefficients) and Ax–Sen–Tate identify `H¹(G_K, C_K(i))` with `H¹(Γ_K, K̂_∞(i))` and `H⁰` with `K̂_∞(i)^{Γ_K}`. On `K̂_∞ = K_m ⊕ X_m` the operator `χ(γ_m)^iγ_m − 1` is invertible on `X_m` by tate_normalizedTrace and acts on `K_m` by `χ(γ_m)^i − 1`, which is invertible for `i ≠ 0` and zero for `i = 0`. Hence `H⁰(Γ_m, K̂_∞(i))` and `H¹(Γ_m, K̂_∞(i)) = K̂_∞(i)/(χ(γ_m)^iγ_m − 1)` are `K_m` for `i = 0` and 0 otherwise; descend from `K_m` to `K` with the vanishing of finite-group cohomology of `ℚ`-vector spaces, keeping the finite-character action, and identify the `i = 0` class with `K·log χ`. Here the Banach-coefficient calculation is the intermediate theorem tate_cyclotomicBanachH1: for fixed `i` and `m` sufficiently large, evaluation at `γ_m` identifies `H¹(Γ_m, K̂_∞(i))` with the displayed quotient. Prove it directly on continuous cocycles: if `A = χ(γ_m)^iγ_m − 1` is invertible on a summand, subtract the coboundary with value `A⁻¹c(γ_m)`; density of `γ_m^ℤ` then kills the cocycle. The normalized-trace estimates also give invertibility of `A` on `X_m` for fixed `i` and `m` large (Brinon–Conrad Lemma 14.1.9). On `K_m` the action is scalar, invertible for `i ≠ 0`; for `i = 0` continuous additive homomorphisms `Γ_m → K_m` are determined by their value at `γ_m`. Descend by `Γ_K/Γ_m`, including its torsion action. This calculation uses the norm topology and is a separate input from the finite-type procyclic theorem of §0.1.

(Fontaine–Ouyang, §4.3.5, Corollary 4.45 and Proposition 4.46 with its proof, pp. 105–106; Brinon–Conrad, Theorem 2.2.7, p. 15, and Proposition 14.3.3 with Theorem 14.3.4, pp. 253–254; Tate (1967), §3.3, Theorem 2.)

**Checks.**

- `K = ℚ₃`, `i = 1`: on the `ℤ₃`-subextension `H_K` still acts through the order-two part of `χ`, so `ℂ₃(1)^{H_K}` cannot be identified with that completed field with a descended `χ`. For `K_∞ = ℚ₃(μ_{3^∞})`, `χ|_{H_K} = 1`, and the remaining finite `Γ_K`-character is retained.
- `i = 0`, degree zero: `H⁰(G_K, C_K) = K`, which is Ax–Sen–Tate.
- `i = 1`, degree zero: no nonzero `x ∈ C_K` satisfies `g(x) = χ(g)^{−1}x` for all `g`; in particular the period `t` of `B_dR` (with `g(t) = χ(g)t`) does not lie in `C_K`.
- `i = 0`, degree one: `log χ` is a nonzero class, so the `C_K`-semilinear extension of `C_K` by `C_K` it defines does not split, while every `C_K`-semilinear extension of `C_K` by `C_K(1)` splits since `H¹(G_K, C_K(1)) = 0`. The calculation uses continuous cochains for the norm topology; with the discrete topology on `C_K` the cohomology groups are different (the `C_K`-valued homomorphisms of `G_K` would have to be locally constant).

*Needs:* §§0.1–0.2, 0.4, 0.6, 1.1–1.2, 1.6, 1.8; PerfectoidTowers P9.0 (canonical continuous-cochain comparison).

## Layer 2: Presentation comparisons, descent and character twists

### 2.1 The general completed field and Ax–Sen–Tate

Use `PadicFieldCompletion` and the general action and fixed-point theorems of §§1.1–1.2. Prove functoriality under valued embeddings with compatible algebraic closures, including identity and composition.

**Comparison with Mathlib's `ℂ_p`.** Given a valued embedding `ι:K→Mathlib.PadicComplex p`, let `L` be the relative algebraic closure of `ι(K)` inside `ℂ_p`. It is an algebraic closure of `K`. It contains the image of `ℚ̄_p`, since `K` contains the completed prime field `ℚ_p`; that image is dense in `ℂ_p`. Extend a chosen compatible algebraic-closure embedding `K̄→L` uniquely to an isometric `K`-algebra isomorphism `C_K≃ℂ_p`. Transport the `G_K` action along it and compare it with the continuous extension of the action on `L`. The comparison depends on the specified embedding data, not on a finiteness assumption. Give the corresponding valuation-ring comparison and transport all period constructions, structure maps and topologies through it.

**Checks.**

- Finite `K/ℚ_p` with its usual embedding is a specialization.
- `K=Frac W(F̄_p)=completion(ℚ_p^nr)` with its natural embedding in `ℂ_p` is included, although `[K:ℚ_p]` is infinite. Its relative algebraic closure in `ℂ_p` is dense.
- `K=Frac W(𝔽_p(s)^perf)` is a general base, but has no valued embedding in `ℂ_p`: its residue field is transcendental over `𝔽_p`, whereas the residue field of `ℂ_p` is `F̄_p`. Its native `C_K` carrier is used throughout the same theory.

*Source:* uniqueness of algebraic closures, uniqueness of extended valuations over complete nonarchimedean fields and the universal property of completion; the density argument above proves the comparison.

*Needs:* §§1.1–1.2; Mathlib algebraic closures, relative algebraic closures, valued embeddings and uniform completions.

### 2.2 Trace ideals over a general base

Use periodTraceIdeal of §1.4 at the general base. Prove compatibility with valued isomorphisms and completed maximal unramified base change, retaining integer-normalized valuations, fractional ideals and the floor in the trace-ideal formula. For a finite separable L/F, decompose `L⊗_F F̂^un` into field factors L′. Prove for each factor that `e(L′/F̂^un)=e(L/F)` and `d(L′/F̂^un)=d(L/F)` with integer-normalized different exponent d, and identify the trace-ideal formula in that factor. Valued field isomorphisms transport the integer rings, powers of the maximal ideal, different and trace to these same formulas. Consume the different formula and valuation normalization of RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2.

*Needs:* §1.4; RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2; Mathlib field traces, fractional ideals and complete discrete valuations.

### 2.3 Geometric reciprocity and eventual upper-break spacing

Use the general geometric reciprocity construction and `senUpperBreaks` of §1.3. Prove its compatibility with completed maximal unramified base change and finite extensions of the base, retaining the actual unit depths and `ord_K(p)`. In particular, for a totally ramified `ℤ_p`-extension K∞/K, prove that completed maximal unramified base change identifies its Galois group and upper ramification filtration, so each upper break `y_m` is unchanged. Under a finite ramified base change use the supplied Herbrand transition function rather than asserting unchanged breaks; the eventual increment is the new integer-normalized `ord(p)`. For finite residue fields compare the resulting upper-break spacing with classical unit-filtration reciprocity. This is a comparison of the same ramification filtration, not a second construction of `senUpperBreaks` or a second finite-base version.

*Needs:* §§0.3, 1.3; RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.3 and 4a.1–4a.3.

### 2.4 General-base tower estimates

**Tower estimates and character twists.** Use the general periodTraceIdeal and senTowerEstimates of §1.4 for every `K` of the Conventions. Consume the different formula and ramification filtrations of RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 on this domain, using senUpperBreaks for eventual jump spacing; on the finite-local-field specialization this spacing agrees with the one §1.3 draws from the consumed unit-filtration reciprocity. The trace-ideal formula uses integer-normalized valuations and its floor; the Sen formula uses `v(p)=1` and a totally ramified `ℤ_p`-tower indexed after a finite base stage. Include every infinitely ramified splitting tower of a character `η` with finite or virtually `ℤ_p` image, and the compatible estimates after finite base extensions. These give the normalized-trace splittings, the almost trace assertion for finite `M/K_∞`, and the uniform inverse to `γ_n−1` by induction over all finite stages as in §1.6. Also prove that `γ−λ` has a bounded inverse on `K̂_∞` whenever `γ` generates the totally ramified `ℤ_p`-group and `λ∈1+𝔪_K` is not a `p`-power root of unity; the geometric-series argument first treats `λ` close to 1 and then passes to a power of `γ`. This supplies the twisted-generator calculation for the infinite-inertia branch of `tateSen_character`.

*Source:* Brinon–Conrad, Definition 1.3.1, p. 7; §13.1, Lemmas 13.1.6 and 13.1.8, Proposition 13.1.9 and Lemma 13.1.10, pp. 201–205; §14.1, Lemma 14.1.4, p. 238, Proposition 14.1.7, pp. 240–241, and Lemma 14.1.9, pp. 242–243. The trace-dual proof of the trace-ideal formula applies to these complete DVRs.

**Checks.**

- `K=Frac W(𝔽_p(s)^perf)` satisfies these hypotheses; its cyclotomic tower uses the same trace-ideal formula and Sen bounds, without local compactness or a finite residue field.
- Over this `K`, an unramified `ℤ_p`-tower still has surjective integral trace and unbounded normalized traces; it does not satisfy the infinite-ramification hypothesis.
- `λ=1` makes `γ−λ` vanish on `K⊂K̂_∞`. If a primitive `pⁿ`-th root `ζ_{pⁿ}` lies in `K`, with `n≥1`, the degree-`pⁿ` stage has `K_n ≅ K[Γ/pⁿΓ]` by the normal basis theorem. Thus `γ−ζ_{pⁿ}` has a nonzero kernel in `K_n`. In particular this holds for `ζ_p ∈ K` on `K_1`, including `λ=−1` at `p=2`; the exclusion of every `p`-power root of unity in `K` is necessary.

*Needs:* §§2.2–2.3; §1.4 (general trace and different estimates); RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 and 4a.3.

### 2.5 Completed unramified descent

**Completed unramified descent — completedUnramifiedDescent.** Use the maximal unramified extension `K^un` inside `K̄` and its valuation completion `K̂^un` of RamificationOfCompleteDiscretelyValuedFields §4a.3 (recorded in §0.3), with valuation ring `R′=completion of O_{K^un}`, residue field `k^s` and canonical continuous `G_k`-action. Write `R=O_K`. For every finitely generated `R′`-module `M` with a continuous semilinear `G_k`-action for its natural valuation topology, prove that `M^{G_k}` is finitely generated over `R` and the natural map `R′⊗_R M^{G_k}→M` is an isomorphism. It preserves rank and invariant factors, and taking invariants is exact on these modules. Prove descent modulo each uniformizer power by finite Galois descent and induction on torsion length, then pass to the complete modules and use faithful flatness. Apply the rank-one case to `R′(η)` for unramified `η`, invert `p`, and use finite Galois descent when `η` becomes unramified over a finite extension.

*Source:* Brinon–Conrad, Lemma 3.2.6 and proof, pp. 36–37; Theorem 14.3.4, pp. 253–254, for its character application.

**Checks.**

- For `M=R′^r` with its coefficient action, `M^{G_k}=R^r` and the descent map is the standard scalar-extension isomorphism, including `r=0`.
- For a uniformizer `π` of `R` and `M=R′/πⁿR′`, invariants are `R/πⁿR`; descending the exact sequence for successive uniformizer powers preserves its torsion invariant factors.
- For `K=ℚ_p`, `p` odd, and unramified `η` with `η(Frob)=1+p`, the invariant line in `R′(η)` has a unit generator. Its scalar extension is `R′(η)`, although `η` has infinite image; finite Galois descent alone cannot provide this completed invariant line.

*Needs:* §§0.2, 2.1; RamificationOfCompleteDiscretelyValuedFields §§4a.1, 4a.3; Tau Ceti `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler` and the six-term exact sequence in `TauCeti.Algebra.Category.ModuleCat.Tower.Exact` (catalogued in DerivedModuleAlgebra, Exact supplier contracts); Mathlib faithful flatness and finite modules.

### 2.6 General-base trace homotopies and convergent primitives

Apply tate_algebraicTraceDescent, tate_finiteCochainControl and tate_cocycleLimit from §§1.5, 1.7–1.8 to the infinitely ramified splitting towers of the stated characters: the general-base tower estimates give exact finite-stage trace preimages and the same arbitrary valuation-loss bound; the action is isometric and the completion is complete.

*Needs:* §§1.5, 1.7–1.8, 2.1–2.4; Mathlib continuous cochains and nonarchimedean completeness.

### 2.7 General-base normalized traces and Banach cohomology

Apply the general normalized-trace bounds and twist-dependent Banach calculation of §§1.6–1.9 to the character towers of §2.4; these are ingredients of the theorem, not finite-type procyclic substitutions.

*Needs:* §§1.6, 1.9, 2.1, 2.4, 2.6; Mathlib continuous cocycles and bounded linear maps.

### 2.8 Tate–Sen cohomology and the character criterion

Prove tateSen for complete discretely valued fields with arbitrary perfect residue field
and for the character criterion below. The cyclotomic assertions are `tateSen_H0` and
`tateSen_H1` in Suggested.lean, using a normed algebraic closure and its native uniform
completion. Use the general completion, fixed-point, trace and cohomology targets of §§1.1–1.9; the new assertion here is the character criterion and its compatibility with the comparisons and descent of §§2.1–2.7. Let `K` be a field of characteristic `0`, complete for a discrete valuation, with
perfect residue field `k` of characteristic `p`; let `K̄` be an algebraic closure, `C` the
completion of `K̄` with its continuous action of `G_K = Gal(K̄/K)`, `χ : G_K → ℤ_p^×` the cyclotomic
character and `C(i)` the space `C` with `g` acting as `χ(g)^i · g`. Then:

1. `H⁰(G_K, C) = K` and `H⁰(G_K, C(i)) = 0` for `i ≠ 0`;
2. `H¹_cont(G_K, C(i)) = 0` for `i ≠ 0`, and `H¹_cont(G_K, C)` is a one-dimensional `K`-vector
   space, spanned by the class of the homomorphism `log χ : G_K → ℤ_p ⊂ C`;
3. more generally, for a continuous character `η : G_K → 𝒪_K^×` whose image is finite or contains an
   open subgroup isomorphic to `ℤ_p`, `H⁰` and `H¹_cont` of `C(η)` vanish when `η(I_K)` is infinite
   and are one-dimensional over `K` when `η(I_K)` is finite.

The construction order is §§2.1–2.7, followed by this theorem and its character criterion.

Cohomology is continuous cochain cohomology for the `p`-adic topology of `C` (Mathlib
`continuousCohomology`, applied to `C(i)` as a topological `G_K`-module); with discrete coefficients
the statement is false, since `C` is not a discrete module. Whenever a valued embedding `K→ℂ_p` is specified, §2.1 identifies `C` with Mathlib's
`PadicComplex p` and transports the `G_K`-action; no finite-extension hypothesis is needed.

*Proof sketch.* Put `K_∞ = K(μ_{p^∞})`, `H = Gal(K̄/K_∞)` and `Γ = Gal(K_∞/K)`, an open subgroup of
`ℤ_p^×` through `χ`. First, `C^H` is the completion `K̂_∞` (the Ax–Sen–Tate theorem: an element of
`C` almost fixed by `H` is close to `K_∞`), and `H¹_cont(H, C) = 0`, by the general-base forms of tate_algebraicTraceDescent,
tate_finiteCochainControl and tate_cocycleLimit. Put `K_n = K(μ_{p^n})`. For `x ∈ K_n`, `n ≥ m`, define
`R_m(x) = [K_n : K_m]⁻¹ Tr_{K_n/K_m}(x)`; transitivity makes this independent of `n`.
These normalised traces extend continuously to `K̂_∞` and split it as `K_m ⊕ X_m` with `X_m = ker R_m`, stable under `Γ`; for sufficiently large `m`, `Γ_m = Gal(K_∞/K_m)` is torsion-free procyclic and,
for a topological generator `γ`, the map `γ − 1`
is bijective on `X_m` with continuous inverse. Hence the cohomology of `Γ` with coefficients in
`K̂_∞(i)` is that of `K_m(i)`, where `γ` acts through `χ(γ)^i·γ`; this is computed directly:
invariants and coinvariants on the finite-stage coefficient space, followed by descent to `K`.
The factor `p^{m−n}` equals `[K_n : K_m]⁻¹` only after a stage where every transition has degree `p`;
the invertibility estimates use sufficiently large `m` (and, for twists, sufficiently large `m`
for the fixed twist). Inflation–restriction from `H`
to `G_K` gives parts 1 and 2. For the general character criterion, finite inertia
image becomes unramified after a finite extension `L/K`; completedUnramifiedDescent
applied to `O_{L̂^un}(η)` gives an invariant unit. Multiplication by that unit gives a
noncanonical continuous `C`-linear `G_L`-equivariant isomorphism `C ≃ C(η)`. Invert `p` in
the descent theorem and use finite Galois descent to obtain the one-dimensional groups.
For infinite inertia image, apply the Tate–Sen axioms to the splitting tower of `η`
and its twisted generator, as in Brinon–Conrad §14.3; the cyclotomic calculation
alone is used only for `χ^i`. (Tate 1967, §3.3, Theorems 1 and 2, pp. 176–177: parts 1 and 2 for
this `K`; Brinon–Conrad 2009, Theorem 2.2.7, p. 15: all three parts, proved in §14 through the
Tate–Sen axioms, Theorem 14.3.4; Stix 2012, Theorem 88: parts 1 and 2, as used for Tate's Hodge–Tate
decomposition.)

The API:

- `tateSen_H0`: `(C(i))^{G_K} = K` for `i = 0` and `0` otherwise.
- `tateSen_H1`: `H¹_cont(G_K, C(i)) = 0` for `i ≠ 0`, and `H¹_cont(G_K, C) = K · [log χ]`.
- `tateSen_character`: the statement for `C(η)`, split by whether `η(I_K)` is finite. Suggested.lean uses `residueInertia`, the algebraic automorphisms acting trivially on the residue field, to state this criterion on the same normed algebraic closure and completion.
- normalisedTrace: the continuous `K_m`-linear projection `R_m : K̂_∞ → K_m`, `Γ`-equivariant,
  equal to the identity on `K_m`.

**Checks.**

- `C(1)^{G_K} = 0`; forgetting the twist (letting `g` act on `C` as `g`
  alone) gives invariants `K ≠ 0`.
- `C^{G_K} = K`: in particular `C^{G_K}` contains no transcendental element, and
  is not `K̂_∞` or `C`.
- For `K = ℚ_p`, `p` odd, and the unramified character `η` with
  `η(Frob) = 1 + p` (image `1 + pℤ_p ≅ ℤ_p`, infinite, with `η(I_K) = 1`), `C(η)^{G_K}` is
  one-dimensional over `K`; the criterion is finiteness of `η(I_K)`, not of `η(G_K)`.
- The class of `log χ` in `H¹_cont(G_K, C)` is nonzero, so a statement
  "`H¹_cont(G_K, C(i)) = 0` for every `i`" fails at `i = 0`.
- For `K = ℚ₃(ζ₉)`, `K₁ = K₂ = K`: at `n ≥ 2` the degree is `[K_n : K₁] = 3^{n−2}`.
  Degree-normalized trace sends 1 to 1; the expression `3^{1−n}Tr` sends it to `1/3`.

*Needs:* §§0.1–0.2, 0.4–0.6, 1.9, 2.1–2.7; PerfectoidTowers P9.0; PerfectoidSpaces §§P1.10–P1.11, P1.31, P3.7, P3.12.

## Layer 3: De Rham period rings

### 3.1 The canonical de Rham completion and its Galois action

The ring, residue, complete-DVR and fraction-field assertions apply to every complete algebraically closed nonarchimedean field C of characteristic zero and residue characteristic p, with its valuation ring O_C. The Galois-action assertions specialize this construction to C=C_K; the ring construction itself does not require the Tate–Sen cohomology calculation.

Use the completed algebraic closure `C_K` and its continuous isometric action from §2.1. Whenever a valued embedding `K→ℂ_p` is specified, use §2.1's identification with Mathlib's PadicComplex through the chosen compatible algebraic-closure embedding. Import the perfectoid structure and tilt of `C_K`, `A_inf=W(O_C^♭)` and Fontaine's `θ` from PerfectoidSpaces §§P1.6, P1.10–P1.11, P1.16–P1.18. Use Mathlib's actual `BDeRhamPlus O_C p` and `BDeRham O_C p`: identify them with the completion of `A_inf[1/p]` at `ker θ` and its localization. Prove the hypotheses that p is a nonunit of O_C and that O_C is complete for the ideal (p), from its valuation and completeness. Extend the Galois action by functoriality through tilting, Witt vectors, completion and localization; retain identity, composition and the unique continuous extension maps.

Give the canonical residue projection `θ_dR:B_dR^+→C_K`, identify its kernel with the extended primitive theta ideal, and prove that `B_dR^+` is a complete discrete valuation ring with residue field `C_K` and that `B_dR` is its fraction field. These are `bDeRhamPlus_isDiscreteValuationRing` and `bDeRham_isField` on Mathlib's carriers. Identify the theta map with Mathlib's `fontaineThetaInvertP` and identify completions by their universal properties.

Construct the compatible constant embedding K→B_dR^+ lifting K→C_K, using the chosen Cohen inclusion on K₀ and Henselian lifting on the finite totally ramified extension K/K₀; prove its uniqueness with these residue and coefficient data, and its compatibility with Galois action and localization. Extend these constants to the unique `K₀`-algebra lift `K̄→B_dR^+` of the fixed inclusion `K̄⊂C_K`. Construct it by Hensel lifting separable algebraic elements, equivalently by taking the union of the compatible constant embeddings over finite extensions `L/K` in `K̄`, all in this same period ring after identifying `C_L` and `C_K` as completions of the common algebraic closure. Prove compatibility under inclusions of finite extensions, restriction to the preceding embedding of `K`, `G_K`-equivariance, the theta identity on every algebraic element and compatibility with localization into `B_dR`. This is the algebraic-closure lift consumed by PadicHodgeTheory §0.3, VectorBundlesAndIsocrystalsPartII §0.8, and ShortGRH/CrystallineRepresentationsAndKisinModules §1.5(b); it does not choose a coefficient-field section C_K→B_dR^+. The primitive-kernel and first-order-thickening calculation gives the valuation and residue statements; §3.3 expresses the filtration using the logarithmic uniformizer.

**Density of algebraic constants (Colmez).** For general `K` as in the conventions, prove that the image of the canonical lift `ι:K̄→B_dR^+` is dense for the inverse limit of the `p`-adic Banach quotient topologies (the canonical topology described in §3.2). Write `J=ker θ_dR` and `I=ker(θ:A_inf→O_C)`. For each `m≥1`, use the integral lattice `A_inf/I^m` in `B_dR^+/J^m` with its `p`-adic topology. Follow Colmez's finite-thickening approximation: use algebraic perturbations of compatible `p`-power roots to approximate Teichmüller representatives by algebraic constants at fixed `m` to arbitrary `p`-adic precision in this lattice. The estimates put the approximants in the lattice and control the error modulo each `p^n`. Witt expansions then give density in the lattice, and inverting `p` gives density in the entire Banach quotient. The transition maps let a single sufficiently thick quotient test any finite set of inverse-limit neighbourhood conditions. This proves density in `B_dR^+`.

*Sources:* Fontaine, *Le corps des périodes p-adiques*, §§1.5.1–1.5.7, pp. 71–74, and Colmez, *Une construction de B_dR^+*, Lemma 1.3, pp. 111–112, for the lift. Colmez, *Les nombres algébriques sont denses dans B_dR^+*, Theorem 1(iii), and *Une construction de B_dR^+*, Proposition 3.6 (p. 119) and Theorem 3.1(iii) (p. 117), for the finite-thickening approximation and density. See also Colmez–Nizioł, Proposition 2.13(ii), p. 11 of the author manuscript, for the statement over general `K`.

*Needs:* §2.1; PerfectoidSpaces §§P1.6, P1.10–P1.11, P1.16–P1.18; Mathlib BDeRhamPlus, BDeRham and AdicCompletion.

**Checks.**

- For `K=ℚ_p`, the two Hensel lifts of the roots of `X²−p` are distinguished by their residues. The canonical lift sends `√p` to the root with residue `√p` and commutes with the Galois automorphism interchanging the roots.
- The coefficient-algebra condition in the uniqueness statement matters. For `K=ℚ_p`, choose a transcendence basis of `ℚ_p/ℚ` and send one basis element `x` to its canonical image plus a nonzero generator of `J`, fixing the other basis elements. Every nonzero denominator has nonzero residue, so this defines a map on the rational function field. Hensel lifting extends it over the separable algebraic extension to `ℚ_p`. The resulting ring map lifts the same inclusion into `C_K` and differs from the canonical `ℚ_p`-algebra map.
- Modulo `J` the dense image is the dense inclusion `K̄ ⊂ C_K`.
- `K` is complete and hence closed in `C_K`, so replacing `K̄` by `K` fails already modulo `J`.
- In `B_dR^+/J²`, density requires approximating a nonzero class in `J/J²`, whose reduction in `C_K` is 0, so density in the residue field alone does not suffice.

### 3.2 The canonical topology and filtered multiplication

Use the primitive theta-kernel generator ξ to index the filtration stages; §3.3 identifies the same stages using t.

Give the canonical period topologies and jointly continuous `G_K`-actions, extending the action through tilting, Witt vectors, completion and localization. `B_dR^+` carries the inverse limit of the `p`-adic quotient topologies, and `B_dR` carries the locally convex inductive-limit `ℚ_p`-topology of the filtered union `ξ⁻ʳB_dR^+`, `r≥0`, with each stage's topology transported from `B_dR^+`. Both are Hausdorff topological additive `ℚ_p`-modules. Multiplication on `B_dR^+` is jointly continuous. On `B_dR` prove separate continuity of multiplication and joint continuity of every fixed-stage map
`ξ⁻ʳB_dR^+×ξ⁻ˢB_dR^+→ξ⁻⁽ʳ⁺ˢ⁾B_dR^+`, for `r,s≥0`.
These maps form the filtered multiplicative interface; the canonical topology on `B_dR` has no globally jointly continuous multiplication and gives no global `ContinuousMul` instance on `BDeRham`.

**Checks.**

- For `K=ℚ_p`, the §2.1 valued-embedding comparison identifies the resulting carriers with Mathlib PadicComplex, BDeRhamPlus and BDeRham, preserving `θ` and `t`. A second de Rham completion with discrete quotient topology fails this check.
- For `K=ℚ_p` and every prime, including `p=2`, put `A=B_dR^+`. Every zero-neighbourhood in `A` contains `ξᴺA` for some `N≥0`, since finitely many quotient projections test a basic inverse-limit neighbourhood. It therefore contains every `p⁻ᵐξᴺ`. For fixed `N`, `pᵐξ⁻ᴺ→0` in `ξ⁻ᴺA` and hence in `B_dR`. Given a zero-neighbourhood `U` in `B_dR` excluding 1, any zero-neighbourhoods `V,W` contain a pair `p⁻ᵐξᴺ∈V`, `pᵐξ⁻ᴺ∈W` with product 1: first pull `V` back to `A` to choose `N`, then choose `m` using convergence into `W`. Thus global multiplication is not jointly continuous at (0,0), although all the displayed fixed-stage maps are jointly continuous. This argument uses no coefficient-field section `C_K→A`.

*Needs:* §3.1; Mathlib inverse-limit and locally convex inductive-limit topologies.

### 3.3 The logarithmic period and the associated graded

On the carriers of §3.1, prove that `t=log[ε]` is a uniformizer, `g(t)=χ(g)t`, `Filⁱ=tⁱB_dR^+`, and `grⁱ B_dR≃C_K(i)`. Changing the compatible Tate generator by a ℤ_p-unit rescales t by that unit and preserves the filtration. For a specified valued embedding `K→ℂ_p`, identify the completion and these maps with Mathlib PadicComplex and its de Rham carriers; the identifications use the chosen algebraic closure embedding and commute with the Galois action.

**Localization at a period line.** Let `R` be a commutative `ℚ_p`-algebra and `L ⊆ R` a
one-dimensional `ℚ_p`-subspace. Let `S` be the multiplicative submonoid generated by `L ∖ {0}`.
For each `0 ≠ t ∈ L`, prove that a commutative `R`-algebra is a localization at `S` exactly when
it is a localization away from `t`. Every nonzero element of `L` is `a·t` for a scalar
`a ∈ ℚ_pˣ`, whose image is a unit. Deduce the canonical `R`-algebra equivalences from the
localization universal property. The equivalence holds for any commutative `ℚ_p`-algebra `R`
with such a line. To show that `R` embeds into the localization, use the separate hypothesis
that the nonzero elements of `L` are nonzerodivisors.

The de Rham logarithm sends the whole Tate module to `B_dR^+` by `ε ↦ log[ε]`, using additivity
of the convergent logarithm on `1+ker θ_dR`. Extend scalars to `ℚ_p` to get the period line
`ℚ_p t`; it is one-dimensional since `t` is a uniformizer. Its nonzero elements are regular
since `B_dR^+` is a domain. Identify Mathlib's `B_dR`, the fraction field of this discrete
valuation ring, as a localization at that line.

**Checks.**

- `B_dR^+/(t) ≃ ℂ_p`; replacing the `ker θ`-adic completion by the `p`-adic completion fails.
- `g(t) = χ(g)t`, so `gr¹` is `ℂ_p(1)`, with positive Tate twist.
- The `G_K`-action is continuous for the canonical inverse-limit topology; the `t`-adic topology with discrete `ℂ_p` quotients is not a substitute.

*Needs:* §§2.1, 3.1–3.2; PerfectoidSpaces §§P1.17–P1.18 (primitive theta kernel); Mathlib nonarchimedean logarithm, adic completion and localization.

## Layer 4: The principal Fontaine divided-power envelope

### 4.1 The principal algebraic divided-power envelope

**The local envelope prerequisite — `periodPDEnvelope`.** Let `C` be a complete algebraically closed nonarchimedean field of characteristic zero and residue characteristic `p`, `O_C` its valuation ring, `A=W(O_C^♭)`, and `θ:A→O_C` the supplied Fontaine map. Put `I=ker θ`. The public construction takes the ideal `I`, not a chosen generator. Its domain requires that `I` admit a generator regular modulo `p`, as supplied by the primitive-kernel theorem, but a generator is not part of the ring's defining data. The same ideal-based interface must support the p-torsion-free perfectoid-affinoid Fontaine data consumed by PadicHodgeTheory §0.4; the additional relative presentation theorems remain there.

Define `D(I)=A[xⁿ/n! | x∈I, n≥1]` as a subalgebra of `A[1/p]`. Define `J₀` using all these positive divided powers and `J=J₀+pD(I)`. Construct their divided powers, compatibility with the canonical base `(ℤ_p,(p),γ)`, `γ_n(p)=pⁿ/n!`, and the quotients `D(I)/J₀≅A/I` and `D(I)/J≅A/(I+pA)`. Consume the augmentation API of DerivedModuleAlgebra §0.DP.3, including the existing DividedPowerAlgebra operations. For every regular generator `I=(ξ)`, construct the base-compatible principal divided-power presentation by adjoining divided powers of X and imposing `X=ξ`. Prove that this quotient presentation embeds into `A[1/p]` by the regular-sequence argument, with image exactly `D(I)`, and prove its p-torsion-freeness. Identify its divided-power ideals and operations with those on `D(I)`. This presentation theorem supplies existence in §4.2's universal property; defining `D(I)` as a subalgebra alone does not establish that universal property. This target on regular principal Fontaine kernels does not require a general crystalline site or an arbitrary-ideal envelope theorem.

For every `ξ` with `I=(ξ)`, prove equality of subalgebras `D(I)=A[ξⁿ/n! | n≥1]`: writing `x=aξ` gives `xⁿ/n!=aⁿξⁿ/n!`. Retain the principal-presentation construction [`TauCeti.periodPDEnvelope p A ξ`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/RingTheory/DividedPowers/Padic/PrincipalEnvelope.lean), its `xiIdeal`, `pdIdeal` and divided-power API as the principal presentation of this canonical object. Prove the presentation comparison fixes `A`, preserves both ideals and all divided powers, and agrees with the existing operations; reuse those proofs rather than redeveloping a parallel theory. A generator may be chosen in proofs of the presentation, regularity or universal property, never in the definition of the canonical carrier.

*Needs:* DerivedModuleAlgebra §0.DP.3; PerfectoidSpaces §§P1.16–P1.18; Mathlib DividedPowerAlgebra, rational divided powers and localization.

### 4.2 The universal property and independence of presentation

Give the generator-independent universal property: for a `ℤ_p`-algebra `E` with divided-power ideal `L` containing `p`, with the canonical powers on `p`, and a ring map `f:A→E` carrying `I` into `L`, there is a unique divided-power morphism `D(I)→E` extending `f`. Equivalently this is the base-compatible envelope of `I+pA`, with distinguished sub-PD ideal `J₀` generated by the image of `I`. For `I=(ξ)` recover the existing principal universal property and `periodPDEnvelope_universal` prototype in Suggested.lean. Construct functorial maps for ring maps `f:A→A′` with `f(I)⊆I′`, with identities and composition, without selecting or comparing generators. Prove the principal-presentation comparisons commute with these maps. The quotient by `J` is `O_C/p`; the quotient by `J₀` is `O_C`.

*Source:* Fontaine, Le corps des périodes `p`-adiques, Theorem 2.2.1 and proof, pp. 76–77, and §§2.3.1–2.3.4, pp. 78–79; Stacks Project, §60.2 (07H7), Lemma 60.2.1 (07H8), Definition 60.2.2 (07H9) and Lemma 60.2.4 (07HC), specialized to the principal regular kernel; Bhatt, `p`-adic derived de Rham cohomology, §9, Proposition 9.9, p. 35; Bhatt–Morrow–Scholze, Integral `p`-adic Hodge theory, §3.3, Definition 3.22(i), p. 27.

*Needs:* §4.1; Mathlib divided powers, sub-PD ideals and quotient divided powers.

### 4.3 Completion and the integral logarithmic period

Define the canonical public `TauCeti.Perfectoid.ACris` as the separated `p`-adic completion of `D(I)` using Mathlib's ordinary AdicCompletion. Its parameters include the Fontaine data or kernel ideal and do not include a chosen theta-kernel generator or cyclotomic sequence. For each `I=(ξ)`, prove the canonical presentation equivalence with `TauCeti.periodPDEnvelopeCompletion p A ξ`, fixing `A` and compatible with all structure maps. Retain that general principal-completion construction and reuse its existing API, including the maps in [`Perfectoid/AMax/ACris.lean`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/RingTheory/Perfectoid/AMax/ACris.lean), through these presentation theorems. Do not define `ACris` by choosing a generator internally. Public period-ring interfaces use the canonical carrier; the old generator-based construction is retained as its explicit presentation, not as a competing public period ring. Extend the powers to the closed PD ideal, prove `p`-torsion-freeness and the complete version of the initial property for `p`-adically complete separated `E`. The unique extension of base-compatible divided-power maps to this completion is `periodPDEnvelope_complete_universal` in Suggested.lean, with `periodPDEnvelopeCompletion` the ordinary adic completion of the explicit subalgebra. Give `θ_cris:A_cris→O_C`, extending `θ`, killing `γ_n(ξ)` for `n≥1`, with kernel the closure of `J₀` and quotient `O_C`. Functorial maps commute with `θ_cris` and completion. For a primitive roots-of-unity sequence `ε`, prove that
`log[ε] = Σ_{n≥1}(−1)^{n−1}(n−1)! γ_n([ε]−1)`
converges `p`-adically in `A_cris`. Include the `p=2` convergence estimates. Construct the canonical logarithmic map `ℤ_p(1)=lim μ_(p^n)(C)→ACris` on the whole Tate module, without choosing a basis, and its rationalization `ℚ_p(1)→BCrisPlus`. Prove additivity, `ℤ_p`-linearity, injectivity, Galois equivariance and Frobenius scaling by `p`. Here `t=log[ε]` denotes the image of a chosen basis only when stating a presentation or formula. Changing `ξ` gives the unique same completed envelope fixing `A`; changing `ε` by a `ℤ_p`-unit rescales `t` by that unit.

**Checks.**

- `ξⁿ=n! γ_n(ξ)`, and in `D/p` the image of `ξ` satisfies `ξᵖ=0`. Merely completing `A` at `(p,ξ)` would not create `ξᵖ/p!`.
- The explicit subalgebra `periodPDEnvelope` is defined only for `ℤ_p`-algebras, where every `n!` is a unit of `A[1/p]`: for `A=ℤ₂[X]` and `ξ=X`, the degree-three generator satisfies `6γ₃(X)=X³`. Over `A=ℤ[X]` with `p=2` the factor 3 of `3!` is not invertible in `A[1/2]`, so that domain is excluded.
- `D/J₀=O_C` while `D/(J₀+pD)=O_C/p`. Treating `p` as an element of `ker θ` would give the wrong quotient.
- Replacing `ξ` by a unit multiple gives the unique isomorphism fixing `A` and `θ_cris`; the same statement holds at `p=2`, with no inversion of 2 in `D`.
- The map `θ_cris` kills `log[ε]`. Localizing `A_cris` at `log[ε]` therefore cannot admit a unital extension of `θ_cris` to `C`.
- For the zero kernel over a `p`-torsion-free `p`-adically complete base already carrying the canonical powers on `p`, the analogous construction has `D=A` and completion `A`. It creates no independent formal PD variable.

*Needs:* §§4.1–4.2; Mathlib AdicCompletion and nonarchimedean series, including p=2. PerfectoidSpaces supplies the primitive theta kernel.

## Layer 5: Crystalline, maximal and semistable period rings

### 5.1 Crystalline carriers, Frobenius and de Rham embeddings

**General-base period rings — generalBasePeriodRings.** Let `K` be a general `p`-adic field in the stated conventions, `k` its arbitrary perfect residue field, `K₀=W(k)[1/p]⊆K`, and `C_K=PadicFieldCompletion` of §2. `C_K` is a perfectoid field by PerfectoidSpaces §§P1.10–P1.11. Using its supplied tilt and Fontaine map, form
`A_inf(C_K)=W(O_C^♭)`, `A_cris(O_C)` as the completed envelope of §4.3, and
`B_cris^+=A_cris[1/p]`. The localization below gives `B_cris`.

**Canonical public names.** Supply `TauCeti.Perfectoid.ACris`, `TauCeti.Perfectoid.BCrisPlus` and `TauCeti.Perfectoid.BCris` on the stated Fontaine data, alongside `AMax` and `BMaxPlus`. Define `BCrisPlus` as the named localization of `ACris` at `p`, and `BCris` by the canonical cyclotomic-period localization specified below. These public names use the generator-independent completion of §4.3 and its localizations. The public definitions require no chosen cyclotomic sequence or Tate-module basis. Existing generator-dependent constructions are retained as presentations, with their maps and lemmas refactored to the canonical carriers. Public period-ring maps and lemma signatures use these canonical carriers, including domains and codomains of Frobenius, Fontaine maps, comparison maps and their lemmas. In particular `frobeniusToBCrisPlus` and `frobeniusToBCrisPlus_algebraMap` must use the named `BCrisPlus` rather than an anonymous `Localization.Away` of `periodPDEnvelopeCompletion`. General-purpose envelope theorems retain their general names.

**Localization without a Tate basis.** Define `BCris` for the field-base Fontaine data of this
section using the canonical `BCrisPlus` above. The rational logarithm of §4.3 embeds `ℚ_p(1)`
as the period line `L_cris ⊆ BCrisPlus`. Prove on these data that every nonzero element of
this line is a nonzerodivisor. Define `BCris` as the localization of `BCrisPlus` at the
multiplicative submonoid generated by `L_cris ∖ {0}`. By §3.3 it is a localization away from
the period `t` of any Tate basis, giving the canonical `BCrisPlus`-algebra presentation
`BCris ≃ BCrisPlus[1/t]`. Frobenius and Galois act on the whole period line and therefore extend
canonically. Transport the standard topology and filtration through any presentation and prove
independence, including at `p=2`. The relative period sheaves are treated in PadicHodgeTheory §2.5.

Construct Witt Frobenius on `A_cris`, including the estimate `φ(ξ)∈(p,ξᵖ)` needed to extend it through the divided-power envelope, and its extensions to `B_cris` and `B_st`. Embed `K₀` in `B_cris` with `σ`-semilinear Frobenius. Prove `φ(t)=pt`, `g(t)=χ(g)t`, and commutation of `G_K` with `φ`. Construct `A_cris→B_dR^+` by the convergent divided-power expansions and prove that `log[ε]` maps to the de Rham logarithm `t`, nonzero and a uniformizer. Give the injective map `B_cris→B_dR`; the proof uses convergent divided-power expansions, not a formal inclusion of polynomial rings. The filtration on `B_cris` is the pullback of the de Rham filtration. The `θ` map is defined on the plus carriers before inverting `t`.

*Construction and source:* Brinon–Conrad, Definition 1.3.1, p. 7, §§4.3–4.4, pp. 52–64, §9.1, pp. 128–135, and §9.2, pp. 135–146. Fontaine, Le corps des périodes `p`-adiques, §§1.5.1–1.5.7, pp. 71–74; Theorem 2.2.1, pp. 76–77; §§2.3.1–2.3.4, pp. 78–79; §§3.1–3.2 and §4.2, pp. 79–86; §4.1, pp. 83–84, and Theorem 4.2.4, p. 86, proof §4.3, pp. 87–89. Apply the perfectoid primitive-kernel API, then Layer 4's principal envelope and its completion. Identify the de Rham carriers by their universal properties and extend the action and period maps by continuity.

*Needs:* §§2.1, 3.1–3.3, 4.1–4.3; PerfectoidSpaces §§P1.6, P1.16–P1.18; Mathlib Witt Frobenius and localization.

### 5.2 Maximal period rings and comparison maps

**Maximal periods.** On the same Fontaine data put `A=A_inf` and `I=ker θ`. Define `A_max` as the separated `p`-adic completion of the subalgebra `A[I/p]=A[x/p | x∈I]⊆A[1/p]`, with no generator chosen in its data or definition. Set `B_max⁺=A_max[1/p]`. Define `BMax` by localizing at the multiplicative submonoid generated by the nonzero elements of the canonical cyclotomic period line in `BMaxPlus`, the image of §4.3’s `ℚ_p(1)` under the crystalline-to-maximal map. Prove this line is embedded and its nonzero elements are nonzerodivisors, and supply `BMax≃BMaxPlus[1/t]` for every chosen Tate basis as a presentation. The public definition chooses no `t` or cyclotomic sequence. Require compatibility of these localizations with `BCris→BMax`, Frobenius, Galois, topology and filtration, using the same period-line construction as §5.1.

The only public carriers for these three rings are `TauCeti.Perfectoid.AMax`, `BMaxPlus` and `BMax` as defined above. Expose generator-dependent constructions only through presentation theorems for these canonical rings, not as separate definitions. For every generator `ξ` of `I`, prove `A[I/p]=A[ξ/p]` as subalgebras and the induced completion and localization presentation equivalences. Use the principal constructions in [Tau Ceti revision f98bd9c](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/RingTheory/Perfectoid/AMax.lean) to prove these results when `ξ=xi p ε`. Prove that the presentation equivalences fix `A`, commute with Frobenius, theta, Galois actions and comparison maps, and are compatible with changes of generator. Construct maps directly from maps of Fontaine data preserving the kernel ideals, with identity and composition laws. ShortGRH/CrystallineRepresentationsAndKisinModules §1.3 consumes the canonical rings and their presentation theorems.
Prove `p`-torsion-freeness of `A_max`, the injectivity of the maps from `A_inf`, and independence of the primitive
kernel generator and Tate generator. Supply the extended Frobenius, commuting continuous Galois action and
`θ:A_max→O_C`, with `θ(ξ/p)=0`, and their rationalized maps on the plus carrier. Give the `p`-adic topology on
`A_max`, the resulting Banach `ℚ_p`-topology on `B_max⁺`, and the inductive-limit additive `ℚ_p`-module topology
on `B_max=⋃_(r≥0)t⁻ʳB_max⁺`, with jointly continuous Galois action. Construct the compatible injective maps
`A_cris→A_max`, `B_cris⁺→B_max⁺→B_dR⁺` and `B_cris→B_max→B_dR`. Through the presentation equivalences, transport the comparison maps and Frobenius factorizations to the canonical carriers. In the principal presentation they agree with `TauCeti.Perfectoid.toAMaxPre`, `toAMax`, `toBMaxPlus`, `frobeniusToACris` and `frobeniusToBCrisPlus` from `Perfectoid/AMax/ACris.lean` at Tau Ceti revision `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Prove injectivity of the completed and rationalized comparisons on the stated Fontaine domain; it is a separate theorem from the construction of these maps. The first integral map sends
`γ_n(ξ)` to `(p^n/n!)(ξ/p)^n`; prove `φ(A_max)⊆A_cris`, `φ(B_max)⊆B_cris` inside `B_dR`, and injectivity of
Frobenius on `B_max`. These are the single maximal period carriers for consumers; the additional logarithm
and associated-graded comparison theory belongs to PadicHodgeTheory §0.5.

*Maximal-period sources:* Colmez, *Espaces de Banach de dimension finie*, §8.4, p. 60 (`θ_v` expansion),
and §8.5, pp. 61–62 (carriers, Remark 8.13 and Proposition 8.14), for the ramified presentation and injectivity;
Colmez, *Théorie d'Iwasawa des représentations de de Rham d'un corps local*, §III.2, pp. 24–25,
for `φ(B_max)⊆B_cris⊆B_max`, the Banach structure and generator independence. Pagination refers to the
author-posted copies linked in References. Use the ordinary completion universal properties on the same
`A_inf` and `θ` as Layer 4, with the ramified expansion of §5.4 for the tensor embedding.

*Needs:* §§3.1–3.3, 5.1; Mathlib ordinary p-adic completion and localization.

### 5.3 Injectivity of Frobenius on maximal periods

For Frobenius injectivity, follow Brinon, *On the injectivity of Frobenius on p-adic period rings*,
Lemmas 1–3 and Proposition 1, manuscript pp. 1–2 (HAL version of 10 February 2021).
Choose compatible roots `p^♭` and put `x=[p^♭]/p`; since `ξ=[p^♭]−p` generates `ker θ`,
`A_max` is also the `p`-adic completion of `A_inf[x]`.
Use `A_max/p≅(O_C^♭/p^♭)[x]` and `φ(x)=p^(p−1)x^p` to establish Brinon's preimage-of-ideal
estimates. In applying Proposition 1, put `π=[(p^♭)^(1/p)]` and
`I=(π,p)^(p−1)A_max+xA_max`. Use the corrected inclusion
`I^n⊆x^(n−1)A_max+pA_max` for `n≥1`: modulo `p`, `I` is generated by `π^(p−1)` and `x`,
and `π^(2(p−1))=0` since `π^p=px=0`. The stronger inclusion with exponent `pm` displayed
for `I^(pm)` in the HAL manuscript need not hold. Lemma 3 gives `ker φ⊆I^n` for every `n`;
taking `n=pm+1` forces the reduction of any kernel element into every ideal `(x^(pm))`,
`m≥1`, of this polynomial ring, hence to vanish. Then `p`-torsion-freeness and `p`-adic
separatedness give `ker φ=0` on `A_max`. Rationalize and localize using `φ(t)=pt` to obtain
injectivity on `B_max`, as in Brinon's Theorem 1. This proof covers arbitrary perfect residue
fields and `p=2`; it does not assume that an injective map remains injective after completion.
This is part of the supplied Frobenius API used by ShortGRH/CrystallineRepresentationsAndKisinModules
§§7.1(f), 7.2(a), not an assertion that Frobenius is surjective on `B_max`.

*Needs:* §§5.1–5.2; Mathlib p-torsion-freeness, separated completion and polynomial ideals.

### 5.4 Ramified maximal periods and tensor embeddings

**Ramified maximal periods and the injectivity proof.** On the same general base `K/K₀`, choose a uniformizer
`π` and compatible `p`-power roots `π^♭`. Form `A_inf,K=O_K⊗_{W(k)}A_inf`, with its Fontaine map to `O_C`,
and put `v=([π^♭]−π)/π` in `A_inf,K[1/p]`. Construct `A_max,K` as the separated `π`-adic completion of
`A_inf,K[v]` and `B_max,K⁺=A_max,K[1/p]`. Prove the norm comparisons of Colmez's Remark 8.13 giving
`B_max,K⁺≅K⊗_{K₀}B_max⁺`, compatibly with the continuous maps into Mathlib's `B_dR⁺`, `θ`, and the Galois
action. Prove independence of the uniformizer and compatible roots under these identifications. Ramified
Frobenius has target the `σ`-base-changed coefficient algebra unless a compatible coefficient lift is given;
no Frobenius endomorphism of arbitrary `K` is assumed.

Construct the `θ_v` expansion of Colmez §8.4, p. 60, and its completion comparison in §8.5, Proposition 8.14:
the coordinates identify `B_max,K⁺` with `C_K{X}` as normed `K`-vector spaces and `B_dR⁺` with `C_K[[X]]`,
with the natural map corresponding to inclusion. These coordinate identifications are linear, not ring
isomorphisms, and do not choose a coefficient-field ring section `C_K→B_dR⁺`. Use the commuting diagram to
prove the injectivity of `K⊗_{K₀}B_max⁺→B_dR⁺` above and deduce the crystalline tensor embedding after
inverting `t`. The ramified carrier, norm comparisons, expansion and injectivity proof all belong here;
none depends on the downstream PadicHodgeTheory roadmap.

*Needs:* §§2.1, 3.1–3.3, 5.1–5.2; Mathlib valued scalar extension and normed completions.

### 5.5 The semistable logarithmic ring

Construct `B_st=B_cris[u]` in a logarithmic frame, its Galois action, `φ` and the derivation `N_p` with `N_p(u)=−1` and `φ(u)=pu`. With compatible `p`-power roots of `p`, `g(u)=u+c(g)t` for the Kummer cocycle `c(g)`; prove independence of this presentation under changes of the compatible roots. Prove `N_p φ=pφN_p`, Galois commutation, `ker N_p=B_cris` and compatibility of the extending Frobenius. A chosen logarithm branch fixes the injective `B_st→B_dR` and its pullback filtration. State its transformation under a change of branch and distinguish structures intrinsic to `B_st` from this chosen filtered embedding. For `ord_K(π)=1` retain `N=eN_p`, `e=ord_K(p)`, throughout scalar extension and functoriality.

**The semistable tensor embedding.** For every complete discretely valued mixed-characteristic
`K` with perfect residue field, every prime p including 2, and each specified compatible logarithm
branch, construct and prove injective the `K`-algebra maps
`K⊗_{K₀}B_st⁺→B_dR⁺` and `K⊗_{K₀}B_st→B_dR`, extending §5.4's crystalline tensor embedding.
Here `B_st⁺=B_cris⁺[u]` in the same logarithmic frame. The branch parameter is `c∈K`; the image of u is `ℓ_p+c`. Here
`ℓ_p=log_dR([p^♭]/p)=Σ_(n≥1)(−1)^(n+1)ξⁿ/(npⁿ)`, with `ξ=[p^♭]−p`.
Prove that `ℓ_p` is transcendental over the image of `Frac(K⊗_{K₀}B_cris)` in `B_dR`;
in particular it is transcendental over `Frac(B_cris)`. The fraction field exists through the
crystalline tensor embedding of §5.4. The abstract polynomial presentation alone does not prove
injectivity of the map obtained by evaluating u at this logarithm.

Use the separated p-adic series estimates in the crystalline/maximal presentations to prove that
`ℓ_p∉Frac(B_cris)`, then the minimal-polynomial/Galois-translation argument to exclude algebraicity.
Carry out the argument over `K₀`; any de Rham constant-field identity used at this step is proved
directly from §§1.9, 2.8 and the complete de Rham filtration of §3.3, not imported from Layer 7.
Since `K/K₀` is finite totally ramified even when k is infinite, `Frac(K⊗_{K₀}B_cris)` is algebraic
over `Frac(B_cris)`; transcendence persists over it. Evaluation on the polynomial algebra now gives
the plus tensor embedding, and inverting t gives the rational embedding. This proof belongs here;
PadicHodgeTheory §0.5 and the implication theorem of §7.3 consume it.

Prove Galois equivariance, compatibility with the crystalline restriction and finite valued base
extensions, and the change-of-branch formula. With the subspace filtration pulled back from `B_dR`,
prove the filtered embeddings. Their associated-graded maps are injective by the definition of the pullback filtration; record this as a consequence. For a uniformizer π,
write `π^e=p·v` with v a unit, `e=e_K`, and define the branch by the parameter `c∈K`.
Its value at π is `ℓ_c(π)=(c+log(v))/e`; the unit logarithm uses the Cohen/Teichmüller
decomposition and the convergent logarithm on principal units. Define the image by
`u_π↦log_dR([π^♭]/π)+ℓ_c(π)`, retaining `N_p(u_π)=−1/e_K`.
Here `log_K(p)=c` and `log_K(π)=ℓ_c(π)` are notation for this parameterized branch interface,
not a prerequisite invoking a logarithm on all of `K̄ˣ`. For `k` algebraic over `𝔽_p`,
PadicHodgeTheory §0.5 constructs that full extension and compares it with this formula.
Compare the branch `log_K(π)=0` used in BreuilKisinModules with `log_K(p)=0` by the specified
translation of the logarithmic variable; do not change the monodromy normalization.

*Source and proof route:* Brinon–Conrad, Theorem 9.2.10 and its proof, p.143;
Fontaine, Le corps des périodes p-adiques, Theorem 4.2.4, p.86, with the separated-series
and transcendence argument in §§4.3.2–4.3.3, pp.87–89.
The target is at the general base above, not just finite extensions of `ℚ_p`.

**Checks.**

- For the zero-p branch, `ℓ_p≡ξ/p mod Fil²B_dR⁺`, with a plus sign.
- The embedding fixes K, restricts to the canonical crystalline tensor embedding and sends 1 to 1.
- Apply it to `K=Frac W(F̄_p)` and to `K=Frac W(𝔽_p(s)^perf)`; a valued embedding of K into Cp is
  not required.
- Changing the branch translates the logarithmic variable by a constant in K, preserving
  transcendence and injectivity. Its pullback filtration is transported by that translation.

*Needs:* §§1.9, 2.8, 3.1–3.3, 5.1–5.4; Mathlib polynomial rings, derivations, algebraic field extensions and the Kummer character.

### 5.6 Period topologies and base-change compatibility

For the crystalline carriers give the `p`-adic topology on `A_cris`, the `p`-adic Banach `ℚ_p`-topology on `B_cris^+=A_cris[1/p]`, and the locally convex inductive-limit topology on `B_cris=⋃ᵣt⁻ʳB_cris^+`. On `B_st=B_cris[u]` use the locally convex inductive limit of `t⁻ʳB_cris^+[u]≤d`, `r,d≥0`, where degree-bounded polynomials have their finite-product coefficient topology. Prove globally jointly continuous multiplication on `A_cris`, `B_cris^+`, `B_cris` and `B_st`, as well as on `B_dR^+`. For the crystalline and logarithmic inductive limits, use the `p`-adic lattices in these normed stages and the bounds that products add the denominator and degree indices. Prove joint continuity of addition, `ℚ_p`-scalar multiplication on the rational carriers, the Galois actions and continuity of every structure map on its stated domain; compare with the inverse-limit descriptions. None of these topologies is replaced by discrete coefficients or discrete residue quotients.

Supply functorial maps for continuous valued embeddings of the base fields with compatible algebraic closures and logarithmic choices. They commute with `θ` on plus carriers, `φ`, Galois restriction, `N_p` and filtrations. Prove identity and composition, independence of primitive `θ`-kernel generators and Tate generators, and compatibility with the completion universal properties. When `K` is finite over `ℚ_p`, the completed-field and de Rham identifications are exactly §§1.1 and 3.1–3.3; no additional finite-`K` crystalline or semistable comparison contract is assumed.

**Example to verify: the crystalline plus inclusion is not a topological embedding.** For `K=ℚ_p`, choose a primitive generator `ξ` of `ker θ` in `A_inf`. For `n≥1` put
`x_n=γ_(p^n−1)(ξ)=ξ^(p^n−1)/(p^n−1)!`.
Prove `x_n∉pA_cris` from the regular principal divided-power presentation of Layer 4, so `x_n` does not converge to zero in the natural Banach topology of `B_cris^+`. On the other hand,
`ξx_n=p^nγ_(p^n)(ξ)→0` in `B_cris^+`.
Prove `t/ξ∈B_cris^+` by the logarithm expansion, hence `tx_n→0` there. Thus `x_n→0` in the transported topology of `t⁻¹B_cris^+` and consequently in `B_cris`. Deduce that the continuous injective map `B_cris^+→B_cris` is not a topological embedding: its induced subspace topology is strictly coarser than the natural Banach topology. Include `p=2`; do not treat this inductive limit as a strict inductive limit of the Banach stages.

*Source:* Colmez, Théorie d'Iwasawa des représentations de de Rham d'un corps local, §III.2, author-posted p. 24, immediately before Proposition III.2.1; his `ω` is `ξ` here.

**Checks.**

- For `K=ℚ_p`, the §2.1 valued-embedding comparison identifies the resulting carriers with Mathlib PadicComplex, BDeRhamPlus and BDeRham, preserving `θ` and `t`. A second de Rham completion with discrete quotient topology fails this check.
- For `K=ℚ_p` and every prime, including `p=2`, put `A=B_dR^+`. Every zero-neighbourhood in `A` contains `tᴺA` for some `N≥0`, since finitely many quotient projections test a basic inverse-limit neighbourhood. It therefore contains every `p⁻ᵐtᴺ`. For fixed `N`, `pᵐt⁻ᴺ→0` in `t⁻ᴺA` and hence in `B_dR`. Given a zero-neighbourhood `U` in `B_dR` excluding 1, any zero-neighbourhoods `V,W` contain a pair `p⁻ᵐtᴺ∈V`, `pᵐt⁻ᴺ∈W` with product 1: first pull `V` back to `A` to choose `N`, then choose `m` using convergence into `W`. Thus global multiplication is not jointly continuous at (0,0), although all the displayed fixed-stage maps are jointly continuous. This argument uses no coefficient-field section `C_K→A`.
- `K=Frac W(𝔽_p(s)^perf)` is allowed despite being infinite over `ℚ_p`; `K₀=K`, and no finite-residue-field or local compactness assumption is inserted.
- `ξ∈pA_max`, and the map from the principal envelope sends every `γ_n(ξ)` to
  `(p^n/n!)(ξ/p)^n`. The maximal period ring does not replace the PD completion defining `A_cris`.
- Under the supplied embeddings, `φ(B_max)⊆B_cris⊆B_max⊆B_dR`. Section 7.3 uses the Frobenius
  factorisation through `B_cris` to prove the maximal-period criterion for crystallinity.
- The ramified presentation and its comparison with `K⊗_{K₀}B_max⁺` give the same map into `B_dR⁺`;
  the `θ_v` proof uses linear coordinates, not an identification of these period rings with power-series rings.
- `φ(t)=pt` and `N_pφ=pφN_p`; assigning `φ(u)=u` would violate the latter identity on `u`.
- `θ(t)=0` before localization, so no unital `θ:B_cris→C_K` exists. The crystalline-to-de Rham map is nevertheless injective.
- Changing `log(p)` changes the filtered embedding of `B_st` in `B_dR`. Its underlying `B_cris`-algebra, Frobenius and `p`-normalized monodromy retain their presentation-independent identifications.

*Needs:* §§2.1, 3.1–3.3, 5.1–5.5; Mathlib topological modules, normed stages and locally convex inductive limits.

### 5.7 Plus period rings over an arbitrary complete algebraically closed field

**Plus period rings without a base field — `plusPeriodRingsOverC`.** Let `C` be a complete algebraically closed nonarchimedean field of characteristic zero and residue characteristic `p`, including `p=2`, with valuation ring `O_C`, maximal ideal `m_C`, residue field `k_C`, tilt `C^♭` and residue map `r:O_{C^♭}→k_C`; no discretely valued subfield of `C` is chosen. Put `A_inf=W(O_{C^♭})` with Fontaine's `θ`, let `A_cris` be §4.3's completed envelope of these Fontaine data with `θ_cris:A_cris→O_C`, and put `B_cris^+=A_cris[1/p]`, with `θ:B_cris^+→C` the rationalization of `θ_cris`. For every such `C`, construct the following and prove the stated properties.

- *Frobenius.* The Witt Frobenius of `A_inf` extends to a continuous ring endomorphism `φ` of `A_cris` preserving the divided powers of §4.1's ideal `J`, and `ℚ_p`-linearly to `B_cris^+`; on these data this is §5.1's construction. For a basis `ε` of `ℤ_p(1)` and the period `t=log[ε]` of §4.3, `φ(t)=pt` and `θ(t)=0`.
- *Teichmüller logarithms.* For `x∈1+m_{C^♭}` there is `m≥0` with `|(x^♯)^{p^m}−1|≤|p|`, because `|y^p−1|≤max(|p|·|y−1|,|y−1|^p)` for `y∈1+m_C`. Then `θ([x]^{p^m}−1)∈pO_C`, so `z_m=[x]^{p^m}−1` lies in `pA_inf+ker θ⊆J`; define `log[x]=p^{−m}Σ_{n≥1}(−1)^{n−1}(n−1)!γ_n(z_m)` in `B_cris^+`. Prove that it does not depend on `m`, that `log[xy]=log[x]+log[y]`, `φ(log[x])=p·log[x]` and `θ(log[x])=log(x^♯)` for the `p`-adic logarithm `log:1+m_C→C`, and that `log[ε]=t`. The series is Tau Ceti's `logOneAdd` of `z_m`: independence of `m` and additivity are its power and functional equations, since `z_{m+1}=(1+z_m)^p−1`; `φ` commutes with the divided powers and sends `z_m` to `z_{m+1}`; and `θ(γ_n(z))=θ(z)^n/n!` in the characteristic-zero field `C`, with `θ` continuous for the `p`-adic topologies.
- *Reduction to the residue field.* `r` is Tau Ceti's `PreTilt.residue`, and `W(r):A_inf→W(k_C)` sends `ker θ` into `pW(k_C)`: it sends the cyclotomic generator `Σ_{j<p}[ε^{1/p}]^j` of `ker θ` to `p` (`TauCeti.WittVector.map_residue_cyclotomicXi_eq_natCast`). By the universal property of §4.2, for `W(k_C)` with the canonical divided powers of `pW(k_C)`, and its completed form in §4.3, `W(r)` extends uniquely to a divided-power morphism `θ_0:A_cris→W(k_C)`; rationalized, `θ_0:B_cris^+→C̆=W(k_C)[1/p]`. Prove `θ_0∘φ=σ∘θ_0` for the Witt Frobenius `σ` of `W(k_C)`, both sides being divided-power morphisms extending `W(r)∘φ=σ∘W(r)`, and `θ_0(log[x])=0` for `x∈1+m_{C^♭}`, in particular `θ_0(t)=0`.
- *Unramified constants.* Prove that a ring map `s:k_C→O_{C^♭}` with `r∘s=id` exists: lift a transcendence basis of `k_C` over `𝔽_p` (a polynomial in the lifts whose residue is nonzero is a unit), extend to the perfection of the field they generate (`O_{C^♭}` is perfect), and then over the separable algebraic extension `k_C` of that perfect field by Hensel's lemma in the complete valuation ring `O_{C^♭}` and Zorn's lemma. When `k_C` is algebraic over `𝔽_p`, `s` is unique, since every nonzero element of `k_C` is then a root of unity of order prime to `p` and has a unique lift of the same order. For each `s`, `W(s):W(k_C)→A_inf→A_cris` satisfies `φ∘W(s)=W(s)∘σ` and `θ_0∘W(s)=id`, and it makes `B_cris^+` an algebra over `C̆` on which `φ` is `σ`-semilinear; this algebra structure depends on `s`.
- *The logarithmic variable.* Put `B_st^+=B_cris^+[u]`, the polynomial ring, extend `φ` by `φ(u)=pu`, and let `N` be the `B_cris^+`-linear derivation of `B_st^+` with `N(u)=−1`. Prove `Nφ=pφN` and `ker N=B_cris^+`, and that the `B_cris^+`-algebra map `ev_0:B_st^+→B_cris^+`, `u↦0`, commutes with `φ`. On `B_st^+`, `θ` and `θ_0` denote `θ∘ev_0` and `θ_0∘ev_0`. For `C=C_K` with `K` as in the Conventions, `B_st^+` with this `φ` and `N` is the plus ring of §5.5 with its `φ` and `N_p`.

The principal-unit series and its properties above apply to every `C` in this section. For
`C=C_K` with residue field algebraic over `𝔽_p`, PadicHodgeTheory §0.5 extends this series to
a logarithm `λ` on `(O_{C^♭})^×` by killing the prime-to-`p` roots of unity lifting the nonzero
residue classes, with its Galois and de Rham properties.

*Needs:* §§4.1–4.3, 5.1, 5.5; PerfectoidSpaces §§P1.6, P1.16–P1.18; Tau Ceti `TauCeti.periodPDEnvelopeCompletion.wittFrobenius` with its continuity `continuous_wittFrobenius`, the divided-power property `isDPMorphism_wittFrobenius` of the Witt Frobenius on the uncompleted envelope (namespace `TauCeti.periodPDEnvelope`), `TauCeti.periodPDEnvelopeCompletion.logOneAdd` with its `map_logOneAdd`, `logOneAdd_add_add_mul` and `logOneAdd_eq_nsmul`, `TauCeti.Perfectoid.cyclotomicLogarithm_eq_logOneAdd`, `TauCeti.Perfectoid.wittFrobenius_cyclotomicLogarithm`, `PreTilt.residue`, `TauCeti.WittVector.map_residue_cyclotomicXi_eq_natCast`, `NormedSpace.log_pow_of_norm_sub_one_lt_one`; Mathlib `PreTilt`, `WittVector.map`, `WittVector.frobenius`, `Polynomial.derivative`, `NormedSpace.log`, `exists_isTranscendenceBasis`, and `IsAdicComplete.henselianRing` for the ideal generated by a nonzero element of `m_{C^♭}`.

**Checks.**

- For compatible `p`-power roots `p^♭` of `p`, `θ([p^♭])=p` and `θ_0([p^♭])=0`, while `ξ=[p^♭]−p` has `θ(ξ)=0` and `θ_0(ξ)=−p`: the two maps differ on `A_inf`, and `θ_0` does not kill `ker θ`.
- `log[ε^{1/p}]=t/p`, since `p·log[ε^{1/p}]=log[ε]`. For odd `p`, `|θ([ε^{1/p}]−1)|=|ζ_p−1|=|p|^{1/(p−1)}>|p|`, so there the definition needs `m≥1`, and the factor `p^{−m}` cannot be dropped.
- On `u`, `N(φ(u))=N(pu)=−p` and `pφ(N(u))=pφ(−1)=−p`; with `φ(u)=u` the left side would be `−1`.
- For `k_C=𝔽̄_p` the section `s` is unique. For `k_C` an algebraic closure of `𝔽_p(T)`, a lift `T̃` of `T` and the lift `T̃+a`, `a∈m_{C^♭}` nonzero, extend to two different sections, so the `C̆`-algebra structure of `B_cris^+` is a choice.

## Layer 6: Period functors

### 6.1 Algebraic invariant modules and comparison maps

**Covariant and contravariant period functors.** For any `ℚ_p`-vector space `V` with a linear action of `G_K`, define the algebraic invariant functors
`D_cris(V)=(B_cris⊗_{ℚ_p}V)^{G_K}`, `D_st(V)=(B_st⊗_{ℚ_p}V)^{G_K}`,
and `D_dR(V)=(B_dR⊗_{ℚ_p}V)^{G_K}`. Use `K₀` as the scalar field for the first two, and `K` for the last.
For each period ring B define the natural map α_B,V:B⊗_(K_B)D_B(V)→B⊗_(ℚ_p)V by b⊗d↦bd, where K_B=K₀ for B_cris and B_st and K_B=K for B_dR, with the supplied constant embeddings K₀→B_cris,B_st and K→B_dR. The algebraic tensor products, invariant modules and canonical comparison maps do not require finite dimension,
continuity or a chosen additional coefficient field. Any commuting scalar action is inherited by these objects
and maps. For a group `Γ` mapping surjectively to `G_K`, the same construction uses the pulled-back action on
the period ring and the given action on `V`, with `Γ`-invariants; the fixed scalar fields remain `K₀` and `K`.
This includes the groups over `G_p` in ShortGRH/CrystallineRepresentationsAndKisinModules by taking
`K=K_Γ`, their fixed field defined in that sub-roadmap. Do not infer continuity of `V` from this definition.
The continuous, filtered and duality API below retains its stated finite-dimensional continuous hypotheses.
Tensor products with finite-dimensional `V` carry their canonical finite-product topology, independent of the basis. The induced Frobenius, monodromy and filtrations descend from Layers 3 and 5; the crystalline and semistable filtrations are on `K⊗_{K₀}D`. Define `D*_st(V)=D_st(V^∨)` and `D*_cris(V)=D_cris(V^∨)`, retaining their contravariance.

*Needs:* §§3.1–3.3, 5.1, 5.5; Mathlib algebraic tensor products, invariants, duals and semilinear maps.

### 6.2 Functoriality, tensor and dual maps, and the monodromy kernel

Construct the functors on equivariant linear maps, with identity, composition, zero, finite direct sums, scalar maps and Tate twists. Supply the natural tensor and dual comparison maps as maps of the actual invariant modules; no tensor equivalence is asserted for arbitrary representations. A commuting action of any `ℚ_p`-algebra `E` is retained on the algebraic invariants and comparison maps; `E/ℚ_p` need not be finite. Finite-dimensional continuous statements by scalar restriction require `V` finite-dimensional over `ℚ_p`. No Frobenius action on `E` is assumed. Prove `D_cris(V)=D_st(V)^{N_p=0}` as structured `K₀`-modules, and hence also for the nonzero scalar multiple `N=eN_p`.

*Source:* Brinon–Conrad, §9.1, pp. 128–135 and §9.2, pp. 135–146, crystalline and semistable invariant functors and regularity; Fontaine, Représentations `p`-adiques semi-stables, §5.1 (5.1.2–5.1.7), pp. 155–157, invariant modules and the `N=0` comparison. These are general-base carrier functors; the consumer's realization comparisons are separate targets.

*Needs:* §6.1; Mathlib equivariant linear maps, tensors, duals and filtrations.

### 6.3 Topological coefficients and basic checks

For finite-dimensional continuous `V`, the tensor coefficients are topological additive `ℚ_p`-modules with jointly continuous `G_K`-action. For another finite-dimensional continuous representation `W`, the coefficient pairing `(B_dR⊗V)×(B_dR⊗W)→B_dR⊗(V⊗W)`, `(b⊗v,c⊗w)↦bc⊗(v⊗w)`, is separately continuous and jointly continuous on each pair of fixed filtration stages inherited from §3.2; all tensors here are over `ℚ_p`. Tensor and dual comparison maps use this filtered multiplicative interface and the algebraic ring structure; continuous cochains use the additive topology and action.

**Checks.**

- `V=0` gives zero for all three functors; their maps on zero spaces and finite direct sums agree with the corresponding invariant-module maps.
- The `N_p=0` part of `D_st` agrees with `D_cris` on actual tensor invariants; replacing `N_p` by zero on all of `B_st` would incorrectly identify every semistable period with a crystalline period.

*Needs:* §§3.2, 5.6, 6.1–6.2; PerfectoidTowers P9.0 when interpreting continuous cochains.

## Layer 7: Fixed fields, regularity and the fundamental exact sequence

### 7.1 Fixed fields and constant embeddings

**General-base period identities.** For the same `K` and its canonical period topologies, prove `B_cris^{G_K}=B_st^{G_K}=K₀` and `(B_dR^+)^{G_K}=B_dR^{G_K}=K`. Prove that the embedding `K→B_dR^+` of §3.1 is `G_K`-fixed, has composite `K→C_K` with theta, and localizes to the same constant embedding `K→B_dR`. The plus fixed-field identity follows by restricting `B_dR^{G_K}=K` along the equivariant injection `B_dR^+→B_dR`.

Use §2.8 on the de Rham graded quotients and their completed inverse limit, reusing the de Rham constant-field calculation needed in §5.5’s transcendence proof; use the convergent divided-power and logarithmic constructions for crystalline and semistable fixed fields.

*Source:* Brinon–Conrad, §§4.3–4.4, pp. 52–64, §9.1, pp. 128–135 (crystalline structures and the kernel identity); §9.3, equation (9.3.1), p. 151 (fundamental exact sequence), and §9.2, pp. 135–146 (semistable periods and regularity); Colmez–Fontaine, Construction des représentations `p`-adiques semi-stables, Proposition 1.3(iv)–(v), author version pp. 11–12 (filtered surjectivity and its union); Fontaine, Le corps des périodes `p`-adiques, §§1.5.1–1.5.2, p. 71 (the constants in `B_dR^+`), and §1.5.7, p. 74 (both de Rham fixed fields); Fontaine, Représentations `p`-adiques semi-stables, Proposition 1.4.2, pp. 123–124, Proposition 5.1.2 and Lemma 5.1.3, pp. 155–156.

*Needs:* §§2.8, 3.1–3.3, 5.1–5.6; Mathlib invariants and ordinary completions.

### 7.2 Regularity, injective comparison maps and dimension bounds

Prove the algebraic part of regularity for `B=B_cris`, `B_st`, `B_dR`, including
`Frac(B)^{G_K}=B^{G_K}`: the canonical maps `B⊗_{B^{G_K}}D_B(V)→B⊗_{ℚ_p}V` are injective for every
linear action on `V`, with no continuity or finite-dimensionality hypothesis. The proof uses a shortest
relation between fixed vectors over `Frac(B)`: normalize its first coefficient to 1 and subtract its
Galois transform, forcing every coefficient to be fixed and hence to lie in `B^{G_K}`.
Dimension bounds and the period-line invertibility criterion characterizing dimension equality are stated
for finite-dimensional continuous `V`, as in the usual regularity theorem.

**Crystalline and maximal invariant periods.** For a finite-dimensional `ℚ_p`-vector space
`V` with a linear action of `G_K`, with `K` as in the Conventions, put
`D_max(V)=(B_max⊗_{ℚ_p}V)^{G_K}`. The equivariant embedding `B_cris→B_max` of §5.2 induces a
natural `K₀`-linear isomorphism `D_cris(V) ≃ D_max(V)`, compatible with semilinear Frobenius
and any commuting coefficient action. The square given by the period-ring embedding and
the two comparison maps commutes. In particular `B_max⊗_{K₀}D_max(V)→B_max⊗_{ℚ_p}V` is injective.

Indeed, Frobenius on `D_cris(V)` is injective by §§5.2–5.3 and semilinear for the automorphism of
`K₀=W(k)[1/p]` from the perfect residue field. Injectivity of the crystalline comparison map bounds
`dim_{K₀} D_cris(V)` by `dim_{ℚ_p} V` by extension to `Frac(B_cris)`. This makes the
semilinear Frobenius bijective on `D_cris(V)`. For `x∈D_max(V)`, its Frobenius image lies in `D_cris(V)` by §5.2. Choose
`y∈D_cris(V)` with the same Frobenius image. Injectivity on `B_max⊗_{ℚ_p}V` gives `x=y`
under the embedding. For injectivity of the maximal comparison map, apply Frobenius to a
finite relation of `K₀`-independent invariant periods with coefficients in `B_max`. The transformed
periods remain independent over `K₀` and their coefficients lie in `B_cris`. The crystalline
comparison-map injectivity above forces those coefficients to vanish, and injective Frobenius
on `B_max` gives the original assertion. For the trivial line this gives `B_max^{G_K}=K₀` by §7.1.
The argument applies at `p=2`, to arbitrary perfect residue fields and, by equality of
invariants under a surjection, to the pulled-back action of §6.1.

*Source for the invariant comparison:* Colmez, *Théorie d'Iwasawa des représentations de
de Rham d'un corps local*, §III.2, author-posted p. 24, on replacing `B_cris` by `B_max`.
Frobenius injectivity is supplied by §5.3 (Brinon, Theorem 1).

**Stable period lines and invertibility.** This section owns the classification and unit statements
for the concrete period rings, at the general base of the Conventions. Put `P₀=W(k̄)[1/p]`, the
completed maximal unramified constants inside `C_K`, and let P be its algebraic closure inside
`C_K`. Use the unique compatible Henselian lift of these algebraic constants into `B_dR⁺`.
For nonzero b in `B_dR` whose `ℚ_p`-line is `G_K`-stable, prove `b=a·t^i` for some integer i and
`a∈Pˣ`, algebraic over `P₀`. If b lies in `B_cris` or `B_st`, prove `a∈P₀ˣ`; in particular b
lies in `B_crisˣ`. These descriptions refer to a chosen period t only to state a presentation;
the stable-line and invertibility statements are intrinsic. Prove the classification, the fact
that every nonzero stable rational line in `B_cris` or `B_st` consists of units, and their
compatibility as one development on the same rings. Do not make a finite coefficient-field
choice part of the ring statement.

Use the first nonzero de Rham graded piece to determine i; apply the Tate–Sen character criterion
of §2.8 to the normalized degree-zero period and completed unramified descent of §2.5 to its
unramified factor. For the crystalline case, the tensor-embedding argument of Brinon–Conrad
Proposition 9.1.6 applies §5.4 over the finite extension `P₀(a)` and identifies the normalized factor
with a unit in the unramified constants.
For `B_st=B_cris[u]`, compare top polynomial coefficients under the Galois action; the same
classification and §5.5's logarithmic transcendence exclude positive u-degree for a stable
rational line. This gives the semistable unit statement without an independent classification
in a consumer. PadicHodgeTheory §3.1 imports this entire concrete package and retains the
abstract regular-period-ring/admissible-category theorem.

*Source:* Brinon–Conrad, Proposition 9.1.6 and proof, pp.131–132, and Proposition 9.2.11 and proof,
p.144, for the crystalline and semistable regularity/period-line arguments.

**Checks.** The stable line generated by t is not a unit line in `B_dR⁺`, which is why that plus
ring is excluded from the invertibility statement. In `B_cris` it is a unit line. An unramified
character may have a period in `P₀` not algebraic over K; the classification does not replace
`P₀` by the algebraic maximal unramified extension.

*Needs:* §§2.5, 2.8, 5.1–5.6, 6.1, 7.1; Mathlib fraction fields, invariants and finite-dimensional linear algebra.

### 7.3 Comparison-isomorphism predicates, implications and coefficient independence

**Period admissibility by the comparison map.** For any `ℚ_p`-vector space `V` with a linear action of `G_K`,
define the predicate with proposed Lean name `IsCrystalline V` to mean that the canonical algebraic map
`α_cris,V : B_cris⊗_{K₀}D_cris(V) → B_cris⊗_{ℚ_p}V`, `b⊗d↦b·d`, is an isomorphism.
There is no finite-dimensionality hypothesis in this definition, no chosen additional coefficient field parameter,
and no continuity hypothesis merely to form the predicate. The same definition applies to the pulled-back
period action and `Γ`-invariants of §6.1. Define potential crystallinity by crystallinity after restriction to
one finite extension of `K` (or its inverse-image subgroup in `Γ`). A stable lattice is called crystalline
when its rational representation is; this does not define an integral or torsion crystalline condition.

**Maximal-period criterion for crystallinity.** For every `K` of the Conventions and every
`ℚ_p`-vector space `V` with a linear `G_K`-action, prove that `IsCrystalline V` holds if and only if
`(B_max⊗_{ℚ_p}V)^{G_K}` spans `B_max⊗_{ℚ_p}V` over `B_max`. The same criterion holds for the
pulled-back period action of a group `Γ` surjecting onto `G_K` as in §6.1, with invariants under `Γ`.
The criterion uses the same algebraic comparison-isomorphism predicate over all these fields and actions.

For the forward implication, extend the comparison isomorphism along the equivariant ring embedding
`B_cris→B_max` of §5.2. The images of crystalline invariant periods are maximal invariant periods and
already span. Conversely, write each `1⊗v` as a finite `B_max`-linear combination of maximal invariant
periods. Apply `φ⊗1` to this equality. By §5.2, Frobenius commutes with the period action and factors
through `B_cris`, so both the transformed coefficients and transformed invariant periods belong to
the crystalline tensor expression. The left side remains `1⊗v`. Since `B_cris⊗_{ℚ_p}V→B_max⊗_{ℚ_p}V`
is injective, this gives the same equality in `B_cris⊗_{ℚ_p}V` and makes `α_cris,V` surjective.
Use §7.2 for its injectivity. For the pulled-back action the same argument applies since the image
of `Γ` on the period rings is the image of `G_K`, so the coefficient fixed fields are unchanged.

*Source for the maximal-period criterion:* Colmez, *Théorie d'Iwasawa des représentations de
de Rham d'un corps local*, §III.2, author-posted p. 24, for `φ(B_max)⊆B_cris⊆B_max`.
Use §7.2 for comparison-map injectivity and §5.3 (Brinon, Theorem 1) for Frobenius injectivity.

**Coefficient-field independence.** This definition both avoids restricting to coefficient fields finite-dimensional
over `ℚ_p` and avoids specifying a chosen coefficient field as part of the definition. For example it applies
directly to a finite-dimensional `ℚ̄_p`-representation, viewed as a `ℚ_p`-vector space. A commuting coefficient
action is inherited by `D_cris` and `α_cris`; its choice is not additional input to `IsCrystalline`.
No finite coefficient-field model or descent theorem is needed to state or apply the predicate.
As a separate scalar-extension theorem, for any fields `ℚ_p⊆E⊆E′` and `E`-linear action on `V`, identify
`D_cris(V⊗_E E′)=D_cris(V)⊗_E E′` by expanding in an algebraic `E`-basis of `E′`, and identify the comparison
maps under this extension. Faithful flatness gives crystallinity before extension if and only if it holds
after extension. Neither `E/ℚ_p` nor `E′/ℚ_p` must be finite; these fields are parameters of this theorem only.
For trivial `V=ℚ̄_p`, verify `D_cris(V)=K₀⊗_{ℚ_p}ℚ̄_p` and that `α_cris,V` is the tensor-associativity
isomorphism, although `V` is infinite-dimensional over `ℚ_p`. The zero representation also satisfies the predicate.

The algebraic injectivity argument above applies directly to `α_cris,V` for arbitrary `V`; it does not
invoke a regularity theorem whose hypotheses require continuity on a finite-dimensional subrepresentation.
Keep dimension bounds and dimension-equality characterizations restricted to finite-dimensional
`ℚ_p`-representations; for continuous ones prove that `IsCrystalline` is equivalent to
`dim_{K₀}D_cris(V)=dim_{ℚ_p}V`. Do not use Mathlib's finite-rank dimension formula on the underlying infinite-dimensional
`ℚ_p`-space of a nonzero `ℚ̄_p`-representation. Define semistability and the de Rham predicate in the same coefficient-independent way, by bijectivity of
`α_st,V:B_st⊗_{K₀}D_st(V)→B_st⊗_{ℚ_p}V` and
`α_dR,V:B_dR⊗_K D_dR(V)→B_dR⊗_{ℚ_p}V`, for every `ℚ_p`-vector space with a linear action.
Prove their dimension-equality characterizations separately on the finite-dimensional continuous domain;
these are theorems about the predicates, not their definitions. Extend the coefficient-independence
and scalar-extension contracts above to these two comparison maps as well. The invariant functors of Layer 6 use the period structures of Layers 3 and 5; the identities and comparison-map criteria are the outputs of this layer.

**Checks.**

- `V=ℚ_p(1)` has `D_cris` generated by `t⁻¹`, `φ=p⁻¹σ` and filtration jump `−1`. `D*_cris` is generated by `t`, `φ=pσ` and jump `+1`. The same underlying invariant convention cannot give both functors the same twist.
- For ramified `K`, `D_st` and `D_cris` are `K₀`-spaces while `D_dR` is a `K`-space; extending the filtration does not change the original scalar field of `D_st`.
- For trivial `V=ℚ̄_p`, all three comparison maps are tensor-associativity isomorphisms, and the implications apply directly without choosing a finite coefficient subfield or invoking a finite-rank dimension formula.
- Apply the implication targets over `K=Frac W(F̄_p)` and over `K=Frac W(𝔽_p(s)^perf)`; the latter does not embed in `ℂ_p`, but uses the same algebraic comparison proof on its native `C_K`.

**Crystalline, semistable and de Rham implications.** For every `K` of the Conventions and every `ℚ_p`-vector space `V` with a linear `G_K`-action, prove `crystalline_isSemistable`, `semistable_isDeRham` and `crystalline_isDeRham` for these comparison-isomorphism predicates. There is no finite-dimensionality, continuity, chosen coefficient-field or finite-degree coefficient hypothesis in these implications.

For the semistable-to-de Rham step construct `K⊗_{K₀}D_st(V)→D_dR(V)` using the injective map `K⊗_{K₀}B_st→B_dR`. Scalar-extend the semistable comparison isomorphism to `B_dR`; it factors through `α_dR,V`. The latter is injective by §7.2's algebraic invariant-basis argument, while the composite is surjective. Thus `α_dR,V` is an isomorphism, and faithful flatness over the field `K` identifies `K⊗_{K₀}D_st(V)` with `D_dR(V)`. Use the same factorization through `B_st` for crystalline-to-semistable, and through `B_dR` for the direct crystalline-to-de Rham statement. Prove agreement of the direct map and the composite. No dimension count is used. The maps respect every commuting coefficient action, and are natural under the scalar-extension and valued-embedding comparisons.

This section owns the general theorems. PadicHodgeTheory and FiniteFlatGroupsAndIntegralPadicHodgeTheory consume them, including finite-dimensional continuous and finite-`K` specializations. No finite residue field, local compactness, or embedding into `ℂ_p` is required. Retain §6.2’s algebraic identity `D_cris(V)=D_st(V)^(N_p=0)` for arbitrary V; dimension-equality characterizations remain separate finite-dimensional continuous corollaries.

*Source:* Fontaine, Représentations p-adiques semi-stables, §5.1.7, pp.157–158 (the period comparison implications at perfect-residue base); Brinon–Conrad, Proposition 9.1.9, p.133, and Lemmas 9.2.12–9.2.13, p.145, at arbitrary perfect residue field. The algebraic proof above uses the general period embeddings, injective comparison maps and scalar extension, rather than a dimension count.

*Needs:* §§5.2, 5.4–5.5, 6.1–6.2, 7.1–7.2; Mathlib algebraic scalar extension, bases and faithful flatness.

### 7.4 The fundamental exact sequence

Prove the `G_K`-equivariant fundamental exact sequence
`0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰ B_dR → 0`,
with the inclusion of constants followed by the crystalline-to-de Rham map modulo `B_dR^+`. The arrows are continuous additive `ℚ_p`-linear maps for the supplied subspace and quotient topologies. Exactness is asserted on these topological carriers as underlying `ℚ_p`-vector spaces; constructing continuous nonequivariant sections, connecting maps and arithmetic comparison contracts is the downstream consumer's work. The continuous-cohomology interface uses these additive maps, the jointly continuous `G_K`-actions and the consumer's sections; it requires no globally jointly continuous multiplication on `B_dR`.

Use §2.8's Tate–Sen calculation on the de Rham graded quotients and their completed inverse limit; use convergent PD expansions, Frobenius estimates, the logarithmic construction and the period-line regularity argument for the crystalline and semistable identities. Construct the fundamental-sequence surjectivity by lifting each filtered quotient as in Colmez–Fontaine, Proposition 1.3(iv)–(v), author version pp. 11–12, and pass to the union of `Fil⁻ʳ` for `r≥0`. All fields with the specified perfect residue field are covered, without reducing them to finite extensions of `ℚ_p`.

**Checks.**

- For `K=Frac W(𝔽_p(s)^perf)`, `B_cris` and `B_st` have fixed field `K₀=K` and both `B_dR^+` and `B_dR` have fixed field `K`. Substituting `ℚ_p` for those constants fails.
- The kernel of `B_cris^{φ=1}→B_dR/B_dR^+` is `ℚ_p`. Although `B_cris^{G_K}=K₀`, its Frobenius-fixed constants in this kernel are `ℚ_p`, not `K₀` for arbitrary `k`.
- For the trivial representation, `(B_dR^+⊗_{ℚ_p}ℚ_p)^{G_K}=K`, `D_cris=D_st=K₀` and `D_dR=K`, and each period comparison map is the identity after scalar extension. For ramified finite `K/ℚ_p`, the plus constants are all of `K`, not just `K₀`; `θ` restricts to the given inclusion `K→C_K`.
- For the Tate line `ℚ_p(n)`, the period is `t⁻ⁿ`, Frobenius is `p⁻ⁿσ`, and the filtration jump is `−n`. In degree zero the fixed-field statements agree with §2.8; the nonzero `log χ` class in degree one cannot be replaced by vanishing of all `C_K`-cohomology.

*Needs:* §§0.2, 2.8, 3.1–3.3, 4.3, 5.1–5.6, 7.1–7.2; PerfectoidTowers P9.0; Colmez–Fontaine Proposition 1.3(iv)–(v) as specified in §7.1 sources.

### 7.5 Frobenius eigenspaces of `B_cris^+` over an arbitrary field

**Plus eigenspaces without a base field — `crisPlusEigenspaces`.** Let `C`, `B_cris^+`, `φ`, `θ`, `t` and the Teichmüller logarithms be as in §5.7, for an arbitrary complete algebraically closed `C` with no base field chosen, `p=2` included. Prove:

1. `(B_cris^+)^{φ=1}=ℚ_p`;
2. `(B_cris^+)^{φ=p^{−m}}=0` for every integer `m≥1`;
3. the sequence `0→ℚ_p t→(B_cris^+)^{φ=p}→C→0`, whose maps are the inclusion and `θ`, is exact.

For 1, put `S=O_{C^♭}` and let `ξ=Σ_{j<p}[ε^{1/p}]^j`, which generates `ker θ`. Use the canonical `A_max` and `B_max^+=A_max[1/p]` of §5.2 with their Frobenius. Compute in their principal presentations for this `ξ`, given by `TauCeti.Perfectoid.AMax p ε` and `TauCeti.Perfectoid.BMaxPlus p ε` at Tau Ceti revision `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The Lean declarations from the principal constructions used in this proof describe the corresponding operations and identities on the canonical rings via the presentation equivalences of §§4.3 and 5.2. In particular, `TauCeti.Perfectoid.bMaxPlusFrobeniusEqLocusEquiv` identifies `(B_cris^+)^{φ=1}` with `(B_max^+)^{φ=1}` by a ring isomorphism fixing `ℚ_p`, and `p`-torsion-freeness of `A_max` reduces the claim to `A_max^{φ=1}=ℤ_p`. The reduction of `ξ` in `S` is `ξ̄=(ε^{1/p}−1)^{p−1}`, with `0<|ξ̄|<1`; it is a nonzerodivisor, so `TauCeti.Perfectoid.AMaxPre.adjoinRootEquiv` presents `W(S)[ξ/p]` as `W(S)[X]/(pX−ξ)`, and `A_max/p≅(S/ξ̄)[X]` with `X=ξ/p`. Writing `φ(ξ)=ξ^p+pc` with `c∈W(S)`, `φ(X)=c+ξ^{p−1}X` and `ξ=pX`, so Frobenius modulo `p` sends `Σ_k a_kX^k` to the constant `Σ_k a_k^p c̄^k`. A `φ`-fixed `y∈A_max` therefore reduces to a constant `a∈S/ξ̄` with `a^p=a`, and `a∈𝔽_p`: if a lift `ã` has `|ã|<1`, then `ã(ã^{p−1}−1)∈ξ̄S` gives `a=0`; otherwise `ã=b(1+w)` with `b∈𝔽_p^×` and `w∈m_{C^♭}`, and `(1+w)^{p−1}−1=w·v` with `v` a unit gives `w∈ξ̄S`. Subtracting an integer, dividing by `p` and repeating, `p`-adic separatedness gives `y∈ℤ_p`.

For 2, if `y∈A_cris` satisfies `y=p^mφ(y)`, then `y=p^my_1` with `y_1=p^mφ(y_1)` by `p`-torsion-freeness (§4.3), so `y` lies in every `p^{mk}A_cris` and vanishes by separatedness; an element of `B_cris^+` reduces to this after multiplication by a power of `p`.

For 3, `t≠0` (§4.3), and `φ(t)=pt` and `θ(t)=0` (§5.7), so `ℚ_p t` lies in the kernel of `θ` on `(B_cris^+)^{φ=p}`. For surjectivity let `c∈C`, take `N` with `|p^Nc|<|p|^{1/(p−1)}`, so that `w=exp(p^Nc)∈1+m_C` has `log w=p^Nc`; take `z` with `z^{p^N}=w`, which lies in `1+m_C` because its residue `z̄` satisfies `z̄^{p^N}=1`, and has `log z=c`; and take `x∈1+m_{C^♭}` with `x^♯=z`, given by a compatible system of `p`-power roots of `z`. Then `log[x]∈(B_cris^+)^{φ=p}` and `θ(log[x])=c` by §5.7.

**Exactness at the middle term — `crisPlusTateKernel`.** Every `y∈(B_cris^+)^{φ=p}` with `θ(y)=0` lies in `ℚ_p t`. Keep `S`, `ξ`, `A_max` and `X=ξ/p` from the proof of 1. Write `ι:B_cris^+→B_max^+` for Tau Ceti's `TauCeti.Perfectoid.toBMaxPlus` and `ψ:B_max^+→B_cris^+` for its `TauCeti.Perfectoid.frobeniusToBCrisPlus`, so that `ψ∘ι=φ` and `ι∘φ=φ∘ι`, and `θ_max:A_max→O_C` for `TauCeti.Perfectoid.AMax.theta`. Write `θ_max^+:B_max^+→C` for its rationalization. On `A_cris`, `θ_max` composed with the integral comparison agrees with `θ_cris`: the maps agree on `W(S)`, then on its divided-power envelope by torsion-freeness of `O_C`, and on the completion by continuity. Rationalizing gives `θ_max^+∘ι=θ`. In computations inside `A_max`, abbreviate `θ_max` to `θ`. Choose compatible `p`-power roots of `p`; they define `ϖ∈S` with `|ϖ|=|p|` and `θ([ϖ])=p`. Put `x=[ϖ]/p`. Since `[ϖ]−p` is a primitive element of `ker θ`, it generates `ker θ` (PerfectoidSpaces §P1.18), so `[ϖ]−p=κξ` with `κ` a unit of `W(S)`; hence `x=1+κX` lies in `A_max`, `A_max/p=(S/ϖ)[x]`, `θ(x)=1` and `φ(x)=p^{p−1}x^p`. Let `L` be the `ℤ_p`-module of all `y∈A_max` with `φ(y)=py` and `θ(y)=0`. It is `p`-adically closed, and `py∈L` implies `y∈L`, so `L/pL` embeds in `(S/ϖ)[x]`. Let `y∈L` have reduction `Σ_k a_kx^k` and write `y=Σ_k[ã_k]x^k+pz` with lifts `ã_k∈S` and `z∈A_max`. Then `py=φ(y)=Σ_k[ã_k^p]p^{(p−1)k}x^{pk}+pφ(z)`, so `[ã_0^p]∈pA_max`, that is `ã_0^p=ϖb` with `b∈S`, and `[ã_0^p]=px[b]`. Dividing by `p` and reducing modulo `p`, where `φ(z)` reduces to a constant `c`, gives `Σ_k a_kx^k=c+b̄x` for odd `p` and `c+b̄x+a_1²x²` for `p=2`. The isomorphism `S/ϖ≃O_C/p` induced by `a↦a^♯ mod p` identifies `θ mod p` with evaluation at `x=1`. Since `θ(y)=0`, this polynomial therefore vanishes at `x=1`: `a_0=−a_1` for odd `p` and `a_0=a_1+a_1²` for `p=2`, so the reduction of `y` is determined by `a_1=b̄`. For odd `p` this reads `ã_0^p+ϖã_0∈ϖ²S`. Comparing absolute values, either `ã_0∈ϖS`, or `|ã_0|^{p−1}=|ϖ|` and `ã_0^{p−1}+ϖ∈ϖ²ã_0^{−1}S`; two solutions `ã_0`, `ã_0′` of the second kind have `(ã_0′/ã_0)^{p−1}≡1` modulo `ϖã_0^{−1}S`, hence `ã_0′≡ζã_0` modulo `ϖ` for some `ζ∈𝔽_p^×`. For `p=2`, a lift `α` of `a_1` satisfies `α⁴+α²+ϖα∈ϖ²S`; either `α∈ϖS`, or `α=1+β` with `|β|²=|ϖ|` and `β²(1+β)+ϖ∈ϖ²S`, and two such `β` are congruent modulo `ϖ`. In both cases the reduction of `y` takes at most `p` values. So `L/pL` has at most `p` elements, and since `L` is `p`-adically complete and separated, `L=ℤ_pℓ` for one `ℓ∈L`. The image of `t` in `A_max` lies in `L`, and `ψ(ι(t))=φ(t)=pt≠0`, so `ι(t)≠0` and `L⊆ℚ_p ι(t)`. For `y` as in the statement, `p^kι(y)` lies in `L` for some `k`, so `ι(y−at)=0` for some `a∈ℚ_p`, and then `p(y−at)=φ(y−at)=ψ(ι(y−at))=0`.

VectorBundlesAndIsocrystals, *The fundamental untilt sequence and degree-one divisors*, states the sequence `0→O→O(1)→O_{S^♯}→0` of sheaves on the Fargues–Fontaine curve of a perfectoid base. Its carrier is not `B_cris^+` and that roadmap comes later in the order of suppliers, so the statements on `B_cris^+` are owned here.

*Needs:* §§4.3, 5.2, 5.7; PerfectoidSpaces §§P1.17–P1.18; Tau Ceti `PreTilt.ker_fontaineTheta_eq_span_xi`, `TauCeti.Perfectoid.bMaxPlusFrobeniusEqLocusEquiv`, `TauCeti.Perfectoid.AMaxPre.adjoinRootEquiv`, `TauCeti.Perfectoid.AMax.frobenius_xiDivP_of_eq`, `TauCeti.Perfectoid.AMax.isSMulRegular_natCast`, `TauCeti.Perfectoid.AMax.instIsAdicComplete`, `TauCeti.Perfectoid.AMax.theta`, `TauCeti.Perfectoid.toBMaxPlus`, `TauCeti.Perfectoid.frobeniusToBCrisPlus_toBMaxPlus`, `TauCeti.Perfectoid.frobenius_toBMaxPlus`, `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `NormedSpace.log_pow_of_norm_sub_one_lt_one`; Mathlib `NormedSpace.exp` and `NormedSpace.log`.

**Checks.**

- `(B_cris^+)^{φ=1}` is `ℚ_p`, not the constants `C̆=W(k_C)[1/p]` of §5.7: `φ` acts on `C̆` as `σ`, whose fixed points in `W(k_C)` are `ℤ_p` (Tau Ceti `TauCeti.WittVector.range_padicConstants`), and `C̆≠ℚ_p` because `k_C` is algebraically closed.
- Statement 2 needs `m≥1`, since `1` is `φ`-fixed; and the sign of the exponent matters, since `t∈(B_cris^+)^{φ=p}` is nonzero.
- `θ` on `(B_cris^+)^{φ=p}` is neither injective nor zero: `θ(t)=0` with `t≠0`, while for odd `p` and `x∈1+m_{C^♭}` with `x^♯=1+p`, `θ(log[x])=log(1+p)=p−p²/2+p³/3−⋯` has valuation one.
- At `p=2` the exponential converges only on `|y|<|2|`, so for `c=1` the surjectivity route needs `N≥2`: `|2·1|=|2|` is not below `|2|`.

## Scope and ownership

PadicPeriodRings owns the completed algebraic closure and its Galois action, Ax–Sen–Tate, trace estimates and Tate–Sen cohomology (Layers 1–2); the canonical field de Rham, crystalline, maximal and semistable rings, their topology and structure maps (Layers 3–5); the concrete algebraic invariant functors and natural comparison maps (Layer 6); and their fixed fields, regularity, dimension bounds, rational comparison-map predicates, crystalline⇒semistable⇒de Rham and underlying fundamental sequence (Layer 7). Every field-period construction and theorem uses the general perfect-residue base. Finite `K/ℚ_p` specializations and all specified embeddings into ℂ_p use these same carriers and their comparison maps. Layer 0 supplies the cochain preliminaries and records the consumed ramification contracts.

The boundary with **PadicHodgeTheory** is as follows. Its §3.1 owns the abstract regular-period-ring theorem for general F,G,B and the exact tensor-category theory of B-admissible representations. The concrete fixed-field and injectivity statements here are proved from the period constructions and Tate–Sen estimates, without depending on that abstract theorem. PadicHodgeTheory §§3.2–3.6 uses the supplied D_cris, D_st and D_dR, rational predicates and comparison maps: it adds filtered exactness on admissible objects, Hodge–Tate descent, labelled weights, induction and base-change dictionaries, and the stated classification comparisons. Its Layer 0 adds relative perfectoid-affinoid periods, stronger integral presentations and additional logarithmic/graded results; the field semistable tensor embedding and its logarithmic-transcendence proof are supplied by §5.5 here. It does not construct second field period rings or invariant functors. Its filtered (φ,N)-module carrier, weak admissibility and Colmez–Fontaine equivalence are supplied by PadicLocalLanglandsForGL2Qp §0.2; neither this roadmap nor PadicHodgeTheory introduces a second such carrier.

**RamificationOfCompleteDiscretelyValuedFields** owns the perfect-residue lower and upper ramification filtrations, different, Herbrand theory, Hasse–Arf, proalgebraic unit groups and norm-kernel components, and completed maximal unramified comparison, recorded in §0.3. **ClassFieldTheory** Layer 7 owns unit-filtration reciprocity over nonarchimedean local fields, consumed in §1.3. On this substrate §1.3 owns the finite-isogeny fundamental group of the proalgebraic unit group, geometric reciprocity over algebraically closed residue fields and eventual upper-break spacing; §2.3 records its base-change comparison; §§2.2, 2.4–2.8 own the trace and Tate–Sen consequences.

**DerivedModuleAlgebra** owns module derived tensor, limits and completion. Layer 4 constructs the ordinary principal period envelope for O_C, its presentation, completion, theta and universal property. General-ideal envelopes, envelopes over arbitrary p-adically complete rings, and derived or PD-filtered comparisons belong to **DerivedDeRhamCohomology** and the geometric consumers. DerivedDeRhamCohomology §PD.7 identifies its general envelope at O_C with this Layer 4 object by the universal properties, preserving the presentation, completion and theta; its §§5.11–5.15 use that object for derived comparisons.

**FiniteFlatGroupsAndIntegralPadicHodgeTheory** §§R07.P2–R07.P5 and R07.3.0 supply the arithmetic realization interfaces on these rings and invariant functors over the general base; §R07.P5a owns integral and torsion coefficient predicates. **NoncommutativeAndEquivariantIwasawa** §F.6 owns additional fundamental sequences, continuous nonequivariant sections and boundary maps built on §7.4 over the general base; R07.P3 specializes that package to Tate modules of p-divisible groups. These continuous-cohomology interfaces use the supplied additive topologies, continuous additive maps and jointly continuous Galois actions; the de Rham multiplicative interface is §3.2's separately continuous multiplication with joint continuity on fixed filtration stages.

Geometric crystalline and derived de Rham comparisons, Raynaud and abelian-variety realizations and Selmer conditions belong to CrystallineCohomology, DerivedDeRhamCohomology, NeronModelsAndSemistableAbelianVarieties, ArithmeticGaloisRepresentations, ArithmeticGaloisDuality and SelmerIwasawaCohomology. They import the appropriate sections of Layers 0–7 rather than building period carriers or functors again.

§§5.7 and 7.5 own the plus crystalline and logarithmic rings, `θ_0`, the Teichmüller logarithms and the Frobenius eigenspaces of `B_cris^+` over an arbitrary complete algebraically closed `C` with no base field; ProetaleCohomologyOfPAdicCurvesAndTowers §§1.2–1.4 and 3.2–3.3 use them for its period spaces over such `C`.

## Exact supplier contracts

| Supplier | Exact interface consumed |
| --- | --- |
| Mathlib, pinned at `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` | PadicAlgCl, PadicComplex, PadicComplexInt, spectralNorm, `spectralNorm_eq_of_equiv` (`Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`), the isometry of `ℚ_p`-automorphisms for the spectral norm, completion maps, algebraic closures and the Krull topology, cyclotomicCharacter and continuousCohomology; PreTilt, WittVector and Fontaine's `θ`; BDeRhamPlus and BDeRham as defined in [Mathlib/RingTheory/Perfectoid/BDeRham.lean](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/RingTheory/Perfectoid/BDeRham.lean); localization, AdicCompletion, divided powers and DividedPowerAlgebra. The period topology, discrete valuation structure and comparisons are targets here. |
| Tau Ceti, pinned at `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` | TauCeti.ContCohomology's explicit continuous cocycles, principal cocycles, invariants, restriction and inflation; its `explicitInfRes_exact` and `explicitInfl1_injective` in TauCeti.RepresentationTheory.Homological.ContCohomology.Inflation.Basic. Consume these with their topological coefficient and quotient-action hypotheses. The profinite integers `TauCeti.zHat` with `TauCeti.zHat.gen`, `TauCeti.zHat.denseRange_ofInt`, `TauCeti.zHat.lift` and `TauCeti.zHat.continuous_lift` (TauCeti.Topology.Algebra.Group.Profinite.ZHat.Basic) for §0.1. The lifting lemma `TauCeti.exists_continuous_lift` (TauCeti.Topology.Discrete): a continuous map from any topological space into a discrete space lifts continuously along any surjection onto that space; §0.1 applies it to cochains `Gⁱ → C/p^mC`. The lower filtration `TauCeti.IsLocalRing.ramificationGroup` and its real reindexing `TauCeti.IsLocalRing.ramificationGroupReal` of a group acting on a local ring (TauCeti.RingTheory.LocalRing.RamificationGroup.Basic): the carrier of the RamificationOfCompleteDiscretelyValuedFields contract recorded in §0.3, and in degree 0 the inertia set of §0.5. For nonarchimedean local fields, the Herbrand functions `TauCeti.LocalFieldsRamification.herbrand` and `TauCeti.LocalFieldsRamification.inverseHerbrand`, the upper numbering `TauCeti.LocalFieldsRamification.upperRamificationGroup` with its quotient compatibility `TauCeti.LocalFieldsRamification.map_restrictNormalHom_upperRamificationGroup`, and the local Artin maps `TauCeti.ClassFieldTheory.localArtinMap` and `TauCeti.ClassFieldTheory.artinMap` with `TauCeti.ClassFieldTheory.artinMap_restrict`, `TauCeti.ClassFieldTheory.denseRange_artinMap` and `TauCeti.ClassFieldTheory.continuous_artinMap`: the declarations on which the reciprocity consumed in §1.3 is stated. |
| Tau Ceti, pinned at `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` | For a perfect ring `S` of characteristic `p`: `TauCeti.periodPDEnvelopeCompletion.wittFrobenius` with its continuity `continuous_wittFrobenius` and the divided-power property `isDPMorphism_wittFrobenius` of the Witt Frobenius on the uncompleted envelope (namespace `TauCeti.periodPDEnvelope`), the logarithm `TauCeti.periodPDEnvelopeCompletion.logOneAdd` with its `map_logOneAdd`, `logOneAdd_add_add_mul` and `logOneAdd_eq_nsmul`, and `TauCeti.Perfectoid.cyclotomicLogarithm_eq_logOneAdd` and `TauCeti.Perfectoid.wittFrobenius_cyclotomicLogarithm`, and `PreTilt.residue` with `TauCeti.WittVector.map_residue_cyclotomicXi_eq_natCast`, consumed in §5.7; for a complete ultrametric normed field, `NormedSpace.log_pow_of_norm_sub_one_lt_one` (`log(x^n)=n·log x` when `‖x−1‖<1`), consumed in §§5.7 and 7.5; for a complete ultrametric normed `ℚ_p`-algebra and `‖x‖<|p|^{1/(p−1)}`, `TauCeti.norm_exp_sub_one_of_norm_lt` (`‖exp x−1‖=‖x‖`) and `TauCeti.log_exp_of_norm_lt` (`log(exp x)=x`), consumed in §7.5; `TauCeti.Perfectoid.AMax` and `TauCeti.Perfectoid.BMaxPlus` with `TauCeti.Perfectoid.AMaxPre.adjoinRootEquiv`, `TauCeti.Perfectoid.AMax.frobenius_xiDivP_of_eq`, `TauCeti.Perfectoid.AMax.isSMulRegular_natCast` and `TauCeti.Perfectoid.AMax.instIsAdicComplete`, the Frobenius-fixed comparison `TauCeti.Perfectoid.bMaxPlusFrobeniusEqLocusEquiv`, the comparison `TauCeti.Perfectoid.toBMaxPlus` with `TauCeti.Perfectoid.frobeniusToBCrisPlus_toBMaxPlus` and `TauCeti.Perfectoid.frobenius_toBMaxPlus`, `TauCeti.Perfectoid.AMax.theta`, and `PreTilt.ker_fontaineTheta_eq_span_xi` for a complete perfectoid field, consumed in §7.5. |
| ProfiniteCohomology | Layers 3 and 5: canonical continuous-cohomology comparison and the low-degree restriction/inflation API. These supply the continuous cocycle vocabulary of §0. |
| ProfiniteArithmetic (completed) | Provenance of the pinned profinite-integer carrier `TauCeti.zHat` and its generator, density and continuous-lift API listed in the Tau Ceti row; §0.1 consumes exactly these declarations. |
| LocalFieldsRamification | On nonarchimedean local fields (finite residue field): Layer 2's Hasse–Arf for finite abelian extensions, and Tau Ceti's declarations listed under its *Exact supplier contracts*: the maximal unramified extension, the lower and upper ramification groups, Herbrand functions, normal-quotient compatibility, the norm on the unit filtration with its Herbrand shift, and the different; §§1.2–1.3 consume these for finite extensions of `ℚ_p`. |
| RamificationOfCompleteDiscretelyValuedFields | On every field complete for a discrete valuation with perfect residue field, in both characteristics, the perfect-residue Herbrand contract: §3a.1 integer rings, the lower filtration on the pinned `TauCeti.IsLocalRing.ramificationGroup`, the lower index and the different formula; §3a.2 Herbrand functions, upper numbering, subgroup and normal-quotient compatibility and tower transitivity, agreeing with the pinned Herbrand declarations on local fields; §3a.3 Hasse–Arf for abelian extensions, and the proalgebraic unit group `U_F` of a field `F` with algebraically closed residue field, with its principal-unit subgroups, norm-kernel components and `H^ab ≅ π₀(ker N_{E/F})`; §4a.1 the absolute upper filtration with its finite-level surjections, inertia and wild inertia; §4a.2 the transition functions `ψ_{L/K}` of finite separable extensions and the open-subgroup identity; §4a.3 the completed maximal unramified base change and its inertia comparison. Section 0.3 records the part of this contract used here; §§1.3, 2.2–2.5 consume it. |
| ClassFieldTheory | Layer 6: finite local reciprocity, `localArtinMap` and `normResidue`. Layer 7: the absolute local Artin map with its restriction, dense-image and continuity statements, on the pinned declarations listed in the Tau Ceti row, for nonarchimedean local fields; and its unit-filtration reciprocity (`normResidue_map_unitFiltration`): for every finite abelian extension of nonarchimedean local fields, in either characteristic, and every integer `n ≥ 0`, the Artin map carries `U_F^n` onto the upper ramification group `Gal(L/F)^n`, and the image of `U_F^n` under the absolute Artin map is the image in `G_F^ab` of the absolute upper group `G_F^n`. Section 1.3 records the part of this used here. The geometric reciprocity map with domain `π₁(U_F)` over algebraically closed residue fields is the target of §1.3, with comparison in §2.3. |
| LocalGaloisGroups | Layer 5: the local cyclotomic character and its agreement with Mathlib's character. |
| PerfectoidSpaces | §§P1.6, P1.10–P1.11, P1.16–P1.18: functorial tilting, perfectoid complete algebraically closed fields, Witt vectors, primitive degree-one kernels and comparison of `θ` with Mathlib; §P1.31 the completed cyclotomic field; §§P3.7, P3.12 finite perfectoid extensions and almost finite étale integral closure. |
| PerfectoidTowers | P9.0: **Continuous cochains into an inverse limit** and **Comparison with the canonical carrier for compact coefficients**, for profinite groups. Use all degrees and jointly continuous actions, with quotient topology for topological statements and underlying modules for derived statements. These two targets have a single owner there; lifting continuous cochains along surjections onto discrete quotients is the pinned `TauCeti.exists_continuous_lift` of the Tau Ceti row, not a target of P9.0. |
| EtaleCohomologyFoundations | §F.4.0: a stable lattice in a finite-dimensional continuous `ℚ_p`-representation of a compact group, used in the rational-coefficient procyclic calculation of §0.1. |
| DerivedModuleAlgebra | §0.DP.3: PD.augmentation, PD.augmentationIdeal, their positive-degree generators and augmentation-ideal API, consumed in Layer 4. The Exact supplier contracts list Tau Ceti's `TauCeti.ModuleTower.lim`, `TauCeti.ModuleTower.limOne`, `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler` and the six-term exact sequence in `TauCeti.Algebra.Category.ModuleCat.Tower.Exact`, with the Milnor sequence of `TauCeti.ComplexTower` under its stated hypotheses. These implemented APIs supply the lattice quotient towers of §0.1 and inverse-limit exactness in §2.5. Section 1.1 supplies DerivedDeRham.derivedLimit and `derivedLimit_milnor`; §§1.2–1.5 supply module derived completeness and completion when expressing these towers in the derived category, with the stated finite-generation and ordinary-quotient hypotheses. Module derived tensor is its §§0.1–0.3 contract; no sheaf or geometric derived completion is constructed here. |

## References

- Pierre Colmez, [Les nombres algébriques sont denses dans B_dR^+](https://www.numdam.org/item/AST_1994__223__103_0/), *Périodes p-adiques*, Astérisque 223 (1994), pp. 103–111, Theorem 1(iii).
- Pierre Colmez, [Une construction de B_dR^+](https://www.numdam.org/item/RSMUP_2012__128__109_0/), Rendiconti del Seminario Matematico della Università di Padova 128 (2012), pp. 109–130, Proposition 3.6 and Theorem 3.1(iii).
- Pierre Colmez and Wiesława Nizioł, *On the cohomology of p-adic analytic spaces, II: The C_st-conjecture*, Duke Mathematical Journal 174 (2025), 2203–2301. Proposition 2.13(ii) is on p. 11 of the [author manuscript](https://webusers.imj-prg.fr/~wieslawa.niziol/CN5.pdf) dated 24 November 2024.

- Olivier Brinon, [On the injectivity of Frobenius on p-adic period rings](https://doi.org/10.1090/proc/15646), Proceedings of the American Mathematical Society 150 (2022), 75–78; locators use the [HAL manuscript](https://hal.science/hal-03138049v1/file/Frobenius.pdf), dated 10 February 2021: Lemmas 1–3 and Proposition 1, pp. 1–2; Theorem 1, p. 2.
- Pierre Colmez, [Espaces de Banach de dimension finie](https://webusers.imj-prg.fr/~pierre.colmez/jussieucorps.pdf); locators use the author-posted copy, §8.4, p. 60, and §8.5, pp. 61–62, especially Remark 8.13 and Proposition 8.14.
- Pierre Colmez, [Théorie d'Iwasawa des représentations de de Rham d'un corps local](https://webusers.imj-prg.fr/~pierre.colmez/iwasawa-deRham.pdf); locators use the author-posted copy, §III.2, pp. 24–25.
- Olivier Brinon and Brian Conrad, [CMI summer school notes on p-adic Hodge theory](https://math.stanford.edu/~conrad/papers/notes.pdf), 2009; locators use printed pagination.
- Jean-Marc Fontaine and Yi Ouyang, [Theory of p-adic Galois representations](http://staff.ustc.edu.cn/~yiouyang/galoisrep.pdf); locators use printed pagination.
- Jean-Marc Fontaine, [Le corps des périodes p-adiques](https://www.numdam.org/item/AST_1994__223__59_0.pdf), Astérisque 223 (1994), 59–101.
- Jean-Marc Fontaine, [Représentations p-adiques semi-stables](https://www.numdam.org/item/AST_1994__223__113_0.pdf), Astérisque 223 (1994), 113–184.
- Pierre Colmez and Jean-Marc Fontaine, Construction des représentations p-adiques semi-stables, Inventiones Mathematicae 140 (2000), 1–43; locators use the [author-posted version](https://webusers.imj-prg.fr/~pierre.colmez/CF.pdf), where Proposition 1.3(iv)–(v) is on pp. 11–12.
- James Ax, Zeros of polynomials over local fields — the Galois action, Journal of Algebra 15 (1970), 417–428.
- Jakob Stix, [A course on finite flat group schemes and p-divisible groups](https://www.math.uni-frankfurt.de/~stix/skripte/STIXfinflatGrpschemes20120918.pdf), 2012, Theorem 88.
- John Tate, `p`-divisible groups, Proceedings of a Conference on Local Fields, Springer (1967), 158–183.
- Karl Rubin, [Euler Systems](https://swc-math.github.io/notes/files/99RubinES.pdf), 1999 draft, Appendix B; both printed and PDF pagination are given in §0.
- Jürgen Neukirch, Alexander Schmidt and Kay Wingberg, Cohomology of Number Fields, second edition, Springer (2008).
- Jean-Pierre Serre, [Sur les corps locaux à corps résiduel algébriquement clos](https://numdam.org/articles/10.24033/bsmf.1562/), Bulletin de la Société Mathématique de France 89 (1961), 105–154.
- Jean-Pierre Serre, Local Fields, Springer (1979): I §7, III §§3 and 6, IV §§1–4, V §§3 and 6, XV §2.
- [Stacks Project, Divided power envelope, §60.2](https://stacks.math.columbia.edu/tag/07H7).
- Bhargav Bhatt, [p-adic derived de Rham cohomology](https://arxiv.org/abs/1204.6560v1), arXiv:1204.6560v1 (2012), §9; Proposition 9.9 is on p. 35 of this version.
- Bhargav Bhatt, Matthew Morrow and Peter Scholze, [Integral p-adic Hodge theory](https://arxiv.org/abs/1602.03148v3), arXiv:1602.03148v3 (2019), §3.3; Definition 3.22(i) is on p. 27 of this version.
