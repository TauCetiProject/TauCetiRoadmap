# Roadmap: Hopf algebra braidings, ribbon structures and doubles

**Summary.** This roadmap connects algebraic R-matrices with braidings on
representation categories. A quasitriangular Hopf algebra gives a braiding;
a compatible ribbon element gives a ribbon structure. For a finite-dimensional
Hopf algebra, its Drinfeld double has a factorizable R-matrix and its finite
representation category is braided equivalent to the centre of the original
representation category. None of these assertions assumes semisimplicity.

QuantumGroups supplies finite Hopf-module tensor products and duals;
HopfologicalAlgebra supplies finite Hopf structure results;
NonsymmetricTannakaReconstruction §5.4 supplies general Yetter–Drinfeld modules. NonsymmetricTannakaReconstruction supplies the finite reconstruction
used to compare the coordinate double with the categorical one. The results
feed QuasiHopfAlgebrasAndTwists and GenericQuantumGroupTensorCategories.
Layer 0 fixes representation and duality comparisons, Layer 1 develops
R-matrices and their categorical dictionary, Layer 2 develops ribbon
structures, and Layer 3 constructs and compares doubles.
The finite-group example also compares actual simple modules and the
CGR finite modular matrices over ℂ, with their precise normalization.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. Drafting was AI-assisted.

## Conventions

- Let `k` be a field. Use Mathlib's `Bialgebra`, `HopfAlgebra`, tensor products
  and algebra homomorphisms. Finite-dimensionality is stated on each result
  that needs it; the basic R-matrix theory does not require it.
- `Rep_fd(H)` means finite-dimensional left modules. For arbitrary `H`,
  rigidity uses a bijective antipode. Finite-dimensional Hopf algebras have
  a bijective antipode by the HopfologicalAlgebra supplier.
- Write `R = Σ a_i ⊗ b_i`. The convention is
  `Δᵒᵖ(h)=R Δ(h) R⁻¹`, `(Δ⊗id)R=R₁₃R₂₃`, and
  `(id⊗Δ)R=R₁₃R₁₂`. The braiding is `τ ∘ R`, namely
  `x⊗y ↦ Σ b_i y ⊗ a_i x`.
- A half-braiding in Mathlib's centre has direction `Z⊗X → X⊗Z`.
  EGNO's centre uses `X⊗Z → Z⊗X`. Every centre comparison must state the
  inversion and the induced braiding/opposite comparisons explicitly.
  Put `e_{X,Z}=γ_{Z,X}⁻¹`. The monoidal inversion comparison sends
  EGNO's `c_{Z,W}=e_{Z,W}` to `γ_{W,Z}⁻¹`, the reverse of the
  Mathlib-centre braiding `γ_{Z,W}`.
- The Drinfeld element is `u=Σ S(b_i)a_i`. A ribbon element is an invertible
  central `v` with `ε(v)=1`, `S(v)=v`,
  `Δ(v)=(v⊗v)(R₂₁R)⁻¹` and `v²=uS(u)`. Its categorical twist is the action
  of `v⁻¹`, not `v`.
- Define factorizability by invertibility of the linear Drinfeld map
  `H* → H`, `f ↦ (id⊗f)(R₂₁R)`. This is a finite-dimensional definition.
  Do not identify it with a categorical nondegeneracy theorem without
  a comparison proof and its hypotheses.

## Layer 0: representations and finite dual comparisons

### 0.1 Underlying tensor and rigid categories

Consume QuantumGroups §8.5 and the `TauCeti.FiniteHopfModuleCat`
subcategory and monoidal forgetful API. Consume the all-module tensor
structure of HopfologicalAlgebra §2.1. State only the extra exact
`k`-linear and rigid comparison refinements between these existing models. Preserve
associators, unitors and both duals under these comparisons. Separate
bialgebra monoidality from antipode-dependent rigidity; no braiding is
assumed here. Reuse existing Hopf-algebra/category equivalences rather than
introducing incompatible carriers. *Needs:* existing modules, monoidal
functors and the two named suppliers. Source: [EGNO] §§5.2–5.3.

### 0.2 Pairings and opposite structures

Consume the Hopf structure on the finite linear dual. Prove the required
evaluation, dual-basis and naturality identities, including independence
of the coevaluation tensor from the chosen basis. Provide opposite-algebra
and opposite-coalgebra adapters, with the correct `S⁻¹` where needed.
The adapter cannot replace `H*cop` by `H*` in a double. *Needs:* 0.1,
finite-dimensional linear duality and the existing finite-dual Hopf API.
Source: [EGNO] §5.2 and Proposition 7.14.3.

## Layer 1: quasitriangular and coquasitriangular structures

### 1.1 R-matrices and their API

Define an R-matrix (`RMat` in `Suggested.lean`) as a unit of `H⊗H`
satisfying the three displayed identities. Prove the counit identities, antipode inverse formulas,
Yang–Baxter equation, and transport along Hopf isomorphisms. Construct
the braiding on all left modules, and its restriction to finite modules.
Prove naturality, both hexagons, the inverse formula and compatibility
with the forgetful tensor functor. Triangular means `R₂₁R=1`; prove it
is equivalent to symmetry on all modules; for finite-dimensional `H`,
the same equivalence holds on finite modules. For arbitrary `H`, restriction
to finite modules supplies only the forward implication. The R-matrix
`(R₂₁)⁻¹` gives the reversed braiding. *Needs:* 0.1 and tensor algebra
leg-placement maps. Source: [EGNO] Definition 8.3.1, Remark 8.3.2 and Example 8.3.4;
[Kassel] Chapter VIII.

### 1.2 Recovering an R-matrix

For the category of all left modules, recover `R` from the braiding on
the regular module by evaluation at `1⊗1`, and prove that naturality
forces the formula on all modules. Establish inverse constructions,
not only an existence result. If `H` is finite-dimensional, prove the
same dictionary for `Rep_fd(H)`, since the regular module is then an
object of that category. The native `exists_equiv_rMat_braidedCategory`
selects an equivalence with the pure-tensor formula `Σ b_i y ⊗ a_i x`,
rather than just an unspecified bijection. Its signature takes `k` and `H`
in one universe; the general carriers allow independent
universes. Do not apply this argument to only finite
modules over an infinite-dimensional algebra: their braiding can come
from a completed R-matrix. *Needs:* 1.1. Source: [EGNO] §8.3.

### 1.3 Finite-dual comparison with coquasitriangular structures

Consume the convolution-invertible R-form, its multiplication identities
and the braided reconstruction dictionary of NonsymmetricTannakaReconstruction
Layer 3. Supply left `H`-comodules ↔ right `H^cop`-comodules by flipping
the coaction, with the corresponding R-form argument flip. Finite left
`H`-modules instead identify directly with right `H*`-comodules; their
R-form is `r(f,g)=(f⊗g)(R)`. State these distinct comparisons separately.
For left comodules, use the
corrected braiding `x⊗y ↦ R(y₋₁,x₋₁)y₀⊗x₀`. Prove its naturality,
hexagons and inverse, and the corresponding cotriangular/symmetric
criterion. For finite-dimensional `H`, prove the dual dictionary with
quasitriangular structures, preserving the stated coaction and tensor
conventions. Include morphisms, base extension and comparison with
finite duals. *Needs:* 0.2, 1.1, comodule tensor products and
NonsymmetricTannakaReconstruction Layer 3. Source: [EGNO]
§8.3, including the corrections to Examples 8.3.20–22.

## Layer 2: Drinfeld elements and ribbon representations

### 2.1 The Drinfeld element and pivotal action

Define `RMat.u` and prove invertibility of `u` and
`S²(h)=u h u⁻¹` (`RMat.antipode_sq`), and separately the coproduct
identity for `u`. Identify its action with the categorical Drinfeld morphism
through the concrete module duals. For a ribbon element `v`, prove
`g=u v⁻¹` is grouplike and implements `S²`. Consume the associated
pivotal structure of QuantumGroups §8.5 and
`TauCeti.FiniteHopfModuleCat.unitEvalNatIso` and
`TauCeti.FiniteHopfModuleCat.unitEvalNatIso_isMonoidal`;
prove the new identification with the Drinfeld element and twist here. Include the naturality and monoidality comparisons;
an inner square of the antipode alone is not a pivotal structure.
*Needs:* 1.1, rigid module comparisons and the existing Drinfeld-morphism
and pivotal-category API. Source: [Kassel] Chapter XIV; [EGNO] §§8.9–8.11.

### 2.2 The ribbon dictionary

On all left modules construct the balanced twist from a central unit
`v` satisfying `ε(v)=1` and `Δ(v)=(v⊗v)(R₂₁R)⁻¹`, with twist the
action of `v⁻¹`. Recover this central unit from a natural balanced twist
by evaluation on the regular module and prove inverse constructions.
All modules are not asserted rigid, so this is a balanced dictionary.

For finite-dimensional `H`, `Rep_fd(H)` is rigid and contains the regular
module. Prove that dual compatibility is equivalent to `S(v)=v`, giving
the ribbon dictionary on finite modules. Prove `v²=uS(u)` and `ε(v)=1`
as consequences where redundant, not independent existence assumptions.
For infinite-dimensional quasitriangular `H`, a ribbon element
gives a ribbon structure on `Rep_fd(H)` (its antipode is bijective by 2.1); no converse from just finite
modules is claimed. Give separate left/right traces through the pivot `g`,
then compare the supplied pivotal/ribbon APIs.
*Needs:* 2.1 and the finite rigid comparisons of 0.1.
Source: [EGNO] Definition 8.11.1, Proposition 8.11.2 with corrected inverse
of `v`; [Kassel] Chapter XIV.

## Layer 3: the finite Drinfeld double

### 3.1 Categorical and coordinate constructions

For finite-dimensional `H` over any field `k`, first construct the
coordinate algebra on `H⊗H*cop` with multiplication [EGNO] (7.47),
prove its associativity, Hopf structure, factor injections and cross
relation (7.46). Identify its finite modules with `Z(Rep_fd(H))` by the
regular-module half-braiding construction: evaluating at `1⊗z` gives
the `H*cop`-action, and `H`-linearity gives the cross relation (7.46).
This finite-dimensional
coordinate algebra supplies finiteness of the centre over the same `k`.
Prove exactness of `Z(Rep_fd(H)) → Rep_fd(H)` directly: kernels and
cokernels of central morphisms inherit their half-braidings because tensoring
is exact in both variables. These constructions supply the hypotheses of
finite reconstruction without an algebraically closed-field restriction.

Use the exact faithful composite
`Z(Rep_fd(H)) → Rep_fd(H) → Vec_fd(k)` and finite Hopf reconstruction
to construct its endomorphism Hopf algebra. Compare it with the coordinate
`D(H)` through the equivalence preserving the forgetful functor. The
TensorMoritaAndCentres §3.1 finite-centre construction supplies the separate
general comparison when `k` is algebraically closed.
Implement the opposite/inversion
adapters required by the half-braiding convention, and record their
effect on multiplication, coproduct, antipode and canonical R-matrix.
The inversion comparison is tensor but reverses the braiding: if `R_E`
is the R-matrix for the EGNO-centre presentation, the corresponding
Mathlib-centre R-matrix on the same Hopf algebra is `(R_E)₂₁⁻¹`.
Prove this equality on regular modules; do not assert the inversion
comparison is braided with the unchanged `R_E`.
Prove the cross-relation universal property, injectivity of both factors,
the vector-space factorization and `dim D(H)=(dim H)²`. A basis-dependent
presentation must be compared with the basis-independent construction.
*Needs:* 0.2, 1.2 and NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4
for finite Hopf reconstruction; TensorMoritaAndCentres §3.1 only for the
algebraically closed-field comparison. Source: [EGNO] Definition 7.14.5,
Proposition 7.14.6, Exercise 7.14.7 and Proposition 7.14.8.

### 3.2 Braided equivalence and factorizability

Recover the canonical R-matrix from the centre braiding by 1.2, identify
its coordinate coevaluation expression through 3.1, and prove
`Rep_fd(D(H)) ≃ Z(Rep_fd(H))` as braided monoidal categories. Compare
with the general left-left Yetter–Drinfeld model of
NonsymmetricTannakaReconstruction §5.4, whose braiding is
`v⊗w ↦ v₋₁⋅w⊗v₀`, transporting its
action/coaction convention explicitly. Prove that the Drinfeld map of
`D(H)` is bijective by its coordinate formula. No semisimplicity or
ribbon element is needed for this result; do not assert every double
has a ribbon element. *Needs:* 1.2, 3.1, the existing centre braiding and
NonsymmetricTannakaReconstruction §5.4.
Source: [EGNO] §§7.14–7.15, Proposition 8.3.8 and
Exercise 8.6.4(i) for factorizability; [Kassel] Chapter IX.

## Worked examples

- The cocommutative group algebra has `R=1⊗1`; its finite modules have
  their ordinary symmetric tensor product.
- For `k[C₂]` in characteristic different from two, compare the ordinary
  R-matrix with the super R-matrix of [EGNO] Example 8.3.6. They yield
  different symmetry data on the same underlying module category. For
  the super R-matrix, `u=g`. The choice `v=1` gives pivot `g`, odd
  dimension `−1` and twist `1`; `v=g` gives pivot `1`, odd dimension
  `1` and twist `−1`, detecting the inverse-twist/pivot distinction.
- Over ℂ take `H=ℂ^C₃` and `R(a,b)=ζ^(ab)`,
  `ζ=exp(2πi/3)`. On degree a, `u(a)=ζ^(-a²)` and choose
  `v=u`, so the pivot is `1` and the twist is `v⁻¹(a)=ζ^(a²)`.
  At a=1 these are distinct scalars; this separates v from v⁻¹
  and pins `pivot=u v⁻¹` without relying on an involution.
- For nonabelian finite `G`, `k^G` has no R-matrix: the product of simple
  graded objects is not commutative on isomorphism classes.
- Construct `D(kG)` as the conjugation crossed product and match its
  graded-equivariant representation model. Its dimension is `|G|²` and
  it has the ribbon element given by its Drinfeld element in every
  characteristic. Do not infer fusion when the characteristic divides
  `|G|`.
- A cotriangular bicharacter satisfies `R(a,b)R(b,a)=1`, not merely
  `R(a,b)=R(b,a)`.

## Finite-group double: exact basis and convention comparisons

Refine the existing `D(kG)` worked example over any field k and finite group
G, including the trivial group. Use the specified standard presentation
`D_std=Fun(G,k)⋊kG` with basis `e(x,g)=δ_x⊗g` and

`e(x,g)e(y,h)=[x=g y g⁻¹]e(x,gh)`,
`Δe(x,g)=Σ_(ab=x)e(a,g)⊗e(b,g)`,
`S(e(x,g))=e(g⁻¹x⁻¹g,g⁻¹)`.

Write `d_x=e(x,1)` and `t_g=Σ_x e(x,g)`. Compare this actual Hopf algebra
with §3.1's EGNO presentation, whose function factor is `Fun(G,k)^cop`
and whose basis is `e_E(x,g)=δ_x·g` in `H ⊗ H*cop`:
prove the Hopf isomorphism `J(e_E(x,g))=e(x⁻¹,g)`. Inversion is equivariant
for conjugation and reverses the function coproduct. With
`R=Σ_x d_x⊗t_x`, prove

`(J⊗J)(R_E)=R₂₁⁻¹` and `(J⊗J)((R_E)₂₁⁻¹)=R`.

Thus the centre-inversion comparison, rather than an unchanged R-matrix,
identifies the standard left-left Yetter–Drinfeld braiding
`v_x⊗w↦x·w⊗v_x`. Source: [EGNO] Proposition 8.3.8 and Example 8.3.9,
printed p. 199; the basis and inverse comparisons here are derived targets.

Use the actual dual basis `e*(a,b)` for the finite linear dual. Establish
the following two tensor expansions and Drinfeld-map identities with the
§3.2 convention `Φ_Q(f)=(id⊗f)(Q)`:

| R-matrix | Monodromy tensor Q | Dual-basis image | Inverse index map |
| --- | --- | --- | --- |
| `R` | `Σ_(s,t)e(sts⁻¹,s)⊗e(s,t)` | `e*(a,b)↦e(aba⁻¹,a)` | `(x,g)↦(g,g⁻¹xg)` |
| `R_rev=R₂₁⁻¹` | `Σ_(t,s)e(t,s⁻¹)⊗e(t⁻¹st,t⁻¹)` | `e*(a,b)↦e(b⁻¹,b⁻¹a⁻¹b)` | `(x,g)↦(x⁻¹g⁻¹x,x⁻¹)` |

Prove each displayed index map and its inverse are mutual inverses, and
lift them to the specified linear equivalence `D_std*≃ₗ[k]D_std`.
This gives concrete factorizability in both presentations without equating
the two Drinfeld maps or assuming a categorical nondegeneracy theorem.
The calculation uses no division by |G| and no semisimplicity hypothesis.

For the same R, identify `u=Σ_x d_x t_(x⁻¹)`, `v=u` and
`v⁻¹=Σ_x d_x t_x`; verify centrality, `S(u)=u` and the ribbon coproduct,
not merely `S²=id`. The pivot is 1 and the twist acts by x on an x-graded
vector. For `R_rev`, identify `u_rev=v_rev=u⁻¹`, with reversed twist u.
Compare these choices through J and §3.1's centre inversion. No fusion
conclusion is made when char(k) divides |G|, and this group-double example
does not assert ribbon existence for every finite Hopf double.

Construct the actual factor/basis/dual-basis maps, the Hopf
comparison J, both Q expansions and both inverse permutations; prove the
same-carrier R, braiding, pivot and twist comparisons. Reuse §0.2's finite
dual and §1–3's existing dictionaries.
*Needs:* §0.2 for the finite dual, §3.1 for the double/centre dictionary,
HopfologicalAlgebra Layers 1–3 and QuantumGroups §8.5 for Hopf-module
carriers, tensor products and duals.

## Finite-group simples and exact CGR modular matrices

### Actual centralizer-induced modules

For the same finite G, first work over any field k. Choose a conjugacy-class
representative a and t_x with x=t_x a t_x⁻¹ for each x∈K_a. For e(x,g) put
y=g⁻¹xg and c=t_x⁻¹g t_y∈C_G(a). Prove the unital algebra isomorphism

`D_std(G) ≃ ∏_a Mat_(K_a)(k[C_G(a)])`,

with basis map `e(x,g)↦E_(x,y)⊗c` and inverse
`E_(x,y)⊗c↦e(x,t_x c t_y⁻¹)`. Check both inverses, identities and
multiplication: the nonzero product has y=x′ and centralizer coordinate cc′.
For each nonempty conjugacy class K_a, consume Mathlib's actual
`ModuleCat.matrixEquivalence`, with functor `ModuleCat.toMatrixModCat`,
inverse `MatrixModCat.toModuleCat` and its proved unit/counit. Its linear
Morita refinement is `moritaEquivalenceMatrix`, also summarized by
NoncommutativeFlatness §0.10. Prove the restriction to finite-dimensional
k-modules for `Mat_(K_a)(k[C_G(a)])` and identify the supplied diagonal
idempotent/column maps with this double's particular block coordinates.
The generic matrix equivalence is reused; its identification with the
induced graded simple modules is the target here.

Now take k=ℂ. Maschke and the complete irreducible centralizer-module
decompositions give every simple as
`V_(a,ρ)=ℂ[G]⊗_(ℂ[C_G(a)])W_ρ`, graded by `|g⊗w|=gag⁻¹` with left G action.
Prove the balanced relations preserve this grading and the D_std action is
projection to x after h for e(x,h). Compare this same module with the block
Morita construction. All finite modules are semisimple, the vacuum is
(1,trivial), `dim V_(a,ρ)=|K_a|dimρ`, and `Σ_i(dim V_i)²=|G|²`.
Transport representatives and characters by explicit conjugation maps.
Completeness is a theorem about these module equivalences. For every finite
centralizer C over ℂ, reuse `TauCeti.basisIrreducibleCharacter` and
`TauCeti.card_irreducibleCharacters` from
`TauCeti/RepresentationTheory/CharacterTable/Table.lean`. They give a basis
of its complex class functions and `|Irr(C)|=|ConjClasses(C)|` under
algebraic closure and invertibility of the group order. The representation-
level interfaces `TauCeti.ClassFunction.basisOfIrreducibleCharacters` and
`TauCeti.ClassFunction.le_span_irreducibleCharacters` in
`CharacterTable/Completeness.lean` supply the chosen-family basis and
spanning statements. Identify those supplied characters with the characters
of the particular centralizer modules above; the generic basis and count
are reused, not reconstructed.
*Needs:* Mathlib `MonoidAlgebra`, `IsSemisimpleModule k[G] V` in
`RepresentationTheory/Maschke.lean`, `Representation.ind` in
`RepresentationTheory/Induced.lean`, and `FDRep.char_orthonormal` in
`RepresentationTheory/Character.lean`; NoncommutativeFlatness §0.10 for
matrix Morita and FiniteTensorAndExactModuleCategories §0.1 for the
finite-linear restriction of progenerator equivalences. The particular
matrix-module comparison is a target here. The basis and count are supplied
by the preceding TauCeti CharacterTable declarations, with their hypotheses.
Mathlib's induced carrier is the diagonal coinvariant construction, with
H-action `[h⊗w]↦[hg⁻¹⊗w]`. Prove the exact comparison with the left tensor
model used here by `[h⊗w]↦h⁻¹⊗w`: its diagonal relation maps to the balanced
relation, and its action maps to left multiplication by g. This inversion
adapter is needed before identifying the graded simple modules.

### CGR S/T and the finite function carrier

For i=(a,χ), j=(b,ψ), set
`G(a,b)={g: a(gbg⁻¹)=(gbg⁻¹)a}`. With the fixed vacuum normalization prove

`S_ij=Σ_(g∈G(a,b)) conjχ(gbg⁻¹) conjψ(g⁻¹ag) / (|C_G(a)||C_G(b)|)`,

`T_ij=[i=j]χ(a)/χ(1)`.

These are [CGR] equations (2.12) and (2.14), with two conjugates on S and positive
χ(a) on T. Prove the equivalent commuting-conjugacy-pair sum (2.13) and all
transport independence. The positive first row has `S_0i=dim V_i/|G|` and
`S_00=1/|G|`; T_00=1 is fixed. No additional third-root scalar is included.

Let Comm(G) be the commuting pairs and H the simultaneous-conjugation-
invariant complex functions on this finite set. Define
`F_(a,χ)(x,y)=[x∈K_a]χ(t_x⁻¹y t_x)`. Identify V_i[x] with W_ρ by
w↦t_x⊗w; for xy=yx, y acts there by ρ(t_x⁻¹y t_x). Prove
`F_i(x,y)=Tr(y|V_i[x])` on the same induced module, with zero fibers
outside K_a. All subsequent S/T and monodromy comparisons use this
actual graded-character identity. Centralizer character orthogonality
gives an orthonormal basis for `(1/|G|)Σ_Comm F·conjK`, F,K∈H; fiber restriction
proves completeness. Orbit-indicator functions give a second basis.

The actual operators `σF(x,y)=F(y,x⁻¹)` and `τF(x,y)=F(x,xy)` have exactly
the displayed S and T in the character basis. Prove their coefficient
identities, S symmetry by reindexing g↦g⁻¹, and unitarity from the pair
permutations. For `A=[[r,s],[t,u]]∈SL₂(ℤ)`, use
`p_A(x,y)=(x^r y^t,x^s y^u)` and prove `p_B∘p_A=p_(AB)`, inverse and
conjugation equivariance. Pullback is the specified linear representation.
Thus `S⁴=1`, `(ST)³=S²`, and S² is `(a,χ)↦(a⁻¹,χ*)` followed by the
representative transport. F_i are finite-set functions; analytic character
realization is a separate theorem. Source: [CGR] printed p. 19, equation (3.17).

For m=exp(G)≥1, all matrix entries lie in ℚ(ζ_m), with conjugation
ζ_m↦ζ_m⁻¹. Prove the representation factors through SL₂(ℤ/mℤ), since
p_A depends only on residues of its entries. Prove ord(T)=m: Schur gives
T^m=1, while T^n=1 on all labels implies a^n=1 using each centralizer's
faithful regular module and complete irreducible decomposition. Include
trivial G and m=1. The fixed-group rank is `Σ_a|Irr(C_G(a))|`.
The field assertion concerns entries, independently of representation
carrier descent. Sources: [CGR] Proposition 1(b), printed p. 10; its untwisted
congruence statement in conclusion, printed p. 35 and the finite pair model.
*Needs:* the preceding actual centralizer-induced modules; TauCeti
`basisIrreducibleCharacter`, `card_irreducibleCharacters`,
`ClassFunction.basisOfIrreducibleCharacters` and
`ClassFunction.le_span_irreducibleCharacters` from the two CharacterTable
files specified above; Mathlib `FDRep.char_orthonormal`, finite
function spaces, matrix change of basis and integer powers of commuting
group elements. The cyclotomic-entry and exact-exponent comparisons are
proved on these same modules and pair functions.

### Same-carrier trace, twist and fusion comparison

Use the existing R, pivot 1 and twist x on grade x. For the actual
monodromy `M_ij=c_(j,i)c_(i,j)`, only commuting grade pairs contribute to
its trace; the action on `V_i[x]⊗V_j[y]` is y on the first factor and x on
the second. Prove

`S_CGR(i,j)=Tr(M_ij⁻¹)/|G|=conj(Tr(M_ij))/|G|`,

and identify T_CGR with the scalar of the same twist. Inverse monodromy
on its fixed grade pairs uses y⁻¹ and x⁻¹. This requires actual graded
trace and centralizer-character transport, not equality of dimensions.
The positive normalized double trace is generally different from CGR S:
for G=C₃, labels i=(1,0), j=(0,1) give ζ₃/3 versus ζ₃⁻¹/3. Reversing R
also reverses the twist, so it does not preserve the fixed positive T
without its separate comparison. Keep the existing Hopf map J and R/twist
conventions intact. The finite C₃ computation is a control of this
normalization, not a proof of the general statements.

For the same tensor product put
`X_c=⊕_(xy=c)V_i[x]⊗V_j[y]`, a C_G(c)-module. Prove the simple tensor
multiplicity is `dim Hom_(C_G(c))(W_ρ,X_c)∈ℕ`. Identify it with the CGR
Verlinde sum using finite character orthogonality or the generic categorical
Verlinde theorem after the exact S conjugation/normalization adapter.
Matrix S/T relations alone do not prove this nonnegativity. Source: [CGR]
equation (2.15) and its cited multiplicity interpretation; generic fusion
and Verlinde constructions are supplied by BraidedFusionAndModularData
§§1.1, 2.1–2.2, with their modular-category hypotheses. Apply them only
after the displayed inverse-monodromy comparison.

The dependency order is: existing double basis and matrix/group-algebra
suppliers → actual complete simple modules → complete finite function
basis → S/T, exponent and trace comparison → fusion/Verlinde comparison.
The generic equivariantization stabilizer theorem stays with
TensorGroupActionsAndEquivariantization §1.2. The scope is the finite-group
double example.
*Needs:* the preceding induced modules and finite function basis, §1's
R/ribbon dictionary and §3's double/centre comparison;
BraidedFusionAndModularData §§1.1, 2.1–2.2 for categorical fusion/Verlinde;
TensorGroupActionsAndEquivariantization §1.2 only for its generic stabilizer
comparison. None of those generic statements is reconstructed here.

### Effective rank bound and finiteness of the finite-group family

For this untwisted finite-group family put
`r(G)=Σ_[a]|Irr(C_G(a))|` and `k(G)=|ConjClasses(G)|`.
For each R≥1 prove the effective bound

`r(G)≤R ⇒ |G|≤B_R:=R^(2^(R−1))`.

Here each centralizer has a trivial irreducible module, so k(G)≤r(G).
Sort its k centralizer orders as `1≤d₁≤⋯≤d_k=|G|`. The class equation
is `Σ_i 1/d_i=1`. For `P_j=∏_(i<j)d_i` and
`q_j=1−Σ_(i<j)1/d_i`, prove P_j q_j is a positive integer and
`1/P_j≤q_j≤(k−j+1)/d_j`. Thus `d_j≤(k−j+1)P_j`; induction gives
`d_j≤k^(2^(j−1))`, then monotonicity gives the displayed bound.
Include k=1/trivial G; r≥1 excludes R=0. This coarse directly derived
bound proves finiteness, without asserting a feasible exhaustive runtime.

For every integer R≥1, prove that the isomorphism classes of finite groups
G satisfying `r(G)≤R` form a finite set. More precisely, there is a finite
family of pairwise nonisomorphic finite groups, each of order at most B_R,
such that every such G is isomorphic to exactly one member. Finiteness
follows from the order bound and finiteness of group structures on a fixed
finite set. The theorem includes the trivial group and does not assert a
practical enumeration algorithm.

For every group isomorphism `f:G≃*H`, construct its bijection on conjugacy
classes and the induced centralizer isomorphisms; transport irreducible
characters by pullback. Prove that the resulting label bijection preserves
r and both displayed CGR S and T matrices. This transport theorem asserts
preservation under group isomorphism; it supplies no converse outside the
restricted classification below. The rank uses all simple labels,
including those with coincident twist eigenvalues.

[CGR] Theorem 2, printed pp. 12–14 with equation (2.25), states that there
are exactly 33 isomorphism classes with at most 50 primaries; the list is
specified there, and the discussion following the theorem asserts that
S distinguishes the groups in that list. State the corresponding restricted
classification and S-distinguishing theorems, using that explicit list.
Their proof consumes the low-class-number reduction and complete
centralizer table specified in the following subsection. The coarse order
bound alone does not prove the 33-item classification. In the printed list, the dihedral group
of order 18 has 44 primaries, by `(m²+7)/2` at m=9, and `Z₂×S₃` has 32,
by `r(Z₂)r(S₃)=4·8`; the source prints 43 and 44 respectively.
Two further printed counts are corrected by equation (2.25): the Frobenius
group `Z₇⋊Z₃` of order 21 has `r=5+7+7+3+3=25`, rather than 32,
and `PSL(2,7)` has `r=6+5+3+4+7+7=32`, rather than 35.
For the order-21 group, the five centralizers have types
`G, Z₇, Z₇, Z₃, Z₃`; the two nonidentity `Z₇` classes are the
orbits `{a,a²,a⁴}` and `{a³,a⁵,a⁶}` in the presentation
`⟨a,b | a⁷=b³=1, bab⁻¹=a²⟩`. For `PSL(2,7)`, the six
centralizers have types `G, D₈, Z₃, Z₄, Z₇, Z₇`, where `D₈`
has order 8 and five conjugacy classes. These formulas state the
centralizer data needed for the four count corrections; the corrected
counts do not change membership in the 33-group list.

*Needs:* Mathlib `sum_conjClasses_card_eq_card` in
`GroupTheory/ClassEquation.lean`, conjugacy classes and the
orbit–centralizer cardinality formula; the supplied TauCeti
`basisIrreducibleCharacter` and `card_irreducibleCharacters` with the
preceding particular centralizer-module comparison; finite-type group-structure
and isomorphism transport. The order-bound derivation, finite-family theorem
and same-label S/T transport belong here. The restricted CGR classification
requires the following owned low-class-number classification and reduction
interfaces. These results concern untwisted finite-group doubles.

### Complete low-class-number input for the restricted CGR list

This subsection owns the group-classification interface used above.
Construct the finite table L₉ of groups with at most nine conjugacy classes,
using the presentations and identifications in [VL85, VL86], the primary
sources cited by [CGR, reference 35]. State and prove: each entry is a
finite group with k≤9, distinct entries are nonisomorphic, and every finite
G with k(G)≤9 is isomorphic to exactly one entry. For every entry and every
conjugacy class, provide a representative and a proved isomorphism type
and order of its centralizer. A table of orders alone does not supply the
centralizers' own conjugacy-class counts.

### Four explicit members of the remaining socle slices

The following are complete class-centralizer targets for four concrete
members of the remaining slices. Their derivations are elementary
matrix, Frobenius and direct-product arguments; they are not asserted
to be an exhaustive classification of any remaining slice. The complete
L₉ theorem retains all other entries and its completeness obligation.

#### GL₂(F₃): eight classes, α=6 and rank 56

Use the existing invertible-matrix group over F₃. Rational canonical
form gives exactly two scalar classes I and −I, two nonscalar repeated-root
Jordan classes J₁ and J₋₁, one distinct-root split class diag(1,−1),
and three irreducible-quadratic companion classes. The monic irreducible
quadratics are X²+1, X²+X−1 and X²−X−1: each has no F₃ root, and these
are all three because the six elements of F₉ outside F₃ form three
Frobenius pairs. Every invertible 2×2 matrix has exactly one of these
rational canonical forms, so this is an exhaustive class argument.

| Representative type | Number of classes | Centralizer type | Centralizer order | Centralizer class number | Class size |
|---|---|---|---|---|---|
| I, −I | 2 | G | 48 | 8 | 1 |
| J₁, J₋₁ | 2 | C₆ | 6 | 6 | 8 |
| diag(1,−1) | 1 | C₂×C₂ | 4 | 4 | 12 |
| Three irreducible companions | 3 | C₈ | 8 | 8 | 6 |

The Jordan centralizer consists of aI+bN with a∈F₃× and b∈F₃;
its multiplication identifies it with C₂×C₃≅C₆. The split centralizer
is the diagonal unit group F₃××F₃×. An irreducible companion has
centralizer F₉×≅C₈, including for the companion whose own order is four.
Thus the sizes sum to 2+16+12+18=48 and
r=2·8+2·6+4+3·8=56.

The scalar subgroup Z≅C₂ is the unique minimal normal subgroup.
One proof uses the faithful projective action on the four lines of F₃²,
which gives G/Z≅S₄, together with the determinant-one subgroup of order
24 and its normal quaternion subgroup Q₈. The inverse image of the
normal Klein four subgroup of S₄ is Q₈: its three projective involutions
lift to matrices squaring to −I. If a minimal normal subgroup distinct
from Z existed, it would intersect Z trivially; its injective normal
image in S₄ would contain the Klein four subgroup, forcing an involution
in Q₈ outside Z, which does not exist. Hence β=1, the socle is Z, its two
central elements give γ=2, and α=8−2=6. Prove the projective action,
quaternion inverse image and normal-image assertions explicitly in the
existing finite-group interfaces; the rank computation does not need
this socle identification. This group fails r≤50.

#### C₂³⋊C₇: eight classes, α=6 and rank 58

Take the additive group of F₈ and let F₈×≅C₇ act by multiplication.
Every nonidentity multiplier fixes only zero. The seven nonzero kernel
elements form one conjugacy class, with centralizer C₂³. For each of the
six nonidentity complement elements, its full coset is one conjugacy
class: the map x↦(1−b)x is bijective. Its centralizer is the corresponding
cyclic complement C₇. Along with the identity these are all eight classes.
Their sizes are 1,7 and six copies of 8, summing to 56, and
r=8+8+6·7=58.

The kernel is irreducible under C₇, since the orbit of every nonzero
vector is all seven nonzero vectors, so it is a minimal normal subgroup.
Any distinct minimal normal subgroup would commute with it, whereas
its centralizer in G is exactly the kernel; thus no such subgroup exists.
The socle has the identity and the one nonzero-kernel class, so β=1,
γ=2 and α=6. This group fails r≤50.

#### S₃×S₃: nine classes, α=5 and rank 64

In S₃ use representatives 1, (12) and (123), whose centralizers are
S₃, C₂ and C₃, with class numbers 3,2,3 and class sizes 1,3,2.
The nine ordered pairs give all conjugacy classes of the direct product;
their literal centralizers are the nine products of the stated types.
Therefore k=3·3=9 and r=(3+2+3)²=64. Product class sizes sum to
(1+3+2)²=36. The socle is A₃×A₃≅C₃²; its four classes are the pairs
of identity or 3-cycle classes. The two factors are its distinct minimal
normal subgroups, so β=2, γ=4 and α=5. This group fails r≤50.

#### The dihedral group of order 24: nine classes, α=5 and rank 86

Use ⟨a,b | a¹²=b²=1, bab⁻¹=a⁻¹⟩. Its two central classes are 1 and a⁶,
with centralizer G and k(G)=9. Five noncentral rotation classes are
{aʲ,a⁻ʲ}, 1≤j≤5, with centralizer C₁₂. The two reflection classes,
represented by b and ab, each have size six and centralizer
⟨a⁶,aʲb⟩≅C₂×C₂. These classes exhaust the presentation's rotations
and reflections. Their sizes sum to 2+5·2+2·6=24, and
r=2·9+5·12+2·4=86.

The two minimal normal subgroups are ⟨a⁶⟩≅C₂ and ⟨a⁴⟩≅C₃.
Every normal subgroup meeting the reflections has a nontrivial rotation
commutator; a minimal such subgroup cannot be disjoint from the rotation
subgroup. Minimal normal subgroups inside C₁₂ are exactly its prime-order
subgroups. Hence the socle is ⟨a²⟩≅C₆, with classes 1, a⁶,
{a²,a¹⁰} and {a⁴,a⁸}; β=2, γ=4 and α=5. This group fails r≤50.

### Bounds on the remaining socle-classification slices

For a finite group, let β be the number of distinct minimal normal
subgroups, α the number of G-conjugacy classes outside its socle,
γ=k−α the number inside, and d=k−β. The defect d is distinct from α.
For nontrivial G, prove β≥1 and γ≥β+1: distinct minimal normal
subgroups intersect only at the identity, and each contains a distinct
nonidentity G-conjugacy class, because it is normal. These classes
and the identity class all lie in the socle. Consequently
α+1≤d≤k−1. With k≤9 this gives α≤7 and d≤8.
The trivial group is handled separately: k=1, β=0 and α=0.

For α≥5, the elementary bounds permit only the following necessary
parameter combinations; the rows do not assert existence.

| α | k | Allowed β | Corresponding d=k−β |
|---|---|---|---|
| 5 | 7 | 1 | 6 |
| 5 | 8 | 1,2 | 7,6 |
| 5 | 9 | 1,2,3 | 8,7,6 |
| 6 | 8 | 1 | 7 |
| 6 | 9 | 1,2 | 8,7 |
| 7 | 9 | 1 | 8 |

This subsection owns the complete classification tables for all
members of these restricted defect-6, defect-7 and defect-8 slices: state
their parameter/action restrictions, socles, complete conjugacy
classes and centralizer isomorphisms, and prove completeness and
nonduplication. The displayed C₆-family and SL₂(F₃) constructions
are examples in these slices, not that classification theorem.
Complete restricted classification statements and exact theorem/table
locators from [VL85, VL86] are required inputs. The complete L₉ theorem, corrected
33-group filtering and S-separation targets remain unchanged.

The nonabelian simple part of L₉ is explicitly given by [Landauer,
printed p. 3 and Table I, printed p. 50]:

| k(G) | G, up to isomorphism | Order |
|---|---|---|
| 5 | A₅ ≅ PSL(2,4) ≅ PSL(2,5) | 60 |
| 6 | PSL(2,7) ≅ PSL(3,2) | 168 |
| 7 | A₆ ≅ PSL(2,9) | 360 |
| 8 | PSL(2,11) | 660 |
| 9 | PSL(2,8) | 504 |
| 9 | PSL(2,13) | 1092 |
| 9 | A₇ | 2520 |

Here Aₙ is the alternating group and PSL(d,q) is the projective special
linear group over the field with q elements. In this nonabelian simple
subtable the counts are zero for k<5, one for each k=5,6,7,8, and three
for k=9. The theorem on printed p. 3 supplies the nine-class case;
Table I includes the smaller cases, rechecked in the thesis. The proof
uses the class-equation search of §3 (printed pp. 10–31), the
centralizer bounds and eliminations of §4 (printed pp. 32–49), and
the group-theoretic inputs listed in §2. The proof here does not rely
on the thesis's machine computation. This classification subtable alone
does not give the nonsimple entries of L₉ or centralizer isotypes.
The source derivations below supply the seven simple centralizer tables;
the complete L₉ and centralizer target retains all nonsimple cases.

### Source-derived complete centralizers for the seven simple entries

Landauer supplies the identities, orders and class numbers above. The
following finite-field/permutation derivations supply explicit class
representatives, centralizer isotypes and their class numbers as roadmap
targets; these centralizer tables are not attributed to Landauer. Prove
all the displayed comparisons in the owned group interface. 

#### One PSL2 model and complete matrix-class argument

Use G_q=SL2(F_q)/Z with Z={cI:c²=1}. Take q=5,7,9,11,13,8; these give respectively A5,PSL(2,7),A6,PSL(2,11),PSL(2,13),PSL(2,8). The identifications A5/PSL(2,5) and A6/PSL(2,9) are the existing standard simple-group comparison inputs, not new carrier definitions. Put e=gcd(2,q−1), n_s=(q−1)/e, n_n=(q+1)/e. Then |G_q|=q(q²−1)/e.

Fix a primitive rho in F_q*, and a primitive gamma in F_(q²)*. Put eta=gamma^(q−1), of order q+1, and t=eta+eta⁻¹ in F_q, since eta^q=eta⁻¹. Define projective classes of determinant-one matrices

`U_b=[[1,b],[0,1]], D=[[rho,0],[0,rho⁻¹]], N=[[0,−1],[1,t]]`.

N has eigenvalues eta,eta⁻¹, so its characteristic polynomial is X²−tX+1 and its determinant is 1. It is an F_q-rational matrix, not a matrix with entries outside F_q. D and N have projective orders n_s and n_n. For odd q one may choose rho=2,3,1+i,2,2 at q=5,7,9,11,13 respectively, with F9=F3[i], i²=−1. These are primitive: at q=5,7,11 their half-order powers are −1; at q=13, 2⁶=−1 and 2⁴≠1; at q=9, (1+i)²=−i,(1+i)⁴=−1. For q=8 use F2[a]/(a³+a+1), rho=a: the polynomial has no F2 root, and every nonidentity element of its order 7 multiplicative group has order 7. The choice of gamma specifies all nonsplit representatives; no group enumeration or numerical eigenvalue search is needed.

Every determinant-one 2×2 matrix is scalar, nontrivial Jordan with repeated eigenvalue, regular split semisimple or regular nonsplit semisimple. Repeated eigenvalues are ±1 in odd characteristic and 1 in characteristic 2. Scalars disappear in the quotient; Jordan classes have representatives U_b, b≠0. For regular semisimple matrices, unordered eigenvalues determine the GL2-class. Any GL2-conjugator can be adjusted to determinant 1 by multiplying it by an element of the target's ordinary matrix centralizer: the split centralizer has arbitrary nonzero diagonal determinant, while the nonsplit centralizer is the multiplicative group of the quadratic field and its determinant is the surjective norm. Thus no extra SL2 splitting occurs for regular semisimple classes.

In the projective quotient, the only further identification of matrix lifts is multiplication by Z. Consequently the nonidentity split classes are D^j modulo j↔−j in Z/n_s; nonsplit classes are N^j modulo j↔−j in Z/n_n. Split and nonsplit types remain distinct, as do Jordan and semisimple types. This is an exhaustive class argument, not an inference from a sum of class sizes.

For Jordan representatives, a conjugator between U_b and U_c preserves their unique eigenline; its diagonal entries are a,a⁻¹ and c=a²b. Hence odd q gives two classes, represented by U_1 and U_rho; q even gives one, since squaring is bijective on F_q*. Odd projective conjugacy cannot add a minus sign here: trace(U_b)=2 is nonzero and differs from trace(−U_c)=−2. This also proves the two odd-q classes do not fuse in PSL2. Their ordinary SL2 centralizer consists of `[[a,b],[0,a]]` with a²=1. After quotienting Z it is exactly the additive translation group (F_q,+), of order q, so its own class number is q. At q=9 this is C3²; at q=8 it is C2³; at the odd prime q it is C_q.

For a regular semisimple A, the ordinary SL2 centralizer is the norm-one/split determinant-one torus. Its projective image is cyclic C_(n_s) or C_(n_n). A projective centralizer may conjugate A to a scalar multiple lambda A with lambda²=1. In odd characteristic the additional possibility lambda=−1 forces trace(A)=0. Conversely trace-zero determinant-one A satisfies A²=−I, so its projective class is an involution. Its two eigenlines may then be interchanged and its entire projective torus normalizer centralizes it. For nonzero trace no such interchange centralizes the projective class. In characteristic 2 lambda²=1 forces lambda=1, so there is no antipodal exception; semisimple torus orders are odd and there is no semisimple involution.

These normalizers have explicit inversion lifts. In the split case use `W=[[0,−1],[1,0]]`, with W²=−I and det W=1. In the nonsplit field model let bar be the q-Frobenius, whose determinant as an F_q-linear map is −1, and choose b with norm(b)=−1. The linear map B(z)=b bar(z) has determinant 1, B²=−I, and inverts the norm-one torus. Norm surjectivity provides b; in characteristic 2 b=1 works. After quotienting Z each lift has order 2 and lies outside the torus. The normalizer is therefore the explicit dihedral group `C_n ⋊ C2` with inversion, of order 2n. There are no further centralizers, because a projective centralizer preserves or interchanges the two eigenlines. For odd q, exactly one of n_s,n_n is even, giving exactly one involution class: split when q≡1 mod4, with centralizer of order q−1; nonsplit when q≡3 mod4, with centralizer of order q+1.

For even n, this dihedral centralizer has k=n/2+3, from its two central classes, n/2−1 rotation pairs and two reflection classes. At n=2 it is V4 with k=4; at n=4 it is D8 with k=5; at n=6 it is D12 with k=6. All other displayed centralizers are abelian and their class number equals their order. The identity centralizer contributes the complete class number of G_q, obtained from the class argument itself and checked against Landauer. Odd q has two Jordan classes and the two inverse-pair torus families, yielding k=(q+5)/2; even q has one Jordan class and gives k=q+1.

#### Complete PSL2 tables

The following notation always refers to the exact matrices D,N,U above. Each listed representative is one class. Class sizes are |G_q|/|C_G(rep)|. For even torus order n, the exponent n/2 is listed separately as the unique involution; all other exponents j are the inverse-pair representatives. These powers specify actual elements, even when the representative's order is smaller than its centralizer's order.

**q=5: A5, order 60, k=5.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | A5 | 5 |
| U_1 | 12 | C5 | 5 |
| U_2 | 12 | C5 | 5 |
| D, split involution | 15 | V4 | 4 |
| N | 20 | C3 | 3 |

The sizes sum to 60 and r=5+5+5+4+3=22.

**q=7: PSL(2,7), order 168, k=6.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | G_7 | 6 |
| U_1 | 24 | C7 | 7 |
| U_3 | 24 | C7 | 7 |
| D | 56 | C3 | 3 |
| N | 42 | C4 | 4 |
| N², nonsplit involution | 21 | D8 | 5 |

The sizes sum to 168 and r=6+7+7+3+4+5=32. This supplies explicit representatives for the existing six-type correction summary.

**q=9: A6=PSL(2,9), order 360, k=7.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | A6 | 7 |
| U_1 | 40 | C3² | 9 |
| U_(1+i) | 40 | C3² | 9 |
| D | 90 | C4 | 4 |
| D², split involution | 45 | D8 | 5 |
| N | 72 | C5 | 5 |
| N² | 72 | C5 | 5 |

The sizes sum to 360 and r=7+9+9+4+5+5+5=44. The two order-5 classes are represented by N,N², not N,N⁻¹; inverse exponents 1,4 and 2,3 are paired within their respective classes.

**q=11: PSL(2,11), order 660, k=8.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | G_11 | 8 |
| U_1 | 60 | C11 | 11 |
| U_2 | 60 | C11 | 11 |
| D | 132 | C5 | 5 |
| D² | 132 | C5 | 5 |
| N | 110 | C6 | 6 |
| N² | 110 | C6 | 6 |
| N³, nonsplit involution | 55 | D12 | 6 |

The sizes sum to 660 and r=8+11+11+5+5+6+6+6=58. N² has order 3, but its centralizer is C6; the representative's order is not used as a substitute for the centralizer computation.

**q=13: PSL(2,13), order 1092, k=9.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | G_13 | 9 |
| U_1 | 84 | C13 | 13 |
| U_2 | 84 | C13 | 13 |
| D | 182 | C6 | 6 |
| D² | 182 | C6 | 6 |
| D³, split involution | 91 | D12 | 6 |
| N | 156 | C7 | 7 |
| N² | 156 | C7 | 7 |
| N³ | 156 | C7 | 7 |

The sizes sum to 1092 and r=9+13+13+6+6+6+7+7+7=74. D² has order 3 but centralizer C6.

**q=8: PSL(2,8), order 504, k=9.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | G_8 | 9 |
| U_1 | 63 | C2³ | 8 |
| D | 72 | C7 | 7 |
| D² | 72 | C7 | 7 |
| D³ | 72 | C7 | 7 |
| N | 56 | C9 | 9 |
| N² | 56 | C9 | 9 |
| N³ | 56 | C9 | 9 |
| N⁴ | 56 | C9 | 9 |

The sizes sum to 504 and r=9+8+3*7+4*9=74. N³ has order 3 but centralizer C9. The unipotent centralizer is elementary abelian C2³, not cyclic C8.

#### A7: cycle types, splitting and the parity-fiber centralizer

Use the ordinary alternating group on {1,…,7}, with permutation composition. The even cycle partitions of 7 are precisely 1^7,2²1³,3·1⁴,3²1,3·2²,4·2·1,5·1²,7. The symmetric-group centralizer of a permutation is the product of its cyclic-cycle rotations and equal-length cycle permutations, including the symmetric group on fixed points. Intersect this actual permutation subgroup with A7 by the sign character; do not replace it with an arbitrary group of the same order.

For any even permutation, its S7-class stays one A7-class iff its S7-centralizer contains an odd permutation: an odd centralizer element compensates an odd conjugator. Otherwise the class splits into two equal A7-classes. All the displayed types except 7 have an odd centralizer: for 3/5 use a swap of fixed points, for 3² use the swap of its two length 3 blocks, and for the other nontrivial types use an odd cycle rotation or a swap within one transposition. A7 therefore has the seven unsplit types and two 7-cycle classes, for nine classes in total.

For g=(12)(34), the full S7 centralizer is D8 on {1,2,3,4} times S3 on {5,6,7}. Its A7 centralizer is the **literal parity fiber**

`K={(a,b) in D8×S3 : sign(a)=sign(b)}`,

of order 24. The even subgroup of that D8 is V4={1,(12)(34),(13)(24),(14)(23)}; the even subgroup of S3 is C3=⟨(567)⟩. Thus H0=V4×C3 is abelian of order 12 and index2 in K. The actual odd-pair lift tau=(12)(56) has order 2, centralizes g, inverts C3 and swaps (13)(24) with (14)(23), fixing g. Hence

`K=(V4×C3) ⋊ ⟨tau⟩`,

with this exact action. The fixed subgroup H0^tau has order 2. Inside H0, its two fixed elements are singleton K-classes and the remaining ten elements form five pairs, giving seven classes. Conjugating an outside element h tau by H0 changes h by an element of (1−tau)H0, which has order 12/2=6. The two cosets of that image give two outside classes; tau acts trivially on H0/(1−tau)H0, so it does not fuse them. Thus k(K)=7+2=9. This is not S4 (whose class number is5), and not D24: elements of H0 have order at most6, while (h tau)²=h tau(h) lies in V4, so outside elements have order at most4; K has no order 12 element. Retain the parity fiber/action model as its isotype.

For (123), intersecting C3×S4 with A7 gives C3×A4, order 36 and k=3*4=12. A4 has four classes: identity, its three double transpositions, and two length 3-cycle classes. For (123)(456), its C3² base is even and the equal-block swap (14)(25)(36) is odd; the A7 centralizer is exactly C3², order 9. For (123)(45)(67), the C3 factor is even and the even part of the two-transposition D8 factor is V4, giving C3×V4, order 12. For (1234)(56), the S7 centralizer C4×C2 has parity a+b mod2 on powers of its two generators; its even kernel is generated by (1234)(56) itself and is C4. For (12345), the fixed-point transposition is odd, so the A7 centralizer is C5. A7’s 7-cycle centralizer is C7 and entirely even.

Let z=(1234567). The inverse z⁻¹ is in the other A7-class: a reversal conjugator has three transpositions and is odd; every other conjugator differs by an element of C7, which is even. This gives explicit representatives for the two split classes. By contrast, for a 5-cycle in A5 or A6, reversal has two transpositions and is even, so its inverse is in the same class. A conjugator carrying it to its square is a 4-cycle on the nonzero residues modulo 5, hence odd, and its symmetric centralizer (C5 with at most one fixed point) has no odd element. Thus the two 5-cycle classes in A5/A6 are represented by z,z², not z,z⁻¹, consistently with the PSL2 tables above. In A7 the two fixed points supply an odd centralizer, so its 5-cycle type does not split.

| Representative in A7 | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | A7 | 9 |
| (12)(34) | 105 | K=D8×_(sign)S3 as above | 9 |
| (123) | 70 | C3×A4 | 12 |
| (123)(456) | 280 | C3² | 9 |
| (123)(45)(67) | 210 | C3×V4 | 12 |
| (1234)(56) | 630 | C4 | 4 |
| (12345) | 504 | C5 | 5 |
| z=(1234567) | 360 | C7 | 7 |
| z⁻¹ | 360 | C7 | 7 |

The class sizes sum to 2520, agreeing with |A7|=7!/2; exhaustion and splitting were established before this check. The invariant is r(A7)=9+9+12+9+12+4+5+7+7=74.

The independent ranks are 22,32,44,58,74,74,74 for
A5,PSL(2,7),A6,PSL(2,11),PSL(2,8),PSL(2,13),A7 respectively.
Precisely the first three satisfy r≤50 in this simple subtable.
Equal ranks do not identify groups. All seven have socle G, beta=1
and alpha=0. Formal suppliers include finite-field cyclicity and norms,
Jordan classification, determinant-adjusted conjugacy, the trace-zero
projective exception, actual torus normalizers, cycle centralizers,
parity-fiber comparisons, class partitions and class-number transport.
Use Mathlib `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`
in `Mathlib/LinearAlgebra/Projectivization/PSL/PSL2.lean` with
`4 ≤ Nat.card F_q`, for q=5,7,8,9,11,13. For A₅,A₆,A₇ use
`alternatingGroup.isSimpleGroup` in
`Mathlib/GroupTheory/SpecificGroups/Alternating/Simple.lean`, with
`5 ≤ Nat.card α`. These existing simplicity suppliers do not prove
the comparisons A₅≅PSL₂(F₅) and A₆≅PSL₂(F₉); those actual
group isomorphisms are comparison targets. These source tables do not complete L9,
the remaining solvable-socle classification, the corrected complete
33-group filtering or S-separation. The complete table and both subsequent classification targets are retained.

The abelian part of L₉ consists of exactly the following 13 groups.
Here `Zₙ` is the cyclic group of order n; each has k equal to its order.

| k | Abelian entries, up to isomorphism | Number |
|---|---|---|
| 1 | trivial group | 1 |
| 2 | Z₂ | 1 |
| 3 | Z₃ | 1 |
| 4 | Z₄, Z₂×Z₂ | 2 |
| 5 | Z₅ | 1 |
| 6 | Z₆ | 1 |
| 7 | Z₇ | 1 |
| 8 | Z₈, Z₄×Z₂, Z₂×Z₂×Z₂ | 3 |
| 9 | Z₉, Z₃×Z₃ | 2 |

For each abelian entry A, every element is a separate conjugacy class
and its centralizer is A itself, so `r(A)=|A|²`. A presentation uses
one commuting generator for each displayed cyclic factor, with that
factor's order relation; these give all entries by the classification
of finite abelian groups. This identifies their complete centralizer
families. The nonsimple nonabelian entries and their per-class
centralizer tables are also required for the complete L₉ target.

The nonsimple nonabelian subtable with exactly one conjugacy class outside
the socle is determined by [VLsocle86, Theorem 1, printed p. 87]. Write
α(G) for that number and S(G) for the socle. The theorem characterizes
α(G)=1 as `G=H⋊Z₂`, where H is a nontrivial abelian group of odd order
whose Sylow subgroups are elementary abelian, and the involution acts
by inversion. It gives `k(G)=2+(|H|−1)/2`. Thus k≤9 forces |H|≤15,
and the complete α=1 part of L₉ consists of these seven groups:

| k(G) | H in G=H⋊Z₂, with inversion action | Order of G | r(G) |
|---|---|---|---|
| 3 | Z₃ | 6 | 8 |
| 4 | Z₅ | 10 | 16 |
| 5 | Z₇ | 14 | 28 |
| 6 | Z₃×Z₃ | 18 | 44 |
| 7 | Z₁₁ | 22 | 64 |
| 8 | Z₁₃ | 26 | 88 |
| 9 | Z₁₅ | 30 | 116 |

For cyclic H=Zₕ, use the presentation
`⟨a,t | aʰ=1, t²=1, tat⁻¹=a⁻¹⟩`. For H=Z₃×Z₃, use
`⟨a,b,t | a³=b³=t²=1, ab=ba, tat⁻¹=a⁻¹, tbt⁻¹=b⁻¹⟩`.
The identity has centralizer G; each nonidentity h∈H represents the
class {h,h⁻¹} and has centralizer H; all elements outside H form one
class, represented by t, with centralizer ⟨t⟩≅Z₂. These descriptions
follow directly from the inversion action and odd order. They give
`r(G)=k(G)+((|H|−1)/2)|H|+2=(|H|²+7)/2`, using the particular
centralizer-character comparison above. Consequently exactly the first
four entries pass r≤50. The order-18 entry has elementary abelian H;
it is not the dihedral group of order 18, whose cyclic kernel Z₉ is not
elementary abelian. The two groups have the same k and r, so the
presentation, not those numbers, distinguishes them.

This subtable is complete only under α(G)=1. Cases with α=0,2,3 or
larger values require their own classification inputs; in particular,
α=0 does not force G abelian (nonabelian simple groups also have G=S(G)).
The abelian and simple subtables above and this nonsimple subtable do
not together assert the complete L₉ classification.

The nonabelian nilpotent part of L₉ is exactly the following five groups.
Here the subscripts denote group orders, and V₄ means Z₂×Z₂.

| Group | Presentation | k(G) | r(G) |
|---|---|---|---|
| D₈ | a⁴=t²=1, tat⁻¹=a⁻¹ | 5 | 22 |
| Q₈ | a⁴=1, t²=a², tat⁻¹=a⁻¹ | 5 | 22 |
| D₁₆ | a⁸=t²=1, tat⁻¹=a⁻¹ | 7 | 46 |
| Q₁₆ | a⁸=1, t²=a⁴, tat⁻¹=a⁻¹ | 7 | 46 |
| SD₁₆ | a⁸=t²=1, tat⁻¹=a³ | 7 | 46 |

For D₈ and Q₈ the two central singleton classes are {1},{a²},
with centralizer G. The rotation class {a,a³} has centralizer ⟨a⟩≅Z₄.
The two outside classes have representatives t,at and centralizers
V₄,V₄ for D₈ and Z₄,Z₄ for Q₈. Thus their ranks are `2·5+3·4=22`.

For D₁₆ and Q₁₆ the central classes {1},{a⁴} have centralizer G;
the rotation classes {a,a⁷},{a²,a⁶},{a³,a⁵} have centralizer ⟨a⟩≅Z₈.
Each outside class has four elements and representative t or at;
their centralizers are V₄,V₄ for D₁₆ and Z₄,Z₄ for Q₁₆.
For SD₁₆ the three rotation classes instead are {a,a³},{a²,a⁶},{a⁵,a⁷},
again with centralizer Z₈. Its even outside class has centralizer V₄
and its odd outside class Z₄, since `(aⁱt)²=a⁴ⁱ`. All three order-16
ranks are `2·7+3·8+2·4=46`. These are centralizer isomorphism types,
not just orders; they follow directly from the presentations.
Every entry passes r≤50. Different orders separate the two sizes;
involution counts 5,1 in order 8 and 9,1,5 in order 16 distinguish
respectively D₈,Q₈ and D₁₆,Q₁₆,SD₁₆.

The completeness proof consumes [VLnil85, Example 1(b), printed p. 212;
Theorem 2 and Examples 1–2, printed p. 213]. A nilpotent group is the
direct product of its Sylow groups, and class numbers multiply. For an
odd prime p, a nonabelian group of order p³ has `k=p²+p−1≥11`;
for orders pᵐ with m≥4, the lower bound from d₄(p)=2p²−1 is at least 17.
For p=2, the order-32 lower bound `k≥11`, reported as d₅(2)=11
in Example 2, combines with Theorem 2 to exclude every order ≥32.
The proof includes this order-32 lower bound as a separate prerequisite;
the paper cites Hall–Senior and Rodemich for the reported minimum.
Orders 8 and 16 have respectively k=5 and k∈{7,10}; a nontrivial
additional Sylow factor would multiply k≥5 by at least 2 and is excluded.

For each remaining 2-group P, let L be its number of complex linear
characters. The standard character comparison gives L=|P/P′|, a power
of 2 with L≤k. The character-degree sum gives
`|P|=Σχχ(1)²≥L+4(k−L)`. At (|P|,k)=(8,5) or (16,7), this forces L=4.
Apply [VLsocle86, Lemma 4, printed p. 88], which classifies nonabelian
2-groups with |P/P′|=4 as dihedral, generalized quaternion or semidihedral,
citing Gorenstein, *Finite Groups*, printed p. 194. The semidihedral
family starts at order 16 here. The stated reduction, character identities
and needed orders of this classification lemma are explicit proof inputs;
the displayed five-group table is derived from them and the presentations,
not copied from a complete table in either paper. Other nonsimple cases
still belong to the complete L₉ target.

### The nonsimple nonabelian α=2 portion of L₉

[VLsocle86, Theorem 2, printed pp. 88–90] supplies the classification
with exactly two conjugacy classes outside the socle. Here α(G) denotes
that number, k(G) the class number, and r(G) the finite-double rank; the
source instead writes r(G) for the class number. Its three cases are
(a) a Frobenius group with complement C₃ and the specified elementary
abelian Sylow actions, (b) C₄ or an inversion extension H⋊C₄, and
(c) C₂×(H⋊C₂), where H in (b),(c) is nontrivial abelian of odd order
with elementary abelian Sylow subgroups. Derive the following bounded
subtable, and prove its presentations, socles, class families and
centralizer isomorphisms. These are roadmap targets with primary-source
support, rather than completed Lean classification proofs.

Write Fₕ=H⋊⟨g⟩ with |g|=3 for case (a), Bₕ=Cₕ⋊⟨t⟩ with |t|=4
acting by inversion for case (b), and Eₕ=C₂×(Cₕ⋊C₂) for case (c).
The exact actions and presentations are fixed below.

| Case | Group | k(G) | Order of G | r(G) |
| --- | --- | --- | --- | --- |
| (a) | F₄=(C₂×C₂)⋊C₃ ≅ A₄ | 4 | 12 | 14 |
| (a) | F₇=C₇⋊C₃ | 5 | 21 | 25 |
| (a) | F₁₃=C₁₃⋊C₃ | 7 | 39 | 65 |
| (a) | F₁₆=C₂⁴⋊C₃ | 8 | 48 | 94 |
| (a) | F₁₉=C₁₉⋊C₃ | 9 | 57 | 129 |
| (b) | B₃=C₃⋊C₄ | 6 | 12 | 32 |
| (b) | B₅=C₅⋊C₄ | 8 | 20 | 64 |
| (c) | E₃=C₂×(C₃⋊C₂) | 6 | 12 | 32 |
| (c) | E₅=C₂×(C₅⋊C₂) | 8 | 20 | 64 |

#### Frobenius actions, finite restriction and presentations

For case (a), write h=|H| and T(u)=gug⁻¹. The action is fixed-point-free.
Theorem 2(a) begins on printed p. 88; its one-dimensional eigenvalue
and two-dimensional irreducible formulas occur on printed p. 89, with
their proof continuing on p. 90. For p≡1 modulo 3 the nontrivial
C₃-action splits into the two nontrivial cube-root eigenvalues; for
p≡2 modulo 3 the polynomial X²+X+1 is irreducible and each Sylow
subgroup has even dimension over Fₚ. Exclude p=3: an order-three
linear transformation on a nonzero F₃-vector space has a nonzero
fixed vector, since (T−1)³=0.

The class formula k(Fₕ)=3+(h−1)/3 gives h≤19 for k≤9. The smallest
eligible 2-Sylow has order 4, and its next possible order is 16;
positive even-dimensional Sylows at p=5,11,17 already have orders
25,121,289. The remaining eligible primes below 20 are 7,13,19,
and only their first powers fit the bound. Distinct eligible Sylow
factors have product at least 4·7=28. Thus exactly
H=C₂²,C₇,C₁₃,C₂⁴,C₁₉ occur. The trivial kernel would give C₃ with
α=0. In particular, this case has k≥4.

Fix these actual presentations:

- F₄: `⟨x,y,g | x²=y²=g³=1, xy=yx, gxg⁻¹=y, gyg⁻¹=xy⟩`.
- F₇: `⟨a,g | a⁷=g³=1, gag⁻¹=a²⟩`.
- F₁₃: `⟨a,g | a¹³=g³=1, gag⁻¹=a³⟩`.
- F₁₆: generators `x₁,y₁,x₂,y₂,g`, with every kernel generator
  squaring to 1, all four commuting pairwise, `g³=1`,
  `gxᵢg⁻¹=yᵢ` and `gyᵢg⁻¹=xᵢyᵢ` for i=1,2.
- F₁₉: `⟨a,g | a¹⁹=g³=1, gag⁻¹=a⁷⟩`.

Prove uniqueness up to group isomorphism under this bound. Over F₂
there is one nontrivial irreducible C₃-module, of dimension two;
semisimplicity gives one copy for h=4 and two copies for h=16.
For h=7,13,19 the two allowable scalar roots are respectively
{2,4}, {3,9} and {7,11}; replacing g by g⁻¹ identifies the two
actions in each pair. No higher-dimensional odd-prime eigenspace
multiplicity fits h≤19. Our left-conjugation convention is compared
with the source's `uᵍ=g⁻¹ug` by inverting the chosen complement
generator where required. Prove the displayed relations present the
specified semidirect products, with the stated group orders and
socle H; the irreducible kernel summands are minimal normal
subgroups and generate H.

For each of these five groups, give every class and centralizer:

- The identity has centralizer Fₕ.
- Each nonidentity kernel orbit `{u,T(u),T²(u)}`, counted once,
  has centralizer H. There are (h−1)/3 such classes.
- The two outside classes are Hg and Hg², represented by g and g²;
  each has centralizer `⟨g⟩≅C₃`.

Prove the outside cosets are single classes using the bijectivity
of 1−T and 1−T² on the kernel. Fixed-point-freeness excludes
nontrivial complement powers from a nonidentity kernel centralizer.
Applying the supplied centralizer-character comparison then gives

`r(Fₕ)=k(Fₕ)+((h−1)/3)h+6=(h²+26)/3`.

Exactly F₄ and F₇ in this case satisfy r≤50.

#### The two inversion families

Cases (b),(c) and their class-number formula k=h+3 are displayed
on printed p. 89, with their proof on pp. 89–90. For nontrivial odd
H the bound k≤9 gives h≤6, so its elementary Sylow structure forces
H=C₃ or C₅. Thus both nonabelian families have k≥6.

For h=3,5, use the exact case-(b) presentation

`Bₕ=⟨a,t | aʰ=1, t⁴=1, tat⁻¹=a⁻¹⟩`.

The action has kernel `⟨t²⟩` and the socle is H×`⟨t²⟩`.
For each h provide these exhaustive class and centralizer families:

- The central singleton classes 1 and t² each have centralizer Bₕ.
- Inside H×`⟨t²⟩`, the pairs
  `{u t^(2j),u⁻¹ t^(2j)}` for nonidentity u∈H and j=0,1,
  with each inverse pair counted once, give h−1 classes.
  Every such centralizer is H×`⟨t²⟩≅H×C₂`.
- The classes Ht and Ht³, represented by t and t³, each have
  centralizer `⟨t⟩≅C₄`.

For h=3,5, use the exact case-(c) presentation

`Eₕ=⟨a,z,t | aʰ=z²=t²=1, za=az, zt=tz, tat⁻¹=a⁻¹⟩`.

Here z generates the extra C₂ factor and the socle is H×`⟨z⟩`.
Its exhaustive families are:

- The central singleton classes 1 and z each have centralizer Eₕ.
- The pairs `{u zʲ,u⁻¹ zʲ}` for nonidentity u∈H and j=0,1,
  counted once per inverse pair, give h−1 classes, with
  centralizer H×`⟨z⟩≅H×C₂` in every case.
- The classes Ht and zHt, represented by t and zt, each have
  centralizer `⟨z,t⟩≅C₂×C₂`.

For both families, prove these class descriptions using the
inversion action and bijectivity of squaring on odd H. The resulting
class number and double rank are

`k(Bₕ)=k(Eₕ)=h+3`,

`r(Bₕ)=r(Eₕ)=2k+(h−1)(2h)+8=2h²+14`.

Thus h=3 gives k=6 and r=32, whereas h=5 gives k=8 and r=64.
Exactly B₃ and E₃ in these families satisfy r≤50. The centralizer
C₄ in (b) and C₂×C₂ in (c) must remain distinct despite their equal
class numbers.

#### Nonisomorphism, the existing abelian entry and scope

Prove the nine displayed nonabelian groups are pairwise
nonisomorphic. Within case (a) their orders differ. Within each
inversion family the orders distinguish h=3 from h=5; between the
two families at fixed h, their Sylow-2 types are C₄ and C₂×C₂.
At order 12, F₄≅A₄ has trivial center, whereas B₃ and E₃ have
center C₂. Thus the repeated order, k or r values do not identify
any two of the entries.

Theorem 2(b) also includes the already listed abelian group C₄.
Its presentation is `⟨t | t⁴=1⟩`, its socle is `⟨t²⟩`, and it
has four singleton classes with centralizer C₄ each: α=2, k=4,
r=16. Retain it in the abelian subtable once; it is a remark here,
not a tenth new nonabelian entry. The nontrivial-H assertion of
exactly two central classes in Bₕ is not applied to C₄. The
trivial-H specialization of case (c) is C₂×C₂ with α=0 and is
excluded.

These nine nonabelian entries together with that existing C₄
constitute the complete α=2 portion of L₉. Four of the nine
nonabelian entries satisfy r≤50; including the existing C₄ gives
five α=2 entries passing the filter. The finite restriction,
presentations, class-centralizer calculations and rank filter
above are derived targets from [VLsocle86, Theorem 2], not a
claim that the source prints this particular bounded table or
that its Lean proof is complete. The other α values and remaining
nonsimple cases, complete L₉/centralizer theorem, independent
r≤50⇒k≤9 reduction, corrected complete 33-group filtering and
finite-list S-separation are further theorem targets. 

### Source-derived nonsimple α=3 subtable

[VLsocle86, Theorem 3(a)–(d), printed p. 90, with proof on pp. 91–92]
supplies the following constructions. Derive the bounded subtable under
k(G)≤9, prove each presentation and socle, and give exhaustive conjugacy
classes and centralizer isomorphisms. These primary-source-supported
classification targets require the explicit mathematical derivations
specified below. The source's r(G) means class number; k(G) and
finite-double rank r(G) use separate conventions here.
The odd-order auxiliary H has elementary abelian Sylow subgroups as in
printed p. 87. Trivial-H boundaries are checked separately below.

#### Case (a): central C3 times an inversion group

The source presents (C3 × H) ⋊ C2, where the involution fixes
the first C3 and inverts H. Thus G=C3 × Dih(H). Its formula
k=6+(3h-3)/2, h=|H|, gives h≤3 when k≤9. For nontrivial H of
type (*) only H=C3 fits. The H=1 specialization would be C6 with
socle C6 and α=0; it is excluded, although the numerical formula
k=6 still holds there.

The bounded nontrivial candidate is C3 × S3, order 18, with
presentation
`<a,z,t | a^3=z^3=t^2=1, za=az, zt=tz, tat^-1=a^-1>`.
Its socle is <a,z>=C3 × C3. The exhaustive families are:

- Three central singleton classes z^j, j=0,1,2: centralizer G.
- Three pairs {z^j a,z^j a^-1}: centralizer <z,a>=C3 × C3.
- Three outside classes z^j Ht, represented by z^j t:
  centralizer <z,t>=C3 × C2=C6.

Hence k=9 and r=3*9+3*9+3*6=72. For nontrivial general H the same
product model has 3 central classes, 3(h-1)/2 inverse-pair classes
with centralizer C3 × H, and 3 outside classes with centralizer C6.
Thus r=3k+(3(h-1)/2)(3h)+18=(9h^2+63)/2. The sole bounded entry
fails r≤50. The socle and exactly three outside classes follow from
the normal prime-order lines in H and the inversion action.

#### Case (b): only the trivial auxiliary factor fits

The source uses (A5 × H) ⋊ C2, with A5 extended to S5 and
H inverted, and gives k=6+(5h-3)/2. The bound k≤9 implies
h≤9/5. Every nontrivial H of type (*) has h≥3 and k≥12, so
there are no bounded nontrivial-H entries.

For the trivial auxiliary factor h=1, the source's condition
A5<z> is S5 identifies S5, with k=7. This is already explicitly
listed in case (d), so count it once. The initial type (*) notation
must not silently authorize H=1 in every case: here the proof's E=1
alternative and the explicit S5 entry qualify this identification.
The bounded S5 centralizer table appears below; no centralizers for
unbounded nontrivial-H case (b) are stated here.

#### Case (c): Frobenius groups with complement C4

Theorem 3(c), printed p. 90, requires every nonidentity complement
element to act fixed-point-freely. At odd q=1 modulo 4 the Sylow
action splits into eigenvalues i,-i with i^2=-1; at q=3 modulo 4,
X^2+1 is irreducible and the Sylow dimension is even. The source's
paired action is z^u=w, w^u=z^-1. No nonzero 2-Sylow kernel is
possible: an order-two linear action in characteristic 2 has a
nonzero fixed vector. The initial H notation already uses odd primes.

The class formula k=4+(h-1)/4 gives h≤21. The eligible odd primes
1 modulo 4 below the bound are 5,13,17, with only their first powers
fitting. Among primes 3 modulo 4, only 3^2=9 fits; 7^2,11^2,19^2
already exceed 21. Products of distinct eligible factors have minimum
5*9=45. Thus precisely H=C5,C3^2,C13,C17 fit. The formal H=1 gives
C4 with α=2 and is excluded. Nontrivial case (c) has k≥5.

Choose left action T(v)=uvu^-1. For cyclic H use
`<a,u | a^p=u^4=1, uau^-1=a^j>` with the following exact parameters:

| H | p | j | j^2 modulo p | Order G | k | r |
| --- | --- | --- | --- | --- | --- | --- |
| C5 | 5 | 2 | -1 | 20 | 5 | 22 |
| C13 | 13 | 5 | -1 | 52 | 7 | 58 |
| C17 | 17 | 4 | -1 | 68 | 8 | 88 |

The two fourth roots are inverse; u maps to u^-1 identifies the two
actions. For H=C3^2 use
`<x,y,u | x^3=y^3=u^4=1, xy=yx, uxu^-1=y, uyu^-1=x^-1>`.
Here T^2=-1 on F3^2. The irreducible C4 representation with
minimal polynomial X^2+1 is unique, and fixed-point-freeness excludes
the linear characters, so this bounded action is unique up to kernel
basis change and complement inversion. Its group has order 36,
k=6 and r=36. These left actions compare with the source's right
conjugation by inverting the complement generator as necessary.

For each group the socle is H: its irreducible kernel summands are
minimal normal subgroups. All classes and centralizers are:

- Identity: centralizer G.
- Each orbit {v,T(v),T^2(v),T^3(v)}, v nonidentity in H, counted
  once: centralizer H; there are (h-1)/4 classes.
- Three outside classes Hu,Hu^2,Hu^3, represented by u,u^2,u^3:
  centralizer <u>=C4 in each case.

The bijectivity of 1-T^j for j=1,2,3 makes each outside coset one
class. Fixed-point-freeness excludes an outside element from a
nonidentity kernel centralizer. Hence
`r=k+((h-1)/4)h+12=(h^2+63)/4`.
The rows (h,k,r) are (5,5,22),(9,6,36),(13,7,58),(17,8,88).
Only the first two satisfy r≤50.

#### Case (d): symmetric groups and existing nilpotent entries

Theorem 3(d), printed p. 90, explicitly lists S5,S4,D8,Q8.
The proof on pp. 91-92 identifies the A5 extension, derives S4
in the quotient-S3 case and D8/Q8 in the order-four quotient case.
The tables below are elementary cycle/presentation derivations,
not centralizer tables printed by this source.

For S4 use adjacent transpositions s1,s2,s3 with si^2=1,
(s1s2)^3=(s2s3)^3=1 and (s1s3)^2=1. Its socle is the normal
Klein four subgroup {1,(12)(34),(13)(24),(14)(23)}.

| Representative | Centralizer type | Order | k(centralizer) |
| --- | --- | --- | --- |
| 1 | S4 | 24 | 5 |
| (12) | C2 × C2 | 4 | 4 |
| (12)(34) | D8 | 8 | 5 |
| (123) | C3 | 3 | 3 |
| (1234) | C4 | 4 | 4 |

These five exhaustive cycle types give k(S4)=5 and
r(S4)=5+4+5+3+4=21. Types 2,3,4 are exactly the three classes
outside the socle.

For S5 use adjacent generators s1,...,s4 with si^2=1,
(si s(i+1))^3=1 for i=1,2,3 and (si sj)^2=1 for |i-j|≥2.
Its socle is A5.

| Representative | Centralizer type | Order | k(centralizer) |
| --- | --- | --- | --- |
| 1 | S5 | 120 | 7 |
| (12) | C2 × S3 | 12 | 6 |
| (12)(34) | D8 | 8 | 5 |
| (123) | C3 × C2=C6 | 6 | 6 |
| (123)(45) | C3 × C2=C6 | 6 | 6 |
| (1234) | C4 | 4 | 4 |
| (12345) | C5 | 5 | 5 |

These seven exhaustive cycle partitions give k(S5)=7 and
r(S5)=7+6+5+6+6+4+5=39. Exactly the odd types 2,3+2,4 lie
outside A5, confirming α=3. This is the same S5 as case (b)
at h=1; S4 is only case (d).

D8 and Q8 are already owned by the nilpotent subtable and are
remarks here, not new entries. For
`D8=<a,t | a^4=t^2=1, tat^-1=a^-1>`, the socle is <a^2>=C2;
classes are {1},{a^2},{a,a^-1},{t,a^2t},{at,a^3t}, with
centralizers G,G,C4,C2 × C2,C2 × C2 respectively.
For `Q8=<a,b | a^4=1, b^2=a^2, bab^-1=a^-1>`, the socle is
<a^2>=C2; classes are {1},{a^2},{a,a^-1},{b,b^-1},
{ab,(ab)^-1}, with centralizers G,G,<a>,<b>,<ab>, the last
three C4. Both have k=5, r=5+5+4+4+4=22, and three outside
classes. Their involution counts (five for D8, one for Q8) distinguish
them despite equal k,r. These two entries remain in the existing nilpotent subtable once.

#### Complete bounded α=3 statement and classification inputs

State and prove the following complete classification: a finite group G
with k(G)≤9 and α(G)=3 is isomorphic to exactly one of the ten groups
in this table. The complete class-centralizer constructions for the first
nine occur above; the concrete M(9) model and its eight centralizers occur
in the nonsolvable-socle subsection below.

| Candidate | Order | k | r | r≤50 |
|---|---|---|---|---|
| C₃×S₃ | 18 | 9 | 72 | no |
| C₅⋊C₄, action 2 | 20 | 5 | 22 | yes |
| C₃²⋊C₄, irreducible order-four action | 36 | 6 | 36 | yes |
| C₁₃⋊C₄, action 5 | 52 | 7 | 58 | no |
| C₁₇⋊C₄, action 4 | 68 | 8 | 88 | no |
| S₄ | 24 | 5 | 21 | yes |
| S₅ | 120 | 7 | 39 | yes |
| D₈ | 8 | 5 | 22 | yes |
| Q₈ | 8 | 5 | 22 | yes |
| M(9), the defined twisted semilinear model | 720 | 8 | 57 | no |

For the solvable-socle branch consume only the solvable-socle
restriction of [VLsocle86, Theorem 3(a),(c),(d), printed p. 90,
proof pp. 91–92]. The odd-order auxiliary H has the elementary-Sylow
condition stated on printed p. 87; require H≠1 in the relevant Frobenius
constructions. The preceding class-number bounds give C₃×S₃,
the four stated C₄-Frobenius groups, S₄, D₈ and Q₈, exactly eight entries.
The A₅-extension construction (b) has nonsolvable socle and is not
used in this branch. The finite kernel restrictions and explicit actions
above are part of the derived bounded theorem.

For the nonsolvable-socle branch, use [VLproperties86, Corollary,
printed p. 29] and its proof's explicit α=3 sentence on the same page.
Here k−β≤8 follows from β≥1 and k≤9; the corollary and that sentence
leave S₅ and its historical M₉. Use the concrete M(9) comparison
proved from the corollary's list in the subsection below; retain that
classification input and the exact modern model, rather than treating
the old name as a new undefined group. The source's unrestricted
Socle Theorem 3 list and its nonsolvable-socle elimination on printed
p. 91 are not completeness suppliers for this branch.

These two disjoint socle branches supply the ten-entry target and its
exhaustiveness statement. Prove every displayed socle, conjugacy-class
partition, centralizer isomorphism and source-name comparison when
formalizing that theorem. Distinct orders separate all entries except
D₈ and Q₈, whose involution counts distinguish them. Precisely six
entries satisfy r≤50. This α=3 theorem is one input to the complete
L₉ theorem, its exact 33-group filter and finite-list S separation;
the α=5,6,7 tables have separate completeness targets.

### The α=4 source subtable with solvable socle

[VLsocle86, Theorem 4, printed pp. 92–95] supplies a necessary list
under α(G)=4 and S(G) solvable. Derive its bounded constructions for
k(G)≤9, prove the displayed presentations/actions and socles, and
provide exhaustive conjugacy classes and centralizer isomorphisms.
The source's class-number r is written k below, separate from our
double rank r. All bounded class-centralizer tables are derived
roadmap targets, not tables claimed to be printed or proved in Lean.
The odd-order auxiliary H has elementary abelian Sylow subgroups.

#### Cases (a),(b): no bounded nontrivial-H entry

(a) is C2^2 × Dih(H). Write W=<y1,y2>=C2^2 and let y3 be the
inversion involution. All three yi commute and have order 2.
They satisfy y1 h y1^-1=y2 h y2^-1=h and y3 h y3^-1=h^-1.
Use the ordinary finite abelian presentation for H. For nontrivial
odd H the socle is W × H, and the complete class families are:

- Four central singleton classes w, w in W: centralizer G.
- Pairs {wh,wh^-1}, h nonidentity, each inverse pair counted once:
  2(h0-1) classes, where h0=|H|; centralizer W × H, order 4h0.
- Four outside classes wHy3, represented by wy3:
  centralizer W × <y3>=C2^3, order and class number 8.

(b) is C2 × B(H), where B(H)=H ⋊ C4 with inversion action.
Its presentation adds commuting generators z1,z2 of orders 4,2
with z1 h z1^-1=h^-1 and z2 h z2^-1=h. The socle is
H × <z1^2,z2>. There are four central classes represented by
z1^(2j) z2^l, 2(h0-1) inverse-pair classes represented by
h z1^(2j) z2^l with centralizer H × C2^2, and four outside classes
Hz1 z2^l and Hz1^3 z2^l. Each outside centralizer is
<z1,z2>=C4 × C2, order and class number 8.

Both cases have k=2h0+6 and
r=4k+2(h0-1)(4h0)+4*8=8h0^2+56. Nontrivial H has h0≥3,
so k≥12: neither supplies a k≤9 entry. The H=1 specialization
in (a) is C2^3, whose socle is the whole group and α=0, so
it is excluded. The H=1 specialization in (b) is C4 × C2,
the already abelian case (g), and must not be counted again.
The class-family assertions above are for nontrivial H.

#### Case (c): t=0 is permitted, but not the trivial kernel

The source gives
G=(C2 × (C2^2)^t × E) ⋊ C3,
t≥0, E=1 or H, (t,E)!=(0,1). A central generator z of order 2
is fixed. With generator g of order 3, each F2 block has action
x_i maps to y_i, y_i maps to x_i y_i; E has the fixed-point-free
C3 action of Theorem 2(a). Put K=(C2^2)^t × E and h0=|K|.
Then G=C2 × (K ⋊ C3), and the socle is C2 × K.

The class formula is k=2(3+(h0-1)/3); k≤9 gives h0≤11/2.
If t=0 and E is nontrivial odd H, the smallest eligible C3-action
kernel has order 7 (odd p=1 mod 3), or 25 for p=5; p=3 is
excluded and other p=2 mod 3 need positive even dimension. Thus
there is no bounded t=0 case. If t≥1, only t=1,E=1 fits.
The excluded t=0,E=1 would give C6 with α=0. No t>0
restriction is silently imposed on the source.

The single bounded group is C2 × A4, order 24. A presentation is
`<z,x,y,g | z^2=x^2=y^2=g^3=1, z central, xy=yx,
gxg^-1=y, gyg^-1=xy>`.
The socle is <z,x,y>=C2^3. Its exhaustive families are two central
singletons 1,z with centralizer G; two nonidentity kernel orbits
z^j{ x,y,xy } with centralizer <z,x,y>=C2^3; and four outside
classes z^j K g^l, j=0,1 and l=1,2, with centralizer
<z,g>=C6. Thus k=8 and r=2*8+2*8+4*6=56.
In general r=4(h0^2+26)/3 follows from the product with C2.
The bounded candidate fails r≤50.

#### Case (d): the cyclic-kernel group of order 18

The source explicitly gives C9 ⋊ C2 by inversion:
`<a,t | a^9=t^2=1, tat^-1=a^-1>`.
Its socle is <a^3>=C3. Classes are the identity; inverse pairs
{a^i,a^-i}, i=1,2,3,4; and the single outside-kernel class <a>t.
Centralizers are respectively G, C9 for each pair, and <t>=C2.
Consequently k=6 and r=6+4*9+2=44.
Exactly the pairs i=1,2,4 and the reflection class lie outside the
socle, so α=4. This is the dihedral group of order 18 with
cyclic kernel C9; it is not the elementary-kernel C3^2 inversion
group in α=1, despite equal order,k,r. Its order-nine elements
distinguish it. It passes r≤50.

#### Case (e): complement C5

The source specifies a Frobenius group with kernel S(G) and
complement C5. Write h0=|S(G)|. Since the socle is solvable,
its Sylow groups are elementary abelian. Fixed-point-freeness
excludes p=5; the dimension of each p-Sylow is a positive multiple
of the multiplicative order of p modulo 5. This comes from the
factor degrees of the fifth cyclotomic polynomial over Fp.
There are (h0-1)/5 nonidentity kernel classes and four complement
classes, giving k=5+(h0-1)/5 and h0≤21.

For p=2 the minimum is 2^4=16; for p=3,7,13,17 the minimum
orders already exceed 21; for p=19 the minimum is 19^2; p=11
has degree one and minimum 11. Products of eligible factors exceed
the bound. Thus only kernels C11 and C2^4 fit. H=1 would give
C5 with α=0 and is not a Frobenius-kernel entry here.

For C11 use `<a,g | a^11=g^5=1, gag^-1=a^3>`.
The primitive fifth roots are 3,9,5,4 modulo 11; changing the
complement generator identifies their actions. For C2^4 use
commuting involutions x1,...,x4, g^5=1, with
g x1 g^-1=x2, g x2 g^-1=x3, g x3 g^-1=x4,
g x4 g^-1=x1 x2 x3 x4. The fifth cyclotomic polynomial is
irreducible of degree four over F2, so the permitted action is
unique. These kernels are irreducible modules and equal the socles.

All classes and centralizers: identity with centralizer G;
nonidentity kernel orbits of size 5 with centralizer the kernel;
four outside classes K g^j, j=1,...,4, with centralizer C5.
Fixed-point-freeness makes 1-g^j bijective and each coset one
class. Hence r=k+((h0-1)/5)h0+20=(h0^2+124)/5.

| Kernel | Order G | k | r | r≤50 |
| --- | --- | --- | --- | --- |
| C11 | 55 | 7 | 49 | yes |
| C2^4 | 80 | 8 | 76 | no |

#### Case (f): complement Q8 and exact two-dimensional modules

The source specifies a Frobenius group with kernel S(G) and
complement Q8. The kernel has odd order: the central involution
cannot act fixed-point-freely on a nonzero F2-vector space.
On every odd-characteristic kernel component that involution must
act as -I. A one-dimensional representation cannot have this
property, since it kills the Q8 commutator. Semisimplicity applies
because the characteristic is coprime to 8.

The nonidentity kernel orbits have size 8. The four nonidentity
Q8 classes are its central involution and its three inverse pairs.
They lift to four outside classes in G. Thus
k=5+(h0-1)/8, and k≤9 implies h0≤33.
Every occurring p-Sylow needs dimension at least two; the only
possible odd prime powers are 3^2=9 and 5^2=25. Dimension three
at p=3 is also excluded: all constituents with central involution
-I have even dimension. The latter fact follows from the
quaternion algebra argument below, independently of group counts.
Products exceed 33. H=1 gives Q8 with α=3 and is excluded.

Here are exact actions, avoiding a name inferred from order or rank.
Write Q8=<u,v | u^4=1, v^2=u^2, vuv^-1=u^-1>. On Fp^2 take
column-vector matrices
A=[[0,1],[-1,0]] for u,
and B=[[a,b],[b,-a]] for v, with (a,b)=(1,1) at p=3 and
(a,b)=(2,0) at p=5. In both fields a^2+b^2=-1, so
A^2=B^2=-I, AB=-BA, and these matrices give Q8 faithfully.
Every nonidentity image either is -I or squares to -I; none has
eigenvalue 1. Thus both actions are fixed-point-free.

An explicit presentation for each G_p uses commuting x,y of order
p and the Q8 generators above, with
u x u^-1=y^-1, u y u^-1=x,
v x v^-1=x^a y^b, v y v^-1=x^b y^-a.
These relations specify K=Fp^2 additively, G_p=K ⋊ Q8,
not a presumed M9 or any other unqualified name.

Bounded action uniqueness has the following concrete algebra
argument to prove. A fixed-point-free module factors
through the algebra with generators U,V satisfying
U^2=V^2=-1 and UV=-VU. It is spanned by 1,U,V,UV.
For p=3 or 5 the displayed matrices make I,A,B,AB independent:
their trace pairing is diagonal with entries 2,-2,-2,-2.
Thus this four-dimensional algebra is M2(Fp). Its simple module
is uniquely Fp^2, and every module is a sum of such modules.
This proves even dimension and, within h0≤33, one permitted
two-dimensional module per eligible prime. The irreducible kernel
is a minimal normal subgroup, so its socle is K. The native
module-classification theorem requires these source-derived algebra inputs.

All classes and centralizers:

- Identity: centralizer G_p.
- Each orbit of a nonzero kernel vector under Q8, counted once:
  centralizer K; (h0-1)/8 such classes.
- The class K u^2: centralizer Q8 (class number 5).
- Classes K{u,u^-1}, K{v,v^-1}, K{uv,(uv)^-1}:
  centralizer respectively <u>,<v>,<uv>, each C4.

Conjugation by K fills each coset by fixed-point-freeness, and
quotient conjugation merges the inverse cosets. The centralizer
of a complement element is its centralizer in Q8 because no
nonzero kernel vector is fixed. Hence
r=k+((h0-1)/8)h0+5+3*4=(h0^2+175)/8.

| Kernel | Order G | k | r | r≤50 |
| --- | --- | --- | --- | --- |
| C3^2 | 72 | 6 | 32 | yes |
| C5^2 | 200 | 8 | 100 | no |

Both have exactly four outside-socle classes. No M9 identification
is made: that symbol's definition in the separate source remains
unqualified and cannot be deduced from these numerical invariants.

#### Case (g) and nonduplication

C4 × C2 is the existing abelian entry with presentation
`<s,z | s^4=z^2=1, sz=zs>`. Its socle is <s^2,z>=C2^2;
it has eight singleton classes, all with centralizer G, so k=8,
r=64 and α=4. Keep it once in the abelian table; case (b)
at H=1 is this same entry. It fails r≤50.

The derived bounded candidates are six nonabelian groups:
C2 × A4 (24,8,56), cyclic-kernel D18 (18,6,44),
C11 ⋊ C5 (55,7,49), C2^4 ⋊ C5 (80,8,76),
C3^2 ⋊ Q8 (72,6,32), C5^2 ⋊ Q8 (200,8,100),
where triples mean (order,k,r); plus the existing C4 × C2 remark.
Different orders distinguish these seven entries. Exactly three
of the six nonabelian candidates pass r≤50. Each constructed
socle is abelian and thus satisfies the required solvability
hypothesis. No conclusion about α=4 nonsolvable socles follows.


The solvability hypothesis stays part of this subtable. Prove the stated
module-degree exclusions, quaternion algebra comparison and exact
class-centralizer descriptions. The complete L₉ theorem and its other
α cases, independent rank reduction, corrected complete 33-group
filter and finite-list S-separation are additional theorem targets.

### Nonsolvable socles: the defect bound and PGL(2,7)

[VLproperties86, Theorem 2 and Corollary, printed pp. 28–30] supplies
a necessary reduction for the nonsolvable-socle part of L₉. Keep its
minimal-normal-subgroup count, defect and outside-socle count distinct.
Its defined PGL(2,7) case below is an additional explicit construction.
The historical M₉ label is compared conditionally with the concrete M(9)
model below using the Corollary's complete list and the model's invariants.

Use β(G)=number of minimal normal subgroups, k(G)=class number,
α(G)=number of conjugacy classes outside S(G), and defect
a=k(G)-β(G). These are three different counts. The source
calls k(G) r(G); here r(G) instead denotes finite-double rank.
In particular β is NOT a class number and the defect a is NOT
α. Theorem 2 gives a≥1+3(β-1)+α when S(G) is
nonsolvable. Its Corollary concerns the larger numerical scope
S(G) nonsolvable and β=k-a with a≤8.

If S(G) is nonsolvable and k≤9, then G is nontrivial and has at
least one minimal normal subgroup: β≥1. Thus a=k-β<=8,
so the Corollary applies. Also β<=k-1, since distinct minimal
normal subgroups intersect trivially and each contains a distinct
nonidentity conjugacy class; hence a≥1. This is a valid necessary
reduction for the target, not an equivalence between k≤9 and
the Corollary's hypotheses.

#### Corollary scope and the historical group-name comparison

The printed p. 29 list is seven simple groups
A7,A5,PSL(2,7),PSL(2,9),PSL(2,11),SL(2,8),PSL(2,13),
together with S5,PGL(2,7),A5 × C2, and the printed symbol M9.
SL(2,8) equals PSL(2,8), since the scalar center over F8 is
trivial; the proof itself lists PSL(2,8). The seven simple groups
already belong to the original simple subtable, and S5 to the
preceding α=3 subtable; none is added again here.

A5 × C2 has k=5*2=10, so is excluded by k≤9. It does satisfy
the larger defect condition: its two minimal normal subgroups are
A5 and C2, giving β=2 and a=8. This demonstrates why the
Corollary's list must be filtered by actual k rather than copied
unchanged into L₉.

#### A precise twisted M(9) model and the source-name interface

Use the explicit group G=M(9) of [PS20, §§1–3, printed pp. 1–6].
Take F=F₃[i] with i²=-1, σ(a)=a³, and ξ=1+i of order 8.
For A in GL₂(F), let ι(A) be 0 or 1 according as det(A) is a
square or nonsquare. Form K={(A,ι(A))} with multiplication
(A,r)(B,s)=(A σ^r(B),r+s), and quotient by
L={(cI,0):c in F nonzero}. Scalar multiplication changes the
determinant by a square, so this is the specified projective
semilinear model, not a group chosen by its numerical invariants.
Its order is 9(9²-1)=720. The normal index-two subgroup
H=PSL₂(F₉) has order 360 and is simple. The faithful outer
automorphism description G=H⟨δσ⟩ gives C_G(H)=1; any
minimal normal subgroup disjoint from H would commute with H,
so H is the unique minimal normal subgroup and S(G)=H, β=1.

[PS20, Tables 1–2, printed pp. 4–6] gives exactly five untwisted
classes and three twisted classes. Its formula
k(M(q²))=(q+1)(q+5)/4 gives k(G)=8 at q=3, and α(G)=3.
Retain the actual representatives and derive each centralizer
isomorphism, not just its order:

| Class representative | Centralizer | k(centralizer) |
| --- | --- | ---: |
| identity | G | 8 |
| upper unipotent u | C₃×C₃ | 9 |
| projective involution w | SD₁₆ | 7 |
| a(ξ)=diag(ξ,ξ⁻¹) | C₈ | 8 |
| a(ζ), ζ of order 10 in F₈₁ | C₅ | 5 |
| [diag(ξ,1),1] | C₄ | 4 |
| [off(ξ,1),1] | C₈ | 8 |
| [off(ξ³,1),1] | C₈ | 8 |

Here off(a,b) has off-diagonal entries a,b. The source tables
supply the class exhaustion and centralizer orders. For the
isotypes, upper translations over F₉ form the order-9 unipotent
centralizer. Put x=[off(ξ,1),1], y=[off(1,1),0]. Then
x has order 8, y²=1, yxy=x³ and y is not in ⟨x⟩;
Thus ⟨x,y⟩=C_G(x⁴)≅SD₁₆; since x⁴ is conjugate to w,
C_G(w)≅SD₁₆. The split representative is x⁻² and
centralized by ⟨x⟩; its centralizer has order 8. For the nonsplit class use the F₉-rational companion matrix
[[0,-1],[1,ζ+ζ⁻¹]]: ζ⁹=ζ⁻¹ makes its trace lie in F₉.
Its projective order is 5. The twisted diagonal representative
has order 4, and the two twisted off-diagonal representatives
have order 8. Their cyclic subgroups therefore exhaust the
respective source centralizers of orders 5,4,8,8. Reuse the
existing SD₁₆ class count; do not infer an isotype from an order
without these explicit subgroups.

The finite-double rank identity then gives
r(G)=8+9+7+8+5+4+8+8=57. Thus this concrete group belongs
to L₉ but fails r≤50. The rank calculation is a derived target
using the existing double-rank interface, not a theorem quoted
from [PS20] or a completed Lean classification.

The old four-page primary does not directly define its M₉.
[PS20, p. 1] explicitly traces M(q²) notation to Passman1968,
p. 261, and identifies q=3 as the degree-10 first member.
A source-theorem-based identification is available: assuming
[VLproperties86, Corollary, printed p. 29], the concrete model
has nonsolvable socle, β=1 and k-β=7≤8. Its order 720 differs
from every other explicitly named group in that corollary.
Consequently it must be isomorphic to the corollary's M₉.
Prove this comparison when consuming that classification input;
it is conditional on that source theorem, not an independently
read definition from Passman or the 1981 thesis. The same model
has socle PSL₂(F₉), not an A₅ socle. Do not silently absorb it
into the different A₅-extension case of [VLsocle86, Theorem 3].
For the printed α=3 list in [VLsocle86, Theorem 3], its auxiliary
group H has odd order h. Types(a),(b),(c) have orders 6h,120h,4h
and 2-adic valuations 1,3,2; the present order 720 has valuation 4.
Type(d) lists S₅,S₄,D₈,Q₈, of orders 120,24,8,8. Thus none is
this model. The complete α=3 theorem above uses only the solvable-socle
cases (a), (c), (d), together with the independent [VLproperties86]
Corollary for S₅ and M(9); it does not use the affected unrestricted
nonsolvable-socle elimination as a completeness supplier.
In its printed p. 91 proof, the claimed |C_G(su)|>12 elimination
also fails for s=[off(ξ,1)] in PGL₂(F₉) and u=σ: s is an
ordinary projective involution with nonsquare determinant,
but su=x has centralizer C₈. Preserve the existing constructions
as qualified cases; do not use that elimination for completeness.
The precise model/rank interface remains conditional on the
stated classification input for the historical name. The complete
L₉ theorem still requires the original Israel tables, the remaining
cases and the complete 33-group filter.


#### The additional defined group: PGL(2,7)

Use the actual model G=GL2(F7)/{cI | c in F7 nonzero}, with
matrix multiplication and the scalar quotient. This defines the
group independently of its order or class number. Its order is
((7^2-1)(7^2-7))/(7-1)=2016/6=336.
The determinant modulo squares is well-defined on G because
scalar multiplication changes determinant by a square. Its
kernel A is PSL2(F7), of index 2 and order 168. The primary
proof on p. 30 identifies this simple socle and G=PGL(2,7).
Use Mathlib `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`
in `Mathlib/LinearAlgebra/Projectivization/PSL/PSL2.lean`, with
`4 ≤ Nat.card F₇`, for simplicity of this actual PSL₂(F₇) model.

There is one minimal normal subgroup, A. Indeed A is normal
simple; any normal subgroup N disjoint from A commutes with A
because [N,A] is contained in N intersect A. The centralizer of
A in G is trivial: A contains upper and lower unipotent matrices
with off-diagonal entry 1. A projective centralizer of either
unipotent actually commutes with its matrix lift, since its
nonzero trace 2 forces the projective scalar factor to be 1.
Commuting with both upper and lower unipotents forces the lift
to be scalar. Hence no nontrivial minimal normal subgroup can
be disjoint from A, and every minimal normal subgroup meeting
A is A. Therefore β=1 and S(G)=A is nonsolvable.

#### Explicit split and nonsplit models

The split torus T_s consists of classes diag(c,1), c in F7 nonzero;
it is C6, generated by D=diag(3,1). Its normalizer adds the swap
matrix W=[[0,1],[1,0]], giving C6 ⋊ C2 by inversion,
the dihedral group D12 of order 12.

For the nonsplit torus use F49=F7[theta]/(theta^2+1), since -1
is a nonsquare in F7. Multiplication by eta=1+2theta in the
basis 1,theta has matrix N=[[1,5],[2,1]]. Its norm is 5, a
generator of F7 nonzero, so eta has order 48: for a divisor d
of 48, d/gcd(d,8)=6 forces d=48. Thus eta generates F49
nonzero and its class generates T_n=F49 nonzero/F7 nonzero,
a cyclic group of order 8.

The field Frobenius fixes 1 and negates theta, represented by
F=diag(1,-1). Since eta^7=norm(eta)/eta, it acts on the
quotient torus by inversion. Thus its normalizer is D16 of
order 16, with actual presentation <N,F | N^8=F^2=1,
FNF^-1=N^-1> in projective classes. The split normalizer has
the analogous presentation <D,W | D^6=W^2=1, WDW^-1=D^-1>.

#### Exhaustive conjugacy classes and centralizers

Every invertible two-by-two matrix is scalar, nontrivial Jordan,
split with two distinct eigenvalues, or nonsplit with irreducible
characteristic polynomial. Taking the scalar quotient gives the
following exhaustive projective types.

1. Scalars give the identity.
2. Nontrivial Jordan matrices give one unipotent class, represented
   by U=[[1,1],[0,1]]. All nonzero Jordan off-diagonal entries are
   conjugate by diagonal matrices. Its matrix centralizer has form
   [[c,b],[0,c]], and its nonzero trace excludes extra projective
   centralizers; quotienting scalars yields the additive F7 group C7.
3. Split regular classes are classified by eigenvalue ratio c!=1
   in F7 nonzero modulo inversion. The ratio classes are {2,4},
   {3,5}, and {6}; choose diag(2,1),diag(3,1),diag(6,1).
   Except c=-1, commuting projectively preserves the two eigenlines,
   so the centralizer is T_s=C6. Swapping them centralizes a
   projective class precisely when c=c^-1; for c=-1 the centralizer
   is the entire normalizer D12.
4. Nonsplit classes are parametrized by T_n minus identity modulo
   inversion. With the generator N their exponent classes are
   {1,7},{2,6},{3,5},{4}. Representatives are N,N^2,N^3,N^4.
   A regular projective centralizer preserves the two conjugate
   eigenlines, giving T_n=C8. Frobenius swaps those eigenlines
   and centralizes precisely the involution N^4, whose centralizer
   is D16. A projective conjugacy is determined by eigenvalue ratio
   up to inversion; scalar rescaling and eigenline exchange account
   for exactly these identifications and no others.

The resulting full table is:

| Representative | Centralizer | Centralizer order | Class size | k(C_G(x)) |
| --- | --- | --- | --- | --- |
| 1 | G=PGL2(7) | 336 | 1 | 9 |
| U | C7 | 7 | 48 | 7 |
| diag(2,1) | C6 | 6 | 56 | 6 |
| diag(3,1) | C6 | 6 | 56 | 6 |
| diag(6,1), split involution | D12 | 12 | 28 | 6 |
| N | C8 | 8 | 42 | 8 |
| N^2 | C8 | 8 | 42 | 8 |
| N^3 | C8 | 8 | 42 | 8 |
| N^4, nonsplit involution | D16 | 16 | 21 | 7 |

The class sizes total 1+48+56+56+28+42+42+42+21=336.
Together with the eigenratio classification this verifies k=9;
the sum alone is a consistency check, not a replacement for the
classification argument. For dihedral groups of order 2n with
even n, the two central classes, n/2-1 rotation pairs and two
reflection classes give k=n/2+3; hence k(D12)=6 and k(D16)=7.
The other centralizers are cyclic, so their k is their order.

#### Socle membership and finite-double rank

Squares in F7 nonzero are {1,2,4}. The unipotent has determinant
1. The split representatives have determinants 2,3,6, so only
the first split regular class lies in A. The norm of eta is the
nonsquare 5; thus N^j belongs to A exactly when j is even.
The four classes outside A are diag(3,1),diag(6,1),N,N^3.
Therefore α=4, agreeing with printed p. 30, while β=1,
k=9 and the independent defect a=8.

The explicit centralizer table gives
r=9+7+2*6+6+3*8+7=65.
Thus PGL2(7) is an additional defined k≤9 nonsolvable-socle
entry, but fails the r≤50 filter. Excluding it from that rank
filter does not remove the need for its full L₉ centralizer data.
The primary states k and α; these centralizer models and
r=65 are derived targets, not assertions that the paper printed
or formally verified the table.


Prove the defect reduction, projective matrix/field models, PSL simplicity
input, torus normalizers, full eigenratio classification and exact
centralizers in the owned group interface. The concrete M(9) and its
conditional historical-name comparison are specified above; retain that
comparison theorem when consuming the Properties Corollary. This subtable
does not assert the complete L₉ theorem. The independent rank reduction,
complete corrected 33-group filter and finite-list S-separation are
separate theorem targets.

### Source-derived α=5 constructions

[CGR, Theorem 2, printed p. 13] explicitly lists
`Z₇⋊Z₆` with order 42 and rank 44, and `SL₂(F₃)` with order 24
and rank 42. Use these as construction and count source pointers;
derive their actual models, socles, conjugacy classes and centralizer
isomorphisms below. The bounded C₆ family also supplies two further
k≤9 constructions. These constructions require the displayed model,
socle, class and centralizer proofs. The 33-group conclusion of [CGR] is
not an input to L₉ completeness or to a complete α=5 classification.
Here α counts classes outside the socle, k is class number and
r is finite-double rank.

#### Fixed-point-free C₆ complements

Let H be a nontrivial abelian group with elementary abelian Sylow
subgroups, and let `⟨g⟩≅C₆` act so that every nonidentity complement
element is fixed-point-free on H. With h=|H|, the nonidentity kernel
orbits have size six and the five nonidentity complement cosets are
single classes. Thus `k=6+(h−1)/6`, and k≤9 implies h≤19.

Exclude 2- and 3-Sylow kernel components: the complement subgroup
of order equal to the characteristic has a nonzero fixed vector on
any nonzero elementary abelian module. At other primes the C₆
representation is semisimple, and every eigenvalue has exact order
six, since a smaller order would fix a vector under a nonidentity
complement power. For p≡1 modulo 6 the primitive roots lie in Fₚ;
for p≡5 modulo 6 their degree is two, whose smallest eligible
kernel order is 5²=25. Among eligible primes at most 19, only
7,13,19 remain; higher powers and products exceed the bound.
Consequently this bounded family has exactly H=C₇,C₁₃,C₁₉.
The two primitive sixth roots at each prime are inverse, and
g↦g⁻¹ identifies the two actions. The trivial kernel would give
C₆ with α=0 and is excluded.

Fix the exact presentations

`Gₚ=⟨a,g | aᵖ=g⁶=1, gag⁻¹=aʲ⟩`

with these parameters:

| p | j | Inverse root | j³ modulo p | Order of Gₚ | k(Gₚ) | r(Gₚ) |
| --- | --- | --- | --- | --- | --- | --- |
| 7 | 3 | 5 | −1 | 42 | 7 | 44 |
| 13 | 4 | 10 | −1 | 78 | 8 | 64 |
| 19 | 8 | 12 | −1 | 114 | 9 | 96 |

Prove that each j has order six and these presentations give the
specified semidirect products. Their normal kernel Cₚ is minimal
normal, and `C_(Gₚ)(Cₚ)=Cₚ`. A normal subgroup disjoint from Cₚ
would commute with it, so cannot be nontrivial. Thus the socle is
Cₚ, and the five outside coset classes give α(Gₚ)=5.

For every Gₚ give the following exhaustive classes and centralizers:

- The identity has centralizer Gₚ.
- Each orbit `{aⁱ,a^(ji),…,a^(j⁵i)}`, i≠0 modulo p, counted once,
  has centralizer Cₚ. There are (p−1)/6 such classes.
- The five classes Cₚgˡ, represented by gˡ for l=1,…,5, each
  have centralizer `⟨g⟩≅C₆`.

Prove each outside coset is one class using the bijectivity of
1−jˡ on the kernel. Fixed-point-freeness excludes outside elements
from a nonidentity kernel centralizer and nonidentity kernel
elements from a complement centralizer. Applying the preceding
centralizer-character comparison gives

`r(Gₚ)=k(Gₚ)+((h−1)/6)h+5·6=(h²+215)/6`.

Exactly G₇ passes r≤50; G₁₃ and G₁₉ still supply k≤9 entries for
this construction family. They are derived extensions of the
same model, not additional rows asserted by the CGR r≤50 list.

#### SL₂(F₃) as Q₈⋊C₃

Use the actual determinant-one matrix group over F₃. A nonzero
first column has eight choices and the determinant-one equation
has three second-column solutions, so its order is 24. Take

`A=[[0,1],[−1,0]]`, `B=[[1,1],[1,−1]]`,
`t=[[0,1],[−1,−1]]`.

Prove the matrix identities
`A²=B²=−I`, `AB=−BA`, `t³=I`, `t≠I`,
`tAt⁻¹=B` and `tBt⁻¹=AB`.
They identify the actual normal quaternion subgroup
`Q₈={I,−I,±A,±B,±AB}`; t cyclically permutes A,B,AB and has
order three. Thus `⟨A,B,t⟩=Q₈⋊C₃` has order 24 and is all of
SL₂(F₃). Compare it with the exact presentation

`⟨u,v,t | u⁴=1, v²=u², vuv⁻¹=u⁻¹,
t³=1, tut⁻¹=v, tvt⁻¹=uv⟩`.

The relations reduce every word to a quaternion word times tʲ,
j=0,1,2, giving at most 24 elements. The matrix image has 24,
so the comparison is an isomorphism, rather than merely a
surjective representation.

Prove the socle is `{I,−I}≅C₂`. Commuting with A and B forces
a matrix to be scalar, so the centralizer of Q₈ in SL₂(F₃) is
{I,−I}. The only normal subgroups of the whole group contained
in Q₈ are 1,{I,−I},Q₈: conjugation by t permutes the three
cyclic order-four subgroups. A minimal normal subgroup disjoint
from Q₈ would commute with it and lie in its centralizer;
a minimal normal subgroup meeting Q₈ lies in Q₈. Hence {I,−I}
is the unique minimal normal subgroup.

Inside Q₈ the six noncentral elements form one conjugacy class:
Q₈ conjugation supplies the inverse pairs, and t permutes them.
Its representative A has centralizer `⟨A⟩≅C₄`. The remaining
sixteen elements have four class representatives t,−t,t²,−t²,
each with centralizer `⟨−I,t⟩≅C₆`. Indeed t is nontrivial
unipotent in characteristic three; every commuting matrix has
form `cI+b(t−I)` with `(t−I)²=0`, and determinant c².
In SL₂(F₃), c=±1 and b∈F₃, giving exactly six matrices and
the displayed cyclic subgroup. The same centralizer applies
to all four representatives.

The abelian quotient by Q₈ distinguishes the two outside cosets;
within either coset, tʲ and −tʲ have distinct traces 2 and 1 in F₃.
Each class therefore has size 24/6=4, and the four classes fill
both cosets. This gives every class and centralizer:

| Representative | Class size | Element order | Centralizer type | k(C_G(x)) |
| --- | --- | --- | --- | --- |
| I | 1 | 1 | SL₂(F₃) | 7 |
| −I | 1 | 2 | SL₂(F₃) | 7 |
| A | 6 | 4 | C₄ | 4 |
| t | 4 | 3 | C₆ | 6 |
| −t | 4 | 6 | C₆ | 6 |
| t² | 4 | 3 | C₆ | 6 |
| −t² | 4 | 6 | C₆ | 6 |

The class arguments and sizes `1+1+6+4+4+4+4=24` give k=7.
Only the first two classes lie in the socle, so α=5. The exact
centralizer sum is `r=2·7+4+4·6=42`, agreeing with [CGR].
Thus this group passes r≤50.

#### Distinctness and retained obligations

These four constructions have different orders 42,78,114,24.
At order 24, SL₂(F₃) has k=7, distinguishing it from S₄ with
k=5 and C₂×A₄ with k=8; its matrix model and presentation
remain the identifying data. Exactly G₇ and SL₂(F₃) among
these four pass r≤50.

The scope is these explicit constructions and the stated bounded
fixed-point-free C₆ family. Other α=5 groups and the complete
L₉/centralizer theorem still require their classification inputs.
The independent r≤50⇒k≤9 reduction, complete corrected 33-group
filtering and finite-list S-separation are additional theorem targets.
CGR's published list is a source pointer for the two constructions,
not a circular completeness proof. All presentation, socle,
class-centralizer and connecting statements are theorem targets.

### An explicit independent rank-reduction contract

[CGR, proof of Theorem 2, printed p. 14] reports the
maximum-order bounds `ℓ(2)=2`, `ℓ(3)=3`, `ℓ(4)=4`, `ℓ(5)=8` for finite
groups with nontrivial centre and class number at most the argument.
The following elementary argument supplies their mathematical derivation;
its formal proof remains a prerequisite, independent of the desired 33-group list.
Only these four order upper bounds are needed for the r≤50 reduction.

#### Elementary proofs of the four order upper bounds

For finite G with nontrivial centre, put g=|G|, z=|Z(G)| and k=k(G).
If G is abelian then g=k. Otherwise z≥2 and G/Z(G) is noncyclic:
a cyclic centre quotient makes every element a power of one lift
times a central element, hence makes G abelian. Groups of order
1,2,3 are cyclic, so the quotient cardinality identity gives g≥4z.
Each noncentral x has two disjoint cosets Z(G), xZ(G) inside C_G(x),
so |C_G(x)|≥2z and its class size is at most g/(2z).
There are exactly z central singleton classes and k−z other classes.
When k≤5, the class equation gives

`g ≤ z+(5−z)g/(2z)` and
`1 ≤ z/g+(5−z)/(2z) ≤ 1/4+(5−z)/(2z)`.

All quantities divided by are positive. Rearranging yields z≤2,
hence z=2, and `g≤2+3g/4` gives g≤8. If k≤4, the same argument
first gives z=2 and then `g≤2+g/2`, so g≤4, contradicting g≥4z=8.
Thus centred groups with k≤4 are abelian; their order equals their
class number. This proves precisely the upper bounds 2,3,4,8 needed
above, without classifying all groups of class number at most five.

Formalize the centre-quotient cyclicity implication, the prime-order
quotient cases, subgroup/quotient and orbit-centralizer cardinalities,
central singleton classes, class partition and these rational
inequalities in the existing finite-group interface. Use Mathlib's
class-equation supplier already named here; do not introduce custom
group or conjugacy-class carriers. Prove these elementary arguments and the following reduction;
none of them is supplied as an axiom.

For a nonidentity representative a, its centralizer has nontrivial
centre, containing a. If its class number is at most j, its order
is at most ℓ(j) and its conjugacy class has size at least |G|/ℓ(j).
Disjointness inside G minus the identity then gives strictly fewer
than ℓ(j) such classes, hence at most ℓ(j)−1. Thus, when k(G)≥10,
the nine smallest nonidentity-centralizer class numbers are bounded
below by `2,3,4,5,5,5,5,6,6`. Every further nonidentity centralizer
has class number at least two. The identity centralizer contributes
k(G), so

`r(G) ≥ k(G)+41+2(k(G)−10) = 3k(G)+21 ≥ 51`.

Prove the class partition, the strict counting bound, these sorted
bounds and the finite sum in the owned interface. With the four
independently formalized order bounds this gives `r(G)≤50 ⇒ k(G)≤9`
without importing the complete L₉ table or the filtered 33-group
conclusion. It does not replace the complete L₉/centralizer table
needed for the next filtering step. These are derived proof targets.


Separately prove the reduction `r(G)≤50 ⇒ k(G)≤9` used in [CGR] Theorem 2.
Spell out its lower bounds on class numbers of groups with nontrivial
center and the centralizer-order/class-equation argument from printed
pp. 13–14; every bound used must be proved or supplied by the complete
L₉ classification, without invoking the desired 33-group conclusion.
Then apply `card_irreducibleCharacters` to every centralizer, compute
`r(G)=Σ_[a]k(C_G(a))` for the complete table, and prove that precisely the
33 explicitly presented groups of [CGR] Theorem 2 satisfy r≤50, with the
four corrected counts above. Finally prove S distinguishes those 33 groups,
using the same label/character formulas and allowed simultaneous relabeling.
This finite-list comparison is separate from general isomorphism transport.

*Needs:* the preceding effective bound and finite-family theorem, group
presentations, finite conjugacy classes and explicit centralizer
isomorphisms; TauCeti `card_irreducibleCharacters`; the preceding CGR S/T
formulas and transport. Dependency order is complete L₉/centralizer table
and the independent reduction → exact rank filtering → the 33-group
classification → finite-list S separation. The generic order bound does
not replace the explicit complete table. [Landauer] supplies the
nonabelian simple subtable stated above; [VL85, VL86] are the general
classification sources cited by [CGR, reference 35]. The abelian entries
and their centralizers are stated above. The α=1, α=2, source-derived α=3, α=4 with solvable socle,
α=5 construction and bounded C₆-family targets,
PGL(2,7) with nonsolvable socle and nonabelian nilpotent subtables specify their complete centralizer families and exact
classification/construction inputs from [VLsocle86, VLnil85, VLproperties86, CGR]. The remaining nonsimple
nonabelian entries, presentations and centralizer isomorphisms are also
required for the complete L₉ theorem. The complete L₉ target has independent
rank-filtering and S-separation dependencies;
neither they nor a list of centralizer orders supplies that theorem.

## Scope and ownership

This roadmap owns the R-matrix/ribbon dictionaries, their comparison with
existing categorical structures, and the finite double/centre dictionary.
It does not own Hopf integrals, Frobenius theory, basic Hopf-module tensor
products, Nichols algebras or bosonization. HopfologicalAlgebra Layers 1–3
and 7 supply those algebraic constructions; QuantumGroups §8.5 supplies
the existing finite-module tensor and pivotal structures.
General quasi-Hopf twisting and quasi-R-matrices belong to
QuasiHopfAlgebrasAndTwists. This roadmap owns the class-equation order
bound and the untwisted finite-double block decomposition, simple modules,
pair-function model and S/T comparison. It also owns the exact order of T
and finite-level SL₂(ℤ/mℤ) factorization. QuasiHopfAlgebrasAndTwists
§§4.3–4.4 own the extensions to a nontrivial 3-cocycle; their
trivial-cocycle specializations recover these statements. The supply
direction is from this roadmap to those sections, so there is no cycle.
Completed R-matrices for generic quantum groups
belong to QuantumGroupsAtRootsOfUnity. GenericQuantumGroupTensorCategories
is a downstream consumer for model and coefficient comparisons; the all-module recovery
theorem here does not turn such completions into elements of `U_q⊗U_q`.
Weak Hopf reconstruction belongs to TensorFibreFunctorsAndReconstruction.
Categorical centralizers and modular-data theorems belong to
BraidedFusionAndModularData.

## Exact supplier contracts

### From Mathlib

Use `HopfAlgebra`, `Bialgebra`, tensor products, convolution, finite duality,
`ModuleCat`, monoidal/rigid/braided categories, monoidal functors and
`Center`. Adopt the carrier/category equivalences between algebraic Hopf
algebras and Hopf objects in modules; required adapters preserve the
chosen multiplication and antipode conventions.

### From QuantumGroups

Section 8.5 supplies `TauCeti.FiniteHopfModuleCat`, its tensor product over `k`,
unit via the counit and duals using `S` and `S⁻¹`. The ordinary finite-module subcategory and monoidal forgetful functor
already occur in these APIs and HopfologicalAlgebra §2.1; Layer 0 adds
only exact-linear and dual-preserving comparison refinements.

### From HopfologicalAlgebra

Layer 1 supplies antipode bijectivity for finite-dimensional Hopf algebras;
Layer 2 supplies all-module monoidality and its finite restriction;
Layer 3 supplies finite-dual comparisons. Its §7.3 only supplies
diagonal bicharacter-graded Yetter–Drinfeld examples, not general Hopf
Yetter–Drinfeld modules; the general owner is
NonsymmetricTannakaReconstruction §5.4.

### From Tau Ceti

Reuse `TauCeti.ConvolutionDual.instHopfAlgebra`, existing comodule and
finite-module carriers, centre/half-braiding structures, and the pivotal,
Drinfeld-morphism and ribbon-category APIs. None supplies an algebraic
R-matrix or a double merely by having the categorical definition.

### From TensorMoritaAndCentres

Section 3.1 supplies the general finite-centre comparison when `k` is
algebraically closed. Over an arbitrary field, the coordinate module model
and exact-tensor kernel/cokernel construction of 3.1 here supply finiteness
and exactness directly. Neither comparison assumes semisimplicity.

### From NonsymmetricTannakaReconstruction

Sections 1.3 and 2.1–2.4 supply finite exact faithful strong-monoidal
reconstruction, the Hopf structure on the finite dual endomorphism algebra,
and a tensor equivalence preserving the fibre functor. Layer 3 supplies
the R-form and coquasitriangular/braided reconstruction dictionary;
§1.3 here adds only the finite-dual and left/right-coaction adapters.
This supplier does not depend on Layer 3 here.

### Finite-group double supplier refinements

Mathlib's `GroupTheory/ClassEquation.lean` supplies
`sum_conjClasses_card_eq_card`; the orbit–centralizer formula gives the
reciprocal-centralizer class equation used in the rank bound.
`RepresentationTheory/Maschke.lean` supplies semisimplicity when the group
order is nonzero in k; `RepresentationTheory/Character.lean` supplies
`FDRep.char_orthonormal` under its algebraically closed, nonmodular
hypotheses; `RepresentationTheory/Induced.lean` supplies `Representation.ind`.
TauCeti `CharacterTable/Table.lean` supplies `basisIrreducibleCharacter`
and `card_irreducibleCharacters`; `CharacterTable/Completeness.lean` supplies
`ClassFunction.basisOfIrreducibleCharacters` and
`ClassFunction.le_span_irreducibleCharacters`. All apply to finite
centralizers over ℂ. This roadmap owns the left graded induction, character
identification and particular matrix-module comparison theorems.

Mathlib `RingTheory/Morita/Matrix.lean` supplies
`IsMoritaEquivalent.matrix`, `ModuleCat.matrixEquivalence` and
`moritaEquivalenceMatrix`. NoncommutativeFlatness §0.10 supplies its
ring-level progenerator, full-idempotent-corner and invertible-bimodule
characterizations of Morita equivalence. The Mathlib matrix equivalences
already include
their diagonal-idempotent/column maps and unit/counit.
FiniteTensorAndExactModuleCategories §0.1
supplies finite-linear progenerator refinements; the selected full diagonal
idempotent and column-module maps are specified above.
BraidedFusionAndModularData §§1.1, 2.1–2.2 supply categorical fusion and
Verlinde under their hypotheses. TensorGroupActionsAndEquivariantization
§1.2 supplies the generic stabilizer-cocycle classification.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
  Mathematical Surveys and Monographs 205, AMS, 2015, §§5.2–5.3,
  7.14–7.15, 8.3 and 8.9–8.11; with the authors' corrections dated
  November 8, 2026.
- [Kassel] C. Kassel, *Quantum Groups*, Graduate Texts in Mathematics 155,
  Springer, 1995, Theorem VIII.2.4, Propositions VIII.3.1 and VIII.4.1,
  Definition IX.4.1, Lemma IX.4.2, Theorem IX.4.4 and Propositions
  XIV.6.2–XIV.6.4. Kassel uses the factor order `(H^op)* ⊗ H`;
  the coordinate model here follows EGNO (7.47) on `H ⊗ H*cop`,
  with the comparison adapters of 3.1.

- [CGR] A. Coste, T. Gannon and P. Ruelle, *Finite Group Modular Data*,
  [hep-th/0001158v2](https://arxiv.org/abs/hep-th/0001158v2),
  18 February 2000, §2.2 printed pp. 7–10 (equations (2.12)–(2.19)),
  printed pp. 12–14 (equation (2.25), Theorem 2 and its group-table dependencies),
  printed p. 19 (equation (3.17) and the finite pair model), and conclusion
  printed p. 35 for the untwisted congruence statement. The explicit block,
  basis, trace and conductor comparisons above are derived targets.

- [VLnil85] A. Vera López, *The Number of Conjugacy Classes in a Finite
  Nilpotent Group*, Rendiconti del Seminario Matematico della Università
  di Padova 73 (1985), 209–216,
  [primary article](https://www.numdam.org/item/RSMUP_1985__73__209_0.pdf).
  Example 1(b), printed p. 212, gives the nonabelian p³/p⁴ class counts;
  Theorem 2 and Examples 1–2, printed p. 213, give the order reductions
  and report the low-order minima with Hall–Senior/Rodemich references.
  The printed p. 212 formula, `p²+p(p²−1)`, is used for the larger
  nonabelian p⁴ value; the p. 213 summary prints `p³+p`, which agrees
  only at p=2. The minimum d₄(p)=2p²−1 and the present p=2 table are
  unaffected by that misprint. The paper does not give the presentations
  or complete centralizer table; those are derived above using the
  stated classification and character inputs.
- [VLsocle86] A. Vera López, *Grupos finitos con un número pequeño de
  clases de conjugación fuera del socle*, Revista de la Real Academia de
  Ciencias Exactas Físicas y Naturales 80 (1–2) (1986), 87–95,
  [primary article](https://dmle.icmat.es/pdf/RRACEFN_1986_80_01-02_11.pdf),
  [bibliographic record](https://eudml.org/doc/42759).
  Theorem 1 and its proof on printed p. 87 characterize α=1 and give the
  class-number formula. The seven-entry k≤9 restriction, presentations,
  centralizer families and double-rank filter above are derived from
  this theorem. Theorem 2 and its proof on printed pp. 88–90 supply
  the α=2 classification; its nine nonabelian entries, the existing C₄
  remark, actions, presentations, centralizers and rank filter above
  are derived under k≤9. Theorem 3(a)–(d), printed p. 90, with
  proof on pp. 91–92, supplies the bounded α=3 constructions, actions
  and class-number restrictions derived above; repeated S₅ and the
  existing D₈/Q₈ are counted once. The α=3 source-name comparison is the
  conditional M₉/M(9) comparison stated above; the unstated α=5,6,7
  tables have separate source-comparison obligations. Theorem 4,
  printed pp. 92–95, supplies the
  α=4 necessary constructions under solvable socle; its six bounded
  nonabelian groups and existing C₄×C₂ remark are derived above.
  The t≥0 boundary and stated actions are retained. These statements
  are not cited as a complete L₉ table.
- [VLproperties86] A. Vera López, *Dos propiedades relativas al problema
  de la clasificación de los grupos finitos por el número de clases de
  conjugación y el de normales minimales*, Revista de la Real Academia de
  Ciencias Exactas Físicas y Naturales 80 (1–2) (1986), 27–30,
  [primary article](https://dmle.icmat.es/pdf/RRACEFN_1986_80_01-02_04.pdf),
  [bibliographic record](https://eudml.org/doc/42752).
  Printed p. 27 defines β as the number of distinct minimal normal
  subgroups; Theorem 2 and Corollary, printed pp. 28–30, concern the
  defect k−β for nonsolvable socles. Printed p. 30 identifies PGL(2,7)
  with k=9 and α=4; the projective matrix models, complete centralizer
  table and r=65 above are derived targets. The explicit M(9) comparison above uses the corollary as
  a classification input, not a directly read old definition;
  its source-to-model and full-L₉ proofs remain obligations.
- [PS20] S. Pavlíková and J. Širáň, *Characters of twisted fractional
  linear groups*, [arXiv:2009.12963v1](https://arxiv.org/abs/2009.12963v1),
  27 September 2020. Printed pp. 1–2 define M(q²) and its
  semilinear matrix quotient; p. 1 traces the notation to
  Passman1968 p. 261. Tables 1–2, printed pp. 4–6, give
  conjugacy-class exhaustion and centralizer orders; §3, p. 6,
  gives k=(q+1)(q+5)/4. The q=3 centralizer isotypes, r=57
  and conditional comparison with the Properties1986 label are
  derived here. This source is not a complete L₉ classification.
- [VL85] A. Vera López and J. Vera López, *Classification of finite groups
  according to the number of conjugacy classes*, Israel J. Math. 51
  (1985), 305–338, [DOI 10.1007/BF02764723](https://doi.org/10.1007/BF02764723).
- [VL86] A. Vera López and J. Vera López, *Classification of finite groups
  according to the number of conjugacy classes II*, Israel J. Math. 56
  (1986), 188–221, [DOI 10.1007/BF02766124](https://doi.org/10.1007/BF02766124).
  These are the general classification sources in [CGR, reference 35].
- [Landauer] C. A. Landauer, *Simple Groups with 9, 10, and 11 Conjugate
  Classes*, PhD thesis, California Institute of Technology, 1973
  (submitted 11 July 1972),
  [primary thesis](https://thesis.caltech.edu/10668/01/Landauer_CA_1973.pdf).
  Printed p. 3 states the nine-class nonabelian simple-group theorem;
  Table I, printed p. 50, lists the nonabelian simple groups with at most
  eleven classes. Sections 2–4 give its group-theoretic inputs,
  class-equation search and centralizer/elimination arguments. The
  eight-class general-group thesis cited on printed pp. 1 and 53 is
  E. K. Annaveddar, *Determination of the finite groups having eight
  conjugate classes*, Arizona State University, 1971; this bibliographic
  pointer is not the complete general-group statement used by L₉.
  Table II and its note on printed pp. 51–52 concern known examples
  beyond eleven classes and do not assert their complete classification.
