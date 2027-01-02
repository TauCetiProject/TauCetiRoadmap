# Roadmap: finite-group central algebras and their characters

**Summary.** For a finite group G, this roadmap classifies the connected
separable commutative algebra objects in the Drinfeld centre of Vec_G,
the category of finite-dimensional G-graded vector spaces with trivial
associator. The classification uses a subgroup H of G, a normal subgroup
F of H, a scalar two-cocycle on F, and a compatible conjugation action.
It identifies exactly which of these algebras have only the trivial
category of local modules, computes their characters on commuting pairs,
and develops the complete S₃ example. The same classification applied
to G × G gives concrete algebra-valued data for group-theoretical
modular invariants, retaining distinctions invisible to a character.

QuasiHopfAlgebrasAndTwists supplies the finite-group double and its
representation category; ConcreteFusionCategories supplies Vec_G and
pointed module categories; TensorGroupActionsAndEquivariantization
supplies abstract commutative algebras and local modules over ℂ. Mathlib
supplies multiplicative cocycles and coboundaries; CohomologyOfGroups supplies
conjugation after the explicit additive coefficient comparison.
The new work is the central-algebra classification and its explicit trace
formulas, rather than another construction of those tensor categories.

Layer 0 fixes the graded-action model and induction of algebra objects.
Layer 1 proves the classification and the local-module criterion.
Layer 2 computes characters, product-group invariants and the small
group examples which test the coordinate conventions.

## Conventions

- G is finite and k is algebraically closed of characteristic zero.
  Characters, product-category comparisons, the S₃ modular example, and all
  statements about local modules (including §§0.2 and 1.2) use k = ℂ.
  The algebra-coordinate and parameter classification remains over k. This is the
  untwisted double: no formula here implicitly treats a nontrivial
  associator as trivial.
- C_G = Z(Vec_G) uses the existing centre and finite-double comparison.
  Its coordinate objects are finite-dimensional G-graded spaces V
  with a G-action taking V_f to V_gfg⁻¹. The braiding is
  x_f ⊗ y ↦ f·y ⊗ x_f. Derive the ribbon structure from the native
  centre convention and compare its matrices to the supplier; retain
  any inverse-generator reindexing explicitly.
- A is an actual native algebra object, with multiplication, unit,
  grading and equivariance. Commutativity means braided
  commutativity, not ordinary commutativity of its underlying algebra.
  Separable means that multiplication splits as an A-bimodule map.
  Connected means dim Hom_C_G(𝟙,A) = 1. Prove its equivalence to the
  indecomposability condition used in the classification. An arbitrary
  nondegenerate Frobenius pairing is not the definition of separability.
  [D], pp. 5–6, uses a nondegenerate Frobenius form in its separability
  convention. Establish the normalized special-Frobenius/bimodule-splitting
  comparison for these algebras before using its graded-pairing arguments;
  do not infer a splitting from an arbitrary Frobenius form.
- Use right modules and the native local-module condition that the
  action is unchanged by double braiding. “Trivializing” means that
  the category of local modules over ℂ is tensor equivalent to Vec_ℂ.
- A normalized cocycle γ : F × F → kˣ obeys
  γ(f,g) γ(fg,h) = γ(g,h) γ(f,gh), with unit values 1.
  All conjugation actions and gauge maps are specified on actual
  subgroup elements. Coefficients live in units, not arbitrary k.
- The commuting-pair character is χ_V(x,y) = Tr(y | V_x), for xy = yx.
  For a cocycle algebra with action h(e_f) = ε_h(f)e_hfh⁻¹, this is
  ε_y(x), not ε_x(y). The ratio direction is derived from the action
  and braided commutativity before it is used in induction formulas.
- Induced algebras are products over cosets with transported fibres,
  not group algebras induced only as vector spaces. Distinguish equality
  of cosets from equality of chosen G representatives in every product.

## Layer 0: graded actions and induced algebras

### 0.1 The coordinate model and characters

Consume QuasiHopfAlgebrasAndTwists §§4.2–4.3 at ω = 1: its native
graded-action/double/centre dictionary, tensor, unit, braiding and dual
comparisons, and centralizer simple labels. Use these same categories and
maps for algebra coordinates and arbitrary-object characters. The grade of
a tensor is the product of grades in their given order.

Develop the character API: additivity, invariance under conjugation of
commuting pairs, tensor multiplication with the correct grading sum,
duality and invariance under object isomorphism. For ℂ prove the
commuting-pair inner-product identity

    dim Hom_C_G(V,W) = (1/|G|) Σ (x,y ∈ G; xy=yx) conjugate(χ_V(x,y)) χ_W(x,y).

Consume the supplier's orthogonality and completeness for its simple labels
(conjugacy class and irreducible centralizer representation) and recover each
simple multiplicity from this arbitrary-object pairing. A sum over all pairs
is allowed only after extending the character by zero on noncommuting
pairs. Consume its conjugacy transport of the centralizer representation,
not just a list of pairs with duplicate simple labels.

*Source:* [D], Proposition 3.1.1, pp. 11–12, and the character and
Hom-pairing formulas on p. 14. The printed v1 pairing conjugates its second
factor; the conjugate-first convention above gives the same Hom dimension.
Its twist acts by f⁻¹ on V_f, so the ribbon comparison must retain that
convention rather than copying T entries without a comparison.

*Needs:* ConcreteFusionCategories §0.1; QuasiHopfAlgebrasAndTwists
§§4.2–4.3; Mathlib finite-dimensional representations, traces and finite
sums; PivotalSpherical §§2.1, 3.1–3.4.

**Check.** For G = {e} this character is ordinary vector-space dimension
and the pairing is dim(V)dim(W). A one-dimensional representation in
degree e has χ(e,y) equal to its ordinary group character.

### 0.2 Induction of central algebra objects

For H ≤ G and a braided commutative algebra B in C_H construct
Ind_H^G(B) as the space of functions a : G → B satisfying
a(gh) = h⁻¹·a(g). Multiplication is pointwise and the G-action is
(t·a)(g) = a(t⁻¹g). The x-graded part consists of functions whose
value at g lies in B_g⁻¹xg. Prove the action, grading, algebra and
braided-commutativity identities. Give the equivalence with the coset
direct-sum model, unit, dimension [G:H]dim(B), and independence from
coset representatives.

Construct the degree-e central algebra k^(G/H) and its distinguished
idempotents. For k = ℂ construct the braided equivalence between its local
modules in C_G and C_H. Identify induced B as the algebra transported along
this equivalence and forgotten to C_G. Prove preservation of
separability and connectedness, and the corresponding equivalence of
local module categories over ℂ. Establish the construction by algebra and
module maps, including the balanced tensor comparisons over ℂ.

For coordinates [g,e_f] with [gh,e_f] = [g,h·e_f], give the product
for g' = gh:

    [g,e_f] [gh,e_f'] = [g, e_f (h·e_f')].

Products in different cosets are zero. Prove that this formula descends
through the relations. A Kronecker delta on arbitrary representatives
g,g' does not describe this product.

*Source:* [D], Theorem 3.3.2, pp. 15–16; Remark 3.3.4, p. 16;
Corollary 3.3.5, p. 17; and the coordinates preceding Theorem 3.5.1,
p. 19. The local-module proof uses right modules despite the theorem's
left-module label; use the right-module convention here with its explicit
braiding comparison. The p. 19 representative delta is replaced by the
transported coset product above. Proposition 2.3.2, pp. 6–7, supplies the
source's algebra/local-module transport, subject to the separability
comparison in the Conventions and the ℂ restriction here.

*Needs:* §0.1; TensorGroupActionsAndEquivariantization §0.3;
TensorMoritaAndCentres §0.1; Mathlib finite cosets, function algebras
and induced group representations.

**Check.** H = G gives B again; H = {e}, B = k gives k^G, not k[G].
For G = H = C₂ and B = k, [e,1] = [s,1]. Their product is [e,1];
the rule assigning zero because e ≠ s fails to descend to the quotient.

## Layer 1: classification and local modules

### 1.1 Algebras trivial in degree e

For a connected separable commutative B in C_H with B_e = k, prove
each graded piece has dimension at most one and its support is a
normal subgroup F of H. Prove nonzero homogeneous generators are
invertible and multiplication pairs opposite degrees nondegenerately.

Choose generators e_f with e_e = 1 and write
e_f e_g = γ(f,g)e_fg and h·e_f = ε_h(f)e_hfh⁻¹.
Prove that γ is a normalized two-cocycle and that the following are
exactly the action, algebra and braided-commutativity conditions:

    ε_gh(f) = ε_g(hfh⁻¹) ε_h(f),

    γ(f,g) ε_h(fg) = ε_h(f) ε_h(g) γ(hfh⁻¹,hgh⁻¹),

    γ(f,g) = ε_f(g) γ(fgf⁻¹,f).

Give unit normalizations and prove the converse construction, including
separability by an explicit bimodule splitting. Construct and classify
algebra morphisms. For isomorphisms with the same H the supports must
be equal; for the diagonal map e_f ↦ c(f)e'_f derive both conditions

    γ(f,g)c(fg) = c(f)c(g)γ'(f,g),

    ε_h(f)c(hfh⁻¹) = c(f)ε'_h(f).

Prove identity/composition and equivalence with the native algebra
isomorphism. Retain the support equality in the theorem. When F = H,
prove ε_h(f) = γ(h,f)/γ(hfh⁻¹,h), so the action is determined by γ.

*Source:* [D], Proposition 3.2.2, p. 15, and Lemma 3.4.1, p. 17,
for the graded nondegenerate pairings and support; Proposition 3.4.2,
p. 18, equations (8)–(10); and Lemma 3.4.3, p. 18. The latter's proof
requires F = F′ and the printed second gauge equation ends with ε′_h(g);
the equivariance calculation requires ε′_h(f), as stated above. The
converse includes an actual splitting, not only the source's Frobenius form.

*Needs:* §§0.1–0.2; Mathlib multiplicative cocycles and coboundaries with trivial coefficient action; Mathlib finite groups,
graded algebra components and finite-dimensional linear algebra.

**Check.** For H = C₃ × C₃, take γ(x,y) = ω^(x₁y₂) for a primitive
cube root ω. Then ε_y(x) = ω^(y₁x₂−x₁y₂). At x = (1,0), y = (0,1),
the trace is ω². Reversing the cocycle ratio gives ω and fails this
action calculation.

### 1.2 Exhaustion and the trivializing criterion

For any connected separable commutative A in C_G prove A_e is a
finite-dimensional commutative separable algebra with transitive
G-action on its primitive idempotents. Identify it with k^(G/H),
choose one primitive idempotent p with stabilizer H, and prove pA
has degree-e component k. Reconstruct A ≅ Ind_H^G(pA) as an algebra
in C_G. Apply §1.1 to obtain the complete parameters (H,F,γ,ε).

Prove the equivalence relation on parameters: conjugate H,F in G,
transport γ,ε along conjugation, and then apply the generator gauge
isomorphism of §1.1. For t ∈ G write H′ = tHt⁻¹ and F′ = tFt⁻¹.
Construct the transport on actual subgroup elements by

    γᵗ(tft⁻¹,tgt⁻¹) = γ(f,g),
    εᵗ_tht⁻¹(tft⁻¹) = ε_h(f).

Prove well-definedness, normalization, all three compatibility equations of
§1.1, identity/composition/inverse transport, and compatibility with generator
gauge maps. This pair-level algebra transport is a target here; a map on H²
alone does not supply it. Use CohomologyOfGroups §1.1 with the trivial
ℤ-representation on Additive(kˣ), formed by `Rep.ofMulDistribMulAction`,
and compare the transported γ class through Mathlib
`groupCohomology.IsMulCocycle₂` and `groupCohomology.IsMulCoboundary₂`. Prove both directions, including recovery of
conjugacy from an isomorphism on A_e. This classifies algebra objects,
not only their graded dimensions or characters.

For k = ℂ prove that B(F,γ,ε) in C_H has trivial category of local modules
exactly when F = H. In the forward direction for F = H, show that
the action map M_e ⊗ B → M is an isomorphism for every local module,
with the tensor and unit comparisons. For F ≠ H use a nontrivial
H/F representation to construct a local module outside the trivial
category. Transport this criterion through induction: A(H,F,γ,ε)
is trivializing exactly when F = H. Thus the trivializing algebra
classes over ℂ are the conjugacy/gauge classes of pairs (H,[γ]), H ≤ G,
[γ] ∈ H²(H,ℂˣ). Their underlying dimension is |G| and their twist
is trivial. Prove both assertions from the coordinates.

*Source:* [D], Lemma 3.3.1 and Theorem 3.3.2, pp. 15–16;
Corollary 3.3.5, p. 17; Theorem 3.4.4 and its proof, pp. 18–19;
Theorems 3.5.1 and 3.5.3, and Remark 3.5.2, p. 20. The source's
indecomposable algebras are compared with native connected algebras through
the transitive primitive-idempotent action. Its classification is refined
here into explicit conjugation/gauge maps on the full parameter pair;
the local-module statements retain the ℂ supplier hypotheses.

*Needs:* §§0.2, 1.1; TensorGroupActionsAndEquivariantization §0.3;
CohomologyOfGroups §1.1; Mathlib multiplicative cocycles and coboundaries
with trivial coefficient action; Mathlib finite commutative semisimple
algebras, primitive idempotents and quotient-group representations.

**Check.** For H = {e}, F = H the algebra is k^G and is trivializing.
For H = G, F = {e} the algebra is 𝟙; its local category is C_G and
is not trivial when G is nontrivial. For G = {e}, both constructions
reduce to k.

## Layer 2: characters and modular applications

### 2.1 The induced-character formula

For any B in C_H derive the trace of y on the x-graded component of
Ind_H^G(B) from its permutation of coset fibres. Only fibres fixed by
y contribute. Prove

    χ_Ind(B)(x,y) =
      (1/|H|) Σ (t ∈ G; txt⁻¹, tyt⁻¹ ∈ H) χ_B(txt⁻¹,tyt⁻¹).

For B(F,γ,ε), extend χ_B by zero off F in the first argument and
give the equivalent sum with txt⁻¹ ∈ F and tyt⁻¹ ∈ H, whose summand
is ε_tyt⁻¹(txt⁻¹). For the trivializing case F = H substitute
the ratio

    γ(tyt⁻¹,txt⁻¹)/γ(txt⁻¹,tyt⁻¹).

Prove independence from conjugation and generator gauge, and compute
the full simple decomposition using §0.1's inner-product formula.
Prove that distinct algebra classes can have identical characters:
for H = G, a nonzero cohomology class restricting trivially to every
abelian subgroup gives the same commuting-pair character as the
trivial class, while §1.2 distinguishes their algebras. State the
conditional theorem with an actual such class as its input; do not
assert existence for every G.

*Source:* [D], Proposition 4.1.1, pp. 24–25; Corollary 4.1.2,
p. 25; and Lemma 4.1.3, p. 26. Use the consistent t-conjugation
direction in the displayed induction sum. Corollary 4.1.2's proof prints
ε_x(y) and the inverse cocycle ratio; the action on e_x requires ε_y(x)
and γ(y,x)/γ(x,y). Lemma 4.1.3 gives a sufficient central-extension
construction of a nonzero class trivial on commuting pairs. The conditional
target here takes the actual class as input and does not assert existence
for every group.

*Needs:* §§0.1, 1.1–1.2; Mathlib multiplicative cocycles and coboundaries with trivial coefficient action; Mathlib traces of
permuted finite direct sums and finite character sums.

**Check.** χ_A(e,e) = [G:H]|F|, and equals |G| in the trivializing
case. For H = G = C₃ × C₃ the cocycle test of §1.1 makes the
induction formula a single-fibre trace, detecting the ratio direction.

### 2.2 Product groups and the S₃ example

For k = ℂ prove the braided equivalence C_G ⊠ C_Q ≃ C_(G×Q) using the
native Deligne product and centre comparison, and give its effect on
simple labels and commuting-pair characters. Apply the classification
to G × Q. It gives all trivializing commutative algebra objects in
this product from subgroups U ≤ G × Q and classes in H²(U,ℂˣ),
modulo the explicit conjugation relation. Produce their coefficient
arrays by pairing with product simple characters. These arrays retain
the chosen factor labels; compare to dual-index matrix conventions
only after specifying the mirror/reversed-braiding equivalence.

For G = S₃ prove that there are eight connected separable commutative
algebra classes. Derive them from the subgroup/normal-subgroup pairs
and their gauge classes, rather than assuming an enumeration table.
Four are trivializing, indexed by H = S₃,C₃,C₂,{e}. Fix simple labels
χ₀,χ₁,χ₂ from the trivial, sign and two-dimensional representations
at e; χ₃,χ₄,χ₅ from the three distinct C₃ characters at a 3-cycle;
and χ₆,χ₇ from the two C₂ characters at a transposition. Prove the
four trivializing-algebra characters are respectively

    χ₀+χ₃+χ₆; χ₀+χ₁+2χ₃; χ₀+χ₂+χ₆; χ₀+χ₁+2χ₂.

Compute the local-module simple families for the remaining four classes
through the equivalences and locality equations of Layer 1, with their
actual forgetful multiplicities. Verify the eight simple labels,
their dimensions, and the S/T matrices against the native double
calculation. Construct the product-group coefficient arrays for
chosen U,γ from §2.1; do not identify a character-table entry with a
unique algebra class or use an unproved list of numerical matrices as
an exhaustion theorem.

*Source:* [D], Proposition 3.1.3, p. 13, and Remark 3.5.4,
p. 20, for products; §4.2, p. 27, for the eight algebra classes,
four displayed characters and remaining local-module families. Correct
the repeated π₀ in the source's C₃ simple-label list to π₂. For the
class A₃ ⊃ {e}, each χ_i, i = 2,3,4,5, is the character of two
distinct simple local modules; character equality does not identify them.
The source's S/T conventions require the ribbon and mirror comparisons
specified above.

*Needs:* §§0.1–0.2, 1.1–1.2, 2.1; PivotalSpherical §6.4;
QuasiHopfAlgebrasAndTwists §§4.2–4.3; Mathlib finite-group subgroup
and character theory; Mathlib multiplicative cocycles and coboundaries with trivial coefficient action.

**Check.** The S₃ dimensions are (1,1,2,2,2,2,3,3), so each of the
four displayed characters has dimension 6. The three C₃ labels must
be distinct; repeating its trivial character omits a simple object.
For G = Q = {e}, the product algebra and coefficient array are k
and the one-entry array [1].

## Scope and ownership

This roadmap owns connected separable commutative algebras in the
untwisted finite-group centre, induced algebra coordinates, complete
parameter/gauge classification, the trivializing criterion and their
commuting-pair characters. It includes the displayed S₃ application
and the product-group algebra classification.

ConcreteFusionCategories owns pointed categories and their internal
module-category classification. QuasiHopfAlgebrasAndTwists owns double
algebra formulas, simple representations and modular matrices.
TensorGroupActionsAndEquivariantization owns abstract local modules.
The induced-algebra and trace comparisons specific to this
classification are built here.

FullCentresAndModularInvariants owns the general full-centre terminal
property and its Morita reflection theorem. This roadmap needs neither
of them: it constructs and classifies central commutative algebras
directly. Their categorical realization as full centres is a downstream
comparison. Enumeration of numerical modular-invariant matrices is outside
this roadmap; no roadmap on main states that enumeration target.
ModularDataClassificationCertificates classifies modular data (S,T), not
matrices commuting with S and T. Twisted associators,
group-theoretical ribbon-equivalence classification and analytic
conformal field theory are outside this specification.

## Exact supplier contracts

### From ConcreteFusionCategories

§0.1 supplies native G-graded finite-dimensional carriers, trivial
associator tensor products and their comparison maps. The central
commutative algebra classification is not the classification of
pointed module categories in its Layer 1.

### From QuasiHopfAlgebrasAndTwists

§§4.2–4.3 supply the untwisted specialization of the finite-group
double, its centre equivalence, centralizer simple labels, trace and
S/T formulas, and orthogonality and completeness of simple characters.
Consume these at ω = 1; derive here the algebra-coordinate comparisons,
arbitrary-object character rules, Hom pairing and induced-character formula.

### From TensorGroupActionsAndEquivariantization and TensorMoritaAndCentres

TensorGroupActionsAndEquivariantization §0.3 constructs commutative
algebras, right modules, locality, relative tensor products and descended
braiding in ℂ-linear semisimple abelian braided categories with simple unit.
Use precisely its ℂ-linear hypotheses for every local-module statement here.
Separability and connectedness are additional algebra hypotheses; its local
module construction does not by itself provide their classification.
TensorMoritaAndCentres §0.1 supplies balanced products. The
k^(G/H) local equivalence and induced algebra comparison are
specific targets of §0.2 here.

### From CohomologyOfGroups

Use Mathlib `groupCohomology.IsMulCocycle₂` and
`groupCohomology.IsMulCoboundary₂` in
`Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`,
with the trivial multiplicative action on kˣ. Normalization is an additional
condition: γ(1,f) = γ(f,1) = 1. For the diagonal isomorphism e_f ↦ c(f)e′_f,
the gauge equation says γ/γ′ is the coboundary
c(f)c(g)/c(fg); the ε gauge equation must also hold.

CohomologyOfGroups §1.1 supplies conjugation of cohomology for `Rep k G`.
Apply it with coefficient ring ℤ and coefficient representation
`Rep.ofMulDistribMulAction G kˣ`, whose additive carrier is Additive(kˣ)
and whose action is trivial. It need not be finite dimensional. Explicitly
compare the additive and multiplicative low-degree cocycles and coboundaries.
Section §1.2 here constructs transport of the full pair (γ,ε) and its
algebra/gauge comparisons; the supplier does not state those pair-level facts.
CohomologyOfGroups §6.1's normalized linear cochains and extension filtration
are not the supplier of multiplicative unit-valued cocycles or gauge maps.

### From PivotalSpherical, Mathlib and Tau Ceti

PivotalSpherical §§2.1, 3.1–3.4, 6.4 supply traces, dual bases, split
simple families and the Deligne product. Reuse Mathlib finite groups,
cosets, induced representations, module traces and finite sums; native
monoidal algebra objects and maps; and the existing centre category.
The small scalar and character examples are assertions to prove,
not surrogate implementations of these structures.

## References

- [D] Alexei Davydov,
  [Modular invariants for group-theoretical modular data. I](https://arxiv.org/abs/0908.1044v1),
  arXiv:0908.1044v1, 7 August 2009. All locators here use the printed
  page numbers of this version: §§3.1–3.2, pp. 11–15 (coordinates and
  characters); §§3.3–3.4, pp. 15–19 (transfer, degree-e case and local
  modules); §3.5, pp. 19–20 (quadruple classification and trivializing
  criterion); §4.1, pp. 24–26 (induced characters and non-faithfulness);
  §4.2, p. 27 (the S₃ algebra/local-module table). The source paragraphs
  in each layer specify the exact statements and convention corrections.
  These locators and corrections concern v1; later versions are not
  implicitly identified with it.
