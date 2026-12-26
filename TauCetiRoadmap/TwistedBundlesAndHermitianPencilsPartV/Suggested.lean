module

import TauCeti.AlgebraicGeometry.Frobenius.Iterate
import TauCeti.AlgebraicGeometry.VectorBundle.Degree

/-!
# Twisted bundles and hermitian pencils, part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, and records which of them are not statable at these pins
and what each lacks. None of them is statable, so the file declares nothing.

The pins have schemes with the morphism properties used, the absolute Frobenius of a scheme of
characteristic `p` and its iterates (`AlgebraicGeometry.Scheme.iterateFrobenius`), quasi-coherent
cohomology, invertible sheaves and ample classes, finite locally free sheaves of a fixed rank and
their degrees on curves
(`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`). What each
headline theorem lacks:

* *Good pushes* (README §3.1): over a perfect field of characteristic `p`, the four push laws hold
  for every panel, among them that the Frobenius push of a vector bundle on `D_(m p^q)` restricting
  to a fixed bundle of rank `r` on `D` is flat to order `m` along `x`, with restriction to `D` fit
  with allowance `3` and rank `r·p^(2q)`, for all large `q`. The statement needs flags and panels
  with their thickenings `D_m` and marked points (RankGapsOnThickCrosses §§1.1–1.2), the paths of a
  panel and their jets (TwistedBundlesAndHermitianPencilsPartIII §20.1), the maps that Frobenius
  induces between thickenings of zero schemes, and the flat, fit and good modules and iterated
  extensions of TwistedBundlesAndHermitianPencilsPartIV §§1.1–1.2. Neither library has flags,
  panels or paths.
* *Vanishing on dilated families* (README §4.1): over a perfect field the four dilation laws hold
  for every dilated family. The statement needs dilated families with their base curve, line bundle
  `Δ`, thickenings and corners (TwistedBundlesAndHermitianPencilsPartIII §20.2), besides the
  carriers above.
* *Availability* (README §11.1): over an algebraically closed field of characteristic `p`, a path
  of a panel with smooth total space of relative dimension `2` and line bundles trivial along `D`
  admit an allowance `c ≥ 3` and an exponent `A` such that jet templates on `C_(j,m)` with limit
  `(j + m)^A` sample every finite family of admissible gerbes. The statement needs the group
  `Gerb(X)` of unit 2-cochains of the Godement complex of `𝔾_m` built over all geometric points,
  twisted lines and twisted bundles of an index and a charge (RankGapsOnThickCrosses §§2.1–2.3),
  and the tame modules, jet templates, admissibility and sampling of
  TwistedBundlesAndHermitianPencilsPartIV §§2.1–2.4; neither library builds these cochain rings.
* *Compression* (README §11.2(b)): over every algebraically closed field of characteristic `p`,
  deformation data for a panel with smooth surface admit one degree `A` such that, for every `n`
  prime to `p` at which they are sufficient, every root datum of order `n` on `Spec k` and every
  relative class vanishing on curves, a cochain gerbe carrying the scaled class along that root
  datum and twisted bundles of all its powers form a family compressed of degree `A`. Besides
  `Gerb(X)` and twisted bundles, the statement needs deformation data and sufficiency
  (TwistedBundlesAndHermitianPencilsPartIII §§24.1–24.2), classes of pairs carried by
  cochain gerbes along a root datum (TwistedBundlesAndHermitianPencilsPartIV §0.3,
  TwistedBundlesAndHermitianPencils §4.3) and the frames, letters, repertoires and compressed
  families of RankGapsOnThickCrossesPartII §15.2, none of which has a carrier at these pins.
* *The exclusion statement from bounded exponent* (README §§12.3–12.4): given injectivity at the
  generic point, compression and the geometric deformation statement, bounded exponent of every
  board over every algebraically closed field of characteristic `p` implies `Excl(p)`. The
  statement needs boards, levels and their badness (RankGapsOnThickCrosses §§1.3 and 2.8), bounded
  exponent (RankGapsOnThickCrossesPartII §15.3), the geometric deformation statement
  (TwistedBundlesAndHermitianPencilsPartIII §25.1), and the Frobenius germs, curve-zero classes of
  pairs, Brauer images and the bound of TwistedBundlesAndHermitianPencils §§4.1–4.5 in which
  `Excl(p)` is stated; neither library has boards, levels or Frobenius germs.

The general lemmas of the README (regularity under a fixed pull-back, §0.1; one bundle on a curve
tracking every line bundle of degree zero, §10.1) are steps towards these theorems, not headlines;
they stay in the README with the other targets, Checks and worked examples.
-/

namespace TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartV

end TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartV
