# Roadmap: Donaldson–Thomas theory, a dictionary

**Summary.** Donaldson–Thomas papers state their theorems in a shared vocabulary: constructible
functions and the Behrend function, d-critical loci with their canonical bundles and orientations,
the DT perverse sheaf, derived moduli of objects with their homology, Gieseker and tilt stability,
motivic and cohomological Hall algebras, BPS sheaves, Joyce's vertex algebras, the
Kontsevich–Soibelman motivic invariant, stable pairs and descendent insertions. This roadmap defines
each notion at the generality the papers use, with Checks that pin it down. It proves no theorem of
the papers: existence, gluing, integrality, wall-crossing and representability results are cited
where a definition needs them.

The standing setting is this. Algebraic layers work over an algebraically closed field K of
characteristic 0. d-critical loci are also defined over algebraically closed fields of
characteristic ≠ 2 and over ℂ analytically. Sheaf-theoretic layers work over ℂ with rational
coefficients, on separated complex schemes of finite type, on complex analytic spaces, and on stacks
through their atlases.

The headline statements are these.

- *The Behrend function sees nilpotents.* For the fat point X = Spec K[x]/(x²), the signed
  normal-cone cycle is 2[0] and ν_X(0) = 2, while the reduced point has ν = 1. For the node
  V(xy) ⊂ 𝔸², ν(0) = −2.
- *Joyce's sheaf S_X splits in characteristic 0.* Let X be a scheme locally of finite type over an
  algebraically closed field K of characteristic 0, or a complex analytic space. Then
  S_X = K_X ⊕ S⁰_X. In affine form: for every K-algebra A and ideal I ⊆ A, the classes f + I² with
  df ∈ I·Ω_A restrict on Spec(A/I)_red to exactly the locally constant functions, the K-span of the
  idempotents of A/√I. In characteristic p > 2 the splitting fails: x^p is a section of S over 𝔸¹,
  while S⁰ = 0.
- *Twisted monodromy normalises quadratic forms.* For f = z₁² + ⋯ + z_n² on ℂⁿ, the perverse sheaf
  of vanishing cycles is ℚ at the origin, with monodromy (−1)ⁿ and twisted monodromy the identity.
- *The two tilt slopes agree.* On a smooth projective threefold with H ample, b ∈ ℝ and α > 0,
  ν_(αH,bH) = (ν_(b,w) − b)/α exactly when w = b²/2 + α²/6.

Its nearest neighbours: SchemeAndStackFoundations, for algebraic stacks, intersection theory and
good moduli spaces; MixedHodgeModulesAndIrregularHodgeTheory, for constructible complexes, perverse
sheaves and vanishing cycles, algebraic and analytic; VirtualFundamentalClass, for the intrinsic
normal cone behind the Behrend function; BridgelandStability, for the slicings and tilts of the
stability layer; QuasicoherentSheavesOnPrestacks, for the prestacks and perfect modules of derived
moduli.

**Layer guide.**

- Layer 0: constructible functions, Euler obstructions and critical loci.
- Layer 1: the Behrend function.
- Layer 2: S_X, d-critical loci and stacks, canonical bundles, orientations, Bussi's structure.
- Layer 3: twisted perverse sheaves, vanishing cycles, the DT perverse sheaf.
- Layer 4: derived moduli of objects, quiver and flag stacks, slope stability of quiver
  representations, perfect complexes, homology with coefficients.
- Layer 5: Joyce's weak stability conditions, Gieseker and tilt stability, Mukai vectors,
  semistable moduli.
- Layer 6: stack functions, motivic Hall algebras, ε and Joyce–Song invariants.
- Layer 7: cohomological and categorical Hall products.
- Layer 8: Lie algebra objects and BPS sheaves.
- Layer 9: graded vertex algebras and Joyce's vertex algebra.
- Layer 10: ind-constructible categories, motivic Milnor fibres, orientation data, motivic DT
  invariants.
- Layer 11: stable pairs, Fitting supports, descendents.

## Conventions

- **Fields and stacks.** K is an algebraically closed field of characteristic 0 unless a section
  says otherwise. An Artin K-stack is an algebraic stack in the sense of SchemeAndStackFoundations
  §1.19, locally of finite type over K. It has affine geometric stabilisers when every stabiliser
  group of a K-point is affine (JOY06 Definition 2.4, p. 4). F(K) is the set of isomorphism classes
  of K-points.
- **Euler characteristics.** χ(Y) of a separated finite-type K-scheme is Σ(−1)ⁱ dim H^i_c(Y, ℚ_ℓ),
  the rational compactly supported étale cohomology of EtaleCohomologyFoundations F.4.5, where each
  H^i_c(Y, ℚ_ℓ) is finite-dimensional and only finitely many are nonzero. It is the rationalisation of
  the adic compactly supported cohomology of F.4.2–F.4.3, built from the lower-shriek functor of
  F.2.5 on torsion coefficients. Over ℂ it equals the compactly supported and the ordinary
  topological Euler characteristic of Y^an.
- **Gradings.** Sheaf cohomology is graded cohomologically. Homology H_* and Borel–Moore homology are
  graded homologically, with H^BM_n = (H^n_c)^∨ (DAV24 §2.3, p. 15). A smooth stack 𝔛 has its
  fundamental class in H^BM_(2 dim 𝔛).
- **Perverse sheaves.** Coefficients are ℚ. The perverse t-structure, Verdier duality 𝔻 and
  intersection complexes are MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3, whose varieties
  are separated complex schemes of finite type, not necessarily reduced; a constructible complex on
  such an X is a complex of sheaves on X^an, so X and X_red carry the same ones. Vanishing cycles
  are normalised as there: pφ_f = Rφ_f[−1] (§1.4), so pφ_f preserves perversity.
- **Twisted monodromy.** On PV_(U,f) the twisted monodromy is (−1)^(dim U) times the monodromy
  (BBDJS15 Definition 2.12, p. 12). It makes the monodromy of every nondegenerate quadratic form the
  identity.
- **Quadratic normal forms.** The normal quadratic form q_UV of an embedding of critical charts is
  normalised so that z² has q = dz⊗dz, half its Hessian (JOY15 Proposition 2.25, (2.17), pp. 18–19).
- **Square roots.** A square root of a line bundle L is a line bundle M with an isomorphism
  M⊗M ≅ L. The principal ℤ/2-bundle comparing two square roots is a μ₂-torsor in the sense of
  SchemeAndStackFoundations §1.15; §2.11 describes its class by a line bundle with a trivialised
  square. Its rank-one local system L_Q is characterised by
  π_*ℚ_Q ≅ ℚ ⊕ L_Q (BBDJS15 Definition 2.9, p. 10).
- **Euler forms.** χ(E, F) = Σ(−1)ⁱ dim Ext^i(E, F). For a quiver Q with a_ij arrows from i to j,
  χ_Q(γ, δ) = Σ_i γ_i δ_i − Σ_(i,j) a_ij γ_i δ_j (KS11 §2.2, p. 10).
- **Hall products.** In every Hall product the subobject is the first factor (BRI12 §4.2).
- **Gieseker order.** Monic polynomials are ordered as in JS12 Example 3.8 (pp. 27–28): a polynomial
  of lower degree is larger, and polynomials of equal degree compare by their values at large
  arguments.
- **Tilt slopes.** BMT14 writes ν_(ω,B) and FT24 writes ν_(b,w). Section 5.2 records the dictionary.
  BMT14 Definition 3.2.3 (p. 12) prints μ_(ω,B)(E/F) where ν_(ω,B)(E/F) is meant.
- **Mukai pairing.** (v, w) = −∫ v^∨·w, so (v(E), v(F)) = −χ(E, F) (BM14 §5, p. 18).
- **Descendents.** τ_k(γ) carries the sign (−1)^(k+1) and uses ch_(k+2) of the universal complex I,
  not of the universal sheaf. For stable pairs, τ_k(γ) and the operator built in the same way from
  ch_(k+2) of the universal sheaf 𝔽 without the sign differ by (−1)^k, since
  ch_(k+2)(I) = −ch_(k+2)(𝔽) (11.3).
- **Notation.** Subscripts and superscripts with several symbols are written in parentheses, as
  K_(X,s) and q^(1/2).

## Layer 0: Constructible functions, Euler obstructions and critical loci

### 0.1 Constructible functions on Artin stacks

Let K be algebraically closed of characteristic 0, and F an Artin K-stack, locally of finite type,
with affine geometric stabilisers (JOY06 Definitions 4.1 and 4.3, p. 12; Proposition 4.6, p. 14;
Definition 4.8, pp. 14–15; Definition 5.1, pp. 19–20; Definition 5.5, p. 22).

- **Constructible sets.** C ⊆ F(K) is constructible when it is a finite union of the sets G(K) for
  finite-type substacks G of F. It is locally constructible when its intersection with every
  constructible set is constructible.
- **Constructible functions.** f : F(K) → ℚ is constructible when it has finite image and each
  level set f⁻¹(c) with c ≠ 0 is constructible. It is locally constructible when f·1_C is
  constructible for every constructible C. CF(F) ⊆ LCF(F) are the ℚ-algebras of constructible and
  locally constructible functions, under pointwise operations, and CF_ℤ(F) ⊆ CF(F) is the group of
  ℤ-valued constructible functions.
- **Naive Euler characteristic.** For C constructible, χ^na(C) = χ(Y) for a separated finite-type
  K-scheme Y such that C is pseudo-isomorphic to Y(K) in JOY06's sense (§3.4 and Definition 4.8).
  Such a Y exists and χ(Y) does not depend on it (JOY06 Proposition 4.7, p. 14). The weighted form
  is χ^na(F, f) = Σ_c c·χ^na(f⁻¹(c)).
- **Pullback and pushforwards.** A 1-morphism φ : F → G of finite type induces φ^* : CF(G) → CF(F),
  f ↦ f∘φ_* (JOY06 Definition 5.5). For every φ, f ↦ f∘φ_* maps LCF(G) to LCF(F): φ_* and the
  projection F × G → F are pseudomorphisms, so for D ⊆ F(K) constructible, φ_*(D) is constructible
  and D ∩ φ_*⁻¹(f⁻¹(c)) is the projection of the graph of φ_* cut with D × (f⁻¹(c) ∩ φ_*(D)), a
  constructible set (JOY06 Proposition 4.6 (a)–(b)). For every φ the naive pushforward is
  CF^na(φ)(f)(y) = χ^na(F, f·1_(φ_*⁻¹(y))), φ_*⁻¹(y) being locally constructible. Let
  m_φ(x) = χ(Iso(φ_*x)/φ_*Iso(x)) / χ(Ker φ_*), defined when every χ(Ker φ_*) is nonzero. Then the
  stack pushforward is CF^stk(φ)(f) = CF^na(φ)(m_φ·f). The naive pushforward is functorial,
  CF^na(ψ∘φ) = CF^na(ψ)∘CF^na(φ) (JOY06 Theorem 4.9, p. 15, cited).

*Needs:* SchemeAndStackFoundations §§1.18–1.21 (algebraic stacks, points, stabilisers);
EtaleCohomologyFoundations F.2.5 (the lower-shriek functor on torsion coefficients), F.4.2–F.4.3
(adic compactly supported cohomology), F.4.5 (rational coefficients and finite-dimensional
H^i_c(Y, ℚ_ℓ)).

**Checks.**

- χ(ℙ¹) = 2, χ(𝔸¹) = 1 and χ(𝔾_m) = 0. Additivity on the decomposition 𝔸¹ = {0} ⊔ 𝔾_m gives
  1 = 1 + 0.
- χ^na(B𝔾_m) = 1, since B𝔾_m has one K-point. The stack pushforward of 1 along B𝔾_m → Spec K is
  undefined, since χ(𝔾_m) = 0.
- Along φ : [Spec K/μ₂] → Spec K, m_φ = χ(pt)/χ(μ₂) = 1/2. So CF^stk(φ)(1) = 1/2, while
  CF^na(φ)(1) = 1. The two pushforwards are different maps.
- For F a variety, CF(F) is the ring of ℚ-valued constructible functions on F(K). φ^* is a ring
  morphism, since (fg)∘φ_* = (f∘φ_*)(g∘φ_*).
- Finite type is needed for φ^* on CF. Along φ : ⊔_(n∈ℕ) Spec K → Spec K, which is not of finite
  type, the constant function 1 pulls back to the constant function 1 on the infinite set F(K). It
  is locally constructible, its product with the indicator of a finite set being constructible, but
  not constructible, since a finite-type substack of F has finitely many K-points.

### 0.2 The local Euler obstruction

Let K be algebraically closed of characteristic 0 and X a separated K-scheme of finite type
(BEH09 §1.2, eq. (3), p. 8, over ℂ; JS12 Definition 4.1, p. 36, over every such K, by Kennedy's
algebraic definition). Let V ⊆ X be a prime cycle of dimension p, and μ : Ṽ → V its Nash
blow-up, with Nash cotangent bundle L locally free of rank p (NashBlowups §2.1). Write T̃ = L^∨.

- **Euler obstruction.** Eu_V(P) is the degree of the dimension-0 part of
  c(T̃|_(μ⁻¹(P))) ∩ s(μ⁻¹(P), Ṽ), where s is the Segre class of the closed subscheme μ⁻¹(P) of Ṽ
  (SchemeAndStackFoundations §5.14).
  μ is proper (NashBlowups §2.2), so μ⁻¹(P) is proper and the degree is defined
  (SchemeAndStackFoundations §5.2).
- **The Euler-obstruction map.** Eu extends linearly to Eu : Z_*(X) → CF_ℤ(X). It commutes with
  étale pullback, which makes it well defined on Deligne–Mumford stacks. It is an isomorphism of
  groups (BEH09 §1.2, p. 8; JS12 Definition 4.1, p. 36; cited).

*Needs:* 0.1; NashBlowups §§2.1–2.2 (Nash blow-up, Nash cotangent bundle, properness);
SchemeAndStackFoundations §5.2 (degree), §5.4 (Chern classes), §5.14 (Segre classes of closed
subschemes).

**Checks.**

- For V smooth, Ṽ = V, T̃ = T_V and s(P, V) = [P]. So Eu_V is the indicator function of V.
- For the node X = V(xy) ⊂ 𝔸² with lines L₁ and L₂, linearity and the smooth case give Eu([L₁] +
  [L₂])(0) = 1 + 1 = 2, while the indicator function of X is 1 at the origin. The Nash blow-up 𝔸¹ ⊔
  𝔸¹ of the node (NashBlowups §2.1), whose fibre over 0 is two reduced points, gives the same value.
- For the cusp V = V(y² − x³), Ṽ ≅ 𝔸¹ via t ↦ (t², t³) (NashBlowups §2.1). The ideal (t², t³)
  is (t²), so μ⁻¹(0) = Spec K[t]/(t²) and Eu_V(0) = 2, the multiplicity of the cusp.
- Eu_V(P) = 0 for P ∉ V, since μ⁻¹(P) is empty.

### 0.3 Critical loci and Milnor fibres

Let U be a smooth scheme over a field K, or a complex manifold, and f ∈ Γ(U, O_U) (JOY15
Definition 2.5 and the paragraph before it, p. 11; JS12 Definition 4.6, p. 38).

- **Critical locus.** Crit(f) ⊆ U is the closed subscheme, or complex analytic subspace, whose
  ideal is the image of the contraction with df : T_U → O_U. In local coordinates it is generated by
  the partial derivatives of f. The analytic subspace is a local model of Tau Ceti
  `TauCeti.ComplexAnalyticSpace` (ComplexComparisonPartII §C-1.1).
- **Local constancy.** For K algebraically closed of characteristic 0, and for U a complex
  manifold, f is locally constant on Crit(f)_red, with values in K, or in ℂ for a complex
  manifold. On each irreducible component Z of Crit(f)_red the partial derivatives of f vanish, so
  f|_Z has zero differential on the smooth locus of Z. In the algebraic case, in characteristic 0,
  this makes its value at the generic point of Z algebraic over K, hence an element c of K, and
  f − c vanishes on the integral scheme Z. In the analytic case f|_Z is constant on the connected
  smooth locus of Z, which is dense in Z. Over a field that is not algebraically closed the
  statement fails (Checks).
- **Milnor fibre.** For f holomorphic and x ∈ U with f(x) = c, MF_f(x) = {y ∈ B_ε(x) : f(y) =
  c + δ} for a small ball B_ε(x) in local coordinates and 0 < |δ| ≪ ε ≪ 1. Its homotopy type does
  not depend on the choices (Milnor's theorem, cited through JS12 Definition 4.6).

*Needs:* Mathlib `KaehlerDifferential` (Ω_U and d); Tau Ceti `TauCeti.ComplexAnalyticSpace`;
ComplexComparisonPartII §C-1.1 (analytic local models); ComplexManifolds §7.5 (holomorphic
cotangent bundle).

**Checks.**

- Crit(x³) = Spec K[x]/(x²) when char K ≠ 3. In characteristic 3, d(x³) = 0 and Crit(x³) = 𝔸¹.
- In characteristic p, f = x^p has Crit(f) = 𝔸¹ and f is not locally constant on it. So local
  constancy needs characteristic 0.
- Local constancy needs K algebraically closed. Over ℚ, f = x³ − 6x on 𝔸¹ has f′ = 3(x² − 2), so
  Crit(f) = Spec ℚ[x]/(x² − 2) = Spec ℚ(√2), one reduced point. There f = x·x² − 6x = −4x, the
  element −4√2 of ℚ(√2), so f − c is nonzero on Crit(f) for every c ∈ ℚ. Over ℚ̄ the critical
  points are ±√2, where f takes the values ∓4√2 ∈ ℚ̄.
- Crit(0) = U. For f = x₁² + ⋯ + x_n² with char K ≠ 2, Crit(f) is the reduced origin.
- For f = x^k on ℂ with k ≥ 1, MF_f(0) is k points, so χ(MF_f(0)) = k.
- Crit commutes with analytification: the partial derivatives of f generate the ideal of Crit(f)^an.

### Examples

- On 𝔸¹, f = x³ has Crit(f) = Spec K[x]/(x²) and Milnor fibre three points. This fat point
  reappears in 1.1, 2.1, 2.2 and 3.3.
- [Spec K/μ₂] has χ^na = 1 and stack-weighted Euler characteristic 1/2.

### Dependencies

Layer 0 depends on SchemeAndStackFoundations, EtaleCohomologyFoundations, NashBlowups,
ComplexComparisonPartII, ComplexManifolds, Mathlib and Tau Ceti.

## Layer 1: The Behrend function

### 1.1 The Behrend function

Let K be algebraically closed of characteristic 0, and X a K-scheme, algebraic K-space or Artin
K-stack, locally of finite type (BEH09 §1.1 and Definition 1.4, pp. 7–8; JS12 Definition 4.1,
p. 36, Theorem 4.3 and Proposition 4.4, p. 37).

- **Signed normal-cone cycle.** For X of finite type with a closed embedding into a smooth M, let
  π : C_X M → X be the normal cone (SchemeAndStackFoundations §5.5). Set
  c_(X/M) = Σ (−1)^(dim π(C′)) mult(C′)·[π(C′)], summed over the irreducible components C′ of
  C_X M. It is independent of M and glues étale-locally to a cycle c_X (BEH09 Proposition 1.1,
  cited).
- **Behrend function.** ν_X = Eu(c_X) ∈ CF_ℤ(X), with Eu from 0.2.
- **Stacks.** For X an Artin stack, ν_X is the unique locally constructible function with
  φ^*ν_X = (−1)^n ν_W for every smooth φ : W → X of relative dimension n from a finite-type scheme
  (JS12 Proposition 4.4, cited).
- **Properties (cited).** ν pulls back along smooth morphisms with the sign (−1)^(relative dimension)
  and is multiplicative on products (BEH09 Proposition 1.5, p. 8; JS12 Theorem 4.3). For f
  regular on a smooth complex scheme U, ν_(Crit(f))(x) = (−1)^(dim U)(1 − χ(MF_f(x))) at every
  complex point x of Crit(f) (BEH09 eq. (4), pp. 8–9; JS12 Theorem 4.7, p. 38, with
  Proposition 4.2 (c), p. 37, which identifies ν with the analytic Behrend function of Crit(f)^an).
- **Deligne–Mumford stacks.** For X a Deligne–Mumford stack, c_X is the signed support of the
  intrinsic normal cone of VirtualFundamentalClass §5.3.

*Needs:* 0.1, 0.2, 0.3; SchemeAndStackFoundations §§1.18–1.21 (stacks, smooth atlases), §5.5
(normal cones); VirtualFundamentalClass §1.5 (normal cones), §5.3 (intrinsic normal cone).

**Checks.**

- For X smooth of dimension n, embedded in itself, C_X X = X and c_X = (−1)ⁿ[X]. So ν_X ≡ (−1)ⁿ.
- For X = Spec K[x]/(x²) ⊂ 𝔸¹, the ideal (x²) is principal and C_X 𝔸¹ = Spec K[x, t]/(x²). It has
  one component of multiplicity 2 over the point, so c_X = 2[0] and ν_X(0) = 2. The Milnor-fibre
  formula agrees: X = Crit(x³) and (−1)¹(1 − 3) = 2. The reduced point has ν = 1, so ν_X is not a
  function of X_red.
- For the node X = V(xy) ⊂ 𝔸², C_X 𝔸² = X × 𝔸¹ and c_X = −[L₁] − [L₂] for the two lines. So
  ν_X(0) = −2, while the smooth-case formula (−1)^(dim X) would give −1.
- ν_(B𝔾_m) ≡ −1: the atlas Spec K → B𝔾_m is smooth of relative dimension 1 and ν_(Spec K) = 1.
- ν_(X×Y) = ν_X ⊠ ν_Y. For X = Y = Spec K[x]/(x²), ν at the origin is 4.

### Examples

- The fat point Spec K[x]/(x²) has ν = 2, the node has ν(0) = −2, and B𝔾_m has ν ≡ −1.

### Dependencies

Layer 1 depends on Layer 0, SchemeAndStackFoundations and VirtualFundamentalClass.

## Layer 2: d-critical loci

### 2.1 The sheaf S_X

Let X be a scheme locally of finite type over an algebraically closed field K of characteristic ≠ 2,
or a complex analytic space (JOY15 Theorem 2.1, pp. 7–9, with the conventions of p. 6).

- **The sheaf.** S_X is a sheaf of K-vector spaces on X with the following property. For every open
  R ⊆ X and closed embedding i : R ↪ U into a smooth U with ideal I, there is an isomorphism
  S_X|_R ≅ ker(d : i⁻¹(O_U/I²) → i⁻¹(Ω_U/I·Ω_U)). These isomorphisms are compatible with morphisms
  of embeddings. S_X exists and is unique up to canonical isomorphism (JOY15 Theorem 2.1, cited).
- **Maps.** The quotient O_U/I² → O_U/I gives S_X → O_X. Then S⁰_X = ker(S_X → O_X → O_(X_red)).
  A morphism φ : X → Y gives φ^⋆ : φ⁻¹(S_Y) → S_X, compatible with S⁰.
- **Splitting.** In characteristic 0 and in the analytic case, S_X = K_X ⊕ S⁰_X, with K_X the
  locally constant functions. In characteristic p > 2 the splitting fails; see the Checks.
  JOY15 Theorem 2.1 states the splitting for every characteristic ≠ 2. The definitions of 2.2–2.4
  use S⁰_X only, so they keep the generality of JOY15.
- **Affine form.** For X = Spec A/I with A smooth over K, the sections of S_X over X are
  ker(A/I² → Ω_A/I·Ω_A), with Ω_A the Kähler differentials; this kernel is `sSections`. In
  characteristic 0 its image in O(X_red) = A/√I is the K-span of the idempotents of A/√I, that is,
  the locally constant functions on X. This holds for every K-algebra A, finitely generated or not
  (`sSections_map_eq_span_idempotents`). If df ∈ I·Ω_A, then at each prime P ⊇ I the image of df in
  Ω_(κ(P)/K) vanishes; in characteristic 0 this makes the residue of f at P algebraic over K, hence
  an element c_P of K. The sets V(I) ∩ V(f − c), c ∈ K, on which c_P = c, are closed and
  constructible and cover V(I) disjointly, so by compactness of the constructible topology finitely
  many are nonempty, each is open and closed, and f is the corresponding K-combination of
  idempotents modulo √I. Conversely, an idempotent of A/√I lifts to e ∈ A with e² − e ∈ I², since √I/I² is nil, and
  (2e − 1)² = 1 + 4(e² − e) turns (2e − 1)de = d(e² − e) ∈ I·Ω_A into de ∈ I·Ω_A.

*Needs:* 0.3; Mathlib `KaehlerDifferential`; ComplexComparisonPartII §C-1.1; ComplexManifolds §7.5
(holomorphic cotangent bundle).

**Checks.**

- Let X = Spec K[x]/(x²) ⊂ 𝔸¹, so I = (x²). Then O_U/I² = K[x]/(x⁴) and Ω_U/IΩ_U = K[x]/(x²)·dx.
  The class a + bx + cx² + ex³ has d-image (b + 2cx)dx modulo x², so it lies in S_X when b = 0 and
  c = 0. Thus S_X(X) = K ⊕ K·x³ and S⁰_X(X) = K·x³. The class of x² is not a section, although it
  lies in O_U/I².
- For X smooth over K of characteristic 0, embedded in itself, S_X = ker(d : O_X → Ω_X) = K_X and
  S⁰_X = 0.
- In characteristic p > 2, take X = 𝔸¹ embedded in itself. Then x^p ∈ S_X(X) = ker(d), while
  S⁰_X = 0 because X is reduced and S_X → O_X is injective. So x^p ∉ K_X ⊕ S⁰_X, and the splitting
  fails.
- The affine form needs K algebraically closed. Over ℝ, with A = ℂ and I = 0, Ω_(ℂ/ℝ) = 0, so every
  element of ℂ lies in ker(d), while the only idempotents of ℂ are 0 and 1.

### 2.2 d-critical loci and critical charts

Let X be as in 2.1 (JOY15 Definition 2.5, p. 11; Proposition 2.8, p. 12; Definition 2.18, p. 16).

- **Critical charts.** For s ∈ H⁰(S⁰_X), a critical chart (R, U, f, i) consists of an open
  R ⊆ X, a smooth U, a function f on U and a closed embedding i : R ↪ U with i(R) = Crit(f) and
  s|_R = i⁻¹(f) + I² under the isomorphism of 2.1.
- **d-critical loci.** (X, s) is a d-critical locus when X is covered by the R of critical charts.
  A morphism φ : (X, s) → (Y, t) is a morphism with φ^⋆(t) = s.
- **Subcharts and embeddings.** A subchart restricts U to an open subset. An embedding
  Φ : (R, U, f, i) ↪ (S, V, g, j), for R ⊆ S, is a locally closed embedding Φ : U ↪ V with
  Φ∘i = j|_R and f = g∘Φ. Embeddings compose.
- **Pullback.** For a smooth φ : Y → X and a d-critical locus (X, s), (Y, φ^⋆s) is a d-critical
  locus (JOY15 Proposition 2.8, cited).

*Needs:* 0.3, 2.1.

**Checks.**

- For f on a smooth U with f|_(Crit(f)_red) = 0, (Crit(f), f + I²) is a d-critical locus with one
  chart. For f = 1 on 𝔸¹, Crit(f) = 𝔸¹ but 1 + I² maps to 1 in O_(X_red), so it is not in S⁰.
- A smooth X with s = 0 is a d-critical locus, with chart (X, X, 0, id).
- For char K ∉ {2, 3}, X = Spec K[x]/(x²) with s = x³/3 + (x⁴) is a d-critical locus, with chart
  (X, 𝔸¹, x³/3, inclusion). The embedding X ⊂ 𝔸¹ with f = 0 is not a critical chart, since
  Crit(0) = 𝔸¹.
- X = Spec K[x, y]/(x, y)² carries no d-critical structure. In a chart (R, U, f, i) at the origin,
  the ideal of X in O_(U,0) is generated by the dim U partial derivatives of f. It is also generated
  by dim U − 2 parameters together with the square of the maximal ideal of a 2-dimensional regular
  local ring, which needs 3 generators. So it needs dim U + 1 generators, a contradiction.
- The stabilisation Φ = (id, 0) : (R, U, f, i) ↪ (R, U × 𝔸¹, f ⊞ z², (i, 0)) is an embedding of
  critical charts, since Crit(f ⊞ z²) = Crit(f) × {0}.

### 2.3 d-critical stacks

Let X be an Artin K-stack, with K as in 2.1 (JOY15 Definition 2.53, p. 32, and Example 2.55;
BBBJ15 Definition 3.12, p. 25, and Theorem 3.15, pp. 26–27).

- **The sheaf on a stack.** S_X assigns to every smooth t : T → X from a scheme the sheaf S_T of
  2.1 on T, and to every 2-commutative triangle over X with φ : T → U the pullback
  φ^⋆ : φ⁻¹(S_U) → S_T of 2.1, an isomorphism when φ is étale. A global section is a compatible
  family of sections of the S_T (JOY15 Proposition 2.49, pp. 29–30, and Corollary 2.52, p. 32).
  S⁰_X is defined in the same way.
- **The reduced substack.** X_red ⊆ X is the closed substack whose pullback along each smooth t : T
  → X from a scheme is T_red ⊆ T. These closed subschemes are compatible, since for φ : T′ → T
  smooth, T′ ×_T T_red is smooth over the reduced T_red, hence reduced, with the same points as T′,
  so it is T′_red.
- **d-critical stacks.** (X, s) is a d-critical stack when s ∈ H⁰(S⁰_X) and, for every smooth
  t : T → X from a scheme, (T, t^⋆s) is a d-critical locus.
- **Quotients.** For an algebraic group G acting on a scheme T, d-critical structures on [T/G]
  correspond to G-invariant d-critical structures on T (JOY15 Example 2.55, cited).

*Needs:* 2.2; SchemeAndStackFoundations §§1.18–1.21 (stacks, smooth morphisms from schemes,
quotient stacks).

**Checks.**

- For X a scheme, a d-critical stack structure is a d-critical locus structure in the sense of 2.2,
  since the identity is a smooth atlas and 2.2 is stable under smooth pullback.
- Let a smooth affine group G act on a smooth U, and f be G-invariant with f|_(Crit(f)_red) = 0.
  Then f + I² on Crit(f) is G-invariant and gives a d-critical structure on [Crit(f)/G].
- On B𝔾_m = [Spec K/𝔾_m], s = 0 is a d-critical structure: its pullback to the atlas Spec K is the
  smooth point with s = 0.

### 2.4 The virtual canonical bundle and orientations

Let (X, s) be a d-critical locus or d-critical stack (JOY15 Proposition 2.25, pp. 18–19;
Definition 2.26 with (2.27), p. 20; Theorem 2.28, p. 21; Definition 2.31, pp. 22–23; Definition
2.34 with (2.37), pp. 23–24; Theorem 2.56, pp. 33–34; Definition 2.57, p. 34; BBBJ15 Definition
3.16, p. 27).

- **The comparison J_Φ.** For an embedding Φ of critical charts, let N_UV be the normal bundle of
  Φ(U) in V and q_UV the nondegenerate quadratic form on i^*(N_UV) of JOY15 Proposition 2.25.
  J_Φ : i^*(K_U^⊗2)|_(R_red) ≅ j^*(K_V^⊗2)|_(R_red) is the square of the top exterior power of the
  dual normal sequence, composed with det(q_UV).
- **The bundle P_Φ.** P_Φ → R is the principal ℤ/2-bundle of square roots of J_Φ: its local sections
  are the local isomorphisms γ : i^*(K_U)|_(R_red) → j^*(K_V)|_(R_red) with γ⊗γ = J_Φ (JOY15
  Definition 2.34; BBDJS15 Definition 5.2, pp. 49–50). Like J_Φ, it does not depend on the choice of
  embedding between the two charts (JOY15 Proposition 2.27, p. 21, cited).
- **Canonical bundle (predicate).** A canonical bundle of (X, s) is a line bundle K_(X,s) on X_red
  with isomorphisms ι_(R,U,f,i) : K_(X,s)|_(R_red) ≅ i^*(K_U^⊗2)|_(R_red) for every critical chart,
  satisfying ι_(S,V,g,j) = J_Φ∘ι_(R,U,f,i) for every embedding. A canonical bundle exists and is
  unique up to canonical isomorphism (JOY15 Theorem 2.28, cited). At each x ∈ X_red there is a
  canonical κ_x : K_(X,s)|_x ≅ (Λ^top T^*_x X)^⊗2 (JOY15 (2.31)).
- **Orientations.** An orientation is a square root K^(1/2) of K_(X,s). For a chart, Q_(R,U,f,i) is
  the principal ℤ/2-bundle of local isomorphisms α : K^(1/2)|_(R_red) → i^*(K_U)|_(R_red) with
  α⊗α = ι_(R,U,f,i). It is the μ₂-torsor (SchemeAndStackFoundations §1.15) comparing two square
  roots, whose class §2.11 describes by a line bundle with a trivialised square.
- **The comparison Λ_Φ.** For an embedding Φ : (R, U, f, i) ↪ (S, V, g, j), the isomorphism of
  principal ℤ/2-bundles Λ_Φ : Q_(S,V,g,j)|_R ≅ P_Φ ⊗_(ℤ/2) Q_(R,U,f,i) sends the section given by β
  to the one given by (γ, α) exactly when β = γ∘α. Such a β exists, since
  (γ∘α)⊗(γ∘α) = J_Φ∘ι_(R,U,f,i) = ι_(S,V,g,j)|_(R_red) (JOY15 (2.37), pp. 23–24; BBDJS15 (6.9),
  p. 63).
- **Stacks.** For a d-critical stack, K_(X,s) is a line bundle on X_red whose pullback along each
  smooth t : T → X is K_(T,t^⋆s) ⊗ (Λ^top T^*_(T/X))^⊗(−2) restricted to T_red. At a point,
  κ_x : K_(X,s)|_x ≅ (Λ^top T^*_x X)^⊗2 ⊗ (Λ^top 𝔦𝔰𝔬_x)^⊗2, with 𝔦𝔰𝔬_x the Lie algebra of the
  stabiliser (JOY15 Theorem 2.56, (2.43)–(2.44), cited). Orientations are square roots of K_(X,s)
  (JOY15 Definition 2.57).

*Needs:* 2.2, 2.3 (the reduced substack X_red); SchemeAndStackFoundations §1.22 (quasi-coherent
modules and line bundles on stacks), §1.15 (μ₂-torsors), §2.11 (their classes);
AlgebraicVectorBundles §§3.1–3.2
(determinant lines); ComplexManifolds §7.5 (holomorphic canonical bundles).

**Checks.**

- For X = Crit(f) with its one chart, K_(X,s) ≅ K_U^⊗2|_(X_red).
- For f = 0 on a smooth U, X = U and K_(X,s) = K_U^⊗2. So K_U is an orientation, and its
  Q_(U,U,0,id) is the trivial bundle.
- For the stabilisation of 2.2, N_UV is trivial with fibre spanned by ∂_z and q_UV = dz⊗dz. So
  J_Φ(ξ⊗ξ) = (ξ∧dz)⊗(ξ∧dz). The full Hessian 2dz⊗dz would give 2(ξ∧dz)⊗(ξ∧dz). The square roots
  of J_Φ are γ(ξ) = ±ξ∧dz, so P_Φ is trivial, and the coordinate z picks one section; z ↦ −z picks
  the other.
- On B𝔾_m with s = 0, the atlas pt → B𝔾_m has relative tangent space 𝔤 = Lie 𝔾_m. The pullback
  formula gives (Λ¹𝔤^∨)^⊗(−2) = 𝔤^⊗2, and κ gives (Λ¹𝔤)^⊗2, since the Zariski cotangent space of
  B𝔾_m at its point is 0. The two agree.
- For X = Spec K[x]/(x²) with s = x³/3 + (x⁴), T_0X is one-dimensional. κ_0 identifies K_(X,s)|_0
  with (T^*_0 X)^⊗2, and ι gives K_(𝔸¹)^⊗2|_0, which agree since T_0X = T_0𝔸¹.

### 2.5 Bussi's d-critical structure on a Lagrangian intersection

Let (S, ω) be a complex symplectic manifold and L, M ⊆ S complex Lagrangian submanifolds (BUS19
Definition 1.14, pp. 11–12; Definition 1.16, p. 12; §2, pp. 14–15; Theorem 3.1, p. 25, with its
proof in §3.2, pp. 27–28; GS26 Definition 1.17, p. 14).

- **Complex symplectic manifolds.** ω is a holomorphic 2-form, a section of the second exterior
  power of the holomorphic cotangent bundle (ComplexManifolds §7.5). It is closed, dω = 0, and
  nondegenerate at every point.
- **Lagrangians.** A complex Lagrangian is a closed complex submanifold L with dim L = ½ dim S and
  ω|_L = 0. X = L ∩ M is the complex analytic intersection, a complex analytic space.
- **L-charts.** T^*L carries the holomorphic symplectic form ω_L = −dλ_L, where λ_L is the
  Liouville form, λ_L(v) = ξ(dπ(v)) for v tangent to T^*L at a covector ξ and π : T^*L → L the
  projection. In cotangent coordinates (x_i on L, y_i on the fibres) λ_L = Σ y_i dx_i and
  ω_L = Σ dx_i ∧ dy_i (BUS19 Definition 1.15, p. 12; the Darboux coordinates of its Definition 1.14
  carry the opposite sign and are not used here). An L-chart is (X ∩ V, L ∩ V, f, inclusion) for
  V ⊆ S open and f a holomorphic function on L ∩ V vanishing at every point of X ∩ V, with a
  symplectomorphism of (V, ω|_V) onto an open subset of (T^*L, ω_L) that restricts on L ∩ V to
  the zero-section embedding of L ∩ V ⊆ L (the identity of L ∩ V followed by the zero section)
  and carries M ∩ V to the graph of df (BUS19 §2, item (a), p. 14). Composed with T^*L → L, it
  gives a polarization transverse to L and M, which induces this identification of L with the zero
  section as in BUS19 §2. The graph of df fixes f up to a locally constant function; vanishing on
  X ∩ V fixes it near X ∩ V and makes f + I² a section of S⁰_X, as a critical chart of 2.2
  requires (Checks).
- **Bussi's structure.** s_(L,M) is the d-critical structure on X for which every L-chart is a
  critical chart. It exists (BUS19 Theorem 3.1, cited, with the chart property proved in §3.2). It
  is unique, since S⁰_X is a sheaf and the L-charts cover X. Its canonical bundle is
  K_L|_(X_red) ⊗ K_M|_(X_red) (BUS19 Theorem 3.1, cited).
- **Orientations.** An orientation of a complex Lagrangian is a square root K_L^(1/2) (BUS19
  Definition 1.16). Orientations of L and M give the orientation K_L^(1/2) ⊗ K_M^(1/2) of
  (X, s_(L,M)). GS26 Definition 1.17 calls the same datum orientation data.

*Needs:* 2.2, 2.4; ComplexManifolds §§7.1–7.5 (complex manifolds, holomorphic cotangent and
canonical bundles); ComplexKahlerGeometry §1.3 (the exterior derivative of type forms and their
pullback along holomorphic maps), §2.5 (the sheaves of holomorphic p-forms);
ComplexComparisonPartII §C-1.1; Tau Ceti `TauCeti.ComplexAnalyticSpace`.

**Checks.**

- For S = T^*U, L the zero section and M the graph of df with f|_(Crit(f)_red) = 0,
  X = Crit(f) and s_(L,M) = f + I². The chart (X, U, f, inclusion) is an L-chart.
- For L = M, X = L is smooth and s_(L,M) = 0, with chart (L, L, 0, id). Then K_(X,s) = K_L^⊗2, as
  2.4 requires for f = 0.
- For L and M transverse, X is discrete and reduced, and the f of the L-charts are Morse.
- In T^*ℂ with L the zero section and M the graph of d(x³/3), X = Spec ℂ[x]/(x²) with
  s = x³/3 + (x⁴), as in 2.2.
- The sign of ω_L matters. Take S = ℂ² with ω = dx ∧ dy, L = {y = 0} and M = {y = x²}, so
  X = Spec ℂ[x]/(x²). With x on L and y on the fibre, the identity is a symplectomorphism onto
  (T^*ℂ, dx ∧ dy) carrying M to the graph of d(x³/3), so s_(L,M) = x³/3 + (x⁴). Had T^*ℂ carried
  dy ∧ dx, the symplectomorphism would be (x, y) ↦ (x, −y), M would go to the graph of d(−x³/3),
  and s would be −x³/3 + (x⁴): a different section, since S⁰_X(X) = ℂ·x³ by the first Check of
  2.1.
- The identification of L with the zero section matters. In the setting of the previous Check,
  with (u, v) on T^*ℂ and ω_L = du ∧ dv, the map Ψ(x, y) = (2x, y/2) has
  Ψ^*(du ∧ dv) = dx ∧ dy, carries L onto the zero section and carries (x, x²) to
  (2x, x²/2) = (u, u²/8), the graph of d(u³/24). Taken with the inclusion it would give the chart
  (X, ℂ, x³/24, inclusion) and the section x³/24 + (x⁴), not x³/3 + (x⁴). It is excluded, since
  Ψ restricts to x ↦ 2x on L. Read with the embedding Ψ|_X, u³/24 pulls back to
  (2x)³/24 = x³/3, the section of the identity.
- The vanishing of f on X ∩ V matters. In T^*ℂ with L the zero section and M the graph of
  d(x³/3 − x) = (x² − 1)dx, X = {1, −1} is reduced, so S⁰_X = 0 and s_(L,M) = 0. The identity
  carries M to the graph of df for f = x³/3 − x, but f(±1) = ∓2/3, so f + I² maps to the function
  with values ∓2/3 in O_(X_red) and is not in S⁰_X. The L-charts near ±1 carry f ± 2/3, which
  near 1 is (x − 1)²(x + 2)/3 ∈ I², giving s = 0.

### Examples

- The fat point Spec K[x]/(x²) carries the d-critical structure x³/3 + (x⁴) and arises as the
  Lagrangian intersection of the zero section with the graph of d(x³/3) in T^*ℂ.
- Spec K[x, y]/(x, y)² is not a d-critical locus.

### Dependencies

Layer 2 depends on Layer 0, SchemeAndStackFoundations, AlgebraicVectorBundles, ComplexManifolds,
ComplexKahlerGeometry, ComplexComparisonPartII, Mathlib and Tau Ceti.

## Layer 3: Vanishing-cycle and DT perverse sheaves

The sections of this layer are stated for separated complex schemes of finite type, on
MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4, and for complex analytic spaces whose
underlying space is Hausdorff and of finite dimension, on MixedHodgeModulesAndIrregularHodgeTheory
§1.6. The two versions agree on analytifications. In this layer a complex analytic space means one
of these.

### 3.1 Perverse sheaves with monodromy and ℤ/2-twists

Let X be a separated complex scheme of finite type or a complex analytic space (BBDJS15 §2.1,
pp. 6–7; §2.2, pp. 7–10; Definition 2.9, p. 10; §2.6, p. 17).

- **Perverse sheaves with monodromy.** A pair (P, T) of a perverse sheaf P of ℚ-vector spaces and
  T ∈ Aut(P). Verdier duality 𝔻_X is that of MixedHodgeModulesAndIrregularHodgeTheory §1.2.
- **Principal ℤ/2-bundles.** A principal ℤ/2-bundle is a proper surjective étale π : Q → X with a
  free involution whose orbits are the fibres. Over a scheme it is a μ₂-torsor in the sense of
  SchemeAndStackFoundations §1.15. Its local system L_Q is characterised by π_*ℚ_Q ≅ ℚ_X ⊕ L_Q.
- **Twisting.** P ⊗_(ℤ/2) Q := P ⊗ L_Q. It is perverse when P is, and T ⊗ id twists the monodromy.

*Needs:* MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 (constructible complexes, Verdier
duality, perverse sheaves), §1.6 (the same on complex analytic spaces); SchemeAndStackFoundations
§1.15 (μ₂-torsors).

**Checks.**

- (P ⊗ Q) ⊗ Q′ ≅ P ⊗ (Q ⊗ Q′) canonically. Since Q ⊗ Q is trivial, twisting twice by Q is
  canonically the identity.
- L_Q is self-dual, so twisting commutes with 𝔻_X. It commutes with restriction to opens.
- On X = ℂ^×, let Q be the connected double cover z ↦ z². Then ℚ_X[1] ⊗ Q is the rank-one local
  system with monodromy −1, shifted by 1. Its hypercohomology in degree −1 is H⁰(ℂ^×, L_Q) = 0,
  while that of ℚ_X[1] is H⁰(ℂ^×, ℚ) = ℚ, so the twist is not isomorphic to ℚ_X[1]. Its cohomology
  sheaf in degree −1 is L_Q, which is not zero.

### 3.2 The perverse sheaf of vanishing cycles

Let U be a smooth complex scheme or a complex manifold, f : U → ℂ regular or holomorphic, and
X = Crit(f) (BBDJS15 Theorem 2.11 (iv), p. 11; Definition 2.12 with (2.6)–(2.7), p. 12; Theorem
2.13, p. 13; Example 2.14, pp. 13–14).

- **Definition.** f is locally constant on X_red (0.3), with values f(X); as a function on the
  nonreduced X it need not be (JOY15 Example 2.13, p. 13). Then
  PV_(U,f) = ⊕_(c ∈ f(X)) pφ_(f−c)(ℚ_U[dim U])|_(X_c), where X_c is the part of X on which f = c.
  It is a perverse sheaf on X.
- **Duality and monodromy.** σ_(U,f) : PV_(U,f) ≅ 𝔻_X(PV_(U,f)) is induced by the self-duality of
  ℚ_U[dim U] and the natural isomorphisms pφ_(f−c)∘𝔻_U ≅ 𝔻_(U_c)∘pφ_(f−c), with U_c = f⁻¹(c)
  (BBDJS15 Theorem 2.11 (iv), cited). The twisted monodromy is τ_(U,f) = (−1)^(dim U)·M_(U,f), with
  M the monodromy of MixedHodgeModulesAndIrregularHodgeTheory §1.4.
- **Thom–Sebastiani.** PV_(U×V, f⊞g) ≅ PV_(U,f) ⊠ PV_(V,g), compatibly with σ and τ (BBDJS15
  Theorem 2.13, cited).

*Needs:* 0.3, 1.1 (the Milnor-fibre formula, for the Checks), 3.1;
MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 (perverse sheaves, pφ_f = Rφ_f[−1] and its
monodromy).

**Checks.**

- For f = 0, X = U, the nearby cycles vanish and pφ_0 is the identity. So PV_(U,0) = ℚ_U[dim U]
  with τ = (−1)^(dim U).
- For f = z₁² + ⋯ + z_n² on ℂⁿ with n ≥ 1, the Milnor fibre is homotopy equivalent to S^(n−1) and
  the monodromy acts by (−1)ⁿ on the reduced cohomology H̃^(n−1), the stalk of PV at the origin;
  for n ≥ 2 this is H^(n−1) (BBDJS15 (2.11)). For n = 1 the Milnor fibre is two points exchanged by
  the monodromy: on H⁰ = ℚ² it has eigenvalues 1 and −1, and on H̃⁰ = ℚ it is −1. So PV = ℚ at the
  origin, M = (−1)ⁿ and τ = id; n = 0 is the case f = 0 of the first Check. The untwisted
  monodromy depends on the parity of n.
- For f = x³ on ℂ, the Milnor fibre is three points permuted cyclically. The stalk of PV at 0 is
  the reduced cohomology H̃⁰, of rank 2. M has eigenvalues the two primitive cube roots of unity,
  and τ = −M.
- The stalk Euler characteristic of PV_(U,f) at x is (−1)^(dim U)(1 − χ(MF_f(x))). For U a smooth
  complex scheme this is ν_X(x) by the Milnor-fibre formula of 1.1. For f = x³ it is 2.

### 3.3 The DT perverse sheaf

Let (X, s, K^(1/2)) be an oriented d-critical locus over ℂ, algebraic or complex analytic (BBDJS15
Theorem 6.9 with (6.6), p. 62, and (6.9)–(6.10), p. 63; Theorem 5.4 with Definition 5.2,
pp. 49–51, and its characterisation (5.17), p. 52; (2.12), p. 14; Theorem 3.1, p. 26).

- **Stabilisation isomorphisms.** Let Φ : (R, U, f, i) ↪ (S, V, g, j) be an embedding of critical
  charts. After shrinking U and V to open neighbourhoods of i(R) and j(R) on which Φ is a closed
  embedding with Φ(Crit f) = Crit g, which changes no PV, BBDJS15 Theorem 5.4 gives an isomorphism
  of perverse sheaves on R, Θ_Φ : i^*(PV_(U,f)) ≅ j^*(PV_(V,g))|_R ⊗_(ℤ/2) P_Φ (existence cited).
  It is characterised as follows: wherever Φ is étale-locally the zero section U → U × ℂⁿ with
  g = f ⊞ (z₁² + ⋯ + z_n²), Θ_Φ is the inverse Thom–Sebastiani isomorphism of 3.2 composed with the
  identification PV_(ℂⁿ, z₁² + ⋯ + z_n²) ≅ ℚ_0 of BBDJS15 (2.12) and with the trivialisation of P_Φ
  given by the coordinates (BBDJS15 §5.1, (5.17)). Θ_Φ carries σ_(U,f) and τ_(U,f) to σ_(V,g) and
  τ_(V,g), is the identity for Φ = id, depends only on Φ|_(i(R)), and is compatible with
  composition of embeddings (BBDJS15 Theorem 5.4 (a)–(c), cited).
- **DT perverse sheaf (predicate).** A triple (P, Σ, T) with P a perverse sheaf on X,
  Σ : P ≅ 𝔻_X(P) and T ∈ Aut(P). For every critical chart (R, U, f, i) there is an isomorphism
  ω_(R,U,f,i) : P|_R ≅ i^*(PV_(U,f)) ⊗_(ℤ/2) Q_(R,U,f,i) carrying Σ to σ_(U,f) and T to τ_(U,f).
  For every embedding Φ : (R, U, f, i) ↪ (S, V, g, j), with Λ_Φ of 2.4, the two isomorphisms
  P|_R ≅ j^*(PV_(V,g))|_R ⊗_(ℤ/2) P_Φ ⊗_(ℤ/2) Q_(R,U,f,i) agree:
  (Θ_Φ ⊗ id)∘ω_(R,U,f,i) = (id ⊗ Λ_Φ)∘ω_(S,V,g,j)|_R (BBDJS15 (6.10)).
- **Existence.** A DT perverse sheaf exists and is unique up to canonical isomorphism (BBDJS15
  Theorem 6.9, cited).
- **Functoriality.** Restriction to an open R ⊆ X gives the DT perverse sheaf of (R, s|_R,
  K^(1/2)|_R). For a principal ℤ/2-bundle Q on X, let ℒ_Q = Q ×_(ℤ/2) O_(X_red), with ℤ/2 acting on
  O_(X_red) by −1, be its line bundle, with ℒ_Q^⊗2 ≅ O_(X_red) canonically. Replacing K^(1/2) by
  K^(1/2) ⊗ ℒ_Q replaces each Q_(R,U,f,i) by Q_(R,U,f,i) ⊗_(ℤ/2) Q|_R, and so replaces P by P
  ⊗_(ℤ/2) Q.

*Needs:* 1.1 (the Behrend function, for the Checks), 2.4, 3.2;
MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3, §1.6 (analytic d-critical loci).

**Checks.**

- For X smooth with s = 0 and chart (X, X, 0, id), P ≅ ℚ_X[dim X] ⊗ Q, where Q compares K^(1/2)
  with K_X, and T = (−1)^(dim X).
- For X a reduced point, the embedding Φ : (pt, pt, 0, id) ↪ (pt, ℂ, z², 0) has P_Φ = {±dz}
  (2.4). PV_(ℂ,z²) is ℚ at 0 with τ = id, matching τ_(pt,0) = (−1)⁰. The coordinates z and −z both
  put Φ in the normal form of (5.17). Passing from z to −z changes the identification
  PV_(ℂ,z²) ≅ ℚ_0 by −1 (z ↦ −z has determinant −1 on the critical point, BBDJS15 Theorem 3.1)
  and the trivialisation dz of P_Φ to −dz, so both give the same Θ_Φ. Without the factor P_Φ the
  two coordinates would give opposite isomorphisms ℚ ≅ PV_(ℂ,z²).
- For X = Spec ℂ[x]/(x²) with s = x³/3 + (x⁴), the stalk has rank 2 and Euler characteristic
  2 = ν_X(0).

### 3.4 Perverse sheaves on Artin stacks and the DT perverse sheaf of a d-critical stack

Let X be an Artin ℂ-stack, locally of finite type (BBBJ15 Lemma 3.17 with (3.13), pp. 27–28;
Theorem 4.2, p. 34; Proposition 4.3 (b), p. 35; Proposition 4.5, p. 36; Definition 4.6, pp. 39–40,
and §4.3, pp. 40–41; Theorem 4.8, pp. 41–42).

- **Perverse sheaves on stacks.** A perverse sheaf P on X assigns to every smooth t : T → X from a
  scheme a perverse sheaf P(T, t) on T. To every 2-commutative triangle with φ : T → U smooth of
  relative dimension d it assigns an isomorphism φ^*[d](P(U, u)) ≅ P(T, t). These isomorphisms
  satisfy the cocycle condition for composites. Morphisms are compatible families of morphisms.
- **Stack property (cited).** Perverse sheaves on a scheme form a stack in the smooth topology
  (BBBJ15 Theorem 4.2, cited). Hence the category above is abelian, glues along smooth covers by
  schemes or by stacks, and on a scheme X evaluation on id_X identifies it with perverse sheaves on
  X (BBBJ15 §4.3, (a)–(c), p. 40). BBBJ15 Definition 4.6 allows ℚ-coefficients over ℂ, as here.
  Built instead from étale perverse sheaves on schemes with coefficients ℤ_ℓ, ℚ_ℓ, ℚ̄_ℓ or a ring of
  positive characteristic, the same category is equivalent to the perverse sheaves on X of Laszlo
  and Olsson (BBBJ15 §4.3, p. 41, and the last part of Theorem 4.8, p. 42). No such comparison is
  asserted for the rational coefficients of this layer, and none is used.
- **DT perverse sheaf.** Let (X, s, K^(1/2)) be an oriented d-critical stack. For smooth t : T → X
  from a scheme, (T, t^⋆s) carries the orientation t_red^*(K^(1/2)) ⊗ (Λ^top T^*_(T/X))|_(T_red),
  whose square is K_(T,t^⋆s) by the pullback formula of 2.4 (BBBJ15 Lemma 3.17). The DT perverse
  sheaf P assigns to t the DT perverse sheaf of 3.3 of (T, t^⋆s) with this orientation, with its
  duality and monodromy. To a triangle with φ : T → U smooth of relative dimension d it assigns the
  isomorphism Δ_φ : φ^*[d](P(U, u)) ≅ P(T, t) of BBBJ15 Proposition 4.5. Δ_φ is characterised on
  critical charts (R, U′, f, i) of T and (S, V, g, j) of U with φ(R) ⊆ S and a smooth Φ : U′ → V of
  relative dimension d with f = g∘Φ and Φ∘i = j∘φ: through the isomorphisms ω of 3.3 it is the
  smooth-pullback isomorphism Φ^*[d](PV_(V,g)) ≅ PV_(U′,f) on Crit(f) of BBBJ15 Proposition 4.3 (b),
  restricted to R, tensored with the natural isomorphism φ^*(Q_(S,V,g,j)) ≅ Q_(R,U′,f,i) of the
  bundles of 2.4. It carries duality and monodromy to duality and monodromy, and for a further
  smooth ψ : U → U″ over X, Δ_(ψ∘φ) = Δ_φ∘φ^*[d](Δ_ψ) (BBBJ15 Proposition 4.5, cited). These data
  form a perverse sheaf on X with duality and monodromy (BBBJ15 Theorem 4.8, cited).

*Needs:* 2.3, 2.4, 3.3; MixedHodgeModulesAndIrregularHodgeTheory §1.2 (smooth pullback);
SchemeAndStackFoundations §§1.18–1.21.

**Checks.**

- For X a scheme, evaluation on the atlas id_X identifies perverse sheaves on X in this sense with
  perverse sheaves on X, and the DT perverse sheaf with that of 3.3.
- On B𝔾_m with s = 0 and K^(1/2) = 𝔤 (2.4), the atlas t : pt → B𝔾_m has T^*_(pt/B𝔾_m) = 𝔤^∨, so the
  induced orientation of pt is 𝔤 ⊗ 𝔤^∨ = O and P(pt) = ℚ. For φ : 𝔾_m → pt, of relative dimension 1,
  the relative cotangent bundle of t∘φ is an extension of K_(𝔾_m) by 𝔤^∨, so the induced orientation
  is K_(𝔾_m), Q is trivial, and Δ_φ identifies φ^*[1]ℚ = ℚ_(𝔾_m)[1] with the DT perverse sheaf of
  (𝔾_m, 0), as 3.3 requires.
- The shift [d] in the gluing maps is needed: φ^*(P) for P perverse on U is perverse on T only up
  to the shift by the relative dimension.

### Examples

- PV of a nondegenerate quadratic form is ℚ at the origin with trivial twisted monodromy; PV of x³
  has rank 2 with twisted monodromy −M.
- The DT perverse sheaf of a smooth X with s = 0 is ℚ_X[dim X] twisted by the orientation.

### Dependencies

Layer 3 depends on Layers 0–2, MixedHodgeModulesAndIrregularHodgeTheory and
SchemeAndStackFoundations.

## Layer 4: Moduli of objects and their homology

### 4.1 Moduli of pseudo-perfect modules over a dg category

Let k be a field and T a dg category over k (TV07 Definition 2.7, p. 21; Definition 3.2, p. 38;
Theorem 0.2, pp. 6–7, = Theorem 3.6, p. 41; Corollary 0.5, p. 7; finite type is TV07 Definition
2.4 (7), pp. 17–18). Test rings are animated commutative k-algebras, the simplicial commutative
k-algebras of TV07.

- **Pseudo-perfect modules.** For a test ring R, a T^op ⊗_k R-module E is pseudo-perfect when E(a)
  is a perfect R-module for every object a of T.
- **The moduli prestack.** M_T sends R to the ∞-groupoid of pseudo-perfect T^op ⊗_k R-modules and
  their equivalences, functorially in R by base change. It is a prestack in the sense of
  QuasicoherentSheavesOnPrestacks §2.1. A dg functor F : T → T′ induces M_(T′) → M_T by
  restriction along F.
- **Geometricity (cited).** For T of finite type, M_T is locally geometric and locally of finite
  presentation (TV07 Theorem 0.2).
- **Heart substacks.** Suppose that for every field extension κ of k a t-structure on pseudo-perfect
  T^op ⊗ κ-modules is given, compatibly with extension of fields. The heart substack M_T^♡ ⊆ M_T
  has as R-points the E whose fibres E ⊗_R κ at all points R → κ lie in the heart. Openness is not
  part of the definition. For coherent sheaves on a proper flat finitely presented scheme it follows
  from LIE06 Lemma 2.1.4 (p. 4) by semicontinuity of fibre cohomology, cited.

*Needs:* QuasicoherentSheavesOnPrestacks §1.1 (test rings), §1.2 (module functor), §1.4 (perfect
modules), §2.1 (prestacks and points); EnhancedDerivedSheaves E5:animation.1–E5:animation.4
(animated rings); DGAInfinity §1.2 (dg categories), §1.3 (dg modules), §5.5 (perfect modules);
DerivedModuleAlgebra Layer 4 (perfect complexes).

**Checks.**

- For T = k, pseudo-perfect k ⊗ R-modules are perfect R-modules, so M_k is the stack of perfect
  complexes. Its heart substack for the standard t-structure has classical truncation the disjoint
  union of the BGL_n over n ≥ 0.
- For T = k[x], the module T itself is perfect but not pseudo-perfect, since k[x] is not a perfect
  k-module. The module k[x]/(x − a) is pseudo-perfect. So pseudo-perfect and perfect differ.
- Restriction along a dg functor sends pseudo-perfect modules to pseudo-perfect modules, since
  (F^*E)(a) = E(F(a)).

### 4.2 Stacks of representations and of filtered representations

Let Q be a finite quiver with vertex set Q₀, I a two-sided ideal of the path algebra kQ, and d, e ∈
ℕ^(Q₀) (KS11 §§2.1–2.2, pp. 8–10; PT24C3 (2.1), p. 9; PAD23 §2.1, p. 13, and §2.2, pp. 13–14;
stability conditions: DM20 §3.1 with Definition 3.1 and Remarks 3.2–3.3, pp. 26–27, and p. 33; ALP13
Theorem 6.6, p. 2375, Theorem 11.5, p. 2388, Remarks 12.2–12.3, p. 2392, and Theorem 13.6 with
Remark 13.7, p. 2400).

- **Representation stacks.** Rep_d(Q, I) ⊆ ⊕_(a : i → j) Hom(k^(d_i), k^(d_j)) is the closed
  subscheme of representations killed by I. G_d = Π_i GL_(d_i) acts by conjugation, and
  𝔐_d = [Rep_d(Q, I)/G_d].
- **Filtered representations.** Fix the flags k^(d_i) ⊆ k^(d_i + e_i). Rep_(d,e) ⊆ Rep_(d+e)(Q, I)
  consists of the representations preserving them, and G_(d,e) ⊆ G_(d+e) is the parabolic subgroup
  stabilising them. 𝔐_(d,e) = [Rep_(d,e)/G_(d,e)] parametrises short exact sequences
  0 → A → B → C → 0 with dim A = d and dim C = e.
- **Maps.** q : 𝔐_(d,e) → 𝔐_d × 𝔐_e takes (subobject, quotient) and p : 𝔐_(d,e) → 𝔐_(d+e)
  takes the middle term.
- **Potentials.** For a potential W in kQ/[kQ, kQ], Tr(W) is a G_d-invariant function on Rep_d(Q).
  Its critical locus is Rep_d of the Jacobi algebra kQ/(∂_a W), since d Tr(W) = Σ_a Tr(∂_a W·da)
  with the cyclic derivatives ∂_a W (Tau Ceti `TauCeti.PathAlgebra.cyclicDerivative`).
- **Stability conditions.** A stability condition is ζ ∈ ℍ^(Q₀), with ℍ = {z ∈ ℂ : Im z > 0}. DM20
  calls it a Bridgeland stability condition, and a King stability condition when Im ζ_i = 1 and Re
  ζ_i ∈ ℚ for every i (DM20 §3.1, p. 27). A representation ρ ≠ 0 of dimension vector d has central
  charge Z(ρ) = Σ_i ζ_i d_i and slope Ξ_ζ(ρ) = −Re Z(ρ)/Im Z(ρ). It is ζ-semistable when Ξ_ζ(ρ′) ≤
  Ξ_ζ(ρ) for every nonzero proper subrepresentation ρ′, and ζ-stable when all these inequalities are
  strict. For μ ∈ ℝ, ζ is μ-generic when χ_Q(d, e) = χ_Q(e, d) for all d, e of slope μ. ζ is
  degenerate when all ζ_i are equal. For fixed d, ζ-semistability and ζ-stability of d-dimensional
  representations depend only on the signs of θ(e) = Re Z(d)·Im Z(e) − Im Z(d)·Re Z(e) at the
  finitely many e ≤ d, since Ξ_ζ(e) ≤ Ξ_ζ(d) exactly when θ(e) ≤ 0. So they agree with those of the
  King stability condition ζ′_i = −θ′_i + i for any rational θ′ with θ′(d) = 0 and the same signs,
  which exists because these sign conditions cut out a nonempty open subset of a rational linear
  subspace (compare DM20 Remark 3.2).
- **Semistable moduli.** Rep^(ζ-ss)_d ⊆ Rep_d(Q, I) is the open G_d-invariant subscheme of
  ζ-semistable representations, and 𝔐^(ζ-ss)_d = [Rep^(ζ-ss)_d/G_d] is open in 𝔐_d. Let k have
  characteristic 0. Then G_d is linearly reductive (ALP13 Remark 12.3), and the good moduli space JH
  : 𝔐^(ζ-ss)_d → M^(ζ-ss)_d exists and is King's GIT quotient for the character of a King stability
  condition with the same semistable representations (ALP13 Theorem 13.6 with Remark 13.7; DM20
  §3.1, cited). For degenerate ζ every representation is semistable, and M^(ζ-ss)_d is the affine
  quotient M_d = Spec Γ(Rep_d(Q, I), O)^(G_d), whose k̄-points are the isomorphism classes of
  semisimple representations over k̄ (DM20 Remark 3.3, cited). By the universal property of JH for
  maps to algebraic spaces (ALP13 Theorem 6.6), Tr(W) descends to a function Tr(W)^ζ_d on M^(ζ-ss)_d
  (DM20 p. 33). In characteristic p > 0 a good moduli space need not exist (last Check).

*Needs:* QuiverRepresentations §0.1 (path algebras), §1.1 (representations);
SchemeAndStackFoundations §1.17 (quotients), §1.21 (quotient stacks), §1.33 (good moduli spaces, for
the semistable moduli); ZigzagPreprojective §6.1 (potentials and Ginzburg algebras); Tau Ceti
`TauCeti.PathAlgebra.cyclicDerivative`.

**Checks.**

- For Q with one vertex and no arrows, 𝔐_n = BGL_n and 𝔐_(1,1) = BB, with B ⊂ GL₂ the Borel
  subgroup.
- p is proper and representable: Rep_(d,e) ×^(G_(d,e)) G_(d+e) is closed in
  Rep_(d+e) × G_(d+e)/G_(d,e), and the partial flag variety is proper.
- For I = 0, q is a vector bundle stack of relative dimension −χ_Q(e, d). For Q = (1 → 2),
  d = (0, 1) and e = (1, 0), the fibre is 𝔸¹ and −χ_Q(e, d) = 1. The relative dimension of p is
  χ_Q(d, e).
- On the three-loop quiver with W = Z[X, Y], the cyclic derivatives are [Y, Z], [Z, X] and [X, Y].
  So Crit(Tr W) ⊆ Rep_d is the variety of commuting triples.
- For Q = (1 → 2), d = (1, 1) and ζ_j = x_j + i, a representation ρ with nonzero arrow has the
  simple S₂ at vertex 2 as its only nonzero proper subrepresentation. Ξ_ζ(S₂) = −x₂ and Ξ_ζ(ρ) =
  −(x₁ + x₂)/2, so ρ is ζ-semistable iff x₂ ≥ x₁ and ζ-stable iff x₂ > x₁. For x₂ > x₁ and k of
  characteristic 0, M^(ζ-ss)_d is a point. Degenerate ζ is not μ-generic here, since χ_Q(e₁, e₂) =
  −1 ≠ 0 = χ_Q(e₂, e₁).
- Let k have characteristic 0. For the Jordan quiver and degenerate ζ, M₁ = Spec k[x]^(𝔾_m) = 𝔸¹.
  For one vertex and no arrows, M_d is a point for every d, and only d = 1 has a ζ-stable
  representation.
- Characteristic 0 is needed for the good moduli space. Over an algebraically closed field of
  characteristic 2, take one vertex, no arrows and d = 2: every representation is semistable and
  𝔐^(ζ-ss)_2 = BGL₂, which has a good moduli space only if GL₂ is linearly reductive (ALP13 Remark
  12.2). It is not: in Sym² of the standard representation, the span of x² and y² is a
  subrepresentation with no invariant complement. A complementary invariant line spanned by xy +
  αx² + βy² would need β = 1 for the unipotent element fixing x, α = 1 for the one fixing y, and α =
  β = 0 for diag(t, 1) with t ≠ 0, 1. The affine quotient M_2 is still a point.

### 4.3 Framed representations and noncommutative Hilbert schemes

Let m, n, d ≥ 0 and A = k⟨x₁, …, x_m⟩ (REI05 Definition 1.1, p. 2; Lemma 1.2, pp. 2–3; PT24C3
§2.10 with Definition 2.6, p. 19; PAD23 §2.3, p. 14).

- **Framed data.** X_(d,n) = Hom(kⁿ, k^d) ⊕ End(k^d)^m. A tuple (f, φ₁, …, φ_m) is stable when
  k⟨φ₁, …, φ_m⟩·f(kⁿ) = k^d.
- **Moduli.** GL_d acts freely on the open stable locus, with geometric quotient
  H^(m)_(d,n) = X_(d,n)^s/GL_d, over which X_(d,n)^s is a principal GL_d-bundle. The stable locus is
  nonempty exactly when d = 0, or n ≥ 1 and (m ≥ 1 or d ≤ n): a tuple is stable exactly when the
  A-linear map Aⁿ → k^d it defines is onto (REI05 Lemma 1.2 (2), p. 3), Aⁿ is 0 for n = 0 and kⁿ for
  m = 0, and for m, n ≥ 1 a tuple with φ₁ a nilpotent Jordan block and f mapping a basis vector to a
  cyclic vector of φ₁ is stable. In that case H^(m)_(d,n) is a smooth irreducible variety of
  dimension nd + (m − 1)d², the quotient of a nonempty open subset of the affine space X_(d,n) by a
  free GL_d-action; otherwise it is empty (REI05 Definition 1.1 and the paragraphs around it, p. 2,
  cited, where the nonemptiness condition is not stated). These facts come from reading X_(d,n)^s
  as the King-stable representations of dimension vector e_∞ + d·e_0 of the quiver with n arrows
  from a vertex ∞ to a vertex 0 and m loops at 0 (REI05 p. 2); as King's GIT quotient, H^(m)_(d,n)
  is projective over the affine quotient Spec k[X_(d,n)]^(GL_d), hence quasi-projective. It is the
  moduli of n-framed representations of the m-loop quiver.
- **Noncommutative Hilbert schemes.** NHilb_(m,d) = H^(m)_(d,1). A stable (v, φ) gives the left ideal
  {a ∈ A : a·v = 0} of codimension d, and this identifies NHilb_(m,d) with left ideals of
  codimension d (REI05 Lemma 1.2 (3) and the remark after it, p. 3).
- **Potential.** For m = 3, Tr(Z[X, Y]) is a function on NHilb_(3,d).

*Needs:* 4.2; SchemeAndStackFoundations §1.17 (geometric quotients), §4.14 (Hilbert schemes).

**Checks.**

- H^(m)_(0,n) is a point. For d = n = 1, stability means f ≠ 0, so NHilb_(m,1) = 𝔸^m.
- dim H^(m)_(d,n) = nd + md² − d² = nd + (m − 1)d² when the stable locus is nonempty. For n = 1
  this is (m − 1)d² + d.
- The stable locus can be empty, and the dimension formula then says nothing. For
  (m, n, d) = (1, 0, 1), f = 0 and k⟨φ⟩·f(k⁰) = 0 ≠ k, so H^(1)_(1,0) is empty, where the formula
  gives 0; for (0, 1, 2), stability asks f : k → k² to be onto, and the formula gives −2. For m = 0
  and d ≤ n, stability is surjectivity of f, and H^(0)_(d,n) is the Grassmannian of d-dimensional
  quotients of kⁿ, of dimension d(n − d) = nd − d², as the formula says. NHilb_(m,d) is empty only
  for m = 0 and d ≥ 2, as k has no left ideal of codimension d ≥ 2.
- NHilb_(1,d) ≅ 𝔸^d: a stable (v, X) is isomorphic to multiplication by t on k[t]/(χ_X) with
  v = 1, so it is classified by the characteristic polynomial. This agrees with
  Hilb^d(𝔸¹) = 𝔸^d, the open subscheme of Hilb^d(ℙ¹) = ℙ^d of length-d subschemes missing ∞.
- For m = 3, the commuting locus of NHilb_(3,d) is Hilb^d(𝔸³), the open subscheme of the Hilbert
  scheme Hilb^d(ℙ³) of SchemeAndStackFoundations §4.14 of length-d subschemes contained in 𝔸³
  (§4.14 is stated for projective schemes, and 𝔸³ is not one). Its identification with
  Crit(Tr W) is cited (PT24C3 §2.10).

### 4.4 The moduli stack of perfect complexes

Let X be a smooth proper k-scheme (TV07 Definition 3.28 and Corollary 3.29, p. 60, = Corollary
0.4, p. 7, and introduction, pp. 8–9; BLM24 Definition 4.1, p. 43, and Definition 4.4, pp. 44–45;
JOY21 Assumption 4.4, pp. 69–70, and Definition 4.7, pp. 71–72; LIE06 Proposition 2.1.9, p. 6,
and Theorem 4.2.1, p. 25).

- **The stack.** M_X = M_(Perf(X)), the derived stack of perfect complexes on X, with universal
  complex 𝒢 on M_X × X. It is locally geometric and locally of finite presentation (TV07 Corollary
  0.4, cited).
- **Direct sum and scalars.** Σ : M_X × M_X → M_X with (Σ × id)^*𝒢 ≅ 𝒢₁₃ ⊕ 𝒢₂₃. The action
  ρ : B𝔾_m × M_X → M_X is determined by (ρ × id)^*𝒢 ≅ 𝒬 ⊠ 𝒢, with 𝒬 the universal line bundle.
- **Rigidification.** Let U be an open substack of the classical truncation of M_X that is an
  algebraic stack (SchemeAndStackFoundations §1.19) and does not contain the zero object. For
  example, the universally gluable complexes, the E with Ext^i(E_s, E_s) = 0 for i < 0 at every
  geometric point s, form an open substack of the classical truncation that is an algebraic stack
  locally of finite presentation (TV07 introduction, pp. 8–9; LIE06 Proposition 2.1.9 and Theorem
  4.2.1, cited), and those with no zero fibre, an open and closed part of it, form such a U, which
  contains the nonzero coherent sheaves. On U the scalars are a closed subgroup 𝔾_m × U ⊆ I_U of the
  inertia, flat and finitely presented over U: λ ↦ λ·id_E is a closed immersion into the
  endomorphisms, since id_(E_s) ≠ 0 at every point s. U^rig is the rigidification of U along it
  (AlgebraicModuliForArithmeticGeometry §5.1). Neither condition on U can be dropped. Aut(0) is
  trivial, so at the zero object the scalars are not a subgroup of the inertia. For
  E = O_X ⊕ O_X[1], Ext^(−1)(E, E) ⊇ Hom(O_X, O_X) ≠ 0, and near E the classical truncation is a
  higher stack, not an algebraic stack. JOY21 Definition 4.7 instead takes the quotient of the whole
  stack by the B𝔾_m-action, which is trivial on the zero object.
- **Ext complex.** Ext = (π₁₂)_*(𝒢₁₃^∨ ⊗ 𝒢₂₃) on M_X × M_X. Its fibre at (E, F) is RHom(E, F).
- **Pairs.** The stack of pairs P_X = M_X × M_X carries the componentwise direct sum, the diagonal
  B𝔾_m-action and the pair Ext complex of BLM24 Definition 4.4.
- **Coherent sheaves.** The heart substack for the standard t-structure is the substack of
  coherent sheaves (4.1). Over ℂ its classical truncation is the algebraic stack of coherent sheaves
  of ComplexComparisonPartII §C3.2c.

*Needs:* 4.1; SchemeAndStackFoundations §1.19 (algebraic stacks), §2.18 (derived categories);
SchemeKTheoryOperations §1.3 (perfect objects); AlgebraicModuliForArithmeticGeometry §5.1
(rigidification), §7.3 (Picard stacks); ComplexComparisonPartII §C3.2c.

**Checks.**

- For X = Spec k, the objects isomorphic to kⁿ[0] form BGL_n ⊆ M_X.
- At a point E ≠ 0, ρ restricts to the inclusion of scalars 𝔾_m ⊆ Aut(E). At the zero object it is
  the trivial map to Aut(0) = 1, which is why U in the rigidification omits the zero object. Σ has
  the zero object as unit.
- For X a smooth projective curve, the degree-d line bundles form an open substack of M_X, the
  Picard stack of AlgebraicModuliForArithmeticGeometry §7.3. Its rigidification is the Picard space.
- The rank of Ext at (E, F) is χ(E, F), locally constant on M_X × M_X. For X a curve of genus g and
  E = F = O_X it is 1 − g.

### 4.5 Topological realisation, homology and Borel–Moore homology of stacks

Let 𝔛 be a higher stack over ℂ, for example an Artin ℂ-stack locally of finite type or the classical
truncation of M_X (JOY21 Definition 2.2, p. 29; BLM24 Definition 4.1, p. 43; DAV24 §2.3 with
Definition 2.3, pp. 14–16; DM20 §2.2 with Propositions 2.16 and 2.17, pp. 20–23; GRO19 Definition
4.8, p. 15).

- **Topological realisation.** 𝔛^top is the colimit, over finite-type affine ℂ-schemes Spec A with
  a map to 𝔛, of the Betti realisations (Spec A)^an (EtaleHomotopyTypes §5.2). This is Blanc's
  left Kan extension, indexed by the points of QuasicoherentSheavesOnPrestacks §2.1. It is a
  homotopy type, functorial in 𝔛.
- **Atlases.** For an Artin stack with a smooth atlas U → 𝔛 whose Čech nerve consists of schemes,
  𝔛^top is the realisation of the Čech nerve of U^an → 𝔛 (EtaleHomotopyTypes §5.4). That section is
  stated for smooth surjections of schemes onto separated schemes of finite type, and passes to 𝔛
  as follows. Colimits of prestacks are universal and the
  realisation, a left Kan extension, preserves them, so it sends the colimit P of the Čech nerve to
  the realisation of the nerve, and P → 𝔛 becomes an equivalence once each base change
  P_A = P ×_𝔛 Spec A → Spec A along a point Spec A → 𝔛 does. Choose an étale cover Spec A′ → Spec A
  over which the point lifts to U, with Čech nerve Spec A′_•. Each U ×_𝔛 Spec A′_n =
  (U ×_𝔛 U) ×_U Spec A′_n is a scheme, and §5.4, applied to U ×_𝔛 Spec A′_n → Spec A′_n and to the
  étale covers Spec(B ⊗_A A′) → Spec B of the affine schemes over Spec A, identifies the
  realisation of P_A ×_(Spec A) colim Spec A′_• both with that of P_A and with (Spec A)^an. This
  covers the atlas S → [S/G] of a quotient stack, S a scheme and G an algebraic group, whose Čech
  nerve is (G^n × S)_(n≥0); it gives (S^an × EG^an)/G^an, for EG^an → BG^an the universal principal
  bundle of the Hausdorff topological group G^an (CharacteristicClasses C1.1b). The principal charts
  and the locally finite partition of unity of C1.1b, pulled back along (S^an × EG^an)/G^an → BG^an, give local
  sections of S^an × EG^an → (S^an × EG^an)/G^an, whose Čech nerve is (G^n × S)^an × EG^an. The
  topological descent statement of EtaleHomotopyTypes §5.4, for continuous surjections with local
  sections and a subordinate locally finite partition of unity, identifies the fat realisation of
  this nerve with (S^an × EG^an)/G^an; it is proved by the barycentric argument of Orbifolds §4.3,
  which uses no manifold structure. Its projection to (G^n × S)^an is a levelwise
  weak equivalence, since EG^an has vanishing homotopy groups (C1.1b), and the fat realisation
  preserves it. The fat realisation of a semi-simplicial space is the thin realisation of the
  simplicial space with freely added degeneracies, n ↦ ⊔ X_k over the surjections [n] → [k], whose
  latching inclusions are inclusions of clopen summands, and which carries a levelwise weak
  equivalence to a levelwise weak equivalence. So the lemma on proper simplicial spaces of
  Orbifolds §4.9 applies to it, as in EtaleHomotopyTypes §5.4. For a general Artin stack the
  fibre products U ×_𝔛 U are algebraic spaces, and this description is not asserted.
- **Homology.** H_*(𝔛) = H_*(𝔛^top; ℚ) and H^*(𝔛) = H^*(𝔛^top; ℚ), singular homology and
  cohomology.
- **Chern classes.** A perfect complex E on 𝔛 is a map 𝔛 → Perf. Its realisation composed with
  Blanc's equivalence Perf^top ≃ BU × ℤ (cited through BLM24 Definition 4.1) is a map
  𝔛^top → BU × ℤ, into the stable Grassmannian carrier of TopologicalKTheory T1.6a with the integer
  components of T1.6d. Then c_i(E) ∈ H^(2i)(𝔛^top; ℤ) is the pullback along this map of the
  universal class c_i ∈ H^(2i)(BU × ℤ; ℤ); its image in H^(2i)(𝔛) is also written c_i(E). On each
  component {d} × BU, the colimit of the finite-rank stages BU(r), the universal class is the
  unique class restricting on every BU(r) to c_i of the universal bundle: by CharacteristicClasses
  C3.4, H^*(BU(r); ℤ) = ℤ[c₁, …, c_r] and these classes are compatible under stabilisation.
  Existence and uniqueness come from the Milnor sequence of the restriction tower of the singular
  cochains of the BU(r), applied as AlgebraicTopology §6.0 applies it to skeletal towers (a compact
  subset of BU lies in some BU(r)): its lim¹ term vanishes because H^(2i−1)(BU(r); ℤ) = 0. No
  compactness of 𝔛^top is used, and no comparison with K-groups of bundles.
- **Borel–Moore homology.** Let 𝔛 be exhausted by global quotient stacks (DAV24 Definition 2.3).
  On a piece [Y/G], embed G in GL_r and let A′ ⊆ Hom(ℂ^M, ℂ^r) be the surjections. Then
  H^n_c(𝔛) = H^(n + 2rM)_c((Y × A′)/G) for M ≫ 0, and H^BM_n(𝔛) = H^n_c(𝔛)^∨ (DAV24 §2.3, p. 15).
- **Operations on approximations.** Let f : 𝔛′ → 𝔛 be representable by separated schemes of finite
  type, with 𝔛 exhausted by global quotient stacks. An approximation B_N = (Y × A′)/G of a piece of
  𝔛 pulls back to the separated scheme of finite type B′_N = 𝔛′ ×_𝔛 B_N, an approximation of the
  corresponding piece of 𝔛′. Two approximations are compared through open immersions whose
  complements have codimension tending to infinity and through affine bundles, all smooth (DAV24
  §2.3.2; DM20 §2.2, proof of Proposition 2.16, pp. 20–22). So a composite of flat pullbacks, proper
  pushforwards and cap products with cohomology classes with supports, each commuting with smooth
  pullback, is defined on the H^BM of stacks by applying it to the B′_N and B_N, independently of
  the choices for M ≫ 0. A class in H^*(𝔛^top) acts through its pullback along B_N^an → 𝔛^top. For n
  fixed and M ≫ 0 this pullback H^n(𝔛) → H^n(B_N) is an isomorphism on a piece [Y/G], since the
  fibre A′ of B_N → [Y/G] is the complement of the matrices of rank < r, of complex codimension
  M − r + 1.
- **Coefficients and pushforward.** Let 𝔛 = [Y/G] with Y a separated complex scheme of finite type
  and G a special affine algebraic group, such as a product of general linear groups, or a disjoint
  union of such stacks, taken componentwise. Let P be a perverse sheaf on 𝔛 (3.4) and p : 𝔛 → Z a
  morphism to a separated complex scheme of finite type. With G ⊆ GL_r, A′ and B_N = (Y × A′)/G as
  above, t_N : B_N → 𝔛 is smooth of relative dimension rM. Put P_N = P(B_N, t_N)[−rM] and p_N =
  p∘t_N. For fixed n and M ≫ 0 the perverse cohomology sheaf ℋ^n(p_*P) = pℋ^n((p_N)_*P_N) on Z is
  independent of M and of the choices, up to canonical isomorphism (DM20 Propositions 2.16 and 2.17,
  cited). Set ℋ(p_*P) = ⊕_n ℋ^n(p_*P)[−n], and H^n(𝔛, P) = ℋ^n(p_*P) for p : 𝔛 → pt. DM20 proves the
  two propositions for P the vanishing cycles of the shifted constant sheaf on a smooth Y. The proof
  uses only that the pullback of P_N to Y × A′ is the external product of a complex on Y with the
  constant sheaf on A′, homotopy invariance along affine fibrations, and that the complement of A′
  in Hom(ℂ^M, ℂ^r) has codimension tending to infinity, so it applies to every P.
- **Components.** For X smooth proper over ℂ, the stack M_X of 4.4 is the disjoint union of its open
  and closed substacks M_α, α ∈ π₀(M_X^top). The identification of π₀(M_X^top) with the
  semi-topological K-group K⁰_sst(X) is Blanc's theorem, cited through BLM24.
- **Class D.** A smooth complex variety X is of class D when the comparison maps from
  semi-topological to topological K-theory are isomorphisms in positive degrees and injective in
  degree 0 (GRO19 Definition 4.8). For X smooth projective of class D, π₀(M_X^top) ≅ K⁰_sst(X)
  injects into K⁰_top(X^an), so the components of M_X are labelled by topological K-theory classes.

*Needs:* 3.4 (perverse sheaves on stacks); 4.4 (the stack M_X); QuasicoherentSheavesOnPrestacks §2.1
(points of a prestack); EtaleHomotopyTypes §5.2 (Betti realisation), §5.4 (Betti descent for smooth
surjections, and its topological descent statement for maps with local sections); AlgebraicTopology
Layers 2 and 6 (singular homology and cohomology), §6.0 (the Milnor sequence); Orbifolds §4.3
(the barycentric method of realisation descent), §4.9 (the lemma on proper simplicial spaces);
CharacteristicClasses C1.1b (universal principal bundles of Hausdorff topological groups), C3.2
(Chern classes of bundles), C3.4 (H^*(BU(r); ℤ) and its stabilisation), C5.2 (rational cohomology of
BU(n), for the first Check); TopologicalKTheory T1.6a and T1.6d (the carrier BU × ℤ with its
finite-rank stages); MixedHodgeModulesAndIrregularHodgeTheory §1.2 (rational compactly supported cohomology
of S^an, supports and proper pushforward), §1.3 (perverse cohomology), §1.7 (flat pullback, for
operations on approximations).

**Checks.**

- B𝔾_m^top ≃ ℂP^∞, so H^*(B𝔾_m) = ℚ[t] with deg t = 2. H^*(BGL_n) = ℚ[x₁, …, x_n]^(S_n), the
  symmetric polynomials with deg x_i = 2.
- The universal bundle must be that of the topological group ℂ^×: S¹ ⊂ ℂ^× is a homotopy
  equivalence and C1.1b computes B_join(S¹) = ℂP^∞. The classifying space of ℂ^× as a discrete group
  is a K(ℂ^×, 1), with H¹(−; ℚ) = Hom(ℂ^×, ℚ) ≠ 0, since ℂ^× = S¹ × ℝ_(>0) and ℝ_(>0) ≅ ℝ is a
  nonzero ℚ-vector space; so it is not B𝔾_m^top.
- For a variety S these are the usual homology and Borel–Moore homology of S^an. Spec ℂ[x]/(x²) has
  the realisation of a point.
- For G connected, H^BM_n(BG) ≅ H^(−n−2 dim G)(BG): the approximation A′/G is smooth of dimension
  rM − dim G. For G = 𝔾_m it is nonzero exactly in degrees n = −2, −4, …, with the fundamental class
  in degree −2 = 2 dim B𝔾_m.
- The universal line bundle on B𝔾_m has c₁ a generator of H²(B𝔾_m; ℤ).
- For f : pt → B𝔾_m, B_N = ℙ^(M−1) and B′_N = ℂ^M ∖ 0, the approximation of pt for the trivial
  group in GL₁. Flat pullback along the 𝔾_m-bundle ℂ^M ∖ 0 → ℙ^(M−1) sends [ℙ^(M−1)] to
  [ℂ^M ∖ 0], so f^* sends the fundamental class of H^BM_(−2)(B𝔾_m) to [pt] ∈ H^BM_0(pt). It kills
  H^BM_n(B𝔾_m) for n ≤ −4, since H^BM_k(ℂ^M ∖ 0) vanishes for even k < 2M.
- For 𝔛 = [Y/G] smooth and P = ℚ_𝔛[dim 𝔛], P_N = ℚ_(B_N)[dim 𝔛], so H^n(𝔛, P) = H^(n + dim 𝔛)(𝔛) by
  the comparison of the bullet on operations.
- For 𝔛 = [𝔸¹/𝔾_m] = 𝔸¹ × B𝔾_m with the trivial action, P = ℚ_𝔛 (perverse, as dim 𝔛 = 0) and p the
  projection to 𝔸¹: B_N = 𝔸¹ × ℙ^(M−1), P_N = ℚ_(B_N) and (p_N)_*P_N = ⊕_(0≤j<M) ℚ_(𝔸¹)[−2j]. So
  ℋ^(2j+1)(p_*P) = ℚ_(𝔸¹)[1] for every j ≥ 0, the other ℋ^n vanish, and ℋ(p_*P) = ⊕_(j≥0)
  ℚ_(𝔸¹)[1][−2j − 1]. Without the shift by −rM, P(B_N, t_N) = ℚ_(B_N)[M] and the degrees would move
  with M.

### Examples

- For Q with one vertex and no arrows, 𝔐_n = BGL_n, with cohomology the symmetric polynomials in n
  variables of degree 2 and Borel–Moore homology in degrees ≤ −2n².
- NHilb_(1,d) = 𝔸^d, and NHilb_(m,1) = 𝔸^m.

### Dependencies

Layer 4 depends on Layer 3, QuasicoherentSheavesOnPrestacks, EnhancedDerivedSheaves, DGAInfinity,
DerivedModuleAlgebra, QuiverRepresentations, ZigzagPreprojective, SchemeAndStackFoundations,
SchemeKTheoryOperations, AlgebraicModuliForArithmeticGeometry, ComplexComparisonPartII,
EtaleHomotopyTypes, AlgebraicTopology, Orbifolds, CharacteristicClasses, TopologicalKTheory,
MixedHodgeModulesAndIrregularHodgeTheory and Tau Ceti.

## Layer 5: Stability and semistable moduli

### 5.1 Pure sheaves and Gieseker stability

Let X be a projective scheme over a field K with an ample line bundle O_X(1) (JS12 Definitions 3.5
and 3.7, pp. 26–27, and Example 3.8, pp. 27–28; JOY07C Assumption 3.7, p. 11, Definitions 4.1 and
4.2, p. 15, Definition 4.3, p. 16, Definitions 4.6 and 4.7, p. 19, Example 4.16, pp. 22–23, and
Theorem 4.20, p. 24; PT09 §0, p. 3).

- **Purity.** A coherent sheaf E is pure of dimension e when E and all its nonzero subsheaves have
  support of dimension e.
- **Reduced Hilbert polynomials.** P_E(n) = χ(E(n)). The reduced Hilbert polynomial p_E is P_E
  divided by its leading coefficient, a monic polynomial.
- **Joyce's weak stability conditions.** Let A be an abelian category, K(A) the quotient of K₀(A)
  by a fixed subgroup, and C(A) ⊆ K(A) the set of classes of nonzero objects. A weak stability
  condition on A in Joyce's sense is a triple (τ, T, ≤) of a totally ordered set (T, ≤) and a map
  τ : C(A) → T with the weak seesaw property: whenever β = α + γ in C(A), either
  τ(α) ≤ τ(β) ≤ τ(γ) or τ(α) ≥ τ(β) ≥ τ(γ) (JOY07C Definition 4.1). No central charge is involved.
  A nonzero object E is τ-semistable when τ([S]) ≤ τ([E/S]) for every subobject S ⊂ E with
  S ≠ 0, E, and τ-stable when < holds (JOY07C Definition 4.2). A is τ-artinian when there is no
  infinite chain of subobjects ⋯ ⊂ A₂ ⊂ A₁ ⊂ E with A_(n+1) ≠ A_n and
  τ([A_(n+1)]) ≥ τ([A_n/A_(n+1)]) for all n (JOY07C Definition 4.3). Now let K be algebraically
  closed and A a K-linear noetherian abelian category with finite-dimensional Ext groups, in which a
  nonzero object has a nonzero class, with algebraic K-stacks 𝔐^α of objects of class α (JOY07C
  Assumption 3.7, cited; it holds for coherent sheaves on a projective K-scheme, Example 4.16, and
  for finite-dimensional representations of a quiver with relations, §4.3). The τ-semistable
  objects of class α form an open substack 𝔐^α_ss(τ) of 𝔐^α (JOY07C Definition 4.6; JS12
  Definition 3.7; cited). (τ, T, ≤) is permissible when A is τ-artinian and, for every α ∈ C(A),
  the set of K-points of 𝔐^α_ss(τ) is constructible in the sense of 0.1, that is, 𝔐^α_ss(τ) is of
  finite type (JOY07C Definition 4.7; JS12 Definition 3.7).
- **Gieseker stability as a weak stability condition.** On the classes of nonzero sheaves,
  τ(E) = p_E with the order of the Conventions, in which lower degree is larger. For K
  algebraically closed, τ is a permissible weak stability condition on coh(X) in the sense above:
  for X smooth this is JS12 Example 3.8, and for any projective X it is JOY07C Example 4.16
  (pp. 22–23) with Theorem 4.20 (p. 24), cited. As there, E is τ-semistable when τ(F) ≤ τ(E/F) for
  every subsheaf 0 ≠ F ⊊ E, and τ-stable when < holds.
- **Purity of semistable sheaves.** A τ-semistable sheaf is pure: a subsheaf of smaller dimension has
  larger τ. On pure sheaves of dimension e, semistability says p_F ≤ p_E for all 0 ≠ F ⊊ E, and
  stability says p_F < p_E.

*Needs:* 0.1 (constructible sets); SchemeAndStackFoundations §1.19 (algebraic stacks), §2.6
(cohomology of coherent sheaves), §4.14 (Hilbert polynomials); MinimalModelProgramDictionary §7.3
(Gieseker stability of torsion-free sheaves, for the agreement Check).

**Checks.**

- Let X be a normal projective variety of dimension n with O_X(1) = O_X(H) for an ample Cartier
  divisor H. For a torsion-free F of rank r, P_F has leading coefficient r·Hⁿ/n!. So p_F is n!/Hⁿ
  times the reduced Hilbert function of MinimalModelProgramDictionary §7.3, a constant independent
  of F. Both stabilities agree on torsion-free sheaves.
- On a curve C with a point p, O_C ⊕ O_p is not pure. Its subsheaf O_p has τ = 1, of degree 0,
  which is larger than τ of the quotient O_C, of degree 1. So O_p destabilises it.
- A line bundle L on an integral projective curve is stable. For 0 ≠ F ⊊ L, the quotient is a
  nonzero torsion sheaf, so χ(F(n)) < χ(L(n)) with equal leading coefficients.
- For X integral, O_X ⊕ O_X is semistable and not stable. It is pure; a nonzero subsheaf of rank one
  embeds in O_X by one of the projections, and one of rank two has a quotient of lower dimension, so
  each has p ≤ p_(O_X); and the summand O_X ⊕ 0 has the same reduced Hilbert polynomial. On X = ℙ¹ ⊔
  pt it is not semistable: the subsheaf O_pt ⊕ 0 has τ of degree 0, larger than τ of its quotient
  O_(ℙ¹) ⊕ O_X, of degree 1.
- A constant τ, with T a point, is a weak stability condition on every A, and every nonzero object
  is τ-semistable. On finite-dimensional representations of a quiver with relations it is
  permissible, as is every weak stability condition there (JOY07C Corollary 4.13, p. 21). On
  coh(ℙ¹) it is not: the chain ⋯ ⊂ O(−2) ⊂ O(−1) ⊂ O shows that coh(ℙ¹) is not τ-artinian, and the
  sheaves O(n) ⊕ O(−n), n ≥ 0, all of rank 2 and degree 0, have h⁰ ≥ n + 1, so no substack of
  finite type contains them all.

### 5.2 Tilt stability on threefolds

Let X be a smooth projective threefold over ℂ, ω ∈ NS(X)_ℝ ample and B ∈ NS(X)_ℝ, with either ω and
B rational, or ω = αH and B = bH for an ample class H, a real α > 0 and a real b. BMT14 is cited for
rational classes and FT24 for the second case. The twisted slope below is FT24's normalisation,
BMT14's slope divided by ω³ (BMT14 §3, p. 9; Definition 3.1.2, p. 10; (7) and Definition 3.2.3,
p. 12; FT24 (6)–(8), p. 4, and (9) with Definition 1.1, p. 5).

- **Twisted slope.** ch^B = e^(−B)·ch. For a coherent sheaf E, μ_(ω,B)(E) = ω²·ch₁^B(E) / (ω³
  ch₀(E)), with value +∞ when ch₀(E) = 0. It has Harder–Narasimhan filtrations: for rational classes
  by BMT14 §3, and for ω = αH and B = bH since μ_(ω,B) = (μ_H − b)/α, with μ_H = H²·ch₁/(H³·ch₀) the
  slope of FT24 p. 4 (cited).
- **The tilted heart.** T_(ω,B) is the class of sheaves all of whose Harder–Narasimhan factors have
  μ_(ω,B) > 0, and F_(ω,B) the class of those whose factors have μ_(ω,B) ≤ 0. They form a torsion
  pair, and B_(ω,B) is the tilted heart: the objects E of D^b(X) with H^(−1)(E) ∈ F_(ω,B),
  H⁰(E) ∈ T_(ω,B) and no other cohomology.
- **Tilt slope.** ν_(ω,B)(E) = (ω·ch₂^B(E) − (ω³/6)·ch₀^B(E)) / (ω²·ch₁^B(E)), with value +∞ when
  the denominator vanishes. E ∈ B_(ω,B) is ν-semistable when ν(F) ≤ ν(E/F) for every nonzero
  proper subobject F in B_(ω,B), and ν-stable when < holds.
- **The (b, w)-form.** For ω proportional to an ample H and B = bH, FT24 uses A_b = B_(ω,bH) and,
  for w > b²/2, ν_(b,w)(E) = (ch₂·H − w·ch₀H³) / (ch₁·H² − b·ch₀H³). An object E of D^b(X) is
  ν_(b,w)-semistable when some shift E[k] lies in A_b and has no nonzero proper subobject F in A_b
  with ν_(b,w)(F) > ν_(b,w)(E[k]/F), and ν_(b,w)-stable when it has none with ν_(b,w)(F) ≥
  ν_(b,w)(E[k]/F).

*Needs:* 5.1; BridgelandStability §7.1 (tilting at a torsion pair), §7.2; EtaleDualityAndPerverseSheaves
§2.3 (torsion pairs and tilted t-structures); SchemeAndStackFoundations §5.8 (Chern character);
AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2 (real classes, numerical equivalence), §1.7
(ampleness).

**Checks.**

- A skyscraper O_x lies in A_b, with ch₀ = ch₁ = 0 and ch₂ = 0, so ν_(b,w)(O_x) = +∞.
- For n > b, O(nH) ∈ A_b and ν_(b,w)(O(nH)) = (n²/2 − w)/(n − b).
- On A_b the denominator ch₁·H² − b·ch₀H³ is ≥ 0: it is ≥ 0 on H⁰ ∈ T and ≤ 0 on H^(−1) ∈ F, and
  enters with the signs + and −.
- With ω = αH for α > 0, B = bH and w = b²/2 + α²/6, ν_(ω,B) = (ν_(b,w) − b)/α. Expanding ch^B, both
  sides equal (ch₂·H − b·ch₁·H² + (b²/2 − α²/6)·ch₀H³) / (α(ch₁·H² − b·ch₀H³)). The map
  x ↦ (x − b)/α is increasing, so the two have the same semistable objects. Any other w changes the
  coefficient of ch₀H³.

### 5.3 Mukai vectors

Let S be a K3 surface over an algebraically closed field K, in the sense of K3Surfaces §0.1 (BM14 §5,
p. 18, over ℂ; over every such K the statements below follow from χ(O_S) = 2 of K3Surfaces §0.1
and Riemann–Roch, SchemeAndStackFoundations §§5.8, 5.10).

- **Mukai lattice.** H^*_alg(S, ℤ) = ℤ ⊕ NS(S) ⊕ ℤ, with the pairing
  ((r, c, s), (r′, c′, s′)) = c·c′ − r s′ − r′ s, which is −∫ v^∨·w for v^∨ = (r, −c, s).
- **Mukai vector.** v(E) = ch(E)·√td(S). For a K3 surface √td(S) = (1, 0, 1), so
  v(E) = (r, c₁, c₁²/2 − c₂ + r). A vector is primitive when it is not a nontrivial multiple.
- **Riemann–Roch.** (v(E), v(F)) = −χ(E, F), from Hirzebruch–Riemann–Roch
  (SchemeAndStackFoundations §5.8).

*Needs:* SchemeAndStackFoundations §5.8 (Chern character, Todd class, Riemann–Roch), §5.10
(numerical equivalence on surfaces); K3Surfaces §0.1 (algebraic K3 surfaces);
AlgebraicModuliForArithmeticGeometryPartII §1.2 (Néron–Severi groups).

**Checks.**

- On a K3 surface, v(O_S) = (1, 0, 1) and v(k(x)) = (0, 0, 1). Then (v(O_S), v(O_S)) = −2 =
  −χ(O_S, O_S), and (v(O_S), v(k(x))) = −1 = −χ(O_S, k(x)).
- (v(k(x)), v(k(x))) = 0 = −χ(k(x), k(x)), since χ(k(x), k(x)) = 1 − 2 + 1.
- v(E) is integral on a K3 surface, since c₁² is even.

### 5.4 Moduli stacks of semistable objects

Let X be smooth projective over ℂ, and σ either a Bridgeland stability condition with a fixed phase
interval, a tilt stability (5.2), or Gieseker stability (5.1). Let v be a class (LIE06 Definition
2.1.1, p. 3, Definition 2.1.8, p. 5, and Theorem 4.2.1, p. 25; AHLH23 Example 7.22, p. 65, and
Examples 7.25–7.29 with Theorem 7.27, pp. 66–69; ALP13 Theorem 4.16 (iv), p. 2368, and Example 8.7,
pp. 2381–2382; TV07 introduction, pp. 8–9; BM14 §5, pp. 17–18).

- **Universally gluable complexes.** For a base T, a T-perfect complex E on X × T is universally
  gluable when Ext^i(E_t, E_t) = 0 for i < 0 at every geometric point t. These form an algebraic
  stack locally of finite presentation (LIE06 Theorem 4.2.1, cited).
- **Semistable loci.** For σ Bridgeland, M^σ(v) is the substack of universally gluable complexes
  whose fibres at geometric points are σ-semistable of class v with phase in the fixed interval.
  Tilt stability is defined in 5.2 on a heart, not through phases: for σ = ν_(ω,B) on a threefold
  X, M^σ(v) is the substack of universally gluable complexes whose fibres at geometric points lie in
  B_(ω,B) and are ν_(ω,B)-semistable of class v, and for σ = ν_(b,w), with an integer k fixed, the
  substack of those whose fibres E satisfy E[k] ∈ A_b and are ν_(b,w)-semistable of class v. For Gieseker stability, M(v) is the
  stack of flat families of semistable sheaves of class v.
- **Gieseker stability (cited).** M(v) is open and quasi-compact in the stack of coherent sheaves on
  X and has a proper good moduli space M(v) → M(v)^gms (AHLH23 Examples 7.25 and 7.28 with Theorem
  7.27). Two ℂ-points of M(v) have the same image exactly when the sheaves are S-equivalent (ALP13
  Example 8.7).
- **Bridgeland stability (cited).** Fix a surjection cl : K₀(D^b(X)) → Γ, through numerical
  K-theory, onto a finitely generated free abelian group. Let σ = (C, Z) have central charge
  factoring through cl and the support property with respect to Γ, and lie in a connected component
  of the space of such stability conditions that contains a σ₀ = (C₀, Z₀) with Z₀(Γ) ⊆ ℚ + iℚ, whose
  heart C₀ has the generic flatness property, is bounded with respect to the standard t-structure,
  and has bounded families of semistable objects in every class of Γ. For the phase interval (0, 1],
  M^σ(v) is the stack of σ-semistable objects of C of class v. It is open in the universally gluable
  complexes and has a proper good moduli space (AHLH23 Examples 7.22, 7.26 and 7.29 with Theorem
  7.27). The shift [k] carries this to the interval (k, k + 1]. Two ℂ-points have the same image
  exactly when their closures meet (ALP13 Theorem 4.16 (iv)).
- **Tilt stability.** For σ a tilt stability, M^σ(v) is defined above. Its openness and a good
  moduli space are not asserted here: the cited sources prove them for Gieseker and Bridgeland
  stability only.
- **Derived enhancement.** The universally gluable complexes form an open substack of the classical
  truncation of M_X (4.4). Each open substack of it, such as the stacks of the two cited bullets, is
  the classical truncation of a unique open substack of M_X, its derived enhancement (TV07
  introduction, pp. 8–9, cited).

*Needs:* 4.4, 5.1, 5.2, 5.3; BridgelandStability §2.2 (pre-stability conditions), §3.1 (support
property and stability conditions), §0.1 (slicings and phases), §1.2 (t-structures of a slicing);
SchemeAndStackFoundations §1.33 (good moduli spaces); AlgebraicModuliForArithmeticGeometry §7.3
(Picard stacks, for the Checks).

**Checks.**

- On a smooth projective curve with v = (1, d), every semistable sheaf is a line bundle of degree d,
  and M(v) is the Picard stack Pic^d of AlgebraicModuliForArithmeticGeometry §7.3.
- On a K3 surface with v = (0, 0, 1), the semistable sheaves are the skyscrapers k(x), each with
  automorphism group 𝔾_m. So M(v) ≅ S × B𝔾_m, with good moduli space S.
- For σ Bridgeland, the shift [1] identifies M^σ(v) with M^σ(−v) for the phase interval shifted
  by 1.
- On a smooth projective curve, σ = (Coh, Z) with Z = −deg + i·rank and cl = (rank, deg) onto Γ = ℤ²
  meets the conditions of the Bridgeland bullet with σ₀ = σ: Z(Γ) ⊆ ℤ + iℤ, the support property
  holds because Z is injective on Γ ⊗ ℝ, Coh is the standard heart and has generic flatness by the
  generic flatness theorem, and semistable sheaves of a fixed class form bounded families (ALP13
  Example 8.7). A semistable object of Coh of class (1, d) has no torsion subsheaf, which would have
  phase 1, so it is a line bundle of degree d, and M^σ((1, d)) is the Picard stack of the first
  Check.

### Examples

- With O_X(1) = O_X(H), Gieseker stability of torsion-free sheaves agrees with
  MinimalModelProgramDictionary §7.3.
- O(nH) has ν_(b,w) = (n²/2 − w)/(n − b), and the skyscraper has ν = +∞.

### Dependencies

Layer 5 depends on Layers 0 and 4, SchemeAndStackFoundations, BridgelandStability,
EtaleDualityAndPerverseSheaves, AlgebraicModuliForArithmeticGeometry and its Part II, K3Surfaces,
and MinimalModelProgramDictionary.

## Layer 6: Motivic Hall algebras and generalised invariants

### 6.1 Stack functions and relative Grothendieck groups of stacks

Let K be algebraically closed of characteristic 0 and F an Artin K-stack with affine geometric
stabilisers (JOY07B Definition 3.1, p. 8, Definition 3.4, p. 10, Definition 5.13, p. 33, and
Definitions 6.7–6.8, pp. 44–45; JS12 Definition 2.5, p. 18, Definition 2.10 with Theorem 2.11,
pp. 20–21, Definition 2.13 with Proposition 2.14, p. 21, and Definitions 2.15–2.16 with Proposition
2.17, pp. 22–23; BRI12 Definition 3.6, p. 11, Lemma 3.9, p. 12, and Definition 3.10, p. 14).

- **Stack functions.** S̲F̲(F), written with an underline in JOY07B, is the ℚ-vector space spanned
  by classes [(R, ρ)], with R a finite-type K-stack with affine geometric stabilisers and
  ρ : R → F a 1-morphism, up to 1-isomorphism over F. The relations are
  [(R, ρ)] = [(S, ρ|_S)] + [(R ∖ S, ρ|_(R∖S))] for closed substacks S ⊆ R. SF(F) ⊆ S̲F̲(F) is the
  subspace spanned by the [(R, ρ)] with ρ representable (JOY07B Definition 3.1 (a)–(b)).
- **Relative Grothendieck groups.** K(St/F) is S̲F̲(F) modulo the relations [(R, ρ)] = [(R′, ρ′)]
  for a geometric bijection R → R′ over F, and [(R₁, g∘h₁)] = [(R₂, g∘h₂)] for Zariski fibrations
  h_i : R_i → Y with the same fibres and g : Y → F. This is BRI12 Definition 3.10 with
  ℚ-coefficients; BRI12 states it over ℤ. K(St/K) is a ring under fibre product, and K(St/F) is a
  K(St/K)-module.
- **Operations.** For φ : F → G, the pushforward [(R, ρ)] ↦ [(R, φ∘ρ)] maps S̲F̲(F) to S̲F̲(G) for
  every φ, and SF(F) to SF(G) for φ representable. For φ of finite type, the pullback
  [(R, ρ)] ↦ [(R ×_G F, π_F)] maps S̲F̲(G) to S̲F̲(F) and SF(G) to SF(F). The product over F is
  [(R, ρ)]·[(S, σ)] = [(R ×_F S, ρ∘π_R)] (JOY07B Definition 3.4).
- **Virtual-rank projections.** S̲F̲(F) is spanned by [(R, ρ)] with R ≅ [X/G], X quasi-projective
  and G special with maximal torus T_G and Weyl group W = N_G(T_G)/C_G(T_G). For n ≥ 0 let
  dμ_n be the finitely additive measure on the Boolean algebra generated by the closed subgroups
  L ⊆ T_G with μ_n(L) = 1 if dim L = n and 0 otherwise. Then
  Π^vi_n[(R, ρ)] = ∫_(t∈T_G) (|W_t|/|W|)·[([X^t/C_G(t)], ρ∘ι_t)] dμ_n, with W_t the stabiliser of t
  in W, X^t the fixed locus and ι_t : [X^t/C_G(t)] → [X/G]. This is independent of the choices and
  gives linear maps on S̲F̲(F) and on SF(F) (JS12 Theorem 2.11, cited). The Π^vi_n are commuting
  projections with Π^vi_m∘Π^vi_n = 0 for m ≠ n and Σ_n Π^vi_n = id, the sum being finite on each
  element (JS12 Proposition 2.14, cited). f is supported on virtual indecomposables when
  Π^vi_1(f) = f.
- **The Euler-characteristic quotient.** S̄F(F, χ, ℚ) is the ℚ-vector space generated by the
  [(R, ρ)] with ρ representable, subject to (i) the cutting relation above; (ii)
  [(R × U, ρ∘π_R)] = χ(U)·[(R, ρ)] for U a quasi-projective variety; (iii) for R ≅ [X/G] with G
  very special, [(R, ρ)] = Σ_(Q ∈ 𝒬(G,T_G)) F(G, T_G, Q)·[([X/Q], ρ∘ι_Q)]. Here 𝒬(G, T_G) is the
  finite set of closed subgroups Q ⊆ T_G with Q = T_G ∩ C(C_G(Q)), C(−) the centre; G is very
  special when C_G(Q) and Q are special for all Q ∈ 𝒬(G, T_G), as for GL_k; and the rational
  coefficients F(G, T_G, Q) are those of JOY07B Definition 6.7 (JS12 Definitions 2.15–2.16). The
  projection Π̄^(χ,ℚ)_F : SF(F) → S̄F(F, χ, ℚ) sends [(R, ρ)] to its class. The operations and the
  Π^vi_n descend (cited). Every element is a ℚ-combination of classes [(U × [Spec K/T], ρ)] with U
  quasi-projective and T ≅ 𝔾_m^k × (finite abelian), on which Π^vi_n is the identity when
  dim T = n and zero otherwise (JS12 Proposition 2.17, cited).
- **Comparison (cited).** K(St/K) is K(Var/K)[[GL_d]⁻¹ : d ≥ 1] ⊗_ℤ ℚ, and [X] = [G]·[X/G] for a
  special group G acting on X (BRI12 Lemma 3.9 and (5), p. 12, stated over ℂ with ℤ-coefficients,
  tensored with ℚ).

*Needs:* 0.1; MotivesAndAlgebraicCycles §4.20 (K₀Var and 𝕃); SchemeAndStackFoundations
§§1.18–1.21; ReductiveGroups §7.1 (maximal tori); GroupSchemesOverABase §3.5 (centralisers,
normalisers and Weyl groups of tori).

**Checks.**

- [GL_n] = Π_(0 ≤ i < n)(𝕃ⁿ − 𝕃ⁱ). For n = 2 this is 𝕃(𝕃 − 1)²(𝕃 + 1).
- [B𝔾_m] = 1/(𝕃 − 1) and [BGL_n] = [GL_n]⁻¹ in K(St/K), from [pt] = [G]·[BG] for special G.
- For F = Spec K and R a variety, [R] is the image of the class of MotivesAndAlgebraicCycles §4.20.
- The comparison needs the tensor product with ℚ. For K = ℂ the E-polynomial, with 𝕃 ↦ uv, extends
  to K(Var/ℂ)[[GL_d]⁻¹ : d ≥ 1] → ℤ[u, v][S⁻¹], S generated by the images
  Π_(0≤i<d)((uv)^d − (uv)^i) of the [GL_d]. These are nonzero modulo 2, so the target modulo 2 is a
  localisation of 𝔽₂[u, v], not zero, and 2 is not a unit of K(Var/ℂ)[[GL_d]⁻¹ : d ≥ 1]. In K(St/ℂ)
  it is, and ½[BGL₂] = 1/(2𝕃(𝕃 − 1)²(𝕃 + 1)) lies in the tensored ring.
- [(R, ρ)] ↦ χ^na(R), with χ^na of 0.1, is defined on S̲F̲(Spec K) but does not descend to
  K(St/K). The maps pt → B𝔾_m and 𝔾_m × B𝔾_m → B𝔾_m are Zariski fibrations with fibre 𝔾_m, so
  [pt] = [𝔾_m × B𝔾_m] in K(St/K), while χ^na gives 1 and 0. B𝔾_m → Spec K is not representable,
  so [𝔾_m × B𝔾_m] is a generator of S̲F̲(Spec K) and not of SF(Spec K), and the relation is not a
  relation among generators of SF(Spec K).
- For R = U × [Spec K/𝔾_m^k] with U quasi-projective, take X = U with trivial action and
  G = T_G = 𝔾_m^k. Then W = 1, X^t = U and C_G(t) = G for all t, so Π^vi_n[(R, ρ)] =
  μ_n(T_G)·[(R, ρ)], which is [(R, ρ)] for n = k and 0 otherwise.
- For BGL₂ with T the diagonal torus and Δ ⊆ T the scalars: off Δ, C_G(t) = T and |W_t| = 1;
  on Δ, C_G(t) = GL₂ and |W_t| = 2. So Π^vi_2[BGL₂] = ½[BT], Π^vi_1[BGL₂] = [BGL₂] − ½[BT], and
  Π^vi_n[BGL₂] = 0 otherwise, with sum [BGL₂].

### 6.2 Motivic Hall algebras

Let A be the category of coherent sheaves on a projective K-scheme, or of finite-dimensional
representations of a quiver with relations (4.2). Let 𝔐 be its moduli stack, with affine
stabilisers, and 𝔐(n) the stack of filtrations 0 = E₀ ⊆ E₁ ⊆ ⋯ ⊆ E_n with factors in A (BRI12
§3.5, p. 15; §4.1, pp. 16–18; §4.2 with Theorem 4.3, pp. 18–20, and Lemma 4.4, p. 20; JOY07A
Theorem 3.6, p. 13, (13), pp. 15–16, Definition 5.1, (38), p. 31, and Theorem 5.2, p. 32; JOY07C
p. 13, §4.3, p. 21, and Example 4.16, p. 22).

- **Maps.** a_i : 𝔐(n) → 𝔐 takes the factor E_i/E_(i−1), and b : 𝔐(n) → 𝔐 takes E_n.
- **Hall product.** For [U → 𝔐] and [V → 𝔐] in K(St/𝔐), the product is [W → 𝔐], where
  W = (U × V) ×_(𝔐×𝔐) 𝔐(2) along (a₁, a₂), so that the subobject comes first, and W maps to 𝔐
  by b. The same formula defines the product on S̲F̲(𝔐), and on SF(𝔐) since b is representable.
- **Unit and associativity.** The unit is [𝔐₀ ⊆ 𝔐], the substack of the zero object. On S̲F̲(𝔐) and
  SF(𝔐) the product is associative with this unit (JOY07A Theorem 5.2, cited). The theorem is stated
  under JOY07A Assumptions 2.11 and 3.4. Assumption 2.11, a motivic invariant Υ with values in Λ,
  enters only its variants with coefficients Υ, Λ, which are not used here, and Definition 5.1
  defines the product on S̲F̲ and SF under Assumption 3.4 alone. Assumption 3.4 holds for both
  families of A (JOY07C p. 13, with §4.3 for quivers with relations and Example 4.16 for a
  projective K-scheme; its Assumption 3.7 contains JOY07A's). The product on K(St/𝔐) is induced from
  that on S̲F̲(𝔐), since (a₁, a₂) : 𝔐(2) → 𝔐 × 𝔐 is of finite type (JOY07A Theorem 3.6 (c)) and
  pushforward, pullback along morphisms of finite type and the Künneth map descend to K(St/−) (BRI12
  §3.5, stated over ℂ); so it is associative with the same unit. BRI12 Theorem 4.3 states this over
  ℂ for coherent sheaves on a smooth projective variety.

*Needs:* 4.2, 4.4, 6.1; ComplexComparisonPartII §C3.2c (the stack of coherent sheaves);
SchemeAndStackFoundations §4.14 (Quot schemes).

**Checks.**

- [𝔐₀ ⊆ 𝔐] is a two-sided unit: a filtration with one zero factor is the other factor.
- For A = Vect_K and δ_n = [BGL_n → 𝔐], δ₁ * δ₁ = [BB → BGL₂], with B the Borel subgroup.
  BB → BGL₂ is the Zariski ℙ¹-fibration ℙ(V) of the universal bundle, so δ₁ * δ₁ = (1 + 𝕃)·δ₂ in
  K(St/𝔐).
- For the quiver 1 → 2 with simples S₁ and S₂, δ_(S₂) * δ_(S₁) is the whole stack of
  representations of dimension vector (1, 1), since Ext¹(S₁, S₂) = K, while δ_(S₁) * δ_(S₂) is the
  point S₁ ⊕ S₂ with automorphisms 𝔾_m², since Ext¹(S₂, S₁) = 0. So the product is not
  commutative, and the order of factors matters.
- Both triple products are represented by 𝔐(3) over 𝔐 (BRI12 Lemma 4.4, for a smooth projective
  variety over ℂ; in general by the Cartesian squares of diagram (13) in the proof of JOY07A
  Theorem 4.3).

### 6.3 Joyce's ε stack functions

Let (τ, T, ≤) be a permissible weak stability condition on A in Joyce's sense (5.1), for example
Gieseker stability (5.1), and δ^α_ss(τ) the characteristic stack function of the τ-semistable locus
𝔐^α_ss(τ) of class α (JS12 Definition 3.10 with (3.4), p. 28; Theorem 3.11, p. 29; §3.1 with
Proposition 3.4, p. 26; JOY07C Definition 8.1, (112), p. 58, and Theorem 8.7, p. 63; JOY07A
Definition 5.5, p. 33, Definition 5.13, p. 37, and Theorem 5.17, p. 45).

- **ε.** ε̄^α(τ) = Σ_(n≥1) ((−1)^(n−1)/n) Σ δ^(α₁)_ss * ⋯ * δ^(α_n)_ss, summed over
  α₁ + ⋯ + α_n = α with τ(α_i) = τ(α) and all semistable loci nonempty. The sum is finite by
  permissibility.
- **Logarithm form.** In the completion of the Hall algebra along the classes of a fixed τ-value t,
  Σ_(τ(β)=t) ε̄^β(τ) = log(1 + Σ_(τ(β)=t) δ^β_ss(τ)).
- **Algebra stabilisers.** For a generator [(R, ρ)] of SF(𝔐) and r ∈ R(K) with ρ(r) = [E], ρ
  embeds Iso_R(r) in Aut(E) = End(E)^×. [(R, ρ)] has algebra stabilisers when each such image is
  the group of units A^× of a K-subalgebra A ⊆ End(E). SF_al(𝔐) ⊆ SF(𝔐) is the span of these
  generators; it is a subalgebra for the Hall product of 6.2 and is preserved by the Π^vi_n of 6.1
  (JOY07A Definition 5.5; JS12 §3.1, cited). SF^ind_al(𝔐) = {f ∈ SF_al(𝔐) : Π^vi_1(f) = f} is a
  Lie subalgebra for [f, g] = f * g − g * f (JOY07A Definition 5.13 and Theorem 5.17, cited).
  S̄F_al(𝔐, χ, ℚ) and S̄F^ind_al(𝔐, χ, ℚ) are defined in the same way inside S̄F(𝔐, χ, ℚ) of 6.1,
  and Π̄^(χ,ℚ)_𝔐 maps SF^ind_al(𝔐) to S̄F^ind_al(𝔐, χ, ℚ) as a Lie algebra morphism.
  S̄F^ind_al(𝔐, χ, ℚ) is spanned by the classes [(U × [Spec K/𝔾_m], ρ)] with algebra stabilisers
  and U quasi-projective (JS12 Proposition 3.4, cited).
- **Virtual indecomposability (cited).** ε̄^α(τ) lies in SF^ind_al(𝔐) (JS12 Theorem 3.11; JOY07C
  Theorem 8.7).

*Needs:* 5.1, 6.1, 6.2.

**Checks.**

- δ^α_ss(τ) has algebra stabilisers: at a semistable E the stabiliser is all of Aut(E) = End(E)^×.
  For A = Vect_K, δ₂ = [BGL₂ → 𝔐] lies in SF_al(𝔐) and not in SF^ind_al(𝔐), since
  Π^vi_1(δ₂) = δ₂ − ½[BT → 𝔐] by 6.1.
- If α has no decomposition α₁ + α₂ with τ(α_i) = τ(α) and nonempty semistable loci, then
  ε̄^α = δ^α_ss.
- If the only such decompositions of α = 2β are α itself and β + β, then
  ε̄^α = δ^α_ss − ½ δ^β_ss * δ^β_ss.
- For A = Vect_K and τ constant, ε̄^(2) = δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂ in K(St/𝔐). Here [BGL₂]
  has a pole of order 2 at 𝕃 = 1 and (1 − 𝕃)[BGL₂] = −1/(𝕃(𝕃 − 1)(𝕃 + 1)) has a pole of order 1,
  as virtual indecomposability requires. In SF(𝔐), where the Zariski-fibration relation of
  K(St/𝔐) is not imposed, ε̄^(2) = [BGL₂ → 𝔐] − ½[BB → 𝔐]. Π^vi_1 fixes it: by 6.1, with W
  trivial for B, Π^vi_1[BB → 𝔐] = [BB → 𝔐] − [BT → 𝔐], and the two terms ½[BT → 𝔐] cancel.
- 1 + Σ δ^β_ss = exp(Σ ε̄^β) in the completion: comparing the coefficient of α gives the defining
  sum, since a sum of classes of τ-value t has τ-value t.

### 6.4 Joyce–Song generalised DT invariants

Let X be a Calabi–Yau threefold over ℂ: a smooth projective threefold with K_X ≅ O_X and
H¹(O_X) = 0 (JS12 Definition 3.15, p. 31, with the assumption H¹(O_X) = 0 made there from §5 on).
Let O_X(1) be very ample, τ Gieseker stability, 𝔐 the stack of coherent sheaves with its open and
closed substacks 𝔐^α of class α, and χ̄ the Euler form on the numerical Grothendieck group,
antisymmetric by Serre duality (JS12 Definition 5.13 with (5.4)–(5.6), pp. 61–62; Definition 5.15
with (5.7)–(5.8), p. 62; Proposition 5.17, p. 63).

- **The Lie algebra.** L̃(X) is the ℚ-vector space with basis λ̃^α, α numerical classes, and
  bracket [λ̃^α, λ̃^β] = (−1)^(χ̄(α,β)) χ̄(α, β) λ̃^(α+β).
- **The map Π^CF.** Π^CF : S̄F^ind_al(𝔐, χ, ℚ) → CF(𝔐) sends Σ_i a_i[(U_i × [Spec ℂ/𝔾_m], ρ_i)],
  with a_i ∈ ℚ, written as in 6.3 by JS12 Proposition 3.4, to Σ_i a_i CF^na(ρ_i)(1_(U_i)), with
  CF^na the naive pushforward of 0.1. It is well defined (JS12 Definition 5.13, cited).
- **The map Ψ̃.** Ψ̃ : SF^ind_al(𝔐) → L̃(X) is
  Ψ̃(f) = Σ_α χ^na(𝔐^α, (Π^CF∘Π̄^(χ,ℚ)_𝔐(f)·ν_𝔐)|_(𝔐^α)) λ̃^α, with Π̄^(χ,ℚ)_𝔐 of 6.1 and the
  Behrend function ν_𝔐 of 1.1 (JS12 (5.6)). That Ψ̃ is a Lie algebra morphism is JS12 Theorem 5.14, cited.
- **Invariants.** DT̄^α(τ) is defined by Ψ̃(ε̄^α(τ)) = −DT̄^α(τ)λ̃^α, equivalently
  DT̄^α(τ) = −χ^na(𝔐^α_ss, Π^CF∘Π̄^(χ,ℚ)_𝔐(ε̄^α(τ))·ν_𝔐) (JS12 (5.7)–(5.8)).

*Needs:* 0.1, 1.1, 5.1, 6.1, 6.3; GrothendieckEulerForms §5.4 (Ext-Euler values), §7.2 (numerical
Grothendieck groups); ComplexComparisonPartII §C3.2c (the stack of coherent sheaves).

**Checks.**

- The bracket is antisymmetric, since χ̄ is antisymmetric and (−1)^(χ̄(β,α)) = (−1)^(χ̄(α,β)). The
  Jacobi identity holds: the three cyclic sign factors agree mod 2, and with a = χ̄(α, β),
  b = χ̄(β, γ), c = χ̄(γ, α) the remaining sum is a(b − c) + b(c − a) + c(a − b) = 0.
- If every semistable sheaf of class α is stable and 𝔐^α_ss ≅ M^α × B𝔾_m, then ε̄^α = δ^α_ss,
  already of the form [(M^α × [Spec ℂ/𝔾_m], ρ)], so Π^CF∘Π̄^(χ,ℚ)_𝔐(ε̄^α) is 1 on 𝔐^α_ss and 0
  elsewhere. With ν_𝔐 = −ν_M by 1.1, DT̄^α(τ) = −χ(M^α, −ν_M) = χ(M^α, ν_M), the Behrend-weighted
  Euler characteristic (JS12 Proposition 5.17).
- For α the class of a skyscraper, the semistable sheaves are the O_x, M^α = X and ν_X ≡ −1. So
  DT̄^α(τ) = −χ(X).

### Examples

- In the Hall algebra of Vect_K, δ₁ * δ₁ = (1 + 𝕃)δ₂ and ε̄^(2) = ½(1 − 𝕃)δ₂ in K(St/𝔐).
- On a Calabi–Yau threefold, the point class has DT̄ = −χ(X).

### Dependencies

Layer 6 depends on Layers 0, 1, 4 and 5, MotivesAndAlgebraicCycles, SchemeAndStackFoundations,
ReductiveGroups, GroupSchemesOverABase,
ComplexComparisonPartII and GrothendieckEulerForms.

## Layer 7: Cohomological and categorical Hall algebras

### 7.1 Cohomological Hall algebras of quivers and quivers with potential

Let Q be a finite quiver, with representations over ℂ, 𝔐_γ = [Rep_γ(Q)/G_γ] for γ ∈ ℕ^(Q₀), and
𝔐_(γ₁,γ₂) the stack of filtered representations of 4.2, with relations I = 0 (KS11 §2.1, p. 8; §2.2
with Definition 1, pp. 9–10; §2.5, p. 13; §2.6, pp. 15–16; §2.7, pp. 17–18; §7.6, p. 101; DM20 (9),
p. 8, §2.2, pp. 20–23, (48) and (49), pp. 30–31, §5.1 with Definition 5.2, pp. 43–46, and §5.2,
pp. 47–48; BBDJS15 Theorem 2.11 (iii) with (2.5), p. 11).

- **Underlying space.** H = ⊕_γ H_γ with H_γ = H^*(𝔐_γ; ℚ), the cohomology of 4.5, which is the
  G_γ-equivariant cohomology of Rep_γ(Q).
- **Product.** m_(γ₁,γ₂) = p_*∘q^*∘(Künneth), where q^* is pullback along the smooth q and p_* is
  the proper pushforward along p. The stacks are smooth, and p_* is Borel–Moore pushforward (4.5)
  under Poincaré duality. It has degree −2 times the relative dimension χ_Q(γ₁, γ₂) of p, so m
  shifts cohomological degree by −2χ_Q(γ₁, γ₂).
- **Unit and associativity.** The unit is 1 ∈ H⁰(𝔐₀) = H⁰(pt). Associativity is KS11 Theorem 1,
  cited.
- **Critical CoHA.** For a potential W, P^W_γ is the perverse sheaf on 𝔐_γ (3.4) whose value at a
  smooth t : T → 𝔐_γ is the extension by zero to T of PV_(T, Tr(W_γ)∘t) of 3.2. Its gluing
  isomorphisms are those of BBDJS15 Theorem 2.11 (iii), (2.5): for φ : T → U smooth of relative
  dimension d over 𝔐_γ and g = Tr(W_γ)∘u, φ^*[d] commutes with pφ, and Crit(g∘φ) = φ⁻¹(Crit g).
  H^W_γ = ⊕_n H^n(𝔐_γ, P^W_γ) is the cohomology of 4.5, which is DM20's construction of §2.2 for 𝔐_γ
  → pt; DM20 (9) is its relative version over M_γ. DM20 works with monodromic mixed Hodge modules,
  whose underlying perverse sheaves are meant here. PV sums the vanishing cycles over all critical
  values. DM20 and KS11 §7.6 (p. 101) assume that 0 is the only critical value, DM20 as its
  Assumption 2.14 (p. 19): Crit(Tr(W_γ)) ⊆ Tr(W_γ)⁻¹(0) for every γ, which holds when W lies in the
  two-sided ideal generated by its cyclic derivatives (DM20 p. 33). Under it PV_(T, Tr(W_γ)∘t) =
  pφ_(Tr(W_γ)∘t)(ℚ_T[dim T]), since Crit(Tr(W_γ)∘t) = t⁻¹(Crit Tr(W_γ)); without it DM20 p. 19 sums
  over the values, as PV does. KS11 §7.6 and DM20 §5.2 use instead the dual of the compactly
  supported cohomology of a substack cut out by a support condition, a variant not stated here. The
  product is the correspondence of the Product bullet composed with the Thom–Sebastiani isomorphism
  of 3.2 (KS11 §7.6; DM20 §5.2, cited construction).
- **Relative CoHA.** Let ζ be a stability condition (4.2), not necessarily μ-generic, and μ ∈ ℝ. Let
  𝔐^(ζ-ss)_μ and M^(ζ-ss)_μ be the disjoint unions over d = 0 and the d of slope μ, with JH of 4.2
  and the direct sum ⊕ : M^(ζ-ss)_μ × M^(ζ-ss)_μ → M^(ζ-ss)_μ, a finite morphism (DM20 p. 30). For F
  = ⊕_d F_d and G = ⊕_d G_d with F_d and G_d complexes on M^(ζ-ss)_d, set F ⊠^tw_⊕ G = ⊕_(d′,d″)
  ⊕_*(F_(d′) ⊠ G_(d″))[−⟨d″, d′⟩], with ⟨d, e⟩ = χ_Q(d, e) − χ_Q(e, d) and the associator of DM20
  (49). For μ-generic ζ all the shifts vanish. With P^W_d restricted to the open substack
  𝔐^(ζ-ss)_d, ℋ(JH_*P^W) = ⊕_d ℋ(JH_*P^W_d) of 4.5 is an algebra object for ⊠^tw_⊕ (DM20 (48),
  p. 30, and §5.1 with Definition 5.2, cited construction).

*Needs:* 3.2, 3.4, 4.2, 4.5; QuiverRepresentations §4.1 (Ext and Euler forms);
GrothendieckEulerForms §5.8 (comparison with the Ringel form, for acyclic Q); AlgebraicTopology
Layer 6 (cap products and Poincaré duality); SchemeAndStackFoundations §1.33 (good moduli spaces,
for the relative CoHA).

**Checks.**

- 1 ∈ H⁰(𝔐₀) is a two-sided unit, since 𝔐_(0,γ) = 𝔐_(γ,0) = 𝔐_γ with p and q the identity.
- For Q with one vertex and no arrows, H_n = ℚ[x₁, …, x_n]^(S_n) and χ_Q(m, n) = mn. For
  1 ∈ H⁰(𝔐₁), the product 1·1 lies in H^(−2)(BGL₂) = 0, so 1·1 = 0.
- The product of H_(γ₁, k₁) and H_(γ₂, k₂), with H_(γ,k) = H^(k − χ_Q(γ,γ))(𝔐_γ), lands in
  H_(γ₁+γ₂, k) with k = k₁ + k₂ + χ_Q(γ₂, γ₁) − χ_Q(γ₁, γ₂). So the regrading removes the shift
  exactly when χ_Q is symmetric (KS11 §2.6). For Q = (1 → 2) and γ_i = e_i, a residual shift of +1
  remains, which is why KS11 §2.7 twists the grading.
- For the Jordan quiver, χ_Q ≡ 0 and the product preserves degree.
- For W = 0, P^0_γ(T, t) = ℚ_T[dim T] by the first Check of 3.2, so P^0_γ = ℚ[dim 𝔐_γ] with dim 𝔐_γ
  = −χ_Q(γ, γ). By the Check of 4.5 on smooth quotients, H^n(𝔐_γ, P^0_γ) = H^(n − χ_Q(γ,γ))(𝔐_γ) =
  H_(γ,n): the critical CoHA for W = 0 is H with the regrading above.
- For the Jordan quiver, W = 0, degenerate ζ and d = 1, 𝔐_1 = 𝔸¹ × B𝔾_m has dimension 0, P^0_1 = ℚ
  and JH is the projection to M_1 = 𝔸¹. By the last Check of 4.5, ℋ(JH_*P^0_1) = ⊕_(j≥0)
  ℚ_(𝔸¹)[1][−2j − 1], with lowest perverse cohomology sheaf ℋ¹ = ℚ_(𝔸¹)[1].

### 7.2 The categorical Hall product

Let Q be a finite quiver, and W a potential on Q with Crit(Tr(W_d)) ⊆ Tr(W_d)⁻¹(0) on Rep_d(Q) for
every d, as when W lies in the two-sided ideal generated by its cyclic derivatives (PAD23 §1.13,
p. 12; §2.1, p. 13, where this is assumed throughout; §2.8, p. 17; §2.10, p. 20; §§2.12–2.13 with
Theorem 2.13, pp. 24–25; §3.1 with Definition 3.1, pp. 28–29; PT24C3 (1.6), p. 3; DM20 p. 33).

- **Derived categories of the quotient stacks.** Let 𝔛 = [X/G] be the quotient of an affine ℂ-scheme
  X of finite type by an affine algebraic group G, such as 𝔐_d, 𝔐_(d,e) = [Rep_(d,e)/G_(d,e)] of 4.2
  and their zero fibres below. D^b(𝔛) is the full subcategory of Mathlib's `DerivedCategory` of the
  abelian category of quasi-coherent modules on 𝔛 (SchemeAndStackFoundations §1.22) on the bounded
  complexes whose cohomology objects are coherent, that is, correspond under the presentation
  equivalence of §1.22 to G-equivariant O(X)-modules that are finitely generated. As X is affine,
  the bounded-below derived category of that abelian category is the bounded-below part of the
  quasi-coherent derived category of the stack 𝔛 (QuasicoherentSheavesOnPrestacks §7.4 (b) and (d)).
  Perf(𝔛) ⊆ D^b(𝔛) is the full subcategory of complexes whose pullback to X is perfect.
- **Without potential.** The categorical Hall product D^b(𝔐_d) ⊗ D^b(𝔐_e) → D^b(𝔐_(d+e)) is F ⊠ G ↦
  Rp_*q^*(F ⊠ G), with ⊠ the external tensor product over ℂ, which is exact in each variable. q is
  smooth, so its pullback (§1.22) is exact and preserves coherence. Rp_* is the right derived
  functor, on bounded-below complexes, of the quasi-coherent pushforward along p (§1.22); injective
  resolutions exist by the next item, and by that item Rp_* maps D^b(𝔐_(d,e)) into D^b(𝔐_(d+e)).
- **Proper pushforward.** A point of 𝔐_(d,e) over T is a G_(d,e)-torsor with an equivariant map to
  Rep_(d,e) (SchemeAndStackFoundations §1.21). So the base change of p along the atlas
  Rep_(d+e) → 𝔐_(d+e), a G_(d+e)-torsor, is p̃ : Y_(d,e) = G_(d+e) ×^(G_(d,e)) Rep_(d,e) →
  Rep_(d+e), [g, x] ↦ g·x, and 𝔐_(d,e) = [Y_(d,e)/G_(d+e)]. p̃ is the projection of a closed
  subscheme of (G_(d+e)/G_(d,e)) × Rep_(d+e), so it is projective, with fibres of dimension at most
  dim(G_(d+e)/G_(d,e)) = Σ_i d_i e_i. For K bounded below, the pullback of Rp_*K to Rep_(d+e) is
  Rp̃_* (SchemeAndStackFoundations §2.18) of the pullback of K to Y_(d,e). Indeed, pullback to the
  atlas forgets the G_(d+e)-equivariance; it is exact, with exact right adjoint the coinduction F ↦
  a_*pr^*F along the action and projection maps a, pr : G_(d+e) × Y_(d,e) → Y_(d,e). So coinduced
  modules of injectives are injective, every equivariant module embeds in the coinduced module of an
  injective quasi-coherent module J, and every equivariant injective is a direct summand of such a
  coinduced module. Such a J is a direct summand of a finite sum of pushforwards, from affine opens
  of the Noetherian Y_(d,e), of sheaves of injective modules, which are flasque (Tau Ceti
  `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective`), so J is p̃_*-acyclic. Its coinduced
  module is p̃_*-acyclic too: a is affine and p̃∘a = a′∘(id × p̃), with a′ the action on Rep_(d+e),
  also affine, so its higher direct images are those of pr^*J along id × p̃, pushed forward by a′,
  and these vanish by flat base change along the projection G_(d+e) × Rep_(d+e) → Rep_(d+e)
  (SchemeAndStackFoundations §2.6). So an injective resolution of K pulls back to a p̃_*-acyclic
  resolution, and pushforward along p commutes with pullback to the atlas (SchemeAndStackFoundations
  §1.22a, *QCoh.flatBaseChange*). Hence Rp_* maps D^b(𝔐_(d,e)) into D^b(𝔐_(d+e)), since coherence
  and boundedness are read on the atlases, and R^j p̃_* of a coherent module is coherent (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper`) and vanishes
  for j > Σ_i d_i e_i (SchemeAndStackFoundations §2.6). The same holds for the base change of p to
  the zero fibres below, whose atlas map is the restriction of p̃ over the zero fibre of
  Tr(W_(d+e)). PAD23 (§1.13, §2.8 and Definition 3.1) uses this pushforward on quotient stacks
  without proof.
- **With potential.** Let 𝔐⁰_d ⊆ 𝔐_d be the classical zero fibre of Tr(W_d), the quotient of the
  zero fibre of Tr(W_d) on Rep_d, and D_sg(𝔐⁰_d) = D^b(𝔐⁰_d)/Perf(𝔐⁰_d) its singularity category, a
  Verdier quotient. The product precomposes the same correspondence on the zero fibres, whose
  pullback and proper pushforward descend to singularity categories (PAD23 §2.13), with the
  Thom–Sebastiani equivalence for D_sg (PAD23 Theorem 2.13, cited).
- **Grading.** The central 𝔾_m of G_d acts trivially on Rep_d, so objects of D^b(𝔐_d) split by
  central weight.

*Needs:* 4.2; SchemeAndStackFoundations §1.21 (quotient stacks and their points), §1.22
(quasi-coherent modules on stacks, pullback, pushforward and the presentation equivalence), §1.22a
(flat base change of pushforward), §2.6
(flat base change and the fibre-dimension bound for higher direct images), §2.18 (derived categories
and total direct images of schemes); QuasicoherentSheavesOnPrestacks §7.4 (bounded-below derived
categories of classical quotient stacks); Mathlib `DerivedCategory`; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper`,
`TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective`;
EnhancedDerivedSheaves E5:presentability.3 (Verdier quotients); StablePeriodicCurved §2.4
(singularity categories), Layer 7 (matrix factorisations).

**Checks.**

- For Q with one vertex and no arrows, O_(BGL_d) * O_(BGL_e) = Rp_*O_(BP), with P the parabolic.
  Here Y_(d,e) = Gr(d, d + e) and p̃ is its map to a point, so the pullback of the product to the
  point is RΓ(Gr(d, d + e), O) = ℂ in degree 0, with trivial action: the product is O_(BGL_(d+e)).
- For one vertex and d = e = 1, 𝔐_(1,1) = BB with B ⊂ GL₂ upper triangular, and p̃ : GL₂/B = ℙ¹ →
  pt. Let L_a be the line on which 𝔾_m acts with weight a. The B-module q^*(L_1 ⊠ L_(−1)) is
  (𝔤𝔩₂/𝔟)^∨, on which diag(t₁, t₂) acts by t₁t₂⁻¹, and its induced bundle on ℙ¹ is the cotangent
  bundle O(−2). So the pullback of L_1 * L_(−1) to the point is RΓ(ℙ¹, O(−2)) = ℂ[−1], on which GL₂
  acts trivially, and L_1 * L_(−1) = O_(BGL₂)[−1]. The underived pushforward gives 0, so the derived
  pushforward is needed.
- The central 𝔾_m of G_(d+e) restricts to the diagonal of the central tori of G_d × G_e on the
  Levi of P and acts trivially on the flag variety. So the product of objects of central weights a
  and b has central weight a + b.
- For W = 0, 𝔐⁰_d = 𝔐_d is smooth, D_sg = 0, and the product with potential is zero.
- The hypothesis on W is needed for the Thom–Sebastiani equivalence. For the Jordan quiver with
  W = x³/3 − x, the critical values of Tr(W_1) = x³/3 − x are ∓2/3 at x = ±1, and its zero fibre is
  the three reduced points 0 and ±√3, so D_sg(𝔐⁰_1) = 0. But W(x) + W(y) on Rep_1 × Rep_1 vanishes
  at its critical points (1, −1) and (−1, 1), which are nodes of its zero fibre, so the singularity
  category of that zero fibre is not zero.

### Examples

- The CoHA of the quiver with one vertex and no arrows is generated by H(B𝔾_m) and has 1·1 = 0.
- The categorical product of structure sheaves of BGL_d and BGL_e is the structure sheaf of
  BGL_(d+e).

### Dependencies

Layer 7 depends on Layers 3 and 4, QuiverRepresentations,
GrothendieckEulerForms, AlgebraicTopology, SchemeAndStackFoundations,
QuasicoherentSheavesOnPrestacks, EnhancedDerivedSheaves, StablePeriodicCurved, Mathlib and Tau Ceti.

## Layer 8: BPS sheaves

### 8.1 Lie algebra objects in perverse sheaves on a monoid

Let (M, ⊕) be a commutative monoid in complex schemes whose components are separated of finite type,
with ⊕ finite. Let 𝕄 be a commutative monoid that injects into its group completion, a lattice, such
that the addition 𝕄 × 𝕄 → 𝕄 has finite fibres; cl : π₀(M) → 𝕄 a monoid homomorphism with finite
fibres; and (−, −) a symmetric bilinear form 𝕄 × 𝕄 → ℤ. For m ∈ 𝕄, M_m ⊆ M is the union of the
components in cl⁻¹(m), a separated scheme of finite type (DHSMB §1.1.2, p. 3; §3.1.1, p. 14; §3.2,
p. 14; §3.5.1, pp. 16–17; §3.5.2 with Proposition 3.5 and Definition 3.6, pp. 17–18).

- **Tensor structure.** F ⊡ G = ⊕_*(F ⊠ G) makes Perv(M) symmetric monoidal, with symmetry T, by
  t-exactness of the finite map ⊕.
- **Free algebra and free Lie algebra.** Let G be a perverse sheaf on M that vanishes on M_0.
  Free_⊡-Alg(G) = ⊕_(r≥0) ⊕_*(G^⊠r), with the concatenation product. Over each component of M only
  finitely many summands are nonzero, since every class in 𝕄 has finitely many decompositions into
  nonzero classes (Checks), so Free_⊡-Alg(G) is a perverse sheaf. Its commutator m − m∘T is a Lie
  bracket. Free_⊡-Lie(G) is the Lie subobject generated by G.
- **Roots.** For a commutative monoid N with a symmetric bilinear form (−, −), the primitive
  positive roots Σ_N are the nonzero m ∈ N with 2 − (m, m) ≥ 0 and 2 − (m, m) > Σ_j (2 − (m_j, m_j))
  for every decomposition m = m_1 + ⋯ + m_s with s ≥ 2 and all m_j ≠ 0. The simple positive roots
  are Φ⁺_N = Σ_N ∪ {l·m : l ≥ 1, m ∈ Σ_N, (m, m) = 0}. A root m ∈ Φ⁺_N is real when (m, m) = 2 and
  isotropic when (m, m) = 0 (DHSMB §3.1.1). Write Σ and Φ⁺ for N = 𝕄.
- **Cartan matrix.** a_(m,n) = (m, n) for m, n ∈ Φ⁺. Assume that a_(m,m) ∈ {2, 0, −2, −4, …} for
  every m ∈ Φ⁺, and a_(m,n) ≤ 0 whenever m ≠ n and a_(m,m) = 2 (DHSMB §3.5.1).
- **Half Kac–Moody objects.** Assume moreover that M_m is a point for every real m ∈ Φ⁺. Let G_m be
  a perverse sheaf on M_m for m ∈ Φ⁺, with G_m = ℚ for real m, and G = ⊕_(m∈Φ⁺) G_m, which vanishes
  on M_0. For subobjects F and H of Free_⊡-Lie(G), ad(F)(H) is the image of F ⊡ H under the bracket,
  and ad(F)^k(H) its k-fold iterate. The Serre relations are R_(m,n) = ad(G_m)(G_n) when a_(m,n) =
  0, R_(m,n) = ad(G_m)^(1 − a_(m,n))(G_n) when m ≠ n and a_(m,m) = 2, and R_(m,n) = 0 otherwise; the
  first two agree when both apply. With I the Lie ideal of Free_⊡-Lie(G) generated by all R_(m,n),
  n⁺_(M,G) = Free_⊡-Lie(G)/I. It is also the Lie subobject generated by G in the quotient of
  Free_⊡-Alg(G) by the two-sided ideal generated by all R_(m,n) (DHSMB §3.5.2, Proposition 3.5 and
  Definition 3.6, cited).

*Needs:* MixedHodgeModulesAndIrregularHodgeTheory §1.2 (external products and finite pushforward),
§1.3 (perverse sheaves); Mathlib `FreeLieAlgebra` (agreement Check).

**Checks.**

- For M = 𝕄 = ℕ, a point in each degree, and cl = id, Perv(M) is ℕ-graded vector spaces with the
  plain swap. For V concentrated in degree 1, Free_⊡-Lie(V) is the free Lie algebra on V of Mathlib
  `FreeLieAlgebra`, graded by word length.
- Its degree-2 part is the image of v⊗w − w⊗v, the anti-invariants Λ²V, of dimension
  n(n − 1)/2 for dim V = n.
- Every class m ∈ 𝕄 has finitely many decompositions into nonzero classes. The partial sums of a
  decomposition lie in the finite set of a with a + b = m for some b. Two equal partial sums would
  give a sum of nonzero classes equal to 0, hence a nonzero a ∈ 𝕄 with −a ∈ 𝕄, and then the pairs
  (ka, −ka), k ≥ 1, would be infinitely many points of the fibre of the addition over 0.
- The vanishing on M_0 is needed. For M = ℕ and G = ℚ in degree 0, every ⊕_*(G^⊠r) is ℚ in degree 0,
  and Free_⊡-Alg(G) has infinite rank there.
- If m, n ∈ Φ⁺ have a_(m,n) = 0, then [G_m, G_n] = 0 in n⁺, since R_(m,n) = ad(G_m)(G_n) lies in I.
- For M = 𝕄 = ℕ² (points) with (a, b) = 2a₁b₁ − a₁b₂ − a₂b₁ + 2a₂b₂, the Cartan form of A₂, (m, m) =
  2(m₁² − m₁m₂ + m₂²) equals 2 exactly at e₁, e₂ and e₁ + e₂ and is ≥ 6 at every other nonzero m.
  The decomposition e₁ + e₂ fails 2 − 2 > 0 + 0, so Σ = Φ⁺ = {e₁, e₂}, both real, with a_(e₁,e₂) =
  −1. For G_(e₁) = G_(e₂) = ℚ the Serre relations are ad(G_(e₁))²(G_(e₂)) and ad(G_(e₂))²(G_(e₁)),
  and n⁺ is the positive part of 𝔰𝔩₃: ℚ in the classes e₁, e₂, e₁ + e₂ and 0 elsewhere.
- For M = 𝕄 = ℕ (points) with (m, n) = −2mn, every m ≥ 1 is a primitive positive root: for m = m_1 +
  ⋯ + m_s with s ≥ 2 the two sides of the inequality differ by 2 − 2s + 4Σ_(i<j) m_i m_j, which is
  at least 2(s − 1)², hence positive. So Φ⁺ = Σ, every a_(m,n) < 0, there are no Serre relations,
  and n⁺ = Free_⊡-Lie(G). For the zero form instead, Σ = {1}, since m = 1 + (m − 1) gives 2 ≯ 4, so
  Φ⁺ = ℕ_(≥1) is isotropic, every a_(m,n) = 0, and n⁺ = G with zero bracket.

### 8.2 BPS sheaves

The BPS sheaf is stated for quivers with potential, for 2-Calabi–Yau categories, among them the
totally negative ones, and for K3 surfaces (DM20 Theorem A, pp. 5–6, Definition 3.1, p. 27, and
§4.2, p. 37; DHSMB §1.2, pp. 4–5, §§4.1–4.3 with Assumptions 1–5, pp. 20–21, §5.2 with Propositions
5.3–5.4, pp. 25–26, Assumption 7, p. 26, §6.4.3, p. 30, and Definition 7.15, p. 37; DHSM §1.2.5,
p. 8, and §6, p. 26; PTK3 §8.2.1, p. 58).

- **Quivers with potential.** For (Q, W) over ℂ, a slope μ, a μ-generic stability condition ζ and d
  of slope μ (4.2; DM20 Definition 3.1), BPS^ζ_(W,d) = ⊕_(c∈ℂ) pφ_(Tr(W)^ζ_d − c) IC(M^(ζ-ss)_d)
  on the good moduli space M^(ζ-ss)_d of 4.2, with Tr(W)^ζ_d the descended potential of 4.2, when
  M^(ζ-ss)_d has a ζ-stable point, and 0 otherwise. Only finitely many summands are nonzero,
  M^(ζ-ss)_d being of finite type, and the sum runs over all values as PV of 3.2 does, from which
  7.1 builds the critical CoHA. DM20 writes pφ_(Tr(W)^ζ_d) alone, under its Assumption 2.14
  (p. 19): Crit(Tr(W_d)) ⊆ Tr(W_d)⁻¹(0) for every d, which holds when W lies in the two-sided ideal
  generated by its cyclic derivatives (DM20 p. 33). It drops the assumption by summing over the
  values, as here (DM20 p. 19).
- **2-Calabi–Yau categories.** Let A be a finite-length abelian category of objects of a ℂ-linear dg
  category C, with stack of objects 𝔐_A an open substack of that of 4.1, satisfying DHSMB's
  Assumptions 1–5 and 7: the map from the stack of short exact sequences to 𝔐_A taking the middle
  term is proper and representable; 𝔐_A has the resolution property and the shifted RHom complex is
  a three-term complex of vector bundles on each product of components; 𝔐_A has a good moduli space
  JH : 𝔐_A → M_A that is a separated scheme with components of finite type; the induced direct sum ⊕
  on M_A is finite; the dg subcategory on any collection of simple objects carries a right
  2-Calabi–Yau structure; and the Hall product on JH_* of the virtual dualising complex is
  associative. Fix a surjection cl : π₀(M_A) → K(A) with finite fibres onto a monoid K(A) with the
  properties of 𝕄 in 8.1, through which the Euler form (−, −) of C descends, and assume that the
  Cartan matrix of K(A) satisfies the conditions of 8.1. Σ_A and Φ⁺_A are the roots of 8.1 for
  π₀(M_A) with the Euler form, and Σ_A is the set of components containing a simple object (DHSMB
  Proposition 5.3 (1), cited). Assume also that cl maps Σ_A into Φ⁺_(K(A)), as it does when cl is
  injective. Then cl maps Φ⁺_A into Φ⁺_(K(A)), every component over a class in Σ_(K(A)) lies in
  Σ_A, and over a real m ∈ Φ⁺_(K(A)) lies a single component, a point, as 8.1 requires (Checks).
- **Generators.** For a component a ∈ Φ⁺_A, G_(A,a) = IC(M_(A,a)) when a ∈ Σ_A, and G_(A,a) =
  (u_a)_*IC(M_(A,a′)) when a = l·a′ with a′ ∈ Σ_A isotropic and l ≥ 2, where u_a : M_(A,a′) →
  M_(A,a), x ↦ x^(⊕l), is a closed immersion and the decomposition a = l·a′ is unique. For real a,
  M_(A,a) is a point and G_(A,a) = ℚ. For m ∈ K(A), G_(A,m) is the sum of the G_(A,a) over the
  a ∈ Φ⁺_A with cl(a) = m, and G_A = ⊕_(m∈Φ⁺_(K(A))) G_(A,m) (DHSMB §6.4.3, with Proposition 5.4,
  cited). The intersection complex of a disjoint union of components is the sum of theirs. When cl
  is injective, G_(A,m) = IC(M_(A,m)) for m not isotropic and G_(A,m) = (u_m)_*IC(M_(A,m′)) for
  m = l·m′ with m′ ∈ Σ_(K(A)) isotropic, the form DHSMB §1.2 gives; for other cl that form misses
  the components a ∈ Σ_A with cl(a) = l·m′, l ≥ 2 and m′ isotropic (Checks).
- **BPS Lie algebra sheaf.** BPS_(A,Lie) = n⁺_(M_A, G_A), the half Kac–Moody object of 8.1 for M_A,
  𝕄 = K(A) and the Euler form (DHSMB Definition 7.15). A is totally negative when (E, F) < 0 for all
  nonzero objects E and F (DHSM §6). Then every a_(m,n) is negative, so Φ⁺_(K(A)) = Σ_(K(A)) has no
  real or isotropic roots, there are no Serre relations, and BPS_(A,Lie) = Free_⊡-Lie(⊕_(m∈Σ_(K(A)))
  IC(M_(A,m))). By the assumption on cl, Σ_A = cl⁻¹(Σ_(K(A))), so these generators are the
  IC(M_(A,a)), a ∈ Σ_A, of DHSM §1.2.5.
- **K3 surfaces.** For S a K3 surface, v = dv₀ with v₀ primitive and ⟨v₀, v₀⟩ = 2g − 2 ≥ 2, and σ a
  generic Gieseker stability condition, the BPS sheaves BPS(ev₀) on M^σ(ev₀) are the degree-e
  parts of Free_⊡-Lie(⊕_(e≥1) IC(M^σ(ev₀))) (PTK3 §8.2.1).
- **BPS cohomology.** BPS cohomology is the hypercohomology of the BPS sheaf.

*Needs:* 3.2, 4.1, 4.2, 5.3, 5.4, 7.1 (the perverse sheaf P^W, for the Checks), 8.1;
MixedHodgeModulesAndIrregularHodgeTheory §1.3 (intersection complexes); SchemeAndStackFoundations
§1.33 (good moduli spaces).

**Checks.**

- For the Jordan quiver with W = 0 and d = 1, M_1 = 𝔸¹, a nonzero constant has no vanishing
  cycles, and pφ of the zero function is the identity, so BPS_1 = ℚ_(𝔸¹)[1].
- The sum over values is needed. For the Jordan quiver with W = x³/3 − x and d = 1 (every ζ is
  μ-generic, as χ_Q ≡ 0), M_1 = 𝔸¹ and Tr(W)_1 = x³/3 − x has the Morse critical points ±1 with
  values ∓2/3, so BPS_(W,1) = ℚ_(1) ⊕ ℚ_(−1), of rank 2, which is P^W_1 of 7.1 on the atlas 𝔸¹. The
  zero fibre alone would give pφ_(x³/3−x)(ℚ_(𝔸¹)[1]), supported on {±1} ∩ {0, ±√3} = ∅, hence 0.
  DM20's assumption excludes this W: W(1) = −2/3, while the ideal (x² − 1) generated by its cyclic
  derivative vanishes at 1. For W = x³/3 = (x/3)·x², which lies in its ideal (x²), only c = 0
  contributes, and BPS_(W,1) is supported at 0 with a stalk of rank 2, as in the Check on x³ in 3.2.
- For the quiver with one vertex and no arrows and W = 0, BPS_1 = ℚ_pt and BPS_d = 0 for d ≥ 2,
  since no representation of dimension ≥ 2 is stable.
- For A the finite-dimensional ℂ[x, y]-modules, K(A) = ℕ by length and M_(A,l) = Sym^l(𝔸²), the
  semisimple modules of length l. The Euler form vanishes, since χ(O_p, O_p) = 1 − 2 + 1 by the
  Koszul resolution and χ(O_p, O_q) = 0 for p ≠ q. By the zero-form Check of 8.1, Σ_(K(A)) = {1} and
  Φ⁺_(K(A)) = ℕ_(≥1) is isotropic, G_(A,l) = (u_l)_*ℚ_(𝔸²)[2] with u_l the small diagonal 𝔸² →
  Sym^l(𝔸²), and BPS_(A,Lie) = ⊕_(l≥1) (u_l)_*ℚ_(𝔸²)[2] with zero bracket.
- The generators are read on components. Let Q have two vertices, a loop at each and no other
  arrows, so that A = Rep(Π_Q) is the finite-length modules over ℂ[x, y] × ℂ[x, y], with
  π₀(M_A) = ℕ², M_(A,(i,j)) = Sym^i(𝔸²) × Sym^j(𝔸²) and vanishing Euler form, as in the previous
  Check. Take K(A) = ℕ and cl(i, j) = i + 2j, surjective with finite fibres. Then
  Σ_A = {(1, 0), (0, 1)} and cl⁻¹(2) = {(2, 0), (0, 1)}, so G_(A,2) = G_(A,(2,0)) ⊕ G_(A,(0,1)):
  the pushforward of ℚ_(𝔸²)[2] along the small diagonal of Sym²(𝔸²), plus ℚ_(𝔸²)[2] on
  M_(A,(0,1)) = 𝔸². The form of DHSMB §1.2 gives (u_2)_*IC(M_(A,1)) with M_(A,1) = M_(A,(1,0)),
  the first summand only, and puts no generator on the component (0, 1), although the BPS algebra
  sheaf contains IC(M_(A,(0,1))) = ℚ_(𝔸²)[2] there (DHSMB Lemma 6.5, p. 28). This cl maps
  Σ_A onto {1, 2} ⊆ Φ⁺_(K(A)) = ℕ_(≥1).
- What the assumption on cl gives. A nonzero component a contains a nonzero semisimple object, so
  a is a sum of classes of simple objects, each in Σ_A; their images are nonzero, and so is their
  sum by the finiteness Check of 8.1: cl(a) ≠ 0. For m ∈ Σ_(K(A)) and cl(a) = m, 2 − (a, a) =
  2 − (m, m), and a decomposition of a maps to one of m into nonzero classes, so a ∈ Σ_A. For
  isotropic a′ ∈ Σ_A, cl(a′) = l′m′ with m′ ∈ Σ_(K(A)) isotropic, so cl(l·a′) ∈ Φ⁺_(K(A)). A real
  m lies in Σ_(K(A)), so two components a ≠ b over it would both lie in Σ_A and hold non-isomorphic
  simple objects, with (a, b) = −dim Ext¹ ≤ 0 (DHSMB Lemma 5.2), against (a, b) = (m, m) = 2; the
  one component is a point (DHSMB Proposition 5.4 (1)).
- The assumption on cl is needed. Let Q have vertices 1, 2, 3, with two loops at 1, two at 2 and
  four at 3, one arrow between 1 and 2, three between 1 and 3 and three between 2 and 3, and
  A = Rep(Π_Q). Then π₀(M_A) = ℕ³ and the Euler form is the symmetrised Euler form of Q:
  (e₁, e₁) = (e₂, e₂) = −2, (e₃, e₃) = −6, (e₁, e₂) = −1 and (e₁, e₃) = (e₂, e₃) = −3, all negative,
  so A is totally negative. As e₃ − e₁ − e₂ pairs to 0 with each e_i, the form descends along
  cl(i, j, k) = (i + k, j + k), surjective with finite fibres, to K(A) = ℕ² with basis f₁, f₂ and
  (f₁, f₁) = (f₂, f₂) = −2, (f₁, f₂) = −1. There (m, m) = −2(m₁² + m₁m₂ + m₂²) is even and negative
  for m ≠ 0, so the Cartan conditions hold. But e₃ ∈ Σ_A, as it has no decomposition and
  2 − (e₃, e₃) = 8, while cl(e₃) = f₁ + f₂ fails 8 > 4 + 4 and is not in Φ⁺_(K(A)). Without the
  assumption G_A would vanish on M_(A,e₃) = 𝔸⁸, which carries the generator
  IC(M_(A,e₃)) = ℚ_(𝔸⁸)[8] of DHSM §1.2.5.
- On a K3 surface, BPS(v₀) = IC(M^σ(v₀)), with hypercohomology IH^*(M^σ(v₀)).
- BPS(2v₀) = IC(M^σ(2v₀)) ⊕ (⊕_*(IC(M^σ(v₀)) ⊠ IC(M^σ(v₀))))^anti, the anti-invariant part under
  the symmetry T, by the degree-2 computation of 8.1.

### Examples

- For a K3 surface, BPS(v₀) is the intersection complex of the moduli space, and BPS(2v₀) adds the
  anti-invariant part of the square of BPS(v₀).

### Dependencies

Layer 8 depends on Layers 3, 4 and 5, on Layer 7 for a Check of 8.2,
MixedHodgeModulesAndIrregularHodgeTheory, SchemeAndStackFoundations and Mathlib.

## Layer 9: Vertex algebras

### 9.1 Graded vertex algebras

Let V_* = ⊕_(a∈ℤ) V_a be a ℤ-graded vector space over a field of characteristic 0, with z of degree
−2 (JOY21 Definition 4.1, p. 68; BLM24 Definition 3.1, p. 31, and Theorem 4.3, p. 44).

- **Data.** A vacuum 1 ∈ V₀; a translation D : V_* → V_(*+2), with e^(zD)v = Σ_(n≥0) Dⁿ(v)zⁿ/n!;
  and a degree-preserving state-field map Y(u, z)v = Σ_(n∈ℤ) u_n(v) z^(−n−1) with values in
  V((z)), where u_n has degree a − 2n − 2 for u ∈ V_a.
- **Axioms.** Y(1, z) = id; Y(v, z)1 = e^(zD)v; translation covariance
  [D, Y(u, z)] = (d/dz)Y(u, z), that is D(u_n v) − u_n(Dv) = −n·u_(n−1)v; and weak commutativity
  with the Koszul sign: for u ∈ V_a and v ∈ V_b there is N with
  (z₁ − z₂)^N (Y(u, z₁)Y(v, z₂) − (−1)^(ab) Y(v, z₂)Y(u, z₁)) = 0. JOY21 Definition 4.1 lists the
  other three axioms only; covariance does not follow from them (third Check) and is part of BLM24
  Definition 3.1. Joyce's construction of 9.2 satisfies it (BLM24 Theorem 4.3, cited).
- **Morphisms.** Degree-preserving linear maps preserving 1, D and Y. The parity of a homogeneous
  element is its degree mod 2, so graded vertex algebras are vertex superalgebras with a ℤ-grading.

*Needs:* AffineLieAlgebras §A6.1 (formal vertex algebras, for the agreement Check).

**Checks.**

- If V is concentrated in even degrees, the Koszul sign is 1 and the axioms are those of the formal
  vertex algebras of AffineLieAlgebras §A6.1, which lists covariance [T, a_(n)] = −n·a_(n−1) as an
  axiom of its own. Its derivative identity Y(Du, z) = (d/dz)Y(u, z) follows from the vacuum and
  locality axioms: both sides are local with every Y(v, w) and send 1 to e^(zD)Du, so they agree
  by Goddard's uniqueness argument.
- A graded-commutative algebra A with a degree-2 derivation D is a graded vertex algebra with
  Y(u, z)v = (e^(zD)u)·v. Weak commutativity holds with N = 0, and covariance holds since D is a
  derivation of even degree: [D, Y(u, z)]v = (De^(zD)u)·v = (d/dz)Y(u, z)v.
- Covariance is needed. On k[x] with deg x = 2, D(1) = 0, D(xⁿ) = x^(n+1) for n ≥ 1 and
  Y(u, z)v = (e^(zD)u)·v, the vacuum, creation and locality axioms hold, with N = 0. But the z⁰
  coefficient of [D, Y(x, z)]x is D(x²) − x·Dx = 0, while that of (d/dz)Y(x, z)x is Dx·x = x³. Here
  D is not a derivation: D(x·x) = x³ ≠ 2x³ = 2x·Dx.
- D1 = 0: Y(1, z)1 = 1 and Y(1, z)1 = e^(zD)1, so the coefficient of z vanishes.
- u_(−1)1 = u, so u_(−1) has degree a − 2(−1) − 2 = a, as the grading requires.

### 9.2 Joyce's vertex algebra

Let B be an additive ℂ-linear category with the data of JOY21 Assumption 4.4: a moduli stack
𝔐 = ⊔_α 𝔐_α, an Artin ℂ-stack locally of finite type; the direct sum Φ; the B𝔾_m-action Ψ; a
biadditive form χ; and a perfect complex E• on 𝔐 × 𝔐 of rank χ(α, β) on 𝔐_α × 𝔐_β, with its
additivity isomorphisms and its weight isomorphisms (Ψ × id)^*(E•) ≅ L ⊠ E• and
(Π₂, Ψ∘Π₁₃)^*(E•) ≅ L^∨ ⊠ E• on B𝔾_m × 𝔐 × 𝔐, for L the line bundle of the weight-one character
of 𝔾_m (JOY21 Assumption 4.4, pp. 69–70, with (4.3)–(4.6), p. 70; Definition 4.5 with
(4.10)–(4.11) and Theorem 4.6, p. 71; Remark 4.10, p. 74; BLM24 Definition 4.1, p. 43,
Theorem 4.3, p. 44, and Definition 4.4, pp. 44–45).

- **Space and vacuum.** V_n = ⊕_α H_(n − 2χ(α,α))(𝔐_α), with H_* of 4.5. The vacuum is the image of
  1 ∈ H₀(pt) under the zero object.
- **Translation.** Let t_j ∈ H_(2j)(B𝔾_m) be the class with ⟨c₁(L)^j, t_j⟩ = 1, for L the
  weight-one line bundle above (BLM24 Theorem 4.3 (2) for j = 1). It is the class of ℂP^j when
  B𝔾_m^top is identified with ℂP^∞ so that L is O(1). Then Ψ_*(t_j ⊠ u) is the coefficient of z^j
  in e^(zD)u.
- **State-field map.** For u ∈ H_*(𝔐_α) and v ∈ H_*(𝔐_β), Y(u, z)v = (−1)^(χ(α,β)) Σ_(i,j≥0)
  z^(χ(α,β)+χ(β,α)−i+j) (Φ_(α,β)∘(Ψ_α × id))_*(t_j ⊠ ((u ⊠ v) ∩ c_i(E•_(α,β) ⊕ σ^*(E•_(β,α))^∨))),
  with σ the swap of factors and c_i the Chern classes of 4.5.
- **Instances and pairs.** For X smooth projective over ℂ, the construction applies to the stack
  M_X of 4.4 with E• = Ext^∨, the dual of the Ext complex of 4.4, and the homology of 4.5 (JOY21
  (7.36)–(7.38), pp. 142–143; BLM24 Definition 4.1 (2) and Theorem 4.3; JOY21 Remark 4.10). The
  weight isomorphisms hold for the dual and not for Ext itself: (ρ × id)^*𝒢 ≅ 𝒬 ⊠ 𝒢 gives
  (ρ × id)^*Ext ≅ 𝒬^∨ ⊠ Ext, so Ext has weight −1 in the first variable and Ext^∨ weight 1 (JOY21
  (7.35), p. 142). These data do not satisfy Assumption 4.4: M_X is a higher stack, not an Artin
  stack, and its component of class 0 contains O_X ⊕ O_X[1] besides the zero object, so part (d)
  fails, and part (g) can fail for the class 0. The definition and the theorem below hold for them
  unchanged (JOY21 Remark 4.10, cited). The pair variant on P_X uses the dual of the pair Ext
  complex (BLM24 Definition 4.4 (2)).
- **Theorem (cited).** These data form a graded vertex algebra (JOY21 Theorem 4.6; BLM24 Theorem
  4.3).

*Needs:* 4.4, 4.5, 9.1; CharacteristicClasses C3.2 (Chern classes of bundles and the normalisation
of c₁ of a line bundle), C3.4 (the universal classes on BU(r) and their stabilisation, through 4.5).

**Checks.**

- Y(1, z) = id. The vacuum is pushed forward from the zero object 0 : pt → 𝔐₀, and the restrictions
  of E• to {0} × 𝔐_β and to 𝔐_β × {0} vanish: by the additivity isomorphisms each is isomorphic to
  its direct sum with itself. So only c₀ = 1 contributes. Ψ maps B𝔾_m × {0} to the point {0}, where
  t_j pushes forward to 0 for j ≥ 1, and Φ restricted to {0} × 𝔐_β is the identity. Under
  Assumption 4.4, 𝔐₀ = {0}; for M_X only the restriction to the zero object is used.
- D1 = 0, since Ψ_*(t_j ⊠ 1) lies in H_(2j)(pt) = 0 for j ≥ 1.
- For B = vect_ℂ, 𝔐_n = BGL_n and χ(m, n) = mn, and the class of a point in H₀(BGL_n) has degree
  2n². The stack M_X of the bullet on instances, for X = pt, gives another vertex algebra: its
  component of class n contains ℂ^(n+1) ⊕ ℂ[1] besides ℂⁿ, so it is not BGL_n.
- The sign of t_j. For B = vect_ℂ and u the point class of H₀(BGL₁), Ψ restricted to B𝔾_m × {[ℂ]}
  is the identity of B𝔾_m = BGL₁ (on isotropy λ ↦ λ·1) and pulls the universal line 𝒰 back to L.
  So Du = t₁ and ⟨c₁(𝒰), Du⟩ = 1. The class of ℂP^j for the identification under which L is the
  tautological bundle O(−1) is (−1)^j t_j, and with it ⟨c₁(𝒰), Du⟩ = −1: D is replaced by −D.
- For u and v in H₀, only i = 0 contributes, since (u ⊠ v) ∩ c_i lies in H_(−2i). So the powers of z
  that occur are z^(χ(α,β)+χ(β,α)+j) with j ≥ 0.
- The complex must be the dual of the Ext complex. For X a point, on BGL₁ × BGL₁ ⊆ M_X × M_X (4.4),
  with universal line bundles L₁, L₂ and h_i = c₁(L_i), Ext = L₁^∨ ⊗ L₂; with E• = Ext^∨ the class
  E•_(1,1) ⊕ σ^*(E•_(1,1))^∨ is (L₁ ⊗ L₂^∨)^⊕2, with c₁ = 2(h₁ − h₂). The Ext complex in place of
  its dual gives (L₁^∨ ⊗ L₂)^⊕2, with c₁ = −2(h₁ − h₂), so every term with i = 1 changes sign. For
  u the point class and v ∈ H₂(BGL₁) with ⟨h₂, v⟩ = 1, (u ⊠ v) ∩ (h₁ − h₂) is minus the point class,
  and the i = 1, j = 0 terms of the two choices are opposite nonzero multiples of the point class of
  H₀ of the component of class 2. Both complexes have rank χ(α, β) and vanish at the zero object, so
  the other Checks do not separate them.

### Examples

- The commutative vertex algebra of a graded-commutative algebra with a degree-2 derivation.
- Joyce's vertex algebra of vect_ℂ, whose point classes sit in degrees 2n².

### Dependencies

Layer 9 depends on Layer 4, AffineLieAlgebras and CharacteristicClasses.

## Layer 10: Kontsevich–Soibelman motivic DT invariants

### 10.1 Ind-constructible categories

Let k be a field of characteristic 0 (KS08 §3.1 with Definitions 6 and 7, p. 45, and Definition 8,
pp. 46–47; §3.2, pp. 51–52; §3.3 with Proposition 7, pp. 53–54, and Corollary 2, p. 55; §1.2,
Example 1 (f), p. 5; TV07 Definition 2.4 (7), pp. 17–18, and Example 2.5 (4), p. 19).

- **Constructible and ind-constructible sets.** A constructible set over k is a reduced scheme of
  finite type up to constructible bijection. An ind-constructible set is a countable increasing
  union of constructible sets.
- **Ind-constructible categories.** An ind-constructible A∞-category C over k has an
  ind-constructible set of objects Ob(C) = ⊔_i X_i, with each X_i constructible, and
  ind-constructible vector bundles HOMⁿ over Ob(C) × Ob(C), n ∈ ℤ, the bundles of morphisms of
  degree n, whose restriction to each X_i × X_j is a finite-dimensional constructible vector bundle,
  zero for n ≤ C(i, j) for some constant C(i, j). Its higher compositions m_n, n ≥ 1, are
  ind-constructible morphisms of degree 2 − n from the pullback of HOM^(l₁) ⊗ ⋯ ⊗ HOM^(l_n) along
  the projections of Ob(C)^(n+1) onto consecutive pairs of factors to the pullback of
  HOM^(l₁+⋯+l_n+2−n) along the projection onto the first and last factors. They satisfy the A∞
  identities; a constructible section of HOM⁰ over the diagonal, with values in the kernel of m₁,
  gives the identities of the cohomology category (a weak unit); and local regularity holds: Ob(C)
  is identified with the disjoint union of the sets S_i(k̄) of points over an algebraic closure k̄
  of k of countably many schemes S_i of finite type over k, over each S_i × S_i the HOMⁿ are
  algebraic vector bundles, and the m_n with n ≥ 2, for objects of one S_i, are morphisms of
  algebraic vector bundles. The bundles EXTⁱ = Hⁱ(HOM^•, m₁)
  have fibres Extⁱ(E, F).
- **The stack of objects.** After a subdivision of Ob(C) in which isomorphic objects lie in one
  piece, there are countably many k-varieties Y_i with algebraic actions of GL(N_i) such that, for
  every field extension k′ of k, the isomorphism classes of objects of C over k′ correspond
  bijectively to ⊔_i Y_i(k′)/GL(N_i, k′), the stabiliser of a point being the unit group of
  Ext⁰(E, E) for its object E (KS08 §3.2, pp. 51–52, cited). The family (Y_i, GL(N_i))_i depends on
  choices, and other choices give an equivalent family (KS08 §3.2, p. 52).
- **3CY categories and potentials.** A 3CY structure is a nondegenerate pairing ⟨·,·⟩ : HOM^•(E, F)
  ⊗ HOM^•(F, E) → k[−3], a morphism of constructible bundles, symmetric under exchanging E and F,
  such that for every N ≥ 2 the form ⟨m_(N−1)(a₁, …, a_(N−1)), a_N⟩ on composable a₁, …, a_N, with
  the target of a_N the source of a₁, is invariant under cyclic permutations, with the Koszul signs
  of the degrees shifted by one. An object E then carries the potential W_E(α) = Σ_(n≥2) ⟨m_(n−1)(α,
  …, α), α⟩/n, a formal series on Hom¹(E, E), the fibre of HOM¹ at (E, E). W^min_E is the potential
  of a minimal model of the cyclic A∞-algebra Hom^•(E, E), a formal series on Ext¹(E, E), well
  defined up to a formal change of coordinates (KS08 Corollary 2, cited). After a formal change of
  coordinates on Hom¹(E, E) ≅ Ext¹(E, E) ⊕ Im(m₁ : Hom⁰ → Hom¹) ⊕ Hom¹(E, E)/Ker(m₁), W_E is the sum
  of W^min_E, the zero function and the nondegenerate quadratic form induced by ⟨m₁(α), α⟩/2 (KS08
  Proposition 7, cited; it prints m₂(α, α)/2 where W₂(α, α)/2 = ⟨m₁(α), α⟩/2 is meant).

*Needs:* DGAInfinity §2.3 (A∞-categories), §3.4 (minimal models), §9.2 (Calabi–Yau structures).

**Checks.**

- Finite-dimensional modules over a dg algebra of finite type in the sense of TV07 Definition 2.4
  (7), for example a free algebra A = k⟨x₁, …, x_m⟩ (TV07 Example 2.5 (4)), form an
  ind-constructible category (KS08 §1.2, Example 1 (f)). For the free algebra the modules of
  dimension d form the affine space Mat_d(k)^m, and the resolution 0 → A ⊗ kᵐ ⊗ M → A ⊗ M → M → 0
  computes Ext^•(M, N) as the cohomology of Hom_k(M, N) → Hom_k(kᵐ ⊗ M, N), φ ↦ (x_iφ − φx_i)_i: Hom
  and Ext¹ are finite-dimensional and algebraic in (M, N), and Ext^i = 0 for i ≥ 2.
- Finite generation alone does not suffice. Let A = k⟨x, y⟩/I with I the two-sided ideal generated
  by the words x yⁿ x, n ≥ 0, let 𝔫 = (x, y) in k⟨x, y⟩, and let k be the trivial module, on which x
  and y act by 0. Then Tor₂^A(k, k) ≅ I/(𝔫I + I𝔫). A word of 𝔫I + I𝔫 contains some x y^j x as a
  subword other than itself, and x yⁿ x has only two letters x, so the classes of the x yⁿ x are
  linearly independent and Ext²_A(k, k) is infinite-dimensional: no bundle HOM² of finite rank
  computes it.
- On a minimal model m₁ = 0, so W^min_E begins in degree 3.
- If Ext¹(E, E) = 0, then W^min_E = 0.
- W^min_E is not W_E. If Hom¹(E, E) = k·x and Hom²(E, E) = k·y with m₁(x) = y and ⟨y, x⟩ = 1, then
  Ext¹(E, E) = 0 and W^min_E = 0, while W_E(tx) has the quadratic term ⟨m₁(tx), tx⟩/2 = t²/2: after
  a formal change of coordinates W_E is its quadratic summand alone.

### 10.2 Monodromic Grothendieck rings and the motivic Milnor fibre

Let k be a field of characteristic 0 and S a k-variety (DL01 p. 6; Definition 3.2.1, p. 9;
Theorem 3.3.1, p. 10; Theorem 3.5.2, Definition 3.5.3, p. 12; Notation 3.5.4 and Theorem 3.5.5,
p. 13; KS08 §4.3, pp. 65–67, with footnote 15, p. 67).

- **Monodromic Grothendieck rings.** μ̂ is the limit of the μ_n. K₀^μ̂(Var_S) is generated by
  S-varieties with good μ̂-action, modulo scissor relations and [X × V] = [X × 𝔸ⁿ], for V the affine
  space of dimension n with any good μ̂-action, X × V with the diagonal action, and 𝔸ⁿ with the
  trivial action. M^μ̂_S = K₀^μ̂(Var_S)[𝕃⁻¹].
- **Motivic zeta function.** For f : X → 𝔸¹ on a smooth X of pure dimension d, X_(n,1) is the
  space of n-jets γ with ord_t f(γ) = n and leading coefficient 1, with μ_n acting on the jet
  parameter. Z_f(T) = Σ_(n≥1) [X_(n,1)] 𝕃^(−nd) Tⁿ.
- **Motivic Milnor fibre.** Z_f(T) is rational (DL01 Theorem 3.3.1, cited), and
  S_f = −lim_(T→∞) Z_f(T) ∈ M^μ̂_(X₀), for X₀ = f⁻¹(0). S_(f,x) is its fibre at x ∈ X₀.
- **Motivic vanishing cycle.** S^φ_f = (−1)^(d−1)(S_f − [X₀]) and S^φ_(f,x) = (−1)^(d−1)(S_(f,x) − 1).
- **KS08's Milnor fibre.** For a 3CY object E, MF(E) = MF₀(W^min_E) is the motivic Milnor fibre of
  W^min_E at the origin of Ext¹(E, E). Here W^min_E is a formal germ, not a regular function. On
  n-jets through the origin only its terms of degree ≤ n matter, so the coefficients of the zeta
  function at the origin are defined as above, and rationality and the resolution formula hold for
  formal germs (KS08 §4.3, p. 66, and footnote 15, p. 67). A formal change of coordinates fixing the
  origin permutes these jets and keeps the order and the leading coefficient of W^min_E along each,
  so MF(E) does not depend on the coordinates in which W^min_E is written. For the zero series no
  jet has finite order, the Milnor fibre is empty and MF₀(0) = 0 (KS08 §4.3, p. 66); so MF(E) = 0
  when Ext¹(E, E) = 0.

*Needs:* 0.3, 3.2 (PV, for the Checks), 6.1, 10.1 (the potential W^min_E of a 3CY object);
JetSchemesAndArcSpaces §4.1 (jet schemes); MotivesAndAlgebraicCycles §4.20 (K₀Var).

**Checks.**

- For f = x² on 𝔸¹, S_(f,0) = [μ₂] with its translation action, and S^φ_(f,0) = [μ₂] − 1. Its Euler
  characteristic is 1, the rank of PV_(𝔸¹,x²) in 3.2.
- For f smooth at x ∈ X₀, S_(f,x) = 1 and S^φ_(f,x) = 0.
- For f = x^k on 𝔸¹, S_(f,0) = [μ_k], whose Euler characteristic k is that of the topological Milnor
  fibre: over ℂ the Hodge characteristics of S_(f,0) and of the Milnor fibre agree (DL01 Theorem
  3.5.5, p. 13, cited), hence so do their Euler characteristics.

### 10.3 Orientation data

Let C be an ind-constructible 3CY category and D_E = sdet Ext^•(E, E), a super line (KS08 §5.2,
p. 80, with Definition 15, p. 81; HAI24 §5.1, pp. 41–42).

- **Extension isomorphisms.** For an extension E of E₂ by E₁, Serre duality gives a canonical
  isomorphism D_E ≅ D_(E₁) ⊗ D_(E₂) ⊗ (sdet Ext^•(E₁, E₂))^⊗2. On each Y_i of 10.1, D is
  GL(N_i)-equivariant and these isomorphisms are equivariant.
- **Orientation data.** An ind-constructible super line bundle √D on the space of objects,
  GL(N_i)-equivariant on each Y_i, with a GL(N_i)-equivariant isomorphism (√D)^⊗2 ≅ D, together
  with equivariant isomorphisms √D_E ≅ √D_(E₁) ⊗ √D_(E₂) ⊗ sdet Ext^•(E₁, E₂) on the stack of
  extensions, given as part of the data, whose squares, through (√D)^⊗2 ≅ D, are the extension
  isomorphisms.

*Needs:* 10.1; AlgebraicVectorBundles §§3.1–3.2 (determinant lines).

**Checks.**

- Two orientation data differ by an ind-constructible super line bundle L, GL(N_i)-equivariant on
  each Y_i, with an equivariant trivialisation of L^⊗2 and equivariant isomorphisms
  L_E ≅ L_(E₁) ⊗ L_(E₂) on extensions whose squares match the trivialisations.
- Ext^•(E[1], E[1]) = Ext^•(E, E), so D is invariant under the shift.
- For a spherical object, Ext^•(E, E) = k ⊕ k[−3] and D_E = det(k) ⊗ det(k)^(−1) is canonically
  trivial.

### 10.4 Motivic quantum tori and motivic DT invariants

Let C be an ind-constructible 3CY category with orientation data, (Γ, ⟨·,·⟩, Q) a lattice with a
skew form and a quadratic form on Γ_ℝ, cl : K₀(C) → Γ compatible with the forms, and σ a
constructible stability structure compatible with Q (KS08 §2.2, p. 22 (strict sectors, rays
included); §3.4, p. 59 (the subcategory C_(V,Log)); §4.1, p. 60; §4.2, pp. 62–64 (equivariant
motivic functions); §4.3, pp. 66–68 (the map into Mot(X × 𝔾_m) and the convolution product); §4.5
with Definitions 11 and 12, pp. 73–75 (the equivalence relation); §5.1, pp. 77–79; §6.2: the ring
D^μ and the integral, pp. 92–93; Definition 17, p. 93; the quantum torus, p. 94; A^mot_V and
Theorem 7, p. 95; Definition 18, p. 101; §6.4, pp. 102–103; HAI24 §5.1).

- **Motivic weight.** w(E) = 𝕃^((1/2)Σ_(i≤1)(−1)^i dim Ext^i(E,E)) (1 − MF(E))(1 − MF₀(Q_E))
  𝕃^(−(1/2) rk Q_E), with the products of M^μ(Spec k) below. Here Q_E is a quadratic form
  representing the class h(E) defined by the orientation data. Q_E is not the quadratic summand of
  W_E in 10.1. The weight is the element w of M^μ(Ob(C)) below whose value at a point of Y_i
  representing E is w(E): for a constructible choice of the Q_E, the maps E ↦ dim Extⁱ(E, E),
  E ↦ MF(E) and E ↦ MF₀(Q_E) are equivariant motivic functions on the Y_i, the second through the
  equivariant motivic Milnor fibre of the constructible family of potentials (KS08 §4.3, p. 68, and
  Definition 17, p. 93, cited).
- **Coefficients.** M^μ(Spec k), with μ = μ̂, is the group K₀^μ̂(Var_k) of 10.2 (S = Spec k), in
  which KS08 does not invert 𝕃, so that M^μ̂_(Spec k) of 10.2 is M^μ(Spec k)[𝕃⁻¹]. Its product is
  Looijenga's convolution product (KS08 §4.3, pp. 67–68), for which the motivic Thom–Sebastiani
  theorem 1 − MF(f ⊞ g) = (1 − MF(f))(1 − MF(g)) holds for formal germs f and g (KS08 Theorem 6,
  p. 68). It is not the product by fibre product of DL01 (p. 6). D^μ = M^μ(Spec k)[𝕃⁻¹, 𝕃^(1/2),
  [GL(n)]⁻¹ : n ≥ 1], with (𝕃^(1/2))² = 𝕃 (KS08 §6.2, p. 92). D̄^μ is the ring of classes of D^μ for
  the equivalence relation of KS08 §4.5, defined as follows. For a constructible set X over k,
  Mot(X) is the ring of classes of constructible sets over X (KS08 §4.1, p. 60), and Mot^coh(X) is
  the K₀-ring of the Karoubian additive category of constructible families of smooth projective
  varieties over X, with constructible families of correspondences modulo fibrewise homological
  equivalence, with 𝕃 inverted; its fibres are pure motives modulo homological equivalence
  (MotivesAndAlgebraicCycles §§1.7 and 2.3). Classes of families give a ring homomorphism
  Mot(X) → Mot^coh(X), and two classes of Mot(X) are equivalent when their images agree (KS08
  Definitions 11 and 12, pp. 73–74). G-equivariant classes over a constructible G-set Y are first
  pulled back to (Y × GL(N))/G along an embedding G ⊆ GL(N), which does not change the relation
  (KS08 p. 74). KS08 treats classes with μ̂-action "similarly" (p. 75); this roadmap reads that
  through the group homomorphism Mot^μ(X) → Mot(X × 𝔾_m), [π : Y → X] ↦ [(Y × 𝔾_m)/μ_n → X × 𝔾_m,
  (y, t) ↦ (π(y), tⁿ)] for μ̂ acting through μ_n (KS08 p. 66), through which the convolution product
  is defined: two classes are equivalent when their images in Mot^coh(X × 𝔾_m) agree. The
  convolution product descends to the classes (KS08 p. 75). So D̄^μ is the quotient of D^μ by the
  ideal generated by the classes of M^μ(Spec k) equivalent to 0. The motivic quantum torus and the
  invariants below have their coefficients in D̄^μ (KS08 pp. 92 and 94).
- **Motivic functions on objects.** For a constructible set Y with an action of an affine algebraic
  group G, M^(G,μ)(Y) is generated by the classes of G × μ̂-equivariant constructible maps Y′ → Y,
  with μ̂ acting through a finite quotient and trivially on Y, modulo [Y₁ ⊔ Y₂ → Y] = [Y₁ → Y] +
  [Y₂ → Y] and [Y₂ → Y] = [Y₁ × 𝔸^d → Y] for a G × μ̂-equivariant constructible vector bundle
  Y₂ → Y₁ of rank d, with the convolution product fibrewise over Y (KS08 §4.2, pp. 62–63, and §4.3,
  p. 68). With the (Y_i, GL(N_i)) of 10.1, M^μ(Ob(C)) = Π_i M^(GL(N_i),μ)(Y_i)[𝕃^(−1), 𝕃^(1/2)]
  (KS08 §6.2, p. 92). The value of a class [Y′ → Y_i] at a point y of Y_i is the class of the fibre
  over y.
- **Integral.** For a GL(N_i)-invariant constructible Z ⊆ Y_i and f ∈ M^μ(Ob(C)) whose component on
  Y_i is the class of a μ̂ × GL(N_i)-equivariant map X → Y_i, ∫_Z f = [X ×_(Y_i) Z]/[GL(N_i)] ∈ D^μ,
  with X ×_(Y_i) Z taken with its μ̂-action. Linearity in f and additivity in Z extend ∫ to all f
  and to finite unions of such Z in several Y_i (KS08 §6.2, pp. 92–93). Over an algebraically closed
  field and forgetting μ̂, [X ×_(Y_i) Z]/[GL(N_i)] is the class of the quotient stack
  [(X ×_(Y_i) Z)/GL(N_i)] in K(St/K) (6.1, Comparison).
- **Quantum torus.** For a commutative ring C with an invertible element 𝕃^(1/2), R_(Γ,C) =
  ⊕_γ C·ê_γ with ê_(γ₁)ê_(γ₂) = 𝕃^((1/2)⟨γ₁,γ₂⟩) ê_(γ₁+γ₂) and ê₀ = 1. The motivic quantum torus is
  R_(Γ,D̄^μ), and R_V is its completion along the cone of a strict sector V ⊂ ℝ².
- **Motivic DT invariant.** Fix a branch Log of the logarithm on V, with argument Arg. A semistable
  E carries the lift Arg(E) = πφ(E) ∈ ℝ of the argument of Z(E), φ(E) its phase. C_(V,Log) ⊆ C is
  the subcategory generated by the zero object, the semistable objects E with Z(E) ∈ V and
  Arg(E) ∈ Arg(V), and the extensions of such objects whose central charge lies in V (KS08 §3.4,
  p. 59). Then A^mot_V = Σ_γ (∫_(C_(V,γ)) w) ê_γ ∈ R_V, where C_(V,γ) is the set of objects of
  C_(V,Log) of class γ, a finite union of GL(N_i)-invariant constructible subsets of the Y_i, and
  each coefficient is taken in D̄^μ (KS08 §6.2, Step 5, p. 95). It does not depend on the branch,
  and there it depends only on the class of w in the quotient of M^μ(Ob(C)) by the equivalence
  relation of KS08 §4.5 (KS08 p. 95). For a ray ℓ, extensions of semistable objects of one phase φ
  are semistable of phase φ, since the vanishing of Hom from objects of phase > φ and of Hom to
  objects of phase < φ passes to extensions (BridgelandStability §0.1, through KS08 Proposition 8,
  p. 59), so C_(ℓ,0) is the zero object and, for γ ≠ 0, C_(ℓ,γ) is the set of semistable objects of
  class γ with central charge in ℓ and Arg(E) ∈ Arg(ℓ). For a wider sector C_(V,γ) also contains
  objects that are not semistable (Checks). The family (A^mot_V) over strict sectors, rays included,
  is the motivic DT invariant. For γ with Z(γ) ≠ 0 and ℓ the ray ℝ_(>0)Z(γ), A^mot(γ), a notation of
  this roadmap, is the coefficient ∫_(C_(ℓ,γ)) w of ê_γ in A^mot_ℓ.

*Needs:* 6.1 (classes of quotient stacks), 10.1, 10.2, 10.3; MotivesAndAlgebraicCycles §1.7
(motives modulo an adequate relation), §2.3 (homological equivalence; both for the fibres of the
families of motives in Mot^coh); ScatteringDiagrams §0.3 (completions), §4.3 (quantum monoid
algebras); Tau Ceti `TauCeti.twistedMonoidAlgebra`; BridgelandStability §0.1 (slicings and phases),
§3.1 (support property with respect to a quadratic form).

**Checks.**

- ê_γ ê_(−γ) = 𝕃^((1/2)⟨γ,−γ⟩) = 1, since the form is skew. ê_(γ₁) and ê_(γ₂) commute when
  ⟨γ₁, γ₂⟩ = 0.
- R_(Γ,C) is the twisted monoid algebra `TauCeti.twistedMonoidAlgebra` of Γ over C for the
  bilinear, hence cocycle, twist (γ₁, γ₂) ↦ 𝕃^((1/2)⟨γ₁,γ₂⟩), which is ScatteringDiagrams §4.3 with
  q = 𝕃^(1/2).
- The product of M^μ(Spec k) is not DL01's. With the fibre product, (1 − [μ₂])² = 1 − 2[μ₂] +
  [μ₂ × μ₂] = 1, since μ₂ × μ₂ with the diagonal action is two copies of μ₂. But for k
  algebraically closed, x₁² + x₂² is xy in other linear coordinates, and the n-th coefficient of the
  zeta function of xy at the origin is (n − 1)(𝕃 − 1)𝕃ⁿ·𝕃^(−2n), so MF₀(xy) = 1 − 𝕃 and
  1 − MF₀(x₁² + x₂²) = 𝕃. The Thom–Sebastiani formula, with 1 − MF₀(x²) = 1 − [μ₂] (10.2), holds
  for the convolution product only.
- The relation defining D̄^μ is not equality of images after forgetting the μ̂-action. Forgetting
  sends 1 − [μ₂] and −1 to the same class −1. Multiplying both by 1 − [μ₂] gives 𝕃, by the previous
  Check, and −(1 − [μ₂]), 1 being the unit, whose images after forgetting are 𝕃 and 1. These differ
  in Mot^coh(Spec k), where 1 and 𝕃 realise to rank one in degrees 0 and 2, so that relation is not
  a congruence. Through the homomorphism into Mot(𝔾_m), 1 − [μ₂] goes to [𝔾_m → 𝔾_m, s ↦ s] −
  [𝔾_m → 𝔾_m, s ↦ s²], the second term the connected double cover, and −1 goes to
  −[𝔾_m → 𝔾_m, s ↦ s].
- Every factor of w(E) depends only on Ext^•(E, E), its A∞-structure and h(E). So w(E[1]) = w(E) for
  shift-invariant orientation data.
- In the quotient of M^μ(Ob(C)) by the equivalence relation of KS08 §4.5, the class of w does not
  depend on the representative Q_E of h(E): there (1 − MF₀(Q))𝕃^(−rk Q/2) depends only on the rank
  of Q and its determinant modulo squares (KS08 §5.1, pp. 78–79, and p. 93 after Definition 17).
  This is why the invariants are taken in D̄^μ: KS08 expects that a₁x₁² + a₂x₂² and a′₁x₁² + a′₂x₂²
  with a₁a₂ = a′₁a′₂ can have different classes before the quotient (KS08 Question 1, p. 78).
- One spherical object (KS08 §6.4, pp. 102–103). Let C be generated by a spherical object E over k,
  Ext^•(E, E) = k ⊕ k[−3], with Γ = ℤγ₁ for γ₁ = cl(E), the zero skew form and the orientation data
  of KS08 §6.4. Let Z(γ₁) = z with Im z > 0, and V a strict sector containing z with arguments in
  (0, π), and take the branch with Arg(V) ⊂ (0, π). The shifts E[2k], k ≠ 0, have Arg outside
  Arg(V), the odd shifts have central charge −z ∉ V, and Ext¹(E, E) = 0, so C_(V,Log) consists of
  the E^(⊕n), n ≥ 0, and C_(V,nγ₁) is the one isomorphism class E^(⊕n), the zero object for n = 0.
  Its Ext¹ is 0, so W^min = 0 and MF = 0; the orientation factor is 1; and Σ_(i≤1)(−1)^i dim Ext^i =
  dim Ext⁰ = n². So w(E^(⊕n)) = 𝕃^(n²/2). Its orbit in some Y_i is GL(N_i)/GL(n), and GL(n) is
  special, so the integral is 𝕃^(n²/2)[GL(N_i)/GL(n)]/[GL(N_i)] = 𝕃^(n²/2)/[GL(n)], and A^mot_V =
  Σ_(n≥0) 𝕃^(n²/2)ê_(nγ₁)/[GL(n)], the quantum dilogarithm. Summing w over the isomorphism classes
  instead would give the coefficient 𝕃^(n²/2), which differs from the integral already for n = 1, by
  the factor [GL(1)] = 𝕃 − 1.
- Two orthogonal spherical objects. Let C be generated by spherical objects E₁ and E₂ with
  Ext^•(E₁, E₂) = Ext^•(E₂, E₁) = 0, with the orientation data of the previous Check on each,
  Γ = ℤγ₁ ⊕ ℤγ₂ for γ_i = cl(E_i), the zero skew form, Z(γ₁) and Z(γ₂) of different arguments in a
  strict sector V with arguments in (0, π), and the branch of the previous Check. All Ext¹ between
  E₁ and E₂ vanish, so C_(V,γ₁+γ₂) is the one class E₁ ⊕ E₂, which is not semistable: its summands
  have different phases. Its Ext¹ is 0, the orientation factor is 1 and dim Ext⁰ = 2, so
  w(E₁ ⊕ E₂) = 𝕃, and its stabiliser 𝔾_m² is special, so the coefficient of ê_(γ₁+γ₂) in A^mot_V is
  𝕃/(𝕃 − 1)². This is the product of the coefficients 𝕃^(1/2)/(𝕃 − 1) of ê_(γ₁) and ê_(γ₂) on the
  two rays ℝ_(>0)Z(γ_i), as the Factorization Property requires; KS08 Theorem 7 (p. 95) proves that
  property assuming the integral identity, KS08 Conjecture 4 (§4.4, p. 69). Integrating over the
  semistable objects of class γ₁ + γ₂ alone would give 0.

### Examples

- For f = x², S_(f,0) = [μ₂] and S^φ_(f,0) has Euler characteristic 1.
- In the quantum torus of ℤ² with ⟨e₁, e₂⟩ = 1, ê_(e₁)ê_(e₂) = 𝕃ê_(e₂)ê_(e₁).

### Dependencies

Layer 10 depends on Layers 0 and 6, on Layer 3 for a Check of 10.2, DGAInfinity,
JetSchemesAndArcSpaces, MotivesAndAlgebraicCycles, AlgebraicVectorBundles, ScatteringDiagrams,
BridgelandStability and Tau Ceti.

## Layer 11: Curve-counting objects

### 11.1 Stable pairs and relative stable pairs

Let Y be a quasi-projective scheme over ℂ, for example a smooth threefold, S × C for a nodal curve
C, or an expanded degeneration (PT09 §0, p. 3, Lemma 1.3, p. 7, Lemma 1.6, p. 8, and §1.4,
p. 10; LW15 Definition 2.1, p. 5, Definitions 2.4–2.5, p. 8, Definition 3.1, p. 15, Definitions
3.9 and 3.11, p. 17, Definitions 4.8 and 4.11, pp. 23–24; NES25 §6.3 with Proposition 6.4,
p. 42).

- **Stable pairs.** A stable pair (F, s) is a coherent sheaf F, pure of dimension 1 with proper
  support, with a section s : O_Y → F whose cokernel has 0-dimensional support. Its class is
  β = [supp F] together with χ(F). These are PT09's limit-stable pairs (PT09 Lemma 1.3). The pair
  is the two-term complex I• = [O_Y → F] in degrees 0 and 1. The image of s is O_(C_F), with C_F
  the scheme-theoretic support of F (PT09 Lemma 1.6). Families are flat families over a base.
- **Expanded degenerations.** For a simple degeneration X → C or a pair (Y, D), the expansions
  X[n]₀ and Y[n]₀ glue ℙ(N ⊕ O)-bubbles along the divisor, and they form the stack of expanded
  degenerations (LW15 Definitions 2.1, 2.4 and 2.5).
- **Admissibility.** A coherent sheaf is normal to a Cartier divisor D when Tor₁(F, O_D) = 0 (LW15
  Definition 3.1). It is admissible on X[n]₀ when it is normal to every singular divisor D_i, and
  relative on Y[n]₀ when it is moreover normal to the distinguished divisor (LW15 Definitions 3.9
  and 3.11).
- **Admissible and relative stable pairs.** A coherent system O → F on X[n]₀ is admissible when F and
  its cokernel are admissible. It is stable when it is admissible and has finitely many
  automorphisms over the expansion. Relative stable pairs on Y[n]₀ also have cokernel normal to the
  distinguished divisor (LW15 Definitions 4.8 and 4.11).
- **Determinant conditions.** On S × C with C nodal, NES25 imposes det(F•) ≅ O. A using paper states
  such a condition with its stable pairs.

*Needs:* 5.1; SchemeAndStackFoundations §2.18 (derived categories), §4.14 (Quot schemes);
EnhancedDerivedSheaves E1.3, E1.8 (enhanced derived categories, quasi-coherent derived sheaves).

**Checks.**

- For a smooth curve C ⊂ Y and an effective divisor D on C, (O_C(D), s_D) is a stable pair with
  cokernel O_D. For D = 0, I• ≅ I_C.
- (O_C ⊕ O_p, s) is not a stable pair, since the sheaf is not pure. (O_C, 0) is not one either, since
  its cokernel O_C has dimension 1.
- χ(O_C(D)) = deg D + 1 − g. So for C smooth of genus g, the stable pairs supported on C with χ = n
  are parametrised by Sym^(n+g−1)C.
- For (O_C(D), s_D), the image of s is O_C, the scheme-theoretic support of O_C(D).
- On a smooth expansion every coherent system is admissible (LW15's convention).

### 11.2 The Fitting support morphism

Let S be a smooth projective surface over ℂ, β a curve class and χ ∈ ℤ, and M_(β,χ) the good moduli
space (5.4) of the stack of Gieseker semistable sheaves F, pure of dimension 1, with [supp F] = β
and χ(F) = χ (MSY25 §0.3.3, p. 6, and §5.3.1, p. 48; ALP13 Theorem 6.6, p. 2375).

- **Fitting support.** The Fitting support of F is the closed subscheme cut out by the zeroth
  Fitting ideal Fitt₀(F) (Tau Ceti `AlgebraicGeometry.Scheme.Modules.fittingIdeal`).
- **Divisors.** On a smooth surface F has projective dimension 1 by Auslander–Buchsbaum, so it has
  local resolutions 0 → O^r → O^r → F → 0 of equal ranks. So Fitt₀(F) is locally generated by one
  determinant, and the Fitting support is an effective Cartier divisor of class β.
- **Families.** Fitting ideals commute with base change, since a presentation pulls back to a
  presentation. A flat family of such sheaves gives a family of effective divisors. This defines a
  morphism from the stack of such sheaves to the Hilbert scheme Hilb_β of divisors of class β, which
  factors through M_(β,χ) by the universal property of good moduli spaces (ALP13 Theorem 6.6): the
  support morphism M_(β,χ) → Hilb_β. For S = ℙ² and β = rH the target is ℙH⁰(ℙ², O(r)). The support
  morphism is proper, since M_(β,χ) is proper over ℂ (5.4) and Hilb_β is separated; for S = ℙ²,
  r ≥ 3 and (r, χ) coprime this is stated in MSY25 §0.3.3.

*Needs:* 5.1, 5.4; Tau Ceti `AlgebraicGeometry.Scheme.Modules.fittingIdeal`, `TauCeti.fittingIdeal`;
SchemeAndStackFoundations §1.21 (line bundles with a section), §3.4 (divisor classes), §4.14
(Hilbert schemes), §5.10 (surfaces).

**Checks.**

- For F = O_C with C a reduced curve of class β, the presentation O(−C) → O gives Fitt₀ = I_C, so
  the Fitting support is C.
- O_C^(⊕2) has presentation O² → O² by f·id with f a local equation of C. So Fitt₀ = (f²) and its
  Fitting support is 2C, the same as that of O_(2C). The scheme-theoretic support of O_C^(⊕2) is C,
  so the Fitting support remembers multiplicity.
- On ℙ², every F in M_(1,χ) is O_L(χ − 1) on a line L, since χ(O_L(k)) = k + 1. The support morphism
  is the identity of the dual plane |O(1)|.
- Fitt₀ is not the annihilator. For a module generated by r elements, Ann^r ⊆ Fitt₀ ⊆ Ann. For
  O_C^(⊕2), r = 2, Ann = (f) and Fitt₀ = (f²) = Ann².

### 11.3 Descendent insertions

Let X be a smooth projective threefold over ℂ and M a separated complex scheme of finite type, or a
stack exhausted by global quotient stacks (4.5). Let π_M : 𝒳 → M be flat of relative dimension 3
and representable by separated schemes of finite type, π_X : 𝒳 → X a morphism, I a perfect complex
on 𝒳, and Z ⊆ 𝒳 a closed subset, proper over M, with a trivialisation I|_(𝒳∖Z) ≅ O (MR24 Theorem
A, p. 2, and §5.4, pp. 54–55; BLM24 §1.3, p. 7, and §2.2, pp. 16–18).

- **Instances.** For ideal sheaves and stable pairs, 𝒳 = M × X and Z = 𝒳. For logarithmic DT theory,
  𝒳 is the universal expansion and Z the universal subscheme; there π_M is not proper, but it is
  proper on Z (MR24 §5.4). The logarithmic DT space is a proper Deligne–Mumford stack (MR24 Theorem
  A, cited); the operators below apply to it when it is exhausted by global quotient stacks and
  π_M is representable by separated schemes of finite type.
- **Chern character with supports.** The realisation of 4.5 sends I to a map 𝒳^top → BU × ℤ, and
  the trivialisation to a homotopy from its restriction to (𝒳∖Z)^top to the constant map at the
  point of O. Together they give a based map from the homotopy cofibre C of (𝒳∖Z)^top → 𝒳^top
  to (BU × ℤ, O), well defined up to based homotopy. Put H^*(𝒳, 𝒳∖Z; ℚ) = H̃^*(C; ℚ), the
  relative cohomology of the mapping-cylinder pair (AlgebraicTopology §4.5); for 𝒳 a scheme it is
  the relative singular cohomology of (𝒳^an, (𝒳∖Z)^an). For k ≥ 1, ch^Z_k(I) ∈ H^(2k)(𝒳, 𝒳∖Z; ℚ)
  is the pullback of the universal ch_k ∈ H^(2k)(BU × ℤ; ℚ) = H^(2k)(BU × ℤ, O; ℚ) (a point has no
  cohomology in positive degrees), the k-th Newton polynomial in the universal Chern classes of 4.5
  divided by k!. It maps to ch_k(I) ∈ H^(2k)(𝒳; ℚ). No compactness of 𝒳^an or of Z is used.
- **Descendent operators.** H_* is Borel–Moore homology with ℚ-coefficients. For γ ∈ H^*(X; ℚ) and
  k ≥ 0, τ_k(γ) : H_*(M) → H_*(M) sends c to
  (−1)^(k+1)(π_M|_Z)_*(ch^Z_(k+2)(I)·π_X^*γ ∩ π_M^*c). Here π_M^* is the flat pullback of Borel–Moore
  homology (MixedHodgeModulesAndIrregularHodgeTheory §1.7), the cap product with a class supported
  on Z lands in H_*(Z), and π_M|_Z is proper.
- **Stacks.** For M a stack, the operator is computed on the approximations of 4.5. Over an
  approximation B_N of M, 𝒳_N = 𝒳 ×_M B_N and Z_N = Z ×_M B_N are separated schemes of finite
  type, Z_N is proper over B_N, and I, its trivialisation and π_X pull back. ch^Z pulls back along
  the map of pairs (𝒳_N^an, (𝒳_N ∖ Z_N)^an) → (𝒳^top, (𝒳 ∖ Z)^top). The formula on B_N uses flat
  pullback along 𝒳_N → B_N, the cap product and proper pushforward along Z_N → B_N, which commute
  with smooth pullback, so 4.5 gives an operator on H_*(M), independent of the choices.
- **Invariants.** Descendent invariants are deg(Π_i τ_(k_i)(γ_i) ∩ [M]^vir) for a virtual class
  [M]^vir.
- **Sign conventions.** For stable pairs, ch_(k+2)(I•) = −ch_(k+2)(𝔽) for the universal sheaf 𝔽,
  since ch_(≥1)(O) = 0. Papers writing π_*(ch_(k+2)(𝔽)·π_X^*γ ∩ π^*c) differ from τ_k(γ) by (−1)^k.

*Needs:* 4.5 (realisation, Chern classes, Borel–Moore homology of stacks, operations on
approximations), 11.1; TopologicalKTheory T1.6a and T1.6d (the carrier BU × ℤ);
CharacteristicClasses C3.2 (Chern classes of bundles), C3.4 (the universal classes on BU(r) and
their stabilisation, through 4.5), C6.2 (ch_k as the Newton polynomial in the Chern classes divided
by k!);
MixedHodgeModulesAndIrregularHodgeTheory §1.2 (dualizing complexes, supports and proper
pushforward), §1.7 (flat pullback on Borel–Moore homology); AlgebraicTopology §4.5 (mapping
cylinders and the mapping-cone comparison), Layer 6 (relative cohomology and cap products).

**Checks.**

- For 𝒳 = M × X, π_M^*c = c × [X]. τ₀(1) = 0: ch₂(I) lies in H⁴, and integration over the fibre X
  lowers degree by 6, landing in H^(−2) = 0.
- For ideal sheaves of curves of class β and a divisor class D, ch₂(I) = −β fibrewise, so τ₀(D)
  acts as multiplication by (−1)¹(−D·β) = D·β.
- τ_k(γ) is linear in γ.
- For M = B𝔾_m, 𝒳 = B𝔾_m × X, I pulled back from a perfect complex F on X and Z = 𝒳, each
  approximation B_N is a projective space ℙ and 𝒳_N = ℙ × X. Only the degree-6 part of
  ch_(k+2)(F)·γ survives the pushforward, so τ_k(γ) is multiplication by
  (−1)^(k+1)∫_X ch_(k+2)(F)·γ on H_*(B𝔾_m), the same for every approximation.
- For M = 𝔸¹, 𝒳 = 𝔸¹ × X, Z = 𝒳 and I pulled back from a perfect complex F on X, neither
  𝒳^an = ℂ × X^an nor Z is compact. Here 𝒳∖Z is empty, C is 𝒳^top with a disjoint base point, and
  ch^Z_k(I) = ch_k(I) = pr_X^*ch_k(F). The class [𝔸¹] spans H^BM_2(𝔸¹) = ℚ (ordinary H_2(ℂ) is 0),
  π_M^*[𝔸¹] = [𝔸¹ × X], and τ_k(γ) multiplies [𝔸¹] by (−1)^(k+1)∫_X ch_(k+2)(F)·γ.
- Enlarging Z to a closed Z′ ⊇ Z, still proper over M, does not change τ_k(γ): ch^Z maps to ch^(Z′)
  under H^*(𝒳, 𝒳∖Z) → H^*(𝒳, 𝒳∖Z′), and the pushforwards from Z and Z′ agree.

### Examples

- The pair (O_C(D), s_D) on a smooth curve C is a stable pair with cokernel O_D.
- O_C^(⊕2) on a surface has Fitting support 2C.
- On a Calabi–Yau threefold, τ₀(D) acts on ideal sheaves of curves of class β by D·β.

### Dependencies

Layer 11 depends on Layers 4 and 5, SchemeAndStackFoundations, EnhancedDerivedSheaves, Tau Ceti,
TopologicalKTheory, CharacteristicClasses, MixedHodgeModulesAndIrregularHodgeTheory,
and AlgebraicTopology.

## Downstream consumers

- A roadmap proving the theorems of Donaldson–Thomas theory cites these sections for its
  definitions: the gluing theorems for the DT perverse sheaf, the integration map, wall-crossing,
  integrality, the DT/PT and GW/DT correspondences, Virasoro constraints, and PBW and purity
  theorems for Hall algebras.
- Roadmaps on geometric stability conditions on threefolds and on Joyce's invariants can cite
  Layers 5 and 6.
- Roadmaps on motivic wall-crossing and cluster transformations can cite 10.4 for examples.
- Behrend-weighted Euler characteristics of moduli spaces with symmetric obstruction theories are
  built on 1.1.

## Scope and ownership

**Owned here.** Constructible functions on Artin stacks and their weighted Euler characteristics;
the local Euler obstruction and the Behrend function; critical loci and Milnor fibres; the sheaf
S_X, d-critical loci and stacks, their canonical bundles and orientations; Bussi's structure on
complex Lagrangian intersections, with complex symplectic manifolds and complex Lagrangians;
perverse sheaves twisted by ℤ/2-bundles, the perverse sheaf of vanishing cycles, the DT perverse
sheaf on schemes and stacks; moduli of pseudo-perfect modules, heart substacks, quiver and flag
stacks, framed representations and noncommutative Hilbert schemes; slope stability of quiver
representations and semistable quiver moduli; the stack of perfect complexes with its direct sum,
scalar action, rigidification, components and pairs; topological realisations and Borel–Moore
homology of stacks with operations computed on approximations, and cohomology and pushforward with
perverse coefficients; Joyce's weak stability conditions on abelian categories and their
permissibility, Gieseker stability for pure sheaves of any dimension, tilt stability on threefolds,
Mukai vectors and moduli of semistable objects; stack functions with their virtual-rank
projections and Euler-characteristic quotients, motivic Hall algebras, ε and Joyce–Song invariants;
cohomological Hall algebras of quivers with and without potential and the categorical Hall product;
Lie algebra objects and half Kac–Moody objects in perverse sheaves, and BPS sheaves; graded vertex
algebras and Joyce's vertex algebra; ind-constructible categories and their stacks of objects,
monodromic Grothendieck rings, the motivic Milnor fibre, orientation data, equivariant motivic
functions on objects with their integrals, and the motivic DT invariant; stable pairs with their
admissible and relative variants, the Fitting support morphism and descendent insertions.

**Not stated.** The following are cited where a definition needs them and stated nowhere here:

- existence of d-critical structures on −1-shifted symplectic derived schemes and stacks, of
  orientations and of orientation data;
- the gluing theorems for the DT perverse sheaf and for the motive of a d-critical locus;
- the integration map from the Hall algebra to the quantum torus, wall-crossing formulae and
  integrality;
- the vertex-algebra axioms for Joyce's construction;
- local geometricity of moduli of objects, existence of good moduli spaces, openness of semistability;
- the DT/PT and GW/DT correspondences;
- associativity, PBW, purity and dimensional-reduction theorems for Hall algebras;
- Denef–Loeser rationality;
- construction and projectivity of moduli spaces.

The cohomological Hall algebra of a 2-Calabi–Yau category, whose product uses virtual pullback along
quasi-smooth morphisms of Artin stacks, is outside this roadmap: 8.2 defines BPS sheaves of
2-Calabi–Yau categories through Lie algebra objects, without it. Quasimaps and K-theoretic Hall
algebras beyond the categorical product of 7.2 are outside this roadmap. SchemeAndStackFoundations
§1.22 constructs the underived pushforward of quasi-coherent modules on algebraic stacks, and
QuasicoherentSheavesOnPrestacks §4.2 the pushforward along affine morphisms of prestacks; 7.2
constructs the derived pushforward only along the proper morphisms p of quotient stacks of quiver
representations, through their atlases, and states no general version.

**Related roadmaps.** Virtual classes and the intrinsic normal cone are VirtualFundamentalClass, and
1.1 cites its §5.3. Stability conditions and slicings are BridgelandStability, and 5.2 cites its
tilts. Gieseker stability of torsion-free sheaves is MinimalModelProgramDictionary §7.3, and 5.1
contains it as a special case with an agreement Check. Hall algebras of constructible functions on
moduli of bundles on curves are CountingBundlesAndHallAlgebrasOfCurves §11.5; 6.2 is the motivic
version for any category with a moduli stack and does not use it. Neither 4.2 nor 4.3 states the
character quotients X//_θ G for products of general linear groups (King's GIT construction): 4.2
defines slope stability, takes the good moduli space and cites its identification with King's
quotient (ALP13 Theorem 13.6 with Remark 13.7; DM20 §3.1), and 4.3 cites the reading of
H^(m)_(d,n) as King's quotient of framed representations, from which it takes quasi-projectivity
(REI05 p. 2).

## Exact supplier contracts

### From Mathlib

- `KaehlerDifferential` and its derivation: Ω_U, d and the affine form of S_X (0.3, 2.1).
- `FreeLieAlgebra`: the agreement Check of 8.1.
- `TopCat.toSSet` and singular homology: realisations as homotopy types and H_* (4.5).
- `DerivedCategory`: derived categories of the abelian categories of quasi-coherent modules on
  quotient stacks (7.2).

### From Tau Ceti

- `TauCeti.ComplexAnalyticSpace`: complex analytic spaces and the analytic critical loci of 0.3,
  2.1 and 2.5.
- `TauCeti.PathAlgebra.cyclicDerivative`: cyclic derivatives of potentials (4.2).
- `AlgebraicGeometry.Scheme.Modules.fittingIdeal` and `TauCeti.fittingIdeal`: Fitting ideals of
  quasi-coherent and finite modules (11.2).
- `TauCeti.twistedMonoidAlgebra`: the quantum torus of 10.4.
- `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective`: the sheaf of an injective module over a
  Noetherian ring is flasque (7.2).
- `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper`: higher
  direct images of coherent modules along proper morphisms to locally Noetherian schemes are
  coherent (7.2).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §1.17 quotients; §§1.18–1.21 stacks, algebraic and Deligne–Mumford stacks, inertia, quotient
  stacks and line bundles with a section; §1.22 quasi-coherent modules on stacks; §1.22a flat base
  change of their pushforward (7.2).
- §2.6 quasi-coherent cohomology, with flat base change and the fibre-dimension bound used in 7.2;
  §2.11 the Kummer sequence and the classes of μ_n-torsors; §2.18 derived categories.
- §3.4 divisor classes; §4.14 Hilbert and Quot schemes.
- §5.2 proper pushforward and degree; §5.4 Chern classes; §5.5 normal cones; §5.8 Chern character,
  Todd class and Riemann–Roch; §5.10 surfaces.
- §1.33 good moduli spaces. A quasi-compact quasi-separated morphism φ : 𝔛 → Y from an algebraic
  stack with quasi-compact separated diagonal to a quasi-separated algebraic space is a good moduli
  space when φ is cohomologically affine (§1.22a) and O_Y → φ_*O_𝔛 is an isomorphism (ALP13 §2,
  p. 2353, and Definition 4.1, p. 2362). A good moduli space is surjective and universally closed,
  identifies the K-points of Y with the K-points of 𝔛 up to closure equivalence, and, for 𝔛 locally
  Noetherian, has Y locally Noetherian, preserves coherence and is universal for maps to algebraic
  spaces (ALP13 Theorem 4.16 (i), (ii), (iv), (x), pp. 2367–2368, and Theorem 6.6, p. 2375). The
  quotient of an affine scheme by a linearly reductive group scheme maps to the spectrum of its
  invariants as a good moduli space. Checks: [𝔸¹/𝔾_m] → Spec k is one and [ℙ¹/𝔾_m] → Spec k is not
  (ALP13 Examples 8.2 and 8.4, p. 2380); tame coarse spaces of §1.23 are good moduli spaces (ALP13
  Remark 4.2, p. 2362). Used by 4.2, 5.4, 7.1 and 8.2.
- §5.14 Segre classes of cones and of closed subschemes, for schemes of finite type over a field.
  For a cone C over Z, s(C) = Σ_i q_*(c₁(O(1))^i ∩ [ℙ(C ⊕ 1)]), and s(Z, Y) = s(C_Z Y). For a vector
  bundle, s(E) = c(E)⁻¹ ∩ [Z]; for a regular immersion, s(Z, Y) = c(N)⁻¹ ∩ [Z]. Used by 0.2, whose
  Checks it computes: the double point in 𝔸¹ has s = 2[pt] and a smooth point has s = [pt].

### From TauCetiRoadmap.MixedHodgeModulesAndIrregularHodgeTheory

- §1.2 constructible complexes, the six operations, compactly supported cohomology and Verdier
  duality (Layer 3, 4.5, 8.1, 11.3); §1.3 perverse sheaves, perverse cohomology and intersection
  complexes (Layer 3, 4.5, Layer 8); §1.4 nearby and vanishing cycles with monodromy, pφ_f =
  Rφ_f[−1] (Layer 3).
- §1.6 analytically constructible complexes on Hausdorff complex analytic spaces of finite
  dimension: the six operations for proper maps, Verdier duality, the perverse t-structure, the
  stack property of perverse sheaves, and nearby and vanishing cycles of holomorphic functions,
  agreeing with §§1.2–1.4 on analytifications (BBDJS15 §2.6, p. 17). Used by Layer 3 for analytic
  d-critical loci.
- §1.7 flat pullback on Borel–Moore homology: for a flat morphism f : X → Y of separated complex
  schemes of finite type with fibres of dimension at most d, the trace map gives an orientation
  f^*ℚ_Y[2d] → f^!ℚ_Y and a pullback H^BM_i(Y; ℚ) → H^BM_(i+2d)(X; ℚ). It commutes with proper
  pushforward in cartesian squares, is functorial, is restriction for open immersions and smooth
  pullback for smooth f, and so commutes with smooth pullback (VER76 Théorème 3.1.3 and (3.1.4),
  pp. 129–130; §3.2, (3.2.1)–(3.2.2) and GYS 0–5, pp. 130–132). Used by 4.5 and 11.3.

### From TauCetiRoadmap.EtaleHomotopyTypes

- §5.2 Betti realisation of simplicial varieties.
- §5.4 Betti descent along smooth surjections: for a smooth surjection U → V of complex schemes
  locally of finite type, with V separated and of finite type, the realisation of the Čech nerve of
  U^an → V^an is equivalent to V^an. Used by 4.5, whose targets are affine. Its topological step,
  for a continuous surjection with continuous sections over the members of an open cover and a
  subordinate locally finite partition of unity, makes the augmentation from the fat realisation of
  the Čech nerve a homotopy equivalence; 4.5 applies it to the atlas of a quotient stack.

### From TauCetiRoadmap.QuasicoherentSheavesOnPrestacks

- §1.1 test rings; §1.2 the module functor; §1.4 perfect modules; §2.1 prestacks and their points
  (4.1, 4.5); §7.4 classical quotient stacks, whose bounded-below quasi-coherent derived category is
  that of the quasi-coherent modules of SchemeAndStackFoundations §1.22 for an affine scheme by an
  affine group (7.2).

### From TauCetiRoadmap.VirtualFundamentalClass

- §1.5 normal cones; §5.3 the intrinsic normal cone of Deligne–Mumford stacks (1.1).

### From TauCetiRoadmap.NashBlowups and TauCetiRoadmap.EtaleCohomologyFoundations

- NashBlowups §2.1 the Nash blow-up and Nash cotangent bundle; §2.2 properness (0.2).
- EtaleCohomologyFoundations F.2.5 the lower-shriek functor and compactly supported cohomology on
  torsion coefficients; F.4.2–F.4.3 adic compactly supported cohomology; F.4.5 rational
  coefficients, with finite-dimensional H^i_c on separated schemes of finite type over a separably
  closed field (0.1).

### From TauCetiRoadmap.ComplexComparisonPartII and TauCetiRoadmap.ComplexManifolds

- ComplexComparisonPartII §C-1.1 analytic local models and analytification; §C3.2c algebraicity of
  the stack of coherent sheaves (0.3, 2.1, 4.4, 6.2).
- ComplexManifolds §§7.1–7.5 complex manifolds, holomorphic bundles, the holomorphic cotangent and
  canonical bundles (0.3, 2.1, 2.4, 2.5).

### From TauCetiRoadmap.DGAInfinity, TauCetiRoadmap.DerivedModuleAlgebra and TauCetiRoadmap.EnhancedDerivedSheaves

- DGAInfinity Layer 1 (§1.2 dg categories, §1.3 dg modules), §2.3 A∞-categories, §3.4 minimal
  models, §5.5 perfect modules, §9.2 Calabi–Yau structures (4.1, 10.1).
- DerivedModuleAlgebra Layer 4 perfect complexes (4.1).
- EnhancedDerivedSheaves E1.3 and E1.8 enhanced and quasi-coherent derived categories;
  E5:animation.1–E5:animation.4 animated rings; E5:presentability.3 Verdier quotients (4.1, 7.2,
  11.1).

### From TauCetiRoadmap.BridgelandStability and TauCetiRoadmap.EtaleDualityAndPerverseSheaves

- BridgelandStability §0.1 slicings and phases, §1.2 t-structures of a slicing, §2.2 pre-stability
  conditions, §3.1 the support property and stability conditions, §7.1 tilts, §7.2 tilting
  stability conditions (5.2, 5.4, 10.4).
- EtaleDualityAndPerverseSheaves §2.3 torsion pairs and tilted t-structures (5.2).

### From TauCetiRoadmap.MinimalModelProgramDictionary

- §7.3 Gieseker stability of torsion-free sheaves on normal projective varieties, for the agreement
  Check of 5.1.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry and its Part II

- AlgebraicModuliForArithmeticGeometry §5.1 rigidification of an algebraic stack locally of finite
  presentation along a closed subgroup of the inertia, flat and finitely presented over it; §7.3
  Picard stacks (4.4, 5.4).
- AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2 numerical classes and Néron–Severi groups,
  §1.7 ampleness (5.2, 5.3).

### From other roadmaps

- AlgebraicTopology Layers 2 and 6 singular homology, cohomology, cap products and duality (4.5,
  7.1, 11.3), with the Milnor sequence of §6.0 (4.5); §4.5 mapping cylinders and the comparison of
  a pair with its mapping cone (11.3).
- Orbifolds §4.3 the barycentric method of realisation descent for the Čech nerve of a numerable
  surjective submersion, from local sections and a subordinate partition of unity, which
  EtaleHomotopyTypes §5.4 states for continuous surjections; §4.9 the lemma on proper simplicial
  spaces (4.5).
- CharacteristicClasses C1.1b the universal principal bundle EG → B_join(G) of a Hausdorff
  topological group, with vanishing homotopy groups of EG, principal charts and a locally finite
  partition of unity on B_join(G) (4.5); C3.2 Chern classes of bundles and the normalisation of c₁,
  C3.4 the universal rings H^*(BU(r); ℤ) = ℤ[c₁, …, c_r] and their stabilisation, which give the
  universal classes on BU × ℤ, C5.2 Borel's theorem, C6.2 the Chern character (4.5, 9.2, 11.3).
- TopologicalKTheory T1.6a the stable Grassmannian carrier BU with its finite-rank stages BU(r),
  T1.6d its integer components, BU × ℤ (4.5, 11.3). The comparison of maps to BU × ℤ with K-groups
  of bundles (T2.1, compact bases) is not used.
- AlgebraicVectorBundles §§3.1–3.2 determinants (2.4, 10.3).
- ComplexKahlerGeometry §1.3 the exterior derivative of type forms and their pullback along
  holomorphic maps, §2.5 the sheaves of holomorphic p-forms (2.5).
- QuiverRepresentations §0.1 path algebras, §1.1 representations, §4.1 Ext and Euler forms (4.2,
  7.1).
- ZigzagPreprojective §6.1 potentials and Ginzburg algebras (4.2).
- GrothendieckEulerForms §5.4 Ext-Euler values, §5.8 comparison with the Ringel form for acyclic
  quivers, §7.2 numerical Grothendieck groups (6.4, 7.1).
- SchemeKTheoryOperations §1.3 perfect objects (4.4).
- K3Surfaces §0.1 algebraic K3 surfaces (5.3).
- MotivesAndAlgebraicCycles §4.20 the scissor ring (6.1, 10.2); §1.7 motives modulo an adequate
  relation and §2.3 homological equivalence, for the fibres of the constructible families of
  motives that define the quotient D̄^μ (10.4).
- JetSchemesAndArcSpaces §4.1 jet schemes (10.2).
- ScatteringDiagrams §0.3 completions, §4.3 quantum coefficients (10.4).
- AffineLieAlgebras §A6.1 formal vertex algebras (9.1).
- ReductiveGroups §7.1 maximal tori; GroupSchemesOverABase §3.5 centralisers, normalisers and Weyl
  groups of tori (6.1).
- StablePeriodicCurved §2.4 singularity categories, Layer 7 matrix factorisations (7.2).

## References

Numbering and page references are those of the versions recorded in the manifest.

- [AHLH23] Jarod Alper, Daniel Halpern-Leistner, Jochen Heinloth, *Existence of moduli spaces for algebraic stacks*, Inventiones mathematicae, volume 234, pages 949-1038, (2023), arXiv:1812.01128v5.
- [ALP13] Jarod Alper, *Good moduli spaces for Artin stacks*, Annales de l'Institut Fourier 63 (2013), no. 6, 2349-2402, doi:10.5802/aif.2833.
- [BBBJ15] Oren Ben-Bassat, Christopher Brav, Vittoria Bussi, Dominic Joyce, *A 'Darboux Theorem' for shifted symplectic structures on derived Artin stacks, with applications*, Geom. Topol. 19 (2015) 1287-1359, arXiv:1312.0090v3.
- [BBDJS15] Christopher Brav, Vittoria Bussi, Delphine Dupont, Dominic Joyce, Balázs Szendrői, *Symmetries and stabilization for sheaves of vanishing cycles*, Journal of Singularities 11 (2015), 85-151, arXiv:1211.3259v4.
- [BEH09] Kai Behrend, *Donaldson–Thomas invariants via microlocal geometry*, arXiv:math/0507523v2.
- [BLM24] Arkadij Bojko, Woonam Lim, Miguel Moreira, *Virasoro constraints on moduli of sheaves and vertex algebras*, Inventiones mathematicae 236 (2024), arXiv:2210.05266v2.
- [BM14] Arend Bayer, Emanuele Macrì, *Projectivity and Birational Geometry of Bridgeland moduli spaces*, arXiv:1203.4613v2.
- [BMT14] Arend Bayer, Emanuele Macrì, Yukinobu Toda, *Bridgeland Stability conditions on threefolds I: Bogomolov–Gieseker type inequalities*, arXiv:1103.5010v2.
- [BRI12] Tom Bridgeland, *An introduction to motivic Hall algebras*, arXiv:1002.4372v1.
- [BUS19] Vittoria Bussi, *Categorification of Lagrangian intersections on complex symplectic manifolds using perverse sheaves of vanishing cycles*, arXiv:1404.1329v1.
- [DAV24] Ben Davison, *Purity and 2-Calabi–Yau categories*, Inventiones mathematicae 238 (2024), arXiv:2106.07692v5.
- [DHSM] Ben Davison, Lucien Hennecart, Sebastian Schlegel Mejia, *BPS Lie algebras for totally negative 2-Calabi–Yau categories and nonabelian Hodge theory for stacks*, arXiv:2212.07668v3.
- [DHSMB] Ben Davison, Lucien Hennecart, Sebastian Schlegel Mejia, *BPS algebras and generalised Kac–Moody algebras from 2-Calabi–Yau categories*, arXiv:2303.12592v5.
- [DL01] J. Denef, F. Loeser, *Geometry on arc spaces of algebraic varieties*, arXiv:math/0006050v1.
- [DM20] Ben Davison, Sven Meinhardt, *Cohomological Donaldson–Thomas theory of a quiver with potential and quantum enveloping algebras*, arXiv:1601.02479v5.
- [FT24] Soheyla Feyzbakhsh, Richard P. Thomas, *Rank r DT theory from rank 0*, Duke Math. J. 173, no. 11 (2024), 2063-2116, arXiv:2103.02915v3.
- [GRO19] Jacob Gross, *The homology of moduli stacks of complexes*, arXiv:1907.03269v3.
- [GS26] Sam Gunningham, Pavel Safronov, *Deformation quantization and perverse sheaves*, Duke Math. J. 175, no. 6 (2026), 1067-1161, arXiv:2312.07595v3.
- [HAI24] Fabian Haiden, *3-d Calabi–Yau categories for Teichmüller theory*, Duke Math. J. 173, no. 2 (2024), 277-346, arXiv:2104.06018v3.
- [JOY06] Dominic Joyce, *Constructible functions on Artin stacks*, Journal of the London Mathematical Society 74 (2006), 583-606, arXiv:math/0403305v7.
- [JOY07A] Dominic Joyce, *Configurations in abelian categories. II. Ringel–Hall algebras*, arXiv:math/0503029v4.
- [JOY07B] Dominic Joyce, *Motivic invariants of Artin stacks and 'stack functions'*, arXiv:math/0509722v4.
- [JOY07C] Dominic Joyce, *Configurations in abelian categories. III. Stability conditions and identities*, arXiv:math/0410267v6.
- [JOY15] Dominic Joyce, *A classical model for derived critical loci*, Journal of Differential Geometry 101 (2015), 289-367, arXiv:1304.4508v3.
- [JOY21] Dominic Joyce, *Enumerative invariants and wall-crossing formulae in abelian categories*, arXiv:2111.04694v1.
- [JS12] Dominic Joyce, Yinan Song, *A theory of generalized Donaldson–Thomas invariants*, arXiv:0810.5645v6.
- [KS08] Maxim Kontsevich, Yan Soibelman, *Stability structures, motivic Donaldson–Thomas invariants and cluster transformations*, arXiv:0811.2435v1.
- [KS11] Maxim Kontsevich, Yan Soibelman, *Cohomological Hall algebra, exponential Hodge structures and motivic Donaldson–Thomas invariants*, arXiv:1006.2706v2.
- [LIE06] Max Lieblich, *Moduli of complexes on a proper morphism*, J. Algebraic Geom. 15 (2006), no. 1, 175-206, arXiv:math/0502198v2.
- [LW15] Jun Li, Baosen Wu, *Good degeneration of Quot-schemes and coherent systems*, arXiv:1110.0390v1.
- [MR24] Davesh Maulik, Dhruv Ranganathan, *Logarithmic Donaldson–Thomas theory*, Forum of Mathematics, Pi 12 (2024), arXiv:2006.06603v4.
- [MSY25] Davesh Maulik, Junliang Shen, Qizheng Yin, *Perverse filtrations and Fourier transforms*, Acta Mathematica 234 (2025), no. 1, arXiv:2308.13160v3.
- [NES25] Denis Nesterov, *Quasimaps to moduli spaces of sheaves*, Forum of Mathematics, Pi 13 (2025) e12, arXiv:2111.11417v3.
- [PAD23] Tudor Pădurariu, *K-theoretic Hall algebras for quivers with potential*, arXiv:1911.05526v1.
- [PT09] R. Pandharipande, R. P. Thomas, *Curve counting via stable pairs in the derived category*, Invent. Math. 178 (2009), 407–447, arXiv:0707.2348v5.
- [PT24C3] Tudor Pădurariu, Yukinobu Toda, *Categorical and K-theoretic Donaldson–Thomas theory of ℂ³ (part I)*, Duke Math. J. 173, no. 10 (2024), 1953-2018, arXiv:2207.01899v2.
- [PTK3] Tudor Pădurariu, Yukinobu Toda, *Quasi-BPS categories for K3 surfaces*, Forum of Mathematics, Pi 14 (2026), arXiv:2309.08437v1.
- [REI05] Markus Reineke, *Cohomology of non-commutative Hilbert schemes*, arXiv:math/0306185v2.
- [TV07] B. Toën, M. Vaquié, *Moduli of objects in dg-categories*, arXiv:math/0503269v5.
- [VER76] Jean-Louis Verdier, *Classe d'homologie associée à un cycle*, Astérisque 36–37 (1976), 101–151.
