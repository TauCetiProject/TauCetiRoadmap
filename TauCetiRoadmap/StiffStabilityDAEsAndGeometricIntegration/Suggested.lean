module

public import Mathlib
public import TauCeti.Analysis.Semigroups.GrowthBound
public import TauCeti.Geometry.Symplectic.Hamiltonian.Flow
public import TauCeti.Dynamics.Flow.OfLipschitz

/-!
# Stiff stability, differential-algebraic equations and geometric integration: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need; every definition has a real body. These are suggested forms; the README's
other headlines are targets of the same standing, stated in prose.

Conventions (README, Conventions). Butcher tableaux, the stage equations and the linear stability
notions follow OneStepMethodsForODEs; rooted trees are the unordered trees of
RungeKuttaOrderTheoryAndBSeries (`ButcherTree`, a quotient of `OrderedTree`). Linear
constant-coefficient differential-algebraic equations are written `B u' + A u = d` as in Hairer and
Wanner. Semigroups are Tau Ceti `StronglyContinuousSemigroup`s; the semigroup `S t` plays the part
of `e^{-tA}`. Modified equations use the Lie derivative `(D_k g) y = g' y (f_k y)`. Quantities that
may be infinite (fractional norms) are `ℝ≥0∞`-valued.

Local copies. `meshNode`, `oneStepSeq`, `ButcherTableau`, `ButcherTableau.IsStage`,
`ButcherTableau.stages` and `ButcherTableau.increment` are copies of OneStepMethodsForODEs §§1.1,
1.2 and 2.1, as copied verbatim by RungeKuttaOrderTheoryAndBSeries. `OrderedTree` with its
order, density, reordering relation and stage weights, `ButcherTree`,
`ButcherTableau.TreeConditions`,
`ButcherTableau.HasAutonomousOrder`, `ButcherTableau.SimplifyingC`, `collocationTableau`,
`gaussNodePoly`, `radauIIANodePoly` and `lobattoIIIANodePoly` are copies of
RungeKuttaOrderTheoryAndBSeries §§2.1, 3.3, 4.1, 4.2, 5.1 and 6.1–6.5. `stabilityFunction`,
`stabilityRegion`, `IsAStable` and `IsLStable` are copies of OneStepMethodsForODEs §§5.1–5.2.
`LinearMultistepMethod`, `rho`, `RootCondition` and `OrderConditions` are copies of
LinearMultistepMethods §§1.1, 1.2 and 2.1. `expEulerStep`, `expEulerIncrement` and
`IsMildSolutionOn` are copies of ExponentialIntegrators §§1.1 and 3.1. `padeNum` and `padeDen`
are copies of MatrixFunctionsAndMatrixEquations §4.1. `algStabMatrix`, `IsAlgebraicallyStable`,
`anStabilityFunction` and `IsANStable` are copies of NonlinearStabilityOfTimeSteppingSchemes
§§1.1–1.2. Each carries a docstring naming its owner and section.

Headlines in prose only. The README's targets without a Lean name are not stated here: the I-
and A-stability criteria of 1.2 (HW, Theorems IV.4.7–IV.4.9), the existence of the numerical
solution of 5.1, the defect estimate of 6.2, the span characterization of irreducibility of 7.1
(HLW, Lemma VI.7.9) and long-time energy conservation for symplectic Runge–Kutta methods (8.5,
HLW, Theorem IX.8.1). The hypothesis of the last is a holomorphic extension of a real Hamiltonian
vector field to a complexification of the symplectic space, for which this file has no carrier;
`norm_modifiedEnergy_sub_le` is its conditional estimate, with the modified energy as data.

One declaration is a proved sanity check, not a target: `strangStep_neg_strangStep`. The
`#check` lines at the end name the Mathlib and Tau Ceti declarations the README cites.
-/

@[expose] public section

noncomputable section

open Filter Topology Set Asymptotics Polynomial MeasureTheory NormedSpace
open scoped ContDiff Matrix NNReal ENNReal InnerProductSpace

namespace TauCetiRoadmap.StiffStabilityDAEsAndGeometricIntegration

attribute [local instance] Classical.propDecidable

/-! ## Local copies -/

section LocalCopies

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Local copy of OneStepMethodsForODEs §1.1 (as copied by RungeKuttaOrderTheoryAndBSeries): the
`n`-th node `t₀ + h 0 + ⋯ + h (n - 1)` of the mesh with first node `t₀` and steps `h`. -/
def meshNode (t₀ : ℝ) (h : ℕ → ℝ) (n : ℕ) : ℝ := t₀ + ∑ i ∈ Finset.range n, h i

/-- Local copy of OneStepMethodsForODEs §1.2 (as copied by RungeKuttaOrderTheoryAndBSeries): the
numerical solution of the one-step method with increment function `Φ`:
`Y (n + 1) = Y n + h n • Φ (t n) (Y n) (h n)`. -/
def oneStepSeq (Φ : ℝ → E → ℝ → E) (t₀ : ℝ) (h : ℕ → ℝ) (y₀ : E) : ℕ → E
  | 0 => y₀
  | n + 1 => oneStepSeq Φ t₀ h y₀ n + h n • Φ (meshNode t₀ h n) (oneStepSeq Φ t₀ h y₀ n) (h n)

/-- Local copy of OneStepMethodsForODEs §2.1 (as copied by RungeKuttaOrderTheoryAndBSeries): a
Butcher tableau with `s` stages. -/
structure ButcherTableau (s : ℕ) where
  /-- The Runge–Kutta matrix. -/
  A : Matrix (Fin s) (Fin s) ℝ
  /-- The weights. -/
  b : Fin s → ℝ
  /-- The nodes. -/
  c : Fin s → ℝ

namespace ButcherTableau

variable {s : ℕ} (T : ButcherTableau s)

/-- Local copy of OneStepMethodsForODEs §2.1 (as copied by RungeKuttaOrderTheoryAndBSeries): the
stage equations `k i = f (t + c i * h) (y + h • ∑ j, A i j • k j)`. -/
def IsStage (f : ℝ → E → E) (t : ℝ) (y : E) (h : ℝ) (k : Fin s → E) : Prop :=
  ∀ i, k i = f (t + T.c i * h) (y + h • ∑ j, T.A i j • k j)

/-- Local copy of OneStepMethodsForODEs §2.1 (as copied by RungeKuttaOrderTheoryAndBSeries): the
unique stage vector, and `0` otherwise. -/
def stages (f : ℝ → E → E) (t : ℝ) (y : E) (h : ℝ) : Fin s → E := by
  classical exact if hk : ∃! k, T.IsStage f t y h k then hk.choose else 0

/-- Local copy of OneStepMethodsForODEs §2.1 (as copied by RungeKuttaOrderTheoryAndBSeries): the
increment function `∑ i, b i • k i`. -/
def increment (f : ℝ → E → E) (t : ℝ) (y : E) (h : ℝ) : E := ∑ i, T.b i • T.stages f t y h i

/-- Local copy of OneStepMethodsForODEs §5.1: the stability function
`R z = 1 + z bᵀ (1 - z A)⁻¹ 𝟙`. Where `1 - z A` is singular the matrix inverse is Mathlib's junk
value `0`, and `R z = 1`. -/
def stabilityFunction (z : ℂ) : ℂ :=
  1 + z * ∑ i, (T.b i : ℂ) *
    (((1 : Matrix (Fin s) (Fin s) ℂ) - z • T.A.map (algebraMap ℝ ℂ))⁻¹ *ᵥ fun _ ↦ (1 : ℂ)) i

/-- Local copy of OneStepMethodsForODEs §5.2: the stability region: the `z` at which `1 - z A`
is invertible and `‖R z‖ ≤ 1`. -/
def stabilityRegion : Set ℂ :=
  {z | ((1 : Matrix (Fin s) (Fin s) ℂ) - z • T.A.map (algebraMap ℝ ℂ)).det ≠ 0 ∧
    ‖T.stabilityFunction z‖ ≤ 1}

/-- Local copy of OneStepMethodsForODEs §5.2: A-stability: the stability region contains the
closed left half-plane. -/
def IsAStable : Prop := {z : ℂ | z.re ≤ 0} ⊆ T.stabilityRegion

/-- Local copy of OneStepMethodsForODEs §5.2: L-stability: A-stability together with `R z → 0`
as `z → ∞`. -/
def IsLStable : Prop :=
  T.IsAStable ∧ Tendsto (fun z ↦ ‖T.stabilityFunction z‖) (cocompact ℂ) (𝓝 0)

end ButcherTableau

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §2.1: finite trees whose children are ordered:
a root with `m` children. -/
inductive OrderedTree : Type
  | node (m : ℕ) (child : Fin m → OrderedTree)

namespace OrderedTree

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §2.1: the order `|t|`, the number of
vertices. -/
def order : OrderedTree → ℕ
  | node _ ch => 1 + ∑ i, order (ch i)

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §2.1: the density `γ(t)`,
`|t| γ(t₁) ⋯ γ(t_m)`. -/
def density : OrderedTree → ℕ
  | node m ch => order (node m ch) * ∏ i, density (ch i)

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §2.1: one reordering step: permute the children
of the root, or reorder inside one child. -/
inductive Swap : OrderedTree → OrderedTree → Prop
  | perm {m : ℕ} (ch : Fin m → OrderedTree) (e : Equiv.Perm (Fin m)) :
      Swap (node m ch) (node m (ch ∘ e))
  | child {m : ℕ} (ch : Fin m → OrderedTree) (i : Fin m) {t : OrderedTree} (h : Swap (ch i) t) :
      Swap (node m ch) (node m (Function.update ch i t))

end OrderedTree

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §2.1: rooted trees: ordered trees up to
reordering of children. -/
def ButcherTree : Type := Quot OrderedTree.Swap

namespace ButcherTree

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §2.1: a chosen ordered representative. -/
def out (t : ButcherTree) : OrderedTree := Quot.out t

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §2.1: the order of a rooted tree. -/
def order (t : ButcherTree) : ℕ := t.out.order

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §2.1: the density of a rooted tree. -/
def density (t : ButcherTree) : ℕ := t.out.density

end ButcherTree

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §3.3: the stage weights
`Φ_j(t) = ∏_k ∑_l a_jl Φ_l(t_k)`. -/
def OrderedTree.stageWeight {s : ℕ} (T : ButcherTableau s) : OrderedTree → Fin s → ℝ
  | .node _ ch, j => ∏ k, ∑ l, T.A j l * OrderedTree.stageWeight T (ch k) l

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §3.3: the elementary weight
`Φ(t) = ∑_j b_j Φ_j(t)`. -/
def OrderedTree.weight {s : ℕ} (T : ButcherTableau s) (t : OrderedTree) : ℝ :=
  ∑ j, T.b j * t.stageWeight T j

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §3.3: the elementary weight of a rooted
tree. -/
def ButcherTree.weight {s : ℕ} (T : ButcherTableau s) (t : ButcherTree) : ℝ := t.out.weight T

namespace ButcherTableau

variable {s : ℕ} (T : ButcherTableau s)

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §4.1: the tree conditions `Φ(t) = 1 / γ(t)` for
every rooted tree with `|t| ≤ p`. -/
def TreeConditions (p : ℕ) : Prop := ∀ t : ButcherTree, t.order ≤ p → t.weight T = 1 / t.density

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §4.2: autonomous order at least `p`: along every
continuous stage branch, for every smooth autonomous system on `ℝ^d`, the local error is
`O(h ^ (p + 1))`. -/
def HasAutonomousOrder (p : ℕ) : Prop :=
  ∀ (d : ℕ) (f : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d))
    (u : ℝ → EuclideanSpace ℝ (Fin d)) (k : ℝ → Fin s → EuclideanSpace ℝ (Fin d)),
    ContDiff ℝ ∞ f → (∀ᶠ t in 𝓝 0, HasDerivAt u (f (u t)) t) → ContinuousAt k 0 →
    (∀ᶠ h in 𝓝 0, T.IsStage (fun _ ↦ f) 0 (u 0) h (k h)) →
    (fun h ↦ u h - (u 0 + h • ∑ i, T.b i • k h i)) =O[𝓝 0] fun h ↦ h ^ (p + 1)

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §5.1: `C(η)`:
`∑_j a_ij c_j^q = c_i^(q+1) / (q + 1)` for all `i` and `q < η`. -/
def SimplifyingC (η : ℕ) : Prop :=
  ∀ q < η, ∀ i, ∑ j, T.A i j * T.c j ^ q = T.c i ^ (q + 1) / (q + 1)

end ButcherTableau

section Collocation

variable {s : ℕ}

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §6.1: the collocation tableau of the nodes `c`:
`a_ij = ∫_0^{c_i} ℓ_j`, `b_j = ∫_0^1 ℓ_j`. -/
def collocationTableau (c : Fin s → ℝ) : ButcherTableau s where
  A i j := ∫ τ in (0 : ℝ)..c i, (Lagrange.basis Finset.univ c j).eval τ
  b j := ∫ τ in (0 : ℝ)..1, (Lagrange.basis Finset.univ c j).eval τ
  c := c

end Collocation

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §6.5: the node polynomial of the Gauss methods,
the shifted Legendre polynomial. -/
def gaussNodePoly (s : ℕ) : ℝ[X] := (shiftedLegendre s).map (Int.castRingHom ℝ)

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §6.5: the node polynomial
`D^(s-1) (X^(s-1) (X - 1)^s)` of the Radau IIA methods. -/
def radauIIANodePoly (s : ℕ) : ℝ[X] := derivative^[s - 1] (X ^ (s - 1) * (X - 1) ^ s)

/-- Local copy of RungeKuttaOrderTheoryAndBSeries §6.5: the node polynomial
`D^(s-2) (X^(s-1) (X - 1)^(s-1))` of the Lobatto IIIA methods. -/
def lobattoIIIANodePoly (s : ℕ) : ℝ[X] := derivative^[s - 2] (X ^ (s - 1) * (X - 1) ^ (s - 1))

/-- Local copy of LinearMultistepMethods §1.1: a linear `k`-step method, given by its
coefficients `α j` and `β j`, `j = 0, …, k`. It acts by
`∑ j, α j • Y (n + j) = h • ∑ j, β j • f (t (n + j)) (Y (n + j))`. -/
structure LinearMultistepMethod (k : ℕ) where
  /-- The coefficients of the values. -/
  α : Fin (k + 1) → ℝ
  /-- The coefficients of the field values. -/
  β : Fin (k + 1) → ℝ

namespace LinearMultistepMethod

variable {k : ℕ} (m : LinearMultistepMethod k)

/-- Local copy of LinearMultistepMethods §1.1: the first characteristic polynomial
`ρ(ζ) = ∑ j, α j ζ ^ j`. -/
def rho : ℝ[X] := ∑ j : Fin (k + 1), C (m.α j) * X ^ (j : ℕ)

/-- Local copy of LinearMultistepMethods §1.2: the order conditions up to `p`:
`∑ j, α j j ^ q = q ∑ j, β j j ^ (q - 1)` for `q = 0, …, p`, that is, the method is exact on the
polynomials of degree at most `p`. -/
def OrderConditions (p : ℕ) : Prop :=
  ∀ q ≤ p, ∑ j : Fin (k + 1), m.α j * ((j : ℕ) : ℝ) ^ q =
    q * ∑ j : Fin (k + 1), m.β j * ((j : ℕ) : ℝ) ^ (q - 1)

/-- Local copy of LinearMultistepMethods §2.1: the root condition: every complex root of `ρ` lies
in the closed unit disc, and every root on the unit circle is simple. -/
def RootCondition : Prop :=
  ∀ z : ℂ, (m.rho.map (algebraMap ℝ ℂ)).IsRoot z →
    ‖z‖ ≤ 1 ∧ (‖z‖ = 1 → (m.rho.map (algebraMap ℝ ℂ)).rootMultiplicity z = 1)

end LinearMultistepMethod

/-- Local copy of ExponentialIntegrators §1.1: `x` is a mild solution on `[a, c]` of the
semilinear equation with evolution family `U`, scalar weight `b` and nonlinearity `F`: for
`a ≤ s ≤ t ≤ c`, `x t = U t s (x s) + ∫_s^t b r • U t r (F r (x r)) dr`. -/
def IsMildSolutionOn (U : ℝ → ℝ → E →L[ℝ] E) (b : ℝ → ℝ) (F : ℝ → E → E) (x : ℝ → E)
    (a c : ℝ) : Prop :=
  ∀ s t, a ≤ s → s ≤ t → t ≤ c → x t = U t s (x s) + ∫ r in s..t, b r • U t r (F r (x r))

/-- Local copy of ExponentialIntegrators §3.1: one step of the exponential Euler method from
`(t, u)` with step `h`: `U (t + h) t u + ∫_t^{t+h} b r • U (t + h) r (F t u) dr`. -/
def expEulerStep (U : ℝ → ℝ → E →L[ℝ] E) (b : ℝ → ℝ) (F : ℝ → E → E) (t : ℝ) (u : E)
    (h : ℝ) : E :=
  U (t + h) t u + ∫ r in t..t + h, b r • U (t + h) r (F t u)

/-- Local copy of ExponentialIntegrators §3.1: the increment function of the exponential Euler
method, `h⁻¹ • (step - u)`, so that `u + h • expEulerIncrement U b F t u h` is the step for
`h ≠ 0` and `u` for `h = 0`. -/
def expEulerIncrement (U : ℝ → ℝ → E →L[ℝ] E) (b : ℝ → ℝ) (F : ℝ → E → E) (t : ℝ) (u : E)
    (h : ℝ) : E :=
  h⁻¹ • (expEulerStep U b F t u h - u)

end LocalCopies

open ButcherTableau

/-! ## Layer 1: Padé approximants to the exponential and order stars -/

/-- Local copy of MatrixFunctionsAndMatrixEquations §4.1: the numerator `p_{km}` of the `[k/m]`
Padé approximant of the exponential,
`∑_{j ≤ k} (k + m - j)! k! / ((k + m)! (k - j)! j!) z^j`, of degree `k`. -/
def padeNum (k m : ℕ) : ℂ[X] :=
  ∑ j ∈ Finset.range (k + 1), C (((k + m - j).factorial * k.factorial : ℂ) /
    ((k + m).factorial * (k - j).factorial * j.factorial)) * X ^ j

/-- Local copy of MatrixFunctionsAndMatrixEquations §4.1: the denominator `q_{km}(z) = p_{mk}(-z)`
of the `[k/m]` Padé approximant of the exponential. -/
def padeDen (k m : ℕ) : ℂ[X] :=
  ∑ j ∈ Finset.range (m + 1), C (((k + m - j).factorial * m.factorial : ℂ) /
    ((k + m).factorial * (m - j).factorial * j.factorial) * (-1) ^ j) * X ^ j

/-- 1.1: the error constant `(-1)^j k! j! / ((j + k)! (j + k + 1)!)`. -/
def expPadeErrorConst (k j : ℕ) : ℂ :=
  (-1) ^ j * ((k.factorial : ℂ) * (j.factorial : ℂ)) /
    (((j + k).factorial : ℂ) * ((j + k + 1).factorial : ℂ))

/-- 1.3: a rational function `P / Q` is A-acceptable when `Q` has no zero and `‖P / Q‖ ≤ 1` on
the closed left half-plane. -/
def IsAAcceptable (P Q : ℂ[X]) : Prop :=
  ∀ z : ℂ, z.re ≤ 0 → Q.eval z ≠ 0 ∧ ‖P.eval z / Q.eval z‖ ≤ 1

/-- 1.1: the Padé approximant has numerator degree exactly `k`, denominator degree exactly `j`,
`Q(0) = 1`, and `P(z) - e^z Q(z) = -C z^{k+j+1} + O(z^{k+j+2})` with the error constant `C`: the
leading term of the order condition of MatrixFunctionsAndMatrixEquations §4.1. -/
theorem expPade_degrees_and_error (k j : ℕ) :
    (padeNum k j).natDegree = k ∧ (padeDen k j).natDegree = j ∧
      (padeDen k j).eval 0 = 1 ∧
      (fun z : ℂ ↦ (padeNum k j).eval z - Complex.exp z * (padeDen k j).eval z +
          expPadeErrorConst k j * z ^ (k + j + 1)) =O[𝓝 0] fun z ↦ z ^ (k + j + 2) :=
  sorry

/-- 1.1: uniqueness without normalization: a pair of degrees at most `(k, j)` with
`P - e^z Q = O(z^{k+j+1})` is the Padé pair scaled by `Q(0)` (MatrixFunctionsAndMatrixEquations
§4.1 assumes `Q(0) = 1`). -/
theorem eq_smul_expPade_of_isBigO {k j : ℕ} {P Q : ℂ[X]} (hP : P.natDegree ≤ k)
    (hQ : Q.natDegree ≤ j)
    (h : (fun z ↦ P.eval z - Complex.exp z * Q.eval z) =O[𝓝 0] fun z ↦ z ^ (k + j + 1)) :
    P = C (Q.eval 0) * padeNum k j ∧ Q = C (Q.eval 0) * padeDen k j :=
  sorry

/-- 1.2: the zeros of the numerator and of the denominator of every Padé approximant are
simple. -/
theorem squarefree_expPade (k j : ℕ) :
    Squarefree (padeNum k j) ∧ Squarefree (padeDen k j) :=
  sorry

/-- 1.3: the theorem of Wanner, Hairer and Nørsett (Ehle's conjecture): the `(k, j)` Padé
approximant is A-acceptable if and only if `k ≤ j ≤ k + 2`. -/
theorem expPade_isAAcceptable_iff (k j : ℕ) :
    IsAAcceptable (padeNum k j) (padeDen k j) ↔ k ≤ j ∧ j ≤ k + 2 :=
  sorry

/-- 1.2: the order-star bound: an A-acceptable rational approximation of order `p` satisfies
`p ≤ 2 k₁ + 2`, where `k₁` is the number of distinct zeros of `P` in the open left
half-plane. -/
theorem le_two_mul_card_add_two_of_isAAcceptable {P Q : ℂ[X]} {p : ℕ}
    (hA : IsAAcceptable P Q)
    (hp : (fun z ↦ P.eval z - Complex.exp z * Q.eval z) =O[𝓝 0] fun z ↦ z ^ (p + 1)) :
    p ≤ 2 * (P.roots.toFinset.filter fun z ↦ z.re < 0).card + 2 :=
  sorry

/-! ## Layer 2: the implicit Runge–Kutta families -/

section Families

variable {s : ℕ}

/-- 2.1: the node polynomial `D^(s-1) (X^s (X - 1)^(s-1))` of the Radau IA methods. -/
def radauIANodePoly (s : ℕ) : ℝ[X] := derivative^[s - 1] (X ^ s * (X - 1) ^ (s - 1))

/-- 2.1: the tableau fixed by `D(s)` with the collocation weights:
`a_ij = b_j ∫_{c_j}^1 ℓ_i / b_i`. With Radau left nodes it is Radau IA, with Lobatto nodes it is
Lobatto IIIB. -/
def dualCollocationTableau (c : Fin s → ℝ) : ButcherTableau s where
  A i j := (collocationTableau c).b j *
    (∫ τ in c j..1, (Lagrange.basis Finset.univ c i).eval τ) / (collocationTableau c).b i
  b := (collocationTableau c).b
  c := c

/-- 2.1: the Lobatto IIIC tableau: collocation weights, `a_ij = b_j` where `c_j = 0`, and the
remaining entries of each row fixed by `C(s - 1)`; a row without a unique solution is `0`. -/
def lobattoIIICTableau (c : Fin s → ℝ) : ButcherTableau s where
  A i := if h : ∃! a : Fin s → ℝ, (∀ j, c j = 0 → a j = (collocationTableau c).b j) ∧
      ∀ q < s - 1, ∑ j, a j * c j ^ q = c i ^ (q + 1) / (q + 1) then h.choose else 0
  b := (collocationTableau c).b
  c := c

namespace ButcherTableau

variable (T : ButcherTableau s)

/-- 2.2: the numerator `det (1 - z A + z 𝟙 bᵀ)` of the stability function, as a polynomial. -/
def stabNum : ℂ[X] :=
  ((1 : Matrix (Fin s) (Fin s) ℂ[X]) - (X : ℂ[X]) • T.A.map (fun a ↦ C (a : ℂ)) +
    (X : ℂ[X]) • Matrix.vecMulVec (fun _ ↦ (1 : ℂ[X])) (fun j ↦ C (T.b j : ℂ))).det

/-- 2.2: the denominator `det (1 - z A)` of the stability function, as a polynomial. -/
def stabDen : ℂ[X] :=
  ((1 : Matrix (Fin s) (Fin s) ℂ[X]) - (X : ℂ[X]) • T.A.map (fun a ↦ C (a : ℂ))).det

end ButcherTableau

/-- 2.1: the Radau IA methods have order exactly `2 s - 1`. -/
theorem radauIA_hasAutonomousOrder (hs : 1 ≤ s) {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (radauIANodePoly s).IsRoot (c i)) :
    (dualCollocationTableau c).HasAutonomousOrder (2 * s - 1) ∧
      ¬ (dualCollocationTableau c).HasAutonomousOrder (2 * s) :=
  sorry

/-- 2.1: the Lobatto IIIB methods have order exactly `2 s - 2`. -/
theorem lobattoIIIB_hasAutonomousOrder (hs : 2 ≤ s) {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (lobattoIIIANodePoly s).IsRoot (c i)) :
    (dualCollocationTableau c).HasAutonomousOrder (2 * s - 2) ∧
      ¬ (dualCollocationTableau c).HasAutonomousOrder (2 * s - 1) :=
  sorry

/-- 2.1: the Lobatto IIIC methods have order exactly `2 s - 2`. -/
theorem lobattoIIIC_hasAutonomousOrder (hs : 2 ≤ s) {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (lobattoIIIANodePoly s).IsRoot (c i)) :
    (lobattoIIICTableau c).HasAutonomousOrder (2 * s - 2) ∧
      ¬ (lobattoIIICTableau c).HasAutonomousOrder (2 * s - 1) :=
  sorry

/-- 2.3: the Gauss methods: the stability function is the `(s, s)` Padé approximant and the
method is A-stable. -/
theorem gauss_stability {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (gaussNodePoly s).IsRoot (c i)) :
    (collocationTableau c).stabNum = padeNum s s ∧
      (collocationTableau c).stabDen = padeDen s s ∧ (collocationTableau c).IsAStable :=
  sorry

/-- 2.3: the Radau IA methods: the `(s - 1, s)` Padé approximant; L-stable. -/
theorem radauIA_stability (hs : 1 ≤ s) {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (radauIANodePoly s).IsRoot (c i)) :
    (dualCollocationTableau c).stabNum = padeNum (s - 1) s ∧
      (dualCollocationTableau c).stabDen = padeDen (s - 1) s ∧
      (dualCollocationTableau c).IsLStable :=
  sorry

/-- 2.3: the Radau IIA methods: the `(s - 1, s)` Padé approximant; L-stable. -/
theorem radauIIA_stability (hs : 1 ≤ s) {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (radauIIANodePoly s).IsRoot (c i)) :
    (collocationTableau c).stabNum = padeNum (s - 1) s ∧
      (collocationTableau c).stabDen = padeDen (s - 1) s ∧
      (collocationTableau c).IsLStable :=
  sorry

/-- 2.3: the Lobatto IIIA methods: the `(s - 1, s - 1)` Padé approximant; A-stable. -/
theorem lobattoIIIA_stability (hs : 2 ≤ s) {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (lobattoIIIANodePoly s).IsRoot (c i)) :
    (collocationTableau c).stabNum = padeNum (s - 1) (s - 1) ∧
      (collocationTableau c).stabDen = padeDen (s - 1) (s - 1) ∧
      (collocationTableau c).IsAStable :=
  sorry

/-- 2.3: the Lobatto IIIB methods: the `(s - 1, s - 1)` Padé approximant; A-stable. -/
theorem lobattoIIIB_stability (hs : 2 ≤ s) {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (lobattoIIIANodePoly s).IsRoot (c i)) :
    (dualCollocationTableau c).stabNum = padeNum (s - 1) (s - 1) ∧
      (dualCollocationTableau c).stabDen = padeDen (s - 1) (s - 1) ∧
      (dualCollocationTableau c).IsAStable :=
  sorry

/-- 2.3: the Lobatto IIIC methods: the `(s - 2, s)` Padé approximant; L-stable. -/
theorem lobattoIIIC_stability (hs : 2 ≤ s) {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (lobattoIIIANodePoly s).IsRoot (c i)) :
    (lobattoIIICTableau c).stabNum = padeNum (s - 2) s ∧
      (lobattoIIICTableau c).stabDen = padeDen (s - 2) s ∧
      (lobattoIIICTableau c).IsLStable :=
  sorry

end Families

/-! ## Layer 3: nonlinear stability -/

namespace ButcherTableau

variable {s : ℕ} (T : ButcherTableau s)

/-- Local copy of NonlinearStabilityOfTimeSteppingSchemes §1.1: the algebraic stability matrix
`M = B A + Aᵀ B - b bᵀ` with `B = diag b`, entries `b_i a_ij + b_j a_ji - b_i b_j`. -/
def algStabMatrix : Matrix (Fin s) (Fin s) ℝ :=
  Matrix.diagonal T.b * T.A + T.Aᵀ * Matrix.diagonal T.b - Matrix.vecMulVec T.b T.b

/-- Local copy of NonlinearStabilityOfTimeSteppingSchemes §1.1: algebraic stability: `b_i ≥ 0`
and `M` positive semidefinite. -/
def IsAlgebraicallyStable : Prop := (∀ i, 0 ≤ T.b i) ∧ T.algStabMatrix.PosSemidef

/-- 3.1: B-stability: on every real inner product space, for every field with
`⟪f r u - f r v, u - v⟫ ≤ 0` and every `h ≥ 0`, two steps differ by at most the difference of
their starting values. -/
def IsBStable : Prop :=
  ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (f : ℝ → H → H) (t h : ℝ)
    (y y' : H) (k k' : Fin s → H),
    (∀ r u v, ⟪f r u - f r v, u - v⟫_ℝ ≤ 0) → 0 ≤ h → T.IsStage f t y h k →
      T.IsStage f t y' h k' →
      ‖(y + h • ∑ i, T.b i • k i) - (y' + h • ∑ i, T.b i • k' i)‖ ≤ ‖y - y'‖

/-- Local copy of NonlinearStabilityOfTimeSteppingSchemes §1.2: the function
`K(Z) = 1 + bᵀ Z (1 - A Z)⁻¹ 𝟙` of the non-autonomous linear test equation, `Z = diag z`. -/
def anStabilityFunction (z : Fin s → ℂ) : ℂ :=
  1 + ∑ i, (T.b i : ℂ) * z i *
    ((1 - T.A.map (algebraMap ℝ ℂ) * Matrix.diagonal z)⁻¹ *ᵥ fun _ ↦ (1 : ℂ)) i

/-- Local copy of NonlinearStabilityOfTimeSteppingSchemes §1.2: AN-stability: `‖K(Z)‖ ≤ 1`
whenever `Re z_i ≤ 0`, `z_i = z_j` for equal nodes, and `1 - A Z` is invertible. -/
def IsANStable : Prop :=
  ∀ z : Fin s → ℂ, (∀ i, (z i).re ≤ 0) → (∀ i j, T.c i = T.c j → z i = z j) →
    (1 - T.A.map (algebraMap ℝ ℂ) * Matrix.diagonal z).det ≠ 0 → ‖T.anStabilityFunction z‖ ≤ 1

/-- 3.3: DJ-reducibility: a nonempty set of stages with zero weights on which no other stage
depends. -/
def IsDJReducible : Prop :=
  ∃ S : Finset (Fin s), S.Nonempty ∧ (∀ j ∈ S, T.b j = 0) ∧ ∀ i ∉ S, ∀ j ∈ S, T.A i j = 0

/-- 3.2: B-stability implies AN-stability. -/
theorem isANStable_of_isBStable (h : T.IsBStable) : T.IsANStable :=
  sorry

/-- 3.2: AN-stability implies A-stability, provided `1 - z A` is invertible on the closed left
half-plane. -/
theorem isAStable_of_isANStable (h : T.IsANStable)
    (hdet : ∀ z : ℂ, z.re ≤ 0 →
      ((1 : Matrix (Fin s) (Fin s) ℂ) - z • T.A.map (algebraMap ℝ ℂ)).det ≠ 0) :
    T.IsAStable :=
  sorry

/-- 3.2: Burrage–Butcher: `‖K(Z)‖ ≤ 1` for all `Z` with `Re z_j ≤ 0` and `‖z_j‖ ≤ ε` implies
algebraic stability. -/
theorem isAlgebraicallyStable_of_anStabilityFunction_le {ε : ℝ} (hε : 0 < ε)
    (h : ∀ z : Fin s → ℂ, (∀ j, (z j).re ≤ 0) → (∀ j, ‖z j‖ ≤ ε) →
      ‖T.anStabilityFunction z‖ ≤ 1) :
    T.IsAlgebraicallyStable :=
  sorry

/-- 3.2: for methods with distinct nodes, algebraic stability, B-stability and AN-stability are
equivalent (with NonlinearStabilityOfTimeSteppingSchemes §§1.1–1.2 for algebraic stability implies
B-stability and AN-stability implies algebraic stability). -/
theorem isAlgebraicallyStable_tfae (hc : Function.Injective T.c) :
    [T.IsAlgebraicallyStable, T.IsBStable, T.IsANStable].TFAE :=
  sorry

/-- 3.3: Dahlquist–Jeltsch: a DJ-irreducible algebraically stable method has positive
weights. -/
theorem pos_b_of_isAlgebraicallyStable (hDJ : ¬ T.IsDJReducible)
    (h : T.IsAlgebraicallyStable) : ∀ i, 0 < T.b i :=
  sorry

end ButcherTableau

section FamiliesStable

variable {s : ℕ}

/-- 3.4: the Gauss methods are algebraically stable. -/
theorem gauss_isAlgebraicallyStable {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (gaussNodePoly s).IsRoot (c i)) :
    (collocationTableau c).IsAlgebraicallyStable :=
  sorry

/-- 3.4: the Radau IA methods are algebraically stable. -/
theorem radauIA_isAlgebraicallyStable (hs : 1 ≤ s) {c : Fin s → ℝ}
    (hc : Function.Injective c) (hroot : ∀ i, (radauIANodePoly s).IsRoot (c i)) :
    (dualCollocationTableau c).IsAlgebraicallyStable :=
  sorry

/-- 3.4: the Radau IIA methods are algebraically stable. -/
theorem radauIIA_isAlgebraicallyStable (hs : 1 ≤ s) {c : Fin s → ℝ}
    (hc : Function.Injective c) (hroot : ∀ i, (radauIIANodePoly s).IsRoot (c i)) :
    (collocationTableau c).IsAlgebraicallyStable :=
  sorry

/-- 3.4: the Lobatto IIIC methods are algebraically stable. -/
theorem lobattoIIIC_isAlgebraicallyStable (hs : 2 ≤ s) {c : Fin s → ℝ}
    (hc : Function.Injective c) (hroot : ∀ i, (lobattoIIIANodePoly s).IsRoot (c i)) :
    (lobattoIIICTableau c).IsAlgebraicallyStable :=
  sorry

/-- 3.4: Scherer: the Lobatto IIIA and Lobatto IIIB methods are not AN-stable. -/
theorem not_isANStable_lobattoIIIA_and_IIIB (hs : 2 ≤ s) {c : Fin s → ℝ}
    (hc : Function.Injective c) (hroot : ∀ i, (lobattoIIIANodePoly s).IsRoot (c i)) :
    ¬ (collocationTableau c).IsANStable ∧ ¬ (dualCollocationTableau c).IsANStable :=
  sorry

end FamiliesStable

/-! ## Layer 4: linear constant-coefficient differential-algebraic equations -/

section LinearDAE

variable {n : ℕ}

/-- 4.1: a Weierstrass form of the pencil of `B u' + A u = d`: invertible `P`, `Q` and a splitting
`n = r + q` with `P B Q = diag (1, N)` and `P A Q = diag (C, 1)`, `N` nilpotent. -/
structure WeierstrassForm (B A : Matrix (Fin n) (Fin n) ℝ) where
  /-- The size of the differential block. -/
  r : ℕ
  /-- The size of the nilpotent block. -/
  q : ℕ
  /-- The splitting of the indices. -/
  e : Fin r ⊕ Fin q ≃ Fin n
  /-- The left transformation. -/
  P : Matrix (Fin n) (Fin n) ℝ
  /-- The right transformation. -/
  Q : Matrix (Fin n) (Fin n) ℝ
  /-- The differential block. -/
  C : Matrix (Fin r) (Fin r) ℝ
  /-- The nilpotent block. -/
  N : Matrix (Fin q) (Fin q) ℝ
  isUnit_det_P : IsUnit P.det
  isUnit_det_Q : IsUnit Q.det
  isNilpotent_N : IsNilpotent N
  eq_B : P * B * Q = Matrix.reindex e e (Matrix.fromBlocks 1 0 0 N)
  eq_A : P * A * Q = Matrix.reindex e e (Matrix.fromBlocks C 0 0 1)

/-- 4.3: the inflated matrix `M_ℓ` of the derivative array: `B` on the block diagonal and `A`
on the block subdiagonal. -/
def inflatedMatrix (B A : Matrix (Fin n) (Fin n) ℝ) (ℓ : ℕ) :
    Matrix (Fin (ℓ + 1) × Fin n) (Fin (ℓ + 1) × Fin n) ℝ :=
  fun x y ↦ if x.1 = y.1 then B x.2 y.2 else if (x.1 : ℕ) = (y.1 : ℕ) + 1 then A x.2 y.2 else 0

/-- 4.3: the matrix `N_ℓ` of the derivative array: `-A` in the first block row. -/
def inflatedRhsMatrix (A : Matrix (Fin n) (Fin n) ℝ) (ℓ : ℕ) :
    Matrix (Fin (ℓ + 1) × Fin n) (Fin n) ℝ :=
  fun x b ↦ if (x.1 : ℕ) = 0 then -A x.2 b else 0

/-- 4.3: 1-fullness: an invertible `R` such that the first block row of `R M` is `(1, 0)` and the
first block column of `R M` vanishes below it. -/
def IsOneFull {ℓ : ℕ} (M : Matrix (Fin (ℓ + 1) × Fin n) (Fin (ℓ + 1) × Fin n) ℝ) : Prop :=
  ∃ R : Matrix (Fin (ℓ + 1) × Fin n) (Fin (ℓ + 1) × Fin n) ℝ, IsUnit R.det ∧
    ∀ x y, ((x.1 : ℕ) = 0 ∨ (y.1 : ℕ) = 0) → (R * M) x y = if x = y then 1 else 0

/-- 4.3: the levels `ℓ` at which `M_ℓ` is 1-full and `(M_ℓ, N_ℓ)` has full row rank. -/
def diffIndexSet (B A : Matrix (Fin n) (Fin n) ℝ) : Set ℕ :=
  {ℓ | IsOneFull (inflatedMatrix B A ℓ) ∧
    (Matrix.fromCols (inflatedMatrix B A ℓ) (inflatedRhsMatrix A ℓ)).rank = (ℓ + 1) * n}

/-- 4.3: the differentiation index: the least such level. -/
def diffIndex (B A : Matrix (Fin n) (Fin n) ℝ) : ℕ := sInf (diffIndexSet B A)

/-- 4.1: Weierstrass: a regular pencil has a Weierstrass form. -/
theorem nonempty_weierstrassForm {B A : Matrix (Fin n) (Fin n) ℝ}
    (hreg : ∃ lam : ℝ, (lam • B + A).det ≠ 0) : Nonempty (WeierstrassForm B A) :=
  sorry

/-- 4.1: the block sizes and the nilpotency index of `N` do not depend on the Weierstrass
form. -/
theorem WeierstrassForm.q_eq_and_nilpotencyClass_eq {B A : Matrix (Fin n) (Fin n) ℝ}
    (W W' : WeierstrassForm B A) :
    W.q = W'.q ∧ nilpotencyClass W.N = nilpotencyClass W'.N :=
  sorry

/-- 4.2: the algebraic block: for `N ^ ν = 0`, a `C¹` curve `w` solves `N w' + w = δ` if and only
if `w = ∑_{i < ν} (-N)^i δ^(i)`. -/
theorem forall_mulVec_deriv_add_eq_iff {q ν : ℕ} {N : Matrix (Fin q) (Fin q) ℝ}
    (hN : N ^ ν = 0) {w δ : ℝ → Fin q → ℝ} (hw : ContDiff ℝ 1 w) (hδ : ContDiff ℝ ν δ) :
    (∀ t, N *ᵥ deriv w t + w t = δ t) ↔
      ∀ t, w t = ∑ i ∈ Finset.range ν, ((-N) ^ i) *ᵥ iteratedDeriv i δ t :=
  sorry

/-- 4.3: for a regular pencil the differentiation index exists and equals the nilpotency index
of any Weierstrass form. -/
theorem diffIndex_eq_nilpotencyClass {B A : Matrix (Fin n) (Fin n) ℝ}
    (W : WeierstrassForm B A) :
    (diffIndexSet B A).Nonempty ∧ diffIndex B A = nilpotencyClass W.N :=
  sorry

end LinearDAE

/-! ## Layer 5: semi-explicit index-one problems -/

section IndexOne

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

namespace ButcherTableau

variable {s : ℕ} (T : ButcherTableau s)

/-- 5.1: the value `R(∞) = 1 - bᵀ A⁻¹ 𝟙` of the stability function at infinity. -/
def stabilityAtInfinity : ℝ := 1 - T.b ⬝ᵥ (T.A⁻¹ *ᵥ fun _ ↦ 1)

/-- 5.1: stiff accuracy: some row of `A` equals `bᵀ`. -/
def IsStifflyAccurate : Prop := ∃ j, ∀ i, T.A j i = T.b i

/-- 5.1: the stage equations of the direct approach for `y' = f (y, z)`, `0 = g (y, z)`:
`Y_i = y + h ∑_j a_ij f (Y_j, Z_j)` and `g (Y_i, Z_i) = 0`. -/
def IsDAEStage (f : E × F → E) (g : E × F → F) (h : ℝ) (y : E) (Y : Fin s → E)
    (Z : Fin s → F) : Prop :=
  ∀ i, Y i = y + h • ∑ j, T.A i j • f (Y j, Z j) ∧ g (Y i, Z i) = 0

/-- 5.1: the updated `y`-value `y + h ∑_i b_i f (Y_i, Z_i)`. -/
def daeStepY (f : E × F → E) (h : ℝ) (y : E) (Y : Fin s → E) (Z : Fin s → F) : E :=
  y + h • ∑ i, T.b i • f (Y i, Z i)

/-- 5.1: the updated `z`-value `R(∞) z + bᵀ A⁻¹ Z`. -/
def daeStepZ (z : F) (Z : Fin s → F) : F :=
  T.stabilityAtInfinity • z + ∑ i, (T.b ᵥ* T.A⁻¹) i • Z i

/-- 5.2: the `z`-values of the direct approach for `y' = 1`, `0 = z - e^y` with `y₀ = 0`,
`z₀ = 1`, step `h`, when `∑ b = 1`: then `y_n = n h` and `Z_{n,i} = exp (n h + h ∑_j a_ij)`. -/
def daeTestZ (h : ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => T.stabilityAtInfinity * daeTestZ h n +
      ∑ i, (T.b ᵥ* T.A⁻¹) i * Real.exp (n * h + h * ∑ j, T.A i j)

end ButcherTableau

/-- 5.1: convergence of the direct approach for semi-explicit index-one problems. For a method
with invertible `A`, `c = A 𝟙`, order `p` and stage order `q`, the `y`-error is `O(h^p)` and the
`z`-error is `O(h^r)`, with `r = p` for stiffly accurate methods, `r = min (p, q + 1)` when
`-1 ≤ R(∞) < 1` and `r = min (p - 1, q)` when `R(∞) = 1`, for numerical solutions whose stages
stay within `ρ` of the solution. -/
theorem exists_norm_daeRK_error_le [FiniteDimensional ℝ E] [FiniteDimensional ℝ F] {s : ℕ}
    {T : ButcherTableau s} {f : E × F → E} {g : E × F → F} {y : ℝ → E} {z : ℝ → F}
    {a b : ℝ} {p q r : ℕ} (hA : IsUnit T.A.det) (hc : ∀ i, T.c i = ∑ j, T.A i j)
    (hp : T.TreeConditions p) (hq : T.SimplifyingC q)
    (hr : (T.IsStifflyAccurate ∧ r = p) ∨
      (-1 ≤ T.stabilityAtInfinity ∧ T.stabilityAtInfinity < 1 ∧ r = min p (q + 1)) ∨
      (T.stabilityAtInfinity = 1 ∧ r = min (p - 1) q))
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hy : ∀ t ∈ Icc a b, HasDerivWithinAt y (f (y t, z t)) (Icc a b) t)
    (hz : ContinuousOn z (Icc a b)) (hyz : ∀ t ∈ Icc a b, g (y t, z t) = 0)
    (hgz : ∀ t ∈ Icc a b,
      IsUnit ((fderiv ℝ g (y t, z t)).comp (ContinuousLinearMap.inr ℝ E F))) :
    ∃ ρ > 0, ∃ h₀ > 0, ∃ C : ℝ, ∀ h : ℝ, 0 < h → h ≤ h₀ → ∀ N : ℕ, a + N * h ≤ b →
      ∀ (yn : ℕ → E) (zn : ℕ → F) (Y : ℕ → Fin s → E) (Z : ℕ → Fin s → F),
        yn 0 = y a → zn 0 = z a →
        (∀ n < N, T.IsDAEStage f g h (yn n) (Y n) (Z n) ∧
          yn (n + 1) = T.daeStepY f h (yn n) (Y n) (Z n) ∧
          zn (n + 1) = T.daeStepZ (zn n) (Z n)) →
        (∀ n < N, ∀ i, ‖Y n i - y (a + n * h)‖ ≤ ρ ∧ ‖Z n i - z (a + n * h)‖ ≤ ρ) →
        ∀ n ≤ N, ‖yn n - y (a + n * h)‖ ≤ C * h ^ p ∧ ‖zn n - z (a + n * h)‖ ≤ C * h ^ r :=
  sorry

/-- 5.2: divergence for `|R(∞)| > 1`, on `y' = 1`, `0 = z - e^y`: the exact stages of the direct
approach give the recursion `daeTestZ`, and if the one-step defect
`d(h) = ∑_i (bᵀ A⁻¹)_i e^{h (A 𝟙)_i} + R(∞) - e^h` has a nonzero leading term then the error at
`t = 1` with `h = 1 / N` tends to infinity. `A` is invertible here: for a singular `A` the matrix
inverse is `0` and `R(∞) = 1`, so `hR` fails. -/
theorem tendsto_daeTestZ_of_one_lt {s : ℕ} {T : ButcherTableau s} (hb : ∑ i, T.b i = 1)
    (hR : 1 < |T.stabilityAtInfinity|)
    (hd : ∃ v : ℕ, ∃ C : ℝ, C ≠ 0 ∧
      (fun h : ℝ ↦ ∑ i, (T.b ᵥ* T.A⁻¹) i * Real.exp (h * ∑ j, T.A i j) +
          T.stabilityAtInfinity - Real.exp h - C * h ^ v) =O[𝓝 0] fun h ↦ h ^ (v + 1)) :
    (∀ (h : ℝ) (n : ℕ), T.IsDAEStage (fun _ ↦ (1 : ℝ)) (fun w : ℝ × ℝ ↦ w.2 - Real.exp w.1) h
        (n * h) (fun i ↦ n * h + h * ∑ j, T.A i j)
        (fun i ↦ Real.exp (n * h + h * ∑ j, T.A i j)) ∧
      T.daeStepY (fun _ ↦ (1 : ℝ)) h (n * h) (fun i ↦ n * h + h * ∑ j, T.A i j)
        (fun i ↦ Real.exp (n * h + h * ∑ j, T.A i j)) = (n + 1 : ℕ) * h ∧
      T.daeTestZ h (n + 1) = T.daeStepZ (T.daeTestZ h n)
        (fun i ↦ Real.exp (n * h + h * ∑ j, T.A i j))) ∧
    Tendsto (fun N : ℕ ↦ |T.daeTestZ (1 / N) N - Real.exp 1|) atTop atTop :=
  sorry

/-- 5.3: multistep methods for semi-explicit index-one problems. A method of order `p` with
`α k ≠ 0`, `β k ≠ 0`, the root condition for `ρ` (stability at `0`) and for `σ` (stability at
`∞`) has `y`- and `z`-errors bounded by a constant times the starting error plus `h^p`, for
numerical solutions within `ρ₀` of the solution. -/
theorem exists_norm_daeMultistep_error_le [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    {k : ℕ} {m : LinearMultistepMethod k} {f : E × F → E} {g : E × F → F} {y : ℝ → E}
    {z : ℝ → F} {a b : ℝ} {p : ℕ} (hαk : m.α (Fin.last k) ≠ 0) (hβk : m.β (Fin.last k) ≠ 0)
    (h0 : m.RootCondition) (hinf : (⟨m.β, m.α⟩ : LinearMultistepMethod k).RootCondition)
    (hord : m.OrderConditions p) (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hy : ∀ t ∈ Icc a b, HasDerivWithinAt y (f (y t, z t)) (Icc a b) t)
    (hz : ContinuousOn z (Icc a b)) (hyz : ∀ t ∈ Icc a b, g (y t, z t) = 0)
    (hgz : ∀ t ∈ Icc a b,
      IsUnit ((fderiv ℝ g (y t, z t)).comp (ContinuousLinearMap.inr ℝ E F))) :
    ∃ ρ₀ > 0, ∃ h₀ > 0, ∃ C : ℝ, ∀ h : ℝ, 0 < h → h ≤ h₀ → ∀ N : ℕ, a + N * h ≤ b →
      ∀ (Y : ℕ → E) (Z : ℕ → F),
        (∀ n, n + k ≤ N →
          ∑ j : Fin (k + 1), m.α j • Y (n + j) =
              h • ∑ j : Fin (k + 1), m.β j • f (Y (n + j), Z (n + j)) ∧
            ∑ j : Fin (k + 1), m.β j • g (Y (n + j), Z (n + j)) = 0) →
        (∀ n ≤ N, ‖Y n - y (a + n * h)‖ ≤ ρ₀ ∧ ‖Z n - z (a + n * h)‖ ≤ ρ₀) →
        ∀ n ≤ N, ‖Y n - y (a + n * h)‖ + ‖Z n - z (a + n * h)‖ ≤
          C * (∑ j ∈ Finset.range k, (‖Y j - y (a + j * h)‖ + ‖Z j - z (a + j * h)‖) +
            h ^ p) :=
  sorry

end IndexOne

/-! ## Layer 6: the exponential Euler method under parabolic smoothing -/

section Parabolic

open TauCeti.Semigroups

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

/-- 6.1: the negative fractional power `A^{-γ} x = Γ(γ)⁻¹ ∫_0^∞ t^{γ-1} S(t) x dt` of the
negative generator, and the identity for `γ = 0`. -/
def negFracPow (S : StronglyContinuousSemigroup X) (γ : ℝ) (x : X) : X :=
  if γ = 0 then x
  else (Real.Gamma γ)⁻¹ • ∫ t in Ioi (0 : ℝ), t ^ (γ - 1) • S.realOperator t x

/-- 6.1: the norm `‖A^α v‖` of `V = D(A^α)`: the norm of the preimage of `v` under `A^{-α}`, and
`⊤` off `V`. -/
def fracNorm (S : StronglyContinuousSemigroup X) (α : ℝ) (v : X) : ℝ≥0∞ :=
  ⨅ (w : X) (_ : negFracPow S α w = v), ‖w‖ₑ

/-- 6.1: the smoothing bound of an analytic semigroup: `‖A S(t) x‖ ≤ K / t ‖x‖` for `t > 0`. -/
def IsAnalyticBound (S : StronglyContinuousSemigroup X) (K : ℝ) : Prop :=
  ∀ t : ℝ, 0 < t → ∀ x : X,
    fracNorm S 1 (S.realOperator t x) ≤ ENNReal.ofReal (K / t) * ‖x‖ₑ

/-- 6.1: the parabolic smoothing estimate: for an exponentially stable semigroup with the
analytic bound, `‖A^γ S(t)‖ ≤ C t^{-γ}` for every `γ ≥ 0`. -/
theorem exists_fracNorm_realOperator_le {S : StronglyContinuousSemigroup X} {δ M K : ℝ}
    (hδ : 0 < δ) (hS : S.HasGrowthBound (-δ) M) (hK : IsAnalyticBound S K) {γ : ℝ}
    (hγ : 0 ≤ γ) :
    ∃ C : ℝ, ∀ t : ℝ, 0 < t → ∀ x : X,
      fracNorm S γ (S.realOperator t x) ≤ ENNReal.ofReal (C * t ^ (-γ)) * ‖x‖ₑ :=
  sorry

/-- 6.2: Hochbruck–Ostermann: the exponential Euler method for `u' + A u = g (t, u)` with `g`
locally Lipschitz from `V = D(A^α)` to `X` in a strip around the mild solution converges with
order one in `V`, with a constant independent of the stiffness:
`‖u_n - u(t_n)‖_V ≤ C h sup_{t ≤ t_n} ‖A^{β-1} f'(t)‖_V`, `f(t) = g (t, u t)`. -/
theorem exists_fracNorm_expEuler_error_le {S : StronglyContinuousSemigroup X} {δ M K : ℝ}
    (hδ : 0 < δ) (hS : S.HasGrowthBound (-δ) M) (hK : IsAnalyticBound S K)
    {α β T₁ R L : ℝ} (hα₀ : 0 ≤ α) (hα₁ : α < 1) (hβ₀ : 0 < β) (hβ₁ : β ≤ 1) (hR : 0 < R)
    {g : ℝ → X → X} {u f' : ℝ → X}
    (hu : IsMildSolutionOn (fun t r ↦ S.realOperator (t - r)) (fun _ ↦ 1) g u 0 T₁)
    (hg : ∀ t ∈ Icc 0 T₁, ∀ v w : X, fracNorm S α (v - u t) ≤ ENNReal.ofReal R →
      fracNorm S α (w - u t) ≤ ENNReal.ofReal R →
        ‖g t v - g t w‖ₑ ≤ ENNReal.ofReal L * fracNorm S α (v - w))
    (hf : ∀ t ∈ Icc 0 T₁, HasDerivWithinAt (fun r ↦ g r (u r)) (f' t) (Icc 0 T₁) t) :
    ∃ C : ℝ, ∀ Kf : ℝ≥0,
      (∀ t ∈ Icc 0 T₁, fracNorm S α (negFracPow S (1 - β) (f' t)) ≤ Kf) →
      ∃ h₀ > 0, ∀ h : ℝ, 0 < h → h ≤ h₀ → ∀ n : ℕ, n * h ≤ T₁ →
        fracNorm S α (oneStepSeq (expEulerIncrement (fun t r ↦ S.realOperator (t - r))
            (fun _ ↦ 1) g) 0 (fun _ ↦ h) (u 0) n - u (n * h)) ≤
          ENNReal.ofReal (C * h) *
            ⨆ t ∈ Icc 0 (n * h), fracNorm S α (negFracPow S (1 - β) (f' t)) :=
  sorry

end Parabolic

/-! ## Layer 7: symplectic Runge–Kutta methods and polynomial invariants -/

namespace ButcherTableau

variable {s : ℕ} (T : ButcherTableau s)

/-- 7.1: irreducibility in the form of Hairer's lemma: the stage-weight vectors of the trees span
`ℝ^s`. -/
def IsIrreducible : Prop :=
  Submodule.span ℝ (Set.range fun τ : OrderedTree ↦ τ.stageWeight T) = ⊤

/-- 7.1: symplecticity: for every smooth Hamiltonian with `L`-Lipschitz vector field on a
finite-dimensional symplectic space and `|h| L α < 1`, the derivative of the step map preserves
the symplectic form. -/
def IsSymplectic : Prop :=
  ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    (ω₀ : TauCeti.SymplecticForm V) (H : V → ℝ) (L : ℝ≥0) (α h t : ℝ) (y u v : V),
    (∀ i, ∑ j, |T.A i j| ≤ α) → ContDiff ℝ ∞ H →
    LipschitzWith L (ω₀.hamiltonianVectorField H) → |h| * L * α < 1 →
    ω₀ (fderiv ℝ (fun x ↦ x + h • T.increment (fun _ ↦ ω₀.hamiltonianVectorField H) t x h) y u)
        (fderiv ℝ (fun x ↦ x + h • T.increment (fun _ ↦ ω₀.hamiltonianVectorField H) t x h) y v) =
      ω₀ u v

/-- 7.1: Lasagni, Sanz-Serna, Suris; Hairer: an irreducible symplectic method has `M = 0`. -/
theorem algStabMatrix_eq_zero_of_isSymplectic (hirr : T.IsIrreducible)
    (hsym : T.IsSymplectic) : T.algStabMatrix = 0 :=
  sorry

/-- 7.2: no consistent Runge–Kutta method conserves the determinant for `n ≥ 3`: there are a
trace-free `A₀`, a step `h`, a starting value and a stage vector for `Y' = A₀ Y` whose step
changes the determinant. -/
theorem exists_det_step_ne {n : ℕ} (hn : 3 ≤ n) (hb : ∑ i, T.b i = 1) :
    ∃ A₀ : Matrix (Fin n) (Fin n) ℝ, A₀.trace = 0 ∧
      ∃ (h : ℝ) (Y₀ : Fin n → Fin n → ℝ) (k : Fin s → Fin n → Fin n → ℝ),
        T.IsStage (fun _ Y ↦ Matrix.of.symm (A₀ * Matrix.of Y)) 0 Y₀ h k ∧
          (Matrix.of (Y₀ + h • ∑ i, T.b i • k i)).det ≠ (Matrix.of Y₀).det :=
  sorry

end ButcherTableau

/-- 7.1: the Gauss methods satisfy `M = 0`. -/
theorem gauss_algStabMatrix_eq_zero {s : ℕ} {c : Fin s → ℝ} (hc : Function.Injective c)
    (hroot : ∀ i, (gaussNodePoly s).IsRoot (c i)) : (collocationTableau c).algStabMatrix = 0 :=
  sorry

/-! ## Layer 8: backward error analysis -/

section Modified

variable (𝕜 : Type*) [NontriviallyNormedField 𝕜] {E : Type*} [NormedAddCommGroup E]
  [NormedSpace 𝕜 E]

/-- 8.1: the Lie derivative `(D g) y = g' y (u y)` of `g` along `u`. -/
def lieDeriv (g u : E → E) (y : E) : E := fderiv 𝕜 g y (u y)

/-- 8.1: the iterated Lie derivative `D_{k₁} ⋯ D_{k_{i-1}} F_{k_i}` of a word `[k₁, …, k_i]`,
with `D_k g = g' F_k`. -/
def lieWord (F : ℕ → E → E) : List ℕ → E → E
  | [] => 0
  | [k] => F k
  | k :: l => lieDeriv 𝕜 (lieWord F l) (F k)

/-- 8.1: the recursion of the modified equation, run `n` times:
`f_j = d_j - ∑_{i ≥ 2} 1 / i! ∑_{k₁ + ⋯ + k_i = j} D_{k₁} ⋯ D_{k_{i-1}} f_{k_i}`. -/
def modAux (d : ℕ → E → E) : ℕ → ℕ → E → E
  | 0, _ => 0
  | n + 1, j => d j - ∑ c ∈ Finset.univ.filter (fun c : Composition j ↦ 2 ≤ c.length),
      ((c.length.factorial : 𝕜)⁻¹) • lieWord 𝕜 (modAux d n) c.blocks

/-- 8.1: the coefficient `f_j` of the modified equation `ỹ' = f_1 ỹ + h f_2 ỹ + ⋯` of a method
with Taylor coefficients `Φ_h(y) = y + h d_1 y + h^2 d_2 y + ⋯`. -/
def modifiedCoeff (d : ℕ → E → E) (j : ℕ) : E → E := modAux 𝕜 d j j

/-- 8.1: the Taylor coefficient `(1 / j!) D^{j-1} f` of the exact flow. -/
def flowCoeff (f : E → E) (j : ℕ) : E → E :=
  ((j.factorial : 𝕜)⁻¹) • (fun g ↦ lieDeriv 𝕜 g f)^[j - 1] f

/-- 8.1: for a method of order `p ≥ 1` the modified equation is `f + h^p f_{p+1} + ⋯`, with
`f_{p+1}` the leading local error coefficient. -/
theorem modifiedCoeff_eq_zero_of_eq_flowCoeff {f : E → E} {d : ℕ → E → E} {p : ℕ}
    (hp : 1 ≤ p) (h1 : d 1 = f) (hd : ∀ j, 2 ≤ j → j ≤ p → d j = flowCoeff 𝕜 f j) :
    (∀ j, 2 ≤ j → j ≤ p → modifiedCoeff 𝕜 d j = 0) ∧
      modifiedCoeff 𝕜 d (p + 1) = d (p + 1) - flowCoeff 𝕜 f (p + 1) :=
  sorry

end Modified

section Analytic

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

open Metric

/-- 8.3: the constant `η = 2 max (κ, μ / (2 ln 2 - 1))`. -/
def bwdEta (κ μ : ℝ) : ℝ := 2 * max κ (μ / (2 * Real.log 2 - 1))

/-- 8.4: the step bound `h₀ = R / (e η M)`. -/
def bwdH0 (R M κ μ : ℝ) : ℝ := R / (Real.exp 1 * bwdEta κ μ * M)

/-- 8.4: the constant `γ = e (2 + 1.65 η + μ)`. -/
def bwdGamma (κ μ : ℝ) : ℝ := Real.exp 1 * (2 + 1.65 * bwdEta κ μ + μ)

/-- 8.4: the truncated modified field `F_N = f_1 + h f_2 + ⋯ + h^{N-1} f_N`. -/
def truncatedModifiedField (d : ℕ → E → E) (h : ℝ) (N : ℕ) (y : E) : E :=
  ∑ j ∈ Finset.range N, ((h : ℂ) ^ j) • modifiedCoeff ℂ d (j + 1) y

/-- 8.2: Cauchy estimates for Runge–Kutta methods with complex steps: if `f` is holomorphic and
bounded by `M` on `B_{2R}(y₀)`, `∑ |b_i| ≤ μ` and `∑_j |a_ij| ≤ κ`, then for `|h| 2 κ M / R < 1`
the stage equations have a unique solution in the `R / 2`-balls, the increment is the convergent
series `∑ h^j d_j y`, and `‖d_j y‖ ≤ μ M (2 κ M / R)^{j-1}` on `B_R(y₀)`. -/
theorem exists_rk_taylorCoeff_bound {s : ℕ} (T : ButcherTableau s) {f : E → E} {y₀ : E}
    {R M κ μ : ℝ} (hR : 0 < R) (hM : 0 < M) (hκ₀ : 0 ≤ κ) (hκ : ∀ i, ∑ j, |T.A i j| ≤ κ)
    (hμ : ∑ i, |T.b i| ≤ μ) (hf : DifferentiableOn ℂ f (closedBall y₀ (2 * R)))
    (hfM : ∀ y ∈ closedBall y₀ (2 * R), ‖f y‖ ≤ M) :
    ∃ d : ℕ → E → E, (∀ j, DifferentiableOn ℂ (d j) (ball y₀ R)) ∧
      (∀ j, 1 ≤ j → ∀ y ∈ closedBall y₀ R, ‖d j y‖ ≤ μ * M * (2 * κ * M / R) ^ (j - 1)) ∧
      ∀ y ∈ closedBall y₀ R, ∀ h : ℂ, ‖h‖ * (2 * κ * M / R) < 1 →
        (∃! g : Fin s → E, ∀ i, ‖g i - y‖ ≤ R / 2 ∧ g i = y + h • ∑ j, (T.A i j : ℂ) • f (g j)) ∧
        ∀ g : Fin s → E, (∀ i, ‖g i - y‖ ≤ R / 2 ∧ g i = y + h • ∑ j, (T.A i j : ℂ) • f (g j)) →
          HasSum (fun j : ℕ ↦ h ^ (j + 1) • d (j + 1) y) (h • ∑ i, (T.b i : ℂ) • f (g i)) :=
  sorry

/-- 8.3: Benettin–Giorgilli bounds of the modified coefficients: under the bounds of 8.2 with
`d_1 = f` on `B_R(y₀)`, `‖f_j y‖ ≤ ln 2 η M (η M j / R)^{j-1}` on `B_{R/2}(y₀)`. -/
theorem norm_modifiedCoeff_le {f : E → E} {d : ℕ → E → E} {y₀ : E} {R M κ μ : ℝ}
    (hR : 0 < R) (hM : 0 < M) (hκ₀ : 0 ≤ κ) (hμ₀ : 0 ≤ μ)
    (hf : DifferentiableOn ℂ f (closedBall y₀ (2 * R)))
    (hfM : ∀ y ∈ closedBall y₀ (2 * R), ‖f y‖ ≤ M)
    (hd : ∀ j, DifferentiableOn ℂ (d j) (ball y₀ R)) (hd₁ : ∀ y ∈ ball y₀ R, d 1 y = f y)
    (hdM : ∀ j, 1 ≤ j → ∀ y ∈ ball y₀ R, ‖d j y‖ ≤ μ * M * (2 * κ * M / R) ^ (j - 1)) :
    ∀ j, 1 ≤ j → ∀ y ∈ closedBall y₀ (R / 2),
      ‖modifiedCoeff ℂ d j y‖ ≤
        Real.log 2 * bwdEta κ μ * M * (bwdEta κ μ * M * j / R) ^ (j - 1) :=
  sorry

/-- 8.4: the exponentially small local error: under the hypotheses of 8.3 (with `d_1 = f`), for
`μ ≥ 1`, `0 < h ≤ h₀ / 4` and
`N = ⌊h₀ / h⌋`, the solution of the truncated modified equation from `y₀` stays in
`B_{R/2}(y₀)` up to time `h` and differs from the step by at most `h γ M e^{-h₀/h}`. -/
theorem exists_truncatedFlow_norm_sub_le {f : E → E} {d : ℕ → E → E} {y₀ : E} {R M κ μ : ℝ}
    (hR : 0 < R) (hM : 0 < M) (hκ₀ : 0 ≤ κ) (hμ₁ : 1 ≤ μ)
    (hf : DifferentiableOn ℂ f (closedBall y₀ (2 * R)))
    (hfM : ∀ y ∈ closedBall y₀ (2 * R), ‖f y‖ ≤ M)
    (hd : ∀ j, DifferentiableOn ℂ (d j) (ball y₀ R)) (hd₁ : ∀ y ∈ ball y₀ R, d 1 y = f y)
    (hdM : ∀ j, 1 ≤ j → ∀ y ∈ ball y₀ R, ‖d j y‖ ≤ μ * M * (2 * κ * M / R) ^ (j - 1))
    {h : ℝ} (hh : 0 < h) (hh₀ : h ≤ bwdH0 R M κ μ / 4) :
    ∃ φ : ℝ → E, φ 0 = y₀ ∧ (∀ t ∈ Icc 0 h, φ t ∈ closedBall y₀ (R / 2)) ∧
      (∀ t ∈ Icc 0 h, HasDerivWithinAt φ
        (truncatedModifiedField d h ⌊bwdH0 R M κ μ / h⌋₊ (φ t)) (Icc 0 h) t) ∧
      ‖(y₀ + ∑' j : ℕ, ((h : ℂ) ^ (j + 1)) • d (j + 1) y₀) - φ h‖ ≤
        h * bwdGamma κ μ * M * Real.exp (-(bwdH0 R M κ μ) / h) :=
  sorry

/-- 8.5: the conditional energy estimate, the analytic core of long-time energy conservation,
with the modified energy `H̃` as data. If the hypotheses of 8.4, with `d_1 = f`, hold around
every point of `K`, a
function `H̃` holomorphic and `Λ`-Lipschitz on the `R / 2`-balls around `K` is a first integral of
the truncated modified field there and is within `c h^p` of `H` on `K`, then along every
numerical orbit in `K` the drift of `H̃` is at most `n h γ M Λ e^{-h₀/h}`; over `n h ≤ e^{h₀/(2h)}`
the drift of `H̃` is at most `γ M Λ e^{-h₀/(2h)}` and that of `H` at most
`2 c h^p + γ M Λ e^{-h₀/(2h)}`. -/
theorem norm_modifiedEnergy_sub_le {f : E → E} {d : ℕ → E → E} {K : Set E} {R M κ μ c : ℝ}
    {Λ : ℝ≥0} {p : ℕ} (hR : 0 < R) (hM : 0 < M) (hκ₀ : 0 ≤ κ) (hμ₁ : 1 ≤ μ)
    (hf : ∀ y₀ ∈ K, DifferentiableOn ℂ f (closedBall y₀ (2 * R)))
    (hfM : ∀ y₀ ∈ K, ∀ y ∈ closedBall y₀ (2 * R), ‖f y‖ ≤ M)
    (hd : ∀ y₀ ∈ K, ∀ j, DifferentiableOn ℂ (d j) (ball y₀ R))
    (hd₁ : ∀ y₀ ∈ K, ∀ y ∈ ball y₀ R, d 1 y = f y)
    (hdM : ∀ y₀ ∈ K, ∀ j, 1 ≤ j → ∀ y ∈ ball y₀ R,
      ‖d j y‖ ≤ μ * M * (2 * κ * M / R) ^ (j - 1))
    {h : ℝ} (hh : 0 < h) (hh₀ : h ≤ bwdH0 R M κ μ / 4) {Htilde H : E → ℂ}
    (hHtilde : ∀ y₀ ∈ K, DifferentiableOn ℂ Htilde (ball y₀ R))
    (hcons : ∀ y₀ ∈ K, ∀ y ∈ closedBall y₀ (R / 2),
      fderiv ℂ Htilde y (truncatedModifiedField d h ⌊bwdH0 R M κ μ / h⌋₊ y) = 0)
    (hLip : ∀ y₀ ∈ K, LipschitzOnWith Λ Htilde (closedBall y₀ (R / 2)))
    (hclose : ∀ y ∈ K, ‖Htilde y - H y‖ ≤ c * h ^ p) {yn : ℕ → E}
    (hstep : ∀ n, yn (n + 1) = yn n + ∑' j : ℕ, ((h : ℂ) ^ (j + 1)) • d (j + 1) (yn n))
    (hK : ∀ n, yn n ∈ K) :
    ∀ n : ℕ, ‖Htilde (yn n) - Htilde (yn 0)‖ ≤
        n * h * bwdGamma κ μ * M * Λ * Real.exp (-(bwdH0 R M κ μ) / h) ∧
      (n * h ≤ Real.exp (bwdH0 R M κ μ / (2 * h)) →
        ‖Htilde (yn n) - Htilde (yn 0)‖ ≤
            bwdGamma κ μ * M * Λ * Real.exp (-(bwdH0 R M κ μ) / (2 * h)) ∧
          ‖H (yn n) - H (yn 0)‖ ≤
            2 * c * h ^ p + bwdGamma κ μ * M * Λ * Real.exp (-(bwdH0 R M κ μ) / (2 * h))) :=
  sorry

end Analytic

namespace ButcherTableau

variable {s : ℕ} (T : ButcherTableau s)

/-- 8.5: the Taylor coefficient `d_j y = (1 / j!) ∂_h^j Φ_h(y) |_{h=0}` of the Runge–Kutta step
for an autonomous field. -/
def rkTaylorCoeff {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (f : V → V) (j : ℕ)
    (y : V) : V :=
  ((j.factorial : ℝ)⁻¹) • iteratedDeriv j (fun h : ℝ ↦ y + h • T.increment (fun _ ↦ f) 0 y h) 0

/-- 8.5: Benettin–Giorgilli, Tang: the modified equation of a symplectic method applied to a
Hamiltonian system is Hamiltonian: every coefficient `f_j` is the Hamiltonian vector field of a
smooth `H_j`. -/
theorem exists_modifiedHamiltonian (hT : T.IsSymplectic) {V : Type} [NormedAddCommGroup V]
    [NormedSpace ℝ V] [FiniteDimensional ℝ V] (ω₀ : TauCeti.SymplecticForm V) {H : V → ℝ}
    {L : ℝ≥0} (hH : ContDiff ℝ ∞ H) (hX : LipschitzWith L (ω₀.hamiltonianVectorField H)) :
    ∀ j, 1 ≤ j → ∃ Hj : V → ℝ, ContDiff ℝ ∞ Hj ∧
      modifiedCoeff ℝ (T.rkTaylorCoeff (ω₀.hamiltonianVectorField H)) j =
        ω₀.hamiltonianVectorField Hj :=
  sorry

end ButcherTableau

/-! ## Layer 9: splitting methods -/

section Splitting

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {f₁ f₂ : E → E} {K₁ K₂ : ℝ≥0}

/-- 9.1: the Strang splitting step `φ^{[1]}_{t/2} ∘ φ^{[2]}_t ∘ φ^{[1]}_{t/2}`. -/
def strangStep (h₁ : LipschitzWith K₁ f₁) (h₂ : LipschitzWith K₂ f₂) (t : ℝ) (y : E) : E :=
  TauCeti.flowOfLipschitz f₁ h₁ (t / 2)
    (TauCeti.flowOfLipschitz f₂ h₂ t (TauCeti.flowOfLipschitz f₁ h₁ (t / 2) y))

/-- 9.1: the Lie–Trotter splitting of globally Lipschitz fields has local error `O(t^2)`; no
smoothness is needed. -/
theorem lieTrotter_sub_flow_isBigO (h₁ : LipschitzWith K₁ f₁) (h₂ : LipschitzWith K₂ f₂)
    (y : E) :
    (fun t ↦ TauCeti.flowOfLipschitz f₂ h₂ t (TauCeti.flowOfLipschitz f₁ h₁ t y) -
        TauCeti.flowOfLipschitz (fun x ↦ f₁ x + f₂ x) (h₁.add h₂) t y) =O[𝓝 0]
      fun t ↦ t ^ 2 :=
  sorry

/-- 9.1: the Strang splitting of globally Lipschitz `C²` fields has local error `O(t^3)`. -/
theorem strangStep_sub_flow_isBigO (h₁ : LipschitzWith K₁ f₁) (h₂ : LipschitzWith K₂ f₂)
    (hc₁ : ContDiff ℝ 2 f₁) (hc₂ : ContDiff ℝ 2 f₂) (y : E) :
    (fun t ↦ strangStep h₁ h₂ t y -
        TauCeti.flowOfLipschitz (fun x ↦ f₁ x + f₂ x) (h₁.add h₂) t y) =O[𝓝 0]
      fun t ↦ t ^ 3 :=
  sorry

/-- 9.1: the Strang splitting is symmetric. A proved sanity check. -/
theorem strangStep_neg_strangStep (h₁ : LipschitzWith K₁ f₁) (h₂ : LipschitzWith K₂ f₂)
    (t : ℝ) (y : E) : strangStep h₁ h₂ (-t) (strangStep h₁ h₂ t y) = y := by
  simp only [strangStep, neg_div, ← Flow.map_add, neg_add_cancel, Flow.map_zero_apply]

/-- 9.2: the symmetric Baker–Campbell–Hausdorff formula to third order:
`e^{tA/2} e^{tB} e^{tA/2} = exp (t (A + B) + t^3 D) + O(t^5)`,
`D = -[A, [A, B]] / 24 + [B, [B, A]] / 12`. -/
theorem exp_strang_sub_exp_isBigO {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]
    [CompleteSpace 𝔸] (A B : 𝔸) :
    (fun t : ℝ ↦ exp ((t / 2) • A) * exp (t • B) * exp ((t / 2) • A) -
        exp (t • (A + B) + t ^ 3 • (-(1 / 24 : ℝ) • (A * (A * B - B * A) - (A * B - B * A) * A) +
          (1 / 12 : ℝ) • (B * (B * A - A * B) - (B * A - A * B) * B)))) =O[𝓝 0]
      fun t ↦ t ^ 5 :=
  sorry

end Splitting

#check @TauCeti.Semigroups.StronglyContinuousSemigroup
#check @TauCeti.Semigroups.StronglyContinuousSemigroup.realOperator
#check @TauCeti.Semigroups.StronglyContinuousSemigroup.HasGrowthBound
#check @TauCeti.flowOfLipschitz
#check @TauCeti.hasDerivAt_flowOfLipschitz
#check @TauCeti.contDiff_flowOfLipschitz_apply
#check @TauCeti.SymplecticForm
#check @TauCeti.SymplecticForm.hamiltonianVectorField
#check @TauCeti.SymplecticForm.apply_fderiv_hamiltonianFlow
#check @Polynomial.roots
#check @Squarefree
#check @Complex.exp
#check @Lagrange.basis
#check @Polynomial.shiftedLegendre
#check @Matrix.PosSemidef
#check @Matrix.fromBlocks
#check @Matrix.reindex
#check @Matrix.fromCols
#check @Matrix.rank
#check @Matrix.of
#check @nilpotencyClass
#check @Real.Gamma
#check @NormedSpace.exp
#check @iteratedDeriv
#check @Composition
#check @LipschitzWith.add
#check @Flow.map_add

end TauCetiRoadmap.StiffStabilityDAEsAndGeometricIntegration
