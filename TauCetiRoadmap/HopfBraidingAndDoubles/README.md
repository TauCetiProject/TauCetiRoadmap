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
For a finite group G, Layer 3 also identifies the simple modules of the
double of ℂG with centralizer-induced modules, compares the CGR modular
matrices with the categorical trace and twist, and shows that only
finitely many groups have a double with at most R simple modules.
FiniteGroupConjugacyAndCentralizers supplies the explicit groups and
centralizer data used there.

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

### 3.3 The finite-group double: basis and convention comparisons

Specialize §§3.1–3.2 to the double of the group algebra over any field k
and finite group G, including the trivial group. Use the specified standard presentation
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
same-carrier R, braiding, pivot and twist comparisons. Reuse the finite
dual of §0.2 and the existing dictionaries of Layers 1–3.
*Needs:* §§0.2, 2.2, 3.1–3.2; HopfologicalAlgebra Layers 1–3; QuantumGroups
§8.5.

### 3.4 Centralizer-induced simple modules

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
are reused, not reconstructed. Consequently the number r(G) of isomorphism
classes of simple D_std(ℂG)-modules is
`r(G)=Σ_[a]|Irr(C_G(a))|=Σ_[a]k(C_G(a))`, the integer κ(G) of
FiniteGroupConjugacyAndCentralizers.

Mathlib's induced carrier is the diagonal coinvariant construction, with
H-action `[h⊗w]↦[hg⁻¹⊗w]`. Prove the exact comparison with the left tensor
model used here by `[h⊗w]↦h⁻¹⊗w`: its diagonal relation maps to the balanced
relation, and its action maps to left multiplication by g. This inversion
adapter is needed before identifying the graded simple modules. The
particular matrix-module comparison is a target here; the generic matrix
Morita equivalence, the character basis and the count are supplied, with
their hypotheses.
*Needs:* §3.3; NoncommutativeFlatness §0.10; FiniteTensorAndExactModuleCategories
§0.1; Mathlib `MonoidAlgebra`, `IsSemisimpleModule k[G] V` in
`RepresentationTheory/Maschke.lean`, `Representation.ind` in
`RepresentationTheory/Induced.lean`, `ModuleCat.matrixEquivalence` and
`FDRep.char_orthonormal` in `RepresentationTheory/Character.lean`; Tau Ceti
`basisIrreducibleCharacter`, `card_irreducibleCharacters`,
`ClassFunction.basisOfIrreducibleCharacters` and
`ClassFunction.le_span_irreducibleCharacters`.

### 3.5 CGR S/T and the finite function carrier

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
trivial G and m=1. The number of labels is r(G)=`Σ_a|Irr(C_G(a))|` of §3.4.
The field assertion concerns entries, independently of representation
carrier descent. The cyclotomic-entry and exact-exponent comparisons are
proved on these same modules and pair functions. Sources: [CGR]
Proposition 1(b), printed p. 10; its untwisted congruence statement in the
conclusion, printed p. 35, and the finite pair model.
*Needs:* §3.4; Mathlib `FDRep.char_orthonormal`, finite function spaces,
matrix change of basis and integer powers of commuting group elements;
Tau Ceti `basisIrreducibleCharacter`, `card_irreducibleCharacters`,
`ClassFunction.basisOfIrreducibleCharacters` and
`ClassFunction.le_span_irreducibleCharacters`.

### 3.6 Same-carrier trace, twist and fusion comparison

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
multiplicity is `dim Hom_(C_G(c))(W_ρ,X_c)∈ℕ`. Prove that it equals the
CGR Verlinde sum by finite character orthogonality. Then, after the exact
S conjugation/normalization adapter and the displayed inverse-monodromy
comparison, identify the same multiplicities with the categorical fusion
rules and Verlinde formula of BraidedFusionAndModularData §§1.1, 2.1–2.2,
under their modular-category hypotheses. Matrix S/T relations alone do not
prove this nonnegativity. Source: [CGR] equation (2.15) and its cited
multiplicity interpretation.

The dependency order is: existing double basis and matrix/group-algebra
suppliers → actual complete simple modules → complete finite function
basis → S/T, exponent and trace comparison → fusion/Verlinde comparison.
The generic equivariantization stabilizer theorem stays with
TensorGroupActionsAndEquivariantization §1.2 and is not used here. None of
the generic categorical statements is reconstructed here.
*Needs:* §§1.1, 2.2, 3.1–3.5; BraidedFusionAndModularData §§1.1, 2.1–2.2.

### 3.7 Rank bound, finiteness and isomorphism transport

For the untwisted finite-group family let r(G)=`Σ_[a]|Irr(C_G(a))|` be the
number of simple D_std(ℂG)-modules of §3.4 and `k(G)=|ConjClasses(G)|`.
Each centralizer has a trivial irreducible module, so k(G)≤r(G). For each
R≥1 prove the effective bound

`r(G)≤R ⇒ |G|≤R^(2^(R−1))`,

by applying Landau's bound, Tau Ceti's
`TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le`, with
Q=R. Since r≥1, there is nothing to prove at R=0.

For every integer R≥1, prove that the isomorphism classes of finite groups
G with `r(G)≤R` form a finite set: there is a finite family of pairwise
nonisomorphic finite groups, each of order at most R^(2^(R−1)), such that
every such G is isomorphic to exactly one member. This follows from the
finiteness theorem of FiniteGroupConjugacyAndCentralizers §0.1 and
k(G)≤r(G). The theorem includes the trivial group and is not an
enumeration algorithm.

For every group isomorphism `f:G≃*H`, construct its bijection on conjugacy
classes and the induced centralizer isomorphisms; transport irreducible
characters by pullback. Prove that the resulting label bijection preserves
r and both displayed CGR S and T matrices. This transport theorem asserts
preservation under group isomorphism; it supplies no converse outside the
finite list of §3.8. The rank uses all simple labels, including those with
coincident twist eigenvalues.
*Needs:* §§3.4–3.5; FiniteGroupConjugacyAndCentralizers §0.1; Tau Ceti
`TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le`.

### 3.8 The 33 explicit models: ranks and finite-list S-separation

Let P₃₃ be the following 33 explicitly presented models, with the actions,
conjugacy classes and centralizer isomorphisms fixed in
FiniteGroupConjugacyAndCentralizers:

- The eight abelian groups 1, C₂, C₃, C₄, C₂×C₂, C₅, C₆, C₇ (§2.1 there).
- The six symmetric and alternating groups S₃ (§3.1), A₄ (§3.2), S₄ and
  S₅ (§3.3), A₅ and A₆ (§§1.1, 1.3).
- The eight dihedral and quaternion models D₁₀ and D₁₄ (§3.1), D₈, Q₈,
  D₁₆, Q₁₆ and SD₁₆ (§2.2) and D₁₈ (§3.4); subscripts here denote orders.
- The seven Frobenius models C₅⋊C₄ with action 2 and C₃²⋊C₄ with the
  irreducible action (§3.3), C₇⋊C₃ with action 2 (§3.2), C₃²⋊C₂ with
  inversion (§3.1), C₃²⋊Q₈ with the F₃ matrix action and C₁₁⋊C₅ with
  action 3 (§3.4), and C₇⋊C₆ with action 3 (§3.7).
- The four remaining models C₂×S₃ and C₃⋊C₄ with inversion (§3.2),
  PSL₂(F₇) (§1.1) and SL₂(F₃) (§3.7). The order-12 inversion model is the
  dicyclic DC₃ of [CGR]; its presentation is B₃ there.

By §3.4, r(G)=κ(G) for each model, so the values of κ computed there are
its ranks; prove that all 33 are at most 50. Prove that their S matrices
are pairwise inequivalent under simultaneous relabeling, using the formula
of §3.5 with the character evaluations of the centralizers and the
conjugation maps of the class representatives. Class numbers and
centralizer isotypes alone determine the rank but not S. This is the
finite-list consequence stated after [CGR] Theorem 2 on printed p. 13. It
is separate from the isomorphism transport of §3.7 and does not prove that
every finite group with r≤50 occurs in P₃₃.

Prove the implication r(G)≤50 ⇒ k(G)≤9 from r(G)=κ(G) and
FiniteGroupConjugacyAndCentralizers §0.3; it uses no classification of the
groups with at most nine classes.
*Needs:* §§3.4, 3.5, 3.7; FiniteGroupConjugacyAndCentralizers §§0.3, 1.1,
1.3, 2.1, 2.2, 3.1–3.4, 3.7.

Literature remark: [CGR] Theorem 2, printed p. 13, states that there are
precisely 33 finite groups, up to isomorphism, with at most 50 primaries,
and the remark after it says that S determines every group in that list.
The proof on printed pp. 13–14 uses the classification tables and
centralizer orders of reference [35], namely [VL85, VL86]. That every group
with r≤50 is in P₃₃ is this cited classification, not a target here. In the
printed list, the dihedral group of order 18 has 44 primaries, by
`(m²+7)/2` at m=9, and `Z₂×S₃` has 32, by `r(Z₂)r(S₃)=4·8`; the source
prints 43 and 44 respectively. Two further printed counts are corrected by
equation (2.25): the Frobenius group `Z₇⋊Z₃` of order 21 has
`r=5+7+7+3+3=25`, rather than 32, and `PSL(2,7)` has `r=6+5+3+4+7+7=32`,
rather than 35. For the order-21 group, the five centralizers have types
`G, Z₇, Z₇, Z₃, Z₃`; the two nonidentity `Z₇` classes are the orbits
`{a,a²,a⁴}` and `{a³,a⁵,a⁶}` in the presentation
`⟨a,b | a⁷=b³=1, bab⁻¹=a²⟩`. For `PSL(2,7)`, the six centralizers have
types `G, D₈, Z₃, Z₄, Z₇, Z₇`, where `D₈` has order 8 and five conjugacy
classes. The corrected counts do not change membership in the list.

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

## Scope and ownership

This roadmap owns the R-matrix/ribbon dictionaries, their comparison with
existing categorical structures, and the finite double/centre dictionary.
It does not own Hopf integrals, Frobenius theory, basic Hopf-module tensor
products, Nichols algebras or bosonization. HopfologicalAlgebra Layers 1–3
and 7 supply those algebraic constructions; QuantumGroups §8.5 supplies
the existing finite-module tensor and pivotal structures.
General quasi-Hopf twisting and quasi-R-matrices belong to
QuasiHopfAlgebrasAndTwists. This roadmap owns the untwisted finite-group
double of §§3.3–3.8: its block decomposition, simple modules, pair-function
model and S/T comparison, the exact order of T and the finite-level
SL₂(ℤ/mℤ) factorization, the identity r(G)=κ(G) and its rank consequences,
and the ranks and S-separation of the 33 explicit models.
FiniteGroupConjugacyAndCentralizers owns the explicit groups, their
conjugacy classes, centralizers and κ, the finiteness of the groups with
bounded class number and the implication κ≤50 ⇒ k≤9; it does not depend on
this roadmap.
QuasiHopfAlgebrasAndTwists §§4.3–4.4 own the extensions to a nontrivial
3-cocycle; their trivial-cocycle specializations recover these statements.
The supply direction is from this roadmap to those sections, so there is no
cycle.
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

### From FiniteGroupConjugacyAndCentralizers

Section 0.1 supplies the finiteness of the groups with a bounded class
number, used in §3.7, where Landau's order bound is Tau Ceti's
`TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le`; §0.3 supplies the
implication κ≤50 ⇒ k≤9, used in §3.8. Sections 1.1, 1.3, 2.1, 2.2, 3.1–3.4
and 3.7 supply the presentations, conjugacy classes, centralizer
isomorphisms and values of κ of the 33 models of §3.8.

### Finite-group double supplier refinements

Mathlib's `RepresentationTheory/Maschke.lean` supplies semisimplicity when the group
order is nonzero in k; `RepresentationTheory/Character.lean` supplies
`FDRep.char_orthonormal` under its algebraically closed, nonmodular
hypotheses; `RepresentationTheory/Induced.lean` supplies `Representation.ind`.
TauCeti `CharacterTable/Table.lean` supplies `basisIrreducibleCharacter`
and `card_irreducibleCharacters`; `CharacterTable/Completeness.lean` supplies
`ClassFunction.basisOfIrreducibleCharacters` and
`ClassFunction.le_span_irreducibleCharacters`. All apply to finite
centralizers over ℂ. This roadmap owns the left graded induction, character
identification and particular matrix-module comparison theorems of §3.4.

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

**Source limitation.** [CGR] §2.2, equation (2.25), Theorem 2 with its S
remark and reference [35], equation (3.17) and the conclusion are direct
source locators for §§3.5–3.8. The tables of [VL85, VL86] were not read;
they are cited only in the literature remark of §3.8, on which no target
depends.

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
  printed pp. 12–14 (equation (2.25), Theorem 2 and its S remark),
  printed p. 38 (reference [35] for its group-table dependencies),
  printed p. 19 (equation (3.17) and the finite pair model), and conclusion
  printed p. 35 for the untwisted congruence statement. The explicit block,
  basis, trace and conductor comparisons above are derived targets.
- [VL85] A. Vera López and J. Vera López, *Classification of finite groups
  according to the number of conjugacy classes*, Israel J. Math. 51
  (1985), 305–338, [DOI 10.1007/BF02764723](https://doi.org/10.1007/BF02764723).
- [VL86] A. Vera López and J. Vera López, *Classification of finite groups
  according to the number of conjugacy classes II*, Israel J. Math. 56
  (1986), 188–221, [DOI 10.1007/BF02766124](https://doi.org/10.1007/BF02766124).
  These are the general classification sources in [CGR, reference 35].
