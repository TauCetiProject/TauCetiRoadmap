module

public import Mathlib
public import TauCeti.Combinatorics.ElectricalNetwork.Infinite.Current
public import TauCeti.Combinatorics.ElectricalNetwork.Flow

/-!
# Free and wired currents on infinite networks

**This file is not the roadmap.** The README is the definitive specification.
Statements with `sorry` are proposed targets. The two terminal currents are
gradients of Riesz representatives, normalized at the sink.
-/

public section

open MeasureTheory Filter TauCeti
open scoped ENNReal Topology
namespace TauCetiRoadmap.InfiniteNetworksAndDirichletFunctions

noncomputable section

/-- §1.1. Boundary condition on a finite approximation or at infinity. -/
inductive Boundary where
  | free | wired

variable {V : Type*} (N : ElectricalNetwork V)

/-- §1.1. The energy inner product on finite-energy functions modulo constants. -/
def energyPair (f g : V → ℝ) : ℝ :=
  ((N.potentialEnergy (f + g)).toReal - (N.potentialEnergy (f - g)).toReal) / 4

/-- §1.1. The free test space and the closure in energy modulo constants. -/
def testSpace (b : Boundary) (f : V → ℝ) : Prop :=
  N.potentialEnergy f < ⊤ ∧ (b = .wired → ∀ ε : ℝ, 0 < ε →
    ∃ g : V → ℝ, (Function.support g).Finite ∧ N.potentialEnergy (f - g) < ENNReal.ofReal ε)

/-- §1.2. Harmonic Dirichlet functions, using the locally finite Laplacian. -/
def harmonicD (f : V → ℝ) : Prop :=
  N.potentialEnergy f < ⊤ ∧ ∀ x : V, ∑' y : V, N.cond x y * (f x - f y) = 0

/-- §1.2. Closure of finite support in the full Dirichlet norm based at o. -/
def vanishesAtInfinity (o : V) (f : V → ℝ) : Prop :=
  N.potentialEnergy f < ⊤ ∧ ∀ ε : ℝ, 0 < ε → ∃ g : V → ℝ, (Function.support g).Finite ∧
    N.potentialEnergy (f - g) + ENNReal.ofReal ((f o - g o)^2) < ENNReal.ofReal ε

/-- §2.1. Normalized Riesz representative of a difference of evaluations. -/
def represents (b : Boundary) (a z : V) (u : V → ℝ) : Prop :=
  u z = 0 ∧ testSpace N b u ∧ ∀ f : V → ℝ, testSpace N b f → energyPair N u f = f a - f z

open Classical in
/-- §2.1. Totalize outside the existence theorem's hypotheses. -/
def voltage (b : Boundary) (a z : V) : V → ℝ :=
  if h : ∃ u, represents N b a z u then h.choose else 0

/-- §2.1. Two-terminal transfer current, with a positive sign at the source. -/
def current (b : Boundary) (a z x y : V) : ℝ :=
  N.cond x y * (voltage N b a z x - voltage N b a z y)

/-- §2.1. Resistance between two vertices, including identical terminals. -/
def resistance (b : Boundary) (a z : V) : ℝ := voltage N b a z a

/-- §3.1. Exhaustion by finite connected induced networks. -/
def exhausts (S : ℕ → Finset V) : Prop :=
  Monotone S ∧ (∀ x : V, ∃ n : ℕ, x ∈ S n) ∧
    ∀ n : ℕ, (N.induce (↑(S n) : Set V)).graph.Connected

open Classical in
/-- §3.1. The free current is zero off the interior. The wired voltage is constant
outside, so taking its gradient splits merged edges in proportion to conductance. -/
def approximant (b : Boundary) (S : Finset V) (a z x y : V) : ℝ :=
  if h : a ∈ S ∧ z ∈ S then
    match b with
    | .free =>
      if k : x ∈ S ∧ y ∈ S then
        (N.induce (↑S : Set V)).current ⟨a, h.1⟩ ⟨z, h.2⟩ ⟨x, k.1⟩ ⟨y, k.2⟩
      else 0
    | .wired =>
      let π : V → Option S := fun v => if h : v ∈ S then some ⟨v,h⟩ else none
      let u := (N.wired S).voltage (π a) (π z)
      N.cond x y * (u (π x) - u (π y))
  else 0

open Classical in
/-- §3.1. Finite two-terminal resistance, zero until both terminals enter. -/
def finiteResistance (b : Boundary) (S : Finset V) (a z : V) : ℝ :=
  if h : a ∈ S ∧ z ∈ S then
    match b with
    | .free => (N.induce (↑S : Set V)).effResistance ⟨a,h.1⟩ ⟨z,h.2⟩
    | .wired => (N.wired S).effResistance (some ⟨a,h.1⟩) (some ⟨z,h.2⟩)
  else 0

/-- §1.1. Symmetry of the polarized energy. -/
theorem energyPair_comm (f g : V → ℝ) : energyPair N f g = energyPair N g f := by
  have hn : N.potentialEnergy (f - g) = N.potentialEnergy (g - f) := by
    simpa using N.potentialEnergy_smul (-1) (g - f)
  unfold energyPair
  rw [add_comm f g, hn]

variable [Countable V] [Infinite V] (hl : N.IsLocallyFiniteNetwork) (hc : N.graph.Connected)
include hl hc

/-- §1.1. Completeness in energy after fixing one value. -/
theorem complete (b : Boundary) (o : V) (f : ℕ → V → ℝ)
    (hf : ∀ n, testSpace N b (f n) ∧ f n o = 0)
    (h : ∀ ε : ℝ, 0 < ε → ∃ k : ℕ, ∀ n m : ℕ, k ≤ n → k ≤ m →
      N.potentialEnergy (f n - f m) < ENNReal.ofReal ε) :
    ∃ g, testSpace N b g ∧ g o = 0 ∧
      Tendsto (fun n => N.potentialEnergy (f n - g)) atTop (𝓝 0) := by
  sorry

/-- §1.2. Orthogonal splitting modulo constants with a fixed additive convention. -/
theorem split_energy (o : V) (f : V → ℝ) (hf : N.potentialEnergy f < ⊤) :
    ∃! g, testSpace N .wired g ∧ g o = 0 ∧ harmonicD N (f - g) ∧
      energyPair N g (f - g) = 0 := by
  sorry

/-- §1.2. Royden decomposition on a transient network. -/
theorem royden (o : V) (ht : N.resistanceToInfty o < ⊤) (f : V → ℝ)
    (hf : N.potentialEnergy f < ⊤) :
    ∃! g, vanishesAtInfinity N o g ∧ harmonicD N (f - g) := by
  sorry

/-- §2.1. Both choices give genuine representatives and are unique. -/
theorem voltage_spec (b : Boundary) (a z : V) :
    represents N b a z (voltage N b a z) ∧
    ∀ u, represents N b a z u → u = voltage N b a z := by
  sorry

/-- §2.1. Kirchhoff's law and the two-terminal energy identity. -/
theorem current_spec [DecidableEq V] (b : Boundary) (a z : V) :
    (∀ x, ∑' y, current N b a z x y =
      (if x = a then (1 : ℝ) else 0) - (if x = z then 1 else 0)) ∧
    N.flowEnergyToInfty (current N b a z) = ENNReal.ofReal (resistance N b a z) := by
  classical
  sorry

/-- §2.1. Symmetry, normalization and positivity of the resistance. -/
theorem resistance_spec (b : Boundary) (a z : V) :
    resistance N b a z = resistance N b z a ∧ resistance N b a a = 0 ∧
    (a ≠ z → 0 < resistance N b a z) := by
  sorry

/-- §2.1. Reversing either pair reverses the sign. Successive injections add. -/
theorem current_algebra (b : Boundary) (a z t x y : V) :
    current N b z a = -current N b a z ∧
    current N b a z y x = -current N b a z x y ∧
    current N b a z + current N b z t = current N b a t := by
  sorry

/-- §2.1. Reciprocity and diagonal check, using the proposed voltage representation. -/
theorem transfer_identities (b : Boundary) (a z x y : V) :
    current N b a z x y =
      N.cond x y * energyPair N (voltage N b a z) (voltage N b x y) ∧
    N.cond a z * current N b a z x y = N.cond x y * current N b x y a z ∧
    current N b a z a z = N.cond a z * resistance N b a z := by
  have hu := (voltage_spec N hl hc b a z).1
  have hv := (voltage_spec N hl hc b x y).1
  have he := hu.2.2 _ hv.2.1
  have he' := hv.2.2 _ hu.2.1
  rw [energyPair_comm] at he'
  unfold current resistance
  rw [← he', ← he, hu.1, sub_zero, mul_left_comm (N.cond a z)]
  exact ⟨rfl, rfl, rfl⟩

/-- §2.2. The resistance difference is precisely the squared energy norm of the defect. -/
theorem defect (a z : V) :
    resistance N .free a z = resistance N .wired a z +
      (N.flowEnergyToInfty (current N .free a z - current N .wired a z)).toReal ∧
    (resistance N .free a z = resistance N .wired a z ↔
      current N .free a z = current N .wired a z) := by
  sorry

/-- §2.2. Doyle's criterion, testing only adjacent terminals. -/
theorem doyle :
    (∀ a z : V, N.graph.Adj a z → current N .free a z = current N .wired a z) ↔
    ∀ f, harmonicD N f → ∀ x y, f x = f y := by
  sorry

/-- §3.1. Every network admits a connected exhaustion. -/
theorem exists_exhaustion : ∃ S, exhausts N S := by
  sorry

/-- §3.2. Strong convergence and convergence of every transfer entry. -/
theorem current_limit (b : Boundary) (a z : V) (S : ℕ → Finset V) (hS : exhausts N S) :
    Tendsto (fun n => N.flowEnergyToInfty (approximant N b (S n) a z - current N b a z))
      atTop (𝓝 0) ∧
    Tendsto (fun n => finiteResistance N b (S n) a z) atTop (𝓝 (resistance N b a z)) ∧
    ∀ x y, Tendsto (fun n => approximant N b (S n) a z x y) atTop (𝓝 (current N b a z x y)) := by
  sorry

end

end TauCetiRoadmap.InfiniteNetworksAndDirichletFunctions
