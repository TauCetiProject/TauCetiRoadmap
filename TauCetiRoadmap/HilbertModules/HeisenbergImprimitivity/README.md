# Roadmap: Heisenberg imprimitivity for phase-space lattices

**Summary.** On L²(M), for a locally compact abelian group M, a translation and a multiplication
by a character commute only up to a scalar. Combining them gives, for each point x=(m,χ) of the
phase space `G=M×M̂`, a unitary π_x with `(π_x ξ)(t)=χ(t)ξ(t+m)`. These satisfy
`π_xπ_y=β(x,y)π_(x+y)` for the Heisenberg cocycle `β((m,χ),(n,ψ))=ψ(m)`, and π_d commutes with π_e
exactly when the commutator character `σ(d,e)=β(d,e)conj(β(e,d))` equals 1. This roadmap proves
Rieffel's imprimitivity theorem for lattices in phase space, which turns this relation into a
Morita equivalence between two twisted group C*-algebras.

Throughout, M is a locally compact abelian group of finite type, `M=ℝ^k×ℤ^p×𝕋^q×F` with k,p,q≥0
and F finite abelian. A lattice D in G is a discrete subgroup with compact quotient, and its
covolume c_D is the volume of a fundamental domain. Its symplectic annihilator `E=D^⊥`, the points
e with σ(d,e)=1 for every d in D, is again a lattice, and `c_D c_E=1`. The algebra `B=C*(D,β)` is
the universal C*-algebra of unitaries V_x, x∈D, with `V_xV_y=β(x,y)V_(x+y)`; `A=C*(E,conj β)` is
built in the same way from E and the conjugate cocycle. Between them sits the Schwartz–Bruhat
space S(M): the smooth functions which, with all their derivatives in the real and torus
variables, decay faster than every polynomial in the real and integer coordinates. B acts on it
on the left through the π_d, A on the right through the adjoints `π_e^*`, e∈E, and there
are two inner products, `⟨ξ,η⟩_A(e)=⟨ξ,π_eη⟩` with values in A and `_B⟨ξ,η⟩(d)=c_D⟨π_dη,ξ⟩`
with values in B. Inner products on L²(M) are linear in the second variable, unlike Rieffel's.

The analytic input is Poisson summation for a lattice: for F in S(G), both sums converge
absolutely and `Σ_(d∈D) F(d) = c_D⁻¹ Σ_(e∈D^⊥) (F_s F)(e)`, where `(F_s F)(e)=∫_G F(x)σ(x,e)dx`.
Applied to matrix coefficients, it gives the fundamental identity: for ξ, η, ζ in S(M),
`Σ_(d∈D) ⟨π_dη,ξ⟩ π_dζ = c_D⁻¹ Σ_(e∈D^⊥) ⟨η,π_eζ⟩ π_e^*ξ`, absolutely convergent in S(M).
Multiplied by c_D, it says the two inner products are compatible: `_B⟨ξ,η⟩ζ=ξ⟨η,ζ⟩_A`.

The main theorem is the imprimitivity theorem. Both inner products are positive and full: the
closed span of the values of each is the whole algebra. Completing S(M) gives a Hilbert module 𝓔,
which is a B–A imprimitivity bimodule: it carries compatible full inner products valued in B and
in A. Its left action is a *-isomorphism `B≅K_A(𝓔)` onto the compact operators of the A-module 𝓔,
so A and B are strongly Morita equivalent. An arbitrary closed subgroup D in place of a lattice is
left to a second part of the roadmap.

Because D and E are lattices, 𝓔 has finite frames with smooth windows: there are ξ_1,…,ξ_n in
S(M) with `ξ=Σ_j ξ_j⟨ξ_j,ξ⟩_A` for every ξ in 𝓔. A single window is not asserted. The proof rests on spectral invariance: a rapidly decreasing
element of the twisted group C*-algebra of a lattice that is invertible there has a rapidly
decreasing inverse. On M=ℝ^k, every lattice L in `ℝ^k×ℝ^k` carries finitely many Schwartz windows
g_1,…,g_n with `Σ_j Σ_(x∈L) |⟨π_x g_j, f⟩|² = ‖f‖₂²` for every Schwartz function f.

The trace formula measures the size of 𝓔. A frame identifies 𝓔 with pAⁿ for a projection p in
the n×n matrices over A, and the dimension of 𝓔 over A is the trace of p. It equals
`Σ_j‖ξ_j‖₂²`, whatever the frame, and this number is c_E=1/c_D. For example, at k=1 and
L=(1/2)ℤ×ℤ, a smooth g supported in [0,1] with `Σ_n|g(t+n/2)|²=1` is a frame on its own, and
‖g‖₂²=1/2 is the covolume of L. The Euclidean fundamental identity, frame existence and trace
formula are also stated in Lean, on Mathlib's `SchwartzMap` and `IsZLattice`.

The roadmap is a child of HilbertModules, whose completion, frame criterion and imprimitivity
bimodules it applies. OperatorAlgebraDynamics provides the Schrödinger family and the twisted
group C*-algebras `C*(G,ω)`, of which A and B are instances at lattices. The Euclidean Poisson
formula is Tau Ceti's `SchwartzMap.tsum_eq_tsum_dual_fourier`, specified by the ThetaSeries
roadmap, in symplectic coordinates. The last layer compares the case M=ℝ with the Schwartz
module over the smooth noncommutative two-torus of NoncommutativeGeometry.

The six layers follow this account, from phase space and Poisson summation through the
imprimitivity theorem to frames and traces, and end with explicit families; the next section
describes each.

## How to read the build

Layer 1 fixes phase space, takes the Schrödinger family from OperatorAlgebraDynamics and works
out its cocycle calculus, annihilators and the lattice geometry with covolumes. Layer 2 builds
S(M), proves Poisson summation for finite-type M (the Euclidean lattice formula being Tau Ceti's
`SchwartzMap.tsum_eq_tsum_dual_fourier` in symplectic coordinates) and the fundamental
identity, with the Euclidean fundamental identity on native carriers. Layer 3 takes the twisted
group C*-algebras of OperatorAlgebraDynamics at the lattices of phase space, constructs the two
actions and pairings on S(M), and proves positivity.
Layer 4 completes S(M), proves fullness and Rieffel's imprimitivity theorem for lattices. Layer 5
proves spectral invariance of the rapid twisted algebras, smooth finite frames, the trace formula
and transport under changes of coordinates. Layer 6 computes the standard families and the two-torus
dictionary. HilbertModules H5 cites the θ≠0 Schwartz imprimitivity model of that dictionary as
HeisenbergImprimitivity H6; under this roadmap's numbering it is §6.3.

## Conventions

- `e(r)=exp(2πir)`. Inner products on L²(M) are linear in the **second** variable: `⟨ξ,η⟩=∫
  conj(ξ(t)) η(t) dt`. Rieffel uses the opposite convention (rieffel88 line 385, proof of Lemma 2.3,
  p. 266); every formula from that source is converted.
- A character χ∈M̂ pairs with M by `χ(t)`. On the coordinates: `ℝ^k` with Lebesgue measure and
  `ℝ^k≅ℝ̂^k`, `s↦(t↦e(s⬝t))`; `ℤ^p` with counting measure and dual `𝕋^p`; `𝕋^q` with probability
  Haar measure and dual `ℤ^q`; F with counting measure and `F̂` with normalised counting measure
  (mass `1/|F|` per point). These are dual measures, and the phase measure on `G=M×M̂` is their
  product; it does not depend on the choice of Haar measure on M (rieffel88 line 526, p. 270).
- Schrödinger operators, the Heisenberg cocycle and its commutator character:

  ```
  (π_(m,χ) ξ)(t) = χ(t) ξ(t+m)
  β((m,χ),(n,ψ)) = ψ(m)
  σ(x,y)         = β(x,y) conj(β(y,x))
  ```

  so `π_xπ_y=β(x,y)π_(x+y)` and `π_xπ_y=σ(x,y)π_yπ_x`; π and β are OperatorAlgebraDynamics
  D1.CentralTwists' Schrödinger family `Π` and bicharacter ω in this roadmap's notation (§1.1).
- A **lattice** in G is a discrete subgroup with compact quotient. For a lattice L, `c_L` is the
  total mass of G/L for the quotient of the phase measure by counting measure on L, the volume of
  a fundamental domain.
- Twisted convolution on a discrete abelian group L with a normalised 2-cocycle c (`c(0,x)=c(x,0)=1`,
  `|c|=1`):

  ```
  (f *_c g)(x) = Σ_y f(y) g(x−y) c(y,x−y)
  f^*(x)       = conj(c(−x,x)) conj(f(−x))
  ```

  so the point masses satisfy `δ_xδ_y=c(x,y)δ_(x+y)` and `δ_x^*=conj(c(−x,x))δ_(−x)`; the
  finitely supported algebra is Tau Ceti's twisted monoid algebra of `Multiplicative L` (§3.1).
- Right Hilbert modules over A are Mathlib `CStarModule Aᵐᵒᵖ` instances with the
  opposite-valued inner product, as in HilbertModules H1; the left B-valued pairing is linear in
  its first variable.

## Layer 1: Phase space, the Schrödinger family and lattice geometry

### 1.1 The Schrödinger family and the Heisenberg cocycle

For a locally compact Hausdorff abelian group M with Haar measure and `x=(m,χ)∈G`, the unitary
`π_x` on L²(M) of the convention above is the Schrödinger family of OperatorAlgebraDynamics
D1.CentralTwists in this roadmap's notation (its `Π_(m,χ)`, whose bicharacter ω is β), consumed
with its strong continuity, `π_xπ_y=β(x,y)π_(x+y)`, `π_0=1` and `π_x^*=conj(β(x,−x))π_(−x)`.
Define β and σ as above. Prove that β is a continuous bicharacter (hence a normalised 2-cocycle),
and that σ is a continuous alternating
bicharacter (`σ(x,x)=1`, `σ(y,x)=conj σ(x,y)`) which is nondegenerate: `σ(x,·)≡1` forces x=0
(rieffel88 line 337, the definition of `D^⊥` on p. 265). Hence π_d and π_e commute exactly when
`σ(d,e)=1`. No square root of a character and no factor 1/2 is used, so 2-torsion in M is allowed.
On `M=ℝ^k`, with `x=(m,s)` and `y=(n,u)`, these are `schrodinger`, `schrodingerAdjoint` and
`symplecticChar`: `σ(x,y)=e(u⬝m−s⬝n)`, and `schrodingerAdjoint x` is the adjoint of
`schrodinger x`.
*Needs:* OperatorAlgebraDynamics D1.CentralTwists; Mathlib Haar measure, `PontryaginDual`, `Lp`,
and `ContinuousMonoidHom.instContinuousEval` (joint continuity of evaluation `M̂×M→𝕋` for locally
compact M, through `LocallyCompactPair`) for the continuity of β and σ on G×G.

- `schrodinger x` preserves `L²(ℝ^k)` norms, and `l2Inner (schrodinger x ξ) η = l2Inner ξ
  (schrodingerAdjoint x η)` for square-integrable ξ, η.
- For finite-type M, π_x preserves S(M) (Layer 2) and acts continuously on it.

**Checks.**

- On M=ℝ, x=(1,0), y=(0,1/2): `π_xπ_yξ(t)=e((t+1)/2)ξ(t+1)=−π_(x+y)ξ(t)` and `π_yπ_x=π_(x+y)`, so
  β(x,y)=−1, β(y,x)=1, σ(x,y)=−1. With y=(0,1/4) the same computation gives β(x,y)=e(1/4)=i; the
  translation convention `χ(t)ξ(t−m)` would give `e(−1/4)=−i` there, so the two conventions are
  told apart.
- Adjoint: `π_x^*ξ(t)=conj(χ(t−m))ξ(t−m)`; at x=(1,1/4) on ℝ this is `e(−(t−1)/4)ξ(t−1)=i·e(−t/4)ξ(t−1)`,
  and `β(x,−x)=e(−1/4)=−i`, so `conj(β(x,−x))π_(−x)ξ(t)=i·e(−t/4)ξ(t−1)` agrees. Dropping the
  conjugation would give `−i·e(−t/4)ξ(t−1)`.
- On finite M=ℤ/2 with χ₀ trivial and χ₁ nontrivial: `σ((1,χ₀),(0,χ₁))=χ₁(1)·conj(χ₀(0))=−1`, so
  σ is nontrivial although M has 2-torsion; no half-cocycle `β^(1/2)` is formed.

### 1.2 Symplectic annihilators

For a closed subgroup L of G define `L^⊥={x∈G : σ(l,x)=1 for all l∈L}`; on `ℝ^k×ℝ^k` this is
`symplecticAnnihilator`. Prove that L^⊥ is a closed subgroup, that L↦L^⊥ reverses inclusions,
`(L₁+L₂)^⊥=L₁^⊥∩L₂^⊥`, and `L^⊥⊥=L` for closed L (the double-annihilator theorem of Pontryagin
duality, hewitt-ross79 Theorem 24.10, read through the isomorphism `G≅Ĝ`, `x↦σ(·,x)`;
rieffel88 line 916, p. 280, uses it without proof); that every character of L is
`l↦σ(l,x)` for some x∈G, with kernel of x↦σ(·,x)|_L exactly L^⊥, so `G/L^⊥≅L̂` as topological groups
(rieffel88 lines 330–337, pp. 264–265); and that L is discrete iff G/L^⊥ is compact.
*Needs:* 1.1; Mathlib `PontryaginDual`; the explicit duals of the coordinate factors.

**Checks.**

- M=ℝ, `D=aℤ×bℤ` (a,b>0): σ((ja,lb),(n,u))=e(uja−lbn)=1 for all j,l iff ua∈ℤ and bn∈ℤ, so
  `D^⊥=(1/b)ℤ×(1/a)ℤ`. Swapping the roles of the two factors would give `(1/a)ℤ×(1/b)ℤ`, which is
  wrong when a≠b.
- `{0}^⊥=G` and `G^⊥={0}` (nondegeneracy). For M=ℝ and `L=ℝ×{0}`, `σ((m,0),(n,u))=e(um)=1` for
  all m forces u=0, so `L^⊥=L`: a closed subgroup equal to its annihilator, which is neither
  discrete nor cocompact.
- M=ℤ/2, `D=F×{1}`: `D^⊥={(n,ψ): ψ(m)=1 for all m}=F×{1}=D`, a maximal isotropic subgroup.

### 1.3 Lattices and covolumes

Construct the quotient measure on G/L for discrete L by the Weil formula with counting measure on L,
and define `c_L` for a lattice. Prove `0<c_L<∞`, that c_L is the measure of any Borel fundamental
domain, that L^⊥ is a lattice when L is (rieffel88 line 744, Lemma 3.1, p. 276), and `c_L·c_(L^⊥)=1`
(rieffel88 line 810, p. 277). For finite-type G prove that a discrete subgroup is finitely generated
abelian with finite torsion and has polynomial growth in the norm of its real and integer
coordinates. On `ℝ^k×ℝ^k`, `c_L=ZLattice.covolume L`, and `σ(d,e)=e(⟨d,Je⟩)` with `J=[[0,I],[−I,0]]`, so
`L^⊥={e : Je∈L^∨}=J⁻¹L^∨` for the Euclidean dual lattice `L^∨` (Tau Ceti `ZLattice.dual`,
ThetaSeries 2A, in the Euclidean coordinates of §2.3); hence `L^⊥` is a lattice and
`c_(L^⊥)=covol(J⁻¹L^∨)=|det J|⁻¹ covol(L^∨)=covol(L)⁻¹` by
`ZLattice.covolume_comap_continuousLinearEquiv` and `ZLattice.covolume_dual` (ThetaSeries 1D and
2C), since `det J=1`. For `L=Pℤ^(2k)`, `L^∨=P^(−T)ℤ^(2k)`, `L^⊥=J⁻¹P^(−T)ℤ^(2k)` and `c_L=|det P|`.
*Needs:* 1.2; Mathlib `ZLattice.covolume`, `ZLattice.covolume_eq_det`,
`ZSpan.isAddFundamentalDomain`; Tau Ceti `ZLattice.dual`,
`ZLattice.dual_comap_continuousLinearEquiv`, `ZLattice.covolume_comap_continuousLinearEquiv`,
`ZLattice.covolume_dual` (ThetaSeries 1D, 2A, 2C) on `ℝ^k×ℝ^k`; the structure theorem for
finitely generated abelian groups.

**Checks.**

- `D=aℤ×bℤ` in ℝ×ℝ: c_D=ab and c_(D^⊥)=(1/b)(1/a), product 1.
- Finite M=F: G has total mass `|F|·1=|F|`, so `c_D=|F|/|D|`; since σ is nondegenerate,
  `|D||D^⊥|=|F|²`, and `c_D c_(D^⊥)=|F|²/(|D||D^⊥|)=1`. With mass 1 per point on F̂ instead, the
  product would be `|F|²`, which fails at F=ℤ/2.
- k=1, `P=[[2,1],[0,1]]`: `σ(x,y)=e(xᵀJy)`, and `L^⊥={y : PᵀJy∈ℤ²}=J⁻¹P^(−T)ℤ²` has covolume
  `|det P|⁻¹=1/2`, while `c_L=|det P|=2`. Using `Jᵀ` in place of J gives the same lattice (L^⊥ is
  symmetric under y↦−y), so this Check pins the factor `P^(−T)` rather than the sign of J.

### Examples

M=ℤ^p with `D=ℤ^p×{1}` gives `D^⊥=D`, c_D=1. M=𝕋^q with `D={0}×ℤ^q` gives `D^⊥=D`, c_D=1. For
M=ℤ/N and any subgroup D of `ℤ/N×ℤ/N`, `c_D=N/|D|`.

### Dependencies

OperatorAlgebraDynamics D1.CentralTwists; Mathlib Haar measure, `PontryaginDual`,
`ContinuousMonoidHom.instContinuousEval` (`Mathlib/Topology/Algebra/Group/CompactOpen.lean`),
`ZLattice.covolume`; Tau Ceti `ZLattice.dual`, `ZLattice.dual_comap_continuousLinearEquiv`,
`ZLattice.covolume_comap_continuousLinearEquiv`, `ZLattice.covolume_dual`.

## Layer 2: Schwartz–Bruhat spaces and Poisson summation

### 2.1 The Schwartz–Bruhat space

Define S(M) for `M=ℝ^k×ℤ^p×𝕋^q×F` as the smooth functions which, with all derivatives in the
real and torus variables, decay faster than every polynomial in the real and integer coordinates
(rieffel88 lines 369–374, p. 265), with its seminorms, as a complete locally convex space. Prove the
equivalent Fourier-coordinate description: families `a_(z,n,f)` of `SchwartzMap` elements on
`ℝ^k`, indexed by `z∈ℤ^p`, `n∈ℤ^q`, `f∈F`, with every Euclidean seminorm rapidly decreasing jointly
in (z,n), synthesised by `ξ(x,z,t,f)=Σ_n a_(z,n,f)(x)e(n⬝t)`, the series converging absolutely
and locally uniformly with all derivatives. Identify S(ℝ^k) with `SchwartzMap`, S(ℤ^p) with
rapid sequences, S(𝕋^q) with smooth functions, S(F) with all functions, and S of a product with
the completed projective tensor product.
*Needs:* Mathlib `SchwartzMap`, `SchwartzMap.seminorm`, `mFourier`, `fourierCoeff`.

- S(M) is stable under translation, multiplication by characters, complex conjugation and
  pointwise products, and is dense in L¹(M) and L²(M) with continuous inclusions.
- The Fourier transform `ξ̂(χ)=∫ξ(t)χ(t)dt` is a topological isomorphism S(M)≅S(M̂), inverse to
  the transform with conj χ for the dual measures.

**Checks.**

- M=𝕋 (k=p=0, q=1): S(𝕋) is all smooth functions; `t↦exp(cos 2πt)` belongs, and
  `1_[0,1/2)` does not (its Fourier coefficients decay like 1/n).
- M=ℤ: `n↦2^(−|n|)` belongs, `n↦1/(1+n²)` does not (weight `|n|³` is unbounded against it).
- Finite M=F: S(F)=ℂ^F, and the Fourier transform with normalised counting on F̂ is inverse to
  the unnormalised one; with counting measure on both sides the composite would be |F|·id.

### 2.2 Matrix coefficients and restriction to subgroups

Prove that for ξ,η∈S(M) the matrix coefficient `x↦⟨ξ,π_xη⟩` lies in S(G) (rieffel88 line 381, Lemma
2.3, p. 266), that the restriction of any F∈S(G) to a discrete subgroup L is absolutely summable and
rapidly decreasing in the word length of L (rieffel88 line 395, p. 266, before Corollary 2.4), and
that for a rapidly decreasing φ on a discrete subgroup L, `Σ_l φ(l)π_lξ` converges in S(M)
(rieffel88 line 408, Lemma 2.6, p. 266).
*Needs:* 2.1; 1.3 polynomial growth.

**Checks.**

- M=ℝ, `ξ=η=g` the Gaussian `g(t)=2^(1/4)e^(−πt²)`: `|⟨g,π_(m,s)g⟩|=e^(−π(m²+s²)/2)`, a Schwartz
  function on ℝ², with value 1 at the origin (‖g‖₂=1).
- Restriction to `D=ℤ×ℤ` of that coefficient is summable with sum
  `(Σ_n e^(−πn²/2))²`, finite.
- For `ξ=1_[0,1)` (not Schwartz) the coefficient `⟨ξ,π_(0,s)ξ⟩` decays only like `1/|s|`, so the
  Schwartz hypothesis is not decorative.

### 2.3 Orthogonality, Poisson summation and the fundamental identity

Prove the orthogonality relation: for ξ,η,ζ,ω∈S(M),

```
∫_G ⟨π_xη,ξ⟩ ⟨ω,π_xζ⟩ dx = ⟨ω,ξ⟩ ⟨η,ζ⟩
```

(rieffel88 line 552, Lemma 2.10, p. 270, converted to our inner-product convention: formal dimension
one for the dual measures). Prove Poisson summation for a lattice D: for F∈S(G), both sums converge
absolutely and

```
Σ_(d∈D) F(d) = c_D⁻¹ Σ_(e∈D^⊥) (F_s F)(e),   (F_s F)(e) = ∫_G F(x) σ(x,e) dx
```

(rieffel88 lines 541–546, the Poisson formula on p. 270), by periodising over G/D, computing Fourier
coefficients on the compact group G/D with dual `D^⊥` (1.2), and Fourier inversion on G/D; the
periodisation route is for the factors `ℤ^p`, `𝕋^q`, F and the mixed lattices they admit. For
`M=ℝ^k` the formula is Tau Ceti's `SchwartzMap.tsum_eq_tsum_dual_fourier` (ThetaSeries 1A) in
symplectic coordinates. Prove the transport: on the phase
space `EuclideanPhase k = ℝ^k×ℝ^k` with Lebesgue measure and `J=[[0,I],[−I,0]]`, `σ(x,e)=e(⟨x,Je⟩)`,
so the symplectic transform `(F_sF)(e)=∫F(x)σ(x,e)dx` equals `(𝓕F)(−Je)` for Mathlib's transform
`𝓕F(w)=∫F(x)e(−⟨x,w⟩)dx` on `EuclideanSpace ℝ (Fin (2k))`, carried to the product
`(Fin k → ℝ)×(Fin k → ℝ)` (a sup-norm space, not an inner product space) by the continuous linear
equivalence that is the identity on coordinates, which preserves Lebesgue measure; equivalently
`F_sF=𝓕(F∘(−J))` by `ContinuousLinearEquiv.fourier_comp` (ThetaSeries 1C), `|det J|=1`. For a
lattice L, `L^⊥=J⁻¹L^∨` is a lattice with
`ZLattice.covolume L^⊥=(ZLattice.covolume L)⁻¹` (1.3, from ThetaSeries 1D, 2A, 2C). Hence, for L
with `IsZLattice ℝ L` and F a Schwartz function on `ℝ^k×ℝ^k`, both `Σ_(d∈L)F(d)` and
`Σ_(e∈L^⊥)(F_sF)(e)` converge absolutely and
`Σ_(d∈L)F(d) = (ZLattice.covolume L)⁻¹ Σ_(e∈L^⊥) (F_sF)(e)`: this is
`SchwartzMap.tsum_eq_tsum_dual_fourier` with `ZLattice.summable_poisson_left` and
`ZLattice.summable_poisson_right` (ThetaSeries 1A and 1E) at `v=0` after the reindexing `e↦−Je`
of `L^⊥` onto `L^∨` (`L^∨=−L^∨`); at `v=0` the dual-side phase is 1, so no evenness of F is
needed. The formula is consumed, not restated. Prove the four-vector identity: for
`F(x)=⟨π_xη,ξ⟩⟨ω,π_xζ⟩`, `(F_sF)(e)=⟨η,π_eζ⟩⟨ω,π_e^*ξ⟩`
(from the orthogonality relation, as in rieffel88 line 574, proof of Proposition 2.11, p. 271), and
hence the fundamental identity, first weakly and then as an absolutely convergent identity in S(M):

```
Σ_(d∈D) ⟨π_dη,ξ⟩ π_dζ = c_D⁻¹ Σ_(e∈D^⊥) ⟨η,π_eζ⟩ π_e^*ξ
```

(rieffel88 lines 570–589, Proposition 2.11, pp. 271–272).
*Needs:* 2.1, 2.2, 1.2, 1.3; Tau Ceti `SchwartzMap.tsum_eq_tsum_dual_fourier`,
`ZLattice.summable_poisson_left`, `ZLattice.summable_poisson_right`,
`ContinuousLinearEquiv.fourier_comp`, `ZLattice.dual`, `ZLattice.dual_dual`,
`ZLattice.dual_comap_continuousLinearEquiv`, `ZLattice.covolume_comap_continuousLinearEquiv`,
`ZLattice.covolume_dual` (ThetaSeries 1A, 1C, 1D, 1E, 2A, 2C) for the Euclidean factor; Mathlib
`fourierCoeff`, `hasSum_fourier_series_L2` and `SchwartzMap.integral_sesq_fourier_eq` for the
coordinate factors, `SchwartzMap.fourierTransformCLM`, `ZLattice.covolume` and `IsZLattice` for
the transport.

**Checks.**

- M=ℝ, D=ℤ×ℤ (D^⊥=D, c_D=1), F the Gaussian coefficient of 2.2 squared in modulus,
  `F(m,s)=e^(−π(m²+s²))`: `F_sF=F`, both sides equal `(Σ_n e^(−πn²))²`.
- Finite M=ℤ/2, D=G: `c_D=1/2`, D^⊥={0}, and Poisson reads `Σ_(x∈G)F(x)=2·F_sF(0)=2·(1/2)Σ_xF(x)`
  (the phase measure gives each point mass 1/2). Omitting `c_D⁻¹` would be off by 2.
- Four-vector identity at x-integration on M=ℝ: with `ω=δ_t` formally, both sides reduce to
  `∫ e(um) conj η(r+m) ξ(r) ζ(r+m+n) dm` at r=t−n for e=(n,u); a `+u` versus `−u` error in σ
  replaces e(um) by e(−um) and fails for asymmetric η.
- Transport at k=1, `L=ℤ×2ℤ`: `L^∨=ℤ×(1/2)ℤ`, `J⁻¹L^∨=(1/2)ℤ×ℤ=L^⊥` (the annihilator of 1.2),
  `ZLattice.covolume L=2` and `ZLattice.covolume L^⊥=1/2`; for the Gaussian
  `F(m,s)=e^(−π(m²+s²))` with `F_sF=F`, the left side is `θ(1)θ(4)` and the right side
  `(1/2)θ(1/4)θ(1)` with `θ(a)=Σ_n e^(−πan²)`; they agree by the Jacobi identity
  `θ(1/4)=2θ(4)`.
- The sign in `F_sF(e)=𝓕F(−Je)`: k=1, `F(m,s)=e^(−π(m²+s²))e(m)`, so
  `𝓕F(w₁,w₂)=e^(−π((w₁−1)²+w₂²))` and `F_sF(n,u)=𝓕F(−u,n)=e^(−π((u+1)²+n²))`; at e=(0,1) this
  is `e^(−4π)`, while `𝓕F(Je)=𝓕F(u,−n)` would give 1 there.
- k=0: phase space is a point, the only lattice is {0} with covolume 1, `L^⊥={0}`, and both sides
  of the Poisson formula are F(0).

### 2.4 The Euclidean phase space

On `M=ℝ^k`, with phase space `EuclideanPhase k = ℝ^k×ℝ^k` and Lebesgue measure, state the
fundamental identity of 2.3 on native carriers, `L^⊥` being `symplecticAnnihilator L` and `c_L`
being `ZLattice.covolume L`:

- `fundamental_identity`: for L with `IsZLattice ℝ L` and Schwartz ξ,η,ζ on ℝ^k, pointwise in t,
  `Σ_(d∈L) l2Inner(π_dη,ξ)(π_dζ)(t) = covol(L)⁻¹ Σ_(e∈L^⊥) l2Inner(η,π_eζ)(π_e^*ξ)(t)`, both sums
  absolutely convergent.

This is the M=ℝ^k case of 2.3: the Euclidean Poisson formula, in the form transported there,
applied to the Schwartz function `x↦⟨π_xη,ξ⟩(π_xζ)(t)` on phase space, whose symplectic transform
is `e↦⟨η,π_eζ⟩(π_e^*ξ)(t)` by the four-vector identity of 2.3, which is this roadmap's own.
*Needs:* 2.3 for M=ℝ^k; Mathlib `SchwartzMap`, `ZLattice.covolume`, `IsZLattice`.

**Checks.**

- k=0: phase space is a point, `L={0}` with covolume 1 and `L^⊥={0}`, Schwartz functions on
  `Fin 0 → ℝ` are constants and the integral over the one-point space has total mass 1, so both
  sides equal `conj(η)·ξ·ζ`; a convention giving the lattice `{0}` covolume 0 would make the right
  side 0 (inverse of zero) and the identity false for nonzero constants.
- Fundamental identity paired with ξ, for ξ=η=ζ=g the Gaussian of 2.2 and `L=ℤ×2ℤ`, using
  `⟨g,π_(m,s)g⟩=e^(−π(m²+s²)/2)e(−sm/2)`: the left side is `Σ_(d∈L)|⟨g,π_dg⟩|²=θ(1)θ(4)` and the
  right side `(1/2)Σ_(e∈L^⊥)⟨g,π_eg⟩⟨π_eg,g⟩=(1/2)θ(1/4)θ(1)`, equal. With `schrodinger` in place
  of `schrodingerAdjoint`, the right side becomes `(1/2)Σ_(n∈ℤ/2,u∈ℤ)e^(−π(n²+u²))(−1)^(2nu)`,
  strictly smaller, since the terms with n∈ℤ+1/2 and u odd change sign.

### Examples

For `M=ℝ^k` and `D=Aℤ^k×Bℤ^k` (A,B invertible), `D^⊥=B^(−T)ℤ^k×A^(−T)ℤ^k` and the Poisson
formula is the product of two classical ones with factor `|det A det B|⁻¹`.

### Dependencies

Layer 1; Tau Ceti `SchwartzMap.tsum_eq_tsum_dual_fourier`, `ZLattice.summable_poisson_left`,
`ZLattice.summable_poisson_right`, `ContinuousLinearEquiv.fourier_comp`, `ZLattice.dual`,
`ZLattice.dual_dual`, `ZLattice.dual_comap_continuousLinearEquiv`,
`ZLattice.covolume_comap_continuousLinearEquiv`, `ZLattice.covolume_dual` (ThetaSeries Layer 1,
2A, 2C); Mathlib `SchwartzMap`, `SchwartzMap.fourierTransformCLM`,
`SchwartzMap.integral_sesq_fourier_eq`, `SchwartzMap.dense_hasCompactSupport`, `fourierCoeff`,
`mFourier`, `IsZLattice`, `ZLattice.covolume`.

## Layer 3: Twisted group C*-algebras and the two pairings

### 3.1 Twisted group C*-algebras of phase-space lattices

For a discrete abelian group L and a normalised circle-valued 2-cocycle c, the twisted group
C*-algebra `C*(L,c)`, its reduced form `C*_r(L,c)` and its ℓ¹ algebra `ℓ¹(L,c)` are
OperatorAlgebraDynamics' `C*(G,ω)`, `C*_r(G,ω)` and `L¹(G,A,α,ω)` at G=L with counting Haar
measure, A=ℂ, trivial action and ω=c (D1.CentralTwists, D2.CentralTwists); they are consumed,
not rebuilt. The notation here matches that roadmap as follows. The twisted convolution and
involution of the Conventions are its convolution and star with modular factor 1, because
`c(x,−x)=c(−x,x)` (`TauCeti.IsFactorSet.apply_inv_eq_inv_apply`, the cocycle identity at
(x,−x,x)); by its comparison the finitely supported algebra is
`TauCeti.twistedMonoidAlgebra ℂ (Multiplicative L) c`, c read in `ℂˣ` being a factor set
`TauCeti.IsFactorSet`, with δ_x the unitary basis element `TauCeti.TwistedMonoidAlgebra.of` at x
and `TauCeti.TwistedMonoidAlgebra.of_mul_of` the relation `δ_xδ_y=c(x,y)δ_(x+y)`; for L finite,
`C*(L,c)` is that algebra, of dimension |L| by `TauCeti.TwistedMonoidAlgebra.finrank_eq_natCard`.
The universal property for c-projective unitary representations `V_xV_y=c(x,y)V_(x+y)` is its
universal property for twisted covariant pairs with A=ℂ. The twisted regular representation
`(λ_c(x)h)(y)=c(x,y−x)h(y−x)` on ℓ²(L) is its projective unitary `V_x`. The canonical trace
`τ(a)=a(0)`, faithful, with Fourier coefficients `x↦τ(aδ_x^*)` determining a, is its expectation
E. The gauge action `α_γ(δ_x)=γ(x)δ_x` of the compact group L̂ is its `α̂`, with
`∫_(L̂)α_γ(a)dγ=τ(a)1`. `C*(L,c)=C*_r(L,c)` is its full = reduced theorem for amenable groups,
L being amenable by AmenableGroups Layer 6. For a normalised cochain u on L with `|u|=1` and
`c'=c·δu`, `δu(x,y)=u(x)u(y)/u(x+y)`, the isomorphism `δ_x↦u(x)δ_x` from the c'-algebra to the
c-algebra is its cochain transport `T_u`, in the same direction, on the ℓ¹, full and reduced
algebras; on finitely supported elements it is `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary`,
whose hypothesis `c'(x,y)u(x+y)=c(x,y)u(x)u(y)` is this relation.

This roadmap's algebras are the instances at a lattice L in G: `C*(L,β)` and `C*(L,conj β)`, for
the restrictions to L of the Heisenberg cocycle β and of its conjugate, normalised bicharacters
by 1.1; §3.2 takes `B=C*(D,β)` and `A=C*(E,conj β)`. Prove that every nonzero gauge-invariant
closed ideal of `C*(L,β)` or of `C*(L,conj β)` is the whole algebra: a nonzero positive element a
of the ideal has gauge average `τ(a)1` in the ideal, and `τ(a)>0` because τ is faithful.
*Needs:* 1.1, 1.3; OperatorAlgebraDynamics D1.CentralTwists, D2.CentralTwists; AmenableGroups
Layer 6; Tau Ceti `TauCeti.IsFactorSet`, `TauCeti.IsFactorSet.apply_inv_eq_inv_apply`,
`TauCeti.twistedMonoidAlgebra`, `TauCeti.TwistedMonoidAlgebra.of`,
`TauCeti.TwistedMonoidAlgebra.of_mul_of`, `TauCeti.TwistedMonoidAlgebra.finrank_eq_natCard`,
`TauCeti.TwistedMonoidAlgebra.equivOfCoboundary`.

**Checks.**

- c≡1: `C*(ℤ,1)≅C(𝕋)` by Fourier series, τ is integration against probability Haar measure, and
  full = reduced is the amenability of ℤ.
- L=(ℤ/2)², c the restriction of β for M=ℤ/2: `δ_(1,0)δ_(0,1)=−δ_(0,1)δ_(1,0)`, and
  `C*(L,c)≅M₂(ℂ)` via the Pauli matrices, with τ=½·trace; an untwisted c would give the
  commutative ℂ⁴.
- L=ℤ², `c((m,n),(m',n'))=e(θnm')`: `C*(L,c)` is the rotation algebra A_θ of NoncommutativeGeometry
  N6 with `U₁=δ_(1,0)`, `U₂=δ_(0,1)`, and `U₂U₁=e(θ)U₁U₂`; the reversed cocycle `e(θmn')` would
  give `U₁U₂=e(θ)U₂U₁`, the parameter −θ.
- The symmetric form of the same twist: on L=ℤ², `σ_Θ(p,q)=exp(πi pᵀΘq)` with `Θ₁₂=−θ`, `Θ₂₁=θ`
  is `exp(πiθ(p₂q₁−p₁q₂))=c(p,q)·δu(p,q)` for the cocycle c of the previous Check and
  `u(m,n)=exp(πiθmn)`, since `δu(p,q)=exp(−πiθ(p₁q₂+q₁p₂))`. So `δ_x↦u(x)δ_x` is the coboundary
  transport `T_u` above from the σ_Θ-algebra to the c-algebra: `δ_(1,0)δ_(0,1)` is
  `exp(−πiθ)δ_(1,1)` for σ_Θ and maps to `exp(−πiθ)u(1,1)δ_(1,1)=δ_(1,1)`, the c-product of the
  images, and `δ_(0,1)δ_(1,0)=exp(πiθ)δ_(1,1)` maps to `e(θ)δ_(1,1)`. Both cocycles have
  commutator `e(θ)`; the map with `u≡1` would leave the phase `exp(−πiθ)` unmatched.

### 3.2 The two actions and pairings

For a lattice D in G put `B=C*(D,β)` and `A=C*(E,conj β)` with `E=D^⊥`. For rapidly decreasing
b on D and a on E define

```
b ξ = Σ_d b(d) π_d ξ                  ξ a = Σ_e a(e) π_e^* ξ
⟨ξ,η⟩_A(e) = ⟨ξ,π_eη⟩                 _B⟨ξ,η⟩(d) = c_D ⟨π_dη,ξ⟩
```

(rieffel88 lines 401–403, Notation 2.5, p. 266, and line 506, p. 269, in the opposite inner-product
convention; the factor c_D is the point mass of rieffel88 lines 812–816, p. 278). Prove that the
right action is a representation of the opposite algebra, `π_y^*π_x^*=conj(β(x,y))π_(x+y)^*`, that
both pairings take values in the rapid sequences (2.2), `⟨ξ,η⟩_A^*=⟨η,ξ⟩_A`, `⟨ξ,ηa⟩_A=⟨ξ,η⟩_A *a`,
`_B⟨bξ,η⟩=b*_B⟨ξ,η⟩` (rieffel88 line 447, Proposition 2.8, p. 267), `_B⟨ξ,η⟩^*=_B⟨η,ξ⟩` (rieffel88
line 460, Proposition 2.9, p. 268), and that the two actions commute (rieffel88 lines 488–490, p.
269). For arbitrary discrete D and E the separate actions exist and commute iff `E⊆D^⊥`.
*Needs:* 1.1, 1.2, 2.2, 3.1.

**Checks.**

- M=ℝ, D=ℤ×ℤ, ξ=η the Gaussian: `⟨ξ,ξ⟩_A(0)=1=‖ξ‖₂²` and `_B⟨ξ,ξ⟩(0)=c_D·1=1`.
- Finite M=ℤ/2, D=G, E=0: `_B⟨ξ,η⟩(d)=(1/2)⟨π_dη,ξ⟩` and `B≅M₂(ℂ)`; for `ξ=η=δ_0`,
  `_B⟨ξ,ξ⟩=(1/2)(δ_(0,1)+δ_(0,χ₁))`, which acts on L²(ℤ/2) as the rank-one projection onto δ_0;
  without the factor c_D it would act as twice that projection.
- The right action uses π_e^*: `(ξδ_x)δ_y` must equal `ξ(δ_x*δ_y)=conj(β(x,y))ξδ_(x+y)`. With π_e
  in place of π_e^* one gets `β(y,x)ξδ_(x+y)` instead; at M=ℝ, x=(1,0), y=(0,1/4) these
  coefficients are `conj(e(1/4))=−i` and `e(0)=1`.

### 3.3 Positivity, compatibility and the norm bounds

Prove compatibility `_B⟨ξ,η⟩ζ=ξ⟨η,ζ⟩_A` for ξ,η,ζ∈S(M) from the fundamental identity 2.3 (rieffel88
line 590, Proposition 2.12, p. 272). Prove that the Schrödinger representations of A and B on L²(M)
are faithful: the kernel is invariant under the gauge action (conjugation by π_x implements the dual
action by the character `σ(x,·)`, and every character arises by 1.2), so it is zero by 3.1
(rieffel88 line 362, Proposition 2.2, p. 265, proves this for closed D by another route). Prove
positivity of `⟨ξ,ξ⟩_A` and `_B⟨ξ,ξ⟩` in A and B (rieffel88 line 603, Proposition 2.13, p. 272): for
h∈S(M), `⟨h, _B⟨ξ,ξ⟩h⟩ = Σ_(e∈E)|⟨ξ,π_eh⟩|² ≥ 0` by the fundamental identity, and symmetrically for
A; definiteness follows from `τ_A(⟨ξ,ξ⟩_A)=‖ξ‖₂²` and `τ_B(_B⟨ξ,ξ⟩)=c_D‖ξ‖₂²`. Prove the bounds
`⟨bξ,bξ⟩_A≤‖b‖²⟨ξ,ξ⟩_A` and `_B⟨ξa,ξa⟩≤‖a‖²_B⟨ξ,ξ⟩` (rieffel88 line 620, Proposition 2.14, p. 273).
*Needs:* 2.3, 3.1, 3.2.

**Checks.**

- Finite M=ℤ/2, D=0, E=G (c_D=2, c_E=1/2): for ξ=δ_0, `π_(m,χ)δ_0=χ(m)δ_m`, so
  `⟨ξ,ξ⟩_A=δ_(0,χ₀)+δ_(0,χ₁)`, acting on the right as `1+π_(0,χ₁)`, twice the projection onto δ_0;
  it is positive, and `τ_A(⟨ξ,ξ⟩_A)=1=‖ξ‖₂²` (the projection has normalised trace 1/2). On the
  left, B=ℂ and `_B⟨ξ,ξ⟩=c_D‖ξ‖₂²=2`, matching `τ_B(_B⟨ξ,ξ⟩)=c_D‖ξ‖₂²`.
- M=ℝ, D=E=ℤ×ℤ, ξ=h=g the Gaussian: `⟨g,_B⟨g,g⟩g⟩=Σ_(e∈ℤ²)|⟨g,π_eg⟩|²=θ(1)²>0`, with
  `θ(a)=Σ_n e^(−πan²)`.
- Compatibility at M=ℝ, `D=ℤ×2ℤ` for ξ=η=ζ=g, paired with g, is the fundamental-identity Check
  of 2.4.

### Examples

For `M=ℤ^p` and `D=ℤ^p×{1}`, `E=D`, `A=B=C(𝕋^p)` and the bimodule is `C(𝕋^p)` itself after
Fourier transform. For finite M=F and D=0, the module is ℂ^|F| as a ℂ–M_|F|(ℂ) bimodule.

### Dependencies

Layers 1–2; OperatorAlgebraDynamics D1.CentralTwists, D2.CentralTwists; AmenableGroups Layer 6;
Tau Ceti `TauCeti.twistedMonoidAlgebra` with `TauCeti.TwistedMonoidAlgebra.finrank_eq_natCard` and
`TauCeti.TwistedMonoidAlgebra.equivOfCoboundary`.

## Layer 4: Completion, fullness and imprimitivity

### 4.1 Completion and the embedding into L²

Apply HilbertModules H1 to complete S(M) in `‖ξ‖_A=‖⟨ξ,ξ⟩_A‖^(1/2)` to a right Hilbert A-module
𝓔, as a `CStarModule Aᵐᵒᵖ` instance, and extend the left B-action and B-pairing. Prove
`‖ξ‖₂≤‖ξ‖_A` on S(M), so the identity extends to a contraction `ι:𝓔→L²(M)`, and that ι is
injective with dense image: ι is the state localisation of HilbertModules H3 for the faithful
trace τ_A, since `τ_A(⟨ξ,η⟩_A)=⟨ξ,η⟩`, and the localisation of a faithful trace is injective
(Austad–Enstad 2020, Proposition 3.7). The image is not all of L²(M) in general. Prove that the
B-norm `‖_B⟨ξ,ξ⟩‖^(1/2)` and the A-norm agree on S(M) (rieffel88 line 634, p. 273), so 𝓔 is also the
B-completion.
*Needs:* 3.3; HilbertModules Layer 1, Layer 3.

**Checks.**

- Finite M=F, D=G (E=0, A=ℂ): `⟨ξ,ξ⟩_A=‖ξ‖₂²`, so ι is the identity of ℂ^F and isometric.
- Finite M=ℤ/2, D=0 (A≅M₂(ℂ)): for ξ=δ_0, `⟨ξ,ξ⟩_A` acts as twice a rank-one projection (Check
  of 3.3), so `‖ξ‖_A=√2>1=‖ξ‖₂`: ι is a strict contraction, and the comparison is `‖ξ‖₂≤‖ξ‖_A`,
  not equality.
- Faithfulness of the trace is used: for M=ℤ, `D=E=ℤ×{1}`, A=C*(ℤ)≅C(𝕋) and
  `⟨ξ,ξ⟩_A(n)=Σ_t conj(ξ(t))ξ(t+n)`. Localising along the non-faithful state `a↦Σ_n a(n)`
  (evaluation at 1∈𝕋) gives `|Σ_tξ(t)|²`, which vanishes for ξ=δ_0−δ_1≠0; the faithful trace
  `a↦a(0)` gives `‖ξ‖₂²=2`.

### 4.2 Fullness and the imprimitivity theorem

Prove that both pairings are full: the closed span of the range of `_B⟨·,·⟩` is a closed ideal of B
(by 3.2), invariant under the gauge action (`α_x(_B⟨ξ,η⟩)=_B⟨π_xξ,π_xη⟩`, rieffel88 line 476, p.
268), and nonzero, hence all of B by 3.1; likewise for A. Conclude with HilbertModules H3 that 𝓔 is
a B–A imprimitivity bimodule, that the left action is a *-isomorphism `B≅K_A(𝓔)` sending `_B⟨ξ,η⟩`
to `θ_(ξ,η)`, and that `𝓔⊗_A𝓔*≅B` and `𝓔*⊗_B𝓔≅A` with the pairings as evaluation maps (rieffel88
line 639, Theorem 2.15, p. 273, for lattices). Prove that induction along 𝓔 takes the Schrödinger
representation of A on L²(M) to that of B.
*Needs:* 3.1, 3.3, 4.1; HilbertModules Layer 2, Layer 3.

**Checks.**

- Finite M=F, D=0: `B=ℂ`, `A≅M_|F|(ℂ)`, `K_A(ℂ^F)=ℂ`, the row module.
- Finite M=F, D=G: `B≅M_|F|(ℂ)`, `A=ℂ`, `K_ℂ(ℂ^F)=M_|F|(ℂ)`, the column module.
- Fullness is not simplicity: for M=ℤ, D=ℤ×{1}, B=C(𝕋) is not simple, yet `_B⟨·,·⟩` is full,
  because the gauge-invariant ideals of C(𝕋) under rotation are only 0 and C(𝕋).

### Examples

For `M=ℝ`, θ>0 and `D=ℤ×θ⁻¹ℤ`: `E=θℤ×ℤ`; B is generated by `U=π_(1,0)` and `V=π_(0,1/θ)` with
`UV=σ((1,0),(0,1/θ))VU=e(1/θ)VU`, A by the right action of E, and 𝓔 is the Heisenberg module of
§6.3.

### Dependencies

Layer 3; HilbertModules H1–H3.

## Layer 5: Smooth frames, traces and transport

### 5.1 Spectral invariance and smooth frames

For a finitely generated abelian group L with normalised 2-cocycle c, let S(L,c) be the rapidly
decreasing functions on L with twisted convolution. For t in the real vector space `Hom(L,ℝ)` let
`γ_t∈L̂` be the character `x↦e(t(x))`; these characters form the identity component of L̂, and
a∈C*(L,c) is a smooth vector of the gauge action when `t↦α_(γ_t)(a)` is C^∞ from `Hom(L,ℝ)` to
C*(L,c). Prove that S(L,c) is a Fréchet *-algebra equal to the set of smooth vectors (rieffel88
lines 921–931, p. 280): the j-th derivative along t multiplies the Fourier coefficient
`a(x)=τ(aδ_x^*)` by `(2πi t(x))^j`, Fourier coefficients are bounded by the C*-norm, the torsion
subgroup of L is finite, and rapidly decreasing coefficients are summable against every polynomial
weight. Inverse-closedness of S(L,c) in C*(L,c) in every matrix size is then not a separate
estimate: the gauge automorphisms commute with inversion, so for a smooth a invertible in C*(L,c)
the orbit of a⁻¹ is the orbit of a followed by `Ring.inverse`, which is C^∞ at every unit of a
complete normed algebra (Mathlib `contDiffAt_ringInverse`); at matrix size n the same argument
applies to the entrywise gauge action on `M_n(C*(L,c))`, whose smooth vectors are `M_n(S(L,c))`.
Closure under the holomorphic functional calculus follows, the Cauchy integral of the resolvent
converging in every seminorm of S(L,c) by `∂(a⁻¹)=−a⁻¹(∂a)a⁻¹`. Prove that S(M) is a finitely
generated projective right S(E,conj β)-module and `𝓔≅S(M)⊗_(S(E))A` (rieffel88 lines 937–950,
Proposition 3.7, p. 281). Prove the smooth-frame
theorem: there are ξ_1,…,ξ_n∈S(M) with `Σ_jθ_(ξ_j,ξ_j)=1`, i.e. `ξ=Σ_jξ_j⟨ξ_j,ξ⟩_A` for every ξ∈𝓔,
obtained from the HilbertModules H2 frame by approximation in S(M) and normalisation by the inverse
square root of the frame operator in S(D,β). A single window is not asserted. On `ℝ^k` this is
`exists_parsevalFrame`: for every lattice L in `ℝ^k×ℝ^k` there are finitely many Schwartz windows
forming a Parseval frame over L in the sense of `IsParsevalFrame` (`Σ_jΣ_(x∈L)|⟨π_xg_j,f⟩|²=‖f‖₂²`
for every Schwartz f); the right A-frame condition over E and the Parseval condition over E are the
same, because `π_e^*` is a unimodular multiple of `π_(−e)` and `E=−E`.
*Needs:* 3.1, 4.2; HilbertModules Layer 2; Mathlib `SchwartzMap`, `IsZLattice`, `contDiffAt_ringInverse`.

**Checks.**

- k=1, `L=(1/2)ℤ×ℤ` (translations by 1/2, modulations by 1): a smooth g supported in [0,1] with
  `Σ_n|g(t+n/2)|²=1` gives `Σ_(x∈L)|⟨π_xg,f⟩|²=∫Σ_n|g(t+n/2)|²|f(t)|²dt=‖f‖₂²` by Parseval on
  intervals of length 1, so one Schwartz window suffices at covolume 1/2.
- k=1, `L=ℤ×ℤ`: `1_[0,1)` is a Parseval frame (an orthonormal basis), but it is not Schwartz;
  the trace formula below forces `‖g‖₂=1` for a single window, so a single Schwartz Parseval
  window at covolume 1 would be an orthonormal basis of unit vectors, which is why
  `exists_parsevalFrame` asserts only some finite n.
- k=0: `L={0}`, n=1, g=1 is a Parseval frame of ℂ.
- L=ℤ, c≡1, `a=2δ_0+δ_1`, the function `2+z` on 𝕋 under `C*(ℤ)≅C(𝕋)`: `|2+z|≥1`, so a is
  invertible, with `a⁻¹=Σ_(n≥0)(−1)^n 2^(−n−1)δ_n` (multiplying out, the coefficient of `δ_n` for
  n≥1 is `2·(−1)^n2^(−n−1)+(−1)^(n−1)2^(−n)=0`). Its coefficients decay geometrically, so
  `a⁻¹∈S(ℤ,1)`, but its support is infinite: the finitely supported algebra is not inverse-closed,
  and the completion to S(L,c) is needed.
- Negative control: the elements of S(ℤ,1) supported in n≥0 form a closed subalgebra of rapidly
  decreasing functions containing δ_1, which is unitary in C*(ℤ) with inverse `δ_(−1)` outside it.
  Rapid decay alone does not give inverse-closedness; being the full set of smooth vectors does.
- L finite: `Hom(L,ℝ)=0`, every element is a smooth vector and `S(L,c)=C*(L,c)`; for `L=(ℤ/2)²`
  with the restriction of β of the 3.1 Check this is `M₂(ℂ)`, where inverse-closedness is
  automatic. Asking for smoothness on all of L̂ instead of its identity component gives the same
  set, since the other components act by bounded automorphisms.

### 5.2 The trace formula

For a right Parseval frame (ξ_j) put `p_(ij)=⟨ξ_i,ξ_j⟩_A`; prove p is a projection in `M_n(A)` and
that `ξ↦(⟨ξ_j,ξ⟩_A)_j` and `(a_j)↦Σ_jξ_ja_j` are mutually inverse between 𝓔 and `pA^n` (rieffel88
lines 768–780, proof of Proposition 3.3, pp. 276–277). Prove that `Tr_𝓔(T)=Σ_jτ_A(⟨ξ_j,Tξ_j⟩_A)` is
independent of the frame, and

```
Tr_𝓔(L_b) = c_E τ_B(b)        for b∈B,
dim_A 𝓔 = τ_A(p) = Σ_j ‖ξ_j‖₂² = c_E = 1/c_D
```

(rieffel88 line 766, Proposition 3.3, p. 276, and line 832, Theorem 3.4, p. 278, where the trace of
the class of 𝓔 is the volume of a fundamental domain of D^⊥; Austad–Enstad 2020, Proposition 3.5,
for the induced trace). On `ℝ^k` this is `parsevalFrame_trace`: if Schwartz windows g_1,…,g_n form a
Parseval frame over L in the sense of `IsParsevalFrame`, then `Σ_j‖g_j‖₂²=ZLattice.covolume L`. A
rescaling of the Haar measure of M by r>0 multiplies module vectors by `r^(−1/2)` and leaves
`dim_A𝓔` unchanged.
*Needs:* 5.1; HilbertModules Layer 2.

**Checks.**

- The 5.1 window at `L=(1/2)ℤ×ℤ`: `‖g‖₂²=∫_0^(1/2)Σ_n|g(t+n/2)|²dt=1/2`, equal to the
  covolume 1/2. The reciprocal convention `1/covol` would give 2.
- Finite M=ℤ/2, D=0 (E=G, c_E=1/2): 𝓔=ℂ² as the row module over M₂(ℂ), `τ_A(p)=1/2`; with D=G
  (E=0, c_E=2): 𝓔=ℂ² over ℂ, dimension 2.
- Index-two sublattice: if (g_j) is a Parseval frame over L and `L=L'⊔(L'+v)`, then
  `(g_j)∪(π_vg_j)` is a Parseval frame over L' (since `π_(l')π_v=β(l',v)π_(l'+v)` with
  `|β|=1`), the sum of squared norms doubles, and `covol(L')=2·covol(L)`: consistent.

### 5.3 Transport

For a normalised continuous cochain u on G with `|u|=1`, the rephased family `π'_x=u(x)π_x` has
cocycle `β'=δu·β`, `δu(x,y)=u(x)u(y)/u(x+y)`; construct the induced isomorphisms of A, B and 𝓔
(left coefficients multiplied by `u(d)⁻¹`, right coefficients by `u(e)`: the coboundary
isomorphisms of 3.1 for `β|_D` with the cochain `u|_D` and for `conj β|_E` with `conj u|_E`) with
identity and composition coherence. For a topological isomorphism f:M≅M' with `f_*μ_M=Jμ_(M')`, J>0, the
unitary `ξ↦J^(1/2)ξ∘f⁻¹` intertwines the Schrödinger families and transports lattices,
annihilators, pairings and covolumes. For the Fourier transform `F₊:L²(M)→L²(M̂)`,
`F₊π_(m,χ)=conj(χ(m))π'_(χ,ev_(−m))F₊`, where `ev_(−m)` is evaluation at −m.
*Needs:* 1.1, 2.1, 3.1, 4.2.

**Checks.**

- M=ℝ, `F₊ξ(s)=∫ξ(t)e(st)dt`, x=(1,0): `F₊π_xξ(s)=e(−s)F₊ξ(s)`, and with χ trivial the formula
  gives `π'_(0,ev_(−1))`, multiplication by `e(−s)`: agreement. With `ev_m` the sign is wrong.
- `u(m,s)=e(m⬝s)` on ℝ^k×ℝ^k: `δu((m,s),(n,u'))=e(−m⬝u'−n⬝s)`, so `β'(x,y)=e(−n⬝s)=conj β(y,x)`,
  and `σ'(x,y)=e(−n⬝s)e(m⬝u')=σ(x,y)`: rephasing changes β but not σ, as it must.
- Dilation on ℝ by a>0, `ξ↦a^(−1/2)ξ(t/a)`: `(m,s)↦(am,s/a)`, covolumes preserved, ‖·‖₂ preserved.

### Examples

On `M=ℝ^k` the rephasing by `u(m,s)=e(m⬝s)` turns `π_(m,s)ξ(t)=e(s⬝t)ξ(t+m)` into
`π'_(m,s)ξ(t)=e(s⬝(t+m))ξ(t+m)`, the family that modulates first and then translates
(`π'=T_(−m)M_s`, whereas `π=M_sT_(−m)`, for `(M_sξ)(t)=e(s⬝t)ξ(t)` and `(T_(−m)ξ)(t)=ξ(t+m)`);
its cocycle is
`β'(x,y)=e(−n⬝s)=conj β(y,x)` and its commutator character is σ again (Check of 5.3), so the two
families have the same lattices, annihilators and covolumes, and isomorphic algebras and modules.

### Dependencies

Layers 3–4; HilbertModules H2; Mathlib `contDiffAt_ringInverse`.

## Layer 6: Worked families and the two-torus dictionary

### 6.1 Euclidean and finite families

Compute: for `M=ℝ^k`, `D=Aℤ^k×Bℤ^k` (A,B invertible), `E=B^(−T)ℤ^k×A^(−T)ℤ^k`,
`c_D=|det A det B|`, `dim_A𝓔=|det A det B|⁻¹`; for a full lattice `Pℤ^(2k)`,
`E=J⁻¹P^(−T)ℤ^(2k)`, `c_D=|det P|`, `c_E=|det P|⁻¹`, with the change-of-basis law `P↦PU`, U∈GL_(2k)(ℤ).
For M=ℤ^p with `D=ℤ^p×{1}` (E=D) and M=𝕋^q with `D={0}×ℤ^q`, the bimodule is the commutative
Fourier algebra over itself. For finite M=F every subgroup D of `F×F̂` is a lattice, `c_D=|F|/|D|`,
`|D||E|=|F|²`, and `dim_A𝓔=|D|/|F|`; compute D=0 (row module), D=G (column module) and maximal
isotropic D (commutative fibre decomposition) by explicit matrix units. For products,
pairings, covolumes and traces multiply under the external tensor product unitary.
*Needs:* Layers 1–5.

**Checks.**

- `M=ℤ/3`, `D=⟨(1,χ)⟩` with χ(1)=e(1/3): `σ((1,χ),(1,χ))=1`, so D is isotropic of order 3,
  `E=D`, `c_D=1`, and `dim_A𝓔=3/3=1`: 𝓔 is free of rank one over the commutative `C*(D)≅ℂ³`.
- `M=ℝ`, `D=2ℤ×(1/3)ℤ`: `c_D=2/3`, `E=3ℤ×(1/2)ℤ`, `c_E=3/2`, `dim_A𝓔=3/2`; since `τ_A(p)≤n` for
  a projection `p∈M_n(A)`, a frame needs n≥2 windows.
- A lattice in `M=ℝ×ℤ/2` that is not a product: D generated by `((1,[1]),(0,χ₀))` and
  `((0,[0]),(1,χ₁))`, i.e. `D={((a,[a]),(b,χ₁^b)) : a,b∈ℤ}`. A fundamental domain is
  `[0,1)²×ℤ/2×(ℤ/2)^`, of mass `1·2·1`, so `c_D=2`; solving the two generator equations gives
  `D^⊥={((n,[2n]),(u,χ₁^(2u))) : n,u∈(1/2)ℤ}`, of covolume `(1/4)·2=1/2=1/c_D`.

### 6.2 An embedding of ℤ² into ℝ×ℤ/q

For integers q≥1, c, d and reals a,b with ab≠0, define `φ:ℤ²→G` for `M=ℝ×ℤ/q` by
`φ(m,n)=((an,[cn]),(bm,[dm]))`, with the finite pairing `e(uv/q)`. Prove φ is injective, its image
E is a lattice of covolume `q|ab|`, and `β(φ(m,n),φ(r,s))=e((ab+cd/q)nr)`; compute `E^⊥` by the two
generator character equations and the rotation parameter `ab+cd/q`.
*Needs:* 1.2, 1.3.

**Checks.**

- q=1: φ reduces to `(m,n)↦(an,bm)`, E has covolume |ab|, parameter ab.
- q=2, a=b=1, c=d=1: parameter `1+1/2=3/2`, covolume 2.
- ab=0 is excluded: if a=0 then `φ(0,q)=((0,[cq]),(0,[0]))=0`, so φ is not injective (b=0 is
  symmetric).

### 6.3 The two-torus dictionary

For M=ℝ, θ≠0, `χ_m(t)=e(−mt)` and `E_θ={(nθ,χ_m):m,n∈ℤ}`: `conj β(φ(m,n),φ(r,s))=e(θnr)`,
`D_θ=E_θ^⊥={(l,χ_(j/θ)):l,j∈ℤ}`, `c_E=|θ|`, `c_D=1/|θ|`, and

```
(ξ δ_(m,n))(r) = e((r−nθ)m) ξ(r−nθ)
⟨ξ,η⟩_A(m,n)  = ∫ conj(ξ(r)) e(−rm) η(r+nθ) dr
```

Identify δ_(1,0) and δ_(0,1) with U₂ and U₁⁻¹ of NoncommutativeGeometry N7's right module
`(ξU₁)(s)=ξ(s+θ)`, `(ξU₂)(s)=e(s)ξ(s)`, and compare the inner products by coefficient uniqueness.
The left algebra is `C(ℝ/θℤ)⋊ℤ`, acting by `Σ_l h(r,l)ξ(r+l)`; with `Z(r)=e(r/θ)` and
`Tξ(r)=ξ(r+1)`, `TZT^*=e(1/θ)Z`. For 0<θ<1 construct a single smooth window: a real bump ρ
supported in an interval of length l with θ<l<1, positive on a subinterval of length θ, divided by
`(Σ_n|ρ(r−nθ)|²)^(1/2)`; then 𝓔≅pA with `τ(p)=θ`, compared with N7's Powers–Rieffel projection.
For θ>1 use q windows with δ=θ/q<1; for θ<0 reflect r↦−r. At θ=0, E_0 is not a lattice and the
construction does not apply.
*Needs:* 3.2, 4.2, 5.1, 5.2; NoncommutativeGeometry N6, N7.

**Checks.**

- θ=1/2: `c_E=1/2`, a single window as in 5.1, `τ(p)=1/2`.
- `σ((nθ,−m),(l,−j/θ))=e(−jn+ml)=1`, confirming `D_θ⊆E_θ^⊥`; with `χ_m(t)=e(mt)` instead,
  the generators of `D_θ` change sign and N7's U₂ becomes U₂^*.
- θ=0: φ(m,n)=(0,χ_m) is not injective in n, and the proposed coefficient at (0,n) is constant
  in n for ξ=η≠0, contradicting decay; this is the negative control for the hypothesis θ≠0.

### Examples

For `θ=√2−1`, `dim_A𝓔=θ`, the positive-trace generator of K₀(A_θ) under N7's comparison.

### Dependencies

Layers 1–5; NoncommutativeGeometry N6–N7.

## Downstream consumers

The quantum tori `C*(ℤ^d,σ_Θ)` of CompactQuantumMetricSpaces §6.0, with
`σ_Θ(p,q)=exp(πi pᵀΘq)` for a real skew-symmetric d×d matrix Θ, and the twisted algebras
`C*(ℤ^d,c)` of OperatorKTheory §7.5, for d≥0 and a normalised circle-valued 2-cocycle c on ℤ^d,
are OperatorAlgebraDynamics' `C*(G,ω)` at G=ℤ^d (D1.CentralTwists, D2.CentralTwists):
OperatorKTheory §7.5 takes it from there, and CompactQuantumMetricSpaces §6.0 reaches it through
§3.1's citation of those sections. What they share with this roadmap is the notation of §3.1 and
the explicit coboundary of its Checks from σ_Θ on ℤ² to the rotation cocycle. The
commutator bicharacter of c, the centre, the simplicity criterion and the identification of the
rotation algebra `C(𝕋)⋊ℤ` with `C*(ℤ²,c)` for `c((m,n),(m',n'))=e(θnm')` are OperatorKTheory's.

## Scope and ownership

This roadmap is a child of HilbertModules and owns, for finite-type M:

- the Heisenberg cocycle calculus and its commutator character (Layer 1): the Schrödinger family
  `π_x`, its strong continuity, projective relation and adjoint phase are OperatorAlgebraDynamics
  D1.CentralTwists', consumed at every locally compact Hausdorff abelian M; the bicharacter and
  cocycle properties of β, the commutator character σ with its nondegeneracy and the commutation
  criterion are stated here for every such M, since it costs nothing more;
- symplectic annihilators, lattices, covolumes and the identity `c_D c_(D^⊥)=1` in phase space
  (Layer 1);
- the Schwartz–Bruhat space S(M), its Fourier theory, Poisson summation for a lattice in the
  phase space of a finite-type M, the symplectic transport of Tau Ceti's Euclidean lattice Poisson
  formula (`F_sF(e)=𝓕F(−Je)`, `L^⊥=J⁻¹L^∨`, `c_L c_(L^⊥)=1`), and the fundamental identity
  (Layer 2);
- the twisted group C*-algebras of phase-space lattices: for a lattice L in G, the algebras
  `C*(L,β)` and `C*(L,conj β)` of the restricted Heisenberg cocycle, the triviality of their
  gauge-invariant ideals and the explicit cochains relating the cocycles met here (Layer 3); and,
  for a finitely generated abelian group L with a normalised 2-cocycle c, the rapid-decay
  subalgebra S(L,c) of `C*(L,c)` as the smooth vectors of the gauge action (Layer 5). The
  inverse-closedness of S(L,c) is Mathlib's smoothness of inversion at units,
  `contDiffAt_ringInverse`, along the gauge orbit; no general theory of smooth elements of
  Banach-algebra actions is built here;
- the pairings, positivity, completion, fullness and imprimitivity theorem (Layers 3–4), smooth
  frames, the trace formula and transport (Layer 5), and the worked families (Layer 6).

Left to other owners:

- HilbertModules H1 owns completions of pre-Hilbert modules, H2 adjointable and module-compact
  operators and the finite Parseval frame criterion for unital coefficients, H3 interior tensor
  products, state localisation, imprimitivity bimodules, linking algebras and induction. They are
  consumed, not restated.
- NoncommutativeGeometry N6–N7 own the smooth two-torus 𝒜_θ, its spectral invariance, cyclic
  cohomology, connections, curvature, index and the 0<θ<1 Schwartz module; Layer 6 compares with
  that module and does not rebuild it.
- OperatorAlgebraDynamics D1.CentralTwists owns the Schrödinger family of `M×M̂` on `L²(M)` for
  every locally compact abelian M, with its strong continuity, projective relation and adjoint
  phase; §1.1 consumes it. D1.CentralTwists and D2.CentralTwists own the scalar twisted group
  C*-algebra `C*(G,ω)` of a locally compact group G with a 2-cocycle ω, as the central twisted
  crossed product at A=ℂ: its L¹ algebra, universal and reduced completions, universal property,
  twisted regular representation, comparison with `TauCeti.twistedMonoidAlgebra` for discrete G,
  canonical trace, gauge action of the dual of a discrete abelian G, full = reduced theorem for
  amenable G and cochain transport. §3.1 consumes them at a discrete abelian group; the algebras
  `C*(ℤ^d,c)`, the quantum tori `C*(ℤ^d,σ_Θ)` among them, are that roadmap's (Downstream
  consumers).
- AmenableGroups Layer 6 owns amenability of every abelian discrete group.
- Tau Ceti owns Poisson summation for a full-rank ℤ-lattice in a finite-dimensional real inner
  product space, for Schwartz functions (`SchwartzMap.tsum_eq_tsum_dual_fourier`), with both
  summability halves, the Fourier change of variables under a linear automorphism, the Euclidean
  dual lattice `L^∨` with `L^∨∨=L` and its transport, and the identity `covol(L^∨)=covol(L)⁻¹`:
  the declarations named in the supplier contract, which are the theorems ThetaSeries Layer 1, 2A
  and 2C specify. The lattice Poisson formula on `ℝ^k×ℝ^k` is that theorem in symplectic
  coordinates (§2.3) and is consumed, not restated.
- Mathlib owns `SchwartzMap`, its Fourier transform, one-dimensional Poisson summation, Fourier
  series on `AddCircle`, `PontryaginDual`, `ZLattice.covolume` and the `CStarModule` classes.

The imprimitivity theorem is stated for lattices D, where both D and `E=D^⊥` are discrete, both
algebras are unital and carry finite traces, and the frame and dimension theory of Layer 5 applies.
Rieffel's theorem for an arbitrary closed subgroup D (rieffel88 line 639, Theorem 2.15, p. 273),
whose algebras are twisted group C*-algebras of non-discrete groups, is outside this roadmap and
belongs to a Part II of it, which starts from the Schwartz–Bruhat analysis of Layer 2.

## Exact supplier contracts

**From Mathlib.**

- `SchwartzMap` and `SchwartzMap.seminorm` (seminorm index (k,n): polynomial weight, derivative
  order); `SchwartzMap.fourierTransformCLM` on a finite-dimensional real inner product space and
  the Parseval identity `SchwartzMap.integral_sesq_fourier_eq`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean`).
- One-dimensional Poisson summation `Real.tsum_eq_tsum_fourier` and
  `SchwartzMap.tsum_eq_tsum_fourier` (`Mathlib/Analysis/Fourier/PoissonSummation.lean`); the
  lattice version is Tau Ceti's (below).
- `SchwartzMap.dense_hasCompactSupport` (compactly supported Schwartz functions are dense in
  `𝓢(E,F)` for a finite-dimensional real normed space E, `[FiniteDimensional ℝ E]`;
  `Mathlib/Analysis/Distribution/SchwartzSpace/CompactSupport.lean`).
- `fourier`, `fourierCoeff`, `hasSum_fourier_series_L2` on `AddCircle`; `mFourier` on
  `UnitAddTorus` (`Mathlib/Analysis/Fourier/AddCircleMulti.lean`); `Real.fourierChar`.
- `PontryaginDual` with its compact-open topology; Haar measure.
- Joint continuity of evaluation: `ContinuousMonoidHom.instContinuousEval` makes `(χ,m)↦χ(m)`
  continuous on `(A →ₜ* B)×A` under `[LocallyCompactPair A B]`
  (`Mathlib/Topology/Algebra/Group/CompactOpen.lean`), and `LocallyCompactPair A B` holds for every
  locally compact A (`Mathlib/Topology/Compactness/LocallyCompact.lean`); at `B=Circle` this is
  evaluation `M̂×M→𝕋` for a locally compact M, the continuity input of β and σ in §1.1.
- `IsZLattice`, `ZLattice.covolume` (the volume of a fundamental domain),
  `ZLattice.covolume_eq_det`, `ZSpan.fundamentalDomain` and `ZSpan.isAddFundamentalDomain`.
- `CStarModule` and `WithCStarModule` (`Mathlib/Analysis/CStarAlgebra/Module/`).
- `contDiffAt_ringInverse` (`Mathlib/Analysis/Calculus/ContDiff/Operations.lean`): `Ring.inverse`
  is `C^n` for every n at each unit of a normed algebra with `HasSummableGeomSeries`, which every
  complete normed ring has (`Mathlib/Analysis/SpecificLimits/Normed.lean`); in §5.1 it is applied
  to C*(L,c) and to `M_n(C*(L,c))`.

**From Tau Ceti.**

- The lattice Poisson formula with its lattice calculus, for a finite-dimensional real inner
  product space E with its Borel σ-algebra and a full lattice L (`[DiscreteTopology L]`,
  `[IsZLattice ℝ L]`): `SchwartzMap.tsum_eq_tsum_dual_fourier` (for `f : 𝓢(E,ℂ)` and v∈E,
  `Σ_(l∈L) f(v+l) = covol(L)⁻¹ Σ_(m∈L^∨) 𝓕f(m) e(⟨v,m⟩)` with Mathlib's
  `𝓕f(w)=∫f(x)e(−⟨x,w⟩)dx`; `TauCeti/Analysis/Fourier/PoissonSummation.lean`);
  `ZLattice.summable_poisson_left` (absolute summability of the translates `l↦f(v+l)` over any
  discrete subgroup of a finite-dimensional real normed space) and
  `ZLattice.summable_poisson_right` (of the dual side `m↦𝓕f(m)e(⟨v,m⟩)` over `L^∨`;
  `TauCeti/Analysis/Distribution/SchwartzSpace/ZLattice.lean`);
  `ContinuousLinearEquiv.fourier_comp` (`𝓕(f∘A)=|det A|⁻¹ (𝓕f)∘(A⁻¹)ᵀ` for a linear
  automorphism A of E, `(A⁻¹)ᵀ` the adjoint of `A⁻¹`;
  `TauCeti/Analysis/Fourier/ChangeOfVariables.lean`); the dual lattice `ZLattice.dual`
  (`L^∨=(innerₗ E).dualSubmodule L`, again a full lattice) with `ZLattice.dual_dual`
  (`L^∨∨=L`) and `ZLattice.dual_comap_continuousLinearEquiv` (the dual of the pullback of L along
  A is the pullback of `L^∨` along the adjoint of `A⁻¹`, so `(AL)^∨=(A⁻¹)ᵀL^∨`;
  `TauCeti/Algebra/Module/ZLattice/Dual.lean`); and `ZLattice.covolume_dual`
  (`covol(L^∨)=covol(L)⁻¹`) with `ZLattice.covolume_comap_continuousLinearEquiv`
  (`covol(A⁻¹L)=|det A|⁻¹ covol(L)` for every Haar measure, so `covol(AL)=|det A| covol(L)`;
  `TauCeti/Algebra/Module/ZLattice/Covolume.lean`). These are ThetaSeries 1A, 1E, 1C, 2A, 1D
  and 2C; the sup-norm product `(Fin k → ℝ)×(Fin k → ℝ)` is not an inner product space and is
  reached through the coordinate equivalence of §2.3.
- `TauCeti.IsFactorSet` (a normalised multiplicative 2-cocycle `α : G → G → kˣ` on a monoid G:
  `α (g*h) j * α g h = α h j * α g (h*j)`, `α 1 g = α g 1 = 1`, with
  `TauCeti.IsFactorSet.apply_inv_eq_inv_apply` giving `α g g⁻¹ = α g⁻¹ g` on a group) and the
  twisted monoid algebra
  `TauCeti.twistedMonoidAlgebra k G α`, the free k-module on `TauCeti.TwistedMonoidAlgebra.of g`
  (`TauCeti.TwistedMonoidAlgebra.basis`) with the multiplication table
  `TauCeti.TwistedMonoidAlgebra.of_mul_of` (`of g * of h = α g h • of (g*h)`), its dimension
  `TauCeti.TwistedMonoidAlgebra.finrank_eq_natCard` (`Nat.card G`), and
  `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary` (factor sets with
  `β g h * c (g*h) = α g h * (c g * c h)` have isomorphic algebras, `of g ↦ c g • of g`, from the
  β-algebra to the α-algebra) (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`). It is used
  with `k=ℂ` and `G=Multiplicative L` for a discrete abelian group L, the circle-valued cocycle c
  read in `ℂˣ`; its involution, ℓ¹ norm, C*-completions and universal property are
  OperatorAlgebraDynamics' (§3.1).

**From TauCetiRoadmap.HilbertModules.** H1 (completion of a pre-Hilbert module and extension of
bounded actions), H2 (adjointable and module-compact operators; for unital A, `id_E∈K_A(E)` iff E
is finitely generated projective iff a finite Parseval frame exists, with the frame-to-projection
formulas), H3 (two-pairing definition of an imprimitivity bimodule and its compatibility identity,
conjugate module, evaluation unitaries `E⊗_B E*≅A` and `E*⊗_A E≅B`, state localisation
`E⊗_A H_ω`, induction). It is assumed that these hold for arbitrary C*-algebras with no
separability hypothesis.

**From TauCetiRoadmap.OperatorAlgebraDynamics.** D1.CentralTwists, for every locally compact
Hausdorff abelian group M with Haar measure: the strongly continuous Schrödinger family of
`G=M×M̂` on `L²(M)`, `(Π_(m,χ)ξ)(t)=χ(t)ξ(t+m)`, written `π_x` here, with its bicharacter
`ω((m,χ),(n,ψ))=ψ(m)` (β here), the projective relation `π_xπ_y=β(x,y)π_(x+y)`, `π_0=1` and the
adjoint phase `π_x^*=conj(β(x,−x))π_(−x)`; used in §1.1. D1.CentralTwists and D2.CentralTwists, at
a discrete abelian group L with counting Haar measure, A=ℂ, trivial action and scalar cocycle ω=c:
the scalar twisted group C*-algebras `C*(L,c)` and `C*_r(L,c)` with their ℓ¹ algebra, the
comparison of the finitely supported algebra with `TauCeti.twistedMonoidAlgebra` and its star,
the universal property for c-projective unitary families, the twisted regular representation,
the canonical faithful trace (the expectation E) with coefficient recovery, the gauge action of
L̂ with its Haar average onto ℂ1, full = reduced for amenable L, and the cochain transport `T_b`
from the algebra of `ω^b` to that of ω. Used in §3.1 and, through it, in Layers 3–6.

**From TauCetiRoadmap.AmenableGroups.** Layer 6: every abelian discrete group is amenable.

**From TauCetiRoadmap.ThetaSeries.** Layer 1 and 2A, 2C specify, for a full-rank ℤ-lattice L in
a finite-dimensional real inner product space E, the lattice Poisson formula 1A, the Fourier
change of variables 1C, the dual-lattice transport 1D (the image AL of a lattice is a lattice with
dual `(A⁻¹)ᵀL^∨` and `covol(AL)=|det A| covol(L)`), the two summability halves 1E, the dual
lattice `L^∨` with `L^∨∨=L` (2A) and `covol(L^∨)=covol(L)⁻¹` (2C). At the pin these are the Tau
Ceti declarations of the contract above and are consumed by their library names; ThetaSeries is
cited for the specification and for the sign discussion of 1A (with Mathlib's `𝓕` the dual-side
phase is `e(+⟨v,m⟩)`, and reindexing by `m↦−m` reflects the transform as well as the phase). The
product `(Fin k → ℝ)×(Fin k → ℝ)` carries the sup norm and is not an inner product space; the
transport of 1A to it in symplectic coordinates is this roadmap's target §2.3, as 1A assigns it
to its consumers.

**From TauCetiRoadmap.NoncommutativeGeometry.** N6 (the rotation algebra `A_θ` with
`U₂U₁=e(θ)U₁U₂`, the smooth subalgebra 𝒜_θ and its trace) and N7 (the 0<θ<1 Schwartz module with
`(ξU₁)(s)=ξ(s+θ)`, `(ξU₂)(s)=e(s)ξ(s)`, its frames and Powers–Rieffel projection), for the
comparison in §6.3 only.

## References

- Marc A. Rieffel, *Projective modules over higher-dimensional non-commutative tori*, Canad. J.
  Math. 40 (1988), 257–338 (rieffel88): Propositions 2.1–2.2, Lemma 2.3, Corollary 2.4, Lemma 2.6,
  Propositions 2.8–2.9, the Poisson formula on p. 270, Lemma 2.10, Propositions 2.11–2.14,
  Theorem 2.15, Lemma 3.1, Propositions 3.2–3.3, Theorem 3.4, the smoothing remark on p. 280 and
  Proposition 3.7. A locator `rieffel88 line N` is a line of the author's copy of the paper
  recorded in the roadmap's source manifest; the statement and printed page beside it are those of
  the journal.
- Edwin Hewitt and Kenneth A. Ross, *Abstract Harmonic Analysis I*, Grundlehren der
  mathematischen Wissenschaften 115, second edition, Springer, 1979 (hewitt-ross79): Theorem
  24.10, the double-annihilator theorem for a closed subgroup of a locally compact abelian group.
- Are Austad and Ulrik Enstad, *Heisenberg modules as function spaces*, J. Fourier Anal. Appl. 26
  (2020), arXiv:1904.10826 (austad-enstad20): Propositions 3.5 and 3.7. Its translation is
  `ξ(t−x)` and its inner product is linear in the first variable; formulas are converted.
