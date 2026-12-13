import Mathlib

/-!
# Idelic reciprocity, Selmer groups at split primes and cyclotomic class groups: target signatures

This file is not the roadmap. The definitive document for this folder is `README.md`. This file
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti. None of them is
statable at the pins in a few lines, for the reasons below; so nothing is stated here.

All five are statements about the absolute Galois group of a number field read at the places of
one fixed algebraic closure, or about characters of its finite ideles. Mathlib has, at the pin,
the absolute Galois group `Field.absoluteGaloisGroup`, the decomposition and inertia subgroups of a
valuation subring (`ValuationSubring.decompositionSubgroup`, `ValuationSubring.inertiaSubgroup`),
the `p`-adic cyclotomic character `cyclotomicCharacter`, the finite adeles and `Module.length`.
Tau Ceti has local class field theory with an absolute Artin map
(`TauCeti.ClassFieldTheory.artinMap`), global class field theory at finite Galois layers
(`TauCeti.ClassFieldTheory.globalArtinMap`, with values in `Gal(L/K)^ab`), Hecke characters of
number fields (`TauCeti.GlobalNumberFields.HeckeCharacter`) and the `L`-function of a ray class
character (`TauCeti.LFunctions.heckeLFunctionC`). What each headline needs beyond this:

* The Selmer statements (4.4 (b) and 4.5 (d)): split places with Frobenius elements at places of
  the algebraic closure, the `N`-units of the closure, and, over the Selmer structures that Tau Ceti
  has (`TauCeti.ContCohomology.SelmerStructure`,
  `TauCeti.ContCohomology.SelmerStructure.selmerGroup`, on `TauCeti.ContCohomology.H1`), the
  decomposition groups of a number field as local groups with the unramified condition at almost
  all places, the dual structure under `TauCeti.ClassFieldTheory.tateDualityPairing`, and the
  formula of Greenberg and Wiles (ArithmeticGaloisDuality §R02.5.1, whose own file defers it for
  the same reason). None of these is in the pinned libraries.
* Grunwald's theorem in prime exponent (6.1): the Artin map of 2.2 from the finite ideles to the
  abelianised absolute Galois group. Tau Ceti has, at the pins, the absolute Artin map of the
  global class formation on idele classes
  (`TauCeti.ClassFieldTheory.ClassFormation.absoluteArtinMap`); its restriction to the finite
  ideles with the properties stated in 2.2, and the existence
  theorem of 2.3 in the form used, are not there.
* Hecke `L`-functions at `s = 1` (8.4): the partial Euler product `L^S(s, ψ)` of a character of the
  finite ideles with integral angular exponents, which in general has infinite order, and the
  prime densities of 8.1. The pinned `L`-functions of Hecke characters are those of characters of
  finite order, through their ray class characters.
* The `ℓ`-adic avatar (9.1): the avatar `r_θ`, built from the Artin map of 2.2 and the existence
  theorem 2.3 (c). Tau Ceti has algebraic Hecke characters
  (`TauCeti.GlobalNumberFields.HeckeCharacter.IsAlgebraic`) but not their `ℓ`-adic characters. The
  local behaviour of `r_θ` (finite type, Hodge–Tate jumps, polynomials killing Frobenius on the
  periods of CrystallineRepresentationsAndKisinModules §3.1, for which neither library has the
  period ring `B_max`) is GaloisRepresentationsOfUnitaryEigenforms §6.4 (e), which states it for CM
  fields containing a primitive `5040`-th root of unity.
* The odd Selmer groups (10.7): for `e ≥ 1`, the Selmer group `Sha_e(O, ν)` of 10.1 over the
  totally real subfield of a CM field, with conditions on inertia and decomposition groups read at
  places of the closure (for `e = 0` it is the group of the everywhere unramified classes over the
  CM field itself); it is a definition that neither library has, and the integer `X` of 10.7 is
  bounded through it.
-/

namespace TauCetiRoadmap.ShortGRH.IdelicReciprocityCountsAndCyclotomicClassGroups

end TauCetiRoadmap.ShortGRH.IdelicReciprocityCountsAndCyclotomicClassGroups
