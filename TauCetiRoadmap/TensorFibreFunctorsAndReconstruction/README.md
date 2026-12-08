# Roadmap: quasi-fibre functors and weak Hopf reconstruction

**Summary.** Ordinary fibre functors recover Hopf algebras, but many tensor
categories have no such functor. This roadmap supplies two precise
replacements. A finite tensor category with a quasi-fibre functor is the
representation category of a finite-dimensional quasi-Hopf algebra;
over an algebraically closed field, such a functor exists exactly when
all simple Frobenius–Perron dimensions are integers. A finite tensor
category with a faithful semisimple module category has a weak Hopf
model over a separable base. In particular every fusion category has
such a model, even when its simple dimensions are not integers.

NonsymmetricTannakaReconstruction owns ordinary coalgebra, Hopf and
base-algebra reconstruction and is consumed here. QuasiHopfAlgebrasAndTwists
supplies the new algebraic associators and quasi-antipodes;
FiniteTensorAndExactModuleCategories supplies finite algebra models and
module actions and finite Deligne products.
The later twisted-double and concrete-category comparisons consume
independently constructed categories. Layer 0 consumes finite-category dimension
comparisons, Layers 1–2 build and reconstruct quasi-fibre functors,
and Layers 3–4 build weak Hopf representations and separable-base
reconstruction.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. Drafting was AI-assisted.

## Conventions

- Finite tensor categories are essentially small, finite abelian,
  `k`-linear, rigid, with simple unit, over an algebraically closed
  field `k`. Do not assume semisimplicity or a pivotal structure.
  Multitensor/fusion versions of weak reconstruction are stated separately.
- A quasi-fibre functor is exact, faithful and `k`-linear to finite
  vector spaces, with a unit identification and natural invertible
  tensor comparisons. Its comparisons need not satisfy the associator
  coherence equation. A fibre functor does satisfy it. Neither word
  implies preservation of a braiding or symmetry.
- Endomorphism algebras use natural endomorphisms with composition
  as multiplication. Dual-coend comparisons fix the left/right
  module and comodule conventions explicitly.
- For finite nonsemisimple categories,
  `FPdim(C)=Σ_i FPdim(S_i) FPdim(P_i)` with `P_i` the projective
  cover of `S_i`. The sum of squared simple dimensions is the
  fusion specialization, not the general definition.
- Weak reconstruction uses a finite-dimensional split semisimple
  algebra `R` and an exact faithful strong-monoidal functor into
  finite `R`-bimodules, or its faithful semisimple module-category
  form. Include a nondegenerate separability tensor for `R`.
  A generic splitting of multiplication is not enough.
- Weak Hopf algebras have multiplicative but possibly nonunital
  coproducts and possibly nonmultiplicative counits. Their source
  and target counital subalgebras and their actual unit module
  are part of the structure, not copies of `k` imposed by convention.

## Layer 0: finite-category dimension and ordinary reconstruction suppliers

### 0.1 Finite tensor Frobenius–Perron theory

Consume FiniteTensorAndExactModuleCategories §0.5 for the positive
character, exact-sequence additivity, projective regular element and
`FPdim(C)=Σ_i FPdim(S_i) FPdim(P_i)`, including its fusion comparison.
Define integrality by integer simple dimensions and prove it extends to
all objects by finite length. The shared Grothendieck/Jordan–Hölder and
FP theory is not re-owned here. *Needs:* that supplier's §§0.1, 0.5.
Source: [EGNO] §§4.5, 6.1.

### 0.2 Ordinary reconstruction comparisons

Consume the finite coend/endomorphism comparison, module/comodule
equivalence and ordinary Hopf reconstruction of
NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4. Its §1.3 already
identifies `End(F)`-modules with the finite comodules, preserving `F`;
no second owner is introduced here. This comparison is supplied by that
roadmap; no reconstruction declaration is presumed at the pinned library.
Consume FiniteTensorAndExactModuleCategories §0.4 for the finite Deligne
product and right-exact bilinear universal property. Its finite algebra
model supplies the exact-functor comparisons used in 1.2.
*Needs:* these named sections.

## Layer 1: quasi-fibre functors

### 1.1 Structure, morphisms and normalization

Define quasi-tensor comparisons and their morphisms with explicit
unit identifications, naturality and invertibility; do not encode
the absent pentagon as a vacuous proposition. Normalize the
unit comparisons by natural isomorphism and prove composition,
change of comparisons, and equivalence transport. On finite
categories, identify the underlying exact vector-space functor
with `Hom(P,-)` for a projective generator `P`, using finite
representability. *Needs:* finite-category representability and
0.2. Source: [EGNO] Definitions 5.1.1 and 5.12.1–2.

### 1.2 Existence and uniqueness of underlying functors

For an integral finite tensor category choose
`P=⊕_i FPdim(S_i) P_i` and `F=Hom(P,-)`. Prove exactness,
faithfulness, `F(1)≃k` and `dim F(X)=FPdim(X)`.
Extend `F(-⊗-)` and `F(-)⊗F(-)` to exact functors on the
finite Deligne product. Prove the finite-category lemma that exact
vector-space-valued functors with the same simple dimensions
are naturally isomorphic, through their representing projectives;
then construct the tensor comparison and normalize it.
Conversely prove every quasi-fibre functor has this dimension
function. Establish uniqueness of its underlying functor up to
natural isomorphism, with freedom to change quasi-tensor comparisons.
This is not uniqueness of coherent fibre functors.
*Needs:* 0.1–0.2, 1.1 and the finite algebra model.
Source: [EGNO] Proposition 5.12.8 and Proposition 6.1.14.

## Layer 2: finite quasi-Hopf reconstruction

### 2.1 The reconstructed associator and antipode

For a normalized quasi-fibre functor `F`, put `H=End(F)`.
Construct the coproduct by conjugating `a_{X⊗Y}` through the
tensor comparison, and the counit from the unit. Prove the
tensor-endomorphism comparisons needed to regard these as maps
`H → H⊗H` rather than families without representability.
Construct `Φ` by transporting the category associator through
the two triple tensor comparisons, and verify every quasi-bialgebra
axiom. From duals and a chosen isomorphism of the underlying
dual-fibre functors, construct `(S,α,β)` and prove the
quasi-antipode and bijectivity statements. Changing that choice
gives the unit conjugation supplied by QuasiHopfAlgebrasAndTwists.
*Needs:* Layers 0–1 and that roadmap's Layers 0–1.
Source: [EGNO] §§5.12–5.13.

### 2.2 Equivalences, twists and integrality

Construct a tensor equivalence `C ≃ Rep_fd(H)` preserving the
underlying quasi-fibre functor and its specified comparisons.
Recover the algebraic quasi-Hopf data from its finite modules,
and prove inverse constructions up to isomorphism and twist.
Identify changes of tensor comparisons with the normalized twists
of QuasiHopfAlgebrasAndTwists, including their orientation.
Deduce that integral finite tensor categories correspond to
finite-dimensional quasi-Hopf algebras up to isomorphism and twist.
If the comparison is coherent, prove `Φ=1` and recover the
ordinary Hopf reconstruction supplier; this does not prove
every integral category has a coherent fibre functor.
*Needs:* 1.2, 2.1, finite module comparisons and twist equivalences.
Source: [EGNO] Theorems 5.12.7, 5.13.7 and Corollary 6.1.15.

### 2.3 Twisted-double reconstruction comparison

For a finite group `G` and normalized `ω ∈ Z³(G,k×)`, apply 2.1–2.2
to the graded-vector-space quasi-fibre functor
`F : Z(Vec_G^ω) → Vec_fd(k)`, with tensor comparison the identity on
homogeneous components. Prove an isomorphism of quasi-Hopf algebras
`End(F) ≅ D^ω(G)` with the explicit crossed presentation of
QuasiHopfAlgebrasAndTwists §4.2, of dimension `|G|²` on both sides.
Identify multiplication, associator and the quasi-antipode using the
corresponding dual-fibre choice, and identify the quasi-R-matrix by
transporting the centre braiding through that roadmap's §3.1 dictionary.
Require compatibility with both category equivalences to `Z(Vec_G^ω)`,
retaining the half-braiding inversion convention. For another tensor
comparison, identify `End(F)` with the corresponding normalized twist
of the displayed model, as in 2.2. This is the reconstruction comparison
with an independently constructed double.
*Needs:* 2.1–2.2, QuasiHopfAlgebrasAndTwists §§3.1, 4.2 and
TensorMoritaAndCentres §3.1 for the finite exact centre.
Source: [EGNO] Theorems 5.12.7, 5.13.7; [Majid] Proposition 3.3.

## Layer 3: weak Hopf algebras and representations

### 3.1 Weak unit, counit and antipode

Define weak Hopf algebras by [EGNO] Definition 7.23.1, including
all weak unit/counit and three antipode equations. Supply
homomorphisms, isomorphisms, transport and the ordinary Hopf
specialization. Construct the source and target counital maps,
prove idempotence, commutation of their images, separability
of the two base algebras and their exchange by the antipode.
Define regularity by `S²=id` on the minimal weak Hopf subalgebra
generated by the source and target bases, as in [EGNO] §7.23,
with regularity as in (7.94); it is not regularity of the acting module category.
For finite-dimensional algebras prove antipode bijectivity and
the dual weak Hopf structure. Ordinary Hopf is equivalent to
the unital-coproduct or multiplicative-counit specialization;
prove both criteria. *Needs:* existing coalgebra/algebra, finite
duality and separable-algebra APIs. Source: [EGNO] §7.23;
[BNS] Theorem 2.10 (antipode and bases), Proposition 2.11
(separability, with tensors `S(1₁)⊗1₂` and `1₁⊗S(1₂)`).

### 3.2 The representation tensor product

For finite left modules, construct the tensor product as the
image of the idempotent `Δ(1)` on `V⊗_k W`, and prove its
comparison with the balanced tensor over the target counital
base, including the right base action derived from the antipode.
The unit is the target base with action `h⋅z=ε_t(hz)`.
Build associators, unitors, duals, exactness and linearity.
Prove the simple-unit/connectedness criterion
`Z(H)∩H_t=k`, and the indecomposable/multitensor comparisons.
The forgetful functor is not strong monoidal into `Vec_k`;
give its strong-monoidal factorization through base bimodules
and its split tensor maps into vector spaces.
*Needs:* 3.1 and finite-module idempotent splittings.
Source: [EGNO] Exercises 7.23.3–7; [BNS] §§2–3, especially
Theorem 2.10 and Proposition 2.11 for base and antipode identities.

## Layer 4: separable-base reconstruction

### 4.1 From a semisimple module category

For a faithful finite semisimple module category `M`, choose
a sum of simple representatives and model `M` as `R-mod`,
with `R` a finite product of copies of `k`. Construct the
exact faithful monoidal action functor `C → R-bimod` by
the action on that generator, with composition supplying
its tensor comparison. For general split semisimple `R`,
consume the base-algebra/coring reconstruction of
NonsymmetricTannakaReconstruction and construct its finite
dual endomorphism model.

Specify a separability tensor `e∈R⊗Rᵒᵖ` whose contraction
`R* → R` is an isomorphism. Specify its associated Frobenius
functional ψ and the counital Frobenius comultiplication δ, with
δ(1)=e, δ an R-bimodule map and mδ=id. Prove the functional
and nondegenerate-tensor descriptions are inverse; neither a chosen
separability splitting without counit nor an arbitrary trace suffices.
Use δ to split V⊗_R W into V⊗_k W by
v⊗_R w ↦ Σ_i ve_i⊗f_iw for e=Σ_i e_i⊗f_i.
Prove its independence of representatives and that projection back
to V⊗_R W is the identity. Use it to lift the relative
coproduct to `H⊗_k H`, and construct the weak counit,
antipode and source/target bases. Verify the complete weak
Hopf axioms and compare the result with the original
bimodule-valued functor. Dependence on `e` is explicit;
do not claim uniqueness of the weak Hopf algebra independent
of the fibre functor and splitting. *Needs:* 3.1–3.2,
finite module-category actions and the named base supplier.
Source: [EGNO] Proposition 7.23.11 and Exercises 7.23.12–13,
with their nondegeneracy corrections (the p. 188 entries for Exercise
7.23.12, hint, and Exercise 7.23.13 in
https://math.mit.edu/~etingof/EGNOcorr.pdf, dated November 8, 2026);
[Sz] Definition 1.5,
(1.13)–(1.15), Definition 1.7 and Theorem 1.8. The tensor must
carry a Frobenius counit; a bimodule splitting alone is not enough.

### 4.2 Reconstruction and its exact applicability criterion

Prove `C ≃ Rep_fd(H)` as a tensor category, preserving the
base-bimodule fibre functor. Conversely obtain a faithful
semisimple module category from the target base of a finite
weak Hopf algebra. Deduce the criterion: a finite tensor
category admits a weak Hopf model exactly when it has such
a faithful semisimple module category. For a fusion category
use its regular semisimple module category and construct a
regular weak Hopf model with commutative base, using the
explicit symmetric separability tensor on `k^n`.
Include multifusion categories with the required faithfulness
on every unit component and compare ordinary Hopf models
when the base is `k`. *Needs:* 4.1 and the regular action.
Source: [EGNO] Proposition 7.23.11 and Exercises 7.23.14–15;
[Sz] Theorem 1.8 and [BNS] Theorem 2.10, Proposition 2.11.

## Worked examples

- Sweedler's four-dimensional Hopf algebra has two one-dimensional
  simples and two projective covers of dimension two. Thus
  `FPdim(C)=1·2+1·2=4=dim H`, whereas the simple-dimension-square
  sum is two. This checks the shared finite FP convention.


- `Vec_G^ω` has its evident quasi-fibre functor. An ordinary
  coherent fibre functor exists exactly when `[ω]=0`; when
  it exists its choices need not be isomorphic.
- A Fibonacci fusion category has simple dimension
  `(1+√5)/2`, hence has no ordinary quasi-Hopf model with
  a vector-space quasi-fibre functor. It nevertheless has
  the regular weak Hopf model of 4.2. Its simple vector-space sizes
  are `2` and `3`, so its algebra has dimension `2²+3²=13`.
- The parity-forgetting functor from super vector spaces is
  strong monoidal but not symmetric for the ordinary flip.
  Ordinary nonsymmetric reconstruction does apply to it;
  the symmetric recognition theory belongs to TannakianCategories.
- For a groupoid algebra the coproduct of its unit is the
  sum of matching identity tensors; with multiple objects
  it is not `1⊗1`. This tests the weak-unit and unit-module
  definitions independently of ordinary Hopf algebras.
- In positive characteristic a finite tensor category need
  not have a faithful semisimple module category; the
  quasi-Hopf example of [EGNO] Exercise 7.23.16 separates
  the quasi and weak applicability criteria.

## Scope and ownership

This roadmap owns integrality recognition, quasi-fibre functors,
finite quasi-Hopf reconstruction, and weak Hopf structures,
representations and separable-base reconstruction. It consumes
ordinary coend, bialgebra, Hopf, bialgebroid and Hopf-algebroid
reconstruction from NonsymmetricTannakaReconstruction.
Deligne's symmetric/super recognition and arbitrary-base
Tannakian gerbes belong to TannakianCategories. It does not
assert that every finite tensor category admits an ordinary
weak Hopf model. General weak quasi-Hopf structures for
nonsemisimple categories are not part of this weak Hopf
criterion. Algebraic quasi-antipode and twist APIs belong
to QuasiHopfAlgebrasAndTwists.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use finite modules, projective covers, linear categories,
Grothendieck groups, finite tensor products, coalgebras,
separable algebras and idempotent splittings. Use the ordinary
reconstruction supplier of 0.2, NonsymmetricTannakaReconstruction §1.3,
for the abelian/finite-comodule equivalence.

### From FiniteTensorAndExactModuleCategories

Sections 0.1–0.3 supply finite algebra models, projective covers,
representability and finite-category adjoints; §§0.4–0.5 supply finite
Deligne products and general FP dimension; Layer 1
supplies action functors and algebra-object modules. These
support 0.1, 1.1–1.2 and 4.1 without a semisimplicity assumption
on the acting tensor category.


### From NonsymmetricTannakaReconstruction

Sections 1.0–1.3 and 2.0–2.4 supply ordinary coring,
base-algebra, coalgebra and Hopf reconstruction, finite
duality and equivalences preserving fibre functors.
This roadmap adds the quasi comparisons and the separability
lift to weak Hopf data. Ordinary braided reconstruction,
bi-Galois objects and coherent fibre-functor twisting retain
their existing owner.

### From TensorMoritaAndCentres

Section 3.1 supplies the finite centre for the downstream comparison
with the directly constructed twisted double in 2.3. This input is
independent of the FP and Deligne foundations consumed in 0.1–0.2.

### From QuasiHopfAlgebrasAndTwists

Layers 0–2 supply quasi-bialgebras, quasi-antipodes,
finite rigid modules and normalized twist equivalences.
Section 3.1 supplies the correspondence between quasi-R-matrices and
braidings of the module category, including recovery of `R` from the
regular module for finite-dimensional `H`. Section 4.2 supplies the directly
constructed `D^ω(G)`, its dimension `|G|²` and the equivalence
`Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)`. These two sections are consumed in 2.3 only.
Layers 1–2 here construct quasi-bialgebra and quasi-antipode structures
from functorial data;
the algebraic definitions are not repeated.

### From PivotalSpherical

Layer 6 and `TauCeti.SplitK0.frobeniusPerronChar` / 
`TauCeti.frobeniusPerronDim` supply the fusion specialization;
Layer 8 supplies pointed examples. Shared nonsemisimple FP theory is
FiniteTensorAndExactModuleCategories §0.5; it is consumed in 0.1 here.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik,
  *Tensor Categories*, AMS, 2015, §§5.12–5.14, 6.1 and
  7.23, with the authors' corrections of November 8, 2026.
- [BNS] G. Böhm, F. Nill and K. Szlachányi, *Weak Hopf
  algebras I: Integral theory and C*-structure*, Journal
  of Algebra 221 (1999), 385–438, arXiv:math/9805116.
- [Sz] K. Szlachányi, *Finite quantum groupoids and
  inclusions of finite type*, Fields Institute
  Communications 30 (2001), 393–407, arXiv:math/0011036.
- [Majid] S. Majid, *Quantum double for quasi-Hopf algebras*,
  Letters in Mathematical Physics 45 (1998), 1–9;
  [arXiv:q-alg/9701002v2](https://arxiv.org/abs/q-alg/9701002v2), Proposition 3.3.
