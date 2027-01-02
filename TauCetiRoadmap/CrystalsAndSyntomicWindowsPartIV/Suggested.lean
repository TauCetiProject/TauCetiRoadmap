module

public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.RingTheory.Jacobson.Ideal

/-!
# Crystals and syntomic windows, part IV: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, with the few definitions they need. None of the four
headline theorems is statable at the pins, so the file states nothing; each is named here with the
carriers it lacks.

* The lifted case (README 2.2(d)): for a prime `p`, a group `A` over `Spec R` with a universal vector
  extension `E → A` of rank `n` with coordinates that stays universal at every map from `R` into a
  weakly complete test ring, the quotient of `E(s) × M(T)` by the pairs built from the vector points
  and the weak logarithms of the points trivial modulo `p` is an initial shell. Not statable: neither
  library has commutative groups given by their points over a base with universal vector extensions
  with coordinates (in the cocycle form), homomorphisms of fibres modulo `p`, the weak logarithm, or
  the shells and the initiality clause, which quantifies over every base and every shell on it.
* Models (README 2.3(c)): given the weak universality of universal vector extensions over
  dagger-finite rings, the base of every model has an initial shell. Not statable, for the same
  missing carriers, and because the class of weak universality and the models of a universal vector
  extension over a weakly complete, dagger-finite ring are not defined at the pins.
* The crystal (README 3.4(b)–(d)): on an initial shell, for a ring `T` weakly complete with `p`
  regular and a Frobenius lift `σ`, the Frobenius and Verschiebung matrices satisfy `VΦ = ΦV = p`,
  exactly one matrix `P` has `ΦP = diag(p, 1)`, it is invertible, `V = P·diag(1, p)`, and `P` is the
  matrix of a display over the `p`-frame of `σ`; for a derivation `δ` with `δσ = pσδ`,
  `∇(d q) = θ(q) − V(σ∘θ(q))`. Not statable: the matrices are defined only through an initial shell,
  and Tau Ceti has the frame of a Frobenius lift (`TauCeti.DisplayFrame.ofFrobeniusLift`), normal
  pairs and the tilde module that carries a display's normal representation
  (`TauCeti.DisplayFrame.Tilde`) but no display or window over a frame.
* Crystal theories (README 3.4(g), (h)): given weak universality there is a crystal theory, a package
  of every model with comparison matrices between models. Not statable: packages, comparisons and
  the class of crystal theories are built on the carriers above.

The lifting lemmas for matrices along a surjection whose kernel lies in the Jacobson radical (README
1.1(f)) are statable on Mathlib's matrices, but they are lemmas on arbitrary matrices over an
arbitrary ring, not headlines, and stay README targets.
-/

namespace TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV

end TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV
