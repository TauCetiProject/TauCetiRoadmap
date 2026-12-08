# Roadmap: generic quantum-group tensor comparisons and representative functions

**Summary.** This roadmap connects the existing generic quantum-group
representation category to its algebra of representative functions. For
finite semisimple root data over an algebraically closed field of
characteristic zero and a non-root-of-unity parameter with chosen
weight-lattice fractional powers, it constructs the coefficient Hopf
algebra O_q and proves a braided tensor equivalence between the
finite-dimensional type-1 U_q-modules and finite-dimensional O_q-comodules.
The R-form on O_q is defined by the locally finite R action on modules;
it does not require an algebraic R-matrix in U_q⊗U_q.

QuantumGroupsAtRootsOfUnity supplies the representation category,
braiding, ribbon structure and generic semisimplicity: its first three
layers apply beyond roots of unity. QuantumEnvelopingAlgebras supplies
the generic algebra and its comparison with the divided-power algebra.
KacMoodyPartII supplies highest-weight modules and complete reducibility.
NonsymmetricTannakaReconstruction supplies ordinary coends, finite duals
and the coquasitriangular reconstruction dictionary. Layer 0 compares
these representation models, Layer 1 compares the locally finite
R/pivotal operators, and Layer 2 constructs O_q and the comodule
equivalence. The generic category has infinitely many simple classes
for nonzero root data, so it is not a fusion category.

## Conventions

The datum (A,X,Y) is the full Cartan datum of QuantumEnvelopingAlgebras:
a_ij=⟨α_j,h_i⟩, q_i=q^{d_i}, K_i=K_{d_i h_i}, with X,Y in perfect
duality. It is of finite semisimple type: the simple roots span X⊗ℚ and
the Cartan matrix is positive definite after symmetrization. A simply
connected weight lattice P and any intermediate root lattice Q⊂X⊂P
are allowed; the lattice is not silently replaced by Q.

k is algebraically closed of characteristic zero, q∈k× has infinite order.
Normalize the W-invariant rational form on X by
(α_i,α_j)=d_i a_ij. Choose D>0 such that D(λ,μ) is integral for all
λ,μ∈X, and choose t∈k× with t^D=q. Write
b(λ,μ)=t^{D(λ,μ)}. This bicharacter, not an implicit analytic logarithm
or an unchosen root, supplies every Cartan factor. Its restriction to roots
agrees with q^{(α_i,α_j)}. Include the extensions needed for ρ, half the
sum of positive roots, in the same rational lattice and denominator.

Use left modules and exactly the coproduct of QuantumEnvelopingAlgebras:
Δ(E_i)=E_i⊗1+K_i⊗E_i,
Δ(F_i)=F_i⊗K_i⁻¹+1⊗F_i, Δ(K_y)=K_y⊗K_y.
A weight λ has K_y-eigenvalue q^{⟨λ,y⟩}; K_i therefore has eigenvalue
q_i^{⟨λ,h_i⟩}. Braiding is c=τR, with RΔ=Δ^op R and Cartan factor
b(λ,μ) on pairs of highest-weight vectors. Ribbon twist has the balancing
orientation θ_{V⊗W}=c_{W,V} c_{V,W}(θ_V⊗θ_W).
Source formulas using the opposite coproduct must be transported by the
flip, including the placement of E and F root vectors and R inverses.

## Layer 0: generic representation-model comparisons

### 0.1 The generic and divided-power models

Consume Rep_q(G) of QuantumGroupsAtRootsOfUnity 1.1 with its weight,
monoidal and rigid structures. For generic q, use the specialization
comparison U_q→k⊗_A U_A from QuantumEnvelopingAlgebras: every quantum
factorial is invertible, so divided powers are E_i^n/[n]_i! and
F_i^n/[n]_i!. Prove the algebra comparison is an isomorphism and
construct the resulting tensor equivalence with the finite-dimensional
type-1 subcategory of the existing FiniteHopfModuleCat. Compare its
forgetful functor, associators, unitors and both duals. Do not create
another type-1 representation category with incompatible module morphisms.
*Needs:* QEA 1.1–1.3 and 3.2; QuantumGroupsAtRootsOfUnity 1.1 and 3.1.

### 0.2 Highest weights and functorial comparisons

Consume the generic simple classification and isotypic decomposition
of QuantumGroupsAtRootsOfUnity 3.1–3.3 and KacMoodyPartII Layer 1.
Identify its simple Δ(λ) with V(λ), including highest vectors, weight
spaces and dual V(-w₀λ). Prove these identifications preserve tensor
multiplicity spaces and characters. Prove the carrier equivalence of
0.1 commutes with restriction along compatible root-datum isogenies
and scalar extension preserving q and the selected bicharacter b.

Changing a chosen root of q may change the braiding on weights outside
the root lattice; compare that change through b rather than asserting
a canonical braided equivalence. The generic parameter q=2 is handled
by the specialized integral algebra comparison, not a field map ℚ(v)→k.
*Needs:* 0.1, the suppliers' root-datum/scalar comparisons and characters.

## Layer 1: operator and pivotal comparisons

### 1.1 The locally finite R action

Consume Θ, D and c=τDΘ of QuantumGroupsAtRootsOfUnity 2.1–2.2.
Its normalized nilpotent factor has Θ_0=1⊗1 and
Θ_{α_i}=(q_i-q_i⁻¹)F_i⊗E_i, and D acts by b(λ,μ).
Transport these operators to the generic module model of 0.1 and
prove equality of the braidings. Supply the finite homogeneous-sum
and naturality lemmas needed to evaluate R=DΘ on matrix coefficients.
Prove only finitely many terms act on each tensor of vectors and
identify the operator-level leg identities with the ordinary
R-matrix/braiding dictionary of HopfBraidingAndDoubles.

This is an adapter for the supplied quasi-R construction and hexagons,
not a new PBW, completion or existence theorem. In particular, the
canonical operator R is not asserted to lie in the algebraic U_q⊗U_q.
Its normalization on highest vectors is b(λ,μ).
*Needs:* Layer 0, QuantumGroupsAtRootsOfUnity Layer 2 and QEA's pairing.

### 1.2 Dual, ribbon and trace comparisons

Consume the pivot g=K_{-y_{2ρ}} and ribbon structure of
QuantumGroupsAtRootsOfUnity 2.3. Prove the equivalence of 0.1 and
braiding comparison of 1.1 preserve the double-dual isomorphism,
Drinfeld isomorphism, twist and both traces. In the algebraic dictionary
θ=u⁻¹g, so the action corresponding to a ribbon element is v⁻¹.
Identify the scalar θ_{V(λ)}=b(λ,λ+2ρ) and the quantum dimension with
the supplied Weyl dimension product under this comparison. Retain the
distinction between field-valued categorical dimension and positive
real FP dimension; no fusion-category FP ring is introduced.
*Needs:* 0.1–0.2, 1.1, QuantumGroupsAtRootsOfUnity 0.4/2.3 and
HopfBraidingAndDoubles Layer 2.

## Layer 2: representative functions and comodules

### 2.1 The type-1 coefficient Hopf algebra

Define O_q as the span in U* of matrix coefficients
c_{f,v}(x)=f(xv) of the objects of 0.1. Prove closure under multiplication
from tensor products, coproduct from a finite basis, counit from x=1,
and antipode from dual representations. Construct its embedding into
the finite dual, independence of presentations and its decomposition as
a direct sum of coefficient coalgebras V(λ)*⊗V(λ) over dominant λ.
Prove linear independence of distinct simple coefficient coalgebras
and injectivity of each V(λ)*⊗V(λ) coefficient map via finite-dimensional
Jacobson density, applied simultaneously to any finite set of pairwise
nonisomorphic simples. Prove End_U(V(λ))=k from algebraic closure;
semisimplicity alone is not a proof of coefficient independence.
The index is the full dominant lattice X⁺ of the chosen semisimple datum,
not just dominant elements of the root lattice. State all finite-dual
compatibility maps.

### 2.2 The comodule equivalence and coquasitriangular form

Construct the coefficient coaction on each V and prove the equivalence
between the category of 0.1 and finite-dimensional O_q-comodules, including
quasi-inverse, tensorator and dual comparisons. Define the bilinear
coquasitriangular form by evaluation of the operator R on coefficients;
prove well-definedness, convolution inverse, and the braided comparison.
Ordinary vector-space reconstruction uses the coend/finite-dual API of
NonsymmetricTannakaReconstruction, not finite-dimensional End(F), since
the category has infinitely many simple objects. *Needs:* 2.1, Layer 1
and NonsymmetricTannakaReconstruction coend and braided reconstruction.

## Worked examples

- Type A₁, X=P: the two-dimensional module requires a chosen square root
  of q in the Cartan braiding. For q_i=q, its quantum dimension is q+q⁻¹;
  the twist on its highest weight ω is q^{3/2}. The R operator on its two
  highest vectors is q^{1/2}, whereas q alone is an incorrect value.
- A₁ with X=Q contains only even highest weights; it is a full tensor
  subcategory of the simply connected case with the restricted braiding.
- For A₁, V(1)⊗V(n)≅V(n+1)⊕V(n-1) for n≥1; V(1)⊗V(0)≅V(1).
- The empty semisimple datum gives Vec with its usual braiding and twist.
- A nonzero finite root datum has infinitely many dominant weights;
  semisimplicity does not make this category fusion.
- The algebraic parameter q=2 in characteristic zero is permitted; no
  field map ℚ(v)→k sending v to 2 is used to construct its representation
  theory. A root of unity is excluded from every generic statement here.

## Scope and ownership

This roadmap owns the generic/divided-power representation-model
comparisons, their R/pivotal transport, and the coefficient Hopf algebra
and finite-comodule equivalence. QuantumGroupsAtRootsOfUnity owns the
type-1 category, R construction, ribbon/quantum dimension and generic
semisimplicity; QEA owns the algebra, pairing, PBW and characters;
KacMoodyPartII owns integrable complete reducibility. None is repeated
as an independent target here. Only characteristic-zero semisimple
generic q is in this roadmap; root-of-unity, affine, h-adic and analytic
compact quantum-group constructions retain their respective owners.

## Exact supplier contracts

### From QuantumGroupsAtRootsOfUnity

Use its full root datum, rational form and fractional-power choice,
Rep_q(G) (1.1), generic Δ(λ)=L(λ)=∇(λ) comparison (3.1), generic
semisimplicity and tensor multiplicities (3.2–3.3), Θ/D braiding
(2.1–2.2), and pivot/ribbon/trace structure (2.3). Restrict these
contracts to generic q and the semisimple datum here. Layers 0–1
supply model comparisons and coefficient-evaluation lemmas, not those
objects' basic theories again.

### From QuantumEnvelopingAlgebras and KacMoodyPartII

Use QEA's generic U and fixed coproduct (1.1–1.3), pairing (1.4–1.5),
integral form/base change (3.1–3.2), highest-weight characters (2.3),
and KMII's V(λ), complete reducibility and contravariant forms (Layer 1).
The generic integral-specialization isomorphism is proved in 0.1 with
their generators/relations; ℚ(v) specialization is not assumed at an
algebraic value of q.

### From NonsymmetricTannakaReconstruction

Use ordinary coend/finite-dual reconstruction and its bilinear R-form
and braided equivalence, including coefficient well-definedness and
morphism naturality, in Layer 2. The infinitely-many-simples category
uses the coend, not finite-dimensional End(F). Its coend tensor/morphism
conventions are translated to the chosen module and comodule direction.

### From HopfBraidingAndDoubles and PivotalSpherical

Use the ordinary R-braiding/pivot/ribbon dictionary and categorical
trace APIs. Layer 1 supplies only the locally finite operator and
representation-model comparison needed to apply them.

### From Mathlib and Tau Ceti

Use HopfAlgebra, finite dual, ModuleCat, FiniteHopfModuleCat,
HopfModuleCat, weight-space, direct-sum, Representation and comodule
interfaces. O_q is an actual subspace/subalgebra of the finite dual,
not a new formal coefficient algebra with no evaluation map to U_q*.

## References

- J. C. Jantzen, *Lectures on Quantum Groups*, AMS, 1996,
  Chapters 5–8: highest-weight modules, pairings, R operators and PBW.
- G. Lusztig, *Introduction to Quantum Groups*, Birkhäuser, 1993,
  Chapter 4 and §24.1.6, as consumed by the quantum-group suppliers.
- C. Kassel, *Quantum Groups*, Springer, 1995, Chapters VII–IX and
  XIII–XIV for rank-one and braided/ribbon comparisons.
- P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*,
  AMS, 2015, §8.3 and §8.11, with authors' errata.
