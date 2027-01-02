module

import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Arithmetic tensor product formula, part VIII: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with only the simple
definitions they need. None of the four headline theorems is statable at the pins, so the file
states nothing; each is listed here with the carrier it lacks.

* *Colour pairing* (README 4.1 and 6.3(d)): for every finite set `I` and every encoded colour set
  `C` with finitely many pins, a permutation `π(a, b)` of `I` matching colourings with equal
  populations, whose action on payloads of every encoded set with finitely many pins has a circuit
  over `B₂` of an explicit size. It lacks circuits over a basis and derivations on encoded sets
  (BooleanCircuitsAndBitArithmetic §§1.1 and 1.5, with the encodings of its §§7.2 and 7.3 and of
  README 0.4); neither Mathlib nor Tau Ceti has a Boolean circuit with a gate count.
* *Exact radix reduction* (README 7.1 and 7.5(e)): the validity of a permutation call of arity
  `2^(D·d)` is a signed guess-and-check sum of products of validities of calls of arity `2^d`, with
  explicit guess widths and gate counts. It lacks the same circuits and the guess spaces of the
  README's conventions.
* *Speed at a scale* (README 14.1(a)): it lacks views of finite sets on `ℝ^k`
  (ArithmeticTensorProductFormula §3.1), on which the certificates `Paid` of README 0.5 are
  built, the circuits above (fast forms and taggable workers of README 0.6 and 0.8), and the
  catalyst boxes of README 8.2.
* *The speed class in every positive dimension* (README 14.2(c) and (e)): besides what speed at a
  scale lacks, its hypothesis, the failure of `(F_(k+1))`, needs dual-test prices over `ℚ`
  (ArithmeticTensorPricesPartII §8.4) and the flats of ArithmeticTensorProductFormulaPartIII §2.1,
  and its other hypotheses are the stamp and orientation classes of README 0.9 and 0.7, stated on
  the same prices.

These carriers are owned by other roadmaps (the objects that README 0.1–0.6, 0.8 and 0.9 recall
by ArithmeticTensorProductFormulaPartIV), whose modules a roadmap's `Suggested.lean` does not
import; restating them here would be a long encoding of another roadmap's library, not a simple
definition. The README carries every target, API statement and Check.
-/

namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartVIII

end TauCetiRoadmap.ArithmeticTensorProductFormulaPartVIII
