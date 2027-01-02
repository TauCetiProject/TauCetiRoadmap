# Roadmap: reconstruction of fusion categories with type-A Verlinde rules

**Summary.** Classify complex fusion categories whose based fusion ring is
the level-k Verlinde ring of SL(N), with N ≥ 2 and k ≥ 0. Every such
category is tensor equivalent to a root-of-unity quantum-group category
with a cyclic scalar change of associator. Determine which of these
models admit braidings, classify their braidings, and classify their
ribbon structures. For k ≥ 2, the categorical twist matrix together with
the dimension of the fundamental simple object determines the marked
ribbon category. Here a marking identifies simple classes with the
specified dominant weights; equivalence preserves this identification.
Unmarked equivalence is a separate quotient by based-ring automorphisms.

QuantumGroupsAtRootsOfUnity supplies the actual tilting quotients and
their fusion multiplicities. QuantumGroupModularData supplies their
trace matrices and phase comparisons. PivotalSpherical supplies split
fusion categories, traces and ribbon structures, while
ConcreteFusionCategories supplies the pointed and cyclic scalar models.
This roadmap adds reconstruction from prescribed fusion rules, rather
than another construction of the quantum-group categories. Its ribbon
classification also supplies a precise input for later comparisons with
affine vertex-operator-algebra categories.

Layer 0 fixes the labelled ring, models and scalar transports. Layer 1
reconstructs arbitrary fusion categories and their braidings. Layer 2
classifies ribbon structures and equivalences, with their numerical and
Galois invariants. Layer 3 extracts the coprime pointed factor and its
complement.

## Conventions

- Work over ℂ. A fusion category has a finite split simple family,
  finite-dimensional Hom spaces, finite direct sums, a simple tensor
  unit, bilinear tensor product and rigidity. A based-ring isomorphism
  preserves the positive basis, unit and dual involution. Equality of
  fusion coefficients is not a tensor equivalence.
- Put u = N + k and
  P(N,k) = { (λ₁,…,λ_(N−1)) ∈ ℕ^(N−1) : Σᵢ λᵢ ≤ k }.
  These are dominant weights, with dual λᵢ ↦ λ_(N−i) and degree
  d(λ) = Σᵢ iλᵢ in ℤ/N. The fundamental object X has label ω₁
  when k > 0. Label 0 denotes the tensor unit.
- A marking is a based-ring isomorphism from the Verlinde ring to
  K₀(C), not a choice of representatives alone. State results first for
  marked categories and label-preserving monoidal, braided or ribbon
  equivalences. When quotienting markings, state the action of based-ring
  automorphisms and prove that the proposed identifications lift to the
  indicated categorical equivalences.
- Write C(N,k;q,s) for the supplied SL(N) tilting quotient, with
  ord(q²) = u and sᴺ = q. Specify its actual braiding and pivotal
  structure. The order of q need not be 2u: if u is odd, q can have order
  u. Do not silently omit these models. Use integer powers of s to
  evaluate rational weight pairings.
- The reference convention [CGY] uses
  `θλ(s) = s^(N(λ,λ+2ρ))`, dimension dλ(q) from the quantum Weyl
  formula, and the inverse-oriented Weyl sum for categorical S.
  QuantumGroupModularData fixes its own Hopf-link and inverse-twist T
  conventions. Transport the coproduct, R-matrix, pivotal map and
  orientation before using its matrix formulas here. Denote the positive
  categorical twist matrix here by Tθ = diag(θλ); it is not a VOA
  character T or the supplier's inverse-twist matrix. An inverse-twist
  convention gives equivalent equality tests only after this comparison.
- Normalized scalar cocycles have values in ℂ×. For representatives
  i,j,l in {0,…,N−1}, let
  `ωη(i,j,l) = η^(l·⌊(i+j)/N⌋)`, with ηᴺ = 1 (`cyclicAssociator` in
  `Suggested.lean`).
  The twisted associator is αω = ωη α, with the original unitors.
  Tensorators comparing cohomologous cocycles must have a stated
  direction; verify their pentagon rather than importing an inverse
  convention by name.
- A spherical structure and a braiding determine a ribbon twist through
  the Drinfeld isomorphism. For even N the nonstandard spherical
  structure changes dimensions by `(−1)^d(λ)` and changes twists by
  the same sign. Changing the pivotal structure changes the category's
  ribbon data, even when the underlying monoidal category is fixed.
- Handle k = 0 and k = 1 separately. At k = 0 the category is Vec.
  At k = 1 it is pointed with group ℤ/N. Assertions using X⊗X with
  two nonzero summands, or counts for nonpointed categories, apply only
  to k ≥ 2.

## Layer 0: labelled rings, quantum models and scalar transport

### 0.1 The Verlinde ring and marked models

Construct the finite based ring R(N,k) on P(N,k), using the supplied
SL(N) Kac–Walton multiplicities. Prove its unit, associative product,
dual involution and positive-basis properties by comparison with the
actual tilting quotient. Identify its ℤ/N grading and prove that X
tensor-generates the quotient for k > 0. The grading is faithful in
that case; at k = 0 its support is {0}, not the whole cyclic group.

For every q with ord(q²) = u and every chosen sᴺ = q, specialize the
supplier's quotient to C(N,k;q,s), with its simple-family marking,
duals, tensor product and traces. Prove the marking is independent of
s at the level of the based ring. Record the functorial comparison for
q ↦ q⁻¹ and the separate q ↦ −q comparison, including the associator
change when it is needed. These are categorical comparisons, not just
equal quantum dimensions.

Construct the category of marked fusion categories and the versions of
its equivalences preserving a braiding or ribbon structure. Use actual
functors with monoidal constraints, natural isomorphisms and equivalence
proofs. A chosen skeleton is a presentation, not a replacement for the
category or its Hom spaces.

*Needs:* QuantumGroupsAtRootsOfUnity §§0.3–0.4, 2.2–2.3, 9.2–9.5;
PivotalSpherical §3.3 (split simple families); Tau Ceti `TauCeti.SplitK0.simpleBasis` and
`TauCeti.fusionCoeff` (`TauCeti/CategoryTheory/Semisimple/GrothendieckRing.lean`) for the based
ring, with the duality involution of `TauCeti/CategoryTheory/Semisimple/Rigid.lean`; Mathlib
monoidal functors, equivalences and finite families.

**Check.** For N = 2 the labels are 0,…,k and the generator fusion rule
is X⊗Uⱼ ≅ Uⱼ₋₁ ⊕ Uⱼ₊₁, with terms outside 0,…,k omitted.
For k = 1 this is the cyclic pointed category, not the nonpointed
two-eigenvalue case. For N = 3, k = 2, a q of order 5 has q² of order
5 and belongs to the family.

### 0.2 Cyclic changes of associator and braiding

Specialize normalized scalar cohomology to ℤ/N and prove that the
ωη above represent its H³ classes. On the actual graded category of
§0.1 define αω on homogeneous objects, extend to finite direct sums,
and prove naturality, pentagon, unit and rigidity identities. Construct
the monoidal equivalence for a normalized coboundary, with its
tensorator, identity/composition laws and compatibility with markings.
Reuse the pointed cochain carrier; the new construction acts on
nonpointed type-A categories as well.

For even N, the sign cocycle η = −1 admits the scalar hexagon correction
`r(i,j) = s₀^(ij)` (`cyclicCrossing` in `Suggested.lean`), where s₀ᴺ = −1. Prove both hexagons for (ω₋₁,r)
(`sign_hexagons`), the pentagon for ωη (`cyclic_pentagon`), normalization
r(0,j) = r(i,0) = 1, and the resulting braided transport
on homogeneous objects. For η = 1 the corrections are bicharacters.
When transporting a spherical structure, specify the changed duality
scalars and pivotal comparison before stating a ribbon equivalence.

*Needs:* §0.1; CohomologyOfGroups §6.1; ConcreteFusionCategories
§§0.1, 2.1; PivotalSpherical §8.1; Mathlib linear monoidal categories
and finite biproducts.

**Check.** For N = 2 take s₀ = i. The sign associator has
ω₋₁(1,1,1) = −1 and r(1,1) = i. The incorrect correction
`s₀^(i+j)` already fails r(0,1) = 1. This detects a misprinted exponent
in [FMR] §5.1 before relying on any classification statement.

## Layer 1: reconstruction and all braidings

### 1.1 Fusion reconstruction from a marked ring

For every marked fusion category C of type R(N,k), construct q with
ord(q²) = u and a normalized cyclic cocycle ωη such that C is
label-preservingly tensor equivalent to C(N,k;q,s)^ωη. State the
choice of s separately: the reconstruction theorem is about the
underlying monoidal category, not a preferred braiding. Prove the
quantum-parameter ambiguity and the cochain gauge comparisons, keeping
q ↦ −q distinct from q ↦ q⁻¹ when a sign associator is involved.

Build the reconstruction on tensor powers of X: identify their
centralizer towers and the Hecke relations, the negligible-kernel
relations at level k, and the determinant morphism 𝟙 → X^⊗N.
Recover the normalized scalar invariant of that morphism and the
cyclic associator class. Prove compatibility of tower inclusions and
tensor products, then extend the fully faithful reconstruction through
finite direct sums and split idempotents; tensor generation supplies
essential surjectivity. For a category initially supplied without a
braiding, constructing the centralizer-tower operators is itself part
of this target, not a premise smuggled in from the quantum model.

Use the categorical reconstruction statement of [CGY] Theorem 2.1.2
and [FMR] Theorem 5.1 as precise source interfaces to Kazhdan–Wenzl.
Do not infer a unique tensor category from the fusion ring, or delete
the cohomological parameter. At levels 0 and 1 identify this result
with Vec and the pointed classification, respectively.

*Needs:* §§0.1–0.2; TypeAHeckeAlgebras §§1.1, 1.4, 2.1–2.2 (the finite and infinite Hecke
algebras and their tower, the semisimple quotient at a root of unity, the Markov trace and its
finite radicals); QuantumGroupsAtRootsOfUnity §§4.3, 9.3–9.5; TemperleyLieb §7.1;
ConcreteFusionCategories §§0.1–0.2; Mathlib idempotent completion, linear functors and algebra
representations.

### 1.2 Braiding recognition and enumeration

For k ≥ 2 prove that a reconstructed cyclic twist admits a braiding
only if η = 1 or η = −1, the latter requiring even N. Prove the
converse by §0.2 and compare the sign-twisted category with the
q ↦ −q model as in [CGY] Corollary 2.1.3. This reduces every braided
marked category to an untwisted quantum model, but does not identify
its chosen braiding with the preferred R-matrix braiding.

Classify the braidings on that fixed marked monoidal category. For
the N roots s of q, construct the R-matrix braidings c(s) and their
reverse braidings, prove that these 2N braidings are distinct in the
fixed-label classification, and prove exhaustion: there are 2N
braidings in this sense. Prove the fundamental-square identity

`g c_X,X g⁻¹ = s⁻¹(q id_(2ω₁) − q⁻¹ id_(ω₂))`.

Here g is the chosen decomposition X⊗X ≅ U₂ω₁ ⊕ Uω₂; for N = 2
the second label denotes 0. Transport g and the labels under every
comparison used. Prove that the values on tensor powers of X and
naturality determine the full braiding. When a nondegenerate braiding
exists, give the equivalent description by sections of the centre
forgetful functor and bicharacter gauges. For models admitting only
degenerate braidings, give the sign-twist comparison route of [CGY]
Theorem 2.4.2 instead of applying that centre description without its
nondegeneracy hypothesis.

Prove that a monoidal autoequivalence fixing simple classes is braided
in this setting: X tensor-generates and X⊗X is multiplicity-free,
so the conjugation of c_X,X by its tensorator fixes that endomorphism.
Extend from X to all tensor powers and summands. This is [FMR]
Lemma 5.5 and makes the fixed-label enumeration compatible with
equivalence, rather than just counting formulas on a presentation.

*Needs:* §§0.1–0.2, 1.1; BraidedFusionAndModularData §§0.2, 1.2;
QuantumGroupsAtRootsOfUnity §§2.2–2.3, 3.4;
QuantumGroupModularData §§1.1–1.2; Mathlib braided functors.

**Check.** The count is for braidings on the marked monoidal category,
not an unqualified count modulo all tensor autoequivalences. At N = 2,
k = 2, both simple summands of X⊗X are present. At k = 1 that proof
does not apply; use the cyclic quadratic-form classification.

## Layer 2: ribbon classification and numerical invariants

### 2.1 Spherical structures, twists and a complete invariant

Classify spherical structures using the universal grading. For odd N
there is one on each braided quantum model; for even N and k ≥ 1 there
are two, related by `(−1)^d`. Construct the resulting ribbon structures and
identify their dimensions and positive twist matrix, with the actual
Drinfeld-isomorphism comparison. Prove the Weyl-product dimension and
integer-exponent twist formulas in the conventions above.

For k ≥ 2 prove the marked ribbon recognition theorem: two ribbon
categories of type R(N,k) with the same Tθ and the same dimension of
X are ribbon equivalent. For odd N the dimension condition may be
omitted. Recover the braiding parameter from the twists of ω₁, 2ω₁,
ω₂ and, for N ≥ 3, ω₁+ω₂ (which lies in P(N,k) for k ≥ 2), with the
case N = 2, where ω₂ denotes 0, stated separately. The exponents
N(λ,λ+2ρ) at these weights are N²−1, 2N²+2N−4, 2N²−2N−4 and 3N²−9.
For even N the twists determine s; for odd N they determine s², which
fixes the class because v has period Nu there (§2.2). The first three
weights alone do not suffice for odd N: their exponents are all
divisible by 4, so s and i·s give the same three twists. Then recover
the spherical sign from dim(X). Prove the complete
classification by the quantum ribbon models with these data. This is
a type-A theorem, not a general assertion that modular data classifies
modular tensor categories.

At k = 0 prove uniqueness of Vec's ribbon structure. At k = 1 use
quadratic forms on ℤ/N and their compatible spherical characters.
Identify marked and unmarked equivalence separately through the cyclic
group automorphism action; do not apply the nonpointed parameter count.

*Needs:* §§0.1–0.2, 1.1–1.2; PivotalSpherical Layers 9 and 10; Tau Ceti
`TauCeti.PivotalCategory.characterEquiv`
(`TauCeti/CategoryTheory/Monoidal/Pivotal/Grading.lean`);
ConcreteFusionCategories §§2.1–2.2;
QuantumGroupModularData §§1.1–1.2, 4.1.

**Check.** At N = 2, k = 2 choose s = exp(πi/8), q = s².
Replacing s by −s and changing the spherical sign preserves every
twist but changes dim(X) from √2 to −√2. Thus Tθ alone does not
discharge the even-N theorem. The rank-one twist exponents are 3 and
8, so Tθ(X)³ / Tθ(U₂) = s. At N = 3, k = 5 (u = 8) take
s = exp(πi/24) and x = i·s = exp(13πi/24); both are admissible, since
q² and −q² have order 8. The exponents at ω₁, 2ω₁, ω₂ are 8, 20, 8, so
those twists agree, while at ω₁+ω₂ the exponent is 18 and the twists
differ by −1; the classes v = 1 and v = 13 are distinct modulo Nu = 24.

### 2.2 Parameter identifications, modularity and Galois action

For k ≥ 2 compute all marked ribbon-equivalence identifications from
§2.1. Write s = exp(πiv/(Nu)), with gcd(v,u) = 1, and distinguish
the permitted period of v from its role in q. For odd N the period
is Nu and there are Nφ(u) marked ribbon classes; for even N the
period is 2Nu, the spherical sign is retained, and there are
4Nφ(u) marked ribbon classes. Prove these counts by the complete
invariant rather than counting arbitrary parameter tuples.

Prove that these models are modular exactly when gcd(v,N) = 1.
Include every allowed integer phase v, using the transported Weyl sum
and its transparent-object calculation. QuantumGroupModularData's
primitive-phase table is a comparison in its stated hypotheses; it
does not by itself prove the criterion for a nonprimitive choice of s.
Identify the actual field-automorphism action on structure constants,
transported through changes of simple representatives and Hom bases.
For odd N the modular marked models form one Galois orbit and number
φ(Nu); for even N there are two orbits, distinguished by the spherical
sign, and 4φ(Nu) modular marked ribbon classes. Treat level 1 through
the cyclic quadratic forms, and level 0 through Vec, independently of
these formulas. A permutation of matrix entries alone is not a
Galois conjugation of a category.

Finally construct the action of based-ring automorphisms on markings
and determine the categorical lift and orbit relation. State any
unmarked classification as that proved orbit relation, not with the
fixed-label counts unchanged. Preserve whether the lift is monoidal,
braided or ribbon at every step.

Use the fusion-ring generators of [FMR] §3.6: charge conjugation
λ ↦ λ*, and simple-current maps determined by
X ↦ X⊗g^a with gcd(1+ka,N) = 1. Construct their lifts in each braided
model, and compute their action on the scalar eigenvalues and twists.
State the low-level coincidences separately. Do not infer uniqueness
of a monoidal lift; the fixed-label kernel is controlled by the gauge
braidedness theorem of §1.2. This gives a finite explicit orbit problem
on the parameters of this section.

*Needs:* §§0.1–0.2, 1.1–1.2, 2.1;
QuantumGroupModularData §§2.1–2.2, 4.1;
BraidedFusionAndModularData §§1.1–1.2; Mathlib cyclotomic fields,
field automorphisms and finite group actions.

## Layer 3: the coprime pointed factor

### 3.1 Factorization and the residual category

For k > 0 let m be the largest divisor of N coprime to k, and n = N/m.
Let g be the invertible simple of order N with degree k, let P be
the pointed subcategory generated by g^n, and let M be the full
subcategory with degrees in m(ℤ/N). Construct these actual full
fusion subcategories. For braided C prove that the tensor functor
M ⊠ P → C, (Y,h) ↦ Y ⊗ h, is a marked monoidal equivalence, that the
factors centralize one another and that the functor is braided,
retaining the possibly degenerate braiding on P. For unbraided C,
construct the marked monoidal equivalence from §1.1 instead: C is a
cyclic twist of a quantum model, and since N = mn with gcd(m,n) = 1 a
class in H³(ℤ/N, ℂ×) is a product of classes of the two factors; the
monoidal structure of the functor comes from that decomposition.

Use the Chinese remainder theorem with the degree of g, not just its
label: for each simple of degree d solve
a m + j n k = d in ℤ/N. Tensoring by g^(-nj) sends it to M.
Prove uniqueness and the Hom/tensor comparisons, rather than relying
on a cardinality equality. Identify the scalar cocycle restrictions
and transport all the braidings of §1.2 to the factors.

For a braided fusion category with the marked fusion rules of M,
prove the nondegeneracy and reconstruction statements of [FMR]
Theorem 5.4. Reconstruct it by adjoining a pointed factor and applying
§1.1, with its associator and braided comparison, and determine its
braiding equivalences under the restrictions of the full-category
autoequivalences. Do not assume that every numerical ring
automorphism lifts or that every pointed factor is modular.

For k ≥ 2 the residual braidings are generated by reverse braiding,
the restricted simple-current action, and, when N and k are both even,
the sign on pairs of odd degree. Prove [FMR] Theorem 5.6's orbit
statement, including that the additional sign is needed only when
N and k are both 2 modulo 4; it is an operation on braidings and is
not automatically a braided equivalence. Compute the associated
stabilizers with the low-rank exceptions retained.

*Needs:* §§0.1–0.2, 1.1–1.2, 2.1–2.2;
ConcreteFusionCategories §§2.1–2.2;
FiniteTensorAndExactModuleCategories §0.4;
BraidedFusionAndModularData §§0.2, 1.1; Mathlib Chinese remainder theorem.

**Check.** If gcd(N,k) = 1 then m = N and M is the neutral component.
For N = 12, k = 6, one has m = 1, n = 12: the largest coprime divisor
is not N/gcd(N,k) = 2. A factorization based on the latter gives the
wrong pointed factor.

## Scope and ownership

This roadmap owns the reconstruction and marked/unmarked classification
of finite complex type-A Verlinde fusion categories, their braidings,
ribbon structures and the residual coprime factor. It consumes the
existing quantum categories; it does not rebuild their enveloping
algebras, tilting theory, Kac–Walton formula or generic trace identities.
The type-A Hecke algebras, their tower, their semisimple quotient at a
root of unity and the Markov trace belong to TypeAHeckeAlgebras. What
this roadmap owns is the homomorphism from Hₙ to End(X^⊗n) for an
arbitrary input category and the identification of its kernel.
Generic cellular algebras retain their canonical owners. The scalar
cyclic cocycle ωη and its pentagon are also stated in the open
SLTypeTensorReconstruction and SUTypeUnitaryReconstruction proposals;
whichever of these roadmaps merges first holds them, and the others cite
it.

Generic categories with the infinite representation ring of SU(N),
unitary C*-tensor reconstruction, other root systems, a general
classification from S/T data, and all physical anyon applications are
outside this specification. The finite type-A result supplies part of
the question in EGNO §8.27.5; it does not settle its infinite case.
Affine admissible-level Kazhdan–Lusztig equivalences and reconstruction
of VOAs from these categories need their own concrete VOA suppliers;
the recent [CGY] results about them are not silently included here.

## Exact supplier contracts

### From QuantumGroupsAtRootsOfUnity

Use §§0.3–0.4 for the alcove and quantum dimensions, §§2.2–2.3 for
braiding and ribbon structure, §3.4 for double-braiding scalars,
§4.3 for type-A Weyl filtrations (tensor generation by X is §0.1's
own target), and
§§9.2–9.5 for the actual quotient, simple family, fusion hypotheses
and Kac–Walton coefficients. These supply models, not reconstruction
of every category with their fusion ring.

### From QuantumGroupModularData and BraidedFusionAndModularData

QuantumGroupModularData §§1.1–1.2 supply the actual Hopf-link/Weyl
comparison, §§2.1–2.2 the full-weight-lattice modularity comparison,
and §4.1 the cyclotomic phase/normalization dictionary. Prove the
opposite-oriented [CGY] transport before using these as formulas.
BraidedFusionAndModularData §0.2 supplies the central functor
`C ⊠ C^revBraided → Z(C)`, §1.2 its equivalence exactly when the
transparent centre is trivial, and §1.1 the generic modular trace
identities.
Neither supplier asserts that arbitrary modular data classifies a
category; the complete invariant here uses the type-A reconstruction.

### From PivotalSpherical and ConcreteFusionCategories

PivotalSpherical §3.3 supplies split simple families, §8.1 pointed
graded carriers and gauge transport, Layer 9 the universal grading and
Layer 10 the pivotal/spherical/ribbon comparisons. The based ring is
Tau Ceti's: `TauCeti.SplitK0.simpleBasis` and `TauCeti.fusionCoeff`,
with the duality involution of `TauCeti/CategoryTheory/Semisimple/Rigid.lean`.
ConcreteFusionCategories §§0.1–0.2 supply pointed cochain transport,
and §§2.1–2.2 abelian cocycles, quadratic forms and pointed ribbon
data. Their general pointed classification remains there; §0.2 here
adds the cyclic action on nonpointed type-A models.

### From the remaining algebraic and categorical suppliers

CohomologyOfGroups §6.1 supplies normalized cochains and their
cohomology comparison. TemperleyLieb §7.1 supplies the linear additive
idempotent-completion machinery; FiniteTensorAndExactModuleCategories
§0.4 supplies the finite Deligne product used for the factorization.
Use Mathlib's linear monoidal/ braided categories, functors, natural
transformations, equivalences, scalar powers and finite group actions.

## References

- [EGNO] Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*,
  AMS 2015, [publisher](https://bookstore.ams.org/surv-205/),
  §8.27.5 for categorification questions, §8.4 for cyclic braided
  categories and §8.10 for ribbon/spherical comparisons.
- [CGY] Creutzig, Gannon and Yang,
  [*Classification and VOA reconstruction of braided fusion categories
  of type sl_N*](https://arxiv.org/abs/2611.41450), arXiv v1,
  30 November 2026: Theorem 2.1.2 and Corollary 2.1.3; §§2.2–2.3;
  Theorem 2.4.2 and Proposition 2.4.3; Theorems 2.5.1–2.5.2 and
  Corollaries 2.5.3–2.5.4. The locators refer to this version.
- [FMR] Feng, Ming and Rowell,
  [*Reconstructing Braided Subcategories of SU(N)_k*](https://arxiv.org/abs/2202.00121),
  arXiv v2, 26 April 2022: Proposition 3.1 and Corollary 3.2;
  §3.6; Theorems 4.1, 5.1, 5.3–5.4, Lemma 5.5 and Theorem 5.6;
  §5.1's cyclic cocycles.
  In the sign-twist braiding correction use `s₀^(ij)`, not the printed
  `s₀^(i+j)`; normalization and both hexagons pin that correction.
- Kazhdan and Wenzl, *Reconstructing monoidal categories*, Advances in
  Soviet Mathematics 16, Part 2 (1993), 111–136. The reconstruction
  interfaces above are the explicit statements in [CGY] and [FMR].
