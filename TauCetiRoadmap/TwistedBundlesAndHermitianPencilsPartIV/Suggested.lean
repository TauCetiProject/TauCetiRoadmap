module

import Mathlib.AlgebraicGeometry.Sites.Etale

/-!
# Twisted bundles and hermitian pencils, part IV: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, and records which of them are not statable at these pins and
what each lacks. None of them is statable, so the file declares nothing.

* *Carried classes and pair classes* (README §§0.1–0.3): for a root datum `ζ` of order `n` on a scheme
  `X`, every class of `H²(X, ℤ/n)` is carried by an element of `Gerb(X)`, every `g` with `g^n = 1`
  carries exactly one class, `g` is a curvature exactly when the Brauer image of its class vanishes,
  and `g` is the curvature of an `n`-th root of the twisted line of a line bundle `L` exactly when
  its class is the Kummer class of `L`; likewise for pairs `(X, Z)`. The statement needs `Gerb(X)`, the
  group of unit 2-cochains of the Godement complex of `𝔾_m` on the small étale site built over all
  geometric points (RankGapsOnThickCrosses §§2.1–2.2), with the injection of the Godement cochains of
  `ℤ/n` through a root datum (TwistedBundlesAndHermitianPencils, Conventions (iii)). The pinned Mathlib
  has the small étale site of a scheme (`AlgebraicGeometry.Scheme.smallEtaleTopology`), and Tau Ceti's
  Godement resolution lives on topological spaces; neither library builds these cochain rings.
* *The code of a good module is good* (README §5.3, with §5.2): for a panel `U` of degree `d` over a
  field `k`, a setup `q` and the extraction statement over `k`, the code at the `2d` marked points of a
  module on the thickening `D_m` that is flat along `x` to order `m` and fit with allowance `c` and
  rank `r` along `D` is good of rank `r` once `max(c, 0)·d + |χ(O_D)| + 1 ≤ q.c`. The statement needs
  panels with their marked points and thickenings (RankGapsOnThickCrosses §§1.1–1.2) and the corners,
  setups, codes, goodness and extraction statement of RankTestsAndBlockApproximationPartII
  (§§2.1, 3.1–3.5, 4.1–4.4 and 6.4), none of which has a carrier at these pins.
* *Common rank* (README §7.5): on a scheme with an ample invertible sheaf, finitely many torsion
  elements of `Gerb(X)` admit twisted bundles of one positive rank. Tau Ceti has ample line-bundle
  classes (`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`), but the statement needs `Gerb(X)` and
  the twisted bundles of an index and a charge, invertible matrices over the Godement cochain ring
  `C¹(X)` (RankGapsOnThickCrosses §§2.2–2.3), which neither library has.
* *Compression* (README §§12.1–12.2, with the geometric form of §12.1): over an algebraically closed
  field of characteristic `p > 0`, given availability, good pushes, vanishing on dilated families and
  the extraction statement, deformation data for a panel admit one exponent `A` such that, for every
  `n` prime to `p` at which the data are sufficient and every curve-zero relative class `α`, twisted
  bundles of every charge of a carrier of `c_D·α` form a family compressed through modules of degree
  `A`, and compressed of degree `A` in the sense of RankGapsOnThickCrossesPartII §15.2 when the total
  space of the panel is smooth. Besides the
  carriers above, the statement needs paths, jets, dilated families, travels, deformation data and
  sufficiency (TwistedBundlesAndHermitianPencilsPartIII §§20.1–20.4 and 24.1–24.2), curve-zero
  classes (TwistedBundlesAndHermitianPencils §4.4), repertoires and approximability
  (RankTestsAndBlockApproximation §§1.1–1.3) and the frames, letters, hits and compressed families of
  RankGapsOnThickCrossesPartII §15.2, none of which has a carrier at these pins.

The parameter statement of README §11.1 is arithmetic of natural numbers and no headline; it stays in
the README with the other targets, Checks and worked examples.
-/

namespace TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIV

end TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIV
