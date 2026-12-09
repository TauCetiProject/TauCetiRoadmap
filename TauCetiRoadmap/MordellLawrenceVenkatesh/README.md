# Roadmap: p-adic period maps and the Kodaira–Parshin family after Lawrence and Venkatesh

**Summary.** Lawrence and Venkatesh showed that the rational points of a variety can be controlled by
watching how the `p`-adic Galois representations of the fibres of a family above it vary. This roadmap
builds their method for families over curves, proves its general finiteness theorem, and proves that the
Kodaira–Parshin family of a curve of genus at least two has full monodromy.

A rational point `y` of the base of a polarized family of abelian varieties gives a global `p`-adic
Galois representation `ρ_y`. On one `p`-adic residue disk, the crystalline comparison identifies its
restriction to a decomposition group with a filtered `φ`-module whose `φ`-module is fixed by Gauss–Manin
transport and whose Hodge filtration is the value at `y` of a `p`-adic period map. Faltings's finiteness
lemma allows only finitely many semisimple global representations, so the points with semisimple
representation are sent into finitely many orbits of a Frobenius centralizer, which are small once a
local field factor has degree at least eight. Big monodromy over `ℂ`, transported to the `p`-adic side
through one common tuple of power series, makes the image of the period map Zariski dense, and
Strassmann's theorem converts density into finiteness on a curve.

The first main theorem is general. Let `X → Y' → Y` be a polarized family of abelian varieties of
dimension `d ≥ 1` over a finite étale cover of positive degree of a smooth projective geometrically
connected curve `Y` over a number field. Assume that it has full monodromy and a good model over the
`S`-integers with proper base, and let `v` be a friendly place, in the sense of the Galois layer, whose
residue characteristic is odd and lies below no place of `S`. Then only finitely many rational points
of `Y` have fewer than a fraction `1/(d + 1)` of the geometric points of their fibre in `Y'` lying in
Frobenius orbits of length less than eight.

The second, its prototype, concerns a polarized abelian scheme with a good model over a smooth
geometrically connected curve and a place `v` outside `S`, unramified of odd residue characteristic:
if the Frobenius centralizer at an integral base point has smaller dimension than the monodromy orbit of the Hodge filtration, only finitely many integral points congruent to it modulo `v` have a semisimple Galois representation.

The third concerns a smooth projective geometrically connected curve `Y` of genus `g ≥ 2` over a
number field inside `ℂ` and a prime `q ≥ 3`. The covers of `Y` with monodromy group the affine group
`Aff(q)` of the line over `𝔽_q`, branched at one moving point, form a finite étale family over `Y`, and
their reduced Pryms form a polarized abelian scheme over it of relative dimension `(2g − 1)(q − 1)/2`,
the Kodaira–Parshin family. The Zariski closure of its monodromy contains the product of the symplectic
groups of its fibres. The proof is topological: the point-pushing maps of a closed surface of genus
`g` that lift to all these covers act on their primitive homology with Zariski-dense image.

This family is how the method reaches the rational points of a curve of genus at least two. Mordell's
conjecture itself is not proved here: HeightsRationalPointsAndObstructions proves it as the case of
curves of Faltings's theorem on rational points of subvarieties of abelian varieties. Nor is the
first application of Lawrence and Venkatesh, the finiteness of solutions of the S-unit equation:
DiophantineApproximationAndTranscendence proves the unit equation for finitely generated subgroups of
the multiplicative group of any field of characteristic zero.

The roadmap builds on PadicHodgeTheory and CrystallineCohomology for the crystalline comparison, and on
AbelianSchemesAndArithmeticModuli for the Gauss–Manin connection.
FaltingsFinitenessAndIsogenyTheorems provides the Frobenius test set behind Faltings's lemma.

The first two layers are toolkits: linear algebra and finite groups, then Hodge weights and Faltings's
lemma. Layers LV.2 to LV.4 build families, transport and the two period maps, and the finiteness criterion
on a residue disk. Layer LV.5 treats surfaces and mapping class groups, and Layer LV.7 proves the
finiteness theorem over a curve. Layers LV.8 to LV.10 build the Kodaira–Parshin family and prove its
monodromy theorem.

## How to read the build

Layers LV.0 and LV.1 are independent toolkits: linear algebra and finite group theory, and the Galois-theoretic
constraints on Hodge weights together with the finiteness of global representations. Layers LV.2 and LV.3 build the analytic heart of the method — families,
Gauss–Manin transport, period varieties and the two period maps, and the density of the `p`-adic period image — and
Layer LV.4 combines them with crystalline comparison into the finiteness criterion on a residue disk. The general
finiteness theorem for abelian-by-finite families (Layer LV.7) adds the short-orbit measure, purity at friendly places
and general position. The topological part — surfaces and mapping class groups (LV.5), `Aff(q)`-covers (LV.9) and the
monodromy theorem (LV.10) — is independent of the arithmetic until Layer LV.8 builds the Kodaira–Parshin family and
LV.10 identifies its monodromy. Build §§9.1–9.3, including branched transfer, before §8.12 identifies Prym homology.

## Conventions

- **Number fields and places.** A number field `K` has a fixed embedding `ι : K → ℂ` whenever complex
  comparison is used. `S` is a finite set of places containing the archimedean ones, and `𝒪 = 𝒪_S` is
  the ring of `S`-integers. Finite places are identified with nonzero primes of `𝒪_K`; `q_v` is the
  residue cardinality and `K_v` the completion.
- **Frobenius and weights.** Arithmetic Frobenius acts on a finite residue field by `x ↦ x^{q_v}`.
  Weights of global representations are measured with geometric Frobenius: `ℚ_p(n)` has weight `−2n`,
  and on the finite-coefficient `H¹` pairing the arithmetic Frobenius multiplier is `q_v^{−1}`.
- **Galois representations.** Continuous and finite-dimensional over `ℚ_p` when `p`-adic arithmetic is in
  view; abstract representation lemmas state their characteristic-zero field. For good reduction outside
  `S`, the ramification set of `p`-adic cohomology is `T = S ∪ {places above p}`; crystalline at `p` does
  not mean unramified at `p`.
- **Filtrations.** Decreasing, integer-indexed, exhaustive and separated with finitely many jumps.
  `t_H(D) = Σ_j j·dim gr^j D`, and the weight `t_H(D)/dim D` is taken only for `D ≠ 0`. The jump of
  `D_dR(ℚ_p(n))` is `−n`. `D_cris(V) = (V ⊗ B_cris)^{G_K}` is covariant, and local Artin is normalized by
  `χ_cyc(Art_F(u)) = N_{F/ℚ_p}(u)^{−1}` on units.
- **Finite étale algebras.** For a finite étale `E/k`, a rank-`d` submodule means rank `d` on every field
  factor of `E`; total `k`-dimension does not replace this. The total fibre of an abelian-by-finite family
  is the disjoint union of its abelian varieties, not their product or Weil restriction.
- **Symplectic forms.** Alternating and nondegenerate; Lagrangian linear algebra holds in every
  characteristic unless characteristic zero is stated. `T_v^r(x) = x + r·ω(v, x)·v` and `T_v = T_v^1`.
  On oriented surface homology the intersection pairing `î(x, b)` is used in the order written: a
  positive Dehn twist acts by `x ↦ x + î(x, b)·b`, so the action `x ↦ x + q·î(x, ẽ)·ẽ` of a lifted twist
  is `T_{ẽ}^{−q}` when `ω = î`. For a complex Jacobian, the supplier's positive Riemann
  form is `E = −î`, with `E(Jx,x) > 0` for `x ≠ 0`; its homological polarization is
  `Q = −E = î` (AbelianSchemesAndArithmeticModuli §A5.2). On `ℂ/(ℤ+iℤ)`, with
  `a=1`, `b=i` and `Ja=b`, this gives `î(a,b)=1`, `E(a,b)=−1` and `E(Ja,a)=1`.
  Multiplying a nondegenerate alternating form by a nonzero scalar does not change its
  symplectic group or its isotropic subspaces.
- **The affine group.** `Aff(q)` acts on the prime field `𝔽_q` by `x ↦ ax + b` with `a ≠ 0`; multiplication
  is composition; `λ : Aff(q) → 𝔽_q^×` is the linear part. Centre-freeness and self-normalization are
  stated for primes `q ≥ 3`.
- **Paths and monodromy.** Mathlib's fundamental-group multiplication is `p * q = q.trans p`: traverse `q`,
  then `p`. Forward transport satisfies `T_{p*q} = T_p T_q`; backward transport is the homomorphism
  `μ : π₁^op → GL`, `μ(op δ) = T_δ^{−1}`, and the left deck action by prepending `δ` uses the same opposite
  group. Forward and backward transport have the same image, so they define the same algebraic monodromy
  group.
- **Surjections.** For a surjection `φ : Γ → G`, `γ·φ = φ ∘ Ad(γ)^{−1}` and `φ·h = Ad(h^{−1}) ∘ φ`; the
  stabilizer of `φ` in `Γ × G^op` is `{(γ, h) : h^{−1} = φ(γ)}`.

Three settings recur.

**Setting P (period maps).** `K` is a number field with an embedding `ι : K → ℂ`; `𝒳 → 𝒴' → 𝒴` is a
good model over `𝒪 = 𝒪_S` (2.2) of an abelian-by-finite family `X → Y' → Y` of relative dimension `d`, with
`π : Y' → Y` finite étale of degree `n` and `Y` smooth and geometrically connected of dimension `m` over
`K`; `v ∉ S` is a finite place with `K_v/ℚ_p` unramified and `p > 2`; `y₀ ∈ 𝒴(𝒪)`; `E₀ := E_{y₀}` is the
fibre algebra; `V := ℋ_{y₀} = H¹_dR(X_{y₀}/K)` is a free `E₀`-module of rank `2d` with the polarization
pairing `ω₀`; `H := LGr_{E₀}(V, ω₀)` is the period variety (3.8) and `h₀ := F¹V ∈ H(K)`; `V_v, H_v` and
`V_ℂ, H_ℂ` are the base changes along `K → K_v` and `ι`; `Ω_v := Ω_v(y₀)` is the residue disk (2.5) with
coordinates `z : Ω_v ≅ (p𝒪_v)^m`.

**Setting Q (rational points on a curve).** In setting P, `Y` is a smooth projective geometrically connected
curve (`m = 1`), `d ≥ 1`, and `π` has positive degree `n ≥ 1`, so every geometric fibre is nonempty. The family has full monodromy relative to `ι` (3.11), the good model has `𝒴` proper,
so that `Y(K) = 𝒴(𝒪)`, and `v` is a friendly place (1.5) whose residue characteristic `p` is odd and lies
below no place of `S`; setting P then applies at every `y₀ ∈ Y(K)`. For a closed point `y'` above `y` and a
place `w` above `v`, `ρ_{y'} = H¹_et(X_{y', K̄}, ℚ_p)` and `ρ_{y', w}` is its restriction to the decomposition
group at `w`; the local factors `K(y')_w` are unramified over `K_v`.

**Setting C (covers of a surface).** `Y` is a closed oriented surface of genus `g ≥ 2`, `y ∈ Y`, and `q ≥ 3` is
a prime. A singly ramified `Aff(q)`-cover of `(Y, y)` is a connected degree-`q` covering `Z° → Y ∖ {y}` with
monodromy group `Aff(q)` acting on a fibre as on `𝔽_q` and nontrivial monodromy around `y`, together with
its compactification `π : Z → Y` (9.1). `Z_1, …, Z_N` represent the isomorphism classes;
`Mod(Y ∖ {y})'` is the common stabilizer of these classes, `π₁(Y, y)'` its inverse image under
point-pushing, and `Mon` the product monodromy map of 9.4.

**Lean statements.** [Suggested.lean](Suggested.lean) states selected headline theorems in the namespace
`TauCetiRoadmap.MordellLawrenceVenkatesh`. Construction and API requirements in the layers below
are mathematical specifications; the compiled statements are named in their targets. Section
numbers `k.n` refer to this document; `LV20` is the paper of Lawrence and Venkatesh
(see References), and its section, lemma and page numbers are those of arXiv version 3.

## Layer LV.0: Semilinear centralizers, the affine group and symplectic generation

This layer collects the linear algebra and finite group theory that the arithmetic and topological
arguments call. The first part concerns a bijective semilinear map `φ` over a field automorphism `σ`:
after splitting the coefficient field, `φ` permutes equal-dimensional eigenspaces cyclically, so its
centralizer is a form of the centralizer of the linear map `φ^e` and has dimension at most `(dim V)²`
over the fixed field (0.4). This is what makes Frobenius-centralizer orbits small: enlarging the
local field increases the dimension of the period variety without increasing this bound. The second
part treats `Aff(q)` as a permutation group of `𝔽_q`: cycle types, the trivial centralizer and
self-normalization in `Sym(𝔽_q)`, the commutator-product map that counts surjections from a surface
group, the count of generating tuples of `ℤ/N`, and the bound for isotropic subgroups of a perfect
pairing that limits short Frobenius orbits. The third part is the symplectic generation machinery:
powers of a transvection are Zariski dense in its root group, pairs with nonzero pairing generate
`Sp` of their plane, a connected intersection graph spanning `V` generates `Sp(V)`, and the Goursat theorems reduce
density in a product of symplectic groups to excluding graphs between two factors.

### 0.1 Splitting of a finite separable extension after base change to a splitting field

**Lemma.** Let `E/F` be a finite separable field extension and `Ω` a field containing `F` over which the minimal polynomial of a primitive element of `E` splits (for instance an algebraically closed field containing `F`). Let `Σ = Hom_F(E, Ω)`. The `Ω`-algebra map `E ⊗_F Ω → Ω^Σ, e ⊗ x ↦ (τ(e)x)_{τ∈Σ}`, is an isomorphism.

*Proof sketch.* Choose a primitive element `α` with `E = F(α)` (primitive element theorem) and let `f` be its minimal polynomial, which is separable. `E ⊗_F Ω ≅ Ω[X]/(f)`; since `f` splits over `Ω` into the distinct linear factors `X − τ(α), τ ∈ Σ`, the ideals `(X − τ(α))` are pairwise coprime and the Chinese remainder theorem gives `Ω[X]/(f) ≅ ∏_τ Ω[X]/(X − τ(α)) ≅ Ω^Σ`. Trace the composite on `e ⊗ x` to identify it with `e ⊗ x ↦ (τ(e)x)_τ`. (LV20, §2.1, proof of Lemma 2.1, p. 9.) *Needs:* Mathlib `Field.exists_primitive_element`; Mathlib `Ideal.quotientInfRingEquivPiQuotient`.

**Checks.**

- For `E = ℚ(i), F = ℚ, Ω = ℂ: ℚ(i) ⊗ ℂ ≅ ℂ × ℂ` via `i ↦ (i, −i)`.
- The splitting is compatible with extension of the splitting field `Ω`; the corresponding module decomposition and its tensor functoriality are stated in 0.2.

### 0.2 Idempotent decomposition of a module over a split étale algebra

**Lemma.** For a finite set `I`, a commutative field `Ω` and any module `M` over `Ω^I`, multiplication by the coordinate idempotents gives a natural `Ω`-linear equivalence `M ≃ ⊕ᵢ eᵢM`. Applied to `E ⊗_F Ω ≃ Ω^Hom_F(E,Ω), eτM` is exactly the simultaneous eigenspace `(e ⊗ 1)m = τ(e)m`. No finite-dimensionality of `M` is required.

*Proof sketch.* The orthogonal coordinate idempotents sum to 1; `m` maps to `(eᵢm)ᵢ` and the inverse sums the components. Orthogonality proves both composites are identities; intertwining the `E`-action identifies the eigenspaces. (LV20, §2.1, proof of Lemma 2.1, p. 9.) *Needs:* 0.1.

**Checks.**

- For `ℚ(i) ⊗ ℂ`, the two idempotents split a module into the `i` and `−i` eigenspaces.
- For `I` empty, the unital module is zero; for `I` singleton the decomposition is the identity.

### 0.3 The centralizer of a semilinear automorphism

**Definition.** Let `σ` be a field automorphism of `E` and `φ : V → V` a `σ`-semilinear bijection of a finite-dimensional `E`-vector space `(φ(ev) = σ(e)φ(v))`. The centralizer `Z(φ) := {f ∈ End_E(V) : f ∘ φ = φ ∘ f}`. It is a subalgebra of `End_E(V)` over the fixed field `F = E^σ` (not an `E`-subspace in general), and its unit group `Z(φ)^× = Z(φ) ∩ GL_E(V)` is the group of `E`-linear automorphisms commuting with `φ`.

- `semilinearCentralizer`: `Z(φ)` as an `F`-subalgebra of `End_E(V), F = fixedField σ`.
- `f ∈ Z(φ) ↔ f ∘ φ = φ ∘ f`.
- `Z(φ) ⊆ Z(φ^n)` for every `n ≥ 1` (`φ^n` is `σ^n`-semilinear).
- `Z(φ)^× = {g ∈ GL_E(V) : gφ = φg}`; it acts on subspaces of `V` and on filtrations preserving the `φ`-stable structure.
- When `σ = id, Z(φ)` is the usual centralizer of the linear map `φ` (Mathlib `Subalgebra.centralizer`).
- For an `E`-linear iso `u : V ≅ W, u Z(φ) u⁻¹ = Z(uφu⁻¹)`.
- If `φ = σ ⊗ 1` on `E ⊗_F V₀` then `Z(φ) = End_F(V₀) ⊗ 1`.
- For a base field `F` fixed pointwise by `σ`, scalar multiplication by every `a∈F` commutes with `φ`.

*Construction.* Define `Z(φ)` as the kernel of the `F`-linear map `End_E(V) → End(V), f ↦ fφ − φf`; check that `fφ − φf` is additive and that for `c ∈ F, (cf)φ = c(fφ)` since `σ(c) = c`. Closure under composition and identity is immediate, so `Z(φ)` is an `F`-subalgebra. (LV20, §2.1, Lemma 2.1, p. 9.)

**Checks.**

- For `V=E` and `φ=σ`, multiplication by `a` belongs to `Z(φ)` iff `σ(a)=a`.
- For `σ=id` and `φ=id` on `E², Z(φ)=M₂(E)`.
- For `E=ℂ` over `ℝ` and `φ=complex conjugation` on `E`, multiplication by `i` is not in `Z(φ)`, while multiplication by 1 is. The same obstruction occurs in `ℚ(i)`.
- `Z(id_V) = End_E(V)` when `σ = id`.
- For `E = ℚ_{p²}, φ = σ ⊕ σ` on `E², Z(φ) = M_2(ℚ_p)`.

### 0.4 Dimension of the centralizer of a semilinear automorphism (LV20 Lemma 2.1)

**Theorem.** Let `σ` be an automorphism of the field `E` of finite order `e` with fixed field `F, V` an `E`-vector space of dimension `d` and `φ` a `σ`-semilinear bijection of `V`. Then `dim_F Z(φ) = dim_E Z(φ^e)`, where `φ^e` is `E`-linear; in particular `dim_F Z(φ) ≤ d²` (`finrank_semilinearCentralizer_le`).

*Proof sketch.* By Artin's theorem `E/F` is Galois with group `⟨σ⟩` of order `e`. Let `F̄` be an algebraic closure of `F` and `Σ = Hom_F(E, F̄)`; by 0.2, `V̄ = V ⊗_F F̄ = ⊕_{τ∈Σ} V̄^τ`. `φ̄ = φ ⊗ 1` is `F̄`-linear and maps `V̄^τ` onto `V̄^{τσ^{-1}}`; the orbits of `σ` on `Σ` form one cycle `τ₀, τ₀σ^{-1}, …, τ₀σ^{-(e−1)}`. `Z(φ) ⊗_F F̄` is the centralizer of `φ̄` inside `End_{E⊗F̄}(V̄)` (kernels commute with the flat base change `F → F̄`); an element `(f_τ)` of it is determined by `f_{τ₀}`, which commutes with `φ̄^e|V̄^{τ₀}`, and every such `f_{τ₀}` extends uniquely by `f_{τ₀σ^{-i}} = φ̄^i f_{τ₀} φ̄^{-i}`. Hence `Z(φ) ⊗ F̄ ≅` centralizer of `φ̄^e` on `V̄^{τ₀}`. `(V̄^{τ₀}, φ̄^e)` is the base change of `(V, φ^e)` along `τ₀ : E → F̄`, so its centralizer has `F̄`-dimension `dim_E Z(φ^e)`. Compare dimensions using invariance of dimension under base change; the bound follows from `Z(φ^e) ⊆ End_E(V)`. (LV20, §2.1, Lemma 2.1 and proof, p. 9; §2.1, proof of Lemma 2.1, p. 9.) *Needs:* 0.1; 0.2; 0.3; Mathlib `IsGalois.of_fixed_field`; Mathlib `FixedPoints.finrank_eq_card`; Mathlib `Module.finrank_baseChange`; Mathlib `Module.Flat.ker_lTensor_eq`.

**Checks.**

- `E = ℚ_{p²}, F = ℚ_p, φ = σ ⊕ σ` on `E²`: both sides equal 4.
- If `φ^e` is a scalar then `dim_F Z(φ) = d²`.
- If `φ^e` has distinct eigenvalues in `E` then `dim_F Z(φ) ≤ d`.

### 0.5 The unit group of a finite-dimensional algebra as an algebraic group

**Construction.** Let `K` be a field and `A` a finite-dimensional associative `K`-algebra. The functor `R ↦ (A ⊗_K R)^×` on commutative `K`-algebras is represented by the principal open subscheme `GL₁(A) := {a : N(a) ≠ 0}` of the affine space `𝔸(A)`, where `N(a) = det(L_a)` is the determinant of left multiplication; multiplication is polynomial and inversion is regular, so `GL₁(A)` is an affine algebraic group over `K`. It is smooth and connected, of dimension `dim_K A`, its `K`-points are `A^×`, and its formation commutes with field extension and with products of algebras.

- `GL₁(A)`, the principal open `D(det L)` of `𝔸(A)`, with its group law.
- `GL₁(A)(R) = (A ⊗_K R)^×` naturally in `R`.
- `GL₁(A)` is smooth, connected, of dimension `dim_K A`.
- `GL₁(A)_L = GL₁(A ⊗_K L)` for a field extension `L/K`.
- `GL₁(A × B) = GL₁(A) × GL₁(B)`.

*Construction.* An element `a` of `A ⊗ R` is a unit if and only if `L_a` is invertible, if and only if `N(a)` is a unit of `R` (Cramer’s rule gives the inverse as a polynomial in `a` divided by `N(a)`). So the functor is the basic open `D(N)` of the affine space, which is smooth and irreducible of dimension `dim A` (nonempty because `N(1) = 1`); the group law is the restriction of the algebra multiplication. Base change and products are immediate from the description. (LV20, §3.5, proof of Proposition 3.4, p. 20; §6, proof of Lemma 6.2, p. 31.) *Needs:* SchemeAndStackFoundations Layer 0; TauCetiRoadmap ReductiveGroups Layer 3.

**Checks.**

- For `A = M_n(K), GL₁(A) = GL_n` and `N(a) = det(a)^n`.
- For `A = K × K, GL₁(A) = 𝔾_m × 𝔾_m`, of dimension 2.
- For `A = K[ε]/(ε²), GL₁(A) ≅ 𝔾_m × 𝔾_a` via `a+bε ↦ (a,b/a)`, with `a ≠ 0`. It is connected of dimension 2 but not a torus; the unit group of this non-semisimple algebra is not reductive.

### 0.6 Frobenius centralizers over unramified extensions of a `p`-adic field

**Lemma.** Let `K_v/ℚ_p` be finite unramified of degree `f_v, L/K_v` finite unramified of degree `r`, and `σ_L` the arithmetic Frobenius of `L` over `ℚ_p`. Let `V` be an `L`-vector space of dimension `n` and `φ` a `σ_L`-semilinear bijection. Then `Z(φ) ⊆ Z(φ^{f_v})`; the latter is a `K_v`-subalgebra of `End_L(V)` with `dim_{K_v} Z(φ^{f_v}) = dim_L Z(φ^{f_v r}) ≤ n²`; its unit group is the group of `K_v`-points of the `K_v`-group scheme of units of this `K_v`-algebra, a smooth connected affine group of dimension `dim_{K_v} Z(φ^{f_v})`.

*Proof sketch.* `σ_L^{f_v}` generates `Gal(L/K_v)`, which is cyclic of order `r` with fixed field `K_v` (unramified extensions of local fields are Galois with Frobenius generator). `φ^{f_v}` is `σ_L^{f_v}`-semilinear; apply the dimension formula for semilinear centralizers with `e = r`. `Z(φ) ⊆ Z(φ^{f_v})` is the power relation of 0.3. The unit group of a finite-dimensional `K_v`-algebra `A` is represented by the open subscheme of the affine space of `A` where the norm is invertible; it is smooth and connected of dimension `dim A`. (LV20, §6, proof of Lemma 6.2, p. 31.) *Needs:* 0.4; 0.5; TauCetiRoadmap LocalFieldsRamification Layer 2; SchemeAndStackFoundations Layer 0.

**Checks.**

- `K_v = ℚ_p, L = ℚ_{p^r}, V = L` with `φ = σ_L: Z(φ) = ℚ_p` and `Z(φ^{1}) = ℚ_p` has dimension `1 = dim_L Z(φ^r)`.
- The bound `dim ≤ 4d²` for `n = 2d` used in LV20 Lemma 6.2.

### 0.7 The faithful affine permutation action of a prime field

**Definition.** For a prime `q`, define the affine permutation group as the subgroup of `Sym(𝔽_q)` consisting of permutations `x ↦ ax+b` with `a ≠ 0`. This target adds the permutation realization and its evaluation API to the semidirect-product carrier specified in the boundaries. The linear coefficient is recoverable from the action as `g(1)−g(0)`; write it `λ(g)`. The stabilizer of 0 consists exactly of the maps `x ↦ ax`. The action and these formulas also hold for `q = 2`; centre-freeness and the commutator conclusions below require `q ≥ 3`.

- The image of `Aff(q)` in `Equiv.Perm (ZMod q)`: the permutations `x ↦ ax + b` with a a unit.
- `Aff(q) ≃* Aff(q)`, by faithfulness of the action.
- `σ ∈ Aff(q) ↔ ∃ a ≠ 0, ∃ b, ∀ x, σ x = a x + b`; a and `b` are then unique.
- `λ : Aff(q) →* (ZMod q)ˣ`, read off as `σ 1 − σ 0`; it is the projection to the linear factor of `Aff(q)`.
- `λ(x ↦ ax + b) = a`.
- `λ` is surjective.
- `ker λ` is the translation subgroup, normal and isomorphic to `ZMod q`.
- The stabilizer of 0 is the linear subgroup `H_q ≃* (ZMod q)ˣ`, of index `q`; `Aff(q)/H_q ≃ 𝔽_q` as `Aff(q)`-sets.
- `(x ↦ ax + b) ∘ (x ↦ a′x + b′) = (x ↦ aa′x + ab′ + b)`, and `(x ↦ ax + b)^{−1} = (x ↦ a^{−1}x − a^{−1}b)`.
- The commutator of `(a, b)` and (a′, `b′`) is the translation by `b(1 − a′) − b′(1 − a)`; for `q ≥ 3` the derived subgroup is the translation subgroup.
- For `x₁ ≠ x₂` and `y₁ ≠ y₂` in `𝔽_q` there is a unique `g ∈ Aff(q)` with `g(x₁) = y₁` and `g(x₂) = y₂` (sharp two-transitivity).
- `Aff(3) = Sym(𝔽₃)`.

*Construction.* Define `Aff(q)` as the image of the injective homomorphism `𝔽_q^+ ⋊ 𝔽_q^× → Sym(𝔽_q), (b, a) ↦ (x ↦ ax + b)`. `λ` is the projection to `𝔽_q^×`; its kernel is the image of `𝔽_q^+`. The stabilizer of 0 consists of the maps with `b = 0`. (LV20, §2.6, p. 14.) *Needs:* Mathlib `ZMod.card_units_eq_totient`; Mathlib `AffineEquiv`.

**Checks.**

- In `Aff(5), (2,1)(3,4)=(1,4)`, with `(a,b)` acting by `x↦ax+b`.
- The identity is `(1,0)` and `(a,b)⁻¹=(a⁻¹,−a⁻¹b)`.
- The action on `𝔽₃` identifies `Aff(3)` with `Sym(𝔽₃)`, of cardinality 6.
- `Aff(3) ≅ S_3 = Sym(𝔽_3)`.
- `|Aff(5)| = 20` and `Aff(5)` is the Frobenius group `F₂₀`.

### 0.8 Cycle types of elements of `Aff(q)`

**Lemma.** Let `q ≥ 3` be prime and `g = (x ↦ ax + b) ∈ Aff(q)`. If `a ≠ 1`, then `g` has exactly one fixed point and all its other cycles have length `ord(a)`, the order of a in `𝔽_q^×`. If `a = 1` and `b ≠ 0, g` is a `q`-cycle. If `g = 1` all cycles are fixed points. Here cycle type means the full partition, including fixed points. Mathlib’s `Equiv.Perm.cycleType` omits length-one cycles: this convention encodes `(1,4)` as `{4}, (1,2,2)` as `{2,2}`, and the identity as `∅`. In particular the cycle type of `g` in `Sym(𝔽_q)` determines whether `λ(g) = 1`, and when `λ(g) ≠ 1` it determines `ord(λ(g))`.

*Proof sketch.* If `a ≠ 1`, conjugating by the translation moving the unique fixed point `b/(1 − a)` to 0 turns `g` into `x ↦ ax`, whose nonzero orbits are cosets of `⟨a⟩` in `𝔽_q^×`. If `a = 1, b ≠ 0`, the orbit of any `x` is `x + 𝔽_q b = 𝔽_q` since `q` is prime. (LV20, §8.3, p. 42.) *Needs:* 0.7.

**Checks.**

- In `Aff(5), x ↦ 2x + 1` has cycle type `(1, 4)`; `x ↦ 4x` has cycle type `(1, 2, 2)`; `x ↦ x + 1` is a 5-cycle.

### 0.9 `Aff(q)` is centre-free, has trivial centralizer and is self-normalizing in `Sym(𝔽_q)`

**Lemma.** For a prime `q ≥ 3: (a)` the centralizer of `Aff(q)` in `Sym(𝔽_q)` is trivial; in particular `Aff(q)` has trivial centre; `(b)` the normalizer of `Aff(q)` in `Sym(𝔽_q)` is `Aff(q)`. Consequently, for a group `Γ`, two surjections `Γ → Aff(q)` are conjugate under `Sym(𝔽_q)` (as transitive actions on `𝔽_q` with image `Aff(q)`) if and only if they are conjugate under `Aff(q)`, and a surjection `Γ → Aff(q)` has trivial stabilizer under conjugation by `Aff(q)`.

*Proof sketch.* `(a)` A permutation `c` commuting with all translations satisfies `c(x + 1) = c(x) + 1`, so `c` is a translation `x ↦ x + t`; commuting with `x ↦ ax (a ≠ 1)` forces `at = t`, so `t = 0`. `(b)` If `s ∈ Sym(𝔽_q)` normalizes `Aff(q)`, it normalizes the unique Sylow `q`-subgroup `𝔽_q^+` (normal, of index `q − 1` prime to `q`); after composing with a translation `s` fixes 0 and normalizes `⟨x ↦ x+1⟩`, so `s(x + 1) = s(x) + c` for some `c ≠ 0`, whence `s(x) = cx ∈ Aff(q)`. The consequences follow: a `Sym`-conjugacy between two surjections is given by an element normalizing `Aff(q)`; the stabilizer of a surjection `φ` under conjugation is the centralizer of `φ(Γ) = Aff(q)`, which is trivial. (LV20, §8.2, footnote 5, p. 39; §8.2.1, p. 40.) *Needs:* 0.7.

**Checks.**

- `Aff(3) = S_3` is self-normalizing and centre-free.
- The translation subgroup of `Aff(q)` has nontrivial centralizer (itself), so surjectivity is needed.

### 0.10 The commutator-product map on `Aff(q)^{2s}` (LV20 Lemma 2.11)

**Theorem.** Let `q ≥ 3` be prime, `s ≥ 1` and `f : Aff(q)^{2s} → 𝔽_q^+, f(g₁, g₁', …, g_s, g_s') = [g₁, g₁'] ⋯ [g_s, g_s']` (with `[x, y] = xyx⁻¹y⁻¹`). Let `Λ : Aff(q)^{2s} → (𝔽_q^×)^{2s}` apply `λ` componentwise. Then: `(a)` if `f(g) ≠ 0`, then `g` generates `Aff(q)` if and only if the entries of `Λ(g)` generate `𝔽_q^×`, and in that case `g` generates `Aff(q)`; `(b)` the image of `{g : f(g) ≠ 0, g generates Aff(q)}` under `Λ` is exactly the set of `2s`-tuples whose entries generate `𝔽_q^×`; `(c)` every fibre of this restricted map over a point of its image has exactly `q^{2s−1}(q − 1)` elements.

*Proof sketch.* Write `g_i = mk(y_i, b_i), g_i' = mk(y_i', b_i')`; by the commutator formula `f(g) = Σ_i (b_i(1 − y_i') − b_i'(1 − y_i))`, an affine-linear function of `b = (b_i, b_i') ∈ 𝔽_q^{2s}` for fixed `y`. If the `y`'s generate `𝔽_q^×` then some `y_i` or `y_i'` differs from `1 (q ≥ 3)`, so `f` is a nonconstant affine-linear function on the fibre `𝔽_q^{2s}`; exactly `q^{2s} − q^{2s−1}` points have `f ≠ 0`. If `f(g) ≠ 0`, the subgroup `⟨g⟩` contains a nonzero translation, hence all of `𝔽_q^+` (prime order), and `⟨g⟩ = Aff(q)` iff its image `λ(⟨g⟩) = ⟨y⟩` is `𝔽_q^×`. Conversely a generating tuple has generating image under the surjection `λ`. Combine. (LV20, §2.6, Lemma 2.11, p. 14; §2.6, proof of Lemma 2.11, p. 14.) *Needs:* 0.7.

**Checks.**

- `q = 3, s = 1`: the image consists of the 3 pairs in `{±1}²` generating `{±1}`, each fibre has `3·2 = 6` elements, giving the 18 generating pairs of `S_3` (all with nonzero commutator).
- `q = 3, s = 2: 15 · 54 = 810` tuples, giving 135 conjugacy classes.

### 0.11 Counting generating tuples of `ℤ/N`

**Lemma.** For integers `N ≥ 1` and `k ≥ 0`, the number of `k`-tuples `(y₁, …, y_k) ∈ (ℤ/N)^k` whose entries generate `ℤ/N` as a group is `J_k(N) = N^k ∏_{ℓ | N prime} (1 − ℓ^{−k})`, and for `k ≥ 2` one has `J_k(N) ≥ N^k/2`.

*Proof sketch.* A tuple generates `ℤ/N` iff for every prime `ℓ | N` not all entries lie in `ℓℤ/N` (the maximal subgroups of `ℤ/N` are the `ℓℤ/N`). By the Chinese remainder theorem the count is multiplicative in `N`; for `N = ℓ^a` the non-generating tuples are those in `(ℓℤ/ℓ^a)^k`, of which there are `ℓ^{(a−1)k}`, giving `ℓ^{ak}(1 − ℓ^{−k})`. `∏_ℓ (1 − ℓ^{−k}) ≥ ∏_ℓ (1 − ℓ^{−2}) ≥ 1 − Σ_ℓ ℓ^{−2}`. `Σ_{ℓ prime} ℓ^{−2} ≤ 1/4 + Σ_{j≥1} (2j+1)^{−2} < 1/4 + Σ_{j≥1} 1/(4j(j+1)) = 1/2`, since `(2j+1)² > 4j(j+1)`. (LV20, §5, proof of Theorem 5.4, p. 28.) *Needs:* Mathlib `Ideal.quotientInfRingEquivPiQuotient`; Mathlib `ZMod.card_units_eq_totient`.

**Checks.**

- `N = 6, k = 2: J₂(6) = 36 · (3/4) · (8/9) = 24 ≥ 18`.
- `N` prime: `J_k(N) = N^k − 1`.
- Empty tuples generate the trivial group but not `ℤ/2`; the respective counts are `1` and `0`.

### 0.12 Isotropic subgroups for a perfect pairing on a finite abelian group

Unlike Tau Ceti’s `FiniteBilinearModule`, this target does not assume a symmetric pairing; its application is alternating.

**Lemma.** Let `A` be a finite abelian group and `⟨·,·⟩ : A × A → ℚ/ℤ` a biadditive pairing that is perfect in the sense that `a ↦ ⟨·, a⟩` is a bijection from `A` to its character module `Hom(A, ℚ/ℤ)`. If `B ≤` A satisfies `⟨B, B⟩ = 0` then `|B|² ≤ |A|`. No symmetry of the pairing is assumed. (A pairing with values in `ℤ/N ⊂ ℚ/ℤ`, or in a cyclic group `μ_N^∨ ≅ ℤ/N` after a choice of generator, is a special case.).

*Proof sketch.* `B^⊥ := {a : ⟨b, a⟩ = 0 for all b ∈ B}` contains `B` by isotropy. The composite `A → Hom(A, ℚ/ℤ) → Hom(B, ℚ/ℤ)` is surjective: the first map is bijective and restriction of `ℚ/ℤ`-valued characters along the injection `B ↪ A` is surjective. Its kernel is `B^⊥`, so `|B^⊥| = |A| / |Hom(B, ℚ/ℤ)|`; and `|Hom(B, ℚ/ℤ)| = |B|` because `ℚ/ℤ`-valued characters of the finite group `B` are the same as `ℂ`-valued ones (`t ↦ exp(2πit)` identifies `ℚ/ℤ` with the roots of unity in `ℂ^×`) and there are `|B|` of those. Hence `|B| ≤ |B^⊥| = |A|/|B|`. (LV20, §5, proof of Theorem 5.4, p. 28.) *Needs:* Mathlib `CharacterModule`; Mathlib `CharacterModule.dual_surjective_of_injective`; Mathlib `AddChar.card_eq`.

**Checks.**

- `A = (ℤ/N)²` with the determinant pairing: a cyclic subgroup of order `N` is isotropic and `|B|² = |A|`.
- The symmetric case agrees with Tau Ceti's `IsNondegenerate.card_orthogonalQuotient_mul_card_sq`.

### 0.13 Minimal subrepresentations of a representation with an invariant form up to similitude

**Lemma.** Let `G` be a group, `k` a field, `V` a finite-dimensional `k`-linear representation of `G` and `B` a nondegenerate bilinear form on `V` that is symmetric or alternating, with `B`(gx, gy) `= χ(g)B(x, y)` for a character `χ : G → k^×`. If `V` is not irreducible and `W ⊆ V` is a nonzero subrepresentation of minimal dimension, then `dim W ≤ dim V / 2`.

*Proof sketch.* `W^⊥` is a subrepresentation because `G` preserves `B` up to scalars, and so is `W ∩ W^⊥`. By minimality `W ∩ W^⊥` is 0 or `W`. If `W ⊆ W^⊥` then `dim W ≤ dim V − dim W`. If `W ∩ W^⊥ = 0` then `W^⊥` is a nonzero subrepresentation of dimension `dim V − dim W` (`V ≠ W` since `V` is reducible), so by minimality `dim W ≤ dim W^⊥ = dim V − dim W`. (LV20, §6, proof of Lemma 6.1, p. 32.) *Needs:* Mathlib `LinearMap.BilinForm.finrank_orthogonal`.

**Checks.**

- `V = V₁ ⊕ V₂` orthogonal with `dim V₁ = 1, dim V₂ = 3`: the minimal `W` has `dim 1 ≤ 2`.
- The Tate module of an abelian variety with the Weil pairing (`χ` the cyclotomic character).

### 0.14 Symplectic transvections

**Definition.** Let `(V, ω)` be a finite-dimensional symplectic space over any field `k` (`ω` nondegenerate alternating, written `⟨·,·⟩`). For `v ∈ V` and `r ∈ k, T_v^r : V → V` is `x ↦ x + r⟨v, x⟩v`, and `T_v := T_v^1`. It is the Mathlib transvection with linear form `r⟨v, ·⟩` and vector `v` (the form vanishes on `v`). It is the coordinate-free form, valued in `TauCeti.BilinForm.isometryGroup ω`, of the pinned `TauCeti.GLSymplecticFin.symplecticTransvection`: if `dim V = 2m` and `ω` has Gram matrix `JFin m k` in a basis, the coordinate isomorphism `V ≅ (Fin (m + m) → k)` carries `T_v^r` to `symplecticTransvection v r` with the same parameter, and the second to fifth facts below are that declaration's formula and laws in coordinates.

- `T_v^r ∈ Sp(V, ω)` (as an element of `TauCeti.BilinForm.isometryGroup ω`).
- `T_v^r x = x + r⟨v, x⟩ v`.
- `T_v^r T_v^s = T_v^{r+s}`; `T_v^0 = 1`; `(T_v^r)⁻¹ = T_v^{−r}`.
- `T_{cv}^r = T_v^{c² r}`.
- `g T_v^r g⁻¹ = T_{gv}^r` for `g ∈ Sp(V, ω)`.
- `T_v^r` is unipotent: `(T_v^r − 1)² = 0`.
- For `v ≠ 0` and `r ≠ 0` the fixed space of `T_v^r` is `v^⊥`, of codimension 1, and the image of `T_v^r − 1` is `k·v`.
- A unipotent element of `Sp(V, ω)` whose fixed space has codimension 1 equals `T_v^r` for some `v ≠ 0, r ≠ 0`.
- `T_v^r = LinearMap.transvection (r • ω v) v`.
- On `(k², det)` the transvections `T_e^r, T_f^r` are the elementary matrices of `SL(2, k)`.
- `T_v^r` preserves `ω: ω(T_v^r x, T_v^r y) = ω(x, y)`.
- `(T_v^r − 1)² = 0`.

*Construction.* Define `T_v^r := LinearMap.transvection (r·⟨v, ·⟩) v`; since `⟨v, v⟩ = 0` it is invertible with inverse `T_v^{−r}`. Check `⟨T_v^r x, T_v^r y⟩ = ⟨x, y⟩` using bilinearity and `⟨v, v⟩ = 0`. (LV20, §2.7, (2.4), p. 15.) *Needs:* Mathlib `LinearMap.transvection`; Tau Ceti `TauCeti.BilinForm.isometryGroup`; Mathlib `LinearEquiv.transvection`.

**Checks.**

- For `ω(e,f)=1, T_e^2(f)=f+2e` and `T_e^2(e)=e`.
- `T_0^r=id` and `T_v^0=id`.
- As a linear map, `T_v^r` equals `LinearMap.transvection (r • ω(v,·)) v`; its inverse is `T_v^(−r)`.
- In the basis `(e, f)` of `k²` with `⟨e, f⟩ = 1, T_e^r = [[1, r], [0, 1]]` and `T_f^r = [[1, 0], [−r, 1]]`.
- `T_0^r = id`.

### 0.15 Finite-index, normality and connectedness properties of subgroup closures

Compared with the closure and image API of ArithmeticGaloisRepresentations §7.6, this target adds finite-index invariance, normality and connected generation.

**Theorem.** Let `G` be an affine algebraic group over an algebraically closed field `k` and `Γ ⊆ G(k)` a subgroup, with reduced Zariski closure `Γ̄`. `(i)` If `Γ′ ⊆ Γ` has finite index then `Γ̄′` has finite index in `Γ̄` and their identity components agree. (ii) If `Γ′` is normal in `Γ` then `Γ̄′` is normal in `Γ̄`; more generally every element of `G(k)` normalizing `Γ′` normalizes `Γ̄′`. (iii) The closure of a subgroup generated by closed connected subgroups through the identity is connected.

*Proof sketch.* `(i): Γ` is a finite union of cosets of `Γ′`, so `Γ̄` is the finite union of translates of `Γ̄′`; the connected component of the identity is therefore contained in `Γ̄′`. (ii): conjugation by an element of `Γ` preserves the closure of `Γ′`, and the normalizer of a closed subgroup is closed, so it contains `Γ̄`. (iii): finite products of connected subgroups through the identity are connected, their union is connected, and its closure is connected. These arguments use the supplied closure as an algebraic subgroup; multiplication is not justified by identifying the Zariski topology on `(G×G)(k)` with the point-set product topology. (Mil-iAG, Proposition 1.14, p. 21; Lemma 1.26, p. 24; Definition 1.34, p. 25; Proposition 1.59, p. 33; Corollary 5.22, p. 86.) *Needs:* ArithmeticGaloisRepresentations §7.6; TauCetiRoadmap ReductiveGroups Layer 3.

### 0.16 The symplectic Lie algebra in characteristic zero

**Theorem.** Let `k` be a field of characteristic zero and `(V, ω)` a symplectic space of dimension `2n ≥ 2`. `(i) 𝔰𝔭(V, ω)` (Mathlib `skewAdjointLieSubalgebra ω`, isomorphic to `LieAlgebra.Symplectic.sp` after a choice of symplectic basis) is a simple Lie algebra of dimension `n(2n + 1)`. (ii) If `k` is algebraically closed, every Lie algebra automorphism of `𝔰𝔭(V, ω)` is `Ad(h)` for some `h ∈ Sp(V, ω)(k)`, and `h` is unique up to sign. (iii) The adjoint representation identifies `Sp(V, ω)/{±1}` with the identity component of the automorphism group scheme of `𝔰𝔭(V, ω)`.

*Proof sketch.* After a symplectic basis, `𝔰𝔭(V, ω)` is the split simple Lie algebra of type `C_n` (for `n = 1` it is `𝔰𝔩₂`); simplicity follows from the root decomposition: every nonzero ideal contains a root vector, hence all root vectors, since the root system is irreducible. An automorphism of a split semisimple Lie algebra is the product of an inner automorphism and a diagram automorphism; the Dynkin diagram of type `C_n` has no nontrivial automorphisms, so every automorphism is inner, `Ad(g)` for `g` in the adjoint group `PSp(V)(k) = Sp(V)(k)/{±1}` (`k` algebraically closed). (Mil-LAG, Example `(C_n)`, pp. 94–95; Automorphisms of split semisimple Lie algebras, p. 100; Mil-iAG, Corollary 22.120, p. 418; forms of `Sp_{2n}`, p. 482.) *Needs:* TauCetiRoadmap ReductiveGroups Layer 2; TauCetiRoadmap ReductiveGroups Layer 7; Mathlib `LieAlgebra.IsSimple`; Mathlib `LieAlgebra.Symplectic.sp`.

### 0.17 Centre and geometric normal subgroups of the symplectic group

This target specializes the reductive-group structure theory to geometric closed normal subgroups of `Sp`; it does not concern arbitrary normal subgroups of the abstract group of `k`-points.

**Theorem.** Let `k` be algebraically closed of characteristic zero and `(V, ω)` a symplectic space of dimension `2n ≥ 2`. The centre of `Sp(V, ω)` is `{±1}`, and every proper Zariski-closed normal subgroup of `Sp(V, ω)` is contained in `{±1}`.

*Proof sketch.* An element commuting with all transvections `T_v` preserves every line kv, so it is a scalar `c` with `c²=1`. For a closed normal subgroup `N, Lie(N)` is an ideal of the simple Lie algebra `𝔰𝔭(V)`. If `Lie(N)=𝔰𝔭(V)`, equality of Lie algebras in characteristic zero and connectedness give `N°=Sp(V)`. Otherwise `Lie(N)=0`, hence `N` is finite; a finite normal subgroup of a connected group is central. (LV20, §8.5, p. 46; Mil-iAG, 5.58, p. 95; Proposition 12.13, p. 187; almost-simple groups, p. 418.) *Needs:* 0.14; 0.16; TauCetiRoadmap ReductiveGroups Layers 6–7.

### 0.18 Transporters and dimensions of orbit closures

**Theorem.** Let `G` be a finite-type algebraic group over a field `k` acting on a variety `X`, and let `x ∈ X(k)`. Write `Z_x` for the closure of the geometric image of `g ↦ g·x` after base change to an algebraic closure, and `G_x` for the scheme-theoretic stabilizer. `(i)` Then `dim Z_x = dim G − dim G_x ≤ dim G`. `(ii)` For closed subvarieties `Y, Z ⊆ X`, the functor assigning to a `k`-algebra `R` the elements `g ∈ G(R)` with `g·Y_R ⊆ Z_R` is represented by a closed subscheme of `G`. `(iii)` The closure of a finite union of geometric orbits has dimension at most `dim G`; for a subgroup `Γ ⊆ G(k)`, the closure of `Γ·x` has dimension at most `dim H`, where `H` is the Zariski closure of `Γ` in `G`.

*Proof sketch.* In the smooth affine case use the orbit map, stabilizer fibres and reduced locally closed orbit of ReductiveGroups §§3A.1–3A.2. The additional dimension formula follows from the fibre-dimension theorem: every nonempty geometric fibre of the action evaluated at `x` is a translate of the scheme-theoretic stabilizer. This argument also applies to finite-type groups without smoothness or affineness assumptions and computes the dimension of the image closure directly. The transporter is the functor of `g` carrying `Y_R` into `Z_R` as subschemes for every `k`-algebra `R`; Milne's representability argument makes it a closed subscheme. For `(iii)`, apply the finite-union dimension comparison of ReductiveGroups §3A.3 and the image-dimension bound to `H → X`. Over a nonclosed field all orbit dimensions are geometric; neither rational-point density nor descent of a geometric orbit is assumed. (Mil-iAG, Proposition 1.58, p. 32; (9.40), p. 148 and its fibre-dimension input A.99.) *Needs:* TauCetiRoadmap ReductiveGroups §§3A.1–3A.3; SchemeAndStackFoundations Layer 0.

**Checks.**

- For `GL₂` on `𝔸²`, the stabilizer of `(1,0)` consists of matrices `[[1,b],[0,d]]` with `d ≠ 0`, of dimension 2; the nonzero orbit closure has dimension `4−2=2`. The stabilizer of zero has dimension 4 and its orbit has dimension `4−4=0`. The union of both orbits has dimension `max(2,0)=2`, not the ambient group dimension 4.
- For translation by an elliptic curve on itself, the stabilizer is trivial and the image dimension is `1−0=1`; affineness is not required. In characteristic `p`, the translation action of `α_p` on `𝔸¹` has a zero-dimensional image at zero and trivial stabilizer, giving `0−0=0` even though its scheme-theoretic image is nonreduced.
- Over `𝔽₂`, the translation transporter from `Y = V(t²+t)` into itself is `V(a²+a) ⊆ 𝔾_a`. Both elements of `𝔽₂` satisfy the equation, but for a root `α` of `a²+a+1` in `𝔽₄` one has `α²+α=1`, so testing only rational points would incorrectly give all of `𝔾_a`.
- The identity group fixes every point, giving `0−0=0`; an empty union of orbits has dimension `−∞`. For `Γ=𝔾_a(𝔽₂)` acting by translations, its closure is the two-point subgroup `V(a²+a)`, and both its orbit closure and its group closure have dimension 0, whereas the full geometric `𝔾_a` orbit has dimension 1.

### 0.19 The Zariski closure of the powers of a transvection

**Lemma.** Let `(V, ω)` be symplectic over a field `k` of characteristic zero and `v ∈ V` nonzero. The Zariski closure in `Sp(V)` of the cyclic group `{T_v^n : n ∈ ℤ}` is the one-parameter unipotent subgroup `U_v = {T_v^r : r ∈ k}`, the image of the closed immersion `𝔾_a → Sp(V), r ↦ T_v^r`. More generally the Zariski closure of `{T_v^{nr₀} : n ∈ ℤ}` is `U_v` for every `r₀ ≠ 0`.

*Proof sketch.* `r ↦ T_v^r` is a homomorphism `𝔾_a → Sp(V)` and a closed immersion (its coordinate functions include `r·`(a linear form) with nonzero coefficient). The image of `ℤ r₀` is an infinite subset of `𝔾_a(k) = k` because char `k = 0`; an infinite subset of the affine line is Zariski dense. The Zariski closure of the image equals the image of the closure under a closed immersion. (LV20, §2.7, proof of Lemma 2.13, p. 15.) *Needs:* 0.14; 0.15; TauCetiRoadmap ReductiveGroups Layer 3.

**Checks.**

- `V = k², v = e`: the closure of `{[[1, n], [0, 1]]}` is the upper unipotent subgroup.
- In characteristic `p` the closure of `ℤ` is finite; the hypothesis char `k = 0` is needed.

### 0.20 Two transvections with nonzero pairing (LV20 Lemma 2.13)

**Lemma.** Let `(V, ω)` be symplectic over a field `k` of characteristic zero and `v₁, v₂ ∈ V` linearly independent with `⟨v₁, v₂⟩ ≠ 0`. The Zariski closure of the subgroup generated by `T_{v₁}` and `T_{v₂}` contains `T_v^r` for every `v ∈ span(v₁, v₂)` and every `r ∈ k`; in fact it contains the subgroup `Sp(P) × 1` of `Sp(V)` for `P = span(v₁, v₂)`, acting trivially on `P^⊥`.

*Proof sketch.* `P = span(v₁, v₂)` is a nondegenerate plane, `V = P ⊕ P^⊥`, and `T_{v₁}, T_{v₂}` act trivially on `P^⊥`. The closure contains `U_{v₁}` and `U_{v₂}` (Zariski closure of transvection powers). In the basis `(v₁, v₂/⟨v₁,v₂⟩)` of `P, U_{v₁}` and `U_{v₂}` are the upper and lower elementary unipotent subgroups of `SL(P) = Sp(P)`; every element of `SL(2, k)` is a product of elementary transvections, so the closure contains `SL(P) × 1`. For `v ∈ P, T_v^r` restricted to `P` lies in `Sp(P)` and is the identity on `P^⊥`. (LV20, §2.7, Lemma 2.13, p. 15.) *Needs:* 0.15; 0.17; 0.19; Mathlib `Matrix.SL2.transvection_induction`; TauCetiRoadmap ReductiveGroups Layer 3.

**Checks.**

- `V = k², v₁ = e, v₂ = f`: the closure of `⟨[[1,1],[0,1]], [[1,0],[−1,1]]⟩` (a finite-index subgroup of `SL₂(ℤ)`) is `SL₂`.
- If `⟨v₁, v₂⟩ = 0` the two transvections commute and the closure is two-dimensional unipotent.

### 0.21 Transvections along a connected intersection graph (LV20 Lemma 2.14)

**Lemma.** Let `(V, ω)` be symplectic over a field `k` of characteristic zero and `S ⊆ V` any set of vectors. Form the graph on `S` with an edge between `v, v'` when `⟨v, v'⟩ ≠ 0`. If this graph is connected then the Zariski closure of the subgroup generated by `{T_v : v ∈ S}` contains `T_w` for every `w` in the span of `S`. If moreover `S` spans `V`, the closure is `Sp(V)`.

*Proof sketch.* For each `w ∈ span(S)`, choose a finite support for `w` and finitely many
paths in the connected graph joining its support vertices. Their union is a finite connected
subset of `S`; the zero vector needs no support since `T_0 = 1`. It suffices to prove the
claim for finite connected sets. For a singleton `{v}`, the powers of `T_v` are Zariski dense
in its one-parameter transvection subgroup when `v ≠ 0`, and `T_0 = 1`. Induct on `|S|`: remove a vertex `v` whose deletion leaves `S₀` connected (a leaf of a spanning tree); by induction the closure `G` contains `T_w` for all `w ∈ W = span(S₀)`. For `w ∈ W` with `⟨w, v⟩ ≠ 0`, 0.20 applied to `T_w, T_v` (both in `G`) gives `T_x ∈ G` for `x = w + v`, and `T_{cx}` for all `c`. The set `{w ∈ W : ⟨w, v⟩ ≠ 0}` is a nonempty Zariski-open subset of `W` (nonempty since `v` has a neighbour in `S₀`), so `{T_{w+v}}` is dense in `{T_{w+v} : w ∈ W}` and the closedness of `G` gives all `T_x` for `x ∈ W +` kv. If `S` spans `V`, the transvections generate `Sp(V)` as an abstract group, so the closure is `Sp(V)`. (LV20, §2.7, Lemma 2.14, p. 15.) *Needs:* 0.15; 0.17; 0.20; TauCetiRoadmap ReductiveGroups Layer 3; TauCetiRoadmap ReductiveGroups Layer 7.

**Checks.**

- A symplectic basis `e₁, f₁, e₂, f₂` has two connected components: its transvections
  generate a subgroup of `Sp₂ × Sp₂`, of dimension 6 rather than `dim Sp₄ = 10`.
  Adding `e₁ + e₂` connects the graph through pairings 1 with both `f₁` and `f₂`.
- In `ℚ²` with `ω(e,f)=1`, the infinite set `{e} ∪ {f+ne : n∈ℤ}` is connected
  since every `ω(e,f+ne)=1`, and spans since it contains `e,f`; its closure is `Sp₂`.
- For `S={0}`, its span is zero and its sole transvection is `T_0=1`; for `S={e}`,
  `T_(ce)(x)=x+c²·ω(e,x)·e`, so the one-parameter
  closure contains every required transvection even though the span is degenerate.
- For a chain of vanishing cycles with nonzero adjacent pairings, the closure contains all transvections centred in span `S`. If `S` spans the ambient nondegenerate `V`, the closure is `Sp(V)`; without that spanning condition, span `S` can be degenerate and no embedded `Sp`(span `S`) is asserted.

### 0.22 Two-factor Goursat dichotomy for simple Lie algebras

**Lemma.** Let `k` be a field and `s,t` nonabelian simple `k`-Lie algebras. If `h ≤ s × t` projects surjectively to both factors, either `h = s × t` or `h` is the graph of a `k`-Lie equivalence `s ≃ t`.

*Proof sketch.* The kernels of the two restricted projections induce ideals `I = {x | (x,0) ∈ h}` in `s` and `J = {y | (0,y) ∈ h}` in `t`: lift any element of a factor to `h` before taking the bracket. Simplicity makes `I` and `J` either zero or the whole factor. If either is whole, surjectivity shows both are whole and `h` is the product. Otherwise both projections are bijective; compose one inverse with the other to obtain the equivalence and graph description. (LV20, §2.7, discussion and Lemma 2.12, p. 14.)

**Checks.**

- The diagonal in `sl₂(k) × sl₂(k)` is the graph case.
- The product has both kernel ideals nonzero.
- Nonabelian simplicity is essential: an abelian diagonal falls outside the product-ideal argument of the next target.

### 0.23 Ideals in a finite product of nonabelian simple Lie algebras

**Lemma.** If `(sᵢ)ᵢ∈I` is a finite family of nonabelian simple `k`-Lie algebras, every ideal in `∏ᵢ sᵢ` is the product of a subset of the factors.

*Proof sketch.* For `x` in the ideal and `xᵢ ≠ 0`, bracket `x` with vectors supported in coordinate `i`. Since the centre of a nonabelian simple Lie algebra is zero, one such bracket is nonzero. These brackets lie in the intersection of the ideal with the `i`-th factor, which is an ideal there and hence the whole factor. Subtract all the resulting coordinate vectors from `x`; finiteness proves that the original ideal is precisely the sum/product of its nonzero coordinate factors. (LV20, §2.7, discussion and Lemma 2.12, p. 14.)

**Checks.**

- There is no diagonal ideal in `s × s` when `s` is nonabelian simple.
- Zero and the whole product correspond to the empty and full subsets.

### 0.24 Goursat's lemma for simple Lie algebras (Ribet)

**Lemma.** Let `𝔤₁, …, 𝔤_N` be nonabelian simple Lie algebras over a field `k` and `𝔥 ⊆ 𝔤₁ × ⋯ × 𝔤_N` a Lie subalgebra whose projection to `𝔤_i × 𝔤_j` is surjective for every pair `i < j` (and to each `𝔤_i` when `N = 1`). Then `𝔥 = 𝔤₁ × ⋯ × 𝔤_N`.

*Proof sketch.* Induct on the number of factors. The projection to the first `n−1` factors is the whole product by the induction hypothesis. Apply the general kernel/quotient Goursat construction to `h ≤ (∏ᵢ<n sᵢ) × sₙ`. Its kernel in the first product is an ideal, hence a product of factors by 0.23. If the last projection kernel is all of `sₙ, h` is the product. Otherwise the quotient of the first product is simple and isomorphic to `sₙ`, hence exactly one surviving factor; the corresponding pairwise projection is a graph, contradicting pairwise surjectivity. (LV20, §2.7, before Lemma 2.12, p. 14.) *Needs:* 0.22; 0.23; Mathlib `LieAlgebra.IsSimple`.

**Checks.**

- `𝔤 × 𝔤` with the diagonal: not surjective onto the pair, and indeed a proper subalgebra.
- `N = 3` with `𝔥 = {(x, y, x)}`: fails the hypothesis for the pair `(1, 3)`.
- If one-dimensional abelian Lie algebras were admitted as simple, `{(x,y,z) : x+y+z=0} ⊂ k³` would surject onto every pair while remaining proper. Mathlib’s `LieAlgebra.IsSimple` excludes abelian algebras.

### 0.25 A closed subgroup of `Sp(V) × Sp(V)` with surjective projections and an unbalanced unipotent pair

**Lemma.** Let `k` be an algebraically closed field of characteristic zero, `(V, ω)` symplectic of dimension `≥ 2` and `G ⊆ Sp(V) × Sp(V)` a Zariski-closed subgroup whose projections `π₁, π₂` to both factors are surjective. If some `g ∈ G` has `π₁(g), π₂(g)` unipotent with fixed spaces of different dimensions, then `Lie(G) = 𝔰𝔭(V) × 𝔰𝔭(V)` and `G = Sp(V) × Sp(V)`.

*Proof sketch.* `Lie(G) ⊆ 𝔰𝔭(V) × 𝔰𝔭(V)` projects onto both factors (surjective homomorphisms of smooth groups in characteristic zero are surjective on Lie algebras). By Goursat for the simple Lie algebra `𝔰𝔭(V)`, either `Lie(G)` is the whole product (then `G° = Sp(V)²` since `Sp(V)` is connected, so `G = Sp(V)²`), or `Lie(G)` is the graph of an automorphism `θ` of `𝔰𝔭(V)`. In the second case `θ = Ad(h)` for some `h ∈ Sp(V)(k)` (automorphisms of `𝔰𝔭(V)` over an algebraically closed field are inner), and `G°` is the graph `{(x, hxh^{-1})}` (connected subgroups are determined by their Lie algebras in characteristic zero). Every `(a, b) ∈ G` normalizes `G°`, so `a⁻¹h⁻¹bh` centralizes `Sp(V)` and `b = ±hah⁻¹` (centre `{±1}`). Apply this to `g: π₂(g) = ±hπ₁(g)h⁻¹`; a unipotent element is not the negative of a unipotent element in characteristic zero, so `π₂(g) = hπ₁(g)h⁻¹` has a fixed space of the same dimension — a contradiction. (LV20, §2.7, Lemma 2.12, p. 14–15.) *Needs:* 0.15; 0.16; 0.17; 0.22; 0.24; Tau Ceti `TauCeti.Symplectic.geometricallyConnectedCommHopfAlgProperty_coordinateHopfAlgebra`; Tau Ceti `LinearMap.GeneralLinearGroup.IsUnipotent`; Mathlib `LieAlgebra.Symplectic.sp`; TauCetiRoadmap ReductiveGroups Layer 3; TauCetiRoadmap ReductiveGroups Layer 2; TauCetiRoadmap ReductiveGroups Layer 6; TauCetiRoadmap ReductiveGroups Layer 7; Tau Ceti `Derivation.tensorProductLieEquiv`, `TauCeti.HopfIdeal.eq_of_le_of_finrank_quotientLie_le`.

**Checks.**

- The diagonal subgroup satisfies the projection hypothesis but has no unbalanced pair.
- For `V = k²` with `g = (u, 1), u` a nontrivial transvection, the lemma gives `SL₂ × SL₂`.

### 0.26 Zariski-closed subgroups of `Sp(V)^N` (LV20 Lemma 2.12)

**Theorem.** Let `k` be a field of characteristic zero, `(V, ω)` a symplectic space of dimension `≥ 2` and `G ⊆ Sp(V)^N` a Zariski-closed subgroup such that `(i)` each projection `π_i : G → Sp(V)` is surjective and (ii) for all `i ≠ j` there is `g ∈ G` with `π_i(g), π_j(g)` unipotent with fixed spaces of different dimensions. Then `G = Sp(V)^N`.

*Proof sketch.* Base change to an algebraic closure `k̄`: the hypotheses persist (surjectivity and closedness are geometric; the elements `g` are `k`-points) and `G = Sp(V)^N` can be checked over `k̄`. For each pair `i < j` apply 0.25 to the image of `G` in `Sp(V) × Sp(V)` (closed, as the image of a homomorphism of algebraic groups): Lie of that image is `𝔰𝔭(V)²`. Hence `Lie(G) ⊆ 𝔰𝔭(V)^N` surjects onto every pair of factors; by 0.24 `Lie(G) = 𝔰𝔭(V)^N`. `G°` is a connected closed subgroup of the connected group `Sp(V)^N` with the same Lie algebra, hence `G° = Sp(V)^N` and `G = Sp(V)^N`. (LV20, §2.7, Lemma 2.12, p. 14–15.) *Needs:* 0.15; 0.16; 0.24; 0.25; TauCetiRoadmap ReductiveGroups Layer 3; TauCetiRoadmap ReductiveGroups Layer 2.

**Checks.**

- `N = 1`: the statement reduces to hypothesis `(i)`.
- The variant in LV20 Lemma 4.3: `SL₂ = Sp₂`, and an element `(1, …, u, …, 1)` with `u` a nontrivial unipotent gives the unbalanced pairs.

### Examples

- For `E = ℚ_{p²}` with Frobenius `σ` and `φ = σ ⊕ σ` on `E²`, `Z(φ) = M₂(ℚ_p)`, of `ℚ_p`-dimension `4 = dim_E Z(φ²)`.
- In `Aff(5)`, `(x ↦ 2x + 1) ∘ (x ↦ 3x + 4) = (x ↦ x + 4)`; `Aff(3) = Sym(𝔽₃)` has order `6`, and
  `x ↦ 2x + 1` in `Aff(5)` has one fixed point (`x = 4`) and one `4`-cycle, since `2` has order `4` in `𝔽₅^×`.
- `J_2(6) = 36·(1 − 1/4)(1 − 1/9) = 24` generating pairs of `ℤ/6`, and `J_k(N) ≥ N^k/2` because
  `∏_ℓ (1 − ℓ^{−2}) = 6/π² > 1/2`.
- For `ω(e, f) = 1`, `T_e²(f) = f + 2e` and `T_e²(e) = e`; `T_{ce}^r = T_e^{c²r}`.

### Dependencies

SchemeAndStackFoundations Layer 0; TauCetiRoadmap ReductiveGroups Layer 3; TauCetiRoadmap LocalFieldsRamification Layer 2; ArithmeticGaloisRepresentations §7.6; TauCetiRoadmap ReductiveGroups Layer 2; TauCetiRoadmap ReductiveGroups Layer 7; TauCetiRoadmap ReductiveGroups Layer 6; Mathlib and Tau Ceti as listed under each target.
## Layer LV.1: Galois representations, friendly places and Hodge weights

The global input is Faltings's finiteness lemma: given the ramification set, the dimension and the
weight, there are only finitely many semisimple `p`-adic representations that are pure with integral
Frobenius polynomials. The local input is purity of Hodge weights at a friendly place: a de Rham
character that is pure of weight `w` has its Hodge–Tate exponents constrained by the largest
CM-or-totally-real subfield of `K`, and at a place inert in the CM quadratic extension this forces the
exponent `w/2`. Taking determinants turns this into the statement that the average Hodge weight of a
pure representation is `w/2`, and finite induction adds these averages over the places above `v` with
their local degrees; the integer-indexed filtration is kept throughout, because truncating at zero
would break the determinant and twist identities. The layer ends with the properties of `H¹` of an
abelian variety that Layers LV.4 and LV.7 use.

### 1.1 A finite Frobenius test set

This target extends FaltingsFinitenessAndIsogenyTheorems §R28.5.2 from semisimple isomorphism
to equality of traces without a semisimplicity assumption. ArithmeticGaloisRepresentations
§1.7'`s` semisimplification preserves traces and ramification, so the supplied criterion also
proves this extension; the direct image-algebra proof below fixes the test-set uniformity.

**Theorem.** Let `K` be a number field, `T` a finite set of finite places, `p` a prime and `d ≥ 1`. There is a finite set `T′` disjoint from `T` such that, for any two continuous representations `ρ₁, ρ₂ : G_K → GL_d(ℚ_p)` unramified outside `T`, equality of their traces on arithmetic Frobenius at every `v ∈ T′` implies equality of their traces on every `g ∈ G_K`. If the two representations are semisimple, they are isomorphic. Frobenius traces are independent of the chosen lift because inertia acts trivially.

*Proof sketch.* Hermite–Minkowski makes the set of Galois extensions of `K` of degree at most `p^{2d²}`, unramified outside `T`, finite. For each such extension and each conjugacy class choose a Frobenius place outside `T` by Chebotarev. Their union is `T′`. Choose stable `ℤ_p`-lattices for the two representations, possible because their images are compact. Let `M` be the `ℤ_p`-span of the image of `ρ₁ × ρ₂` in `M_d(ℤ_p) × M_d(ℤ_p)`. It is a finite free algebra of rank at most `2d²`. The finite image in `(M/pM)^×` has order at most `p^{2d²}`, and its corresponding extension is unramified outside `T`. Every element of that image is conjugate to a chosen Frobenius image. Take all `G_K`-conjugates of the chosen Frobenius lifts, not just one lift per conjugacy class. The trace difference vanishes on them by conjugation invariance, and their classes span `M/pM` because group images span `M`. Nakayama shows that these lifts span `M`. The trace difference therefore vanishes on `M` and on every Galois element. Apply the semisimple trace criterion for the final assertion. (Del85, Théorème 3.1 and proof, printed p. 40, PDF p. 17; Fal83, §6, proof of Satz 5, printed pp. 362–363.) *Needs:* ArithmeticGaloisRepresentations §§1.6, 1.8; ArithmeticGaloisDuality §R02.3.1; TauCetiRoadmap Chebotarev Layer 10; compact-image stable lattices from ArithmeticGaloisRepresentations; Mathlib `Submodule.le_of_le_smul_of_le_jacobson`.

**Checks.**

- For `d = 1`, equal test traces determine continuous characters themselves, since each trace is its value.
- Without semisimplicity, a nontrivial unipotent extension and the split trivial representation have equal traces; the conclusion is equality of characters, not isomorphism.
- No place in `T` is tested, and enlarging `T` still permits a new finite test set; places above `p` may belong to `T`.

### 1.2 Faltings's finiteness lemma (LV20 Lemma 2.3)

**Theorem.** Let `K` be a number field, `T` a finite set of finite places of `K, p` a prime and `w, d ≥ 0` integers. Up to isomorphism there are only finitely many semisimple continuous representations `ρ : G_K → GL_d(ℚ_p)` that are unramified outside `T`, pure of weight `w` outside `T` and have integral geometric-Frobenius polynomials outside `T`. (Lawrence and Venkatesh state the lemma with 'unramified outside `S'` for a set `S` not containing the places above `p`, while applying it to `p`-adic cohomology; the correct and intended hypothesis allows `T` to contain the places above `p`.)

*Proof sketch.* If `d = 0` there is only the zero representation. For the remaining proof assume `d ≥ 1`, as required by the Frobenius test-set lemma. Let `T'` be a Frobenius test set for `(K, T, p, d)`. For `v ∈ T'` the characteristic polynomial of `ρ(Frob_v^geom)` is one of the finitely many integer Weil polynomials of degree `d` and weight `w` for `q = q_v`; it determines the characteristic polynomial, hence the trace, of `ρ(Frob_v) = ρ(Frob_v^geom)^{-1}`. So the tuple (tr `ρ(Frob_v)`)`_{v∈T'}` takes finitely many values, and representations with the same tuple are isomorphic by the supplied trace criterion and the Frobenius test set of this layer. (LV20, §2.3, Lemma 2.3, p. 9.) *Needs:* FaltingsFinitenessAndIsogenyTheorems §R28.5.1 (finiteness of Weil polynomials); 1.1; ArithmeticGaloisRepresentations §1.8; WeightsInEtaleCohomology Layer R34.1; DeligneWeightsAndPurity §§0.1–0.2.

**Checks.**

- `d = 1, w = 0, T = ∅` over `ℚ`: only the trivial character (finite order characters unramified everywhere).
- Integrality is necessary: over `ℚ(i)`, with `p=5`, the quotient of the two split 5-adic CM characters and all its powers are pure of weight zero with the same fixed ramification set. At a prime generated by `3+2i` their Frobenius values include `(3+2i)/(3−2i)=(5+12i)/13`, of absolute value 1 but nonintegral. The powers give infinitely many distinct rank-one representations.

### 1.3 CM or totally real fields via complex conjugations

**Lemma.** Fix an algebraic closure `ℚ̄` and let `C ⊆ Gal(ℚ̄/ℚ)` be the set of complex conjugations (the automorphisms `ι⁻¹ ∘ conj ∘ ι` for embeddings `ι : ℚ̄ → ℂ`). A number field `F ⊆ ℚ̄` is totally real or CM if and only if `c₁c₂` fixes `F` pointwise for all `c₁, c₂ ∈ C`. In that case there is an automorphism `s_F` of `F` with `s_F² = 1` and `c ∘ τ = τ ∘ s_F` for every `c ∈ C` and every embedding `τ : F → ℚ̄`; `s_F = 1` iff `F` is totally real, and `s_F` is the complex conjugation of `F` when `F` is CM.

*Proof sketch.* If `F` is CM, every complex embedding `φ` satisfies `φ ∘ complexConj = conj ∘ φ`; translating through `ι` gives `c ∘ τ = τ ∘ s_F` for all `c ∈ C` and `τ`, hence `c₁c₂τ = τ`. If `F` is totally real, every `c ∈ C` fixes every `τ(F)`. Conversely the hypothesis is conjugation invariant, so `c₁c₂ ∘ τ = τ` for every `τ`, i.e. `c ∘ τ` is independent of `c ∈ C`. Taking `τ` the inclusion and `c' = gcg⁻¹` with `g ∈ Gal(ℚ̄/F)` shows `c(F)` is fixed by `Gal(ℚ̄/F)`, so `c(F) = F` and `s_F := c|_F` is an automorphism with `c ∘ τ = τ ∘ s_F` for all `τ`. If `s_F = 1` all embeddings are real; otherwise `F^{s_F}` is totally real, `[F : F^{s_F}] = 2` and no embedding of `F` is real, so `F` is CM (Milne, Proposition 1.4 `(b) ⇒ (a)`). (Mil-CM, Chapter `I`, Proposition 1.4 and Remark 1.6, p. 10; Chapter `I`, Remark 1.6, p. 10.) *Needs:* Mathlib `NumberField.IsCMField`; Mathlib `NumberField.IsCMField.complexEmbedding_complexConj`; Mathlib `NumberField.maximalRealSubfield`.

**Checks.**

- `ℚ(i)` is CM with `s =` conjugation; `ℚ(√2)` is totally real; `ℚ(2^{1/3})` is neither, and indeed two complex conjugations act differently on its conjugate fields.

### 1.4 The largest CM-or-totally-real subfield of a number field

**Definition.** Let `K ⊆ ℚ̄` be a number field, `H ⊆ Gal(ℚ̄/ℚ)` the closed subgroup topologically generated by `{c₁c₂ : c₁, c₂ ∈ C}` and `H⁺` the closed subgroup generated by `C`. Put `E_K := K ∩ ℚ̄^H` and use `E_K⁺ := NumberField.maximalRealSubfield K`, identified with `K ∩ ℚ̄^{H⁺}`. Then `E_K⁺` is the maximal totally real subfield of `K, E_K` is the largest subfield of `K` that is totally real or CM, `[E_K : E_K⁺] ≤ 2`, and `E_K` is CM if and only if `K` has a CM subfield (in which case `E_K` is the maximal CM subfield of LV20 Definition 2.7 and `E_K⁺` its maximal totally real subfield).

- `E_K` as an IntermediateField `ℚ K`.
- A subfield `F ≤ K` satisfies `F ≤ E_K` iff `F` is totally real or CM.
- IsCMField `E_K ↔ K` has a CM subfield `↔ E_K ≠ E_K⁺`.
- `[E_K : E_K⁺] ∈ {1, 2}`.
- For a field isomorphism `σ : K ≃ K', σ(E_K) = E_{K'}`.
- Two embeddings `τ, τ' : K → ℚ̄` agree on `E_K` iff `τ' = hτ` for some `h` in the closure `H`.
- `E_{ℚ(ζ_n)} = ℚ(ζ_n)` for `n ≥ 3`; `E_{ℚ(2^{1/3})} = ℚ`.

*Construction.* A subfield `F ⊆ K` is fixed by `H` iff it is totally real or CM (1.3), so `E_K` is the largest such subfield; similarly `F` is fixed by `H⁺` iff it is totally real. `H` has index at most 2 in `H⁺` (every `c ∈ C` lies in `cH` for a fixed `c`), so `[E_K : E_K⁺] ≤ 2`. If `K` contains a CM field `F` then `F ⊆ E_K` is not totally real, so `E_K ≠ E_K⁺` and `E_K` is CM; conversely `E_K` CM gives a CM subfield. (Mil-CM, Chapter `I`, Remark 1.7, pp. 10–11; Chapter `I`, Corollary 1.5, p. 10.) *Needs:* 1.3; Mathlib `InfiniteGalois.fixedField_fixingSubgroup`; Mathlib `InfiniteGalois.fixingSubgroup_fixedField`; Mathlib `NumberField.maximalRealSubfield`.

**Checks.**

- For every CM number field `K, E_K=K`; in particular this applies to `ℚ(i,√2)`.
- For every totally real number field `K, E_K=K` and `E_K⁺=K`.
- If `[K:ℚ]=3` and `K` is not totally real, `E_K=ℚ`; this distinguishes `ℚ`(real cube root of 2) from a totally real cubic field.
- `K = ℚ(ζ_n), n ≥ 3: E_K = K`.
- `K = ℚ(2^{1/3}): E_K = E_K⁺ = ℚ`.
- `E_{ℚ(i,√2)}=ℚ(i,√2)` and `E⁺=ℚ(√2)`.

### 1.5 Friendly places (LV20 Definition 2.7)

**Definition.** Let `K` be a number field and `v` a finite place of `K`. If `K` has a CM subfield, `v` is friendly when it is unramified over `ℚ` and lies above a place of `E_K⁺` that is inert in the CM field `E_K`. If `K` has no CM subfield, `v` is friendly when it is unramified over `ℚ`.

- The predicate on HeightOneSpectrum `(𝓞 K)`.
- A friendly place is unramified over `ℚ`.
- If `K` has no CM subfield, IsFriendly `v ↔ v` is unramified over `ℚ`.
- IsFriendly `v ↔ v` unramified over `ℚ ∧` (`E_K` CM `→ ∃ δ` in the decomposition group at `v` with `δ` acting on `E_K` as its complex conjugation).
- If `Frob_℘ ∈ Gal(K'/ℚ)` (`K'` Galois over `ℚ` containing `K`) restricts to the nontrivial automorphism of `E_K` over `E_K⁺`, then the place of `K` below `℘` is friendly when unramified over `ℚ`.
- Friendliness is preserved by isomorphisms of number fields.
- Over `ℚ` every prime is friendly; over `ℚ(i)` exactly the primes above `p ≡ 3 mod 4`.

*Construction.* Define IsFriendly `v` by cases on whether `E_K` is CM, using the largest CM subfield and the decomposition behaviour of the place of `E_K⁺` below `v`. Equivalently, in group-theoretic terms: for an embedding `ι_p : ℚ̄ → ℚ̄_p` inducing `v` on `K` and its decomposition group `D ⊆ Gal(ℚ̄/ℚ), v` is friendly iff `v` is unramified over `ℚ` and, when `E_K` is CM, some `δ ∈ D` satisfies `δ ∘ τ = τ ∘ s_{E_K}` on `E_K` for the embedding `τ =` inclusion. (LV20, §2.4, Definition 2.7, p. 12.) *Needs:* 1.4; Mathlib `IsArithFrobAt`.

**Checks.**

- For `K=ℚ(i)`, the place above 3 is friendly, while either place above 5 is not.
- Every unramified finite place of a number field with no CM subfield is friendly.
- The ramified place above 2 of `ℚ(i)` is not friendly.
- `K = ℚ`: every prime is friendly.
- `K = ℚ(i): v` is friendly iff it lies above `p ≡ 3 mod 4`.
- `K = ℚ(2^{1/3})`: every place unramified over `ℚ` is friendly.

### 1.6 Functions on embeddings with constant conjugate sum factor through the largest CM subfield (Artin–Weil)

**Lemma.** Let `K ⊆ ℚ̄` be a number field, `w ∈ ℤ` and `m : Hom(K, ℚ̄) → ℤ` with `m(c ∘ τ) + m(τ) = w` for all `τ` and all complex conjugations `c ∈ C`. Then `m(τ)` depends only on `τ|_{E_K}`. If `K` has no CM subfield then `m(τ) = w/2` for all `τ`; in particular `w` is even.

*Proof sketch.* For `c₁, c₂ ∈ C, m(c₁c₂τ) = w − m(c₂τ) = m(τ)`; so `m` is invariant under the subgroup generated by the `c₁c₂`, and, being locally constant for the (continuous) action on the finite set `Hom(K, ℚ̄)`, under its closure `H`. By the infinite Galois correspondence, two embeddings that agree on `E_K = K ∩ ℚ̄^H` differ by an element of `H`; hence `m` factors through restriction to `E_K`. If `K` has no CM subfield then `E_K` is totally real, so `c ∘ τ` and `τ` agree on `E_K`; hence `m(cτ) = m(τ)` and `2m(τ) = w`. (Mil-CM, Chapter `I`, Infinity types, proof of Proposition 4.9, pp. 37–38; Chapter `I`, Infinity types, proof of Proposition 4.9, p. 38; LV20, §2.4, before the proof of Lemma 2.8, p. 12.) *Needs:* 1.4; Mathlib `InfiniteGalois.fixedField_fixingSubgroup`.

**Checks.**

- `K = ℚ(i), m(id) = 1, m(conj) = 0, w = 1`: the infinity type of the CM elliptic curve with multiplication by `ℤ[i]`.
- `K = ℚ: m ≡ w/2`.

### 1.7 The local Artin map on units is onto inertia

**Lemma.** Let `F` be a finite extension of `ℚ_p` and `Art_F : F^× → G_F^ab` the local Artin map. Then `Art_F` restricts to an isomorphism of the unit group `𝒪_F^×` onto the inertia subgroup `I(F^ab/F)` of `G_F^ab`, compatibly with the filtrations by higher unit groups and upper ramification groups. Consequently a continuous character `ψ : G_F → ℚ_p^×` has finite image on inertia if and only if `ψ ∘ Art_F` is trivial on an open subgroup of `𝒪_F^×`.

*Proof sketch.* Local reciprocity identifies `F^ab ∩ F^un` with the fixed field of `Art_F(𝒪_F^×)` and makes `Art_F` a continuous homomorphism with dense image whose restriction to `𝒪_F^×` is injective with closed image; the image of `𝒪_F^×` is therefore the inertia group of `F^ab/F`. The consequence follows because `ψ` factors through `G_F^ab`, and on the inertia quotient the unit restriction is an isomorphism, and a continuous homomorphism from a compact group has finite image exactly when its kernel is open. (Mil-CFT, Chapter `I`, Theorem 1.1 and §1.11, pp. 20–24.) *Needs:* TauCetiRoadmap ClassFieldTheory Layer 7.

### 1.8 Continuous Galois characters as idele class characters

**Lemma.** Let `K` be a number field. There is a unique continuous homomorphism `Art_K : 𝔸_K^× → G_K^ab`, trivial on `K^×` and on the identity component at infinity, whose composite with restriction to every finite abelian `L/K` is the global Artin map of `L/K` and whose restriction to `K_v^×` is the local Artin map at every place `v`. Hence for a continuous character `η : G_K → ℚ_p^×` unramified outside a finite set `T` of finite places, `η ∘ Art_K` is a continuous character of `𝔸_K^×/K^×`; at a finite place `℘ ∉ T` it is unramified with value `η(Frob_℘)` (arithmetic Frobenius) on a uniformizer, at a place above `p` it is `η|_{G_{K_℘}} ∘ Art_{K_℘}`, and it is trivial on the identity component at the archimedean places.

*Proof sketch.* Take the inverse limit of the finite-level global Artin maps over the finite abelian extensions of `K`; compatibility in towers makes them a projective system, continuity holds at finite level, and local–global compatibility passes to the limit. For `η`, factor through `G_K^ab` and compose; the description at `℘ ∉ T` is the arithmetic Frobenius normalization of the finite-level maps. (Mil-CFT, Chapter `V`, Proposition 5.2 and Theorem 5.3, pp. 178–179.) *Needs:* TauCetiRoadmap ClassFieldTheory Layer 11; TauCetiRoadmap ClassFieldTheory Layer 7.

### 1.9 At a friendly place a place-constant function with the conjugation relation takes the value `w/2`

**Lemma.** Let `K ⊆ ℚ̄` be a number field, `p` a prime, `ι_p : ℚ̄ → ℚ̄_p` an embedding, and for each `τ ∈ Hom(K, ℚ̄)` let `v(τ)` be the place of `K` above `p` induced by `ι_p ∘ τ`. Let `m : Hom(K, ℚ̄) → ℤ` satisfy `m(c∘τ) + m(τ) = w` for all `c ∈ C` and `τ`, and assume `m(τ)` depends only on `v(τ)`. Then for every friendly place `v` above `p, m(τ) = w/2` whenever `v(τ) = v`.

*Proof sketch.* If `K` has no CM subfield, 1.6 gives `m ≡ w/2`. Otherwise fix `τ₀` with `v(τ₀) = v`. Friendliness gives `δ` in the decomposition group of `ι_p` with `δ ∘ τ₀ = τ₀ ∘ s_{E_K}` on `E_K`; then `v(δ ∘ τ₀) = v`. For any `c ∈ C, c ∘ τ₀ = τ₀ ∘ s_{E_K}` on `E_K` (1.3), so `δ ∘ τ₀` and `c ∘ τ₀` agree on `E_K` and `m(δτ₀) = m(cτ₀)` by 1.6. Place-constancy gives `m(δτ₀) = m(τ₀)`; hence `m(τ₀) = m(cτ₀) = w − m(τ₀)`. (LV20, §2.4, proof of Lemma 2.8, pp. 12–13.) *Needs:* 1.3; 1.4; 1.5; 1.6.

**Checks.**

- `K = ℚ(i), p ≡ 3 mod 4`: the unique place above `p` is friendly and the conclusion is `m ≡ w/2` on both embeddings.
- `K = ℚ(i), p ≡ 1 mod 4`: the two places above `p` may carry exponents `(1, 0)` — the CM elliptic curve — so friendliness is necessary.
- If `K` has no CM subfield, 1.6 makes `m` constant with value `w/2`; the local Artin-map statement 1.7 is not used in this factorization.

### 1.10 Global purity forces the conjugation relation on Hodge–Tate exponents

**Lemma.** Let `K` be a number field, `p` a prime, `ι_p : ℚ̄ → ℚ̄_p` an embedding, and `η : G_K → ℚ_p^×` a continuous character that is unramified outside a finite set `T` of finite places containing those above `p`, pure of weight `w` outside `T`, and de Rham at every place `v' | p` with filtration jump `k_{v'}`. For `τ ∈ Hom(K, ℚ̄)` put `m(τ) := k_{v(τ)}`. Then `m(c ∘ τ) + m(τ) = w` for every complex conjugation `c ∈ C` and every `τ`.

*Proof sketch.* By class field theory `η ∘ Art_K` is a continuous character of the idele class group, trivial on principal ideles, whose component at `℘ ∉ T` is unramified with `η(Art_℘(ϖ_℘)) = η(Frob_℘)`. By local algebraicity there is an open subgroup `U ⊆ ∏_{v'|p} 𝒪_{v'}^×` on which the `p`-component equals `x ↦ ∏_{v'|p} N_{K_{v'}/ℚ_p}(x_{v'})^{k_{v'}} = ∏_τ ι_p(τ(x))^{m(τ)}` for `x ∈ K`. Let `Λ ⊆ K^×` be the subgroup of totally positive `α` with `α ∈ U` and `α` a unit in the kernel of `η_℘` at every `℘ ∈ T` above no p. Reciprocity gives `∏_τ τ(α)^{m(τ)} = ∏_{℘∉T} η(Frob_℘)^{−v_℘(α)}` for `α ∈ Λ`, an algebraic number. At a place of residue characteristic `ℓ≠p`, the local units have a pro-`ℓ` subgroup of finite index, whose continuous image in `ℚ_p^×` is finite; thus those local kernels are open. The intersection of `Λ` with the global units consequently has finite index in the unit group, whereas `Λ` need not have finite index in `K^×`. For the weight comparison choose a positive rational integer `n > 1` congruent to 1 modulo sufficiently high powers at `T`; such `n` exists by the Chinese remainder theorem and lies in the subgroup used in this argument. Purity `(|ι(η(Frob_℘))| = q_℘^{−w/2})` gives `|ι_∞(∏_τ τ(α)^{m(τ)})| = |N_{K/ℚ}(α)|^{w/2}` for every embedding `ι_∞ : ℚ̄ → ℂ`, i.e. `Σ_τ (m(τ) − w/2) log|ι_∞τ(α)| = 0`. Grouping `τ` by the archimedean place of `ι_∞ ∘ τ` gives `Σ_u a_u log|α|_u = 0` for all `α ∈ Λ`, with `a_u` the sum of `m(τ) − w/2` over the embeddings inducing `u`. The vectors `(log|α|_u)_u, α ∈ Λ`, span `ℝ^{places}: Λ` contains a subgroup of the units, whose `log` vectors span the trace-zero hyperplane by Dirichlet's unit theorem, and an integer `n > 1` whose `log` vector is not in that hyperplane. So every `a_u = 0`. For a complex place `u` the two embeddings are `τ` and `c_ι ∘ τ` with `c_ι = ι_∞⁻¹ ∘ conj ∘ ι_∞`, giving `m(τ) + m(c_ι τ) = w`; every `c ∈ C` is of the form `c_ι`. For a real place `c_ι ∘ τ = τ` and `a_u = 0` reads `2m(τ) = w`. (LV20, §2.4, proof of Lemma 2.8, p. 12.) *Needs:* 1.7; 1.8; PadicHodgeTheory §§3.2–3.4; WeightsInEtaleCohomology Layer R34.1; Mathlib `NumberField.Units.dirichletUnitTheorem.unitLattice_span_eq_top`; Mathlib `NumberField.Units.logEmbedding`; Mathlib `Set.unit`; TauCetiRoadmap ClassFieldTheory Layer 11; TauCetiRoadmap ClassFieldTheory Layer 7.

**Checks.**

- `η = χ_cyc^{−1}` over any `K: m ≡ 1` and `w = 2`.
- `K = ℚ(i), p ≡ 1 mod 4` split as `v₁v₂`: the two `ℚ_p`-valued characters cut out by the `ℤ[i]`-action on `H¹` of `y² = x³ − x` have exponents `(1, 0)` and `(0, 1)` at `(v₁, v₂)`; the relation `m(τ) + m(cτ) = 1` holds, and the value `w/2` is not attained at the non-friendly places.

### 1.11 Pure characters at friendly places (LV20 Lemma 2.8, stated on units)

**Theorem.** Let `v` be a friendly place of the number field `K` above `p` and `η : G_K → ℚ_p^×` a continuous character, unramified outside a finite set, pure of weight `w` outside that set, and de Rham at every place above p. Then `w` is even, the filtration jump of `D_dR(η|_{G_{K_v}})` is `w/2`, and `η ∘ Art_{K_v}` agrees with `N_{K_v/ℚ_p}^{w/2}` on an open subgroup of `𝒪_{K_v}^×`. (Lawrence and Venkatesh state `η²|_{K_v^×} = χ·Norm^w` on all of `K_v^×`; on a uniformizer this fails already for `η = χ_cyc^{−1}` over `ℚ`, and only the restriction to units, which is what Lawrence and Venkatesh use, is asserted here.)

*Proof sketch.* Enlarge the ramification set to contain the places above `p`; the conjugation relation holds for `m(τ) = k_{v(τ)}`. `m` is place-constant by construction, so 1.9 gives `k_v = w/2`; since `k_v ∈ ℤ, w` is even. Local algebraicity at `v` gives the statement on units. (LV20, §2.4, Lemma 2.8, p. 12; §2.4, after Lemma 2.8, p. 12.) *Needs:* 1.9; 1.10; PadicHodgeTheory §§3.2–3.4.

**Checks.**

- `K = ℚ: η = χ_cyc^{−w/2}·`(finite order on inertia).
- For `η = χ_cyc^{−1}` over `ℚ: η∘Art(p) = 1` while `p² ≠ 1`, so the identity cannot hold on uniformizers.

### 1.12 The weight of a filtration (LV20 (2.2))

**Definition and comparison.** Over any field `k`, a finite filtration `F` on `D` is a decreasing
integer-indexed filtration of a vector space with explicit integer bounds `lo, hi`: the step is
all of `D` at indices at most `lo` and zero at indices at least `hi`. Unlike the supplied `p`-adic
filtered Frobenius modules, it needs neither a valuation, Frobenius nor a characteristic-zero
hypothesis. For finite-dimensional `D`, define the Hodge degree `t_H(D)` by the finite sum
`Σ_(lo ≤ j < hi) j·(dim F^j − dim F^(j+1))`. For nonzero `D`, define
the mean weight as that degree divided by `dim D`. The degree is an integer and the mean weight
is rational.
In the `p`-adic setting, forget the finite bounds to identify this filtration with the filtration
of the supplied period module; its degree is `FilteredPhiNModule.tH` and its mean weight is
the mean Hodge weight of PadicHodgeTheory §3.2. Prove these comparison equalities, preserving every
negative jump. When `F⁰D = D`, this is LV20'`s` nonnegative-index sum.

- The mean weight, with the preceding dictionary to the supplier.
- `weight_F(D) · dim D = Σ_j j dim gr^j D`.
- `t_H(det D) = t_H(D)`, so the jump of `det D` is `dim D · weight_F(D)`.
- `weight_F(D ⊕ D') = (dim D weight_F(D) + dim D' weight_F(D'))/(dim D + dim D')`.
- For `F'/F` finite and `D` an `F'`-filtered space viewed over `F, t_H` over `F` is `[F':F]` times `t_H` over `F'`, so the weight is unchanged.
- `t_H` is additive on strict short exact sequences.
- For the supplied twist `F^i(D[n]) = F^(i+n)(D)`, the mean weight of a nonzero `D[n]` is `weight(D) − n`.
- For `F′^i = F^(i−n)`, the mean weight is `weight(F′) = weight(F) + n`.
- A two-step filtration with `dim F¹ = a` on a nonzero space of dimension `n` has weight `a/n`.
- Identical filtration steps have the same Hodge degree, independently of the bounds.
- Reindexing by `F′^i = F^(i−n)` adds `n·dim D` to the degree.
- Over any field, a filtration on `k²` with `F⁰ = k²`, `F¹` a line and `F² = 0` has mean weight `1/2`.
- A line with its unique jump at `−1` has Hodge degree and mean weight `−1`, regardless of its chosen finite bounds.

*Construction.* Use the finite-sum definitions on submodules over an arbitrary field and build their comparisons and arithmetic adapters to the supplied mean weight and Hodge number (PadicHodgeTheory §§3.2–3.4, Brinon–Conrad Definition 8.1.1). (LV20, §2.5, (2.2), p. 13; BC09, Definition 8.1.1, p. 102.) *Needs:* PadicHodgeTheory §§3.2–3.4.

**Checks.**

- A two-dimensional filtration with jumps 0 and 1 has weight 1/2.
- A one-dimensional `ℚ`-vector space with its only filtration jump at 0 has filtration weight 0.
- A one-dimensional filtration with jump `−1` has weight `−1`; after direct sum with a line of jump 1 the degree and weight are 0.
- `H¹_dR` of an abelian variety of positive dimension `g` with the Hodge filtration has weight 1/2. The zero abelian variety has `H¹_dR=0`, with no defined mean weight.
- `D_dR(ℚ_p(−1))`: weight 1.
- Twisting a jump-zero line by the supplied `[1]` gives jump and mean weight `−1`; reindexing by `i↦i−1` gives `+1`.

### 1.13 Hodge weight of a pure representation at a friendly place (LV20 Lemma 2.9)

**Theorem.** Let `K` be a number field, `v` a friendly place above `p`, and `V` a continuous representation of `G_K` on a nonzero finite-dimensional `ℚ_p`-vector space that is unramified outside a finite set, pure of weight `w` outside it, and de Rham (for instance crystalline) at every place above p. Then the weight of the Hodge filtration on `D_dR(V|_{G_{K_v}})` equals `w/2`.

*Proof sketch.* `det V` is a continuous character, pure of weight `w·dim V` (the product of the Frobenius eigenvalues) and de Rham above p. `D_dR(det V) = det D_dR(V)` as filtered spaces, so its jump is `t_H(D_dR(V))`. The friendly-place theorem for `det V` gives `t_H(D_dR(V|_{K_v})) = w·dim V/2`. (LV20, §2.5, Lemma 2.9 and proof, p. 13.) *Needs:* 1.11; 1.12; PadicHodgeTheory §§3.2–3.4; WeightsInEtaleCohomology Layer R34.1.

**Checks.**

- `V = H¹_et(A_{K̄}, ℚ_p)` for an abelian variety of positive dimension with good reduction above `p`: weight 1/2, matching `dim F¹ = g`.
- The zero abelian variety gives `V=0` and is excluded by the nonzero hypothesis.
- A line `ℚ_p(−1)` has pure weight 2 and mean Hodge weight 1 at every friendly place.

### 1.14 `D_dR` of an induced representation at a place

This combines the supplied local induction comparison with the global Mackey decomposition over every place above `v`, including the degree factors in the Hodge degree.

**Lemma.** Let `L/K` be a finite extension of number fields, `v` a place of `K` above `p`, and `ρ` a continuous representation of `G_L` on a finite-dimensional `ℚ_p`-space that is de Rham at every place `u` of `L` above `v`. Then `Ind_{G_L}^{G_K} ρ` restricted to `G_{K_v}` is de Rham and `D_dR,K_v(Ind ρ|_{G_{K_v}}) ≅ ⊕_{u|v} D_dR,L_u(ρ|_{G_{L_u}})` as filtered `K_v`-vector spaces (each summand viewed over `K_v` by restriction of scalars).

*Proof sketch.* The double cosets `G_{K_v}`\`G_K/G_L` correspond to the places `u | v`, and Mackey's formula gives `Res_{G_{K_v}} Ind_{G_L}^{G_K} ρ ≅ ⊕_{u|v} Ind_{G_{L_u}}^{G_{K_v}} Res_{G_{L_u}} ρ` (the decomposition is algebraic and compatible with the topologies since all indices are finite). For a finite extension `F'/F` of `p`-adic fields, `D_dR,F(Ind_{G_{F'}}^{G_F} W) = (Ind W ⊗ B_dR)^{G_F} = (W ⊗ B_dR)^{G_{F'}} = D_dR,F'(W)`, compatibly with filtrations (Shapiro for invariants, PadicHodgeTheory §§3.2–3.4). (LV20, §2.5, proof of Lemma 2.10, p. 14.) *Needs:* PadicHodgeTheory §§3.2–3.4; ArithmeticGaloisRepresentations §§1.3, 1.12; Tau Ceti `Rep.mackeyDecomposition`.

**Checks.**

- `L = K`: the formula is trivial.
- `ρ` trivial and `L/K` unramified of degree `r` at `v` inert: `D_dR(Ind 1) = L_u` with the trivial filtration, of `K_v`-dimension `r`.

### 1.15 Hodge weights summed over places above a friendly place (LV20 Lemma 2.10)

**Theorem.** Let `L/K` be a finite extension of number fields, `v` a friendly place of `K` above `p`, and `ρ : G_L → GL_n(ℚ_p)`, with `n > 0`, continuous, finitely ramified, pure of weight `w` outside a finite set and de Rham at every place of `L` above p. Let `a_u(ρ)` be the weight of the Hodge filtration of `D_dR(ρ|_{G_{L_u}})`. Then `Σ_{u|v} [L_u : K_v]·a_u(ρ) = [L : K]·w/2`.

*Proof sketch.* `V = Ind_{G_L}^{G_K} ρ` is continuous, finitely ramified, de Rham above `p` and pure of weight `w` outside a finite set (the Frobenius eigenvalues of an induced representation at an unramified place are roots of those of `ρ` at the places above it, with the same normalized absolute values). The Hodge-weight theorem for `V` at `v` gives weight `w/2` for `D_dR(V|_{K_v})`. By 1.14, `D_dR(V|_{K_v}) = ⊕_{u|v} D_dR,L_u(ρ)` with `K_v`-dimensions `[L_u:K_v]·n` and `t_H = [L_u:K_v]·n·a_u(ρ)`; compare with `dim V = [L:K]·n`. (LV20, §2.5, Lemma 2.10, p. 13–14.) *Needs:* 1.13; 1.14; WeightsInEtaleCohomology Layer R34.1; ArithmeticGaloisRepresentations §§1.3, 1.12.

**Checks.**

- `L = K`: Lemma 2.9.
- `K = ℚ, p` unramified in `L: Σ_{u|p} f_u a_u = [L:ℚ] w/2`, the form used in LV20 Lemma 4.4.

### 1.16 The Galois representation on `H¹` of an abelian variety

**Theorem.** Let `A` be an abelian variety over a number field `L` with good reduction outside a finite set `S_A` of finite places, `p` a prime and `ρ_A = H¹_et(A_{L̄}, ℚ_p)` (the `ℚ_p`-dual of `V_p(A)`), of dimension `2 dim A`. Then: `(a) ρ_A` is unramified outside `S_A ∪ {u | p}`; `(b)` for `u ∉ S_A ∪ {u | p}` the characteristic polynomial of `ρ_A(Frob_u^geom)` is the characteristic polynomial of the `q_u`-Frobenius endomorphism of the reduction `A_u`, which lies in `ℤ[X]` and has all complex roots of absolute value `q_u^{1/2}`; so `ρ_A` is pure of weight 1 with integral Frobenius polynomials outside `S_A ∪ {u | p}`; `(c) ρ_A` is crystalline at every `u | p` with `u ∉ S_A`; `(d)` a polarization of `A` induces a perfect alternating `G_L`-equivariant pairing `ρ_A × ρ_A → ℚ_p(−1)`.

*Proof sketch.* `(a)` Néron–Ogg–Shafarevich for `u ∤ p`; `(b)` the good-reduction Frobenius polynomial of the Tate module and the Weil bound for abelian varieties over finite fields, dualized; `(c)` good reduction implies crystalline Tate modules; `(d)` the Weil pairing of the polarization on Tate modules, dualized. (LV20, §6, proof of Proposition 5.3, p. 29–30; §6, proof of Lemma 6.1, p. 32.) *Needs:* NeronModelsAndSemistableAbelianVarieties §5.1; ArithmeticGaloisRepresentations §§6.1–6.3; WeightsInEtaleCohomology Layer R34.2; DeligneWeightsAndPurity §1.4; PadicHodgeTheory §8.3; AbelianSchemesAndArithmeticModuli §§A3.7, A5.7; AbelianSchemesAndArithmeticModuli §§A4.4, A5.7.

**Checks.**

- An elliptic curve with good reduction at `u: X² − a_u X + q_u` with `|a_u| ≤ 2√q_u`.
- The pairing in `(d)` for the Legendre curve is the cup product on `H¹`.

### Examples

- Over `K = ℚ(i)` the place above `3` is friendly, the places above `5` are not (`5` splits), and the
  place above `2` is excluded by ramification.
- For a cubic field that is not totally real, the largest CM-or-totally-real subfield is `ℚ`.
- `D_dR(ℚ_p(1))` has its jump at `−1`, so `t_H = −1`; the direct sum of lines with jumps `−1` and `+1` has
  `t_H = 0`, which a positive-jump truncation would get wrong.
- A pure representation of weight one at a friendly place has mean Hodge weight `1/2`; the
  `p`-adic cyclotomic character `χ_cyc^{−1}` over `ℚ` is pure of weight `2` and has jump `1 = 2/2`.

### Dependencies

ArithmeticGaloisDuality §R02.3.1; WeightsInEtaleCohomology Layer R34.1; DeligneWeightsAndPurity §§0.1–0.2; TauCetiRoadmap ClassFieldTheory Layer 7; TauCetiRoadmap ClassFieldTheory Layer 11; PadicHodgeTheory §§3.2–3.4; ArithmeticGaloisRepresentations §§1.3, 1.12; NeronModelsAndSemistableAbelianVarieties §5.1; ArithmeticGaloisRepresentations §§6.1–6.3; WeightsInEtaleCohomology Layer R34.2; DeligneWeightsAndPurity §1.4; PadicHodgeTheory §8.3; AbelianSchemesAndArithmeticModuli §§A3.7, A5.7; AbelianSchemesAndArithmeticModuli §§A4.4, A5.7; Mathlib and Tau Ceti as listed under each target.

## Layer LV.2: Abelian-by-finite families and Gauss–Manin transport

An abelian-by-finite family is a polarized abelian scheme over a finite étale cover of the base;
pushing its de Rham cohomology forward gives a module of rank `2d` over the finite étale algebra
`ℰ = π_*𝒪_{𝒴'}`, with a Hodge subbundle, a perfect pairing and the Gauss–Manin connection. Over a
ring of `S`-integers the integral model must keep the Hodge terms locally free and the polarization
degree invertible. On a `p`-adic residue disk the connection has a unique normalized formal solution
whose coefficients have factorial denominators; this converges on the disk when `K_v/ℚ_p` is unramified
and `p > 2`, and its complex image converges near the same base point, so one formal solution gives
both transports. `p`-adic transport identifies the cohomology, the étale algebra and the pairing at all
points of the disk while the Hodge filtration moves, and it intertwines the crystalline Frobenius of the
fibres.

### 2.1 Abelian-by-finite families (LV20 Definition 5.1)

**Definition.** Let `B` be a scheme and `Y` a `B`-scheme. An abelian-by-finite family over `Y` is a pair of morphisms `X →f Y' →π Y` together with a polarization `λ` of `f`, where `π` is finite étale and (`f : X → Y'`, zero section, `λ`) is a polarized abelian scheme of constant relative dimension `d`. The composite `π ∘ f` is smooth and proper of relative dimension `d`. For a point `y` of `Y, E_y := Γ(π^{-1}(y), 𝒪)` is a finite étale `κ(y)`-algebra and the fibre `X_y = (π∘f)^{-1}(y)` is naturally an `E_y`-scheme. A polarized abelian scheme over `Y` is the case `π = id`.

- The structure `(Y', π, X, f, e, λ)` over a `B`-scheme `Y`.
- The relative dimension `d` of `f`.
- The composite `π ∘ f : X → Y`, smooth and proper of relative dimension `d`.
- Pullback along `Y₁ → Y` and along `B₁ → B`, with base change of `π, f` and `λ`; compatible with composition and identity.
- `E_y = Γ(π^{-1}(y), 𝒪)`, a finite étale `κ(y)`-algebra whose factors are the residue fields of the points of `Y'` over `y`.
- The fibre `X_y` as an `E_y`-scheme; over each point `y'` of `π^{-1}(y)` it is the polarized abelian variety `X_{y'}` over `κ(y')`.
- A polarized abelian scheme over `Y` is an abelian-by-finite family with `π = id`.
- The total space as a smooth proper `Y`-scheme, forgetting the factorization.

*Construction.* Bundle the data (`Y', π, X, f`, zero section, `λ`) with the finite-étale and abelian-scheme predicates. The composite is smooth and proper as a composite of smooth proper morphisms. (LV20, §5, Definition 5.1, p. 25.) *Needs:* AbelianSchemesAndArithmeticModuli §§A0.1, A1.1; AbelianSchemesAndArithmeticModuli §A2.5; Mathlib `AlgebraicGeometry.IsFinite`; Mathlib `AlgebraicGeometry.Etale`; Mathlib `AlgebraicGeometry.IsProper`; Mathlib `AlgebraicGeometry.Smooth`.

**Checks.**

- For `π=id_Y`, the construction associated to a polarized abelian scheme has fibre algebra `κ(y)`.
- For `Y′=Y⊔Y` and two dimension-`d` abelian schemes, the fibre algebra is `κ(y)×κ(y)`, and the total fibre is their disjoint union, not their product.
- Pulling back along `id_Y` gives an isomorphic abelian-by-finite family, preserving its polarization and factorization.
- The polarized abelian scheme `X → Y` with `π = id`.
- The Legendre variant `X → ℙ¹∖{0, μ_m, ∞} → ℙ¹∖{0,1,∞}` of LV20 §4.2.
- The Kodaira–Parshin family `X_q → Y'_q → Y` (Layer LV.8).

### 2.1a Integral Gauss–Manin connection

**Construction.** For a number field `K`, its ring `𝒪_S` of `S`-integers, a smooth separated finite-type `𝒪_S`-scheme `B` and an abelian scheme `f : A → B`, construct the integral Gauss–Manin connection on the locally free bundle `H¹_dR(A/B)`. It is an integrable `𝒪_S`-connection, natural for homomorphisms and pullback along every morphism between such smooth bases, and compatible with arbitrary base change of `𝒪_S`. Its generic fibre is the connection of AbelianSchemesAndArithmeticModuli §A4.3. The de Rham duality pairing is horizontal; when a polarization has invertible degree, its alternating self-pairing is horizontal as well. No horizontality of the Hodge subbundle is asserted.

*Construction.* Construct and glue the relative base-form filtration on `Ω•_(A/𝒪_S)` in the supplied base-linear sheaf category, filtering by the number of differentials pulled back from `B`; its differentials are `𝒪_S`-linear, not `𝒪_A`-linear. The connecting differential from the first two filtration pieces gives `∇`; the next piece gives `∇² = 0`. Since `B/𝒪_S` is smooth, its differential bundles are locally free, and the projection formula identifies these pieces after pushforward with `Ω^p_(B/𝒪_S) ⊗ H¹_dR(A/B)`. Functoriality and the product rule give base change and horizontal cup products and duality. The same construction on the generic fibre gives the supplied field-valued connection. (Stacks, Tags `0FMM` and `0FMN`, spectral sequence of relative de Rham cohomology; LV20 §3.1, (3.1), p. 15.) *Needs:* AbelianSchemesAndArithmeticModuli §A4.3 for the Hodge bundles and dual pairing; DerivedDeRhamCohomology §§2.12–2.13 (`DeRham.complex`, pullback of ordinary forms), §5.8 (`baseLinearFilteredDerived`, `schemeDeRhamRealization`); SchemeAndStackFoundations §2.1 (`Sheaf.derivedPushforward`).

**Checks.**

- For `A = A₀ × B` with `A₀/𝒪_S` abelian, `∇` is coefficientwise differentiation in a constant frame.
- For the zero abelian scheme the bundle and connection are zero; no positive-rank hypothesis is needed.
- Localization `𝒪_S → 𝒪_(S′)` and passage to `K` preserve the connection and its pairing.
- Over `ℤ[1/2][t,1/(t(1−t))]`, the Legendre connection is integral on `H¹_dR`; an integral frame is used rather than an arbitrary rational frame with extra denominators.

### 2.2 Good models over rings of `S`-integers

**Definition.** Let `K` be a number field, `S` a finite set of places containing the archimedean ones and `𝒪 = 𝒪_S`. A good model over `𝒪` of an abelian-by-finite family `X → Y' → Y` over a smooth `K`-variety `Y` is an abelian-by-finite family `𝒳 → 𝒴' → 𝒴` over `𝒪` whose base change to `K` is the given one, with `𝒴` smooth, separated and of finite type over `𝒪` (and proper over `𝒪` when `Y` is proper over `K`), and such that the relative de Rham cohomology `H¹_dR(𝒳/𝒴')` and its Hodge filtration `F¹` are locally free with locally free quotient and commute with base change, and the integral connection constructed in 2.1a induces the generic-fibre Gauss–Manin connection on `H¹_dR(X/Y)` (LV20 §3.1). For the integral symplectic structures used below, also require the degree of the polarization to be invertible on the model; this is achieved by enlarging `S`. This strengthened convention allows nonproper bases, as the `S`-unit application needs.

- The predicate that an abelian-by-finite family over `𝒪_S` is a good model of a family over `K`.
- A good model over `𝒪_S` gives a good model over `𝒪_{S'}` for `S ⊆ S'`.
- If `Y` is proper, every `K`-point of `Y` extends uniquely to an `𝒪`-point of `𝒴`.
- For `y ∈ 𝒴(𝒪)` and `y'` over `y, X_{y'}` has good reduction at every place of `K(y')` not above `S`, and `K(y')/K` is unramified outside `S`.
- `H¹_dR(𝒳/𝒴')` and `F¹` are locally free with locally free quotient.
- The case `π = id`.

*Construction.* The underlying Hodge bundles, their local freeness and base change are supplied by AbelianSchemesAndArithmeticModuli §A4.3. The integral connection over the smooth `𝒪`-base is constructed in 2.1a. Thus a separated smooth model of the polarized family, with polarization degree invertible, has the required de Rham structures. (LV20, §5, Definition 5.1, p. 25; §3.1, p. 15.) *Needs:* 2.1; 2.1a; AbelianSchemesAndArithmeticModuli §A4.3; Mathlib `Set.integer`; Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

**Checks.**

- The principally polarized Legendre family over `ℤ[1/2][t,1/(t(1−t))]` satisfies the good-model conditions.
- A good model over `𝒪_S` remains a good model after enlarging `S`.
- Multiplying a principal polarization by `p` makes its integral de Rham pairing nonperfect at `p`; the strengthened good-model convention requires `p` to be inverted.
- The Legendre family over `ℤ[1/2][t, 1/(t(1−t))]` is a good model of its generic fibre with `S = {2, ∞}`.
- If `Y` is proper, `Y(K) = 𝒴(𝒪)` by the valuative criterion, so every rational point is integral.
- Gluing two copies of `𝔸¹_ℤ[1/2]` off the closed point `(3,t)` is smooth of finite type but not separated: `t=0` has two extensions at 3. Even with a constant polarized elliptic scheme it is not a good model.

### 2.3 Existence of good models after enlarging `S`

**Lemma.** Let `X → Y' → Y` be an abelian-by-finite family over a smooth (respectively smooth proper) `K`-variety `Y`. There is a finite set `S` of places of `K` such that the family has a good model over `𝒪_S` with `𝒴` smooth and separated (respectively smooth and proper) over `𝒪_S`. Any two good models become isomorphic over `𝒪_{S'}` for some finite `S' ⊇ S`.

*Proof sketch.* `K =` colim `𝒪_S` over finite `S`; the finitely presented schemes `Y, Y', X`, the morphisms `π, f`, the zero section and the polarization descend to some `𝒪_S` (limit arguments), and so do the properties smooth, separated, proper, finite étale, and 'abelian scheme' (smooth proper group scheme with geometrically connected fibres) after enlarging `S`. The supplied degree-one Hodge bundles have local freeness and base change; 2.1a constructs their integral Gauss–Manin connection on the smooth base. Uniqueness: an isomorphism over `K` of finitely presented objects descends to some `𝒪_{S'}`. Enlarge `S` further to invert the degree of the chosen polarization, so its de Rham pairing is perfect over the integral model. (LV20, §3.1, p. 15.) *Needs:* 2.1a; 2.2; SchemeAndStackFoundations Layer 0; AbelianSchemesAndArithmeticModuli §A4.3; Mathlib `AlgebraicGeometry.spread_out_of_isGermInjective`.

**Checks.**

- `X = E × Y` for a fixed elliptic curve `E` over `K: S =` the bad places of `E` and of `Y`.
- For an affine smooth base, spreading out retains separatedness without imposing properness.
- Two models differing only at finitely many closed fibres become isomorphic after those primes are inverted.

### 2.4 The de Rham bundle of an abelian-by-finite family

**Construction.** For a good model `𝒳 →f 𝒴' →π 𝒴` over `𝒪 = 𝒪_S`, put `ℰ := π_*𝒪_{𝒴'}` (a finite étale `𝒪_𝒴`-algebra) and `ℋ := π_* H¹_dR(𝒳/𝒴')`. Then `ℋ` is a locally free `ℰ`-module of rank `2d`, with: `(a)` the Hodge sub-bundle `F¹ℋ = π_*F¹`, locally free of `ℰ`-rank `d` with locally free quotient; `(b)` the polarization pairing `⟨·,·⟩ : ℋ × ℋ → ℰ, ℰ`-bilinear, alternating and perfect, for which `F¹ℋ` is Lagrangian; `(c)` the Gauss–Manin connection `∇ : ℋ → ℋ ⊗ Ω¹_{𝒴/𝒪}`, integrable, satisfying `∇(e·x) = d_ℰ(e)·x + e·∇x` for the canonical integrable connection `d_ℰ` on the étale algebra `ℰ`, and horizontal pairing `d_ℰ⟨x, x'⟩ = ⟨∇x, x'⟩ + ⟨x, ∇x'⟩`. For `y ∈ 𝒴(R)` with `R` an `𝒪`-algebra, `y^*ℋ = H¹_dR(X_y/R)` as a module over `E_y = y^*ℰ`, compatibly with `(a)`–`(c)` and with the de Rham cohomology of the total space `X → Y`.

- `ℋ` as a locally free `ℰ`-module of rank `2d` on `𝒴`.
- The Hodge sub-bundle `F¹ℋ` of `ℰ`-rank `d`.
- The `ℰ`-bilinear perfect alternating pairing with `F¹ℋ` Lagrangian.
- The integrable connection `∇` with the `ℰ`-Leibniz rule and horizontal pairing.
- `y^*ℋ ≃ H¹_dR(X_y/R)` as `E_y`-modules with filtration and pairing.
- Over a field `L ⊇ K, H¹_dR(X_y/L) = ∏` over the factors of `E_y ⊗ L` of the de Rham cohomology of the corresponding abelian varieties (LV20 (6.2)).
- Compatibility with base change of the family and with restriction to open subschemes of `𝒴`.
- `∇` is the Gauss–Manin connection of the smooth proper morphism `𝒳 → 𝒴` on `H¹_dR(𝒳/𝒴) = ℋ`.
- For the Legendre family, the basis `dx/y, x dx/y` and its connection matrix.

*Construction.* Use the supplied degree-one Hodge bundles and polarization pairing of `𝒳/𝒴′`, with the integral connection of 2.1a. `Push` forward along the finite étale `π: π_*` of a locally free module is locally free; `ℰ` acts through `π_*𝒪_{𝒴'}`; since `π` is étale, `Ω¹_{𝒴'/𝒪} = π^*Ω¹_{𝒴/𝒪}`, so the Gauss–Manin connection of `𝒳/𝒴'` pushes forward to a connection on `ℋ` with the stated Leibniz rule; it coincides with the Gauss–Manin connection of the composite `𝒳 → 𝒴`. The pairing pushes forward to an `ℰ`-valued pairing; perfectness and the Lagrangian property of `F¹` are fibrewise statements for abelian varieties. Base change of `π_*` along `y` is exact because `π` is finite flat. (LV20, §6, proof of Proposition 5.3, p. 29; §4.3, proof of Lemma 4.2, p. 22.) *Needs:* 2.1a; 2.2; AbelianSchemesAndArithmeticModuli §A4.3; AbelianSchemesAndArithmeticModuli §A2.5; Mathlib `AlgebraicGeometry.Etale`; Mathlib `AlgebraicGeometry.IsFinite`.

**Checks.**

- For a constant elliptic scheme `A×𝒴, ℋ` has rank `2, F¹` rank 1, and its connection is `d` in a constant frame.
- For a disjoint union over `Y′=Y⊔Y, ℋ` and `F¹` split into the corresponding two summands, with componentwise pairing.
- For a polarization of degree divisible by `p`, its integral pairing at `p` must not be declared perfect without the added unit-degree hypothesis.
- For the Legendre family, `ℰ = 𝒪` and `ℋ` has basis `dx/y, x dx/y` with the Picard–Fuchs connection.
- For `π = id, ℋ = H¹_dR(𝒳/𝒴)` with its usual structures.

### 2.5 Residue disks and their coordinates

**Definition.** Let `𝒴` be smooth of finite type and relative dimension `m` over `𝒪_S`, and let `v ∉ S` with `K_v/ℚ_p` unramified. For `y₀ ∈ 𝒴(𝒪_v)`, define `Ω_v(y₀) = {y ∈ 𝒴(𝒪_v) : y and y₀ have the same reduction}`. After base change to `𝒪_v` choose parameters `z₁,…,z_m` along this section. The completed local ring at its special point is `𝒪_v[[z₁,…,z_m]]`, and these coordinates identify `Ω_v(y₀)` with `(p𝒪_v)^m`. Parameters and Taylor coefficients can be chosen over `𝒪_(v)` when `y₀` comes from an `𝒪_(v)`-section; that extra hypothesis is needed for the common `K`-coefficient series of 3.14.

- `Ω_v(y₀)` as a subset of `𝒴(𝒪_v)`.
- The bijection `z : Ω_v(y₀) ≃ (p𝒪_v)^m` attached to a system of parameters.
- Taylor expansion in coordinates based at an `𝒪_v`-section has coefficients in `𝒪_v`. For an `𝒪_(v)`-section and parameters defined there, the coefficients lie in `𝒪_(v)`.
- `y ∈ Ω_v(y₀) ↔ y` and `y₀` have the same reduction.
- Two systems of parameters differ by an `𝒪_v`-analytic isomorphism given by power series in `𝒪_v[[z]]`.
- Over the completed disk a finite étale cover splits into disks over finite unramified `𝒪_v`-algebras. Its `𝒪_v`-points over `Ω_v` are exactly the sections from residue-degree-one factors; a degree `> 1` field factor contributes points only after unramified base change.
- `𝒴(𝒪_v)` is the finite disjoint union of the residue disks of its points; if `𝒴` is proper, `Y(K_v) = 𝒴(𝒪_v)`.
- The residue disks of `𝔸¹(ℤ_p)` are the cosets of `pℤ_p`.

*Construction.* Parameters exist because `𝒴` is smooth over `𝒪` at `ȳ₀` and `y₀` is a section through `ȳ₀`. Since `K_v` is unramified, `𝒪_v = W(k_v)` and the completed local ring of the smooth `𝒪_v`-scheme at the `k_v`-point `ȳ₀` is `𝒪_v[[z]]`. `𝒪_v`-points reducing to `ȳ₀` are continuous `𝒪_v`-algebra maps `𝒪_v[[z]] → 𝒪_v`, i.e. values `z ∈ (p𝒪_v)^m` (formal smoothness and completeness). For general `𝒪_v`-sections carry out the parameter construction after base change to `𝒪_v`; use the rational-section variant only when the section is defined over `𝒪_(v)`. Finiteness of the residue partition uses finite type and the finite residue field. (LV20, §3.3, pp. 16–17.) *Needs:* SchemeAndStackFoundations Layer 0; Mathlib `AlgebraicGeometry.Smooth`; Mathlib `MvPowerSeries`; TauCetiRoadmap LocalFieldsRamification Layer 2; Stacks Tag `054L` (smooth morphisms are étale-locally affine spaces); DeformationAndDerivedPatchingAlgebra §1.10 (Cohen structure: `𝒪_v = W(k_v)`).

**Checks.**

- On `𝔸¹` over `ℤ₅, Ω₅(2)=2+5ℤ₅` and `t↦t−2` identifies it with `5ℤ₅`.
- On `Spec ℤ₅` the residue disk is a singleton, matching the zero-dimensional coordinate space.
- `Spec 𝒪_L→Spec ℤ₅` for the unramified quadratic extension `L/ℚ₅` has no `ℤ₅`-valued point; its two geometric points are not two `ℤ₅`-sections.
- `𝒴 = 𝔸¹: Ω_v(y₀) = y₀ + p𝒪_v` with `z = t − t₀`.
- Changing parameters changes the bijection by an `𝒪_v`-analytic automorphism of `(p𝒪_v)^m`.

### 2.6 Formal horizontal sections of an integrable connection with integral coefficients

**Lemma.** Let `R` be a subring of a field `K` of characteristic zero, `r ≥ 1`, and `A_1, …, A_m ∈ M_r(R[[z_1, …, z_m]])` satisfying the integrability condition `∂_k A_l − ∂_l A_k + [A_k, A_l] = 0`. There is a unique `Φ ∈ GL_r(K[[z]])` with `Φ(0) = 1` and `∂_k Φ = −A_k Φ` for all `k`. Writing `Φ = Σ_α Φ_α z^α`, one has `α!·Φ_α ∈ M_r(R)` for every multi-index `α`, where `α! = ∏ α_i!`; the same holds for `Φ^{-1}`, which solves `∂_k Ψ = Ψ A_k`.

*Proof sketch.* The equations give the recursion `(α_k + 1)Φ_{α+e_k} = −Σ_{β ≤ α} A_{k,α−β} Φ_β`; integrability makes the values obtained through different `k` agree, so a unique formal solution exists (induction on `|α|`). Multiplying by `α!: (α + e_k)! Φ_{α+e_k} = −Σ_{β≤α} (α!/β!) A_{k,α−β} (β! Φ_β)`, and `α!/β!` is an integer for `β ≤ α`; induction gives integrality of `α!Φ_α`. `Φ^{-1}` satisfies the transposed system with the same shape of recursion. (LV20, §3.3, (3.6) and the following paragraph, pp. 16–17.) *Needs:* Mathlib `MvPowerSeries`.

**Checks.**

- `m = 1, r = 1, A = −1: Φ = exp(z)` with `α!Φ_α = 1`.
- `A = 0: Φ = 1`.

### 2.7 `p`-adic convergence of formal horizontal sections on the residue disk

**Lemma.** In the setting of 2.6, let `R = 𝒪_(v) ⊆ K` for a finite place `v` with `K_v/ℚ_p` unramified and `p > 2`. Then `Φ` and `Φ^{-1}` converge absolutely for `z ∈ K_v^m` with `|z_i|_v < |p|_v^{1/(p−1)}`. More precisely the series `x ↦ Φ(p x)` has coefficients `p^{|α|}Φ_α ∈ M_r(𝒪_v)` tending to zero, so it is a restricted power series over `𝒪_v` in `x ∈ 𝒪_v^m`; in particular `Φ(z) ∈ GL_r(𝒪_v)` and `Φ(z) ≡ 1 mod p` for `z ∈ (p𝒪_v)^m`.

*Proof sketch.* By 2.6 `|Φ_α|_v ≤ |α!|_v^{-1}`, and Legendre's bound `v_p(n!) ≤ n/(p−1)` gives `|α!|_v^{-1} ≤ p^{|α|/(p−1)}` (`v` unramified, so `|p|_v = p^{-1}`). Hence `|p^{|α|}Φ_α|_v ≤ p^{−|α|(p−2)/(p−1)} → 0` for `p ≥ 3`, and `Φ(z)` converges for `|z_i| < p^{−1/(p−1)}`. The constant term is 1 and all other terms of `Φ`(px) are divisible by `p` (as `|α|(p−2)/(p−1) > 0` and the valuation is an integer `≥ 1` once positive), so `Φ(z) ≡ 1 mod p` and is invertible; the same for `Φ^{-1}`. (LV20, §3.3, p. 17.) *Needs:* 2.6; Mathlib `Nat.factorization_factorial_le_div_pred`; Mathlib `MvPowerSeries.IsRestricted`.

**Checks.**

- `p = 3: Φ = exp(z)` converges on `|z| < 3^{-1/2}`, which contains `3ℤ_3`.
- `p = 2` fails: `exp(z)` does not converge on `2ℤ_2`, which is why Lawrence and Venkatesh assume `p > 2`.

### 2.8 Complex convergence of formal horizontal sections (majorants)

**Lemma.** In the setting of 2.6, let `ι : K → ℂ` be an embedding and suppose that the entries of the `ι`-images of all `A_k` converge on a polydisk around 0. Then `ι(Φ)` converges on a polydisk around 0 and is the holomorphic fundamental solution there: `∂_k ι(Φ) = −ι(A_k) ι(Φ), ι(Φ)(0) = 1`.

*Proof sketch.* Cauchy's estimates give `M, ρ > 0` with `‖ι(A_{k,α})‖ ≤ M ρ^{−|α|}` for all `k` and `α`; the series `Â(z) = M/(1 − (z_1+⋯+z_m)/ρ)` has coefficients `M·(|α|!/α!)·ρ^{−|α|} ≥ M ρ^{−|α|}`, so it majorizes every `ι(A_k)`. The scalar system `∂_k Φ̂ = Â Φ̂ (k = 1…m)` is integrable and has the solution `Φ̂ = (1 − (z_1+⋯+z_m)/ρ)^{−Mρ}`, which converges for `Σ|z_i| < ρ`. By induction on `|α|` using the recursion, `‖ι(Φ_α)‖ ≤ Φ̂_α`; so `ι(Φ)` converges where `Φ̂` does, and termwise differentiation gives the differential equation. (LV20, §3.3, p. 17.) *Needs:* 2.6; Mathlib `HasFPowerSeriesOnBall`; Mathlib `FormalMultilinearSeries.radius`.

**Checks.**

- `m = 1, A = −a/(1 − z)` with `a ∈ ℚ: ∂Φ = aΦ/(1 − z)` and `Φ = (1 − z)^{−a}`, converging for `|z| < 1`.

### 2.9 `p`-adic Gauss–Manin transport on a residue disk (LV20 (3.7))

**Construction.** Let `𝒳 → 𝒴' → 𝒴` be a good model, `v ∉ S` with `K_v/ℚ_p` unramified and `p > 2, y₀ ∈ 𝒴(𝒪_v)`, and choose parameters `z` at `y₀` and a basis `v_1, …, v_r` of `ℋ` on a neighbourhood of `ȳ₀` (compatible with the Hodge filtration at `y₀`). For `y ∈ Ω_v(y₀)` the matrix `Φ(z(y))` of horizontal sections defines an `𝒪_v`-linear isomorphism `T_v(y) : ℋ_{y₀} → ℋ_y`, the Gauss–Manin transport. It is independent of the choices of basis and parameters, satisfies `T_v(y₀) = id`, is compatible with the `ℰ`-structure along the transport `𝓔_{y₀} ≅ 𝓔_y` (LV20 (6.3)), preserves the polarization pairing, and satisfies `T_v(y'') = T_{v}(y', y'') ∘ T_v(y')` for the transport based at `y' ∈ Ω_v(y₀)`.

At a local point `y` write `𝓔_y = y^*ℰ` and `ℋ_y = y^*ℋ` for the integral fibres and `E_y = 𝓔_y[1/p]` for the local étale `K_v`-algebra. Residue fields `K(y′)` and their completions are available only for `K`-rational `y`, and a common formal series over `K` needs a `K`-rational base point.

- `T_v(y) : ℋ_{y₀} ≃ ℋ_y` for `y ∈ Ω_v(y₀)`.
- `T_v(y₀) = id`.
- Transitivity `T_v(y'') = T_{y'}(y'') ∘ T_v(y')` for `y', y''` in one disk.
- The integral transport is a ring isomorphism `𝓔_{y₀} ≃ 𝓔_y`, and `T_v(y)` is semilinear over it; after inverting `p` it identifies the local étale `K_v`-algebras.
- `⟨T_v(y)x, T_v(y)x'⟩ = T_ℰ(⟨x, x'⟩)`.
- In a basis near `ȳ₀`, the matrix of `T_v(y)` is `Φ(z(y))`, with entries restricted power series in `z/p`.
- `T_v(y)` does not depend on the basis or on the parameters.
- For `K`-rational `y` and `y₀`, the local-factor bijection becomes the bijection of pairs `(y′,w)` over `(y,v)` with `K(y′)_w ≅ K(y₀′)_{w₀}`. For general local points use the factors of `𝓔_y[1/p]`.
- For a constant family `T_v(y) = id`.

*Construction.* For an `𝒪_v`-section the connection matrix has coefficients in `𝒪_v[[z]]`. For a section and coordinates defined over `𝒪_(v)`, its coefficients are in `𝒪_(v)[[z]]`; only this latter case gives the common formal solution over `K`. The formal solution `Φ` converges on `(p𝒪_v)^m` with values in `GL_r(𝒪_v)`; define `T_v(y)` as the map sending the fibre at `y₀` of a horizontal formal section to its value at `y`. Independence of choices: two formal horizontal frames differ by a constant matrix, and a change of parameters is an analytic substitution. `ℰ` is itself a module with integrable connection `d_ℰ`; its transport is a ring isomorphism, and the Leibniz rule makes `T_v(y)` semilinear over it; horizontality of the pairing makes `T_v(y)` preserve it. The cocycle identity follows from uniqueness of horizontal sections. (LV20, §3.3, (3.7), p. 17; §6, (6.3)–(6.6), p. 30.) *Needs:* 2.4; 2.5; 2.7.

**Checks.**

- For a constant family, `T_{y₀,y}=id` in the constant frame.
- `T_{y₁,y₂}∘T_{y₀,y₁}=T_{y₀,y₂}`, and `T_{y,y₀}=T_{y₀,y}⁻¹` within a residue disk.
- Transport need not carry `F¹` at `y₀` to `F¹` at `y`; that stronger condition would make the nonconstant Legendre period map constant.
- For the constant family the transport is the identity.
- For `ℰ`: the transport identifies `E_{y₀} ⊗ K_v = ∏ K(y₀')_w` with `E_y ⊗ K_v` factor by factor, giving the bijection (6.4) of pairs `(y', w)` over `(y, v)` and `(y₀', w₀)` over `(y₀, v)`.

### 2.10 Complex Gauss–Manin transport and Betti parallel transport (LV20 (3.8))

**Construction.** Let `ι:K→ℂ, y₀∈Y(ℂ)`, and `Ω_ℂ` a contractible open neighbourhood. Horizontal sections of the analytic Gauss–Manin bundle define `T_ℂ(y):ℋ^an_{y₀}≃ℋ^an_y`. Under de Rham–Betti comparison this is parallel transport in `R¹(π∘f)_*ℂ` along paths in `Ω_ℂ`, compatible with the étale algebra and polarization. If `y₀` is `K`-rational and local coordinates and frames are defined over `K`, its matrix near `y₀` is `ι(Φ)(z(y))` for the same `K`-coefficient formal solution as in the `p`-adic construction.

- `T_ℂ(y)` for `y` in a contractible neighbourhood of `y₀`.
- `T_ℂ(y)` is Betti parallel transport under the de Rham–Betti comparison.
- For a `K`-rational base point with coordinates and frame over `K`, the matrix near that point is `ι(Φ)(z(y))`. For an arbitrary complex point use the corresponding complex formal solution.
- Transitivity along paths in `Ω_ℂ`.
- Compatibility with the polarization and the `ℰ`-structure.
- Analytic continuation along a loop `γ` at `y₀` gives forward Betti transport `T_γ=μ(op γ)⁻¹`, where Layer LV.3 uses backward transport on `π₁^op`.
- The Legendre family's period matrix.

*Construction.* 2.8 gives a holomorphic fundamental matrix from the formal horizontal solution over `ℂ`. When the base point and frame are defined over `K`, uniqueness identifies it with `ι(Φ)`. Continue along paths in the contractible neighbourhood. Horizontal sections of the analytic Gauss–Manin connection are the locally constant sections of the Betti local system (de Rham–Betti comparison for proper smooth families with Gauss–Manin compatibility, in degree one for abelian schemes). `ℰ ⊗ ℂ` corresponds to the locally constant functions on the covering `Y'(ℂ) → Y(ℂ)`, giving the decomposition over the points above `y`. (LV20, §3.3, (3.8), p. 17; §3.2, p. 16.) *Needs:* 2.4; 2.8; ComplexComparisonPartII §§C5.1–C5.2; AbelianSchemesAndArithmeticModuli §§A5.6–A5.7; Mathlib `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`; Tau Ceti `TauCeti.LocalCoefficientSystem.monodromyRepresentation`.

**Checks.**

- Constant families have identity transport in a constant frame.
- On a contractible chart, de Rham transport equals Betti parallel transport under comparison.
- Continuation around a standard puncture of the Legendre base has nontrivial unipotent monodromy, so it is not identity transport around every loop.
- For the Legendre family, `T_ℂ(y)` is given by the periods of `dx/y` and `x dx/y` along a transported basis of `H₁`.
- Monodromy: for a loop `γ` at `y₀` the analytic continuation of `T_ℂ` is the monodromy of the local system.

### 2.11 Crystalline Frobenius on the de Rham cohomology of the fibres and its compatibility with Gauss–Manin transport (LV20 (3.9))

**Construction.** In the unramified `p`-adic setting with `p>2`, put `V_y=ℋ_y[1/p]` and `E_y=𝓔_y[1/p]` for `y∈𝒴(𝒪_v)`. The crystalline Frobenius on `H¹_cris(X_ȳ/W(k_v))[1/p]` transports under Berthelot–Ogus comparison to a bijective map `φ_y` of `V_y`. It is semilinear for arithmetic Frobenius on `K_v` and on each unramified field factor `L_i` of `E_y`; on the corresponding abelian-variety cohomology it is its crystalline Frobenius. For `y` and `y₀` in the same disk, `T_v(y)φ_{y₀}=φ_yT_v(y)`. When `y` is `K`-rational the factors `L_i` are the completions `K(y′)_w` indexed by pairs over `(y,v)`.

- `φ_y` on `ℋ_y ⊗ K_v` for `y ∈ 𝒴(𝒪_v)`.
- `φ_y`(a `x`)`=σ(a)φ_y(x)` for `a∈K_v`, and `φ_y(e x)=Frob(e)φ_y(x)` for `e∈E_y=𝓔_y[1/p]`.
- `φ_y` is bijective.
- `T_v(y) ∘ φ_{y₀} = φ_y ∘ T_v(y)` for `y` in the disk of `y₀`.
- On a factor `L_i` of `E_y=𝓔_y[1/p], φ_y` is crystalline Frobenius semilinear over arithmetic Frobenius of `L_i/ℚ_p`. For rational `y, L_i=K(y′)_w`.
- `⟨φx, φx'⟩ = p·Frob⟨x, x'⟩` for the polarization pairing.
- Ordinary and supersingular elliptic curves.

*Construction.* The Berthelot–Ogus comparison identifies crystalline cohomology of the special fibre with the de Rham cohomology of any smooth proper lift; the crystalline Frobenius is `σ`-semilinear and bijective after inverting p. The relative crystalline cohomology of `𝒳_{k_v}/𝒴_{k_v}` is a crystal whose value on the formal completion of `𝒴` along `ȳ₀` is `ℋ` with `∇`, and whose transition isomorphisms between the two sections `y, y₀` (same reduction) are given by the Taylor series of `∇`; for `p > 2` and `v` unramified this series converges on the PD-thickening defined by `p` and equals `T_v(y)`. Crystalline Frobenius is functorial for the transition isomorphisms of the crystal, hence commutes with `T_v(y)`. The finite étale `𝒴'` contributes `H⁰`, on which crystalline Frobenius is the Frobenius of the étale algebra; the `E`-semilinearity follows from compatibility of Frobenius with cup product. (LV20, §3.3, (3.9), p. 17; §3.3, p. 17; BO78, §7, Corollary 7.4, p. 7.4.) *Needs:* 2.4; 2.9; CrystallineCohomology §§CR.1.3–CR.1.4; CrystallineCohomology §CR.2.3; CrystallineCohomology Layer CR.3:Frobenius-isogeny and §CR.3.4; CrystallineCohomology §CR.7.3; TauCetiRoadmap LocalFieldsRamification Layer 2.

**Checks.**

- For `H¹` of `y²=x³−x` over `ℚ₃`, crystalline Frobenius has characteristic polynomial `X²+3`.
- The polarization pairing satisfies `ω(φx,φy)=p·Frob(ω(x,y))`, not equality without the factor `p`.
- Over an unramified quadratic extension, `φ`(a `x`)`=σ(a)φ(x)`; for `σ(a)≠a` and `x≠0` it is not linear over that extension.
- For an elliptic curve with ordinary reduction, `φ` has slopes 0 and 1 on the two-dimensional `H¹_dR`; for supersingular reduction both slopes are 1/2.
- For the constant family `X = A × 𝒴, φ_y = φ_{y₀}` under the identity transport.

### 2.12 Abelian-by-finite families of locally constant relative dimension

**Definition and lemma.** Let `B` be a scheme and `Y` a `B`-scheme. An abelian-by-finite family of locally constant relative dimension over `Y` is a pair of morphisms `X →f Y' →π Y` together with a polarization `λ` of `f`, where `π` is finite étale and surjective and (`f : X → Y'`, zero section, `λ`) is a polarized abelian scheme. Its relative dimension `δ : Y' → ℤ_{≥0}`, `δ(y') = dim X_{y'}`, is locally constant, as for every abelian scheme (AbelianSchemesAndArithmeticModuli §A1.1), and no condition is imposed on it. For `d ≥ 0` let `Y'_d ⊆ Y'` be the open and closed subscheme on which `δ = d`, `π_d := π|_{Y'_d}`, `X_d := f^{-1}(Y'_d)` and `f_d := f|_{X_d}`. Then: `(a)` each `X_d →f_d Y'_d →π_d Y` with the restricted polarization is an abelian-by-finite family of constant relative dimension `d` in the sense of 2.1 (`π_d` is finite étale, possibly not surjective, and `Y'_d` may be empty), `Y' = ⊔_d Y'_d` and `X = ⊔_d X_d`, only finitely many `Y'_d` are nonempty when `Y` is quasi-compact, and when `δ` is constant with value `d` the family is an abelian-by-finite family of 2.1 with `π` surjective; `(b)` pullback along `Y₁ → Y` and along `B₁ → B` preserves the surjectivity of `π` and the decomposition; `(c)` for a point `y` of `Y`, `E_y = Γ(π^{-1}(y), 𝒪) = ∏_d E_{d,y}` with `E_{d,y} = Γ(π_d^{-1}(y), 𝒪)` is a nonzero finite étale `κ(y)`-algebra, and `X_y` is the disjoint union of the polarized abelian varieties `X_{y'}`, `y' ∈ π^{-1}(y)`, of dimensions `δ(y')`; `(d)` for a number field `K` and a smooth (respectively smooth proper) `K`-variety `Y`, a good model over `𝒪 = 𝒪_S` of such a family is an abelian-by-finite family `𝒳 → 𝒴' → 𝒴` of locally constant relative dimension over `𝒪` satisfying the conditions of 2.2, the degree of the polarization being invertible on every `𝒴'_d`; equivalently, its components `𝒳_d → 𝒴'_d → 𝒴` are good models of the `X_d → Y'_d → Y` over one common `𝒴`; a good model exists after enlarging `S`, and any two become isomorphic after enlarging `S` further; `(e)` for a good model, `ℰ := π_*𝒪_{𝒴'} = ∏_d ℰ_d` with `ℰ_d = π_{d*}𝒪_{𝒴'_d}`, and `ℋ := π_*H¹_dR(𝒳/𝒴') = ⊕_d ℋ_d` with `ℋ_d` the de Rham bundle of the component of relative dimension `d` (2.4); so `ℋ` is a finite locally free `ℰ`-module of rank `2d` over the factor `ℰ_d` (with `ℋ_0 = 0`), `F¹ℋ = ⊕_d F¹ℋ_d` is locally free of rank `d` over `ℰ_d` with locally free quotient, the polarization pairing `ℋ × ℋ → ℰ` is the orthogonal sum of the pairings of 2.4 `(b)`, `ℰ`-bilinear, alternating and perfect, with `F¹ℋ` Lagrangian, `∇ = ⊕_d ∇_d` is integrable with the `ℰ`-Leibniz rule and the horizontal pairing of 2.4 `(c)`, and for `y ∈ 𝒴(R)` with `R` an `𝒪`-algebra, `y^*ℋ = H¹_dR(X_y/R)` as an `E_y`-module, compatibly with filtration, pairing and base change.

- The structure `(Y', π, X, f, e, λ)` with `π` finite étale and surjective, and the relative dimension `δ` of `f`.
- The decomposition `Y' = ⊔_d Y'_d`, `X = ⊔_d X_d` into abelian-by-finite families of constant relative dimension `d` (2.1).
- Pullback along `Y₁ → Y` and along `B₁ → B`, compatible with the decomposition, with composition and with identity.
- `E_y = ∏_d E_{d,y} ≠ 0`, and the fibre `X_y` as a disjoint union of abelian varieties of dimensions `δ(y')`.
- Good models over `𝒪_S` (2.2), their existence after enlarging `S` and their uniqueness after enlarging `S` further (2.3).
- `ℋ = ⊕_d ℋ_d` as a finite locally free `ℰ`-module of rank `2d` over `ℰ_d`, with `F¹ℋ`, the perfect alternating `ℰ`-valued pairing for which `F¹ℋ` is Lagrangian, `∇` and the fibre identification `y^*ℋ = H¹_dR(X_y/R)`.

*Construction.* `δ` is locally constant, so each `Y'_d` is open and closed in `Y'`; an open and closed immersion followed by the finite étale `π` is finite étale, and the restriction of a polarized abelian scheme to an open and closed subscheme of its base is a polarized abelian scheme. `Y'` is finite over `Y`, hence quasi-compact when `Y` is, and then meets only finitely many `Y'_d`. Surjectivity, finite étaleness and the relative dimension of an abelian scheme are preserved by base change. For `(d)` spread out the whole family at once as in 2.3, inverting the degrees of the finitely many component polarizations, or apply 2.3 to each component and identify the resulting models of `Y` by its uniqueness clause; the model `𝒴' → 𝒴` is surjective because `𝒴` is flat over `𝒪`, so that every connected component of `𝒴` meets the generic fibre, where `π` is surjective, and the image of a finite étale morphism is open and closed. For `(e)`, `π_*` commutes with finite disjoint unions of the source, so 2.4 applied to each component gives every structure on `ℋ_d`; the summands for different `d` are orthogonal because the pairing is `ℰ`-bilinear and `ℰ_d·ℰ_{d'} = 0` for `d ≠ d'`; the component of relative dimension zero is `X_0 = Y'_0`, with `H¹_dR = 0`. (LV20, §5, Definition 5.1, p. 25, which fixes no relative dimension; `(a)`–`(e)` are this roadmap's own derivation from 2.1–2.4.) *Needs:* 2.1; 2.1a; 2.2; 2.3; 2.4; AbelianSchemesAndArithmeticModuli §§A0.1, A1.1; AbelianSchemesAndArithmeticModuli §A2.5; Mathlib `AlgebraicGeometry.Etale`; Mathlib `AlgebraicGeometry.IsFinite`.

**Checks.**

- For `Y' = Y ⊔ Y` with the constant families `E × Y` (an elliptic curve) and `A × Y` (an abelian surface), `ℰ = 𝒪_𝒴 × 𝒪_𝒴` and `ℋ` has rank `2` over the first factor and `4` over the second; it is not free of constant rank over `ℰ`, so 2.4 applies only to the two components separately.
- A component of relative dimension zero (`X_0 = Y'_0`) contributes a nonzero factor `ℰ_0` of `ℰ` and the zero summand `ℋ_0 = 0`.
- For `Y ≠ ∅` the empty cover `∅ → Y` is finite étale but not surjective and would give `E_y = 0`; surjectivity excludes it.
- With `δ` constant equal to `d`, the definition, the good models and the de Rham bundle are those of 2.1–2.4.

### Examples

- The Legendre family over `ℤ[1/2][t, 1/(t(1 − t))]` with its principal polarization is a good model
  with `π = id`; its de Rham bundle has frame `dx/y, x·dx/y`.
- For `𝔸¹` over `ℤ₅`, the residue disk of `2` is `2 + 5ℤ₅`, and `t ↦ t − 2` identifies it with `5ℤ₅`.
- For `y² = x³ − x` over `ℚ₃` (supersingular at `3`), crystalline Frobenius on `H¹` has characteristic
  polynomial `X² + 3`, and the polarization pairing satisfies `ω(φx, φy) = 3·σ(ω(x, y))`.

### Dependencies

AbelianSchemesAndArithmeticModuli §§A0.1, A1.1; AbelianSchemesAndArithmeticModuli §A2.5; AbelianSchemesAndArithmeticModuli §A4.3; SchemeAndStackFoundations Layer 0; TauCetiRoadmap LocalFieldsRamification Layer 2; Stacks Tag `054L`; DeformationAndDerivedPatchingAlgebra §1.10; ComplexComparisonPartII §§C5.1–C5.2; AbelianSchemesAndArithmeticModuli §§A5.6–A5.7; CrystallineCohomology §§CR.1.3–CR.1.4; CrystallineCohomology §CR.2.3; CrystallineCohomology Layer CR.3:Frobenius-isogeny and §CR.3.4; CrystallineCohomology §CR.7.3; Mathlib and Tau Ceti as listed under each target.

## Layer LV.3: Lagrangian period varieties and the two period maps

The period variety is the Lagrangian Grassmannian of a symplectic module over a finite étale algebra,
defined inside Mathlib's Grassmannian functor by isotropy and componentwise rank; after splitting the
algebra it is a product of Lagrangian Grassmannians of dimension `d(d+1)/2` each. The `p`-adic period
map pulls the Hodge filtration back to the base point by transport, and the complex period map does the
same on a simply connected neighbourhood and extends equivariantly to the universal cover. In a
Hodge-adapted frame both are given by the Plücker coordinates of one tuple of power series over `K`.
Analytic continuation puts the monodromy orbit of `h₀` inside the Zariski closure of the complex image,
the vanishing of a convergent series is detected formally, and so the `p`-adic image has a Zariski
closure at least as large as that orbit; on a curve a closed subset not containing the image meets it in
finitely many points.

### 3.1 Dimension criterion for Lagrangians

This field-independent algebraic target differs from the real-vector-space `Geometry/Symplectic/Lagrangian` API: no `ℝ` coefficient field, norm or manifold structure is assumed.

**Lemma.** Every isotropic subspace `L` of a `2d`-dimensional symplectic space has dimension at most `d`. It is Lagrangian `(L=L^⊥)` exactly when its dimension is `d`.

*Proof sketch.* `(a) dim L + dim L^⊥ = 2d` for nondegenerate `ω`, and `L ⊆ L^⊥` for isotropic `L`. (Own linear-algebra derivation from the dimension formula; LV20, §6, Lemma 6.4, p. 33, uses this criterion.) *Needs:* Mathlib `LinearMap.BilinForm.IsAlt`; Mathlib `LinearMap.BilinForm.Nondegenerate`; Mathlib `LinearMap.BilinForm.orthogonal`; Mathlib `LinearMap.BilinForm.finrank_orthogonal`; Tau Ceti `TauCeti.BilinForm.isometryGroup`.

**Checks.**

- In a symplectic plane a line is Lagrangian, but the whole plane is not isotropic.

### 3.2 Adapted symplectic bases

MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`, supplies Lagrangian complements, adapted symplectic bases and transitivity over every field. This target extends an entire prescribed basis of the Lagrangian.

**Theorem.** Given a basis `(e_i)` of a Lagrangian `L` in a finite-dimensional symplectic space over a field, there are vectors `(f_i)` such that `(e_i,f_i)` is a symplectic basis. The vectors `(e_i)` remain exactly the prescribed ones. This holds in every characteristic.

*Proof sketch.* Take an adapted symplectic basis from MetaplecticAutomorphicForms §0.9a. Change its basis of `L` to `(e_i)` by a matrix `P` and change the complementary basis by the inverse transpose of `P`. The pairing matrix remains standard. (LV20, §6, Lemma 6.4, p. 33; change-of-basis calculation.) *Needs:* 3.1; MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`.

**Checks.**

- In the standard symplectic plane, any nonzero vector can be completed to a symplectic basis.
- The inverse-transpose change of the complementary basis works in characteristic two as well, without dividing by 2.
- Replacing the prescribed vector `e` of a symplectic plane by `2e` in characteristic zero requires replacing its dual vector by `f/2`, preserving the pairing 1.

### 3.3 Supplied Lagrangian transitivity

MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`, supplies transitivity of `Sp(V,ω)(k)` on Lagrangians over every field. In dimension two this is the action of `SL₂(k)` on `ℙ¹(k)`.

### 3.4 Symmetric graph charts

**Lemma.** For complementary Lagrangians `L,L′`, the Lagrangians transverse to `L′` are uniquely the graphs of maps `S:L→L′` such that `ω(x,Sy)=ω(y,Sx)`. In an adapted symplectic basis these are symmetric matrices.

*Proof sketch.* `(d)` A complement of `L'` is the graph of a unique linear `S : L → L'`. Since `ω` vanishes on `L × L` and on `L' × L', ω(x + Sx, y + Sy) = ω(x, Sy) + ω(Sx, y)`, which vanishes for all `x, y` exactly when `ω(x, Sy) = ω(y, Sx)`; a `d`-dimensional isotropic graph is Lagrangian by `(a)`. (Own linear-algebra derivation; used for the charts of 3.6.) *Needs:* 3.1; 3.2; MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`.

**Checks.**

- In `k⁴` with basis `(e₁, e₂, f₁, f₂): span(e₁, f₂)` is Lagrangian, `span(e₁, f₁)` is not; the graph of the symmetric matrix `[[1, 2], [2, 3]]` over `span(e)` is Lagrangian and the graph of `[[0, 1], [0, 0]]` is not.
- In a symplectic plane each map between the two complementary lines is symmetric, giving the affine-line chart in `ℙ¹`.
- The zero map gives the original Lagrangian `L`; the complement `L′` lies outside this chart.

### 3.5 Arnold chart cover

**Lemma.** In a symplectic basis `(e_i,f_i)`, put `Λ_I=span(e_i:i∈I;f_j:j∉I)`. Every Lagrangian is transverse to some `Λ_I`.

*Proof sketch.* `(e)` Let `K = L ∩ span(e_1, …, e_d)`. Choose `I` such that `(e_i)_{i∈I}` is a basis of a complement of `K` in `span(e)` (exchange lemma). If `u = Σ_{i∈I} a_i e_i + Σ_{j∉I} b_j f_j` lies in `L`, pairing with `κ ∈ K ⊆ L` gives `Σ_{j∉I} b_j κ_j = 0`, where `κ_j` is the `e_j`-coordinate of `κ`; the projection of `K` onto `span(e_j : j ∉ I)` is bijective, so `b = 0`; then `u ∈ K ∩ span(e_I) = 0`. (Own linear-algebra derivation; used for the chart cover in 3.6 and 3.7.) *Needs:* 3.1; 3.2; MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`.

**Checks.**

- `(e)` for `L = span(f₁, e₂)` and the basis above: `L` is transverse to `Λ_{{1}} = span(e₁, f₂)`.
- In a symplectic plane the two charts omit the two coordinate lines respectively, so together they cover `ℙ¹`.
- In dimension zero there is one empty-index chart and the Grassmannian is `Spec k`.

### 3.6 The Lagrangian Grassmannian

**Definition.** Let `k` be a field and `(V, ω)` a symplectic `k`-vector space of dimension `2d`, as in 3.1. `LGr(V, ω)` is the functor on commutative `k`-algebras `A ↦ {W ∈ G(d, A ⊗ V; A) : ω_A(W, W) = 0}`, where `G(d, A ⊗ V; A)` is Mathlib's Grassmannian of submodules with locally free quotient of rank `d` (for `W` isotropic of corank `d` this is the same as `W` being a rank-`d` direct summand); it is represented by a closed subscheme of the Grassmannian scheme `Gr(V, d)`. Its `k'`-points for a field `k' ⊇ k` are the Lagrangian subspaces of `V ⊗ k'`. It carries the action of `Sp(V, ω)`, the open charts `U_{L'}` (Lagrangians transverse to a fixed Lagrangian `L'`), each isomorphic to the affine space of symmetric maps `L → L' ≅ L^*`, and the Plücker embedding into `ℙ(∧^d V)` restricted from `Gr(V, d)`.

- `LGr(V, ω)` as a closed subscheme of `Gr(V, d)` representing the isotropic-submodule subfunctor.
- The subfunctor `A ↦ {W ∈ G(d, A ⊗ V; A) : ω_A(W, W) = 0}` of `Module.Grassmannian.functor`.
- For a field `k' ⊇ k`, the `k'`-points are the Lagrangian subspaces of `V ⊗ k'`.
- For a Lagrangian `L'` with complement `L`, the open subscheme `U_{L'} ≅ 𝔸(Sym(L → L'))` of Lagrangians transverse to `L'`.
- For a symplectic basis, the `2^d` charts `U_{Λ_I}` cover `LGr(V, ω)`.
- The closed immersion `LGr(V, ω) → ℙ(∧^d V)` restricted from the Plücker embedding.
- The action of `Sp(V, ω)` on `LGr(V, ω)` induced by `g ↦ (W ↦ gW)`.
- `LGr(V, ω) ⊗ k' = LGr(V ⊗ k', ω ⊗ k')` for a field extension `k'/k`.
- For `d = 1, LGr(V, ω) = ℙ(V)`.

*Construction.* Define the subfunctor of Mathlib's Grassmannian functor by the isotropy condition; it is compatible with base change because `ω_A` is. Representability: on the Grassmannian scheme the isotropy condition is the vanishing of the section of `(∧²𝒲)^∨` induced by `ω` on the tautological subbundle `𝒲`, a closed condition (R09.1). Charts: `U_{L'}` is the intersection with the open Schubert chart of subspaces transverse to `L'`; by 3.4, over every A its points are the graphs of symmetric `A`-linear maps, so `U_{L'} ≅ 𝔸^{d(d+1)/2}`. (LV20, §6, Lemma 6.4, p. 33; §6, proof of Lemma 6.4, p. 33.) *Needs:* 3.1; 3.2; MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`; 3.4; 3.5; Mathlib `Module.Grassmannian`; Mathlib `Module.Grassmannian.functor`; AlgebraicModuliForArithmeticGeometry §§1.3, 1.7.

**Checks.**

- For a symplectic plane over `k, LGr` is `ℙ¹_k`.
- For `V=0, LGr` is `Spec k`, with its unique zero submodule.
- In a standard four-dimensional symplectic space, `span(e₁,f₁)` has half dimension but is not a point of `LGr`, since `ω(e₁,f₁)=1`.
- `d = 1: LGr(V) = ℙ(V) = ℙ¹`.
- `d = 2: LGr(V)` is the hyperplane section of the Plücker quadric `Gr(2, 4) ⊆ ℙ⁵` given by the class of `ω`, a smooth quadric threefold.

### 3.7 The Lagrangian Grassmannian is smooth, projective and geometrically irreducible of dimension `d(d+1)/2`

**Lemma.** For `(V, ω)` as in the Lagrangian Grassmannian 3.6, `LGr(V, ω)` is smooth and projective over `k`, geometrically irreducible, of dimension `d(d+1)/2`, and `Sp(V, ω)(k̄)` acts transitively on `LGr(V, ω)(k̄)`. Consequently every Zariski-closed subset of `LGr(V, ω)_{k'}` (`k' ⊇ k` a field) other than the whole space has dimension `< d(d+1)/2`, and a set of `k'`-points is Zariski dense if and only if no nonzero homogeneous polynomial in the Plücker coordinates that is nonzero on `LGr` vanishes on it.

*Proof sketch.* Projective: closed in the projective Grassmannian. Smooth of dimension `d(d+1)/2`: by the Arnold chart cover 3.5 the charts `U_{Λ_I}` cover, and each is an affine space of that dimension. Over an algebraic closure each coordinate graph chart is affine space. The Lagrangian `span(e_i+f_i)` is transverse to every coordinate `Λ_I`, hence every pair of these irreducible open charts meets; their union is irreducible. Transitivity is supplied by MetaplecticAutomorphicForms §0.9a over `k̄`. The dimension statements are dimension theory for integral varieties (a proper closed subset of an integral variety has smaller dimension). For the standard coordinate Lagrangians `Λ_I`, the single Lagrangian `span(e_i + f_i)` is transverse to every `Λ_I`. Thus every pair of the coordinate graph charts has nonempty intersection; the one-complement statement alone would not prove this. (LV20, §6, proof of Lemma 6.2, p. 31.) *Needs:* 3.1; 3.2; MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`; 3.4; 3.5; 3.6; SchemeAndStackFoundations Layer 0; Mathlib `AlgebraicGeometry.IsIntegral`; Mathlib `IrreducibleSpace`.

**Checks.**

- `d = 1: ℙ¹`, dimension 1.
- `d = 2`: dimension 3.
- `d = 3`: dimension 6, while `Gr(3, 6)` has dimension 9.

### 3.8 The Lagrangian period variety of a symplectic module over a finite étale algebra

**Definition.** Let `k` be a field, `E` a finite étale `k`-algebra, `V` a free `E`-module of rank `2d` and `ω : V × V → E` an `E`-bilinear, alternating, perfect pairing. Put `ω_tr := tr_{E/k} ∘ ω`, a nondegenerate alternating `k`-bilinear form on the `k`-space `V` of dimension `2d[E:k]`. The period variety `LGr_E(V, ω)` is the closed subscheme of `LGr(V, ω_tr)` whose `A`-points are the Lagrangian `W ⊆ A ⊗_k V` that are `E ⊗_k A`-submodules. Equivalently, its `A`-points are the `E ⊗ A`-submodules `W` with `(A ⊗ V)/W` locally free of rank `d[E:k]` over `A` and `ω_A(W, W) = 0`. Its points over a field `k' ⊇ k` are the free `(E ⊗ k')`-submodules of rank `d` of `V ⊗ k'` that are isotropic for `ω`; it is Lawrence–Venkatesh's `Res^E_k LGr(V, ω)`.

Isotropy forces the componentwise rank: an isotropic `E ⊗ A`-submodule whose quotient has total rank `d[E:k]` has rank `d` on every component of `E ⊗ A`, since on each component it is isotropic for a perfect form of rank `2d`. The stable Grassmannian without isotropy needs the componentwise condition explicitly (see the Checks).

- `LGr_E(V, ω)` as a closed subscheme of `LGr`(`V`, tr `∘ ω`).
- `W ∈ LGr_E(V, ω)(A) ↔ W` is an `E ⊗ A`-submodule, `(A ⊗ V)/W` locally free of rank `d[E:k]`, and `ω_A(W, W) = 0`.
- Over a field `k' ⊇ k` the points are the free rank-`d (E ⊗ k')`-submodules isotropic for `ω`.
- `ω_tr = tr_{E/k} ∘ ω`, nondegenerate and alternating.
- `LGr_E(V, ω) ⊗ k' = LGr_{E⊗k'}(V ⊗ k', ω ⊗ k')`.
- For `E = E₁ × E₂` (so `V = V₁ × V₂`), `LGr_E(V, ω) ≅ LGr_{E₁}(V₁, ω₁) × LGr_{E₂}(V₂, ω₂)`, the projections sending `W` to `e_i W`.
- The group of `k`-linear automorphisms `g` of `V` for which some `s ∈ Aut_k(E)` satisfies `g`(ex) `= s(e)g(x)` and `ω`(gx, gy) `= s(ω(x, y))` acts on `LGr_E(V, ω)`; it contains the `E`-linear symplectic group `Sp_E(V, ω)`.
- The Plücker embedding `LGr_E(V, ω) → ℙ(∧^{d[E:k]} V)` restricted from `LGr(V, ω_tr)`.
- `Gr_E(V,d)` is the componentwise rank-`d` part of the `E`-stable locus in `Gr_k(V,d[E:k])`: over A require the quotient to be finite locally free of rank `d` over `E⊗_k A`. This is `Res_{E/k} Gr_E(V,d)`, not the whole stable locus; it contains `LGr_E(V,ω)`, and `GL_E(V)` acts on it.
- For `d = 1` every `E`-line is isotropic and `LGr_E(V, ω)` is the variety of free rank-one `E`-submodules (LV20 §4.3).

*Construction.* `ω_tr` is nondegenerate because the trace form of an étale algebra is nondegenerate and `ω` is perfect. For an `E`-stable `W, ω(W, W) = 0` if and only if tr`(e·ω(x, y)) = ω_tr`(ex, `y`) `= 0` for all `e, x, y`, i.e. if and only if `ω_tr(W, W) = 0`. `E`-stability is a closed condition on the Grassmannian (stability of the tautological subbundle under the finitely many endomorphisms given by `a k`-basis of `E`; R09.1), so `LGr_E(V, ω)` is a closed subscheme of `LGr(V, ω_tr)`. Over a field, an `E`-stable isotropic `W` splits along the idempotents of `E ⊗ k'` into `ω`-isotropic pieces of rank `≤ d`; the total dimension `d[E:k]` forces rank exactly `d` in each factor, giving the description of the points. (LV20, §6, proof of Proposition 5.3, p. 29.) *Needs:* 0.1; 3.6; Mathlib `AlgebraicGeometry.Etale`; AlgebraicModuliForArithmeticGeometry §§1.3, 1.7.

**Checks.**

- For `E=k` the period variety equals `LGr(V,ω)`.
- For `E=k×k` and `V=E²` with the standard form, the period variety is `ℙ¹×ℙ¹` and has dimension 2.
- For `E=k×k` and `V=E², W=k²×0` is `E`-stable with half the total `k`-dimension but has component ranks `(2,0)`; it is not a rank-one `E`-point of the ambient Weil-restricted Grassmannian.
- `E = k: LGr_E(V, ω) = LGr(V, ω)`.
- `E = k × k, d = 1: ℙ¹ × ℙ¹`.
- `E = ℚ(√2), k = ℚ, d = 1`: the points over `ℚ` are the lines of `ℚ(√2)²`, i.e. `ℙ¹(ℚ(√2))`, and the variety becomes `ℙ¹ × ℙ¹` over `ℚ(√2)`.

### 3.9 Geometry of the period variety

**Lemma.** Let `k, E, V, ω` be as in the period variety 3.8 and let `k' ⊇ k` be a field over which `E` splits, `Σ = Hom_k(E, k')`. Then `E ⊗ k' = k'^Σ, V ⊗ k' = ⊕_{τ∈Σ} V_τ` with each `(V_τ, ω_τ)` a `2d`-dimensional symplectic `k'`-space, and `LGr_E(V, ω) ⊗ k' ≅ ∏_{τ∈Σ} LGr(V_τ, ω_τ)`. Consequently `LGr_E(V, ω)` is smooth, projective and geometrically irreducible of dimension `[E:k]·d(d+1)/2`; `Sp_E(V, ω)(k̄) = ∏_τ Sp(V_τ, ω_τ)(k̄)` acts transitively on its `k̄`-points; and for a decomposition `E = E₁ × E₂` the projection `LGr_E(V, ω) → LGr_{E₁}(V₁, ω₁)` is surjective (with a section through any point) and maps Zariski-dense sets of points to Zariski-dense sets. For `d = 1, LGr_E(V, ω) ⊗ k' ≅ ∏_τ ℙ(V_τ) ≅ (ℙ¹)^Σ`.

*Proof sketch.* The splitting of `E ⊗ k'` and of `V ⊗ k'` by idempotents is 0.1–0.2; `ω ⊗ k'` is diagonal because it is `E`-bilinear. An `E ⊗ k'`-stable isotropic `W` of the right rank is `⊕_τ W_τ` with `W_τ` Lagrangian in `V_τ`, which gives the product decomposition functorially in `k'`-algebras. Smoothness, projectivity, dimension and geometric irreducibility follow from the corresponding statements for each factor (products of smooth projective geometrically irreducible varieties) and descend along `k'/k`. Transitivity is factorwise transitivity. Surjectivity of the projection and density: the projection is a product projection over `k'`; for a continuous surjection the image of a dense set is dense. (LV20, §6, p. 30; §4.3, p. 23.) *Needs:* 0.1; 0.2; 3.7; 3.8; SchemeAndStackFoundations Layer 0.

**Checks.**

- `E = ℚ(ζ₈), k = ℚ, d = 1`: dimension `4 = [E:ℚ]`.
- The `S`-unit case of LV20 §4.3: `E = K_v(t₀^{1/m})` of degree `m ≥ 8` over `K_v, d = 1`, so `dim H_v = m ≥ 8`.
- The case of LV20 Lemma 6.2: `E₁ = K(y')_w` of degree `≥ 8` over `K_v` gives a factor of dimension `≥ 4d(d+1)`.

### 3.10 Complex points of a geometrically connected variety are connected

**Lemma.** Let `X` be a scheme locally of finite type over `ℂ`. Then `X` is connected (resp. irreducible) if and only if `X^an` is connected (resp. irreducible), and `π₀(X^an) → π₀(X)` is a bijection. In particular, for a subfield `K ⊆ ℂ` and a geometrically connected `K`-scheme `Y` of finite type (for instance a smooth geometrically connected curve, projective or the complement of finitely many points in a projective one), `Y(ℂ)` with its analytic topology is connected.

*Proof sketch.* Every closed subset of `X` is determined by its trace on the dense set `X(ℂ)`, and closed analytic subsets that are algebraic correspond; connectedness of `X^an` implies that of `X(ℂ)` hence of `X`. Conversely, a connected `X` of finite type over `ℂ` is joined by irreducible curves, and the analytification of an irreducible curve is connected (its normalization is a connected compact Riemann surface minus finitely many points). Apply to `X = Y_ℂ`, connected by hypothesis. (SGA1, Exposé XII, Proposition 2.4 and Corollaire 2.6, pp. 243–244.) *Needs:* ComplexComparisonPartII §C4.5.

### 3.11 The algebraic monodromy group of an abelian-by-finite family and full monodromy (LV20 (3.5), (5.1))

**Definition.** Let `X →f Y' →π Y` be an abelian-by-finite family of relative dimension `d` over a smooth connected complex variety `Y`, and `y₀ ∈ Y(ℂ)`. The Betti local system `𝕍 := R¹(π∘f)_*ℚ` on `Y(ℂ)` has fibre `V_B = H¹_B(X_{y₀}(ℂ), ℚ) = ⊕_{y' ∈ π^{-1}(y₀)} H¹_B(X_{y'}(ℂ), ℚ)`, and parallel transport defines `μ : π₁(Y(ℂ), y₀)^op → GL(V_B)`, with `μ(op δ) = T_δ⁻¹`, transport backwards along the loop `δ`. Here `π₁` uses Mathlib multiplication `p*q=q.trans p`, so forward transport satisfies `T_{p*q}=T_p∘T_q` and inverse transport is a homomorphism on the opposite group. The algebraic monodromy group `Γ ⊆ GL(V_B ⊗ ℂ)` is the Zariski closure of `μ(π₁(Y(ℂ), y₀))`. Each `μ(op δ)` permutes the summands `H¹_B(X_{y'})` according to the inverse of the forward covering monodromy of `π` and preserves the total polarization form `Σ_{y'} ω_{y'}`. The family has full monodromy if `Γ ⊇ ∏_{y' ∈ π^{-1}(y₀)} Sp(H¹_B(X_{y'}(ℂ), ℂ), ω_{y'})`. For a family over a `K`-variety and `ι : K → ℂ`, these notions refer to the base change along `ι`, and the de Rham–Betti comparison identifies `V_B ⊗ ℂ` with `V_ℂ = ℋ_{y₀} ⊗_ι ℂ`, the summands with the factors of `E₀ ⊗_ι ℂ = ℂ^{π^{-1}(y₀)}`, and the polarization pairings with their Tate lines retained. Write `c : V_ℂ ≅ V_B ⊗ ℂ` for integration comparison. With `ℚ(1)` of period `2πi` and the algebraic degree-one trace, `ω_B(c(x),c(y)) = (2πi)·ω_dR(x,y)` componentwise. Thus comparison identifies the symplectic groups and Lagrangian varieties; scalar-valued forms agree after this rescaling.

- `μ : π₁(Y(ℂ), y₀)^op →* GL(V_B), μ(op δ)=T_δ⁻¹`. It is the opposite-group form of the forward local-system representation; its image equals the image of forward transport.
- `Γ`, the Zariski closure of the image of `μ` in `GL(V_B ⊗ ℂ)`.
- The predicate `Γ ⊇ ∏_{y'} Sp(H¹_B(X_{y'}), ω_{y'})`.
- `Γ` normalizes `ℂ^{π^{-1}(y₀)} ⊆ End(V_B ⊗ ℂ)` and preserves `Σ_{y'} ω_{y'}`; hence `Γ` acts on `H_ℂ = LGr_{E₀⊗ℂ}(V_ℂ)`.
- Full monodromy does not depend on `y₀ ∈ Y(ℂ)`.
- Under the de Rham–Betti comparison `V_B ⊗ ℂ ≅ V_ℂ` the summands correspond to the factors of `E₀ ⊗_ι ℂ`, and the component pairings satisfy `ω_B(c(x),c(y)) = (2πi)·ω₀(x,y)` with the stated Tate-period normalization. Their isometry groups and isotropic-subspace varieties therefore correspond.
- If the family has full monodromy then `Γ·h = H_ℂ(ℂ)` for every `h ∈ H_ℂ(ℂ)` (transitivity on the period variety).
- The Legendre family has full monodromy. For a fixed polarized abelian variety `A`
  of dimension `d ≥ 1`, the family `A × Y′ → Y′ → Y` over a nonempty finite étale cover
  has finite permutation monodromy on the summands, so does not have full monodromy.

*Construction.* The local system and its monodromy come from the proper smooth morphism `π∘f` (Ehresmann) and the covering `π`. Mathlib multiplication traverses the right factor first. Thus `T_{p*q}=T_p∘T_q`, and `μ(op p * op q)=T_{q*p}⁻¹=T_p⁻¹∘T_q⁻¹`. The inverse-image subgroup equals the forward-image subgroup. Zariski closure of the abstract subgroup `μ(π₁)` in the algebraic group `GL(V_B ⊗ ℂ)` (ReductiveGroups Layer 3); it is contained in the closed subgroup of elements normalizing the subalgebra `ℂ^{π^{-1}(y₀)}` of `End(V_B ⊗ ℂ)` and preserving `Σω_{y'}`, because `μ(π₁)` is. Full monodromy is a property of the pair (`Γ`, decomposition); it does not depend on `y₀`, since transport along a path conjugates the data. (LV20, §3.2, (3.5), p. 16; §5, (5.1), p. 25.) *Needs:* 0.15; 2.1; 2.10; 3.10; AbelianSchemesAndArithmeticModuli §§A5.6–A5.7; ComplexComparisonPartII §§C5.1–C5.2 (`properDeRhamBetti`, `multiplicativePeriodInterface`, trace and the `2πi` period); Tau Ceti `TauCeti.LocalCoefficientSystem.monodromyRepresentation`; Mathlib `IsCoveringMap.monodromyPerm`; TauCetiRoadmap ReductiveGroups Layer 3; TauCetiRoadmap Completed/UniversalCovers Stage 2; Mathlib `FundamentalGroup.mul_def`.

**Checks.**

- The Legendre family has algebraic monodromy `SL₂`, though its integral image omits `−I`.
- For `Y=ℂ×`, the double cover `t=u²` and a fixed polarized elliptic curve `A`, the
  family `A×Y′` has monodromy swapping the two `H¹(A)` summands. Its algebraic image
  is `C₂`, of order 2 and dimension 0, whereas `Sp₂×Sp₂` has dimension 6.
- A change of base point conjugates the monodromy group by parallel transport and preserves the full-monodromy predicate.
- For noncommuting forward transports `A=[[1,1],[0,1]]` and `B=[[1,0],[1,1]], T_{p*q}⁻¹=B⁻¹A⁻¹` differs from `A⁻¹B⁻¹`. Backward transport is multiplicative on `π₁^op`; treating it as a homomorphism on the ordinary Mathlib `π₁` fails this test.
- The Legendre monodromy is generated, in a suitable integral symplectic basis, by `[[1,2],[0,1]]` and `[[1,0],[−2,1]]`. This group has index 2 in `Γ(2)`, excludes `−I`, and is Zariski dense in `SL₂`; its projective image is `Γ(2)/{±I}`.
- For a trivial cover `Y′=∐_{i=1}^n Y` and the constant family `A×Y′`, both sheet
  transport and the abelian local system are trivial: `Γ=1`. If `d≥1` and `n≥1`,
  the required product has dimension `n·d(2d+1)>0`, so full monodromy fails.
- For an elliptic curve, integration sends the algebraic cup trace of degree one to `2πi` times the integral Betti trace normalization; rescaling the form leaves `Sp₂` and its lines unchanged.
- For the zero abelian variety the constant family has `Γ=1=Sp(0)` and has full monodromy. An empty finite étale cover also gives a vacuous full-monodromy condition.

### 3.12 The `p`-adic period map on a residue disk

**Construction.** In setting `P`, the `p`-adic period map is `Φ_v : Ω_v → H(K_v), Φ_v(y) := T_v(y)^{-1}(F¹ℋ_y ⊗ K_v)`, where `T_v(y)` is the Gauss–Manin transport of 2.9. It satisfies `Φ_v(y₀) = h₀` and, for every `y ∈ Ω_v, T_v(y)` is an isomorphism of `E`-semilinear filtered `φ`-modules `(ℋ_{y₀} ⊗ K_v, φ_{y₀}, Φ_v(y)) ≅ (ℋ_y ⊗ K_v, φ_y, F¹ℋ_y ⊗ K_v)`, semilinear over the transport isomorphism `E₀ ⊗ K_v ≅ E_y ⊗ K_v`.

- `Φ_v : Ω_v → H(K_v), y ↦ T_v(y)⁻¹(F¹ℋ_y ⊗ K_v)`.
- `Φ_v(y₀) = h₀`.
- `Φ_v(y)` is an `(E₀ ⊗ K_v)`-stable Lagrangian subspace of `V_v`.
- `T_v(y) : (V_v, φ_{y₀}, Φ_v(y)) ≅ (ℋ_y ⊗ K_v, φ_y, F¹)` as filtered `φ`-modules, semilinear over `E₀ ⊗ K_v ≅ E_y ⊗ K_v`.
- For `y₁ ∈ Ω_v` the period map based at `y₁` is `Φ_v^{y₁}(y) = T_v(y₁)(Φ_v^{y₀}(y))`, since `T_{y₁,y} = T_{y₀,y} ∘ T_{y₀,y₁}^{−1}`.
- A constant family has constant period map.

*Construction.* `T_v(y)` is semilinear over the ring isomorphism `E₀ ⊗ K_v ≅ E_y ⊗ K_v` and carries `ω₀` to `ω_y` up to that isomorphism, so the preimage of the `E_y`-stable Lagrangian `F¹ℋ_y ⊗ K_v` is an `(E₀ ⊗ K_v)`-stable Lagrangian of the right rank, i.e. a `K_v`-point of `H`. `T_v(y₀) = id` gives `Φ_v(y₀) = h₀`. The compatibility with Frobenius is the transport compatibility of 2.11; the filtration statement is the definition of `Φ_v`. (LV20, §3.4, p. 18; §6, proof of Proposition 5.3, p. 29.) *Needs:* 2.4; 2.5; 2.9; 2.11; 3.8.

**Checks.**

- For a constant family `Φ_v(y)=F¹V` for every `y` in the disk.
- At `y₀, Φ_v(y₀)=F¹V`; at a new base `y₁, Φ_v^{y₁}(y)=T_{y₀,y₁}(Φ_v^{y₀}(y))`.
- For Legendre and a good odd residue characteristic, `Φ_v` is not constant on a residue disk.
- For a constant family `A × 𝒴, Φ_v` is constant with value `h₀`.
- For the Legendre family, `Φ_v(λ)` is the line of `V_v` transported back from `F¹ = ⟨dx/y⟩` at `λ`, and `Φ_v` is not constant on any residue disk.

### 3.13 The complex period map and its equivariant continuation to the universal cover

**Construction.** In setting `P`, let `Ω_ℂ ⊆ Y(ℂ)` be a connected, simply connected open neighbourhood of `y₀` (for `Y = Y_ι^an`). The complex period map is `Φ_ℂ : Ω_ℂ → H_ℂ(ℂ), Φ_ℂ(y) := T_ℂ(y)^{-1}(F¹ℋ_y ⊗ ℂ)`. Let `q : Ỹ → Y(ℂ)` be the universal cover with base point `ỹ₀` over `y₀`. The map `Φ̃ : Ỹ → H_ℂ(ℂ), [γ] ↦ T_γ^{-1}(F¹ℋ_{γ(1)} ⊗ ℂ)` (`T_γ` the parallel transport along the path `γ` from `y₀`), is holomorphic, satisfies `Φ̃(ỹ₀) = h₀`, agrees with `Φ_ℂ ∘ q` on the sheet over `Ω_ℂ` through `ỹ₀`, and is equivariant: `Φ̃(op δ·x) = μ(op δ)·Φ̃(x)` for `op δ ∈ π₁(Y(ℂ), y₀)^op`. Its left deck action prepends `δ` to a path from `y₀`; this is an opposite-group action for Mathlib multiplication.

- `Φ_ℂ : Ω_ℂ → H_ℂ(ℂ)`.
- `Φ̃ : Ỹ → H_ℂ(ℂ)` on the universal cover.
- `Φ̃(ỹ₀) = h₀`.
- `Φ̃(op δ·x)=μ(op δ)·Φ̃(x)`, with the opposite-group left deck action by prepending `δ`.
- `Φ̃` is holomorphic in Plücker charts.
- `Φ̃ = Φ_ℂ ∘ q` on the sheet over `Ω_ℂ` containing `ỹ₀`.
- `Φ̃` takes values in `H_ℂ(ℂ)`, the `(E₀ ⊗ ℂ)`-stable Lagrangians.
- The Legendre period map on the upper half-plane.

*Construction.* On `Ω_ℂ` the transport `T_ℂ(y)` is defined (2.10) and is semilinear over `E₀ ⊗ ℂ ≅ E_y ⊗ ℂ` and symplectic, so `Φ_ℂ` lands in `H_ℂ`, as in the `p`-adic case. Parallel transport in the local system `R¹(π∘f)_*ℂ` depends only on the homotopy class of `γ`, which defines `Φ̃` on the universal cover (Tau Ceti's universal cover as homotopy classes of paths from the base point). Local holomorphy follows from the complex convergence theorem for horizontal sections (2.8) and holomorphic local frames of the Hodge subbundle. Transition between these frames is holomorphic; no appeal to 3.14 is needed. Prepending `δ` to `γ` gives `T_{δ.trans γ}=T_γ∘T_δ` and `Φ̃(op δ·[γ])=T_δ⁻¹Φ̃([γ])=μ(op δ)·Φ̃([γ])`. Two successive prependings `δ` then `ε` prepend `ε`.trans `δ`, representing `δ*ε`; equivalently the deck maps compose according to `π₁^op`. This fixes the left-action convention without changing the monodromy image or its Zariski closure. (LV20, §3.4, p. 18.) *Needs:* 2.8; 2.10; 3.8; 3.11; ComplexComparisonPartII §C0.4; Tau Ceti `TauCeti.UniversalCover`; Mathlib `IsCoveringMap.existsUnique_continuousMap_lifts`; TauCetiRoadmap Completed/UniversalCovers Stage 2; Mathlib `FundamentalGroup.mul_def`.

**Checks.**

- For a constant family the lifted period map is constant.
- On the sheet through the chosen lift of `y₀`, the universal-cover map equals the chart period map composed with the covering projection.
- The Legendre period map is nonconstant; its projective deck action factors through `Γ(2)/{±I}`, so replacing the action by the trivial action fails.
- For the Legendre family and `d = 1, Φ̃` is the map from the upper half-plane cover of `ℙ¹ ∖ {0, 1, ∞}` to `ℙ¹` given by the ratio of the periods of `dx/y`, equivariant for `Γ(2)`. Equivariance here is projective; the integral linear monodromy is the index-two subgroup described in 3.11.

### 3.14 The complex and `p`-adic period maps are given by one tuple of power series over `K`

**Lemma.** In setting `P`, let `r = 2dn` and choose parameters `z = (z_1, …, z_m)` at the reduction of `y₀` as in 2.5 and a frame `v_1, …, v_r` of `ℋ` near it with `v_1, …, v_{dn}` a frame of `F¹ℋ`. Index Plücker coordinates of `Gr`(`V`, dn) by the dn-element subsets `I` of `{1, …, r}`, and let `B_I ∈ K[[z]]` be the `I`-th maximal minor of the `r ×` dn matrix formed by the first dn columns of `Φ^{-1}`, where `Φ ∈ GL_r(K[[z]])` is the formal horizontal frame of 2.6. Then: `(a) α!·B_{I,α} ∈ 𝒪_(v)` for every multi-index `α`; `(b) x ↦ B_I`(px) is a restricted power series over `𝒪_v` and `B_{I₀}`(px) `≡ 1 mod p` for `I₀ = {1, …, dn}`; `(c)` for `y ∈ Ω_v, Φ_v(y)` has Plücker coordinates `(B_I(z(y)))_I`; `(d)` there is `ρ > 0` such that the series `ι(B_I)` converge on `U_ℂ = {|z_i| < ρ}, z` is a biholomorphism from a neighbourhood of `y₀` in `Y(ℂ)` onto a domain containing `U_ℂ`, and `Φ_ℂ(y)` has Plücker coordinates `(ι(B_I)(z(y)))_I` for `z(y) ∈ U_ℂ`; `(e) B_I(0) = δ_{I,I₀}`, the Plücker coordinates of `h₀`.

*Proof sketch.* In the frame `(v_i), T_v(y)` has matrix `Φ(z(y))` (2.9), and `F¹ℋ_y` is spanned by `v_1(y), …, v_{dn}(y)`; hence `T_v(y)^{-1}(F¹ℋ_y)` is the column span of the first dn columns of `Φ(z(y))^{-1}`, whose Plücker coordinates are the maximal minors. `Φ^{-1}` satisfies `∂_k Ψ = Ψ A_k` and has `α!`-integral coefficients (2.6); series with `α!`-integral coefficients form a ring, because (fg)`_γ γ! = Σ_{α ≤ γ}` binom`(γ, α)(f_α α!)(g_{γ−α}(γ−α)!)`, so the minors `B_I` are `α!`-integral. Restrictedness and the congruence follow as in 2.7 from Legendre's bound `v_p(α!) ≤ |α|/(p−1)` with `p > 2`; the congruence `Φ^{-1}`(px) `≡ 1 mod p` gives `B_{I₀}`(px) `≡ 1`, so the coordinates have no common zero on the disk. Complex side: the complex transport has matrix `ι(Φ)(z(y))` near `y₀` (2.10), and algebraic parameters at `y₀` are holomorphic coordinates whose Taylor expansions are the images of the algebraic ones (ComplexComparisonPartII C0), so the same minors give `Φ_ℂ`. (LV20, §3.3, p. 16; §1.2, p. 3.) *Needs:* 2.6; 2.7; 2.8; 2.9; 2.10; 3.12; 3.13; ComplexComparisonPartII §C0.4; Mathlib `Nat.factorization_factorial_le_div_pred`; Mathlib `MvPowerSeries.IsRestricted`; Mathlib `MvPowerSeries`.

**Checks.**

- Constant family: `B_I = δ_{I,I₀}` identically.
- Legendre family near `λ₀ (n = d = 1, r = 2): (B_{{1}}, B_{{2}})` is the first column of `Φ^{-1}`, whose entries satisfy the Picard–Fuchs system of the frame `(dx/y, x dx/y)`.

### 3.15 The Zariski closure of the complex period image contains the monodromy orbit (LV20 Lemma 3.1)

**Lemma.** In setting `P`, assume `Y(ℂ)` is connected, and let `U ⊆ Ω_ℂ` be a nonempty open subset. Then `Γ·h₀ ⊆ Z` for every Zariski-closed subset `Z ⊆ H_ℂ` containing `Φ_ℂ(U)`; that is, `Γ·h₀` is contained in the Zariski closure of `Φ_ℂ(U)`. If the family has full monodromy, `Φ_ℂ(U)` is Zariski dense in `H_ℂ`.

*Proof sketch.* Let `Z` be defined by homogeneous Plücker polynomials `Q_1, …, Q_s`. In a local holomorphic frame of the pulled-back Hodge bundle, `Q_i ∘ Φ̃` is a holomorphic function up to a nowhere vanishing factor; it vanishes on the nonempty open set `q^{-1}(U) ∩` (sheet), hence on the connected manifold `Ỹ` by the identity theorem. So `Φ̃(Ỹ) ⊆ Z`. By equivariance, `μ(δ)·h₀ = Φ̃(δ·ỹ₀) ∈ Z` for all `δ ∈ π₁`. The transporter `{g ∈ GL(V_ℂ) : g·h₀ ∈ Z}` is Zariski closed and contains `μ(π₁)`, hence contains `Γ`. Under full monodromy `Γ·h₀ = H_ℂ(ℂ)` (transitivity on the period variety), so every closed `Z ⊇ Φ_ℂ(U)` is all of `H_ℂ`. (LV20, §3.4, Lemma 3.1, p. 18; §3.4, proof of Lemma 3.1, p. 18.) *Needs:* 0.18; 3.9; 3.10; 3.11; 3.13; ComplexComparisonPartII §C4.5; Mathlib `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`; TauCetiRoadmap ReductiveGroups Layer 3.

**Checks.**

- Constant family: `Γ·h₀ = {h₀} = Φ_ℂ(U)`.
- Legendre family: the closure of `Φ_ℂ(U)` is `ℙ¹`.

### 3.16 A power series vanishing on an open polydisk is zero

**Lemma.** Let `F` be `ℂ` or a complete nontrivially nonarchimedean valued field of characteristic zero, and let `f ∈ F[[z_1, …, z_m]]` converge absolutely on `U = {z ∈ F^m : |z_i| < ε}` for some `ε > 0`. If `f(z) = 0` for all `z ∈ U`, then `f = 0`.

*Proof sketch.* The series defines an analytic function on `U` whose formal multilinear series at 0 has homogeneous terms `f_n` (the degree-`n` parts of `f`). Since the function vanishes near 0, every homogeneous term vanishes at every point: `f_n(y) = 0` for all `y ∈ F^m` (`HasFPowerSeriesAt.apply_eq_zero`, valid over any nontrivially normed field). `F` is infinite, so a polynomial vanishing on `F^m` is zero `(MvPolynomial.funext)`; hence `f_n = 0` for all `n`. (LV20, §3.4, proof of Lemma 3.2, p. 19.) *Needs:* Mathlib `HasFPowerSeriesAt.apply_eq_zero`; Mathlib `MvPolynomial.funext`; Mathlib `HasFPowerSeriesOnBall`; Mathlib `MvPowerSeries`.

**Checks.**

- `Σ z^k/k!` over `ℚ_p` converges on `|z| < p^{−1/(p−1)}` and is nonzero there.
- `z₁z₂` vanishes on the coordinate axes, which contain no open polydisk.
- Excluded case: over trivially valued `ℚ` with `ε=1` the open disk is `{0}`, so `f=z` vanishes there without being zero.

### 3.17 Complex and `v`-adic Zariski closures of a power-series map descend to one `K`-subscheme (LV20 Lemma 3.2)

**Lemma.** Let `K` be a number field with an embedding `ι : K → ℂ` and a finite place `v`, and let `B_0, …, B_N ∈ K[[z_1, …, z_m]]` be such that the series `B_i` converge absolutely without common zero on `U_v = {|z_i|_v < ε_v} ⊆ K_v^m`, and the series `ι(B_i)` converge absolutely without common zero on `U_ℂ = {|z_i| < ε_ℂ} ⊆ ℂ^m (ε_v, ε_ℂ > 0)`. Let `I ⊆ K[x_0, …, x_N]` be the ideal generated by the homogeneous `Q` with `Q(B_0, …, B_N) = 0` in `K[[z]]`, and `Z ⊆ ℙ^N_K` the closed subscheme it defines. Then `I` is a homogeneous prime ideal, `Z` is integral, and `Z ⊗ K_v` (respectively `Z ⊗_ι ℂ`) is the Zariski closure of `B^v(U_v) ⊆ ℙ^N(K_v)` (respectively of `B^ℂ(U_ℂ) ⊆ ℙ^N(ℂ)`); in particular these closures are integral and have the same dimension.

*Proof sketch.* A homogeneous `Q_v ∈ K_v[x]` of degree `e` vanishes on `B^v(U_v)` if and only if `Q_v(B)` vanishes on `U_v`, if and only if `Q_v(B) = 0` in `K_v[[z]]` (vanishing lemma for convergent series). The coefficients of `Q_v(B)` are `K`-linear forms in the coefficients of `Q_v`; the solutions of this system in the finite-dimensional space of degree-`e` forms are cut out by finitely many of the equations, and the solution space of a finite `K`-linear system commutes with the flat base change `K → K_v`. So the vanishing ideal of `B^v(U_v)` is `I ⊗ K_v`; likewise over `ℂ`. The ideal is the kernel of `x_i↦t B_i` into the graded domain `K[[z]][t]`; the same construction over `K_v` or `ℂ` proves primality after base change. Dimensions of a closed subscheme and of its base change agree. The homogeneous ideal `I` is the kernel of the graded map `K[x₀,…,x_N] → K[[z]][t]` sending `x_i` to `t B_i`, hence prime because the target is a domain. The ungraded kernel of `x_i ↦ B_i` need not be homogeneous and is not the justification. (LV20, §3.4, Lemma 3.2, p. 18; §3.4, proof of Lemma 3.2, p. 19.) *Needs:* 3.16; Mathlib `Module.Flat.ker_lTensor_eq`; Mathlib `MvPolynomial.vanishingIdeal`; Mathlib `MvPolynomial.zeroLocus`; AlgebraicModuliForArithmeticGeometry §§1.3, 1.7.

**Checks.**

- `B = (1, z, z²): Z` is the conic `x₀x₂ = x₁²`.
- `B = (1, Σ z^k/k!)` with `ε_v = |p|^{1/(p−1)}: Z = ℙ¹`, since the image is infinite.

### 3.18 Zariski closure of the `p`-adic period image (LV20 Lemma 3.3) and density under full monodromy

**Theorem.** In setting `P`, assume `Y(ℂ)` is connected. There is an integral closed `K`-subscheme `Z ⊆ H` such that `Z ⊗ K_v` is the Zariski closure of `Φ_v(Ω_v)` in `H_v` and `Z ⊗_ι ℂ` is the Zariski closure of `Φ_ℂ(U_ℂ)` for a polydisk `U_ℂ` around `y₀` as in the common series 3.14; `Z ⊗_ι ℂ ⊇ Γ·h₀`. In particular `dim_{K_v}` of the closure of `Φ_v(Ω_v)` is at least the dimension of the Zariski closure of `Γ·h₀`. If the family has full monodromy then `Z = H: Φ_v(Ω_v)` is Zariski dense in `H_v`, and its image under every factor projection of `H_v` (along a decomposition of `E₀ ⊗ K_v` into a product of `K_v`-algebras) is Zariski dense in that factor.

*Proof sketch.* Apply LV20 Lemma 3.2 to the Plücker series `B_I` of the common series 3.14 with `U_v = {|z_i|_v < 1} = (p𝒪_v)^m` (`v` unramified) and `U_ℂ`; `Z` is the resulting integral `K`-subscheme of the Plücker space. `Z ⊆ H`: the ideal of `H` is contained in `I ⊗ K_v ∩ K[x] = I`, because `Φ_v` takes values in `H`. LV20 Lemma 3.1 with `U = z^{-1}(U_ℂ)` gives `Γ·h₀ ⊆ Z ⊗ ℂ`; dimensions agree after base change. Full monodromy: `Γ·h₀ = H_ℂ(ℂ)`, so `Z ⊗ ℂ = H ⊗ ℂ`, hence `Z = H` (a closed subscheme is determined by its base change along a field extension); the factor statement follows from 3.9. (LV20, §3.4, Lemma 3.3, p. 19; §6, proof of Proposition 5.3, p. 29.) *Needs:* 3.9; 3.11; 3.14; 3.15; 3.17.

**Checks.**

- Legendre family: `Z = H = ℙ¹` and `Φ_v` is nonconstant on every residue disk.
- Constant family: `Z = {h₀}`.

### 3.19 On a curve, the `p`-adic period map meets a closed subset not containing its image in finitely many points

**Theorem.** In setting `P`, assume `m = 1` (`Y` is a curve). `(a)` For every Zariski-closed subset `Z' ⊆ H_v` with `Φ_v(Ω_v) ⊄ Z'(K_v)`, the set `{y ∈ Ω_v : Φ_v(y) ∈ Z'(K_v)}` is finite. `(b)` Assume moreover that `Y(ℂ)` is connected, and let `Z_v` be the Zariski closure of `Φ_v(Ω_v)`. If `Z' ⊆ H_v` is closed with `dim Z' < dim Z_v`, then `Φ_v(Ω_v) ⊄ Z'`, so `(a)` applies; under full monodromy `Z_v = H_v`. `(c)` For a decomposition `E₀ ⊗ K_v = E₁ × E'` with factor projection `pr₁ : H_v → H₁ = LGr_{E₁}(V₁, ω₁)`, let `Z₁` be the Zariski closure of `pr₁Φ_v(Ω_v)`; if `B₁ ⊆ H₁` is closed with `dim B₁ < dim Z₁`, then `{y ∈ Ω_v : pr₁Φ_v(y) ∈ B₁(K_v)}` is finite; under full monodromy `Z₁ = H₁`.

*Proof sketch.* `(a)` Choose `y₁` with `Φ_v(y₁) ∉ Z'`. Closed subsets of projective space are cut out by homogeneous forms, so some homogeneous `Q` with coefficients in `𝒪_v` vanishes on `Z'` and not at `Φ_v(y₁)`. `g(x) := Q`(`B`(px)) is a restricted power series over `𝒪_v` in one variable (restricted series form a subring), and `g(x₁) ≠ 0` for `x₁ = z(y₁)/p`, so `g ≠ 0`. `y ↦ z(y)/p` is a bijection `Ω_v ≅ 𝒪_v` and `Φ_v(y) ∈ Z'` forces `g(z(y)/p) = 0`; Strassmann's theorem bounds the number of zeros. `(b)` If `Φ_v(Ω_v) ⊆ Z'` then `Z_v ⊆ Z'` and `dim Z_v ≤ dim Z'`. The full-monodromy statement is LV20 Lemma 3.3 with density. `(c)` Apply `(a)` to `Z' = pr₁^{-1}(B₁)`: if `Φ_v(Ω_v) ⊆ pr₁^{-1}(B₁)`, then `pr₁Φ_v(Ω_v) ⊆ B₁` and `Z₁ ⊆ B₁`, contradicting `dim B₁ < dim Z₁`. Under full monodromy the projection of a dense set is dense (3.9). (LV20, §3.4, after Lemma 3.3, p. 19; §1.2, p. 3.) *Needs:* 3.9; 3.14; 3.18; RestrictedPowerSeries §2.4 (Strassmann bound); Mathlib `MvPowerSeries.IsRestricted.subring`; Mathlib `MvPowerSeries.IsRestricted`.

**Checks.**

- Legendre family, `Z' = {a point}`: only finitely many `λ` in a residue disk have `Φ_v(λ)` equal to a given line.
- The hypothesis `m = 1` is needed: for `m ≥ 2` the preimage of a proper closed subset is in general an analytic subset of positive dimension.

### 3.20 The period variety of a symplectic module of locally constant rank over a finite étale algebra

**Definition and lemma.** Let `k` be a field, `E` a finite étale `k`-algebra, `V` a finitely generated `E`-module and `ω : V × V → E` an `E`-bilinear, alternating, perfect pairing. On each field factor of `E` the module `V` has even dimension; for `d ≥ 0` let `e_d ∈ E` be the idempotent of the product `E_d` of the field factors on which `V` has dimension `2d`. Then `E = ∏_d E_d`, `V = ⊕_d V_d` with `V_d := e_d V` free of rank `2d` over `E_d`, and `ω = ⊕_d ω_d` is an orthogonal sum. Put `ω_tr := tr_{E/k} ∘ ω`, a nondegenerate alternating form on the `k`-space `V` of dimension `Σ_d 2d[E_d:k]`. The period variety `LGr_E(V, ω)` is the closed subscheme of `LGr(V, ω_tr)` whose `A`-points are the Lagrangian `W ⊆ A ⊗_k V` that are `E ⊗_k A`-submodules; when `V` is free of rank `2d` over `E` it is the period variety of 3.8. Then: `(a)` over a field `k' ⊇ k` its points are the `E ⊗ k'`-submodules `W ⊆ V ⊗ k'` that are isotropic for `ω` and have `e_d W` free of rank `d` over `E_d ⊗ k'` for every `d`; `(b)` `W ↦ (e_d W)_d` is an isomorphism `LGr_E(V, ω) ≅ ∏_d LGr_{E_d}(V_d, ω_d)`, the product over the `d` with `E_d ≠ 0`, each factor being the period variety of 3.8 (Lawrence–Venkatesh's `Res^{E_d}_k LGr(V_d, ω_d)`) and the factor with `d = 0` being `Spec k`; `(c)` `LGr_E(V, ω)` is smooth, projective and geometrically irreducible of dimension `Σ_d [E_d:k]·d(d+1)/2`; for a field `k' ⊇ k` over which `E` splits, with `Σ = Hom_k(E, k')`, `V ⊗ k' = ⊕_{τ∈Σ} V_τ` with `(V_τ, ω_τ)` symplectic of dimension `2d(τ)`, where `d(τ) = d` when `τ` factors through `E_d`, and `LGr_E(V, ω) ⊗ k' ≅ ∏_{τ∈Σ} LGr(V_τ, ω_τ)`; `Sp_E(V, ω)(k̄) = ∏_τ Sp(V_τ, ω_τ)(k̄)` acts transitively on its `k̄`-points; `LGr_E(V, ω) ⊗ k' = LGr_{E⊗k'}(V ⊗ k', ω ⊗ k')` for every field `k' ⊇ k`; and for a decomposition `E = E₁ × E₂` the projection `LGr_E(V, ω) → LGr_{E₁}(V₁, ω₁)` is surjective, with a section through any point, and maps Zariski-dense sets of points to Zariski-dense sets.

- The decomposition `E = ∏_d E_d`, `V = ⊕_d V_d` by the dimension of `V` on the field factors of `E`.
- `LGr_E(V, ω)` as a closed subscheme of `LGr`(`V`, tr `∘ ω`), equal to the period variety of 3.8 when `V` is free of constant rank.
- Over a field `k' ⊇ k`, its points: the `ω`-isotropic `E ⊗ k'`-submodules of rank `d` over each `E_d ⊗ k'`.
- `LGr_E(V, ω) ≅ ∏_d LGr_{E_d}(V_d, ω_d)` and, over a splitting field `k'`, `LGr_E(V, ω) ⊗ k' ≅ ∏_τ LGr(V_τ, ω_τ)`.
- Smooth, projective and geometrically irreducible of dimension `Σ_d [E_d:k]·d(d+1)/2`.
- Transitivity of `Sp_E(V, ω)(k̄)`, compatibility with base change, and surjectivity and preservation of density for factor projections.

*Construction.* `E` is a finite product of finite separable field extensions of `k` (0.1–0.2); over each of them `V` is a vector space with a nondegenerate alternating form, hence of even dimension, and grouping the factors by that dimension gives the `E_d`; a finitely generated module of constant rank over a finite product of fields is free. `ω_tr` is nondegenerate as in 3.8. `(a)`: over `k'`, an `E`-stable isotropic `W` splits along the idempotents of `E ⊗ k'` into isotropic pieces `W_τ ⊆ V_τ` of dimension at most `d(τ)` (3.1), and the total dimension `Σ_τ d(τ)` forces equality. `(b)`: the idempotents `e_d` split every `E ⊗ A`-submodule as `W = ⊕_d e_d W`; `ω_tr(e_d x, e_{d'} y) = tr(e_d e_{d'} ω(x, y)) = 0` for `d ≠ d'`, so `W` is isotropic exactly when every `e_d W` is; `(A ⊗ V)/W = ⊕_d (A ⊗ V_d)/e_d W` is locally free exactly when every summand is, and at every point of `Spec A` the summand for `d` has rank at least `d[E_d:k]` by 3.1, so the total rank `Σ_d d[E_d:k]` forces rank `d[E_d:k]` for each `d`; this bijection is functorial in `A`. `(c)` follows from `(b)`, from 3.9 for each factor and from 3.6 for the zero space, products of smooth projective geometrically irreducible varieties being smooth, projective and geometrically irreducible; transitivity and base change are factorwise, and the factor projection is a product projection as in 3.9. (LV20, §6, (6.2) and the product decomposition of the period variety that follows it, p. 30, where `V` has the same rank on every factor; the grouping of the factors by rank is this roadmap's own.) *Needs:* 0.1; 0.2; 3.1; 3.6; 3.8; 3.9; SchemeAndStackFoundations Layer 0; Mathlib `AlgebraicGeometry.Etale`.

**Checks.**

- `E = k × k` and `V = k² × k⁴` with the standard forms: `V` is not free over `E`, so 3.8 does not apply; `LGr_E(V, ω) ≅ ℙ¹ × LGr(k⁴)` has dimension `1 + 3 = 4`, while `LGr(V, ω_tr)` has dimension `6`. An `E`-stable subspace with component dimensions `(0, 3)` has half the total dimension but is not isotropic.
- `E = k × k` and `V = 0 × k²`: the factor with `d = 0` is `Spec k`, and `LGr_E(V, ω) ≅ ℙ¹`.
- For a good model of a family of 2.12 and `y ∈ 𝒴(𝒪)`, `H¹_dR(X_y/K)` with its polarization pairing is such a module over `E_y`, and its Hodge filtration `F¹` is a `K`-point of `LGr_{E_y}(H¹_dR(X_y/K))` (2.12 `(e)`).

### Examples

- A symplectic plane gives `LGr = ℙ¹`; the zero space gives `Spec k`.
- For `E = k × k` and `V = E²` with the standard form, `LGr_E(V, ω) = ℙ¹ × ℙ¹`; the `E`-stable subspace
  `k² × 0` has half the total dimension but component ranks `(2, 0)` and is not a point of the
  componentwise-rank-one Grassmannian.
- The Legendre family has algebraic monodromy `SL₂ = Sp₂` and a nonconstant period map, while a constant
  family has trivial monodromy and constant period maps.

### Dependencies

MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`; Layers LV.0, LV.2; AlgebraicModuliForArithmeticGeometry §§1.3, 1.7; SchemeAndStackFoundations Layer 0; ComplexComparisonPartII §C4.5; AbelianSchemesAndArithmeticModuli §§A5.6–A5.7; ComplexComparisonPartII §§C5.1–C5.2; TauCetiRoadmap ReductiveGroups Layer 3; TauCetiRoadmap Completed/UniversalCovers Stage 2; ComplexComparisonPartII §C0.4; RestrictedPowerSeries §2.4 (Strassmann bound); Mathlib and Tau Ceti as listed under each target.

## Layer LV.4: The finiteness criterion on a residue disk

For a point of the residue disk the crystalline comparison and transport identify each local
representation `ρ_{y', w}` with the fixed `φ`-module at the base point equipped with the filtration given
by the period map. Two filtrations give isomorphic filtered `φ`-modules exactly when they differ by a unit
of the Frobenius centralizer, and these orbits have dimension at most `dim_{K_v} Z(φ^{f_v}) ≤ 4d²`. When
this is smaller than the dimension of the closure of the period image, only finitely many points of the
disk can have local representations in finitely many isomorphism classes. With Faltings's finiteness
lemma this proves Lawrence–Venkatesh's Proposition 3.4 for abelian schemes.

### 4.1 The fibre representations are crystalline with the de Rham cohomology of the fibre as filtered `φ`-module

**Comparison.** In setting `P`, for `y ∈ Y(K) ∩ Ω_v` (such a point extends to an `𝒪_{S_y}`-point of `𝒴` for a finite set `S_y ⊇ S` of places not containing `v`; `S_y = S` when `y ∈ 𝒴(𝒪)`) and a closed point `y'` of `π^{-1}(y)` with residue field `K(y'), X_{y'}` is an abelian variety over `K(y')` with good reduction at the places not above `S_y`, in particular at the places above `v`, and `ρ_{y'} := H¹_et(X_{y'} ×_{K(y')} K̄, ℚ_p)` is a representation of `G_{K(y')}`; for a place `w` of `K(y')` above `v, K(y')_w` is unramified over `K_v`, and `ρ_{y',w}` is the restriction of `ρ_{y'}` to `G_{K(y')_w}`. Then `ρ_{y',w}` is crystalline, and there is an isomorphism of filtered `φ`-modules over `L := K(y')_w, D_cris(ρ_{y',w}) ≅ (H¹_dR(X_{y'} ⊗ L / L), φ_{y',w}, F¹)`, where `D_cris(V) = (V ⊗_{ℚ_p} B_cris)^{G_L}` is the covariant functor, `φ_{y',w}` is the crystalline Frobenius of the good-reduction model `𝒳_{y'} ⊗ 𝒪_L` transported through the Berthelot–Ogus isomorphism (the `(y', w)`-factor of `φ_y` from 2.11), and `F¹` is the Hodge filtration (jumps 0 and 1). The isomorphism is functorial in the abelian scheme and compatible with the polarization pairings.

*Proof sketch.* Since `y` lies in the residue disk it is a point of `𝒴(𝒪_v) ∩ Y(K) = 𝒴(𝒪_(v))` (`𝒴` separated), so it spreads out to `𝒴(𝒪_{S_y})`; the fibre of the good model over the `𝒪_L`-point induced by `y'` is an abelian scheme `𝒳_{y'} ⊗ 𝒪_L` over `𝒪_L = W(k_w)` with generic fibre `X_{y'} ⊗ L` (2.2). The crystalline comparison for its `p`-adic completion (PadicHodgeTheory §§8.1–8.2) gives a `G_L`-equivariant `B_cris`-linear isomorphism `H¹_et ⊗ B_cris ≅ H¹_cris(𝒳_{k_w}/W(k_w)) ⊗ B_cris` compatible with Frobenius and filtrations; the étale cohomology of the rigid generic fibre is that of the algebraic variety `X_{y'} ⊗ L`, and restricting `ρ_{y'}` to `G_L` computes `H¹_et((X_{y'} ⊗ L)_{L̄}, ℚ_p)`. Taking `G_L`-invariants with `B_cris^{G_L} = W(k_w)[1/p] = L` gives `D_cris(ρ_{y',w}) ≅ H¹_cris(𝒳_{k_w}/W(k_w))[1/p]` with its Frobenius, and `dim_L D_cris = 2d`, so `ρ_{y',w}` is crystalline. Because `L` is unramified, `D_cris(ρ)_L = D_dR(ρ)` as filtered spaces (Brinon–Conrad Proposition 9.1.9), and the comparison identifies `D_dR(ρ_{y',w})` with `H¹_dR(X_{y'} ⊗ L/L)` and its Hodge filtration; under this identification the crystalline Frobenius is the Berthelot–Ogus transport of 2.11 (PadicHodgeTheory §§8.1–8.2). (LV20, §3.5, p. 19; BC09, §9.1, Proposition 9.1.9, p. 133.) *Needs:* 1.16; 2.2; 2.11; PadicHodgeTheory §§8.1–8.2; PadicHodgeTheory §§3.2–3.4; PadicHodgeTheory §§8.1–8.2; PadicHodgeTheory §8.3; CrystallineCohomology §CR.2.3; EtaleCohomologyFoundations §§F.2.1–F.2.2, `F`.4; TauCetiRoadmap LocalFieldsRamification Layer 2.

**Checks.**

- A good-reduction elliptic curve `E` over `ℚ_p: D_cris(H¹_et(E_{ℚ̄_p}, ℚ_p)) = H¹_dR(E/ℚ_p)` with `φ` of characteristic polynomial `X² − a_pX + p` and `F¹ = H⁰(E, Ω¹)`, a line.
- For the Tate twist `ℚ_p(−1) = H²_et(ℙ¹): D_cris` is one-dimensional with `φ = p` and the filtration jump in degree 1.

### 4.2 The filtered `φ`-module of a fibre read off from the period map (LV20 (6.6)–(6.7))

**Lemma.** In setting `P`, for `y ∈ Y(K) ∩ Ω_v` (such a point extends to an `𝒪_{S_y}`-point of `𝒴` for a finite set `S_y ⊇ S` of places not containing `v`; `S_y = S` when `y ∈ 𝒴(𝒪)`) and a closed point `y'` of `π^{-1}(y)` with residue field `K(y'), X_{y'}` is an abelian variety over `K(y')` with good reduction at the places not above `S_y`, in particular at the places above `v`, and `ρ_{y'} := H¹_et(X_{y'} ×_{K(y')} K̄, ℚ_p)` is a representation of `G_{K(y')}`; for a place `w` of `K(y')` above `v, K(y')_w` is unramified over `K_v`, and `ρ_{y',w}` is the restriction of `ρ_{y'}` to `G_{K(y')_w}`. Let `(y₀', w₀)` be the pair over `(y₀, v)` corresponding to `(y', w)` under the transport bijection of 2.9, `τ : K(y')_w ≅ K(y₀')_{w₀} =: L₀` the transported field isomorphism, `V₀` the `(y₀', w₀)`-factor of `V_v = ℋ_{y₀} ⊗ K_v` with the restriction `φ₀` of `φ_{y₀}` (`σ_{L₀}`-semilinear), and `pr₀ : H_v → H₀ := LGr_{L₀}(V₀, ω₀)` the factor projection. Then `pr₀Φ_v(y) = T_v(y)^{-1}(F¹H¹_dR(X_{y'} ⊗ K(y')_w))` (LV20 (6.7)), and `D_cris(ρ_{y',w})` transported along `τ` is isomorphic in `MF^φ_{L₀}` to `(V₀, φ₀, pr₀Φ_v(y))`.

*Proof sketch.* The transport `T_v(y)` is semilinear over the ring isomorphism `E₀ ⊗ K_v ≅ E_y ⊗ K_v`, which is the product of the field isomorphisms of the corresponding factors; hence it maps the factor `V₀ τ^{-1}`-semilinearly onto the factor `H¹_dR(X_{y'} ⊗ K(y')_w)` of `ℋ_y ⊗ K_v` and commutes with the factor projections of the period varieties. `Φ_v(y) = T_v(y)^{-1}(F¹ℋ_y ⊗ K_v)` and `F¹` is the product of the factorwise Hodge filtrations, which gives (6.7). `T_v(y)` commutes with Frobenius (2.11), and `τ` commutes with the absolute Frobenii because both fields are unramified over `ℚ_p`; so `T_v(y)` restricted to `V₀` is an isomorphism of filtered `φ`-modules from `(V₀, φ₀, pr₀Φ_v(y))` to the `τ`-transport of `(H¹_dR(X_{y'} ⊗ K(y')_w), φ_{y',w}, F¹)`. Compose with the fibre comparison (4.1). (LV20, §6, (6.7), p. 30; §6, proof of Lemma 6.2, p. 31; §3.5, p. 19.) *Needs:* 2.9; 2.11; 3.8; 3.12; 4.1; PadicHodgeTheory §§3.2–3.4.

**Checks.**

- `π = id: y' = y, E₀ = K`, and the lemma says that `T_v(y)` is an isomorphism `(V_v, φ_{y₀}, Φ_v(y)) ≅ D_cris(ρ_y|G_{K_v})` (LV20 §3.5).
- The Legendre variant family of LV20 §4.2 with `v` inert in `K(t₀^{1/m})`: one factor, `L₀ = K_v(t₀^{1/m})` of degree `m` over `K_v`.

### 4.3 Filtrations with isomorphic filtered `φ`-modules form a Frobenius-centralizer orbit of bounded dimension

**Lemma.** Let `K_v/ℚ_p` be finite unramified of degree `f_v, L ⊇ K_v` finite unramified, `W` a finite-dimensional `L`-vector space with a `σ_L`-semilinear bijection `φ`, and `F, F' L`-subspaces of `W` of the same dimension `k`, viewed as two-step filtrations `W ⊇ F ⊇ 0`. `(a) (W, φ, F) ≅ (W, φ, F')` in `MF^φ_L` if and only if `F' = gF` for some `g ∈ Z(φ)^×`. `(b)` Let `A = Z(φ^{f_v})`, a `K_v`-subalgebra of `End_L(W)` with `dim_{K_v} A ≤ (dim_L W)²`, and `G` its `K_v`-group of units, which acts on the `K_v`-variety `Gr_L(W, k)` of `L`-stable subspaces. Then `Z(φ)^× ⊆ G(K_v)`, so every `F'` as in `(a)` lies in `G(K_v)·F`, and the Zariski closure of `G(K_v)·F` in `Gr_L(W, k)` has dimension `≤ dim_{K_v} A`. `(c)` Consequently, for filtrations `F_1, …, F_s`, the set of `F'` with `(W, φ, F')` isomorphic to one of the `(W, φ, F_i)` is contained in a closed subset of `Gr_L(W, k)` of dimension `≤ dim_{K_v} A`.

*Proof sketch.* `(a)` An isomorphism `(W, φ, F) → (W, φ, F')` is an `L`-linear bijection `g` commuting with `φ` and carrying `F` onto `F'`. `(b) Z(φ) ⊆ Z(φ^{f_v})` and the dimension bound are LV20 Lemma 2.1 in the unramified form 0.6; elements of `A` are `L`-linear, so `G` acts on the `L`-stable Grassmannian; the Zariski closure of an orbit of a `K_v`-group has dimension at most the dimension of the group (the dimension bound of §0.18). `(c)` A finite union of closed sets of dimension `≤ dim A`. (LV20, §3.5, proof of Proposition 3.4, pp. 19–20; §6, proof of Lemma 6.2, p. 31; BC09, §7.3, Definition 7.3.4, p. 98.) *Needs:* 0.3; 0.5; 0.6; 0.18; 3.8; PadicHodgeTheory §§3.2–3.4; SchemeAndStackFoundations Layer 0; TauCetiRoadmap ReductiveGroups Layer 3.

**Checks.**

- For a good-reduction elliptic curve over `ℚ_p`, the distinct-root Frobenius has centralizer dimension 2, exceeding `dim ℙ¹=1`. `A` Frobenius eigenline is fixed by that centralizer; a non-eigenline has an open orbit. Thus openness of the Hodge-line orbit requires the additional non-eigenline hypothesis.
- `K_v = ℚ_{p²}` and `E/ℚ_p` supersingular with `a_p = 0: φ² = −p` is scalar and `dim_{K_v} Z(φ²) = 4`; if `E` is ordinary, `φ²` has distinct eigenvalues and `dim_{K_v} Z(φ²) = 2`.

### 4.4 Finiteness criterion on a residue disk of a curve

**Theorem.** In setting `P`, for `y ∈ Y(K) ∩ Ω_v` (such a point extends to an `𝒪_{S_y}`-point of `𝒴` for a finite set `S_y ⊇ S` of places not containing `v`; `S_y = S` when `y ∈ 𝒴(𝒪)`) and a closed point `y'` of `π^{-1}(y)` with residue field `K(y'), X_{y'}` is an abelian variety over `K(y')` with good reduction at the places not above `S_y`, in particular at the places above `v`, and `ρ_{y'} := H¹_et(X_{y'} ×_{K(y')} K̄, ℚ_p)` is a representation of `G_{K(y')}`; for a place `w` of `K(y')` above `v, K(y')_w` is unramified over `K_v`, and `ρ_{y',w}` is the restriction of `ρ_{y'}` to `G_{K(y')_w}`. Assume `m = 1`. Fix `(y₀', w₀)` over `(y₀, v)`, put `L₀ := K(y₀')_{w₀}`, let `V₀, φ₀, H₀` and `pr₀` be as in 4.2, `Z₀` the Zariski closure of `pr₀Φ_v(Ω_v)` in `H₀`, and `c := dim_{K_v} Z(φ₀^{f_v})` (so `c ≤ 4d²`). Let `𝒮 ⊆ Y(K) ∩ Ω_v` be a set such that, for `y ∈ 𝒮` and `(y', w)` the pair corresponding to `(y₀', w₀)`, the pairs `(K(y')_w, ρ_{y',w})` lie in finitely many isomorphism classes (an isomorphism of pairs is a field isomorphism with a compatible isomorphism of representations). If `c < dim Z₀`, then `𝒮` is finite. If `Y(ℂ)` is connected and the family has full monodromy, then `dim Z₀ = [L₀ : K_v]·d(d+1)/2`, so the hypothesis `c < dim Z₀` holds whenever `[L₀ : K_v] ≥ 8`. Assume `d ≥ 1` throughout this criterion.

*Proof sketch.* Transport of structure: an isomorphism of pairs `(α, ρ₁ ≅ ρ₂)` induces `D_cris(ρ₂) ≅ α_*D_cris(ρ₁)`. After transport to `L₀` by the field isomorphisms `τ` of 4.2, two points of `𝒮` in the same class of pairs give filtered `φ`-modules over `L₀` that differ by transport along an element of `Aut(L₀/ℚ_p)`, a group of order `[L₀ : ℚ_p]`. So the modules `(V₀, φ₀, pr₀Φ_v(y)), y ∈ 𝒮`, lie in finitely many isomorphism classes of `MF^φ_{L₀}`. By 4.3 there are `F_1, …, F_s` with `pr₀Φ_v(y) ∈ ⋃ G(K_v)·F_i` for all `y ∈ 𝒮`, and `B₀ := H₀ ∩ ⋃` closure`(G(K_v)·F_i)` is closed of dimension `≤ c < dim Z₀`. By 3.19 `(c), {y ∈ Ω_v : pr₀Φ_v(y) ∈ B₀}` is finite, and it contains `𝒮`. Under full monodromy `Z₀ = H₀`, which has dimension `[L₀ : K_v]·d(d+1)/2` by 3.9; for `[L₀ : K_v] ≥ 8` this is `≥ 4d(d+1) > 4d² ≥ c`. (LV20, §3.5, proof of Proposition 3.4, p. 20; §6, proof of Lemma 6.2, p. 31.) *Needs:* 0.6; 2.9; 3.9; 3.18; 3.19; 4.2; 4.3.

**Checks.**

- The variant Legendre family of LV20 §4 (`d = 1, L₀` of degree `m ≥ 8`): `c ≤ 4 < m = dim Z₀`.
- `d = 1` and `L₀ = K_v = ℚ_p` (the Legendre family itself): `c = 2 > 1 = dim Z₀`, and the criterion does not apply (LV20 §1.3).
- For `K=ℚ(i)`, `v|3` and Legendre parameter `λ₀=2`, the reduction is supersingular and `K_v/ℚ₃` is unramified quadratic. Then `φ²=−3` is scalar and `c=4>1`; the identity cover alone does not force `c=2`.

### 4.5 Fibres with good reduction and semisimple Galois representation (LV20 Proposition 3.4, for curves)

**Theorem.** In setting `P`, assume `n = 1` (`π = id`, so `X → Y` is a polarized abelian scheme, `E₀ = K` and `H = LGr(V, ω₀)`), `m = 1` and `Y(ℂ)` connected, and write `ρ_y = H¹_et(X_y ×_K K̄, ℚ_p)`. If `dim_{K_v} Z(φ_{y₀}^{f_v}) < dim_ℂ(Γ·h₀)` (LV20 (3.13)), then the set `{y ∈ 𝒴(𝒪) : y ≡ y₀ mod v, ρ_y semisimple}` is finite.

*Proof sketch.* For `y ∈ 𝒴(𝒪), X_y` has good reduction outside `S`, so `ρ_y` has dimension `2d`, is unramified outside `T := S ∪ {places above p}` and pure of weight 1 with integral Frobenius polynomials outside `T` (Layer LV.1). Faltings's finiteness lemma (Layer LV.1) leaves finitely many isomorphism classes of semisimple `ρ_y`, hence finitely many classes of pairs `(K_v, ρ_y|G_{K_v})`. With `(y₀', w₀) = (y₀, v), Z₀` is the closure `Z_v` of `Φ_v(Ω_v)`, and `dim Z_v ≥ dim(Γ·h₀)` by LV20 Lemma 3.3; so `c < dim Z₀` and the finiteness criterion applies. (LV20, §3.5, Proposition 3.4, pp. 19–20; §3.5, proof of Proposition 3.4, p. 20; §1.3, p. 4.) *Needs:* 1.2; 1.16; 3.18; 4.4; NeronModelsAndSemistableAbelianVarieties §5.1.

**Checks.**

- The Legendre family over `K` with `K_v = ℚ_p: dim Z(φ) = 2 > 1 = dim(Γ·h₀) = dim ℙ¹`, so (3.13) fails; this is why Lawrence and Venkatesh pass to abelian-by-finite families.
- `π = id, K_v = ℚ_p` and `φ_{y₀}` with `2d` distinct eigenvalues: `c = 2d`, so under full monodromy (3.13) holds exactly when `d(d+1)/2 > 2d`, i.e. `d ≥ 4`.

### Examples

- For `d = 1` and a local factor of degree `r` over `K_v`, the centralizer bound is `4` and the period
  variety has dimension `r`, so the criterion needs `r > 4`; for general `d` the bound `4d²` against
  `r·d(d+1)/2` is beaten as soon as `r ≥ 8`.

### Dependencies

Layers LV.0, LV.1, LV.2, LV.3; PadicHodgeTheory §§8.1–8.2; PadicHodgeTheory §§3.2–3.4; PadicHodgeTheory §§8.1–8.2; PadicHodgeTheory §8.3; CrystallineCohomology §CR.2.3; EtaleCohomologyFoundations §§F.2.1–F.2.2, `F`.4; TauCetiRoadmap LocalFieldsRamification Layer 2; SchemeAndStackFoundations Layer 0; TauCetiRoadmap ReductiveGroups Layer 3; NeronModelsAndSemistableAbelianVarieties §5.1; Mathlib and Tau Ceti as listed under each target.

## Layer LV.5: Surfaces, mapping class groups and lifted twists

The monodromy theorem for the Kodaira–Parshin family is a statement about the mapping class group of a
punctured surface acting on the homology of its finite covers, so this layer builds the surface topology
it needs. Surfaces carry their topology and orientation as data; classification, genus and homology are
theorems about them. The mapping class group is the group of isotopy classes of orientation-preserving
homeomorphisms fixing the boundary pointwise; Dehn twists act on homology by transvections; pushing a
marked point around a loop gives the Birman exact sequence; capping boundary circles and the surjectivity
of the symplectic representation give the integral realization results used for normal forms. The last
targets lift powers of Dehn twists and point-pushing maps to finite covers and identify the monodromy of a
family of branched covers over a configuration space with lifted point-pushing.

### 5.1 Surfaces with boundary and punctures

**Definition.** A surface is `Σ ∖ P`, where `Σ` is a compact connected oriented Hausdorff second-countable topological 2-manifold with boundary and `P` is a finite subset of its interior. Boundary charts and orientation are actual topological data; genus, Euler characteristic, integral homology and intersection perfectness are consequences, not fields of this structure.

- A surface as a punctured compact connected oriented 2-manifold with boundary.
- The number `n` of punctures.
- A finite disjoint union of connected surfaces obtained by cutting along a simple closed curve or a properly embedded arc, with all boundary and gluing data (GeometricTopology Layer 1). It has one connected component exactly for a nonseparating cut.
- Closed surfaces, the thrice- and four-times-punctured spheres, the torus with one boundary circle.

*Construction.* Form the complement of `P` with its subspace topology and induced oriented manifold-with-boundary atlas. No classification or homology theorem is used to define a surface. (LV20, §8.1, p. 39; FM12, §1.1, p. 18.)

**Checks.**

- The compact annulus with `P` empty is a surface with two boundary components.
- Removing one interior point from an oriented compact torus gives the once-punctured torus with its induced orientation.
- The real projective plane admits no orientation and is excluded.
- The definition includes closed oriented surfaces, annuli and punctured surfaces; their type and homology are provided separately.
- Cutting the equator of `S²` gives two disks, a two-component disjoint union rather than one connected surface.

### 5.2 The Jordan–Schönflies theorem

**Theorem.** Every homeomorphism between two simple closed curves in the plane `ℝ²` extends to a homeomorphism of `ℝ²`. In particular the closure of the bounded complementary component of a simple closed curve is homeomorphic to the closed disk.

*Proof sketch.* Identify `ℝ²` with `ℂ`, so that the two curves `C₁, C₂` are Jordan curves and `f : C₁ → C₂` is the given homeomorphism. The pinned Schoenflies theorem gives homeomorphisms `e₁, e₂` of `ℂ` with `eᵢ(S¹) = Cᵢ`; the map `σ = e₂⁻¹ ∘ f ∘ e₁` is then a homeomorphism of the unit circle `S¹`, and its cone `Homeomorph.sphereCone σ` is a homeomorphism of `ℂ` that agrees with `σ` on `S¹`. Hence `e₂ ∘ Homeomorph.sphereCone σ ∘ e₁⁻¹` restricts to `f` on `C₁`. For the closed-disk statement, the pinned theorem's `eᵢ` also carries the closed unit disk onto `filledHull Cᵢ`, the union of `Cᵢ` and its bounded complementary component. (GX13, Appendix `E`, Theorem `E`.1, p. 160.) *Needs:* Tau Ceti `TauCeti.IsJordanCurve.exists_homeomorph_image_sphere`, `Homeomorph.sphereCone`, `Homeomorph.sphereCone_apply_coe`.

**Checks.**

- For the identity of a Euclidean circle, the identity of the plane is an extension.
- Reflection of the unit circle extends by plane reflection; the boundary map need not preserve orientation.
- A homeomorphism from the unit circle to a Koch snowflake extends over the plane and identifies the closed disk with the closure of its bounded component; boundary smoothness is not required.

### 5.3 Every compact surface can be triangulated (Radó)

**Theorem.** Every compact connected topological surface without boundary is homeomorphic to the geometric realization of a finite two-dimensional simplicial complex in which every edge lies in exactly two triangles and the link of every vertex is a circle. Every compact connected surface `S` with boundary admits such a triangulation (edges in one or two triangles, vertex links circles or arcs) in which `∂S` is a subcomplex.

*Proof sketch.* Closed case: cover the surface by finitely many closed quadrilaterals in charts and use Jordan–Schönflies to modify them until any two meet in finitely many arcs and points; the resulting graph subdivides the surface into disks, which are triangulated. Boundary case: `∂S` has a collar (Brown’s collaring theorem; locally the half-plane charts are collars), so capping each boundary circle by a disk gives a closed surface `Ŝ` in which the capping circles are tame; run the closed-case argument with these circles in the graph, and remove the open capping disks. (GX13, Appendix `E`, Theorem `E`.3 and its proof, pp. 161–163.) *Needs:* 5.1; 5.2; Tau Ceti `IsLocallyCollared.isCollared` (Brown’s collaring theorem, pinned library).

### 5.4 Classification of compact surfaces

**Theorem.** Every closed connected orientable surface is homeomorphic to the connected sum of a sphere with `g ≥ 0` tori, for a unique `g`; every compact connected orientable surface is obtained from a closed one by removing `b ≥ 0` open disks with disjoint closures, and the pair `(g, b)` determines it up to homeomorphism. Consequently two surfaces (in the sense of 5.1) are homeomorphic by an orientation-preserving homeomorphism if and only if they have the same type `(g, b, n)`.

*Proof sketch.* For a closed compact topological surface use Gallier–Xu Appendix `E`: finite coordinate disks; straighten the finite boundary graph using plane Jordan–Schönflies; subdivide polygonal faces to obtain a finite triangulation. Boundary surfaces require collars and a compatible extension (5.7). View the triangulation as a finite polygon cell complex. Elementary operations P1 (subdivide an edge) and P2 (split a face along a new edge), and their inverses, preserve the realized surface. GX13 Lemma 6.1 eliminates adjacent `aa⁻¹`, reduces inner vertices and merges faces. Isolate one boundary contour at a time. Pair consistently oriented sides into commutators (handles); inconsistent pairs form crosscaps. In the oriented case only the handle form remains. Compute `χ=2−2g−b` for the resulting handle polygon. Boundary count and `χ` determine `g`, so the normal form is unique up to homeomorphism. Punctures are the removed marked points, not additional boundary charts. (FM12, §1.1, Theorem 1.1, p. 18; GX13, Lemma 6.1 and Theorem 6.1, pp. 92–98; Appendix `E`, Theorem `E`.3, pp. 161–163.) *Needs:* 5.1; 5.3; TauCetiRoadmap GeometricTopology Layer 1; TauCetiRoadmap AlgebraicTopology Stage 4.

**Checks.**

- The torus has genus 1 and `H₁ ≅ ℤ²`.
- A compact Riemann surface is a closed orientable surface, and its genus is half the rank of `H₁`.

### 5.5 Duality and the intersection form on a compact oriented surface

Compared with AlgebraicTopology Stage 6’s smooth-manifold formulation, this target gives the same duality for topological surfaces via a triangulation, and the explicit integral intersection form used by lifted twists.

**Theorem.** Let `S` be a compact oriented topological surface with boundary `∂S`, with fundamental class `[S] ∈ H₂(S, ∂S; ℤ)`. Cap product with `[S]` gives isomorphisms `H^k(S; ℤ) ≅ H_{2−k}(S, ∂S; ℤ)` and `H^k(S, ∂S; ℤ) ≅ H_{2−k}(S; ℤ)`. The intersection form `î : H₁(S; ℤ) × H₁(S; ℤ) → ℤ, î(x, y) = ⟨D_rel^{−1}(x) ∪ D_abs^{−1}(j y), [S]⟩`, where `D_rel : H¹(S,∂S)→H₁(S), D_abs : H¹(S)→H₁(S,∂S)` and `j : H₁(S)→H₁(S,∂S)`, is bilinear and alternating, its radical is the image of `H₁(∂S)`, it is perfect when `∂S = ∅, H₁(S; ℤ) ≅ Hom(H₁(S, ∂S; ℤ), ℤ)`, and it is invariant under orientation-preserving homeomorphisms. For transverse oriented simple closed curves it is the signed count of intersection points.

*Proof sketch.* Lefschetz duality for compact `R`-oriented manifolds with boundary (cap product with the relative fundamental class) and the universal coefficient theorem, using that `H₀` and `H₁` of a surface are free. Alternation is graded commutativity of cup product in degree one. Naturality of cap products gives invariance under orientation-preserving homeomorphisms. The geometric count follows from the local computation at a transverse intersection. (Hat02, Theorem 3.43, p. 254; Theorem 3.30, p. 241; Proposition 3.38, p. 250.) *Needs:* 5.1; TauCetiRoadmap AlgebraicTopology Stage 6.

### 5.6 Homology, type and intersection form of an oriented surface

**Lemma.** For an oriented surface `Σ ∖ P` of type `(g,b,n), χ = 2−2g−b−n`. If `b+n=0, H₁(−;ℤ) ≃ ℤ^(2g)`; otherwise `H₁ ≃ ℤ^(2g+b+n−1)`. The intersection form has a standard unimodular symplectic rank-`2g` summand and a radical of rank `max(b+n−1,0)`; in particular it is perfect when `b+n≤1`.

- The genus `g`.
- The number `b` of boundary circles.
- `χ(S) = 2 − 2g − b − n`, computed from singular homology.
- The algebraic intersection form `î` on `H₁(S; ℤ)`, alternating.
- `î` is perfect when `b + n ≤ 1`.

*Proof sketch.* Apply classification to the capped compact surface to define genus and boundary count; choose its finite polygon/CW model. The cellular chain computation gives the handle basis and the boundary/peripheral generators, with their single sum relation when there are boundary components or punctures. Apply Poincaré–Lefschetz duality. Handles intersect in standard pairs; boundary and peripheral loops form the radical. Removing punctures is modeled by replacing each with a small boundary circle. (FM12, §1.1, Theorem 1.1, p. 18.) *Needs:* 5.1; 5.4; 5.5; TauCetiRoadmap AlgebraicTopology Stage 4; TauCetiRoadmap AlgebraicTopology Stage 6.

**Checks.**

- Annulus: `H₁=ℤ`, zero intersection form, `χ=0`.
- Once-punctured torus: `H₁=ℤ²` with a perfect alternating form, `χ=−1`.
- Thrice-punctured sphere: `H₁=ℤ²`, zero form, `χ=−1`.

### 5.7 Annular neighbourhoods and cutting

**Theorem.** Let `S` be a compact oriented topological surface. `(i)` Every simple closed curve `α` in the interior of `S` has a closed regular neighbourhood `N` with an orientation-preserving homeomorphism `S¹ × [−1, 1] → N` carrying `S¹ × {0}` onto `α`; any two such are isotopic relative to `α`. (ii) Cutting `S` along `α` yields a finite disjoint union `S_α` of compact connected surfaces with two new boundary circles and a quotient map `S_α → S` identifying them; cutting along a properly embedded arc gives the analogous boundary arcs and gluing map; homeomorphisms of `S` preserving `α` lift to `S_α`. Conversely a homeomorphism of `S_α` descends precisely when it preserves the pairs identified by the gluing map (it may exchange the two new boundary circles).

*Proof sketch.* Triangulate `S` (Radó) and move `α` by a small isotopy into the 1-skeleton of a subdivision (Schönflies in the charts); the closed star of `α` in the second barycentric subdivision is a regular neighbourhood, an annulus because `S` is orientable (a Möbius band would be nonorientable). Uniqueness of regular neighbourhoods up to isotopy gives the isotopy statement. Cutting removes the interior of `N` and reattaches two boundary copies of `α`. (FM12, §1.3, p. 38; §3.1.1, pp. 67–68; GX13, Appendix `E`, p. 163.) *Needs:* 5.1; 5.3; TauCetiRoadmap GeometricTopology Layer 1.

**Checks.**

- Cutting the equator of `S²` gives two disks with one new boundary circle each; gluing them recovers `S²`.
- Cutting a properly embedded diameter in a disk gives two disks; the arc cut is separating.
- Cutting a nonseparating curve on a torus gives one annulus with two new boundary circles.

### 5.8 Oriented simple closed curves

**Definition.** An oriented simple closed curve in `S` is an embedding `S¹→int(S)`, up to ambient isotopy and orientation-preserving reparameterization. Its class in integral `H₁` is induced by the standard orientation of `S¹`. Separating means that the complement of its image is disconnected. Essential/nonperipheral is a separate predicate: a disk-bounding embedded circle is still a simple closed curve.

- The oriented embedding/isotopy quotient, without an essentialness condition.
- The induced oriented integral `H₁` class.
- The complement of the image is disconnected.
- Reverse the parameter orientation; the homology class changes sign and separation is unchanged.
- Map by an orientation-preserving homeomorphism, compatibly with `H₁` and separation.
- The finite disjoint union of connected surfaces from cutting along the image, with its boundary and gluing data.

*Construction.* Use topological embeddings of the oriented circle. Form the isotopy quotient using the annular neighbourhoods of 5.7, and show its image, separation and homology class are well-defined. (LV20, §8.3, p. 42.) *Needs:* 5.1; 5.6; 5.7.

**Checks.**

- A horizontal circle on the oriented torus is nonseparating and represents a primitive `H₁` class.
- The boundary of a small disk is a separating simple closed curve with homology class zero; it is inessential, not excluded from the definition.
- A figure-eight immersion is not an embedding and does not define a simple closed curve.
- Orientation reversal and ambient isotopy have the stated effects; self-intersection excludes an immersion.

### 5.9 The mapping class group

**Definition.** For a surface `S, Mod(S)` is the group of isotopy classes of orientation-preserving homeomorphisms of `S` that restrict to the identity on `∂S`, isotopies being required to fix `∂S` pointwise; homeomorphisms may permute the punctures. For `x` in the interior, `S*` denotes `S` with the marked point `x` (equivalently `S ∖ {x}` with the new puncture fixed), and `Mod(S*)` the corresponding group of classes fixing `x`. `Mod(S)` acts on `H₁(S; ℤ)` preserving `î` (the symplectic representation `Ψ`), on the set of isotopy classes of simple closed curves, and, through `Out(π₁(S))`, on the set of isomorphism classes of finite coverings of `S`.

- `Mod(S) = Homeo⁺(S, ∂S)`/isotopy rel `∂S`.
- `Mod(S*)` for a marked interior point `x`.
- `Ψ : Mod(S) → Aut(H₁(S; ℤ), î)`.
- The action on isotopy classes of simple closed curves.
- The action on isomorphism classes of finite coverings of `S` via `Out(π₁ S)`.
- `Forget : Mod(S*) → Mod(S)`, filling in the marked point; surjective.
- `Mod(D²) = 1` (Alexander lemma) and `Mod`(annulus) `= ℤ`.

*Construction.* Homeomorphisms isotopic relative to `∂S` induce the same map on `H₁`, on isotopy classes of curves and on conjugacy classes of homomorphisms `π₁(S) → G`, so the actions factor through `Mod(S)`. The action on coverings: `f` sends the class of a covering `p : Z → S` to the class of `f ∘ p : Z → S`; in terms of monodromy this is precomposition with the outer automorphism `(f⁻¹)_*` of `π₁(S)`. (FM12, §2.1, printed p. 46 (PDF p. 56); §1.3.2, printed p. 40 (PDF p. 50).) *Needs:* 5.1; 5.4; 5.6; Tau Ceti `TauCeti.CoveringSpace.monodromyEquivalence`; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- The boundary-fixed mapping class group of a disk is trivial.
- The boundary-fixed mapping class group of an annulus is `ℤ`, with its Dehn twist corresponding to 1.
- The mapping class group of the three-punctured sphere allowing permutations is `Sym(3)`; its pure subgroup is trivial. These two groups must not be identified.
- The pure mapping class group of the thrice-punctured sphere is trivial (Farb–Margalit §3.6).
- `Mod` of an annulus is `ℤ`, generated by the twist map.

### 5.10 Change of coordinates for simple closed curves

**Lemma.** Let `S` be a surface. `(a)` Two nonseparating simple closed curves in `S` are related by an orientation-preserving homeomorphism of `S` fixing `∂S` and the punctures. `(b)` Two ordered pairs `(a, b)`, (a', `b'`) of simple closed curves meeting transversally in exactly one point, with the same algebraic intersection sign if orientations on the curves are prescribed, are related by such a homeomorphism. `(c)` If `S` is closed of genus `g`, there is a geometric symplectic basis: simple closed curves `a_1, b_1, …, a_g, b_g` with `a_i ∩ b_i` one transverse point and all other pairs disjoint, whose classes form a symplectic basis of `H₁(S; ℤ)`; any two such systems are related by a homeomorphism. `(d)` Every nonseparating simple closed curve a admits a simple closed curve `b` meeting it transversally once.

*Proof sketch.* Cut `S` along the given curves; the cut objects are finite disjoint unions. Match their connected components with the same type and boundary labels; by 5.4 each matched pair is homeomorphic, respecting the boundary circles coming from the curves. Glue back: choose the homeomorphism compatibly with the gluing maps on the boundary circles (a homeomorphism of a circle is isotopic to a rotation or a reflection, and orientations are prescribed). `(c)` and `(d)` follow from `(a), (b)` and the standard picture on the connected sum of tori. (FM12, §1.3.2, printed p. 40 (PDF p. 50).) *Needs:* 5.4; 5.7; 5.8; 5.9; TauCetiRoadmap GeometricTopology Layer 1.

**Checks.**

- On the torus, the curves `(1, 0)` and `(1, k)` are related by `T^k` in the other coordinate.
- A separating and a nonseparating curve are not related.
- A separating cut is compared component by component with matching gluing labels; the equator cut on the sphere has two disk components.

### 5.11 Dehn twists

**Definition.** For a simple closed curve `α` in a surface `S`, a regular neighbourhood `N ≅ S¹ × [0, 1]` whose chart preserves the model orientation `dt∧dθ`, and the twist map `T(θ, t) = (θ + 2πt, t)` of the annulus, the Dehn twist `T_α` is `φ ∘ T ∘ φ⁻¹` on `N` and the identity outside `N`. The model orientation is that induced from the positively oriented plane by `(θ,t)↦(1+t)e^(iθ)`; annulus charts used for point-pushing in 5.19 have this same orientation. Its class `T_a ∈ Mod(S)` depends only on the isotopy class a of `α`; `T_{f(a)} = f T_a f⁻¹` for `f ∈ Mod(S)`; twists about disjoint curves commute; `T_a = 1` when a bounds a disk or a once-punctured disk.

- `T_a ∈ Mod(S)` for an isotopy class a of simple closed curves.
- `f T_a f⁻¹ = T_{f(a)}`.
- `T_a T_b = T_b T_a` when a and `b` are disjoint.
- `T_a = 1` if a bounds a disk or a once-punctured disk.
- `T_α` is supported in any prescribed regular neighbourhood of `α`.
- `∏ T_{e_i}^{m_i}` for pairwise disjoint curves `e_i`.
- The twists about the two standard curves of the torus.

*Construction.* Well-definedness from the uniqueness of regular neighbourhoods up to isotopy. Conjugation formula: `f T_α f⁻¹` is the twist in the neighbourhood `f(N)` of `f(α)`. Disjoint curves have disjoint neighbourhoods, so the twists commute; a twist in the neighbourhood of a curve bounding a (once-punctured) disk is isotopic to the identity by the Alexander lemma. (FM12, §3.1.1, p. 68.) *Needs:* 5.1; 5.6; 5.7; 5.8; 5.9.

**Checks.**

- A twist about a curve bounding a disk or a once-punctured disk is identity in `Mod(S)`.
- A twist about the core of the annulus is not identity when both boundary circles are fixed pointwise.
- For `f` orientation-preserving, `T_{f(a)}=f T_a f⁻¹`, whereas reversing the surface orientation changes the twist direction.
- On the torus with `î(a,b)=1` and ordered basis `(a,b)`, `T_b` has matrix `[[1,0],[1,1]]`, and `T_a` has matrix `[[1,−1],[0,1]]`.
- The boundary twist of a once-punctured disk is trivial in `Mod`.

### 5.12 Action of Dehn twists and multitwists on homology

**Lemma.** Let `S` be a surface and `b` an oriented simple closed curve. For every `x ∈ H₁(S; ℤ)` and `k ∈ ℤ, Ψ(T_b^k)(x) = x + k·î(x, b)·[b]`. Consequently, for pairwise disjoint oriented simple closed curves `e_1, …, e_r` and integers `m_i`, the multitwist `∏ T_{e_i}^{m_i}` acts by `x ↦ x + Σ_i m_i î(x, e_i)[e_i]`; in particular it is unipotent, and it is the identity on the `î`-orthogonal of span`{[e_i]}`.

*Proof sketch.* The twist is supported in an annulus `N` around `b`. Represent `x` by a cycle transverse to `b`; each transverse crossing of `b` is replaced by an arc that runs once around `N`, which changes the cycle by `±[b]` with the sign of the crossing. Summing over crossings gives `x + î(x, b)[b]` for `k = 1`; iterate, using `î(b, b) = 0`. For disjoint curves the twists commute and `î(e_i, e_j) = 0`, so the formulas compose additively. (FM12, §6.3, Proposition 6.3, p. 176.) *Needs:* 5.1; 5.5; 5.6; 5.8; 5.10; 5.11; TauCetiRoadmap AlgebraicTopology Stage 2; TauCetiRoadmap AlgebraicTopology Stage 6.

**Checks.**

- On `S_g` with a geometric symplectic basis, `T_{b_1}` sends `a_1` to `a_1 + b_1` when `î(a_1,b_1)=1` and fixes the other basis vectors (Farb–Margalit Proposition 6.3).
- A separating curve has class in the radical of the intersection form, so its twist acts trivially on `H₁`. Its class is zero on a closed surface; it need not vanish on a surface with several boundary components (the annulus core is a counterexample).
- With `dt∧dθ` on the model annulus and `î(a,b)=1`, the torus matrices are `Ψ(T_a)=[[1,−1],[0,1]]` and `Ψ(T_b)=[[1,0],[1,1]]`; reversing the annulus orientation reverses these twist signs.

### 5.13 Primitive homology classes are represented by simple closed curves

**Lemma.** Let `g ≥ 1`. A nonzero class of `H₁(S_g; ℤ)` is represented by an oriented simple closed curve if and only if it is primitive; a simple closed curve is nonseparating if and only if its class is nonzero, and then its class is primitive. The same holds on a closed surface with one puncture or with one boundary circle (where `H₁` is identified with that of the closed surface), and every class of `H₁` is a sum of classes of simple closed curves.

*Proof sketch.* Farb–Margalit's topological Euclidean algorithm: write the class in a geometric symplectic basis and reduce the coordinates by twists, which preserve simplicity. A nonseparating curve has a dual curve meeting it once (change of coordinates), so its class pairs to 1 with an integral class and is primitive; a separating curve bounds a subsurface and is null-homologous. One puncture or one boundary circle: the inclusion into the capped surface induces an isomorphism on `H₁` and simple closed curves can be isotoped off the cap. (FM12, §6.2, Proposition 6.2, p. 173.) *Needs:* 5.1; 5.6; 5.8; 5.10; 5.12.

**Checks.**

- `(2, 0) ∈ H₁(T²)` is not represented by a simple closed curve; `(2, 3)` is.
- On `S_2` the class `a_1 + a_2` is represented by a simple closed curve.

### 5.14a Euclidean and hyperbolic closed-surface models

**Construction.** Construct the Euclidean and hyperbolic polygon models: for a closed oriented surface of genus one, the square model `ℝ²/ℤ²`; for each genus `g≥2`, a regular geodesic `4g`-gon in `ℍ²` with angle `π/(2g)` at every vertex and the side pairings of the oriented handle polygon. Prove that all vertices form one vertex cycle with angle sum `2π`, that the side-pairing group acts freely and properly discontinuously, and that its quotient is the genus-`g` surface. The polygon translates give a covering by `ℍ²`, its contractible universal cover. Prove that in the genus-`g≥2` deck group the centralizer of every nonidentity element is infinite cyclic.

*Construction.* Use FuchsianOrbifolds Layer 2 for geodesic polygons and the Poincaré side-pairing theorem. Verify its vertex-cycle, side-identification, translated-interior no-overlap and local-finiteness hypotheses for this polygon, and identify the quotient by 5.4. In the closed case cocompactness excludes parabolics and freeness excludes elliptics, so every nonidentity deck transformation has a hyperbolic axis. A commuting element preserves its two endpoints; the orientation-preserving subgroup fixing those endpoints consists of translations along the axis. Discreteness makes the centralizer an infinite cyclic translation subgroup. The square construction uses the translation lattice directly. (FM12 §1.1, Theorem 1.2 and pp. 21–23; FuchsianOrbifolds Layer 2 polygon theorem.) *Needs:* 5.4; TauCetiRoadmap FuchsianOrbifolds Layer 2; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- The square torus has universal cover `ℝ²` and deck group `ℤ²`; its nontrivial centralizers are not cyclic, so the centralizer assertion needs `g≥2`.
- For genus two, the regular octagon has angle `π/4`, one vertex cycle of total angle `2π`, and universal cover `ℍ²`.
- Genus zero has universal cover `S²`; no Euclidean or hyperbolic polygon in this construction gives its metric.

### 5.15 Oriented surfaces other than the sphere are aspherical

**Theorem.** Let `S` be a connected oriented surface of finite type (compact, possibly with boundary, minus finitely many interior points) that is not a sphere. Then the universal cover of `S` is contractible; in particular `π_n(S) = 0` for `n ≥ 2, S` is a `K(π₁(S), 1)` and `π₁(S)` is torsion-free.

*Proof sketch.* For a closed surface, 5.14a identifies the universal cover as `ℝ²` in genus one and `ℍ²` in genus at least two, both contractible. A surface with nonempty boundary or punctures deformation retracts onto a finite graph, whose universal cover is a tree. A finite-dimensional `K(G, 1)` has torsion-free fundamental group. (Hat02, Example `1B`.2, p. 88; Example `1B`.14, p. 93.) *Needs:* 5.4; 5.14a; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- The disk and the plane have contractible universal covers despite positive Euler characteristic.
- `S²` is excluded: `π₂(S²)=ℤ`. Orientation excludes `ℝP²`, whose universal cover is `S²` and whose fundamental group has torsion.
- A closed genus-two surface has noncompact universal cover `ℍ²`; classification of compact surfaces alone does not identify that cover.

### 5.16 Surface groups of negative Euler characteristic have trivial centre

**Theorem.** Let `S` be a connected surface of finite type with `χ(S) < 0`. Then the centralizer of every nontrivial element of `π₁(S)` is infinite cyclic; in particular `π₁(S)` has trivial centre.

*Proof sketch.* For closed `S`, 5.14a constructs its compact hyperbolic polygon model and proves the cyclic-centralizer assertion for its deck group. For boundary or punctures, `S` retracts onto a finite graph of rank at least two; a nontrivial element acts by translation on an axis in its universal-cover tree, and its centralizer is the cyclic subgroup of translations of that axis. In either case the group is noncyclic, so its centre is trivial. This does not require a complete finite-area metric on a surface with boundary. (FM12, §1.1, Theorem 1.2, p. 21, and the discussion of centralizers, p. 23.) *Needs:* 5.4; 5.14a; 5.15.

**Checks.**

- On the closed genus-two surface, a nontrivial loop has an infinite cyclic centralizer in the polygon deck group.
- A once-punctured torus retracts to a rank-two graph; an element and its primitive root act on the same tree axis.
- The torus has centre `ℤ²`; the strict inequality `χ(S)<0` is necessary.

### 5.17 The evaluation fibration of the homeomorphism group

**Theorem.** Let `S` be a surface and `x` a point of its interior, and give the group `Homeo⁺(S, ∂S)` of orientation-preserving homeomorphisms fixing `∂S` pointwise the compact-open topology. The evaluation map `E : Homeo⁺(S, ∂S) → int(S), φ ↦ φ(x)`, is a locally trivial fibre bundle with fibre `Homeo⁺(S, ∂S ∪ {x})`. Equivalently, every motion of the marked point along a path in `int(S)` extends to an isotopy of `S` fixed near `∂S`, depending continuously on the path.

*Proof sketch.* For a small disk `U` around a point `y` of `int(S)` choose, continuously in `u ∈ U`, homeomorphisms `φ_u` supported in a slightly larger disk with `φ_u(y) = u` (push the disk radially). Then `(u, ψ) ↦ φ_u ∘ ψ` is a homeomorphism from `U × E^{−1}(y)` onto `E^{−1}(U)`; translate by a homeomorphism taking `x` to `y`. Lifting paths along `E` gives the isotopy extension. (FM12, §4.2.3, proof of Theorem 4.6, pp. 104–105.) *Needs:* 5.1; 5.7.

### 5.18 Contractibility of the identity component (Hamstrom)

**Theorem.** Let `S` be a surface of finite type that is not homeomorphic to `S², ℝ²`, the closed disk `D²`, the torus `T²`, the closed annulus, the once-punctured disk or the once-punctured plane. Then the identity component `Homeo₀(S)` of the group of homeomorphisms of `S` fixing `∂S` pointwise is contractible; in particular it is simply connected.

*Proof sketch.* Apply Hamstrom’s theorem in the compact-open topology; its contractibility gives `π₁(Homeo₀)=1`. For the Birman sequence only the `χ(S)<0` cases are used. Teichmüller-space contractibility alone does not prove this assertion about the homeomorphism group. (FM12, §1.4.3, Theorem 1.14, p. 45.) *Needs:* 5.1.

### 5.19 The point-pushing homomorphism

**Construction.** Let `S` be a surface and `x` an interior point. For a loop `α` in `S` based at `x`, extend the motion of `x` along `α` to an isotopy `φ_t` of `S` fixed near `∂S` (isotopy extension for points) and let `Push(α) ∈ Mod(S*)` be the class of `φ_1`, regarded as a homeomorphism of `S` fixing `x`. `Push(α)` depends only on the homotopy class of `α`, and `Push : π₁(S, x) → Mod(S*)` is a homomorphism (with the composition convention fixed by the path-concatenation convention of Mathlib's fundamental group). Its image lies in the kernel of `Forget : Mod(S*) → Mod(S)`, and `Push(α)` acts on `π₁(S, x)` by conjugation by `α`.

Conventions: annulus charts preserve the `dt∧dθ` orientation fixed in 5.11. Mathlib’s `FundamentalGroup.mul_def` makes `α * β` traverse `β` first. `Push(α)` is the endpoint mapping class of an isotopy moving the marked point along `α`; it acts on based loops by `γ ↦ α * γ * α^{−1}`, which traverses `α^{−1}`, then `γ`, then `α`.

- `Push : π₁(S, x) →* Mod(S*)`.
- `Push(α)` is the class of the end map of any isotopy extending the motion of `x` along `α`.
- `Forget (Push α) = 1`.
- With Mathlib multiplication `p*q=q.trans p`, endpoint point-pushing acts on based loops by `γ ↦ α*γ*α⁻¹`; equivalently the path `α⁻¹` followed by `γ` followed by `α`.
- `Push(α)` acts trivially on `H₁(S)` and on `H₁(S ∖ {x})` when `S` is closed.
- On the torus `Push` is trivial.

*Construction.* Isotopy extension for a point in the interior of a surface gives `φ_t`. Independence of the choices: the evaluation map Homeo`(S, ∂S) → S ∖ ∂S, f ↦ f(x)`, is a locally trivial fibre bundle with fibre Homeo`(S*, ∂S)`; the connecting map of its homotopy sequence is `Push`, which is therefore well defined on `π₁(S, x)` and a homomorphism (Farb–Margalit §4.2). `φ_1` is isotopic to the identity in `S` by construction, so `Forget(Push(α)) = 1`; tracking the base point along the isotopy shows that `φ_1` acts on `π₁(S, x)` by conjugation by `α`. (FM12, §4.2, Theorem 4.6, p. 102.) *Needs:* 5.9; 5.11; 5.17; TauCetiRoadmap GeometricTopology Layer 1; TauCetiRoadmap AlgebraicTopology Stage 8; Mathlib `FundamentalGroup.mul_def`.

**Checks.**

- The constant loop pushes to identity.
- Every loop on the torus pushes to identity in its once-marked mapping class group, using the translation isotopy.
- On a closed genus-two surface, pushing a nontrivial simple loop gives a nontrivial mapping class in the forgetful kernel, although its action on `H₁` is identity.
- `S = S_{0,3}`, with `α` oriented so that its left push-off a bounds the old once-punctured disk: `T_a=1` and `Push(α)=T_b⁻¹`, where `b` encloses that puncture and `x`. Reversing `α` gives `T_b`.
- `S` a torus: `Push` is trivial (`π₁` is abelian and the fibration has a section), so the injectivity statement of the Birman sequence needs `χ(S) < 0`.

### 5.20 The Birman exact sequence and pushes of simple loops

**Theorem.** Let `S` be a surface with `χ(S) < 0` and `x` an interior point. Then `1 → π₁(S, x) → Mod(S*) → Mod(S) → 1` (`Push`, then `Forget`) is exact. For a simple loop `α` at `x, Push([α]) = T_a T_b⁻¹`, where `a` and `b` are the simple closed curves in `S ∖ {x}` obtained by pushing `α` off itself to the left and to the right; a and `b` are nonseparating in `S ∖ {x}` if and only if `α` is nonseparating in `S`.

*Proof sketch.* Exactness at `Mod(S*)`: a class in the kernel of `Forget` is isotopic to the identity in `S`, and the track of `x` is a loop `α` whose push is that class (up to inversion); `Forget` is surjective because a homeomorphism can be isotoped to fix `x`. Injectivity: `Push(α)` acts on `π₁(S, x)` by conjugation by `α`, and `π₁(S)` has trivial centre when `χ(S) < 0`. The formula for simple loops: the isotopy pushing `x` once around `α` is supported in the annulus between a and `b`, where it equals `T_a T_b⁻¹`; nonseparation is read off from the complement of the annulus. (FM12, §4.2, Theorem 4.6, p. 102; §4.2, Fact 4.7, p. 103; §4.2, p. 104.) *Needs:* 5.9; 5.11; DGFloer Layer 1 item 2; 5.16; 5.17; 5.18; 5.19; TauCetiRoadmap AlgebraicTopology Stage 8; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- `S = S_{0,3}` and `α` a loop around one puncture: a bounds a once-punctured disk, so `Push(α) = T_b⁻¹` with `b` enclosing that puncture and `x`.
- For `S` closed of genus `≥ 2` and `α` nonseparating, `Push(α)` is a nontrivial element acting trivially on `H₁(S)`.

### 5.21 Capping boundary circles and forgetting points are surjective on mapping class groups

**Lemma.** Let `S` be a surface and `S'` the surface obtained by capping a boundary circle `β` with a once-marked disk. Then `1 → ⟨T_β⟩ → Mod(S) → Mod(S', p) → 1` is exact (`Mod(S', p)` fixing the marked point `p`). Consequently, capping all boundary circles with disks induces a surjection `Mod(S) → Mod(Ŝ)` onto the mapping class group of the capped surface, compatible with the maps on `H₁`.

*Proof sketch.* The capping sequence is Farb–Margalit Proposition 3.19. Forgetting the marked points is surjective (Birman exact sequence, right-hand map), and a composite of surjections is surjective. The inclusion `S ⊆ Ŝ` is equivariant, which gives the compatibility on `H₁`. (FM12, §3.6.2, Proposition 3.19, p. 89.) *Needs:* 5.9; DGFloer Layer 1 item 2; 5.20.

**Checks.**

- Capping the torus with one boundary circle gives `Mod(T°) → Mod(T²) = SL₂(ℤ)`, surjective.

### 5.21a Integral symplectic generation

**Theorem.** For `g≥1`, let `(a_i,b_i)` be the standard symplectic basis of `ℤ^(2g)` with `ω(a_i,b_j)=δ_ij`. The integral transvections `x↦x+ω(v,x)v` for `v=a_i`, `v=b_i`, and `v=a_i+a_(i+1)` (`1≤i<g`) generate `Sp(2g,ℤ)`.

*Proof sketch.* Perform integral symplectic row reduction using the Euclidean algorithm, obtaining generation by elementary symplectic matrices. Identify the Burkhardt generators in these coordinates: a transvection on one handle, a rotation `(x_i,y_i)↦(y_i,−x_i)`, a mix `(x_i,y_i,x_j,y_j)↦(x_i−y_j,y_i,x_j−y_i,y_j)`, and adjacent swaps of the two handle pairs. The rotation is `T_(a_i) T_(b_i) T_(a_i)` and the adjacent mix is `T_(a_i) T_(a_(i+1)) T_(a_i+a_(i+1))^(-1)`. Conjugating mixes by handle rotations gives elementary shears between adjacent handles; three such shears, with a sign rotation, give each adjacent swap. Swaps and rotations give all elementary symplectic matrices. (FM12 §6.1.1, Theorem 6.1 and Burkhardt generators, pp. 171–172; §6.3, first proof of Theorem 6.4, pp. 177–180.) *Needs:* Mathlib integer gcd and the Euclidean algorithm; integral matrix algebra.

**Checks.**

- In genus one the two generators are `[[1,1],[0,1]]` and `[[1,0],[−1,1]]`, generating `SL₂(ℤ)`.
- In genus two, `T_(a_1+a_2) T_(a_1)^(-1) T_(a_2)^(-1)` has off-diagonal shear entries `+1` between the two handles.
- Omitting all `a_i+a_(i+1)` for `g≥2` leaves only the product of the handle groups; it cannot mix the handles and is a proper subgroup.

### 5.22 Surjectivity of the symplectic representation

**Theorem.** For `g ≥ 1` the symplectic representation `Ψ : Mod(S_g) → Sp(2g, ℤ)` is surjective.

*Proof sketch.* By FM12 Proposition 6.3 the twists about curves in a geometric symplectic basis and about the curves `a_i + a_{i+1}` map to symplectic transvections. Their inverses have the convention of 5.21a, whose integral generation theorem gives all of `Sp(2g,ℤ)`. (FM12, §6.3, Theorem 6.4, p. 177.) *Needs:* 5.10; 5.12; 5.13; 5.21a.

**Checks.**

- `g = 1: Mod(T²) ≅ SL₂(ℤ)`, generated by the images of the two standard twists.
- For genus two, twists representing `a_1+a_2` mix the two handle summands; the basis-curve twists alone preserve them.
- Capping one boundary circle preserves `H₁`; the surjection of 5.21 therefore also realizes every integral symplectic matrix from that surface.

### 5.23 The configuration fibration of a surface and its fundamental groups

**Lemma.** Let `S` be a connected oriented surface without boundary and `F(S) := {(x, y) ∈ S × S : x ≠ y}` with `p(x, y) = y`. Then `p` is a locally trivial fibre bundle with fibre `S ∖ {y}`, and for `y₀ ≠ x₀` the sequence `π₁(S ∖ {y₀}, x₀) → π₁(F(S), (x₀, y₀)) → π₁(S, y₀) → 1` (the first map `x ↦ (x, y₀)`) is exact; its image `Γ̄` is normal, and conjugation by `π₁(F(S))` preserves the conjugacy class `c` of a small loop around `y₀` in `S ∖ {y₀}`. For `S = Y` closed of genus `g ≥ 1` the first map is injective. For `S` of genus `g ≥ 1` closed, `π₁(S ∖ {y₀}, x₀)` is free on classes `x_1, x_1', …, x_g, x_g'` such that a small loop around `y₀` is conjugate to `[x_1, x_1'] ⋯ [x_g, x_g']`, and `H₁(S ∖ {y₀}) → H₁(S)` is an isomorphism.

*Proof sketch.* Local triviality: for `y` in a disk `D` around `y₀` choose homeomorphisms `h_y` of `S` supported in a slightly larger disk, continuous in `y`, with `h_y(y₀) = y`; then `(x, y) ↦ (h_y⁻¹ x, y)` trivializes `p` over `D`. Apply the bundle-to-Serre-fibration bridge and the homotopy exact sequence of DGFloer Layer 1 item 2. In low degrees this gives surjectivity on `π₁` because the fibre is path connected, exactness in the middle by lifting null-homotopies. The monodromy of the bundle along a loop is a homeomorphism of the fibre that is the identity near the end at `y₀` up to isotopy, so it preserves the peripheral class `c`. Injectivity for closed `S` of genus `≥ 1: π₂(S) = 0`, since the universal cover of `S` is a plane (or by the free-group structure of `π₁` of the punctured surface). Presentation: by the classification, `S` is a `4g`-gon with edge word `∏ [a_i, b_i]`; removing an interior point of the 2-cell, the punctured surface deformation retracts onto the wedge of `2g` circles, whose fundamental group is free (van Kampen), and the boundary of the 2-cell reads `∏[x_i, x_i']`. (LV20, §7.3, proof of Lemma 7.4, p. 38; §5, p. 26.) *Needs:* 5.1; 5.4; 5.6; DGFloer Layer 1 item 2; 5.15; TauCetiRoadmap GeometricTopology Layer 1; TauCetiRoadmap AlgebraicTopology Stage 1; TauCetiRoadmap AlgebraicTopology Stage 8; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- `S = ℂ ∖ {0}: F(S) → S` has fibre `ℂ ∖ {0, y}`, with `π₁` free of rank 2.
- `g = 1: π₁(T² ∖ {pt})` is free on two generators `x, x'` and the puncture loop is `[x, x']`.

### 5.24 Lifting homeomorphisms to covers

This specializes the supplied lifting criterion to invertible maps and fixes the uniqueness and deck-transformation ambiguity needed for mapping class actions.

**Theorem.** Let `p : Z → Y` be a connected finite covering of a connected, locally path-connected, semilocally simply connected space, `y₀ ∈ Y`, with monodromy `ρ : π₁(Y, y₀) → Sym(p^{−1}(y₀))`. A homeomorphism `f` of `Y` with `f(y₀) = y₀` lifts to a homeomorphism of `Z` covering `f` if and only if `ρ ∘ f_*` is conjugate to `ρ` in `Sym(p^{−1}(y₀))` (equivalently `f_*` preserves the conjugacy class of the subgroup `p_*π₁(Z, z₀)`). Two lifts differ by a deck transformation, and if the centralizer of the image of `ρ` in `Sym(p^{−1}(y₀))` is trivial the lift is unique. The same holds for a homeomorphism of `Y` moving `y₀` along a path, after transport along the path, and for compactified branched covers of surfaces away from the branch points.

*Proof sketch.* Apply the lifting criterion to `f ∘ p : Z → Y`, which lifts through `p` exactly when `(f ∘ p)_*π₁(Z) ⊆ p_*π₁(Z)` up to the choice of base point in the fibre, i.e. when `f_*` preserves the conjugacy class; apply it to `f^{−1}` for the inverse. Lifts agreeing at one point agree everywhere, so the lifts form a torsor under the deck group, which is the centralizer of the monodromy image. (Hat02, Proposition 1.33, p. 61; Proposition 1.34, p. 62.) *Needs:* TauCetiRoadmap Completed/UniversalCovers Stage 2; Tau Ceti `TauCeti.CoveringSpace.monodromyEquivalence`.

### 5.25 Lifting powers of Dehn twists to finite coverings

**Lemma.** Let `S` be a surface, `Z° → S` a connected finite covering of degree `n` with monodromy `Cov : π₁(S, s₀) → Sym(F)` (`F` the fibre), and `e` a simple closed curve in `S`. Let `n_e` be the order of `Cov(e)` and `(d_1, …, d_k)` its cycle type. Then the preimage of `e` is a disjoint union of simple closed curves `e_1, …, e_k`, with `e_i` of degree `d_i` over `e`; `T_e^{n_e}` fixes the isomorphism class of the covering, and the homeomorphism `∏_i T_{e_i}^{n_e/d_i}` (twists supported in the preimages of a regular neighbourhood of `e`) lifts `T_e^{n_e}`. If the centralizer of the image of `Cov` in `Sym(F)` is trivial, this is the only lift. The same holds for the compactified (branched) coverings when `S` is a punctured closed surface and the twists are supported away from the punctures.

*Proof sketch.* The preimage of an annulus `N` around `e` is a disjoint union of annuli `N_i`, with `N_i → N` the connected `d_i`-fold covering of annuli, whose core curve `e_i` maps with degree `d_i`. On `N_i`, the twist `T^{n_e/d_i}` of the core covers `T^{n_e}` on `N`: in the coordinates `(θ, t) ↦ (d_i θ, t)`, the map `(θ, t) ↦ (θ + 2π(n_e/d_i)t, t)` covers `(θ, t) ↦ (θ + 2πn_e t, t)`, and both are the identity near the boundary circles, so the lift extends by the identity. Lifts of a homeomorphism differ by deck transformations, i.e. by elements of the centralizer of the monodromy image, which is trivial by assumption. Branched case: the twists are supported away from the branch points, so the lift extends over the filled-in points. (LV20, §8.3, p. 42.) *Needs:* 5.8; 5.9; 5.11; 5.24; Mathlib `IsCoveringMap.monodromyPerm`; Mathlib `IsCoveringMap.liftHomotopy`; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- The double cover of the four-times-punctured sphere by a four-times-punctured torus, with `e` enclosing two punctures: `Cov(e) = 1, k = 2`, and `T_e` lifts to `T_{e_1}T_{e_2}`.
- An `Aff(q)`-cover and a curve with `Cov(e)` a `q`-cycle: `k = 1`, and `T_e^q` lifts to `T_{e_1}`.

### 5.26 Monodromy of families of branched covers over configuration spaces

**Lemma.** Let `Σ` be a closed oriented surface, `B ⊂ Σ` finite, `S = Σ ∖ B` with `χ(S) ≤ −1` (so `χ(S ∖ {y}) < 0`), and `F(S) → S` the configuration fibration. Let `𝒵° → F(S)` be a finite covering and, for `y ∈ S`, let `Z_y` be the compact surface obtained by filling in the punctures of the covering `Z°_y → Σ ∖ (B ∪ {y})` (the branched covering of `Σ`). Then: `(a) ⋃_y Z_y` is a locally trivial fibre bundle `𝒵̄ → S` with fibre `Z_{y₀}`; `(b)` for a loop `γ` at `y₀`, the monodromy of `𝒵̄` along `γ` is represented by a homeomorphism `h_γ` of `Z_{y₀}` that lifts a homeomorphism `φ_γ` of `Σ` fixing `B ∪ {y₀}` whose class in `Mod(Σ ∖ (B ∪ {y₀}))` is `Push(γ)` (for `S* = S` with marked point `y₀`); `(c)` consequently the monodromy action of `π₁(S, y₀)` on `H₁(Z_{y₀}; ℤ)` is given by lifts of point-pushing maps; if the lift of `Push(γ)` is unique (trivial centralizer of the monodromy of `Z°_{y₀}`), the action is the lifted action, and in general it differs from a chosen lift by a deck transformation.

*Proof sketch.* Isotopy extension: the loop `γ` extends to an isotopy `φ_t` of `Σ` fixing `B` with `φ_t(y₀) = γ(t)`, which trivializes `F(S)` over `γ` by `(x, t) ↦ (φ_t(x), γ(t))`. Lift the trivialization to `𝒵°` by the homotopy lifting property of coverings, starting from the identity at `t = 0`; the end map `h_γ°` is a homeomorphism of `Z°_{y₀}` lifting `φ_1`. A homeomorphism of punctured-disk coverings that lifts a homeomorphism of the base extending over the puncture extends over the filled-in points; this gives `h_γ` on `Z_{y₀}` and the local triviality `(a)`. `φ_1` represents `Push(γ)` by definition of the push map; the monodromy of the homology local system of `𝒵̄` is induced by `h_γ`. Two lifts of `φ_1` differ by a deck transformation of `Z°_{y₀}`. (LV20, §8.2.3, p. 41; FM12, §4.2, Theorem 4.6, p. 102.) *Needs:* 5.20; 5.23; 5.24; 5.25; Tau Ceti `TauCeti.LocalCoefficientSystem.monodromyRepresentation`; Mathlib `IsCoveringMap.liftHomotopy`; TauCetiRoadmap AlgebraicTopology Stage 2; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- The Legendre family: `Σ = ℙ¹(ℂ), B = {0, 1, ∞}, Z_λ` the double cover branched at `{0, 1, λ, ∞}`.
- The Kodaira–Parshin family: `B = ∅, Σ = Y(ℂ)` of genus `≥ 2, Z_y` the `Aff(q)`-covers branched at `y`.

### Examples

- The boundary-fixed mapping class group of a disk is trivial and that of an annulus is `ℤ`, generated
  by the Dehn twist about its core.
- The mapping class group of the thrice-punctured sphere (punctures may be permuted) is `Sym(3)`; its pure
  subgroup is trivial.
- On a torus with `î(a, b) = 1`, the twist about `a` sends `[b]` to `[b] + î(b, a)[a] = [b] − [a]` (the sign
  convention of the Conventions section), and the two standard twists generate `SL₂(ℤ) = Sp₂(ℤ)`.
- Every loop on the torus pushes to the identity; on a closed surface of genus two, pushing a simple
  nonseparating loop gives a nontrivial mapping class acting trivially on homology.

### Dependencies

DGFloer Layer 1 item 2 (fibration exact sequence, component actions and relative-CW lifting); TauCetiRoadmap FuchsianOrbifolds Layer 2; TauCetiRoadmap GeometricTopology Layer 1; TauCetiRoadmap AlgebraicTopology Stage 4; TauCetiRoadmap AlgebraicTopology Stage 6; TauCetiRoadmap Completed/UniversalCovers Stage 2; TauCetiRoadmap AlgebraicTopology Stage 2; TauCetiRoadmap AlgebraicTopology Stage 8; TauCetiRoadmap AlgebraicTopology Stage 5; TauCetiRoadmap AlgebraicTopology Stage 1; Mathlib and Tau Ceti as listed under each target.

## Layer LV.7: Rational points on the base of an abelian-by-finite family

For a general abelian-by-finite family over a curve the local factors need not be large. The proportion
`size_v` of geometric points of the fibre lying in short Frobenius orbits measures this, and the layer
proves that the rational points with `size_v < 1/(d+1)` are finite. Such a point always has a local
factor of degree at least eight. If its representation there is not simple, a minimal subrepresentation
and the average Hodge weight produce a Frobenius-stable subspace meeting the Hodge filtration in at least
half its dimension; general position for at least five Lagrangians makes such filtrations a proper
closed subset of the period variety, so these bad points are finite. The simple fibres are handled by
the finiteness criterion together with Faltings's finiteness lemma.

### 7.1 The proportion of small Frobenius orbits (LV20 Definition 5.2)

**Definition.** Let `K` be a number field, `v` a finite place and `E` a nonempty finite set with a continuous action of `G_K` that is unramified at `v` (the inertia groups at the places of `K̄` above `v` act trivially). For an arithmetic Frobenius `Frob_v` at a place of `K̄` above `v, size_v(E) :=` #`{e ∈ E : the ⟨Frob_v⟩-orbit of e has fewer than 8 elements}` / #`E`. It does not depend on the choice of place above `v` or of Frobenius. For a nonempty finite étale `K`-scheme `Z, size_v(Z) := size_v(Z(K̄))`. Extending the finite-permutation proportion to the empty set by rational division assigns value zero; this total-function convention supplies no arithmetic finiteness assertion for empty fibres. In setting Q the hypothesis `n ≥ 1` supplies nonemptiness in every fibre. If `f : E → E'` is a `G_K`-equivariant map all of whose fibres have the same cardinality, then `size_v(E) ≤ size_v(E')` (LV20 (5.3)).

- `size_v(E) ∈ ℚ` for a nonempty finite `G_K`-set unramified at `v`.
- Independence of the place above `v` and of the Frobenius.
- `size_v(E) ≤ size_v(E')` for an equivariant map with fibres of constant cardinality.
- `0 ≤ size_v(E) ≤ 1`.
- `size_v` of a nonempty finite étale `K`-scheme through its `K̄`-points.
- For `Z = Spec E` with `E` a nonzero finite étale algebra unramified at `v: size_v(Z) = Σ_{[E_w : K_v] < 8} [E_w : K_v] / [E : K]`, the sum over the factors `E_w` of `E ⊗_K K_v`.
- A single `k`-cycle: size 1 if `k < 8`, else 0.

*Construction.* Two choices of Frobenius are conjugate by some `g ∈ G_K` modulo inertia; `g` maps the small-orbit elements for one choice bijectively onto those for the other. (5.3): all fibres having the same cardinality `c > 0, f` is surjective and #`E = c·`#`E'`. The orbit of `e` maps onto the orbit of `f(e)`, so small-orbit elements of `E` lie over small-orbit elements of `E'`, and `#small(E) ≤ c·#small(E')`. (LV20, §5, Definition 5.2, p. 25; §5, (5.3), p. 25.) *Needs:* Mathlib `IsArithFrobAt`; Tau Ceti `NumberField.exists_isArithFrobAt`; TauCetiRoadmap LocalFieldsRamification Layer 2.

**Checks.**

- A single 7-cycle has `size_v=1`; a single 8-cycle has `size_v=0`.
- A disjoint union of one fixed point and one 8-cycle has `size_v=1/9`, not 1/2.
- An 8-cycle mapping to a singleton is equivariant with constant fibre size and gives `0≤1` in the monotonicity inequality.
- `E = 𝔽_{q^k}`-points of a set permuted by Frobenius as a single `k`-cycle: `size_v(E) = 1` if `k < 8` and 0 otherwise.
- For `E = Υ ⊆ (ℤ/N)^{2g}` and `E → Υ` with fibres of constant size (8.14), `size_v(E) ≤ size_v(Υ)`.
- On the empty permutation set the total function is zero; the arithmetic proportion requires a nonempty set.

### 7.2 Frobenius orbits on geometric points are the places above `v`

**Lemma.** Let `E` be a finite étale `K`-algebra unramified at the finite place `v`, and fix a place `v̄` of `K̄` above `v`. The `⟨Frob_v⟩`-orbits on `Hom_K(E, K̄)` are in bijection with the factors `E_w` of `E ⊗_K K_v` (the pairs `(i, w)` with `E = ∏ E_i` and `w` a place of `E_i` above `v`), the orbit of `(i, w)` having `[E_w : K_v]` elements; in particular `Σ_w [E_w : K_v] = [E : K]`.

*Proof sketch.* Completion at `v̄` identifies the decomposition group `D_{v̄}` with `G_{K_v}` and `Hom_K(E_i, K̄)` with `Hom_{K_v}(E_i ⊗ K_v, K̄_v) = ⊔_{w|v} Hom_{K_v}(E_{i,w}, K̄_v)` as `D_{v̄}`-sets. `G_{K_v}` acts transitively on `Hom_{K_v}(E_{i,w}, K̄_v)`, a set with `[E_{i,w} : K_v]` elements; since `E_{i,w}/K_v` is unramified, the action factors through the unramified quotient, topologically generated by `Frob_v`, so the `⟨Frob_v⟩`-orbits are the `G_{K_v}`-orbits. (LV20, §6, proof of Lemma 6.1, p. 32; §6, (6.1), p. 30.) *Needs:* 0.1; Mathlib `IsArithFrobAt`; TauCetiRoadmap LocalFieldsRamification Layer 2.

**Checks.**

- `E = K(√a)` with `v` inert: one orbit of size 2.
- `E = K × K`: two fixed points.

### 7.3 Finite surjective morphisms preserve dimension

**Lemma.** Let `f : X → Y` be a finite surjective morphism of schemes of finite type over a field. Then `dim X = dim Y`, and `f` maps every closed subset `Z ⊆ X` onto a closed subset of the same dimension. In particular, if `M/k` is a finite splitting extension, the base-change projection `X_M → X` is finite surjective and preserves dimensions of closed subsets and their images. A projection to only some factors of a product has no such dimension guarantee.

*Proof sketch.* Finite morphisms are closed and have finite fibres; by going up for integral extensions, chains of irreducible closed subsets lift and descend, so dimension is preserved on every closed subset and its image. (Stacks, Tag `0ECG` (Lemma 29.45.9).) *Needs:* SchemeAndStackFoundations Layer 0.

### 7.4 General position for tuples of Lagrangians (LV20 Lemma 6.4)

**Lemma.** Let `(V, ω)` be a symplectic space of dimension `2d ≥ 2` over a field `k` of characteristic zero and `r ≥ 5`. Let `E_r ⊆ LGr(V, ω)^r` be the set of tuples `(F_1, …, F_r)` of Lagrangians (over `k̄`) for which some subspace `0 ≠ W ≠ V` satisfies `dim(F_j ∩ W) ≥ dim(W)/2` for all `j`. Then `E_r` is Zariski closed and `E_r ≠ LGr(V, ω)^r`; in particular `dim E_r < r·d(d+1)/2`.

*Proof sketch.* Closedness: in `Gr(V) × LGr(V, ω)^r` (`Gr(V)` the disjoint union of the Grassmannians `Gr(V, w), 0 < w < 2d`) the conditions `dim(F_j ∩ W) ≥ ⌈w/2⌉` are rank conditions on the tautological bundles, hence closed; `E_r` is the image of this closed set under the projection, which is proper because `Gr(V)` is projective. In a symplectic basis `(e_i, e_i')` with `⟨e_i, e_i'⟩ = 1` take `F_1 = span(e_i), F_2 = span(e_i'), F_3 = span(e_i + e_i'), F_4 = span(e_i + 2i·e_i')`; these are Lagrangian and pairwise transverse (`2i ≠ 1` in characteristic zero). If `W` works for `F_1, …, F_4`, then `W = (W ∩ F_1) ⊕ (W ∩ F_2)` with both summands of dimension `dim W/2`, and likewise for `F_3, F_4`; the projections along `F_1 ⊕ F_2` give isomorphisms `W ∩ F_3 ≅ W ∩ F_1` and `W ∩ F_3 ≅ W ∩ F_2`, so `Φ_{12;3} : F_1 → F_2 (e_i ↦ e_i')` maps `W ∩ F_1` onto `W ∩ F_2`, and similarly `Φ_{12;4} (e_i ↦ 2i·e_i')`. Hence `W ∩ F_1` is stable under `Φ_{12;4}⁻¹Φ_{12;3}`, which is diagonal with the distinct eigenvalues `(2i)⁻¹`; so `W ∩ F_1` is spanned by a subset of the `e_i, W ∩ F_2 = Φ_{12;3}(W ∩ F_1)`, and there are finitely many candidates `W_1, …, W_M`. For each proper nonzero `W_s` the set of Lagrangians `F` with `dim(F ∩ W_s) ≥ dim(W_s)/2` is a proper closed subset of `LGr(V, ω)`: otherwise every pair of transverse Lagrangians `L, L'` would split `W_s` as `(W_s ∩ L) ⊕ (W_s ∩ L')` with equal dimensions, and letting `L'` run over the graphs of symmetric maps into `L` (which can send a given nonzero vector anywhere in `L`) forces `L ⊆ W_s` and symmetrically `L' ⊆ W_s`, so `W_s = V`. `LGr(V, ω)(k)` is Zariski dense (it contains an affine space), so some `F_5 ∈ LGr(V, ω)(k)` avoids these finitely many proper closed subsets; `(F_1, …, F_5, F_6, …, F_r) ∉ E_r` for any `F_6, …, F_r`. (LV20, §6, Lemma 6.4, p. 33; §6, proof of Lemma 6.4, p. 33; §6, proof of Lemma 6.4, p. 34.) *Needs:* 3.1; 3.2; MetaplecticAutomorphicForms §0.9a, `exists_lagrangianComplement`; 3.4; 3.5; 3.6; 3.7; 7.3; AlgebraicModuliForArithmeticGeometry §§1.3, 1.7; SchemeAndStackFoundations Layer 0.

**Checks.**

- `d = 1` (lines in a plane): `W` is a line and the condition says `W = F_j` for all `j`, so `E_r` is the small diagonal, of dimension `1 < r`.
- The explicit `F_1, …, F_4` of Lawrence and Venkatesh for `d = 2: span(e₁, e₂), span(e₁', e₂'), span(e₁ + e₁', e₂ + e₂'), span(e₁ + 2e₁', e₂ + 4e₂')`.
- A tuple repeating one Lagrangian lies in `E_r`: take that Lagrangian for `W`. General position requires distinct transverse data.

### 7.5 Lagrangians meeting a Frobenius-stable subspace in half its dimension (LV20 Lemma 6.3)

**Lemma.** Let `K_v` be a field of characteristic zero, `L_w/K_v` a cyclic extension of degree `r ≥ 5` with generator `σ_w, (V, ω)` a symplectic `L_w`-space of dimension `2d`, and `φ : V → V` a bijective `σ_w`-semilinear map that is a similitude: `ω(φx, φy) = c·σ_w(ω(x, y))` for some `c ∈ K_v^×`. Let `H_w := LGr_{L_w}(V, ω)`, a `K_v`-variety of dimension `r·d(d+1)/2`. There is a Zariski-closed `B_w ⊂ H_w` with `dim B_w < dim H_w` such that every Lagrangian `L_w`-subspace `F ∈ H_w(K_v)` for which some `φ`-stable `L_w`-subspace `0 ≠ W ≠ V` satisfies `dim_{L_w}(F ∩ W) ≥ dim_{L_w}(W)/2` lies in `B_w(K_v)`.

*Proof sketch.* Over the finite splitting field `M=L_w, V ⊗_{K_v} M = ⊕_{i=1}^r V_i` along the embeddings `τ_i = τ_1 ∘ σ_w^{−(i−1)}` of `L_w`; the `M`-linear map `φ ⊗ 1` maps `V_i` onto `V_{i+1}`, so `ψ_i := (φ ⊗ 1)^{i−1} : V_1 ≅ V_i` are similitudes. By 3.9, `F ↦ (ψ_i⁻¹(F_i))_i` identifies `H_w ⊗ M` with `LGr(V_1, ω_1)^r`. `A φ`-stable `W` gives `W ⊗ M = ⊕ W_i` with `ψ_i⁻¹(W_i) = W_1` for all `i` (the cyclic identification `V_r → V_1` is not used), and `dim(F_i ∩ W_i) = dim_{L_w}(F ∩ W)`; so the image of `F` lies in `E_r` of LV20 Lemma 6.4. Let `B_w` be the image of `E_r` under the finite surjection `H_w ⊗ M → H_w`; it is closed by 7.3 and has dimension `dim E_r < r·d(d+1)/2`. (LV20, §6, Lemma 6.3, p. 33; §6, proof of Lemma 6.3, p. 33.) *Needs:* 0.1; 2.11; 3.9; 7.3; 7.4; SchemeAndStackFoundations Layer 0.

**Checks.**

- For `d=1` and `φ^r` with distinct eigenvalues, at most two `φ`-stable `L_w`-lines can be bad filtrations. The particular descended bad locus constructed in the proof can have positive dimension; it need not itself be finite.
- The hypothesis applies to `φ₀^{f_v}` for the crystalline Frobenius `φ₀` on a factor `V₀` of Layer LV.4, with `c = p^{f_v}`.

### 7.6 Bad points produce a Frobenius-stable subspace with large Hodge filtration (Sublemma in LV20 §6)

**Lemma.** In setting `Q`, with `deg π = n ≥ 1`, let `y ∈ Y(K)` with `size_v(π^{-1}(y)) < 1/(d + 1)` be bad: for every `(y', w)` over `(y, v)` with `[K(y')_w : K_v] ≥ 8, ρ_{y'}` is not simple. Then some `(y', w)` over `(y, v)` with `[K(y')_w : K_v] ≥ 8` has a `φ`-stable `K(y')_w`-subspace `0 ≠ W^dR ≠ H¹_dR(X_{y'}/K(y')_w)` with `dim F¹W^dR ≥ dim(W^dR)/2`, where `F¹W^dR = W^dR ∩ F¹`. Assume `d ≥ 1` throughout this criterion.

*Proof sketch.* For each closed point `y'` over `y` choose a nonzero subrepresentation `W_{y'} ⊆ ρ_{y'}` of minimal dimension, and for `w | v` let `W^dR_{y',w} := D_cris(W_{y'}|G_{K(y')_w}) ⊆ H¹_dR(X_{y'}/K(y')_w)` (Layer LV.4), `φ`-stable with the induced filtration; its `K(y')_w`-dimension is `dim W_{y'}`. (6.8): if `[K(y')_w : K_v] ≥ 8` then `ρ_{y'}` is not simple; it carries a nondegenerate alternating pairing preserved up to the cyclotomic character, so `dim W_{y'} ≤ d` (Layer LV.0). All places of `K(y')` above `p` are good (no place of `S` lies above `p`), so `W_{y'}` is crystalline there, pure of weight 1 and finitely ramified; LV20 Lemma 2.10 (1.15) at the friendly place `v` gives (6.9): `Σ_{w|v} [K(y')_w : K_v]·a_{y',w} = [K(y') : K]/2` with `a_{y',w} = dim F¹W^dR_{y',w}/dim W^dR_{y',w}`. Suppose `a_{y',w} < 1/2`, hence `a_{y',w} ≤ 1/2 − 1/(2d)`, for all pairs of local degree `≥ 8`. Summing (6.9) over `y'` and using `a ≤ 1` for the other pairs gives `(1/2)·Σ_{deg<8} deg ≥ (1/(2d))·Σ_{deg≥8} deg` (LV20 (6.11)). By the orbit–place dictionary the local degrees are the Frobenius orbit sizes on `π^{-1}(y)(K̄)`, so `d·#small ≥ #large`, i.e. `size_v(π^{-1}(y)) ≥ 1/(d + 1)`, a contradiction. (LV20, §6, proof of Lemma 6.1, p. 31; §6, proof of Lemma 6.1, p. 32.) *Needs:* 0.13; 1.5; 1.15; 1.16; 4.1; 7.1; 7.2; PadicHodgeTheory §§3.2–3.4; WeightsInEtaleCohomology Layer R34.1.

**Checks.**

- For `π=id, size_v=1`, so the size hypothesis fails even when `d=1`. Generic simplicity of the Legendre curves (LV20 Lemma 4.4) uses a separate argument and is not a special case of this sublemma.
- If all orbits have size `≥ 8 (size_v = 0)`, the counting forces `a_{y',w} ≥ 1/2` for some pair outright.
- Nonemptiness is essential: for an empty fibre the total convention gives size zero, but there is no pair `(y′,w)` to produce.

### 7.7 Generic simplicity along the family (LV20 Lemma 6.1)

**Lemma.** In setting `Q`, with `deg π = n ≥ 1`, let `y₀ ∈ Y(K)` with `size_v(π^{-1}(y₀)) < 1/(d + 1)` and `Ω_v = Ω_v(y₀)`. There is a finite set `F` of points `y ∈ Ω_v ∩ Y(K)` with `size_v(π^{-1}(y)) < 1/(d + 1)` such that every other such `y` has a pair `(y', w)` over `(y, v)` with `[K(y')_w : K_v] ≥ 8` and `ρ_{y'}` simple. Assume `d ≥ 1` throughout this criterion.

*Proof sketch.* Let `y` be bad. The sublemma gives `(y', w)` of local degree `≥ 8` and `W^dR`; let `(y₀', w₀)` be the corresponding pair over `(y₀, v)`, which has the same local degree (the transport identifies `K(y')_w` with `L₀ = K(y₀')_{w₀}`). Transport `W^dR` by `T_v(y)⁻¹` to a `φ₀`-stable subspace `W₀` of the factor `V₀` (4.2); then `dim(pr₀Φ_v(y) ∩ W₀) = dim F¹W^dR ≥ dim(W₀)/2`. As `φ₀` is `σ_{L₀}`-semilinear and a similitude, `φ₀^{f_v}` satisfies the hypotheses of 7.5 (LV20 Lemma 6.3) over `K_v`, and `W₀` is `φ₀^{f_v}`-stable; so `pr₀Φ_v(y) ∈ B_{(y₀',w₀)}`. Under full monodromy the closure of `pr₀Φ_v(Ω_v)` is `H₀`, of dimension `> dim B_{(y₀',w₀)}`; by 3.19 (finite preimages, part `(c)`) only finitely many `y ∈ Ω_v` have `pr₀Φ_v(y) ∈ B_{(y₀',w₀)}`. Take `F` to be the union over the finitely many pairs `(y₀', w₀)` of local degree `≥ 8` (Lawrence and Venkatesh fix one pair; the union is what 7.6 requires). (LV20, §6, Lemma 6.1, p. 30; §6, proof of Lemma 6.1, p. 32.) *Needs:* 2.11; 3.18; 3.19; 4.2; 7.5; 7.6; ComplexComparisonPartII §C4.5.

**Checks.**

- For `π=id`, the size hypothesis is never satisfied; this criterion gives no assertion about the Legendre family itself.
- If no pair over `(y₀, v)` has local degree `≥ 8` then `size_v(π^{-1}(y₀)) = 1`, so `y₀` is excluded by hypothesis.
- An empty cover of `ℙ¹` is excluded by `n ≥ 1`; its vacuous monodromy cannot yield generic simplicity.

### 7.8 Galois representations really vary in the family (LV20 Lemma 6.2)

**Lemma.** In setting `Q`, with `deg π = n ≥ 1`, let `y₀ ∈ Y(K)` and `Ω_v = Ω_v(y₀)`. Fix a finite extension `K'_v/K_v` with `[K'_v : K_v] ≥ 8` and a representation `ρ₀` of `G_{K'_v}`. Only finitely many `y ∈ Ω_v ∩ Y(K)` admit a pair `(y', w)` over `(y, v)` with `(K(y')_w, ρ_{y',w}) ≅ (K'_v, ρ₀)`. Assume `d ≥ 1` throughout this criterion.

*Proof sketch.* For each of the finitely many pairs `(y₀', w₀)` over `(y₀, v)` with local degree `[K'_v : K_v]`, apply the finiteness criterion 4.4 to the set of `y` whose corresponding pair realizes the class `(K'_v, ρ₀)` (a single class of pairs). Its hypothesis holds: under full monodromy `dim Z₀ = [K'_v : K_v]·d(d+1)/2 ≥ 4d(d+1) > 4d² ≥ c`. (LV20, §6, Lemma 6.2, p. 31.) *Needs:* 0.6; 3.18; 4.4; ComplexComparisonPartII §C4.5.

**Checks.**

- `d = 1` and `[K'_v : K_v] = 8: c ≤ 4 < 8 = dim H₀`.
- The conditions `(i)`, (ii) of LV20 Lemma 6.1 are not needed for this finiteness.
- A positive-degree finite étale cover has at least one local factor in each fibre; a degree-zero cover lies outside setting Q.

### 7.9 Rational points on the base of an abelian-by-finite family (LV20 Proposition 5.3)

**Theorem.** In setting `Q` (so `d ≥ 1` and `deg π = n ≥ 1`), the set `Y(K)* := {y ∈ Y(K) : size_v(π^{-1}(y)) < 1/(d + 1)}` is finite.

*Proof sketch.* `Y(K) = 𝒴(𝒪)` meets finitely many residue disks at `v`; for each disk meeting `Y(K)*` choose `y₀ ∈ Y(K)*` in it. It suffices to show `Ω_v(y₀) ∩ Y(K)*` is finite. By 7.7 (LV20 Lemma 6.1), outside a finite set every `y ∈ Ω_v ∩ Y(K)*` has a pair `(y', w)` with `[K(y')_w : K_v] ≥ 8` and `ρ_{y'}` simple. `K(y')` has degree `≤ deg π` over `K` and is unramified outside `S` (`𝒴' → 𝒴` is finite étale over `𝒪_S`), so it lies in finitely many isomorphism classes (Hermite–Minkowski). For each such field, the simple representations `ρ_{y'}` (dimension `2d`, unramified outside the places above `S` and `p`, pure of weight 1 with integral Frobenius polynomials) lie in finitely many classes (Faltings's lemma, Layer LV.1). So the pairs `(K(y'), ρ_{y'})`, and the local pairs `(K(y')_w, ρ_{y',w})` with `w | v`, lie in finitely many classes. 7.8 (LV20 Lemma 6.2) applied to each of these local classes of degree `≥ 8` leaves finitely many `y`. (LV20, §5, Proposition 5.3, p. 26; §6, p. 31.) *Needs:* 1.2; 1.16; 2.2; 2.5; 7.1; 7.7; 7.8; ArithmeticGaloisDuality §R02.3.1 (Hermite–Minkowski); NeronModelsAndSemistableAbelianVarieties §5.1.

**Checks.**

- For `π = id, size_v(π^{-1}(y)) = 1` for all `y` and the proposition is empty, which is why Lawrence and Venkatesh pass to abelian-by-finite families.
- For `Y = ℙ¹_ℚ` and `Y′ = X = ∅`, full monodromy is vacuous and the total function gives size zero, but `ℙ¹(ℚ)` is infinite. The hypothesis `n ≥ 1` excludes this case.

### 7.10 Isotropic subspaces meeting four Lagrangians in half their dimension

**Lemma.** Let `(V, ω)` be a symplectic space of dimension `2d ≥ 0` over a field `k` of any characteristic and `r ≥ 4`. Let `I_r ⊆ LGr(V, ω)^r` be the set of tuples `(F_1, …, F_r)` of Lagrangians (over `k̄`) for which some nonzero isotropic subspace `W ⊆ V ⊗ k̄` satisfies `dim(F_j ∩ W) ≥ dim(W)/2` for all `j`. Then `I_r` is Zariski closed and `I_r ≠ LGr(V, ω)^r`: with its reduced structure it is a proper closed subscheme of the `r`-fold Lagrangian Grassmannian, of dimension `< r·d(d+1)/2`, and it is empty when `d = 0`.

*Proof sketch.* If `d = 0` there is no nonzero `W`; let `d ≥ 1`. Closedness: a nonzero isotropic `W` has dimension `w` with `1 ≤ w ≤ d` (3.1); the `w`-dimensional isotropic subspaces form the closed subscheme `IGr(V, w)` of the Grassmannian `Gr(V, w)` on which the section of `(∧²𝒲)^∨` induced by `ω` on the tautological subbundle `𝒲` vanishes, as in 3.6, so `IGr(V, w)` is projective; in `IGr(V, w) × LGr(V, ω)^r` the conditions `dim(F_j ∩ W) ≥ ⌈w/2⌉` are rank conditions on tautological bundles, hence closed, and `I_r` is the union over `w` of their images under the proper projections. Properness: in a symplectic basis `(e_i, f_i)` (3.2) identify `V ⊗ k̄` with `k̄^d ⊕ k̄^d` and `ω((x, y), (x', y')) = x·y' − y·x'`, where `·` is the dot product; the graph `Γ_S = {(x, Sx)}` of a symmetric matrix `S` is Lagrangian (3.4). Take `F_1 = k̄^d ⊕ 0`, `F_2 = 0 ⊕ k̄^d`, `F_3 = Γ_I`, `F_4 = Γ_D` with `D = diag(λ_1, …, λ_d)` for pairwise distinct `λ_i ∈ k̄`, and any `F_5, …, F_r`. Suppose `W ≠ 0` is isotropic with `dim(F_j ∩ W) ≥ dim(W)/2` for `j ≤ 4`. As `F_1 ∩ F_2 = 0`, `W = (W ∩ F_1) ⊕ (W ∩ F_2)` with both summands of dimension `m = dim(W)/2 ≥ 1`; write them `P ⊕ 0` and `0 ⊕ Q` with `P, Q ⊆ k̄^d`. Isotropy of `W` says `p·q = 0` for `p ∈ P` and `q ∈ Q`. `W ∩ Γ_I = {(p, p) : p ∈ P ∩ Q}` has dimension at least `m`, so `P = Q`, which is therefore totally isotropic for the dot product; `W ∩ Γ_D = {(p, Dp) : p ∈ P, Dp ∈ P}` has dimension at least `m`, so `DP ⊆ P`, and since the eigenvalues of `D` are distinct, `P` is spanned by some of the standard basis vectors `e_i`, while `e_i·e_i = 1 ≠ 0`. So this tuple is a `k̄`-point outside `I_r`, and the dimension bound follows because `LGr(V, ω)^r` is geometrically irreducible of dimension `r·d(d+1)/2` (3.7). (Own derivation, adapting LV20, §6, Lemma 6.4 and its proof, pp. 33–34: `F_1`, `F_2`, `F_3` are the Lagrangians used there, `F_4` generalises the fourth, and the isotropy of `W` takes the place of the fifth Lagrangian.) *Needs:* 3.1; 3.2; 3.4; 3.6; 3.7; AlgebraicModuliForArithmeticGeometry §§1.3, 1.7; SchemeAndStackFoundations Layer 0.

**Checks.**

- `d = 1`: a nonzero isotropic `W` is a line and the condition forces `W = F_j` for every `j`, so `I_r` is the small diagonal; already two distinct Lagrangians give tuples outside it.
- The first three Lagrangians alone do not suffice: for `d = 2` and `i ∈ k̄` with `i² = −1` (so `i = 1` in characteristic two), `W = span(e₁ + i·e₂, f₁ + i·f₂)` is isotropic and meets each of `F_1, F_2, F_3` in a line, but it meets `F_4` only in `0`.
- In characteristic two one may take `d = 2` and `D = diag(0, 1)`, so `F_4 = span(e₁, e₂ + f₂)`; `F_4` need not be transverse to `F_1`.
- For `d ≥ 1`, a tuple repeating one Lagrangian `F` lies in `I_r`, with `W = F`.
- For `r ≥ 5` in characteristic zero a nonzero isotropic subspace is proper, so `I_r ⊆ E_r` of 7.4; the lemma also covers `r = 4` and every characteristic.

### Examples

- A single `7`-cycle has `size_v = 1` and a single `8`-cycle has `size_v = 0`; one fixed point together with
  one `8`-cycle has `size_v = 1/9`. The proportion counts geometric points, so averaging two local factors
  without their degrees is wrong.

### Dependencies

Layers LV.0, LV.1, LV.2, LV.3, LV.4; TauCetiRoadmap LocalFieldsRamification Layer 2; SchemeAndStackFoundations Layer 0; AlgebraicModuliForArithmeticGeometry §§1.3, 1.7; PadicHodgeTheory §§3.2–3.4; WeightsInEtaleCohomology Layer R34.1; ComplexComparisonPartII §C4.5; ArithmeticGaloisDuality §R02.3.1; NeronModelsAndSemistableAbelianVarieties §5.1; Mathlib and Tau Ceti as listed under each target.

## Layer LV.8: Hurwitz spaces and the Kodaira–Parshin family

For a curve `Y` of genus at least two and a centre-free finite group `G`, the `G`-covers of `Y` branched
at one moving point form a finite étale family `Y' → Y` whose fibre over `y` is the set of conjugacy
classes of surjections from `π₁(Y ∖ {y})` to `G` that are nontrivial on the peripheral class. The complex
construction extends the action of the fibre group to the configuration group, builds the cover of the
configuration space and compactifies it; Riemann existence algebraizes it and the arithmetic outer
action descends it to `K`. For `G = Aff(q)` the reduced Prym — the identity component of the kernel of
`#G·(1 − e_H + e_G)` on the relative Picard scheme — is a polarized abelian scheme over `Y'`, and this is the
Kodaira–Parshin family, of relative dimension `(2g − 1)(q − 1)/2`. Its fibre over a rational point maps
`G_K`-equivariantly onto the generating tuples in `H¹(Y, ℤ/(q − 1))` with fibres of constant size.

### 8.1 The complex points of a curve form a closed surface of the same genus

**Lemma.** Let `Y` be a smooth projective geometrically connected curve of genus `g` over a subfield `K ⊆ ℂ`. Then `Y(ℂ)` is a connected closed orientable surface of genus `g`; for `y ∈ Y(ℂ), π₁(Y(ℂ) ∖ {y})` is free of rank `2g` with the peripheral class as in Layer LV.5, and `H₁(Y(ℂ); ℤ) ≅ ℤ^{2g}`.

*Proof sketch.* `Y(ℂ)` is a compact Riemann surface, hence a closed orientable surface, and it is connected (ComplexComparisonPartII C4). By the algebraic de Rham–Betti comparison, `dim_ℂ H¹(Y(ℂ), ℂ) = dim H¹_dR(Y/K) = dim H⁰(Y, Ω¹) + dim H¹(Y, 𝒪) = 2g` (Hodge exact sequence, Serre duality and the definition of the genus). The classification of surfaces gives the topological type; the statements on `π₁` are those of the configuration fibration 5.23. (LV20, §5, p. 26.) *Needs:* 5.4; 5.23; ComplexComparisonPartII §C4.5; ComplexComparisonPartII §§C5.1–C5.2; ComplexComparisonPartII §C5.2 (relative Hodge bundles); TauCetiRoadmap JacobianChallenge Layer `B`; TauCetiRoadmap AlgebraicCurves Layer `12 (12E)`.

**Checks.**

- An elliptic curve: `Y(ℂ)` is a torus.
- A smooth plane quartic: a closed surface of genus 3.

### 8.2 Surjections nontrivial on a peripheral class and their symmetries (LV20 Lemma 7.4, group part)

**Definition.** Let `Γ` be a group (or a profinite group, with continuous homomorphisms), `G` a finite group with trivial centre and `c` a set of elements of `Γ` closed under conjugation. `S(Γ, c, G)` is the set of surjective homomorphisms `φ : Γ → G` with `φ(γ) ≠ 1` for `γ ∈ c`. It carries commuting actions of `Γ, γ·φ := φ ∘ Ad(γ)⁻¹`, and of `G, φ·h := Ad(h⁻¹) ∘ φ`; `G` acts freely, and `S(Γ, c, G)/G` is the set of `G`-conjugacy classes of such surjections, on which `Γ` acts trivially. The stabilizer of `φ` in `Γ × G^op` is `{(γ, h) : h⁻¹ = φ(γ)}`, and `φ` is determined by its stabilizer.

- `S(Γ, c, G)` as a set of (continuous) surjective homomorphisms nontrivial on `c`.
- The `Γ`-action `γ·φ = φ ∘ Ad(γ)⁻¹`.
- The `G`-action `φ·h = Ad(h⁻¹) ∘ φ`, free when `Z(G) = 1`.
- `S(Γ, c, G)/G`, the conjugacy classes, with trivial `Γ`-action.
- `Stab_{Γ × G^op}(φ) = {(γ, φ(γ)⁻¹)}`.
- For a surjection `Γ → Γ̄` through which the `Γ`-action factors, `S(Γ̄, c̄, G) = S(Γ, c, G)`.
- The `Aff(3)` surjection count 810, giving 135 conjugacy classes.

*Construction.* `γ·φ = Ad(φ(γ))⁻¹ ∘ φ`, so the `Γ`-action preserves `G`-orbits and commutes with the `G`-action. `φ·h = φ` means `Ad(h⁻¹)` is trivial on the image `G`, so `h` is central, hence `h = 1`. `(γ, h)` fixes `φ` iff `Ad(φ(γ)h)⁻¹ ∘ φ = φ`, iff `φ(γ)h` is central (`φ` is surjective), i.e. `h = φ(γ)⁻¹`; so `φ` is recovered from its stabilizer as the map sending `γ` to the inverse of its partner `h`. (LV20, §7.3, proof of Lemma 7.4, p. 38.) *Needs:* 0.9; 0.10.

**Checks.**

- For `Γ = FreeGroup (Fin 4)`, standard generators `x₀,…,x₃`, `c` the conjugacy class of `[x₀,x₁][x₂,x₃]` and `G=Aff(3)`, `|S|=810` and `|S/G|=135`: the 15 generating linear-part tuples each have `3³·2=54` lifts, and conjugation is free with orbits of size 6 (LV20 Lemma 2.11, p. 14).
- For `c` containing the identity, `S` is empty.
- If the target has nontrivial centre, its conjugation action on surjections is not free; that case is excluded from the free-action conclusion.
- `G = S₃ = Aff(3), Γ` free on `x₁, x₁', x₂, x₂'` and `c` the conjugacy class of `[x₁, x₁'][x₂, x₂']`: #`S(Γ, c, G) = 810` and #`S/G = 135` (LV20 Lemma 2.11 in Layer LV.0).
- If `G` had a nontrivial centre `Z`, the `G`-action would not be free (`Z` acts trivially).

### 8.3 Unique extension of the action to an overgroup

**Lemma.** In the setting of singly ramified surjections 8.2, let `Γ̃ ⊇ Γ̄` be a group containing a normal subgroup `Γ̄` through which the `Γ`-action on `S = S(Γ, c, G)` factors (via a surjection `Γ → Γ̄` with image `c̄` of `c`), and suppose conjugation by `Γ̃` preserves `c̄`. Then every `φ ∈ S` factors through `Γ̄`, and `γ̃·φ := φ ∘ Ad(γ̃)⁻¹|_{Γ̄}` defines an action of `Γ̃` on `S` commuting with `G` and extending the `Γ̄`-action. It is the only such action: any action of `Γ̃` on `S` commuting with `G` and extending the `Γ̄`-action is given by this formula.

*Proof sketch.* If `n ∈ ker(Γ → Γ̄)`, then `n` acts trivially: `Ad(φ(n))⁻¹ ∘ φ = φ`, so `φ(n)` is central, hence trivial; so `φ` factors through `Γ̄`. The formula is an action commuting with `G`, and it preserves surjectivity and nontriviality on `c̄` because `Ad(γ̃)` preserves `Γ̄` and `c̄`. Uniqueness: for an action `⋆` commuting with `G` and extending the `Γ̄`-action, the stabilizer of `γ̃ ⋆ φ` in `Γ̄ × G^op` is the conjugate by `γ̃` of the stabilizer of `φ` (since `Γ̄` is normal and the actions commute); a surjection is determined by its stabilizer, and `φ ∘ Ad(γ̃)⁻¹` has that stabilizer. (LV20, §7.3, proof of Lemma 7.4, p. 38.) *Needs:* 8.2.

**Checks.**

- `Γ̃ = Γ̄ ⋊ ℤ` with `ℤ` acting by an automorphism preserving `c̄`: the extended action is precomposition with the inverse automorphism.
- Profinite version: for `Γ̄` the geometric and `Γ̃` the arithmetic étale fundamental group of a punctured curve over `K`, with `c̄` the inertia generators at the puncture (a set stable under the cyclotomic twist `σ(ι) = ι^{χ(σ)}`).

### 8.4 Normalization of finite covers and analytification

**Theorem.** Let `X` be a normal connected scheme of finite type over `ℂ` and `U ⊆ X` a dense open subscheme. Consume ComplexComparisonPartII §C0.4 for detection of normality, regularity, reducedness and dimension by analytification, and §C6.2, `riemannExistence`, for finite étale/topological covers of `U`. In the category of normal finite `X`-schemes whose every irreducible component dominates `X`, restriction to `U` is fully faithful. The subcategory of these objects that are étale over `U` consists exactly of the normalizations of `X` in finite étale covers of `U`. For such a normalization `X′`, its analytification is the normalization of `X^an` in `U′^an`; uniqueness is among normal finite analytic extensions with no component supported over `X ∖ U`. In particular `X′^an` is smooth wherever its analytic normalization has a smooth local model.

*Proof sketch.* On each dominating component, the finite algebra is the integral closure in its generic function field. A morphism on the dense open extends uniquely by this integral-closure property. On the analytic side use extension of finite normal covers and the same uniqueness; compare with analytification of the algebraic normalization. The finite étale equivalence itself is supplied by `riemannExistence`. (SGA1, Exposé XII, Proposition 2.1, p. 242; Proposition 5.3, p. 254; Théorème 5.4, p. 255.) *Needs:* ComplexComparisonPartII §C0.4; ComplexComparisonPartII Layer C2; ComplexComparisonPartII §C6.2, `riemannExistence`; SchemeAndStackFoundations Layer 0; Mathlib `AlgebraicGeometry.Scheme.Hom.normalization`.

**Checks.**

- The cover `z↦z^n` of `𝔾_m`, `n≥1`, normalizes `𝔸¹` to the same map on `𝔸¹`; its analytification has local model `z↦z^n` at zero.
- For `X=𝔸¹_ℂ` and `U=X∖{0}`, the normal finite surjection `X⊔Spec ℂ→X` with the extra point over zero is excluded: restriction would lose that entire component.
- For `Y′×Y∖Γ_e`, a finite étale cover algebraizes by the general supplier even though the base has dimension two. A local model `(z,w)↦(z,w^n)` extends by normalization across the graph.

### 8.5 The complex Hurwitz space of `G`-covers branched at one point (LV20 §7.3)

**Construction.** `Y` is a smooth projective geometrically connected curve of genus `g ≥ 2` over a number field `K ⊂ ℂ`, and `G` is a finite group with trivial centre. Fix `y₀ ≠ y₁` in `Y(ℂ), Γ := π₁(Y(ℂ) ∖ {y₀}, y₁), c` the conjugacy class of a small loop around `y₀`, and `Γ̃ := π₁(F(Y(ℂ)), (y₁, y₀))` for the configuration space `F(Y(ℂ)) = Y(ℂ)² ∖ Δ`. The `Γ̃ × G`-set `S(Γ, c, G)` (8.3, with `Γ ⊴ Γ̃` by Layer LV.5) defines a covering `Z° → F(Y(ℂ))` with free `G`-action, whose quotient `Z°/G` is the pullback along `(y, y') ↦ y'` of a finite covering `e : Y' → Y(ℂ)` with fibres `S(y) := S(π₁(Y(ℂ) ∖ {y}), c_y, G)/G`. So `Z° → Y' × Y(ℂ) ∖ Γ_e` (`Γ_e` the graph of `e`) is a `G`-torsor. By Riemann existence `Y'` is a smooth projective curve and `Z°` is algebraic; `Z :=` the normalization of `Y' × Y` in `Z°` is a smooth projective surface with a `G`-action and a finite morphism `f : Z → Y' × Y`, and the composite `Z → Y'` is a smooth proper relative curve whose fibre `Z_{y'} → Y` over `y'` is the connected `G`-covering classified by `y' ∈ S(e(y'))`, branched exactly at `e(y')`; near `f⁻¹(Γ_e), f` is `(z, w) ↦ (z, wⁿ)` in suitable local coordinates. The finite étale parameter scheme `Y′` may be disconnected (or empty for some `G`); it is not required to be a geometrically connected curve. Its individual relative curve fibres are connected.

- The complex curve `Y'` with `e : Y' → Y` and the `G`-covering `Z → Y' × Y`.
- `e⁻¹(y) ≃ S(y)` naturally in `y`.
- `Z → Y' × Y` is a `G`-torsor off the graph `Γ_e`.
- Near `Γ_e, Z → Y' × Y` is `(z, w) ↦ (z, wⁿ)`.
- `Z → Y'` is smooth and proper, with fibre `Z_{y'}` the `G`-cover branched at `e(y')`.
- `Z°` is the covering of the configuration space attached to `S(Γ, c, G)`; its monodromy is described by 5.26.
- Degree 135 for `Aff(3)` and `g = 2`.

*Construction.* The `Γ̃`-action on `S(Γ, c, G)` exists by 8.3 (`Γ̄ = Γ` is normal in `Γ̃` and `Γ̃` preserves `c`, Layer LV.5); covering-space theory gives `Z°` with fibre `S` at `(y₁, y₀)` and `G` acting freely. `Γ` acts trivially on `S/G`, so the `Γ̃`-action on `S/G` factors through `π₁(Y(ℂ), y₀)` (Layer LV.5 exact sequence), and `Z°/G` is the pullback of the covering `e` with fibre `S/G`. ComplexComparisonPartII §C6.2, `riemannExistence`: finite topological coverings of the analytifications of `Y` and of `Y' × Y ∖ Γ_e` are algebraic; `Y'` is proper because it is finite over `Y`. Local structure: in coordinates `(z, u)` on `Y' × Y` near `Γ_e` with `Γ_e = {u = ẽ(z)}` (`e` is étale), put `w := u − ẽ(z)`; over the punctured polydisk the `G`-torsor is a disjoint union of copies of `(z, w') ↦ (z, w'ⁿ)`, where `n` is the order of `φ(c)`, and its normalization over the polydisk is the same map on the full polydisk, smooth over `z`. The normalization of `Y' × Y` in `Z°` analytifies to the normalization of the analytic space (8.4), which is the space just described; so `Z → Y'` is smooth and proper with the stated fibres. (LV20, §7.3, p. 36; §7.3, p. 37; SGA1, Exposé XII, Théorème 5.1, p. 251.) *Needs:* 3.10; 5.23; 8.1; 8.3; 8.4; ComplexComparisonPartII §C0.4; ComplexComparisonPartII Layer C2; ComplexComparisonPartII §C4.5; ComplexComparisonPartII §C6.2, `riemannExistence`; InverseGaloisAndArithmeticFundamentalGroups §IG.1.3; Tau Ceti `TauCeti.CoveringSpace.monodromyEquivalence`; Mathlib `AlgebraicGeometry.Scheme.Hom.normalization`; Mathlib `CommAlgCat.FiniteEtale`; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- For `g=2` and `G=Aff(3), Y′→Y` has degree 135.
- For `G=1` (centre-free), `S` is empty and `Y′` is empty; no branched cover is manufactured.
- Off the graph of `Y′→Y`, the constructed map is a `G`-torsor; at the graph its local model is `(z,w)↦(z,w^n)` with `n>1` for the nontrivial peripheral image.
- `G = Aff(3) = S₃, g = 2: e : Y' → Y` has degree 135.
- For a nontrivial abelian group `G` the construction does not apply, because its centre is nontrivial; no abelian cover can have exactly one branch point, since the peripheral class is a product of commutators.

### 8.6 Descent of the Hurwitz covering to `K` (LV20 Lemma 7.4)

**Lemma.** `Y` is a smooth projective geometrically connected curve of genus `g ≥ 2` over a number field `K ⊂ ℂ`, and `G` is a finite group with trivial centre. Let `Z° → (Y² ∖ Δ)_ℂ` be the `G`-covering of the complex Hurwitz construction 8.5. (1) It extends uniquely, with its `G`-action, to a finite étale `G`-covering `Z°_K → (Y² ∖ Δ)_K`. (2) For `y₀ ∈ Y(K)`, the set `S(y₀)`, defined with the geometric étale fundamental group of `Y_{K̄} ∖ {y₀}` and its `G_K`-action through the outer action, is `G_K`-equivariantly identified with the fibre over `y₀` of the covering `Y'_K` of (3). `(3) Z°_K/G` extends uniquely to a finite étale covering of `Y_K × Y_K` of the form `Y'_K × Y_K → Y_K × Y_K`, for a finite étale covering `Y'_K → Y_K` with `(Y'_K)_ℂ = Y'`.

*Proof sketch.* Étale fundamental groups: `Γ̄ :=` image of `π₁^et(Y_{K̄} ∖ {y₀}, y₁)` in `Γ̃^geom := π₁^et((Y² ∖ Δ)_{K̄}, (y₁, y₀))`, which is the kernel of `Γ̃^geom → π₁^et(Y_{K̄}, y₀)`: the étale sequence is the profinite completion of the topological one (Riemann existence and invariance of `π₁` under `K̄ ⊆ ℂ`) and profinite completion is right exact. Only this middle exactness is used; injectivity on the left is not needed. The `Γ̃^geom`-action on the fibre `S` of `Z°` (a finite continuous set) restricts on `Γ̄` to the conjugation action, so by 8.3 every `φ` factors through `Γ̄` and the `Γ̃^geom`-action is given by the conjugation formula. `Γ̄` is normal in the arithmetic group `Γ̃ := π₁^et((Y² ∖ Δ)_K, (y₁, y₀))` (it is the intersection of `Γ̃^geom` with the kernel to `π₁^et(Y_K)`), and conjugation by `Γ̃` preserves the set of inertia generators at `y₀` up to the cyclotomic character, hence preserves 'nontrivial on `c'`. The conjugation formula extends the action to `Γ̃ × G`, uniquely; by the Galois-category description of finite étale coverings (InverseGalois IG.0/IG.1) this is (1). `(3): Γ` acts trivially on `S/G`, so the `Γ̃`-action on `S/G` factors through `π₁^et(Y_K, y₀)`, which gives `Y'_K`; uniqueness holds because finite étale coverings are determined by their `Γ̃`-sets. (2): restrict `Z°_K/G` to the `K`-subvariety `(Y ∖ {y₀}) × {y₀}`; it is the constant covering with fibre `Y'_{K,y₀}`, on which `π₁^et((Y ∖ {y₀})_K)` acts through `G_K`. The same restriction of `Z°_K` has fibre `S` with the conjugation action (8.3), whose quotient by `G` is `S(y₀)` with the outer `G_K`-action. No `K`-rational point `y₁` is needed. (LV20, §7.3, Lemma 7.4, p. 37; §7.3, proof of Lemma 7.4, p. 38; §7.3, proof of Lemma 7.4, p. 39.) *Needs:* 5.23; 8.3; 8.5; InverseGaloisAndArithmeticFundamentalGroups Layer IG.0; InverseGaloisAndArithmeticFundamentalGroups §§IG.1.2–IG.1.3; EtaleCohomologyFoundations §§F.0.A1–F.0.A2; InverseGaloisAndArithmeticFundamentalGroups §§IG.1.3, IG.3.1; Mathlib `CategoryTheory.PreGaloisCategory.IsFundamentalGroup`; Tau Ceti `TauCeti.FiniteCoveringSpace.instProfiniteCompletionIsFundamentalGroup`.

**Checks.**

- If `Y(K) = {y₀}, (2)` still holds: the `G_K`-action on `S(y₀)` is defined through the outer action.
- For `G = Aff(q)` and `y₀ ∈ Y(K)`, the map `ψ` of 8.14 (LV20 (5.5)) is a `G_K`-equivariant map from `S(y₀)` to `H¹(Y_{K̄}, ℤ/(q − 1))`.

### 8.7 Hurwitz spaces of `G`-covers branched at one point (LV20 Proposition 7.1)

**Theorem.** `Y` is a smooth projective geometrically connected curve of genus `g ≥ 2` over a number field `K ⊂ ℂ`, and `G` is a finite group with trivial centre. There are a finite étale morphism `π : Y' → Y` of `K`-curves and a smooth projective relative curve `Z → Y'` with a finite morphism `Z → Y' × Y` of relative curves over `Y'` and a `G`-action on `Z` over `Y' × Y` such that: `(i)` for `y ∈ Y(K̄)` there is a bijection between `π⁻¹(y)` and the set of `G`-conjugacy classes of surjections `π₁^geom(Y ∖ {y}) → G` nontrivial on a loop around `y, G_K`-equivariant when `y ∈ Y(K)`; (ii) `Z → Y' × Y` is a `G`-torsor away from the graph of `π`, and for `y' ∈ Y'(K̄)` the fibre `Z_{y'} → Y` is the connected `G`-covering classified by `y'`, ramified exactly at `π(y')`. The finite étale parameter scheme `Y′` may be disconnected (or empty for some `G`); it is not required to be a geometrically connected curve. Its individual relative curve fibres are connected.

*Proof sketch.* Take `Y' := Y'_K` from 8.6 and `Z :=` the normalization of `Y' × Y` in `Z°_K`. This normalization is finite over `Y' × Y` by the Nagata finiteness supplied in SchemeAndStackFoundations Layer 0, so `Z → Y'` is projective because `Y` is projective. Normalization commutes with the base change `K → ℂ` in characteristic zero (normality is preserved by separable field extensions), so `Z_ℂ` is the complex `Z` of the analytic construction; smoothness and properness of `Z → Y'` and the fibre description descend from `ℂ`. `(i)` is 8.6 (2) together with the analytic identification of fibres; (ii) holds over `ℂ` and hence over `K`. (LV20, §7.1, Proposition 7.1, p. 34; §7.1, Proposition 7.1, p. 35; §7.3, p. 37.) *Needs:* 8.4; 8.5; 8.6; SchemeAndStackFoundations Layer 0; Mathlib `AlgebraicGeometry.Scheme.Hom.normalization`.

**Checks.**

- `G = Aff(3), g = 2: π` has degree 135.
- The fibres of `Z → Y'` have genus `1 + |G|(g − 1) + (|G| − |G|/n)/2` by Riemann–Hurwitz, `n` the order of the monodromy at the branch point.
- For `G=Aff(3)`, `g=2` and inertia order 3, the smooth projective Galois fibre has genus 9, satisfying the positive-genus hypothesis of 8.10; the degree-3 quotient instead has genus 5.

### 8.8 The idempotents `e, e′` and `e`″ of `ℚ[Aff(q)]`

**Lemma.** For a prime `q ≥ 3, G = Aff(q)` and `H = H_q` the stabilizer of 0, use the supplied averages `e_H := TauCeti.groupAlgebraSubgroupAverage ℚ H` and `e_G := TauCeti.groupAlgebraSubgroupAverage ℚ ⊤`, `e := e_H − e_G, e' := 1 − e` and `e'' :=` #`G·e' ∈ ℤ[G]`. Then `e`, `e'` are idempotents, `e_G e_H = e_H e_G = e_G`, and all four are fixed by the anti-involution `g ↦ g⁻¹`. For every `ℚ[G]`-module `M: e·M = M^H ∩ ker(e_G)`, which is a complement of `M^G` in `M^H`, and `ker(e'' : M → M) = e·M`.

*Proof sketch.* The supplied averaging theorem applies to `H` and `G`, and `e_G e_H = e_H e_G = e_G` because `G ⊇ H`. `(e_H − e_G)² = e_H − 2e_G + e_G = e_H − e_G`; `e'` is the complementary idempotent. `e'' =` #`G −` (#`G`/#`H`)`Σ_{h∈H} h + Σ_{g∈G} g` has integer coefficients. `e·M ⊆ M^H ∩ ker e_G`, and conversely `x` in the intersection satisfies `e·x = x`; `ker e'' = ker e' = e·M`. (LV20, §7.2, p. 36.) *Needs:* 0.7.

**Checks.**

- `q = 3: G = S₃, H = ⟨(1 2)⟩`; on the permutation module `ℚ³, e` projects onto the 1-dimensional complement of the constants in `(ℚ³)^H`.
- On the regular representation, `dim e·ℚ[G] =` #`(G/H) − 1 = q − 1`.

### 8.9 The connected kernel of an endomorphism of an abelian scheme

**Lemma.** Let `B` be a smooth connected scheme of finite type over a field of characteristic zero, `A → B` an abelian scheme and `ε` an endomorphism of `A` satisfying `ε²=[n]ε` for some positive integer `n`. Suppose the fibres `ker(ε_b)` have constant dimension. Then the reduced identity component `(ker ε)°` is an abelian subscheme of `A` over `B`, smooth over `B`, whose fibre at every point `b` is `(ker ε_b)°`, and its formation commutes with base change along `B′ → B`. A polarization of `A` restricts to a polarization of `(ker ε)°`, which need not be principal.

*Proof sketch.* Over every geometric point the kernel is a smooth proper group scheme in characteristic zero, and its identity component is an abelian variety (Mil-AV, Chapter `I`, proof of Proposition 10.1, p. 42). Apply the section-component criterion `spaceSectionComponentCriterion` of AlgebraicModuliForArithmeticGeometry §7.9 to the proper finite-presentation group scheme `ker ε`: its geometrically reduced fibres, locally constant identity-component dimension and reduced base give an open, smooth relative identity component, compatible with arbitrary base change; the proper-component clause of that criterion, using the proper geometric component fibres and separated ambient kernel, makes it proper and closed in `A`. Thus it is an abelian subscheme. This argument uses that supplier’s universal-openness and flatness results; it does not infer flatness from a purported constant Hilbert polynomial of a generic-fibre closure. Restrict the ample polarization. The relation `ε²=[n]ε` identifies the particular scaled-idempotent kernels needed for Pryms. (LV20, §7.2, (7.3) and Definition 7.3, p. 36; Mil-AV, Chapter `I`, proof of Proposition 10.1, p. 42.) *Needs:* AlgebraicModuliForArithmeticGeometry §7.9 (`spaceSectionComponentCriterion`, including smoothness over a reduced base and properness); AbelianSchemesAndArithmeticModuli §§A0.1, A1.1; AbelianSchemesAndArithmeticModuli §A2.5.

**Checks.**

- `ε=0` has connected kernel `A`; `ε=[n]` has finite étale kernel and zero-dimensional identity component.
- On `E×E, ε=[n]` on the second factor and zero on the first has connected kernel `E×{0}` and satisfies `ε²=[n]ε`.
- On `E×E`, restriction of a product polarization of degrees 1 and `m>1` to the
  second factor has polarization degree `m` and isogeny degree (kernel rank) `m²`,
  in the convention of AbelianSchemesAndArithmeticModuli §A2.5. For `m=2`, the
  restricted line bundle is `O_E(2[0])`, giving degrees 2 and 4 respectively; it is
  not principal. For `m=1` both degrees are 1 and the restriction is principal.
- A nonreduced base is not covered by the reduced-base smoothness criterion; subsequent base change preserves the already constructed abelian scheme.


### 8.10 The reduced relative Prym of a family of `Aff(q)`-covers

**Construction.** Let `q ≥ 3` be prime, `B` a smooth scheme of finite type over a field of characteristic zero and `Z → B` a smooth projective relative curve with geometrically connected fibres of positive genus, fixed on each connected component of `B`, and an action of `G = Aff(q)` over `B`. Let `P := Pic⁰_{Z/B}`, an abelian scheme with its canonical principal polarization, on which `G` acts (by pushforward; the idempotents are invariant under `g ↦ g⁻¹`, so the choice does not matter), and `e'' ∈ End(P)`. If the dimension of `ker(e''_b)` is constant in `b ∈ B`, the reduced Prym is `X := (ker e'')°`, the relative identity component, an abelian subscheme of `P` with the restricted polarization; its fibre at `b` is `(ker e''_b)°`.

- `X := (ker e'')° ⊆ Pic⁰_{Z/B}` for such a smooth projective relative curve of positive genus with `Aff(q)`-action and constant kernel dimension.
- `X` is an abelian scheme over `B`.
- The restriction of the principal polarization of `Pic⁰`.
- `X_b = (ker e''_b)°` for every point `b`.
- Formation of `X` commutes with base change on `B`.
- The relative dimension of `X` over a base whose complex fibres are singly ramified `Aff(q)`-covers of a genus-`g` curve is `(2g − 1)(q − 1)/2`.
- `q = 3, g = 2`: relative dimension 3.

*Construction.* Apply JacobianChallengePartII §§1.2–1.4 (the relative Jacobian, arbitrary base change and canonical principal polarization) to the smooth projective curve family of positive genus, componentwise on `B`, to obtain `Pic⁰_{Z/B}` and its principal polarization. Functoriality gives the `G`-action and `e'' ∈ ℤ[G] → End(P)`. Writing `n=|G|` and `e''=n(1−e)`, the idempotence `e²=e` gives `(e'')²=[n]e''`. Apply 8.9 on each connected component of the smooth base; the polarization restricts and formation commutes with base change. (LV20, §7.2, p. 36; §7.2, p. 35.) *Needs:* 8.8; 8.9; AlgebraicModuliForArithmeticGeometry §7.9; AbelianSchemesAndArithmeticModuli §§A0.1, A1.1; JacobianChallengePartII §§1.2–1.4.

**Checks.**

- For singly branched `Aff(3)`-covers of a genus-two curve, the reduced Prym has dimension 3.
- The family `ℙ¹_B → B` has genus zero and lies outside this positive-genus construction; it is not an instance of the cited relative-Jacobian supplier.
- If `G` acts trivially on `Pic⁰, e=e_H−e_G=0`, so `e′′=|G|` and the connected kernel is the zero abelian scheme.
- After base change to a geometric point `b`, the reduced Prym is `(ker e′′_b)°`, with the polarization restricted from `Pic⁰`; the polarization is not automatically principal.
- If `Z_b → Z_b/G` has genus-0 quotient the Prym has dimension given by Riemann–Hurwitz for `Z_b/H`.
- For the Kodaira–Parshin family the fibre dimension is constant, equal to `(2g − 1)(q − 1)/2` (8.12).

### 8.11 Homology of the Jacobian of a compact Riemann surface

**Lemma.** Let `C` be a smooth projective connected curve of genus `g` over `ℂ` and `J = Pic⁰(C)`. After choosing a base point of `C`, the Abel–Jacobi map identifies `J(ℂ) = H⁰(C, Ω¹)^∨ / H₁(C(ℂ), ℤ)`, so `H₁(J(ℂ), ℤ) = H₁(C(ℂ), ℤ)`, compatibly with pushforward along a finite morphism of curves and with automorphisms; the Riemann form of the canonical principal polarization of `J` is `E = −î` on `H₁(C(ℂ), ℤ)`, while its homological polarization is `Q = −E = î` (AbelianSchemesAndArithmeticModuli §A5.2). The induced map on `H₁` is independent of the base point, because changing it translates `J` and translations act trivially on `H₁`. The same holds fibrewise for a family of curves over a complex base.

*Proof sketch.* Integration of holomorphic forms over cycles gives the period lattice `H₁(C, ℤ) ⊆ H⁰(Ω¹)^∨` (Riemann bilinear relations show it is a lattice and that the negative intersection form satisfies the supplier’s positivity `E(Jx,x)>0`); the Abel–Jacobi map from `Pic⁰` to the torus is an isomorphism (Abel and Jacobi inversion); the polarization of `J` is the theta divisor, whose Riemann form in this convention is the negative intersection pairing. (Mil-AV, Chapter III, §2, Theorem 2.5 and the preceding discussion, p. 93; §18, Theorem 18.5, p. 73.) *Needs:* AbelianSchemesAndArithmeticModuli §§A5.2, A5.6–A5.7; TauCetiRoadmap JacobianChallenge Layer `D`.

**Checks.**

- On `C=ℂ/(ℤ+iℤ)`, `a=1`, `b=i`, `Ja=b`, the intersection gives `î(a,b)=1`.
  Thus `E(a,b)=−1` and `E(Ja,a)=1`; taking `E=î` would give `−1` for the last value.
- On the same lattice, `2E` still has `2E(Ja,a)=2>0`, but its determinant is 4
  rather than 1, so it cannot be the canonical principal polarization.
- For `C=ℙ¹`, both homology lattices are zero, both forms are zero and positivity
  has no nonzero vectors to test; the zero-dimensional Jacobian has the principal polarization.

### 8.12 Homology of the reduced Prym is the primitive homology of the degree-`q` cover

**Lemma.** Let `Z → Y` be a connected `Aff(q)`-Galois covering of compact Riemann surfaces branched over exactly one point `y` with inertia generated by `a q`-cycle (a nontrivial translation), `g(Y) = g, C' := Z/H_q` and `π' : C' → Y` the associated degree-`q` covering. Then `H₁((ker e'')°(ℂ), ℚ) = e·H₁(Z, ℚ)` inside `H₁(Pic⁰(Z)(ℂ), ℚ) = H₁(Z, ℚ)`, and the pushforward along `p : Z → C'` restricts to an isomorphism `e·H₁(Z, ℚ) ≅ H₁^Pr(C', Y; ℚ) := ker(π'_* : H₁(C', ℚ) → H₁(Y, ℚ))` that multiplies intersection forms by `q − 1`; the Riemann form of the restricted polarization is `−î_Z` on `e·H₁(Z,ℚ)`.
Transported by `p_*` to primitive homology, it is `−î_(C′)/(q−1)`, and its homological
polarization is `î_(C′)/(q−1)`. The denominator is nonzero since `q≥3`.
These nonzero scalar multiples have the same symplectic group as the intersection form. In particular `dim_ℚ H₁^Pr(C', Y) = (2g − 1)(q − 1)` and `dim (ker e'')° = (g − 1/2)(q − 1)`. These identifications are natural for homeomorphisms of `Z` commuting with `G` and covering a homeomorphism of `Y`.

*Proof sketch.* Complex uniformization: `H₁(Pic⁰(Z)(ℂ), ℤ) = H₁(Z, ℤ)` with Riemann form `−î_Z` and homological polarization `î_Z` (8.11; AbelianSchemesAndArithmeticModuli §A5.2), and for an endomorphism `ε` of a complex abelian variety, `H₁((ker ε)°, ℚ) = ker`(`ε` on `H₁(·, ℚ)`); `ker e'' = e·H₁` by 8.8. `p : Z → C'` is an unramified `H_q`-Galois covering: the ramification index `q` of `Z → Y` at points over `y` equals that of `C' → Y`, whose unique point over `y` has index `q`. Transfer (TauCetiRoadmap AlgebraicTopology Stage 5) gives `p_* : H₁(Z, ℚ)^{H} ≅ H₁(C', ℚ)` with `p^*p_* = Σ_{h∈H} h`, and `⟨p_*x, p_*x'⟩ = (q − 1)⟨x, x'⟩` for `H`-invariant `x, x'`. For the branched `G`-covering `Z → Y`, the transfer identity of 9.3 gives `Σ_{g∈G} g = π^*π_*` on `H₁(Z, ℚ)`, so `ker e_G = ker π_*`; under `p_*` this becomes `ker π'_*`, since `π_* = π'_* p_*`. Riemann–Hurwitz: `2g(C') − 2 = q(2g − 2) + (q − 1)`, so `2g(C') − 2g = (2g − 1)(q − 1)`. Naturality: all maps are induced by the coverings and commute with lifted homeomorphisms. (LV20, §8.2.3, p. 41; §7.2, p. 35.) *Needs:* 9.3; 8.1; 8.8; 8.10; 8.11; AbelianSchemesAndArithmeticModuli §§A5.2, A5.6–A5.7; TauCetiRoadmap AlgebraicTopology Stage 6; TauCetiRoadmap JacobianChallenge Layer `D`; TauCetiRoadmap AlgebraicTopology Stage 5.

**Checks.**

- `q = 3, g = 2: C'` has genus 5 and `dim H₁^Pr(C', Y) = 6 = 2·3`.
- For `q=3`, if `î_Z(x,x′)=1` on the invariant Prym subspace, then
  `î_(C′)(p_*x,p_*x′)=2` and the transported Riemann pairing is `−2/(3−1)=−1`,
  agreeing with `−î_Z(x,x′)`. The homological pairing is `2/(3−1)=1`.
- `H₁^Pr` is the orthogonal complement of `π'^*H₁(Y)` in `H₁(C')` (Layer LV.9).
- The branched `G`-cover `Z→Y` uses the branched transfer–deck-sum identity of §9.3; only the intermediate `H_q`-cover is unbranched. Both give the same kernel after applying `p_*`.

### 8.13 The Kodaira–Parshin family (LV20 Definitions 7.2–7.3)

**Definition.** Let `Y` be a smooth projective geometrically connected curve of genus `g ≥ 2` over a number field `K` and `q ≥ 3` a prime. The Kodaira–Parshin curve family `Z_q → Y'_q → Y` is the Hurwitz space of LV20 Proposition 7.1 for `G = Aff(q)`, and the Kodaira–Parshin family is `X_q → Y'_q → Y` with `X_q` the reduced Prym of `Z_q → Y'_q`. It is an abelian-by-finite family of relative dimension `d_q = (g − 1/2)(q − 1)`, it admits a good model over `𝒪_S` for some finite `S` (with `𝒴` proper), and for `y ∈ Y(K)` the fibre `π⁻¹(y)` is `G_K`-equivariantly the set of `Aff(q)`-conjugacy classes of surjections `π₁^geom(Y_{K̄} ∖ {y}) → Aff(q)` nontrivial on a loop around `y` (LV20 property (iii)).

- `Z_q → Y'_q → Y`.
- `X_q → Y'_q → Y` as an abelian-by-finite family.
- `d_q = (g − 1/2)(q − 1)`, i.e. `2d_q = (2g − 1)(q − 1)`.
- A good model over some `𝒪_S` with `𝒴` proper.
- `π⁻¹(y)(K̄) ≃` conjugacy classes of surjections `π₁^geom(Y ∖ y) → Aff(q)` nontrivial at `y, G_K`-equivariantly for `y ∈ Y(K)`.
- `H₁(X_{q,y'}(ℂ), ℚ) ≅ H₁^Pr(Z_{q,y'} ×^{Aff(q)} 𝔽_q, Y(ℂ); ℚ)`.
- `q = 3, g = 2: d = 3`, fibre of size 135.

*Construction.* `Aff(q)` has trivial centre (Layer LV.0), so the Hurwitz space exists. The Hurwitz curve family is projective over `Y′_q` because `Z_q → Y′_q × Y` is finite and `Y` is projective. Riemann–Hurwitz for its degree-`q(q−1)` fibres over a genus-`g ≥ 2` curve gives positive genus, constant on each connected component of `Y′_q`; hence the relative-Jacobian hypotheses of 8.10 hold. The fibre dimension of `ker e''` is constant by 8.12 (computed at complex points, which lie over every point of `Y'_q`), so the reduced Prym is an abelian scheme of relative dimension `d_q` with polarization. Good model: Layer LV.2 (existence after enlarging `S`), with `𝒴` proper because `Y` is. Property (iii) is 8.7 (LV20 Proposition 7.1 `(i)`); `Aff(q)`-conjugacy and `Sym(𝔽_q)`-conjugacy classes agree (Layer LV.0). (LV20, §7.1, Definition 7.2, p. 35; §7.2, Definition 7.3, p. 36; §5, p. 26.) *Needs:* 0.9; 2.1; 2.3; 8.7; 8.10; 8.12.

**Checks.**

- For `g=2` and `q=3`, relative dimension is 3 and the parameter fibre has 135 points.
- For `g=2` and `q=107`, relative dimension is 159.
- The associated degree-`q` curve and the `Aff(q)`-Galois curve have different degrees, `q` and `q(q−1)`; the reduced Prym uses the degree-`q` quotient, not the full Prym of the Galois curve.
- `q = 3, g = 2: d_3 = 3` and #`π⁻¹(y) = 135`.
- `q = 107, g = 2: d_q = 159`.

### 8.14 The map from Kodaira–Parshin fibres to `H¹(Y, ℤ/(q − 1))` (LV20 (5.5))

**Lemma.** Let `y ∈ Y(K), N = q − 1`, and fix a generator of `𝔽_q^×` to identify `λ : Aff(q) → 𝔽_q^×` with a surjection onto `ℤ/N`. Composition with `λ` defines a `G_K`-equivariant map `ψ : π⁻¹(y)(K̄) → M := H¹_et(Y_{K̄}, ℤ/N) = Hom(π₁^geom(Y_{K̄}), ℤ/N)`. In coordinates given by a standard generating system of the free group `π₁(Y(ℂ) ∖ {y}) (M ≅ (ℤ/N)^{2g})`, the image `Υ` of `ψ` is the set of `2g`-tuples whose entries generate `ℤ/N`, and every fibre of `ψ` over `Υ` has `q^{2g−2}` elements. In particular #`π⁻¹(y) = q^{2g−2}·J_{2g}(N)`.

*Proof sketch.* For a surjection `φ` nontrivial at `y, φ(c)` lies in `[Aff(q), Aff(q)] = 𝔽_q^+` because the peripheral class is a product of commutators; so `λ ∘ φ` kills the peripheral class and factors through `π₁^geom(Y_{K̄})` (the kernel of `π₁(Y ∖ y) → π₁(Y)` is normally generated by `c`, also after profinite completion). `λ ∘ φ` depends only on the conjugacy class of `φ` since `ℤ/N` is abelian. Equivariance: `G_K` acts on both sides through its outer action on the geometric fundamental groups, and trivially on `ℤ/N`. Homomorphisms to finite groups from the profinite completion of a free group are homomorphisms from the free group; in the standard generators, surjections nontrivial at `y` are the generating tuples `g ∈ Aff(q)^{2g}` with `∏[g_i, g_i'] ≠ 0`, and LV20 Lemma 2.11 (Layer LV.0) shows that the image of `Λ` is the set of generating tuples of `𝔽_q^×` and each fibre has `q^{2g−1}(q − 1)` tuples. `Aff(q)` acts freely by conjugation (trivial centre) and preserves the fibres of `Λ`, so each fibre of `ψ` has `q^{2g−1}(q − 1)/(q(q − 1)) = q^{2g−2}` elements. (LV20, §5, p. 26; §5, proof of Theorem 5.4, p. 27.) *Needs:* 0.9; 0.10; 0.11; 8.1; 8.13; InverseGaloisAndArithmeticFundamentalGroups §§IG.1.2–IG.1.3; EtaleCohomologyFoundations §§F.0.A1–F.0.A2; InverseGaloisAndArithmeticFundamentalGroups §§IG.1.3, IG.3.1; EtaleDualityAndPerverseSheaves §§0.5–0.7.

**Checks.**

- `q = 3, g = 2: M = (ℤ/2)⁴, Υ` has 15 elements, the fibres have 9, and #`π⁻¹(y) = 135`.
- The count `J_{2g}(N) ≥ N^{2g}/2` is Layer LV.0'`s` generating-tuple count.

### 8.15 Kodaira–Parshin fibres over points with values in a field of characteristic zero

**Lemma.** Let `Y`, `K`, `q` and `Z_q → Y'_q → Y` be as in 8.13 and `N = q − 1`. Let `F ⊇ K` be a field of characteristic zero (for instance a completion `K_v`), `F̄` an algebraic closure, `G_F = Gal(F̄/F)` and `y ∈ Y(F)`, and write `π^{-1}(y) = Y'_q ×_{Y,y} Spec F`, a finite étale `F`-scheme. Put `Γ_y := π₁^et(Y_{F̄} ∖ {y})` (at a geometric base point), let `c_y ⊆ Γ_y` be the set of generators of the inertia subgroups at the points above `y`, and let `G_F` act on `S(Γ_y, c_y, Aff(q))/Aff(q)` (8.2) through the outer action of the arithmetic exact sequence of `Y_F ∖ {y}`. Then: `(i)` for `y' ∈ π^{-1}(y)(F̄)` the restriction of `Z_q → Y'_q × Y` to `{y'} × (Y_{F̄} ∖ {y})` is a connected `Aff(q)`-torsor ramified at `y`, and its monodromy class defines a `G_F`-equivariant bijection `π^{-1}(y)(F̄) ≅ S(Γ_y, c_y, Aff(q))/Aff(q)` onto the `Aff(q)`-conjugacy classes of continuous surjections `Γ_y → Aff(q)` nontrivial on `c_y`; `(ii)` composition with `λ` defines a `G_F`-equivariant map `ψ_y : π^{-1}(y)(F̄) → H¹_et(Y_{F̄}, ℤ/N) = Hom(π₁^et(Y_{F̄}), ℤ/N)` whose image `Υ` is the set of surjective homomorphisms `π₁^et(Y_{F̄}) → ℤ/N` (in the coordinates of a standard generating system, the `2g`-tuples whose entries generate `ℤ/N`) and every fibre of which over `Υ` has `q^{2g−2}` elements, so that #`π^{-1}(y)(F̄) = q^{2g−2}·J_{2g}(N)`; `(iii)` for `y ∈ Y(K)` and a `K`-embedding `K̄ → F̄`, the bijection and the map `ψ_y` attached to the image of `y` in `Y(F)` are those of 8.13 and 8.14, restricted along `G_F → G_K`.

*Proof sketch.* `(i)`: by 8.7 `(ii)` and base change the restriction is an `Aff(q)`-torsor; it is connected because the fibres of `Z_q → Y'_q` are connected, and ramified at `y` because `Z_{q,y'} → Y` is branched exactly at `π(y') = y`. Its monodromy is therefore a surjection `Γ_y → Aff(q)` nontrivial on `c_y`, well defined up to conjugacy. These torsors are the fibres of one torsor over `π^{-1}(y) × (Y_F ∖ {y})` defined over `F`, so replacing `y'` by a `G_F`-conjugate twists the monodromy by the outer action, as in 8.6 `(2)`. Bijectivity: `y` factors through the residue field `F₀ ⊆ F` of its image point of `Y`, which is finitely generated over `K` of transcendence degree at most one; choose an algebraic closure `F̄₀ ⊆ F̄` and a `K`-embedding `F̄₀ → ℂ`, which exists because `ℂ` has infinite transcendence degree over the number field `K`. Pullback from `Y_{F̄₀} ∖ {y}` to `Y_{F̄} ∖ {y}` and to `Y_ℂ ∖ {y}` is an equivalence on finite étale covers and an isomorphism on `π₁^et` (InverseGaloisAndArithmeticFundamentalGroups §IG.1.3, invariance under algebraically closed base extension in characteristic zero), the finite étale `π^{-1}(y)` has the same geometric points over `F̄₀`, `F̄` and `ℂ`, and over `ℂ` the map is the bijection `e^{-1}(y) ≃ S(y)` of 8.5, natural in `y ∈ Y(ℂ)`. `(ii)`: as in 8.14, `φ(c_y)` lies in `[Aff(q), Aff(q)]`, so `λ ∘ φ` factors through `π₁^et(Y_{F̄})`, depends only on the class of `φ` and is `G_F`-equivariant; the transport of `(i)` identifies `Γ_y` with the profinite completion of the free group `π₁(Y(ℂ) ∖ {y})` of rank `2g` (8.1) and `π₁^et(Y_{F̄})` with that of `π₁(Y(ℂ))`, so the count of 8.14 applies. `(iii)`: the same invariance for `K̄ ⊆ F̄`, with the description of 8.7 `(ii)` over `K̄`. (LV20, §5, property (iii), p. 26, and (5.5), p. 27; §7.3, Lemma 7.4 (2) and its proof, pp. 37–38. LV20 works over `K`, with `K̄` and `G_K`; the extension to fields `F ⊇ K` of characteristic zero is this roadmap's own.) *Needs:* 8.1; 8.2; 8.5; 8.6; 8.7; 8.13; 8.14; InverseGaloisAndArithmeticFundamentalGroups §IG.1.3; InverseGaloisAndArithmeticFundamentalGroups Layer IG.0; EtaleCohomologyFoundations §§F.0.A1–F.0.A2.

**Checks.**

- `F = K` gives 8.13 and 8.14; for `q = 3` and `g = 2` every `y ∈ Y(F)` has `135` geometric points above it, `Υ` has `15` elements and the fibres of `ψ_y` have `9`.
- For `F = K_v` and `y ∈ Y(K_v)` not in `Y(K)`, 8.13 says nothing, while `(i)` describes `π^{-1}(y)(K̄_v)` as a `G_{K_v}`-set.
- The geometric generic point of `Y` is covered: there `F₀ = K(Y)` has transcendence degree one, and its algebraic closure embeds in `ℂ` over `K`.
- Surjections `Γ_y → Aff(q)` trivial on `c_y` factor through `π₁^et(Y_{F̄})` and classify unramified covers of `Y_{F̄}`; they are not monodromies of fibres of `Z_q`, which is why the condition on `c_y` is part of `(i)`.

### Examples

- For `g = 2` and `q = 3` (`Aff(3) = Sym(3)`) there are `810` peripheral-nontrivial surjections from the free
  group of rank four onto `Aff(3)` and `810/6 = 135` conjugacy classes; the degree-three covers have genus
  `5`, primitive homology of dimension `6` and reduced Prym of dimension `3`.
- For `g = 2` and `q = 107`, the Kodaira–Parshin family has relative dimension `159`.

### Dependencies

ComplexComparisonPartII §C6.2, `riemannExistence`; §§9.1–9.3 (branched transfer); Layers LV.0, LV.2, LV.3, LV.5; ComplexComparisonPartII §C4.5; ComplexComparisonPartII §§C5.1–C5.2; ComplexComparisonPartII §C5.2; TauCetiRoadmap JacobianChallenge Layer `B`; TauCetiRoadmap AlgebraicCurves Layer 12; ComplexComparisonPartII §C0.4; ComplexComparisonPartII Layer C2; InverseGaloisAndArithmeticFundamentalGroups §§IG.1.3, IG.3.1; TauCetiRoadmap Completed/UniversalCovers Stage 2; InverseGaloisAndArithmeticFundamentalGroups Layer IG.0; InverseGaloisAndArithmeticFundamentalGroups §§IG.1.2–IG.1.3; EtaleCohomologyFoundations §§F.0.A1–F.0.A2; SchemeAndStackFoundations Layer 0; AbelianSchemesAndArithmeticModuli §§A0.1, A1.1; AbelianSchemesAndArithmeticModuli §A2.5; AlgebraicModuliForArithmeticGeometry §7.9; JacobianChallengePartII §§1.2–1.4; TauCetiRoadmap JacobianChallenge Layer `D`; JacobianChallengePartII §§1.2–1.4; AbelianSchemesAndArithmeticModuli §§A5.6–A5.7; TauCetiRoadmap JacobianChallenge Layer `D`; TauCetiRoadmap AlgebraicTopology Stage 6; TauCetiRoadmap AlgebraicTopology Stage 5; EtaleDualityAndPerverseSheaves §§0.5–0.7; Mathlib and Tau Ceti as listed under each target.

## Layer LV.9: `Aff(q)`-covers of surfaces

This layer studies a singly ramified `Aff(q)`-cover `Z → Y` topologically. Its primitive rational
homology, the kernel of pushforward, is the orthogonal complement of the transfer image and carries a
symplectic form. Because `Aff(q)` has trivial centralizer in `Sym(𝔽_q)`, every mapping class of
`Y ∖ {y}` that preserves the cover lifts uniquely to `Z`, which gives the monodromy representation on
primitive homology; intersecting the stabilizers of the finitely many covers gives a common
finite-index subgroup. For a simple closed curve the rank of the lifted twist minus one detects the cycle
type of the monodromy around it, and for a liftable curve the lifted twist is a single symplectic
transvection. Finally, every cover is put in a normal form concentrated on a torus with one boundary
circle, where explicit curves are available.

### 9.1 `Aff(q)`-covers and singly ramified `Aff(q)`-covers (LV20 §8.2)

**Definition.** For a surface `Y` (with boundary or punctures allowed), an `Aff(q)`-cover is a connected surface `Z` with a degree-`q` covering map `π : Z → Y` whose monodromy on a fibre, for some labelling of the fibre by `𝔽_q`, has image `Aff(q)`. After a choice of base point it determines a homomorphism `Cov : π₁(Y, y₀) → Aff(q)`, well defined up to `Aff(q)`-conjugation (the normalizer of `Aff(q)` in `Sym(𝔽_q)` is `Aff(q)`); two `Aff(q)`-covers are isomorphic (homeomorphic over `Y`) if and only if their classes `Cov` agree. The cycle type of `Cov(η)` is well defined for `η ∈ π₁(Y, y₀)` and for free loops. For a closed `Y` of genus `g` and `y ∈ Y`, a singly ramified `Aff(q)`-cover is an `Aff(q)`-cover of `Y ∖ {y}` with nontrivial monodromy around `y` (a `q`-cycle); its compactification `Z` has genus gq `− (q − 1)/2` and a single point over `y`. Up to isomorphism there are finitely many, `Z_1, …, Z_N`, and `Mod(Y ∖ {y})` acts on this finite set.

- An `Aff(q)`-cover of a surface with its monodromy class `Cov`.
- `Cov : π₁(Y, y₀) → Aff(q)` up to conjugacy.
- `Z₁ ≅ Z₂` over `Y ↔ Cov₁` and `Cov₂` are `Aff(q)`-conjugate.
- The cycle type of `Cov(η)`, a partition of `q`, for loops `η`.
- Singly ramified `Aff(q)`-covers of `(Y, y)` and their compactifications.
- `g(Z) =` gq `− (q − 1)/2`.
- Finitely many isomorphism classes `Z_1, …, Z_N`.
- The action of `Mod(Y ∖ {y})` on `{Z_1, …, Z_N}`.
- `q = 3, g = 2: N = 135`, genus 5.

*Construction.* Covering-space classification (Layer LV.5): isomorphism classes of connected degree-`q` coverings correspond to conjugacy classes of transitive actions `π₁ → Sym(𝔽_q)`; if the image is `Aff(q)`, conjugacy under `Sym(𝔽_q)` is conjugacy under the normalizer `Aff(q)` (Layer LV.0). The monodromy around `y` lies in `[Aff(q), Aff(q)] = 𝔽_q^+` (the peripheral class is a product of commutators), so if nontrivial it is a `q`-cycle; the compactification has one point over `y` with ramification index `q`, and Riemann–Hurwitz gives `2g(Z) − 2 = q(2g − 2) + (q − 1)`. `π₁(Y ∖ {y})` is finitely generated, so there are finitely many homomorphisms to `Aff(q)`; mapping classes act through `Out(π₁(Y ∖ {y}))`. (LV20, §8.2, p. 39.) *Needs:* 0.8; 0.9; 5.9; 5.23; 5.24; TauCetiRoadmap Completed/UniversalCovers Stage 2.

**Checks.**

- For `q=3` and `g=2` there are 135 singly ramified isomorphism classes, each compactified source of genus 5.
- A connected cyclic degree-3 cover with monodromy `C₃` is not an `Aff(3)`-cover, despite being transitive.
- A trivial disconnected degree-`q` covering is not an `Aff(q)`-cover.
- `q = 3, g = 2: N = 135` and each `Z_i` has genus 5.
- The trivial cover (`q` disjoint copies) is not an `Aff(q)`-cover.

### 9.2 Primitive homology of a covering

**Definition.** For a positive-degree finite (possibly branched) cover `π:Z→Y` of closed oriented surfaces, allowing disconnected `Z`, primitive rational homology is `H₁^Pr(Z,Y):=ker(π_*:H₁(Z;ℚ)→H₁(Y;ℚ))`. It is the kernel of a linear map; transfer and perfectness are theorems about it (9.3), not part of the definition.

- `H₁^Pr(Z, Y) = ker(π_* : H₁(Z; ℚ) → H₁(Y; ℚ))`.
- `π^* : H₁(Y; ℚ) → H₁(Z; ℚ)` with `π_*π^* = q`.
- `H₁(Z) = π^*H₁(Y) ⊕ H₁^Pr(Z, Y)`, with projection `x ↦ x − q⁻¹π^*π_*x`.
- `H₁^Pr(Z, Y) = (π^*H₁(Y))^⊥`.
- The restricted intersection form is nondegenerate and alternating.
- A lift of a homeomorphism of `Y` preserves `π^*H₁(Y)` and `H₁^Pr`.
- `dim H₁^Pr = dim H₁(Z;ℚ) − 2g(Y) = 2Σ_C g(C) − 2g(Y)`, where `C` ranges over the connected components of `Z`. For connected `Z` this is `2g(Z)−2g(Y)`.
- The sum-zero subspace for a trivial cover.

*Construction.* Take the kernel (Mathlib `LinearMap.ker`) of the singular-homology pushforward. The branched transfer, the decomposition and the symplectic comparison are 9.3. (LV20, §8.2, p. 39; §8.2, pp. 39–40.) *Needs:* 9.1.

**Checks.**

- For the identity covering, primitive homology is zero and the primitive projection is zero.
- For the trivial disconnected double cover, primitive homology consists of pairs `(x,−x)`, with intersection form twice the form on the base.
- For a singly ramified `Aff(3)`-cover of a genus-two surface, primitive homology has dimension 6, and the projection `x↦x−(1/3)π*π_*x` kills the transfer image.
- A trivial (disconnected) cover of degree `q: H₁^Pr = {(x_i) : Σ x_i = 0}`.
- For a singly ramified `Aff(q)`-cover of a genus-`g` surface, `dim H₁^Pr = 2g(Z) − 2g = (2g − 1)(q − 1)`.

### 9.3 Transfer complement and symplectic primitive homology

**Lemma.** Let `π : Z → Y` be a finite covering of positive degree `q` between closed oriented surfaces (allowing disconnected source), orientation-preserving away from the branch points, possibly branched over finitely many points. With rational coefficients, `π_* : H₁(Z) → H₁(Y)` and the transfer `π^* : H₁(Y) → H₁(Z)` satisfy `π_*π^* = q, ⟨π^*a, π^*b⟩ = q⟨a, b⟩` and `⟨π^*a, x⟩ = ⟨a, π_*x⟩` for the intersection forms. Hence `H₁(Z) = π^*H₁(Y) ⊕ H₁^Pr(Z, Y)` with `H₁^Pr(Z, Y) := ker π_* = (π^*H₁(Y))^⊥`, the projection onto `H₁^Pr` is `x ↦ x − q⁻¹π^*π_*x`, and the intersection form restricts to a symplectic form on `H₁^Pr(Z, Y)`. Homeomorphisms of `Z` covering homeomorphisms of `Y` preserve the decomposition. For a finite branched `G`-cover with quotient `Y`, also prove the transfer–deck-sum identity: `π^*π_* = Σ_(g∈G) g_*` on `H₁(Z;ℚ)`.

*Proof sketch.* Define transfer on the unbranched part using AlgebraicTopology Stage 5. Quotient its `H₁` by peripheral loops to recover the homology of the compact surfaces. A transferred peripheral loop is a sum of peripheral loops upstairs (with local ramification multiplicities), so transfer descends. For a `G`-cover, the unbranched identity `π^*π_* = Σ_g g_*` descends through the same quotient, proving the branched transfer–deck-sum identity. `π_*π^* = q` is the degree; the projection formula `⟨π^*a, x⟩ = ⟨a, π_*x⟩` holds for transverse cycles by counting preimages of intersection points; `⟨π^*a, π^*b⟩ = q⟨a, b⟩` follows. Hence `π^*` is injective, `π^*H₁(Y) ∩ ker π_* = 0`, and the decomposition and orthogonality follow by dimension count; nondegeneracy on `ker π_*` follows from nondegeneracy on `H₁(Z)` and on `π^*H₁(Y)`. (LV20, §8.2, p. 39; §8.2, pp. 39–40.) *Needs:* 5.1; 5.6; 9.1; 9.2; TauCetiRoadmap AlgebraicTopology Stage 5; TauCetiRoadmap AlgebraicTopology Stage 6.

**Checks.**

- A trivial (disconnected) cover of degree `q: H₁^Pr = {(x_i) : Σ x_i = 0}`.
- For a singly ramified `Aff(q)`-cover of a genus-`g` surface, `dim H₁^Pr = 2g(Z) − 2g = (2g − 1)(q − 1)`.
- For a genus-two hyperelliptic double cover of the sphere, branched at six points, the transfer image is zero and the deck involution acts as `−1` on `H₁`; thus `π^*π_*=1+ι_*=0`.

### 9.4 Lifted mapping classes and the monodromy maps `Mon` (LV20 (8.2)–(8.5))

**Construction.** In setting `C`, for a singly ramified `Aff(q)`-cover `Z`, let `Mod(Y ∖ {y})_Z` be the stabilizer of its isomorphism class. Each `f ∈ Mod(Y ∖ {y})_Z` has a unique lift `f̃ ∈ Mod(Z)` (the centralizer of `Aff(q)` in `Sym(𝔽_q)` is trivial), giving a homomorphism `Mod(Y ∖ {y})_Z → Mod(Z)` and `Mon_Z : Mod(Y ∖ {y})_Z → Sp(H₁^Pr(Z, Y))`. Let `Mod(Y ∖ {y})' := ⋂_i Mod(Y ∖ {y})_{Z_i}`, a normal subgroup of finite index (the kernel of the action on `{Z_1, …, Z_N}`); `Mon := (Mon_{Z_i})_i : Mod(Y ∖ {y})' → ∏_i Sp(H₁^Pr(Z_i, Y))` (LV20 (8.3)); `π₁(Y, y)' := Push⁻¹(Mod(Y ∖ {y})')`, a normal subgroup of finite index in `π₁(Y, y)`, and `Mon ∘ Push` on it (LV20 (8.5)). For `f ∈ Push(π₁(Y, y)) ∩ Mod(Y ∖ {y})_Z`, the lift acts trivially on `π^*H₁(Y)`.

- `Mod(Y ∖ {y})_Z →* Mod(Z), f ↦ f̃`.
- `f̃` is the only mapping class of `Z` covering `f`.
- `Mon_Z : Mod(Y ∖ {y})_Z →* Sp(H₁^Pr(Z, Y))`.
- `Mod(Y ∖ {y})' = ⋂ Mod(Y ∖ {y})_{Z_i}`, normal of finite index.
- `π₁(Y, y)' = Push⁻¹(Mod(Y ∖ {y})')`, normal of finite index.
- `Mon : Mod(Y ∖ {y})' → ∏_i Sp(H₁^Pr(Z_i, Y))`.
- Lifts of point-pushes act trivially on `π^*H₁(Y)`.
- `Mon_Z(T_e^{n_e})` is the multitwist `∏ T_{e_i}^{n_e/d_i}` on homology.
- `q = 3, g = 2: 135` factors.

*Construction.* Existence of a lift: `f` preserves the class of `Cov`, so the pullback covering is isomorphic to `Z`; composing gives a homeomorphism of `Z°` covering `f`, which extends over the point above `y` (Layer LV.5). Uniqueness: two lifts differ by a deck transformation, i.e. by an element of the centralizer of the monodromy group `Aff(q)` in `Sym(𝔽_q)`, which is trivial (Layer LV.0); the same argument applies to isotopies, so lifting is well defined on mapping classes and multiplicative. `Mon_Z` preserves the intersection form and the decomposition of primitive homology 9.2, so it lands in `Sp(H₁^Pr)`. The action of `Mod(Y ∖ {y})` on the finite set `{Z_i}` has a normal kernel of finite index; its preimage under the homomorphism `Push` is normal of finite index. A point-push is isotopic to the identity on `Y`, so it acts trivially on `H₁(Y ∖ {y}) = H₁(Y)`; by equivariance of the transfer its lift acts trivially on `π^*H₁(Y)`. (LV20, §8.2.1, p. 40; §8.2.2, p. 40.) *Needs:* 0.9; 5.20; 5.24; 5.25; 5.26; 9.1; 9.2; 9.3; Tau Ceti `TauCeti.BilinForm.isometryGroup`.

**Checks.**

- Lifting the identity gives the identity mapping class and identity linear monodromy.
- For `q=3` and `g=2`, the product monodromy has 135 factors, each acting on a six-dimensional primitive space.
- The lift of a point-push acts trivially on the transfer summand `π*H₁(Y)`, while it can act nontrivially on primitive homology.
- `q = 3, g = 2: Mon` has 135 factors, each `Sp` of a 6-dimensional space.
- For `f = T_e^M` with `M` a multiple of `n_e` (Layer LV.5 lifting), `Mon_Z(f)` is the multitwist action on `H₁^Pr`.

### 9.5 Classes of the preimage circles (LV20 Lemma 8.2)

**Lemma.** In setting `C`, let `Z` be a singly ramified `Aff(q)`-cover and `e ⊂ Y ∖ {y}` a nonseparating simple closed curve whose preimage consists of the circles `e_1, …, e_k` (of degrees `d_i`). Then `[e_1], …, [e_k]` are linearly independent in `H₁(Z; ℚ)`; their span meets `π^*H₁(Y)` in `ℚ·π^*[e] = ℚ·Σ_i[e_i]`, and its projection to `H₁^Pr(Z, Y)` has dimension `k − 1`. Consequently `Mon_Z(T_e^{n_e}) − 1` has rank exactly `k − 1` on `H₁^Pr(Z, Y)`, and so does `Mon_Z(T_e^{M}) − 1` for every positive multiple `M` of `n_e`.

*Proof sketch.* By change of coordinates, `Y` has a CW structure with one 2-cell containing `y` in its interior and with `e` in the 1-skeleton; `Y ∖ {y}` deformation retracts onto the 1-skeleton (a wedge of `2g` circles), and `Z ∖ π⁻¹(y)` onto its preimage graph. Since `π⁻¹(y)` is one point, `H₁(Z ∖ π⁻¹(y)) = H₁(Z)`, so `H₁(Z)` is the cycle space of the preimage graph. The `e_i` are cycles with pairwise disjoint edge supports in that graph, so they are linearly independent. If `Σ c_i[e_i] = π^*z` then applying `π_*` gives `q z = (Σ c_i d_i)[e]`, so the intersection with `π^*H₁(Y)` is `ℚ·π^*[e]`, where `π^*[e] = Σ_i[e_i] ≠ 0`; the projection therefore has dimension `k − 1`. The lift of `T_e^{n_e}` is the multitwist `∏ T_{e_i}^{n_e/d_i}`; by Layer LV.5 it acts by `x ↦ x + Σ (n_e/d_i)⟨x, e_i⟩e_i`, whose image is the span of the `[e_i]` (the functionals `⟨·, e_i⟩` are independent). It acts on `π^*H₁(Y)` as `T_e^{n_e}`, with image `ℚ·π^*[e]`; so on `H₁^Pr` the image has dimension `k − 1`. `N := Mon_Z(T_e^{n_e}) − 1` satisfies `N² = 0` (the `e_i` are pairwise disjoint), so `Mon_Z(T_e^{m n_e}) − 1 = mN` has the same rank. (LV20, §8.3, Lemma 8.2, p. 42; §8.3, proof of Lemma 8.2, p. 42.) *Needs:* 5.8; 5.10; 5.12; 5.23; 5.25; 9.2; 9.3; 9.4; TauCetiRoadmap AlgebraicTopology Stage 4.

**Checks.**

- Trivial monodromy along `e: k = q` and the rank is `q − 1`.
- Monodromy a `q`-cycle: `k = 1` and `T_e^q` acts trivially on `H₁^Pr`.

### 9.6 The rank of a lifted twist detects the cycle type (LV20 Lemma 8.3)

**Lemma.** In setting `C`, let `e ⊂ Y ∖ {y}` be a nonseparating simple closed curve and `M` a positive multiple of `n_e`. Then the rank of `Mon_Z(T_e^M) − 1` on `H₁^Pr(Z, Y)` equals `k − 1`, where `k` is the number of cycles of `Cov(e)`, and `k` determines the cycle type of `Cov(e): k = q` for the identity, `k = 1` for a `q`-cycle, and `k = 1 + (q − 1)/r` for an element with nontrivial linear part of order `r`.

*Proof sketch.* The rank statement is LV20 Lemma 8.2 (9.5). The possible cycle types in `Aff(q)` are `(1^q), (q)` and `(1, r, …, r)` with `r | q − 1, r > 1` (Layer LV.0); the number of cycles `k` distinguishes them. (LV20, §8.3, Lemma 8.3, p. 42.) *Needs:* 0.8; 9.5.

**Checks.**

- `q = 5`: the identity, a 5-cycle, and elements with linear part of order 2 or 4 give `k = 5, 1, 3, 2`.
- Two covers with different cycle types along `e` give `Mon(T_e^M)` with fixed spaces of different codimensions.

### 9.7 Liftable curves and their transvections

**Definition.** In setting `C`, a simple closed curve `e ⊂ Y ∖ {y}` is liftable for `Z` if `λ(Cov(e))` generates `𝔽_q^×`.

The order of the arguments matters: Layer LV.0 writes `T_v^r(x) = x + r·ω(v, x)·v`, while the Dehn-twist formula uses `î(x, v)`, so the parameter is `−q` when the two forms are identified.

- `λ(Cov(e))` generates `𝔽_q^×`.
- Liftable curves are nonseparating.
- The degree-one lift `e⁺`.
- `ẽ ∈ H₁^Pr(Z, Y)`, nonzero.
- With `ω` equal to the topological intersection pairing, `Mon_Z(T_e^{q−1}) = T_{ẽ}^{−q}` in the Layer LV.0 convention `T_v^r(x)=x+rω(v,x)v`. Equivalently the actual action is `x↦x+qω(x,ẽ)ẽ`.
- `Ã·B̃ = A⁺·B⁺ − q⁻¹ A·B`.
- `Aff(3)` and a reflection monodromy.

*Construction.* Define liftability by the order of the linear part; conjugation changes neither that order nor the underlying unbased curve. The lift, nonzero primitive class, intersection identity and monodromy formula are established in 9.8. (LV20, §8.3, p. 42; §8.3, p. 43.) *Needs:* 0.8; 5.8; 9.1.

**Checks.**

- For `q=3`, reflection monodromy `x↦−x+b` is liftable, with one degree-one lift and one degree-two lift.
- A nonzero translation has linear part 1 and is not liftable for `q≥3`.
- For a liftable curve `e, T_e^(q−1)` acts on primitive homology by `x↦x+q·î(x,ẽ)ẽ`; the exponent on the base twist is `q−1`, not `q`.
- `q = 3`: a curve with `Cov(e) = (x ↦ −x + b)` is liftable, with `e⁺` over the fixed point.
- A curve with `Cov(e)` a translation is not liftable.

### 9.8 Liftable-curve monodromy and primitive intersection

**Theorem.** In setting `C`, let `e ⊂ Y ∖ {y}` be a simple closed curve that is liftable for `Z` (9.7: `λ(Cov(e))` generates `𝔽_q^×`). Then `e` is nonseparating, `Cov(e)` has cycle type `(1, q − 1)`, the preimage of `e` is `e⁺ ⊔ e⁻` with `e⁺` of degree 1 and `e⁻` of degree `q − 1`, and `ẽ :=` the projection of `[e⁺]` to `H₁^Pr(Z, Y)` is nonzero. `Mon_Z(T_e^{q−1})` is the symplectic transvection `x ↦ x + q⟨x, ẽ⟩ẽ` of `H₁^Pr(Z, Y)`, and for liftable curves `A, B` one has `Ã·B̃ = A⁺·B⁺ − q⁻¹ A·B` (LV20 (8.6)).

*Proof sketch.* `λ ∘ Cov` factors through `H₁(Y)`, so a separating curve has trivial `λ`-part; hence liftable curves are nonseparating. A generator `a` of `𝔽_q^×` has order `q − 1`, so `Cov(e)` has cycle type `(1, q − 1)` and `n_e = q − 1`; the lift of `T_e^{q−1}` is `T_{e⁺}^{q−1}T_{e⁻}`. For `x ∈ H₁^Pr, ⟨x, π^*[e]⟩ = ⟨π_*x, e⟩ = 0` and `π^*[e] = [e⁺] + [e⁻]`, so the multitwist sends `x` to `x + ⟨x, e⁺⟩((q − 1)e⁺ − e⁻) = x + ⟨x, e⁺⟩(q e⁺ − π^*[e])`; since `ẽ = e⁺ − q⁻¹π^*[e]` and `⟨x, ẽ⟩ = ⟨x, e⁺⟩`, this is `x + q⟨x, ẽ⟩ẽ`. `ẽ ≠ 0` by LV20 Lemma 8.2 `(k − 1 = 1)`. (8.6): `qÃ = qA⁺ − π^*A`, so `q²(Ã·B̃) = q²(A⁺·B⁺) − 2q(A·B) + q(A·B)` by the transfer identities. (LV20, §8.3, p. 42; §8.3, p. 43.) *Needs:* 0.8; 0.14; 5.8; 9.2; 9.3; 9.4; 9.5; 9.7.

**Checks.**

- `q = 3`: a curve with `Cov(e) = (x ↦ −x + b)` is liftable, with `e⁺` over the fixed point.
- A curve with `Cov(e)` a translation is not liftable.

### 9.9 Mapping classes of a surface with two boundary circles realize `Sp(V, b)` (LV20 Lemma 8.4)

**Lemma.** Let `W` be a compact surface of genus `h ≥ 1` with two boundary circles, `V := H₁(W; ℤ)` (free of rank `2h + 1`) with the degenerate alternating form induced by `V → H₁(W, ∂W; ℤ)` and Poincaré–Lefschetz duality; its radical `V⁰` is spanned by the class `b` of a boundary circle. Let `Sp(V, b)` be the group of automorphisms of `V` preserving the form and fixing `b`. Then `Mod(W) → Sp(V, b)` is surjective. Consequently `Mod(W)` acts transitively on the set of classes `ℓ ∈ H₁(W, ∂W; ℤ) ≅ Hom(V, ℤ)` with `ℓ(b) = 1`, and every such class is represented by a simple proper arc from one boundary circle to the other; and for classes `v, u ∈ V` with `⟨v, u⟩ = 1` represented by simple closed curves and `k ∈ ℤ`, the class `v + k b` is represented by a simple closed curve.

*Proof sketch.* `1 → Hom(V/V⁰, V⁰) → Sp(V, b) → Sp(V/V⁰) → 1` is exact, the kernel acting by `f ↦ 1 + f`. Capping both boundary circles surjects `Mod(W)` onto the mapping class group of the closed genus-`h` surface (Layer LV.5), which surjects onto `Sp(V/V⁰)` (Farb–Margalit Theorem 6.4). For `v ∉ V⁰` represented by a simple closed curve, `v + b` is also represented by one (band the curve with a boundary circle, replacing `b` by `−b` if necessary); `T_{v+b}T_v⁻¹` acts by `x ↦ x + ⟨x, v⟩b`, and these elements generate `Hom(V/V⁰, V⁰)` because simple closed curves span `V/V⁰` and the form on `V/V⁰` is unimodular. Transitivity: the kernel acts on `{ℓ : ℓ(b) = 1}` by `ℓ ↦ ℓ − μ` for `μ ∈ Hom(V/V⁰, ℤ)`, transitively; any simple proper arc joining the two boundary circles has a class with `ℓ(b) = ±1`, and mapping classes carry it to every class in the orbit. Applying `(T_{u+b}T_u⁻¹)^k` to a simple closed curve representing `v` gives a simple closed curve representing `v + k⟨v, u⟩b = v +` kb. (LV20, §8.4, Lemma 8.4, p. 44; §8.4, proof of Lemma 8.4, p. 44; §8.4, p. 44.) *Needs:* 5.10; 5.12; 5.13; 5.21; 5.22; TauCetiRoadmap AlgebraicTopology Stage 6.

**Checks.**

- `h = 1` (a torus with two holes): `V ≅ ℤ³` with radical `ℤb`, and `Sp(V, b) ≅ SL₂(ℤ) ⋉ ℤ²`.
- The boundary twist `T_b` acts trivially on `V`, consistent with `b` spanning the radical.

### 9.10 Primitive integral lift of a cyclic quotient

**Lemma.** Let `r≥2` and `N≥1`. Every surjective homomorphism `ℤ^r → ℤ/N` has a lift `ℤ^r → ℤ` that is surjective (a primitive integral covector).

*Proof sketch.* Choose integer coordinate lifts `a₁,…,aᵣ`. Their joint `gcd` with `N` is 1. If needed, add `N` to one of `a₂,…,aᵣ` to make `g=gcd(a₂,…,aᵣ)` nonzero. For each prime dividing `g` and `N, a₁` is already nonzero modulo that prime. For each prime dividing `g` but not `N`, choose `k` so `a₁+Nk` is nonzero modulo that prime; use the Chinese remainder theorem for the finitely many choices. Then `gcd(a₁+Nk,a₂,…,aᵣ)=1`, so Bézout gives a surjective integral covector reducing to the given cyclic quotient. Extend a primitive covector to a unimodular basis for its use in normal forms. (LV20, §8.4, p. 43.)

**Checks.**

- For `(2,2) mod 3`, replace the first coefficient by 5 to obtain `gcd(5,2)=1`.
- Rank one would be false: multiplication by 2 on `ℤ/5` has no surjective integral lift.

### 9.11 Normal form of a singly ramified `Aff(q)`-cover (LV20 Proposition 8.5)

**Theorem.** In setting `C`, let `Z` be a singly ramified `Aff(q)`-cover. Then `Y` is the union of `S°_{g−1}` (genus `g − 1`, one boundary circle) and `T°` (genus 1, one boundary circle) glued along their boundary circles, such that: `y` lies in the interior of `T°`; the cover is trivial over `S°_{g−1}`; its restriction to `T°` has trivial monodromy around `∂T°`; and for a standard free basis `β₁, β₂` of `π₁(T ∖ {y})` (`T` the capped torus, `β_i` crossing the cutting curve `α_i` once and not the other), `Cov(β₁)` projects to a generator of `𝔽_q^×` and `Cov(β₂)` is a nonzero translation. Consequently, after conjugation, `Cov(β₁) = (x ↦ cx)` with `c` a generator and `Cov(β₂) = (x ↦ x + 1)`, and `Cov` factors through the map `π₁(Y ∖ {y}) → π₁(T ∖ {y})` collapsing `S°_{g−1}`.

*Proof sketch.* The surjection `λ∘Cov : H₁(Y;ℤ) → ℤ/(q−1)` has rank `2g≥4`. Apply 9.10 (including its CRT argument), then integral Poincaré duality to obtain a primitive class `α₁`; 5.13 represents it by a simple curve avoiding `y`. Take parallel copies `α₁^±` on either side of `y`; they cobound an annulus containing `y`, so `Cov(α₁^+)Cov(α₁^−)⁻¹` is conjugate to the monodromy around `y`, and both lie in `𝔽_q^+` (their `λ`-part is `⟨α₁, α₁⟩ = 0`); so they are not both trivial. Cutting along `α₁^±` and discarding the annulus gives `Y¹` of genus `g − 1` with boundary circles `b₊, b₋`; `Cov` restricted to `π₁(Y¹)` has image in `𝔽_q^+` and factors through `H₁(Y¹; ℤ)`, with `Cov(b₊) = −Cov(b₋) ≠ 0`; conjugating by a scaling, `Cov(b₊) = 1`. The induced map `H₁(Y¹; ℤ) → 𝔽_q^+` lifts to `ℓ : H₁(Y¹; ℤ) → ℤ` with `ℓ(b₊) = 1` (`b₊` is primitive); by Poincaré–Lefschetz duality `ℓ = ⟨·, α₂⟩` with `α₂ ∈ H₁(Y¹, ∂Y¹; ℤ)`, which by LV20 Lemma 8.4 is represented by a simple proper arc joining `b₊` to `b₋`. Cutting `Y¹` along `α₂` gives `Y²` of genus `g − 1` with one boundary circle, over which the cover is trivial (`Cov` is `ℓ mod q`, which vanishes on curves disjoint from `α₂`); the complement of `Y²` in `Y` is a regular neighbourhood of `α₁^± ∪ α₂` together with the annulus, a torus `T°` with one boundary circle containing `y` (Euler characteristics: `(3 − 2g) + (−1) = 2 − 2g`). The monodromy around `∂T° = ∂Y²` is trivial; `β₁` crosses `α₁` once, so `λ(Cov(β₁)) = ±λ`(generator); `β₂` crosses `α₂` once and not `α₁`, so `Cov(β₂) = ±1 ∈ 𝔽_q^+`. Conjugating fixes the fixed point of `Cov(β₁)` at 0 and `Cov(β₂) = +1` (replace `β₂` by its inverse if necessary). `π₁(Y ∖ {y})` is the amalgam of `π₁(S°_{g−1})` and `π₁(T° ∖ {y})` over `∂` (van Kampen); `Cov` kills `π₁(S°_{g−1})` and `∂`, so it factors through `π₁(T° ∖ {y})/⟨⟨∂⟩⟩ = π₁(T ∖ {y})`, free on `β₁, β₂`. (LV20, §8.4, p. 43; §8.4, p. 45; §8.4, Proposition 8.5, p. 45.) *Needs:* 0.7; 5.1; 5.6; 5.10; 5.13; 5.23; 9.1; 9.9; 9.10; TauCetiRoadmap GeometricTopology Layer 1; TauCetiRoadmap AlgebraicTopology Stage 6; TauCetiRoadmap AlgebraicTopology Stage 1.

**Checks.**

- `g = 2, q = 3: T°` carries an `S₃`-cover of the once-punctured torus with `Cov(β₁) = (x ↦ −x), Cov(β₂) = (x ↦ x + 1)`.
- Two normal forms with `c₁ = c₂` give isomorphic covers.

### 9.12 Curves on the torus part of the normal form (LV20 Lemma 8.11)

**Lemma.** In setting `C`, in the normal form, fix `p ∈ ∂T°`, a labelling of the fibre over `p` by `𝔽_q` with `Cov(β₁) = (x ↦ cx), Cov(β₂) = (x ↦ x + 1)`. There are simple closed curves `γ_j (0 ≤ j ≤ q)` on `T° ∖ {y}`, based at `p` and meeting `∂T°` only at `p`, such that: `(i) λ(Cov(γ_j)) = c` for all `j`; (ii) `Cov(γ_j)` fixes exactly `j` modulo `q` (for `j = q`: fixes 0); (iii) the classes of the degree-one lifts `γ_j⁺` span `H₁` of the restricted cover `T̃°` modulo the homology of its boundary; (iv) all `γ_j` have the same germs at `p`.

*Proof sketch.* Let `d` be a push-off of `β₂` into the interior of `T° ∖ {y}`, on the side away from `y`, crossing `β₁` once near the end of `β₁`. Then `T_d^k(β₁)` is a simple loop at `p` representing `β₁β₂^k` (with the twist direction chosen accordingly), for every `k ≥ 0`, and it has the germs of `β₁` at `p` because `T_d` is supported away from p. `Cov(β₁β₂^k) = (x ↦ c(x + k))` fixes ck/`(1 − c)`. The map `k ↦ k* :=` [ck/`(1 − c)`] `(k < q), q* := q`, is a bijection of `[0, q]`; put `γ_{k*} := T_d^k(β₁)`. This gives `(i)`, (ii), (iv). (iii): the covering of `T°` extends over the torus `T` with a single point over `y`, so it suffices that the lifts span `H₁` of the covering `T̃` of `T ∖ {y}` (compare `H₁(T̃°)/H₁(∂T̃°)` with `H₁(T̃)`). The group `π₁(T̃ ∖ {pt}, p̃)` is the stabilizer `H` of 0 in the free group `⟨β₁, β₂⟩`, and the lift of `γ_j` corresponds to `β₂^{−j*}β₁β₂^{j+j*} ∈ H`. In the abelianization, the `j=0` word is `β₁` and the `j=q` word is `β₂^(−q) β₁ β₂^(2q)`, whose difference from `β₁` is `β₂^q`. Schreier gives `H` generated by `β₂^q` and `β₂^`(`−`[cj])`β₁β₂^j` for `0≤j<q`. The bijection between pairs of exponents modulo `q` changes each word only by left or right powers of `β₂^q`, so these words are in the subgroup generated by `β₂^q` and the lifted words. Thus the lifted homology classes span `H_ab`. This does not assert that those homology classes themselves generate the nonabelian `H`. (LV20, §8.6, Lemma 8.11, p. 48; §8.6, proof of Lemma 8.11, p. 49; §8.6, proof of Lemma 8.11, p. 50.) *Needs:* 5.8; 5.11; 5.25; 9.11; Mathlib `Subgroup.closure_mul_image_eq`.

**Checks.**

- `q = 3, c = −1: Cov(β₁β₂^k) = (x ↦ −x − k)` fixes `−k/2`.
- The `γ_j` have classes `(1, k)` in `H₁(T)`, and their lifts span a lattice of rank `2 + (q − 1)` in `H₁(T̃)`.

### Examples

- For the trivial disconnected double cover, primitive homology is `{(x, −x)}` and its intersection form is
  twice that of the base.
- A connected cyclic cover of degree three has monodromy `C₃` and is not an `Aff(3)`-cover.
- For `q = 3`, a curve with reflection monodromy `x ↦ −x + b` is liftable: its preimage has one circle of
  degree one and one of degree two.

### Dependencies

Layers LV.0, LV.5; TauCetiRoadmap Completed/UniversalCovers Stage 2; TauCetiRoadmap AlgebraicTopology Stage 5; TauCetiRoadmap AlgebraicTopology Stage 6; TauCetiRoadmap AlgebraicTopology Stage 4; TauCetiRoadmap GeometricTopology Layer 1; TauCetiRoadmap AlgebraicTopology Stage 1; Mathlib and Tau Ceti as listed under each target.

## Layer LV.10: The monodromy theorem for Kodaira–Parshin families

The monodromy theorem says that the point-pushing subgroup acts on the product of the primitive homologies
of all the singly ramified `Aff(q)`-covers with Zariski-dense image in the product of their symplectic
groups. On one factor, liftable curves with connected intersection graph give a spanning family of
transvections, so the image is dense. Distinct covers are distinguished by the cycle type along some
simple closed curve, so the unipotent fixed spaces have different dimensions and Goursat excludes graphs
between factors. The closure of the point-pushing image is normal in the product and noncentral in each
factor, hence is the product. Through the homology of the reduced Prym this becomes full monodromy of the
Kodaira–Parshin family.

### 10.1 Point-pushing acts non-centrally on each factor (LV20 Lemma 8.6)

**Lemma.** In setting `C`, for every `i`, the image of `π₁(Y, y)'` under `Mon_{Z_i} ∘ Push` is not contained in the centre `{±1}` of `Sp(H₁^Pr(Z_i, Y))`; more precisely it contains a nontrivial unipotent element.

*Proof sketch.* Put `Z = Z_i` in normal form (Layer LV.9) and choose a nonseparating simple closed curve `w` in `S°_{g−1} (g − 1 ≥ 1)` and a curve `w'` in `S°_{g−1}` meeting `w` once. Finger-move `w` along an arc to `y` to get a simple loop `γ` at `y`, isotopic to `w` in `Y`, whose left push-off `a` is isotopic to `w` in `Y ∖ {y}` and whose right push-off `b` bounds, together with `a`, an annulus containing `y` (Farb–Margalit Fact 4.7). Then `Push(γ) = T_a T_b⁻¹`. `Cov(a) = Cov(w) = 1` and `Cov(b)` is conjugate to `Cov(a)` times the monodromy around `y`, a `q`-cycle. So a lifts to the `q` copies `w_1, …, w_q` of `w` in the copies of `S°_{g−1}, b` lifts to one circle `b̃` of degree `q`, and `T_a^q T_b^{−q}` lifts to `∏_j T_{w_j}^q · T_{b̃}⁻¹` (Layer LV.5). The preimage of the annulus is a sphere with `q + 1` holes (Riemann–Hurwitz), so `Σ_j [w_j] = [b̃]` in `H₁(Z)`. Hence `u := Mon_Z(Push(γ)^q)` acts on `H₁(Z)` by `x ↦ x + q Σ_j ⟨x, w_j⟩w_j − ⟨x, b̃⟩b̃ = x + Σ_{j,l} (qδ_{jl} − 1)⟨x, w_j⟩w_l`. For `x = [w'_1]` (the copy of `w'` in the first sheet), `⟨x, w_j⟩ = ±δ_{1j}`, and `(u − 1)x = ±((q − 1)w_1 − Σ_{l≠1} w_l) ≠ 0` because the `w_l` are linearly independent (LV20 Lemma 8.2). So `u` is a nontrivial unipotent on `H₁(Z)`. `u` is the identity on `π^*H₁(Y)` (lifts of point-pushes) and preserves the decomposition, so `u` is a nontrivial unipotent on `H₁^Pr(Z, Y)`. `π₁(Y, y)'` has finite index `k` in `π₁(Y, y)` and is normal, so `γ^{qk!} ∈ π₁(Y, y)'` and `Mon_Z(Push(γ^{qk!})) = u^{k!}`, a nontrivial unipotent (characteristic zero), which is not `±1`. (LV20, §8.5, Lemma 8.6, p. 46; §8.5, proof of Lemma 8.6, p. 46; FM12, §4.2, Fact 4.7, p. 103.) *Needs:* 5.10; 5.12; 5.20; 5.25; 9.2; 9.3; 9.4; 9.5; 9.11; Tau Ceti `LinearMap.GeneralLinearGroup.IsUnipotent`.

**Checks.**

- `q = 3, g = 2: u − 1` has rank 2 on the 6-dimensional primitive homology (the matrix `qI − J` on the three copies has rank `q − 1 = 2`).
- Lawrence and Venkatesh leave this lemma to the reader and sketch an argument through the theorem of the fixed part, Torelli and de Franchis; the proof above is topological.

### 10.2 Distinct covers are distinguished by the cycle type along a simple closed curve (LV20 Lemma 8.8)

**Lemma.** In setting `C`, for non-isomorphic `Z₁, Z₂` among the `Z_i` there is a nonseparating simple closed curve `η ⊂ Y ∖ {y}` such that `Cov₁(η)` and `Cov₂(η)` have different cycle types.

*Proof sketch.* Case `1: λ₁ := λ ∘ Cov₁` and `λ₂ := λ ∘ Cov₂`, as maps `H₁(Y; ℤ) → 𝔽_q^×`, have different kernels. Choose a basis `e_1, …, e_{2g}` of `H₁(Y; ℤ)` with `ker λ₁ = ⟨(q − 1)e_1, e_2, …⟩`; some `e_j (j ≥ 2)` is not in `ker λ₂`. A simple closed curve `η` representing `e_j` (primitive) has `Cov₁(η) ∈ 𝔽_q^+` (cycle type `(1^q)` or `(q)`) and `λ₂(Cov₂(η)) ≠ 1` (cycle type `(1, r, …, r), r > 1`). Case 2: equal kernels. Cut `Y` along the same `α₁` for both covers (Layer LV.9 normal form), normalize `Cov_i(b₊) = 1`, and let `g_i : H₁(Y¹; ℤ) → 𝔽_q^+` be the induced maps. If `g₁ ≠ g₂`, pick a class `v_s` of a geometric symplectic basis of the capped part with `g₁(v_s) ≠ g₂(v_s)`, and `k ≡ −g₁(v_s) mod q`; by LV20 Lemma 8.4 the class `v_s + k b₊` is represented by a simple closed curve `η ⊂ Y¹`, nonseparating in `Y`, with `Cov₁(η) = 1` and `Cov₂(η)` a `q`-cycle. Case `3: g₁ = g₂`. Cut along the same `α₂`, so both covers are in normal form on the same decomposition `Y = S°_{g−1} ∪ T°`, with `Cov_i(β₁) = (x ↦ c_i x), Cov_i(β₂) = (x ↦ x + 1)` and `c₁ ≠ c₂` (otherwise `Cov₁ = Cov₂`, since both factor through the free group `⟨β₁, β₂⟩`). In `T° ∖ {y}` choose disjoint simple arcs `ℓ₁, ℓ₂` from `∂T°` to `∂T°`, parallel copies of `β₂` separated by `y`, whose closures in `T ∖ {y}` represent `β₂` and `β₁β₂β₁⁻¹`; in `S°_{g−1}` choose simple arcs `w, w'` joining their endpoints on `∂`, disjoint from each other except for one transverse crossing (possible since `g − 1 ≥ 1`). The closed curves `d := ℓ₁ ∪ w` and `x := ℓ₂ ∪ w'` are simple, nonseparating, and cross exactly once. For `m ≥ 1, η := T_d^m(x)` is simple; as a free loop it is `x·d^{±m}`, and its image under the collapse `π₁(Y ∖ {y}) → π₁(T ∖ {y})` is conjugate to `β₁β₂β₁⁻¹β₂^{±m}`. Hence `Cov_i(η)` is conjugate to translation by `c_i^{±1} ± m` (the exponent of `c_i` fixed by the composition convention). Choose `m ∈ [1, q − 1]` with `c₁^{±1} ± m ≡ 0: Cov₁(η) = 1` while `Cov₂(η)` is translation by `c₂^{±1} − c₁^{±1} ≠ 0`, a `q`-cycle. The class of `η` is `[x] ± m[d]`, whose `S_{g−1}`-component `[w'] ± m[w]` is primitive, so `η` is nonseparating. (LV20, §8.5, Lemma 8.8, p. 47; §8.5, proof of Lemma 8.8, p. 47.) *Needs:* 0.8; 5.8; 5.10; 5.11; 5.13; 9.1; 9.9; 9.11; TauCetiRoadmap AlgebraicTopology Stage 1.

**Checks.**

- `q = 3: Aff(3) = S₃` and cycle types `(1³), (3), (1, 2)` are all realized.
- Lawrence and Venkatesh draw the curve of case 3 for exponent 2 (their Figure 4); the proof above constructs it for every exponent as a twist of `x` about `d`.

### 10.3 Signed primitive lattice representatives affinely span

A vector `v : ℤ^r` is primitive when the `gcd` of all its coordinates is `1`. Its API identifies this with a cyclic quotient of `ℤ^r` having a
surjective integral lift, with membership in an integral basis for `r ≥ 1`, and with coprime
coordinates; changing sign and applying a unimodular matrix preserve primitivity. These use
Mathlib's `gcd` and the integral basis theory, together with §9.10. Source: LV20 §8.4, p. 43,
and §8.5, proof of Lemma 8.10, p. 48.

**Lemma.** Let `r≥2`. Assign an arbitrary sign `ε(v)∈{−1,1}` to every primitive vector `v` of `ℤ^r`. The differences of the signed vectors `ε(v)v` span `ℚ^r`; in particular choosing one representative of each pair `{v,−v}` suffices (choose `ε(−v)=−ε(v)`).

*Proof sketch.* If a rational linear functional `ℓ` has constant value `c` on the chosen representatives, then `ℓ(v)∈{c,−c}` on every primitive vector. For `i≠j` every `eᵢ+n eⱼ` is primitive, for all integers `n`. The sequence `ℓ(eᵢ)+nℓ(eⱼ)` taking only two values forces `ℓ(eⱼ)=0`. Vary `j` to conclude `ℓ=0` and `c=0`. The annihilator of the span of all differences is zero; finite-dimensional duality proves it is the entire rational space. This is a rational spanning claim, not an integral index-one claim. (LV20, §8.5, Lemma 8.10, p. 48; application in §8.6, pp. 50–51.)

**Checks.**

- `(1,0)` is primitive; `(2,4)` is not, since its coordinate `gcd` is `2`.
- In rank zero the empty-coordinate `gcd` is `0`, so the unique vector is not primitive.
- `(2,3)` is primitive although neither coordinate is a unit of `ℤ`; requiring a unit coordinate would be too strong.
- For rank two, arbitrary signs still give rational affine span `ℚ²`.
- Rank one is excluded: one signed representative gives no nonzero difference.

### 10.4 Primitive vectors avoiding two intersection constraints

**Lemma.** On `ℤ^r` with `r≥2`, let `ℓ₁,ℓ₂` be nonzero rational linear forms. For every bound `B` there is a primitive integral vector `w` with `|ℓ₁(w)|>B` and `|ℓ₂(w)|>B`.

*Proof sketch.* Choose `u=(1,n,n²,…,n^(r−1))` outside the finitely many roots of the two nonzero evaluation polynomials. Then `u` is primitive and both forms are nonzero on `u`. Extend `u` to an integral basis and let `v` be another basis vector. Every `w=v+m u` is primitive, since its coordinates in this basis include 1. As `|m|` grows both absolute values tend to infinity. Signs assigned to primitive representatives leave these absolute values unchanged. (LV20, §8.5, Lemma 8.10, p. 48; application in §8.6, pp. 50–51.)

**Checks.**

- For the standard symplectic lattice of rank two, use this with the pairing against any two nonzero primitive classes.
- A zero form would make the conclusion false.

### 10.5 A connected spanning system of liftable curves (LV20 Lemma 8.10)

**Lemma.** In setting `C`, for a singly ramified `Aff(q)`-cover `Z` there are liftable curves `A_1, …, A_M` on `Y ∖ {y}` such that `(a)` the classes `Ã_s` span `H₁^Pr(Z, Y)`, and `(b)` the graph with an edge between `A_s` and `A_t` whenever `Ã_s·Ã_t ≠ 0` is connected.

*Proof sketch.* Put `Z` in normal form with base point `p ∈ ∂T° = ∂S°_{g−1}` and take the curves `γ_j` of LV20 Lemma 8.11; label the sheets of the trivial cover over `S°_{g−1}` by `𝔽_q` using the labelling at p. Let `W` be a set of simple loops at `p` in `S°_{g−1}`, one for each primitive class. For `w ∈ W`, one of `γ_j·w^{±1}` is represented by a simple closed curve `A(w, j)` (smooth the concatenation at `p`; the branches of `γ_j` and `w` lie on opposite sides of `∂`, and by (iv) the admissible sign depends only on `w`). Its monodromy has linear part `c`, so `A(w, j)` is liftable, with `[A(w, j)⁺] = [γ_j⁺] ± [w_j]` (`w_j` the lift of `w` to the `j`-th sheet). For each sheet `j`, differences of `[A(w,j)⁺]` as `w` varies are the differences of signed primitive representatives. Apply 10.3, rather than assuming arbitrary signed basis differences span. Combine this with 9.12 (LV20 Lemma 8.11) and Mayer–Vietoris to span `H₁(Z;ℚ)`, then project to primitive homology. The projected intersection equals a constant plus `±(δⱼₖ−1/q)` times the intersection of the sheet classes. The coefficient is nonzero. Apply 10.4 to the two nonzero integral linear forms given by pairing against `w₁` and `w₂`, making both products dominate their fixed constants. Either chosen sign works. Thus every two vertices have a common adjacent vertex. Finally choose finitely many vertices spanning the finite-dimensional primitive homology and finitely many paths in the connected graph joining them. Their union is the finite connected spanning system required by the statement. (LV20, §8.5, Lemma 8.10, p. 48; §8.6, p. 50; §8.6, p. 51.) *Needs:* 5.13; 9.2; 9.3; 9.7; 9.8; 9.11; 9.12; 10.3; 10.4; TauCetiRoadmap AlgebraicTopology Stage 3.

**Checks.**

- `g = 2, q = 3: W` can be taken to be the primitive classes of the genus-1 part, and finitely many `A(w, j)` already span the 6-dimensional primitive homology.
- The constant term `[γ_j⁺]·[γ_k⁺] − q⁻¹[γ_j]·[γ_k]` is bounded independently of the third loop `w₃ ∈ W` chosen by 10.4, which is what makes 'large enough' possible.

### 10.6 Zariski density on one factor (LV20 Lemma 8.9)

**Lemma.** In setting `C`, for each `i`, the image of `Mon_{Z_i} : Mod(Y ∖ {y})_{Z_i} → Sp(H₁^Pr(Z_i, Y))` is Zariski dense, and so is the image of every finite-index subgroup, in particular of `Mod(Y ∖ {y})'`.

*Proof sketch.* For the liftable curves `A_s` of LV20 Lemma 8.10 (10.5), `Mon(T_{A_s}^{q−1}) = T_{Ã_s}^{−q}` (Layer LV.9), so the Zariski closure contains the root groups `{T_{Ã_s}^r}` (Layer LV.0). The `Ã_s` span and have connected intersection graph, so by LV20 Lemma 2.14 (Layer LV.0) the closure is `Sp(H₁^Pr(Z_i, Y))`. The closure of the image of a finite-index subgroup has the same identity component (ReductiveGroups Layer 3), and `Sp` is connected. (LV20, §8.5, Lemma 8.9, p. 47.) *Needs:* 0.15; 0.19; 0.21; 9.4; 9.7; 9.8; 10.5; Tau Ceti `TauCeti.Symplectic.geometricallyConnectedCommHopfAlgProperty_coordinateHopfAlgebra`; TauCetiRoadmap ReductiveGroups Layer 3.

**Checks.**

- `q = 3, g = 2`: the closure is `Sp₆` for each of the 135 covers.
- The `(−q)`-th powers of the transvections `T_{Ã_s}` already have Zariski closure containing the full root groups.

### 10.7 Zariski density on the product (LV20 Lemma 8.7)

**Lemma.** In setting `C`, the image of `Mon : Mod(Y ∖ {y})' → ∏_i Sp(H₁^Pr(Z_i, Y))` is Zariski dense.

*Proof sketch.* Identify the factors (all of dimension `(2g − 1)(q − 1)`) with one symplectic space by symplectic isomorphisms; let `G` be the Zariski closure. Each projection of `G` is `Sp` (one-factor density lemma; the projection of the closure is the closure of the projection). For `i ≠ j`, the curve `η` of LV20 Lemma 8.8 gives different cycle types of `Cov_i(η), Cov_j(η)`; for `M` a common multiple of the orders `n_η` for all `Z_k, T_η^M ∈ Mod(Y ∖ {y})'`, and `Mon_i(T_η^M), Mon_j(T_η^M)` are unipotent with fixed spaces of different codimensions (LV20 Lemma 8.3). LV20 Lemma 2.12 (Layer LV.0, symplectic Goursat) gives `G = ∏_i Sp`. (LV20, §8.5, Lemma 8.7, p. 46.) *Needs:* 0.15; 0.26; 9.4; 9.6; 10.2; 10.6; TauCetiRoadmap ReductiveGroups Layer 3.

**Checks.**

- `N = 1` is 10.6.
- Without 10.2 (LV20 Lemma 8.8), the closure could be the graph of a conjugation between two factors.

### 10.8 Closed normal subgroups of products of symplectic groups

**Lemma.** Let `k` be an algebraically closed field of characteristic zero, `(V_i, ω_i) (1 ≤ i ≤ N)` symplectic spaces of dimension `≥ 2` and `H ⊆ ∏_i Sp(V_i)` a Zariski-closed normal subgroup whose projection to each factor is not contained in the centre `{±1}`. Then `H = ∏_i Sp(V_i)`.

*Proof sketch.* For `h ∈ H` with `h_i ∉ {±1}` and `s` in the `i`-th factor subgroup, the commutator `[h, s] = (1, …, [h_i, s], …, 1)` lies in `H`. Let `N_i` be the closed subgroup generated by all commutators `[h_i,s], s∈Sp(V_i)`. The identity [`h_i`,st]`=[h_i,s]·s[h_i,t]s⁻¹` makes `N_i` normal. If it were central, the regular map `s↦[h_i,s]` from connected `Sp(V_i)` to `{±1}` would be constant with value 1, forcing `h_i` central, a contradiction. Closed normal subgroups of `Sp(V_i)` are `Sp(V_i)` or central (ReductiveGroups Layer 6), so `H` contains the `i`-th factor subgroup for every `i`. (LV20, §8.5, p. 46.) *Needs:* 0.15; 0.17; Tau Ceti `TauCeti.Symplectic.geometricallyConnectedCommHopfAlgProperty_coordinateHopfAlgebra`; TauCetiRoadmap ReductiveGroups Layer 3; TauCetiRoadmap ReductiveGroups Layer 6.

**Checks.**

- `N = 1`: a closed normal subgroup of `Sp(V)` containing a non-central element is `Sp(V)`.
- The subgroup `{±1}^N` is normal and central in each factor, so the hypothesis is needed.

### 10.9 Zariski density of the point-pushing monodromy (LV20 Theorem 8.1)

**Theorem.** In setting `C`, the map `Mon ∘ Push : π₁(Y, y)' → ∏_{i=1}^N Sp(H₁^Pr(Z_i, Y))` has Zariski-dense image.

*Proof sketch.* `Push(π₁(Y, y)) = ker(Forget)` is normal in `Mod(Y ∖ {y})`, so `Push(π₁(Y, y)') = Push(π₁(Y, y)) ∩ Mod(Y ∖ {y})'` is normal in `Mod(Y ∖ {y})'`. The Zariski closure `H` of its image is therefore normal in the closure of `Mon(Mod(Y ∖ {y})')`, which is `∏_i Sp` by LV20 Lemma 8.7 (subgroups normalizing a group normalize its closure). By LV20 Lemma 8.6 each projection of `H` is non-central; the lemma on closed normal subgroups of symplectic products gives `H = ∏_i Sp`. (LV20, §8.2.2, Theorem 8.1, p. 41.) *Needs:* 0.15; 5.20; 9.4; 10.1; 10.7; 10.8; TauCetiRoadmap ReductiveGroups Layer 3.

**Checks.**

- `q = 3, g = 2`: the closure is a product of 135 copies of `Sp₆`.
- The theorem is the topological form of full monodromy for the Kodaira–Parshin family.

### 10.10 The Kodaira–Parshin family has full monodromy (LV20 §8.2.3)

**Theorem.** Let `Y` be a smooth projective geometrically connected curve of genus `g ≥ 2` over a number field `K ⊂ ℂ` and `q ≥ 3` a prime. The Kodaira–Parshin family `X_q → Y'_q → Y` has full monodromy: for `y ∈ Y(ℂ)`, the Zariski closure of the monodromy of `π₁(Y(ℂ), y)` on `H¹_B(X_{q,y}(ℂ), ℚ) = ⊕_{y' ↦ y} H¹_B(X_{q,y'}(ℂ), ℚ)` contains `∏_{y'} Sp(H¹_B(X_{q,y'}(ℂ)), ω_{y'})`.

*Proof sketch.* `Y(ℂ)` is a closed surface of genus `g` (Layer LV.8). The fibre `π⁻¹(y)` is the set of `Aff(q)`-conjugacy classes of surjections `π₁(Y(ℂ) ∖ {y}) → Aff(q)` nontrivial at `y`, which is in bijection with the singly ramified `Aff(q)`-covers `Z_1, …, Z_N` via `y' ↦ Z_{q,y'} ×^{Aff(q)} 𝔽_q` (Layer LV.9). The analytic Kodaira–Parshin curve family restricted to `Y(ℂ)` is the configuration family of Layer LV.5 attached to the Hurwitz covering (Layer LV.8); so the monodromy of `γ ∈ π₁(Y(ℂ), y)` permutes the `y'` as `Push(γ)` permutes the `Z_i`, and for `γ ∈ π₁(Y, y)'` it acts on the `y'`-summand of `H₁` by the lift of `Push(γ)`, which is unique on the degree-`q` quotient (trivial centralizer) and commutes with the `Aff(q)`-action on `Z_{q,y'}`. The identification `H₁(X_{q,y'}(ℂ), ℚ) ≅ H₁^Pr(Z_i, Y; ℚ)` (Layer LV.8) is natural for such lifts and matches the polarization with the intersection form up to a nonzero factor; so on `π₁(Y, y)'` the monodromy on `⊕_{y'} H₁(X_{q,y'})` is `Mon ∘ Push`, and the monodromy on `H¹_B` is its contragredient. By LV20 Theorem 8.1 the Zariski closure of the image of `π₁(Y, y)'` is `∏ Sp`; dualizing preserves this, and the image of `π₁(Y(ℂ), y)` contains that of `π₁(Y, y)'`. This is LV20 (5.1), and full monodromy does not depend on `y` or `ι`. (LV20, §8.2.3, p. 41; §5, p. 26.) *Needs:* 3.11; 5.26; 8.1; 8.5; 8.7; 8.12; 8.13; 9.1; 9.4; 10.9; AbelianSchemesAndArithmeticModuli §§A5.6–A5.7; ComplexComparisonPartII §§C5.1–C5.2.

**Checks.**

- `q = 3, g = 2`: the closure contains a product of 135 copies of `Sp₆`.
- Property `(i)` before LV20 Theorem 5.4.

### Examples

- For `g = 2` and `q = 3` the point-pushing monodromy is Zariski dense in a product of `135` copies of `Sp₆`.

### Dependencies

Layers LV.0, LV.3, LV.5, LV.8, LV.9; TauCetiRoadmap AlgebraicTopology Stage 1; TauCetiRoadmap AlgebraicTopology Stage 3; TauCetiRoadmap ReductiveGroups Layer 3; TauCetiRoadmap ReductiveGroups Layer 6; AbelianSchemesAndArithmeticModuli §§A5.6–A5.7; ComplexComparisonPartII §§C5.1–C5.2; Mathlib and Tau Ceti as listed under each target.

## Worked examples

- **The smallest affine example.** For `q = 3`, `Aff(3) = Sym(𝔽₃)`. For a curve of genus two there are `810`
  surjections from the free group of rank four onto `Aff(3)` that are nontrivial on the product of commutators, and
  `810/6 = 135` classes modulo conjugation; the corresponding degree-three covers have genus `5`, primitive rational
  homology of dimension `6` and reduced Prym of dimension `3`. The monodromy theorem then concerns `135` factors `Sp₆`. This
  checks at once the conjugacy quotient, the Riemann–Hurwitz count `g(C′) = qg − (q − 1)/2` and the distinction between the
  degree-`q` quotient and the degree-`q(q − 1)` Galois cover.
- **Transfer.** For the trivial disconnected double cover of a surface, primitive homology is `{(x, −x)}` with twice the
  base intersection form; a connected cyclic cover of degree three has monodromy `C₃` and is not an `Aff(3)`-cover.
- **Period varieties.** For `E = k × k` and `V = E²` with the standard form, the period variety is `ℙ¹ × ℙ¹`, and the
  `E`-stable subspace `k² × 0` is excluded from the componentwise-rank-one Grassmannian although its total dimension is
  right. A symplectic plane gives `ℙ¹` and the zero space `Spec k`.
- **Short orbits.** `A` `7`-cycle contributes fully to `size_v`, an `8`-cycle not at all, and a fixed point together with an
  `8`-cycle gives `size_v = 1/9`.
- **Hodge weights.** `ℚ_p(1)` has `t_H = −1`; jumps `−1` and `+1` together give `t_H = 0`. At `K = ℚ(i)` the prime `3` is
  friendly, the primes above `5` are not, and `2` is ramified. The reciprocity identities of Layer LV.1 hold on an open
  subgroup of units, with `χ_cyc(Art_F(u)) = N(u)^{−1}`.

## Downstream consumers

- **GaloisSectionsPadicPeriodMaps** uses Layers LV.0–LV.4, the small-orbit proportion and general position for
  Lagrangians of Layer LV.7, and the Kodaira–Parshin family with its full monodromy (Layers LV.8 and LV.10) for its
  finiteness theorems on Galois sections of curves of genus at least two.
- The method of Layers LV.2–LV.4 (Gauss–Manin transport on residue disks, period maps and the centralizer bound) is the
  entry point for the higher-dimensional applications of Lawrence–Venkatesh and its successors, which are not part of
  this roadmap.

## Scope and ownership

This roadmap owns:

1. **Linear algebra of the method** (Layer LV.0): centralizers of semilinear automorphisms and their
   dimension, Frobenius centralizers over unramified extensions, the affine group `Aff(q)` of a prime
   field as a permutation group (cycle types, centralizer and normalizer in `Sym(𝔽_q)`, the
   commutator-product map), counting generating tuples of `ℤ/N`, isotropic subgroups of a perfect
   pairing, symplectic transvections, Zariski closures of groups generated by transvections, and the
   Goursat theorems for products of simple Lie algebras and of symplectic groups.
2. **Galois-representation inputs** (Layer LV.1): Faltings's finiteness lemma for pure representations
   with integral Frobenius polynomials, the largest CM-or-totally-real subfield, friendly places,
   purity of Hodge–Tate exponents of de Rham characters, the weight of a filtration, and the Hodge-weight
   identities for pure and induced representations at a friendly place.
3. **Abelian-by-finite families** (Layer LV.2): the families, their good models over rings of
   `S`-integers, the de Rham bundle over the finite étale algebra, residue disks, formal horizontal
   sections with their `p`-adic and complex convergence, `p`-adic and complex Gauss–Manin transport,
   and crystalline Frobenius on the fibres.
4. **Period maps** (Layer LV.3): Lagrangian Grassmannians and the Lagrangian period variety of a
   symplectic module over a finite étale algebra, the algebraic monodromy group and full monodromy, the
   `p`-adic and complex period maps, their common power series, Zariski density of the period image,
   and finiteness of preimages on a curve.
5. **The finiteness criterion** (Layer LV.4) and its application: finiteness on the base of an
   abelian-by-finite family (Layer LV.7).
6. **Surface topology for the monodromy theorem** (Layer LV.5): surfaces with boundary and punctures,
   their classification, homology and intersection forms, simple closed curves, mapping class groups,
   Dehn twists and their action on homology, point-pushing and the Birman exact sequence, capping,
   surjectivity of the symplectic representation, configuration fibrations, and lifts of twists and
   point-pushes to finite covers. Its mapping class groups and Dehn twists are those of topological
   surfaces with punctures and marked points, built from homeomorphisms as point-pushing and covers
   require; GeometricTopology Layer 1.7.2 owns the mapping class groups of compact smooth surfaces,
   built from diffeomorphisms, and their Dehn twists, and its twist `T_c` is the inverse of the
   twist of 5.11.
7. **The Kodaira–Parshin family** (Layers LV.8–LV.10): surjections onto a centre-free group that are
   nontrivial on a peripheral class, Hurwitz spaces of covers branched at one point and their descent,
   the idempotents of `ℚ[Aff(q)]`, the reduced relative Prym, `Aff(q)`-covers of surfaces with their
   primitive homology, lifted monodromy, liftable curves and normal form, the monodromy theorem, and
   full monodromy of the Kodaira–Parshin family.

The finiteness theorem of Layer LV.7 and the Kodaira–Parshin family with its full monodromy
(Layers LV.8–LV.10) are the inputs through which the method reaches the rational points of a curve of
genus at least two. Neither Mordell's conjecture nor the S-unit theorem is a target here; see the list
below of what is left to other roadmaps.

It uses, and does not redevelop:

- period rings, de Rham and crystalline representations, filtered `φ`-modules, weak admissibility and the
  crystalline comparison for abelian schemes with good reduction (PadicHodgeTheory §§8.1–8.3,
  CrystallineCohomology); abelian schemes, polarizations, dual abelian schemes, the de Rham bundle with
  its Gauss–Manin connection and the de Rham–Betti comparison (AbelianSchemesAndArithmeticModuli);
- Hermite–Minkowski (ArithmeticGaloisDuality §R02.3.1); this supplies bounded-degree
  extension finiteness to the Frobenius test-set argument. FaltingsFinitenessAndIsogenyTheorems
  §R28.5.1 supplies Weil-polynomial finiteness and §R28.5.2 the semisimple Frobenius test set; the semisimple trace criterion
  is ArithmeticGaloisRepresentations §1.8;
- Strassmann's theorem over a complete nonarchimedean field (RestrictedPowerSeries §2.4);
- The universal Legendre curve over `ℤ[1/2][λ, 1/(λ(λ−1))]` (TauCetiRoadmap ModularCurves, Layer 4C);
- The one-dimensional affine group `TauCeti.AffineGroup F = F ⋊ F^×` with its translation and linear
  subgroups, its order and its Frobenius-group structure (Tau Ceti at `2fd255d`,
  `TauCeti/GroupTheory/SpecificGroups/Affine/Basic.lean`); this roadmap adds the permutation-group statements
  about `Aff(q)` that the covers need;
- Chebotarev density, global and local Artin reciprocity and the unramified local theory
  (TauCetiRoadmap Chebotarev, ClassFieldTheory, LocalFieldsRamification); Galois representations (ArithmeticGaloisRepresentations §§6.1–6.3),
  Frobenius polynomials at good reduction (WeightsInEtaleCohomology Layer R34.2) and
  Néron–Ogg–Shafarevich (NeronModelsAndSemistableAbelianVarieties §5.1); Weil numbers and purity
  (DeligneWeightsAndPurity, WeightsInEtaleCohomology);
- algebraic groups, their Lie algebras, closed subgroups and identity components (TauCetiRoadmap
  ReductiveGroups); geometric orbit maps, stabilizer fibres and reduced locally closed orbits for
  smooth affine groups, including algebraically closed base change (ReductiveGroups §§3A.1–3A.2);
  Grassmannians (Mathlib `Module.Grassmannian` and AlgebraicModuliForArithmeticGeometry);
  scheme foundations, spreading out and étale cohomology (SchemeAndStackFoundations); analytification,
  GAGA and general Riemann existence (ComplexComparisonPartII §C6.2, `riemannExistence`); étale fundamental groups and the punctured-curve specialization
  (InverseGaloisAndArithmeticFundamentalGroups); relative Picard schemes and Jacobians (TauCetiRoadmap
  JacobianChallenge and AlgebraicCurves); étale duality on curves (EtaleDualityAndPerverseSheaves);
- singular homology, van Kampen, cellular homology, transfer, Poincaré–Lefschetz duality and relative
  homotopy (TauCetiRoadmap AlgebraicTopology); the Serre-fibration homotopy exact sequence,
  its pointed-set end, naturality and relative-CW lifting (DGFloer Layer 1 item 2); covering spaces, the universal cover and the lifting
  criterion (TauCetiRoadmap Completed/UniversalCovers); manifolds with boundary, collars, gluing and
  isotopy extension (TauCetiRoadmap GeometricTopology, Layer 1); the pinned library’s
  `TauCeti.GLSymplecticFin.eq_top_of_root_subgroups` in
  `LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/TorusGeneration` supplies symplectic-group
  generation over every field. A symplectic basis transports it to `Sp(V,ω)`, and the formulas of 0.14
  identify the long roots with rank-one transvections and the short roots with products of them.
  The geometric connectedness of Sp is
  `TauCeti.Symplectic.geometricallyConnectedCommHopfAlgProperty_coordinateHopfAlgebra`.

It leaves to other roadmaps:

- The sections of Lawrence–Venkatesh after §8 (hypersurfaces, the Ax–Schanuel input, unlikely
  intersections); this roadmap covers the one-dimensional arguments of §§2–8 except the S-unit theorem
  and the deduction of Mordell's conjecture;
- the S-unit theorem (LV20 Theorem 4.1), the first application of the method: DiophantineApproximationAndTranscendence
  §2.4 proves the unit equation for finitely generated subgroups of the multiplicative group of any field
  of characteristic zero;
- Mordell's conjecture (LV20 Theorem 5.4), which HeightsRationalPointsAndObstructions §6.4 proves as the
  curve case of Faltings's theorem on rational points of subvarieties of abelian varieties (its §5.9);
- any effective bound on the number or the height of the rational points: the method is ineffective and
  nothing here computes `Y(K)`.

## Exact supplier contracts

### From Mathlib (pinned at `1b1ccf4`)

- Fields and Galois theory: `Field.exists_primitive_element`, `IsGalois.of_fixed_field`, `FixedPoints.finrank_eq_card`,
  `InfiniteGalois.fixedField_fixingSubgroup`, and `InfiniteGalois.fixingSubgroup_fixedField`.
- Number fields: `NumberField.IsCMField` with `NumberField.IsCMField.complexEmbedding_complexConj`,
  `NumberField.maximalRealSubfield`, the S-integers and S-units `Set.integer`, `Set.unit` of a Dedekind domain,
  `NumberField.Units.logEmbedding`, `NumberField.Units.dirichletUnitTheorem.unitLattice_span_eq_top`,
  `IsArithFrobAt`, `cyclotomicCharacter` (with target
  `ℤ_p^×`; prime-to-`p` roots of unity are not in its scope),
  and `ZMod.card_units_eq_totient`.
- Linear algebra: `LinearMap.BilinForm.IsAlt`, `LinearMap.BilinForm.Nondegenerate`, `LinearMap.BilinForm.orthogonal`,
  `LinearMap.BilinForm.finrank_orthogonal`, `LinearMap.transvection`, `LinearEquiv.transvection` (for a form `f` and a vector
  `v` with `f v = 0`), `Matrix.SL2.transvection_induction` (over a field, not integral symplectic generation),
  `Module.finrank_baseChange`, `Module.Flat.ker_lTensor_eq`, `Ideal.quotientInfRingEquivPiQuotient`,
  `Submodule.le_of_le_smul_of_le_jacobson` (Nakayama), `IsSemisimpleRing.exists_algEquiv_pi_matrix_divisionRing`
  (Wedderburn–Artin), `Representation` and `Representation.asModule`, `AffineEquiv`, `CharacterModule` with
  `CharacterModule.dual_surjective_of_injective`, and `AddChar.card_eq`.
- Grassmannians: `Module.Grassmannian` (submodules with finite projective quotient of constant rank — the quotient
  convention used throughout) and `Module.Grassmannian.functor`.
- Lie algebras: `LieAlgebra.IsSimple` and `LieAlgebra.Symplectic.sp`.
- Power series and analysis: `MvPowerSeries`, `MvPowerSeries.IsRestricted` with `MvPowerSeries.IsRestricted.subring`,
  `PowerSeries.IsRestricted`, `Nat.factorization_factorial_le_div_pred` (Legendre's bound `v_p(n!) ≤ n/(p − 1)`),
  `HasFPowerSeriesOnBall`, `FormalMultilinearSeries.radius`, `HasFPowerSeriesAt.apply_eq_zero`,
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, `MvPolynomial.funext`, `MvPolynomial.vanishingIdeal`,
  `MvPolynomial.zeroLocus`.
- Schemes: `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.Etale`, `AlgebraicGeometry.IsProper` with
  `AlgebraicGeometry.IsProper.eq_valuativeCriterion`, `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.IsIntegral`,
  `IrreducibleSpace`, `AlgebraicGeometry.spread_out_of_isGermInjective` (a morphism of stalks spreads out; the spreading
  of whole families is SchemeAndStackFoundations'), `AlgebraicGeometry.Scheme.Hom.normalization` (a scheme only: its
  finiteness and smoothness are theorems, 8.7 and SchemeAndStackFoundations Layer 0), and `CommAlgCat.FiniteEtale`.
- Topology: `FundamentalGroup.mul_def` (`p * q = q.trans p`), `IsCoveringMap.monodromyPerm`, `IsCoveringMap.liftHomotopy`,
  `IsCoveringMap.existsUnique_continuousMap_lifts` (lifting from a simply connected, locally path-connected domain),
  `AlgebraicTopology.singularHomologyFunctor`, `CategoryTheory.PreGaloisCategory.IsFundamentalGroup`, and
  `Subgroup.closure_mul_image_eq` (Schreier).

### From Tau Ceti (pinned at `2fd255d`)

- Number fields: `NumberField.exists_isArithFrobAt`.
- Representations and linear algebra: `Rep.mackeyDecomposition` (algebraic, no continuity; the continuous form is
  ArithmeticGaloisRepresentations §1.3), `TauCeti.nonempty_linearEquiv_of_finrank_linearMap_eq` (multiplicity criterion
  over a semisimple algebra), `TauCeti.BilinForm.isometryGroup` (the group `Sp(V, ω)` of a nondegenerate alternating
  form) and `LinearMap.GeneralLinearGroup.IsUnipotent`.
- Symplectic transvections in coordinates, for 0.14: `TauCeti.GLSymplecticFin.symplecticTransvection v c`, the element
  `x ↦ x + c·ω(v, x)·v` of the standard symplectic group of `ω(x, y) = xᵀ·JFin·y` on `Fin (m + m) → R` over a
  commutative ring `R`, with `coe_symplecticTransvection_mulVec`, `symplecticTransvection_add`,
  `symplecticTransvection_inv`, `symplecticTransvection_smul`, `mul_symplecticTransvection_mul_inv` and
  `toLin'_symplecticTransvection` (it is `LinearMap.transvection`), in
  `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Transvection.lean`.
- Algebraic groups: `TauCeti.Symplectic.geometricallyConnectedCommHopfAlgProperty_coordinateHopfAlgebra` (the coordinate
  group `Sp_{2m}` is geometrically connected), the Lie algebra of a product `Derivation.tensorProductLieEquiv`, and the
  equality criterion `TauCeti.HopfIdeal.eq_of_le_of_finrank_quotientLie_le` for nested smooth connected closed subgroups.
- Topology: `TauCeti.UniversalCover`, `TauCeti.CoveringSpace.monodromyEquivalence` (covers of a path-connected, locally
  path-connected, semilocally simply connected space are functors on the fundamental groupoid),
  `TauCeti.FiniteCoveringSpace.instProfiniteCompletionIsFundamentalGroup`, and
  `TauCeti.LocalCoefficientSystem.monodromyRepresentation` with its transport API.
- Plane topology, for §5.2: the Schoenflies theorem
  `TauCeti.IsJordanCurve.exists_homeomorph_image_sphere`
  (`TauCeti/Analysis/Complex/Conformal/Jordan/Schoenflies.lean`: for a Jordan curve `C ⊆ ℂ`, a
  homeomorphism of `ℂ` carrying the unit circle onto `C` and the closed unit disk onto
  `filledHull C`), and the cone `Homeomorph.sphereCone σ : ℂ ≃ₜ ℂ` over a homeomorphism `σ` of
  the unit circle, which agrees with `σ` on the circle (`Homeomorph.sphereCone_apply_coe`,
  `TauCeti/Analysis/Normed/Module/Ball/Radial/Cone.lean`).
- At this pin: symplectic bases over any field (`LinearAlgebra/BilinearForm/SymplecticBasis`,
  used in 3.2 and 0.17); the tower compatibility of local Frobenius
  `frobeniusAlgEquiv_restrictScalars_restrictNormal` with `orderOf_frobeniusAlgEquiv` (used in
  0.6); surjectivity of the Lie differential for formally smooth comorphisms
  `derivationCompLieHom_surjective_of_formallySmooth`; `TauCeti.AffineGroup F = F ⋊ F^×` acting faithfully on `F`, its translation
  and linear subgroups, their complementarity, its order and its Frobenius-group structure
  (`TauCeti/GroupTheory/SpecificGroups/Affine/`); 0.7 is stated on it. Brown’s collaring theorem `IsLocallyCollared.isCollared` (`Geometry/Manifold/Boundary/Collar/Brown`) gives collars of boundaries of compact surfaces.

- The affine permutation subgroup is the range of Mathlib `MulAction.toPermHom` for
  `TauCeti.AffineGroup`; faithfulness is the instance in
  `TauCeti.GroupTheory.SpecificGroups.Affine.Basic`. Use `SemidirectProduct.rightHom` for the
  linear part, `TauCeti.affineTranslationSubgroup`, `TauCeti.affineLinearSubgroup`,
  `TauCeti.mem_affineTranslationSubgroup_iff`, `TauCeti.mem_affineLinearSubgroup_iff`,
  `TauCeti.card_affineGroup` and `TauCeti.card_affineLinearSubgroup` for the factors and orders.
  `TauCeti.AffineGroup.isMultiplyPretransitive_two` in
  `TauCeti.GroupTheory.SpecificGroups.Affine.Primitive` supplies two-transitivity; faithfulness
  and the two-point formula give its sharp form. These objects and results are consumed directly.
- Rational subgroup averages are `TauCeti.groupAlgebraSubgroupAverage ℚ H`, from
  `TauCeti.Algebra.MonoidAlgebra.Torsion`. Their idempotence is
  `TauCeti.isIdempotentElem_groupAlgebraSubgroupAverage`; a finite subgroup has positive order,
  so its order is nonzero in `ℚ`. This uses the character sum `TauCeti.subgroupCharSum` and its
  translation and squaring identities from `TauCeti.Algebra.MonoidAlgebra.SubgroupCharSum`.
  No second averaging element or idempotence theorem is introduced. For the trivial subgroup
  the supplied average is `1`; on a nontrivial subgroup it is not `1`, as
  `TauCeti.groupAlgebraSubgroupAverage_ne_one` confirms.

### From TauCetiRoadmap roadmaps

- **ReductiveGroups** Layers 2, 3, 6 and 7: Lie algebras of smooth affine groups and the adjoint representation; closed
  subgroup schemes, quotients and identity components; centres and semisimple groups; split structure theory.
  §§3A.1–3A.2 supply geometric orbit maps, stabilizer fibres, reduced locally closed orbits and
  openness in the orbit closure for smooth affine groups, with algebraically closed base-change
  comparisons; §3A.3 supplies finite-union dimension comparisons. Sections 0.15–0.17 add the
  unit-group and symplectic results; §0.18 adds the stabilizer-dimension formula, scheme-theoretic
  transporters and orbit-closure bounds, retaining general finite-type algebraic groups.
- **LocalFieldsRamification** Layer 2: for `ℚ_p ⊆ K ⊆ L` finite unramified, `L/ℚ_p` is cyclic generated by arithmetic
  Frobenius, `σ^{[K:ℚ_p]}` generates `Gal(L/K)` with fixed field `K`; composita of unramified extensions are unramified;
  the residue correspondence.
- **NumberFieldArithmetic** Layers 1.5, 2.3 and 5 (5.3 `semilocalEquiv`, 5.6 decomposition groups): unramified
  primes in composita, Frobenius orders and residue degrees, `K_v ⊗_K L ≅ ∏_{w|v} L_w`.
- **Chebotarev** Layer 10: every conjugacy class of a finite Galois group is the Frobenius class of infinitely many
  unramified primes, so of one outside any finite set.
- **ClassFieldTheory** Layer 7 (absolute local Artin map, `cyclotomicCharacter_artinMap`:
  `χ_cyc(Art_F(u)) = N_{F/ℚ_p}(u)^{−1}` on units) and Layer 11 (global Artin reciprocity for finite abelian extensions,
  compatible with the local maps and trivial on principal ideles). The passage to continuous characters of `G_K` is
  1.8.
- **ModularCurves** Layer 4C: the universal Legendre curve `y² = x(x − 1)(x − λ)` over `ℤ[1/2][λ, 1/(λ(λ − 1))]`.
- **JacobianChallenge** Layers B (genus `dim H¹(X, 𝒪)`, Serre duality) and D (relative Picard functor, `Pic⁰`,
  properness); **AlgebraicCurves** Layer 12 (12E: the cohomological genus equals the function-field genus).
- **AlgebraicTopology** Stages 1 (van Kampen), 2 (singular homology and local coefficients), 3 (Mayer–Vietoris with
  the pinned sign), 4 (cellular homology), 5 (covers, transfer `p_*p^* = deg` and `p^*p_* = Σ g_*` for unbranched regular
  covers, Serre fibrations and the bundle-to-fibration bridge), 6 (Poincaré–Lefschetz duality for smooth compact
  manifolds) and 8 (relative homotopy, Hurewicz, Whitehead). The topological surface statements these do not contain
  — Schönflies, triangulation, duality for topological surfaces and asphericity — are
  5.2–5.24.
- **DGFloer** Layer 1 item 2: the Serre-fibration homotopy exact sequence, including
  the boundary `π₁(B) → π₀(F)`, component actions, pointed-set exactness and naturality;
  disk/cube lifting extended to relative CW pairs. The bundle-to-Serre-fibration bridge
  supplies the hypotheses for the evaluation and configuration bundles in §§5.20–5.23.
- **FuchsianOrbifolds** Layer 2: geodesic polygons and the Poincaré side-pairing theorem; 5.14a verifies the closed-surface polygon hypotheses and proves its centralizers.
- **GeometricTopology** Layer 1: manifolds with boundary, collars, gluing along boundary pieces.
- **Completed/UniversalCovers** Stages 0–2: the universal cover as path classes, deck transformations
  (`Deck ≃ π₁^op`), the lifting criterion and the Galois correspondence of covers.
- **EtaleCohomologyFoundations** §F.0.2 (`VanishingCycles.finiteEtaleGaloisCategory`): finite étale
  covers and their fundamental-group actions, including the finite-abelian torsor interpretation of
  `H¹(X, A)`. Sections F.0.A1–F.0.A2 supply the arithmetic fundamental-group exact sequence,
  its outer action, and decomposition and inertia subgroups. Sections F.2.1–F.2.2 (`VanishingCycles.properBaseChange`,
  `VanishingCycles.smoothBaseChange`) give torsion proper base change and invertible-torsion smooth
  base change. Section F.4 gives adic realization. They identify proper geometric `H¹_et` after
  extension of algebraically closed fields, as used in §4.1.

### From other roadmaps

- **ArithmeticGaloisDuality** §R02.3.1, `RestrictedRamification.finite_unramifiedOutside_of_finrank_le`:
  finitely many embedded extensions of a number field of degree at most a fixed bound, unramified
  outside a fixed finite set of places. This is the bounded-degree input to §§1.1 and 7.9.
- **FaltingsFinitenessAndIsogenyTheorems** §§R28.5.1–R28.5.2: finiteness of monic integral polynomials of any fixed degree and root absolute
  value, and a finite Frobenius test set for semisimple continuous representations. The local
  test-set target §1.1 also identifies traces of representations without semisimplicity, by applying
  the supplied semisimple criterion to their semisimplifications (ArithmeticGaloisRepresentations
  §1.7). Its proof above retains the direct image-algebra argument.
  For degree `d ≥ 0`, residue cardinality `q ≥ 2` and integral weight `w ≥ 0`, specialize the
  root absolute value to `q^(w/2)`. Monicity bounds each coefficient by the corresponding elementary
  symmetric-polynomial bound; Mathlib `Polynomial.finite_mahlerMeasure_le` gives the general
  bounded-Mahler-measure finiteness. Sources: LV20 §2.3, proof of Lemma 2.3, p. 9;
  Faltings 1983 §6, proof of Satz 5, printed pp. 362–363.

**Checks of the Weil-polynomial supplier.**

- For `d = 1, q = 4` and `w = 1` the possibilities are `X−2` and `X+2`.
- For `d = 0` the unique polynomial is 1, with no roots to check.
- For `d = 2, q = 3` and `w = 1, X²−3` is allowed: purity alone does not prescribe the sign of the constant coefficient.
- Integrality is essential: the polynomials `X²−2aX+1, −1 < a < 1` rational, already give infinitely many monic rational polynomials with roots of absolute value 1.

- **MetaplecticAutomorphicForms** §0.9a, `exists_lagrangianComplement`: Lagrangian complements, adapted symplectic bases and transitivity over every field; this roadmap’s §3.2 extends a prescribed Lagrangian basis.
- **RestrictedPowerSeries** §2.4 (Strassmann): a nonzero restricted one-variable series over a
  complete nonarchimedean field has at most as many closed-ball zeros as its last Gauss-norm
  maximizing index; the statement allows arbitrary radii and complete isometric extensions.
  Layer LV.3 uses it on the compact residue disk over `K_v`.
- **FiniteFlatGroupsAndIntegralPadicHodgeTheory** §§R07.3.1–R07.3.2: the filtered
  `(φ,N)`-module and its `N = 0` subcategory, strict morphisms, tensors, duals, determinants,
  the Hodge and Newton numbers `FilteredPhiNModule.tH`, `FilteredPhiNModule.tN` and weak admissibility.
  Integer filtration indices range over all of `ℤ`; negative jumps are retained.
- **PadicHodgeTheory** §3.2 supplies the mean Hodge weight `t_H/rank` of a nonzero
  filtered space, using the preceding carrier. Section 3.3 supplies period functors from
  PadicPeriodRings §§6.1–6.3, 7.1–7.3 on the carriers of §§3.1–3.3, 5.1–5.6, their exactness and strictness on de Rham representations, compatibility
  with tensors, duals and determinants, rank-one local algebraicity and de Rham finite induction.
  For a `ℚ_p`-valued character of jump `k`, its composition with local Artin equals
  `N_(F/ℚ_p)^k` near `1` on units, and its quotient by `χ_cyc^(−k)` has finite inertia image.
  Crystalline induction across an unramified extension is restriction of scalars on periods.
  Sections 3.4–3.5 supply filtered Frobenius-module structure and weak admissibility, including
  induced filtrations on crystalline subrepresentations. Sections 8.1–8.2 supply rational
  crystalline comparison for a proper smooth model, its Hodge filtration, cup products,
  polarization and finite-base-extension compatibility; §8.3 specializes it to abelian varieties.
- **CrystallineCohomology** §§CR.1.3–CR.1.4 (crystals as modules with quasi-nilpotent integrable connection on a lift,
  with Taylor-series transition maps; `(p)` has topologically nilpotent divided powers for `p > 2`), §CR.2.3
  (`H^q_cris(X₀/W(k)) ≅ H^q_dR(𝔛/W(k))` for a smooth proper lift), Layer CR.3:Frobenius-isogeny with §CR.3.4 (semilinear,
  functorial, multiplicative crystalline Frobenius, bijective after inverting `p`), §CR.7.3 (relative crystalline
  cohomology and the Gauss–Manin connection).
- **DeformationAndDerivedPatchingAlgebra** §1.10 (Cohen structure: a complete unramified discrete valuation
  ring with perfect residue field `k` is `W(k)`).
- **AbelianSchemesAndArithmeticModuli**: §§A0.1–A0.2 and A1.1, A1.6 (abelian schemes over any base, base change,
  relative dimension; elliptic curves with unit discriminant are abelian schemes of dimension one with their principal
  polarization), §A2.5 (polarizations and their base change), §A3.7 (polarized Weil pairings), §A4.3 (first de Rham
  cohomology: locally free of rank `2g`, Hodge sequence, Gauss–Manin connection over a smooth base over a field,
  polarization pairing, perfect for invertible degree), §A4.4 and §A5.7 (`H¹_et(A_{K̄}, ℚ_ℓ) = V_ℓ(A)^*`, functorial in
  homomorphisms), §§A5.1–A5.6 (complex abelian varieties as tori with Riemann forms; analytic families and the
  Betti–de Rham comparison with Gauss–Manin).
- **JacobianChallengePartII** §§1.2–1.4: for a smooth projective curve `Z → B` with geometrically connected fibres of
  positive genus, `Pic⁰_{Z/B}` is an abelian scheme with its canonical principal polarization, compatibly with base change.
- **AlgebraicModuliForArithmeticGeometry** §1.3 (Grassmannians of a coherent sheaf, Plücker embedding, base change),
  §1.7 (rank and incidence loci), §7.9 (`spaceSectionComponentCriterion`: an identity component with smooth geometrically
  reduced fibres of locally constant dimension over a reduced locally Noetherian base is open and
  smooth and commutes with base change; when the ambient group is separated and the component fibres are proper, the relative component is proper and closed), §9.1 (regular coordinates and algebraic
  Taylor expansion at a point of a smooth scheme over a field of characteristic zero).
- **ArithmeticGaloisRepresentations** §1.8 (Brauer–Nesbitt: finite-dimensional semisimple
  representations of any group over a characteristic-zero field are isomorphic when their traces
  agree everywhere), §1.6 (compact-image stable lattices), §1.3 (induction from open subgroups; the continuous Mackey decomposition for `H` open
  and `D` closed), §1.12 (restriction to normal subgroups preserves semisimplicity), §6.3 / good-reduction local Euler factor (for an abelian variety with
  good reduction at `u ∤ p`, `V_p` is unramified at `u` and the Frobenius polynomial is the integral characteristic
  polynomial of the reduced Frobenius, independent of `p`), §7.6 (the closed subgroup defined by
  `TauCeti.HopfIdeal.vanishingIdeal` for a subgroup of `G(K)`, with `G` affine of finite
  type; compatibility of closure with images of algebraic-group homomorphisms over an
  algebraically closed field). The pinned ideal interface is in
  `TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Points/Vanishing.lean`.
- **NeronModelsAndSemistableAbelianVarieties** §5.1 (Néron–Ogg–Shafarevich).
- **DeligneWeightsAndPurity** §§0.1–0.2 (Weil numbers: products, inverses, conjugation) and §1.4 (the Weil estimate for
  Frobenius of an abelian variety over `𝔽_q`); **WeightsInEtaleCohomology** Layers R34.1–R34.2 (purity and integrality of
  Frobenius polynomials outside a finite set, with their behaviour under subquotients, sums, duals, tensor products,
  determinants, twists — which enlarge the exceptional set by the places above `p` — restriction and induction).
- **SchemeAndStackFoundations** Layer 0 (finitely presented schemes and spreading out of models and their properties
  over a localization of `𝒪_K`; dimension theory of schemes of finite type over a field; normalization in finite
  extensions of function fields, finite for Nagata bases); §2.1 (`Sheaf.derivedPushforward`).
- **DerivedDeRhamCohomology** §§2.12–2.13 (`DeRham.complex` and pullback of ordinary forms),
  §5.8 (`baseLinearFilteredDerived`, `schemeDeRhamRealization`) supplies the base-linear carriers for §2.1a.
- **ComplexComparisonPartII** §C0.4 (`𝒪_{X,x} → 𝒪_{X^an,x}` is flat with isomorphic completions), Layer C2 (GAGA for proper
  schemes), §C4.5 (connectedness of affine curves), §§C5.1–C5.2 (algebraic de Rham–Betti comparison; for smooth proper
  `f` the analytic Gauss–Manin connection has `R^q f_*ℂ` as horizontal sections; relative Hodge bundles in characteristic
  zero). Section C6.2, `riemannExistence`, supplies finite étale/topological cover equivalence for every finite-type complex scheme, including `F(Y)` and `Y′ × Y ∖ Γ_e`.
- **InverseGaloisAndArithmeticFundamentalGroups** Layer IG.0 (fundamental groups and their actions), §IG.1.3 (invariance
  under algebraically closed base change in characteristic zero), §IG.1.2
  (inertia at punctures: peripheral inertia is the prime-to-`p` Tate module), §IG.3.1 (Riemann existence for punctured
  curves and the extension to branched covers).
- **EtaleDualityAndPerverseSheaves** §§0.5–0.7 (trace and Poincaré duality on curves, the cup-product pairing).

## References

- **LV20**: Brian Lawrence and Akshay Venkatesh, [Diophantine problems and p-adic period mappings](https://arxiv.org/pdf/1807.02721v3),
  arXiv:1807.02721v3 (2019), 76 pp.; Invent. Math. 221 (2020), 893–999. Locators refer to arXiv version 3, whose printed
  pages are the PDF pages.
- **BC09**: Olivier Brinon and Brian Conrad, [CMI summer school notes on p-adic Hodge theory](https://math.stanford.edu/~conrad/papers/notes.pdf),
  preliminary version (2009).
- **FM12**: Benson Farb and Dan Margalit, A primer on mapping class groups,
  version 5.0 (Princeton University Press, 2012); printed page numbers (PDF page minus ten).
- **Mil-CM**: `J`. `S`. Milne, [Complex Multiplication](https://www.jmilne.org/math/CourseNotes/CM.pdf), course notes.
- **SGA1**: `A`. Grothendieck and `M`. Raynaud, [Revêtements étales et groupe fondamental (SGA 1)](https://arxiv.org/pdf/math/0206203),
  arXiv:math/0206203v2 (Documents Mathématiques 3, SMF, 2003); page numbers of that edition.
- **Del85**: Pierre Deligne, [Preuve des conjectures de Tate et de Shafarevitch](http://www.numdam.org/item/SB_1983-1984__26__25_0.pdf),
  Séminaire Bourbaki, exposé 616 (1983/84), Astérisque 121–122 (1985).
- **Fal83**: Gerd Faltings, Endlichkeitssätze für abelsche Varietäten über Zahlkörpern,
  Invent. Math. 73 (1983), 349–366; DOI: 10.1007/BF01388432.
- **BO78**: Pierre Berthelot and Arthur Ogus, Notes on Crystalline Cohomology,
  Princeton University Press (1978).
- **GX13**: Jean Gallier and Dianna Xu, A Guide to the Classification Theorem for Compact Surfaces,
  Springer (2013); printed page numbers (PDF page minus ten).
- **Hat02**: Allen Hatcher, [Algebraic Topology](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf), Cambridge University Press
  (2002); printed page numbers.
- **Mil-iAG**: `J`. `S`. Milne, [Algebraic Groups: the theory of group schemes of finite type over a field](https://www.jmilne.org/math/CourseNotes/iAG200.pdf),
  version 2.00 (2015).
- **Mil-LAG**: `J`. `S`. Milne, [Lie Algebras, Algebraic Groups, and Lie Groups](https://www.jmilne.org/math/CourseNotes/LAG.pdf),
  version 2.00 (2013).
- **Mil-CFT**: `J`. `S`. Milne, [Class Field Theory](https://www.jmilne.org/math/CourseNotes/CFT.pdf), version 4.03 (2020).
- **Mil-AV**: `J`. `S`. Milne, [Abelian Varieties](https://www.jmilne.org/math/CourseNotes/AV.pdf), version 2.0 (2008).
- **Stacks**: The Stacks project, [stacks.math.columbia.edu](https://stacks.math.columbia.edu), cited by tag.
