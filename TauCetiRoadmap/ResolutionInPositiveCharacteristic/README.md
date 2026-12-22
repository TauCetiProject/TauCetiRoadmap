# Roadmap: resolution in positive characteristic

**Summary.** This roadmap serves two end goals that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields states given named inputs: line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of dimension at most two over finite fields, and Ш is finite, with the rank and leading-coefficient formula, for abelian varieties over global function fields. In the machine-written Lean proofs of these goals, (R)_k below is an input of the second, and its weaker form (R₀)_k is used behind both. Log resolution by one blow-up, (R)_k, is a statement about a perfect field k. Let X be an integral scheme, separated and of finite type over k, a a nonzero ideal sheaf whose support V(a) contains every point where X is not regular, and B a finite set of ideal sheaves supported in V(a). Then some ideal sheaf I with V(I) = V(a) has a blow-up Y → X, with Y integral and smooth over k, that is an isomorphism off V(a); the preimage of V(a) is a strict normal crossings divisor along which a and every member of B are monomial; and every positive power of I is integrally closed. No hypothesis bounds the dimension. Tau Ceti's roadmaps state resolution of surfaces and threefolds in positive characteristic and otherwise take resolution only as a hypothesis; this roadmap never asserts (R)_k. It proves that (R)_k follows from one named input, GAR_k: a finitely generated k-algebra with fraction field K, graded by ℕ^J for a finite set J and smooth off a nonzero homogeneous ideal a, has a nonzero homogeneous ideal with the support of a whose blow-up has formally smooth local rings, on which a becomes monomial.

The headline theorems, over every perfect field k:

- *The reduction.* GAR_k implies (R)_k, with no induction on the dimension and no resolution invariant: one graded algebra, built from colons and multi-Rees algebras of the affine charts inside the function field, carries all charts at once.
- *Resolution by projective modifications.* (R)_k implies (R₀)_k: every integral X projective over k with a nonempty open U smooth over k has an integral Y smooth over k and a dominant Y → X that is an isomorphism over U and H-projective, a closed immersion into some ℙⁿ_X followed by the projection.
- *Compactification.* Given (R)_k, every integral X smooth and H-quasi-projective over k is a dense open of an integral Y smooth and projective over k with Y ∖ X a strict normal crossings support, and both clauses of Jannsen's hypothesis (RS)_k hold; given (R₀)_k, the same holds without the condition on Y ∖ X.

How it sits in Tau Ceti. SchemeAndStackFoundations supplies strict normal crossings divisors and the monomial form of the boundary; LocalUniformization, centres of local subrings and the points of a blow-up inside a field; IntegralClosureOfIdealsAndReductionsPartII, integral closure, colons, multi-Rees algebras and stable large powers; StableReduction, relative Proj and H-projective morphisms. ResolutionOfSingularitiesCharacteristicZero is the counterpart in characteristic zero, where an invariant chooses the blow-ups.

The layers below. Layer 1 descends monomial ideals along retractions; Layer 2 states (R)_k with Tau Ceti's blow-ups; Layers 3 and 4 give the language of GAR_k inside a field and state it; Layer 5 resolves markings on a birational atlas given GAR_k; Layer 6 reads integral schemes, ideal sheaves and blow-ups inside the function field; Layers 7, 8 and 9 prove GAR_k ⇒ (R)_k, then (R)_k ⇒ (R₀)_k with the relative very ampleness of H-projective embeddings, then the consequences, among them smooth models over a projective base and over a curve, models of fields and lifts of valuation-ring points.

## Conventions

- **Fields and universes.** k is a field; it is perfect wherever a statement says so (Mathlib `PerfectField`). K is a field over k. k, K, every index set J and every scheme X of a statement lie in one universe, which is arbitrary. A statement made "given GAR_k" or "given (R)_k" is an implication, and the named statement is never asserted.
- **Schemes and ideal sheaves.** Schemes are Mathlib's `AlgebraicGeometry.Scheme`. An ideal sheaf is Mathlib's `AlgebraicGeometry.Scheme.IdealSheafData`, with support V(I) (`AlgebraicGeometry.Scheme.IdealSheafData.support`), products and powers, and inverse image f⁻¹I along f : Y → X (`AlgebraicGeometry.Scheme.IdealSheafData.comap`, the ideal sheaf I·O_Y). The vanishing ideal I(Z) of a closed set Z is that of the reduced structure (`AlgebraicGeometry.Scheme.IdealSheafData.vanishingIdeal`). The stalk I_x ⊆ O_X,x is Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal`. For ideal sheaves J and I, "J_y divides I_y" means I_y = J_y·𝔠 for an ideal 𝔠 of O_Y,y. A scheme is regular when it is locally Noetherian and all its local rings are regular (Mathlib `IsRegularLocalRing`; Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular`).
- **Blow-ups.** The blow-up of X along an ideal sheaf I is Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup` with its morphism `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase`. A blow-up in Rees-chart form (2.2) is the source's notion, and 2.2 identifies the two.
- **Subspaces of a function field.** In Layers 3–5, algebras are k-subalgebras of K and subspaces are k-subspaces of K (Mathlib `Subalgebra k K` and `Submodule k K`). The product M·N of subspaces is the span of the products, M⁰ = k, and A·M is the A-span of M. A local algebra is an algebra that is a local ring. Formal smoothness is Mathlib's `Algebra.FormallySmooth`. For subspaces M and N, (M : N) = {x ∈ K : x·N ⊆ M} is the quotient M / N of Mathlib's division of submodules (`Submodule.mem_div_iff_forall_mul_mem`).
- **Integral closure.** The integral closure of an ideal, and integrally closed ideals, are those of IntegralClosureOfIdealsAndReductions §1.1.
- **Projectivity.** For a scheme S and n ≥ 0, ℙⁿ_S is the fibre product of S with ℙⁿ_ℤ = Proj ℤ[x₀, …, xₙ] over Spec ℤ, with ℤ lifted to the universe of S. "X is projective over k" means Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver` for the ring k. A morphism is H-projective or H-quasi-projective in the sense of the Stacks Project, as in *H-projective morphisms* (below). For an H-projective f : X → S, the pullback of O(1) along a closed immersion X → ℙⁿ_S over S is very ample relative to f in the sense of AlgebraicModuliForArithmeticGeometry §1.4 (8.2). Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective` is the Stacks Project's projectivity of a morphism; it is weaker.
- **General inputs in supplier sections.** Eight general statements this roadmap needs are sections at the ends of layers of its suppliers, summarised under Exact supplier contracts (below). The *Needs:* lines cite each by its section, and the routes cite them by these titles:
  - *monomial ideals along SNC*, SchemeAndStackFoundations §4.26 (end of Layer 4): monomial ideals of regular local rings, the condition SNC(D, M), its stalk criterion and its form with strict normal crossings data;
  - *flat monomorphisms*, SchemeAndStackFoundations §0.32 (end of Layer 0): their maps of local rings are isomorphisms;
  - *centres*, LocalUniformization §0.5 (end of Layer 0): centres of local subrings of the function field on an integral scheme;
  - *blow-up points*, LocalUniformization §2.6 (end of Layer 2): the points of the blow-up of a submodule of a field, and its charts;
  - *fractional colons*, IntegralClosureOfIdealsAndReductionsPartII §10.4 (end of Layer 10);
  - *multi-Rees algebras* and *stable powers*, IntegralClosureOfIdealsAndReductionsPartII §§6.8 and 6.9 (end of Layer 6);
  - *H-projective morphisms*, StableReduction §2.9 (end of Layer 2).
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Module paths are under lean/OAI, with these short names:
  - AG = AlgebraicGeometry; RES = AG/Resolution; FFR = AG/FunctionFieldBSD/Resolution; BL = AG/Blowup;
  - CF = RingTheory/CommonField; LA = RingTheory/LocalAlgebra; IC = RingTheory/IdealClosure.lean;
  - GEO = NumberTheory/Transcendence/Geo.

  The library is machine-written and unrefereed; it is read here as text, and no build of it is relied on. Its statements are stated in prime characteristic, in one universe or in universe 0. Its strongly projective morphisms are the H-projective morphisms, in the form of clause (e) of *H-projective morphisms*. Its strongly quasi-projective morphisms, those f : X → S with f quasi-compact and (f, g) : X → S × Proj ℤ[x_i : i ∈ I] an immersion for some finite set I and some g, are the H-quasi-projective morphisms: S × Proj ℤ[x_i : i ∈ I] is ℙ^(#I−1)_S for I nonempty and empty for I empty, and its projection to S is separated and quasi-compact, so (f, g) is quasi-compact exactly when f is. Its Available class bundles the statements (R₀)_k over all perfect fields k of positive characteristic, in universe 0. Every route below is written here in full.
- **Formal statements.** The companion Lean file states, in the namespace `TauCetiRoadmap.ResolutionInPositiveCharacteristic`:
  - the propositions (R)_k, GAR_k, (R₀)_k and (RS)_k, with the definitions they need;
  - the implications GAR_k ⇒ (R)_k (7.2) and (R)_k ⇒ (R₀)_k (8.1), the consequences 9.1, 9.2(a), 9.2(c), 9.3 and 9.4(c) of (R₀)_k, and the consequences 9.4(a) and 9.4(b) of (R)_k;
  - the comparison 2.2(a).

  Their carriers are Mathlib's ideal sheaves, Tau Ceti's blow-ups and strict normal crossings data, `Subalgebra k K` with subsets of K read through their spans, and `Algebra.FormallySmooth`. Four supplier notions are restated there under their names in this roadmap: the integral closure of an ideal (IntegralClosureOfIdealsAndReductions §1.1), monomial ideals and the condition SNC in the form (d) of *monomial ideals along SNC*, the blow-up points of LocalUniformization §2.6, and H-projective morphisms.

## Layer 1: Monomial ideals under retractions

The local form of the boundary is that of *monomial ideals along SNC*: an ideal of a regular local ring is monomial when it is generated by a product of positive powers of part of a regular system of parameters, the unit ideal included (Lean: `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsMonomialIdeal`). This layer proves the one property of monomial ideals that the descent of Layer 5 needs and that the supplier section does not state: monomiality descends along a local retraction.

### 1.1 Descent of monomial ideals along retractions

Prove: let R be a regular local ring and R′ a local ring, and let ε : R′ → R and φ : R → R′ be local ring homomorphisms with φ∘ε the identity of R′ (so φ is onto and R′, a quotient of R, is Noetherian). If 𝔞 is an ideal of R′ and 𝔞·R is monomial (*monomial ideals along SNC*, (a)), then 𝔞 is monomial (OAI26lib, LA/MonomialIdeal.lean: IsMonomial, IsMonomial.of_retract; LA/Parameters.lean: PartialParameters).

*Needs:* SchemeAndStackFoundations §4.26 (monomial ideals along SNC); Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`; Mathlib `Ideal.toCotangent`.

Route:

1. Write 𝔞·R = (x₁^e₁ ⋯ xₙ^eₙ), with x₁, …, xₙ part of a regular system of parameters of R and every eᵢ ≥ 1. Then 𝔞 = φ(𝔞·R)·R′ = (∏φ(xᵢ)^eᵢ). Put ψ = ε∘φ. Then ψ(𝔞·R) generates 𝔞·R, so ∏ψ(xᵢ)^eᵢ is a unit times ∏xᵢ^eᵢ. Each ψ(xᵢ) lies in m because ψ is local. The xᵢ are pairwise non-associate prime elements (*monomial ideals along SNC*, (a)) and R is factorial (Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`), so ψ(xᵢ) = uᵢ·∏ⱼ xⱼ^aᵢⱼ with uᵢ a unit and ∑ⱼ aᵢⱼ ≥ 1.
2. Comparing exponents gives ∑ᵢ eᵢaᵢⱼ = eⱼ for every j. Summing over j gives ∑ᵢ eᵢ(∑ⱼ aᵢⱼ) = ∑ⱼ eⱼ. Since every ∑ⱼ aᵢⱼ ≥ 1, each ∑ⱼ aᵢⱼ = 1, so ψ(xᵢ) is an associate of x_σ(i). Every eⱼ ≥ 1 forces σ to be onto, hence a bijection.
3. If ∑ cᵢφ(xᵢ) ∈ m′², with cᵢ ∈ R′ not all in m′, then applying ε gives ∑ ε(cᵢ)uᵢx_σ(i) ∈ m². Here ε(c) ∈ m only if c = φ(ε(c)) ∈ m′, so the coefficients are not all in m. This contradicts the independence of the xᵢ in m/m² (Mathlib `Ideal.toCotangent`). So the φ(xᵢ) are part of a regular system of parameters of R′, and 𝔞 = (∏φ(xᵢ)^eᵢ) is monomial.

**Checks.**

- *The retraction is needed.* Let R′ = k[t², t³] localised at (t², t³), R = k[t] localised at (t), and ε the inclusion. Then m′·R = (t²) is monomial, but m′ needs two generators, so it is not principal and not monomial. No local retraction R → R′ exists.
- *The unit ideal.* For 𝔞 = R′, 𝔞·R = R is monomial with n = 0, and so is 𝔞.

### Examples

The cusp inside its normalisation, where monomiality does not descend because no retraction exists.

### Dependencies

1.1 uses the monomial ideals of SchemeAndStackFoundations §4.26, Tau Ceti's factoriality of regular local rings and Mathlib's cotangent space.

## Layer 2: Log resolution by one blow-up

This layer states (R)_k. It also identifies the source's blow-ups with Tau Ceti's and records integrally closed ideal sheaves.

### 2.1 Integrally closed ideal sheaves

Define: an ideal sheaf I on a scheme X is *integrally closed* when, for every affine open U and every x ∈ U, the ideals I(U) of Γ(X, U) and I(U)·O_X,x of O_X,x are integrally closed (IntegralClosureOfIdealsAndReductions §1.1). Prove: I is integrally closed if and only if every stalk I_x is an integrally closed ideal of O_X,x (OAI26lib, RES/Statement.lean: IntegrallyClosed; IC: IsIntegrallyClosedIdeal, IsIntegrallyClosedIdeal.localization; RES/Supported.lean: the private lemma integrallyClosed_of_stalk).

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsIntegrallyClosedIdealSheaf`, with `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsIntegralOverIdeal` and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsIntegrallyClosedIdeal` restating IntegralClosureOfIdealsAndReductions §1.1.

*Needs:* IntegralClosureOfIdealsAndReductions §1.1; IntegralClosureOfIdealsAndReductionsPartII §5.2; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`.

Route:

1. I(U)·O_X,x = I_x for x ∈ U affine (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`), which gives one direction.
2. Conversely, let s ∈ Γ(X, U) be integral over I(U). Its germ at every x ∈ U is integral over I_x, so it lies in I_x. An ideal of Γ(X, U) contains the sections whose germs lie in all its localisations, so s ∈ I(U). This is the local criterion of IntegralClosureOfIdealsAndReductionsPartII §5.2.

The stalks of powers are the powers of the stalks, (Iⁿ)_x = (I_x)ⁿ (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_pow`), so Iⁿ is integrally closed exactly when every (I_x)ⁿ is.

**Checks.**

- *(x², y²) on 𝔸².* It is not integrally closed: xy is a root of T² − x²y², whose constant term lies in (x², y²)², while xy ∉ (x², y²).
- *Powers of the origin.* On 𝔸² every (x, y)ⁿ is integrally closed. Let f be integral over (x, y)ⁿ, with an equation f^d + c₁f^(d−1) + ⋯ + c_d = 0 and cᵢ ∈ (x, y)^(ni). Let ord be the order at the origin, so ord(cᵢ) ≥ ni. Some term with i ≥ 1 has order at most d·ord(f), so ni + (d − i)·ord(f) ≤ d·ord(f). Then ord(f) ≥ n, and the polynomials of order at least n form (x, y)ⁿ.

### 2.2 Blow-ups in Rees-chart form

Define: let X be a scheme and I an ideal sheaf on X. A morphism f : Y → X is a *blow-up of I in Rees-chart form* when, for every nonempty affine open U with R = Γ(X, U), there is g : Proj R[I(U)t] → Y such that the square formed by g, f, Proj R[I(U)t] → Spec R and Spec R ≅ U ⊆ X is cartesian. Here R[I(U)t] is the Rees algebra graded by degree (Mathlib `reesAlgebra`, with Tau Ceti's grading `reesAlgebra.grade`). Prove (OAI26lib, AG/Blowup.lean: IsBlowup, UniqueLiftWhen, LocalLiftCriterion; BL/ReesAlgebra.lean: affineBlowup; BL/ReesModel.lean: hasUniversalProperty_iff_isBlowup):

- (a) f is a blow-up of I in Rees-chart form if and only if f is isomorphic over X to Tau Ceti's `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase` of I.
- (b) *Lifting.* Let U be a nonempty affine open with I(U) ≠ 0, T a local domain and Γ(X, U) → T an injective ring homomorphism. The morphism Spec T → U ⊆ X lifts to the blow-up exactly when I(U)·T is principal, and the lift is then unique.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsReesChartBlowup` and, for (a), `TauCetiRoadmap.ResolutionInPositiveCharacteristic.isReesChartBlowup_iff`.

*Needs:* Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart`, `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` and `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`.

Route:

1. (a) Tau Ceti's blow-up is in Rees-chart form by `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart`.
2. Conversely, over each nonempty affine U the cartesian square identifies f⁻¹(U) over U with Proj R[I(U)t], hence with the preimage of U in the blow-up (`AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart`). There the inverse image of I is effective Cartier (`AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`). Being effective Cartier is local, so f⁻¹I is effective Cartier on Y.
3. The universal property (`AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`) gives a unique h : Y → Bl_I X over X. Over each U, h composed with the identification of step 2 and the identification itself are two lifts of the same morphism to X, so they agree by uniqueness. So h is an isomorphism over every affine open, hence an isomorphism.
4. (b) The inverse image of I on Spec T is I(U)·T. It is nonzero: I(U) ≠ 0, Γ(X, U) → T is injective and T is a domain. On a local domain, a nonzero ideal is effective Cartier exactly when it is principal. The universal property gives existence and uniqueness.

For X integral and locally Noetherian and I ≠ 0, Tau Ceti states that the blow-up is integral (`AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup`, since V(I) ≠ X), proper over X (`AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian`) and an isomorphism over X ∖ V(I) (`AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support`). The preimage of X ∖ V(I) is then a nonempty open of an integral scheme, hence dense.

**Checks.**

- *The unit ideal.* For I = O_X, the Rees algebra is R[t], Proj R[t] = Spec R, and the identity of X is a blow-up of O_X in Rees-chart form.
- *Lifting on the plane.* Let X = 𝔸² and I = (x, y). Take T = k[x, y] localised at (x, y): I·T is not principal, and indeed the origin has a whole line of preimages. Take T = k[x, y/x] localised at (x, y/x): I·T = (x), and the lift exists.
- *The zero ideal is excluded in (b).* Let X = U = Spec k, T = k and I = 0. Then I(U)·T = 0 is principal, but the Rees algebra is k in degree 0, its Proj is empty, and Spec k has no lift.

### 2.3 Log resolutions and the statement (R)_k

Define: let π : X → Spec k, U ⊆ X open, M a set of ideal sheaves on X and f : Y → X. *LR(π, U, M, f)* means:

- U is dense in X and smooth over k, and f is proper;
- Y is integral, f⁻¹(U) is dense in Y, and f⁻¹(U) → U is an isomorphism;
- Y → Spec k is separated, quasi-compact and smooth;
- SNC(Y ∖ f⁻¹(U), {f⁻¹J : J ∈ M}) holds, the condition SNC of *monomial ideals along SNC*.

*(R)_k* is this statement (OAI26lib, RES/Statement.lean: LogResolutionWithMonomials, SupportedLogResolution, SimpleNormalCrossingsWithMonomials). For every integral scheme X with π : X → Spec k separated and of finite type, every ideal sheaf a ≠ 0 such that O_X,x is regular for every x ∉ V(a), and every finite set B of ideal sheaves with V(b) ⊆ V(a) for b ∈ B, there are:

- an ideal sheaf I with V(I) = V(a);
- writing f for Tau Ceti's blow-up of I, the condition LR(π, X ∖ V(a), {a} ∪ B, f);
- Iⁿ integrally closed for every n ≥ 1.

By 2.2(a), the blow-up may equally be any blow-up of I in Rees-chart form. The source's SupportedLogResolution is the conjunction of (R)_k over the perfect fields k of positive characteristic in one universe.

The scheme Y of LR is Noetherian, being quasi-compact and smooth over k, and regular. On such a scheme SNC(D, M) holds exactly when there is a transverse strict normal crossings datum (Tau Ceti `AlgebraicGeometry.Scheme.SNCData` and `AlgebraicGeometry.Scheme.SNCData.IsTransverse`) whose divisor has support D and whose components give every member of M as a product of their powers (SchemeAndStackFoundations §4.26, clause (d)). The companion Lean file states SNC in that form.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.HasSNCMarks`, `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsLogResolution` and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.LogResolutionByOneBlowup`.

*Needs:* 2.1, 2.2; SchemeAndStackFoundations §4.26 (monomial ideals along SNC); Tau Ceti `AlgebraicGeometry.Scheme.SNCData`; Mathlib `AlgebraicGeometry.Scheme.Hom.smoothLocus`.

**Checks.**

- *Regular X over a perfect k.* If k is perfect, X is regular and a = O_X, then X is smooth over k, its local rings being regular and k perfect, V(a) = ∅, every b ∈ B is O_X, and I = O_X with f an isomorphism is a witness, with r = 0 at every point in clause (iii) of SNC; in the form of the Lean file, the datum with no components. Over an imperfect k the identity can fail to be a witness, as the next Check shows.
- *Perfectness is needed.* Take p odd, k = 𝔽_p(t) and C the affine curve y² = x^p − t, with a = O_C and B = ∅.
  - C is integral and regular: at the points with y = 0 the maximal ideal is generated by y, since x^p − t = y².
  - C is not smooth over k there: both partial derivatives 2y and p·x^(p−1) vanish.
  - V(a) = ∅ forces f to be an isomorphism, while LR asks U = C to be smooth over k. So (R)_k fails over this k.
- *The cusp.* For X = Spec k[t², t³] and a the ideal of the singular point, I = a is a witness.
  - The blow-up is Spec k[t] → X, and a·k[t] = (t²) is monomial in the parameter t.
  - (t², t³)ⁿ is the set of elements of k[t², t³] of order at least 2n in t, which is integrally closed: an element integral over it has order at least 2n.
- *Smooth X.* If X is smooth over k, every local ring of X is regular, so every nonzero ideal sheaf a meets the hypothesis on V(a), and (R)_k principalises it: on the blow-up, f⁻¹a is locally a monomial in parameters along the strict normal crossings divisor f⁻¹(V(a)).

### Examples

(x², y²) and the powers of the origin. Lifting through the blow-up of the plane, and the empty blow-up of the zero ideal. The curve y² = x^p − t over 𝔽_p(t). The cusp resolved by its normalisation.

### Dependencies

2.1 uses IntegralClosureOfIdealsAndReductions §1.1, IntegralClosureOfIdealsAndReductionsPartII §5.2 and Tau Ceti's stalk ideals. 2.2 uses Tau Ceti's blow-ups, their Rees charts and their universal property. 2.3 uses 2.1, 2.2, the condition SNC of SchemeAndStackFoundations §4.26 with its form (d), Tau Ceti's strict normal crossings data and Mathlib's smooth locus.

## Layer 3: Subspaces of a function field

k ⊆ K are fields; algebras and subspaces are as in Conventions. This layer is the language of GAR_k: spans, localisations, domination, smoothness off a subspace and resolving. The points of blow-ups inside K are those of *blow-up points*. In the companion Lean file a subspace is given by any subset of K that spans it, since every condition below depends only on R·M.

### 3.1 Spans and principal spans

Define, for algebras A and R and subspaces M and N (OAI26lib, CF/Span.lean: extendSpan, Stable, ringSpan, principalSpan, FinitelyGenerated, Principal, UnitSpan; CF/Domination.lean: UnitIn):

- M is *A-stable* when A·M = M;
- M is *a unit for R* when R·M = R;
- M is *principal over R* when R·M = R·x for some x ∈ K, x = 0 allowed;
- M is *finitely generated over A* when A·M = A·span(s) for a finite set s;
- the *ideal of A cut by M* is A ∩ A·M;
- x ∈ K is *a unit of R* when x ≠ 0 and x, x⁻¹ ∈ R.

Prove, for a local algebra R:

- (a) If R·M = R·x ≠ 0, then R·M = R·g for some g ∈ M.
- (b) If R·(M·N) is principal and nonzero, then R·M and R·N are principal and nonzero.
- (c) For n ≥ 1, M is principal over R if and only if Mⁿ is.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsUnitFor`, `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsPrincipalOver` and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.cutIdeal`.

*Needs:* Mathlib `Submodule.span`.

Route:

1. (a) The elements yᵢ = x·uᵢ of M generate R·M, and x = ∑ rᵢyᵢ gives ∑ rᵢuᵢ = 1. R is local, so some uᵢ is a unit of R, and R·M = R·yᵢ.
2. (b) Write R·(M·N) = R·x with x ≠ 0. Then 1 = ∑ mᵢnᵢ′ with mᵢ ∈ M and nᵢ′ ∈ x⁻¹·R·N, every mᵢnᵢ′ lying in R. So some mᵢnᵢ′ is a unit u of R. For m ∈ M, m = mᵢ·(m·nᵢ′·u⁻¹) with m·nᵢ′ ∈ R, so R·M = R·mᵢ, and symmetrically for N.
3. (c) R·M = R·g gives R·Mⁿ = R·gⁿ. Conversely, if R·Mⁿ = 0 then M = 0; otherwise apply (b) to Mⁿ = M·Mⁿ⁻¹.

**Checks.**

- *Zero.* M = 0 is principal over every R, and a unit for none.
- *Locality is needed in (a).* For R = k[x] and M = span{x, x² + 1}, R·M = R = R·1. An element ax + b(x² + 1) of M generates R only if it is a nonzero constant, and it is constant only for a = b = 0. So no element of M generates R·M.
- *Nonzero is needed in (b).* With N = 0, R·(M·N) = 0 is principal for every M, principal or not.

### 3.2 Localisations and domination

Define (OAI26lib, CF/Domination.lean: LocalizationOf, DominatedBy, PreservesLocalizations):

- R is a *localisation* of A when A ⊆ R and every x ∈ R has some d ∈ A, a unit of R, with dx ∈ A.
- S is *dominated by* R when S ⊆ R and every element of S that is a unit of R is a unit of S. For local subrings of K this is S ≤ R in Mathlib's `LocalSubring` order.
- A ⊆ B *preserves localisations* when every local algebra that is a localisation of B is a localisation of A.

Prove:

- (a) A local algebra R is a localisation of A if and only if R = A_𝔭, the subring of fractions a/s with a ∈ A and s ∈ A ∖ 𝔭, for the prime 𝔭 = A ∩ m_R.
- (b) For local algebras S ⊆ R, S is dominated by R if and only if m_R ∩ S = m_S.
- (c) Localisations compose, and if R is a localisation of A and A ⊆ B ⊆ R, then R is a localisation of B. Domination and preservation of localisations are reflexive and transitive.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsLocalizationOf` and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsDominatedBy`.

*Needs:* 3.1; Mathlib `LocalSubring`.

Route: (a) A ∖ 𝔭 consists of units of R, so A_𝔭 ⊆ R. If x ∈ R with dx = a ∈ A and d a unit of R, then d ∈ A ∖ 𝔭 and x = a/d. (b) and (c) follow from the definitions; for the second part of (c), the element d ∈ A lies in B.

**Checks.**

- *Domination is more than inclusion.* k[x] localised at (x) lies in k(x), but x is a unit of k(x) and not of the smaller ring, so it is not dominated by k(x).
- *An overring that is not a localisation.* For A = k[t², t³] and R = k[t] localised at (t), R is local and contains A. But A_𝔭 with 𝔭 = (t², t³) does not contain t, which is integral over it and not in it, so R is not a localisation of A.

### 3.3 Smoothness off a subspace, resolving, and regularity

For an algebra A and a subspace M, the *blow-up points* of M over A and the *charts* A[M/g], g ∈ M nonzero, are those of the A-module A·M in *blow-up points*. Here R·M = R·(A·M) for every algebra R ⊇ A, and A[M/g] = A[(A·M)/g]. That section defines them for a nonzero module, so blow-up points of M exist only when A·M ≠ 0.

Define, for an algebra A and subspaces a and I (OAI26lib, RES/Graded/Basic.lean: SmoothOff, Resolves; BL/LocalRings.lean: IsPoint, chart):

- A is *smooth off* a when every local algebra that is a localisation of A, and for which a is a unit, is formally smooth over k.
- I *resolves* a over A when two clauses hold:
  - (support) for every local algebra R ⊇ A, a is a unit for R if and only if I is;
  - (smooth and monomial) every blow-up point R of I over A is formally smooth over k, and the ideal of R cut by a is monomial (*monomial ideals along SNC*, (a)).

Prove: for k perfect and R a local k-algebra essentially of finite type, R is formally smooth over k if and only if R is a regular local ring (OAI26lib, LA/RegularSmooth.lean: regular_iff_formallySmooth).

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsSmoothOff`, `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsBlowupPoint` (restating LocalUniformization §2.6) and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.Resolves`.

*Needs:* 3.1, 3.2; SchemeAndStackFoundations §4.26 (monomial ideals along SNC); LocalUniformization §2.6 (blow-up points); Tau Ceti `TauCeti.formallySmooth_of_isRegularLocalRing` and `TauCeti.IsRegularLocalRing.of_formallySmooth`; Mathlib `Algebra.FormallySmooth.of_perfectField`.

Route: the residue field of R is a field extension of k essentially of finite type, hence formally smooth over the perfect k (Mathlib `Algebra.FormallySmooth.of_perfectField`). Tau Ceti `TauCeti.formallySmooth_of_isRegularLocalRing` gives one direction. k is a regular ring, and Tau Ceti `TauCeti.IsRegularLocalRing.of_formallySmooth` gives the other.

**Checks.**

- *Perfectness is needed.* Over k = 𝔽_p(t), p odd, the local ring R of y² = x^p − t at the point x^p = t, y = 0 is regular (2.3, Checks). It is not formally smooth over k: after base change to k(t^(1/p)) it becomes the local ring of y² = (x − t^(1/p))^p at the origin, which is not regular.
- *The cusp.* For A = k[t², t³] ⊆ k(t) and a = A·t² + A·t³, I = a resolves a over a perfect k.
  - At a blow-up point R of a, the ideal R·a is principal and nonzero. It is generated by t² and t³, and R is local, so one of them generates it (the argument of 3.1(a), applied to these two generators). So the blow-up points are local localisations of the charts A[a/t²] = k[t] and A[a/t³] = k[t, t⁻¹] (*blow-up points*, (a)).
  - These are regular, so formally smooth.
  - The ideal cut by a at the origin of k[t] is (t²), which is monomial.
- *A span with the right support that does not resolve.* For the same A, I = A·t² has V(I) = V(a) in Spec A. Its chart at t² is A itself, whose local ring at the singular point is a blow-up point (*blow-up points*, (b)) and is not regular. So I does not resolve a.
- *The zero subspace has no blow-up points.* For a local algebra A and M = 0, the ring R = A satisfies every other clause: R·M = 0 is principal, and a local S ⊇ A dominated by R is A itself. But the blow-up of the zero ideal is empty (2.2, Checks), so a definition without A·M ≠ 0 would give a point of an empty blow-up.

### Examples

The cusp resolved inside k(t), and the span A·t² with the same support that does not resolve it. A local ring essentially of finite type over 𝔽_p(t) that is regular and not formally smooth.

### Dependencies

3.1 uses Mathlib spans. 3.2 uses 3.1 and Mathlib's local subrings. 3.3 uses 3.1, 3.2, the monomial ideals of SchemeAndStackFoundations §4.26, the blow-up points of LocalUniformization §2.6, Tau Ceti's comparison of regular and formally smooth local algebras, and Mathlib's formal smoothness over perfect fields.

## Layer 4: The graded affine statement

This layer states the input GAR_k.

### 4.1 Gradings and finite homogeneous spans

Define: for a finite set J and an algebra A, an *ℕ^J-grading* of A is a family (P_d)_(d ∈ ℕ^J) of subspaces with 1 ∈ P_0, P_d·P_e ⊆ P_(d+e), and A the direct sum of the P_d. For such a grading, a subspace a is a *finite homogeneous span* when a = A·span(s) for a finite set s each of whose elements lies in some P_d (OAI26lib, RES/Graded/Basic.lean: IsGrading, FiniteHomogeneousSpan). Prove (OAI26lib, CF/RationalExtension.lean: RationalExtension, term, homogeneousPart):

- (a) Let L = K(t_j : j ∈ J) be a rational function field over K, with embedding ε : K → L. A *term* is ε(c)·t^d with c ∈ K and d ∈ ℕ^J. A subalgebra B ⊆ L generated by finitely many terms is graded by its homogeneous parts B_d = B ∩ ε(K)·t^d, and B·span(s) is a finite homogeneous span for every finite set s of terms in B.
- (b) Sums and products of finite homogeneous spans are finite homogeneous spans.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsGrading` and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsFiniteHomogeneousSpan`, a finite homogeneous span being an A-submodule of K.

*Needs:* Mathlib `MvPolynomial` and `DirectSum.Decomposition`.

Route: (a) Products of terms are terms, so B is spanned by the terms it contains. The monomials t^d are linearly independent over ε(K), so the sum of the B_d is direct. (b) The products of the homogeneous generators are homogeneous.

**Checks.**

- *J empty.* ℕ^∅ has one element. The only grading is P_0 = A, and every finite span A·span(s) with s ⊆ A is homogeneous.
- *A non-homogeneous ideal.* For A = k[x, y] graded by total degree, (x + y²) is not a finite homogeneous span: it contains x + y² but not its component x.

### 4.2 The statement GAR_k

Define: *GAR_k* is this statement (OAI26lib, RES/Graded/AffineResolution.lean: affine_resolution, for k perfect of prime characteristic and J a finite type; RES/Graded/Basic.lean). Let K be a field over k, J a finite set, A ⊆ K a finitely generated k-algebra with fraction field K, (P_d) an ℕ^J-grading of A, and a a nonzero finite homogeneous span such that A is smooth off a (3.3). Then some nonzero finite homogeneous span I resolves a over A (3.3).

GAR_k is a named statement and is never asserted here. For J = ∅ its instances say: every finitely generated k-subalgebra A of a field K with fraction field K that is smooth off a nonzero finitely generated ideal a has a nonzero finitely generated ideal resolving a. That is principalisation on Spec A, stated in K: the affine case of 7.1 without its clause on integrally closed powers. The universally quantified statement GAR_k includes the affine resolution problem through the trivial grading.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.GAR`.

*Needs:* 3.3, 4.1.

**Checks.**

- *The unit span.* For a = A, I = A resolves a. Its blow-up points over A are the local localisations of A (*blow-up points*, (b) and (f)), which are formally smooth because A is smooth off A, and the ideal they cut is the unit ideal, which is monomial.
- *The origin of the plane.* For A = k[x, y] ⊆ k(x, y) with the grading by total degree and a = A·x + A·y, I = a resolves a over a perfect k.
  - Its blow-up points are the local rings of the blow-up of the origin (*blow-up points*, Checks), which are regular.
  - In the chart k[x, y/x], a becomes (x), which is monomial at the points of the exceptional line x = 0 and the unit ideal elsewhere.
- *The cusp, with J = ∅.* A = k[t², t³] is smooth off a = (t², t³), and I = a resolves a (3.3, Checks), while I = (t²) does not.

### Examples

The trivial grading. The grading of k[x, y] by degree. The origin of the plane and the cusp.

### Dependencies

4.1 uses Mathlib's polynomial rings and gradings. 4.2 uses 3.3 and 4.1.

## Layer 5: Birational atlases and resolving markings

Throughout, k is a field, K a field over k, and ι a finite nonempty set. This layer proves that GAR_k resolves every marking on a birational atlas, through one graded algebra over all charts.

### 5.1 Birational atlases and markings

Define (OAI26lib, RES/Atlas/Basic.lean: IsBirational, Compatible, IsMarking, and the closure lemmas mul, pow, prod, iSup):

- A_i ∨ A_j is the algebra generated by A_i and A_j.
- A family (A_i)_(i ∈ ι) of algebras is a *birational atlas* when each A_i is a finitely generated k-algebra with fraction field K and each inclusion A_i ⊆ A_i ∨ A_j preserves localisations (3.2).
- A family of subspaces (M_i) is *compatible* when (A_i ∨ A_j)·M_i = (A_i ∨ A_j)·M_j for all i and j.
- A *marking* is a compatible family (a_i) with every a_i nonzero, A_i-stable and contained in A_i.

Prove:

- (a) *Local equality.* Let B be an algebra and M, N B-stable subspaces. Then M = N if and only if R·M = R·N for every local algebra R that is a localisation of B.
- (b) Products, sums and powers of compatible families, and the product of a compatible family with a fixed element of K, are compatible. The family (A_i) is a marking.
- (c) Every local localisation of A_i ∨ A_j is a localisation of A_i and of A_j. For a marking (a_i), R·a_i = R·a_j at every such R.

*Needs:* 3.1, 3.2.

Route: (a) Let x be in every R·M. Then {b ∈ B : b·x ∈ M} is an ideal contained in no maximal ideal of B, since x ∈ B_𝔪·M; so it is B and x ∈ M. (b) The defining equalities are preserved by these operations. (c) This is the definition of preserving localisations, applied to each inclusion.

**Checks.**

- *The projective line.* In K = k(x), A₀ = k[x] and A₁ = k[x⁻¹] form a birational atlas. Here A₀ ∨ A₁ = k[x, x⁻¹], and its local localisations are local rings of points of k[x] and of k[x⁻¹]. The family (x·k[x], k[x⁻¹]) is a marking, the ideal of the point x = 0.
- *Not an atlas.* (k[x], k[x², x³]) is not a birational atlas: A₀ ∨ A₁ = k[x], and k[x] localised at (x) is not a localisation of k[x², x³] (3.2, Checks).
- *Not compatible.* On the projective line, (x·k[x], (x⁻¹ − 1)·k[x⁻¹]) is not compatible: at the point x = 1, x is a unit while x⁻¹ − 1 is not.

### 5.2 Total-coordinate systems

Define: let (A_i) be a birational atlas and (a_i) a marking. A *total-coordinate system* consists of the following data (OAI26lib, RES/Atlas/CoxSystem.lean: CoxSystem):

- a finite set J and a family (M_ij)_(i ∈ ι, j ∈ J) of nonzero A_i-stable subspaces, finitely generated over A_i, with (M_ij)_i compatible for each j;
- ∏_j M_ij ⊆ a_i, and ∏_j M_ij a unit for every local algebra R ⊇ A_i for which a_i is a unit;
- indices δ(i) ∈ J with M_i,δ(i) = A_i, 1 ∈ M_l,δ(i) for every l, and A_i ⊆ k[⋂_l M_l,δ(i)].

Prove: if k is perfect and every A_i is smooth off a_i, a total-coordinate system exists (OAI26lib, RES/Atlas/PolarIdeals.lean: exists_coxSystem).

*Needs:* 3.1, 3.2, 3.3, 5.1; IntegralClosureOfIdealsAndReductionsPartII §10.4 (fractional colons); Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`; Mathlib `Submodule.mem_div_iff_forall_mul_mem`.

Route:

1. *The data.* For each j choose a finite-dimensional V_j ⊆ A_j with 1 ∈ V_j that generates A_j as a k-algebra. Put D_ij = (A_i : V_j) and F_ij = (A_i : D_ij), the quotients A_i / V_j and A_i / D_ij of Mathlib's division in `Submodule k K` (`Submodule.mem_div_iff_forall_mul_mem`), with A_i read as a subspace. Take J = {∗} ⊔ ι ⊔ ι′, with M_i∗ = a_i, M_ij = D_ij, M_ij′ = F_ij and δ(i) = i′.
2. *Nonzero and finitely generated.* D_ij contains a common denominator of V_j. D_ij ⊆ A_i because 1 ∈ V_j, and F_ij ⊆ d⁻¹·A_i for any nonzero d ∈ D_ij. Both are finitely generated because A_i is Noetherian.
3. *Compatible.* At a local localisation R of A_i ∨ A_l, which is a localisation of both (5.1(c)) and so equals (A_i)_𝔭 for a prime 𝔭 (3.2(a)), *fractional colons* (a) gives R·D_ij = (R : V_j) = R·D_lj and then R·F_ij = R·F_lj. Then 5.1(a) gives the equality over A_i ∨ A_l.
4. *Contained in a_i.* D_ij·F_ij ⊆ A_i, so ∏_j M_ij ⊆ a_i.
5. *A unit where a_i is.* Let a_i be a unit for a local R ⊇ A_i, and let S be the localisation of A_i at m_R ∩ A_i.
   - Some element of a_i is a unit of R (3.1(a)), so a_i is a unit for S. Hence S is formally smooth, regular (3.3) and factorial (Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`).
   - By *fractional colons* (a) and (b), S·D_ij = (S : V_j) = d·S and S·F_ij = d⁻¹·S.
   - So ∏_j M_ij is a unit for S, hence for R.
6. *The index δ.* For x ∈ K, x·V_i ⊆ A_i implies x ∈ A_i (as 1 ∈ V_i), and conversely, since V_i ⊆ A_i. So D_ii = A_i and F_ii = A_i. Also D_li ⊆ A_l gives 1 ∈ F_li, and V_i ⊆ F_li by the definition of D_li. So A_i = k[V_i] ⊆ k[⋂_l F_li].

**Checks.**

- *The projective line.* For A₀ = k[x], A₁ = k[y] with y = x⁻¹, V₀ = span{1, x} and V₁ = span{1, y}:
  - D₀₁ = (k[x] : span{1, x⁻¹}) = x·k[x] and F₀₁ = x⁻¹·k[x], with product k[x];
  - over k[x, x⁻¹], D₀₁ and D₁₁ = k[y] both extend to the unit ideal, as compatibility requires.

### 5.3 Total-coordinate envelopes

Define: let J be finite, L = K(t_j : j ∈ J) with embedding ε : K → L, and for a subspace N of K write N·t_j = ε(N)·t_j. For a total-coordinate system, a *total-coordinate envelope* is a pair (B, b), B ⊆ L a finitely generated k-algebra with fraction field L and b a subspace of L, such that (OAI26lib, RES/Atlas/CoxSystem.lean: CoxEnvelope):

- B ⊆ S whenever an algebra S of L contains ε(A_i) and every M_ij·t_j for some i;
- t_δ(i) ∈ B for every i;
- if S ⊇ B and t_δ(i)⁻¹ ∈ S, then S contains ε(A_i) and every M_ij·t_j, and S·b = S·ε(a_i);
- every term ε(c)·t^d in B has c ∈ A_i·∏_j M_ij^(d_j), for every i;
- the homogeneous parts of B form an ℕ^J-grading, and b is a nonzero finite homogeneous span;
- B is smooth off b.

Prove: if k is perfect and every A_i is smooth off a_i, every total-coordinate system has a total-coordinate envelope (OAI26lib, RES/Atlas/CoxEnvelope.lean: exists_coxEnvelope).

*Needs:* 3.1, 3.2, 3.3, 4.1, 5.1, 5.2; IntegralClosureOfIdealsAndReductionsPartII §6.8 (multi-Rees algebras); Mathlib `Algebra.instFormallySmoothMvPolynomial`, `Algebra.FormallySmooth.comp` and `Algebra.FormallySmooth.of_isLocalization`.

Route:

1. *Charts.* R_i = k[ε(A_i), M_ij·t_j : j ∈ J] is the multi-Rees algebra of the M_ij over A_i (*multi-Rees algebras*). It is generated by finitely many terms, and every term ε(c)·t^d in R_i has c ∈ A_i·∏_j M_ij^(d_j). Also t_δ(i) ∈ R_l, because 1 ∈ M_l,δ(i).
2. *Inverting t_δ(i).* Let R_l ⊆ S with t_δ(i) a unit of S.
   - Every x ∈ ⋂_l M_l,δ(i) has ε(x)·t_δ(i) ∈ R_l, so ε(x) ∈ S once t_δ(i) is a unit of S. These x generate an algebra containing A_i, by the clause A_i ⊆ k[⋂_l M_l,δ(i)] of 5.2, so ε(A_i) ⊆ S.
   - A_i ∨ A_l ⊆ S, so compatibility carries M_ij·t_j into S·M_lj·t_j ⊆ S, and S·ε(a_i) = S·ε(a_l).
   - So R_i ⊆ S.
3. *Clearing denominators.* Let b′ be a B′-stable subspace, d ∈ B′, and x ∈ S·b′ for every S ⊇ B′ in which d is a unit. Then dⁿ·x ∈ b′ for large n. Otherwise some prime of B′ contains {y ∈ B′ : y·x ∈ b′} and avoids d, and at its localisation x ∉ S·b′.
4. *The envelope.* By step 3, one power t_δ(i)ⁿ carries the finitely many term generators of every R_i into every R_l; call the results s. It also carries a finite set of term generators of every ε(a_i)·R_i into every ε(a_l)·R_l; call the results t. Put B = k[t_δ(i) (i ∈ ι), s, t] and b = B·{t_δ(l)·y : l ∈ ι, y ∈ t}.
5. *The properties.* B ⊆ R_l for every l. If t_δ(i) is a unit of S ⊇ B, then R_i ⊆ S and S·b = S·ε(a_i), by step 2 and the choice of t. The term property holds because B ⊆ R_i.
6. *Grading and fraction field.* B is generated by terms, so its homogeneous parts form a grading and b is a finite homogeneous span (4.1(a)). B[t_δ(i)⁻¹] contains ε(A_i) and the nonzero M_ij·t_j, so L is the fraction field of B. b ≠ 0 because L·b = L·ε(a_i).
7. *B is smooth off b.* Let S be a local localisation of B with b a unit.
   - Since b ⊆ B·(t_δ(i))_i, some t_δ(i) is a unit of S, so S is a localisation of R_i (3.2(c)).
   - S·ε(a_i) = S, so S ∩ ε(K) dominates the localisation R of A_i at ε⁻¹(m_S), a local localisation with a_i a unit. Hence R is formally smooth.
   - ∏_j M_ij is a unit for R (5.2), so each R·M_ij = R·g_j is principal (3.1(b)).
   - S is a localisation of R[M_ij·t_j] = R[g_j t_j], a polynomial ring over R (*multi-Rees algebras*, (b)). So S is formally smooth over R (Mathlib `Algebra.FormallySmooth.of_isLocalization`) and over k (Mathlib `Algebra.FormallySmooth.comp`).

**Checks.**

- *One chart.* For ι = {0} with chart A smooth off its marking a, take V₀ generating A. Then D₀₀ = F₀₀ = A and J = {∗, 0, 0′}. The pair B = A[a·t_∗][t₀, t₀′], with b = B·t₀′·ε(a), is an envelope, with n = 0 in step 4: the Rees algebra of a with two further free variables.
- *Clearing.* For B′ = k[x], b′ = x²·k[x], d = x and the element 1: 1 ∈ S·b′ whenever x is a unit of S, and xⁿ·1 ∈ b′ exactly for n ≥ 2.

### 5.4 Total-coordinate centres

Define: for a subspace H of L, a *total-coordinate centre* of H is a marking (I_i) such that I_i ⊆ a_i and I_i = D_i·N_i for a subspace N_i, where D_i = ∏_j M_ij. In addition, every S containing ε(A_i) and B in which every M_ij·t_j is a unit has S·ε(I_i) = S·ε(D_i)ⁿ·H for some n ≥ 0, which may depend on S (OAI26lib, RES/Atlas/CoxSystem.lean: CoxCenter, CoxCenter.extension_eq).

Prove: given an envelope (B, b), every nonzero finite homogeneous span H of B has a total-coordinate centre, and one whose exponent is the same number n + 1 ≥ 1 for every such S (OAI26lib, RES/Atlas/HomogeneousCenter.lean: exists_coxCenter).

*Needs:* 4.1, 5.1, 5.2, 5.3.

Route:

1. Write H = B·span{ε(c_x)·t^(d_x) : x ∈ s}, with these terms in B. Take n ≥ every d_x(j), and put I_i = D_i·∑_x c_x·∏_j M_ij^(n − d_x(j)).
2. *Contained in a_i.* Each c_x lies in A_i·∏_j M_ij^(d_x(j)) (5.3), so I_i ⊆ A_i·D_iⁿ⁺¹ ⊆ a_i.
3. *A marking.* (I_i) is a marking by 5.1(b), and it is nonzero because some c_x ≠ 0.
4. *The formula.* Where every M_ij·t_j is a unit for S, ε(c·∏_j M_ij^(n−d_j))·∏_j (M_ij·t_j)^(d_j) = ε(D_i)ⁿ·ε(c)·t^d. Summing over x and multiplying by ε(D_i) gives S·ε(I_i) = S·ε(D_i)ⁿ⁺¹·H for every such S.

**Checks.**

- *The unit span.* For H = B, take the single term 1 with d = 0 and n = 0. Then I_i = D_i, and S·ε(D_i) = S·ε(D_i)·B.
- *The exponent belongs to the centre, not to the definition.* For the one-chart data A = k[x], a = x·k[x] (5.3, Checks), D = a, and H = x·B, the single term x with d = 0. The construction gives I = x²·k[x], with S·x² = S·x·H. Also I′ = x·k[x] = D·A is a centre, with exponent 0: S·x = S·H. In the lift S at the origin (5.5, Checks), x is not a unit, so S·x ≠ S·xᵐ·H = S·xᵐ⁺¹ for every m ≥ 1. A definition that demanded a positive exponent would exclude I′.

### 5.5 Lifts and descent

Prove, given an envelope (B, b) and a total-coordinate centre (I_i) of a span H (OAI26lib, RES/Atlas/CenterDescent.lean: CoxCenter.resolves, CenterComparison; LA/MonomialIdeal.lean: IsMonomial.of_retract):

- (a) *The lift.* Let R ⊇ A_i be a local algebra over which D_i is principal. Choose g_j ∈ M_ij with R·M_ij = R·g_j, and g_δ(i) = 1. Let S be the localisation of R[g_j t_j : j ∈ J] at the preimage of m_R under the retraction g_j t_j ↦ 1. Then:
  - S is local, with S ∩ ε(K) = ε(R);
  - the retraction gives a local φ : S → R with φ∘ε the identity of R;
  - every M_ij·t_j is a unit for S, t_δ(i) is a unit of S, B ⊆ S and S·b = S·ε(a_i);
  - S ⊆ T for every local algebra T dominated by S, containing ε(R), in which every M_ij·t_j and t_δ(i) are units.
- (b) *Principality.* Let S′ ⊆ L be local, containing ε(A_i) and B, with every M_ij·t_j a unit for S′. Then ε(I_i) is principal over S′ if and only if H is. A subspace N of K is principal over S′ ∩ ε(K) if and only if ε(N) is principal over S′.
- (c) *Descent.* Let k be perfect. If H resolves b over B, then I_i resolves a_i over A_i for every i.

*Needs:* 1.1, 3.1, 3.2, 3.3, 5.2, 5.3, 5.4; LocalUniformization §2.6 (blow-up points); Mathlib `Algebra.FormallySmooth.of_split`.

Route:

1. (a) A quotient u/v of polynomials in the g_j t_j that lies in ε(K) equals u(1)/v(1), with v(1) a unit of R; this gives S ∩ ε(K) = ε(R). Elements outside the localising prime map to units of R, so the retraction extends to φ. The g_j t_j map to 1, so they are units of S. Hence M_ij·t_j ⊆ ε(R)·g_j t_j ⊆ S, and t_δ(i) = g_δ(i)t_δ(i) is a unit. B ⊆ R_i ⊆ S, and S·b = S·ε(a_i) by 5.3.
2. For minimality: such a T contains R[g_j t_j]. The elements of that ring outside the localising prime are units of S, hence of T. So S ⊆ T.
3. (b) Each M_ij·t_j is a unit span for S′, so ε(M_ij) is principal and nonzero over S′, and so is ε(D_i). Then 5.4 gives S′·ε(I_i) = S′·u·H with u ≠ 0. Over the local S′, a nonzero principal span is generated by one of its own elements (3.1(a)), which gives the second statement.
4. (c) *Support.* If a_i is a unit for a local R ⊇ A_i, so is D_i (5.2). In the lift S, b is a unit, hence so is H, as H resolves b, and so is ε(I_i), since S·ε(I_i) = S·ε(D_i)ⁿ·H for the exponent n of S (5.4). Applying φ to an equation 1 = ∑ sₖ·ε(yₖ) with yₖ ∈ I_i gives 1 ∈ R·I_i. Conversely I_i ⊆ a_i.
5. *Blow-up points.* Let R be a blow-up point of I_i over A_i. D_i divides the nonzero principal span I_i over the local R, so it is principal (3.1(b)); take the lift S.
6. *S is a blow-up point of H over B.* H is principal over S by (b). Let T ⊇ B be local, with H principal over T and T dominated by S.
   - t_δ(i) is a unit of T, so T contains ε(A_i) and the M_ij·t_j (5.3).
   - Each M_ij·t_j contains a unit of S, which is a unit of T, so it is a unit for T. By (b), ε(I_i) is principal over T.
   - T ∩ ε(K) is local, contains ε(A_i), has I_i principal over it by (b), and is dominated by ε(R). Minimality of R gives ε(R) ⊆ T, and minimality of the lift gives S ⊆ T.
7. *Smoothness.* So S is formally smooth over k, and the ideal of S cut by b, which is S·ε(a_i), is monomial. R is a retract of S by k-algebra maps, so it is formally smooth (Mathlib `Algebra.FormallySmooth.of_split`).
8. *Monomiality.* S and R are essentially of finite type over k (*blow-up points*, (d)), so S is regular (3.3) and R is Noetherian. The embedding ε : R → S is local, since φ∘ε is the identity. The ideal 𝔞 of R cut by a_i has 𝔞·S = S·ε(a_i), which is monomial. By 1.1, 𝔞 is monomial.

**Checks.**

- *The lift at the origin of the line.* For the one-chart data A = k[x] with a = x·k[x] (5.3, Checks), D = a. Take R = k[x] localised at (x), g_∗ = x and g₀ = g₀′ = 1.
  - The lift is k[x][x t_∗, t₀, t₀′] localised at the preimage of (x) under x t_∗, t₀, t₀′ ↦ 1.
  - Its intersection with ε(K) is ε(R), as a quotient of polynomials lying in ε(K) is evaluated at 1.
- *The retraction must send g_j t_j to 1.* Localising instead at the preimage of m_R under g_j t_j ↦ 0 puts t_δ(i) = g_δ(i)t_δ(i) in the localising prime. Then t_δ(i) is not a unit, and the envelope gives no equality S·b = S·ε(a_i).

### 5.6 Resolving markings with integrally closed powers

Prove: let k be perfect with GAR_k, (A_i) a birational atlas and (a_i) a marking with every A_i smooth off a_i. There is a marking (I_i) such that, for every i, I_i resolves a_i over A_i and (A_i ∩ A_i·I_i)ⁿ is integrally closed for every n ≥ 1 (OAI26lib, RES/Atlas/ResolvingCenter.lean: exists_resolving_center; RES/Atlas/NormalCenter.lean: exists_normal_center).

*Needs:* 3.3, 4.2, 5.1, 5.2, 5.3, 5.4, 5.5; IntegralClosureOfIdealsAndReductions §1.1; LocalUniformization §2.6 (blow-up points); IntegralClosureOfIdealsAndReductionsPartII §6.9 (stable powers); Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`; Mathlib `IsIntegrallyClosed.of_localization_maximal`.

Route:

1. *Resolving.* 5.2 gives a total-coordinate system and 5.3 an envelope (B, b). B is a finitely generated k-algebra with fraction field L, graded by its homogeneous parts, smooth off the nonzero finite homogeneous span b. So GAR_k gives a nonzero finite homogeneous span H resolving b over B. 5.4 gives a total-coordinate centre (I_i) of H, which resolves (a_i) by 5.5(c).
2. *Integrally closed powers.* 𝔦_i = A_i ∩ A_i·I_i = I_i is a nonzero ideal of the Noetherian A_i. Its blow-up points are formally smooth and essentially of finite type, so they are regular (3.3), factorial (Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`) and integrally closed. The local localisations of every chart A_i[𝔦_i/g] are blow-up points (*blow-up points*, (b)), so every chart is integrally closed (Mathlib `IsIntegrallyClosed.of_localization_maximal`). So *stable powers* (b) gives N_i with 𝔦_i^d integrally closed for d ≥ N_i.
3. *The power.* Put d = max(1, max_i N_i), so d ≥ 1, and replace I_i by I_i^d. It is still a marking (5.1(b)). As d ≥ 1, I_i^d is a unit for a local R ⊇ A_i exactly when I_i is, and I_i^d and I_i have the same blow-up points (*blow-up points*, (c)), so I_i^d resolves a_i. Finally (A_i ∩ A_i·I_i^d)ⁿ = 𝔦_i^(dn) with dn ≥ N_i.

**Checks.**

- *Unit marking.* If every a_i = A_i and every A_i is smooth off A_i, then I_i = A_i is such a marking. Its blow-up points are the local localisations of A_i (*blow-up points*, (b) and (f)), and its powers are A_i.
- *Smoothness off a_i is needed.* For the single chart A = k[t², t³] with a = A, no I resolves a. The support clause makes I a unit for the local ring R of A at the singular point. Then R is a blow-up point of I: if S ⊇ A is local and dominated by R, it contains the localisation of A at the singular point, which is R. But R is not formally smooth.
- *The exponent d is at least 1.* For the single chart A = k[x] with a = x·A and I = a, every power of I is integrally closed, so N = 0 is allowed. The exponent 0 would give I⁰ = k, and A·I⁰ = A is a unit for the local ring of A at x = 0, while a is not. So I⁰ fails the support clause.

### Examples

The projective line as an atlas, with its total-coordinate system. The envelope of a single chart. The lift at a point of the line. The exponent 0, which loses the support.

### Dependencies

5.1 uses 3.1 and 3.2. 5.2 uses 3.1, 3.2, 3.3, 5.1, the fractional colons of IntegralClosureOfIdealsAndReductionsPartII §10.4, Tau Ceti's factoriality and Mathlib's division of submodules. 5.3 uses 3.1, 3.2, 3.3, 4.1, 5.1, 5.2, the multi-Rees algebras of IntegralClosureOfIdealsAndReductionsPartII §6.8, and Mathlib's formal smoothness of polynomial rings and localisations. 5.4 uses 4.1 and 5.1–5.3. 5.5 uses 1.1, 3.1, 3.2, 3.3, 5.2–5.4 and the blow-up points of LocalUniformization §2.6, with Mathlib's formal smoothness of retracts. 5.6 uses 3.3, 4.2, 5.1–5.5, the integrally closed ideals of IntegralClosureOfIdealsAndReductions §1.1, the blow-up points of LocalUniformization §2.6, the stable powers of IntegralClosureOfIdealsAndReductionsPartII §6.9, Tau Ceti's factoriality and Mathlib's local criterion for integral closedness.

## Layer 6: Integral schemes inside their function fields

Throughout, X is an integral scheme, separated and of finite type over the field k, with function field K (Mathlib `AlgebraicGeometry.Scheme.functionField`). Germs at the generic point embed Γ(X, U), for U nonempty open, and every O_X,x into K. These images are written as subrings of K. Centres of local subrings of K on X are those of *centres*.

### 6.1 Realisations

Define: a *realisation* of X consists of the following (OAI26lib, RES/Atlas/FunctionField.lean: Realization, Center):

- a finite nonempty set ι and nonempty affine opens U_i covering X;
- the algebras A_i ⊆ K, the images of Γ(X, U_i), and the local algebras O_x ⊆ K, the images of the stalks.

Prove: X has a realisation, and in every realisation (A_i) is a birational atlas over k (5.1) (OAI26lib, RES/Atlas/FunctionField.lean: Realization.exists_of_separated).

*Needs:* 3.2, 5.1; LocalUniformization §0.5 (centres); Mathlib `AlgebraicGeometry.Scheme.functionField`.

Route:

1. X is quasi-compact, so finitely many nonempty affine opens cover it. Each A_i is a finitely generated k-algebra with fraction field K.
2. Let T be a local localisation of A_i ∨ A_j. It contains A_i and A_j, so it has a centre in U_i and a centre in U_j (*centres*, (a)). X is separated, so they agree (*centres*, (b)), at some x ∈ U_i ∩ U_j.
3. Then A_i ∨ A_j ⊆ O_x ⊆ T. T is a localisation of O_x dominating it (3.2(c)), so T = O_x (3.2(a)). O_x is a localisation of A_i (*centres*, (c)).

**Checks.**

- *The projective line.* ℙ¹_k with the two standard charts realises as (k[x], k[x⁻¹]) in k(x) (5.1, Checks).
- *Why X is separated.* On the line with a doubled origin, the two charts both realise as k[x] in k(x), and (k[x], k[x]) is a birational atlas that forgets the doubling. The local ring k[x] localised at (x) has two centres there, the two origins (*centres*, Checks).

### 6.2 Ideal sheaves as markings

Prove: for a realisation of X, sending a nonzero ideal sheaf I to the images b_i ⊆ A_i of the I(U_i) is a bijection onto the markings of (A_i). For x ∈ U_i, x ∉ V(I) exactly when b_i is a unit for O_x. Products of ideal sheaves correspond to products of markings (OAI26lib, AG/IdealSheaf/Gluing.lean: exists_of_stalks_agree; RES/Atlas/IdealSheaves.lean: exists_marking, exists_idealSheaf).

*Needs:* 3.2, 5.1, 6.1; LocalUniformization §0.5 (centres); Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`, `AlgebraicGeometry.Scheme.IdealSheafData.le_iff_forall_stalkIdeal_le`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_bot_iff` and `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comap_ι_eq`; Mathlib `AlgebraicGeometry.Scheme.IdealSheafData.equivOfIsAffine`.

Route:

1. Let I ≠ 0. Each b_i is a nonzero ideal of A_i: I ≠ 0 on the integral X, so no stalk vanishes (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_bot_iff`). At a local localisation R = O_x of A_i ∨ A_j, both R·b_i and R·b_j are the image of I_x (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`). So the family is compatible by 5.1(a).
2. Conversely, let (b_i) be a marking. On the affine U_i, the ideal of Γ(X, U_i) with image b_i is an ideal sheaf J_i (Mathlib `AlgebraicGeometry.Scheme.IdealSheafData.equivOfIsAffine`), with stalk O_x·b_i at x ∈ U_i (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`).
3. *Agreement on overlaps.* At x ∈ U_i ∩ U_j, O_x is a localisation of A_i (*centres*, (c)) containing A_i ∨ A_j, hence a localisation of A_i ∨ A_j (3.2(c)). Compatibility gives O_x·b_i = O_x·b_j. So J_i and J_j have the same stalks on U_i ∩ U_j and agree there (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.le_iff_forall_stalkIdeal_le`).
4. *Gluing.* Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comap_ι_eq` gives a unique ideal sheaf I restricting to J_i on every U_i. Its family is (b_i). I ≠ 0, because b_i ≠ 0. An ideal sheaf whose family is (b_i) restricts to every J_i, so it is I, and the map is a bijection.
5. The statement on supports and products is read in the stalks.

**Checks.**

- *A point of the projective line.* The marking (x·k[x], k[x⁻¹]) is the ideal sheaf of the point x = 0, and (x·k[x], x⁻¹·k[x⁻¹]) that of {0, ∞}.
- *Compatibility is needed.* On ℙ¹, the ideals x·k[x] and (x⁻¹ − 1)·k[x⁻¹] disagree at the point x = 1, and no ideal sheaf restricts to both (5.1, Checks).

### 6.3 Stalks of a blow-up as blow-up points

Prove: let X have a realisation, I ≠ 0 an ideal sheaf with marking (m_i), and f : Y → X the blow-up of I (Tau Ceti). Let y ∈ Y with f(y) ∈ U_i. The image of O_Y,y in K, through the generic point of the integral Y, is a blow-up point of m_i over A_i. Conversely, every blow-up point of m_i over A_i is the image of O_Y,y for exactly one y ∈ f⁻¹(U_i) (OAI26lib, RES/Atlas/BlowupStalk.lean: Realization.exists_stalkEquiv_of_blowup; BL/Existence.lean: exists_blowup).

*Needs:* 2.2, 3.3, 6.1, 6.2; LocalUniformization §0.5 (centres); LocalUniformization §2.6 (blow-up points); Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup`, `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support` and `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian`.

Route:

1. Y is integral (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup`, as V(I) ≠ X) and f is an isomorphism over the dense open X ∖ V(I) (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support`), so K is the function field of Y. Let R be the image of O_Y,y. Then A_i ⊆ R, and m_i ≠ 0.
2. *Principality.* The canonical Spec R → Y lifts Spec R → X, so m_i·R is principal and nonzero by 2.2(b).
3. *Minimality.* Let S ⊇ A_i be local, with m_i principal over S, and dominated by R. By 2.2(b), Spec S → X has a lift h. The composite of h with Spec R → Spec S is a lift of Spec R → X, so it is the canonical one by uniqueness. As R dominates S, h sends the closed point of Spec S to y, so O_Y,y maps into S and R ⊆ S.
4. *Converse.* Let R be a blow-up point. 2.2(b) gives a lift of Spec R; let y be the image of its closed point. Then R dominates the image of O_Y,y, which is a blow-up point by the first part, and minimality of R gives equality.
5. *Uniqueness of y.* y is a centre of R on Y, which is separated as Y → X is proper (*centres*, (b)).

**Checks.**

- *The origin of the plane.* For X = 𝔸², I = (x, y) and the realisation by A = k[x, y]: the stalks of the blow-up at the points of the chart k[x, y/x] are the local localisations of that chart, which are blow-up points of span{x, y} (*blow-up points*, Checks).
- *Off the centre.* For y ∉ f⁻¹(V(I)), the image of O_Y,y is O_f(y). The span m_i is a unit there, and O_f(y) is a blow-up point by *blow-up points* (b), applied to the chart at an element of m_i that is a unit of O_f(y).

### Examples

The projective line and the doubled line. The ideal sheaves of 0 and of {0, ∞} as markings. The blow-up of the origin of the plane read in k(x, y).

### Dependencies

6.1 uses 3.2, 5.1, the centres of LocalUniformization §0.5, and Mathlib's function field. 6.2 uses 3.2, 5.1, 6.1, the centres of LocalUniformization §0.5, Tau Ceti's stalk ideals and gluing of ideal sheaves, and Mathlib's ideal sheaves on affine schemes. 6.3 uses 2.2, 3.3, 6.1, 6.2, the centres of LocalUniformization §0.5, the blow-up points of LocalUniformization §2.6, and Tau Ceti's integrality and properness of blow-ups and their isomorphism away from the centre.

## Layer 7: Principalisation and the reduction

This layer proves the first headline theorem, GAR_k ⇒ (R)_k.

### 7.1 Principalisation, given GAR_k

Prove: let k be perfect with GAR_k. Let X be integral, separated and of finite type over k, and a ≠ 0 an ideal sheaf with O_X,x regular for every x ∉ V(a). There is an ideal sheaf I ≠ 0 with V(I) = V(a) whose blow-up f : Y → X has these properties (OAI26lib, RES/Principalization.lean: exists_principalizing_blowup):

- (I_x)ⁿ is integrally closed for every x ∈ X and every n ≥ 1;
- every O_Y,y is regular;
- (f⁻¹a)_y is monomial for every y ∈ Y.

*Needs:* 3.3, 5.6, 6.1, 6.2, 6.3; IntegralClosureOfIdealsAndReductions §1.1; SchemeAndStackFoundations §4.26 (monomial ideals along SNC); LocalUniformization §0.5 (centres); LocalUniformization §2.6 (blow-up points); IntegralClosureOfIdealsAndReductionsPartII §5.2; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`.

Route:

1. *The atlas.* Take a realisation of X (6.1) and the marking (b_i) of a (6.2).
2. *A_i is smooth off b_i.* A local localisation R of A_i with b_i a unit is O_x for some x ∈ U_i (*centres*, (c)), with x ∉ V(a) (6.2). So R is regular, hence formally smooth (3.3).
3. *The centre.* 5.6 gives a marking (m_i) resolving (b_i), with integrally closed powers. 6.2 turns it into an ideal sheaf I ≠ 0.
4. *Support.* For x ∈ U_i: x ∉ V(I) exactly when m_i is a unit for O_x, exactly when b_i is (support clause), exactly when x ∉ V(a).
5. *Powers.* I(U_i)ⁿ corresponds to (A_i ∩ A_i·m_i)ⁿ, which is integrally closed. Localisations of integrally closed ideals are integrally closed (IntegralClosureOfIdealsAndReductionsPartII §5.2), so (I_x)ⁿ is.
6. *Stalks of Y.* By 6.3, O_Y,y is isomorphic to a blow-up point R of m_i over A_i. R is formally smooth and essentially of finite type over k (*blow-up points*, (d)), so it is regular (3.3). The isomorphism carries (f⁻¹a)_y = a_f(y)·O_Y,y (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`) to the ideal of R cut by b_i, which is monomial.

**Checks.**

- *Regular X with a = O_X.* The marking of a is (A_i), and I = O_X works, with f an isomorphism.
- *The cusp.* For X = Spec k[t², t³] and a the ideal of the singular point, the conclusion holds with I = a (2.3, Checks).

### 7.2 The reduction: GAR_k implies (R)_k

Prove: for every perfect field k, GAR_k implies (R)_k (OAI26lib, RES/Supported.lean: supported_log_resolution, and the private lemmas combine_marks and integrallyClosed_of_stalk).

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.logResolutionByOneBlowup_of_gar`.

*Needs:* 2.1, 2.2, 2.3, 7.1; SchemeAndStackFoundations §4.26 (monomial ideals along SNC); Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`, `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_mul`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_pow`, `AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup`, `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian` and `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support`; Mathlib `AlgebraicGeometry.Scheme.IdealSheafData.support_comap`.

Route:

1. *Combining the marks.* Put c = a·∏_(b ∈ B) b. Then V(c) = V(a) ∪ ⋃ V(b) = V(a), and every member of {a} ∪ B divides c stalk by stalk (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_mul`). c ≠ 0 because V(c) = V(a) ≠ X.
2. *Principalisation.* 7.1 for c gives I with V(I) = V(c) = V(a) and its blow-up f : Y → X.
3. *The clauses of LR on X.*
   - U = X ∖ V(a) is nonempty, hence dense in the irreducible X.
   - U is smooth over k: its local rings are regular (Tau Ceti `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`).
   - f is proper, Y is integral, f⁻¹(U) is dense, and f is an isomorphism over U (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian`, `AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup` and `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support`, as after 2.2).
4. *Y over k.* Y is of finite type over k with regular local rings, so smooth (Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`). It is separated and quasi-compact over k as a proper scheme over the separated and quasi-compact X.
5. *Boundary.* Y ∖ f⁻¹(U) = V(f⁻¹c) (Mathlib `AlgebraicGeometry.Scheme.IdealSheafData.support_comap`). Every stalk of f⁻¹c is monomial (7.1), and the stalks of the f⁻¹b, b ∈ {a} ∪ B, divide it (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`). So *monomial ideals along SNC* (c) gives SNC(Y ∖ f⁻¹(U), {f⁻¹b}).
6. *Integral closedness.* (Iⁿ)_x = (I_x)ⁿ (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_pow`) is integrally closed for every x, so Iⁿ is integrally closed (2.1).

**Checks.**

- *B empty and X regular.* With a = O_X, c = O_X and the witness of 2.3, Checks.
- *Combining marks.* On 𝔸² with a = (x, y) and B = {(x, y²)}, V(b) = {0} = V(a), and c = (x², xy², xy, y³) has V(c) = {0}. With B = {(x)} instead, the hypothesis V(b) ⊆ V(a) fails, and c = (x², xy) has V(c) = V(x) ≠ V(a).

### Examples

The regular case, the cusp, and combining two marks on the plane.

### Dependencies

7.1 uses 3.3, 5.6, 6.1–6.3, the monomial ideals of SchemeAndStackFoundations §4.26, the centres and blow-up points of LocalUniformization §§0.5 and 2.6, the integrally closed ideals of IntegralClosureOfIdealsAndReductions §1.1, IntegralClosureOfIdealsAndReductionsPartII §5.2 and Tau Ceti's stalk ideals. 7.2 uses 2.1–2.3, 7.1, the stalk criterion of SchemeAndStackFoundations §4.26, Tau Ceti's blow-ups, Tau Ceti's comparison of regular with smooth, Tau Ceti's stalk ideals and Mathlib's support of an inverse image.

## Layer 8: Projectivity and the function-field form

H-projective and H-quasi-projective morphisms are those of *H-projective morphisms* (Lean: `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsHProjective` and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.IsHQuasiProjective`, with ℙⁿ_S the product of S with Proj ℤ[x₀, …, xₙ]).

### 8.1 The statement (R₀)_k and (R)_k ⇒ (R₀)_k

Define: *(R₀)_k* is this statement (OAI26lib, FFR/Spec.lean: Available; FFR/Instance.lean). For every integral X projective over k and every nonempty open U ⊆ X smooth over k, there are an integral scheme Y smooth over k and an H-projective, dominant f : Y → X that is an isomorphism over U. The source's Available class bundles the statements (R₀)_k over all perfect fields k of positive characteristic, in universe 0.

Prove: for every perfect field k, (R)_k implies (R₀)_k (OAI26lib, FFR/Blowup.lean: projective_of_blowup).

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.ResolutionByProjectiveModifications` and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.resolutionByProjectiveModifications_of_logResolutionByOneBlowup`.

*Needs:* 2.3; StableReduction §2.9 (H-projective morphisms); Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup` and `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`; Mathlib `AlgebraicGeometry.Scheme.IdealSheafData.vanishingIdeal`.

Route:

1. X is proper over k (*H-projective morphisms*, (a) and (c)), so separated and of finite type.
2. Put a = I(X ∖ U). V(a) = X ∖ U ≠ X, so a ≠ 0. For x ∈ U, O_X,x is regular because U is smooth over k (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`).
3. (R)_k with B = ∅ gives I with V(I) = X ∖ U and f : Y → X, the blow-up. Y is integral and smooth over k, f is proper and an isomorphism over U, and f is dominant since f(Y) ⊇ U is dense.
4. Y is projective over k (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup`), hence H-projective over Spec k (*H-projective morphisms*, (c)). So f is H-projective by *H-projective morphisms* (d).

The route uses no perfectness of k: a scheme smooth over any field has regular local rings, and the other steps hold over every field.

The source reaches step 4 through the ampleness of a twist instead: if g : Y → X is quasi-compact with X quasi-compact, L is an invertible sheaf on Y ample relative to g and M is an ample invertible sheaf on X, then L ⊗ g*M^m is ample on Y for all large m. This general statement is Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow`, whose hypotheses of relative ampleness and ampleness already force g and X to be quasi-compact. The source applies it to I·O_Y, ample relative to the blow-up, and to the pullback of O(1) along a closed immersion of X into a projective space over k, and obtains the embedding of step 4 from the resulting ample invertible sheaf on Y.

**Checks.**

- *Already smooth.* For X smooth and projective and U = X: a = I(∅) = O_X, so I = O_X, f is an isomorphism, and Y = X.
- *The cusp closed up.* For X the projective closure y²z = x³ of the cusp in ℙ²_k and U its smooth locus, a is the ideal of the cusp. I = a satisfies the conclusion of (R)_k (2.3, Checks), with Y = ℙ¹_k mapping onto X.

### 8.2 The very ample sheaf of an H-projective embedding

On ℙⁿ_S, O(1) is the pullback of the twisting sheaf O(1) of Proj ℤ[x₀, …, xₙ]. Prove: let f : X → S be H-projective and i : X → ℙⁿ_S a closed immersion over S. Then the invertible sheaf i*O(1) on X is very ample relative to f, in the sense of AlgebraicModuliForArithmeticGeometry §1.4 (Stacks Project, Definition 01VM). In the form (e) of *H-projective morphisms*, where (f, g) : X → S × Proj ℤ[x_i : i ∈ I] is a closed immersion, the pullback along (f, g) of O(1) from the factor Proj ℤ[x_i : i ∈ I] is g*O(1), and it is very ample relative to f.

*Needs:* StableReduction §2.5; StableReduction §2.9 (H-projective morphisms); AlgebraicModuliForArithmeticGeometry §§1.1 and 1.4; Mathlib `AlgebraicGeometry.IsImmersion`.

Route:

1. The projective bundle of O_S^(n+1) (AlgebraicModuliForArithmeticGeometry §1.1) is the relative Proj of its symmetric algebra O_S[x₀, …, xₙ]. Its formation commutes with the base change S → Spec ℤ and carries O(1) to O(1) (AlgebraicModuliForArithmeticGeometry §1.1; StableReduction §2.5), and over Spec ℤ it is Proj ℤ[x₀, …, xₙ] with its twisting sheaf (StableReduction §2.5, relative Proj over an affine base). So ℙⁿ_S with its O(1) is that projective bundle with its O(1), over S.
2. A closed immersion is an immersion (Mathlib `AlgebraicGeometry.IsImmersion`). So i is an immersion over S into the projective bundle of the quasi-coherent module O_S^(n+1), and i*O(1) is very ample relative to f by the definition in AlgebraicModuliForArithmeticGeometry §1.4.
3. In the form (e), for I nonempty, S × Proj ℤ[x_i : i ∈ I] is ℙ^(#I−1)_S with the O(1) pulled back from its second factor, so the pullback along (f, g) is g*O(1), and step 2 applies. For I empty, X is empty, and its only invertible sheaf is very ample relative to f through the empty immersion into ℙ⁰_S = S.

**Checks.**

- *The identity embedding.* For S = Spec k, X = ℙ¹_k and i the identity, i*O(1) = O(1), whose global sections x₀, x₁ give back i. The structure sheaf O is not very ample: a morphism over k into a projective bundle P(V) pulling O(1) back to O comes from a quotient V ⊗ O → O, whose map V → Γ(ℙ¹_k, O) = k makes the morphism constant. So properness of f alone does not give the sheaf of 8.2.
- *The sheaf depends on the embedding.* The conic i : ℙ¹_k → ℙ²_k, [s : t] ↦ [s² : st : t²], is a closed immersion over k onto x₀x₂ = x₁², and i*O(1) = O(2), the coordinates pulling back to the forms s², st and t² of degree two. Through the identity and through the conic, O(1) and O(2) are both very ample relative to ℙ¹_k → Spec k; 8.2 concerns the given immersion.
- *n = 0.* A closed immersion f : X → S is H-projective through ℙ⁰_S = S ×_ℤ Proj ℤ[x₀] = S, and i*O(1) = O_X. It is very ample relative to f, the projective bundle of O_S being S with O(1) = O_S (AlgebraicModuliForArithmeticGeometry §1.1).

### Examples

A smooth projective variety as its own model. The projective cuspidal cubic resolved by ℙ¹. The projective line, embedded by O(1) as itself and by O(2) as a conic.

### Dependencies

8.1 uses 2.3, the H-projective morphisms of StableReduction §2.9, Tau Ceti's projectivity of blow-ups and regularity of smooth schemes, and Mathlib's vanishing ideals. 8.2 uses the relative Proj of StableReduction §2.5, the H-projective morphisms of StableReduction §2.9, the projective bundles, twists and relative very ampleness of AlgebraicModuliForArithmeticGeometry §§1.1 and 1.4, and Mathlib's immersions.

## Layer 9: Consequences

Throughout, k is a perfect field. "Projective over k" is as in Conventions; projective morphisms are H-projective (*H-projective morphisms*). Statements 9.1–9.3 and 9.4(c) are made given (R₀)_k, and 9.4(a) and (b) are made given (R)_k.

Scheme-theoretic images are Mathlib's `AlgebraicGeometry.Scheme.Hom.image`. Tau Ceti states that the image of an integral scheme is integral (`AlgebraicGeometry.Scheme.Hom.isIntegral_image`), that its underlying set is the closure of the image of a reduced source (`AlgebraicGeometry.Scheme.Hom.range_imageι_of_isReduced`), and that images of quasi-compact morphisms commute with flat base change (`AlgebraicGeometry.Scheme.Hom.imagePullbackIso`, from `AlgebraicGeometry.Scheme.Hom.ker_eq_comap_of_isPullback_of_flat`). So let h : X → P be quasi-compact with h = q∘h′, where q : P′ → P is a flat monomorphism and h′ is a closed immersion. The base change of h along the monomorphism q is h′, whose image is X, so the image Z of h has Z ×_P P′ = X. This is cited below as *images along flat monomorphisms*.

### 9.1 Resolution over the regular locus and through flat monomorphisms

Prove, given (R₀)_k (OAI26lib, FFR/Projective.lean: projective, preserving):

- (a) For X integral and projective over k, there are Y integral and smooth over k and f : Y → X H-projective and dominant, an isomorphism over an open U ⊆ X that contains every point with a regular local ring.
- (b) Let Z be integral and projective over k and j : X → Z a flat monomorphism with every O_X,x regular. There are Y integral and smooth over k, f : Y → Z H-projective, and i : X → Y with (i, id_X, f, j) a cartesian square.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.exists_resolution_isIso_over_regular_points` for (a) and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.exists_resolution_of_flat_mono` for (b).

*Needs:* 8.1; SchemeAndStackFoundations §0.32 (flat monomorphisms); StableReduction §2.9 (H-projective morphisms); Tau Ceti `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`; Mathlib `AlgebraicGeometry.Scheme.Hom.smoothLocus`.

Route:

1. (a) Let U be the smooth locus of X → Spec k (Mathlib `AlgebraicGeometry.Scheme.Hom.smoothLocus`), an open set. It contains every point with a regular local ring (Tau Ceti `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`), in particular the generic point, whose local ring is a field. Apply (R₀)_k to U.
2. (b) Take f from (a) for Z. The local rings of Z at the points j(x) are those of X (*flat monomorphisms*), so j lands in the regular points of Z, hence in U, over which f is an isomorphism. So j factors through f⁻¹(U) ⊆ Y as i, and Y ×_Z X = f⁻¹(U) ×_U X = X.

**Checks.**

- *Smooth X.* For X smooth and projective, U = X, so f is an isomorphism.
- *The regular locus.* With j the inclusion of the regular locus of Z, i is an open immersion onto the part of f⁻¹(U) above it.

### 9.2 Relative forms

Prove, given (R₀)_k (OAI26lib, FFR/Relative.lean: projective_closure, relative_modification, relative_model, smooth_model; FFR/Curve.lean: curve_model):

- (a) Let B be projective over k, g : S → B a flat, quasi-compact monomorphism, X integral with every local ring regular, and f : X → S H-projective. There are Y integral and smooth over k, p : Y → B H-projective, and i : X → Y with (i, f, p, g) a cartesian square.
- (b) In particular, let S = Spec K for a field K, with g : Spec K → B a flat, quasi-compact monomorphism. Then every X integral, H-projective and smooth over K is the fibre over g of some Y integral and smooth over k, H-projective over B.
- (c) *Models over a curve.* Let B be smooth, H-projective and geometrically connected over k, of dimension 1, η : Spec K → B a flat monomorphism from the spectrum of a field, and X smooth, H-projective and geometrically connected over K. There are Y integral, smooth and geometrically connected over k with dim Y = 1 + dim X, p : Y → B H-projective, flat and surjective, and i : X → Y with (i, X → Spec K, p, η) a cartesian square. Dimensions are Krull dimensions of the underlying spaces.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.exists_relative_model` for (a) and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.exists_curve_model` for (c).

*Needs:* 9.1; SchemeAndStackFoundations §§0.8 and 4.9; SchemeAndStackFoundations §0.32 (flat monomorphisms); StableReduction §2.9 (H-projective morphisms); Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `AlgebraicGeometry.Scheme.Hom.isIntegral_image`, `AlgebraicGeometry.Scheme.Hom.imagePullbackIso`, `TauCeti.AlgebraicGeometry.isIntegral_of_connected_of_isRegularLocalRing_stalk`, `AlgebraicGeometry.Scheme.appTop_bijective_of_geometricallyReduced_of_geometricallyConnected`, `TauCeti.AlgebraicGeometry.topologicalKrullDim_closure_singleton_eq_toNat_trdeg_residueField` and `TauCeti.AlgebraicGeometry.trdeg_residueField_eq_add_of_over`; Mathlib `AlgebraicGeometry.Scheme.Hom.image`, `AlgebraicGeometry.GeometricallyConnected.iff_geometricallyConnected_fiber`, `AlgebraicGeometry.GeometricallyConnected.comp`, `AlgebraicGeometry.UniversallyOpen.of_flat`, `IsDiscreteValuationRing.TFAE` and `MaximalSpectrum.iInf_localization_eq_bot`.

Route:

1. (a) Let X → ℙⁿ_S be a closed immersion over S. The map ℙⁿ_S → ℙⁿ_B is a base change of g, so it is a flat, quasi-compact monomorphism. Let Z be the scheme-theoretic image of X → ℙⁿ_B.
2. Z is integral (Tau Ceti `AlgebraicGeometry.Scheme.Hom.isIntegral_image`) and H-projective over B, hence projective over k (*H-projective morphisms*, (b) and (c)). Z ×_B S = Z ×_(ℙⁿ_B) ℙⁿ_S = X (*images along flat monomorphisms*), so X → Z is a base change of g, a flat monomorphism.
3. 9.1(b) for Z and X → Z gives Y → Z, and p = Y → Z → B is H-projective (*H-projective morphisms*, (b)). The two cartesian squares paste.
4. (b) A scheme smooth over a field has regular local rings (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`).
5. (c) *The base and the fibre.* B and X are connected, being geometrically connected, and have regular local rings, being smooth over fields, so they are integral (Tau Ceti `TauCeti.AlgebraicGeometry.isIntegral_of_connected_of_isRegularLocalRing_stalk`). The local ring of B at the image of η is K (*flat monomorphisms*), a field, so that image is the generic point of B and K is the function field of B. Hence K has transcendence degree dim B = 1 over k (Tau Ceti `TauCeti.AlgebraicGeometry.topologicalKrullDim_closure_singleton_eq_toNat_trdeg_residueField` at the generic point).
6. *The model.* B is projective over k (*H-projective morphisms*, (c)), η is quasi-compact as Spec K is quasi-compact and B separated, and X has regular local rings. So (a), with S = Spec K and g = η, gives Y integral and smooth over k, p : Y → B H-projective and i with (i, X → Spec K, p, η) cartesian: X is the generic fibre of p.
7. *Flat and surjective.* X is nonempty, so the generic point of B lies in p(Y), which is closed since p is proper (*H-projective morphisms*, (a)). So p is surjective. B is integral, Noetherian, regular and of dimension one, hence a Dedekind scheme, and the integral Y dominates it, so p is flat (SchemeAndStackFoundations §0.8, flatness over Dedekind bases).
8. *p_*O_Y = O_B.* X is proper, smooth and geometrically connected over K, so Γ(X, O_X) = K (Tau Ceti `AlgebraicGeometry.Scheme.appTop_bijective_of_geometricallyReduced_of_geometricallyConnected`). Let V ⊆ B be a nonempty affine open with ring A and h ∈ Γ(p⁻¹V, O_Y). X lies in p⁻¹(V), and the restriction of h to X is an element of K, which is the germ of h at the generic point of Y, read in the function field of Y. At a closed point b ∈ V the local ring O_B,b is regular of dimension one, hence a valuation ring of K (Mathlib `IsDiscreteValuationRing.TFAE`). Choose y over b. If h ∉ O_B,b, then h⁻¹ lies in the maximal ideal of O_B,b, hence in that of O_Y,y, since O_B,b → O_Y,y is local; but h ∈ O_Y,y, so 1 = h·h⁻¹ would lie in that maximal ideal. So h lies in the localisation of A at every maximal ideal, hence in A (Mathlib `MaximalSpectrum.iInf_localization_eq_bot`), and Γ(p⁻¹V, O_Y) = A.
9. *Geometric connectedness.* By Zariski's connectedness theorem for the proper p between Noetherian schemes (SchemeAndStackFoundations §4.9), the fibres of p are geometrically connected, so p is geometrically connected (Mathlib `AlgebraicGeometry.GeometricallyConnected.iff_geometricallyConnected_fiber`). p is flat and of finite presentation and the structure map of B is smooth, so both are universally open (Mathlib `AlgebraicGeometry.UniversallyOpen.of_flat`), and Y is geometrically connected over k (Mathlib `AlgebraicGeometry.GeometricallyConnected.comp`).
10. *Dimension.* p maps the generic point of Y to that of B, so it lies in X, as the generic point of X, with one residue field F, the function field of Y. Then dim Y = trdeg_k F and dim X = trdeg_K F (Tau Ceti `TauCeti.AlgebraicGeometry.topologicalKrullDim_closure_singleton_eq_toNat_trdeg_residueField`), and trdeg_k F = trdeg_k K + trdeg_K F (Tau Ceti `TauCeti.AlgebraicGeometry.trdeg_residueField_eq_add_of_over`), with trdeg_k K = 1 by step 5.

**Checks.**

- *Trivial base change.* For S = B and g the identity, Z = X. If X is moreover smooth over k, Y = X works.
- *Flatness is needed for images.* For h the inclusion of 𝔸¹ ∖ {0} in 𝔸¹ and q the origin Spec k → 𝔸¹, a monomorphism that is not flat, the image of h is 𝔸¹. Its base change along q is a point, while the base change of h is empty, with empty image.
- *A product over the line.* In (c), let B = ℙ¹_k, η its generic point with K = k(t), and X = ℙ¹_K. Then Y = ℙ¹_k × ℙ¹_k with p the first projection is a witness: p is flat and surjective, Y is geometrically connected, and dim Y = 2 = 1 + 1. For X = Spec K, Y = B and p the identity, with dim B = 1 = 1 + 0.
- *The base must be a curve.* For B = Spec k, a flat monomorphism Spec K → Spec k is an isomorphism (*flat monomorphisms*), so the cartesian square forces Y ≅ X and dim Y = dim X, never 1 + dim X. This is why (c) asks dim B = 1.
- *X must be geometrically connected.* Let k = 𝔽_p, B = ℙ¹_k, K = k(t) and X = Spec 𝔽_(p²)(t), finite étale over K, so smooth and H-projective, but not geometrically connected. If Y is integral, smooth and proper over k with generic fibre X, the elements of 𝔽_(p²) ⊆ k(Y) are integral over k, so they lie in every local ring of the normal Y and in Γ(Y, O_Y). Then Γ(Y ×_k 𝔽_(p²), O) contains 𝔽_(p²) ⊗_k 𝔽_(p²) ≅ 𝔽_(p²) × 𝔽_(p²), which has a nontrivial idempotent, so Y is not geometrically connected over k.

### 9.3 Models of fields and lifting of valuation-ring points

Prove, given (R₀)_k (OAI26lib, FFR/Field.lean: compactify, projective_field_model, field_model; FFR/Compactify.lean: lift_valuation):

- (a) For a field K essentially of finite type over k, there are X integral, projective and smooth over k and a flat monomorphism Spec K → X over k.
- (b) Let X be H-quasi-projective over k, R a valuation ring and v : Spec R → X. There are Y smooth over k, f : Y → X H-projective, and w : Spec R → Y with f∘w = v.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.exists_projective_smooth_model` for (a) and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.exists_lift_of_valuationRing` for (b).

*Needs:* 9.1; StableReduction §2.9 (H-projective morphisms); Tau Ceti `AlgebraicGeometry.Scheme.Hom.isIntegral_image`, `AlgebraicGeometry.Scheme.Hom.imagePullbackIso` and `AlgebraicGeometry.Scheme.Hom.isDominant_toImage_of_isReduced`; Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion` and `AlgebraicGeometry.Scheme.Hom.image`.

Route:

1. (a) K is a localisation of a finitely generated k-subalgebra A ⊆ K, and K is the fraction field of A. Spec A is closed in some 𝔸ⁿ_k ⊆ ℙⁿ_k. Its scheme-theoretic image X̄ in ℙⁿ_k is integral (Tau Ceti `AlgebraicGeometry.Scheme.Hom.isIntegral_image`) and projective over k, and Spec A = X̄ ∩ 𝔸ⁿ_k is open in X̄ (*images along flat monomorphisms*, for the open immersion 𝔸ⁿ_k → ℙⁿ_k).
2. Spec K → Spec A is a flat monomorphism, a localisation, so Spec K → X̄ is one too, and Spec K is regular. 9.1(b) gives Y → X̄ and i : Spec K → Y. Here i is a base change of Spec K → X̄, so a flat monomorphism, and Y is projective over k (*H-projective morphisms*, (b) and (c)).
3. (b) Let Z′ ⊆ X be the scheme-theoretic image of v, which is integral (Tau Ceti `AlgebraicGeometry.Scheme.Hom.isIntegral_image`), and Z its closure in ℙⁿ_k. Z is integral and projective over k, and Z′ is open in Z.
4. 9.1(a) gives g : Y → Z, an isomorphism over an open containing the generic point of Z, which is the image of the generic point of Spec R (Tau Ceti `AlgebraicGeometry.Scheme.Hom.isDominant_toImage_of_isReduced`). So Spec Frac(R) → Z lifts to Y. The valuative criterion for the proper g (Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`) extends the lift to w : Spec R → Y over Z.
5. Put Y′ = g⁻¹(Z′), open in Y and so smooth over k; w lands in Y′. Then f : Y′ → Z′ → X is H-projective, as a base change of g followed by a closed immersion (*H-projective morphisms*, (b)).

**Checks.**

- *K = k.* X = Spec k = ℙ⁰_k, with the identity of Spec k.
- *The cusp.* For X the cusp y² = x³ in 𝔸²_k, R = k[[t]] and v given by x = t², y = t³: the normalisation f : 𝔸¹ → X, t ↦ (t², t³), with w given by t ↦ t, is a witness. f is finite, hence proper, and 𝔸¹ ↪ X × ℙ¹ through (f, [1 : t]) is an immersion; being proper, it is a closed immersion, so f is H-projective.

### 9.4 Compactification and Jannsen's hypothesis

Define (after Jan16, Definition 4.18, arXiv v2, pp. 39–40) *(RS)_k* as the conjunction of the following:

- *(RS1)_k:* every integral scheme X proper over k has a proper birational morphism X̃ → X with X̃ smooth over k.
- *(RS2)_k:* every affine scheme U smooth and of finite type over k has an open immersion U → X over k into a scheme X smooth and projective over k, such that X ∖ U is a strict normal crossings support (Tau Ceti `AlgebraicGeometry.Scheme.IsSNCSupport`).

Prove, given (R)_k (OAI26lib, FFR/Compactify.lean: smooth_compactify, which compactifies without the boundary clause):

- (a) *Compactification.* Every X integral, smooth and H-quasi-projective over k has a dense open immersion X → Y over k, with Y integral, smooth and projective over k and SNC(Y ∖ X, ∅). In particular Y ∖ X is a strict normal crossings support (*monomial ideals along SNC*, (b)).
- (b) (RS1)_k and (RS2)_k hold.

Prove, given (R₀)_k (OAI26lib, FFR/Compactify.lean: smooth_compactify):

- (c) *Compactification without a boundary condition.* Every X integral, smooth and H-quasi-projective over k has a dense open immersion X → Y over k, with Y integral, smooth and projective over k. Where (R)_k holds, (a) gives it too.

*Lean:* `TauCetiRoadmap.ResolutionInPositiveCharacteristic.exists_snc_compactification` for (a), `TauCetiRoadmap.ResolutionInPositiveCharacteristic.ResolutionHypothesis` with `TauCetiRoadmap.ResolutionInPositiveCharacteristic.resolutionHypothesis_of_logResolutionByOneBlowup` for (b), and `TauCetiRoadmap.ResolutionInPositiveCharacteristic.exists_smooth_compactification` for (c); birational means an isomorphism over a dense open whose preimage is dense.

*Needs:* 2.3, 9.1; SchemeAndStackFoundations §4.26 (monomial ideals along SNC); StableReduction §2.9 (H-projective morphisms); Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup`, `AlgebraicGeometry.Scheme.IsProjectiveOver.sigma`, `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`, `AlgebraicGeometry.Scheme.Hom.isIntegral_image`, `AlgebraicGeometry.Scheme.Hom.range_imageι_of_isReduced` and `AlgebraicGeometry.Scheme.Hom.imagePullbackIso`; Mathlib `AlgebraicGeometry.Scheme.Hom.image`.

Route:

1. (a) Let X → ℙⁿ_k be a quasi-compact immersion, a closed immersion into an open V ⊆ ℙⁿ_k, and let X̄ be the scheme-theoretic image of X in ℙⁿ_k. X̄ is integral (Tau Ceti `AlgebraicGeometry.Scheme.Hom.isIntegral_image`) and projective over k. The open immersion V → ℙⁿ_k is a flat monomorphism, so X̄ ×_(ℙⁿ_k) V = X (*images along flat monomorphisms*): X is open in X̄, and dense, since X̄ is the closure of its image (Tau Ceti `AlgebraicGeometry.Scheme.Hom.range_imageι_of_isReduced`).
2. Put a = I(X̄ ∖ X), which is nonzero. X is smooth, so O_X̄,x is regular for x ∈ X (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`).
3. (R)_k with B = ∅ gives the blow-up f : Y → X̄. Y is integral and smooth, f is an isomorphism over X, and SNC(Y ∖ f⁻¹(X), {f⁻¹a}) holds, hence SNC(Y ∖ f⁻¹(X), ∅). Y is projective over k (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup`).
4. (RS1). The non-regular points of X form a closed set: the complement of the smooth locus (Tau Ceti `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk` and the regularity of smooth schemes). Its vanishing ideal a is nonzero, since the generic point is regular. (R)_k with B = ∅ gives a proper blow-up from a smooth integral X̃ that is an isomorphism over a dense open, hence birational.
5. (RS2). U is Noetherian with regular, hence domain, local rings. So it is the disjoint union of finitely many integral open and closed affine pieces U_i, each closed in some 𝔸ⁿ_k ⊆ ℙⁿ_k, hence H-quasi-projective.
6. (a) gives compactifications Y_i. Their disjoint union is projective over k (Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver.sigma`) and smooth. The condition SNC(D, ∅) is local, so it holds for the union of the boundaries, which is a strict normal crossings support by *monomial ideals along SNC* (b).
7. *Jannsen's wording.* On a scheme smooth over the perfect k, regular closed subschemes are smooth. A ν-fold intersection of components is cut out locally by ν parameters, so it is smooth of codimension ν. That is the condition for simple normal crossings that Jan16 recalls at the start of its §2 (p. 14 of arXiv v2) and uses in Definition 4.18.
8. (c) Step 1 gives X̄, integral and projective over k, with X a dense open subscheme. The open immersion j : X → X̄ is a flat monomorphism, and X has regular local rings (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`). 9.1(b) for X̄ and j gives Y integral and smooth over k, f : Y → X̄ H-projective and i : X → Y with (i, id_X, f, j) cartesian. Then i is a base change of j, so an open immersion, and its image is nonempty in the integral Y, so dense. Y is projective over k (*H-projective morphisms*, (b) and (c)), and i followed by Y → Spec k is j followed by X̄ → Spec k, the structure map of X.

**Checks.**

- *Already projective.* For X projective in (a), X̄ = X and a = O_X, so Y = X with empty boundary.
- *(RS1) for regular X.* The non-regular set is empty, a = O_X, and X̃ = X.
- *(RS2) for the line and the torus.* For U = 𝔸¹, X = ℙ¹ with boundary {∞}, one regular point of codimension one. For U = 𝔸¹ ∖ {0}, the boundary is {0, ∞}.
- *(c) for the line.* For X = 𝔸¹, X̄ = ℙ¹ is already smooth, and Y = ℙ¹ with its dense open immersion of 𝔸¹ is a witness. (c) asks for no condition on the boundary {∞}, and its premise (R₀)_k is the weaker one (8.1).

### Examples

The punctured line over the origin, where images do not commute with a base change that is not flat. The product of two projective lines as a model over a curve, and a constant field extension, which has no geometrically connected model. The cusp and its normalisation, as a model and as a lift of a valuation-ring point. The line and the torus compactified.

### Dependencies

All four sections use the H-projective morphisms of StableReduction §2.9. 9.1 uses 8.1, the flat monomorphisms of SchemeAndStackFoundations §0.32, Tau Ceti's comparison of regular with smooth and Mathlib's smooth locus. 9.2 uses 9.1, Tau Ceti's scheme-theoretic images and regularity of smooth schemes, and for (c) the flat monomorphisms of SchemeAndStackFoundations §0.32, flatness over Dedekind bases and Zariski's connectedness theorem from SchemeAndStackFoundations §§0.8 and 4.9, Tau Ceti's integrality of connected regular schemes, global functions of geometrically connected proper schemes and dimension through transcendence degrees, and Mathlib's geometric connectedness, universal openness of flat morphisms, discrete valuation rings and intersections of localisations. 9.3 uses 9.1, Tau Ceti's scheme-theoretic images and Mathlib's valuative criterion. 9.4 uses 2.3, 9.1 for (c), the strict normal crossings comparison of SchemeAndStackFoundations §4.26, Tau Ceti's scheme-theoretic images, projectivity of blow-ups, projectivity of coproducts and comparison of regular with smooth.

## Downstream consumers

- *A planned Part II of this roadmap*, ResolutionInPositiveCharacteristicPartII, would have the route to GAR_k for perfect fields of positive characteristic as its subject, in the language of Layers 3 and 4; no roadmap of the library proves GAR_k. Over a perfect field k for which GAR_k is proved, 7.2, 8.1 and Layer 9 give (R)_k, (R₀)_k and the consequences with no further hypothesis.
- *Roadmaps that could cite this one.* LogicAndDefinabilityInNumberTheoryPartII takes RS(𝔽₂) as a hypothesis in its Conventions; that hypothesis is (RS)_k of 9.4 at k = 𝔽₂, which follows from (R)_𝔽₂.
- *DivisorClassesOnSurfacesOverFiniteFields*, a planned roadmap, would record a resolution statement (R) and its weaker form (R₀), inputs of the formal route to its function-field statement. Its (R), as filed, is (R)_k of 2.3 over the perfect fields of positive characteristic, clause by clause: its centre with prescribed support is the ideal sheaf I with V(I) = V(a); its blow-up is a blow-up of I in Rees-chart form (2.2, which identifies it with Tau Ceti's blow-up); its marked log resolution is LR(π, X ∖ V(a), {a} ∪ B, f) with the condition SNC of 2.3, a marked ideal sheaf J being carried to f⁻¹J; its integrally closed powers are the clause of 2.3 that every Iⁿ, n ≥ 1, is integrally closed in the sense of 2.1; and like 2.3 it bounds no dimension. Its (R₀), as filed, is (R₀)_k of 8.1, and its implication from (R) to (R₀) has the route of 8.1. So, given GAR_k, it could take (R) from 7.2, (R₀) from 8.1 and the consequences of (R₀) from Layer 9.

## Scope and ownership

This roadmap owns:

- the descent of monomial ideals along local retractions (Layer 1);
- integrally closed ideal sheaves, blow-ups in Rees-chart form with their lifting criterion, log resolutions and the statement (R)_k (Layer 2);
- spans, localisations, domination, smoothness off a subspace and resolving, inside a field (Layer 3);
- gradings, finite homogeneous spans and the statement GAR_k (Layer 4);
- birational atlases, markings, total-coordinate systems, envelopes and centres, lifts and descent, and resolving markings given GAR_k (Layer 5);
- realisations of integral separated schemes, ideal sheaves as markings, and stalks of blow-ups as blow-up points (Layer 6);
- principalisation given GAR_k and the implication GAR_k ⇒ (R)_k (Layer 7);
- the statement (R₀)_k and the implication (R)_k ⇒ (R₀)_k, and the relative very ampleness of the sheaf an H-projective embedding pulls back from O(1) (Layer 8);
- the consequences of (R₀)_k and (R)_k, with (RS)_k (Layer 9).

Supplier sections that state this roadmap's general inputs, summarised under Exact supplier contracts (below):

- SchemeAndStackFoundations §0.32, at the end of Layer 0: flat monomorphisms induce isomorphisms of local rings;
- SchemeAndStackFoundations §4.26, at the end of Layer 4: ideal sheaves monomial along a strict normal crossings support;
- LocalUniformization §0.5, at the end of Layer 0: centres of local subrings on integral schemes;
- LocalUniformization §2.6, at the end of Layer 2: points of the blow-up of a submodule of a field;
- IntegralClosureOfIdealsAndReductionsPartII §§6.8 and 6.9, at the end of Layer 6: multi-Rees algebras of fractional modules, and stable large powers with normal charts;
- IntegralClosureOfIdealsAndReductionsPartII §10.4, at the end of Layer 10: colons by finitely generated fractional modules;
- StableReduction §2.9, at the end of Layer 2: H-projective and H-quasi-projective morphisms.

Stated elsewhere and used here, not restated:

- AlgebraicModuliForArithmeticGeometry: projective bundles of quasi-coherent modules with their twists (§1.1) and relative very ampleness (§1.4). 8.2 compares that notion with the H-projective morphisms of StableReduction §2.9; the comparison stands here, not in StableReduction §2.9, because AlgebraicModuliForArithmeticGeometry builds on StableReduction Layer 2.
- IntegralClosureOfIdealsAndReductions: the integral closure of an ideal (§1.1).
- IntegralClosureOfIdealsAndReductionsPartII: integral closure and localisation (§5.2).
- SchemeAndStackFoundations: flatness over Dedekind bases (§0.8) and Zariski's connectedness theorem (§4.9).
- Tau Ceti: the stalks of powers of an ideal sheaf; the integrality and properness of a blow-up and its isomorphism off the centre; gluing of ideal sheaves on an open cover; strict normal crossings data; the integrality of scheme-theoretic images and their flat base change; the integrality of connected regular schemes, the global functions of geometrically connected proper schemes, dimension through transcendence degrees, and the ampleness of twists of relatively ample invertible sheaves.

Not in this roadmap:

- GAR_k itself, the subject of a Part II of this roadmap. No roadmap cited here proves GAR_k, so every statement here that uses it is an implication.
- unconditional resolution in characteristic zero, which is ResolutionOfSingularitiesCharacteristicZero's and WeightedResolutionCharacteristicZero's;
- non-integral schemes, non-perfect fields, regular centres, sequences of blow-ups, functoriality and strict transforms.

Where the characteristic enters. No section here uses the characteristic. Perfectness enters through 3.3 (regular and formally smooth local algebras) and through the smoothness of regular schemes in 7.2, 9.1 and 9.4. The factoriality used in 1.1, 5.2 and 5.6 is that of all regular local rings. The source states each link in prime characteristic only. It proves the factoriality it needs by flatness of Frobenius, and it hands the characteristic to GAR_k. So GAR_k over a perfect field of any characteristic gives (R)_k over that field. No section bounds the dimension.

Nearby objects.

- ResolutionOfSingularitiesCharacteristicZero resolves in characteristic zero by a sequence of blow-ups in smooth centres (ResolutionOfSingularitiesCharacteristicZero §5.1). An invariant chooses the centres, and canonicity glues them (ResolutionOfSingularitiesCharacteristicZero §5.5). ResolutionOfSingularitiesCharacteristicZero §6.2 compactifies with simple normal crossings boundary in characteristic zero, through the projective closure of ResolutionOfSingularitiesCharacteristicZero §6.1; 9.4(a) is the same statement given (R)_k, with the projective closure obtained from Tau Ceti's scheme-theoretic images. ResolutionOfSingularitiesCharacteristicZero §7.15 also has a form with one blow-up: on a regular Noetherian quasi-excellent ℚ-scheme, one blow-up whose centre avoids the locus where the pair is already strictly monomial makes the ideal invertible and étale-locally a monomial in a regular system of parameters. (R)_k prescribes the support V(a) of its centre and asks for a Zariski-local monomial form, along a strict normal crossings divisor, and for integrally closed powers of the centre.
- Here, too, there is one blow-up, but no invariant and no canonical local procedure. Agreement on overlaps comes from a graded algebra contained in every multi-Rees chart, which recovers each chart after inverting its distinguished variable (Layer 5). The blow-up is described by its local rings in the function field (6.3).
- LocalUniformization is local along valuations; its blow-ups are the local blow-ups at a valuation, while *blow-up points* describes all points of a blow-up inside K.
- The published resolution theorems in positive characteristic, for surfaces and threefolds, are AdicCoefficientsAndComparisonsPartII §§0.11 and 0.12 and LogicAndDefinabilityInNumberTheoryPartII §1.3b. They bound the dimension. (R)_k bounds none; in higher dimension the library takes resolution in positive characteristic only as a hypothesis, as LogicAndDefinabilityInNumberTheoryPartII does with RS(𝔽₂) in its Conventions.
- SchemeAndStackFoundations §4.19 states de Jong's alterations, which are not birational.

Comparison with the source. OAI26lib, an unrefereed, machine-written Lean library on whose build nothing here relies, contains closed terms for GAR_k in positive characteristic and, from it, for (R)_k, (R₀)_k and the consequences. Nothing in this roadmap rests on those terms. Its theorems are implications, and their routes are written here. The differences from the source are these:

- (R)_k is stated with Tau Ceti's blow-ups, and 2.2 identifies them with the source's.
- Projectivity of the modification comes from Tau Ceti's projectivity of blow-ups and from *H-projective morphisms* (d). The source uses relative ampleness of a twist instead, the statement of Tau Ceti cited after the route of 8.1.
- The monomial descent of 1.1, used in 5.5, is an exponent count: ψ = ε∘φ permutes the prime factors xᵢ up to units because the exponents of the monomial generator are preserved. The source shows, by induction on divisibility, that a prime factor of an element fixed by the idempotent local endomorphism ψ is fixed up to a unit, and then transfers the independence in the cotangent space.
- The compactification 9.4(a) carries the boundary condition, which the source omits; 9.4(c) is the source's form.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme.IdealSheafData` with products and powers, `AlgebraicGeometry.Scheme.IdealSheafData.support`, `AlgebraicGeometry.Scheme.IdealSheafData.comap`, `AlgebraicGeometry.Scheme.IdealSheafData.vanishingIdeal`, `AlgebraicGeometry.Scheme.IdealSheafData.support_comap` and `AlgebraicGeometry.Scheme.IdealSheafData.equivOfIsAffine` (`Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean`, `Mathlib/AlgebraicGeometry/IdealSheaf/Functorial.lean`): ideal sheaves, their supports and inverse images, and ideal sheaves on an affine scheme (Layers 2, 6, 7, 8).
- `AlgebraicGeometry.Scheme.Hom.image` (`Mathlib/AlgebraicGeometry/IdealSheaf/Subscheme.lean`): the scheme-theoretic image (Layer 9).
- `AlgebraicGeometry.IsImmersion` (`Mathlib/AlgebraicGeometry/Morphisms/Immersion.lean`): immersions, of which closed immersions are a case (8.2).
- `AlgebraicGeometry.Scheme.functionField` (`Mathlib/AlgebraicGeometry/FunctionField.lean`): the function field (Layer 6).
- `AlgebraicGeometry.IsProper.eq_valuativeCriterion` (`Mathlib/AlgebraicGeometry/ValuativeCriterion.lean`): the valuative criterion of properness (9.3).
- `AlgebraicGeometry.Scheme.Hom.smoothLocus` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`): the smooth locus, open (2.3, 9.1).
- `Algebra.FormallySmooth`, `Algebra.instFormallySmoothMvPolynomial`, `Algebra.FormallySmooth.of_split`, `Algebra.FormallySmooth.of_perfectField`, `Algebra.FormallySmooth.of_isLocalization` and `Algebra.FormallySmooth.comp` (`Mathlib/RingTheory/Smooth/`): formal smoothness of polynomial rings, of retracts, of field extensions of a perfect field, of localisations and of composites (3.3, 5.3, 5.5).
- `IsRegularLocalRing`, `Ideal.toCotangent` and `IsIntegrallyClosed.of_localization_maximal`: regular local rings, cotangent spaces and the local criterion for integral closedness (Layers 1, 5).
- `reesAlgebra` (`Mathlib/RingTheory/ReesAlgebra.lean`): the Rees algebra (2.2).
- `Submodule.mem_div_iff_forall_mul_mem` (`Mathlib/Algebra/Algebra/Operations.lean`): the colon (M : N) as the division M / N of submodules (Conventions, 5.2).
- `MvPolynomial`, `DirectSum.Decomposition`, `Subalgebra`, `Submodule.span`, `LocalSubring`, `PerfectField`: polynomial rings, gradings, subalgebras and spans of a field, local subrings and their domination order, and perfect fields (Layers 3, 4).
- For the companion Lean file: `MvPolynomial.gradedAlgebra`, `CategoryTheory.IsPullback`, `Algebra.EssFiniteType` and `ValuationRing` (Layers 8, 9).
- `AlgebraicGeometry.GeometricallyConnected`, `AlgebraicGeometry.GeometricallyConnected.iff_geometricallyConnected_fiber` and `AlgebraicGeometry.GeometricallyConnected.comp` (`Mathlib/AlgebraicGeometry/Geometrically/Connected.lean`), `AlgebraicGeometry.UniversallyOpen.of_flat` (`Mathlib/AlgebraicGeometry/Morphisms/UniversallyOpen.lean`) and `topologicalKrullDim`: geometric connectedness, read on fibres and composed along universally open morphisms, the universal openness of flat morphisms locally of finite presentation, and the dimension of a space (9.2).
- `IsDiscreteValuationRing.TFAE` (`Mathlib/RingTheory/DiscreteValuationRing/TFAE.lean`) and `MaximalSpectrum.iInf_localization_eq_bot` (`Mathlib/RingTheory/Spectrum/Maximal/Localization.lean`): a Noetherian local domain with one-dimensional cotangent space is a valuation ring, and a domain is the intersection of its localisations at maximal ideals (9.2).

### From Tau Ceti

- Blow-ups: `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase`, `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart`, `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`, `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`, `AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup`, `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian`, `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support` and `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup` (`TauCeti/AlgebraicGeometry/Blowup/`): the blow-up, its Rees charts and universal property, integrality, properness, the isomorphism off the centre, and projectivity over a ring (2.2, 6.3, 7.2, 8.1, 9.4).
- Rees grading: `reesAlgebra.grade` (`TauCeti/RingTheory/ReesAlgebra/Grading.lean`) and `AlgebraicGeometry.Proj.toSpecCoeff` (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/Basic.lean`): the grading of the Rees algebra by degree and the projection of its Proj (2.2).
- Stalk ideals: `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_mul`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_pow`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`, `AlgebraicGeometry.Scheme.IdealSheafData.le_iff_forall_stalkIdeal_le` and `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_bot_iff` (`TauCeti/AlgebraicGeometry/IdealSheaf/Stalk.lean`) (Layers 2, 6, 7).
- Gluing: `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comap_ι_eq` (`TauCeti/AlgebraicGeometry/IdealSheaf/Gluing.lean`): compatible ideal sheaves on an open cover glue uniquely (6.2).
- Scheme-theoretic images: `AlgebraicGeometry.Scheme.Hom.isIntegral_image`, `AlgebraicGeometry.Scheme.Hom.range_imageι_of_isReduced`, `AlgebraicGeometry.Scheme.Hom.isDominant_toImage_of_isReduced`, `AlgebraicGeometry.Scheme.Hom.ker_eq_comap_of_isPullback_of_flat` and `AlgebraicGeometry.Scheme.Hom.imagePullbackIso` (`TauCeti/AlgebraicGeometry/SchemeTheoreticImage/Basic.lean`, `TauCeti/AlgebraicGeometry/SchemeTheoreticImage/FlatBaseChange.lean`): the image of an integral scheme is integral with dense image of the source, and images of quasi-compact morphisms commute with flat base change (Layer 9).
- Normal crossings: `AlgebraicGeometry.Scheme.SNCData`, `AlgebraicGeometry.Scheme.SNCData.IsTransverse` (`TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`) and `AlgebraicGeometry.Scheme.IsSNCSupport` (`TauCeti/AlgebraicGeometry/NormalCrossings/Support.lean`): strict normal crossings data, transversality and strict normal crossings supports (2.3, 9.4).
- Regular schemes and regular local rings: `TauCeti.AlgebraicGeometry.IsRegular` (`TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`) and `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` (`TauCeti/RingTheory/RegularLocalRing/`) (Conventions, 1.1, 5.2, 5.6).
- Regular and smooth: `TauCeti.formallySmooth_of_isRegularLocalRing`, `TauCeti.IsRegularLocalRing.of_formallySmooth`, `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk` and `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk` (`TauCeti/RingTheory/`, `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`) (3.3, 7.2, 8.1, Layer 9).
- Projectivity: `TauCeti.AlgebraicGeometry.IsProjective`, `AlgebraicGeometry.Scheme.IsProjectiveOver` and `AlgebraicGeometry.Scheme.IsProjectiveOver.sigma` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`, `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/`) (Conventions, 8.1, 9.4).
- Ampleness of twists: `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.eventually_isAmple_mul_pullback_pow` (`TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`): for a line-bundle class relatively ample for g : Y → X and an ample class on X, the product with the pullback of a large power of the second is ample (8.1, the source's route).
- Models over a curve: `TauCeti.AlgebraicGeometry.isIntegral_of_connected_of_isRegularLocalRing_stalk` (`TauCeti/AlgebraicGeometry/IrreducibleOfConnectedDomainStalk.lean`), `AlgebraicGeometry.Scheme.appTop_bijective_of_geometricallyReduced_of_geometricallyConnected` (`TauCeti/AlgebraicGeometry/Geometrically/GlobalSections.lean`), `TauCeti.AlgebraicGeometry.topologicalKrullDim_closure_singleton_eq_toNat_trdeg_residueField` and `TauCeti.AlgebraicGeometry.trdeg_residueField_eq_add_of_over` (`TauCeti/AlgebraicGeometry/Scheme/LocalDimension.lean`): a connected locally Noetherian scheme with regular local rings is integral; a universally closed, geometrically reduced and geometrically connected scheme over a field has only constant global functions; on a scheme locally of finite type over a field the closure of a point has dimension the transcendence degree of its residue field; and transcendence degrees of residue fields add along a field extension of the base (9.2).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- §1.1: the projective bundle P_S(E) = Proj_S Sym(E) of a quasi-coherent module E on a scheme S, with its tautological O(1) and its twists; its formation commutes with arbitrary base change, carrying O(1) to O(1) (8.2).
- §1.4: relative very ampleness: an invertible sheaf L on X is very ample relative to f : X → S when L ≅ i*O(1) for some quasi-coherent E on S and some immersion i : X → P_S(E) over S (8.2).

### From TauCetiRoadmap.IntegralClosureOfIdealsAndReductions

- §1.1: the integral closure of an ideal, and integrally closed ideals (2.1, and the integral closedness clauses of 2.3, 5.6 and 7.1; also IntegralClosureOfIdealsAndReductionsPartII §6.9, *stable powers*).

### From TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII

- §5.2: integral closure commutes with localisation, and integral closedness is local (2.1, 7.1).

Sections stating this roadmap's general inputs, each with its route and Checks in the section itself:

- IntegralClosureOfIdealsAndReductionsPartII §6.8, **Multi-Rees algebras of fractional modules** (*multi-Rees algebras*), at the end of Layer 6 (graded and relative closure, Rees algebras and monomial ideals), after §6.7. Let A be a domain with fraction field K, J a finite set and M_j (j ∈ J) nonzero A-submodules of K, with M_j⁰ = A, and A[M_j t_j : j ∈ J] the subring of K[t_j : j ∈ J] generated by A and the M_j·t_j. Prove: (a) it is ℕ^J-graded by degree in the t_j, with degree-d part (∏_j M_j^(d_j))·t^d; (b) if R ⊇ A is a local subring of K with R·M_j = R·g_j and g_j ≠ 0 for every j, then R[M_j t_j : j ∈ J] = R[g_j t_j : j ∈ J], a polynomial ring over R in the algebraically independent g_j t_j. Used in 5.3 (OAI26lib, RES/Atlas/CoxEnvelope.lean: the multi-Rees charts; CF/RationalExtension.lean: term, homogeneousPart, iSupIndep_homogeneousPart, iSup_homogeneousPart_adjoin).
- IntegralClosureOfIdealsAndReductionsPartII §6.9, **Stable large powers and normal charts** (*stable powers*), at the end of Layer 6, after §6.8. Prove: (a) for a Noetherian ring A and an ideal 𝔦 containing a nonzerodivisor, there is N with (𝔦^(d+m) : 𝔦^m) = 𝔦^d for every d ≥ N and every m ≥ 0; (a′) with A, 𝔦 and N as in (a), d ≥ N and x ∈ A, if every member g of some generating set of 𝔦 has g^m·x ∈ 𝔦^(d+m) for some m ≥ 0, then x ∈ 𝔦^d, in particular for every nonzero ideal 𝔦 of a Noetherian domain; (b) for a Noetherian domain A with fraction field K and an ideal 𝔦 ≠ 0 whose charts A[𝔦/g], g ∈ 𝔦 nonzero, are all integrally closed, 𝔦^d is integrally closed (IntegralClosureOfIdealsAndReductions §1.1) for every d ≥ N, with N as in (a). Used in 5.6 (OAI26lib, IC: eventually_mem_pow_of_generators; RES/Atlas/NormalCenter.lean: the private lemmas mem_extended_pow and integrallyClosed_large_pow).
- IntegralClosureOfIdealsAndReductionsPartII §10.4, **Colons by finitely generated fractional modules** (*fractional colons*), at the end of Layer 10 (Krull domains and formally equidimensional local rings), after §10.3. For a domain A with fraction field K and an A-submodule M of K, (A : M) = {x ∈ K : x·M ⊆ A}, which is 1 / M in Mathlib's `Submodule A K`. Prove: (a) for a multiplicative set S ⊆ A with 0 ∉ S and M finitely generated, S⁻¹(A : M) = (S⁻¹A : S⁻¹M); (b) if A is factorial and M ≠ 0 is finitely generated, then (A : M) = d·A for some d ≠ 0 and (A : (A : M)) = d⁻¹·A, so (A : M)·(A : (A : M)) = A. Used in 5.2 (OAI26lib, RES/Atlas/PolarIdeals.lean: polar, mem_polar, mul_polar_le, polar_polar_eq; LA/Factorial.lean: mem_map_colon_of_flat).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.8: a morphism from a reduced scheme, each of whose irreducible components dominates the base, to a Dedekind scheme is flat (9.2).
- §4.9: Zariski's connectedness theorem: a proper morphism f of Noetherian schemes with f_*O = O has geometrically connected fibres (9.2).

Sections stating this roadmap's general inputs, each with its route and Checks in the section itself:

- SchemeAndStackFoundations §0.32, **Flat monomorphisms induce isomorphisms of local rings** (*flat monomorphisms*), at the end of Layer 0 (schemes and morphisms), after §0.31. Prove: if j : X → Z is a flat monomorphism of schemes, then for every x ∈ X the local homomorphism O_Z,j(x) → O_X,x is an isomorphism (route through Mathlib `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`). Used in 9.1 (OAI26lib, FFR/Projective.lean: lift_restrict_iso, preserving).
- SchemeAndStackFoundations §4.26, **Ideal sheaves monomial along a strict normal crossings support** (*monomial ideals along SNC*), at the end of Layer 4 (deformations, formal schemes, models and alterations), after §4.25, beside the strict normal crossings divisors of §4.17. For a local ring R with maximal ideal m, x₁, …, xₙ ∈ m are part of a regular system of parameters when their classes in m/m² are linearly independent over R/m; an ideal is monomial when it is (x₁^e₁ ⋯ xₙ^eₙ) for such xᵢ, n ≥ 0 and eᵢ ≥ 1. For a scheme Y, a closed D ⊆ Y and a set M of ideal sheaves, SNC(D, M) holds when Y is regular, every irreducible component of D is regular, and every y ∈ Y has an affine V ∋ y with t₁, …, t_r ∈ Γ(V) such that the components C₁, …, C_r of D through y have I(Cᵢ)(V) = (tᵢ), the germs of the tᵢ are part of a regular system of parameters of O_Y,y, t₁ ⋯ t_r is a nonzerodivisor generating I(D)(V), and every J ∈ M has J(V) = (t₁^e₁ ⋯ t_r^e_r), eᵢ ≥ 0. Prove: (a) for R regular local, part of a regular system of parameters consists of pairwise non-associate primes, the minimal primes of (x₁^e₁ ⋯ xₙ^eₙ), n ≥ 1, are the (xᵢ), its radical is (x₁ ⋯ xₙ), and every ideal dividing it is (x₁^f₁ ⋯ xₙ^fₙ) with fᵢ ≤ eᵢ; (b) SNC(∅, M) holds exactly when Y is regular and every member of M is the unit ideal sheaf, and for Y regular and Noetherian, SNC(D, ∅) holds exactly when D is a strict normal crossings support (Tau Ceti `AlgebraicGeometry.Scheme.IsSNCSupport`); (c) if Y is integral and regular, I is an ideal sheaf with monomial stalks and M a finite set of ideal sheaves whose stalks divide those of I, then SNC(V(I), M) holds; (d) for Y regular and Noetherian, SNC(D, M) holds exactly when some transverse datum of Tau Ceti `AlgebraicGeometry.Scheme.SNCData`, with components E₁, …, E_m, has divisor E₁ ⋯ E_m supported on D and every J ∈ M is E₁^e₁ ⋯ E_m^e_m with eᵢ ≥ 0. Used in 1.1, 2.3, 3.3, 7.1, 7.2 and 9.4 (OAI26lib, LA/MonomialIdeal.lean: IsMonomial, dvd_monomial_span, minimalPrimes_monomial, radical_monomial; LA/Parameters.lean: PartialParameters; RES/Statement.lean: SimpleNormalCrossingsWithMonomials, ExtendsToParameters, IsComponentOf, RegularScheme; RES/NormalCrossings.lean: SimpleNormalCrossingsWithMonomials.of_monomial_stalks). The comparisons (b) and (d) with strict normal crossings data are not in the source.

### From TauCetiRoadmap.LocalUniformization

Sections stating this roadmap's general inputs, each with its route and Checks in the section itself:

- LocalUniformization §0.5, **Centres of local subrings on integral schemes** (*centres*), at the end of Layer 0 (valuations dominating Noetherian local domains), after §0.4. For an integral scheme X with function field K (Mathlib `AlgebraicGeometry.Scheme.functionField`) and a local subring T of K, a centre of T on X is a point x such that T dominates O_X,x (§0.1); for T the valuation ring of a valuation V of K, these are the centre points of the centres of V of that roadmap's Conventions. Prove: (a) if U is a nonempty affine open with Γ(X, U) ⊆ T, the point of U given by m_T ∩ Γ(X, U) is a centre of T; (b) if X is separated, T has at most one centre; (c) for U nonempty affine, x ↦ O_X,x is a bijection from U onto the localisations of Γ(X, U) at its primes, and if X is separated and Γ(X, U) ⊆ O_X,x, then x ∈ U. Used in Layer 6 and 7.1 (OAI26lib, RES/Atlas/FunctionField.lean: Center, Center.unique, exists_center, Center.dominatedBy).
- LocalUniformization §2.6, **Points of the blow-up of a submodule of a field** (*blow-up points*), at the end of Layer 2 (local blow-ups along a valuation), after §2.5. For a subring A of a field K and a nonzero A-submodule M of K, a blow-up point of M over A is a local subring R ⊇ A of K with R·M principal such that R ⊆ S for every local S ⊇ A with S·M principal and S dominated by R; the chart A[M/g], g ∈ M nonzero, is generated by A and the x/g, x ∈ M. Prove: (a) a blow-up point R has R·M = R·g for some nonzero g ∈ M and is the localisation of A[M/g] at m_R ∩ A[M/g]; (b) every localisation of a chart at a prime is a blow-up point; (c) M and Mⁿ, n ≥ 1, have the same blow-up points; (d) if A is a finitely generated algebra over a ring k and M is finitely generated, the charts are finitely generated and the blow-up points essentially of finite type over k; (e) every local S ⊇ A over which M is principal dominates a blow-up point; (f) if M ⊆ A and R·M = R for a blow-up point R, then R is the localisation of A at m_R ∩ A. Used in 3.3, 5.5, 5.6, 6.3 and 7.1 (OAI26lib, BL/LocalRings.lean: IsPoint, chart, IsPoint.localizationOf_chart, IsPoint.of_localization, IsPoint.pow, IsPoint.of_pow, IsPoint.essFiniteType, exists_point_dominatedBy, IsPoint.localizationOf_of_unit).

### From TauCetiRoadmap.StableReduction

- §2.5: the relative Proj of a graded quasi-coherent algebra, which over an affine base is Mathlib's `AlgebraicGeometry.Proj` of its global sections and whose formation commutes with arbitrary base change, compatibly with the twisting sheaves (8.2).

Section stating this roadmap's general inputs, with its route and Checks in the section itself:

- StableReduction §2.9, **H-projective and H-quasi-projective morphisms** (*H-projective morphisms*), at the end of Layer 2 (coherent curve theory, duality, and positivity), after §2.8, beside the projective morphisms of §2.5. For a scheme S and n ≥ 0, ℙⁿ_S is the fibre product of S with Proj ℤ[x₀, …, xₙ] over Spec ℤ; f : X → S is H-projective when it factors as a closed immersion X → ℙⁿ_S over S, and H-quasi-projective when it factors as a quasi-compact immersion X → ℙⁿ_S over S (Stacks Project, Definitions 01W8(2) and 01VW(2)). Prove: (a) an H-projective morphism is projective in Tau Ceti's sense (`TauCeti.AlgebraicGeometry.IsProjective`), hence proper (Stacks Project, Lemmas 01W9 and 01WC); (b) compositions and base changes of H-projective morphisms are H-projective, and closed immersions are H-projective (Stacks Project, Lemmas 01WE and 01WF); (c) for a ring R, X → Spec R is H-projective exactly when X is projective over R (Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver`); (d) if Y → S is H-projective and X → S is separated, every morphism Y → X over S is H-projective; (e) f : X → S is H-projective exactly when (f, g) : X → S × Proj ℤ[x_i : i ∈ I] is a closed immersion for some finite set I and some g. Used in Layers 8 and 9 (OAI26lib, GEO/Proj/Defs.lean: PSpace, IsProjective, IsQuasiProjective, IsProjective.isProper, isProjective_iff, whose IsProjective is clause (e)).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0; read as text. Module paths and declarations per section.
- [Jan16] U. Jannsen, *Hasse principles for higher-dimensional fields*, arXiv:0910.2803v2; Annals of Mathematics 183 (2016). Definition 4.18, pp. 39–40 of arXiv v2; the condition for simple normal crossings, §2, p. 14 of arXiv v2.
- [Stacks] The Stacks Project, chapter Morphisms of Schemes: Definition 01VM (relatively very ample), p. 86, for 8.2; Definition 01VW (H-quasi-projective), Definition 01W8 (projective and H-projective), Lemma 01W9 (H-projective implies projective), Lemma 01WC (locally projective implies proper), Lemma 01WE (composition) and Lemma 01WF (base change), for StableReduction §2.9.
