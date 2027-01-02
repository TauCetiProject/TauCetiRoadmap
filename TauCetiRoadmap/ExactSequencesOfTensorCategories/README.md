# Roadmap: exact sequences of tensor categories

**Summary.** Develop exact sequences of tensor categories from normal tensor
functors and their tensor kernels, classify finite-kernel sequences through
Hopf monads and commutative central algebras, and construct the Hopf-algebra
and central modularization examples. Develop exactness relative to a module
category, Morita duality, small-prime index results and the odd square-free
braided fusion classification, retaining their explicit hypotheses.

The finite-category and internal-End theory comes from FiniteTensorAndExactModuleCategories; TensorMoritaAndCentres supplies the central algebra and Morita comparisons. TensorGroupActionsAndEquivariantization supplies the discrete actions and braided quotients, and NonsymmetricTannakaReconstruction supplies the comodule and fibre-functor reconstruction. Layers 0–1 build normality, kernels and dimension tests; Layers 2–3 construct classification and free-module comparisons; Layers 4–5 develop relative exactness and the braided application.

## Conventions and supplier boundary

Work over a field `k`. In the Bruguières–Natale statements, a tensor category
is a rigid abelian `k`-linear monoidal category with finite-dimensional Hom
spaces, finite-length objects and simple tensor unit with endomorphism field
`k`; a tensor functor is exact, `k`-linear and strong monoidal, hence faithful.
It need not be finite unless the statement says so. Finite tensor categories
and fusion categories have the additional finiteness and semisimplicity
hypotheses of FiniteTensorAndExactModuleCategories. Fusion statements using
split simple objects or their Frobenius–Perron dimensions assume `k`
algebraically closed; §§2.3 and 5.1 additionally assume characteristic zero.
Section 4.1 has its own finite-category/action data, and does not treat
`End(M)` as a tensor category with simple unit.

- `TauCeti.IsSumOfUnits` supplies finite sums of tensor units. The native
  `tensorKernelObjects`, `TensorKernel` and its fully faithful inclusion use
  this object locus; tensor closure remains a theorem to prove.
- `TauCeti.SubquotientPresentation` and
  FiniteTensorAndExactModuleCategories §0.5 supply subquotient dominance.
  Section 0.1 compares it with the monomorphism formulation.
- FiniteTensorAndExactModuleCategories §§0.3–0.5 supply finite-category
  adjoints, Deligne products and Frobenius–Perron theory; its §§2.1–2.2 supply
  exact module categories and Morita duals.
- TensorGroupActionsAndEquivariantization §1.1 supplies discrete finite-group
  actions, their equivariantization, induction and the central kernel
  embedding. Its §§2.1–2.2 and 3.2 supply regular central algebras,
  de-equivariantization and braided quotients. Finite group-scheme actions
  are a separate target in §2.2.
- NonsymmetricTannakaReconstruction Layer 0 supplies `FGComoduleCat k H`,
  its monoidal structure and duals. It owns fibre-functor reconstruction;
  this roadmap owns the exactness notions and Hopf-monad interfaces below.
- TensorMoritaAndCentres §3.1 supplies central-algebra reconstruction;
  its §§2.3–2.4 supply the tensor-functor duality exchange only under their
  own exact-pair hypotheses, which in §4.1 hold for semisimple module
  categories. The duals of the general relative sequence of §4.1 are
  targets of this roadmap, taken from [EG] §2.10 and Remark 2.13(2).

## Layer 0: normality, kernels and exact sequences

### 0.1 Normal tensor functors and the tensor kernel

For a tensor functor `F:C→D`, a trivial object of `D` is a finite sum of
copies of its tensor unit. Define normality by requiring, for every `X:C`,
a subobject `X₀⊂X` whose image is the largest trivial subobject of `F(X)`.
Define the tensor kernel as the full subcategory of objects with trivial
image, and prove its tensor, dual and subquotient closure. Compare with
`tensorKernelObjects`. Source: [BN1] Definition 2.4.

`tensorImageSubobject` uses preservation of monomorphisms;
`IsLargestTrivialSubobject` uses the order on `Subobject (F.obj X)`;
`IsNormal F` quantifies over source subobjects. The transport, unfolding and
unit lemmas in Suggested.lean are sanity checks of these definitions.
Postcomposition by a monoidal equivalence preserves and reflects the kernel
locus. Every strong monoidal functor sends the source tensor unit to an object
isomorphic to the target tensor unit: this unit witness needs no preservation
of finite products.

Compare subquotient dominance from FiniteTensorAndExactModuleCategories §0.5
with the equivalent monomorphism condition: every `Y:D` embeds into `F(X)`
for some `X:C`. Use [BN1] Lemma 2.1 and Definition 2.2; the native
`IsDominant` records this condition. Normality retains the largest-subobject
witness and is not replaced by dominance or faithfulness.

**Checks.** Over an algebraically closed field of characteristic zero,
restriction `Rep(S₃)→Rep(C₃)` is normal; restriction to `C₂` is not. For
the three-dimensional permutation module, the largest `C₂`-trivial
subobject has dimension two, and no `S₃`-submodule maps to that subobject.
Prove these assertions with the actual restriction functors.

*Needs:* FiniteTensorAndExactModuleCategories §§0.1–0.3, 0.5.

### 0.2 Exact sequences

Package tensor functors `C′→C→C″` such that the second is dominant and
normal, the first is a full embedding, and its essential image equals the
second's tensor kernel. Package equivalence of sequences by a tensor
equivalence of middle categories compatible with both functors. Faithfulness
of tensor functors follows from the conventions; it is not an extra
replacement for normality. Source: [BN1] Definition 2.7.

Prove the two endpoint tests of [BN1] Proposition 2.8: the quotient is an
equivalence exactly when the kernel is trivial, and the kernel embedding is
an equivalence exactly when the quotient category is trivial. The native
naturally-isomorphic-functor kernel lemma is a transport sanity check.

*Needs:* §0.1.

## Layer 1: dimensions and elementary constructions

### 1.1 Frobenius–Perron dimensions and finite-group examples

For a dominant tensor functor define its Frobenius–Perron index as
`FPdim(C)/FPdim(D)` ([BN1] Definition 3.2). For fusion categories over
algebraically closed `k`, let `i:C′→C` be a full tensor embedding and
`F:C→C″` dominant, with `i(C′)⊆Ker(F)`. Prove
`FPdim(C)≥FPdim(C′)FPdim(C″)`, and equality if and only if `F` is normal
and the essential image of `i` is all of `Ker(F)`, hence the diagram is exact.
Retain exactness, fullness, faithfulness, dominance and kernel containment.
Source: [BN1] Proposition 3.10 (its hypothesis concerns the image of `C′`).
Suggested.lean states this as `frobeniusPerronGlobalDim_exactness_criterion`.

Prove [BN1] Corollary 4.16: an exact extension whose two end categories are
fusion over algebraically closed `k` has fusion middle category.
Suggested.lean states the semisimplicity half of this as
`isFiniteSemisimple_of_exactSequence_of_fusion_ends`; the finiteness of the
set of simple classes of the middle category is stated here and is not part
of that declaration's conclusion. For a
finite group `G` acting by tensor autoequivalences on `C`, prove the exact
sequence `Rep_k(G)→C^G→C`, using the existing action and forgetful functors.
It is an exact sequence of fusion categories when `k` is algebraically
closed, `C` is fusion and `char(k)` does not divide `|G|`. Source: [BN1]
Corollary 4.22. Define an equivariantization tensor functor as one equivalent
over its target to a finite-group equivariantization ([BN1] Definition 4.19).

**Checks.** In characteristic zero, the normal `C₃` restriction gives
`Rep(C₂)→Rep(S₃)→Rep(C₃)` with `6=2·3`. For restriction to `C₂`, the
absolute kernel is `Vec` and `6>1·2`; equality must not be inferred from
faithfulness or dominance alone.

*Needs:* §0.2; FiniteTensorAndExactModuleCategories §0.5;
TensorGroupActionsAndEquivariantization §1.1.

### 1.2 Normal subcategories and simple fusion categories

A full fusion subcategory `C′⊆C` is **normal** when there is a normal
dominant tensor functor `F:C→C″` of fusion categories whose kernel is `C′`,
that is, the replete closure of `C′` inside `C` equals `Ker(F)`
([BN1] Definition 5.16; [BN1] Proposition 5.17 realizes such an `F` as
`C′→C→mod_C(A,σ)` for an algebra `A` lying in `C′`, with the inclusion as
the first arrow). Define
simplicity by non-equivalence to `Vect_k` and the requirement that every
exact sequence with this middle category has a trivial end category
([BN1] Definition 5.18). Prove invariance of simplicity under tensor
equivalence; simplicity here is a property of the category, not of an
object.

**Check.** Let `G` be the dihedral group of order eight, `Z≅C₂` its centre
and `H≅C₂` a reflection subgroup. The functor `Vec_G→Vec_{G/Z}` is normal
and dominant with kernel `Vec_Z` ([BN1] Proposition 2.9 applied to
`kZ→kG→k(G/Z)`), and `Vec_H≃Vec_Z` as tensor categories. Prove that `Vec_H`
is nevertheless not normal in `Vec_G`: by [BN1] Proposition 3.6 every exact
sequence with middle category `Vec_G` induces an exact sequence of Picard
groups, so every kernel is `Vec_N` for a normal `N⊴G`, and `H` is not
normal in `G`.

*Needs:* §0.2.

### 1.3 Hopf-algebra exact-sequence examples

For Hopf algebras with bijective antipode, define normal Hopf subalgebras by
stability under the left and right adjoint actions, normal Hopf ideals and
the categorical kernel/cokernel of Hopf maps. Define right faithful
flatness of `H` over `K` and right faithful coflatness over `H′` through
exact faithful tensor/cotensor functors, including the required sidedness.
These are local targets from [BN1] §2.2, not supplied by the integrals and
finite-module theory of HopfologicalAlgebra.

Define strict exactness of `K→H→H′` by normality of `K⊂H`, right faithful
flatness over `K` and categorical cokernel `H′`; prove the equivalent
normal-ideal, right-faithful-coflatness and categorical-kernel formulation
under the source's assumptions. Prove the exact comodule sequence
`comod-K→comod-H→comod-H′` of [BN1] Proposition 2.9 using
`FGComoduleCat k H`. For finite-dimensional `H`, prove the contravariant
module sequence `H′-mod→H-mod→K-mod`. Prove the normality and tensor-kernel
calculations of [BN1] Lemma 2.10. The specialized sequence of
HopfBiGaloisFoldings is not reconstructed here.

*Needs:* §0.2; NonsymmetricTannakaReconstruction Layer 0;
HopfologicalAlgebra §§1.1–2.1.

## Layer 2: finite kernels, Hopf monads and central algebras

### 2.0 Hopf-monad interfaces

Define monads and bimonads on a monoidal category, their opmonoidal
structure, modules and forgetful/free adjunction, and the left and right
fusion operators. A Hopf monad has invertible fusion operators ([BLV]
§§2.6–2.7; [BN1] §§1.5–1.8 gives the antipode form on a rigid
category); prove the
monoidal module-category construction and the rigid/antipode interfaces.
For a tensor functor with left adjoint `L`, construct `T=F∘L` and its Hopf
monad structure, and construct the comparison with `C^T` under the explicit
monadicity conditions. For a normal faithful `k`-linear right-exact Hopf
monad construct the induced Hopf algebra and its finite-dimensional
comodule kernel, distinguishing it from its dual when changing conventions.
Source: [BN1] §§1.5–1.8, 2.3 and Lemma 4.4.

Define normality by triviality of `T(𝟙)` ([BN1] Definition 4.3),
semisimplicity of the module category in the fusion setting, and
cocommutativity through the compatibility square for every
`g:T(𝟙)→𝟙` and every object ([BN1] Definition 4.20). Prove invariance under
isomorphism of Hopf monads. These definitions and their basic theory are
local targets, not assumed pinned declarations.

*Needs:* §§0.1, 1.3; FiniteTensorAndExactModuleCategories §0.3;
NonsymmetricTannakaReconstruction Layer 0.

### 2.1 Finite-kernel classification

Prove [BN1] Theorem 4.8: extensions `C′→C→C″` with finite `C′` correspond
to normal faithful `k`-linear right-exact Hopf monads on `C″`, together with
`C′≃comod-H` for the induced Hopf algebra. Construct the induced monad,
`Ker(U)≃comod-H` and both reconstruction directions. Prove [BN1]
Corollary 4.14: a faithful normal semisimple Hopf monad on a fusion category
over algebraically closed `k` yields the fusion exact sequence
`comod-H→C^T→C` (the middle category is the module category over `C`).

Construct the induced commutative central algebra using §3.1 and [BN1]
Definition 5.2; define the unique trivial half-braiding on a trivial object
([BN1] Definition 5.13). Prove [BN1] Proposition 5.7: an exact tensor
functor with exact right adjoint is normal exactly when the induced algebra
is self-trivializing, and then `Ker(F)=⟨A⟩`. Prove [BN1] Corollary 5.8:
with the same exact right adjoint, additionally faithful, the sequence is equivalent to
`⟨A⟩→C→mod_C(A,σ)`. The comparison uses the central algebra and free-module
identification of §3.1.

*Needs:* §§1.1, 2.0, 3.1; TensorMoritaAndCentres §3.1.

### 2.2 Central exact sequences and modularization

For an exact sequence of finite tensor categories, define centrality by the
forgetful equivalence on the subcategories generated by the induced central
algebra and its underlying algebra. Prove [BN2] Theorem 2.4: centrality is
equivalent to the existence of a central lifting of the kernel embedding to
`Z(C)` carrying the induced algebra to its canonical central algebra. When
these conditions hold, this lifting is essentially unique. Include the
equivalent induced-central-coalgebra formulation; exactness alone does not
assert that such a lifting exists.

This unit also defines a tensor action of a finite group scheme and its
equivariantization using the finite commutative coordinate Hopf algebra,
coherent tensor action and compatible equivariant objects. Build the tensor
structure and forgetful functor; prove the discrete finite-group comparison.
Source: [BN2] §3.3 (and the action construction of §3.2). A discrete group
action supplier alone does not provide this construction.

Prove [BN2] Theorem 3.6: centrality is equivalent to cocommutativity of the
normal Hopf monad. Prove [BN2] Theorem 3.5: a normal dominant functor between
finite tensor categories is a finite group-scheme equivariantization exactly
when its Hopf monad is exact and cocommutative; the group scheme is the
spectrum of the induced commutative Hopf algebra. Define a perfect functor
or sequence by exactness of the quotient functor's left adjoint,
equivalently its right adjoint ([BN2] §2.3); deduce that perfect central exact
sequences give group-scheme equivariantizations, without identifying all
finite group schemes with discrete groups.

In algebraically closed characteristic zero, prove [BN2] Proposition 4.2:
for a central exact sequence of fusion categories `C′→C→C″`, put `A=ĩ(C′)⊆Z(C)`. Construct the
braided modularization exact sequence `A→C_{Z(C)}(A)→Z(C″)`, with the
dominant forgetful morphism to the original sequence and compatible
equivariantizations of `Z(C″)` and `C″` for the same finite group. Consume centralizers and transparent centres from
BraidedFusionAndModularData and the braided quotient from
TensorGroupActionsAndEquivariantization; prove the exact-sequence domination,
retaining symmetry, centrality and field hypotheses.

*Needs:* §§0.2, 2.0–2.1, 3.1; TensorMoritaAndCentres §3.1;
BraidedFusionAndModularData §§0.1–0.2, 1.2;
TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2.

### 2.3 Small-prime Frobenius–Perron index

In algebraically closed characteristic zero, prove [BN2] Theorem 6.1:
a dominant tensor functor of fusion categories of index two is a `ℤ/2`
equivariantization. Prove [BN2] Theorem 6.2: if `FPdim(C)` is an integer and
the index is its smallest prime divisor `p`, the functor is a `ℤ/p`
equivariantization. Retain integrality and characteristic hypotheses.

Consume the arithmetic framework of FusionArithmeticAndLifting §0.3. This
unit explicitly proves the two additional facts the source's proof needs.
First, a weakly integral but nonintegral fusion category has a faithful
`ℤ/2` grading and therefore even Frobenius–Perron dimension `FPdim(C)`,
as used in [BN2] §6.2, proof of Theorem 6.2; the global dimension is an
element of `k` and is a different invariant. Second, in a weakly integral
nondegenerate braided fusion category `C` the ratio `FPdim(C)/FPdim(X)²` is
an integer for every simple `X` ([ENO2] Theorem 2.11(i)). Weak integrality
belongs to the statement: the Fibonacci category is nondegenerate braided
with `FPdim(C)=(5+√5)/2` and `FPdim(τ)²=(3+√5)/2`, and their ratio is
`(5−√5)/2`. The source applies the fact to `Z(C)` after reducing to
integral `C`, for which `Z(C)` is integral and hence weakly integral
([BN2] §6.2, proof of Theorem 6.2). Assemble the
exact-sequence/equivariantization consequence using §§1.1 and 2.2.

*Needs:* §§1.1, 2.2; FusionArithmeticAndLifting §0.3;
TensorGroupActionsAndEquivariantization §1.1.

## Layer 3: free-module reconstruction

### 3.1 Dominant functors as free-module functors

For a tensor functor with faithful exact right adjoint `R`, construct the
commutative central algebra `(A,σ)` with `A=R(𝟙)` and the monoidal
identification `D≃mod_C(A,σ)` compatible with the free-module functor
([BN1] Proposition 5.1). Over algebraically closed `k` in the fusion setting,
prove the correspondence between dominant tensor functors and semisimple
commutative central algebras with `Hom_C(𝟙,A)=k` ([BN1] Corollary 5.6).
Use the supplied central-algebra/free-module construction; neither proof
requires the finite-kernel classification in §2.1.

*Needs:* TensorMoritaAndCentres §3.1;
TensorGroupActionsAndEquivariantization §2.1;
FiniteTensorAndExactModuleCategories §0.3.

## Layer 4: exactness relative to a module category

### 4.1 Relative exactness and Morita duality

Fix finite tensor categories `A⊆B` and `C` over algebraically closed `k`,
with a fully faithful tensor inclusion and an indecomposable exact
`A`-module category `M`. Extend the `C^op⊠A` action on `C⊠M` to a
`C^op⊠B` action as in [EG] §2.8. Its action functor
`F:B→C⊠End(M)` is exact and monoidal, sends `A` into `End(M)`, and
evaluation `F(?)⊗(𝟙⊠m)` is exact for every `m:M`. Here `End(M)` is the
category of right-exact endofunctors, embedded by `V↦𝟙_C⊠V`; it is not
being identified with sums of identity functors.

Define the relative kernel to consist of `X:B` such that `F(X)` belongs to
the essential image of `End(M)`. Define relative normality by requiring
for every `X` a subobject `X₀⊂X` whose image is the largest subobject of
`F(X)` belonging to that image; prove the equivalent largest-quotient
formulation. Source: [EG] Definition 3.1. These are different from the
absolute kernel and largest-trivial-subobject definitions of §0.1; at
`M=Vec` they reduce to those definitions ([EG] §3.1, the sentence following
Remark 3.2; [EG] Corollary 3.7 is instead the tensor-product
characterization at `M=Vec`).

Assume `F` is surjective/dominant. Prove [EG] Theorem 3.4:
`FPdim(B)=FPdim(A)FPdim(C)` if and only if the relative kernel is exactly
`A` and `F` is relatively normal. Prove [EG] Theorem 3.6: this condition
is equivalent to `B⊠_A M≃C⊠M` and to the corresponding functor-category
equivalence. Prove [EG] Theorem 3.8: if `A,C` are fusion, `B` finite and
the sequence exact relative to indecomposable exact `M`, then `B` is fusion.
Construct, relative to an indecomposable exact `C`-module category `N`, the
dual sequence (8) of [EG] §2.10, with the duals as defined there, and prove
[EG] Proposition 2.12: the dual of `B` is a tensor category, `C*_N` is
contained in `Ker(ι*)`, `F*` is fully faithful and `ι*` is surjective. Then
prove [EG] Theorem 4.1: self-duality of the relative exact sequence and
recovery of the original sequence after double dualization.

These duals are targets of this roadmap, not instances of the
tensor-functor duality of TensorMoritaAndCentres §§2.3–2.4. Those sections
dualize a tensor functor `F:C→D` of finite multitensor categories along a
`D`-module category that is faithful and exact over `D` and, by
restriction, over `C`, and the two functors dualized here do not satisfy
that in general: the target `C⊠End(M)` of `F` is the category of
right-exact endofunctors and is multitensor only when `M` is semisimple
([EG] §2.8, footnote 5, and the convention above that `End(M)` is not
treated as a tensor category), and for `ι:A→B` the module category `N⊠M`
is in general not exact over `A`, so [EG] Remark 2.13(2) defines the dual
there by hand as the right-exact `A`-linear endofunctors, `A*_M⊠End(N)`.
Use TensorMoritaAndCentres §§2.3–2.4 for the case where their hypotheses do
hold, namely semisimple `M` and `N`, and prove the comparison with the
by-hand duals of [EG] in that case.

Suggested.lean records the relative notions of this section abstractly, for
an unspecified target inclusion `j`, as `inclusionImageObjects`,
`relativeKernelObjects`, `IsLargestInclusionImageSubobject` and
`IsRelativeNormal`. They are the relative analogues of the absolute
definitions of §0.1 and are stated so that the `End(M)` instantiation above
is a specialization of them, not a separate notion; the action hypotheses
of this section are what the instantiation adds.

**Check.** In characteristic zero, take `A=B=Rep(C₂)`, `C=Vec`, `M=A`
with the regular action, and `F(a)=a⊗−`. The relative kernel is all of
`A` and relative normality holds; `FPdim(B)=2=2·1`. The sign-action
endofunctor is not a sum of identity functors, so the absolute kernel is
`Vec`. Prove this comparison.

*Needs:* §0.2; FiniteTensorAndExactModuleCategories §§0.4–0.5, 2.1–2.2;
TensorMoritaAndCentres §§2.1–2.4.

## Layer 5: braided fusion categories of odd square-free dimension

### 5.1 Odd square-free braided fusion categories

For braided fusion `C` over algebraically closed characteristic-zero `k`
of odd square-free Frobenius–Perron dimension, prove the tensor equivalence
`C≃Rep_k(Γ)` for a finite group ([BN1] Theorem 0.1 and Lemmas 6.1–6.4).
Suggested.lean states this as `braided_oddSquarefree_equiv_fdRep`.
After complex realization, weak integrality gives pseudo-unitarity, which
BraidedFusionAndModularData §4.2 supplies ([BN1] §6.1 cites [ENO]
Proposition 8.24 for it), with PivotalSpherical §6.3 supplying the
canonical spherical structure.
Consume the transparent
centre of BraidedFusionAndModularData §§0.1–0.2, 1.2,
and Tannakian braided quotient of
TensorGroupActionsAndEquivariantization §3.2. For any such algebraically closed characteristic-zero `k`, use the
field-of-definition/complex realization and descent comparison of
FusionArithmeticAndLifting §0.3, whose positivity statements hold after
that realization and not over `k` directly.

This unit owns the following additional inputs of the source's route:
prove that the odd-dimensional symmetric transparent fusion category with
trivial twist is Tannakian ([BN1] Lemmas 6.1–6.2 and proof of Lemma 6.4).
Those lemmas give integrality and triviality of the twist; the step to
Tannakian rests on Deligne's theorem and the dimension criterion of
TannakianCategories §4.4, which supplies that a tensor category in
characteristic zero is Tannakian exactly when every dimension is a
nonnegative integer. Use the braided pointed classification by pre-metric
groups from
ConcreteFusionCategories §2.1 to prove that the odd square-free modular
quotient is pointed and has a fibre functor ([BN1] Lemma 6.3); that step
also uses the integrality of the simple dimensions stated in §2.3, without
which `FPdim(X)²=3` would not be excluded for `FPdim(C)=15`, together with
the squared-simple-dimension integrality of §2.3 and the arithmetic
framework of FusionArithmeticAndLifting §0.3. The modular quotient has odd
integer Frobenius–Perron dimension, so it is weakly integral and the
hypothesis of the §2.3 fact is met.

Prove the final Hopf-algebra theorem as an explicit local target: a
finite-dimensional quasitriangular Hopf algebra over algebraically closed
characteristic-zero `k` of odd square-free dimension is isomorphic to a
group algebra ([BN1] §6.2, final paragraph, citing [N] Theorem 1.2).
Assemble the exact sequence `T→C→C̃`, apply §1.1 to its dimensions, construct
the fibre functor on `C` and reconstruct the quasitriangular Hopf algebra
using NonsymmetricTannakaReconstruction §§2.2–2.4 for the Hopf algebra from
a fibre functor and its §3.2 for the coquasitriangular structure from the
braiding, then apply this theorem.

*Needs:* §§1.1, 2.2, 2.3; PivotalSpherical §6.3;
BraidedFusionAndModularData §§0.1–0.2, 1.2, 4.2;
TensorGroupActionsAndEquivariantization §3.2;
FusionArithmeticAndLifting §0.3; ConcreteFusionCategories §2.1;
TannakianCategories §4.4;
NonsymmetricTannakaReconstruction Layer 0, §§2.2–2.4, 3.2.

## Scope and completion

This roadmap owns normal tensor functors, tensor kernels, exact-sequence
packages, the Hopf-monad and Hopf-algebra exactness interfaces needed for the
finite-kernel classification, the finite group-scheme action construction,
relative exactness and the exact-sequence classification assembly. General
equivariantization, de-equivariantization, fibre-functor reconstruction,
braided arithmetic, Picard crossed modules and tensor Morita theory retain
their supplier ownership. Every explicitly local input above is part of
completion.

## References

- **[BN1]** Alain Bruguières and Sonia Natale, *Exact sequences of tensor
  categories*, arXiv:1006.0569v1; International Mathematics Research Notices
  2011(24), 5644–5705, DOI 10.1093/imrn/rnq294. All numbered locators here
  use the arXiv v1 numbering, which differs from the journal numbering cited
  by [BN2].
- **[BN2]** Alain Bruguières and Sonia Natale, *Central exact sequences of
  tensor categories, equivariantization and applications*, arXiv:1112.3135v1;
  Journal of the Mathematical Society of Japan 66(1), 257–287,
  DOI 10.2969/jmsj/06610257. Locators here use arXiv v1 numbering.
- **[EG]** Pavel Etingof and Shlomo Gelaki, *Exact sequences of tensor
  categories with respect to a module category*, arXiv:1504.01300v1;
  Advances in Mathematics 308 (2017), 1187–1208. Locators here use arXiv v1.
- **[BLV]** Alain Bruguières, Steve Lack and Alexis Virelizier, *Hopf monads
  on monoidal categories*, arXiv:1003.1920v2; Advances in Mathematics 227
  (2011), 745–800, DOI 10.1016/j.aim.2011.02.008. This is reference [7] of
  [BN1] and the source of the definition of a Hopf monad by invertible
  fusion operators used in §2.0. Fusion operators are defined in §2.6 and
  left, right and two-sided Hopf monads in §2.7, in running text; the
  arXiv v2 has no numbered definition for either.
- **[ENO]** Pavel Etingof, Dmitri Nikshych and Viktor Ostrik, *On fusion
  categories*, Annals of Mathematics 162 (2005), 581–642,
  DOI 10.4007/annals.2005.162.581; arXiv:math/0203060. Proposition 8.24 is
  the pseudo-unitarity statement cited in §5.1.
- **[ENO2]** Pavel Etingof, Dmitri Nikshych and Viktor Ostrik, *Weakly
  group-theoretical and solvable fusion categories*, arXiv:0809.3031v2;
  Advances in Mathematics 226 (2011), 176–205,
  DOI 10.1016/j.aim.2010.06.009. Theorem 2.11(i), attributed there to
  [ENO] Propositions 8.23, 8.24, 8.27 and to Etingof–Gelaki, is the
  squared-simple-dimension integrality used in §§2.3 and 5.1; it assumes
  the braided category is weakly integral and nondegenerate. Locators
  here use arXiv v2 numbering.
- **[N]** Sonia Natale, *R-matrices and Hopf algebra quotients*,
  International Mathematics Research Notices 2006 (2006), 1–18,
  DOI 10.1155/imrn/2006/47182; arXiv:math/0605731v1, Theorem 1.2.
  The field throughout the arXiv version is algebraically closed of
  characteristic zero; the theorem does not assume semisimplicity.
