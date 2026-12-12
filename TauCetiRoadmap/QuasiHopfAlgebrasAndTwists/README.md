# Roadmap: quasi-Hopf algebras, twists and braided representations

**Summary.** A quasi-Hopf algebra has an associative multiplication, but its
coproduct is associative only up to an invertible associator. Its finite
representations form a tensor category with that associator. This roadmap
builds the algebraic structures, their representation categories and gauge
transformations, then develops quasitriangular quasi-Hopf algebras and their
braided representations. Twisted function algebras and finite-group doubles
provide concrete examples of how group cohomology changes associativity.
For finite `G` and normalized `ω∈Z³(G,k×)`, construct a double of
dimension `|G|²` with `Rep_fd(D^ω(G))≃Z(Vec_G^ω)` as braided
categories. A normalized twist `J` gives a monoidal equivalence
`Rep(Hᴶ)≃Rep(H)` that is the identity on underlying modules.

HopfBraidingAndDoubles supplies the ordinary R-matrix convention;
PivotalSpherical supplies the pointed categories of graded vector spaces.
TensorFibreFunctorsAndReconstruction consumes the algebraic theory to
reconstruct finite categories with quasi-fibre functors. Its later
reconstruction comparison consumes the explicit twisted double here. InductionRestriction supplies
projective representations and twisted group algebras, which are compared
with these constructions rather than redefined. Layers 0–1 give
quasi-bialgebras, antipodes and modules; Layer 2 gives gauge transformations;
Layers 3–4 give braidings and finite-group examples.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources.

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

The native `QuasiData` and `IsQuasiBialgebra` state the associator
data and full normalized laws in `H⊗(H⊗H)`.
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
`S`. Own the required one-sided-rigidity theorem here: a finite linear
abelian ring category with simple unit and left duals has right duals
([EGNO] Proposition 4.2.10 over an algebraically closed field). Apply it
to the finite module category, then use the right-dual module identities
to prove antipode bijectivity. Over an arbitrary field use algebraic
closure, finite-dimensional scalar extension of the quasi-antipode data,
and descent of the nonzero determinant of `S`. This proof does not use
finite-tensor FP theory before rigidity has been established. *Needs:* 0.2, 1.1 and
FiniteTensorAndExactModuleCategories §0.1 for finite algebra models;
the one-sided-rigidity input and base-change proof are owned here. Source: [EGNO]
§5.13, Remark 5.13.3 and Proposition 4.2.10. The one-sided-rigidity
lemma and its base-change/descent refinement are targets of this section.

## Layer 2: twisting and gauge equivalence

### 2.1 Arbitrary normalized twists

The native `IsNormalizedTwist`, `twistedAssociator` and
`normalized_twist` specify the normalization, ordered associator
formula and normalized-twist target.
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
[Kassel] Proposition XV.3.2, Lemma XV.3.4 and Theorem XV.3.5
(printed pp. 373–376), with `F=J⁻¹`. Kassel’s functor from Rep(H) to
Rep(Hᴶ) has tensorator `F⁻¹=J`; the forward functor fixed here is its
inverse and has tensorator `J⁻¹`. The quasi-antipode formulas are
[Kassel] Exercise XV.6.4 (printed p. 381), under the same substitution;
this exercise supplies the formulas, whose proof is a target here.

### 2.2 Twists preserving ordinary Hopf algebras

When `Φ=1`, prove `Φᴶ=1` exactly when
`(id⊗Δ)(J)(1⊗J)=(Δ⊗id)(J)(J⊗1)`.
The native `twistedAssociator_eq_one_iff` pins this factor order by
cancellation of units; it uses no quasi-bialgebra axioms and does
not itself prove the twist-construction theorem of 2.1.
For such a twist define `Q=Σ S(a_i)b_i`, prove its inverse is
`Σ a'_i S(b'_i)` and obtain the ordinary antipode
`Sᴶ(h)=Q⁻¹S(h)Q`. Compare the resulting ordinary Hopf module
equivalence with 2.1. State gauge equivalence explicitly as
`J₂=Δ(t)J₁(t⁻¹⊗t⁻¹)` for a counit-normalized unit `t`.
The classification of fibre functors obtained from these twists
is consumed from NonsymmetricTannakaReconstruction, not repeated.
For finite-dimensional H, the coherent fibre-functor classification
is transported through the finite-dual comparison of 2.3 from
NonsymmetricTannakaReconstruction §4.2. It is a conclusion of 2.3,
not a prerequisite of the algebraic 2.2 cocycle criterion.
*Needs:* 2.1. Source: [EGNO] §5.14; [Kassel] Exercise XV.6.1
(printed p. 381), with `F=J⁻¹` and its conjugating element `x=Q⁻¹`.


**Exact ordinary gauge comparison.** On the existing Hopf and module
carriers, let `J₁` be a normalized ordinary tensor 2-cocycle, let `t`
be a unit with `ε(t)=1`, and put `J₂=Δ(t)J₁(t⁻¹⊗t⁻¹)`.
Prove normalization and the cocycle identity for `J₂`: its two sides
reduce respectively to
`Δ²(t)(id⊗Δ)(J₁)(1⊗J₁)(t⁻¹⊗t⁻¹⊗t⁻¹)` and
`Δ²(t)(Δ⊗id)(J₁)(J₁⊗1)(t⁻¹⊗t⁻¹⊗t⁻¹)`.
Use this identity and the explicit associator cancellation above to
obtain `Φᴶ₂=1`; coassociativity alone is insufficient.

Construct the Hopf isomorphism `f:Hᴶ₂→Hᴶ₁`, `f(h)=t⁻¹ht`,
with inverse `Ad(t)`. Prove its coproduct and counit equations and
antipode compatibility by uniqueness of the ordinary antipode.
For an `Hᴶ₁`-module with action `π`, pullback along `f` gives
`L:Rep(Hᴶ₁)→Rep(Hᴶ₂)` on the same vector spaces, with action
`π(f(h))` and identity tensor comparison. If
`Fᵢ:Rep(Hᴶᵢ)→Rep(H)` denotes 2.1's forward equivalence, construct
`η:F₂L⇒F₁` with component `π(t)` and inverse `π(t⁻¹)`.
Its source tensorator acts by
`(f⊗f)(J₂⁻¹)=J₁⁻¹Δ(t⁻¹)(t⊗t)`.
The component on the source tensor object acts by `Δᴶ₁(t)`, giving
the exact monoidality equation
`Δᴶ₁(t)(f⊗f)(J₂⁻¹)=J₁⁻¹(t⊗t)`.
Prove naturality, unit and inverse diagrams; the forgetful comparison
retains `π(t)` and is not generally the identity.

For a second gauge unit `u`, the combined parameter is `ut`:
`J₃=Δ(u)J₂(u⁻¹⊗u⁻¹)=Δ(ut)J₁((ut)⁻¹⊗(ut)⁻¹)`.
The Hopf maps compose to `Ad((ut)⁻¹)`. The second natural
component, evaluated on `L(V)`, is `π(t⁻¹ut)`; composing with
`π(t)` gives `π(ut)`. Prove these composition diagrams and the
inverse-gauge comparison. Noncommuting grouplikes in `k[S₃]` with
`J₁=1` provide an order/direction control: all displayed twists may
be trivial while the inner-module comparisons remain nontrivial.
These targets require no finite-dimensionality or semisimplicity
of `H`; they refine 2.1–2.2's existing gauge comparison and do not
introduce another classification or reconstruction owner.

With an actual original ordinary R-matrix, 3.2's convention gives
`Rᴶ₂=(t⊗t)Rᴶ₁(t⁻¹⊗t⁻¹)` and `(f⊗f)(Rᴶ₂)=Rᴶ₁`.
Prove that `L` and `η` respect the specified braidings. If an actual
ordinary ribbon element `v₁` of `(Hᴶ₁,Rᴶ₁)` is supplied, transport
it through `f` to `v₂=f⁻¹(v₁)=tv₁t⁻¹=v₁`, using centrality.
Transport all ribbon axioms and the pivot `g₂=tg₁t⁻¹`. On finite
modules, with the required bijective-antipode and rigid-category
suppliers, compare the actual dual maps and the twist `v⁻¹`.
Where `Fᵢ` have matching ribbon structures, require the corresponding
ribbon compatibility of `η`, and only then transfer categorical
traces and link evaluations. No ribbon existence follows merely
from an R-matrix; no arbitrary quasi-Hopf ribbon definition or raw
matrix-trace identity without its matched pivot is asserted.
Source: direct two-twist cancellation on the conventions of 2.1–2.2
and [Kassel] XV.3.4–XV.3.9, pp.375–376; the ordinary antipode
formula remains the exercise target specified above. The ordinary
R/ribbon dictionary is consumed from HopfBraidingAndDoubles.
All new native maps and coherence diagrams remain unimplemented
and unverified by Lean; this is their exact acceptance contract.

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

## Layer 3: R-matrices of quasi-bialgebras and braidings

### 3.1 The quasi-hexagon equations

Here quasi-R-matrix means the universal R-matrix of a quasitriangular
quasi-bialgebra. It is distinct from the quasi-R-matrix `Θ` of
QuantumGroupsAtRootsOfUnity §2.1 (Lusztig’s, up to inversion).
Define this R-matrix as a unit `R∈H⊗H` satisfying
`Δᵒᵖ(h)=RΔ(h)R⁻¹` and the equations

`(id⊗Δ)R=Φ₂₃₁⁻¹R₁₃Φ₂₁₃R₁₂Φ₁₂₃⁻¹`,

`(Δ⊗id)R=Φ₃₁₂R₁₃Φ₁₃₂⁻¹R₂₃Φ₁₂₃`.

For `Φ=Σ a⊗b⊗c`, the subscript records the destination of each
original leg: `Φ₂₃₁=Σ c⊗a⊗b` and `Φ₃₁₂=Σ b⊗c⊗a`;
`Φ₂₁₃=Σ b⊗a⊗c` and `Φ₁₃₂=Σ a⊗c⊗b`. Express these with
explicit permutation maps and derive the displayed identities from
the module associator and `c=τ∘R`. Compare with [Kassel]
Proposition XV.2.2, equations (2.1)–(2.3), pp. 371–372. Prove
`τ∘R` is a braiding on the representation category with its `Φ`
associator. Recover `R` from the regular module as in the ordinary
case; on finite modules this recovery requires finite-dimensional `H`.
Prove the correspondence and the triangular/symmetric criterion
`R₂₁R=1`. At `Φ=1`, recover exactly HopfBraidingAndDoubles Layer 1.
*Needs:* 0.2, tensor-leg maps and HopfBraidingAndDoubles §§1.1–1.2
for the ordinary specialization and regular-module recovery.
Source: [Kassel] §XV.2.

### 3.2 Braided twisting

Under 2.1 use `Rᴶ=(J₂₁)⁻¹RJ`. Prove the quasi-hexagons,
triangularity preservation and that the module equivalence is braided.
Include composition, isomorphism transport and the ordinary Hopf
specialization. Derive the quasi-Yang–Baxter identity from the
hexagons and compare braid-group actions with the categorical
ones; do not impose the ordinary Yang–Baxter equation on a
quasi-R-matrix with nontrivial associator. *Needs:* 2.1, 3.1.
Source: [Kassel] §§XV.2–XV.4; in particular, equation (3.9),
Proposition XV.3.6, Lemma XV.3.7 and Theorem XV.3.9
(printed p. 376) give the braided twist and equivalence.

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
*Needs:* Layers 0–2, finite group functions, normalized group
cochains and PivotalSpherical §8.1, including cohomologous-cocycle
comparisons. Source: [EGNO] Example 5.13.6 with its corrected `α`: the
[authors’ corrections](https://math.mit.edu/~etingof/EGNOcorr.pdf),
dated November 8, 2026, entry for printed p.114, Example 5.13.6.

### 4.2 The twisted finite-group double

The original twisted-double model is due to [DPR]; the explicit formulas
and centre equivalence used here are sourced to [GM] and [Majid].

Construct `D^ω(G)` directly as the function/group cocycle crossed
presentation of [GM] §2 with `N=1`. Prove the multiplication, coproduct,
associator and quasi-antipode identities from the scalar 3-cocycle, and
`dim D^ω(G)=|G|²`. Give its modules as graded vector spaces with
cocycle-conjugation action, and prove the half-braiding dictionary directly
on homogeneous vectors as in [Majid] §2, Proposition 3.2 and Proposition
3.3. This proves `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` without assuming a
finite-centre reconstruction theorem. Recover and compare the quasi-R
structure from these explicit maps, with the half-braiding inversion and
`R₂₁⁻¹` adapter of HopfBraidingAndDoubles.

[GM]'s associator is the inverse of its cocycle parameter; substitute
`ω⁻¹` throughout its formulas to match 4.1. After this substitution its
normalization is `α=1`, `β=Σ_g ω(g,g⁻¹,g)⁻¹p_g`. Compare with 4.1
by `t=Σ_g ω(g,g⁻¹,g)⁻¹p_g`, including conjugation of `S`.
[Majid]'s right-action/opposite-group presentation must be transported
explicitly; matching the symbol `D^ω` is not a convention proof.
[Kassel] §XV.5, equations (5.3)–(5.7) (printed p. 380), independently
gives the twisted-double multiplication, coproduct, quasi-antipode and R
with associator equal to the inverse of its cocycle parameter. Substitute
`ω⁻¹` there as well. This formula source does not replace the direct
[Majid] centre-equivalence proof.
The later reconstructed-model comparison is owned by TensorFibreFunctorsAndReconstruction §2.3,
not used here. Compare `ω=1` with the ordinary group double.
*Needs:* 3.1, 4.1, HopfBraidingAndDoubles §§1.2, 3.1–3.2 and
normalized group cochains. Source: [GM] §2; [Majid] Propositions 3.2–3.3.
[EGNO] Example 8.5.4 treats only the untwisted double and is not a proof
of this twisted centre comparison.

## Worked examples

- A nontrivial associator on `k^G` is compatible with a coassociative
  coproduct; these are different conditions.
- A nontrivial scalar group 2-cocycle yields an associative twisted
  group algebra, but the grouplike coproduct on its basis is not
  multiplicative in general.
- The two cocycle sectors tensor by `(σ,τ) ↦ στ`. Fixed-`σ`
  projective representations are not automatically a tensor category.
- For `G=C₂` in characteristic different from two, the scalar
  3-cocycle with `ω(g,g,g)=-1` yields a nontrivial associator and
  corrected quasi-antipode scalar `α_g=-1`. A coherent ordinary
  fibre functor exists only if that 3-class is trivial.
- Over ℂ let `ζ=exp(2πi/3)` and on `C₃` use
  `ω(a,b,c)=ζ^(a floor((b+c)/3))`, with representatives 0,1,2.
  Then `ω(1,2,1)=ζ` and the coefficient `α₁=ζ⁻¹`; this
  distinguishes the corrected inverse from the uninverted coefficient.
- At `Φ=1` and an ordinary Hopf twist, the construction agrees
  with the ordinary antipode and R-matrix formulas of 2.1–2.2 and the braided twist of 3.2.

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

### From FiniteTensorAndExactModuleCategories

Section 0.1 supplies finite algebra models and projective covers over
an algebraically closed field. Section 1.2 here uses it only after
extension to the algebraic closure; the one-sided-rigidity lemma and
antipode determinant descent are proved here.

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


## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
  AMS, 2015, §§5.12–5.14 and 8.3, Example 8.5.4, with the authors'
  [corrections](https://math.mit.edu/~etingof/EGNOcorr.pdf) dated
  November 8, 2026; entry for printed p.114, Example 5.13.6.
- C. Kassel, *Quantum Groups*, Springer, 1995, Chapter XV.
- [DPR] R. Dijkgraaf, V. Pasquier and P. Roche, *Quasi Hopf algebras,
  group cohomology and orbifold models*, Nuclear Physics B Proceedings
  Supplements 18B (1990), 60–72.
- [GM] C. Goff, G. Mason, *Generalized Twisted Quantum Doubles and
  the McKay Correspondence*, arXiv:0912.0300, §2 with N=1 for the
  explicit multiplication, coproduct, associator and quasi-antipode.

- [Majid] S. Majid, *Quantum double for quasi-Hopf algebras*,
  arXiv:q-alg/9701002v2, §2 and Propositions 3.2–3.3. The finite-group
  proof in Proposition 3.3 is direct, unlike general reconstruction.
