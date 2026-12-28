# Roadmap: fusion categories over arbitrary fields

**Summary.** Over a perfect field, the endomorphism algebra of a simple object in a finite
semisimple linear category is a finite-dimensional division algebra. In a rigid monoidal category
with **split simple unit**, the coefficient of the unit in `S ⊗ Sᵛ` is `dimₖ End(S)`.
Without splitness of the simple unit, that coefficient is
`dimₖ End(S) / dimₖ End(1) = dim_End(1) End(S)`. Thus nonsplit simples give weak diagonal
weights, and scalar extension can split simples and create new simple classes.

Over a perfect field of characteristic different from two, a
finite semisimple rigid linear tensor category with split unit and exactly two simple classes
`1, X`, satisfying `[X]² = n[1]`, has `n = 4ᵐ` and `dimₖ End(X) = n`.
Every `4ᵐ` occurs over a suitable characteristic-zero field; over a number field or `ℝ`, exactly
`n = 1` and `n = 4` occur. The classification uses the central division algebra `End(X)`, its
Brauer class of order dividing two, and the two associator classes after algebraic closure.

BasedRingsAndFusionGradings supplies the finite ordinary-ring comparisons, while
SemisimpleAlgebras supplies division algebras and splitting theory, and
TensorGroupActionsAndEquivariantization supplies scalar extension of linear categories along an
arbitrary field extension. The additive and Karoubi
envelope structures are Tau Ceti's, and TemperleyLieb supplies the extension of monoidal
functors along them; RealSurfacePeriodIndex and BorelRegulators supply the general
Brauer prime-support and number-field inputs.

Layers 0–1 specify weak based rings and nonsplit Grothendieck data. Layer 2 applies scalar
extension and constructs finite semisimple Deligne products over perfect fields. Layer 3 constructs and
classifies the rank-two categories. Layer 4 supplies their arithmetic restrictions and examples.


## Conventions

- A finite semisimple `k`-linear category is abelian, has finite-dimensional Hom spaces and
  finitely many simple isomorphism classes, and every object is a finite sum of simples.
  The base field is perfect unless stated otherwise.
- A simple object is split when `k → End(S)` is an isomorphism. A split category has all
  simples split; this definition does not assume that the field is algebraically closed.
- A multifusion category is finite semisimple, rigid and monoidal with bilinear tensor product.
  A fusion category has simple unit. A **split-unit fusion category** additionally has
  `End(1) = k`; Layers 1.2–1.3 and 3–4 explicitly use this stronger condition.
- Write `w(S) = dimₖ End(S)` for the endomorphism dimension. It is the weak Grothendieck
  weight when the simple unit is split, not the degree of a central division algebra.
  With nonsplit simple unit, use the normalized weight `dim_End(1) End(S)` instead.
- Scalar extension extends Hom spaces and then takes additive and idempotent completion.
- `R_n` has basis `1, x`, duality `xᵛ = x`, and `x² = n·1`, with `n > 0`.
  Its unit and unique other basis element are intrinsic. Every based automorphism is the
  identity, so marked and unmarked categorifications have the same equivalence classes.
- Characteristic two is excluded from the rank-two classification. The higher-rank families
  `R_{p,r}`, `S_k`, `T_k`, `S_{a,b}` are separate subjects.

## Layer 0: positive bases and weak based rings

### 0.1 Positive integral bases

On an existing ring `A`, specify a `ℤ`-basis with nonnegative multiplication coefficients and
nonnegative unit coordinates, using Mathlib `Basis` and `Finsupp`. Define its structure
coefficients and the unit-support functional `τ`, and prove coordinate formulas and invariance
under basis-preserving ring equivalences. The index set can be infinite. Unitality means that
the unit is a single basis vector; it is separate from finiteness.

*Needs:* Mathlib `Basis`, `Finsupp`, `RingEquiv`. Source: [EGNO] Definitions 3.1.1, 3.1.3.

### 0.2 Based duality and weak weights

Equip 0.1 with an involutive basis permutation induced by a ring anti-isomorphism and positive
integer weights `d_i`, with `τ(b_i b_j) = d_i` for `i = jᵛ` and zero otherwise.
Prove invariance of weights under weak-based-ring equivalences and multiplication of weights
under tensor products. Define weak fusion rings to have finite basis and a basis unit.

Prove `d_i = d_{iᵛ}` **for finite basis with a basis unit**. This is a derived finite-ring
theorem, not an axiom or a claim for arbitrary index sets. The proof compares the unit coefficient
of triple products, obtaining `r_k = r_i r_j` whenever `N_ij^k > 0`, where
`r_i = d_i / d_{iᵛ}`. Positive products are nonzero: multiplication by the dual reduces a
putative zero product to one containing a positive multiple of its second factor. Hence powers
of each basis vector have nonempty support, and `r_iᵗ` lies in a fixed finite set for all
positive `t`. Positivity then forces `r_i = 1`. The finite non-basis-unit case is not asserted.

[BasedRingsAndFusionGradings](../BasedRingsAndFusionGradings/README.md) §0.1 owns finite positive
bases and ordinary `BasedRingData`; §§0.1–0.2 here extend the index set and carry duality as a
ring anti-isomorphism and explicit weak weights. The finite weight-one case is a comparison
with its `BasedRingData`, preserving the basis, unit support, duality and coefficients, rather
than a second definition. Its §0.3 owns `DualPositiveRingData`; the forgetful comparison is
stated only for weak fusion rings, since that carrier requires a finite basis and basis unit.
No Perron, grading or central-series theory is duplicated.

*Needs:* 0.1; BasedRingsAndFusionGradings §§0.1, 0.3 for the finite comparisons.
Source: [EG] Definition 4.1 (weak **unital** based rings, without a finite-basis requirement);
[EGNO] §§3.1, 3.8. The finite weight-symmetry proof is the derived argument above.

### Checks

- Group-ring bases have weight one. `x² = 4` has weights `1, 4` and is not ordinary based.
- Tensor products have weight `d_i e_j`, not `d_i + e_j`.
- Let `A` be the `ℤ`-span of the indicator functions `b_(a,b,c)` of the curves
  `uᵃ = c·vᵇ` in `ℂˣ × ℂˣ`, where `a, b ≥ 1` are coprime and `c ∈ ℂˣ`.
  Multiplication is convolution `(f ∗ g)(u,w) = Σ_v f(u,v)g(v,w)`; each sum is finite.
  Distinct curves have finite intersections, giving independence of their indicators;
  composition is a finite sum of such curves with positive integral multiplicities.
  The unit is `b_(1,1,1)`, transposition sends `(a,b,c)` to `(b,a,c⁻¹)`, and weight is `b`.
  In this infinite weak unital ring, the basis curve `u = v²` has weight
  two, while its transpose `u² = v` has weight one: their products are respectively `2·1`
  and `1 + b_(1,1,−1)`. It satisfies the weak unital axioms and refutes unrestricted symmetry.

## Layer 1: nonsplit finite semisimple categories

### 1.1 Split simples and division endomorphisms

Define split objects using bijectivity of the scalar map. Consume Mathlib's Schur lemma
`CategoryTheory.isIso_iff_ne_zero` and its `DivisionRing (End S)` instance from
`Mathlib/CategoryTheory/Preadditive/Schur.lean`. Supply the finite-dimensional `k`-algebra
structure and the split identification with `k`. Prove invariance under linear equivalences.

For every object of a rigid `k`-linear monoidal category, construct the linear opposite-algebra
comparison `End(Xᵛ) ≃ₖ End(X)ᵐᵒᵖ`, and deduce equality of endomorphism dimensions.
This argument does not require simplicity or a finite set of simple classes.

*Needs:* the Schur declarations above; Mathlib `CategoryTheory.RigidCategory`,
`CategoryTheory.rightAdjointMate`, `DivisionRing` and
`FiniteDimensional`; PivotalSpherical §§3.1–3.4 for the split comparisons.
Source: [EGNO] §§1.8, 4.16.

### 1.2 Multiplicity of the tensor unit

In a finite semisimple rigid category with split simple unit, use the rigid linear Hom
equivalence to identify `(1 ⟶ S ⊗ Sᵛ) ≃ₗ End(S)` for simple `S`.
The unit multiplicity in `S ⊗ T` vanishes unless `T ≅ Sᵛ`, when it is `dimₖ End(S)`.
Prove independence of representatives and the passage from Hom dimension to decomposition
multiplicity. For a simple unit that is not split, state the corresponding multiplicity as
`dim_End(1) End(S)` and prove `multiplicity · dimₖ End(1) = dimₖ End(S)`.

*Needs:* 1.1; `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`,
`TauCeti.simpleMultiplicities`; `TauCeti.tensorLeftHomLinearEquiv` and
`TauCeti.tensorRightHomLinearEquiv` from `Monoidal/Rigid/Preadditive.lean`.
Source: [EG] Proposition 4.2, p. 14 (positivity); [EGNO] §4.16, p. 88 (the split-unit value).

### 1.3 The weak Grothendieck ring

For a finite semisimple rigid category **with split simple unit**, equip the split Grothendieck
group with the basis of simple classes, duality and weights `dimₖ End(S)`, proving the weak
fusion-ring axioms through 1.2. It is ordinary based exactly when all simples are split.
For nonsplit simple unit, give the normalized-weight comparison of 1.2 instead of using the
unnormalized dimensions. Prove functoriality for linear tensor equivalences; an arbitrary tensor
functor need not preserve the simple basis.

Generalize the split-simple assumptions of the existing split interfaces explicitly;
those declarations supply the comparison, not the nonsplit result.

*Needs:* Layer 0, 1.1–1.2; `TauCeti.SplitK0`, `TauCeti.fusionCoeff`,
`TauCeti.SimpleClasses`, `TauCeti.simpleMultiplicities`.

### Checks

- In real representations of `C₃`, the rotation simple has endomorphisms `ℂ`, weight two,
  and splits into two characters after complexification. A quaternionic real simple has weight
  four, not degree two.
- Finite-dimensional complex vector spaces regarded as an `ℝ`-linear category have
  `dim_ℝ End(1) = 2` but `[1]² = [1]`. The normalized weight is one; using two fails.
- Over an algebraically closed field the split-unit theory recovers ordinary based rings.

## Layer 2: scalar extension and splitting

### 2.1 Scalar extension and finite semisimple products

For `k → K`, the scalar extension `C_K` is that of TensorGroupActionsAndEquivariantization
§5.1, which states it for an arbitrary extension of fields: the idempotent completion of the
category with Hom spaces `K ⊗ₖ Hom(X,Y)`, its universal property with restriction of scalars
explicit, and the induced `K`-linear monoidal, braided and rigid structures. That section owns
the construction; no finiteness, separability or split unit is assumed for it. Construct here
the new comparisons for scalar extension, duals, tensor equivalences and towers of fields.

Supply the finite algebra model over the perfect base field here: for representatives `S_i`,
`P = ⊕ S_i` is a projective generator, and `Hom(P,−)` identifies the category with finite
right modules over `End(P)` (or left modules over its opposite). Its construction follows the
progenerator argument of FiniteTensorAndExactModuleCategories §0.1 without using algebraic
closedness; no assertion about split simples is imported from that roadmap.

Construct the finite semisimple Deligne product over the perfect field as the additive
Karoubi envelope of the `k`-linear tensor product, consuming the same envelope instances and
TemperleyLieb extension property. Supply its bilinear right-exact universal property and
algebra-model comparison. Its semisimplicity follows from separability of the
finite semisimple algebra models. For simple `S, T`, the external product has endomorphism
algebra `End(S) ⊗ₖ End(T)`; decompose it by that algebra's Wedderburn blocks.
Do not assert that every `S ⊠ T` is simple. Prove compatibility with scalar extension using
the algebra-model and universal-property comparisons.

*Needs:* TensorGroupActionsAndEquivariantization §5.1 for the scalar extension and its
universal property; Mathlib scalar extension and idempotent completion; TemperleyLieb §§7.1, 8.1;
Tau Ceti `CategoryTheory.Mat_.instMonoidalCategory`, `CategoryTheory.Mat_.instMonoidalPreadditive`,
`CategoryTheory.Mat_.embeddingMonoidal`, `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`,
`CategoryTheory.Idempotents.Karoubi.instMonoidalPreadditive`,
`CategoryTheory.Idempotents.toKaroubiMonoidal`, `CategoryTheory.Idempotents.Karoubi.instRigidCategory`;
RepresentationTheory/SemisimpleAlgebras Layer 2 for finite semisimple algebra models;
FiniteTensorAndExactModuleCategories §0.1 for the progenerator proof pattern only.
Source: [EG] §3.1; [EGNO] §4.16. The perfect-field product is an explicit target here.

The scalar-Hom construction is supplied by
[TensorGroupActionsAndEquivariantization](../TensorGroupActionsAndEquivariantization/README.md)
§5.1, which owns it for an arbitrary extension of fields. That roadmap's Layer 5 then fixes a
finite Galois extension `L/K` with group `Γ`, uses the construction to carry a semilinear action
and descent, and derives semisimplicity of the extension from separability of `L/K`. Here the
extension `k → K` is arbitrary, and neither separability nor a split unit is used for the
construction or its universal property. Perfectness, or separability of the simple endomorphism
algebras, enters only the semisimplicity assertions of this layer.

The same construction has a third specification, the module-object model of
[TannakianCategories](../TannakianCategories/README.md) §4.1: for a finite-dimensional
commutative `k`-algebra `A`, the category of pairs `(X, α : A → End X)`, with
`A ⊗ₖ Hom(X,Y) ≅ Hom(iX, iY)`, which is a tensor category over a finite separable extension.
That roadmap owns scalar extension of tensor categories in its sense, and
TensorGroupActionsAndEquivariantization §5.1 proves the two models agree for abelian
categories and a finite separable extension. Neither its hypotheses nor its conclusion is used
here: `K/k` is an arbitrary field extension, not assumed finite or separable, and Layers 0–2
do not assume `End(1) = k`.

### 2.2 Splitting a simple object

For perfect `k` and a finite separable extension splitting `End(S)`, relate the decomposition of
`S_K`, its orbit size and common multiplicity to the Wedderburn decomposition of
`K ⊗ₖ End(S)`, including noncentral endomorphism algebras. All simple endomorphism algebras
become scalar over an algebraic closure. Over a nonperfect field, require separability of the
simple endomorphism algebras; arbitrary scalar extension need not preserve semisimplicity.

*Needs:* 2.1; RepresentationTheory/SemisimpleAlgebras Layer 2;
RepresentationTheory/SemisimpleAlgebras §§4.1–4.3, 6.2;
Mathlib `FiniteDimensional`, `Algebra.IsSeparable`, `IsGalois`.
Source: [EG] §3.1 and the proof of Theorem 4.3; [EGNO] §4.16.

For a finite Galois splitting field `L/k`, compare the simple-orbit formula with
TensorGroupActionsAndEquivariantization §5.5(c).
Writing `S_L = m · ⊕_{T ∈ O} T`, the split case has `End(T) = L` and
`L ⊗ₖ End(S) ≅ ∏_{T ∈ O} M_m(L)`, so `dimₖ End(S) = |O| m²`. In the general
descent formula there, `m = ind(Δ) / ind(D)`, with `D` the endomorphism division algebra
of an `L`-simple and `Δ` that of the descended simple, each index taken over the centre of
that algebra. In the split case `D = L`, so `ind(D) = 1` and `m = ind(Δ)`; in general
`ind(D) = 1` exactly when `D` is commutative, that is when `D` equals its centre, which does
not require `D = L`. The first Check of that section is such a case, in its own notation:
for `Rep(C₃)` over `L = ℚ(√2)` descended to `ℚ`, the nontrivial simple has
`D = ℚ(√2, ζ₃) ≠ L`, so it is not split, yet `ind(D) = 1` and `m = 1`.
For a finite separable splitting extension which is not Galois, make the orbit comparison
in a finite Galois closure. These comparisons impose no new characteristic restriction.

### 2.3 Grothendieck data under scalar extension

Construct the decomposition map, preserving products and duality. Express each source simple
as a common multiplicity times the sum over a Galois orbit of absolutely simple objects, and
recover its weak weight. State exactly when this map preserves the basis; generally it does not.

*Needs:* 1.3, 2.1–2.2.

### Checks

- `ℂ ⊗_ℝ ℂ ≅ ℂ × ℂ`. Consequently an external product of two nonsplit real simples
  with endomorphisms `ℂ` decomposes, refuting the algebraically closed simple-product rule.

## Layer 3: the rank-two weak fusion rings

### 3.1 The ring and categorical consequences

Construct `R_n`, and for a categorification prove `End(X)` is a central division algebra `Q`,
`Q ≃ₖ Qᵐᵒᵖ` and `dimₖ Q = n`. After algebraic closure, write `X_K` as `ℓ` copies of the
sum over one Galois orbit. The equation `X_K² = n·1` forces a single invertible object `Z`
with `Z² = 1`, so `n = ℓ²` and `End(X) ⊗ₖ K ≅ M_ℓ(K)`.
In the ordinary fusion ring after scalar extension, every product of two orbit members
has support only at the unit, because coefficients are nonnegative. Nonzero products and
the unit-coefficient duality rule force every pair to be dual partners; hence the orbit
has one member. This derives the single-object assertion from the fusion equation.
The latter algebra isomorphism proves centrality by scalar extension of the center; Schur's
lemma alone does not. Duality gives the opposite-algebra equivalence and period dividing two.

*Needs:* Layers 1–2; RepresentationTheory/SemisimpleAlgebras §§4.1–4.4.
Source: [EG] Theorem 4.3(i), proof, pp. 14–15.

### 3.2 Construction from a two-torsion division algebra

For central division `Q` with period dividing two, construct `D_Q^+` and `D_Q^-` by Brauer-class
descent of the two `C₂`-graded categories, as in [EG] §3.7, Example 3.11 (arXiv v2, p. 11),
and the proof of Theorem 4.3 (p. 15).
The positive sign becomes untwisted `Vec_{C₂}` after algebraic closure; the negative sign
becomes `Vec_{C₂}` with its nontrivial associator class. Use finite-dimensional `k`-vector
spaces in degree zero and finite-dimensional right `Q`-modules in degree one. For the
odd-odd tensor product, choose `Q ⊗ₖ Q ≅ M_N(k)`, where `N = dimₖ Q`, and use its Morita
equivalence with vector spaces. Supply compatible associator/descent data, prove the pentagon
and rigidity, and prove independence of splitting choices. The simple classes are `1, X`,
with `End(X) ≃ₖ Q` and `X² = (dimₖ Q)·1`. Prove equivalence classification and, for `Q = k`,
recover both pointed categories.
Over an algebraically closed field `K` of characteristic different from two, every fusion
category with split simple unit, simple classes `1, Z` and `Z² = 1` is equivalent to exactly
one of `Vec_{C₂}` and `Vec_{C₂}^ω`, where `ω` represents the nontrivial associator class
([EG] §4.2.1, arXiv v2, p. 14). Choose a skeleton and normalize the unit constraints. The
remaining associator is a normalized 3-cocycle; the pentagon at `(g,g,g,g)` gives
`ω(g,g,g)² = 1`, and normalized 3-coboundaries have value one at `(g,g,g)`. Thus the two
signs are the complete invariant in every characteristic different from two. This supplies
the pointed converse used by 3.3, including positive characteristic.
ConcreteFusionCategories §0.1 supplies the characteristic-zero comparison over an
algebraically closed field; it does not supply the positive-characteristic case.

*Needs:* 3.1; RepresentationTheory/SemisimpleAlgebras §§6.1–6.2;
PivotalSpherical §8.1 for the construction and cohomologous-cocycle equivalence;
ConcreteFusionCategories §0.1 for the characteristic-zero converse comparison.
Source: [EG] §3.7, Example 3.11, and Theorem 4.3(i)–(ii), with characteristic different from two.

### 3.3 Classification

Every categorification of `R_n` is equivalent to exactly one `D_Q^±`, modulo algebra equivalence
of the division representative and the associator class. Marked and unmarked equivalence classes
coincide, since `R_n` has no nontrivial based automorphism. Describe tensor autoequivalences
separately; equality of equivalence classes does not assert triviality of autoequivalences.
The classification is over every perfect field of characteristic different from two,
including positive characteristic, using the pointed converse of 3.2.

*Needs:* 3.1–3.2; RepresentationTheory/SemisimpleAlgebras §6.1 for unique division
representatives; ConcreteFusionCategories §0.1 for the characteristic-zero comparison.
Source: [EG] §3.7, Example 3.11, and Theorem 4.3(i)–(ii).

## Layer 4: arithmetic restrictions and examples

### 4.1 The fourth-power restriction

Consume the equality of prime supports of period and index from RealSurfacePeriodIndex §0.12.
For a central division `Q`, its index is `deg(Q) > 0`. If its period divides two, every prime
dividing its index is two, hence `deg(Q) = 2ᵐ` and `dimₖ Q = 4ᵐ`. Apply 3.1 to obtain
the full categorical necessity statement `n = 4ᵐ` together with `dimₖ End(X) = n`.
For period one the division representative is `k`, so `m = 0` is included.
The general period–index theorem belongs to RealSurfacePeriodIndex.

*Needs:* 3.1; RealSurfacePeriodIndex §0.12; RepresentationTheory/SemisimpleAlgebras §4.2
for degree squared equals dimension. Source: [EG] Theorem 4.3(iii) and Theorem 4.4.

### 4.2 Existence of every fourth power

Over `ℂ(a₁,…,aₘ,b₁,…,bₘ)`, prove the tensor product of the generic quaternion algebras
`(a_i,b_i)` is division of dimension `4ᵐ`, with period dividing two, exactly two for `m ≥ 1`.
For `m = 0` it is the empty tensor product `ℂ`, of degree and dimension one and period one.
Apply 3.2 to obtain `R_{4ᵐ}`; `m = 1` is the generic quaternion example.

For the division input, embed this rational function field into an iterated Laurent-series
field in the same `2m` parameters. Its ordered valuation group is `ℤ^(2m)`. Assign the
two quaternion generators for each pair half the corresponding parameter values. The
`4ᵐ` standard monomials have distinct values modulo `ℤ^(2m)`, so each nonzero linear
combination has a unique lowest-value term. Products of lowest terms are nonzero, proving
no zero divisors; finite dimension then proves division. Faithful scalar extension descends
this conclusion to the rational function field. Quaternion conjugation gives the
opposite-algebra comparison, so the period divides two. For `m ≥ 1`, division and dimension
greater than one exclude the trivial Brauer class, giving period exactly two.
This argument is the algebraic target owned here, independently of the categorical 3.2.

*Needs:* 3.2; generic quaternion division and tensor-product independence.
Source: [EG] Theorem 4.3(vi), proof, p. 15.

### 4.3 Number fields and the real field

For number fields, period equals index implies that the division representative of a class of
period dividing two has degree one or two. For `ℝ`, use `Br(ℝ) ≅ ℤ/2ℤ` with representatives
`ℝ` and `ℍ`. Thus any rank-two categorification has `n = 1 ∨ n = 4` and
`dimₖ End(X) = n`. Conversely the scalar representative and a quaternion division algebra
give both values. Existence of a quaternion division algebra over every number field is a
separate input, supplied by BorelRegulators §3.2 with degree parameter `a = 2`.
BorelRegulators consumes ClassFieldTheory's Albert–Brauer–Hasse–Noether theorem for these inputs.

*Needs:* 3.2–3.3; RepresentationTheory/SemisimpleAlgebras §6.4;
BorelRegulators §§3.1–3.2 (period equals index and division-algebra existence).
Source: [EG] Theorem 4.3(v).

### Checks

- `Q = ℝ` has degree one, dimension one, period one; `Q = ℍ` has degree two, dimension
  four, period two. Endomorphism dimension is not the degree.
- A biquaternion division algebra over a suitable function field has period two, degree four
  and dimension sixteen. The number-field conclusion does not hold for every perfect field.
- Matrix algebras have the same Brauer class as their division representative but cannot be
  a simple object's endomorphism division algebra unless their matrix size is one.

## Scope and ownership

Layers 0–1 develop weak weights and nonsplit Grothendieck data, with finite ordinary-ring
comparisons supplied by BasedRingsAndFusionGradings. Layer 2 retains arbitrary field extension,
perfect-field finite algebra models and Deligne products, including noncentral endomorphism
algebras and nonsimple external products. Sections 3.2–3.3 retain the full perfect-field
classification in characteristic different from two. The general period–index theorem remains
with RealSurfacePeriodIndex; §4.1 owns only its two-power consequence.

TensorGroupActionsAndEquivariantization §5.1 owns the scalar-Hom construction and its
universal property, for an arbitrary extension of fields, and §2.1 consumes it. That roadmap's
§§5.1 and 5.5(c) also own finite Galois semilinear actions and simple-orbit descent; §2.2
compares its split and nonsplit multiplicities with §5.5(c) and proves nothing that section
states. Those two sections cite this roadmap only to describe these applications.

TannakianCategories Layer 4 owns modules in a tensor category and scalar extension of tensor
categories in its sense, along a finite separable extension or for Tannakian categories. That
model is cited as the boundary in §2.1 and is not consumed: it assumes a finite-dimensional
commutative algebra and a split unit, and neither assumption is available here.

PresentationsOfMonoidalCategories keeps the split F- and R-matrix theory. Nonsplit presentations
need bimodules over the endomorphism division algebras. TensorMoritaAndCentres and
FusionExtensionsAndBrauerPicard can consume Layer 2 for changing fields;
arbitrary nonabelian-cohomological forms are outside this roadmap.

## Exact supplier contracts

### From BasedRingsAndFusionGradings

Sections 0.1 and 0.3 supply the finite ordinary-ring and dual-positive comparisons;
this roadmap supplies weak weights and the finite unital symmetry proof.

### From TensorGroupActionsAndEquivariantization

Section 5.1 supplies the scalar extension: the idempotent completion of the category with Hom
spaces `K ⊗ₖ Hom(X,Y)`, its restriction-of-scalars universal property and the induced monoidal,
braided and rigid structures, for an arbitrary extension of fields. Section 2.1 consumes them.
Section 5.5(c) is the descent formula that §2.2 compares with.

### From Mathlib and Tau Ceti

Mathlib's Schur declarations supply invertibility and the division-ring instance.
`TauCeti.IsFiniteSemisimpleCategory` supplies decompositions; `TauCeti.SimpleClasses`,
`TauCeti.simpleMultiplicities`, `TauCeti.SplitK0` and `TauCeti.fusionCoeff` supply the split
interfaces to generalize and compare. Tau Ceti's `Mat_` and `Karoubi`
monoidal/preadditive/rigid instances and their monoidal embeddings supply the envelope structures.

### From RepresentationTheory/SemisimpleAlgebras

Layer 2 supplies Wedderburn decomposition, §§4.1–4.4 scalar extensions, §6.1 division
representatives, §6.2 splitting, and §6.4 the real Brauer group.

### From FiniteTensorAndExactModuleCategories

Section 0.1 supplies the progenerator proof pattern for the perfect-field algebra model in §2.1.
Its algebraically closed simple-product statements are not used for nonsplit external products.

### From TemperleyLieb

Sections 7.1 and 8.1 supply monoidal linear lifts and extension along the additive and Karoubi
envelopes, used for the Deligne product in §2.1. The scalar-Hom and restriction-of-scalars
universal property that §2.1 consumes is TensorGroupActionsAndEquivariantization §5.1's, and
is distinct from that envelope extension property.

### From PivotalSpherical and ConcreteFusionCategories

PivotalSpherical §8.1 supplies pointed construction and cohomologous-cocycle equivalence.
ConcreteFusionCategories §0.1 supplies the converse over an algebraically closed field of
characteristic zero. Section 3.2 states the pointed `C₂` converse over algebraically closed
fields of characteristic different from two; §3.3 uses it for the perfect-field classification.

### From RealSurfacePeriodIndex and BorelRegulators

RealSurfacePeriodIndex §0.12 supplies general period–index prime support;
BorelRegulators §§3.1–3.2 supply the number-field restriction and its converse examples.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS Mathematical
  Surveys and Monographs 205 (2015), especially §§4.1, 4.16.
- [EG] P. Etingof and S. Gelaki, *Descent and Forms of Tensor Categories*, International
  Mathematics Research Notices **2012**, no. **13**, **3040–3063**;
  DOI [10.1093/imrn/rnr119](https://doi.org/10.1093/imrn/rnr119),
  [arXiv:1102.0657v2](https://arxiv.org/abs/1102.0657v2), §§3–4.
- [CatLib] Ce Shen, [*CatLib*, `CatLib/FusionRing/PositiveBasis.lean` at `828e6f1`](https://github.com/shencebebetterme/CatLib/blob/828e6f106ffc1d3b585c801ccd17671223b09163/CatLib/FusionRing/PositiveBasis.lean).
  The positive-basis, duality and weak-weight target carriers overlap this source, including
  the unit-support functional. This is a source/interface reference, not a library dependency.
  The file declares Ce Shen's copyright; no project license was located at that head, and
  redistribution permission remains unverified. The source permission question remains open.
