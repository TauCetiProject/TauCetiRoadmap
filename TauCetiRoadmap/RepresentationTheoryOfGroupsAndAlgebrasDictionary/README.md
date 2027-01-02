# Roadmap: representation theory of groups and algebras, a dictionary

**Summary.** Recent work on the characters of finite reductive groups, on the local–global
conjectures for finite groups, on rational Cherednik algebras, on quivers with potential and on
the categories of the global geometric Langlands correspondence states its theorems in a shared
vocabulary. This roadmap is a dictionary of that vocabulary: it states each definition at the
generality the research papers use, with the basic facts and the Checks that pin it to the intended
object. An existence or independence theorem of the literature that a definition needs (Lusztig's
Jordan decomposition, the existence of spectral actions, the derived Satake equivalence) is cited
and enters only as a hypothesis or as the content of a cited Check.

The standing objects are finite Coxeter groups with their generic Iwahori–Hecke algebras; connected
reductive groups over an algebraic closure of a finite field with a Frobenius endomorphism; finite
groups with a prime `ℓ`; finite groups acting linearly on a complex vector space; finite quivers
over a field; and reductive groups over a smooth projective curve, with D-modules or
ind-constructible sheaves on their stacks. The theorems the roadmap proves about them include:

- for every Coxeter system `(W, S)`, every commutative ring `R` and every parameter `c ∈ R`, the
  coordinate `τ` on `T₁` of the Iwahori–Hecke algebra with `T_s² = c T_s + 1` satisfies
  `τ(T_x T_y) = 1` if `xy = 1` and `0` otherwise; for a finite `W` with `N` reflections this makes
  the generic degree `D_E = P_W(v²)/s_{E_v}` of an irreducible representation `E` defined, a
  rational function of `v` with value `dim E` at `v = 1`, equal to `1` for the trivial and to
  `v^{2N}` for the sign representation;
- over a field `k`, every quiver with potential `(Q, W)` whose potential has no term of degree
  less than two, up to cyclic equivalence, and whose quiver has no loops or whose field has
  characteristic other than `2`, is right-equivalent to the direct sum of a trivial and a reduced
  quiver with potential on the same vertices, and both summands are unique up to
  right-equivalence; this is what makes the reduced part well defined, and with it, for quivers
  without loops, mutation;
- for a potential `f` of order at least two in `d` loops, the corank `d − rank(C + Cᵀ)`, where `C`
  is the coefficient matrix of the quadratic part, is the number of loops of every reduced summand
  of `f` and the dimension of `𝔪/𝔪²` for the maximal ideal `𝔪` of the Jacobian algebra.

Of its nearest neighbours, Tau Ceti supplies the Iwahori–Hecke algebra of a Coxeter matrix, the
Poincaré polynomial, path algebras with their graded completion and cyclic derivatives, Clifford
obstructions and cluster mutation; DeligneLusztigTheory and ReductiveGroups supply
Deligne–Lusztig induction, geometric Lusztig series, finite reductive groups and Gelfand–Graev
representations; ModularCharactersAndBlocksPartII supplies heights, Brauer correspondents and the
Alperin–McKay predicate that the inductive conditions refine; RepresentationTheory/QuiverRepresentations
supplies the completed path algebra on which the quivers with potential live;
SpringerResolutionAndCharacteristicCycles supplies D-modules on smooth varieties and their
characteristic varieties.

The seven layers below treat Hecke algebras of finite Coxeter groups (Layer 1), characters of
finite reductive groups (Layer 2), the inductive McKay and Alperin–McKay conditions (Layer 3),
rational Cherednik algebras (Layer 4), quivers with potential (Layer 5), sheaf theories on stacks
(Layer 6) and the categories of the global geometric Langlands correspondence (Layer 7); the next
section says what each defines.

## How to read the build

Layer 1 builds Schur elements, generic degrees, `a`-invariants and Lusztig families of finite
Coxeter groups. Layer 2 defines the dual finite reductive group, rational Lusztig series, unipotent
characters, Jordan decompositions, associated cocharacters, Kawanaka data and generalized
Gelfand–Graev characters. Layer 3 defines character triples, their orders `≥`, `≥_c` and `≥_b`, and
the inductive McKay and Alperin–McKay conditions. Layer 4 defines rational Cherednik algebras of
every finite linear group, with their homogenized family. Layer 5 develops quivers with potential,
from the trace space to the splitting theorem, mutation, rigidity and corank. Layer 6 fixes the
sheaf theories on stacks and prestacks, singular support, parabolic induction on adjoint quotients
and convolution. Layer 7 defines the categories of the global geometric Langlands correspondence:
the spherical Hecke category, constant terms and cuspidality, sheaves with nilpotent singular
support, restricted and de Rham local systems, spectral actions, Whittaker coefficients and the
tempered part.

The seven layers are nearly independent. Layers 1, 2, 3, 4 and 5 use no other layer of this
roadmap; Layer 7 uses Layer 6 throughout. Each numbered section has its own *Needs:* line, so that
a later roadmap can cite one definition alone. A definition whose statement needs a research
theorem (existence of a Jordan decomposition, of the reduced part of a quiver with potential, of a
spectral action) states the theorem with its source and status; the definition is then made
relative to it, and a Check that rests on a cited theorem says so. Proposed names of definitions
are written in prose; a backticked Lean identifier is a declaration of the pinned Mathlib or Tau
Ceti (`CoxeterMatrix.HeckeAlgebra`, `IsSemisimpleRing`) or of this roadmap's `Suggested.lean`
(`heckeCanonicalTrace`, `IsRightEquivalent`), and other backticked text is mathematical notation.
`Suggested.lean` states the theorems of §§1.2, 5.7 and 5.12 with the few definitions they need.

## Conventions

1. **Characters.** Characters of finite groups are complex valued, with the pairing
   `⟨f₁, f₂⟩ = |G|⁻¹ Σ_g f₁(g) f₂(g⁻¹)` of Tau Ceti's `TauCeti.ClassFunction.characterPairing`;
   `Irr(G)` is `TauCeti.irreducibleCharacters ℂ G`. Groups acting on characters act on the left:
   `(σ · χ)(g) = χ(σ⁻¹(g))`, as in ModularCharactersAndBlocksPartII §1.1. Where `ℓ`-adic
   cohomology enters (Layer 2), `ℚ̄_ℓ` is compared with `ℂ` through a field isomorphism `ι`, as
   in DeligneLusztigTheory Layer 1.
2. **Hecke algebras.** For a Coxeter system `(W, S)` with Coxeter matrix `M`, put
   `A = ℤ[v, v⁻¹]` (Mathlib's `LaurentPolynomial ℤ`) and let `H = H(W)` be Tau Ceti's
   `CoxeterMatrix.HeckeAlgebra M (v − v⁻¹)`: generators `T_s` with `(T_s − v)(T_s + v⁻¹) = 0`
   (`CoxeterMatrix.HeckeAlgebra.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero`) and the braid
   relations, the normalization of Lusztig's *Hecke algebras with unequal parameters* §3.2 with
   `L = ℓ`, and of SpringerResolutionAndCharacteristicCycles §11.3. Put `t = v²`. The
   unnormalized generators `T′_s = v T_s` satisfy `(T′_s − t)(T′_s + 1) = 0`.
   *Witness:* for `W` of type `A₁`, `T_s` acts on the trivial module by `v` and on the sign module
   by `−v⁻¹`; then `T′_s` acts by `t` and by `−1`. Reading the trivial eigenvalue as `−v⁻¹` would
   exchange every statement about `1` and `sgn` below.
3. **Sign and length.** `ℓ` is `CoxeterSystem.length`, `N = ℓ(w₀)` the number of reflections of a
   finite `W`, and `sgn(w) = (−1)^{ℓ(w)}` (Mathlib's `CoxeterSystem.lengthParity`); for a finite
   reflection group this is the determinant of the reflection representation. `P_W(t)` is
   `TauCeti.poincarePolynomial`, `Σ_w t^{ℓ(w)}`. *Witness:* for `S₃`,
   `P_W(t) = 1 + 2t + 2t² + t³ = (1 + t)(1 + t + t²)` and `N = 3`.
4. **Paths.** Path algebras are Tau Ceti's `TauCeti.pathAlgebra` with its *later-factor-first*
   product: an arrow `a : i → j` satisfies `e_j a = a = a e_i`, and a product `a₁ a₂ ⋯ a_d` of
   arrows is nonzero exactly when the tail of `a_k` is the head of `a_{k+1}`; it is the path that
   traverses `a_d` first. This is the convention of Derksen, Weyman and Zelevinsky, *Quivers with
   potentials and their representations I*, Definition 2.1. *Witness:* the oriented 3-cycle used
   throughout Layer 5 has vertices `1, 2, 3` and arrows `c : 1 → 2`, `b : 2 → 3`, `a : 3 → 1`; then
   `abc` is a cycle at `1`, while `cba = 0`. Under the opposite (first-factor-first) product the two
   would be exchanged and every derivative below would be read backwards.
5. **Cherednik algebras.** `𝔥` is a finite-dimensional complex vector space with dual `𝔥*` and
   pairing `⟨y, x⟩ = x(y)` for `y ∈ 𝔥`, `x ∈ 𝔥*`; elements of `𝔥*` are written `x` and elements of
   `𝔥` are written `y`, so that `ℂ[𝔥] = Sym(𝔥*)` is generated by the `x`. A finite group acts on
   `𝔥*` by the contragredient action. *Witness:* for `W = ℤ/2` acting on `𝔥 = ℂ` by `−1`, with dual
   coordinates `x, y`, the defining relation of §4.2 reads `[y, x] = t − 2c s`; the relation with
   `+` in front of the sum would give `t + 2c s`, which is `H_{t,−c}`.
6. **Finite reductive groups.** `k` is an algebraic closure of a finite field of characteristic
   `p`, `G` a connected reductive group over `k` and `F` the `q`-Frobenius of an `𝔽_q`-structure
   (ReductiveGroups Layer 7a); "rational" means `F`-stable; `R_T^G` is Deligne–Lusztig induction and
   `ε_H = (−1)^{r(H)}` the sign of DeligneLusztigTheory Layer 1; `|·|_{p′}` is the prime-to-`p`
   part.
7. **Categories of sheaves.** In Layers 6 and 7 a *DG category* is a presentable stable ∞-category,
   linear over the field of coefficients `e` of §6.1 (`e = k` in the de Rham context), in the sense
   of EnhancedDerivedSheaves E5:presentability, with continuous functors and Lurie's tensor product;
   prestacks are those of QuasicoherentSheavesOnPrestacks §2.1 in the animated context, over a field
   `k` of characteristic zero unless stated otherwise. Cohomological shifts follow
   `Hⁱ(K[a]) = H^{i+a}(K)`.
8. **Cited theorems.** A theorem that the literature proves and that a definition needs is stated
   with its source and the status "cited"; it is not a target of this roadmap. A Check marked
   "(cited)" rests on such a theorem; every other Check follows from the definitions.

## Layer 1: Hecke algebras of finite Coxeter groups: Schur elements, generic degrees, `a`-invariants and families

The generic degrees of a finite Coxeter group are the Schur elements of its generic Hecke algebra,
inverted and rescaled by the Poincaré polynomial; their orders of vanishing are Lusztig's
`a`-invariants, and the families are built by induction on the group from the representations
that keep their `a`-invariant under induction. The layer works with equal parameters throughout,
on Tau Ceti's Iwahori–Hecke algebra of a Coxeter matrix.

### 1.1 Symmetrizing traces and Schur elements

Let `K` be a field and `A` a finite-dimensional `K`-algebra that is split semisimple (an
`IsSemisimpleRing` whose simple modules have endomorphism ring `K`). A **symmetrizing trace** on
`A` is a `K`-linear map `τ : A → K` with `τ(ab) = τ(ba)` for all `a, b` and whose bilinear form
`(a, b) ↦ τ(ab)` is nondegenerate. For a `K`-basis `(a_i)` of `A` let `(a_i^∨)` be the dual basis,
`τ(a_i a_j^∨) = δ_{ij}` (Mathlib's `LinearMap.BilinForm.dualBasis`). Define the **Schur element**
`s_E ∈ K` of a simple `A`-module `E` as the scalar by which the central element
`Σ_i tr(a_i, E) a_i^∨` acts on `E` (Lusztig, *Hecke algebras with unequal parameters*, §19.1 and
Proposition 19.2 (b), where it is written `f_E`).

- The element `Σ_i a_i ⊗ a_i^∨ ∈ A ⊗ A`, and with it `s_E`, does not depend on the basis; `s_E`
  depends only on the isomorphism class of `E` (Lus03, §19.1 (a) and Proposition 19.2 (b)).
- `s_E ≠ 0`, and `τ = Σ_E s_E⁻¹ tr(−, E)`, the sum over the isomorphism classes of simple
  modules (Lus03, Proposition 19.2 (c), (d)).
- Orthogonality: `Σ_i tr(a_i, E) tr(a_i^∨, E′)` is `s_E dim E` if `E ≅ E′` and `0` otherwise
  (Lus03, Proposition 19.2 (e)).
- Scalar extension: for a field extension `L/K`, `L ⊗ E` is simple with Schur element `s_E` for
  the trace `L ⊗ τ`.
- Rescaling: for `c ∈ K^×`, the Schur elements of `cτ` are the `c⁻¹ s_E`.

**Checks.**

- For a finite group `G` with `|G|` invertible in `K`, `K` splitting `G`, and `τ(g) = δ_{g,1}` on
  `K[G]`, the dual basis of `(g)` is `(g⁻¹)` and `s_E = |G|/dim E`; for `S₃` the three Schur
  elements are `6, 6, 3`.
- For `A = M_n(K)` with `τ` the matrix trace, the dual basis of the matrix units `E_{ij}` is
  `(E_{ji})` and the Schur element of `Kⁿ` is `1`; for `τ = n⁻¹ · trace` it is `n`, as the
  rescaling rule says. A definition that forgot the trace and used the regular character divided
  by `dim A` (the trace that gives `|G|/dim E` on a group algebra) would give `n` in both cases;
  for `τ` the regular character itself, `n · trace`, the Schur element is `1/n`.

*Needs:* Mathlib `IsSemisimpleRing`, `LinearMap.BilinForm.dualBasis`, `LinearMap.trace`.

### 1.2 The generic Iwahori–Hecke algebra of a finite Coxeter group

Let `(W, S)` be a Coxeter system with Coxeter matrix `M`, `R` a commutative ring, `c ∈ R`, and
`H_c` Tau Ceti's `CoxeterMatrix.HeckeAlgebra M c`, with its basis `(T_w)`
(`CoxeterMatrix.HeckeAlgebra.basisTw`). Define the **canonical trace** `heckeCanonicalTrace`,
`τ : H_c → R`, as the coordinate on `T_1`. Prove `τ(T_x T_y) = δ_{xy,1}` for all `x, y ∈ W`
(`heckeCanonicalTrace_Tw_mul_Tw`), so that `τ(hh′) = τ(h′h)` and the bases `(T_x)` and `(T_{x⁻¹})`
are dual for the form `(h, h′) ↦ τ(hh′)` (Lus03, §10.3 and Lemma 10.4 (a)–(b); the proof, by
induction on `ℓ(y)`, uses only the quadratic relation `T_s² = c T_s + 1` and `T_x T_y = T_{xy}`
when `ℓ(xy) = ℓ(x) + ℓ(y)`, so it holds for every Coxeter system, ring and parameter). Tau Ceti
proves the type-`A` case on its own carrier, the type-`A` Hecke algebra `H_n(q)` of
TypeAHeckeAlgebras §1.1, whose canonical trace is in its §1.4
(`TauCeti.TypeAHeckeAlgebra.canonicalTrace_Tw_mul_Tw`); §1.2 states the general form on
`CoxeterMatrix.HeckeAlgebra`, which Layer 1 needs for every finite Coxeter group. From now on
`(W, S)` is finite and `H` is the Hecke algebra of Conventions item 2, the case `R = A`,
`c = v − v⁻¹`. Let `K = ℂ(v)`
and `H_K = K ⊗_A H`. Then `H_K` is split semisimple and `K ⊗ τ` is a symmetrizing trace (Lus03,
§20.1 (c), cited: the proof uses Lusztig's properties P1–P15, which hold for equal parameters by
Lus03, §15). For `E ∈ Irr(W)` (over `ℂ`) let `E_v` be the simple `H_K`-module with
`tr(T_w, E_v) ∈ ℂ[v, v⁻¹]` and `tr(T_w, E_v)|_{v=1} = tr(w, E)` for every `w` (Lus03, §§20.2–20.3,
cited); `E ↦ E_v` is a bijection from `Irr(W)` onto the simple `H_K`-modules.

- Specialization: the `A`-algebra map `H → ℂ[W]` over `v ↦ 1`, `T_s ↦ s`, exists by the universal
  property `CoxeterMatrix.HeckeAlgebra.lift` (the quadratic relation becomes `s² = 1`) and sends
  `T_w` to `w`.
- `τ` agrees with the trace `δ_{w,1}` of `ℂ[W]` under specialization.
- On the unnormalized basis `T′_w = v^{ℓ(w)} T_w` the trace is again `τ(T′_w) = δ_{w,1}`, so the
  Schur elements of §1.1 do not depend on the normalization of the generators.
- The trivial and sign modules: `1_v` with `T_s ↦ v` and `sgn_v` with `T_s ↦ −v⁻¹`.

**Checks.**

- Type `A₁`: `τ(T_s) = 0` and `τ(T_s²) = τ((v − v⁻¹) T_s + 1) = 1 = δ_{s·s,1}`; the Schur elements
  of `1_v` and `sgn_v` are `1 + v²` and `1 + v⁻²`.
- The coordinate on `T_s` instead of `T_1` is not the canonical trace: in type `A₁` it gives `1` on
  `T_s` and `c` on `T_s · T_s = c T_s + 1`, so its form has the matrix `(0 1; 1 c)` on `(T_1, T_s)`
  and is not of the shape `δ_{xy,1}`; for `c = 0` it pairs `T_1` with `T_s` instead of with itself.
  In type `A₁` it is still a trace with nondegenerate form, the algebra being commutative and the
  matrix of determinant `−1`; in type `A₂`, with simple reflections `s, t`, it is not a trace:
  `T_t · T_{ts} = c T_{ts} + T_s` has coordinate `1` on `T_s`, while `T_{ts} · T_t = T_{tst}` has
  coordinate `0`.
- At `v = 1` the Schur elements of §1.1 for `H_K` specialize to those of `ℂ[W]`, `|W|/dim E`
  (Lus03, §20.4 (a)).

*Needs:* §1.1; Tau Ceti `CoxeterMatrix.HeckeAlgebra`, `CoxeterMatrix.HeckeAlgebra.basisTw`,
`CoxeterMatrix.HeckeAlgebra.lift`, `CoxeterMatrix.HeckeAlgebra.Tw_mul_Tw`,
`CoxeterMatrix.HeckeAlgebra.T_mul_self`; Mathlib `LaurentPolynomial`, `CoxeterSystem`;
SpringerResolutionAndCharacteristicCycles §11.3; TypeAHeckeAlgebras §§1.1 and 1.4 (the type-`A`
carrier and its canonical trace, for the comparison).

### 1.3 Generic degree

Let `(W, S)` be a finite Coxeter system with `N` reflections. Define the **generic degree** of
`E ∈ Irr(W)` as `D_E = P_W(v²)/s_{E_v} ∈ ℂ(v)`, the Poincaré polynomial at `t = v²` divided by the
Schur element of §1.2. Where `D_E` lies in `ℂ(t)`, as in the Checks below, it is written `D_E(t)`.
The case of a finite Weyl group is the one the characters of finite reductive groups use; the
definition and the facts below hold for every finite Coxeter group with equal parameters (Lus03,
§§19–20).

- `P_W(v²) τ = Σ_E D_E tr(−, E_v)` on `H_K`: the generic degrees are the coordinates of `P_W τ` on
  the irreducible characters (from §1.1).
- `Σ_E D_E dim E = P_W(t)`, evaluating the previous identity at `1`.
- `D_E` is regular at `v = 1` with value `dim E`, because `s_{E_v}(1) dim E = |W|` (Lus03,
  §20.4 (a)) and `P_W(1) = |W|` (`TauCeti.eval_one_poincarePolynomial`).
- The lowest term of `D_E` in `v` is `c_E v^{2a}` with `c_E ≠ 0` and `a ≥ 0` an integer, so the
  order of `D_E` in `v` is even (Lus03, Proposition 20.6 (a) and Corollary 20.7, cited).

**Checks.**

- For the trivial representation `s = P_W(t)` and `D = 1`; for the sign representation
  `s = P_W(t⁻¹) = t^{−N} P_W(t)` and `D = t^N` (the dual basis `T_{w⁻¹}` gives
  `s = Σ_w (−v⁻¹)^{2ℓ(w)}`).
- `D_E(1) = dim E`: at `t = 1` the Schur element is `|W|/dim E`.
- For `W = S₃` the generic degrees are `1`, `t + t²` and `t³`, the degrees of the unipotent
  characters of `GL₃(q)` at `t = q`; the reflection representation has Schur element
  `t⁻¹ + 1 + t`, and `1 + 2(t + t²) + t³ = P_W(t)`.
- The inverted quotient `s_{E_v}/P_W` would give `t^{−N}` for the sign representation and
  `1/dim E` at `t = 1`; both Checks above exclude it.

*Needs:* §§1.1, 1.2; Tau Ceti `TauCeti.poincarePolynomial`, `TauCeti.eval_one_poincarePolynomial`.

### 1.4 Lusztig's `a`-invariant of a representation

For `E ∈ Irr(W)`, `W` a finite Coxeter group, define the **`a`-invariant** `a(E)` as the smallest
exponent of `t` with nonzero coefficient in the expansion of `D_E` at `t = 0`, the order of
vanishing of `D_E` at `t = 0`: by §1.3 the order of `D_E` in `v` is even, and `a(E)` is half of it.
It is Lusztig's `a_E` (Lus03, Proposition 20.6 and Corollary 20.7; Lusztig, *Characters of
reductive groups over a finite field*, §4.1).

- `0 ≤ a(E) ≤ N`, with `a(E) = N` only for `E = sgn` (Lus03, Proposition 13.8, Proposition 20.6 (c)
  and Lemma 20.18, cited).
- `a(E) = 0` only for `E = 1`: if `a(E) = 0`, every `tr(T_w, E_v)` lies in `ℂ[v]` (Lus03,
  Proposition 20.6 (a)); the trace `m₊ v − m₋ v⁻¹` of `T_s` then has `m₋ = 0`, so every `T_s` acts
  by `v` and `E` is trivial at `v = 1`.
- For a parabolic subgroup `W_J`, `E′ ∈ Irr(W_J)` and a constituent `E` of `Ind(E′)`,
  `a(E′) ≤ a(E)` (Lus03, Proposition 20.14 (a), cited).

**Checks.**

- `a(1) = 0` and `a(sgn) = N`, the number of reflections.
- For `S₃`, `a` of the reflection representation is `1`, from `D = t + t²`.
- For `W` of type `A₁`, `a(1) = 0` and `a(sgn) = 1`.
- The largest exponent (the degree of `D_E`, Lusztig's `A_E`) is a different invariant: for the
  reflection representation of `S₃` it is `2`, not `1`.

*Needs:* §1.3; Lus03 (cited facts above).

### 1.5 `a`-truncated induction

For a finite Coxeter system `(W, S)`, a subset `J ⊂ S` with parabolic subgroup `W_J`
(`CoxeterSystem.parabolic`, in Tau Ceti) and `E′ ∈ Irr(W_J)`, define the **`a`-truncated
induction** `j_{W_J}^W(E′)` as the sum, with multiplicities, of the constituents `E` of
`Ind_{W_J}^W(E′)` with `a(E) = a(E′)`; it is an element of the Grothendieck group of `W`, extended
linearly (Lus03, §20.15, "truncated induction").

- Transitivity: for `J″ ⊂ J′ ⊂ S`, `j_{W_{J′}}^W ∘ j_{W_{J″}}^{W_{J′}} = j_{W_{J″}}^W` (Lus03,
  §20.15 (a)), from §1.4's inequality `a(E′) ≤ a(E)`.
- `j_{W_∅}^W(1) = 1`, and `j_{W_J}^W(1_{W_J}) = 1_W` for every `J`.

**Checks.**

- For `W` of type `B₂` with simple reflections `s, t`, `Ind_{⟨s⟩}^W(sgn)` is `sgn ⊕ ρ ⊕ ε`, with
  `ρ` the reflection representation and `ε` the linear character with `ε(s) = −1`, `ε(t) = 1`; the
  `a`-invariants are `4, 1, 1`, so `j(sgn_{⟨s⟩}) = ρ + ε`. Full induction would keep `sgn`.
- For `J ≠ S`, `sgn_W` occurs in `Ind_{W_J}^W(sgn_{W_J})` but not in `j_{W_J}^W(sgn_{W_J})`:
  `a(sgn_W) = N > N_J = a(sgn_{W_J})`, `N_J` the number of reflections of `W_J`.

*Needs:* §1.4; Tau Ceti `CoxeterSystem.parabolic`; Mathlib `Representation.ind`.

### 1.6 Lusztig families

Let `(W, S)` be a finite Coxeter system. Define the **families** of `Irr(W)` by induction on `|W|`.
If `W = 1`, its single representation is a family. Otherwise `E` and `E′` are **linked** when
there are a proper subset `J ⊊ S` and `E₁, E₂` in one family of `W_J` such that `E` occurs in
`j_{W_J}^W(E₁)` and `E′` occurs in `j_{W_J}^W(E₂)`, or the same holds for `E ⊗ sgn` and
`E′ ⊗ sgn`; the families of `W` are the classes of the equivalence relation generated by linking
(Lus84, §4.2). The partition into families is the one used in Lusztig, *Families and Springer's
correspondence*, §0.1, and in Brunat, Dudas and Taylor, *Unitriangular shape of decomposition
matrices of unipotent blocks*, §1.2. The case of finite Weyl groups is the one BDT20 uses. For an
automorphism `σ` of `(W, S)` (permuting `S`), `E ↦ E ∘ σ⁻¹` permutes the families, and the
**`σ`-stable families** are those it fixes; for the Weyl group of `(G, F)` with `σ` induced by `F`
these are the `F`-stable families of BDT20, §1.2.

- The families partition `Irr(W)`, being the classes of an equivalence relation.
- `E ↦ E ⊗ sgn` permutes the families: the definition is symmetric under it.
- Families are carried to families by every automorphism `σ` of `(W, S)`: `σ` induces an
  automorphism of `H` fixing `τ` and `P_W`, so `a(E ∘ σ⁻¹) = a(E)`, and it maps `W_J` to
  `W_{σ(J)}`.
- For a product `W = W₁ × W₂` of finite Coxeter systems the families are the products `𝔉₁ × 𝔉₂`
  of families of the factors. Route: by induction on `|W|`. Schur elements and Poincaré polynomials
  are multiplicative, so `a(E₁ ⊠ E₂) = a(E₁) + a(E₂)`; the parabolic subgroups of `W` are the
  products `W_{J₁} × W_{J₂}`, and since `a` can only grow along induction (§1.4),
  `j(E′₁ ⊠ E′₂) = j(E′₁) ⊠ j(E′₂)`. Linking through `J₁ ⊔ J₂` therefore relates products whose
  factors are linked or lie in one family, and linking through `J₁ ⊔ S₂` with `J₁ ⊊ S₁` realizes
  every link of `W₁` against a fixed family of `W₂`.

**Checks.**

- For `W ≠ 1`, `{1}` and `{sgn}` are families. By §1.4, `1` occurs in `j(E₁)` only when
  `a(E₁) = 0`, that is `E₁ = 1_{W_J}`, whose family is `{1_{W_J}}` by induction, and `j(1_{W_J})`
  contains only `1`; and `1 ⊗ sgn = sgn` occurs in no `j(E₁)` with `J ≠ S`, because `a(sgn) = N`
  exceeds `N_J`, which bounds every `a`-invariant of `W_J`. The statement for `{sgn}` follows by
  tensoring with `sgn`.
- For `W` of type `B₂` (order 8) the families are `{1}`, `{sgn}` and the three-element family formed
  by the reflection representation `ρ` and the two linear characters `ε′, ε″` other than `1` and
  `sgn`: by §1.5, `j(sgn_{⟨s⟩})` and `j(sgn_{⟨t⟩})` link `ρ` with `ε′` and with `ε″`.
- `E ↦ E ⊗ sgn` carries families to families. This Check tests little: on `A₁`, `S₃` and `B₂`
  linking without the `⊗ sgn` clause gives the same partition (for `B₂`, `{1}`, `{sgn}` and
  `{ρ, ε′, ε″}`), which is also stable under `⊗ sgn`.
- Linking uses truncated, not full, induction: with full induction, `Ind_{⟨s⟩}^W(1)` contains `1`
  and `ρ`, and `Ind_{⟨s⟩}^W(sgn_{⟨s⟩})` contains `ρ` and `sgn`, so for `B₂` all five irreducible
  representations would form one class.

*Needs:* §§1.4, 1.5; Tau Ceti `CoxeterSystem.parabolic`.

### 1.7 Dual families

For a family `𝔉 ⊆ Irr(W)` of a finite Coxeter group, its **dual family** is
`𝔉* = {E ⊗ sgn : E ∈ 𝔉}`, `sgn` the sign character of Conventions item 3, which for a finite
reflection group is the determinant of the reflection representation; by §1.6 it is again a family
(BDT20, §1.3).

**Checks.**

- `{1}* = {sgn}`.
- For `S_n`, `{χ^λ}* = {χ^{λ′}}` with `λ′` the conjugate partition.
- `𝔉** = 𝔉`.
- The three-element family of `B₂` is self-dual: the reflection representation is fixed
  (`ρ ⊗ sgn ≅ ρ`) and the two other linear characters are exchanged (`ε′ ⊗ sgn = ε″`).
- Tensoring with `sgn` does not send `a(E)` to `N − a(E)`: in `B₂` the reflection representation
  has `a = 1` and is its own dual, while `N − 1 = 3`.

*Needs:* §1.6.

### Examples

For `S₃` the families are the three singletons, with generic degrees `1, t + t², t³` and
`a`-invariants `0, 1, 3`. For `B₂` the generic degrees of `1, ρ, ε′, ε″, sgn` are `1`,
`t(t + 1)²/2`, `t(t² + 1)/2`, `t(t² + 1)/2` and `t⁴`; they sum, weighted by dimension, to
`P_W(t) = (1 + t)(1 + t + t² + t³)`.

### Dependencies

§1.1 needs Mathlib only. §1.2 needs §1.1, Tau Ceti's Hecke algebra,
SpringerResolutionAndCharacteristicCycles §11.3 (whose equal-parameter Hecke algebra of a finite
Weyl group is the case of a Weyl group) and, for the comparison with type `A`, TypeAHeckeAlgebras
§§1.1 and 1.4. §§1.3–1.7 build on each other in order and on Tau Ceti's
Poincaré polynomial and parabolic subgroups.

## Layer 2: Characters of finite reductive groups: duality, Lusztig series, Jordan decomposition and generalized Gelfand–Graev characters

Lusztig's organization of `Irr(G^F)` sorts the characters by semisimple classes of the dual group
and matches each series with the unipotent characters of a centralizer; Kawanaka's generalized
Gelfand–Graev characters, built from nilpotent elements in good characteristic, detect the
unipotent support. The setting is that of Conventions item 6 throughout.

### 2.1 The dual finite reductive group

A pair `(G*, F*)` of a connected reductive group over `k` and a Frobenius endomorphism is **dual**
to `(G, F)` when there are an `F`-stable maximal torus `T₀ ⊆ G`, an `F*`-stable maximal torus
`T₀* ⊆ G*` and an isomorphism `δ : X(T₀) → Y(T₀*)` from the character lattice of `T₀` to the
cocharacter lattice of `T₀*` that carries the roots of `G` to the coroots of `G*` (so the root
datum of `(G*, T₀*)` is the dual of that of `(G, T₀)`, the flip of ReductiveGroupsPartII
§RG2.5.1) and intertwines the action of `F` on `X(T₀)` with the transpose action of `F*` on
`Y(T₀*)`: `δ(χ ∘ F) = F* ∘ δ(χ)` (Digne and Michel, *Representations of finite groups of Lie
type*, Definition 11.1.10; Geck and Malle, *The character theory of finite groups of Lie type*,
Definition 1.5.17; for a simple simply connected `G`, whose dual is adjoint, Späth, *Extensions of
characters in type D and the inductive McKay condition, II*, §2.4). Such a pair exists and is
unique up to isomorphism (cited: Carter, *Finite groups of Lie type*, Chapter 4). Duality comes
with the bijection

    {(T, θ)}/G^F  ⟷  {(T*, s)}/G*^{F*}

between the `G^F`-classes of pairs of a rational maximal torus `T ⊆ G` and `θ ∈ Irr(T^F)` and the
`G*^{F*}`-classes of pairs of a rational maximal torus `T* ⊆ G*` and `s ∈ T*^{F*}`, after fixing
an embedding of the roots of unity of `k^×` into `ℂ^×` (cited: Spa25, (2.6); Geck, *A first guide
to the character theory of finite groups of Lie type*, §§5.3–5.4). Write `R_{T*}^G(s)` for
`R_T^G(θ)` when `(T, θ)` corresponds to `(T*, s)`.

- `ε_G = ε_{G*}`: taking `T₀` maximally split (in an `F`-stable Borel subgroup), as one may,
  `T₀*` lies in an `F*`-stable Borel subgroup, and the transpose of the finite-order part of `F` on
  `X(T₀) ⊗ ℝ` has a fixed space of the same dimension, the common `𝔽_q`-rank.
- Duality is symmetric, and dual pairs of products are products of dual pairs.

**Checks.**

- `GL_n` with its standard `F` is self-dual: `X(T₀) = Y(T₀) = ℤⁿ` with `δ` the identity and `F`
  acting by `q` on both.
- `SL_n` and `PGL_n` are dual: the character lattice of the diagonal torus of `SL_n` is
  `ℤⁿ/ℤ(1, …, 1)`, the cocharacter lattice of that of `PGL_n`. For `n = 2`,
  `|SL₂(q)| = |PGL₂(q)| = q(q² − 1)` although the two groups are not isomorphic for `q` odd.
- For a torus `T`, `T*^{F*}` is in bijection with `Irr(T^F)` after the choice of the embedding of
  roots of unity (Gec17, §5.4); for `T = 𝔾_m` over `𝔽_q` both sides have `q − 1` elements.

*Needs:* ReductiveGroups Layers 7 and 7a (maximal tori, the `q`-Frobenius); ReductiveGroups §7a.5
(rational maximal tori); ReductiveGroupsPartII §RG2.5.1 (the dual root datum); DeligneLusztigTheory
§1.2 (Deligne–Lusztig characters) and Conventions item 6 (the sign `ε`).

### 2.2 Rational Lusztig series and unipotent characters

For a semisimple `s ∈ G*^{F*}` with `G*^{F*}`-conjugacy class `[s]`, the **rational Lusztig
series** `E(G^F, [s])` is the set of `χ ∈ Irr(G^F)` with `⟨χ, R_{T*}^G(s)⟩ ≠ 0` for some rational
maximal torus `T*` of `G*` containing `s` (Spa25, §2.6). The **unipotent characters** of `G^F` are
`Uch(G^F) = E(G^F, [1])`, the constituents of the `R_T^G(1)` (Gec17, §4, opening). For a possibly
disconnected reductive group `H` with Frobenius `F` and identity component `H°`, the unipotent
characters of `H^F` are the irreducible characters of `H^F` lying over a unipotent character of
`H°^F` (Spa25, §2.6, the display after (2.10)).

- Lusztig's partition `Irr(G^F) = ⊔_{[s]} E(G^F, [s])`, over the semisimple classes of `G*^{F*}`
  (cited: Spa25, (2.7)).
- For a semisimple `s`, the union of the `E(G^F, [s′])` over the `G*^{F*}`-classes `[s′]` in the
  `G*`-class of `s` is the geometric series of `s` (Spa25, (2.8)), and under the bijection of §2.1
  it is the Lusztig series `E(G^F, κ)` of DeligneLusztigTheory §1.8 for the geometric conjugacy
  class `κ` of pairs `(T, θ)` corresponding to that class (cited: Spa25, §2.6).
- `1_{G^F}` and the Steinberg character lie in `Uch(G^F)` (Gec17, Remark 4.1).

**Checks.**

- For a torus, `E(T^F, [s]) = {θ_s}`, the character corresponding to `s` under §2.1, and
  `Uch(T^F) = {1}`.
- For `GL₂(q)`, `Uch = {1, St}`: `R_{T₁}^G(1) = 1 + St` for the split torus and
  `R_{T_s}^G(1) = 1 − St` for the nonsplit one.
- For `H = N_{PGL₂}(T)` with `T` a split maximal torus (disconnected, `H° = T`), `Uch(H^F)` has two
  elements, the characters of `H^F/T^F ≅ ℤ/2`, both lying over the trivial character of `T^F`; a
  definition by constituents of `R_T^H(1)` inside `H°` alone would give one.
- For `GL_n` the centralizers of semisimple elements are connected, so an `F*`-stable semisimple
  class meets `GL_n(q)` in a single class (Spa25, (2.4), cited) and rational and geometric series
  coincide; for `SL₂(q)`, `q` odd, the class of the image of `diag(1, −1)` in `PGL₂` meets
  `PGL₂(q)` in two classes, one in a split and one in a nonsplit torus.

*Needs:* §2.1; DeligneLusztigTheory §§1.2, 1.8; RepresentationTheory/InductionRestriction Layer 5
(characters lying over a character of a normal subgroup).

### 2.3 Jordan decomposition of characters

Let `s ∈ G*^{F*}` be semisimple, `C(s) = C_{G*}(s)`, possibly disconnected, and `C°(s)` its
identity component. A **Jordan decomposition** of `E(G^F, [s])` is a bijection

    J_s : E(G^F, [s]) → Uch(C(s)^{F*})

onto the unipotent characters of §2.2 such that for every `χ` and every rational maximal torus `T*`
of `G*` containing `s`,

    ⟨χ, R_{T*}^G(s)⟩ = ε_G ε_{C°(s)} ⟨J_s(χ), R_{T*}^{C(s)}(1)⟩,   χ(1) = [G^F : C(s)^{F*}]_{p′} J_s(χ)(1),

where `R_{T*}^{C(s)}(1) = Ind_{C°(s)^{F*}}^{C(s)^{F*}} R_{T*}^{C°(s)}(1)` and
`[G^F : C(s)^{F*}]_{p′} = |G^F|_{p′}/|C(s)^{F*}|_{p′}` (Lusztig's Jordan decomposition: DM20,
§11.5; GM20, Theorem 2.6.22).
A **Jordan decomposition of `G^F`** is a family `(J_s)` over representatives of the
semisimple classes of `G*^{F*}`.

For `G` simple and simply connected, two kinds of automorphisms of `G^F` generate, together with
the inner ones, every automorphism of `G^F` when `G^F` is perfect (Spa25, §2.2). The
**graph-field automorphisms** are induced by the elements commuting with `F` of the group of
abstract automorphisms of `G` generated by the field automorphism `F_p` and the graph
automorphisms; each such `σ` stabilizes `T₀` and has a **dual** `σ*`, an abstract automorphism of
`G*` of the same kind stabilizing `T₀*`, with `δ(χ ∘ σ) = σ* ∘ δ(χ)` for `χ ∈ X(T₀)`, the
relation that `F` and `F*` satisfy (Spa25, §2.4). The **diagonal automorphisms** are induced by
`G̃^F` for a regular embedding `G ⊆ G̃` (`G̃ = Z(G̃) G` with `Z(G̃)` connected); on characters they
act through `Z^F = G̃^F/G^F Z(G̃^F)`, and duality attaches to `z ∈ Z^F` and a semisimple `s` a
linear character `ω̂_s(z)` of `C(s)^{F*}` trivial on `C°(s)^{F*}` (Spa25, (2.1) and Definition
3.10). A
Jordan decomposition is **`σ`-equivariant** when `J_{σ*⁻¹(s)}(χ ∘ σ⁻¹) = J_s(χ) ∘ σ*` for all
`s` and `χ`, and it is **`Out(G^F)`-equivariant** when it is `σ`-equivariant for every
graph-field automorphism `σ` and `J_s(z · χ) = ω̂_s(z) J_s(χ)` for every `z ∈ Z^F`, `s` and `χ`;
that is, when the bijection `Jor(G^F) → Irr(G^F)` it defines, from the `G*^{F*}`-classes of
pairs `(s, φ)` with `s` semisimple and `φ ∈ Uch(C(s)^{F*})`, is equivariant for the action of
`Out(G^F)` on such pairs of Spa25, Definition 3.1 and Proposition 3.11.

- Existence: every `E(G^F, [s])` has a Jordan decomposition (cited: DM20, §11.5, and GM20,
  Theorem 2.6.22, for every connected reductive `G`; Gec17, Theorem 5.10, states Lusztig's theorem
  for connected `Z(G)` in its combinatorial form; Spa25, §2.6, the simple simply connected case).
- A Jordan decomposition is not unique in general, so it is a datum, not a function of `(G, F)`;
  equivariance is a property of a given family (cited: Spa25, Theorem B, for the simple simply
  connected groups there).
- `σ`-equivariance is well posed: `σ*` maps `C(σ*⁻¹(s))` onto `C(s)`, so `J_s(χ) ∘ σ*` is a
  unipotent character of `C(σ*⁻¹(s))^{F*}`.

**Checks.**

- For `s = 1`, `C(1) = G*`, `E(G^F, [1]) = Uch(G^F)`; when `(G, F)` is identified with its dual,
  as for `GL_n`, the identity is a Jordan decomposition `J_1`: both conditions hold with
  `ε_G ε_{G*} = 1` and index `1`.
- For a torus, `E(T^F, [s]) = {θ_s}` and `J_s(θ_s) = 1`.
- For `G = SL₂`, `q` odd and `s ∈ PGL₂(q)` the image of `diag(1, −1)` in a split torus,
  `C(s) = N_{PGL₂}(T*)` is disconnected, `Uch(C(s)^{F*})` has two elements of degree `1`, and
  `E(SL₂(q), [s])` consists of the two characters of degree
  `[G^F : C(s)^{F*}]_{p′} = (q² − 1)/(2(q − 1)) = (q + 1)/2` (Gec17, Example 2.11).

*Needs:* §§2.1, 2.2; DeligneLusztigTheory §§1.2, 1.7 (degrees and signs of `R_T^G`).

### 2.4 Associated cocharacters and the cocharacter filtration

Assume `p` good for `G`. For a cocharacter `λ` of `G` and `i ∈ ℤ` let `𝔤(λ, i)` be the weight-`i`
space of `Ad ∘ λ` on `𝔤` and `𝔤(λ, ≥ i) = ⊕_{j ≥ i} 𝔤(λ, j)`, `P(λ) ⊇ L(λ)` the parabolic and
Levi subgroups with Lie algebras `𝔤(λ, ≥ 0)` and `𝔤(λ, 0)`, and, for `i > 0`, `U(λ, i)` the closed
connected unipotent subgroup generated by the root subgroups in `𝔤(λ, ≥ i)`, with
`U(λ, −i) = U(−λ, i)` (Brunat, Dudas and Taylor, §3.1). A cocharacter `λ` is **associated** to a
nilpotent `e ∈ 𝔤` when `e ∈ 𝔤(λ, 2)` and there is a Levi subgroup `L` of `G` with `e`
distinguished in `Lie(L)` (every torus of `C_L(e)` is central in `L`) and `λ(𝔾_m) ⊆ L_der`
(BDT20, §3.4).

- Associated cocharacters exist and form one orbit under `C°_G(e)`; in good characteristic they
  are the Dynkin cocharacters of `e` (cited: BDT20, Lemma 3.6, after Premet).
- For `g ∈ G`, `g·λ` is associated to `g·e`, and `U(g·λ, i) = g U(λ, i) g⁻¹`; for a rational
  `λ`, `F(U(λ, i)) = U(λ, i)` (BDT20, (3.1)–(3.2)).
- `[U(λ, i), U(λ, j)] ⊆ U(λ, i + j)` for `i, j` of the same sign.

**Checks.**

- `e = 0` has the trivial associated cocharacter (with `L` a maximal torus), and then `U(λ, ±1) = 1`.
- For a regular nilpotent `e` in the Lie algebra of a Borel subgroup `B`, the associated
  cocharacter is `2ρ^∨` for `B`, which is **even** (`𝔤(λ, i) = 0` for odd `i`), and
  `U(λ, −1) = U(λ, −2)` is the unipotent radical of the opposite Borel subgroup.
- Over `ℂ`, for an `sl₂`-triple `(e, h, f)` the cocharacter with differential `h` is associated
  to `e`, and its grading is that of NilpotentOrbits §2.2.
- For `GL₂` and `e` regular, `λ(t) = diag(t, t⁻¹)` is associated; `λ(t) = diag(t², 1)` puts `e`
  in weight `2` as well but does not land in `L_der = SL₂`, and is excluded.

*Needs:* ReductiveGroups Layers 4, 7 and 7b (Jordan decomposition, root subgroups, parabolic and
Levi subgroups of a cocharacter); NilpotentOrbits §§2.1, 2.2.

### 2.5 Springer isomorphisms and Kawanaka data

Assume `p` good for `G`. Let `U(G)` be the closed subvariety of unipotent elements of `G` and
`N(G)` that of nilpotent elements of `𝔤`. A **Springer isomorphism** is an isomorphism of
varieties `φ : U(G) → N(G)` that is `G`-equivariant for conjugation and the adjoint action and
satisfies `F ∘ φ = φ ∘ F` (BDT20, §4.1). `G` is **proximate** when a simply connected covering of
its derived subgroup is separable (BDT20, Definition 4.2). A **Kawanaka datum** is a triple
`(φ, κ, ψ)` of a Springer isomorphism, a `G`-invariant symmetric bilinear form `κ` on `𝔤` defined
over `𝔽_q`, and a nontrivial additive character `ψ` of `𝔽_q` (the character `χ_p ∘ Tr` of BDT20,
Remark 6.4), such that for every cocharacter `λ` and `i ∈ {1, 2}`, `φ(U(λ, 2)) = 𝔤(λ, ≥ 2)`,
`φ(uv) − φ(u) − φ(v) ∈ 𝔤(λ, ≥ i + 1)` and `φ([u, v]) − c_i [φ(u), φ(v)] ∈ 𝔤(λ, ≥ 2i + 1)` for
`u, v ∈ U(λ, i)` and fixed nonzero constants `c_i`, and such that for every maximal torus `S` and
root `α`, the `κ`-orthogonal of `𝔤_α` is `Lie(S) ⊕ ⊕_{β ≠ −α} 𝔤_β` (BDT20, Definition 6.1, (KD1)
and (KD2)).

- If `G` is proximate, a Kawanaka datum exists (cited: BDT20, Lemma 6.3).
- For an associated `λ`, with `π : 𝔤 → 𝔤(λ, −1)` the projection onto that weight space along the
  other weight spaces of `λ`, `v ↦ π(φ(v))` is a surjective homomorphism `U(λ, −1) → 𝔤(λ, −1)`
  with kernel `U(λ, −2)` (BDT20, Lemma 6.5).

**Checks.**

- For `GL_n`, `u ↦ u − 1` is a Springer isomorphism and the trace form `κ(x, y) = tr(xy)` is
  nondegenerate, so (KD2) holds automatically.
- For `PGL₂` and `p = 2` no Springer isomorphism exists (BDT20, §4.1, cited), so the
  hypothesis that `G` be proximate is not vacuous.

*Needs:* §2.4; ReductiveGroups Layer 4 (unipotent elements).

### 2.6 Generalized Gelfand–Graev characters

Assume `p` good for `G`, `G` proximate, and fix a Kawanaka datum `(φ, κ, ψ)` (§2.5). Let `e ∈ N(G)^F`
be a rational nilpotent element, `e = φ(u)` for a rational unipotent `u`, and `λ` a rational
cocharacter associated to `e` (§2.4). Then `η(v) = ψ(κ(e, φ(v)))` is a linear character of
`U(λ, −2)^F`; let `ζ` be the character of `U(λ, −1)^F` with

    Ind_{U(λ,−2)^F}^{U(λ,−1)^F} η = q^{dim 𝔤(λ,−1)/2} ζ,

which exists, is irreducible and does not depend on the auxiliary Lagrangian used to build it
(cited: BDT20, (6.4)). The **generalized Gelfand–Graev character** of `e` is

    Γ_e = Ind_{U(λ,−1)^F}^{G^F} ζ

(BDT20, Definition 6.6; negative-weight convention). It does not depend on `λ`, and
`Γ_{g·e} = Γ_e` for `g ∈ G^F` (cited: BDT20, after Definition 6.6). Conjugating by an element
`g ∈ G^F` with `g·λ = −λ` gives the same character as an induction from `U(λ, 1)^F` (the
positive-weight convention; BDT20, after Definition 6.6).

**Checks.**

- For `e = 0`, `λ` is trivial, `U(λ, −1) = 1` and `Γ_0` is the regular character of `G^F`.
- When the orbit of `e` is even (`𝔤(λ, −1) = 0`), `ζ = η` and `Γ_e` is induced from a linear
  character.
- For `e` regular, `λ` is even, `U(λ, −1) = U(λ, −2)` is the unipotent radical of a rational Borel
  subgroup, `η` is a regular character in the sense of ReductiveGroups §7i.1, and `Γ_e` is a
  Gelfand–Graev character of ReductiveGroups Layer 7i, the representation that
  RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1 also states; for `GL_n` it is
  Tau Ceti's `TauCeti.gelfandGraev`.
- `Γ_e(1) = [G^F : U(λ, −1)^F] ζ(1)`, and `ζ(1) = q^{dim 𝔤(λ,−1)/2}`, since
  `[U(λ, −1)^F : U(λ, −2)^F] = q^{dim 𝔤(λ,−1)}` by §2.5.

*Needs:* §§2.4, 2.5; ReductiveGroups §7i.1 (regular characters and Gelfand–Graev representations);
RepresentationTheory/InductionRestriction Layer 2 (induced characters);
RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1; Tau Ceti `TauCeti.gelfandGraev`.

### Examples

For `GL₂(q)` the series of `s = 1` is `{1, St}`, the series of a regular semisimple `s` in a split
torus is one principal series character of degree `q + 1`, and the generalized Gelfand–Graev
characters are the regular character (`e = 0`) and the Gelfand–Graev character (`e` regular), of
degrees `q(q − 1)²(q + 1)` and `(q − 1)²(q + 1)`.

### Dependencies

§2.1 needs ReductiveGroups Layers 7 and 7a, ReductiveGroups §7a.5, ReductiveGroupsPartII §RG2.5.1
and DeligneLusztigTheory §1.2; §2.2 needs §2.1, DeligneLusztigTheory §§1.2 and 1.8 and
RepresentationTheory/InductionRestriction Layer 5; §2.3 needs §§2.1–2.2 and DeligneLusztigTheory
§§1.2 and 1.7; §2.4 needs ReductiveGroups Layers 4, 7 and 7b and NilpotentOrbits §§2.1–2.2; §2.5
needs §2.4 and ReductiveGroups Layer 4; §2.6 needs §§2.4–2.5, ReductiveGroups §7i.1,
RepresentationTheory/InductionRestriction Layer 2,
RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1 and Tau Ceti's
`TauCeti.gelfandGraev`.

## Layer 3: Character triples and the inductive McKay and Alperin–McKay conditions

The reduction theorems for the McKay and Alperin–McKay conjectures ask a quasisimple group for a
bijection of characters that is equivariant under automorphisms and compatible with Clifford theory
above it. Compatibility is expressed by orders on character triples, defined through the projective
representations that Clifford theory attaches to an invariant character. All groups are finite;
`ℓ` is a prime; blocks are `ℓ`-blocks over a splitting `ℓ`-modular system as in
ModularCharactersAndBlocksPartII, Conventions.

### 3.1 Character triples and their projective representations

A **character triple** `(A, X, χ)` consists of a finite group `A`, a normal subgroup `X ⊴ A` and an
`A`-invariant `χ ∈ Irr(X)`. A projective representation `P : A → GL_n(ℂ)` with factor set `α`,
`P(a) P(b) = α(a, b) P(ab)` (the convention of RepresentationTheory/InductionRestriction §7.2 and
of Tau Ceti's `TauCeti.IsProjectiveRep`), is **associated** with the triple when its restriction to
`X` is a representation affording `χ` and `P(ax) = P(a) P(x)`, `P(xa) = P(x) P(a)` for `a ∈ A`,
`x ∈ X` (Ruhstorfer, *Jordan decomposition for the Alperin–McKay conjecture*, §1.1; Cabanes and
Späth, *The McKay conjecture on character degrees*, §2.B).

- Associated projective representations exist; their factor sets are inflated from `A/X`; two of
  them, `P` and `P′`, with the same restriction to `X` differ by a function `μ : A/X → ℂ^×`,
  `P′(a) = μ(aX) P(a)`, since `P′(a) P(a)⁻¹` commutes with `P(X)` and is a scalar by Schur's lemma;
  in general `P′|_X = M P|_X M⁻¹` for an invertible `M`, and `P′` is such a multiple of
  `M P M⁻¹`. With the restriction to `X` fixed, this is Tau Ceti's
  `TauCeti.IsProjectiveInertiaExtension` with inertia group `A`
  (RepresentationTheory/InductionRestriction §7.5).
- For `c ∈ C_A(X)`, `P(c)` commutes with `P(X)` and is a scalar by Schur's lemma (Ruh22, after
  Definition 1.1).
- Ruhstorfer writes `P(gg′) = α(g, g′) P(g) P(g′)`, the inverse factor set; every statement below
  compares factor sets of two representations and does not depend on the choice.

**Checks.**

- If `χ` extends to `χ̃ ∈ Irr(A)`, a representation affording `χ̃` is associated with trivial
  factor set.
- For `Q₈ ⊇ Z = {±1}` and the faithful character `χ` of `Z`, `(Q₈, Z, χ)` is a character triple
  whose associated projective representations have a non-trivial factor-set class, the class of
  RepresentationTheory/InductionRestriction §7.5's Check; `χ` does not extend to `Q₈`.

*Needs:* RepresentationTheory/InductionRestriction §§7.2, 7.5; Tau Ceti
`TauCeti.IsProjectiveInertiaExtension`, `TauCeti.irreducibleCharacters`.

### 3.2 The orders `≥` and `≥_c` on character triples

For character triples `(A, X, χ)` and `(H, M, χ′)` write `(A, X, χ) ≥ (H, M, χ′)` when `H ≤ A`,
`A = XH`, `M = X ∩ H`, `C_A(X) ≤ H`, and there are associated projective representations `P` of
`A` and `P′` of `H` whose factor sets agree on `H × H` (Ruh22, Definition 1.1, after Späth). Write
`(A, X, χ) ≥_c (H, M, χ′)` (a **central isomorphism** of character triples) when moreover `P` and
`P′` can be chosen so that `P(c)` and `P′(c)` are the same scalar for every `c ∈ C_A(X)` (Ruh22,
Definition 1.2; CS26, Definition 2.5). For `X ≤ J ≤ A`, the pair `(P, P′)` induces a bijection

    σ_J : Irr(J | χ) → Irr(J ∩ H | χ′)

(cited: Ruh22, Theorem 1.3, which states that such a bijection exists). It is the one given by the
tensor factorization of RepresentationTheory/InductionRestriction §7.5
(`TauCeti.IsProjectiveInertiaExtension.tensorRep`): `J/X ≅ (J ∩ H)/M`, since `J = X(J ∩ H)`; every
`ψ ∈ Irr(J | χ)` is the character of `P|_J ⊗ Q` for an irreducible projective representation `Q`
of `J/X` with the inverse factor set, unique up to isomorphism, and `σ_J(ψ)` is the character of
`P′|_{J∩H} ⊗ Q`.

- `σ_J` commutes with restriction between intermediate groups, with multiplication by characters
  of `J/X` and with conjugation by `H` (Ruh22, Lemma 1.4, cited).
- Restriction: if `(A, X, χ) ≥_c (H, M, χ′)` and `X ≤ J ≤ A`, then
  `(J, X, χ) ≥_c (J ∩ H, M, χ′)` (CS26, Lemma 2.6 (c)).
- Under `≥_c`, `χ` has an extension to `A` lying over `κ ∈ Irr(C_A(X))` exactly when `χ′` has an
  extension to `H` lying over `κ` (CS26, Lemma 2.6 (b), cited).

**Checks.**

- `≥_c` is reflexive: take `P = P′`.
- If `χ` and `χ′` extend to `χ̃ ∈ Irr(A)` and `χ̃′ ∈ Irr(H)` whose restrictions to `C_A(X)` are
  multiples of the same linear character, then `(A, X, χ) ≥_c (H, M, χ′)`: the representations
  affording `χ̃` and `χ̃′` have trivial factor sets and equal scalars on `C_A(X)` (CS26, Lemma
  2.6 (a)).
- `≥` does not imply `≥_c`: for `A = X = C₂`, `(C₂, C₂, 1) ≥ (C₂, C₂, sgn)` with trivial factor
  sets, but `P(c) = 1 ≠ −1 = P′(c)` at the generator `c ∈ C_A(X) = C₂`, and every associated
  `P, P′` equal `1` and `sgn`.

*Needs:* §3.1; RepresentationTheory/InductionRestriction §7.5; Mathlib `Subgroup.centralizer`.

### 3.3 The block order `≥_b`

Write `(A, X, χ) ≥_b (H, M, χ′)` (a **block isomorphism** of character triples) when
`(A, X, χ) ≥_c (H, M, χ′)` through `P, P′` such that a defect group `D` of the block `bl(χ′)` of
`M` satisfies `C_A(D) ≤ H`, and for every `X ≤ J ≤ A` and `ψ ∈ Irr(J | χ)` the induced block
`bl(σ_J(ψ))^J` is defined and equals `bl(ψ)` (Ruh22, Definition 1.6, after Späth). Here `bl` is
the block of RepresentationTheory/ModularCharactersAndBlocks §4.2, defect groups are those of its
§6.2, and block induction is its §7.1.

- `≥_b` implies `≥_c` (by definition).
- For `J = X`, `σ_X(χ) = χ′` and the condition reads `bl(χ′)^X = bl(χ)`.

**Checks.**

- Every block isomorphism of character triples is a central isomorphism.
- For `ℓ ∤ |A|` every block of every subgroup has trivial defect group and contains one character,
  so `(A, X, χ) ≥_b (H, M, χ′)` forces `H = A` (from `C_A(1) = A ≤ H`) and `χ′ = χ` (from
  `bl(χ′)^X = bl(χ)` for blocks of defect zero). By contrast `(S₃, S₃, 1) ≥_c (S₃, S₃, sgn)`, with
  trivial factor sets and `C_{S₃}(S₃) = 1`, so for `ℓ = 5` the block order is strictly finer.

*Needs:* §3.2; RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1.

### 3.4 Characters of `ℓ′`-degree

For a finite group `X`, `Irr_{ℓ′}(X)` is the set of `χ ∈ Irr(X)` with `ℓ ∤ χ(1)`.

- `Irr_{ℓ′}(X)` is the union, over the `ℓ`-blocks `B` of maximal defect (defect group a Sylow
  `ℓ`-subgroup), of the height zero characters `Irr₀(B)` of ModularCharactersAndBlocksPartII §6.3:
  `h(χ) = ν(χ(1)) − (a − d) ≥ 0` forces `d = a` when `ν(χ(1)) = 0`.
- `Irr_{ℓ′}` is preserved by automorphisms of `X`, which preserve degrees.

**Checks.**

- For an `ℓ`-group `X`, `Irr_{ℓ′}(X)` is the set of linear characters, since `χ(1)` divides `|X|`.
- For an `ℓ′`-group, `Irr_{ℓ′}(X) = Irr(X)`.
- For the principal block of `A₅` at `ℓ = 2`, whose defect groups are the Sylow subgroups `V₄`, the
  height zero characters are those of odd degree `1, 3, 3, 5`, and the character of degree `4`
  lies in a block of defect zero.

*Needs:* ModularCharactersAndBlocksPartII §§6.3, 6.4; Tau Ceti
`Representation.finrank_dvd_card`.

### 3.5 The inductive McKay condition

Let `X` be a finite group (in the applications, the universal covering group of a nonabelian simple
group), `ℓ` a prime, `S` a Sylow `ℓ`-subgroup of `X` and `Γ = Aut(X)_S` the stabilizer of `S` in
the automorphism group. `X` satisfies the **inductive McKay condition** for `ℓ` when there are

- a `Γ`-stable subgroup `N` with `N_X(S) ≤ N ≤ X`, and `N ≠ X` when `N_X(S) ≠ X`, and
- a `Γ`-equivariant bijection `Ω : Irr_{ℓ′}(X) → Irr_{ℓ′}(N)` with
  `(X ⋊ Γ_χ, X, χ) ≥_c (N ⋊ Γ_χ, N, Ω(χ))` for every `χ ∈ Irr_{ℓ′}(X)`, where `Γ_χ` is the
  stabilizer of `χ`

(CS26, Definition 2.7, Späth's formulation; Conventions item 1 for the action of `Γ` on
characters).

- The triples are character triples and the conditions of §3.2 hold: `C_{X⋊Γ_χ}(X) ≤ N ⋊ Γ_χ`,
  because an element `(x, γ)` centralizing `X` has `γ` the inner automorphism of `x⁻¹`, which
  stabilizes `S` only if `x ∈ N_X(S)`.
- The condition is invariant under isomorphisms of `X` and under the choice of `S` (Sylow
  subgroups are conjugate).

**Checks.**

- If `N_X(S) = X` (for instance `X` an `ℓ`-group), `N = X` and `Ω = id` satisfy it, `≥_c` being
  reflexive.
- It implies `|Irr_{ℓ′}(X)| = |Irr_{ℓ′}(N)|`.
- For `X = A₅` and `ℓ = 2`, `N_X(S) = A₄` and `|Irr_{2′}(A₅)| = 4 = |Irr_{2′}(A₄)|` (degrees
  `1, 3, 3, 5` against `1, 1, 1, 3`): a bijection exists, the condition asking further for
  equivariance and `≥_c`.
- For `X = A₅` and `ℓ = 5`, `N_X(S) = D₁₀` and `|Irr_{5′}(A₅)| = 4 = |Irr(D₁₀)|` (degrees
  `1, 3, 3, 4` against `1, 1, 2, 2`).

*Needs:* §§3.2, 3.4; ModularCharactersAndBlocksPartII §1.1 (automorphisms acting on characters)
and ModularCharactersAndBlocksPartII Layer 1; Mathlib `Sylow`, `Subgroup.normalizer`,
`SemidirectProduct`, `MulAut`.

### 3.6 Inductive Alperin–McKay bijections

Let `G` be a finite group and `b` an `ℓ`-block of `G` with non-central defect group `D`, and
`Γ = N_{Aut(G)}(D, b)`, the automorphisms stabilizing `D` and `b`. For a `Γ`-stable subgroup `M`
with `N_G(D) ≤ M < G`, let `B` be the unique block of `M` with defect group `D` and `B^G = b`
(Ruh22, Remark 1.7, from Brauer's first main theorem). An **iAM-bijection** for `b` with respect to
`M` is a `Γ`-equivariant bijection `Ψ : Irr₀(G, b) → Irr₀(M, B)` of height zero characters such that
`Ψ(Irr₀(b | ν)) ⊆ Irr₀(B | ν)` for every `ν ∈ Irr(Z(G))` and
`(G ⋊ Γ_χ, G, χ) ≥_b (M ⋊ Γ_χ, M, Ψ(χ))` for every `χ ∈ Irr₀(G, b)` (Ruh22, Definition 1.8). This is
the general form, for every finite group, of the condition of §3.7.

- It implies `|Irr₀(G, b)| = |Irr₀(M, B)|`; for `M = N_G(D)`, `B` is the Brauer correspondent of
  `b` and this is the Alperin–McKay equality of ModularCharactersAndBlocksPartII §9.2.
- `Γ` acts on the blocks of `G` and of `M` through the transport of blocks by group isomorphisms
  (RepresentationTheory/ModularCharactersAndBlocks §4.2), and on characters as in Conventions
  item 1.

**Checks.**

- For `G = A₅`, `ℓ = 2`, the principal block `b` and `M = N_G(V₄) = A₄`, the counts are `4 = 4`, the
  value of ModularCharactersAndBlocksPartII §9.2's Check.
- A block with central defect group is excluded: for `D ≤ Z(G)`, `N_G(D) = G` leaves no proper `M`.

*Needs:* §§3.3, 3.4; ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2;
RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1.

### 3.7 The inductive Alperin–McKay condition

In the strong blockwise form for noncentral defect: let `H` be a quasisimple group
(FiniteGroupInvariants §1.5), `ℓ` a prime, `b` an `ℓ`-block of `H` with noncentral defect group `D`
and `Γ = Aut(H)_{D,b}`. The **inductive Alperin–McKay condition** for `b` asks for a proper
`Γ`-stable subgroup `M` with `N_H(D) ≤ M < H` and a `Γ`-equivariant bijection
`Ψ : Irr₀(b) → Irr₀(B)`, `B` the block of `M` with defect group `D` inducing `b`, such that for each
`χ`, with `Z = ker χ ∩ Z(H)`, `Ψ(χ)` factors through `M/Z` and the quotient triples satisfy

    (H/Z ⋊ Γ_χ, H/Z, χ̄) ≥_b (M/Z ⋊ Γ_χ, M/Z, Ψ(χ)‾),

`χ̄` and `Ψ(χ)‾` the characters that inflate to `χ` and `Ψ(χ)` (Ruhstorfer, *The Alperin–McKay
and Brauer's height zero conjecture for the prime 2*, Definition 9.1, where `H` is any finite
group; Ruh22, Definitions 1.9 and 1.11). Such a `Ψ` is a **strong iAM-bijection**, and the block
is **AM-good**.

- The definition makes sense for every finite `H`, as in Ruh25, Definition 9.1; the reduction
  theorems use the quasisimple case.
- `Z ⊆ Z(H) ≤ N_H(D) ≤ M`, and `Γ_χ` stabilizes `ker χ` and `Z(H)`, hence acts on `H/Z` and `M/Z`.
- A strong iAM-bijection is an iAM-bijection in the sense of §3.6. The relation `≥_b` for the
  triples of `H` and `M` follows from that of the quotient triples (cited: Ruh25, Remark 9.2), and
  the condition on central characters follows from `≥_c`: for `z ∈ Z(H)` the scalars of `P` and
  `P′` at `zZ`, which lies in `C_{H/Z⋊Γ_χ}(H/Z)`, agree, and they are the values at `z` of the
  central characters of `χ` and of `Ψ(χ)`.

**Checks.**

- It implies `|Irr₀(b)| = |Irr₀(B)|`, the Alperin–McKay equality of ModularCharactersAndBlocksPartII
  §9.2 transported to `M`.
- For `H = A₅`, `ℓ = 2` and the principal block (`D = V₄`, `M = N_H(D) = A₄`) the counts are
  `4 = 4`, as in §9.2's Check of ModularCharactersAndBlocksPartII.
- When `Z(H) = 1`, `Z = 1` and the condition is on the triples
  `(H ⋊ Γ_χ, H, χ) ≥_b (M ⋊ Γ_χ, M, Ψ(χ))`.
- Every `≥_b` relation is a `≥_c` relation, so the condition for a block refines a McKay-type
  bijection on its height zero characters.

*Needs:* §§3.3, 3.4, 3.6; FiniteGroupInvariants §1.5; ModularCharactersAndBlocksPartII §§6.3, 6.4,
9.2.

### Examples

For `X = SL₂(5)`, the universal covering group of `A₅`, and `ℓ = 5`, `N_X(S)` has order `20`, and
both `Irr_{5′}(SL₂(5))` (degrees `1, 2, 2, 3, 3, 4, 4, 6`) and `Irr_{5′}(N_X(S))` (degrees
`1, 1, 1, 1, 2, 2, 2, 2`) have eight elements. On each side four of them are nontrivial on the
centre `{±1}`, and `≥_c` forces `Ω` to match these with each other, through the scalars of `P` and
`P′` on `Z(X) ⊆ C_{X⋊Γ_χ}(X)`.

### Dependencies

§3.1 needs RepresentationTheory/InductionRestriction §§7.2 and 7.5; §3.2 needs §3.1 and
RepresentationTheory/InductionRestriction §7.5; §3.3 needs §3.2 and
RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2 and 7.1; §3.4 needs
ModularCharactersAndBlocksPartII §§6.3 and 6.4; §3.5 needs §§3.2 and 3.4,
ModularCharactersAndBlocksPartII §1.1 and ModularCharactersAndBlocksPartII Layer 1; §3.6 needs
§§3.3 and 3.4, ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4 and 9.2 and
RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2 and 7.1; §3.7 needs §§3.3, 3.4 and 3.6,
ModularCharactersAndBlocksPartII §§6.3, 6.4 and 9.2 and FiniteGroupInvariants §1.5.

## Layer 4: Rational Cherednik algebras

A rational Cherednik algebra deforms the skew group algebra of a finite linear group acting on the
cotangent space `𝔥 ⊕ 𝔥*`, by deforming the commutator of a vector and a covector by a multiple of
the identity and a sum over the reflections. The layer fixes the normalization of the roots and
coroots of a complex reflection and defines the algebras, their homogenized family and the
convention with `𝔥` and `𝔥*` exchanged.

### 4.1 Roots and coroots of a complex reflection

A **reflection** of a finite-dimensional complex vector space `𝔥` is an element `s ∈ GL(𝔥)` of
finite order whose fixed space has codimension one, the pseudoreflections of ReflectionInvariantTheory
Layer 2; equivalently `s` is conjugate to `diag(λ_s⁻¹, 1, …, 1)` with `λ_s ≠ 1` (Etingof and Ma,
*Lecture notes on Cherednik algebras*, §2.2). A **root** of `s` is an eigenvector `α_s ∈ 𝔥*` of
`s` for the contragredient action with eigenvalue `λ_s`, equivalently a nonzero linear form
vanishing on the reflecting hyperplane `ker(1 − s)`; a **coroot** is an eigenvector `α_s^∨ ∈ 𝔥`
with `s α_s^∨ = λ_s⁻¹ α_s^∨`, equivalently a generator of `im(1 − s)`; the pair is normalized by
`⟨α_s^∨, α_s⟩ = 2` (EM10, §2.5).

- `⟨α_s^∨, α_s⟩ ≠ 0` before normalization, because `α_s^∨` spans a complement of the hyperplane;
  the normalized pair is unique up to `(α_s, α_s^∨) ↦ (μ α_s, μ⁻¹ α_s^∨)` with `μ ∈ ℂ^×`, so the
  products `⟨y, α_s⟩⟨α_s^∨, x⟩` used in §4.2 do not depend on the choice.
- `s(y) = y − ½ (1 − λ_s⁻¹) ⟨y, α_s⟩ α_s^∨` for `y ∈ 𝔥`.
- For `w ∈ GL(𝔥)`, `w α_s` and `w α_s^∨` are a root and coroot of `w s w⁻¹`.

**Checks.**

- For `ℤ/2` acting on `𝔥 = ℂ` by `−1`, with basis `y` and dual coordinate `x`, the root is `x` and
  the coroot `2y`: `⟨2y, x⟩ = 2` and `s(y) = y − ½·2·1·2y = −y`.
- For a real reflection and a `W`-invariant inner product, `α_s^∨ = 2(α_s, −)/(α_s, α_s)` as in
  Etingof and Ginzburg, *Symplectic reflection algebras*, §4; for the reflection of a root `α` of a
  Mathlib `RootPairing` the root and coroot are `α` and `α^∨`, with pairing `2`
  (`RootPairing.pairing_same`).
- For `ℤ/3` acting on `ℂ` by a primitive cube root of unity `ζ`, both nontrivial elements are
  reflections, with `λ_s = ζ⁻¹` and `ζ` respectively, and the same normalized pair `(x, 2y)`.
- Normalizing `⟨α_s^∨, α_s⟩ = 1` instead would halve every product `⟨y, α_s⟩⟨α_s^∨, x⟩`: for `ℤ/2`
  the relation of §4.2 would read `[y, x] = t − c·s`, the algebra here called `H_{t,c/2}`.

*Needs:* ReflectionInvariantTheory Layer 2; Mathlib `Module.Dual`, `RootPairing.pairing_same`.

### 4.2 The rational Cherednik algebra

Let `W` be a finite group acting linearly on `𝔥` (Conventions item 5), `S ⊆ W` the set of elements
acting by reflections, `c : S → ℂ` a function invariant under conjugation, and `t ∈ ℂ`. The
**rational Cherednik algebra** `H_{t,c} = H_{t,c}(W, 𝔥)` is the quotient of the skew group algebra
`T(𝔥 ⊕ 𝔥*) ⋊ W`, for the action of `W` on the tensor algebra extending its linear action
(McKaySkewGroup §3.2), by the two-sided ideal generated by

    [x, x′],   [y, y′],   [y, x] − t ⟨y, x⟩ + Σ_{s ∈ S} c(s) ⟨y, α_s⟩ ⟨α_s^∨, x⟩ s

for `x, x′ ∈ 𝔥*` and `y, y′ ∈ 𝔥` (EM10, Proposition 3.2 and Remark 3.3; Etingof and Ginzburg,
(1.15), for Weyl groups, and §4, for real reflection groups). The usual case is the one where `W`
is generated by `S` (a complex reflection group, for instance the Weyl group of a root datum); the
definition and the facts below hold for every finite group acting linearly, `S` possibly empty,
except that the cited PBW theorem is stated for faithful actions, `W ⊂ GL(𝔥)` (EM10, §2.5; EG02, §1,
for finite subgroups of `Sp(𝔥 ⊕ 𝔥*)`). The **homogenized family** is the `ℂ[ℏ]`-algebra `H_ℏ` with
the relation `[y, x] = ℏ(⟨y, x⟩ − Σ_s c(s) ⟨y, α_s⟩⟨α_s^∨, x⟩ s)`, and the **exchanged
convention** is the algebra with `x ∈ 𝔥`, `y ∈ 𝔥*` and
`[y, x] = t⟨y, x⟩ − Σ_s c(s) ⟨α_s^∨, y⟩⟨x, α_s⟩ s`. Boixeda Alvarez and Losev, *Affine Springer
fibers, Procesi bundles, and Cherednik algebras*, §2.3, define the homogenized family in the
exchanged convention, by `[y, x] = ℏ(⟨y, x⟩ − Σ_s c(s) ⟨α_s^∨, y⟩⟨x, α_s⟩ s)` with `x ∈ 𝔥` and
`y ∈ 𝔥*`.

- The relation does not depend on the choice of roots and coroots (§4.1), and the ideal is
  `W`-stable because `c` is conjugation-invariant.
- The exchanged convention is `H_{t,c}(W, 𝔥*)`: for the contragredient representation the
  reflections are the same elements, with root `α_s^∨` and coroot `α_s`.
- `H_ℏ ⊗_{ℂ[ℏ]} ℂ_{ℏ = t} ≅ H_{t, tc}`.
- PBW: for `W` acting faithfully on `𝔥`, multiplication `ℂ[𝔥] ⊗ ℂW ⊗ ℂ[𝔥*] → H_{t,c}` is a linear
  isomorphism (cited: EM10, Proposition 3.5; EG02, Theorem 1.3).
- Functoriality: an isomorphism of representations `(W, 𝔥) ≅ (W′, 𝔥′)` carrying `c` to `c′` induces
  `H_{t,c}(W, 𝔥) ≅ H_{t,c′}(W′, 𝔥′)`.
- Rank one: for `dim 𝔥 = 1`, with a basis `y` of `𝔥` and the dual basis `x` of `𝔥*`, every `s ∈ S`
  has `⟨y, α_s⟩⟨α_s^∨, x⟩ = 2`, the relations `[x, x′]` and `[y, y′]` vanish in the tensor algebra,
  and `H_{t,c}` is the Crawley-Boevey–Holland algebra `(T(V) ⋊ W)/([x, y] − z)` of McKaySkewGroup
  §§5.1 and 5.3 for the representation `V = 𝔥* ⊕ 𝔥` with ordered basis `(x, y)` and the central
  element `z = −t + 2 Σ_{s ∈ S} c(s) s` of `ℂW`, central because `S` is a union of conjugacy
  classes on which `c` is constant.

**Checks.**

- At `t = 0` and `c = 0` the relations make `𝔥` and `𝔥*` commute, and `H_{0,0} = ℂ[𝔥 ⊕ 𝔥*] ⋊ W`,
  the skew group algebra of the symmetric algebra of McKaySkewGroup §3.2; for trivial `W`, `H_{1,0}`
  is the Weyl algebra of `𝔥 ⊕ 𝔥*`.
- For `W = ℤ/2` acting on `ℂ` by `−1` and dual coordinates `x, y`: `[y, x] = t − 2c·s` (EM10,
  Example 3.4). Equivalently `xy − yx = z` with `z = −t + 2c·s`, the rank-one bullet above for
  `W = {±1} ⊂ SL₂(ℂ)` acting on `V = ℂ²` by `−1`; `z` acts by `2c − t` on the trivial and by
  `−2c − t` on the sign representation. Reading `[y, x]` as `xy − yx` would give `z = t − 2c·s`.
- For `S₂` acting on `ℂ²` by swapping, `α_s = x₁ − x₂` and `α_s^∨ = y₁ − y₂` give
  `[y₁, x₁] = t − c·s` and `[y₁, x₂] = c·s`.
- For `λ ∈ ℂ^×`, `y ↦ λy`, `x ↦ x`, `w ↦ w` is an isomorphism `H_{λt,λc} ≅ H_{t,c}`, so for `t ≠ 0`
  one may take `t = 1`; the homogenized family is `H_{ℏ,ℏc}`, with fibre `H_{0,0} = ℂ[𝔥 ⊕ 𝔥*] ⋊ W` at
  `ℏ = 0`, and it does not contain the algebras `H_{0,c}` with `c ≠ 0`.
- For a group acting without reflections (`S = ∅`, for instance `ℤ/2` acting on `ℂ²` by `−1`),
  `H_{1,c}` is the skew group algebra of the Weyl algebra for every `c`.

*Needs:* §4.1; McKaySkewGroup §§3.1, 3.2, 5.1 and 5.3; ReflectionInvariantTheory Layers 2 and 3;
Mathlib `TensorAlgebra`, `SkewMonoidAlgebra`, `RingQuot`.

### Examples

For `S₃` acting on `ℂ³` by permutations, the three transpositions form one conjugacy class, `c` is a
single number, and `[y_i, x_j] = c·s_{ij}` for `i ≠ j`, `[y_i, x_i] = t − c Σ_{j ≠ i} s_{ij}`, the
algebra of EG02, §4, "Example: `S_n`-case" at `n = 3`.

### Dependencies

§4.1 needs ReflectionInvariantTheory Layer 2; §4.2 needs §4.1, McKaySkewGroup §§3.1–3.2,
McKaySkewGroup §§5.1 and 5.3 (for the rank-one case) and ReflectionInvariantTheory Layers 2 and 3.

## Layer 5: Quivers with potential

The layer follows a quiver with potential from the trace space of its completed path algebra to the
Jacobian algebra, the splitting into a trivial and a reduced part, mutation, nondegeneracy, rigidity
and corank, in the sense of Derksen, Weyman and Zelevinsky that Casals and Gao, *A Lagrangian
filling for every cluster seed*, use (§1, footnote 1, and §§2–3). Throughout, `Q` is a finite quiver
(finitely many vertices and arrows) over a field `k`, loops allowed unless stated, with vertex span
`R = ⊕_v k e_v` and arrow span `A = ⊕_a k a`, and `k⟨⟨Q⟩⟩` is its completed path algebra with the
`𝔪`-adic topology (RepresentationTheory/QuiverRepresentations §0.2): the series `Σ_d f_d` of
homogeneous path-algebra elements of path length `d`, with `𝔪` the closed ideal of series with
`f₀ = 0`, `𝔪ⁿ` the series with `f_d = 0` for `d < n`, the closure of a subset `U` equal to
`∩_n (U + 𝔪ⁿ)`, and `kQ` dense in it. We write `W^{(d)}` for the component of path length `d` of an
element `W`.

The theorems of §§5.7 and 5.12 are stated in `Suggested.lean` on Tau Ceti's carriers. There a quiver
on a vertex type `V` whose arrows from `i` to `j` form the type `Q₁(i, j)` is `ArrowQuiver V Q₁`, so
that two quivers on the same vertex set, and their direct sum with arrows `Q₁(i, j) ⊕ Q′₁(i, j)`,
are quivers on one type; `completedPathAlgebra k Q` is Tau Ceti's `TauCeti.gradedCompletion` of the
path-length grading `TauCeti.PathAlgebra.grade k Q`, the completed path algebra of
RepresentationTheory/QuiverRepresentations §0.2, with `W^{(d)}` the `d`-th coefficient of the
series.

### 5.1 The trace space, cyclic equivalence and potentials

For a topological `k`-algebra `U`, its **trace space** is `Tr(U) = U/{U, U}`, where `{U, U}` is
the closure of the `k`-span of the commutators `ab − ba` (Derksen, Weyman and Zelevinsky,
Definition 3.4; Brown and Wemyss, *Local normal forms of noncommutative functions*, Notation 2.6).
Two elements are **cyclically equivalent**, `f ∼ g`, when `f − g ∈ {U, U}` (BW25, Definition 2.7).
A **potential** on `Q` is an element of the closed span of the cyclic paths of positive length in
`k⟨⟨Q⟩⟩` (DWZ08, Definition 3.1), and a **quiver with potential** is a pair `(Q, W)` of a finite
quiver and a potential on it.

- For `U = k⟨⟨Q⟩⟩`, `f ∼ g` exactly when `f_d − g_d` lies in the span of the commutators of
  `kQ` for every `d` (BW25, Remark 2.8, for the free algebra; the same degreewise argument applies
  to every finite quiver, the commutators of paths being homogeneous); on potentials this is the
  closure of the span of the `a₁ a₂ ⋯ a_d − a₂ ⋯ a_d a₁` for cyclic paths (DWZ08, Definition 3.2 and
  Proposition 3.5). `IsCyclicallyEquivalent` is this degreewise form, with Tau Ceti's
  `TauCeti.commutatorSubmodule` of `kQ`.
- With the discrete topology on `kQ`, `{kQ, kQ}` is Tau Ceti's `TauCeti.commutatorSubmodule` and
  `Tr(kQ)` is `TauCeti.cyclicQuotient`; the inclusion `kQ → k⟨⟨Q⟩⟩` induces an injection
  `Tr(kQ) → Tr(k⟨⟨Q⟩⟩)` with dense image.
- A path from `j` to `i ≠ j` is the commutator `[e_i, p]`, so `Tr(k⟨⟨Q⟩⟩)` is topologically
  spanned by the vertex idempotents and the rotation classes of cycles.
- A continuous algebra homomorphism `φ` with `φ|_R = id` maps `{U, U}` into `{U′, U′}` and
  induces `Tr(φ)`.

**Checks.**

- For one loop `x`, `k⟨⟨Q⟩⟩ = k[[x]]` is commutative, `{U, U} = 0` and `Tr = k[[x]]`, the completed
  form of `TauCeti.cyclicQuotientEquivOfComm`.
- For loops `x, y` at one vertex, `xy ∼ yx` although `xy ≠ yx`.
- For arrows `a : 1 → 2` and `b : 2 → 1`, every potential is cyclically equivalent to a unique
  `Σ_{n≥1} α_n (ab)^n` (DWZ08, Example 3.6).

*Needs:* RepresentationTheory/QuiverRepresentations §0.2 (the completed path algebra); Tau Ceti
`TauCeti.commutatorSubmodule`, `TauCeti.cyclicQuotient`,
`TauCeti.cyclicQuotientEquivOfComm`, `TauCeti.gradedCompletion`, `TauCeti.PathAlgebra.grade`.

### 5.2 Cyclic derivatives

For an arrow `a` of `Q`, the **cyclic derivative** `∂_a` is the continuous `k`-linear map
`k⟨⟨Q⟩⟩ → k⟨⟨Q⟩⟩` sending a cycle `a₁ ⋯ a_d` of positive length to
`Σ_{k : a_k = a} a_{k+1} ⋯ a_d a₁ ⋯ a_{k−1}`, the path left after deleting one occurrence of `a`
and reading cyclically from just after it, and every other path (trivial or not cyclic) to `0`
(DWZ08, Definition 3.1, (3.1), where it is defined on potentials). On `kQ` it is Tau Ceti's
`TauCeti.PathAlgebra.cyclicDerivative`, and on potentials it is DWZ08's `∂_a`.

- Continuity: `∂_a(𝔪ⁿ) ⊆ 𝔪^{n−1}`, so `∂_a` is the unique continuous extension of
  `TauCeti.PathAlgebra.cyclicDerivative`.
- `∂_a` vanishes on `{U, U}` (DWZ08, Proposition 3.3; `TauCeti.PathAlgebra.cyclicDerivative_mul_comm`
  on `kQ`), hence is defined on `Tr(k⟨⟨Q⟩⟩)`; on `kQ` this is
  `TauCeti.PathAlgebra.cyclicDerivativeCyclicQuotient`.
- For `a : i → j`, `∂_a f` lies in `e_i k⟨⟨Q⟩⟩ e_j`, the paths from `j` to `i`.
- The cyclic identity `Σ_{h(a) = v} a ∂_a f = Σ_{t(a) = v} (∂_a f) a` at every vertex `v`, from
  `TauCeti.PathAlgebra.sum_ofArrow_mul_cyclicDerivative_eq_sum_cyclicDerivative_mul_ofArrow` by
  continuity.
- The cyclic Leibniz and chain rules (DWZ08, Lemmas 3.8 and 3.9, cited).

**Checks.**

- For loops `x, y` at one vertex and `W = x²y`: `∂_x W = xy + yx` and `∂_y W = x²`.
- `∂_x(xy − yx) = y − y = 0`: cyclically equivalent cycles have the same derivatives.
- For the oriented 3-cycle of Conventions item 4 and `W = abc`: `∂_a W = bc`, `∂_b W = ca`,
  `∂_c W = ab`.
- The left derivative, which keeps the paths beginning with `x` and deletes that `x`, gives `xy`
  on `x²y` and `y` on `xy − yx`; it is not invariant under cyclic equivalence.
- The differential of the reverse arrows of Tau Ceti's three-dimensional Ginzburg algebra
  `TauCeti.ginzburgThreeDifferential` (ZigzagPreprojective §6.1) is `d(a*) = ∂_a W` with the same
  derivative.

*Needs:* §5.1; Tau Ceti `TauCeti.PathAlgebra.cyclicDerivative`,
`TauCeti.PathAlgebra.cyclicDerivative_mul_comm`,
`TauCeti.PathAlgebra.cyclicDerivativeCyclicQuotient`,
`TauCeti.PathAlgebra.sum_ofArrow_mul_cyclicDerivative_eq_sum_cyclicDerivative_mul_ofArrow`;
ZigzagPreprojective §6.1.

### 5.3 The Jacobian algebra

For a quiver with potential `(Q, W)` over `k`, the **Jacobian ideal** `J(W)` is the closure of the
two-sided ideal of `k⟨⟨Q⟩⟩` generated by the `∂_a W`, `a ∈ Q₁`, and the **Jacobian algebra** is
`P(Q, W) = k⟨⟨Q⟩⟩/J(W)`, with the quotient topology (DWZ08, Definition 3.1; BW25, Definition 3.1).

- `P(Q, W)` depends only on the cyclic-equivalence class of `W` (DWZ08, Proposition 3.3).
- `P(Q, W)` is the limit of the `kQ/((∂_a W) + 𝔪ⁿ ∩ kQ)` when `W` is a finite sum of cycles, the
  completion of the Jacobi algebra `kQ/(∂_a W)` of DonaldsonThomasTheoryDictionary §4.2 along the
  arrow ideal.
- The images of the `e_v` are orthogonal idempotents summing to `1`.

**Checks.**

- For a quiver without arrows `P(Q, W) = R = ⊕_v k e_v`, and for one loop with `W = 0` it is
  `k[[x]]`.
- For one loop and `W = x^{n+1}` with `n ≥ 1`, in characteristic `0`, `P(Q, W) = k[[x]]/(xⁿ)`, of
  dimension `n`; the same holds when `char k ∤ n + 1`, while for `char k ∣ n + 1`, `∂_x W = 0` and
  `P = k[[x]]`.
- For loops `x, y, z` and `W = xyz − xzy`, the derivatives are the commutators `yz − zy`,
  `zx − xz`, `xy − yx`, and `P(Q, W) = k[[x, y, z]]`.
- Completion matters: for one loop and `W = x² − x³` in characteristic `0`, `∂_x W = x(2 − 3x)`,
  so `kQ/(∂_x W) ≅ k × k` while `P(Q, W) = k`, the factor `2 − 3x` being a unit of `k[[x]]`.

*Needs:* §5.2; RepresentationTheory/QuiverRepresentations §0.2 (the completed path algebra, for
closures); DonaldsonThomasTheoryDictionary §4.2.

### 5.4 Right-equivalence

Two quivers with potential `(Q, W)` and `(Q′, W′)` on the same vertex set are **right-equivalent**
if there is a continuous `k`-algebra isomorphism `φ : k⟨⟨Q⟩⟩ → k⟨⟨Q′⟩⟩` restricting to the identity
on `R` such that `φ(W)` is cyclically equivalent to `W′` (DWZ08, Definition 4.2). The **direct sum**
`(Q, W) ⊕ (Q′, W′)` is the quiver with the union of the arrow sets on the common vertex set and the
potential `W + W′` (DWZ08, after Definition 4.2). In `Suggested.lean`, `IsRightEquivalent W W′` asks
for a `k`-algebra isomorphism of the completed path algebras of `ArrowQuiver V Q₁` and
`ArrowQuiver V Q′₁` fixing every vertex idempotent, continuity being automatic for finite arrow sets
by the first fact below, and `directSumPotential W W′` is the sum of the images of `W` and `W′` in
the completed path algebra of the quiver with arrows `Q₁(i, j) ⊕ Q′₁(i, j)`, under the maps induced
by the inclusions of arrows (Tau Ceti's `TauCeti.PathAlgebra.mapAlgHom`, applied coefficientwise).

- An algebra homomorphism restricting to the identity on `R` maps `𝔪` into `𝔪′`, hence is
  continuous, and is determined by its values on the arrows; it is an isomorphism exactly when its
  linear part `A → A′` is (DWZ08, §2 and Proposition 2.4).
- Right-equivalence is an equivalence relation, compatible with direct sums, and a right-equivalence
  induces an isomorphism of Jacobian algebras (DWZ08, Proposition 3.7, cited).

**Checks.**

- For one loop in characteristic `0`, `x²` and `x² + x³` are right-equivalent through
  `φ(x) = x(1 + x)^{1/2}`; the binomial series needs `char k ≠ 2`, and in characteristic `2` the two
  are not right-equivalent: `P(x²) = k[[x]]` while `P(x² + x³) = k[[x]]/(x²)`.
- Right-equivalence is an equivalence relation, and rescaling an arrow `a ↦ λa` (`λ ∈ k^×`) is a
  right-equivalence between `(Q, W)` and `(Q, W(λa))`.

*Needs:* §§5.1, 5.3; RepresentationTheory/QuiverRepresentations §0.2 (the completed path algebra,
for continuous homomorphisms and their linear parts); Tau Ceti
`TauCeti.PathAlgebra.mapAlgHom`, `TauCeti.toGradedCompletion`,
`TauCeti.PathAlgebra.vertexIdempotent`.

### 5.5 Trivial quivers with potential

A quiver with potential `(Q, W)` is **trivial** if `W` is cyclically equivalent to a linear
combination of cycles of length two and the cyclic derivatives `∂_a W` span the arrow space `A`;
the vertex set is kept, including vertices without arrows (DWZ08, Definition 4.3). Since `∂_a`
vanishes on commutators (§5.2), the second condition reads `∂W^{(2)} = A` once the first holds, and
`IsTrivialPotential` states it so: every `W^{(d)}` with `d ≠ 2` is a sum of commutators, and the
`∂_a W^{(2)}` span the degree-one part `A` of `kQ`.

- `(Q, W)` with `W` of degree two is trivial exactly when `P(Q, W) = R` (DWZ08, Definition 4.3):
  `J(W) ⊆ 𝔪` has image `∂W` in `𝔪/𝔪² = A`.
- Without loops, a trivial quiver with potential has arrows `a₁, b₁, …, a_N, b_N` and becomes
  `Σ a_k b_k` after a change of arrows (DWZ08, Proposition 4.4, cited).
- Adding a trivial direct summand does not change the Jacobian algebra (DWZ08, Proposition 4.5).

**Checks.**

- Arrows `a : 1 → 2`, `b : 2 → 1` with `W = ab` give a trivial quiver with potential:
  `∂_a W = b` and `∂_b W = a`, and its Jacobian algebra is `R = ke₁ ⊕ ke₂`.
- A quiver without arrows and `W = 0` is trivial, and so is one loop `x` with `W = x²` in
  characteristic `≠ 2`.
- The same arrows `a, b` with `W = 0` are not trivial: the derivatives span `0`.

*Needs:* §§5.2–5.4.

### 5.6 Reduced quivers with potential and the reduced arrow span

For a potential `W` write `W^{(d)}` for its component of path length `d`. A quiver with potential
`(Q, W)` is **reduced** if `W^{(2)}` is cyclically equivalent to `0` and `W^{(1)} = 0`, that is,
`W` lies, up to cyclic equivalence, in the cyclic part of `𝔪³`, the closed span of the cycles of
length at least three (DWZ08, before Theorem 4.6, where loops are excluded and `W^{(1)} = 0`
automatically). For `W` with `W^{(1)} = 0`, the **trivial and reduced arrow spans** are
`A_triv = ∂W^{(2)}`, the span of the `∂_a W^{(2)}`, and `A_red = A/A_triv` (DWZ08, (4.4)). A reduced
`(Q, W)` has `A_triv = 0`, since `∂_a` vanishes on commutators (§5.2). Conversely, when `Q` has no
loops or `char k ≠ 2`, `A_triv = 0` implies that `(Q, W)` is reduced: up to cyclic equivalence
`W^{(2)} = Σ c_{ab} ab`, summed over the unordered pairs `{a, b}` of arrows that form a cycle of
length two (`a = b` a loop allowed), and `∂_a W^{(2)}` has coefficient `c_{ab}` on `b ≠ a` and
`2c_{aa}` on `a`, so these derivatives determine every `c_{ab}` exactly when no `c_{aa}` occurs or
`2` is invertible. `IsReducedPotential W` says that `W^{(0)}`, `W^{(1)}` and `W^{(2)}` are sums of
commutators, that is, that `W` is cyclically equivalent to an element of `𝔪³`; for a potential it is
reducedness.

- Reducedness is invariant under right-equivalence: a right-equivalence maps `𝔪³` into `𝔪³`.
- For `W` with `W^{(1)} = 0`, `φ(W)^{(2)} = φ^{(1)}(W^{(2)})` for the linear part `φ^{(1)}` of a
  right-equivalence, so `dim A_triv` and `dim A_red` are invariants.

**Checks.**

- The oriented 3-cycle with `W = abc` is reduced; the 2-cycle with `W = ab` is not.
- Reduced does not mean 2-acyclic: arrows `a : 1 → 2`, `b : 2 → 1` with `W = abab` form a reduced
  quiver with potential with an oriented 2-cycle.
- Reducedness is invariant under right-equivalence, since `φ` acts on the degree-two part through
  its linear part; a potential with a term of degree one is excluded, because there it fails: one
  loop `x` with `W = x`, and `φ(x) = x + x²`, give `φ(W)^{(2)} = x²`.
- With a loop in characteristic `2`, `A_triv = 0` does not imply reducedness: for one loop `x` and
  `W = x²`, `∂_x W^{(2)} = 2x = 0`, so `A_triv = 0`, while `k⟨⟨Q⟩⟩ = k[[x]]` is commutative,
  `{U, U} = 0` (§5.1), and `x²` is not cyclically equivalent to `0`. In characteristic `≠ 2` the same
  potential has `A_triv = kx`.

*Needs:* §§5.1, 5.2, 5.4; RepresentationTheory/QuiverRepresentations §0.2 (the completed path
algebra, for the order of a series).

### 5.7 The reduced part of a quiver with potential

By the splitting theorem, every quiver with potential `(Q, W)` with `W^{(1)} = 0` over a field `k`,
without loops (the setting of DWZ08) or with loops when `char k ≠ 2`, is right-equivalent to a
direct sum `(Q_triv, W_triv) ⊕ (Q_red, W_red)` of a trivial and a reduced quiver with potential on
the same vertex set, with arrow spans `A_triv` and `A_red`, and the right-equivalence classes of the
two summands are determined by that of `(Q, W)`. Without loops, over any field, this is DWZ08,
Theorem 4.6; with loops and `char k ≠ 2` it is the **splitting theorem with loops**. Both settings
are targets of this section, proved by DWZ08's route below, which with no loops has no symmetric
form to diagonalize and needs no condition on `char k`. `Suggested.lean` states both settings at
once, for every element `W` of `k⟨⟨Q⟩⟩` with `W^{(0)} = 0` and `W^{(1)}` a sum of commutators (for
a potential, `W^{(1)} = 0`): existence as `exists_isRightEquivalent_directSumPotential`, with a
trivial summand (`IsTrivialPotential`) and a reduced one (`IsReducedPotential`) on finite arrow
sets, and uniqueness of both summands up to right-equivalence as
`isRightEquivalent_of_directSumPotential`; for one vertex over `ℂ`, BW25, Theorem 4.5, gives the
normal form `x₁² + ⋯ + x_r² + g` with `g` of order at least three in the remaining loops. Route:
(i) up to cyclic equivalence `W^{(2)}` is a family of bilinear pairings `A_{ij} × A_{ji} → k` for
`i ≠ j` and of symmetric bilinear forms on the loop spans `A_{ii}`, and a change of arrows (DWZ08,
Definition 2.5 and Proposition 2.4) brings it to `Σ_k a_k b_k + Σ_l λ_l x_l²` with all `λ_l ≠ 0`
and the `a_k, b_k, x_l` a basis of `A_triv`, diagonalizing each symmetric form, which needs `2`
invertible; (ii) existence: write `W`, up to
cyclic equivalence, as `Σ_k (a_k b_k + a_k u_k + v_k b_k) + Σ_l (λ_l x_l² + x_l w_l) + W′` with
`u_k, v_k, w_l ∈ 𝔪²` and `W′` free of the `a_k, b_k, x_l` (call it `d`-split when all
`u_k, v_k, w_l` lie in `𝔪^{d+1}`), and run DWZ08, Lemmas 4.8 and 4.7, adding to their substitution
`a_k ↦ a_k − v_k`, `b_k ↦ b_k − u_k` the substitution `x_l ↦ x_l − (2λ_l)⁻¹ w_l`. For a `d`-split
`W` this automorphism `φ` has depth `d`, so `w′_l = φ(w_l) − w_l ∈ 𝔪^{2d+1}` (DWZ08, (2.4)), and it
turns `λ_l x_l² + x_l w_l`, up to cyclic equivalence, into `λ_l x_l² + x_l w′_l + S_{1,l}` with
`S_{1,l} = −(4λ_l)⁻¹ w_l² − (2λ_l)⁻¹ w_l w′_l ∈ 𝔪^{2d+2}`; the `S_{1,l}` are regrouped together with
the `S₁` of the proof of DWZ08, Lemma 4.8, up to cyclic equivalence, as
`Σ_k (a_k u″_k + v″_k b_k) + Σ_l x_l w″_l + S″` with `u″_k, v″_k, w″_l ∈ 𝔪^{2d+1}` and `S″` free of
the `a_k, b_k, x_l`, so that `φ(W)` is cyclically equivalent to a `2d`-split potential; (iii)
uniqueness: DWZ08, Propositions 4.9 and 4.10 with Lemmas 4.11 and 4.12, whose proofs are checked
without condition (4.1), a trivial quiver with potential being one with `∂W = A` (§5.5); the trivial
summand is fixed by the nondegenerate part of the form `W^{(2)}` up to isometry, since a
right-equivalence acts on `W^{(2)}` through its linear part (§5.6). The **reduced part** of `(Q, W)`
is the right-equivalence class of `(Q_red, W_red)` (DWZ08, Definition 4.13). In characteristic `2` a
loop `x` with `W = x²` has `∂_x W = 0` and no such splitting, so the reduced part is not defined
there.

- `P(Q, W) ≅ P(Q_red, W_red)` (DWZ08, Proposition 4.5, with Proposition 3.7).
- The reduced part of a direct sum with a trivial quiver with potential is the reduced part of the
  other summand.

**Checks.**

- A reduced quiver with potential is its own reduced part, and a trivial one has as reduced part
  the arrowless quiver with `W = 0`.
- For arrows `a : 1 → 2`, `b : 2 → 1` and a loop `c` at `1` with `W = ab + c³` (`char k ≠ 2`), the
  reduced part is the loop `c` with potential `c³`.
- The reduced part has `|Q₁| − r` arrows, `r` the rank of the span of the `∂_a W^{(2)}`; for loops
  `x, y` (`char k ≠ 2`) with `W = xy + x²y = (x + x²)y` it has no arrows, the change of variables
  `x ↦ x − x² + 2x³ − ⋯` inverse to `x ↦ x + x²` making `W` equal to `xy`.
- The step of the existence route keeps both terms of `S_{1,l}`: for loops `x, y` (`char k ≠ 2`),
  `W = x² + x w` with `w = xy + y²` (so `d = 1`) and `φ(x) = x − w/2`, `φ(y) = y`, one has
  `w′ = φ(w) − w = −wy/2` and `φ(W) ∼ x² − x wy/2 − w²/4 + w²y/4`; the last term, which contains
  `y⁵/4`, is `−(2λ)⁻¹ w w′`, and a formula with `−(4λ)⁻¹ w²` alone misses it.
- With loops the trivial summand is not determined by its number of arrows: over `ℝ`, one loop with
  `W = x²` and one loop with `W = −x²` are trivial and not right-equivalent, since the degree-two
  part of `φ(x²)` is `c² x²` for the linear coefficient `c ∈ ℝ^×` of `φ(x)`; both have the arrowless
  quiver as reduced part. Over `ℝ`, `x² + x³` splits through `x ↦ x(1 + x)^{1/2}` as `x²`. Without
  loops every trivial quiver with potential becomes `Σ a_k b_k` (DWZ08, Proposition 4.4).

*Needs:* §§5.2, 5.4–5.6; RepresentationTheory/QuiverRepresentations §0.2 (the completed path
algebra, for changes of arrows); Mathlib
`LinearMap.BilinForm.exists_orthogonal_basis`.

### 5.8 Mutation of a quiver with potential

Let `(Q, W)` be a quiver with potential with `W^{(1)} = 0`, and `k` a vertex with no loop and on no
oriented 2-cycle (DWZ08, (5.1), which at `i = k` excludes a loop), with `W` chosen in its
cyclic-equivalence class so that no cycle in it starts or ends at `k` (DWZ08, (5.2)). The
**premutation** `μ̃_k(Q, W)` adds an arrow `[ba]` for each pair of arrows `a` into `k` and `b` out of
`k`, replaces each such `a` and `b` by reversed arrows `a*` and `b*`, substitutes `[ba]` for each
factor `ba` of `W` and adds `Σ_{a,b} [ba] a* b*` (DWZ08, (5.3)–(5.9)); the **mutation**
`μ_k(Q, W)` is the reduced part of the premutation (DWZ08, Definition 5.5). When `Q` has loops, the
reduced part is taken in characteristic `≠ 2` (§5.7), and `μ_k(Q, W)` is the reduced part of the
premutation of the representative `W` chosen: this section states its independence of that choice
only for quivers without loops, the setting of DWZ08 (Definition 4.1, condition (4.1)).

- The premutation creates no loop: a pair `a : i → k`, `b : k → i` would be an oriented 2-cycle
  through `k`.
- For `Q` without loops, the right-equivalence class of `μ_k(Q, W)` depends only on that of
  `(Q, W)` (cited: DWZ08, Theorem 5.2 and Corollary 5.4).
- For `Q` without loops and without oriented 2-cycles (so that `(Q, W)` is reduced), when
  `μ_k(Q, W)` is 2-acyclic, its quiver is the Fomin–Zelevinsky mutation of `Q` at `k` (DWZ08,
  Proposition 7.1, (7.4)), the mutation of ClusterAlgebras §1.1 and Tau Ceti's
  `TauCeti.IceQuiver.mutation`.

**Checks.**

- For linear `A₃`, `a : 1 → 2`, `b : 2 → 3` with `W = 0`, `μ₂` is the oriented 3-cycle
  `[ba] : 1 → 3`, `b* : 3 → 2`, `a* : 2 → 1` with potential `[ba] a* b*`, as in Fomin–Zelevinsky
  quiver mutation (ClusterAlgebras §1.1, `TauCeti.IceQuiver.mutation`).
- Mutating that 3-cycle with its 3-cycle potential at a vertex gives back a linear `A₃` quiver with
  `W = 0`, the 2-cycle created being removed by reduction: at vertex `1` the premutation has the
  2-cycle `c = [[ba]a*] : 2 → 3`, `b* : 3 → 2` and potential `c (b* + a** [ba]*)`, and
  `b* ↦ b* − a** [ba]*` makes it `c b*`, trivial.
- At a sink or a source `k` no arrows are added, and `μ_k` reverses the arrows at `k` and keeps `W`.

*Needs:* §§5.4, 5.7; ClusterAlgebras §1.1; Tau Ceti `TauCeti.IceQuiver.mutation`.

### 5.9 Nondegenerate quivers with potential

A quiver with potential `(Q, W)` without loops is **nondegenerate** if for every finite sequence of
vertices `k₁, …, k_r` with consecutive entries distinct, the quiver of `(Q, W)` and the quivers of
all iterated mutations `μ_{k_i} ⋯ μ_{k₁}(Q, W)` are 2-acyclic, so that every further mutation is
defined (DWZ08, Definition 7.2).

- The quiver of a mutation is defined up to isomorphism, and 2-acyclicity does not depend on the
  representative of a right-equivalence class (DWZ08, Proposition 2.4).
- Mutation creates no loops (§5.8), so no loop ever obstructs a mutation of a loop-free quiver.

**Checks.**

- The Kronecker quiver (arrows `a, b : 1 → 2`) has no cycles, so `W = 0`; every vertex is a sink or a
  source, mutation only reverses arrows, and `(Q, 0)` is nondegenerate.
- The oriented 3-cycle with `W = 0` is degenerate: mutation at a vertex creates an arrow `[ba]`
  opposite to the third arrow, and the premutated potential `[ba] a* b*` has no quadratic term to
  remove the 2-cycle.
- Nondegeneracy is invariant under right-equivalence (by DWZ08, Theorem 5.2, cited).

*Needs:* §5.8.

### 5.10 Rigid quivers with potential

A quiver with potential `(Q, W)` is **rigid** if every cycle of positive length in `k⟨⟨Q⟩⟩` is
cyclically equivalent to an element of the Jacobian ideal `J(W)`; equivalently its deformation space,
the trace space of the Jacobian algebra `P(Q, W)` modulo the image of `R`, vanishes (DWZ08,
Definition 6.10 and (8.1)).

- A rigid reduced quiver with potential without loops is 2-acyclic: for a 2-cycle `ab`, the cyclic
  part of `J(W)` lies in `𝔪³` and `ab` is not cyclically equivalent to an element of it (DWZ08,
  Proposition 8.1).
- Rigidity is invariant under right-equivalence (DWZ08, Proposition 3.7) and, for quivers without
  loops, under mutation of reduced quivers with potential (cited: DWZ08, Corollary 6.11).

**Checks.**

- A quiver without oriented cycles (`W = 0`) is rigid: it has no cycles of positive length.
- The oriented 3-cycle with `W = abc` is rigid: every cycle of positive length is cyclically
  equivalent to `(abc)ⁿ = (abc)^{n−1} a · bc ∈ J(W)`.
- The oriented 3-cycle with `W = (abc)²` is not rigid in characteristic `0`: its deformation space
  has dimension `1`, spanned by the class of `abc` (DWZ08, Example 8.5).

*Needs:* §§5.1, 5.3, 5.4, 5.6, 5.8.

### 5.11 The Hessian corank of a commutative power series

For `g ∈ k⟦x₁, …, x_d⟧` (Mathlib's `MvPowerSeries`) with no constant or linear term, its **Hessian**
is the symmetric matrix `H(g) = (∂_i ∂_j g(0))`, whose off-diagonal entries are the coefficients of
the `x_i x_j` and whose diagonal entries are twice the coefficients of the `x_i²`, and its
**corank** is `d − rank H(g)`. The notion belongs in RightEquivalenceOfFormalPowerSeries, whose
Conventions define the Hessian and its corank at the generality stated here; it is stated in this
roadmap because that roadmap is not among its suppliers.

**Checks.**

- In characteristic `2`, `H(x²) = 0`, so `x²` has corank `1` in one variable, while
  `H(xy) = (0 1; 1 0)` has rank `2`.
- `g = x² + y³` (characteristic `≠ 2`) has corank `1`.

*Needs:* Mathlib `MvPowerSeries`, `Matrix.rank`.

### 5.12 Corank of a potential

For a potential `f` in `k⟨⟨x₁, …, x_d⟩⟩` (one vertex, `d` loops) of order at least two, its
**corank** is `d` minus the rank of the span of the linear forms `∂_{x_i} f₂`, equivalently `d`
minus the rank of the symmetrized coefficient matrix `C + Cᵀ` of the quadratic part
`f₂ = Σ c_{ij} x_i x_j` (BW25, Remark 4.4, which derives this formula from BW25, Definition 4.3,
where the corank is `dim J/J²` for the Jacobson radical `J` of `Jac(f)`). The general form is
`dim_k A_red`, for every quiver with potential with `W^{(1)} = 0` (§5.6).

- It equals `dim_k 𝔪/𝔪²` for the maximal ideal `𝔪` of the local Jacobian algebra `Jac(f)`: the image
  of `J(f)` in `𝔪/𝔪²` is the span of the `∂_{x_i} f₂` (BW25, Remark 4.4).
- For every right-equivalence of `(Q_d, f)` with the direct sum of a trivial and a reduced quiver
  with potential, the reduced summand has exactly `corank f` loops
  (`natCard_arrows_reduced_eq_corank`), in every characteristic: right-equivalence preserves
  `dim A_red` (§5.6), which is the number of arrows of the reduced summand. When `char k ≠ 2` such a
  decomposition exists (§5.7), so the corank is the number of loops of the reduced part of
  `(Q_d, f)`; for `k = ℂ` this is the normal form of BW25, Theorem 4.5.
- It depends only on `f₂` and is invariant under right-equivalence (§5.6).

**Checks.**

- `f = x² + y³` in `k⟨⟨x, y⟩⟩` (characteristic `0`) has corank `1`, and `f = x²y` has corank `2`.
- For `f = x² + y³` (characteristic `0`), `Jac(f) = k[y]/(y²)`, whose maximal ideal has `𝔪/𝔪²` of
  dimension `1 = corank f`.
- The corank of `f` is the corank of the Hessian of its commutative image (§5.11), both being `d`
  minus the rank of `C + Cᵀ`; for `f = xy + yx` in characteristic `≠ 2` both coranks are `0`, while
  in characteristic `2` both are `2`.

*Needs:* §§5.2, 5.3, 5.6, 5.7, 5.11.

### Examples

The oriented 3-cycle with `W = abc` is reduced, rigid and nondegenerate: its mutations are the
linear `A₃` quiver with `W = 0` and back (§5.8), both 2-acyclic. With `W = (abc)²` it is reduced
but neither rigid nor nondegenerate (DWZ08, Example 8.5).

### Dependencies

§§5.1, 5.3, 5.4, 5.6 and 5.7 use RepresentationTheory/QuiverRepresentations §0.2 (the completed
path algebra). §§5.2, 5.5, 5.8–5.10 and 5.12 use it through them, and §5.11 does not use it. §5.1 uses Tau Ceti's cyclic quotient and graded completion;
§5.2 Tau Ceti's cyclic derivative and ZigzagPreprojective §6.1; §5.3 DonaldsonThomasTheoryDictionary
§4.2 for a comparison; §5.8 ClusterAlgebras §1.1 and Tau Ceti's ice-quiver mutation; §5.11 Mathlib's
power series. Within the layer the sections are in build order.

## Layer 6: Sheaves on stacks and prestacks: singular support, parabolic induction and convolution

The categories of geometric representation theory are categories of D-modules or of
ind-constructible sheaves on stacks and ind-schemes. The layer fixes the three sheaf theories, their
extension from schemes of finite type to stacks and prestacks by limits along `!`-pullback, singular
support, and the two operations that the representation theory uses first: parabolic induction on
adjoint quotients and convolution on groups. `k` is the base field of the geometry and `e` the
algebraically closed field of coefficients of characteristic zero, fixed with the sheaf-theoretic
context in §6.1.

### 6.1 Sheaf theories on schemes of finite type

Fix one of the following **sheaf-theoretic contexts** for schemes `X` of finite type over `k`
(Arinkin, Gaitsgory, Kazhdan, Raskin, Rozenblyum and Varshavsky, *The stack of local systems with
restricted variation and geometric Langlands theory with nilpotent singular support*, §1.1.1):

- **Betti:** `k = ℂ`, constructible sheaves of `e`-vector spaces on `X(ℂ)`;
- **de Rham:** `k` algebraically closed of characteristic `0`, `e = k`, holonomic D-modules (the
  coefficient field being algebraically closed, AGKRRV, §1.1.2);
- **étale:** `ℓ ≠ char k`, `e = ℚ̄_ℓ`, constructible `ℓ`-adic étale sheaves.

`Shv(X)_constr` is the small DG category of constructible objects and `Shv(X) = Ind(Shv(X)_constr)`
(AGKRRV, §1.1.4). In the Betti context, for `X` separated and `e = ℂ`, `Shv(X)_constr` is the DG
category, inside the enhanced derived category of sheaves of `e`-modules on `X(ℂ)`
(EnhancedDerivedSheaves §0.1), whose homotopy category is the category `D^b_c(X, ℂ)` of
algebraically constructible complexes of MixedHodgeModulesAndIrregularHodgeTheory §1.2; for any `e`
it is the same construction with coefficients in `e`, of which that section is the case `e = ℂ`.
In the de Rham context `D(X)` is the DG category of all D-modules on `X`, which for smooth `X` is
the derived category of quasi-coherent `D_X`-modules of SpringerResolutionAndCharacteristicCycles
§8.1, with `Shv(X)_constr` the bounded complexes whose cohomology modules are holonomic in the sense
of SpringerResolutionAndCharacteristicCycles §9.4. For `X` affine, or more generally admitting a
closed embedding into a smooth variety `V`, `D(X)` and `Shv(X)_constr` are the corresponding
categories of `V`, restricted to the objects supported on `X`, as Kashiwara's equivalence
(SpringerResolutionAndCharacteristicCycles §9.2) allows; they do not depend on `V`, by the same
equivalence: locally on the ambient varieties, an embedding `X → V₁` and the embedding of `X` into
the product `V₁ × V₂` with a second one both become closed embeddings into `V₁ × 𝔸^N`, through the
graph of a local extension `V₁ → 𝔸^N` of `X → V₂` and through `V₂ ⊆ 𝔸^N` for an affine open of `V₂`
closed in `𝔸^N`. An arbitrary `X` of finite type need not admit such an embedding (the affine line
with a doubled origin is a closed subscheme of no separated variety); for it, `D(X)` and
`Shv(X)_constr` are the limits along `!`-pullback of those of the affine schemes of finite type
mapping to `X`, the definition §6.2 makes for every prestack (FR25, §§2.2.1 and 2.2.3). The
functors are `f^!` for every morphism and `f_*` (de Rham pushforward `f_{*,dR}`) for every
morphism, with `f_! = f_*` for `f` proper; `⊗^!` is the tensor product whose unit is the dualizing
sheaf `ω_X` (AGKRRV, §1.1.3). For a morphism `f : X → Y` of smooth varieties
in the de Rham context they are the inverse image `f^† = Lf^*[dim X − dim Y]` and the direct image
`f_+` of SpringerResolutionAndCharacteristicCycles §9.1, and in the Betti context, for separated
varieties and `e = ℂ`, the functors `f^!` and `Rf_*` of MixedHodgeModulesAndIrregularHodgeTheory
§1.2.
`Lisse(X) ⊆ Shv(X)_constr` consists of the objects whose cohomology sheaves (for the usual
t-structure) are dualizable for `⊗^*`, and `QLisse(X) ⊆ Shv(X)` of those whose cohomology sheaves are
filtered colimits of such (AGKRRV, §1.2 and Definition 1.2.6).

- `Shv(X)` and `D(X)` are presentable stable `e`-linear categories (Conventions item 7), and
  `Shv(X) ⊆ D(X)` in the de Rham context.
- `Lisse(X)^♥` is the category of topological local systems of finite rank in the Betti context
  and of `ℓ`-adic local systems in the étale context; in the de Rham context, for `X` smooth of
  dimension `n`, `Lisse(X)^♥[n]` is the category of `O`-coherent D-modules (AGKRRV, §1.2.3). For
  `X` smooth of dimension `n`, in every context `Lisse(X)^♥[n]` is the category of lisse perverse
  sheaves, the perverse sheaves with singular support in the zero section (AGKRRV, §1.2.4).
- `QLisse(X)` is symmetric monoidal for `⊗^*`, and for `x ∈ X(k)` the `*`-fibre at `x` is a
  t-exact symmetric monoidal functor `QLisse(X) → Vect_e`; for `X` connected it is conservative
  (AGKRRV, §1.2.8, under the standing assumption of its Section 1 that `X` is connected).

**Checks.**

- `Shv(pt) = D(pt) = Vect_e`, and `QLisse(pt) = Vect_e`.
- Conservativity of the fibre functor needs `X` connected: for `X = pt ⊔ pt`,
  `QLisse(X) = Vect_e × Vect_e`, and the `*`-fibre at the first point sends the nonzero object
  `(0, e)` to `0`.
- In the Betti context on `X = 𝔸¹` over `ℂ`, the constant sheaf `e_X`, whose only cohomology sheaf
  is in degree `0`, lies in `Lisse(X)^♥`, and `e_X[1]` is a lisse perverse sheaf. Reading
  `Lisse(X)^♥[1]` as the category of local systems would put `e_X[−1]`, whose cohomology sheaf is in
  degree `1`, in the heart of the usual t-structure.
- On a smooth variety, `D(X)` is the derived category of SpringerResolutionAndCharacteristicCycles
  Layer 8, and in the étale context over `𝔽̄_q` the constructible objects are those of
  GlobalShtukasAndFunctionFieldLanglands §1.4.
- In the de Rham context `Shv(𝔸¹) ⊊ D(𝔸¹)`: the module `D_{𝔸¹}` is compact in `D(𝔸¹)` and not
  holonomic, so it is not a filtered colimit of holonomic objects. FR25, §2.2.3, uses the regular
  holonomic variant, which excludes the exponential D-module `D/D(∂ − 1)`; the holonomic version
  used here contains it.

*Needs:* SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2 and 9.4;
MixedHodgeModulesAndIrregularHodgeTheory §1.2 (Betti constructible complexes and their
operations); EnhancedDerivedSheaves §0.1 (enhanced derived categories of sheaves);
EnhancedDerivedSheaves E5:presentability.1 (ind-completion); GlobalShtukasAndFunctionFieldLanglands
§1.4; EtaleDualityAndPerverseSheaves Layer 2 (the perverse t-structure in the étale context).

### 6.2 Sheaves on stacks and prestacks

For a prestack `Y` over `k` (QuasicoherentSheavesOnPrestacks §2.1), define `Shv(Y)` as the limit of
the `Shv(S)` over the affine schemes `S` of finite type mapping to `Y`, along `!`-pullbacks, and
`Shv(Y)_constr` as the limit of the `Shv(S)_constr`; in the de Rham context `D(Y)` is the same limit
of the `D(S)` (FR25, §2.2.1 for `D(Y)` with `Y` a prestack locally almost of finite type, and §2.2.3
for `Shv(Y)` and `Shv(Y)_constr` with `Y` an algebraic stack; the same limit is taken here for every
prestack). For a prestack `Y` locally almost of finite type, `D(Y)`
depends only on the values of `Y` on reduced affine schemes of finite type: for an affine scheme
`S` of finite type, `D(S)` is the category of D-modules on a smooth ambient variety supported on
the underlying set of `S` (§6.1), which is that of `S_red`, so `!`-pullback along `S_red → S` is
an equivalence; and `S ↦ S_red` is right adjoint to the inclusion of the reduced affine schemes
of finite type over `Y`, so the limit over all `S` mapping to `Y` is the limit over the reduced
ones. For an algebraic stack the limit may be taken over smooth maps `S → Y` (FR25, §2.2.3). For a
group `H` acting on `Y`, the equivariant category is `Shv(Y)^H = Shv(Y/H)` for the quotient prestack
(QuasicoherentSheavesOnPrestacks Layer 7). For a group scheme `K = lim K_α` whose finite-dimensional
quotients `K_α` have pro-unipotent kernels, acting on a scheme `Z` of finite type through `K_α`,
`Shv(Z)^K = Shv(Z/K_α)`, independently of `α` (Arinkin and Gaitsgory, *Singular support of coherent
sheaves and the geometric Langlands conjecture*, §12.2.1, cited).

- `f^!` is defined for every map of prestacks, and `f_*` for ind-representable maps (FR25,
  §2.2.1).
- For an algebraic stack, `Shv(Y)` has a t-structure for which `Shv(Y)_constr` is closed under
  truncations, and Verdier duality is an equivalence `Shv(Y)_constr^{op} ≃ Shv(Y)_constr` (FR25,
  §2.2.3, cited).
- For an algebraic stack locally of finite type over `𝔽̄_q`, the étale context restricts on
  constructible objects to GlobalShtukasAndFunctionFieldLanglands §1.4.

**Checks.**

- For `Y = Spec A` affine of finite type the limit has an initial object and `Shv(Y)` is the
  category of §6.1.
- On `B𝔾_m`, the cohomology of the constant sheaf is the polynomial ring `e[c]` with `c` in degree
  `2`, unbounded, and the constant sheaf is locally compact (its pullback to every scheme mapping
  smoothly is compact) but not compact (FR25, §2.2.2).
- For `K = G[[t]]` acting on a point, `Shv(pt)^{G[[t]]} = Shv(pt/G)`, the kernel of `G[[t]] → G`
  being pro-unipotent.

*Needs:* §6.1; QuasicoherentSheavesOnPrestacks §2.1 and QuasicoherentSheavesOnPrestacks Layer 7;
SchemeAndStackFoundations §§1.19, 1.21; EnhancedDerivedSheaves E3.1 (Kan extensions);
EnhancedDerivedSheaves E5:presentability.2 (limits of presentable categories);
GlobalShtukasAndFunctionFieldLanglands §1.4.

### 6.3 Singular support

For `X` smooth, the **singular support** `SS(F) ⊆ T*X` of a constructible object `F` is: the
characteristic variety (SpringerResolutionAndCharacteristicCycles §8.5) of a coherent D-module, and
of a complex the union over its cohomology modules; Beilinson's singular support for constructible
étale complexes, the smallest closed conical `C` such that `F` is locally acyclic for every
`C`-transversal test pair (Beilinson, *Constructible sheaves are holonomic*, §§1.2–1.3 and Theorem
1.3, existence cited; local acyclicity as in EtaleCohomologyFoundations §F.2.3); and the
microsupport of Kashiwara and Schapira for Betti sheaves (AGKRRV, §G.2, cited). For an arbitrary
`F ∈ Shv(X)`, `SS(F)` is the union of the `SS(F′)` over the constructible subobjects `F′` of the
perverse cohomology sheaves `H^m(F)`, for all `m`, an ind-closed conical subset of `T*X` (AGKRRV,
§H.1.2; FR25, §2.2.4); for `F ∈ D(X)` in the de Rham context it is the union of the characteristic
varieties of the coherent submodules of the cohomology modules of `F`. For a closed conical
`N ⊆ T*X`, `SS(F) ⊆ N` thus means that every perverse cohomology sheaf of `F` (every cohomology
module, for `D(X)`) is a filtered colimit of perverse sheaves (of coherent D-modules) with singular
support in `N` (AGKRRV, §E.5.4); **`Shv_N(X)`** and `D_N(X)` are the full subcategories of such
objects. The ind-completion `Ind(Shv_N(X)_constr)` of the constructible objects with singular
support in `N` is a full subcategory of `Shv_N(X)`, in general a proper one (AGKRRV, §E.5.5 and
§E.2.6).

For a smooth algebraic stack `Y`, the **cotangent stack** `T*Y` is the classical algebraic stack
`Spec H⁰(Sym_{O_Y} T_Y)`, `T_Y` the dual of the cotangent complex of `Y` (AGKRRV, §F.6.1);
concretely, its pullback along a smooth map `f : S → Y` from a scheme is the kernel of the map
`T*S → T*(S/Y)` of vector bundles dual to `T_{S/Y} → T_S`, and the codifferential
`df* : S ×_Y T*Y → T*S` is the inclusion of that kernel. Singular support on `Y` is defined
smooth-locally: for a closed conical substack `N ⊆ T*Y` and `N_S = df*(S ×_Y N)`, **`Shv_N(Y)`**
(and `D_N(Y)`) is the full subcategory of objects `F` with `f^! F ∈ Shv_{N_S}(S)` (resp.
`f^! F ∈ D_{N_S}(S)`) for every such `f`
(AGKRRV, §F.6.3, and §F.8.1 for a stack that is not quasi-compact; FR25, §2.2.4); for constructible
`F`, `SS(F) ⊆ T*Y` is the closed conical substack whose pullback along every such `f` is the
preimage of `SS(f^! F)` under `df*`, and `F ∈ Shv_N(Y)` exactly when `SS(F) ⊆ N`.

- `SS(F)` is conical, and `SS` of a cone lies in the union of the singular supports of its terms;
  `Shv_N(Y)` is a full stable subcategory closed under colimits.
- For `X` smooth, `Shv_{0}(X) = QLisse(X)` and `Shv_{0}(X)_constr = Lisse(X)`, with `0` the zero
  section (AGKRRV, §1.2.9 and §1.2.4).

**Checks.**

- For `N = T*Y` the subcategory is everything. For `N` the zero section and `Y` a smooth scheme it
  is `QLisse(Y)`, which contains the constant sheaf (AGKRRV, Example E.5.6).
- The two readings of "singular support in `N`" differ on `Y = ℙ¹` with `N` the zero section: the
  ind-completion `IndLisse(ℙ¹)` of `Lisse(ℙ¹)` is generated by the constant sheaf, whose
  endomorphism algebra is `e[η]/η²` with `η` in degree `2`, and is the category of modules over that
  algebra; it is not left-complete, and `Shv_N(ℙ¹) = QLisse(ℙ¹)` is its left completion (AGKRRV,
  §E.2.6). A definition of `Shv_N` as `Ind(Shv_N(Y)_constr)` would give `IndLisse(ℙ¹)`.
- `Shv_N(Y) ⊆ Shv_{N′}(Y)` whenever `N ⊆ N′`.
- For a smooth affine group `G` acting on a smooth scheme `X`, the cotangent stack of `X/G` is
  `μ⁻¹(0)/G` for the moment map `μ : T*X → 𝔤*`, dual to the infinitesimal action `X × 𝔤 → TX`; in
  particular `T*(pt/G) = pt/G`, the cotangent complex `𝔤*[−1]` of `pt/G` having no `H⁰`. Taking
  `T*(X/G) = (T*X)/G`, or `𝔤*/G` for `pt/G`, would give `Shv_N` the wrong ambient space.
- On `𝔸¹`, `SS(δ_0)` is the conormal line `T*_0 𝔸¹` and `SS(O)` is the zero section. The supports of
  `O` and of `D/D(x∂ − 1/2)` are both `𝔸¹`, while the singular support of the second is the zero
  section together with `T*_0 𝔸¹`: singular support sees the singular point and support does not.

*Needs:* §§6.1, 6.2; SpringerResolutionAndCharacteristicCycles §8.5; EtaleCohomologyFoundations
§F.2.3; SchemeAndStackFoundations §§1.19 and 1.22 (algebraic stacks, quasi-coherent modules on
them).

### 6.4 Parabolic induction of sheaves on adjoint quotients

Let `G` be a connected reductive group over an algebraically closed `k`, `P ⊂ G` a parabolic
subgroup with Levi quotient `L = P/U_P`, and consider the correspondence of adjoint quotient stacks

    L/L ←q— P/P —p→ G/G,

`q` induced by `P → L` and `p` by `P ⊂ G`. **Parabolic induction** is `Ind_{L⊂P}^G = p_! q^*` from
`Shv(L/L)` to `Shv(G/G)`, in any of the three contexts; `p` is proper, so `p_! = p_*`. This is the
unnormalized functor; a normalization by a cohomological shift depending only on `(G, P)` is a
convention that each use of the functor fixes. Li, Nadler and Yun use the functor in the Betti
context, on sheaves with nilpotent singular support (*Functions on the commuting stack via
Langlands duality*, §§1.3.2 and 5.1).

- `p` factors as `P/P ≅ G̃_P/G → G/G` with `G̃_P = {(gP, h) : g⁻¹hg ∈ P} ⊆ G/P × G` closed; it is
  representable and proper since `G/P` is proper.
- For `P = B`, `G̃_B/G` is the group version of the Grothendieck simultaneous resolution of
  SpringerResolutionAndCharacteristicCycles §2.1.

**Checks.**

- For `P = G` it is the identity.
- Applied to the constant sheaf on `T/T` with `P = B`, its stalk Euler characteristic at a regular
  semisimple `g ∈ GL₂` is `|W| = 2`, the number of Borel subgroups containing `g`; at a regular
  unipotent `g` it is `1`.
- For `P ⊂ Q` with Levi quotients `L` and `M`, `Ind_M^G ∘ Ind_L^M ≅ Ind_L^G` by proper base change,
  `P/U_Q` being a parabolic subgroup of `M` with Levi quotient `L`.

*Needs:* §§6.1, 6.2; ReductiveGroups Layers 7 and 7b (parabolic and Levi subgroups);
SchemeAndStackFoundations §1.21 (quotient stacks); SpringerResolutionAndCharacteristicCycles §2.1;
GlobalShtukasAndFunctionFieldLanglands §1.4 (proper pushforward on stacks in the étale context).

### 6.5 Convolution of D-modules and strong group actions

Work in the de Rham context. For a group ind-scheme `H` of ind-finite type (for instance an affine
algebraic group), the **convolution** of `F, G ∈ D(H)`, the category of §6.2, is
`F ⋆ G = m_*(F ⊠ G)`, making `D(H)` a monoidal DG category with unit `δ_1`, and a **strong action**
of `H` on a DG category `C` is a module structure over `(D(H), ⋆)`, equivalently a comodule
structure over `D(H)` with the coproduct `m^!` (Beraldo, *Loop group actions on categories and
Whittaker invariants*, §1.1 and §2.2.1, for an affine algebraic group).

For an affine algebraic group `G` over `k`, the loop group `G((t))` and the arc group `G[[t]]` are
not of ind-finite type unless `G` is finite, and for them `D(H)` is replaced by the category
`D^*(H)` of Ber17, §3. A **pro-scheme** is a filtered limit `Z = lim_r Z_r` of schemes of finite
type along affine smooth surjections `π`, and `D^*(Z)` is the limit of the `D(Z_r)` along the
pushforwards `π_*`, equivalently the colimit along the pullbacks `π^*` (Ber17, §§3.1.1–3.1.3). An
**ind-pro-scheme** is a filtered colimit `Y = colim_n Y_n` of
pro-schemes along finitely presented closed embeddings `ι`, and `D^*(Y)` is the colimit of the
`D^*(Y_n)` along the pushforwards `ι_*` (Ber17, §3.3.3). For an ind-scheme of ind-finite type this
colimit of the `D(Y_n)` along the `ι_*` is the limit along the right adjoints `ι^!` that defines
`D(Y)` in §6.2 (Ber17, §§3.1.2 and 3.3.2). With the congruence subgroups
`G_r = ker(G[[t]] → G(k[t]/t^r))`, the loop group `G((t))` is an ind-pro-scheme and `D^*(G((t)))`
is the colimit of the `D(G((t))/G_r)` along the pullbacks, each `G((t))/G_r` being an ind-scheme of
ind-finite type (Ber17, Lemmas 3.4.2 and 3.4.3). For a group ind-pro-scheme `H` the **convolution**
`⋆ = m_*`, with the equivalence `D^*(H) ⊗ D^*(H) ≃ D^*(H × H)` given by `⊠`, makes `D^*(H)` a
monoidal DG category (Ber17, Lemma 3.4.5), and a **strong action** of `H` on `C` is a module
structure over `(D^*(H), ⋆)` (Ber17, §4.1); for `H` of ind-finite type it is the strong action
above. For a group pro-scheme `K` acting strongly on `C` (for instance `G[[t]] ⊂ G((t))`), the
**invariants** are `C^K = Hom_{D^*(K)}(Vect, C)`, `K` acting on `Vect` trivially through de Rham
cohomology (Ber17, §§4.1.1–4.1.2); for `K` acting on a space `Y`, `D(Y)^K = D(Y/K)` (Beraldo,
*Tempered D-modules and Borel–Moore homology vanishing*, §2.5.4).

For a group ind-pro-scheme `H`, a group pro-scheme `K ⊆ H` with `H/K` of ind-finite type, and `C`
with a strong `H`-action, there is a **convolution functor** `D(H/K) ⊗ C^K → C`,
`F ⊗ M ↦ F ⋆ M` (Raskin and Yang, *Affine Beilinson–Bernstein localization at the critical level*,
§1.3). For `C = D(X)`, `X` an ind-scheme of ind-finite type with an action of `H`, it is the
geometric convolution: pull `F` back to `H`, take the external product with the `K`-equivariant
object `M` on `X`, descend it along `H × X → H ×^K X`, which needs the `K`-equivariance of `M`, and
push forward along the action map `H ×^K X → X`. Prove that `F ⋆ M` lies in `C^K` when `F` is
`K`-equivariant, and, when `K` has a **Levi decomposition** `K = K_r ⋉ K_u`, with `K_r` a reductive
group and `K_u` a normal pro-unipotent group subscheme (Ber17, §4.2), that these functors make
`D(H/K)^K` a monoidal DG category acting on `C^K`. For `G` reductive, `G[[t]] = G ⋉ G_1` is a Levi
decomposition; for every connected `G` (here `char k = 0`), so is `G[[t]] = L ⋉ K_u`, with `L` a
Levi complement of `G` (ReductiveGroups §6A.4) and `K_u` the preimage in `G[[t]]` of the unipotent
radical `R_u(G)`, which is `R_u(G) ⋉ G_1`. So for `H = G((t))` and `K = G[[t]]` this makes
`D(Gr_G)^{G[[t]]}` monoidal and makes it act on `C^{G[[t]]}` for every category `C` with a strong
`G((t))`-action. Route: `C^K` is the category of `D^*(H)`-linear functors from the coinvariants
`D^*(H) ⊗_{D^*(K)} Vect` to `C` (as in Ber17, §4.3.4); for `K` with a Levi decomposition,
coinvariants agree with invariants (cited: Ber17, Theorem 4.2.4), and the invariants of `D^*(H)`
under `K` acting on the right are `D(H/K)` (cited: Ber21, §2.5.4), so the `D^*(H)`-linear
endofunctors of `D(H/K)`, which are the objects of `D(H/K)^K`, act on `C^K` by composition.

- Associativity and unitality of `⋆` come from those of `m` and proper (ind-proper) base change.
- `D(Gr_G)^{G[[t]]}` is compactly generated and convolution preserves compact objects, `Gr_G` being
  ind-proper (AG15, §12.2.1, cited).

**Checks.**

- `δ_1 ⋆ F ≅ F ≅ F ⋆ δ_1`.
- Invariants are not the objects on which the group acts trivially. For the trivial action on
  `Vect`, the pro-unipotent group `G_1` has `Vect^{G_1} = Vect`, while
  `Vect^{G[[t]]} = Vect^G = D(pt/G)` for connected `G` (Ber21, Remark 2.5.3), the category of the
  last Check of §6.2; for `G = 𝔾_m` the forgetful functor to `Vect`, which is the pullback to the
  point (Ber21, §2.5.4), is not fully faithful, the constant sheaf of `pt/𝔾_m` having endomorphisms
  `e[c]` with `c` in degree `2` (§6.2).
- On `H = 𝔾_a` this is the additive convolution of MixedHodgeModulesAndIrregularHodgeTheory §2.3,
  with `δ_a ⋆ δ_b = δ_{a+b}`.
- For `G = 𝔾_m`, `Gr_G` is, at the reduced level, the discrete lattice `ℤ`, and
  `δ_m ⋆ δ_n = δ_{m+n}`, as in the Check of GlobalShtukasAndFunctionFieldLanglands §1.7.
- For `H` finite (a constant group), `D(H)` is `Vect_e^{⊕H}` and `⋆` is the convolution of
  `H`-graded vector spaces, so a strong action of a finite group is an action on `C`.

*Needs:* §6.2; MixedHodgeModulesAndIrregularHodgeTheory §2.3; FormalConnectionsOpers §§3.1, 3A.5
(loop groups and the affine Grassmannian); GlobalShtukasAndFunctionFieldLanglands §1.7;
GeometricRepresentationCategories §1.1 (actions of groups on categories); ReductiveGroups §6A.4
(Levi complements in characteristic zero).

### Examples

For `G = GL₂` and `P = B`, parabolic induction of the constant sheaf on `T/T` is the
Grothendieck–Springer sheaf on `G/G`, whose stalks have dimension `2` over regular semisimple
elements, `1` over regular unipotent ones and `2` at the identity (the cohomology of `ℙ¹`).

### Dependencies

§6.1 needs SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2 and 9.4,
MixedHodgeModulesAndIrregularHodgeTheory §1.2, EnhancedDerivedSheaves §0.1,
EnhancedDerivedSheaves E5:presentability.1, GlobalShtukasAndFunctionFieldLanglands §1.4 and
EtaleDualityAndPerverseSheaves Layer 2; §6.2 needs §6.1,
QuasicoherentSheavesOnPrestacks §2.1 and QuasicoherentSheavesOnPrestacks Layer 7,
SchemeAndStackFoundations §§1.19 and 1.21, EnhancedDerivedSheaves E3.1,
EnhancedDerivedSheaves E5:presentability.2 and GlobalShtukasAndFunctionFieldLanglands §1.4; §6.3
needs §§6.1–6.2, SpringerResolutionAndCharacteristicCycles §8.5, EtaleCohomologyFoundations §F.2.3
and SchemeAndStackFoundations §§1.19 and 1.22; §6.4 needs §§6.1–6.2, ReductiveGroups Layers 7 and
7b, SchemeAndStackFoundations §1.21, SpringerResolutionAndCharacteristicCycles §2.1 and
GlobalShtukasAndFunctionFieldLanglands §1.4; §6.5 needs §6.2,
MixedHodgeModulesAndIrregularHodgeTheory §2.3, FormalConnectionsOpers §§3.1 and 3A.5,
GlobalShtukasAndFunctionFieldLanglands §1.7, GeometricRepresentationCategories §1.1 and
ReductiveGroups §6A.4.

## Layer 7: The categories of the global geometric Langlands correspondence

On the automorphic side the objects are sheaves on the stack `Bun_G` of `G`-bundles on a curve,
acted on by Hecke modifications; on the spectral side they are quasi-coherent and ind-coherent
sheaves on stacks of local systems for the dual group. The layer defines the categories and functors
that state the theorems of the subject. Throughout, `X` is a smooth projective connected curve over
`k`, `G` a split connected reductive group over `k` with Langlands dual `Ǧ` over `e`
(ReductiveGroupsPartII §RG2.5.1), `Bun_G` the stack of `G`-bundles on `X`
(EndoscopicTransferAndUnitaryTraceComparison §3.1 over any field; GlobalShtukasAndFunctionFieldLanglands
§0.1 over a finite field), and `Shv` one of the contexts of §6.1, with `D` its de Rham version.

### 7.1 The spherical Hecke category and Hecke functors

Let `x ∈ X` be a closed point, `L_xG` and `L_x^+G` the loop and arc groups at `x`, and
`Gr_{G,x} = L_xG/L_x^+G` the affine Grassmannian (FormalConnectionsOpers §§3.1, 3A.5, over `ℂ`;
the fibre at `x` of the Beilinson–Drinfeld Grassmannian of GlobalShtukasAndFunctionFieldLanglands
§1.1). The **spherical Hecke category** is `H^sph_x = Shv(L_x^+G\L_xG/L_x^+G)`, the
`L_x^+G`-equivariant objects of `Shv(Gr_{G,x})` in the sense of §6.2, as the colimit over the
`L_x^+G`-stable finite-dimensional closed subschemes along pushforward (AG15, §12.2.1). Its product
is convolution `A ⋆ B = m_*(A ⊠̃ B)` along the convolution diagram `Gr ×̃ Gr → Gr` (§6.5), its unit
is the `δ`-object at the base point, and its perverse heart is the **Satake category**, which
GlobalShtukasAndFunctionFieldLanglands §1.7 states for perverse `ℓ`-adic sheaves over `𝔽̄_q` and
KloostermanSheavesAndBesselIsocrystals §1.3 for arithmetic and de Rham D-modules. `H^sph_x`
acts on `Shv(Bun_G)` by Hecke modifications at `x`: by pull-push along the Hecke stack of pairs of
bundles with an isomorphism away from `x`, twisted by the pullback of the kernel along the map from
the Hecke stack to `L_x^+G\Gr_{G,x}` (AG15, §12.7; Ber21, §§1.3.1 and 5.2.1; FR25, §2.6.2). For a
representation `V` of `Ǧ`, the **Hecke functor** `H_{V,x}` is the action of the object attached to
`V` by geometric Satake (cited: AG15, §12.2.2). This widens GlobalShtukasAndFunctionFieldLanglands
§1.7, which has the perverse `ℓ`-adic part over `𝔽̄_q`, to the full equivariant category in each
sheaf theory; GeometricSatakeAndFusion §2.4 is the analogue for the `B_dR`-Grassmannian.

- `H^sph_x` is monoidal, compactly generated, and convolution preserves compact objects (AG15,
  §12.2.1, cited).
- The derived Satake equivalence `IndCoh_{Nilp}(Hecke(Ǧ)^spec) ≃ H^sph_x`, with
  `Hecke(Ǧ)^spec = pt/Ǧ ×_{ǧ/Ǧ} pt/Ǧ` (cited: AG15, Corollary 12.5.5, in the de Rham context;
  Beraldo, *Tempered D-modules and Borel–Moore homology vanishing*, Theorem 1.3.3), used in §7.9.

**Checks.**

- The unit is the `δ`-sheaf at the base point of `Gr_{G,x}`.
- For `G = 𝔾_m`, `(Gr_G)_red` is the discrete set `ℤ`, and `δ_m ⋆ δ_n = δ_{m+n}`.
- For `G = 1` the category is `Shv(pt)`, with `⋆` the tensor product.

*Needs:* §§6.2, 6.5; FormalConnectionsOpers §§3.1, 3A.5; GlobalShtukasAndFunctionFieldLanglands
§§1.1, 1.7; KloostermanSheavesAndBesselIsocrystals §1.3; GeometricSatakeAndFusion §2.4;
EndoscopicTransferAndUnitaryTraceComparison §3.1.

### 7.2 Geometric constant term and Eisenstein functors

For a parabolic `P ⊆ G` with Levi quotient `M`, consider `Bun_G ←p— Bun_P —q→ Bun_M` and, for
`μ ∈ π₁(M)`, the components `Bun_P^μ` over `Bun_M^μ`. In the de Rham context the **geometric constant
term** is `CT^μ_* = q_* ∘ p^!` and `CT_* = ⊕_μ CT^μ_*`, and the **Eisenstein functor**
`Eis^μ_! = p_! ∘ q^*` is its left adjoint, with `Eis_! = ⊕_μ Eis^μ_!` (Drinfeld and Gaitsgory,
*Geometric constant term functor(s)*, §0.2.3 and §0.4.1). That `Eis^μ_!` is defined is a theorem
(cited: DG16, §0.3.1, where `p_!` is shown to be defined on the essential image of `q^*`);
`(Eis_!, CT_*)` is then an adjoint pair (DG16, §0.4.1).

- `CT^μ_*` is continuous; the sum and the product of the `CT^μ_*` agree, each landing in its own
  component (DG16, §0.4.1).
- `CT_*` for `P` and for the opposite parabolic are related by `CT^μ_! ≅ CT^{μ,−}_*` (cited: DG16,
  Theorem 0.3.4); this roadmap uses `CT_*`.

**Checks.**

- For `P = G`, `p` and `q` are identities and `CT_* = Eis_! = id`; for a torus `G = T` this is the
  only parabolic.
- For `G = GL₂` and `P = B`, `Bun_P^μ` for `μ = (a, b)` parametrizes extensions of a line bundle of
  degree `b` by one of degree `a`; `p` is schematic and quasi-compact but neither smooth nor proper,
  and `q` is smooth (DG16, Remark 0.2.9), which is why `Eis_! = p_! q^*` needs DG16's theorem while
  `CT_* = q_* p^!` does not.

*Needs:* §6.2; ReductiveGroups Layer 7b; EndoscopicTransferAndUnitaryTraceComparison §3.1.

### 7.3 Cuspidal objects

For `G` reductive and `X` as above, an object `F` of `D(Bun_G)` (or of another sheaf category on
`Bun_G`) is **cuspidal** if its geometric constant term `CT_{P,*}(F)` vanishes for every proper
parabolic `P ⊊ G` (DG16, §1.4.1, where this is `*`-cuspidality); the cuspidal objects form the full
subcategory `D_cusp(Bun_G)`, the right orthogonal of the essential images of the Eisenstein functors
`Eis_!` from proper Levi subgroups (DG16, §1.4.2, after Corollary 1.4.3; FR25, Remark 1.2.7.1,
uses this notion).

**Checks.**

- For `G` a torus there are no proper parabolics, so every object is cuspidal.
- By the adjunction `Eis_! ⊣ CT_*`, `F` is cuspidal iff `Hom(Eis_!(F′), F) = 0` for every proper Levi
  `M` and `F′ ∈ D(Bun_M)`, so the two descriptions agree.
- The cuspidal objects form a full subcategory closed under shifts, cones and retracts.

*Needs:* §7.2; GlobalShtukasAndFunctionFieldLanglands Layer 0;
EndoscopicTransferAndUnitaryTraceComparison §3.1.

### 7.4 The global nilpotent cone and sheaves with nilpotent singular support

Fix a nondegenerate invariant form on `𝔤`, so that `T*Bun_G` is the stack `Higgs_G` of pairs of a
`G`-bundle `P_G` and a Higgs field `φ ∈ Γ(X, 𝔤_{P_G} ⊗ Ω¹_X)` (FR25, §2.4.1). For a closed conical
`G`-stable `Λ ⊆ 𝔤`, `Higgs_{G,Λ}` is the closed substack of Higgs fields with values in `Λ`. The
**global nilpotent cone** is `Nilp = Higgs_{G,𝒩}` for the nilpotent cone `𝒩 ⊆ 𝔤`, and the
**everywhere-irregular subcone** is `Nilp^irreg = Higgs_{G,𝒩^irreg}` for the irregular nilpotent
elements (FR25, §§2.4.2 and 2.5.1). **Sheaves with nilpotent singular support** form the full
subcategory `Shv_Nilp(Bun_G)` of §6.3 (AGKRRV, §14.1.3); the tempered and anti-tempered parts of
§7.9 restrict to it.

- `Nilp` is closed and conical; a Higgs field is nilpotent everywhere exactly when it is nilpotent
  at the generic point of `X`, the form of AGKRRV, §14.1.2.
- The Hecke functors send `Shv_Nilp(Bun_G)` into `Shv_{Nilp×{0}}(Bun_G × X)` (cited: AGKRRV, Theorem
  14.2.4).

**Checks.**

- For `N = T*Bun_G` the subcategory is everything, and for the zero section it consists of the
  objects whose `!`-pullback to every scheme smooth over `Bun_G` lies in `QLisse` (§6.3).
- `Shv_N(Bun_G) ⊆ Shv_{N′}(Bun_G)` whenever `N ⊆ N′`.
- For `G = 𝔾_m` the nilpotent cone of the Lie algebra is `0`, so `Nilp` is the zero section and
  `Shv_Nilp(Bun_{𝔾_m})` consists of the lisse sheaves on `Pic`, in the sense of the zero-section
  case of §6.3.
- For `G = GL₂`, `Nilp^irreg` is `Bun_G` embedded as the zero section (FR25, Example 2.5.1.1).

*Needs:* §§6.3, 7.1; NilpotentOrbits Layer 1 (the nilpotent cone);
EndoscopicTransferAndUnitaryTraceComparison §3.1; GlobalShtukasAndFunctionFieldLanglands §0.1.

### 7.5 The restricted local system prestack

Let `X` be a connected scheme of finite type over `k` (in the applications, a smooth proper curve), `H`
an affine algebraic group over `e` (in the applications, reductive), and fix a sheaf theory with its
category `QLisse(X)` (§6.1). `LS^restr_H(X)` is the prestack on derived affine schemes over `e`
(QuasicoherentSheavesOnPrestacks §2.1) assigning to `S` the space of right t-exact symmetric
monoidal functors `Rep(H) → QCoh(S) ⊗ QLisse(X)` (AGKRRV, §1.4.2). Local systems therefore vary only
in families that are lisse in the fixed sheaf theory. For `H` connected it is an étale stack, a
disjoint union of quotients by `H` of ind-schemes locally almost of finite type (cited: AGKRRV,
Main Theorem 1.4.5). In the de Rham context it maps to the stack `LS_H` of de Rham local systems
(§7.10), through `QLisse(X) ⊆ D(X)`, by a monomorphism that for `H` connected identifies
`LS^restr_H` with its formal completion inside `LS_H` (cited: AGKRRV, §4.1.3, Lemma 4.1.4 and
Proposition 4.1.8). For `x ∈ X(k)` and `V ∈ Rep(H)`, the **tautological vector bundle** `V_x` on
`LS^restr_H` is the image of `V` under the universal functor `Rep(H) → QCoh(LS^restr_H) ⊗ QLisse(X)`
followed by the `*`-fibre at `x`, `QLisse(X) → Vect_e`, which is symmetric monoidal (§6.1); so
`(V ⊗ W)_x = V_x ⊗ W_x`, and in the de Rham context `V_x` is the pullback of the bundle `V_x` on
`LS_H` of §7.10 (AGKRRV, §8.4.9, where the universal functor is written out).

**Checks.**

- For `H` trivial, `LS^restr_H` is a point; for `X = pt` it is `pt/H` (AGKRRV, Example 1.4.3).
- A homomorphism `H → H′` induces `LS^restr_H → LS^restr_{H′}` by restriction along
  `Rep(H′) → Rep(H)`.
- The `e`-points of `LS^restr_H` are the `H`-local systems on `X` in the sheaf theory (AGKRRV,
  §1.4.2); in the de Rham setting they agree with the `e`-points of `LS_H`.

*Needs:* §§6.1, 7.10; QuasicoherentSheavesOnPrestacks §§2.1, 2.2; EnhancedDerivedSheaves
E5:presentability.2 (Lurie's tensor product of presentable categories).

### 7.6 Spectral actions

A **spectral action** is a continuous monoidal action of `QCoh(LS_Ǧ)` on `D(Bun_G)`, or of
`QCoh(LS^restr_Ǧ)` on `Shv_Nilp(Bun_G)`, compatible with the Hecke functors. Compatibility means:
for `V ∈ Rep(Ǧ)` and `x ∈ X`, the tautological vector bundle `V_x`, the universal local system at `x`
in the representation `V` (on `LS_Ǧ` by §7.10, on `LS^restr_Ǧ` by §7.5), acts by the Hecke functor
`H_{V,x}`, compatibly with tensor products of representations and with `x` varying. AGKRRV states
the compatibility in families over `X` (AGKRRV, §14.3.3, with the objects of AGKRRV, §8.4.9); the
pointwise form is its fibre at `x`. This defines the notion of such an action datum; its existence
is a theorem (cited: Gaitsgory and Raskin, *Proof of the geometric Langlands conjecture I*, Theorem
1.2.4 and §1.2.5, for the D-modules on `Bun_G` twisted by the square root of the determinant line
bundle, a category identified with `D(Bun_G)` in GLC1, (1.1), the twist being needed for the Hecke
functors to see `Rep(Ǧ)` itself, GLC1, Remark 1.1.6; AGKRRV, Main Theorem 14.3.2, for
`Shv_Nilp(Bun_G)`).

- The Fargues–Scholze spectral action of AutomorphicGaloisRepresentationsPartII AG2.6.13 is the
  analogue over the Fargues–Fontaine curve; the two are compared there, not here.

**Checks.**

- The trivial representation gives the trivial bundle `O`, which acts as the identity functor.
- For `G = 𝔾_m` (`Ǧ = 𝔾_m`) and `V` the standard character, `V_x` acts by the Hecke functor of the
  modification `L ↦ L(x)` on `Bun_{𝔾_m} = Pic`.
- `V_x ⊗ W_x = (V ⊗ W)_x` acts as `H_{V,x} ∘ H_{W,x}`.

*Needs:* §§7.1, 7.4, 7.5, 7.10; QuasicoherentSheavesOnPrestacks §2.2; EnhancedDerivedSheaves
E5:presentability.2; AutomorphicGaloisRepresentationsPartII AG2.6.13.

### 7.7 The Whittaker coefficient functor

Let `k` be a field of characteristic `0`, algebraically closed as the de Rham context of §6.1
requires (`e = k`), fix a square root `Ω^{1/2}` of the canonical bundle of `X` and
`ρ̌(Ω) = (2ρ̌)(Ω^{1/2})`, a `T`-bundle, for a Borel `B = TN`. Let `Bun_N^Ω = Bun_B ×_{Bun_T} Spec k`
over the point `ρ̌(Ω)`, with `p : Bun_N^Ω → Bun_G` and the **Whittaker character**
`ψ : Bun_N^Ω → 𝔾_a`: for each simple root `α_i`, the two-dimensional `B`-module extending the
trivial character by `α_i` through `N → N/[N, N]` turns a point of `Bun_N^Ω` into an extension of
`O_X` by `α_i(ρ̌(Ω)) = Ω`, hence a class in `H¹(X, Ω)`, and `ψ` is the sum over `i` of the
Serre-duality traces `H¹(X, Ω) ≅ k` of these classes (FR25, §§5.1.1–5.1.3; Frenkel, Gaitsgory and
Vilonen, *Whittaker patterns in the geometry of moduli spaces of bundles on curves*, §§4.1.1–4.1.3,
with the embeddings `ϖ_i` the identity). The **first Whittaker coefficient** of `F ∈ D(Bun_G)` is

    coeff(F) = C_dR(Bun_N^Ω, p^! F ⊗^! ψ^!(exp))[−dim Bun_N^Ω],

with `exp ∈ D(𝔸¹)` the exponential D-module in cohomological degree `−1` (FR25, §§2.7.1 and 5.2.1).
Its **spectral enhancement** is the `QCoh(LS_Ǧ)`-linear functor `coeff^enh : D(Bun_G) → QCoh(LS_Ǧ)`
with `Γ(LS_Ǧ, −) ∘ coeff^enh ≃ coeff`, built from the spectral action (§7.6) and the self-duality of
`QCoh(LS_Ǧ)` (FR25, §1.2.4 and §10.2), with a variant valued in `QCoh(LS^restr_Ǧ)`.

**Checks.**

- For `G = T` a torus, `N` is trivial, `Bun_N^Ω` is a point and `coeff(F)` is the `!`-fibre of `F` at
  the corresponding point of `Bun_T`.
- For `G` of semisimple rank one, e.g. `PGL₂`, `N^Ω` is the line bundle `Ω` viewed as a vector group,
  so `Bun_N^Ω = H¹(X, Ω)/H⁰(X, Ω) ≅ 𝔸¹ × B(𝔾_a^g)`, of dimension `1 − g`, with `ψ` the Serre-duality
  trace `H¹(X, Ω) ≅ k`; the final shift is by `g − 1`.

*Needs:* §§6.2, 7.6, 7.10; VirtualFundamentalClass §0.2 (dimension of an algebraic stack);
EndoscopicTransferAndUnitaryTraceComparison §3.1.

### 7.8 Ind-coherent sheaves and singular support on quasi-smooth stacks

For a quasi-smooth derived algebraic stack `𝒴` over `e` (locally almost of finite type), the
category `IndCoh(𝒴)` is defined in two steps: for a derived affine scheme `Z` it is the
ind-completion of the category `Coh(Z)` of bounded coherent complexes, and for `𝒴` it is the limit
of the `IndCoh(Z)` over the affine schemes `Z` with a smooth map to `𝒴`, along `!`-pullback (AG15,
§1.5.4 and (8.3)); `Coh(𝒴) ⊆ IndCoh(𝒴)` is the limit of the `Coh(Z)` (AG15, §8.2.2). The **singular
locus** `Sing(𝒴)` is the classical stack of pairs of a point and a class in `H^{−1}` of its
cotangent complex (AG15, §2.3, and §8.1.5 for stacks); for `Z → 𝒴` smooth, the singular
codifferential identifies `Sing(𝒴) ×_𝒴 Z` with `Sing(Z)` (AG15, §8.3.1). For `Z` affine, the
**singular support** of `F ∈ IndCoh(Z)` is its support over the algebra of functions on `Sing(Z)`,
acting through the Hochschild classes, and for `F ∈ Coh(Z)` it is the support of `Ext^*(F, F)`
(AG15, Definition 4.1.4 and Lemma 4.1.7); for a closed conical `N_Z ⊆ Sing(Z)`, `IndCoh_{N_Z}(Z)` is
the full subcategory of the objects with singular support in `N_Z`, and it is the ind-completion of
`Coh_{N_Z}(Z) = IndCoh_{N_Z}(Z) ∩ Coh(Z)` (AG15, Definition 4.1.5 and Corollary 4.3.3). For a closed
conical `N ⊆ Sing(𝒴)`, `IndCoh_N(𝒴)` is the full subcategory of `IndCoh(𝒴)` of the objects whose
pullback to every affine `Z` smooth over `𝒴` lies in `IndCoh_{N ×_𝒴 Z}(Z)` (AG15, (8.4)); these are
the objects with **singular support in `N`**, and `Coh_N(𝒴) = IndCoh_N(𝒴) ∩ Coh(𝒴)`. When `𝒴` is a
global complete intersection stack, that is `𝒴 = U ×_V X` for a smooth stack `X`, a smooth schematic
map `V → X` with a section `X → V` and a map to `V` from a smooth stack `U`, all quasi-compact with
affine diagonal (AG15, §§9.1.1 and 9.2.1), `IndCoh_N(𝒴)` is compactly generated and is the
ind-completion of `Coh_N(𝒴)` (cited: AG15, Corollaries 9.2.7 and 9.2.8). This covers
`(pt ×_{ǧ} pt)/Ǧ = pt/Ǧ ×_{ǧ/Ǧ} pt/Ǧ`, with `U = X = pt/Ǧ` and `V = ǧ/Ǧ` along its zero section, and
the stack `LS_Ǧ` of §7.10 (AG15, Proposition 10.6.6 and §11.1.6). For a general quasi-smooth QCA
stack (quasi-compact, with affine automorphism groups of geometric points, AG15, §8.2.11), AG15
proves that `IndCoh_N(𝒴)` is dualizable (Corollary 8.2.12) and leaves its compact generation open,
even for the zero section (Remark 8.2.13). For the zero section, `IndCoh_{0}(𝒴)` is the essential
image of the fully faithful functor `Ξ : QCoh(𝒴) → IndCoh(𝒴)` (cited: AG15, Theorem 4.2.6 for affine
schemes and Corollary 8.2.8 for stacks).

**Checks.**

- For `𝒴` smooth, `Sing(𝒴)` is the zero section and `IndCoh(𝒴) = QCoh(𝒴)`.
- For `𝒴 = pt ×_{𝔸¹} pt = Spec e[ε]` with `ε` in degree `−1`, `Sing(𝒴) = 𝔸¹`; the skyscraper `e`
  has singular support `𝔸¹` and is coherent but not perfect, while `O_𝒴` has singular support `0`.
- On a stack that is not quasi-compact, `IndCoh_N(𝒴)` need not be the ind-completion of `Coh_N(𝒴)`. For
  `𝒴` the disjoint union of countably many copies of `Spec e` and `N = Sing(𝒴)`, the zero section,
  the limit gives `IndCoh(𝒴) = QCoh(𝒴) = ∏_n Vect`. The object `c = (e, e, …)` lies in `Coh(𝒴)`, but
  `Hom(c, ⊕_n δ_n) = ∏_n e` while the colimit of the `Hom(c, ⊕_{n ≤ m} δ_n)` is `⊕_n e`, `δ_n` the
  skyscraper at the `n`-th point; so `c` is not compact in `IndCoh(𝒴)`, although it is compact in
  the ind-completion of `Coh(𝒴)`.
- On classical complete intersection charts the definition agrees with LanglandsParameterStacks
  §1.17's support of `Ext^*_B(N, N)` over the operators `H¹(L^∨) → Ext²`.

*Needs:* QuasicoherentSheavesOnPrestacks §§2.1, 2.2; EnhancedDerivedSheaves E5:presentability.1
(ind-completion) and EnhancedDerivedSheaves E5:presentability.2 (limits of presentable categories);
LanglandsParameterStacks §§1.16, 1.17.

### 7.9 The tempered part of a spherical module category

Under derived Satake `H^sph_x ≃ IndCoh_Nilp((pt ×_{ǧ} pt)/Ǧ)` (§7.1, sheared as in Ber21, §2.6), the
**tempered spherical ideal** `H^{sph,temp}_x` is the monoidal ideal corresponding to
`QCoh((pt ×_{ǧ} pt)/Ǧ)`, the objects with zero singular support (§7.8); it has an idempotent unit, the
**tempered projector** `P`. For a category `C` with an `H^sph_x`-action, `C^{anti-temp}` is the full
subcategory annihilated by `H^{sph,temp}_x`, and the **tempered part** is `C^temp = C/C^{anti-temp}`,
also a full subcategory through the left adjoint of the quotient functor (Ber21, §§1.3.6–1.3.11;
FR25, §2.6.1). For `C = D(Bun_G)` these do not depend on `x` (cited: FR25, §2.6.2).

- `C^temp = H^{sph,temp}_x ⊗_{H^sph_x} C` (Ber21, §1.3.7), and an object `c` is anti-tempered iff
  `Hom(t, c) = 0` for all tempered `t` (Ber21, Definition 1.3.8).

**Checks.**

- For `G = T` a torus the nilpotent cone of `𝔱̌` is `0`, so `H^{sph,temp} = H^sph`, every object is
  tempered and `C^{anti-temp} = 0` (Ber21, Example 1.4.4).
- The tempered projector `P` is idempotent (`P ∗ P ≃ P`) and `C^temp` is identified with `P ∗ C`.
- `C^{anti-temp}` is the kernel of `P ∗ (−)`.

*Needs:* §§7.1, 7.4, 7.8; EnhancedDerivedSheaves E5:presentability.3 (Verdier quotients);
ReductiveGroupsPartII §RG2.5.1.

### 7.10 The stack of de Rham local systems

Let `k` be a field of characteristic `0`, algebraically closed as the de Rham context of §6.1
requires, `e = k`, `X` a scheme of finite type over `k` and `H` an affine algebraic group over `k`.
The **stack of de Rham local systems** `LS_H(X)` is the prestack on derived affine schemes over `k`
(QuasicoherentSheavesOnPrestacks §2.1) whose value on `S` is the space of maps `S × X_dR → pt/H`,
`X_dR` the de Rham prestack of `X` (Arinkin and Gaitsgory, *Singular support of coherent sheaves and
the geometric Langlands conjecture*, §10.1.1); equivalently, by Tannaka duality, the space of right
t-exact symmetric monoidal functors `Rep(H) → QCoh(S) ⊗ D(X)`, with `D(X)` the category of §6.1
(AG15, §10.2; AGKRRV, §4.1.1). For `X` smooth, its points over a classical affine `S` are the
`H`-bundles on `S × X` with a flat connection along `X`, the **de Rham local systems** of `X` in
families over `S` (AG15, Lemma 10.1.6 and §10.2.5). For the curve `X` of this layer and `H = Ǧ` it
is written `LS_Ǧ`.

- `LS_H(X)` is locally almost of finite type (cited: AG15, Proposition 10.3.8 (b)); for `X` a smooth
  complete connected curve it is a quasi-compact algebraic stack and quasi-smooth in the sense of
  AG15, §2.1, so that §7.8 applies to it (cited: AG15, §10.4.3 and Proposition 10.4.5).
- A map `X′ → X` induces `LS_H(X) → LS_H(X′)` by pullback, and a homomorphism `H → H′` induces
  `LS_H(X) → LS_{H′}(X)`.
- For `x ∈ X(k)` and `V ∈ Rep(H)`, the **tautological vector bundle** `V_x` on `LS_H(X)` is the
  pullback of the vector bundle on `pt/H` given by `V` along `LS_H(X) → LS_H(pt) = pt/H`, the map
  induced by `x : pt → X`; `V ↦ V_x` is symmetric monoidal, so `(V ⊗ W)_x = V_x ⊗ W_x`, and for
  `H = 𝔾_m` and `V` the standard character the fibre of `V_x` at `(L, ∇)` is the fibre `L_x`.

**Checks.**

- For `X = pt`, `pt_dR = pt` and `LS_H(pt) = pt/H`, the value that §7.5 gives for `LS^restr_H(pt)`.
- `LS_H` is not `LS^restr_H` in families. For `H = 𝔾_m`, `X` a smooth complete curve of genus
  `g ≥ 1` and a nonzero `ω ∈ H⁰(X, Ω¹)`, the trivial line bundle on `𝔸¹ × X` with the connection
  `d + tω` along `X` is an `𝔸¹`-point of `LS_{𝔾_m}` whose fibres at distinct `t` are not isomorphic,
  since `(t − t′)ω = d log f` forces `f` constant on the proper `X` and so `t = t′`; an `S`-point of
  `LS^restr_{𝔾_m}` with `S` integral is pulled back from `X` (AGKRRV, Example 4.1.5), so this one
  does not factor through `LS^restr_{𝔾_m}`, although the two stacks have the same `e`-points (§7.5).

*Needs:* §6.1; QuasicoherentSheavesOnPrestacks §§2.1, 2.2 and 7.4 (prestacks, quasi-coherent
sheaves, the classifying stack); EnhancedDerivedSheaves E5:presentability.2 (Lurie's tensor product
of presentable categories).

### Examples

For `G = 𝔾_m` all the categories of this layer are explicit: `Bun_{𝔾_m} = Pic`, the Hecke functor of
the standard character is translation by `x`, every object is cuspidal and tempered,
`Shv_Nilp(Pic)` is the zero-section category of lisse sheaves of §6.3, and `coeff` is the `!`-fibre
at `ρ̌(Ω)`.

### Dependencies

§7.1 needs §§6.2 and 6.5, FormalConnectionsOpers §§3.1 and 3A.5,
GlobalShtukasAndFunctionFieldLanglands §§1.1 and 1.7, KloostermanSheavesAndBesselIsocrystals §1.3,
GeometricSatakeAndFusion §2.4 and EndoscopicTransferAndUnitaryTraceComparison §3.1; §7.2 needs §6.2,
ReductiveGroups Layer 7b and EndoscopicTransferAndUnitaryTraceComparison §3.1; §7.3 needs §7.2,
GlobalShtukasAndFunctionFieldLanglands Layer 0 and EndoscopicTransferAndUnitaryTraceComparison §3.1;
§7.4 needs §§6.3 and 7.1, NilpotentOrbits Layer 1, EndoscopicTransferAndUnitaryTraceComparison §3.1
and GlobalShtukasAndFunctionFieldLanglands §0.1; §7.5 needs §§6.1 and 7.10,
QuasicoherentSheavesOnPrestacks §§2.1 and 2.2 and EnhancedDerivedSheaves E5:presentability.2; §7.6
needs §§7.1, 7.4, 7.5 and 7.10, QuasicoherentSheavesOnPrestacks §2.2, EnhancedDerivedSheaves
E5:presentability.2 and AutomorphicGaloisRepresentationsPartII AG2.6.13; §7.7 needs §§6.2, 7.6 and
7.10, VirtualFundamentalClass §0.2 and EndoscopicTransferAndUnitaryTraceComparison §3.1; §7.8 needs
QuasicoherentSheavesOnPrestacks §§2.1 and 2.2, EnhancedDerivedSheaves E5:presentability.1 and
EnhancedDerivedSheaves E5:presentability.2 and LanglandsParameterStacks §§1.16 and 1.17; §7.9 needs
§§7.1, 7.4 and 7.8, EnhancedDerivedSheaves E5:presentability.3 and ReductiveGroupsPartII §RG2.5.1;
§7.10 needs §6.1, QuasicoherentSheavesOnPrestacks §§2.1, 2.2 and 7.4 and EnhancedDerivedSheaves
E5:presentability.2.

## Downstream consumers

- Roadmaps on the McKay and Alperin–McKay reduction theorems state their conditions with Layer 3.
- Roadmaps on Lusztig's classification of the characters of finite reductive groups, Jordan
  decomposition of blocks and the unitriangularity of decomposition matrices use Layers 1 and 2.
- Roadmaps on quivers with potential and their representations use §§5.1–5.7; roadmaps on the
  additive categorification of cluster algebras use §§5.8–5.10; roadmaps on noncommutative
  singularities and contraction algebras use §5.12.
- Roadmaps on rational Cherednik algebras, Calogero–Moser spaces and Procesi bundles use Layer 4.
- Roadmaps on the global geometric Langlands correspondence, on Whittaker coefficients and on
  temperedness use Layers 6 and 7.

## Scope and ownership

This roadmap owns, as definitions with their basic facts and Checks: Schur elements of split
symmetric algebras, the canonical trace of the Iwahori–Hecke algebra of a Coxeter system, generic
degrees, `a`-invariants, truncated induction, Lusztig families and dual
families of finite Coxeter groups with equal parameters (Layer 1); the dual finite reductive group,
rational Lusztig series, unipotent characters of possibly disconnected groups, Jordan decompositions
as data, associated cocharacters and the cocharacter filtration in good characteristic, Springer
isomorphisms, Kawanaka data and generalized Gelfand–Graev characters (Layer 2); character triples,
the orders `≥`, `≥_c` and `≥_b`, `ℓ′`-degree characters, the inductive McKay condition and
inductive Alperin–McKay bijections and conditions (Layer 3); roots and coroots of complex
reflections and rational Cherednik algebras of every finite linear group, whose rank-one case is the
Crawley-Boevey–Holland algebra of McKaySkewGroup §§5.1 and 5.3 (Layer 4); the trace space of a
topological algebra, cyclic equivalence, cyclic derivatives on the completed path algebra, Jacobian
algebras, right-equivalence, trivial and reduced quivers with potential, the reduced part,
mutation, nondegeneracy, rigidity, the Hessian corank of a commutative power series and the corank
of a potential (Layer 5); the three sheaf theories as DG categories on schemes of finite type,
stacks and prestacks, cotangent stacks and singular support on smooth stacks, parabolic induction
on adjoint quotients, D-modules on group ind-pro-schemes such as the loop group, convolution, and
strong group actions with their invariants (Layer 6); and the spherical Hecke category,
constant term and Eisenstein functors, cuspidality, the global nilpotent cone, `Shv_Nilp(Bun_G)`,
the restricted local system prestack, the stack of de Rham local systems, spectral action data,
Whittaker coefficient functors, ind-coherent sheaves with singular support on quasi-smooth stacks
and tempered parts (Layer 7).

Apart from the splitting theorem of §5.7, it owns no research theorem. The existence of
Jordan decompositions, the classification of unipotent
characters, the reduction theorems for the McKay and Alperin–McKay conjectures, the PBW theorem for
Cherednik algebras, the well-definedness of mutation of quivers with potential without loops, the
geometric and derived Satake equivalences,
the existence of spectral actions, the independence of the tempered part from the point and the
geometric Langlands equivalence are cited where a definition needs them. The splitting theorem is a
target of §5.7 in both of its settings, proved by the route of DWZ08 above: without loops over any
field, where it is DWZ08, Theorem 4.6, and with loops in characteristic other than `2`.
This roadmap does not treat Hecke algebras with unequal parameters.

It leaves to named roadmaps:

- Deligne–Lusztig induction, geometric conjugacy and the geometric Lusztig series `E(G^F, κ)`:
  DeligneLusztigTheory §§1.2, 1.7, 1.8; finite reductive groups, Lang's theorem, rational tori,
  parabolic and Levi subgroups and Gelfand–Graev representations: ReductiveGroups Layers 4, 7, 7a,
  7b and 7i; the dual root datum: ReductiveGroupsPartII §RG2.5.1; nilpotent orbits over `ℂ` and
  `sl₂`-triples: NilpotentOrbits §§2.1–2.2.
- The equal-parameter Hecke algebra of a finite Weyl group and Kazhdan–Lusztig theory:
  SpringerResolutionAndCharacteristicCycles §11.3; the type-`A` Hecke algebra and its canonical
  trace: TypeAHeckeAlgebras §§1.1 and 1.4 and Tau Ceti's `TauCeti.TypeAHeckeAlgebra.canonicalTrace`,
  of which §1.2 states the general form for every Coxeter system; Kazhdan–Lusztig and
  `R`-polynomials of Coxeter systems: KazhdanLusztigCombinatorics.
- Blocks, defect groups and block induction: RepresentationTheory/ModularCharactersAndBlocks §§4.2,
  6.2, 7.1; automorphisms acting on characters, heights, Brauer correspondents and the Alperin–McKay
  predicate: ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2; projective representations and
  Clifford obstructions: RepresentationTheory/InductionRestriction §§7.2, 7.5; quasisimple groups:
  FiniteGroupInvariants §1.5.
- Skew group algebras of symmetric and tensor algebras, and deformed preprojective algebras:
  McKaySkewGroup Layers 3 and 5; the rank-one case of rational Cherednik algebras, as the
  Crawley-Boevey–Holland algebra `(T(V) ⋊ Γ)/([x, y] − z)` of a two-dimensional representation:
  McKaySkewGroup §§5.1 and 5.3, with which §4.2 identifies it; pseudoreflections and real
  reflection groups: ReflectionInvariantTheory Layers 2 and 3.
- Path algebras and the completed path algebra with its `𝔪`-adic topology:
  RepresentationTheory/QuiverRepresentations §§0.1–0.2 (RepresentationTheory/QuiverRepresentations
  §0.2 being the completed path algebra); Ginzburg differential graded algebras: ZigzagPreprojective
  §6.1; the uncompleted Jacobi algebra of a potential on representation stacks:
  DonaldsonThomasTheoryDictionary §4.2; quiver and matrix mutation: ClusterAlgebras §1.1. The
  completed Jacobian algebras and cyclic derivatives of §§5.2–5.3 are the completed forms of the
  Jacobi algebra of DonaldsonThomasTheoryDictionary §4.2 and of the potentials of
  ZigzagPreprojective §6.1.
- The commutative Hessian corank of §5.11 belongs in RightEquivalenceOfFormalPowerSeries, whose
  Conventions define it; that roadmap is not a supplier of this one, so §5.11 states the notion at
  the same generality, and the two coincide.
- D-modules on smooth varieties, their inverse and direct images, holonomic modules, their
  characteristic varieties and Kashiwara's equivalence: SpringerResolutionAndCharacteristicCycles
  §§8.1, 8.5, 9.1, 9.2, 9.4; algebraically constructible Betti complexes with rational and complex
  coefficients and their six operations: MixedHodgeModulesAndIrregularHodgeTheory §1.2, of which
  §6.1 states the form with coefficients in any algebraically closed field of characteristic zero;
  additive convolution on `𝔸¹`:
  MixedHodgeModulesAndIrregularHodgeTheory §2.3; formal loop groups and the affine Grassmannian over
  `ℂ`: FormalConnectionsOpers §§3.1, 3A.5; the Beilinson–Drinfeld Grassmannian, `ℓ`-adic sheaves on
  stacks over finite fields and the classical Satake category: GlobalShtukasAndFunctionFieldLanglands
  §§1.1, 1.4, 1.7; `Bun_G`: EndoscopicTransferAndUnitaryTraceComparison §3.1 and
  GlobalShtukasAndFunctionFieldLanglands §0.1; the Fargues–Fontaine Hecke categories and spectral
  action: GeometricSatakeAndFusion §2.4 and AutomorphicGaloisRepresentationsPartII AG2.6.13;
  prestacks and quasi-coherent sheaves: QuasicoherentSheavesOnPrestacks; presentable categories:
  EnhancedDerivedSheaves; singular support on classical parameter stacks: LanglandsParameterStacks
  §§1.16–1.17; dimension of algebraic stacks: VirtualFundamentalClass §0.2.

## Exact supplier contracts

### From Mathlib

`LaurentPolynomial`, `CoxeterSystem`, `CoxeterSystem.length`, `CoxeterSystem.lengthParity`,
`IsSemisimpleRing`, `LinearMap.BilinForm.dualBasis`, `LinearMap.trace`, `Representation.ind`,
`Sylow`, `Subgroup.normalizer`, `Subgroup.centralizer`, `SemidirectProduct`, `MulAut`,
`Module.Dual`, `RootPairing.pairing_same`, `TensorAlgebra`, `SkewMonoidAlgebra`, `RingQuot`,
`MvPowerSeries`, `Matrix.rank`, `LinearMap.BilinForm.exists_orthogonal_basis` (an orthogonal
basis for a symmetric bilinear form on a finite-dimensional space over a field in which `2` is
invertible, used in §5.7), as they are at the pin; nothing further is assumed of them.

### From Tau Ceti

- Hecke algebras and Coxeter groups: `CoxeterMatrix.HeckeAlgebra` (quadratic relation
  `T_s² = c T_s + 1`; with `c = v − v⁻¹` over `ℤ[v, v⁻¹]` the normalization of Conventions item 2,
  `CoxeterMatrix.HeckeAlgebra.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero`),
  `CoxeterMatrix.HeckeAlgebra.basisTw`, `CoxeterMatrix.HeckeAlgebra.lift`,
  `CoxeterMatrix.HeckeAlgebra.Tw_mul_Tw`; `TauCeti.poincarePolynomial`,
  `TauCeti.eval_one_poincarePolynomial`; `CoxeterSystem.parabolic`; for comparison in §1.2, the
  type-`A` canonical trace `TauCeti.TypeAHeckeAlgebra.canonicalTrace` and
  `TauCeti.TypeAHeckeAlgebra.canonicalTrace_Tw_mul_Tw`.
- Characters and Clifford theory: `TauCeti.irreducibleCharacters`,
  `TauCeti.ClassFunction.characterPairing`, `TauCeti.IsProjectiveRep`,
  `TauCeti.IsProjectiveInertiaExtension`, `TauCeti.IsProjectiveInertiaExtension.tensorRep`,
  `Representation.finrank_dvd_card`, `TauCeti.gelfandGraev` (for `GL_n`).
- Path algebras: `TauCeti.pathAlgebra` (later-factor-first), `TauCeti.commutatorSubmodule`,
  `TauCeti.cyclicQuotient`, `TauCeti.cyclicQuotientEquivOfComm`,
  `TauCeti.PathAlgebra.cyclicDerivative`, `TauCeti.PathAlgebra.cyclicDerivative_mul_comm`,
  `TauCeti.PathAlgebra.cyclicDerivativeCyclicQuotient`,
  `TauCeti.PathAlgebra.sum_ofArrow_mul_cyclicDerivative_eq_sum_cyclicDerivative_mul_ofArrow`,
  `TauCeti.ginzburgThreeDifferential`, `TauCeti.IceQuiver.mutation`; for the completed path algebra
  and the statements of `Suggested.lean`, `TauCeti.PathAlgebra.grade`, `TauCeti.gradedCompletion`,
  `TauCeti.mem_gradedCompletion_iff`, `TauCeti.toGradedCompletion`, `TauCeti.pathSpan`,
  `TauCeti.PathAlgebra.vertexIdempotent`, `TauCeti.PathAlgebra.mapAlgHom`,
  `TauCeti.PathAlgebra.mapAlgHom_mem_gradeBy`, `TauCeti.PathAlgebra.gradeBy_const_one` (prefunctors
  bijective on vertices induce graded algebra maps of path algebras).

### From TauCetiRoadmap.RepresentationTheory.QuiverRepresentations

§0.1 (the path algebra in the later-factor-first convention) and
RepresentationTheory/QuiverRepresentations §0.2 (the completed path algebra): for a finite quiver
`Q` over a field `k`, `k⟨⟨Q⟩⟩` is Tau Ceti's `TauCeti.gradedCompletion` of the path-length grading
`TauCeti.PathAlgebra.grade k Q`, the series `Σ_d f_d` with `f_d` in the span of the paths of length
`d` under the Cauchy product (DWZ08, Definition 2.2), with `𝔪` the series with `f₀ = 0`, `𝔪ⁿ` those
with `f_d = 0` for `d < n` (DWZ08, (2.2)), the `𝔪`-adic topology and closures `∩_n (U + 𝔪ⁿ)` (DWZ08,
(2.3)), and the order of a series. Assumed of it: `k⟨⟨Q⟩⟩` is a complete separated topological
`k`-algebra in which `kQ` is dense, with `𝔪ⁿ ∩ kQ = TauCeti.pathSpan k Q n`; an algebra homomorphism
between completed path algebras of quivers on the same vertex set that fixes every vertex idempotent
maps `𝔪` into `𝔪′`, is continuous, is determined by its values on the arrows, and is an isomorphism
exactly when its linear part is (DWZ08, §2 and Proposition 2.4). Layer 5 uses exactly these
statements.

### From TauCetiRoadmap.TypeAHeckeAlgebras

§1.1 (the type-`A` Hecke algebra `H_n(q)` on Tau Ceti's carrier) and §1.4 (its canonical
symmetrizing trace `TauCeti.TypeAHeckeAlgebra.canonicalTrace`), for the comparison in §1.2.

### From TauCetiRoadmap.RepresentationTheory.InductionRestriction

§7.2 (projective representations, factor sets with `ρ(g)ρ(h) = α(g, h) ρ(gh)`), §7.5 (the scalar
Clifford obstruction and the tensor factorization over an invariant simple module), Layers 2 and 5
(induced characters, characters lying over a character of a normal subgroup).

### From TauCetiRoadmap.RepresentationTheory.ModularCharactersAndBlocks

§4.2 (the block partition of `Irr(G)`, transported by group isomorphisms), §6.2 (defect groups),
§7.1 (block induction and Brauer's first main theorem), over a splitting `ℓ`-modular system.

### From TauCetiRoadmap.ModularCharactersAndBlocksPartII

§1.1 (the action of automorphisms on characters), Layer 1, §6.3 (heights and `Irr₀(B)`), §6.4 (the
Brauer correspondent), §9.2 (the Alperin–McKay predicate), with its Conventions on splitting
modular systems.

### From TauCetiRoadmap.FiniteGroupInvariants

§1.5 (quasisimple groups).

### From TauCetiRoadmap.DeligneLusztigTheory

§1.2 (`R_T^G(θ)`), §1.7 (degree and sign), §1.8 (geometric conjugacy and the series `E(G^F, κ)`),
with the conventions of its Layer 1 on signs and `ι : ℚ̄_ℓ ≅ ℂ`.

### From TauCetiRoadmap.ReductiveGroups

Layer 4 (Jordan decomposition, unipotent elements), §6A.4 (Levi complements of connected affine
groups in characteristic zero, for the Levi decomposition of `G[[t]]` in §6.5), Layer 7 (structure
theory, root subgroups), Layer 7a with §7a.5 (the `q`-Frobenius and rational maximal tori), Layer 7b
(parabolic and Levi subgroups), §7i.1 and Layer 7i (regular characters and Gelfand–Graev
representations).

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.5.1 (the dual based root datum and the dual group).

### From TauCetiRoadmap.NilpotentOrbits

Layer 1 (the nilpotent cone), §§2.1–2.2 (Jacobson–Morozov in the group and the gradings of
`sl₂`-triples).

### From TauCetiRoadmap.SpringerResolutionAndCharacteristicCycles

§2.1 (the Grothendieck simultaneous resolution), §8.1 (coherent and quasi-coherent D-modules on
smooth varieties), §8.5 (the characteristic variety), §9.1 (the inverse image `f^†`, the direct
image `f_+` and duality for maps of smooth varieties), §9.2 (Kashiwara's equivalence), §9.4
(holonomic D-modules), §11.3 (the
equal-parameter Hecke algebra of a finite Weyl group, normalized by `(T_s − v)(T_s + v⁻¹) = 0`).

### From TauCetiRoadmap.McKaySkewGroup

§3.1 (skew group algebras `A ⋊ Γ` through Mathlib's `SkewMonoidAlgebra`), §3.2 (the actions on the
symmetric, exterior and tensor algebras extending a linear representation), §§5.1 and 5.3 (the
Crawley-Boevey–Holland algebra `(T(V) ⋊ Γ)/([x, y] − z)` of a two-dimensional representation `V`
of a finite group `Γ` with an ordered basis `(x, y)` and an element `z` of `ℂΓ`, with the sign
`[x, y] = xy − yx`; §4.2 identifies the rank-one rational Cherednik algebras with it).

### From TauCetiRoadmap.ReflectionInvariantTheory

Layer 2 (pseudoreflections and reflecting hyperplanes) and Layer 3 (finite real reflection groups).

### From TauCetiRoadmap.ZigzagPreprojective

§6.1 (the three-dimensional Ginzburg algebra `Γ₃(Q, W)` with `d(a*) = ∂_a W`).

### From TauCetiRoadmap.DonaldsonThomasTheoryDictionary

§4.2 (the Jacobi algebra `kQ/(∂_a W)` of a potential, used for a comparison in §5.3).

### From TauCetiRoadmap.ClusterAlgebras

§1.1 (exchange matrices and matrix mutation).

### From TauCetiRoadmap.MixedHodgeModulesAndIrregularHodgeTheory

§1.2 (algebraically constructible Betti complexes `D^b_c(X, Λ)`, `Λ ∈ {ℚ, ℂ}`, on separated complex
varieties, with `f^*`, `Rf_*`, `Rf_!`, `f^!`, tensor products and Verdier duality; the Betti context
of §6.1 with `e = ℂ`), §2.3 (additive convolution on `𝔸¹`).

### From TauCetiRoadmap.FormalConnectionsOpers

§3.1 (formal loop groups), §3A.5 (the loop Grassmannian over `ℂ`).

### From TauCetiRoadmap.GlobalShtukasAndFunctionFieldLanglands

§0.1 and Layer 0 (`Bun_G` over a finite field), §1.1 (Beilinson–Drinfeld Grassmannians), §1.4
(`ℓ`-adic sheaves on stacks of finite type), §1.7 (the classical Satake category).

### From TauCetiRoadmap.EndoscopicTransferAndUnitaryTraceComparison

§3.1 (`Bun_G` of a smooth projective geometrically connected curve over a field).

### From TauCetiRoadmap.KloostermanSheavesAndBesselIsocrystals

§1.3 (the Satake category of arithmetic and de Rham D-modules on the affine Grassmannian), for
comparison with the heart of §7.1.

### From TauCetiRoadmap.RiemannHypothesisForDirichletLFunctions.FiniteReductiveGroups

§2.1 (regular characters and Gelfand–Graev representations), for comparison in §2.6.

### From TauCetiRoadmap.GeometricSatakeAndFusion

§2.4 (ambient Hecke convolution over the Fargues–Fontaine curve), for comparison.

### From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII

AG2.6.13 (the parameter stack and the geometric spectral action), for comparison.

### From TauCetiRoadmap.LanglandsParameterStacks

§§1.16–1.17 (singularities of parameter stacks and the singular support of parameter complexes on
syntomic charts).

### From TauCetiRoadmap.GeometricRepresentationCategories

§1.1 (actions of groups on categories), for comparison with strong actions.

### From TauCetiRoadmap.EtaleCohomologyFoundations

§F.2.3 (local and universal local acyclicity), used in Beilinson's singular support (§6.3).

### From TauCetiRoadmap.EtaleDualityAndPerverseSheaves

Layer 2 (perverse t-structures and their functor calculus), for the étale context of §6.1.

### From TauCetiRoadmap.VirtualFundamentalClass

§0.2 (dimension of a locally finite-type algebraic stack).

### From TauCetiRoadmap.SchemeAndStackFoundations

§1.19 (algebraic stacks), §1.21 (quotient stacks), §1.22 (quasi-coherent modules on stacks, for
the cotangent stack of §6.3).

### From TauCetiRoadmap.EnhancedDerivedSheaves

§0.1 (enhanced derived categories of sheaves of modules on a site, for the Betti context of §6.1),
E3.1 (Kan extensions and finality), E5:presentability.1–3 (ind-completion, presentable categories,
their limits and Lurie's tensor product, Verdier quotients).

### From TauCetiRoadmap.QuasicoherentSheavesOnPrestacks

§2.1 (prestacks on animated rings), §2.2 (quasi-coherent sheaves), Layer 7 (quotients and
equivariant sheaves) with §7.4 (classical quotient stacks and the classifying stack, for §7.10).

## References

- [AG15] D. Arinkin and D. Gaitsgory, *Singular support of coherent sheaves and the geometric
  Langlands conjecture*, Selecta Math. 21 (2015), arXiv:1201.6343.
- [AGKRRV] D. Arinkin, D. Gaitsgory, D. Kazhdan, S. Raskin, N. Rozenblyum and Y. Varshavsky, *The stack
  of local systems with restricted variation and geometric Langlands theory with nilpotent singular
  support*, arXiv:2010.01906.
- [BAL24] P. Boixeda Alvarez and I. Losev, *Affine Springer fibers, Procesi bundles, and Cherednik
  algebras*, Duke Math. J. 173 (2024), arXiv:2104.09543.
- [BDT20] O. Brunat, O. Dudas and J. Taylor, *Unitriangular shape of decomposition matrices of
  unipotent blocks*, Ann. of Math. 192 (2020), arXiv:1910.08830.
- [Bei16] A. Beilinson, *Constructible sheaves are holonomic*, Selecta Math. 22 (2016),
  arXiv:1505.06768.
- [Ber17] D. Beraldo, *Loop group actions on categories and Whittaker invariants*, Adv. Math. 322
  (2017), arXiv:1310.5127.
- [Ber21] D. Beraldo, *Tempered D-modules and Borel–Moore homology vanishing*, Invent. Math. 225
  (2021), arXiv:1904.10903.
- [BW25] G. Brown and M. Wemyss, *Local normal forms of noncommutative functions*, Forum Math. Pi 13
  (2025), arXiv:2111.05900.
- [Car85] R. W. Carter, *Finite groups of Lie type: conjugacy classes and complex characters*, Wiley
  (1985).
- [CG24] R. Casals and H. Gao, *A Lagrangian filling for every cluster seed*, Invent. Math. 237
  (2024), arXiv:2308.00043.
- [CS26] M. Cabanes and B. Späth, *The McKay conjecture on character degrees*, Ann. of Math. 203
  (2026), arXiv:2410.20392.
- [DG16] V. Drinfeld and D. Gaitsgory, *Geometric constant term functor(s)*,
  arXiv:1311.2071.
- [DM20] F. Digne and J. Michel, *Representations of finite groups of Lie type*, second edition,
  London Math. Soc. Student Texts 95, Cambridge University Press (2020).
- [DWZ08] H. Derksen, J. Weyman and A. Zelevinsky, *Quivers with potentials and their representations
  I: mutations*, Selecta Math. 14 (2008), arXiv:0704.0649.
- [EG02] P. Etingof and V. Ginzburg, *Symplectic reflection algebras, Calogero–Moser space, and
  deformed Harish-Chandra homomorphism*, Invent. Math. 147 (2002), arXiv:math/0011114.
- [EM10] P. Etingof and X. Ma, *Lecture notes on Cherednik algebras*, arXiv:1001.0432.
- [FGV01] E. Frenkel, D. Gaitsgory and K. Vilonen, *Whittaker patterns in the geometry of moduli
  spaces of bundles on curves*, arXiv:math/9907133.
- [FR25] J. Færgeman and S. Raskin, *Non-vanishing of geometric Whittaker coefficients for reductive
  groups*, J. Amer. Math. Soc. 38 (2025), arXiv:2207.02955.
- [Gec17] M. Geck, *A first guide to the character theory of finite groups of Lie type*,
  arXiv:1705.05083.
- [GLC1] D. Gaitsgory and S. Raskin, *Proof of the geometric Langlands conjecture I: construction of the
  functor*, arXiv:2405.03599.
- [GM20] M. Geck and G. Malle, *The character theory of finite groups of Lie type: a guided tour*,
  Cambridge Studies in Advanced Mathematics 187, Cambridge University Press (2020).
- [LNY24] P. Li, D. Nadler and Z. Yun, *Functions on the commuting stack via Langlands duality*, Ann.
  of Math. 200 (2024), arXiv:2301.02618.
- [Lus03] G. Lusztig, *Hecke algebras with unequal parameters*, CRM Monograph Series 18 (2003),
  arXiv:math/0208154 (numbering of v2).
- [Lus14] G. Lusztig, *Families and Springer's correspondence*, Pacific J. Math. 267 (2014),
  arXiv:1201.5593.
- [Lus84] G. Lusztig, *Characters of reductive groups over a finite field*, Annals of Mathematics
  Studies 107, Princeton University Press (1984).
- [Ruh22] L. Ruhstorfer, *Jordan decomposition for the Alperin–McKay conjecture*, Adv. Math. 394
  (2022), arXiv:2010.04499.
- [Ruh25] L. Ruhstorfer, *The Alperin–McKay and Brauer's height zero conjecture for the prime 2*,
  Ann. of Math. 201 (2025), arXiv:2204.06373 (numbering of v1, titled there *The Alperin–McKay
  conjecture for the prime 2*).
- [RY24] S. Raskin and D. Yang, *Affine Beilinson–Bernstein localization at the critical level*, Ann.
  of Math. 200 (2024), arXiv:2203.13885.
- [Spa25] B. Späth, *Extensions of characters in type D and the inductive McKay condition, II*,
  Invent. Math. 242 (2025), arXiv:2304.07373.
