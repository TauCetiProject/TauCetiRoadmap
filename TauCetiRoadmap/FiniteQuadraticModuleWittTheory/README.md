# Roadmap: the Witt group of finite quadratic modules

**Summary.** Construct the Witt group of nondegenerate finite quadratic
modules on Tau Ceti's existing carriers. Develop anisotropic reduction,
the quotient and its universal property, the descended Gauss-sign map,
and the prime-primary classification. Compare this arithmetic group with
metric groups over an algebraically closed characteristic-zero field.
BraidedFusionWittAndCores owns the subsequent map to the categorical Witt
group and Ising computations. This is the successor explicitly named by
IntegralLattices, which supplies the native quadratic-module vocabulary.
Layer 0 constructs anisotropic representatives; Layer 1 constructs the
quotient and its Gauss invariant; Layer 2 classifies its prime components
and compares additive forms with multiplicative metric groups.

## Conventions

Use `TauCeti.FiniteQuadraticModule`, with quadratic map q:A→ℚ/ℤ and polar
pairing b(x,y)=q(x+y)−q(x)−q(y). In discriminant-form notation q is the
half-norm. Nondegeneracy is `A.IsNondegenerate`. Use the existing
`A.IsIsotropic H`, `A.IsLagrangian H` and `A.IsMetabolic`, including
quadratic vanishing on H; bilinear isotropy alone is insufficient.

Objects may have independent universes; use the native `shrink` and
`shrinkIsometry` to form one set-sized quotient. Equivalence of forms means
an actual `FiniteQuadraticModule.Isometry`. Witt equivalence is a different
relation on these forms. Orthogonal sum is the native `prod`, and negation
is the native `neg`. The zero object has a one-element underlying group.
No coefficient field is required for Layers 0–2, except the explicit
metric-group comparison in §2.2.

## Layer 0: anisotropic representatives on native carriers

### 0.1 Maximal isotropic reduction and comparison

For a nondegenerate A and quadratic-isotropic H, reuse the implemented
`orthogonalQuotient` with group H⊥/H, its projection, quadratic formula,
nondegeneracy and cardinality identity. Construct maximal isotropic
subgroups by finiteness, and prove that H is maximal exactly when its
orthogonal quotient is anisotropic, meaning q(x)=0 only for x=0.

For two maximal isotropic subgroups construct an isometry between their
orthogonal quotients, following DGNO Lemma A.31: reduce by the intersection
and use the nondegenerate pairing between the remaining subgroups.
Keep the chosen comparison maps; they are not asserted to obey a canonical
three-choice cocycle identity. Construct the iterated-reduction comparison
for nested isotropic subgroups, using the native quotient maps.
`maximal_isotropic_quotients_isometric` states the two-choice comparison
on the existing quadratic quotient and isometry carriers.

IntegralLattices 1G/1H identifies the same carriers and conventions.
The construction uses the implemented quadratic-module APIs directly.

*Needs:* Tau Ceti finite quadratic modules, orthogonal quotients and
finite-group APIs; Mathlib finite subgroups.

**Checks.** For nondegenerate A, the diagonal subgroup of A⊕(−A) is quadratic Lagrangian.
For q(x)=x²/4 on ℤ/2, the nonzero element is not isotropic. For two copies,
the diagonal is bilinear-isotropic but has q(1,1)=1/2, so it is not a
quadratic Lagrangian. These use the native metabolic predicates.

## Layer 1: the quotient and its invariants

### 1.1 Witt equivalence, group operations and universal property

Define A∼B when they have isometric orthogonal quotients for some
quadratic-isotropic subgroups. Prove reflexivity, symmetry and transitivity
through §0.1, and identify this with isometry of their anisotropic
representatives. `WittEquivalent` has the explicit reduction definition;
`wittEquivalent_trans` and `wittEquivalent_iff_isMetabolic` state
transitivity and the metabolic criterion on nondegenerate forms.
Construct the quotient (proposed name `FiniteQuadraticWittGroup`), with
sum induced by orthogonal sum, zero represented by the trivial form, and
inverse represented by −A. Give the unit, associativity, commutativity and
inverse comparisons on native forms before descending operations.

Prove [A]=0 exactly when A is metabolic. In particular, stable triviality
is not silently replaced by a chosen split hyperbolic presentation. Prove
[A]=[H⊥/H] for every quadratic-isotropic H. For every abelian group P,
an isometry-invariant rule on nondegenerate forms which is additive under
orthogonal sum and zero on metabolic forms factors uniquely through a
group homomorphism `FiniteQuadraticWittGroup →+ P`. Supply the factorization
and uniqueness, and compatibility with universe changes.

Source: DGNO §A.7.1, Lemmas A.31–A.32, Definition A.33, Remark A.34 and
Lemma A.35; DMNO §5.3.

*Needs:* §0.1; Mathlib quotient types, additive commutative groups and
additive homomorphisms; native product/negation and isometry APIs.

**Checks.** Metabolic representatives need not be trivial groups.
Witt equivalence does not assert isometry or equality of group orders.
The quotient map sends A⊕(−A) to zero with its displayed Lagrangian.

### 1.2 Descent of the Gauss-sign invariant

Use the already implemented `gaussSign`, taking values in ℤ/8, with
`gaussSign_prod`, `gaussSign_neg`, isometry invariance and metabolic
vanishing. Descend it by §1.1 to a homomorphism
`FiniteQuadraticWittGroup →+ ZMod 8`. Prove that its value on [A] is the
native sign and prove compatibility with isotropic reduction. The
metric-group comparison belongs to §2.2. Prove surjectivity using the native
discriminant form of A₁, whose sign is 1. This uses the proposed quotient
name of §1.1; the quotient type and this map are README targets, not
declarations of `Suggested.lean`.

This target does not prove the eighth-root Gauss-sum theorem again.
It does not identify the kernel with zero. The stronger prime-local Gauss
sum modulo positive rational factors of DGNO §A.7.2 retains magnitude
information; the normalized eighth-root sign alone does not.

*Needs:* §1.1; native `gaussSign`, `Isometry.gaussSign_eq`,
`gaussSign_prod`, `gaussSign_neg`, `gaussSign_eq_zero_of_isMetabolic`
and `gaussSign_zmodStandard_two`.

**Check.** On ℤ/5, q(x)=x²/5 has Gauss sum √5 and sign 0, but cannot be
metabolic because its order is not a square. Thus its Witt class is nonzero.
Translate this form to the native odd-cyclic pairing parameter 2, not 1.

## Layer 2: arithmetic classification and the pointed-category interface

### 2.1 Prime-primary Witt groups

Use the existing `primaryDecomposition` and native quadratic-module
classification to show that the Witt group is the direct sum of its
prime-primary subgroups. Prove isotropic reduction and anisotropic
representatives respect primary decomposition. Construct the isomorphisms
W(2)≅ℤ/8⊕ℤ/2, W(p)≅ℤ/4 for p≡3 mod 4, and
W(p)≅ℤ/2⊕ℤ/2 for p≡1 mod 4, for odd primes p. Supply actual generators,
relations, spanning and independence, not only cardinalities.

In the dyadic case use a= [ℤ/2,x²/4] and b=[ℤ/4,x²/8], with a of order
8 and b−a of order 2. For odd p use q_r(x)=r x²/p, with r=1 and a
specified quadratic nonresidue when two generators are needed. Translate
these to the native odd-cyclic pairing parameter 2r. Prove their orders
and independence through isotropic reduction and the full prime-local
Gauss invariant when needed; sign alone is insufficient. Give the sign
homomorphism on the generators and finite-support coordinates.

Source: DGNO §A.7, especially Propositions A.36 and A.38, and its earlier
anisotropic metric-group classification; DMNO §5.3 gives the displayed
prime-primary groups and generators.

*Needs:* §§0.1, 1.1–1.2; native `primaryDecomposition`, dyadic/odd-cyclic
forms, quadratic classification and Gauss sums; Mathlib finite direct sums,
`ZMod`, primes and quadratic residues.

**Checks.** The class a has order 8 and sign 1. The class b−a has sign 0
and is nonzero: its representative has order 8, which is not a square.
For 2b−2a, in (ℤ/4)²⊕(ℤ/2)² with
q(x,y,z,w)=(x²+y²)/8−(z²+w²)/4, the subgroup generated by
(1,1,1,0) and (0,2,1,1) is quadratic-isotropic of order 8, hence
Lagrangian in this nondegenerate group of order 64. For 8a use the
binary subgroup generated by 11110000, 11001100, 10101010 and 11111111:
it has order 16 and all weights divisible by 4, so it is Lagrangian
for q(x)=weight(x)/4 on (ℤ/2)⁸. These witness the relations separately
from the sign computation.

### 2.2 From additive quadratic forms to metric groups

Fix an algebraically closed characteristic-zero field k and a compatible
root-of-unity embedding ε:ℚ/ℤ→k× whose image is the torsion subgroup of k×.
A finite metric group is a finite abelian group A with Q:A→k× satisfying
Q(−x)=Q(x) and with nondegenerate polar bicharacter
B(x,y)=Q(x+y)/(Q(x)Q(y)). This is the nondegenerate version of the
pre-metric groups also used in ConcreteFusionCategories §2.1.
Send q to Q=ε∘q, and identify polar
pairings, nondegeneracy, isometries, orthogonal sums, negation and
quadratic-isotropic subgroups. Construct the inverse on finite metric
groups by deriving Q(nx)=Q(x)^(n²) from evenness and the polar identity,
proving their quadratic values have finite order, and using ε on torsion
units. Prove the resulting bijection on isometry classes and
isotropic reductions. Construct the metric-group Witt group independently
by the same isotropic-reduction relation and orthogonal-sum operations as
§§0.1–1.1, rather than defining it by transport along ε. Then prove the
induced isomorphism between the two Witt groups.

This section owns the arithmetic dictionary, not the construction of
pointed braided categories. Over ℂ with the standard exponential embedding,
compare the native Gauss sum and sign with the metric-group Gauss data.
For general k the dictionary needs ε; it does not assume a complex
positive square root or an analytic Gauss sum in k.

Source: DGNO §§2.11.1–2.11.3 and A.7; DMNO §5.3. The categorical
homomorphism and its injectivity are DMNO Proposition 5.17 and belong to
BraidedFusionWittAndCores §3.2.

*Needs:* §§0.1, 1.1–1.2; Mathlib roots of unity, torsion units and
algebraically closed fields; the native quadratic/polar pairing API.

## Scope and ownership

This roadmap owns the arithmetic Witt quotient, isotropic/anisotropic
reduction, its Gauss-sign homomorphism, prime-primary Witt relations and
the metric-group dictionary. Native finite quadratic modules, their
classification, metabolic predicates and Gauss sums remain in Tau Ceti;
IntegralLattices consumes them and names this successor. No dependency
runs back from IntegralLattices to this roadmap.

BraidedFusionWittAndCores consumes §§1.1, 2.1–2.2 for its injective map
to categorical Witt classes and Ising computations. ConcreteFusionCategories
owns the pointed braided categories and their metric-group comparison.
The mention of ConcreteFusionCategories §2.1 identifies shared terminology,
not a construction dependency. This roadmap does not consume either categorical roadmap, so the
arithmetic-to-categorical dependency has one direction.

## Exact supplier contracts

### From the Tau Ceti finite quadratic-module library

At the existing Tau Ceti dependency pin
`f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, use:

- `TauCeti/LinearAlgebra/FiniteBilinearModule/Quadratic/Basic.lean`:
  `TauCeti.FiniteQuadraticModule`; within its namespace, `Isometry`,
  `IsNondegenerate`, `IsIsotropic`, `IsLagrangian`, `prod`, `neg`, `shrink`
  and `shrinkIsometry`.
- `Quadratic/Quotient.lean` in that directory: `orthogonalQuotient`, its
  underlying equivalence and projection, quadratic formula, isometry
  transport, nondegeneracy and cardinality identity.
- `TauCeti/LinearAlgebra/FiniteBilinearModule/Metabolic.lean`:
  `TauCeti.FiniteQuadraticModule.IsMetabolic`, isometry invariance and square-order
  consequence. These are implementations, not targets to reprove.
- `TauCeti/LinearAlgebra/FiniteBilinearModule/GaussSum.lean`:
  `TauCeti.FiniteQuadraticModule.gaussSum`, `TauCeti.FiniteQuadraticModule.gaussSign`
  and the invariance, sum, negation
  and metabolic-vanishing results used by §1.2. The eighth-root theorem is
  already implemented.
- The primary decomposition and quadratic classification cited by
  IntegralLattices 1G/1H, including the existing odd-cyclic and dyadic
  generators. Section 2.1 constructs their relations in the new quotient;
  it does not reproduce their classification up to isometry.

## References

- Drinfeld, Gelaki, Nikshych and Ostrik, [On braided fusion categories I](https://arxiv.org/html/0906.0620),
  Selecta Mathematica 16 (2010), §§2.11 and A.7, Lemmas A.31–A.35 and
  Propositions A.36/A.38.
- Davydov, Müger, Nikshych and Ostrik, [The Witt group of non-degenerate braided fusion categories](https://arxiv.org/html/1009.2117),
  Journal für die reine und angewandte Mathematik 677 (2013), §5.3 and
  Proposition 5.17 for the categorical consumer.
- Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*, AMS, 2015,
  §8.27.1 motivates the Witt-group contribution. It is a survey locator,
  not a claim that every construction above is a numbered EGNO block.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
