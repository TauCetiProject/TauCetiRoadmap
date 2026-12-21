# Roadmap: composition series of weakly group-theoretical fusion categories

**Summary.** This roadmap constructs central and composition series for weakly
group-theoretical fusion categories over an algebraically closed field of
characteristic zero.  A central step is recorded in the Drinfeld centre by a
Tannakian subcategory `Rep(G)` whose de-equivariantized Müger centralizer is
the centre of the preceding category.  The factors of a composition series
are finite simple groups.  Natale's Jordan–Hölder theorem proves that their
isomorphism classes, with multiplicity, and the length of the series are
independent of the chosen series and are Morita invariants.

The roadmap then computes these invariants for extensions and
equivariantizations, nilpotent semisimple Hopf algebras, group-theoretical
categories, Drinfeld centres and twisted doubles.  It consumes the existing
group Jordan–Hölder implementation and the categorical suppliers listed
below.  It does not reprove group composition theory, the classification of
weakly group-theoretical cores, or braid-image property F.

## Conventions and supplier boundary

- Work over an algebraically closed field `k` of characteristic zero.  Fusion
  categories are finite split semisimple rigid `k`-linear monoidal categories
  with simple tensor unit.
- For `Vec_G^ω`, take a finite group and a normalized multiplicative scalar
  3-cocycle `ω:G³→kˣ`. Coboundary changes carry their gauge equivalence.
  The bicrossed-product cocycle below is the specified Kac cocycle, not an
  arbitrary 3-cocycle; twisted doubles use the actual quasi-Hopf model.
- A `G`-extension carries a specified faithful grading and an identified
  neutral component.  An equivariantization carries the coherent finite-group
  action.  These witnesses are data, not consequences of equality of
  Frobenius–Perron dimensions.
- A fusion category is nilpotent when it admits a finite tower of faithful
  group extensions from `Vect`.  It is weakly group-theoretical when it is
  Morita equivalent to a nilpotent fusion category, and solvable when the
  nilpotent witness can use cyclic groups of prime order.  The predicates and
  their closure properties are supplied by `FusionArithmeticAndLifting`
  §§0.1–0.2; this roadmap does not redefine them.
- For a braided fusion category `B` and a Tannakian subcategory
  `E ≃ Rep(G)`, write `E′` for the Müger centralizer and `(E′)_G` for its
  de-equivariantization.  A statement that `(E′)_G ≃ Z(D)` includes an actual
  braided equivalence. Write `B_G⁰` for the neutral component of the
  crossed de-equivariantization of `B`. Strict extension inclusions use `⊊`,
  while a general fusion-subcategory inclusion uses `⊆`.
- `ExactSequencesOfTensorCategories` §§0.1–0.2, 1.1 supplies normal tensor
  functors, tensor kernels and their equivariantization examples. A restricted
  de-equivariantization functor must use that normality carrier.  No second normality predicate is introduced here.
- The contracts consumed from `FusionArithmeticAndLifting` and
  `ExactSequencesOfTensorCategories` are identified by roadmap name and
  numbered section in the consuming prose and "Exact supplier contracts".
- Tau Ceti already provides `TauCeti.GroupCompositionSeries`, its factor
  multiset `Multiset TauCeti.IsoClass`, `TauCeti.GroupCompositionSeries.factors_eq`,
  `TauCeti.compositionFactors` and `TauCeti.compositionLength`.  `Suggested.lean` packages exactly this output shape
  as a reusable factor profile and proves the group specialization.

## Layer 0: nilpotent and central series

### 0.1 Extension series, refinements and composition series

For a nilpotent fusion category `C`, consume the extension-tower carrier
from `FusionArithmeticAndLifting` §0.1 and impose the following refinement
conditions on a finite tower

`Vect = C₀ ⊊ C₁ ⊊ ⋯ ⊊ Cₙ = C`

in which `Cᵢ` is a specified faithful `Gᵢ`-extension of `Cᵢ₋₁` and
every `Gᵢ` is nontrivial. Faithfulness then makes every inclusion strict.
Allow the empty tower for `Vect`, with empty factor multiset and length zero.
Define a refinement by an endpoint-preserving order embedding of the old
tower into a longer tower. Every inserted step has a faithful extension
witness with a nontrivial group, compatible with the original grading on
the subdivided interval. A composition series has no proper refinement.

This section owns the needed grading/refinement correspondence. For a
faithful `G`-grading with neutral component `D` and `N ◁ G`, construct
`C_N=⊕_{g∈N}C_g`, its faithful `N`-extension of `D` and the faithful
`G/N`-extension of `C_N`. Conversely identify compatible coarsened faithful
gradings with neutral component containing `D` with normal subgroups of `G`.
Prove that the refinement factors and their extension witnesses agree.
For a compatible coarsening, specify a surjective homomorphism `q:G→Q`
and require each new degree to be `q` of the original degree. Its neutral
subcategory is exactly `C_ker(q)`. A proper inserted step has
`1⊊ker(q)⊊G`; either endpoint would introduce a forbidden trivial step.

Source: [Natale] Proposition 2.1 and its following remark; this is not
assumed from a supplier that only defines grading components.

Prove that the series is a composition series exactly when every `Gᵢ` is a
simple group.  Refine each finite factor group by its native group composition
series and prove existence of a categorical composition series.  The proof
must use the correspondence between intermediate extension subcategories and
normal subgroups; equality of FP dimensions alone does not construct the
intermediate categories.

*Check:* `Vect ⊊ Vec_(ℤ/2)` has one simple factor. Inserting a repeated
`Vect` by a trivial-group extension is inadmissible. The empty `Vect` tower
is a composition series of length zero and has no nontrivial refinement.
This convention excludes trivial extension steps in [Natale] Definition 3.1.

The extension towers this section refines come from `FusionArithmeticAndLifting`
§0.1; see "Exact supplier contracts".

*Needs:* FusionExtensionsAndBrauerPicard §2.1; ConcreteFusionCategories
§§0.1, 4.1; Tau Ceti `TauCeti.GroupCompositionSeries` and
`TauCeti.GroupCompositionSeries.extension`.

Source: [Natale] Definition 3.1,
Lemma 3.2, Remark 3.3 and Example 3.4.

### 0.2 Central series in Drinfeld centres

For a weakly group-theoretical fusion category `C`, define a central series
to consist of fusion categories `Vect = C₀, C₁, …, Cₙ = C` and, for every
step, a Tannakian subcategory `Eᵢ ≃ Rep(Gᵢ)` of `Z(Cᵢ)` together with a
braided equivalence

`(Eᵢ′)_{Gᵢ} ≃ Z(Cᵢ₋₁)`.

Its length is `n` and its factors are the specified finite groups `Gᵢ`.
Define equivalence of two central series by a bijection between their steps
and group isomorphisms between the matched factors.  Define a composition
series by requiring every factor group to be nontrivial and simple.  Keep factor
isomorphisms, rather than cardinalities, in the interface: nonisomorphic
simple groups may have the same order.

Allow the empty central composition series up to endpoint tensor equivalence.
Prove that a composition series has length zero exactly when its endpoint
is tensor equivalent to `Vect`. Use §0.4, Morita invariance of FP dimension
and faithful-extension dimension multiplication to derive
`FPdim(Cᵢ)=|Gᵢ|·FPdim(Cᵢ₋₁)`. Nontrivial factors increase this positive
dimension, so a `Vect` endpoint has no positive-length composition series.
Central terms are not asserted to form a chain of fusion subcategories.

The extension towers and the weakly-group-theoretical and nilpotent predicates
used here come from `FusionArithmeticAndLifting` §§0.1–0.2; see "Exact supplier contracts".

*Needs:* §0.4; TensorMoritaAndCentres §§3.1–3.3;
TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2;
BraidedFusionAndModularData §0.1.

Source: [Natale] Definition 3.5.

### 0.3 Comparison with nilpotent series

From a nilpotent extension series construct the corresponding central series
using the extension-to-central-step theorem of §0.4, which gives the actual
Tannakian subcategory and braided equivalence at every step.
Prove that the factor groups agree step by step and that a nilpotent series is
a composition series exactly when the induced central series is one.  This
identifies the new definition with §0.1 on its overlap and proves existence
for every weakly group-theoretical category after transport along a Morita
witness.

The nilpotent predicate compared here comes from `FusionArithmeticAndLifting`
§0.2; see "Exact supplier contracts".

*Needs:* §§0.1–0.2, 0.4;
TensorMoritaAndCentres §§2.2, 3.2–3.3.

Source: [Natale] Remark 3.6 and the
characterization recalled immediately before Definition 3.5.

### 0.4 Group extensions and central steps

For fusion categories `C,D` over algebraically closed characteristic-zero
`k` and a finite group `G`, prove the following equivalence, with witnesses:

- `C` is categorically Morita equivalent to a fusion category carrying a
  faithful `G`-grading with identified neutral component `D`;
- `Z(C)` contains a Tannakian subcategory `E` with a specified symmetric
  equivalence `E≃Rep_k(G)` and a specified braided equivalence
  `(E′)_G≃Z(D)`.

In addition, own the following existence theorem, whose input does not
include `D`: for any fusion category `C`, finite group `G` and Tannakian
`E⊆Z(C)` with a specified symmetric equivalence `E≃Rep_k(G)`, construct
a fusion category `D₀`, a fusion category `C′` with a specified faithful
`G`-grading, a tensor equivalence `C′ₑ≃D₀`, a categorical Morita witness
`C∼C′`, and a braided equivalence `(E′)_G≃Z(D₀)`.

Own the preparatory Morita reduction: transport `E` to `Z(C′)` so that
its forgetful image in `C′` consists of sums of the tensor unit. Construct
this reduction from the regular algebra of `E`, an indecomposable exact
module component and the associated algebra-bimodule category, and prove
the central transport and regular-module trivialization. Apply [ENO]
Proposition 2.9(i) to obtain the actual neutral fusion category, then
2.9(ii) to obtain its centre comparison. The regular-algebra reduction
is a local construction target; Theorem 1.3 alone, which quantifies a
given `D`, is not used as an existence theorem for an unspecified `D₀`.

When `C` is weakly group-theoretical, prove `C′` is weakly group-theoretical
by Morita invariance and `D₀` is weakly group-theoretical by fusion-subcategory
closure from `FusionArithmeticAndLifting` §0.2. Construct a composition
series for `D₀` using §0.3. These witnesses supply the common smaller
category and its series in §2.1.

Construct both directions, not merely an equality of FP dimensions. In the
forward direction with `C` itself a `G`-extension, produce these data in
`Z(C)` before any Morita transport. In the reverse direction, produce the
graded fusion category, its neutral-component identification and Morita
witness. This is the supplier for §§0.3, 2.1 and 3.1, owned here.

For the forward construction use the relative centre `Z_D(C)` of the
specified graded category: its neutral component is `Z(D)`, it carries
the coherent `G`-crossed structure, and `Z(C)≃Z_D(C)^G`. Track the
canonical `Rep(G)` and identify its centralizer de-equivariantization
with that neutral component. This is the centre theorem for a graded
category, not merely the Morita-centre equivalence. In the reverse
construction, a neutral category first known to be Morita equivalent to
`D` must be replaced by `D` through the graded algebra-bimodule transport
of the graded Morita-transport lemma in [ENO] §3; preserve the faithful
grading and the resulting Morita witness. These constructions remain targets.

*Needs:* TensorMoritaAndCentres §§2.2, 3.1–3.3;
TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2;
FusionExtensionsAndBrauerPicard §2.1; BraidedFusionAndModularData §0.1.

Source: [ENO] Proposition 2.9(i)–(ii), Theorem 1.3 and its §3 proof; [GNN] §3 for the relative
centre, its equivariantization and the canonical centralizer identification;
[Natale] immediately before
Definition 3.5 and Remark 3.6.

### 0.5 Hopf composition factors and central exact sequences

Own the Hopf composition-series prerequisites needed for §3.2. Consume
the normal Hopf-subalgebra, normal Hopf-ideal and Hopf quotient/cokernel
carriers from `ExactSequencesOfTensorCategories` §1.3. For a normal
subalgebra `A` of a finite-dimensional Hopf algebra `H`, use the quotient
`H/HA⁺` with its canonical Hopf projection and cokernel identification.
Do not introduce a second adjoint-normality predicate or quotient carrier.
Define composition factors recursively by splitting at `k⊊A⊊H`, with
terminal factors the nontrivial simple Hopf algebras. Prove existence and
choice independence up to a bijection carrying Hopf-algebra isomorphisms;
retain Hopf factors rather than replacing them by simple groups.
Use a reduced convention: discard one-dimensional factors and give `k`
the empty factor family. State this normalization explicitly when comparing
with the categorical empty tower, rather than silently assigning it length one.

Source: [HopfJH] Definition 1.1 and Theorem 1.2; the reduced unit convention
is our explicit normalization of the recursive definition.

Construct here the fusion-category structure on the actual category
`Rep_k(H)` of finite-dimensional left modules for a finite-dimensional
semisimple Hopf algebra `H` over the global algebraically closed
characteristic-zero field. Morphisms are `H`-linear maps. Use the tensor
product over `k` with action induced by `Δ` and the counit representation
as tensor unit; prove the associativity and unit coherence and bilinearity.
The unit is one-dimensional and simple, with endomorphism algebra `k`.
Finite-dimensional module theory makes this a finite `k`-linear abelian
category, and semisimplicity of `H` makes every object semisimple; algebraic
closedness gives the split simple-object endomorphism algebras.
Use the usual vector-space dual with antipode-induced left action and
inverse-antipode-induced right action, including the evaluation and
coevaluation maps and triangle identities, to construct rigidity.
For the convention allowing a possibly nonbijective antipode, first use
finite dimensionality to obtain its bijectivity. These data prove the fusion
axioms, rather than assuming that a pointed-category or grading supplier
already constructs `Rep_k(H)`. This local carrier supplies §§0.6 and 3.2;
semisimplicity alone does not assert weak group-theoreticity or nilpotence.

Source: [EGNO] Definition 1.8.5 and the equivalent conditions in 1.8.6
(pp. 9–10), Definition 4.1.1 (p. 65), the representation construction in
§5.2 (pp. 92–93), Corollary 5.3.7 (p. 95) and Proposition 5.3.15
(pp. 96–97). The fusion-structure assembly is a local target.

For semisimple `H` over `k` in the global characteristic-zero scope, prove
the correspondence between faithful gradings of `Rep(H)` and central exact
sequences `k→k^G→H→H̄→k`, with identified neutral category `Rep(H̄)`.
Include the central injection, quotient identification and actual grading
witness.

Source: [GN] Theorem 3.8 and its proof; [Natale] §5.2.
In the central Hopf/grading comparison, construct nonzero pairwise
orthogonal central idempotents `p_g` with `Σ_g p_g=1`,
`Δ(p_g)=Σ_{ab=g}p_a⊗p_b` and `S(p_g)=p_(g⁻¹)`. Their span is the
actual central injection `k^G→H`; `H_g=p_g H` encodes the grading and
`H/H(k^G)⁺` identifies the neutral representation category.
For `kG` and `k^G`, prove that the reduced Hopf factors are respectively
the group algebras and dual group algebras of the native group factors.

The Hopf exact sequences this section reads come from
`ExactSequencesOfTensorCategories` §1.3; see "Exact supplier contracts".

*Needs:* FusionExtensionsAndBrauerPicard §2.1; ConcreteFusionCategories §0.1;
Tau Ceti `TauCeti.GroupCompositionSeries`.

### 0.6 Matched pairs and bicrossed-product Morita witnesses

For finite groups `F,Γ`, define mutual actions `s▷x∈F` and `s◁x∈Γ`
with identity normalizations and matched-pair identities
`s▷(xy)=(s▷x)((s◁x)▷y)` and
`(st)◁x=(s◁(t▷x))(t◁x)`. Construct the group `F⋈Γ` on `F×Γ` by
`(x,s)(y,t)=(x(s▷y),(s◁y)t)` and prove its group laws.

For normalized compatible cocycles `σ:F×F→(k^Γ)ˣ` and
`τ:Γ×Γ→(k^F)ˣ`, construct the Hopf algebra `H=k^Γ {}^τ#_σ kF`
with the explicit action-dependent cocycle equations. Its basis operations
must agree with
`(δ_s#x)(δ_t#y)=δ_{s◁x,t}σ_s(x,y)(δ_s#xy)` and
`Δ(δ_s#x)=Σ_{ab=s}τ_x(a,b)(δ_a#(b▷x))⊗(δ_b#x)`.
For `s,t,u∈Γ` and `x,y,z∈F`, specify the cocycle and mixed conditions:

`σ_(s◁x)(y,z)σ_s(x,yz)=σ_s(xy,z)σ_s(x,y)`,
`τ_x(st,u)τ_(u▷x)(s,t)=τ_x(t,u)τ_x(s,tu)`,
`σ_(st)(x,y)τ_(xy)(s,t)=τ_x(s,t)τ_y(s◁(t▷x),t◁x)`
`·σ_s(t▷x,(t◁x)▷y)σ_t(x,y)`.

Require unit normalizations for each cocycle, `σ_1(x,y)=1` and
`τ_1(s,t)=1`. Two separately normalized cocycles do not supply the mixed
condition. With `a=π(a)p(a)` in `F⋈Γ`, fix
`ω(a,b,c)=τ_(π(c))(p(a)◁π(b),p(b))σ_(p(a))(π(b),p(b)▷π(c))`.
Its restrictions to `F³` and `Γ³` are trivial. Use the resulting algebra
`kF` in `Vec_(F⋈Γ)^ω` and its module category to construct the tensor-dual
comparison with `Rep(H)`; changing the cocycle representative must carry
the corresponding restriction-trivializing cochain.

Prove the abelian exact sequence `k→k^Γ→H→kF→k`, construct the Kac
3-cocycle `ω(σ,τ)` on `F⋈Γ`, and exhibit a categorical Morita witness
`Rep(H)∼Vec_(F⋈Γ)^ω`. Include the algebra/module-category realization
and its tensor dual; group order alone is not a Morita witness.

*Needs:* §0.5; ConcreteFusionCategories §§0.1, 4.1;
TensorMoritaAndCentres §§1.1–1.2, 2.2.

Source: [HopfJH] §5 abelian-extension example for the basis formulas;
[GT-Hopf] introduction's theorem on exact factorizations and §4 for the
explicit monoidal equivalence; [Natale] §5.3 and Example 5.4.

## Layer 1: de-equivariantization exchange lemmas

### 1.1 Restriction away from the kernel

Let `E ≃ Rep(G)` be Tannakian in a braided fusion category `B`, and let
`F : B ⥤ B_G` be the canonical de-equivariantization functor.  For a fusion
subcategory `D` with `D ∩ E = Vect`, prove that `F|D` is a tensor equivalence
onto its image.  If the image lies in the neutral component `B_G⁰`, prove
`D ⊆ E′` and that the restricted equivalence is braided.

The proof must invoke normality and the actual tensor kernel of `F`; a
dimension count or faithfulness alone does not establish fullness.  The
normality and tensor-kernel carriers are consumed from
`ExactSequencesOfTensorCategories` §§0.1–0.2, 1.1.

See "Exact supplier contracts" for the normality and tensor-kernel inputs.

*Needs:* TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2;
BraidedFusionAndModularData §0.1.

Source: [Natale] Proposition 4.2 and
Lemma 2.3.

### 1.2 Prime Tannakian exchange

Let `p` be a prime and let `E ≃ Rep(G)` and `K ≃ Rep(L)` be Tannakian
subcategories of the same FP dimension `p` in a braided fusion category `B`.
Under `E ∩ K = Vect` and
`K ∩ E′ = Vect`, construct a braided equivalence between the two neutral
de-equivariantizations `B_G⁰ ≃ B_L⁰`.  Retain the embeddings and the induced
regular algebras; an abstract equality of dimensions is not the conclusion.

*Needs:* §1.1; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2;
BraidedFusionAndModularData §0.1.

Source: [Natale] Lemma 4.1.

### 1.3 Nested Tannakian de-equivariantization

Suppose `E ≃ Rep(G)` is contained in `J ≃ Rep(G₁)` inside a braided fusion
category, with a specified normal subgroup `L ◁ G₁` and `G = G₁/L`.
Construct the induced Tannakian subcategory
`J_G ≃ Rep(L)` in the de-equivariantized centralizer and prove the iterated
comparison

`B_{G₁}⁰ ≃ (B_G⁰)_L⁰`.

Record all crossed actions and braided equivalences.  This is the categorical
analogue of passing through a normal subgroup and supplies the refinement
step needed by Jordan–Hölder.

*Needs:* TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2;
FusionExtensionsAndBrauerPicard §4.1.

Source: [Natale] Lemma 4.3.

### 1.4 Minimal stable subcategories of a crossed category

For a `G`-crossed braided fusion category and a nontrivial `G`-stable fusion
subcategory containing no proper nontrivial fusion subcategory, prove that it
is either contained in the neutral component or is pointed of prime dimension.
In the second case identify its invertible group with a normal subgroup of
`G`.  Construct the supporting faithful grading; do not infer pointedness
merely from integrality.

*Needs:* TensorGroupActionsAndEquivariantization §§3.1–3.2;
FusionExtensionsAndBrauerPicard §§2.1, 4.1.

Source: [Natale] Lemma 2.4 and
Proposition 2.5.

## Layer 2: categorical Jordan–Hölder

### 2.1 Common refinement step

Given the final Tannakian factors `Rep(G)` and `Rep(L)` of two central
composition series of the same category, split into the source's three cases:
the subcategories coincide; their exchanged images are pointed of prime
dimension; or they centralize one another and generate `Rep(G × L)`.
In the centralizing case, this section owns the product lemma: if the two
Tannakian subcategories centralize each other and intersect in `Vect`, the
tensor-product functor gives a symmetric equivalence from their Deligne
product to the generated subcategory, identifying it with `Rep(G×L)`.
Prove full faithfulness and essential surjectivity, not just a dimension count.
Use §§1.1–1.4 and the existence theorem of §0.4 for the generated
Tannakian category `J≃Rep(G×L)` to construct an actual fusion category
`D₀` with `Z(D₀)≃Z(C)⁰_(G×L)`, together with a Morita witness from
`C` to a faithful `(G×L)`-extension of `D₀`. The weakly-group-theoretical
closure argument in §0.4 proves `D₀` is weakly group-theoretical, so §0.3
provides its composition series and factors `S₁,…,Sᵣ`. These are factors
of `D₀`, not of its Drinfeld centre. Compare the two predecessor series
with the series induced by the central steps with factors `L` and `G`
over `D₀`; both inductions have strictly smaller actual series length. Allow the common smaller series to be
empty (`r=0`) and handle `Vect` endpoints before taking final factors;
no positive-length common series is assumed.

Source: the centralizing case in [Natale]
Theorem 4.4; the product lemma is a local target, not an unnamed supplier.

*Needs:* §§0.2–0.4, 1.1–1.4; BraidedFusionAndModularData §0.1.

Source: the proof of [Natale] Theorem 4.4.

### 2.2 Jordan–Hölder theorem

Prove that any two composition series of a weakly group-theoretical fusion
category have equal length and equivalent factor families: there is a
bijection of steps and a group isomorphism for every matched pair.  Package
the result as a `FactorProfile` whose factors are a `Multiset TauCeti.IsoClass` and
whose cardinality is the length.  This profile is independent of all choices
and invariant under tensor equivalence and categorical Morita equivalence.

The conclusion is not an ordered list and not merely a multiset of group
orders.  `Suggested.lean` checks the exact profile interface against Tau
Ceti's native group Jordan–Hölder factors.

The closure properties of the weakly-group-theoretical predicate used here come
from `FusionArithmeticAndLifting` §0.2; see "Exact supplier contracts".

*Needs:* §2.1; TensorMoritaAndCentres §§2.2, 3.2–3.3; Tau Ceti
`TauCeti.GroupCompositionSeries.factors_eq`.

Source: [Natale] Theorem 4.4
and the opening of §5.

### 2.3 Length and solvability

Introduce proposed categorical names compositionFactors C and
compositionLength C for the factors and length from §2.2; these are not
existing pinned declarations and are distinct from the native group API.  Prove
that a weakly group-theoretical category is solvable exactly when every
composition factor is a cyclic group of prime order.  For weakly group-theoretical `D`, a finite `G`, a Tannakian
`E≃Rep(G)` in `Z(C)` and an actual braided equivalence `(E′)_G≃Z(D)`,
prove that `C` is weakly group-theoretical and its length equals the sum of
the native group composition length of `G` and the categorical length of `D`.
Use §0.4 to realize the central step as an extension up to Morita equivalence,
and §0.1 to refine the group factor before concatenating series.
Prove that the opposite tensor category has the same factor profile using
its Morita witness with `C`; do not confuse it with opposite arrows.

The solvable predicate used here comes from `FusionArithmeticAndLifting` §0.2; see "Exact supplier contracts".

*Needs:* §§0.1, 0.3–0.4, 2.2;
TensorMoritaAndCentres §2.2.

Source: solvability in [Natale] opening of §5;
the central-step length formula is derived from [Natale] subsection 5.1 using §0.4;
opposite-tensor invariance is in the proof of Corollary 5.5.

## Layer 3: computations and comparisons

### 3.1 Extensions and equivariantizations

If `C` is a `G`-extension or `G`-equivariantization of a
weakly group-theoretical category `D`, prove that the factor profile of `C`
is the multiset sum of the native group composition factors of `G` and the
factor profile of `D`.  Deduce

`ℓ(C) = TauCeti.compositionLength G + ℓ(D)`,

where `ℓ` is the proposed categorical composition length.
The cited source states the group-theoretical `D` case; the same proof
extends to weakly group-theoretical `D` using §0.4 and the closure witness
from `FusionArithmeticAndLifting` §0.2. This is an explicit generalization,
not a claim that Corollary 5.1 already has the wider signature.

For equivariantization, construct the crossed-product category and its Morita
witness; do not identify extension and equivariantization directly.

The weakly-group-theoretical closure input is
`FusionArithmeticAndLifting` §0.2; see "Exact supplier contracts".

*Needs:* §§0.1, 0.4, 2.2–2.3;
TensorGroupActionsAndEquivariantization §§1.1, 1.3;
FusionExtensionsAndBrauerPicard §4.2; `TauCeti.GroupCompositionSeries.factors_add`.

Source: [Natale] Corollary 5.1.

### 3.2 Nilpotent Hopf and group-theoretical examples

For a nilpotent semisimple Hopf algebra `H`, prove that its reduced Hopf
composition factors from §0.5 are the dual group algebras of the categorical
factors of `Rep(H)`, using the central-exact-sequence/faithful-grading
correspondence. The Hopf factors carry Hopf-algebra isomorphisms, not only
ordinary algebra isomorphisms.
For a finite group `G`, prove that `Vec_G^ω`, `Rep(G)` and every
group-theoretical category Morita equivalent to `Vec_G^ω` have exactly the
group composition factors of `G`.

For a bicrossed-product Hopf algebra from §0.6, use its specified Morita
witness to compute the categorical factors from the matched-pair group.  Include the source's symmetric-group family showing
that Hopf-algebra composition factors and categorical composition factors
can differ, even in length.  This negative control prevents an invalid
identification of the two theories. For the symmetric-group family
`H=k^(S_(n−1))#kC_n`, use `n≥6` when listing the simple Hopf factor
`k^(A_(n−1))`; its reduced Hopf length is `2+Ω(n)` while the categorical
length is 2. For `n=5`, the categorical factors are `A₅,ℤ/2`, but the Hopf
factors are `k^(ℤ/2), k^(ℤ/2), k^(ℤ/3), k^(ℤ/2), k(ℤ/5)`, with length 5,
because `A₄` is not simple. The `n=5` endpoint uses the group factors of `A₄`, which is not simple.

The Hopf exact sequences behind the reduced Hopf factors come from
`ExactSequencesOfTensorCategories` §1.3; see "Exact supplier contracts".

*Needs:* §§0.5–0.6, 2.2, 3.1; ConcreteFusionCategories §§0.1, 4.1.

Source: [Natale] Corollaries
5.2–5.3 and Example 5.4.

### 3.3 Centres and twisted doubles

Prove that the factor profile of the Deligne product is the multiset sum of
the two profiles.  Since `Z(C)` is Morita equivalent to `C ⊠ Cᵒᵖ`, deduce that
every factor of `C` occurs twice in `Z(C)` and that

`ℓ(Z(C)) = 2 · ℓ(C)`, where `ℓ` is the proposed categorical length.

For twisted doubles, prove that a braided equivalence
`Rep(D^ω(G)) ≃ Rep(D^η(L))` forces `G` and `L` to have the same composition
factors with multiplicity and the same length.  State this as a necessary
condition only; no converse is asserted.

*Needs:* §§2.2–2.3; PivotalSpherical §§6.4, 11.1–11.4;
TensorMoritaAndCentres §§3.1–3.3; QuasiHopfAlgebrasAndTwists §4.2.

Source: Deligne-product additivity in the opening of [Natale] §5.4;
centre doubling and twisted-double implication in Corollaries 5.5–5.6.

## Checks

- For `Vec_G^ω`, a categorical composition series induced from a group
  composition series has the same `Multiset TauCeti.IsoClass` under every compatible refinement into nontrivial simple factors.
- For a solvable category every factor is cyclic of prime order, but the
  ordered sequence of primes is not canonical.
- `Rep(G)` and `Vec_G` have the same factor profile although they need not be
  tensor equivalent; this checks Morita rather than tensor invariance.
- The Drinfeld centre doubles multiplicities and length, not the isomorphism
  class of the category itself.
- The bicrossed-product example of §3.2 keeps Hopf and categorical factors
  distinct.

## Completion and native-contract boundary

Full completion includes all original categorical Jordan–Hölder and Layer 3
applications, together with the central-step, Hopf and bicrossed-product prerequisites
in §§0.4–0.6.
The wider extension theorem and central-step length formula are labelled
derived statements. No implication from group-factor arithmetic alone to
categorical Morita equivalence is used.

`Suggested.lean` retains proved sanity checks of the output profile and
its native group specialization. It does not prove categorical Jordan–Hölder.
At the recorded pin the following headline contracts cannot yet be stated
with actual categorical carriers: §2.2 needs fusion categories and central
composition series with Tannakian/de-equivariantization witnesses; §2.3
needs that series carrier and the solvable-category predicate; §3.1 needs
faithful extensions, coherent actions and Morita witnesses; §3.3 needs the
Deligne product, Drinfeld centre and their categorical comparison carriers.
Do not introduce arbitrary predicates or redundant `sorry` group lemmas to
simulate those missing interfaces. The actual mathematical contracts and
hypotheses remain in the numbered sections above.

## Scope and ownership

- **Owned here.** Nilpotent extension-series refinements; central series of
  weakly group-theoretical fusion categories; the exchange lemmas needed for
  their refinements; categorical Jordan–Hölder uniqueness; the resulting
  factor profile, length and the applications in Layer 3; the central-step
  bridge and neutral-category existence in §0.4, Hopf fusion-category carrier and composition-series
  prerequisites in §0.5 and matched-pair/Morita
  construction in §0.6 needed for those applications.
- **Consumed.** Group composition series and group Jordan–Hölder from Tau
  Ceti; weakly-group-theoretical predicates and closure from
  FusionArithmeticAndLifting §§0.1–0.2; normal tensor functors from
  ExactSequencesOfTensorCategories §§0.1–0.2, 1.1; actions, de-equivariantization, Morita
  centres, crossed extensions and group-theoretical models from their named
  roadmaps.
- **Not owned.** The core classification or braid-image property F for weakly
  group-theoretical braided categories (BraidedFusionWittAndCores §4.3 and
  its core-classification scope); general exact-sequence classification; Hopf-algebra
  extensions beyond the specific prerequisite contracts in §§0.5–0.6.
- **Excluded.** A Jordan–Hölder theorem for arbitrary fusion categories or
  arbitrary finite tensor categories.  The primary theorem is specifically
  for weakly group-theoretical fusion categories.

## Exact supplier contracts

- Tau Ceti `TauCeti.GroupCompositionSeries`,
  `TauCeti.GroupCompositionSeries.jordan_holder`,
  `TauCeti.GroupCompositionSeries.factors`,
  `TauCeti.GroupCompositionSeries.factors_eq`, `TauCeti.compositionFactors`,
  `TauCeti.compositionLength`, `TauCeti.GroupCompositionSeries.factors_add`
  and `TauCeti.IsoClass` supply group-factor classes with multiplicity.
- `TensorGroupActionsAndEquivariantization` §§1.1, 1.3, 2.1–2.2 and 3.1–3.2
  supply coherent actions, crossed products, equivariantization,
  de-equivariantization and braided crossed structures.
- `TensorMoritaAndCentres` §§2.2 and 3.1–3.3 supply Morita witnesses and
  braided transport of Drinfeld centres.
- `ConcreteFusionCategories` §§0.1 and 4.1 supplies pointed and
  group-theoretical categories with actual Morita witnesses.
- `FusionExtensionsAndBrauerPicard` §§2.1 and 4.1–4.2 supplies faithful
  extension components, crossed extensions and crossed products.
- `FusionArithmeticAndLifting` §§0.1–0.2 supplies
  extension towers and weakly-group-theoretical, nilpotent and solvable
  predicates with closure. Consumed by §§0.1–0.3, 2.2–2.3 and 3.1.
- `ExactSequencesOfTensorCategories` §§0.1–0.2, 1.1
  supplies normal tensor functors and tensor kernels; §1.3 supplies normal
  Hopf-subalgebra, normal Hopf-ideal, quotient/cokernel and exact-sequence
  contracts. Consumed by §§0.5, 1.1 and 3.2.
- `QuasiHopfAlgebrasAndTwists` §4.2 supplies the actual braided equivalence
  `Rep(D^ω(G))≃Z(Vec_G^ω)`; the ordinary Hopf double is insufficient.
- §§0.4–0.6 here supply the central-step bridge and neutral-category
  existence, the semisimple Hopf
  fusion-category carrier and the Hopf and
  bicrossed-product prerequisite contracts. These are mathematical targets,
  not already completed library providers.

## References

- [Natale] Sonia Natale, [*A Jordan–Hölder theorem for weakly
  group-theoretical fusion categories*](https://arxiv.org/abs/1506.00250v2),
  arXiv:1506.00250v2 (2015), especially §§2.3–5; published in
  Mathematische Zeitschrift 283 (2016), 367–379. Numbered locators here use
  arXiv v2; published numbering is not independently certified.
- [EGNO] Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*, AMS, 2015,
  §§1.8, 4.1, 4.14, 5.2–5.3, 7.12, 8.20 and 9.6–9.8.
- [ENO] Etingof, Nikshych and Ostrik, *Weakly group-theoretical and solvable
  fusion categories*, arXiv:0809.3031, Proposition 2.9(i)–(ii), Theorem 1.3 and its §3 proof; Advances in Mathematics
  226 (2011), 176–205. The numbered theorem locator refers to the arXiv version.
- [GNN] Gelaki, Naidu and Nikshych, [*Centers of graded fusion categories*](https://arxiv.org/abs/0905.3117v1), arXiv:0905.3117v1, §3; Algebra &
  Number Theory 3 (2009), 959–990.
- [GN] Gelaki and Nikshych, *Nilpotent fusion categories*, Advances in Mathematics
  217 (2008), 1053–1071; arXiv:math/0610726v2, Theorem 3.8 and its proof.

- [HopfJH] S. Natale, *Jordan–Hölder theorem for finite dimensional Hopf
  algebras*, arXiv:1407.0931v1; Proceedings of the AMS 143 (2015), 5195–5211.
  Definition 1.1, Theorem 1.2, the abelian-extension composition-factor
  example in §4 and the basis formulas in §5 use arXiv v1 numbering.
- [GT-Hopf] S. Natale, *On group theoretical Hopf algebras and exact
  factorizations of finite groups*, arXiv:math/0208054v1; Journal of Algebra
  270 (2003), 199–211. Introduction's exact-factorization theorem and §4.
