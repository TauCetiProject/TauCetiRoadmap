# Roadmap: (φ,Γ)-modules, Herr complexes and local Iwasawa cohomology

**Summary.** Let `K` be a p-adic field with perfect residue field and `Γ_K=Gal(K(μ_{p^∞})/K)`. A continuous p-adic
representation of the absolute Galois group of K can be traded for a (φ,Γ_K)-module: a module over a ring
of Laurent series with a Frobenius φ and a commuting action of Γ_K. Galois cohomology then becomes the
cohomology of small complexes. This roadmap makes that dictionary work integrally and in families,
over the Robba ring of K and its relative version over A, where A is a possibly nonreduced
`ℚ_p`-affinoid algebra. The Herr complex `M→M⊕M→M` has differentials built from `φ−1` and `γ−1`, where γ
topologically generates Γ_K modulo its p-primary torsion. Its ψ version replaces φ by a left inverse ψ.

The first main theorem is pure algebra, and it is the one `Suggested.lean` states. Let R be a perfect ring
of characteristic p and n ≥ 1. A finitely presented module over the truncated Witt vectors `W_n(R)` that is
flat over `ℤ/p^n` and has an invertible Frobenius linearization is projective, with no constant-rank
hypothesis. Beside it the roadmap proves the Artin–Schreier–Witt equivalence between finite projective
`W_n(R)`-modules with invertible Frobenius linearization and finite locally free `ℤ/p^n`-sheaves on the
étale site of Spec R.

The second theorem says that the Herr complex over the completed coefficient ring computes
Galois cohomology over the general p-adic base, for finite p-primary modules, lattices and rational
representations. The passage to overconvergent and Robba rings uses the coefficient-ring comparisons
specified below; the affinoid-family comparison is stated on its finite-local-field base. The roadmap then treats every finite projective
(φ,Γ_K)-module M over the relative Robba ring, étale or not. For finite `K/ℚ_p`, its Herr complex is perfect over A of
amplitude [0,2], with Euler characteristic `−[K:ℚ_p]·rank(M)` on each connected component; for the
trivial line over K, `h¹=[K:ℚ_p]+1`. Cup product gives a duality `Cφ,γ(M^∨(1)) ≃ RHom_A(Cφ,γ(M),A)[−2]`,
and the complex commutes with derived base change along every map of affinoid algebras.

The third theorem concerns local Iwasawa cohomology. The arithmetic comparison, finiteness and image theorems below are stated on their finite-local-field domain. For T a finite Galois module of p-power order or a
Galois-stable finite free lattice over the valuation ring of E, it is defined without period rings or ψ, as
the derived inverse limit of the Galois cochains of T over `K(μ_{p^n})` along corestriction. It is
computed by the two-term complex `ψ−1: D(T)→D(T)` in degrees 1 and 2, where D(T) is the étale
(φ,Γ_K)-module of T. In particular `H¹_Iw(K,T) ≅ D(T)^{ψ=1}`. For M as in the second theorem, the ψ
complex is perfect over the analytic functions on the characters of Γ_K with coefficients in A. Its
amplitude is [0,2], not [1,2], since its `H¹` may have torsion.

The last theorem takes finite `K/ℚ_p` and concerns families over a reduced rigid analytic space X over E with irreducible connected
components. A triangulation of a (φ,Γ_K)-module over X is a filtration stable under φ and Γ_K, with
finite projective quotients and graded pieces `R(δ_i)⊗L_i`, for continuous characters δ_i of `K^×`
with values in the invertible functions on X and line bundles L_i. Let M of rank d be strictly trianguline, with ordered
parameters `δ₁,…,δ_d`, at a set of closed points dense on some admissible affinoid cover. After a proper
birational map `X′→X` with X′ reduced, M acquires a unique coherent stable flag whose graded pieces embed
in `R(δ_i)⊗L_i` with cokernels locally killed by a power of t. Off a closed bad locus disjoint from the
preimage of the dense set, the flag is a saturated strict triangulation with exactly these parameters. For
a smooth curve no modification is needed.

The roadmap builds on NoncommutativeAndEquivariantIwasawa for the field theory: the Robba rings, the
equivalence with Galois representations and the slope filtration. PadicPeriodRings provides Fontaine's
period rings, and ColemanPowerSeries provides ψ on `ℤ_p[[π]]`. SelmerIwasawaCohomology builds its global
theory on the local Iwasawa results, and LocalGaloisDeformationRings uses Herr cohomology with finite
Artinian coefficients.

Layer 0 treats Frobenius descent and compact cochains. Layer 1 extends the field theory to integral,
relative and equivariant modules. Layer 2 constructs ψ on modules and analytic coefficient rings for Γ_K.
Layer 3 forms the Herr comparisons. Layer 4 proves finiteness, first over fields, then perfectness and
derived base change in families. Layer 5 builds the Iwasawa tower and its comparisons, and an all-level
exponential-image criterion. Layers 6 and 7 give Wach coordinates and global triangulations; Layer 6 also
compares Wach modules with `D_cris` over the open disc and proves Wach's crystallinity criterion. Each result's
Needs clause separates its inputs from later consequences.

## Conventions

Fix a prime `p`, a p-adic field `K` in the sense of PadicPeriodRings (complete discretely valued,
mixed characteristic, perfect residue field), a separable closure, `K_∞ = K(μ_{p^∞}), H_K = Gal(K̄/K_∞)`, and
`Γ_K = Gal(K_∞/K)`. The all-component construction uses `Γ=Γ_{ℚ_p}` and the stabilizer
`Γ_K`; ordinary single-component module actions, including those called `Γ` actions, are actions of `Γ_K`.
Finite coefficient fields `E/ℚ_p` and their valuation rings `O_E` are distinguished from a
possibly nonreduced `ℚ_p`-affinoid algebra `A`. On the general base retain `K⊗_{ℚ_p}E`
without choosing labelled components. Embedding-labelled constructions use finite `K/ℚ_p`
and `E` containing its embeddings. The field realization and compatible field-radius models of
§§1.0, 1.2 and 5.6a use the general base. The affinoid-family comparison and the local-field
arithmetic theorems of Layers 2–5 use finite `K/ℚ_p` when they invoke the KPX cohomology package,
finite local Tate duality or a finite-local-field character space. The finite-generation and tower-limit
arguments of §5.1 use finite `K/ℚ_p`, and the all-level image criterion of §5.7 uses `K=ℚ_p`.
The named cochain constructions, the completed-coefficient Herr comparison (§3.4.1) and §5.7’s imported boundary use the general base.
The rank-one and triangulation applications in Layer 7 use finite `K/ℚ_p`.
Tensor products of analytic coefficient spaces are separated completed projective tensor products; algebraic
tensor products are written without a hat. Finite projective modules need not be free or have the same rank on
distinct connected components.

Write `R_K` for the Robba ring and `R_{A,K}` for its relative version. Superscripts `[s,r]` and `r` denote
closed annulus and outer-radius models in the radius convention of KPX. Frobenius maps the annulus `[s,r]` to
`[s/p,r/p]`. In the unramified coordinate `π`, `φ(π) = (1+π)^p−1` and `γ(π) = (1+π)^{χ(γ)}−1`. For ramified
`K` the coefficient field `F′_K` of the norm-field construction is not silently identified with `K₀`.
Frobenius on its coefficients is the Witt Frobenius. A `φ`-module has an invertible linearization, not
necessarily a bijective semilinear operator on its underlying module.

All complexes are cohomological. The signed Herr complex is

```text
Cφ,γ(M): M → M ⊕ M → M,
d⁰(x) = ((φ−1)x,(γ−1)x),
d¹(a,b) = (γ−1)a − (φ−1)b,             degrees 0,1,2.
Cψ,γ(M) has φ replaced by ψ.
Cψ(M): M --(ψ−1)--> M,                degrees 1,2.
```

Finite torsion invariants are understood before forming the rational Herr complex. Unless explicitly changed,
`Δ_K` is the **p-primary** torsion subgroup of `Γ_K`, as in KPX, and `γ_K` generates `Γ_K/Δ_K` topologically.
Thus `Δ_K` is trivial for odd `p`; the procyclic quotient can still have prime-to-p torsion. A convention
using all finite torsion is compared explicitly below. At `p=2`, integral statements use finite-group derived
invariants, never division by two.

Local reciprocity sends a uniformizer to geometric Frobenius when it is used to label rank-one characters. The
cohomological invariant is normalized by the arithmetic unramified character: `χ_ur ∪ κ(p)` has invariant `+1`
over `ℚ_p`, and reversing the two degree-one classes changes the sign. The Tate basis of `R_K(r)` satisfies
`φ(e)=e` and `γ(e)=χ(γ)^r e`; its crystalline basis `t^{−r}e` has `φ`-eigenvalue `p^(−r)`. This distinguishes
the character `x|x|` from the character `x` of `ℚ_p^×`. Hodge–Tate weights use the convention in which
`ℚ_p(1)` has weight `−1`; algebraic character exponents below have the opposite Sen-label convention when
appropriate.

## Layer 0: Frobenius algebra and finite descent

### 0.1 Linearized Frobenius modules

For a commutative ring `S` and a unital endomorphism `σ`, define a linearized Frobenius module over (S,σ) as an S-module `M` with an
S-linear isomorphism `L:S⊗_{S,σ}M ≅ M`. Its semilinear map is `F(m)=L(1⊗m)`. Define morphisms of Frobenius modules by the
square commuting with `L`, and finite, finite-projective and finite-free full subcategories by the underlying
module property. Construct tensor, unit and dual for finite projectives.  No inverse to `σ` is required. Source: KL-I Convention 1.5.1, p.24. *Needs:* native tensor products
and finite projectivity.

**API.**

- For L and F as above, L(s⊗m)=sF(m), with the balancing relation sσ(a)⊗m=s⊗am; hence F(am)=σ(a)F(m).
- Two morphisms agree when their underlying module maps agree; a morphism intertwines L exactly when it
  intertwines F.
- For finite projectives, F on a tensor is F_M⊗F_N; evaluation on the dual satisfies
  ev(F_dual(f),F_M(m))=σ(ev(f,m)). Scalar change along a ring map commuting with Frobenius preserves these
  operations.

**Checks.**

- For S=𝔽₃[U], the balancing relation gives `L(1⊗U)=U³` and `L(U⊗1)=U`;
  confusing the linearization with the semilinear map would lose the latter value.
- For `σ=id` on a field, the datum is exactly an invertible linear operator, and the identity module is the
  tensor unit.
- For `S=𝔽_p[U], σ(U)=U^p`, the standard module has invertible linearization although `F` is not surjective on
  `S`: `U` is not in its image.
- A zero semilinear operator on a nonzero module fails the linearization condition; the zero module itself is
  allowed and is finite projective of rank zero.

### 0.2 Free covers and Frobenius cohomology

For every finitely generated `φ`-module `M`, construct a finite free Frobenius cover: a `φ`-equivariant surjection `P→M` with
P finite free. If `M` is finite projective, its kernel `N` is finite projective and `0→N→P→M→0` splits on
underlying S-modules. In KL-I Lemma 1.5.2 and Corollary 1.5.3, p.24, the matrix correction must clear the
top-left block as corrected in KL-II Appendix A, p.189; an arbitrary complementary matrix does not define an
invertible Frobenius on the cover.  A `φ`-equivariant splitting is not asserted.
*Needs:* §0.1 linearization and morphisms; native kernels, cokernels and skew polynomial modules.

Define the Frobenius cohomology complex of M as `[M --(F−1)→ M]` in degrees 0,1, over the fixed scalar ring `S^{σ=1}`.
Prove the identification of H⁰ with fixed vectors and the identification of H¹ with the cokernel, vanishing outside 0,1, and the Ext interpretation using the skew
ring `S{F}`, with `Fa=σ(a)F`. The unit module has the length-one skew resolution whose map is right
multiplication by `F−1` on left modules. It is this orientation that gives the displayed differential. Source:
KL-I Definition 1.5.4 and Remarks 1.5.5–1.5.6, pp.24–25. The differential is generally not S-linear. The
supplied semilinear scalar formula gives this scalar restriction.
*Needs:* §0.1 linearization and morphisms; native kernels, cokernels and skew polynomial modules.

**API.**

- The cover projection commutes with F and has kernel N; if M is projective its underlying exact sequence
  splits.
- In degrees 0 and 1 the Frobenius complex has respectively ker(F−1) and coker(F−1), with their actual
  inclusion and quotient maps; all other cohomology vanishes.

**Checks.**

- An already free `M` admits the identity cover with zero kernel; the zero module admits a rank-zero cover.
- For `σ=id` and `F=id`, the complex has `H⁰=M` and `H¹=M`, not just the fixed part in degree zero.
- On `𝔽_p[U]` with Frobenius, `(F−1)(U)=U^p−U`, whereas `U(F−1)(1)=0`; this disproves S-linearity.
- A nonsplit extension of `φ`-modules must not acquire a `φ` splitting merely because its underlying
  projective-module sequence splits.

### 0.3 Idempotents and finite Witt bases

For a perfect `𝔽_p`-algebra `R`, construct the fixed-scalar idempotent decomposition: the unique orthogonal idempotents
`(e_i)_{i∈𝔽_p}` summing to one with `x=Σ i e_i` for every `x` with `x^p=x`. This describes the fixed ring on
disconnected bases as locally constant `𝔽_p`-valued functions, not as the diagonal copy of `𝔽_p`. Source: KL-I
Lemmas 3.1.3–3.1.4, pp.65–66.
*Needs:* §0.1; Mathlib Witt vectors, idempotents and polynomial algebras; the fixed-basis equations and their Jacobian.

For `n,a≥1` and a finite-projective `W_n(R)`-module with invertible `φ^a`-linearization, construct the
finite étale **basis torsor** of `φ^a`-fixed bases. Work on constant-rank clopens and impose determinant
invertibility on tuples of solutions. Its faithfully finite étale coordinate algebra trivializes the module.
Source: KL-I Lemma 3.2.6, pp.73–74, with the projective-basis correction in KL-II Appendix A, p.189.  Prove fixed-basis lifting: for `1≤m≤n`, a selected
`φ^a`-fixed basis modulo `p^m` lifts to such a basis modulo `p^n` after a further faithfully finite étale
cover, with reduction equal to that selected basis.
*Needs:* §0.1; Mathlib Witt vectors, idempotents and polynomial algebras; the fixed-basis equations and their Jacobian.

**API.**

- For x^p=x, the orthogonal idempotents are unique; restriction to a clopen and any perfect-ring
  homomorphism carry them to the decomposition of the image of x.
- For a finite-projective Witt module, the fixed-basis torsor is faithfully finite étale and its
  tautological tuple is an invertible fixed basis; base change preserves that basis.
- For 1≤m≤n, reduction takes a fixed basis to a fixed basis, and every selected basis modulo p^m lifts after
  a further faithfully finite étale cover.

**Checks.**

- On a connected nonzero perfect `R, x^p=x` gives exactly `p` scalar choices. On `R=𝔽_p×𝔽_p` it gives `p²`
  choices.
- For `x=(0,1)`, its two nonzero idempotents are (1,0) and (0,1); diagonal scalar replacement fails.
- A standard rank-one `φ`-module is trivialized by its standard fixed basis; the zero vector solves the fixed
  equation but is excluded from the basis torsor.
- Over `𝔽_p×𝔽_p`, a module of ranks one and two is handled by separate clopens, not a single square
  determinant of an assumed global rank.
- Lifting a chosen fixed basis from `W₁` to `W₂` must recover that tuple modulo `p`; existence of an unrelated
  fixed basis does not test the truncation assertion.

### 0.4 Finite local-system descent and projectivity

For `n≥1` and perfect `R` over `𝔽_p`, prove the Artin–Schreier–Witt equivalence: finite locally free `ℤ/p^nℤ` sheaves on the
étale site of Spec `R` correspond to finite-projective `W_n(R) φ`-modules. For `a≥1` the `φ^a` version with
constant `ℤ_{p^a}/p^n` coefficients requires `R` to be an `𝔽_{p^a}`-algebra; use the same fixed-basis descent
with that coefficient ring. Without this extra base structure the `φ^a`-fixed coefficient sheaf need not be
constant. Construct the inverse by fixed sections after the basis torsor and faithfully flat descent.
Transport its cocycle to the native module-descent comonad. Prove finite-projective descent for this
faithfully finite étale cover: descend the inverse-transpose cocycle on the dual, together with evaluation and
coevaluation. Their triangle identities descend by faithful flatness; the finite sum representing coevaluation
gives a finite dual basis for the descended module, proving finite projectivity. This restriction, together
with tensor and dual compatibility, is part of the equivalence target. When a finite Galois cover trivializes
the object, descend the tensor product by the diagonal group action, including its action on the Witt
coefficients. Source: KL-I Proposition 3.2.7, p.74, and its KL-II Appendix A correction.
*Needs:* §0.3 fixed-basis torsors and truncation; Mathlib comonadicExtendScalars, tensor duals and finite
presentation.

Prove the projectivity criterion for a finitely presented `W_n(R)`-module which is flat over `ℤ/p^nℤ` and has
invertible Frobenius linearization. The ideal step uses finite generation and `φ(J)=J`, not `φ(J)⊆J`: such an
ideal over perfect `R` is generated by an idempotent. Source: KL-I Lemma 3.2.12 and Proposition 3.2.13,
pp.75–76.
*Needs:* §0.3 fixed-basis torsors and truncation; Mathlib comonadicExtendScalars, tensor duals and finite
presentation.

`Suggested.lean` states `wittProjective_of_flat_phi`, using `truncatedWittFrobenius` on native
truncated Witt vectors. Since R is perfect, invertible linearization is expressed by an additive equivalence
with Frobenius semilinearity; no constant-rank assumption is needed.

**API.**

- On a trivializing cover, fixed sections recover the coefficient local system and the two comparison maps
  satisfy the unit/counit identities.
- For the stated perfect bases and finite locally free objects, descent commutes with tensor, dual, étale
  restriction and Witt truncation.
- Finite projectivity descends along the faithfully finite étale basis cover; a finitely generated ideal J
  with φ(J)=J is generated by an idempotent.

**Checks.**

- The constant rank-d local system yields `W_n(R)^d` with coordinate Frobenius; its fixed sections recover the
  coefficient module. For a>1 over `R=𝔽_p` the `φ^a`-fixed coefficient sheaf has a nontrivial arithmetic
  descent action, so it cannot be replaced by a constant coefficient ring without the stated base extension.
- For `R=𝔽_p×𝔽_p` and the action swapping components, diagonal invariants recover one copy; taking coefficient
  invariants without the tensor action loses the intended descent datum.
- The `W₂`(R)-module `W₂`(R)/p has a Frobenius map but is not `ℤ/p²`-flat, so the projectivity criterion does
  not apply.
- In the perfect closure of `𝔽_p[T], J=(T)` has `φ(J)⊆J` but not equality and is not an idempotent ideal. The
  weakened ideal criterion is false.

### 0.5 Small lattice groups and Lang descent

Let `g⊆M_d(ℚ_p)` be a finite-dimensional algebraic Lie subalgebra, `g_n=g∩p^nM_d(ℤ_p)`. For `n≥2` (or `n≥1`
when `p` is odd), construct the convergent matrix exponential/logarithm comparison between `g_n` and its BCH
group. For `m≥1`, construct the smooth connected unipotent Greenberg group over `𝔽_p` representing the
corresponding quotient of Witt-valued small lattices, denoted the small-lattice Greenberg group G_(n,m). Its central
filtration has additive vector-group quotients. Construct the Lang solution torsor for Frobenius conjugacy
`b↦a^{−1}bφ(a)`: solve successively along that filtration, using Artin–Schreier–Witt covers, and pass to the
complete lattice with the norm estimates for exp/log. Source: KL-I Proposition 3.2.9 and proof, pp.74–75.  The real Banach-Lie theory is not a substitute for this p-adic
construction.
*Needs:* §§0.3–0.4 Artin–Schreier–Witt descent; Mathlib matrix algebra and p-adic norms.

For perfect `R`, prove the Lang classification: `φ-conjugacy` classes in `G_{n,m}(R)` are naturally in
bijection with the pointed set `H¹_ét(Spec R,G_{n,m}(𝔽_p))`, where the coefficient group is finite and
constant. For `b`, the finite étale sheaf of solutions `φ(h)=hb` is a left torsor under `G_{n,m}(𝔽_p)`;
replacing `h` by ha changes `b` to `a⁻¹bφ(a)`. Use inversion to express it as a right torsor if that is the
descent convention. The additive central filtration gives `H¹_ét(Spec R,G_{n,m})=1` on the affine base; hence
extending a constant-group torsor to `G_{n,m}` trivializes it and produces a representative `b`. Prove that
changing this trivialization changes only its `φ-conjugacy` class.  This is
the classification assertion of KL-I Proposition 3.2.9, not merely existence of a solution cover.
*Needs:* §§0.3–0.4 Artin–Schreier–Witt descent; Mathlib matrix algebra and p-adic norms.

**API.**

- On the prescribed small lattice, exp and log are inverse and exp(BCH(X,Y))=exp(X)exp(Y).
- Truncation in m commutes with the central filtration and Lang maps; the solution covers are finite étale.
- For perfect R, two representatives have the same torsor class exactly when they are Frobenius-conjugate;
  b=1 gives the pointed class, compatibly with base change and truncation.

**Checks.**

- A class is trivial exactly when `b=h⁻¹φ(h)` for some `h` over `R` itself; étale local solvability alone does
  not make its class trivial.
- In the strictly upper triangular `2×2` case `X²=0, exp(X)=1+X` and BCH is addition; Lang reduces to the
  additive Witt equation.
- At `p=2` the chosen `n=2` bound is valid, while exp on all `2M_d(ℤ₂)` is not justified by the odd-prime
  convergence argument.
- For `g=0` the group and its Lang torsor are trivial. For nonzero g the torsor parametrizes solutions of the
  Frobenius equation, rather than declaring every `b` equal to one before base change.

### 0.6 Compact continuous complexes and finite descent

For a profinite `G` and a finitely generated `O_E`-module `T` with jointly continuous action, define
the compact Galois complex RΓ(G,T) to be NoncommutativeAndEquivariantIwasawa §F.3's arithmeticContinuousCochains
complex restricted to these coefficients. Its supplied compact-limit comparison identifies it with
`Rlim_m C•_cont(G,T/ϖ^mT)` and continuous cochains into `T`; the latter comparison uses PerfectoidTowers P9.0.
Finite continuous coefficients and finite-dimensional `E` coefficients likewise use §F.3's finite and
rational specializations, with their actual inflation, restriction, corestriction and cup maps. Lattice
independence, cup and trace naturality are supplied by §F.3. Apply the supplied module
Milnor sequence to this coefficient tower as the compact-coefficient Milnor sequence:
`0 → lim¹ H^(i−1) → H^i(Rlim C_m) → lim H^i(C_m) → 0`; omit the `lim¹` term only when the relevant system is
Mittag–Leffler. Retain its projections, connecting maps, cofinality and specified homotopy squares.
Retain the derived coefficient triangles and their ordinary reduction comparison for `O_E`-flat `T`
under this specialization. Sources: NoncommutativeAndEquivariantIwasawa §F.3; Nekovář, *Selmer complexes*,
§§3.7, 4.1.1–4.1.3 and 4.2.1–4.2.9; Stacks Tag 07KY for the Milnor sequence. *Needs:*
NoncommutativeAndEquivariantIwasawa §F.3; ProfiniteCohomology Layers 0–12; PerfectoidTowers P9.0;
DerivedModuleAlgebra §§1.1, S.1 and Tau Ceti's module towers (`TauCeti.ComplexTower.exact_limOneToHomology_homologyToLim`,
`TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`, `TauCeti.ModuleTower.limSubsequenceEquiv`);
native localization; PadicMeasuresIwasawaAlgebras §5.2.

For a profinite `G`, a closed normal subgroup `H`, quotient `Q=G/H` and a finite discrete continuous
`G`-module `F`, the finite-coefficient Hochschild–Serre roof denotes the specialization of
NoncommutativeAndEquivariantIwasawa §F.3's arithmeticHochschildSerre comparison
`RΓ(G,F) ≃ RΓ(Q,RΓ(H,F))` to these coefficients. It is that supplied map, with its quotient-equivariant
bar double-complex realization, homotopy-coherent quotient action (conjugation on raw `H` cochains need
not factor through `Q` as a strict action), coherence homotopies, inflation, restriction, open
finite-index transfer, cup maps, edge maps and five-term sequence; nothing is re-chosen here. The finite
coefficient condition concerns `F`, not the generally infinite groups of cochains.
Sources: NoncommutativeAndEquivariantIwasawa §F.3; NSW, Chapter II §4, Theorem 2.4.1, p.111.
*Needs:* NoncommutativeAndEquivariantIwasawa §F.3 cochains, coherent Hochschild–Serre and duality;
PerfectoidTowers P9.0; DerivedModuleAlgebra §1.1 and Tau Ceti's module towers.

For an open normal subgroup `H` with finite quotient `Q`, construct the compact finite-descent map `RΓ(G,T) ≃ RΓ(Q,RΓ(H,T))` as the finite-quotient application of this derived Hochschild–Serre roof to the imported
cochains, using it modulo `ϖ^m`. Keep the coherent `Q` action before passing to the limit; the result is
the open-normal-subgroup instance of §F.3's compact coefficient-limit comparison restricted to
the compact Galois complex. For a closed normal subgroup `H` with profinite quotient, compact continuous
Hochschild–Serre is §F.3's derived coefficient limit of the finite-coefficient roofs, imported with its
coherent quotient action, spectral sequence and edge maps. Prove finite descent transitivity and open
finite-index transfer for compact finite descent. Sources: NSW, Chapter II §4, Theorem 2.4.1, p.111;
Nekovář, *Selmer complexes*, §§4.1.1–4.1.3; the cochain-limit contracts above. The Banach period version is the
separate target of §3.6; compact descent does not assert exactness of Banach invariants.
*Needs:* NoncommutativeAndEquivariantIwasawa §F.3 cochains, coherent Hochschild–Serre and duality;
PerfectoidTowers P9.0; DerivedModuleAlgebra §1.1 and Tau Ceti's module towers.

For finite `K/ℚ_p`, use NoncommutativeAndEquivariantIwasawa §F.3's arithmeticLocalDuality on finite
`O_E`-lattices and finite-dimensional E-representations, including its evaluation pairing, invariant and Euler
characteristic. The integral pairing uses the compact/discrete Tate dual; after rationalization the dual is
`V^∨(1)`. Coefficient maps, derived tensor cups, restriction and corestriction here are literally the supplied
maps on these coefficients, so their specialization preserves evaluation and the degree-two trace with the
same normalized invariant. ArithmeticGaloisDuality D7's finite-`O_E`/E specialization uses this same API.
Sources: NoncommutativeAndEquivariantIwasawa §F.3; Nekovář, *Selmer complexes*, §§5.2.2–5.2.7.

**API.**

- The coefficient-tower comparison commutes with projections, cups and finite-index transfer; its Milnor
  sequence retains lim¹ unless the cohomology tower is Mittag–Leffler.
- For an open normal H, finite descent is compatible with a second open normal inclusion and with the
  supplied coherent quotient action.
- For finite O_E or E coefficients, specialization of evaluation and the local invariant uses the same
  supplied cochain maps.

**Checks.**

- In the finite-coefficient Hochschild–Serre roof, `H=1` gives the original continuous-cochain complex and `H=G`
  gives the identity comparison with `RΓ(G,F)`; both preserve cups and the identity edge map.
- For the nonsplit extension `1→C_p→C_(p²)→C_p→1` and trivial `F=𝔽_p`, the transgression of the
  identity `C_p→𝔽_p` is nonzero: it is the pushout extension class. Replacing the coherent action by
  the trivial action on a raw `H` cochain complex would incorrectly split this class.
- For `F=0` the bar roof is zero; for finite `G` and `H` it agrees with the finite-group bar comparison,
  and open-subgroup transfers satisfy the supplied restriction/corestriction identities.
- For `T=0` the compact complex and every derived-limit term vanish; for a finite `T` the quotient tower is
  eventually constant and returns its continuous complex.
- For the trivial `T=ℤ_p`, degree-zero cochains recover `ℤ_p`, not `ℚ_p` and not the discrete union of its
  finite quotients. Multiplication by `p` is retained before rationalization.
- For a torsion `T`, derived reduction retains Tor and is not identified with `T/ϖT` alone. For `Q=C₂` and
  `T=𝔽₂` trivial, the bar totalization has `H¹(Q,T)=𝔽₂`; ordinary averaging cannot replace it. For `Q=1`,
  compact finite descent is the identity roof.
- On `ℚ_p`, the ordered pair `χ_ur,κ(p)` has invariant `+1`; exchanging the classes negates it. The same
  normalization is retained under lattice change.
- For `T=O_E` and `f=ϖ`, specialization of the supplied coefficient map multiplies cochains by `ϖ`;
  the compact-limit comparison before rationalization retains the reduction triangle.
- For two degree-one classes, specialization preserves their evaluation cup and its sign under interchange;
  at `ℚ_p` the ordered `χ_ur,κ(p)` invariant is `+1` in the same arithmetic complex.
- For an open subgroup, specialization of corestriction is the same transfer on the same cochains;
  for the identity subgroup inclusion it is the identity map.

### Examples

The non-surjective Frobenius on `𝔽_p[U]` separates linearization from an inverse operator. The disconnected
example separates a fixed scalar from a locally constant fixed section. Together they prevent two tempting
simplifications that would invalidate finite descent. Small upper triangular matrices give a direct bridge
from an Artin–Schreier equation to the group construction.

### Dependencies

Mathlib tensor and module categories, Witt vectors, and faithfully flat module descent through the stated
comonadic contract; the fixed-scalar and free-cover arguments precede the Witt constructions. The only
Lie-group construction used later is the explicit small p-adic matrix construction of §0.5.

## Layer 1: integral, relative and equivariant realization

Use the field core and construct §§1.0–1.0c before the relative and equivariant variants. The field slope theory uses field
coefficients throughout; the later uniform finiteness argument does not assume such a filtration for affinoid
families.
*Needs:* NoncommutativeAndEquivariantIwasawa §F.3 cochains, coherent Hochschild–Serre and duality;
PerfectoidTowers P9.0; DerivedModuleAlgebra §1.1 and Tau Ceti's module towers (`TauCeti.ModuleTower`,
`TauCeti.ComplexTower`).

### 1.0 Cyclotomic norm fields and field realization

On the supplied cyclotomic norm field and integral étale equivalence, extend coefficients to finite
coefficient algebras by retaining their algebra action on the underlying finite module. For a finite
`O_E`-algebra B and a finite B-module T with continuous B-linear Galois action, apply the supplied integral
functor to T and transport every multiplication endomorphism by B; full faithfulness recovers the same
B-action under the inverse functor. Include finite torsion coefficients before rationalization. Require
compatibility with reduction, tensor products over B, coefficient change and the integral Γ action.
This adds coefficient-algebra actions to the field/lattice contract; the norm field, period embeddings,
étale unit/counit and representation-valued radius models are the supplied objects. Sources: KL-I
Theorems 9.5.4–9.5.6, pp.200–202; CC-1998 §§III.2–III.5; KPX Theorem 2.2.17.
*Needs:* NoncommutativeAndEquivariantIwasawa §F.6.1, with its integral finite-module equivalence;
§0.4 for finite Witt descent; native module categories and tensor products.

**API.**

- For every B-linear equivariant map of finite coefficient modules, the transported map is B-linear and
  commutes with φ and Γ; the supplied unit and counit are B-linear.
- For every ideal I of B, the realization of T/IT is the reduction of the realization of T by I, before
  inversion of p. Coefficient extension commutes with realization whenever the stated finite-module
  categories apply.
- Tensor products over B, duals of finite projective B-modules and finite field restriction/induction
  commute with the supplied realization, retaining the period embeddings and finite-extension trace.

**Checks.**

- The trivial lattice realizes as `A_K⊗O_E`, with its prescribed `φ` and `Γ` action; the inverse functor
  recovers that lattice with its full torsion `Γ` factor.
- For `K=ℚ_p` the cyclotomic parameter gives `φ(π)=(1+π)^p−1`; at p=3 this is `3π+3π²+π³`. The norm-field
  residue is characteristic `p`,
  whereas `A_K` is characteristic zero. Confusing these rings fails reduction.
- For a ramified `K`, retaining `F′_K` and its Frobenius is necessary for the finite-extension trace and
  radius square. The unramified coordinate description alone is not the definition for all `K`.
- A finite torsion representation reduces the integral realization before inversion of `p`; its
  rationalization can vanish without the integral object vanishing.
- The non-surjective scalar Frobenius example in §0.1 still has invertible linearization; the field
  equivalence imposes étaleness, rather than an inverse semilinear operator on every Robba module.
- The supplied unit sends 1 to 1 on the trivial realization and intertwines its annular restriction maps;
  an arbitrary module isomorphism without those equations does not specify the supplied unit map.
- On E(r), it preserves the Tate basis and the period `t^(−r)e_r` with Frobenius `p^(−r)`, for every integer r.
- For a ramified K or E and a finite diagram of radius models, the supplied maps commute after a common
  shrink; changing radius does not replace the norm-field coefficient by K₀.

### 1.0b Field slopes and pure local systems

For a perfect uniform adic Banach algebra `R` in characteristic p, construct the extended Robba annulus over R at [s,r] and
the bounded and full extended Robba rings from Witt expansions and their Gauss norms. For a multiplicative
seminorm α on R, the radius norm on a Teichmüller expansion is `λ_(α,r)(Σ_n p^n[x_n]) = max_n p^(−n)α(x_n)^r`,
on the convergent expansions in its prescribed annular domain; use the supremum over the bounded spectrum for
the Banach norm. Give the separated completions, endpoint annulus norms, restrictions, Frobenius maps and
finite-projective gluing. Sources: KL-I §§5.1–5.4 and §6.3, especially Definition 5.1.1 and the annular bundle
comparison. Export relative Frobenius modules for finite-projective modules with invertible `φ^d`-linearization,
`d>0`, over these rings and their sheaves on perfectoid charts. Retain the common Frobenius radius domain,
rational-localization descent, pullback and the positive Witt subring; its untilt specialization is `A_inf`.
 The cyclotomic scalar specialization agrees
with §1.0.
*Needs:* §0.4 finite local-system descent; PerfectoidSpaces §§P1.10–P1.11; native Witt vectors, completions
and finite-projective gluing.

**API.**

- Restriction of a convergent Witt expansion to a smaller annulus preserves its coefficients; Frobenius
  changes the radius norm by r↦pr.
- The norm of [x] is α(x)^r and multiplication by p scales the norm by p⁻¹; finite-projective modules glue
  across overlapping annuli.
- For an isogeny (c,d)-local system with an integral model up to isogeny, reindexing to (ec,ed) preserves
  c/d; tensor adds slopes, dual negates them and restriction preserves coefficient Frobenius.
- The rational sheaf comparison commutes with pullback; comparison with a global isogeny local system
  requires a global integral model up to isogeny.

**Checks.**

- On a nontrivially valued perfect analytic field, the Teichmüller vector `[x]` has norm `α(x)^r`; Witt
  Frobenius and the radius change give the same norm.
- Multiplication by p multiplies the norm by `p⁻¹`; replacing Witt expansions by ordinary characteristic-p
  series fails this value.
- At `s=r` the endpoint maximum is the single radius norm. Restriction from a genuine interval to either
  endpoint keeps the same Teichmüller section and coefficient maps.

On finite-projective field Robba φ-modules use the supplied saturated filtration, and set the KPX degree
and slope to the negatives of the valuation-positive degree and slope. Keep the filtration submodules and
negate the labels, so their increasing valuation-positive order becomes decreasing KPX order. Degree is
rank times slope on pure objects; rank zero has an empty slope list. Tensor, dual, twist, scalar extension,
bounded pure descent and Γ stability are transported from this same filtration. In particular tR has KPX
slope −1. This is a sign convention on a supplied field object, not a filtration for arbitrary affinoid A.
Sources: KL-I Definition 4.1.6 and Remark 4.1.12, pp.104–105; KPX §4.3.
*Needs:* NoncommutativeAndEquivariantIwasawa §F.6.2 and its normalization v_p(p)=1.

Write `ℤ_(p^d)=W(𝔽_(p^d))` and `ℚ_(p^d)=ℤ_(p^d)[1/p]`, with their arithmetic Frobenius. For a perfect uniform
adic Banach `R` over `𝔽_(p^d)`, d>0, define an isogeny (c,d)-local system over R as an object in the isogeny category of
finite locally free `ℤ_(p^d)`-local systems on the étale site of Spec `R`, equipped after rationalization with
a semilinear coefficient Frobenius `τ` satisfying `p^cτ^d=1`. Use an integral lattice up to isogeny and §0.4
to compare it with globally pure integral-up-to-isogeny `φ`-modules; on the associated perfectoid space
construct the sheaf comparison. Prove invariance under simultaneous multiplication `(c,d)↦(ec,ed)` for
positive `e`, with the corresponding coefficient descent, tensor/dual and restriction. The global-ring
comparison among the three period rings is §1.5. Sources: KL-I Definition 8.5.7 and Theorems 8.5.6–8.5.8,
pp.170–172.  The rational sheaf version is a twisted rational local system: a finite-rank étale
`ℚ_(p^d)` local system with arithmetic-Frobenius-semilinear `τ` and `p^cτ^d=1`.
Coefficient Frobenius, its iterate relation, pullback and reindexing use the same coefficient descent. Rational local systems need not have a
global integral lattice; comparison with an isogeny local system requires an integral model up to isogeny.
*Needs:* §0.4 finite local-system descent; PerfectoidSpaces §§P1.10–P1.11; native Witt vectors, completions
and finite-projective gluing.

**Checks.**

- For φ(e)=pe the supplied valuation-positive slope is +1 and the KPX label is −1 on the same filtration.
- The unit Robba module has slope zero, `tR` has slope `−1`, and its dual has slope `+1`. Rank-weighted degree
  is additive on their direct sum, even when that sum is not pure.
- Rank zero has the empty slope filtration. A direct sum of distinct slopes has two steps, so it cannot
  satisfy a single pure-slope predicate.
- The `Γ` action preserves the unique filtration; a filtration chosen by an arbitrary non-equivariant basis is
  not that filtration.
- For `(c,d)=(0,1)`, a constant `ℚ_p` local system gives the standard étale object, including a chosen lattice
  up to isogeny.
- The pair `(ec,ed)` gives the same rational slope and equivalent descent datum; forgetting the coefficient
  Frobenius would lose that equivalence.
- A merely pointwise pure period sheaf with no global pure lattice does not satisfy the global-ring hypothesis
  of §1.5.

### 1.0c Period sheaves, curve charts and B-pairs

Fix `d>0`, a perfect uniform adic Banach pair `(R,R⁺)` in characteristic p, and a perfectoid untilt
`(A,A⁺)` over `ℚ_p` with its identification `(A♭,A♭⁺)=(R,R⁺)`. Using §1.0b's period rings, construct the graded ring
`P_(R,d)=⊕_(n≥0){x∈R̃_R^+ : φ^d(x)=p^n x}`, the schematic curve `X_(R,d)=Proj(P_(R,d))` and its adic
realization `FF_(R,d)=U_R/φ^(dℤ)`, where `U_R` is the union of the annular adic charts. Construct
the period-module/bundle equivalence for (R,d) between finite-projective extended Robba `φ^d`-modules and bundles on
these curves, with their restriction and Frobenius-gluing maps. Prove exact tensor equivalences,
including full faithfulness, effectivity and dual compatibility. The adic/schematic comparison is the
chartwise coherent-module correspondence. At `d=1` and a field base it agrees with the supplied curve.
For `e>0`, construct the finite étale degree-e map `X_(R,ed)→X_(R,d)` and its adic counterpart, induced by
quotienting by `φ^d`; pullback corresponds to iterating the module's Frobenius e times. Sources: KL-I
Definition 6.3.1, Theorems 6.3.12 and 8.7.7, Definition 8.7.11, manuscript pp.138,141–142,178–179.
*Needs:* §1.0b extended period rings; AdicSpaces Layer 6 curve; AdicSpacesPartII §§R0.3 and R0.5;
AlgebraicVectorBundles Layers 1–2 and Tau Ceti's finite locally free sheaves
(`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf`).

The chosen untilt gives a Cartier divisor `Z_(R,d)` on `X_(R,d)` by its theta section. Construct the
patching rings `B_(e,R,d)=Γ(X_(R,d)∖Z_(R,d),O)`, `B_(dR,R,d)^+` from the completion along `Z_(R,d)`, and
`B_(dR,R,d)` from its punctured completion. On a chart with regular divisor equation u, the last ring is
`B_(dR,R,d)^+[1/u]`; give the localization and completion maps and independence of u. The complement and
completion are affine as in KL-I Lemma 8.9.3 and Definition 8.9.4, manuscript p.187. Define
a relative B-pair for (R,d,A) as triples of finite-projective modules over these three rings, with an isomorphism
between the two scalar extensions to `B_(dR,R,d)`. Include morphisms, pullback and exact tensor and dual
operations. Prove the period-module/B-pair equivalence for (R,d,A) is the exact tensor equivalence given by formal
patching on this same curve. Over a field the completed term is a full lattice. For a perfectoid chart over Spa `K`, sheafify these constructions
with their Frobenius descent. The objects here carry no Galois equivariance. The adapter
the classical B-pair specialization specializes to `d=1` and the ordinary `(B_e,B_dR^+,B_dR)` square; the equivariant
assertions are §1.6. For finite `E` include coefficient extension and field restriction/trace. Sources: KL-I
Theorem 8.9.6 and Definitions 9.3.9, 9.3.11, manuscript pp.188,197.
*Needs:* §1.0b extended period rings; AdicSpaces Layer 6 curve; AdicSpacesPartII §§R0.3 and R0.5;
AlgebraicVectorBundles Layers 1–2 and Tau Ceti's finite locally free sheaves
(`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf`).

Construct the period-sheaf cohomology roof for (R,d,A) identifying the `φ^d−1` cohomology of the period-module
realization with its native derived bundle cohomology and the difference-map complex of
a relative B-pair for (R,d,A). Use positive Koszul twists and annular acyclicity to compare the same local sections,
then formal patching and descent; give the induced maps on `H⁰,H¹`, tensor cups, restriction and trace.
Export this roof as the derived period comparison for (R,d,A) on the same d-dependent objects, using pro-étale
hypercohomology after sheafification. The annular differential lands in the common domain `[s,r/p^d]` for
`0<s≤r/p^d`; KL-I Proposition 6.3.19 gives the radius quasi-isomorphisms. Positive-twist Koszul resolutions
and the patching maps of KL-I Proposition 1.3.6 give the augmentations, retaining projections and cups.
Sources: KL-I Theorems 8.7.13 and 8.9.6, with §9.4 for sheafification; FF §11.5; Liu §2. Its scalar period
topology and fundamental identity are those of PadicPeriodRings at `d=1`.  *Needs:* §1.0, §1.0b, native bundles, AdicSpaces Layer 6 and the exact
geometric contracts above.

**API.**

- Localization of the period-module/bundle equivalence is the specified annular scalar extension, and
  patching recovers the original module.
- The derived period roof preserves tensor cups and finite-field trace and commutes with coefficient
  extension and chart restriction on the stated domains.
- For d=1 the patching triple specializes to the classical B-pair; changing d retains its d-dependent
  constant field and finite étale curve map.

**Checks.**

- The unit `φ^d`-module gives the structure line on `X_(R,d)` and its unit patching triple; the roof sends
  its fixed section 1 to 1.
- For `R=ℂ_p^♭` and `d=2`, the tensor-unit endomorphisms and `H⁰(X_(R,2),O)` are both `ℚ_(p²)`. At `d=1`
  they are `ℚ_p`; an equivalence to that fixed curve at `d=2` would fail this test (KL-I Lemma 4.2.10).
- The finite étale map `X_(R,2)→X_(R,1)` has degree two; its pullback on unit sections is
  `ℚ_p→ℚ_(p²)` and its trace is the degree-two field trace.
- The trivial and Tate cyclotomic lines at `d=1` have the same underlying `φ(e)=e` module. Their Galois
  distinction requires §1.6; nonequivariant equivalence cannot recover a forgotten action.
- Rank zero gives zero bundles and patching terms. Direct sums and dual evaluation commute with each
  localization map.
- A non-full-rank completed submodule over a field is excluded by the lattice condition.
- Replacing u by a unit multiple leaves the completion/localization square and patching triple unchanged.
- An annular chart followed by Frobenius restriction gives the same bundle transition as restriction followed
  by Frobenius; unrelated categorical equivalences do not meet this test.

### 1.1 Components and affinoid annuli

Construct the cyclotomic component ring for K by retaining all factors of `K⊗_{ℚ_p}ℚ_p(μ_{p^∞})` and their compatible
norm-field coefficient rings. Write `Γ=Γ_{ℚ_p}` for the action on the all-component ring.
A chosen component has stabilizer `Γ_K`; restriction and `Ind_{Γ_K}^{Γ}` compare its `Γ_K`-module
with the all-component `Γ`-module through the coset permutation action. This does not identify a
product ring with one factor. The ordinary rings `R_K`, `R_{A,K}` and the Herr/Iwasawa constructions
use a chosen component and `Γ_K`. Source: KL-I Definitions 9.5.1–9.5.2 and Remark 9.5.3, pp.200–201.
*Needs:* §1.0 and NoncommutativeAndEquivariantIwasawa §F.6.1 field annuli; AdicSpacesPartII §§R0.3 and
R0.5 completed tensors.

For an arbitrary affinoid `A`, construct the relative annulus R_(A,K)^[s,r] and the relative Robba ring R_(A,K) using completed
tensor products of the field annuli with `A`, restriction and their LF limit. Prove finite projectivity of the
annulus extension for a finite field extension `K′/K`, and the Frobenius basis theorem in the correct
direction: the target annulus ring is finite free over the image of the source under `φ`. For `K=ℚ_p` the
basis is `(1+π)^i, 0≤i<p`. At a finite extension `K′/K`, rescale radii by the norm-field ramification index
and record both the coefficient rank and the `Γ` coset index; their product is `[K′:K]`. Sources: KPX §2.2,
especially Notation 2.2.1 and Definition 2.2.2, pp.15–16; KL-I §9.5, pp.200–202.
*Needs:* §1.0 and NoncommutativeAndEquivariantIwasawa §F.6.1 field annuli; AdicSpacesPartII §§R0.3 and
R0.5 completed tensors.

**API.**

- The component idempotents sum to one; Γ permutes them by its coset action, and restriction to a component
  followed by induction recovers the all-component object.
- Annular restriction and completed coefficient change commute with φ and Γ on their common radius domains.
- For finite K′/K the rescaled trace is compatible with restrictions; the Frobenius basis gives unique
  coordinates in the target annulus over the source image.

**Checks.**

- With `A=E`, the relative annulus is the coefficient-field annulus, with the same topology and Frobenius
  basis.
- At `p=3`, `K=ℚ₃(μ₃)`, the tensor product has two components. `Γ_K` fixes both, whereas
  `Γ=Γ_{ℚ₃}` exchanges them; induction from `Γ_K` to `Γ` recovers that permutation.
- In the `ℚ_p` coordinate, `ψ` will extract the coefficient of 1 from `Σ_{i=0}^{p−1}(1+π)^iφ(f_i)`; reversing
  the finite-free direction would not supply these coordinates.
- A ramified `K` must retain `F′_K` and the radius rescaling; replacing both by `K₀` and an unchanged radius
  does not satisfy the extension trace formula.

### 1.1a Coherent systems on relative annuli and discs

Let A be any ℚ_p-affinoid algebra, including nonreduced A. Use the one-variable relative closed annuli
B^[s,r] with valuation radii 0<s≤r≤r₀ and the closed discs B^[s,∞], where finite radii are rational
and r₀ is positive rational or ∞. Thus the annulus has absolute radii
`p^(−r/(p−1)) ≤ |T| ≤ p^(−s/(p−1))`; the disc includes T=0. These are the affinoid products with
Max(A), and B^r₀ is their global ring on the half-open annulus, or on the open unit disc for r₀=∞.
Use a countable exhaustion sₙ↓0; its stages are noetherian Banach algebras with flat, dense restrictions
(KPX Notation 2.1.1 and Hypothesis 2.1.2, p.6).

Define a coherent system to consist of finite B^[s,r]-modules with scalar-extension isomorphisms for
nested intervals satisfying the identity and cocycle laws. Its global module is the inverse limit over
[sₙ,r₀]; call such a module coadmissible. A vector-bundle system has finite-projective modules at every
stage. Use the supplied quasi-Stein exactness and dense-section theorems on these exhaustions to identify
the global sections and recover each stage by scalar extension. The annular criterion applies to §1.1's
rings in their norm-field coordinates; the disc and annular cases apply to the Γ coordinates of §2.8,
including finite products and finite coefficient-field extensions (KPX Definition 2.1.3 and Lemma 2.1.4,
pp.6–7).
*Needs:* §1.1 relative annuli; RigidAnalyticGeometry §§1.1–1.4 affinoid products and §§6.1–6.3 G-topologies,
sheaves and rigid spaces; AdicSpacesPartIII §§R3.2–R3.4 coherent sheaves, dense restrictions, dense Banach
inverse-system exactness and Theorems A–B;
PadicFunctionalAnalysis §§1.3–1.4 finite Banach-module topologies; DerivedModuleAlgebra §1.1 and Tau Ceti's module towers
(`TauCeti.ModuleTower`, `TauCeti.ModuleTower.derivedLimit`) for derived inverse limits.

Define uniform finite generation, respectively uniform finite presentation, by the existence of one
admissible annular/disc cover by intervals with nonempty interiors, admitting a locally finite
refinement, and nonnegative integers n, respectively m,n, such that on every member
there is a surjection from n copies of its ring, respectively a presentation with n generators and m
relations. The bounds are independent of the member; a vector-bundle rank bound is not the presentation
witness. Prove that the global module is finitely generated, respectively finitely presented, if and only
if the system has the corresponding uniform property. Prove that it is finite projective if and only if
the system is a uniformly finitely presented vector bundle. For a vector-bundle system a uniform bound n
on generators suffices: a splitting of the stage surjection from n free generators makes its kernel a
summand generated by at most n elements. Sources: KPX Definition 2.1.9, p.9, Proposition 2.1.13,
pp.10–11, and Remark 2.1.14, p.11. A proof uses density on stages, stability of a finite generating
tuple under small perturbations, and the odd/even annular covering argument of that proposition.
For an annular stage inside the disc case, density uses the global module with T inverted; multiplying
by a power of T clears denominators without changing generation on that annulus (KPX Lemma 2.1.4(1),
p.7, and proof of Proposition 2.1.13, p.11). It requires no arithmetic cohomological finiteness.
*Needs:* the preceding coherent systems and section comparisons; PadicFunctionalAnalysis §§1.2–1.4 and
2.2–2.4 for open mapping and finite Banach-module topology; native finite-projective splittings.

**API.**

- Stage restriction recovers the specified finite module and respects identity and composition;
  global sections take exact compatible sequences to exact sequences, and their exhaustion has R¹lim=0.
- Uniform generator and relation bounds are equivalent to finite generation and finite presentation
  of global sections, respectively, without a reducedness hypothesis on A.
- A vector-bundle system with uniformly bounded generator counts gives a finite-projective global module;
  finite presentation alone does not imply projectivity. Its rank on each component agrees with the stage ranks.

**Checks.**

- The zero system has zero generators, zero relations and zero global module; R¹lim is zero.
- For a compatible free rank-d system with a compatible basis, including d=1 and d=2, each stage has d
  generators and zero relations; its global module is free of rank d on either the disc or annulus.
- Constant rank-one stage modules with zero transition maps are not a coherent system: their limit is
  zero, while scalar extension must recover rank one. The transition isomorphisms exclude this model.
- A coherent system with minimal generator counts tending to infinity fails the uniform hypothesis;
  its global module cannot be finitely generated, even though every stage is finite.
- For A=E[ε]/ε², the system B/(ε) has one generator and one relation. Its fiber has dimension one,
  but `Tor₁^B(B/(ε),B/(ε)) = B/(ε) ≠ 0`, so neither constant fiber rank nor finite presentation makes
  it a vector bundle.
- For A=E×E and the idempotent e=(1,0), the system eB has component ranks (1,0), one generator and
  the relation `(1−e)e=0`; its global module is projective without constant rank.
- With p=3 and [s,r]=[1,2], the absolute radii are [1/3,1/√3]. Restriction to [3/2,2] retains T
  and narrows the outer radius to 3^(−3/4); reversing the interval containment gives the wrong map.

### 1.2 Relative categories and finite-radius models

Define a relative (φ,Γ_K)-module over A as a finite-projective `R_{A,K}`-module with invertible Frobenius
linearization and commuting continuous semilinear `Γ_K` action. Specify the topology through finite-projective
annulus models, not an arbitrary choice of a basis of the whole module. Morphisms commute with both actions;
tensor, dual, determinant and t-localization retain their native module constructions, with induced actions
and coefficient-change comparisons. Define a radius-r model of M already for a finite-projective `φ`-module
without `Γ_K`, and equivalence after common restriction; prove existence of a sufficiently small model,
extension uniqueness, and descent of any finite diagram of morphisms after a common shrink. For a continuous
`(φ,Γ_K)` module the compact `Γ_K` action descends to a common sufficiently small model, with the same commuting
actions. For the bundle-to-module step, propagate one finite presentation on [r₀/p,r₀] by
Frobenius to its rescaled annuli, obtaining the same generator and relation bounds, and apply §1.1a
(KPX Proposition 2.2.7, p.17). Finite projective models are not replaced by free models. Source: KPX §§2.2.6–2.2.9, pp.17–19.
*Needs:* §§1.0–1.1 field realization and relative annuli; §1.1a uniform presentation;
§0.1 finite-projective Frobenius modules;
PadicPeriodRings §§1.1–1.9 Tate–Sen estimates; RigidAnalyticGeometry §§1.1–1.4 descent.

Construct the relative realization D_rig(V) for a finite-projective A-module `V` with continuous `G_K` action, as an exact
fully faithful functor with tensor, dual, affinoid coefficient change and field extension comparisons. Prove
full faithfulness: `G_K`-equivariant A-linear maps `V→W` correspond bijectively to `(φ,Γ_K)-maps` between
their realizations. Supply effectivity, not just a family of field-valued objects: on small affinoid charts
choose a stable integral model and small action matrices, use the Tate–Sen projections and successive matrix
corrections to descend a finite-projective annulus model, and descend the transition maps. Source: KPX Theorem
2.2.17, p.20, and its original input KL-families Theorem 3.11 and Definition 3.12, pp.955–956, with Definition
6.7, p.961. No assertion that every pointwise étale family arises from one global A-representation follows.
 For a finite local E-algebra `A`, export the specialization
the finite-Artinian Robba category; its étale subcategory is equivalent to finite free continuous A-representations
by the finite-Artinian étale equivalence, obtained from field overconvergence and Artinian dévissage.
The inverse, unit/counit and coefficient maps retain nilpotents; this is the ordinary category without
inverting t. Its cohomology export Herr cohomology uses §§3.4–3.6 and §§4.4–4.5.
*Needs:* §§1.0–1.1 field realization and relative annuli; §1.1a uniform presentation;
§0.1 finite-projective Frobenius modules;
PadicPeriodRings §§1.1–1.9 Tate–Sen estimates; RigidAnalyticGeometry §§1.1–1.4 descent.

**API.**

- Every finite diagram of module maps descends to one common sufficiently small radius; identity and
  composition are preserved by further restriction.
- Tensor and dual models restrict to the tensor and dual of the restricted models; their extension to the
  Robba ring recovers the original objects.
- Relative realization preserves exact sequences, tensor and duals, and its map on equivariant Hom is
  bijective; it commutes with affinoid coefficient change and finite field extension.
- On a finite local E-algebra the étale equivalence retains its nilpotent action, unit and counit.

**Checks.**

- The trivial rank-d representation gives the standard relative module; rank zero remains rank zero under all
  restrictions.
- A morphism initially available at radius `r` must compose with a second one only after both have been
  restricted to a common allowed radius.
- For `A=E[ε]/ε²`, a representation with nonzero infinitesimal action must retain `ε` in its realization;
  reduction to closed points is not effectivity. Multiplication by `ε` on the trivial `A` representation
  remains a nonzero map after realization, testing faithfulness beyond residual fibers.
- A nonfree finite-projective coefficient module keeps its projective descent datum; a global basis is not
  part of the category definition.

### 1.3 Integral overconvergent and extended variants

Define integral étale (φ,Γ)-modules over `A_K` and `A_K^†` and extended étale (φ,Γ)-modules over the
corresponding tilde rings by finite projectivity and an invertible integral linearization. On rational
extended rings require an integral étale model. Continuity and `Γ` stability of the model are extra data where
used; an arbitrary chosen `φ-lattice` need not be `Γ` stable. Construct the tensor, dual and
coefficient-change API and the `Γ` adapter for finite torsion Cohen-ring modules. On finite coefficient
modules it agrees with the torsion equivalence of §1.0, on lattices with reduction mod `p^n`, and after
inverting `p` with rational realization. Sources: KL-I Theorems 9.5.4 and 9.5.6, pp.201–202; the torsion input
specified in the supplier contracts.
*Needs:* §1.0 integral realization; §§1.1–1.2 radius models; PadicPeriodRings §§1.1–1.9 normalized trace
estimates.

For a `G_K`-stable finite `O_E` lattice `T`, construct the overconvergent lattice D^†(T) by
`D^†(T)=D(T)∩D^†(T[1/p])`, equivalently `(A^†⊗T)^{H_K}`, and prove `A_K⊗_{A_K^†}D^†(T) ≅` `D(T)`. Give finite
radius models, rationalization and reduction comparisons. The proof uses the bounded normalized traces `R_m`
and their complements: the estimates in CC-1998 §III.2 give a strictly contracting correction on a
sufficiently small annulus; §III.4 successively conjugates the Frobenius and small `Γ` matrices into the
overconvergent ring, with errors tending p-adically to zero; §III.5 identifies the resulting lattice with the
displayed intersection. Source: CC-1998 Propositions III.2.4, III.2.6–III.2.7 and Corollary III.2.8, pp.17–19,
Lemma III.4.4 and Corollary III.4.5, p.22, and Proposition III.5.1 and Corollary III.5.2, p.23. These lattice
assertions refine the rational overconvergence of §1.0.
*Needs:* §1.0 integral realization; §§1.1–1.2 radius models; PadicPeriodRings §§1.1–1.9 normalized trace
estimates.

**API.**

- The embedded lattice is the stated intersection; extension to A_K recovers D(T) and inverting p recovers
  its rational realization.
- Reduction and finite coefficient extension commute with the integral realization before rationalization;
  Γ-stable lattices retain the Γ action.
- The tensor and dual operations on integral étale models agree with the supplied rational operations after
  scalar extension.

**Checks.**

- For the trivial `O_E` lattice, the construction returns the integral coefficient ring and base extension
  returns `A_K⊗O_E`.
- Reduction of an integral `ψ` or Frobenius matrix is performed before any division by `p`; a formula in a
  rational period ring does not define the reduction by itself.
- Replacing `T` by pT changes the embedded lattice by `p`, although its rational realization is unchanged.
- A `φ`-stable lattice in a rational module without `Γ` stability is not an object of the `Γ`-stable lattice
  category.

### 1.4 Extended descent and arbitrary-module decompletion

For arbitrary, possibly non-étale finite-projective `(φ,Γ_K)`-modules, construct
cyclotomic decompletion between the ordinary and extended Robba categories. Use the cyclotomic
decompleting tower and its `Γ` estimates: first descend a small `Γ` action on a radius model; then use the
contracting complement to descend Frobenius and the gluing maps; uniqueness follows by applying the same
estimates to Hom. Source: KL-I Theorem 9.5.8, p.202, using §§8.6 and 9.5; FF Theorem 11.5.1, pp.383–384. The
small-group step is §0.5.
*Needs:* §0.5 small-group descent; §§1.0–1.3 period rings, radius models and integral intersections;
NoncommutativeAndEquivariantIwasawa §F.6.1 étale comparison.

**API.**

- For the cyclotomic (φ,Γ_K) categories, extension and decompletion are inverse up to their specified
  unit/counit, on morphisms as well as objects.
- The equivalence preserves exact sequences, tensor and duals, and commutes with Γ restriction and
  finite-extension induction.

**Checks.**

- An étale object agrees with the integral/rational extended equivalences, so forgetting a lattice commutes
  with the comparison.
- A rank-one nonzero-slope module is included in the arbitrary-module comparison; restricting it to slope zero
  would miss this target.
- Removing `Γ` from the input does not supply the decompletion estimate and is outside the arbitrary-module
  theorem.
- Extension and decompletion of a morphism compose to the original morphism, rather than merely giving
  isomorphic objects without a unit/counit square.

### 1.5 Global pure modules

For a perfect uniform adic Banach algebra (R,R⁺) over `𝔽_{p^d}`, d>0, and `c∈ℤ`, prove
the global pure equivalence: isogeny (c,d)-local systems over Spec `R` correspond to globally (c,d)-pure
`φ`-modules over `W(R)`[1/p], the bounded extended Robba ring and the extended Robba ring. Compare also Spec
`R₀` for a complete subring whose completed direct perfection is `R`, and the characteristic-zero untilt in
KL-I Theorems 8.5.6–8.5.8, pp.171–172. This is the global-ring assertion: a global pure model is part of the
hypothesis. The local-system notion and its sheaf comparison are constructed in §1.0b. Construct the
equivalence by an integral lattice up to isogeny and §0.4, then use full faithfulness of the three scalar
extensions.
*Needs:* §0.4; §1.0b extended rings and isogeny local systems; PerfectoidSpaces §§P3.7–P3.13 tilting and
almost purity.

**API.**

- For a globally pure model, each of the three scalar extensions gives the same isogeny local system and
  commutes with base change preserving that model.
- At slope zero this is the étale equivalence; reindexing (c,d) to (ec,ed) agrees with coefficient descent
  and with the sheaf comparison.

**Checks.**

- For `c=0,d=1`, a constant `ℚ_p-local` system gives a globally étale module with its constant integral
  lattice.
- Replacing (c,d) by (ec,ed), e>0, gives the supplied equivalent local-system category and the same slope
  `c/d`.
- A pointwise pure sheaf without a global pure model is not silently placed in the global-ring category; local
  and global étaleness have different hypotheses.

### 1.6 Cyclotomic equivariant sheaves and operations

Construct the cyclotomic equivariant period equivalence: the ordinary `(φ,Γ_K)`-module is sent, through extended
Robba realization, to the `Γ_K`-equivariant bundle on the chosen cyclotomic component. Equivalently,
induce to the all-component `Γ=Γ_{ℚ_p}` object of §1.1, retaining its permutation action.
Completed Galois descent gives the `G_K`-equivariant curve object over `C_p` and the period-sheaf object
over Spa `K`. Define its Galois B-pair here: `W_e` has a continuous semilinear `G_K` action and
`W_dR^+` is a full `G_K`-stable lattice in its `B_dR` extension. Sources: KL-I Theorem 8.6.2, p.175,
Lemma 8.6.3, Theorem 8.6.4 and Remark 8.6.5, p.176, the curve comparison Theorem 8.7.7, p.178, and Theorem
9.5.8 with Remark 9.5.9, p.202; FF Theorem 11.5.1, pp.383–384. The additional content is equivariance and the
descent cocycle, over the supplied nonequivariant equivalences. Prove that the two routes to a B-pair agree by
their localization maps, not by choosing an unrelated categorical equivalence.
*Needs:* §1.0c nonequivariant period and bundle roofs; §1.1 component action; §1.4 cyclotomic decompletion.

For `K′/K`, use single-component restriction/induction between `Γ_{K′}` and `Γ_K`;
its all-component adapter uses induction to `Γ_{ℚ_p}`. Coefficient trace and the corresponding coset
trace together give the full extension degree. *Needs:* the supplied nonequivariant roofs, §1.1 and §1.4.

**API.**

- The equivariant realization preserves rank and short exact sequences and commutes with tensor, dual and
  finite coefficient extension.
- For K′/K, restriction and induction use the stabilizers Γ_(K′) and Γ_K; the product of coefficient trace
  degree and coset index is [K′:K].
- Both routes to the Galois B-pair commute with their actual de Rham localization maps.

**Checks.**

- The trivial rank-one object gives the trivial equivariant line and its standard descent cocycle, rather than
  an arbitrary character twist.
- A Tate twist has the same `χ^r` action on the curve route and the B-pair route. Its crystalline
  period is `t^(−r)e_r`; its de Rham lattice and Galois action retain `r`, although forgetting `Γ`
  gives the same `φ(e)=e` Robba line as the unit.
- For `K′/K`, restriction followed by trace on the unit object is multiplication by [`K′`:K]; ignoring one
  component index gives a wrong factor.
- A nontrivial equivariance character remains nontrivial after forgetting and then restoring the descent
  cocycle.

### Examples

The integral intersection for `T` and pT demonstrates why a lattice cannot be recovered merely by naming the
rational object. A rank-one module of nonzero slope demonstrates why arbitrary-module decompletion needs `Γ`
estimates beyond étale descent. A first-order affinoid coefficient example demonstrates why closed-point
realization is insufficient.

### Dependencies

Layer 0; period, torsion and pure-local-system contracts; affinoid completed tensors;
AdicSpacesPartIII §§R3.2–R3.4 for §1.1a, before the radius-model construction. The equivariant
comparison uses the supplied nonequivariant roofs only after the arbitrary-module decompletion is constructed.

## Layer 2: module ψ and analytic coefficient rings

### 2.1 Balanced tensor contraction

Let `R→S` be a homomorphism of commutative rings and let `r:S→ₗ[R]R` be a specified linear map. For any
R-module `M` define the tensor contraction S⊗_R M→ₗ[R]M by `s⊗m↦r(s)m`. Balancedness uses both scalar actions, and
the construction is `TensorProduct.lift`, not a new tensor carrier. Prove the pure-tensor formula, uniqueness
by `TensorProduct.ext'`, functoriality in `M` and compatibility with scalar change when `r` changes
compatibly. These are algebraic consequences of the native tensor universal property, valid without a period ring.
Their module-ψ specialization is KPX Definition 2.2.6, p.17; scalar trace normalization is Definition 2.2.2, p.16.
*Needs:* Mathlib TensorProduct.lift and TensorProduct.ext'.

**API.**

- The contraction takes s⊗m to r(s)m and is uniquely determined by this rule among R-linear maps.
- It commutes with every R-linear map M→M′, and with scalar change when the scalar contractions commute with
  that change.

**Checks.**

- For `R=S=ℚ` and `r=id, 2⊗3` maps to 6; a map that forgets the first tensor factor fails.
- For `r=0` every tensor maps to zero, including `1⊗m`; no normalization `r(1)=1` is assumed here.
- For `S=ℚ×ℚ` with diagonal `R` action and `r` the first projection, `(0,1)⊗7` maps to zero and `(1,0)⊗7` maps
  to 7.

### 2.2 Module ψ from a linearization

Given an S-module `N` and an S-linear isomorphism `L:S⊗_R M≅N`, define ψ = (tensor contraction by r) ∘ L⁻¹, as an R-linear map `N→M`. Its characterization is `ψ(L(s⊗m))=r(s)m`; this characterization uniquely
determines `ψ`. For a Frobenius linearization write `φ_M(m)=L(1⊗m)`. If `r(1)=1`, prove `ψφ_M=id`. For a
compatible morphism `h`, prove `hψ=ψh`; prove `ψ(a·n)=a·ψ(n)` for a in the source scalar ring, and
`ψ(φ(a)n)=aψ(n)` in the usual period notation. There is no S-linearity assertion for arbitrary `s∈S`. Source:
KPX Definition 2.2.6, p.17, and KL-I §9.5, pp.200–202.
*Needs:* §2.1 tensor contraction; §0.1 linearization; native topological additive groups for continuity.

For a finite index set, fixed `b_i∈S` and continuous coordinate functions `c_i:N→M` with `x=Σ_iL(b_i⊗c_i(x))`,
prove `ψ(x)=Σ_ir(b_i)c_i(x)`. Hence `ψ` is continuous when `M` is a topological additive group and its fixed
R-scalar multiplications are continuous. The target continuity of the induced module ψ does not assume any
period-ring estimate. In the arithmetic application the finite Frobenius basis and its continuous projections
supply these coordinates; §2.5 proves their estimates.
*Needs:* §2.1 tensor contraction; §0.1 linearization; native topological additive groups for continuity.

**API.**

- The identity ψ(L(s⊗m))=r(s)m uniquely characterizes ψ; if r(1)=1 it implies ψφ_M=id.
- Compatible morphisms commute with ψ, and ψ is linear over the source scalar ring; the period-ring form is
  ψ(φ(a)n)=aψ(n).
- A finite continuous coordinate decomposition gives the displayed finite sum for ψ and therefore its
  continuity under the stated topological scalar hypotheses.

**Checks.**

- Over `ℚ` with `L` multiplication by 2 and `r=id, ψ(6)=3` and `ψφ=id`. Taking `ψ=id` would violate the
  characterization.
- With `r(1)=0, ψφ=0` on a nonzero `M`, so the normalization is necessary for the left-inverse conclusion.
- Reducing an already constructed integral standard module mod 5 gives `ψ(1)=1`, even though `pψ=Tr` reduces
  to `0=0` and cannot recover `ψ`.
- The product-ring projection example of §2.1 still distinguishes the scalar action used in `L` from a
  diagonal action on its output.

### 2.3 Rank-one formula and basis change

For a commutative period ring with scalar `ψ` satisfying `ψ(φ(b)f)=bψ(f)`, and a rank-one module `φ(e)=ae`
with a a unit, define the rank-one module ψ by `ψ(fe)=ψ(a⁻¹f)e`. Under `e′=be` for `b` a unit, the new coefficient
is `a′=φ(b)ab⁻¹` and `f′=b⁻¹f`; prove `ψ(a′⁻¹f′)=b⁻¹ψ(a⁻¹f)`. The projection formula is an explicit hypothesis
in the algebraic statement. Source: algebraic consequences of KPX Definition 2.2.6, p.17, using §2.1’s native tensor contraction.
*Needs:* §2.2 module ψ and its projection formula; native units and scalar extension.

**API.**

- For unit a, the module ψ sends fe to ψ(a⁻¹f)e; if scalar ψφ=id, it is a left inverse to module Frobenius.
- For a unit basis change e′=be the displayed projection formula gives ψ(a′⁻¹f′)=b⁻¹ψ(a⁻¹f); the
  construction also commutes with direct sums and compatible scalar extension.

**Checks.**

- Over `ℚ, φ=ψ=id, a=2` gives `ψ(6e)=3e`; `a=−1` gives `ψ(7e)=−7e`.
- For zero `f`, the answer is zero for every a; `a=0` is excluded because the linearization would not be
  invertible.
- On `ℚ×ℚ` with `φ=ψ` the coordinate swap and `a=(2,3), ψ(a⁻¹)=(1/3,1/2)`. Replacing the answer by `a⁻¹ψ(1)`
  gives (1/2,1/3), so `a⁻¹` cannot be moved outside `ψ`.

### 2.4 The ψ-zero projector and fixed spaces

For additive operators `φ,ψ` on `M` with `ψφ=id`, define P = 1−φψ. Prove `P²=P, ψP=0` and
`P|kerψ=id`, giving the canonical decomposition `M=φ(M)⊕kerψ`. Define M^(ψ=1) = ker(ψ−1) and the common
fixed submodule. The map the map 1−φ on ψ-fixed vectors sends `x` to `(1−φ)x` in `kerψ` for `x∈M^(ψ=1)`; its kernel is
the common `φ=ψ=1` submodule. Its surjectivity is not an algebraic consequence of `ψφ=id`. Source: KPX Definition 2.2.6, p.17,
and §4.2, pp.36–39.
Define the ψ−1 cokernel as the native quotient `M/range(ψ−id)` used by §2.6, without assuming ψφ=id.
*Needs:* §2.2 left-inverse relation; native submodules, kernels and quotients.

**API.**

- If ψφ=id, P²=P, im(P)=kerψ and every x has the unique decomposition φψx+Px.
- On ker(ψ−1), the map 1−φ lands in kerψ and has kernel the common fixed space; it need not be surjective.
- For any linear ψ the cokernel is the native quotient by im(ψ−1), without a left-inverse hypothesis.

**Checks.**

- If `φψ=id` as well, then `P=0` and `kerψ=0`.
- On `ℚ[U]`, let `φ(U)=U³` and let `ψ` select coefficients whose exponent is divisible by 3, dividing their
  exponent by 3. Then `P(U)=U` and `P(U³)=0`.
- In that polynomial example, `ψ`-fixed elements are constants, so `(1−φ)M^(ψ=1)=0` while `U∈kerψ`. This
  disproves unconditional surjectivity.
- With `φ=ψ=id, M^(ψ=1)=M` and the common fixed kernel is all of `M`, rather than zero; the bundled
  the map 1−φ on ψ-fixed vectors is the zero map.
- With the same coefficient-extraction ψ but the linear operator `φ(f)=f(U³)+f(0)U`, one still has `ψφ=id` and
  `ψ(1)=1`, while the bundled map sends 1 to `−U≠0` in `kerψ`.

### 2.5 Period coordinates, integrality and continuity

Construct period-ring ψ on `A_K, A_K^†, B_K, R_K` and the relative annuli by the zeroth coordinate of the
finite-free Frobenius expansion. On the positive `ℚ_p` ring it agrees with the supplied Coleman operator. On
rational rings prove `ψ=p⁻¹φ⁻¹Tr_{R/φ(R)}`; on integral rings first construct the coordinate map, prove
`Tr=pφψ`, and only then reduce modulo `p^n`. Trace divisibility alone in characteristic `p` does not specify
`ψ`. Sources: CC-1998 §III.2, pp.16–19; KPX §2.2, pp.16–18; ColemanPowerSeries §§1.45–1.49, especially
§1.49's zeroth-coordinate equality `c₀(F)=AbstractMeasure.psiSeries(F)`.
*Needs:* ColemanPowerSeries §§1.45–1.49, with its integral trace from
IntegralIwasawaTheory §7.1; §1.1 and §2.2.

Prove continuity in the actual integral weak topology and each admissible annulus topology. In the standard
basis extract each coordinate as a trace against a dual basis; the annular trace bounds give constants
`C_{s,r}` with `‖ψ(f)‖_{[s,r]}≤C_{s,r}‖f‖_{[s/p,r/p]}` on the compatible source/target models. Obtain the weak
integral statements from the finite-free coordinate homeomorphism on the fixed `H_K` ring, and finite étale
field change from the trace square. Do not extend the normalized `R_m` maps of CC to arbitrary universal tilde
rings with the weak topology: CC-1998 Remark III.2.5, p.18, explicitly distinguishes those topologies.
*Needs:* §§1.1–1.3 finite-free Frobenius coordinates and projective radius models; §2.2; ColemanPowerSeries
§§1.45–1.49 integral ψ and trace.

Apply §2.2 to obtain module ψ for finite-projective radius models. Prove independence of a projective
presentation and of the radius, continuity, `Γ` commutation, naturality, integral-lattice compatibility and
affinoid base change. `Γ`-stable étale lattices inherit `ψ`. A Wach height condition alone is not used to
assert `ψ` stability of an arbitrary positive lattice.
*Needs:* §§1.1–1.3 finite-free Frobenius coordinates and projective radius models; §2.2; ColemanPowerSeries
§§1.45–1.49 integral ψ and trace.

**API.**

- The scalar ψ returns the zeroth Frobenius coordinate and satisfies Tr=pφψ integrally and ψ=p⁻¹φ⁻¹Tr
  rationally.
- On compatible annuli the stated norm bound gives continuity; ψ commutes with rescaled finite-field trace
  and completed coefficient change.
- The induced module ψ is independent of projective presentation and common radius restriction; it commutes
  with Γ and preserves a Γ-stable étale lattice.

**Checks.**

- In `Σ_{i=0}^{p−1}(1+π)^iφ(f_i), ψ` returns f₀; in particular `ψ(1)=1` and `ψ((1+π)^i)=0` for 0<i<p.
- At `p=2`, the two coordinates remain integral and `ψ(1)=1` mod 2; division by 2 in the residue ring is not
  part of the construction.
- On a rank-one module the period definition gives exactly `ψ(a⁻¹f)`, including nonconstant a.
- For finite `K′/K`, coefficient trace commutes with `ψ` after the radius rescaling; omitting the field-change
  coordinate map breaks this square.

### 2.6 The native ψ complex

Define the ψ complex Cψ(M) on `CochainComplex (ModuleCat C) ℤ`, over any scalar ring `C` on which `ψ` is linear,
with `M` in degrees 1,2 and differential `ψ−1`, and zero terms elsewhere. The constructors
its terms and its differential specify these objects and the sole differential.
Define the map Cψ(h) for a
linear `h` commuting with `ψ`, with `h` in both degrees. Use the native short-complex cycles and homology
comparisons to identify
`H¹(CψM)=ker(ψ−1), H²(CψM)=coker(ψ−1)`, and all other `H^i=0`. The `H¹` map sends a cycle to its actual
element of `M`; the `H²` map is the actual quotient.  Source: KPX Definition 4.2.2, pp.36–37, with this explicit cohomological degree convention.
*Needs:* §2.4 fixed spaces and cokernel; Mathlib CochainComplex.of and short-complex homology.

**API.**

- A linear map commuting with ψ acts in both nonzero degrees; these maps preserve identity and composition.
- The cycle inclusion identifies H¹ with ker(ψ−1), the quotient identifies H² with coker(ψ−1), and other
  degrees vanish, naturally in such maps.

**Checks.**

- For `ψ=id` on a nonzero `M, H¹=M` and `H²=M`, while `H⁰=0`; a degree-0,1 complex has the wrong shift.
- For `ψ=0`, the differential is `−id`, so both cohomology groups vanish.
- If `h` is multiplication by 2 and `k` by 3, the induced map in each degree and each homology group is
  multiplication by 6 for k∘h.

### 2.7 Compact character spaces and scalar Mellin coordinates

Consume PadicFunctionalAnalysis §§4.3–4.4 and 4.7 for the one-variable stages, algebraic distribution
carrier and quantitative Amice bijection. Construct the compact-type inductive-limit topology on those
stages and identify its continuous strong dual with that carrier by the supplied norm inequalities;
then construct the multivariable and finite-component adapters on this carrier.
*Needs:* PadicFunctionalAnalysis §§4.3–4.4 and 4.7 analytic stages and Amice estimates;
PadicMeasuresIwasawaAlgebras §3a.1 unit components; RigidAnalyticGeometry §§1.1–1.4.

For a compact abelian p-adic Lie group `G` with open `ℤ_p^d` subgroup, construct the compact character space W_G
representing continuous characters `G→Aˣ` on affinoid `ℚ_p`-algebras `A`. On a chosen principal subgroup the
universal characters use `d` open-disc coordinates; retain the finite quotient and glue the finite character
components by restriction, without assuming they all split over `ℚ_p`. Construct change-of-generators maps,
their cocycle and inverse, and finite coefficient field extension. For `K^×` use `K^×≃ϖ_K^ℤ×O_Kˣ` to construct
the character space of Kˣ as the unit character space times `G_m`, and prove its
uniformizer-independent representing property. Source: KPX §6.1, especially Proposition 6.1.1 and Remark
6.1.2, pp.54–56. The `ℤ_p^×` components and their integral universal characters are the supplied
PadicMeasuresIwasawaAlgebras/PadicFunctionalAnalysis objects.
*Needs:* PadicFunctionalAnalysis §§4.3–4.4 and 4.7 analytic stages and Amice estimates;
PadicMeasuresIwasawaAlgebras §3a.1 unit components; RigidAnalyticGeometry §§1.1–1.4.

For this compact abelian `G`, let D(G,E) be the continuous dual of locally
`ℚ_p-analytic` E-valued functions with its strong topology. Construct the scalar Mellin algebra isomorphism
with `O(W_G)_E`, sending `μ` to the function `δ↦μ(δ)`. Prove convergence on each closed
weight polydisc, inverse coefficient recovery, convolution/multiplication, point mass/universal character,
continuity and finite E-extension. Construct it first on the open `ℤ_p^d` subgroup by analytic binomial
coefficients and then compare the finite-index component decomposition and descent. This local abelian Fourier
theory has no nonabelian manifold or general distribution-module claim. Sources: KPX §2.1 and §4.2 for the
one-variable `Γ` application; its §6.1 for general unit character spaces; Schneider–Teitelbaum, *p-adic
Fourier theory*, §2, the `ℚ_p-analytic` Fourier transform and its base-change interpretation. Arbitrary
affinoid tensor extension and stage exactness are §2.8; the uniform coadmissible presentation criterion is §1.1a.  Export the rigid character space and its universal, component,
pullback and finite-base-change API as the geometric character-space interface, and the Mellin transform
with its moment coefficients and extensionality as this same transform. Their topological algebra
isomorphism uses the strong dual topology just constructed.
*Needs:* PadicFunctionalAnalysis §§4.3–4.4 and 4.7 analytic stages and Amice estimates;
PadicMeasuresIwasawaAlgebras §3a.1 unit components; RigidAnalyticGeometry §§1.1–1.4.

**API.**

- Characters of compact G are represented by W_G, with evaluation and coefficient pullback; changing
  principal generators gives inverse maps satisfying the cocycle law.
- If ϖ′=uϖ, the character coordinate a changes to δ(u)a; this identifies the same character of Kˣ.
- The Mellin transform sends a point mass at g to δ(g), convolution to multiplication and moments to the
  analytic coefficients; coefficient recovery makes it injective.
- Finite coefficient extension commutes with the strong-dual Mellin isomorphism and with the
  finite-component descent.

**Checks.**

- For `G=ℤ_p`, the character sending 1 to `1+T` is universal on the open disc; `T=0` is the trivial character
  and `T=−1` is outside the character domain.
- For `G=ℤ₂^×`, trivial and sign characters give different evaluations on `[−1]`. Collapsing to the principal
  coordinate `[5]−1` fails the representing property.
- If `ϖ′=uϖ`, then the uniformizer value changes from a to `δ(u)a`; a character of `K^×` is unchanged. The
  multiplicative parameter must be invertible.
- A point mass at g has Mellin transform `δ(g)`; the mass at the identity gives 1, whereas the zero
  distribution gives 0.
- Convolution of masses at g,h gives the universal character at gh. Under `g↦g⁻¹` the transform is
  precomposition by `δ↦δ⁻¹`, fixing the involution used later.
- On each closed disc the inverse transform recovers every analytic coefficient, not just values at
  finite-order characters; a function vanishing on one torsion component is not identified with the zero
  distribution on all `G`.

### 2.8 Relative analytic Γ rings

For a compact abelian `Γ_K` with an open principal `ℤ_p` subgroup, define R_A^∞(Γ_K)
by A-completed scalar extension of `D(Γ_K,ℚ_p)`, equivalently functions on `A×W_{Γ_K}`. Construct it as the
inverse limit of the closed weight-disc affinoids `A⊗̂Λ_n`, retaining every finite torsion component. Define
R_A^[s,r](Γ_K), R_A^r(Γ_K) and the Robba-type R_A(Γ_K) by the analogous
Laurent/annulus coordinate rings and their limits. The latter permits boundary annulus coordinates; it is
larger than the ring of functions on the entire open weight disc. A generator change is transported by the
Mellin coordinate isomorphism, not by relabeling an indeterminate without its convergence domain. Sources: KPX
§2.1, pp.7–15, and Theorem 3.1.1, pp.25–28; §2.7 for the scalar transform.
*Needs:* §2.7 Mellin coordinates; RigidAnalyticGeometry §§1.1–1.4; PadicFunctionalAnalysis §§1.3–1.4 and
2.2–2.4 strict Banach splittings.

Construct the A-coefficient Mellin comparison on each disc: use the bounded coordinate expansions and the
strict completed tensor comparisons proved here from the Banach models and split resolutions, then prove
compatibility of the disc restrictions and take the inverse limit. Prove noetherianity of the Banach stages,
flat transition maps and strictness of finite presentations on each stage. These local scalar-change
statements use the bounded expansions, without a global uniform-presentation theorem. Sources: KPX
§2.1, especially Remark 2.1.14 and Lemma 2.1.15, pp.12–14.
*Needs:* §2.7 scalar Mellin and character coordinates; RigidAnalyticGeometry §§1.1–1.4;
PadicFunctionalAnalysis §§1.3–1.4 and 2.2–2.4 for Banach models and strict splittings.

**API.**

- Restriction of closed weight discs gives flat maps of noetherian Banach stages; finite presentations are
  strict with their canonical module topologies.
- The A-coefficient Mellin isomorphisms commute with disc restrictions and give the inverse-limit comparison.
- Annular coordinates and generator changes respect their convergence domains; inverse γ−1 is permitted only
  on annuli avoiding its zero.

**Checks.**

- For `A=E` the construction is the scalar distribution/Mellin ring, with its original Fréchet topology.
- At `p=2` both sign components are retained; evaluation at the sign character and evaluation at the trivial
  character differ on `[−1]`.
- On the principal component, `[γ]−1` is the disc coordinate. Its inverse is not a function on the whole disc
  containing the trivial character, although it is defined on an annulus avoiding zero.
- At a character η, evaluation is defined by γ−η(γ) and its finite torsion component. On a trivial line the
  specialized Γ operator is
  multiplication by 1−η(γ); at η=1 it is zero, whereas at η(γ)=2 it is −1. Thus its definition uses the coordinate ring, before any cohomological perfectness result.

### Examples

The coefficient-extraction polynomial example proves both the projector formula and the failure of
unconditional generation by `ψ`-fixed vectors. The mod-p example explains why integral `ψ` must precede the
trace quotient. The identity-operator `ψ` complex fixes the shift used by every Iwasawa comparison below.

### Dependencies

Layer 1 supplies the actual annuli, Frobenius linearizations and their coordinate topologies. The abstract
tensor construction uses only the native library. Coleman and measure `ψ` are inputs only through the exact
supplier contracts.

## Layer 3: signed Herr comparison and arithmetic descent

### 3.1 Native Herr complexes and functoriality

Let `M` be a C-module and `φ,ψ,γ` commuting C-linear operators, except that no `φψ=ψφ` condition is imposed:
require `ψφ=id` and that `γ` commutes with each. Define Cφ,γ(M) and Cψ,γ(M) by the
displayed signed differentials. Frobenius and `Γ` semilinearity are handled by restricting to their common
fixed coefficient ring `C`. Define the component maps d⁰ and d¹ and prove
the square-zero identity. Construct the complexes using `ModuleCat.ofHom` and `CochainComplex.of`;
`d¹d⁰=0` uses exactly `γφ=φγ` or `γψ=ψγ`. For an intertwining `h`, the induced Herr map of h has components
`h,h⊕h,h`.  Sources: KPX Definition 2.3.3, p.21; BHS §3.3, pp.342–344, with the degree-two sign
adapter below.
*Needs:* §2.5 period operators; native ModuleCat, CochainComplex.of and CochainComplex.ofHom.

**API.**

- The displayed differentials compose to zero when γ commutes with the relevant operator; an intertwiner
  acts by h,h⊕h,h.
- Induced maps preserve identities, composition, addition and restriction to the common fixed scalar ring.

**Checks.**

- On `ℚ` with `φ=2` and `γ=3, d⁰(7)=(7,14)` and `d¹(5,11)=−1`.
- Replacing the minus sign in `d¹` by plus makes `d¹d⁰(1)=4` in this example, so commutation alone would not
  prove it a complex.
- With `φ=γ=id`, both differentials vanish, giving `H⁰=M, H¹=M²` and `H²=M`.
- Intertwiners 2 and 3 compose to 6 in every term; a map only on the diagonal degree-one summand is wrong.

### 3.2 The signed comparison and its kernel

Construct F : Cφ,γ(M)→Cψ,γ(M) with components

```text
F⁰=id,  F¹(a,b)=(−ψa,b),  F²(c)=−ψc.
```

*Needs:* §3.1 signed differentials; §2.4 projector and ψ-zero decomposition.

Define the degree-one component F¹; prove commutation of the comparison with differentials for both chain squares. Prove
both chain squares from `ψ(φ−1)=1−ψ`. Each degree map is surjective, with a graded section id, `diag(−φ,id),
−φ`. The graded section is not asserted to be a chain map. Construct the kernel complex: degree zero is zero,
degree one is `kerψ` in the first summand, degree two is `kerψ`, and its differential is `γ−1`. Thus it is
acyclic exactly when `γ−1` is bijective on `kerψ`. Sources: KPX Proposition 2.3.6, p.22, and the `ψ`
comparison used in §4.2.
*Needs:* §3.1 signed differentials; §2.4 projector and ψ-zero decomposition.

**API.**

- With ψφ=id and γ commuting with both operators, F is a degreewise surjective chain map.
- Its kernel is the two-term γ−1 complex on kerψ in degrees 1,2, so it is acyclic exactly when this
  restricted operator is bijective.

**Checks.**

- With `φ=ψ=id, F¹(a,b)=(−a,b)` and `F²=−id`. The comparison is not the identity in degree one.
- In the polynomial example `φ(U)=U³, ψ(U³)=U`, one has `F²(U³)=−U` and `F²(U)=0`.
- If `γ=id` and `kerψ≠0`, the kernel differential is zero and the comparison is not a quasi-isomorphism.
  Surjectivity alone cannot prove the Herr theorem.

### 3.3 Resolvent, corrected section and homotopy

Assume `B=(γ−1)|kerψ` is an isomorphism. Define q = inclusion ∘ B⁻¹ ∘ P, with `P=1−φψ`.
Prove `Bq=qB=P` as ambient maps, `qφ=0` and `ψq=0`. Define the corrected chain section

```text
S⁰=id,  S¹(a,b)=(−φa−qb,b),  S²(c)=−φc.
```

*Needs:* §3.2 comparison and kernel; §2.4 projector; Mathlib Homotopy and HomotopyEquiv.

Prove `FS=id`. Define `H²(c)=(qc,0), H¹=0` and all other components zero. Then `id−SF=dH+Hd` on `Cφ,γ`.
Package these maps and this equation as native `Homotopy` and `HomotopyEquiv`, obtaining
the signed Herr homotopy equivalence and its canonical native homology isomorphisms. Source: the kernel proof of KPX
Proposition 2.3.6, p.22, expanded to an explicit contracting homotopy. The formula is an algebraic consequence
of the inverse on `kerψ`, not an independent period-theoretic assertion. The comparison homotopy gives the two nonzero component identities.
*Needs:* §3.2 comparison and kernel; §2.4 projector; Mathlib Homotopy and HomotopyEquiv.

Define the degree-one formula S¹. Prove the chain-section identities: both chain squares and the
right-inverse equation, assuming `ψφ=1`, commutation of γ with φ and ψ, and the four resolvent identities
`(γ−1)q=P`, `q(γ−1)=P`, `qφ=0` and `ψq=0`.
*Needs:* §3.2 comparison and kernel; §2.4 projector; Mathlib Homotopy and HomotopyEquiv.

**API.**

- When B is invertible, q has Bq=qB=P, qφ=0 and ψq=0; these identities make S a chain map with FS=id.
- The displayed H satisfies id−SF=dH+Hd, so the resulting homology isomorphisms are those of the native
  homotopy equivalence.

**Checks.**

- If `ψφ=φψ=id`, then `P=q=0` and `S¹=diag(−φ,id)`, the elementary inverse of `F`.
- In the polynomial example take `γ=2id`, so `B=id` and `q=P`. Then `S¹(0,U)=(−U,U), S²(U)=−U³, H²(U)=(U,0)`,
  while `H²(U³)=0`.
- For that example the uncorrected section sends (0,U) to (0,U); its chain-square error is `P(U)=U`. The `−q`
  term cancels exactly that error.
- For `γ=id` on a nonzero `kerψ` there is no `q` with `Bq=P`; this excluded case cannot be hidden in an
  abstract choice of inverse.

### 3.4 Generator change and finite torsion conventions

For a commuting operator `G` and integer `n≥0`, define `Q_n = Σ_{i=0}^{n−1}G^i`. The chain
map from `γ` to `γ^n` has components id, `diag(id,Q_n), Q_n`, since `γ^n−1=(γ−1)Q_n`. This is a chain map for
every `n`, not an isomorphism for every `n`. On a principal `ℤ_p` subgroup, for generators related by
`u∈ℤ_p^×` construct the generator-change equivalence using the continuous completed-group-algebra unit `(γ^u−1)/(γ−1)`,
and prove cocycle and inverse formulas. For the full procyclic `Γ_K/Δ_K` with prime-to-p torsion of order `m`,
a generator exponent lies in `(lim_n ℤ/(mp^n)ℤ)^×`, with both its finite and `ℤ_p` components specified.
Define the ratio on the trivial torsion component by the `ℤ_p` power series and on the other components by the
invertible `γ−1` operator; descend the component calculation after a splitting coefficient extension. A bare
`ℤ_p` exponent does not specify the finite component. Source: KPX §2.3, pp.20–22; the group-algebra and Mellin
supplier contracts.
*Needs:* §§3.1–3.3; §§2.7–2.8 Mellin coordinates; TauCeti.completedGroupAlgebra and its character-division
maps; §0.6 coherent bar action.

Also construct the Γ-action homotopy: the diagonal action of `γ^n` on the Herr complex is homotopic to
the identity, with `H¹(a,b)=Q_n b` and `H²(c)=(Q_n` c,0). Direct substitution gives `γ^n−1=dH+Hd` in all three
degrees. Extend this formula to continuous powers on a principal subgroup using the completed geometric-sum
operator. The `n=0` homotopy is zero and `n=1` uses `H¹(a,b)=b, H²(c)=(c,0)`. These homotopies identify lift
changes in derived finite-quotient descent; their coherent composition is obtained from the canonical
bar-resolution action, not by assuming arbitrary chosen homotopies compose strictly.
*Needs:* §§3.1–3.3; §§2.7–2.8 Mellin coordinates; TauCeti.completedGroupAlgebra and its character-division
maps; §0.6 coherent bar action.

Construct the arithmetic Herr complex on `M^{Δ_K}` with the p-primary convention. On rational coefficients
averaging over `Δ_K` is exact, even at `p=2`. Compare with the all-finite-torsion convention by decomposing
prime-to-p torsion characters; nontrivial torsion-character summands have an invertible `γ−1` and are
contractible. Integrally require the group order to be invertible whenever averaging is used. Source: KPX
Definition 2.3.3 and Remark 2.3.4, pp.20–21.
*Needs:* §§3.1–3.3; §§2.7–2.8 Mellin coordinates; TauCeti.completedGroupAlgebra and its character-division
maps; §0.6 coherent bar action.

**API.**

- For n≥0 the finite sum gives γ^n−1=(γ−1)Q_n and a chain map; generator exponents that are units give
  inverse and cocycle-compatible equivalences.
- Intertwiners commute with generator-change maps, which preserve the normalized field comparison.
- Rational finite-torsion averaging and the all-torsion adapter preserve the cohomology; integrally
  averaging requires an invertible group order.

**Checks.**

- `Q₀=0` and `Q₁=id`. For `G=2id` over `ℚ, Q₃=7id`; these computed values fix the summation bounds.
- For `G=id` over `𝔽₃, Q₃=0`, so `γ↦γ³` is not an isomorphism without the generator/unit hypothesis.
- At `p=2` the full unit group is `{±1}×(1+4ℤ₂)`; 5 generates the principal factor, not the full group. At odd
  `p` a `ℤ_p-unit` power on the principal factor alone does not specify the exponent modulo `p−1` on the
  finite factor.
- Over `ℚ₂, (1+s)/2` is the projector for `s²=1`. Over `ℤ₂` that formula is undefined; §3.7 supplies derived
  descent instead.

### 3.4.1 Herr comparison over the completed coefficient ring

For every p-adic field `K` of the Conventions, and every finite p-primary representation
`T` of `G_K`, construct the natural comparison
`RΓ_cont(G_K,T) ≃ C_{φ,Γ_K}(D(T))` for the étale module on the completed integral Cohen ring.
Use the Artin–Schreier–Witt Frobenius resolution on the separable norm field and continuous
Hochschild–Serre for `H_K ⊂ G_K`. On the procyclic quotient use the resolution by `γ−1`,
retaining prime-to-`p` torsion invariants. At `p=2` with nontrivial 2-torsion, use derived
descent from `K(μ₄)` with the coherent quotient action. Section 3.7 develops this adapter.
The cup comparison is with the ordinary Galois cup product, with the signs of §§3.1 and 3.4.
In particular the comparison is independent of the local invariant.

For a finite free `O_E`-lattice, take the derived inverse limit of the comparisons modulo
`ϖ_E^m`, identifying the degreewise cochain limit and the completed Herr model.
Retain the Milnor term on cohomology until its vanishing is proved; surjective coefficient
transitions do not imply that the finite-level cohomology groups are finite. For
`V=T[1/p]` invert `p`; a continuous cochain from the compact power of `G_K` has bounded
image in `V` and takes values in a common lattice multiple. The resulting comparison is
independent of the lattice and retains coefficient extension, restriction and corestriction.
(Herr, *Sur la cohomologie galoisienne des corps p-adiques*, Introduction and Theorem 2.1.)

*Needs:* §1.0; §§3.1, 3.4; NoncommutativeAndEquivariantIwasawa §F.3 for continuous cochains, Hochschild–Serre and compact coefficient limits; PerfectoidTowers §P9.0; Tau Ceti `TauCeti.ComplexTower` for the Milnor sequence.

**Checks.**

- For `K=W(𝔽̄_p)[1/p]` and odd `p`, the degree-one comparison for `μ_p` computes
  `K^×/(K^×)^p`. By the p-adic logarithm the principal units contribute
  `p W(𝔽̄_p)/p² W(𝔽̄_p)≃𝔽̄_p`, so this cohomology group is infinite.
- At `p=2`, the finite quotient bar construction keeps the descent terms before rationalization.

### 3.4a Field Herr comparison, Euler characteristic and duality

Here `E/ℚ_p` and `K/ℚ_p` are finite, and all Robba coefficients are field-valued. The constructions below
use §1.0b's field slope filtration and localization, without relative finiteness or the later ψ-finiteness
argument of §4.3. Prove the finiteness and duality bootstrap first with `E=ℚ_p`, using Shapiro to reduce
the slope arguments to `K=ℚ_p`. Obtain the auxiliary objects over general K and E by scalar extension.
Recover the general E-valued cohomology theorems by the coefficient restriction and trace comparison below.
*Needs:* §0.6 field cochains and Tate duality; §1.0 field realization; §1.0b supplied slope filtration;
§§3.1–3.4 signed complexes, torsion and generator conventions; preceding field bootstrap steps in this
subsection.

**Étale Robba comparison over a finite local field.** For finite `K/ℚ_p` and a finite-dimensional
continuous `E`-representation `V`, use §3.4.1 over the completed coefficient ring. Prove that
extension to the overconvergent and Robba models gives the same derived comparison, preserving
cocycles, transfer and tensor maps. Transfer finiteness, the Euler formula and local duality from
§0.6 to étale modules. The cohomological cup is the signed tensor cup, with degree-one formula
`x₂⊗γ(y₁)−x₁⊗φ(y₂)`, and its invariant is the normalized Galois invariant. Sources: Liu §2, especially
Theorem 2.8 and Corollary 2.9; KPX Proposition 2.3.7 and Definition 2.3.10, pp.22–23.
*Needs:* §3.4.1; §0.6 field cochains and Tate duality; §1.0 field realization; §1.0b supplied slope filtration;
§§3.1–3.4 signed complexes, torsion and generator conventions; preceding field bootstrap steps in this
subsection.

**API.**

- The field comparison preserves cups, field trace and the normalized invariant; Euler characteristic is
  −[K:ℚ_p]rank(M).
- Field duality identifies the Tate-dual cohomology with the vector-space dual in complementary degree two,
  including the non-étale induction below.

**Checks.**

- The trivial field line has `h⁰=1`, `h²=0` and `h¹=[K:ℚ_p]+1`.
- The Tate line has `h⁰=0`, `h²=1` and the same Euler characteristic as the trivial line.
- With trivial scalar operators, `(1,0)∪(0,1)=−1` and `(0,1)∪(1,0)=1`, fixing the degree-two sign.

**Torsion Herr calculation.** Define generalized field `(φ,Γ_K)`-modules as finitely presented Robba
modules with commuting continuous actions and invertible Frobenius linearization. For a Robba-torsion object
S, construct field t-torsion Herr cohomology: `φ−1` is surjective, `H²(S)=0`, and
`dim_E H⁰(S)=dim_E H¹(S)<∞`, hence `χ(S)=0`. Reduce by Shapiro to `K=ℚ_p`, filter S by pure t-power-torsion
objects, and use the cyclotomic product localizations modulo `t^k`. Frobenius shifts the product factors;
the finite-level Γ calculation bounds the invariants and coinvariants. Sources: Liu §3, especially
Proposition 3.1, Theorem 3.3, Theorem 3.7 and Corollary 3.8, manuscript pp.17–22.
*Needs:* §0.6 field cochains and Tate duality; §1.0 field realization; §1.0b supplied slope filtration;
§§3.1–3.4 signed complexes, torsion and generator conventions; preceding field bootstrap steps in this
subsection.

**Checks.**

- For `S=0` all groups vanish and the Euler characteristic is zero.
- For `K=ℚ_p` and `S=R_E/tR_E`, one has `h⁰=h¹=1` and `h²=0`; zero Euler characteristic does not imply
  acyclicity.
- For a t-power-torsion quotient, the φ shift on its cyclotomic product factors is retained; replacing it
  by the identity loses the surjectivity of `φ−1`.

**t-twist finiteness and Euler invariance.** For a finite-projective field module D and every integer n,
prove the field t-twist comparison: `H^i(t^nD)` is finite-dimensional if and only if `H^i(D)` is, for each `i=0,1,2`;
when these groups are finite, `χ(t^nD)=χ(D)`. Use the long exact sequence of `tD→D→D/tD` and the preceding
torsion calculation, then iterate in both directions. This asserts finiteness and Euler invariance, not
isomorphisms on individual groups. Source: Liu Lemma 4.1, manuscript p.22.
*Needs:* §0.6 field cochains and Tate duality; §1.0 field realization; §1.0b supplied slope filtration;
§§3.1–3.4 signed complexes, torsion and generator conventions; preceding field bootstrap steps in this
subsection.

**Checks.**

- The case `n=0` is the identity comparison.
- Over `ℚ_p`, `R_E` has a fixed constant whereas `tR_E` has `H⁰=0`; t-twist invariance cannot mean equal
  cohomology dimensions in each degree.
- The torsion quotient in `0→tD→D→D/tD→0` contributes Euler characteristic zero even when its `H⁰,H¹`
  are nonzero, so the Euler equality still holds.

**Auxiliary pure extension.** For every integer `d≥1`, construct the rank-d auxiliary pure extension, a
rank-d pure field module of slope `−1/d` in the standing KPX convention, with a filtration whose first
nonzero term is `tR` and whose remaining successive factors are unit lines. Induct by a nonsplit extension
over `R_{ℚ_p,ℚ_p}` of the unit line by the rank-`d−1` object. Its nonzero `H¹` follows solely from the
étale unit Euler formula, t-twist invariance and extension additivity. A destabilizing subobject would inject into the unit quotient
and force the extension to split, proving purity using integral degrees over `ℚ_p`. Extend this object to
`R_{E,K}` using §1.0b's scalar-extension compatibility of purity and the base change of its filtration.
Source: Liu Lemma 4.2, manuscript p.22; his slope `+1/d` has the opposite sign. No general field finiteness
theorem or ψ-cokernel theorem is used in this construction.
*Needs:* §0.6 field cochains and Tate duality; §1.0 field realization; §1.0b supplied slope filtration;
§§3.1–3.4 signed complexes, torsion and generator conventions; preceding field bootstrap steps in this
subsection.

**Checks.**

- At `d=1` the object is `tR`, of slope `−1`.
- At `d=2`, the split object `tR⊕R` has two slopes and fails the pure slope `−1/2` conclusion; the extension
  class must be nonzero.
- The object has determinant degree `−1` and rank d, so its slope is `−1/d`; dualizing the construction
  would give
  the wrong sign for §4.3.

**General field finiteness and Euler characteristic.** For every generalized field module D, prove
the field Euler formula: its Herr groups are finite-dimensional, vanish outside degrees 0,1,2,
and satisfy `χ_E(D)=−[K:ℚ_p]rank_(R_(E,K))(D)`, where rank ignores the torsion part. First take `E=ℚ_p`.
Use the torsion calculation, Shapiro and the slope filtration. For a pure module, tensor products, duals
and t-twists of the auxiliary
objects give a pure F of opposite slope with a filtration by integer t-twists of unit lines. Then `D⊗F`
is étale and is filtered by t-twists of D. The independent localization bound on `H⁰` and the long exact
sequences first give finiteness of `H¹`, then `H²`; t-twist invariance and Euler additivity give
`χ(D⊗F)=rank(F)χ(D)`. The étale formula therefore gives the `ℚ_p`-coefficient formula. For general E,
apply it to the restricted module, whose rank and cohomology dimensions are multiplied by `[E:ℚ_p]`,
and divide the resulting equality by that degree. Sources: Liu Theorem 4.3
and its proof, manuscript pp.22–23; KPX Theorem 2.3.11, p.24.
*Needs:* §0.6 field cochains and Tate duality; §1.0 field realization; §1.0b supplied slope filtration;
§§3.1–3.4 signed complexes, torsion and generator conventions; preceding field bootstrap steps in this
subsection.

**Checks.**

- Rank zero gives zero Euler characteristic, including nonzero Robba-torsion objects.
- For a non-étale pure rank-d object of degree `−1`, the Euler characteristic is still `−d[K:ℚ_p]`;
  reduction only to pure modules would not establish it.
- For an extension of two different slopes, the Euler characteristics add with their ranks; no pure-slope
  hypothesis is imposed on the result.

**General field Tate duality.** For every finite-projective field module D, prove field Herr Tate duality:
the normalized signed cup `H^i(D)×H^(2−i)(D^∨(1))→E` is perfect. First prove the two-out-of-three result
for a short exact sequence from the paired long exact sequences. Work first with `E=K=ℚ_p`, obtaining the
seed for `R(|x|)` and `tR` from a nonsplit étale extension `0→tR→U→R(|x|)→0`, using the general Euler formula and étale
duality. For a pure D use the degree `ν(D)=−deg(D)` in Liu's convention; duality permits `ν(D)≥0`.
At degree zero use étale duality. At positive integral degree s the Euler formula produces a nonsplit extension
`0→D→U→R(|x|)→0`. The slope argument gives pure factors of U with nonnegative ν-degree strictly below s,
whose total ν-degree is `s−1`; induction and the seed give duality for D. Shapiro and extension stability
then handle arbitrary K and slope filtrations with `ℚ_p` coefficients. Recover general E by the trace
comparison below, rather than applying this degree-lowering step to E-degrees. Sources: Liu Lemmas 4.4–4.5
and Theorem 4.7, manuscript pp.24–25; KPX Theorem 2.3.11, p.24. Retain naturality, restriction/trace and coefficient-field extension.
Integral/affinoid extensions are §3.6 and the residue normalization is §3.8. Section 4.3 uses the already
constructed the auxiliary pure extension, rather than supplying an input to this field proof.
*Needs:* §0.6 field cochains and Tate duality; §1.0 field realization; §1.0b supplied slope filtration;
§§3.1–3.4 signed complexes, torsion and generator conventions; preceding field bootstrap steps in this
subsection.

**Checks.**

- A nonzero-slope rank-one D is covered even though it need not come from a Galois representation.
- The degree-zero induction case is precisely the étale theorem; a slope filtration alone leaves the
  positive ν-degree cases unresolved.
- Over `E=K=ℚ_p`, the `d=2` auxiliary pure extension has `ν=1`; the lowering extension has total `ν=0`
  and is étale, whereas the split `tR⊕R` cannot replace that pure auxiliary object.
- For `K=ℚ_p`, `E=ℚ_p(ϖ)` with `ϖ²=p`, and `D=R_Ee` with `φ(e)=ϖe` and `γ(e)=e`, one has
  `ν_E(D)=1/2`. Every extension `0→D→U→R_E(|x|)→0` has `ν_E(U)=−1/2`; its pure factors cannot all have
  nonnegative ν-degree. The restricted D instead has rank 2 and integral `ν_(ℚ_p)=1`.

**Coefficient restriction and trace.** Construct field restriction of scalars for every finite `E/ℚ_p`,
identifying the Herr complex and cohomology of `Res_(E/ℚ_p)D` with the scalar restriction of those of D,
term by term, including torsion invariants and the signed differentials. If `n=[E:ℚ_p]`, its underlying
`R_K` rank and degree are `n rank_(R_(E,K))(D)` and `n deg_E(D)`; scalar extension instead preserves rank
and degree. Define the coefficientwise trace `Tr_R=1⊗Tr_(E/ℚ_p):R_(E,K)→R_K`. For finite-projective D,
construct the field trace-dual comparison: the isomorphism
`Res Hom_(R_(E,K))(D,R_(E,K)) ≃ Hom_(R_K)(Res D,R_K)` sends `f` to `Tr_R∘f` and commutes with φ, Γ and
Tate twists. Extend the supplied coefficient trace-dual equivalence to these Robba modules by scalar
extension and passage to finite-projective summands.
*Needs:* §0.6 field cochains and Tate duality; §1.0 field realization; §1.0b supplied slope filtration;
§§3.1–3.4 signed complexes, torsion and generator conventions; preceding field bootstrap steps in this
subsection; the coefficient trace-dual equivalence in the supplier contracts.

Prove field trace/cup compatibility: under these identifications the signed evaluation cup for the restricted module
is `Tr_R` applied to the E-linear evaluation cup. Its invariant satisfies
`inv_(ℚ_p)(Tr_R z)=Tr_(E/ℚ_p)(inv_E z)` for `z∈H²(R_(E,K)(1))`. Establish this equality from the étale
comparison and §0.6's coefficient naturality before invoking general field duality. Thus the restricted
pairing is exactly the trace of the E-valued pairing. The `ℚ_p` theorem and nondegeneracy of the trace
give E-linear perfectness, with the ranks and dimensions above. Sources: Liu §4, manuscript pp.22–25,
for the `ℚ_p` bootstrap; Stacks Tag 0BIL and Mathlib `Algebra.traceForm_nondegenerate` in
`RingTheory.Trace.Basic` for finite separable trace; §0.6 and the étale cup comparison for the invariant.
*Needs:* §§1.0–1.0b, 0.6 and the étale field comparison; native finite-projective duality.

**Checks.**

- For `E=ℚ_p` restriction and the trace dual map are identities, and the cup/invariant square is unchanged.
- For `E=ℚ_p(ϖ)`, `ϖ²=p`, the trace form on the basis `(1,ϖ)` has matrix `diag(2,2p)`; its dual basis
  is `(1/2,ϖ/(2p))`, including `p=2`. It is perfect over `ℚ_p` without asserting integral perfection.
- For a rank-r module, restriction has rank `nr` while its E-rank is r. For the ramified line above,
  the restricted Frobenius has determinant `−p` and ν-degree 1; the unrestricted ν-degree is `1/2`.
- For classes with E-valued invariant a, the restricted cup has invariant `Tr_(E/ℚ_p)(a)`. A nonzero
  trace-zero a need not stay nonzero; testing also the E-multiples of a is what detects nondegeneracy.

### 3.5 Invertibility on ψ-zero and field character calculations

For a finite-projective relative Robba `(φ,Γ_K)`-module `M` over an arbitrary affinoid `A`, prove that `γ_K−1`
is invertible on `(M^{Δ_K})^{ψ=0}`. More precisely, on sufficiently small compatible annuli it has a
continuous inverse satisfying annulus bounds, compatible with restriction, coefficient change and finite
extension. The proof chooses a small `Γ` subgroup, controls `(γ−1)` on finite Frobenius coordinates and
obtains an inverse by a convergent geometric series on the complement; finite generation over the analytic `Γ`
annulus gives the full generator statement. Source: KPX Theorem 3.1.1 and its proof, pp.25–28. This is a
rational Robba statement, not an integral assertion on every lattice. Construct the finite-projective
analytic `Γ`-annulus action on the `ψ`-zero radius models in this proof, using the ring carriers and
scalar-change maps of §§2.7–2.8 and the annular criterion of §1.1a. The local construction gives
projective pieces with one common generator bound m, hence (m,m)-presentations; §1.1a then gives the
global finite-projective annular module (KPX proof of Theorem 3.1.1, p.26).
*Needs:* §§1.1–1.2 radius models; §1.1a uniform presentation; §2.5 ψ estimates;
§§2.7–2.8 analytic annular action; §3.4a field Herr
comparison and slopes; ClassFieldTheory Layers 6–7 reciprocity.

For use in the later finiteness induction, construct the `ℚ_p` character line the character line R(δ) over ℚ_p for
continuous `δ:ℚ_p^×→E^×` with `φ(e)=δ(p)e` and `γ(e)=δ(χ(γ))e`. Prove its tensor/dual laws and the field
calculations: `H⁰` is one-dimensional exactly for `δ=x^k` with `k≤0`; `H²` is one-dimensional exactly for
`δ=|x|x^k` with `k≥1`; otherwise each is zero; dim `H¹=1+h⁰+h²`. Source: KPX Proposition 6.2.8 and Theorem
2.3.11, pp.24,58–59. A proof uses the field Herr theorem of §3.4a and the elementary slope/monomial
calculation; it does not use relative finiteness. This limited field calculation precedes the relative proof
deliberately. Also prove the field-valued rank-one classification over `ℚ_p` here: after a finite coefficient
extension if needed, twist the slope by an unramified character to obtain an étale line, use the field
representation equivalence and local class field theory, then undo the twist. Uniqueness descends the
character and its rank-one realization to `E`; the classification is over the original coefficient field. This
yields rank-one field classification over ℚ_p. For a nonzero equivariant map from a character line into a
finite-projective field Robba module, construct rank-one saturation: its saturation is finite projective of
rank one and has finite-projective quotient. On a radius annulus use the Bézout elementary-divisor calculation
on the coordinate tuple, remove its common factor and propagate this construction across smaller radii by
Frobenius; `Γ` stability follows from uniqueness of saturation. The invertible linearization then restricts to
the saturated line and quotient. This supplies the saturated rank-one identification needed in §5.6 without
using family classification. Source: the field case in the proof of KPX Lemma 6.2.13, p.61.
*Needs:* §§1.1–1.2 radius models; §1.1a uniform presentation; §2.5 ψ estimates;
§§2.7–2.8 analytic annular action; §3.4a field Herr
comparison and slopes; ClassFieldTheory Layers 6–7 reciprocity.

**API.**

- On sufficiently small ψ-zero radius models, γ−1 is invertible and its inverse commutes with further
  restriction and compatible scalar change.
- The ψ-zero analytic annular action agrees with the original Γ action on group elements.

**Checks.**

- For `δ=1, h⁰=1,h²=0,h¹=2`.
- For `δ=x|x|, φ(e)=e, γ(e)=χ(γ)e`, and `h⁰=0,h²=1,h¹=2`. For `δ=x, φ(e)=pe`, so this is a different character
  line.
- A nonexceptional unramified character with `δ(p)` outside the exceptional values has `h⁰=h²=0` and `h¹=1`.
- The zero module has a unique inverse on its zero `ψ` kernel. A general abstract module with `γ=id` and
  nonzero `kerψ` fails the arithmetic inverse theorem's period hypotheses.

### 3.6 Integral and affinoid Galois comparison

Use the integral Herr comparison of §3.4.1 on the completed ring and §3.6a for the general field comparisons with the integral overconvergent and rational Robba models. Use §3.4a for the finite-local-field Robba comparison. The ordinary
affinoid comparison below takes finite `K/ℚ_p` and a finite-projective `A`-representation.
For a finite projective `A`-module `V` with continuous `A`-linear `G_K`-action, construct the natural
quasi-isomorphism `RΓ_cont(G_K,V) ≃ C_{φ,Γ_K}(D_rig(V))` from continuous Galois cochains to the
arithmetic Herr complex over the Robba ring with coefficients in `A`. It extends the field comparison
and preserves restriction, transfer and coefficient pairing.
For rational Banach coefficients
use the Tate–Sen normalized trace decomposition, its strict continuous contracting complement and the
small-action matrix descent of §1.2; verify completed tensor exactness before extending from a finite
coefficient field to `A`. Sources: CC-1998 §III.5, pp.23–24; Pottharst Theorem 2.8 and Lemma 2.9,
pp.1598–1599; KPX Proposition 2.3.7, p.22.
*Needs:* §3.4.1; §0.6 continuous Hochschild–Serre and coefficient limits; §1.2 Tate–Sen effectivity; §2.5 period ψ;
§§3.3–3.5 rational Herr comparison; PadicFunctionalAnalysis §§1.3–1.4 and 2.2–2.4 strict Banach resolutions.

State period-resolution acyclicity through two precise quasi-isomorphisms. If `B̃_r` denotes the universal
extended overconvergent period ring on a compatible Frobenius radius model, prove
`A ≃ fib[A⊗̂B̃_r --(φ−1)→ A⊗̂B̃_{r/p}]` and `A⊗̂(B̃_r^{H_K}) ≃ RΓ_cont(H_K,A⊗̂B̃_r)`, with the prescribed period topologies and the
first map the constant augmentation. The field case uses the Frobenius exact sequence and the normalized-trace
continuous resolution; extend it to affinoid `A` through potentially orthonormalizable Banach presentations
and strict completed tensor exactness, as in Pottharst Lemma 2.9, p.1598. Identify the cochain comparison and
its contraction on the trace-zero summand, convergence and strictness before applying continuous
Hochschild–Serre. These are linear continuous-cochain assertions, not nonabelian `H¹(H_K,GL_d(B))=1`; treating
Banach modules as discrete does not prove them. For a finite local E-algebra `A`,
Herr cohomology and its Ext/Galois comparison are this ordinary specialization; its preliminary comparison uses the strict Banach resolutions above. General derived coefficient change
is the later theorem of §4.5; perfectness, Euler characteristic and relative evaluation duality are §4.4. The full-torsion/p-primary adapter is §3.4, including its signed trace.
*Needs:* §0.6 continuous Hochschild–Serre and coefficient limits; §1.2 Tate–Sen effectivity; §2.5 period ψ;
§§3.3–3.5 rational Herr comparison; PadicFunctionalAnalysis §§1.3–1.4 and 2.2–2.4 strict Banach resolutions.


**API.**

- Integral comparison commutes with reduction before rationalization; the affinoid comparison retains
  nilpotent coefficients.
- Both comparisons preserve finite flat coefficient change, restriction, corestriction and tensor cups;
  general derived base change is the later assertion of §4.5.

**Checks.**

- For a finite trivial module, the comparison is the Artin–Schreier–Witt comparison on `H_K` and the actual
  `Γ` resolution, with `H⁰` equal to its fixed elements.
- For a lattice `T`, reduction to `T/p^n` must commute with the comparison; inverting `p` before taking the
  coefficient inverse limit is not the construction.
- For a continuous `A` representation with nonzero infinitesimal action, the comparison preserves the
  nilpotent action and its extension class.
- The dyadic integral trivial representation is routed through §3.7; using ordinary invariants under its `C₂`
  quotient fails the finite-coefficient test there.

### 3.6a Overconvergent and Robba comparison over perfect residue fields

For every p-adic field `K` and every prime `p`, prove that scalar extension and the natural
comparison maps identify the completed and integral overconvergent `φ`-Herr complexes of a
Galois lattice `T` with `RΓ_cont(G_K,T)`. For `V=T[1/p]`, also identify the rational
overconvergent and Robba `φ`-Herr complexes with `RΓ_cont(G_K,V)`. Use Gao–Zhao,
[*Cohomology of (φ,τ)-modules*](https://arxiv.org/abs/2402.02492), Theorems 10.6 and 10.10.
For the rational comparison use the Frobenius complexes over the perfect period rings and
the comparison with locally analytic vectors on closed annuli before descending to the
ordinary Robba ring. Compare the bounded overconvergent and Robba Frobenius complexes
by their Proposition 9.7. Recover the integral comparison from the exact sequence
`0 → D†(T) → D†(T)[1/p] ⊕ D(T) → D(T)[1/p] → 0`, using the reduction
`D†(T)/p^n ≃ D(T)/p^n` and the completed comparison of §3.4.1. Use derived cyclotomic
descent as in §3.7 at `p=2`.

**Explicit ψ comparison over the completed unramified tower.** For odd `p`, let `F` be
finite unramified over the completion of the unramified `ℤ_p`-extension of `ℚ_p`.
Use Loeffler–Zerbes, [*Ultra-Kolyvagin systems and non-ordinary Selmer groups*](https://arxiv.org/abs/2511.08793v2),
§2.2, Propositions 2.3 and 2.5. Compare the signed `φ` and `ψ` complexes using the
`γ−1` calculation on `D^{ψ=0}`. Prove surjectivity of `ψ−1` by prime-to-`p`
residue descent and the overconvergent cokernel injection, and use the bounded-to-Robba
comparison on `φ−1` cokernels for the rational Robba model. Identify `H¹` by the étale
extension class, `H⁰` by fixed vectors and `H²=0` by the `ψ`-cokernel calculation.
Use the maps of §3.4.1 on the completed ring.

*Needs:* §§1.0, 1.3, 2.5, 3.2, 3.4.1.

### 3.7 Dyadic derived descent

For `p=2` put `K′=K(μ₄), Q=Gal(K′/K)`, of order one or two. Construct dyadic derived Herr descent for T as the total
complex of the finite-group bar resolution acting coherently on the torsion-free-subtower Herr complex.
Transport the canonical homotopy-coherent `Q` action from the norm-field continuous bar resolution through the
torsion-free Herr roof. Conjugation and choices of lifts act by the chain maps of §3.4; its explicit
homotopies for `Γ` actions account for lift changes, while the bar resolution supplies their higher cocycle
coherences. Compare this totalization with `RΓ(Q,RΓ(K′,T))` and hence `RΓ(K,T)` by compact continuous
Hochschild–Serre. The construction may be unbounded before the Galois comparison truncates it. It is not a
two-term averaging construction. Prove compatibility with the cofinal `K′` cyclotomic tower and corestriction.
Sources: §0.6 and its continuous Hochschild–Serre comparison, CC-1999 §II.1–§II.3, pp.11–15, and KPX's torsion
convention in §2.3, pp.20–21.
*Needs:* §0.6 coherent finite-quotient descent; §§3.1–3.4 signed complexes and action homotopies; §3.4.1’s Frobenius resolution over the torsion-free subtower.

**API.**

- Derived finite-quotient descent commutes with restriction and corestriction and identifies the
  totalization with the integral Galois complex.
- After inverting 2, exact averaging identifies that totalization with the rational invariant Herr complex.

**Checks.**

- If `K` already contains `μ₄, Q=1` and totalization is the torsion-free-subtower complex.
- For `Q=C₂` acting trivially on `𝔽₂, H¹(Q,𝔽₂)=𝔽₂`, whereas ordinary invariants placed in degree zero have no
  such `H¹`.
- Over `ℚ₂` the higher finite-group cohomology vanishes by averaging; rationalization gives the rational
  invariant convention.
- Corestriction across a degree-two tower step is the norm map; replacing it by an invariants inclusion gives
  a wrong degree factor.

### 3.8 Cups, residue normalization and field maps

Construct the Herr cup product for integral and affinoid coefficients extending §3.4a and compatible with the supplied
continuous cup. For degree-one cycles `x=(x₁,x₂), y=(y₁,y₂)`, fix
`x∪y=x₂⊗γ(y₁)−x₁⊗φ(y₂)`, with the other degrees obtained from the signed total-complex convention. Prove the
Leibniz rule, associativity on cohomology and the Galois comparison square. Source: KPX Definition 2.3.10,
p.23, and the pairing conventions surrounding Theorem 2.3.11, pp.24–25.
*Needs:* §3.4a field cup normalization; §3.4 generator adapters; §3.6 period comparison; §2.5 trace;
TauCeti.ContCohomology.explicitCup11 and explicitCor1.

For `K=ℚ_p` define the logarithmically normalized Herr residue on `H²(R_E(1))` by Res(f `dπ/(1+π))/logχ(γ)`. The logarithm is nonzero
because `γ` is a genuine infinite-order generator after the finite factor is removed. Carry the nonzero scalar
`C_p` determined by `Res_Herr = C_p · inv_K`. KPX Remark 2.3.12, p.24, does not establish the
reported numerical value; no such value is assumed here. Prove independence under generator change, and use
the same `C_p` in every specialization below. Define no unsupported single-coordinate residue formula for
arbitrary `K`.
*Needs:* §3.4a field cup normalization; §3.4 generator adapters; §3.6 period comparison; §2.5 trace;
TauCeti.ContCohomology.explicitCup11 and explicitCor1.

Construct Herr restriction, Herr corestriction and the Herr Shapiro comparison using finite field induction, coefficient
trace and coset trace. Prove transitivity, projection formula, comparison with existing continuous transfer,
and `cor∘res=[K′:K]`. Source: KPX Lemma 2.3.5 and Proposition 2.3.7, p.22. Their field specialization uses the
same trace and coset maps as the integral/affinoid comparison.
*Needs:* §3.4a field cup normalization; §3.4 generator adapters; §3.6 period comparison; §2.5 trace;
TauCeti.ContCohomology.explicitCup11 and explicitCor1.

**API.**

- Residue kills boundaries and induces the degree-two map; with the prescribed logarithm and generator it is
  C_p times the local invariant.
- Restriction and corestriction preserve the cup/trace square and generator change preserves this normalization.

**Checks.**

- For trivial scalar actions, `(1,0)∪(0,1)=−1` and `(0,1)∪(1,0)=+1`. This fixes the degree-two sign.
- `χ_ur∪κ(p)` has Tate invariant `+1`, so its Herr residue is `C_p`, not an assumed 1.
- If `γ` is replaced by `γ^u`, numerator and log denominator acquire the same generator factor on `H²`.
- On a trivial coefficient class, restriction followed by corestriction multiplies it by the full field
  degree, including both the norm-field and coset indices.

### 3.9 Localized Artinian coefficients and equivariant cohomology

Let `A` be a finite local E-algebra and let `M` be finite free over `R_{A,K}[1/t]`, with a stable
finite-projective underlying `R_K` lattice `D` whose localization is `M`. Define the localized Artinian Herr complex of M as
`colim_n Cφ,γ(t^{−n}D)`, independently of `D`. Construct the localized `Ext¹` comparison and coefficient
compatibility. Do not infer that an `R_A`-stable lattice exists from the given underlying lattice. Source: BHS
§3.3, Remark 3.3.1 and complex (3.10), p.342, and formulas (3.11)–(3.13), p.343. Lemma 3.3.5, pp.344–345,
supplies the localized de Rham realization. BHS uses all finite torsion invariants and the opposite
degree-one-to-two sign; first use the rational torsion-convention comparison of §3.4, then multiply degree two
by `−1`.
*Needs:* §1.0c period-sheaf roof; §1.6 equivariant realization; §§3.4 and 3.6 torsion convention and
comparison; native filtered colimits.

Construct the cyclotomic equivariant cohomology comparison by applying derived `Γ` descent to the equivariant
functor of §1.6 and the supplied Frobenius period-sheaf roof. Its routes through B-pair cohomology and through
arithmetic Herr cohomology agree, including tensor cups, field restriction and trace. Sources: KL-I §9.5,
pp.200–202, combined with its §§8.6.2–8.6.5, pp.175–176; the additional assertion is the `Γ` descent triangle.
The nonequivariant roof is exactly §1.0c, with `Γ` descent applied to its localization maps.
*Needs:* §1.0c period-sheaf roof; §1.6 equivariant realization; §§3.4 and 3.6 torsion convention and
comparison; native filtered colimits.

**API.**

- The localized Herr complex is independent of the chosen stable lattice through its t-localization maps.
- Its H¹ classifies extensions in the localized category, and flat Artinian coefficient change commutes with
  cohomology; the derived version retains Tor.

**Checks.**

- Replacing `D` by `t^mD` gives the same filtered colimit by a cofinal reindexing.
- A non-étale rank-one object after inverting t is included when its stable underlying lattice is supplied;
  étale realization alone does not define this category.
- With trivial rank-one coefficients, the period-sheaf route and the Herr route induce the same `H⁰` section
  and the same cup in degree two.
- The degree-two `−1` adapter converts the BHS differential into the displayed signed differential; omitting
  it reverses the preceding cup witness.

### Examples

The `φ=2,γ=3` example checks `d²=0` and the cup convention. The polynomial example computes the entire
correction term of the homotopy. The `C₂/𝔽₂` example is the obstruction to every integral averaging shortcut.
These tests apply before arithmetic finiteness is used.
*Needs:* §1.0c period-sheaf roof; §1.6 equivariant realization; §§3.4 and 3.6 torsion convention and
comparison; native filtered colimits.

### Dependencies

Layers 0–2, native complexes and homotopies, continuous cochains and Hochschild–Serre; the field comparison of
§3.4a fixes normalization. The Banach period acyclicity and integral limit argument provide the comparison
inputs. The scalar interfaces of §2.7 and the analytic ring/scalar-change constructions of §2.8
precede §§3.4–3.5. The field character calculation uses no relative coadmissible finiteness theorem
and is available for its induction.

## Layer 4: arithmetic uniform finiteness

### 4.2 ψ cokernels and the t-torsion step

For `M` over `R_{A,K}`, prove finiteness of the ψ−1 cokernel: `M/(ψ−1)` is finite over `A`. Prove
eventual surjectivity of ψ−1: `ψ−1` is surjective on `t^{−n}M` for all sufficiently large integers `n`. Reduce
to `K=ℚ_p` by finite induction, choose a projective radius presentation, compare the small- and large-exponent
pieces with annular norm estimates, and iterate the contracting part. Source: KPX Proposition 3.3.2 and proof,
pp.31–34. The integer `n` depends on `M`; `n=0` is not asserted.
*Needs:* §1.2 projective radius presentations; §2.5 annular ψ estimates; §3.5 ψ-zero analytic action; §2.8
analytic coefficient rings.

Construct the Herr complex of M/tM for M/tM. Prove that its Herr cohomology is finite over `A` and vanishes
outside degrees 0,1 (KPX Proposition 3.2.4, p.29). Prove `ψ−1` surjective on M/tM and construct a resolution
`0→P→Q→(M/tM)^{ψ=1}→0` with P,Q finite projective over `R_A^∞(Γ)` (Proposition 3.2.5, pp.29–31). Use a
sufficiently small `Γ` subgroup whose action is close to the identity and compare with the free analytic
action.
*Needs:* §1.2 projective radius presentations; §2.5 annular ψ estimates; §3.5 ψ-zero analytic action; §2.8
analytic coefficient rings.

**API.**

- The quotient triangle of tM→M has the prescribed M/tM Herr complex, whose cohomology is finite and
  concentrated in degrees 0,1.
- The ψ-fixed t-quotient has the stated length-one finite-projective resolution, compatible with the derived
  coefficient maps.

**Checks.**

- For `M=0` the `ψ` cokernel and all quotient complexes vanish and every `n` works.
- For `M` with nonzero `ψ` cokernel, the eventual statement cannot be applied at `n=0` without its threshold.
- Multiplication by t gives the specified map into `M`, and the triangle has M/tM as its cone, rather than a
  second copy of `M` in degree zero.
- Over `E[ε]/ε²` the quotient and finite presentation retain `ε`; fiberwise finiteness alone does not prove
  finiteness over this coefficient algebra.

### 4.3 Residue pairing and uniform finiteness on the weight exhaustion

Before the finiteness argument, construct finite-coefficient derived comparison for a finite affinoid A-algebra `B`. A
strict bounded-above resolution by finite free A-modules (possibly unbounded to the left), the A-flat annulus
coefficients and finite-projective radius models give `Cψ(M)⊗ᴸ_{R_A^∞(Γ_K)}R_B^∞(Γ_K)≃Cψ(M_B)`, without
assuming the desired finite presentation. This is the preliminary finite-coefficient comparison of KPX Lemma
5.1.4, p.47; arbitrary affinoid base change is proved only in §4.5. Construct the character-fiber comparison at
a closed weight point `(z,η)`: first use that finite coefficient comparison for `κ(z)`, then resolve character
evaluation on `Γ` by `γ−η(γ)`, keeping its finite torsion idempotent. Its total complex is the twisted
`ψ-Herr` complex, hence the `φ-Herr` complex by §3.3. This gives the Tor spectral sequence used below.
Sources: KPX §4.2, pp.36–39, and Lemma 5.2.2, p.48. No universal cyclotomic-deformation comparison from Layer
5 is assumed here.
*Needs:* §§1.1–1.2 A-flat annuli and projective radius models; §2.8 analytic scalar maps;
PadicFunctionalAnalysis §§2.2–2.4 strict resolutions; §§3.3–3.5 signed character-fiber comparison.

For `K=ℚ_p` and a relative module `M`, construct the analytic `Γ`-valued pairing on `M^{ψ=1}×(M*)^{ψ=1}`,
linear in the first variable and `ι`-linear in the second. Define it from the `ψ`-zero residue pairing by
`⟨x,y⟩_Iw = ⟨(φ−1)x,(φ−1)y⟩_(ψ=0)`.
Its characterization is, for every analytic `Γ` scalar `r` in the allowed annulus model,

```text
Res_Γ(r · ⟨x,y⟩_Iw · ω_logχ)
  = ⟨r(φ−1)x,(φ−1)y⟩_res.
```


Here `ω_logχ` is the logarithmic differential transported by the Mellin coordinate, with the chosen `γ` and
`χ` normalization, and the second action is inverted. Prove existence and independence of the radius. The
`ψ`-zero pairing is perfect over the stated Robba-type `Γ` ring; the uniform proof below starts with this
pairing and its fiber comparison, before relative perfectness of `ψ`-fixed modules is known. The field
finiteness and double-vanishing case are established next and is an input to the relative proof. Sources: KPX
Definition 4.2.8 and Proposition 4.2.9, pp.38–39, with the `ψ`-zero pairing of §4.2, pp.36–38.
*Needs:* §2.8 Robba-type Γ rings; §3.5 ψ-zero annular action; §3.8 residue and finite-field trace.

State the specialization square with its constants. The map from `ψ`-fixed `x` to degree-one `ψ-Herr`
cohomology is `logχ(γ) · [(0,x)]`; transfer the first variable to `φ-Herr` by the section of §3.3, while the
second variable uses the `γ⁻¹` generator adapter. Under these two maps and the residue evaluation, the pairing
specializes to the signed Herr cup invariant of §3.8. The arithmetic comparison with the independent Iwasawa
tower is made in §5.5. This Herr square, the residue characterization for every `r`, and the explicit maps
specify normalization together; no numerical value of `C_p` is suppressed.
*Needs:* the preceding ψ-zero pairing; §3.3 signed section; §3.4 inverse-generator adapter; §3.8 cup invariant.

For a finite extension `E/ℚ_p`, prove field ψ-perfectness: `Cψ(M)` is bounded perfect over `R_E^∞(Γ_K)`, and
`(φ−1)M^{ψ=1}` is finite free of rank `[K:ℚ_p]rank(M)` on each analytic `Γ` component. Reduce `K` to `ℚ_p` by
finite induction. The slope filtration and t-quotient resolution reduce this to pure slopes and then, by
induction on the numerator of the slope, to the étale case. For the induction use §3.4a's
rank-d auxiliary pure extension, with first filtration term `tR` and
`d−1` unit-line successive factors; tensoring lowers the numerator, and the long exact
`ψ` sequence after replacing `M` by `t^{−n}M` for sufficiently large `n` gives finite generation and
coadmissibility. This auxiliary extension is the one constructed in Liu Lemma 4.2, manuscript p.22, using the
nonzero `H¹` of the preceding extension and excluding a destabilizing subobject by its map to the unit
quotient. Liu labels its slope `+1/d` in his valuation-positive convention; the same extension has slope
`−1/d` in KPX’s convention, without dualizing it. In the étale case use the bounded `ψ`-fixed image and its
analytic scalar extension: Colmez-GL2 Theorem I.5.2, p.319, and Proposition V.1.18, pp.397–398. The `φ`-fixed
kernel is finite-dimensional by residue duality and finiteness of the ψ−1 cokernel. The Bézout property of the field
analytic `Γ` components then gives finite projective resolutions. This is KPX Proposition 4.3.6 and Corollary
4.3.7, pp.40–41, and uses neither relative finiteness nor the independent Iwasawa-tower comparison. The
underlying field Robba slope filtration and descent of pure modules are §1.0b; `Γ-stability` follows from
uniqueness. All the field steps precede the relative argument.
*Needs:* §1.0b supplied slopes; §3.4a auxiliary pure extensions and field duality; §4.2 t-quotient resolution and cokernel finiteness; §1.1a coherent systems; the preceding residue pairing.

Now take `A=E` with `E/ℚ_p` finite and `K=ℚ_p`. Let M* `= M^∨(1)`, and assume **both** `M/(ψ−1)=0` and
`M*/(ψ−1)=0`. Prove generation by ψ-fixed vectors: `φ−1` is injective on both fixed spaces, the Iwasawa pairing is
perfect between finite free `R_E^∞(Γ)` modules, and for sufficiently small `r₀`,

```text
((φ−1)M^{ψ=1}) ⊗_{R_E^∞(Γ)} R_E^{r₀}(Γ) ≅ (M^{r₀})^{ψ=0}.
```


The scalar extension to the Robba-type `Γ` annulus is part of the assertion. Generation over the entire-disc
distribution algebra alone is not asserted. Source: KPX Hypothesis 4.3.1, p.39, and Proposition 4.3.8,
pp.41–42. Prove injectivity by field Tate duality and character specialization; using the field finiteness
just established, perfectness on all character fibers and annular `ψ`-zero duality give the remaining
assertions.
*Needs:* field ψ-finiteness just proved; the preliminary character-fiber comparison; §3.4a field duality; the ψ-zero pairing and §2.8 annular scalar extension.

Prove uniform relative ψ-presentation, the finite presentation of `Cψ(M)` in `D⁻_perf(R_A^∞(Γ_K))`, before
deducing relative Herr finiteness. Use the preliminary finite-coefficient and character-fiber comparisons and
the field theorem just proved. The relative proof has three separately verifiable stages. First reduce by
induction in `K`, nilpotent coefficient devissage and t-twists to a reduced coefficient algebra over `ℚ_p`.
Second, under vanishing of both `M/(ψ−1)` and `M*/(ψ−1)`, construct dual local `H¹` bases, lift them, and use
their pairing matrix to obtain local generators on the weight annuli. Inverting its determinant and using all
closed fibers detects generation; compact affinoid covers supply finitely many choices. The small-radius
`ψ`-zero presentation and its dual give uniform bounds on the number of generators **and relations**, so §1.1a
makes the global fixed module finite projective in this case. Third, for the general case use the elementary
rank-one field calculation of §3.5 to choose a generic character with nonexceptional value and nonintegral
weight, and construct extensions whose connecting maps strictly reduce the finite `ψ` cokernel. Noetherian
induction and positive t-twists complete the devissage. Sources: KPX §§5.1–5.3, pp.47–53, especially
Hypothesis 5.2.1, Proposition 5.2.6, Corollary 5.2.8, Proposition 5.2.10, Lemma 5.2.11 and Theorem 5.2.12,
pp.48–50, and Lemmas 5.3.4–5.3.6, pp.51–53.
*Needs:* the preliminary finite-coefficient and character-fiber comparisons and field double-vanishing theorem above; §3.5 generic character calculation; §4.2 finite ψ cokernels; §1.1a uniform generator-and-relation criterion.

The proof requires the actual determinant cover and uniform bounds; neither pointwise finite dimensionality nor an
abstract appeal to coadmissibility replaces them.

**API.**

- The pairing is linear in its first variable and inverted-action linear in its second; its residue identity
  for all allowed r specifies it uniquely and is preserved by finite-field trace.
- Under double vanishing over E, φ−1 is injective on both fixed modules, the pairing is perfect and the
  displayed generation isomorphism holds after extension to a sufficiently small Γ annulus.
- The relative argument supplies uniform bounds on both generators and relations and a projective fixed
  module in the double-vanishing case; the cokernel-reducing extensions cover the general case.

**Checks.**

- The zero module has a presentation with zero generators and relations, compatible with the rank-zero result.
- In the double-vanishing case, a pairing matrix with nonunit determinant only gives generation on its
  invertibility locus; it cannot be used as a global basis.
- A family of finite fiber modules with unbounded presentation sizes is rejected by the uniform-relation step.
- A nilpotent coefficient ideal is handled by devissage, not by replacing `A` with `A_red` and claiming the
  same modules.
- For the constant analytic function `f=1, logχ(γ)·Res_Γ(−f·ω_logχ/(γ⁻¹−1))=1`. The pole is taken in the
  Robba-type ring, not in the entire-disc ring. Omitting the inverse generator or logarithm fails this
  computed specialization.
- The pairing is zero on a zero argument, is linear in its first variable and sends `[γ]` in its second
  variable to `[γ⁻¹]`. A character `η` with `η²≠1` distinguishes the two actions.
- At a trivial weight fiber, `ψ`-fixed classes map by `logχ(γ)[(0,x)]`. Replacing this by [(0,x)] fails the
  residue comparison.
- Over `B=A/I` finite, the preliminary derived comparison retains Tor; it does not identify ordinary fixed
  modules after a nonflat quotient.
- For `d=1` the auxiliary extension is `tR` with `φ(t)=pt`: its KPX slope is `−1` and its valuation-positive
  slope is `+1`. Reversing the convention without reversing the induction gives the wrong slope change.

### 4.4 Perfectness, Euler characteristic and duality

For every finite-projective relative `M` prove relative Herr perfectness: `Cφ,γ(M)` is perfect over `A` of
amplitude `[0,2]`, with Euler characteristic `−[K:ℚ_p]rank(M)` on each connected component. Construct the
cup-induced quasi-isomorphism
`Cφ,γ(M*) ≃ RHom_A(Cφ,γ(M),A)[−2]`, where `M*=M^∨(1)`. Sources: KPX Theorems 4.4.2 and 4.4.5, pp.42–44, after
the uniform theorem. Finite projective resolutions and closed-point detection apply only after the uniform
finite-presentation theorem has been proved.
*Needs:* §4.3 uniform presentation and field comparison; §3.8 cups and residue normalization; native perfect
complexes and fiber detection.

Prove relative ψ-perfectness: `Cψ(M)` is perfect over `R_A^∞(Γ_K)` of amplitude `[0,2]`, `H⁰=0, H¹` is finitely
presented of generic rank `[K:ℚ_p]rank(M)`, and `H²` is A-finite and analytic `Γ`-torsion. Its Euler
characteristic is the same negative rank. **Do not shorten the perfect amplitude to [1,2]**: the terms of the
native complex occur in those degrees, but `H¹` may have torsion. Source: KPX Theorem 4.4.6, pp.44–45.
*Needs:* §4.3 uniform presentation and field comparison; §3.8 cups and residue normalization; native perfect
complexes and fiber detection.

**API.**

- Perfect representatives restrict coherently to coefficient charts and satisfy the displayed Euler formula
  on each component.
- Tate-dual comparison is natural and specializes to field duality with the same residue scalar; the
  ψ-perfect amplitude remains [0,2].

**Checks.**

- For the trivial rank-one field module over `K, h⁰=1,h²=0,h¹=[K:ℚ_p]+1`, giving Euler characteristic
  `−[K:ℚ_p]`.
- For the Tate line `h⁰=0,h²=1,h¹=[K:ℚ_p]+1`, giving the same Euler characteristic and the prescribed
  degree-two pairing.
- For rank zero, both perfect complexes and both Euler characteristics are zero.
- A `ψ`-fixed module with torsion in `H¹` is consistent with amplitude `[0,2]`; the statement does not declare
  `H¹` flat or free over an arbitrary affinoid algebra.

### 4.5 Derived coefficient change

For any affinoid homomorphism `A→B`, prove the canonical derived comparison maps

```text
Cφ,γ(M) ⊗ᴸ_A B ≃ Cφ,γ(M ⊗̂_A B),
Cψ(M) ⊗ᴸ_{R_A^∞(Γ_K)} R_B^∞(Γ_K) ≃ Cψ(M ⊗̂_A B).
```

*Needs:* §4.4 perfect representatives and duality; §4.3 preliminary finite-coefficient comparison; §2.8
completed scalar maps.

Prove compatibility with composition, cups, duality and finite field operations. Identify the induced Tor
spectral sequences, with `E₂^{−i,j}=Tor_i(H^j,B)` and total degree `j−i`. Ordinary homology base change is a
corollary under flatness or the particular vanishing of the relevant Tor terms; it is not the general
assertion. Source: KPX Theorem 4.4.3, pp.42–43.
*Needs:* §4.4 perfect representatives and duality; §4.3 preliminary finite-coefficient comparison; §2.8
completed scalar maps.

**API.**

- Derived comparison commutes with composition, cups, duality and finite-field operations.
- For flat coefficient change the higher Tor terms vanish and ordinary cohomology base change follows;
  otherwise the stated edge maps retain the actual cycle and quotient maps.

**Checks.**

- Let `A=E⟨X⟩` and `C=[A --X→` A] in degrees 0,1. `H⁰(C)=0` and `H¹(C)=A/(X)`; at `B=A/(X), H⁰(C⊗ᴸB)=B`,
  supplied by `Tor₁(H¹(C),B)`. Ordinary `H⁰` base change would give zero.
- For a flat extension `A→B` the higher Tor terms vanish and the usual cohomology tensor formula follows.
- Identity coefficient change induces the identity comparison; `A→B→C` gives the same map as `A→C`.
- For the algebraic analogue, the kernel of `ℤ --2→ ℤ` is zero, whereas after tensoring with `ℤ/2` the kernel
  is the whole residue field. This is a Check of the derived theorem, with the same Tor₁ obstruction.

### Examples

The nonflat two-term complex separates derived base change from a false statement about individual cohomology
modules. The trivial and Tate lines fix the Euler sign independently of the `ψ` description. The uniform
determinant cover explains which geometric data are needed between fieldwise duality and a finite global
presentation.

### Dependencies

Layers 1–3 and the scalar analytic and geometric contracts. Section 2.8 supplies the analytic carriers
and local scalar-change maps; §1.1a supplies coadmissible exactness and uniform presentation before §4.3.
The preliminary finite-coefficient comparison in §4.3 uses strict resolutions and flat annuli, not the
perfectness or general affinoid base change proved in §§4.4–4.5.

## Layer 5: local Iwasawa cohomology and specialization

### 5.0 The independent local Iwasawa tower

For a finite p-primary `G_K` module or a finite free `O_E` lattice `T` with continuous action, define
RΓ_Iw(K,T) = Rlim_n RΓ(K_n,T) with **corestriction** transitions and its full `Λ(Γ_K)` action
by conjugation and coefficient action. Use §0.6 for its native continuous cochains. The definition contains no
period ring or `ψ`. Construct the continuous induced coefficient module with its inverse universal-character
action, and prove local Iwasawa Shapiro identifying its continuous `G_K` complex with this derived limit. Give
finite-level evaluation maps and prove derived descent along `Λ→O_E[Γ_K/Γ_n]` identifies the specialized
complex with `RΓ(K_n,T)`, using the finite-group resolution when its order is divisible by p. Rationalize only
after the inverse limit and prove commensurable-lattice independence. Sources: CC-1999 §§II.1–II.3, pp.11–15;
KPX Definition 4.4.7 and Corollary 4.4.11, pp.45–46, for the analytic Shapiro convention.  Export the local
the Iwasawa complex interface for `G=G_K,H=H_K`: the coefficient-limit and corestriction-tower models
are compared by finite-level Shapiro, with the actual projection and transfer maps. In the inverse-character
model `g(m⊗λ)=gm⊗[ḡ]⁻¹λ`; `id⊗ι` identifies the opposite convention and reverses the scalar action.
This is the specialization interface for SelmerIwasawaCohomology §§3.1–3.2. The analytic Banach coefficient
extension uses the strict completed cochain comparisons of §3.6 and the weight exhaustion of §2.8; it is not
obtained by declaring all affinoid Banach spaces compact.
*Needs:* §0.6 arithmetic cochains; DerivedModuleAlgebra §1.1 and Tau Ceti's module towers
(`TauCeti.ModuleTower`, `TauCeti.ModuleTower.derivedLimit`) for inverse limits; ProfiniteCohomology Shapiro;
§3.6 strict completed cochain comparison; §2.8 weight discs.

**API.**

- Corestriction and the finite-level projections commute with the derived tower comparison and its Milnor maps.
- Shapiro identifies the tower action with the inverse universal character, preserving finite-level evaluation.

**Checks.**

- For `T=0` the independent tower is zero, before any comparison with a `ψ` complex.
- On invariant trivial finite-level classes across degree `p`, corestriction is multiplication by p. Identity
  transition maps define a different tower.
- The finite-level evaluation at the trivial character can have `H⁰` through a derived Tor term, even when the
  infinite-tower complex has no `H⁰`.
- Replacing the cyclotomic tower by its `μ₄` cofinal subtower at `p=2` leaves the derived limit unchanged,
  while the finite quotient action is retained in its descent.
- For the universal inverse-character convention, specialization at `η` twists coefficients by `η⁻¹`; an
  order-three `η` distinguishes this from `η`.

### 5.1 Integral comparison with the independent tower

For the tower comparison and the compactness and finiteness arguments below, take finite `K/ℚ_p`.
Let `T` be a finite p-primary `G_K` module or a `G_K`-stable finite free `O_E` lattice. Write
`K_n=K(μ_{p^n})`, allowing a cofinal subsequence and repeated initial fields. Construct
the integral Iwasawa comparison for T between the independent `Rlim_n RΓ(K_n,T)` of §5.0, whose transition maps are
**corestrictions**, and `Cψ(D(T))`. In particular `H¹_Iw(K,T) ≅ D(T)^{ψ=1}` and `H²_Iw(K,T) ≅ D(T)/(ψ−1)`,
with no additional degree shift. For rational `V` take a stable lattice, form the inverse limit first and
invert `p` afterwards; prove lattice independence. Sources: CC-1999 Theorem II.1.3, p.12, its proof in
§§II.2–II.3, pp.12–15, and Remark II.3.2, p.15, for degree two.
*Needs:* §5.0 independent corestriction tower; §1.3 integral overconvergent lattices; §2.5 ψ; §§3.6–3.7
integral and dyadic descent.

Construct the comparison on the tower. For `y∈D(T)^{ψ=1}, (φ−1)y` is `ψ`-zero; the rational finite-level
representative has Herr pair `((γ_n−1)⁻¹(φ−1)y,y)`, with the CC normalization `ℓ_{K_n}(γ_n)`. Integrally
define its class by the finite torsion/period exact sequence and pass to lattices; an integral inverse on
every `ψ`-zero lattice is not assumed. The corestriction map from `γ_n^p` to `γ_n` has degree maps
`Q_p, diag(Q_p,id), id`, with `Q_p=Σ_{i=0}^{p−1}γ_n^i`. Prove these squares and the normalization identity, so the
second coordinate is compatible with corestriction.
*Needs:* §5.0 independent corestriction tower; §1.3 integral overconvergent lattices; §2.5 ψ; §§3.6–3.7
integral and dyadic descent.

Prove the limit assertions in the proof: the compact `ψ`-fixed module is recovered from its cyclotomic
coinvariants; the `ψ` cokernel is finitely generated over `ℤ_p`, so its increasing submodules fixed by the
small `Γ` groups stabilize; on that stabilized submodule the norm transition is multiplication by `p`, and its
inverse limit is zero because a finitely generated `ℤ_p` module has no nonzero infinitely p-divisible
subgroup; degree two recovers the `ψ` cokernel itself; the norm maps kill the persistent degree-zero inverse
limit. Verify the derived-limit terms with compact finite-level systems and the induced Mittag–Leffler
arguments, not by declaring every transition surjective. For `p=2` use the cofinal `K(μ₄)` tower and §3.7 to
compare with the original tower.
*Needs:* §5.0 independent corestriction tower; §1.3 integral overconvergent lattices; §2.5 ψ; §§3.6–3.7
integral and dyadic descent.


**API.**

- Integral comparison identifies H¹ with ψ-fixed vectors and H² with the ψ−1 cokernel, using the actual
  cycle and quotient maps.
- The comparison is natural, commutes with corestriction and is independent of the chosen lattice after
  rationalization.

**Checks.**

- For `T=0` the tower and `ψ` complex vanish, including the derived-limit terms.
- The `ψ=id` toy complex has `H¹=M,H²=M` and `H⁰=0`; placing it in degrees 0,1 would contradict the
  comparison's indexing.
- For a fixed class in a degree-p trivial-action norm system, corestriction is multiplication by `p`; it is
  not the identity transition.
- At `p=2`, passing to the `μ₄` cofinal tower agrees with the original derived descent, retaining the `C₂`
  cohomology before rationalization.

**Size of the ψ-cokernel over a perfect residue field.** For general `K`, prove that
`D(T)/(ψ−1)D(T)` is a `ℤ_p`-linear quotient of a finite free `𝒪_K`-module.
After inverting `p` this gives a `ℚ_p`-linear quotient of a finite-dimensional
`K`-vector space. Use the finite Laurent-strip argument of Cherbonnier–Colmez,
§I.7, Lemmas I.7.2–I.7.3, for the reduction modulo `p`, with the finite extension
of residue constants in the cyclotomic norm field. Lift the strip bound through
the `p`-power quotients, proving the convergence or separation needed to obtain
an actual surjection on the integral cokernel. The comparison of quotients uses
the `ℤ_p`-linear map since `ψ` acts semilinearly on the residue constants.
*Needs:* §§1.0, 2.5.

### 5.2 Functoriality and finite characters

Prove naturality of the Iwasawa comparison for maps of `T`, finite flat coefficient changes, finite extensions of `K` and
compatible changes of lattice. On `ψ` complexes, restriction and corestriction use the period field maps of
§3.8; on the tower they use existing continuous cochain maps. Prove transitivity, projection formula and norm
identities. Source: CC-1999 §§II.1–II.3, pp.11–15; KPX Corollary 4.4.11, p.46, for analytic compatibility.
Construct specialization at η as a derived tensor specialization along the character of
`Λ(Γ_K)`, for a finite-order character `η` and any allowed finite coefficient extension. It identifies the
resulting complex with `RΓ(K,T(η⁻¹))` in the inverse universal-character convention. At a finite level use the
character's kernel and the supplied descent comparison. Torsion components and Tor contributions remain part
of the construction.
*Needs:* §§5.0–5.1 tower and comparison; §3.4 generator maps; §4.5 derived coefficient change.

**API.**

- Finite-character specialization agrees with the inverse-character Galois twist and commutes with the tower
  maps.
- Restriction, corestriction and coefficient extension commute with the integral and analytic comparisons on
  their stated coefficient domains.

**Checks.**

- The trivial character specializes to the ordinary local Galois complex, which may have `H⁰`; this `H⁰` can
  arise as Tor from the `ψ` complex with no degree-zero term.
- Replacing `η` by `η⁻¹` changes the twist; at a character of order greater than two these are not
  interchangeable.
- For `K′/K` the specialization of cor∘res multiplies by [`K′`:K], as does the independently defined tower
  map.
- At `p=2` the sign character evaluates `[−1]` to `−1`; it cannot be represented by specializing only the
  principal coordinate `[5]−1`.

### 5.3 The cyclotomic deformation

For finite-projective relative (φ,Γ_K)-modules M and N over A, and n≥1, let
`Λ_n=R^{[1/p^n,∞]}(Γ_K)` be the closed affinoids exhausting `W_{Γ_K}`, and put
`B_n=A⊗̂Λ_n`. Let M_B denote extension of M to R_(B_n,K), and let U_n be the free rank-one
R_(B_n,K)-module with basis e, `φ(e)=e` and `γ(e)=[γ]⁻¹e`. Construct
the n-th cyclotomic deformation stage as `Dfm_n(M)=M_B⊗U_n`, with tensor products over R_(B_n,K). Define
the cyclotomic deformation of M as their compatible inverse limit over the quasi-Stein exhaustion, with both its
coefficient action and diagonal arithmetic `Γ` action specified. Its specialization at `η` is `M(η⁻¹)`.
Source: KPX Definition 4.4.7, p.45.
*Needs:* §2.8 analytic Γ rings; §4.5 derived base change; §3.3 signed homotopy; §§5.0–5.2 inverse-character
Shapiro convention.

Prove the cyclotomic deformation comparison:
`Cψ,γ(Dfm(M)) ≃ Cψ(M)`, and transport along §3.3 to `Cφ,γ(Dfm(M))`. First prove the universal `Γ` resolution
has no invariants and coinvariants canonically `M`, so `[Dfm(M)^{Δ_K} --γ−1→ Dfm(M)^{Δ_K}] ≃ M[−1]`. Take the
mapping fiber of `1−ψ` with the fixed signs. This supplies the comparison in degrees 1,2 without a guessed
shift. Deduce
`Cψ(M*) ≃ RHom_{R_A^∞(Γ_K)}(Cψ(M),R_A^∞(Γ_K))^ι[−2]`,
where `ι([γ])=[γ⁻¹]`. Source: KPX Theorem 4.4.8, pp.45–46.
*Needs:* §2.8 analytic Γ rings; §4.5 derived base change; §3.3 signed homotopy; §§5.0–5.2 inverse-character
Shapiro convention.

**API.**

- Cyclotomic deformation stages commute with restriction and coefficient change. Their tensor formula is
  `Dfm_n(M⊗N) ≅ Dfm_n(M)⊗N_B ≅ Dfm_n(M)⊗Dfm_n(N)⊗U_n^∨`.
  The first map sends `(m⊗n)⊗e` to `(m⊗e)⊗n`; the second sends this to
  `(m⊗e)⊗(n⊗e)⊗e^∨`. Evaluation `U_n⊗U_n^∨→R_(B_n,K)` gives the inverse, so the formula is
  independent of the displayed basis and contains exactly one inverse universal twist
  (KPX Definition 4.4.7, p.45, and tensor evaluation).
- For an equivariant map f:M→N, deformation gives `f_B⊗id_(U_n)` and the natural comparison square is
  `Cψ,γ(Dfm(M)) → Cψ(M)` over `Cψ,γ(Dfm(N)) → Cψ(N)`, with vertical maps induced by f.
  Apply the Herr complex to the two tensor identifications above, pass to the compatible limit,
  and compose their inverses with the comparison for M⊗N; this gives the comparisons from those
  corrected tensor presentations to `Cψ(M⊗N)`. The tensor identifications commute with stage restriction;
  the limit comparison commutes with derived coefficient change. Duality uses `ι([γ])=[γ⁻¹]`
  as in the displayed duality theorem
  (KPX Theorem 4.4.8, pp.45–46).

**Checks.**

- At `η=1` the stage line has trivial specialized action; at `η` of order greater than two its `γ` action is
  `η(γ)⁻¹`, not `η(γ)`.
- For two unit modules at p=3 over E=ℚ₃(ζ₃) and a character with η(γ)=ζ₃, the tensor of
  deformations has eigenvalue ζ₃⁻²=ζ₃, while the deformation of their tensor has eigenvalue
  ζ₃⁻¹=ζ₃². Tensoring the former with U_n^∨ contributes ζ₃ and restores ζ₃²; without that factor
  the claimed tensor compatibility fails. Before specialization the factors are [γ]⁻² versus [γ]⁻¹.
- For a unit line the tensor maps send its unit tensor to `e⊗e⊗e^∨` and evaluation returns e;
  the zero module stays zero. Replacing e by u·e multiplies the two copies by u² and the dual by u⁻¹,
  giving the same factor u as on the source.
- The universal resolution has invariants zero even though the trivial specialization can have invariants;
  invariants do not commute with this nonflat specialization.
- The map to coinvariants lands in `M` in degree one, fixing the `[−1]` convention.
- The involution sends `[γ]` to `[γ⁻¹]` and squares to one; omitting it gives a bilinear rather than the
  required sesquilinear Iwasawa duality.

### 5.4 Analytic Iwasawa comparison

For a finite-projective affinoid representation `V`, construct the analytic Iwasawa comparison for V by the
independent Shapiro complex of §5.0, the affinoid Galois comparison and §5.3. It identifies analytic extension
of the independently defined Iwasawa cohomology with `H^i(Cψ(D_rig(V)))`, compatibly with affinoid derived
base change. When an integral Banach unit ball is used, specify it and rationalize after the inverse limit;
independence of that norm follows by commensurability and the cohomological comparison. Source: KPX Corollary
4.4.11 and its proof, p.46. On complexes analytic scalar extension is derived completed extension; ordinary
cohomology tensor formulas use the strict/coadmissible exactness of §§1.1a and 2.8 and the hypotheses in that
corollary.
*Needs:* §§5.1 and 5.3 integral and deformation comparisons; §4.4 perfectness; §4.5 derived scalar change.

**API.**

- Analytic comparison is independent of a lattice or compatible Banach norm and commutes with finite-level
  evaluation and coefficient maps.
- Its maps on H¹ and H² are the fixed-vector inclusion and the ψ−1 quotient respectively.

**Checks.**

- For a finite coefficient field this agrees with the integral comparison followed by analytic extension, not
  with a separately chosen vector-space isomorphism.
- Replacing a stable lattice by `p` times that lattice changes the integral embedding but gives the same
  rational analytic comparison.
- Specialization along a nonflat affinoid map uses the derived comparison of §4.5, including any extra Tor
  class.

### 5.5 The residue-normalized Iwasawa pairing

For `K=ℚ_p`, a finite coefficient field `E` and a finite-dimensional E-representation `V`, prove
the arithmetic pairing specialization: under the integral-first and analytic comparison maps of §§5.1–5.4, the
analytic pairing constructed in §4.3 specializes at every finite-order character to the independently defined
finite-level Galois Tate cup pairing, with the same residue normalization. The first variable specializes at
`η` and the second at `η⁻¹`. Identify these specializations with the actual finite-layer integration maps, not
just isomorphisms of vector spaces. The `logχ(γ)` and inverse-generator adapters are the ones already
established in §4.3. Converting its Herr invariant into the Galois Tate invariant uses `Res_Herr = C_p·inv_K`; no numerical value is substituted for `C_p`. Sources: KPX Proposition 4.2.9, pp.38–39,
Theorem 4.4.8, pp.45–46, and Corollary 4.4.11, p.46. The proof composes the Herr specialization square with
the Galois comparison and independent Shapiro/integration square, preserving cup products.
*Needs:* §4.3 residue-characterized pairing; §3.8 cup normalization; §§5.0–5.4 Shapiro, integration and
comparison maps.

**API.**

- The arithmetic specialization equals the normalized cup pairing under the signed Herr comparison.
- Shapiro and integration preserve the residue characterization and finite-field trace, with the involution
  in the second variable.

**Checks.**

- The second-variable identity is `⟨x,[γ]y⟩=[γ⁻¹]⟨x,y⟩`; replacing `γ⁻¹` by `γ` fails at a character `η` with
  `η²≠1`.
- The degree-one map contains `logχ(γ)`, which changes with the generator; using [(0,x)] alone violates the
  residue specialization square.
- On a pair whose Galois cup has invariant `+1`, the corresponding Herr-residue value is `C_p` with the
  prescribed log and generator factors.
- A zero vector pairs to zero, and the trace pairing after finite field extension satisfies the same
  projection formula as §3.8.

### 5.6 Generation by ψ-fixed vectors

Here `A=E` is a finite extension of `ℚ_p` and `K=ℚ_p`. Apply the field double-vanishing theorem
generation by ψ-fixed vectors proved in §4.3. Its two cokernel hypotheses, finite-field coefficients and Robba-type
`Γ` scalar extension are retained. The additional target here is a criterion that verifies those hypotheses in
the nontrianguline case.
*Needs:* §3.4a field duality; §3.5 rank-one field classification; §4.3 character specialization and field
double vanishing; §4.4 finite ψ cokernel.

For a finite-projective rank-two `(φ,Γ)`-module M over `R_{E,ℚ_p}`, define
geometric nontriangulinity of M[1/t] to mean that
`(M⊗_E E′)[1/t]` has no rank-one `(φ,Γ)`-subobject for every finite coefficient extension `E′/E`. Under this
hypothesis prove both ψ-cokernel vanishings before applying the theorem. Indeed a nonzero finite-dimensional
continuous `Γ`-representation `M/(ψ−1)` has, after
finite coefficient extension, a character quotient `η`. Extend `η` to `ℚ_p^×` by choosing its unramified value
equal to one. The top-degree specialization of `Cψ(M)` at `η` gives a nonzero `H²` of the corresponding
character twist of `M`. Field duality gives a nonzero `H⁰` of its Tate dual. Saturate the resulting rank-one
submodule over the Robba Bézout ring and apply rank-one field classification over ℚ_p; localization gives a forbidden
rank-one subobject of `(M*⊗_E E′)[1/t]`. Dualize and undo the Tate twist to obtain a rank-one quotient of
`(M⊗_E E′)[1/t]`; in rank two its kernel is a forbidden rank-one subobject. The same argument applies with M and M*
interchanged, and faithful coefficient extension reflects vanishing. This proves
vanishing of the localized nontrianguline ψ cokernel, with the hypothesis over every finite E′, using
§§3.5,4.2,4.5. Sources: KPX Proposition 6.2.8, pp.58–59, Lemma 4.3.5, p.40, and the character-specialization
and duality comparisons above. No family triangulation or de Rham weight condition supplies this hypothesis.
*Needs:* §3.4a field duality; §3.5 rank-one field classification; §4.3 character specialization and field
double vanishing; §4.4 finite ψ cokernel.

**API.**

- Under the stated double-vanishing hypotheses, the map from ψ-fixed vectors is injective and generates
  after the indicated Γ-annulus extension.
- The localized geometric nontriangulinity hypothesis gives the two asserted cokernel vanishings; it is
  tested after every finite coefficient extension.

**Checks.**

- In the polynomial toy model of §2.4, `ψ`-fixed constants do not generate `U`; the arithmetic and
  double-vanishing hypotheses are indispensable.
- If one `ψ` cokernel is nonzero, the stated perfect duality conclusion cannot be invoked by checking only the
  other module.
- The annular ring admits denominators unavailable on the whole weight disc, so the tensor factor cannot be
  deleted.
- A rank-two trianguline module can have rank-one localized subobjects; the nontrianguline vanishing criterion
  does not apply to it.
- For `p=3`, `E=ℚ₃`, `L=ℚ₃(ζ₃)` and an order-three character `η:Γ→μ₃(L)` trivial on the order-two
  torsion, put `V=Res_(L/E)L(η)` and `M=R_E⊗_E V`, with φ fixing V. Over L its character lines η and η⁻¹
  are exchanged by `Gal(L/E)` and have nonalgebraic ratio, so no rank-one subobject of `M[1/t]` descends to
  E. Nevertheless `M^{φ=1}` contains V, and residue adjunction injects it into
  `Hom_E(M*/(ψ−1),E)`, so that dual cokernel is nonzero. The geometric hypothesis excludes this example.

### 5.6a De Rham differential-equation realization

For a p-adic field `K` and a finite-dimensional de Rham E-representation V of G_K, use the supplied embedded lattice
`N_dR(V) ⊂ D_rig(V)[1/t]` and its sufficiently deep localizations
`K_n[[t]]⊗_K D_dR(V)`, retaining its coefficient action and the embedding factors when the base is finite. This is the unfiltered de Rham
lattice; the filtered lattice determining D_rig(V) is different. The supplied connection, rank,
t-localization equality, tensor, dual and arbitrary-weight twist laws use this actual inclusion.
For a compatible radius model in §1.2, take the supplied radius lattice
`N_dR^r(V) ⊂ D_rig^r(V)[1/t]`; restriction to a smaller common radius preserves this inclusion
and every sufficiently deep cyclotomic localization. For the all-level criterion, use these specializations directly and compare their
intersections with D_rig(V) inside the same ambient module. No horizontal basis is chosen.
Sources: Berger-diffeq Theorem 5.10; Berger-intro §IV.4.1, pp.29–30; Colmez-GL2 §VI.4 and §§VIII.1–VIII.2.
*Needs:* NoncommutativeAndEquivariantIwasawa §F.6.3; §1.2 radius models and their restriction maps;
PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 de Rham periods and invariant functor.

**API.**

- On a common radius, the specialization map is the restriction of the ambient identity, so it commutes
  with the lattice inclusion, φ, Γ and the connection on their compatible radius domains.
- For every sufficiently deep n, applying cyclotomic localization to a specialized section gives its image
  in `K_n[[t]]⊗_K D_dR(V)`; restricting radius and then localizing gives the same element.
- For de Rham V and W, these specialization squares commute with tensor, dual, Tate twist and finite
  field/coefficient extension, using the supplied lattice operations in the ambient localized modules.

**Checks.**

- For `V=E` the module is the unit differential equation, with constant horizontal section 1 and zero
  connection on coefficients.
- For E(1), the unfiltered de Rham period is `t⁻¹e_1`; it is distinct from the original Tate basis in `D_rig`.
  Dropping the lattice distinction gives a wrong t-power in §5.7.
- Rank zero remains zero under localization. Tensoring two Tate twists adds their exponents and their
  connection weights.
- A non-de Rham representation does not satisfy the full-rank `D_dR` hypothesis; naming its period invariants
  does not construct a rank-d differential equation.
- The ambient identity sends the embedded constant 1 to 1 for V=E; for V=E(1) it sends the embedded
  horizontal generator `t⁻¹e_1` to that same period, rather than to `e_1`.
- Tensor and dual comparisons commute with the ambient embeddings and localizations; the evaluation of
  `t⁻¹e_1` against `te_(−1)` is 1 before and after specialization.
- At rank zero the specialization is the unique zero-module map; for any rank, two maps inducing the
  same ambient embedding agree by injectivity, including after field or coefficient change.

### 5.7 The local exponential and the all-level image condition

Use NoncommutativeAndEquivariantIwasawa §F.6’s period-boundary package for every p-adic field `K`,
finite coefficient field `E/ℚ_p` and finite-dimensional continuous E-representation `V` of `G_K`.
Use its fundamental, pullback and companion sequences, their continuous nonequivariant sections and
tensor-cochain long exact sequences on the period topologies of PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4.
The cochains are §F.3's cochains used in §0.6, so this reexport is a definitional identification.
*Needs:* NoncommutativeAndEquivariantIwasawa §§F.3 and F.6 period boundary; §§5.1–5.5 comparison and
integration; §§5.6–5.6a geometric vanishing and embedded lattice; §1.0 étale fixed-vector comparison.

With `B_e=B_cris^{φ=1}` and `Q_V=((B_dR/B_dR^+)⊗_{ℚ_p}V)^{G_K}`, retain the supplier's names
`blochKatoHe V = H¹_e(K,V) = ker(H¹(K,V)→H¹(K,B_e⊗V))` and `blochKatoExp V = ∂_V∘ι_V`,
where `∂_V:Q_V→H¹(K,V)` is its quotient-period boundary and `ι_V:D_dR(V)/Fil⁰→Q_V` its canonical
injection. Its general boundary has image `H¹_e(K,V)`; its exponential has image
`ker(H¹(K,V)→H¹(K,B_e⊗V)⊕H¹(K,B_dR^+⊗V))` for arbitrary continuous `V`.
For **de Rham** `V`, the supplied injection is an isomorphism and the exponential image is `H¹_e(K,V)`.
Use the supplier's section independence, lift cocycle `g↦gw−w`, companion class at `(0,z)`, naturality
in morphisms of representations, coefficient extension, Tate twists and finite-extension restriction
and corestriction through the period trace. These laws apply before de Rham specialization.
Sources: Bloch–Kato, Proposition 1.17 and Remark 1.18, pp.340–341; Lemma 3.8.1, Corollary 3.8.4 and
Definition 3.10, pp.355–359; Berger-exp-2003, Introduction, p.2.
*Needs:* NoncommutativeAndEquivariantIwasawa §§F.3 and F.6 period boundary; §§5.1–5.5 comparison and
integration; §§5.6–5.6a geometric vanishing and embedded lattice; §1.0 étale fixed-vector comparison.

Now specialize to `K=ℚ_p` and the Dospinescu–Le Bras setting: `π` is a supercuspidal smooth `GL₂(ℚ_p)`
representation with trivial central character, `Π` is an absolutely irreducible admissible unitary Banach
completion with smooth part `π`, and `V` is its absolutely irreducible two-dimensional de Rham representation
with weights (0,1) in their convention, hence `(−1,0)` in the standing Hodge–Tate convention, and determinant
`χ`. For the generation consequence explicitly assume
geometric nontriangulinity of D_rig(V)[1/t], including every finite coefficient extension; deriving
this stronger hypothesis from local Langlands data requires a theorem at the correspondence's owner.
Define the all-level exponential-image subspace of V as the
`ψ`-fixed classes whose integrations at every sufficiently deep cyclotomic level belong to `H¹_e(K_n,V)`.
Using `N_rig(V)` from §5.6a, with its unfiltered de Rham lattice localization, prove that this condition is
exactly membership in `(tN_rig(V))^{ψ=1}`. Applying `1−φ` is injective here. Use the containment
`tN_rig(V)⊂D_rig(V)` in these weights (DLB §6, inclusions following Definition 6.7, p.360) and identify
`D_rig(V)^{φ=1}` with `V^{H_{ℚ_p}}` by the étale period comparison. Since `H_{ℚ_p}` is normal, that fixed
subspace is a Galois subrepresentation. Absolute irreducibility makes it zero or `V`; the latter would make
`V` an absolutely irreducible two-dimensional representation of the abelian group `Γ_{ℚ_p}`, which is
impossible. This uses `H_{ℚ_p}-invariants`, not `G_{ℚ_p}-invariants`. It identifies its image with
`(1−φ)(tN_rig(V))^{ψ=1}`. Sources: Colmez-GL2 Propositions VI.4.13 and VI.4.15 and Remark VI.4.14, printed
pp.435–436, Lemma VI.4.16, p.437, and §VIII.2 with Lemma VIII.2.1 and Theorem VIII.2.2, pp.502–503, for the
localization/exponential comparison; DLB Theorem 1.9, p.333, Theorem 8.3, pp.368–369, and §12.1, p.398. The
proof compares the localized Iwasawa cocycle with the Bloch–Kato connecting map: the exponential-image
condition kills the negative/constant obstruction in the de Rham localization, which is precisely the
`tN_dif^+` condition at all sufficiently deep levels. The differential-equation localization then recovers
`tN_rig`.
*Needs:* NoncommutativeAndEquivariantIwasawa §§F.3 and F.6 period boundary; §§5.1–5.5 comparison and
integration; §§5.6–5.6a geometric vanishing and embedded lattice; §1.0 étale fixed-vector comparison.

For the generation consequence of §5.6 with `M=tN_rig(V)`, verify both cokernels by its
geometric criterion: for every finite `E′/E`, one has
`(M⊗_E E′)[1/t]=(D_rig(V)⊗_E E′)[1/t]`, so the same absence of rank-one subobjects applies to M.
This supplies the annular
generation statement with its scalar extension. It does not supply a GL₂ involution, its semilinearity or its
radius estimates.
*Needs:* NoncommutativeAndEquivariantIwasawa §§F.3 and F.6 period boundary; §§5.1–5.5 comparison and
integration; §§5.6–5.6a geometric vanishing and embedded lattice; §1.0 étale fixed-vector comparison.

**API.**

- Under the stated de Rham, weight and geometric nontriangulinity hypotheses, the all-level
  exponential-image subspace equals the specified ψ-fixed differential-lattice subspace.
- On that subspace 1−φ is injective. Under geometric nontriangulinity, the ψ−1 cokernels of tN_rig(V)
  and its Tate dual vanish, and the image generates on the indicated sufficiently small Γ annulus.

**Checks.**

- For `V=0`, the all-level condition vanishes.
- Omitting the factor t would allow a nonzero constant de Rham obstruction; the all-level localization test
  excludes it.
- A trianguline or arbitrary de Rham rank-two representation is not automatically in the specified
  supercuspidal setting.
- The Tate basis is `φ`-fixed and corresponds to a nonzero `H_{ℚ_p}`-fixed vector of `ℚ_p(1)`, although
  `ℚ_p(1)` has no `G_{ℚ_p}`-fixed vector. Confusing these two groups gives a false injectivity proof; rank-two
  absolute irreducibility is essential in the stated argument.

### Examples

At the trivial character, a derived specialization of the `ψ` complex recovers degree-zero invariants through
Tor. At a nonquadratic finite character, the inverse twist and the pairing involution can both be checked
directly. The trivial representation distinguishes `H¹_e` from `H¹_f`, explaining why the analytic image
condition needs the exponential rather than just a finite local condition.

### Dependencies

NoncommutativeAndEquivariantIwasawa §F.6 supplies the general period-boundary prefix on its §F.3 cochains.
The all-level application also uses Layers 1–4, independent Iwasawa and Shapiro contracts and the de Rham
differential-equation realization. It uses the exponential-image equality under its de Rham hypothesis and
checks both `ψ` cokernels separately before its annular generation consequence.

## Layer 6: specialized Wach interfaces

### 6.0 Wach modules

For `F=W(k)[1/p]` with `k` perfect, a crystalline E-representation `V` and a `G_F`-stable `O_E` lattice `T`,
construct the rational N_F(V) and the embedded integral lattice
N_F(T)=N_F(V)∩D(T) inside the positive period realization. Fix a bounded weight
interval and twist to the positive convention. Impose finite freeness over `E⊗B_F^+` rationally and
`O_E⊗A_F^+` integrally, trivial `Γ` action modulo `π` and the
q-height bound, with `q=φ(π)/π`; untwist with the specified lattice. The `φ`-linearization is invertible
after the required `q` or `π` localization, not necessarily over the positive ring. Prove existence,
uniqueness inside `D(V)` and `D(T)` respectively, reconstruction of the lattice/representation, tensor,
dual and interval-twist laws. Identify N_F(T)[1/p] with N_F(V). The filtered comparison
`D_cris(V) ≅ N(V)/πN(V)` of these modules is deduced from Berger's comparison over the open disc and is stated
in §6.4a. Sources: Berger-Wach-2004
Proposition II.1.1, §§II–III and Proposition III.4.2, with the cited errata; LLZ-2011 §2C.  The specialized base changes
and good-basis coordinates are §§6.1–6.2.
*Needs:* §§1.0–1.3 integral realization and positive period rings; PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 crystalline
periods and invariant functor.

**API.**

- Wach modules are unique with the stated embedded-lattice, height and Γ conditions; scalar extension
  recovers the prescribed crystalline representation.
- Tensor and Tate twist use the height and period factors fixed below.

**Checks.**

- The trivial lattice has the standard positive rank-one module, trivial `Γ` reduction and height zero.
- For `T=O_E(r)`, the crystalline basis `t^(−r)e_r` has Frobenius `p^(−r)`, whereas the Tate basis of its
  Robba realization is `φ`-fixed. The interval twist must reproduce both conventions.
- Replacing `T` by pT scales its embedded Wach lattice by `p` while leaving `N(V)` unchanged after
  rationalization.
- A noncrystalline de Rham representation is excluded; a finite ramified `F` is outside this unramified Wach
  construction.
- Height alone does not assert that an arbitrary positive sublattice is `ψ`-stable. The `ψ`-fixed containment
  used in §6.3 has its own hypotheses.

### 6.1 Unramified base and coefficient change

Let `F=W(k)[1/p]` with `k` perfect, `V` crystalline over `F` with a `G_F`-stable finite `O_E` lattice `T`, and
`F′/F` finite unramified. Construct the unramified Wach comparison as the canonical comparison
`A_{F′}^+⊗_{A_F^+}N_F(T) ≅ N_{F′}(T|G_{F′})`, with the corresponding rational comparison. Prove its embedding
into the period realization, `Γ` and `φ` compatibility, transitivity, tensor/twist compatibility and
compatibility with the filtered reduction modulo `π` of §6.4a. Finite base extension makes the displayed tensor complete;
do not replace it by an arbitrary infinite unramified completed union. Source: Berger-Wach-2004 Proposition
II.1.1, pp.11–13, and Proposition III.4.2, p.21, using uniqueness of the Wach module of §6.0. No ramified-base
version is asserted.
*Needs:* §6.0 embedded Wach uniqueness; §6.4a filtered reduction; §1.0 finite field and coefficient realization.

For a finite flat map `C→C′` of integral coefficient rings for which the finite-free Wach category of §6.0 and
its height interval are defined, construct C′⊗_C N(T) ≅ N(C′⊗_C T); in
particular this includes `O_E→O_{E′}` for a finite coefficient field extension. Check freeness, trivial `Γ`
reduction and the q-height conditions after flat scalar extension, then use uniqueness inside the period
realization. After rationalization obtain the corresponding comparison for `N(V)`, `D_cris(V)` and their
filtered identification of §6.4a. Prove compatibility with unramified field extension through the commuting square of
the two scalar changes, and with compositions and interval twists. These are consequences of the same Wach
uniqueness theorem and the supplied finite coefficient comparison; an arbitrary nonflat map does not preserve
the height and kernel conditions by this argument.
*Needs:* §6.0 embedded Wach uniqueness; §6.4a filtered reduction; §1.0 finite field and coefficient realization.

**API.**

- For finite unramified base extension, the Wach comparison preserves the embedded integral lattice and the
  filtered crystalline reduction of §6.4a.
- These comparisons compose for a tower of unramified extensions and commute with finite flat coefficient
  change on the stated coefficient rings.

**Checks.**

- Extending coefficients and then extending `F` gives the same embedded Wach lattice and filtered reduction
  (§6.4a) as performing the operations in the opposite order.
- For `F′=F` the map is the identity, not a choice of a new basis.
- For the trivial lattice the map is the scalar extension of `A_F^+⊗O_E` and reduces to the usual unramified
  `D_cris` scalar extension.
- An unramified tower F″/`F′/F` gives the same comparison by either route.
- A ramified extension is outside this theorem; uniqueness over the stated unramified positive rings does not
  prove its analogue.

### 6.2 Good bases and ψ-zero coordinates

Here `p` is **odd**, `K=ℚ_p`, and `E/ℚ_p` is finite. For any crystalline `V` and stable `O_E` lattice `T`,
construct the integral good-basis theorem: there is a basis `n_i` of `N(T)` such that `(1+π)φ(n_i)` form a
`Λ_{O_E}(Γ)`-basis of `(φ*N(T))^{ψ=0}`. The basis can be chosen congruent modulo `π` to any given basis of
`N(T)`; this does not assert that an arbitrary `O_E` basis of `D_cris(V)` lifts integrally. Source: LLZ-2010
Theorem 3.5 and proof, manuscript pp.10–12. Normalize the constant Frobenius matrix, lift a near-identity
basis through the `ψ`-zero coordinate map, and use the small `Γ` operator estimates to prove generation and
independence.
*Needs:* §§6.0–6.1 Wach modules and coefficient change; §2.5 integral ψ coordinates; §§2.7–2.8 scalar
Mellin; TauCeti.completedGroupAlgebra.

Write `B_E^+=E⊗_{ℚ_p}(ℤ_p[[π]][1/p])` and let `B_rig,E^+` be the E-valued power series converging on
the open unit disc, with their Fréchet topology. Construct the positive analytic Wach module
N_Wach,rig^+(V) = B_rig,E^+⊗_(B_E^+)N(V) with its induced period embedding,
`Γ` action and localized Frobenius. Prove finite freeness of rank `dim_E V` and compatibility with finite
coefficient extension. Here
`φ*N_Wach,rig^+(V)` is the `B_rig,E^+`-span of its Frobenius image. The differential equation
`N_dR(V)` of §5.6a is a module over the full Robba ring; §5.7 retains the notation `N_rig(V)` for it.
Sources: LLZ-2011 §§1C1 and 1C4, pp.1100–1103, and Proposition 2.11, p.1115.
*Needs:* §§6.0–6.1 Wach modules and coefficient change; §2.5 integral ψ coordinates; §§2.7–2.8 scalar
Mellin; TauCeti.completedGroupAlgebra.

For the prescribed rational crystalline-basis version the rational good-basis theorem, define positivity by
`Fil⁰D_cris(V)=D_cris(V)`. In the standing convention this means weights `0≤s_1≤⋯≤s_d`; LLZ-2011 §1.3.4
and §2.1 label these by their negatives, `−s_d≤⋯≤−s_1≤0`. For any E-basis `ν_i` of `D_cris(V)`, choose
an `E⊗B^+` basis `n_i` of `N(V)` lifting
it through the filtered reduction of §6.4a such that `(1+π)φ(n_i)` form a `Λ_E(Γ)`-basis of `(φ*N(V))^{ψ=0}`. With `D(Γ,E)` the analytic
distribution algebra of §2.7, prove the scalar-extension isomorphism the analytic coordinate comparison:
`D(Γ,E)⊗_(Λ_E(Γ))(φ*N(V))^{ψ=0} ≅ (φ*N_Wach,rig^+(V))^{ψ=0}`, induced by `λ⊗x↦λ·x`.
The same vectors are then a `D(Γ,E)`-basis of this positive analytic target. Sources: LLZ-2011
Proposition 2.11, Theorem 2.12 and Corollary 2.13, p.1115. Record separately the original twisted
formulation in LLZ-2010 Lemma 3.15, manuscript pp.12–13: for a positive V with standing weights
`0≤r_1≤⋯≤r_d`, source labels
`−r_d≤⋯≤−r_1≤0` and `m=Σr_i`, lifts `n_i` can be chosen so that
`(1+π)φ(π^{−m}n_i⊗e_m)` form a basis of `(φ*N(V(m)))^{ψ=0}`. Those vectors belong to the twisted module; they
are not identified with coordinates for `V`. The Tate twist has the same meaning in both conventions:
`V(m)` has standing weights `r_i−m`, while its source labels are `m−r_i`. The global hypothesis `p` odd
in both LLZ papers is retained.
*Needs:* §§6.0–6.1 Wach modules and coefficient change; §6.4a filtered reduction, for the lift of a basis of
`D_cris(V)`; §2.5 integral ψ coordinates; §§2.7–2.8 scalar Mellin; TauCeti.completedGroupAlgebra.

Define the Wach ψ-zero coordinate isomorphism only from a chosen good basis, and prove inverse, coefficient extension,
analytic extension and the matrix basis-change formula. If `n′=Bn`, the Frobenius vectors change by `φ(B)`, so
the coordinate map uses the inverse induced `ψ`-zero basis matrix. An arbitrary Wach basis is not asserted
good; LLZ-2011 Remark 2.14, p.1116, records that stronger claim as conjectural.
*Needs:* §§6.0–6.1 Wach modules and coefficient change; §2.5 integral ψ coordinates; §§2.7–2.8 scalar
Mellin; TauCeti.completedGroupAlgebra.

**API.**

- Under the stated odd-prime positivity hypotheses a prescribed crystalline basis has a good Wach lift
  through the filtered reduction of §6.4a, and its ψ-zero vectors give the analytic coordinate isomorphism.
- Changing a good basis changes coordinates by its Frobenius-transformed transition matrix; the integral
  good-basis statement retains its own hypotheses.

**Checks.**

- For the trivial rank-one lattice the standard coordinate vector `(1+π)φ(e)` is the unit-supported `ψ`-zero
  generator. Its positive analytic module is `B_rig,E^+ e`, and the analytic coordinate map identifies
  `D(Γ,E)e` with `(B_rig,E^+ e)^{ψ=0}` by the scalar Mellin transform.
- For odd p and `V=E=ℚ_p`, one has `N_dR(E)=R_E`. Put `u=1/π−1/((1+π)^p−1)`. The root-sum identity
  `Σ_{ζ^p=1}1/(ζ(1+π)−1)=p/((1+π)^p−1)` gives `ψ(1/π)=1/π`, so `ψ(u)=0`.
  This u lies in the Robba ring on `p^(−1/(p−1))<|π|<1`, but its principal part at zero is
  `(1−1/p)/π`; it does not lie in `B_rig,E^+`. The distribution span of `1+π` is the positive
  `ψ`-zero space, so it cannot span the full Robba `ψ`-zero space.
- For a finite `E′/E`, coefficient extension gives
  `B_rig,E′^+⊗_(B_rig,E^+)N_Wach,rig^+(V) ≅ N_Wach,rig^+(E′⊗_E V)` and preserves the analytic coordinates.
  Rank zero gives the zero positive module and the unique coordinate isomorphism between zero modules.
- A scalar basis change `n′=bn` with constant `b∈O_E^×` changes the vector by `b` and its coordinate by `b⁻¹`.
- A nonconstant `B` changes Frobenius vectors by `φ(B)`, not `B`; omitting `φ` gives a wrong coordinate
  matrix.
- At `p=2` the odd-prime basis proof is not invoked; full `Γ` is not procyclic and its chosen generator
  argument needs a separate theorem.
- The trivial line has weight zero and `Fil⁰D_cris=D_cris`, so it is positive. The line `ℚ_p(1)` has
  standing weight `−1` and `Fil⁰D_cris=0`, so it is not positive; `ℚ_p(−1)` has standing weight `+1`,
  source label `−1`, and is positive.
- For a positive line of standing weight r, the original twisted formulation has `m=r`, so `V(m)` has
  weight zero and its Wach basis is `π^(−r)n⊗e_r`; the twist changes the lattice and crystalline basis.

### 6.3 Wach vectors in integral Iwasawa cohomology

Let `F/ℚ_p` be finite unramified, `V` crystalline, `T` a stable finite `O_E` lattice. Use the weight
convention of Berger-exp-2003 Appendix A: if its weights lie in `[a,b]`, then `D(V)^{ψ=1}⊆π^{a−1}N(V)`, and if
`V` has no quotient `ℚ_p(a)`, then `D(V)^{ψ=1}⊆π^aN(V)`. State the lattice form with the same integral
embedding. This is Berger-exp-2003 Theorem A.3 and proof, pp.26–27. The proof estimates `ψ` on pole terms
`π^{−m}`, decreases the pole of a `ψ`-fixed vector, and identifies a surviving residue obstruction with the
forbidden quotient. The no-quotient hypothesis is used precisely at that last step.

In the `a=0` case with nonnegative weights in that convention and no trivial quotient, prove
the Wach ψ-fixed module:
`N(T)^{ψ=1}=D(T)^{ψ=1} ≅ H¹_Iw(F,T)`,
where `ψ` on `N(T)` is the restriction justified by the embedding and the source's integral result. Construct
the Wach map 1−φ into `(φ*N(T))^{ψ=0}`, using `N(T)⊆φ*N(T)` in this convention and `ψ(1−φ)x=0`. The last
identification is §5.1, not a definition of `H¹_Iw`. Source: Berger-exp-2003 Theorem A.3, pp.26–27; LLZ-2011
§3A, p.1116, for the `ℚ_p` coordinate interface. When good-basis coordinates of §6.2 are used, retain `p` odd
and its normalization; the containment theorem itself has its stated unramified scope.
*Needs:* §6.0 Wach lattice and weights; §2.5 integral module ψ; §5.1 integral Iwasawa comparison; §6.2
ψ-zero coordinates on their stated domain.

**API.**

- Under the stated weight interval and excluded-Tate-quotient hypotheses, ψ-fixed integral vectors lie in
  π^aN(T) before rationalization.
- The induced 1−φ map has values in the prescribed Wach ψ-zero carrier and agrees with the local Iwasawa
  comparison.

**Checks.**

- With `a=0` and no trivial quotient, the improved containment lands in `N(T)`, rather than merely `π⁻¹N(T)`.
- A trivial quotient is excluded from the improved theorem; the general `π^{a−1}` bound remains the assertion
  available without it.
- Scaling `T` by `p` scales `N(T)` and its embedded `ψ`-fixed vectors by `p`; the integral equality remembers
  the lattice.
- On a `ψ`-fixed vector `x, ψ((1−φ)x)=x−x=0`. The sign agrees with the image in §5.7, while the generation
  theorem's `φ−1` differs by the unit `−1`.

### 6.4 Berger's comparison over the open disc

Sections 6.4, 6.5 and 6.6 continue §6.0, for `F=W(k)[1/p]` with `k` perfect as there: Berger's comparison
of a Wach module with its crystalline module over the open unit disc (6.4), the action of `Γ_F` modulo
`φ^{s−1}(q)` (6.5) and Wach's crystallinity criterion (6.6). Throughout §§6.4–6.6, `E/ℚ_p` is finite, `V`, `T`,
`N(V)`, `N(T)` and `q = φ(π)/π` are as in §6.0, and Hodge–Tate weights are in the standing convention
(`ℚ_p(1)` has weight `−1`). Write `B_rig,F^+` for the ring of power series in `π` over `F`
converging on the open unit disc, with the Frobenius `φ` (the Witt Frobenius on coefficients and
`φ(π) = (1+π)^p − 1`) and the action of `Γ_F` extended from `B_F^+`; put `t = log(1+π) ∈ B_rig,F^+`, so that `t = π∏_{s≥1}φ^{s−1}(q)/p`
(Berger-Wach-2004, Exemple I.3.3); `F_s = F(ζ_{p^s})` and `Γ_s ⊆ Γ_F` the subgroup fixing it, for
`s ≥ 1`; and `C` the completion of `F̄`, with `F̂_∞ = C^{H_F}`. Evaluation at `ζ_{p^s} − 1`
identifies `B_F^+/φ^{s−1}(q) = B_rig,F^+/φ^{s−1}(q)` with `F_s`, compatibly with `Γ_F`
(Berger-Wach-2004, Remarque I.3.1).

Let `V` be a positive crystalline `E`-representation of `G_F` (`Fil⁰D_cris(V) = D_cris(V)`, all
Hodge–Tate weights `≥ 0`) and `0 ≤ r_1 ≤ ⋯ ≤ r_m` its Hodge–Tate weights as a `ℚ_p`-representation,
`m = [E:ℚ_p]·dim_E V`. Prove:

1. (*inclusion*) `D_cris(V) ⊆ B_rig,F^+ ⊗_{B_F^+} N(V)` and
   `D_cris(V) = (B_rig,F^+ ⊗_{B_F^+} N(V))^{Γ_F}`;
2. (*elementary divisors*) over `B_rig,F^+`, the elementary divisors of
   `B_rig,F^+ ⊗_F D_cris(V) ⊆ B_rig,F^+ ⊗_{B_F^+} N(V)` are `(t/π)^{r_1}, …, (t/π)^{r_m}`.

Consequently, for every crystalline `V`,
`B_rig,F^+[1/t] ⊗_{B_F^+} N(V) = B_rig,F^+[1/t] ⊗_F D_cris(V)`, compatibly with `φ`, `Γ_F` and `E`:
for positive `V` because `(t/π)^{r_j}` divides `t^{r_j}`, in general by the interval twist of §6.0.
Sources: Berger-Wach-2004 Proposition II.2.1, Propositions II.3.1 and III.2.1.
The route takes two inputs, proved here with it: for positive crystalline `V`, `D_cris(V) ⊆ D_rig(V)`,
the Robba realization of §1.2, without inverting `t` (Berger-diffeq Theorem 3.6 and Proposition 3.7, the
crystalline case); and `B_rig,F^+` has elementary divisors: every square matrix over it is
`P·Diag(f_1, …, f_n)·Q` with `P`, `Q` invertible and `f_1 ∣ ⋯ ∣ f_n` (Berger-diffeq Proposition 4.12 (5)).
These give (1), and elementary divisors that are stable under `Γ_F`, hence of the form
`π^{β_{0,j}}∏_{s≥1}(φ^{s−1}(q)/p)^{β_{s,j}}` with integers `β_{s,j} ≥ 0` (Berger-Wach-2004 Lemme I.3.2 and
Proposition II.3.1). The exponents are computed inside this route. `β_{0,j} = 0` because `Γ_F` acts
trivially on `N(V)/πN(V)`. For `s ≥ 1`, the computation in the route of §6.5, which does not use the values
of the exponents, shows that `Γ_s` acts on `N(V)/φ^{s−1}(q)N(V)` diagonally by the `χ(γ)^{−β_{s,j}}`;
`θ∘φ^{−s}` embeds this `m`-dimensional `F_s`-space, linearly over `B_F^+/φ^{s−1}(q)` (so
`σ^{−s}`-semilinearly over `F_s`, `σ` the Witt Frobenius of `F` extended by `σ(ζ_{p^s}) = ζ_{p^s}`) and
`Γ_F`-equivariantly, in
`(C⊗V)^{H_F} ≅ ⊕_j F̂_∞(−r_j)`, in which the vectors on which `Γ_s` acts by `χ^{−b}` form an `F_s`-space
of dimension `#{j : r_j = b}` (Tate's calculation, PadicPeriodRings §1.9); so `#{j : β_{s,j} = b}` is at
most `#{j : r_j = b}` for every `b`, both sum to `m`, and `β_{s,j} = r_j` (Berger-Wach-2004
Proposition III.2.2, and Proposition III.1.2 for the Sen-module form of this count).
*Needs:* §6.0 (existence, uniqueness and interval twist of `N(V)` only; the filtered comparison is deduced
from (1) and (2)); §1.2 the Robba realization `D_rig(V)`; PadicPeriodRings §§1.1–1.9 (Tate–Sen) and
3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 crystalline periods and invariant functor.

**API.**

- The comparison is compatible with direct sums, tensor products and Tate twists of crystalline
  representations.

**Checks.**

- `V = E`: `N(V) = E⊗B_F^+` and `D_cris(V) = E⊗F`; the inclusion of (2) is an equality, all
  elementary divisors being `1`.
- (*`t` must be inverted*) `F = ℚ_p`, `V = ℚ_p(−1)` (weight `1`), `d = te_{−1}` spanning
  `D_cris(V)`: the Wach generator is `πe_{−1} = (π/t)·d` (§6.4a's Checks), so
  `d = (t/π)·πe_{−1}` with `t/π = ∏_{s≥1}φ^{s−1}(q)/p`, the elementary divisor of (2) with exponent
  `1`. `π/t` has a pole at every `ζ_{p^s} − 1`, `s ≥ 1`: `N(V)` is not contained in
  `B_rig,F^+ ⊗ D_cris(V)`, and `B_rig,F^+ ⊗ N(V)` has no `Γ_F`-invariant basis, its invariant
  vectors being the multiples of `d`, where `t/π` vanishes at those points. The comparison holds
  after `t` is inverted.
- More generally, for a crystalline character of weight `a ≥ 0` the factor relating the two
  generators is `(π/t)^a`.
- (*the divisors are taken over `B_rig,F^+`*) `[F:ℚ_p] = 2`, `E ⊇ F`, a crystalline character with
  `φ(e_{i−1}e) = u_iq^{k_i}e_ie` (`u_i` units): on the factor `i` of `E⊗B_rig,F^+` the generator of
  `D_cris(V)` is a unit times `∏_{s≥1}(φ^{s−1}(q)/p)^{k_{i−s+1}}`, for `(k_0, k_1) = (5, 0)` the
  product over the odd `s` on one factor and over the even `s` on the other, neither a power of
  `t/π`; over `B_rig,F^+` the divisors are `1` and `(t/π)^5`, each `[E:F]` times, the weights of the
  underlying `ℚ_p`-representation being `0` and `5`.

### 6.4a Filtered crystalline reduction

For `F`, `V` and the Wach module `N(V)` as in §6.0, construct the canonical filtered comparison
`D_cris(V) ≅ N(V)/πN(V)`, with filtration `Fil^i N(V)={x∈N(V) : φ(x)∈q^i N(V)}` in the applicable twisted
convention and the induced filtration on reduction. The crystalline Frobenius and coefficient Frobenius are retained. The comparison is deduced from
§6.4 (1)–(2). Sources: Berger-Wach-2004 Theorem III.4.4 and Corollary III.4.5, manuscript p.22, for the
filtration.
*Needs:* §6.0 (existence, uniqueness and interval twist of `N(V)`); §6.4 inclusion and elementary divisors;
PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 crystalline periods and invariant functor.

**API.**

- Reduction modulo π recovers D_cris with its displayed filtration.

**Checks.**

- For the trivial lattice the filtered reduction has only jump zero.
- For `V=ℚ_p(−1)`, put `n=πe_(−1)`. Then `φ(n)=qn`, so the image of `n` lies in
  `Fil¹(N(V)/π)` and spans it, matching `Fil¹ D_cris(V)=D_cris(V)`. Using `qφ*N=q²N` would lose it.

### 6.4b The positive analytic Wach module over `ℚ_p`

Let `F = ℚ_p` and `p` odd, the setting of §6.2. The rings `E⊗_{ℚ_p}B_F^+` and `E⊗_{ℚ_p}B_rig,F^+`, with
`B_rig,F^+` as in §6.4, are the rings `B_E^+` and `B_rig,E^+` of §6.2, compatibly with `φ` and `Γ`: in a
`ℚ_p`-basis of `E`, an `E`-valued power series converges on the open unit disc exactly when each of its
coordinates does. Hence `(E⊗B_rig,F^+) ⊗_{E⊗B_F^+} N(V)`, with `N(V)` as in §6.0, is the positive analytic
Wach module `N_Wach,rig^+(V)` of §6.2 with its `φ` and `Γ`; and, for positive `V`, each standing weight
`s_i` of §6.2 occurs `[E:ℚ_p]` times among the weights `r_j` of §6.4.
*Needs:* §6.2 (the definitions of `B_E^+`, `B_rig,E^+`, `N_Wach,rig^+(V)` and the weights `s_i`, for
`F = ℚ_p`, `p` odd); §6.4 the ring `B_rig,F^+` and the weights `r_j`; §6.0 the Wach module `N(V)`.

### 6.5 The action of `Γ_F` modulo `φ^{s−1}(q)`

Let `V` be a positive crystalline `E`-representation of `G_F`, `s ≥ 1` and `Γ_s ⊆ Γ_F` the subgroup
fixing `F_s`. Then `N(V)/φ^{s−1}(q)N(V)` is an `F_s`-vector space on which `Γ_s` acts linearly; prove
that it has a basis in which every `γ ∈ Γ_s` acts by `Diag(χ(γ)^{−r_1}, …, χ(γ)^{−r_m})`, `r_j` as in
§6.4.

By §6.4 (2) there are bases of `D_cris(V)` and of `B_rig,F^+⊗N(V)` with transition matrix
`Diag((t/π)^{r_j})·M`, `M` invertible; `Γ_F` fixes `D_cris(V)` and `(t/π)^r/γ((t/π)^r)` takes the
value `χ(γ)^{−r}` at `ζ_{p^s} − 1` for `γ ∈ Γ_s`, which gives the characteristic polynomial; the
action is semisimple because `θ∘φ^{−s}` embeds the quotient, `Γ_F`-equivariantly, in `(C⊗V)^{H_F}`,
and `C⊗V ≅ ⊕_j C(−r_j)`: `V` is de Rham (PadicPeriodRings §7.3), so `grⁱD_dR(V)`, of total
dimension `m`, embeds in `(C(i)⊗V)^{G_F}` (PadicPeriodRings §3.3), and Tate's `H⁰` (PadicPeriodRings
§1.9) makes the sum over `i` of
the `C`-spans of these invariants in `C⊗V` direct. Sources: Berger-Wach-2004 Propositions III.2.1
and III.2.2.
*Needs:* §6.4; §6.0 (`N(V) ⊆ D^+(V)`); PadicPeriodRings §§1.1–1.9 (Tate–Sen) and 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4.

**Checks.**

- `V = E`: `N(V)/qN(V) = E⊗F_1` with the trivial action, eigenvalue `1 = χ(γ)^0`.
- `F = ℚ_p`, `V = ℚ_p(−1)`, `n = πe_{−1}`, `γ` fixing `F_1`: `γ(n) = (γ(π)/π)·χ(γ)^{−1}n`, and
  `γ(π)/π` takes the value `1` at `π = ζ_p − 1`, so `γ` acts on `N(V)/qN(V)` by `χ(γ)^{−1}`, for the
  weight `1`. The sign `χ(γ)^{r}` would give `χ(γ)`.
- An element of `Γ_F` not fixing `F_1` acts semilinearly, through `Gal(F_1/F)`, on `E⊗F_1`; the
  statement is for the subgroup fixing `F_1`.

### 6.6 Wach's crystallinity criterion

Let `T` be a `G_F`-stable `O_E`-lattice in an `E`-representation `V` of `G_F`, not assumed
crystalline, with étale module `D(T)` over `O_E⊗A_F` (§1.0). Let `N ⊆ D(T)` be a finite free
`O_E⊗A_F^+`-submodule with `(O_E⊗A_F) ⊗_{O_E⊗A_F^+} N = D(T)`, and suppose that for an integer
`h ≥ 0`: `φ(N) ⊆ N`, `q^hN ⊆ φ^*N` (the `O_E⊗A_F^+`-span of `φ(N)`), and `(g − 1)N ⊆ πN` for every
`g ∈ Γ_F`. Prove that `V` is crystalline with Hodge–Tate weights in `[0, h]`, and that `N = N(T)`.

A `φ`-stable finitely generated `O_E⊗A_F^+`-submodule of `D(T)` lies in the positive part
`D^+(T)`, the `H_F`-invariants of `A^+⊗T`: modulo `p` its coordinates in a basis of `T` have
valuations bounded below, while `φ` multiplies negative valuations by `p`, and one climbs from `p`
to `p^k` because `p·a ∈ A^+` implies `a ∈ A^+`. So `V` is of finite height, and `N` is a free
`φ`- and `Γ_F`-stable lattice of finite `q`-height in `D^+(T)` on which `Γ_F` acts trivially modulo
`π`: Wach's criterion makes `V` crystalline, its weights being the jumps of the filtration
`Fil^iN(V) = {x : φ(x) ∈ q^iN(V)}` of §6.4a, which lie in `[0, h]`. The uniqueness of §6.0 gives
`N = N(T)`. Sources: Wach-1996, Théorème, p. 380, with Remarque a), p. 381 (crystallinity of a
representation of finite height with such an `N`); Berger-Wach-2004 Définition III.4.1 and
Proposition III.4.2, read with the erratum, and Proposition II.1.1 (the weights and `N = N(T)`).
*Needs:* §1.0 integral étale realization; §6.0 Wach lattices and uniqueness; §6.4a filtration; PadicPeriodRings
§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 crystalline representations.

**API.**

- Once `V` is known to be crystalline, the identification `N = N(T)` is the uniqueness of §6.0; the
  criterion supplies the crystallinity and the weight bound.

**Checks.**

- (*the `Γ` condition*) `F = ℚ_p`, `T = O_E`, `N = πO_E[[π]]`: `N` is free and spans `D(T)`,
  `φ(N) ⊆ qN ⊆ N` and `φ^*N = qN`, so the height hypotheses hold with `h = 1`; but for `γ` with
  `χ(γ) = 1 + p`, `(γ − 1)π = pπ + ⋯ ∉ π²O_E[[π]]`, and indeed `N ≠ N(O_E) = O_E[[π]]`. Without the
  `Γ` condition the conclusion `N = N(T)` fails.
- `T = O_E`, `N = O_E⊗A_F^+`: `h = 0`, `V = E` is crystalline of weight `0`, and `N = N(O_E)`.
- `F = ℚ_p`, `T = ℤ_p(−1)`, `N = πe_{−1}ℤ_p[[π]]`: `φ(πe_{−1}) = qπe_{−1}`, so `φ(N) ⊆ N` and
  `φ^*N = qN`, `h = 1`; `γ(πe_{−1}) = (γ(π)/π)χ(γ)^{−1}πe_{−1}` with `γ(π)/π ≡ χ(γ)` modulo `π`, so
  `Γ_F` is trivial modulo `π`. The weight `1` lies in `[0, 1]`.

### Examples

Constant basis change gives a computed inverse coordinate factor. A nonconstant basis change explains why
`φ(B)` appears. The two pole bounds show where the no-trivial-quotient condition enters the Iwasawa interface,
independently of the existence of a Wach module.

For `F = ℚ_p` and `V = ℚ_p(−1)`, the Wach generator `πe_{−1}` is `π/t` times the crystalline period
`te_{−1}`: this is why the comparison of §6.4 inverts `t`; for `γ` fixing `F_1`, `γ` acts on it modulo
`q` by `χ(γ)^{−1}` (§6.5). The lattice `πO_E[[π]]` in `D(O_E)` satisfies the height hypotheses of §6.6
but not the `Γ` condition.

### Dependencies

Layers 1,2 and 5; the Wach comparisons of §6.0 and the crystalline comparison of §6.4a. Good-basis
coordinates have the odd-prime restriction of their original sources; no dyadic extension is inferred from
rational averaging.

Sections 6.4–6.6 use the Wach modules of §6.0 with their existence, uniqueness and interval twist; §6.4a
deduces their filtered comparison from §6.4, and §6.6 uses its filtration; §6.4b uses §6.2 for the positive
analytic module when `F = ℚ_p` and `p` is odd; §§1.0 and 1.2;
PadicPeriodRings §§1.1–1.9 and 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4.

## Layer 7: characters, weights and global triangulations

### 7.1 Character lines over K

Let `A` be an affinoid E-algebra with `E` containing all embeddings `Σ=Hom(K,E)`. For a continuous `δ:K^×→A^×`
construct the character module R_(A,K)(δ), a rank-one `R_{A,K} (φ,Γ_K)`-module. Locally split `δ` into its unit-valued
factor and an unramified factor. Realize the first through local reciprocity and relative realization; realize the
second by the cyclic Frobenius module `D_{f,a}`, where `f=[K₀:ℚ_p]` and a is its uniformizer value, then
tensor the two. Prove independence of the chosen uniformizer. Embeddingwise algebraic characters are special
cases of this construction. It is not defined by the `ℚ_p` coordinate formula at every ramified `K`. Prove
tensor, unit, dual and coefficient/field-change laws, compatibility with §3.5 when `K=ℚ_p` and with rank-one
representations when `δ` corresponds to one. Sources: KPX Construction 6.2.4, Definition 6.2.5, Example 6.2.6
and Notation 6.2.7, pp.56–58; Ding §2.1, p.9.
*Needs:* §1.2 relative realization; ClassFieldTheory Layers 6–7 reciprocity; §§2.7–2.8 character spaces;
§§4.2,4.4–4.5 quotient cohomology, perfectness and derived change.

For `x_σ:K^×→E^×` the embedding character, construct the principal ideals `(t_σ)` as submodules
t_σ R = R(x_σ) with their canonical equivariant inclusions. Prove the ideals for distinct
`σ` are comaximal and their product is (t); the generators themselves are chosen only up to units. Set
`ε=N_{K/ℚ_p}|N_{K/ℚ_p}|`, so the Tate line is `R(ε)`.  Source: KPX Example
6.2.6, pp.57–58, and Ding §2.1, p.9.
*Needs:* §1.2 relative realization; ClassFieldTheory Layers 6–7 reciprocity; §§2.7–2.8 character spaces;
§§4.2,4.4–4.5 quotient cohomology, perfectness and derived change.

For these individual `σ-factor` quotients, prove perfectness of the embedding-period quotient: the Herr complex of
`M/t_σM` is perfect of amplitude `[0,2]`, compatible with derived affinoid coefficient change. Use the
t-quotient calculation of §4.2, the relative perfectness and base-change theorems of §§4.4–4.5, and the
just-constructed embedding ideals. Source: KPX Corollary 6.3.3, p.66. Do not assign these factors the sharper
single-t vanishing of §4.2 without a separate proof.
*Needs:* §1.2 relative realization; ClassFieldTheory Layers 6–7 reciprocity; §§2.7–2.8 character spaces;
§§4.2,4.4–4.5 quotient cohomology, perfectness and derived change.

**API.**

- Character-module tensor product multiplies characters, dual inverts them and coefficient pullback composes
  the character with the coefficient map.
- For distinct embeddings the period ideals are comaximal, and their product is tR up to a unit; their
  quotients retain the stated perfect cohomology.

**Checks.**

- Over `ℚ_p, δ=x|x|` gives `φ(e)=e` and `γ(e)=χ(γ)e`, whereas `δ=x` gives `φ(e)=pe`.
- An unramified character with `δ(p)=a` gives `φ(e)=ae` and trivial `Γ` action in the `ℚ_p` case.
- `δ₁δ₂` corresponds to the tensor product and `δ⁻¹` to the ordinary dual; the Tate dual includes the extra
  `ε` factor.
- With a single embedding, `(t_σ)=(t)`. With two distinct embeddings, their ideals are comaximal and their
  product, not their sum, is (t).
- `δ=1` gives the unit line, while the ideal `tR⊂R` is a proper nonsaturated submodule in the Robba category
  before inverting t.

### 7.2 Field cohomology and rank-one submodules

For a finite coefficient field `E`, prove rank-one character cohomology: `H⁰(R(δ))` has dimension one exactly
if `δ=∏_σx_σ^{k_σ}` with all `k_σ≤0`; `H²` has dimension one exactly if `δ=|N|∏_σx_σ^{k_σ}` with all `k_σ≥1`;
otherwise the corresponding group vanishes. In all cases dim `H¹=[K:ℚ_p]+h⁰+h²`. Prove that every nonzero
`(φ,Γ_K)`-submodule of `R(δ)` is `∏_σt_σ^{m_σ}R(δ)` for unique `m_σ≥0`, with the corresponding character
shifted by those algebraic exponents. Sources: KPX Proposition 6.2.8 and Corollary 6.2.9, pp.58–59.
*Needs:* §7.1 character lines; §3.4a field duality; §1.0b slopes and §1.0 étale equivalence;
ClassFieldTheory Layers 6–7.

The field-valued rank-one classification used here precedes family classification: after a finite coefficient
extension if needed to realize the required unramified slope, twisting makes a rank-one object étale, the
field representation equivalence and class field theory supply its character, and undoing the twist gives
`R(δ)`. Uniqueness of the parameter and of the invariant coefficient line descends the presentation to `E`, as
in §3.5 for `ℚ_p`, where it is used in §5.6. Source: the field case of KPX Lemma 6.2.13, p.61, preceding
Theorem 6.2.14; no global family theorem is required for that argument.

**API.**

- Rank-one field cohomology obeys the stated exceptional-character formulas and commutes with finite
  coefficient extension.
- Every nonzero submodule of a field character line has the unique nonnegative embedding-period exponents in
  the classification; it is saturated in that line exactly when every exponent is zero.

**Checks.**

- For `δ=1, h⁰=1,h²=0,h¹=[K:ℚ_p]+1`; for `δ=ε` the exceptional `H²` has dimension one instead.
- If a vector of algebraic exponents has one positive and one negative entry, neither exceptional criterion
  holds unless it separately satisfies its full sign condition; checking only the sum is wrong.
- The submodule `∏t_σ^{m_σ}R(δ)` equals the whole module exactly when every `m_σ=0`.
- Multiplication by t is injective but its quotient is t-torsion, so `tR` is not saturated in `R`; inverting t
  destroys that distinction.

### 7.2a Sen modules and polynomials over affinoid coefficients

For every finite-projective relative `(φ,Γ_K)`-module `M` over `R_{A,K}`, for any affinoid `A`, construct
the Sen module at level n over `K_n⊗_{ℚ_p}A`, where `K_n=K(μ_(p^n))` and `n` is sufficiently large for a radius
model of `M`. On constant-rank components its rank is `rank(M)`. Construct its scalar-extension
identification with `(M/tM)^{φ=1}` over `K_∞⊗_{ℚ_p}A`, using the cyclotomic-factor decomposition of
`M/tM` and Frobenius transition maps. The normalized logarithm `log(γ)/log(χ(γ))`, for `γ` sufficiently
close to 1 and fixing `K_n`, with `χ(γ)≠1`, induces its `K_n⊗A`-linear Sen operator. Prove compatibility under deeper `n` and independence
of `γ`; the characteristic polynomial descends to the Sen polynomial in (K⊗_(ℚ_p)A)[T] by `Γ_K`
invariance. Its degree is the module rank on each component. Prove independence of the radius model and
of sufficiently deep `n`, arbitrary affinoid base change, and compatibility with direct sums and the
embedding decomposition after extending coefficients to contain the embeddings of `K`. For a character
line with parameter `δ`, write `d logδ=Σ_σ w_σ dσ` on a sufficiently small unit subgroup; the
embeddingwise operator is multiplication by `w_σ`, with the standing Hodge–Tate sign adapter. The construction applies before rank-one classification.
Sources: KPX Lemma 3.2.3, pp.28–29, Definition 6.2.11 and Lemma 6.2.12, pp.59–60. *Needs:* §1.2 for radius models and §4.2 for cyclotomic t-quotient localization; §7.1 for character-line comparison.

**API.**

- The Sen operator and its characteristic polynomial commute with affinoid coefficient change and descent
  from a sufficiently deep cyclotomic level.
- The polynomial is multiplicative in short exact sequences and its roots for a character line are the
  specified labelled weights.

**Checks.**

- The unit line has zero operator and polynomial `T`; the rank-zero module has polynomial 1.
- The Tate character `x|x|` has Sen label `+1` and polynomial `T−1`; its Hodge–Tate weight in the
  standing convention is `−1`.
- Over `A=E[ε]/ε²`, the character `δ(u)=1+ε log(u)` on small `ℚ_p` units has operator `ε` and polynomial
  `T−ε`. Reduction gives `T`, but does not determine the polynomial before reduction.

### 7.3 Weights over Artinian coefficients

For a finite local Artinian E-algebra `A` and a continuous character `δ:K^×→A^×`, define the weight function wt(δ):Σ→A by the derivative on a sufficiently small unit subgroup:
`d logδ = Σ_σ wt_σ(δ) dσ`.
Prove existence and uniqueness using the decomposition of `K⊗_{ℚ_p}E`, additivity under products, negation
under inverse and compatibility with coefficient reduction. Define constant characters by factorization of
`δ` through `E^×→A^×`. This concerns variation in coefficients, independently of local constancy on `K^×`. Coefficient maps preserve constancy, but a nonfaithful reduction need not reflect it.
Define algebraic characters by `δ=∏x_σ^{k_σ}` with
integers `k_σ`, smooth characters by open kernel on units, and locally algebraic characters as their
product. Prove local algebraicity exactly when every `wt_σ` is the image of an integer in `A`; equality only
after passing to `A/𝔪` is insufficient. For the converse, divide by the indicated algebraic character, use the
logarithm on a sufficiently small unit subgroup, and note that a zero derivative makes the remaining logarithm
zero; the exponential is injective on that small neighborhood, giving an open kernel. This works in the full
finite-dimensional E-algebra `A`, including its nilpotents. Sources: BHS Notation, p.308, for affinoid
coefficient-valued weights; KPX Lemma 6.2.12, p.60, for the Sen comparison; Ding §2.1, PDF pp.9–10, for
reciprocity and algebraic-character conventions.  The Sen
comparison uses §7.2a and states explicitly that the Hodge–Tate sign convention assigns the opposite
sign to the exponent labeling of the Tate character.
*Needs:* §2.7 unit character coordinates; §7.2a Sen operator; native derivatives and finite-dimensional
E-algebra decomposition.

**API.**

- Character weights add under products and negate under inversion; smooth characters have zero weights and
  algebraic characters have their specified integral labels.
- E-algebra coefficient maps preserve the stated character classes; under the hypotheses of the criterion,
  scalar integral weights imply local algebraicity.

**Checks.**

- `δ=x_σ^k` has weight `k` at `σ` and zero at the other embeddings.
- A finite-order E-valued character pulled back to `A` is both constant and smooth, with every weight zero
  even when its finite part is nontrivial. The E-valued character `x_σ` pulled back to `A` is constant but is
  not smooth.
- The infinitesimal character below is nonconstant; reduction modulo `ε` makes it constant, so constancy is
  not reflected by arbitrary coefficient reduction.
- For `A=E[ε]/ε²` and `δ(u)=1+ε` log(u) on small `ℚ_p` units, the weight is `ε`. Its residual character is
  trivial but it is not locally algebraic.
- The character `x|x|` has derivative weight `+1` over `ℚ_p`; its associated Tate representation has
  Hodge–Tate weight `−1` in the standing convention.

### 7.4 Classification of rank-one families

For any rigid E-analytic `X`, including nonreduced `X`, and a rank-one `R_{X,K}` module `M`, prove
rank-one family classification: there is a unique continuous `δ:K^×→Γ(X,O_X)^×` and a line bundle `L` on `X`,
unique up to isomorphism, with `M≅R_{X,K}(δ)⊗L` and trivial `φ,Γ` action on `L`. The intrinsic `L` is
`H⁰(M(δ⁻¹))`; evaluation gives the isomorphism. Source: KPX Theorem 6.2.14, pp.61–62, with Definition 6.2.15
and §§6.2.16–6.2.20, pp.62–64. Over a finite local Artinian algebra `L` is free, but a global trivialization
is not canonical.
*Needs:* §§7.1–7.3 character lines, field classification and weights; §§4.4–4.5 perfectness and derived
change; §1.6 B-pairs; PadicPeriodRings §§2.8, 3.1–3.3, 6.1, 7.1–7.3 de Rham criterion; RigidAnalyticGeometry §§6.1–6.3.

For a coefficient field `E`, prove the de Rham/local-algebraicity criterion: `R_{E,K}(δ)` is de Rham
exactly when `δ` is locally algebraic. Use the actual de Rham period functor and its full-rank dimension
criterion, transported along the Galois B-pair comparison of §1.6, rather than defining de Rham by integral weights.
Prove the labelled field character criterion here from the supplied de Rham periods and their full-rank
dimension criterion. To apply it to a possibly non-étale Robba line, separate an unramified slope factor: this
factor has a trivial de Rham realization, while the remaining unit-valued parameter extends by reciprocity to
a Galois character. Locally the algebraic factors have periods `t_σ` to the corresponding integer powers;
after dividing by those factors a de Rham character has finite inertia image, which gives the smooth factor.
Sources: Ding §2.1, PDF p.9; BHS Lemma 3.3.6, pp.345–346, for the de Rham realization and its weight operator.
The criterion is for field coefficients; the nilpotent-sensitive family statements still require the full
weight and graph arguments above.
*Needs:* §§7.1–7.3 character lines, field classification and weights; §§4.4–4.5 perfectness and derived
change; §1.6 B-pairs; PadicPeriodRings §§2.8, 3.1–3.3, 6.1, 7.1–7.3 de Rham criterion; RigidAnalyticGeometry §§6.1–6.3.

Construct the rank-one parameter graph inside `X×W_{K^×}` as the intersection of the cohomological supports of the
two Tate-dual `H²` modules controlling the parameters of `M` and `M^∨`. Derived base change and field duality
identify its points with the unique field parameter. Artinian devissage identifies the formal fibers and their
tangent directions. Prove the projection is locally an isomorphism and **quasicompact** before concluding it
is an isomorphism: on an affinoid `X` bound the uniformizer value and the logarithmic parameter; use
the Sen polynomial of M from §7.2a and a `p^m` power on a small unit subgroup to bound the remaining finite-order
ambiguity. A
bijection on rigid points by itself is insufficient. The graph proof is KPX §§6.2.15–6.2.20, pp.62–64; Example
6.2.21, p.65, is the negative control for removing the quasicompactness step.
*Needs:* §§7.1–7.3 character lines, field classification and weights; §§4.4–4.5 perfectness and derived
change; §1.6 B-pairs; PadicPeriodRings §§2.8, 3.1–3.3, 6.1, 7.1–7.3 de Rham criterion; RigidAnalyticGeometry §§6.1–6.3.

**API.**

- The unique character parameter and coefficient line recover the family by evaluation and commute with
  coefficient pullback.
- The de Rham criterion for a field character is local algebraicity, with the stated labelled filtration
  jumps; finite coefficient extension preserves it.

**Checks.**

- For field coefficients an algebraic character, a ramified finite-order character and any unramified slope
  character give de Rham lines; crystallinity does not follow for the ramified finite-order example. A
  small-unit character with nonintegral derivative weight gives a line that is not de Rham.
- `R(δ)` has parameter `δ` and coefficient line `O_X`, with the displayed evaluation map.
- `R(δ)⊗L` for a nontrivial line bundle `L` has the same parameter but is not asserted globally free.
- Over `E[ε]/ε²` the infinitesimal character of §7.3 is recovered, not just its residual parameter.
- A locally isomorphic parameter graph with infinitely many escaping weight components does not satisfy the
  required quasicompactness proof.

### 7.5 Saturated and strict triangulations

Define a triangulation of M of a rank-d relative module as a `φ,Γ`-stable filtration `0=Fil₀⊂Fil₁⊂⋯⊂Fil_d=M` by
finite-projective submodules with finite-projective quotients and rank-one graded pieces `R(δ_i)⊗L_i`.
Saturation is the condition on the quotient in this category, not just injectivity. At a field point define
a strict triangulation by the uniqueness of the successive enlargement with the ordered parameter, equivalently
dim `H⁰((M/Fil_i)(δ_{i+1}^{−1}))=1` at every step. Define dense strict triangulinity using global ordered
`δ_i` and a subset Z of closed points which is dense on some admissible affinoid cover. This density is
stronger data than an unspecified closure assertion but does not assert density in every affinoid subdomain.
Sources: KPX Definitions 6.3.1–6.3.2, pp.65–66.
*Needs:* §7.4 rank-one families; §7.2 field submodule exponents; native finite-projective submodules and
quotients.

**API.**

- Restriction preserves strictness and the filtration; coefficient pullback preserves it when the required
  ranks and saturated quotients are retained.
- Rank-one saturation changes the character by the stated embeddingwise integral factors and recovers the
  original line when the quotient is already torsion-free.

**Checks.**

- A rank-one module has its single-step triangulation and is strict.
- A split rank-two module with repeated parameter can have multiple flags and `H⁰` of dimension greater than
  one; a supplied split flag need not be strict.
- `tR⊂R` fails the quotient projectivity condition, although it is a `φ,Γ`-stable injective map.
- The rank-zero filtration is empty. A global dense subset need not remain dense in every affinoid subdomain,
  so the specified admissible cover is retained.

### 7.6 Fitting blowups and perfect-complex flattening

For a reduced rigid `X` and a coherent ideal `I` which is nonzero on every irreducible component, construct
the analytic blowup of X along I. On an affinoid Sp `A` with generators `f₀,…,f_n`, form the finite-type Rees
algebra `⊕_{m≥0}I^m` and its projective charts, using the degree-zero parts after homogeneous localization.
Equivalently each chart is the subalgebra `A[I/f_i]` of `A[1/f_i]`, so the `f_i`-torsion is removed; simply
imposing `f_iy_j=f_j` without that saturation is not the chart. Analytify these finite-type charts over `A`,
including their needed affinoid covers, using the supplied relative analytification, and glue by the localized
transition isomorphisms. Prove properness by the projective embedding, birationality off V(I), the invertible
transform `I·O_Y`, and the universal property for morphisms on which `I` becomes invertible. Ordinary
base-change compatibility is asserted for flat morphisms. For a morphism of reduced spaces which sends every
component dominantly onto a component of `X`, define the **dominant transform** of the fiber product as the
closure of its inverse image over X∖V(I), discarding ideal-power torsion on the Rees charts. This transform,
rather than the full fiber product, is the blowup of the extended ideal: both are the closure of the identical
open chart in the localization by `f_i`. Source: the construction used in KPX Corollary 6.3.6, pp.67–68, with
this qualification on its base-change language; the Rees-chart proof and its universal property supply the
geometric carrier needed there.
*Needs:* TauCeti.fittingIdeal and its pinned base-change and fiber-rank laws; RigidAnalyticGeometry §8.1
and AdicSpacesPartIII §R3.7 relative analytification and proper GAGA; §7.1 embedding-period quotient complexes; native Rees
algebras and projective charts.

For `φ:C→D` between locally free coherent sheaves, assume its cokernel has constant generic rank `r` on `X`.
Blow up `Fitt_r(cokerφ)`. Prove that the pullback map has locally free image. Under a further morphism
`g:Z→Y`, retain this conclusion when the local non-zero-divisor generator of the blown-up Fitting ideal
remains a non-zero-divisor on Z. This includes flat g, and morphisms between reduced spaces sending every
irreducible component dominantly onto a component: the generator remains nonzero at each generic point. Under
this condition the pulled-back maximal-minor columns remain an independent generating set for the image.
Arbitrary pullback of the image as an abstract locally free sheaf is always locally free, but need not be the
image of the pulled-back map. The algebraic step is KPX Lemma 6.3.5(3), pp.66–67: `Fitt_{r−1}=0` and an
invertible non-zero-divisor generator of `Fitt_r` force the image to be free, by the adjugate identity for a
maximal nonzero minor. The unrestricted further-pullback assertion in KPX Corollary 6.3.6(1), p.67, requires
this qualification, as the dual-number example below shows. The generic-rank criterion and free-summand shift
use the native Fitting ideal API; no new Fitting-ideal carrier is defined.
*Needs:* TauCeti.fittingIdeal and its pinned base-change and fiber-rank laws; RigidAnalyticGeometry §8.1
and AdicSpacesPartIII §R3.7 relative analytification and proper GAGA; §7.1 embedding-period quotient complexes; native Rees
algebras and projective charts.

For a bounded-above locally free complex with constant generic ranks of its cohomology and cokernels,
construct the descending sequence of these blowups on its differentials. Prove dependence only on the
quasi-isomorphism class, ordinary compatibility with flat base change and gluing on affinoids. For
componentwise dominant base change use successive dominant transforms, as just defined. Source: KPX Corollary
6.3.6(1–2), pp.67–68, with its dominant-base-change assertion interpreted through those transforms; an
unrestricted ordinary fiber-product assertion is false. Every step is a modification of reduced spaces,
componentwise dominant over the preceding step; hence the non-zero-divisor condition just established
preserves the flat images already obtained. In the bounded `[0,2]` situation the finite sequence makes `H⁰`
locally free and `H¹,H²` of Tor dimension at most one. Include the corresponding `M/t_σ` complexes from §7.1.
*Needs:* TauCeti.fittingIdeal and its pinned base-change and fiber-rank laws; RigidAnalyticGeometry §8.1
and AdicSpacesPartIII §R3.7 relative analytification and proper GAGA; §7.1 embedding-period quotient complexes; native Rees
algebras and projective charts.


**API.**

- The analytic blowup has the stated universal property for invertible ideal images and makes the specified
  differential images flat.
- Flattening depends only on the perfect quasi-isomorphism class and commutes with ordinary flat base change
  and with the specified successive dominant transforms.

**Checks.**

- Blowing up the unit ideal is the identity. Blowing up an invertible nonzero ideal is also the identity; an
  already locally free image needs no modification.
- For `A=E⟨X,Y⟩`, the chart with `f_i=X` is the algebra A[Y/X] inside A[1/X]; retaining an extra X-torsion
  component from a naive equation gives a wrong blowup.
- For the map A `--X→ A`, the cokernel has generic rank zero and `Fitt₀=(X)`; its invertible-ideal blowup is
  the identity and its image (X) is locally free, although the cokernel `A/(X)` is not flat.
- Pulling A `--X→ A` back along `A=E⟨X⟩→B=E[ε]/ε², X↦ε`, gives image `(ε)`. This B-module has length one, so
  cannot be free over the local length-two ring `B`; being finite, it is not flat. Thus even after the
  identity blowup of the principal ideal (X), arbitrary further pullback need not have flat image. The same
  obstruction appears over `ℤ→ℤ/4ℤ` for multiplication by 2: the image is `(2)`, a length-one module over a
  length-two local ring, and is not flat.
- A zero divisor generating the relevant Fitting ideal does not meet the adjugate criterion's non-zero-divisor
  hypothesis.
- For `A=E⟨X,Y⟩` and the dominant map to `B=E⟨X,T⟩` with `Y↦XT`, the ideal (X,Y) extends to (X), whose blowup
  is the identity. The ordinary pullback of the X-chart has equation `X(U−T)=0` and an extra component `X=0`.
  Its dominant transform has `U=T` and agrees with the identity blowup. This disproves ordinary compatibility
  with all dominant nonflat maps.
- Pullback to a closed non-dominant fiber can change generic rank; it need not even satisfy the componentwise
  dominant-transform hypothesis.

### 7.7 A global rank-one quotient

Let `X` be reduced and `M` a rank-d relative module, `δ` a global continuous parameter. Suppose a subset Z
dense on an admissible affinoid cover consists of points z where `H⁰(M_z^∨(δ_z))` is one-dimensional and every
basis vector induces a saturated inclusion `R(δ_z^{-1})→M_z^∨`. Construct the global rank-one quotient: a proper
birational `f:X′→X` of reduced spaces, a coefficient line `L` and a canonical map, up to its scalar
automorphisms,
`λ:f*M→R_{X′,K}(δ)⊗L`.
Its kernel is finite projective of rank `d−1`. Its cokernel is locally killed by a power of t and supported on
a closed bad locus disjoint from `f⁻¹Z`; on the complement `λ` is a surjection and its dual spans the required
`H⁰`. For a smooth rigid curve `X` one can take `X′=X`. Source: KPX Theorem 6.3.9, pp.68–70.
*Needs:* §7.6 flattening; §§7.1–7.2 period factors and field submodules; §§4.4–4.5 perfect cohomology and
derived fibers; RigidAnalyticGeometry §§6.1–6.3 G-topologies, sheaves and rigid spaces;
AdicSpacesPartIII §§R3.2–R3.4 coherent sheaves.

The construction first normalizes and treats connected normal components, so generic ranks are constant. Apply
§7.6 to `M^∨(δ)` and its `t_σ` quotients: `H⁰` becomes a line bundle, `H¹,H²` have Tor dimension at most one,
and the fiber `H⁰` injection has cokernel `Tor₁(H¹,κ(z))`. Its Fitting support, together with the vanishing
loci of maps to `H⁰` modulo `t_σ`, gives the closed bad locus. Dualize evaluation to obtain `λ`. The field
rank-one submodule classification bounds the cokernel by a power of t locally on an annulus; Frobenius
propagates a uniform local bound through the radii. Finally flatten its presentation so the kernel is
projective of rank `d−1`. This last modification is necessary; a pointwise rank count alone does not construct
a subbundle.
*Needs:* §7.6 flattening; §§7.1–7.2 period factors and field submodules; §§4.4–4.5 perfect cohomology and
derived fibers; RigidAnalyticGeometry §§6.1–6.3 G-topologies, sheaves and rigid spaces;
AdicSpacesPartIII §§R3.2–R3.4 coherent sheaves.

**API.**

- The modified quotient has projective kernel of rank d−1 and cokernel killed locally by a power of t; the
  specified Fitting and period-vanishing loci determine the bad locus.
- For a smooth curve the modification is the identity; the bad locus can still be nonempty.
- For a dominant flat morphism `g:Y→X` of reduced rigid spaces, the modification commutes with pullback
  provided every normalization step commutes with that pullback: for each intermediate space T, the map
  `T^ν ×_X Y → T ×_X Y` must be the normalization of `T ×_X Y`. This condition includes intermediate
  normalizations after flattening, not just the initial one. Under it, identify the modification constructed
  from `g*M,g*δ` with `X′ ×_X Y → Y`, carrying the coefficient line and evaluation map to their pullbacks.
  Prove this stage by stage using §7.6's flat compatibility and the normalization identifications. This is
  the compatibility of KPX Remark 6.3.11, p.72, with the extra hypothesis required by the normalizations
  in the proof of Theorem 6.3.9, pp.69–70; arbitrary dominant flat pullback need not satisfy it.

**Checks.**

- For an everywhere strict rank-one object, `λ` on X′ is its identity character-line presentation, with
  zero kernel and no bad locus; this does not make the normalization-containing map X′→X an identity.
- Over `E=ℚ₃`, put `A=E⟨x⟩` and `B=E⟨u,v⟩/(v²−u³)`, with `x↦u`. The A-module B is free on `(1,v)`,
  so the cusp-to-disc map is finite flat and dominant. For the unit character line the modification on the
  disc is the identity, whose pullback is the identity of the cusp. The construction on the cusp instead
  includes its normalization `E⟨s⟩`, with `u=s²,v=s³`: the integral element `s=v/u` is absent from B,
  since series in `s²,s³` have zero coefficient of s. Thus the first normalization square already fails,
  even though every fiber has saturated one-dimensional H⁰; the quotient existence theorem still applies.
- For the smooth projection from the cusp times a disc to the cusp, the normalization is `E⟨s,z⟩`.
  It equals `E⟨s⟩` completed-tensored over B with `B⟨z⟩`, and both maps send `(u,v,z)` to `(s²,s³,z)`.
  For the unit character line the subsequent flattenings are identities; the two modifications therefore
  agree, with zero kernel, zero cokernel and empty bad locus.
- At a bad point, a t-power cokernel is allowed; calling `λ` a surjection on every fiber would strengthen the
  theorem falsely.
- For a smooth curve, the Fitting ideals involved are invertible on the relevant rank loci and the
  modification can be the identity, while special-fiber defects can still remain.
- A nonreduced `X` fails the hypothesis: residue-field tests cannot detect its infinitesimal obstruction.

### 7.8 Coherent triangulations and special fibers

Let `X` be reduced with irreducible connected components, and let `M` be densely pointwise strictly
trianguline of rank `d` with global ordered parameters `δ₁,…,δ_d` as in §7.5. Construct
the global coherent triangulation: a proper birational `f:X′→X` with `X′` reduced and a unique coherent
`φ,Γ`-stable flag whose graded pieces embed in `R(δ_i)⊗L_i`, with locally t-power-torsion cokernel. The first
graded piece is isomorphic to its character line. There is a closed bad locus disjoint from the inverse image
of the dense strict set; outside it the flag is a saturated strict triangulation with exactly the prescribed
parameters. For a smooth curve take `X′=X`. Source: KPX Corollary 6.3.10, pp.71–72. Construct this flag by
repeated application of §7.7 to the relevant dual quotient, recording the finite-projective kernel at each
step. Uniqueness is uniqueness of the coherent subobjects/flag with these properties, not of a basis or of all
possible subsequent modifications.
*Needs:* §7.7 quotient construction; §7.5 dense strictness; §7.2 saturation exponents; §4.5 finite
coefficient change; RigidAnalyticGeometry §§6.1–6.3.

Separately, for any rigid E-analytic `X`, including nonreduced `X` and without the component hypothesis of the
preceding global-flag theorem, let `M` satisfy the dense strictness and global-parameter hypotheses of §7.5.
Prove triangulinity of every closed fiber: every closed fiber is trianguline after saturation, with parameters
`δ_{i,z}` multiplied by embeddingwise integral algebraic characters. For the reduced global-flag setting
above, the exponents are zero on its good locus. To obtain the general fiber statement, pass to the reduction
and a normalization component through the point, apply the flag theorem there, and descend the saturated field
triangulation along the residue-field extension: the candidate character Hom spaces commute with finite field
extension, nonzero Hom spaces are reflected by faithful flatness, and the field submodule classification
identifies their saturations. Apply this argument successively to the quotients. At bad points the exponents
measure the zeros of the embedding-period ideals in the coherent graded pieces; the prescribed global
parameters need not remain the saturated parameters there. Source: KPX Theorem 6.3.13, p.72.  Do not infer a globally
saturated flag on all of `X′`.
*Needs:* §7.7 quotient construction; §7.5 dense strictness; §7.2 saturation exponents; §4.5 finite
coefficient change; RigidAnalyticGeometry §§6.1–6.3.

**API.**

- The coherent flag is unique with its specified generic values, has the prescribed first grade and is
  saturated on its good locus.
- On a smooth curve the modification is the identity; after saturation every closed fiber has the stated
  algebraically shifted parameters, including the general nonreduced case.

**Checks.**

- Rank one recovers §7.4 with its coefficient line bundle; the unique flag has one graded piece.
- An everywhere strict split family with distinct generic parameters has an empty defect locus when its chosen
  flag is already saturated.
- A coherent graded piece `t_σ^mR(δ)` has character `δx_σ^m`; its saturation in `R(δ)` has character `δ`.
  Saturation removes that factor, so preserving the unsaturated label gives wrong special-fiber weights.
- Repeated parameters can destroy strictness, so an arbitrary pointwise trianguline dense set does not meet
  the theorem's strictness hypothesis.
- The empty rank-zero filtration needs no modification and has no parameter list.

### Examples

The nilpotent character `1+εlog` distinguishes relative weight classification from a closed-point calculation.
A line bundle twist distinguishes parameter uniqueness from a global basis. The map A `--X→ A` distinguishes
flattening the image from flattening the cokernel. Finally `tR⊂R` exhibits exactly the defect which the
coherent global flag permits and the saturated good-locus flag excludes.

### Dependencies

Layers 1–5 for relative complexes, finite presentations, duality and derived fibers; the character-space and
coherent rigid-geometry contracts. The local rank-one field calculation used earlier requires only field slope
theory and class field theory. The geometric flattening construction precedes its use in the global quotient
and flag.

## Downstream consumers

Selmer and Iwasawa constructions use the native `ψ` complex and its independent tower comparison, with derived
character specialization. Regulator and explicit reciprocity constructions use the residue-normalized pairing
and the Wach coordinates with their stated lattice and prime restrictions. Trianguline deformation and
eigenvariety arguments use character lines, nilpotent-sensitive weights, coefficient line bundles, the proper
modification and the distinction between a coherent global flag and saturated special fibers. Analytic GL₂
applications may consume the all-level exponential criterion and annular generation, but must construct their
own involution and prove its semilinearity and radius control.

## Scope and ownership

This roadmap owns Frobenius-module algebra needed for descent, finite Witt-vector descent, integral
overconvergent lattices, arbitrary-module radius models and cyclotomic equivariant decompletion. It owns
module `ψ`, the explicit signed comparison and its homotopy, integral and affinoid Herr comparison, analytic
`Γ` coefficient rings, relative finiteness and derived base change, the comparison with independently defined
Iwasawa cohomology, specialized Wach coordinates, the open-disc comparison and crystallinity criterion of Wach
modules, and relative character classification and triangulation.

The underlying completed fields, Fontaine period carriers, their natural topologies and fundamental period
identity come from PadicPeriodRings §§0.4–0.6, 1.1–1.9, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4. NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.3 supply the
cyclotomic norm field, field period and Robba rings, integral étale equivalence, field overconvergence and
radius models, saturated slope filtration and embedded de Rham differential lattice. These are used directly
on the general p-adic base with finite coefficient extensions for the field realization. Section 1.0 adds finite coefficient-algebra actions; §1.0b adds perfect
uniform Banach bases and the pure local-system dictionary, using the supplied field filtration with negated
KPX slope labels. Sections 1.1–1.6 add relative coefficients, integral intersections, arbitrary-module radius
models and equivariant sheaf comparisons. Field Herr comparison and Wach modules are §§3.4a and 6.0.
The nonequivariant period-sheaf and curve comparison is §1.0c. These interfaces serve PadicHodgeTheory
§§4–5 and 7, FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.4 and VectorBundlesAndIsocrystals VB4.

The field-core prerequisite direction is NoncommutativeAndEquivariantIwasawa → this roadmap, as is the
compact-cochain direction from its §F.3. PadicHodgeTheory §§4.1 and 5.1 use those same supplied objects.
Section 5.6a specializes the supplied embedded differential lattice and its cyclotomic localization to the
all-level image criterion; it does not construct a second lattice or a comparison between two realizations.

The ordinary finite local Artinian coefficient category is the finite-dimensional coefficient specialization
of §1.2; its Herr/Ext comparison is in §3.6. The localized Artinian construction of §3.9 additionally allows
inversion of t and requires an underlying stable lattice. It does not identify those two categories.
The finite-local-E-algebra exports are the finite-Artinian Robba category,
the finite-Artinian étale equivalence, Herr cohomology and derived Herr coefficient change, for
LocalGaloisDeformationRings §0.4 and its deformation consumers.

The annular/disc coherent-system criterion is §1.1a; quasi-Stein density, inverse-limit exactness
and Theorems A–B belong to AdicSpacesPartIII §R3.4.

The bounded measure algebra, its Iwasawa coordinates and characteristic-ideal theory belong to
PadicMeasuresIwasawaAlgebras. The compact abelian character spaces and scalar Mellin comparison needed for
`Γ` and `K^×` are constructed in §2.7; the relative affinoid and Robba-type `Γ` extensions are §2.8. The wider
analytic manifold charts, distribution operations and Mellin comparison are in
LocallyAnalyticDistributions §§0.3, 1.3 and 3.3. The
local derived inverse-limit tower and its Shapiro comparison are constructed independently of `ψ` in §5.0.
SelmerIwasawaCohomology Layer 3 uses this local interface in its global theory. Finite discrete cochains come
from ProfiniteCohomology; NoncommutativeAndEquivariantIwasawa §F.3 supplies compact and rational cochains,
lattice independence, local duality and the general derived Hochschild–Serre comparison with its compact
coefficient limit. Section 0.6 specializes those objects to finite-`O_E`/E coefficients and constructs the
finite-quotient descent application required here. ArithmeticGaloisDuality D7 consumes
that shared arithmetic API.
Period-ring acyclicity with Banach coefficients is proved in §3.6.

The finite-separable coefficient trace-dual equivalence and its evaluation formula belong to Tau Ceti.
Section 3.4a extends them to finite-projective Robba modules and proves compatibility with φ, Γ, Tate
twists, signed cups and the normalized arithmetic invariant.

Section 5.7 reexports NoncommutativeAndEquivariantIwasawa §F.6's general continuous period boundaries,
local exponential and de Rham image theorem for finite-dimensional representations. These use the same
§F.3 cochains as §0.6, so their identification is definitional. Section 5.7 owns the all-level
exponential-image criterion and its injectivity, cokernel-vanishing and annular-generation consequences,
using the Robba realization and differential lattice of §§1.0 and 5.6a. General regulators, Perrin–Riou maps, Coleman
maps, Selmer structures and main conjectures belong to their respective roadmaps. No GL₂ representation,
involution or sheaf on the projective
line is constructed here. The geometric modification above constructs the particular Fitting-ideal flattening
required by triangulations.

## Exact supplier contracts

### From Mathlib and Tau Ceti

At the pinned Mathlib, use `TensorProduct.lift` and `TensorProduct.ext'` in
`LinearAlgebra.TensorProduct.Basic`, including their semilinear variants. `ModuleCat.ofHom` wraps actual
linear maps, and `CochainComplex.of` and `CochainComplex.ofHom` construct native complexes and maps.
`Homotopy` has the equation `f=dH+Hd+g`; `HomotopyEquiv.toHomologyIso` gives the induced isomorphism.
`CategoryTheory.ShortComplex.moduleCatCyclesIso` and `moduleCatHomologyIso` identify cycles and homology with
the actual kernel and kernel/image quotient, including their inclusion and quotient maps. For faithfully flat
module descent use `comonadicExtendScalars` in `Algebra.Category.ModuleCat.Descent`, with its faithfully-flat
hypothesis; the fixed-basis cocycle is transported to that comonad. The restriction to finite projectives
needed for the basis-torsor descent is proved in §0.4. Use native modules, tensor products, Witt vectors,
submodules, quotients, derived categories and finite projectivity throughout.

Mathlib's `cyclotomicCharacter` and `cyclotomicCharacter.continuous` in
`NumberTheory.Cyclotomic.CyclotomicCharacter` already provide the character and continuity on the absolute
Galois group; no new character or continuity theorem is required. At the pinned Tau Ceti, `TauCeti.ContCohomology.explicitCup11` in
`RepresentationTheory.Homological.ContCohomology.Cup.Product` works with continuous topological coefficients
and a continuous additive equivariant pairing. `TauCeti.ContCohomology.explicitCor1` in
`RepresentationTheory.Homological.ContCohomology.Corestriction.Basic` supplies the open finite-index
degree-one transfer, independent of its transversal. Those are not restricted to discrete coefficients. The
period acyclicity theorem of §3.6 is needed to identify their values with Herr classes.

At the same pin Tau Ceti provides `TauCeti.completedGroupAlgebra`, `completedGroupAlgebra.proj`, `of`, `ext`,
`proj_surjective` and `continuous_of` in `Topology.Algebra.Group.Profinite.CompletedGroupAlgebra.Basic`,
together with product, power-series and character-division modules in that directory. Use that inverse-limit
carrier for Λ, including the dyadic finite factor. The modules `TauCeti.RingTheory.FittingIdeal.Basic` and
`.BaseChange` supply `TauCeti.fittingIdeal`, `fittingIdeal_eq_minorsIdeal_ker`, `fittingIdeal_baseChange`,
`fittingIdeal_prod_add_finrank`, `fittingIdeal_eq_top_iff_finrank_le`,
`fittingIdeal_map_eq_bot_iff_lt_finrank` and `fittingIdeal_le_iff_lt_finrank`. They give
presentation-independent minors, arbitrary commutative scalar change for finite modules, free-summand shifts
and the residue-field fiber-rank criterion. The fiber-rank theorem is not a flatness assertion about the
original module. These are the native Λ and Fitting-ideal carriers used here; `Suggested.lean` uses only
Mathlib interfaces available at these pins.

Use Tau Ceti `LinearMap.dualTransferEquiv` and `LinearMap.dualTransferEquiv_apply` in
`TauCeti/LinearAlgebra/Dual/Transfer.lean`, at the trace `Algebra.trace F E`, whose multiplication pairing
is perfect by `Algebra.isPerfPair_mul_compr₂_trace` in `TauCeti/RingTheory/Trace/Dual.lean`, for the F-linear equivalence
`Hom_E(V,E) ≃ Hom_F(V,F)`, sending f to `Tr_(E/F)∘f`. Its hypotheses are a finite separable field
extension E/F, an E-vector space V and compatible F-scalars (`IsScalarTower F E V`); V need not be
finite-dimensional. The evaluation formula is `f,v ↦ Tr_(E/F)(f(v))`. Section 3.4a uses this coefficient
identification in its finite-projective Robba trace/cup comparison.

The semilinear scalar formula is Mathlib `LinearMap.map_smulₛₗ` in `Algebra.Module.LinearMap.Defs`: `F(a • x)
= σ(a) • F(x)`. Substituting `σ(a)=a` supplies the fixed-scalar restriction in §0.2; it is not a separate
target here. Use Mathlib `SkewPolynomial` in `Algebra.SkewPolynomial.Basic` for S{F},
with `MulSemiringAction (Multiplicative ℕ) S` induced by the iterates of σ; its defining relation is
`Fa=σ(a)F`, without invertibility of σ.

### From the period, cohomology and geometric roadmaps

PadicPeriodRings §§1.1–1.9, 3.1–3.3 supply the completed algebraic closure, its continuous Galois action, fixed
fields, normalized cyclotomic traces, Tate–Sen estimates and naturally topologized de Rham periods. Its §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 supply `B_cris`, `B_st` and `B_dR`, their structure maps, invariant functors, regularity and the
underlying fundamental period sequence. NoncommutativeAndEquivariantIwasawa §F.6 supplies its continuous
nonequivariant sections, tensor-cochain long exact sequences and boundary on invariant quotient periods
for every finite-dimensional continuous representation. Its restriction to de Rham periods is the supplied
exponential; its image is `H¹_e` under a de Rham hypothesis. Section 5.7 reexports these constructions,
including their naturality in representations and coefficient, twist and field-map compatibility.

DerivedModuleAlgebra §1.T.1, “The Milnor sequence for towers of complexes”, and §1.1,
“Derived limits of towers”, supply the native module `Rlim`, shifted-cone model, Milnor sequence,
projections, connecting maps, cofinal comparisons and maps preserving specified square homotopies.
Section 0.6 applies these constructions to the supplied finite continuous-cochain tower.

PerfectoidSpaces §§P1.6, P1.10–P1.11 and P1.16–P1.18 supply tilting and `Witt/θ`
comparisons; §§P3.7–P3.13 supply finite étale tilting and almost purity. Section P1.31 supplies the
completed cyclotomic field. PerfectoidTowers P9.0 supplies lifting continuous
cochains along finite surjections, continuous cochains into an inverse limit, and comparison with the
canonical carrier for compact coefficients. Use its jointly continuous actions and quotient topologies.
ProfiniteCohomology Layers 0–12 supply the finite discrete cochains, their functorial maps, cup products,
Shapiro, the five-term inflation–restriction sequence and cohomological dimension.
NoncommutativeAndEquivariantIwasawa §F.3 supplies the finite-coefficient Hochschild–Serre bar roof and its
compact limit; §0.6 specializes them. ClassFieldTheory Layer 5 supplies finite local
Tate duality, the invariant and local Euler characteristic; NoncommutativeAndEquivariantIwasawa §F.3 supplies
their compact and rational extensions used in §§0.6 and 3.6. ClassFieldTheory Layers 6–7 supply the continuous
local Artin map and geometric normalization by inversion,
and Layer 9 the topological Weil group and reciprocity. LocalFieldsRamification Layer 2 supplies finite
unramified extensions and their Frobenius maps.

AdicSpaces Layer 6 supplies the underlying adic Fargues–Fontaine curve with coefficient field `ℚ_p`,
corresponding to `d=1`. Section 1.0c constructs the `φ^d` curves and their d-dependent patching rings for
all `d>0`, together with the finite étale maps relating different exponents.
AdicSpacesPartII §§R0.3 and R0.5 supply completed tensor products of Huber pairs and Banach modules with
their universal properties; its analytic/schematic chart comparisons are used with AlgebraicVectorBundles
§§L0A–L2B for bundles and finite-projective modules. Section 1.0c here constructs the
period-module/bundle/B-pair equivalence and Frobenius roofs on these carriers, with its global-lattice
hypotheses. CrystallineCohomology §CR.4.7 supplies higher-rank Dieudonné–Manin classification on
perfect-field isocrystals; §1.0b uses the supplied field filtration and adds the pure local-system comparison on perfect
uniform Banach bases, without assuming a slope filtration for affinoid families.

NoncommutativeAndEquivariantIwasawa §F.3 supplies continuous cochains for profinite groups with compact
coefficients that are inverse limits of finite modules, discrete torsion coefficients and finite-dimensional
E-representations. Its arithmeticContinuousCochains, arithmeticHochschildSerre and arithmeticLocalDuality
contracts include lattice independence, coefficient maps, evaluation cups, restriction/corestriction and the
normalized local invariant, and arithmeticHochschildSerre includes the derived comparison for every closed
normal subgroup with its coherent quotient action and compact coefficient limit. Section 0.6 uses their
finite-`O_E`/E specializations directly and constructs the finite-quotient descent compact finite descent. The period-coefficient acyclicity and Herr
comparisons remain the targets of §3.6.

NoncommutativeAndEquivariantIwasawa §F.6.1 supplies the cyclotomic norm field, its Galois and finite
extension equivalences, Cohen and field Robba rings, their annular restrictions and commuting Frobenius and
cyclotomic actions, integral étale unit/counit and reduction, exact tensor realization, overconvergence and
compatible radius models for every p-adic field K and finite coefficient extension E. Stage 2 supplies the saturated field slope filtration and
bounded descent of pure modules. Use its valuation-positive degree normalized by v_p(p)=1; the KPX degree
and slope here are their negatives, on the same submodules. Stage 3 supplies the embedded differential
lattice inside the localized realization, its unfiltered cyclotomic localizations, connection, φ, Γ,
arbitrary twists, tensor and dual. Section 5.6a uses that inclusion directly. Its specialization maps are
restrictions of the identity on the ambient realization, not comparisons between newly constructed objects.
Section F.6 also supplies the general period-boundary prefix reexported in §5.7: the continuous sections
and tensor-cochain sequences, quotient-period injection and boundary, `blochKatoHe`, `blochKatoExp`,
their image theorems and functorial laws. These are the same objects on §F.3's cochains. This prefix uses
only PadicPeriodRings and continuous cochains; neither Robba realization nor the differential lattice is
a prerequisite for it.

### From analytic roadmaps

ColemanPowerSeries §§1.45–1.49, “Trace and Frobenius scalars” through “The zeroth Frobenius coordinate is
psi”, is a direct prerequisite of §2.5. It supplies the integral zeroth Frobenius coordinate `ψ` on
`ℤ_p[[π]]`, its trace identity `pψ=φ⁻¹Tr` and
trace divisibility before reduction, with §1.49's comparison `c₀(F)=AbstractMeasure.psiSeries(F)`.
Its integral trace comparison in §1.48 consumes IntegralIwasawaTheory §7.1: the supplier chain is
IntegralIwasawaTheory →
ColemanPowerSeries → this roadmap. PadicMeasuresIwasawaAlgebras §2.2 identifies this `ψ` with the
measure operator and `ψ`-zero with support on units. Its §3a.1 supplies the universal character and
weight-space components for `ℤ_p^×`, including `{±1}×(1+4ℤ₂)`, through PadicFunctionalAnalysis §§5.1–5.3.
PadicFunctionalAnalysis §§4.3–4.4 and 4.7 supply the one-variable analytic stages, algebraic
distribution carrier and quantitative Amice bijection, including the stage norm comparisons. Its
§1.2 supplies quantitative open mapping for Banach modules; §§1.3–1.4 and 2.2–2.4 supply
finite-dimensional/finite Banach-module topologies, potentially
orthonormalizable models and countable-type strict splittings. The compact-unit character space for general
`K`, its scalar distribution/Mellin comparison and the exact tensor comparisons used in this roadmap are the
targets of §§2.7–2.8, rather than consequences of finite field coefficient extension alone.
PadicMeasuresIwasawaAlgebras §5.2 supplies exactness for compact Hausdorff inverse systems, with its
compactness hypotheses and without requiring every transition to be surjective.

RigidAnalyticGeometry §§1.1–1.4 supply affinoid algebras, finite modules, completed tensors and rational
charts; §§6.1–6.3 supply the admissible site, its sheaves, rigid spaces and properness tests. §8.1 supplies
relative analytification of schemes locally of finite type over an affinoid base, and AdicSpacesPartIII §R3.7
proper GAGA. Analytic blowups and flattening are not assumed from these contracts. The needed
finite-type Rees charts and their analytic gluing are specified in Layer 7.

AdicSpacesPartIII §§R3.2–R3.3 supply Kiehl's theorem, coherent sheaves with their affinoid equivalence and
their operations. Its §R3.4 supplies quasi-Stein exhaustions, dense restriction of coherent sections,
exactness of countable dense Banach inverse systems, and Theorems A–B. Use these on the relative
one-variable annular and disc exhaustions of §1.1a. The additional global finite-generation and
finite-presentation criterion there requires uniform bounds on an admissible cover.

## References

Page numbers refer to the printed pages of the linked versions, except KPX, KL-I, KL-II, Berger's preprints
and LLZ-2010, where they are the numbered manuscript pages. No numerical residue constant is inferred from a
reported claim.

- **NSW** — Jürgen Neukirch, Alexander Schmidt and Kay Wingberg, *Cohomology of Number Fields*, second
  edition, Chapter II §4, Theorem 2.4.1, p.111, for continuous Hochschild–Serre.
- **ST-Fourier** — Peter Schneider and Jeremy Teitelbaum, *p-adic Fourier theory*, Documenta Mathematica 6
  (2001), 447–481, [arXiv:math/0102012](https://arxiv.org/abs/math/0102012), §2, for locally ℚ_p-analytic
  compact abelian Fourier coordinates.
- **Liu** — Ruochuan Liu, *Cohomology and duality for (φ,Γ)-modules over the Robba ring*,
  [arXiv:0711.4346v2](https://arxiv.org/abs/0711.4346v2), especially Lemma 4.2, manuscript p.22 (the
  auxiliary pure extension used in the field ψ-finiteness induction).
- KPX — Kiran S. Kedlaya, Jonathan Pottharst and Liang Xiao, *Cohomology of arithmetic families of
  (φ,Γ)-modules*, [arXiv:1203.5718v3](https://arxiv.org/abs/1203.5718v3), 79 pages. This version fixes the
  target numbering used here, including Theorems 4.4.3–4.4.8 and §6.3.
- **KL-I** — Kiran S. Kedlaya and Ruochuan Liu, *Relative p-adic Hodge theory: Foundations*,
  [arXiv:1301.0792](https://arxiv.org/abs/1301.0792), the cleared manuscript with §§1.5, 3.2, 8.5–8.6 and
  9.5. The corrected ASW and free-cover arguments use KL-II Appendix A.
- **KL-II** — Kedlaya and Liu, *Relative p-adic Hodge theory, II: Imperfect period rings*,
  [arXiv:1602.06899](https://arxiv.org/abs/1602.06899), Appendix A, manuscript p.189.
- **KL-families** — Kedlaya and Liu, *On families of φ,Γ-modules*, Algebra & Number Theory 4 (2010),
  943–967, [publisher PDF](https://msp.org/ant/2010/4-7/ant-v4-n7-p06-s.pdf), especially §§3–5. The original
  relative realization is distinguished from a converse effectivity statement with smallness hypotheses.
- **Herr** — Laurent Herr, [Sur la cohomologie galoisienne des corps p-adiques](https://smf.emath.fr/system/files/2017-08/smf_bull_126_563-600.pdf), Bull. Soc. Math. France 126 (1998), 563–600, Introduction and Theorem 2.1.
- **Loeffler–Zerbes** — David Loeffler and Sarah Livia Zerbes, [Ultra-Kolyvagin systems and non-ordinary Selmer groups](https://arxiv.org/abs/2511.08793), §2.2, Propositions 2.3 and 2.5.

- **CC-1998** — Frédéric Cherbonnier and Pierre Colmez, *Représentations p-adiques surconvergentes*,
  Inventiones Mathematicae 133 (1998), 581–611, [author
  manuscript](https://webusers.imj-prg.fr/~pierre.colmez/CCinv.pdf), §§III.2–III.5, numbered manuscript
  pp.16–24.
- **CC-1999** — Cherbonnier and Colmez, *Théorie d'Iwasawa des représentations p-adiques d'un corps local*,
  Journal of the AMS 12 (1999), 241–268, [author
  manuscript](https://webusers.imj-prg.fr/~pierre.colmez/CCjams.pdf), §§II.1–II.3, manuscript pp.11–15.
- **Berger-intro** — Laurent Berger, *An introduction to the theory of p-adic representations*,
  [arXiv:math/0210184](https://arxiv.org/abs/math/0210184), for period and exponential conventions.
- **Berger-diffeq** — Laurent Berger, *Représentations p-adiques et équations différentielles*, Inventiones
  Mathematicae 148 (2002), 219–284, [arXiv:math/0102179](https://arxiv.org/abs/math/0102179), Theorem 3.6,
  Propositions 3.7 and 4.12, and Theorem 5.10.
- **Bloch–Kato** — Spencer Bloch and Kazuya Kato, *L-functions and Tamagawa numbers of motives*, The
  Grothendieck Festschrift I (1990), 333–400, Proposition 1.17 and Remark 1.18, pp.340–341, for the
  continuous period-sequence sections and boundary; Lemma 3.8.1, Corollary 3.8.4, Example 3.9 and Definition
  3.10, pp.355–359, for the de Rham image theorem and its boundary cases.
- **Berger-exp-2003** — Berger, *Bloch and Kato's exponential map: three explicit formulas*, Documenta
  Mathematica, Extra Volume Kato (2003), 99–129, [author
  manuscript](https://perso.ens-lyon.fr/laurent.berger/articles/article03.pdf), especially the exponential
  comparison and Appendix A, Theorem A.3, manuscript pp.26–27.
- **Berger-Wach-2004** — Berger, *Limites de représentations cristallines*, Compositio Mathematica 140
  (2004), 1473–1498, [author manuscript](https://perso.ens-lyon.fr/laurent.berger/articles/article06.pdf),
  Exemple I.3.3, Remarque I.3.1, Propositions II.1.1, II.2.1, II.3.1, III.2.1 and III.2.2 and
  §III.4. Read with the author's
  [errata](https://perso.ens-lyon.fr/laurent.berger/articles/errata.pdf): the rational Wach module becomes
  étale after the correct B_F scalar extension, not an incorrect overconvergent one.
- **Wach-1996** — Nathalie Wach, *Représentations p-adiques potentiellement cristallines*, Bulletin
  de la Société Mathématique de France 124 (1996), no. 3, 375–400,
  [Numdam](https://www.numdam.org/item/BSMF_1996__124_3_375_0/), Théorème, p.380, with Remarque a),
  p.381.
- **LLZ-2010** — Antonio Lei, David Loeffler and Sarah Livia Zerbes, *Wach modules and Iwasawa theory for
  modular forms*, Asian Journal of Mathematics 14 (2010), 475–528, [institutional
  manuscript](https://wrap.warwick.ac.uk/id/eprint/38052/1/WRAP_Loeffler_modularforms.pdf), Theorem 3.5 and
  Lemma 3.15. The paper assumes p odd.
- **LLZ-2011** — Lei, Loeffler and Zerbes, *Coleman maps and the p-adic regulator*, Algebra & Number Theory
  5 (2011), 1095–1131, [publisher PDF](https://msp.org/ant/2011/5-8/ant-v5-n8-p06-s.pdf), §§2C–3A,
  especially pp.1114–1116. The paper assumes p odd.
- **Pottharst** — Jonathan Pottharst, *Analytic families of finite-slope Selmer groups*, Algebra & Number
  Theory 7 (2013), 1571–1612, [publisher PDF](https://msp.org/ant/2013/7-7/ant-v7-n7-p02-p.pdf), Theorem 2.8
  and Lemma 2.9, pp.1598–1599.
- **Liu-triangulation** — Ruochuan Liu, *Triangulation of refined families*,
  [arXiv:1202.2188v3](https://arxiv.org/abs/1202.2188v3), for the global triangulation context; the exact
  general flattening and specialization targets here use KPX §6.3.
- **FF** — Laurent Fargues and Jean-Marc Fontaine, *Courbes et fibrés vectoriels en théorie de Hodge
  p-adique*, Astérisque 406 (2018), Theorem 11.5.1, pp.383–384.
- BHS — Christophe Breuil, Eugen Hellmann and Benjamin Schraen, *A local model for the trianguline variety
  and applications*, Publications Mathématiques de l'IHÉS 130 (2019), 299–412, [publisher/Numdam
  PDF](https://numdam.org/item/10.1007/s10240-019-00111-y.pdf), §3.3, pp.342–346.
- **Ding** — Yiwen Ding, *p-adic Hodge parameters in the crystabelline representations of GL_n*,
  Publications Mathématiques de l'IHÉS (2025), [publisher
  PDF](https://pmihes.centre-mersenne.org/item/10.1007/s10240-025-00156-2.pdf), §2.1, pp.9–10 of the article
  PDF, for coefficient-valued weights and rank-one conventions.
- **Colmez-GL2** — Pierre Colmez, *Représentations de GL₂(ℚ_p) et (φ,Γ)-modules*, Astérisque 330 (2010),
  281–509, [Numdam PDF](https://www.numdam.org/article/AST_2010__330__281_0.pdf), Propositions VI.4.13 and
  VI.4.15, Remark VI.4.14 and Lemma VI.4.16, pp.435–437; §VIII.2, pp.502–503.
- DLB — Gabriel Dospinescu and Arthur-César Le Bras, *Revêtements du demi-plan de Drinfeld et correspondance
  de Langlands p-adique*, Annals of Mathematics 186 (2017), 321–411, [publisher
  PDF](https://annals.math.princeton.edu/wp-content/uploads/annals-v186-n2-p01-p.pdf), Theorem 1.9, p.333,
  Theorem 8.3, pp.368–369, and §12.1, p.398.
