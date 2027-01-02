# Roadmap: abelian varieties over finite fields

**Summary.** An abelian variety `A` over a finite field `𝔽_q` carries one distinguished endomorphism, the
`q`-power Frobenius `π_A`, and almost everything the LMFDB records about the isogeny class of `A`
is a function of the characteristic polynomial `P_A ∈ ℤ[T]` of `π_A`: the point counts over every
`𝔽_{q^r}`, the decomposition into simple factors and the fields and division algebras they
generate, the Newton polygon and the `p`-rank, the Frobenius angles, the twists and the field of
definition of all endomorphisms. The theorems that make this true are Tate's theorem
`Hom(A, B) ⊗ ℤ_ℓ ≅ Hom_{Gal}(T_ℓ A, T_ℓ B)`, its corollary that `A` and `B` are isogenous exactly
when `P_A = P_B`, the description of `End⁰(A)` of a simple `A` as a division algebra over `ℚ(π)`
with prescribed local invariants, and Honda's theorem that every `q`-Weil number comes from an
abelian variety. The LMFDB section `av.fq` is organized around exactly these invariants, and its
isomorphism-class data inside an isogeny class is organized around the order `ℤ[π, q/π]` of the
Frobenius, its overorders, their Picard groups and weak equivalence classes, and Deligne's
description of ordinary abelian varieties by lattices. Tate's theorem at every prime, the isogeny
criterion, the centre, dimension formula and local invariants of `End⁰(A)`, Honda–Tate and the
classification of the isomorphism classes in an isogeny class by lattice tuples are
[*Abelian schemes and arithmetic moduli, part II*](../AbelianSchemesAndArithmeticModuliPartII/README.md)
F3.2 for Honda–Tate and local invariants, and ArithmeticStatisticsPartI Supporting constructions
for Tate and the all-prime lattice classification, consumed here. This roadmap builds the rest: the Frobenius and the point-count
identity, the isogeny relation, the endomorphism field and the display data of the endomorphism
algebras, Waterhouse's list of elliptic isogeny classes, the data-bearing refinements of an isogeny
class, the order-theoretic invariants, Deligne modules, Deligne's equivalence and the
Centeleghe–Stix equivalence over prime fields with the exact count of isomorphism classes they give,
polarizations and the existence of Jacobians in dimension two.

The carrier is Tau Ceti's `AbelianVariety K` for a field `K` with `[Finite K]`, written
`𝔽_q` with `q = Nat.card K`; the dimension is `A.dim` and every statement "of dimension `g`"
carries `A.dim = g`. Nothing here is a new kind of object: the Frobenius is an element of Tau
Ceti's `End A`, the characteristic polynomial is the one every endomorphism has, the orders are
`NumberFieldOrder`s of Tau Ceti's orders library or `ℤ`-subalgebras that are `Submodule.IsFullLattice`
in a finite étale `ℚ`-algebra, and Deligne modules are finite free `ℤ`-modules with an
endomorphism.

Suggested home: `TauCeti/AlgebraicGeometry/AbelianVariety/FiniteField/` for Layers 1–7 and 9–10
(files `Frobenius`, `Tate`, `EndomorphismAlgebra`, `EllipticClasses`, `Decomposition`, `NewtonPolygon`,
`Points`, `DeligneModule`, `Polarization`, `Jacobian`), and
`TauCeti/NumberTheory/NumberField/Global/Orders/` for Layer 8, in new files (`Bass`,
`WeakEquivalence`, `CohenMacaulayType`, `Overorders`, `Etale`) beside the pinned order files
(`Basic`, `Lattice`, `Gorenstein`, `Quadratic/Basic`, `Discriminant`, `Picard`, `IdealClassMonoid`).

## How to read the build

Milestones are `### N.M`, grouped into the layers below. Each names its direct prerequisites at the end (*Needs:*); every
prerequisite is Mathlib, Tau Ceti at the pin, a supplier roadmap cited by its own numbering, or a
strictly earlier milestone here. Throughout, `K` is a finite field, `q = Nat.card K`, `p = ringChar K`,
`A` and `B` are abelian varieties over `K` of dimensions `g` and `h`, `π_A` and `P_A` are as pinned.


## Conventions

| Object | Convention |
|---|---|
| Base field | `K` with `[Field K] [Finite K]`, `q := Nat.card K`, `p := ringChar K`. `𝔽_{q^r}` means an extension `L` of `K` with `[Algebra K L] [Module.Finite K L]` and `Module.finrank K L = r`; every statement about `A(𝔽_{q^r})` is stated for such an `L`, and invariance under the choice of `L` is a theorem (1.2). |
| Frobenius | `π_A := AbelianVariety.frobenius A : End A` (DWP.1 §1.1), the `q`-power Frobenius, an endomorphism *over `K`*. Geometric Frobenius never appears except as `π_A⁻¹` on `V_ℓ A` in 2.1. `π` acts on `T_ℓ A` as the arithmetic Frobenius of `Gal(K^{sep}/K)`. |
| Characteristic polynomial | `P_A := End.charpoly π_A ∈ ℤ[T]`, monic of degree `2g`, `P_A(T) = det(T − π_A ∣ V_ℓ A)` for every `ℓ ≠ p` (A6.10–A6.11). Roots `α_1, …, α_{2g}` with multiplicity. `P_{A,r} := End.charpoly (π_A ^ r)`, whose roots are `α_i^r`. |
| `L`-polynomial | `L_A(T) := T^{2g} P_A(1/T) = Polynomial.reverse P_A`, constant term `1`, the LMFDB `poly`. Coefficients `1, a_1, …, a_g, q a_{g−1}, …, q^g`. |
| Weil number, Weil polynomial | A `q`-Weil number is an algebraic integer all of whose complex conjugates have absolute value `q^{1/2}` (CurvesOverFiniteFields 1.1 and its convention 7, the predicate `IsWeilPolynomial q P` on the minimal polynomial; Part II F0.3 and the real-base adapter `IsWeilNumber q 1` of DWP.0 agree). A `q`-Weil polynomial is a monic `P ∈ ℤ[T]` all of whose roots are `q`-Weil numbers; it need not be the characteristic polynomial of an abelian variety (Honda–Tate, Part II F3.2, says which are; Layer 4). |
| Isogeny, isogenous | `IsIsogeny f` is Tau Ceti's (finite and surjective). `IsIsogenous A B := ∃ f : A ⟶ B, IsIsogeny f`; symmetry is a theorem (1.7), not a second clause. The isogeny class is the `Setoid` quotient. |
| Simple | *Abelian schemes and arithmetic moduli* A6.4 `IsSimple`: positive dimension and no abelian subvariety other than `0` and `A`. Geometrically simple: `IsSimple (A.baseChange (AlgebraicClosure K))`. The dimension-zero variety is not simple and not squarefree-with-a-factor; it has empty decomposition. |
| Decomposition | By A6.5, `A ~ ∏ A_i^{n_i}` with `A_i` simple, pairwise non-isogenous, unique up to isogeny and order; by Part II F0.2 (`P_{A×B} = P_A P_B`) and 1.8, `P_A = ∏ P_{A_i}^{n_i}`. Each `P_{A_i}` is a power `m_i^{e_i}` of a monic irreducible `m_i ∈ ℤ[T]` (Layer 3), so the factorization of `P_A` into irreducibles is `∏ m_i^{e_i n_i}`, and the decomposition is read off `P_A` through Honda–Tate (Part II F3.2; Layer 4), which says which `e_i` occur. The LMFDB field `is_squarefree` (knowl `av.squarefree`: no simple factor occurs with exponent `> 1`) is **all `n_i = 1`**, equivalently `P_A = ∏ m_i^{e(m_i)}` with the `m_i` distinct (every irreducible factor to exactly its Honda–Tate exponent, Layer 4), equivalently `End⁰(A) = ∏ D_i` is a product of division algebras with no matrix factor (3.4); `is_geometrically_squarefree` is the same condition for `A_{𝔽_{q^d}}` with `d` the geometric extension degree (5.3, 5.4). It is *weaker* than `Squarefree P_A` in `ℚ[T]`, which is all `n_i = 1` *and* all `e_i = 1`, equivalently `End⁰(A) = ℚ[π_A]` commutative; `Squarefree P_A` is the hypothesis of the `ℤ[π, V]` dictionary of Layers 8–9 and is never called `is_squarefree` here. Every simple class is `is_squarefree`: `2.2.a_ae` is simple with `P_A = (T² − 2)²`, so `is_squarefree` holds and `Squarefree P_A` fails. The simple factors are a `Multiset` of isogeny classes; their order on a page is a database convention, not a target. |
| Endomorphism algebra | `End⁰(A) := ℚ ⊗[ℤ] End A`, the convention of *Abelian schemes and arithmetic moduli*. `Hom⁰(A, B) := ℚ ⊗[ℤ] (Additive (A ⟶ B))`. For simple `A`, `End⁰(A)` is a division algebra with centre `ℚ(π_A)`; `divalg_dim := Module.finrank (Center) (End⁰ A)`, a square `e²`; the LMFDB `divalg_dim` is this `e²`. |
| Local invariants | For a place `v` of a number field `F` and a central simple `F`-algebra `D`, `inv_v D ∈ ℚ/ℤ` is ClassFieldTheory's `invMap` (finite `v`) or `infiniteInvAt` (archimedean `v`) applied to the class of `D ⊗_F F_v` under the QFI 7B comparison. With CFT's normalization by *arithmetic* Frobenius, Tate's formula reads `inv_v(End⁰ A) = (ord_v π / ord_v q) · [F_v : ℚ_p] mod 1` at `v ∣ p`, `1/2` at real `v`, `0` elsewhere (Part II F1.11, F3.2; Layer 3). The LMFDB stores `inv_v` as a reduced fraction in `[0, 1)`. |
| Tate module | `T_ℓ A := AbelianTate A ℓ = TateModule ℓ (A(K^{sep}))` (A4.1, on `SeparableClosure K`-points) for a prime `ℓ ≠ p`, with the continuous action of `Gal(K^{sep}/K)` through the points; `V_ℓ A := ℚ_ℓ ⊗ T_ℓ A`. Statements written with `A(K̄)` or `A[n](K̄)`, `K̄ = AlgebraicClosure K`, are read through the comparison of 1.2. `TateModule ℓ (A(K))` of the finite group of rational points is zero and is never meant (2.1). Never used at `ℓ = p`. |
| Twist | `B` is a twist of `A` when `A.baseChange (AlgebraicClosure K) ≅ B.baseChange (AlgebraicClosure K)` (knowl `av.twist`); the LMFDB's twist table is at the level of isogeny classes, where it means `IsIsogenous (A.baseChange L) (B.baseChange L)` for some finite `L/K`, the *extension degree* of a twist is the least `[L : K]`; `twists` ranges over the classes `B ≠ A` of the twist class of `A`, `twist_count` is the **size of the twist class, `A` included** (so `1` for a class without twists: `1.4.ae` has four twists and `twist_count = 5`), and `max_twist_degree` the largest degree of a `B ≠ A`, `0` when there are none (5.6). |
| Endomorphism field, geometric extension degree | The endomorphism field of `A` is the least subextension `L ⊆ K^{sep}` of `K` with `End (A_L) = End (A_{K^{sep}})`; it is `𝔽_{q^d}` and `d` is `geometric_extension_degree` (5.4). |
| `p`-rank, Newton polygon | `p`-rank of `A` is `Module.finrank (ZMod p) (A[p](AlgebraicClosure K))`, the dimension of the geometric `p`-torsion (6.1). The Newton polygon of `A` is the Newton polygon of `P_A` at `p` with the `q`-normalized valuation `ord_q = ord_p / ord_p q`, as a list of `2g` slopes in `[0, 1]` in increasing order (CurvesOverFiniteFields 1.6's polygon of `P_A`: the Newton polygon of the `L`-polynomial `reverse P_A` for the valuation `v_p / ord_p q`); the LMFDB `slopes`. Ordinary: `p`-rank `= g`; supersingular: every slope `1/2`; almost ordinary: Newton elevation `1` (6.3). |
| Frobenius angles, angle rank | The Frobenius angles of `A` are those of `P_A` in CurvesOverFiniteFields convention 10: `θ = arg z / π ∈ [0, 1]` for each root `z` of `P_A` with `Im z ≥ 0`, so one angle per conjugate pair of non-real roots and the real roots `√q`, `−√q` contributing `0`, `1` with their full multiplicity (`g + m/2` angles when `P_A` has `m` real roots). The angle rank of `A` is the angle rank of `P_A`: `δ := dim_ℚ (span_ℚ ({θ_i} ∪ {1})) − 1`, equivalently `rank ⟨α_1, …, α_{2g}, q⟩ − 1` in `ℂ^× / torsion` (6.5). Corank `g − δ`. |
| Group of points | `A(L)` is the group of `L`-points of the group scheme, a finite abelian group for finite `L` (7.1); its invariants are Mathlib's `AddCommGroup.equiv_directSum_zmod_of_finite` data. A class is *cyclic* when `A(K)` is cyclic for every `A` in it (7.3). |
| Frobenius order | For a simple class with `F := ℚ(π)`: `frobeniusOrder := ℤ[π, q/π] : NumberFieldOrder F`, the `ℤ`-subalgebra generated by `π` and `q/π = π̄`. For a squarefree class with `E := ℚ[T]/(P_A) = ∏ F_i` étale: the `ℤ`-subalgebra of `E` generated by the class of `T` and `q · T⁻¹`, an order in the sense of ClassicalArithmeticCompletion §7.4. Verschiebung is `V := q/π`; the LMFDB writes `F` for `π`. |
| Order invariants | `zfv_index := [𝓞_E : ℤ[π, V]]`; `zfv_real_index := [𝓞_{E⁺} : ℤ[π + V]]` for the totally real subalgebra `E⁺ = ℚ[π + V]`; `zfv_rel_disc_norm := |N_{E/ℚ}(π − V)|`; `is_bass`, `is_gorenstein` (Tau Ceti's `IsGorenstein`), `max_cohen_macaulay_type`, `is_zconductor_sum`, `is_zfvconductor_sum`, `is_conjugate_stable`, `is_maximal` as in Layer 8. |
| Weak equivalence | Fractional `R`-ideals `I`, `J` of an order `R` are weakly equivalent when `I_𝔪 ≅ J_𝔪` as `R_𝔪`-modules for every maximal ideal `𝔪` of `R`; equivalently (8.6) `1 ∈ (I : J)(J : I)`. |
| Deligne module | A pair `(M, F)` with `M` a finite free `ℤ`-module and `F : M →ₗ[ℤ] M` such that `F ⊗ ℚ` is semisimple, every eigenvalue of `F` is a `q`-Weil number, and `q M ⊆ F M` (so `V := q F⁻¹` preserves `M`); the characteristic polynomial of `F` is the polynomial of the module. "Ordinary" Deligne module: half the roots of the characteristic polynomial are `p`-adic units (9.1). |
| Polarization of an ordinary Deligne module | Howe's convention (10.1): a nondegenerate alternating form `b : M × M → ℤ` with `b(Fx, y) = b(x, Vy)` and the positivity condition `b(ι x, x) > 0` phrased through a fixed `p`-adic CM type `Φ` of `ℚ[F]`. `Φ` is part of the data of the equivalence and is pinned in 9.2. Nonordinary prime-field classes use the separate comparison of 10.1. |
| Principally polarizable class | `has_principal_polarization = 1` means some member of the isogeny class admits a principal polarization over `K`; `= −1` means none does; the LMFDB `0` ("unknown") has no counterpart here: the predicate is a `Prop`, and a page value `0` is a datum this roadmap neither confirms nor denies. Likewise `has_jacobian`. |
| Label prefix | The isogeny-class label `g.q.isog` is intrinsic: `g`, `q` and the coefficients `a_1, …, a_g` of `L_A` (Layer 11). Labels of endomorphism rings, weak equivalence classes, Deligne modules and polarizations carry enumerative indices, which are not targets; their intrinsic parts (the index `N`, the polarization degree `d`) are theorems here. |

## Layer 1: the Frobenius, the `L`-polynomial and the isogeny relation

Everything about `π_A` that is not already *Deligne weights and purity* DWP.1 or *Abelian schemes
and arithmetic moduli* A6, and the isogeny relation with its first invariants. Sources: Milne
*Abelian Varieties* (AV) II §1; Tate 1966 §1; Waterhouse 1969 Chapter 2.

### 1.1 Naturality of the Frobenius

For every `K`-homomorphism `f : A ⟶ B`, `f ∘ π_A = π_B ∘ f` (as a statement in `Additive (A ⟶ B)`
with the well-typed categorical identity `π_A.toHom ≫ f = f ≫ π_B.toHom`). Hence
`π_A` is central in `End A` and in `End⁰(A)` (A6.21 states centrality; this is its proof from the
scheme-level Frobenius). Also: `π_{A × B} = (π_A, π_B)` under Tau Ceti's `prod`, `fst`, `snd`;
`(π_A)^∨ = V_{A^∨}` and `(V_A)^∨ = π_{A^∨}` for the dual of JacobianChallenge Layer E; `π_{A_L} = (End.baseChange π_A)^r`
for `[L : K] = r` (DWP.1 §1.1 states this for its model of `𝔽_{q^r}`; here for every `L`);
`π_A` is an isogeny of degree `q^g` (DWP.1 §1.1), and `π_A ∘ π_A^† = [q]` for the Rosati adjoint
of any polarization (A6.21), so the Verschiebung `V_A := π_A^† ∈ End A` is independent of the
polarization and `π_A V_A = V_A π_A = [q]`.
*Needs:* DeligneWeightsAndPurity §1.1; AbelianSchemesAndArithmeticModuli §A6.21; AbelianSchemesAndArithmeticModuli §A3.9; Tau Ceti `End`, `prod`, `End.baseChange`;
SchemeAndStackFoundations §0.29 (`qPowerFrobenius` is natural for all `K`-morphisms).

**Checks.**

- For q=5 and π=1+2i, the dual endomorphism is 1−2i and ππ∨=5; replacing Verschiebung by π gives −3+4i instead of 5.
- For A=E², B=E and f the first projection, both π_A≫f and f≫π_B are the row (π_E,0); the reversed domains are not composable.
- Under a quadratic extension π²=−3+4i has trace −6, not trace 2.

### 1.2 Points over every finite extension

For a finite extension `L / K` of degree `r` (any `L` with `[Algebra K L] [Module.Finite K L]`),
the group `A(L)` of `L`-points of the group scheme `A.toScheme` is the fixed subgroup of
`π_A^r` acting on `A(K^{sep})` (equivalently on `A(AlgebraicClosure K)`, by the comparison
below), that is `A(L) = ker (1 − π_A^r)(K^{sep})`; it is finite; and
`Nat.card (A(L)) = (End.charpoly (π_A^r)).eval 1 = Hom.deg (1 − π_A^r)`. DWP.1 §1.5 proves the count
for its model of `𝔽_{q^r}`; the content
here is that any two extensions of `K` of degree `r` are `K`-isomorphic (Mathlib
`FiniteField.algEquivExtension`: an extension `L` with `Module.finrank K L = r` is `K`-isomorphic to
the model `FiniteField.Extension K p r`; `FiniteField.algEquivOfCardEq` gives only a
`ZMod p`-algebra isomorphism, which need not fix `K`) and `A(−)` carries `K`-isomorphisms to
isomorphisms, so `#A(L)` is a
function of `r` alone, written `#A(𝔽_{q^r})`. Corollaries: `A(K) ⊆ A(L)` as subgroups of `A(K^{sep})`
with `#A(K) ∣ #A(L)` (because `T − 1 ∣ T^r − 1` and `∏(1 − α_i^r)/∏(1 − α_i) = ∏(1 + α_i + ⋯ + α_i^{r−1})`
is a symmetric integer); `A(K^{sep})` is the increasing union of the `A(𝔽_{q^r})` over `r`
ordered by divisibility; and `#A(𝔽_{q^r}) = ∏_{i=1}^{2g} (1 − α_i^r)` in `ℂ` (DWP.1 §1.5, §1.9).

**Separable-closure and algebraic-closure points.** The points of A4.1 and of the Tate module are
`SeparableClosure K`-points; this roadmap also writes `K̄ = AlgebraicClosure K`. Since `K` is
finite it is perfect (Mathlib `PerfectField.ofFinite`), so `K̄` is separable over `K`
(`Algebra.IsAlgebraic.isSeparable_of_perfectField`), `separableClosure K K̄ = ⊤`
(`separableClosure.eq_top_iff`), and the inclusion `ι : SeparableClosure K → K̄` is a `K`-algebra
isomorphism (`IntermediateField.topEquiv`). Precomposition with `Spec ι` is therefore a group
isomorphism `A(K^{sep}) ≃+ A(K̄)`; it is natural in `A` (it commutes with postcomposition by every
`f : A ⟶ B`), carries the action of `σ ∈ Gal(K^{sep}/K)` to that of `ι σ ι⁻¹ ∈ Gal(K̄/K)`, and
restricts to `A[n](K^{sep}) ≃+ A[n](K̄)` for every `n ≥ 1`, powers of `p` included. Transport along
`ι` identifies `End (A.baseChange (SeparableClosure K))` with `End (A.baseChange K̄)` as rings,
compatibly with `End.baseChange` from `End A`. Every `A(K̄)`, `A[n](K̄)` and `End(A_{K̄})` below is
read through this comparison; its one input is that `K` is perfect.
*Needs:* DeligneWeightsAndPurity §§1.1, 1.5, 1.9; AbelianSchemesAndArithmeticModuli §A6.1, AbelianSchemesAndArithmeticModuli §A6.10; Mathlib
`FiniteField.algEquivExtension`, `PerfectField.ofFinite`,
`Algebra.IsAlgebraic.isSeparable_of_perfectField`, `separableClosure.eq_top_iff`,
`IntermediateField.topEquiv`; Tau Ceti `End.baseChange`.

**Checks.**

- For P=T²−2T+5, the degree-one and degree-two counts are 4 and 32, with 4 dividing 32.
- The dimension-zero group has one point over every extension, with P(1)=1.
- At q=2, P=T²−2T+2 gives counts 1,5,13,25 for degrees 1,2,3,4; the degree-two count is not the square of the first.
- For K=𝔽₄ inside L=𝔽₁₆, squaring is a field automorphism of L that sends a generator ω of 𝔽₄ to
  ω²=ω+1; it is an isomorphism of fields of equal size but not a K-isomorphism, so it does not act
  on the K-morphisms Spec L → A, and the transport of points uses a K-algebra isomorphism.
- Over K=𝔽₂ every element of K̄ lies in some `𝔽_(2^r)`, a root of the separable polynomial
  `X^(2^r) − X` (derivative −1), so it lies in SeparableClosure K and ι is onto. Over the imperfect
  field 𝔽_p(t), the root `t^(1/p) ∈ K̄` of `X^p − t = (X − t^(1/p))^p` is inseparable and not in
  SeparableClosure K, so ι is not onto: finiteness of K is the hypothesis the comparison uses.

### 1.3 The `L`-polynomial and the functional equation

**API.**

- Reversal has constant coefficient 1 and degree 2g.
- The first g coefficients and q determine the polynomial by reciprocity.
- Products and finite extension commute with the Frobenius-polynomial comparison.

`L_A := Polynomial.reverse P_A ∈ ℤ[T]`; `L_A(0) = 1`, `natDegree L_A = 2g`, leading coefficient
`q^g`. The reciprocity of `P_A` — `a_{2g−i} = q^{g−i} a_i` for `P_A = ∑ a_i T^{2g−i}`, `0 ≤ i ≤ g`,
so `P_A(0) = q^g` — is Part II F0.2; equivalently **the root multiset of `P_A` is stable under
`α ↦ q/α`** (by A6.21 and DWP.1 §1.3 the Rosati involution acts on `ℚ[π_A] ⊗ ℝ` as complex
conjugation on each factor and `π_A^† = q/π_A`, so the complex conjugate of each root `α` is
`q/α`). Consequently `P_A` is symmetric in the sense of CurvesOverFiniteFields 1.4
(`IsWeilSymmetric q g P_A`: `q^j · coeff_j P_A = q^g · coeff_{2g−j} P_A`) and `L_A` has the coefficient shape
`1, a_1, …, a_g, q a_{g−1}, …, q^g` of the LMFDB `poly`. The pair `(q, P_A)` satisfies
CurvesOverFiniteFields 1.1's `IsWeilPolynomial q P_A` and 1.4's `IsWeilSymmetric q g P_A` (DWP.1
§1.4 for the modulus; Part II F0.2 for the symmetry), which permits every polynomial result of
CurvesOverFiniteFields Layer 1 to apply to `P_A`; in particular the real Weil polynomial
`h_{P_A} := realWeilPolynomial q g P_A` has `P_A(T) = T^g h_{P_A}(T + q/T)` and real roots in
`[−2√q, 2√q]` (its 1.4).
*Needs:* DeligneWeightsAndPurity §§1.3, 1.4; AbelianSchemesAndArithmeticModuli §A6.21; Part II F0.2; Mathlib `Polynomial.reverse`;
CurvesOverFiniteFields §§1.1, 1.4.

**Checks.**

- For P=T²−2T+5, its reverse has coefficients 1,−2,5, distinguishing leading and constant coefficients.
- At j=0 and j=2 reciprocity gives 5=5 and 25=25; the reversed formula gives 1=25 at j=0.
- For P=1 the degree is zero and both leading and constant coefficient are 1.

### 1.4 Powers of the Frobenius

`P_{A,r} := End.charpoly (π_A^r)` has roots `α_1^r, …, α_{2g}^r` (DWP.1 §1.9) and equals
`weilPower P_A r` of CurvesOverFiniteFields 1.10 (both are monic integer polynomials with the
root multiset `{α_i^r}`, `aroots_weilPower` there; compare on `V_ℓ A` through A6.11). Hence
`#A(𝔽_{q^r}) = virtualAbvarCount P_A r` (CurvesOverFiniteFields 1.11); the sequence
`r ↦ #A(𝔽_{q^r})` determines `P_A` (its 1.11, `eq_of_virtualAbvarCount_eq`, for `q ≥ 2`: the
sequence is `∑_{S ⊆ {1..2g}} (−1)^{|S|} (∏_{i ∈ S} α_i)^r`, an exponential sum that determines
each distinct product `∏_{i∈S} α_i` with its signed multiplicity, and the products of modulus
`√q` are exactly the `α_i`, each with coefficient `−(multiplicity)`);
for `g ≤ 2` the two counts `#A(𝔽_q) = P_A(1)` and `#A(𝔽_{q²}) = P_A(1) P_A(−1)` already determine
`a_1, a_2` linearly; and `P_{A_L} = P_{A,r}` for `[L : K] = r` (1.1).
*Needs:* 1.1, 1.2; DeligneWeightsAndPurity §1.9; AbelianSchemesAndArithmeticModuli §A6.11; CurvesOverFiniteFields §§1.10, 1.11.

**Checks.**

- For T²−2T+5 the second power is T²+6T+25, giving 32 points.
- For T²−2T+2 the fourth power is (T+4)², giving 25 points.
- The power of P=1 is 1 at every positive exponent; exponent zero is outside the extension-field statement.

### 1.5 Jacobians: `P_{Jac C}` is the Weil polynomial of the function field

For a smooth projective geometrically connected curve `C / K` of genus `g` with function field `F`
and Jacobian `J = Jac C`, the neutral component `Pic⁰_{C/K}` of JacobianChallenge Layer D's Picard
scheme as an abelian variety of dimension `g` (JacobianChallenge Layer E for a curve with a chosen
rational point, SchemeAndStackFoundations §3.6 `jacobian` for one without; a curve over `𝔽_q` may
have none): `P_J = P_F`, the Weil polynomial
of FunctionFieldArithmetic §§5.3–5.4, and `#C(𝔽_{q^r}) = N_r(F) = q^r + 1 − ∑ α_i^r` for all `r`
(FunctionFieldArithmetic §5.4: `L_F` is the reversed characteristic polynomial of the Frobenius of
the Jacobian, DWP.1 §1.6, and gives the count from its roots; FunctionFieldArithmetic §§5.3–5.4 is the
integer form). Hence the `curve_counts` of a Jacobian class are honest counts (7.4 below only
*defines* them from `P_A`), and `#J(K) = P_J(1) = h_F` is the class number of the function field
(FunctionFieldArithmetic §5.3).

**The Kummer isomorphism.** The Jacobian enters the étale cohomology of `C` through the
Galois-equivariant Kummer isomorphism, which this milestone reads from SchemeAndStackFoundations
§2.11 (the Kummer sequence and Hilbert 90 on every scheme) and §3.6 (the Jacobian of a curve
without a rational point); this roadmap proves no other comparison of cohomology with torsion. For
a prime `ℓ ≠ p` and `n ≥ 1`, let `μ_{ℓⁿ}` be the étale sheaf of `ℓⁿ`-th roots of unity (§2.9's
`muEtale`), the twist `(ℤ/ℓⁿ)(1)` of EtaleCohomologyFoundations §F.0.3. The map induced by the
inclusion `μ_{ℓⁿ} ⊂ 𝔾_m`, followed by
`Pic(C_{K^{sep}})[ℓⁿ] = Pic⁰(C_{K^{sep}})[ℓⁿ] = J[ℓⁿ](K^{sep})`, is an isomorphism

```text
H¹(C_{K^sep}, μ_{ℓⁿ}) ≅ J[ℓⁿ](K^sep).
```

It is a named isomorphism, data and not an existence statement. The inputs, step by step: the
Kummer sequence `1 → μ_{ℓⁿ} → 𝔾_m → 𝔾_m → 1` is exact on the étale site because `ℓ` is invertible,
and Hilbert 90 identifies `H¹(C_{K^{sep}}, 𝔾_m)` with `Pic(C_{K^{sep}})` (`fppf_kummer_sequence` and
`hilbert90` of §2.11 for the scheme `C_{K^{sep}}`), so by exactness the image is the `ℓⁿ`-torsion;
the kernel is the cokernel of `ℓⁿ` on `H⁰(C_{K^{sep}}, 𝔾_m) = (K^{sep})ˣ` (`C` is proper, smooth and
geometrically connected), which is zero because `X^{ℓⁿ} − a` is separable for `a ≠ 0` and so has a
root in `K^{sep}`; a torsion class has degree `0` because the degree takes values in `ℤ`; and
`Pic⁰(C_{K^{sep}}) = J(K^{sep})` because `Pic(C_{K^{sep}}) → Pic_{C/K}(K^{sep})` is injective with
cokernel inside `Br(K^{sep}) = 0` (§3.6 `picardSheafPoints` over the separably closed field
`K^{sep}`) and `Pic⁰_{C/K} = J` (§3.6 `picardComponent_zero`). The map induced by
`μ_{ℓⁿ} ⊂ 𝔾_m` and the Hilbert 90 isomorphism are natural in the scheme, and
`σ ∈ Gal(K^{sep}/K)` acts on both sides through the `K`-automorphism `1 × Spec σ` of `C_{K^{sep}}`,
so the isomorphism commutes with the Galois action. The map of Kummer sequences that is `ζ ↦ ζ^ℓ` on `μ_{ℓ^{n+1}} → μ_{ℓⁿ}`, `x ↦ x^ℓ`
on the middle `𝔾_m` and the identity on the last shows that it carries the map induced by
`ζ ↦ ζ^ℓ` to `[ℓ] : J[ℓ^{n+1}] → J[ℓⁿ]`. In the limit it
identifies `H¹(C_{K^{sep}}, ℤ_ℓ(1)) := lim_n H¹(C_{K^{sep}}, μ_{ℓⁿ})` with `T_ℓ J = AbelianTate J ℓ`
(A4.1, on `K^{sep}`-points as in Conventions), and arithmetic Frobenius acts on it as
`AbelianTate.map π_J` (DWP.1 §1.1). Geometric Frobenius therefore acts on
`H¹(C_{K^{sep}}, ℚ_ℓ) = H¹(C_{K^{sep}}, ℚ_ℓ(1)) ⊗ ℚ_ℓ(−1)` as `q · π_J⁻¹`, whose characteristic
polynomial is `P_J` because the roots of `P_J` are stable under `α ↦ q/α` (1.3); the curve trace
`1 − Tr(Frob^r ∣ H¹) + q^r` is then the count `q^r + 1 − ∑ α_i^r` above. DWP.1 §1.7 states the
untwisted rational form, `H¹(C_{K̄}, ℚ_ℓ) ≅ (V_ℓ J)^∨` with geometric Frobenius of characteristic
polynomial `P_{π_J}`, and InverseGaloisAndArithmeticFundamentalGroups §IG.0.T1, which DWP.1
imports, its finite level `H¹(C_{K^{sep}}, ℤ/ℓⁿ) ≅ Hom(J[ℓⁿ](K^{sep}), ℤ/ℓⁿ)`; the twisted and
untwisted forms differ by the twist that the fourth and fifth Checks pin.
*Needs:* 1.3, 1.4; DeligneWeightsAndPurity §§1.1, 1.6, 1.7 (with the
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T1 comparison they import);
SchemeAndStackFoundations §§2.9, 2.11, 3.6; AbelianSchemesAndArithmeticModuli §A4.1;
EtaleCohomologyFoundations §F.0.3; JacobianChallenge Layers D–E; FunctionFieldArithmetic §§5.3–5.4.

**Checks.**

- For the elliptic curve of trace 2 over 𝔽₅, both the curve and Jacobian counts are 4 and 32.
- For ℙ¹ over 𝔽₅ the curve has 6 points, its Jacobian has 1 point, and its L-polynomial is 1.
- For P=(T²−2)² at q=2 the second virtual curve count is 5−8=−3, so no curve has this Jacobian polynomial.
- For the trace-2 curve over 𝔽₅ (P_J = T²−2T+5, roots 1±2i), geometric Frobenius on the untwisted
  `H¹(C_(K^sep), ℚ_ℓ)`, the dual of V_ℓJ, is the transpose of π_J, of trace 2, and the trace formula
  gives 1 − 2 + 5 = 4 points. On the twisted `H¹(C_(K^sep), ℚ_ℓ(1)) ≅ V_ℓJ` it acts as π_J⁻¹, with
  roots (1∓2i)/5 and trace 2/5, and the same formula would give 1 − 2/5 + 5 = 28/5, not an integer.
- For the same curve and ℓ = 3, arithmetic Frobenius acts on J[3](K^sep) ≅ (ℤ/3)² with
  characteristic polynomial T² − 2T + 5 ≡ T² + T + 2, of trace 2, and on μ₃ as ζ ↦ ζ⁵ = ζ⁻¹. On
  `H¹(C_(K^sep), ℤ/3) = H¹(C_(K^sep), μ₃) ⊗ μ₃^(⊗−1)` it therefore has trace −2 ≡ 1, as on
  `Hom(J[3](K^sep), ℤ/3)`, where it acts by the inverse transpose, of trace 2 · 5⁻¹ ≡ 1. No
  isomorphism `H¹(C_(K^sep), ℤ/3) ≅ J[3](K^sep)` is Galois-equivariant: the μ₃ coefficients are part
  of the Kummer isomorphism, not a choice of generator.
- At ℓ = p = 5 the same curve is ordinary (5 ∤ 2), so J[5](K^sep) ≅ ℤ/5, while μ₅ is the trivial
  étale sheaf in characteristic 5 (a reduced ring has no nontrivial fifth root of unity there) and
  `H¹(C_(K^sep), μ₅) = 0`: the hypothesis ℓ ≠ p is needed.
- The genus-2 curve y² + (x³ + x² + 1)y = x⁶ + x⁵ + 1 over 𝔽₂ of the `2.2.ad_f` worked example has
  no rational point: at x = 0, at x = 1 and at infinity (the chart u = 1/x, v = y/x³ at u = 0) it
  reduces to y² + y + 1 = 0, which has no root in 𝔽₂. Over 𝔽₄ = 𝔽₂(ω), ω² = ω + 1, it has 6 points
  (two over each of x = 0, x = 1 and infinity, none over x = ω, ω², where the 𝔽₄/𝔽₂-trace of
  f/h² is 1), so the counts 0 and 6 give P_J = T⁴ − 3T³ + 5T² − 6T + 4, as in that example: the
  Jacobian and the count formula use no rational point.

### 1.6 The elliptic comparison

For a Weierstrass curve `W / K` with `[W.IsElliptic]` and `E` the abelian variety attached to it
(A0.2 `toAbelianVariety`, a one-dimensional `AbelianVariety K`): `P_E = T² − a T + q` with
`a = WeierstrassCurve.frobeniusTrace W`, and `#E(K) = WeierstrassCurve.pointCount W` (A6.10's
elliptic check, made a theorem against Tau Ceti's declarations); the
Frobenius `π_E` is `frobeniusIsogeny` under the dictionary; and `L_E = 1 − aT + qT²`, the Euler
factor of [EllipticCurves](../EllipticCurves/README.md) Layer 3. The dimension-zero variety has
`P = 1`, `L = 1`, one point over every `L`.
*Needs:* 1.2, 1.3; AbelianSchemesAndArithmeticModuli §A0.2; AbelianSchemesAndArithmeticModuli §A6.10; Tau Ceti `WeierstrassCurve.frobeniusTrace`, `pointCount`,
`frobeniusIsogeny`, `AbelianVariety.trivial`, `dim_trivial`.

**Checks.**

- For trace 2 over 𝔽₅, the native point count is 5+1−2=4 and P=T²−2T+5.
- For trace 2 over 𝔽₂ the count is 1 and L=1−2T+2T².
- The dimension-zero variety has P=L=1 and one point, not an elliptic quadratic polynomial.

### 1.7 The isogeny relation

**API.**

- The isogeny relation is reflexive, symmetric and transitive.
- Isogenies preserve dimension and stay isogenies after any field extension.
- The quotient supports every invariant proved constant on isogeny classes.

`IsIsogenous A B := ∃ f : A ⟶ B, IsIsogeny f`. Milestones: reflexive (`isIsogeny_id`);
**symmetric**: an isogeny `f` of degree `n` admits `g : B ⟶ A` with `g ∘ f = [n]_A` and
`f ∘ g = [n]_B` (A3.1, A3.5 dual isogenies), and `g` is an isogeny; transitive
(`IsIsogeny.comp`); `IsIsogenous` is a `Setoid` and the **isogeny class** of `A` is its class in
the quotient. Invariance: isogenous varieties have equal dimension (an isogeny is finite and
surjective); `IsIsogenous (A.baseChange L) (B.baseChange L)` for every `L`
(`IsIsogeny.baseChange`); `IsIsogenous (A × A') (B × B')` from the factors;
`IsIsogenous A B → IsIsogenous A^∨ B^∨`. Isogenous varieties have isomorphic `End⁰`:
`φ ↦ (1/n) g φ f` is a
`ℚ`-algebra isomorphism `End⁰(B) ≃ End⁰(A)` carrying `π_B` to `π_A`, and `Hom⁰(A, B)` depends
only on the two classes.
*Needs:* Tau Ceti `IsIsogeny`, `isogenies`; AbelianSchemesAndArithmeticModuli §A3.1, AbelianSchemesAndArithmeticModuli §A3.5, AbelianSchemesAndArithmeticModuli §A6.1, AbelianSchemesAndArithmeticModuli §A6.7.

**Checks.**

- The identity of an elliptic curve is an isogeny of degree 1.
- Multiplication by 2 on an elliptic curve has degree 4 even in characteristic 2; separability is not part of being an isogeny.
- The zero variety and an elliptic curve have dimensions 0 and 1, so are not isogenous.

### 1.8 First invariants of the isogeny class

If `IsIsogenous A B` then `P_A = P_B` (1.1 and A6.11: `V_ℓ f` is an isomorphism intertwining the
two Frobenii), hence `#A(𝔽_{q^r}) = #B(𝔽_{q^r})` for all `r` (Part II F0.5), `L_A = L_B`, and every
function of `P_A` in this roadmap is an invariant of the class. The converse is AS Tate.
*Needs:* 1.1, 1.2, 1.7; AbelianSchemesAndArithmeticModuli §A6.11; Part II F0.5.

**Checks.**

- The two curves in the trace-2 class over 𝔽₅ both have P=T²−2T+5 and four points.
- Their groups ℤ/4 and (ℤ/2)² differ, so group structure is not an isogeny invariant.
- The product with the zero variety leaves P unchanged since P₀=1.

### 1.9 Frobenius polynomials of smooth connected commutative groups

Let `G` be a smooth commutative group scheme over `K`, separated and of finite type, geometrically
connected, of dimension `d`. For a finite extension `L` of `K` of degree `r`, the group `G(L)` of
`L`-points is finite, and its order depends only on `r` (the argument of 1.2: any two extensions of
degree `r` are `K`-isomorphic), written `#G(𝔽_{q^r})`. Geometric Frobenius is the inverse of the arithmetic Frobenius `x ↦ x^q`
of `K^{sep}`, acting on `G(K^{sep})` through points. This section is stated with geometric Frobenius,
acting on `V_ℓ G` for every such `G`; it is an exception to the Frobenius row of the Conventions,
which admits geometric Frobenius only as `π_A⁻¹` on `V_ℓ A` in 2.1. The Frobenius `π_A` of the
Conventions is arithmetic: on `V_ℓ A` of an abelian variety `A` of
dimension `g` geometric Frobenius acts as `π_A⁻¹` (WeightsInEtaleCohomology §2.1), so the polynomial
below is `q^(−g)` times the reverse of `P_A`, as (c) says. Prove:

- (a) there is exactly one monic `P^geom_G ∈ ℚ[X]`, the *geometric Frobenius polynomial* of `G`, with
  `P^geom_G(0) ≠ 0`, every complex root of absolute value at most `q^(−1/2)`, and
  `∏_α (1 − α^r) = #G(𝔽_{q^r})/q^(rd)` for every `r ≥ 1`, the product running over the complex roots
  with multiplicity;
- (b) for every prime `ℓ ≠ p`, `G(K^{sep})[ℓ]` is finite, `V_ℓ G = ℚ_ℓ ⊗ TauCeti.TateModule ℓ (G(K^{sep}))` is
  finite-dimensional, and `P^geom_G` is the characteristic polynomial of geometric Frobenius on `V_ℓ G`;
- (c) for `G = A` an abelian variety of dimension `g`, `P^geom_A` has degree `2g`, `P^geom_A(0) = q^(−g)`,
  and `P^geom_A(X) = q^(−g)·X^(2g)·P_A(1/X)`: its roots are the inverses `α_i⁻¹` of the roots of `P_A`;
- (d) for an exact sequence `0 → G′ → G → G″ → 0` of such groups, `P^geom_G = P^geom_(G′)·P^geom_(G″)`.

Route. Uniqueness: by the root bound the series `Σ_(m≥1) p_(rm)/m`, with `p_j = Σ_α α^j` the power sums,
converges absolutely and equals `−Σ_α log(1 − α^r)`, which is real (the roots of a rational polynomial
are stable under conjugation) and is minus the real logarithm of the positive count
`#G(𝔽_{q^r})/q^(rd)`; Möbius inversion, `p_r = Σ_(m≥1) μ(m)·f(rm)/m` with `f(r) = Σ_(m≥1) p_(rm)/m`,
recovers every power sum from the counts, hence the multiset of nonzero roots, and `P^geom_G(0) ≠ 0`
excludes the root `0`. Existence, (b) and (d): over the perfect field `K`, `G` is an extension
`0 → T × U → G → B → 0` of an abelian variety `B` by the product of a torus `T` and a smooth connected
unipotent group `U` (NeronModelsAndSemistableAbelianVarieties §2.3, for every smooth connected
commutative group over a perfect field). In an exact sequence `0 → G′ → G → G″ → 0` with `G′`
connected, `G(𝔽_{q^r}) → G″(𝔽_{q^r})` is onto, each fibre being a `G′`-torsor, trivial by Lang's theorem
(ReductiveGroupsPartII §RG2.3.7 (b) and (c); Tau Ceti `TauCeti.GroupScheme.surjective_langMap`), so the
counts multiply; and `G′(K^{sep})` is divisible by `ℓ`, so `0 → V_ℓ G′ → V_ℓ G → V_ℓ G″ → 0` is exact
and the characteristic polynomials multiply. `U` is an affine space as a `K`-scheme
(AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3), so `#U(𝔽_{q^r}) = q^(r·dim U)`, and `U(K^{sep})`
is a `p`-group, so `V_ℓ U = 0`: `P^geom_U = 1`. For `T`, with the action `φ` of arithmetic Frobenius on
its cocharacters `X_*(T)` (Tau Ceti `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterLattice` with
`TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterGaloisRepresentation`, the contragredient of the
action on characters), `#T(𝔽_{q^r}) = det(q^r − φ^r | X_*(T) ⊗ ℚ)`: AdelicAlgebraicGroups §2.4, for the
reductive group `T` over `𝔽_{q^r}`, gives `|det(q^rθ^r − 1 | X^*(T) ⊗ ℚ)|` with `F* = qθ`, where `θ`,
geometric Frobenius on characters, has finite order and is the transpose of `φ`, so `θ`, `θ⁻¹` and `φ`
have the same eigenvalues with multiplicity and the two determinants agree. `T` splits over `K^{sep}`,
so `T(K^{sep}) = Hom(X^*(T), (K^{sep})^×)` (Tau Ceti `TauCeti.DiagonalizableGroup.schemePointsMulEquiv`)
and evaluation of cocharacters is a Galois-equivariant isomorphism `X_*(T) ⊗ (K^{sep})^× ≅ T(K^{sep})`;
hence `T(K^{sep})[ℓ^m] ≅ X_*(T) ⊗ μ_{ℓ^m}` and `V_ℓ T = X_*(T) ⊗ ℚ_ℓ(1)`. So both give the roots `ζ/q`
for the eigenvalues `ζ` of `φ`, roots of unity. For `B`, 1.2 gives `#B(𝔽_{q^r}) = ∏(1 − α_i^r)`, and
`∏(1 − α_i^(−r)) = #B(𝔽_{q^r})/q^(rg)` because `∏ α_i = q^g` and the number `2g` of roots is even;
geometric Frobenius acts on `V_ℓ B` as `π_B⁻¹`, with eigenvalues `α_i⁻¹` of absolute value `q^(−1/2)`
(WeightsInEtaleCohomology §2.1); this also gives (c).
*Needs:* 1.2; NeronModelsAndSemistableAbelianVarieties §2.3; ReductiveGroupsPartII §RG2.3.7;
AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3; AdelicAlgebraicGroups §2.4;
WeightsInEtaleCohomology §2.1; Tau Ceti `TauCeti.GroupScheme.surjective_langMap`, `TauCeti.TateModule`,
`TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterLattice`,
`TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterGaloisRepresentation`,
`TauCeti.DiagonalizableGroup.schemePointsMulEquiv`; Mathlib `FiniteField.algEquivExtension`.

**Checks.**

- `𝔾_m`: `#𝔾_m(𝔽_{q^r})/q^r = 1 − q^(−r)`, so `P^geom = X − 1/q`; the arithmetic polynomial `X − q` has
  the root `q` with `q² > 1/q`, so the root bound excludes the arithmetic convention.
- `𝔾_a` and the trivial group have every normalized count `1` and `P^geom = 1`.
- For an elliptic curve with `#E(K) = q + 1 − a`, `P^geom_E = X² − (a/q)X + 1/q = q⁻¹·X²·P_E(1/X)`,
  with `P_E = T² − aT + q`.
- (non-example) The constant group `ℤ/2` (smooth, not geometrically connected) has every count `2`,
  while `∏(1 − α^r) → 1` as `r → ∞` when every `|α| < 1`: no polynomial has these counts, so geometric
  connectedness is needed.

### Examples

The trace-2 elliptic class over 𝔽₅ has P=T²−2T+5, L=1−2T+5T² and counts 4,32.

### Dependencies

Mathlib polynomial and finite-field APIs, with `PerfectField.ofFinite` and `separableClosure.eq_top_iff` for the comparison of separable-closure and algebraic-closure points; Part II F0.2–F0.3; DWP.1; AbelianSchemesAndArithmeticModuli A6; CurvesOverFiniteFields §§1.1, 1.4, 1.10, 1.11; FunctionFieldArithmetic §§5.3–5.4; the Kummer isomorphism from SchemeAndStackFoundations §§2.11 and 3.6, with `μ_{ℓⁿ}` from EtaleCohomologyFoundations §F.0.3 and `AbelianTate` from AbelianSchemesAndArithmeticModuli A4.1; JacobianChallenge Layers D–E and SchemeAndStackFoundations §3.6 for Jacobians; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T1 through DWP.1 §§1.6–1.7.

## Layer 2: the Tate module and the endomorphism field

Tate's theorem over a finite field and its consequences are [*Abelian schemes and arithmetic
moduli, part II*](../AbelianSchemesAndArithmeticModuliPartII/README.md) (Part II below), consumed:
at `ℓ ≠ p`, `Hom(A, B) ⊗ ℤ_ℓ ≅ Hom_{G_K}(T_ℓ A, T_ℓ B)` (AS Tate, by Tate's isotropic image lemma F0.4
under the polarized finiteness that F0.1 and F0.8 establish over finite fields, and the split-prime
commutant AS Tate, which gives `dim_ℚ Hom⁰(A, B) = #{(i, j) | α_i = β_j}`, counted with multiplicity
over the root multisets of `P_A`, `P_B`); at `p`, `Hom(A, B) ⊗ ℤ_p ≅ Hom(C(B), C(A))` for the
contravariant Dieudonné modules with `F` and `V`, and its rational form identifying
`End⁰(A)^{op} ⊗ ℚ_p` with the endomorphism algebra of the isocrystal (AS Tate); and the
**isogeny criterion `IsIsogenous A B ↔ P_A = P_B`** (AS Tate). This layer keeps the Galois
representation those statements are about and the endomorphism field. Sources: Tate 1966 §§1–3;
Milne AV II §2.

### 2.1 The Galois representation on the Tate module

For `ℓ ≠ p`, `T_ℓ A = AbelianTate A ℓ = TateModule ℓ (A(K^{sep}))` is a free `ℤ_ℓ`-module of rank
`2g` with a continuous action of `G_K = Gal(K^{sep}/K) ≅ ℤ̂`, through its action on `A(K^{sep})`, in
which the arithmetic Frobenius acts as `AbelianTate.map π_A` (DWP.1 §1.1). Comparison with
algebraic-closure points: `TateModule.map` of the isomorphism `A(K^{sep}) ≃+ A(K̄)` of 1.2 and of its
inverse are mutually inverse (Tau Ceti `TateModule.map_comp`, `TateModule.map_id`), so they give a
`ℤ_ℓ`-linear isomorphism `T_ℓ A ≃ TateModule ℓ (A(K̄))` that commutes with `AbelianTate.map f` for
every `f : A ⟶ B` and carries the action of `σ` to that of `ι σ ι⁻¹`; the rank, A4.1's
`AbelianTate.modPow` and the `A(K̄)[ℓ^∞]` of 7.2 transfer along it. The Tate module of the rational
points is not this Galois module: `A(K)` is finite (1.2), and in a group killed by `ℓ^m` a compatible
family with `ℓ x_{n+1} = x_n` has `x_n = ℓ^m x_{n+m} = 0`, so `TateModule ℓ (A(K)) = 0` for every
`ℓ`; `A(K)` enters only as `ker(π_A − 1)` on `A(K^{sep})` (1.2) and through 7.2.
Milestones: the image of `G_K` in `GL(T_ℓ A)` is the closure of the subgroup
generated by `T_ℓ π_A`; a `ℤ_ℓ`-linear map `φ : T_ℓ A → T_ℓ B` is `G_K`-equivariant iff
`φ ∘ T_ℓ π_A = T_ℓ π_B ∘ φ`; so `Hom_{G_K}(T_ℓ A, T_ℓ B) = {φ | φ π_A = π_B φ}` and
`End_{G_K}(V_ℓ A)` is the commutant of `π_A` in `End_{ℚ_ℓ}(V_ℓ A)`; `π_A` acts semisimply on
`V_ℓ A` (A6.21), so `V_ℓ A` is a semisimple `ℚ_ℓ[π_A]`-module and `ℚ_ℓ[π_A] ⊆ End(V_ℓ A)` is a
product of fields; `charpoly (T_ℓ π_A) = P_A` (A6.11). Geometric Frobenius is `π_A⁻¹` on `V_ℓ A`
and never enters a statement below.
*Needs:* 1.2; AbelianSchemesAndArithmeticModuli §A4.1, AbelianSchemesAndArithmeticModuli §A6.11, AbelianSchemesAndArithmeticModuli §A6.21; DeligneWeightsAndPurity §1.1; Tau Ceti `TateModule`,
`TateModule.map_comp`, `TateModule.map_id`.

**Checks.**

- For π=1+2i, the matrix on the basis 1,2i is ((1,−4),(1,1)), of trace 2 and determinant 5.
- Its inverse has determinant 1/5, distinguishing geometric from arithmetic Frobenius.
- The zero-dimensional Tate module has rank 0 and characteristic polynomial 1.
- For E: y² = x³ + x over 𝔽₅ (trace 2, P = T²−2T+5), x³ + x = x(x² + 1) has the roots 0, 2, 3 in
  𝔽₅, so all of E[2](K^sep) ≅ (ℤ/2)² is rational and E(𝔽₅) ≅ (ℤ/2)², of order P(1) = 4. At level
  one the rational and the separable-closure 2-torsion coincide, yet TateModule 2 (E(𝔽₅)) = 0
  (2 kills E(𝔽₅), so every component `x_n = 2 x_(n+1)` vanishes) while T₂E ≅ ℤ₂² carries a Frobenius
  of trace 2 and determinant 5: the Tate module of the rational points is not the Galois module, and
  a definition compared only at level one would not separate them.

### 2.8 Homomorphisms after base change and the endomorphism field

For `L / K` finite of degree `r`: `Hom(A_L, B_L) ⊗ ℚ_ℓ ≅ Hom_{ℚ_ℓ[π^r]}(V_ℓ A, V_ℓ B)` (AS Tate over `L`, 1.1), so `dim_ℚ Hom⁰(A_L, B_L) = #{(i, j) | α_i^r = β_j^r}`;
`Hom(A_L, B_L) = Hom(A_{K^{sep}}, B_{K^{sep}})` once `r` is a multiple of every order of a root of
unity among the ratios
`α_i / β_j` (then the count stabilizes), and every homomorphism over `K^{sep}` is defined over a
finite extension (A6.7: `Hom` is finitely generated, and each generator is defined over a finite
extension, `Hom.baseChange` being injective). Equal ranks give equal groups because the inclusion
`Hom(A_L, B_L) ⊆ Hom(A_{K^{sep}}, B_{K^{sep}})` has saturated image: if `n φ` is defined over `L`
for some `n ≠ 0`, its model over `L` kills the finite flat `A_L[n]` (it does so after the
faithfully flat base change), so it is `n` times a homomorphism over `L` (A3.4, `p ∣ n` included),
whose base change is `φ` by torsion-freeness. The **endomorphism field** of `A` is the least
subextension `L ⊆ K^{sep}` with `End(A_L) = End(A_{K^{sep}})`; it exists and is `𝔽_{q^d}` for a
unique `d ≥ 1`, which Layer 5 identifies with the geometric extension degree of `P_A`
(CurvesOverFiniteFields 1.10). Layer 5
writes `End(A_{K̄})` for `End(A_{K^{sep}})`, the two being identified by 1.2.
*Needs:* 1.1, 1.2; AS Tate; AbelianSchemesAndArithmeticModuli §A3.4, AbelianSchemesAndArithmeticModuli §A6.7; Tau Ceti `Hom.baseChange`.

**Checks.**

- For P=T²−2T+5 the two roots never have a torsion ratio, so the endomorphism field degree is 1 and rational endomorphism dimension is 2.
- For P=T²−2T+2, the ratio is i: dimensions are 2 before degree 4 and 4 at degree 4.
- For the zero variety the Hom module is zero and the least endomorphism-field degree is 1.

### Examples

The trace-2 class over 𝔽₂ has endomorphism-field degree 4 and commutant dimensions 2 and 4.

### Dependencies

Layer 1; AS Tate; AbelianSchemesAndArithmeticModuli A3.4, A4.1 and A6.7; Tau Ceti `TateModule` with its functoriality.

## Layer 3: the endomorphism algebra of a simple abelian variety

Throughout, `A` is simple (A6.4), `D := End⁰(A)` is a division algebra (A6.4 `simpleEndDivision`),
`F := ℚ(π_A) ⊆ D`, and `m_A ∈ ℤ[T]` is the minimal polynomial of `π_A` over `ℚ` (monic, irreducible,
integral since `π_A` is integral). Consumed from Part II: `F` is the centre of `D`, `P_A = m_A^e`
with `e² = [D : F]` (the LMFDB `divalg_dim`) and **`2g = e · [F : ℚ]`** (F3.2's dimension formula,
with the commutant of AS Tate); and the local invariants of `D` in the pinned normalization:
`inv_v(D) = 0` at `v ∤ p∞` (AS Tate: `D ⊗_F F_v` is split),
`inv_v(D) = (ord_v π_A / ord_v q) · [F_v : ℚ_p] mod 1` at `v ∣ p` (F1.11), `inv_v(D) = 1/2` at real
`v` (F3.2). Hence `D` is determined
up to isomorphism by `π_A` (ClassFieldTheory Layer 10), `e` is the order of `[D]` in `Br F`, and
`e`, `g = e[F:ℚ]/2` and `P_A = m_A^e` are functions of `m_A` alone. The LMFDB's
`brauer_invariants` are the `inv_v(D)` at the `places` `v ∣ p` of `F` (reduced fractions in
`[0, 1)`), its `center` is `F`, its `divalg_dim` is `e²`. This layer keeps the real classes and the
display data. Sources: Tate 1966 Theorem 2; Milne AV II.2.9; Waterhouse–Milne 1971 §2; Waterhouse
1969 Chapter 2.

### 3.3 Real Weil numbers: the three exceptional classes

`F` has a real place only when some root of `m_A` is real, i.e. `π_A = ±√q` under that place, so
`F = ℚ` (`q` a square) or `F = ℚ(√p)` (`q = p^a`, `a` odd) and `m_A ∈ {T − √q, T + √q, T² − q}`. If
`q` is a square, `m_A = T ∓ √q`, `F = ℚ`, `D` is the quaternion algebra over
`ℚ` ramified exactly at `p` and `∞`, `e = 2`, `g = 1`, `P_A = (T ∓ √q)²`: the supersingular elliptic
curves over `K` with trace `±2√q` (Waterhouse 1969 Theorem 4.1(2)). If `q` is not a square,
`m_A = T² − q`, `F = ℚ(√p)`, `D` is the quaternion algebra over `F` ramified exactly at the two
real places (the invariant above `p` is `(1/2) · 2 = 0`, and `e = 1` would give `P_A = T² − q` with
constant term `−q ≠ q^g`), `e = 2`, `g = 2`, `P_A = (T² − q)²`: a simple supersingular abelian
surface with `End⁰ ⊗ ℝ ≅ ℍ × ℍ`, geometrically isogenous to the square of a supersingular elliptic
curve (5.3 below makes this precise). Every other simple `A` has `F` a CM field (totally imaginary
quadratic over the totally real `ℚ(π_A + V_A)`), as CurvesOverFiniteFields 1.8
(`isCMField_weilNumberField`) proves on the polynomial side, with its 1.5 for the real-rooted
irreducibles; the Rosati involution restricts to complex conjugation of `F`.
*Needs:* 1.3; Part II F1.11, F3.2; AbelianSchemesAndArithmeticModuli §A6.14; CurvesOverFiniteFields §§1.5, 1.8.

**Checks.**

- At q=4, π=2 has centre ℚ, index 2, dimension 1 and polynomial (T−2)².
- At q=2, π=√2 has centre ℚ(√2), index 2 and dimension 2; the invariant above 2 is (1/2)·2=0 modulo 1.
- For π=1+2i over 𝔽₅, the centre is imaginary quadratic, the index is 1, and the dimension is 1.

### 3.4 The endomorphism algebra of an arbitrary `A`, and the display data

For `A ~ ∏ A_i^{n_i}` (A6.5), `End⁰(A) ≅ ∏ M_{n_i}(D_i)` with `D_i = End⁰(A_i)` (A6.5, A6.8, 1.7),
its centre is `∏ F_i`, and `dim_ℚ End⁰(A) = ∑ n_i² e_i² [F_i : ℚ]`, which agrees with the
coincidence count of AS Tate. For a finite extension `L / K`, `End⁰(A_L)` is the same product
for the decomposition of `A_L` (whose factors are read off `P_{A,r}` by Honda–Tate over `L`,
Part II F3.2), and for `L` containing the endomorphism field (2.8) it is `End⁰(A_{K̄})`. The LMFDB's
endomorphism algebra tables record, for each `L = 𝔽_{q^r}` with `r ∣ d`, the list of pairs
`(F_i, D_i)` with `divalg_dim = e_i²`, `center = F_i` and the `inv_v` at `v ∣ p`; Part II F1.11 and
F3.2 compute every entry.
*Needs:* 1.7, 2.8; AS Tate, F1.11, F3.2; AbelianSchemesAndArithmeticModuli §A6.5, AbelianSchemesAndArithmeticModuli §A6.8.

**Checks.**

- For an ordinary elliptic E with End⁰(E)=F imaginary quadratic, End⁰(E²)=M₂(F) has rational dimension 8.
- For scalar π=2 over 𝔽₄, the quaternion algebra has rational dimension 4 and centre dimension 1.
- The zero variety gives the empty product and rational endomorphism dimension 0.

### Examples

The real class π=√2 has centre degree 2, division-algebra index 2 and dimension 2.

### Dependencies

Layers 1–2; Part II F1.11 and F3.2; ClassFieldTheory Layers 5 and 10; QuadraticFormInvariants §7B.

## Layer 4: Honda–Tate, and Waterhouse's elliptic list

Honda–Tate is Part II F3.2, consumed, with `q`-Weil numbers as in F0.3 (algebraic integers all of
whose conjugates have absolute value `√q`; CurvesOverFiniteFields 1.1's predicate on their
minimal polynomials), existence from F3.1a–F3.1c (CM types with prescribed slopes, their
realization, effectivity of a power by CM reduction) and the Weil-restriction descent
`P_{Res B}(T) = P_B(T^N)` of F3.1d: `A ↦ w(A)`, the conjugacy class of the roots of `m_A`, is a
bijection from simple isogeny classes over `K` to conjugacy classes of `q`-Weil numbers,
equivalently to monic irreducible Weil `q`-polynomials (CurvesOverFiniteFields 1.1, 1.9).
Throughout this roadmap, for a monic irreducible Weil `q`-polynomial `m`, `e(m)` is the index of the
division algebra F3.2 attaches to the class of its roots (the order of the Brauer class with the
invariants of Layer 3, a function of `m` and `q`) and `g(m) := e(m) · deg m / 2`, so the simple
class with `m_A = m` has `P_A = m^{e(m)}` and dimension `g(m)`. With A6.5 and F0.2
(`P_{A×B} = P_A P_B`), F3.2 says which polynomials occur: a monic `P ∈ ℤ[T]` is the characteristic
polynomial of an abelian variety over `K` iff `P = ∏_i m_i^{e(m_i) n_i}` with the `m_i` distinct
monic irreducible Weil `q`-polynomials and `n_i ≥ 1`, and then `A ~ ∏ A_i^{n_i}` with
`w(A_i) = [m_i]`; `A ↦ P_A` is a bijection from isogeny classes of dimension `g` over `K` to the set
of such `P` of degree `2g`, which is finite (CurvesOverFiniteFields 1.3). The LMFDB knowl
`av.fq.honda_tate` is this statement with Waterhouse 1969 Chapter 2 as its source. This layer keeps
the elliptic case.

### 4.6 Elliptic curves: Waterhouse's list

The acceptance theorem is `waterhouse` on the native `WeierstrassCurve` and `frobeniusTrace` carriers.

For `g = 1`, Honda–Tate (Part II F3.2) reads: the isogeny classes of elliptic curves over `K`
correspond to the integers `a` with `|a| ≤ 2√q` such that one of: `p ∤ a`; `a_0` even (where
`q = p^{a_0}`) and `a = ±2√q`; `a_0` even, `p ≢ 1 mod 3`, `a = ±√q`; `a_0` odd,
`p ∈ {2, 3}`, `a = ±p^{(a_0+1)/2}`; `a_0` odd or (`a_0` even and `p ≢ 1 mod 4`), `a = 0`
(Waterhouse 1969 Theorem 4.1). The proof is the reading of F3.2 in the Layer 4 introduction with
`P = T² − aT + q`: when `P` is irreducible with `F = ℚ(π)` imaginary quadratic one needs
`e(P) = 1`, i.e. the `p`-adic invariants of F1.11 integral, which is the case analysis; when `P` has
a real root one is in 3.3. The first family is the ordinary curves, the rest supersingular (6.3).
*Needs:* 3.3; Part II F1.11, F3.2; EllipticCurves Layer 3.

**Checks.**

- At q=2 the five cases admit exactly −2,−1,0,1,2.
- At q=49 trace 7 obeys Hasse but fails the exceptional condition because 7≡1 modulo 3; traces ±14 are admitted.
- At q=3 traces ±3 satisfy the odd-exponent exceptional case, and trace 0 is also admitted.

### Examples

Over 𝔽₄₉ the trace 7 is excluded while ±14 occur.

### Dependencies

Layer 3; Part II F3.2; native Weierstrass point counts; CurvesOverFiniteFields §§1.1, 1.3, 1.9.

## Layer 5: decomposition, geometric data and twists

The data of the LMFDB's "Decomposition", "Base change" and "Twists" boxes: every item is a
function of `P_A` through Honda–Tate, and each milestone proves the identification of the
polynomial-level reading (CurvesOverFiniteFields Layer 1) with the statement about `A`.
Sources: Milne AV II §2; Waterhouse 1969 Chapter 2; the LMFDB knowls `av.fq.number_field`,
`av.fq.galois_group`, `ag.primitive`, `ag.base_change`.

### 5.1 Simple factors and multiplicities

`simpleFactors A : Multiset (Quotient isogenyClassSetoid)` is the multiset of isogeny classes of
simple factors of `A` with multiplicity (A6.5 gives the decomposition and its uniqueness; 1.7 makes
the classes well defined). Milestones: `A ~ ∏_{[A_i] ∈ simpleFactors A} A_i` (as a product over the
multiset, A6.5 with Tau Ceti `prod`); `P_A = ∏ P_{A_i}` over the multiset (1.8 and Part II F0.2,
AS Tate applied to the product) and conversely **the multiset is read off `P_A`**: `simpleFactors A` is
the image under `[m] ↦` the class with `m_A = m` (Part II F3.2) of the multiset
`∑ (e(m_i) n_i / e(m_i)) [m_i]`, i.e. each monic irreducible factor `m_i` of multiplicity `k_i` in
`P_A` contributes `k_i / e(m_i)` copies (Layer 4: `e(m_i) ∣ k_i`).
`IsSimple A ↔ P_A` is isotypic with exponent `e(m)` (A6.4; isotypy, `(P_A)_ℚ = m^e` with `m`
irreducible and `e ≥ 1`, is CurvesOverFiniteFields 1.9, and isotypy alone is `A ~ A_1^{n}`); `is_squarefree`, as pinned, is `∀ n_i = 1`, i.e.
`simpleFactors A` has no repeated element, equivalently every irreducible factor `m_i` of `P_A` has
multiplicity exactly `e(m_i)`, equivalently `End⁰(A)` has no matrix factor (3.4); the stronger
`Squarefree P_A` (all `n_i = e_i = 1`) is equivalent to `End⁰(A)` commutative and is the
hypothesis of Layers 8–9, not an LMFDB column; the LMFDB `simple_distinct` is the support of
`simpleFactors A` and `simple_multiplicities` its multiplicities. `dim A = ∑ n_i g_i`. For products:
`simpleFactors (A × B) = simpleFactors A + simpleFactors B`; for the dual:
`simpleFactors A^∨ = simpleFactors A` (`P_{A^∨} = P_A`, 1.1).
*Needs:* 1.1, 1.7, 1.8; Part II F0.2, F3.2, AS Tate; AbelianSchemesAndArithmeticModuli §A6.4, AbelianSchemesAndArithmeticModuli §A6.5; CurvesOverFiniteFields §1.9.

**Checks.**

- For an ordinary E, P_E² has Honda exponent 1 and simple multiplicity 2, so E² is not squarefree as a class.
- At q=2, (T²−2)² has Honda exponent 2 and simple multiplicity 1, hence is simple although its polynomial is not squarefree.
- P=1 has no factors and dimension 0, so it is not simple.

### 5.2 Decomposition after base change

For `L / K` of degree `r`: `P_{A_L} = P_{A,r}` (1.4), so `simpleFactors (A.baseChange L)` is read
off `weilPower P_A r` by 5.1 over `L`. Milestones: the simple factors of `A_L` are factors of base
changes of simple factors of `A`; a simple `A` stays simple over `L` iff `P_{A,r} = m'^{e(m')}`
with `m'` irreducible (5.1 over `L`), and otherwise `P_{A,r} = m'^{k}` with `e(m') ∣ k` and
`A_L ~ B^{k / e(m')}` for the simple `B / L` with `m_B = m'` (Milne II §2: the roots `α_i^r`
coincide exactly when `α_i / α_j` is an `r`-th root of unity, which is what creates multiplicity). The surface `(T² − q)²` of 3.3 has
`P_{A,2} = (T − q)⁴`, so `A_{𝔽_{q²}} ~ E²` for the supersingular curve `E / 𝔽_{q²}` with
`π_E = q` (Part II F3.2 over `𝔽_{q²}`: `e(T − q) = 2`), which is the precise form of "geometrically isogenous
to the square of a supersingular elliptic curve" promised in 3.3.
*Needs:* 1.4, 3.3, 5.1; Part II F3.2; CurvesOverFiniteFields §1.10.

**Checks.**

- At q=2, T²−2T+2 becomes (T+4)² at degree 4; exponent 2 divided by Honda exponent 2 leaves one simple elliptic factor.
- For (T²−2)² over 𝔽₂, degree 2 gives (T−2)⁴ and multiplicity 4/2=2.
- For P=1 every extension still has the empty decomposition.

### 5.3 Geometric simplicity and geometric squarefreeness

`IsGeometricallySimple A := IsSimple (A.baseChange (AlgebraicClosure K))` (pinned). Milestones:
every abelian subvariety of `A_{K̄}` is defined over a finite extension (A6.7 for its inclusion
morphism, as in 2.8), so **`IsGeometricallySimple A ↔ ∀ r ≥ 1, IsSimple (A.baseChange 𝔽_{q^r})`**;
the decomposition of `A_L` stabilizes once `L` contains the endomorphism field (2.8:
`End⁰(A_L) = End⁰(A_{K̄})`, and the number of simple factors with multiplicity is read off the
centre and the
`n_i` of 3.4), so it suffices to test `r = d`, the geometric extension degree (5.4):
`IsGeometricallySimple A ↔ IsSimple (A.baseChange 𝔽_{q^d})`, which by 5.1 is a condition on
`weilPower P_A d`. Consequences: if `P_A` is geometrically irreducible in the sense of CurvesOverFiniteFields 1.10
(every `weilPower P_A r`, `r ≥ 1`, irreducible over `ℚ`) then `IsGeometricallySimple A` (all
`P_{A,r}` irreducible, so all `A_{𝔽_{q^r}}` simple), with the converse when
`e(m_d) = 1` for the irreducible `m_d` with `P_{A,d} = m_d^{e(m_d)}`; a geometrically simple `A` is
simple; the surface of 3.3 and every supersingular `A` of dimension `≥ 2` is not geometrically
simple (6.3). `is_geometrically_squarefree` is `is_squarefree` for `A.baseChange 𝔽_{q^d}` (5.1 over
`𝔽_{q^d}`: `simpleFactors (A_{𝔽_{q^d}})` has no repeated element, equivalently every irreducible
factor of `P_{A,d}` occurs to exactly its exponent `e` over `𝔽_{q^d}`), knowl
`av.geometrically_squarefree`; it is stable under further extension (the decomposition has
stabilized), fails for every supersingular `A` of dimension `≥ 2` (`A_{𝔽_{q^r}} ~ E^g`, 6.3) and for
`2.2.a_ae` (`A_{𝔽_4} ~ E²`, 5.2) although both are `is_squarefree`.
*Needs:* 2.8, 3.4, 5.1, 5.2; AbelianSchemesAndArithmeticModuli §A6.4, AbelianSchemesAndArithmeticModuli §A6.7; CurvesOverFiniteFields §1.10.

**Checks.**

- Every elliptic curve stays dimension 1 and is geometrically simple, including T²−2T+2 over 𝔽₂.
- The simple surface (T²−2)² becomes E² over 𝔽₄ and is not geometrically simple.
- The zero variety remains nonsimple after every extension.

### 5.4 The endomorphism field and the geometric extension degree

**API.**

- The least endomorphism-field degree is positive.
- An extension contains all geometric endomorphisms exactly when its degree is divisible by that least degree.
- The degree is unchanged by isogeny, but can change under twists.

With `d` the geometric extension degree of `P_A` (CurvesOverFiniteFields 1.10; the least `r ≥ 1`
such that `(α_i/α_j)^r = 1` for every ratio of roots that is a root of unity): **the endomorphism field
of 2.8 is `𝔽_{q^d}`**. Proof: by 2.8, `dim_ℚ End⁰(A_{𝔽_{q^r}}) = #{(i, j) | α_i^r = α_j^r}`, which is
nondecreasing in divisibility of `r`, maximal exactly when every root-of-unity ratio is killed by
`r`, and `End(A_L) = End(A_{K̄})` iff this dimension is maximal (`End(A_L) ⊆ End(A_{K̄})` is an
inclusion of finite free `ℤ`-modules, A6.7, with saturated image by the argument of 2.8 through
A3.4, which uses the finite flat kernel `A_L[n]` and so covers `p ∣ n`; so the inclusion is an
equality iff the two ranks agree). Hence `geometric_extension_degree = d`,
`d = 1` iff `End A = End A_{K̄}`, `d ∣ r` iff `End(A_{𝔽_{q^r}}) = End(A_{K̄})`, and the LMFDB's
`endo_extensions` table lists `End⁰(A_{𝔽_{q^r}})` for `r ∣ d` (3.4). Bound: `d` divides the
exponent of the group generated by the root-of-unity ratios, which lie in a number field of degree
`≤ (2g)!`, so `d ≤ ` the largest order of a root of unity in such a field (CurvesOverFiniteFields
1.10: the lcm is over finitely many torsion ratios, so `d` is finite).
*Needs:* 1.2, 2.8, 3.4; AbelianSchemesAndArithmeticModuli §A3.4, AbelianSchemesAndArithmeticModuli §A6.7; CurvesOverFiniteFields §1.10.

**Checks.**

- The torsion ratio −1 for T²+2 gives degree 2.
- The ratio i for T²−2T+2 gives degree 4.
- For a scalar Frobenius, all ratios are 1, so the degree is 1 even though the polynomial has repeated roots.

### 5.5 Primitivity and base-change models

`IsPrimitiveClass A := ∀ (K₀ : Subfield K), K₀ ≠ ⊤ → ∀ B : AbelianVariety K₀, ¬ IsIsogenous (B.baseChange K) A`
(the isogeny class is not a base change from a proper subfield;
knowl `ag.primitive` at the level of isogeny classes, the LMFDB's `is_primitive`). Milestones: with
`q = q₀^r`, `r ≥ 2`, `B / 𝔽_{q₀}` has `P_{B_K} = weilPower P_B r` (1.4), so
**`IsPrimitiveClass A ↔ ∀ r ≥ 2, ∀ q₀, q₀^r = q → ∀ Q ∈ weilRoots r P_A, Q is not the characteristic polynomial of an abelian variety over 𝔽_{q₀} (Part II F3.2)`**,
where `weilRoots r P_A` (the monic `Q` with `weilPower Q r = P_A`) is finite (CurvesOverFiniteFields
1.10, `weilRoots_finite`). The
**base-change models** of `A` are the pairs `(q₀, [B])` with
`q₀^r = q`, `r ≥ 2` and `P_B ∈ weilRoots r P_A`, finitely many (AS Tate over `𝔽_{q₀}`); `primitiveModels A` is the
set of those with `IsPrimitiveClass B`, the LMFDB's `primitive_models`, nonempty iff
`¬ IsPrimitiveClass A` (a model over the least subfield from which `A` descends is primitive, base
change being transitive). The purely polynomial condition "`weilRoots r P_A` contains no `q₀`-Weil
polynomial for any `r ≥ 2`" implies `IsPrimitiveClass A` and is *strictly* stronger: `1.4.ae`
(`P = (T − 2)²` over `𝔽_4`) is primitive as an isogeny class (an elliptic curve over `𝔽_2` with
trace `a` has `P_{E,2} = T² − (a² − 4)T + 4`, and `a² − 4 = 4` has no integer solution) but
`T² − 2 ∈ weilRoots 2 ((T − 2)²)` is a `2`-Weil polynomial that is not a `P_B` (Part II F3.2:
`e(T² − 2) = 2`). Realizability is Honda–Tate, which is why the column is a statement about isogeny
classes and lives here.
*Needs:* 1.4; Part II F3.2, AS Tate; CurvesOverFiniteFields §1.10.

**Checks.**

- A class over the prime field 𝔽₂ is primitive because there is no smaller finite subfield.
- The scalar elliptic class (T−2)² over 𝔽₄ is primitive: its polynomial root T²−2 over 𝔽₂ is not an elliptic class.
- The square (T²−2)² over 𝔽₂ is realized as a surface, so polynomial degree alone cannot identify a base-change model of that elliptic class.

### 5.6 Twists

**API.**

- Twist equivalence is reflexive, symmetric and transitive.
- The degrees `r` at which `A_{𝔽_{q^r}}` and `B_{𝔽_{q^r}}` are isogenous are closed under
  multiplication by positive integers; the least of them, the twist degree, divides the lcm of the
  orders of the root-of-unity ratios `α_i / β_j`, but need not divide every such degree.
- Twist classes are finite at fixed dimension and field.

At the level of isogeny classes (pinned):
`IsTwistClass A B := ∃ r ≥ 1, IsIsogenous (A.baseChange 𝔽_{q^r}) (B.baseChange 𝔽_{q^r})`, and the
**twist degree** `twistDegree A B` is the least such `r`.
Milestones: `IsTwistClass A B ↔ ∃ r ≥ 1, P_A` and `P_B` are polynomial twists at exponent `r`
(AS Tate over `𝔽_{q^r}`, 1.4; the relation `weilPower P_A r = weilPower P_B r` of
CurvesOverFiniteFields 1.10) and `twistDegree A B` is the polynomial twist degree of `(P_A, P_B)`
there; it is an equivalence relation; the twist class of `A` is finite (the polynomial twist class
of `P_A` is, CurvesOverFiniteFields 1.10, and AS Tate) and its members are the classes
`B` with `P_B` in the polynomial twist class of `P_A` — not every member of that polynomial class is
a `P_B` (`T² − 2` lies in the class of `P_{1.2.a} = T² + 2` with `r = 4`, and no abelian variety
over `𝔽_2` has it, Part II F3.2), so membership is decided by Part II F3.2; `twists A` is the set of
classes `B ≠ A` with
`IsTwistClass A B`, `twistCount A := Nat.card (twists A) + 1` the size of the twist class with `A`
counted (the LMFDB's `twist_count`: `1.4.ae` has the four twists `1.4.a`, `1.4.ac`, `1.4.c`, `1.4.e`
and `twist_count = 5`; `2.2.ad_f` has three and `twist_count = 4`) and
`maxTwistDegree A := sSup {twistDegree A B | B ∈ twists A}` (the LMFDB's `max_twist_degree`; `0`
for a class without twists); the set of degrees `r` with
`IsIsogenous (A.baseChange 𝔽_{q^r}) (B.baseChange 𝔽_{q^r})` is the union, over the bijections `σ`
of the root multisets with every `α_i / β_{σ(i)}` a root of unity, of the multiples of the lcm
`L_σ` of the orders of those ratios (AS Tate over `𝔽_{q^r}` and 1.4: the Weil powers agree at `r`
iff some such `σ` has `α_i^r = β_{σ(i)}^r` for all `i`), so it is closed under multiplication by
positive integers and its least element `min_σ L_σ` divides the lcm of the orders of all
root-of-unity ratios `α_i / β_j`, but it need not be the set of multiples of the twist degree
(Checks); `A_{K̄} ≅ B_{K̄}` implies `IsTwistClass A B` (an isomorphism over `K̄` is defined
over a finite extension, A6.7, and is an isogeny there), so a twist in the sense of knowl `av.twist`
lies in the twist class; the quadratic twist of A6.34 has `P_{A'}(T) = P_A(−T)` and is a twist of
degree `≤ 2`; `IsTwistClass A B` implies equal dimension and
equal `p`-rank, slopes and angle rank of `P_A` and `P_B` (6.4 and 6.5: all three are determined by
`P_{A,r}` for one `r`, CurvesOverFiniteFields §§1.6, 1.7, 1.10). Example: over `𝔽_2` the three supersingular classes `1.2.a`, `1.2.ac`,
`1.2.c` form one twist class with `max_twist_degree = 8` (`(i√2)^8 = (1 + i)^8 = 16`, and no smaller
power works), while the ordinary classes `1.2.ab`, `1.2.b` form a class of degree `2`.
*Needs:* 1.4, 5.4; Part II F3.2, AS Tate; AbelianSchemesAndArithmeticModuli §A6.7, AbelianSchemesAndArithmeticModuli §A6.34; CurvesOverFiniteFields §§1.6, 1.7, 1.10.

**Checks.**

- At q=2, T²+2 and T²−2T+2 have common eighth power (T−16)² and least twist degree 8.
- Their geometric extension degrees are 2 and 4, so this degree is not twist-invariant.
- Both have dimension 1, slopes {1/2,1/2}, p-rank 0 and angle rank 0, as the retained invariants require.
- (negative control) At q=3 the classes `1.3.ad` (T²−3T+3) and `1.3.d` (T²+3T+3), both in
  Waterhouse's case a=±3 (4.6), have equal Weil powers at r=2 (T²−3T+9) and at r=3 (T²+27) but not
  at r=1: the realizing degrees are the r with 2∣r or 3∣r, the twist degree is 2, and 2∤3, so a
  rule "realizing degrees are the multiples of the twist degree" is false; 2 divides the lcm 6 of
  the ratio orders (−1 of order 2, −e^(iπ/3) of order 3).

### 5.7 The number field and the Galois group of a class

For `A` with `P_A` irreducible (hence simple with `e = 1`): `F = ℚ(π_A) ≃ weilNumberField P_A`
(CurvesOverFiniteFields 1.8) as `ℚ`-algebras carrying `π_A` to the root, of degree `2g`; it is a
CM field with maximal real subfield `ℚ(π_A + V_A) ≃ AdjoinRoot h_{P_A}` (3.3; CurvesOverFiniteFields
1.8): the real classes of 3.3 have `P_A = (T ∓ √q)²` or `(T² − q)²`, never irreducible, so no real
`F` occurs under this hypothesis; `galois_group := Polynomial.Gal (P_A)_ℚ`, the Galois
group of the splitting field (the Weil-polynomial Galois group of CurvesOverFiniteFields 1.8), with
its action on the `2g` roots (knowl `av.fq.galois_group`). For
reducible `P_A` the LMFDB's `number_fields` and `galois_groups` are the lists over the distinct
irreducible factors `m_i`; each `ℚ[T]/(m_i)` is the centre `F_i` of the corresponding factor of
`End⁰(A)` (3.4), which is the content of attaching them to `A`. The class-number, discriminant and
signature of `F` are those of Mathlib's `NumberField` structure on `weilNumberField`; the LMFDB
labels of the fields are not a target.
*Needs:* 3.3, 3.4; Part II F3.2; CurvesOverFiniteFields §1.8.

**Checks.**

- For T²−2T+5 the field is ℚ(i), of degree 2, with Galois group of order 2 and real subfield ℚ.
- For `2.2.ad_f` (P=T⁴−3T³+5T²−6T+4, irreducible) the real Weil polynomial is x²−3x+1, of
  discriminant 5, and π²−xπ+2=0 has discriminant x²−8=−3((√5−1)/2)² at x=(3+√5)/2, so
  F=ℚ(√5, √−3), a CM field of degree 4=2g with Galois group C₂×C₂ and maximal real subfield ℚ(√5).
- (negative control) T²−2 over 𝔽₂ is irreducible but is not a P_A (3.3: e(T²−2)=2); the real class
  `2.2.a_ae` has P_A=(T²−2)², which is not irreducible, so the real field ℚ(√2) never meets the
  hypothesis of this milestone.

### Examples

The pair T²+2 and T²−2T+2 has twist degree 8 and distinct endomorphism-field degrees 2 and 4.

### Dependencies

Layers 1–4; AS Tate; AbelianSchemesAndArithmeticModuli A3.4, A6.5, A6.7 and A6.34; CurvesOverFiniteFields §§1.6–1.10.

## Layer 6: `p`-rank, Newton polygon, ordinary and supersingular, angle rank

The geometric invariants at `p`, each defined on `A` and then identified with the polynomial
invariant of `P_A` from CurvesOverFiniteFields §§1.6–1.7. Sources: Milne AV I §7 (`A[p]`),
Waterhouse 1969 Chapter 1 (Dieudonné modules and slopes), Waterhouse–Milne 1971 §2; the LMFDB
knowls `av.fq.p_rank`, `av.fq.ordinary`, `av.fq.supersingular`, `av.fq.newton_elevation`,
`av.fq.angle_rank`.

### 6.1 The `p`-rank of `A`

`pRank A := Module.finrank (ZMod p) (A[p](AlgebraicClosure K))` (pinned; knowl `av.fq.p_rank`).
Milestones: `A[p](K̄)` is a finite elementary abelian `p`-group (A4.5: `A[p]` is a finite flat
group scheme of order `p^{2g}`, and its `K̄`-points form the group of its étale part), so
`0 ≤ pRank A ≤ g`, with the bound `≤ g` from the connected–étale sequence of `A[p]` and the
Cartier duality `A[p]^∨ ≅ A^∨[p]` (A4.5; A3.5 applied to `[p]`: the kernel of the dual isogeny is the Cartier dual of the kernel): the étale part has order at most `p^g`
because the connected part of `A[p]` has order at least `p^g` (its Lie algebra is that of `A`,
of dimension `g`); equality `pRank A = g` is
`IsOrdinary A` (pinned). `pRank` is invariant under base change (`A[p](K̄)` does not see `L`),
additive on products, and an isogeny invariant (an isogeny of degree prime to `p` induces an
isomorphism on `A[p^∞]`; one of degree a power of `p` preserves the étale height, A4.5), and
`pRank A^∨ = pRank A` (Cartier duality). For `g = 1` it is `0` or `1`, and
`pRank E = 0 ↔ IsSupersingular p E` in the sense of [EllipticCurves](../EllipticCurves/README.md)
Layer 3. That roadmap states the predicate on `E[p](K^{sep})`, while the pinned
`WeierstrassCurve.IsSupersingular` is stated on `E[p](AlgebraicClosure K)` (its file records that
over an imperfect field the two differ); over the finite `K` here they agree by 1.2.
*Needs:* 1.2; AbelianSchemesAndArithmeticModuli §A3.5, AbelianSchemesAndArithmeticModuli §A4.5; JacobianChallenge Layer E (duals); EllipticCurves Layer 3.

**Checks.**

- An ordinary elliptic curve over 𝔽₅ has five geometric 5-torsion points and p-rank 1.
- A supersingular elliptic curve over 𝔽₂ has one geometric 2-torsion point and p-rank 0, although its group scheme has rank 4.
- The zero variety has one torsion point and p-rank 0, not 1.

### 6.2 The Newton polygon of `A` and the slope comparison

The Newton polygon of `A` is the polygon of `P_A` at `p` (pinned; CurvesOverFiniteFields 1.6),
with slope multiset `slopes A := slopes P_A`, `2g` rationals in `[0, 1]`, symmetric under
`s ↦ 1 − s` (1.3, CurvesOverFiniteFields 1.6). **Comparison:** the slopes of `P_A` are the slopes of the `F`-isocrystal `M(A) ⊗ L` of
`A[p^∞]` (A4.5; `FiniteFlatGroupsAndIntegralPadicHodgeTheory` R07.2.15–R07.2.16 for the slope
decomposition over `K̄` and its descent to `K`), because `π_A = F^a` acts on the isocrystal with
characteristic polynomial `P_A` (Part II F1.3 and F1.5: `End⁰(A)^{op} ⊗ ℚ_p` is the endomorphism algebra of the isocrystal, which identifies the Frobenius) and the
slopes of an isocrystal over a finite field are the `q`-normalized valuations of the eigenvalues of
its linear Frobenius (CrystallineCohomology §CR.4.7, *Slope decomposition on the existing isocrystal
carrier*: over `𝔽_{p^a}` the slopes are `v_p` of the eigenvalues of the linear `F^a`, divided by
`a`; R07.2.16 defines the slopes of a Dieudonné module over a perfect field through the
Dieudonné–Manin decomposition after base change to `K̄`).
Consequences: **`pRank A` = multiplicity of the slope `0`** (the
étale part of `A[p^∞]` is the slope-`0` part of the isocrystal, A4.5, and its height is the
`p`-rank by 6.1), which is CurvesOverFiniteFields 1.6's `pRank p P_A`, and the elementary
criterion `IsOrdinary A ↔ p ∤ coeff g P_A` (its `isOrdinary_iff_not_dvd_coeff`); `p_rank_deficit := g − pRank A` (the LMFDB
`p_corank`). Isogenous varieties have the same polygon (1.8), and
`slopes (A × B) = slopes A + slopes B` (CurvesOverFiniteFields 1.6, polygon of a product).
*Needs:* 1.3, 1.8, 6.1; Part II F1.3 and F1.5; AbelianSchemesAndArithmeticModuli §A4.5; `FiniteFlatGroupsAndIntegralPadicHodgeTheory` R07.2.15,
R07.2.16; CrystallineCohomology §CR.4.7 (*Slope decomposition on the existing isocrystal carrier*);
CurvesOverFiniteFields §1.6.

**Checks.**

- T²−2T+5 has slopes 0,1, so its p-rank is 1 and 5 does not divide its middle coefficient.
- T²+4 over 𝔽₄ has slopes 1/2,1/2 after dividing v₂ by 2; the unnormalized values are 1,1.
- For P=1 the slope list is empty and p-rank 0.

### 6.3 Ordinary, supersingular, almost ordinary; the supersingular structure theorem

`IsOrdinary A := pRank A = g`; `IsSupersingular A := ∀ s ∈ slopes A, s = 1/2` (equivalently, `P_A`
being Weil, CurvesOverFiniteFields 1.6's coefficient predicate `IsSupersingular q P_A`; the pinned
`WeierstrassCurve.IsSupersingular` is the `g = 1` case, 6.1; knowl `av.fq.supersingular`);
`IsAlmostOrdinary A := pRank A + 1 = g`; `newtonElevation A` the elevation of `P_A` defined in
CurvesOverFiniteFields 1.6, with `elevation = 0 ↔ IsOrdinary A`,
`elevation = 1 ↔ IsAlmostOrdinary A`, and the supersingular value `(g+1)²/4` (odd `g`) or `g(g+2)/4`
(even `g`)
(CurvesOverFiniteFields 1.6). **Structure theorem:**
`IsSupersingular A ↔ ∃ r ≥ 1, ∃ E : AbelianVariety 𝔽_{q^r}, dim E = 1 ∧ IsSupersingular E ∧ IsIsogenous (A.baseChange 𝔽_{q^r}) (E^g)`
(Oort's characterization;
Waterhouse–Milne 1971 §2). `←`: slopes are base-change and isogeny invariants and `slopes (E^g)` is
`{1/2}^{2g}` for supersingular `E` (6.1, 6.2 for `g = 1`: `pRank E = 0` means no slope `0`, so both
slopes are `1/2`). `→`: all slopes `1/2` makes every `α_i / √q` a root of unity (CurvesOverFiniteFields 1.7,
Kronecker), so for `r` the lcm of their orders `α_i^r = q^{r/2}` with `r` even,
`P_{A,r} = (T − q^{r/2})^{2g}`, and Part II F3.2 over `𝔽_{q^r}` gives `A_{𝔽_{q^r}} ~ E^g` with `E`
the class of `T − q^{r/2}` (3.3: `e = 2`, `g(E) = 1`, supersingular with trace `2 q^{r/2}`).
Corollaries:
`IsSupersingular A → pRank A = 0`; for `g ≤ 2` the converse (a slope `0` is absent, and by the
comparison of 6.2 a slope `s/t` in lowest terms occurs in the isocrystal of `A_{K̄}` with
multiplicity divisible by `t` (Dieudonné–Manin, A4.5), so a symmetric multiset of `≤ 4` slopes in
`(0, 1)` is all `1/2`; the polynomial polygon alone does not force this, its break points lying in
`(1/r)ℤ` for `q = p^r` rather than in `ℤ`, CurvesOverFiniteFields 1.6); `IsSupersingular A ↔ angleRank A = 0` (6.5); supersingularity is preserved by
isogeny, base change, products, duals, and inherited by abelian subvarieties and quotients
(CurvesOverFiniteFields 1.6: slopes of factors). For `g = 1` the three predicates `IsSupersingular E` (this
layer), EllipticCurves' `E[p](K̄) = 0`, and `p ∣ frobeniusTrace` coincide (6.1, 1.6; the trace criterion of EllipticCurves
Layer 3).
*Needs:* 1.6, 3.3, 6.1, 6.2; Part II F3.2; AbelianSchemesAndArithmeticModuli §A4.5; CurvesOverFiniteFields §§1.6, 1.7; EllipticCurves Layer 3.

**Checks.**

- For T²−2T+5 the elevation is 0 and the elliptic curve is ordinary.
- For T²+2 the elevation is 1 and p-rank 0, so the elliptic curve is supersingular and almost ordinary under the stated elevation convention.
- For (T²−2)² the elevation is 2 and p-rank 0; it is supersingular but not almost ordinary.

### 6.4 Invariance

The `p`-rank, slopes, elevation and the three predicates are invariants of the isogeny class (6.2),
of base change (`slopes (A_L) = slopes A` as multisets: the roots `α_i^r` have `q^r`-normalized
valuation equal to the `q`-normalized valuation of `α_i`; `aroots_weilPower` of
CurvesOverFiniteFields 1.10 for the roots of `P_{A_L} = weilPower P_A r`), of the
twist class (5.6) and of the dual; `pRank (A × B) = pRank A + pRank B`;
`IsOrdinary (A × B) ↔ IsOrdinary A ∧ IsOrdinary B`; the `p`-rank of a Jacobian is the `p`-rank of
the curve's
function field in the sense of CurvesOverFiniteFields 1.6 (`pRank p P_F`, 1.5). The LMFDB stores `p_rank`,
`p_rank_deficit`, `slopes`, `newton_elevation`, `is_ordinary`, `is_supersingular` per isogeny
class; each is well defined by this milestone.
*Needs:* 1.5, 1.8, 5.6, 6.1, 6.2, 6.3; CurvesOverFiniteFields §§1.6, 1.10.

**Checks.**

- Raising the roots of T²−2T+5 to their second powers gives slopes 0,1 after normalizing at 25.
- For T²−2T+2 the fourth power has both roots −4, and v₂(−4)/4=1/2.
- The product of an ordinary and supersingular elliptic curve has p-rank 1, the sum 1+0.

### 6.5 Angle rank and corank

`frobeniusAngles A := frobeniusAngles P_A` (angles `θ_i ∈ [0, 1]` with `α_i = √q e^{iπθ_i}` for
the roots with `Im α_i ≥ 0`, as in Conventions: `g` of them when `P_A` has no real root and
`g + m/2` when it has `m` real roots, CurvesOverFiniteFields 1.7 `card_frobeniusAngles`),
`angleRank A := angleRank P_A` (CurvesOverFiniteFields 1.7; pinned; knowl `av.fq.angle_rank`),
`angle_corank := g − angleRank A`. Milestones: `0 ≤ angleRank A ≤ g`;
`angleRank A = 0 ↔ IsSupersingular A` (CurvesOverFiniteFields 1.7's `angleRank_eq_zero_iff` with 6.3); `angleRank (A.baseChange L) = angleRank A`;
`angleRank (A × B) ≤ angleRank A + angleRank B`; `angleRank A` is the rank of the subgroup of
`ℂ^× / μ_∞` generated by
`α_1, …, α_{2g}` and `√q`, minus one (a milestone here: with `α_i = √q e^{iπθ_i}` and `q > 1`, a
monomial `(√q)^m ∏ α_i^{n_i}` is a root of unity iff `m + ∑ n_i = 0` and `∑ n_i θ_i ∈ ℚ`, so the
rank of that subgroup modulo torsion is `1 + dim_ℚ (span_ℚ{1, θ_i} / ℚ) = 1 + angleRank P_A`), so
`angleRank A = g` iff the
only multiplicative relations among `α_1, …, α_g, q` (one root per conjugate pair) are torsion; no
sufficient condition for `angleRank A = g` in terms of the Galois group of `P_A` is claimed. The LMFDB's `angle_rank` is
computed numerically (knowl `av.fq.frobenius_angles_correctness`); here it is the exact rational
dimension and the two agree whenever the LMFDB's certificate does.
*Needs:* 6.3; CurvesOverFiniteFields §1.7.

**Checks.**

- For trace 2 over 𝔽₅, angle rank is 1 and corank 0.
- For trace 2 over 𝔽₂ (`1.2.ac`), the upper root 1+i gives the single angle arg(1+i)/π = 1/4, so
  the angle list is [1/4] and the angle rank is 0; the models arg/(2π) (giving 1/8) and both
  roots (giving [1/4, −1/4]) are excluded by convention 10.
- For `1.4.ae` (P=(T−2)², g=1, m=2 real roots) the angle list is [0, 0], of length g+m/2=2, not g=1;
  the angle rank is 0.
- The empty root multiset spans only 1 together with the normalization, giving rank 1−1=0 and corank 0.

### Examples

An ordinary elliptic curve has slopes 0,1 and elevation 0; a supersingular one has slopes 1/2,1/2 and elevation 1.

### Dependencies

Layers 1, 3 and 5; Part II F1.3 and F1.5; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2; CrystallineCohomology §CR.4.7; AbelianSchemesAndArithmeticModuli A4.5; CurvesOverFiniteFields §§1.6, 1.7, 1.10.

## Layer 7: the group of points

`A(L)` for finite `L / K`, its structure, and the invariants the LMFDB records per isogeny class:
`abvar_counts`, `curve_counts`, `size` (7.1, 7.5), `is_cyclic`, `noncyclic_primes` (7.3), and the
obstruction to containing a Jacobian that the virtual curve counts give (7.4). Sources: Milne AV I
§7, II §1; the LMFDB knowls `av.fq.group_structure`, `av.fq.cyclic_group_points`,
`av.fq.noncyclic_primes`, `av.fq.curve_point_counts`, `av.fq.one_rational_point`.

### 7.1 The finite abelian group `A(L)`

For finite `L / K`: `A(L)` is a finite abelian group (1.2) of order
`#A(𝔽_{q^r}) = P_{A,r}(1) = virtualAbvarCount P_A r` (1.4), with invariant factors
`AddCommGroup.equiv_directSum_zmod_of_finite`
(Mathlib) and `abvar_counts := (r ↦ #A(𝔽_{q^r}))_{r ≥ 1}`, of which the LMFDB stores the first ten
terms (`1.4.ae`: `1, 9, 49, 225, 961, 3969, 16129, 65025, 261121, 1046529`). Milestones:
the bound `(√q^r − 1)^{2g} ≤ #A(𝔽_{q^r}) ≤ (√q^r + 1)^{2g}` (CurvesOverFiniteFields 1.11; DWP.1 §1.5);
**`#A(K) = 1 → g = 0 ∨ q ≤ 4`** (for `q ≥ 5` and `g > 0`, `(√q − 1)^{2g} > 1`), the hypothesis of the knowl
`av.fq.one_rational_point`
with the examples `1.2.ac`, `1.4.ae` and `2.2.ad_f`; `A(K) ⊆ A(L)` with `#A(K) ∣ #A(L)` (1.2).
*Needs:* 1.2, 1.4; CurvesOverFiniteFields §1.11; Mathlib `AddCommGroup.equiv_directSum_zmod_of_finite`.

**Checks.**

- The zero variety over 𝔽₅ has one point and lower bound (√5−1)⁰=1; it does not force 5≤4.
- For an elliptic curve of trace 2 over 𝔽₂ the count is 1, consistent with the positive-dimensional bound.
- At q=5 and g=1, (√5−1)²=6−2√5>1, excluding one rational point.

### 7.2 The `ℓ`-primary parts through the Tate module

For a prime `ℓ ≠ p`: **`A(K)[ℓ^∞] ≃+ T_ℓ A ⧸ (T_ℓ π_A − 1)(T_ℓ A)`**. Proof: `A(K^{sep})[ℓ^∞] ≅ V_ℓ A / T_ℓ A`
(A4.1, on the separable-closure points of the Tate module; `A(K̄)` by 1.2), `π_A − 1` is bijective on `V_ℓ A` (`det(π_A − 1 ∣ V_ℓ A) = (−1)^{2g} P_A(1) = P_A(1)` by
A6.11, and `P_A(1) = #A(K) ≥ 1` by 1.2, `A(K)` containing `0`; no bound on `|α_i|` is used), and the snake
lemma for `0 → T_ℓ → V_ℓ → V_ℓ/T_ℓ → 0` with the endomorphism `π_A − 1`
identifies `ker(π_A − 1 ∣ V_ℓ/T_ℓ) = A(K)[ℓ^∞]` (1.2) with `coker(π_A − 1 ∣ T_ℓ)`. For `ℓ = p`:
`A(K)[p^∞] ≃+ T_p(A[p^∞]^{ét}) ⧸ (π − 1)` with `T_p` of the étale part of rank `pRank A` (A4.5,
6.1), by the same argument on the étale quotient (`A(K̄)[p^∞] = A[p^∞]^{ét}(K̄)`). Consequences:
`A(K)` is generated by at most `2g` elements, its `ℓ`-part by at most `2g` and its `p`-part by at
most `pRank A`; `#A(K)[ℓ^∞] = ℓ^{v_ℓ(P_A(1))}` (the determinant of `π_A − 1` on `T_ℓ A` is
`P_A(1)` up to a unit, A6.11); the structure of `A(K)[ℓ^∞]` is the Smith normal form of
`T_ℓ π_A − 1` on the `ℤ_ℓ[π_A]`-module `T_ℓ A`, which depends on `A` and not only on its isogeny
class (two isogenous varieties have different `T_ℓ A ⊆ V_ℓ A` in general: `1.5.ac` below has
members with `ℤ/4` and with `(ℤ/2)²`).
*Needs:* 1.2, 6.1; AbelianSchemesAndArithmeticModuli §A4.1, AbelianSchemesAndArithmeticModuli §A4.5, AbelianSchemesAndArithmeticModuli §A6.11.

**Checks.**

- For π−1=2i on ℤ[i], the quotient is (ℤ/2)² and has order 4.
- For π−1=2i on ℤ[2i], the quotient is ℤ/4, also of order 4.
- For scalar π=−3 over 𝔽₉ the rank-two Tate quotient is (ℤ/4)² of order 16, not 4⁴=256.

### 7.3 Cyclic classes and non-cyclic primes

`IsCyclicClass A := ∀ B, IsIsogenous A B → ∃ n, Nonempty (B(K) ≃+ ZMod n)` (pinned: a class is cyclic when every member has
cyclic `A(K)`; knowl `av.fq.cyclic_group_points`);
`noncyclicPrimes A := {ℓ | ∃ B, IsIsogenous A B ∧ ¬ cyclic (B(K)[ℓ^∞])}` (knowl
`av.fq.noncyclic_primes`). Milestones: `noncyclicPrimes A ⊆ {ℓ | ℓ² ∣ P_A(1)}` (`#B(K) = P_B(1) = P_A(1)` by 1.2 and
1.8, so `#B(K)[ℓ^∞] = ℓ^{v_ℓ(P_A(1))}`, and a group of order `1` or `ℓ` is cyclic), hence finite; `IsCyclicClass A ↔ noncyclicPrimes A = ∅`; by 7.2
the `ℓ`-part of `B(K)` is non-cyclic iff `T_ℓ π_B − 1` has at least
two non-unit elementary divisors on `T_ℓ B`; equivalently, **`B(K)[ℓ^∞]` is cyclic iff `T_ℓ B / (π_B − 1) T_ℓ B` is cyclic iff
`dim_{𝔽_ℓ} T_ℓ B / ((π_B − 1) T_ℓ B + ℓ T_ℓ B) ≤ 1`**. For squarefree classes 9.5 computes the set
of all groups `B(K)` occurring and so both invariants; for `g = 1`, `E(K) ≅ ℤ/n × ℤ/nm` with `n ∣ q − 1` (two generators by 7.2, and `E[n] ⊆ E(K)`
forces `μ_n ⊆ K` by the Weil pairing, A4.1 `dualPairing`), and 9.6 says which members have `n > 1`. These two invariants are the only ones in this roadmap quantified
over all members of a class; they are predicates on the class (1.7's quotient).
*Needs:* 1.2, 1.7, 1.8, 7.1, 7.2.

**Checks.**

- The ordinary trace-2 class over 𝔽₅ contains ℤ/4 and (ℤ/2)², so it is not a cyclic class.
- Its only noncyclic prime is 2; the set is not all primes dividing the field size.
- A group of order 1 is cyclic and has no noncyclic prime.

### 7.4 Virtual curve counts and the Jacobian obstruction

`curveCounts A r := virtualCurveCount q P_A r = q^r + 1 − ∑ α_i^r` (CurvesOverFiniteFields 1.11), of which the
LMFDB stores the first ten. Milestones: if `A ~ Jac C` then `curveCounts A r = #C(𝔽_{q^r})` (1.5); hence if
some `curveCounts A r < 0`, or `curveCounts A r < curveCounts A s` for `s ∣ r` (points over `𝔽_{q^s}`
are points over `𝔽_{q^r}`), or the Jacobian-compatibility conditions of CurvesOverFiniteFields 1.11 and 3.4 (nonnegative,
divisibility-monotone counts whose Möbius sums `∑_{d ∣ r} μ(r/d) N_d` are nonnegative and divisible by `r`) fail for `P_A`, then **no member of the class is a Jacobian**:
`hasJacobian A := ∃ C, ∃ B, IsIsogenous A B ∧ B ≅ Jac C` is false, which is the LMFDB value
`has_jacobian = −1`. Example:
`2.2.a_ae` has `curveCounts = [3, −3, …]`. Also: `hasJacobian A → hasPrincipalPolarization A`
(10.2; the Jacobian's canonical principal polarization, JacobianChallenge Layer E).
*Needs:* 1.5, 1.7; JacobianChallenge Layer E; CurvesOverFiniteFields §§1.11, 3.4.

**Checks.**

- For (T²−2)² at q=2 the virtual counts are 3,−3,9,1, excluding a Jacobian.
- For ℙ¹ at q=5 the counts are 5ⁿ+1 and its zero Jacobian is allowed.
- The elliptic polynomial T²−2T+2 has curve counts 1,5,13,25, equal to its abelian counts.

### 7.5 Points over extensions and the class number of a function field

For `A = Jac C`: `#A(𝔽_{q^r}) = h_{F_r}`, the class number of the degree-`r` constant-field extension
of the function field `F` of `C` (1.5; FunctionFieldArithmetic §5.3 and CurvesOverFiniteFields 2.3:
`P_{F_r} = weilPower P_F r` and `h_{F_r} = virtualAbvarCount P_F r`), and `A(K) ≅ Cl⁰(F)` with no rational point of `C` assumed: `A(K) = Pic⁰_{C/K}(K)`
(SchemeAndStackFoundations §3.6 `picardComponent_zero`), which is `Pic⁰(C)` because `Pic(C)`
embeds in `Pic_{C/K}(K)` with cokernel inside `Br(K)` (§3.6 `picardSheafPoints`) and `Br(K) = 0`
for the finite field `K` (a finite division algebra is commutative, Mathlib `littleWedderburn`),
and `Pic⁰(C) = Cl⁰(F)` by JacobianChallenge Layer A (`Cl(X) ≅ Pic X` on a smooth curve) with the
closed points of `C` the places of `F` (AlgebraicCurves Layer 12).
A Jacobian class with `P_A(1) = 1` (a function field of class number one, knowl
`av.fq.class_number_1`) has `g = 0 ∨ q ≤ 4` by 7.1; the finiteness of the list of such function fields is a
theorem about curves (the curve-specific finiteness problem), not claimed here.
*Needs:* 1.5, 7.1; JacobianChallenge Layers A and E; SchemeAndStackFoundations §3.6; AlgebraicCurves
Layer 12; Mathlib `littleWedderburn`; FunctionFieldArithmetic §§5.3–5.4; CurvesOverFiniteFields §2.3.

**Checks.**

- The rational function field 𝔽₅(t) has class number 1 and genus 0; it is the exception to the positive-genus q≤4 conclusion.
- For the trace-2 elliptic function field over 𝔽₂, the class number is P(1)=1 and genus is 1.
- For trace 2 over 𝔽₅, the degree-two class number is P(1)P(−1)=4·8=32.
- The pointless genus-2 curve of the `2.2.ad_f` worked example (1.5 Checks) has
  #J(𝔽₂) = L(1) = 1 − 3 + 5 − 6 + 4 = 1 = h_F:
  Cl⁰(F) is trivial and F has no place of degree one, so A(K) ≅ Cl⁰(F) cannot be an Abel–Jacobi
  bijection from a base point.
- For y² + y = x⁵ over 𝔽₂ (genus 2), 3 points over 𝔽₂ and 5 over 𝔽₄ give L = 1 + 4T⁴ and
  h_F = 5, while F has 3 places of degree one: the genus-one bijection between degree-one places
  and Cl⁰(F) does not extend beyond genus one.

### Examples

Over 𝔽₅ the same elliptic class contains groups ℤ/4 and (ℤ/2)².

### Dependencies

Layers 1–2 and 6; FunctionFieldArithmetic §§5.3–5.4; JacobianChallenge Layers A and E; SchemeAndStackFoundations §3.6; CurvesOverFiniteFields §§1.11, 2.3, 3.4.

## Layer 8: orders in étale algebras and the Frobenius order

The order-theoretic invariants of the LMFDB's isomorphism-class data: `ℤ[π, V]`, its overorders,
and the predicates `zfv_index`, `zfv_real_index`, `zfv_rel_disc_norm`, `zfv_is_maximal`,
`zfv_is_bass`, `is_gorenstein`, `max_cohen_macaulay_type`, `is_zconductor_sum`,
`is_zfvconductor_sum`, `is_conjugate_stable`, weak equivalence classes, Picard groups, singular
primes and singular dimensions. The carrier is an order in a finite étale `ℚ`-algebra, since
`ℚ[π]` is a product of fields when `P_A` is squarefree and reducible. Tau Ceti's orders library
(`NumberFieldOrder`, Picard groups, conductors, ideal class monoids) is the number-field case; this
layer generalizes exactly what the Frobenius order needs and states the comparison. Sources: the
LMFDB knowls `av.fq.order`, `av.fq.conductor`, `av.fq.index_of_order`, `av.fq.picard_group`,
`av.fq.weak_equivalence_class`, `av.fq.bass_zfv`, `av.fq.max_cohen_macaulay_type`,
`av.fq.singular_primes`, `av.fq.singular_dimensions`, `av.fq.is_zconductor_sum`,
`av.fq.is_zfvconductor_sum`, `av.fq.conjugate_stable`, `av.fq.zfv_real_index`,
`av.fq.zfv_rel_disc_norm`; Neukirch *Algebraic Number Theory* I §12 (orders, Picard group, the
conductor exact sequence); Reiner *Maximal Orders* (Jordan–Zassenhaus); Marseglia, ideal class monoid, Propositions 2.11, 3.7, 4.1 and Theorem 4.6 (weak
equivalence, the ideal class monoid); Bass's characterization of Bass orders as quoted in
Marseglia, ideal class monoid, Proposition 3.7, p. 5.

### 8.1 Orders in a finite étale `ℚ`-algebra

**API.**

- Orders consist of integral elements and lie in the maximal order.
- Index is positive, and equals 1 exactly for the maximal order.
- Overorders form a finite inclusion lattice, with maximal order as top.

The acceptance predicate `IsOrder` specializes the full-lattice condition below.

Let `E` be a commutative `ℚ`-algebra with `[Module.Finite ℚ E] [Algebra.Etale ℚ E]` (equivalently
`IsReduced E`, since `ℚ` is perfect; Mathlib `IsArtinianRing.equivPi` then gives `E ≅ ∏ F_i` with
`F_i` number fields). An **order** of `E` is a `Λ : Subalgebra ℤ E` with
`Submodule.IsFullLattice ℚ (Subalgebra.toSubmodule Λ)`, ClassicalArithmeticCompletion §7.4's
`IntegralOrder.IsOrder`.
Milestones: every element of an order is integral (`IsIntegral ℤ`); the **maximal order**
`𝓞_E := integralClosure ℤ E` contains every order and is an order: for an order `Λ` with a
`ℚ`-basis `e_i ∈ Λ`, every overorder of `Λ` lies in the one lattice `r⁻¹ ∑_i ℤ e_i`,
`r = det(Tr(e_i e_j)) ≠ 0` (ClassicalArithmeticCompletion §7.49 with base `ℤ`; the regular trace
pairing `Algebra.trace ℚ E` is nondegenerate because `E` is étale), and every `x ∈ 𝓞_E` lies in the
overorder `Λ[x]`, so `𝓞_E` is a finitely generated `ℤ`-module containing `Λ`; under `E ≅ ∏ F_i`,
`𝓞_E ≅ ∏ 𝓞_{F_i}`; `𝓞_E / Λ` is finite, `index Λ := Nat.card (𝓞_E ⧸ Λ)`; the **overorders** of `Λ`
are the orders containing `Λ`, finitely many (subgroups of the finite `𝓞_E / Λ`), forming a finite
lattice under inclusion with top `𝓞_E`; `Λ = 𝓞_E ↔ index Λ = 1`
(`IsMaximalOrder`, §7.21). **Comparison:** for `E = F` a number field,
`NumberFieldOrder F ≃ {Λ // IsOrder Λ}` (Tau Ceti's structure has exactly these fields), `𝓞_E = 𝓞 F`
(`maximalNumberFieldOrder`), and the index is Tau Ceti's `index`. The product of orders of the
`F_i` is an order of `E` but not every order is such a product (the Frobenius order of a reducible
squarefree `P_A` is not: for `P = (T² − T + 2)(T² + T + 2) = T⁴ + 3T² + 4` over `𝔽_2`,
`E ≅ ℚ(√−7)²` with `π ↦ (α, −α)`, `α = (1 + √−7)/2`, and `V = 2/π ↦ (ᾱ, −ᾱ)`, so
`V = −(π³ + 3π)/2 ∉ ℤ[π]` and `ℤ[π, V] = {(a, b) ∈ ℤ[α]² : a ≡ b mod 2}`, of index `4` in
`𝓞_E = ℤ[α]²` (and `[ℤ[π, V] : ℤ[π]] = 2`: `disc ℤ[π] = 3136 = 8² · 49`); it does not contain the
idempotent `(1, 0)`, so it is not a product of orders of the factors).
*Needs:* ClassicalArithmeticCompletion §§7.4, 7.21, 7.49; Mathlib `integralClosure`, `Algebra.Etale`,
`IsArtinianRing.equivPi`, `Submodule.IsFullLattice`; Tau Ceti `NumberFieldOrder`, `index`.

**Checks.**

- For E=ℚ², the order of pairs congruent modulo 2 has index 2 in ℤ²; diagonal ℤ has rational span dimension 1 and is not an order.
- For ℤ[2i] the maximal order is ℤ[i], the index is 2 and the overorders are exactly these two.
- For E=0 the unique order has index 1 and exactly one overorder.

### 8.2 Fractional ideals, colon ideals, multiplier rings and conductors

**API.**

- Colons of full fractional ideals are full; multiplier rings are overorders.
- The conductor is the largest maximal-order ideal contained in the order.
- Invertibility is local principality; Picard multiplication, inverses and extension of ideals respect classes.

The acceptance definitions `IsFractionalIdeal`, `colon`, `multiplierRing`, `IsInvertible`,
`InvertibleIdeal`, `picSetoid` and `Pic` express the lattices and their quotient below;
`finite_pic` states Picard finiteness.

A **fractional `Λ`-ideal** is a `Λ`-submodule `I ⊆ E` that is a `ℤ`-lattice of `E`
(`Submodule.IsFullLattice ℚ I`); `(I : J) := {x ∈ E | x J ⊆ I}` is a fractional ideal when `I, J` are
(finitely many generators of `J`); the **multiplier ring** `(I : I)` is an overorder of `Λ`
(Tau Ceti `multiplierRing` in the field case); `I` is **invertible** iff `I (Λ : I) = Λ`, iff `I`
is locally principal at every maximal ideal of `Λ`, iff `(I : I) = Λ` and `I (Λ : I) = Λ`; the
**conductor** `𝔣_Λ := (Λ : 𝓞_E)`, the largest `𝓞_E`-ideal in `Λ` (knowl `av.fq.conductor`;
Tau Ceti `conductor` in the field case), and the relative conductor `(Λ : Λ')` for an overorder
`Λ'`; `(index Λ : ℤ) ∈ 𝔣_Λ`, so `𝔣_Λ ≠ 0` when E is nonzero; for the zero algebra the conductor is zero; `Λ = 𝓞_E ↔ 𝔣_Λ = 𝓞_E`. **The Picard group** `Pic Λ` is
the quotient of the group of invertible fractional ideals under multiplication by the principal
ones `x Λ`, `x ∈ E^×` (knowl `av.fq.picard_group`); for a number field it is `ClassGroup Λ` (Tau
Ceti `Pic`, by `ClassGroup`'s construction as invertible fractional ideals modulo principal ones);
in general it is defined here as the quotient of the group of invertible fractional ideals by the
principal ones, since Mathlib's `ClassGroup` requires a domain. **Finiteness:** the exact sequence
`1 → Λ^× → 𝓞_E^× → (𝓞_E/𝔣)^× / (Λ/𝔣)^× → Pic Λ → Pic 𝓞_E → 1` (Neukirch I.12.9–12.11 for a number
field; the same
proof factor by factor for étale `E`, since an invertible ideal is locally principal and prime to
`𝔣` after scaling, Tau Ceti `integralIdealsAwayConductor` in the field case), with
`Pic 𝓞_E = ∏ Pic 𝓞_{F_i}` finite (Mathlib `ClassGroup` finiteness), gives `Pic Λ` finite and the
**index formula**
`#Pic Λ = #Pic 𝓞_E · #(𝓞_E/𝔣)^× / (#(Λ/𝔣)^× · [𝓞_E^× : Λ^×])`. Functoriality: an inclusion `Λ ⊆ Λ'`
induces `I ↦ I Λ'`, a homomorphism `Pic Λ → Pic Λ'`, surjective (Tau Ceti `mapPic` in the field
case).

The **group law** on `Pic Λ` is
`[I] · [J] := [I J]`, with identity `[Λ]` and inverse `[I]⁻¹ = [(Λ : I)]`; it is well defined
because a product of invertible fractional ideals is again one and `(x I)(y J) = (x y) I J`. The
**comparison**: for a number field `F` and an order `O`, this group is isomorphic as a group to
Tau Ceti's `Pic O`, by sending a class to the class of the same fractional ideal.
*Needs:* 8.1; Tau Ceti `multiplierRing`, `conductor`, `Pic`, `mapPic`,
`integralIdealsAwayConductor`; Mathlib `ClassGroup`, `FractionalIdeal`.

**Checks.**

- (computation) For `ℤ[2i]`, the Frobenius order of `1.5.ac`: the conductor is `2ℤ[i]`, of index
  `4` in `ℤ[i]`, and `#Pic ℤ[2i] = 1` by the index formula `1 · 2 / (1 · 2)`.
- (computation) For the Frobenius order of `2.3.b_ac`: the conductor has index `4` in `𝓞_F`, and
  `#Pic = 1` by the index formula `1 · 3 / (1 · 3)`.
- (comparison) For `ℤ[i]`, the maximal order of `1.2.ac`, `Pic` is trivial, matching
  `ClassGroup (𝓞 ℚ(i))` and the class number `1`.
- (reject) `ℤ[i]` is a fractional `ℤ[2i]`-ideal but not an invertible one:
  `(ℤ[2i] : ℤ[i]) = 2ℤ[i]` and `ℤ[i] · 2ℤ[i] = 2ℤ[i] ≠ ℤ[2i]`, so it has no class in
  `Pic ℤ[2i]`; it is the second element of `ICM(ℤ[2i])` (8.6, 9.6).

### 8.3 The Frobenius order `ℤ[π, V]` and its numerical invariants

**API.**

- Frobenius and Verschiebung are integral, and generate a full order.
- Every endomorphism ring in a squarefree class contains this order.
- Discriminants change by the square of index; the norm identity uses the basis 1,π over the real order.

For `A` with `Squarefree P_A`: `E_A := ℚ[T] ⧸ (P_A)`, a finite étale `ℚ`-algebra of dimension `2g`
with `E_A ≃ Center (End⁰ A) = End⁰ A` carrying the class `π` of `T` to `π_A` (3.4, 1.7: the
isomorphism is canonical and depends only on the isogeny class); `V := q · π⁻¹ ∈ E_A` (`π` is a
unit of `E_A` since `P_A(0) = q^g ≠ 0`); `E_A` is a product of CM fields `F_i`, each with
`[F_i : F_i^+] = 2` (3.3: a real simple factor has `P = (T ∓ √q)²` or `(T² − q)²`, so it divides no
squarefree `P_A`); the **CM involution** `x ↦ x̄` of `E_A` is the unique `ℚ`-algebra involution with
`π̄ = V`, complex conjugation on each factor (knowl `av.fq.conjugate_stable`).
**`frobeniusOrder A := Algebra.adjoin ℤ {π, V}`**, an order of `E_A` (8.1: `π` and `V` are integral,
`V = π̄`), the LMFDB
`ℤ[F, V]`; the **real suborder** `ℤ[π + V] ⊆ E_A^+ := ℚ[π + V]`, with `E_A^+ ≃ ℚ[T]/(h_{P_A})` for the
real Weil polynomial (CurvesOverFiniteFields 1.4) and `[E_A : E_A^+] = 2` (`P_A` has no real root). Invariants
(pinned): `zfv_index := index (frobeniusOrder A)`; `zfv_is_maximal := frobeniusOrder A = 𝓞_{E_A}`;
`zfv_real_index := index (ℤ[π + V])` in `𝓞_{E_A^+}`; `zfv_rel_disc_norm := |Algebra.norm ℚ (π − V)|`,
an integer, with the **identity `|N_{E/ℚ}(π − V)| = |disc ℤ[π, V]| / disc(ℤ[π + V])²`** (knowl
`av.fq.zfv_rel_disc_norm`; proof: `ℤ[π, V]` is free over `ℤ[π + V]` on `1, π`, and the relative
discriminant of that basis is `(π − V)²`), and `disc ℤ[π, V] = zfv_index² · disc 𝓞_{E_A}` (Tau Ceti
`discr_eq_index_sq_mul` in the field case, the same proof in general). **Containment:** for every
`B` in the isogeny class, `frobeniusOrder A ⊆ End B ⊆ 𝓞_{E_A}` under `E_A ≃ End⁰ B`
(`π_B, V_B ∈ End B` by 1.1; `End B` is an order of `End⁰ B` by A6.7 and integrality), so **every
endomorphism
ring in the class is an overorder of `ℤ[π, V]`**. `ℤ[π, V]` is conjugate stable; `ℤ[π] ⊆ ℤ[π, V]`
with equality iff `V ∈ ℤ[π]`, i.e. iff `q ∈ π ℤ[π]` (`V = q/π`), which holds for `g = 1` (`V = a − π`) and fails for
`2.2.ad_f` (`[ℤ[π, V] : ℤ[π]] = 2`). Comparison with the elliptic order `End E ⊇ ℤ[π_q]` of
EllipticCurves Layer 1 and with *Complex multiplication and explicit reciprocity* 5.2 for `g = 1`.
*Needs:* 1.1, 1.7, 3.3, 3.4, 8.1, 8.2; AbelianSchemesAndArithmeticModuli §A6.7; CurvesOverFiniteFields §1.4; Tau Ceti
`discr_eq_index_sq_mul`.

**Checks.**

- For π=1+2i, R=ℤ[2i] has discriminant −16 and index 2 in ℤ[i], so −16=2²(−4).
- Here π−V=4i has norm 16 and the real order ℤ has discriminant 1, giving 16=16/1².
- For π=1+i, R=ℤ[i] is maximal and the norm of π−V=2i is 4, giving 4=4/1².

### 8.4 Gorenstein and Bass orders

**API.**

- The trace dual is full in a finite reduced rational algebra and has multiplier ring Λ.
- Gorenstein is equivalent to invertibility of all proper full ideals.
- Bass means every overorder is Gorenstein, equivalently every full ideal is invertible over its multiplier ring.

The acceptance definitions `traceDual` and `IsGorenstein` and theorem
`isGorenstein_iff_forall_invertible` use the full-order and reducedness hypotheses below.

Throughout §§8.1–8.7 E is finite-dimensional and reduced over ℚ, and Λ is a full order.
The **trace dual** `Λ^∨ := {x ∈ E | Algebra.trace ℚ E (x Λ) ⊆ ℤ}`, a fractional `Λ`-ideal with
`(Λ^∨ : Λ^∨) = Λ` (Tau Ceti `traceDual` in the field
case). **`IsGorenstein Λ := Λ^∨` is invertible** (Tau Ceti `NumberFieldOrder.IsGorenstein` in
the field case, consumed by comparison), equivalent to: every fractional ideal `I` with
`(I : I) = Λ` is invertible (Marseglia, ideal class monoid, Proposition 2.11, p. 4); `𝓞_E` is Gorenstein; an order in
a quadratic field is Gorenstein (Tau Ceti `Gorenstein.lean`,
`NumberFieldOrder.isGorenstein_of_finrank_eq_two`, consumed as stated; its proof applies
`Quadratic/Basic.lean`'s `isProperFractionalIdeal_iff_isUnit_of_finrank_eq_two`, proper ideals are
invertible, to the trace dual);
Gorenstein is local (`Λ` Gorenstein iff `Λ_𝔪` Gorenstein for every maximal ideal `𝔪`, iff
`dim_{Λ/𝔪} Λ^∨/𝔪Λ^∨ = 1` for all `𝔪`, 8.5). **`IsBass Λ := ∀ Λ' overorder of Λ, IsGorenstein Λ'`**
(knowl `av.fq.bass_zfv`); equivalent to: every fractional `Λ`-ideal is invertible over its
multiplier ring, and, for nonzero E, to `max_cohen_macaulay_type Λ = 1` (8.5); `𝓞_E` and quadratic orders are
Bass; `ℤ[π, V]` for `g = 1` is Bass; the LMFDB `zfv_is_bass := IsBass (frobeniusOrder A)`. **The
Frobenius order over a prime field is Gorenstein:** for `K = 𝔽_p`, `IsGorenstein (frobeniusOrder A)`
(Centeleghe–Stix, arXiv:1501.02446v1, Theorem 11, §2, pp. 9–10; `ℤ[π, p/π] = ℤ[T, T'] / (T T' − p, h(T, T'))` is the quotient of the
two-dimensional Gorenstein ring `ℤ[T, T']/(TT' − p)` by one equation `h`, the symmetrization of
`P_A`, hence Gorenstein).
*Needs:* 8.1, 8.2; Tau Ceti `Gorenstein.lean` (`NumberFieldOrder.isGorenstein_of_finrank_eq_two`), `Quadratic/Basic.lean`; Marseglia, ideal class monoid, Propositions 2.11 and 3.7, pp. 4–5;
Centeleghe–Stix, arXiv:1501.02446v1, Theorem 11, §2, pp. 9–10.

**Checks.**

- For ℤ[i], the trace matrix on 1,i is diag(2,−2), and the trace dual is (1/2)ℤ[i]; multiplying by 2ℤ[i] gives ℤ[i].
- For E=ℚ[ε]/ε² the regular trace dual of ℤ[ε] is (1/2)ℤ+ℚε, not a full lattice, and its inverse-colon product is ℤε rather than ℤ[ε]; reducedness excludes this case.
- For the zero algebra the unique trace dual and order are zero, and the invertibility equation is 0=0.

### 8.5 Cohen–Macaulay type

**API.**

- Local type is the residue-field dimension of the canonical module modulo the maximal ideal.
- Its supremum is finite and equals 1 exactly for nonzero Gorenstein orders.
- The supremum over overorders equals 1 exactly for nonzero Bass orders; both suprema are zero on E=0.

For a maximal ideal `𝔪` of `Λ`: `cmType Λ 𝔪 := Module.finrank (Λ ⧸ 𝔪) (Λ^∨ ⧸ 𝔪 Λ^∨)`, the number of
generators of the canonical module `Λ^∨_𝔪` of the one-dimensional Cohen–Macaulay local ring `Λ_𝔪`
(every nonzero order is reduced of Krull dimension one, hence Cohen–Macaulay; Tau Ceti
`RingTheory/CohenMacaulay` for the general notion, cited in prose; here the type is defined
directly through `Λ^∨` and no CM theory is needed); `cmType Λ := sup_𝔪 cmType Λ 𝔪` (a finite
supremum: `cmType Λ 𝔪 = 1` unless `𝔪 ∣ 𝔣_Λ`, 8.6). Milestones: `cmType Λ 𝔪 = 1 ↔ Λ_𝔪 Gorenstein`
(the canonical module is principal iff the ring is Gorenstein), so, for nonzero E, `IsGorenstein Λ ↔ cmType Λ = 1`;

**`maxCohenMacaulayType A := sup` over the overorders `S` of `ℤ[π, V]` of `cmType S`**, the LMFDB
`max_cohen_macaulay_type`, finite (finitely many overorders, 8.1), and
`IsBass (frobeniusOrder A) ↔ maxCohenMacaulayType A = 1` when E is nonzero.
For E = 0 the unique order is Gorenstein and Bass, both type suprema are 0, and its Picard group is trivial.
*Needs:* 8.1, 8.4.

**Checks.**

- For ℤ the trace dual is ℤ, each local type is 1 and both type suprema equal 1.
- For E=0 there is no maximal ideal: both suprema are 0 although the order is Gorenstein and Bass.
- For the order of triples in ℤ³ congruent modulo 2, reduction modulo the nonzerodivisor 2 has square-zero maximal ideal with basis (0,2,0),(0,0,2); its socle has dimension 2, so the singular local type is 2.

### 8.6 Weak equivalence and the ideal class monoid

**API.**

- Weak equivalence is an equivalence relation and is detected by the colon product.
- Full weakly equivalent ideals have identical multiplier rings.
- Each weak class with multiplier ring S is a Pic(S)-torsor; summing their sizes gives the ideal-class-monoid cardinality.

The acceptance predicate `WeakEquiv` is local module isomorphism;
`weakEquiv_iff_one_mem` states the colon criterion with a full order and two full lattices.

For a full order Λ in a finite étale ℚ-algebra E and full fractional Λ-ideals I and J,
`I`, `J` are **weakly equivalent** when `I_𝔪 ≅ J_𝔪` as `Λ_𝔪`-modules for every
maximal ideal `𝔪` (pinned; knowl `av.fq.weak_equivalence_class`); they are **isomorphic** when
`I = x J` for some `x ∈ E^×` (then `I ≅ J` as `Λ`-modules, and conversely a `Λ`-linear isomorphism
`I → J` extends `E`-linearly to multiplication by a unit). Milestones:
**`WeakEquiv I J ↔ 1 ∈ (I : J) (J : I)`** (Dade–Taussky–Zassenhaus; Marseglia, ideal class monoid, Proposition 4.1, p. 6), and
`WeakEquiv I J → (I : I) = (J : J)`; weak equivalence is an equivalence relation coarser than
isomorphism; the **ideal class monoid** `ICM Λ` is the set of fractional ideals modulo isomorphism
with multiplication (Tau Ceti `IdealClassMonoid` in the field case, with `multiplierRing` and
`IsProper`), and `W Λ := ICM Λ / WeakEquiv`; the fibre of `ICM Λ → W Λ` over the class of `I` is a
torsor under `Pic ((I : I))` (`I ↦ I J` for invertible `(I:I)`-ideals `J`; Marseglia, ideal class monoid, Theorem 4.6, pp. 7–8), so
**`#ICM Λ = ∑_{S overorder} #W_S(Λ) · #Pic S`** with `W_S(Λ)` the weak classes with multiplier ring
`S`, and `#W_S(Λ) = 1` when `S` is Gorenstein (8.4: the unique class is that of `S` itself), which
is the LMFDB's `[index]^{#weak · #Pic}_i` notation (knowl `av.fq.endomorphism_ring_notation`).
**Singular primes** of `Λ`: the maximal ideals `𝔪 ∣ 𝔣_Λ` (knowl `av.fq.singular_primes`), exactly
those at which `Λ_𝔪` is not a discrete valuation ring (`Λ_𝔪 = (𝓞_E)_𝔪` iff `𝔪 ∤ 𝔣_Λ`); the
**singular support** of an overorder `S` is the set of singular primes of `ℤ[π, V]` containing
`(ℤ[π, V] : S)`; the **singular dimensions** of `I` with `(I : I) = Λ` are the numbers
`dim_{Λ/𝔪} (I ⧸ 𝔪 I)` at the singular primes, with `= 1 ↔ I_𝔪` principal (knowl
`av.fq.singular_dimensions`), so `I` is invertible iff all singular dimensions are `1`; weakly
equivalent ideals have the same singular dimensions. **Finiteness (Jordan–Zassenhaus):** `ICM Λ`
is finite (Reiner *Maximal Orders* §26: finitely many isomorphism classes of `Λ`-lattices in a
fixed finite-dimensional `E`-module), equivalently `W Λ` is finite and each `Pic S` is (8.2).
*Needs:* 8.1, 8.2, 8.4; Tau Ceti `IdealClassMonoid`; Marseglia, ideal class monoid, Proposition 4.1 and Theorem 4.6, pp. 6–8; Reiner §26.

**Checks.**

- For Λ=diagonal ℤ in ℚ², I=ℤ² and J the parity lattice are isomorphic Λ-modules, but the colon product is 2ℤ² and misses 1; Λ is not full.
- With Λ=J, the same colon product misses 1 and I,J are not locally isomorphic at 2, so both sides of the criterion are false.
- For Λ=ℤ[i], I=Λ and J=2Λ, the colons are (1/2)Λ and 2Λ, with product Λ containing 1; both sides are true.

### 8.7 Conductor-sum predicates, conjugate stability, and the overorder lattice of `ℤ[π, V]`

**API.**

- Conjugation acts involutively on overorders, preserving index and type.
- The ℤ-conductor-sum predicate implies the Frobenius-order conductor-sum predicate.
- Realizable orders form the stabilizer subposet; §9.4 identifies it with all overorders under its hypotheses.

For an overorder `S` of `R := frobeniusOrder A`: `is_zconductor_sum S := S = ℤ + 𝔣_S` (as
`ℤ`-submodules of `E_A`; knowl `av.fq.is_zconductor_sum`), `is_zfvconductor_sum S := S = R + 𝔣_S`
(knowl `av.fq.is_zfvconductor_sum`), `is_conjugate_stable S := S̄ = S` for the CM involution of 8.3
(knowl `av.fq.conjugate_stable`). Milestones: `ℤ + 𝔣_S` and `R + 𝔣_S` are orders contained in `S`,
so both predicates are decidable equalities of lattices; `R` and `𝓞_{E_A}` are conjugate stable,
and `S ↦ S̄` is an involution of the overorder lattice preserving index, Gorenstein, Bass and type;
`ℤ + 𝔣_S ⊆ R + 𝔣_S ⊆ S`, so `is_zconductor_sum S → is_zfvconductor_sum S`. The overorders of
`R` form a finite lattice (8.1),
and its indices in `𝓞_{E_A}` are the `[index]` labels; the counter `i` among orders
of equal index is not a target. Define the endomorphism-ring graph as the inclusion poset of
realizable overorders: S occurs iff there is an all-prime stable lattice tuple whose simultaneous
integral stabilizer in E is S. Prove this criterion by the marked-lattice correspondence of
ArithmeticStatisticsPartI, Supporting constructions, “Finiteness of an isogeny class and of
unpolarized classes”. At ℓ ≠ p the stabilizer is taken on the Tate lattice; at p it is taken on
the F,V-stable Dieudonné lattice, with the contravariant action. This characterizes every
squarefree class, including nonordinary classes over nonprime fields. Under §9.4's ordinary-or-
prime-field hypotheses every overorder is realizable, so this poset is the full overorder lattice.
*Needs:* 8.1, 8.2, 8.3; ArithmeticStatisticsPartI, the cited marked-lattice correspondence.

**Checks.**

- For q=4 and P=T²+4 the overorders are ℤ[2i] and ℤ[i], but only ℤ[i] is realizable because the other conductor is divisible by 2.
- For q=5 and P=T²−2T+5, both overorders ℤ[2i] and ℤ[i] occur.
- For S=ℤ[2i] the conductor is 2ℤ[i], so ℤ+𝔣_S=S and R+𝔣_S=S; conjugation fixes both orders.

### 8.8 Discriminants of orders in a finite étale `ℚ`-algebra

**API.**

- The discriminant of an order is `Algebra.discr ℤ` of any `ℤ`-basis; the library gives its
  change under nested orders.
- Under `E ≅ ∏ F_i` the maximal order has discriminant `∏ disc F_i`.
- Under `E ≅ ∏ F_i` every order has discriminant `index² · ∏ disc F_i`, product or not.

Let `E` and an order `Λ` of `E` be as in 8.1. `Λ` is a free `ℤ`-module of finite rank, and its
**discriminant** `disc Λ ∈ ℤ` is `Algebra.discr ℤ b` for a `ℤ`-basis `b` of `Λ`, the determinant
of the matrix `Algebra.trace ℤ Λ (b_i b_j)`. The library has the following, none of it a target
here. `disc Λ` does not depend on the basis (Mathlib `Algebra.discr_eq_discr`). Its image in `ℚ`
is the Gram determinant `det (Algebra.trace ℚ E (b_i b_j))` of the trace form of `E` (Tau Ceti
`Algebra.algebraMap_regularDiscr` for the inclusion of `Λ` in `E`, with
`Algebra.regularDiscr_eq_discr` on both sides). It is not `0` (Tau Ceti
`Algebra.regularDiscr_ne_zero`; `E` is a finite product of fields, hence semisimple). For orders
`Λ ⊆ Λ'` of `E`, `disc Λ = [Λ' : Λ]² · disc Λ'`, where `[Λ' : Λ] = Nat.card (Λ' ⧸ Λ)` is the
relative index of the additive groups (Tau Ceti `Subring.regularDiscr_eq_relIndex_sq_mul`, stated
for subrings of any ring with `ℤ`-bases of one size, with `Algebra.regularDiscr_eq_discr`).
Milestones:

- **The maximal order of a product.** Let `e : E ≃ₐ[ℚ] (∀ i, F i)` be an isomorphism onto a
  finite product of number fields (8.1 obtains one from Mathlib `IsArtinianRing.equivPi`). Then
  `disc 𝓞_E = ∏ i, NumberField.discr (F i)`. Under `e`, `𝓞_E` corresponds to `∏ i, 𝓞 (F i)`
  (8.1); integral bases of the `𝓞 (F i)`, each placed in its own coordinate, form a `ℤ`-basis of
  the product; the trace of `E` is the sum of the traces of the factors (Tau Ceti
  `TauCeti.Algebra.trace_pi`, carried along `e` by Mathlib `Algebra.trace_eq_of_algEquiv`), so
  the Gram matrix of the trace form of `E` in this basis is block diagonal, with blocks the Gram
  matrices of the trace forms of the `F i` in the integral bases, whose determinants are the
  `NumberField.discr (F i)` (Mathlib `NumberField.discr_eq_discr`, with
  `Algebra.algebraMap_regularDiscr` for `𝓞 (F i)` in `F i`).
- **Every order.** With `e` as above and every order `Λ` of `E`,
  `disc Λ = (index Λ)² · ∏ i, NumberField.discr (F i)`, with `index Λ = Nat.card (𝓞_E ⧸ Λ)` as
  in 8.1: the library formula for `Λ ⊆ 𝓞_E` and the product formula. In particular
  `|disc Λ| = (index Λ)² · ∏ i, |NumberField.discr (F i)|`. `Λ` need not be a product of orders
  of the `F i`.
- **Comparison.** For `E = F` a number field and `Λ` the subalgebra of an `O : NumberFieldOrder F`
  (8.1), `disc Λ = O.discr` (Tau Ceti
  `TauCeti.GlobalNumberFields.NumberFieldOrder.discr_eq_discr`), and the formula for every order
  is Tau Ceti `TauCeti.GlobalNumberFields.NumberFieldOrder.discr_eq_index_sq_mul`.

For `Λ = frobeniusOrder A` the formula for every order is the identity
`disc ℤ[π, V] = zfv_index² · disc 𝓞_{E_A}` of 8.3.

*Needs:* §8.1; Tau Ceti `Algebra.regularDiscr_eq_discr`, `Algebra.algebraMap_regularDiscr`,
`Algebra.regularDiscr_ne_zero`, `Subring.regularDiscr_eq_relIndex_sq_mul`,
`TauCeti.Algebra.trace_pi`, `TauCeti.GlobalNumberFields.NumberFieldOrder.discr`,
`TauCeti.GlobalNumberFields.NumberFieldOrder.discr_eq_discr`,
`TauCeti.GlobalNumberFields.NumberFieldOrder.discr_eq_index_sq_mul`; Mathlib `Algebra.discr`,
`Algebra.discr_eq_discr`, `Algebra.trace_eq_of_algEquiv`, `IsArtinianRing.equivPi`,
`NumberField.discr`, `NumberField.discr_eq_discr`.

**Checks.**

- For `E = ℚ × ℚ` and `Λ = {(a, b) ∈ ℤ² : a ≡ b mod 2}` with basis `(1, 1)`, `(0, 2)`, the trace
  is `a + b` and the Gram matrix is `[[2, 2], [2, 4]]`, of determinant `4 = 2² · 1 · 1`, the index
  being 2. Both projections of `Λ` are `ℤ`, of discriminant 1, so a formula read off the
  projections, or one assuming `Λ = Λ₁ × Λ₂`, would give 1.
- For the Frobenius order of 8.1, `ℤ[π, V] = {(a, b) ∈ ℤ[α]² : a ≡ b mod 2}` of index 4 in
  `ℤ[α]²` with `E ≅ ℚ(√−7)²`: `disc ℤ[π, V] = 4² · (−7) · (−7) = 784`, positive though both
  field discriminants are negative. With `[ℤ[π, V] : ℤ[π]] = 2`, the library formula for nested
  orders gives `disc ℤ[π] = 2² · 784 = 3136 = 8² · 49`, the value of 8.1, which is also the
  discriminant `16 · 4 · (3² − 4 · 4)²` of `T⁴ + 3T² + 4`.
- For `E = 0` the only order is `0 = 𝓞_E`, with empty basis, discriminant `1` (the determinant
  of the empty matrix), index 1 and an empty product of field discriminants: `1 = 1² · 1`.
- For `E = ℚ[ε]/(ε²)`, which is not étale, `Λ = ℤ[ε] ⊆ Λ' = ℤ + ℤ · ε/2` has index 2; the trace
  of `ε` is 0, the Gram matrices in the bases `1, ε` and `1, ε/2` are both `[[2, 0], [0, 0]]`, and
  the library formula for nested orders reads `0 = 2² · 0`. The integral closure of `ℤ` contains
  `ℚ ε` and is not a lattice, so the nonvanishing and the formula for every order need étaleness.

### Examples

The order ℤ[2i] has index 2, conductor 2ℤ[i], one Picard class and two ideal classes.

### Dependencies

Layers 1 and 3 for the Frobenius specialization; CurvesOverFiniteFields §1.4; ClassicalArithmeticCompletion §§7.4, 7.21, 7.49; GlobalNumberFields Layer 11; AS lattices for realizability.

## Layer 9: Deligne modules, Centeleghe–Stix, and the isomorphism classes in an isogeny class

The lattice description of abelian varieties in an isogeny class: Deligne's equivalence for ordinary
varieties, the Centeleghe–Stix anti-equivalence over a prime field, and the resulting
identification of the isomorphism classes of a squarefree class with the ideal class monoid of
`ℤ[π, V]`, which is what the LMFDB's isomorphism-class pages, `size`, `is_cyclic` and
`noncyclic_primes` rest on. Sources: Deligne 1969; Centeleghe–Stix 2015; Marseglia, square-free polarized varieties, Theorems 3.2 and 4.3, pp. 5–7
(the category and ideal dictionary); Waterhouse 1969 Chapter 4 (elliptic curves)
and Chapter 7 (ordinary classes); Howe 1995 §4 for duals.

### 9.1 The category of Deligne modules

**API.**

- The category of Deligne modules has finite products, duality, and finite free Hom groups.
- Ordinarity excludes real eigenvalues; the no-real-root and admissible subcategories have even rank and positive reciprocity.
- For squarefree reciprocal P, the ideal dictionary identifies morphisms with colons and isomorphism classes with ICM(R).

A **Deligne module** for q > 1 (Conventions): a finite free `ℤ`-module `M` with `F : M →ₗ[ℤ] M` such that `F ⊗ ℚ` is
semisimple (`Module.End.IsSemisimple`), every root of `charpoly F` is a `q`-Weil number
(`IsWeilPolynomial q (charpoly F)` of CurvesOverFiniteFields 1.1), and `q • M ⊆ F(M)` (so `V := q F⁻¹` restricts to
an endomorphism of `M` with `FV = VF = q`). Morphisms are `ℤ`-linear maps commuting with `F`; the
category is additive with finite products. An **ordinary Deligne module** is one in the ordinary
subcategory below; Deligne 1969 and Howe 1995 treat only those (9.2, 10.1), while the whole
category also receives the Centeleghe–Stix modules over `𝔽_p` (9.3). On the subcategory with no
real eigenvalue, conjugate roots pair with product q, so the rank is 2g and, for ascending
coefficients cⱼ of its characteristic polynomial, qʲcⱼ = qᵍc₂ɡ₋ⱼ for 0 ≤ j ≤ 2g.
The same assertions hold on the admissible subcategory where each real eigenvalue has even
multiplicity. The general category retains the real-root objects without these assertions;
half-rank is a dimension only on the even-rank subcategory (Deligne, Theorem 7, pp. 240–241). Milestones: `Hom(M, N)` is a free `ℤ`-module of rank `#{(i, j) | α_i = β_j}`
(the
`ℚ`-intertwiners of two semisimple operators, intersected with the `ℤ`-linear maps); an **isogeny** is an
injective morphism with finite cokernel, of **degree** the index;
ordinarity means that twice the number of p-adic unit roots equals rank M, counted with multiplicity; it implies absence of real roots for q = pʳ, r > 0; the
**dual** `M^∨ := Hom_ℤ(M, ℤ)`
with `F^∨ := Vᵗ` is a Deligne module with the same characteristic polynomial (Howe 1995 §4), and
`M^{∨∨} ≅ M`. **The ideal dictionary (squarefree case):** for `P` a squarefree symmetric Weil
`q`-polynomial, `E := ℚ[T]/(P)`, `R := ℤ[π, V] ⊆ E` (8.3 with `P` in place of `P_A`): every Deligne
module with `charpoly F = P` is isomorphic to a fractional `R`-ideal `I ⊆ E` with `F = (π · )`
(`M ⊗ ℚ` is a faithful semisimple `ℚ[F]`-module of dimension `deg P`, hence `≅ E`), two ideals give
isomorphic modules iff they are isomorphic as `R`-modules (`I = xJ`), `Hom(I, J) = (J : I)`,
`End(I) = (I : I)`, and so **isomorphism classes of Deligne modules with polynomial `P` ↔ `ICM R`**
(8.6; Marseglia, square-free polarized varieties, Theorem 4.3, pp. 6–7). For non-squarefree `P` the modules are `R`-lattices in `E^n`-type
modules and the dictionary is not used by any LMFDB datum.

The **Verschiebung** of `(M, F)` for
`q ≥ 1` is the unique `ℤ`-linear `V : M → M` with `F ∘ V = q · id`: it exists and is unique
because `q M ⊆ F(M)` and `F` is injective (its determinant is nonzero, since all roots have
absolute value `√q > 0`), and then also `V ∘ F = q · id`. The
**dual** of `(M, F)` is `(M^∨, F^∨)` with `M^∨` the `ℤ`-linear dual of `M` and `F^∨` the transpose
of `V`; it satisfies the three conditions, with `V^∨` the transpose of `F`. The **ideal module**
of a fractional `R`-ideal `I ⊆ E`, for `R = ℤ[π, V]` of a squarefree Weil `q`-polynomial `P` as
above, is `(I, x ↦ π x)`, a Deligne module with polynomial `P`, and the dictionary is the
statement that `I ↦ (I, π ·)` induces a bijection from `ICM R` to the isomorphism classes of
Deligne modules with polynomial `P`.
*Needs:* 8.3, 8.6; Mathlib `Module.End.IsSemisimple`, `LinearMap.charpoly`;
CurvesOverFiniteFields §1.1.

**Checks.**

- (Verschiebung) For `1.5.ac` (`q = 5`, `P = T² − 2T + 5`), the ideal module `ℤ[2i]` has
  `F = ·(1 + 2i)` and `V = ·(1 − 2i) = 2 − F`, and `FV = VF = 5`.
- (dual) For `1.2.ac` (`P = T² − 2T + 2`), the ideal module `ℤ[i]` has `F = ·(1 + i)`,
  `V = ·(1 − i)`, and its dual has polynomial `T² − 2T + 2` again.
- (dictionary) For `1.5.ac`, `ICM(ℤ[2i])` has two classes, `ℤ[2i]` and `ℤ[i]`, so there are
  exactly two Deligne modules with polynomial `T² − 2T + 5` up to isomorphism, with
  `M/(F − 1)M ≅ ℤ/4` and `(ℤ/2)²` (9.5); for `1.2.ac` there is exactly one.
- (boundary) For `q = 2`, `(ℤ[√2], ·√2)` is a Deligne module (roots `±√2`, `2 ∈ √2 · ℤ[√2]`), with constant coefficient −2 rather than +2;
  it fails positive reciprocity and the admissibility condition, and `T² − 2` is not the polynomial of an abelian variety over `𝔽₂` (3.3: `e(T² − 2) = 2`).
- (reject) For `q = 2`, `(ℤ, F = 2)` is not a Deligne module: its root `2` does not have absolute
  value `√2`.
- At q=4, M=ℤ and F=2 satisfy the three Deligne-module conditions but have odd rank 1; the real multiplicity is 1, so admissibility fails.
- For q=5 and P=T²−2T+5, reciprocity at j=0,1,2 reads 5=5, −10=−10, 25=25.
- At q=4, F=2 on ℤ² has polynomial (T−2)², even real multiplicity 2, and constant coefficient 4=q.

### 9.2 Deligne's equivalence for ordinary abelian varieties

Fix a ring homomorphism `ε : W(K̄) → ℂ` from the Witt vectors of `K̄ = AlgebraicClosure K` (a domain
of characteristic zero and cardinality at most that of `ℂ`, so one exists). For an ordinary `A / K` let `Ã` be its
Serre–Tate canonical lift to `W(K̄)` (*Abelian schemes and arithmetic moduli* A4.9–A4.10: the unique lift
to which every endomorphism of `A_{K̄}` lifts, equivalently with `Ã[p^∞]` the product of its
étale and multiplicative parts), and `T(A) := H_1((Ã ×_ε ℂ)(ℂ), ℤ)` (A5.1 lattice uniformization:
`Ã_ℂ = ℂ^g / T(A)`), `F := H_1(π̃_A)` for the lift `π̃_A` of `π_A`. **Theorem (Deligne 1969).**
`A ↦ (T(A), F)` is an equivalence from the category of ordinary abelian varieties over `K` (with
`K`-homomorphisms) to the full subcategory of ordinary Deligne modules (9.1);
`rank T(A) = 2g`, `charpoly F = P_A` (so the eigenvalues are the `α_i`), `T(A × B) = T(A) × T(B)`,
isogenies correspond to isogenies of the same degree (`deg f = [T(B) : f T(A)]`), `T(A^∨) ≅ T(A)^∨`
(Howe 1995 §4), and `T(A_L)` for `L = 𝔽_{q^r}` is `(T(A), F^r)`. The **`p`-adic CM type** attached
to `ε` is `Φ_ε := {φ : E_A → ℂ | ε⁻¹ ∘ φ (π) has positive p-adic valuation}`, one embedding from each conjugate
pair (half the roots have positive valuation, 6.3), the datum the polarization convention (10.1)
depends on; a different `ε` changes `T` by a `p`-adic CM-type twist and the equivalence class of
the functor by an automorphism of the target, so every statement below is independent of `ε`.
Consequence for `End`: `End A ≅ End(T(A), F)`, an order of `End⁰ A ≅ End_ℚ(T(A) ⊗ ℚ, F)`
containing `ℤ[π_A, V_A]` (8.3).
*Needs:* 6.3, 8.3, 9.1; AbelianSchemesAndArithmeticModuli §A4.9, §A4.10, §A5.1; Deligne 1969.

**Checks.**

- At q=5 choose the p-adic place where v₅(1+2i)=1; it has positive valuation, whereas v₅(1−2i)=0 selects the conjugate type.
- With Φ the usual embedding, λ=i/2, ι=i and x=1, Tr(λ x̄ x)=0 and b(i,1)=Tr((i/2)(−i))=1; the unswapped formula gives −1.
- At q=2, π=i√2 has valuation 1/2 at both embeddings; neither is a unit, so the ordinary CM-type construction does not apply.

### 9.3 Centeleghe–Stix over a prime field

Let `K = 𝔽_p`. **Theorem (Centeleghe–Stix 2015).** Let `w` be a finite `Gal(ℚ̄/ℚ)`-stable set of
`p`-Weil numbers with `√p ∉ w` (so `T² − p` divides no `P_A` with roots in `w`), `AV_w` the full
subcategory of abelian varieties over `𝔽_p` with all roots of `P_A` in `w`, and
`R_w := ℤ[π, V] ⊆ E_w := ℚ[T]/(∏_{m ∈ w/∼} m)`. There is an abelian variety `A_w ∈ AV_w` with
`End A_w = R_w` (its
existence uses that `R_w` is Gorenstein, 8.4), and `A ↦ T_w(A) := Hom_{𝔽_p}(A, A_w)` with
`F(f) := π_{A_w} ∘ f = f ∘ π_A` for `f : A ⟶ A_w` is an **anti-equivalence** from `AV_w` to the category of
`R_w`-modules
that are finite free over `ℤ` — i.e. Deligne modules in the pinned sense with roots in `w`, `F`
acting with `charpoly F = P_A` — with `rank T_w(A) = 2 dim A`, isogenies ↔ finite-index inclusions
(`deg f = [T_w(A) : f^* T_w(B)]`). The covariant version is T_*(A)=T_w(A^∨)^τ,
where τ interchanges F and V; hence its Frobenius is p/T_w(π_(A^∨)), and it sends π_A
to that Frobenius (Centeleghe–Stix, arXiv:1501.02446v1, §1.7, p. 4). The classification of the isomorphism classes in an isogeny class
over `𝔽_p` is Part II F3.10 (`End⁰(A₀)^×`-orbits of finite-support lattice tuples, with F3.8 for the
endomorphism orders of a non-real simple class), consumed; 9.4 reads it as `ICM (ℤ[π, V])` for
squarefree `P_A`, and `T_w` realizes the same bijection. For ordinary `A` over `𝔽_p` both 9.2 and 9.3
apply; on the ordinary subcategory T_* is Deligne’s functor tensored with an invertible
R_w-module, and a choice of representing system makes this module trivial
(Centeleghe–Stix, arXiv:1501.02446v1, Propositions 44–45, pp. 28–29). The excluded Weil
number `√p` is a root of `T² − p`, whose simple class is the supersingular surface `(T² − p)²` of
3.3 (`q = p` is not a square); for every other `P` over `𝔽_p` the theorem applies.
*Needs:* 3.3, 8.3, 8.4, 9.1; Part II F3.8, F3.10; Centeleghe–Stix 2015 Theorem 1 and §§4–7.

**Checks.**

- For A=E² and A_w=E, composing the projection with Frobenius gives (π_E,0) on both correctly typed sides.
- At p=2, T²−2T+2 has no real roots and gives rank 2; it is included despite being supersingular.
- The real class (T²−2)² is excluded from this equivalence by √2, but remains in Honda–Tate with dimension 2.

### 9.4 Isomorphism classes in a squarefree isogeny class

For `A` with `Squarefree P_A` and (`IsOrdinary A` or `q = p`): **the isomorphism classes of abelian
varieties over `K` isogenous to `A` are in bijection with `ICM (frobeniusOrder A)`**: for ordinary
`A` by 9.2 with 9.1's ideal dictionary (the class of `B` maps to the class of the ideal `T(B)`);
for `q = p` by Part II F3.10, since for squarefree `P_A` a finite-support tuple of `π`- and
`V`-stable lattices is the family of completions of a unique fractional `R`-ideal, so the
`E_A^×`-orbits of tuples are `ICM R` (9.3's `T_w(B)` gives the same bijection). Consequences:
`isogenyClassSize A := Nat.card (ICM R) = ∑_{S overorder of R} #W_S(R) · #Pic S` (8.6), finite
(8.6), the LMFDB `size`; **every overorder `S` of `R` is `End B`
for some `B` in the class** (`S` is a fractional ideal with `(S : S) = S`; for `q = p` and simple
non-real `A` this is Part II F3.8), and the number of
isomorphism classes with `End B ≅ S` is `#W_S(R) · #Pic S`, which is `#Pic S` when `S` is
Gorenstein (8.4, 8.6), so the LMFDB's endomorphism-ring graph with labels `[index]^{#weak·#Pic}_i`
(knowl `av.fq.endomorphism_ring_notation`) is exactly the overorder lattice of 8.7 with these
counts; `B` and `B'` in the class have `B ≅ B'` iff `T(B) = x T(B')` for some `x ∈ E_A^×`; the
`ℤ[π, V]`-ideal `T(B)` is determined by `B` up to isomorphism, and the LMFDB's isomorphism-class
label records the index of `End B`, the weak class and the Picard element (the three indices are
not targets). For a non-squarefree class or a non-ordinary class with `q ≠ p`,
the finiteness of the set of isomorphism classes is consumed from *Arithmetic statistics, part I*
(Supporting constructions, “Finiteness of an isogeny class and of unpolarized classes”: the
`𝔽_q`-isomorphism classes in an isogeny class are finite in number), and no
enumeration is specified here.
*Needs:* 8.3, 8.4, 8.6, 8.7, 9.1, 9.2, 9.3; Part II F3.8, F3.10.

**Checks.**

- For trace 2 over 𝔽₅ the two ideal classes of ℤ[2i] give two isomorphism classes, one for each overorder.
- For trace 2 over 𝔽₂, R=ℤ[i] has one ideal class and the isogeny class has one isomorphism class.
- For q=4 and T²+4, the full overorder set has size 2 but only one endomorphism order occurs; this case is outside both hypotheses.

### 9.5 The group of points from the module

For `A` as in 9.4 with Deligne module `(T, F)`: **`A(K) ≃+ T ⧸ (F − 1) T`** (Deligne's equivalence
identifies `A(K) = ker(π_A − 1 ∣ A(K̄))` with the kernel of `F − 1` on `T ⊗ ℚ/ℤ`, which is
`T/(F − 1)T` by the snake lemma, exactly as in 7.2 but integrally; for 9.3 the same group arises as
the
dual of `T_w(A)/(F − 1)T_w(A)`, isomorphic to it as a finite abelian group), and more generally
`A(𝔽_{q^r}) ≃+ T / (F^r − 1) T`. Hence in the ideal dictionary `B(K) ≃+ I / (π − 1) I` for the ideal
`I` of `B`, of order `|N_{E_A/ℚ}(π − 1)| = P_A(1)` (7.1 again), and **the set of groups occurring in
the isogeny class is `{I / (π − 1) I | [I] ∈ ICM R}`**, finite; `IsCyclicClass A` and
`noncyclicPrimes A` (7.3) are computed from it, and `B(K)` depends only on `T(B)` as an abstract
`R`-module (so on the weak equivalence class and the Picard element only through the module).
Examples: `1.5.ac` has `ℤ[i]/(2i) ≅ (ℤ/2)²` and `ℤ[2i]/(2i)ℤ[2i] ≅ ℤ/4`; `2.3.b_ac` has `ℤ/12` and
`ℤ/2 × ℤ/6` (worked examples).
*Needs:* 7.1, 7.2, 7.3, 9.2, 9.3, 9.4.

**Checks.**

- For I=ℤ[2i] and π=1+2i the point quotient has Smith invariants 1,4 and is ℤ/4.
- For I=ℤ[i] and the same π, the invariants are 2,2 and the quotient is (ℤ/2)².
- For the zero module the point quotient has one element and its characteristic polynomial evaluates to 1.

### 9.6 Elliptic curves: Waterhouse's description

For `g = 1` and an isogeny class with `P = T² − aT + q`, the isomorphism classes are the
`End⁰(E)^×`-orbits of finite-support lattice tuples of AS lattices (F3.10 for `q = p`), and
Waterhouse's description reads that classification in three cases: (1) **ordinary** (`p ∤ a`): `F = ℚ(π)`
imaginary quadratic, `R = ℤ[π]` (8.3: `V = a − π`), every order `ℤ[π] ⊆ O ⊆ 𝓞_F` is `End E` for some
`E` in the class, and the curves with `End E ≅ O` form a principal homogeneous space under `Pic O`
(Waterhouse 1969 Theorems 4.2(2) and 4.5), so the class has `∑_{O ⊇ ℤ[π]} #Pic O` isomorphism
classes — this is 9.4 (quadratic orders are Gorenstein, so `#W_O = 1`), and the comparison with
EllipticCurves Layer 1's ordinary endomorphism order and *Complex multiplication and explicit reciprocity* 5.2's "ordinary
order levels" is a theorem; (2) **supersingular with `π ∉ ℚ`** (`F` imaginary quadratic, `e = 1`):
`End E` is an order containing `ℤ[π]` and maximal at `p` (Waterhouse Theorem 4.2(3)), and the
curves with `End E ≅ O` again form a `Pic O`-homogeneous space (Theorem 4.5); (3) **supersingular
with `π ∈ ℚ`** (`q` a square, `a = ±2√q`, 3.3): `End E` is a maximal order of the quaternion
algebra `D` ramified at `p` and `∞`, every maximal order occurs, and the number of isomorphism
classes in the class is the class number of `D` (Waterhouse Theorem 4.2(1), 4.5; the class number
of D means its right ideal-class count; finiteness is AS lattices, and comparison with
*Complex multiplication and explicit reciprocity* §5.2's supersingular level pairs is a target here). Group structures in the two commutative cases: E(K) ≅ O/(π − 1)O.
Prove this using the rank-two Tate realization away from p and the étale p-divisible realization
at p; in the nonordinary case π−1 is a p-adic unit, so the p-primary quotient is zero.
In the scalar quaternion case π = s ∈ ℤ, p does not divide s−1 and the rank-two Tate realization
gives E(K) ≅ (ℤ/|s−1|ℤ)², not a quotient of the rank-four quaternion order. Thus the class is cyclic
exactly when these groups are cyclic for all occurring orders. For
a quadratic order `O`, `O/(π − 1)O ≅ ℤ/n × ℤ/nm` with `n` the largest integer with `(π − 1)/n ∈ O`,
so the member with `End E = O` is non-cyclic at `ℓ` iff `ℓ ∣ (π − 1)` in `O`. Cases (2)–(3) are
stated against Tau Ceti's `WeierstrassCurve.IsSupersingular`.
*Needs:* 3.3, 7.3, 8.3, 9.4, 9.5; AS lattices, F3.10; Waterhouse 1969 Theorems 4.2, 4.5;
EllipticCurves Layer 3.

**Checks.**

- For E:y²=x³−x over 𝔽₃, the four rational points give trace 0; over 𝔽₉, π=−3 gives (ℤ/4)² of order 16.
- A maximal quaternion order has rank 4, so O/4O has 256 elements and cannot be this elliptic point group.
- For trace 2 over 𝔽₅ the two quadratic orders give ℤ/4 and (ℤ/2)², agreeing with the commutative quotient formula.

### Examples

At q=4 the rank-one Deligne module F=2 is retained, but lies outside the admissible parity theorem.

### Dependencies

Layers 5–8; AbelianSchemesAndArithmeticModuli A4.9–A4.10 and A5.1; Part II F3.8 and F3.10; AS lattices; CurvesOverFiniteFields §1.1.

## Layer 10: polarizations, principal polarizability, and Jacobians

Polarizations in the module dictionary, the predicate `has_principal_polarization`, the structure
of principally polarized abelian surfaces, Howe–Nart–Ritzenthaler, and the Jacobian counts.
Sources: Howe 1995 §4 (polarizations of Deligne modules); Marseglia, square-free polarized varieties, Theorem 5.4, pp. 9–10 (ordinary case) (the ideal form);
Howe–Nart–Ritzenthaler 2009 (Jacobians among abelian surfaces); Weil 1957 (principally polarized
surfaces); the LMFDB knowls `av.princ_polarizable`, `av.fq.jacobian`,
`av.fq.all_polarizations_product`.

### 10.1 Polarizations of Deligne modules and of ideals

**API.**

- Ordinary polarizations correspond to positive alternating forms with F,V adjoint.
- In the ordinary ideal dictionary the degree is the index of λI in the conjugate trace dual.
- The prime-field comparison retains D(I) and κ; transport preserves degree, principalness and positivity.

With the pinned convention (Howe): a **polarization** of an ordinary Deligne module `(M, F)` with
respect to `Φ := Φ_ε` (9.2) is a nondegenerate alternating `ℤ`-bilinear form `b : M × M → ℤ` with
`b(Fx, y) = b(x, Vy)` such that `b(ι x, x) > 0` for all nonzero `x ∈ M ⊗ ℝ` and every (equivalently, one) totally
imaginary `Φ`-positive `ι ∈ E ⊗ ℝ`, where `E := ℚ[F] ⊆ End_ℚ(M ⊗ ℚ)` is the étale algebra generated
by `F`, `ῑ = −ι` for its CM involution, and `Φ`-positive means `Im φ(ι) > 0` for every `φ ∈ Φ`. When
`M ⊗ ℚ ≅ E` (squarefree case) every such `b` is `b(x, y) = Tr_{E/ℚ}(λ x̄ y)` for a unique `λ ∈ E` with
`λ̄ = −λ`, and the condition is **`Im φ(λ) > 0` for all `φ ∈ Φ`** ("`λ` is `Φ`-positive"). **Theorem (Deligne's equivalence with polarizations;
Howe 1995 §4):** under 9.2, polarizations `λ : A → A^∨` of an ordinary `A` correspond to
polarizations of `T(A)` in this sense, with `deg λ = [T(A)^∨ : b(T(A))]` (`b` viewed as
the map y ↦ (x ↦ b(x,y)) from T(A) to its integral dual), principal iff `b` is unimodular. **The ideal form (squarefree `P_A`):** for
`B ↔ I`,
`B^∨ ↔ Ī^t` with `I^t := {x ∈ E | Tr_{E/ℚ}(x I) ⊆ ℤ}` the trace dual (8.4's `Λ^∨` for `I` in place of
`Λ`) and the bar the CM involution; a polarization of `B` is an element `λ ∈ E^×` with `λ̄ = −λ`,
`Φ`-positive, and `λ I ⊆ Ī^t`; its degree is `[Ī^t : λ I]`; it is **principal iff `λ I = Ī^t`**;
`(I, λ) ≅ (I', λ')` iff `I' = u I` and `λ' = λ / (u ū)` for some `u ∈ E^×`; the automorphism group
of `(I, λ)` is the group of torsion units `u` of `(I : I)` with `u ū = 1`, finite (Marseglia 2021
§4). For nonordinary prime-field classes use the following separate comparison, including the
integral duality correction. Fix the anti-equivalence T_w of §9.3, a reference variety A₀ in
the squarefree class, a polarization μ₀ on A₀, and rational markings of the other members.
Transport geometric duality to a contravariant functor D on fractional R-ideals: for I=T_w(B),
D(I)=T_w(B^∨), with its natural double-dual identification and conjugate E-action. Construct
this functor and the comparison on morphisms, retaining its integral lattices. Use compatible rational markings on the duals. Under these identifications with E,
T_w(μ₀) is a unit c₀∈E× because μ₀ is an isogeny; transport μ₀ rationally through the markings.
For each I a homomorphism μ:B→B^∨ is then multiplication by c from D(I) to I.
Prove that μ is a polarization iff c/c₀ is in E⁺ and is positive at every real embedding, and
its degree is [I:cD(I)]; it is principal iff cD(I)=I. This follows from full faithfulness,
the degree/index comparison, and AbelianSchemesAndArithmeticModuli A3.13 and A6.15's
rationalNSAmpleCone. It uses no ordinary lift (Centeleghe–Stix, Theorem 1 and §7.4, supplies
only the unpolarized functor).

For a CM-type formulation choose a CM type Φ on E and a totally imaginary τ with Im φ(τ)>0
for φ∈Φ. Such τ exists by weak approximation in the anti-invariant subspace. Put λ=τc/c₀
and retain κ=c₀/τ. Then the criterion is λ̄=−λ, Φ-positive, and κλD(I)⊆I, with equality
for a principal polarization. Prove independence under changes of rational markings, Φ, τ,
and the reference polarization by transporting c, c₀ and D(I) together. In general neither
D(I)=Īᵗ nor κ=1 is asserted. This is the prime-field polarization comparison owned here.

The number of polarizations of a
given degree on a fixed `B`, up to isomorphism, is finite: in the ordinary case the `Φ`-positive totally imaginary `λ`
with `λ I ⊆ Ī^t` of fixed index lie in finitely many orbits of `{u ū | u ∈ (I : I)^×}`
(Dirichlet's unit theorem for `(I : I)` and its real suborder). In the prime-field
comparison use κλD(I)⊆I of the same fixed index and the transported automorphism action;
the same unit-orbit argument applies to that fixed fractional lattice.
*Needs:* 8.3, 8.4, 9.1, 9.2, 9.3; Howe 1995 §4; Marseglia, square-free polarized varieties, Theorem 5.4, pp. 9–10 (ordinary case); Centeleghe–Stix 2015 §7.

**Checks.**

- For I=ℤ[i], λ=i/2 and Φ the usual embedding, λI=(1/2)ℤ[i]=Īᵗ; b(i,1)=1 and b(1,i)=−1.
- For the supersingular q=p=2 class T²+2, the corrected ratios for μ₀ and −μ₀ are 1 and −1; only the former is positive, although neither Frobenius root is a p-adic unit.
- Changing I to 2I changes λ to λ/4; Tr((λ/4) overline(2x)(2y))=Tr(λx̄y), so the polarization degree is unchanged.

### 10.2 Principal polarizability of a class

`hasPrincipalPolarization A := ∃ B, IsIsogenous A B ∧ ∃ λ : B ⟶ B^∨, IsPolarization λ ∧ IsIso λ`
(pinned; polarizations and duals from JacobianChallenge Layer E and A2.5; knowl
`av.princ_polarizable`), the LMFDB `has_principal_polarization = 1`, with `= −1` its negation.
Milestones: it is a predicate on the isogeny class (1.7);
`hasJacobian A → hasPrincipalPolarization A` (7.4); products:
`hasPrincipalPolarization A ∧ hasPrincipalPolarization B → hasPrincipalPolarization (A × B)`
(product polarization); the Weil restriction of a principally
polarized `(B, λ)` over `L` is principally polarized (`Res_{L/K} λ : Res B → Res (B^∨) ≅ (Res B)^∨`,
A6.30–A6.33 with the compatibility of Weil restriction and duals, a milestone here); for squarefree
`P_A` with `A` ordinary,
**`hasPrincipalPolarization A ↔ ∃ [I] ∈ ICM R, ∃ λ ∈ E_A^×, λ̄ = −λ ∧ Φ-positive ∧ λ I = Ī^t`**
(10.1, 9.4). For a nonordinary prime-field class replace the last equality by
κλD(I)=I with the CM type and correction data of §10.1; this gives the same existence statement
without losing the prime-field scope. Each is a decidable condition on the finite set `ICM R` (8.6) up
to the unit-orbit finiteness of 10.1; the number of principal polarizations on each `B` up to
isomorphism is finite and is the LMFDB's per-class count; the number of isomorphism classes of
principally polarized pairs `(B, λ)` in the class is finite. Howe's criteria for
simple ordinary classes are consumed through 10.4 in dimension two; no criterion in terms of `P_A`
alone is claimed in higher dimension.
*Needs:* 1.7, 7.4, 8.6, 9.4, 10.1; JacobianChallenge Layer E; AbelianSchemesAndArithmeticModuli §A2.5, AbelianSchemesAndArithmeticModuli §§A6.30–A6.33.

**Checks.**

- Every elliptic class has a principal polarization of degree 1 and is its own Jacobian class.
- At q=2 the simple ordinary class with a=−1,b=−1 has a²−b=2=q and no principal polarization.
- At q=2, a=0,b=−3 is principally polarizable but has no Jacobian, distinguishing the two predicates.

### 10.3 Principally polarized abelian surfaces

Let `(B, λ)` be a principally polarized abelian surface over `K` and `Θ ⊆ B` a theta divisor of
`λ` (an effective divisor with `φ_{𝒪(Θ)} = λ`; one exists over `K`: the line bundles `L` with
`φ_L = λ` form a torsor under `B^∨(K̄) = Pic⁰(B)`, which has a `K`-point by Lang's theorem for the
connected group `B^∨` over the finite field `K`, and `h⁰(L) = 1` (A2.4: `h⁰(L)² = deg φ_L = 1`) gives a
unique effective `Θ` in `|L|`, necessarily `K`-rational). **Trichotomy:** exactly one of (i) `Θ` is a smooth
geometrically irreducible curve `C` of genus `2` and `(B, λ) ≅ (Jac C, canonical)` (JacobianChallenge
Layer E for the Jacobian and its polarization; Weil 1957 for the converse direction `Θ` smooth ⟹
Jacobian, by Torelli); (ii) `Θ = E_1 + E_2` with `E_1, E_2` elliptic curves over `K` meeting in one
point and `(B, λ) ≅ (E_1 × E_2, product)`; (iii) `Θ` is geometrically `E + E^σ` for an elliptic curve
`E` over `L = 𝔽_{q²}` and its conjugate, and `(B, λ) ≅ Res_{L/K}(E, canonical)` (A6.30–A6.33).
Consequences: in cases (ii)–(iii) `P_B` is `P_{E_1} P_{E_2}` (reducible) resp. `P_E(T²)` (Part II F3.1d), so
**a simple principally polarized surface is a Jacobian or `Res_{L/K} E` with `P_E(T²)` irreducible**;
a Jacobian's canonical polarization is indecomposable (its theta divisor is irreducible; knowl
`av.fq.all_polarizations_product`), while (ii) is decomposable and (iii) is indecomposable over `K`
but decomposable over `L`. The elementary direction of each case is proved here (Jacobians, products
and Weil restrictions are principally polarized surfaces with the stated `P`); the exhaustiveness
is Weil's theorem, stated with its proof outline: `Θ² = 2` and `h⁰(Θ) = 1` make `Θ` a reduced
connected curve of arithmetic genus `2`, whose components are either one smooth genus-`2` curve or
two genus-`1` curves meeting transversally in one point.
*Needs:* 10.2; Part II F3.1d; JacobianChallenge Layer E; AbelianSchemesAndArithmeticModuli §A2.4, AbelianSchemesAndArithmeticModuli §§A6.30–A6.33; Weil 1957.

**Checks.**

- A genus-two Jacobian has irreducible theta divisor of square 2.
- On E₁×E₂ the two elliptic theta components meet once, giving (E₁+E₂)²=2.
- For restriction from 𝔽_(q²), the theta divisor has two geometric components interchanged by Frobenius, and P(T)=P_E(T²), with zero odd coefficients.

### 10.4 Jacobians in isogeny classes of abelian surfaces (Howe–Nart–Ritzenthaler)

`hasJacobian A` (7.4) for `g = 2`. Write `P_A = T⁴ + aT³ + bT² + qaT + q²` (symmetric, 1.3), so the
real Weil polynomial is `h = x² + ax + (b − 2q)`. **Theorem (HNR).** An isogeny class of abelian
surfaces over `𝔽_q` contains a Jacobian iff it is not in HNR's exceptional list; the list, in the
ordinary subcase, is: **(A) `A` simple and ordinary:** no Jacobian iff one of
(i) `a² − b = q`, `b < 0`, and every prime divisor of `b` is `≡ 1 mod 3`; (ii) `a = 0` and
`b = 1 − 2q`; (iii) `a = 0` and `b = 2 − 2q`. In case (A), by 10.3 the class is principally
polarizable iff it contains a Jacobian or is `Res_{𝔽_{q²}/𝔽_q} E` with `P_E(T²) = P_A` (`a = 0` and
`E / 𝔽_{q²}` of trace `−b` exists, 4.6 over `𝔽_{q²}`); (ii)–(iii) are the Weil-restriction classes
without a Jacobian (`P_A = T⁴ − tT² + q²` with `t = 2q − 1`, resp. `2q − 2`, the trace of
`E / 𝔽_{q²}`, an ordinary curve since `p ∤ t`), and a class satisfying (i) is not a Weil
restriction (`a = 0` in (i) forces `b = −q`, `p ∣ b`, not ordinary), so
**`hasPrincipalPolarization A ↔ ¬(i)` and `hasJacobian A ↔ ¬(i) ∧ ¬(ii) ∧ ¬(iii)`** for simple
ordinary surfaces. Witnesses: `2.2.ab_ab` (i), `2.2.a_ad` (ii), `2.3.a_ae` (iii) in the worked
examples; (iii) is vacuous for `p = 2`, where `p ∣ b = 2 − 2q` makes the class non-ordinary (6.2's criterion `IsOrdinary A ↔ p ∤ coeff g P_A`), so it lies outside case (A); at `q = 4` the polynomial `T⁴ − 6T² + 16` is not the characteristic polynomial of any abelian surface: its `2`-adic polygon through `(0, 4), (2, 1), (4, 0)` gives the slopes `1/4` and `3/4`, each of multiplicity `2`, while a slope with denominator `4` needs multiplicity divisible by `4` (6.3, Dieudonné–Manin), and Part II F3.2 gives its roots Honda exponent `2` (at the two places above `2`, each of local degree `2`, `inv_v = (1/4) · 2 = 1/2` and `(3/4) · 2 ≡ 1/2`), so their simple class has polynomial `(T⁴ − 6T² + 16)²` and dimension `4`. **(B) All other surfaces.** Prove the full HNR classification below, including necessity and
sufficiency over every finite field, with no ordinarity assumption. In the split case write
P=(T²−sT+q)(T²−tT+q), where s,t are elliptic traces allowed by §4.6 and |s|≥|t|. If f is the
p-rank, no Jacobian exists exactly when at least one of the following conditions holds
(HNR, arXiv:math/0607515v3, Theorem 1.2 and Table 1, pp. 1–2):

- |s−t|=1, with any p-rank.
- f=2 and s=t with t²−4q equal to −3, −4 or −7; or f=2, q=2 and {s,t}={1,−1}.
- f=1, q is a square, s²=4q and the integer s−t is squarefree (up to sign).
- f=0, p>3 and s²≠t².
- f=0, p=3, q nonsquare and s²=t²=3q; or f=0, p=3, q square and 3√q does not divide s−t.
- f=0, p=2 and 2q does not divide s²−t².
- f=0, q∈{2,3} and s=t; or f=0, q∈{4,9} and s²=t²=4q.

For a simple surface with P=T⁴+aT³+bT²+qaT+q², no Jacobian exists exactly when one of these
conditions holds (same source, Table 2, p. 2):

- a²−b=q, b<0, and every prime dividing |b| is 1 modulo 3, regardless of p-rank.
- f=2, a=0 and b=1−2q; or f=2, p>2, a=0 and b=2−2q.
- f=0, a=0, b=−q and either q square with p≡11 modulo 12, q square with p=3, or q nonsquare with p=2.
- f=0, a=0, b=−2q and q∈{2,3}.

Prove both directions of each row and existence of a smooth projective geometrically connected
genus-two curve in every allowed class outside the rows. The supporting targets are the
polarized surface trichotomy (§10.3); the principal-polarizability criterion a²−b=q, b<0 and
the prime-divisor condition as the exact failure criterion for all surfaces (HNR Theorem 1.4,
p. 3); and the following complete case divisions. For split classes build the finite-flat gluing
of elliptic curves along an anti-isometry of their n-torsion and its reducibility criterion
(HNR Theorems 3.1–3.2, pp. 6–7), then prove the ordinary-square, mixed and supersingular
existence criteria in the displayed rows (HNR Theorems 2.1–2.4, pp. 5–6, and §§4–9).
For simple classes prove the ordinary restriction-of-scalars exceptions (A) and the
supersingular existence criterion in the last two rows (HNR §§10–13). These are proof targets
here: the source theorem is not an imported axiom. The gluing construction uses finite-flat
subgroup schemes and isotropic quotients even at the characteristic prime, from
AbelianSchemesAndArithmeticModuli §§A3.3–A3.6; the supersingular branch uses the
Dieudonné classification of FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2 and the
polarizations and descent of §§10.1–10.3. In characteristics 2 and 3, prove the corresponding
supersingular genus-two existence and nonexistence rows by the characteristic-specific curve
families, including their twists: use the exact existence lists in Howe,
arXiv:math/0604413v1, Theorem 1.1, pp. 1–2, for characteristic 3, and Maisner–Nart,
arXiv:math/0408383v1, §5, Tables 1–4, pp. 22–23, for characteristic 2. Prove the
nonemptiness assertions in those lists; curve enumeration is not a target.

For clarity, the gluing targets have the following precise hypotheses. Given elliptic E₁,E₂
and a finite-flat anti-isometry ψ:E₁[n]→E₂[n], the graph quotient has its descended principal
polarization. For prime n it fails to be a Jacobian exactly when there exist 0<i<n and a
geometric isogeny φ:E₁→E₂ of degree i(n−i) with φ restricted to E₁[n] equal to iψ
(HNR Theorem 3.1, p. 6). For n=4 in characteristic different from 2 it fails exactly when
either a degree-3 geometric isogeny restricts to ψ, or there are order-2 subgroups G₁,G₂
of E₁ over the algebraic closure and a geometric isomorphism φ:E₁→E₂ such that the graph
of ψ consists of (x,φ(y)) with x,y in E₁[4], x+y∈G₁ and x−y∈G₂ (HNR Theorem 3.2,
pp. 6–7). The characteristic-prime gluing is formulated on subgroup schemes, not on their
geometric points. At n=2 and E₁=E₂ with ψ the identity, i=1 and φ the identity have degree
1=1(2−1), so the quotient polarization is decomposable; distinct elliptic isogeny classes
have no such degree-1 witness.

**Checks.**

- At q=2, s=2,t=1 the resultant is 1, so the split class is excluded; at s=t=1 the discriminant
  is −7, so the ordinary-square row excludes it as well.
- At q=2, a=0,b=−4, the simple supersingular row excludes (T²−2)², agreeing with the virtual
  count −3. At q=2, a=−3,b=5 none of the simple rows holds; the genus-two curve in the worked
  examples has counts 0,6,9 and realizes the class.
- At q=9, s=t=6 the scalar supersingular row excludes a Jacobian although the product has a
  principal polarization. At q=5, s=t=0 none of the split rows holds, so a Jacobian exists.

*Needs:* §§4.6, 7.4, 9.6, 10.1–10.3; Part II F3.1d; AbelianSchemesAndArithmeticModuli
§§A3.3–A3.6; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2; HyperellipticCurves §1
for models. HNR Theorem 1.2 is the end theorem of these targets.

### 10.5 The resultant-one obstruction

If `h_{P_A} = h_1 h_2` with `h_1, h_2 ∈ ℤ[x]` monic of positive degree, coprime, and `Res(h_1, h_2) = ±1`, then every
polarized `(B, λ)` in the isogeny class of `A` is a polarized product `(B_1, λ_1) × (B_2, λ_2)` with
`h_{P_{B_i}} = h_i`, hence **the class contains no Jacobian** (10.3: the canonical polarization of a
Jacobian is indecomposable; knowl `av.fq.all_polarizations_product`). Proof: `Res = ±1` gives
`u, v ∈ ℤ[x]` with `u h_1 + v h_2 = 1`; `η := π_B + V_B ∈ End B` (1.1) satisfies `h_{P_A}(η) = 0`
(`P_A(π) = π^g h(π + V)` and `π` is an isogeny), so `e_1 := v h_2(η)`, `e_2 := u h_1(η)` are
complementary idempotents of `End B`, `B = e_1 B × e_2 B` (Tau Ceti `prod`, the images as abelian
subvarieties, A6.3), and since `η` is fixed by the Rosati involution of `λ` (`π^† = V`, A6.21), the
`e_i` are Rosati-fixed and `λ = λ_1 × λ_2`. The statement for every `g` is proved here by this
argument. For `g = 2` it is the case `h = (x − s)(x − t)`, `|s − t| = 1`, of a class `E_1 × E_2`
with `E_1 ≁ E_2`, the first exclusion of HNR Theorem 2.1 (p. 5), which their proof in §5 (p. 10)
attributes to Serre.
*Needs:* 1.1, 1.3, 10.3; AbelianSchemesAndArithmeticModuli §A3.9, AbelianSchemesAndArithmeticModuli §A6.3, AbelianSchemesAndArithmeticModuli §A6.21; Mathlib `Polynomial.resultant`; HNR Theorem 2.1 and
§5 only for the comparison at `g = 2`.

**Checks.**

- The factorization X−2=1·(X−2) has resultant 1 but a zero-degree factor; the trace-2 elliptic class over 𝔽₅ remains its own Jacobian.
- At q=2, (X−2)(X−1) has two positive-degree factors and resultant 1, so the split surface class has no Jacobian.
- For factors X−2 and X, the resultant is 2, so the integral idempotent argument does not apply.

### 10.6 Jacobian and hyperelliptic counts

**API.**

- The curve-class count is finite and positive exactly when the class contains a Jacobian.
- The hyperelliptic count is at most the Jacobian count and equals it in genus 2.
- A basis of tricanonical sections produces a K-rational Hilbert point for every K-form when g≥2.

`jacobianCount A := Nat.card {C : smooth projective geometrically connected curve of genus g over K up to K-isomorphism // P_{Jac C} = P_A}`
(1.5 makes the condition "`Jac C` is in the class", AS Tate), finite by the following bounded-presentation theorem, proved here. For g≥2, ω_C³ is very
ample with degree 6g−6 and h⁰=5g−5; choosing a K-basis gives a closed immersion into ℙ^(5g−6)
over K with Hilbert polynomial (6g−6)n+1−g. Construct the map from the finite set of K-points
of the corresponding Hilbert scheme's smooth geometrically connected locus to K-isomorphism
classes of genus-g curves, and prove it surjective by this basis choice on each actual C/K.
Thus every K-form is covered; no assertion that points of an arbitrary atlas lift is used.
The Hilbert scheme is of finite type, so its K-points are finite. For g=0 a curve is a conic;
the finite-field point theorem makes it ℙ¹. For g=1 Lang's theorem makes every genus-one
torsor under its Jacobian trivial, and the finite set of Weierstrass coefficients gives
finiteness. The very-ampleness criterion follows from Riemann–Roch applied after imposing
any length-two subscheme, including a double point (AlgebraicCurves Layers 4–5 and 12;
SchemeAndStackFoundations §4.14 for Hilbert schemes).
`hypCount A` the same over hyperelliptic curves (`HyperellipticCurves`' predicate; for `g = 2`
every curve is hyperelliptic, so `hypCount = jacobianCount`); `hasJacobian A ↔ 0 < jacobianCount A`.
The LMFDB's `jacobian_count` and `hyp_count` are the values of these definitions; its `curves`
(the stored list of equations) and the completeness of that list are not targets. The theorems
here are the definitions, their finiteness, and the per-curve check
`P_{Jac C} = P_A` through 1.5 (for a hyperelliptic model `y² + h y = f`, `P_{Jac C}` is determined by
`#C(𝔽_q), …, #C(𝔽_{q^g})`, 1.4, which are finite computations).
*Needs:* 1.4, 1.5; AS Tate; AlgebraicCurves Layers 4–5 and 12; SchemeAndStackFoundations §4.14; Mathlib `Algebra.FiniteType`; `HyperellipticCurves` (the
hyperelliptic predicate).

**Checks.**

- For g=2 the tricanonical embedding has degree 6 in ℙ⁴ and Hilbert polynomial 6n−1.
- For g=3 it has degree 12 in ℙ⁹ and Hilbert polynomial 12n−2; a plane-model bound would miss this uniform presentation.
- At g=0 there is one finite-field form, ℙ¹; the formulas 6g−6 and 5g−6 are not used at this genus.

### Examples

At q=2, a=−3,b=5 gives a Jacobian, whereas a=0,b=−4 gives the virtual count −3.

### Dependencies

Layers 7–9; JacobianChallenge Layer E; AbelianSchemesAndArithmeticModuli A3.3–A3.6, A3.13, A6.15 and A6.30–A6.33; AlgebraicCurves Layers 4–5 and 12; SchemeAndStackFoundations §4.14.

## Layer 11: the intrinsic label prefix and the page map

### 11.1 The isogeny-class label prefix

`labelPrefix A := (g, q, [coeff 1 L_A, …, coeff g L_A])`, the dimension, the field size and the first
`g` coefficients of the `L`-polynomial (1.3): the intrinsic prefix of the monic symmetric polynomial
`P_A` in CurvesOverFiniteFields 1.4 (`c_j = (reverse P_A).coeff j`). Milestones: it is an isogeny
invariant (1.8) and **injective on isogeny classes** (CurvesOverFiniteFields 1.4: for `q > 0` the
prefix determines a monic symmetric polynomial, through the symmetry `a_{2g−j} = q^{g−j} a_j`
(`0 ≤ j ≤ g`) of 1.3; AS Tate: `P_A` determines the class),
with image exactly the coefficient lists of the polynomials Honda–Tate allows (Part II F3.2, as read
in Layer 4); the base-`26` encoding `g.q.isog`
of the list (knowl `av.fq.lmfdb_label`) and every other label component — the indices of
endomorphism rings `[index]_i`, weak equivalence classes, Deligne modules and polarizations — are
not targets. The dimension `g` and `q` are recovered from the prefix, and `p` from
`q`.
*Needs:* 1.3, 1.8; Part II F3.2, AS Tate; CurvesOverFiniteFields §1.4.

**Checks.**

- For trace 2 over 𝔽₅, the coefficient prefix is (1,5,[−2]), reconstructing L=1−2T+5T².
- For the surface T⁴−3T³+5T²−6T+4 at q=2, the prefix (2,2,[−3,5]) reconstructs the remaining coefficients −6,4.
- For dimension 0 the coefficient list is empty and L=1; the field size remains part of the prefix.

### 11.2 The page map

Every column and property of the `av.fq` pages, placed:

| LMFDB column / knowl | Milestone |
| --- | --- |
| `label` prefix `g.q.isog`; `g`, `q`, `p` | 11.1; conventions |
| `poly` (`L_A`), `av.fq.weil_polynomial`, `initial_coefficients` | 1.3 (CurvesOverFiniteFields 1.1 and 1.4 for the polynomial) |
| `abvar_counts` (`ag.fq.point_counts`), `size`-type orders `#A(𝔽_{q^r})` | 1.2, 1.4, 7.1 |
| `curve_counts` (`av.fq.curve_point_counts`) | 7.4 (1.5 for Jacobians) |
| `is_simple`, `simple_distinct`, `simple_multiplicities`, `is_squarefree` | 5.1 |
| `is_geometrically_simple`, `is_geometrically_squarefree` (`geom_squarefree`) | 5.3 |
| `geometric_extension_degree`, `endo_extensions` (the fields of definition of endomorphisms) | 5.4, 3.4 |
| `is_primitive`, `primitive_models` | 5.5 |
| `twists`, `twist_count`, `max_twist_degree` | 5.6 (the order of the stored `twists` list is not a target) |
| `number_fields`, `galois_groups` (`av.fq.number_field`, `av.fq.galois_group`) | 5.7 |
| `center`, `divalg_dim`, `brauer_invariants`, `places` (the endomorphism algebra tables) | 3.4 (Part II F1.11, F3.2 as read in Layer 3) |
| `p_rank`, `p_rank_deficit` / `p_corank`, `is_ordinary` | 6.1, 6.2, 6.3 |
| `slopes`, `newton_elevation`, `is_supersingular`, almost ordinary | 6.2, 6.3 |
| `angles` (`av.fq.frobenius_angles`), `angle_rank`, `angle_corank` | 6.5 |
| `is_cyclic`, `noncyclic_primes`, group structures (`av.fq.group_structure`) | 7.2, 7.3, 9.5 |
| `has_principal_polarization` (`av.princ_polarizable`) | 10.2 (10.4 for `g = 2`) |
| `has_jacobian`, `jacobian_count`, `hyp_count` (`av.fq.jacobian`) | 7.4, 10.4, 10.6 |
| `zfv_index`, `zfv_is_maximal`, `zfv_real_index`, `zfv_rel_disc_norm` | 8.3 |
| `zfv_is_bass`, `is_gorenstein`, `max_cohen_macaulay_type` | 8.4, 8.5 |
| `is_zconductor_sum`, `is_zfvconductor_sum`, `is_conjugate_stable`, the endomorphism-ring graph | 8.7 |
| weak equivalence classes, `#weak`, `#Pic`, singular primes, singular dimensions | 8.6 |
| `size` (isomorphism classes in the class), the isomorphism-class pages' `End`, group, polarizations | 9.4, 9.5, 10.1 |
| `av.fq.honda_tate` | Part II F3.2 (as read in Layer 4); 4.6 for `g = 1` |
| `av.fq.one_rational_point` | 7.1 (the positive-dimensional bound `q ≤ 4`); the classification is excluded above (*Additional boundaries*) |
| the enumerative indices `i`, `w`, `j`, `k` of all sub-labels; the order of the stored `twists` list; the stored `curves` list | not a target (database convention) |

### Examples

The prefix (1,5,[−2]) reconstructs the trace-2 elliptic polynomial.

### Dependencies

Layers 1 and 4; AS Tate; CurvesOverFiniteFields §1.4. The page map only indexes preceding results.

## Downstream consumers

SiegelModularForms consumes 1.3 (the `L`-polynomial, which it applies to the reduction of an
abelian surface at a good prime), and AbelianSurfacesModularity consumes 1.2, 6.1–6.3 and 10.3
(the point count, the `p`-rank and its comparison with the slopes, and the trichotomy of principally
polarized surfaces). SatoTateGroups leaves abelian varieties over finite fields to this roadmap and
cites none of its sections. None of the three supplies an input to this roadmap.
CurvesOverFiniteFields is a supplier (its Layer 1, 2.3 and 3.4), not a consumer: its 4.1 compares the geometric supersingularity of an elliptic curve with its
polynomial predicate for `q = p` and `q = p²` by polynomial identities, and the agreement for every
`q = p^r` on the traces that occur is 6.3 here (through Waterhouse's list, 4.6); that roadmap
consumes neither.

ComplexMultiplicationAndExplicitReciprocityPartII uses the formula of 8.8 in its 12.1 and 12.4: the
discriminant of the centre of the endomorphism ring of a CM point, an order in a finite product
of CM fields that need not be a product of orders, is `(index)² · ∏ |disc K_i|` in absolute value.
NeronModelsAndHeightsPartII uses 1.9 in its §1.6: (a) for the polynomial fitted to the point counts of
a good commutative group, (b) for its description by geometric Frobenius on the Tate module, and (c)
for its degree and constant term on an abelian variety.

## Worked examples

The examples use roots, factorizations, Newton slopes and multiplicative relations for angle
ranks, orders, conductors, Picard groups by the index formula of 8.2, and Smith forms of
`π − 1` for group structures. Labels are the LMFDB
isogeny-class labels `g.q.isog` (11.1).

**`1.2.ac`** — `E / 𝔽_2 : y² + y = x³ + x + 1`. `P = T² − 2T + 2`, `L = 1 − 2T + 2T²` (1.6).
`#E(𝔽_{2^r}) = 1, 5, 13, 25` for `r = 1, …, 4` (1.2; `#E(𝔽_2) = 1`, so 7.1's bound `q ≤ 4` is
satisfied); `curve_counts = abvar_counts` (1.5). Supersingular: slopes `{1/2, 1/2}`, `p`-rank `0`,
elevation `1`, angle rank `0` (6.2, 6.3, 6.5). `F = ℚ(π) = ℚ(i)` (`disc −4`, `h = 1`), Galois group
`C_2` (5.7). `ℤ[π, V] = ℤ[π] = ℤ[i]`: `zfv_index = 1` (maximal), Gorenstein, Bass, `#Pic = 1`,
`zfv_real_index = 1`, `zfv_rel_disc_norm = 4` (8.3, 8.4). Geometric extension degree `4`
(`P_{E,4} = (T + 4)²`, so `End(E_{𝔽_{16}})` is the maximal order of the quaternion algebra
ramified at `2, ∞`; 5.4, 5.2), geometrically simple (5.3): the repeated factor has Honda exponent 2,
so its simple-factor multiplicity is 2/2 = 1. Twist class `{1.2.a, 1.2.ac, 1.2.c}`
with `max_twist_degree = 8` (5.6). `q = p`: Centeleghe–Stix applies, `ICM(ℤ[i])` has one element, so
**one isomorphism class** (9.4), with `E(𝔽_2) = 0` (9.5); cyclic; primitive (5.5, `q` prime);
`has_jacobian = has_principal_polarization = 1`.

**`1.5.ac`** — `P = T² − 2T + 5`, `L = 1 − 2T + 5T²`, `q = 5`. `#E(𝔽_{5^r}) = 4, 32, 148, 640`.
Ordinary: slopes `{0, 1}`, `p`-rank `1`, elevation `0`, angle rank `1` (6.3, 6.5). `F = ℚ(i)`,
`ℤ[π, V] = ℤ[π] = ℤ[2i]`: `zfv_index = 2`, conductor `(1 + i)² = (2)` of index `4` in `ℤ[i]`,
`zfv_rel_disc_norm = 16`, `zfv_real_index = 1`, Gorenstein and Bass (quadratic), `is_zconductor_sum`
(`ℤ + 2ℤ[i] = ℤ[2i]`), `#Pic(ℤ[2i]) = 1` by the index formula `1 · 2 / (1 · 2)` (8.2, 8.3, 8.7).
Overorders: `ℤ[2i] ⊂ ℤ[i]`, both Gorenstein, `max_cohen_macaulay_type = 1` (8.5). **Two isomorphism
classes** (9.4, 9.6): `y² = x³ + x + 2` (`j = 1`) with `End = ℤ[2i]` and `E(𝔽_5) ≅ ℤ/4`
(`ℤ[2i]/(2i)ℤ[2i]`), and `y² = x³ + x` (`j = 3`) with `End = ℤ[i]` and `E(𝔽_5) ≅ (ℤ/2)²`
(`ℤ[i]/(2i)`) (9.5; 7.2 shows two isogenous varieties with different group structures). Not cyclic,
`noncyclic_primes = {2}` (7.3). Geometric extension degree `1`; twist class `{1.5.ae, 1.5.ac, 1.5.c, 1.5.e}` (the roots `±(1 + 2i)`,
`±i(1 + 2i)`; `(1 + 2i)⁴ = (2 − i)⁴ = −7 − 24i`), `max_twist_degree = 4`.

**`2.2.ad_f`** — `P = T⁴ − 3T³ + 5T² − 6T + 4`, `L = 1 − 3T + 5T² − 6T³ + 4T⁴`, `q = 2`. Simple,
irreducible, squarefree (5.1); `#A(𝔽_{2^r}) = 1, 19, 76, 171` (**one rational point**, 7.1);
`curve_counts = 0, 6, 9, 10` (7.4). Ordinary: slopes `{0, 0, 1, 1}`, `p`-rank `2`, elevation `0`;
angle rank `1` (not `2`: `α_1 α_2^{-1}`-relations exist since the class is not geometrically
simple; 6.5). `F = ℚ(√5, √−3)` (`disc 225`, `h = 1`), Galois group `C_2 × C_2` (`4T2`); real Weil
polynomial `h = x² − 3x + 1` (5.7). `ℤ[π, V] = 𝓞_F` (`zfv_index = 1`, `zfv_is_maximal`),
`[ℤ[π, V] : ℤ[π]] = 2` (8.3: `V ∉ ℤ[π]`), `zfv_real_index = 1`, `zfv_rel_disc_norm = 9 = 225 / 5²`
(8.3's identity), Gorenstein, Bass, `#Pic = 1`: **one isomorphism class**, `A(𝔽_2) = 0`, cyclic
(9.4, 9.5). Geometric extension degree `6` (`P_{A,6} = (T² + 11T + 64)²`: over `𝔽_{64}`, `A ~ E²` for
`E` of trace `−11`), so not geometrically simple and not geometrically squarefree (5.3, 5.4);
primitive. **Jacobian:** `y² + (x³ + x² + 1) y = x⁶ + x⁵ + 1` over `𝔽_2` has this `P` and `0, 6, 9`
points over `𝔽_2, 𝔽_4, 𝔽_8`, so `has_jacobian = has_principal_polarization = 1` (10.4 (A): `a = −3`,
`b = 5`, none of (i)–(iii)).

**`2.3.b_ac`** — `P = T⁴ + T³ − 2T² + 3T + 9`, `L = 1 + T − 2T² + 3T³ + 9T⁴`, `q = 3`. Simple ordinary
(slopes `{0, 0, 1, 1}`), angle rank `1`; `#A(𝔽_{3^r}) = 12, 48, 1296, 7104`;
`curve_counts = 5, 5, 44, 89`. `F = ℚ(√−3, √33)` (`disc 1089 = 33²`, `h = 1`), Galois `C_2 × C_2`,
`h_P = x² + x − 8` (`disc 33`). `ℤ[π, V]`: `zfv_index = 2`, `[ℤ[π, V] : ℤ[π]] = 3`, conductor `𝔣` of
index `4` in `𝓞_F` (a prime
of norm `4` above `2`), `is_zconductor_sum` (`ℤ + 𝔣 = ℤ[π, V]`),
`zfv_rel_disc_norm = 4 = (4 · 1089) / 33²`, `zfv_real_index = 1`, Gorenstein, `#Pic(ℤ[π, V]) = 1`
(index formula `1 · 3 / (1 · 3)`);
overorders `ℤ[π, V] ⊂ 𝓞_F` only (`𝓞_F / ℤ[π, V] ≅ ℤ/2`), both Gorenstein, so Bass and
`max_cohen_macaulay_type = 1` (8.4, 8.5). **Two isomorphism classes** (9.4): `End = ℤ[π, V]` with
`A(𝔽_3) ≅ ℤ/12`, and `End = 𝓞_F` with `A(𝔽_3) ≅ ℤ/2 × ℤ/6` (9.5); `noncyclic_primes = {2}` (7.3).
Geometric extension degree `3` (`P_{A,3} = (T² + 8T + 27)²`). **Jacobian:** `y² = 2x⁵ + 2x⁴ + x³ + x`
over `𝔽_3` has this `P` (and `5, 5, 44` points), so `has_jacobian = 1`.

**`2.2.a_ae`** — `P = (T² − 2)², L = 1 − 4T² + 4T⁴`, `q = 2`: the simple supersingular surface of 3.3
(`m_A = T² − 2`, `e = 2`, `F = ℚ(√2)`, `End⁰` the quaternion algebra over `ℚ(√2)` ramified at the two
real places, `divalg_dim = 4`; `brauer_invariants` at the place above `2`: `0`). Simple, hence
`is_squarefree = true`, but `P_A` is **not squarefree** as a polynomial (the Decomposition
convention's example): Layers 8–9 do not apply and there is no `ℤ[π, V]` or isomorphism-class
data; `is_geometrically_squarefree = false` (`A_{𝔽_4} ~ E²`). Slopes `{1/2}^4`,
`p`-rank `0`, elevation `2 = g(g+2)/4`, angle rank `0`; `#A(𝔽_{2^r}) = 1, 1, 49, 81`;
`curve_counts = 3, −3, 9, 1`, so **`has_jacobian = −1`** by 7.4 (the boundary check for a negative
virtual count). `P_{A,2} = (T − 2)⁴`: `A_{𝔽_4} ~ E²` for `E = 1.4.ae`, geometric extension degree `2`,
not geometrically simple (5.2, 5.3). Galois group of `P`: `C_2`.

**`1.4.ae`** — `E / 𝔽_4 : y² + y = x³ + ω`, `P = (T − 2)²`, `π_E = 2`: the real case `F = ℚ`, `e = 2`
of 3.3; `End⁰` the quaternion algebra over `ℚ` ramified at `{2, ∞}`, `divalg_dim = 4`, geometric
extension degree `1` (all endomorphisms defined over `𝔽_4`). `#E(𝔽_{4^r}) = 1, 9, 49, 225`. **Primitive
as an isogeny class** although `P = weilPower (T² − 2) 2`: the separating example of 5.5.

**Rejected and boundary polynomials.** `T² − 7T + 49` over `𝔽_{49}`: a Weil polynomial, irreducible,
`F = ℚ(√−3)`, `7` splits, `inv_v = (1/2) · 1 = 1/2` at both primes above `7` (Part II F1.11), so `e = 2` and
**no elliptic curve over `𝔽_{49}` has trace `7`** (Part II F3.2, 4.6: `p = 7 ≡ 1 mod 3`); its square
`(T² − 7T + 49)² = T⁴ − 14T³ + 147T² − 686T + 2401` is the simple supersingular surface
`2.49.ao_fr`.
`T² − 2` over `𝔽_2`: irreducible Weil, not a `P_A` (`e = 2`); `2.2.a_ae` is its square.
`T⁴ − 3T² + 4 = 2.2.a_ad` (`a = 0`, `b = −3 = 1 − 2q`): simple ordinary, **principally polarizable
but no Jacobian**
(10.4 (ii): it is `Res_{𝔽_4/𝔽_2} E` for `E / 𝔽_4` of trace `3`, 10.3 (iii)).
`T⁴ − T³ − T² − 2T + 4 = 2.2.ab_ab` (`a = −1`, `b = −1`, `a² − b = 2 = q`): simple ordinary,
**neither principally polarizable
nor a Jacobian** (10.4 (i)). `T⁴ − 3T³ + 6T² − 6T + 4 = (T² − 2T + 2)(T² − T + 2) = 2.2.ad_g`: split,
`s = 2`, `t = 1`, `Res(x − 2, x − 1) = 1`, **no Jacobian** by 10.5; likewise
`2.3.d_i = (T² + T + 3)(T² + 2T + 3)`.


## Ordering

```
Layer 1 (Frobenius, L-polynomial, isogeny relation)                      ← Part II F0.2, F0.5
  ├── Layer 2 (Tate module, endomorphism field)                          ← Part II F0, F1, AS Tate
  │     ├── Layer 3 (real classes, display data of End⁰)                 ← Part II F1.11, F3.2
  │     │     └── Layer 4 (Waterhouse's list)  ──┬── Layer 5 (decomposition, geometric data, twists)
  │     │                                        └── Layer 6 (p-rank, Newton polygon, angle rank)
  │     └── Layer 7 (group of points)              [7.3 also uses 9.5 only for computation]
  └── Layer 11 (label prefix, page map)
Layer 8 (orders in étale algebras, ℤ[π, V])   — independent of Layers 1–7 except 8.3's use of 3.4
  └── Layer 9 (Deligne modules, Centeleghe–Stix, isomorphism classes)  ← 5, 6, 8, A4.9–A4.10, Part II F3.8–F3.10
        └── Layer 10 (polarizations, Howe–Nart–Ritzenthaler, Jacobians) ← 9, Part II F3.1d, JacobianChallenge E
```

Layers 1 and 8 can start at once (8.1–8.2 and 8.4–8.6 need nothing from Layers 1–7); Layer 2 after
1; Layers 3 and 7 after 2, in parallel; 4 after 3; 5 and 6 after 4, in parallel; 9 after 5, 6 and
8; 10 after 9; 11 after 1 and 4. Layers 2–6 and 9–11 read AS Tate, AS lattices and Part II F3.2 (Honda–Tate) wherever they use those theorems. The external inputs with the longest
lead time are DWP.1 (every layer), A6 (Layers 1–3), Part II F0–F3 (Layers 2–6 and 9–11) and
A4.9–A4.10 (9.2 only); CurvesOverFiniteFields Layer 1 is read wherever a milestone applies a
polynomial invariant to `P_A` (Layers 1, 3–9 and 11); Layer 8 depends on none of the long-lead
inputs.

## Provenance

This section is secondary: it maps milestones to existing Lean formalizations, consulted as proof
sources and not as specifications, and prescribes nothing. Both repositories are Apache-2.0
licensed, and a proof adapted from them rather than rewritten keeps that attribution. Neither uses
Tau Ceti's carriers (in the first, an abelian variety is a group object over `Spec K` satisfying an
abelian-variety predicate, not `AbelianVariety K`), so each statement is compared with the milestone
here before it is transported. Their overlap with this roadmap is in scheme-level inputs (most of
them consumed from the suppliers; the rest are steps of 1.2 and 7.2), in the Weil-number
predicate consumed from CurvesOverFiniteFields 1.1, and in the Weil estimate consumed from
DWP.1 §1.4, for which the second has only the Riemann hypothesis for all smooth proper schemes.

- formal-arithmetic-geometry/weil-conjectures, commit `55abf461d4688270382c9c982ac08a279e41c00b`:
  - [`AlgebraicGeometry/AbelianVariety/TateModule.lean`](https://github.com/formal-arithmetic-geometry/weil-conjectures/blob/55abf461d4688270382c9c982ac08a279e41c00b/WeilConjectures/AlgebraicGeometry/AbelianVariety/TateModule.lean)
    and [`RationalTateModule.lean`](https://github.com/formal-arithmetic-geometry/weil-conjectures/blob/55abf461d4688270382c9c982ac08a279e41c00b/WeilConjectures/AlgebraicGeometry/AbelianVariety/RationalTateModule.lean):
    `T_ℓ A ≅ ℤ_ℓ^{2g}` and `V_ℓ A ≅ ℚ_ℓ^{2g}` for a prime `ℓ` invertible in `K`, the action of
    `Gal(K̄/K)`, and, over a finite field, that the arithmetic Frobenius `σ ∈ Gal(K̄/K)` fixes no
    nonzero vector of `T_ℓ A` and that `σ − 1` is bijective on `V_ℓ A`. Its points are over `K̄`
    and A4.1's `AbelianTate` is on `K^{sep}`-points; over the finite fields here the two Tate modules
    are identified by 1.2 and 2.1, and then these are A4.1's `AbelianTate` and the first step of
    7.2; there the Frobenius is the Galois element, and its identification with `T_ℓ π_A` is
    DWP.1 §1.1.
  - [`AlgebraicGeometry/AbelianVariety/Isogeny.lean`](https://github.com/formal-arithmetic-geometry/weil-conjectures/blob/55abf461d4688270382c9c982ac08a279e41c00b/WeilConjectures/AlgebraicGeometry/AbelianVariety/Isogeny.lean):
    for `n > 0`, `[n]` is an isogeny of degree `n^{2g}` whose kernel is finite flat of order
    `n^{2g}` (JacobianChallenge Layer E, used in 1.7);
    [`Torsion.lean`](https://github.com/formal-arithmetic-geometry/weil-conjectures/blob/55abf461d4688270382c9c982ac08a279e41c00b/WeilConjectures/AlgebraicGeometry/AbelianVariety/Torsion.lean): `A(K̄)[n] ≅ (ℤ/n)^{2g}`
    for `n` prime to `p` (A4.1 on `K^{sep}`-points, transported by 1.2; used in 7.2 and 7.3).
  - [`AlgebraicGeometry/Picard/Jacobian.lean`](https://github.com/formal-arithmetic-geometry/weil-conjectures/blob/55abf461d4688270382c9c982ac08a279e41c00b/WeilConjectures/AlgebraicGeometry/Picard/Jacobian.lean): the
    Jacobian of a proper smooth geometrically connected curve over an arbitrary field, without a
    rational point, as a proper smooth geometrically integral commutative group of dimension `g`
    representing `Pic⁰` (SchemeAndStackFoundations §3.6 `jacobian`, on JacobianChallenge Layer D's
    Picard scheme; JacobianChallenge Layer E when the curve has a chosen rational point; consumed
    in 1.5 and 7.5). The identity
    `P_{Jac C} = P_F` of 1.5 is not stated in it.
  - [`ZetaLinearAlgebra/WeilNumbers.lean`](https://github.com/formal-arithmetic-geometry/weil-conjectures/blob/55abf461d4688270382c9c982ac08a279e41c00b/WeilConjectures/ZetaLinearAlgebra/WeilNumbers.lean): `q`-Weil numbers
    of weight `w`, elements algebraic over `ℚ` (`IsIntegral ℚ`; the file imposes no integrality
    over `ℤ`) all of whose complex embeddings have absolute value `q^{w/2}`, characterized through
    the roots of the minimal polynomial; at weight `1` the integral predicate of
    CurvesOverFiniteFields 1.1 used here is strictly stronger (`(3 + 4i)√2/5` has every complex
    embedding of modulus `√2` and is not an algebraic integer). The polynomial condition of
    [`WeilFactorization.lean`](https://github.com/formal-arithmetic-geometry/weil-conjectures/blob/55abf461d4688270382c9c982ac08a279e41c00b/WeilConjectures/ZetaLinearAlgebra/WeilFactorization.lean) is on reversed
    factors, whose roots have absolute value `q^{−i/2}` (the `L`-polynomial normalization of 1.3),
    and the reciprocity of [`Reciprocity.lean`](https://github.com/formal-arithmetic-geometry/weil-conjectures/blob/55abf461d4688270382c9c982ac08a279e41c00b/WeilConjectures/ZetaLinearAlgebra/Reciprocity.lean) is the
    relation `D_i · P_{2d−i}(T) = ± charpoly(F_i)(q^d T)` between the degree-`i` and
    degree-`(2d − i)` factors of a trace datum that is assumed self-dual
    (`TraceDatum.C_det_mul_P_rev_of_pairing`), not the reciprocity `α ↦ q/α` of `P_A` in 1.3
    (Part II F0.2).
- AxiomMath/Weil, commit `27cdb2049be62ee2911429b47f54774078450e32`:
  [`Defs/AlgebraicGeometry/Frobenius.lean`](https://github.com/AxiomMath/Weil/blob/27cdb2049be62ee2911429b47f54774078450e32/Weil/Defs/AlgebraicGeometry/Frobenius.lean), the
  `q`-power Frobenius of a scheme over `𝔽_q` as a morphism over `Spec 𝔽_q`, characterized as the
  identity on the underlying space and the `q`-th power on sections (the scheme Frobenius of
  SchemeAndStackFoundations §0.29 that DWP.1 §1.1 starts from); and
  [`Defs/AlgebraicGeometry/EtaleCohomology/Trace/FieldValuedPointCount.lean`](https://github.com/AxiomMath/Weil/blob/27cdb2049be62ee2911429b47f54774078450e32/Weil/Defs/AlgebraicGeometry/EtaleCohomology/Trace/FieldValuedPointCount.lean),
  point counts over Mathlib's model `FiniteField.Extension` of `𝔽_{q^n}`, compared with an
  arbitrary extension of degree `n` through `FiniteField.algEquivExtension`, which is the route of
  1.2. Its directory
  [`AlgebraicGeometry/EtaleCohomology/Trace`](https://github.com/AxiomMath/Weil/tree/27cdb2049be62ee2911429b47f54774078450e32/Weil/AlgebraicGeometry/EtaleCohomology/Trace)
  proves the Riemann hypothesis for smooth proper schemes `X` over `𝔽_q`
  (`DeligneWeilConjecture.lean`: geometric Frobenius on `H^ν(X_{K̄}, ℚ_ℓ)` is pure of weight `ν`;
  the Provenance of *Deligne weights, purity and the Weil bounds* maps it to DWP.4 §4.3). The
  repository's own files contain no result specific to abelian varieties: at `X = A`, `ν = 1` the
  theorem gives the Weil estimate of DWP.1 §1.4 only through a comparison of `H¹(A_{K̄}, ℚ_ℓ)` with
  `(V_ℓ A)^∨` carrying geometric Frobenius to the transpose of `π_A`, which they do not contain. Its
  [`AlgebraicGeometry/EtaleCohomology/Curves/RootsOfUnityAlgClosed.lean`](https://github.com/AxiomMath/Weil/blob/27cdb2049be62ee2911429b47f54774078450e32/Weil/AlgebraicGeometry/EtaleCohomology/Curves/RootsOfUnityAlgClosed.lean)
  gives `H¹(C, μ_n) ≅ Pic(C)[n]` for a smooth projective curve `C` over an algebraically closed field
  in which `n` is invertible, the first step of the Kummer isomorphism of 1.5.

## Scope and ownership

### Owned here

- **The `L`-polynomial and the point-count API.** For the `q`-Frobenius `π_A ∈ End A`
  (consumed, below), its characteristic polynomial `P_A` (consumed) and the count
  `#A(𝔽_{q^m}) = deg(1 − π_A^m) = P_{A,m}(1)` (consumed from DWP.1 §1.5): the identification of
  `A(L)` with the kernel of `1 − π_A^r` for *every* finite extension `L/K` of degree `r`, so that
  the count does not depend on a chosen model of `𝔽_{q^r}`; the `L`-polynomial
  `L_A = T^{2g} P_A(1/T)`; naturality `f ∘ π_A = π_B ∘ f` for every `K`-homomorphism; the
  Frobenius of a product and of a base change; and the comparison with Tau Ceti's elliptic
  `frobeniusIsogeny`, `pointCount` and `frobeniusTrace` (Layer 1).
- **The isogeny relation** `IsIsogenous A B`, its equivalence-relation laws, and its invariants
  (Layer 1).
- **The Galois representation on the Tate module** of `A` over `𝔽_q` and **the endomorphism
  field** (Layer 2); Tate's theorem itself and the isogeny criterion are consumed.
- **The endomorphism algebras as the LMFDB displays them**: the three real exceptional classes and
  the data `(F_i, D_i, inv_v)` of `End⁰(A_L)` for every `L` (Layer 3); the centre, dimension formula
  and local invariants of `End⁰` of a simple `A` are consumed.
- **Waterhouse's list** of the isogeny classes of elliptic curves over `𝔽_q` (Layer 4); Honda–Tate
  itself is consumed.
- **The data-bearing refinements** of an isogeny class: simple factors and multiplicities,
  squarefreeness, geometric simplicity and squarefreeness, the endomorphism field and the
  geometric extension degree, primitivity and base-change models, twists, the number field
  and Galois group of a simple class (Layer 5); the `p`-rank, Newton polygon, ordinary,
  supersingular and almost-ordinary predicates, Newton elevation, angle rank and corank *of an
  abelian variety* (Layer 6); the group `A(𝔽_q)`, its structure, cyclicity and the non-cyclic
  primes of a class, and the Jacobian obstruction the (consumed) virtual curve counts give (Layer 7).
- **The Frobenius order** `ℤ[π, q/π]`, its index, real index and relative discriminant norm,
  overorders, Bass orders, Cohen–Macaulay type, conductor-sum predicates, weak equivalence
  classes, singular primes and the dimensions at them, and the generalization of Tau Ceti's
  order library from a number field to a finite étale `ℚ`-algebra (Layer 8).
- **Deligne modules**, Deligne's equivalence for ordinary abelian varieties, Centeleghe–Stix
  for `q = p` as an equivalence of categories, Waterhouse's description of the elliptic case, the
  exact count of isomorphism classes in a squarefree isogeny class through the ideal class monoid,
  and the group structure of each member (Layer 9); the lattice classification of isomorphism
  classes is consumed.
- **Principal polarizability of an isogeny class**, Howe's description of polarizations of
  Deligne modules, the structure of principally polarized abelian surfaces, Howe–Nart–Ritzenthaler,
  and the Jacobian and hyperelliptic counts (Layer 10).
- **The intrinsic label prefix** `g.q.P_A` and the page map (Layer 11).

### Not owned here

- **Abelian varieties over a general field**: rigidity, duals, polarizations, the Rosati
  involution, degrees, characteristic polynomials of endomorphisms, finiteness of `Hom`,
  Poincaré reducibility, semisimplicity of `End⁰`, Rosati positivity, Albert's classification
  (*Abelian schemes and arithmetic moduli* A6, *PEL moduli* M0, JacobianChallenge Layer E).
- **The `q`-Frobenius endomorphism itself** and the Weil estimate `|π| = √q`
  (*Deligne weights, purity and the Weil bounds* DWP.1, §§1.1–1.4).
- **Tate's theorem and the general lattice classification**: AS Tate and AS lattices.
  The centre, local invariants and Honda–Tate are Part II F1.11 and F3.2.
- **The Tate conjecture over number fields** and the finiteness theorems of Faltings
  (`FaltingsFinitenessAndIsogenyTheorems` R28.4–R28.5).
- **Zeta functions of curves and their bounds**: FunctionFieldArithmetic §§5.3–5.4 and
  SchemeAndStackFoundations §5.11; the curve-specific Serre and Ihara refinements are outside
  this roadmap.
- **Weil polynomials as polynomials** — the predicate, symmetry
  and the real Weil polynomial, slopes, `p`-rank, ordinarity, supersingularity and elevation, angles
  and angle rank, the number field and Galois group, the factorization predicates, Weil powers,
  polynomial twists, Weil roots, geometric irreducibility and the geometric extension degree, the
  virtual point counts and the Jacobian-compatibility conditions — are CurvesOverFiniteFields
  Layer 1 (its 1.1–1.11) and 3.4, consumed by section; nothing polynomial-level is defined here,
  and every milestone below applies those objects to `P_A`.
- **Counting and distribution**: `#A_g(𝔽_q)`, masses, equidistribution of Frobenius angles
  (`ArithmeticStatisticsPartI`, `ArithmeticStatisticsPartVIII`); **Sato–Tate groups** and the
  Galois endomorphism types of abelian varieties over number fields (`SatoTateGroups`).
- **Enumerative indices and stored lists**: see *Explicit scope exclusions*. The intrinsic
  prefixes are Layer 11.
- **Dieudonné theory, `p`-divisible groups, crystalline cohomology**: the Newton polygon of `A`
  is defined here through `P_A`, and the one geometric comparison (6.2) is stated against the
  `p`-divisible group supplier of *Abelian schemes and arithmetic moduli* A4.5 and the
  Dieudonné–Manin classification it names; no Dieudonné module is constructed here.
- **Gorenstein and Bass orders in a quaternion algebra**: `QuaternionArithmetic` (its 2.2,
  2.5, with the even Clifford correspondence and the Eichler symbol). 8.4 here and 2.2 there are
  the two instances — commutative étale, quaternion — of one definition (the codifferent, here the
  trace dual, is invertible) for orders in a finite-dimensional semisimple algebra, which no
  roadmap states in that generality; each owns its instance.
- **Genus-2 curves and their invariants** (Igusa–Clebsch, automorphism groups,
  hyperellipticity in genus `≥ 3`): `HyperellipticCurves`. Layer 10 uses only
  "the Jacobian of a smooth projective curve of genus `g` over `𝔽_q`" from JacobianChallenge and,
  for a curve without a rational point, SchemeAndStackFoundations §3.6.
- **The comparison of the étale cohomology of a curve with the torsion of its Jacobian**: the
  Kummer sequence and Hilbert 90 on every scheme are SchemeAndStackFoundations §2.11, and the
  Jacobian of a curve with no rational point is its §3.6; on `C_{K^{sep}}` they give the Kummer
  isomorphism `H¹(C_{K^{sep}}, μ_{ℓⁿ}) ≅ J[ℓⁿ](K^{sep})`. The untwisted finite-level form
  `H¹(C_{K^{sep}}, ℤ/ℓⁿ) ≅ Hom(J[ℓⁿ](K^{sep}), ℤ/ℓⁿ)` is InverseGaloisAndArithmeticFundamentalGroups
  §IG.0.T1, and its rational form `H¹(C_{K̄}, ℚ_ℓ) ≅ (V_ℓ J)^∨`, with geometric Frobenius of
  characteristic polynomial `P_{π_J}`, is DWP.1 §1.7. 1.5 specializes SchemeAndStackFoundations
  §§2.11 and 3.6 to `C_{K^{sep}}`, consumes DWP.1 §1.7, uses §IG.0.T1 only through DWP.1, and
  proves no other comparison of cohomology with torsion.

### Additional boundaries

- **Abelian varieties over a general field** (duals, polarizations, Rosati, degrees, Poincaré
  reducibility, Hom finiteness, Albert): *Abelian schemes and arithmetic moduli* A2–A3, A6 and
  *PEL moduli* M0; consumed in Layers 1–3 and 10.
- **Tate's theorem over a finite field, Honda–Tate and the lattice classification of isomorphism
  classes**: AS Tate and AS lattices, with Honda–Tate from Part II F3.2; consumed in Layers 1–6 and 9–11.
- **The `q`-Frobenius as an endomorphism and `|π| = √q`**: *Deligne weights, purity and the Weil
  bounds* DWP.1. Every Lean statement here that would mention `π_A` is stated in prose until that
  object is importable; `Suggested.lean` covers the carriers that do not need it (Waterhouse and the deep ideal-theoretic results).
- **Dieudonné theory and `p`-divisible groups**: A4.5 and `FiniteFlatGroupsAndIntegralPadicHodgeTheory`
  R07, with the slopes over a finite field from CrystallineCohomology §CR.4.7; used in 6.2–6.3 and 10.4 by citation only (Part II F1 builds the comparison at `p`).
- **Zeta functions of curves and the Riemann hypothesis for curves**: FunctionFieldArithmetic
  Layer 5, with the reversal convention of §1.5; 1.5 identifies
  `P_{Jac C}` with that Weil polynomial.
- **CM lifting and the Shimura–Taniyama formula** (Honda's existence inputs): *Shimura varieties*
  §§5.5–5.8, assembled in Part II F3.1a–F3.1c.
- **Counting and distribution** (`#A_g(𝔽_q)`, masses, Lipnowski–Tsimerman, equidistribution of
  angles, the finiteness of isomorphism classes in a non-squarefree class):
  `ArithmeticStatisticsPartI`, `ArithmeticStatisticsPartVIII`.
- **The Madan–Pal classification** of simple isogeny classes with one rational point (knowl
  `av.fq.one_rational_point`): only the positive-dimensional bound `q ≤ 4` (7.1) is here.
- **Principal polarizability criteria in dimension `≥ 3`** in terms of `P_A` alone: none claimed;
  10.2 gives the decidable ideal-theoretic criterion for squarefree ordinary or prime-field classes.
- **Sato–Tate groups and Galois endomorphism types** (`SatoTateGroups`); **endomorphism algebras
  over number fields** (same).
- **Curve invariants** (Igusa–Clebsch, automorphism groups, hyperellipticity in genus `≥ 3`,
  equations of curves): `HyperellipticCurves`; 10.6 uses only "`C` has genus `g` and `P_{Jac C} = P_A`".
- **General quaternion arithmetic**: outside this roadmap; §9.6 uses the finite ideal-class set
  supplied by AS lattices and the supersingular level pairs of ComplexMultiplicationAndExplicitReciprocity §5.2.
- **Label components beyond the intrinsic prefix, orderings fixed by convention, stored lists, and
  the completeness of database tables** are not targets: the indices `i`, `w`, `j`, `k` in
  sub-labels, the order of simple factors on a page and of the `twists` list, the stored `curves`
  list and the certification of `jacobian_count` and `hyp_count` against it, and the base-`26`
  encoding. The prefix `g.q.isog` is 11.1, and the counts are defined in 10.6.
- **The LMFDB value `0` ("unknown")** of `has_principal_polarization` and `has_jacobian`: not a
  mathematical statement; the predicates here are `Prop`s.

## Exact supplier contracts

### From Mathlib

- Finite fields: `Finite K`, `Fintype.card`, `Nat.card`, `GaloisField p n`, `FiniteField.card`,
  `ringChar`, `frobenius K p`, `CharP`, `ExpChar`; `AlgebraicClosure K`, `SeparableClosure`;
  `FiniteField.Extension K p n` and `FiniteField.algEquivExtension` (every extension of `K` of
  degree `n` is `K`-isomorphic to that model; `Mathlib/FieldTheory/Finite/Extension.lean`).
- Polynomials: `Polynomial.Monic`, `roots`, `aroots`, `rootSet`, `reverse`, `Polynomial.Gal`,
  `galActionHom`, `Polynomial.splittingField`, `Squarefree`, `Irreducible`,
  `UniqueFactorizationMonoid.normalizedFactors`, `Polynomial.mahlerMeasure` and
  `finite_mahlerMeasure_le` (through CurvesOverFiniteFields 1.3 and FaltingsFinitenessAndIsogenyTheorems
  R28.5.1).
- Linear algebra: `LinearMap.charpoly`, `Matrix.charpoly`, `Module.End.IsSemisimple`,
  `Module.finrank`, `Module.Free`, `Module.Finite`, `AddCommGroup.equiv_directSum_zmod_of_finite`,
  `Submodule.IsFullLattice`, `Submodule.span`, `FractionalIdeal`, `ClassGroup`, `IsDedekindDomain`,
  `IsLocalization.AtPrime`, `Ideal.IsMaximal`, `IsArtinianRing.equivPi`,
  `IsArtinianRing.isField_of_isReduced_of_isLocalRing`.
- Number fields: `NumberField`, `𝓞 K`, `NumberField.discr`, `InfinitePlace`, `IsReal`,
  `IsComplex`, `IsTotallyReal`, `IsTotallyComplex`, `IsCMField` with `complexConj` and
  `K⁺` (`Mathlib/NumberTheory/NumberField/CMField.lean`), `HeightOneSpectrum`,
  `adicCompletion`, `Padic`, `PadicInt`, `padicValRat`, `ClassGroup`, `classNumber`,
  `Units.rank`, `Algebra.trace`, `Algebra.norm`.
- Algebras: `Algebra.IsCentral` together with `IsSimpleRing` (Mathlib's spelling of "central
  simple algebra"; `CSA K` bundles them), `IsSemisimpleRing`,
  `isSemisimpleRing_iff_pi_matrix_divisionRing`, `Subalgebra.center`, `Algebra.adjoin`,
  `BrauerGroup`, `IsBrauerEquivalent` (`Mathlib/Algebra/BrauerGroup/Defs.lean`),
  `Algebra.Etale`, `IsReduced`, `IsArtinianRing.equivPi` (a reduced Artinian ring is the product
  of its residue fields), `TensorProduct`, `Matrix`.
- `Complex.arg`, `Real.pi`, `Complex.abs`, `Module.rank` over `ℚ`.


### From Tau Ceti

- `TauCeti.AlgebraicGeometry.AbelianVariety.Basic`: `AbelianVariety K`, `dim`, `zeroSection`,
  `baseChange` with the invariance of `dim` under base change; `.../End/Basic`: `End A` as a ring with `toHom`, `ofHom`,
  `mulBy`, `congr`; `.../End/BaseChange`: `End.baseChange : End A →+* End (A.baseChange L)`;
  `.../Isogeny`: `IsIsogeny`, `isogenies` as a multiplicative morphism property respecting
  isomorphisms, `IsIsogeny.baseChange`; `.../Product`: `prod`, `fst`, `snd`, `lift`, finite
  products; `.../Hom/BaseChange`: `Hom.baseChange`, `baseChangeFunctor`; `.../MorphismGroup`:
  the commutative group `A ⟶ B`, `leftComp`, `rightComp`.
- `TauCeti.Algebra.Module.Torsion.TateModule`: `TateModule p A` for an additive group, with
  `proj`, `lift`, `map`, `mapLinearMap`, the `ℤ_[p]`-module structure, the profinite topology.
- `TauCeti.NumberTheory.NumberField.Global.Orders.*`: `NumberFieldOrder K`, `maximalNumberFieldOrder`,
  `conductor`, `index`, `discr`, `discr_eq_index_sq_mul`, `natCast_index_mem_conductor`,
  `multiplierRing`, `IsProperFractionalIdeal`, `invertibleProperFractionalIdeals`, `Pic`, `mkPic`,
  `NarrowPic`, `narrowToPic`, `IdealClassMonoid` with `multiplierRing`, `IsProper`,
  `picEquivUnits`, `Hom`, `mapFractionalIdeal`, `mapPic`, `integralIdealsAwayConductor`,
  `integralIdealsAwayConductorEquiv`.
- `TauCeti.AlgebraicGeometry.EllipticCurve.*`: `WeierstrassCurve.pointCount` (all `F`-points of
  the projective model), `WeierstrassCurve.frobeniusTrace` (`q + 1 − pointCount`),
  `hasse_bound`, `frobeniusIsogeny` with its degree and separable degree, `Isogeny.degree`.
- `TauCeti.Algebra.CentralSimple.*` and `TauCeti.Algebra.BrauerGroup.*`: the tensor-product
  group law, base change, splitting, quaternion classes, the real Brauer group, Wedderburn,
  Skolem–Noether, centralizers, degree and index.
- `TauCeti.NumberTheory.NumberField.ComplexConjugation.CMField`: CM fields and their involution.
- `TauCeti.RingTheory.Discriminant.Regular`: `Algebra.regularDiscr_eq_discr`,
  `Algebra.algebraMap_regularDiscr`, `Algebra.regularDiscr_ne_zero`,
  `Subring.regularDiscr_eq_relIndex_sq_mul`; `TauCeti.RingTheory.NormTrace.Pi`:
  `TauCeti.Algebra.trace_pi` (used in 8.8).
- `TauCeti.AlgebraicGeometry.GroupScheme.Lang.Surjective`: `TauCeti.GroupScheme.surjective_langMap`
  (the Lang map of a geometrically connected commutative group scheme locally of finite presentation
  over a finite field is surjective); `TauCeti.Algebra.AlgebraicGroup.MultiplicativeType.Cocharacter`:
  `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterLattice` and
  `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterGaloisRepresentation` (the geometric
  cocharacters of a group of multiplicative type, with the contragredient of the Galois action on
  characters); `TauCeti.Algebra.AlgebraicGroup.DiagonalizableGroup.Scheme.Points`:
  `TauCeti.DiagonalizableGroup.schemePointsMulEquiv` (the `A`-points of a diagonalizable group
  scheme are the homomorphisms from its character group to `Aˣ`). Used in 1.9.

### From supplier roadmaps

- From Tau Ceti: `AbelianVariety K`, `AbelianVariety.End A` (the ring `Additive (A ⟶ A)`),
  `mulBy`, `IsIsogeny`, `prod`, `fst`, `snd`, `lift`, `baseChange`, `End.baseChange`,
  `Hom.baseChange`; `TateModule p G` with its `ℤ_p`-module structure and topology; the orders
  library `GlobalNumberFields.NumberFieldOrder` with `conductor`, `index`, `discr`,
  `multiplierRing`, `IsProperFractionalIdeal`, `invertibleProperFractionalIdeals`, `Pic`,
  `NarrowPic`, `IdealClassMonoid`, `Hom`, `mapPic`, `integralIdealsAwayConductor`; the elliptic
  `frobeniusIsogeny`, `WeierstrassCurve.frobeniusTrace`, `WeierstrassCurve.pointCount`,
  `hasse_bound`; `BrauerGroup` with `TauCeti.BrauerGroup.instCommGroup`, `CSA`, `quaternionClass`
  and the central simple algebra library `TauCeti/Algebra/CentralSimple/`. Pinned order and elliptic declarations, by file:
  `TauCeti/NumberTheory/NumberField/Global/Orders/Gorenstein.lean` (`NumberFieldOrder.traceDual`
  and `NumberFieldOrder.IsGorenstein`, the trace dual being invertible), `.../Orders/Lattice.lean`
  (a nonzero fractional ideal of an order is a free `ℤ`-module spanning the field),
  `.../Orders/Quadratic/Basic.lean` (`isProperFractionalIdeal_iff_isUnit_of_finrank_eq_two`: the
  proper fractional ideals of an order in a quadratic field are the invertible ones) and
  `.../Orders/Gorenstein.lean` again (`NumberFieldOrder.isGorenstein_of_finrank_eq_two`: every
  order in a quadratic field is Gorenstein),
  `.../Orders/Discriminant.lean` (`discr_eq_index_sq_mul`), `.../Orders/Picard.lean` (`Pic O` is
  `ClassGroup O.toSubalgebra`, so `Pic (maximalNumberFieldOrder K)` is `ClassGroup (𝓞 K)` by
  definition), `TauCeti/Algebra/CrossedProduct/Comparison.lean` (`brauerCohomologyEquiv`),
  `TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular.lean` (`WeierstrassCurve.IsSupersingular p W`,
  `WeierstrassCurve.IsOrdinary p W`) and `TauCeti/AlgebraicGeometry/AbelianVariety/Trivial.lean`
  (`AbelianVariety.trivial` with `dim_trivial`, the dimension-zero variety). Consumed by section,
  in prose: [EllipticCurves](../EllipticCurves/README.md) Layer 3 for the trace criterion
  (`IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E`), the finiteness of `E(𝔽_q)` and the zeta
  function of an elliptic curve, and its Layer 1 for `End E` of an ordinary curve being an order
  of `ℚ(π_q)` containing `ℤ[π_q]`; GlobalNumberFields Layer 11 for the conductor-prime extension
  and contraction maps between invertible ideals of an order and ideals of the maximal order. The
  identification of `A(K)` with the fixed points of `π_A` on `A(K^{sep})`, and the comparison of
  `A(K^{sep})` with `A(AlgebraicClosure K)`, are 1.2 here.
- From *Abelian schemes and arithmetic moduli*, Layer A6: `Hom.deg` and `End.degRat` (A6.1),
  `homTateInjective` (A6.2), the abelian image (A6.3), `IsSimple`, `simpleEndDivision` (A6.4),
  `poincareReducibility` with the uniqueness of simple factors and multiplicities (A6.5),
  `homFreeFinite` (A6.7), `endQ_isSemisimple` (A6.8), `End.charpoly`, `End.charpoly_eval`,
  `End.charpoly_monic`, `End.trace`, `End.charpoly_coeff_zero` (A6.10), `charpolyTate` (A6.11),
  `traceDegreeSubfield` (A6.12), `polarizedIsogenyDegree` (A6.13), `rosatiPositivity` (A6.14),
  `reducedTraceComparison` (A6.17), `polarizedAutomorphisms` (A6.18), `polarizationOrbits`
  (A6.19), `frobeniusSemisimple` (A6.21: `π` central, `π^† π = q`, `ℚ[π]` a product of fields,
  `π` semisimple on `V_ℓ A`), `weilRestriction`, `weilRestrictionAbelian`,
  `weilRestrictionTate` (A6.30–A6.33), `QuadraticAbelianTwist` (A6.34); and its A4.1
  `AbelianTate` (`T_ℓ A = TateModule ℓ (A(K^{sep}))`, free of rank `2g`, with its continuous
  Galois action, `AbelianTate.map`, `AbelianTate.modPow`, `AbelianTate.dualPairing`; its target
  signature is `OverField.tateModule A ℓ`, Tau Ceti's `TateModule` of `OverField.geometricPoints A`,
  the morphisms `Spec (SeparableClosure K) ⟶ A` over `Spec K`, so the points are fixed on the
  separable closure and 1.2 compares them with `AlgebraicClosure K`-points) and A3.9
  `Polarization.rosati`. From its Layer A3 also: A3.4 (for `n ≠ 0` a homomorphism is divisible by
  `n` iff it kills the finite flat group scheme `A[n]`, `p` included) and A3.5 (the dual of an
  isogeny with kernel `H` is an isogeny with kernel the Cartier dual `H^D`; the Weil pairing).
- From **AbelianSchemesAndArithmeticModuliPartII** (abbreviated Part II): F0.2
  (Frobenius polynomial reciprocity and products), F0.3 (Weil numbers), F0.4 (isotropic image),
  F0.5 (point-count invariance), F1.3 and F1.5 (the characteristic polynomial and q-Frobenius
  on the p-realization), F1.11 (local invariants), F3.1a–F3.1d (Honda existence and descent),
  F3.2 (Honda–Tate with its dimension formula), F3.8 (orders in nonreal simple prime-field
  classes), and F3.10 (marked and unmarked prime-field classification, excluding the real
  Weil number √p). No prime-field lattice assertion is used over a general finite field.
- From **ArithmeticStatisticsPartI**, Supporting constructions, **Tate's theorem over a finite
  field** (abbreviated AS Tate): the integral Hom isomorphism at every prime, the rational
  commutants (opposite at p), the split-prime argument, the commutant dimension, and
  A isogenous to B iff P_A = P_B. From **Finiteness of an isogeny class and of unpolarized
  classes** (abbreviated AS lattices): the general all-prime marked-lattice correspondence,
  its End⁰(A)ˣ-orbit quotient, and finiteness. At p this uses full F,V-stable W(𝔽_q)-lattices
  with the inverse contravariant action; away from p it uses Frobenius-stable Tate lattices,
  equal to the reference lattices almost everywhere. In dimension zero both sets are singletons.
- From [CurvesOverFiniteFields](../CurvesOverFiniteFields/README.md), Layer 1 (Weil polynomials as
  combinatorics on `ℤ[T]`), consumed by section and never redefined: 1.1 `IsWeilPolynomial q P`
  (monic, every complex root of modulus `√q`, `P = 1` allowed) and the `q`-Weil numbers as its
  roots, algebraic integers all of whose conjugates have modulus `√q`; 1.2 closure under products
  and monic integral factors; 1.3 finiteness in each degree and the coefficient bounds
  `|coeff j| ≤ binom(n, j) q^{(n−j)/2}`; 1.4 `IsWeilSymmetric q g P` (`natDegree P = 2g` and
  `q^j · coeff j = q^g · coeff (2g − j)`), the real Weil polynomial `realWeilPolynomial q g P`,
  written `h_P` here, with `P(T) = T^g h_P(T + q/T)` and roots in `[−2√q, 2√q]`, and the intrinsic
  prefix `(g, q, c_1, …, c_g)` of a monic symmetric polynomial; 1.5 the `±√q` dictionary (a Weil
  polynomial without real roots is symmetric, a symmetric one has even real-root multiplicities,
  and the real-rooted irreducibles are `T ∓ √q`, `T² − q`); 1.6 the Newton polygon of `reverse P`
  for the valuation `v_p / ord_p q`, its slope multiset in `[0, 1]`, `pRank p P`, `IsOrdinary q g P`
  with `isOrdinary_iff_not_dvd_coeff`, `IsSupersingular q P` (equivalent to all slopes `1/2` for
  Weil `P`), almost ordinarity and the elevation; 1.7 `frobeniusAngles P`, `angleRank P` and
  `angleRank_eq_zero_iff`; 1.8 `weilNumberField P = AdjoinRoot P_ℚ` with
  `isCMField_weilNumberField` and the native `Polynomial.Gal P_ℚ` as the Galois group; 1.9
  irreducibility, isotypy (`P_ℚ = m^e`) and squarefreeness with the multiset of monic irreducible
  factors; 1.10 `weilPower hP r` (roots `α_i^r`, `aroots_weilPower`), `weilPowerSum`, polynomial
  twists at an exponent and the twist degree, `weilRoots r P` with `weilRoots_finite`, geometric
  irreducibility and the geometric extension degree (the lcm of the orders of the root-of-unity
  ratios of roots); 1.11 `virtualCurveCount q hP r = q^r + 1 − ∑ α_i^r`,
  `virtualAbvarCount hP r = ∏ (1 − α_i^r)`, their bounds, `eq_of_virtualCurveCount_eq`,
  `eq_of_virtualAbvarCount_eq` and the Jacobian-compatibility conditions; its 3.4 for those
  conditions read against function fields; and its 2.3 for the Weil polynomial of a constant-field
  extension as a Weil power. Where a name there takes a monicity proof `hP`, this roadmap writes
  the polynomial alone (`weilPower P_A r`), `P_A` being monic (A6.10). That roadmap consumes
  nothing from this one.
- From [FunctionFieldArithmetic](../FunctionFieldArithmetic/README.md): §5.3 (`L_F(1) = h_F`) and
  §5.4 (`L_F` is the reversed characteristic polynomial of the Frobenius of the Jacobian, and
  `N_r = q^r + 1 − ∑ α_i^r`), used in 1.5 and 7.5.
- From *Deligne weights, purity and the Weil bounds*, Layer DWP.1: §1.1 the Frobenius adapter
  `AbelianVariety.frobenius A : End A` (the `q`-power scheme Frobenius of §0.29 of
  SchemeAndStackFoundations as a group endomorphism, with `deg = q^g`, Tate action equal to
  arithmetic Frobenius, and `π_{A_{𝔽_{q^m}}} = π_A^m`); §1.2 `π_A^∨ λ π_A = q λ`; §1.4 the Weil
  estimate: every root of `P_{π_A}` has absolute value `q^{1/2}` under every complex embedding;
  §1.5 the count `#A(𝔽_{q^m}) = deg(1 − π_A^m) = P_{π_A^m}(1) = ∏ (1 − a_i^m)` with its bound,
  for its model of `𝔽_{q^m}`; §1.9 `P_{π_A^m}` has roots `a_i^m`. This roadmap writes `π_A`
  for `AbelianVariety.frobenius A` and `P_A` for `End.charpoly π_A`. From the same layer, the
  Jacobian clauses for a smooth projective geometrically connected curve `C` over `K` with
  Jacobian `J`: §1.6, for the roots `a_i` of `P_{π_J}`, `#C(𝔽_{q^m}) = 1 − ∑ a_i^m + q^m` for every
  `m ≥ 1` and `Z(C, t) = P_{π_J}^{rev}(t)/((1 − t)(1 − qt))`; §1.7, for `ℓ ≠ p`,
  `H¹(C_{K̄}, ℚ_ℓ) ≅ H¹(J_{K̄}, ℚ_ℓ) ≅ (V_ℓ J)^∨`, on which geometric Frobenius has characteristic
  polynomial `P_{π_J}`. 1.5 consumes both; the Kummer isomorphism with `μ_{ℓⁿ}` coefficients that
  1.5 uses is read from SchemeAndStackFoundations §§2.11 and 3.6 (below).
- From **InverseGaloisAndArithmeticFundamentalGroups** §IG.0.T1, consumed only through the
  Jacobian clauses of DWP.1 §§1.6–1.7 in 1.5: for a smooth proper geometrically connected curve `C`
  over `K` with Jacobian `J` and a prime `ℓ ≠ p`, the finite-level comparison
  `H¹(C_{K^{sep}}, ℤ/ℓⁿ) ≅ Hom(J[ℓⁿ](K^{sep}), ℤ/ℓⁿ)` over the separable closure, compatible with
  reduction in `n`, and the curve trace `1 − Tr(H¹) + q` for the `q`-power Frobenius. No statement
  here applies it directly; its twisted counterpart with `μ_{ℓⁿ}` coefficients is the Kummer
  isomorphism of 1.5, read from SchemeAndStackFoundations §§2.11 and 3.6.
- From *PEL moduli*, M0.1 `PositiveInvolution` and M0.2 `albertTypes`: the Albert
  classification of division algebras with positive involution, used only to read off the
  shape of `End⁰(A) ⊗ ℝ`.
- From *Complex multiplication and explicit reciprocity*, 5.2: the ordinary order levels and the
  supersingular level pairs that 8.3 and 9.6 compare with for `g = 1`.
- From *Faltings finiteness and isogeny theorems*, R28.5.1 *Finitely many Weil polynomials*
  (stated in prose there, from Mathlib's `Polynomial.finite_mahlerMeasure_le`): finitely many
  monic integer polynomials of degree `n` with all roots of absolute value `r`; consumed only
  through CurvesOverFiniteFields 1.3.
- From [GlobalNumberFields](../../Completed/GlobalNumberFields/README.md) Layer 11:
  everything in the orders library named above, and the Gorenstein orders of that layer, defined
  in Tau Ceti by invertibility of the trace dual (`Orders/Gorenstein.lean`, named above).
- From [ClassFieldTheory](../ClassFieldTheory/README.md): Layer 5 `Br K`, `invMap` (normalized
  by arithmetic Frobenius, so the fundamental class of a degree-`n` unramified layer has
  invariant `1/n`); Layer 10 `finiteInvAt`, `infiniteInvAt`, `brauerSupport`, `sumLocalInv`,
  `eq_zero_of_localInv_eq_zero`, `sumLocalInv_eq_zero`, `exists_br_of_sum_eq_zero`.
- From [QuadraticFormInvariants](../QuadraticFormInvariants/README.md) 7B: the comparison
  `Additive (BrauerGroup K) ≃+ H²_cont(G_K, Kˢˣ)` characterized by
  `brauerCohomologyEquiv_crossedProductClass`. Every local invariant of a central simple
  algebra in this roadmap is `invMap` composed with this comparison at the completion.
- From [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) §7.4 and
  §7.21: `IntegralOrder.IsOrder Λ` (a `ℤ`-subalgebra of a finite-dimensional `ℚ`-algebra that
  is `Submodule.IsFullLattice ℚ`) and `IntegralOrder.IsMaximalOrder`. Layer 8 states its
  étale-algebra theorems with the hypothesis `Submodule.IsFullLattice ℚ (Subalgebra.toSubmodule Λ)`
  spelled out, which is that predicate. §7.49 *One trace-dual lattice bounds every overorder*: for
  an order `Λ` with a `ℚ`-basis `e_i ∈ Λ` and `r := det(Tr(e_i e_j)) ≠ 0`, every overorder of `Λ`
  lies in `r⁻¹ ∑_i ℤ e_i`; 8.1 consumes it for the finiteness of `𝓞_E` and of the overorders.
- From [JacobianChallenge](../JacobianChallenge/README.md) Layer E: the dual abelian variety
  and `f^∨`, polarizations `φ_L`, principal polarizations as isomorphisms, the principal
  polarization of a Jacobian, and `[n]` as an isogeny of degree `|n|^{2g}`. From its Layer D:
  the Picard scheme `Pic_{Y/k}` of a projective geometrically integral scheme over any field, with
  no rational point assumed. Its Layer E makes the neutral component `Pic⁰_{C/K}` the abelian
  variety `Jac C` of dimension `g` for a curve with a chosen rational point; for a curve without
  one this is SchemeAndStackFoundations §3.6 (below). Layer E builds the principal polarization
  of `Jac C` from theta translated by the chosen point; for a curve without a rational point
  (7.4, 10.2–10.3) it is the polarization of `Jac C_L` for a finite Galois `L/K` over which the
  smooth curve `C` has a point, which Layer E makes compatible with field extension and
  independent of the translation, hence invariant under `Gal(L/K)`; it descends to `K` along the
  faithfully flat quasi-compact surjection `(Jac C)_L → Jac C`, an effective epimorphism of
  schemes (Mathlib's `Scheme.fpqcTopology` is subcanonical), and is a principal polarization by
  Layer E's criterion over an algebraic closure. From its Layer A: `Cl(X) ≅ Pic X` on a smooth
  curve and `Pic⁰ X = ker deg`.
- From [EllipticCurves](../EllipticCurves/README.md) Layer 3: `frobeniusTrace`, the Hasse
  bound, the zeta function, the geometric predicates `IsSupersingular`/`IsOrdinary`
  (`E[p](Kˢᵉᵖ) = 0` or not in that roadmap's prose; the pinned `WeierstrassCurve.IsSupersingular`
  reads `E[p](AlgebraicClosure K)`, and the two agree over a finite field by 1.2) and the criterion
  `IsSupersingular p E ↔ p ∣ frobeniusTrace E` over a finite field.
- From **AbelianSchemesAndArithmeticModuli**, A3.13 and A6.15, rationalNSAmpleCone:
  symmetric homomorphisms are Néron–Severi classes, and relative to a polarization the ample
  cone is the positive Rosati cone in every characteristic. Section 10.1 transports this
  cone through the prime-field anti-equivalence, including its integral duality data.
- From **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, R07.2.15–R07.2.16: the integral
  consequences of the Dieudonné–Manin classification and the slope sequence of a `W`-free Dieudonné
  module over a perfect field, defined after base change to an algebraic closure; and from
  **CrystallineCohomology** §CR.4.7, *Slope decomposition on the existing isocrystal carrier*: the
  canonical decomposition of a finite-dimensional isocrystal over a perfect field into isoclinic
  parts and, over `𝔽_{p^a}`, the slopes as `v_p` of the eigenvalues of the linear `F^a` divided by
  `a`. Used in 6.2–6.3 and in the supersingular branch of 10.4.
- From **SchemeAndStackFoundations** §2.11: `hilbert90` (`H¹(X_ét, 𝔾_m) ≅ Pic(X)` for every scheme
  `X`) and `fppf_kummer_sequence` (for `n ≥ 1` the sequence `1 → μ_n → 𝔾_m → 𝔾_m → 1` is exact on
  the fppf site, and already on the étale site when `n` is invertible on `X`, giving
  `0 → Γ(X, 𝒪_X)^×/n → H¹(X, μ_n) → Pic(X)[n] → 0`), with §2.9's `muEtale`. §3.6: for a smooth
  projective geometrically connected curve `X` over a field `k`, with no rational point assumed,
  `jacobian X := Pic⁰_{X/k}` as an `AbelianVariety k` (`picardComponent_zero`, and `jacobian_dim`:
  its dimension is the genus), and `picardSheafPoints X = Pic_{X/k}(k)`, which receives `Pic(X)`
  injectively with cokernel inside `Br(k)`; this is the Jacobian of a curve without a rational
  point in 1.5, 7.4–7.5 and 10.6. §4.14: Hilbert schemes for projective space at a fixed
  Hilbert polynomial. From **AlgebraicCurves** Layers 4–5 and 12: Riemann–Roch, the degree
  criterion for very ampleness, and the function-field/smooth-projective-curve dictionary.
  Section 10.6 applies these to the tricanonical bounded presentation over the base finite field.
- For 1.9: from **NeronModelsAndSemistableAbelianVarieties** §2.3, the commutative case of
  Chevalley's theorem (a smooth connected commutative group over a perfect field is an extension of an
  abelian variety by the product of a torus and a smooth connected unipotent group); from
  **ReductiveGroupsPartII** §RG2.3.7 (b) and (c), Lang's theorem (`H¹(𝔽_q, H) = 1` for a smooth
  connected `H`, and surjectivity on `𝔽_q`-points of a quotient map of smooth groups with connected
  kernel); from
  **AdditivePolynomialsAndWoundUnipotentGroups** §§4.2–4.3, that a smooth connected unipotent group
  over a perfect field is an affine space as a scheme; from **AdelicAlgebraicGroups** §2.4, the order
  `|det(F* − 1 | X^*(T) ⊗ ℚ)|` of a torus over a finite field; from **WeightsInEtaleCohomology** §2.1,
  that geometric Frobenius acts on `V_ℓ A` as `π_A⁻¹`.

## References

- J. Tate, *Endomorphisms of abelian varieties over finite fields*, Invent. Math. 2 (1966), 134–144.
  Theorems 1–2, consumed through AS Tate and Part II F3.2 (Layers 2–3).
- W. C. Waterhouse, *Abelian varieties over finite fields*, Ann. Sci. ÉNS (4) 2 (1969), 521–560.
  Chapter 2 (the Honda–Tate statement of knowl `av.fq.honda_tate`, Layer 4), Theorem 4.1 (4.6),
  Theorems 4.2, 4.5 (9.6), Theorem 7.4 (9.4: endomorphism rings of ordinary classes are the orders
  containing `π, q/π`).
- W. C. Waterhouse, J. S. Milne, *Abelian varieties over finite fields*, Proc. Sympos. Pure Math. 20
  (1971), 53–64. §2 (supersingular structure, 6.3).
- J. S. Milne, *Abelian Varieties*, course notes v2.00. I §7 (`A[p]`, 6.1), II §1–2 (II.2.1 Honda–Tate,
  II.2.9 the endomorphism algebra; the background of Layers 2–4).
- D. Mumford, *Abelian Varieties*, 2nd ed., Oxford 1974. §16 (Riemann–Roch, 10.3 via A2.4).
- P. Deligne, *Variétés abéliennes ordinaires sur un corps fini*, Invent. Math. 8 (1969), 238–243.
  The equivalence of 9.2.
- T. G. Centeleghe, J. Stix, *Categories of abelian varieties over finite fields I: abelian varieties
  over 𝔽_p*, Algebra & Number Theory 9 (2015), 225–265; locators here use
  arXiv:1501.02446v1: Theorem 1, pp. 2–3; Theorem 11, pp. 9–10; §1.7, p. 4;
  §7.4, Propositions 44–45, pp. 28–29. The last comparison is ordinary only.
- E. W. Howe, *Principally polarized ordinary abelian varieties over finite fields*, Trans. Amer.
  Math. Soc. 347 (1995), 2361–2401. §4 (duals and polarizations of Deligne modules, 9.1, 10.1).
- E. W. Howe, E. Nart, C. Ritzenthaler, *Jacobians in isogeny classes of abelian surfaces over finite
  fields*, Ann. Inst. Fourier 59 (2009), 239–289. Locators here use arXiv:math/0607515v3: Theorem 1.2 and Tables 1–2,
  pp. 1–2; Theorem 1.4, p. 3; Theorems 2.1–2.4 and 3.1–3.2, pp. 5–7;
  Theorem 10.1, p. 22, with §§11–13 for its proof (10.4); the proof of Theorem 2.1 in §5, p. 10,
  for the case `|s − t| = 1` (10.5).
- S. Marseglia, *Computing square-free polarized abelian varieties over finite fields*, Math. Comp. 90
  (2021), 953–971; locators here use arXiv:1805.10223v3: Theorem 3.2, p. 5;
  Theorem 4.3, pp. 6–7; Theorem 5.4, pp. 9–10 (ordinary polarizations only).
- S. Marseglia, *Computing the ideal class monoid of an order*, J. London Math. Soc. 101
  (2020), 984–1007; locators use arXiv:1805.09671v3: Proposition 2.11, p. 4;
  Proposition 3.7, p. 5; Proposition 4.1, p. 6; Theorem 4.6, pp. 7–8.
- E. W. Howe, *Supersingular genus-2 curves over fields of characteristic 3*,
  arXiv:math/0604413v1, Theorem 1.1, pp. 1–2, and §5 (10.4).
- D. Maisner, E. Nart, *Zeta functions of supersingular curves of genus 2*,
  arXiv:math/0408383v1, §5, Tables 1–4, pp. 22–23 (10.4).
- A. Weil, *Zum Beweis des Torellischen Satzes*, Nachr. Akad. Wiss. Göttingen (1957), 33–53.
  Principally polarized surfaces are Jacobians or products (10.3).
- J. Neukirch, *Algebraic Number Theory*, Springer 1999. I §12 (orders, Picard group, the conductor
  exact sequence, 8.2).
- I. Reiner, *Maximal Orders*, LMS Monographs 5, 1975. §26 (Jordan–Zassenhaus, 8.6).
- LMFDB knowls `av.fq.*` as named per milestone; `lmfdb/abvar/fq/isog_class.py`, `main.py`,
  `web_abvar.py`, `stats.py` for the columns of the page map (11.2).
