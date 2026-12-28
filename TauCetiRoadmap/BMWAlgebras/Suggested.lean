import Mathlib
import TauCeti.Algebra.BrauerAlgebra.Basic
import TauCeti.Algebra.Cellular.Basic
import TauCeti.Algebra.TypeAHeckeAlgebra.Finite
import TauCeti.Combinatorics.Enumerative.Partition.Dominance

/-!
# Birman–Murakami–Wenzl algebras: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, each with `sorry`, the
roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti and that
the pins do not prove. The carriers defined here have real bodies: the generic ring `Λ` of
Morton–Wassermann as a quotient of a polynomial ring over `LaurentPolynomial ℤ`, and the
Birman–Murakami–Wenzl algebra over a commutative `Λ`-algebra as a quotient of a free algebra
(`RingQuot`), following the pattern of `TauCeti.TypeAHeckeAlgebra`. The Brauer algebra is
`TauCeti.BrauerAlgebra`, the Hecke algebra `TauCeti.TypeAHeckeAlgebra`, and cellular bases are
`TauCeti.CellularBasis`.

Stated here: that `Λ` is a domain (Layer 0); the Morton–Wassermann freeness with a basis indexed
by Brauer diagrams (Layer 3); the Hecke quotient (Layer 1); the two Brauer specializations, at
`λ = 1, z = 0` and, through the sign twist, at `λ = −1, z = 0` (Layer 4); and cellularity over
every `Λ`-algebra in which `z = q − q⁻¹` for a unit `q`, with the cell poset and the
anti-involution of the README (Layer 5).

Headline theorems of the README that are not statable at the pins, with the missing carrier:

* the Kauffman tangle algebra, its connector map and closure, the isomorphism with the
  Birman–Murakami–Wenzl algebra and the Dubrovnik invariant (Layers 2–3): the pins have no
  category of unoriented tangle diagrams up to regular isotopy, and no Kauffman polynomial;
* the action of the Birman–Murakami–Wenzl algebra on the symplectic tensor space over
  `A = ℤ[q, q⁻¹]` and its commutation with the quantum group (Layer 6), and Hu's integral
  dualities, the symplectic `q`-Schur algebra and the generalized `q`-Schur algebra (Layer 7):
  the pins have `TauCeti.QuantizedEnvelopingAlgebra` and its integral form, but no vector
  representation of `U_q(sp₂ₘ)`, no tensor powers of it, no modified form `U̇` with its canonical
  basis and no quantized coordinate algebra;
* the `q = 1` dualities over an arbitrary commutative ring for the hyperalgebra of `Sp₂ₘ`
  (Layer 8): the pins have the Kostant form of a Serre presentation (`TauCeti.serreKostantForm`)
  but no action of it, for `sp₂ₘ`, on `K^{2m}` or its tensor powers. The commutant of the
  group `Matrix.symplecticGroup (Fin m) K` over an infinite field `K`, which is statable, is the
  symplectic first fundamental theorem of the roadmap SchurWeyl (§9.3) and is not stated here.
-/

namespace TauCetiRoadmap.BMWAlgebras

open MvPolynomial

/-- The defining relation `λ⁻¹ − λ − z(δ − 1)` of the generic ring, in the polynomial ring in
`z = X 0` and `δ = X 1` over the Laurent polynomials in `λ`. -/
noncomputable def genericRelation : MvPolynomial (Fin 2) (LaurentPolynomial ℤ) :=
  C (LaurentPolynomial.T (-1)) - C (LaurentPolynomial.T 1) - X 0 * (X 1 - 1)

/-- **The generic ring** `Λ = ℤ[λ^{±1}, z, δ]/(λ⁻¹ − λ − z(δ − 1))` of Morton–Wassermann. -/
def GenericRing : Type :=
  MvPolynomial (Fin 2) (LaurentPolynomial ℤ) ⧸ Ideal.span {genericRelation}

noncomputable instance : CommRing GenericRing := Ideal.Quotient.commRing _

namespace GenericRing

/-- The quotient map onto the generic ring. -/
noncomputable def mk : MvPolynomial (Fin 2) (LaurentPolynomial ℤ) →+* GenericRing :=
  Ideal.Quotient.mk _

/-- The unit `λ` of the generic ring, the eigenvalue of `g_i` on `e_i`. -/
noncomputable def lam : GenericRingˣ :=
  Units.map (mk.comp (C : LaurentPolynomial ℤ →+* _)).toMonoidHom
    (LaurentPolynomial.isUnit_T (R := ℤ) 1).unit

/-- The skein parameter `z` of the generic ring. -/
noncomputable def z : GenericRing := mk (X 0)

/-- The loop parameter `δ` of the generic ring. -/
noncomputable def δ : GenericRing := mk (X 1)

/-- The generic ring is an integral domain (Morton–Wassermann §2.2: it embeds in
`ℤ[λ^{±1}, z^{±1}]` by `δ ↦ 1 + (λ⁻¹ − λ)/z`). -/
theorem isDomain : IsDomain GenericRing := sorry

end GenericRing

open GenericRing

/-- The generators of the Birman–Murakami–Wenzl algebra on `n` strands: `g_i`, its inverse
`g_i⁻¹` and `e_i` for `i : Fin (n - 1)`, the index of the pair of strands `i, i + 1`. -/
inductive Gen (n : ℕ) : Type
  | g (i : Fin (n - 1)) : Gen n
  | gInv (i : Fin (n - 1)) : Gen n
  | e (i : Fin (n - 1)) : Gen n

/-- Two indices of generators are adjacent when they differ by one. -/
def Adjacent {n : ℕ} (i j : Fin (n - 1)) : Prop :=
  (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i

/-- Two indices of generators are distant when they differ by at least two. -/
def Distant {n : ℕ} (i j : Fin (n - 1)) : Prop :=
  (i : ℕ) + 2 ≤ j ∨ (j : ℕ) + 2 ≤ i

/-- The defining relations of the Birman–Murakami–Wenzl algebra over a commutative
`Λ`-algebra `S`: Enyang–Goodman, Definition 6.1, with their `z⁻¹` and `q − q⁻¹` written `λ`
and `z`. Morton–Wassermann's shorter list (their §2.1), which omits the distant commutations of
the `e_i` and `e_i g_{i±1} g_i = e_i e_{i±1}`, presents a larger algebra already for `n = 3`
(README, Layer 1.1). -/
inductive Rel (S : Type*) [CommRing S] [Algebra GenericRing S] (n : ℕ) :
    FreeAlgebra S (Gen n) → FreeAlgebra S (Gen n) → Prop
  | g_mul_gInv (i : Fin (n - 1)) :
      Rel S n (FreeAlgebra.ι S (.g i) * FreeAlgebra.ι S (.gInv i)) 1
  | gInv_mul_g (i : Fin (n - 1)) :
      Rel S n (FreeAlgebra.ι S (.gInv i) * FreeAlgebra.ι S (.g i)) 1
  | skein (i : Fin (n - 1)) :
      Rel S n (FreeAlgebra.ι S (.g i) - FreeAlgebra.ι S (.gInv i))
        (algebraMap GenericRing S z • (1 - FreeAlgebra.ι S (.e i)))
  | e_mul_self (i : Fin (n - 1)) :
      Rel S n (FreeAlgebra.ι S (.e i) * FreeAlgebra.ι S (.e i))
        (algebraMap GenericRing S δ • FreeAlgebra.ι S (.e i))
  | braid {i j : Fin (n - 1)} (h : (i : ℕ) + 1 = j) :
      Rel S n (FreeAlgebra.ι S (.g i) * FreeAlgebra.ι S (.g j) * FreeAlgebra.ι S (.g i))
        (FreeAlgebra.ι S (.g j) * FreeAlgebra.ι S (.g i) * FreeAlgebra.ι S (.g j))
  | g_comm {i j : Fin (n - 1)} (h : Distant i j) :
      Rel S n (FreeAlgebra.ι S (.g i) * FreeAlgebra.ι S (.g j))
        (FreeAlgebra.ι S (.g j) * FreeAlgebra.ι S (.g i))
  | g_e_comm {i j : Fin (n - 1)} (h : Distant i j) :
      Rel S n (FreeAlgebra.ι S (.g i) * FreeAlgebra.ι S (.e j))
        (FreeAlgebra.ι S (.e j) * FreeAlgebra.ι S (.g i))
  | e_comm {i j : Fin (n - 1)} (h : Distant i j) :
      Rel S n (FreeAlgebra.ι S (.e i) * FreeAlgebra.ι S (.e j))
        (FreeAlgebra.ι S (.e j) * FreeAlgebra.ι S (.e i))
  | e_e_e {i j : Fin (n - 1)} (h : Adjacent i j) :
      Rel S n (FreeAlgebra.ι S (.e i) * FreeAlgebra.ι S (.e j) * FreeAlgebra.ι S (.e i))
        (FreeAlgebra.ι S (.e i))
  | g_g_e {i j : Fin (n - 1)} (h : Adjacent i j) :
      Rel S n (FreeAlgebra.ι S (.g i) * FreeAlgebra.ι S (.g j) * FreeAlgebra.ι S (.e i))
        (FreeAlgebra.ι S (.e j) * FreeAlgebra.ι S (.e i))
  | e_g_g {i j : Fin (n - 1)} (h : Adjacent i j) :
      Rel S n (FreeAlgebra.ι S (.e i) * FreeAlgebra.ι S (.g j) * FreeAlgebra.ι S (.g i))
        (FreeAlgebra.ι S (.e i) * FreeAlgebra.ι S (.e j))
  | g_e (i : Fin (n - 1)) :
      Rel S n (FreeAlgebra.ι S (.g i) * FreeAlgebra.ι S (.e i))
        (algebraMap GenericRing S lam • FreeAlgebra.ι S (.e i))
  | e_g (i : Fin (n - 1)) :
      Rel S n (FreeAlgebra.ι S (.e i) * FreeAlgebra.ι S (.g i))
        (algebraMap GenericRing S lam • FreeAlgebra.ι S (.e i))
  | e_g_e {i j : Fin (n - 1)} (h : Adjacent i j) :
      Rel S n (FreeAlgebra.ι S (.e i) * FreeAlgebra.ι S (.g j) * FreeAlgebra.ι S (.e i))
        (algebraMap GenericRing S ((lam⁻¹ : GenericRingˣ) : GenericRing) •
          FreeAlgebra.ι S (.e i))

variable (S : Type*) [CommRing S] [Algebra GenericRing S] (n : ℕ)

/-- **The Birman–Murakami–Wenzl algebra** `BW_n(S)` on `n` strands over a commutative
`Λ`-algebra `S`. -/
def BMWAlgebra : Type _ := RingQuot (Rel S n)

instance : Ring (BMWAlgebra S n) := inferInstanceAs (Ring (RingQuot (Rel S n)))

instance : Algebra S (BMWAlgebra S n) := inferInstanceAs (Algebra S (RingQuot (Rel S n)))

namespace BMWAlgebra

variable {S n}

/-- The generator `g_i`, the positive crossing of the strands `i` and `i + 1`. -/
noncomputable def g (i : Fin (n - 1)) : BMWAlgebra S n :=
  RingQuot.mkAlgHom S (Rel S n) (FreeAlgebra.ι S (.g i))

/-- The generator `e_i`, the cap-cup on the strands `i` and `i + 1`. -/
noncomputable def e (i : Fin (n - 1)) : BMWAlgebra S n :=
  RingQuot.mkAlgHom S (Rel S n) (FreeAlgebra.ι S (.e i))

/-- The strand `i` of the pair indexed by `i : Fin (n - 1)`, as a point of `Fin n`. -/
def lo (i : Fin (n - 1)) : Fin n := ⟨i, by omega⟩

/-- The strand `i + 1` of the pair indexed by `i : Fin (n - 1)`, as a point of `Fin n`. -/
def hi (i : Fin (n - 1)) : Fin n := ⟨i + 1, by omega⟩

variable (S n)

/-- **Morton–Wassermann freeness** (Theorems 4.2 and 4.6, with base change): over every
commutative `Λ`-algebra, `BW_n` is free with a basis indexed by the Brauer diagrams on `n`
strands, so of rank `(2n − 1)!!`. -/
theorem nonempty_basis_brauerDiagram :
    Nonempty (Module.Basis (TauCeti.BrauerDiagram n) S
      (TauCetiRoadmap.BMWAlgebras.BMWAlgebra S n)) := sorry

/-- **The Hecke quotient** (Enyang–Goodman §6.2): if `z = q − q⁻¹` for a unit `q`, the map
`g_i ↦ T_i` is a surjection onto the Hecke algebra `H_n(q)` whose kernel is the two-sided ideal
generated by the `e_i`. -/
theorem exists_hecke_quotient (q : Sˣ) (hz : algebraMap GenericRing S z = q - ↑q⁻¹) :
    ∃ φ : TauCetiRoadmap.BMWAlgebras.BMWAlgebra S n →ₐ[S] TauCeti.TypeAHeckeAlgebra S q n,
      Function.Surjective φ ∧ (∀ i, φ (BMWAlgebra.g i) = TauCeti.TypeAHeckeAlgebra.T q i) ∧
        ∀ x, φ x = 0 ↔ x ∈ TwoSidedIdeal.span (Set.range (BMWAlgebra.e (S := S) (n := n))) := sorry

/-- **Brauer's algebra at `λ = 1`, `z = 0`** (Morton–Wassermann, Theorem 4.3, and Brauer's
presentation): `g_i ↦ s_i`, `e_i ↦ e_i` is an isomorphism onto `TauCeti.BrauerAlgebra`. The
relations between two cup-caps that make the map well defined are the roadmap SchurWeyl's (§9.1). -/
theorem exists_algEquiv_brauerAlgebra (hlam : algebraMap GenericRing S lam = 1)
    (hz : algebraMap GenericRing S z = 0) :
    ∃ φ : TauCetiRoadmap.BMWAlgebras.BMWAlgebra S n ≃ₐ[S]
        TauCeti.BrauerAlgebra S (algebraMap GenericRing S δ) n,
      ∀ i, φ (BMWAlgebra.g i) = TauCeti.BrauerAlgebra.of
          (TauCeti.permToBrauer (Equiv.swap (lo i) (hi i))) ∧
        φ (BMWAlgebra.e i) = TauCeti.BrauerAlgebra.of (TauCeti.capCup (lo i) (hi i)) := sorry

/-- **Brauer's algebra at `λ = −1`, `z = 0`**, through the sign twist `g_i ↦ −s_i`; this is the
`q = 1` specialization of the symplectic parameters of Layer 6. -/
theorem exists_algEquiv_brauerAlgebra_of_neg (hlam : algebraMap GenericRing S lam = -1)
    (hz : algebraMap GenericRing S z = 0) :
    ∃ φ : TauCetiRoadmap.BMWAlgebras.BMWAlgebra S n ≃ₐ[S]
        TauCeti.BrauerAlgebra S (algebraMap GenericRing S δ) n,
      ∀ i, φ (BMWAlgebra.g i) = -TauCeti.BrauerAlgebra.of
          (TauCeti.permToBrauer (Equiv.swap (lo i) (hi i))) ∧
        φ (BMWAlgebra.e i) = TauCeti.BrauerAlgebra.of (TauCeti.capCup (lo i) (hi i)) := sorry

open scoped TauCeti.DominanceOrder in
/-- **Cellularity** (Enyang–Goodman, Theorem 6.15, with base change): if `z = q − q⁻¹` for a
unit `q`, then `BW_n(S)` has a cellular basis whose anti-involution fixes every `g_i` and `e_i`
and whose cells are the pairs `(l, μ)` with `0 ≤ l ≤ ⌊n/2⌋` and `μ ⊢ n − 2l`. The cells are
ordered by the order dual of the lexicographic order, first by `l` and then by dominance, so the
cells strictly below `(l, μ)` are those with larger `l`, or with the same `l` and a partition
strictly dominating `μ`: Enyang–Goodman's order `⊵` reversed, because their cell ideals are
spanned by the cells above a cell and those of `TauCeti.CellularBasis` by the cells below it.
The intended basis is the base change of their Murphy basis over the generic ring. -/
theorem exists_cellularBasis (q : Sˣ) (hz : algebraMap GenericRing S z = q - ↑q⁻¹) :
    ∃ (M : (Σₗ l : Fin (n / 2 + 1), (n - 2 * (l : ℕ)).Partition)ᵒᵈ → Type)
      (_ : ∀ μ, Fintype (M μ))
      (c : TauCeti.CellularBasis S (TauCetiRoadmap.BMWAlgebras.BMWAlgebra S n) M),
      ∀ i, c.antiInvolution (BMWAlgebra.g i) = MulOpposite.op (BMWAlgebra.g i) ∧
        c.antiInvolution (BMWAlgebra.e i) = MulOpposite.op (BMWAlgebra.e i) := sorry

end BMWAlgebra

end TauCetiRoadmap.BMWAlgebras
