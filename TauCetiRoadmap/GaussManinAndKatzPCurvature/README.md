# Roadmap: Algebraic Gauss–Manin connections, the Cartier isomorphism, and Katz's `p`-curvature formula

**Summary.** This roadmap constructs algebraic Gauss–Manin connections, their Hodge and conjugate
filtrations, and the Kodaira–Spencer description of the graded Higgs field. Its headline theorem
identifies graded conjugate `p`-curvature with the **negative Frobenius pullback of that Higgs
field** under the Cartier isomorphism: `T` is an `𝔽_p`-scheme, `S → T` is smooth, and `X → S` is
proper smooth with finite locally free Hodge cohomology compatible with every base change, and
with its Hodge-to-de Rham spectral sequence degenerating at `E_1`. These are the `(LFBS)` and
`(HdR)` hypotheses defined below. Further targets
give Hasse–Witt operations, de Rham `F`-zips, equivariant refinements and vanishing-order bounds for
Picard–Fuchs equations.

The closest interfaces are *DerivedDeRhamCohomology* (ordinary affine de Rham and Cartier),
*CrystallineCohomology* (affine connection carriers), *PCurvature* (`p`-curvature and Cartier
descent), and *ComplexComparisonPartII* (proper coherent GAGA and the shared characteristic-zero
Gauss–Manin interface for its relative comparisons). Exact contracts and ownership are listed after
the specification.

Layer 0 gives the scheme realization, exterior complexes, Koszul filtration and derivation calculus.
Layer 1 globalizes the connection and `p`-curvature interfaces. Layers 2–4 construct
Frobenius/Cartier, relative cohomology and Gauss–Manin, then the degeneration, nilpotence and
`F`-zip results. Layer 5 proves Katz's comparison and its arithmetic consequences. Degeneration
assumptions are per statement; the construction of Gauss–Manin and the general conjugate nilpotence
theorem do not assume them.

## Conventions

Every definition and theorem in this roadmap uses the following fixed conventions.

1. **Cohomological grading and shifts.** All complexes `K^•` are cohomologically indexed (`d^q : K^q
   → K^{q+1}`), concentrated in degrees `q ≥ 0` unless shifted. For `r ∈ ℤ`, the shifted complex
   `K^•[r]` has degree-`q` term `K^{q+r}` and differential `(−1)^r d^{q+r}`.
2. **Strict graded commutativity (including `p = 2`).** Every exterior algebra and algebraic de Rham
   complex `Ω^•_{B/A}` is **strictly graded commutative**: for homogeneous elements `ω ∈ Ω^i_{B/A}`
   and `η ∈ Ω^j_{B/A}`,
   `ω ∧ η = (−1)^{ij} η ∧ ω, and ω ∧ ω = 0 whenever i is odd.`
   In characteristic `p = 2`, graded commutativity does not force the square of a `1`-form to
   vanish. Strict alternation is part of the exterior-algebra universal property used here ([SP, Tag
   0FKF]); a square-zero graded differential alone does not imply it. The inverse Cartier map must
   respect these exterior relations. Every DGA interface of §0.1 and §2.2 imposes `ω ∧ ω = 0` for
   odd-degree `ω` as an axiom; it is not deduced from `ω ∧ ω = −ω ∧ ω` after inverting `2`.
3. **Left differential-form factor and Koszul signs.**
   * Connections place the `1`-form factor **on the left**: `∇ : ℰ → Ω^1_{S/T} ⊗_{𝒪_S} ℰ`, with
     Leibniz rule `∇(f e) = df ⊗ e + f ∇(e)`.
   * The `q`-th exterior extension `∇_q : Ω^q_{S/T} ⊗_{𝒪_S} ℰ → Ω^{q+1}_{S/T} ⊗_{𝒪_S} ℰ` is given by
     `∇_q(ω ⊗ e) = dω ⊗ e + (−1)^q ω ∧ ∇(e)` ([KO68, (2)], [Kat70, (1.0.2)]).
   * A local section `e` of `ℰ` is **horizontal** if `∇(e) = 0`; an `𝒪_S`-submodule `ℱ ⊆ ℰ` is
     **horizontal** if `∇(ℱ) ⊆ Ω^1_{S/T} ⊗_{𝒪_S} ℱ`.
   * Define the Koszul filtration degreewise by `K^r Ω^n_{X/T}:= Im(π^*Ω^r_{S/T}⊗_{𝒪_X}Ω^{n−r}_{X/T}
     → Ω^n_{X/T})` for `0≤ r≤ n`, with `K^r Ω^n=Ω^n` for `r≤0` and `0` for `r>n`. Base forms are
     placed on the left. Its graded complex is
     `gr^r_K Ω^•_{X/T} ≃ π^{−1}Ω^r_{S/T}⊗_{π^{−1}𝒪_S}Ω^•_{X/S}[−r].`
     Its degree-`n` term identifies with `π^*Ω^r_{S/T}⊗_{𝒪_X}Ω^{n−r}_{X/S}` and its differential is
     `(−1)^r(id⊗ d_{X/S})` in the inverse-image-module expression. The shift is taken once. On the
     displayed `𝒪_X`-module tensors, use the differential induced by this identification,
     equivalently the canonical relative connection on `π^*Ω^r_{S/T}` ([KO68, (6)], [Kat72,
     (1.4.0.2)], [SP, Tag 0FMK]).
   * Dualizing a short exact sequence `0 → 𝒢 → ℋ → ℱ → 0` of finite locally free `𝒪_X`-modules
     multiplies its Yoneda class under `Ext^1_{𝒪_X}(ℱ, 𝒢) ≃ Ext^1_{𝒪_X}(𝒢^∨, ℱ^∨)` by **`−1`**
     ([Kat72, Proposition 1.2.1.12]).
4. **Decreasing Hodge and conjugate filtrations.** For a morphism `π : X → S`, write `ℋ^m_{dR}(X/S)
   := ℝ^m π_*Ω^•_{X/S}`.
   * The **Hodge filtration** is the decreasing filtration defined by stupid truncation `Ω^{≥
     i}_{X/S}`:
     `F^i_{Hdg} ℋ^m_{dR}(X/S) := Im(ℝ^m π_*Ω^{≥ i}_{X/S} → ℝ^m π_*Ω^•_{X/S})`
     for `i ∈ ℤ` (with `Ω^{≥ i}_{X/S} = Ω^•_{X/S}` for `i ≤ 0`).
   * When `S` has prime characteristic `p > 0` and `π : X → S` is smooth and qcqs, the **conjugate
     filtration** is the decreasing filtration defined by canonical truncation `τ_{≤ m − i}` on
     `F_{X/S,*}Ω^•_{X/S}` ([Kat72, §2.2.2, §2.3], [Ren26, §2.2]):
     `F^i_{conj} ℋ^m_{dR}(X/S) := Im(ℝ^m π^{(p)}_*(τ_{≤ m − i}(F_{X/S,*}Ω^•_{X/S})) → ℝ^m
     π^{(p)}_*(F_{X/S,*}Ω^•_{X/S}) ≃ ℋ^m_{dR}(X/S)),`
     satisfying `F^i_{conj} = ℋ^m_{dR}(X/S)` for `i ≤ 0` and `F^i_{conj} = 0` for `i ≥ m + 1`. Its
     `i`-th graded piece corresponds to bidegree `(i, m − i)` in `conjE_2^{a, b} = R^a
     π^{(p)}_*ℋ^b(F_{X/S,*}Ω^•_{X/S})`.
5. **Named per-statement hypotheses (never assumed globally).** For a morphism `π : X → S`:
   * **`(LFBS)` (Local freeness and base change of Hodge cohomology):** For all integers `a, b ≥ 0`,
     the Hodge cohomology sheaf `R^a π_*Ω^b_{X/S}` is a finite locally free `𝒪_S`-module, and for
     every morphism `u : S' → S` with pullback `π' : X ×_S S' → S'`, the canonical base-change map
     `u^* R^a π_*Ω^b_{X/S} → R^a π'_*Ω^b_{X'/S'}` is an isomorphism.
   * **`(HdR)` (`E_1`-degeneration of Hodge-to-de Rham):** The Hodge-to-de Rham spectral sequence
     `HdgE_1^{i, j} = R^j π_*Ω^i_{X/S} ⇒ ℋ^{i+j}_{dR}(X/S)` degenerates at `E_1` (meaning `d_r = 0`
     for all `r ≥ 1`).
   * **Standing rule.** `(LFBS)` and `(HdR)` are never section variables or standing axioms on all
     smooth proper morphisms. Layers 0–3 (including Griffiths transversality, §3.4(2)) and §4.3
     (horizontality of the conjugate filtration, vanishing of `ψ_p` on `conjE_2^{a, b}`, and
     Deligne's nilpotence bound) hold without them.
   * **Base hypotheses.** In §2.4(3), the identification `conjE_2^{a, b} ≃ F^*_{abs, S} R^a
     π_*Ω^b_{X/S}` requires flatness of `F_{abs, S}` or base-change compatibility of Hodge
     cohomology. In §5.3(2) and §5.4(2), pulling vanishing or vanishing orders back across
     `F^*_{abs, S}` requires the base to be reduced.
6. **Universal minus sign in Katz's `p`-curvature formula.** With the Yoneda and left-form
   conventions above, `θ^j= gr^j_{F_{Hdg}}∇_{GM}` equals the Kodaira–Spencer cup-product ([Kat72,
   Proposition 1.4.1.7]). The square in §5.2 uses `−F^*_{abs,S}(θ^j)` in every degree. The relative
   proper-smooth statement follows [Kat72, §1.0, Theorem 3.2 and its local proof in §§3.4–3.5],
   with the corrected sign. [LL25, Theorem 4.2.1] (citing [Kat72, Theorem 3.2]) writes this minus
   normalization for a smooth projective family over a characteristic-`p` field; it is a sign
   reference, not a source for the full relative generality. Compare [Kat72, (3.4.1.5), (3.5.0.3)]. The printed factor `(−1)^{b+1}` in [Kat72, Theorem 3.2] does not give this
   square for odd `b`. [Ren26, Lemma 2.23, footnote 1] records the correction, and [Bar26, Remark
   1.11] is a corroborating sign notice.

---

## Layer 0: Algebraic de Rham complexes, Koszul filtrations, Cartan calculus, and characteristic-`p` derivation identities

### 0.0 Base-linear derived pushforward and filtered hypercohomology on schemes

**Targets.** For a morphism of schemes `π:X → S`, realize bounded-below complexes of
`π^{−1}𝒪_S`-modules using [`SheafOfModules`](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Algebra/Category/ModuleCat/Sheaf.lean#L33) on the Zariski site. The de Rham differential belongs to
this category; its individual terms additionally carry quasi-coherent `𝒪_X`-module structures.
Construct the following comparison API, using the base-linear adapters of *DerivedDeRhamCohomology*
§5.8 and the generic derived-sheaf operations of *EnhancedDerivedSheaves* §§0.1–0.3, E1.4.

1. Construct `ℝπ_*:D^+(Mod(π^{−1}𝒪_S)) → D^+(Mod(𝒪_S))` by bounded-below injective resolutions of
   the direct-image functor with restriction of scalars. Prove independence of the resolution,
   functoriality, restriction to base opens, invariance under quasi-isomorphisms, compatibility with
   shifts, short exact sequences and their connecting maps, and agreement on a sheaf in degree zero
   with `R^a π_*`. Identify this realization with the corresponding bounded-below part of the cited
   base-linear derived-sheaf adapter. Repeat the construction with a sheaf of base rings `𝒜` on `S`
   and `π^{−1}𝒜` in place of `𝒪_S`, including `𝒜=g^{−1}𝒪_T` for `X —π→ S —g→ T`. These
   exactness/comparison laws are targets; the existence of Mathlib's [`Functor.rightDerivedFunctorPlus`](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Algebra/Homology/DerivedCategory/RightDerivedFunctorPlus.lean#L49) alone
   does not assert them.
2. Compare filtered resolutions with the existing Tau Ceti filtered-complex spectral-sequence API
   cited in *ComplexKahlerGeometry* §8.1: [`CochainComplex.filtrationFunctor`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Homology/SpectralSequence/Filtered/SpectralObject.lean#L341), [`CochainComplex.spectralSequence`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Homology/SpectralSequence/Filtered/SpectralObject.lean#L478),
   [`CochainComplex.spectralSequenceFirstPageXIsoCokernel`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Homology/SpectralSequence/Filtered/SpectralObject.lean#L494), [`CochainComplex.spectralSequence_first_page_d_eq`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Homology/SpectralSequence/Filtered/FirstPage.lean#L111),
   [`CochainComplex.filtrationAbutmentIso`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Homology/SpectralSequence/Filtered/Convergence.lean#L56), [`CochainComplex.filtrationSpectralSequencePageXIsoGradedOfFinite`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Homology/SpectralSequence/Filtered/Convergence.lean#L148), and
   [`CochainComplex.filtrationFunctorMap`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Homology/SpectralSequence/Filtered/Naturality.lean#L159). Use Mathlib [`SpectralObject`](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Algebra/Homology/SpectralObject/Basic.lean#L41) and its cohomological spectral sequence;
   translate its native first-page numbering to the conventional `E_1` and `E_2` labels below. Prove
   functoriality, the graded-page identifications and `d_1` as connecting map, and identify the
   abutment filtration with images of the filtered pushforwards. Require finite filtrations, or
   bounded-below first-quadrant filtrations with finitely many relevant terms in each total degree,
   and prove strong convergence under those conditions. This gives both stupid-filtration
   `E_1^{i,j}=R^j π_*K^i` and canonical-truncation `E_2^{a,b}=R^a π_*ℋ^b(K)`.
3. For complexes with quasi-coherent `𝒪_X`-module terms and base-linear differentials, compare the
   intrinsic construction with the ordinary Čech total complex on finite affine covers having affine
   finite intersections. Prove compatibility with refinements and with flat base change. On qcqs
   morphisms without such a cover use the intrinsic resolution, the quasi-coherent
   higher-direct-image theorem, and the first-quadrant spectral sequence; do not identify an
   arbitrary affine-cover Čech complex with derived cohomology. Prove the projection formula when
   the tensor factor on `S` is finite locally free and the cup-product comparison with the
   base-linear realization in *DerivedDeRhamCohomology* §5.8 ([SP, Tags 0FL6, 02KH]; [Kat70,
   Proposition 3.3.1] for the filtered composite-functor construction).

*Needs:* Mathlib `SheafOfModules`, `Functor.rightDerivedFunctorPlus`, `SpectralObject`,
`CochainComplex`; Tau Ceti `CochainComplex.filtrationFunctor`, `CochainComplex.spectralSequence`
and the filtered-complex comparison maps listed above; DerivedDeRhamCohomology §5.8;
EnhancedDerivedSheaves §§0.1–0.3, §E1.4;
SchemeAndStackFoundations §§2.1–2.2, 2.5–2.6.

### 0.1 Relative exterior de Rham DGA of a ring map and of a scheme morphism

* **Definitions:**
  1. For a homomorphism of commutative rings `A → B`, use the ordinary de Rham construction of
     *DerivedDeRhamCohomology* §§2.12, 2.19–2.21 to obtain the **algebraic de Rham complex**
     `(Ω^•_{B/A}, ∧, d_{B/A})` with `Ω^q_{B/A} := ⋀^q_B Ω^1_{B/A}` (`Ω^0_{B/A} = B`), strictly
     graded commutative wedge product `∧`, and `A`-linear exterior differential `d_{B/A}^q :
     Ω^q_{B/A} → Ω^{q+1}_{B/A}` uniquely characterized by `d_{B/A}^0 = d : B → Ω^1_{B/A}`,
     `d_{B/A}(ω ∧ η) = d_{B/A}ω ∧ η + (−1)^i ω ∧ d_{B/A}η` for `ω ∈ Ω^i_{B/A}`, and `d_{B/A}^{q+1} ∘
     d_{B/A}^q = 0` ([SP, Tag 0FKF]).
  2. For a morphism of schemes `π : X → S`, globalize the construction to the sheaf of strictly
     graded commutative differential graded `π^{−1}𝒪_S`-algebras `(Ω^•_{X/S}, ∧, d_{X/S})`, where
     each `Ω^q_{X/S} = ⋀^q_{𝒪_X} Ω^1_{X/S}` is a quasi-coherent `𝒪_X`-module in `X.Modules` and
     `d_{X/S} : Ω^q_{X/S} → Ω^{q+1}_{X/S}` is a morphism of `π^{−1}𝒪_S`-modules ([SP, Tag 0FL6],
     [Kat72, §1.0]).
* **Basic API:**
  * Explicit value on standard generators: `d_{B/A}(b_0 db_1 ∧ … ∧ db_q) = db_0 ∧ db_1 ∧ … ∧ db_q`.
  * Functoriality in commutative squares of ring maps and scheme morphisms: a commutative square
    `(X', S') → (X, S)` induces a natural DGA pullback morphism `f^{−1}Ω^•_{X/S} → Ω^•_{X'/S'}` and
    an `𝒪_{X'}`-linear graded algebra morphism `f^*Ω^•_{X/S} → Ω^•_{X'/S'}`.
  * Compatibility with Zariski open immersions (if `U ⊆ X` is open over `V ⊆ S`, `Ω^•_{X/S}|_U ≃
    Ω^•_{U/V}`) and arbitrary base change (`u : S' → S` with projection `u' : X_{S'} → X` induces an
    isomorphism `u'^*Ω^q_{X/S} ≅ Ω^q_{X_{S'}/S'}` compatible with `d` on `u'^{−1}Ω^•_{X/S}`, [Kat72,
    (1.0.3.6)]).
  * Künneth decomposition on fiber products: for `X, Y` over `S`, `Ω^n_{(X ×_S Y)/S} ≃ ⊕_{a+b=n}
    pr_1^*Ω^a_{X/S} ⊗_{𝒪_{X ×_S Y}} pr_2^*Ω^b_{Y/S}` with `d(pr_1^*α ∧ pr_2^*β) = pr_1^*(dα) ∧
    pr_2^*β + (−1)^a pr_1^*α ∧ pr_2^*(dβ)` ([Ren26, (2.18.1)]).
  * Smoothness properties: if `π : X → S` is smooth of relative dimension `d`
    (`SmoothOfRelativeDimension d π`), then `Ω^q_{X/S}` is finite locally free of rank `binom(d, q)`
    for `0 ≤ q ≤ d` and `Ω^q_{X/S} = 0` for `q > d`; on an affine chart étale over `𝔸^d_S` with
    coordinates `x_1, …, x_d`, the `q`-forms `dx_{i_1} ∧ … ∧ dx_{i_q}` (`1 ≤ i_1 < … < i_q ≤ d`)
    form an `𝒪`-basis ([Kat72, (1.0.3.5)]). If `π` is étale, `Ω^q_{X/S} = 0` for all `q ≥ 1`.

*Needs:* Mathlib `KaehlerDifferential`, `exteriorPower`, `Scheme.Modules`, `Smooth`;
DerivedDeRhamCohomology §§2.12, 2.19–2.21; SchemeAndStackFoundations §2.18.

  * **Non-examples:**
    1. Over `B=𝔽_2[x]`, the graded polynomial algebra `B[t]` with `|t|=1`, `d(x)=t` and `d(t)=0` is
       graded commutative and satisfies `d^2=0`, since `d^2(f(x)t^m)=f''(x)t^{m+2}=0`. Nevertheless
       `t^2 ≠0`. It is rejected by the exterior-algebra interface: a DGA morphism from `Ω^•_{B/𝔽_2}`
       extending the identity on `B` would send `(dx)^2=0` to `t^2`.
    2. For `d ≥ 1`, `d_{X/S} : 𝒪_X → Ω^1_{X/S}` is `π^{−1}𝒪_S`-linear, **not** `𝒪_X`-linear (e.g. on
       `𝔸^1_k = Spec k[x]`, `d(x · 1) = dx ≠ x · d(1) = 0`).

### 0.2 Interior product, Lie derivative, and Cartan identities

* **Definitions:**
  1. For an `𝒪_X`-module morphism `φ : ℱ → 𝒢` and `v ≥ 1`, define the **generalized interior
     product** `I(φ) : ⋀^v ℱ → 𝒢 ⊗_{𝒪_X} ⋀^{v−1}ℱ` by
     `I(φ)(f_1 ∧ … ∧ f_v) := Σ_{j=1}^v (−1)^{j−1} φ(f_j) ⊗ (f_1 ∧ … ∧ f_{j−1} ∧ f_{j+1} ∧ … ∧ f_v)`
     ([Kat72, (1.2.2.1)–(1.2.2.2)]).
  2. Specializing to `𝒢 = 𝒪_X` (or on rings `A → B` to `D ∈ Der_A(B, B) ≃ Hom_B(Ω^1_{B/A}, B)`),
     define the **interior product** `ι_D : Ω^q_{B/A} → Ω^{q−1}_{B/A}` (`ι_D = 0` on `Ω^0_{B/A}`)
     and the **Lie derivative** `L_D : Ω^q_{B/A} → Ω^q_{B/A}` by Cartan's magic formula
     `L_D := d_{B/A} ∘ ι_D + ι_D ∘ d_{B/A}`
     ([KO68, §3, p. 203], [Kat72, (3.4.1.2)]).
  3. For a compatible pair of derivations `D_A:A → A` and `P:B → B` of a ring map `a:A → B`, with
     `P∘ a=a∘ D_A`, define the additive **relative Lie derivative**
      `L_P:Ω^q_{B/A} → Ω^q_{B/A}, L_P(b_0 db_1 ∧⋯∧ db_q)=P(b_0) db_1 ∧⋯∧ db_q+Σ_{k=1}^q b_0 db_1 ∧⋯∧
      dP(b_k)∧⋯∧ db_q.`
      Prove that this descends to relative forms, is compatible with localization, and globalizes
      for compatible vector fields on schemes. It satisfies `L_P(bω)=P(b)ω+bL_P(ω)` and
      `L_P(aω)=D_A(a)ω+aL_P(ω)`. Prove `L_Pd=dL_P`, the commutator identity for compatible pairs,
      and `L_P^p=L_{P^p}` in characteristic `p`. If `P,Q` lift the same `D_A`, their difference is
      relative and `L_P−L_Q=dι_{P−Q}+ι_{P−Q}d`. This is the operator used for lifts in §3.3 and §5.1
      ([KO68, §3], [Kat72, (3.4.1.2)–(3.4.2.3)]).
* **Basic API (Cartan calculus):**
  * `ι_D` is a `B`-linear graded derivation of degree `−1`: `ι_D(ω ∧ η) = ι_D(ω) ∧ η + (−1)^i ω ∧
    ι_D(η)` for `ω ∈ Ω^i_{B/A}`, `ι_{b D} = b ι_D`, and `ι_D ∘ ι_D = 0`, hence `ι_{D_1}ι_{D_2} +
    ι_{D_2}ι_{D_1} = 0`.
  * `L_D` is an `A`-linear derivation of degree `0` of `(Ω^•_{B/A}, ∧)` commuting with `d_{B/A}`:
    `L_D ∘ d_{B/A} = d_{B/A} ∘ L_D, L_D(b) = D(b), L_D(ω ∧ η) = L_D(ω) ∧ η + ω ∧ L_D(η),`
    and `L_{b D}(ω) = b L_D(ω) + db ∧ ι_D(ω)`.
  * Commutator identities: `[L_{D_1}, ι_{D_2}] := L_{D_1} ∘ ι_{D_2} − ι_{D_2} ∘ L_{D_1} = ι_{[D_1,
    D_2]}` and `[L_{D_1}, L_{D_2}] = L_{[D_1, D_2]}`.
  * **`p`-th power identity in characteristic `p > 0`:** If `p · 1_B = 0`, then for every `D ∈
    Der_A(B, B)`, the `p`-th iterate `D^p` lies in `Der_A(B, B)` and
    `(L_D)^p = L_{D^p} : Ω^q_{B/A} → Ω^q_{B/A}`
    for all `q ≥ 0` ([Kat72, (3.4.2.3)]).

*Needs:* §0.1; Mathlib `Derivation`, `RingTheory.Derivation.Lie`.

### 0.3 Relative cotangent exact sequence and the Koszul filtration

* **Definitions & Statements:**
  1. **Cotangent and tangent exact sequences for smooth morphisms ([KO68, §2], [Kat72, (1.1.1)],
     [Ren26, (5.8.1)], [SP, Tag 02K4]):** Let `X —π→ S —g→ T` be morphisms of schemes with `π`
     smooth. Then the canonical sequence of `𝒪_X`-modules
     `0 → π^*Ω^1_{S/T} → Ω^1_{X/T} → Ω^1_{X/S} → 0`
     is short exact and locally split (since `Ω^1_{X/S}` is finite locally free). If `g : S → T` is
     also smooth, all three terms are finite locally free `𝒪_X`-modules and the dual relative
     tangent sequence
     `0 → T_{X/S} → T_{X/T} → π^* T_{S/T} → 0`
     is short exact, where `T_{X/S} := ℋom_{𝒪_X}(Ω^1_{X/S}, 𝒪_X)`.
  2. **General Koszul filtration on exterior algebras ([Kat72, §1.2.1–1.2.2]):** For any locally
     split short exact sequence `0 → 𝒢 → ℋ → ℱ → 0` of quasi-coherent `𝒪_X`-modules with `ℱ` finite
     locally free, define the decreasing **Koszul filtration** `K^r(⋀^n ℋ) := Im(⋀^r 𝒢 ⊗_{𝒪_X}
     ⋀^{n−r} ℋ → ⋀^n ℋ)` (`K^r = ⋀^n ℋ` for `r ≤ 0`, `K^r = 0` for `r > n`). Prove:
     * Canonical graded isomorphism `gr^r_K(⋀^n ℋ) ≅ ⋀^r 𝒢 ⊗_{𝒪_X} ⋀^{n−r} ℱ` ([Kat72, (1.2.1.3)]).
     * Under the extension-class identification `Ext^1_{𝒪_X}(ℱ, 𝒢) ≃ H^1(X, ℋom_{𝒪_X}(ℱ, 𝒢))` via
       local splittings of `ℋ → ℱ` ([Kat72, (1.2.1.8)–(1.2.1.9)]), the class of the degree-`v`
       truncated extension `0 → 𝒢 ⊗_{𝒪_X} ⋀^{v−1}ℱ → K^0/K^2(⋀^v ℋ) → ⋀^v ℱ → 0` equals `I(ξ)`, and
       its cohomology connecting map `H^q(X, ⋀^v ℱ) → H^{q+1}(X, 𝒢 ⊗_{𝒪_X} ⋀^{v−1}ℱ)` equals
       cup-product with `ξ` ([Kat72, Propositions 1.2.2.3 and 1.2.2.4.5]).
     * Dual extension sign: if `𝒢, ℋ, ℱ` are finite locally free, the class of `0 → ℱ^∨ → ℋ^∨ → 𝒢^∨
       → 0` equals `−ξ` under `ℋom(ℱ, 𝒢) ≃ ℋom(𝒢^∨, ℱ^∨)` ([Kat72, Proposition 1.2.1.12]).
  3. **Koszul filtration on `Ω^•_{X/T}` ([KO68, (5)–(6)], [Kat70, (3.1)–(3.2)], [Kat72,
     (1.4.0.1)–(1.4.0.3)], [SP, Tag 0FMK]):** For `X —π→ S —g→ T` with `π` smooth, `K^r Ω^•_{X/T}`
     is a decreasing filtration of `Ω^•_{X/T}` by subcomplexes satisfying `K^r Ω^•_{X/T} ∧ K^s
     Ω^•_{X/T} ⊆ K^{r+s} Ω^•_{X/T}`, and the canonical maps induce an isomorphism of complexes
     `gr^r_K Ω^•_{X/T} ≅ π^{−1}Ω^r_{S/T}⊗_{π^{−1}𝒪_S}Ω^•_{X/S}[−r]`
     with degree-`n` term `π^*Ω^r_{S/T}⊗_{𝒪_X}Ω^{n−r}_{X/S}` and differential `(−1)^r(id⊗ d_{X/S})`
     in the inverse-image-module model. Prove the projection-formula comparison of this model when
     `Ω^r_{S/T}` is finite locally free. The differential is defined over `π^{−1}𝒪_S`; its termwise
     `𝒪_X`-module expression uses the canonical relative connection on the pulled-back base forms.

*Needs:* §§0.0–0.2; Mathlib `RingTheory.Kaehler.JacobiZariski`, `Smooth`.

  * **Non-example:** For the non-smooth projection `π : Spec k[t, x]/(x^2 − t) → Spec k[t]` (`char k
    ≠ 2`), `π^*Ω^1_{k[t]/k} → Ω^1_{X/k}` sends `dt ↦ 2x dx` and fails to be locally split at `x = t
    = 0`, while in characteristic `2` for `x^2 − t = 0` it sends `dt ↦ 0` and fails to be injective.

### 0.4 Jacobson–Deligne and Hochschild characteristic-`p` derivation identities

* **Statements:** Let `p` be a prime number, let `B` be a commutative `𝔽_p`-algebra, let `D ∈
  Der_{𝔽_p}(B, B)`, and let `x, g ∈ B`. Write `mul_b ∈ End_{𝔽_p}(B)` for multiplication by `b ∈ B`.
  1. **Jacobson linear differential operator identity ([Kat72, (7.1.2.3)]):**
     `(D + mul_g)^p = D^p + mul_{D^{p−1}(g)} + mul_{g^p} in End_{𝔽_p}(B).`
  2. **Deligne's `p`-th power scaling identity ([Kat70, Proposition 5.3], corrected by
     [Kat70Err]):**
     `(gD)^p=g^pD^p−g D^{p−1}(g^{p−1})D=g^pD^p+(gD)^{p−1}(g)D in End_{𝔽_p}(B).`
     The powers denote compositions of additive operators. The two coefficient expressions agree by
     extending `D` to `B[t]` with `D(t)=1` and applying the corrected identity to `t`.
  3. **Hochschild's identity ([Kat72, (3.5.2.6)]):**
     `D^{p−1}(x^{p−1} D(x)) − x^{p−1} D^p(x) = −(D(x))^p in B.`
     In particular, if `x ∈ B^×`, dividing by `x^p` yields `D^{p−1}(x^{−1} D(x)) − x^{−1} D^p(x) =
     −(x^{−1} D(x))^p` ([Kat72, (3.5.2.4)]).

*Needs:* Mathlib `Derivation`, `CharP`.

**Check.** Over `𝔽_3[x]` with `D=∂_x` and `g=x`, `(xD)^3=xD` and `−xD^2(x^2)D=xD`.

---

## Layer 1: Modules with integrable connection, `p`-curvature, and nilpotent connections

### 1.1 Exterior de Rham complex of a connection and the category `MIC(S/T)`

* **Definitions & Basic API:**
  1. Importing the relative connection interface `∇ : ℰ → Ω^1_{S/T} ⊗_{𝒪_S} ℰ` on `ℰ ∈ S.Modules`
     for a scheme morphism `g : S → T` (with directional covariant derivative `∇_D : ℰ → ℰ` for `D ∈
     T_{S/T}` and horizontal subsheaf `ℰ^∇ := ker ∇` as a `g^{−1}𝒪_T`-module), define the **`q`-th
     exterior connection operator**
     `∇_q : Ω^q_{S/T} ⊗_{𝒪_S} ℰ → Ω^{q+1}_{S/T} ⊗_{𝒪_S} ℰ, ∇_q(ω ⊗ e) := d_{S/T}ω ⊗ e + (−1)^q ω ∧
     ∇(e)`
     and the **curvature** `K_∇ := ∇_1 ∘ ∇_0 : ℰ → Ω^2_{S/T} ⊗_{𝒪_S} ℰ` ([KO68, (1)–(4)], [Kat70,
     (1.0)]).
  2. Prove that `K_∇` is `𝒪_S`-linear, that `∇_{q+1} ∘ ∇_q(ω ⊗ e) = ω ∧ K_∇(e)` (with `Ω^2_{S/T}`
     wedged on the left up to the graded sign, so `∇_{q+1} ∘ ∇_q = 0` for all `q ≥ 0` whenever `K_∇
     = 0`), and that when `g : S → T` is smooth, `K_∇` contracts with local sections `D_1, D_2` of
     `T_{S/T}` via
     `⟨K_∇(e), D_1 ∧ D_2⟩ = ([∇_{D_1}, ∇_{D_2}] − ∇_{[D_1, D_2]})(e).`
     When `K_∇ = 0`, `(ℰ, ∇)` is **integrable** and `Ω^•_{S/T}(ℰ, ∇) := (Ω^•_{S/T} ⊗_{𝒪_S} ℰ, ∇_•)`
     is a cochain complex of `g^{−1}𝒪_T`-modules.
  3. Define the category `MIC(S/T)` of `𝒪_S`-modules with integrable `T`-connection and horizontal
     `𝒪_S`-linear morphisms, with full subcategories `MIC_{qc}(S/T)` and `MIC_{lf}(S/T)` on
     quasi-coherent and finite locally free modules. Globalize the affine connection operations from
     *CrystallineCohomology* CR.1.3. When `g:S → T` is smooth, prove that `MIC(S/T)` is abelian, its
     forgetful functor computes kernels and cokernels on underlying modules, and its quasi-coherent
     subcategory is closed under these operations. The tensor, dual, and pullback operations are:
     * unit object `(𝒪_S, d_{S/T})`,
     * symmetric monoidal tensor product `(ℰ_1, ∇_1) ⊗ (ℰ_2, ∇_2)` with `∇(e_1 ⊗ e_2) = ∇_1(e_1) ⊗
       e_2 + τ_{12}(e_1 ⊗ ∇_2(e_2))` (where `τ_{12} : ℰ_1 ⊗ (Ω^1_{S/T} ⊗ ℰ_2) ≅ Ω^1_{S/T} ⊗ (ℰ_1 ⊗
       ℰ_2)` swaps the factors),
     * internal `ℋom` and dual `(ℰ^∨, ∇^∨)` on `MIC_{lf}(S/T)` characterized by `⟨∇_D(e), ě⟩ + ⟨e,
       ∇^∨_D(ě)⟩ = D⟨e, ě⟩` ([Kat72, (6.0.0.2)]),
     * base-change pullback `u^* : MIC(S/T) → MIC(S'/T')` for any commutative square of schemes
       `(S', T') → (S, T)`.

*Needs:* §§0.1–0.2; CrystallineCohomology §CR.1.3; FormalConnectionsOpers §§2.1–2.3.

  * **Non-example:** On `S = 𝔸^2_k = Spec k[x, y]` over `T = Spec k`, the rank-one connection `∇(1)
    = y dx` on `𝒪_S` satisfies `K_∇(1) = d(y dx) = dy ∧ dx ≠ 0` and `[∇_{∂_x}, ∇_{∂_y}](1) = [∂_x +
    y, ∂_y](1) = −1 ≠ 0 = ∇_{[∂_x, ∂_y]}(1)`, so `∇_1 ∘ ∇_0 ≠ 0` and `(𝒪_S, ∇)` does not lie in
    `MIC(S/k)`.
* **Check on the category hypothesis:** For `B=𝔽_p[x]/(x^{p+1})`, `Ω^1_{B/𝔽_p}=B/(x^p) dx`. The
  horizontal quotient `(B,d) → (B/(x^p),d)` has module kernel `I=(x^p)`, which admits no connection:
  `xI=0` but `dx⊗ x^p ≠0` in `Ω^1 ⊗_B I`. Thus the ordinary kernel construction requires the stated
  smoothness hypothesis.

### 1.2 Properties of `p`-curvature under horizontal maps, tensor operations, and duality

* **Statements:** Let `g : S → T` be a smooth morphism of `𝔽_p`-schemes and let `(ℰ, ∇) ∈ MIC(S/T)`,
  with `p`-curvature `ψ_p(D) := (∇_D)^p − ∇_{D^p} ∈ End_{𝒪_S}(ℰ)` transposed to the `𝒪_S`-linear
  morphism `ψ_p : ℰ → F^*_{abs, S}Ω^1_{S/T} ⊗_{𝒪_S} ℰ` ([Kat70, §5.0–5.2], [Kat72,
  (3.0.1)–(3.0.3)]). Globalize the affine constructions and laws from *PCurvature* §§1.1–1.3,
  retaining their sheaf compatibility and the left-form convention.
  1. **Additivity, `p`-linearity, and naturality ([Kat70, Proposition 5.2]):** `ψ_p(D_1 + D_2) =
     ψ_p(D_1) + ψ_p(D_2)`, `ψ_p(f D) = f^p ψ_p(D)` for local sections `f` of `𝒪_S`, and every
     morphism `α : (ℰ_1, ∇_1) → (ℰ_2, ∇_2)` in `MIC(S/T)` intertwines `p`-curvature: `(id ⊗ α) ∘
     ψ_{p, ℰ_1} = ψ_{p, ℰ_2} ∘ α`.
  2. **Horizontality and commutativity ([Kat70, Proposition 5.2]):** For all local sections `D_1,
     D_2` of `T_{S/T}`,
     `[∇_{D_1}, ψ_p(D_2)] = 0 and [ψ_p(D_1), ψ_p(D_2)] = 0.`
  3. **Tensor product, pullback, and dual sign ([Kat72, Remark 6.0.1]):**
     * `ψ_{p, ℰ_1 ⊗ ℰ_2}(D) = ψ_{p, ℰ_1}(D) ⊗ id_{ℰ_2} + id_{ℰ_1} ⊗ ψ_{p, ℰ_2}(D)`.
     * Formation of `ψ_p : ℰ → F^*_{abs, S}Ω^1_{S/T} ⊗_{𝒪_S} ℰ` commutes with base change along any
       commutative square `(S', T') → (S, T)` with `S'/T'` smooth.
     * For `(ℰ, ∇) ∈ MIC_{lf}(S/T)`, the `p`-curvature of `(ℰ^∨, ∇^∨)` is the **negative** of the
       transpose of `ψ_{p, ℰ}`:
       `⟨ψ_{p, ℰ}(D)(e), ě⟩ + ⟨e, ψ_{p, ℰ^∨}(D)(ě)⟩ = 0.`
  4. **Injectivity and Cartier descent interface ([Kat70, Theorem 5.1], [Kat72, Proposition
     6.0.3]):** For `(ℰ, ∇) ∈ MIC_{qc}(S/T)`, the canonical map `F_{S/T}^*(F_{S/T,*}(ℰ^∇)) → ℰ` is
     always injective, and is an isomorphism if and only if `ψ_p = 0`.

*Needs:* §0.4, §1.1; PCurvature §§1.1–1.3, 2.0–2.2.

### 1.3 Horizontal filtrations and the category `Nilp^ν(S/T)` of nilpotent connections

* **Definitions & Statements:** Let `g : S → T` be a smooth morphism of `𝔽_p`-schemes.
  1. For `(ℰ, ∇) ∈ MIC(S/T)` equipped with a finite decreasing horizontal filtration `0 = F^ν ℰ ⊆
     F^{ν − 1}ℰ ⊆ … ⊆ F^0 ℰ = ℰ`, each `F^i ℰ` and each graded piece `gr^i_F ℰ := F^i ℰ / F^{i+1}ℰ`
     inherits an integrable `T`-connection whose `p`-curvature is induced by `ψ_{p, ℰ}`.
  2. **Filtration shift under vanishing graded `p`-curvature ([Kat70, Corollary 5.5], [Kat72,
     (3.1.2)–(3.1.3)]):** If the induced `p`-curvature vanishes on `gr^i_F ℰ` for every `0 ≤ i < ν`,
     then for every `i`,
     `ψ_p(F^i ℰ) ⊆ F^*_{abs, S}Ω^1_{S/T} ⊗_{𝒪_S} F^{i+1}ℰ,`
     so `ψ_p` induces an `𝒪_S`-linear graded map `gr^i_F ψ_p : gr^i_F ℰ → F^*_{abs, S}Ω^1_{S/T}
     ⊗_{𝒪_S} gr^{i+1}_F ℰ`, and every product `ψ_p(D_1)⋯ ψ_p(D_ν)` of length `ν` vanishes on `ℰ`.
  3. **Nilpotent connections `Nilp^ν(S/T)` ([Kat70, Definition 5.6, Proposition 5.7, Theorem
     5.9]):** Globalize *PCurvature* §1.5: define `(ℰ, ∇) ∈ MIC_{qc}(S/T)` to be **nilpotent of
     exponent `≤ ν`** if it admits a finite decreasing horizontal filtration of length `≤ ν` whose
     graded pieces have vanishing `p`-curvature. Prove that `(ℰ, ∇) ∈ Nilp^ν(S/T)` if and only if
     `ψ_p(D_1)⋯ ψ_p(D_ν) = 0` for all local sections `D_1, …, D_ν` of `T_{S/T}`, that `Nilp^ν(S/T)`
     is closed under subobjects, quotients, and finite direct sums, and that `⊗ : Nilp^{ν_1}(S/T) ×
     Nilp^{ν_2}(S/T) → Nilp^{ν_1 + ν_2 − 1}(S/T)` (for `ν_1, ν_2 ≥ 1`). Set `Nilp^0(S/T)` to consist
     only of the zero object.

*Needs:* §§1.1–1.2; PCurvature §1.5.

---

## Layer 2: Relative Frobenius, the Cartier isomorphism, and the conjugate spectral sequence

### 2.1 Frobenius twist, relative Frobenius, and local freeness of `F_{X/S,*}Ω^•_{X/S}`

* **Definitions & Basic API:** Let `S` be an `𝔽_p`-scheme (`p` prime) with absolute Frobenius
  endomorphism `F_{abs, S} : S → S`, and let `π : X → S` be an `S`-scheme.
  1. Form the **Frobenius twist** cartesian square
     ```text
     X^{(p)} ──σ_{X/S}──→ X
        │                  │
      π^{(p)}              π
        ↓                  ↓
        S ───F_{abs,S}───→ S
     ```
     and the **relative Frobenius morphism** `F_{X/S} : X → X^{(p)}` induced by `(F_{abs, X}, π)`,
     satisfying `σ_{X/S} ∘ F_{X/S} = F_{abs, X}` and `π^{(p)} ∘ F_{X/S} = π` ([Kat70, (7.1)],
     [Kat72, (2.0.1)], [SP, Tag 0CC9]).
  2. Establish functoriality of `(X^{(p)}, σ_{X/S}, F_{X/S})` in `S`-morphisms `X → Y`,
     compatibility with arbitrary base change `u : S' → S` (`(X ×_S S')^{(p)} ≃ X^{(p)} ×_S S'`),
     canonical differential pullback isomorphism `σ_{X/S}^*Ω^q_{X/S} ≅ Ω^q_{X^{(p)}/S}`, and the
     fact that `F_{X/S}` is a universal homeomorphism (in particular, `F_{X/S,*}` is exact on
     sheaves of abelian groups, so `F_{X/S,*}ℋ^q(Ω^•_{X/S}) ≅ ℋ^q(F_{X/S,*}Ω^•_{X/S})`, [Kat72,
     (2.3.1.1.3)]).
  3. **Étale invariance and local freeness for smooth morphisms ([Kat72, (2.0.2)], [SP, Tag
     0FW2]):**
     * If `h : U → Y` is an étale `S`-morphism, the relative Frobenius square makes `U ≅ U^{(p)}
       ×_{Y^{(p)}} Y` cartesian (relative Frobenius of an étale morphism is an isomorphism).
     * Because `d_{X/S}(f^p ω) = p f^{p−1} df ∧ ω + f^p d_{X/S}ω = f^p d_{X/S}ω` in characteristic
       `p`, `F_{X/S,*}Ω^•_{X/S}` is a cochain complex of quasi-coherent `𝒪_{X^{(p)}}`-modules with
       **`𝒪_{X^{(p)}}`-linear** differentials.
     * If `π : X → S` is smooth of relative dimension `d`, then `F_{X/S,*}𝒪_X` is finite locally
       free over `𝒪_{X^{(p)}}` of rank `p^d` (on an étale chart `U → 𝔸^d_S` with coordinates `x_1,
       …, x_d`, the monomials `x_1^{w_1}⋯ x_d^{w_d}` with `0 ≤ w_k ≤ p − 1` form an
       `𝒪_{U^{(p)}}`-basis of `F_{U/S,*}𝒪_U`), `𝒪_{X^{(p)}} ≅ ker(d : F_{X/S,*}𝒪_X →
       F_{X/S,*}Ω^1_{X/S})`, and each `F_{X/S,*}Ω^q_{X/S}` is a finite locally free
       `𝒪_{X^{(p)}}`-module of rank `p^d binom(d, q)`.

*Needs:* §0.1; Mathlib `frobenius`, `AlgebraicGeometry.Pullbacks`, `Etale`;
SchemeAndStackFoundations §§0.8, 0.29.

* **Non-example:** For `B=𝔽_p[x]/(x^p)`, the non-smooth scheme `X= SpecB` over `𝔽_p` has `X^{(p)} ≃
  X` and `F^#(x)=0`. Thus `B → ker(d:B → Ω^1_{B/𝔽_p})=𝔽_p` has nonzero kernel `(x)`. Also `F_*B` is
  nonzero and annihilated by the target's `x`, so it is not free over the local ring `B`.

### 2.2 The inverse Cartier homomorphism and the Cartier isomorphism

* **Definitions & Theorem:** Let `S` be an `𝔽_p`-scheme and `π : X → S` an `S`-scheme.
  1. **Inverse Cartier map ([Kat70, (7.2.8)–(7.2.10)], [Kat72, Theorem 2.1.1], [DI87, Theorem
     1.2]):** Construct the unique homomorphism of strictly graded commutative
     `𝒪_{X^{(p)}}`-algebras
     `C^{−1}_{X/S} : Ω^•_{X^{(p)}/S} → ℋ^•(F_{X/S,*}Ω^•_{X/S})`
     that coincides in degree `0` with `𝒪_{X^{(p)}} → ℋ^0(F_{X/S,*}Ω^•_{X/S})` and in degree `1`
     sends `d_{X^{(p)}/S}(σ_{X/S}^*(x)) ↦ [x^{p−1} d_{X/S}x]` for local sections `x` of `𝒪_X`.
     (Well-definedness in degree `1` uses the universal integer polynomial `Φ(U, V) := ((U+V)^p −
     U^p − V^p)/p ∈ ℤ[U, V]`, which yields `(x+y)^{p−1}d(x+y) − x^{p−1}dx − y^{p−1}dy = dΦ(x, y)` in
     characteristic `p`, together with `(xy)^{p−1}d(xy) = x^p(y^{p−1}dy) + y^p(x^{p−1}dx)`;
     extension to `Ω^q_{X^{(p)}/S}` uses strict alternating-ness `[x^{p−1}dx] ∧ [x^{p−1}dx] =
     [x^{2p−2} dx ∧ dx] = 0`, valid for `p = 2` as well as odd `p`.)
  2. **Basic API:** `C^{−1}_{X/S}` is `𝒪_{X^{(p)}}`-linear in every degree `q ≥ 0`, multiplicative
     (`C^{−1}_{X/S}(ω ∧ τ) = C^{−1}_{X/S}(ω) ∧ C^{−1}_{X/S}(τ)`), natural in `S`-morphisms `X → Y`,
     and compatible with arbitrary base change `S' → S` and étale localization on `X`.
  3. **Theorem (Cartier isomorphism; [Kat70, Theorem 7.2], [Kat72, Theorem 2.1.1]):** Assume `π : X
     → S` is smooth. Use *DerivedDeRhamCohomology* §3.6 on affine charts and prove that its inverse
     Cartier map agrees with the generator construction above and glues. For every integer `q ≥ 0`,
     the map
     `C^{−1}_{X/S} : Ω^q_{X^{(p)}/S} ≅ ℋ^q(F_{X/S,*}Ω^•_{X/S})`
     is an isomorphism of `𝒪_{X^{(p)}}`-modules. Define the **Cartier operator** `C_{X/S} :
     ℋ^q(F_{X/S,*}Ω^•_{X/S}) ≅ Ω^q_{X^{(p)}/S}` as the inverse of `C^{−1}_{X/S}`. On an étale
     coordinate chart with coordinates `x_1,…,x_d`, prove that every degree-`q` cohomology class has
     a unique expression
     `[ω]=Σ_Ia_I[(Π_{i∈ I}x_i^{p−1})dx_{i_1}∧⋯∧ dx_{i_q}], 
 C_{X/S}([ω])=Σ_I a_I dσ_{X/S}^*(x_{i_1})∧⋯∧ dσ_{X/S}^*(x_{i_q}),`
     where `I=(i_1<⋯<i_q)` and `a_I` is a local section of `𝒪_{X^{(p)}}`, acting on the
     pushed-forward cohomology by `F_{X/S}^#`. Thus the displayed nonzero-output basis uses
     precisely `w_i=p−1` on `I` and `w_k=0` outside `I`. Every other **closed** monomial
     `F_{X/S}^#(a)x^w dx_I` with `0≤ w_k<p` is exact and has Cartier image zero; nonclosed monomials
     do not define cohomology classes ([Kat70, proof of Theorem 7.2, pp. 201–202]).

*Needs:* §2.1; DerivedDeRhamCohomology §3.6.

**Check.** On `𝔸^1_{𝔽_p}`, `C([dx])=0` and `C([x^{p−1}dx])=dx^′`.

### 2.3 Rank-one `p`-curvature and logarithmic `1`-forms via the Cartier operator

* **Statements:** Let `g : S → T` be a smooth morphism of `𝔽_p`-schemes.
  1. For any closed `1`-form `ω ∈ Γ(S, Ω^1_{S/T})` (`d_{S/T}ω = 0`), let `∇_ω : 𝒪_S → Ω^1_{S/T}` be
     the integrable rank-one connection `∇_ω(f) = df + f ω`. For any `D ∈ Γ(S, T_{S/T})`, let
     `σ_{S/T}^*(D) ∈ Γ(S^{(p)}, T_{S^{(p)}/T})` be its pullback along `σ_{S/T} : S^{(p)} → S`. Prove
     **Katz's rank-one `p`-curvature formula ([Kat72, Proposition 7.1.2])**:
     `ψ_{p, ∇_ω}(D) = F_{S/T}^*⟨σ_{S/T}^*(ω) − C_{S/T}([ω]), σ_{S/T}^*(D)⟩ ∈ Γ(S, 𝒪_S).`
  2. **Characterization of logarithmic `1`-forms ([Kat72, Corollary 7.1.3]):** For a closed `1`-form
     `ω ∈ Γ(S, Ω^1_{S/T})`, the following are equivalent:
     * `ψ_{p, ∇_ω} = 0`;
     * `C_{S/T}([ω]) = σ_{S/T}^*(ω)` in `Γ(S^{(p)}, Ω^1_{S^{(p)}/T})`;
     * `ω` is Zariski-locally logarithmic on `S` (locally of the form `u^{−1} du` for `u ∈ 𝒪_S^×`).

*Needs:* §0.4, §1.2, §2.2.

### 2.4 Canonical truncation, conjugate filtration, and the conjugate spectral sequence

* **Definitions & Statements:**
  1. For a cochain complex `K^•` in an abelian category, use the canonical truncation `τ_{≤ j}K^•`,
     with term `K^n` for `n<j`, `ker d^j` for `n=j`, and `0` for `n>j`. Its quotient
     `gr_τ^jK^•:=τ_{≤ j}K^•/τ_{≤ j−1}K^•` has a canonical **quasi-isomorphism** to `ℋ^j(K^•)[−j]`,
     hence an isomorphism in the derived category. Prove invariance under quasi-isomorphisms
     ([Del71, (1.4.6)], [Kat72, (2.2.2.1)]).
  2. Let `S` be an `𝔽_p`-scheme and `π:X → S` smooth and qcqs. Apply the bounded-below
     hypercohomology construction in §0.0 to `F_{X/S,*}Ω^•_{X/S}` to obtain the conjugate spectral
     sequence of quasi-coherent `𝒪_S`-modules. On affine base opens, an ordinary affine-cover Čech
     model computes it when the chosen cover has affine finite intersections, in particular when `π`
     is separated. For general qcqs `π`, use the derived-resolution comparison specified in §0.0,
     rather than the ordinary complex of an arbitrary affine cover ([Kat72, §2.3.0, §2.4.1]):
     `conjE_2^{a, b} := R^a π^{(p)}_*ℋ^b(F_{X/S,*}Ω^•_{X/S}) ⇒ ℝ^{a+b}π^{(p)}_*(F_{X/S,*}Ω^•_{X/S})
     ≃ ℋ^{a+b}_{dR}(X/S),`
     whose abutment filtration is the **conjugate filtration** `F^i_{conj} ℋ^m_{dR}(X/S)` of
     Convention 4 (satisfying `F^0_{conj} = ℋ^m_{dR}(X/S)`, `F^{m+1}_{conj} = 0`, and
     `gr^a_{F_{conj}} ℋ^{a+b}_{dR}(X/S) ≃ conjE_∞^{a, b}`).
  3. **Cartier identification of `conjE_2^{a, b}` ([Kat72, Lemma 2.3.1.1, Corollary 2.3.1.2]):**
     * For all `a, b ≥ 0`, `C_{X/S}` induces an isomorphism of quasi-coherent `𝒪_S`-modules
       `conjE_2^{a, b} ≅ R^a π^{(p)}_*Ω^b_{X^{(p)}/S} ≃ R^a π^{(p)}_*(σ_{X/S}^*Ω^b_{X/S}).`
     * Assume in addition that **either** `F_{abs, S} : S → S` is flat **or** the base-change
       morphism `F^*_{abs, S} R^a π_*Ω^b_{X/S} → R^a π^{(p)}_*(σ_{X/S}^*Ω^b_{X/S})` is an
       isomorphism (which holds in particular whenever the Hodge sheaves `R^q π_*Ω^b_{X/S}` are flat
       `𝒪_S`-modules for all `q ≥ 0`, or under `(LFBS)`). Then `C_{X/S}` composed with base change
       yields a canonical `𝒪_S`-linear isomorphism
       `conjE_2^{a, b} ≅ F^*_{abs, S} R^a π_*Ω^b_{X/S}.`

*Needs:* §0.0, §2.2.

* **Check on nonflat base change:** Let `A=𝔽_p[ε]/(ε^2)` and `K=[A —ε→ A]` in degrees `0,1`. Then
  `H^0(K)=(ε)`, while `F_A^*K=[A —0→ A]`. The canonical map `F_A^*H^0(K) → H^0(F_A^*K)` is the zero
  map `A → A`, so it is not an isomorphism. This is a concrete complex-level check of the need for
  the base-change hypothesis, rather than a claim about an unspecified smooth family.

---

## Layer 3: Relative de Rham cohomology, the Katz–Oda Gauss–Manin connection, Kodaira–Spencer classes, and Griffiths transversality

### 3.1 Relative algebraic de Rham cohomology, Hodge filtration, and flat base change

* **Definitions & Basic API:** Let `π : X → S` be a morphism of schemes.
  1. Using the `π^{−1}𝒪_S`-linear realization of §0.0, define the **relative algebraic de Rham
     cohomology sheaves** `ℋ^m_{dR}(X/S) := ℝ^m π_*Ω^•_{X/S}` in `S.Modules` (and, more generally,
     `ℋ^m_{dR}(X/S; 𝒱, ∇) := ℝ^m π_*Ω^•_{X/S}(𝒱, ∇)` for `(𝒱, ∇) ∈ MIC(X/S)`), together with the
     decreasing **Hodge filtration** `F^i_{Hdg} ℋ^m_{dR}(X/S) := Im(ℝ^m π_*Ω^{≥ i}_{X/S} →
     ℋ^m_{dR}(X/S))` and the **Hodge-to-de Rham spectral sequence** ([Kat72, (1.4.1)], [SP, Tag
     0FM6], [SP, Tag 0FM7]):
     `HdgE_1^{i, j} = R^j π_*Ω^i_{X/S} ⇒ ℋ^{i+j}_{dR}(X/S).`
  2. Establish functoriality in commutative squares over `S` and the graded cup product
     `ℋ^m_{dR}(X/S)⊗_{𝒪_S}ℋ^n_{dR}(X/S) → ℋ^{m+n}_{dR}(X/S)`, with `F^i_{Hdg}∪ F^j_{Hdg} ⊆
     F^{i+j}_{Hdg}`. Prove quasi-coherence of the spectral-sequence pages and the abutment for qcqs
     `π` by the quasi-coherence theorem for higher direct images and the bounded-below
     hypercohomology spectral sequence of §0.0 ([SP, Tag 0FL6]). For ordinary affine-cover
     computations require affine finite intersections. Prove coherence when `S` is locally
     Noetherian and `π` is proper and locally of finite presentation.
  3. **Flat base change ([Ren26, Lemma 2.18(1)], [SP, Tag 02KH]):** If `π : X → S` is qcqs and
     locally of finite type, and `u : S' → S` is flat with base change `π' : X' := X ×_S S' → S'`,
     then for all `m ≥ 0` and `i ∈ ℤ` the canonical base-change maps
     `u^*ℝ^m π_*Ω^{≥ i}_{X/S} ≅ ℝ^m π'_*Ω^{≥ i}_{X'/S'} and u^* F^i_{Hdg}ℋ^m_{dR}(X/S) ≅
     F^i_{Hdg}ℋ^m_{dR}(X'/S')`
     are isomorphisms (in particular, for `i = 0`, `u^*ℋ^m_{dR}(X/S) ≅ ℋ^m_{dR}(X'/S')`).

*Needs:* §§0.0–0.1, §1.1; SchemeAndStackFoundations §§2.2, 2.6; JacobianChallenge §C.1.

### 3.2 The Katz–Oda spectral sequence and the algebraic Gauss–Manin connection

* **Definitions & Theorems:** Let `X —π→ S —g→ T` be morphisms of schemes with `π` smooth and qcqs,
  and `g` smooth.
  1. **Katz–Oda spectral sequence ([KO68, §2, (8)–(10)], [Kat70, (3.2)–(3.5)]):** Apply the filtered
     hypercohomology construction of §0.0 to the Koszul-filtered complex `Ω^•_{X/T}` in
     `(gπ)^{−1}𝒪_T`-modules. Its graded complex is the `π^{−1}𝒪_S`-linear model in §0.3. Prove the
     projection-formula isomorphism `ℝ^{r+m}π_*(π^{−1}Ω^r_{S/T}⊗_{π^{−1}𝒪_S}Ω^•_{X/S}[−r]) ≃
     Ω^r_{S/T}⊗_{𝒪_S}ℋ^m_{dR}(X/S)`, using finite local freeness of `Ω^r_{S/T}`. Construct the
     resulting spectral sequence
     `{}_{KO}E_1^{r, m} ≃ Ω^r_{S/T} ⊗_{𝒪_S} ℋ^m_{dR}(X/S) ⇒ ℝ^{r+m}π_*Ω^•_{X/T}.`
  2. **The Gauss–Manin connection ([KO68, §2, Theorem 1], [Kat70, (3.0)–(3.2)], [Kat72,
     (1.4.0.3)–(1.4.0.4)], [SP, Tag 0FMK]):** Define the **Gauss–Manin connection**
     `∇_{GM} : ℋ^m_{dR}(X/S) → Ω^1_{S/T} ⊗_{𝒪_S} ℋ^m_{dR}(X/S)`
     as the differential `d_1^{0, m}` of `{}_{KO}E_1`, equivalently as the connecting homomorphism
     on `ℝ^m π_*` of the short exact sequence of complexes
     `0 → π^{−1}Ω^1_{S/T}⊗_{π^{−1}𝒪_S}Ω^•_{X/S}[−1] → K^0 Ω^•_{X/T}/K^2 Ω^•_{X/T} → Ω^•_{X/S} → 0`
     in `(gπ)^{−1}𝒪_T`-modules. The left complex has the shifted differential `−id⊗ d_{X/S}`.
     Compose its connecting map with `ℝ^{m+1}π_*(π^{−1}Ω^1_{S/T}⊗_{π^{−1}𝒪_S}Ω^•_{X/S}[−1]) ≃
     Ω^1_{S/T}⊗_{𝒪_S}ℋ^m_{dR}(X/S)`. Prove:
     * `∇_{GM}` satisfies the connection Leibniz rule over `g^{−1}𝒪_T`, the differential `d_1^{r,
       m}` of `{}_{KO}E_1` equals the `r`-th exterior connection operator `∇_{GM, r}` of §1.1, and
       hence `d_1^{1, m} ∘ d_1^{0, m} = 0` yields **integrability** `K_{∇_{GM}} = 0`, placing
       `(ℋ^m_{dR}(X/S), ∇_{GM})` in `MIC_{qc}(S/T)` (identifying `{}_{KO}E_2^{r, m} ≃
       ℋ^r(Ω^•_{S/T}(ℋ^m_{dR}(X/S), ∇_{GM}))`).
     * **Cup-product compatibility ([KO68, Theorem 1]):** Cup product `∪ : ℋ^m_{dR}(X/S) ⊗_{𝒪_S}
       ℋ^n_{dR}(X/S) → ℋ^{m+n}_{dR}(X/S)` is a morphism in `MIC(S/T)`.
     * **Functoriality and base change ([KO68, §2], [Ren26, Lemma 2.18(2)]):** Pullback along any
       `S`-morphism `f : X_1 → X_2` of smooth qcqs `S`-schemes is a morphism `f^* :
       (ℋ^m_{dR}(X_2/S), ∇_{GM}) → (ℋ^m_{dR}(X_1/S), ∇_{GM})` in `MIC(S/T)`; formation of
       `(ℋ^m_{dR}(X/S), ∇_{GM})` commutes with flat base change `(S', T') → (S, T)` with `S'/T'`
       smooth (§3.1); and for a **constant family** `X = Y ×_T S —pr_2→ S` with `π_0 : Y → T` smooth
       and qcqs, there is a canonical isomorphism in `MIC(S/T)`:
       `(ℋ^m_{dR}(Y ×_T S / S), ∇_{GM}) ≅ (g^*ℋ^m_{dR}(Y/T), d_{S/T} ⊗ id).`

**Shared characteristic-zero interface.** For a smooth proper morphism `X → S` of smooth schemes
over a characteristic-zero field, identify this construction with *ComplexComparisonPartII* §C5.2's
`GaussManin` target through the shared ordinary de Rham carrier and its defining Koszul connecting
map. Use the same connection carrier, left-form convention, integrability proof and functorial maps.
The broader algebraic construction here extends that shared target; analytic horizontal-section and
de Rham–Betti comparisons remain in *ComplexComparisonPartII*.

*Needs:* §0.0, §0.3, §1.1, §3.1; ComplexComparisonPartII §C5.2.

### 3.3 Explicit Čech–Lie–interior cocycle formula for `∇_{GM}`

* **Theorem ([KO68, §3, Theorem 2], [Kat70, (3.4.12)], [Kat72, (3.4.1.5)]):** Let `T = Spec A` and
  `S = Spec R` be affine with `S → T` smooth, let `π : X → S` be smooth, quasi-compact and
  separated, and let `𝒰 = {V_i}_{i ∈ I}` be a finite totally ordered affine open cover of `X`. Equip
  the Čech–de Rham bicomplex `C^{a, b} := C^a(𝒰, Ω^b_{X/S})` with total differential `d_{Tot}(ω) =
  d_{X/S}ω + (−1)^b δ_{Čech}ω` on `C^{a, b}`. For any `D ∈ Der_A(R, R)` and any family of
  `A`-derivations `D(i) ∈ Der_A(𝒪(V_i), 𝒪(V_i))` lifting `D`, define `∇̃(D) : Tot^m C^{•, •} → Tot^m
  C^{•, •}` on `ω ∈ C^a(𝒰, Ω^b_{X/S})` (`a + b = m`) by the sum of its `(a, b)`-component and `(a +
  1, b − 1)`-component:
  `(∇̃(D)ω)_{(a, b)}(i_0, …, i_a) := L_{D(i_0)}(ω(i_0, …, i_a)),`
  `(∇̃(D)ω)_{(a+1, b−1)}(i_0, …, i_{a+1}) := (−1)^b ι_{D(i_0) − D(i_1)}(ω(i_1, …, i_{a+1})).`
  Then `∇̃(D)` commutes with `d_{Tot}`, satisfies `∇̃(D)(r ω) = D(r)ω + r ∇̃(D)ω` for `r ∈ R`, is
  independent of the lifts `{D(i)}` up to cochain homotopy, and induces `∇_{GM, D}` on `H^m(Tot
  C^{•, •}) ≃ Γ(S, ℋ^m_{dR}(X/S))`. Here the affine intersections are affine. The intrinsic
  connection for a merely qcqs morphism remains defined by §3.2; any use of this cocycle formula for
  that wider scope must first pass through the resolution comparison of §0.0.
* **Iterated operator expansion ([Kat72, Lemma 3.4.2]):** For every `n ≥ 1` and `τ ∈ C^a(𝒰,
  Ω^b_{X/S})`, the `(a, b)`- and `(a + 1, b − 1)`-components of `∇̃(D)^n(τ)` are
  `(∇̃(D)^n(τ))_{(a, b)}(i_0, …, i_a) = L_{D(i_0)}^n(τ(i_0, …, i_a)),`
  `(∇̃(D)^n(τ))_{(a+1, b−1)}(i_0, …, i_{a+1}) = (−1)^b Σ_{k + ℓ = n − 1} L_{D(i_0)}^k ι_{D(i_0) −
  D(i_1)} L_{D(i_1)}^ℓ(τ(i_1, …, i_{a+1})).`

*Needs:* §0.2, §3.2.

### 3.4 Kodaira–Spencer class, Griffiths transversality, and the graded Gauss–Manin Higgs field

* **Definitions & Statements:** Let `X —π→ S —g→ T` be morphisms of schemes with `π` smooth and
  qcqs, and `g` smooth.
  1. **Kodaira–Spencer class and map ([Kat72, (1.1.1)–(1.1.3), Proposition 1.3.1, Corollary 1.3.2],
     [Ren26, 5.8]):**
     * Define the **Kodaira–Spencer class** `ρ_π ∈ Ext^1_{𝒪_X}(Ω^1_{X/S}, π^*Ω^1_{S/T}) ≃ H^1(X,
       T_{X/S} ⊗_{𝒪_X} π^*Ω^1_{S/T})` as the Yoneda extension class of `0 → π^*Ω^1_{S/T} → Ω^1_{X/T}
       → Ω^1_{X/S} → 0`, and the **Kodaira–Spencer morphism** `KS_π : T_{S/T} → R^1 π_* T_{X/S}`
       (equivalently a global section of `Ω^1_{S/T} ⊗_{𝒪_S} R^1 π_* T_{X/S}`).
     * Verify the sign convention between the cotangent and tangent exact sequences via §0.3
       ([Kat72, Proposition 1.2.1.12]): for local lifts `D(i) ∈ Γ(V_i, T_{X/T})` of `D ∈ Γ(U,
       T_{S/T})` and dual splittings `φ_i : Ω^1_{V_i/S} → Ω^1_{V_i/T}` (`⟨D(i), φ_i(η)⟩ = 0`), `⟨D,
       (φ_i − φ_j)(η)⟩ = −⟨D(i) − D(j), η⟩`; and prove that the connecting map `R^q π_*Ω^b_{X/S} →
       Ω^1_{S/T} ⊗_{𝒪_S} R^{q+1}π_*Ω^{b−1}_{X/S}` of `0 → π^*Ω^1_{S/T} ⊗ Ω^{b−1}_{X/S} →
       K^0/K^2(Ω^b_{X/T}) → Ω^b_{X/S} → 0` is given by cup-product with `ρ_π` ([Kat72, Corollary
       1.3.2]).
     * Prove compatibility of `KS_π` with flat base change on `S` and vanishing of `KS_π` on
       constant families `Y ×_T S → S` ([Ren26, Corollary 5.12 proof]).
  2. **Griffiths transversality ([Kat72, Proposition 1.4.1.6], [Ren26, Lemma 2.17(1)]):** For all `m
     ≥ 0` and `i ∈ ℤ`,
     `∇_{GM}(F^i_{Hdg} ℋ^m_{dR}(X/S)) ⊆ Ω^1_{S/T} ⊗_{𝒪_S} F^{i−1}_{Hdg} ℋ^m_{dR}(X/S).`
  3. **Graded Gauss–Manin Higgs field ([Kat72, Proposition 1.4.1.7, Corollary 1.4.1.9], [Ren26,
     Definition 2.21]):**
     * Griffiths transversality induces an `𝒪_S`-linear map, the **Higgs field** of `ℋ^m_{dR}(X/S)`,
       `θ = ⊕_{i ∈ ℤ} θ^i : ⊕_{i ∈ ℤ} gr^i_{F_{Hdg}} ℋ^m_{dR}(X/S) → Ω^1_{S/T} ⊗_{𝒪_S} ⊕_{i ∈ ℤ}
       gr^{i−1}_{F_{Hdg}} ℋ^m_{dR}(X/S),`
       satisfying the Higgs integrability relation `θ ∧ θ = 0 : gr^i_{F_{Hdg}} → Ω^2_{S/T} ⊗_{𝒪_S}
       gr^{i−2}_{F_{Hdg}}`.
     * **Identification with Kodaira–Spencer under `(HdR)` ([Kat72, Proposition 1.4.1.7]):** If `π`
       satisfies `(HdR)`, then under the canonical graded isomorphisms `gr^i_{F_{Hdg}} ℋ^m_{dR}(X/S)
       ≅ R^{m−i}π_*Ω^i_{X/S}`, the component `θ^i : gr^i_{F_{Hdg}} ℋ^m_{dR}(X/S) → Ω^1_{S/T} ⊗_{𝒪_S}
       gr^{i−1}_{F_{Hdg}} ℋ^m_{dR}(X/S)` coincides with the connecting map / Kodaira–Spencer
       cup-product `R^{m−i}π_*Ω^i_{X/S} → Ω^1_{S/T} ⊗_{𝒪_S} R^{m−i+1}π_*Ω^{i−1}_{X/S}` (and in the
       Čech model of §3.3, contraction with `D` sends `[τ]` for `τ ∈ Z^{m−i}(𝒰, Ω^i_{X/S, closed})`
       to the class of `(i_0, …, i_{m−i+1}) ↦ (−1)^i ι_{D(i_0) − D(i_1)}(τ(i_1, …, i_{m−i+1}))`).
       This displayed Čech formula is restricted to the stated closed representatives; the general
       Hodge class is treated by its filtered total cocycle and the connecting-map construction,
       without assuming that every class admits such a closed representative.
     * **Horizontality criterion ([Kat72, Corollary 1.4.1.9]):** For any horizontal `𝒪_S`-submodule
       `ℳ ⊆ ℋ^m_{dR}(X/S)` with induced filtration `F^i_{Hdg} ℳ := ℳ ∩ F^i_{Hdg} ℋ^m_{dR}(X/S)`,
       every `F^i_{Hdg} ℳ` is horizontal for `∇_{GM}` if and only if the induced map `gr^i_{F_{Hdg}}
       ℳ → Im(Ω^1_{S/T} ⊗ F^{i−1}_{Hdg} ℳ → Ω^1_{S/T} ⊗ ℳ) / Im(Ω^1_{S/T} ⊗ F^i_{Hdg} ℳ)` vanishes
       for all `i` (when `Ω^1_{S/T}` is flat, equivalently `θ_ℳ = 0 : ⊕_i gr^i_{F_{Hdg}} ℳ → ⊕_i
       Ω^1_{S/T} ⊗_{𝒪_S} gr^{i−1}_{F_{Hdg}} ℳ`).

*Needs:* §0.3, §§3.2–3.3.

---

## Layer 4: Degeneration criteria, base change, horizontality of `F^•_{conj}`, nilpotence bounds, and Hasse–Witt / `F`-zip structures

### 4.1 `E_1`-degeneration equivalences, Katz's base-change tautology, and generic spreading-out

* **Statements:**
  1. **Filtered-complex `E_1`-degeneration equivalences ([Del71, Proposition 1.3.2], [Ren26, Lemma
     2.19, Corollary 2.20]):**
     * For any complex `K^•` in an abelian category with a finite decreasing filtration `F^• K^•`,
       the spectral sequence `E_1^{i, j} = H^{i+j}(gr^i_F K^•) ⇒ H^{i+j}(K^•)` degenerates at `E_1`
       if and only if `H^m(F^i K^•) → H^m(K^•)` is a monomorphism for all `i, m`, if and only if `0
       → H^m(F^{i+1} K^•) → H^m(F^i K^•) → H^m(gr^i_F K^•) → 0` is short exact for all `i, m`.
     * Specializing to `π : X → S` smooth of relative dimension `d`, condition `(HdR)` is equivalent
       to injectivity of `ℝ^m π_*Ω^{≥ i}_{X/S} → ℋ^m_{dR}(X/S)` for all `i, m`, and to short
       exactness of
       `0 → ℝ^m π_*Ω^{≥ i+1}_{X/S} → ℝ^m π_*Ω^{≥ i}_{X/S} → R^{m−i}π_*Ω^i_{X/S} → 0`
       for all `i, m`.
  2. **Base-change stability of `E_{r_0}`-degeneration ([Kat72, Tautology 2.2.1.11]):** For a
     base-change-functorial filtered complex on `Y/Z`, if formation of `E_{r_0}` commutes with
     arbitrary base change `Z' → Z` and the spectral sequence degenerates at `E_{r_0}` over `Z`,
     then after every base change `Z' → Z` the spectral sequence degenerates at `E_{r_0}` and its
     formation from `E_{r_0}` onward commutes with arbitrary base change. In particular, if `π : X →
     S` is smooth of relative dimension `d` and satisfies `(LFBS)` and `(HdR)`, then for every `m ≥
     0` and `i ∈ ℤ`:
     * `ℋ^m_{dR}(X/S)` and `F^i_{Hdg} ℋ^m_{dR}(X/S) ≃ ℝ^m π_*Ω^{≥ i}_{X/S}` are finite locally free
       `𝒪_S`-modules,
     * `F^i_{Hdg} ℋ^m_{dR}(X/S)` is locally a direct summand of `ℋ^m_{dR}(X/S)` with `gr^i_{F_{Hdg}}
       ℋ^m_{dR}(X/S) ≅ R^{m−i}π_*Ω^i_{X/S}` (so `F^{m+1}_{Hdg} ℋ^m_{dR}(X/S) = 0`), and
     * `(LFBS)`, `(HdR)`, and the formation of `(ℋ^m_{dR}(X/S), F^•_{Hdg})` commute with arbitrary
       base change `u : S' → S`.
  3. **Characteristic-`0` projective degeneration and generic spreading out.** Prove the following
     specialization of [Del68, Théorème 5.5(i)(ii)]: for a smooth projective morphism over a
     `ℚ`-scheme, `(LFBS)` and `(HdR)` hold. The following comparison and reduction lemmas are part
     of this target, in the bounded-below realization of §0.0:
     * For a smooth projective variety over a characteristic-`0` field, descend to a finitely
       generated subfield, embed it in `ℂ`, and construct the bounded filtered algebraic-to-analytic
       de Rham comparison. Use the proper coherent GAGA comparison on each `Ω^a`, and the universal
       derivation to show that the induced maps of complexes commute with `d` as base-linear maps.
       Prove scalar-extension compatibility and descent by faithful field extension. A projective
       embedding makes the analytification compact Kähler; apply *ComplexKahlerGeometry* §§6.3, 8.1
       to get field-level `E_1` degeneration ([Del68, §5.2, pp. 120–121]). This target includes the
       specialization and filtered comparison; it does not apply coherent GAGA to a non-`𝒪_X`-linear
       differential.
     * For a finite-dimensional local `ℂ`-algebra `A` with maximal ideal `𝔪` and residue-field
       identification `A/𝔪 ≃ ℂ` and a smooth projective `Y/A`, prove that the analytic relative de
       Rham complex resolves the constant sheaf `A` by reduction through the maximal-ideal
       filtration ([Del68, Lemma 5.5.3]). Compare the filtered algebraic and analytic complexes by
       the preceding termwise construction. Establish the length inequalities (5.5.4)–(5.5.7):
       field-level degeneration forces equality, and [Del68, (3.5.1)] then gives freeness of each
       Hodge cohomology module and degeneration over `A`.
     * Prove finite-presentation descent, reduction to Artinian quotients of completed local
       Noetherian characteristic-`0` bases, and the formal-functions and cohomology/base-change
       comparisons used in [Del68, proof of Théorème 5.5, pp. 123–125]. Deduce `(LFBS)` and `(HdR)`
       for the stated arbitrary `ℚ`-base by approximation and faithful flatness of completion. These
       relative reductions are targets here; field-level degeneration alone is not being used as a
       substitute for them.
     Using this input and the cohomology-and-base-change and generic-flatness results identified in
     the supplier contracts, prove: let `R` be a finitely generated `ℤ`-algebra that is a
     characteristic-`0` integral domain, let `S` be a smooth `R`-scheme of finite type, and let `π:X
     → S` be smooth and projective. There exists `0≠ a∈ R` such that after base change to `R[1/a]`
     the following hold ([Kat72, (5.0.1)], [Ren26, Lemma 2.25]):
     * `R[1/a]` is smooth over `ℤ`;
     * `(LFBS)` holds for `π_{R[1/a]}`;
     * `(HdR)` holds for `π_{R[1/a]}` and for every fiber `π_{κ(𝔭)} : X_{κ(𝔭)} → S_{κ(𝔭)}` over `𝔭 ∈
       Spec R[1/a]`;
     * each `ℋ^m_{dR}(X_{R[1/a]}/S_{R[1/a]})` is finite locally free with `F^i_{Hdg}` locally a
       direct summand, and its restriction to `S_{κ(𝔭)}` is canonically isomorphic to
       `ℋ^m_{dR}(X_{κ(𝔭)}/S_{κ(𝔭)})`.

*Needs:* §0.0, §3.1; SchemeAndStackFoundations §§0.8–0.9, 2.6, 4.9, 4.12; JacobianChallenge
§§C.1–C.2; ComplexKahlerGeometry §§6.3, 8.1; ComplexComparisonPartII §§C1.9, C5.2.

* **Degeneration check:** For `K=[k —1→ k]` in degrees `0,1` with its stupid decreasing filtration,
  `E_1^{0,0}=E_1^{1,0}=k` and `d_1=1`. Also `H^1(F^1K)=k → H^1(K)=0` is not injective. This tests
  the finite-filtered-complex equivalence in (1). In positive characteristic, `(HdR)` remains the
  written per-statement hypothesis; this check does not assert degeneration for a geometric family.

### 4.2 `E_2`-degeneration and base change of the conjugate spectral sequence

* **Theorem ([Kat72, Proposition 2.3.2, Corollary 2.3.2.16], [Wed08, (1.11)], [Ren26, Lemma
  2.24]):** Let `S` be an `𝔽_p`-scheme and let `π : X → S` be a proper smooth morphism satisfying
  `(LFBS)` and `(HdR)`. Then:
  1. The conjugate spectral sequence `conjE_2^{a, b} ≃ F^*_{abs, S} R^a π_*Ω^b_{X/S} ⇒
     ℋ^{a+b}_{dR}(X/S)` degenerates at `E_2`.
  2. For all integers `m ≥ 0` and `a ≥ 0`, the subsheaf `F^a_{conj} ℋ^m_{dR}(X/S)` is locally a
     direct summand of the finite locally free `𝒪_S`-module `ℋ^m_{dR}(X/S)`, and the inverse Cartier
     isomorphism of §2.4 induces an isomorphism of finite locally free `𝒪_S`-modules
     `C^{−1}_{X/S} : F^*_{abs, S} R^a π_*Ω^{m−a}_{X/S} ≅ gr^a_{F_{conj}} ℋ^m_{dR}(X/S)`
     (for `0 ≤ a ≤ m`, and `0` otherwise).
  3. Formation of the conjugate spectral sequence and of the conjugate filtration `F^•_{conj}
     ℋ^m_{dR}(X/S)` commutes with arbitrary base change `u : S' → S`.

*Needs:* §2.4, §4.1.

### 4.3 Horizontality of `F^•_{conj}`, vanishing of graded `p`-curvature, and Deligne–Katz nilpotence bound

* **Theorem ([Kat72, (2.3.0), (3.1.1)–(3.1.3)], [Kat70, Corollary 7.5], [Ren26, Lemma 2.17(2)]):**
  Let `X —π→ S —g→ T` be smooth morphisms of `𝔽_p`-schemes with `π` qcqs. Then:
  1. **Horizontality of the conjugate spectral sequence:** For every `r ≥ 2`, the terms `conjE_r^{a,
     b}` carry canonical integrable `T`-connections making `d_r` horizontal and inducing `∇_{GM}` on
     the abutment `ℋ^{a+b}_{dR}(X/S)`. In particular, the conjugate filtration is **horizontal** for
     `∇_{GM}`:
     `∇_{GM}(F^i_{conj} ℋ^m_{dR}(X/S)) ⊆ Ω^1_{S/T} ⊗_{𝒪_S} F^i_{conj} ℋ^m_{dR}(X/S) (∀ m ≥ 0, i ∈
     ℤ).`
  2. **Vanishing of `p`-curvature on `conjE_r^{a, b}` (`r ≥ 2`):** The induced connection on
     `conjE_2^{a, b} ≃ R^a π^{(p)}_*Ω^b_{X^{(p)}/S}` has **`p`-curvature zero** (whenever the
     additional base-change hypothesis in §2.4(3) holds, its absolute-Frobenius description is the
     canonical pullback connection annihilating `F_{abs,S}^{−1}R^a π_*Ω^b_{X/S}`; [Kat72, Remark
     2.3.1.3]), and hence the induced `p`-curvature vanishes on `conjE_r^{a, b}` for all `r ≥ 2` and
     on every graded piece `gr^i_{F_{conj}} ℋ^m_{dR}(X/S)`. To construct the zero-`p`-curvature
     connection without an absolute-Frobenius-flatness assumption, factor the absolute Frobenius
     through `F_{S/T}:S → S^{(p/T)}`. The square defining the corresponding twist of `X` is
     cartesian over `S^{(p/T)}`, and `F_{S/T}` is finite locally free. Flat base change realizes the
     `E_2` sheaves as relative-Frobenius pullbacks; their canonical connections have zero
     `p`-curvature. Prove this comparison before passing to horizontal differentials and
     subquotients. The absolute-Frobenius rewriting is used only under the additional hypothesis of
     §2.4(3) ([Kat72, (2.3.1.3), (3.1.1)]).
  3. **Shift of `F^•_{conj}` by `ψ_p`:** By §1.3, the `p`-curvature `ψ_p` of `(ℋ^m_{dR}(X/S),
     ∇_{GM})` satisfies
     `ψ_p(F^i_{conj} ℋ^m_{dR}(X/S)) ⊆ F^*_{abs, S}Ω^1_{S/T} ⊗_{𝒪_S} F^{i+1}_{conj} ℋ^m_{dR}(X/S),`
     inducing an `𝒪_S`-linear graded map
     `gr^i_{F_{conj}} ψ_p : gr^i_{F_{conj}} ℋ^m_{dR}(X/S) → F^*_{abs, S}Ω^1_{S/T} ⊗_{𝒪_S}
     gr^{i+1}_{F_{conj}} ℋ^m_{dR}(X/S).`
  4. **Deligne–Katz nilpotence bound ([Kat70, Corollary 7.5]):** Let `h(m)` be the number of
     integers `a ∈ {0, …, m}` such that `R^a π^{(p)}_*Ω^{m−a}_{X^{(p)}/S} ≠ 0`. Then
     `(ℋ^m_{dR}(X/S), ∇_{GM}) ∈ Nilp^{h(m)}(S/T)`; in particular, `(ℋ^m_{dR}(X/S), ∇_{GM}) ∈
     Nilp^{m+1}(S/T)` (and `∈ Nilp^{min(m+1, d+1)}(S/T)` when `π` is proper of relative dimension
     `d`).

*Needs:* §1.3, §2.4, §§3.2–3.3.

### 4.4 Hasse–Witt operations, de Rham `F`-zips, and Hodge–conjugate transversality

* **Definitions & Statements:** Let `S` be an `𝔽_p`-scheme and let `π : X → S` be a proper smooth
  morphism satisfying `(LFBS)` and `(HdR)`.
  1. **Classical and higher Hasse–Witt operations ([Kat72, Proposition 2.3.4.1.5, Corollary
     2.3.4.1.7, Proposition 2.3.4.2.2, Corollaries 2.3.4.3–2.3.4.4]):**
     * Define the `m`-th **Hasse–Witt operation** `HW_m : F^*_{abs, S} R^m π_*𝒪_X → R^m π_*𝒪_X` as
       the composite
       `F^*_{abs, S} R^m π_*𝒪_X —C^{−1}_{X/S}, ≅ → F^m_{conj} ℋ^m_{dR}(X/S) ↪ ℋ^m_{dR}(X/S) ↠
       gr^0_{F_{Hdg}} ℋ^m_{dR}(X/S) ≅ R^m π_*𝒪_X,`
       whose composite with the canonical semilinear map `R^m π_*𝒪_X → F^*_{abs,S}R^m π_*𝒪_X`, `v ↦
       1⊗ v`, is the Frobenius action `R^m π_*(F^#_{abs,X})`.
     * Prove that `ker(HW_m) ≃ F^m_{conj} ℋ^m_{dR}(X/S) ∩ F^1_{Hdg} ℋ^m_{dR}(X/S)`, and that `HW_m`
       is an isomorphism if and only if the sum map `F^1_{Hdg} ℋ^m_{dR}(X/S) ⊕ F^m_{conj}
       ℋ^m_{dR}(X/S) → ℋ^m_{dR}(X/S)` is an isomorphism.
     * For each `0 ≤ i < m` such that `h(i) : F^{m−i}_{conj} ℋ^m_{dR}(X/S) → ℋ^m_{dR}(X/S) /
       F^{i+1}_{Hdg} ℋ^m_{dR}(X/S)` is an isomorphism, construct the unique `(i+1)`-st Hasse–Witt
       operation `HW_m(i+1) : F^*_{abs, S} R^{m−i−1}π_*Ω^{i+1}_{X/S} → R^{m−i−1}π_*Ω^{i+1}_{X/S}`
       making [Kat72, (2.3.4.2.4)] commute, and prove that `F^{m−i−1}_{conj} ⊕ F^{i+2}_{Hdg} ≅
       ℋ^m_{dR}(X/S)` if and only if `HW_m(i+1)` is an isomorphism.
  2. **De Rham `F`-zips and ordinarity, in Wedhorn's convention ([Wed08, Definitions 1.7, 1.12,
     1.13], [Ren26, Definitions 3.1–3.2, Example 3.3, Lemma 3.6]):**
     * Define an `F`-zip over an `𝔽_p`-scheme `S` to be a tuple `(ℳ,C^•,D_•,φ_•)`, where `ℳ` is
       finite locally free, `C^•` is a descending filtration of `F^*_{abs,S}ℳ`, `D_•` is an
       ascending filtration of `ℳ`, both are locally finite, exhaustive and separated by locally
       direct summands, and `φ_i: gr^i_C ≅ gr_i^D` is `𝒪_S`-linear. A morphism is an `𝒪_S`-linear
       map `f:ℳ → ℳ'` preserving `D`, whose pullback `F^*f` preserves `C`, and whose induced graded
       maps commute with the `φ_i`. Prove composition, identities and arbitrary base-change
       functoriality. The location of `C` on `F^*ℳ` is part of this definition ([Wed08, Definition
       1.13]).
     * Package `(ℋ^m_{dR}(X/S), C^•, D_•, φ_•)` into an **`F`-zip over `S`**, where `C^i :=
       F^*_{abs, S}(F^i_{Hdg} ℋ^m_{dR}(X/S))` is a descending filtration by local direct summands,
       `D_i := F^{m−i}_{conj} ℋ^m_{dR}(X/S)` is an ascending filtration by local direct summands,
       and `φ_i : gr^i_C ≅ gr_i^D` is induced by `C^{−1}_{X/S}` composed with `F^*_{abs,
       S}(gr^i_{F_{Hdg}} ≅ R^{m−i}π_*Ω^i_{X/S})`.
     * Call an `F`-zip `(ℳ, C^•, D_•, φ_•)` over `S` to be **ordinary** if `F^*_{abs, S}(D_{i−1}) ⊕
       C^i ≅ F^*_{abs, S}(ℳ)` for all `i ∈ ℤ`. Prove that over `S = Spec k` with `k` a **perfect**
       field of characteristic `p > 0`, ordinarity of the de Rham `F`-zip implies opposite-flag
       transversality before Frobenius pullback:
       `F^i_{Hdg} H^m_{dR}(X/k) ⊕ F^{m−i+1}_{conj} H^m_{dR}(X/k) = H^m_{dR}(X/k) (∀ i ∈ ℤ),`
       in particular `F^i_{Hdg} H^m_{dR}(X/k) ∩ F^{m−i+1}_{conj} H^m_{dR}(X/k) = 0` ([Ren26, Lemma
       3.6]).

*Needs:* §4.2.

  * **Non-example:** For a supersingular elliptic curve `E` over a field `k` of characteristic `p >
    0`, `HW_1 = 0`, so `F^1_{Hdg} H^1_{dR}(E/k) = F^1_{conj} H^1_{dR}(E/k)` has dimension `1` and
    `F^1_{Hdg} ⊕ F^1_{conj} → H^1_{dR}(E/k)` fails to be an isomorphism ([Kat72, §2.3.4]).

---

## Layer 5: Katz's `p`-curvature formula and Picard–Fuchs consequences

### 5.1 Local Cartier-lifting congruence via Hochschild's identity

* **Proposition ([Kat72, Proposition 3.5.0, Calculation 3.5.5]):** Let `S = Spec R` be an affine
  `𝔽_p`-scheme and let `V = Spec B` be an affine scheme equipped with an étale `S`-morphism `V →
  𝔸^d_S` defined by local coordinates `x_1, …, x_d ∈ B`.
  1. Construct the unique `p`-semilinear graded ring endomorphism `ℱ : Ω^•_{V/S} → Ω^•_{V/S}` (`ℱ(h
     ω) = h^p ℱ(ω)` for `h ∈ B`, `ℱ(ω ∧ τ) = ℱ(ω) ∧ ℱ(τ)`) satisfying `ℱ(1) = 1` and `ℱ(dx_k) =
     x_k^{p−1} dx_k` for `1 ≤ k ≤ d`, and verify that `ℱ` takes values in `ker(d_{V/S})` and lifts
     `C^{−1}_{V/S} ∘ σ_{V/S}^* : Ω^b_{V/S} → ℋ^b(F_{V/S,*}Ω^•_{V/S})` ([Kat72, (3.4.1.8)–(3.4.1.9),
     (3.5.0.1)]).
  2. Let `D ∈ Der_{𝔽_p}(R, R)`, let `P ∈ Der_{𝔽_p}(B, B)` be any derivation extending `D`, and let
     `Q ∈ Der_{𝔽_p}(B, B)` be the unique derivation extending `D` such that `Q(x_1) = … = Q(x_d) =
     0`. Prove that for every integer `b ≥ 1` and every `τ ∈ Ω^b_{B/R}`,
     `Σ_{k + ℓ = p − 1} L_P^k ι_{P − Q} L_Q^ℓ(ℱ(τ)) − ι_{P^p − Q^p}(ℱ(τ)) + ℱ(ι_{P − Q}(τ)) ∈
     d_{B/R}(Ω^{b−2}_{B/R})`
     (interpreting `Ω^{−1}_{B/R} := 0`, so for `b = 1` the left-hand side is identically `0` in `B`
     by Hochschild's identity §0.4).

*Needs:* §0.2, §0.4, §2.2, §3.3.

### 5.2 Katz's `p`-curvature formula

* **Theorem (Katz's `p`-curvature formula; [Kat72, Theorem 3.2 and §§3.4–3.5], with the corrected
  sign specified in Convention 6):**
  Let `T` be an `𝔽_p`-scheme, let `g : S → T` be a smooth morphism, and let `π : X → S` be a proper
  smooth morphism satisfying `(LFBS)` and `(HdR)`. For all integers `q, j ≥ 0` with `n = q + j`, the
  diagram of finite locally free `𝒪_S`-modules
  ```text
  F_S^* gr^j_Hdg ℋ^n_dR(X/S) ──−F_S^*(θ^j)──→ F_S^*Ω^1_{S/T} ⊗ F_S^* gr^{j−1}_Hdg ℋ^n_dR(X/S)
            │ C^{−1}_{X/S}, ≅                        │ id ⊗ C^{−1}_{X/S}, ≅
            ↓                                        ↓
  gr^q_conj ℋ^n_dR(X/S) ────gr^q_conj ψ_p────→ F_S^*Ω^1_{S/T} ⊗ gr^{q+1}_conj ℋ^n_dR(X/S)
  ```
  commutes, where `F_S` abbreviates `F_{abs,S}`, `gr_Hdg` and `gr_conj` abbreviate `gr_{F_{Hdg}}`
  and
  `gr_{F_{conj}}`, and tensor products are over `𝒪_S`; and where:
  * `θ^j = gr^j_{F_{Hdg}} ∇_{GM} : gr^j_{F_{Hdg}} ℋ^n_{dR}(X/S) → Ω^1_{S/T} ⊗_{𝒪_S}
    gr^{j−1}_{F_{Hdg}} ℋ^n_{dR}(X/S)` is the graded Gauss–Manin Higgs field of §3.4 (equal under
    `gr^j_{F_{Hdg}} ℋ^n_{dR}(X/S) ≅ R^q π_*Ω^j_{X/S}` to cup-product with the Kodaira–Spencer class
    `ρ_π`, with `gr^{−1}_{F_{Hdg}} = 0` for `j = 0`);
  * the top arrow incorporates the canonical tensor compatibility `F^*_{abs, S}(Ω^1_{S/T} ⊗_{𝒪_S}
    gr^{j−1}_{F_{Hdg}}) ≅ F^*_{abs, S}Ω^1_{S/T} ⊗_{𝒪_S} F^*_{abs, S} gr^{j−1}_{F_{Hdg}}` and carries
    the **universal minus sign `−1`** (independent of `q` and `j`);
  * the left vertical arrow is the composite `F^*_{abs, S} gr^j_{F_{Hdg}} ℋ^n_{dR}(X/S) ≅ F^*_{abs,
    S} R^q π_*Ω^j_{X/S} —C^{−1}_{X/S}, ≅ → gr^q_{F_{conj}} ℋ^n_{dR}(X/S)` of §4.1 and §4.2, and
    analogously for the right vertical arrow (both targets vanishing when `j = 0`).
* **Sign.** In the Čech model of §3.3 on étale-coordinatized affine opens `{V_i}`, contracting
  `ψ_p(D)` on a lifted `(q, j)`-cocycle `ℱ_{i_0}(τ)` via `[Kat72, (3.4.2.4)]` introduces an outer
  factor `(−1)^j`, and §5.1 contributes `−ℱ(ι_{D(i_0) − D(i_1)}(τ))`, yielding `−ℱ((−1)^j ι_{D(i_0)
  − D(i_1)}(τ))`. Because `(−1)^j ι_{D(i_0) − D(i_1)}(τ)` is already the `(q+1, j−1)`-cocycle
  representing `+θ^j(D)([τ])` by §3.3, the resulting class is `−C^{−1}_{X/S}(F^*_{abs,
  S}(θ^j(D)([τ])))`, not `(−1)^{j+1} C^{−1}_{X/S}(F^*_{abs, S}(θ^j(D)([τ])))`.

*Needs:* §3.4, §§4.2–4.3, §5.1.

**Checks.**

- **Legendre calculation (`b = 1`).** Use the smooth proper model of
  `y²=x(x−1)(x−λ)` over `𝔽_5[λ,1/(λ(1−λ))]`, and `D=∂_λ`. Put `ω=[dx/y]`. The second-kind class
  `η` is represented on `U=E\{∞}` and `V=E\{(0,0)}` by `x dx/y` and `(λ/x) dx/y`, with overlap
  function `−2y/x` in §3.3's total-complex convention; indeed `d(2y/x)=(x−λ/x) dx/y`.
  In the frame `(ω,η)`, with columns giving the derivatives of the basis vectors, the connection is
  `G=[[-1/(2(λ−1)),−1/(2(λ−1))],[1/(2λ(λ−1)),1/(2(λ−1))]]`.
  Hence `θ(ω)=dλ ⊗ bar(η)/(2λ(λ−1))`, where `bar(η)` is the Hodge quotient class. At `λ=2` this
  coefficient is `4`, and the coefficient of its negative Frobenius pullback is `1`, rather than `4`.
  Independently compute `G_0=I`, `G_{r+1}=D(G_r)+G G_r`: since `D^5=0`, this gives
  `ψ_5(D)|_{λ=2}=G_5|_{λ=2}=[[1,1],[4,4]]`. On this fiber Cartier sends both `ω` and `η` to
  `3ω′`. The Cartier frames are `u=C⁻¹(F^*ω)=2ω mod F^1_conj` and
  `v=C⁻¹(F^*bar(η))=2ω+3η ∈ F^1_conj`. The matrix gives `ψ_5(D)(u)=v`, so the graded bottom
  coefficient is `1=−4^5`, agreeing with the top arrow.
- **Local two-form sign (`b = 2`).** In §5.1 take `R=𝔽_3`, `B=𝔽_3[x,y]`, `D=0`, `Q=0`,
  `P=∂_x`, and `τ=dx ∧ dy`. Then `ℱ(τ)=x²y² dx ∧ dy`, `P³=Q³=0`,
  `L_P²ι_P(ℱ(τ))=2y²dy`, and `ℱ(ι_Pτ)=y²dy`. The displayed expression is
  `2y²dy+y²dy=0=d(0)`. Changing its last plus sign to minus leaves `y²dy`, which is not exact:
  its Cartier image is `dy′≠0`. This is a fixed nonzero-contraction instance of [Kat72, Calculation
  3.5.5].
- A characteristic-2 check cannot separate the two signs; strict exterior alternation is tested
  separately (Convention 2).

### 5.3 Prime-to-`p` equivariant decomposition and horizontality of the Hodge filtration

* **Statements:**
  1. **Equivariant Katz formula for prime-to-`p` group actions ([Kat72, (3.2.1)–(3.2.4), Theorem
     3.3]):** Under the hypotheses of §5.2, let `G` be a finite group with `gcd(|G|, p) = 1` acting
     on `X` by `S`-automorphisms, let `k ⊆ Γ(T, 𝒪_T)` be a field of characteristic `p`, and let `χ :
     G → GL(W)` be an absolutely irreducible finite-dimensional `k`-representation with central
     idempotent `P(χ) := (deg χ)/|G| Σ_{γ ∈ G} tr(χ(γ^{−1})) γ ∈ k[G]` and Frobenius-twisted
     representation `χ^{(p)}`. Prove:
     * `G` acts horizontally on `(ℋ^n_{dR}(X/S),∇_{GM})` and preserves both filtrations. For any
       relevant `k[G]`-module sheaf `ℳ`, let `Fr_ℳ:ℳ → F^*_{abs,S}ℳ` be the semilinear map `m ↦ 1⊗
       m`. Then `F^*_{abs,S}(P(χ))=P(χ^{(p)})` as operators on the pulled-back representation, or
       equivalently `Fr_ℳ∘ P(χ)=P(χ^{(p)})∘Fr_ℳ` ([Kat72, (3.3.1)]);
     * Katz's commutative square of §5.2 restricts to a commutative diagram of finite locally free
       isotypic direct summands:
       `(id ⊗ C^{−1}_{X/S}) ∘ (−F^*_{abs, S}(θ^j|_{P(χ) gr^j_{F_{Hdg}}})) = (gr^q_{F_{conj}}
       ψ_p)|_{P(χ^{(p)}) gr^q_{F_{conj}}} ∘ C^{−1}_{X/S}.`
  2. **Vanishing `p`-curvature implies horizontality of `F^•_{Hdg}` ([Kat72, Corollary 3.3.2]):** In
     the setting of (1), assume further that `F_{abs, S}^# : 𝒪_S → 𝒪_S` is injective (i.e., `S` is
     reduced). If `ψ_p = 0` on `P(χ^{(p)})ℋ^n_{dR}(X/S)` (in particular, for `G = {1}`, if `ψ_p = 0`
     on `ℋ^n_{dR}(X/S)`), then `θ = 0` on `P(χ)ℋ^n_{dR}(X/S)` and every induced Hodge step
     `F^i_{Hdg}(P(χ)ℋ^n_{dR}(X/S))` is horizontal for `∇_{GM}`.
  3. **Arithmetic spreading-out criterion for vanishing Higgs field ([Kat72, Theorem 5.1 proof,
     (5.1.2.1)]):** Let `R` be a finitely generated `ℤ`-algebra that is an integral domain of
     characteristic `0`, let `S` be a smooth integral `R`-scheme of finite type, and let `π : X → S`
     be a smooth projective morphism satisfying `(LFBS)` and `(HdR)` (as holds after inverting a
     single `0 ≠ a ∈ R` by §4.1). If there exists a set `𝒫` of maximal ideals `𝔭 ⊂ R` with `⋂_{𝔭 ∈
     𝒫} 𝔭 = (0)` (for example, any infinite set of maximal ideals when `dim R = 1`) such that for
     every `𝔭 ∈ 𝒫` the reduction `(ℋ^n_{dR}(X_{κ(𝔭)}/S_{κ(𝔭)}), ∇_{GM})` has vanishing `p`-curvature
     over `S_{κ(𝔭)} / κ(𝔭)`, then the Higgs field `θ` on `ℋ^n_{dR}(X/S)` vanishes identically on
     `S`, and every `F^i_{Hdg} ℋ^n_{dR}(X/S)` is horizontal for `∇_{GM}`.

*Needs:* §3.4, §5.2.

### 5.4 Vanishing-order transfer and `p`-curvature bounds for `g`-integral formal horizontal sections

* **Definitions & Statements:**
  1. **Order of vanishing along a section ([Ren26, Definition 2.22]):** For a smooth morphism `S →
     Spec R`, a section `s ∈ S(R)` with ideal sheaf `ℐ_s := ker(𝒪_S → s_*𝒪_{Spec R})`, an integer `N
     ≥ 0` (setting `ℐ_s^m := 𝒪_S` for `m ≤ 0`), and a quasi-coherent `𝒪_S`-module `ℰ`, say that a
     local section `w ∈ ℰ(U)` **vanishes to order `N` along `s`** on `U` if `w ∈ (ℐ_s^N ℰ)(U)`, and
     that an `𝒪_S`-linear map `α : ℰ_1 → ℰ_2` vanishes to order `N` along `s` on `U` if `α(ℰ_1|_U) ⊆
     (ℐ_s^N ℰ_2)|_U`.
  2. **Frobenius order lemma and vanishing-order transfer.** First prove: locally along a section of
     a smooth morphism over a reduced `𝔽_p`-algebra, `a^p ∈ℐ_s^N` implies `a∈ℐ_s^{⌈N/p⌉}`. Work in
     neighborhoods on which the section is a closed immersion. The associated graded algebra is
     `Sym(ℐ_s/ℐ_s^2)`, locally a polynomial algebra over the reduced base; a nonzero leading form in
     degree `r` has nonzero `p`-th power in degree `pr`. At a point over a field use the maximal
     ideal of the regular local ring `𝒪_{S,s}` and its polynomial associated graded.
     Apply this coefficientwise to the Frobenius pullback of a map of finite locally free sheaves
     and the square in §5.2: let `R` be reduced of characteristic `p`, `S/R` smooth with a section
     `s∈ S(R)`, and `π:X → S` proper smooth satisfying `(LFBS)` and `(HdR)`. For `n=q+j`, if
     `gr^q_{F_{conj}}ψ_p` vanishes to order `N` along `s` near its image, then `θ^j` vanishes to
     order `⌈N/p⌉` there. The local-stalk statement also holds at any point over a field. This is a
     deduction from §5.2 and the order lemma; [Ren26, Lemma 2.23] states the weaker floor bound, and
     [LL25, §4.3, proof of Theorem 4.1.1] uses the corresponding transfer.

  3. **`g`-integral and `ω(p)`-integral formal horizontal sections and their `p`-curvature estimate
     ([LL25, §2.2], [Ren26, Definitions 2.5–2.8, Lemmas 2.7, 2.11, 2.12, 2.15]):**
     * Let `R` be an integral domain of characteristic `0` with fraction field `K = Frac(R)`, let `S
       = Spec A` be a smooth affine `R`-scheme with a section `s ∈ S(R)` whose ideal `I_s ⊂ A` is
       generated by a regular sequence `x_1, …, x_d` with `I_s`-adic completion `Â_{I_s} ≃ R[[x_1,
       …, x_d]]`, and let `(ℰ, ∇)` be an integrable `R`-connection on a finite free `A`-module `M =
       ⊕_{i=1}^r A e_i`.
     * Prove existence and uniqueness of the **formal horizontal section** `ṽ_K = Σ_{i=1}^r f_i e_i
       ∈ M ⊗_A K[[x_1, …, x_d]]` satisfying `∇̂(ṽ_K) = 0` and `f_i(0) = v_i ∈ K` for any initial
       value `v_K = Σ_{i=1}^r v_i e_i(s_K)` ([Bos01, §3.4.1], [LL25, Proposition 2.2.1], [Ren26,
       Definition 2.5]).
     * For a function `g : {primes} → ℕ` and `v = Σ_{i=1}^r v_i e_i(s)` with `v_i ∈ R`, define
       `ṽ_K` to be **`g`-integral** if for every `1 ≤ i ≤ r` and every multi-index `α ∈ ℕ^d`, the
       coefficient of `x^α` in `f_i ∈ K[[x_1, …, x_d]]` lies in `R_{|α|} := R[1/q | q prime, |α| ≥
       g(q) + 1] ⊆ K`, and **`ω(p)`-integral** if it is `g`-integral for some `g` with `lim_{p → ∞}
       g(p)/p = ∞` ([Ren26, (2.6.4)–(2.6.5), Definition 2.8]; prove equivalence with the
       completed-subring definition of [LL25, Definition 2.2.5] up to replacing `g` by `⌊g / 2⌋`,
       [Ren26, Lemma 2.7, Remark 2.9], and prove that integrality over `R[1/N][[x_1, …, x_d]]`
       implies `ω(p)`-integrality, [Ren26, Lemma 2.12]).
     * **Mod-`𝔭` `p`-curvature vanishing estimate ([Ren26, Lemma 2.15]):** Suppose `ṽ_K` is
       `g`-integral, and let `𝔭 ⊂ R` be a prime ideal whose residue field `κ(𝔭) = Frac(R/𝔭)` has
       characteristic `p > 0` (e.g. any maximal ideal of `R` when `R` is finitely generated over
       `ℤ`). Write `ṽ_{R_𝔭} := Σ_{i=1}^r f_i^{< g(p)} e_i ∈ M ⊗_R R_𝔭` for the truncation to total
       degree `< g(p)`, and `w̄ ∈ M ⊗_R κ(𝔭)` for any lift modulo `I_{s, κ(𝔭)}^{g(p)}` of its
       reduction modulo `𝔭` (note `w̄(s_{κ(𝔭)}) = v̄` whenever `g(p) ≥ 1`). Then for every
       derivation `∂ ∈ Der_{κ(𝔭)}(A ⊗_R κ(𝔭), A ⊗_R κ(𝔭))`,
       `ψ_p(∂)(w̄) ∈ I_{s, κ(𝔭)}^{g(p) − p} · (M ⊗_R κ(𝔭)).`

*Needs:* §1.2, §4.1, §5.2; Mathlib `MvPowerSeries`, `AdicCompletion`.

**Check (reducedness).** Reducedness of `R` cannot be dropped when `s ∈ S(R)` is a section over a
general `𝔽_p`-algebra: over `R = 𝔽_p[ε]/(ε^2)` with `S = 𝔸^1_R = Spec R[x]` and `ℐ_s = (x)`, a
multiplication coefficient `ε ∈ R[x]` satisfies `ε^p = 0 ∈ ℐ_s^N` for every `N ≥ 1`, while `ε ∉
ℐ_s^1`.

---

## Provenance: existing formalizations outside Tau Ceti

This section is secondary: it maps existing Lean code to targets and prescribes nothing. The
Apache-2.0 repository AxiomMath, *The Stacks Project in Lean* [Stx], formalizes the Stacks Project
on Mathlib. Its README reports proofs without `sorry`; its `StacksFrontier` tier is written by
AI agents and kept apart from the human-reviewed `StacksCore` tier. The pinned toolchain and
Mathlib dependency are v4.35.0. It is not a dependency: a statement read there is compared
with the target here before it is used, adaptation is agreed with its maintainers first, and adapted
code keeps its Apache-2.0 notices.

- `StacksFrontier/RingTheory/DeRham/Cartier` constructs the inverse Cartier map
  `C⁻¹ : Ω^i_{B/A} → H^i(F_*Ω^•_{B/A})` for a ring map `A → B` of characteristic `p`, and proves it
  bijective when `B` has Frobenius coordinates over `A`: a Frobenius-coordinate affine case of §2.2.
- `StacksFrontier/AlgebraicGeometry/DeRham/HodgeFiltration` defines the Hodge filtration as the
  image of the hypercohomology of the stupid truncations and the Hodge-to-de Rham spectral
  sequence `E_1^{p,q} = H^q(X, Ω^p)` (Stacks, Tags 0FM8, 0FLK): material of §3.1.
- `StacksFrontier/AlgebraicGeometry/DeRham/GaussManinConnection.lean` builds the Gauss–Manin
  connection on `ℋ^q_dR(X/Y)` for a qcqs smooth `X → Y` over `S` with flat `ℋ^q_dR(X/Y)`, as the
  `d_1` of the Katz–Oda spectral sequence (Stacks, Tags 0FMM, 0FMN; `KatzOda*.lean`): the
  flat-cohomology case of §3.2.

## Scope and ownership

This roadmap owns the scheme-level ordinary de Rham realization and its comparisons, the Katz–Oda
connection, Kodaira–Spencer and Griffiths identities, Hodge and conjugate filtrations, Hasse–Witt
operations and de Rham `F`-zips, the graded Katz formula, and the stated Picard–Fuchs consequences.
The targets are formalizations of known mathematics. The scheme-level statements glue and compare
the affine interfaces cited below.

* *DerivedDeRhamCohomology* owns the ordinary affine de Rham DGA, classical affine Cartier theorem,
  cotangent/derived de Rham constructions, and base-linear derived-sheaf adapter. Here §§0.0–0.1 and
  §2.2 give the bounded-below scheme realization and the indicated comparisons. The
  characteristic-`0` degeneration and spreading theorem is a target of §4.1.
* *CrystallineCohomology* and *FormalConnectionsOpers* own the affine connection carriers and
  evaluation APIs. *PCurvature* owns affine `p`-curvature, tensor/dual laws, nilpotence and Cartier
  descent. Layer 1 globalizes those interfaces and compares their exterior-complex and left-form
  conventions; it does not introduce competing affine definitions.
* Divided powers, crystalline sites, de Rham–Witt complexes and logarithmic structures stay with
  *CrystallineCohomology* and its second part. All morphisms `X → S` here are without a boundary
  divisor. Logarithmic extensions and crystalline lifts are outside this roadmap.
* *ComplexComparisonPartII* §C5.2 retains its characteristic-zero `GaussManin` and
  `artinDeRhamBetti` interfaces. Section 3.2 extends the shared algebraic connection construction,
  and §4.1 compares its Artinian realization with that canonical comparison on their common domain.
  Both roadmaps use the same carriers and defining maps.
* *PELModuli* §M2.10 defines the same Kodaira–Spencer extension class of a smooth morphism and
  specializes it to abelian schemes and their moduli. Section 3.4 constructs the class and map for
  an arbitrary smooth qcqs morphism over a smooth base, with no moduli or abelian-scheme input; the
  two definitions are the same Yoneda class, and the abelian-scheme specialization and the moduli
  isomorphism stay with *PELModuli*.
* Transcendental mixed Hodge structures and geometric moduli stay with their owning roadmaps. The
  characteristic-`0` degeneration theorem and its reductions are targets of §4.1. Specific `K3` and
  moduli applications are downstream consumers, rather than extra targets here.

## Exact supplier contracts

### From DerivedDeRhamCohomology

Use [§2.12 and
§§2.19–2.21](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/DerivedDeRhamCohomology/README.md)
for the ordinary `A`-linear de Rham DGA, localization, functorial maps, base change, Künneth and its
universal property. Use §3.6 for the classical smooth Cartier theorem over an arbitrary
`𝔽_p`-algebra. The ordinary Koszul filtration and its connecting maps are constructed directly in
§0.3 from the cotangent sequence and exterior algebra. Use §5.8's `baseLinearSheafDerived`,
`baseLinearFilteredDerived`, realization and cup-product maps on sheaves of inverse-image base-ring
modules; §0.0 proves the bounded-below comparison and the specified exactness and spectral-sequence
laws. Import neither a global characteristic-`0` Hodge-degeneration theorem nor an identification of
an uncompleted ordinary complex with an arbitrary completed derived de Rham object.

### From EnhancedDerivedSheaves

Use [§§0.1–0.3 and
§E1.4](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EnhancedDerivedSheaves/README.md)
for the derived module-sheaf carriers, resolutions, tensor/Hom, direct and inverse images and
diagram/tower realization used by the preceding base-linear adapter. The comparison with classical
bounded-below injective resolutions and image filtrations is the target of §0.0. Generic
filtered-complex operations use the existing Tau Ceti declarations named there, rather than a new
spectral-sequence object.

### From SchemeAndStackFoundations

Use
[§0.8](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SchemeAndStackFoundations/README.md)
for smooth étale coordinates and spreading generic-fiber loci; §0.9 for finite-presentation limits,
Noetherian approximation and `spreading_out_models`; §0.29 for absolute and relative Frobenius, its
cartesian base-change and étale squares, universal homeomorphism, and smooth finite-local-free rank.
Use §§2.1–2.2 and §2.5 for direct images on sites, Leray/Čech spectral objects and
flasque/module-sheaf resolutions; §2.6 for qcqs quasi-coherent higher direct images, flat base
change and cohomological bounds. Use §2.18 for quasi-coherent cotangent/exterior-power objects and
projection/base-change operations on their `𝒪_X`-linear graded pieces; §4.9 for
`theorem_on_formal_functions` and its local completion comparison; §4.12 for `generic_flatness`. The
non-`𝒪_X`-linear full de Rham differential uses §0.0. The filtered-complex and
differential-compatible specializations needed in §4.1 are targets there, using these inputs and the
coherent-cohomology contracts below.

### From JacobianChallenge

Use
[§C.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/JacobianChallenge/README.md)
for coherent higher direct images and finite cohomology under proper morphisms over locally
Noetherian bases. Use §C.2 for semicontinuity and cohomology/base-change criteria with its proper,
coherent and flat coefficient hypotheses. In §4.1 the coefficient sheaves are the finite locally
free `Ω^b_{X/S}` of a smooth family; the passage from their coherent cohomology to the base-linear
filtered de Rham complex is the comparison target here.

### From CrystallineCohomology

Use [CrystallineCohomology
§CR.1.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/CrystallineCohomology/README.md),
**Modules with integrable connection and their de Rham complexes**, for the ordinary affine
connection carrier, exterior extension, curvature, horizontal maps, coefficient complex, tensor,
finite-projective Hom/dual and base change.

### From FormalConnectionsOpers

Use [§§2.1–2.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FormalConnectionsOpers/README.md)
for tensor-symmetry adapters, evaluation on derivations and the flatness criterion when `Ω^1` is
finite projective. Layer 1 proves their localization/gluing comparisons with the fixed left-form
convention, and the smooth-base abelian-category construction. Relative crystalline Gauss–Manin
targets are not inputs.

### From PCurvature

Use
[§§1.1–1.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PCurvature/README.md)
for affine `p`-curvature, its linearity and horizontal functoriality, tensor sum and Hom subtraction
laws. Use §1.5 for nilpotence/filtration equivalence and tensor bounds on smooth coordinate charts,
and §§2.0–2.2 for the Frobenius twist, affine Cartier descent and its tensor/base-change
comparisons. Layer 1 globalizes the affine statements and proves independence of coordinates and
agreement of the resulting sheaf maps. All uses of additivity assume integrability, and all
transposes through tangent/cotangent duality use smoothness.

### From ComplexKahlerGeometry

Use [ComplexKahlerGeometry §6.3 (K6.1),
§8.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexKahlerGeometry/README.md)
for compact-Kähler Hodge theory and `E_1` degeneration of the analytic Frölicher spectral sequence.
In §4.1 it is applied only to analytifications of projective varieties.

### From ComplexComparisonPartII

Use [§C1.9](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexComparisonPartII/README.md),
`properSchemeGagaPushforward` and `properSchemeGagaEquivalence`, for proper coherent GAGA. The
bounded differential-complex and Artinian-base comparisons, and the relative algebraic degeneration
theorem, are targets of §4.1. The `GaussManin` target in §C5.2 is the shared characteristic-zero
specialization identified in §3.2 by its defining connecting map, and `artinDeRhamBetti` is the
canonical comparison on the Artinian complex bases used in §4.1. On these common domains prove
agreement of the constructions and retain one shared interface; §4.1's algebraic degeneration and
reduction proof remains a target here. The relative analytic comparisons stay in
*ComplexComparisonPartII*.

### From Mathlib

| Mathematical ingredient | Mathlib module / declaration |
| :--- | :--- |
| Kähler differentials `Ω^1_{B/A}` and universal derivation | `Mathlib.RingTheory.Kaehler.Basic` (`KaehlerDifferential`, `Ω[B⁄A]`, `KaehlerDifferential.D`, `KaehlerDifferential.mapBaseChange`) |
| First fundamental exact sequence & tensor products for `Ω^1` | `Mathlib.RingTheory.Kaehler.JacobiZariski`, `Mathlib.RingTheory.Kaehler.TensorProduct` |
| Derivations and their Lie algebra bracket | `Mathlib.RingTheory.Derivation.Basic`, `Mathlib.RingTheory.Derivation.Lie` (`Derivation`, `LieAlgebra`) |
| Exterior algebra and exterior powers `⋀^q_B M` | `Mathlib.LinearAlgebra.ExteriorAlgebra.Basic`, `Mathlib.LinearAlgebra.ExteriorPower.Basic` (`exteriorPower`) |
| Frobenius endomorphism in characteristic `p` | `Mathlib.Algebra.CharP.Frobenius` (`frobenius`, `iterateFrobenius`) |
| Scheme pullbacks and morphisms (`Smooth`, `Proper`, `Flat`, `Etale`) | `Mathlib.AlgebraicGeometry.Pullbacks`, `Mathlib.AlgebraicGeometry.Morphisms.Smooth` (`Smooth`, `SmoothOfRelativeDimension`), `Proper`, `Flat`, `Etale` |
| Sheaves of `𝒪_X`-modules and Grothendieck abelian structure | `Mathlib.AlgebraicGeometry.Modules.Sheaf` (`Scheme.Modules`, `IsGrothendieckAbelian`, `pushforward`, `pullback`) |
| Cochain complexes, derived functors, and spectral sequences | `Mathlib.Algebra.Homology.ShortComplex.Basic`, `Mathlib.Algebra.Homology.DerivedCategory.RightDerivedFunctorPlus`, `Mathlib.Algebra.Homology.SpectralSequence.Basic` |

---

## References

* **[Bar26]** M. Barz, *Non-abelian `p`-curvature and a non-abelian Katz's formula*,
  [arXiv:2604.20054v1](https://arxiv.org/abs/2604.20054v1).
* **[Bos01]** J.-B. Bost, *Algebraic leaves of algebraic foliations over number fields*, Publ. Math.
  Inst. Hautes Études Sci. **93** (2001), 161–221.
  [Source](https://www.numdam.org/item/PMIHES_2001__93__161_0/).
* **[Del68]** P. Deligne, *Théorème de Lefschetz et critères de dégénérescence de suites
  spectrales*, Publ. Math. Inst. Hautes Études Sci. **35** (1968), 107–126.
  [Source](https://www.numdam.org/item/PMIHES_1968__35__107_0/).
* **[Del71]** P. Deligne, *Théorie de Hodge. II*, Publ. Math. Inst. Hautes Études Sci. **40**
  (1971), 5–57. [Source](https://www.numdam.org/item/PMIHES_1971__40__5_0/).
* **[DI87]** P. Deligne and L. Illusie, *Relèvements modulo `p^2` et décomposition du complexe de de
  Rham*, Invent. Math. **89** (1987), 247–270. [Source](https://doi.org/10.1007/BF01389078).
* **[KO68]** N. M. Katz and T. Oda, *On the differentiation of de Rham cohomology classes with
  respect to parameters*, J. Math. Kyoto Univ. **8**-2 (1968), 199–213.
  [Source](https://doi.org/10.1215/kjm/1250524135).
* **[Kat70]** N. M. Katz, *Nilpotent connections and the monodromy theorem: applications of a result
  of Turrittin*, Publ. Math. Inst. Hautes Études Sci. **39** (1970), 175–232.
  [Source](https://www.numdam.org/item/PMIHES_1970__39__175_0/).
* **[Kat70Err]** N. M. Katz, *Erratum to “Nilpotent connections and the monodromy theorem:
  applications of a result of Turrittin”*, [author
  erratum](https://web.math.princeton.edu/~nmk/nilpconnErratum.pdf).
* **[Kat72]** N. M. Katz, *Algebraic solutions of differential equations (`p`-curvature and the
  Hodge filtration)*, Invent. Math. **18** (1972), 1–118.
  [Source](https://web.math.princeton.edu/~nmk/old/algsoln.pdf).
* **[LL25]** Y. H. J. Lam and D. Litt, *Algebraicity and integrality of solutions to differential
  equations*, [arXiv:2501.13175v1](https://arxiv.org/abs/2501.13175v1).
* **[Ren26]** F. Ren, *`K3` Picard–Fuchs equations with initial conditions in the Hodge line*,
  [arXiv:2611.31120v1](https://arxiv.org/abs/2611.31120v1).
* **[SP]** The Stacks Project Authors, *Stacks Project*, [Stacks
  Project](https://stacks.math.columbia.edu).
* **[Stx]** AxiomMath, *The Stacks Project in Lean*, Lean 4 formalization at commit
  c496df0d9beea9deaeabcea8492605f9a0a2313b, Apache-2.0, built on Lean and Mathlib v4.35.0.
  [Source](https://github.com/AxiomMath/Stacks/tree/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier).
* **[Wed08]** T. Wedhorn, *De Rham cohomology of varieties over fields of positive characteristic*,
  in *Higher-dimensional geometry over finite fields*, NATO Sci. Peace Secur. Ser. D **16**, IOS
  Press, 2008, pp. 269–314.
  [Source](https://cims.nyu.edu/~tschinke/books/finite-fields/submitted/wedhorn.pdf).
