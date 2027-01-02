# Roadmap: assembly maps and the Novikov conjecture

**Summary.** For a closed oriented `d`-manifold `M`, a discrete group `G`, a map `f : M → BG` and a
class `x ∈ H^(d−4i)(BG; ℚ)`, the higher signature is `⟨f^*x ⌣ L_i(M), [M]⟩`, where `L_i(M)` is the
component of degree `4i` of the Hirzebruch `L`-class. The Novikov conjecture says that higher
signatures are invariant under orientation-preserving homotopy equivalences. The goal is to prove
this for every discrete group `G` and for both smooth and topological manifolds.
The symmetric signature is a homotopy invariant in the `L`-theory of the group ring.
It is the image of the homology class `f_*(L(M) ∩ [M])` under assembly. Rational injectivity
of assembly therefore gives the claimed invariance.

The objects are the orbit category of a group, families of subgroups and their classifying spaces,
equivariant homology theories with coefficients in spectra over the orbit category, the projective
`L`-theory of rings with involution and of Banach `*`-algebras, and the symmetric signature. The
headline theorems are the following, for a discrete group `G`.

* **Assembly for `ℓ¹G`.** If `G` is countable, assembly over the finite subgroups followed by
  extension of scalars is an isomorphism
  `H^G_j(E_Fin G; L^ℂ) ⊗ ℚ ≅ L_j(ℓ¹G) ⊗ ℚ` for every `j ∈ ℤ`. For torsion free `G` this reads
  `L_j(ℓ¹G) ⊗ ℚ ≅ ⊕_k H_(j−2k)(BG; ℚ)`.
* **Vanishing.** If `G` is countable, `A` is a separable `G`-C*-algebra and `L(ℓ¹(H, A)) ⊗ ℚ = 0`
  for every finite subgroup `H ≤ G`, then `L(ℓ¹(G, A)) ⊗ ℚ = 0`.
* **Hermitian transfer.** For finitely generated `G`, a nonsingular Hermitian form over the
  unitization of `ℓ¹(G, A)` is recovered, up to a factor of two and a scalar form, from
  self-adjoint almost idempotent matrices of arbitrarily small propagation in a metric on
  probability measures on `G`.
* **Novikov conjecture.** For closed oriented manifolds `M`, `M′`, an orientation preserving
  homotopy equivalence `ψ : M′ → M` and `f : M → BG`, the higher signatures of `(M′, f ∘ ψ)` and
  `(M, f)` agree.

SurgeryTheory supplies Poincaré complexes and Ranicki's chain level `L`-groups.
HermitianKTheoryOfPoincareCategories and GeometryOfNumbersAndQuadraticArithmetic supply the
`L`-spectra of Poincaré categories. OperatorKTheory supplies equivariant Kasparov theory.
CharacteristicClasses supplies the `L`-class and TangentialBordism the oriented bordism homology
theory.

Layer 1 sets up rational `L`-theory of rings with involution and of complex Banach `*`-algebras.
Layer 2 builds assembly maps over the orbit category. Layer 3 builds higher signatures and the
symmetric signature and reduces the Novikov conjecture to rational injectivity of assembly. Layers 4
to 7 prove the Hermitian transfer theorem: paths in a group, a path of orthogonal projections, a
connection with small curvature, and finite matrices. Layer 8 deduces the vanishing theorem, Layer 9
the assembly isomorphism, and Layer 10 the Novikov conjecture.

## How to read the build

Layers 1 to 3 are general theory, and each of their definitions is wanted with its basic API
independently of the proof that follows. Layer 3 ends with the implication "rational injectivity of
assembly over `ℚ` implies the Novikov conjecture", which uses nothing from Layers 4 to 9. Layers 4
to 7 are one argument and end in the transfer theorem; Layer 4 and Layer 5 are algebra and calculus
of differential forms, Layer 6 is analysis on the word metric of `G`, and Layer 7 passes to finite
matrices. Layers 8 and 9 are `L`-theory and Kasparov theory. Layer 10 combines Layer 3 with Layer 9.
Layers 4 to 6 use only Mathlib and §1.2, so they can be
built in parallel with the rest of Layers 1 to 3.

Suggested homes: `TauCeti/Algebra/LTheory/` and `TauCeti/AlgebraicTopology/Assembly/` for Layers
1–3, `TauCeti/Analysis/CStarAlgebra/Assembly/` for Layers 4–9.

## Conventions

- **Groups.** `G` is a discrete group. Countability and finite generation are stated where used.
  For finitely generated `G`, `|g|` is the word length and `d_G` the left invariant word metric of a
  finite symmetric generating set fixed once and for all.
- **Rings and modules.** A ring with involution `R` is a unital ring with an additive,
  anti-multiplicative involution `a ↦ a^*` (Mathlib `StarRing`). Throughout Layers 1 to 9, `2` is
  invertible in `R`. Forms live on finitely generated projective **right** modules; a matrix acts on
  column vectors from the left. Suppliers that state their theory for left modules are applied to
  `R^op`, which the involution identifies with `R`.
- **`L`-theory.** `L(R)` is the projective symmetric `L`-theory spectrum of the perfect complexes
  over `R` with the duality of the involution, `L_j(R) = π_j L(R)` and `L_Q(R) = L(R) ⊗ ℚ`. Since
  `2` is invertible the symmetric, quadratic and genuine structures agree. `L_0(R)` is the Witt
  group of nonsingular Hermitian forms on finitely generated projective modules.
- **Nonunital algebras.** For a complex `*`-algebra `I`, `I⁺ = I ⊕ ℂ` is the unitization,
  `aug : I⁺ → ℂ` the augmentation with scalar section `ι`, and
  `L(I) = fib(L(I⁺) → L(ℂ))`.
- **Crossed products.** For a complex `G`-C*-algebra `(A, α)`, `ℓ¹(G, A)` consists of the sums
  `Σ a_g [g]` with norm `Σ ‖a_g‖ < ∞`, product `(a[g])(b[k]) = a α_g(b) [gk]` and involution
  `(a[g])^* = α_(g⁻¹)(a^*) [g⁻¹]`. It is a Banach `*`-algebra and is not completed to a C*-algebra.
  The action is `TauCeti.CStarAction` for `G` with the discrete topology. `ℓ¹G = ℓ¹(G, ℂ)`.
- **Graded signs.** `[S, T] = ST − (−1)^(ij) TS` for operators of parities `i, j`.
- **Classifying spaces.** `BG` is any Hausdorff CW `K(G, 1)`; `TauCeti.classifyingSpace G` is the
  chosen model and ClassifyingSpaces compares the others with it. `H_n(BG; ℚ)` agrees with
  Mathlib's `groupHomology (Rep.trivial ℚ G ℚ) n`.
- **Manifolds.** Closed means compact without boundary. `[M]` is the fundamental class of the
  orientation. The `L`-class is the multiplicative class of the series `x / tanh x`, so that
  `⟨L_k(M), [M]⟩` is the signature of a closed oriented smooth `4k`-manifold.

## Layer 1: rational `L`-theory of rings and Banach algebras

### 1.1 Projective `L`-theory of rings with involution

Define `L(R)`, `L_j(R)` and `L_Q(R)` as in *Conventions*, functorially in maps of rings with
involution, and define the same for small additive categories with duality in which `2` is
invertible, through their bounded complexes of projective objects. Prove:

- `L_0(R)` is the Witt group of nonsingular Hermitian forms on finitely generated projective right
  `R`-modules: the monoid of isometry classes modulo stabilization by hyperbolic forms.
- `L_(j+4)(R) ≅ L_j(R)`, and for a complex `*`-algebra with conjugate linear involution,
  multiplication by `i` gives `L_(j+2)(R) ≅ L_j(R)`.
- `L` takes finite products to products, is invariant under matrix corners with `p = p^* = p²`
  full, and preserves filtered colimits.
- `L(ℂ)` with complex conjugation has `L_(2k)(ℂ) ⊗ ℚ ≅ ℚ` by the signature and
  `L_(2k+1)(ℂ) ⊗ ℚ = 0`. `L_(4k)(ℚ) ⊗ ℚ ≅ ℚ` by the signature, and the other rational groups of
  `ℚ` vanish.
- For a finite group `H`, `L_Q(ℚH) → L_Q(ℝH)` is an equivalence (Ranicki, Proposition 22.33), and
  `L_Q(ℝH) → L_Q(ℂH)` is split injective: restriction of scalars and the real part of the form
  recover two copies of the original form in the basis `1, i`.

**Checks.**

- `L_0(ℂ) ≅ ℤ` by the signature, with generator the form `⟨1⟩`.
- `L_0(ℂ[ℤ/2]) ≅ ℤ²`, one signature for each character.
- The hyperbolic form on `P ⊕ P^*` is zero in `L_0(R)`.

*Needs:* GeometryOfNumbersAndQuadraticArithmetic §6.8a; HermitianKTheoryOfPoincareCategories §§0.2, 3.1, 4.5; SurgeryTheory §§7.1, 7.4, 7.5.

### 1.2 Complex Banach `*`-algebras

For complex Banach algebras with continuous involution prove that `L_Q` is homotopy invariant,
takes short exact sequences `0 → I → B → B/I → 0` to fibre sequences, and is invariant under matrix
corners; and that if `(B_i)` is a directed family of closed `*`-subalgebras of `B` with dense union,
then `colim_i L_Q(B_i) → L_Q(B)` is an equivalence.

Construct the correction of almost idempotents: when `4‖v² − v‖ < 1` the binomial series

```text
𝔭(v) = 1/2 + (v − 1/2) (1 + 4(v² − v))^(−1/2)
```

converges to an idempotent with `𝔭(v) = v` if `v² = v`, and `𝔭(v)` is self-adjoint for every
involution (for instance `a ↦ J a^* J` on a matrix algebra) that fixes `v`. For a self-adjoint
idempotent `p` for such a pairing `J`, write `[p, J]` for the Witt class of `J` on the image of `p`.

A proof route is as follows. Homotopy invariance and excision are Land–Nikolaus–Schlichting,
Proposition 3.2, and Land–Nikolaus, Corollary 4.5, applied to unitizations. For continuity, every
form over `B⁺` is a summand of a free hyperbolic form; approximate its projection by a self-adjoint
matrix over some `B_i⁺` and apply `𝔭` along the segment between them. Equality of classes is
witnessed by an isometry after hyperbolic stabilization, which is approximated in the same way, with
`v(v^♯v)^(−1/2)` restoring an isometry. The cone sequence and periodicity give all degrees (Talbi,
pp. 2384–2386).

**Checks.**

- Evaluation at a point induces an equivalence `L_Q(C([0,1], A)) → L_Q(A)`.
- For `v = diag(1 + t, t)` with `|t|` small, `𝔭(v) = diag(1, 0)`.
- `L_Q(C_0([0,1), A)) = 0`.

*Needs:* §1.1.

### 1.3 The Bott class

Let `β ∈ π_2 L_Q(ℂ)` be the class of a Hermitian line bundle of degree one on `S²` minus the trivial
line. Prove that `β` is invertible in `π_* L_Q(ℂ)`, and that for every unital complex Banach
`*`-algebra `B` exterior product with `β` is an isomorphism

```text
L_0(B) ⊗ ℚ ≅ reduced L_0(C(S², B)) ⊗ ℚ,
```

where reduced means the kernel of evaluation at the point at infinity. Prove the suspension
isomorphisms `L_j(C_0(ℝ, B)) ⊗ ℚ ≅ L_(j+1)(B) ⊗ ℚ`.

A proof route is as follows. The two cone sequences identify the kernel of evaluation with
`π_2 L_Q(B)` and the exterior product with the action of `β` (Land–Nikolaus–Schlichting, §2). The
multiplicative comparison with complex `K`-theory sends projections to their positive forms, hence
the Bott generator to `β` (Land–Nikolaus, Theorem C).

**Checks.**

- `β` has a representative whose transition function on the equator is the identity map of `S¹`;
  reversing the orientation of the clutching map changes its sign.
- For `B = ℂ`, `reduced L_0(C(S²)) ⊗ ℚ ≅ ℚ`.

*Needs:* §§1.1–1.2.

## Layer 2: assembly maps over the orbit category

### 2.1 Families and classifying spaces

Define the orbit category `Or(G)` of the homogeneous `G`-sets `G/H` and `G`-maps; a family `F` of
subgroups, closed under conjugation and passage to subgroups; the full subcategory `Or_F(G)`;
`G`-CW complexes; and the classifying space `E_F G`, a `G`-CW complex whose fixed points under `H`
are contractible for `H ∈ F` and empty for `H ∉ F`. Prove existence, the universal property (every
`G`-CW complex with isotropy in `F` has a `G`-map to `E_F G`, unique up to `G`-homotopy), and
functoriality in `F` and in `G`. Write `E_Fin G` for the family of finite subgroups.

**Checks.**

- For the family of all subgroups `E_F G` is a point. For the trivial family it is the universal
  cover `EG` of `BG`.
- For finite `G`, `E_Fin G` is a point.
- For `G = ℤ/2` and the trivial family no point is a model, since its isotropy is `G`.

*Needs:* Mathlib; AlgebraicTopology §4.5.

### 2.2 Equivariant homology and assembly

For a functor `E : Or(G) → Sp` define `H^G(X; E)` as the derived coend of `G/H ↦ X^H_+` with `E`, and
`H^G_n(X; E)` as its homotopy groups. Prove that it is a `G`-homology theory on `G`-CW complexes
with `H^G(G/H; E) ≃ E(G/H)`; that `H^G(E_F G; E) ≃ colim_(Or_F(G)) E`; and that the projection
`E_F G → pt` induces the **assembly map**

```text
A_F : colim_(G/H ∈ Or_F(G)) E(G/H) → E(G/G).
```

Prove naturality in `E` and `F`, and the induction isomorphism
`H^G(G ×_H Y; E) ≃ H^H(Y; E|_H)` for coefficient functors that take disjoint unions of
`G`-sets to coproducts.

**Checks.**

- For the family of all subgroups `A_F` is an equivalence, because `G/G` is terminal.
- For `G = 1` every assembly map is an equivalence.
- For a constant functor `E` and the trivial family the source is `BG_+ ∧ E(G/G)`.

*Needs:* §2.1; GeneralizedCohomology §2.4; EnhancedDerivedSheaves §E0.4.

### 2.3 Transport categories and the `L`-theory coefficient functors

For a `G`-set `S` and a unital coefficient algebra `R` with `G`-action by `*`-automorphisms, let the
transport category have the objects `s ∈ S` and morphisms `s → t` the finitely supported functions
on `{g ∈ G : gs = t}` with values in `R`, composed and dualized by the crossed product formulas.
For a Banach algebra `R` with isometric action, complete each morphism space separately in the `ℓ¹`
norm to obtain `T^G_R(S)`; separate completion is needed because a map of `G`-sets can identify
objects. After additive idempotent completion with conjugate transpose duality, define

```text
L^R(S) = L(transport category of S over R),
E^G_A(S) = fib( L_Q(T^G_(A⁺)(S)) → L_Q(T^G_ℂ(S)) )
```

for a `G`-C*-algebra `A`. Prove that both are functors of `S` that take disjoint unions to
coproducts; that there are natural equivalences

```text
L^R(G/H) ≃ L(R[H]),      E^G_A(G/H) ≃ L_Q(ℓ¹(H, A));
```

and construct the completion map from the algebraic functor to the `ℓ¹` one, which on `G/G` is the
map induced by `ℂG → ℓ¹G`. The resulting assembly maps are those of §2.2.

A proof route is as follows. The transport groupoid of `G/H` is equivalent to the group `H`, by
restriction to the single object `H`; apply excision to the unitization. Disjoint unions give
coproducts by additivity and preservation of filtered colimits (Davis–Lück, §2; Calmès et al. II,
Corollary 4.4.5).

**Checks.**

- `L^ℂ(G/1) ≃ L(ℂ)` and `L^ℂ(G/G) ≃ L(ℂG)`.
- For finite `H` the algebraic and the `ℓ¹` values at `G/H` agree.

*Needs:* §§1.1–1.2; §2.2.

### 2.4 The rational computation

Prove Lück's equivariant Chern character for the functors of §2.3: for a proper `G`-CW complex `X`
and a coefficient ring `R ∈ {ℚ, ℝ, ℂ}`,

```text
H^G_n(X; L^R) ⊗ ℚ ≅ ⊕_(p+q=n) ⊕_((H)) H_p(C_G H \ X^H; ℚ) ⊗_(ℚ[W_G H]) S_H(L_q(RH) ⊗ ℚ),
```

naturally in `X`, the sum running over conjugacy classes of finite subgroups, with `C_G H` the
centralizer, `W_G H = N_G H / (H · C_G H)` the Weyl group and `S_H` the cokernel of the sum of the
inductions from proper subgroups of `H`. Deduce:

- for every family `H` of finite subgroups the map `E_H G → E_Fin G` induces a split injection on
  `H^G_n(−; L^R) ⊗ ℚ`;
- for the trivial family, `H_n(BG; L(ℂ)) ⊗ ℚ ≅ ⊕_k H_(n−2k)(BG; ℚ)` and
  `H_n(BG; L(ℚ)) ⊗ ℚ ≅ ⊕_k H_(n−4k)(BG; ℚ)`, with the isomorphisms normalized by the classes of
  signature one;
- for torsion free `G` the source of `A_Fin` is the source of the trivial family.

**Checks.**

- For `G = ℤ/2`, `H_0(BG; L(ℂ)) ⊗ ℚ` has rank one and `L_0(ℂG) ⊗ ℚ` has rank two, while
  `H^G_0(E_Fin G; L^ℂ) ⊗ ℚ` has rank two.
- For `G = ℤ`, `H_j(BG; L(ℂ)) ⊗ ℚ` has rank one for every `j`.

*Needs:* §§2.1–2.3; ClassifyingSpaces §2.1.

## Layer 3: symmetric signatures and higher signatures

### 3.1 Higher signatures

For a closed oriented smooth `d`-manifold `M`, a map `f : M → BG`, an integer `0 ≤ i ≤ d/4` and
`x ∈ H^(d−4i)(BG; ℚ)`, define the higher signature

```text
sign_x(M, f) = ⟨f^*x ⌣ L_i(M), [M]⟩ = ⟨x, f_*(L_i(M) ∩ [M])⟩.
```

Prove naturality in `G`, additivity over disjoint unions, the change of sign under reversal of
orientation, invariance under bordism over `BG`, and the product formula with a simply connected
closed manifold `V`: `f_*(L(M × V) ∩ [M × V]) = sign(V) · f_*(L(M) ∩ [M])` for the map
`(m, v) ↦ f(m)`, where `sign(V)` is zero unless `4 ∣ dim V`.

**Checks.**

- For `d = 4k`, `i = k` and `x = 1` the higher signature is the signature of `M`.
- For `M = S¹ → S¹ = Bℤ` the identity and `x` the generator of `H¹`, the value is `1`.
- For `M = Tⁿ = Bℤⁿ` and `x` the top class the value is `1`, although `M` has signature zero.

*Needs:* CharacteristicClasses §§3.3, 6.1; IndexTheory §7.2; AlgebraicTopology §§6.3, 6.4; TangentialBordism §§3.1, 3.3.

### 3.2 The symmetric signature

For a finite oriented Poincaré complex `X` of formal dimension `d` with a homomorphism
`φ : π_1 X → G`, construct the symmetric signature of Mishchenko and Ranicki

```text
σ^*(X, φ) ∈ L_d(ℚG),
```

from the cellular chains of the cover of `X` classified by `φ`, with the symmetric structure given
by the diagonal approximation and Poincaré duality. Prove that it is invariant under orientation
preserving homotopy equivalences over `G`, that it vanishes on the boundary of an oriented Poincaré
pair over `G`, that it is additive and natural in `G`, that
`σ^*(X × V, φ) = σ^*(X, φ) · σ^*(V)` for a simply connected `V`, and that in dimension `4k` for
`G = 1` its image in `L_(4k)(ℚ) ⊗ ℚ ≅ ℚ` is the signature of `X`.

**Checks.**

- `σ^*(ℂP²)` has signature `1`.
- `σ^*(Sⁿ) = 0` in `L_n(ℚ) ⊗ ℚ` for `n > 0`.

*Needs:* §1.1; SurgeryTheory §§4.1, 4.2, 7.5.

### 3.3 The signature as a map of spectra

For a space `X` let `L(ℚ[Π_1 X])` be the `L`-theory of the fundamental groupoid, so that
`L(ℚ[Π_1 BG]) ≃ L(ℚG)`. Construct a transformation of functors of spaces

```text
σ_X : MSO ∧ X_+ → L(ℚ[Π_1 X])
```

whose effect on `π_d` sends the bordism class of `(M, f : M → X)` to `σ^*(M, f_*)`, and which is
multiplicative over a point.

A proof route is as follows. Realize `MSO ∧ X_+` by bordism ad-theories of manifolds over `X` and
`L` by ad-theories of symmetric Poincaré complexes; the symmetric signature is a map of ad-theories
(Laures–McClure; Weiss–Williams).

*Needs:* §3.2; TangentialBordism §§3.3, 5.4; GeneralizedCohomology §§2.4, 2.8, 5.3.

### 3.4 Factorization through assembly

Let `F` be a homotopy invariant functor from spaces to spectra. Construct its assembly
`α_X : X_+ ∧ F(pt) → F(X)` and prove its universal property: every natural transformation from a
functor of the form `X_+ ∧ E` to `F` factors uniquely through `α_X` (Weiss–Williams). Prove that for
`F(X) = L(ℚ[Π_1 X])` the map `α_(BG)` is the assembly map of §2.2 for the trivial family and the
functor `L^ℚ` (Davis–Lück; Hambleton–Pedersen). Deduce

```text
σ_X ≃ α_X ∘ (id_(X_+) ∧ σ_pt).
```

*Needs:* §§2.2, 2.3, 3.3.

### 3.5 The rational formula

Prove that for a closed oriented smooth `d`-manifold `M` and `f : M → BG`

```text
σ^*(M, f) = A_1( Σ_i f_*(L_i(M) ∩ [M]) )   in L_d(ℚG) ⊗ ℚ,
```

where `A_1` is assembly for the trivial family, with source identified with
`⊕_i H_(d−4i)(BG; ℚ)` by §2.4.

A proof route is as follows. Maps of rational spectra are determined by their effect on homotopy
groups, and `σ_pt ⊗ ℚ` is the signature on `π_(4k)`. The assignment
`(M, f) ↦ Σ_i f_*(L_i(M) ∩ [M])` is a transformation of homology theories from oriented bordism to
`⊕_i H_(∗−4i)(−; ℚ)` with the same effect on coefficients, by §3.1 and Hirzebruch's theorem. Now
apply §3.4.

**Checks.**

- For `G = 1` and `d = 4k` both sides are the signature of `M`.

*Needs:* §§2.4, 3.1, 3.2, 3.4; GeneralizedCohomology §5.6; TangentialBordism §6.5.

### 3.6 Rational injectivity implies the Novikov conjecture

Prove: if `A_1 ⊗ ℚ` is injective for every countable group `Γ` in the degree `d`, then for every
discrete group `G`, every orientation preserving homotopy equivalence `ψ : M′ → M` of closed
oriented smooth `d`-manifolds, every `f : M → BG` and every `x`,

```text
sign_x(M′, f ∘ ψ) = sign_x(M, f).
```

For connected `M` take `Γ = π_1 M`, which is countable, and the classifying map `c` of the universal
cover: `f` factors through `c` up to homotopy, and `σ^*(M′, (c ∘ ψ)_*) = σ^*(M, c_*)` by §3.2.
Treat disconnected manifolds component by component.

*Needs:* §§3.2, 3.5.

## Layer 4: paths in a group and operators on pairs of paths

Throughout Layers 4 to 7, `G` is finitely generated, `A` is a separable `G`-C*-algebra,
`I = ℓ¹(G, A)`, `B = I⁺`, and `b` is a nonsingular Hermitian form on a finitely generated projective
right `B`-module.

### 4.1 Paths and test forms

A **path** `x ∈ P` is a step function `[−1, 0] → G` up to its values at the finitely many cuts.
A list of `d + 1` labels gives a simplex `−1 ≤ v_1 ≤ ⋯ ≤ v_d ≤ 0` of cut times; deleting
intervals of length zero and merging equal neighbours gives a unique reduced list with strictly
ordered interior cuts. Construct `P` with these simplices, their face identifications, its Borel
structure and the left action of `G` on labels. For `u ≥ 0` let `F_u : P → P` append an interval of
length `u` labelled `1` and retain the last unit, translated back to `[−1, 0]`; it is constant for
`u ≥ 1`.

The **test forms** `𝓕` are the real differential forms of bounded degree on the path simplices that
are smooth up to the faces, restrict compatibly to them and agree under pullback by the maps that
merge equal neighbours, depend only on the path outside some neighbourhood of `−1`, and satisfy: for
every `j ≥ 0` there is `C_j` such that on any simplex with `d` cuts the coordinate derivatives of
order `j` of every coefficient are bounded by `C_j^(d+1)`, uniformly in the labels. Let `ε` be
`(−1)^(deg)` on `𝓕` and `U_g` the pullback by `x ↦ g⁻¹x`.

**Checks.**

- For `g ∈ G` and a smooth `ξ` compactly supported in `(−1, 0)`, the function
  `f_(g,ξ)(x) = ∫ ξ(v) 1_{x(v) = g} dv` is a test form of degree zero, and these functions separate
  reduced paths.
- `F_0 = id`, and `F_1` is the constant path `1`.

*Needs:* Mathlib.

### 4.2 Connections and the four operators

A family `(ϑ_τ)`, `0 ≤ τ ≤ 1`, of `G`-invariant real one-forms on `P` is **regular** if `ϑ_0 = 0`,
each form is smooth on the closed simplices and compatible with the face identifications, the forms
and all their derivatives depend continuously on `τ`, they depend on the path only through its
restriction to a common closed subinterval of `(−1, 0)`, and in absolute cut coordinates the
coefficients of `ϑ_τ` and `dϑ_τ`, including their pullbacks and contractions under
`(s, x) ↦ F_s x`, have derivatives of every fixed order bounded independently of `τ`, the labels and
the number of cuts, the other parameters being fixed.

For `ϑ = ϑ_τ` put `d_ϑ = d + ϑ ∧`, `Ω = dϑ`, `F(s, x) = F_s x` and

```text
F^*Ω = Ω̄_s + ds ∧ β_s,        y_u = ∫_0^u β_s ds,
ρ_u = exp ∫_0^u (F^*ϑ)(∂_s) ds,
ρ_u F^* f = K_u f + du ∧ H_u f,
Y_u = − y_u ∧ H_u,             L_u = y_u ∧ K_u.
```

`K_u` and `H_u` have degrees `0` and `−1`. Prove that they preserve `𝓕` and that

```text
[d_ϑ, H_u] = ∂_u K_u + Y_u,      [d_ϑ, Y_u] = [Ω, H_u] + ∂_u L_u,
[d_ϑ, K_u] = − L_u,              [d_ϑ, L_u] = − [Ω, K_u],
K_0 = 1,                         L_0 = 0.
```

The first column follows from `d_x log ρ_u = F_u^*ϑ − ϑ − y_u` by comparing the terms with and
without `du` in `d_x + du ∧ ∂_u + ϑ ∧`; the second from `d_ϑ² = Ω`.

**Checks.**

- For `ϑ = 0` one has `Y_u = L_u = 0`, `K_u = F_u^*` and the usual homotopy formula.

*Needs:* §4.1.

### 4.3 Two paths and the group ring projection

Use the opposite algebra on the second path. On `𝓕 ⊗ 𝓕` define for real operators of parities
`i, j` the product and adjoint

```text
(A_1 ⊠ A_2)(A_3 ⊠ A_4) = (A_1 A_3) ⊠ (A_4 A_2),
(A_1 ⊠ A_2)^♯ = (−1)^(ij) (A_2 ε^i) ⊠ (ε^j A_1),      ε_tot = ε ⊠ ε.
```

Realize `b` as the restriction of a constant pairing `J_p = J_p^* = J_p^(−1)` to the image of
`p = p^♯ = p² ∈ M_(d_p)(B)`, where `a^♯ = J_p a^* J_p`, with `p = Σ_g p_g [g]` (the scalar part
placed at `1 ∈ G`) and an exponential moment `M = Σ_g e^(κ_0 |g|) ‖p_g‖ < ∞` for some `κ_0 > 0`. A
sufficiently close symmetric finite truncation of an idempotent representing `b`, corrected by `𝔭`
(§1.2) along the segment, gives such a representative with the same Witt class (OpenAI,
`ℓ¹`-Bass conjecture, Proposition 2.2). Define

```text
P = Σ_g (U_g ⊠ U_(g⁻¹)) ⊗ p_g [g],
D_x = P (d_ϑ ⊠ 1) P,     D_y = D_x^♯ = P (ε ⊠ d_ϑ) P,     D = D_x + D_y,     O = D²,
A_x(u) = P (A_u ⊠ 1) P,  A_y(u) = A_x(u)^♯        for A ∈ {H, Y, K, L}.
```

Prove that `P` is an even self-adjoint idempotent, that `O = O_x + O_y` with
`O_x = P (Ω ⊠ 1) P` and `O_y = P (1 ⊠ Ω) P`, that `K_x(0) = K_y(0) = P`, and that

```text
[D, H_ξ(u)] = ∂_u K_ξ(u) + Y_ξ(u),
[D, Y_ξ(u)] = [O, H_ξ(u)] + ς_ξ ∂_u L_ξ(u),     ς_x = 1,  ς_y = −1,
```

for `ξ ∈ {x, y}`.

*Needs:* §§1.2, 4.2.

### 4.4 Words, admissible series and the two ideals

The length `m` of a word counts its factors with a time variable; the `i`-th is `H_(ξ_i)(u_i)`,
`Y_(ξ_i)(u_i)`, `K_(ξ_i)(u_i)` or `L_(ξ_i)(u_i)`. Words may also contain `D_ξ`, `O_ξ` and parity
operators. Expanding the `m + 1` copies of `P` between and at the ends of the timed factors gives
increments `g_0, …, g_m`; put

```text
b_i = g_0 ⋯ g_(i−1),   h = g_0 ⋯ g_m,   Λ = Σ_i |g_i|,
a_g = p_(g_0) α_(b_1)(p_(g_1)) ⋯ α_(b_m)(p_(g_m)) [h].
```

Prove `Σ_g e^(κ_0 Λ) ‖a_g‖ ≤ M^(m+1)`, and that moving the translations past the interval maps
appends the labels `b_i` to `x` in increasing order of the indices, while the second path starts in
common coordinates at `h y` and appends the `b_i` in decreasing order. Write `T_x, T_y` for the two
total lengths, `x′, y′` for the last unit intervals in common coordinates, and `V(x)` for the sum of
the jump lengths and the distance of the final label to `1`. Prove that when `T_x, T_y > 1` the
paths `h⁻¹x′` and `y′` do not depend on the initial paths, have at most `m` jumps each, and have
`V(h⁻¹x′), V(y′) ≤ Λ`.

A series of words integrated against `φ(u) du` on `[0, ∞)^m`, with `φ` smooth up to the faces, is
**admissible** if, with constants `T_*, c, C_j` independent of the connection parameters: all
multipliers are supported on `T = T_x + T_y ≤ T_*`; at length `m` the number of words and the sup
norms of all derivatives of order `j` of the multipliers are at most `C_j^(m+1)`; there are at most
`c` occurrences of `K, L, D` in each word; and with the weights `0, 1, 0, 1, 1, 2` for
`H, Y, K, L, D, O` each word has weight at most `m + c`. Identify two series that agree on all
pairs of test forms through `(A_1 f_1)(x) ⊗ (A_2 f_2)(y) ⊗ a`.

Prove that the admissible series form a real algebra `R` with involution `♯`; that every element
has a representative in normal form, with all `D_x` on the left and all `D_y` on the right of each
word; that the elements with representatives supported on `T_ξ ≥ 2` form two-sided ideals `I_ξ`
interchanged by `♯`; and that every element of `J = I_x I_y + I_y I_x` has a representative in
normal form supported on `T_x, T_y ≥ 2`. Put `I = I_x + I_y`.

The convergence on test forms rests on the inequality, to be proved separately: for alternating
bilinear forms `B_1, …, B_d` of Hilbert–Schmidt norm at most one on a real Hilbert space and
vectors `Ξ_1, …, Ξ_k` with `k = 2d ≥ 2`,

```text
|(B_1 ∧ ⋯ ∧ B_d)(Ξ_1, …, Ξ_k)| ≤ (√k / 2)^(k/2) ∏_i ‖Ξ_i‖.
```

A proof route for the inequality: on an orthonormal basis of the span,
`|B^(∧d)| = d! |Pf B| ≤ d! k^(−k/4)` by the arithmetic–geometric mean inequality on squared
singular values; signed polarization costs `d^d / d!` and Hadamard's inequality bounds the change of
basis. For the normal form, each interchange of a differential moves or removes it and creates at
most one time derivative, which is integrated by parts; the boundary terms are `K_ξ(0) = P` and
`L_ξ(0) = 0`.

**Checks.**

- For `k = 2` the inequality reads `|B(Ξ_1, Ξ_2)| ≤ 2^(−1/2) ‖Ξ_1‖ ‖Ξ_2‖`, with equality on an
  orthonormal pair `e_1, e_2` for the form whose matrix has the entries `±1/√2`.

*Needs:* §4.3.

## Layer 5: a polynomial path of orthogonal projections

### 5.1 The column isometry

For a map `a : E_1 → E_2` of nonsingular Hermitian modules with adjoint `a^†` put
`r_a = 1 − a^†a` and `s_a = 1 − a a^†`, and write `−E_2` for `E_2` with its form negated. Prove that

```text
W(a) = (r_a ,  a r_a / 2 ,  a (1 + r_a/2))  :  E_1 → E_1 ⊕ (−E_2) ⊕ E_2
```

is an isometry, and that modulo the ideal generated by `r_a, s_a` in `End(E_1 ⊕ E_2)` its range
projection is the projection `e_3` onto the third summand. State it in a ring with involution, so
that it applies to matrices and to the algebra of §4.4.

**Checks.**

- `a = 0` gives `W = (1, 0, 0)`; a unitary `a` gives `W = (0, 0, a)`.

*Needs:* Mathlib.

### 5.2 The projection

Work in a real unital algebra with involution `♯` exchanging two ideals `I_x, I_y`, with
`I = I_x + I_y` and `J = I_x I_y + I_y I_x`. Let `e, o` be the even and odd projections of a
self-adjoint grading `ε_tot`, and `ε_x² = 1`, `ε_x^♯ ε_x = ε_tot`. Put

```text
J_4 = [[0, 1], [1, 0]] ⊕ 1 ⊕ (−1),      E_0 = diag(0, 0, 0, 1).
```

Prove: for an even self-adjoint idempotent `P` and an odd self-adjoint `Q = PQP` with
`P − Q² ∈ I`, there is an orthogonal projection `E` for `J_4` with `E − E_0 ∈ M_4(J)`, polynomial in
the data and in a chosen decomposition `P − Q² = Z_x + Z_y` with `Z_ξ ∈ I_ξ`. If moreover
`R = P − Q² ∈ J`, `QR = 0`, `eR = R` and `ε_x R = R ε_x = R`, there is a polynomial path of
`J_4`-orthogonal projections, all with `E − E_0 ∈ M_4(J)`, from `E` to

```text
E_flat = (1/2) [[R, R], [R, R]] ⊕ 0 ⊕ (1 − R).
```

A proof route is as follows. Put `B = ε_tot(2P − 1)`, `S = (1 + eQ)(1 − oQ)(1 + eQ)` and
`C = S^♯(−ε_tot)S`; the factors of `S` have polynomial inverses because `(eQ)² = (oQ)² = 0`
(Weibel, Chapter III, Example 5.10.1). Expanding `Z = P − Q²` gives `B − C = X + X^♯` with
`X ∈ I_x`. Then `a = ε_x S(1 + C⁻¹X)` satisfies `a^♯(−1)a ≡ B (mod J)`, it is invertible modulo
`J` with inverse `−B a^♯`, and `E` is the range projection of `W(a)` after embedding the first
coordinate into the hyperbolic plane by `(1, B)/√2`. When `R ∈ J` and `QR = 0`, follow the segment
from `X` to `R`.

**Checks.**

- If `P = Q²` and `Z_x = Z_y = 0`, the construction gives `E = E_0`.

*Needs:* §5.1.

### 5.3 Killing the curvature formally

In the free algebra on letters `H` (odd), `Y` and `O` (even), with involution fixing the letters,
lengths `1, 1, 0` and weights `0, 1, 2`, let `∂` be the odd derivation with

```text
∂H = Y − 1,     ∂Y = OH − HO,     ∂O = 0,
```

so that `∂² = [O, −]`. Prove that there are odd self-adjoint series `W, k` of positive length with

```text
O + ∂W + W² = 0,      ∂k + Wk + kW = 1,
```

such that at length `m` the weights in `W` and `k` are at most `m + 1` and `m − 1` and the sums of
absolute coefficients are at most `C^m` for an absolute constant `C`; and `W = 0`, `k = −H` at
`Y = O = 0`.

A proof route is as follows. Starting from `W′ = 0` put `F = O + ∂W′ + W′²`,
`Υ = Y + W′H + HW′`, `Δ = (HF + FH)/2`, and replace `W′` by `W′ + Δ`; then `F` becomes
`(ΥF + FΥ)/2 + Δ²`, of larger minimum length. With `w_j, f_j` the coefficient sums weighted by
`t^length`, `w_(j+1) ≤ w_j + t f_j` and `f_(j+1) ≤ t(1 + 2w_j) f_j + t² f_j²`, so `t = 1/16` gives
convergence. Then `k = −(H(1 − Υ)⁻¹ + (1 − Υ)⁻¹H)/2`.

*Needs:* Mathlib.

### 5.4 A differential and a contraction modulo `I`

Fix a smooth `χ : [0, ∞) → [0, 1]` equal to one on `[0, 6]` and zero on `[7, ∞)`. Substitute
`H(u) = (H_x(u) + H_y(u))/2`, `Y(u) = (Y_x(u) + Y_y(u))/2` and `O = D²` in series of §5.3, and let
`A_χ` integrate each word against `χ(T)`, the empty word giving `P`. With `𝒟 = D + A_χ(W)` and
`h_* = A_χ(k)` prove that these series are admissible and

```text
𝒟²,   𝒟 h_* + h_* 𝒟 − P   ∈ I.
```

The product error has multiplier `χ(T_1)χ(T_2) − χ(T_1 + T_2)` and the commutator error involves
`χ′(T)` and one `K` or `L`; both are supported on `T ≥ 6`, and a cutoff in `T_x` splits them into
`I_x` and `I_y`.

*Needs:* §§4.4, 5.3.

### 5.5 The flat endpoint

Put

```text
h_ξ = − ∫_0^∞ χ(u) H_ξ(u) du,     R_ξ = − ∫_0^∞ χ′(u) K_ξ(u) du,     R = R_y R_x,
h = (P − R)( h_* + (R_y h_x + h_y R_x)/2 )(P − R),       Q = 𝒟 + h 𝒟 h.
```

Prove that `Q` is odd self-adjoint with `Q² ≡ P (mod I)` (Manetti–Spagnoli, Lemma 3.3). At `τ = 0`
prove `𝒟 = D`, `h_* = (h_x + h_y)/2`, `D h_ξ + h_ξ D = P − R_ξ`, and

```text
R = Σ_(ℓ,ℓ′) (ι_0 ev_ℓ ⊠ ι_0 ev_ℓ′) ⊗ c_ℓ′^♯ c_ℓ,     c_ℓ = p (p_(ℓ⁻¹) [ℓ⁻¹]),
```

where `ev_ℓ` evaluates the degree zero component at the constant path `ℓ` and `ι_0` includes
constant functions; `Σ_ℓ c_ℓ = p`, `p c_ℓ = c_ℓ`, `R ∈ J` is a self-adjoint idempotent,
`DR = RD = 0`, `Q² = P − R` and `QR = 0`. Deduce from §5.2, with `ε_x = ε ⊠ 1`, a continuous path of
`J_4`-orthogonal projections `E` with `E − E_0` represented by admissible series supported on
`T_x, T_y ≥ 2`, starting at `E_flat` for `τ = 0` and ending at `τ = 1`: first vary `X` of §5.2 from
`R` to its value for the splitting of §5.4, then vary `τ`.

*Needs:* §§5.2, 5.4.

## Layer 6: the connection and the kernel estimates

Fix `ν = 1/8`, `q_c = 0.58`, `q_0 = 0.70` and `δ_q = 0.01`.

### 6.1 Smoothed ball masses

For `r ≥ 1` let `M` be the symmetric matrix `M_(xy) = min{1, (2 − d_G(x, y)/r)_+}`, and for a
finitely supported probability `μ` on `G` put `q_r(μ) = max_x (Mμ)_x`. Prove: for
`0 < η ≤ 10⁻³` and `λ = C_G (r + log(1/η))/η` with `C_G` large, there is an equivariant map
`μ ↦ Y_η(μ)` to nonnegative vectors on `G` of mass at most four, supported in the
`4r`-neighbourhood of the support of `μ`, with

```text
‖M (Y_η(μ) − μ)‖_∞ ≤ 2η,       (Σ_i |Ẏ_i|² / w_i)^(1/2) ≤ C λ ‖M μ̇‖_∞,
```

for weights `w_i = w_i(μ) ≥ 0` with `Σ w_i ≤ C` independently of `r, η`, where `w_i = 0` forces
`Ẏ_i = 0`. It is smooth on each finite probability simplex, and for fixed `r` its derivatives of
each order in unit `ℓ¹` directions have `ℓ¹` norm bounded polynomially in `1/η`, independently of
the simplex.

A proof route is as follows. Take `χ_1` smooth nondecreasing, zero up to `1/2` and one from `3/4`,
`f(t) = χ_1(t/η) e^(λ(t−η))`, `f_odd(t) = f(t) − f(−t)`, and `Y_η(μ) = y` from the system
`y = f(z)`, `z = Mv`, `v = f_odd(z′)`, `z′ = M(μ − y)`. Brouwer's theorem gives a solution;
skew symmetry of the system and monotonicity of `f` give uniqueness and, through the implicit
function theorem, smoothness. The mass bound and the trace bound for the diagonal matrix of
derivatives give the two estimates.

*Needs:* Mathlib.

### 6.2 The connection and its transport

Fix `0 < η_* ≤ 10⁻³`, a large integer `L`, `r = L²` and a large integer `n`. Let
`ϱ_j = 2^(j−1) L/n` for `1 ≤ j ≤ j_*`, the last with `ϱ_j ≤ 1/32`, let `φ` be an even probability
density on `[−1, 1]` which is the square of a smooth function, `φ_j(t) = ϱ_j⁻¹ φ(t/ϱ_j)`,
`μ_0(t) = δ_(x(t))` and `μ_j = φ_j * μ_(j−1)` on the interior of the path. For `j < j_*` put
`y_j(t) = Y_(η_j)(μ_j(t))` with `η_j = η_*/(1+j)²` and `M_j = M`. At the last scale let `M_(j_*)` be
the identity and

```text
χ_g(t) = f_*((M μ_(j_*)(t))_g),       (y_(j_*)(t))_g = χ_g(t) / N(Σ_g′ χ_g′(t)),
```

with `f_*` smooth into `[0,1]`, zero up to `q_c` and one from `q_0 − δ_q`, and `N > 0` smooth with
`N(v) ≥ v`, equality for `v ≥ 1`. Fix `ϱ_* = ϱ_(j_*+1) < 1/32`, independent of `L, n, η_*`, such
that each smoothed mass varies by less than `δ_q` over distance `2ϱ_*`, and put

```text
q(x) = q_r(μ_(j_*)(−1/2)),        π(x) = (φ_(j_*+1) * y_(j_*))(−1/2).
```

Let `ℙ_(j_*+1) = δ_(−1/2)`, `ℙ_j = φ_(j+1) * ℙ_(j+1)`, and at scale `j`, given `u_0` of law
`ℙ_(j+1)`, let `u, v` be conditionally independent with density `φ_(j+1)(u_0 − ·)`. Define

```text
Θ_j = − E ⟨ ∫_v^u d y_j(t) dt , M_j y_j(u) ⟩,
ϑ_τ = τ ( n Σ_(j<j_*) Θ_j + n^(1+ν) Θ_(j_*) ).
```

Prove that `q` is invariant, `π` equivariant, both continuous on closed simplices; that `π(x)` is a
probability supported on at most `N_L = |B_G(1, ⌈4L²⌉)|` points when `q(x) > q_0`; and the transport
estimate: for any concatenation of duration `2 ≤ T ≤ T_*` from `x` to `x′` in common coordinates,
with `V_*` bounding the sum of the jump lengths on the initial path, at the point of concatenation
and on the appended intervals,

```text
log ρ ≤ τ ( C_(T_*) η_* n + 2V_*/L − c_0 n 1_{min(q(x), q(x′)) ≤ q_0 + 2δ_q}
            − c_1 n^(1+ν) ‖π(x) − π(x′)‖_2² ),
```

with `c_0, c_1 > 0` independent of `L, n, η_*` and `c_1` allowed to depend on `T_*`.

A proof route is as follows. `−Θ_j(∂_s)` is the expectation of
`⟨y_j(u) − y_j(v), M_j y_j(u)⟩`. For `j < j_*` the conditional mean of `μ_j(u)` is `μ_(j+1)(u_0)`,
so the estimates of §6.1 make the sum over `j` telescope to the difference of averages of
`1 − ⟨μ, Mμ⟩`, up to `C η_*`; the first scale contributes at most `2V_*/L` and an endpoint with
small `q` gives the term with `c_0`. At `j_*` the expectation is a variance, which dominates
`‖π_s′‖²`. For the support of `π(x)` use OpenAI, `ℓ¹`-Bass conjecture, Lemma 4.3.

*Needs:* §§4.4, 6.1.

### 6.3 Curvature

For an absolute cut `v_i` let `ℓ_i = 1 + d_G(x(v_i−), x(v_i+))`, with zero jump at the final time
coordinate. Prove that the family of §6.2 is regular in the sense of §4.2 with bounds polynomial in
`n` for fixed `L, η_*`; that

```text
|(β_s)_i| ≤ C_L n^(1+ν),      |( ∫_(t_(j−1))^(t_j) β_s ds )_i| ≤ C_L n^(1+ν) u_j;
```

and that for each `ϵ > 0`, taking first `L` and then `n` large with `η_*` fixed, for every set `F`
of `k` coordinates with `k` even and arbitrary times,

```text
| [dv_F] Ω̄_(s_1) ⋯ Ω̄_(s_(k/2)) | ≤ (C ϵ n^(3/4) k^(1/4))^k ∏_(i∈F) ℓ_i,
```

where `u_j = t_j − t_(j−1)` and `[dv_F]` extracts the coefficient of the ordered monomial.

A proof route is as follows. In absolute coordinates
`∂_(v_i) μ_j(t) = (φ_j * ⋯ * φ_1)(t − v_i)(δ_(x(v_i−)) − δ_(x(v_i+)))`. Represent each cut by a
vector `Ξ_(ij) = ∂_(v_i) y_j / w_j` in the space `L²(ℝ × G, w_j(t) dt)`; the kernel representing
`dΘ_j` there has Hilbert–Schmidt norm `O(ϱ_(j+1)^(1/2))`. Summing the scales gives
`‖Ξ_i‖ ≤ ϵ n^(3/4) ℓ_i`, using `ν < 1/2`, and the inequality of §4.4 finishes.

*Needs:* §§4.4, 6.2.

### 6.4 Kernel estimates

Let `X_∞` consist of pairs `(x, I)` of a reduced path and an increasing monomial `dv_I` in its cut
differentials, graded by `|I|` mod 2. For a scalar kernel `A` on `X_∞` let `‖A‖_row` be the supremum
of the total variations of its rows. With `κ = κ_0/12`, `ζ > 0` put
`ϖ(x, I) = e^(κV(x)) (ζn)^(|I|)` and `Ã = ϖ⁻¹ A ϖ`; this change of basis preserves the pairing and
is made after all differentiations. Prove: for a finite collection of admissible families in normal
form supported on `T_x, T_y ≥ 2`, including finitely many products, there are `ζ, γ, c > 0` and
`N ∈ ℕ` such that for all large `n` there are a regular family `ϑ_τ`, a `G`-invariant
`q : P → [0,1]` and an equivariant `π : P → ℓ²(G)`, continuous on closed simplices, with `π(x)` a
probability on at most `N` points when `q(x) > q_0`, such that

1. the sum over words and increments of
   `∫ |φ(u)| ‖Ã_1‖_row ‖Ã_2‖_row ‖a_g‖ du` converges uniformly in the parameters, is at most
   `e^(γn)`, and the terms with `m > n²` or `Λ > n²` contribute at most `e^(−cn²)`;
2. at `τ = 1` the sum is at most `e^(−100γn)` if on either factor it is restricted to rows whose pair
   `(a, b)` of paths, namely `(x_in, x_out)`, or `(x, x′)` resp. `(hy, y′)`, satisfies
   `min(q(a), q(b)) ≤ q_0 + 2δ_q` or `‖π(a) − π(b)‖_2 > n^(−ν/4)/2`.

A proof route is as follows. Bound the coefficient of a word of length `m` on `k` coordinates after
removing both transports by `C^(m+1) e^(o(n)) (ζn)^k (1 + k/n)^(k/4) ∏_(i∈F) ℓ_i`, `k ≤ m + c′`,
using §6.3. Degree counting gives `k = m − m_(KL) + |I_1| + |I_2| − |I′_1| − |I′_2|` with `m_(KL)`
bounded, so the change of basis reduces `(ζn)^k` to at most `(ζn)^m`; the growth `e^(κV)` cancels
against the transport estimate of §6.2 up to `e^(4κΛ)`, absorbed by the exponential moment. With the
volume `T_*^m/m!` the sum over `m` converges. In case (2) one transport gains `e^(−c_0 n)`.

*Needs:* §§4.4, 6.2, 6.3.

## Layer 7: finite matrices and the Hermitian transfer

### 7.1 Norms, pairings and propagation

On a finite `ℤ/2`-graded set `X` and matrices `J_c = J_c^* = J_c^(−1)` of size `d_c`, define the
pairing `J(e_x ⊗ e_y ⊗ v) = (−1)^(deg x deg y) e_y ⊗ e_x ⊗ J_c v` and `a^♯ = J_in a^* J_out`. For
matrices `T` indexed by `X × X` with entries in `M_(d_c)(B)` define

```text
‖T‖_dom = inf Σ_i ‖L_i‖_row ‖R_i‖_row,    ‖T_(xŷ, x̂y)‖ ≤ Σ_i L_i(x, x̂) R_i(y, ŷ),
```

over nonnegative matrices `L_i, R_i` on `X`, where `‖·‖_row` is the maximal absolute row sum; this
is Fremlin's positive projective tensor norm of the array of block norms. Prove that it is a
submultiplicative norm, that the adjoint is isometric, and that diagonal cutoffs of modulus at most
one and deletion of group coefficients are contractive. For probabilities `z_i` on `G` define the
**propagation**

```text
prop_z(a) = sup { ‖z_i − g z_k‖_1 : a_(ik)(g) ≠ 0 },
```

with the scalar part placed at `1 ∈ G` and empty supremum zero, and prove
`prop(ab) ≤ prop(a) + prop(b)` for compatible positions.

**Checks.**

- A scalar matrix diagonal in the indices has propagation zero.

*Needs:* §1.2; Mathlib.

### 7.2 Sampling the two kernels

For fixed initial rows, push the length densities with the coefficients `a_g` forward to an
`M_(d_p)(B)`-valued measure on `X_∞²`. Prove that equality on all pairs of test forms implies
equality of these measures, before and after the weighting by `ϖ`, also for products, the identity
and parity operators. Retain the finitely many reduced lists with at most `n²` jumps and `V ≤ n²`,
choose on each simplex a finite Borel partition with one point in each cell, constant paths being
singleton cells, and let `X_n` be the graded set of chosen points with their monomials. For a kernel
`A` let `S_n(A)` evaluate each row at the chosen point and take its mass on each column cell, and
put

```text
σ_n((A_1 ⊠ A_2) ⊗ a) = S_n(Ã_1) ⊗ S_n(Ã_2)^t ⊗ a.
```

Prove that `σ_n` depends only on the class of the series, that `‖σ_n‖_dom` is bounded by the sum in
§6.4 (1), that `σ_n(A^♯) = σ_n(A)^♯`, and that for all large `n` there are partitions such that
`σ_n(E)` is continuous along the path of §5.5 and

```text
‖σ_n(E)² − σ_n(E)‖_dom ≤ e^(−cn²),      osc q < δ_q,      osc_(ℓ²) π < n^(−ν/4)/4
```

within each cell.

A proof route is as follows. The test forms `f_(g,ξ)` and Stone–Weierstrass determine the measures.
`σ_n(E²) = σ_n(E)` since `E² = E`; the difference with `σ_n(E)²` consists of the tail of §6.4 (1) and
of the oscillation of the second factor within a cell, which tends to zero as the partition is
refined.

*Needs:* §§4.4, 5.5, 6.4, 7.1.

### 7.3 The Witt class at the flat connection

The coefficient pairing is now `J_c = [[0, J_p], [J_p, 0]] ⊕ J_p ⊕ (−J_p)`, `d_c = 4 d_p`. Prove
that for all large `n` and every projection `E` on the path of §5.5,

```text
[𝔭(σ_n(E)), J] − [E_0, J] = 2[b]     in L_0(B).
```

A proof route is as follows. By §7.2 compute at `E_flat`. The factorization of `R` in §5.5 gives a
map `i_n` from `B^(d_p)` with `i_n p = i_n`, `σ_n(R) = i_n i_n^♯` and
`i_n^♯ i_n = p + O(e^(−cn²))`, so `𝔭(σ_n R)` is isometric to `(im p, b)`. The first two blocks of
`E_flat` contribute `[b]` through the diagonal of the hyperbolic pairing, and the fourth block
`1 − R` contributes another `[b]` relative to `E_0`.

*Needs:* §§5.5, 7.2.

### 7.4 The Hermitian transfer theorem

Prove: let `G` be finitely generated, `A` a separable `G`-C*-algebra and `b` a nonsingular Hermitian
form on a finitely generated projective right `B`-module, `B = ℓ¹(G, A)⁺`. There are `d_c`, `J_c`
and an integer `m_0` such that for every large `n` there are a finite graded set `X_n`,
probabilities `μ_x` on `G` supported on at most `m_0` points for `x ∈ X_n`, and at the positions
`z_(xy) = (μ_x + μ_y)/2` a matrix `w_n = w_n^♯` with blocks in `M_(d_c)(B)` with

```text
prop_z w_n → 0,     ‖w_n‖_dom ≤ e^(O(n)),     ‖w_n² − w_n‖_dom ≤ e^(−ω(n)),
```

where `e^(−ω(n))` means `o(e^(−cn))` for every `c > 0`, and a self-adjoint scalar projection `E_0`
of propagation zero with

```text
[𝔭(w_n), J] − [E_0, J] = 2[b]    in L_0(B).
```

A proof route is as follows. At `τ = 1` put `v_n = E_0 + σ_n(E − E_0)`, and let `u_n` keep those
coefficients whose two pairs of paths `(a, b′)` satisfy `min(q(a), q(b′)) > q_0` and
`‖π(a) − π(b′)‖_2 ≤ n^(−ν/4)`. By §6.4 (2) the discarded part has norm at most `e^(−99γn)`. Put
`μ_x = π(x)` if `q(x) > q_0` and the point mass at `1` otherwise, so that
`prop_z u_n ≤ (2N)^(1/2) n^(−ν/4)`, and take for `w_n` the truncation of the series `𝔭(u_n)` at
degree `⌈log n⌉` in the defect. Conclude with §7.3.

*Needs:* §§6.4, 7.1–7.3.

## Layer 8: finite stabilizers and the vanishing theorem

### 8.1 Gaps and finite stabilizers

For a finitely supported probability `z` on `G` with at most `m` points, let `z(1) ≥ z(2) ≥ ⋯` be
its masses, `S_j(z)` the set of the `j` points of largest mass (ties broken arbitrarily, all of `G`
if `|G| < j`), and `Δ_j(z) = j(z(j) − z(j+1))` for `1 ≤ j ≤ m`. Prove

```text
Σ_j Δ_j(z) = 1,     |Δ_j(z) − Δ_j(gw)| ≤ 2j ‖z − gw‖_1,
2j ‖z − gw‖_1 < Δ_j(z)  ⟹  S_j(z) = g S_j(w).
```

Prove the block decomposition: if nonempty finite subsets `S_i ⊆ G` label the rows of a matrix over
`ℓ¹(G, A)` and a coefficient at `g` in the entry `(i, k)` can be nonzero only when `S_i = g S_k`,
then these matrices form an algebra that splits along the `G`-orbits of the labels, and each block is
isomorphic by diagonal translation to a matrix algebra over `ℓ¹(H, A)` with `H` the finite
stabilizer of a label.

**Checks.**

- For `z` uniform on `j` points, `Δ_j = 1` and the other gaps vanish.

*Needs:* Mathlib.

### 8.2 Bott multiplication with support conditions

Let `m_B = 2 m_0`, `δ = 1/(20 m_B)`, `Σ = (S²)^(m_B)` with coordinates `(ξ_j, t_j)` on each sphere,
and `Σ_0` the union of the sets where a sphere coordinate is infinite or all `t_j ≤ 6δ`. Prove: for
`v_n = v_n^♯` at the positions of §7.4 with `‖v_n‖_dom ≤ e^(O(n))`,
`‖v_n² − v_n‖_dom ≤ e^(−ω(n))` and `prop_z v_n → 0`, for all large `n` there is a projection `p_B`
over `C(Σ, B)`, self-adjoint for a direct sum `J′` of copies of `J` and `−J`, with

```text
[p_B, J′]_red = β^(m_B) [𝔭(v_n), J]     in L_0(C(Σ, B)) ⊗ ℚ,
```

where `red` subtracts the value at infinity in every factor; each copy retains the positions; at
every finite point and every `j` with `t_j ≥ 6δ`,

```text
(p_B)_(ik)(g) ≠ 0  ⟹  S_j(z_i) = g S_j(z_k);
```

and on `Σ_0` the entries of `p_B` are scalar.

A proof route is as follows. Let `υ : ℝ → S¹` have winding number one and be `1` off a compact
interval, `χ_0` be one for `t ≤ −δ` and zero for `t ≥ δ`, and `η` be one for `|t| ≤ 2δ` and zero for
`|t| ≥ 3δ`. At step `j`, with `C_χ, C_η` the diagonal matrices of `χ_0, η` at
`t_j − λ Δ_j(z_i)`, put

```text
a = 1 + C_χ v (υ(ξ_j) − 1),    F = W(a) W(a)^†,    v′ = e_3 + C_η (F − e_3) C_η.
```

The estimates persist with propagation multiplied by at most `6`. At `λ = 0` the class is multiplied
by `β` at each step; at `λ = 1` the support condition holds; `λ` gives a homotopy.

*Needs:* §§1.2, 1.3, 5.1, 7.1, 7.4, 8.1.

### 8.3 The vanishing theorem

Prove: let `G` be a countable group and `A` a separable complex `G`-C*-algebra. If
`L_Q(ℓ¹(H, A)) = 0` for every finite subgroup `H ≤ G`, then `L_Q(ℓ¹(G, A)) = 0`.

A proof route is as follows. For finitely generated `G` and a form `b` over `ℓ¹(G, A)⁺`, apply §8.2
to the matrices of §7.4. The continuous `ℓ¹(G, A)`-valued matrices satisfying the support condition
and vanishing on `Σ_0` form an ideal `I_B`; subdividing `Σ` at `t_j = 6δ` gives a cell structure on
which §8.1 writes each cell algebra through matrix algebras over `ℓ¹(H, A)` with `H` finite, so
`L_Q(I_B) = 0` by §1.2. Hence `2 β^(m_B) ([b] − [ι aug b]) = 0`, so `π_0 L_Q(ℓ¹(G, A)) = 0`.
Suspensions of `A` and §1.3 give all degrees. A general countable group is the dense union of its
finitely generated subgroups, and §1.2 applies.

**Checks.**

- The hypothesis fails for `A = ℂ`, since `L_0(ℂH) ≠ 0`.
- For finite `G` the statement is trivial.

*Needs:* §§1.2, 1.3, 7.4, 8.1, 8.2.

## Layer 9: localization in equivariant Kasparov theory and the assembly theorem

### 9.1 Induced coefficients

For a finite subgroup `H ≤ G` and a separable `H`-C*-algebra `A_H`, define `Ind_H^G A_H` as the
functions `a : G → A_H` with `a(uh) = h⁻¹ a(u)` vanishing at infinity on `G/H`. Prove that

```text
colim_(S ∈ Or_Fin(G)) E^G_A(S) → E^G_A(G/G)
```

is an equivalence for `A = Ind_H^G A_H`.

A proof route is as follows. Inclusion of `H`-arrows and of functions supported on `H` gives a
natural map `E^H_(A_H)(Res S) → E^G_(Ind A_H)(S)`. Decomposing values over `G/H` identifies the
target with an algebra whose finite object sets contain a full matrix corner in each block, so the
map is an equivalence by §1.2. The change of groups formula (Bartels–Reich, proof of
Proposition 4.2) turns the assembly map into `H`-assembly on `Res E_Fin G`, which is
`H`-contractible.

*Needs:* §§1.2, 2.2, 2.3.

### 9.2 The localizing decomposition of `KK^G`

For countable `G` prove the universal property of `KK^G` on separable `G`-C*-algebras: a functor to
an additive category that is homotopy invariant, stable under `A ⊗ K(V)` for unitary
representations `V`, and split exact factors uniquely through `KK^G` (Meyer, Theorem 6.6). Construct
the triangulated structure of `KK^G` with its mapping cone triangles and countable direct sums, and
prove the decomposition of Meyer and Nest: the localizing subcategory generated by the algebras
`Ind_H^G A_H` with `H` finite and the subcategory of objects whose restriction to every finite
subgroup vanishes are complementary; every `A` sits in a triangle with one vertex from each.

*Needs:* OperatorKTheory §§5.2, 6.2, 6.3, 7.1, 7.2; CStarAlgebras §5.5; §9.1.

### 9.3 The assembly isomorphism

Prove that for every countable group `G` and separable `G`-C*-algebra `A` the assembly map

```text
colim_(S ∈ Or_Fin(G)) E^G_A(S) → L_Q(ℓ¹(G, A))
```

is an equivalence. Deduce that for every `j ∈ ℤ` the composite

```text
H^G_j(E_Fin G; L^ℂ) ⊗ ℚ → L_j(ℂG) ⊗ ℚ → L_j(ℓ¹G) ⊗ ℚ
```

is an isomorphism; hence assembly into `L_j(ℂG)` is rationally split injective, and for torsion free
`G`, `L_j(ℓ¹G) ⊗ ℚ ≅ ⊕_k H_(j−2k)(BG; ℚ)`.

A proof route is as follows. The homotopy groups of the cofibre are homological functors on `KK^G`
preserving countable sums: `ℓ¹` crossed products preserve homotopies and short exact sequences
(Paravicini, Propositions 1.4 and 2.14), `a[g] ↦ a(λ_g ⊗ 1)[g]` untwists a unitary representation,
and the map `ℓ¹(G, C_0(ℝ, A)) → C_0(ℝ, ℓ¹(G, A))` induces an equivalence on `L_Q`. By §9.2 it
suffices to treat induced and weakly contractible coefficients: the first by §9.1; in the second the
source vanishes orbitwise and the target by §8.3.

**Checks.**

- For finite `G` the statement is the identity of `L_Q(ℂG)`.
- For `G = ℤ` it gives `L_0(ℓ¹ℤ) ⊗ ℚ ≅ ℚ` and `L_1(ℓ¹ℤ) ⊗ ℚ ≅ ℚ`.

*Needs:* §§1.2, 1.3, 2.3, 2.4, 8.3, 9.1, 9.2.

## Layer 10: the Novikov conjecture

### 10.1 Rational injectivity of assembly

Prove that for every countable group `G`, every family `H` of finite subgroups and every `j ∈ ℤ`,
the map

```text
A_H : H^G_j(E_H G; L^ℚ) ⊗ ℚ → L_j(ℚG) ⊗ ℚ
```

is injective.

A proof route is as follows. By §2.4 the change of family to `E_Fin G` is injective. On finite
stabilizers extension from `ℚ` to `ℝ` is a rational equivalence and complexification is rationally
split injective, naturally for induction (§1.1), and this passes to proper equivariant homology by
cellular induction. By naturality a class in the kernel of `A_H` maps to zero under the isomorphism
of §9.3.

*Needs:* §§1.1, 2.4, 9.3.

### 10.2 Higher signatures of smooth manifolds

Prove the Novikov conjecture: for every discrete group `G`, every orientation preserving homotopy
equivalence `ψ : M′ → M` of closed oriented smooth `d`-manifolds, every `f : M → BG`, every
`0 ≤ i ≤ d/4` and every `x ∈ H^(d−4i)(BG; ℚ)`,

```text
sign_x(M′, f ∘ ψ) = sign_x(M, f).
```

Deduce that a homotopy equivalence `ψ : M′ → M` of closed aspherical smooth manifolds satisfies
`ψ^* L_i(M) = L_i(M′)` and `ψ^* p_i(M) = p_i(M′)` in rational cohomology for every `i`.

*Needs:* §§3.6, 10.1.

### 10.3 Topological manifolds

Define the higher signatures of closed oriented topological manifolds through their rational
Pontryagin classes, and prove the statement of §10.2 for them.

A proof route is as follows. A closed topological manifold has finite CW type and satisfies
Poincaré duality over its group ring, so it has a symmetric signature by §3.2, invariant under
homotopy equivalence and vanishing on boundaries. In dimensions at most three topological manifolds
are smoothable and §10.2 applies. In dimensions at least four the map from smooth to topological
oriented bordism of `BG` is rationally surjective: `TOP/O` has finite homotopy groups, so
`MSO → MSTOP` is a rational equivalence, and the Pontryagin–Thom map of topological bordism is
injective in dimension four and an isomorphism above. Both sides of the formula of §3.5 are
homomorphisms on `Ω_d^TOP(BG) ⊗ ℚ` which agree on smooth manifolds, so the formula holds for
topological manifolds, and §10.1 applies.

*Needs:* §§3.2, 3.5, 10.1, 10.2; the TopologicalManifolds roadmap §2.1; the TopologicalManifolds
roadmap §6.3; the TopologicalManifolds roadmap §7.2; the TopologicalManifolds roadmap §8.3.

## Scope and ownership

This roadmap owns: the rational `L`-theory of complex Banach `*`-algebras and its Bott periodicity
(Layer 1); families of subgroups, `G`-CW models of `E_F G`, equivariant homology with coefficients
in spectra over the orbit category, assembly maps, the `L`-theory coefficient functors and their
rational Chern character (Layer 2); higher signatures, the symmetric signature with values in group
ring `L`-theory, its spectrum level refinement and factorization through assembly (Layer 3); the
Hermitian transfer and the vanishing theorem (Layers 4 to 8); the localizing decomposition of `KK^G`
for a discrete group and the assembly isomorphism for `ℓ¹` crossed products (Layer 9); and the
Novikov conjecture (Layer 10).

It consumes, without redefining: `L`-spectra of Poincaré categories
(GeometryOfNumbersAndQuadraticArithmetic, HermitianKTheoryOfPoincareCategories); Poincaré complexes
and Ranicki's chain level `L`-groups (SurgeryTheory); equivariant Kasparov theory (OperatorKTheory);
characteristic classes, the signature theorem and oriented bordism (CharacteristicClasses,
IndexTheory, TangentialBordism); and the topology of manifolds (AlgebraicTopology,
TopologicalManifolds).

Outside this roadmap: the integral Borel and Farrell–Jones conjectures; `K`-theoretic assembly, which
for cyclic subgroups belongs to GeneralAlgebraicKTheoryPartII; the Baum–Connes conjecture for reduced
group C*-algebras and its coarse form; the surgery exact sequence (SurgeryTheory); higher signatures
of homology manifolds and equivariant higher signatures, which need controlled `L`-theory.

### Sources of the four targets

Ranicki, Conjecture 24.4, states the higher-signature conjecture for every group. His
Proposition 24.3 relates higher signatures to the rational `L`-orientation, and Proposition 24.5
gives the assembly criterion for finitely presented groups. Lück and Reich, §1.9, state the
smooth conjecture and its relation to rational injectivity in projective `L`-theory. The orbit
category construction in Layer 2 uses Davis and Lück, §§2–6. The rational source calculation
uses Lück's equivariant Chern character, Theorems 0.1 and 0.2.

The proof for arbitrary groups uses three intermediate results from Qiyuan Gu's
[manuscript](https://hexagonmath.org/2612.04025v3). The table pairs each theorem there with
its target here.

| Result in the manuscript | Target in this roadmap |
| --- | --- |
| Theorem 1.4 | Hermitian transfer for finitely generated groups (§7.4) |
| Theorem 1.3 | Vanishing for countable groups with separable coefficients (§8.3) |
| Theorem 1.2 | The scalar assembly isomorphism after completion to `ℓ¹G` for countable groups (§9.3) |
| Theorem 1.1 | Homotopy invariance of higher signatures for every discrete group (§§10.2–10.3) |

The coefficient statement in §9.3 supplies the scalar case by taking `A = ℂ`. In §10.1 the
countability assumption applies to the group in the assembly map. For each connected component
of a closed manifold, the map to `BG` factors up to homotopy through the classifying space of
its countable fundamental group (§3.6). This is why the conclusion in Layer 10 allows arbitrary
discrete target groups.

## Exact supplier contracts

### From Mathlib

- `StarRing`, `MonoidAlgebra`, `Matrix`, `Matrix.conjTranspose`, `CStarAlgebra`,
  `NonUnitalCStarAlgebra`, `StarAlgEquiv`, `lp`, `ContinuousMap`, `CategoryTheory.SingleObj`,
  `Rep.trivial`, `groupHomology`, `Topology.CWComplex`, `ContinuousMap.HomotopyEquiv`,
  `PowerSeries`.

### From Tau Ceti

- `TauCeti.CStarAction` (`TauCeti/Analysis/CStarAlgebra/Action/Basic.lean`) for actions on
  coefficient algebras.
- `TauCeti.classifyingSpace`
  (`TauCeti/AlgebraicTopology/ClassifyingSpace/Basic.lean`) and
  `TauCeti.IsEilenbergMacLaneSpaceOne` (`TauCeti/AlgebraicTopology/EilenbergMacLane/Basic.lean`).
- `TauCeti.SymmetricSpectrum` (`TauCeti/AlgebraicTopology/Spectra/SymmetricSpectrum.lean`) for the
  carriers of spectra.

### From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic

- §6.8a: Poincaré categories of perfect complexes and the `L`-spectrum.

### From TauCetiRoadmap.HermitianKTheoryOfPoincareCategories

- §§0.2, 3.1: flavoured `L`-spectra and `L`-groups as cobordism groups; §4.5: degree zero `L`-groups
  are Witt groups.

### From TauCetiRoadmap.SurgeryTheory

- §§4.1, 4.2: Poincaré complexes and pairs, and manifolds as Poincaré complexes; §§7.1, 7.4, 7.5:
  rings with involution, functoriality and the chain level model of `L`-groups.

### From TauCetiRoadmap.EnhancedDerivedSheaves

- §E0.4: limits, colimits and stability.

### From TauCetiRoadmap.GeneralizedCohomology

- §2.4: the stable category of spectra; §2.8: multiplicative infinite loop constructions; §5.3:
  Thom spectra; §5.6: rational spectral Hurewicz.

### From TauCetiRoadmap.ClassifyingSpaces

- §2.1: homology of a CW `K(G, 1)` is group homology.

### From TauCetiRoadmap.CharacteristicClasses

- §3.3: Pontryagin classes; §6.1: multiplicative sequences and the `L`-class.

### From TauCetiRoadmap.IndexTheory

- §7.2: the Hirzebruch signature theorem.

### From TauCetiRoadmap.TangentialBordism

- §§3.1, 3.3: oriented bordism as a homology theory; §5.4: the Pontryagin–Thom transformation on
  pairs; §6.5: rational generators of oriented bordism.

### From TauCetiRoadmap.AlgebraicTopology

- §4.5: cofibrations and CW transport; §§6.3, 6.4: fundamental classes and Poincaré–Lefschetz
  duality.

### From TauCetiRoadmap.OperatorKTheory

- §§5.2, 6.2, 6.3: `KK`, the Kasparov product and split exactness; §§7.1, 7.2: equivariant `KK` and
  descent.

### From TauCetiRoadmap.CStarAlgebras

- §5.5: cones, suspensions and mapping cones.

### From TauCetiRoadmap.TopologicalManifolds

- §§2.1, 7.2: CW type and finite CW type of compact topological manifolds; §6.3: `TOP/O` and
  rational Pontryagin classes of topological manifolds; §8.3: topological bordism and
  Pontryagin–Thom.

## References

- Qiyuan Gu, [*The Novikov conjecture for all groups*](https://hexagonmath.org/2612.04025v3),
  Hexagon 2612.04025v3, Theorems 1.1–1.4, pp. 1–3. Sections 1.2, 1.3, 2.3, 3.6 and 10.1
  and Layers 4–9 draw on this manuscript. The author also maintains the
  [Lean proofs](https://github.com/FireflySentinel/novikov-conjecture#lean-formalization)
  under the Apache 2.0 license. The targets here use Tau Ceti's own definitions and interfaces.
- A. Bartels and H. Reich, *Coefficients for the Farrell–Jones conjecture*, Adv. Math. 209 (2007),
  arXiv:math/0510602.
- P. Baum, A. Connes and N. Higson, *Classifying space for proper actions and K-theory of group
  C*-algebras*, Contemp. Math. 167 (1994).
- B. Calmès, E. Dotto, Y. Harpaz, F. Hebestreit, M. Land, K. Moi, D. Nardin, T. Nikolaus and
  W. Steimle, *Hermitian K-theory for stable ∞-categories II*, Acta Math. 235 (2025),
  arXiv:2009.07224.
- J. Davis and W. Lück, *Spaces over a category and assembly maps in isomorphism conjectures in K-
  and L-theory*, K-Theory 15 (1998).
- D. Fremlin, *Tensor products of Banach lattices*, Math. Ann. 211 (1974).
- I. Hambleton and E. Pedersen, *Identifying assembly maps in K- and L-theory*, Math. Ann. 328
  (2004).
- M. Land and T. Nikolaus, *On the relation between K- and L-theory of C*-algebras*, Math. Ann. 371
  (2018), arXiv:1608.02903.
- M. Land, T. Nikolaus and M. Schlichting, *L-theory of C*-algebras*, Proc. Lond. Math. Soc. 127
  (2023), arXiv:2208.10556.
- G. Laures and J. McClure, *Multiplicative properties of Quinn spectra*, Forum Math. 26 (2014),
  arXiv:0907.2367.
- W. Lück, *Chern characters for proper equivariant homology theories and applications to K- and
  L-theory*, J. Reine Angew. Math. 543 (2002).
- W. Lück and H. Reich, *The Baum–Connes and the Farrell–Jones conjectures in K- and L-theory*,
  Handbook of K-theory, Springer (2005), [§1.9](https://arxiv.org/pdf/math/0402405#page=30),
  Conjecture 1.52 and Proposition 1.53 in the preprint.
- M. Manetti and C. Spagnoli, *The projective model structure on contractions*, arXiv:1703.03231.
- R. Meyer, *Equivariant Kasparov theory and generalized homomorphisms*, K-Theory 21 (2000),
  arXiv:math/0001094.
- R. Meyer and R. Nest, *The Baum–Connes conjecture via localisation of categories*, Topology 45
  (2006), arXiv:math/0312292.
- OpenAI, *The ℓ¹-Bass conjecture for discrete groups* (2026),
  <https://github.com/openai/math/blob/main/preprints/The-l1-Bass-Conjecture-for-Discrete-Groups-October-5-2026/l1-bass-conjecture.pdf>.
- W. Paravicini, *kk-theory for Banach algebras II: equivariance and Green–Julg type theorems*,
  J. Funct. Anal. 268 (2015), arXiv:1408.2878.
- A. Ranicki, *Algebraic L-theory and topological manifolds*, Cambridge Tracts in Mathematics 102,
  Cambridge University Press (1992), §§22–24, in particular Proposition 24.3, Conjecture 24.4
  and Proposition 24.5, [pp. 272–274](https://webhomes.maths.ed.ac.uk/~v1ranick/books/topman.pdf#page=278).
- M. Talbi, *The density theorem for hermitian K-theory*, Turkish J. Math. 42 (2018).
- C. Weibel, *The K-book*, Grad. Stud. Math. 145, Amer. Math. Soc. (2013).
- M. Weiss and B. Williams, *Assembly*, in *Novikov conjectures, index theorems and rigidity*,
  London Math. Soc. Lecture Note Ser. 227 (1995).
