import Mathlib
import TauCeti.Analysis.Semigroups.Basic
import TauCeti.Analysis.Semigroups.Generator
import TauCeti.Analysis.Semigroups.Dissipative.Basic
import TauCetiRoadmap.SkorokhodSpace.Suggested

/-!
# Markov processes: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states, against the pinned Mathlib and Tau Ceti and the path space of the roadmap
SkorokhodSpace, a selection of headline theorems, each with `sorry`, together with the
definitions they need; every definition has a real body.

Paths are SkorokhodSpace's `Cadlag E` (`D([0,∞);E)` with the J1 topology); its `Suggested.lean`
is imported because the pinned Tau Ceti has the carrier `TauCeti.Cadlag` but not yet its topology.
Strongly continuous semigroups and their generators are Tau Ceti's.

Stated here:

* Layer 1: dissipative multivalued operators, the positive maximum principle, positive and Feller
  semigroups on `C₀(E)`, and Hille–Yosida for positive semigroups (§1.4);
* Layer 2: transition semigroups of sub-Markov kernels (§2.1);
* Layer 3: the bounded jump generator (§3.1);
* Layer 4: Markov families, existence of the Feller process on `D` and convergence of Feller
  processes (§4.2), and the strong Markov property (§4.3);
* Layer 6: martingale problems, well-posedness, uniqueness from one-dimensional laws (§6.3) and
  existence on a compact state space (§6.5), and well-posedness of bounded jump perturbations of
  a Feller generator (§6.7);
* Layer 7: Lévy-type operators and Courrège's theorem (§§7.1–7.2);
* Layer 11: the extended generator of a PDMP with one component and no active boundary, and the
  martingale property (§§11.5, 11.7);
* Layer 12: Harris's theorem (§12.1).

Not stated here, each with the reason:

* localization (§6.6): nothing is lacking, it is left out to keep this file short. It would be
  stated with Mathlib's `MeasureTheory.IsStoppingTime` for `coordFiltration` and with
  SkorokhodSpace's `Cadlag.stop`;
* the convergence theorems of §§8.1–8.4 and Layer 10: the limit is a law on `Cadlag E`, and weak
  convergence to it is Mathlib's, for the topology of SkorokhodSpace. But the approximating
  processes live on other probability spaces, with their own filtrations (§§8.2–8.4, 10.1) or
  state spaces (§8.1), and this file does not set them up, nor the families `Â_n` of §8.2;
* Stroock's theorem (§7.6): the time-dependent martingale problem of §6.8, not defined here;
* PDMPs with several components or an active boundary (§§11.1–11.6): the ambient space `Ē`, the
  boundary traces and the extended generator;
* the ergodicity theorems of §§12.3–12.6: the PDMP semigroup as a constructed object.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped NNReal ENNReal ZeroAtInfty BoundedContinuousFunction

namespace TauCetiRoadmap.MarkovProcesses

open TauCetiRoadmap.SkorokhodSpace (Cadlag)

/-! ## Layer 1: semigroups on function spaces -/

section Layer1

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

/-- A multivalued linear operator, as a submodule of `L × L`, is dissipative when
`‖λ f − g‖ ≥ λ ‖f‖` for all `(f, g)` in it and all `λ > 0` (EK, p. 21). -/
def IsDissipativeRel (A : Submodule ℝ (L × L)) : Prop :=
  ∀ p ∈ A, ∀ lam : ℝ, 0 < lam → lam * ‖p.1‖ ≤ ‖lam • p.1 - p.2‖

end Layer1

section Feller

variable {E : Type*} [TopologicalSpace E]

/-- The positive maximum principle (EK, p. 165): if `f` attains a nonnegative maximum at `x₀`,
then `g(x₀) ≤ 0`, for every pair `(f, g)` of `A`. -/
def PositiveMaximumPrinciple (A : Set (C₀(E, ℝ) × C₀(E, ℝ))) : Prop :=
  ∀ p ∈ A, ∀ x₀ : E, 0 ≤ p.1 x₀ → (∀ x, p.1 x ≤ p.1 x₀) → p.2 x₀ ≤ 0

/-- A contraction semigroup on `C₀(E)` is positive when each operator maps nonnegative functions
to nonnegative functions. -/
def IsPositiveSemigroup (S : TauCeti.Semigroups.ContractionSemigroup C₀(E, ℝ)) : Prop :=
  ∀ (t : ℝ≥0) (f : C₀(E, ℝ)), (∀ x, 0 ≤ f x) → ∀ x, 0 ≤ S t f x

/-- A Feller semigroup (EK, p. 166): a positive strongly continuous contraction semigroup on
`C₀(E)` that is conservative, stated through the kernels: `T(t)f(x)` can be made arbitrarily
close to `1` with `0 ≤ f ≤ 1`. -/
def IsFellerSemigroup (S : TauCeti.Semigroups.ContractionSemigroup C₀(E, ℝ)) : Prop :=
  IsPositiveSemigroup S ∧
    ∀ (t : ℝ≥0) (x : E) (ε : ℝ), 0 < ε →
      ∃ f : C₀(E, ℝ), (∀ y, 0 ≤ f y ∧ f y ≤ 1) ∧ 1 - ε < S t f x

/-- §1.4, Hille–Yosida for positive semigroups (EK, Theorem 4.2.2, p. 165): a densely defined
operator on `C₀(E)` satisfying the positive maximum principle, with `λ − A` of dense range for
some `λ > 0`, has a closure generating a positive contraction semigroup. -/
theorem exists_positiveSemigroup_of_positiveMaximumPrinciple
    [LocallyCompactSpace E] [SecondCountableTopology E]
    (A : C₀(E, ℝ) →ₗ.[ℝ] C₀(E, ℝ)) (hdense : Dense (A.domain : Set C₀(E, ℝ)))
    (hpmp : PositiveMaximumPrinciple {p | ∃ f : A.domain, p = ((f : C₀(E, ℝ)), A f)})
    (hrange : ∃ lam : ℝ, 0 < lam ∧
      Dense (Set.range fun f : A.domain => lam • (f : C₀(E, ℝ)) - A f)) :
    A.IsClosable ∧ ∃ S : TauCeti.Semigroups.ContractionSemigroup C₀(E, ℝ),
      S.toStronglyContinuousSemigroup.generator = A.closure ∧ IsPositiveSemigroup S := by
  sorry

end Feller

/-! ## Layer 2: transition semigroups -/

section Layer2

variable {E : Type*} [MeasurableSpace E]

/-- §2.1. A transition semigroup of sub-Markov kernels, jointly measurable in time and space. -/
structure SubMarkovSemigroup (E : Type*) [MeasurableSpace E] where
  /-- The kernel at time `t`. -/
  kernel : ℝ≥0 → Kernel E E
  kernel_zero : kernel 0 = Kernel.id
  kernel_add : ∀ s t, kernel (s + t) = (kernel t) ∘ₖ (kernel s)
  subMarkov : ∀ t x, kernel t x univ ≤ 1
  measurable : ∀ s : Set E, MeasurableSet s → Measurable fun p : ℝ≥0 × E => kernel p.1 p.2 s

/-- The semigroup is conservative, or a Markov semigroup, when every kernel is Markov. -/
def SubMarkovSemigroup.IsConservative (P : SubMarkovSemigroup E) : Prop :=
  ∀ t x, P.kernel t x univ = 1

end Layer2

/-! ## Layer 3: bounded jump generators -/

section Layer3

variable {E : Type*} [MeasurableSpace E]

/-- §3.1. The bounded jump generator `Af(x) = λ(x) ∫ (f(y) − f(x)) μ(x, dy)` (EK, (2.1), p. 162). -/
def jumpGenerator (rate : E → ℝ) (μ : Kernel E E) (f : E → ℝ) : E → ℝ :=
  fun x => rate x * ∫ y, (f y - f x) ∂(μ x)

end Layer3

/-! ## Martingale problems -/

section MartingaleProblem

variable {E : Type*} [MetricSpace E] [MeasurableSpace E] [BorelSpace E]

/-- The value at time `t` of a path. -/
def eval (t : ℝ≥0) (ω : Cadlag E) : E := ω t

/-- The natural filtration of the coordinate process: at time `t`, the σ-algebra generated by
the evaluations at times `s ≤ t`. It is intersected with the Borel σ-algebra so that the
definition needs no measurability input; for separable `E` the evaluations are Borel
(SkorokhodSpace §1.4) and the intersection changes nothing. -/
def coordFiltration : Filtration ℝ≥0 (inferInstance : MeasurableSpace (Cadlag E)) where
  seq t := (⨆ s ≤ t, MeasurableSpace.comap (eval (E := E) s) inferInstance) ⊓ inferInstance
  mono' _ _ hst := inf_le_inf_right _ (iSup₂_mono' fun s hs => ⟨s, hs.trans hst, le_rfl⟩)
  le' _ := inf_le_right

/-- A Markov family starts at the specified point. At each deterministic time, its conditional
transition law is the corresponding marginal of the family started at the current position. -/
def IsMarkovFamily (P : Kernel E (Cadlag E)) : Prop :=
  IsMarkovKernel P ∧ ∀ x : E, (P x).map (eval 0) = Measure.dirac x ∧
    ∀ (s t : ℝ≥0) (f : E → ℝ), Measurable f → Bornology.IsBounded (Set.range f) →
      (P x)[fun ω => f (ω (s + t)) | coordFiltration s] =ᵐ[P x]
        fun ω => ∫ ω', f (ω' t) ∂(P (ω s))

/-- The Dynkin process `f(X_t) − ∫_0^t g(X_s) ds` of a pair `(f, g)` along the coordinate
process. -/
def dynkinProcess (f g : E → ℝ) (t : ℝ≥0) (ω : Cadlag E) : ℝ :=
  f (ω t) - ∫ s in (0 : ℝ)..(t : ℝ), g (ω s.toNNReal)

/-- §6.1. `P` solves the martingale problem for `(A, μ)` (EK, pp. 173–174): it is a probability
on paths with initial law `μ`, and every Dynkin process of a pair of `A` is a martingale for the
natural filtration. The pairs in `A` must consist of bounded Borel functions. -/
def IsMartingaleSolution (A : Set ((E → ℝ) × (E → ℝ))) (μ : Measure E)
    (P : Measure (Cadlag E)) : Prop :=
  IsProbabilityMeasure P ∧ P.map (eval 0) = μ ∧
    ∀ p ∈ A, Measurable p.1 ∧ Measurable p.2 ∧ Bornology.IsBounded (Set.range p.1) ∧
      Bornology.IsBounded (Set.range p.2) ∧ Martingale (dynkinProcess p.1 p.2) coordFiltration P

/-- §6.1. The martingale problem is well posed when every initial probability has exactly one
solution law on `D`. -/
def WellPosed (A : Set ((E → ℝ) × (E → ℝ))) : Prop :=
  ∀ μ : Measure E, IsProbabilityMeasure μ → ∃! P : Measure (Cadlag E), IsMartingaleSolution A μ P

/-- §6.3 (EK, Theorem 4.4.2, p. 184): if any two solutions with the same initial law have the
same one-dimensional laws, the martingale problem is well posed as soon as solutions exist. -/
theorem wellPosed_of_oneDimensional [SecondCountableTopology E] [CompleteSpace E]
    (A : Set ((E → ℝ) × (E → ℝ)))
    (hex : ∀ μ : Measure E, IsProbabilityMeasure μ → ∃ P, IsMartingaleSolution A μ P)
    (h1 : ∀ μ P Q, IsMartingaleSolution A μ P → IsMartingaleSolution A μ Q →
      ∀ t, P.map (eval t) = Q.map (eval t)) :
    WellPosed A := by
  sorry

/-- §6.5 (EK, Theorem 4.5.4 and Remark 4.5.5, p. 199), on a compact state space: a linear
operator on `C(E)` with dense domain, satisfying the positive maximum principle and containing
`(1, 0)`, has a solution of its martingale problem with paths in `D([0,∞);E)` for every initial
law. -/
theorem exists_isMartingaleSolution [CompactSpace E] [SecondCountableTopology E]
    (A : Submodule ℝ (C₀(E, ℝ) × C₀(E, ℝ))) (hA : PositiveMaximumPrinciple (E := E) (A : Set (C₀(E, ℝ) × C₀(E, ℝ))))
    (hdense : Dense (Prod.fst '' (A : Set (C₀(E, ℝ) × C₀(E, ℝ)))))
    (hone : ∃ q ∈ A, (∀ x, q.1 x = 1) ∧ ∀ x, q.2 x = 0)
    (μ : Measure E) [IsProbabilityMeasure μ] :
    ∃ P, IsMartingaleSolution {p | ∃ q ∈ A, p = (⇑q.1, ⇑q.2)} μ P := by
  sorry

end MartingaleProblem

/-! ## Layer 4: Feller processes -/

section Layer4

variable {E : Type*} [MetricSpace E] [MeasurableSpace E] [BorelSpace E]

/-- §4.2 (EK, Theorem 4.2.7, p. 169, and Corollary 4.2.8): every Feller semigroup on `C₀(E)`,
`E` locally compact and separable, is the semigroup of a Markov family on `D([0,∞);E)`. -/
theorem exists_fellerProcess [LocallyCompactSpace E] [SecondCountableTopology E]
    (S : TauCeti.Semigroups.ContractionSemigroup C₀(E, ℝ)) (hS : IsFellerSemigroup S) :
    ∃ P : Kernel E (Cadlag E), IsMarkovFamily P ∧
      ∀ (x : E) (t : ℝ≥0) (f : C₀(E, ℝ)), ∫ ω, f (ω t) ∂(P x) = S t f x := by
  sorry

/-- §4.2 (EK, Theorem 4.2.5, p. 167): if Feller semigroups `S n` converge to a Feller semigroup
`T`, on every `f ∈ C₀(E)` uniformly on bounded time intervals, and the initial laws converge
weakly, then the laws on `D([0,∞);E)` of their Markov families converge weakly. -/
theorem tendsto_fellerProcess [LocallyCompactSpace E] [SecondCountableTopology E]
    (S : ℕ → TauCeti.Semigroups.ContractionSemigroup C₀(E, ℝ))
    (T : TauCeti.Semigroups.ContractionSemigroup C₀(E, ℝ))
    (hS : ∀ n, IsFellerSemigroup (S n)) (hT : IsFellerSemigroup T)
    (hconv : ∀ (f : C₀(E, ℝ)) (t₀ : ℝ≥0),
      Tendsto (fun n => ⨆ t : Set.Iic t₀, ‖S n t f - T t f‖) atTop (𝓝 0))
    (P : ℕ → Kernel E (Cadlag E)) (Q : Kernel E (Cadlag E))
    (hP : ∀ n, IsMarkovFamily (P n)) (hQ : IsMarkovFamily Q)
    (hPS : ∀ (n : ℕ) (x : E) (t : ℝ≥0) (f : C₀(E, ℝ)), ∫ ω, f (ω t) ∂(P n x) = S n t f x)
    (hQT : ∀ (x : E) (t : ℝ≥0) (f : C₀(E, ℝ)), ∫ ω, f (ω t) ∂(Q x) = T t f x)
    (ν : ℕ → ProbabilityMeasure E) (ν₀ : ProbabilityMeasure E) (hν : Tendsto ν atTop (𝓝 ν₀))
    (G : Cadlag E →ᵇ ℝ) :
    Tendsto (fun n => ∫ ω, G ω ∂((ν n : Measure E).bind (P n))) atTop
      (𝓝 (∫ ω, G ω ∂((ν₀ : Measure E).bind Q))) := by
  sorry

/-- §4.3, path form of the strong Markov property (EK, Theorem 4.2.7, p. 169): for the Markov
family of a Feller semigroup and a stopping time `τ` of the right-continuous filtration `F_{t+}`,
the law of the path after `τ` given `F_{τ+}` is, on `{τ < ∞}`, the law of the family started at
`X(τ)`. -/
theorem strongMarkov_fellerProcess [LocallyCompactSpace E] [SecondCountableTopology E]
    (S : TauCeti.Semigroups.ContractionSemigroup C₀(E, ℝ)) (hS : IsFellerSemigroup S)
    (P : Kernel E (Cadlag E)) (hP : IsMarkovFamily P)
    (hPS : ∀ (x : E) (t : ℝ≥0) (f : C₀(E, ℝ)), ∫ ω, f (ω t) ∂(P x) = S t f x)
    (τ : Cadlag E → WithTop ℝ≥0) (hτ : IsStoppingTime (coordFiltration (E := E)).rightCont τ)
    (G : Cadlag E → ℝ) (hG : Measurable G) (hGb : Bornology.IsBounded (Set.range G)) (x : E) :
    (P x)[fun ω => {ω | τ ω < ⊤}.indicator
        (fun ω => G (Cadlag.shift ((τ ω).untopD 0) ω)) ω | hτ.measurableSpace] =ᵐ[P x]
      fun ω => {ω | τ ω < ⊤}.indicator (fun ω => ∫ ω', G ω' ∂(P (ω ((τ ω).untopD 0)))) ω := by
  sorry

/-- §6.7, bounded jump perturbations of a Feller generator: if the closure of `A` is the graph of
the generator of a Feller semigroup, the martingale problem for
`{(f, g + λ ∫ (f(y) − f(·)) μ(·, dy)) : (f, g) ∈ A}` is well posed, for a bounded Borel rate `λ` and
any Markov kernel `μ`. -/
theorem wellPosed_add_jumpGenerator [LocallyCompactSpace E] [SecondCountableTopology E]
    [CompleteSpace E]
    (S : TauCeti.Semigroups.ContractionSemigroup C₀(E, ℝ)) (hS : IsFellerSemigroup S)
    (A : Submodule ℝ (C₀(E, ℝ) × C₀(E, ℝ)))
    (hA : A.topologicalClosure = S.toStronglyContinuousSemigroup.generator.graph)
    (rate : E → ℝ) (hrate : Measurable rate) (hrate_nonneg : ∀ x, 0 ≤ rate x)
    (hrate_bounded : ∃ C, ∀ x, rate x ≤ C) (μ : Kernel E E) [IsMarkovKernel μ] :
    WellPosed {p | ∃ q ∈ A, p = (⇑q.1, fun x => q.2 x + jumpGenerator rate μ q.1 x)} := by
  sorry

end Layer4

/-! ## Layer 7: Lévy-type operators -/

section Layer7

variable {d : ℕ}

local notation "ℝᵈ" => EuclideanSpace ℝ (Fin d)

/-- §7.1. The Lévy-type operator with diffusion matrix `a`, drift `b` and Lévy kernel `ν`, with
truncation `1_{|y| ≤ 1}`. -/
def levyTypeOperator (a : ℝᵈ → ℝᵈ →L[ℝ] ℝᵈ) (b : ℝᵈ → ℝᵈ) (ν : Kernel ℝᵈ ℝᵈ)
    (f : ℝᵈ → ℝ) (x : ℝᵈ) : ℝ :=
  (1 / 2 : ℝ) * (∑ i : Fin d, fderiv ℝ (fderiv ℝ f) x (a x (EuclideanSpace.single i 1))
      (EuclideanSpace.single i 1)) +
    fderiv ℝ f x (b x) +
    ∫ y, (f (x + y) - f x - (if ‖y‖ ≤ 1 then fderiv ℝ f x y else 0)) ∂(ν x)

/-- §7.2, Courrège's theorem (Kolokoltsov, Theorem 3.6.7, p. 121): a linear operator on
`C_c²(ℝ^d)` with Borel images and the positive maximum principle is a Lévy-type operator with a
killing term. Without `hBorel` the conclusion fails: `1_V(x) (f(x + z) − f(x))` with `V` not Borel
and `z ≠ 0` satisfies the positive maximum principle. -/
theorem courrege (L : (ℝᵈ → ℝ) →ₗ[ℝ] (ℝᵈ → ℝ))
    (hBorel : ∀ f : ℝᵈ → ℝ, ContDiff ℝ 2 f → HasCompactSupport f → Measurable (L f))
    (hL : ∀ f : ℝᵈ → ℝ, ContDiff ℝ 2 f → HasCompactSupport f → ∀ x₀,
      0 ≤ f x₀ → (∀ x, f x ≤ f x₀) → L f x₀ ≤ 0) :
    ∃ (a : ℝᵈ → ℝᵈ →L[ℝ] ℝᵈ) (b : ℝᵈ → ℝᵈ) (c : ℝᵈ → ℝ) (ν : Kernel ℝᵈ ℝᵈ),
      Measurable a ∧ Measurable b ∧ Measurable c ∧
      (∀ x, (a x).IsPositive) ∧ (∀ x, c x ≤ 0) ∧ (∀ x, ν x {0} = 0) ∧
      (∀ x, ∫⁻ y, ENNReal.ofReal (min 1 (‖y‖ ^ 2)) ∂(ν x) < ∞) ∧
      ∀ f : ℝᵈ → ℝ, ContDiff ℝ 2 f → HasCompactSupport f →
        ∀ x, L f x = levyTypeOperator a b ν f x + c x * f x := by
  sorry

end Layer7

/-! ## Layer 11: piecewise-deterministic Markov processes -/

/-- §11.1, in the case of one component `E = ℝ^d` and no active boundary (`t* ≡ ∞`, Davis,
(24.9)): a globally Lipschitz vector field, a bounded measurable jump rate and a jump kernel. -/
structure PDMPData (d : ℕ) where
  /-- The vector field. -/
  field : EuclideanSpace ℝ (Fin d) → EuclideanSpace ℝ (Fin d)
  lipschitz : ∃ K, LipschitzWith K field
  /-- The jump rate. -/
  rate : EuclideanSpace ℝ (Fin d) → ℝ
  rate_nonneg : ∀ x, 0 ≤ rate x
  rate_bounded : ∃ C, ∀ x, rate x ≤ C
  measurable_rate : Measurable rate
  /-- The jump kernel. -/
  jump : Kernel (EuclideanSpace ℝ (Fin d)) (EuclideanSpace ℝ (Fin d))
  isMarkov_jump : IsMarkovKernel jump
  /-- Where the rate vanishes the kernel is not used. -/
  no_self_jump : ∀ x, rate x ≠ 0 → jump x {x} = 0

section Layer11

variable {d : ℕ}

local notation "ℝᵈ" => EuclideanSpace ℝ (Fin d)

/-- §11.5 (Davis, (26.15)): the extended generator `𝔛f + λ ∫ (f(y) − f(x)) Q(dy; x)` on
differentiable functions. -/
def PDMPData.generator (D : PDMPData d) (f : ℝᵈ → ℝ) : ℝᵈ → ℝ :=
  fun x => fderiv ℝ f x (D.field x) + jumpGenerator D.rate D.jump f x

/-- §§11.2, 11.7: the PDMP exists as a Markov family on `D([0,∞);ℝ^d)`, and its laws solve the
martingale problem for the extended generator on bounded `C¹` functions with bounded
derivative along the flow. -/
theorem PDMPData.exists_isMartingaleSolution (D : PDMPData d) :
    ∃ P : Kernel ℝᵈ (Cadlag ℝᵈ), IsMarkovFamily P ∧ ∀ x,
      IsMartingaleSolution
        {p | ∃ f : ℝᵈ → ℝ, ContDiff ℝ 1 f ∧ (∃ C, ∀ y, |f y| ≤ C) ∧
          (∃ C, ∀ y, |fderiv ℝ f y (D.field y)| ≤ C) ∧ p = (f, D.generator f)}
        (Measure.dirac x) (P x) := by
  sorry

end Layer11

/-! ## Layer 12: long-time behaviour -/

/-- §12.1, Harris's theorem (Hairer and Mattingly 2011): a drift `P V ≤ ρ V + C` with `ρ < 1` and a
minorization on `{V ≤ R}`, `R > 2 C / (1 - ρ)`, give exactly one invariant probability and geometric
convergence with the weight `1 + V`. The constants `c` and `r` depend only on `ρ`, `C`, `R`, `α`,
not on the space, the kernel, `V` or `ν`. -/
theorem existsUnique_invariant_of_drift_of_minorization (ρ C R α : ℝ≥0)
    (hρ : ρ < 1) (hR : 2 * C < (1 - ρ) * R) (hα : 0 < α) :
    ∃ c r : ℝ, 0 ≤ r ∧ r < 1 ∧
      ∀ {S : Type*} [MeasurableSpace S] (P : Kernel S S) [IsMarkovKernel P]
        (V : S → ℝ≥0) (_ : Measurable V)
        (_ : ∀ x, ∫⁻ y, (V y : ℝ≥0∞) ∂(P x) ≤ ρ * V x + C)
        (ν : Measure S) [IsProbabilityMeasure ν]
        (_ : ∀ x, V x ≤ R → (α : ℝ≥0∞) • ν ≤ P x),
        ∃ π : Measure S, IsProbabilityMeasure π ∧ Kernel.Invariant P π ∧
          ∫⁻ y, (V y : ℝ≥0∞) ∂π < ∞ ∧
          (∀ π' : Measure S, IsProbabilityMeasure π' → Kernel.Invariant P π' → π' = π) ∧
          ∀ (n : ℕ) (x : S) (f : S → ℝ), Measurable f → (∀ y, |f y| ≤ 1 + V y) →
            |∫ y, f y ∂((P ^ n) x) - ∫ y, f y ∂π| ≤ c * r ^ n * (1 + V x) := by
  sorry

end TauCetiRoadmap.MarkovProcesses
