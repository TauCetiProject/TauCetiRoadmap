# Roadmap: canonical models, plane models, and gonality of curves

**Summary.** A curve of genus `g` over a field `k` can be written down in several ways: by its
canonical model in `ℙ^{g−1}` when it has one, by a plane model, smooth or singular, or by another
embedding in projective space. Its gonality is the least degree of a nonconstant map from the curve
to the projective line. An LMFDB page presents a curve by such models, with its gonality over `k`
and over `k̄`, often known only within bounds. It also says whether the curve is hyperelliptic,
bielliptic or cyclic trigonal, and which of its points of low degree are isolated. This roadmap
develops the theory behind these entries.

The basic object is an algebraic function field `F` of one variable over `k`; "the curve `X`" is
its regular projective model, whose closed points are the places of `F`. Theorems about divisors
also assume `k` algebraically closed in `F`. No layer assumes `k` perfect, finite or of
characteristic zero as a blanket, but statements over `k̄` are made only for perfect `k`.

The gonality of `F` over `k` is the least degree `[F : k(x)]` over transcendental `x ∈ F`, and
also the least degree of a divisor whose Riemann–Roch space has dimension at least two. For
perfect `k`, the geometric gonality `gon_{k̄}` is the gonality after extending the constants to an
algebraic closure. It is at most the gonality over `k`, and can be smaller: the real conic
`x² + y² + z² = 0` has gonality two over `ℝ` and one over `ℂ`.

The canonical linear system maps the curve to `ℙ^{g−1}`. Noether's theorem says that, over a
perfect field and for `g ≥ 2`, the canonical divisor is very ample exactly when `F` is not
geometrically hyperelliptic, that is, exactly when `gon_{k̄} ≥ 3`. The last layer shows that very
ampleness here means that the canonical map is a closed immersion; its image is then the canonical
model, of degree `2g − 2`. For `g ≥ 4` over an algebraically closed field, Petri's theorem says
that quadrics generate the homogeneous ideal of the canonical model, unless the curve is trigonal
or a smooth plane quintic, when quadrics and cubics do.

For any projective model, the arithmetic genus `p_a` is defined through the Hilbert polynomial,
and `δ = p_a − g ≥ 0`. For a plane model of degree `d` the Hilbert polynomial gives the
genus–degree formula `g = (d − 1)(d − 2)/2 − δ`, and `δ` is a sum of local contributions of the
singular points. When these are all nodes with separable residue fields, `δ` is the number of
nodes over `k̄`.

Over an algebraically closed field, the Brill–Noether theorem bounds the gonality by
`⌊(g + 3)/2⌋`. Over other fields the gonality can be larger. Over a perfect field, a geometrically
hyperelliptic curve of even genus is hyperelliptic over `k`. In odd genus `g ≥ 3` its canonical
image may be a conic without rational points; then, by the Castelnuovo–Severi inequality, its
gonality over `k` is four although `gon_{k̄}` is two.

Over a number field, Frey's criterion says that a curve with infinitely many points of degree at
most `d` has gonality at most `2d` over `k`. Over `ℂ`, Abramovich's bound says that for a
congruence subgroup `Γ` of `SL₂(ℤ)` with image `Γ̄` in `PSL₂(ℤ)`, every nonconstant holomorphic map
from the modular curve `X(Γ)` to the Riemann sphere has degree at least
`(7/800) · [PSL₂(ℤ) : Γ̄]`. The proof combines the Li–Yau inequality `λ₁ · Area ≤ 8π · gon` with
the spectral gap `21/100` of Luo, Rudnick and Sarnak; a larger spectral gap, taken as a
hypothesis, gives a better constant.

The roadmap builds on Tau Ceti's function-field library, which realizes the
[algebraic-curves roadmap](../AlgebraicCurves/README.md) and provides Riemann–Roch and
Castelnuovo's inequality. The [Jacobian challenge](../JacobianChallenge/README.md) provides the
Jacobians used for Brill–Noether theory and points of low degree, and the
[congruence spectral gap roadmap](../CongruenceSpectralGap/README.md) the spectral gap. The
roadmap AdelicImagesAndModularCurves applies the gonality, models and isolation to modular curves.

Layers 1 to 6 work over an arbitrary field, with quotient curves in Layer 6. Layer 7 works over a
number field, Layer 8 over `ℂ`, and Layer 9 compares models with schemes.

## How to read the build

Layer 1 develops gonality and Layer 2 develops coordinate models, their Hilbert polynomial
and their image curve, including the cohomological genus comparison in §2.7. Layer 3 builds
the canonical theory, and Layer 4 uses the earlier comparison to identify local delta
contributions. Layer 5 proves the special-divisor results, Layer 6 the quotient and descent
consequences, and Layer 7 the arithmetic point theorems. Layer 8 uses the analytic suppliers
for Li–Yau and Abramovich. Layer 9 compares closed immersions, smoothness and specialization
with the algebraic invariants. Each target lists its statement and proof-route inputs;
`Suggested.lean` carries the headline theorems that can be stated against the pins.

## Conventions

`k` and `F` are fields with `[Algebra k F]`; `hF : IsFunctionField k F` and
`hex : IsIntegrallyClosedIn k F` are the standing hypotheses for the geometric divisor
theorems, as in AlgebraicCurves. The simple definitions are total on their stated carriers;
field-degree and point-count statements explicitly specify when exactness is unnecessary. `g := genus k F`. No layer assumes `k`
perfect, finite, or of characteristic zero as a blanket: each milestone records its hypothesis.
Three recur.

- **Geometric statements** (anything "over `k̄`") are made for `[PerfectField k]`. Over a perfect
  `k` with `hex`, the base change to any algebraic extension is again a function field with exact
  constants (the algebraic-curves roadmap, Layer 8; Tau Ceti's `ConstantExtension/*` realizes the
  finite case), the genus and every `ℓ(D)` are unchanged, and the regular model is smooth. The
  one transcendental base change used, from an algebraically closed `k'` to an algebraically
  closed `K ⊇ k'` (for `ℚ̄ ⊆ ℂ` in 8.7), is part of 1.7. Over an imperfect `k` the base change can be
  non-reduced and the genus can drop; no geometric statement here is claimed there. The LMFDB's
  fields are number fields and finite fields, all perfect.
- **Characteristic two and three** enter through tameness: fixed-point counts of involutions
  (6.3) assume the extension `F / F^σ` tame, which holds when `(2 : k) ≠ 0`; the cyclic-trigonal
  normal form `y³ = f(x)` (6.6) assumes `(3 : k) ≠ 0` and a primitive cube root of unity in `k`.
  The quotient genus formula itself (6.2) is characteristic-free, with the different in place of
  a fixed-point count.
- **Number fields** enter only in Layers 7 and 8: Frey's criterion, the finiteness of isolated
  points, and Abramovich's bound are statements about curves over a number field `k` (Layer 7)
  or over `ℂ` (Layer 8). Everything else is over an arbitrary field with the hypotheses above.

### Normalizations

| object | convention | where |
|---|---|---|
| gonality | `gonality k F := sInf {n : ℕ ∣ ∃ x : F, Transcendental k x ∧ Module.finrank k⟮x⟯ F = n}`. The LMFDB knowl's "minimum of `[k(X):k(t)]`". The set is nonempty for a function field, so the infimum is attained; the value is positive under `IsFunctionField k F`. Outside that hypothesis the total definition can give `0` both for algebraic extensions (empty set) and for `F = k(s,t)` (all finite ranks in the defining set are zero). Never defined through morphisms to `ℙ¹` or through `W¹_d`. | 1.1 |
| `k̄`-gonality | `gonality k' F'` for any `k' / F'` with `[IsAlgClosed k']`, `[Algebra.IsAlgebraic k k']`, `IsIntegrallyClosedIn k' F'`, `constantCompositum F k' F' = ⊤`, `k` perfect; independent of the choice (1.7). Written `gon_{k̄}(F)` in prose. Over `k = ℚ` it is the LMFDB's `qbar_gonality`. | 1.7 |
| index | `index k F := sInf {n : ℕ ∣ 0 < n ∧ ∃ D : Divisor k F, D.degree = n}`, the positive generator of the image of `Divisor.degree`; `1` when a rational place exists. | 1.4 |
| hyperelliptic | Two predicates, never conflated. *Hyperelliptic over `k`* is Tau Ceti's `IsHyperellipticFunctionField k F` (genus `≥ 2`, a separable rational subfield of index `2` defined over `k`), equivalently `g ≥ 2 ∧ gonality k F = 2` over perfect `k`. *Geometrically hyperelliptic* (the LMFDB's `ag.hyperelliptic_curve`, a `2:1` map over `k̄`) is the same predicate after base change to `k̄`. The hyperelliptic subfield is unique (Tau Ceti `adjoin_eq_adjoin_of_finrank_adjoin_eq_two`). | 1.9, 3.5 |
| model datum | `Model k F n`: coordinates `x : Fin (n+1) → F`, not all zero, with `F` generated over `k` by the ratios `x i / x j` (the model is *birational*). Two data give *the same model* when they differ by a scalar `c ∈ Fˣ` and a linear change of coordinates in `GL_{n+1}(k)`; every statement about a model is invariant under both. The LMFDB's `canonical`, `plane`, `embedded` models are model data; its `weierstrass` models are the hyperelliptic sibling's. | 2.1 |
| divisor and degree of a model | `Model.divisor x := ⨆_{i, x i ≠ 0} (−div (x i))` in the `Finsupp` lattice, the least `D` with every `x i ∈ L(D)`; `Model.degree x := (Model.divisor x).degree`. It is the degree of the image curve in `ℙⁿ` (2.3, 2.7), never defined through intersection numbers. | 2.1 |
| homogeneous ideal, Hilbert function, `p_a`, `δ` | `Model.homogeneousIdeal x` is the ideal of `MvPolynomial (Fin (n+1)) k` generated by the homogeneous `G` with `MvPolynomial.aeval x G = 0`; *S_m(x)* is the image in `L(m·D)` of the homogeneous polynomials of degree `m` under evaluation; *hilbertFunction x m := finrank k (S_m x)*; `arithmeticGenus x := p_a` is the integer with `hilbertFunction x m = m·deg x + 1 − p_a` for all large `m` when such an integer exists (it is then unique), and `0` otherwise; 2.3 proves that it always exists for a model of a function field with exact constants. The definition makes no choice: it takes the least `N` from which `hilbertFunction x m − m·deg x` is constant and sets `p_a := 1 − (hilbertFunction x N − N·deg x)`; `delta x := p_a − g ∈ ℤ`, with `0 ≤ delta x`. | 2.2–2.3 |
| base-point-free, very ample | `IsBasePointFree D := ∀ P : Place k F, (D − P).dim < D.dim`. `IsVeryAmple D := ∀ (k' F') finite constant extension (`[FiniteDimensional k k']`, `constantCompositum F k' F' = ⊤`, `IsIntegrallyClosedIn k' F'`), ∀ E : Divisor k' F', 0 ≤ E → E.degree ≤ 2 → (conorm D − E).dim + E.degree = D.dim`. ⚠ Quantifying over `E` defined over `k` alone is **not** very ampleness: a double cover of a conic without rational points has no `k`-rational degree-two pencil, yet its canonical map is `2 : 1`; the conjugate pair `{p, ι p}` that the canonical map identifies is a degree-two divisor over a quadratic extension, not over `k`. Over `k̄` the definition is Hartshorne IV.3.1. | 2.4 |
| canonical model | For `g ≥ 2`, `canonicalField k F := IntermediateField.adjoin k {a / b ∣ W canonical, a, b ∈ L(W), b ≠ 0}`, the ratios over all canonical divisors `W` (Tau Ceti's `W.IsRiemannRochDivisor (genus k F)`), so that no `W` is chosen; under `hF` and `hex` two canonical divisors differ by a principal divisor `(h)` and `L(W + (h)) = h⁻¹ L(W)`, so one `W` already gives every ratio; the *canonical model* is the model datum given by a `k`-basis of `L(W)` for an effective canonical `W`, defined exactly when `canonicalField = ⊤`, a model in `ℙ^{g−1}` of degree `2g − 2`. | 3.3 |
| smooth plane model | For an irreducible homogeneous `G` in three variables, `IsSmoothPlaneEquation G := ∃ N, ∀ i, X i ^ N ∈ Ideal.span {G, pderiv 0 G, pderiv 1 G, pderiv 2 G}` (the Jacobian ideal contains a power of the irrelevant ideal). Equivalent, over `k̄`, to the absence of a common zero in `ℙ²(k̄)` (projective Nullstellensatz, 4.3); stated as an ideal condition so that it is a decidable algebraic statement over `k`. | 4.3 |
| local delta, nodes, ordinary points | For a closed point `p` of the plane curve with local ring `O_p` and integral closure `Õ_p`, `δ_p := finrank k (Õ_p ⧸ O_p)` (a dimension over `k`, so a node at a point of residue degree `e` contributes `e`). `r_p` is the multiplicity; `p` is *ordinary* when the degree-`r_p` form of lowest degree of the local equation has nonzero discriminant as a binary form over `k̄` (distinct tangents), a *node* when ordinary with `r_p = 2`. "The number of nodes" is `Σ_p [κ(p):k]` over nodes, the count of geometric nodes. | 4.4–4.5 |
| bielliptic, cyclic trigonal | `IsBielliptic k F := ∃ H : Subgroup (F ≃ₐ[k] F), Nat.card H = 2 ∧ genus k (fixedField H) = 1` ("bielliptic over `k`"): an involution `σ` defined over `k` is carried as its subgroup `H = ⟨σ⟩` of order two, so that the quotient is `fixedField H` with `[Finite H]`, as Tau Ceti's automorphism modules write it; a statement "about `σ`" below is a statement about `H`. *Geometrically bielliptic* is the same after base change to `k̄`. `IsCyclicTrigonal k F := ∃ H, Nat.card H = 3 ∧ Nonempty (fixedField H ≃ₐ[k] RatFunc k)`. The LMFDB's `ag.bielliptic_curve` lists three conditions as if equivalent; 6.4 records which implications hold. | 6.4, 6.6 |
| quotient curve | `F ⧸ H := IntermediateField.fixedField H` for a finite `H ≤ F ≃ₐ[k] F`; the quotient genus is `genus k (fixedField H)`; `F / F^H` is finite Galois with group `H` and degree `Nat.card H` (Tau Ceti `IntermediateField.isGalois_fixedField`, `finiteDimensional_fixedField`, `finrank_fixedField_eq_natCard`). | 6.1 |
| `ℙ¹`-parametrized, AV-parametrized, isolated, sporadic | For a place `P`: `IsP1Parametrized P := 2 ≤ (WeilDivisor.ofPoint P).dim` (`Divisor k F` is `WeilDivisor (Place k F)`, so the divisor of a place is Tau Ceti's `WeilDivisor.ofPoint`); *IsAVParametrized P :=* there is an abelian subvariety `B ⊆ J` with `B(k)` infinite and `a_d(P) + B ⊆ W_d` (as closed subschemes of `Pic^d`), where `d = P.degree` and `W_d` is the scheme-theoretic image of *a_d*; *IsIsolated P := ¬ IsP1Parametrized P ∧ ¬ IsAVParametrized P*; *IsSporadic P := Set.Finite {Q : Place k F ∣ Q.degree ≤ P.degree}*. These are the definitions of Bourdon–Ejder–Liu–Odumodu–Viray, Definition 4.1 (which also counts points of degree `≤ deg x` for "sporadic"), with one rewording recorded in 7.3: "positive rank" is "`B(k)` infinite" (equivalent by Mordell–Weil). | 7.2–7.3 |
| LMFDB `K`-gonality | For a geometrically disconnected `X/k` with `K := algebraicClosure k F` (the canonical field of definition of a component), the LMFDB's gonality is `gonality K F`; the relation `gonality k F = [K : k] · gonality K F` is 1.10. The knowl `modcurve.gonality` is this convention; `modcurve.canonical_field` (that `K` is `H⁰(X, 𝒪_X)`) is the sibling's. | 1.10 |
| `λ₁` and the spectral-gap hypothesis | For a finite-area hyperbolic surface `Y = Γ\ℍ`, `λ₁(Y) := inf { ∫_Y ‖∇φ‖² dA ⧸ ∫_Y φ² dA ∣ φ smooth, compactly supported, φ ≠ 0, ∫_Y φ dA = 0 }`, the variational bottom of the spectrum above the constants; the definition uses no spectral theorem. *SelbergBound λ := ∀ Γ congruence, λ ≤ λ₁(Γ\ℍ)*. Theorems carry *SelbergBound λ* as a hypothesis; 8.3 discharges it at `21/100`, hence at `3/16`, from the congruence spectral gap roadmap (§§0.4, 5.3); `975/4096` (Kim–Sarnak) and `1/4` (Selberg's conjecture) remain hypotheses. | 8.3 |
| analytic gonality | For a Riemann surface `X` (`[ChartedSpace ℂ X]`), `analyticGonality X := sInf (range fun f : RiemannSurface.FiniteHolomorphicMap X (OnePoint ℂ) ↦ RiemannSurface.degree f)`, written *gonAn X* in prose: Tau Ceti's finite holomorphic maps are the holomorphic maps that take two values and have finite fibres, and on a compact connected `X` they are exactly the nonconstant holomorphic maps to `ℙ¹(ℂ)` (`RiemannSurface.FiniteHolomorphicMap.ofMDifferentiable`). Identified in 8.2 with `gonality ℂ (M(X))`, `M(X) := RiemannSurface.MeromorphicFunction X`. | 8.1 |
| projective space | `ℙⁿ_k := Proj (MvPolynomial.homogeneousSubmodule (Fin (n+1)) k)` with Mathlib's `MvPolynomial.gradedAlgebra`; nothing here depends on a second construction. | 2.7 |

## Layer 1: gonality

Poonen, *Gonality of modular curves in characteristic `p`*, Appendix A (the list of elementary
properties); Stichtenoth I.4 and Cor. 3.1.12.

### 1.1 The definition and its attainment

`gonality k F` as pinned. Prove: for `hF`, the defining set is nonempty, `1 ≤ gonality k F`,
`gonality k F ≤ Module.finrank k⟮x⟯ F` for every transcendental `x`, and some transcendental `x`
attains it (`Nat.sInf_mem`). Rests on Tau Ceti `IsFunctionField.exists_transcendental`,
`finiteDimensional_adjoin`.

The API includes:

- For a function field the infimum is attained and positive.
- Every transcendental generator bounds it above by its extension degree.
- An isomorphism over the constant field preserves gonality.

**Checks.**

- On `k(t)`, the function `t` gives degree one and gonality one; zero would fail attainment by a nonconstant function.
- For a genus-two field with exact constants, the canonical degree is two and gonality is two, not one.
- For `F = k(s,t)`, each finite rank over a single transcendental subfield is zero; the total infimum is zero outside the function-field hypothesis.

*Needs:* Tau Ceti `IsFunctionField.exists_transcendental`, `finiteDimensional_adjoin`; Mathlib `Nat.sInf_mem`.

### 1.2 The pencil description

`gonality k F = sInf {n ∣ ∃ D : Divisor k F, D.degree = n ∧ 2 ≤ D.dim}` (`hF`, `hex`). Proof: for
transcendental `x`, `D = (x)_∞` has degree `[F : k(x)]` (`TauCeti.Divisor.degree_poles`) and
`1, x ∈ L(D)`; conversely if `ℓ(D) ≥ 2`, replace `D` by the linearly equivalent effective
`D' := D + (f₀)` for a nonzero `f₀ ∈ L(D)` (same degree, same `ℓ`), take `f ∈ L(D')` nonconstant,
then `(f)_∞ ≤ D'` and `[F : k(f)] = deg (f)_∞ ≤ deg D' = deg D`. Corollary: the minimum is attained by an *effective*
`D` with `ℓ(D − P) < ℓ(D)` for every place `P` (a place `P` with `ℓ(D − P) = ℓ(D)` could be
removed, lowering the degree; 2.4 names this condition base-point-freeness). Rests on `TauCeti.Divisor.linearlyEquivalent_iff`,
`Divisor.dim` invariance under linear equivalence (`indexOfSpecialty_sub_principal`).

The acceptance statement is `gonality_eq_sInf_degree`.

*Needs:* §1.1; Tau Ceti `Divisor.degree_poles`, Riemann–Roch spaces and linear equivalence.

### 1.3 Elementary bounds

(a) `gonality k F = 1 ↔ Nonempty (F ≃ₐ[k] RatFunc k)` (Lüroth is not needed: `[F : k(x)] = 1`
means `F = k(x)`). (b) If some divisor has degree `1` then `gonality k F ≤ g + 1` (Riemann's
inequality `ℓ((g+1)D₁) ≥ 2`, `TauCeti.Divisor.degree_add_one_sub_genus_le_dim`). (c) For `g ≥ 2`,
`gonality k F ≤ 2g − 2` (a canonical divisor has `ℓ = g ≥ 2` and degree `2g − 2`; Tau Ceti
`exists_isRiemannRochDivisor`, `TauCeti.degree_weilDifferentialDivisor`, `dim_weilDifferentialDivisor`).
(d) For `g = 2`, `gonality k F = 2` for every exact constant field (from (c) and (a), since a
genus-two field is not rational). (e) `gonality k F ≤ 2 · gonality k F₀` for a subfield `F₀`
with `[F : F₀] = 2` — a special case of 1.6.

The statements are `gonality_eq_one_iff`, `gonality_le_genus_add_one`,
and `gonality_le_two_mul_genus_sub_two`.

*Needs:* §1.2; Tau Ceti Riemann inequality, canonical degree and rational-field genus.

### 1.4 Genus zero and genus one

`index k F` as pinned, with `index ∣ D.degree` for every `D`, `index = 1` when a rational place
exists, and `index = 1` over an algebraically closed `k`. (a) `g = 0`: `gonality k F = 1` if
`index k F = 1` and `= 2` otherwise (the anticanonical divisor `−W` has degree `2` and `ℓ = 3`; a
genus-zero field with a degree-one divisor is rational, Tau Ceti
`nonempty_algEquiv_ratFunc_of_genus_eq_zero_of_divisor_degree_eq_one`; a genus-zero field has
index `1` or `2` since `deg W = −2`). (b) `g = 1`: `gonality k F = max 2 (index k F)`, since
`ℓ(D) = deg D` for `deg D ≥ 1` (Tau Ceti `dim_eq_degree_of_genus_eq_one`), so a pencil exists
exactly in the degrees `≥ 2` of the image of `degree`. A genus-one field with a rational place
has gonality `2`; Selmer's cubic `3x³ + 4y³ + 5z³ = 0` has index `3` over `ℚ` and gonality `3`
(§Worked examples).

The genus formulas are `gonality_of_genus_eq_zero` and `gonality_of_genus_eq_one`.

The API includes:

- The index is the positive generator of divisor degrees and divides every degree.
- A rational place gives index one, but index one need not give a rational place in positive genus.
- The genus-zero and genus-one formulas determine gonality from the index under exact constants.

**Checks.**

- On `ℙ¹`, degrees contain one, index one and gonality one.
- On `x²+y²+z²=0` over `ℝ`, degrees are even, index two and gonality two.
- A genus-one torsor of index three has least positive divisor degree three and gonality three; an elliptic curve has index one but gonality two.

*Needs:* §§1.1–1.2; Mathlib `Int.subgroup_cyclic`; Tau Ceti genus-zero rationality and genus-one Riemann–Roch.

### 1.5 Hyperelliptic means gonality two

(a) `gonality k F = 2 ↔ ∃ x, Transcendental k x ∧ finrank k⟮x⟯ F = 2` for non-rational `F`.
(b) For `[PerfectField k]`, `hex`, `2 ≤ g`: `gonality k F = 2 ↔ IsHyperellipticFunctionField k F`
(Tau Ceti's predicate carries separability of `F / k(x)`; over a perfect field an index-two
subextension of a field of positive genus is separable, because a purely inseparable one would
make `F` rational: Tau Ceti `TauCeti.isSeparable_adjoin_of_finrank_prime`, which gives
`TauCeti.isHyperellipticFunctionField_iff_two_le_genus_and_exists_finrank_adjoin_eq_two`). (c) Genus
two: `IsHyperellipticFunctionField k F` for perfect `k` (Tau Ceti
`TauCeti.isHyperellipticFunctionField_of_genus_eq_two_of_perfectField`; the pin's
`isHyperellipticFunctionField_of_genus_eq_two` is the form for `(2 : k) ≠ 0`), consistent with 1.3(d).

The equivalence is `gonality_eq_two_iff_isHyperellipticFunctionField`.

*Needs:* §§1.1–1.3; Tau Ceti `isHyperellipticFunctionField_iff_two_le_genus_and_exists_finrank_adjoin_eq_two`.

### 1.6 Functoriality under finite maps

For `F ⊆ F'` finite with the same exact constant field `k` (`hF`, `hF'`, both exact):
`gonality k F ≤ gonality k F' ≤ Module.finrank F F' * gonality k F`. The upper bound composes a
pencil. The lower bound is Poonen's Prop. A.1(vii): for transcendental `z ∈ F'` with
`[F' : k(z)] = d`, the coefficients `s_i ∈ F` of the characteristic polynomial of `z` over `F`
are not all constant (else `z` would be algebraic over `k`), and each `s_i` lies in
`L(N(D'))` where `D' = (z)_∞` and `N` is the **norm of divisors**, defined here:
the additive map `N : Divisor k F' →+ Divisor k F` (the base field `F` explicit, as the top field
is in Tau Ceti's `conorm k' F'`), `P' ↦ relativeDegree k F P' • WeilDivisor.ofPoint (P'.restrict k F)`,
with `(norm D').degree = D'.degree` (`TauCeti.Place.degree_eq_degree_restrict_mul_relativeDegree`),
`norm (conorm D) = [F' : F] • D`, `norm` of an effective divisor effective, and
`(N_{F'/F} z) ∈ L(norm (z)_∞)` for `z ∈ L(D')` (the norm of an element is regular wherever the
element is integral, Tau Ceti `Place.mem_integers_of_isIntegral`). Hence `[F : k(s_i)] ≤ d`.

The two inequalities are `gonality_le_gonality_of_finiteDimensional` and
`gonality_le_finrank_mul_gonality`. The upper bound only needs both one-variable
function-field hypotheses and the finite field tower; exactness of the constants is unnecessary.

The API includes:

- The additive norm sends a place to its residue degree times the restricted place and preserves divisor degree.
- It preserves effectiveness and commutes with composition of finite maps.
- Norm after conorm is multiplication by the extension degree; on principal divisors it agrees with the field norm.

**Checks.**

- An unramified place of residue degree two pushes to `2P`; using ramification instead would give `P`.
- A ramified rational place with ramification index two and residue degree one pushes to `P`; conorm instead has coefficient two.
- The zero divisor has norm zero and degree zero; a principal divisor pushes to the divisor of the field norm.

*Needs:* §1.2; Tau Ceti place restriction, residue degrees, conorm and the fundamental equality; characteristic-polynomial coefficients.

### 1.7 Constant-field extensions and the geometric gonality

For `k' / k` algebraic, `F ⊆ F'` with `constantCompositum F k' F' = ⊤` and `k'` exact in `F'`:
`gonality k' F' ≤ gonality k F` (a transcendental `x ∈ F` stays transcendental, and
`[F' : k'(x)] = [F : k(x)]`, Tau Ceti `finrank_over_adjoin_simple_eq_of_constantCompositum_eq_top`).
For `[PerfectField k]` and two algebraically closed choices `(k₁, F₁)`, `(k₂, F₂)`, algebraic
over `k` as pinned, `gonality k₁ F₁ = gonality k₂ F₂`: a `k`-isomorphism `k₁ ≃ k₂` (Mathlib
`IsAlgClosure.equiv`) extends to an isomorphism `F₁ ≃ F₂` over `F`, since each `Fᵢ` is generated
by `F` and `kᵢ` with `F` and `kᵢ` linearly disjoint over `k` (the algebraic-curves roadmap,
Layer 8: Stichtenoth 3.6.1(b)), and the gonality is invariant under isomorphism. This defines
`gon_{k̄}(F)` as pinned, with `gon_{k̄}(F) ≤ gonality k F`. For an algebraically closed `K ⊇ k'`
over an algebraically closed `k'` (transcendental in general; 8.7 uses `ℚ̄ ⊆ ℂ`):
`F'_K := Frac (F' ⊗_{k'} K)` is a function field over `K` with exact constants and the same genus
(the tensor product is a domain by AlgebraicCurves Layer 12, geometric-integrality comparison, the regular model of `F'` being
integral of finite type, hence geometrically integral, over the algebraically closed `k'`;
`H⁰ = K` and the genus by flat base change, JacobianChallenge Layer C), and
`gonality K F'_K = gonality k' F'` by the Lefschetz-type statement *a pencil of degree `d` over
`K` exists iff one exists over `k'`*, proved through the closed subscheme `C¹_d ⊆ X^{(d)}` of
effective divisors with `ℓ ≥ 2` (JacobianChallenge Layer C: `X^{(d)}` and upper semicontinuity of
`h⁰`), nonempty over `K` iff nonempty over `k'` (Nullstellensatz). Record the strict cases: the
real conic `x² + y² + z² = 0` has `gonality ℝ = 2`, `gon_{ℂ} = 1` (Tau Ceti
`Consequences/Conic.lean`); a double cover of a conic without rational points of genus `g ≥ 3`
has `gon_{k̄} = 2` and `gonality k = 4` (5.2(b)).

The extension statements are `gonality_le_gonality_of_constantCompositum_eq_top`
and `gonality_eq_of_isAlgClosed`; the latter includes transcendental extensions.
The inequality itself holds for every constant compositum with both one-variable
function-field hypotheses, without algebraicity or exactness of the constants: a
transcendental generator of a rational subfield remains transcendental over the new
constants (otherwise the compositum would be algebraic over them), and its extension
degree can only decrease. Equality of these degrees in the algebraic, exact-constant
case is the stronger supplier result used above.

The API includes:

- Geometric gonality is independent of the algebraic-closure/compositum choice.
- It is bounded above by the ground-field gonality.
- Extension between algebraically closed constant fields preserves it, including transcendental extensions.

**Checks.**

- For the real pointless conic, extension to `ℂ` changes gonality from two to one; equality for arbitrary ground fields is false.
- For `ℚ̄(t)` extended to `ℂ(t)`, both gonalities are one despite the transcendental constant extension.
- For a smooth plane quartic over an algebraically closed field and any algebraically closed extension, both gonalities are three.

*Needs:* §1.1; AlgebraicCurves Layer 8, constant extensions, and Layer 12, geometric integrality; JacobianChallenge Layer C, symmetric powers and semicontinuity.

### 1.8 The finite-field point-count bound

For `k` finite with `q` elements and `x` transcendental with `[F : k(x)] = d`:
`Nat.card {P : Place k F ∣ P.degree = 1} ≤ d * (q + 1)`, since the rational places of `k(x)` are
`q + 1` (Tau Ceti `Place/RatFunc/`) and each has at most `[F : k(x)]` places above it
(Stichtenoth Cor. 3.1.12; Tau Ceti `Place/Extension/Fundamental.lean`), a rational place lying
over a rational place. Hence `#X(𝔽_q) ≤ gonality k F · (q + 1)`. The geometric form
`#X(𝔽_q) ≤ gon_{k̄}(F) · (q + 1)` does not follow from 1.7, which bounds `gon_{k̄}` above, not
below; prove it directly. Take a pencil `z` of degree `d = gon_{k̄}(F)` over a finite constant
extension `k'' = 𝔽_{q^n}` (1.7), composed with a Möbius transformation over a larger `k''` so that
no rational place is a pole, and let `σ` be the `q`-power Frobenius of `k''/k` acting on
`F'' = F · k''` (Tau Ceti `constantBasis`). Then `h := σ(z) − z^q` is nonzero (`σ(z)` has degree
`d` over `k''`, `z^q` degree `qd`), vanishes at every rational place (the place above it is
`σ`-stable with residue field `k''`, and there `σ(z)` takes the value `z(P)^q`), and has pole
divisor of degree `≤ d + qd`; so the rational places number at most `(q + 1) d`. Applied over
`𝔽_{q^m}`: `#X(𝔽_{q^m}) ≤ gon_{k̄}(F) · (q^m + 1)` for every `m`. This is the lower bound the
LMFDB's `qbar_gonality_bounds` are computed with (through 9.3 for curves over `ℚ`).

The acceptance statements are `card_degree_eq_one_le` and
`card_degree_eq_one_le_geometric_gonality`.

**Checks.**

- For `ℙ¹/𝔽₂`, the two sides are `3` and `1·(2+1)=3`.
- For the Klein quartic over `𝔽₈`, the values are `24 ≤ 3·9=27`; replacing gonality by two gives the false `24 ≤ 18`.
- For `y²+y=x⁵` over `𝔽₂`, three rational points satisfy `3 ≤ 2·3=6`; the geometric pencil is separable.

*Needs:* §§1.1, 1.7; Tau Ceti rational places of `RatFunc`, fundamental equality and principal-divisor degree zero.

### 1.9 Weierstrass places and gonality

At a rational place `P`, `gonality k F ≤` the first positive pole number of `P` (Tau Ceti
`Place.IsPoleNumber`, `weierstrassGaps`; AlgebraicCurves Layer 5, Weierstrass gaps), over every
exact constant field: the smallest `n ≥ 1` with `ℓ(nP) = 2` gives a function with pole divisor
`nP`, hence of degree `n` (Tau Ceti `Divisor.degree_poles`). If `F` is hyperelliptic over `k` with
index-two subfield `k(x)` and `P` is a rational place ramified over `k(x)`, then `2` is a pole
number at `P`, again over every exact constant field: the place of `k(x)` below `P` has degree
one by the fundamental equality, and a generator of `k(x)` whose pole is that place has pole
divisor `2P` in `F`. The converse needs a perfect constant field: **for `[PerfectField k]` and
`g ≥ 2`, `2` is a pole number at a rational place `P` iff `F` is hyperelliptic over `k` with `P`
ramified over the index-two subfield.** A function `x` with pole divisor `2P` has `[F : k(x)] = 2`,
and over a perfect field this extension is separable (Tau Ceti
`TauCeti.isSeparable_adjoin_of_finrank_prime`, as in 1.5(b)); `P` is totally ramified since `(x)_∞ = 2P`.

**Checks.**

- For `y² = x⁵ + 1` in characteristic zero (genus two), `x` has pole divisor `2P_∞`, so `2` is a pole number at `P_∞`, which is ramified over `k(x)`; at a rational point with `y ≠ 0` the gaps are `1, 2` and the pole numbers start `0, 3, 4, …`, so `2` is not a pole number there: the equivalence is about a ramified place, not every rational place.
- Over the imperfect field `k = 𝔽₂(a)`, the field `F = k(x, y)` with `y² = x⁵ + a` has exact constants `k` (`F ⊗_k k̄` is the field `k̄(x)(√x⁵)`) and genus two: by Riemann–Hurwitz for the separable degree-five extension `F / k(y)`, `x⁵ = y² + a`, the degree-two place `y² + a = 0` and the place at infinity of `k(y)` are totally and tamely ramified, so `2g − 2 = 5·(−2) + 4·2 + 4·1 = 2`. The place `P_∞` over `∞` is rational with `v_{P_∞}(x) = −2` and `x` regular elsewhere, so `2` is a pole number at `P_∞`; but `F` is not hyperelliptic over `k`, since its only subfield of index two is `k(x)` (Tau Ceti `adjoin_eq_adjoin_of_finrank_adjoin_eq_two`) and `F / k(x)` is purely inseparable (`y² ∈ k(x)`). Over `k̄`, with `a = b²`, `F k̄ = k̄((y + b)/x²)` is rational. The perfectness hypothesis of the converse cannot be dropped.
- On `ℙ¹` every positive integer is a pole number at every rational place and the bound gives `gonality ≤ 1`.

*Needs:* §§1.2, 1.5; Tau Ceti `Place.IsPoleNumber`, `Divisor.degree_poles`, the fundamental equality; AlgebraicCurves Layer 5, Weierstrass gaps; Tau Ceti `isSeparable_adjoin_of_finrank_prime`.

### 1.10 Disconnected curves: `gon_k = [K:k] · gon_K`

For `hF` and `K := algebraicClosure k F` (finite over `k`, exact in `F`; Tau Ceti
`finiteDimensional_algebraicClosure`, `isIntegrallyClosedIn_algebraicClosure`):
`gonality k F = Module.finrank k K * gonality K F`, since `K(x) = K ⊗_k k(x)` and
`[F : k(x)] = [F : K(x)] · [K : k]` for every transcendental `x` (Tau Ceti
`finrank_constantCompositum_eq_finrank_of_isSeparable` when `K/k` is separable; in general the
tower `k(x) ⊆ K(x) ⊆ F` with `[K(x) : k(x)] = [K : k]` by linear disjointness of an algebraic
and a purely transcendental extension). This is why the LMFDB records the `K`-gonality of a
geometric component rather than the `ℚ`-gonality of a disconnected `X_H`.

The formula is `gonality_eq_finrank_mul_gonality_algebraicClosure`.

*Needs:* §1.1; Tau Ceti `finiteDimensional_algebraicClosure`; Mathlib field-degree towers and linear disjointness.

### Examples

The line, the real conic and the elliptic examples in §§1.1–1.8 distinguish rational, arithmetic and geometric gonality.

### Dependencies

Pinned function-field and divisor theory; AlgebraicCurves Layers 8, 10 and 12; JacobianChallenge Layer C for §1.7.

## Layer 2: linear systems and projective models

Hartshorne II.7, IV.3; Fulton Exercise 8.33, p.110 (linear series).

### 2.1 Model data, their divisors and degrees

`Model k F n` as pinned; `Model.divisor`, `Model.degree`. API: `x i ∈ L(Model.divisor x)` and
`Model.divisor x ≤ D ↔ ∀ i, x i ∈ L(D)`; scaling `x ↦ c • x` (`c ∈ Fˣ`) changes `Model.divisor` by
`−div c` and preserves the degree; a linear change of coordinates `A ∈ GL_{n+1}(k)` preserves
`Model.divisor`; `1 ≤ Model.degree x` for `n ≥ 1`; the *span* `V x := Submodule.span k (range x)`,
`finrank (V x) ≤ n + 1` with equality iff the model is *nondegenerate* (not contained in a
hyperplane); the model is *complete* when `V x = L(Model.divisor x)`. For a divisor `D` with
`ℓ(D) ≥ 2` and a basis `b` of `L(D)`, *ofBasis D b : Model k F (ℓ(D) − 1)* when the ratios
generate `F`; *Model.divisor (ofBasis D b) = D − (base divisor)*, equal to `D` iff `|D|` is
base-point-free. The pair `(x, 1)` for transcendental `x` defines a pencil, a map from the regular
curve of `F` to `ℙ¹` of degree `[F : k(x)]`; it is a `Model k F 1` exactly when `F = k(x)`.

The API includes:

- Nonzero coordinate tuples whose ratios generate the field define models; changing coordinates by an invertible matrix preserves generation.
- The model divisor is the least divisor containing all coordinates in its Riemann–Roch space; scaling changes it by minus the principal divisor.
- The model degree is invariant under scalar multiplication and invertible linear coordinate changes, and is positive for a one-variable function field.
- The coordinate span has dimension at most the number of coordinates; equality characterizes nondegeneracy.
- Completeness means that the coordinate span is the full Riemann–Roch space; a basis construction has divisor equal to the original divisor minus its base divisor.

**Checks.**

- For `(t,1)` on `k(t)`, the ratios generate the whole field, the divisor is `∞`, and the degree is one.
- For `(x,1)` on `y²=x³−x` in characteristic zero, the ratios generate an index-two subfield: this is a degree-two map, not a model.
- For the zero tuple the nonzero-coordinate law fails; no divisor is obtained by a supremum over an empty family.
- Scaling `(t,1)` by `t` changes `∞` to `2∞−0`, of degree one; this fixes the minus sign on the principal divisor.
- For `(t²,t,1)` the divisor is `2∞`, degree two, span dimension three, and the complete space has dimension three.
- For `(t³,t,1)` the divisor is `3∞`, degree three, span dimension three, while the complete space has dimension four; completeness fails.
- For `(t,1,0)` the degree remains one and span dimension is two, so nondegeneracy in `ℙ²` fails.
- A basis of `L(2∞)` gives the conic model and divisor `2∞`; a basis of `L(∞)` gives the line model and divisor `∞`.
- On a smooth plane quartic over ℂ, an effective canonical divisor `K` and a point `P` give `L(K+P)=L(K)` of dimension three. The basis model has divisor `K`, since the fixed divisor of `|K+P|` is `P`, although its map is the canonical embedding.
- For a genus-two canonical divisor, a basis has two elements and index-two ratio field; the generation hypothesis forbids treating it as a birational model.

*Needs:* Tau Ceti divisors and Riemann–Roch spaces; Mathlib `Finsupp`, `Submodule.span`, `Module.Basis`.

### 2.2 The homogeneous ideal and the Hilbert function

`Model.homogeneousIdeal x`, *S_m x*, `hilbertFunction x` as pinned. Prove: the ideal is prime,
homogeneous, contains no nonzero linear form iff the model is nondegenerate, and is not the
irrelevant ideal; `hilbertFunction x m = finrank (homogeneous degree-m forms) − finrank (I_m)`;
*S_m x ≤ L(m • Model.divisor x)*, so `hilbertFunction x m ≤ ℓ(m·D)`; `hilbertFunction x 1 = finrank (V x)`.

The API includes:

- The homogeneous evaluation ideal is prime and homogeneous; absence of nonzero linear relations characterizes nondegeneracy.
- The degree-m evaluation image is a subspace of the Riemann–Roch space of m times the model divisor.
- The Hilbert function is the dimension of that image, equivalently the quotient of degree-m forms by homogeneous relations, and its degree-one value is the coordinate-span dimension.

**Checks.**

- The line model `(t,1)` has homogeneous ideal zero and Hilbert function `m+1`, including values one and two at `m=0,1`.
- The conic `(t²,t,1)` has ideal generated by `XZ−Y²` and Hilbert function `2m+1`, including one and three at `m=0,1`.
- The cuspidal cubic has Hilbert function `3m` for `m≥1`, giving three and six in degrees one and two; its normalized ring has four and seven.

*Needs:* §2.1; Mathlib `MvPolynomial.IsHomogeneous`, `MvPolynomial.homogeneousSubmodule`, evaluation and ideals.

### 2.3 The Hilbert polynomial, `p_a` and `δ`

For every model `x` there is a unique `p_a ∈ ℤ` with `hilbertFunction x m = m · deg x + 1 − p_a`
for all sufficiently large `m`; `arithmeticGenus x` is that integer whenever the Hilbert function
is eventually of this form and `0` otherwise (the existence statement says the first case always
holds under `hF` and `hex`), `g ≤ p_a`, and `delta x := p_a − g`.
One route uses the dimension-two standard graded domain `R := k[X]/I` and its finite
graded normalization `R̃`. Finite normalization of finitely generated domains over a field is
supplied by SchemeAndStackFoundations §§0.19–0.21. The section ring `⊕_m L(mD)` is Tau Ceti's
`TauCeti.Divisor.sectionRing D`, graded by `TauCeti.Divisor.sectionRingGrade D`; the grading of
`R̃` and its comparison with that section ring are targets here. Prove that `R̃_m = L(mD)` and that the coherent quotient
on `Proj R` is supported at finitely many points. Its Hilbert polynomial is a nonnegative
constant, which can be positive: its graded pieces need not eventually vanish. The eventual
Hilbert polynomials of the finitely generated graded modules `R`, `R̃` and `R̃/R` are
GroebnerGeometry G4's. G4 compares `R_m` with the sections of `𝒪(m)` on `Proj R` in large
degree; for `R̃` the comparison is `R̃_m = L(mD)`, and for `R̃/R` it follows from these two by
exactness of sheafification and SchemeAndStackFoundations §2.6's Serre vanishing, so that
`(R̃/R)_m` is eventually the space of sections of a sheaf with finite support.
Combine these with `ℓ(mD) = m·deg D + 1 − g` for large `m`
(`dim_eq_degree_add_one_sub_genus_of_two_mul_genus_sub_one_le_degree`).
The image and cohomological comparison are constructed in §2.7 before local delta theory. Birationality of the
model is what makes the leading coefficient `deg D`: for the `2 : 1` canonical map of a
hyperelliptic curve the corresponding Hilbert polynomial has leading coefficient `g − 1`, half
of `deg W`, which is why `Model` requires `generates`.

The statements are `Model.exists_arithmeticGenus` and `Model.genus_le_arithmeticGenus`.

The API includes:

- The arithmetic genus is uniquely determined by the eventual Hilbert polynomial.
- It is at least the function-field genus, so integer delta is nonnegative.
- Both arithmetic genus and delta are invariant under the coordinate changes of §2.1; §2.7 identifies arithmetic genus with cohomological genus.

**Checks.**

- For the line, `m+1=m·1+1−0`, so arithmetic genus and delta are zero.
- For a smooth plane cubic, `3m=m·3+1−1` and geometric genus one, so arithmetic genus one and delta zero.
- For the cuspidal cubic `k[s³,s²t,t³]`, degree-`m` dimensions are `3m` and `3m+1` in the ring and its normalization; `p_a=1`, `g=0`, and integer delta is one. The conductor cannot kill this persistent difference.

*Needs:* §§2.1–2.2; GroebnerGeometry G4, eventual Hilbert polynomials and graded sheafification/global-section comparison; SchemeAndStackFoundations §0.20, finite normalization, and §2.6, Serre vanishing; Tau Ceti high-degree Riemann–Roch.

### 2.4 Base points and very ampleness

`IsBasePointFree D`, `IsVeryAmple D` as pinned. Prove: very ample implies base-point-free (over perfect `k`, split a closed point by a finite
constant extension and apply the degree-one condition there, then descend the base locus); both are invariant
under linear equivalence; `IsVeryAmple D → 2 ≤ D.dim`; `IsVeryAmple D → generates` for
*ofBasis D b*, so the complete model of a very ample divisor is a model datum of degree `deg D`
with `Model.divisor = D`; for `[IsAlgClosed k]` the definition reduces to Hartshorne IV.3.1's
`dim |D − P − Q| = dim |D| − 2` for all points `P, Q` (including `P = Q`).

The API includes:

- Both predicates are invariant under linear equivalence.
- Over perfect k, very ampleness implies base-point-freeness and generation of the function field by section ratios.
- Over an algebraically closed field, very ampleness agrees with separation of every effective divisor of degree two, including a doubled point.

**Checks.**

- On `ℙ¹`, `L(∞)` has dimension two and removal of each rational point leaves dimension one: the divisor is base-point-free and very ample.
- On an elliptic curve, `2O` is base-point-free with two sections but not very ample: a fibre of its degree-two map imposes only one condition.
- On an elliptic curve, `3O` has three sections and every length-two effective divisor leaves one; it is very ample.
- On a smooth plane quartic over ℂ, `D=K+P` has `ℓ(D)=ℓ(D−P)=3`; it fails base-point-freeness and very ampleness, even though removing its fixed point gives the canonical embedding.
- On a genus-two curve, the canonical divisor is base-point-free with two sections but not very ample; a hyperelliptic fibre leaves dimension one instead of zero.
- The zero divisor on a positive-genus curve is base-point-free (dimensions one and zero) but not very ample; negative-degree divisors have no sections and fail both conditions.
- A double cover of a pointless conic is tested after finite constant extension: a conjugate hyperelliptic pair violates the two-condition law, even without a rational degree-two pencil over the ground field.

*Needs:* §2.1; AlgebraicCurves Layer 8, finite constant extensions and conorm; the geometric comparisons use perfect `k`.

### 2.5 The `2g` and `2g + 1` theorems

`2g ≤ deg D → IsBasePointFree D` and `2g + 1 ≤ deg D → IsVeryAmple D`, for `hF`, `hex`, with
`[PerfectField k]` for the second (the conorm to a finite constant extension keeps the degree and
`ℓ`, `TauCeti.Divisor.degree_conorm_of_constantCompositum_eq_top`, `TauCeti.Divisor.dim_conorm`, and the
high-degree theorem applies to `D − E` with `deg (D − E) ≥ 2g − 1`). Sources: Stacks, Tag 0E3C
for the first; for the second, Tag 0E3D over each finite constant extension, with `Z` the
subscheme of a nonzero `E`, and Tag 0H2V for the line bundle `𝒪(D)`. The scheme form is
SchemeAndStackFoundations §3.2 `lineBundle_degree_bounds`; 9.1 identifies the two.

The bounds are `isBasePointFree_of_two_mul_genus_le` and
`isVeryAmple_of_two_mul_genus_add_one_le`.

*Needs:* §2.4; Tau Ceti `Divisor.dim_conorm`, degree conorm and high-degree Riemann–Roch.

### 2.6 Coordinate expressions and maps between models

For a model `x` and `f ∈ F`, a *coordinate expression* is a pair `(A, B)` of homogeneous
polynomials of the same degree with `aeval x B ≠ 0` and `f = aeval x A / aeval x B`; every `f`
has one (the ratios generate `F`, and sums and products of ratios of forms of equal degree are
again such ratios); two pairs `(A,B)` and `(A',B')` with nonzero evaluated denominators represent
the same function exactly when `AB' − A'B ∈ homogeneousIdeal x` (their cross-products
have the same total degree, even if the pairs have different degrees); the degree
of `f` as a map, `[F : k(f)] = deg (f)_∞`, does not depend on the expression. A *map of models*
from a model `x : Model k F n` to a model `y : Model k F' m` over a specified
`k`-embedding `ι : F' →ₐ[k] F` is a tuple of forms of equal degree with
`aeval x (Φ j) = c · ι(y j)` for a common `c ∈ Fˣ`; its degree is `[F : F']`. Pin the LMFDB
conventions as data: a map to `X(1)` with `codomain_model_type 1` is a coordinate expression of
`j ∈ F`, with type `3` of `j − 1728`, and with type `4` a pair of expressions `(e₄, e₆)` with
`j = 1728 e₄³ / (e₄³ − e₆²)`; the degree of the `j`-map is `[F : k(j)]`; that this equals the index
of `H` is the modular-curve sibling's theorem.

The API includes:

- Every element of the model function field has an equal-degree homogeneous-fraction expression with nonzero denominator.
- Equality is cross-multiplication modulo the homogeneous ideal; sums, products and inverses of nonzero functions admit homogenized expressions.
- Maps carry a specified embedding of the target function field into the source function field; composition multiplies finite degrees.

**Checks.**

- On `ℙ¹`, `(X,Z)` and `(2X,2Z)` over characteristic zero represent the same function: their cross-product is zero, although their components differ modulo the zero ideal.
- The pairs `(X,Z)` and `(X+Z,Z)` have cross-product `−Z² ≠ 0`, and represent different functions.
- The pair `(X,0)` is excluded by its zero evaluated denominator; homogenizing `(t+1)/t` gives `(X+Z,X)`.
- For the elliptic projection to `(x:1)`, source function field is `k(x,y)` and target is `k(x)`; the map degree is two.

This is the homogeneous-fraction construction (Fulton, §4.2, pp.46–47, projective function fields);
the cross-product criterion is derived from equality of fractions in a field and the
homogeneous evaluation kernel in §2.2. The map degree is Tau Ceti `Divisor.degree_poles`.

*Needs:* §§2.1–2.2; Mathlib localization fractions and field-degree towers.

### 2.7 The image curve and its cohomological arithmetic genus

`ℙⁿ_k` as pinned. For a model datum `x` with `D := Model.divisor x`, construct a
morphism `φ_x : X_F → ℙⁿ_k` with `φ_x^* 𝒪(1) ≅ 𝒪(D)` and `φ_x^* X_i = x_i` as sections (the graded
`k`-algebra map `k[X₀, …, X_n] → ⊕_m L(m·D)`, `X_i ↦ x_i`, into Tau Ceti's section ring
`TauCeti.Divisor.sectionRing D`, and SchemeAndStackFoundations §0.3's
Proj functoriality; Tau Ceti `WeilDivisor/Scheme/Sheaf.lean` for `𝒪(D)` on `X_F`); its
scheme-theoretic image is `Proj (k[X]/homogeneousIdeal x)`, an integral projective curve `C'`
with `k(C') ≅ F`; `φ_x : X_F → C'` is the normalization (finite, birational); the degree of `C'`
(the leading coefficient of its Hilbert polynomial) is `Model.degree x`
(SchemeAndStackFoundations §3.3 `vectorBundleDegree_pullback` for `𝒪(1)` along the birational
`φ_x`). The coordinate subspace itself has no base points by the definition of `Model.divisor`: at
each place some coordinate attains the defining minimum. Thus every model datum gives this map.

For this image, prove `arithmeticGenus x = h¹(C′,𝒪_C′)`. Its Hilbert polynomial is
`χ(𝒪_C′(m))` for large `m` by the graded sheafification/global-section comparison
(GroebnerGeometry G4) and Serre vanishing (SchemeAndStackFoundations §2.6),
and Riemann–Roch on the integral projective curve gives
`χ(𝒪_C′(m)) = m·deg C′ + χ(𝒪_C′)` (§3.3).
Exact constants give `H⁰(C′,𝒪_C′)=k`, so `χ(𝒪_C′)=1−h¹(C′,𝒪_C′)`.
This comparison uses no local delta invariant. The sources are Hartshorne III.5.2 and
IV.1.3, and the singular-curve Riemann–Roch contract of SchemeAndStackFoundations §3.3.

The API includes:

- Every model tuple defines a morphism to projective space with hyperplane pullback equal to its model divisor.
- Its image has the homogeneous evaluation ideal and its normalization is the regular model of the source function field.
- The image degree and cohomological arithmetic genus equal the invariants defined in §§2.1–2.3.

**Checks.**

- For a line, the image is `ℙ¹` and both arithmetic and cohomological genus are zero.
- For a smooth cubic, the normalization is an isomorphism and both genera are one.
- For the cuspidal cubic, the image has `h¹=1` while its normalization has `h¹=0`; the comparison gives arithmetic genus one without assuming smoothness.

*Needs:* §§2.1–2.3; AlgebraicCurves Layer 12, regular model and line-bundle dictionary; GroebnerGeometry G4, eventual Hilbert polynomials and graded sheafification/global-section comparison; SchemeAndStackFoundations §§0.3, 0.20, 2.6, 3.3, Proj, finite normalization, Serre vanishing and singular Riemann–Roch.

### Examples

The line, conic and cusp in §§2.1–2.7 distinguish a coordinate map, a birational model and its normalization.

### Dependencies

Pinned homogeneous polynomial and divisor theory; GroebnerGeometry G4; SchemeAndStackFoundations §§0.3, 0.20, 2.6, 3.3; AlgebraicCurves Layer 12. No input from Layers 4 or 9.

## Layer 3: the canonical map, Noether's theorem, canonical models

Hartshorne IV.5 (IV.5.2 for Noether's theorem); ACGH Ch. III §§2–3 (Max Noether, Petri);
Saint-Donat 1973; Stichtenoth VI.2.

### 3.1 Regular differentials and effective canonical divisors

Use the regular-differential space `weilDifferentialFiltration (0 : Divisor k F)`,
with dimension `g` by `finrank_weilDifferentialFiltration_zero`. For `g ≥ 1` there is an effective canonical divisor (`ℓ(W) = g ≥ 1` and 1.2's
effective representative); for `g = 0` none (`deg W = −2`). For `ω ≠ 0` regular, the map
`L((ω)) → Ω(0)`, `f ↦ fω`, is an isomorphism (Tau Ceti `riemannRochSpaceEquivWeilDifferentialFiltration`).

The existence statement is Tau Ceti's `TauCeti.exists_nonneg_isRiemannRochDivisor` at the pin
(`TauCeti/FieldTheory/FunctionField/Differential/CanonicalDivisor.lean`), proved by this route.

*Needs:* Tau Ceti `exists_nonneg_isRiemannRochDivisor`, `finrank_weilDifferentialFiltration_zero` and `riemannRochSpaceEquivWeilDifferentialFiltration`.

### 3.2 The canonical system has no base points

For `g ≥ 1`, `IsBasePointFree W`: for a place `P`, Riemann–Roch gives
`ℓ(W − P) = g − 1 − deg P + ℓ(P)`, and `ℓ(P) ≤ deg P` for `g ≥ 1` (an effective divisor `A ≠ 0`
with `ℓ(A) = deg A + 1` forces `g = 0`: Riemann–Roch at `A` and at `W − A`), so `ℓ(W − P) < g`.
(Hartshorne IV.5.1 for rational points.) Hence the canonical system defines a map in every
genus `≥ 1`; in genus `1` it is the constant map (`W = 0`).

The base-point-freeness target is `isBasePointFree_of_isRiemannRochDivisor`.

*Needs:* §2.4; Tau Ceti Riemann–Roch and Clifford inequality.

### 3.3 The canonical field and the canonical model

`canonicalField k F` as pinned, independent of the canonical divisor chosen (two canonical
divisors differ by a principal divisor, which multiplies `L(W)` by a function and leaves ratios
unchanged); `canonicalField ≤ ⊤`, and `[F : canonicalField]` is finite for `g ≥ 2` (the ratios
contain a transcendental element since `ℓ(W) ≥ 2`). `canonicalModel W b` for an effective
canonical `W` and a basis `b` of `L(W)`, a `Model k F (g − 1)` exactly when `canonicalField = ⊤`,
of degree `2g − 2`, nondegenerate, complete, well defined up to `GL_g(k)`. Automorphisms act:
`F ≃ₐ[k] F` acts linearly on `L(W)` up to the identification of `L(W)` with `L(σW)` (Tau Ceti
`riemannRochSpaceEquivSmul`), hence on the canonical model through `PGL_g(k)`, faithfully when
`canonicalField = ⊤` and `g ≥ 3`.

The ratio-generation input is `adjoin_basis_div_eq_top`, used by the definition
`canonicalModel`; `canonicalModel_divisor` states its divisor comparison.

The API includes:

- Canonical section ratios give the same subfield for every canonical divisor, and that subfield has finite index for genus at least two.
- When the subfield is the whole field, a basis gives a nondegenerate complete canonical model of degree `2g−2`.
- Changes of canonical divisor and basis give projectively equivalent models; automorphisms act faithfully when the canonical model exists.

**Checks.**

- For `k(t)`, every canonical divisor has degree `−2`, its sections are zero and the ratio set is empty, giving the bottom field; no canonical model exists.
- For genus one, the section space is one-dimensional, all ratios are constants, and the canonical field is the bottom field.
- For `y²=x⁹−1` in characteristic zero, canonical ratios generate `k(x)` with field index two, so no birational canonical model exists.
- For a smooth plane quartic, canonical ratios generate its whole function field, its canonical model has degree four and delta zero.
- Multiplying the canonical section space by a nonzero function leaves every ratio unchanged; scaling by zero is excluded.
- Changing a basis by an invertible matrix preserves the field and degree; a singular matrix may lose generation and is excluded.

*Needs:* §§2.1–2.2, 3.1–3.2; Tau Ceti principal-divisor and automorphism actions on Riemann–Roch spaces.

### 3.4 Noether's theorem

For `[PerfectField k]`, `hF`, `hex`, `2 ≤ g`, the following are equivalent: (i) `IsVeryAmple W`;
(ii) `F` is not geometrically hyperelliptic; (iii) `3 ≤ gon_{k̄}(F)`; (iv) over an algebraically
closed constant extension `k' / F'`, `canonicalField k' F' = ⊤`. Proof of (i) ⟺ (ii): by
Riemann–Roch, for effective `E` of degree `≤ 2` over `k'`, `ℓ(W − E) = g − deg E + ℓ(E) − 1`, so
(i) says exactly that no effective divisor of degree `≤ 2` over any finite constant extension has
`ℓ ≥ 2`; over a perfect field a degree-two divisor with `ℓ = 2` over some finite extension exists
iff one exists over `k̄` (1.7's Lefschetz statement) iff `F_{k̄}` is hyperelliptic (Stichtenoth
Lemma 6.2.2(a); away from characteristic two this is the pinned
`isHyperellipticFunctionField_iff_two_le_genus_and_exists_degree_eq_two_and_two_le_dim`, which
carries `(2 : k) ≠ 0`; in characteristic two the degree-two divisor still gives an index-two
subfield by the pinned `exists_transcendental_finrank_adjoin_eq_two_of_degree_eq_two`, separable
over the perfect field `k̄` by Tau Ceti `TauCeti.isSeparable_adjoin_of_finrank_prime`).
(ii) ⟺ (iii) is 1.5 over `k̄`. (iv) is the birational half (Hartshorne IV.5.2 proves (i) ⟹ closed
immersion over `k̄`, whence birationality; the converse because a `2 : 1` canonical map has
`[F' : canonicalField] = 2`). Also: for `g = 2` every `F` is geometrically hyperelliptic, so the
canonical system is never very ample and there is no canonical model (1.5(c)). The scheme-level
"embedding" is 9.1.

The algebraically closed statement is `noether`;
`noether_iff_canonicalField` states the perfect-field equivalence between very ampleness
and the equality of the canonical field with F.

*Needs:* §§1.5, 1.7, 2.4, 3.2–3.3; Tau Ceti Riemann–Roch.

### 3.5 The canonical image of a geometrically hyperelliptic curve

For `[PerfectField k]`, `g ≥ 2`, `F` geometrically hyperelliptic: `K₀ := canonicalField k F` has
`[F : K₀] = 2`, `genus k K₀ = 0`, and `K₀` is the unique subfield of index `2` and genus `0`
(uniqueness over `k̄` is Tau Ceti `adjoin_eq_adjoin_of_finrank_adjoin_eq_two`; descend). When `F`
is hyperelliptic over `k` with `F / k(x)` of degree two, `K₀ = k⟮x⟯` (Tau Ceti
`TauCeti.adjoin_setOf_repartitionDualMul_eq_adjoin`: the ratios of regular differentials generate
`k(x)`, with a basis `x^i ω`, `0 ≤ i ≤ g − 1`, by `TauCeti.weilDifferentialFiltration_zero_eq_span_pow`). The model of `|W|` factors as `F ⊇ K₀` followed by the
complete model of a divisor of degree `g − 1` on `K₀`: the *rational normal curve* of degree
`g − 1` in `ℙ^{g−1}` (a genus-zero field, a divisor `D₀` of degree `g − 1` with `ℓ(D₀) = g`; its
homogeneous ideal is generated by the `2 × 2` minors of a `2 × (g−1)` matrix of linear forms when
`K₀ ≅ k(t)`).

The rational-subfield case is `finrank_canonicalField_eq_two`.

*Needs:* §§1.4, 3.3–3.4; Tau Ceti `adjoin_setOf_repartitionDualMul_eq_adjoin` and `adjoin_eq_adjoin_of_finrank_adjoin_eq_two`.

### 3.6 Rationality of the canonical image and even genus

For `K₀` as in 3.5: `K₀ ≅ k(t)` iff `index k K₀ = 1` iff `F` is hyperelliptic over `k`
(1.4(a), 1.5). Since `K₀` carries the divisor `D₀` of odd degree `g − 1` when `g` is even,
`index k K₀ ∣ g − 1`, and `index k K₀ ∣ 2` (1.4(a)): **a geometrically hyperelliptic curve of
even genus is hyperelliptic over `k`**. For odd `g`, `K₀` may be a conic without rational points
(the LMFDB's model type `7`); then `gonality k F = 4` by 5.2(b).

The descent target is `isHyperellipticFunctionField_of_even_genus`.

**Checks.**

- For even genus four, `g−1=3` and `gcd(3,2)=1`, so the canonical conic has index one.
- For genus two, `g−1=1` already gives a degree-one divisor on the quotient.
- For genus three, `g−1=2` does not force index one; a pointless quotient conic has index two.

This is a derived target: use the genus-zero degree-one rationality theorem
(Stichtenoth, Proposition 1.6.3;
`TauCeti.nonempty_algEquiv_ratFunc_of_genus_eq_zero_of_divisor_degree_eq_one`,
`TauCeti/FieldTheory/FunctionField/Consequences/GenusZero.lean:120`), the hyperelliptic canonical image
(Proposition 6.2.4), and divisibility by the index from §1.4.

*Needs:* §§1.4–1.5, 3.5; integer divisibility.

### 3.7 Max Noether's theorem (projective normality)

For `[PerfectField k]`, `3 ≤ g`, `F` not geometrically hyperelliptic, and `W` canonical: for
every `m ≥ 1`, `L(m • W)` is spanned by the `m`-fold products of elements of `L(W)`
(`Submodule.span k {∏_{i < m} f i ∣ f : Fin m → L(W)} = L(m • W)`). Consequences: the canonical
model is projectively normal, *S_m = L(m·W)*, `hilbertFunction (canonicalModel) m = (2m − 1)(g − 1)`
for `m ≥ 2` and `= g` for `m = 1`, `arithmeticGenus = g`, `delta = 0`, and the canonical ring
`⊕_m L(m·W)` is generated in degree one. Source: ACGH III §2 (Max Noether's theorem, proved by the
base-point-free pencil trick and Castelnuovo's lemma); Saint-Donat 1973 §2. For geometrically
hyperelliptic `F`, over `k̄` write its degree-two cover in weighted coordinates as
`w² + h_{g+1}(u,v)w = f_{2g+2}(u,v)`, with weights `1,1,g+1`.
The canonical ring is the `(g−1)`-Veronese subring of this weighted ring:
its degree-`m` piece is the direct sum of binary forms of degree `m(g−1)` and
`w` times forms of degree `m(g−1)−g−1` (a negative degree contributes zero).
For `g ≥ 3` it is generated in canonical degrees at most two, with relations in degrees at
most four. For `g = 2` the generators have weights `(1,1,3)` and the relation is
`w² + h₃(u,v)w = f₆(u,v)`. Both presentations keep the linear term in characteristic two;
only when `2 ≠ 0` may completing the square remove it.
(Voight–Zureick-Brown, arXiv:1501.04657v4, §2.3 equation (2.3.2), p.14, and §2.7, pp.20–23.)

The acceptance statement `noether_projectiveNormality` carries perfect `k` and
`canonicalField k F = ⊤`, equivalent by §§3.4–3.5 to geometric nonhyperellipticity.

The API includes:

- The graded canonical ring multiplies sections by multiplying rational functions, and has degree-zero part k under exact constants.
- For a nonhyperelliptic curve over a perfect field it is generated in degree one, with the stated Hilbert dimensions.
- In the hyperelliptic case the weighted cover relation and its Veronese subring give generators and relations with both quadratic and linear cover terms in characteristic two.

**Checks.**

- In genus two in characteristic two, `y²+y=x⁵` gives `w²+v³w=u⁵v`; weighted degrees are six and the w-derivative is `v³ ≠ 0`.
- For the same genus, the canonical graded dimensions in degrees one, two, three are `2,3,5`; the fifth degree-three section requires the weight-three generator.
- For hyperelliptic genus three, degrees one and two have dimensions three and six; binary forms give only five degree-two sections, so a new generator is required.
- For a nonhyperelliptic genus-four curve, the degree-two dimension is `3(g−1)=9`, not ten; one quadric relation accounts for the difference.

*Needs:* §§2.2, 3.4–3.5; the base-point-free pencil trick and general-divisor argument of Saint-Donat §2, pp.160–165 (targets of this section).

### 3.8 Enriques–Babbage and Petri

Under the hypotheses of 3.7 and `g ≥ 4`, over an algebraically closed `k` (descend afterwards):
the degree-two part `I₂` of the homogeneous ideal of the canonical model has dimension
`(g−2)(g−3)/2`; the quadrics in `I₂` cut out exactly the canonical curve unless `gon_{k̄}(F) = 3`
(trigonal) or `g = 6` and `F` has a smooth plane model of degree `5`, in which cases they cut out
a rational normal scroll, respectively the Veronese surface (Enriques–Babbage); **Petri**:
`homogeneousIdeal` is generated by `I₂` unless `F` is trigonal or a plane quintic of genus six,
in which cases it is generated by `I₂` and `I₃`. The bound `g ≥ 4` is needed: for `g = 3` every
non-hyperelliptic `F` is trigonal, `I₂ = 0`, and the ideal is generated by a quartic (3.9(a)), not
by `I₂` and `I₃`. Source: Saint-Donat 1973 (unnumbered theorem, p.157, §3, p.165, and
§§4.11–4.13, pp.174–175; the degree-two-and-three assertion requires `g ≥ 4`,
with the genus-three quartic treated in §4.13), ACGH III §3 (Petri's analysis). Prerequisites: 3.7, the quadrics containing a rational normal scroll (3.5's ideal of
the rational normal curve generalized to scrolls, a milestone here), Castelnuovo's lemma. One proof uses Petri's syzygy computation with a general hyperplane section; the low-genus
cases in §3.9 test its degree bounds.

The statements are `petri` for quadratic generation and `petri_quadrics_and_cubics`
for generation in degrees two and three, including both exceptions.

**Checks.**

- A genus-four canonical complete intersection has ideal `(Q,C)` with degrees two and three; a cubic is essential and is covered by the degree-two-and-three statement.
- A nontrigonal genus-five canonical curve has three independent quadrics and is their complete intersection.
- A genus-three plane quartic has no quadrics or cubics in its ideal and needs a quartic; the hypothesis `g≥4` excludes it.

*Needs:* §3.7; the rational-normal-scroll equations and Castelnuovo lemma in Saint-Donat §§3–4, pp.165–175 (targets of this section).

### 3.9 Canonical curves of genus three, four, five

(a) `g = 3`, not geometrically hyperelliptic: the canonical model is a plane model of degree `4`,
`homogeneousIdeal` is generated by one irreducible quartic `G` with `IsSmoothPlaneEquation G` (4.3), and
conversely the function field of a smooth plane quartic has `canonicalField = ⊤` with the
quartic as canonical model (Tau Ceti
`TauCeti.divisorClass_sub_three_zsmul_sup_poles_eq_canonicalClass_of_isHomogeneous` and
`TauCeti.riemannRochSpace_sub_three_zsmul_sup_poles_eq_span_of_isHomogeneous`: the canonical
divisor is cut out by the forms of degree `d − 3 = 1`). (b) `g = 4`: the canonical model in `ℙ³`
has `homogeneousIdeal` generated by an irreducible quadric `Q` and a cubic; the quadric has rank
`4` (two rulings, two trigonal pencils) or rank `3` (one pencil, `F` has a unique `g¹₃`);
`gon_{k̄} = 3`. (c) `g = 5`, not trigonal: `homogeneousIdeal` is generated by three quadrics and
the canonical curve is their complete intersection, `gon_{k̄} = 4`; trigonal: the quadrics cut
out a cubic scroll and a cubic generator is needed (the Petri exception). (Hartshorne IV
Examples 5.5.1–5.5.3 for (a)–(c) over `k̄`; ACGH III §3.) Each is stated as a theorem about the
ideal, with 4.3 for smoothness.

*Needs:* §§2.2, 3.4, 3.7; Tau Ceti smooth-plane canonical class (`PlaneCurve/Projective.lean`); the ideal calculations are the low-genus input to §3.8.

### Examples

The genus-two characteristic-two relation and genus-four quadric–cubic model are the examples in §§3.7–3.8.

### Dependencies

Layers 1–2 and Tau Ceti's hyperelliptic and smooth-plane-curve modules. The low-genus ideal computations in §3.9 can precede the general Petri proof.

## Layer 4: plane models and the genus–degree formula

Fulton Ch. 5, Ch. 7 §7.4, Ch. 8 §8.3; Tau Ceti's smooth plane curves for the smooth
case; Hartshorne IV.3.

### 4.1 Plane models

A *plane model* is a `Model k F 2`; `homogeneousIdeal x` is principal, generated by an
irreducible homogeneous `G` of degree `d = Model.degree x`, unique up to `kˣ`; conversely an
irreducible homogeneous `G` in `k[X, Y, Z]` not divisible by `Z` with `F ≅ k(X/Z, Y/Z)` under
`G(X/Z, Y/Z, 1) = 0` gives a plane model (Tau Ceti `TauCeti.isFunctionField_of_aeval_eq_zero`,
and `TauCeti.ker_aeval_eq_span_singleton_of_irreducible` for the affine relation ideal
`(G(X, Y, 1))`, whose homogenization is `(G)`). Over a field for which `F / k` is separably generated (any perfect `k`),
every `F` has a plane model: `F = k(x, y)` with `y` separable over `k(x)` (primitive element),
`G` the homogenized minimal polynomial. `d = 1, 2 ⟹ g = 0`; `d ≥ 3` for `g ≥ 1`.

The plane-equation statement is `Model.exists_generator`.

*Needs:* §2.2; Mathlib unique factorization and primitive elements; Tau Ceti plane-curve function fields (`PlaneCurve/Basic.lean`, `PlaneCurve/ConstantField.lean`).

### 4.2 The Hilbert function of a plane curve

For a plane model of degree `d`: `hilbertFunction x m = d·m + 1 − (d−1)(d−2)/2` for all
`m ≥ d − 2` (the graded pieces of `k[X,Y,Z]/(G)`: `binom(m+2, 2) − binom(m−d+2, 2)`). Hence
`arithmeticGenus x = (d−1)(d−2)/2` and **`g = (d−1)(d−2)/2 − delta x`** with `delta x ≥ 0`. Pure
commutative algebra over Mathlib's `MvPolynomial`, independent of the geometry of the
singularities; the local description of `delta` is 4.4.

The integer identity is `Model.two_mul_genus_eq`.

*Needs:* §§2.2–2.3, 4.1; homogeneous polynomial dimensions.

### 4.3 Smooth plane models

`IsSmoothPlaneEquation G` as pinned. Prove the projective Nullstellensatz (from Mathlib's affine
`vanishingIdeal_zeroLocus_eq_radical`): for a homogeneous ideal `J ⊆ k̄[X,Y,Z]`, `J` contains a
power of the irrelevant ideal iff `J` has no common zero in `ℙ²(k̄)`; hence `IsSmoothPlaneEquation G` iff
`G, ∂G/∂X, ∂G/∂Y, ∂G/∂Z` have no common zero in `ℙ²(k̄)`, and when `(d : k) ≠ 0` the generator
`G` is redundant (Euler). Theorem: `IsSmoothPlaneEquation G → genus k F = (d−1)(d−2)/2` and `delta x = 0`
(Tau Ceti `TauCeti.genus_eq_of_isHomogeneous`, over every field, for `G` with no common zero
with its partial derivatives over an algebraically closed extension of `k`, which the projective
Nullstellensatz above gives; then `delta x = 0` by 4.2). The converse over a perfect field follows after the local delta sum in §4.4.

The smoothness implication is `Model.delta_eq_zero_of_isSmoothPlaneEquation`.

The API includes:

- The Jacobian-ideal predicate is invariant under invertible linear coordinates and multiplication of the equation by a nonzero scalar.
- It is equivalent to absence of projective common zeros of the equation and all partial derivatives after algebraic closure.
- For an integral plane model it implies delta zero; the reverse implication needs perfectness and follows after §4.4.

**Checks.**

- For a line `G=X`, a partial derivative is one, the Jacobian ideal is the unit ideal and the predicate holds with `N=0`.
- For `G=0`, the Jacobian ideal is zero and contains no power of a variable; the predicate fails.
- For `Y²Z−X³`, the cusp `(0:0:1)` is a common zero, so the predicate fails; for a smooth conic in characteristic two, the equation itself must remain in the Jacobian ideal when Euler cannot remove it.

*Needs:* §§4.1–4.2; Mathlib affine Nullstellensatz and Euler identity; Tau Ceti `genus_eq_of_isHomogeneous`; the converse uses §4.4.

### 4.4 Local delta invariants and their sum

For a plane model with equation `G` and a closed point `p` of `V(G)` (a maximal ideal of an
affine chart ring `A = k[x, y]/(g)` of the curve, each closed point lying on at least one chart
and `δ_p` being chart-independent), `δ_p := finrank k (Ã_𝔪 ⧸ A_𝔪)` where `Ã` is the integral
closure of `A` in `F` (Tau Ceti `HolomorphyRing/*`: `Ã` is the holomorphy ring of the places
centred on the chart; `Ã_𝔪` is the semilocal ring of the places over `p`). Prove `δ_p = 0` iff
`A_𝔪` is regular, `δ_p` is finite, nonzero at finitely many `p`, and **`delta x = Σ_p δ_p`**.
Route of record: the normalization sequence `0 → O_{C'} → ν_* O_X → ⊕_p Õ_p/O_p → 0` on the image
curve `C' = V(G)` and Riemann–Roch for the singular curve `C'`
(SchemeAndStackFoundations §3.3 `vectorBundle_riemann_roch`: `χ(O_{C'}) = 1 − p_a`) against
`χ(ν_* O_X) = χ(O_X) = 1 − g`, with `p_a = arithmeticGenus x` by §2.7. Corollary (Gorenstein
property of plane curve singularities, consumed in 4.5): with `𝔠_p` the conductor of `A_𝔪` in
`Ã_𝔪`, `finrank k (Ã_𝔪 ⧸ 𝔠_p) = 2 δ_p` (Serre, *Algebraic Groups and Class Fields*, Ch. IV §11).

The API includes:

- Local delta is independent of the affine chart, finite, and nonzero at only finitely many closed points.
- It vanishes exactly at regular points and its sum is the global integer delta.
- For plane curve local rings the conductor colength in the normalization is twice local delta, measured over the ground field.

**Checks.**

- At a smooth rational point the normalization quotient has dimension zero and the conductor quotient also has dimension zero.
- For `k[t²,t³]`, the normalization quotient is spanned by `t`, so delta is one; the conductor quotient has basis `1,t` and dimension two.
- At a separable residue-degree-two ordinary node, local delta over `k` is two and the conductor quotient has dimension four; counting only support points would give one.

*Needs:* §§2.7, 4.1–4.2; SchemeAndStackFoundations §§0.20, 3.3, finite normalization and singular Riemann–Roch; Serre IV §11, conductor duality.

### 4.5 Multiplicity, tangent cones, ordinary points and nodes

For a closed point `p`, first define the intrinsic multiplicity as the Hilbert–Samuel
multiplicity of its one-dimensional local ring. It equals one exactly when that ring is
regular, hence exactly when `δ_p = 0` (§4.4). For the residue-coordinate formulas assume
`κ(p)/k` separable: after an étale residue extension, smooth ambient coordinates `(u,v)`
identify the completed plane equation over `κ(p)`. The intrinsic multiplicity `r_p` is
then the order of this equation and its tangent cone is the degree-`r_p` initial binary form.
Define ordinary points by geometrically distinct tangent lines, and nodes by ordinary
multiplicity two. Under this separability hypothesis prove
`δ_p ≥ [κ(p):k] · r_p(r_p−1)/2`, with equality at ordinary points
(Fulton §8.3 Proposition 5 and Corollary 1, pp.102–103, after separable residue extension;
the general inequality uses the conductor calculation of §4.4).
The converse is false: the cusp `y² = x³` has `r_p = 2`
and `δ_p = 1 = r_p(r_p − 1)/2` (normalization `t ↦ (t², t³)`, `Õ/O` spanned by `t`), with the
double tangent `y² = 0`.
Hence: **for a plane model whose singular points have separable residue fields and are all ordinary,
`g = (d−1)(d−2)/2 − Σ_p [κ(p):k] · r_p(r_p − 1)/2`** (Fulton Ch. 8 §8.3 Proposition 5 and Corollary 1),
and for a nodal model `g = (d−1)(d−2)/2 − (number of geometric nodes)`. Boundary checks: a tacnode
has `r_p = 2`, `δ_p = 2`; a cusp has `r_p = 2`, `δ_p = 1` and is not ordinary; the point at infinity of the sextic model of a genus-two curve has
`r_p = 4` and `δ_p = 8` (§Worked examples).

The API includes:

- Intrinsic multiplicity is unchanged by a change of local parameters and detects regularity by the value one.
- With separable residue field, the tangent cone is the initial binary form and ordinary means it has geometrically distinct linear factors.
- A node is ordinary multiplicity two; its ground-field delta is its residue degree, while the general multiplicity expression is only a lower bound.

**Checks.**

- An ordinary rational node has multiplicity two, two distinct tangent lines and delta one; a cusp has the same multiplicity and delta but only one double tangent, so is not ordinary.
- A tacnode has multiplicity two and delta two, strictly greater than `2·1/2=1`.
- Over `k=𝔽₂(a)`, `y²=x³+a` at `(x,y²−a)` has intrinsic parameter x, multiplicity one and delta zero; after adjoining `√a` it becomes a cusp of multiplicity two and delta one. The inseparable residue extension is excluded from the residue-coordinate formula.
- The sextic hyperelliptic plane model in §4.7 has multiplicity four and delta eight, greater than six, so the ordinary-point equality fails.

*Needs:* §4.4; local Hilbert–Samuel multiplicity and conductor duality; Fulton §8.3, adjoint conditions.

### 4.6 Plane models with only ordinary singularities

Over an algebraically closed `k`, every `F` has a plane model all of whose singular points are
ordinary (Fulton Ch. 7 §7.4 Theorem 2, pp.90–91, with Appendix A, p.113,
for the positive-characteristic general-position step: a finite sequence of quadratic transformations, with the
multiplicity and intersection-number bookkeeping of that section). State the quadratic
transformation `(X : Y : Z) ↦ (YZ : XZ : XY)` on model data, its effect on `Model.degree`
(`d ↦ 2d − r₀ − r₁ − r₂` for the multiplicities at the three fundamental points) and on
`delta`, and the termination argument. The generic-projection route to a *nodal* model
(Hartshorne IV.3.10–3.11) is excluded below; the LMFDB stores a given plane model and needs
4.2–4.5 to read its genus, not an existence theorem for nodal models.

*Needs:* §§4.1, 4.5; Fulton §7.4 and Appendix A, quadratic-transform degree and multiplicity formulas.

### 4.7 Plane models of hyperelliptic curves

For `F` hyperelliptic over `k`, `(2 : k) ≠ 0`, with `y² = f(x)`, `f` squarefree of degree
`2g + 1` or `2g + 2` (Tau Ceti `TauCeti.IsHyperellipticFunctionField.exists_squarefree_sq_eq_aeval`): the plane model
`Y² Z^{2g} = Z^{2g+2} f(X/Z)` has degree `2g + 2` (degree `2g + 1` when `deg f = 2g + 1`, after
homogenizing to `Y² Z^{2g−1} = …`), one singular point at infinity for `g ≥ 2`, of multiplicity
`2g` (resp. `2g − 1`), and `delta = (2g+1)(2g)/2 − g = 2g²` (resp. `(2g)(2g−1)/2 − g = 2g² − 2g`),
so that 4.2 recovers `g`. This is the plane model the `g2c` pages display; the Weierstrass equation itself,
its minimality and its invariants are the hyperelliptic sibling's.

*Needs:* §§4.1–4.5; Tau Ceti `IsHyperellipticFunctionField.exists_squarefree_sq_eq_aeval`, the squarefree hyperelliptic equation away from characteristic two.

### Examples

The node, cusp, tacnode and inseparable residue point in §§4.4–4.5 distinguish multiplicity, delta, regularity and smoothness.

### Dependencies

Layer 2, especially §2.7, and Tau Ceti's plane-curve and hyperelliptic-model modules. Local delta theory in §4.4 precedes the converse smoothness implication of §4.3; no Layer 9 input.

## Layer 5: Clifford's equality, Castelnuovo–Severi, Brill–Noether

Stichtenoth 1.6.13, 3.11.3; Hartshorne IV.5.4; ACGH Ch. III §1, Ch. V §1 (Theorem 1.1);
Kleiman–Laksov 1972; Fulton, *Intersection Theory*, Ch. 14.

### 5.1 Clifford's theorem and its equality case

Clifford is consumed (Tau Ceti `two_mul_dim_le_degree_add_two`, arbitrary exact constant field).
Equality case, for `[PerfectField k]`: if `0 < deg D < 2g − 2` and `2 ℓ(D) = deg D + 2`, then `F` is
geometrically hyperelliptic, and if `F` is hyperelliptic over `k` with hyperelliptic subfield
`k(x)` and `D₂ := (x)_∞` then `D ∼ (deg D / 2) • D₂`. (Hartshorne IV.5.4 over `k̄`; descend `ℓ`
and `deg` through `dim_conorm`.) Corollary: for `F` not geometrically hyperelliptic and
`0 < deg D < 2g − 2`, `2 ℓ(D) ≤ deg D + 1`.

The algebraically closed acceptance statement is
`isHyperellipticFunctionField_of_two_mul_dim_eq`.

*Needs:* §§1.5, 1.7, 3.4; Tau Ceti Clifford inequality and linear equivalence.

### 5.2 Castelnuovo–Severi and its corollaries

Castelnuovo's inequality is consumed: for `[PerfectField k]`, subfields `k ⊆ F₁, F₂ ⊆ F` with
`F₁ F₂ = F`, `F / F₁` separable, `nᵢ = [F : Fᵢ]`, `gᵢ = genus k Fᵢ`:
`g ≤ n₁ g₁ + n₂ g₂ + (n₁ − 1)(n₂ − 1)` (Stichtenoth Thm. 3.11.3; AlgebraicCurves Layer 8; the algebraic-curves roadmap's Layer 8). Prove here:
(a) *prime-degree compositum*: if `[F : F₁]` is prime and `F₂ ⊄ F₁` then `F₁ F₂ = F`;
(b) *geometrically hyperelliptic curves have no other low pencil*: for `g ≥ 3` and
`F` hyperelliptic over `k` with subfield `k(x)`, every transcendental `z` with `[F : k(z)] ≤ g`
lies in `k(x)` (Tau Ceti `mem_adjoin_of_finrank_adjoin_le_genus`, stronger than Castelnuovo);
hence `gon_{k̄} = 2` and every pencil of degree at most `g` factors through the
degree-two pencil and has even degree; only the odd degrees from `3` to `g` are excluded over `k̄`; for a double cover of a
conic without rational points, `gonality k F = 4` (the conic has a degree-two pencil over `k`,
and no degree-three function exists by (a) with `n₁ = 2`, `n₂ = 3`: `g ≤ 2`);
(c) hyperelliptic (over `k̄`) and bielliptic together force `g ≤ 3` (`n₁ = n₂ = 2`, `g₁ = 0`,
`g₂ = 1`); (d) two distinct bielliptic involutions force `g ≤ 5`, so for `g ≥ 6` the bielliptic
involution is unique; (e) bielliptic with `g ≥ 5` has `gon_{k̄} = 4` (not hyperelliptic by (c),
not trigonal by (a) with `n₁ = 3`, `n₂ = 2`: `g ≤ 4`, and `≤ 4` by composing); (f) trigonal with
`g ≥ 5` has a unique `g¹₃` (two distinct degree-three subfields: `g ≤ 4`); (g) for a double cover
`F / F₁` and a transcendental `z ∉ F₁` of degree `d`, `g ≤ 2 g₁ + d − 1`. Each corollary assumes
`k` perfect; the separability of `F / F₁` that Castelnuovo's inequality needs is automatic in every
characteristic for the extensions used: `F / F^H` is Galois for a finite subgroup `H`, `F / k(x)`
is separable by the hyperelliptic predicate, and a pencil of prime degree `p` over a perfect field
is separable unless `F` is rational (a purely inseparable extension of `k(x)` of degree `p` is
`k(x^{1/p})`; Tau Ceti `TauCeti.isSeparable_adjoin_of_finrank_prime`). No characteristic
hypothesis appears in (b)–(g).

The pointless-conic case of (b) is `gonality_eq_four_of_index_canonicalField_eq_two` (`g ≥ 3`,
canonical field of index two in `F` and of index two as a genus-zero field); (c), (d) and (e) are
named in 6.4; (f) is `adjoin_eq_adjoin_of_finrank_adjoin_eq_three`.

**Checks.**

- For `y²=x⁹−1` in characteristic zero, genus is four and `[F:k(x²)]=2·2=4≤g`; the even composite pencil exists and factors through `k(x)`.
- The degree-three alternative would give `g≤(2−1)(3−1)=2`, contradicting genus four.
- The bielliptic pairs of degrees two give Castelnuovo bounds three (quotient genera zero and one) and five (both quotient genera one).

*Needs:* §§1.4–1.7, 3.5; AlgebraicCurves Layer 8, Castelnuovo–Severi; Mathlib prime-degree field towers.

### 5.3 The Thom–Porteous formula

For a morphism `φ : E → E'` of vector bundles of ranks `e, e'` on a smooth projective variety `V`
over an algebraically closed field, and `0 ≤ r < min e e'`, the degeneracy locus
`D_r(φ) = {v ∣ rank φ_v ≤ r}` has codimension `≤ (e − r)(e' − r)` at each of its points, and when
it has that codimension its class in the Chow group is the determinant
`Δ^{(e−r)}_{(e'−r)}(c(E' − E)) := det (c_{e'−r+j−i}(E' − E))_{1 ≤ i, j ≤ e−r}` of Chern classes
(check `e = 1`, `r = 0`, `E = L`: the zero locus of `L → E'` has class
`c_{e'}(E' ⊗ L^∨) = c_{e'}(E' − L)`); in particular **`D_r(φ) ≠ ∅` whenever that
determinant is a nonzero class** (the existence form). Source: Fulton, *Intersection Theory*,
Theorem 14.4 and its Example 14.4.1 (the nonemptiness consequence); Kleiman–Laksov 1972 for the
Jacobian application. Prerequisites: SchemeAndStackFoundations §5.3–5.6 (Chern classes,
projective bundles, Gysin maps, intersection products). This section owns the degeneracy-locus formula used in §5.4; the general
intersection operations retain the supplier contracts above.

The API includes:

- The degeneracy subscheme is defined by the appropriate minors, invariant under changes of bundle frames.
- Its support has the stated codimension bound at each point.
- Under expected codimension its Chow class is the determinant; a nonzero determinant implies nonemptiness without that codimension hypothesis.

**Checks.**

- A regular section of a line bundle has zero-locus class `c₁(L)`; for `O(1)` on `ℙ¹` this has degree one and the zero locus is nonempty.
- An isomorphism of equal-rank bundles has empty lower-rank locus and zero relevant determinant.
- The zero map has its whole base as degeneracy locus; without expected codimension its fundamental class is not asserted to equal the Porteous determinant.

*Needs:* SchemeAndStackFoundations §§5.3–5.6, Chern classes, projective bundles and intersection; Fulton Intersection Theory 14.4.

### 5.4 Brill–Noether existence and the gonality bound

For the Chern computation use rational numerical classes on the smooth projective
Picard variety: `N^j(V)_ℚ = CH^j(V)_ℚ / {α | deg(α·β)=0 for every complementary β}`.
MotivesAndAlgebraicCycles §§0.4–0.5 supplies this quotient, its graded ring structure,
the quotient homomorphism from Chow, algebraic-triviality implies numerical-triviality,
and the induced degree map in top degree. Chern classes and Grothendieck–Riemann–Roch are
first formed in Chow by SchemeAndStackFoundations §§5.3–5.8 and then mapped to this quotient.
The existence criterion in §5.3 remains valid after this comparison: a nonzero numerical
image implies a nonzero Chow class, hence a nonempty degeneracy locus.

For an algebraically closed `k`, `hF`, `d ≥ 0`, `r ≥ 0` with `ρ(g, r, d) := g − (r+1)(g − d + r) ≥ 0`,
there is a divisor `D` of degree `d` with `ℓ(D) ≥ r + 1` (ACGH V Theorem 1.1; Kempf 1971;
Kleiman–Laksov 1972, in every characteristic). For `g − d + r ≤ 0` Riemann's inequality
suffices. Proof route otherwise: choose an effective `E` of degree `m` with `m ≥ 2g − 1 − d` and
`d+m−g−r ≥ 0`, the map of
vector bundles `π_* 𝒫(E) → π_* (𝒫(E) ⊗ 𝒪_E)` on `Pic^d` has ranks `e = d + m + 1 − g` and `m`
(JacobianChallenge Layers C–D: `Pic^d`, the Poincaré bundle, cohomology and base change making
the pushforwards locally free), its kernel at `[L]` is `H⁰(L)`, so `W^r_d` is the degeneracy
locus `D_{e−r−1} = D_{d+m−g−r}`, of expected codimension `(r+1)(g − d + r)`. The numerical image of its Porteous determinant
(5.3), whether or not the locus has expected codimension, is `∏_{i=0}^{r} i!/(g−d+r+i)! · θ^{(r+1)(g−d+r)}`, from Mattuck's formula
`c(π_* 𝒫(E)) = e^{−θ}` in `N^*(Pic^d)_ℚ` (the Jacobian computation here uses Grothendieck–Riemann–Roch along `X × Pic^d → Pic^d`,
SchemeAndStackFoundations §5.8, with JacobianChallenge Layer E's theta comparison) and
`c(π_* (𝒫(E) ⊗ 𝒪_E)) = 1` **in the numerical quotient**: a filtration
by restrictions of the normalized Poincaré bundle has algebraically trivial line-bundle
quotients. The assertion is not an equality in the rational Chow ring. It is
nonzero when `ρ ≥ 0` because `deg(θ^g) > 0`: Hirzebruch–Riemann–Roch on `J` (`td(T_J) = 1`,
SchemeAndStackFoundations §5.8) gives `χ(𝒪(nΘ)) = n^g θ^g / g!`, which for large `n` is the
positive Hilbert function `h⁰(𝒪(nΘ))` of `J` embedded by a multiple of the ample `Θ`
(JacobianChallenge Layer E; Serre vanishing, SchemeAndStackFoundations §2.6), so every `θ^j`,
`j ≤ g`, is nonzero. Corollary (`r = 1`):
**`gon_{k̄}(F) ≤ ⌊(g + 3) / 2⌋`**, since `ρ(g, 1, d) ≥ 0 ⟺ 2d ≥ g + 2`. Boundary check: the bound
is attained by the Klein quartic (`g = 3`, `gon = 3`) and by every non-hyperelliptic genus-four
field (`gon = 3 = ⌊7/2⌋`); it is not attained by hyperelliptic fields of genus `≥ 3`. The
statement that the bound is an equality for a *general* curve is excluded (it needs a theory of
general curves).

The statements are `exists_dim_ge_of_brillNoether` and
`gonality_le_genus_add_three_div_two`.

**Checks.**

- For a non-torsion Q on a complex elliptic curve, the Poincaré restriction has nonzero Chow class `[Q−O]`, but numerical first Chern class zero; theta has degree one in either theory.
- For `g=4,r=1,d=3`, expected codimension is four and the coefficient is `1/12`, so the determinant has positive degree `deg(θ⁴)/12`.
- For `g=0,r=0,d=0`, the zero divisor has one section; for `r=1,d=0`, the Brill–Noether number is negative and the existence claim does not apply.

*Needs:* §§1.2, 5.3; JacobianChallenge Layers C–E, Picard scheme, Poincaré bundle and ample theta; SchemeAndStackFoundations §§2.6, 5.8, Serre vanishing and GRR; MotivesAndAlgebraicCycles §§0.4–0.5, numerical quotient and degree.

### Examples

The composite degree-four hyperelliptic pencil in §5.2 and the elliptic numerical-class example in §5.4 fix the two sensitive conventions.

### Dependencies

Layers 1–3; JacobianChallenge Layers C–E; SchemeAndStackFoundations Layer 5; MotivesAndAlgebraicCycles §§0.4–0.5.

## Layer 6: quotient curves, bielliptic and cyclic trigonal curves

Stichtenoth III.4–III.5, III.7; Hartshorne IV.2; Accola, *Topics in the Theory of Riemann
Surfaces* (bielliptic curves); the LMFDB knowls `ag.quotient_curve`, `ag.bielliptic_curve`,
`ag.cyclic_trigonal`.

### 6.1 The quotient by a finite group of automorphisms

For a finite `H ≤ F ≃ₐ[k] F`: `F^H := fixedField H` is a function field over `k`
(Tau Ceti `IsFunctionField.fixedField`) with exact constants (Mathlib `AlgHom.isIntegrallyClosedIn`,
`Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean:82`, applied to the inclusion
`(fixedField H).val`),
`F / F^H` is finite Galois with group `H` (Tau Ceti `IntermediateField.finiteDimensional_fixedField`,
`isGalois_fixedField`, Mathlib `FixedPoints.toAlgAutMulEquiv`), `[F : F^H] = Nat.card H` (Tau Ceti
`IntermediateField.finrank_fixedField_eq_natCard`); `genus k F^H ≤ g` (Tau Ceti
`genus_le_genus`). Places of `F^H` are the `H`-orbits of places of `F` (Tau Ceti
`setOf_restrict_eq_eq_orbit`), with `#orbit · e · f = |H|` and `e = |Stab_H P|` at a place with
trivial residue extension (Tau Ceti `ncard_mul_ramificationIdx_mul_relativeDegree_eq_finrank`).
API: `quotient` functorial in `H ≤ H'` (`F^{H'} ⊆ F^H`), `F^{⊥} = F`, and the quotient by the
full automorphism group for `g ≥ 2` (finite by AlgebraicCurves Layer 11).

**Checks.**

- For the trivial subgroup, the fixed field is F and extension degree is one.
- For `t↦−t` on `k(t)` in characteristic zero, the fixed field is `k(t²)` and degree is two although `k(t)/k` is not finite-dimensional.
- For the S₃ action generated by `t↦1−t` and `t↦1/t`, the fixed-field extension has degree six; commutativity of the acting group is unnecessary.

*Needs:* Tau Ceti `IsFunctionField.fixedField`; Mathlib `AlgHom.isIntegrallyClosedIn`; finite-group fixed-field Galois and degree theorems; AlgebraicCurves Layer 11, automorphism finiteness.

### 6.2 The quotient genus by Riemann–Hurwitz

For `H` finite: `2g − 2 = |H| (2 g_H − 2) + deg Diff(F / F^H)` (Tau Ceti `hurwitz_genus_formula`
with `k' = k`), and when every place is tame (in particular for `(|H| : k) ≠ 0`, or `CharZero k`):
`2g − 2 = |H| (2 g_H − 2) + Σ_{P : Place k F} (e_P − 1) · deg P` as the degree of `tameDifferent`
(Tau Ceti `two_mul_genus_sub_two_eq_iff_forall_isTame`), equivalently, grouping by orbits,
`2g − 2 = |H| · (2 g_H − 2 + Σ_{Q : Place k F^H} (1 − 1/e_Q) · deg Q)` (Tau Ceti
`TauCeti.Divisor.degree_tameDifferent_eq_finrank_mul_sum`). This is the quotient genus of
`ag.quotient_curve`; the hgcwa `g0` column, the signature `(g_H; m₁, …, m_r)` over `ℂ` and the
generating vectors realizing it are the sibling `GroupActionsOnRiemannSurfaces`'s (6.7).

In characteristic zero every place is tame (Tau Ceti `isTame_of_charZero`), so the tame form
holds for every finite `H` with `|H| = [F : F^H]` (Tau Ceti `finrank_fixedField_eq_natCard`);
this is an instance of the pinned theorem, not a target.

*Needs:* §6.1; Tau Ceti `hurwitz_genus_formula`, `two_mul_genus_sub_two_eq_iff_forall_isTame`, tame-different orbit sum.

### 6.3 Involutions and their fixed points

For `H = ⟨σ⟩` of order `2` (`Nat.card H = 2`), writing `F^σ := fixedField H` and
`g_σ := genus k F^σ`, with `F / F^σ` tame (`(2 : k) ≠ 0` suffices): `e_P ∈ {1, 2}` at every place,
the *fixed-point divisor* `Fix σ := Σ_{e_P = 2} P = tameDifferent k F (hF.fixedField H)`, and
`2g − 2 = 2 (2 g_σ − 2) + deg (Fix σ)`, so **`deg (Fix σ) = 2g + 2 − 4 g_σ`**. Hence
`deg Fix σ ≡ 2g + 2 (mod 4)`, `g_σ ≤ (g + 1)/2`, `g_σ = 0 ↔ deg Fix σ = 2g + 2` (the hyperelliptic
involution; Tau Ceti `card_branchPlaces` over `k̄`), and **`g_σ = 1 ↔ deg Fix σ = 2g − 2`**.
In characteristic two the different exponent at a ramified place is `≥ 2` and the count must be
replaced by `deg Diff`; state the characteristic-two version with the Artin–Schreier different
(Tau Ceti `TauCeti.Place.differentExponent_eq_of_pow_sub_self_eq_of_ord_eq_neg`,
`Different/ArtinSchreier/Basic.lean`: exponent `(p − 1)(m + 1)` over a reduced pole of order `m`).

The involution formula is `degree_tameDifferent_of_natCard_eq_two`.

The API includes:

- For a tame involution the ramification divisor equals the tame different and defines the geometric fixed-point divisor.
- Its degree determines the quotient genus by the displayed Hurwitz formula.
- In wild characteristic the different retains the ramification exponents; its degree is not replaced by the number of support points.

**Checks.**

- For a hyperelliptic genus-two involution in characteristic zero, `deg Fix=2·2+2=6`.
- For a bielliptic genus-two involution, `deg Fix=2·2+2−4=2`.
- In characteristic two, `y²+y=x⁵` has one ramified geometric point but different degree six; replacing different degree by its support count is false.

*Needs:* §6.2; Tau Ceti tame ramification and Artin–Schreier different.

### 6.4 Bielliptic curves

`IsBielliptic k F` as pinned (an involution defined over `k` whose quotient has genus one);
geometrically bielliptic after base change to `k̄`. Prove: bielliptic over `k` implies
geometrically bielliptic; `IsBielliptic k F → gonality k F ≤ 2 · gonality k (F^σ)`, and
`≤ 4` when the elliptic quotient has a rational place (1.4(b) and 1.6); for `(2 : k) ≠ 0`,
`IsBielliptic k F ↔ ∃ H, Nat.card H = 2 ∧ deg (Fix σ) = 2g − 2` (6.3). The LMFDB knowl lists (i)
a `2 : 1` map to an elliptic curve over `k̄`, (ii) an involution over `k` whose genus-one quotient
has a rational point, (iii) an involution over `k` with exactly `2g − 2` fixed points; record,
for `(2 : k) ≠ 0`, `(ii) ⟹ (iii) ⟺ IsBielliptic k F`, and in every characteristic
`(ii) ⟹ IsBielliptic k F ⟹ (i)` (the second implication over perfect `k`). In characteristic
two the involution of (ii) never has `2g − 2` fixed points once `g ≥ 2`: every ramified place
has different exponent at least two, so a genus-one quotient (`deg Diff = 2g − 2`) leaves at
most `g − 1` fixed points. Neither converse of the chain holds in general: a genus-one quotient
without rational points, and an involution not defined over `k` (whose descent 6.5 handles when
it is unique). Consequences from
5.2: bielliptic and geometrically hyperelliptic only for `g ≤ 3`; for `g ≥ 6` the bielliptic
involution is unique; for `g ≥ 5` a bielliptic `F` has `gon_{k̄} = 4`.

The fixed-point characterization is `isBielliptic_iff_exists_degree_tameDifferent`.
The Castelnuovo consequences are `genus_le_three_of_isHyperelliptic_of_isBielliptic`,
`eq_of_isBielliptic_of_six_le_genus` and `gonality_eq_four_of_isBielliptic`.

The API includes:

- Biellipticity means an actual order-two subgroup over the ground field with genus-one quotient.
- Over a perfect field it implies geometric biellipticity, and a pointed quotient gives gonality at most four.
- Away from characteristic two it is characterized by the fixed-point degree; uniqueness in genus at least six enables descent.

**Checks.**

- The involution `x↦−x` on `y²=x⁶+1` has genus-one quotient and two fixed points, satisfying biellipticity.
- The hyperelliptic involution on the same curve has genus-zero quotient and six fixed points; it is not a bielliptic involution.
- Translation by a nonzero two-torsion point on an elliptic curve has genus-one quotient and zero fixed points, agreeing with `2g−2=0`.
- Over `𝔽₂`, let `E : v² + v = u³` and `F = E(w)` with `w² + w = v`, so `w⁴ + w = u³`, a smooth plane quartic. The only ramified place lies over `O`, where `v` has a triple pole, with different exponent four, so `2g − 2 = 0 + 4` and `g = 3`. The involution `w ↦ w + 1` has the pointed genus-one quotient `E` but one fixed point, not `2g − 2 = 4`, and no involution of `F` has four (with different exponents at least two it would have a genus-zero quotient, but a smooth plane quartic is not hyperelliptic); reading (iii) as following from (ii) without `(2 : k) ≠ 0` would get this wrong.

*Needs:* §§1.4, 1.6, 5.2, 6.3; algebraic constant extensions for the geometric clauses.

### 6.5 Descent of automorphisms along constant extensions

For `k' / k` finite Galois, `F' = F · k'` with `constantCompositum F k' F' = ⊤` and `k'` exact:
`Gal(k'/k)` acts on `F' ≃ₐ[k'] F'` (through the semilinear action on `F' ≅ F ⊗_k k'`, Tau Ceti
`constantBasis`), and restriction is a bijection from the fixed points of that action onto
`F ≃ₐ[k] F`. A geometric automorphism descends exactly when fixed by this semilinear action.
Thus uniqueness for a Galois-invariant property descends the hyperelliptic involution for
`g ≥ 2` and the bielliptic involution for `g ≥ 6`. For a geometrically cyclic trigonal
curve with `g ≥ 5`, uniqueness descends the pencil and makes its order-three subgroup
Galois-stable; it does not fix either generator. The quotient genus-zero curve descends,
and an individual generator descends only when it is semilinearly fixed. Consequently: **for `g ≥ 6` and
perfect `k`, geometrically bielliptic ⟺ bielliptic over `k`**, and for `g ≥ 2` geometrically
hyperelliptic ⟺ the hyperelliptic involution is defined over `k` (its quotient is then the conic
of 3.5). The two descent statements are `isBielliptic_iff_of_six_le_genus` and
`isHyperellipticFunctionField_iff_exists_genus_fixedField_eq_zero`, on the compositum carrier of
1.7 with `k'` an algebraic closure of `k`: the second says that `F k̄` is hyperelliptic iff some
subgroup of order two of `F ≃ₐ[k] F` has a quotient of genus zero over `k`.

**Checks.**

- For `y³=x⁷−1` over `ℚ`, genus is six and conjugation sends `y↦ζ₃y` to its inverse; the subgroup and quotient `ℚ(x)` descend, neither generator does.
- For a hyperelliptic involution, inversion fixes the unique nonidentity element, so subgroup stability fixes the automorphism.
- For a bielliptic involution in genus six, the uniqueness bound `6>5` forces semilinear invariance; genus five is outside that implication.

This is a descent consequence of SchemeAndStackFoundations §0.11
(descent of morphisms along field extensions), AlgebraicCurves Layer 8
(Stichtenoth, Proposition 3.6.1), and the uniqueness inequalities of §5.2
(Stichtenoth, Theorem 3.11.3). It assumes perfect `k` for the geometric conclusions.

*Needs:* §§3.5, 5.2, 6.4; AlgebraicCurves Layer 8, semilinear constant action; SchemeAndStackFoundations §0.11, descent of morphisms.

### 6.6 Cyclic trigonal curves and Kummer normal form

`IsCyclicTrigonal k F` as pinned; it implies `gonality k F ≤ 3`, and `= 3` for `g ≥ 2` unless
hyperelliptic over `k`. For `(3 : k) ≠ 0` and `k` containing a primitive cube root of unity,
`IsCyclicTrigonal k F ↔ ∃ x f, F = k(x, y), y³ = f(x)` with `f` not a cube (Kummer, Tau Ceti
`Place/Extension/Kummer.lean`, the algebraic-curves roadmap's Layer 10 hypotheses (a)–(d)), and then
`g = (number of geometric branch points) − 2`, a branch point being a place of `k(x)` (including
`∞`) at which `3 ∤ v_P(f)`, each counted with its degree (Riemann–Hurwitz for the Kummer cover:
`2g − 2 = 3 · (−2) + 2 · #B`). For `g ≥ 5` the trigonal pencil is unique (5.2(f)), so the
order-three subgroup is unique and normal in `Aut(F/k)`; the *trigonal automorphism* is then
well defined up to inversion.

The bound is `gonality_le_three_of_isCyclicTrigonal`.

The API includes:

- Cyclic trigonality includes a ground-field order-three automorphism subgroup and a rational fixed field.
- It gives a degree-three pencil and is invariant under ground-field isomorphism.
- Away from characteristic three, with a primitive cube root of unity, it is equivalent to the noncube Kummer form; in genus at least five the subgroup is unique, with generator determined only up to inversion.

**Checks.**

- Over a field containing `ζ₃`, `y³=x⁷−1` has eight branch points and genus `8−2=6`, with an order-three subgroup and rational quotient.
- Over `ℚ` the same geometric cyclic cover has no indicated order-three generator over the ground field, so geometric cyclicity alone does not satisfy the predicate.
- For `y³=x³`, the right side is a cube and the extension has no field degree three; the Kummer hypothesis excludes it.

*Needs:* §§1.6, 5.2, 6.2; AlgebraicCurves Layer 10, Kummer theory with roots of unity.

### 6.7 Hyperelliptic and cyclic-trigonal subgroups of one function field

For `k` algebraically closed of characteristic zero (the hgcwa setting, `k = ℂ`), one function
field `F` with `g ≥ 2` and a finite `G ≤ F ≃ₐ[k] F` with quotient genus `g_G := genus k F^G`:
`IsHyperellipticFunctionField k F` holds iff `Aut(F/k)` has an involution with genus-zero
quotient, and that involution is central (uniqueness of the index-two subfield);
`IsCyclicTrigonal k F` is 6.6's predicate, its order-three subgroup unique for `g ≥ 5` (5.2(f));
`g_G` is computed by 6.2, whose orbit form is the signature formula
`2g − 2 = |G| (2 g_G − 2 + Σ (1 − 1/mᵢ))` with `mᵢ` the stabilizer orders of the branch orbits.
These are statements about one function field. The hgcwa columns `hyperelliptic`,
`cyclic_trigonal` and `g0` are the sibling `GroupActionsOnRiemannSurfaces`'s, read on the generic
member of a family of actions. `g0` is the same on every member, but hyperellipticity is not:
the Fermat quartic `x⁴ + y⁴ = z⁴` with `z ↦ −z` and `y² = x⁸ + 3x⁴ + 1` with `x ↦ −x` both carry
a `C₂`-action of genus three with four fixed points and a genus-one quotient (signature
`(1; 2⁴)`), and only the second is hyperelliptic.

*Needs:* §§5.2, 6.1–6.6; no generating-vector or topological classification input.

### Examples

The genus-six cyclic cover over ℚ in §6.5 distinguishes a stable subgroup from a descended generator.

### Dependencies

Layers 1, 3 and 5 and pinned fixed-field and Hurwitz theory.

## Layer 7: points of low degree, Frey's criterion, isolated points

Frey 1994 (Prop. 2); Abramovich–Harris 1991 (Lemma 1); Bourdon–Ejder–Liu–Odumodu–Viray 2019
(§4, the definitions and the finiteness theorem); Viray–Vogt 2024 (survey). `k` is a number field
throughout 7.3–7.6.

### 7.1 Points of degree `d` and the Abel map

`X(k, d) := {P : Place k F ∣ P.degree = d}`, `X(k, ≤ d)`. The effective divisors of degree `d` are
the `k`-points of `X^{(d)}` (JacobianChallenge Layer C), `divisorClass` restricted to them is the
Abel map `a_d` on `k`-points (SchemeAndStackFoundations §3.7), and `W_d ⊆ Pic^d` is the
scheme-theoretic image of `a_d`; `a_d : X^{(d)} → Pic^d` is surjective **as a scheme morphism** for `d ≥ g`
(`abelMaps_highDegree`), with no assertion of surjectivity on `k`-points and
`W_d ≠ Pic^d` for `d < g` (dimension). A `k`-rational Picard-scheme point need not represent a line bundle on `X`; the Brauer
obstruction of SchemeAndStackFoundations §3.6 distinguishes these. A represented degree-`d`
line bundle with `d ≥ g` has a nonzero `k`-section by Riemann–Roch, which does give an effective
`k`-divisor. Everything in this layer that mentions `W_d`, `J` or an
abelian subvariety is stated against those carriers; everything else is stated on `F`.

The API includes:

- Degree-d effective divisors correspond to rational points of the symmetric power, and their line-bundle classes define the Abel map.
- Its scheme image is closed and has dimension at most d.
- For d at least the genus the Abel morphism is surjective as a scheme morphism; only represented line-bundle classes have the stated rational-section interpretation.

**Checks.**

- For the real pointless conic, `X(ℝ)` is empty while `Pic¹(ℝ)` is a singleton; the degree-one Abel morphism is nevertheless surjective as a scheme morphism.
- For `ℙ¹`, every represented degree-one class has a section and the map on rational points is surjective.
- For an elliptic curve, the degree-zero Abel image is a point while `Pic⁰` has dimension one; `d<g` is a genuine obstruction.

*Needs:* JacobianChallenge Layers C–F, symmetric powers and Picard schemes; SchemeAndStackFoundations §§3.6–3.7, Brauer obstruction and Abel maps.

### 7.2 `ℙ¹`-parametrized points

`IsP1Parametrized P := 2 ≤ (WeilDivisor.ofPoint P).dim`. Prove: equivalently there is an effective
`E ≠ ofPoint P` with `E ∼ ofPoint P` (any `k`); if `P.degree < gonality k F` then
`¬ IsP1Parametrized P` (a nonconstant function in `L(P)` has degree `≤ deg P`); if
`g + 1 ≤ P.degree` then `IsP1Parametrized P` (Riemann); for `P.degree = g`,
`IsP1Parametrized P ↔ 1 ≤ (W − P).dim` (Riemann–Roch); the complete linear system `|P|` of a
`ℙ¹`-parametrized *point* is base-point-free (a base point would be `P` itself), so it defines a
function `f` of degree exactly `deg P` with `P` a fibre; hence, for infinite `k`, there are
infinitely many places of degree `≤ deg P` (the fibres `f*(t)`, `t ∈ k`, are disjoint effective
divisors of degree `deg P`, each supported on places of degree `≤ deg P`). That infinitely many
of them have degree exactly `deg P` is Hilbert's irreducibility theorem, which no roadmap supplies
and this roadmap does not use: every statement below is made with "degree `≤ d`".

The statements are `not_isP1Parametrized_of_degree_lt_gonality`,
`isP1Parametrized_of_genus_add_one_le` and `infinite_setOf_degree_le_of_isP1Parametrized`.

The API includes:

- Parametrization is equivalent to a distinct effective divisor in the same class.
- A parametrized closed point is a fibre of a pencil of its exact degree.
- The degree inequalities give the stated positive and negative criteria and, over infinite k, an infinite family of bounded-degree places.

**Checks.**

- For a rational point on `ℙ¹`, `ℓ(P)=2`; it is parametrized and the associated degree-one pencil has infinitely many rational fibres over `ℚ`.
- For a rational point on a genus-two curve, `ℓ(P)=1`; it is not parametrized since `1<gonality=2`.
- On an elliptic curve a closed point of degree two has `ℓ(P)=2`, while a rational point has `ℓ(P)=1`; the threshold is `g+1=2`.

*Needs:* §§1.2–1.3, 7.1; Tau Ceti Riemann–Roch and linear equivalence.

### 7.3 AV-parametrized, isolated and sporadic points

As pinned. The classes `a_d(P) + b` with `b` a `k`-rational divisor class in `B` are `k`-rational
divisor classes of degree `d` lying in `W_d`, hence `ℓ_{k̄} ≥ 1`, hence `ℓ_k ≥ 1` (Tau Ceti
`dim_conorm`), so each is the class of an effective `k`-rational divisor of degree `d`; the
subgroup of `k`-rational divisor classes has finite index in `B(k)` (the cokernel of
`Cl⁰(F) → J(k)` is a finitely generated group killed by the index of `F`), so "infinitely many
`k`-rational classes in `B`" is "`B(k)` infinite" is "`B` has positive Mordell–Weil rank", and the
pinned definition agrees with Bourdon–Ejder–Liu–Odumodu–Viray's. Prove: *IsSporadic P → IsIsolated P*
(a `ℙ¹`-parametrized point gives infinitely many places of degree `≤ d` by 7.2; an AV-parametrized
point gives infinitely many distinct effective `k`-divisors of degree `d`, which cannot all be
supported on a finite set of places of degree `≤ d`); *IsIsolated P* depends only on `P` and `k`;
no point of degree `≥ g + 1` is isolated (7.2).

The API includes:

- AV-parametrization asks for an abelian translate in the Abel image with infinitely many rational points, respecting represented divisor classes.
- Isolation excludes both linear-system and abelian-variety parametrization and is invariant under k-isomorphism.
- Sporadicity is finiteness of all places of degree at most the given degree; it implies isolation, and degrees at least genus plus one are not isolated.

**Checks.**

- On `ℙ¹/ℚ`, rational points have `ℓ=2` and are not isolated or sporadic.
- On a positive-rank elliptic curve, a rational point has `ℓ=1` but its Abel class lies in a translate of the whole positive-rank Jacobian; it is AV-parametrized and not isolated.
- On a rank-zero elliptic curve, rational points have `ℓ=1`, the Jacobian group is finite, and these points are isolated and sporadic.

*Needs:* §§7.1–7.2; HeightsRationalPointsAndObstructions Layer 1, Mordell–Weil; SchemeAndStackFoundations §3.6, represented Picard classes.

### 7.4 Frey's criterion

For a number field `k`: **if `X(k, ≤ d)` is infinite then `gonality k F ≤ 2d`.** Choose an actual degree `1 ≤ e ≤ d` with infinitely many degree-`e` places;
a finite union of finite sets would be finite. If two distinct effective degree-`e` divisors
have the same divisor class, their complete linear system has dimension at least one,
so §1.2 gives `gonality k F ≤ e ≤ 2d`. Otherwise these places give infinitely many distinct
classes in `W_e(k)`. Translate by one represented class to work in `J`, and apply
HeightsRationalPointsAndObstructions §5.9, `rationalPointsClosure_cosets`.
The closure has a positive-dimensional translate `a+B ⊆ W_e`, with a represented
class from the set lying in it (Bourdon–Ejder–Liu–Odumodu–Viray, §4.1, pp.12–13). Fix `D₀` among them. For `b ∈ B(k̄)`, both
`[D₀] + b` and `[D₀] − b` lie in `a + B ⊆ W_e`, so there are effective divisors `D_b, D'_b` of
degree `e` over `k̄` with `D_b + D'_b ∼ 2 D₀`; as `b` varies over the infinite `B(k̄)` the `D_b`
are infinitely many distinct divisors, so `ℓ_{k̄}(2 D₀) ≥ 2`, and `ℓ_k(2 D₀) = ℓ_{k̄}(2 D₀)` (Tau
Ceti `dim_conorm`, perfect `k`), so `2 D₀` is a `k`-rational divisor of degree `2e ≤ 2d` with `ℓ ≥ 2`
(1.2). (Frey 1994, Prop. 2; the lemma is Abramovich–Harris 1991, Lemma 1.) Contrapositive: a curve
of `k`-gonality `> 2d` has finitely many points of degree `≤ d`.

The acceptance statement is `gonality_le_two_mul_of_infinite_setOf_degree_le`.

**Checks.**

- On `ℙ¹/ℚ`, infinitely many degree-one points all give the same Picard class; the repeated-class branch yields gonality one without asserting positive-dimensional closure.
- If `e=2≤d=3` and the classes are distinct, the second branch yields a divisor of degree `2e=4≤6=2d`.
- At `d=0`, there are no closed points of degree at most zero, so the infinitude premise fails.

*Needs:* §§1.2, 7.1–7.3; HeightsRationalPointsAndObstructions §5.9, closure of rational points; algebraic constant-extension invariance of Riemann–Roch dimensions.

### 7.5 Finiteness of isolated points

For a number field `k` and every `d`, the set of isolated points of degree `≤ d` is finite
(Bourdon–Ejder–Liu–Odumodu–Viray, Theorem 4.2's finiteness statement): by §5.9 the `k`-points of
`W_d` lie in finitely many translates `a_j + B_j`; a point `P` whose class lies in a translate with
`B_j(k)` infinite is AV-parametrized; the translates with `B_j(k)` finite contribute finitely many
classes; a non-`ℙ¹`-parametrized point is the unique effective divisor in its class. Since no
point of degree `≥ g + 1` is isolated (7.3), the isolated points are finite in number altogether,
which is Theorem 4.2(2) of that paper as stated there. Corollary: `X(k, d)` infinite implies that
all but finitely many points of degree `d` are parametrized.

*Needs:* §§7.1–7.3; HeightsRationalPointsAndObstructions §5.9, finite union of abelian translates.

### 7.6 The degree and rank criteria

(a) *2 · P.degree < gonality k F → IsIsolated P* (`ℙ¹`-isolated by 7.2; AV-parametrized would
give `gonality k F ≤ 2 deg P` by 7.4's lemma applied to `a_d(P) + B`). (b) If `J(k)` is finite
(rank `0`) then *IsIsolated P ↔ ¬ IsP1Parametrized P ↔ (ofPoint P).dim = 1*. (c) If `J` is simple
and `P.degree < g` then *IsIsolated P ↔ (ofPoint P).dim = 1* (the only positive-dimensional
abelian subvariety is `J`, and `a_d(P) + J = Pic^d ⊄ W_d` for `d < g`). (d) `P.degree < gonality k F`
and `J(k)` finite give *IsIsolated P*. These are the three branches of the LMFDB's heuristic
(`degree < gonality/2`, `rank = 0`, `simple ∧ degree < genus`), each now a theorem with its
hypothesis; the isolation codes of the `modcurve_points` table (`4` = isolated; `2` =
`ℙ¹`-isolated and AV-parametrized and the negative codes `−1, −2, −3, −4` = not isolated; `0`,
`1`, `3` = undetermined) are the sibling's bookkeeping. The modular-curve
theorems (isolated points of `X₁(N)`, isolated `j`-invariants, the behaviour of isolation under
the `j`-map) are the sibling's, consuming 7.2–7.6.

These are derived criteria from Bourdon–Ejder–Liu–Odumodu–Viray, Definition 4.1
and the proof of Theorem 4.2 in §4.1, pp.11–13: (a) uses §7.4
and Abramovich–Harris Lemma 1, p.231; (b) and (d) use Mordell–Weil and §7.2;
(c) uses the dimension bound `dim W_d ≤ d` from §7.1.

*Needs:* §§7.2–7.5; dimension of the Abel image in §7.1; Mordell–Weil.

### Examples

The real conic in §7.1 and the repeated-class family on ℙ¹ in §7.4 test the two descent distinctions.

### Dependencies

Layers 1 and 6; JacobianChallenge Layers C–F; SchemeAndStackFoundations §§3.6–3.7; HeightsRationalPointsAndObstructions Layer 1 and §5.9.

## Layer 8: Abramovich's bound

Abramovich 1996 (Theorem 0.1 and its proof); Li–Yau 1982; Yang–Yau 1980.

### 8.1 Analytic gonality

For a compact connected Riemann surface `X` (Tau Ceti's carrier: `[ChartedSpace ℂ X]`,
`[IsManifold 𝓘(ℂ) ω X]`, `[T2Space X]`, `[CompactSpace X]`, `[ConnectedSpace X]`),
`analyticGonality X` as pinned, written *gonAn X*; *1 ≤ gonAn X*, *gonAn X = 1 ↔ X ≅ ℙ¹(ℂ)*;
*gonAn X ≤ deg f* for every nonconstant holomorphic `f : X → ℙ¹(ℂ)`; *gonAn X ≤ g + 1* (analytic
Riemann–Roch, ModularForms 10B).

The API includes:

- Analytic gonality is attained by a nonconstant holomorphic map and is positive.
- It is invariant under biholomorphism and equals one exactly for the sphere.
- Composition bounds gonality by the degree of every map to the sphere, while Riemann–Roch gives the genus-plus-one bound.

**Checks.**

- For the Riemann sphere the identity has degree one and analytic gonality one.
- For a complex elliptic curve the degree-two map gives analytic gonality two; no degree-one map can preserve genus.
- A constant map has degree zero and is excluded; allowing it would force every analytic gonality to zero.

*Needs:* Tau Ceti `RiemannSurface.FiniteHolomorphicMap` and `RiemannSurface.degree`; ModularForms Layer 10B, analytic Riemann–Roch.

### 8.2 The analytic gonality is the gonality of the function field

For `M(X)` the field of meromorphic functions, `IsFunctionField ℂ (M(X))`,
`IsIntegrallyClosedIn ℂ (M(X))` and `[M(X) : ℂ(f)] = deg f` for every nonconstant `f` are the
Belyi-maps roadmap's §§9.2–9.4 (the bound `≤` is Tau Ceti
`TauCeti.RiemannSurface.MeromorphicFunction.natDegree_minpoly_ratFunc_le`). Hence
***gonAn X = gonality ℂ (M(X))*** (`analyticGonality_eq_gonality`, with `M(X)` Tau Ceti's field
`RiemannSurface.MeromorphicFunction X`): a transcendental element of `M(X)` is a nonconstant
holomorphic map to `ℙ¹(ℂ)`, hence a finite holomorphic map (`FiniteHolomorphicMap.ofMDifferentiable`)
whose degree is its field degree, and every finite holomorphic map to `ℙ¹(ℂ)` is such an element.
No identification of `M(X)` with the function field of an
algebraic model is used or claimed; that identification for `X = X(Γ_H)` is the modular-curve
sibling's and enters only in 8.7.

*Needs:* §8.1; BelyiMaps §§9.2–9.4; Tau Ceti `RiemannSurface.MeromorphicFunction`.

### 8.3 Hyperbolic area and the variational `λ₁`

For a Fuchsian group `Γ` of finite covolume, `Y(Γ) := Γ\ℍ` with its hyperbolic area `A(Γ)`
(Fuchsian orbifolds Layer 2: covolume and the Gauss–Bonnet area formula; for `Γ ≤ PSL₂(ℤ)` of finite index,
`A(Γ) = (π/3) · [PSL₂(ℤ) : Γ̄]`, ModularForms 10A's degree identification), and `λ₁(Y(Γ))` as pinned:
the infimum of Rayleigh quotients `∫‖∇φ‖² dA / ∫φ² dA` over smooth compactly supported `φ` on the
Riemann surface `Y(Γ)` (away from elliptic points and cusps) with `∫φ dA = 0`. The Dirichlet
integral `∫‖∇φ‖² dA` is conformally invariant on a Riemann surface (real dimension two), so it is
defined by the complex structure alone; `dA` is the hyperbolic area. This variational `λ₁`, for
every `Γ` of finite covolume, is the carrier of 8.5. *SelbergBound λ* as pinned.

For a congruence subgroup `Γ` (read through its preimage in `SL₂(ℤ)`, as the congruence spectral
gap roadmap states it), compare `λ₁` with that roadmap's positive spectral bottom `λ′₁(Γ)` (§0.4).
First, `λ′₁(Γ) ≤ λ₁(Y(Γ))`: every test function `φ` above lies in the domain of `Δ_Γ` (§0.2's
maximal domain contains the smooth compactly supported functions) with complex mean zero, Green's formula gives `Re⟨φ, Δ_Γ φ⟩ = ∫‖∇φ‖² dA`, and §0.4 bounds `λ′₁(Γ)` by
that Rayleigh quotient. Second, equality holds: the smooth functions compactly supported away from
the elliptic points and the cusps are a core for §0.2's closed energy form (a point has zero
capacity in real dimension two, so a logarithmic cutoff removes the elliptic points at vanishing
energy cost), subtracting a multiple of one fixed bump of nonzero mean keeps an approximating
sequence mean-zero, §0.4 identifies `λ′₁(Γ)` with the infimum of the closed-form Rayleigh values,
and the Rayleigh quotient of a complex vector is at least the smaller of those of its real and
imaginary parts. Hence, by §0.7, `λ₁(Y(Γ)) = inf ({1/4} ∪ S_Γ) ≤ 1/4`, and *SelbergBound λ*
holds exactly when `λ ≤ 1/4` and every eigenvalue in `(0, 1/4)` of every congruence `Δ_Γ` is at
least `λ`. By §5.3, ***SelbergBound (21/100)* holds**, and with it *SelbergBound λ* for every
`λ ≤ 21/100`, in particular for Selberg's `3/16` (for the Maass cusp forms of `(Γ₀(N), χ)` that
constant is MaassForms 5.3). *SelbergBound (975/4096)* and *SelbergBound (1/4)* remain hypotheses.

The API includes:

- The Rayleigh infimum uses nonzero mean-zero compactly supported smooth functions and positive area measure, so every denominator is positive.
- The energy is conformally invariant in real dimension two; the congruence comparison identifies the variational and operator spectral bottoms.
- A Selberg bound is monotone in its real parameter; the supplied `21/100` gap discharges the unconditional bound.

**Checks.**

- Scaling a conformal metric by a positive factor c multiplies area by c and divides the Rayleigh quotient by c; their product stays fixed.
- The projective modular group has index one and area `π/3`; an index-two subgroup has area `2π/3`.
- The congruence bound `21/100` is less than `1/4`; requiring `λ>1/4` contradicts the clipped spectral formula.

*Needs:* FuchsianOrbifolds Layer 2, area; ModularForms Layer 10A, effective projective index; CongruenceSpectralGap §§0.2, 0.4, 0.7, 5.3, operator, form core and gap.

### 8.4 The Li–Yau inequality

For a compact connected Riemann surface `X` with a smooth conformal metric of area `A`:
**`λ₁(X) · A ≤ 8π · gonAn X`**, where `λ₁(X)` is the variational bottom over smooth functions of
mean zero. For one nonconstant holomorphic `f : X → ℙ¹(ℂ)` of degree `d`, the bound
`λ₁ · A ≤ 8π · d` is RiemannianGeometry.MinimalSurfaces 10.4, proved there from Hersch's
balancing lemma (its 10.3); neither is restated here. Sub-milestones: (a) *energy of a
holomorphic map to the round sphere*: for `f : X → S² = ℙ¹(ℂ)` holomorphic of degree `d`, the
coordinate functions `x_i` of `S² ⊆ ℝ³`, and every open `U ⊆ X` with finite complement carrying a
smooth conformal metric, `Σ_i ∫_U ‖∇(x_i ∘ f)‖² dA = 8π d`. The integral is conformally invariant
(RiemannianGeometry.Surfaces 5.1–5.2), and for a conformal metric the integrand times `dA` is
twice the pullback of the round area form, of total `4π`, which `f` covers `d` times away from
its finitely many branch values; 8.5 uses (a) with the hyperbolic metric. (b) *Reading 10.4 on
`X`*: with its orientation and the metric, `X` is a closed connected oriented Riemannian surface
whose rotation through `+π/2` is the complex structure of `X`, so 10.4's holomorphic atlas is
compatible with that of `X` and 10.4 applies to `f`; an eigenfunction of 10.4's `λ₁(−Δ_X)` is a
nonzero smooth function of mean zero (the Laplacian integrates to zero) whose Rayleigh quotient
is that eigenvalue (Green's first identity), so `λ₁(X) ≤ λ₁(−Δ_X)` and `λ₁(X) · A ≤ 8π · d`.
(c) *The gonality form*: apply (b) to a map of degree `gonAn X` (§8.1). (Li–Yau 1982, Theorem 1
and the discussion of Yang–Yau's inequality; Yang–Yau 1980, §2, Proposition, p. 58, with the
energy `d · 8π/3` of each coordinate on pp. 59–60.)

**Checks.**

- The round sphere `ℙ¹(ℂ)`: area `4π`, `λ₁ = 2`, *gonAn = 1*, and `Σ_i ‖∇x_i‖² = 2` pointwise, so (a) gives `2 · 4π = 8π` and `λ₁ A = 8π`: equality in (c).
- (a) on `U = ℂ = ℙ¹(ℂ) ∖ {∞}` with the flat metric `|dz|²`, for inverse stereographic projection: the energy is still `8π`, although this metric does not extend to `ℙ¹(ℂ)` (its area is infinite); 8.5 uses (a) for the hyperbolic metric, which does not extend across the cusps either.
- A complex elliptic curve has *gonAn = 2* (§8.1). The square torus `ℂ/(2πℤ + 2πiℤ)` has `λ₁ = 1` and area `4π²`, so `λ₁ A ≈ 39.48 ≤ 16π ≈ 50.27`; with `8π ≈ 25.13` on the right the bound fails, as it must, since no map of degree one exists.

*Needs:* §8.1; RiemannianGeometry.MinimalSurfaces 10.4 (with 10.3); RiemannianGeometry.Surfaces 5.1–5.2, conformal invariance of the Dirichlet energy; Tau Ceti's `TauCeti.Manifold.integral_laplaceBeltrami_eq_zero` and `TauCeti.Manifold.integral_mul_laplaceBeltrami`.

### 8.5 The finite-area extension

For `Γ` of finite covolume and `f : X(Γ) → ℙ¹(ℂ)` nonconstant of degree `d` on the compactification:
`λ₁(Y(Γ)) · A(Γ) ≤ 8π · d`. RiemannianGeometry.MinimalSurfaces 10.3, applied to the hyperbolic
area on `Y(Γ)` (finite and positive, with no atoms, so the finite fibres of `f` are null), gives
a Möbius transformation `T_a` with `∫_{Y(Γ)} (x_i ∘ T_a ∘ f) dA = 0` for `i = 1, 2, 3`. The test
functions `x_i ∘ T_a ∘ f` are smooth on `X(Γ)`, bounded, with `Σ_i (x_i ∘ T_a ∘ f)² = 1` and, by
8.4(a) for the degree-`d` holomorphic map `T_a ∘ f`, total Dirichlet integral `8π d` on `Y(Γ)`
minus its elliptic points; truncate near the cusps and elliptic points by cut-offs whose energy
tends to zero (the cusp neighbourhoods have finite area and the Dirichlet integral is conformal,
so the standard logarithmic cut-off works), and pass to the limit in the Rayleigh quotient.
(Abramovich 1996, the proof of Theorem 0.1.)

*Needs:* §§8.3–8.4; RiemannianGeometry.MinimalSurfaces 10.3; FuchsianOrbifolds Layer 4, compactification and cusp charts.

### 8.6 Abramovich's bound

For a congruence subgroup `Γ ≤ PSL₂(ℤ)` and every `λ` with *SelbergBound λ*:
***λ · [PSL₂(ℤ) : Γ̄] ≤ 24 · gonAn (X(Γ))*** (8.5 with `A = (π/3)·index` and *d = gonAn*).
Numerical forms: unconditionally, by 8.3's *SelbergBound (21/100)* from the congruence spectral
gap roadmap §5.3, *gonAn ≥ (7/800) · index* (Luo–Rudnick–Sarnak's constant; Abramovich's published
bound) and hence *gonAn ≥ (1/128) · index* (Selberg's `3/16`); conditionally on the named
hypothesis, `≥ (325/32768) · index` from *SelbergBound (975/4096)* (Kim–Sarnak; the constant the
LMFDB's gonality bounds use) and `≥ (1/96) · index` from *SelbergBound (1/4)* (Selberg's
conjecture). The arithmetic is `λ · (π/3) · index ≤ 8π · d ⟺ λ · index ≤ 24 d`.

The unconditional form is `le_analyticGonality_compactifiedQuotient`: for `Γ ≤ SL₂(ℤ)` with
`CongruenceSubgroup.IsCongruenceSubgroup Γ`, `(7/800) · Γ.withCenter.index ≤ gonAn (X(Γ))`,
where `X(Γ)` is Tau Ceti's `Subgroup.CompactifiedQuotient` of `Γ.map sl2zToPSL2R ≤ PSL₂(ℝ)` and
`Γ.withCenter.index = [SL₂(ℤ) : ±Γ] = [PSL₂(ℤ) : Γ̄]`. The centre matters when `−I ∉ Γ`: for
`Γ(3)`, `[SL₂(ℤ) : Γ(3)] = 24` while `[PSL₂(ℤ) : Γ̄(3)] = 12`.

*Needs:* §§8.1, 8.3, 8.5; positivity of π.

### 8.7 Transfer to the `k̄`-gonality of a modular curve

For an algebraically closed `k ⊆ K` and a function field `F / k`, `gonality K F_K = gonality k F`
(1.7's Lefschetz statement with `K = ℂ`, `k = ℚ̄`). Hence, for a curve `X / ℚ` and an isomorphism
`M(X(Γ)) ≅ F_ℂ` of function fields over `ℂ` (a hypothesis here; the modular-curve sibling supplies
it for `X = X_H`, `Γ = Γ_H`): `gon_{Qbar}(F) = gonality C F_C = analytic_gonality(X(Gamma)) >= (lambda/24) * [PSL_2(Z) : Gamma_bar]`.
Combined with 1.7, `gonality ℚ F ≥ gon_{ℚ̄}(F)`; combined with 1.10 for a disconnected `X_H`, the
`K`-gonality of a component obeys the same bound with the index of `Γ_H`.

*Needs:* §§1.7, 1.10, 8.2, 8.6; the displayed comparison isomorphism as a hypothesis.

### Examples

The sphere equality, the flat-plane energy and the square torus are in §8.4; the numerical modular bounds appear in the worked examples.

### Dependencies

Layer 1; ModularForms 10A–10B; BelyiMaps §§9.2–9.4; FuchsianOrbifolds Layers 2 and 4; RiemannianGeometry.MinimalSurfaces 10.3–10.4; RiemannianGeometry.Surfaces 5.1–5.2; CongruenceSpectralGap §§0.2, 0.4, 0.7, 5.3.

## Layer 9: models as schemes

AlgebraicCurves Layer 12;
SchemeAndStackFoundations §0.3, §0.11, §2.6, §3.2–3.3; StableReduction Layer 0; ModularCurves
§0A; Hartshorne IV.3.1, II.7.

### 9.1 Closed immersions

For `hF`, `hex`, `[PerfectField k]` and `IsBasePointFree D`, choose a basis of `L(D)`
and construct its complete-linear-system morphism `φ_D : X_F → ℙ^{ℓ(D)−1}_k`, with
`φ_D^* 𝒪(1) ≅ 𝒪(D)`, by the local section evaluation construction of §2.7
(Fulton, Exercise 8.33(b)–(c), p.110). This construction does not assume that the section
ratios generate `F`; degree-two pencils are included.
Prove `IsVeryAmple D ↔ φ_D is a closed immersion` (Hartshorne IV.3.1 over `k̄`,
separation of points and tangent vectors by the two-point
conditions; descend closed immersions along `k̄ / k`,
SchemeAndStackFoundations §0.11). Hence **Noether's theorem in scheme form**: for `g ≥ 3`, the
canonical morphism `X_F → ℙ^{g−1}_k` is a closed immersion iff `F` is not geometrically
hyperelliptic, and its image is then the canonical model of 3.3, projectively normal by 3.7; and
`2g + 1 ≤ deg D` gives a closed immersion (2.5; the scheme form is SchemeAndStackFoundations
§3.2 `lineBundle_degree_bounds`, and the two agree under the AlgebraicCurves Layer 12 dictionary). The LMFDB's `embedded`
models (type `8`) are closed immersions of this kind, by a complete linear system of degree
`≥ 2g + 1` chosen by the modular-curve sibling.

**Checks.**

- For `ℙ¹`, `O(1)` gives the identity closed immersion and separates length-two subschemes.
- For an elliptic curve, `2O` gives a degree-two map and is not a closed immersion; `3O` embeds as a cubic.
- A genus-two canonical map has degree two, whereas a smooth genus-three plane quartic is its own canonical embedding.
- On a smooth plane quartic over ℂ, `D=K+P` has degree five and `ℓ(D)=ℓ(D−P)=3`. Its coordinate map after removing the fixed point is the canonical closed immersion, but `D` is not very ample; the base-point-free hypothesis excludes it.
- For `D=0` on `ℙ¹`, the complete system is base-point-free with one section and gives the constant map to `ℙ⁰`; neither very ampleness nor closed immersion holds.

*Needs:* §§2.4–2.7, 3.4, 3.7; SchemeAndStackFoundations §§0.11, 3.2, descent and line-bundle degree bounds.

### 9.2 Smoothness and normalization of plane curves

For a plane model with homogeneous equation `G`, its image from §2.7 is `C′ = V(G)`.
Prove that the normalization map `X_F → C′` is an isomorphism exactly when `C′` is regular,
equivalently when `delta x = 0` (§4.4). If `k` is perfect these are also equivalent to
`IsSmoothPlaneEquation G`. Over an imperfect field the Jacobian condition still detects
smoothness, while regularity alone need not imply it. (Hartshorne I.5.1 for the Jacobian
criterion; SchemeAndStackFoundations §0.30 for normal curves; §4.4 for the local delta sum.)

**Checks.**

- For a line, normalization is an isomorphism and delta is zero.
- For the cuspidal cubic, normalization is not an isomorphism and delta is one.
- The imperfect-field curve of §4.5 is intrinsically regular at the inseparable point but not geometrically regular; delta zero there does not imply smoothness.

*Needs:* §§2.7, 4.3–4.4; SchemeAndStackFoundations §0.30, normal curves.

### 9.3 Gonality under good reduction

For a discrete valuation ring `R` with fraction field `K` and perfect residue field `κ`, a function
field `F / K` with exact constants and a smooth proper model `𝒳 / R` of `X_F` (StableReduction
Layer 0; Tau Ceti `Curves/StableReduction/Model/*`) with integral special fibre `X_κ` of function
field `F_κ`: `gonality κ F_κ ≤ gonality K F`, and `gon_{κ̄}(F_κ) ≤ gon_{K̄}(F)`. The first
inequality is `gonality_specialFiber_le`, for a smooth proper `f : 𝒳 ⟶ Spec R` whose fibres
`TauCeti.genericFiber R K f` and `TauCeti.specialFiber R f` are integral, `F` being the function
field of the generic fibre. Proof: a function `z` of degree
`d` has pole divisor `D`, an effective Cartier divisor on `X_F`; its scheme-theoretic closure
`𝒟 ⊆ 𝒳` is flat over `R` with special fibre a zero-dimensional subscheme of the smooth curve
`X_κ`, hence a relative effective Cartier divisor (ModularCurves §0A.1, the fibre criterion),
finite locally free of degree `d` over `R` (§0A.4–0A.5, `𝒳` being proper), with special fibre
`D_κ` of degree `d`; `h⁰(𝒪(D_κ)) ≥ h⁰(𝒪(D)) ≥ 2` by
upper semicontinuity (JacobianChallenge Layer C), so `ℓ(D_κ) ≥ 2` and 1.2 applies. For the
geometric statement pass to a finite extension `K' / K` over which a `K̄`-pencil is defined, take
the integral closure of `R` in `K'` (again a discrete valuation ring after localizing, residue
field finite over `κ`), and use 1.7. With 1.8: **for a curve over `ℚ` with good reduction at `p`,
`#X(𝔽_{p^m}) ≤ gon_{ℚ̄}(X) · (p^m + 1)` for every `m`**, the lower bound behind the LMFDB's
`qbar_gonality_bounds`. (Derickx–van Hoeij 2014, §1, inequality (1), state the first inequality
for a curve over `ℚ` at a prime of good reduction; the proof above gives it for every `R` and `𝒳`
as above.)

*Needs:* §§1.2, 1.7–1.8; Tau Ceti `TauCeti.genericFiber`, `TauCeti.specialFiber`; StableReduction Layer 0; ModularCurves §0A.1, §0A.4–0A.5; JacobianChallenge Layer C, upper semicontinuity.

### 9.4 The LMFDB model dictionary

The `modcurve_models.model_type` codes, in this roadmap's terms (the codes themselves are data):

| code | LMFDB name | object here |
|---|---|---|
| `0` | canonical | `canonicalModel W b` (3.3), a `Model k F (g−1)` of degree `2g − 2`, exists iff not geometrically hyperelliptic and `g ≥ 3`; the LMFDB also files smooth plane quartics here (3.9(a)) |
| `2`, `−2` | plane | a `Model k F 2` (4.1) with its equation `G`, `smooth` the predicate `IsSmoothPlaneEquation G` (4.3), genus by 4.2–4.5 |
| `5` | Weierstrass | the hyperelliptic sibling's `y² + h(x) y = f(x)`; its plane model is 4.7 |
| `7` | geometric Weierstrass / double cover of a pointless conic | geometrically hyperelliptic of odd genus with `index k K₀ = 2` (3.5–3.6); the conic is the canonical image; `gonality k F = 4` (5.2(b)) |
| `8` | embedded | the complete model of a very ample `D` with `deg D ≥ 2g + 1` (2.5, 9.1), the divisor chosen by the sibling |
| `1` | `ℙ¹` (no model stored) | a genus-zero `F` with a rational place, `F ≅ k(t)` (1.4(a)) |
| `1`, `3`, `4` as `codomain_model_type` of a map to `X(1)` in `modcurve_modelmaps` | `j`, `j − 1728`, `(E₄ : E₆)` coordinates | coordinate expressions (2.6) of `j`, `j − 1728`, `(e₄, e₆)` |

The invariants: `q_gonality` / `q_gonality_bounds` are `gonality K F` (1.1, 1.10) with the upper
bounds of 1.3 and the lower bounds of 1.8, 9.3 and (through `gonality K F ≥ gon_{K̄}(F)`) 8.6;
`qbar_gonality` / `qbar_gonality_bounds` are `gon_{K̄}(F)` (1.7) with the upper bound of 5.4 and
the lower bounds of 1.8, 9.3 and 8.6 (5.4 bounds only the geometric gonality: a genus-three
double cover of a pointless conic has `gonality K F = 4 > 3 = ⌊(g + 3)/2⌋`, 5.2(b)); `genus` is
Tau Ceti's; `isolated` is 7.3 with the criteria 7.6; the hgcwa columns are
`GroupActionsOnRiemannSurfaces`'s, with the single-curve predicates of 6.7; `ag.bielliptic_curve`
is 6.4.

*Needs:* §§1.1–1.10, 2.1, 2.6, 3.3–3.6, 4.1–4.5, 6.4, 6.6, 7.3–7.6, 9.1–9.3.

### Examples

The elliptic `2O`/`3O` comparison and the cusp in §§9.1–9.2 distinguish finite maps from embeddings.

### Dependencies

Layers 1–4; AlgebraicCurves Layer 12; SchemeAndStackFoundations §§0.11, 0.30, 3.2; StableReduction Layer 0; ModularCurves §0A; JacobianChallenge Layer C.

## Worked examples (acceptance criteria)

The examples below distinguish the invariants and name the milestones that reproduce them.

- **The projective line and a pointless conic.** `gonality k (RatFunc k) = 1`, `index = 1` (1.3,
  1.4). The conic `x² + y² + z² = 0` over `ℝ` (Tau Ceti `Consequences/Conic.lean`): `g = 0`, no
  divisor of degree one, `index ℝ = 2`, `gonality ℝ = 2`, `gon_ℂ = 1` (1.4(a), 1.7); the degree-two
  pencil is the projection from a real point of `ℙ²` off the conic.
- **Genus one.** The elliptic curve `11.a2` (`y² + y = x³ − x² − 10x − 20`): a rational place, so
  `index = 1`, `gonality ℚ = 2 = max 2 1` (1.4(b)). Selmer's cubic `3x³ + 4y³ + 5z³ = 0`: smooth
  plane cubic, `g = 1`, no rational point and index `3` over `ℚ` (Selmer 1951; Cassels), so
  `gonality ℚ = 3` while `gon_{ℚ̄} = 2`; the degree-three function is `x/z` (1.4(b), 1.7); a plane
  model of degree `3` with `δ = 0` (4.2, 4.3).
- **Genus two.** `y² = x⁶ + 1` over `ℚ`: `g = 2` (Tau Ceti `genus_eq_of_sq_eq`), `gonality = 2`
  (1.3(d)), hyperelliptic over `ℚ`, no canonical model (3.4); the sextic plane model
  `Y² Z⁴ = X⁶ + Z⁶` has `p_a = 10`, one singular point `(0:1:0)` of multiplicity `4` with
  `δ = 8`, not ordinary (4.2, 4.5, 4.7). The involution `x ↦ −x` has quotient `y² = u³ + 1`, the
  elliptic curve `36.a4` (Cremona `36a1`, `j = 0`), so the curve is bielliptic over `ℚ` (6.4); its fixed points are
  `(0, ±1)`, two of them `= 2g − 2`, and the two places at infinity are swapped (6.3). It is both
  hyperelliptic and bielliptic, consistent with `g ≤ 3` (5.2(c)).
- **`X₀(37)`** (LMFDB `37.38.2.a.1`: index `ψ(37) = 38`, genus `2`): hyperelliptic (1.5(c)) and
  bielliptic through `w₃₇`, whose quotient `X₀⁺(37)` is the elliptic curve `37.a1` (`y² + y = x³ − x`,
  rank `1`; `J₀(37) ∼ 37.a × 37.b` with `37.b1` of rank `0`); the hyperelliptic involution is not
  `w₃₇` (the quotient by it has genus `0`, by `w₃₇` genus `1`: 6.3 distinguishes them by their
  `6` and `2` fixed points). Since `J₀(37)` has positive rank, 7.6(b) does not apply; its degree-two
  points are parametrized by the hyperelliptic pencil and by `37.a1` (7.3).
- **Genus-two modular curves** `X₀(N)` for `N ∈ {22, 23, 26, 28, 29, 31, 37, 50}` (indices
  `36, 24, 42, 48, 30, 32, 38, 90`): all of genus `2`, hence gonality `2` (1.3(d)); the LMFDB's
  `q_gonality = 2` for each. `X₀(41)`, `X₀(47)`, `X₀(59)`, `X₀(71)` (genera `3, 4, 5, 6`) are
  hyperelliptic over `ℚ` (Ogg 1974), so `gon_{ℚ̄} = 2` although `⌊(g+3)/2⌋` is `3, 3, 4, 4`: the
  Brill–Noether bound is an upper bound (5.4). Boundary: `X₀(43)`, genus `3`, is not hyperelliptic,
  so its canonical model is a smooth plane quartic (3.9(a)) and `gon_{ℚ̄} = 3`.
- **The Klein quartic** `x³y + y³z + z³x = 0` (`X(7)`, genus `3`, Tau Ceti
  `TauCeti.genus_eq_three_of_pow_three_mul_add_pow_three_add_eq_zero`): smooth (4.3), `g = 3 = (4−1)(4−2)/2`, `δ = 0`; its canonical
  model is itself (3.9(a)); not hyperelliptic, so `gon_{ℚ̄} = 3` by 3.4 and 5.4; `gonality ℚ = 3`
  by projection from the rational point `(1 : 0 : 0)`. Over `𝔽₈` it has `24` rational points, so
  1.8 gives `gon_{𝔽₈} ≥ 24/9`, that is `≥ 3`, matching. The Fermat quartic `x⁴ + y⁴ = z⁴` has the
  same gonalities over `ℚ` and `ℚ̄`, with the rational point `(1 : 0 : 1)`; it has no `𝔽₈` analogue,
  being the fourfold line `(x + y + z)⁴ = 0` in characteristic `2`.
- **The Picard curve** `y³ = x⁴ − 1`: smooth plane quartic, `g = 3`; cyclic trigonal with
  `σ : y ↦ ζ₃ y` over `ℚ(ζ₃)`, quotient `ℚ(ζ₃)(x)` (6.6); branch points the four roots of `x⁴ − 1`
  and `∞` (`v_∞(x⁴ − 1) = −4`, prime to `3`), five in all, `g = 5 − 2 = 3` ✓ by Riemann–Hurwitz
  `2g − 2 = −6 + 2 · 5`; `gonality = 3` (6.6, and `≥ 3` as a smooth quartic). Over `𝔽₇` it has `12`
  points: 1.8 gives only `gon ≥ 12/8`, a bound that is not sharp — the acceptance check that 1.8
  is an inequality.
- **A nodal quartic.** `x⁴ + y⁴ + x²z² − y²z² = 0`: irreducible, one singular point `(0 : 0 : 1)`
  with tangent cone `x² − y²` (discriminant `4 ≠ 0`), a node; `g = 3 − 1 = 2` (4.5), `δ = 1`
  (4.2). Boundary: `y²z² = x⁴ − z⁴` has the single singular point `(0 : 1 : 0)` with tangent cone
  `z²` (a double tangent line, a tacnode, not ordinary), `δ = 2`, `g = 1`: the nodal formula
  would give `2` and is wrong there, 4.4's `δ_p = 2` is right (it is the quartic model `y² = x⁴ − 1`
  of an elliptic curve).
- **Castelnuovo–Severi arithmetic** (5.2): `(n₁, g₁, n₂, g₂) = (2, 0, 2, 1)` gives `g ≤ 3`;
  `(2, 1, 2, 1)` gives `g ≤ 5`; `(3, 0, 2, 1)` gives `g ≤ 4`; `(2, 0, 3, 0)` gives `g ≤ 2`.
  A bielliptic curve of genus `≥ 5` therefore has `gon_{k̄} = 4`; a geometrically hyperelliptic
  curve of genus `≥ 3` has no `g¹₃`.
- **Brill–Noether table** (5.4): `⌊(g+3)/2⌋ = 2, 3, 3, 4, 4, 5, 5, 6` for `g = 2, …, 9`;
  `(d−1)(d−2)/2 = 0, 0, 1, 3, 6, 10, 15` for `d = 1, …, 7` (4.2); the plane quintic of genus `6` is
  Petri's second exception (3.8).
- **Hermitian curves over `𝔽_{q²}`** `y^q + y = x^{q+1}` (AlgebraicCurves Layer 10): `q³ + 1`
  rational points and genus `q(q−1)/2`; 1.8 gives `gon_{𝔽_{q²}} ≥ (q³+1)/(q²+1)`: for `q = 3`,
  `28/10`, so `gon ≥ 3`, and `= 3` since the curve is a smooth plane quartic (`g = 3`, non-
  hyperelliptic); for `q = 4`, `65/17`, so `gon ≥ 4`, with `g = 6`.
- **Abramovich's constants** (8.6): `λ/24 = 1/128, 7/800, 325/32768, 1/96` for
  `λ = 3/16, 21/100, 975/4096, 1/4`; `X(7)` has index `168` in `PSL₂(ℤ)` and *gonAn = 3*, and
  unconditionally `(7/800) · 168 = 1.47 ≤ 3` ✓, conditionally `(325/32768) · 168 ≈ 1.67 ≤ 3` ✓; `X₁(17)` (index `144` in `PSL₂(ℤ)`, genus `5`) has
  *gonAn ≥ (325/32768) · 144 = 2925/2048 ≈ 1.43*, consistent with its gonality `4` recorded in
  the LMFDB (over `ℚ̄` too: its canonical model in `ℙ⁴` is the complete intersection of the three
  quadrics through it, Hilbert polynomial `8m − 4`, so it is not trigonal (3.9(c)) and 5.4 gives
  `≤ 4`).
- **Frey's criterion** (7.4): `X₀(37)` has infinitely many quadratic points (the fibres of the
  hyperelliptic pencil over `ℙ¹(ℚ)`, and the pullbacks of the infinitely many points of `37.a1(ℚ)`),
  so `gonality ℚ ≤ 4` — true with `2`. **Isolation** (7.6): on a curve with `J(ℚ)` finite, a point
  of degree `d < gonality` is isolated. On the Klein quartic (gonality `3`) let `E` be the
  conductor-`49` curve `49.a4` (Cremona `49a1`, `y² + xy = x³ − x² − 2x − 1`, CM by `ℚ(√−7)`). The
  Jacobian is isogenous to `E³` over the cubic field `ℚ(ζ₇)⁺`, not over `ℚ`: `#X(𝔽₁₁) = 12 = 11 + 1`
  while `11 + 1 − 3 a₁₁(E) = 0` (`a₁₁(E) = 4`); over `ℚ` it is `E × B` with `B` the abelian surface
  completing the restriction of scalars of `E` from `ℚ(ζ₇)⁺`. So `J(ℚ)` has the rank of
  `E(ℚ(ζ₇)⁺)`, which is `0` (`L(E/ℚ(ζ₇)⁺, 1) ≈ 0.516 ≠ 0`, Kato's theorem for the abelian twists);
  hence every quadratic point is isolated, and there are finitely many (7.5).

## Downstream consumers

| Supplied here | What | Consumer |
| --- | --- | --- |
| Layers 1–3, 9 | `gonality`, `Model`, `canonicalModel`, `IsVeryAmple`, `IsSmoothPlaneEquation`, the `K`-gonality relation | `AdelicImagesAndModularCurves`, `QuaternionArithmetic` |
| Layers 3, 4.7 | the canonical image conic and its rationality; the plane model of a Weierstrass equation | `HyperellipticCurves` |
| 5.2(f), Layer 6 | `IsCyclicTrigonal` and trigonal uniqueness (5.2(f), 6.6), involution fixed points (6.3), the central hyperelliptic involution (6.7) | `GroupActionsOnRiemannSurfaces` |
| Layer 7 | *IsIsolated*, Frey's criterion, the degree and rank criteria | `AdelicImagesAndModularCurves` |

## Scope and ownership

### Owned here

- **Gonality** over `k`, the geometric (`k̄`-) gonality, the index, the pencil description, the
  elementary bounds (`≤ g+1` from a degree-one divisor, `≤ 2g−2`, `= 2` in genus two), the exact
  values in genus `0` and `1`, functoriality under finite maps and constant-field extensions, the
  norm (pushforward) of divisors, the finite-field point-count bound, and the relation
  `gon_k = [K:k]·gon_K` for a curve whose constant field is `K` (Layer 1).
- **Linear systems and projective models**: the model datum, its divisor and degree, its
  homogeneous ideal, Hilbert function, arithmetic genus `p_a` and deficiency `δ = p_a − g`;
  base-point-freeness and very ampleness as divisor predicates; the `2g`/`2g+1` theorems in
  function-field form; coordinate expressions of functions and maps between models (Layer 2).
- **The canonical map**: base-point-freeness of the canonical system, the canonical field and
  the canonical model, Noether's theorem (very ample iff not geometrically hyperelliptic), the
  canonical image of a geometrically hyperelliptic curve and its rationality, Max Noether's
  projective normality, Enriques–Babbage–Petri, the canonical curves of genus `3`, `4`, `5`
  (Layer 3).
- **Plane models**: the Hilbert function of a plane curve, `g = (d−1)(d−2)/2 − δ`, smoothness
  as an ideal condition, local delta invariants, multiplicities and tangent cones, ordinary
  multiple points and nodes with their delta, the formula `g = (d−1)(d−2)/2 − Σ r_p(r_p−1)/2`,
  existence of plane models and of plane models with only ordinary singularities (Layer 4).
- **Clifford's equality case, the corollaries of Castelnuovo–Severi, the Thom–Porteous formula
  and the Brill–Noether existence theorem** with the bound `gon_{k̄} ≤ ⌊(g+3)/2⌋` (Layer 5).
- **Quotient curves** by finite automorphism groups, fixed-point counts of involutions, the
  predicates *bielliptic* (over `k` and geometric), *cyclic trigonal*, descent of automorphisms
  along constant extensions (Layer 6).
- **Points of low degree**: `ℙ¹`-parametrized, AV-parametrized, isolated and sporadic points,
  Frey's criterion `gon_k ≤ 2d`, finiteness of isolated points of bounded degree, and the
  degree/rank criteria the LMFDB uses to decide isolation (Layer 7).
- **Abramovich's bound**: the analytic gonality of a compact Riemann surface and its agreement
  with the gonality of its meromorphic function field, the energy of a holomorphic map to the
  round sphere, the Li–Yau inequality in its gonality form `λ₁ · Area ≤ 8π · gon`, its
  finite-area extension, the comparison of the variational `λ₁` with the congruence spectral
  bottom, and `λ · [PSL₂(ℤ):Γ̄] ≤ 24 · gon(X(Γ))` for every `λ` with *SelbergBound λ*,
  unconditionally at `λ = 21/100` (Layer 8).
- **Models as schemes**: the morphism of the regular model to `ℙⁿ_k` attached to a model datum,
  the closed-immersion criterion, smooth plane models as schemes, the arithmetic genus of the
  image curve, and gonality under good reduction (Layer 9).

### Consumed, not redefined

- From Tau Ceti's function-field library at the pin (the realization of the
  [algebraic-curves roadmap](../AlgebraicCurves/README.md)): `IsFunctionField`, `Place`,
  `Place.degree`, `Divisor k F`, `Divisor.degree`, `Divisor.principal`, `Divisor.poles`,
  `Divisor.zeros`, `TauCeti.Divisor.degree_poles` (`deg (x)_∞ = [F : k(x)]`), `Place.orderSystem`,
  the class group `(Place.orderSystem hF).ClassGroup` with `divisorClass` and `degreeClass`,
  `riemannRochSpace`, `Divisor.dim`, `genus`, `Divisor.IsRiemannRochDivisor`,
  `exists_isRiemannRochDivisor`, `TauCeti.exists_nonneg_isRiemannRochDivisor` (an effective
  canonical divisor in genus `≥ 1`), `canonicalClass`, `weilDifferentialFiltration` with
  `finrank_weilDifferentialFiltration_zero`, the high-degree theorem
  `dim_eq_degree_add_one_sub_genus_of_two_mul_genus_sub_one_le_degree`, the genus-one ladder,
  Clifford `two_mul_dim_le_degree_add_two`, the genus-zero theorems
  `nonempty_algEquiv_ratFunc_of_genus_eq_zero_of_divisor_degree_eq_one` and the conic
  `Consequences/Conic.lean`, Weierstrass gaps, `IsHyperellipticFunctionField` with
  `exists_degree_eq_two_and_two_le_dim`, `isHyperellipticFunctionField_of_genus_eq_two`,
  `isHyperellipticFunctionField_of_genus_eq_two_of_perfectField`,
  `isHyperellipticFunctionField_iff_two_le_genus_and_exists_finrank_adjoin_eq_two`,
  `isSeparable_adjoin_of_finrank_prime`,
  `mem_adjoin_of_finrank_adjoin_le_genus`, `adjoin_eq_adjoin_of_finrank_adjoin_eq_two`,
  the hyperelliptic models and regular differentials (`Hyperelliptic/Model.lean`,
  `Hyperelliptic/RegularDifferential.lean`), smooth projective plane curves with their genus and
  canonical class (`PlaneCurve/Projective.lean`, `genus_eq_of_isHomogeneous`), the section ring
  `Divisor.sectionRing` (`RiemannRoch/SectionRing.lean`),
  `card_branchPlaces`, place extensions `Place.restrict`, `ramificationIdx`, `relativeDegree`,
  the Galois action on places with `ncard_mul_ramificationIdx_mul_relativeDegree_eq_finrank`,
  `Divisor.different`, `tameDifferent`, `Place.IsTame`, `hurwitz_genus_formula`,
  `two_mul_genus_sub_two_eq_iff_forall_isTame`, `TauCeti.Divisor.degree_tameDifferent_eq_finrank_mul_sum`,
  `IsFunctionField.fixedField`, the constant-extension
  API `constantCompositum`, `Divisor.conorm`, `TauCeti.Divisor.dim_conorm`,
  `genus_eq_genus_of_constantCompositum_eq_top`, `TauCeti.Divisor.degree_conorm_of_constantCompositum_eq_top`,
  `geometricDegree`, Kummer covers (`Place/Extension/Kummer.lean`, `Different/Radical.lean`), and
  the automorphism finiteness and rigidity files `Automorphism/*`.
- From the [algebraic-curves roadmap](../AlgebraicCurves/README.md): Layer 8's constant-field
  extensions (for algebraic `k″ / k` with `k` perfect, `k″` is the exact constant field of
  `F·k″`, linear independence over `k` persists over `k″`, and degrees, every `ℓ` and the genus
  are unchanged: Stichtenoth Prop. 3.6.1, Thm. 3.6.3), Layer 10's Kummer covers with their
  hypotheses of record, Layer 11's automorphism groups, Layer 12's dictionary.
- From the [Jacobian challenge](../JacobianChallenge/README.md): symmetric powers `X^{(d)}` and
  relative effective Cartier divisors (Layer C), `Pic^d_{X/k}` and the Jacobian `J` (Layers D–E),
  the Abel–Jacobi map (Layer F); from
  [scheme and stack foundations](../SchemeAndStackFoundations/README.md) §3.7 the Abel maps
  `a_d : X^{(d)} → Pic^d` with `abelMaps_highDegree`.
- From [heights, rational points and obstructions](../HeightsRationalPointsAndObstructions/README.md):
  `rationalPointsClosure_cosets` (§5.9: the closure of `W(K)` for `W ⊆ A` closed is a finite union
  of translates of abelian subvarieties, each with a `K`-point), and the Mordell–Weil theorem of
  its Layer 1 (which makes "rank of an abelian subvariety" meaningful).
- From [Fuchsian orbifolds](../FuchsianOrbifolds/README.md): `X(Γ)` as a compact Riemann
  surface, the finite map `X(Γ) → X(1)`, the hyperbolic area formula; from the
  [modular-forms roadmap](../ModularForms/README.md) Layer 10A the degree identification
  `deg (X(Γ) → X(1)) = [PSL₂(ℤ) : Γ̄]` and Layer 10B meromorphic functions, divisors and the
  analytic Riemann–Roch theorem on a compact Riemann surface; from the
  [Belyi-maps roadmap](../BelyiMaps/README.md) §§9.2–9.4, that the meromorphic function field
  `M(X)` of a compact connected Riemann surface is a function field over `ℂ` with exact
  constants and `[M(X) : ℂ(f)] = deg f` for nonconstant `f`. At the pin Tau Ceti realizes the
  compact Riemann surface `X(Γ)`, the field of meromorphic functions and the degree of a
  holomorphic map (*From Tau Ceti*); Layer 8 is stated on those carriers.
- From the [congruence spectral gap roadmap](../CongruenceSpectralGap/README.md), for a congruence
  subgroup `Γ ≤ SL₂(ℤ)` acting through its image in `PSL₂(ℤ)`: §0.2 the nonnegative self-adjoint
  Laplacian `Δ_Γ` on `L²(Γ\ℍ)` with its maximal domain; §0.4 the positive spectral bottom
  `λ′₁(Γ) := inf {Re⟨u, Δ_Γ u⟩ / ‖u‖² ∣ u ∈ Dom Δ_Γ, u ≠ 0, ∫ u dμ = 0}`, with `λ′₁(Γ)` at most the
  Rayleigh quotient of every such `u`; §0.7 `λ′₁(Γ) = inf ({1/4} ∪ S_Γ)` for the set `S_Γ` of
  eigenvalues of `Δ_Γ` in `(0, 1/4)`, so `λ′₁(Γ) ≤ 1/4`; §5.3 the congruence spectral gap
  `λ′₁(Γ) ≥ 21/100` (Luo–Rudnick–Sarnak). 8.3 compares them with this roadmap's `λ₁`; none is
  restated.
- From the [minimal-surfaces sub-roadmap](../RiemannianGeometry/MinimalSurfaces/README.md) of
  RiemannianGeometry: 10.3, Hersch's balancing lemma, and 10.4, the bound
  `λ₁(−Δ_Σ) · |Σ| ≤ 8π · d` for a holomorphic map of degree `d` from a closed Riemannian surface
  to the sphere; from its [surfaces sub-roadmap](../RiemannianGeometry/Surfaces/README.md),
  5.1–5.2, the conformal invariance of the surface Dirichlet energy. Layer 8 restates none of
  them.
- From [GroebnerGeometry](../GroebnerGeometry/README.md) G4: eventual Hilbert polynomials
  of finitely generated graded modules over standard polynomial rings, exact graded
  sheafification, and, for a homogeneous coordinate ring `S/I`, the comparison of `(S/I)_m`
  with `Γ(X, 𝒪_X(m))` in large degree. SchemeAndStackFoundations §2.6 supplies Serre
  vanishing and §3.3 supplies singular-curve Riemann–Roch.
- From Mathlib: everything in *What Mathlib supplies*.

### Not owned here

- **The modular-curve dictionary**: `X_H` for `H ≤ GL₂(Ẑ)` over `ℚ`, its canonical field of
  definition `K`, the identification of its function field with the modular functions of
  `Γ_H`, the `j`-map as the forgetful map to `X(1)` and its degree `[GL₂(Ẑ) : ±H]`, the
  `E₄`/`E₆` coordinates of `X(1)`, the divisor of weight-`k` forms whose complete model (2.5, 9.1)
  is the LMFDB's embedded model, CM points,
  cusps, and the modular-curve-specific isolated-point theorems (isolated `j`-invariants,
  `X₁(N)`): the sibling `AdelicImagesAndModularCurves`. This roadmap supplies to it the
  curve-level definitions (`gonality`, models, *IsIsolated*) and the theorems that take a
  function field and a divisor as input; the sibling instantiates them at `X_H` and proves the
  statements that mention `H`.
- **Shimura curves** `X(D;N)`, their quaternionic data and the construction of their models: the
  sibling `QuaternionArithmetic`; it consumes Layers 1–3 and 9 for the `shimcurve` gonality and
  model columns exactly as the modular-curve sibling does.
- **Weierstrass models of hyperelliptic curves** (`y² + h(x)y = f(x)`, minimal and reduced
  models, Igusa invariants, the "geometric Weierstrass" model `h = 0, w² = f` over a conic
  without points): the sibling `HyperellipticCurves`. Layer 3 supplies to it the canonical image
  conic of a geometrically hyperelliptic curve and its rationality criterion; Tau Ceti's
  `Hyperelliptic/Model.lean` supplies the equation `y² = f(x)` away from characteristic two.
- **Passports, generating vectors, signatures, Riemann's existence theorem, the topological
  classification of group actions** (hgcwa), and the meaning of the hgcwa columns
  `hyperelliptic`, `cyclic_trigonal` and `g0`, which are read on the generic member of a family:
  the sibling `GroupActionsOnRiemannSurfaces`. This roadmap supplies to it, for one function field
  over `ℂ`, `IsCyclicTrigonal` with the uniqueness of the trigonal pencil for `g ≥ 5` (5.2(f),
  6.6), the fixed-point degree of an involution (6.3) and the central hyperelliptic involution
  (6.7). The quotient genus and its orbit form are Tau Ceti's `hurwitz_genus_formula` and
  `TauCeti.Divisor.degree_tameDifferent_eq_finrank_mul_sum`, and `IsHyperellipticFunctionField`
  is Tau Ceti's predicate.
- **Labels beyond their intrinsic prefix, enumerative indices, orderings fixed by convention, stored
  lists and the completeness of database tables** are not targets. Nothing here depends on an
  ordering or a normal form; the intrinsic data a label is built from (genus, gonality bounds) are
  theorems here.
- **The spectral theory of the hyperbolic Laplacian and the spectral-gap theorems**: the
  Laplacian of a congruence quotient, its positive spectral bottom, the clipped spectral comparison
  and Luo–Rudnick–Sarnak's `21/100` are the
  [congruence spectral gap roadmap](../CongruenceSpectralGap/README.md)'s (§§0.2, 0.4, 0.7, 5.3);
  Selberg's `3/16` for the Maass cusp forms of `(Γ₀(N), χ)` is the sibling `MaassForms` (its 5.3);
  Kim–Sarnak's `975/4096` rests on the symmetric-fourth-power lift and belongs to the
  automorphic-forms and `GL₂`-transfer roadmaps that `MaassForms` names. Layer 8 takes a
  spectral-gap constant as the named hypothesis *SelbergBound λ*, discharges it at `21/100` from
  the congruence spectral gap roadmap, and proves everything else.
- **Zeta functions and point counts over finite fields** beyond the one inequality of 1.8:
  [function field arithmetic](../FunctionFieldArithmetic/README.md) Layer 5 (zeta functions,
  `L`-polynomials, the Weil bound) and the sibling `CurvesOverFiniteFields` (Weil polynomials, the
  Serre and Ihara bounds).
- The general theory of linear series on a *general* curve (Brill–Noether beyond existence:
  dimension theorems, Gieseker–Petri, Lazarsfeld), Green's conjecture, the canonical ring of a
  variety of higher dimension, Castelnuovo's bound on the genus of space curves, Hurwitz spaces,
  and the moduli of curves ([complex curve moduli](../ComplexCurveModuli/README.md) owns
  `M̄_{g,n}` over `ℂ`).

### Scope exclusions

Not milestones of any layer, and not to be attempted under this roadmap: the dimension and
Gieseker–Petri theorems of Brill–Noether theory and every statement about a *general* curve;
Green's conjecture and syzygies of canonical curves beyond Petri; the generic-projection existence
of a *nodal* plane model (Hartshorne IV.3.10–3.11) and resolution of plane curve singularities
beyond Fulton's ordinary-singularities theorem; the general δ-invariant theory of curve
singularities (Milnor numbers, Puiseux characteristics); Castelnuovo's genus bound for curves in
`ℙⁿ`, `n ≥ 3`; Hurwitz spaces and the moduli of covers; Weierstrass points and gap sequences
beyond what Tau Ceti has; the spectral theorem for the hyperbolic Laplacian, Selberg's trace
formula and every proof of a spectral-gap constant; Hilbert's irreducibility theorem (not used:
7.2–7.3 count points of degree `≤ d`); Chabauty methods for low-degree
points (effective Diophantine methods §§4.20–4.22, whose non-hyperelliptic hypothesis is the
geometric predicate of 3.4); the modular-curve,
Shimura-curve and hyperelliptic specializations named under *Not owned here*.

## Exact supplier contracts

### From Mathlib

Checked against the Mathlib the repository builds.

- `Mathlib/FieldTheory/RatFunc/`: `RatFunc k`, `RatFunc.finrank_eq_max_natDegree`
  (`[k(X) : k(f)] = max (natDegree num) (natDegree denom)`), Lüroth's theorem
  `RatFunc.Luroth.algEquiv` (every intermediate field of `k(X)/k` other than `k` is rational); the
  genus-zero and degree-one calculations of Layer 1 rest on these through Tau Ceti.
- `AlgHom.isIntegrallyClosedIn` (`Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean:82`):
  exactness of the constants passes to an intermediate field through its inclusion `val`, which
  is how a quotient `F^H` inherits exact constants in 6.1.
- `IntermediateField.adjoin`, `k⟮x⟯`, `Transcendental`, `Module.finrank`, `IntermediateField.fixedField`,
  `FixedPoints.toAlgAutMulEquiv` (`H ≃* (F ≃ₐ[F^H] F)`, on `FixedPoints.subfield H F`): the
  quotient-curve layer is Galois theory plus Tau Ceti's Riemann–Hurwitz. ⚠ Mathlib's
  `IsGalois.of_fixed_field` requires a finite group acting on a field, with no
  finiteness assumption on the ambient extension (`Mathlib/FieldTheory/Galois/Basic.lean:92`).
  In contrast, `IntermediateField.finrank_fixedField_eq_card` is in the finite-ambient setting
  (`Mathlib/FieldTheory/Galois/Basic.lean:220`); the forms used here are Tau
  Ceti's `IntermediateField.finiteDimensional_fixedField`, `isGalois_fixedField` and
  `finrank_fixedField_eq_natCard` (Artin's theorem for a finite subgroup, no hypothesis on `F / k`).
- `MvPolynomial`: `IsHomogeneous`, `homogeneousSubmodule`, `MvPolynomial.gradedAlgebra`,
  `homogeneousComponent`, Euler's identity, `pderiv`, `MvPolynomial.aeval`; the affine
  Nullstellensatz `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` (over an algebraically
  closed field), from which the projective form in 4.3 is a short milestone.
- `Int.subgroup_cyclic` (every subgroup of `ℤ` is cyclic), for the index.
- `AlgebraicGeometry`: `Scheme`, `Proj` of a graded algebra with its structure sheaf and
  properness (`ProjectiveSpectrum/`), `IsClosedImmersion`, `Normalization`, `OrderOfVanishing`,
  `AlgebraicCycle`, `RationalMap`; the two-chart model and the morphism to `ℙⁿ` of Layer 9 are
  stated against these. ⚠ Mathlib has no named `ℙⁿ_k`, no "morphism to `Proj` from `n+1` sections
  of a line bundle", and no intersection theory; the first two are 2.7's construction (with
  SchemeAndStackFoundations §0.3), the third is consumed from that roadmap's Layer 5.
- `Subgroup`, `Nat.card`, `orderOf`, `Subgroup.zpowers`: involutions and order-three
  automorphisms are carried as the subgroups `H ≤ F ≃ₐ[k] F` with `Nat.card H = 2`, `3` (the
  generator `σ` has `orderOf σ = 2`, `3` and `H = Subgroup.zpowers σ`).
- Analysis: `UpperHalfPlane.volume` (the hyperbolic measure), `Complex` analysis on the plane,
  `MeasureTheory` integration. The balancing argument of Layer 8, with its no-retraction input,
  is RiemannianGeometry.MinimalSurfaces 10.3.

Mathlib has no gonality, no linear systems, no canonical embedding, no Clifford theorem, no plane
curve genus formula, no Brill–Noether theory, and no Li–Yau inequality.

### From Tau Ceti

At the pin, the function-field library listed under *Consumed, not redefined* is
built and imported directly: places, divisors, Riemann–Roch, the canonical class, Clifford for an
arbitrary exact constant field, hyperelliptic function fields with the uniqueness of the index-two
subfield and the `2g + 2` branch places, over a perfect field their characterization by an
index-two rational subfield and the genus-two case
(`TauCeti/FieldTheory/FunctionField/Hyperelliptic/Basic.lean`:
`TauCeti.isHyperellipticFunctionField_iff_two_le_genus_and_exists_finrank_adjoin_eq_two`,
`TauCeti.isHyperellipticFunctionField_of_genus_eq_two_of_perfectField`), separability of a
rational subfield of prime index in positive genus over a perfect field
(`Consequences/GenusZero.lean`: `TauCeti.isSeparable_adjoin_of_finrank_prime`), the models
`y² = f(x)` and regular differentials of hyperelliptic fields (`Hyperelliptic/Model.lean`:
`TauCeti.IsHyperellipticFunctionField.exists_squarefree_sq_eq_aeval`;
`Hyperelliptic/RegularDifferential.lean`: `TauCeti.adjoin_setOf_repartitionDualMul_eq_adjoin`),
plane-curve function fields (`PlaneCurve/Basic.lean`: `TauCeti.isFunctionField_of_aeval_eq_zero`;
`PlaneCurve/ConstantField.lean`: `TauCeti.ker_aeval_eq_span_singleton_of_irreducible`), the
genus and canonical class of a smooth projective plane curve over every field
(`PlaneCurve/Projective.lean`: `TauCeti.genus_eq_of_isHomogeneous`,
`TauCeti.divisorClass_sub_three_zsmul_sup_poles_eq_canonicalClass_of_isHomogeneous`,
`TauCeti.riemannRochSpace_sub_three_zsmul_sup_poles_eq_span_of_isHomogeneous`), the section ring
of a divisor (`RiemannRoch/SectionRing.lean`: `TauCeti.Divisor.sectionRing`,
`TauCeti.Divisor.sectionRingGrade`), Weierstrass gaps, constant-field extensions with
`dim_conorm` and genus invariance, extensions of function fields with `e`, `f`, the Galois action
on places, the different, tameness, the Hurwitz genus formula in cross-multiplied and tame forms,
Castelnuovo's inequality of AlgebraicCurves Layer 8
(`TauCeti/FieldTheory/FunctionField/Consequences/Castelnuovo.lean`:
`TauCeti.genus_le_finrank_mul_genus_add_finrank_mul_genus_add_of_perfectField`, for `F = F₁ F₂`
finite over both subfields with exact constants and `k` perfect, no separability of either
subextension assumed), Artin's theorem for the fixed field of a finite subgroup of `F ≃ₐ[k] F` with no hypothesis on
`F / k` (`TauCeti/FieldTheory/Galois/FixedField.lean`: `IntermediateField.finiteDimensional_fixedField`,
`isGalois_fixedField`, `finrank_fixedField_eq_natCard`),
Kummer and Artin–Schreier covers, fixed fields of finite automorphism groups, rigidity
(`eq_one_of_two_mul_genus_add_three_le_card`), the Hurwitz `84(g−1)` bound, and the scheme-side
Weil divisors, line bundles, Riemann–Roch and Serre duality for the regular model
(`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/*`, `LineBundle/*`). Beyond these pinned modules the supplier contracts are
AlgebraicCurves Layer 8 (algebraic constant extensions), Layer 10
(Kummer covers with their hypotheses of record), Layer 11
(automorphism finiteness), and Layer 12 (regular projective models and the genus dictionary).
Only their named roadmap contracts are used for results absent from the pin.

For Layer 8, Tau Ceti supplies the analytic carriers:

- `TauCeti/Analysis/Complex/RiemannSurface/Degree.lean`: `TauCeti.RiemannSurface.FiniteHolomorphicMap X Y`
  (holomorphic, two distinct values, finite fibres; `FiniteHolomorphicMap.ofMDifferentiable` for
  a nonconstant holomorphic map between compact connected Riemann surfaces) and
  `TauCeti.RiemannSurface.degree`, the fibre sum of local multiplicities, constant over a
  connected target.
- `TauCeti/Analysis/Complex/RiemannSurface/FunctionField.lean`:
  `TauCeti.RiemannSurface.MeromorphicFunction X`, the holomorphic maps to `OnePoint ℂ` other than
  the constant `∞`, a field and a `ℂ`-algebra when `X` is a connected Riemann surface.
- `TauCeti/Analysis/Complex/Fuchsian/Compactification/`: `Subgroup.CompactifiedQuotient Γ` for
  `Γ ≤ PSL(2, ℝ)`, a Riemann surface for discrete `Γ` (`Manifold.lean`, `instIsManifold`) and
  compact for a cofinite `Γ` (`Subgroup.IsCofinite.compactSpace_compactifiedQuotient`); with
  `sl2zToPSL2R : SL(2, ℤ) →* PSL(2, ℝ)` (`TauCeti/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup/Basic.lean`),
  the discreteness of `Γ.map sl2zToPSL2R` (`TauCeti/Topology/Algebra/Matrix/ProjectiveSpecialLinearGroup.lean`)
  and `Subgroup.withCenter` (`TauCeti/GroupTheory/Index/Basic.lean`), so that
  `[PSL₂(ℤ) : Γ̄] = Γ.withCenter.index` (`Subgroup.relIndex_map_sl2zToPSL2R`).
- For §8.4(b), `TauCeti/Geometry/Manifold/Riemannian/DivergenceTheorem/Basic.lean`:
  `TauCeti.Manifold.integral_laplaceBeltrami_eq_zero` (`∫ Δf dV = 0` for a compactly supported
  `C²` function on a manifold without boundary) and `TauCeti.Manifold.integral_mul_laplaceBeltrami`
  (Green's first identity `∫ f Δg dV = −∫ ⟨∇f, ∇g⟩ dV` for `f` compactly supported `C¹` and `g`
  `C²`).

For §9.3, `TauCeti/AlgebraicGeometry/Fibers.lean` supplies `TauCeti.genericFiber R K f` and
`TauCeti.specialFiber R f`, the base changes of `f : 𝒳 ⟶ Spec R` to `K` and to the residue field,
and `TauCeti/AlgebraicGeometry/Scheme/BaseAlgebra.lean` supplies
`Scheme.functionFieldBaseAlgebra`, the `k`-algebra structure on the function field of an integral
scheme over `Spec k`.

The AlgebraicCurves Layer 12 dictionary supplies the regular projective model `X_F`,
its function-field identification, closed points as places with their residue fields,
Weil divisors and Riemann–Roch spaces, and equality of cohomological and function-field genus.
For perfect exact constants it is smooth and geometrically integral.

### From named roadmaps

- the [algebraic-curves roadmap](../AlgebraicCurves/README.md), Layers 3–5 (divisors,
  Riemann–Roch, Clifford, Weierstrass gaps), 6–8 (extensions, Riemann–Hurwitz, algebraic
  constant-field extensions over a perfect field, Castelnuovo's inequality), 10 (Kummer
  covers), 11 (automorphisms) and 12 (the curves ↔ function-fields dictionary);
- the [Jacobian challenge](../JacobianChallenge/README.md), Layers B–F (coherent cohomology of
  curves, symmetric powers and relative effective divisors, `Pic^d`, the Jacobian, Abel–Jacobi);
- [scheme, stack, cohomology and intersection foundations](../SchemeAndStackFoundations/README.md),
  §0.3 (Proj), §0.11 (descent along field extensions), §2.6 (quasi-coherent cohomology), §3.2
  (scheme Riemann–Hurwitz, degree bounds), §3.3 (Riemann–Roch on singular curves), §3.7 (Abel
  maps from symmetric powers), §5.3–5.6 (Chern classes and intersection products);
- [stable reduction](../StableReduction/README.md), Layer 0 (models of curves over a discrete
  valuation ring);
- the [modular-curves roadmap](../ModularCurves/README.md), §0A (relative effective Cartier
  divisors over a general base: the fibre criterion, finiteness under properness, the degree);
- the [modular-forms roadmap](../ModularForms/README.md), Layer 10A–10B (the compact Riemann
  surface `X(Γ)`, its meromorphic functions and analytic Riemann–Roch),
  [Fuchsian orbifolds](../FuchsianOrbifolds/README.md), Layers 2 and 4 (the hyperbolic area and
  covolume of `Γ\ℍ`, the compactified quotient `X(Γ)`), and the
  [Belyi-maps roadmap](../BelyiMaps/README.md), §§9.2–9.4 (the meromorphic function field of a
  compact connected Riemann surface, its exact constants and the degree theorem);
- the [congruence spectral gap roadmap](../CongruenceSpectralGap/README.md), §§0.2, 0.4 and 0.7
  (the Laplacian of a congruence quotient, its positive spectral bottom `λ′₁` and the clipped
  comparison) and §5.3 (`λ′₁ ≥ 21/100`);
- the [minimal-surfaces sub-roadmap](../RiemannianGeometry/MinimalSurfaces/README.md) of
  RiemannianGeometry, 10.3–10.4 (Hersch's balancing lemma and the degree bound), and its
  [surfaces sub-roadmap](../RiemannianGeometry/Surfaces/README.md), 5.1–5.2 (conformal
  invariance of the Dirichlet energy), for §§8.4–8.5;
- [heights, rational points and obstructions](../HeightsRationalPointsAndObstructions/README.md),
  §5.9 (rational points on subvarieties of abelian varieties), Layer 1 (Mordell–Weil).

- MotivesAndAlgebraicCycles §§0.4–0.5 supplies algebraic and numerical equivalence,
  the quotient of rational Chow groups, products and degree for §5.4.
- GroebnerGeometry G4 supplies eventual Hilbert polynomials for finitely generated graded
  modules over a standard polynomial ring over a field, exact graded sheafification, and, for
  the coordinate ring `S/I`, agreement of `(S/I)_m` with `Γ(X, 𝒪_X(m))` in large degree. The
  normalization `R̃` of §§2.3 and 2.7 and the quotient `R̃/R` are handled by `R̃_m = L(mD)`
  (§2.3), exactness of sheafification and Serre vanishing.
- SchemeAndStackFoundations §0.20 supplies finite normalization over a field; §2.6 supplies
  Serre vanishing and §3.3 supplies singular-curve Riemann–Roch. Together with
  GroebnerGeometry G4 these identify the Hilbert polynomial with the Euler characteristic
  in §2.7.

### From TauCetiRoadmap.RiemannianGeometry.MinimalSurfaces

10.3: for a finite positive measure `μ` on `Σ` and a measurable `Φ : Σ → S²` whose fibres are
`μ`-null, some `T_a` (that item's orientation-preserving conformal automorphism of `S²`, a Möbius
transformation of `ℙ¹(ℂ)`) satisfies `∫ (T_a ∘ Φ) dμ = 0 ∈ ℝ³`. 10.4: for a closed connected
oriented Riemannian surface `(Σ, g)` with the complex structure of rotation through `+π/2`, and a
nonconstant holomorphic `Φ : Σ → S²` of degree `d`, `λ₁(−Δ_Σ) · |Σ| ≤ 8π · d`, with `λ₁(−Δ_Σ)`
the first positive eigenvalue. §8.4 reads 10.4 on a compact Riemann surface; §8.5 applies 10.3
to the hyperbolic area of `Y(Γ)`.

## References

- H. Stichtenoth, *Algebraic Function Fields and Codes*, 2nd ed., GTM 254, Springer, 2009 —
  Thm. 1.5.17 (high degree), Thm. 1.6.13 (Clifford), Cor. 3.1.12 (places above a place),
  Thm. 3.11.3 (Castelnuovo's inequality), Lemma 6.2.2 (hyperelliptic ⟺ a degree-two pencil;
  genus two), Prop. 6.2.4 (uniqueness of the index-two subfield), Prop. 3.7.3 (Kummer covers).

- W. Fulton, *Algebraic Curves: An Introduction to Algebraic Geometry*, 2008 ed. — Ch. 7 §7.4
  Theorem 2 (ordinary singularities by quadratic transformations), Ch. 8 §8.3 Proposition 5 and
  Corollary 1 (the genus of a plane curve with ordinary multiple points), Exercise 8.33, p.110
  (linear series).

- R. Hartshorne, *Algebraic Geometry*, GTM 52 — IV.3.1 (very ampleness by two-point conditions),
  IV.5.2 (the canonical embedding of a non-hyperelliptic curve), IV.5.4 (Clifford with equality),
  IV Examples 5.5.1–5.5.3 (canonical curves of genus `3, 4, 5`), IV.3.10–3.11 (nodal projections,
  excluded).
- The Stacks project, chapter *Algebraic Curves* — Tags 0E3C (global generation in degree
  `≥ 2g`), 0E3D (surjectivity onto the sections over a finite subscheme `Z` in degree
  `≥ 2g − 1 + deg Z`), for an integral proper curve with `H⁰ = k`; 0H2V (very ampleness in degree
  `≥ 2g + 1` on a geometrically integral one), 2.5.
- E. Arbarello, M. Cornalba, P. Griffiths, J. Harris, *Geometry of Algebraic Curves I*,
  Grundlehren 267, Springer, 1985 — Ch. III §2 (Max Noether's theorem, the base-point-free pencil
  trick), §3 (Petri's analysis of the canonical ideal, Enriques–Babbage), Ch. V Theorem 1.1
  (existence theorem).
- B. Saint-Donat, *On Petri's analysis of the linear system of quadrics through a canonical
  curve*, Math. Ann. 206 (1973), 157–175 — the source of record for 3.7–3.8.
- S. Kleiman, D. Laksov, *On the existence of special divisors*, Amer. J. Math. 94 (1972),
  431–436; G. Kempf, *Schubert methods with an application to algebraic curves*, 1971 — 5.4.
- W. Fulton, *Intersection Theory*, 2nd ed., Springer, 1998 — Theorem 14.4 and Example 14.4.1
  (Thom–Porteous), 5.3.
- B. Poonen, *Gonality of modular curves in characteristic p*, Math. Res. Lett. 14 (2007),
  691–701 — Appendix A, Proposition A.1 (the elementary properties of gonality: 1.3, 1.6, 1.7).
- G. Frey, *Curves with infinitely many points of fixed degree*, Israel J. Math. 85 (1994),
  79–83 — Proposition 2 (7.4). D. Abramovich, J. Harris, *Abelian varieties and curves in
  `W_d(C)`*, Compositio Math. 78 (1991), 227–238 — Lemma 1 (7.4).
- A. Bourdon, Ö. Ejder, Y. Liu, F. Odumodu, B. Viray, *On the level of modular curves that give
  rise to isolated `j`-invariants*, Adv. Math. 357 (2019) — Definition 4.1 (`ℙ¹`- and AV-isolated,
  isolated, sporadic points), Theorem 4.2 (infinitely many degree-`d` points iff a non-isolated
  one; finitely many isolated points). B. Viray, I. Vogt, *Isolated and parameterized points on curves*,
  2024 (survey) — the dictionary of 7.2–7.6.
- D. Abramovich, *A linear lower bound on the gonality of modular curves*, IMRN 1996, no. 20,
  1005–1011 — Theorem 0.1 and its proof (8.5–8.6). P. Li, S.-T. Yau, *A new conformal invariant
  and its applications to the Willmore conjecture and the first eigenvalue of compact surfaces*,
  Invent. Math. 69 (1982), 269–291 — Theorem 1 and the Yang–Yau discussion (8.4). P. Yang,
  S.-T. Yau, *Eigenvalues of the Laplacian of compact Riemann surfaces and minimal submanifolds*,
  Ann. Sc. Norm. Sup. Pisa 7 (1980), 55–63 — §2, Proposition, p. 58 (`λ₁ A ≤ 8π d` for a
  nonconstant holomorphic map of degree `d` to the sphere), pp. 59–60 (8.4).
- M. Derickx, M. van Hoeij, *Gonality of the modular curve `X₁(N)`*, J. Algebra 417 (2014),
  52–71 — arXiv:1307.5719v3, §1, inequality (1), p. 1 (the specialization inequality over `ℚ`,
  9.3); gonality bounds by point counts and the LMFDB's `X₁(N)` values. A. Ogg, *Hyperelliptic
  modular curves*, Bull. SMF 102 (1974), 449–462 — the `19` hyperelliptic `X₀(N)`.
- J.-P. Serre, *Algebraic Groups and Class Fields*, GTM 117 — Ch. IV §11 (the conductor and
  `dim Õ/𝔠 = 2δ` for plane curve singularities), 4.4.
- E. Selmer, *The Diophantine equation `ax³ + by³ + cz³ = 0`*, Acta Math. 85 (1951), 203–362 —
  the index-three cubic of the worked examples. K. Kato, *p-adic Hodge theory and values of zeta
  functions of modular forms*, Astérisque 295 (2004) — finiteness of the `χ`-part of `E(K)` when
  `L(E, χ, 1) ≠ 0`, for the Klein-quartic rank check.
- J. Voight, D. Zureick-Brown, *The canonical ring of a stacky curve*, Mem. Amer. Math. Soc. 277
  (2022), no. 1362 — arXiv:1501.04657v4, §2.3 equation (2.3.2), p.14, and §2.7, pp.20–23 (3.7).
  A. Mattuck, *Symmetric products and Jacobians*, Amer. J. Math. 83 (1961), 189–206 — the Chern
  classes, interpreted in the rational numerical quotient in §5.4.
- The LMFDB knowls `ag.gonality`, `ag.gonality_geom`, `ag.canonical_model`, `ag.plane_model`,
  `ag.hyperelliptic_curve`, `ag.bielliptic_curve`, `ag.cyclic_trigonal`, `ag.quotient_curve`,
  `ag.isolated_point`, `modcurve.gonality`, `modcurve.embedded_model`, `modcurve.plane_model`,
  `columns.modcurve_models.model_type` — the definitions this roadmap formalizes, with the
  conventions recorded in *Conventions*.
