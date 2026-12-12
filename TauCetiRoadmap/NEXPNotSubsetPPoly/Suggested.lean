import Mathlib

/-!
# NEXP is not contained in P/poly: target signatures

The roadmap is `README.md`. These declarations prototype the circuit and class interfaces and
state the main separation target. The final theorem is open.
-/

namespace TauCetiRoadmap.NEXPNotSubsetPPoly

/-! These interfaces follow `SatisfiabilityComplexity` 4.1–4.3. Roadmap modules cannot be
imported; the corresponding declarations are copied verbatim so these target signatures elaborate.
-/

/-- Polynomial-time computability on Boolean strings. -/
def IsPolyTime (f : List Bool → List Bool) : Prop :=
  Nonempty (Turing.TM2ComputableInPolyTime (id : List Bool → List Bool) id f)

/-- A self-delimiting encoding of a Boolean string. -/
def delim (s : List Bool) : List Bool := s.flatMap (fun b ↦ [true, b]) ++ [false]

/-- Pair two Boolean strings. -/
def pair (x w : List Bool) : List Bool := delim x ++ w

/-- A language is in P when some polynomial-time function decides it. -/
def InP (L : Language Bool) : Prop :=
  ∃ f, IsPolyTime f ∧ ∀ x, x ∈ L ↔ f x = [true]

/-- A circuit wire is an input, an earlier gate output, or a Boolean constant. -/
inductive Wire (n : ℕ) where
  | input : Fin n → Wire n
  | gate : ℕ → Wire n
  | const : Bool → Wire n

/-- A Boolean gate with two input wires. -/
structure Gate (n : ℕ) where
  left : Wire n
  right : Wire n
  op : Bool → Bool → Bool

/-- Evaluate a wire against an input and the previously computed gate values. -/
def Wire.eval {n : ℕ} (x : Fin n → Bool) (values : List Bool) : Wire n → Bool
  | .input i => x i
  | .gate i => values.getD i false
  | .const b => b

/-- Evaluate a gate. -/
def Gate.eval {n : ℕ} (g : Gate n) (x : Fin n → Bool) (values : List Bool) : Bool :=
  g.op (g.left.eval x values) (g.right.eval x values)

/-- A finite ordered list of gates and a designated output wire. -/
structure Circuit (n : ℕ) where
  gates : List (Gate n)
  output : Wire n

/-- A gate only reads input wires and outputs of earlier gates. -/
def Gate.availableBefore {n : ℕ} (g : Gate n) (i : ℕ) : Prop :=
  (match g.left with | .gate j => j < i | .input _ | .const _ => True) ∧
    (match g.right with | .gate j => j < i | .input _ | .const _ => True)

/-- A circuit is well-formed if its gates refer only backward and its output exists. -/
def Circuit.WellFormed {n : ℕ} (c : Circuit n) : Prop :=
  (∀ i g, c.gates[i]? = some g → Gate.availableBefore g i) ∧
    (match c.output with | .gate i => i < c.gates.length | .input _ | .const _ => True)

/-- Evaluate all gates in order. -/
def evalGates {n : ℕ} (x : Fin n → Bool) (gates : List (Gate n)) : List Bool :=
  gates.foldl (fun values g => values ++ [g.eval x values]) []

/-- Evaluate a circuit on one input. -/
def Circuit.eval {n : ℕ} (c : Circuit n) (x : Fin n → Bool) : Bool :=
  c.output.eval x (evalGates x c.gates)

/-- The number of gates in a circuit. -/
def Circuit.size {n : ℕ} (c : Circuit n) : ℕ := c.gates.length

/-- A circuit decides a language on strings of length `n`. -/
def Circuit.Decides {n : ℕ} (c : Circuit n) (L : Language Bool) : Prop :=
  ∀ x, c.eval x = true ↔ List.ofFn x ∈ L

/-- One polynomial bounds a circuit family deciding every input length. -/
def PPoly (L : Language Bool) : Prop :=
  ∃ p : Polynomial ℕ, ∀ n, ∃ c : Circuit n,
    c.WellFormed ∧ c.size ≤ p.eval n ∧ c.Decides L

/-- The verifier presentation of nondeterministic exponential time. -/
def InNEXP (L : Language Bool) : Prop :=
  ∃ R : Language Bool, InP R ∧ ∃ p : Polynomial ℕ, ∀ x,
    x ∈ L ↔ ∃ w : List Bool,
      w.length ≤ 2 ^ (p.eval x.length) ∧ pair x w ∈ R

/-- Main open target: some NEXP language is not in P/poly. -/
theorem nexp_not_subset_ppoly :
    ∃ L : Language Bool, InNEXP L ∧ ¬ PPoly L := by
  sorry

end TauCetiRoadmap.NEXPNotSubsetPPoly
