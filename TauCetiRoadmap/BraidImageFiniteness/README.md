# Roadmap: finite braid-group images from tensor categories

**Summary.** A braided category sends a braid on n identical strands to an
automorphism of an n-fold tensor power. Property F asks that the resulting
group be finite for every object and every strand count. This roadmap builds
these actual image groups and their transport, proves property F for all
finite-dimensional modules of a finite-group twisted double, and deduces it
for braided group-theoretical fusion categories. For a finite p-group, it
also proves that the pure braid images of twisted-double modules are finite
p-groups. The full braid image need not be a p-group.

The proof develops finite-root monomial groups and keeps the rank of a free
module when passing from the regular module to arbitrary modules. It works
over an algebraically closed field of any characteristic for the double;
the fusion-category consequence uses characteristic zero.

QuasiHopfAlgebrasAndTwists supplies the twisted double, its associator and
braided representation category. ConcreteFusionCategories supplies pointed
Morita witnesses, and TensorMoritaAndCentres transports their centres.
Native braid groups and Mathlib's braided-category and linear-algebra APIs
supply the groups, automorphisms and finite vector-space bases. Layer 0
constructs image and finite-monomial APIs; Layer 1 proves finite-root gauge
reduction and the twisted-double theorem; Layer 2 proves the categorical
corollary and the pure p-group refinement.

## Conventions

- Use the native `TauCeti.BraidGroup n` and its strand-permutation map to
  `Equiv.Perm (Fin n)`. Use native `TauCeti.BraidGroup.pureSubgroup n`, the kernel of
  `TauCeti.BraidGroup.permHom n`, with its
  subgroup inclusion; do not give Pₙ a second presentation. The n=0 and n=1 groups
  have no Artin generators.
- Choose one explicit parenthesisation Tₙ(X) of X⊗⋯⊗X. Insert associators
  around each adjacent braiding. Use automorphism multiplication as functional composition and require
  ρₓ,ₙ(bc)=ρₓ,ₙ(b)ρₓ,ₙ(c). A bottom-to-top diagram evaluation instead
  sends concatenation to first the left diagram, then the right diagram;
  the diagram evaluation meant here is that of DiagrammaticCoherence §3.1,
  used only by this comparison and not by the construction of ρ.
  Compare it with ρ by reversing the Artin word while preserving the
  crossing signs; this reversal is the anti-automorphism fixing each
  generator. It is not group inversion, which also changes crossing signs. Alternative parenthesisations give
  conjugate representations by specified structural isomorphisms.
- `Aut_C(Y)` denotes the group of isomorphisms Y≅Y. For modules, compare
  this with the group of invertible module endomorphisms and its faithful
  map to underlying linear automorphisms. An image is a subgroup range;
  finiteness means `Finite` of its underlying type.
- Property F of X means ∀ n, the actual image of ρₓ,ₙ is finite. Property F
  of C quantifies over every object, including direct sums and repeated
  summands. Finiteness of projective images, finite-dimensional spans, or
  finite orders of generators is a different assertion.
- Fix algebraically closed k and finite G. For a normalized multiplicative
  3-cocycle ω, use D^ω(G) of QuasiHopfAlgebrasAndTwists §4.2, whose category
  associator has parameter ω. Its coordinate cocycle parameter is α=ω⁻¹.
  Do not switch this convention silently when comparing the ERW model.
- Write μ_s(k)={z∈k× | zˢ=1}, s≥1. It is finite even in positive
  characteristic. No primitive s-th root, positivity or unitarity is
  assumed in the algebraic double theorem.

## Layer 0: actual image groups and finite monomial theory

### 0.1 Tensor-power braid representations and transport

Construct ρₓ,ₙ:Bₙ→Aut_C(Tₙ(X)) from the adjacent braiding, with all
structural transports. Prove the Artin relations from the hexagons and
naturality, the n=0,1 cases, and conjugacy under changes of tensor
parenthesisation. Reuse the native presentation universal property; a
geometric braid quotient is not needed to define this homomorphism.

For an ordered list X₁,…,Xₙ, construct the colored braid action between
the tensor objects associated to permuted lists. Restriction to Pₙ gives
an automorphism representation of X₁⊗⋯⊗Xₙ. Prove its inclusion and
reparenthesisation comparisons. Do not apply a non-pure braid as an
endomorphism of a list with unequal colors.

Define the object and category property-F predicates with the displayed
quantifiers. Develop subgroup-range maps, identity/composition and
isomorphism invariance. A braided strong monoidal functor gives a map
from the source braid image onto the target braid image of the image
object, using its iterated tensor comparison. If the functor is faithful,
that map is injective; consequently a braided equivalence preserves and
reflects property F. Restriction to a full braided subcategory preserves it.

In a k-linear abelian category with exact tensor products, a subobject or
quotient Y of X induces a surjective homomorphism from the braid image on
Tₙ(X) to the image on Tₙ(Y). Prove well-definedness using monicity or
epicity of the tensor-power map, and give the analogous colored pure
comparison. For a finite family S, finite pure images on every ordered
n-tuple from S imply finite full images on n-th powers of finite direct
sums of S. Expand the tensor power into its finite ordered-tuple blocks;
Pₙ preserves the blocks and Bₙ/Pₙ is finite. This is not a claim that
checking only identical simple factors suffices. Sources: [ERW] §2,
Lemma 2.1; [NR] Definition 2.1 and Lemma 2.4.

*Needs:* Mathlib `BraidedCategory`, monoidal functors, exact tensor
products, biproducts, subgroup ranges and categorical isomorphisms;
Tau Ceti's Artin braid presentation and strand-permutation homomorphism.

**Checks.** In finite-dimensional vector spaces, the flip action factors
through Sₙ. On (k²)⊗³ it is faithful on S₃; its pure image is trivial.
This separates full from pure images and prevents testing only the unit
object. In a one-dimensional braided example, σ₁ acts by q and its square
by q², so a pure braid cannot be replaced by its strand permutation.

### 0.2 Finite-root monomial groups and subquotient bounds

For finite I and s≥1, construct the subgroup Mon_s(I,k) of linear
automorphisms of k^I that sends each standard basis vector e_i to
z_i e_(π(i)), with π a permutation and z_i∈μ_s(k). Prove existence and
uniqueness of (π,z), the multiplication/inverse formulas, and the exact
sequence μ_s(k)^I→Mon_s(I,k)→Perm(I). Compare it with the matrix
description having one nonzero entry per row and column, and with the
semidirect product of phases by permutations. Use native bases, matrices,
linear equivalences and semidirect products, not a second matrix carrier.

Prove μ_s(k) finite from the nonzero polynomial Xˢ−1, hence Mon_s(I,k)
finite and |Mon_s(I,k)|≤s^|I|·|I|!. When s is prime to the characteristic
and k is algebraically closed, prove equality. Handle I empty separately
through the unique automorphism of the zero vector space.

For a representation Γ→GL(V) whose generators are monomial in one
specified finite basis with phases in μ_s(k), construct its factorization
through Mon_s(I,k) and deduce finite image. Include conjugacy under basis
change and restriction/quotient image comparisons. An image which is a
quotient of a subgroup of Mon_s(I,k) has the same cardinal bound. Finite
orders of generators without a common finite monomial group do not give
this conclusion. Source: [ERW] §4, definition of G(r,1,m).

*Needs:* Mathlib finite bases, polynomial root finiteness, linear
equivalences, matrices, permutations, `SemidirectProduct` and finite
subgroup/quotient APIs.

**Checks.** Mon_1(I,k) is the permutation group, not the trivial group
unless |I|≤1. For |I|=3 it has order 6. In characteristic p, μ_p(k) is
trivial, so the inequality may be strict when s is not prime to p.

## Layer 1: finite-group twisted doubles

### 1.1 Finite-root cocycle representatives and braided gauge comparison

For m=|G|, prove every normalized k×-valued 3-cocycle is cohomologous to
a normalized μ_m(k)-valued one. Use the existing positive-degree
cohomology annihilation theorem for the trivial coefficient group:
ωᵐ=δd for a normalized 2-cochain d. Choose a normalized 2-cochain γ
with γᵐ=d⁻¹, using algebraic closedness, and prove
ω′=ω·δγ is normalized and (ω′)ᵐ=1. Connect the additive native
cohomology model to these same multiplicative normalized cochains.
Normalization of d and γ is part of the result, not an omitted choice.

In characteristic ℓ>0, put r equal to the prime-to-ℓ part of m; in
characteristic zero put r=m. Prove μ_m(k)=μ_r(k), and obtain the
μ_r-valued representative, including r=1. Construct the braided
equivalence between the corresponding twisted-double module categories
by the supplier's pointed cochain change and its explicit centre
dictionary. Prove that its tensor comparisons intertwine the tensor-power
braid actions of §0.1. A bare algebra isomorphism or a quasi-tensor
forgetful comparison does not establish this transport. Source: [ERW]
Lemma 4.3 in degree 3; the finite-root argument uses cohomology
annihilation and divisibility of k× rather than a choice of primitive root.
This is the construction of QuasiHopfAlgebrasAndTwists §4.4 for `k×` with
`k` algebraically closed of any characteristic; it adds μ_m(k)=μ_r(k) and
the comparison of tensor-power braid actions, and at `k = ℂ` with
U(1)-valued ω it is that section's cochain change.

*Needs:* §0.1; CohomologyOfGroups §6.1;
QuasiHopfAlgebrasAndTwists §§2.1, 3.2, 4.1–4.2;
Tau Ceti positive-degree finite-group cohomology annihilation;
Mathlib algebraic closedness, roots of unity and prime-to-characteristic
factorization of the group order.

**Checks.** For G=1 the normalized cocycle and gauge are trivial. The
construction is a 2-cochain change ω·δγ, not pointwise multiplication
by γ. In characteristic p with G a p-group, r=1 and the resulting
representative is the trivial cocycle.

### 1.2 Finite images for every finite-dimensional double module

For every finite-dimensional D^ω(G)-module V and every n, prove the
image Bₙ→Aut(Tₙ(V)) is finite. Use §1.1 to reduce to a μ_r-valued
cocycle. Compare the supplier's associator/braiding with the ERW
coordinate model, retaining α=ω⁻¹, the orientation of the crossing,
and the native multiplication convention.

On the regular module H, use its basis indexed by G×G. For every
adjacent generator and its inverse, explicitly compute the permutation
and phase on the tensor basis, including the reassociations around
noninitial crossings. All phases lie in μ_r(k). Thus its n-th tensor
power has an actual monomial representation of dimension m₀=|G|^(2n).
Prove compatibility with both module and underlying linear actions.

For the free module H^a with a≥1, the basis has an additional copy index.
Braids move these indices with their tensor factors. The resulting
monomial dimension is M=(a·|G|²)^n, not m₀ independent of a. Every
nonzero finite-dimensional module is the quotient of such a finite-rank
free module; exactness of the underlying tensor product makes the
tensor-power quotient epic. By §0.1 its image is a quotient of a subgroup
of Mon_r(Fin M,k), with cardinal at most r^M·M!. Treat V=0 and n=0
explicitly. Include the analogous finite pure images on mixed lists of
finite-dimensional double modules.

The headline is [ERW] Theorem 4.2's finite-image conclusion. Its printed
dimension-independent monomial bound for arbitrary V is replaced by the
rank-dependent statement just given. The supplier's normalized double
formulas fix the model; a typographical coordinate formula is not an
alternative definition of the algebra.

*Needs:* §§0.1–0.2, 1.1; QuasiHopfAlgebrasAndTwists §§0.2, 3.1–3.2,
4.2; Mathlib finite free-module presentations and tensor exactness over k.

**Checks.** G=1 gives ordinary finite-dimensional vector spaces. For
V=k² and n=3 the image is S₃, whereas Mon_r(Fin m₀,k) with m₀=1
would be cyclic. For a=2 the valid tensor basis has 8 elements. The
regular-module bound is recovered when a=1. No semisimplicity is asserted
when the characteristic divides |G|.

## Layer 2: categorical transport and pure p-group images

### 2.1 Property F for braided group-theoretical fusion categories

Over algebraically closed characteristic-zero k, let C be a braided
fusion category with a specified Morita equivalence to Vec_G^ω.
Construct the fully faithful braided embedding C→Z(C) from its given
braiding, transport the centre along that Morita witness, and compose
with Z(Vec_G^ω)≃Rep_fd(D^ω(G)). State the tensor comparison at every
power and the induced isomorphism onto each object's braid image.
Apply §1.2 to obtain property F of C, for every object, not only simple
objects. Property F of C is defined from C and its braiding alone, so it
does not depend on the chosen Morita witness.

Apply the result to the bimodule categories C(G,ω,H,ψ) of the supplier
when equipped with a specified braiding. The construction of the category
and its Morita witness does not supply such a braiding automatically.
Sources: [ERW] Corollary 4.4; [NR] Proposition 2.6.

*Needs:* §§0.1, 1.2; ConcreteFusionCategories §4.1;
TensorMoritaAndCentres §§3.1–3.2; BraidedFusionAndModularData §0.2;
QuasiHopfAlgebrasAndTwists §4.2.

**Checks.** Symmetric Rep(G) has property F through the permutation
action for every representation; repeated summands remain included.
A pointed category with no supplied braiding is not an input to this
theorem. Morita equivalence alone is not asserted to preserve an arbitrary
chosen braiding or its objectwise braid representations.

### 2.2 The finite p-group theorem for pure braids

Let p be prime, G a finite p-group and V a finite-dimensional
D^ω(G)-module over algebraically closed k of any characteristic.
Prove the image of Pₙ on Tₙ(V) is a finite p-group. In characteristic
p, the μ_r phase group from §1.1 is trivial; otherwise it is p-primary.
For regular modules, construct the exact sequence from the pure monomial
image to its permutation image, with kernel in the finite p-group of
diagonal phases. It remains to prove the permutation image is a p-group,
which depends only on the untwisted coordinate permutation.

Build the reusable finite p-group filtration lemma: automorphisms of a
finite p-group preserving a terminating filtration with elementary
abelian p-group factors and acting identically on its associated graded
form a p-group. Prove this by successive kernels, not by asserting that
a nilpotent finite group must be a p-group.

For the regular-module permutation action on G^(2n), construct the free
group substitution determined by the correctly computed basis action.
Pass to the quotient of the free group by the intersection of the kernels
of all homomorphisms to G. This is a characteristic finite p-group,
embedded in a finite product of copies of G. Construct its weighted
commutator/p-power filtration. Write the basis vector `ḡ δ_x` of the
regular module as `(g, x)`: the group coordinates `gᵢ` have weight 1 and
the grading coordinates `xᵢ` weight 2. Prove
termination, elementary abelian factors, invariance under braid
substitution, and identity of pure substitutions on the associated
graded. Apply the filtration lemma and pass to the finite permutation
image on G^(2n). Include the full substitution inverse and Artin relations;
formal words without these laws do not define the required action.

For a finite-rank free module, pure braids fix the ordered copy indices,
so its pure image embeds into a product of the regular-module pure
images, with the same phase comparison. Descend to arbitrary modules by
the quotient-image map. Prove the mixed-list pure version by free
presentations for each factor. Source: [ERW] Theorem 4.5 and the
filtration argument of Lemma 4.6, with a finite p-group filtration to
retain p-primary order throughout.

*Needs:* §§0.1–0.2, 1.1–1.2; Mathlib finite p-groups, free groups,
characteristic subgroups, commutators, p-power subgroups and finite
group extension APIs; QuasiHopfAlgebrasAndTwists §4.2.

**Checks.** For G=1, all pure images are trivial. On (k²)⊗³, the full
image is S₃ and is not a p-group for any p. For an abelian p-group, pure
substitutions can shear the group coordinates by the grading coordinates;
they need not act identically on every coordinate. The weight-2 grading
part is necessary for the associated-graded argument.

## Scope and ownership

This roadmap owns actual tensor-power braid images, property-F transport,
finite-root monomial bounds, and the finite-group-double, braided
group-theoretical and pure p-group theorems. It consumes native Artin
groups; DiagrammaticCoherence §3.1 owns their geometric braid-category
comparison. QuasiHopfAlgebrasAndTwists owns the twisted double and its
centre/gauge dictionary. No second double or fusion-category carrier is
introduced here.

BraidedFusionAndModularData owns categorical modular S/T data, and
ModularCategoryCongruenceAndGalois owns modular-group congruence and Galois
theorems. Those finite-image conclusions concern different representations.
The general arithmetic criterion relating property F to weak integrality
is not promoted to a theorem.
Quantum-group braid images, mapping-class-group images, localization,
density and computational universality are outside this specification.
The weakly group-theoretical extension of [GN] and the necessary arithmetic
conditions of [LR] and [ABCP-T] are distinct results, not consequences
claimed from the group-theoretical theorem. The general equivalence of
property F and weak integrality is not assumed.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use native Artin braid groups, their presentation and strand permutations.
Use existing categorical isomorphisms, strong braided functors, finite
biproducts, modules, bases, linear equivalences, subgroup ranges and
finite-group APIs. Positive-degree cohomology annihilation is
`groupCohomology.natCard_nsmul_eq_zero`; compare its coefficient and
universe conventions explicitly after transport of G to a finite type.

### From QuasiHopfAlgebrasAndTwists

Sections 0.2, 3.1–3.2 give exact braided module tensor products and
braided gauge transformations. Sections 4.1–4.2 give the normalized
pointed category, cochain change, finite-group double, coordinate
transgression, and direct braided centre equivalence. Match α=ω⁻¹ and
the supplier's half-braiding orientation before applying ERW's calculations.
The normalized-coordinate and counit identities remain those of this
supplier. Section 4.4's first paragraph makes §1.1's finite-root cochain
change for U(1)-valued cocycles over ℂ; §1.1 makes it over any
algebraically closed field. Section 4.4's modular-rank enumeration is not
used.

### From CohomologyOfGroups

Section 6.1 compares normalized and unrestricted cochains with the native
cohomology model. This roadmap uses the existing annihilation theorem,
then constructs the normalized multiplicative degree-3 representative
and its braided comparison. It does not rebuild transfer or an
independent group-cohomology complex.

### From ConcreteFusionCategories and TensorMoritaAndCentres

ConcreteFusionCategories §4.1 supplies pointed Morita witnesses for
group-theoretical fusion categories. TensorMoritaAndCentres §§3.1–3.2
give the braided centre and its transport along the witness. Together
with BraidedFusionAndModularData §0.2, these identify the actual
braided embedding and tensor comparisons used in §2.1.

## References

- [ERW] P. Etingof, E. C. Rowell and S. Witherspoon,
  [*Braid group representations from twisted quantum doubles of finite
  groups*](https://arxiv.org/abs/math/0703274v1), 9 March 2007,
  §§2–4, Lemmas 2.1, 4.3, 4.6, Theorems 4.2, 4.5 and Corollary 4.4;
  published in Pacific Journal of Mathematics 234 (2008), 33–41.
- [NR] D. Naidu and E. C. Rowell,
  [*A finiteness property for braided fusion categories*](https://arxiv.org/abs/0903.4157v4),
  15 December 2009, Definition 2.1, Conjecture 2.3, Lemma 2.4 and
  Proposition 2.6. The conjecture is a conjecture, not a premise of the
  finite-group-double proof.
- [W] S. Willerton, [*The twisted Drinfeld double of a finite group via
  gerbes and finite groupoids*](https://arxiv.org/abs/math/0503266),
  Introduction and §§1.3–1.4, 3.1: the normalized transgression and
  its groupoid multiplication, with explicit conjugation conventions.
- [GN] J. Green and D. Nikshych, [*On the braid group representations
  coming from weakly group-theoretical fusion categories*](https://arxiv.org/abs/1911.02633v1),
  6 November 2019, Theorem 7.2: a stronger result outside this scope.
- [LR] E. Li and Y. Ruan, [*Property F and weak integrality of braided
  fusion categories*](https://arxiv.org/abs/2611.06505v1), 4 November 2026,
  Theorem 1.1: the necessary direction under a chosen pivotal structure
  whose left dimensions are positive on C′∩C_ad, over ℂ.
- [ABCP-T] J. Asher, J. Berean-Dutcher, C. Córdova, J. Parra-Martinez
  and R. Tuddenham, [*Property F implies weak integrality for non-degenerate
  pivotal braided fusion categories*](https://arxiv.org/abs/2611.12836v1),
  9 November 2026, Theorem 1.1: the necessary direction for nondegenerate
  pivotal braided fusion categories over ℂ, without assuming sphericality.
