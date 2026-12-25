module

import Mathlib.Algebra.Group.Hom.Defs

/-!
# Simultaneous feasibility of prices, part IV: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need. None of the five headline theorems is statable at the
pins, so nothing is stated here; each remains a target of the README:

* the wallet bank of a ready expedition (README 5.20): for every environment `E`, palette `P` and
  expedition `D` of `E` over `P`, if `D` is ready there is a wallet bank for the extra laws of `D`;
  the README's route builds it with the wallets of states as its good wallets. It lacks
  environments, traces and their limiting prices (ActivationOfProjectedProducts §§1.1 and 3.6–3.8),
  palettes, wallets, the twelve laws, Production, Execution and the wallet bank as a structure
  (SimultaneousFeasibilityOfPrices §§1.6, 3.11 and 3.12), and expeditions, readiness, the extra,
  stages and their wallets (SimultaneousFeasibilityOfPricesPartIII §§2.5–2.7, 3.8 and 4.12).
* peeling a state (README 1.2(a)): if `D` is ready, `S` is a state and `A`, `B` are cold blocks with
  `A ⊔ B` available in the wallet of `S`, some state `V` is reached from `S` by a receipt on the
  slots of `A` and `cold_S(A) + cold_V(B) ≤ cold_S(A ⊔ B)`. It lacks, besides the carriers of the
  bank, the cuts, drafts, deals and receipts of SimultaneousFeasibilityOfPricesPartIII §5.14 and
  the cold blocks and cold prices of SimultaneousFeasibilityOfPrices §§1.4 and 3.11.
* production at a state (README 3.12(f)): if `D` is ready, `S` is a state, `a` is a bundle on
  `K × I` without hero ports, `vol(K × I) ≤ M`, `n ≥ 2` and `n + 2` copies of the kernel or image
  blueprint of `a` are available, some state `V` and stamp `s` satisfy Production. It lacks the
  bundles, blueprints, stamps and Production of SimultaneousFeasibilityOfPrices §§1.4, 3.11 and
  3.12, the scale of SimultaneousFeasibilityOfPrices §1.5, and the stages and cuts of
  SimultaneousFeasibilityOfPricesPartIII.
* execution at a state (README 4.19(d)): if `D` is ready, `S` is a state, `vol(K × I) ≤ H/4` and
  `(a ⊔ (k ⊔ i)) ⊔ b` is available, some states `V`, `W` and a stamp `s` satisfy Execution. It lacks
  Execution and the rebate of SimultaneousFeasibilityOfPrices §§1.4 and 3.12, the translator, the
  trampolines and the fresh seats of fuel and of dummies (SimultaneousFeasibilityOfPricesPartIII
  §§1.3, 2.4 and 4.13; ActivationOfProjectedProducts §5.12).
* data processing for a homomorphism (README 2.4(c)): for a trace `τ`, a homomorphism of abelian
  groups `φ : F →+ F'`, signals `x`, `y` valued in `F`, an exact test `A` with all depths `0` and a
  good test `G` with `G@0 ≤ A + x ≤ G@0`, if `y` is live at `A` then
  `H_τ(G; φ ∘ x - φ ∘ y) ≤ H_τ(G; x - y) + p` for every bid `p` of `τ` for
  `A + x@(-1) + (φ ∘ x)@0`. The homomorphism is Mathlib's `AddMonoidHom`, imported above; the
  statement lacks reads and tests with depths (PressureLawsAndTaggedPackets §1.6), traces with
  their cold prices, feet and bids (ActivationOfProjectedProducts §§3.6–3.8) and the entropy at a
  foot (ActivationOfProjectedProducts §4.11).

Neither pinned library has a trace, a limiting price of a test on a trace, a wallet or an
expedition; stating them here would be a long encoding of the definitions of those roadmaps, not a
carrier of the pinned libraries.
-/

namespace TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIV

end TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIV
