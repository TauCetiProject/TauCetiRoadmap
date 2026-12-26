import Mathlib

/-!
# GenericQuantumGroupTensorCategories: target signatures

The algebra-model equivalence (0.1), coefficient decomposition (2.1), and braided
comodule equivalence (2.2) need the quantum enveloping algebra of a root datum of finite
type over any field and its finite type-1 representation carrier. TauCeti.UqSl2 is a
rank-one algebra; it is not that missing carrier. TauCeti.FiniteHopfModuleCat and
TauCeti.FGComoduleCat exist but do not supply U_q(G), O_q or the locally finite R
operator. This roadmap constructs O_q inside the full convolution dual with its own
coalgebra; it presumes no restricted dual of an infinite algebra. Quantum-group
suppliers provide the missing representation carriers. No headline can be stated against
the present pins without first constructing those carriers.

The additional 0.3 consumer contract uses the existing type-A Hecke algebra
and its native split Specht modules, not a second Hecke or type-1 carrier.
It requires the fundamental module V on the supplied carrier over every field k
with q of infinite order, and eta_n from H_n(q) to End_U(V tensorPower n).
It consumes QuantumTypeAWebs §3.4's content-weight-space/coset-basis
isomorphism with a right induced trivial module. Its intermediate contracts are
the actual generator and type-1 carrier transport of that supplied map, its
conversion to left modules by the generator-fixing anti-involution, Mathas's
r=1 Specht filtration at Q=q^2, and the native Kostka/Schur polynomial identity
with integer weight dimensions.
The resulting targets identify the full commutant and every excluded Young block,
including the N=2, n=3 tests at q=-2, q=2i and over F_p(t).

The same actual V carries normalized exterior projectors, nu and pi, both
exterior-image duals with four snake identities, and the two mixed-Hom quotient
maps with their one-sided kernels. Include their associators and tensor maps;
pi composed with nu equal to one alone is not a duality contract. The phi/L
left inverses, determinant padding and their module/tensor laws are part of
this interface. The separate q=1 contract uses classical complex Rep(SL_N).
The positive-real TypeA instance and DAHA's Q(s) instance are comparison outputs;
neither supplies the arbitrary-field eta_n contract. Section 0.3 uses the native
fundamental checked-R action and does not depend on the general R action in 1.1.

The definitive targets and hypotheses are in README.md. This file records
which headline interfaces lack carriers; it contains no admitted mathematical
proof.
-/

namespace TauCetiRoadmap.GenericQuantumGroupTensorCategories

end TauCetiRoadmap.GenericQuantumGroupTensorCategories
