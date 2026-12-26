module

public import Mathlib
public import TauCeti.Topology.Algebra.Group.Profinite.ProP.Basic

/-!
# Decorated Rado graphs and two-step nilpotent pro-`ℓ` groups: suggested signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification.

The file pins the carriers of Layers 1–3 and 5: the logarithm normalization `LogNormalization`,
decorated graphs `DecoratedGraph` on a type `V` of finite vertices with the two infinite vertices
`v_ℓ(1)`, `v_ℓ(2)` built in (their labels are the fields `labelOne`, `labelTwo`), isomorphisms,
scaling, extension requests and the predicates `IsRado`, `IsWeaklyRado`, `IsRadoUpToScaling`
(one definition for every prime `ℓ`; the conditions special to `ℓ = 2` are guarded by `ℓ = 2`),
the relational encoding of Layer 2 and its bridge to Mathlib's `IsExtensionPair`, the product law
of random decorated graphs for odd `ℓ`, and two-step nilpotent pro-`ℓ` groups on `(V, f, g)` with
the order-free labels of 5.3. Conditions (C3) and (C4) are stated on explicit cochains through
`IsContCoboundary`, with the normalized carry cocycle `theta` for the extension class `θ_v`.

The model group `Gr(Φ, ≤)` of 5.5, the profinite exterior square as a limit, the universal
coefficient sequence and the law of random reciprocity graphs (3.1 for `ℓ = 2`) are specified in
`README.md` only; Layer 4 is represented by its universal property, the predicate
`IsFreeOnAbelianization` and Proposition 4.5.

Suggested homes: `TauCeti/Combinatorics/DecoratedGraph/` for Layers 1–3 and
`TauCeti/Topology/Algebra/Group/Profinite/ClassTwo/` for Layers 4 and 5.
-/

@[expose] public section

open MeasureTheory

namespace TauCetiRoadmap.DecoratedRadoGroups

variable {ℓ : ℕ} [hℓ : Fact ℓ.Prime]

instance instNeZeroPow (n : ℕ) : NeZero (ℓ ^ n) := ⟨pow_ne_zero n hℓ.out.ne_zero⟩

/-! ## Conventions: the logarithm normalization -/

section Conventions

variable (ℓ) in
/-- The modulus of the principal units: `ℓ` for odd `ℓ` and `4` for `ℓ = 2`. -/
def principalModulus : ℕ := if ℓ = 2 then 4 else ℓ

variable (ℓ) in
/-- A **logarithm normalization**: an isomorphism `log_ℓ` from the multiplicative group of
principal units `1 + qℤ_ℓ` (`q = principalModulus ℓ`) onto `ℤ_ℓ`, fixed once and for all. Every
such isomorphism is `ℤ_ℓ`-linear and continuous, and maps `1 + q ℓ^n ℤ_ℓ` onto `ℓ^n ℤ_ℓ`. -/
structure LogNormalization where
  /-- The logarithm, read on principal units; its values elsewhere are irrelevant. -/
  log : ℤ_[ℓ] → ℤ_[ℓ]
  log_mul : ∀ x y : ℤ_[ℓ], (principalModulus ℓ : ℤ_[ℓ]) ∣ x - 1 →
    (principalModulus ℓ : ℤ_[ℓ]) ∣ y - 1 → log (x * y) = log x + log y
  bijOn : Set.BijOn log {x | (principalModulus ℓ : ℤ_[ℓ]) ∣ x - 1} Set.univ

/-- Logarithm normalizations exist: `x ↦ log(x) / q`, with the `ℓ`-adic logarithm, is one
(README, Conventions, **Logarithm**). -/
theorem LogNormalization.nonempty : Nonempty (LogNormalization ℓ) :=
  sorry

/-- The label `log_ℓ(1 + α ℓ^n) mod ℓ^n` prescribed from `v_ℓ(1)` to a vertex with `f = n` and
`g = α`. It depends on `α` only modulo `ℓ` (modulo `4` when `ℓ = 2`), and is used only for `ℓ` odd
or `n ≥ 2`. -/
noncomputable def logLabel (L : LogNormalization ℓ) (n : ℕ) (α : (ZMod (ℓ ^ n))ˣ) :
    ZMod (ℓ ^ n) :=
  PadicInt.toZModPow n (L.log (1 + (((α : ZMod (ℓ ^ n)).val : ℕ) : ℤ_[ℓ]) * (ℓ : ℤ_[ℓ]) ^ n))

end Conventions

/-! ## Layer 1: decorated graphs -/

section Layer1

variable (ℓ) in
/-- A **decorated graph** at `ℓ` (KP Defs. 2.1, 3.1) on the finite vertices `V`, with
`f = level`. The two vertices `v_ℓ(1)`, `v_ℓ(2)` with `f = ∞` are not elements of `V`: the labels
out of them are `labelOne` and `labelTwo`, the labels into them are `0`, and the pair
`{v_ℓ(1), v_ℓ(2)}` carries no label. The diagonal `label v v` is normalized to `0`. -/
structure DecoratedGraph (L : LogNormalization ℓ) (V : Type*) (level : V → ℕ) where
  /-- `g(v)`, a unit of `ℤ/ℓ^{f(v)}`. -/
  gen : (v : V) → (ZMod (ℓ ^ level v))ˣ
  /-- The label `λ(v, w) ∈ ℤ/ℓ^{min(f(v), f(w))}` of an ordered pair of finite vertices. -/
  label : (v w : V) → ZMod (ℓ ^ min (level v) (level w))
  /-- The label `λ(v_ℓ(1), w)`. -/
  labelOne : (w : V) → ZMod (ℓ ^ level w)
  /-- The label `λ(v_ℓ(2), w)`. -/
  labelTwo : (w : V) → ZMod (ℓ ^ level w)
  level_pos : ∀ v, 1 ≤ level v
  label_self : ∀ v, label v v = 0
  labelOne_eq : ∀ w, (ℓ ≠ 2 ∨ 2 ≤ level w) → labelOne w = logLabel L (level w) (gen w)
  labelTwo_odd_iff : ℓ = 2 → ∀ w, ((labelTwo w).val % 2 = 1 ↔ level w = 1)

namespace DecoratedGraph

variable {L : LogNormalization ℓ} {V W : Type*} {level : V → ℕ} {level' : W → ℕ}

/-- The **reciprocity law** of KP Def. 3.2, read modulo `2`:
`λ(v, w) ≡ λ(w, v) + λ(v₂(2), v) λ(v₂(2), w)`. It is imposed only when `ℓ = 2`. -/
def IsReciprocity (Φ : DecoratedGraph ℓ L V level) : Prop :=
  ∀ v w, v ≠ w →
    ((Φ.label v w).val + (Φ.label w v).val + (Φ.labelTwo v).val * (Φ.labelTwo w).val) % 2 = 0

/-- An **isomorphism of decorated graphs**: a bijection of the finite vertices preserving `f`,
`g` and all labels. It fixes `v_ℓ(1)` and `v_ℓ(2)` by construction (2.4). -/
structure Iso (Φ : DecoratedGraph ℓ L V level) (Ψ : DecoratedGraph ℓ L W level') where
  toEquiv : V ≃ W
  level_apply : ∀ v, level' (toEquiv v) = level v
  gen_apply : ∀ v,
    (ZMod.cast ((Ψ.gen (toEquiv v) : ZMod (ℓ ^ level' (toEquiv v)))) : ZMod (ℓ ^ level v)) =
      Φ.gen v
  label_apply : ∀ v w,
    (ZMod.cast (Ψ.label (toEquiv v) (toEquiv w)) : ZMod (ℓ ^ min (level v) (level w))) =
      Φ.label v w
  labelOne_apply : ∀ v,
    (ZMod.cast (Ψ.labelOne (toEquiv v)) : ZMod (ℓ ^ level v)) = Φ.labelOne v
  labelTwo_apply : ∀ v,
    (ZMod.cast (Ψ.labelTwo (toEquiv v)) : ZMod (ℓ ^ level v)) = Φ.labelTwo v

/-- **Scaling** `γ_• · λ` (KP §2): the labels out of each finite vertex `v` are multiplied by
`γ_v`; the labels out of `v_ℓ(1)`, `v_ℓ(2)` are unchanged. -/
def scale (γ : (v : V) → (ZMod (ℓ ^ level v))ˣ) (Φ : DecoratedGraph ℓ L V level) :
    DecoratedGraph ℓ L V level where
  gen := Φ.gen
  label v w := ZMod.cast ((γ v : ZMod (ℓ ^ level v))) * Φ.label v w
  labelOne := Φ.labelOne
  labelTwo := Φ.labelTwo
  level_pos := Φ.level_pos
  label_self v := by simp [Φ.label_self]
  labelOne_eq := Φ.labelOne_eq
  labelTwo_odd_iff := Φ.labelTwo_odd_iff

/-- At `ℓ = 2`, scaling preserves the reciprocity law: units of `ℤ/2^m` are odd. The law is a
parity condition on representatives and is not preserved at odd `ℓ`. -/
theorem IsReciprocity.scale (h2 : ℓ = 2) {Φ : DecoratedGraph ℓ L V level} (hΦ : Φ.IsReciprocity)
    (γ : (v : V) → (ZMod (ℓ ^ level v))ˣ) : (Φ.scale γ).IsReciprocity :=
  sorry

/-- An **extension request** over a finite set `S` of finite vertices (the data of KP
Defs. 2.2, 3.3, with `S ∪ {v_ℓ(1), v_ℓ(2)}` in place of the paper's `S`): the decorations of a
new vertex `v` and its labels to and from `S` and from `v_ℓ(1)`, `v_ℓ(2)`, subject to the
conditions that make them decorations of a decorated (reciprocity) graph. The reciprocity
condition is read with `λ(v₂(2), v) = fromTwo`. -/
structure Request (Φ : DecoratedGraph ℓ L V level) (S : Finset V) where
  /-- `f(v)`. -/
  n : ℕ
  one_le : 1 ≤ n
  /-- `g(v)`. -/
  gen : (ZMod (ℓ ^ n))ˣ
  /-- `λ(v_ℓ(1), v)`. -/
  fromOne : ZMod (ℓ ^ n)
  /-- `λ(v_ℓ(2), v)`. -/
  fromTwo : ZMod (ℓ ^ n)
  /-- `λ(v, s)`. -/
  out : (s : S) → ZMod (ℓ ^ min n (level s))
  /-- `λ(s, v)`. -/
  inc : (s : S) → ZMod (ℓ ^ min (level s) n)
  fromOne_eq : (ℓ ≠ 2 ∨ 2 ≤ n) → fromOne = logLabel L n gen
  fromTwo_odd_iff : ℓ = 2 → (fromTwo.val % 2 = 1 ↔ n = 1)
  reciprocity : ℓ = 2 → ∀ s : S,
    ((out s).val + (inc s).val + (Φ.labelTwo s).val * fromTwo.val) % 2 = 0

/-- The vertex `v` realizes the request `r` after scaling its outgoing labels by `γ`. -/
def Request.IsRealizedBy {Φ : DecoratedGraph ℓ L V level} {S : Finset V} (r : Request Φ S)
    (v : V) (γ : (ZMod (ℓ ^ r.n))ˣ) : Prop :=
  v ∉ S ∧ level v = r.n ∧
    (ZMod.cast ((Φ.gen v : ZMod (ℓ ^ level v))) : ZMod (ℓ ^ r.n)) = r.gen ∧
    (ZMod.cast (Φ.labelOne v) : ZMod (ℓ ^ r.n)) = r.fromOne ∧
    (ZMod.cast (Φ.labelTwo v) : ZMod (ℓ ^ r.n)) = r.fromTwo ∧
    ∀ s : S,
      (ZMod.cast (Φ.label v s) : ZMod (ℓ ^ min r.n (level s))) =
          ZMod.cast ((γ : ZMod (ℓ ^ r.n))) * r.out s ∧
        (ZMod.cast (Φ.label s v) : ZMod (ℓ ^ min (level s) r.n)) = r.inc s

/-- **Rado** (KP Defs. 2.2, 3.3, the latter read as in 1.4): every request is realized exactly.
For `ℓ = 2` a Rado graph is a reciprocity graph. -/
def IsRado (Φ : DecoratedGraph ℓ L V level) : Prop :=
  (ℓ = 2 → Φ.IsReciprocity) ∧ ∀ (S : Finset V) (r : Request Φ S), ∃ v, r.IsRealizedBy v 1

/-- **Weakly Rado** (KP Defs. 2.4, 3.5): every request is realized up to a unit scaling the
outgoing labels of the new vertex; the incoming labels are prescribed exactly. -/
def IsWeaklyRado (Φ : DecoratedGraph ℓ L V level) : Prop :=
  (ℓ = 2 → Φ.IsReciprocity) ∧ ∀ (S : Finset V) (r : Request Φ S), ∃ v γ, r.IsRealizedBy v γ

/-- **Rado up to scaling** (KP Defs. 2.3, 3.4). -/
def IsRadoUpToScaling (Φ : DecoratedGraph ℓ L V level) : Prop :=
  ∃ γ : (v : V) → (ZMod (ℓ ^ level v))ˣ, (Φ.scale γ).IsRado

/-- **KP Props. 2.5 and 3.7**, with the incoming labels of Step 2 corrected (1.5). -/
theorem isRadoUpToScaling_iff_isWeaklyRado [Countable V] (Φ : DecoratedGraph ℓ L V level) :
    Φ.IsRadoUpToScaling ↔ Φ.IsWeaklyRado :=
  sorry

end DecoratedGraph

end Layer1

/-! ## Layer 2: back-and-forth -/

section Layer2

variable (ℓ) in
/-- The unary relation symbols of the decorated-graph language. -/
inductive UnarySymbol : Type
  /-- `f(v) = n`. -/
  | level (n : ℕ)
  /-- `f(v) = n` and `g(v) = a`. -/
  | gen (n : ℕ) (a : ZMod (ℓ ^ n))
  /-- `f(v) = n` and `λ(v_ℓ(1), v) = a`. -/
  | labelOne (n : ℕ) (a : ZMod (ℓ ^ n))
  /-- `f(v) = n` and `λ(v_ℓ(2), v) = a`. -/
  | labelTwo (n : ℕ) (a : ZMod (ℓ ^ n))

variable (ℓ) in
/-- The relation symbols of the decorated-graph language, by arity. -/
inductive Symbol : ℕ → Type
  | unary (s : UnarySymbol ℓ) : Symbol 1
  /-- `min(f(v), f(w)) = n` and `λ(v, w) = a`. -/
  | label (n : ℕ) (a : ZMod (ℓ ^ n)) : Symbol 2

variable (ℓ) in
/-- The **decorated-graph language**: countable and relational, with no constant symbols. -/
def language : FirstOrder.Language := ⟨fun _ => Empty, Symbol ℓ⟩

namespace DecoratedGraph

variable {L : LogNormalization ℓ} {V W : Type} {level : V → ℕ} {level' : W → ℕ}

/-- A decorated graph as a structure in `language ℓ` on its finite vertices. -/
@[instance_reducible]
def toStructure (Φ : DecoratedGraph ℓ L V level) : (language ℓ).Structure V where
  funMap := fun {_} f => Empty.elim f
  RelMap {n} r x := match n, r, x with
    | _, Symbol.unary (UnarySymbol.level m), x => level (x 0) = m
    | _, Symbol.unary (UnarySymbol.gen m a), x => level (x 0) = m ∧
        (ZMod.cast ((Φ.gen (x 0) : ZMod (ℓ ^ level (x 0)))) : ZMod (ℓ ^ m)) = a
    | _, Symbol.unary (UnarySymbol.labelOne m a), x => level (x 0) = m ∧
        (ZMod.cast (Φ.labelOne (x 0)) : ZMod (ℓ ^ m)) = a
    | _, Symbol.unary (UnarySymbol.labelTwo m a), x => level (x 0) = m ∧
        (ZMod.cast (Φ.labelTwo (x 0)) : ZMod (ℓ ^ m)) = a
    | _, Symbol.label m a, x => min (level (x 0)) (level (x 1)) = m ∧
        (ZMod.cast (Φ.label (x 0) (x 1)) : ZMod (ℓ ^ m)) = a

/-- Isomorphisms of decorated graphs are the equivalences of the encoded structures (2.1). -/
theorem nonempty_iso_iff (Φ : DecoratedGraph ℓ L V level) (Ψ : DecoratedGraph ℓ L W level') :
    Nonempty (Φ.Iso Ψ) ↔
      Nonempty (@FirstOrder.Language.Equiv (language ℓ) V W Φ.toStructure Ψ.toStructure) :=
  sorry

/-- **Rado as an extension pair** (2.2): `Φ` is Rado exactly when it is a reciprocity graph at
`ℓ = 2` and every finite decorated (reciprocity) graph extends into it. -/
theorem isRado_iff_isExtensionPair (Φ : DecoratedGraph ℓ L V level) :
    Φ.IsRado ↔ (ℓ = 2 → Φ.IsReciprocity) ∧
      ∀ (U : Type) [Finite U] (levelU : U → ℕ) (Ψ : DecoratedGraph ℓ L U levelU),
        (ℓ = 2 → Ψ.IsReciprocity) →
          @FirstOrder.Language.IsExtensionPair (language ℓ) U V Ψ.toStructure Φ.toStructure :=
  sorry

/-- A Rado graph is the target of an extension pair from every decorated (reciprocity) graph,
finite or not (2.2): a finitely generated partial equivalence has finite domain, and a new point
over it is a request over its finite image. -/
theorem isExtensionPair_of_isRado {U : Type} {levelU : U → ℕ} {Φ : DecoratedGraph ℓ L V level}
    (hΦ : Φ.IsRado) (Ψ : DecoratedGraph ℓ L U levelU) (hΨ : ℓ = 2 → Ψ.IsReciprocity) :
    @FirstOrder.Language.IsExtensionPair (language ℓ) U V Ψ.toStructure Φ.toStructure :=
  sorry

/-- **KP Thms. 2.6 and 3.8**: any two countable Rado graphs are isomorphic (2.3). -/
theorem nonempty_iso_of_isRado [Countable V] [Countable W] {Φ : DecoratedGraph ℓ L V level}
    {Ψ : DecoratedGraph ℓ L W level'} (hΦ : Φ.IsRado) (hΨ : Ψ.IsRado) : Nonempty (Φ.Iso Ψ) :=
  sorry

/-- **Homogeneity** (2.3): in a countable Rado graph every finite partial isomorphism extends to
an automorphism. -/
theorem exists_equiv_extending_of_isRado [Countable V] {Φ : DecoratedGraph ℓ L V level}
    (hΦ : Φ.IsRado)
    (g : @FirstOrder.Language.FGEquiv (language ℓ) V V Φ.toStructure Φ.toStructure) :
    ∃ e : @FirstOrder.Language.Equiv (language ℓ) V V Φ.toStructure Φ.toStructure,
      @LE.le _ (@FirstOrder.Language.PartialEquiv.instLE (language ℓ) V V Φ.toStructure
          Φ.toStructure) g.val
        (@FirstOrder.Language.Embedding.toPartialEquiv (language ℓ) V V Φ.toStructure
          Φ.toStructure (@FirstOrder.Language.Equiv.toEmbedding (language ℓ) V V Φ.toStructure
            Φ.toStructure e)) :=
  sorry

/-- **KP Rem. 2.7** (2.4): in a Rado graph the labels out of `v_ℓ(2)` differ from those out of
`v_ℓ(1)` at a vertex where the latter are forced by `f` and `g`, so no bijection exchanging the two
infinite vertices preserves the labels. -/
theorem exists_labelTwo_ne_labelOne {Φ : DecoratedGraph ℓ L V level} (hΦ : Φ.IsRado) :
    ∃ w, (ℓ ≠ 2 ∨ 2 ≤ level w) ∧ Φ.labelTwo w ≠ Φ.labelOne w :=
  sorry

/-- In a Rado graph every fibre of `f` is infinite (2.4). -/
theorem infinite_setOf_level_eq {Φ : DecoratedGraph ℓ L V level} (hΦ : Φ.IsRado) (n : ℕ)
    (hn : 1 ≤ n) : {v | level v = n}.Infinite :=
  sorry

end DecoratedGraph

end Layer2

/-! ## Layer 3: random decorated graphs, `ℓ` odd -/

section Layer3

variable {L : LogNormalization ℓ} {V : Type*} (level : V → ℕ)

variable (V) in
/-- The coordinates of the free data of a decorated graph on `(V, f)` for odd `ℓ`. The diagonal
coordinates `label v v` are carried along for uniformity and ignored by `ofCoords`; they do not
affect the law of the graph. -/
inductive Coord : Type _
  | gen (v : V)
  | labelTwo (w : V)
  | label (v w : V)

variable (ℓ) in
/-- The finite discrete set in which a coordinate takes its values. -/
def CoordValue : Coord V → Type
  | .gen v => (ZMod (ℓ ^ level v))ˣ
  | .labelTwo w => ZMod (ℓ ^ level w)
  | .label v w => ZMod (ℓ ^ min (level v) (level w))

instance (i : Coord V) : MeasurableSpace (CoordValue ℓ level i) := ⊤

instance (i : Coord V) : TopologicalSpace (CoordValue ℓ level i) := ⊥

variable (ℓ) in
/-- The **law of a random decorated graph** on `(V, f)`: the product of the uniform measures on
the coordinates, which is the normalized Haar measure of the compact group of KP §2 (3.1). -/
noncomputable def decoratedGraphLaw : Measure ((i : Coord V) → CoordValue ℓ level i) :=
  Measure.infinitePi fun _ => ProbabilityTheory.uniformOn Set.univ

open Classical in
/-- The decorated graph with the given free data; the labels out of `v_ℓ(1)` are `logLabel`. -/
noncomputable def ofCoords (hodd : ℓ ≠ 2) (hlevel : ∀ v, 1 ≤ level v)
    (x : (i : Coord V) → CoordValue ℓ level i) : DecoratedGraph ℓ L V level where
  gen v := x (.gen v)
  label v w := if v = w then 0 else x (.label v w)
  labelOne w := logLabel L (level w) (x (.gen w))
  labelTwo w := x (.labelTwo w)
  level_pos := hlevel
  label_self v := by simp
  labelOne_eq _ _ := rfl
  labelTwo_odd_iff h := absurd h hodd

/-- **KP Thm. 2.8** (3.2): if every fibre of `f` is infinite, a random decorated graph is Rado
almost surely. -/
theorem ae_isRado [Countable V] (hodd : ℓ ≠ 2) (hlevel : ∀ v, 1 ≤ level v)
    (hfib : ∀ n, 1 ≤ n → {v | level v = n}.Infinite) :
    ∀ᵐ x ∂ decoratedGraphLaw ℓ level,
      (ofCoords (L := L) level hodd hlevel x).IsRado :=
  sorry

/-- The Rado labelings form a dense `G_δ` subset of the coordinate space (3.3). -/
theorem isGδ_dense_setOf_isRado [Countable V] (hodd : ℓ ≠ 2) (hlevel : ∀ v, 1 ≤ level v)
    (hfib : ∀ n, 1 ≤ n → {v | level v = n}.Infinite) :
    IsGδ {x | (ofCoords (L := L) level hodd hlevel x).IsRado} ∧
      Dense {x | (ofCoords (L := L) level hodd hlevel x).IsRado} :=
  sorry

end Layer3

/-! ## Layer 4: the profinite exterior square and groups free on their abelianization -/

section Layer4

universe u

/-- `b : A × A → W` is a **profinite exterior square** of the profinite abelian group `A`
(KP Prop. 4.3, 4.2): every continuous alternating map to a profinite abelian group factors
uniquely through `b` by a continuous homomorphism. Alternating maps are Mathlib's
`A [⋀^Fin 2]→L[ℤ] B`, biadditive, vanishing on the diagonal and continuous on `A × A`. -/
def IsProfiniteExteriorSquare (A W : Type u) [AddCommGroup A] [TopologicalSpace A]
    [AddCommGroup W] [TopologicalSpace W] (b : A [⋀^Fin 2]→L[ℤ] W) : Prop :=
  ∀ (B : Type u) [AddCommGroup B] [TopologicalSpace B] [IsTopologicalAddGroup B] [CompactSpace B]
    [TotallyDisconnectedSpace B] (c : A [⋀^Fin 2]→L[ℤ] B),
    ∃! φ : W →ₜ+ B, ∀ a a', φ (b ![a, a']) = c ![a, a']

/-- `∧²_prof A = lim_U ∧²(A/U)` with `a₁ ∧ a₂` is a profinite exterior square (4.2). -/
theorem exists_isProfiniteExteriorSquare (A : Type u) [AddCommGroup A] [TopologicalSpace A]
    [IsTopologicalAddGroup A] [CompactSpace A] [TotallyDisconnectedSpace A] :
    ∃ (W : Type u) (_ : AddCommGroup W) (_ : TopologicalSpace W) (_ : IsTopologicalAddGroup W)
      (_ : CompactSpace W) (_ : TotallyDisconnectedSpace W) (b : A [⋀^Fin 2]→L[ℤ] W),
      IsProfiniteExteriorSquare A W b :=
  sorry

/-- A profinite group is **free on its abelianization** (KP §4.1 before Prop. 4.5, 4.5) when
inflation `H²(G^ab, ℚ/ℤ) → H²(G, ℚ/ℤ)` vanishes: every locally constant `2`-cocycle of `G^ab` with
values in `ℚ/ℤ` (trivial action) becomes a coboundary of a locally constant cochain on `G`. -/
def IsFreeOnAbelianization (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] :
    Prop :=
  ∀ c : TopologicalAbelianization G → TopologicalAbelianization G → AddCircle (1 : ℚ),
    IsLocallyConstant (Function.uncurry c) →
    (∀ x y z, c x y + c (x * y) z = c x (y * z) + c y z) →
    ∃ φ : G → AddCircle (1 : ℚ), IsLocallyConstant φ ∧
      ∀ g h, c (QuotientGroup.mk g) (QuotientGroup.mk h) = φ g + φ h - φ (g * h)

/-- **KP Prop. 4.5** (4.5): a continuous homomorphism between profinite groups of class at most
`2`, both free on their abelianization, that induces an isomorphism on abelianizations is
bijective. -/
theorem bijective_of_isFreeOnAbelianization {G₁ G₂ : Type*} [Group G₁] [TopologicalSpace G₁]
    [IsTopologicalGroup G₁] [CompactSpace G₁] [TotallyDisconnectedSpace G₁] [Group G₂]
    [TopologicalSpace G₂] [IsTopologicalGroup G₂] [CompactSpace G₂] [TotallyDisconnectedSpace G₂]
    (h₁ : commutator G₁ ≤ Subgroup.center G₁) (h₂ : commutator G₂ ≤ Subgroup.center G₂)
    (hf₁ : IsFreeOnAbelianization G₁) (hf₂ : IsFreeOnAbelianization G₂) (φ : G₁ →ₜ* G₂)
    (hsurj : ∀ y, ∃ x, φ x * y⁻¹ ∈ (commutator G₂).topologicalClosure)
    (hinj : ∀ x, φ x ∈ (commutator G₂).topologicalClosure → x ∈ (commutator G₁).topologicalClosure) :
    Function.Bijective φ :=
  sorry

end Layer4

/-! ## Layer 5: two-step nilpotent pro-`ℓ` groups on `(Ω, f, g)` -/

section Layer5

/-- The value of a character in `Multiplicative`, read additively. -/
local notation "⟪" x "⟫" => Multiplicative.toAdd x

/-- The **carry cocycle** `θ_γ` on `ℤ/ℓ^n`, normalized as in 5.1: `γ⁻¹` times the carry of the
representatives in `[0, ℓ^n)`. It represents the class of
`0 → ℤ/ℓ^n → ℤ/ℓ^{2n} → ℤ/ℓ^n → 0` in which `ℓ^n γ` times a lift of `1` is `1`. -/
def theta {n : ℕ} (γ : (ZMod (ℓ ^ n))ˣ) (x y : ZMod (ℓ ^ n)) : ZMod (ℓ ^ n) :=
  ((γ⁻¹ : (ZMod (ℓ ^ n))ˣ) : ZMod (ℓ ^ n)) * if ℓ ^ n ≤ x.val + y.val then 1 else 0

/-- A function `G × G → M` is a **continuous coboundary** (trivial action): it is
`(g, h) ↦ φ g + φ h - φ (g h)` for a continuous `φ`, the convention of Mathlib's
`groupCohomology.d₁₂`. A `2`-cocycle is a continuous coboundary exactly when its class in
continuous `H²(G, M)` vanishes. -/
def IsContCoboundary {G M : Type*} [Group G] [TopologicalSpace G] [AddCommGroup M]
    [TopologicalSpace M] (c : G → G → M) : Prop :=
  ∃ φ : G → M, Continuous φ ∧ ∀ g h, c g h = φ g + φ h - φ (g * h)

variable (L : LogNormalization ℓ) {V : Type*} (level : V → ℕ)
  (gen : (v : V) → (ZMod (ℓ ^ level v))ˣ)

/-- The **two-step nilpotent pro-`ℓ` groups on `(Ω, f, g)`** (KP Defs. 4.1, 5.1): characters
`π_{v_ℓ(1)}, π_{v_ℓ(2)} : G → ℤ_ℓ` and `π_v : G → ℤ/ℓ^{f(v)}` with (C1)–(C4). (C3) is stated as
"`π_v ∪ π_w` lies in the span of `θ̃_v, θ̃_w`", equivalent to the printed form (README 5.2, via 4.1). -/
structure TwoNilpotentGroupOn (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    where
  /-- `π_{v_ℓ(1)}`. -/
  χOne : G →ₜ* Multiplicative ℤ_[ℓ]
  /-- `π_{v_ℓ(2)}`. -/
  χTwo : G →ₜ* Multiplicative ℤ_[ℓ]
  /-- `π_v` for a finite vertex `v`. -/
  χ : (v : V) → G →ₜ* Multiplicative (ZMod (ℓ ^ level v))
  /-- Finite levels are at least `1` (Conventions). -/
  level_pos : ∀ v, 1 ≤ level v
  /-- (C1) -/
  isProP : TauCeti.IsProP ℓ G
  /-- (C1) -/
  commutator_le_center : commutator G ≤ Subgroup.center G
  /-- (C2) -/
  surjective : Function.Surjective fun g => (χOne g, χTwo g, fun v => χ v g)
  /-- (C2) -/
  ker_eq : ∀ g, (χOne g = 1 ∧ χTwo g = 1 ∧ ∀ v, χ v g = 1) ↔
    g ∈ (commutator G).topologicalClosure
  /-- (C3) for `{v_ℓ(1), v_ℓ(2)}`, with profinite coefficients `ℤ_ℓ` (KP Rem. 4.2). -/
  cup_one_two : IsContCoboundary fun g h => ⟪χOne g⟫ * ⟪χTwo h⟫
  /-- (C3) for `{v_ℓ(1), w}`. -/
  cup_one : ∀ w, ∃ b : ZMod (ℓ ^ level w), IsContCoboundary fun g h =>
    PadicInt.toZModPow (level w) ⟪χOne g⟫ * ⟪χ w h⟫ + b * theta (gen w) ⟪χ w g⟫ ⟪χ w h⟫
  /-- (C3) for `{v_ℓ(2), w}`. -/
  cup_two : ∀ w, ∃ b : ZMod (ℓ ^ level w), IsContCoboundary fun g h =>
    PadicInt.toZModPow (level w) ⟪χTwo g⟫ * ⟪χ w h⟫ + b * theta (gen w) ⟪χ w g⟫ ⟪χ w h⟫
  /-- (C3) for two finite vertices. -/
  cup : ∀ v w, v ≠ w → ∃ a b : ZMod (ℓ ^ min (level v) (level w)), IsContCoboundary fun g h =>
    (ZMod.cast ⟪χ v g⟫ : ZMod (ℓ ^ min (level v) (level w))) * ZMod.cast ⟪χ w h⟫ +
      a * ZMod.cast (theta (gen v) ⟪χ v g⟫ ⟪χ v h⟫) + b * ZMod.cast (theta (gen w) ⟪χ w g⟫ ⟪χ w h⟫)
  /-- (C4), for every `v` when `ℓ` is odd and for `f(v) ≥ 2` when `ℓ = 2`. -/
  cup_one_eq : ∀ w, (ℓ ≠ 2 ∨ 2 ≤ level w) → IsContCoboundary fun g h =>
    PadicInt.toZModPow (level w) ⟪χOne g⟫ * ⟪χ w h⟫ +
      logLabel L (level w) (gen w) * theta (gen w) ⟪χ w g⟫ ⟪χ w h⟫
  /-- The second half of (C4) at `ℓ = 2` (KP Def. 5.1). -/
  cup_two_mod_two : ℓ = 2 → ∀ w,
    (IsContCoboundary fun g h =>
      (PadicInt.toZModPow 1 ⟪χTwo g⟫ : ZMod (ℓ ^ 1)) * ZMod.cast ⟪χ w h⟫) ↔ 2 ≤ level w

namespace TwoNilpotentGroupOn

variable {L level gen} {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- `Φ` is the **decorated graph of `S`** (KP Props. 4.7, 5.2, with the order-free labels of 5.3):
for distinct finite `x, y`, `π_x ∪ π_y + λ(x, y) θ̃_y - λ(y, x) θ̃_x = 0`, and
`π_{v_ℓ(i)} ∪ π_w + λ(v_ℓ(i), w) θ̃_w = 0`. -/
def IsGraph (S : TwoNilpotentGroupOn L level gen G) (Φ : DecoratedGraph ℓ L V level) : Prop :=
  Φ.gen = gen ∧
  (∀ x y, x ≠ y → IsContCoboundary fun g h =>
    (ZMod.cast ⟪S.χ x g⟫ : ZMod (ℓ ^ min (level x) (level y))) * ZMod.cast ⟪S.χ y h⟫ +
      Φ.label x y * ZMod.cast (theta (gen y) ⟪S.χ y g⟫ ⟪S.χ y h⟫) -
      ZMod.cast (Φ.label y x) * ZMod.cast (theta (gen x) ⟪S.χ x g⟫ ⟪S.χ x h⟫)) ∧
  (∀ w, IsContCoboundary fun g h =>
    PadicInt.toZModPow (level w) ⟪S.χOne g⟫ * ⟪S.χ w h⟫ +
      Φ.labelOne w * theta (gen w) ⟪S.χ w g⟫ ⟪S.χ w h⟫) ∧
  (∀ w, IsContCoboundary fun g h =>
    PadicInt.toZModPow (level w) ⟪S.χTwo g⟫ * ⟪S.χ w h⟫ +
      Φ.labelTwo w * theta (gen w) ⟪S.χ w g⟫ ⟪S.χ w h⟫)

/-- **KP Props. 4.7, 5.2**, order-free (5.3): `S` has exactly one decorated graph. -/
theorem existsUnique_isGraph [CompactSpace G] [TotallyDisconnectedSpace G]
    (S : TwoNilpotentGroupOn L level gen G) :
    ∃! Φ : DecoratedGraph ℓ L V level, S.IsGraph Φ :=
  sorry

/-- **KP Props. 4.8, 5.3** (5.4): `G` is free on its abelianization. -/
theorem isFreeOnAbelianization [CompactSpace G] [TotallyDisconnectedSpace G]
    (S : TwoNilpotentGroupOn L level gen G) : IsFreeOnAbelianization G :=
  sorry

/-- An **isomorphism** `(φ, γ)` of two-step nilpotent groups on `(Ω, f, g)` and `(Ω', f', g')`:
`γ` preserves `f` and `g` and fixes `v_ℓ(1)`, `v_ℓ(2)`, and `π_v = π'_{γ(v)} ∘ φ`. -/
structure Iso {V' : Type*} {level' : V' → ℕ} {gen' : (v : V') → (ZMod (ℓ ^ level' v))ˣ}
    {G' : Type*} [Group G'] [TopologicalSpace G'] [IsTopologicalGroup G']
    (S : TwoNilpotentGroupOn L level gen G) (S' : TwoNilpotentGroupOn L level' gen' G') where
  toContinuousMulEquiv : G ≃ₜ* G'
  toEquiv : V ≃ V'
  level_apply : ∀ v, level' (toEquiv v) = level v
  gen_apply : ∀ v,
    (ZMod.cast ((gen' (toEquiv v) : ZMod (ℓ ^ level' (toEquiv v)))) : ZMod (ℓ ^ level v)) = gen v
  χOne_apply : ∀ g, S'.χOne (toContinuousMulEquiv g) = S.χOne g
  χTwo_apply : ∀ g, S'.χTwo (toContinuousMulEquiv g) = S.χTwo g
  χ_apply : ∀ v g,
    (ZMod.cast ⟪S'.χ (toEquiv v) (toContinuousMulEquiv g)⟫ : ZMod (ℓ ^ level v)) = ⟪S.χ v g⟫

/-- **KP Thms. 4.10, 5.4 with Props. 4.11, 5.5** (5.7): the decorated graph determines the group.
Isomorphic graphs give isomorphic groups, through the models `Gr(Φ, ≤)` and the change of order
of 5.6. -/
theorem nonempty_iso_of_iso [CompactSpace G] [TotallyDisconnectedSpace G]
    {V' : Type*} {level' : V' → ℕ} {gen' : (v : V') → (ZMod (ℓ ^ level' v))ˣ}
    {G' : Type*} [Group G'] [TopologicalSpace G'] [IsTopologicalGroup G'] [CompactSpace G']
    [TotallyDisconnectedSpace G']
    {S : TwoNilpotentGroupOn L level gen G} {S' : TwoNilpotentGroupOn L level' gen' G'}
    {Φ : DecoratedGraph ℓ L V level} {Φ' : DecoratedGraph ℓ L V' level'}
    (hΦ : S.IsGraph Φ) (hΦ' : S'.IsGraph Φ') (e : Φ.Iso Φ') : Nonempty (S.Iso S') :=
  sorry

/-- **Scaling** (KP (4.4), 5.8): multiplying each `π_v` by `γ_v` gives a two-step nilpotent group
on the same `(Ω, f, g)` whose graph is the scaled graph. -/
theorem exists_scale [CompactSpace G] [TotallyDisconnectedSpace G]
    (S : TwoNilpotentGroupOn L level gen G)
    (γ : (v : V) → (ZMod (ℓ ^ level v))ˣ) :
    ∃ S' : TwoNilpotentGroupOn L level gen G, S'.χOne = S.χOne ∧ S'.χTwo = S.χTwo ∧
      (∀ v g, ⟪S'.χ v g⟫ = (γ v : ZMod (ℓ ^ level v)) * ⟪S.χ v g⟫) ∧
      ∀ Φ, S.IsGraph Φ → S'.IsGraph (Φ.scale γ) :=
  sorry

/-- `S` is **weakly Rado** (KP Defs. 4.12, 5.6, 5.7) when its graph is weakly Rado; for `ℓ = 2`
this includes the reciprocity law. -/
def IsWeaklyRado (S : TwoNilpotentGroupOn L level gen G) : Prop :=
  ∃ Φ : DecoratedGraph ℓ L V level, S.IsGraph Φ ∧ Φ.IsWeaklyRado

/-- **KP Thms. 4.13, 5.8** (5.9): two weakly Rado groups on countable `(Ω, f, g)` and
`(Ω', f', g')` are isomorphic as topological groups. -/
theorem nonempty_continuousMulEquiv [Countable V] [CompactSpace G] [TotallyDisconnectedSpace G]
    {V' : Type*} [Countable V'] {level' : V' → ℕ} {gen' : (v : V') → (ZMod (ℓ ^ level' v))ˣ}
    {G' : Type*} [Group G'] [TopologicalSpace G'] [IsTopologicalGroup G'] [CompactSpace G']
    [TotallyDisconnectedSpace G']
    {S : TwoNilpotentGroupOn L level gen G} {S' : TwoNilpotentGroupOn L level' gen' G'}
    (hS : S.IsWeaklyRado) (hS' : S'.IsWeaklyRado) : Nonempty (G ≃ₜ* G') :=
  sorry

/-- **KP Props. 4.14, 5.9** (5.10): the kernel of `π_{v_ℓ(1)}` is preserved by every
automorphism of the topological group `G`. -/
theorem map_ker_χOne [CompactSpace G] [TotallyDisconnectedSpace G]
    {S : TwoNilpotentGroupOn L level gen G} (hS : S.IsWeaklyRado) (α : G ≃ₜ* G) :
    (S.χOne.toMonoidHom.ker).map α.toMulEquiv.toMonoidHom = S.χOne.toMonoidHom.ker :=
  sorry

end TwoNilpotentGroupOn

end Layer5

end TauCetiRoadmap.DecoratedRadoGroups
