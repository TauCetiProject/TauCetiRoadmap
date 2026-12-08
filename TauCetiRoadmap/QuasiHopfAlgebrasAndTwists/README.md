# Roadmap: quasi-Hopf algebras, twists and braided representations

**Summary.** A quasi-Hopf algebra has an associative multiplication, but its
coproduct is associative only up to an invertible associator. Its finite
representations form a tensor category with that associator. This roadmap
builds the algebraic structures, their representation categories and gauge
transformations, then develops quasitriangular quasi-Hopf algebras and their
braided representations. Twisted function algebras and finite-group doubles
provide concrete examples of how group cohomology changes associativity.

HopfBraidingAndDoubles supplies the ordinary R-matrix convention;
PivotalSpherical supplies the pointed categories of graded vector spaces.
TensorFibreFunctorsAndReconstruction consumes the algebraic theory to
reconstruct finite categories with quasi-fibre functors, and supplies the
reconstruction used for twisted doubles. InductionRestriction supplies
projective representations and twisted group algebras, which are compared
with these constructions rather than redefined. Layers 0–1 give
quasi-bialgebras, antipodes and modules; Layer 2 gives gauge transformations;
Layers 3–4 give braidings and finite-group examples.

## Conventions

- Work over a field `k`. Use existing associative algebras, tensor products,
  algebra homomorphisms and finite-dimensional module carriers.
- A quasi-bialgebra consists of unital algebra maps `Δ : H → H⊗H` and
  `ε : H → k` and a unit `Φ ∈ H⊗H⊗H`, with
  `(id⊗Δ)Δ(h)=Φ(Δ⊗id)Δ(h)Φ⁻¹`, the pentagon identity
  `(id⊗id⊗Δ)(Φ)(Δ⊗id⊗id)(Φ)
   =(1⊗Φ)(id⊗Δ⊗id)(Φ)(Φ⊗1)`, the two counit identities,
  and `(id⊗ε⊗id)(Φ)=1⊗1`. Use canonical tensor reassociations in these
  formulas; leg notation is not an alternative tensor carrier.
- The module associator sends `(x⊗y)⊗z` to `Φ(x⊗(y⊗z))`. This is the
  convention of [EGNO] §5.12 and [Kassel] Chapter XV.
- A quasi-antipode is `(S,α,β)` satisfying [EGNO] (5.27)–(5.28), where
  `S` is a unital algebra antihomomorphism. Quasi-Hopf means that `S` is
  bijective. Finite-dimensionality permits proving this bijectivity from
  the existence of a quasi-antipode; it is not assumed for arbitrary size.
- A normalized twist is a unit `J ∈ H⊗H` with both counit images one.
  Use `Δᴶ(h)=J⁻¹Δ(h)J` and
  `Φᴶ=(1⊗J)⁻¹(id⊗Δ)(J)⁻¹ Φ (Δ⊗id)(J)(J⊗1)`.
  Kassel's gauge element `F` is `J⁻¹` in this convention.
- The term cocycle is qualified by its carrier: scalar group 2-cocycle,
  group 3-cocycle, Drinfeld tensor twist, or convolution Hopf 2-cocycle.
  No construction is inferred just from the shared word twisting.

## Layer 0: quasi-bialgebras and their modules

### 0.1 Algebraic structures and morphisms

Define the quasi-bialgebra structure with the displayed equations, its
morphisms and isomorphisms, identity/composition, and transport along
algebra isomorphisms. Prove the other two normalizations of `Φ` from the
axioms, and develop tensor-leg permutation/reassociation lemmas used
by the pentagon and hexagons. Ordinary bialgebras embed through `Φ=1`;
prove the comparison of their structure and morphisms. A coassociative
coproduct alone does not imply `Φ=1`. *Needs:* Mathlib's tensor-algebra
maps and bialgebra carriers. Source: [EGNO] Definition 5.12.5;
[Kassel] §XV.1, specialized to normalized unitors.

### 0.2 The representation category

Construct tensor products of left modules through `Δ`, the counit unit,
the associator through `Φ`, and their inverse maps. Prove linearity,
naturality, pentagon and triangle, and compare `Φ=1` with the existing
bialgebra module category. Restrict to finite-dimensional modules and
prove the category is finite abelian when `H` is finite-dimensional.
The underlying vector-space forgetful functor is exact and faithful;
its canonical tensor comparison is a quasi-tensor comparison, not
necessarily a coherent strong-monoidal structure. *Needs:* 0.1,
existing module categories and finite algebra models.
Source: [EGNO] §5.12; [Kassel] Proposition XV.1.2.

## Layer 1: quasi-antipodes and duals

### 1.1 Quasi-antipode API

Express `S` as an algebra map to the opposite algebra, and state the
two action identities and two associator identities of [EGNO]
(5.27)–(5.28) using tensor contractions. Prove transport, compatibility
with the ordinary antipode at `Φ=1, α=β=1`, and change of quasi-antipode
by a unit `t`: `S'(h)=tS(h)t⁻¹`, `α'=tα`, `β'=βt⁻¹`.
Prove uniqueness of that change and its composition law. Do not
require `α` or `β` to be invertible. *Needs:* 0.1 and ordinary antipode
comparisons. Source: [EGNO] Definition 5.13.2 and Exercise 5.13.4;
[Kassel] §XV.5.

### 1.2 Rigid finite representations

For the left dual of a finite module, the action on `V*` is
`(h f)(v)=f(S(h)v)`, evaluation is `f⊗v ↦ f(αv)`, and coevaluation
is `1 ↦ Σ βv_i⊗v_i*`. Prove these maps are module maps, are
basis-independent and satisfy the duality identities with the module
associator. With bijective `S`, construct the other dual, naturality,
and the comparison after a change of quasi-antipode. Prove that a
finite-dimensional quasi-bialgebra with a quasi-antipode has bijective
`S` by the finite-category duality argument; supply its actual
finite-category assumptions. *Needs:* 0.2, 1.1 and
FiniteTensorAndExactModuleCategories Layer 0. Source: [EGNO]
§5.13, Remark 5.13.3 and the finite duality results of §4.2.

## Layer 2: twisting and gauge equivalence

### 2.1 Arbitrary normalized twists

Prove the displayed twist formulas define a quasi-bialgebra, with a
quasi-antipode `Sᴶ=S`, `αᴶ=Σ S(a_i)αb_i`,
`βᴶ=Σ a'_iβS(b'_i)` for `J=Σ a_i⊗b_i`,
`J⁻¹=Σ a'_i⊗b'_i`. Define composition and inverse twisting and
give their structure comparisons. Construct the identity-on-underlying-
modules monoidal equivalence `Rep(Hᴶ) ≃ Rep(H)`. For its forward
functor, the tensor comparison `F(V)⊗_H F(W) → F(V⊗_{Hᴶ}W)`
is the action of `J⁻¹`; its inverse from the twisted tensor action
to the original action is the action of `J`. Prove unit, associator and dual compatibility,
and compare gauge-equivalent twists through natural isomorphisms.
*Needs:* Layers 0–1. Source: [EGNO] Definition 5.12.6 and §5.13;
[Kassel] §XV.3 with `F=J⁻¹`.

### 2.2 Twists preserving ordinary Hopf algebras

When `Φ=1`, prove `Φᴶ=1` exactly when
`(id⊗Δ)(J)(1⊗J)=(Δ⊗id)(J)(J⊗1)`.
For such a twist define `Q=Σ S(a_i)b_i`, prove its inverse is
`Σ a'_i S(b'_i)` and obtain the ordinary antipode
`Sᴶ(h)=Q⁻¹S(h)Q`. Compare the resulting ordinary Hopf module
equivalence with 2.1. State gauge equivalence explicitly as
`J₂=Δ(t)J₁(t⁻¹⊗t⁻¹)` for a counit-normalized unit `t`.
The classification of fibre functors obtained from these twists
is consumed from NonsymmetricTannakaReconstruction, not repeated.
*Needs:* 2.1. Source: [EGNO] §5.14.

### 2.3 Convolution cocycles versus tensor twists

For a Hopf convolution 2-cocycle `σ : H⊗H → k`, consume the
multiplication deformation of NonsymmetricTannakaReconstruction §4.2,
`h ⋆ g=σ(h₁,g₁)h₂g₂σ⁻¹(h₃,g₃)` with its unit and Hopf
structure. Give the finite-dual dictionary with tensor twists,
including the inversion required by the chosen `J` convention.
For `H=kG` the two scalar factors cancel on grouplike basis elements;
this operation is not the twisted group-algebra multiplication
`u_g u_h=α(g,h)u_gh`. Consume the latter from InductionRestriction
and prove this distinction as a comparison. *Needs:* 2.2, finite
duality and the cocycle equations. Source: [EGNO] Remark 8.3.24;
NonsymmetricTannakaReconstruction §4.2.

## Layer 3: quasi-R-matrices and braidings

### 3.1 The quasi-hexagon equations

Define a quasi-R-matrix as a unit `R∈H⊗H` satisfying
`Δᵒᵖ(h)=RΔ(h)R⁻¹` and the equations

`(id⊗Δ)R=Φ₂₃₁⁻¹R₁₃Φ₂₁₃R₁₂Φ₁₂₃⁻¹`,

`(Δ⊗id)R=Φ₃₁₂R₁₃Φ₁₃₂⁻¹R₂₃Φ₁₂₃`.

Use [Kassel] Proposition XV.2.2's tensor-permutation convention for
the subscripts, with explicit permutation maps in the API. Prove
`τ∘R` is a braiding on the representation category with its `Φ`
associator. Recover `R` from the regular module as in the ordinary
case; on finite modules this recovery requires finite-dimensional `H`.
Prove the correspondence and the triangular/symmetric criterion
`R₂₁R=1`. At `Φ=1`, recover exactly HopfBraidingAndDoubles Layer 1.
*Needs:* 0.2 and tensor-leg maps. Source: [Kassel] §XV.2.

### 3.2 Braided twisting

Under 2.1 use `Rᴶ=(J₂₁)⁻¹RJ`. Prove the quasi-hexagons,
triangularity preservation and that the module equivalence is braided.
Include composition, isomorphism transport and the ordinary Hopf
specialization. Derive the quasi-Yang–Baxter identity from the
hexagons and compare braid-group actions with the categorical
ones; do not impose the ordinary Yang–Baxter equation on a
quasi-R-matrix with nontrivial associator. *Needs:* 2.1, 3.1.
Source: [Kassel] §§XV.2–XV.4.

## Layer 4: group-cohomological examples and twisted doubles

### 4.1 Twisted function algebras

For finite `G` and a normalized scalar `ω∈Z³(G,k×)`, construct
`k^G_ω` with the usual function-algebra multiplication and
coproduct, `Φ=Σ ω(g,h,l)p_g⊗p_h⊗p_l`,
`α=Σ ω(g,g⁻¹,g)⁻¹p_g`, `β=1` and the inversion antipode.
Prove all quasi-antipode identities and identify its finite modules
with PivotalSpherical's `Vec_G^ω`. Compare cohomologous cocycles
by diagonal twists, with explicit coboundary convention. The
coproduct remains coassociative although `Φ` can be nontrivial.
*Needs:* Layers 0–2, finite group functions and normalized group
cochains. Source: [EGNO] Example 5.13.6 with its corrected `α`.

### 4.2 The twisted finite-group double

Compose the centre forgetful functor of `Vec_G^ω` with its
underlying graded-vector-space quasi-fibre functor, and use
TensorFibreFunctorsAndReconstruction to construct `D^ω(G)`.
Recover its quasi-R-matrix from the centre braiding. Give its
explicit function/group crossed presentation and compare the
cocycle, associator and antipode formulas with the reconstructed
model. Prove `dim D^ω(G)=|G|²` and a braided equivalence
`Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)`. Compare `ω=1` with
HopfBraidingAndDoubles' ordinary group double. This statement
does not require treating `kG` as the quasi-Hopf algebra of
`Vec_G^ω`. *Needs:* 3.1, 4.1, finite centre and quasi reconstruction.
Use [GM] §2 with N=1 for explicit crossed-product coordinates. Its
associator is the inverse of its cocycle parameter, so substitute ω⁻¹
to match 4.1. Its quasi-antipode normalization has α=1 and
β=Σ_g ω(g,g⁻¹,g)⁻¹p_g; compare to the normalization of 4.1
by the unit t=Σ_g ω(g,g⁻¹,g)⁻¹p_g using 1.1, including conjugation
of S. For centre braidings apply the explicit half-braiding inversion
and R₂₁⁻¹ comparison of HopfBraidingAndDoubles; do not identify
coordinate R-matrices before this comparison.
Source: [DPR], [GM] §2; [EGNO] Example 8.5.4 with its corrections.

## Worked examples

- A nontrivial associator on `k^G` is compatible with a coassociative
  coproduct; these are different conditions.
- A nontrivial scalar group 2-cocycle yields an associative twisted
  group algebra, but the grouplike coproduct on its basis is not
  multiplicative in general.
- The two cocycle sectors tensor by `(α,β) ↦ αβ`. Fixed-`α`
  projective representations are not automatically a tensor category.
- For `G=C₂` in characteristic different from two, the scalar
  3-cocycle with `ω(g,g,g)=-1` yields a nontrivial associator and
  corrected quasi-antipode scalar `α_g=-1`. A coherent ordinary
  fibre functor exists only if that 3-class is trivial.
- At `Φ=1` and an ordinary Hopf twist, the construction agrees
  with the ordinary antipode and R-matrix formulas of Layer 2.

## Scope and ownership

This roadmap owns quasi-bialgebras/quasi-Hopf algebras, their module
and twisting APIs, quasi-R-matrices and finite-group twisted doubles.
TensorFibreFunctorsAndReconstruction owns reconstruction and the
existence/uniqueness assertions for quasi-fibre functors. Ordinary
coend/Hopf reconstruction and the general convolution-cocycle
construction belong to NonsymmetricTannakaReconstruction; 2.3
adds the comparison with tensor twists and twisted group algebras.
Weak Hopf algebras, their separable bases and weak reconstruction
belong to TensorFibreFunctorsAndReconstruction. Formal Drinfeld
associators, KZ equations and h-adic deformation are outside this
algebraic roadmap. Generic quantum-group representation braidings
belong to QuantumGroupsAtRootsOfUnity, with model/coefficients
comparisons in GenericQuantumGroupTensorCategories.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Reuse tensor products, opposite algebras, `ModuleCat`, finite modules,
monoidal functors, rigid/braided categories, finite group cohomology,
and the existing Hopf/module and finite-dual carriers. Supply new
quasi structures on these carriers, not substitute copies of modules.

### From HopfBraidingAndDoubles

Layer 1 supplies the ordinary R-matrix/representation dictionary;
the quasi structure here specializes to precisely that convention.
Layer 3 supplies the ordinary `D(kG)` comparison of 4.2.

### From InductionRestriction

Layer 7 supplies projective representations, normalized scalar
2-cocycles, their Schur classes and twisted group-algebra modules.
The comparisons in 2.3 do not redefine or reclassify them.

### From PivotalSpherical and PresentationsOfMonoidalCategories

The pointed graded categories and their scalar associators supply
the category side of 4.1, including monoidal equivalence under
coboundary change. Here the new target is their quasi-Hopf model.

### From NonsymmetricTannakaReconstruction

Section 4.2 supplies ordinary fibre-functor twisting and Hopf
convolution cocycles. Its ordinary Hopf reconstruction is not
restated here; quasi-fibre functors and quasi-Hopf algebras are
distinct structures supplied to TensorFibreFunctorsAndReconstruction.

### From TensorFibreFunctorsAndReconstruction and TensorMoritaAndCentres

Quasi-fibre reconstruction supplies the finite quasi-Hopf model
of the centre in 4.2; the finite centre supplier proves its
finiteness and exact forgetful functor. Neither supplier uses
the twisted double to establish reconstruction or finiteness.

## References

- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
  AMS, 2015, §§5.12–5.14 and 8.3, Example 8.5.4, with the authors'
  corrections dated November 8, 2026.
- C. Kassel, *Quantum Groups*, Springer, 1995, Chapter XV.
- [DPR] R. Dijkgraaf, V. Pasquier and P. Roche, *Quasi Hopf algebras,
  group cohomology and orbifold models*, Nuclear Physics B Proceedings
  Supplements 18B (1990), 60–72.
- [GM] C. Goff, G. Mason, *Generalized Twisted Quantum Doubles and
  the McKay Correspondence*, arXiv:0912.0300, §2 with N=1 for the
  explicit multiplication, coproduct, associator and quasi-antipode.
