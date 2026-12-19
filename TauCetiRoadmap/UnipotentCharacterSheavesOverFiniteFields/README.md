# Roadmap: Unipotent character sheaves over finite fields

**Summary.** Let G₀ be a perfect unipotent group over a finite field, with no
connectedness hypothesis. Geometric character sheaves invariant under Frobenius
give an orthonormal basis of the space of class functions on all pure inner
forms of G₀ together. Within each packet, their trace functions span exactly
the same space as the ordinary irreducible characters in that packet. This
roadmap constructs the arithmetic objects, the trace functions and both
comparisons. It includes the weight-zero normalization and its ambiguity,
cyclotomic bounds over every finite extension, and the connected and easy-group
consequences.

UnipotentCharacterSheavesAndModularPackets supplies the geometric character
sheaves and the admissible-pair construction. EtaleDualityAndPerverseSheaves
and DeligneWeightsAndPurity supply perverse descent and weights; their
equivariant Weil and dual-trace adapters are built here in their owning
roadmaps. RepresentationTheory/CharacterTheory supplies ordinary characters,
central idempotents and the finite-groupoid comparison. SchemeAndStackFoundations
supplies torsors and quotient stacks. The layers first pin finite-field trace
and measure conventions, then construct transport and induction, descend
idempotents and normalize character sheaves, compare packet spaces and bases,
and derive the connected formulas.

## Conventions

- q is a positive power of a prime p, ℓ ≠ p, and G₀ is the perfection of a
  finite-type unipotent algebraic group over 𝔽_q. G is its geometric base
  change. F is the q-power scheme Frobenius; its pullback descent action is
  compared with geometric Galois Frobenius, the inverse of arithmetic
  Frobenius. Keep the actual comparison isomorphisms.
- Coefficients are finite extensions of ℚ_ℓ and their filtered extension to
  ℚ̄_ℓ. The abelian closure ℚᵃᵇ inside ℚ̄_ℓ has its canonical conjugation.
  Use a fixed embedding of algebraic numbers into ℂ for positivity and
  Hermitian comparisons; do not use an unspecified involution on all ℚ̄_ℓ.
- D denotes the bounded constructible equivariant derived category, with
  compact-support convolution, not the tensor product of stalks. Perverse
  means middle perversity. A character sheaf is the geometric simple
  perverse object of the packet, before the packet's monoidal shift.
- Trace functions use alternating cohomological traces. Tate twist (1)
  has geometric eigenvalue q⁻¹; [a] changes the trace by (−1)ᵃ. A half Tate
  normalization requires a specified rank-one line with the required scalar;
  it is not an extra canonical integer Tate twist.
- H¹(𝔽_q,G₀) is the set of right-torsor classes. A pure inner form retains
  a bitorsor, not just an abstract group isomorphic over the algebraic closure.
  Class-function spaces are independent of representatives through inner
  conjugation. All direct sums below range over torsor classes, not merely
  distinct abstract isomorphism classes of rational groups.
- For a finite groupoid A, the mass of [x] is 1/|Aut(x)|. On
  [G₀](𝔽_q), write (f,h) for this mass Hermitian product and
  ⟨f,h⟩ = q^dim G · (f,h). Character-sheaf traces are orthonormal for
  ⟨ , ⟩; ordinary irreducible groupoid characters are orthonormal for
  ( , ). Do not identify those two bases by equality of individual functions.
- [B] means Boyarchenko's original arXiv:1006.2476v3 TeX. Locators below
  include its exact source labels; this avoids relying on rendered counters.

## Layer 0: trace functions and finite-groupoid coefficients

### 0.1 Frobenius structures and alternating traces

Construct the equivariant Weil category of pairs (M, φ : F* M ≅ M), its
forgetful functor and the finite-extension action φₙ. For actual arithmetic
complexes construct the comparison to Weil objects, without declaring the
functor on the entire derived category fully faithful or essentially
surjective. For x ∈ X₀(𝔽_{qⁿ}) define the trace as the alternating sum of
the traces of geometric Frobenius on the stalk cohomology. Prove invariance
under isomorphism, distinguished-triangle additivity, tensor multiplicativity,
the shift and Tate formulas, and compatibility with finite coefficient and
base-field extensions. Quotient equivariance gives class functions.

*Needs:* EtaleDualityAndPerverseSheaves §§5.1, 5.11;
EtaleCohomologyFoundations §§F.10.1–F.10.3;
DeligneWeightsAndPurity §§5.2, 8.1–8.2;
SchemeAndStackFoundations §§0.24, 0.29; Mathlib finite sums and linear traces.

**Checks.** At a point a scalar a gives trace aⁿ over 𝔽_{qⁿ}; shift [1]
gives −aⁿ and twist (1) gives q⁻ⁿaⁿ. The Weil line with scalar ℓ need not
descend to a continuous étale line. For two constant arithmetic lines, the
degree-one arithmetic self-extension survives although geometric Hom¹ vanishes.

(Source: [B] §§4–5, `ss:weil-definitions`, `ss:weil-equivariant`,
`ss:equivariant-sheaves-point`.)

### 0.2 Finite groupoids, inertia and the mass pairing

Use a native groupoid with finitely many isomorphism classes and finite
automorphism groups. Construct functions on its isomorphism classes, the
inertia groupoid of pairs (x,u ∈ Aut(x)), functor representations and their
characters. Prove the mass formula and ordinary-character orthogonality,
including independence of representatives and equivalence of groupoids.
For the conjugation groupoid [H] of a finite group, show the mass product is
|H|⁻¹ Σ_h f(h)·conj(g(h)). This is a Hermitian product on all complex class
functions, not the general-field bilinear inverse-variable pairing.

*Needs:* TauCetiRoadmap.RepresentationTheory.CharacterTheory §§0.1–0.2, 3.9;
Mathlib groupoids, functors and finite-dimensional representations.

**Checks.** For BH the mass is 1/|H|, while its inertia has one object
per conjugacy class with mass 1/|C_H(h)|. For H=C₃, the constant class function
has mass norm 1. Summing once per conjugacy class without its centralizer
weight gives the wrong result for a nonabelian group.

(Source: [B] `d:finite-groupoid`, `d:standard-inner-product`,
`d:inertia-groupoid`, `r:character-theory-for-finite-groupoids`.)

### 0.3 Convolution and ordinary central idempotents

Define unnormalized finite-group convolution (f*g)(x)=Σ_y f(y)g(y⁻¹x),
with unit δ₁, and identify central class functions with the center of the
group algebra. Reuse native irreducibles and central primitive projectors:
the projector for χ is (χ(1)/|H|)χ(x⁻¹). Packet support means that this
central idempotent acts as the identity on a representation. Record that the
inverse permutation on character labels changes whether one writes χ(x)
or χ(x⁻¹); prove the adapter before using a packet projector formula.
Cyclotomic coefficient bounds for finite p-groups and their projector
coefficients come from the character-theory supplier.

*Needs:* TauCetiRoadmap.RepresentationTheory.CharacterTheory §§1.1, 2.2–2.3,
3.5, 4.2, 4.5; Mathlib group algebras and finite sums.

**Checks.** The trivial-character projector is the constant |H|⁻¹, not
the constant 1; convolution of the latter with itself is |H| times itself.

(Source: [B] `d:L-packets-characters`, `ss:proof-r:sum-of-squares-of-dimensions`.)

## Layer 1: pure inner forms and transport

### 1.1 Torsors, bitorsors and rational quotient groupoids

For a right G₀-torsor P construct its automorphism group G₁ and its commuting
left action, making P a (G₁,G₀)-bitorsor. Define Xᴾ=(P×X)/G₀ for a left
G₀-variety X with action (p,x)·g=(pg,g⁻¹x). Prove independence up to the
specified isomorphisms and the equivalence between [G₀](𝔽_q) and the
disjoint union of conjugation groupoids [G₀ᵅ(𝔽_q)] over H¹(𝔽_q,G₀).
Establish finiteness by reducing torsors to the finite component group
using Lang's theorem; all rational inner-form groups are finite.

*Needs:* SchemeAndStackFoundations §§0.24, 1.15, 1.18, 1.21, 2.3;
GroupSchemesOverABase §§4.1, 4.6–4.8; §0.2.

**Checks.** For a constant finite group Γ, torsors are conjugacy classes
of x and the associated rational group is C_Γ(x). For Γ=C_p there are p
torsor classes, even though all the resulting abstract rational groups are
isomorphic. Keeping only one such group loses p−1 summands.

(Source: [B] §§2.1, 4.1–4.2, `d:pure-inner-form-group`,
`r:F-q-points-quotient-stack-by-conjugation`.)

### 1.2 Monoidal transport of equivariant complexes

Construct transport as (ϖ*)⁻¹π₂* on the common bitorsor presentation.
Prove that it is an equivalence natural in equivariant maps, compatible
with pullback and both pushforwards, tensor product, Verdier duality,
inversion-twisted duality and weights. For X=G₀ with conjugation prove
the transported variety is G₁ with its conjugation action, and transport
is monoidal for compact-support convolution. Extend all comparisons to
Weil objects and finite extensions, retaining their coherence. Transported
class functions depend only on the torsor class, despite the choice of
quasi-inverse used to present transport.

*Needs:* §1.1; EtaleDualityAndPerverseSheaves §5.11;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §0.1;
DeligneWeightsAndPurity §§8.1–8.2, 8.5.

(Source: [B] `d:transport-equivariant-complexes`, `l:functoriality-transport`,
`c:transport-monoidal-equivalence`, `p:transport-duality`, `p:transport-weights`.)

### 1.3 Induction and trace over all inner forms

Extend the geometric unshifted compact-support induction to arithmetic
and Weil complexes. If N=ind_H₀^G₀ M, prove on every inner form α that
t_{Nᵅ}=Σ_{β↦α} Ind_{H₀ᵝ(𝔽_q)}^{G₀ᵅ(𝔽_q)} t_{Mᵝ}. Construct the subgroup
embedding using its transported torsor and prove independence of choices.
The sum is over all lifts in H¹(𝔽_q,H₀), and is zero when there are none.
Prove compatibility with transport and base extension. The induction of
class functions is the ordinary normalized induction formula, while the
sheaf functor remains unshifted; no extra power of q is inserted here.

*Needs:* §§0.1, 1.1–1.2;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §1.2;
EtaleCohomologyFoundations §§F.2.7, F.10.1–F.10.3;
TauCetiRoadmap.RepresentationTheory.InductionRestriction §0.1.

**Checks.** If H₀ is connected, only the trivial torsor contributes.
A nontrivial G₀-torsor outside the image has identically zero induced
trace even when the induced geometric complex is nonzero.

(Source: [B] `p:induction-sheaves-functions`, `l:induction-transport`.)

### 1.4 Equivariant trace on a point and the mass factor

Let Γ=π₀(G₀)(𝔽̄_q) with geometric Frobenius action. Identify equivariant
complexes on a point with bounded complexes of representations of the
arithmetic semidirect product, using finite continuous coefficient models.
For V• prove
Σ_α q^dim G₀/|G₀ᵅ(𝔽_q)| · t_{Vᵅ}(*) = Σ_j (−1)^j Tr(F; Hʲ(V•)^Γ).
Derive this using twisted conjugacy classes in ΓF, their centralizers and
the averaging projector onto invariants; prove the connected-component
count |G₀ᵅ(𝔽_q)|=q^dim G₀·|π₀(G₀ᵅ)(𝔽_q)|. This supplies the exact
trace identity used in the later orthogonality proof, not a guessed trace
formula for an arbitrary infinite stack.

*Needs:* §§0.1–0.2, 1.1–1.2;
TauCetiRoadmap.RepresentationTheory.CharacterTheory §3.10;
GroupSchemesOverABase §§4.6–4.8; EtaleDualityAndPerverseSheaves §5.11.

(Source: [B] `p:equivariant-sheaves-point`, `ss:proof-p:equivariant-sheaves-point`.)

## Layer 2: arithmetic descent and normalization

### 2.1 Descending minimal idempotents and admissible pairs

For each Frobenius-invariant geometric minimal idempotent e construct
the unique, up to isomorphism, arithmetic weak idempotent e₀ with that
geometric base change, and prove it is closed. Specify its idempotent arrow
and compatibility with convolution, rather than choosing an arbitrary
Frobenius scalar on e. Prove that after some pure inner form e₀ᵅ arises
from an admissible pair defined over 𝔽_q. Construct the descent through
the geometric idempotent arrow: first descend an admissible pair to a finite
extension, normalize the Frobenius isomorphism to preserve that arrow, and
prove the finite-cover descent cocycle. For the inner-form assertion, prove
the nonzero identity-stalk trace on some inner form using §1.4, the
one-dimensional all-degree geometric Hom from the unit and the duality line.
In this step establish the admissible-pair criterion by geometric exhaustion
and finite-group positivity: an arithmetic minimal idempotent arises from
an arithmetic admissible pair exactly when its identity-stalk trace is
nonzero. This argument precedes the basis theorem and is also restated in
§3.4. Do not assume the admissible pair already exists on G₀.

*Needs:* §§0.1, 0.3, 1.1–1.4;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §§0.2, 1.1–1.2, 2.2, 3.1;
EtaleDualityAndPerverseSheaves §§5.1, 5.11.

(Source: [B] `t:main` (a)–(b), `ss:proof-t:main-a`, `p:implies-main-b`,
`p:hom-1-to-min-idemp`.)

### 2.2 Homogeneous spaces and integral twisted characters

For a transitive perfect-group action on a nonempty perfect variety,
classify equivariant local systems through stabilizer components, with
all rational inner forms included. A Frobenius-invariant irreducible
equivariant local system admits pure weight-zero arithmetic descent;
its trace tuples form a basis of the quotient-groupoid function space.
When the stabilizer component group has exponent pʳ, choose descent with
all finite-extension traces in ℤ[μ_{pʳ},p⁻¹]. Construct this integral
normalization from the finite-image extension of a Frobenius-stable
irreducible finite p-group representation, not just an arbitrary Schur
intertwiner. Include the central-character/quasi-equivariant version needed
by the Heisenberg construction.

*Needs:* §§0.1–0.2, 1.1–1.2;
EtaleDualityAndPerverseSheaves §5.11;
TauCetiRoadmap.RepresentationTheory.CharacterTheory §§3.10, 4.7;
GroupSchemesOverABase §§4.1, 4.6–4.8.

(Source: [B] `p:homog`, `c:homog`, `p:drinfeld-representations`.)

### 2.3 Heisenberg packets and weight-zero arithmetic lifts

For a Heisenberg minimal idempotent defined by an arithmetic admissible
pair, prove e₀ is pure of weight zero. Construct pure perverse arithmetic
lifts of every Frobenius-stable geometric character sheaf in its packet.
For exponent pʳ choose them with traces in ℤ[μ_{p²ʳ},p⁻¹] on every pure
inner form over every 𝔽_{qⁿ}, n≥1. Follow the finite central p-group
extension of G₀⋉H₀ and its quasi-equivariant category, the finitely many
closed supporting orbits and §2.2. Build the extension, its exponent bound,
and the comparison with the Hecke category; they are targets, not inputs
asserting the desired normalization exists.

*Needs:* §§1.2, 2.1–2.2;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §§1.1, 2.1;
DeligneWeightsAndPurity §§0.15, 8.1–8.2, 8.5.

**Checks.** The shift of a weight-zero dualizing idempotent is corrected
by a specified arithmetic line. For exponent 2, the larger cyclotomic
ring can be necessary; it must not be replaced by ℚ without proof.

(Source: [B] `p:heis`, `l:Ht0`, `l:bound-on-exponent`,
`l:alternative-Hecke`, `ss:proof-p:heis`.)

### 2.4 General packets and bounds over every finite extension

Remove the Heisenberg restriction using the admissible pair on an inner
form from §2.1 and induction from its normalizer. Prove the actual
perverse shift, purity preservation and Frobenius compatibility of the
packet equivalence. Construct, for each stable geometric M, a perverse
pure weight-zero M₀ in e₀D with all traces
t_{(M₀⊗𝔽_{qⁿ})ᵅ} in ℤ[μ_{p^(2r)},p⁻¹], n≥1, for every torsor α over that
extension. Prove e₀ itself is pure of weight zero. The same chosen M₀ must
satisfy all these bounds simultaneously; choosing it separately at each n
does not meet the target.

*Needs:* §§1.2–1.3, 2.1–2.3;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §§1.2, 2.2;
DeligneWeightsAndPurity §§8.1–8.2, 8.5, 8.8, 8.11.

(Source: [B] `t:main` (c), `p:geometric-Mackey`, `ss:proof-t:main-c`.)

## Layer 3: packet spaces and the arithmetic comparison

### 3.1 Irreducible-character packets and central projectors

For geometrically minimal e₀ and every α use t_{e₀ᵅ} as the actual
central convolution idempotent. Define its packet as the disjoint union
of irreducibles on which it acts as the identity, across all inner forms.
Prove these packets are nonempty, disjoint and exhaustive and their
projectors sum to δ₁ on each inner form. Give the induced direct-sum
decomposition of the full function space. Establish the geometric
orthogonality and induction argument for this partition before using
the later character-sheaf basis theorem, avoiding a circular completeness
argument. In the connected case compare this definition with the earlier
admissible-pair definition of a packet.

*Needs:* §§0.3, 1.1–1.3, 2.1;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §§0.2, 1.2, 2.2;
TauCetiRoadmap.RepresentationTheory.CharacterTheory §§2.3, 3.5.

(Source: [B] `d:L-packets-characters`, `p:equivalence-def-L-packet-characters`,
`ss:proof-p:equivalence-def-L-packet-characters`.)

### 3.2 Spanning by traces and equality of packet spaces

Show all arithmetic equivariant-complex traces span the quotient-groupoid
function space by a conjugacy-orbit stratification and §2.2. Project into
the blocks of §3.1. In each block use the geometric semisimple packet
decomposition with shifts and Frobenius multiplicity spaces to express
the trace of any object as a linear combination of stable character-sheaf
traces. A nontrivial Frobenius cycle of simple summands has zero trace at
𝔽_q; prove this finite-dimensional assertion. Deduce equality of the
span of T_{M₀} and the ordinary character span in that packet. Linear
independence is supplied separately by §3.3, not assumed here.

*Needs:* §§0.1, 2.2, 2.4, 3.1;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §2.2;
Mathlib finite-dimensional linear algebra and direct sums.

(Source: [B] `p:implies-main-d`, `l:basis-direct-sum`, `ss:proof-t:main-d`.)

### 3.3 Orthogonality and the full basis theorem

For the chosen lifts from §2.4 prove
Σ_α q^dim G/|G₀ᵅ(𝔽_q)| · Σ_g t_{M₀ᵅ}(g)conj(t_{N₀ᵅ}(g))=δ_{M,N}.
Use Verdier duality/conjugation of pure perverse traces, transport duality,
the ordinary scheme trace formula and §1.4. Construct the Frobenius-aware
derived Hom comparison: distinct geometric simples have zero Hom in all
degrees within and across packets; a simple's self-Hom is the coefficient
line in degree zero with Frobenius acting trivially on the identity.
Do not substitute arithmetic derived self-Hom, which has extra degree-one
extensions. Together with §3.2 obtain the full orthonormal basis for
⟨ , ⟩ and a basis of every packet space. Deduce equality of the two packet
cardinalities and the invertible block-diagonal change-of-basis matrix.
After scaling ordinary characters by q^(−dim G/2) using a chosen positive
real square root, its blocks are unitary in the complex realization.

*Needs:* §§0.2, 1.2, 1.4, 2.4, 3.2;
EtaleDualityAndPerverseSheaves §§5.11–5.12;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §2.2;
EtaleCohomologyFoundations §§F.10.1–F.10.3;
TauCetiRoadmap.RepresentationTheory.CharacterTheory §§0.2, 3.9.

(Source: [B] `t:main` (d)–(e), `l:dual-complex-conjugate`,
`ss:proof-orthonormality`.)

### 3.4 Choice ambiguity and arithmetic non-existence controls

Prove any two normalized arithmetic lifts of the same simple differ by
a rank-one arithmetic line pulled back from the point, with scalar in
ℚ(μ_{p²ʳ}) of absolute value one when both satisfy the stated bounds.
Consequently orthonormality is independent of these choices, while the
comparison matrix has row-phase ambiguity. For e₀[-n_e], construct the
needed normalizing line explicitly using λ·conj(λ)=q and the scalar
λ^{n_e}; retain the shift sign. Prove e₀ arises from an arithmetic
admissible pair on G₀ itself iff t_{e₀} is not identically zero, iff
t_{e₀}(1)≠0. Include the explicit disconnected upper-triangular example
where this fails on G₀ and succeeds after a pure inner form.

*Needs:* §§0.1, 0.3, 1.3, 2.1, 2.4, 3.3;
TauCetiRoadmap.RepresentationTheory.CharacterTheory §§4.2, 4.7;
DeligneWeightsAndPurity §§0.15, 5.5.

**Checks.** At Gₐ over 𝔽_{2^{2s+1}}, a weight-zero lift of ℚ̄_ℓ[1]
has trace at 0 of norm squared 1/q, which cannot be a rational value.
For M₀=L₀[1] normalized by a line of scalar λ with λconj(λ)=q,
t_{M₀}=−λ⁻¹t_{L₀}; its unnormalized squared norm is 1.

(Source: [B] `r:uniqueness-basis`, `ex:exponent-2`,
`p:when-min-idemp-comes-from-adm-pair`, `ss:example-for-main-theorem`,
`ss:proof-rems:t:main-c`.)

## Layer 4: connected and easy-group consequences

### 4.1 The connected basis theorem

For connected G₀ prove H¹(𝔽_q,G₀) is a singleton and |G₀(𝔽_q)|=q^dim G.
Then the scaled mass product becomes Σ_g f(g)conj(h(g)), without a
|G₀(𝔽_q)|⁻¹ factor. State the connected orthonormal-basis theorem,
including the same finite-extension cyclotomic bounds and phase ambiguity.

*Needs:* §§1.1, 2.4, 3.3–3.4.

**Checks.** For Gₐ the weight-zero character-sheaf function has norm
one in this unnormalized product; an ordinary additive character has
norm squared q. For the trivial group both products agree.

(Source: [B] `t:main-connected`, `rems:t:main` (a).)

### 4.2 Easy unipotent groups and single-character packets

Define easy by requiring every geometric point to lie in the neutral
connected component of its centralizer. Prove this implies connectedness
by applying it to the identity. For an invariant minimal e, prove its
functional dimension d_e is an integer and q^(dim G−d_e)t_{e₀} is an
irreducible character of degree q^{d_e}; every irreducible arises uniquely
this way. Construct the source's geometric-centralizer argument for the
singleton packet, not an extra assumption that all packets are singletons.
Verify upper unitriangular groups are easy through their actual
centralizer equations.

*Needs:* §§2.1, 2.4, 3.1, 3.3, 4.1;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §3.1;
GroupSchemesOverABase §§4.6–4.8;
TauCetiRoadmap.RepresentationTheory.CharacterTheory §§2.2, 3.5.

(Source: [B] `t:main-easy`, `l:aux-easy`, `ss:proof-t:main-easy`.)

### 4.3 Connected packet degree sums

For connected G₀ and any geometrically minimal e₀ prove
Σ_{χ in packet(e₀)} χ(1)²=q^{2d_e}. Compare the value at the identity
of the actual central projector with the geometric functional-dimension
formula, accounting for the inverse-character adapter in §0.3. Retain
the possibility that d_e is half-integral outside the easy case; express
the exponent 2d_e as its supplied integer value. Derive the singleton
degree formula of §4.2 and the sum of squares across all packets.

*Needs:* §§0.3, 3.1, 4.1;
TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets §3.1;
TauCetiRoadmap.RepresentationTheory.CharacterTheory §§2.1, 3.5.

(Source: [B] `r:sum-of-squares-of-dimensions`,
`ss:proof-r:sum-of-squares-of-dimensions`.)

## Scope and ownership

This is the arithmetic counterpart of the geometric modular-packet charter,
not a replacement for it. It covers all perfect unipotent groups over finite
fields, including disconnected groups and all torsor classes. It does not
claim reductive character-sheaf theory, Shintani descent, a modular-category
realization of every finite group, or local-field Langlands packets.

Generic finite-groupoid and twisted finite-group character results belong to
RepresentationTheory/CharacterTheory; equivariant Weil derived-Hom and
pure-perverse dual-trace results belong to EtaleDualityAndPerverseSheaves.
Their exact additions are part of this same change. Existing geometric
convolution, admissible pairs, Serre duality and ribbon structures retain
UnipotentCharacterSheavesAndModularPackets ownership. No implementation or
proof completeness is inferred from these specifications or admitted prototypes.

## Exact supplier contracts

### From the geometric character-sheaf roadmap

UnipotentCharacterSheavesAndModularPackets §§0.1–0.2 supply convolution and
closed idempotents; §§1.1–1.2 supply admissible pairs, induction and geometric
Mackey; §§2.1–2.2 supply Heisenberg models, exhaustion and the actual
semisimple perverse packet with all-degree Hom vanishing; §3.1 supplies the
duality line, n_e and functional dimension. This supplier is currently the
unmerged PR #6721. The arithmetic charter remains dependent on it.

### From RepresentationTheory/CharacterTheory

§§0.1–0.2 supply native class functions and the bilinear character pairing;
§§1.1, 2.1–2.3, 3.5 supply central projectors, irreducibles and completeness;
§§4.2, 4.5 supply cyclotomic values and splitting fields. New §§3.9–3.10
supply finite-groupoid Hermitian character theory and twisted-character
bases; new §4.7 supplies the finite-image integral p-group extension used
in homogeneous-space normalization. These are not assumptions that every
Frobenius intertwiner has integral finite order.

### From EtaleDualityAndPerverseSheaves and the weight roadmap

EtaleDualityAndPerverseSheaves §5.1 supplies arithmetic/geometric derived-Hom
and perverse full faithfulness. New §5.11 supplies the equivariant Weil
extension and Frobenius-aware geometric Hom. New §5.12 supplies the
pure-perverse dual/conjugate trace comparison, including the compatible
intermediate-extension theorem used in its proof.
DeligneWeightsAndPurity §§0.15, 5.2, 5.5, 8.1–8.2, 8.5, 8.8, 8.11 supply
twists, Weil descent distinctions, weight normalization and six-operation
bounds. EtaleCohomologyFoundations §§F.10.1–F.10.3 supply finite-field
Frobenius comparison and alternating trace formulas on schemes.

### From torsors, group schemes and induction

SchemeAndStackFoundations §§0.24, 0.29, 1.15, 1.18, 1.21, 2.3 supply
perfect schemes, Frobenius, torsors, quotient stacks and their rational-point
groupoids. GroupSchemesOverABase §§4.1, 4.6–4.8 supply quotients and
components. The required unipotent Lang and point-count arguments are
explicit construction targets in §§1.1 and 1.4, not presumed consequences
of an unrelated reductive-group result. RepresentationTheory/InductionRestriction
supplies ordinary finite-group induction with its stated normalization.

## References

- **[B]** Mitya Boyarchenko, [Character sheaves and characters of unipotent
  groups over finite fields](https://arxiv.org/abs/1006.2476v3), 30 August
  2011. Original TeX source read for the statements and proof constructions
  cited above; exact `\\label` identifiers are retained as locators.
- **[BD]** Mitya Boyarchenko and Vladimir Drinfeld, [Character sheaves on
  unipotent groups in positive characteristic: foundations](https://arxiv.org/abs/0810.0794v3).
  Geometric supplier and source of the minimal-idempotent packet theorem.
- **[De]** Tanmay Deshpande, [Heisenberg idempotents on unipotent groups](https://arxiv.org/abs/0907.3344v2).
  Geometric Heisenberg supplier; finite supporting orbits and quasi-equivariance
  are used in [B]'s arithmetic construction.

Prepared by Jin-Cheng Guu, jcguu95@gmail.com, aided by Muse Spark and Codex.
