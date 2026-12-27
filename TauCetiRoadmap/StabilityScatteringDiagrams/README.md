# Roadmap: stability scattering diagrams

**Summary.** This roadmap turns the decomposition of objects by stability in a category into wall crossing and determines when the resulting diagram agrees with the quantum scattering diagram of a seed. A full strong exceptional collection with a split module heart supplies a basis of classes. The alternating part of the Euler pairing in the dual simple basis determines a seed. Consistency then determines the outgoing walls from the incoming quantum dilogarithms. The central problem is to recover their coefficients from moduli of semistable objects and transport them under mutation.

The comparison starts with Harder–Narasimhan filtrations in a graded length category. Under finiteness or constructibility hypotheses on flags, these filtrations factor the Hall series of all objects and give a consistent scattering diagram. To integrate a particular factorization into the quantum torus, it suffices to compute the extension fibres for the pairs of families used in that factorization. This lets one work with relations even when integration fails to preserve arbitrary Hall products.

Once a wall factor has been identified with an integrated semistable series, its logarithm records the contribution of stable objects in primitive degree. Suppose the positive weight-zero classes are multiples of a primitive d and the stable stack in class d is a neutral scalar gerbe over M. Over ℂ the degree-d coefficient of the logarithm multiplied by y−y⁻¹ is y^(χ(d,d)−1)W(M), where χ is the Euler pairing and W is the compact weight polynomial. Regular normalized logarithms specialize at y=1 to classical wall coefficients.

DGAInfinity supplies derived Morita theory, BridgelandStability supplies hearts and stability, ClusterAlgebras fixes lattice changes and ScatteringDiagrams supplies reconstruction and completion. Layer 1 identifies the simple basis. Layers 2 and 3 build Hall factors and integrate them. Layer 4 compares diagrams and transports products across a mutation. Layers 5 and 6 relate logarithms to classical limits and moduli.

## Conventions

Use small skeleta in a fixed universe, with stacks valued in groupoids in a larger universe. All lattices are finite free over ℤ. Split linear statements use any field k. Representations follow arrows, modules over path algebras are left modules and Hom out of a generator gives right endomorphism modules. Shifts are cohomological. Use additive positive size on nonzero effective degrees, with finite sublevels. Completion means the inverse limit by size. Work over ℚ for logarithms, over ℚ(y) for weights, and over ℚ(√q) with y=√q positive for counts over 𝔽_q. Put h=y−y⁻¹. A positive label is crossed with exponent −sign of the derivative of the weight on the positive normal. Earlier crossings stand farther right.

**Checks.**

- For 1 → 2, the identity arrow contains S₂ and has quotient S₁. At (−1,1) it is stable. Moving from positive to negative total weight uses the label itself. Crossing 2 then 1 gives E₁E₂.
- A vector space in degree zero shifted by [1] has cohomology in degree −1 and negative class. Over 𝔽₂, y²=2 and h=1/√2, so the scalar mass of a line is 1.

## Layer 1: Exceptional bases and reflected hearts

### 1.1 Exceptional coordinates

For a full split exceptional sequence T₀,…,Tₙ in an essentially small k-linear triangulated category with finite total Ext, use the basis isomorphism from TriangulatedGenerationAndDecompositionsDictionary §3.1(iv), ℤ^(n+1) → K₀ sending the standard vectors to the classes. Require End(Tᵢ)=k, vanishing self Ext in every nonzero shift, vanishing from later to earlier in all shifts, and thick generation. Compute the Euler matrix by summing (−1)^p dim Hom(Tᵢ,Tⱼ[p]) over all integers (MAI Definition 2.28 and basis assertion immediately following, §2.6).

Apply the exhaustion by cones of TriangulatedGenerationAndDecompositionsDictionary §3.1(ii)–(iii) to express X in the marked basis. Prove that the Euler matrix is upper unitriangular by semiorthogonality and the split endomorphism assumption. Pair the expansion of X with each Tᵢ on the left.

- For X, solve the unit triangular system with right side χ(Tᵢ,X) for its coordinates.
- An exact k-linear equivalence preserving the marking preserves coordinates and both Euler arguments.

**Checks.**

- An empty full sequence gives K₀=0. For a single exceptional object its shift has coordinate −1, ruling out unsigned total dimension.

*Needs:* TriangulatedGenerationAndDecompositionsDictionary §3.1, GrothendieckEulerForms §2.4.

### 1.2 The shifted module heart

In the idempotent complete case with a k-linear dg enhancement, for a strong sequence as above (all off-degree Hom vanish), put A=End(⊕Tᵢ). Prove that A is basic and finite dimensional of finite global dimension. Transport the finite right A-module heart by Φ=RHom(⊕Tᵢ,−)[s]. Its jth simple is characterized up to isomorphism by RHom(Tᵢ,X)[s] having only degree zero cohomology of dimension δᵢⱼ. Index the left dual by Tⱼ=∨Eⱼ in reverse collection order. Since Hom(Tᵢ,Eⱼ[p]) has dimension δᵢⱼ for p=n−j and zero otherwise, this gives Eⱼ[n−j−s] (MAI Theorem 2.30 and Remark 2.31, §2.6 (shift and field extension of the argument)).

Truncate the endomorphism dg algebra through degree zero cycles and project to H⁰, both quasi-isomorphisms by strength. Restrict generator Morita to perfect objects and resolve finite modules. The ordered endomorphism algebra is triangular with diagonal copies of k. Its strictly triangular ideal is nilpotent with quotient k^(n+1), hence is the radical over any k. The radical of each indecomposable projective has factors strictly farther along the triangular order. Induction therefore gives finite projective dimensions for the simples, uniformly bounding those of all modules by the radical filtration. Primitive idempotents detect cohomology and the radical acts trivially on a one-dimensional module. Apply the dual Hom identities.

- The inverse on a module is derived tensor over A with the generator followed by [−s].
- A triangle of heart objects corresponds to a short exact sequence, with the displayed simples giving the composition multiplicities by vertex dimensions.

**Checks.**

- With n=2 and s=1 the three shifts are 1,0,−1. Leaving the output shift uncorrected sends a candidate simple to S[1].

*Needs:* §1.1, DGAInfinity §§1.2, 5.4, 5.5, 6.3, 6.4, 10.2, GrothendieckEulerForms §§2.5, 4.2, 4.4, BridgelandStability §1.1, RepresentationTheory/QuiverRepresentations §1.1.

### 1.3 The seed from the heart

In a bounded length heart with finitely many simples use their classes eᵢ as basis and nonzero nonnegative combinations as N⁺. For the Euler form and seed assume additionally that the ambient category is k-linear with finite total Ext as in §1.1, so that `Σ_{p∈ℤ} dimₖ Hom(X,Y[p])` is finite for every pair X,Y. For the split module realization of §1.2 identify this basis with the shifted Euler duals. Take all vertices mutable and all multipliers one. Use `skewEuler` for β. Set ε=χ−χᵀ and Bᵢⱼ=βᵢⱼ=εⱼᵢ. In the derived module realization use all Ext degrees in χ. Separately, for finite quivers without relations use the dimension-vector lattice whether or not the vertex simples exhaust the simples. The arrow differential computes the Euler pairing there, giving βᵢⱼ equal to arrows i → j minus arrows j → i (MOU §3.3.1 (seed comparison)).

Use the bounded-heart K₀ isomorphism with inverse given by alternating heart cohomology. Apply composition multiplicities and the left-module resolution. For bound modules compare derived and abelian Ext by projective resolutions.

- On vectors a,b the hereditary value is `Σ aᵢbᵢ−Σ_{i→j} aᵢbⱼ`.
- Relabelling permutes both matrix indices and the positive span. Using β as a quantum frame additionally requires the compatible-pair equation Bᵀβ=D with D positive diagonal in the square convention.

**Checks.**

- For 1 → 2 → 3 with the composite zero, the resolution P₃ → P₂ → P₁ gives χ₁₃=1 and β₁₃=−1 despite zero direct arrows.
- A single isolated vertex has Bᵀβ=0, so its Hall torus exists but this square pair has no strictly positive compatibility diagonal.
- For finite modules over k[u]/(u²) in their bounded derived category, [k] generates K₀ freely. The resolution with every positive differential multiplication by u gives Extⁿ(k,k)=k for every n≥0. The Euler partial sums alternate between 1 and 0.

*Needs:* §1.2, BridgelandStability §§1.1, 3.3, 8.2, ClusterAlgebras §§1.5, 3.1, 3.2, RepresentationTheory/QuiverRepresentations §§3.3, 4.1, Tau Ceti `TauCeti.extEuler_eq_eulerForm_dimVector`, Tau Ceti `TauCeti.isEulerAdmissibleOn_isFG_pathAlgebra`.

### 1.4 Simple reflection as a tilt

For finite-dimensional representations of a finite quiver without relations, prove derived reflection at any sink or source, allowing cycles away from that vertex. For the simple list restrict to the extension closure of the vertex simples, equivalently representations annihilated by all sufficiently long paths. The reflection functors preserve this restriction since a path through the reflecting vertex can only start or end there. At a sink k in this restriction, the reflected module heart inside the old bounded derived category is generated under extensions by Sₖ[1] and the universal extensions 0 → Sₖ⊗Ext¹(Sᵢ,Sₖ)ᵛ → Uᵢ → Sᵢ → 0 for i≠k, classified by the identity. These are its simples. The new basis is −eₖ and eᵢ+[−εᵢₖ]₊eₖ. At a source the inverse uses Sₖ[−1] and universal coextensions 0 → Sᵢ → Vᵢ → Sₖ⊗Ext¹(Sₖ,Sᵢ) → 0, with [εᵢₖ]₊. Iterate along admissible sequences using the new span each time (MOU Theorem 4.9 and §4.1 (derived hereditary lift)).

On complexes replace the sink by the fibre of the incoming sum, with projection arrows. The inverse replaces the new source by the cone of its outgoing map. Fibre–cone triangles recover each complex naturally, and vertexwise acyclic complexes stay acyclic. On the full category the inverse heart consists of the extension closure of objects with surjective incoming sum and shifted sink sums. This is the shift by [1] of the tilt of BridgelandStability §7.1, namely `⟨F[1], T⟩` for `T = {X | Hom(X,Sₖ)=0}` and `F = add Sₖ`. Indeed the kernel of the outgoing map splits off copies of the source simple. Apply the cone to the vertex simples and read the identity extension on arrow coordinates. Dualize for a source.

**Checks.**

- The kernel functor kills the sink simple, whereas the derived fibre sends it to the new simple shifted by [−1]. For one arrow the inverse takes the other simple to the identity arrow.

*Needs:* §1.3, RepresentationTheory/QuiverRepresentations §§1.1, 4.1, 4.2, EtaleDualityAndPerverseSheaves §2.3, BridgelandStability §7.1, ClusterAlgebras §§3.1, 3.2.

### Examples

For two arrows 1 → 2 the reflected simples have classes (1,2) and (0,−1). Their sum (1,1) is the old class of a nonzero pair.

### Dependencies

TriangulatedGenerationAndDecompositionsDictionary §3.1, GrothendieckEulerForms §§2.4, 2.5, 4.2, 4.4, DGAInfinity §§1.2, 5.4, 5.5, 6.3, 6.4, 10.2, BridgelandStability §§1.1, 3.3, 7.1, 8.2, RepresentationTheory/QuiverRepresentations §§1.1, 3.3, 4.1, 4.2, ClusterAlgebras §§1.5, 3.1, 3.2, Tau Ceti `TauCeti.extEuler_eq_eulerForm_dimVector`, Tau Ceti `TauCeti.isEulerAdmissibleOn_isFG_pathAlgebra`, EtaleDualityAndPerverseSheaves §2.3.

## Layer 2: Hall products and the middle factor

### 2.1 Slope sectors

For an essentially small abelian length category graded additively in a pointed lattice monoid, assume size given by an integral lattice functional positive on every nonzero degree and every nonzero object and with finite sublevels. Deduce finiteness of the possible filtration degree types at each cutoff since every nonzero factor contributes at least one to size. Define the sector of a real interval by containment of all Harder–Narasimhan slopes μ=−θ/size in that interval, for θ a real linear weight. Include zero by the empty filtration (BRI Definition 6.1 and §6.4 (opposite weight)).

Use charge θ+i size. Its phase increases with μ. Length supplies existence and uniqueness and strict inequalities give stability.

- A nonzero object belongs to the singleton zero sector iff θ(total)=0 and θ(subobject)≥0 for every subobject, equivalently θ(quotient)≤0 for every quotient.
- Splitting an interval into lower and upper parts gives a unique upper subobject with lower quotient by cutting the decreasing filtration.
- An exact equivalence preserving the grading transports sectors and their cuts for the pulled back weight and size.

**Checks.**

- The split sum S₁⊕S₂ at (−1,1) has total zero but the subobject S₁ has weight −1. The nonsplit arrow has only S₂ proper nonzero, of weight 1.

*Needs:* BridgelandStability §2.1, ScatteringDiagrams §0.1.

### 2.2 Convolution on flags

Construct the size-completed graded Hall algebra with `(f∗g)(X)=Σ_{U⊂X} f(X/U)g(U)` on rational isomorphism-invariant functions when flags, Hom and Ext¹ are finite. Over ℂ use the relative group `K(St/𝔐)` of DonaldsonThomasTheoryDictionary §6.1. For quivers take the opposite of its §6.2 product on the flags of §4.2. Explicitly, `f ∗ g = g ⋅ f` because `⋅` takes the subobject first. Complete by size. For a general graded length category use finite type Artin stack classes with affine stabilizers over the object stack in each degree, with quasi-compact diagonal throughout the geometric presentations, scissors and equal-fibre Zariski fibration relations after scheme pullback. Require algebraic finite type exact flag correspondences realizing the exact flags in families, with zero stack a point, grading open and closed, and closure under the indicated fibre products. Pull back exterior products along (quotient,subobject) and compose with the middle-object map (BRI Definition 5.1 and §§5.2–5.6).

Base change preserves the two relations. Both triple convolutions classify U⊂V⊂X with factors X/V,V/U,U. Positive degree products raise size, so after rationalization exponential and logarithm identify the positive commutator BCH group with one plus positive terms.

- The class or indicator of zero acts on either side as the unit.
- For r factors use descending quotients from the whole object to zero, with the smallest subobject on the right.
- An exact equivalence identifying the moduli and flag diagrams degreewise gives a continuous isomorphism for cofinal sizes, preserving characteristic elements.

**Checks.**

- Over 𝔽₂ the product of two line indicators on a plane is 3, its number of lines. Counting ordered bases would give 6.
- Over 𝔽₂ the three-dimensional space gives 7·3=21 complete flags by either parenthesization. Forgetting the intermediate plane would give 7.

*Needs:* §2.1, DonaldsonThomasTheoryDictionary §§4.2, 6.1, 6.2, SchemeAndStackFoundations §§1.18, 1.19, 1.20, 1.21, ScatteringDiagrams §§0.2, 0.3, 0.4, 0.5.

### 2.3 Quiver strata

For every finite quiver over ℂ, including loops and oriented cycles, use dimension-vector grading and use the representation and flag stacks of DonaldsonThomasTheoryDictionary §4.2, with degree stacks [∏ Hom(ℂᵈⁱ,ℂᵈʲ)/∏ GL(dᵢ)] with one factor per arrow. For the opposite product of §2.2 applied to these stacks, prove that the strata of given Harder–Narasimhan type are constructible and have the same relative class as the corresponding semistable flag stacks (BRI §§4.2–4.5, §5.2, Lemmas 6.2–6.3 and proof of Proposition 6.4 (20)).

For finitely many path relations restrict to their closed zero locus. In a product of vertex flags impose arrow invariance by vanishing of the maps to quotient bundles. Destabilizing incidence projects closed by projectivity, hence semistability is open. Frame the successive quotients locally to obtain the exact correspondences. For each type the semistable incidence over the representation variety is injective on geometric points by uniqueness. Prove piecewise isomorphism in characteristic zero by taking reduced closures, passing to the generic finite degree-one field extension on each dominant component and shrinking to the isomorphism locus. The maximal such open over a dense image is invariant under base change of frames. Induct on the invariant complement and descend scissors. Stabilizers are closed matrix subgroups.

**Checks.**

- For one arrow of dimension (1,1) the subspace type (1,0) occurs exactly on the closed zero-arrow locus. Omitting incidence would give the whole affine line.

*Needs:* §2.1, §2.2, RepresentationTheory/QuiverRepresentations §1.1, DonaldsonThomasTheoryDictionary §§4.2, 6.1, 6.2, SchemeAndStackFoundations §§1.1, 1.21, 2.6, AlgebraicModuliForArithmeticGeometry §§1.3, 1.7.

### 2.4 Consistent Hall walls

In either model, assuming constructible semistable and Harder–Narasimhan strata with the relative flag equality in the geometric case, the all-object element factors into semistable elements (each including the unit) in increasing μ from left to right. Its reconstructed diagram is consistent and at each generic point has the slope-zero element as combined positive label (BRI Proposition 3.4, Proposition 6.4 and Theorem 6.5 (reverse flag convention)).

At finite size insert zero quotients for absent slopes. Count the unique flag or sum its relative classes. Group negative, zero and positive slopes to obtain positive, zero and negative θ signs respectively. Apply uniqueness of the middle factor, then project from each larger cutoff. No abelian-ray assumption is needed for Hall coefficients.

**Checks.**

- At cutoff zero the product is 1. At size two for 1 → 2 and (1,−1), S₁∗S₂ counts the identity arrow once and S₂∗S₁ counts it zero times.

*Needs:* §2.1, §2.2, ScatteringDiagrams §§1.2, 2.1, 2.2, 2.3.

### Examples

For 1 → 2 at (1,−1), the identity arrow has highest slope subobject S₂ and quotient S₁. Its Hall term is in the product with S₁ on the left.

### Dependencies

BridgelandStability §2.1, ScatteringDiagrams §§0.1, 0.2, 0.3, 0.4, 0.5, 1.2, 2.1, 2.2, 2.3, DonaldsonThomasTheoryDictionary §§4.2, 6.1, 6.2, SchemeAndStackFoundations §§1.1, 1.18, 1.19, 1.20, 1.21, 2.6, RepresentationTheory/QuiverRepresentations §1.1, AlgebraicModuliForArithmeticGeometry §§1.3, 1.7.

## Layer 3: Weights, masses and the Euler twist

### 3.1 Weights on stack classes

Extend W(X)=Σᵢ,ₙ(−1)ⁱ(−y)ⁿ dim grⁿ_W Hⁱ_c(X,ℚ), with i the cohomological index, from complex varieties to a ring homomorphism on classes of finite type complex Artin stacks with affine stabilizers and quasi-compact diagonal, valued in ℚ(y). For [U/GLᵣ] use `W(U)/∏_{j=0}^{r−1}(y²ʳ−y²ʲ)` (EKE Theorem 1.2 and proof, KRE Lemma 4.5.1 and Proposition 4.5.2, BRI §5.3, DM §6.3.1).

Strict localization and the exterior product give scissors and multiplication. For a finite type quasi-separated space use an étale presentation by a finite disjoint union of affines. On a dense affine piece of the reduced atlas the étale equivalence relation has finite generic fibres. Shrink to make both projections finite étale by clearing denominators in the finite generic algebras and removing components over proper closed subsets. Remove the saturations of bad loci inside this presentation, which remain lower dimensional by quasi-finiteness. On the resulting saturated open, choose an affine open containing one whole finite orbit inside the original affine atlas. Shrink to a saturated principal open by taking the norm of a denominator along the relation (the orbit product is invariant and nonzero on that orbit). Apply the affine fppf coequalizer to this restricted finite étale relation. Induct on the complement to stratify by schemes.

Prove existence of quotient strata by reducing to a dense gerbe over each reduced irreducible component after removing intersections. Split at the generic point over a finite separable extension by taking a closed point of a smooth atlas. Use a closed embedding of the affine stabilizer over that extension into GLᵣ. Extend the field by adjoining a primitive element and inverting its discriminant on a dense open of the base. Spread the section and representation over this finite étale cover by clearing denominators in the atlas, group law and closed embedding equations, shrinking the base for the finitely many identities and generators. Push its bundle down the finite étale map of gerbes. Geometrically it contains the faithful summand, so its frame stack has trivial inertia and is an algebraic space. Induct on the reduced complement.

Compare two presentations by their fibre product, a frame torsor on each side, locally trivial on scheme strata. Refine both stratifications to compare sums. Pull Zariski fibrations to these frames to check the Hall relations.

- The Tate line gives W(𝔸¹)=y². Successive independent columns give the displayed nonzero denominator, including 1 at rank zero.
- A rank r vector bundle multiplies W by y²ʳ and a quotient by an additive vector group of dimension s multiplies it by y^(−2s), by trivializing torsors after framing.
- For a relative class over the object stack, forgetting to a point and taking W is linear over absolute stack classes via W.
- Produce a finite GL quotient stratification of the reduction by algebraic spaces and prove invariance of the sum under common refinement. In the Hall group, removing nilpotents follows by scissors with empty complement.

**Checks.**

- The punctured line weighs y²−1, its classifying stack as a multiplicative group weighs 1/(y²−1), and a point weighs 1. Dropping isotropy identifies the last two.

*Needs:* §2.2, MixedHodgeModulesAndIrregularHodgeTheory §§4.7, 5.1, 5.2, SchemeAndStackFoundations §§1.1, 1.5, 1.6, 1.18, 1.19, 1.20, 1.21, StackPointsAndResidualGerbes §§0.5, 2.2, 2.6, Tau Ceti `TauCeti.AffineGroupSchemeCat.exists_isClosedImmersion_generalLinear`, Tau Ceti `AlgebraicGeometry.Scheme.Hom.isColimitFppfYonedaAffineCoequalizerCofork`.

### 3.1a Integration on a pair of families

Let the first factor F parametrize quotients and the second G subobjects, with classes a and b. In either flag model of §2.2 write M for the unweighted mass, computed by forgetting the object map and taking W over ℂ, or summing with reciprocal automorphism weights over a finite field, where y²=q. For counting, require the support groupoid of every family being integrated to be essentially finite in each degree, including the partial products. This means finitely many isomorphism classes with finite automorphism groups. Applying the formula to the all-object series requires this condition for the entire category in each degree. The finiteness of the flags of each individual object alone does not ensure finite mass. Let χ be an integral bilinear form. Suppose that on the product of these two families the stack of extensions with identified ends has relative mass y^(−2χ(a,b)). In the geometric setting require this after a finite constructible stratification with the same multiplier on every stratum, as an equality after pullback to the end families. Prove the integration formula for this pair.

    I(F ∗ G) = I(F) I(G),    I(F) = y^χ(a,a) M(F) Xᵃ,
    Xᵃ Xᵇ = y^(χ(b,a)−χ(a,b)) X^(a+b).

Integrate the flag correspondence over its ends. The exponent left after dividing by the two individual twists is χ(a+b,a+b)−χ(a,a)−χ(b,b)−2χ(a,b)=χ(b,a)−χ(a,b). Prove the formula is additive over disjoint strata, compatible with degree truncation and valid for two supported series whenever the condition holds for every participating pair of degrees. For an ordered filtration, prove the iterated formula by requiring the condition at each cut between a partial product and the next factor. Checking it only on successive individual factors is insufficient. The signatures `integrated`, `integrated_extension` and `integrated_strata` check the twist for one degree, one extension and a finite sum of strata. Compare BRI Theorem 11.1 for the quiver integration homomorphism.

Deduce the following comparison. Let C, U and V be isomorphism-invariant collections containing zero. Require the Hall identity 1_C = 1_V ∗ 1_U in the model of §2.2 and the relative mass condition on V × U. To obtain the identity from a unique filtration, prove both that every extension with quotient in V and subobject in U has middle term in C and that forgetting these flags gives the indicator of C in counts or its relative class in the geometric model. Then its integrated series is I(V) I(U). In the opposite torus this is I(U) ∘ I(V). If U has nonnegative weight and V nonpositive weight, the zero-weight factor in the latter order is I(U₀) ∘ I(V₀). This follows by separating the positive part of the first factor and the negative part of the second, retaining the order of the two zero parts. Prove naturality for exact equivalences transporting these flags, the masses and the Euler pairing. The theorem requires no multiplication rule on pairs outside V × U.

**Checks.**

- The subobject is on the right in F ∗ G. Switching to the opposite multiplication without swapping F and G reverses the Euler exponent for the two simples of 1 → 2.
- For 1 → 2 take U supported at 2 and V at 1. Restricting C to zero-arrow representations would omit the nonsplit extension, despite uniqueness of the flag on C.
- For objects all of weight zero the middle product is the full product. No commutation of arbitrary Hall factors is used.

*Needs:* §2.2, §3.1, ScatteringDiagrams §§0.5, 0.6, 0.7, 0.8, 2.4, CountingBundlesAndHallAlgebrasOfCurves §2.1.

### 3.2 Extension fibres

For a finite quiver without relations with zero potential and finite dimensional ends A,B of dimensions a,b, the fibre of exact sequences with identified quotient A and subobject B has weight y^(−2χ(a,b)) over ℂ and groupoid mass q^(−χ(a,b)) over 𝔽_q. The geometric factor applies after arbitrary finite type base change by end families in the Hall model (BRI §5.4 and (9), DM (76) and (93) (extension calculation)).

Use RepresentationTheory/QuiverRepresentations §4.1 and the Tau Ceti arrow extensions for the fibrewise Hom differential, extension classification and Euler identity, including cycles. In families split the vertex sequences locally. The extension stack is the quotient of the off-diagonal entries `⊕_{i→j} Hom(Aᵢ,Bⱼ)` by translations from ⊕ᵢ Hom(Aᵢ,Bᵢ) via f ↦ (Bα fᵢ−fⱼ Aα). Changes of splitting give the descent maps and the kernel gives the stabilizers. This presentation pulls back with the ends. Apply the vector quotient formula to the two bundles, or orbit–stabilizer for counts.

**Checks.**

- For three arrows the fibre for (S₁,S₂) weighs y⁶ versus 1 in reverse order. For (S₁,S₁) it weighs y⁻² even though Ext¹ vanishes.
- An endpoint groupoid with one orbit and stabilizer S₃ or a cyclic group of order three has mass 1/6 or 1/3 respectively. Counting isomorphism classes alone gives 1 in both cases.
- For two lines with the same loop scalar on the one-loop quiver the differential vanishes. The kernel and cokernel each have dimension one, so the extension fibre weighs y²/y²=1 and has mass q/q=1. Counting only the extension classes would give q.

*Needs:* §1.3, §2.2, §3.1, RepresentationTheory/QuiverRepresentations §§1.1, 4.1, Tau Ceti `TauCeti.QuiverRep.homDifferential`, Tau Ceti `TauCeti.QuiverRep.homEquivKerDifferential`, Tau Ceti `TauCeti.QuiverRep.eulerForm_eq_finrank_hom_sub_finrank_coker`, Tau Ceti `TauCeti.QuiverRep.exists_arrowExtension_hom_fixing_ends_iff`, Tau Ceti `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends`, Tau Ceti `TauCeti.QuiverRep.homDifferentialCokerEquivExt`, WeilConjectures §1.7, AlgebraicModuliForArithmeticGeometry §1.7.

### 3.3 Two integration maps

For representations of any finite quiver without relations, graded by dimension vector, send a degree d relative class Z to y^χ(d,d) W(Z) Xᵈ. Separately send a counting function f to y^χ(d,d) Σ_[A] f(A)/|Aut A| Xᵈ at y²=q, using finite support per degree (automatic here by finiteness of the matrix sets). Both are continuous algebra maps to the completed positive torus XᵃXᵇ=y^β(a,b)X^(a+b), β=χᵀ−χ. By §2.3 they carry the Hall diagram to the reconstructed integrated diagram (compare MOU (3.5), Theorem 3.10 for zero potential in the completed path setting, and DM §7.1 (93) in the common range of module and weight conventions). The direct proof below treats ordinary paths and the separate finite-field formula. Around a directed triangle the representation with three identity arrows has invertible cycle action and does not extend to the completed path algebra, where one minus that cycle is invertible.

Apply §3.1a to every pair of homogeneous inputs, using the extension fibres of §3.2. For counts, summing flags divided by middle automorphisms equals summing the fibre masses divided by both end automorphism orders, by counting identifications. In either model χ(a+b,a+b)−2χ(a,b)−χ(a,a)−χ(b,b)=β(a,b). Degree maps preserve every sign factor.

- The zero object maps to 1. On a slope-zero indicator use precisely its semistable substack or its mass.
- An equivalence of flagged families preserving Euler and dimensions up to an isometry intertwines the maps when it preserves the weight or counting measure.

**Checks.**

- For one arrow the two simple products differ by y². A symmetric Euler twist would give ratio 1.

*Needs:* §2.3, §3.1a, §2.4, §3.2, ScatteringDiagrams §§0.5, 0.6, 0.7, 0.8, 2.4, 4.3, CountingBundlesAndHallAlgebrasOfCurves §2.1, WeilConjectures §1.7, Tau Ceti `TauCeti.QuantumTorus.monomial_mul_monomial`.

### 3.4 A restricted product for an algebra with relations

For a finite quiver over ℂ with finitely many path relations, fix an integral bilinear form χ on dimension vectors. For a constructible isomorphism-invariant family C in each dimension put

    A(C) = Σ_a y^χ(a,a) W(Rep_C(a)) / W(∏ᵢ GL(aᵢ)) Zᵃ.

Here W is the compact weight polynomial of §3.1 and multiplication has exponent χ(u,v)−χ(v,u). Prove the following restricted product theorem. Suppose each module has a unique submodule U in a torsion class with quotient V in its torsion-free class, the two loci are constructible and dim Hom(V,U)−dim Ext¹(V,U)=χ(v,u) for these pairs. For example, when a numerical Euler pairing exists this follows if higher Ext vanishes on the indicated pairs. No global dimension bound is needed. Then A(all)=A(U) ∘ A(V). If their weights are respectively nonnegative and nonpositive, the middle factor is A(U₀) ∘ A(V₀), with subscript zero denoting exact equality of weight. Include finite lexicographic tuples (XIN Proposition 3.2 and proof, extended to the stated Ext range). Here subobjects come first in the opposite product. A weight w in this factorization corresponds to submodule weight −w in §2.1.

Construct the incidence varieties in each fixed dimension. In vertex splittings every relation on the upper off-diagonal entries is linear. Prove that the kernel and cokernel of the change-of-splitting map into this solution space are Hom(V,U) and Ext¹(V,U). Stratify by ranks and account for the unipotent radical of the block parabolic. Apply §3.1a in the opposite torus. The fibre multiplier is y^(−2χ(v,u)), giving the claimed exponent after inserting the diagonal Euler weights. Show that forgetting the flag preserves W by decomposing a constructible bijection in characteristic zero into piecewise isomorphisms, using generic separability and Noetherian induction. Factor each one-sided series at zero before using uniqueness. For lexicographic weights compute the factors inductively in total size, assigning each residual term by the sign of its weight. No Hall integration on arbitrary pairs is assumed.

**Checks.**

- For 1 → 2 → 3 with the length-two path zero, Ext²(S₁,S₃) has dimension one. There is only the split extension of S₁ by S₃, so replacing its mass by y^(−2χ(S₁,S₃)) would give y⁻² instead of 1.

*Needs:* §2.3, §3.1a, §3.2.

### Examples

For a single vertex without loops the extension fibre of a line by a line is the classifying stack of the additive group. Its weight is y⁻² and its mass is 1/q.

### Dependencies

§2.2, §2.3, §1.3, §2.4, MixedHodgeModulesAndIrregularHodgeTheory §§4.7, 5.1, 5.2, SchemeAndStackFoundations §§1.1, 1.5, 1.6, 1.18, 1.19, 1.20, 1.21, StackPointsAndResidualGerbes §§0.5, 2.2, 2.6, Tau Ceti `TauCeti.AffineGroupSchemeCat.exists_isClosedImmersion_generalLinear`, Tau Ceti `AlgebraicGeometry.Scheme.Hom.isColimitFppfYonedaAffineCoequalizerCofork`, RepresentationTheory/QuiverRepresentations §§1.1, 4.1, Tau Ceti `TauCeti.QuiverRep.homDifferential`, Tau Ceti `TauCeti.QuiverRep.homEquivKerDifferential`, Tau Ceti `TauCeti.QuiverRep.eulerForm_eq_finrank_hom_sub_finrank_coker`, Tau Ceti `TauCeti.QuiverRep.exists_arrowExtension_hom_fixing_ends_iff`, Tau Ceti `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends`, Tau Ceti `TauCeti.QuiverRep.homDifferentialCokerEquivExt`, WeilConjectures §1.7, AlgebraicModuliForArithmeticGeometry §§1.3, 1.7, ScatteringDiagrams §§0.5, 0.6, 0.7, 0.8, 2.4, 4.3, CountingBundlesAndHallAlgebrasOfCurves §2.1, Tau Ceti `TauCeti.QuantumTorus.monomial_mul_monomial`.

## Layer 4: Incoming factors and mutation of crossings

### 4.1 The vertex series

For a vertex i without a loop in a finite free-path quiver with zero potential, suppose the positive classes of weight zero are exactly the positive multiples of eᵢ. Then the integrated series is E(X^(eᵢ)) with `log E(x)=Σ_{r≥1}(−1)^(r−1)xʳ/(r(yʳ−y⁻ʳ))`. This holds in both realizations (MOU (3.10), DM (18) and Example 7.2 for the noncentral loop distinction).

In dimension r eᵢ every arrow map vanishes and all subobjects have weight zero. The rth coefficient is `y^(r²)/∏_{j<r}(y^(2r)−y^(2j))` by BGLᵣ. The ratio to the preceding coefficient is y/(y^(2r)−1). Thus E(y²x)=(1+yx)E(x), identifying the supplier series. Compare logarithms. All positive-index denominators are nonzero for the indeterminate and for q>1.

**Checks.**

- The coefficients at 0,1,2 over 𝔽₂ are 1,√2,2/3. The second logarithm coefficient is 2/3−1=−1/3.
- With one loop at i and weight zero on the one-vertex quiver, a line has an arbitrary scalar endomorphism. Its stack is [𝔸¹/𝔾ₘ] and χ(eᵢ,eᵢ)=0, so the linear coefficient is y²/(y²−1), giving 2 over 𝔽₂ instead of √2.

*Needs:* §3.1, §3.3, ScatteringDiagrams §4.3.

### 4.2 The independent quantum completion

For any finite basis and integral alternating ε use the positive simple cone and β=−ε. Construct the consistent completion with full hyperplanes eᵢ⊥ labelled E(X^(eᵢ)) defined independently by E(0)=1 and E(y²x)=(1+yx)E(x), all corrections outgoing, unique up to path equivalence. Use weight space with direction ρ(d)=ε(d,−), normal d and incoming test ρ(d) in the closed wall cone (MOU Definition 3.4 and (3.10), DM §7.1 before (93) (weight-space realization)).

Use the full degree line for nonzero normals proportional to d and zero otherwise. Here a generic path has endpoints off the support, meets walls transversely away from joints and boundaries, and passes the finite-order tests at every cutoff. The bracket normal for d,e is proportional to β(d,e)(d+e), and the bracket vanishes when this scalar is zero. Apply directed completion. For faithful conjugation extend β on N⊕Nᵛ by β((a,u),(b,v))=β(a,b)+v(a)−u(b). Act on all Laurent probes with positive degree shifts tracked separately. A nonzero leading degree d is detected by some v(d)≠0, also after exponentiation.

- At a common generic point and finite cutoff multiply all coincident labels. Proportional degrees commute, so subdivision preserves the combined element.
- Isolate a short segment avoiding the other finitely many supports. Its logarithm times −sign of normal velocity recovers the positive logarithm. Shrinking at successive cutoffs gives compatible values.

**Checks.**

- For one vertex conjugation on the original torus is trivial. On the dual unit probe the first correction is X^(e,eᵛ), since its bracket numerator is h.

*Needs:* ScatteringDiagrams §§0.1, 2.2, 2.4, 3.1, 3.2, 3.3, 3.4, 4.2, 4.3, ClusterAlgebras §3.1.

### 4.3 Recognition by incoming semistable factors

Take the lattice, positive cone and alternating form of §4.2, allowing directed cycles and a radical. First suppose a continuous graded integration carries the Hall products of §2.4 into the completed quantum torus with the specified skew twist. At each finite cutoff subdivide by the finitely many possible subobject and object dimension hyperplanes. The signs in §2.1 show that the semistable loci are constant on each relatively open cell. Require integration to be independent of the weight chosen in that cell and compatible with truncation. Require the following two tests in the torus (compare the incoming walls of genteel quivers in DM Definition 7.3).

- On the generic pieces of each vertex hyperplane the series supported on multiples of that vertex is E.
- For every primitive mixed d visible at this cutoff and every generic facet in d⊥ whose closure contains ρ(d), the integrated semistable factor on the d-ray is the identity modulo the cutoff.

Prove equality of the integrated stability diagram and the independent quantum completion on all common generic paths. Moreover the conclusions hold if integration is defined only on the factors and partial products used to reconstruct the diagram, provided the ordered factorizations at every weight and cutoff integrate to the corresponding factorizations of a single unit series with the prescribed degree supports. In particular prove this version by verifying the relative extension identities of §3.1a at the successive cuts of the Harder–Narasimhan filtrations.

Require in the restricted case that each factor be assigned by the same degreewise additive integration on these families, compatible with the cutoff maps. In that case apply uniqueness of positive, zero and negative weight factorization to the common series. Its middle factors are exactly the given integrated labels. Reconstruction gives consistency, just as in the multiplicative case. In either case join the vertex pieces and retain the closures of the nontrivial mixed facets. The second test makes each such wall outgoing, so §4.2 gives path equality. Pass to the inverse limit. Use short transverse paths to recover the combined generic labels, including central degrees. Existence of an object at a joint alone cannot violate the second test. No test asks for an outgoing coefficient.

**Checks.** The examples here additionally use §3.3 and §4.1.

- If ρ(d)=0 every closed conical facet contains it. For such a mixed primitive class the second test forbids every nontrivial generic factor on its ray.

- For a finite acyclic quiver without relations use §3.3 and §4.1 (compare BRI Theorem 1.5 and §11.5 for the classical diagram). On a mixed support with an edge choose a source i incident to an outgoing edge. Every representation has quotient Sᵢ but ε(d,eᵢ)>0, excluding semistability near the incoming direction. On edgeless mixed support every vertex summand would need weight zero, impossible on a generic facet. This verifies both tests.

*Needs:* §2.4, §3.1a, §4.2, ScatteringDiagrams §§2.3, 2.4, 3.4.

### 4.4 Reflection on open halves

In finite quiver representations without relations, graded by dimension vectors, use the full derived reflection of §1.4. For a sink k, compare the old and reflected slope-zero categories by kernel reflection when θₖ>0 and deletion of the zero vertex space when θₖ<0. Pull the weight back along the basis of §1.4 on the positive half and along the basis changing only eₖ to −eₖ on the negative half. Both are equivalences preserving stable objects, exact flags, families and integrated labels. Use the inverse statements at a source (MOU Theorem 4.9, Lemmas 4.12–4.14 and Theorem 4.17 (hereditary realization)).

Positive θₖ excludes simple quotients, so the incoming sum is onto. In the reflected heart the new source has negative weight and no simple subobject. Test old subobjects after stripping off their sink-simple quotients, which can only lower weight. Their quotients in the ambient object still have surjective incoming sum. Dually test new quotients after removing source-simple subobjects. Kernel and cokernel equivalences thus compare the same exact tests, including strict ones. Constant full rank gives bundles commuting with arbitrary pullback, and Euler is preserved by the derived equivalence. For negative θₖ every nonzero sink space contains a forbidden subobject, and on the reflected side a nonzero source gives a forbidden quotient. Restrict both Euler forms to the common deletion.

**Checks.**

- For three arrows into a sink and lines at both vertices, the zero triple at dimension (1,1) has a sink quotient and kernel dimension 3. A nonzero triple has no such quotient and kernel dimension 2.

*Needs:* §1.4, §2.1, §2.3, §3.3, RepresentationTheory/QuiverRepresentations §4.2.

### 4.5 Gluing the two charts

Write L₊,L₋ from the new lattice to the old for columns −eₖ and eᵢ+[±βᵢₖ]₊eₖ on θₖ positive and negative respectively. Send θ to L±ᵀθ, d to L±⁻¹d. The charts agree on the seam and L₋L₊⁻¹(x)=x−β(x,eₖ)eₖ. For a common generic path cut into successive open pieces with products P₀,…,Pᵣ separated by seam crossings of old exponents σⱼ, the new product is Tᵣ(Pᵣ) E(X^(e′ₖ))^(−σᵣ) Tᵣ₋₁(Pᵣ₋₁) ⋯ E(X^(e′ₖ))^(−σ₁) T₀(P₀), with Tⱼ the indicated inverse lattice substitution on the surviving degrees. Assume that the open identifications and vertex labels hold (MOU Theorems 4.21–4.22 and §4.4.3, DM Proposition A.1 (chart formula)).

Give a categorical criterion for the open identifications. At each generic weight in either open half require an exact equivalence between the old and new categories of weight-zero semistables inducing the indicated class map. Require it to preserve the families with their integrated weights, or the counting masses and diagonal Euler twists. It then identifies the two integrated factors degree by degree. In the geometric case an equivalence on closed points alone does not establish equality of weights. Apply §4.3 separately when transporting this statement to seed diagrams.

Subtract columns to get `shear` and check `shear_preserves` on the old lattice. Each change preserves the mutated skew matrix and the weight pairing. Apply the label equalities on the two halves. At a generic seam only the vertex survives and θ′ₖ=−θₖ, with L±e′ₖ=−eₖ. Concatenate in reverse chronological order. Work with the finite union of both cutoff tests pulled to each half, using equivalence of lattice norms on the common effective cones. This avoids applying a single substitution to a completed product across the seam. In MOU §4.1.3 take `{sᵢ,sⱼ}=Bᵢⱼ=βᵢⱼ`, so `1 → 2` gives `B₁₂=1` and at the sink 2 the positive chart sends `e′₁` to `e₁+e₂`. Since m=−θ, the positive θ chart uses MOU’s minus mutation, which adds [βᵢₖ]₊eₖ. A path with no seam uses just T₀(P₀). Deduce equality of normalized logarithm coefficients in corresponding degrees on either open half by applying the substitution to the logarithm at finite order. Iterate along any finite sequence of compatible charts with the indicated degree changes, recording the crossing sign at each seam.

**Checks.** The examples here additionally use §4.4.

- At a sink or source use the open identifications of §4.4 and the vertex factors of §4.1. Transfer to seed diagrams whenever §4.3 applies on both sides.
- For three arrows 1 → 2 and k=2, L₊ᵀ(−1,1)=(2,−1), L₋ᵀ(−1,1)=(−1,−1). A positive old vertex crossing becomes an inverse new vertex crossing.

*Needs:* §4.3, §4.1, ClusterAlgebras §§3.1, 3.2, ScatteringDiagrams §§0.5, 1.2, 2.1, 4.3.

### Examples

For 1 → 2 cross the sink first in the opposite-chamber calculation. At (−1,1) the sink chart sends the weight to (0,−1) and the old stable (1,1) to the new first simple.

### Dependencies

§3.1, §3.1a, §3.3, §2.4, §1.4, §2.1, §2.3, ScatteringDiagrams §§0.1, 0.5, 1.2, 2.1, 2.2, 2.3, 2.4, 3.1, 3.2, 3.3, 3.4, 4.2, 4.3, ClusterAlgebras §§3.1, 3.2, RepresentationTheory/QuiverRepresentations §4.2.

## Layer 5: Logarithmic invariants and the classical limit

### 5.1 Logarithms and multiple covers

Define C_d=h[Xᵈ]log g for the combined positive germ on a ray. For semistable coefficients A_b=[Xᵇ](g−1) prove `C_d=h Σ_{j≥1}(−1)^(j−1) Σ_{b₁+⋯+bⱼ=d} A_{b₁}⋯A_{bⱼ}/j` with all bᵢ positive. Over ℚ(y) separate unique rational functions Ω_b(y) by `C_d=Σ_{r≥1, r b=d} (−1)^(r−1) h Ω_b((−1)^(r−1)yʳ)/(r(yʳ−y⁻ʳ))` (DM (18), (24)–(26), (88), (93) and Corollary 6.20 (formal separation)).

The ray twist vanishes. Expand the ordinary logarithm and then the signed Adams exponential in the variable −y⁻¹. Equivalently the r=1 term is Ω_d and all others have smaller size, giving existence and uniqueness over ℚ(y). A proved integral refined decomposition identifies Ω by uniqueness. Only after removing the explicit r>1 terms does that hypothesis give Laurent integrality.

- The exponential of Σ C_d Xᵈ/h recovers g, compatibly with truncation.
- Replacing g by its inverse negates both coefficient families. Commuting ray products add them.

**Checks.** The examples here additionally use §4.1.

- At a loopless vertex as in §4.1 Ω_e=1 and Ω₂ₑ=0, but C₂ₑ=−1/(2(y+y⁻¹)). The second class has no stable object.
- An isolated primitive term Ω_b=y contributes +y²/(2(y+y⁻¹)) to C_(2b). An unsigned substitution y ↦ y² gives the opposite sign.

*Needs:* §4.2, ScatteringDiagrams §§0.3, 0.4.

### 5.2 Primitive extraction

Let g be a series with constant term one with positive terms supported in an additive semigroup P of nonzero degrees, in the completed torus over ℚ(y). If d cannot be written as a sum of two elements of P, then h[Xᵈ]log g=h[Xᵈ]g. Every higher power of g−1 misses d. Thus if the latter series coefficient before normalization is y^χ(d,d) W(M)/(y²−1), the result is y^(χ(d,d)−1)W(M). This applies whenever an integral height is positive on P and takes value one at d.

More generally, refine a weight by a finite lexicographic tuple of additive weights. At each cutoff write g=g₊g₀g₋ by sign and refine only g₀ by the next weight. Regrouping and uniqueness give the lexicographic middle factor. If the original middle support is isotropic for the skew pairing, all its monomials commute. The logarithm of each refined factor of g₀ is therefore the corresponding projection of log g₀ (compare XIN Lemma 4.1). For a degree killed by the original and all refining weights, the refined middle logarithm and log g₀ have the same coefficient. The outer factors of g may contribute commutators to log g. This argument uses isotropy only for the projection of logarithms.

For a positive wall factor on a ray over ℂ, use the following criterion. Assume its coefficient of degree d is y^χ(d,d) times the compact weight of the semistable stack in that degree. Suppose d is primitive and the positive classes killed by θ are exactly its multiples. If the stable stack is a neutral scalar gerbe over a finite type variety M, then C_d=y^(χ(d,d)−1)W(M) lies in ℤ[y,y⁻¹] (DM §7.1 (93) and §6.2.1 (80), BRI §5.3 (primitive consequence)).

A proper equal-slope subobject would split d into two positive multiples. This excludes both strict semistability and all higher log terms. Use M×B𝔾ₘ and h/(y²−1)=y⁻¹. The variety weight has finite integral support.

**Checks.** The examples here additionally use §4.1.

- An empty stable locus gives zero. For the simple at a loopless vertex as in §4.1 χ=1 and M a point give 1. Ignoring the gerbe would give y²−1.

*Needs:* §2.1, §3.1, §5.1, ScatteringDiagrams §2.4, StackPointsAndResidualGerbes §2.2.

### 5.3 A regular Lie algebra

Over R={f/g in ℚ(y) with Laurent numerator and denominator and g(1)≠0}, take positive degree basis D_d=Xᵈ/h in the rational torus. Construct the graded Lie algebra and its action on monomials with `[D_a,D_b]=[β(a,b)]ᵧ D_{a+b}` and D_a(Xᵇ)=[β(a,b)]ᵧ X^(a+b), where `[m]ᵧ` denotes `TauCeti.laurentEval y (TauCeti.laurentQuantumInteger m)`. Evaluation at one gives the skew Lie algebra and the Poisson action with coefficient β(a,b) (DM §§2.2.3–2.2.4 (local basis), MOU Theorem 3.10).

`TauCeti.sub_inv_mul_laurentEval_laurentQuantumInteger` gives `h [m]ᵧ = yᵐ−y⁻ᵐ`, fixing the sign in `monomial_commutator`. Use `TauCeti.laurentQuantumInteger_natCast_eq_sum` for the positive expansion and `TauCeti.laurentEval_one_laurentQuantumInteger` for specialization. Restrict commutators and inner derivations along the injection into the field. Bilinearity of β gives the specialized Leibniz rule.

- Scalar extension to ℚ(y) identifies each line with the full quantum line and exponential action with conjugation.
- The same formulas on the extended lattice give coefficient v(a) on a pure dual probe after evaluation.

**Checks.**

- For β₁₂=3 both bracket and action have coefficient y²+1+y⁻², specializing to 3. Swapping the arguments gives −3 and a radical pair gives zero.

*Needs:* §4.2, ScatteringDiagrams §§0.2, 0.6, 4.2, 4.3, Tau Ceti `TauCeti.laurentQuantumInteger`, Tau Ceti `TauCeti.sub_inv_mul_laurentEval_laurentQuantumInteger`, Tau Ceti `TauCeti.laurentEval_one_laurentQuantumInteger`.

### 5.4 Specialization of transport

Every normalized logarithm coefficient of a seed germ or finite generic path product over ℚ(y) is regular at one. Evaluation on the regular BCH group intertwines finite products, their inverse limits, and their actions with classical cluster Poisson transport. Transfer the statement to any diagram with equal generic path products, using short paths to identify its combined germs (DM §§2.2.3–2.2.4 and (18), MOU Definition 3.4 and Theorem 3.10).

The vertex coefficient is (−1)^(r−1)/(r[r]ᵧ), with [r]₁=r≠0. Complete in the regular Lie algebra by the same directed wall lines. Base change and uniqueness recover the field diagram, and reconstruction in each order preserves the middle factors. Evaluate the regular diagram instead. The vertex Hamiltonian coefficients (−1)^(r−1)/r² act by the logarithm of the binomial multiplier since β(re,b)=rβ(e,b). Apply uniqueness for classical inputs, then naturality of BCH actions and coordinatewise projection.

**Checks.**

- At r=1,2 the regular coordinates give 1 and −1/4. The coefficient 1/h of E itself has a pole. The classical first correction on a probe of pairing 3 is 3.

*Needs:* §4.1, §4.2, §5.1, §5.3, ScatteringDiagrams §§0.4, 0.5, 0.6, 0.7, 0.8, 2.3, 3.3, 3.4, ClusterAlgebras §5.1.

### Examples

Two arrows give the stable quotient ℙ¹ for dimension (1,1) and weight (−1,1). Its Euler form is zero, so the centered weight is y+y⁻¹ with classical value 2.

### Dependencies

§4.1, §4.2, §2.1, §3.1, ScatteringDiagrams §§0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 2.3, 3.3, 3.4, 4.2, 4.3, StackPointsAndResidualGerbes §2.2, ClusterAlgebras §5.1, Tau Ceti `TauCeti.laurentQuantumInteger`, Tau Ceti `TauCeti.sub_inv_mul_laurentEval_laurentQuantumInteger`, Tau Ceti `TauCeti.laurentEval_one_laurentQuantumInteger`.

## Layer 6: Stable families and moduli groupoids

### 6.1 Fibrewise concentration

For a flat finite type map X → S of locally Noetherian schemes, a bounded coherent complex whose derived geometric fibres are concentrated in degree zero is a coherent S-flat sheaf in degree zero. Conversely such a sheaf has this fibre property. Formation of the sheaf commutes with every base change, with derived pullback equal to ordinary pullback. Over X=S the sheaf is locally free (MAI §2.7 (relative flatness step)).

Locally for A → B flat local take a bounded-above resolution by finite free B-modules. By faithful field extension the residue complex has no cohomology off zero. Tensoring with any finite length A-module preserves that concentration by induction. For a finite A-module N, cycles outside degree zero therefore lie in boundaries modulo every maximal-ideal power of N. Krull intersection in the finite B-module of terms modulo boundaries makes them boundaries. Take N=A and use the exact sequence for N′⊂N and its quotient to get tensor injectivity. A finite flat module over a local ring is free by lifting a residue basis and applying Nakayama to the kernel. Flatness computes all pullbacks.

**Checks.**

- Multiplication by ε between two free dual-number modules in degrees −1 and 0 has fibre cohomology k in both degrees. Its cokernel k is not flat, despite constant ordinary fibre dimension.

*Needs:* SchemeAndStackFoundations §2.18, EnhancedDerivedSheaves §E1.8, Mathlib `Module.Flat`, Mathlib `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`.

### 6.2 Comparison of moduli groupoids

For a projective complex scheme X with a polarization fix a class v, a bound algebra, a dimension class d and a weight annihilating d. Suppose the relative transforms between complexes of sheaves and complexes of modules are pullback-compatible quasi-inverses on the relevant relatively perfect complexes, and identify the two semistable and the two stable loci on geometric fibres in both directions. Then over finite type complex schemes they identify the groupoids of flat coherent families and of representation families in vector bundles on those loci, preserving automorphism groups. Any coarse moduli spaces for the corresponding functors are canonically isomorphic (MAI §§2.3, 2.5, 2.7 and Theorem 5.4 (family strengthening)).

Relatively perfect means pseudo-coherent with finite Tor amplitude over the base. Flat families qualify. Use pure sheaves and compare the Hilbert polynomial divided by its positive leading coefficient against every proper nonzero subsheaf for large twists, with ≤ for semistability and < for stability. Require total weight zero and test every nonzero proper submodule with weight ≥0 for semistability and >0 for stability (MAI Definition 2.18). Take the transforms, for example, from a relative form of §1.2 when available. Apply §6.1 to the inverse and to each forward idempotent component. The natural inverse identifications restrict to natural isomorphisms on the groupoids. Descent and the coarse universal property give the assertion. Use this equivalence only to identify the moduli. Supply the integration comparison separately.

**Checks.**

- At weight (−1,1) the triple (1,0,0) between lines has total weight zero and only (0,1) of weight 1 as a nonzero proper subdimension realized by a submodule. Testing zero would reject it. The zero triple admits (1,0) of weight −1.

- A line twist from the base can change the family while preserving all geometric isomorphism classes. On ℙ¹ twisting a constant vertex line by O(1) changes degree from 0 to 1.

*Needs:* §1.2, §2.1, §6.1, SchemeAndStackFoundations §§1.1, 1.18, 1.23, 2.18, EnhancedDerivedSheaves §§E1.8, E1.9, AlgebraicModuliForArithmeticGeometry §1.5.

### 6.3 From stable families to a wall coefficient

Suppose a moduli stack of stable objects over ℂ admits a universal family over a finite type variety M, with scalar automorphisms in families. Require that every family be locally a pullback along its classifying map to M in the fppf topology and that scalar automorphisms act by the usual line twists. Prove the stack is M×B𝔾ₘ. The sheaf of isomorphisms from the pullback is a scalar torsor. Twisting the pullback by this torsor recovers the family by descent, naturally in the base and with all automorphisms. For the universal family in the primitive dimension-vector case see MAI Remark 2.20(4).

Transport through the equivalence of §6.2 when present. Suppose the degree-d coefficient of an integrated middle factor is the Euler-twisted weight of this stack, and d is indecomposable in its positive support monoid. Prove its normalized logarithm contributes y^(χ(d,d)−1)W(M). Apply §5.2 after dividing by the scalar weight. The same computation requires only a piecewise weight identity if no global universal family is given.

**Checks.**

- Tensor a constant simple family by a nontrivial line bundle on the base. Its coarse classifying map stays constant while its isomorphism torsor changes.

*Needs:* §3.1, §5.2, §6.2, StackPointsAndResidualGerbes §2.2.

### Examples

For nonzero m-tuples of arrows between lines, the ratio of the two changes of frame acts freely by scaling. The quotient is projective space of dimension m−1 and the common scalar remains as stabilizer. The normalized primitive coefficient for the arrow Euler form is y^(1−m)W(ℙ^(m−1)).

### Dependencies

§1.2, §2.1, §3.1, §5.2, SchemeAndStackFoundations §§1.1, 1.18, 1.23, 2.18, EnhancedDerivedSheaves §§E1.8, E1.9, Mathlib `Module.Flat`, Mathlib `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`, AlgebraicModuliForArithmeticGeometry §1.5, StackPointsAndResidualGerbes §2.2.

## Downstream consumers

For a new heart, use §3.1a for the filtrations that enter the calculation and §4.3 to compare with the seed when the incoming tests hold. Section 4.5 transports the identification through compatible changes of heart. Sections 5.2 and 6.3 recover the contribution of stable families and §5.4 gives its classical limit. Applications supply their category, stability tests and geometric description of the moduli.

## Scope and ownership

TriangulatedGenerationAndDecompositionsDictionary §3.1 supplies the exceptional basis. DGAInfinity §§5.5, 6.3–6.4 and 10.2 and GrothendieckEulerForms §§2.4–2.5 supply the underlying derived and Euler theory. The exceptional marking and its shifted simple basis are the comparison here. RepresentationTheory/QuiverRepresentations §4.2 owns ordinary reflection. The tilt comparison above takes place in the derived category. A braid move on projectives represents a seed move only with the corresponding shifted dual heart and the simple-class identities of §1.4.

BridgelandStability §§2.1 and 7.1 supply stability and the tilt interface. ScatteringDiagrams §§2.3, 3.1–3.4 and 4.2–4.3 own reconstruction, completion, principal actions and the quantum torus with its dilogarithm. ClusterAlgebras §§3.1–3.2 and 5.1 own signed mutation and classical cluster scattering. Here the KS degree is retained even when the ordinary inner action vanishes. The comparison uses the full weight space. The skew pullback in DM §7.1 requires a nonzero form and cannot detect all labels.

DonaldsonThomasTheoryDictionary §§4.2, 6.1–6.2 supply the complex quiver stacks and motivic Hall product. Here we complete the opposite algebra, treat general exact flags in graded length categories, and establish constructibility and integration for the stated families. CountingBundlesAndHallAlgebrasOfCurves §2.1 supplies mass Fubini. Its §§3.1–3.4, 4.5–4.7 and 8.2 concern curve and Higgs calculations with their own twists and support conditions. The untwisted length-category product above uses quotient first. BRI uses the opposite weight and the opposite flag order. The family theorem strengthens coarse comparisons by identifying all isomorphisms. General vanishing-cycle integration lies outside these conclusions.

## Exact supplier contracts

### From Mathlib

- `Module.Flat` in Mathlib/RingTheory/Flat/Basic.lean tests tensor injectivity on finitely generated inclusions in finite modules. `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing` in Mathlib/RingTheory/Filtration.lean gives separation for a proper ideal on a finite module over a Noetherian local ring.

### From Tau Ceti

- `AlgebraicGeometry.Scheme.Hom.isColimitFppfYonedaAffineCoequalizerCofork` in TauCeti/AlgebraicGeometry/Quotient/EquivalenceRelation.lean represents the fppf quotient for an affine object scheme and an equivalence relation with first projection finite, flat and locally of finite presentation.
- `TauCeti.isEulerAdmissibleOn_isFG_pathAlgebra` and `TauCeti.extEuler_eq_eulerForm_dimVector` in TauCeti/RepresentationTheory/GrothendieckGroup/Quiver/ExtEuler.lean give admissibility and the left-module equality over a field with finite vertex type and finite dimensional path algebra for finitely generated modules.
- `TauCeti.QuiverRep.homDifferential` and `TauCeti.QuiverRep.homEquivKerDifferential` in TauCeti/RepresentationTheory/Quiver/Representation/HomDifferential.lean give the vertex-to-arrow map and its Hom kernel over a field. In the same file `TauCeti.QuiverRep.eulerForm_eq_finrank_hom_sub_finrank_coker` gives the Euler value as Hom dimension minus cokernel dimension for a finite quiver with pointwise finite dimensional ends, allowing cycles.
- `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends` and `TauCeti.QuiverRep.exists_arrowExtension_hom_fixing_ends_iff` in TauCeti/RepresentationTheory/Quiver/Representation/ArrowExtension/Classification.lean present short exact sequences over a field by arrow entries and characterize maps fixing the ends by equality of cokernel classes. With HasExt and enough projectives, `TauCeti.QuiverRep.homDifferentialCokerEquivExt` in TauCeti/RepresentationTheory/Quiver/Representation/ArrowExtension/HomDifferentialExt.lean identifies the cokernel linearly with Ext¹.
- `TauCeti.QuantumTorus.monomial_mul_monomial` in TauCeti/Algebra/QuantumTorus/Basic.lean uses a unit of a commutative semiring and an integral bilinear form on an additive commutative group. The comparison above takes that form alternating.
- `TauCeti.AffineGroupSchemeCat.exists_isClosedImmersion_generalLinear` in TauCeti/Algebra/AlgebraicGroup/Representation/Embedding.lean supplies a closed embedding of an affine group scheme locally of finite type over a field in a general linear group, within one universe.
- In TauCeti/QuantumGroups/QuantumInteger/Laurent/Basic.lean, `TauCeti.laurentQuantumInteger` supplies the Laurent polynomial, `TauCeti.laurentQuantumInteger_natCast_eq_sum` its expansion, `TauCeti.sub_inv_mul_laurentEval_laurentQuantumInteger` its product with `y−y⁻¹` after evaluation and `TauCeti.laurentEval_one_laurentQuantumInteger` its value at one.

### From TauCetiRoadmap.TriangulatedGenerationAndDecompositionsDictionary

§3.1(ii)–(iv) supplies the cone decomposition and the basis of K₀ for a full exceptional collection. Here each division ring is k.

### From TauCetiRoadmap.DonaldsonThomasTheoryDictionary

§4.2 supplies the representation and flag stacks for quivers with relations. §§6.1–6.2 supply relative stack classes and convolution with the subobject first.

### From TauCetiRoadmap.ScatteringDiagrams

§0.1, §0.2, §0.3, §0.4, §0.5, §0.6, §0.7, §0.8, §1.2, §2.1, §2.2, §2.3, §2.4, §3.1, §3.2, §3.3, §3.4, §4.2, §4.3 supply positive cutoffs, BCH limits, path signs, reconstruction, directed completion and principal and quantum actions.

### From TauCetiRoadmap.ClusterAlgebras

§1.5, §3.1, §3.2, §5.1 supply compatibility of quantum frames, signed lattice mutation, transpose convention and classical cluster scattering.

### From TauCetiRoadmap.RepresentationTheory/QuiverRepresentations

§1.1, §3.3, §4.1, §4.2 supply left modules, vertex objects, Cartan conventions, hereditary resolutions over arbitrary fields and ordinary reflection.

### From TauCetiRoadmap.BridgelandStability

§1.1, §2.1, §3.3, §7.1, §8.2 supply bounded hearts, slope stability via a central charge, the simple-class basis for finite length hearts with finitely many simples and tilt conventions.

### From TauCetiRoadmap.EtaleDualityAndPerverseSheaves

§2.3 supplies torsion sequences and the abstract tilt.

### From TauCetiRoadmap.DGAInfinity

§1.2, §5.4, §5.5, §6.3, §6.4, §10.2 supply perfect envelope, generator equivalence and Euler descent for proper dg categories.

### From TauCetiRoadmap.GrothendieckEulerForms

§2.4, §2.5, §4.2, §4.4 supply triangulated relations, perfect resolution comparison and simple pairing.

### From TauCetiRoadmap.SchemeAndStackFoundations

§1.1, §1.5, §1.6, §1.18, §1.19, §1.20, §1.21, §1.23, §2.6, §2.18 supply descent, fibre products, algebraic quotient stacks, coarse universal property, coherent cohomology and derived base change.

### From TauCetiRoadmap.MixedHodgeModulesAndIrregularHodgeTheory

§4.7, §5.1, §5.2 supply strictness, Tate objects, compact support, localization and external products on varieties.

### From TauCetiRoadmap.EnhancedDerivedSheaves

§E1.8, §E1.9 supply perfect complexes, the affine derived comparison and perfect pushforward with proper support and finite relative Tor amplitude.

### From TauCetiRoadmap.StackPointsAndResidualGerbes

§0.5, §2.2, §2.6 supply dense gerbes and neutralization by a section.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§1.3, §1.5, §1.7 supply flags, Hilbert polynomials and rank loci.

### From TauCetiRoadmap.WeilConjectures

§1.7 supplies rational mass for groupoids with finitely many isomorphism classes and finite automorphisms.

### From TauCetiRoadmap.CountingBundlesAndHallAlgebrasOfCurves

§2.1 supplies homotopy-fibre Fubini with the marked-end convention.

## References

- BRI. Tom Bridgeland, [Scattering diagrams, Hall algebras and stability conditions](https://arxiv.org/abs/1603.00416v4), §§2–6, Theorems 1.5 and 11.1, §11.5.
- DM. Ben Davison and Travis Mandel, [Strong positivity for quantum theta bases of quantum cluster algebras](https://arxiv.org/abs/1910.12915v3), §§2.2, 2.4, 6–7 and Appendix A.
- MOU. Lang Mou, [Scattering diagrams of quivers with potentials and mutations](https://arxiv.org/abs/1910.13714v1), §§3–5.
- MAI. Andrea Maiorana, [Moduli of semistable sheaves as quiver moduli](https://arxiv.org/abs/1709.05555v3), §§2.2–2.7 and 5.2–5.3.
- KRE. Andrew Kresch, [Cycle groups for Artin stacks](https://arxiv.org/abs/math/9810166v1), §4.5.
- EKE. Torsten Ekedahl, [The Grothendieck group of algebraic stacks](https://arxiv.org/abs/0903.3143v2), Theorem 1.2.
- XIN. Yexu Xing, [Attractor invariants and refined Donaldson–Thomas invariants of local del Pezzo surfaces](https://hexagonmath.org/pdf/2612.06439), Proposition 3.2 and Lemma 4.1.
