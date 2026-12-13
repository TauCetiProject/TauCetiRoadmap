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
Section 4.3 constructs the modular S/T pair on the complete projective
simple family of the twisted double; §4.4 proves finiteness of pairs
(G,[α]) with a bounded number of such simples, up to the stated group
isomorphism and cohomology equivalences.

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

The Tau Ceti `QuasiData` and `IsQuasiBialgebra` state the associator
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
`S`. This section owns the one-sided-rigidity theorem: a finite linear
abelian ring category with simple unit and left duals has right duals
([EGNO] Proposition 4.2.10 over an algebraically closed field). Apply
essential surjectivity of left dualization to the regular module to
prove `ker S=0`, then use finite-dimensionality. Over an arbitrary
field, extend all quasi-antipode data to an algebraic closure and descend
the nonzero determinant of `S`. This route does not assume a right-dual
formula for `S⁻¹` or use finite-tensor FP theory before rigidity.

**Pre-rigidity Grothendieck ring and positive characters.** Start with
a locally finite k-linear abelian category, bilinear biexact monoidal
tensor, simple unit with `End(1)=k`, and a left dual for every object.
Retain the finite-category hypotheses: a finite-dimensional algebra
model, finitely many simple classes, finite length and Hom spaces, and
projective covers. The required ring is a finite-rank transitive unital
ℤ₊-ring; no based-ring involution, simple-dual permutation or categorical
rigidity is assumed at this stage.

Construct the simple-class ℤ-basis of `Gr(C)`. Its structure constants
are the **nonnegative** Jordan–Hölder multiplicities in [EGNO] (4.7);
Lemma 4.5.1 proves associativity using biexactness and the associator.
Proposition 4.5.4 uses only left duals to obtain transitivity: both
`X⊗X*` and `X*⊗X` have the unit as a composition factor, so
`X⊗X*⊗Z` and `Z⊗X*⊗X` have any simple `Z` as a composition factor.
Resolve the intervening objects into simple composition factors. The
resulting positive sums of structure constants do not make every
individual constant positive. In `Rep_fd(H)` the simple unit is the
one-dimensional counit module. Establish these ring properties before
using positive-character theory, even though their printed numbering
comes after Proposition 4.2.10.

Consume the existing declarations in
`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`:
`Module.Basis.ringHom_eq_of_nonneg`,
`Module.Basis.exists_ringHom_apply_pos`, and
`Module.Basis.existsUnique_ringHom_nonneg`. They supply the real
positive-character theory of a finite ℤ-basis with nonnegative structure
constants and the specified one-sided transitivity condition
`∀ j l, 0 < Σ_i b.repr (b j * b i) l`. The categorical consumer supplies
that basis, its coefficients and this transitivity hypothesis; it does
not reconstruct [EGNO] Propositions 3.3.6(3) and 3.3.13(1) here.
Uniqueness needs only transitivity and nonnegative character values;
existence additionally uses nonnegative constants and a nonempty basis.

Left dualization `D:Cᵒᵖ→C` is fully faithful, exact and reverses tensor
products, using [EGNO] Propositions 2.10.8 and 4.2.9 and Exercise
2.10.7(b). Tensor exactness is the assumption in Definition 4.2.3,
not an appeal to Proposition 4.2.1 for an already rigid category.
Construct the induced opposite-ring map and the corresponding
nonnegative unital character `FPdim ∘ [D]`; because the real target is
commutative, the opposite multiplication causes no new character theory.
The cited uniqueness theorem identifies this character with `FPdim`.
The actual Grothendieck-ring, dual-functor and FPdim-convention comparisons
remain targets.

The finite grouping by simple FP dimensions and full faithfulness give
the simple-dual permutation; a finite iterate of double dualization fixes
all simple classes. Use projective covers, equal finite lengths and
projective presentations/cokernels to prove essential surjectivity of
`D`, and hence obtain right duals. Prove the stated general
one-sided-rigidity theorem.

For finite-dimensional `H`, construct the actual left-dual module from
all quasi-antipode identities, with action `(h f)(v)=f(S(h)v)`. An element
`h∈ker S` acts as zero on every left dual. Essential surjectivity identifies
the regular left module with some `V*`; transport the action through that
module isomorphism. Thus `h` acts as zero on the regular module, and
evaluation at `1` gives `h=0`. Linear injectivity in finite dimension gives
bijectivity of `S`, without requiring `α` or `β` to be units.

For an arbitrary field, extend the complete quasi-algebra and antipode
data to an algebraic closure. Its finite algebra module category has
biexact tensor from the underlying vector spaces, so the preceding
algebraically closed argument applies. Prove that `S_kbar=1⊗S` and its
matrix determinant is the image of `det S`. Injectivity of the field
embedding then gives `det S≠0` over the original field. Tensor
reassociations, unit and inverse-associator maps, all quasi-antipode
identities, the actual regular-module comparison and determinant descent
remain required; no equivalence between all original-field and all
algebraic-closure module categories is asserted.

*Needs:* 0.2, 1.1; FiniteTensorAndExactModuleCategories §0.1 for finite
algebra models; the three positive-character declarations above; the
actual simple-class basis, nonnegative multiplicities and transitivity;
left-dual coherence, finite projective-cover comparisons, scalar extension
and determinant descent. Sources: [EGNO] Definition 4.2.3, Propositions
2.10.8, 4.2.9–4.2.10 and 4.5.4, Lemmas 4.2.11 and 4.5.1, Exercise
2.10.7(b), §5.13 and Remark 5.13.3 (printed pp. 67–68 for the one-sided
proof). The one-sided theorem and its base-change/descent refinement are
targets here; ordinary/quasi twists, R/gauge comparisons and the later
finite-group/projective/DLN comparisons are targets of their specified sections.


## Layer 2: twisting and gauge equivalence

### 2.1 Arbitrary normalized twists

The Tau Ceti `IsNormalizedTwist`, `twistedAssociator` and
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
The Tau Ceti `twistedAssociator_eq_one_iff` pins this factor order by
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
modules, with §1.2's bijective-antipode and rigid-module structures,
compare the actual dual maps and the twist `v⁻¹`.
Where `Fᵢ` have matching ribbon structures, require the corresponding
ribbon compatibility of `η`, and only then transfer categorical
traces and link evaluations. No ribbon existence follows merely
from an R-matrix; no arbitrary quasi-Hopf ribbon definition or raw
matrix-trace identity without its matched pivot is asserted.
Source: direct two-twist cancellation on the conventions of 2.1–2.2
and [Kassel] XV.3.4–XV.3.9, pp. 375–376; the ordinary antipode
formula remains the exercise target specified above. The ordinary
R/ribbon dictionary is consumed from HopfBraidingAndDoubles §§1.1 and 2.2.
The comparison includes the actual dual, pivot, ribbon and coherence maps.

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
presentation of [GM] §2 with `N=1`, with the following cocycle-to-multiplication formula over the same field k.
Put α=ω⁻¹ and, with values in k×, define

`b_a(h,g)=α(a,h,g)α(h,h⁻¹ah,g)⁻¹α(h,g,(hg)⁻¹ahg)`.

Prove normalization and
`b_x(g,h)b_x(gh,l)=b_x(g,hl)b_(g⁻¹xg)(h,l)` directly from the
normalized scalar 3-cocycle. This is the transgression used for the
multiplication; §4.3 specializes these same formulas to U(1) over ℂ.
The literal [GM] θ denominator is not used for nonabelian groups. Prove the multiplication, coproduct,
associator and quasi-antipode identities from the scalar 3-cocycle, and
`dim D^ω(G)=|G|²`. Give its modules as graded vector spaces with
cocycle-conjugation action, and prove the half-braiding dictionary directly
on homogeneous vectors as in [Majid] §2, Proposition 3.2 and Proposition
3.3. This proves `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` without assuming a
finite-centre reconstruction theorem. Recover and compare the quasi-R
structure from these explicit maps, with the half-braiding inversion and
`R₂₁⁻¹` comparison of HopfBraidingAndDoubles.

[GM]'s associator is the inverse of its cocycle parameter; substitute
`ω⁻¹` throughout its formulas to match 4.1. After this substitution its
normalization is `α_S=1`, `β_S=Σ_g ω(g,g⁻¹,g)⁻¹p_g`. Here (α_S,β_S) are the quasi-antipode elements, distinct from the cocycle parameter α. Compare with 4.1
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

### 4.3 Complete projective simples and twisted modular matrices

Specialize this example to finite G over ℂ and normalized ω:G³→U(1).
Put α=ω⁻¹, matching 4.2's positive associator with the source parameter.
Use §4.2's same b_a formula and twisted cocycle identity, as in
[CGR] (5.15), printed p. 24. On C_G(a) it is a normalized group
2-cocycle. Use InductionRestriction §§7.2–7.4's projective
representations and actual twisted group algebra, not a new factor-set API.
The literal θ denominator in [GM] §2, printed p. 3 is α(x,g,y^g), with
z^h=h⁻¹zh. Use the matched α(x,g^x,y) denominator in the explicit CGR
formula instead. A normalized S₃ 3-coboundary gives −1 versus 1 in the
printed associativity identity; prove the corrected full structure maps
and retain the existing coproduct, antipode, R-matrix and centre comparisons.

Choose a per conjugacy class and t_x with x=t_x a t_x⁻¹. Put
`y=g⁻¹xg`, `c=t_x⁻¹g t_y`, `u(x,g)=b_x(g,t_y)/b_x(t_x,c)`.
For `e(x,g)e(y,h)=[x=gyg⁻¹]b_x(g,h)e(x,gh)`, prove the unital block
isomorphism `D^ω(G)≃∏_a Mat_(K_a)(ℂ_(b_a)[C_G(a)])` by
`e(x,g)↦u(x,g)E_(x,y)⊗v_c`. The inverse uses
`u(x,t_x c t_y⁻¹)⁻¹e(x,t_x c t_y⁻¹)`. Check both directions and the
composable-arrow identity `u(x,g)u(y,h)b_a(c,d)=b_x(g,h)u(x,gh)`.
Complete simple modules are `V_(a,ρ)=⊕_(x∈K_a)W_ρ`, with e(x,g) acting
from the y-fiber to the x-fiber by u(x,g)ρ(c). CGR Appendix (A.2) prints
the input coset as output; the actual induced action has the output
coset t_x, where g t_y=t_x c. Prove semisimplicity, completeness,
`dimV=|K_a|dimW` and `Σ_i(dimV_i)²=|G|²` using the same block maps.
Do not assume that a nontrivial projective cocycle has a trivial module.

For any normalized 2-cocycle b on H put
`η(t,a)=b(t,t⁻¹)/(b(t,a)b(ta,t⁻¹))`. Prove
`χ(tat⁻¹)=η(t,a)χ(a)`. The column sum at b-regular a and z=tat⁻¹ is
`Σ_χ conjχ(a)χ(z)=η(t,a)|C_H(a)|`; it is zero off K_a, and nonregular
columns vanish. Independence of t requires regularity. Consume
`FDRep.char_orthonormal` from `Mathlib/RepresentationTheory/Character.lean`
for ordinary finite-group irreducibles over an algebraically closed field
with invertible group order; over ℂ compare inverse characters with their
complex conjugates. It supplies row orthogonality, not the projective
column relation. This section proves the phase-preserving projective
column formula from the complete twisted modules or their finite central
extension, together with the required character/central-character comparisons. The
phase-free literal CGR (5.12) fails: a coboundary S₃ control has sum −2
instead of 2 on conjugate transpositions. Row orthogonality is retained.

For xy=yx identify `F_i(x,y)=Tr(y|V_i[x])` on these actual modules,
including `F_i(x,y)=u(x,y)χ_i(t_x⁻¹y t_x)` and zero off K_a. Prove the
phase-equivariance law
`F(h⁻¹xh,h⁻¹yh)=b_x(h,h⁻¹yh)/b_x(y,h)·F(x,y)`.
The complete projective characters give an orthonormal basis of precisely
this finite function space for `(1/|G|)Σ_Comm F·conjK`; singular orbits
have stabilizer constraints. The actual operators are
`σF(x,y)=conj(b_y(x,x⁻¹))F(y,x⁻¹)` and
`τF(x,y)=b_x(x,y)F(x,xy)`. Prove stability, exact matrix coefficients,
unitarity, S⁴=1 and (ST)³=S²; compare S with CGR (5.23) and
`T_i=χ_i(a)/χ_i(1)`, with T_00=1. Compare the same matrices with the
inverse Hopf-link trace divided by |G| and the actual twist, preserving
quasi-antipode gauge, spherical traces and duals. No pivot equal to 1 is imported
from the ordinary double. For the congruence and Galois comparison, match [DLN]'s dual-on-i
S and positive twist to this actual centre category. Prove that
Δ=|G| is the positive square root of its global dimension, that
τ±=|G| for its canonical spherical structure, and that the S/T pair
is the specified modular representation. These are this section's
actual-category and normalization targets. Conditional on the general
modular-category theorem [DLN] Theorem II(i)–(iv), deduce
Γ(ord T)⊆kerρ and its signed-permutation/Galois laws on these same
labels. That general theorem is an explicit independent input outside
this roadmap. The conclusion here requires that theorem itself. This section owns the specialization and
trace/model comparison. Neither finite-order generators nor a finite
image supplies congruence.

More precisely, the independent theorem input is for a modular category
A over an algebraically closed characteristic-zero field and an actual
modular representation ρ:SL₂(ℤ)→GL_I(k) on its simple labels. Writing
s=ρ(S), t=ρ(T), n=ord(t) and N=FSexp(A), the Frobenius–Schur exponent (order of its category twist), it gives:
kerρ has congruence level n with N|n|12N; ρ is defined over ℚ(ζ_n);
G_σ=σ(s)s⁻¹ is signed-permutation and
σ²(ρ(γ))=G_σρ(γ)G_σ⁻¹ for all γ; and, for a invertible modulo n
with inverse b, G_(σ_a)=t^a s t^b s t^a s⁻¹. The preceding category
and normalization comparisons identify this input with the same
weighted S/T pair, not merely an abstract representation with equal rank.

For α valued in μ_s, s≥1 and e=exp(G), form here the subgroup μ_s×H
of InductionRestriction §7.4's E_(b_a), for each H=C_G(a). The subgroup
is closed because b_a is μ_s-valued; it has order s|H| and exponent
dividing s·exp(H). Use these finite groups to prove all S/T entries lie
in ℚ(ζ_(se)). Since b_a(a,h)=b_a(h,a), ρ(a) is
scalar and its ord(a)-th power lies in μ_s; prove T^(se)=1. Additional
vacuum third-root scalars require their own field/order comparison.
The C₃ twist α(a,h,g)=ζ₃^(a floor((h+g)/3)) has ord(T)=9 although
e=3. Its complete weighted carrier and CGR (6.2)–(6.3) formulas supply
an exact normalization control, not a general proof or analytic realization.

*Needs:* §§1.2 and 4.2; InductionRestriction §§7.2–7.4;
PivotalSpherical §§8.1–8.3; BraidedFusionAndModularData §§2.3 and 3.1;
HopfBraidingAndDoubles §§1.1 and 2.2 for the matched ordinary convention.
The congruence/Galois conclusion additionally assumes [DLN] Theorem II.

### 4.4 Finite cocycle coverage and complete bounded enumeration

For a finite G in any universe, first transport its group structure and
cochains along an equivalence G≃Fin n, n=|G|. Use
`groupCohomology.natCard_nsmul_eq_zero` in Tau Ceti's
`RepresentationTheory/Homological/GroupCohomology/Corestriction.lean`,
at degree 3 and the trivial ℤ-representation Additive(U(1)) on that
transported group. The declaration has k and G in the same universe;
ℤ and Fin n meet that condition. Prove transport preserves the cocycle
class, group order, annihilation and the resulting normalized cochain
identity, then carry the conclusion back along the same equivalence. Reuse
CohomologyOfGroups §6.1's normalized-cochain comparison to connect the
actual multiplicative cocycle class to this same cohomology model.
For n=|G|, choose normalized 2-cochain d with αⁿ=δd and normalized γ
with γ(g,h)ⁿ=d(g,h)⁻¹. Prove α′=α·δγ is cohomologous, normalized and
μ_n-valued. The δ is necessary because γ has degree 2. Thus all normalized
μ_n-valued 3-cochains satisfying the full cocycle equations cover every
U(1)-class; no unproved list of cohomology representatives is required.
This finite family may contain cohomologous cocycles; μ_n-valued coboundaries alone need not
decide U(1)-cohomology equivalence. Prove same quasi-Hopf/module/S/T
transport under actual cochain change, including the parameter inversion.

Let r_α be the complete projective-simple rank. Since b_1=1, the
identity centralizer contributes k(G) simples and every other centralizer
at least 1, giving `r_α≥2k(G)−1`. For R≥1 and r_α≤R put `Q=⌊(R+1)/2⌋`. Prove the order bound
`|G|≤Q^(2^(Q−1))` here from Mathlib's
`sum_conjClasses_card_eq_card` and k(G)≤Q. Order the centralizer
orders d₁≤⋯≤d_k=|G|. The class equation and orbit–centralizer identity give Σ_i 1/d_i=1.
After the first j−1 terms the remaining positive rational is at least
1/(d₁⋯d_(j−1)); since the remaining k−j+1 terms are at most
(k−j+1)/d_j, obtain d_j≤(k−j+1)d₁⋯d_(j−1).
Induction gives d_j≤k^(2^(j−1)), including k=1, hence the bound.
At α=1 this is the bound for the ordinary double D(kG) of
HopfBraidingAndDoubles §§3.1–3.2. The bound is proved here, for every α,
by the independent class-equation argument for the complete projective-simple family.

For every integer R≥1, prove that every pair consisting of a finite
G and a class in H³(G,U(1)) with r_α≤R is isomorphic and cohomologous
to a group structure on Fin n, with 1≤n≤Q^(2^(Q−1)), carrying a
normalized μ_n-valued 3-cocycle. Group multiplication tables on each
fixed finite type form a finite set; the full group equations restrict
that set, and §4.4's finite-root comparison covers all cocycle classes.
Restrict by the exact projective-simple rank of §4.3. Prove both validity
of every retained pair and coverage of every allowed pair, hence
finiteness up to group isomorphism and U(1)-cohomology. At R=0 there
are no pairs, since r_α≥1; do not evaluate the R≥1 bound at Q=0.

Group/cochain and matrix quotients require actual equivalence/relabeling
witnesses; different inputs may yield the same modular data. Include
the trivial group, α=1, cocycles for which some b_a is not a coboundary
(the non-CT case of [CGR]), repeated T values and all quotient
degeneracies.

CGR Theorem 4 printed p. 27 lists the group support for twisted data with
at most 20 primaries. Replaying that sharper result requires its additional
centralizer-rank lower bounds and reference 35's complete group tables;
source citation does not supply those proofs. This route is a theoretical
finite-domain theorem, not a practical exhaustive-runtime claim.

*Needs:* §4.3's complete projective-simple family; CohomologyOfGroups
§6.1; Tau Ceti positive-degree cohomology annihilation and Mathlib
`sum_conjClasses_card_eq_card`; finite group structures and root-of-unity
cochains on Fin n.

**Dependency order:** generic cocycles/projective algebras → actual
complete double simples and phase-preserving characters → same finite
carrier/matrices/category comparison; §4.4's class-equation bound plus cochain coverage and exact rank filter
→ finite representatives → equivalence quotients and exact matrix
comparisons. Generic group cohomology, projective representations,
ordinary Hopf R/ribbon and modular-category constructions retain their
specified suppliers. The congruence/Galois conclusion of §4.3 assumes
[DLN] Theorem II itself; finite-order matrices and finite image do not
establish that theorem. Analytic vector-valued modular-form (VVMF)
realization and arbitrary modular-data classification are separate targets.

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

Sections 1.1 and 2.2 supply the ordinary R-matrix/representation and
ribbon dictionaries; the quasi structure here specializes to those
conventions. Sections 1.2 and 3.1–3.2 supply the ordinary `D(kG)`
comparison of §4.2. Section 4.4 proves the finite-family class bound by its own class-equation
argument, uniformly in the cocycle parameter.

### From InductionRestriction

Sections 7.2–7.4 supply projective representations, normalized scalar
2-cocycles, their Schur classes and actual twisted group-algebra modules.
Section 7.4 supplies the scalar factor-set extension E_b=kˣ×H and finite
Schur-cover linearization comparisons. The unrestricted ℂ× extension is
infinite. For a μ_s-valued factor set with s≥1, §4.3 here forms the closed
subgroup μ_s×H of E_b, of order s|H| and exponent dividing s·exp(H).
This subgroup construction is distinct from the finite stem Schur cover;
the comparisons in 2.3 do not redefine or reclassify either one.

### From CohomologyOfGroups

Section 6.1 supplies the normalized-cochain comparison. The existing Tau Ceti
`groupCohomology.natCard_nsmul_eq_zero` supplies positive-degree annihilation;
§4.4 adds only the multiplicative U(1)/finite-root representative comparison,
not a second transfer theory.

### From PivotalSpherical and PresentationsOfMonoidalCategories

PivotalSpherical §8.1 supplies the pointed graded categories and their
scalar associators on the category side of 4.1, including monoidal equivalence under
coboundary change. Sections 8.2–8.3 supply the canonical pivotal
components and their spherical traces, respectively; §4.3 compares the
twisted-double centre, trace and twist with those structures. The
quasi-Hopf model is constructed here.

### From BraidedFusionAndModularData

Section 2.3 supplies modularity of the centre of a spherical fusion
category over ℂ; §3.1 supplies its Gauss-sum interface. Section 4.3
here identifies the actual twisted-double category, trace and twist
normalizations with those inputs. Neither section is a supplier of the
general congruence/Galois theorem [DLN] Theorem II.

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

- [CGR] A. Coste, T. Gannon and P. Ruelle, *Finite Group Modular Data*,
  [hep-th/0001158v2](https://arxiv.org/abs/hep-th/0001158v2),
  18 February 2000, §§5.1–5.3 printed pp. 22–28 and Appendix printed p. 35–36.
  Equation (5.15) and the phase-free (5.12) are on printed p. 24;
  (5.23) is on printed p. 26. The phase-preserving character identity
  and induced output coset comparisons are the targets stated above.
- [DLN] C. Dong, X. Lin and S.-H. Ng, *Congruence property in conformal field theory*,
  Algebra & Number Theory 9 (2015), Theorem II(i)–(iv) printed p. 2124 and
  §1.3 printed p. 2128; use the actual modular-category and matched
  modular-representation hypotheses, with its dual/twist convention.
