import Mathlib

/-!
# Boolean circuits, P/poly, and exponential-time witnesses: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file prototypes the finite
Boolean circuit model and its basic targets. The README is definitive; the NEXP easy-witness
statement is stated there with the exact verifier convention and literature locator.
-/

namespace TauCetiRoadmap.NEXPAndPPoly

/-! ## Existing complexity declarations copied so the targets elaborate -/

/-- SatisfiabilityComplexity 4.1, copied verbatim: a Boolean-string function computed in
polynomial time on Mathlib's stack machines. -/
def IsPolyTime (f : List Bool → List Bool) : Prop :=
  Nonempty (Turing.TM2ComputableInPolyTime (id : List Bool → List Bool) id f)

/-- SatisfiabilityComplexity 4.2, copied verbatim: a self-delimiting bit string. -/
def delim (s : List Bool) : List Bool := s.flatMap (fun b ↦ [true, b]) ++ [false]

/-- SatisfiabilityComplexity 4.2, copied verbatim: the pairing of two bit strings. -/
def pair (x w : List Bool) : List Bool := delim x ++ w

/-- SatisfiabilityComplexity 4.3, copied verbatim: polynomial-time decidable languages. -/
def InP (L : Language Bool) : Prop :=
  ∃ f, IsPolyTime f ∧ ∀ x, x ∈ L ↔ f x = [true]

/-- A circuit wire is an input, a gate output by its earlier list index, or a Boolean constant. -/
inductive Wire (n : ℕ) where
  | input : Fin n → Wire n
  | gate : ℕ → Wire n
  | const : Bool → Wire n

/-- A gate applies a Boolean function of two wires. Unary gates are obtained by ignoring one
argument, and constants are also available as wires. -/
structure Gate (n : ℕ) where
  left : Wire n
  right : Wire n
  op : Bool → Bool → Bool

/-- A finite ordered list of gates and a designated output wire. -/
structure Circuit (n : ℕ) where
  gates : List (Gate n)
  output : Wire n

/-- A wire's Boolean value in a previously computed gate environment. -/
def Wire.eval {n : ℕ} (x : Fin n → Bool) (values : List Bool) : Wire n → Bool
  | .input i => x i
  | .gate i => values.getD i false
  | .const b => b

/-- Evaluate one gate using the values of input wires and its earlier gate wires. -/
def Gate.eval {n : ℕ} (g : Gate n) (x : Fin n → Bool) (values : List Bool) : Bool :=
  g.op (g.left.eval x values) (g.right.eval x values)

/-- Evaluate a list of gates from left to right, appending each new output. -/
def evalGates {n : ℕ} (x : Fin n → Bool) (gates : List (Gate n)) : List Bool :=
  gates.foldl (fun values g => values ++ [g.eval x values]) []

/-- The gate wires in position `i` must refer only to inputs or outputs before `i`. -/
def Gate.availableBefore {n : ℕ} (g : Gate n) (i : ℕ) : Prop :=
  (match g.left with | .gate j => j < i | .input _ | .const _ => True) ∧
    (match g.right with | .gate j => j < i | .input _ | .const _ => True)

/-- A circuit is well-formed when its gates refer only backward and its output exists. -/
def Circuit.WellFormed {n : ℕ} (c : Circuit n) : Prop :=
  (∀ i g, c.gates[i]? = some g → g.availableBefore i) ∧
    (match c.output with
    | .gate i => i < c.gates.length
    | .input _ | .const _ => True)

/-- The value of a circuit on an input vector. Well-formedness ensures every gate lookup exists;
the default in `Wire.eval` makes this definition total on malformed circuits as well. -/
def Circuit.eval {n : ℕ} (c : Circuit n) (x : Fin n → Bool) : Bool :=
  c.output.eval x (evalGates x c.gates)

/-- Size counts gates and does not charge input or constant wires. -/
def Circuit.size {n : ℕ} (c : Circuit n) : ℕ := c.gates.length

/-- A circuit computes a Boolean function when its output agrees on every input. -/
def Circuit.Computes {n : ℕ} (c : Circuit n) (f : (Fin n → Bool) → Bool) : Prop :=
  ∀ x, c.eval x = f x

/-- A circuit decides the length-`n` slice of a language. -/
def Circuit.Decides {n : ℕ} (c : Circuit n) (L : Language Bool) : Prop :=
  ∀ x, c.eval x = true ↔ List.ofFn x ∈ L

/-- P/poly: one polynomial bounds a choice of circuits for every input length. -/
def PPoly (L : Language Bool) : Prop :=
  ∃ p : Polynomial ℕ, ∀ n, ∃ c : Circuit n,
    c.WellFormed ∧ c.size ≤ p.eval n ∧ c.Decides L

/-- NEXP in the standard polynomial-time verifier presentation with exponentially long
certificates. -/
def InNEXP (L : Language Bool) : Prop :=
  ∃ R : Language Bool, InP R ∧ ∃ p : Polynomial ℕ, ∀ x,
    x ∈ L ↔ ∃ w : List Bool, w.length ≤ 2 ^ (p.eval x.length) ∧ pair x w ∈ R

/-- Every Boolean function on a fixed finite input length has a finite circuit. -/
theorem exists_circuit (n : ℕ) (f : (Fin n → Bool) → Bool) :
    ∃ c : Circuit n, c.WellFormed ∧ c.Computes f := by
  sorry

/-- Every polynomial-time language has polynomial-size circuit families. -/
theorem inP_le_ppoly {L : Language Bool} (hL : InP L) : PPoly L := by
  sorry

/-- P/poly is closed under complement. -/
theorem ppoly_complement {L : Language Bool} (hL : PPoly L) : PPoly Lᶜ := by
  sorry

end TauCetiRoadmap.NEXPAndPPoly
