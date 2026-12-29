module

public import Mathlib

/-!
# Excursion operators and the spectral action, part II: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti APIs when their carriers exist.
It states none: the pinned Tau Ceti proves the headline of §2.4(a), and the others are not
statable.

Quantitative weight equidistribution in its general root-lattice form (§2.4(a)) is proved at
the pinned Tau Ceti as `TauCeti.weightPushforward_sum_abs_sub_uniform_le`, with the same
hypotheses and bound, and is not restated here; README §2.4 names it on its *In Tau Ceti:* line.

The following headline theorems are not statable at the pins:

* The comparisons of the imported Fargues–Scholze centre action with the intrinsic map of a basic inner form and with normalized Levi restriction (§0.0): lack the lisse sheaf category on Bun_G, its spectral centre action, the basic embeddings and the Bernstein-centre restriction maps.
* Very stability of the Fargues–Scholze image (H26 Theorem 1.1) (§3.3): lacks the geometric spectral centre map, the smooth Bernstein distribution centre and the stable orbital-integral kernel.
* The local stable-class form of quantitative weight equidistribution (§2.4(b)) and discriminant-weighted Hecke character averaging (§2.5) (H26 Lemma 2.6): lack local stable classes, their groups H_g and invariant fibres, and the actual Euler Hecke operators on Harish-Chandra characters.
* Stable inner-form Hecke character identities in both directions (H26 Proposition 2.7) (§§1.5–1.6): lacks the basic-stratum shriek Hecke functors and their Harish-Chandra character maps.
* Faithfulness on stable tempered characters (H26 Lemma 2.3) (§0.5): lacks the very stable Bernstein centre and the stable tempered character space.
* Scalar rigidity of atomically stable characters and constancy of their FS parameter (H26 Corollary 1.2) (§§4.2–4.3): lacks the irreducible smooth character space, its stable subspace and its continuous semisimple Weil-parameter assignment.
* Inner-form kernel inclusion, the surjection of FS image centres and its Levi square (H26 Theorem 1.4(i)) (§§5.1–5.3): lacks the common spectral algebra, its two geometric-to-smooth centre maps, basic inner forms and the corresponding normalized Levi restriction maps.
* Compatibility with stable tempered character transfer (H26 Theorem 1.4(ii)) (§6.1): lacks the genuine stable tempered inner-transfer map and the FS image-centre surjection.
* Preservation of matching test functions by FS convolution (H26 Theorem 1.4, final assertion) (§6.2): lacks the FS convolution action and stable orbital matching on actual reductive local groups.

The generic finite-support submodule, finite arithmetic mean and algebra image
exist, but they do not provide the character, spectral or stable-conjugacy
carriers in these statements. Those constructions are substantial library work,
so no substitute statement on arbitrary linear data is asserted here.
-/

namespace TauCetiRoadmap.ExcursionOperatorsAndSpectralActionPartII

end TauCetiRoadmap.ExcursionOperatorsAndSpectralActionPartII
