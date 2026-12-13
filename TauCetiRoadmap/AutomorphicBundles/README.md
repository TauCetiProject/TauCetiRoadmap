# Roadmap: automorphic bundles and classical automorphic forms

**Summary.** A classical automorphic form is a section of a vector bundle on a compactified Shimura variety; for
GL₂ and weight k, the bundle is the k-th power ω^k of the Hodge line bundle. Such a form has a
coefficient, a field of definition and a condition at the boundary, and this roadmap constructs the
three together. It starts from a Shimura datum (G, X) with reflex field E, a finite level K and a
coefficient field L containing E, possibly larger.

The first theorem is Deligne's. Let H be a connected reductive group over a field of
characteristic zero, and V a faithful finite-dimensional representation. There are finitely
many mixed tensors, finite sums of tensor words in V and its dual, whose common stabilizer is
exactly H over every commutative coefficient algebra, nonreduced ones included. For GSp(V, ψ) the similitude
line must be part of V: fixing ψ itself cuts out Sp, not GSp. The roadmap also covers reductive
groups that need not be connected; `Suggested.lean` states the connected case.

For a datum of Hodge type, absolute Hodge theory carries such tensors to the de Rham cohomology of
the universal abelian family, and the frames preserving them give the canonical principal bundle.
It is a Gᶜ-torsor on the canonical model over E, where Gᶜ is a quotient of G by a central
ℚ-subtorus. It carries a flat connection, is normalized by CM periods at special points, and does
not depend on the symplectic embedding. A canonical principal bundle is also built for abelian-type
and general pure data under Milne's hypothesis II (2.1), which includes that the connected centre
Z(G)° splits over a CM field.

Descending a coefficient on the compact dual along this torsor gives the automorphic vector bundle
V(J) over L. A representation of the entire coefficient group also yields Betti and étale local
systems and a filtered de Rham bundle with an integrable connection. A representation of a Levi or
parabolic alone acquires no flat connection from this construction.

Classical forms are the global sections of the canonical extension of V(J) to a smooth projective
toroidal compactification; cusp forms are the sections of its twist by the ideal of the reduced
boundary. In characteristic zero both spaces are independent of the fan. Where two boundary
components cross along q₁q₂ = 0, a cusp form must lie in the ideal (q₁q₂), not merely in (q₁, q₂).

The roadmap proves three expansion principles: Fourier–Jacobi for scalar and for vector coefficients, and Hilbert q-expansion. On Lan's smooth proper toroidal model of a PEL moduli
problem at a good prime, over a field or Dedekind domain R, take finitely many nonempty strata whose union meets every
irreducible component. For k ≥ 0 and every R-module M, the joint Fourier–Jacobi expansion along
them is injective on sections of ω^k with coefficients in M. In Diamond's prime-to-p Hilbert setting, with its weight condition, for F ≠ ℚ totally real and p possibly
ramified, p = 2 included, the q-expansion at cusps meeting every connected component of the minimal
compactification is injective.

For GSp₄ the roadmap proves the finite-level Hodge–Tate decompositions of Boxer–Calegari–Gee–Pilloni.
For an integral dominant weight κ = (k₁, k₂; w) with 0 ≥ k₁ ≥ k₂ and k₁ + k₂ + w even, the degree-i
cohomology of the p-adic coefficient system of κ, tensored with ℂₚ, is a sum of four Tate-twisted
coherent cohomology groups in degrees i to i − 3, compatibly with the Galois and Hecke actions. For
κ = 0 their weights are (0,0;0), (2,0;0), (3,1;0) and (3,3;0). Compactly supported cohomology
decomposes alike, each coherent term twisted by −D for the boundary D.

The roadmap builds on ShimuraData for the coefficient group and compact duals, and on
ShimuraVarieties for canonical models and CM reciprocity. Its partner ShimuraCompactifications
provides the compactifications and the scalar Fourier–Jacobi expansion.
AutomorphicGaloisRepresentationsPartII and PerfectoidShimuraVarieties use its bundles and their
extensions.

Layers 1 and 2 build the principal bundle, and Layers 3 and 4 the vector bundles and their
realizations. Layers 5 to 7 extend these across the boundary, Layer 7 for ramified Hilbert models.
Layers 8 to 10 build logarithmic periods, the dual BGG complex for GSp₄ and a rational perfectoid
tower. Layer 11 defines the forms; Layer 12 adds Hecke operators, expansions and the Siegel
decompositions.

## How to read the build

`README.md` is normative; `Suggested.lean` states headline theorems whose objects exist in the
pinned Mathlib and Tau Ceti or admit short definitions on their native carriers. It contains
`finiteTensorStabilizer` (1.1), with `mixedTensorBaseChange` and `mixedTensorAction` to express its
mixed tensors over coefficient algebras. Its module docstring identifies the missing objects for
the geometric headline statements. Every target ends with a *Lean:* line naming its declarations
in that file, or reading *Lean:* none when it is specified here only. API names
specify the intended library; they do not require Lean declarations in that file, and Checks are
prose tests that name no Lean counterpart. In *Needs* clauses a bare number such as 5.3 is a
subsection of this roadmap, a number with a section sign is a section of the supplier named with it,
and a name in backticks names the supplied or proposed declaration. Compactification inputs name the specified subsection and
declaration of ShimuraCompactifications. The layers are built in order: Layer 0 fixes the coefficient group and associated bundles;
Layer 1 builds the canonical principal bundle of Hodge and abelian type, Layer 2 that of general data;
Layers 3 and 4 associate vector bundles and realizations to representations; Layers 5 and 6
extend them across the toroidal boundary; over `ℂ`, 5.3a shows that the invariant metrics of coefficients
trivial on the unipotent radical and unitary on `K_∞ ∩ G(ℝ)¹` are good relative to the canonical extension and
5.3b deduces Hirzebruch–Mumford proportionality. Layer 7 constructs the ramified cusp coefficients;
Layers 8 and 9 construct the finite-level log/BGG comparisons; Layer 10 constructs the rational
period tower and algebraic descent. Layer 11 defines classical and cuspidal forms and fixes the
explicit weight conventions; Layer 12 equips them with Hecke operators, expansions and the Siegel
Hodge–Tate comparison.

## Conventions

Fix a Shimura datum `(G, X)`, its reflex field `E`, a finite level `K` and a coefficient field
`L ⊇ E` over which the coefficient is defined; `L` need not equal `E`. Choose `L ↪ ℂ` when making an
analytic comparison. The characteristic-zero Hodge/abelian construction and the general-data
construction have separate layers. Every integral assertion names a good-prime PEL base or a
ramified Hilbert model explicitly.

Use ShimuraData §4.9's `Gᶜ = G/Z_s`, where `Z_s` is the largest central `ℚ`-subtorus that is split
over `ℝ` and has no nonzero `ℚ`-split subtorus. When `Z(G)°` splits over a CM field, `Gᶜ` is also
the quotient by Lan's minimal central subtorus giving equal rational and real split ranks;
without that hypothesis these constructions can differ (0.1). Canonical principal-bundle existence for abelian and general
pure data carries Milne II (2.1), including the CM-split-centre condition; Hodge-type data satisfy
that condition. The associated-coefficient and analytic fibre-descent constructions retain their
stated wider range. Arithmetic
descent checks the action of the ineffective centre and of every finite stabilizer on fibres.
Neatness (AdelicAlgebraicGroups §4.3, `Neat.IsNeatLevel`) does not remove infinite central units. At
a non-neat level use equivariant sheaves on the stack; passage to a coarse space requires its own
fibre-triviality and tameness hypotheses.

Use the cohomological Hodge filtration unless homology is named. With `μ_h(z) = h_ℂ(z, 1)`, the
cocharacter `μ_h` acts on `H^{p,q}` by `z^{−p}`, and `F^a = ⊕_{p ≥ a} H^{p,q}`. The filtration
parabolic is `P_H = P(μ_h⁻¹)` with Levi `M = Z_G(μ_h)`; Boxer–Calegari–Gee–Pilloni use the opposite
`P_HT = P(μ_h)` and left cosets. Here `P(λ)` is the dynamic parabolic of a cocharacter `λ`, the
points `g` for which `λ(t) g λ(t)⁻¹` has a limit as `t → 0` (Tau Ceti
`TauCeti.Cocharacter.parabolic`). The fibre highest weight `λ` and the function character
`−w_{0,M} λ` are different labels. Tate and similitude lines remain explicit throughout.

For a right `P`-torsor `T` use `(t, v) ∼ (tp, ρ(p)⁻¹ v)`, so a section is a function with
`f(tp) = ρ(p)⁻¹ f(t)`. For a left action on `X` use `J(gh, x) = J(g, hx) J(h, x)`. The resulting
slash operator is `(f|g)(x) = J(g, x)⁻¹ f(gx)`, with `f|(gh) = (f|g)|h`. In Lean, `e.trans f`
applies `e` and then `f`. The determinant-negative `GL₂(ℝ)` scalar law is semilinear over `ℂ`; the
linear compatibility test is restricted to `SL₂`.

Write `V(J)` for the automorphic coefficient and `V(J)^can_Σ` for its canonical extension on `S_Σ`.
Put `V(J)^sub_Σ = V(J)^can_Σ ⊗ I_D`, where `D` is the **reduced** boundary. Boundary frames
characterize the canonical extension; its restriction to the open variety alone does not. Minimal
pushforwards are coherent and need not be locally free. A boundary blow-up need not pull back a
subcanonical extension isomorphically.

Over `L` set `M(J, K; L) = H⁰(S_Σ, V(J)^can_Σ)` and `S(J, K; L) = H⁰(S_Σ, V(J)^sub_Σ)`, section
spaces on a proper model. On Lan's good-prime integral model the scalar notation is
`AF(k, M) = Γ(S_Σ, ω_tor^k ⊗_R M)` for `k ≥ 0` and an arbitrary `R`-module `M`. For vector
coefficients use `Ecan(W) = V(W)^can` and `Esub(W) = Ecan(W) ⊗ I_D`.

At a cusp `Φ` retain the character lattice `X_Φ`, its positivity cone, the abelian torsor `C_Φ`, the
invertible character sheaves `Ψ_Φ(ℓ)`, the finite cover of the lower-dimensional moduli stack and
the **full** cusp stabilizer. The boundary determinant line is `L_Φ = det_ℤ(X_Φ) ⊗ ω_A`. The
relative invariant differential on a Tate fibre is `du/u`; `dq/q` lives on the base.

Use `H_g = tr_{p₁} ∘ θ_g ∘ p₂^*` and `T_g = ν(g) H_g`, with `ν` a multiplicative `K`-bi-invariant
character of the admissible monoid into `R^×`. Trace means the finite locally free trace of AdicSpacesPartIII R3.8, with the
coefficient adapter of 12.1, extended through the specified toric refinement comparison. For `GL₂` choose `ν(g) = det(g)⁻¹` when comparing
with the analytic normalization. An unramified modular `ℓ`-correspondence has degree `ℓ + 1`, so
`T_ℓ(1) = (ℓ + 1)/ℓ` in weight zero. The numerical specialization requires
`ℓ` prime; hence `ℓ ≠ 0` in `ℚ`, and it defines no correspondence at `ℓ = 0`. Use the transposed correspondence convention of
Boxer–Calegari–Gee–Pilloni, compared with the inverse/right-coset Hecke action of Tau Ceti.

For Hodge–Tate comparisons `ℚ_p(1)` has Hodge–Tate weight `−1` and Sen eigenvalue `+1`.
Boxer–Calegari–Gee–Pilloni §4.5 includes the `μ`-weight twist in the classical `VB⁰` comparison;
§4.8 uses untwisted coherent coefficients and puts the Tate twists into the decomposition. Count
each twist once.

All proposed names lie under `AutomorphicBundles`; names in the text omit that common prefix.
Suggested module homes are `TauCeti/Geometry/Shimura/AutomorphicBundles/`, with `Principal`,
`Coefficients`, `Extensions`, `ClassicalForms`, `FourierJacobi`, `Hecke`, `Hilbert` and
`SiegelComparison` submodules. A functorial map API includes identity and composition laws with the
datum, level, base and coefficient hypotheses held fixed; these laws also test independence of proof
terms.

Layers are numbered 0–12 and targets k.n within them. Where a consumer names this roadmap's layers
by letter labels, they read: B0 = Layer 0, B1 = Layer 1, B1.general = Layer 2, B2 = Layer 3,
B2.general = Layer 4, B3 = Layer 5 (its gluing target B3.3 = 5.2 precedes the canonical extension
B3.2 = 5.3), B3.general = Layer 6 (B3.general.1a = 6.2), B3.Hilbert = Layer 7 (B3.Hilbert.0 = 7.1,
B3.Hilbert.0a = 7.2, B3.Hilbert.n = 7.(n+2)), B3.log = Layer 8, B3.BGG = Layer 9, B3.HT = Layer 10,
B4 = Layer 11 and B5 = Layer 12 (B5.1a = 12.2, B5.n = 12.(n+1) for n ≥ 2).

## Layer 0: coefficients, associated bundles and descent

This layer uses the shared coefficient group and filtration parabolic, fixes their coefficient
adapters and constructs algebraic and analytic descent. Associated bundles of torsors are constructed once, by fpqc descent (0.4),
and every later coefficient is an instance. The compact dual, its reflex flag and Borel embedding
come from ShimuraData Layer 3 and the analytic tower from ShimuraVarieties Layer 1. The central and
coefficient-field checks belong to the construction, before any weight is chosen.

### 0.1 The coefficient quotient Gᶜ

Construct `centralSplitQuotient`, the representation-factorization adapter for the algebraic
quotient `Gᶜ = G/Z_s` supplied by ShimuraData §4.9. Use that same quotient morphism and kernel,
where `Z_s` is the largest central `ℚ`-subtorus that splits over `ℝ` and has no nonzero `ℚ`-split
subtorus. When `Z(G)°` splits over a CM field, prove that this is Lan's minimal central subtorus
whose quotient has equal `ℚ`- and `ℝ`-split ranks. On the rational character module, complex
conjugation is then central in the splitting Galois group. Its positive eigenspace is Galois-stable;
after separating the trivial rational summands, its remaining part gives precisely the real-split,
rational-anisotropic torus. This comparison uses the CM hypothesis. Algebraic representations
factor through the quotient exactly when `Z_s` acts trivially. For `GL₂` this torus is trivial;
for `Res_{F/ℚ}GL₂` with F totally real of degree d its
dimension is `d−1`. The quotient retains central characters that an adjoint quotient would erase.

*Source:* [Milne90], II (2.1.4) and Remark 2.2(d), p.32, III §1, p.52; III §3, p.58;
[LanIntro], §5.3 Theorem 5.3.1, p.63.

The API:

- `centralSplitQuotient_quotient`: The adapter's morphism is ShimuraData §4.9's algebraic
  epimorphism `q:G→Gᶜ`, with its supplied kernel `Z_s`.
- `centralSplitQuotient_factor`: If `ρ|Z_s=1` there is a unique `ρᶜ` with `ρ=ρᶜ∘q`.
- `centralSplitQuotient_factor_iff`: An algebraic representation factors through q iff `Z_s` acts
  trivially.

*Needs:* ShimuraData §§4.2–4.3, 4.9 (type and centre hypotheses, shared central subtorus,
quotient morphism and kernel);
TauCetiRoadmap.ReductiveGroups Layers 1, 3, 4 and 6 (representations, quotients, character lattices
of tori, centre and central isogenies).
*Lean:* none; specified in the README only.

**Checks.**

- (computation) For `G=GL2/Q`, ranks of its centre over Q and R
  agree, so `Z_s=1` and `Gᶜ=G`.
- (non-example) For `G=Res(F/Q)GL2` with `[F:Q]>1` totally real,
  `Z_s` has dimension `[F:Q]−1`; replacing `Gᶜ` by G without a central condition admits forbidden
  coefficients.
- (degenerate) The trivial representation factors through `Gᶜ`
  and stays trivial.
- For `F=ℚ(∛2)` and `T=Res¹_{F/ℚ}G_m` with trivial `h`, the rational character module is the
  irreducible two-dimensional standard `S₃`-module. Thus `Z_s(T)=1`, while
  `T_ℝ≃Res_{ℂ/ℝ}G_m` has real split rank one and rational split rank zero. Lan's rank-removal
  torus is all of `T`. The norm-one unit `∛2−1` has infinite order and survives Milne's quotient;
  fibre-triviality in 0.2 remains a separate condition.

### 0.2 Ineffective stabilizers and coefficient descent

Prove `ineffectiveFibreDescent`. Separate the arithmetic group from its effective action on the
Hermitian domain. Check the action of its ineffective central kernel on every coefficient fibre
before descending the analytic bundle. For a finite tame quotient in characteristic zero, descent of
an equivariant locally free coefficient to the coarse space is equivalent to trivial stabilizer
actions on the fibres. An infinite arithmetic central kernel needs the separate effective-quotient
argument; a neat group can still contain nontrivial central units. Retain the stack coefficient
whenever the fibre-triviality or tame assumption fails. The finite-algebra descent theorem of
AlgebraicModuliForArithmeticGeometry §5.3 is used for finite level covers; the coefficient-sheaf
criterion here is proved on the tame local quotient presentations of
SchemeAndStackFoundations §1.23, with characteristic-zero averaging.

*Source:* [Milne90], III §8, pp.63–64.

*Needs:* 0.1 (`centralSplitQuotient`); AlgebraicModuliForArithmeticGeometry §5.3
`ArithmeticModuli.tame_finite_flat_descent` (finite-algebra descent); SchemeAndStackFoundations §1.23
(tame stacks and their local quotient presentations).
*Lean:* none; specified in the README only.

**Checks.**

- For a Hilbert datum a neat arithmetic subgroup can still contain infinitely many central units; no
  implication `neat⇒trivial` coefficient centre is used.

- For the trivial coefficient every ineffective central element acts trivially, so the effective-quotient descent recovers the structure sheaf.

- At a stack point with stabilizer `μ₂` in characteristic zero, its sign line has no locally free coarse descent; its square has trivial stabilizer character and does descend.

### 0.3 Hodge and opposite parabolic conventions

Construct `hodgeParabolicConvention`. Fix `μ_h(z)=h_ℂ(z,1)` acting by `z^(−p)` on `H^{p,q}`, with
`F^a=⊕_{p≥a}H^{p,q}`. Use ShimuraData §3.7's `filtrationParabolic`, its representation independence,
the supplied identity `P_H=P(μ_h⁻¹)` and Levi `Z_G(μ_h)`, on the compact dual of §§3.8–3.9.
The pointwise adapter uses Tau Ceti `TauCeti.Cocharacter.parabolic`; representability and Levi
theory are ReductiveGroups Layers 7–8. Construct the additional opposite-coset coefficient
comparison with `P_HT=P(μ_h)` and BCGP's left-coset flag. The comparison includes inversion of
left/right cosets and the required dual
coefficient. A sign choice for `μ` alone does not identify the two associated bundles. The
pointwise identities use a commutative Hopf algebra over a commutative ring and evaluate
on commutative algebras; they assert inversion and intersection, not representability or a Hodge
structure on an arbitrary Hopf algebra.

*Source:* [CS], §2.3, pp.669–671; [BCGP], §3.2.13–3.2.16, p.44; §4.8 before Remark 4.8.1, p.101;
[ConradLuminy], Theorem 4.1.7, pp.112–113 (the dynamic subgroups `P_G(λ)`, `U_G(λ)` and `Z_G(λ)`
of an affine group over a ring), and the proof of its part (1), p.113, where
`Z_G(λ) = P_G(λ) ∩ P_G(−λ)` is stated.

*Needs:* ShimuraData §§3.7–3.9 (parabolic of the Hodge filtration and compact dual); Tau Ceti
`TauCeti.Cocharacter.parabolic`, `TauCeti.Cocharacter.levi`, `TauCeti.Cocharacter.unipotent`;
Mathlib `AddMonoidAlgebra.mapDomainBialgHom`; TauCetiRoadmap.ReductiveGroups Layers 7–8;
TauCetiRoadmap.ReductiveGroupsPartII RG2.0a.3
(*deligne-torus*).
*Lean:* none; specified in the README only.

**Checks.**

- For GL2 homology type `(−1,0),(0,−1)`, the stabilizer preserves `F⁰`, whereas the opposite stabilizes
  the complementary line.
- (compatibility) the Levi `Z_G(μ)` is contained in `P(μ⁻¹)`, since a
  cocharacter and its inverse centralize the same points.
- (compatibility) the same Levi is contained in `P(μ)`; together
  with `hodgeParabolic_inf_hodgeTateParabolic` this pins the two parabolics as opposite.
- (computation) for `GL₂` with `μ(z) = diag(z, 1)` acting on
  `H^{−1,0} ⊕ H^{0,−1}`, conjugation by `μ(t)` multiplies the lower-left entry by `t⁻¹`; so `P(μ)`
  is the upper-triangular Borel and `P(μ⁻¹)` the lower-triangular one. A convention that takes
  `P(μ)` as the stabilizer of the Hodge filtration picks the wrong Borel. The nonidentity lower
  shear belongs to `hodgeParabolic` and not `hodgeTateParabolic`; the upper shear has the opposite
  memberships, on Hopf-coordinate `GL₂(ℚ)` points.

### 0.4 The linear associated-coefficient functor

Construct `associatedCoefficient`, the quasi-coherent module realization of the geometric
contracted product supplied by SchemeAndStackFoundations §1.16. Let `S₀` be a scheme, `G` a flat affine group scheme over `S₀` with
Hopf algebra `H`, `π : P → S` a right `G`-torsor over an `S₀`-scheme `S` for the fpqc topology, and
`ρ : G → GL(V)` a representation on a finite locally free `O_{S₀}`-module `V` (an `H`-comodule).
Define the associated bundle `P ×^G V` as the quasi-coherent `O_S`-module obtained by descending,
along `π`, the module `O_P ⊗ V` with the descent datum given by `(t, v) ∼ (tg, ρ(g)⁻¹ v)`. It is
finite locally free of the rank of `V`, and `π^*(P ×^G V) ≅ O_P ⊗ V` as `G`-equivariant modules.
The new comparison identifies the geometric contracted product of the total space of `V` with
the total space of this finite locally free module, using AlgebraicVectorBundles Layers L0B–L2.
Use the supplied fpqc descent equivalence along `π` (SchemeAndStackFoundations §1.1 and
AlgebraicModuliForArithmeticGeometry §3.1); the target here is its associated-coefficient
specialization and tensor coherence ([Milne90], III Lemma 3.1, p.58).

*Hypotheses.* `G` is flat and affine over `S₀` and `P` is locally trivial for the fpqc topology; no
smoothness of `G` is required. `V` is finite locally free, which makes `P ×^G V` finite locally
free; for an arbitrary comodule the construction gives a quasi-coherent module and no rank
statement.

*Source:* [Milne90], III Lemma 3.1, p.58, and Proposition 3.5, p.58.

The API:

- `associatedCoefficient_pullback`: `π^*(P ×^G V) ≅ O_P ⊗ V`, `G`-equivariantly.
- `associatedCoefficient_trivial`: for the trivial torsor `G ×_{S₀} S` the associated bundle is
  `O_S ⊗ V`.
- `associatedCoefficient_map`: a `G`-equivariant map `u : V → W` induces `P ×^G u`, with identity and
  composition laws.
- `associatedCoefficient_tensor`: tensor products, duals and the unit are preserved by canonical
  isomorphisms.
- `associatedCoefficient_baseChange`: formation commutes with base change along `S′ → S`.
- `associatedCoefficient_rank`: `P ×^G V` is locally free of rank `rk V`.

*Needs:* SchemeAndStackFoundations §§1.1, 1.15 and 1.16 (fpqc descent, `Groups.IsTorsor`, contracted
products); AlgebraicVectorBundles Layers 2, 3 and 4 (the labels L0B–L2: finite locally free sheaves,
polynomial operations, linear schemes);
AlgebraicModuliForArithmeticGeometry §3.1 (`spaceFpqcQuasicoherentDescent`); Tau Ceti
`TauCeti.CommHopfAlgCat.isPullback_fppfQuotientTorsor`.
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) the trivial one-dimensional representation gives
  `O_S`.
- (computation) for `G = 𝔾_m`, `P = Isom(O_S, 𝓛)` the frame torsor of
  a line bundle `𝓛` with `η·g = η ∘ g`, and the character `χ(g) = g`, the map `[η, v] ↦ η(v)`
  identifies `P ×^G χ` with `𝓛`, and `χ⁻¹` gives `𝓛^∨`. A construction with `(t, v) ∼ (tg, ρ(g) v)`
  exchanges the two answers.
- (compatibility) over `S = Spec k` with the trivial torsor,
  `P ×^G V` is the underlying vector space of `V`; for the nontrivial line bundle `𝓛 = O(1)` on `ℙ¹`
  the weight-one and weight-zero characters, which have the same underlying space, give `O(1)` and
  `O`, so the bundle depends on `ρ` and not only on `V`.

### 0.5 Equivariant coefficients on the compact dual

Construct `compactDualCoefficient`. Over the actual coefficient field L, let V be a
finite-dimensional algebraic representation of `P_Hᶜ`. Define its `Gᶜ`-equivariant bundle on the compact
dual by `Gᶜ×^{P_Hᶜ}V`, using `(g,v)∼(gp,ρ(p)⁻¹v)`. Allow parabolic representations with nontrivial
unipotent action as well as representations factoring through the Levi. Supply morphisms,
tensor/dual/unit identifications and pullback. On the `GL₂` flag the tautological character gives
`O(−1)`; its inverse gives O(1).

*Source:* [Milne90], III §2, Remark 2.3(a), pp.54–56.

The API:

- `compactDualCoefficient_fibre`: At the base flag the P-equivariant fibre is V with action `ρ`.
- `compactDualCoefficient_inflate`: The coefficient for an M representation equals that for its
  inflation to P.
- `compactDualCoefficient_tensor`: Associated coefficients preserve tensor products, duals and the
  tensor unit.
- `compactDualCoefficient_map`: For a Pᶜ-equivariant linear map `u:V→W` over the fixed coefficient
  field, the induced map sends [g,v] to [g,u(v)] on the associated compact-dual bundles.
- `compactDualCoefficient_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `compactDualCoefficient_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the induced
  map of v∘u is the composite of the induced map of v with the induced map of u; all datum, level,
  field and model hypotheses remain fixed.

*Needs:* 0.1 (`centralSplitQuotient`); 0.3 (`hodgeParabolicConvention`); ShimuraData §3.9
(compact dual over the reflex field); AlgebraicModuliForArithmeticGeometry §3.1 (`spaceFpqcQuasicoherentDescent`); 0.4
(`associatedCoefficient`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The trivial one-dimensional representation yields
  `O_X̌`.
- (compatibility) For `G=GL2/L` and P the stabilizer of `Le₁`, the
  contracted-product bundle for `χ(p)=a` when `pe₁=ae₁` is `O_(P¹)(−1)`, via `[g,v]↦vge₁`; the inverse
  character `χ⁻¹` gives `O_(P¹)(1)`. The cohomological Hodge convention must declare which of these
  characters is used.
- (non-example) The standard P representation with a
  nontrivial upper-triangular unipotent action is not isomorphic as P-module to its associated
  graded inflation.

### 0.6 The analytic filtration torsor

Construct `homogeneousHodgeTorsor`. Pull the compact-dual `P_Hᶜ`-torsor back along the actual Borel
embedding `X→X̌`. Its quotient by the unipotent radical is the torsor of graded Hodge frames. Give the
compatible action and associated coefficient identification. A connection on the full group torsor
does not automatically give a flat connection on this filtration reduction.

*Source:* [CS], §2.3, p.670.

The API:

- `homogeneousHodgeTorsor_filtered_frames`: A point is a tensor-compatible frame identifying the
  reference and varying filtrations.
- `homogeneousHodgeTorsor_graded`: The U quotient parametrizes individual frames of the graded
  pieces.
- `homogeneousHodgeTorsor_pullback_coefficient`: Associating a P coefficient to this torsor is the
  Borel pullback of its compact-dual bundle.

*Needs:* 0.5 (`compactDualCoefficient`); ShimuraVarieties §P.3 (Borel embedding and homogeneous variation).
*Lean:* none; specified in the README only.

**Checks.**

- (computation) At the reference point the torsor has its
  reference frame.
- (compatibility) For the symplectic standard representation
  the associated filtration is the Hodge exact sequence.
- (non-example) Two filtered frames differing by a nonidentity
  unipotent element have the same graded frame, but remain distinct filtered frames.

### 0.7 Analytic arithmetic-quotient coefficients

Construct `analyticCoefficient`. For the actual arithmetic quotient of X, descend the Borel-pulled
homogeneous coefficient through the effective group. Require a torsion-free effective action and
trivial action of the ineffective kernel on fibres, or retain the equivariant stack formulation.
Obtain its holomorphic bundle structure from the Borel embedding and coefficient, rather than from a
quotient of smooth spaces alone.

On an adelic component write the coefficient as `Γ ∖ (G(ℝ) × V) / K_∞`, with `(g,v)·k=(gk,ρ(k)⁻¹v)`. Its
holomorphic structure is the one induced by the compact-dual coefficient, with the same
ineffective-kernel descent condition.

*Source:* [HarrisBundles], Entire note, pp.1–2.

The API:

- `analyticCoefficient_local_trivial`: A small quotient chart identifies the coefficient with its
  holomorphic product bundle.
- `analyticCoefficient_section_equiv`: Sections correspond to equivariant functions under the
  diagonal fibre relation.
- `analyticCoefficient_change_frame`: Changing the frame conjugates the transition cocycle and
  preserves the descended bundle.
- `analyticCoefficient_map`: An equivariant morphism u between the supplied compact-dual
  coefficients descends on each effective analytic quotient; in a compatible frame it sends the
  class of (x,v) to (x,u(v)).
- `analyticCoefficient_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `analyticCoefficient_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the induced map
  of v∘u is the composite of the induced map of v with the induced map of u; all datum, level, field
  and model hypotheses remain fixed.

*Needs:* 0.2 (`ineffectiveFibreDescent`); 0.6 (`homogeneousHodgeTorsor`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The trivial representation gives the holomorphic
  structure sheaf on `Γ_eff\X`.
- (non-example) The `−1` stabilizer acts by `−1` on an odd-weight GL2
  coefficient, so that coefficient does not descend to the coarse quotient unless that stabilizer is
  removed.
- (characterisation) The local rank equals dim V, independent of
  the arithmetic component.

### 0.8 Sections as equivariant functions

Prove `sectionsEquivariant`. Identify sections of the associated bundle of a right P-torsor T with
coefficient-valued functions satisfying `f(tp)=ρ(p)⁻¹f(t)`. In a local frame on a left arithmetic
quotient this becomes `f(γx)=J(γ,x)f(x)`, where `J(gh,x)=J(g,hx)J(h,x)`. Establish the identifications
with their regular or holomorphic hypotheses, and their compatibility with coefficient maps and
frame changes.

*Source:* [HarrisBundles], p.1, equation (1) and its consistency check.

*Needs:* 0.5 (`compactDualCoefficient`); 0.7 (`analyticCoefficient`).
*Lean:* none; specified in the README only.

**Checks.**

- Noncommuting fibre maps distinguish this relation from the wrong product order.

- For the trivial representation the equivariant functions are exactly functions on the base.

- On a line-frame torsor the weight-one relation is `f(tu)=u⁻¹f(t)`; changing a frame by `u=2` changes its coordinate by `1/2`, not `2`.

### 0.9 Descent over the coefficient field

Construct `coefficientGaloisDescent`. For a finite Galois splitting extension L/E, descend the
equivariant coefficient using its actual semilinear transport maps and cocycle. Tensor, dual and
base-extension operations commute with this descent. A highest weight descends only with the
representation's Galois datum; use its stabilizer field where necessary. In an embedding-labelled
example a parallel tensor survives permutation of factors, whereas a nonparallel label is not
automatically defined over E.

*Source:* [Milne90], III §5, Theorem 5.1, p.61.

The API:

- `coefficientGaloisDescent_base_change`: The descended coefficient tensored with L is the original
  J with its given descent maps.
- `coefficientGaloisDescent_unique`: Morphisms over E are exactly L-morphisms compatible with all
  `d_σ`.
- `coefficientGaloisDescent_associate`: Descent commutes with association to a descended principal
  torsor.
- `coefficientGaloisDescent_map`: A coefficient morphism commuting with the actual semilinear Galois
  descent isomorphisms descends uniquely; its base change is the supplied split-coefficient
  morphism.
- `coefficientGaloisDescent_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `coefficientGaloisDescent_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the
  induced map of v∘u is the composite of the induced map of v with the induced map of u; all datum,
  level, field and model hypotheses remain fixed.

*Needs:* AlgebraicModuliForArithmeticGeometry §3.1 (`spaceFpqcQuasicoherentDescent`); 0.5
(`compactDualCoefficient`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For `L=E` and the identity datum descent
  returns J.
- (computation) For a real quadratic F split by L/E, the
  split tensor of the two embedding-labelled Hodge lines with equal exponent r admits the
  factor-swap descent isomorphism; applying the nontrivial permutation twice is identity. Retain the
  actual descent datum of the underlying HB family.
- (non-example) For a real quadratic F and weight
  (k1,k2) with `k1≠k2`, the nontrivial embedding permutation does not fix the label; it cannot be
  descended by declaring all `d_σ` identities.

### 0.10 Algebraic and analytic coefficient descent

Prove `geometricAnalyticCoefficients`. Compare the analytification of the actual algebraic
associated coefficient with the holomorphic bundle constructed from the same torsor and
representation. The comparison respects equivariant sections and tensor maps. Prove it by descent on
the named torsor charts; no assertion of coherent GAGA for a nonproper open variety is needed.

*Source:* [Milne90], III §3, Lemma 3.1 and Propositions 3.2–3.5, pp.58–59.

*Needs:* 0.9 (`coefficientGaloisDescent`); 0.7 (`analyticCoefficient`); ComplexComparisonPartII C0
(`CoherentAnalytification`, `coherentPullbackOperations`).
*Lean:* none; specified in the README only.

**Checks.**

- The comparison transports the same frame factor, not merely an isomorphic unfiltered smooth
  bundle.

- The unit coefficient compares with the holomorphic structure sheaf, with identity on the constant section `1`.

- For a line-frame torsor, analytifying the dual character gives the dual holomorphic line, and evaluation against the original line agrees with analytifying evaluation.

### Examples

- For `G = GL₂` over `ℚ` the centres over `ℚ` and `ℝ` have the same split rank, so `Z_s = 1` and
  `Gᶜ = G`; for `Res_{F/ℚ} GL₂` with `[F : ℚ] = d` totally real, `Z_s` has dimension `d − 1` (0.1).
- On the `GL₂` flag `ℙ¹`, with `P` the stabilizer of `L e₁` and `χ(p) = a` when `p e₁ = a e₁`, the
  contracted product for `χ` is `O(−1)` and for `χ⁻¹` is `O(1)` (0.5); the cohomological Hodge
  convention declares which character is used.
- The stabilizer `−1` of `SL₂(ℤ)` acts by `(−1)^k` on the weight-`k` coefficient, so odd weights do
  not descend to the coarse quotient (0.7).

### Dependencies

ShimuraData Layer 3 and §4.9; ShimuraVarieties Layer 1; SchemeAndStackFoundations Layer 1;
AlgebraicModuliForArithmeticGeometry §§3.1, 5.3; ComplexComparisonPartII C0; Tau Ceti dynamic
parabolics and fppf quotients.

## Layer 1: canonical principal bundles of Hodge and abelian type

Begin with the actual Hodge-type universal family and its degree-one comparisons. Finitely many
tensors specify the group, absolute Hodge theory transports those tensors, and their de Rham frames
construct the torsor. The filtration reduction, the special-point normalization and independence of
the symplectic embedding identify its canonical rational model. Connected central-isogeny descent
supplies the abelian-type extension.

### 1.1 Reductive groups as tensor stabilizers

Prove `finiteTensorStabilizer`. For a faithful representation of a reductive group in characteristic
zero, choose finitely many mixed tensors whose scheme-theoretic pointwise stabilizer is exactly the
group. Include duals and the stated Tate-coordinate convention. Stabilizing a line up to scalar is a
weaker condition and does not provide the tensor-preserving frame torsor used here. The target
covers reductive groups that need not be connected, as in Deligne's Proposition 3.1(c). The pinned
predicate `TauCeti.reductiveCommHopfAlgProperty` expresses smoothness, geometric connectedness and
the absence of nontrivial connected normal smooth unipotent subgroups over an algebraic closure, so
`finiteTensorStabilizer` in `Suggested.lean` states the connected case; the disconnected case is
not statable at the pins and is specified here only.

*Source:* [Deligne], §3 Proposition 3.1(a–c), pp.22–23; [CS], §2.3, p.667.

*Needs:* Tau Ceti comodule representations (`TauCeti.Algebra.AlgebraicGroup.Representation`) and
linear reductivity (`TauCeti.Algebra.AlgebraicGroup.LinearlyReductive`).
*Lean:* `finiteTensorStabilizer`, using `mixedTensorBaseChange` and `mixedTensorAction`.
The mixed tensors are finite sums of tensor words in a vector space and its dual. One finite
family over the ground field cuts out the represented group over every commutative coefficient
algebra, including nonreduced algebras; this is scheme-theoretic pointwise tensor stabilization.

**Checks.**

- For `GSp(V,ψ)` include the similitude/Tate line; requiring `ψ` to be fixed in `V∨⊗V∨` alone cuts out Sp,
  not GSp.

- For `GL(V)` the empty set of additional defining tensors has stabilizer `GL(V)`; adding an arbitrary chosen vector would shrink it.

- For a nondegenerate form, fixing its line permits similitudes whereas fixing its value excludes a transformation whose multiplier differs from `1`.

### 1.2 Absolute Hodge tensors in abelian families

Construct `absoluteHodgePropagation` by applying ShimuraVarieties §7.0i
`TauCeti.Shimura.abelian_absolute_hodge`, including its family form. Fix a Hodge-type
symplectic embedding and a neat level with its universal abelian family over a smooth connected
complex component. Apply the supplied transport to 1.1's finite
rational defining tensors in the universal abelian family's degree-one realizations, duals
and Tate lines. Identify the transported tensors with the defining family on each conjugate
complex fibre. Retain horizontal algebraic de Rham and compatible Betti and étale sections,
tensor relations, and identity/composition of transport. 1.3 constructs their additional
descent over the canonical reflex field. The abelian absolute-Hodge theorem and its family
propagation are supplied by §7.0i.

*Source:* [Deligne], Main Theorem 2.11, p.19; Principle B, Theorem 2.12, p.20, and Theorem 2.15,
p.21; Proposition 6.1, pp.41–42; [CS], §2.3 Lemma 2.3.2, pp.668–669.

*Needs:* 1.1 (`finiteTensorStabilizer`); ShimuraVarieties §7.0i
(`TauCeti.Shimura.abelian_absolute_hodge`, including its family form); ShimuraVarieties §5.0
(the chosen Hodge-type universal family); PELModuli M1.7 (the moduli problem `M_H` and its universal family), M5.2 (the Siegel moduli `A_{g,D,n}`);
AbelianSchemesAndArithmeticModuli §§A4.1, A4.3 and A4.4 (`AbelianTate`, `AbelianH1dR` with its Hodge
sequence and Gauss–Manin connection, `exteriorCohomology`).
*Lean:* none; specified in the README only.

**Checks.**

- Algebraic endomorphisms and polarization tensors of a CM elliptic curve satisfy the statement; no
  integral Hodge conjecture is used.

- The tensor unit is absolute Hodge and all its realization maps send `1` to `1`.

- Parallel transport of the identity endomorphism of relative `H¹` remains the identity in all three realizations; a fibrewise Hodge class without horizontal transport is not covered by the propagation assertion.

### 1.3 Descended Hodge-tensor realizations

Construct `hodgeTensorRealizations`. For a Hodge-type datum with a chosen symplectic embedding and
sufficiently small level, let A/S be the universal abelian scheme over the canonical reflex field E.
Realize the finite defining family of rational Hodge tensors in `H=H₁(A)=(R¹π_*)∨` and its Betti,
étale and de Rham tensor constructions, including Tate twists. The de Rham tensors are horizontal,
lie in the required filtration and descend to E using arithmetic Galois invariance and
absolute-Hodge comparison. The standard homology module is the dual of relative `H¹` and carries the
declared Tate lines. The realizations preserve the tensor relations defining `Gᶜ`.

*Source:* [CS], Lemmas 2.3.1–2.3.2, pp.668–669; [AG], §3.3; §3.5, pp.418–422.

The API:

- `hodgeTensorRealizations_horizontal`: The de Rham defining tensors satisfy `∇sα,dR=0`.
- `hodgeTensorRealizations_compare`: The Betti–de Rham and Betti–étale comparisons send each `sα` to
  its named realization, with the same Tate normalization.
- `hodgeTensorRealizations_galois`: After base change to Ebar the named tensor sections are fixed by
  Gal(Ebar/E), hence descend to E.

*Needs:* 1.1 (`finiteTensorStabilizer`); 1.2 (`absoluteHodgePropagation`);
AbelianSchemesAndArithmeticModuli §§A4.1, A4.3 and A4.4 (`AbelianTate`, `AbelianH1dR` with its Hodge
sequence and Gauss–Manin connection, `exteriorCohomology`); PELModuli M1.7 (fine-level universal abelian
families); ShimuraVarieties §§5.0 and 5.13 (the rational Siegel moduli with their universal families, and
the Siegel canonical model); ShimuraVarieties §§8.1–8.4 and 8.8 (the canonical finite étale tower and
Hecke spans over the reflex field, in the abelian-type lane).
*Lean:* none; specified in the README only.

**Checks.**

- (compatibility) An algebraic endomorphism of A acts
  compatibly in all three degree-one realizations.
- (characterisation) The polarization tensor is valued
  in the specified Tate line; ignoring that line changes GSp to Sp.
- (degenerate) Adding a zero tensor does not change the
  simultaneous stabilizer or the descended frame torsor.

### 1.4 The tensor-preserving de Rham frame torsor

Construct `tensorFrameTorsor`. Define the de Rham frame functor by tensor-preserving isomorphisms
`η:V⊗O→H_dR`. The right action is `η·g=η∘g`. Prove representability and local nonemptiness from the
tensor comparison, then identify it as the relevant principal torsor. Being a closed subfunctor of
an isomorphism scheme by itself proves neither local nonemptiness nor the torsor property.

*Source:* [AG], Proposition 3.5.1, pp.421–422; [CS], §2.3, p.670.

The API:

- `tensorFrameTorsor_frame`: A T point is an invertible frame of H carrying every reference tensor
  to its de Rham realization.
- `tensorFrameTorsor_right_action`: `η·g=η∘g`, and `T×G→T×_S T` is an isomorphism.
- `tensorFrameTorsor_coefficient`: T×^G V identifies with `H_dR` for the chosen faithful coefficient.

*Needs:* 1.1 (`finiteTensorStabilizer`); 1.3 (`hodgeTensorRealizations`); 0.1
(`centralSplitQuotient`).
*Lean:* none; specified in the README only.

**Checks.**

- (computation) For a constant tensor-equipped bundle `V⊗O_S`,
  identity is a global frame and `T≃G×S`.
- (non-example) For a polarization with a separately varying similitude
  line, the correct tensor frame group is GSp; fixing the alternating form with no Tate line
  incorrectly yields Sp.
- (characterisation) An isomorphism frame exists only between
  equal-rank modules and must preserve all tensors, not just the polarization.

### 1.5 The filtered frame reduction

Construct `filtrationReduction`. Construct the equivariant filtration map from the tensor frame
torsor to the reflex-field compact dual. Over a field where the reference parabolic is defined,
identify its inverse image with a `P_Hᶜ`-reduction and its unipotent quotient with graded frames. The
reflex flag can have no rational point, so do not choose a reference filtration over E without a
hypothesis; nonsplit flag forms test this distinction.

*Source:* [CS], §2.3, pp.669–671.

The API:

- `filtrationReduction_flag_map`: `γ(ηg)=g⁻¹γ(η)` in the chosen right-torsor convention.
- `filtrationReduction_parabolic_fibre`: After choosing the reference flag over L, its inverse image
  is exactly the tensor-preserving filtered frames.
- `filtrationReduction_levi`: Quotienting the filtered-frame torsor by U identifies frames of `gr_F H`
  individually.

*Needs:* 1.4 (`tensorFrameTorsor`); 0.6 (`homogeneousHodgeTorsor`); ShimuraData §3.9
(compact dual over the reflex field).
*Lean:* none; specified in the README only.

**Checks.**

- (compatibility) For the standard Siegel family `γ` records the
  Hodge subbundle, with its actual Lagrangian condition.
- (degenerate) For a rank-zero coefficient the induced filtration
  is zero, even though the principal datum remains the same.
- (non-example) For the quaternionic Shimura curve of the
  division algebra `B=(−1,3)/Q`, the compact dual is the Severi–Brauer conic of B and has no Q-point;
  the rational `γ:Π→X̌_Q` does not furnish a section Spec `Q→X̌_Q`. B is split over R, while 3 is not a
  norm from Q(i), so this tests an actual nonsplit flag form.

### 1.6 Canonical principal bundles of Hodge type

Prove `hodgeCanonicalPrincipalBundle`. For a Hodge-type Shimura datum in characteristic zero,
construct the canonical Gᶜ-principal bundle over the reflex canonical model, its filtration map, its
full-group flat connection and its Hecke tower maps. Compare with the analytic torsor and impose the
CM-period normalization at special points. The integral tensor-frame construction at a particular
good prime is additional model-specific work, not an all-prime consequence.

*Source:* [Milne90], III §3, p.58; Theorem 4.3, pp.59–60; Example 4.4(a), p.60; [AG], §3.5,
Proposition 3.5.1 and proof, pp.421–422.

*Needs:* 1.4 (`tensorFrameTorsor`); 1.5 (`filtrationReduction`); ShimuraVarieties §§4.1–4.4, 4.7 and
4.11 (special points and reciprocity: the Artin convention, reflex norms, finite-level reciprocity, the
canonical-model condition, existence and density of special points, Hecke translation over the reflex
field).
*Lean:* none; specified in the README only.

**Checks.**

- In the Siegel case the associated standard homology coefficient is the dual relative `H¹dR` with
  Gauss–Manin connection.

- The filtration reduction for the Siegel family has the rank-`g` Hodge subbundle of its rank-`2g` standard realization.

- At a CM point the comparison is the specified period-torsor comparison; changing it by an arbitrary scalar is not a second normalized canonical model.

### 1.7 Independence of symplectic embedding

Prove `embeddingIndependence`. Compare the canonical principal bundles obtained from two faithful
symplectic embeddings of the same Hodge-type datum. Use a common tensor realization and tensor
projectors to produce the canonical comparison. Check its cocycle for three embeddings and
compatibility with filtration, connection, Hecke maps and CM normalization.

*Source:* [CS], Remark 2.3.3; Lemma 2.3.4, pp.669–670; [AG], §3.5, proof of Proposition 3.5.1,
p.422.

*Needs:* 1.6 (`hodgeCanonicalPrincipalBundle`); 1.3 (`hodgeTensorRealizations`); 1.1
(`finiteTensorStabilizer`).
*Lean:* none; specified in the README only.

**Checks.**

- Adding a second faithful representation gives the same principal torsor, with the expected second
  associated module.

- Comparing an embedding with itself gives the identity tensor-frame map.

- For three embeddings, the comparison from the first to the third is the composite through the second, also on the Hodge filtration and the CM fibre.

### 1.8 The special-point normalization

Prove `cmPrincipalNormalization`. At a special point identify the principal-bundle fibre with the
corresponding CM period torsor. Verify reciprocity compatibility with the actual special-point
transport. This fixes the canonical rational model and comparison isomorphisms; it does not supply a
preferred frame, a numerical period or a trivialization of the period torsor.

*Source:* [Milne90], III Theorem 4.1, p.59; Example 4.2(b), p.59; Remark 4.5, p.60.

*Needs:* 1.6 (`hodgeCanonicalPrincipalBundle`); ShimuraVarieties §§4.1–4.4 (special points and
reciprocity: the Artin convention, reflex norms, finite-level reciprocity, the canonical-model
condition).
*Lean:* none; specified in the README only.

**Checks.**

- Changing an Artin convention must invert the reciprocity map in both the variety and the fibre
  normalization.

- For the unit associated coefficient the special-point comparison fixes `1`.

- A nontrivial CM character has a period-torsor line with its reciprocity action; the normalization does not choose a nonzero rational vector in that line.

### 1.9 Canonical principal bundles of abelian type

Prove `abelianCanonicalPrincipalBundle`. For abelian-type data satisfying Milne II (2.1), including
that `Z(G)°` splits over a CM field, pass from Hodge-type data through the
stated connected central-isogeny and finite-quotient constructions. Descend the bundle, filtration,
connection and tower maps, checking that the quotient kernel acts trivially on the coefficient
fibres. Compatibility with connected-component transport is part of the construction.

*Source:* [Milne88], §7, Lemmas 7.1–7.3 and Proposition 7.4, pp.29–31; [Milne90], III §4, Theorems
4.1/4.3 and Remark 4.5(ii), pp.59–60.

*Needs:* 1.6 (`hodgeCanonicalPrincipalBundle`); 1.7 (`embeddingIndependence`); 1.8
(`cmPrincipalNormalization`); 0.2 (`ineffectiveFibreDescent`); ShimuraVarieties Layer 6 (connected and
abelian-type canonical models).
*Lean:* none; specified in the README only.

**Checks.**

- A connected abelian-type cover with a finite central kernel does not descend a coefficient on
  which that kernel acts nontrivially.

- A cover with trivial kernel gives the original Hodge-type canonical torsor and maps.

- For a central kernel of order two the unit and the square of a sign character pass the fibre test, while the sign character itself fails.

### 1.10 Hecke pullback of the canonical torsor

Prove `principalHeckePullback`. Along the supplied finite étale arithmetic level maps and Hecke
translations, construct the canonical isomorphisms between the pulled-back principal bundles. They
preserve the filtration map, full-group connection and special-point normalization, and satisfy
identity and composition laws. Trace on coherent sections is a separate Layer 12 operation.

*Source:* [Milne90], III Proposition 2.1(a), p.55; Proposition 3.2, p.58; Remark 4.5(i–ii), p.60.

*Needs:* 1.9 (`abelianCanonicalPrincipalBundle`); ShimuraVarieties Layer 1 (the analytic tower, level
maps and Hecke translations); ShimuraVarieties §§8.1–8.4 and 8.8 (the canonical finite étale tower and
Hecke spans over the reflex field, in the abelian-type lane).
*Lean:* none; specified in the README only.

**Checks.**

- A pair of Hecke pullbacks composes to their product after passing to a level where both are
  defined.

- The identity level map induces the identity on every tensor frame.

- On the standard Siegel coefficient the map is the isogeny-induced de Rham pullback, preserving the Hodge subspace; it is not multiplication by the degree of the Hecke span.

### Examples

- For the Siegel datum the polarization tensor takes values in the Tate line; forgetting that line
  replaces `GSp` by `Sp` (1.4).
- For the quaternionic Shimura curve of the division algebra `(−1, 3)/ℚ` the compact dual is the
  Severi–Brauer conic, which has no rational point; the filtration map exists without a rational
  reference filtration (1.5).

### Dependencies

Layer 0; AbelianSchemesAndArithmeticModuli A4; PELModuli M1.7, M5.2; ShimuraVarieties Layers 1, 4–6, 8;
ShimuraData Layer 3.

## Layer 2: canonical principal bundles for general data

The general-data route first algebraizes the complex standard principal bundle and its structures,
then uses conjugation of connected Shimura data and its principal-automorphism argument. The
adjoint second-jet realization and the rank-one rational-point reduction precede continuous
effective descent. For full pure data assume Milne II (2.1), including the CM-split-centre condition;
the connected semisimple construction has no additional centre condition. This is a
characteristic-zero construction without a universal abelian family.

### 2.1 Algebraization of the complex standard principal bundle

Construct `generalComplexStandardPrincipalBundle`. For a connected Shimura datum with semisimple
`G`, construct on its sufficiently small arithmetic complex tower an algebraic `G_ℂ`-torsor whose
analytification is `Γ∖(X⁺×G(ℂ))`. Equip it with the algebraic integrable flat connection, connected
Hecke symmetries and an equivariant algebraic map to the compact dual, comparing all structures
with their homogeneous analytic versions. Use the right-torsor convention of 0.4, converting
Milne's left action by inversion. Formation respects level maps, central covers and products.

Supply the algebraization step of Milne's Proposition 3.2 within this target. For a `ℚ`-simple
adjoint factor with Baily–Borel boundary of codimension at least three, prove the bundle
algebraization and full-faithfulness assertions of Lemma 3.3 on that compactification. Apply them
to a faithful coefficient, its finite defining tensors and its first-jet sequence. The holomorphic
connection splitting becomes algebraic, and its integrability and tensor compatibility follow by
faithful analytification. The tensor-frame scheme is the algebraic torsor. Algebraize the adjoint
Hodge filtration and its subbundle maps by the same comparison; Proposition 2.4's flag universal
property then gives Proposition 3.5's algebraic compact-dual map. Hecke maps are algebraic by the
fully faithful comparison on the corresponding level covers.

For boundary codimension two, use Milne's totally real auxiliary restriction of scalars with
boundary codimension at least three, pull its faithful coefficient and filtration back to the
original Shimura variety, and algebraize the defining tensors and maps there by Lemma 3.3(b).
For the remaining codimension-one simple factors, the group is of modular-curve type; use the
universal elliptic curve and its algebraic Gauss–Manin connection and Hodge line, with the central
cover comparison. Products and finite central covers assemble the semisimple result. These
codimension comparisons and the auxiliary embedding are assertions of this target on the named
Shimura compactifications, rather than an invocation of nonproper GAGA for an arbitrary variety.

*Source:* [Milne88], Proposition 2.4, p.12; Propositions 3.1–3.2, Lemma 3.3 and Proposition 3.5,
pp.15–17.

*Needs:* 0.4, 0.6–0.7, 1.1, 1.4–1.6 (tensor frames and the elliptic case);
ShimuraVarieties Layers 1–2 (arithmetic towers, algebraic datum maps and Baily–Borel boundary);
ShimuraData §§3.1, 3.7 and 3.8 (variations, the Hodge-filtration parabolic and the compact dual);
ComplexComparisonPartII C0, C2 (coherent analytification and projective GAGA);
AbelianSchemesAndArithmeticModuli §A4.3 (elliptic Gauss–Manin connection).
*Lean:* none; specified in the README only.

**Checks.**

- For a compact arithmetic quotient the boundary is empty and projective GAGA algebraizes the
  coefficient, defining tensors, connection splitting and flag map.
- For a codimension-two boundary, the auxiliary totally real embedding supplies algebraization;
  full faithfulness alone would only algebraize maps between already algebraic bundles.
- For `SL₂` and its modular-curve tower the boundary has codimension one; the construction is the
  elliptic de Rham frame torsor with Gauss–Manin and its actual Hodge line.
- For `σ∈Aut(ℂ)` the resulting torsor, connection and flag map admit algebraic base change by
  `σ`; a merely holomorphic torsor has no such field-automorphism base change.

### 2.2 Conjugation of connected principal bundles

Prove `connectedPrincipalConjugation`. Fix a connected datum (G,X) with G semisimple simply
connected, `σ∈Aut(ℂ)`, and a special point x. Construct the algebraic isomorphism from the σ-conjugate
connected standard principal bundle to that of the transported datum, normalized by the period
torsor at x. Preserve the compact-dual map, flat connection and connected Hecke-group action. Under
Layer 7's conjugate-datum identification the comparison is independent of auxiliary choices. Use the
rank-one reduction and faithful adjoint-jet realization below to prove that the normalization
controls principal automorphisms.

*Source:* [Milne88], Theorem 3.10 and Corollary 3.11, pp.18–20.

*Needs:* 2.1 (`generalComplexStandardPrincipalBundle`);
1.9 (`abelianCanonicalPrincipalBundle`); ShimuraVarieties §§7.5, 7.8, 7.9 and 7.10 (conjugation of
connected Shimura data: the marked conjugated datum, the marked comparison, its completed symmetry and
its independence of the marked point); 2.4 (`generalConnectedReduction`).
*Lean:* none; specified in the README only.

**Checks.**

- The normalized isomorphism is unique with all the stated equivariance/connection conditions.

- For `σ=id` the normalized transport is the identity on the connected principal bundle.

- Applying an associated adjoint representation intertwines the transported connection and second-jet action; an arbitrary pointwise torsor isomorphism need not do so.

### 2.3 The adjoint bundle and second jets

Prove `adjointJetRealization`. Realize the adjoint coefficient faithfully inside the second jets of
the tangent bundle in the connected conjugation argument. Prove equivariance and the induced
restriction on principal automorphisms. Use the corrected order-two injection in Milne's Lemmas
9.3–9.4; an order-one tangent realization and the withdrawn Harris 1984 assertion do not replace it.

*Source:* [Milne88], §9 Lemmas 9.3–9.4, pp.33–34.

*Needs:* 2.1 (`generalComplexStandardPrincipalBundle`);
ShimuraData §§3.8–3.9 (compact dual); ShimuraVarieties §§7.5 and 7.8 (conjugation of connected
Shimura data: the marked conjugated datum and the marked comparison).
*Lean:* none; specified in the README only.

**Checks.**

- First-order tangent data alone are not asserted to give this injection.

- For the identity group element the second-jet action is identity on both first and second order parts.

- On the compact dual `ℙ¹`, in the affine coordinate near `0`, the Möbius map `z↦z/(cz+1)` fixes `0` and has derivative `1` there, but quadratic coefficient `−c`. The second jet distinguishes it from identity when `c≠0`.

### 2.4 The general connected bundle reduction

Prove `generalConnectedReduction`. Reduce the connected principal-bundle conjugation theorem to
`type-A₁` subdata after the prescribed totally real auxiliary extension. Separate algebraic-group
generation in Lemma 9.5 from generation of rational points in Lemma 9.2. Work with a connected
Shimura datum with `G` semisimple simply connected and `G^ad ℚ`-simple, writing `G = Res_{F/ℚ} H`
for `F` totally real and `H` absolutely almost simple. The transport homomorphism
`r_x : G(ℚ) → G(ℂ)` is the one obtained from the normalized flat principal-bundle transport.
Realize its adjoint representation in the second jets of the compact-dual tangent bundle; the
automorphic-sub-bundle realization makes it continuous in the complex topology (Lemma 9.3).
After a totally real enlargement splitting the special torus over a quadratic extension, the
algebraic adjoint map agrees with the ordinary adjoint action on the `type-A₁` subgroups `H_α`.
Lemma 9.5 gives algebraic-group generation, and hence agreement of the adjoint maps.

The remaining difference `γ(g) = r_x(g)g⁻¹` is a central homomorphism. Use generation of `G(ℚ)`
by the rational points of special tori (the result invoked in Lemma 9.2), not simplicity of
`G(ℚ)/Z(ℚ)` for arbitrary `G`. For an element in a special torus, enlarge the totally real
field again so that the torus lies in a reductive `type-A₁` subgroup `G_α` isotropic at a finite
prime. The auxiliary subgroup has the simple rational central quotient used in Lemma 9.2;
functoriality of the central difference then kills the element. This proves `r_x(g) = g`. The
special-torus generation, auxiliary `type-A₁` embedding and local-isotropy steps are proof
obligations of this target with the hypotheses above, not unnamed hypotheses of its conclusion.
Do not invoke the stronger rational-point assertion in §8.1, which its footnote leaves conjectural.

*Source:* [Milne88], §9 Lemmas 9.1–9.5, pp.33–34.

*Needs:* 2.1 (`generalComplexStandardPrincipalBundle`);
2.3 (`adjointJetRealization`); 1.9 (`abelianCanonicalPrincipalBundle`);
ShimuraVarieties §§7.1–7.3, 7.5 and 7.8 (conjugation of connected Shimura data: the simple simply
connected reduction, the auxiliary totally real splitting, the type-`A₁` subdata, the marked conjugated
datum and the marked comparison).
*Lean:* none; specified in the README only.

**Checks.**

- For a type-`A₁` datum the normalized transport is already the abelian-type one.
- Equality of adjoint maps alone permits a central discrepancy; the special-torus argument must
  kill it on rational points. Assuming an arbitrary rational central quotient is simple is invalid.
- The proof never invokes a non-abelian-type family of motives.

### 2.5 General canonical principal models

Prove `generalPrincipalModel`. For a general pure Shimura datum satisfying Milne II (2.1), including
that `Z(G)°` splits over a CM field, descend
the normalized connected principal bundles on the neat effective canonical tower to a canonical
Gᶜ-torsor over E. Its analytification is the homogeneous standard principal bundle, with its
canonical flat connection. Prove the continuity and effectivity of the Weil descent datum and its
compatibility with components and level maps. A family of motives is not an additional assumed
carrier for this construction.

*Source:* [Milne90], III Theorem 4.3 and Example 4.4, pp.59–60.

*Needs:* 2.1 (`generalComplexStandardPrincipalBundle`);
2.2 (`connectedPrincipalConjugation`); 2.4 (`generalConnectedReduction`);
0.1 (`centralSplitQuotient`); ShimuraVarieties §§7.5, 7.8–7.11 and 7.13 (conjugation of connected
Shimura data: the marked comparison with its completed symmetry and independence, the reflex-field
descent cocycle and its continuity); ShimuraVarieties §8.22 (canonical towers for general data).
*Lean:* none; specified in the README only.

**Checks.**

- General models are characteristic-zero models over number fields; no integral or motivic upgrade
  follows.

- On Hodge-type data the descended general construction compares with 1.6, including its flat connection and special-point normalization.

- The tensor unit on every connected component descends to the same structural coefficient; independently rescaling component identifications must still satisfy the Weil cocycle.

### 2.6 The rational compact-dual map

Prove `generalCompactDualMap`. Descend the equivariant compact-dual map along the general
principal-bundle descent datum. It is defined over E with its reflex flag target and is compatible
with conjugation. A rational point of that flag variety is not needed for the map and is not
asserted by its existence.

*Source:* [Milne90], III Theorem 4.6, pp.60–61.

*Needs:* 2.5 (`generalPrincipalModel`); ShimuraData §3.9 (compact dual over the reflex field).
*Lean:* none; specified in the README only.

**Checks.**

- The construction descends the conjugacy class of flags, not a chosen E-rational filtration.

- In the split `GL₂` case the compact dual is the flag line variety, and the standard torsor map records the actual Hodge line.

- Transport under two coefficient-field embeddings agrees with transport of the flag variety and the principal torsor; keeping one unchanged flag fibre would fail equivariance.

### 2.7 Normalized conjugation and its cocycle

Prove `generalConjugationCocycle`. Prove the two-step cocycle for the special-point-normalized
conjugation transports of general principal bundles and their compact-dual maps. Keep all
coefficient-field transports. Rational Betti statements retain the `ℚ`-defined weight hypothesis of
Milne III Theorem 6.2.

*Source:* [Milne90], III Theorem 4.1, p.59; Remark 4.5, p.60; Theorem 6.2, p.62.

*Needs:* 2.5 (`generalPrincipalModel`); 2.6 (`generalCompactDualMap`);
2.4 (`generalConnectedReduction`); ShimuraVarieties §§7.5, 7.8, 7.10 and 7.11 (conjugation of
connected Shimura data: the marked comparison, its independence of the marked point and the descent
cocycle).
*Lean:* none; specified in the README only.

**Checks.**

- `σ=id` gives identity; successive conjugation uses the transported datum and CM period torsor, not a
  fixed unchanged group.

- Composing transport by `σ` with transport by `σ⁻¹` gives the identity on the original coefficient and its period-normalized fibre.

- A third conjugation gives the same map under either association of the two-step cocycle, after transporting the coefficient field at each step.

### Examples

- For `σ = id` the normalized conjugation is the identity and the cocycle is trivial (2.7).
- An order-one tangent realization of the adjoint coefficient does not suffice; the corrected
  order-two injection of Milne's Lemmas 9.3–9.4 is used (2.3).

### Dependencies

Layers 0–1; ShimuraData Layer 3; ShimuraVarieties Layer 7, §8.22.

## Layer 3: associated bundles and realizations

Pull the compact-dual coefficient back to the canonical torsor and descend it along the group
action. This gives the coherent automorphic bundle of a parabolic coefficient. Full-group
coefficients additionally receive arithmetic local systems and filtered connections. Every
comparison keeps the representation field, the highest-weight label and the homology/cohomology
switch.

### 3.1 The automorphic coefficient functor

Construct `automorphicVectorBundle`. Use the canonical principal bundle and its equivariant
compact-dual map to descend `γ*J` to an automorphic vector bundle V(J) over the actual coefficient
field L. For a parabolic or Levi representation take J from Layer 0. Give a tensor, dual, unit and
coefficient-map functor with base-field and level compatibility. A full-group representation is
required for the additional flat realization; a `GL₂` parabolic Hodge-line character need not extend
to a rank-one `GL₂` representation.

*Source:* [Milne90], III §5, Theorem 5.1, p.61; [CS], Lemma 2.3.5, pp.670–671.

The API:

- `automorphicVectorBundle_pullback`: `Π*V(J)≃γ*J` with the specified `Gᶜ` descent action.
- `automorphicVectorBundle_levi`: For `ρ:M→GL(V)`, `V(Jρ)≃P_dR×^{P_H}V` after inflation.
- `automorphicVectorBundle_tensor`: V preserves tensor products, duals and the unit through
  canonical descent isomorphisms.
- `automorphicVectorBundle_scalar_extension`: `V(J)⊗_L L′≃V(J⊗_L L′)` for every field extension L′/L.
- `automorphicVectorBundle_map`: A Pᶜ-equivariant linear map `u:V→W` induces the associated
  coefficient map V(u) on the fixed canonical model; after pulling back to the principal torsor it
  is the constant map u.
- `automorphicVectorBundle_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `automorphicVectorBundle_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the induced
  map of v∘u is the composite of the induced map of v with the induced map of u; all datum, level,
  field and model hypotheses remain fixed.

*Needs:* 1.9 (`abelianCanonicalPrincipalBundle`); 1.5 (`filtrationReduction`); 0.5
(`compactDualCoefficient`); 0.9 (`coefficientGaloisDescent`); AlgebraicModuliForArithmeticGeometry
§3.1 (`spaceFpqcQuasicoherentDescent`); 0.4 (`associatedCoefficient`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For `J=O_X̌` with trivial fibre action, `V(J)=O_S`.
- (compatibility) In the Siegel cohomology convention, the
  Hodge-line/standard Levi coefficient gives `e*Ω¹_A/S`, not its inverse.
- (non-example) For the upper-triangular P in GL2,
  `χ(diag(a,d))=a` defines a rank-one associated automorphic coefficient. It is not the restriction of
  a one-dimensional GL2 representation: `det^n` restricts to `a^n d^n` and cannot equal a for any n. The
  full-group flat-connection functor therefore cannot be applied to this coefficient by declaring `χ`
  to extend.

### 3.2 The algebraic automorphic bundle comparison

Prove `automorphicAnalyticComparison`. After `L↪ℂ` identify V(J)^an with Layer 0's holomorphic quotient
coefficient, using the same torsor, inverse fibre action and effective arithmetic descent. Check
coefficient maps, tensors and the section transformation law under this identification.

*Source:* [Milne90], III §3, Proposition 3.5, pp.58–59; III §5, Theorem 5.1, p.61.

*Needs:* 3.1 (`automorphicVectorBundle`); 0.10 (`geometricAnalyticCoefficients`); 0.8
(`sectionsEquivariant`).
*Lean:* none; specified in the README only.

**Checks.**

- For GL2 the chosen Hodge line is the holomorphic invariant-differential coefficient.

- The unit comparison identifies the constant algebraic section `1` with the constant holomorphic section `1`.

- A character and its inverse compare with mutually dual holomorphic lines; replacing the inverse fibre action by the direct action exchanges them.

### 3.3 Highest weights and coefficient conventions

Prove `leviHighestWeightConvention`. For a split Levi over L and a dominant weight `λ`, label the
coefficient fibre by the actual representation `V_λ`. In BCGP's left-coset function realization its
Borel character is `−w₀,Mλ`. The dual representation has highest weight `−w₀,Mλ` as a different
statement. Provide the explicit conversion, including similitude characters, and the Galois descent
datum for nonsplit forms.

*Source:* [BCGP], §3.2.13–3.2.16, p.44; Example 3.2.18, p.45.

*Needs:* 0.3 (`hodgeParabolicConvention`); 0.5 (`compactDualCoefficient`); 0.9
(`coefficientGaloisDescent`); TauCetiRoadmap.RepresentationTheory.ClassicalGroups Layer 3
(`DominantWeight`, the theorem of the highest weight).
*Lean:* none; specified in the README only.

**Checks.**

- BCGP’s tautological Siegel exact sequence is compared with the full standard P representation; it
  is not split into a flat sum by naming the two Levi weights.

- For the `GL₂` Levi weight `(a,b)`, the dual highest weight is `(−b,−a)`, so `(1,0)` and `(0,−1)` are distinct.

- A scalar weight `(r,r)` dualizes to `(−r,−r)` and its central character reverses; retaining the original central label fails this test.

### 3.4 Betti coefficients of a full-group representation

Construct `bettiCoefficientLocalSystem`. For a finite-dimensional rational full-group
Gᶜ-representation W and a neat effective arithmetic component `Γ\X`, form the Betti local system
`Γ ∖ (X × W)`, with its arithmetic monodromy. Its associated holomorphic flat bundle is the full-group
automorphic coefficient. When the projected weight is `ℚ`-defined and W has one pure weight, use the rational variation of Hodge structure of
ShimuraData §§3.1–3.6. Treat mixed weights weight by weight. Preserve the
homology/cohomology dual convention and Tate lines in the Siegel specialization.

*Source:* [AG], §3.3, p.418; [Milne90], III §6, pp.61–62, including Remark 6.1 and Theorem 6.2.

The API:

- `bettiCoefficientLocalSystem_monodromy`: On `Γ\X` the local monodromy is the representation of `Γ` on
  W.
- `bettiCoefficientLocalSystem_tensor`: Betti coefficients preserve tensor products and duals.
- `bettiCoefficientLocalSystem_complex_flat`: `W_B⊗_Q O_an` is the full-group coefficient with its
  flat connection.
- `bettiCoefficientLocalSystem_map`: A `full-Gᶜ` representation intertwiner `u:V→W` induces a map of the
  descended Betti local systems with fibre u and preserves monodromy.
- `bettiCoefficientLocalSystem_map_id`: For a fixed admitted input V, the induced map of the
  identity morphism of V is the identity on its output.
- `bettiCoefficientLocalSystem_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the
  induced map of v∘u is the composite of the induced map of v with the induced map of u; all datum,
  level, field and model hypotheses remain fixed.

*Needs:* 0.1 (`centralSplitQuotient`); 0.2 (`ineffectiveFibreDescent`); 3.2
(`automorphicAnalyticComparison`); ShimuraVarieties §P.3 (homogeneous variation) and ShimuraData §§3.1–3.6 (variations of Hodge structure).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For `W=Q` with trivial action, `W_B` is the
  constant rational local system.
- (compatibility) For the Siegel homology
  representation, `W_B=H₁` of the actual universal abelian family, not `R¹π_*Q` without a dual.
- (non-example) The GL2 upper-triangular Levi character
  `(a,d)↦a` is not the restriction of any one-dimensional GL2 representation (whose character is
  `det^n`). It cannot be supplied as a full-group rank-one Betti input without an extension.

### 3.5 Étale coefficients from the canonical tower

Construct `etaleCoefficientLocalSystem`. Choose a stable `ℤ_ℓ` lattice in a full-group `ℓ`-adic
coefficient and compatible compact `ℓ`-levels. Descend its finite lattice quotients on the arithmetic
étale tower, take the inverse limit and invert `ℓ` to obtain the local system over the canonical
coefficient field. Prove independence of the lattice after inversion and Hecke compatibility.
Arithmetic `ℚ_ℓ(1)` and the geometrically constant rank-one sheaf have different Galois actions.

*Source:* [AG], §3.3 Proposition 3.3.1, pp.418–419 (the torus case, used for the lattice-independence
mechanism); [Milne90], III §6, Remark 6.1, p.62 (the general group).

The API:

- `etaleCoefficientLocalSystem_finite_level`: The lattice modulo `ℓⁿ` is the finite étale sheaf
  associated to the chosen level quotient action.
- `etaleCoefficientLocalSystem_lattice_independence`: After tensoring with `Q_ℓ` the result is
  independent of a stable lattice through the common rational representation.
- `etaleCoefficientLocalSystem_hecke`: Level and Hecke pullbacks preserve the descended sheaf and
  its canonical arithmetic Galois structure.
- `etaleCoefficientLocalSystem_map`: A continuous `full-Gᶜ Q_ℓ`-representation intertwiner `u:V→W`
  induces the map of the descended arithmetic `ℓ`-adic local systems; it respects the actual
  finite-level tower and arithmetic Galois action.
- `etaleCoefficientLocalSystem_map_id`: For a fixed admitted input V, the induced map of the
  identity morphism of V is the identity on its output.
- `etaleCoefficientLocalSystem_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the
  induced map of v∘u is the composite of the induced map of v with the induced map of u; all datum,
  level, field and model hypotheses remain fixed.

*Needs:* 0.1 (`centralSplitQuotient`); 1.10 (`principalHeckePullback`); ShimuraVarieties §§8.1–8.4 and
8.8 (the canonical finite étale tower and Hecke spans over the reflex field, in the abelian-type lane);
ShimuraVarieties Layer 1 (the
analytic tower, level maps and Hecke translations).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The trivial representation gives the
  constant `Q_ℓ` sheaf over E.
- (compatibility) The symplectic homology coefficient
  gives `(R¹π_*Q_ℓ)∨` with its arithmetic action.
- (non-example) Over Spec Q the étale coefficients
  `Q_ℓ` and `Q_ℓ(1)` have the same one-dimensional geometric/complex realization but different
  arithmetic Galois actions (trivial versus cyclotomic). Forgetting the arithmetic tower/action
  cannot characterize the descended coefficient.

### 3.6 Filtered de Rham full-group coefficients

Construct `filteredDeRhamCoefficient`. Let W be an algebraic full-group Gᶜ-representation over a
number field L containing E. The canonical principal bundle associates to W a locally free de Rham
coefficient with integrable connection and Hodge filtration from `γ`. Prove Griffiths transversality
and the corresponding analytic horizontal-section description. In Hodge type this agrees with the
matching tensor construction in the universal family's relative `H₁,dR`; its regular-singular boundary
extension is a Layer 5 target. Parabolic or Levi-only coefficients use the associated-bundle functor
without this flat structure.

*Source:* [Milne90], III §5, Theorem 5.1, p.61; III §6, pp.61–62; [AG], §3.5, Proposition 3.5.1,
p.421.

The API:

- `filteredDeRhamCoefficient_connection`: `∇²=0` and the connection descends from `Π`.
- `filteredDeRhamCoefficient_filtration`: `F^aW_dR` is the locally direct-summand filtration encoded
  by `γ`.
- `filteredDeRhamCoefficient_transversality`: `∇F^a⊂F^{a−1}⊗Ω¹_S`; tensors and duals carry the induced
  filtered connections.
- `filteredDeRhamCoefficient_map`: A `full-Gᶜ` representation intertwiner induces a horizontal
  filtration-preserving map between the associated de Rham coefficients; its principal-frame map is
  u.
- `filteredDeRhamCoefficient_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `filteredDeRhamCoefficient_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the
  induced map of v∘u is the composite of the induced map of v with the induced map of u; all datum,
  level, field and model hypotheses remain fixed.

*Needs:* 3.1 (`automorphicVectorBundle`); 1.6 (`hodgeCanonicalPrincipalBundle`); ShimuraVarieties §P.3
(homogeneous variation) and ShimuraData §§3.1–3.6 (variations of Hodge structure); AbelianSchemesAndArithmeticModuli
§§A4.1, A4.3 and A4.4 (`AbelianTate`, `AbelianH1dR` with its Hodge sequence and Gauss–Manin connection,
`exteriorCohomology`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The tensor unit is `(O_S,d)` with its
  weight-zero filtration.
- (compatibility) For `H¹dR` of an abelian family `F¹=e*Ω¹_A/S`
  and the connection is Gauss–Manin.
- (non-example) For the GL2 upper-triangular Levi, `(a,d)↦a`
  does not extend to a one-dimensional GL2 representation, since no `a^n d^n` equals a. Its associated
  line cannot be treated as a rank-one input to the full-group filtered connection functor.

### 3.7 Betti, étale and de Rham comparison

Prove `realizationComparison`. For a rational Gᶜ-representation W and an embedding `L↪ℂ`, identify
`W_B⊗ℚ_ℓ≃W_ℓ|S_ℂ` under the algebraic/analytic étale comparison, and `W_B⊗O^an≃W_dR^an` as flat
holomorphic bundles. When the projected weight is `ℚ`-defined and W is pure, these identifications
respect the Hodge filtration and rational variation. Preserve the defining tensors, duals, Tate
twists and Hecke pullbacks. The comparison does not add crystalline or `B_dR` assertions.

*Source:* [AG], Proposition 3.3.1; Proposition 3.5.1, pp.418–422; [Milne90], III §6, pp.61–62.

*Needs:* 3.4 (`bettiCoefficientLocalSystem`); 3.5 (`etaleCoefficientLocalSystem`); 3.6
(`filteredDeRhamCoefficient`); AbelianSchemesAndArithmeticModuli §§A4.1, A4.3 and A4.4 (`AbelianTate`,
`AbelianH1dR` with its Hodge sequence and Gauss–Manin connection, `exteriorCohomology`).
*Lean:* none; specified in the README only.

**Checks.**

- The standard representation comparison is the actual degree-one family comparison, and tensor
  projectors agree on both sides.

- For the unit representation all three realizations are the constant unit with identity comparison.

- A Tate character changes the filtration degree and its étale cyclotomic action together; the comparison of underlying unfiltered ranks cannot detect a reversed twist.

### 3.8 Tensor and Hecke coherence of coefficients

Prove `coefficientTensorHecke`. Prove coherent compatibility of the associated-coefficient and
full-group realization functors with tensor products, duals, units, coefficient maps and
finite-level/Hecke pullbacks. Include the associativity, unit and composition diagrams. Exactness
here is characteristic-zero representation exactness; an integral lattice requires its own flatness
or projectivity hypotheses.

*Source:* [Milne90], III §3, Lemma 3.1, p.58; III §5, p.61; III §6, p.62.

*Needs:* 3.1 (`automorphicVectorBundle`); 1.10 (`principalHeckePullback`); 3.7
(`realizationComparison`).
*Lean:* none; specified in the README only.

**Checks.**

- The dual of a Hodge-line coefficient is the inverse line; retaining it as the same line would fail
  this theorem.

- The unit constraints commute with every level pullback, and the two maps from a triple tensor to an associated bundle agree.

- A composite pair of coefficient maps gives the composite realized maps in each of Betti, étale and de Rham realizations, including on a Tate line.

### 3.9 The Siegel tautological coefficient sequence

Prove `siegelTautologicalSequence`. On the split opposite flag `P_HT\G` for `GSp_{2g}`, construct the
sequence `0→L_(0,…,0,−1;1)→O⊗St→L_(1,0,…,0;1)→0`. Both outer terms have rank g. Compare it with the
actual Hodge sequence using the opposite/dual conversion and declared Tate character. Its
realization in the solid analytic category is a separately supplied comparison.

*Source:* [BCGP], Remark 3.2.19, p.45; Remark 4.8.1, p.101.

*Needs:* 0.5 (`compactDualCoefficient`); 0.3 (`hodgeParabolicConvention`); 3.3
(`leviHighestWeightConvention`); PELModuli M0 (PEL data); ShimuraData §3.8 (compact duals).
*Lean:* none; specified in the README only.

**Checks.**

- For `g=2` this is precisely `L_(0,−1;1)→St→L_(1,0;1)`; pulling it to the Hodge–Tate tower requires its
  separately constructed torsor.

- At `g=1` the ranks are `1,2,1`, and the quotient line is the polarized partner with its indicated multiplier.

- For general `g`, summing the ranks gives `2g`; treating either outside term as a scalar line fails when `g>1`.

### Examples

- For the upper-triangular `P ⊂ GL₂`, the character `diag(a, d) ↦ a` gives a rank-one automorphic
  coefficient that is not the restriction of a one-dimensional `GL₂`-representation (`det^n`
  restricts to `aⁿdⁿ`), so the full-group flat-connection construction does not apply (3.1).
- Over `Spec ℚ` the étale coefficients `ℚ_ℓ` and `ℚ_ℓ(1)` have the same geometric realization and
  different Galois actions (3.5).
- On the `GSp_{2g}` flag the tautological sequence
  `0 → L_{(0,…,0,−1;1)} → O ⊗ St → L_{(1,0,…,0;1)} → 0` has two outer terms of rank `g` (3.9).

### Dependencies

Layers 0–1; ShimuraData Layer 3; ShimuraVarieties Layers 1, 8; AbelianSchemesAndArithmeticModuli A4;
PELModuli M0; AlgebraicModuliForArithmeticGeometry §3.1; TauCetiRoadmap
RepresentationTheory/ClassicalGroups Layer 3.

## Layer 4: associated coefficients for general data

For pure data satisfying Milne II (2.1), including the CM-split-centre condition, use the general
canonical principal bundle of Layer 2 with the same associated-bundle
functor as Layer 3. The new work is descent and conjugation compatibility of the realizations, not
a new representation category.

### 4.1 General automorphic coefficient models

Prove `generalAssociatedModel`. Apply the same associated-coefficient functor to Layer 2's
canonical principal bundle and compact-dual map. Obtain general-data V(J) over the actual field of
definition, with tensor, dual, pullback, analytic and normalized conjugation compatibilities. This
uses the associated-bundle construction of 0.4, without a second coefficient construction.

*Source:* [Milne90], III Theorem 5.1, p.61.

*Needs:* 2.5 (`generalPrincipalModel`); 2.6 (`generalCompactDualMap`); 3.1
(`automorphicVectorBundle`); 0.9 (`coefficientGaloisDescent`); 2.7
(`generalConjugationCocycle`); 0.4 (`associatedCoefficient`).
*Lean:* none; specified in the README only.

**Checks.**

- This is valid for non-abelian-type data without assigning an abelian motive to J.

- The unit representation gives `O` over the actual coefficient field, not just after complexification.

- Restricting to a Hodge-type subdatum agrees with 3.1, including duals and inverse fibre action.

### 4.2 General full-group realizations

Prove `generalFlatRealizations`. For rational full-group coefficients on a general pure datum
satisfying Milne II (2.1), including the CM-split-centre condition,
construct Betti, arithmetic `ℓ`-adic and filtered de Rham realizations using the general canonical
torsor and tower. Give their comparisons and tensor/Hecke maps. No universal abelian family or
family of motives is assumed for the general datum.

*Source:* [Milne90], III §6, pp.61–62; [LanIntro], §5.3, pp.63–64.

*Needs:* 4.1 (`generalAssociatedModel`); 2.5 (`generalPrincipalModel`); 3.5
(`etaleCoefficientLocalSystem`); 3.7 (`realizationComparison`); ShimuraVarieties §8.22
(canonical towers for general data).
*Lean:* none; specified in the README only.

**Checks.**

- The tensor unit remains constant; a Levi coefficient is not automatically a full-group local
  system.

- On Hodge-type data the full standard coefficient compares with its relative degree-one family realization.

- For a Tate character, the rational Betti rank is one and the filtered de Rham degree is shifted; giving every rank-one coefficient the unit filtration fails.

### 4.3 Conjugation of rational realizations

Prove `generalRealizationConjugation`. Transport the general associated bundles and full-group
realizations through normalized conjugation. Check their comparison cocycles, coefficient-field
changes and filtration maps. The rational Betti comparison requires the weight to be `ℚ`-defined; its
absence cannot be repaired by simply forgetting the field of definition.

*Source:* [Milne90], III Theorem 6.2, p.62.

*Needs:* 4.2 (`generalFlatRealizations`); 2.7 (`generalConjugationCocycle`); 1.8
(`cmPrincipalNormalization`).
*Lean:* none; specified in the README only.

**Checks.**

- The dR conjugation does not alone determine a rational Betti lattice; the extra hypothesis is
  retained.

- Identity conjugation fixes the Betti, étale and de Rham unit and their comparison maps.

- For two conjugations, transporting a Tate coefficient and its dual commutes with evaluation into the unit, after both coefficient-field transports.

### Examples

- Without a `ℚ`-defined weight the rational Betti comparison under conjugation is not available, and
  forgetting the field of definition does not repair it (4.3).

### Dependencies

Layers 2 and 3; ShimuraVarieties §8.22.

## Layer 5: canonical and subcanonical boundary extensions

Construct coefficients on the degeneration charts supplied by ShimuraCompactifications and glue them
with their normalized boundary frames. Canonical and reduced-boundary extensions behave differently
under refinement; section comparisons use the direct-image theorems of ShimuraCompactifications Layer 4.
Logarithmic connections belong to full-group coefficients. The minimal pushforward is coherent, with
separate positivity requirements for scalar line descent. Over `ℂ`, the invariant metric of a
coefficient trivial on the unipotent radical and unitary on `K_∞ ∩ G(ℝ)¹` is good relative to the canonical
extension (5.3a), and this gives Hirzebruch–Mumford proportionality (5.3b). The last target gives the
integral coefficients on good-prime PEL models used in Layer 12.

### 5.1 Coefficients on degeneration charts

Construct `boundaryCoefficientChart`. On the supplied neat characteristic-zero Hodge/PEL toroidal
chart, describe the coefficient using the actual semi-abelian degeneration or one-motive and its
graded frames. Extend to the specified good integral PEL base only with ShimuraCompactifications Layer 7's finite locally free
representations. Identify the relative invariant differentials and coefficient transports on
overlaps; the torus differential is du/u, not the base differential dq/q.

*Source:* [HLTT], Appendix B.8, pp.270–271; [LanIntro], §4.2.7, pp.49–50.

The API:

- `boundaryCoefficientChart_restrict`: Restriction to the open family is the given filtered/graded
  automorphic coefficient.
- `boundaryCoefficientChart_hodge`: The Hodge coefficient is `e*Ω¹_G/SΣ` of the supplied semi-abelian
  extension.
- `boundaryCoefficientChart_transition`: Degeneration-chart transition maps induce tensor-compatible
  frame/coefficient isomorphisms.
- `boundaryCoefficientChart_map`: A morphism of the prescribed boundary representations induces a
  chart-coefficient morphism compatible with the canonical frame and with every chart transition.
- `boundaryCoefficientChart_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `boundaryCoefficientChart_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the
  induced map of v∘u is the composite of the induced map of v with the induced map of u; all datum,
  level, field and model hypotheses remain fixed.

*Needs:* 3.1 (`automorphicVectorBundle`); ShimuraCompactifications §§6.1 and 6.7 (`SemiAbelianScheme`,
`UniversalDegeneration`); ShimuraCompactifications §§7.3 and 7.4 (`IntegralToroidalModel`,
`IntegralToroidalModel.formalCompletion`).
*Lean:* none; specified in the README only.

**Checks.**

- (compatibility) The dimension-one Hodge frame at a
  multiplicative fibre is generated by du/u.
- (degenerate) The trivial coefficient extends to O of each
  cusp chart.
- (non-example) The base logarithmic differential dq/q is not
  identified with the relative invariant differential du/u.

### 5.2 Gluing the canonical extension

Prove `canonicalExtensionGluing`. Glue the chartwise canonical coefficient by the actual
boundary-frame transition isomorphisms. Prove the overlap cocycle, compatibility with the open
bundle and uniqueness among extensions with these normalized charts. Normality of the
compactification alone does not establish the gluing or uniqueness.

*Source:* [Milne90], V §6 Theorem 6.1, p.90.

*Needs:* 5.1 (`boundaryCoefficientChart`); ShimuraCompactifications §§2.3, 2.6 and 2.7 (`ToroidalSpace`,
`ToroidalSpace.smooth_normalCrossings`, `ToroidalSpace.algebraization`); ShimuraCompactifications §§6.1
and 6.7 (`SemiAbelianScheme`, `UniversalDegeneration`); AlgebraicModuliForArithmeticGeometry §3.1
(`spaceFpqcQuasicoherentDescent`).
*Lean:* none; specified in the README only.

**Checks.**

- A boundary twist cannot be glued in as an alternative normalization merely because it is trivial
  on the open part.

- For the unit coefficient the normalized chart identifications glue to `O` on the toroidal compactification.

- Three intersecting cusp charts give equal maps under both compositions; pairwise isomorphism without that triple-overlap equality is not descent data.

### 5.3 The canonical automorphic extension

Construct `canonicalExtension`. Construct the locally free canonical extension `V^can_Σ` on the
specified smooth toroidal model, glued from the chart coefficients of 5.1 by 5.2 and characterized by
canonical boundary frames and the corresponding growth normalization. Give its normalized coefficient-map and tensor functor. Use the Hodge/abelian
characteristic-zero construction, and the specific ShimuraCompactifications Layer 7 good-integral coefficients where stated.
Equality on the open variety cannot characterize an extension, since boundary twists have the same
restriction.

*Source:* [Milne90], V §6, pp.90–91; [HLTT], Appendix B.8, p.271.

The API:

- `canonicalExtension_restrict`: `j*V(J)^can_Σ≃V(J)` with the given canonical open comparison.
- `canonicalExtension_boundary_frame`: On a canonical cusp chart V(J)^can is the locally free
  coefficient of the specified extended frame torsor.
- `canonicalExtension_tensor`: The canonical extension functor preserves tensor products, duals and
  the unit.
- `canonicalExtension_unique`: A chart-normalized extension with these transition maps has a unique
  isomorphism preserving its normalization.
- `canonicalExtension_map`: For a coefficient map induced by an algebraic Pᶜ-representation
  intertwiner, the prescribed canonical chart maps glue to its canonical extension; it restricts to
  the original coefficient map and respects canonical chart normalization. An arbitrary morphism on
  the open without this chart condition is not an admitted input.
- `canonicalExtension_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `canonicalExtension_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the induced map
  of v∘u is the composite of the induced map of v with the induced map of u; all datum, level, field
  and model hypotheses remain fixed.

*Needs:* 5.1 (`boundaryCoefficientChart`); 3.1 (`automorphicVectorBundle`);
ShimuraCompactifications §§2.3, 2.6 and 2.7 (`ToroidalSpace`, `ToroidalSpace.smooth_normalCrossings`,
`ToroidalSpace.algebraization`); 5.2 (`canonicalExtensionGluing`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The canonical extension of the unit coefficient is
  `O_SΣ`.
- (compatibility) For an elliptic/PEL Hodge coefficient it is the
  semi-abelian invariant-differential bundle.
- (non-example) For the rank-one unit coefficient and a
  nonempty effective boundary divisor D, `O(D)` has the same open restriction as `O`, but no
  isomorphism equal to the identity on the open preserves the canonical boundary-frame
  normalization: at a boundary parameter q the two lattices are `q⁻¹O` and `O`.
  The zero coefficient has zero canonical extension and every boundary twist stays zero.

### 5.3a Invariant metrics are good relative to the canonical extension

Prove `invariantMetricGoodness`. Let `K` be neat, and let `S_Σ` be a smooth projective toroidal model of `S`, as in 5.3,
whose boundary `D` is a divisor with normal crossings (ShimuraCompactifications Layer 2 with a smooth projective
`Σ`). Let `J` be a finite-dimensional algebraic representation of `P_Hᶜ` over `L ↪ ℂ` on which the unipotent radical of
`P_Hᶜ` acts trivially (the inflation of a representation of the Levi quotient, `compactDualCoefficient_inflate` of
0.5), and whose restriction to `K_∞¹ = K_∞ ∩ G(ℝ)¹` is unitary; here `K_∞` is the stabiliser of a point of `X` and
`G(ℝ)¹` is the common kernel of the `|χ|` for the characters `χ` of `G` defined over `ℚ`. Since `G(ℝ) = G(ℝ)¹·Z(ℝ)`,
`Z(ℝ) ⊂ K_∞` and `χ(Γ) ⊂ {±1}` for each such `χ`, a `K_∞¹`-invariant inner product on `J` defines, on each component
`Γ ∖ (G(ℝ) × J) / K_∞` of 0.7, a hermitian metric `h_J` on `V(J)^an` over `S(ℂ)`: the `G(ℝ)¹`-invariant metric.

Then:

- `h_J` is good along `D` relative to the canonical extension `V(J)^can_Σ` of 5.3, in the sense of
  ArakelovGeometryAndAbelianHeights §5.1c;
- `V(J)^can_Σ` is the unique extension of `V(J)^an` across `D` relative to which `h_J` is good;
- for the representation `(𝔤_ℂ/Lie(P_H))^∨` of `P_Hᶜ`, which satisfies these hypotheses and whose automorphic bundle
  is `Ω¹` of `S(ℂ)`, the canonical extension is `Ω¹(log D)` on `S_Σ`, and the invariant metric is good relative to it.

Mumford states the theorem for neat arithmetic quotients of a Hermitian symmetric domain, which are the components of
`S(ℂ)`, for a semisimple adjoint group and a representation of its maximal compact subgroup. His estimate runs in the
same way for `G^der(ℝ)⁰`, which acts transitively on each component of `X`, has the compact stabiliser
`K_∞ ∩ G^der(ℝ)⁰ ⊂ K_∞¹` at the base point, and preserves `h_J` because `G^der(ℝ) ⊂ G(ℝ)¹`.

The route is Mumford's estimate.

- Near a point of a boundary stratum, use the degeneration charts of ShimuraCompactifications §2.3 in Siegel-domain
  coordinates (a Siegel domain of the third kind fibred over the boundary component). In these charts the canonical
  frames of 5.1 are the holomorphic frames invariant under `U(F)_ℂ`, the complexified centre of the unipotent radical of
  the normaliser of the boundary component `F`.
- The invariant metric in these frames is computed from the action of the parabolic subgroup. Its entries, and the
  inverse of its determinant, are bounded by `C·(Σ_j |log|q_j||)^m`.
- The connection forms are combinations of `dq_j/(q_j log|q_j|)` and smooth forms, which have Poincaré growth.
- Uniqueness of the extension is ArakelovGeometryAndAbelianHeights §5.1c.
- For `Ω¹`, the frames `dq_j/q_j` of `Ω¹(log D)` have norms of logarithmic growth. For PEL data the identification of
  the canonical extension of `Ω¹` with `Ω¹(log D)` is also the logarithmic Kodaira–Spencer isomorphism of
  ShimuraCompactifications §7.12.

*Source:* [Mumford77], Main Theorem 3.1, p.256, and Proposition 3.4 a), p.264 (for `Ω¹(log D)`); [Milne90], V §6,
Theorem 6.1 and its proof, pp.90–91 (the canonical extension functor is characterised by its restriction, tensor
and differential-operator properties, and for irreducible `J` it gives Mumford's extension).

*Needs:* 0.7 (`analyticCoefficient`); 3.2 (`automorphicAnalyticComparison`); 5.1 (`boundaryCoefficientChart`); 5.2
(`canonicalExtensionGluing`); 5.3 (`canonicalExtension`); ShimuraCompactifications Layer 1 (§§1.1, 1.3: the boundary
datum of a rational boundary component and its boundary torsors), Layer 2 (§2.3 `ToroidalSpace`, §2.6
`ToroidalSpace.smooth_normalCrossings`, §2.7 `ToroidalSpace.algebraization`), Layer 6 (§6.7 `UniversalDegeneration`)
and Layer 7 (§7.12 `IntegralToroidalModel.logKodairaSpencer`); ShimuraData Layer 2 (the Hermitian symmetric domain);
ShimuraVarieties §2.1 (rational boundary components and their normalisers); ArakelovGeometryAndAbelianHeights
§§5.1a–5.1c (Poincaré growth, good forms, good metrics and the uniqueness of the extension).
*Lean:* none; specified in the README only.

**Checks.**

- The modular curve `X(N)`, `N ≥ 3`, with `J = (𝔤_ℂ/Lie(P_H))^∨`, whose bundle is `Ω¹`. The invariant metric has
  `‖dτ‖² = (Im τ)²`, so in the frame `dq/q` of `Ω¹(log cusps)` near a cusp `‖dq/q‖² = (log|q|)²` and the connection
  form is `2∂ log(−log|q|)`, which has Poincaré growth: the metric is good relative to `Ω¹(log cusps)`. It is not good
  relative to `Ω¹`: `‖dq‖² = |q|²(log|q|)²` has no lower bound of logarithmic type.

### 5.3b Hirzebruch–Mumford proportionality

Prove `hirzebruchMumfordProportionality`. Work in the setting of 5.3a and suppose `S(ℂ)` connected; otherwise argue on
each component. Let `X̌` be the compact dual and, for `J` as in 5.3a (trivial on the unipotent radical of `P_Hᶜ` and
unitary on `K_∞¹`), let `V̌(J) = Gᶜ ×^(P_Hᶜ) J` be the homogeneous bundle on `X̌` of 0.5. Then there is a real number
`v > 0`, depending on `S(ℂ)` and not on `J`, such that for every `J` as in 5.3a and every polynomial `Q` of weighted
degree `dim X` in the Chern classes

`Q(c(V(J)^can_Σ))[S_Σ] = (−1)^(dim X) · v · Q(c(V̌(J)))[X̌]`.

The number `v` is the volume of `S(ℂ)` for the invariant volume form on `X` normalised so that the invariant volume
form on `X̌` that corresponds to it at the base point (under `Lie G(ℝ) = 𝔨 ⊕ 𝔭` and `𝔨 ⊕ i𝔭` for the compact form) has
total mass `1`.

The route has three steps.

- The invariant metric `h_J` is good relative to `V(J)^can_Σ` (5.3a), so its Chern forms are good forms
  (ArakelovGeometryAndAbelianHeights §5.1d). In Mumford's proof of his Theorem 1.4 each of them differs from the Chern
  form of a smooth metric on `V(J)^can_Σ` by `d` of a good form. Good forms are closed under products and satisfy
  `d[η] = [dη]` (ArakelovGeometryAndAbelianHeights §5.1b), so `Q(c(V(J)^can_Σ))[S_Σ] = ∫_(S(ℂ)) Q(c(V(J), h_J))` for
  every `Q` of weighted degree `dim X`. This product step is Mumford's: the transgression in the proof of Theorem 1.4,
  p.243, with Proposition 1.2 and the remark on p.241 that good forms form a differential graded algebra, as used in
  the proof of Theorem 3.2, p.262.
- The Chern forms of the invariant metric are invariant forms on `X`. The duality between `X` and its compact dual `X̌`
  identifies invariant forms on both, the curvature tensors differing by a sign. So every top-degree polynomial in the
  Chern forms corresponds to `(−1)^(dim X)` times the one for `V̌(J)`.
- Integrating gives the proportionality, with the constant `(−1)^(dim X)·v`.

*Source:* [Mumford77], Proportionality Theorem 3.2 and its proof, pp.262–263 (the constant `v`), with Theorem 1.4 and
its proof, pp.242–243, and Proposition 1.2, p.241, for the Chern forms of a good metric and their products.

*Needs:* 5.3a (`invariantMetricGoodness`); 5.3 (`canonicalExtension`); 0.5 (`compactDualCoefficient`);
ArakelovGeometryAndAbelianHeights §§5.1b, 5.1d (good forms; Chern forms of good metrics); CharacteristicClasses
C4.1–C4.2 (invariant polynomials, Chern–Weil forms and their comparison with Chern classes).
*Lean:* none; specified in the README only.

**Checks.**

- The modular curve `X(N)`, `N ≥ 3`, of genus `g`, with `J = (𝔤_ℂ/Lie(P_H))^∨` as in the Check of 5.3a.
  - The same `J` gives `Ω¹_(ℙ¹) = O(−2)` on `X̌ = ℙ¹` and `Ω¹(log cusps)`, of degree `2g − 2 + #cusps`, on `X(N)`; the
    theorem gives `2g − 2 + #cusps = (−1)·v·(−2)`, so `v = (2g − 2 + #cusps)/2`, the hyperbolic area of `Y(N)` divided
    by `4π`.
  - The character giving `ω` is unitary on `K_∞¹ = SO(2)` but not on `K_∞ = ℝ_(>0)·SO(2)`: a scalar `t > 0` acts on it
    by `t^m` with `m` odd. Its square is `(𝔤_ℂ/Lie(P_H))^∨` times a power of the determinant, which gives the trivial
    bundle on `X̌`, so it gives `O(−1)` on `X̌`, and the theorem gives `deg ω = (−1)·v·(−1) = (2g − 2 + #cusps)/2`, the
    value forced by `ω^(⊗2)` differing from `Ω¹(log cusps)` by the determinant line.
  - The sign `(−1)^(dim X)` cannot be dropped: without it the degree of `Ω¹(log cusps)` would be negative.

### 5.4 The subcanonical automorphic extension

Construct `subcanonicalExtension`. For the reduced normal-crossings Cartier boundary `i:D↪S_Σ` set
`V^sub_Σ=V^can_Σ⊗I_D=V^can_Σ(−D)`. Construct `0→V^sub_Σ→V^can_Σ→i_*i*V^can_Σ→0` with the applicable
field or relative tensor hypotheses. At a crossing `q₁q₂=0` the cusp ideal is `(q₁q₂)`; vanishing only
in `(q₁,q₂)`, or twisting by 2D, gives a different condition.

*Source:* [LanIntro], §4.2.7, p.50; [HLTT], Appendix B.8, p.271.

The API:

- `subcanonicalExtension_ideal`: `V^sub≃V^can⊗I_D` with D reduced.
- `subcanonicalExtension_inclusion`: `V^sub→V^can` is the kernel of restriction to D.
- `subcanonicalExtension_restrict`: `j*V^sub≃V`, while boundary restriction of its included sections
  is zero.
- `subcanonicalExtension_map`: A coefficient morphism `u^can` induces `u^sub=u^can⊗id_(I_D)`; the
  boundary inclusions commute with `u^sub` and `u^can`.
- `subcanonicalExtension_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `subcanonicalExtension_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the induced
  map of v∘u is the composite of the induced map of v with the induced map of u; all datum, level,
  field and model hypotheses remain fixed.

*Needs:* 5.3 (`canonicalExtension`); ShimuraCompactifications §§2.3, 2.6 and 2.7 (`ToroidalSpace`,
`ToroidalSpace.smooth_normalCrossings`, `ToroidalSpace.algebraization`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For an empty boundary, `V^sub=V^can`.
- (computation) On Spec k[q1,q2] with reduced `D=V(q1q2)`, the
  unit subcanonical ideal is (q1q2), so sections vanish on both components.
- (non-example) For the unit coefficient and a
  nonempty reduced boundary divisor D, `O(−2D)` differs from the subcanonical ideal `O(−D)`
  under the comparison equal to the identity on the open: locally `(q²)` is strictly smaller
  than `(q)`. For empty D both are `O`; zero coefficients give zero in either case.

### 5.5 Canonical coefficients under fan refinement

Prove `refinementCanonicalExtension`. For a smooth fan refinement `f:S_Σ′→S_Σ` identify `f*V^can_Σ`
with `V^can_Σ′` and construct the natural boundary-ideal map `f*V^sub_Σ→V^sub_Σ′`. In general `f*D≥D′`,
so the latter map need not be an isomorphism. Use ShimuraCompactifications Layer 4's `f_*O=O` and `f_*I_D′=I_D` to identify
pushforwards and section spaces, with coherent composition laws.

*Source:* [HarrisLoc], §1.4, Theorem 1.4.2 and (1.4.3), p.10.

*Needs:* 5.3 (`canonicalExtension`); 5.4 (`subcanonicalExtension`); ShimuraCompactifications §§4.1,
4.4, 4.9 and 4.10 (`ToroidalRefinement`, `ToroidalRefinement.choice_comparison`,
`ToroidalRefinement.pushforward_boundaryIdeal`, `ToroidalRefinement.cohomology_iso`).
*Lean:* none; specified in the README only.

**Checks.**

- Blowing up the crossing of two boundary components gives exceptional multiplicity two in `f*D`, but
  multiplicity one in the reduced new boundary.

- For the identity fan map the canonical and boundary maps are identities.

- A pulled-back canonical unit remains `O`, whereas the pushed-forward reduced boundary ideal recovers the original cusp ideal; these are separate assertions.

### 5.6 Fan independence of canonical and cusp sections

Prove `fanIndependentSections`. Use a common smooth projective refinement to identify `H⁰` of
canonical extensions, and separately of subcanonical extensions, for different fans in
characteristic zero. Prove independence of the common refinement and the three-fan cocycle. The
required assertions concern section spaces and the specified ideal pushforward, without a blanket
theorem about higher direct images.

*Source:* [LanIntro], §4.2.7, p.49; [HarrisLoc], §1.4, (1.4.3), pp.10–11.

*Needs:* 5.5 (`refinementCanonicalExtension`); ShimuraCompactifications §§4.1, 4.4, 4.9 and 4.10
(`ToroidalRefinement`, `ToroidalRefinement.choice_comparison`, `ToroidalRefinement.pushforward_boundaryIdeal`,
`ToroidalRefinement.cohomology_iso`).
*Lean:* none; specified in the README only.

**Checks.**

- The identity refinement yields identity on sections; no fixed fan is declared Hecke-stable.

- Comparing two fans and then reversing the comparison is identity on canonical and cusp sections.

- On a common refinement of three fans, the direct comparison equals the two successive comparisons, including for a section divisible by all boundary coordinates.

### 5.7 The logarithmic full-group extension

Construct `logarithmicConnectionExtension`. For a full-group coefficient with regular singular
connection and unipotent local monodromy, take Deligne's canonical logarithmic extension with
nilpotent residues and the zero-exponent normalization (ComplexComparisonPartII C5.6
`CanonicalLogExtension`). Identify its underlying bundle with the automorphic canonical extension of
5.3 and retain logarithmic Griffiths transversality. Nonunipotent monodromy requires a specified
residue interval and is outside this nilpotent-residue identification.

*Source:* [LanIntro], §4.2.7, p.50; [Milne90], V §6, proof of Theorem 6.1, p.91.

The API:

- `logarithmicConnectionExtension_restrict`: Restriction gives the original integrable flat
  connection.
- `logarithmicConnectionExtension_residue`: Each boundary residue is nilpotent in the unipotent
  zero-exponent normalization.
- `logarithmicConnectionExtension_tensor`: In that normalization the logarithmic extension preserves
  tensor products and duals, with induced residue actions.
- `logarithmicConnectionExtension_map`: A horizontal map between the admitted regular-singular
  full-group coefficients extends to a horizontal map between their normalized logarithmic
  extensions and commutes with the residues.
- `logarithmicConnectionExtension_map_id`: For a fixed admitted input V, the induced map of the
  identity morphism of V is the identity on its output.
- `logarithmicConnectionExtension_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the
  induced map of v∘u is the composite of the induced map of v with the induced map of u; all datum,
  level, field and model hypotheses remain fixed.

*Needs:* AlgebraicModularFormsAndSerreWeights Layer 1 (*Integral elliptic logarithmic de Rham
extension*, for the elliptic specialization comparison); 3.6 (`filteredDeRhamCoefficient`); 5.3 (`canonicalExtension`); 5.1
(`boundaryCoefficientChart`); ComplexComparisonPartII C5.6 (`RegularSingular`,
`CanonicalLogExtension`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The unit coefficient extends to `(O_SΣ,d)`
  with zero residues.
- (computation) For a nodal elliptic degeneration the
  rank-two coefficient has nonzero nilpotent monodromy residue, while its determinant has zero
  residue.
- (non-example) A rank-one local system with
  monodromy `−1` cannot be put in a nilpotent-residue normalization without a cover or a different
  exponent choice.

### 5.8 Coherent coefficients on the minimal model

Construct `minimalCoherentPushforward`. For the proper toroidal-to-minimal morphism between the
specified Noetherian characteristic-zero models, form `π_*V^can`. Prove coherence, equality of global
section spaces and fan independence using refinements. Do not assume it is a vector bundle at the
minimal boundary; coherent ideals such as (x,y) on a nodal chart distinguish coherence from local
freeness.

*Source:* [LanIntro], §4.2.7, pp.49–50.

The API:

- `minimalCoherentPushforward_sections`: `H⁰(Smin,π_*V^can)=H⁰(SΣ,V^can)`.
- `minimalCoherentPushforward_coherent`: Proper pushforward of the coherent canonical coefficient is
  coherent.
- `minimalCoherentPushforward_refinement`: Compatible fan refinements induce a canonical isomorphism
  of these degree-zero pushforwards.
- `minimalCoherentPushforward_map`: For a morphism `u:F→G` of the admitted canonical or subcanonical
  coefficients, `π_*u` is its coherent sheaf pushforward on the specified minimal model.
- `minimalCoherentPushforward_map_id`: For a fixed admitted input V, the induced map of the identity
  morphism of V is the identity on its output.
- `minimalCoherentPushforward_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the
  induced map of v∘u is the composite of the induced map of v with the induced map of u; all datum,
  level, field and model hypotheses remain fixed.

*Needs:* 5.3 (`canonicalExtension`); 5.5 (`refinementCanonicalExtension`);
ShimuraCompactifications Layer 2 (§2.3 `ToroidalSpace`, §2.6 `ToroidalSpace.smooth_normalCrossings`,
§2.7 `ToroidalSpace.algebraization`); Mathlib `AlgebraicGeometry.Scheme.Modules`; Mathlib
`AlgebraicGeometry.Scheme.Modules.presheaf`; Mathlib `SheafOfModules.sections`; Mathlib
`AlgebraicGeometry.Scheme.Modules.pushforward`; Mathlib
`AlgebraicGeometry.Scheme.Modules.pushforward_obj_obj`; ShimuraVarieties Layer 2 (the Baily–Borel minimal
compactification); ShimuraVarieties Layer 8 (the canonical finite étale tower and Hecke spans over the
reflex field).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) When the Shimura variety is proper and
  `π` is identity, the minimal coefficient is V.
- (compatibility) On the open S the pushforward restricts to
  V.
- (non-example) On the noetherian nodal affine scheme
  Spec L[x,y]/(xy), the ideal (x,y) is coherent but is not locally free at the origin: its generic
  rank is one and its fibre modulo (x,y) has dimension two. This non-example tests the inference
  from coherent pushforward to local freeness; it does not identify that ideal with every
  automorphic coefficient.

### 5.9 Rationality of the canonical extension

Prove `canonicalRationalDescent`. Descend the chart-normalized canonical and reduced-boundary
subcanonical extensions to their actual coefficient field L, and prove compatibility with field
extension. Transport the boundary ideal and normalized comparison maps in the descent datum. No
all-prime integral extension follows from this rationality statement.

*Source:* [Milne90], V §6 Theorem 6.2, p.91.

*Needs:* 5.3 (`canonicalExtension`); 5.2 (`canonicalExtensionGluing`); 5.4
(`subcanonicalExtension`); 0.9 (`coefficientGaloisDescent`); ShimuraCompactifications §§2.3, 2.6 and
2.7 (`ToroidalSpace`, `ToroidalSpace.smooth_normalCrossings`, `ToroidalSpace.algebraization`); 3.1
(`automorphicVectorBundle`).
*Lean:* none; specified in the README only.

**Checks.**

- A coefficient over `L⊃E` has its extension over L; the statement does not force its descent to E.

- For the unit, descent gives the structure sheaf and its actual reduced boundary ideal over the original model field.

- A tower of field extensions `L⊂L′⊂L″` gives the same normalized coefficient after either base-change route, including the `−D` maps.

### 5.10 Integral canonical coefficients on good-prime PEL models

Construct `integralLeviCoefficient`. On Lan's smooth projective toroidal compactification
`M^tor_{H,Σ}` of a good-prime PEL moduli problem over `S₀ = Spec O_{F₀,(□)}`, whose boundary `D` is
a simple normal crossings divisor, let `R` be an algebra over `R₀ = O_{F₀′,(□′)}` (a finite
extension of `F₀` over which the Hodge decomposition of `h₀` is defined) and `W` a representation of
the Levi group scheme `M₀` over `R` that is locally free of finite presentation over `R`. Let
`E^can_{M₀}` be the canonical extension of the principal `M₀`-bundle: the scheme of isomorphisms
from `(Lie^∨_{G^∨/M^tor}, O(1))` to `(L₀^∨(1), R(1)) ⊗ O_{M^tor}`, for the tautological semi-abelian
scheme `G` and its dual. Define `Ecan(W) = E^can_{M₀} ×^{M₀} W` (an associated bundle as in 0.4)
and `Esub(W) = Ecan(W) ⊗ I_D`; both are locally free of finite rank. Along the completion at a point
of a minimal-boundary stratum, the pullback of `Ecan(W)` to the formal chart `X` is the pullback of
a canonically determined locally free sheaf `E₀(W)` on the abelian torsor `C`, and `E₀(W)` has a
filtration whose graded pieces are pulled back from the boundary moduli; this filtration need not
descend to `X/Γ`. Consequently the pullbacks of `Ecan(W)(nD′)` and `Esub(W)(nD′)` to the cone chart
`V_σ` are the completed sums of `Ψ(ℓ) ⊗ E₀(W)` over `ℓ ∈ σ^∨(n)` and over `ℓ ∈ σ^∨(n)₊`
respectively, so that `Ecan(W)` is formally canonical and `Esub(W)` formally subcanonical in the
sense of ShimuraCompactifications Layer 7 (§7.21 `IntegralToroidalModel.formallyCanonical`).

*Hypotheses.* The cone decomposition `Σ` is smooth and projective, the level is neat, and `W` is
locally free of finite presentation over `R`; infinite-dimensional or `p`-adic analytic
representations are not included. The filtration statement holds on `C`, not on `X/Γ`.

*Source:* [LanHigher], §2, p.3, and §3, p.5; Proposition 5.6 and proof, pp.11–13; Corollaries
5.8–5.9, p.13.

The API:

- `integralLeviCoefficient_restrict`: the restriction of `Ecan(W)` to `M_H` is the automorphic
  bundle `E_{M₀,R}(W)`.
- `integralLeviCoefficient_sub`: `Esub(W) = Ecan(W) ⊗ I_D` with `I_D` the ideal of the reduced
  boundary.
- `integralLeviCoefficient_map`: an `M₀`-equivariant `R`-linear map `W → W′` induces maps of `Ecan`
  and `Esub`, with identity and composition laws.
- `integralLeviCoefficient_baseChange`: formation commutes with base change along `R → R′`.
- `integralLeviCoefficient_boundary`: the formal-chart description through `E₀(W)` and the completed
  sums over `σ^∨(n)` and `σ^∨(n)₊`.
- `integralLeviCoefficient_charZero`: over a field of characteristic zero `Ecan(W)` and `Esub(W)`
  are the extensions 5.3 and 5.4 of the automorphic bundle of `W`.

*Needs:* 0.4 (`associatedCoefficient`); 5.3 (`canonicalExtension`); 5.4 (`subcanonicalExtension`);
ShimuraCompactifications §§7.3, 7.4 and 7.21 (`IntegralToroidalModel`, `IntegralToroidalModel.formalCompletion`,
`IntegralToroidalModel.formallyCanonical`); ShimuraCompactifications §§6.1 and 6.7 (`SemiAbelianScheme`,
`UniversalDegeneration`); ShimuraCompactifications §4.9 (`ToroidalRefinement.pushforward_boundaryIdeal`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) `W = R` with trivial action gives
  `Ecan = O_{M^tor}` and `Esub = I_D`.
- (computation) for the defining representation
  `W = L₀^∨(1)` of `M₀`, the map `[η, w] ↦ η⁻¹(w)` identifies `Ecan(W)` with `Lie^∨_{G^∨/M^tor}`,
  the cotangent sheaf of the dual tautological semi-abelian scheme along its unit section; its
  restriction to `M_H` is `Lie^∨_{A^∨/M_H}`, not its dual.
- (non-example) For the rank-one unit coefficient `W=R`,
  a nonempty effective boundary divisor D′ and `n ≠ 0`, `O(nD′)` has the same restriction to
  `M_H` as `O`, but the local lattices `q⁻ⁿO` and `O` differ under the identity on the open.
  Thus open restriction alone does not determine the normalized extension. The zero
  coefficient remains zero under every twist.
- (non-example) the filtration of `E₀(W)` lives on the
  torsor `C`; asserting that the pullback of `Ecan(W)` to `X/Γ` is filtered with these graded pieces
  is not part of the statement and fails in general.

### Examples

- On `Spec k[q₁, q₂]` with reduced boundary `D = V(q₁q₂)` the subcanonical ideal is `(q₁q₂)`; the
  ideal `(q₁, q₂)` and the twist by `2D` give different conditions (5.4).
- On the nodal chart `Spec L[x, y]/(xy)` the ideal `(x, y)` is coherent but not locally free at the
  origin: generic rank one, fibre dimension two (5.8).
- For a nodal elliptic degeneration the rank-two coefficient has nonzero nilpotent residue while its
  determinant has residue zero (5.7).

### Dependencies

Layers 0–3; ShimuraCompactifications Layers 1–7 (Layer 1 for 5.3a only); ShimuraData Layer 2 (5.3a);
ShimuraVarieties Layers 2, 8; AlgebraicModuliForArithmeticGeometry §3.1;
HilbertModularVarietiesAndShimuraCurves H2; ArakelovGeometryAndAbelianHeights §§5.1a–5.1d (good
metrics, 5.3a–5.3b); CharacteristicClasses C4.1–C4.2 (Chern–Weil forms, 5.3b); Mathlib scheme
modules.

## Layer 6: general-data boundary extensions

For the Milne II (2.1) data of Layer 2, including their CM-split connected centre, use the
general characteristic-zero boundary charts and transported fans. The canonical
normalization, logarithmic comparison and ideal-pushforward rules have the same meaning as in Layer
Layer 5.

### 6.1 General canonical automorphic extensions

Prove `generalCanonicalExtension`. Extend the general-data coefficient to the supplied
characteristic-zero general toroidal model, using the general boundary chart and canonical
normalization. Give gluing, rationality, canonical and subcanonical coefficients and their
functorial maps. The construction uses ShimuraCompactifications Layer 3's boundary data without asserting a universal
abelian degeneration for general Shimura data.

*Source:* [Milne90], V §6 Theorems 6.1–6.2, pp.90–91; [LanIntro], §4.2.7, pp.49–50.

*Needs:* 4.1 (`generalAssociatedModel`); 5.3 (`canonicalExtension`); 5.4
(`subcanonicalExtension`); 5.9 (`canonicalRationalDescent`); ShimuraCompactifications Layer 3
(§3.1 `ToroidalCanonicalModel.general`).
*Lean:* none; specified in the README only.

**Checks.**

- The unit and full-group coefficients have the same normalization as on Hodge-type subdata.

- The unit canonical extension is `O` and its subcanonical extension is `O(−D)`, also outside Hodge type.

- Restricting the general extension to a Hodge-type boundary chart agrees with 5.3 and its frame normalization, rather than with an arbitrary boundary twist.

### 6.2 Mixed-boundary coefficients for general data

Construct `generalBoundaryCoefficientComparison`. In characteristic zero, fix a neat general
Shimura datum satisfying Milne II (2.1), including the CM-split-centre condition,
a finite-dimensional algebraic parabolic coefficient over its field of definition,
and the smooth projective toroidal model and mixed-boundary charts of ShimuraCompactifications §3.1. On each
boundary abelian torsor `C_Φ`, construct the mixed-boundary coefficient `E₀` and identify the
completed pullback of `generalCanonicalExtension` with the completed homogeneous family
`Ψ_Φ(ℓ) ⊗ E₀`. Construct the full stabilizer and representative-change transports with their
cocycles. The completion uses the fan topology and permits infinite supported series.

Construct the boundary reduction of the canonical principal bundle on these charts and
associate the same representation to obtain `E₀`. In complex boundary coordinates verify the canonical growth normalization and
the homogeneous formula, then descend using 6.1's rational canonical extension and
faithful completion on the supplied algebraic charts. Prove compatibility with the descended
refinement, level, datum and Hecke maps of ShimuraCompactifications §5.1 by comparing their associated-torsor maps.
This coefficient comparison is a construction here; it is not a consequence of geometric maps
alone. The coefficient filtration lies on `C_Φ` and need not descend through its stabilizer.

*Source:* [LanHigher], Proposition 5.6, Remark 5.7 and Corollaries 5.8–5.9, pp.11–13
(the general analytic characterization in Remark 5.7); [Milne90], V §6, Theorem 6.1,
pp.90–91, and VI §1.11, p.96 (boundary mixed datum).

*Needs:* 2.5–2.7; 4.1 (`generalAssociatedModel`); 6.1
(`generalCanonicalExtension`); 5.1 (`boundaryCoefficientChart`); ShimuraCompactifications
§3.1 (`ToroidalCanonicalModel.general`), §5.1
(`ToroidalCanonicalModel.general_functorial`); ComplexComparisonPartII C2;
AdicSpacesPartIII F0 (coherent completion and its maps).
*Lean:* none; specified in the README only.

**Checks.**

- The tensor unit gives `E₀=O` and the character-sheaf homogeneous decomposition of the boundary
  structure sheaf; a positive Hodge-line power gives the scalar boundary coefficient.
- On a PEL boundary chart, the comparison agrees with 5.1 and Lan's `E₀`, including determinant
  and Tate lines; an arbitrary boundary twist fails this comparison.
- An identity geometric map induces identity coefficient transport; two successive cusp changes
  compose on both the lattice degrees and the coefficient, before taking stabilizer invariants.

### 6.3 General logarithmic realization comparison

Prove `generalLogarithmicComparison`. For a general full-group coefficient satisfying regular
singularity and unipotence, compare the canonical extension with the zero-exponent logarithmic
connection extension. Preserve filtration, residues and the normalized general conjugation map.
Regular singularity and Deligne's canonical logarithmic extension are ComplexComparisonPartII C5.6.

*Source:* [Milne90], V §6, Theorem 6.1(c) and proof, p.91; [LanIntro], §4.2.7, p.50.

*Needs:* 4.2 (`generalFlatRealizations`); 6.1 (`generalCanonicalExtension`); 5.7
(`logarithmicConnectionExtension`); 2.7 (`generalConjugationCocycle`);
ShimuraCompactifications Layer 3 (§3.1 `ToroidalCanonicalModel.general`); ComplexComparisonPartII C5.6
(`RegularSingular`, `CanonicalLogExtension`, `deligneRiemannHilbert`).
*Lean:* none; specified in the README only.

**Checks.**

- No assertion that all general-data full-group coefficients arise from a motivic family is needed.

- For the unit the connection is `d` with zero residue; replacing the extension by `O(D)` changes its residue normalization.

- On a punctured disc with unipotent rank-two monodromy the canonical extension has the normalized nilpotent residue. Replacing it by the invariant rank-one stalk loses rank.

### 6.4 General boundary and conjugation compatibility

Prove `generalBoundaryFunctoriality`. Prove that general canonical and subcanonical section spaces
and coefficient maps respect compatible fan refinements, compactified Hecke maps and normalized
conjugation. Use common refinements and the reduced-boundary ideal pushforward for subcanonical
sections. Retain the distinction between their pushforward/section comparison and arbitrary
subcanonical pullback isomorphisms.

*Source:* [HarrisLoc], Theorem 1.4.2 and (1.4.3), pp.10–11; [Milne90], V §6, p.91.

*Needs:* 6.1 (`generalCanonicalExtension`); 6.2
(`generalBoundaryCoefficientComparison`); 5.5 (`refinementCanonicalExtension`); 5.6
(`fanIndependentSections`); 2.7 (`generalConjugationCocycle`); ShimuraCompactifications
Layer 5 (§5.1 `ToroidalCanonicalModel.general_functorial`).
*Lean:* none; specified in the README only.

**Checks.**

- Conjugation acts on the coefficient field and the fan; it is not an endomorphism of one fixed
  compactification.

- An identity refinement and identity conjugation act identically on both section spaces.

- At a two-boundary crossing a blow-up has different exceptional multiplicities for the pulled-back and reduced divisors; section comparison must still use reduced-ideal pushforward.

### Examples

- The unit and full-group coefficients receive the same normalization as on Hodge-type subdata
  (6.1).

### Dependencies

Layers 2–5; ShimuraCompactifications Layers 3 and 5.

## Layer 7: the ramified splitting-model boundary

This layer constructs the full prime-to-`p` Deligne–Pappas family by level
comparison and descent from H2.2–H2.2b, adjoins the Pappas–Rapoport splitting
filtrations and extends the result across the boundary.
It uses ShimuraCompactifications Layers 0–7's toric degeneration and gluing machinery; its Layer 8's Dimitrov-model
comparison is not an identification of these models. Fix a totally real `F ≠ ℚ`,
a prime `p` (including `2`), and the ring of integers `O` of a finite extension of
`ℚ_p` containing all embeddings of `F` and the needed prime-to-`p` roots of unity.
Choose an ordering of the embeddings over each residue embedding. Initially
`U=U(N)` with `N≥3` prime to `p`; sufficiently small prime-to-`p` levels and their
unit quotients are obtained below. Tildes retain the polarization data before the
positive-unit quotient.

### 7.1 The open ramified splitting model

Construct `ramifiedHilbertOpenSplittingModel`. First construct the polarized Deligne–Pappas
family at full prime-to-`p` level `U(N)` for every `N≥3`, including `N=3`. Choose an auxiliary
full level `M≥4` divisible by `N` and prime to `p`, with a common refinement of H2.2's
`μ`-level. Use H2.2b's fine presentation to construct that refined full-level moduli scheme,
matching the polarization ideal and different in Diamond's convention. Prove that the
finite level-forgetting group acts freely: an automorphism preserving the polarization and
full level `N≥3` is trivial. Apply H2.2a's finite étale quotient and ample-line descent,
and effective descent of the polarized abelian family, to obtain the full-`U(N)` scheme,
its universal family and a descended ample power. Identify its functor of points with
Diamond's polarized full-level problem before the positive-unit quotient. Prove independence
of `M` and compatibility with tame level changes by common refinements; no inverse of the
level-group order is used. Adjoin, for each residue embedding `τ`, an ordered filtration
`0=F_τ⁰⊂⋯⊂F_τᵉ=ω_τ` by locally direct summands of ranks `0,…,e`, with
`(ϖ−θ_{τ,j}(ϖ))F_τʲ⊂F_τʲ⁻¹`. Represent this filtration moduli problem as a closed subscheme
of the relative flag scheme and construct its projective forgetful map to the Deligne–Pappas
model. Prove it is smooth over `O` of relative dimension `[F:ℚ]`, including at ramified `p=2`,
by the splitting local deformation charts. The ordinary locus has a unique such filtration,
so the forgetful map restricts to an ordinary-locus isomorphism.

Construct the graded Hodge lines `ω_θ=F_τʲ/F_τʲ⁻¹`. Inside `H¹_dR,τ` put
`G_τʲ=(ϖ−θ_{τ,j}(ϖ))⁻¹F_τʲ⁻¹` (preimage under multiplication), prove that
`P_θ=G_τʲ/F_τʲ⁻¹` is locally free of rank two, and define `δ_θ=det P_θ` using the
polarized pairings. Prove base change, integer tensor/dual operations and compatibility
with prime-to-`p` level and isogeny maps. On the generic fibre these are the embedding factors
of H5.3; the integral construction uses filtration quotients.

*Source:* [Diamond21], §2.2, pp.7–8, §§3.1–3.2, pp.9–12;
[Diamond22], §2.3, pp.3–4, §2.7, p.5;
[Stacks, tag 07S7](https://stacks.math.columbia.edu/tag/07S7) (free finite quotient) and
[tag 0CCJ](https://stacks.math.columbia.edu/tag/0CCJ) (effective polarized-family descent).

*Needs:* HilbertModularVarietiesAndShimuraCurves H2.2 (the Deligne–Pappas integral Hilbert model),
H2.2a (finite étale descent with an ample line), H2.2b (scheme representability of that model), H2.6
(ordinary locus), H5.3 (Hilbert Hodge splitting and descent);
AbelianSchemesAndArithmeticModuli A4 (polarized de Rham Hodge sequence);
AlgebraicModuliForArithmeticGeometry §§1.3, 3.5 (relative flag schemes and polarized descent);
AlgebraicVectorBundles L0A–L0C.
*Lean:* none; specified in the README only.

**Checks.**

- If `p` is unramified, each ordered filtration has length one and the forgetful map is an
  isomorphism; the lines are the integral embedding factors.
- For `F=ℚ(√2)`, `p=2`, the construction stays smooth and retains two graded lines although the
  two embeddings have the same residue; it uses no inverse of `2√2`.
- At full level `N=3`, `p=2`, descend from a common auxiliary full level such as `M=15`
  with `μ_5` level. The resulting universal polarized family exists even though H2.2's
  `μ_N` contract starts at `N≥4`; H4.6's polarization-class quotient is not this family.
- Over the ordinary locus the flag fibre is one point, whereas the whole ramified
  Deligne–Pappas model need not be smooth; its forgetful map is not declared an isomorphism there.

### 7.2 Cusps and stabilizers at prime-to-p level

Construct `ramifiedHilbertCuspData`. For arbitrary totally real `F` and sufficiently small
prime-to-`p` level `U`, classify the cusps by exact sequences `0→I→H→J→0` of projective
`O_F`-modules, with `I,J` invertible, prime-to-`p` polarization orientation and level orbit.
Identify this classification with `B(F)_+\GL₂(A_{F,f})/U` and its polarized version.
Give the map to determinant component classes, the full stabilizers (translations, diagonal
units and finite level actions), and all change-of-representative maps and cocycle laws.

At `U(N)`, identify the character lattice `Λ=d_F⁻¹I⁻¹J` and its trace-dual `J⁻¹I`, with
series degrees in `N⁻¹Λ` and splitting-change pairing `Tr(βNt) mod N`. Prove integrality,
perfectness and naturality of this pairing and compatibility with level change. Compare with
ShimuraCompactifications §8.14's cusp data, lattice identity and trace-pairing naturality on their
stated tame-level range, translating
polarization, dual-lattice and level conventions. Construct these data at the additional
prime-to-`p` levels directly from the lattice description and finite fine-level descent.
H3 supplies the polarization/unit quotients, rather than this cusp classification.

*Source:* [Diamond21], §7.1, equation (17) and cusp classification, pp.31–32;
[Diamond22], §2.2, p.3, §§2.3–2.5, pp.3–5.

*Needs:* HilbertModularVarietiesAndShimuraCurves H0.3–H0.5 (trace-dual lattices),
H1 (level and polarization data), H3 (unit/polarization quotients);
ShimuraCompactifications §8.14 (cusp data, the lattice identity and naturality of the trace pairing);
AdelicAlgebraicGroups §§4.2–4.3; SchemeAndStackFoundations Layer 1 (quotient descent).
*Lean:* none; specified in the README only.

**Checks.**

- At full prime-to-`p` level the polarized cusp retains its orientation; taking its positive-unit
  orbit recovers the unpolarized cusp with the actual residual stabilizer.
- For `F=ℚ(√2)`, `p=2`, full fine level `N=3` is allowed although ShimuraCompactifications' hypothesis (8-a) excludes
  the tame ideal `(3)`; the character lattice retains the inverse-different factor.
- Changing a splitting by `β` multiplies degree `t` by `ζ_N^{−Tr(βNt)}`. At `t=0` this phase
  is one; diagonal-unit coefficient characters remain and cannot be dropped.

### 7.3 Ordinary gluing of the splitting compactifications

Construct `ramifiedHilbertBoundaryModel`. Choose complete smooth projective admissible cusp fans
with compatible invariant integral piecewise-linear polarization functions, using
ShimuraCompactifications §0.15. Starting with H2's open Deligne–Pappas model `Ỹ₋`, construct its boundary
by ShimuraCompactifications Layers 0–6's polarized torus embeddings and semi-abelian degeneration charts:
the toric degeneration satisfies the Deligne–Pappas polarization condition,
and its ordinary charts glue to `Ỹ₋` by that moduli interpretation. Contract
to the normal minimal model using the parallel Hodge section algebra and
proper Stein factorization. In this instance the Hodge positivity argument
uses the finite polarized Hilbert moduli map to Siegel minimal space: the
parallel product of the embedding lines is its pulled-back determinant
Hodge line. Prove finiteness after the cusp contraction by the finite
endomorphism/polarization data and the cusp lattice maps, so that the ample
Siegel Hodge power supplies finite generation and projectivity. These are
the Deligne–Pappas variants of ShimuraCompactifications Layer 7's argument, without inverting the different.
Then glue `Ỹ` to the **ordinary** locus of
`Ỹ₋^tor` along `Ỹ^ord ≃ Ỹ₋^ord`; do the same with `Ỹ₋^min`. Here the ordinary
locus includes the whole boundary. Prove that this produces `Ỹ^tor`, `Ỹ^min`
and a projective map `π:Ỹ^tor→Ỹ^min`, restricting to the identity on `Ỹ`.
For these smooth projective admissible fans, every relevant component of `Ỹ^tor` is smooth and
projective over `O`; `Ỹ^min` is normal, flat and projective componentwise.
Its reduced boundary consists of copies of `Spec O` after the chosen base
extension, and is independent of the fan. The universal abelian scheme extends
to a semi-abelian scheme on `Ỹ^tor`.

The fan polarization supplies projectivity of `Ỹ₋^tor` over `O`; the projective flag map then
supplies projectivity of `Ỹ^tor` over `O` and of its contraction to the separated minimal model.
For unrestricted admissible subdivisions assert properness of the refinement map;
projectivity assertions use compatible projective refinements and their polarization functions.

The construction checks the ordinary identification, rather than postulating
it: the ordinary `O_F`-linear Hodge module has its unique ordered splitting
filtration, also for the toric part of the degeneration. The scheme of admissible
filtrations is closed in a relative flag scheme over `Ỹ₋^tor`, hence projective;
on the ordinary locus it has that unique section. This identifies its open and
boundary charts with the asserted gluing and supplies properness, which gluing
alone would not imply. Smoothness is checked on 7.1's open charts and ShimuraCompactifications Layer 0's smooth
toric boundary charts. The minimal contraction is formed using its Layer 7's parallel
Hodge section algebra and the ordinary identification; normality and
`π_*O=O` follow from the completed charts and Stein factorization. No inverse
of the different or of `p` is introduced.

*Source:* [Diamond22], §§2.3–2.5, pp.3–5, §§2.7–2.9, pp.5–7;
[Diamond21], §7.1, pp.31–33, §7.2, p.34;
[LanPEL], Definition 7.3.1.3, Proposition 7.3.1.4, pp.566–567, Theorem 7.3.3.4, p.572.

The API:

- `ramifiedHilbertBoundaryModel_open`: the open piece is 7.1's splitting model,
  and its map to the Deligne–Pappas model is the forgetful map.
- `ramifiedHilbertBoundaryModel_ordinary`: the forgetful map is an isomorphism
  on the ordinary loci, including all boundary strata.
- `ramifiedHilbertBoundaryModel_semiabelian`: restriction of the extended
  family is the universal family and its cusp uniformization is the Tate
  semi-abelian degeneration with the given `O_F`-action and polarization.
- `ramifiedHilbertBoundaryModel_refine`: a fan subdivision gives a proper map,
  the same minimal model and the coefficient/refinement comparisons of ShimuraCompactifications Layer 4 on
  these actual charts.
- `ramifiedHilbertBoundaryModel_level`: compatible fine level maps and
  prime-to-`p` isogenies extend, after refining fans; identities and compositions
  agree on the dense open and hence on the normal compactification.

*Needs:* 7.1 (`ramifiedHilbertOpenSplittingModel`), 7.2
(`ramifiedHilbertCuspData`); HilbertModularVarietiesAndShimuraCurves H2.2
(Deligne–Pappas family), H3 (polarization/unit quotients);
ShimuraCompactifications Layers 0–2 (torus embeddings, gluing and algebraization),
§0.15 (`ArithmeticFan.exists_smoothProjective_refinement`, including polarization functions),
Layer 4 (§4.1 `ToroidalRefinement`, §4.3 `ToroidalHeckeSpan`), Layer 6 (§6.1 `SemiAbelianScheme`,
§6.7 `UniversalDegeneration`), Layer 7 (§7.13 `IntegralToroidalModel.hodgeLine_semiample`,
§7.14 `IntegralToroidalModel.hodgeSectionAlgebra_fg`, §7.17 `IntegralMinimalModel.hodgeLine_ample`);
SchemeAndStackFoundations Layer 4 (§4.9).
*Lean:* none; specified in the README only.

**Checks.**

- Over the ordinary open the added filtration is unique, so the glued model
  has one copy of that open, rather than a flag-variety fibre over each point.
- At a maximal cusp the semi-abelian fibre is the torus with the specified
  character lattice; its Hasse invariant is a unit, also at `p=2`.
- Subdividing a two-dimensional cusp cone changes its toroidal exceptional
  divisors but leaves its minimal cusp `Spec O` fixed. Identifying the toroidal
  and minimal models would fail this check.
- On the quadrant subdivided by `(1,1)`, `pol(x,y)=x+y+min(x,y)` is integral and has the
  prescribed cones as its linearity domains. Its values `1,1,3` on `(1,0),(0,1),(1,1)` have
  §0.15's superadditive sign. Smoothness of the two cones alone supplies no polarization data.

### 7.4 Splitting-filtration lines on degeneration charts

Construct `ramifiedBoundaryCoefficientLines`. For a cusp
`0→I→H→J→0`, with its orientation and level, put `Λ=d_F⁻¹ I⁻¹J`.
On the formal torus-embedding cover `Ŝ_c`, the Tate family is the degeneration
of `(d_F⁻¹ I ⊗ G_m)/q^{d_F⁻¹J}`. Its invariant differentials identify with
`I⁻¹⊗O_{Ŝ_c}`. Extend the ordered 7.1 filtration on these differentials and the
dual family: if `τ` lies below the ordered embeddings `θ_{τ,1},…,θ_{τ,e}`,
its filtration is given by the successive factors of the uniformizer
polynomial, not by integral eigenspace idempotents. Its graded lines and their
determinant partners, denoted `ω_θ^tor, δ_θ^tor`, restrict to 7.1's lines and have
canonical cusp descriptions `(I⁻¹)_θ` and `(d_F(IJ)⁻¹)_θ` respectively.
Here `d_F(IJ)⁻¹` means **the different multiplied by `(IJ)⁻¹`**.
For arbitrary integer vectors `k,m`, the tensor product of these lines and
duals has cusp coefficient line
`D_{k,m,c}=⊗_θ (I⁻¹)_θ^{k_θ} ⊗ (d_F(IJ)⁻¹)_θ^{m_θ}` over `O`.

Define the maps on the torus chart first; on the overlap with the open
abelian family they are the invariant-differential and polarization maps.
Faithful restriction on the normal charts then glues them. In the residue
field, the `θ_{τ,j}` factor of an invertible `O_F`-module `L` is identified
with the corresponding successive `𝔭`-power quotient of `L`, tensored via
`τ`; distinct embeddings may coincide in the residue field without merging
these graded lines. The construction is formally canonical and survives
arbitrary Noetherian `O`-algebra coefficients, since the lines and their chart
identifications are locally free before base change.

*Source:* [Diamond21], §7.1, equations (17)–(20), pp.31–33,
Proposition 7.1.1, p.34, and §7.2, equation (26), p.37;
[Diamond22], §2.9, pp.6–7, §6.2, pp.23–25.

The API:

- `ramifiedBoundaryCoefficientLines_restrict`: the open restriction is the
  7.1 splitting-filtration coefficient, with its chosen ordering.
- `ramifiedBoundaryCoefficientLines_tate`: the completed coefficient is
  `D_{k,m,c}⊗O_{Ŝ_c}`, including both different and determinant factors.
- `ramifiedBoundaryCoefficientLines_tensor`: integer addition, duals and the
  tensor unit agree with the canonical chart trivializations.
- `ramifiedBoundaryCoefficientLines_baseChange`: base change commutes with
  the coefficient, filtration quotients and chart isomorphisms.
- `ramifiedBoundaryCoefficientLines_transport`: the isogeny/level maps of
  7.3 act by their actual maps on `I,J` and the polarization;
  these maps compose and preserve the filtration order.

*Needs:* 7.3 (`ramifiedHilbertBoundaryModel`);
7.1 (ordered splitting lines), 7.2 (cusp lattices and transport);
HilbertModularVarietiesAndShimuraCurves H3 (polarization/unit quotients); 0.4 (`associatedCoefficient`); 5.1
(`boundaryCoefficientChart`); AlgebraicVectorBundles L0A–L0C (tensor, dual,
pullback and determinant of finite locally free sheaves).
*Lean:* none; specified in the README only.

**Checks.**

- At `k=m=0`, the coefficient and all chart maps are the structure sheaf and
  its identity, with no residual different factor.
- For `F=ℚ(√2)` at `p=2`, the two embeddings of `√2` coincide modulo the
  maximal ideal. On `O[u]/(u²−2)` the ordered first line can be generated by
  `u+√2`, and its quotient is another rank-one `O`-module. Reducing the two
  graded lines retains two lines; using the nonintegral eigenspace
  projectors, whose denominators involve `2√2`, fails.
- A determinant exponent `m_θ=1`, with all other exponents zero, gives
  `(d_F(IJ)⁻¹)_θ`, not `(d_F IJ)⁻¹_θ`. These differ at a ramified prime.
- Taking all `k_θ=1`, `m=0`, gives the determinant **over the base ring** of
  the rank-`[F:ℚ]` differential module, consistent with 11.15.

### 7.5 Completed cusps, units and the minimal coefficient

Construct `ramifiedHilbertFormalDescent`. With 7.3–7.4's model and
lines, choose a splitting of `H` and `ζ_N`. The formal torus-embedding cover
has section ring `O[[q^t]]_{t∈N⁻¹Λ_+∪{0}}`, with the fan topology. Completing
and gluing over the fan gives this completed series ring, rather than its
finite-support monoid algebra. The toroidal cusp is the quotient by the
specified cusp-unit lattice. The completion of the minimal coefficient
`j̃_*Ã_{k,m,R}=π_*Ã^tor_{k,m,R}` is its `D_{k,m,c}`-valued invariant series.
Prove coherence for every Noetherian `O`-algebra `R` by the formal coefficient
calculation and Koecher argument on these charts.

Retain the full cusp stabilizer. In the conventions of [Diamond21], for
`γ=(α β;0 δ)∈Γ_{c,U}`, the coefficient relation is
`r_{α⁻¹δ t}=ζ_N^{−Tr_{F/ℚ}(β α⁻¹ N t)} χ_m(α)χ_{k+m}(δ) r_t`.
Here the exponent means the integer `Tr(β α⁻¹Nt)` modulo `N`; for
a splitting change by `β`, the level pairing is `Tr(βNt) mod N`. In particular the
fine polarized subgroup gives `r_{α²t}=χ_k(α)r_t`; the positive-unit quotient
adds its determinant-character relation. Changing the splitting by `β`
multiplies `q^t` by `ζ_N^{−Tr(βNt)}` in this indexing. Give the cocycle and
representative-change isomorphisms, so these are descriptions of one sheaf,
not coordinate-dependent scalar expansions.

For sufficiently small prime-to-`p U` with
`χ_{k+2m,R}|_{O_F^×∩U}=1`, take the positive-unit quotient and then the finite
normal fine-level quotient. This gives the coefficient on `Y_R`, its coherent
minimal extension, and the same completed chart relation. Descent is an
equalizer of transported sections; no division by a group order is used.
The reduced toroidal boundary ideal consists locally of monomials vanishing
on every boundary ray. On a complete Hilbert cusp fan its global series have
precisely zero constant term: nonzero totally positive degrees pair
positively with every ray. The boundary quotient is `O`-flat on the smooth
toric cover, so the coefficient/boundary sequence remains exact after
arbitrary coefficient base change; taking invariants uses only left exactness.

*Source:* [Diamond21], equations (18), (20)–(23), pp.32–36, and
Proposition 7.2.1, p.37; [Diamond22], §§2.9–2.10, pp.6–8, §6.3, pp.25–26.

The API:

- `ramifiedHilbertFormalDescent_completed`: the minimal completed module
  embeds into the stated line-valued series as exactly the transported
  invariant families; it is not asserted to be an invertible minimal sheaf.
- `ramifiedHilbertFormalDescent_changeSplitting`: the phase formula above
  intertwines the two formal restrictions and fixes the constant coefficient.
- `ramifiedHilbertFormalDescent_units`: the full `Γ_{c,U}` relation, including
  both weight characters, is equivalent to descent.
- `ramifiedHilbertFormalDescent_refine`: formal restriction commutes with
  fan subdivision, fine-level transport and prime-to-`p` isogeny maps.
- `ramifiedHilbertFormalDescent_boundary`: the completed subcanonical
  coefficient is the zero-constant submodule, with the indicated flat
  boundary sequence before taking invariants.
- `ramifiedHilbertFormalDescent_coefficients`: coefficient maps commute
  with restriction and coefficient extraction; no arbitrary-base-change
  isomorphism for invariant modules is asserted.

*Needs:* 7.2 (`ramifiedHilbertCuspData`), 7.3–7.4; ShimuraCompactifications Layer 0 (completed torus charts),
Layer 4 (§4.9 `ToroidalRefinement.pushforward_boundaryIdeal`), Layer 7 (formal functions and the Koecher argument
for formally canonical coefficients); AdicSpacesPartIII F0 (completion);
SchemeAndStackFoundations §§1.1, 1.23 (quotient descent), §4.9 (proper formal functions);
HilbertModularVarietiesAndShimuraCurves H3 (unit and level quotients).
*Lean:* none; specified in the README only.

**Checks.**

- The series `Σ_{n≥0}q^{nt}` on a fixed cone chart is a valid completed local
  section for a positive `t`; a finite-support definition loses it. This is
  a local test and does not assert invariance under the global cusp units.
- At `t=0` the splitting phase is `1`, but the stabilizer still acts by
  `χ_m(α)χ_{k+m}(δ)`. A scalar constant in a nontrivial coefficient line
  cannot be declared invariant automatically.
- With zero weights, the subgroup relation is
  `r_{α²t}=r_t`; a single nonzero coefficient at a degree moved by `α²` fails
  descent. With nonzero `k`, replacing this by the same unweighted relation
  also fails.
- On a smooth cone with boundary coordinates `x,y`, the reduced boundary
  ideal is `(xy)`, not `(x,y)`. Its quotient is flat over `O`, and a strictly
  positive Hilbert degree lies in that ideal on every such chart.

### 7.6 Cusps detecting the residue components

Prove `ramifiedHilbertCuspDetection`. For fine prime-to-`p` level, a set of
cusps whose determinants cover `F_+^×\A_{F,f}^×/det U` meets every geometric
irreducible component of every fibre needed in the expansion principle,
including fibres over characteristic `2` at a ramified prime. Use the smooth
projective toroidal model of 7.3 with its chosen complete smooth projective fans and
polarization functions; its geometric connected components
are geometrically integral, have constant labels given by those determinant
classes, and each has boundary cusps. Formal restriction of a section of a
locally free coefficient to the selected completed cusp neighbourhoods is
therefore jointly faithful on each geometric fibre. The same assertion over
an integral coefficient base follows by localization and the Krull
intersection argument of 12.5; finite prime filtrations and 12.6 then give the
arbitrary-coefficient assertion of 12.18. The latter two steps are consumers,
not prerequisites of this geometric target.

To prove the geometric claim, compute the generic components by the Hilbert
adelic description and strong approximation for `Res SL₂`. The cusps map onto
the same determinant classes. After the chosen component base extension,
smoothness makes the closures of the generic components open and closed,
flat and proper over the normal DVR `O`. Each has generic global functions
equal to `Frac O`. Stein factorization therefore gives `f_*O=O` and
geometrically connected fibres. Smooth connected fibres are irreducible, since
irreducible components of a regular scheme are disjoint. Each chosen cusp
extends over `O` on the proper model and hence meets the corresponding
residue fibre. The boundary lies in the ordinary locus where the splitting
and Deligne–Pappas charts agree. This uses neither a characteristic-zero-only
completion nor an assumption that every Iwahori component contains a cusp.

*Source:* [Diamond22], §§2.7–2.10, pp.5–8, Proposition 6.2.1 and its proof
and warning, p.24; [Diamond21], Proposition 7.2.2, p.37;
[StacksConnected], Lemma 37.53.6, tag 0AY8. The smooth-proper Stein
argument supplies the fibrewise form used here.

*Needs:* 7.3, 7.5; HilbertModularVarietiesAndShimuraCurves
H1 (adelic components); 7.2 (`ramifiedHilbertCuspData`); AdelicAlgebraicGroups §4.2 (strong
approximation), §4.3 (arithmetic quotients); SchemeAndStackFoundations Layer 4
(§4.9); ShimuraCompactifications Layers 0–2 (boundary incidence).
*Lean:* none; specified in the README only.

**Checks.**

- On a component with one selected cusp, an identically zero completed
  restriction forces a section to vanish on the integral geometric fibre.
- For two determinant classes, choosing cusps in only one leaves the other
  component undetected; connectedness of the union cannot replace the labels.
- A fine prime-to-`2` level for `ℚ(√2)` retains the same cusp detection in its
  characteristic-`2` fibre. The assertion excludes Iwahori level, whose
  special fibre can have a component disjoint from all cusps.

### Examples

At a ramified quadratic prime the ordered filtration has two rank-one
successive quotients even when both embeddings have the same residue.
At a cusp the coefficient is a tensor of actual fractional-ideal lines;
the different and the cusp-unit characters survive reduction. These two
facts prevent replacing the construction by the split characteristic-zero
Hodge bundle or by scalar series.

### Dependencies

0.4, 5.1; HilbertModularVarietiesAndShimuraCurves H1–H3;
ShimuraCompactifications Layers 0–7; SchemeAndStackFoundations Layers 1–2, 4;
AdicSpacesPartIII F0; AdelicAlgebraicGroups §§4.2–4.3; AlgebraicVectorBundles L0A–L0C.

## Layer 8: horizontal logarithmic periods and support comparisons

This layer supplies the horizontal boundary theory needed here, beyond the
vertical semistable model-period complexes in PadicHodgeTheory. Let `k/ℚ_p`
be finite, `C=Ĉk̄`, `X/k` smooth and proper and `D=∪D_i` a strict normal
crossings divisor; put `U=X−D`. Use the associated fs log structure on
`X^an`. A toroidal Shimura model is taken at neat level with smooth fans;
passing to such a model and comparing refinements is part of 5.5.
All coefficient representations are finite-dimensional and algebraic.

### 8.1 The boundary Kummer sites and their perfectoid basis

Construct `horizontalLogSites` on PrismaticCohomologyPartIV §8.60's shared carriers for a smooth
pair and its closed strata. Use `TauCeti.LogAdic.LogStructure`, `logification`, `logPullback` and
`IntegralChart` for the divisorial structure and its pullback to each stratum. These spaces are
locally noetherian and fs, so their Kummer-étale category, topology and finite-free local systems
are precisely `TauCeti.LogAdic.KummerEtaleSite` and the supplied
`NoetherianFsLogAdicSpace.kummerSite`, `.kummerTopology`, `.LocalSystem` interfaces.
Construct the additional pro-Kummer-étale site as the corresponding locally pro-Kummer-étale
limit site, with its map `ν` to the Kummer-étale site. Locally use charts
`ℕ^r→O_X`, `e_i↦T_i`, for the boundary, and étale smooth coordinates in the
remaining directions. In boundary directions use all positive root orders,
indexed by divisibility, with chart monoids `(1/n)ℕ^r` and colimit `ℚ_≥0^r`.
Adjoin roots of invertible smooth coordinates after localizing them, over
the cyclotomic perfectoid base. These pro-Kummer presentations are log
affinoid perfectoid: their colimit monoids are divisible by every positive
integer. Distinguish the site object `W=lim W_n` from its associated completed
affinoid perfectoid space `Ŵ=Spa(R,R⁺)`. The `p`-power subtower supplies the
perfectoid-ring calculation; pass to all roots by prime-to-`p` Kummer
extensions and completion. Use the all-root presentations for the basis,
Kummer strictification, acyclicity and descent.

Use the supplied fs fibre products; prove the additional pro-site basis, fibre-product and descent
properties from saturated monoid pushouts, ordinary adic étale descent and the toric completed-ring calculation.
The completed structure sheaf on such a basis object `W` has value its
perfectoid ring `R`; `H^{>0}(W,Ô⁺/p)` is almost zero and
`H^{>0}(W,Ô)=0`. Prove `ν_*Ô=O` on the arithmetic Kummer-étale site by the
root-tower continuous-cohomology calculation and étale descent. This is
function descent in the horizontal logarithmic setting, not just the
ordinary pro-étale theorem on `U`.

*Source:* [DLLZ], §§2.2–2.3, pp.7–20, §§3.1–3.3, pp.21–39,
§§5.1–5.4, pp.70–81, especially Definition 5.3.1(4), Lemma 5.3.4 and
Remark 5.3.5, pp.74–75, and Theorems 5.4.3–5.4.4, pp.79–81;
[DLLZRH], §2.3, pp.14–20.

The API:

- `horizontalLogSites_forgetBoundary`: for `D=∅` recover the ordinary étale
  and pro-étale sites, structure sheaves and projection.
- `horizontalLogSites_rootChart`: evaluation on a chart gives the completed
  monoid algebra with the specified roots and cyclotomic Galois action.
- `horizontalLogSites_pullback`: a morphism of smooth pairs gives compatible
  site/structure-sheaf maps; identities and compositions agree.
- `horizontalLogSites_descent`: finite locally free coefficients and their
  morphisms descend on the stated basis; completed functions have the
  acyclicity and `ν_*Ô=O` properties above.

*Needs:* PrismaticCohomologyPartIV §8.60 (shared log-adic structures, logification, pullback,
integral fs charts, Kummer-étale site, topology and finite-free local systems);
ComplexComparisonPartII C5.5 (log differentials and the algebraic/analytic log comparison);
AdicEtaleGeometry §§A1.5–A1.7, A1.12 (étale sites, descent and the pro-étale site); AdicSpacesPartII Layer R0 and AdicSpacesPartIII Layer R2
(analytic charts); PerfectoidSpaces P0–P4 (almost modules, completed root algebras, tilting,
almost purity), P7.11–P7.12 (limits and gluing), P6.8, P7.16
(profinite products and the pro-étale site); PadicHodgeTheory §2.1
(completed pro-étale structure sheaves).
*Lean:* none; specified in the README only.

**Checks.**

- With `D=∅`, the Kummer-étale site is the supplied `NoetherianFsLogAdicSpace.trivialLogSite`,
  and its pro-site is the ordinary pro-étale site; no boundary root coordinates or extra inertia remain.
- On the pair `(disc,{T=0})`, `T↦S^n` is Kummer-étale on the log sites
  although its underlying map is ramified at zero. An ordinary étale-only
  site rejects this required cover.
- With one boundary coordinate, `ℕ[1/p]` is not divisible by a prime `ℓ≠p`;
  the `p`-power presentation alone fails the log affinoid perfectoid condition,
  whereas the all-root colimit `ℚ_≥0` satisfies it.
- On two boundary coordinates the root inertia is the product of two
  cyclotomic root directions. Saturating a monoid pushout is necessary:
  identifying roots without saturation can produce torsion or extra components.
- At a boundary stratum `T=0`, the root extension retains its log direction;
  replacing the stratum's log structure by the trivial one loses it.

### 8.2 Canonical Kummer coefficient systems

Construct `canonicalKummerCoefficient`. For an algebraic representation `V`
of the coefficient group over a finite `p`-adic field `L`, choose a stable
lattice at a sufficiently small `K_p` and use 3.5's canonical étale tower on
`U`. Extend every finite quotient of that lattice by `j_{két,*}` to `X_{két}`,
then form the compatible `ℤ_p`-system and its rational pro-Kummer pullback.
Prove the extensions are local systems and `R^{>0}j_{két,*}=0` for the finite
quotients. The normal finite covers trivializing each quotient extend by
the Kummer version of Abhyankar's lemma; after a root cover they are ordinary
étale and the assertion reduces to purity of a constant sheaf. Thus the
rational object is independent of the lattice and restricts to 3.5 on `U`.
Its cohomology agrees with the ordinary étale cohomology of `U` by the site
comparison, with derived inverse limits taken before rationalization.

For the neat toroidal Shimura pair, prove geometric boundary monodromy is
unipotent: on a cusp it is the image in `V` of the unipotent radical of the
rational boundary group. The toric generators have commuting nilpotent
logarithms, matching the residues of 5.7. This assertion concerns geometric
boundary inertia; it does not assert that arithmetic Galois acts unipotently.

*Source:* [DLLZ], Theorem 4.6.1 and Corollary 4.6.7, pp.68–69,
Corollaries 6.3.4–6.3.5 and Lemma 6.3.6, pp.88–89; [DLLZRH], §5.2, pp.52–56;
[RC22], §4.2, pp.21–23.

The API:

- `canonicalKummerCoefficient_restrict`: recover the original étale
  representation, its lattice quotients and transition maps on `U`.
- `canonicalKummerCoefficient_tensor`: the rational construction preserves
  tensor products, duals and the unit; it is exact and faithful.
- `canonicalKummerCoefficient_level`: coefficient maps, level pullback and
  prime-to-`p` Hecke pullback commute with the extension and compose.
- `canonicalKummerCoefficient_monodromy`: the cusp inertia logarithms are
  nilpotent and their images under tensor maps agree with boundary residues.
- `canonicalKummerCoefficient_cohomology`: the finite-quotient comparison
  and its derived inverse-limit form identify cohomology on `U` and `X_{két}`.

*Needs:* 3.5 (`etaleCoefficientLocalSystem`), 3.8 (`coefficientTensorHecke`),
5.7 (`logarithmicConnectionExtension`); 8.1; ShimuraCompactifications
Layer 1 (cusp unipotent groups), Layer 6 (degeneration monodromy);
AdicEtaleGeometry §§A1.2–A1.7 (finite étale charts and descent);
ClassicalAdicEtaleCohomology Layer 8, §8.2 (proper algebraic/analytic
comparison, applied to the normalized finite covers); SchemeAndStackFoundations
Layer 2 (finite constructible algebraic cohomology);
EnhancedDerivedSheaves §E2:towers.1 (derived limits).
*Lean:* none; specified in the README only.

**Checks.**

- The unit representation extends to the constant rational sheaf on the
  Kummer site, including its boundary log points.
- For a Tate elliptic degeneration, geometric inertia is a nontrivial
  unipotent shear on the standard coefficient. Extending by the ordinary
  invariant stalk would lose rank; the Kummer local system retains rank two.
- Changing a lattice to `p` times that lattice changes the integral system
  but gives the same rational coefficient and comparison maps.
- A nontrivial finite boundary character can extend on the Kummer site, but
  does not satisfy the unipotent subcategory used by 8.3 below.

### 8.3 Logarithmic periods and the unipotent tensor comparison

Construct `unipotentLogPeriodComparison`. On 8.1's basis form `A_inf`
from `Ô^{♭+}`, `B_dR⁺` by completion along `ker θ`, and `B_dR=B_dR⁺[1/t]`.
Construct the structural `O B_{dR,log}` by adjoining the logarithmic boundary
ratios and completing for the period filtration. On a root chart it has the
formal-power-series description over `B_dR⁺` in the logarithmic coordinate
differences; its connection differentiates those variables into `dlog T_i`
(and the ordinary smooth coordinate differentials). Prove the **filtered**
logarithmic Poincaré lemma and `gr^a B_dR=Ô(a)`. These are horizontal-log
extensions of the period rings and local Poincaré lemma imported below.

For a de Rham rational local system with unipotent geometric boundary
monodromy define
`D_{dR,log}(L)=μ_*(L̂⊗O B_{dR,log})` on `X^an`.
Prove this is a filtered locally free module of the full rank, with integrable
log connection, Griffiths transversality and nilpotent residues, and that the
natural period comparison is a filtered horizontal isomorphism after tensoring
with `O B_{dR,log}`. Prove exact tensor, dual and pullback compatibility on this
subcategory. On root charts, use the local period Poincaré lemma, the
Tate–Sen decompletion calculation for the cyclotomic direction, and the
nilpotent boundary logarithms; these give coherence and descent of the
filtered module. Nilpotence removes the residue-exponent carries that would
otherwise obstruct tensor compatibility.

For 8.2's Hodge-type automorphic coefficients identify this object with
3.6/5.7's canonical filtered log extension. Prove the identification first
for relative `H¹` of the universal abelian family using the relative de Rham
comparison on the open and the nilpotent-residue extension on the cusp
uniformization, then for tensors, duals and their algebraic direct summands.
Characteristic zero and a faithful tensor representation of `G` give all
algebraic coefficients. This route requires no general exceptional-type
p-adic Riemann–Hilbert identification.

*Source:* [DLLZRH], §2.3, Proposition 2.3.15, pp.18–19, §2.4, pp.20–22,
Theorems 3.2.7 and 3.2.12, pp.26–27, §§3.3–3.5, pp.27–41,
and Theorem 5.3.1, pp.56–57, with its Hodge-type proof in §5.5, pp.62–64;
[RC22], equation (4.1), p.22.

The API:

- `unipotentLogPeriodComparison_poincare`: the horizontal period sheaf and
  its filtered log de Rham resolution are quasi-isomorphic.
- `unipotentLogPeriodComparison_associated`: the associated filtered
  bundle is the full-rank canonical nilpotent-residue extension above.
- `unipotentLogPeriodComparison_tensor`: the unit, tensors, duals and
  direct-summand projectors commute with comparison, including filtrations.
- `unipotentLogPeriodComparison_graded`: on the pro-Kummer site the
  Hodge–Tate filtration of `L̂⊗Ô` has graded piece
  `gr^j D_{dR,log}(L)⊗Ô(−j)`.
- `unipotentLogPeriodComparison_functorial`: maps of admitted pairs and
  coefficients commute with the construction; for finite étale maps the
  comparison also commutes with trace, checked after local trivialization.

*Needs:* 8.1–8.2; 1.1, 1.4 (faithful tensors and frame torsors);
3.6–3.8; 5.7; PadicHodgeTheory §§2.1–2.4
(completed structure sheaves, periods on affinoid perfectoids and profinite products,
structural de Rham sheaves, rational acyclicity, Poincaré and Faltings),
§0.1 (the Tate–Sen and de Rham-ring input from PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3),
§§7.1–7.3 (relative `B_dR⁺` local systems, filtered connections and the relative
Hodge–Tate filtration, including its first step); ComplexComparisonPartII C5.6
(nilpotent-residue canonical extensions); EnhancedDerivedSheaves Layers E1, E2:towers
(derived sheaf descent and inverse limits); DerivedDeRhamCohomology §§1.14–1.22
(filtered derived categories, filtered completion and completed tensors).
*Lean:* none; specified in the README only.

**Checks.**

- For the unit local system the bundle is `(O_X,d,Fil⁰=O_X)`, the boundary
  residues vanish, and the associated period map is the unit isomorphism.
- For the Tate shear with inertia logarithm `N²=0`, the log extension has
  nilpotent residue given by that monodromy normalization; discarding `N`
  would give the wrong connection even though the ranks agree.
- `ℚ_p(1)` has Hodge filtration in degree `−1`; the graded comparison
  supplies `Ô(1)`. Using `Ô(−1)` reverses the Tate convention.
- Two rank-one boundary systems with residue exponents `3/4` have tensor
  exponent normalized to `1/2`, whereas tensoring their canonical lattices
  adds to `3/2`. This excludes a tensor assertion for all quasi-unipotent
  systems; the unipotence hypothesis is essential.

### 8.4 Ordinary logarithmic cohomology comparison

Prove `ordinaryLogCohomologyComparison`. For the proper smooth pair and a
stable lattice in an admitted de Rham, unipotent local system `L`, construct
canonical filtered isomorphisms
`H^i_et(U_k̄,L)⊗B_dR ≃ H^i(X,DR_log(D_{dR,log}(L)))⊗_k B_dR`
after rationalization. Prove the log Hodge–de Rham spectral sequence
degenerates at `E₁` and its degree-zero period graded comparison is
`H^i_et(U_k̄,L)⊗C ≃ ⊕_a H^i(X,gr^a DR_log(D_{dR,log}(L)))⊗_k C(−a)`.
Here the left side is also the Kummer cohomology of 8.2, not the étale
cohomology of the compactification with an ordinary rank-deficient extension.
All maps are `Gal(k̄/k)`-equivariant; automorphic coefficients retain their
finite coefficient field, with scalar extensions along the chosen embedding.

Prove the log primitive comparison first, modulo `p^n`, on the root basis:
use almost purity, the Čech resolution of the Kummer trivializing covers,
and proper primitive comparison on their normal finite extensions over `X`.
The resulting map from finite Kummer cohomology tensored with `O_C/p^n`
to completed-structure-sheaf cohomology is almost an isomorphism. Finiteness
and derived inverse limits give the rational period comparison, using the
filtered resolution in 8.3. Strictness and degeneration are proved by
the period-filtration comparison and the cyclotomic graded calculation;
taking `gr⁰` produces the canonical direct sum above. A mere degenerating
algebraic spectral sequence would give only an associated graded vector
space, not this Galois-equivariant splitting.

*Source:* [DLLZ], Theorem 6.2.1, pp.85–87; [DLLZRH], Theorem 3.2.7(3),
p.26, Corollary 3.2.10, p.27, §3.6, pp.41–43, and §4.1, pp.46–48; [LLZ],
Theorem 3.1.10, p.18 (empty support subset), Theorem 5.5, p.49,
Theorem 6.2.3, pp.54–55.

*Needs:* 8.1–8.3; PadicHodgeTheory §2.7
(finite-coefficient primitive comparison and finiteness on proper smooth and
singular spaces, using PerfectoidSpaces §§P3.11–P3.13 for almost purity);
ClassicalAdicEtaleCohomology Layer 8, §8.2 (proper algebraic/analytic comparison);
EnhancedDerivedSheaves Layers E1, E2:towers (derived sheaves and limits);
DerivedDeRhamCohomology §§1.14–1.22
(filtered derived categories, filtered completion and completed tensors);
AdicCoefficientsAndComparisons L0 (integral systems, rationalization and
completed coefficient operations).
*Lean:* none; specified in the README only.

**Checks.**

- For `D=∅`, the statement is the proper smooth de Rham/Hodge–Tate
  comparison with its usual cyclotomic twists.
- For `U=G_m⊂P¹`, the unit coefficient gives
  `H¹_et(G_{m,k̄},ℚ_p)⊗C=C(−1)` and `H⁰(P¹,Ω¹(log{0,∞}))=k` in Hodge degree `1`.
- For the proper point and coefficient `ℚ_p(1)`, the only graded term is
  degree `−1`, giving `C(1)` in cohomological degree zero.

### 8.5 Boundary period kernels and compact supports

Construct `boundaryPeriodKernel`. For the full reduced boundary `D`, let
`X^{∂(a)}` be the disjoint union of its `a`-fold intersections (with `a=0`
meaning `X`), each with its induced log structure. Form the alternating
boundary restriction complex of completed structural and period sheaves.
Define the supported `A_inf`, `B_dR⁺`, `B_dR` and structural log-period
sheaves by the kernel from degree zero to degree one, with the induced
period filtrations. Prove that the whole boundary complex resolves that
kernel. On root charts the boundary quotient kills the completed ideal
generated by **all positive fractional roots** of the chosen boundary
coordinates. This is not just the quotient by the unrooted coordinate.
Prove strictness of boundary restriction, the supported log Poincaré lemma,
and that pushing its structural log resolution down gives
`DR_log(D_{dR,log}(L)(−D))`, including the induced connection on `O(−D)`.

This constructs a compact-support comparison distinct from the ordinary
one. Starting with `j_!` of the finite coefficient sheaves, prove the supported
primitive comparison using the exact boundary resolution and the ordinary
primitive calculation on all strata. Pass to the period completions and
rational coefficients using their acyclic root basis and derived inverse
limits. Construct the filtered comparison
`H_c^i(U_k̄,L)⊗B_dR ≃ H^i(X,DR_log(D_{dR,log}(L)(−D)))⊗_k B_dR`.
Prove its `E₁` degeneration and `gr⁰` comparison with
`⊕_a H^i(X,gr^a DR_log(D_{dR,log}(L)(−D)))⊗_k C(−a)`.
The finite coefficient groups are finite; rationalization and limits use
that finiteness rather than interchanging arbitrary products and limits.

Prove compatibility with the support-forgetting map, cup products, trace
and Poincaré duality paired with the dual coefficient; locally this is the
product of the period pairing and the residue/Serre trace on the log
complex. For a dimension-`d` pair, retain the étale trace target
`ℚ_p(−d)[−2d]` and its matching de Rham trace. Only the two support choices
`∅,D` are required here; the same boundary resolution also describes maps
between intermediate support choices without using them as prerequisites.

*Source:* [LLZ], §§2.4–2.5, pp.12–16, Definition 3.1.1 and
Theorem 3.1.10, pp.17–18, §§3.2–3.5, pp.18–30,
§4, pp.30–47, Theorems 5.5 and 5.10, pp.49–50.

The API:

- `boundaryPeriodKernel_empty`: empty boundary gives the ordinary period
  sheaves, comparison and cohomology.
- `boundaryPeriodKernel_resolution`: the alternating boundary complex is
  exact above its degree-zero kernel and is compatible with filtrations.
- `boundaryPeriodKernel_poincare`: the supported horizontal sheaf and its
  structural log de Rham complex are filtered quasi-isomorphic.
- `boundaryPeriodKernel_comparison`: the compact-support filtered
  comparison and its canonical `C(−a)` graded decomposition hold as above.
- `boundaryPeriodKernel_supportMap`: inclusion of the kernel into ordinary
  periods induces `H_c→H` and `DR_log(V(−D))→DR_log(V)` compatibly.
- `boundaryPeriodKernel_duality`: coefficient evaluation and trace commute
  with period comparison, support-forgetting, and finite étale pullback/trace.

*Needs:* 8.1–8.4; PadicHodgeTheory §2.7
(finite-coefficient primitive comparison and finiteness), §§2.2, 7.2
(period completions and lisse integral systems);
EtaleDualityAndPerverseSheaves §§0.1–0.6, 2.2 (traces and finite-coefficient duality);
EnhancedDerivedSheaves §0.4 (extension by zero);
EtaleCohomologyFoundations §§0.7, F.2.3, F.5 (localization and proper supports);
ClassicalAdicEtaleCohomology Layer 8, §8.2 (proper algebraic/analytic comparison);
EnhancedDerivedSheaves Layers E1, E2:towers; DerivedDeRhamCohomology §§1.14–1.22
(filtered derived categories, filtered completion and completed tensors);
SchemeAndStackFoundations Layer 2 (coherent cohomology and Serre trace).
*Lean:* none; specified in the README only.

**Checks.**

- Empty `D` makes the boundary complex have no positive terms, so the
  supported kernel equals the ordinary sheaf.
- On `G_m⊂P¹`, the unit coefficient gives `H_c⁰=0`,
  `H_c¹=ℚ_p` and `H_c²=ℚ_p(−1)`. The compact log complex uses
  `O(−2)→Ω¹(log{0,∞})(−2)=O(−2)`, whose Hodge pieces give these
  dimensions and twists. Untwisted ordinary coefficients fail this test.
- At a two-divisor crossing, the complex includes the intersection term
  with alternating signs. Omitting it counts the intersection twice and
  does not resolve the support kernel.
- The quotient by `(T)` in a root algebra leaves a nonzero nilpotent class
  of `T^{1/p}`; the quotient by the completed root ideal removes it.

### Examples

Ordinary `H¹(G_m)` has twist `−1`, while compact `H_c¹(G_m)` has twist zero.
The supported period kernel and the `−D` log complex distinguish them.
Nilpotent geometric boundary monodromy gives a tensor comparison; allowing
arbitrary normalized residue exponents would break that tensor assertion.

### Dependencies

1.1, 1.4, 3.5–3.8, 5.7; the named lower-tier period, étale, duality,
logarithmic, filtered-derived and sheaf-cohomology suppliers above. These
are horizontal-log constructions here; no period tower or BGG resolution
is an input to this layer.

## Layer 9: the Siegel dual BGG complex

Here `G=GSp₄`, `P_H` is the Hodge parabolic and `M≃GL₂×G_m` its Levi.
Work in characteristic zero over a splitting field, with the coefficient
field and the parabolic conventions of Layer 0/Layer 3. This layer constructs the
representation-theoretic resolution as well as its geometric realization.

### 9.1 Kostant cohomology and the relative resolution in type C₂

Construct `siegelRelativeBGG`. Choose `P` containing the chosen positive Borel, its Levi positive system,
a dominant integral full-group weight `λ`, the corresponding `V_λ`,
and the positive nilradical `𝔫` of `P`. Import the Chevalley–Eilenberg
complex of ArithmeticLocallySymmetricSpaces ALS.F.5 and ALS.4.5
`LocallySymmetric.kostant_splittingField`. In each degree `j`, specialize its
`M`-equivariant identification of `H^j(𝔫,V_λ)` with the multiplicity-one sum indexed by
`w·λ=w(λ+ρ)−ρ`, for the minimal representatives
`w∈{}^M W`, `ℓ(w)=j`, for the minimal left-coset representatives of `W_M\W_G`.
Construct the additional relative BGG resolution of `V_λ` by the induced
`U(𝔤)⊗_{U(𝔭)}W_{w·λ}` modules, with arrows from length `j` to length
`j−1`, augmentation in degree zero, and exactness in positive degrees.
The four representatives have lengths `0,1,2,3`; their coefficient modules
are not four copies of one Verma module.

Use the relative standard resolution
`U(𝔤)⊗_{U(𝔭)}(V_λ⊗Λ^•(𝔤/𝔭))`. Its summand for the infinitesimal
central character of `V_λ` is the relative BGG resolution. Prove the
multiplicity-one weight calculation and exactness by the Casimir/central
character decomposition and the relative standard resolution, retaining
the filtration and Levi action. For this `C₂` case, construct the three
nontrivial root-vector maps, normalize their scalar ambiguities coherently,
and verify successive compositions vanish. PBW identifies their associated
graded maps; the same central-character calculation contracts the remaining
summands. The imported Kostant summands identify the retained weights; the root-vector maps and
filtered comparison supply the relative resolution, beyond a character identity.

*Source:* [FC90], VI §5, Proposition 5.3 and its construction, pp.230–232;
[LLZ], §6.1, pp.51–53, especially the representation formula in
Theorem 6.1.7(3). The coefficient convention is transported as in [BCGP],
§4.8, p.101.

The API:

- `siegelRelativeBGG_terms`: the degree-`j` term and the nilradical
  cohomology are the stated Levi-weight summands, with central character.
- `siegelRelativeBGG_differential`: the root-vector maps intertwine the
  `𝔤` actions, square to zero and commute with coefficient maps.
- `siegelRelativeBGG_exact`: the augmentation is a resolution of `V_λ`;
  projection from the standard resolution is a filtered homotopy equivalence
  onto its central-character summand.
- `siegelRelativeBGG_filtration`: its associated graded has zero BGG
  differential in the filtration used for geometric Hodge pieces.
- `siegelRelativeBGG_descent`: the normalized resolution and its filtered
  comparison are defined over the stated characteristic-zero coefficient
  field, with compatible scalar extension.

*Needs:* ArithmeticLocallySymmetricSpaces ALS.F.5 (absolute Chevalley–Eilenberg complex),
ALS.4.5 (`LocallySymmetric.kostant_splittingField`, including the full Levi centre);
RepresentationTheory/LieHighestWeight Layers 2–7 (highest weights,
Verma modules, central characters, universal enveloping algebra and PBW),
RepresentationTheory/ClassicalGroups Layers 2–3
(the `GL₂` coefficient representations); ReductiveGroups Layers 7–8
(parabolic and Levi Lie algebras); EnhancedDerivedSheaves Layers E0–E1
(complexes, cones and derived categories); DerivedDeRhamCohomology §§1.14–1.22
(filtered derived categories, filtered completion and completed tensors); 0.3 and 3.3 (opposite/dual conventions).
The relative BGG resolution, its explicit `C₂` weight specialization and filtered comparison
are the constructions here; nilradical cohomology is supplied by ArithmeticLocallySymmetricSpaces §ALS.4.5.
*Lean:* none; specified in the README only.

**Checks.**

- `dim(𝔤/𝔭)=3` and the four minimal Weyl representatives have lengths
  `0,1,2,3`; using all eight `C₂` Weyl elements would give the wrong complex.
- For the unit coefficient the `j`-th nilradical cohomology has dimension
  `binomial(3,j)`, since this Siegel nilradical is abelian; this tests the
  Levi representations as well as the four lengths.
- A nontrivial central similitude character changes the centre action on
  every term and not the length set. Discarding it cannot pass coefficient
  descent or 12.22's weight `(0,−2;2)` test.

### 9.2 The geometric filtered dual BGG complex

Construct `siegelDualBGGComplex` on a neat smooth toroidal Siegel model.
Apply 9.1's dual resolution to the canonical principal bundle, use the
logarithmic connection and Kodaira–Spencer identification, and construct a
canonical filtered inclusion as a direct summand
`BGG_log(V^can)→DR_log(V^can)`.
The terms are coherent locally free automorphic bundles; the differentials
are differential operators and the complex is a complex of **abelian
sheaves**, not an `O_X`-linear complex. Its graded differential is zero.
For `V=V_λ^∨`, degree `j` and filtration `a` have term
`⊕_{ℓ(w)=j, (w·λ)(H)=−a} (coh W_{w·λ}^∨)^can`,
where `H` is the Hodge coweight in that positive-root convention.

Construct the differential operators using the enveloping-algebra action
on horizontal frames. On a cusp the log Gauss–Manin connection extends
these operators; nilpotent residues and the relative resolution give the
filtered quasi-isomorphism there as well as on the open. Tensor the
construction with `O_X(−D)` **using its induced logarithmic connection**
to obtain the compact-support filtered quasi-isomorphism. Both constructions
are defined over a finite extension of the reflex/coefficient fields and
commute with coefficient maps, level pullback, finite étale trace and
common fan refinements.

*Source:* [FC90], VI §5, Proposition 5.4, p.233;
[LLZ], Theorem 6.1.7 and Remark 6.1.9, pp.52–53;
[BCGP], §4.8, p.101.

The API:

- `siegelDualBGGComplex_terms`: the degree and Hodge grading of every
  coherent term are those above, with zero graded differential.
- `siegelDualBGGComplex_comparison`: the inclusion is a filtered
  quasi-isomorphism; its image is a direct summand with acyclic complement,
  naturally in the coefficient.
- `siegelDualBGGComplex_boundary`: the `−D` version maps to
  `DR_log(V^can(−D))` and commutes with the map to the ordinary complex.
- `siegelDualBGGComplex_hecke`: pullback and trace commute with the
  comparison on the actual Hecke spans, after compatible refinements.
- `siegelDualBGGComplex_field`: comparison and operators descend over the
  stated field; extending scalars and then comparing gives the same maps.

*Needs:* 9.1; 1.6, 3.6, 5.3, 5.4, 5.7;
ShimuraCompactifications Layer 2 (log smooth toroidal charts), Layer 4
(§4.10 `ToroidalRefinement.cohomology_iso`, §4.3 `ToroidalHeckeSpan`), Layer 7
(§7.12 `IntegralToroidalModel.logKodairaSpencer`, on the higher-dimensional semi-abelian degeneration); AbelianSchemesAndArithmeticModuli
A4 (Gauss–Manin and Kodaira–Spencer); DerivedDeRhamCohomology §§1.14–1.22
(filtered derived categories, filtered completion and completed tensors).
*Lean:* none; specified in the README only.

**Checks.**

- For the trivial representation the graded complex gives
  `O, Ω¹(log D), Ω²(log D), Ω³(log D)` in degrees `0,1,2,3`.
- Even for the trivial coefficient, the ungraded differential on functions
  differentiates them. An `O_X`-linear differential would kill all functions
  once it kills `1`, and gives the wrong complex.
- On a boundary disc, `∇(Tf)=T(df+f dlog T)`. Merely multiplying the
  ordinary differential matrix by `T` misses the induced connection term
  in the compact-support complex.

### 9.3 Graded coherent pieces and degeneration

Prove `siegelBGGGradedComparison`. The associated graded hypercohomology of
9.2 is the direct sum of coherent cohomology of its displayed terms,
with shift `i−ℓ(w)`. Both the ordinary and `−D` Hodge–de Rham spectral
sequences degenerate at `E₁`, using respectively 8.4 and 8.5 for
the canonical automorphic local system identified in 8.3. Hence these
coherent sums identify the Hodge graded pieces of de Rham cohomology; taking
`gr⁰` of the corresponding `B_dR` comparisons gives the canonical
Galois-equivariant `C`-decompositions, with Tate twist `(w·λ)(H)`.
Keep ordinary and compact comparisons separate, and prove compatibility
with the support-forgetting map and duality. Degeneration does not need a
perfectoid Shimura tower or a completed-cohomology comparison.

For BCGP's negative dominant `κ=(k₁,k₂;w)`, change the positive system
before using the dot action. In their coordinates the simple roots are
`e₁−e₂` and `−2e₁`; thus `ρ_G=(−1,−2;0)` and
`ρ_L=(1/2,−1/2;0)`. Write `ρ_U=ρ_G−ρ_L`, the half-sum of the
unipotent roots, so `2ρ_U=(−3,−3;0)`. The coherent label is
`−w_{0,M}(w·κ+2ρ_U)`, where the dot action uses `ρ_G` and
`w_{0,M}` interchanges the first two coordinates. The minimal left-coset
representatives `1,s₂,s₂s₁,s₂s₁s₂` have lengths `0,1,2,3` and give
`λ₃,λ₂,λ₁,λ₀`, respectively, with coherent cohomological degree
`j=3−ℓ(w)` and Hodge degree `a_j` as in 12.22. In particular every central
label is `−w`. Prove this dictionary by the `C₂` root action and the
Levi-dual highest weight. The bundle `ω^{λ_j}` here is untwisted; its Tate
twist is applied once by the cohomology comparison.

*Source:* [LLZ], Theorem 6.1.10 and Remark 6.1.16, pp.53–54,
Theorems 6.2.3 and 6.2.9, pp.54–55; [FC90], VI §5,
Theorem 5.5, pp.233–234, VI §6, Theorem 6.2(i), p.241;
[BCGP], §4.8 and Theorem 4.8.2, pp.101–102.

*Needs:* 9.1–9.2; 8.2–8.5; 3.3; 5.5–5.6;
DerivedDeRhamCohomology §§1.14–1.22
(filtered derived categories, filtered completion and completed tensors);
ComplexComparisonPartII C0/C2 (coherent GAGA and scalar comparison).
*Lean:* none; specified in the README only.

**Checks.**

- At `κ=0`, the four bundles are `O`, `ω^(2,0;0)`,
  `ω^(3,1;0)`, `ω^(3,3;0)`, in cohomological degrees `0,1,2,3`
  and BCGP Weyl lengths `3,2,1,0`; their Hodge degrees are `0,1,2,3`
  and ranks are `1,3,3,1`.
- At `κ=0` the identity Weyl element gives `−w_{0,M}(2ρ_U)=(3,3;0)`,
  the degree-three term. Substituting the Levi half-sum instead would
  give `(1,−1;0)`, and putting the identity in degree zero would give
  the wrong term even with the correct half-sum.
- At `κ=(0,−2;2)` the central label is `−2` throughout and the Hodge
  degrees are `0,1,4,5`. A zero-weight-only calculation cannot detect this.
- For compact support every one of these bundles is tensored with
  `O(−D)`; for empty `D` the ordinary and compact comparisons coincide.

### Examples

The unit coefficient has coherent ranks `1,3,3,1`, while the cohomological
shifts are `0,1,2,3`. These are different data: replacing a term by a scalar
line preserves the length list but destroys the resolution. Nonzero central
weight tests the separate dual-weight and Tate conventions.

### Dependencies

Layers 1–5; Layer 8; the named generic representation-theory, log
Kodaira–Spencer, filtered-derived and coherent-GAGA suppliers above.

## Layer 10: rational Hodge–Tate towers and algebraic coefficient descent

Fix a prime `p`, including `2`, a neat tame level and a complete algebraically
closed extension `C/ℚ_p`. For Siegel space choose a prime-to-`p` full level
`N≥3`. Choose compatible roots of unity when doing cyclotomic ring
calculations; all final statements retain the resulting Galois/Tate action.
The construction starts with Siegel space and passes to Hodge type by closed
toroidal embeddings. Only the rational tower and finite-dimensional algebraic
coefficients are built here.

The shared carriers of 10.1–10.7 are used with the following downstream identifications.
The canonical subgroups are those of CohomologyComparisons §6.2, applied to the Siegel family in
10.1; equality in its point criterion requires `R′` integrally closed in `R′[1/p]`.
Hasse charts, good triples and anticanonical Frobenius charts use 10.2–10.3's completed rings,
boundary ideals and transition maps. The rational minimal and toroidal towers use
10.4–10.6's represented tilde-limits, with identity on the finite-level moduli towers and
compatible period maps. For the cyclotomic fixed-similitude presentation first retain its Weil
pairing component; passage to the full tower restores all similitude components and their
semilinear action. The Levi comparison is 10.7's torsor isomorphism with 0.3's opposite/dual
dictionary and the central-cocharacter Tate twist. These are common objects for the downstream
applications, while their additional integral estimates and wider datum ranges have their own
hypotheses.

### 10.1 Canonical subgroups of the Siegel family on the Hasse regions

Construct `siegelCanonicalSubgroups`, the restriction of CohomologyComparisons §6.2's
`smallHasseCanonicalSubgroups` to the universal polarized Siegel family. Write `ℤ_p^cycl` for the
completed ring of integers in the cyclotomic perfectoid extension of `ℚ_p`. The family is the
universal principally polarized abelian scheme of relative dimension `g` with prime-to-`p` full level
`N ≥ 3`, pulled back to the `p`-adically complete flat `ℤ_p^cycl`-algebras of the Hasse regions
`X^*(p^(−ε))` of 10.2, for `m ≥ 1` and rational `0 ≤ ε < 1/2` with `Ha^((p^m−1)/(p−1))` dividing
`p^ε` modulo `p` (the weak region) or `Ha^(p^m)` dividing `p^ε` (the strong region). On these bases
§6.2 supplies the finite flat `C_m ⊂ A[p^m]` of degree `p^(mg)` lifting `ker F^m`, its uniqueness,
its point criterion (inclusion of the sections congruent to zero for every `p`-complete flat test
algebra, equality when the test algebra is integrally closed in its `p`-localization), its base
change, functoriality, nesting and quotient identities on the strong regions, and its isotropy under
the principal polarization; every property used below is cited there and none is restated as a
target here.

The work here is the identification of these groups along the maps of the Siegel tower. Along the
inclusions of Hasse regions and the prime-to-`p` level maps, the pullback of `C_m` is `C_m` of the
pulled-back family, by §6.2's base change. Along the Frobenius quotient `A ↦ A/C_1` of 10.2, with
`A` of strong level `a + 1`, the quotient has strong level `a` and `C_{a+1}(A)/C_1(A) = C_a(A/C_1)`,
by §6.2's quotient identity, so the iterated quotients carry the canonical subgroups of the
anticanonical tower, where `C_m` is complementary to the `Γ₀(p^m)`-level subgroup. Isotropy gives
the polarized quotient isogeny `A → A/C_m`, so the quotient family is again principally polarized
with its induced prime-to-`p` level structure, and every identification commutes with the
`GSp_{2g}(ℤ/N)`-action. These are assertions on the specified regions, not on all nonordinary
points. The additional pointwise Harder–Narasimhan construction, degree formula and integral
Hodge–Tate estimates belong to HodgeTateAndCanonicalSubgroups §§3.6–3.9.

*Source:* [Scholze15], III §2, Theorem III.2.1, Corollary III.2.2 and Lemma III.2.4, pp.31–33,
Corollary III.2.6 and Definition III.2.7 with its following properties,
pp.33–35 (including Proposition III.2.8), applied to the Siegel family.

The API:

- `siegelCanonicalSubgroups_levelMap`: the canonical subgroup commutes with Hasse-region
  inclusions and with the prime-to-`p` level maps of the Siegel family.
- `siegelCanonicalSubgroups_quotient`: on the strong regions `A/C_a` has canonical subgroups
  `C_b(A/C_a) = C_{a+b}(A)/C_a(A)`, and the Frobenius quotient of 10.2 is the quotient by `C_1`.
- `siegelCanonicalSubgroups_polarized`: the quotient by `C_m` is principally polarized through
  isotropy and carries the induced prime-to-`p` level structure.

*Needs:* CohomologyComparisons §6.2 (`smallHasseCanonicalSubgroups` and its
abelian-family API); PELModuli M1.7 (the moduli problem `M_H` and its universal family), M5.2
(the Siegel moduli `A_{g,D,n}`); AbelianSchemesAndArithmeticModuli A0–A4;
ShimuraCompactifications Layers 6–7 (the semi-abelian family and integral Hodge line).
*Lean:* none; specified in the README only.

**Checks.**

- On the ordinary locus of the Siegel family `C_m` is the multiplicative subgroup of `A[p^m]`,
  of degree `p^(mg)`; for `g = 2` and `m = 1` this degree is `p²`, whereas the Frobenius quotient
  map of 10.2 has degree `p³`. Choosing the étale subgroup gives the wrong reduction.
- For `p=2`, `m=1`, `ε=0`, put
  `R′={(a,b)∈O_C² : a≡b mod 2}` with diagonal base map. It is `2`-complete
  and torsion-free, hence flat over the cyclotomic valuation base. For an
  ordinary elliptic curve base-changed to `R′`, the canonical group is `μ₂`.
  Its point `s=(−1,1)` has `s−1=(−2,0)∉√2 R′`: the prospective quotient
  `(−√2,0)` has coordinate difference not divisible by `2`. Thus point
  inclusion is strict over this nonnormal ring.
- Outside the stated Hasse bound no canonical lift is asserted, and the quotient identity is
  asserted only on the strong regions: a family of weak level `2` need not have `A/C_1` of weak
  level `1`, and an arbitrary rank-`p^g` subgroup is insufficient for the quotient compatibility.

### 10.2 Anticanonical affinoids and the Frobenius tower

Construct `siegelAnticanonicalTower`. On the integral minimal Siegel model,
form the Hasse blow-up regions `X^*(p^(−ε))`. Their local rings have the
presentation `R_ε=R^cycl⟨u⟩/(f u−p^ε)`, where `f` lifts the Hasse section
in a Hodge-line trivialization. Prove the finite-level Hartogs assertion
needed here: for the normal special-fibre charts and a closed boundary of
codimension at least two, sections of these blow-up rings extend across
the boundary. Use normality modulo `p`, nonvanishing of `f` on each relevant
component, and the explicit presentation, not normality of a generic fibre
alone. For genus one use the direct cusp charts instead.

10.1's quotient by `C_1` defines a Frobenius lift
`X^*(p^(−ε/p))→X^*(p^(−ε))`, reducing to Frobenius modulo the indicated
fractional power of `p`. Iterating, identify the source with the
anticanonical region at `Γ₀(p^m)` level: the level subgroup is complementary
to the canonical subgroup on the stated region. Use the ample Hodge power
on the minimal model to show the sufficiently deep regions are affinoid.
On a compatible affinoid sequence, define the completed direct-limit
integral ring. The Frobenius congruence gives surjectivity of Frobenius on
its reduction modulo `p`; prove boundedness of its integral ring from the
finite-level norm estimates. The resulting complete Tate algebra is
uniform and perfectoid, and its adic space is a tilde-limit of these actual
anticanonical regions, including their minimal boundary. Prove the boundary
is strongly Zariski closed on these charts.

*Source:* [Scholze15], Lemma III.2.10, pp.36–37, Theorem III.2.15,
pp.39–41, Lemma III.2.17, pp.41–42, and Corollary III.2.19 with
Corollary III.2.20, pp.42–43.

The API:

- `siegelAnticanonicalTower_finiteLevel`: the quotient/Frobenius map gives
  the stated `Γ₀(p^m)` anticanonical chart with its polarization and level.
- `siegelAnticanonicalTower_ring`: the completed ring represents the
  affinoid tilde-limit and has the asserted Frobenius and boundedness properties.
- `siegelAnticanonicalTower_boundary`: boundary ideals and formal cusp
  restriction agree with their finite-level systems and are strongly closed.
- `siegelAnticanonicalTower_transition`: level, Hasse-region inclusions
  and changes of Hodge trivialization give the same glued tower maps.

*Needs:* 10.1; ShimuraCompactifications Layer 2, Layer 6, Layer 7
(§2.8 `ToroidalSpace.toMinimal`, §6.1 `SemiAbelianScheme`, §7.13 `IntegralToroidalModel.hodgeLine_semiample`,
§7.17 `IntegralMinimalModel.hodgeLine_ample`); PerfectoidSpaces P1–P4, P7.11–P7.12
(completed Huber pairs, rational localizations, tilting and gluing);
AdicSpacesPartII Layer R0 (adic morphisms);
AdicSpacesPartIII Layers F0, R2 (formal blow-ups and generic fibres);
SchemeAndStackFoundations §§0.6, 4.13 (normality and extension of functions).
*Lean:* none; specified in the README only.

**Checks.**

- On the ordinary locus the transition reduces to Frobenius and its
  degree is `p^(g(g+1)/2)`, not `p^g` when `g>1`.
- In the ring presentation the relation is `f u=p^ε`; using the localization
  `R[1/f]` would discard the nonordinary part of the small-Hasse region.
- A finite-level torus ring without all `p`-power roots has nonsurjective
  Frobenius modulo `p` and cannot substitute for the completed tower ring.

### 10.3 Bounded extension and normalized traces at the minimal boundary

Construct `siegelBoundaryHebbarkeit`. For the charts in 10.2 prove
extension of bounded functions across the minimal boundary, and the
corresponding almost assertions modulo every pseudouniformizer. Carry this
property through the normal finite covers used to add `Γ₁` and full level.

Make the needed local invariant explicit. A triple `(Y,Z,V)` consists of an
affinoid perfectoid space, its closed boundary, and a quasi-compact open
`V⊂Y\Z`. Call it good when restriction induces
`H⁰(Y,O⁺/t)^a≅H⁰(Y\Z,O⁺/t)^a↪H⁰(V,O⁺/t)^a`.
Prove independence of the chosen pseudouniformizer, compatibility with
tilting and the same assertion for `t=0`. In characteristic `p`, prove this
for the completed perfection of
`(A₀ ⊗̂ K)⟨u⟩/(f u−t)`, initially for
`K=𝔽_p((t^(1/p^∞)))` and then its completed algebraic extensions,
when `A₀` is normal of finite type over `𝔽_p`
and admits a resolution, `f` is a non-zero-divisor, the boundary ideal
`J⊂A₀` has codimension at least two, and
`V={|g|=1 for some g∈J}`. Use the root ideal `g^(1/p^∞)` and the almost
isomorphism `ring/f→Hom(g^(1/p^∞),ring/f)`; prove this by flat
Frobenius in the smooth case and coherent higher direct images on the
resolution in the normal case. The toroidal resolution from ShimuraCompactifications Layer 2 supplies
this hypothesis for the minimal Siegel charts at issue. Prove preservation
under normal finite covers étale away from the boundary, with no
irreducible component mapping entirely into the boundary, by the trace
pairing away from the boundary and finite-level Hartogs, and under filtered
surjective finite limits. This is the specific extension theorem used
here, not an assertion for every perfectoid space and every closed subset.

For the mixed-characteristic Siegel Frobenius maps additionally construct
the normalized traces: if `d=g(g+1)/2`, the integral trace is divisible by
`p^(d−(2d+1)ε)` on the chosen region. Normalize by the generic degree
`p^d`. The normalized maps `tr_m` satisfy
`tr_m(O⁺)⊂p^(−C_m)O⁺` for `C_m→0`, and `tr_m(x)→x`.
Use these bounds and convergence to prove density of finite-level
integral sections and identify the tilted finite-cover construction with
the actual completed level rings. Retain the characteristic-`p` extension
argument and this density argument as separate steps.

*Source:* [Scholze15], II §3, Definition II.3.8, Lemmas II.3.9–II.3.11 and Corollary II.3.12,
pp.23–26 (using Lemma II.3.6, pp.20–23), and
III §2, results III.2.21–III.2.28, pp.44–50.

The API:

- `siegelBoundaryHebbarkeit_good`: the specified Siegel chart triples are
  good, including their tilted versions and admitted finite covers.
- `siegelBoundaryHebbarkeit_extension`: bounded functions extend uniquely;
  modulo `t` restriction is the stated almost isomorphism and injection.
- `siegelBoundaryHebbarkeit_trace`: the trace divisibility and normalized
  norm estimates hold for each actual Frobenius map.
- `siegelBoundaryHebbarkeit_density`: finite-level sections are dense in
  the completed ring and restriction detects equality on the stated open.
- `siegelBoundaryHebbarkeit_limits`: the property survives the normal finite
  covers and filtered limits just specified.

The trace construction is independent of the coefficient comparisons and
uses no period tower.

*Needs:* 10.2; ShimuraCompactifications Layer 2/Layer 7 (toroidal resolution of the
minimal boundary); SchemeAndStackFoundations §§0.6, 2.6, 4.9, 4.13
(normality, coherent proper direct images, formal functions and Hartogs);
PerfectoidSpaces P0–P4, P7.11–P7.12 (almost modules, tilting and limits);
PerfectoidSpaces §§P3.11–P3.13 (almost purity); 12.1 (`coefficientTrace`).
*Lean:* none; specified in the README only.

**Checks.**

- For `t=0`, two bounded functions agreeing off the boundary agree on the
  chart; a merely almost assertion without passing through all `t` is insufficient.
- A codimension-one removed divisor can support a pole, so the
  codimension-two Hartogs hypothesis cannot be dropped. Genus one uses its
  separate cusp calculation.
- A finite cover ramified on the open need not satisfy the trace-pairing
  argument; étaleness off the boundary is a required hypothesis.
- Adding a disjoint normal component mapping entirely into the boundary
  gives a finite cover which is étale off it, but restriction loses every
  function on the added component. Such a cover is excluded; the actual
  normalizations of the open level covers have no such components.
- At `g=2`, the generic trace divisor is `p³`. Normalizing it by `p²` gives
  the wrong normalized operator already on constants.

### 10.4 Full-level Siegel minimal tower and its period map

Construct `siegelPerfectoidPeriodTower`. Over 10.2's anticanonical regions
add `Γ₁(p^∞)` level by normalizing the tilted rings, then use 10.3 to
identify their untilts with the actual finite-level limits. Add full level
by almost purity for the finite étale map over the `Γ₁` tower. This yields
perfectoid anticanonical charts at full level, including the boundary.

Construct the topological Hodge–Tate map on the inverse limit of geometric
points before asserting global perfectoidness. Use the rational
Hodge–Tate exact sequence of the semi-abelian degeneration, its
compatibility with the toric and good-reduction abelian pieces, and
relative primitive comparison to prove continuity. Prove that a geometric
point has rational Hodge–Tate flag exactly when its abelian part is ordinary
in the required Siegel sense: the kernel on rational Tate vectors is the
Tate module of the multiplicative subgroup. For the converse, a map between
formal dual groups with zero Lie map is zero in characteristic zero; this
identifies that kernel without using a general classification theorem for
`p`-divisible groups over `O_C`. Use quasi-compactness and diagonal
contraction on the flag variety to show finitely many `G(ℚ_p)` translates
of anticanonical charts cover the entire inverse limit. Glue them to the
perfectoid minimal tower, with its finite-level tilde-limit property.

Construct the analytic map `π_HT` to the Lagrangian flag variety on these
charts, using the Hodge–Tate subbundle, and extend it across the minimal
boundary by 10.3. Prove agreement on overlaps and the `G(ℚ_p)` action,
prime-to-`p` Hecke invariance, Galois equivariance and strong closedness of
the boundary. The action is over the reflex field with its cyclotomic
structure; choosing a cyclotomic trivialization during a ring calculation
does not make that action trivial.

*Source:* [Scholze15], III §2, results III.2.29–III.2.36, pp.50–53,
Proposition III.3.1 and Lemma III.3.4, pp.54–56,
III §3, results III.3.6–III.3.11 and Corollary III.3.12, pp.57–59,
Corollary III.3.17 and Theorem III.3.18, pp.61–62.

The API:

- `siegelPerfectoidPeriodTower_limit`: the tower represents the compatible
  finite-level systems on the indicated affinoid basis.
- `siegelPerfectoidPeriodTower_period`: the analytic period map has the
  Hodge–Tate flag on geometric points, including degenerate ones.
- `siegelPerfectoidPeriodTower_cover`: finitely many translates of the
  anticanonical affinoids cover, and their identifications satisfy the cocycle.
- `siegelPerfectoidPeriodTower_actions`: level, group, Galois and Hecke
  maps commute with `π_HT` with their specified flag actions.
- `siegelPerfectoidPeriodTower_boundary`: boundary restriction agrees with
  cusp degeneration and the boundary is strongly Zariski closed.

*Needs:* 10.1–10.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.19
(rational Hodge–Tate sequence for `p`-divisible groups);
PadicHodgeTheory §§2.7, 7.3 (primitive and relative comparison);
PerfectoidSpaces §§P3.11–P3.13 (almost purity);
PerfectoidSpaces P1–P4, P7.11–P7.12; ShimuraCompactifications Layers 6–7
(semi-abelian degeneration); ShimuraData Layer 3 (flag variety);
1.1/3.9 (polarization and tautological Hodge sequence).
*Lean:* none; specified in the README only.

**Checks.**

- At an ordinary geometric point the flag is rational; generic flags are
  not rational. Replacing the period map by a constant rational flag fails.
- The group action moves the flag by its linear action, whereas a
  prime-to-`p` Hecke map leaves the `p`-adic flag unchanged.
- At a rank-one toric degeneration the toric Hodge–Tate contribution and
  the abelian contribution have their respective ranks; retaining only the
  good-reduction abelian quotient loses a direction.
- The full tower's boundary is included in the covering construction;
  an open Shimura tower alone does not prove the compactified assertion.

### 10.5 Perfectoid toroidal Siegel charts

Construct `siegelPerfectoidToroidalTower`. Choose a complete smooth projective admissible fan
at an initial principal `p`-level, with its polarization and trivial effective cone stabilizers.
At every deeper principal level use the induced fan under the cusp-lattice map, with no new
subdivision. The real cones are fixed and the character lattices are rescaled by `p`-powers.
Prove that the induced fans remain smooth and projective and the finite-level toroidal
transition maps are finite flat: induced fans give finiteness, while smooth equidimensional
source and target give flatness. Construct the toroidal inverse limit over the open and at every boundary
chart. On the boundary use the universal degeneration over the lower-rank
abelian base, its inverse `p`-power isogeny tower, and the torus embedding
with character monoids enlarged by all `p`-power denominators. Use the
modified integral toroidal models whose generic fibres are the required
finite-level toroidal spaces; the naive integral tower is not asserted to
have the same Frobenius property. On their affine charts, prove that the
completed integral rings identify with the power-bounded subrings and that
Frobenius modulo `p` is surjective. Thus the generic-fibre limit is
perfectoid. Glue with the open tower from 10.4 using the actual
degeneration identifications. Compose the map to the minimal tower with
its period map; prove agreement with the Hodge–Tate filtration on the open
and with the log Hodge filtration on cusp charts.

*Source:* [PS16], Appendix A, Lemmas A.15–A.17, Proposition A.18 and
Corollary A.19, pp.28–30;
[Scholze15], III §3, Theorem III.3.18, pp.61–62;
[Lan22], Proposition 3.4(4–6), pp.7–9, §6, p.18; [BCGP], §4.2, p.70.

The API:

- `siegelPerfectoidToroidalTower_charts`: the boundary algebra combines
  the perfectoid abelian-base cover and the completed root-monoid algebra.
- `siegelPerfectoidToroidalTower_limit`: its generic fibre is a tilde-limit
  of the stated finite-level toroidal spaces.
- `siegelPerfectoidToroidalTower_period`: the map to the minimal tower and
  its period map agree with the geometric Hodge–Tate flag.
- `siegelPerfectoidToroidalTower_refinement`: choose common smooth projective refinements at
  the initial level and induce them throughout each tower. The resulting maps commute with level
  and prime-to-`p` Hecke maps; the refinement maps are proper and need not be finite.

*Needs:* 10.4; ShimuraCompactifications Layers 0–6
(torus embeddings, cusp gluing, refinement and semi-abelian uniformization);
AbelianSchemesAndArithmeticModuli A4 (Tate modules and isogenies);
PerfectoidSpaces P1–P4, P7.11–P7.12 (root-monoid rings, limits and gluing).
*Lean:* none; specified in the README only.

**Checks.**

- A rank-one cusp introduces all `q^(1/p^m)`; the ordinary completed
  ring in `q` has nonsurjective Frobenius and is not the claimed limit.
- At a positive-dimensional boundary stratum, perfecting only the torus
  leaves the abelian-base direction unperfected; both factors are required.
- A fan refinement changes a boundary chart but the resulting maps to the
  minimal tower and its flag agree on a common refinement.
- Subdividing `ℝ_≥0²` at `(1,1)` gives `Bl₀(𝔸²)→𝔸²` with exceptional fibre `ℙ¹`, hence a proper
  map that is not finite. Such a subdivision is compared through a separately induced tower;
  inserting it as a level transition does not satisfy this target's induced-fan hypothesis.

### 10.6 Closed Hodge-type toroidal towers

Construct `hodgeTypePerfectoidToroidalTower`. Choose a symplectic embedding
of a Hodge-type datum and sufficiently small tame levels for which the
finite-level open map is a closed immersion. Choose a strictly compatible pair of complete
smooth projective admissible Hodge/Siegel fans at one initial principal `p`-level, with
polarization functions and trivial effective cone stabilizers, refining any prescribed finite
list there. At every deeper level induce both fans from this pair under the cusp-lattice maps.
Prove that their `p`-power lattice rescalings preserve smoothness, projectivity and strict
compatibility. The toroidal embeddings are closed immersions identifying the reduced boundary
ideals; the level transitions on both towers are finite flat by the induced-fan criterion and
smooth equidimensionality. Establish these properties before affinoid gluing. Construct the
perfectoid closed subspaces in the Siegel tower by perfectoidization of
the completed quotient systems, and prove the finite-level tilde-limit
property. In each fixed Siegel perfectoid chart use decreasing closed loci:
their defining ideals increase with the level index, and the limiting locus
is their intersection, cut out by the sum of the ideals followed by
PerfectoidTowers P8.21's perfectoidization. Apply its fixed-target closed-limit
construction, then use the finite transition maps to glue, as in Lan's proof;
a bare quotient of a perfectoid algebra need not itself be perfectoid.
The result is the toroidal Hodge-type tower with the actual finite-level
models, not an abstract space assumed to carry their functions.

Construct its period map by restriction of the Siegel map. 1.1's defining
Hodge tensors are parallel in the relative comparison, hence the flag lies
in the `G` compact dual, with its prescribed Hodge-parabolic type. Prove
this factorization on the open and then on the whole toroidal tower by
its closed equations and the boundary comparison. Tensor-frame descent
makes it independent of the chosen symplectic embedding. For `g∈G(ℚ_p)`
compare `Σ` and `gΣ` after a common refinement; no fixed fan is assumed
invariant under every `g`.

*Source:* [Lan22], Proposition 3.4(4–6), pp.7–9, Propositions 4.9–4.10, p.14, and §6,
pp.18–20, including Proposition 6.1; [RC22], Theorem 4.2.1 and its proof, pp.22–23.

The API:

- `hodgeTypePerfectoidToroidalTower_limit`: the perfectoid charts have
  the asserted finite-level tilde-limit and function systems.
- `hodgeTypePerfectoidToroidalTower_closed`: the chosen embeddings and
  their boundary restrictions agree with the finite-level closed embeddings.
- `hodgeTypePerfectoidToroidalTower_period`: the period map factors
  through the `G` flag variety with the Hodge tensors fixed.
- `hodgeTypePerfectoidToroidalTower_change`: changing embedding, tame
  level or fans gives the canonical compatible maps on common refinements.

*Needs:* 10.5; 1.1, 1.3–1.7; ShimuraCompactifications Layers 0–6
(strictly compatible fans, toroidal gluing and maps);
ShimuraData Layer 3; PerfectoidTowers §§P8.14, P8.21
(Zariski-closed embeddings and inverse limits of compatible closed loci).
Use PerfectoidTowers §P8.21 for the perfectoid closed-limit construction.
The strict fan variant is proved here by refining the cusp lattice
embeddings until each source cone maps onto a target cone; arbitrary
compatible fans alone do not give closed toroidal immersions.
*Lean:* none; specified in the README only.

**Checks.**

- For the identity Siegel embedding, the tower and flag map are 10.5's.
- A compatible cone map which is not strictly compatible can fail to be a
  closed immersion, even in characteristic zero; the strict refinement is needed.
- A perfectoid quotient construction must also take its perfectoidization;
  treating every quotient as already perfectoid omits an essential step.
- In a fixed Siegel chart, `I_i⊆I_j` gives `V(I_j)⊆V(I_i)`; a compatible
  point lies in the limit exactly when every `I_i` vanishes on it. Replacing
  this intersection by an increasing union reverses the closed conditions.
- Changing a symplectic embedding preserves the tensor-defined `G` flag,
  rather than merely giving two unrelated Siegel flags.
- A smooth strictly compatible pair at each level may still insert the quadrant blow-up of
  10.5 between levels. Strict compatibility of the embeddings alone does not give finite
  transitions; both towers must use the fans induced from the initial pair.

### 10.7 The rational Hodge–Tate Levi torsor

Construct `rationalHTLeviTorsor`. On 10.6's tower pull back the principal
Levi bundle on the flag variety by `π_HT`. Construct its comparison with
the canonical de Rham Levi torsor `M_dR` from Layer 1/Layer 5:
`π_HT^*M_Fℓ ≃ π_level^*M_dR ×^{G_m,μ} G_m(−1)`.
Here `G_m(−1)` is the Tate torsor of nonzero sections of `O(−1)` and the
contracted product uses the central Hodge cocharacter of the Levi, with the
Hodge/opposite identification of 0.3. This identity is on the ringed
pro-Kummer site and descends to the perfectoid tower. It is a rational
identity, not an integral splitting of the Hodge filtration.

Construct the map first from 8.3's structural period comparison and
its Hodge–Tate graded filtration on the faithful representation. Its
horizontal Hodge tensors identify the two tensor-frame torsors, so it
factors through `M` and is an isomorphism. Apply associated representations
to obtain every finite-dimensional algebraic coefficient comparison.
Record both conventions: a coefficient of Hodge `μ`-degree `a` has period
twist `−a`; after the BCGP opposite/dual identification of `L_κ`, this is
`κ(μ)`. Prove this dictionary on the standard representation, its
polarization and the central character, before using it for general `κ`.

*Source:* [RC22], equation (4.1) and Theorem 4.2.1, pp.22–23;
[BCGP], §4.5, p.78.

The API:

- `rationalHTLeviTorsor_associated`: associated representations give the
  stated Hodge–Tate graded automorphic bundles with their Tate degrees.
- `rationalHTLeviTorsor_tensor`: unit, tensor, dual and projector maps
  commute with the torsor comparison.
- `rationalHTLeviTorsor_actions`: level maps, Galois and prime-to-`p` Hecke
  pullbacks preserve the comparison; `G(ℚ_p)` acts with the flag action.
- `rationalHTLeviTorsor_boundary`: restriction to a cusp and common fan
  refinement commutes with the log-period construction.

*Needs:* 10.6; 8.1–8.3; 0.3–0.5; 1.1–1.6;
3.1, 3.3, 3.6–3.8; 5.3, 5.7.
*Lean:* none; specified in the README only.

**Checks.**

- The tensor unit has twist zero, and the polarization pairs the standard
  pieces into their specified Tate line.
- For the standard BCGP `GSp₄` coefficient `(1,0;−1)`, the comparison is
  `ω_A(−1)`; forgetting the Tate torsor gives the wrong Galois action.
- Tensoring two coefficients adds the `μ`-degree; dualizing reverses it.
- The torsor identity is rational even at `p=2`; no integral Hodge splitting
  or integral exceptional-prime assertion is inferred from it.

### 10.8 Functions, algebraic VB⁰ and finite-level cohomology

Construct `algebraicVBZero` on the finite-dimensional algebraic subcategory
of `M`-representations. On the tower write
`O^sm=colim_{K_p}π_{K_p}^{−1}O_{X_{K_p}}` and
`I^sm=colim_{K_p}π_{K_p}^{−1}O_{X_{K_p}}(−D_{K_p})`, with the actual level
maps. For a finite algebraic coefficient `W` define
`VB⁰(W)=colim_{K_p}(π_HT^*W⊗O_∞)^{K_p}` as a sheaf on the tower's finite-level
site. Construct its comparison with the smooth colimit of the corresponding
canonical automorphic bundles and the Tate twist from 10.7. The cusp
version uses `I^sm` and the actual subcanonical finite-level system.

Prove functions descend: the pullback of finite-level `O` is the fixed
subsheaf of completed tower functions. Work on the Kummer root basis,
use 8.1's arithmetic `ν_*Ô=O`, and descend through the finite-level
torsor Čech complex. Then use 10.7's tensor frames to reduce algebraic
coefficient descent to this function calculation. Prove exactness and
tensor compatibility on this finite algebraic subcategory. General
locally analytic `VB` is only left exact; no extension to all such
coefficients is part of this definition.

Prove that derived cohomology on this finite-level site equals
`colim_{K_p}RΓ(X_{K_p},ω^κ_{K_p})(κ(μ))`, and similarly with `−D_{K_p}`.
Use quasi-compact finite-level covers and coherent descent to commute these
filtered colimits, then finite-dimensional proper coherent cohomology and
finite-level descent to prove smooth admissibility: invariants under a
compact open are the corresponding finite-level finite-dimensional
cohomology. Rational finite-group invariants are exact; the infinite tower
step uses the preceding descent, not an unsupported exactness assertion
for all completed continuous representations. Coherent refinement
invariance compares all maps when a group element changes the fan.

*Source:* [BCGP], Proposition 4.3.1, p.71, §§4.5.1–4.5.2, pp.72–73,
the finite-algebraic comparison on p.78, and §§4.6.1–4.6.2, pp.81–82.

The API:

- `algebraicVBZero_functions`: fixed completed functions recover the
  finite-level structural sheaf, compatibly with level and root charts.
- `algebraicVBZero_classical`: the algebraic coefficient is
  `ω^{κ,sm}(κ(μ))`, with the unit, tensor and dual isomorphisms.
- `algebraicVBZero_cusp`: the cusp coefficient is the smooth colimit of
  the actual subcanonical bundles, using the reduced boundary ideals.
- `algebraicVBZero_cohomology`: the ordinary and cusp derived colimit
  comparisons above are natural and their cohomology is smooth admissible.
- `algebraicVBZero_actions`: group, Galois, prime-to-`p` Hecke and common
  fan-refinement maps commute with these comparisons and traces.

*Needs:* 10.6–10.7; 8.1; 5.3, 5.4–5.6; 11.19;
ShimuraCompactifications Layer 4 (§4.10 `ToroidalRefinement.cohomology_iso`,
§4.9 `ToroidalRefinement.pushforward_boundaryIdeal`, §4.3 `ToroidalHeckeSpan`);
SchemeAndStackFoundations Layers 1–2 (descent and coherent cohomology);
EnhancedDerivedSheaves Layers E1, E2:towers, E3 (derived sheaves, colimits and coherent descent).
*Lean:* none; specified in the README only.

**Checks.**

- For `W=1`, functions descend to `O^sm`, with twist zero.
- For `(1,0;−1)` the descended coefficient is `ω_A(−1)⊗O^sm`;
  replacing it by untwisted `ω_A` loses the Galois normalization.
- At each finite level a cusp section lies in `ω^κ(−D)`. Ordinary sections
  on the open do not substitute for this system.
- A ramified refinement can change boundary multiplicities. The cusp
  comparison uses ideal pushforward and coherent refinement invariance,
  not a false equality of all pulled-back reduced boundary ideals.

### Examples

The genus-two Frobenius degree is `p³`, whereas the canonical subgroup has
rank `p²` at first level. The trace estimate and the subgroup estimate
therefore measure different maps. The Tate torsor makes the classical
standard coefficient `ω_A(−1)` even though the de Rham coefficient itself
is the untwisted Hodge bundle.

### Dependencies

Layers 0–5; 8.1–8.3; 11.19; 12.1; the named lower-tier flat-group,
perfectoid, local period, derived and sheaf suppliers and the bundle
partner's finite-level compactification layers above. 10.3 uses only
12.1's coefficient trace; it does not use 12.11 or
12.21. The finite-level 12.22–12.23 chain uses Layers 8 and 9 and
is independent of Layer 10.

## Layer 11: classical forms and explicit weights

Take global sections on the proper toroidal model and compare them with holomorphic transformation
laws through the canonical boundary frame and projective GAGA. The functional automorphy-factor
adapter reuses Mathlib's `SlashAction`. The modular, Hilbert, Siegel and `GU(1,1)` examples fix the
differential, determinant and similitude conventions. Field base change, the integral forms with
arbitrary coefficients, the ramified Hilbert weight line and the classical VB normalization complete
the layer.

### 11.1 Classical automorphic forms

Define `classicalForms`. For an automorphic coefficient on a smooth projective toroidal model `S_Σ/L`,
define `M(J,K;L)=H⁰(S_Σ,V(J)^can)`. The definition applies to the Hodge/abelian and general
coefficients through their corresponding Layers 3–5 layers. Use fan-independent sections for the level
space, proper coherent finiteness for finite dimension, and tensoring of sections for
multiplication. `H⁰` on the nonproper open Shimura variety is not a substitute.

*Source:* [Milne90], III §2, p.55 (including the holomorphy-at-infinity caveat); III §7, Definition
7.1, p.62; [LanIntro], §4.2.7, p.50.

The API:

- `classicalForms_section`: A classical form is a global section of the canonical coefficient.
- `classicalForms_fan`: Common refinements induce a canonical identification of M for different
  smooth projective fans.
- `classicalForms_multiply`: Tensoring sections gives `M(J1)×M(J2)→M(J1⊗J2)`.
- `classicalForms_map`: A map `u:V^can→W^can` on the supplied model induces `H⁰(u):M(V)→M(W)`. In the
  supplied Scheme.Modules section map this is exactly SheafOfModules.sectionsMap u.
- `classicalForms_map_id`: For a fixed admitted input V, the induced map of the identity morphism of
  V is the identity on its output.
- `classicalForms_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the induced map of
  v∘u is the composite of the induced map of v with the induced map of u; all datum, level, field
  and model hypotheses remain fixed.

*Needs:* 5.3 (`canonicalExtension`); 5.6 (`fanIndependentSections`); 6.1
(`generalCanonicalExtension`); 6.4 (`generalBoundaryFunctoriality`); Mathlib
`AlgebraicGeometry.Scheme.Modules`; Mathlib `AlgebraicGeometry.Scheme.Modules.presheaf`; Mathlib
`SheafOfModules.sections`.
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For a proper geometrically connected model and trivial
  coefficient, `M=L`.
- (compatibility) For the modular Hodge coefficient `ω^k` the space
  agrees with proper-curve sections of AlgebraicModularFormsAndSerreWeights R15.1.
- (non-example) For Spec L[t] with coefficient O, `H⁰=L[t]` has the
  infinite independent family `1,t,t²,…`; it cannot replace the proper geometrically connected model,
  whose unit coefficient has `H⁰=L`.
- (compatibility) For any supplied Scheme.Modules coefficient V and
  section s, the supplied-section forgetting sends the identity coefficient map to s.
- (compatibility) For supplied Scheme.Modules maps `u:V→W` and `v:W→U`,
  mapping a section by v∘u equals mapping first by u then by v.
- (degenerate) For any supplied Scheme.Modules map `u:V→W`, its
  global-section map sends the compatible section whose value on every open is zero to the zero
  compatible section.

### 11.2 Cuspidal automorphic forms

Define `cuspForms`. Define `S(J,K;L)=H⁰(S_Σ,V(J)^sub)`. The boundary sequence identifies its image in
M with the kernel of restriction to the reduced boundary. This means vanishing in every boundary
component's ideal in the canonical frame. Use the subcanonical ideal-pushforward comparison for fan
independence. Left exactness suffices for the kernel statement; neither `H¹`-vanishing nor Koecher's
extension theorem makes boundary vanishing automatic.

*Source:* [LanIntro], §4.2.7, p.50; [BCGP], §4.8.2, Theorem 4.8.2, p.101.

The API:

- `cuspForms_include`: `S(J)↪M(J)` is induced by the boundary-ideal inclusion.
- `cuspForms_kernel`: A form is cuspidal iff its restriction to every reduced boundary component is
  zero.
- `cuspForms_tensor`: The product of a cusp form with a classical form is cuspidal in the tensor
  coefficient.
- `cuspForms_map`: A map between canonical coefficients induces the boundary-compatible map on their
  `I_D` twists and hence `S(u):S(V)→S(W)`; the inclusions into classical forms commute with this map.
- `cuspForms_map_id`: For a fixed admitted input V, the induced map of the identity morphism of V is
  the identity on its output.
- `cuspForms_map_comp`: For admitted composable morphisms `u:V→W` and `v:W→U`, the induced map of v∘u is
  the composite of the induced map of v with the induced map of u; all datum, level, field and model
  hypotheses remain fixed.

*Needs:* 5.4 (`subcanonicalExtension`); 11.1 (`classicalForms`); 5.6 (`fanIndependentSections`);
Mathlib `AlgebraicGeometry.Scheme.Modules`; Mathlib `AlgebraicGeometry.Scheme.Modules.presheaf`;
Mathlib `SheafOfModules.sections`.
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) If `D=∅`, `S(J)=M(J)`.
- (computation) For nonempty boundary and trivial coefficient on a proper
  geometrically connected model, a nonzero constant is not cuspidal.
- (characterisation) At a two-component crossing a holomorphic
  coefficient is cuspidal iff it lies in the product ideal (q1q2), not merely (q1,q2).

### 11.3 The normalized automorphy factor

Define `AutomorphyFactor`. For a left group action on a complex domain X and a finite-dimensional
complex coefficient V, define a holomorphic linear factor `J:Γ×X→GL_ℂ(V)` by holomorphy in x, `J(1,x)=1`
and `J(gh,x)=J(g,hx)J(h,x)`. Its sections satisfy `f(gx)=J(g,x)f(x)`. Canonical extension and cusp
growth are additional conditions in the specified boundary frame: holomorphic extension and
membership in the reduced boundary ideal, respectively. Frame change u gives
`J′(g,x)=u(gx)J(g,x)u(x)⁻¹`. The underlying functional factor retains the concrete linear equations;
the holomorphic factor additionally requires holomorphy in the base point. The scalar cocycle
printed in [LanIntro], p.49, omits
the shift of the base point in its first factor; here the shift follows from applying the section
transformation law twice, and agrees with Mathlib `UpperHalfPlane.denom_cocycle`. For
`g = h = ((0,−1),(1,0))` at `z = i`, the correct product is `(−1/z)z = −1`; at `z = 2i` the
unshifted product is `z² = −4`, whereas `J(g²,z) = −1`. Thus the unshifted law is false even
for scalar modular factors of weight one.

*Source:* [LanIntro], §4.2.7, pp.49–50.

The API:

- `AutomorphyFactor.trivial`: The normalized functional factor with every coefficient the identity.
- `AutomorphyFactor.normalized`: `J(1,x)=id`.
- `AutomorphyFactor.cocycle`: `J(gh,x)=J(g,hx)∘J(h,x)`, with the indicated shifted base point.
- `AutomorphyFactor.changeFrame`: A holomorphic frame change u gives `J′(g,x)=u(gx)J(g,x)u(x)⁻¹` and
  an isomorphic coefficient.
- `AutomorphyFactor_forget`: Forgetting holomorphy yields the normalized linear cocycle input for
  the existing SlashAction adapter.
- `AutomorphyFactor.ext`: Two normalized functional factors with identical coefficient maps at every
  (k,g,x) are equal; the law proofs carry no extra data. The holomorphic refinement additionally
  retains its declared analytic hypotheses.
- `AutomorphyFactor.changeFrame_id`: Gauge change by the constant identity frame returns the
  original normalized functional factor.
- `AutomorphyFactor.changeFrame_comp`: Changing first by u and then by v equals changing by
  `x↦v(x)∘u(x)`. This is the displayed order of frame composition, not its reverse.

*Needs:* 0.7 (`analyticCoefficient`); 0.8 (`sectionsEquivariant`); 5.3 (`canonicalExtension`);
5.4 (`subcanonicalExtension`); Mathlib `LinearEquiv.trans`.
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The constant identity coefficient is normalized and
  satisfies the shifted cocycle.
- (computation) For any factor J and invertible frame function u,
  `J′(g,x)=u(gx)J(g,x)u(x)⁻¹` satisfies the shifted cocycle; at `J=1` this is `u(gx)u(x)⁻¹`.
- (non-example) For `Q²` let `Sx(a,b)=(a+b,b)`, `Sy(a,b)=(a,a+b)`. The
  constant functional factor `J(g,x)=g` for the evaluation action of `GL(Q²)` has `J(SxSy,x)(1,0)=(2,1)`
  and `J(SySx,x)(1,0)=(1,1)`. Reversing coefficient composition fails this test.
- For the modular inversion matrix `S` at
  `z = 2i`, `denom(S²,z) = −1` whereas `denom(S,z)² = −4`. The unshifted scalar law fails.
- On `C₂` acting on itself by left multiplication, choose
  frames `u(1)=id` and `u(t)=Sx` on `Q²`. Gauge-changing the identity factor gives `J(t²,1)(0,1)=(0,1)`,
  whereas the unshifted square `J(t,1)²(0,1)=(2,1)`. Thus the base-point shift is necessary.

### 11.4 The convention adapter to SlashAction

Construct `slashActionOfAutomorphyFactor`. Let `β` index weights, G be a monoid acting on X on the
left, R a semiring and V an R-module. A family `J(k,g,x):V≃_R V` with the normalized shifted cocycle
defines the existing SlashAction `β G (X→V)` by `(f|_k g)(x)=J(k,g,x)⁻¹(f(gx))`. Prove its additive and
R-linear laws, its dependence only on the coefficient maps and its equality with precomposition when
`J=1`. Its right-action multiplication is `f|_k(gh)=(f|_k g)|_k h`.

*Source:* [LanIntro], §4.2.7, p.49.

The API:

- `slashActionOfAutomorphyFactor_map_apply`: The map evaluates to `J(k,g,x)⁻¹(f(gx))`.
- `slashActionOfAutomorphyFactor_invariant_iff`: `∀g,f|_k g=f` iff `∀g,x,f(gx)=J(k,g,x)f(x)`.
- `slashActionOfAutomorphyFactor_map_smul`: Slash is R-linear on functions.
- `slashActionOfAutomorphyFactor_congr`: Pointwise equal coefficient families give equal SlashAction
  values, independent of proof terms.
- `slashActionOfAutomorphyFactor_map_of_trivial`: If J is identity, map is precomposition by the
  left base action.

*Needs:* Mathlib `SlashAction`; Mathlib `LinearEquiv.trans`; Mathlib `LinearEquiv.trans_symm`;
Mathlib `LinearEquiv.symm_apply_eq`; Mathlib `LinearEquiv.automorphismGroup`; Mathlib
`LinearEquiv.applyDistribMulAction`.
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For identity J, f|g is `x↦f(gx)`.
- The zero function is fixed for every
  normalized coefficient.
- (characterisation) The frame change
  `J′(g,x)=u(gx)J(g,x)u(x)⁻¹` yields exactly `u(x)J(g,x)⁻¹u(gx)⁻¹f(gx)`;
  at `J=1` this is `u(x)u(gx)⁻¹f(gx)`.
- For the two rational shears,
  applying the inverse composite in the wrong order changes the value on `(1,0)`.
- The rational shearX applied to the
  constant `(0,1)` has slash value `(−1,1)`, detecting an operator that forgets the inverse.
- For SL2(Z), `V=C` and
  `J(k,g,z)=denom(g,z)^k` as a scalar linear automorphism, the adapter equals Mathlib’s scalar slash
  action.
- The normalized nonzero factor
  on `C₂` with nonidentity value 2 transforms the zero section but fails `J(gh)=J(g)J(h)`; this is not
  accepted as an adapter input.
- The determinant-negative GL2(R)
  slash law has conjugated scalar multiplication and cannot be represented by this C-linear adapter.

### 11.5 Evaluation of the slash adapter

Prove `slashActionOfAutomorphyFactor_map_apply`. For exactly the family and hypotheses used in
slashActionOfAutomorphyFactor, evaluate the map as `J(k,g,x)⁻¹(f(gx))`. This is the defining-map
formula, without an additional invertibility or nonzero-section assumption.

*Source:* [LanIntro], §4.2.7, p.49.

*Needs:* 11.4 (`slashActionOfAutomorphyFactor`).
*Lean:* none; specified in the README only.

**Checks.**

- No nowhere-zero assumption on f is used.

- At the identity element, normalization gives `f|1=f` pointwise.

- For a constant invertible scalar factor `a` at a fixed group element, the adapter evaluates as `a⁻¹f(gx)`, so `a=2` gives a factor `1/2`.

### 11.6 Invariance and the transformation law

Prove `slashActionOfAutomorphyFactor_invariant_iff`. For the same normalized linear family, prove
that f|_k `g=f` for every g is equivalent to `f(gx)=J(k,g,x)f(x)` for every g,x. Apply the linear
equivalence at each point; no cancellation of a selected nonzero section is involved.

*Source:* [LanIntro], §4.2.7, p.49.

*Needs:* 11.5 (`slashActionOfAutomorphyFactor_map_apply`); Mathlib `LinearEquiv.symm_apply_eq`.
*Lean:* none; specified in the README only.

**Checks.**

- The zero function satisfies both sides.

- With trivial factor and trivial base action every function is invariant and satisfies the transformation law.

- (boundary) If an element of the
  acting monoid has coefficient `v ↦ −v` on a one-dimensional fibre over a point and the
  coefficient field has `2 ≠ 0`, invariance is equivalent to vanishing. This includes the
  sign action of `C₂` in characteristic zero; in characteristic two the sign acts trivially.

### 11.7 The inverse-base right cocycle

Prove `inverse_base_action_cocycle`. If G and H are groups and `J:G×X→H` obeys the left shifted
cocycle, the right base action `x·g=g⁻¹x` has factor `J_right(x,g)=J(g⁻¹,x)`. Its law is
`J((gh)⁻¹,x)=J(h⁻¹,g⁻¹x)J(g⁻¹,x)`. This changes the action on the base; the right slash action on
functions is the separate construction of 11.4.

*Source:* [LanIntro], §4.2.7, p.49.

*Needs:* 11.3 (`AutomorphyFactor`).
*Lean:* none; specified in the README only.

**Checks.**

- Noncommuting coefficient maps distinguish the product order.

- At the identity the inverse-base action and factor are the identity action and `1`.

- For a character `J(g,x)=χ(g)`, the right factor is `χ(g)⁻¹`; a character of order greater than two detects omission of the inverse.

### 11.8 When a section detects a scalar cocycle

Prove `cocycle_at_of_automorphy_of_ne_zero`. For a monoid action, a field K and scalar functions
`J:G×X→K` and `f:X→K` satisfying `f(gx)=J(g,x)f(x)`, prove the shifted cocycle at any x where `f(x)≠0`.
Compare f((gh)x) with its iterated transformation and cancel f(x). There is no such deduction at a
zero of f; the identically zero section imposes no cocycle condition.

*Source:* [LanIntro], §4.2.7, p.49.

*Needs:* Mathlib `MulAction`.
*Lean:* none; specified in the README only.

**Checks.**

- For `C₂` acting trivially on a point, over a field in which `3≠0`, `J(nonidentity)=2` and
  `J(identity)=1` transforms zero but violates the cocycle because `4≠1`.

- For a trivial action at a point with `f=1`, the transformation law forces `J(g)=1` for every `g`, hence the cocycle.

- On a two-point free orbit a nowhere-zero function gives `J(g,x)=f(gx)/f(x)`; the intermediate values cancel in the shifted product.

### 11.9 Geometric and analytic classical forms

Prove `analyticClassicalComparison`. Under `L↪ℂ`, compare M with holomorphic equivariant sections of
the analytic coefficient whose components extend holomorphically in canonical cusp frames. Compare S
with those components in the reduced boundary ideal. Use the local removable-singularity result for
logarithmic growth and coordinatewise divisibility, then projective coherent GAGA on `S_Σ`. Scalar
boundedness on the Baily–Borel model requires the separately descended scalar line. A degree-zero
kernel comparison in the course notes does not prove a full Dolbeault resolution.

*Source:* [LanIntro], §4.2.7, pp.49–50; [HarrisLog], p.3, degree-zero kernels only.

*Needs:* 11.1 (`classicalForms`); 11.2 (`cuspForms`); 3.2 (`automorphicAnalyticComparison`); 0.8
(`sectionsEquivariant`); 5.3 (`canonicalExtension`); 5.4 (`subcanonicalExtension`); ShimuraCompactifications
§§7.13, 7.14 and 7.17 (`IntegralToroidalModel.hodgeLine_semiample`, `IntegralToroidalModel.hodgeSectionAlgebra_fg`,
`IntegralMinimalModel.hodgeLine_ample`); ComplexComparisonPartII C2 (`projectiveGeometricDictionaries`);
ComplexComparisonPartII §C1.9 (proper coherent GAGA).
*Lean:* none; specified in the README only.

**Checks.**

- Changing a frame arbitrarily can change apparent boundedness; the theorem names the canonical
  frame. Negative-determinant full GL2 uses its semilinear extension.

- On the Tate modular cusp in its differential frame, `q^n` with `n>0` is cuspidal and `1` is holomorphic but not cuspidal.

- At a two-divisor crossing, a holomorphic component divisible only by the first coordinate is not in the full reduced boundary ideal.

### 11.10 The GL₂ Hodge-line specialization

Prove `gl2HodgeLineComparison`. At a fine modular level on the actual modular-curve model, identify
`ω=e*Ω¹_{E/S}`, its generalized-elliptic canonical extension and weight-k coefficient `ω^k` for every
integer k; negative powers mean duals. Import R15.1's proper-curve geometric forms and their
all-cusp analytic comparison to Mathlib ModularForm/CuspForm. Match the uniformization, Hodge dual
convention, holomorphy and every cusp condition. Use `SL₂` for the `ℂ`-linear factor adapter and the
separate semilinear law for determinant-negative `GL₂`.

*Source:* [LanIntro], §4.2.7, pp.49–50; [HarrisBundles], pp.1–2.

*Needs:* 3.2 (`automorphicAnalyticComparison`); 11.9 (`analyticClassicalComparison`);
AlgebraicModularFormsAndSerreWeights Layer 1 (*Geometric modular forms*, *All-weight analytic
comparison*); Mathlib `ModularForm`; Mathlib `CuspForm`; Mathlib `ModularForm.SL_slash_apply`;
Mathlib `ModularForm.slash_action_eq'_iff`; Mathlib `ModularForm.smul_slash`; Mathlib
`UpperHalfPlane.denom_ne_zero`; Mathlib `UpperHalfPlane.denom_cocycle`; Mathlib
`UpperHalfPlane.denom_cocycle'`; TauCetiRoadmap.ModularForms Layer 10C (the automorphy sheaf on
`X(Γ)`).
*Lean:* none; specified in the README only.

**Checks.**

- For `k=0` the coefficient is O; an odd weight does not descend through a surviving `−1` stabilizer.

- Weight one gives the invariant-differential line; weight minus one gives its dual, not a second copy of the same line.

- At non-full level the cusp condition is tested at every cusp; vanishing of one infinity constant does not replace the all-cusp comparison.

### 11.11 Arithmetic Hilbert weights

Define `HilbertArithmeticWeight` for an index type `I` by integers `k_τ` and a common integer w
with `k_τ≡w` mod 2. For an arithmetic Hilbert coefficient `I` is the finite set of real embeddings
of F; the integer-data definition and its parity identities need no finiteness hypothesis. Put `m_τ=(w−k_τ)/2`
and prove `2m_τ=w−k_τ`. Define addition and extensionality by the actual integer data. This is a
weight label; field and central descent are separate theorems. Allow negative `k_τ` and negative
determinant exponents.

*Source:* [Milne90], III §8, pp.63–64; [LanIntro], §4.2.7, pp.49–50; [Diamond21], §3.2, tensor
coefficient formula, Definition 3.2.1 and paritious-weight paragraph, p.12.

The API:

- `HilbertArithmeticWeight.k`: The embedding-indexed integer `k_τ`.
- `HilbertArithmeticWeight.w`: The common integer central weight w.
- `HilbertArithmeticWeight.detExponent`: `m_τ=(w−k_τ)/2`.
- `HilbertArithmeticWeight.two_mul_detExponent`: `2m_τ=w−k_τ` for every `τ`.
- `HilbertArithmeticWeight.add`: Pointwise k addition and w addition preserve arithmetic parity.
- `HilbertArithmeticWeight.ext`: Arithmetic weights with the same embedding-indexed k and the same w
  are equal; parity proofs carry no extra data.

*Needs:* Mathlib `Int.emod_two_eq_zero_or_one`.
*Lean:* none; specified in the README only.

**Checks.**

- `k=0,w=0` is an arithmetic weight and every `m_τ=0`.
- (computation) For one embedding, `k=4,w=2` gives `m=−1`, so
  forbidding negative determinant twists would lose an allowed weight.
- (non-example) `k=3,w=2` violates parity and is not an
  arithmetic weight.
- At one index, adding `(k,w) = (4,2)` to
  `(2,0)` gives `(6,2)` and determinant exponent `−2`, the sum of the two exponents `−1`.
  For every index type and arithmetic weight `a`, addition with `(0,0)` on either
  side fixes `a`, and addition with `(-k,-w)` gives `(0,0)`; its parity follows
  from that of `a`.


### 11.12 The split Hilbert coefficient

Construct `hilbertCoefficient`, the identification of H5.3's Hodge splitting and descent and
H5.4's algebraic weight line with 3.1's uniform associated-bundle functor. Over a
characteristic-zero splitting field L for F and the actual Hilbert–Blumenthal family, take a
`HilbertArithmeticWeight (k,w)` and use `H¹_dR=⊕_τH_τ` and `ω=⊕_τω_τ`, with ranks two and one.
Set `δ_τ=det H_τ` and identify the supplied line
`ω^{(k,w)}=⊗_τ(ω_τ^{k_τ}⊗δ_τ^{(w−k_τ)/2})` with the associated coefficient.
In cohomological frames `t_τ` acts on `ω_τ` by `t_τ` and on
`δ_τ` by `t_τ²`, giving the central character Norm(t)^w. Homology frames invert it. Tensor products
correspond to addition of arithmetic weights.

*Source:* [Milne90], III §8, pp.63–64; [LanIntro], §4.2.7, pp.49–50; [Diamond21], §3.2, tensor
coefficient formula, Definition 3.2.1 and paritious-weight paragraph, p.12.

The API:

- `hilbertCoefficient_formula`: The line equals the displayed tensor of `ω_τ` powers and determinant
  powers.
- `hilbertCoefficient_central`: Its cohomological-frame central action is Norm(t)^w.
- `hilbertCoefficient_add`: Coefficient tensor products correspond to addition of arithmetic
  weights.

*Needs:* 11.11 (`HilbertArithmeticWeight`); 3.1 (`automorphicVectorBundle`); 0.3
(`hodgeParabolicConvention`); HilbertModularVarietiesAndShimuraCurves H1 (Hilbert–Blumenthal
families and their `O_F ⊗ O`-modules), H5.3 (Hilbert Hodge splitting and descent),
H5.4 (algebraic Hilbert weights and central units).
*Lean:* none; specified in the README only.

**Checks.**

- (compatibility) For `F=Q`, `(k,w=k)` has `m=0` and gives `ω^k`.
- (computation) For every embedding `k_τ=0,w=2`, the
  coefficient is `⊗_τdet H_τ`.
- (non-example) At `k_τ=4,w=2` the determinant factor is `δ_τ⁻¹`;
  replacing m by its absolute value changes the central character.

### 11.13 The Hilbert central-action check

Prove `hilbertCentralDescent`, identifying H5.4's scalar-stabilizer descent maps with 0.2
and 3.1's uniform coefficient descent. For the actual `Res_{F/ℚ}GL₂` or `G*` quotient and its ineffective
central subgroup C, the split coefficient descends precisely when Norm(t)^w, or its homology
inverse, is trivial on C. Totally positive norm-one units pass this test, but remaining signs and
finite stabilizers need their own check. Use H0/H3/H4's true polarization and unit quotient for `G*`,
retaining the stack coefficient if descent fails.

*Source:* [Milne90], III §8, pp.63–64; [Diamond21], §3.2, tensor coefficient formula, Definition
3.2.1 and paritious-weight paragraph, p.12.

*Needs:* 11.12 (`hilbertCoefficient`); 0.2 (`ineffectiveFibreDescent`);
HilbertModularVarietiesAndShimuraCurves H0 (Hilbert data, centres and effective quotients);
HilbertModularVarietiesAndShimuraCurves H3 (polarization and unit quotients);
HilbertModularVarietiesAndShimuraCurves H5.4 (algebraic Hilbert weights and central units);
HilbertModularVarietiesAndShimuraCurves H4 (central level kernels and stabilizers).
*Lean:* none; specified in the README only.

**Checks.**

- Neatness alone never discharges the infinite-unit condition; norm `−1` and a parity-odd w can
  obstruct a quotient that includes such units.

- A totally positive norm-one central unit acts by `1` on every integer arithmetic weight in the stated norm-character convention.

- The weight `w=0` gives trivial central norm character, but passage to a coarse non-neat quotient still requires trivial finite stabilizer action.

### 11.14 Hilbert coefficients without a global splitting

Prove `unsplitHilbertDescent`, comparing H5.3's semilinear embedding-permutation descent
and H5.4's weight line with 0.9 and 3.1. Work in characteristic zero. Before a splitting extension use the `O_F⊗O`-linear Hodge and de Rham
modules with their determinant/norm constructions, rather than global embedding idempotents. After
splitting, descend the labelled tensor coefficient using the actual Galois permutation of embeddings
and representation datum, together with the central descent condition. Its field is the
weight/representation field and can exceed the reflex field. The comparison intertwines the
supplied descent cocycles, tensor maps and central quotient. Ramified integral lines use 7.1
and 11.15.

*Source:* [Milne90], III §5, Theorem 5.1, p.61; III §8, pp.63–64.

*Needs:* 11.12 (`hilbertCoefficient`); 0.9 (`coefficientGaloisDescent`); 11.13
(`hilbertCentralDescent`); HilbertModularVarietiesAndShimuraCurves H1 (Hilbert–Blumenthal families
and their `O_F ⊗ O`-modules), H5.3 (Hilbert Hodge splitting and descent), H5.4 (algebraic Hilbert weights and central units);
3.1 (`automorphicVectorBundle`).
*Lean:* none; specified in the README only.

**Checks.**

- A nonparallel real-quadratic weight is exchanged by the two embeddings, so it is not automatically
  Q-defined.

- A parallel tensor of two real-quadratic embedding lines has the factor-swap descent datum; applying the swap twice is identity.

- Before splitting, the determinant over the base ring of the Hodge module has rank one; it is not formed using nonexistent global embedding projectors.

### 11.15 The ramified Hilbert weight line

Construct `ramifiedHilbertLine`. Let `F ≠ ℚ` be totally real, `p` a prime that may ramify in `F`
(including `p = 2`), `O` the valuation ring of a sufficiently large `p`-adic field with the set `Θ`
of embeddings of `F`, and `Ỹ` Diamond's Pappas–Rapoport splitting model of the Hilbert modular
variety of prime-to-`p` level `U(N)` over `O`, with its toroidal and minimal compactifications and
the open immersion `j̃ : Ỹ → Ỹ^min`. For `k, m ∈ ℤ^Θ` and a Noetherian `O`-algebra `R`, let
`Ã_{k,m,R} = ⊗_θ ω_θ^{k_θ} ⊗ δ_θ^{m_θ}` be the line bundle on `Ỹ_R` built from the splitting
filtration, with one line `ω_θ` and one determinant line `δ_θ` for each embedding and duals for
negative exponents. The semi-abelian extension of the universal family gives a formally canonical
extension of `Ã_{k,m,R}` to `Ỹ^tor_R`, and `j̃_*Ã_{k,m,R}` is coherent on `Ỹ^min_R`. For a
sufficiently small level `U` prime to `p` such that the character `χ_{k+2m,R}` is trivial on
`O_F^× ∩ U`, `Ã_{k,m,R}` descends to a line bundle `A_{k,m,R}` on `Y_R`, and `i_*A_{k,m,R}` is
coherent on `Y^min_R` for `i : Y_R → Y^min_R`. The descent hypothesis forces either `pⁿR = 0` for
some `n > 0` or `k_θ + 2m_θ` independent of `θ`.

*Hypotheses.* `R` is a Noetherian `O`-algebra and `U` is prime to `p` and sufficiently small; the
trivial-unit-character condition is part of the construction of `A_{k,m,R}` on `Y_R`. The
pushforward to the minimal model is coherent and need not be invertible.

*Source:* [Diamond22], §2.9, pp.6–7, and §2.10, pp.7–8; §6.1, p.23; [Diamond21], §3.2, Definition 3.2.1
and the paritious-weight paragraph, p.12.

The API:

- `ramifiedHilbertLine_tensor`: `A_{k,m} ⊗ A_{k′,m′} ≅ A_{k+k′,m+m′}` and `A_{0,0} = O`.
- `ramifiedHilbertLine_baseChange`: formation commutes with maps `R → R′` of Noetherian
  `O`-algebras.
- `ramifiedHilbertLine_canonical`: the extension to `Ỹ^tor_R` is formally canonical, with completion
  along the boundary as described by Diamond 2021, Proposition 7.2.1.
- `ramifiedHilbertLine_minimal`: `i_*A_{k,m,R}` is coherent on `Y^min_R`.
- `ramifiedHilbertLine_unramified`: where `p` is unramified, `ω_θ` and `δ_θ` are the embedding
  components of 11.12, and for parallel `k + 2m = w` the line is that coefficient for the arithmetic
  weight `(k, w)`.

*Needs:* 7.3–7.5 (splitting-model compactifications, semi-abelian
coefficient lines and completed descent); 7.1 (open splitting filtration);
HilbertModularVarietiesAndShimuraCurves H3 (unit and polarization quotients); 11.11–11.12
(Hilbert arithmetic weight and its characteristic-zero coefficient comparison).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) `(k, m) = (0, 0)` gives `O_Y`.
- (compatibility) for `k = (1, …, 1)` and `m = 0` over a
  characteristic-zero `R`, `A_{k,m}` is `⊗_θ ω_θ = det_R(ω)`, the determinant of the
  rank-`[F : ℚ]` Hodge bundle over the base ring, and agrees with 11.12 at `k_τ = 1`, `w = 1`.
- (non-example) for `F` real quadratic, `R` nonzero and flat over `O` and
  `k + 2m = (1, 3)`, a unit `u` of norm one has `χ(u) = θ₁(u) θ₂(u)³ = θ₁(u)⁻²`, which is not `1`
  unless `u = ±1`; so the unit condition fails on every finite-index subgroup of `O_F^×` and
  `Ã_{k,m,R}` does not descend to `Y_R`. A definition that ignores the unit character produces a
  sheaf on the wrong space. For the zero `O`-algebra the model is empty and the line descends.

### 11.16 Siegel Schur and determinant coefficients

Construct `siegelCoefficient`. For a rank-g cohomological Hodge bundle `ω` and dominant integer
`λ₁≥⋯≥λ_g`, set `a_i=λ_i−λ_g` and define `S_a(ω)⊗det(ω)^{λ_g}` in characteristic zero. Declare the
similitude/Tate character independently. For a good integral base require the actual integral Schur
representation. Compare with BCGP's two tautological Levi coefficients using the opposite/dual
switch from Layer 3, without asserting a split Hodge sequence. Scalar `λ=(r,…,r)` gives `det(ω)^r`;
`λ=(1,0,…,0)` gives the rank-g `ω`.

*Source:* [BCGP], §3.2.19, p.45; §4.8.1–4.8.2, pp.101–102; [HLTT], Appendix B.8, pp.270–271.

The API:

- `siegelCoefficient_schur`: The coefficient is `S_(λ−λ_g)(ω)⊗det(ω)^{λ_g}` with its separately
  declared central twist.
- `siegelCoefficient_scalar`: For `λ=(r,…,r)` the coefficient is `det(ω)^r`.
- `siegelCoefficient_standard`: For `λ=(1,0,…,0)` it is `ω`.

*Needs:* 3.1 (`automorphicVectorBundle`); 3.3 (`leviHighestWeightConvention`); PELModuli M1.7
(fine-level universal abelian families); PELModuli M5.2 (the Siegel moduli `A_{g,D,n}`) and M5.5
(`unitaryDatum_U11`);
AbelianSchemesAndArithmeticModuli A4 (`AbelianH1dR` with its Hodge sequence and Gauss–Manin
connection, `AbelianTate`, `exteriorCohomology`);
TauCetiRoadmap.RepresentationTheory.ClassicalGroups Layer 2 (`schurFunctor`).
*Lean:* none; specified in the README only.

**Checks.**

- (compatibility) For `g=1` the coefficient is the modular Hodge-line
  power `ω^{λ₁}`.
- (computation) For `λ=(−1,…,−1)` it is `det(ω)⁻¹`, not a polynomial-only
  Schur coefficient.
- (non-example) For g>1, `λ=(1,0,…,0)` yields rank g, so replacing
  every Siegel coefficient by a scalar determinant power fails.

### 11.17 A split unitary coefficient test

Construct `unitaryCoefficient`. For the imaginary-quadratic `GU(1,1)` PEL datum over L containing the
two labelled embeddings `τ` and `barτ`, take `H¹_dR=H_τ⊕H_barτ` with rank-two summands and rank-one Hodge
lines. In cohomological graded frames the `GL₁×GL₁×G_m` coefficient (k,l;n) is `ω_τ^k⊗ω_barτ^l⊗ν^n`,
with `ν` the specified similitude/Tate line. Negative exponents use duals. Conjugation swaps k and l
and transports the PEL datum; no universal determinant identification of `ν` is assumed.

*Source:* [HLTT], Appendix B.8, pp.270–271; [CS], §2.3, pp.669–670.

The API:

- `unitaryCoefficient_formula`: The labelled weight coefficient is `ω_τ^k⊗ω_barτ^l⊗ν^n`.
- `unitaryCoefficient_dual`: The dual weight is `(−k,−l;−n)`, with dualized similitude line.
- `unitaryCoefficient_conjugate`: The embedding permutation transports (k,l;n) to (l,k;n) and the
  transported PEL coefficient.

*Needs:* 3.1 (`automorphicVectorBundle`); 0.9 (`coefficientGaloisDescent`); 0.2
(`ineffectiveFibreDescent`); PELModuli M0 (PEL data); ShimuraData §3.8 (compact duals); PELModuli
M1.7 (fine-level universal abelian families); PELModuli M5.5 (`unitaryDatum_U11`, the unitary datum
of signature `(1,1)`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) Weight `(0,0;0)` gives O.
- (computation) Weight `(1,0;0)` gives `ω_τ`, while `(0,1;0)` gives the
  differently labelled `ω_barτ`.
- (non-example) Weight `(0,0;1)` is `ν`, so erasing the formal
  similitude/Tate line loses a coefficient even when `k=l=0`.

### 11.18 Rational forms and field base change

Prove `numberFieldFormsBaseChange`. For a proper toroidal model over L and a coherent canonical or
subcanonical coefficient F, prove finite dimension of `H⁰` and the field-extension isomorphism
`H⁰(S_Σ,F)⊗_L L′≃H⁰(S_Σ×_L L′,F_L′)`. Under `L↪ℂ` this identifies the rational classical or cusp space
inside its analytic counterpart. Check products and coefficient maps. An integral special-fibre
base-change assertion would require different hypotheses.

*Source:* [Milne90], III §7, Definition 7.1 and Proposition 7.2, p.62; Corollary 7.3, p.63.

*Needs:* 11.1 (`classicalForms`); 11.2 (`cuspForms`); 5.9 (`canonicalRationalDescent`); 11.9
(`analyticClassicalComparison`).
*Lean:* none; specified in the README only.

**Checks.**

- A characteristic-zero field extension is flat; reduction modulo p may have extra forms and is not
  covered.

- For the unit on a proper geometrically connected model, the base-change map is `L⊗_L L′≃L′`.

- On `Spec L[t]` the unit section space has the independent powers of `t` and is not finite-dimensional; properness cannot be omitted from that conclusion.

### 11.19 Sections on quasi-compact quasi-separated stacks and filtered colimits

Prove `qcqsSectionsColimit`. On a quasi-compact and quasi-separated algebraic stack `𝒳`,
homomorphisms out of a finitely presented `O_𝒳`-module `𝓖` commute with filtered colimits: for every
directed system `(𝓕_i)` of `O_𝒳`-modules, a map `𝓖 → colim_i 𝓕_i` factors through some `𝓕_i`,
uniquely up to passing further along the system. Taking `𝓖 = O_𝒳` shows that global sections of
quasi-coherent modules on `𝒳` commute with filtered colimits. Applied to `𝓕_i = 𝓔 ⊗_R M_i`, for a
locally free `𝓔` and the finitely generated submodules `M_i` of an `R`-module `M`, every section of
`𝓔 ⊗_R M` comes from some `𝓔 ⊗_R M_i`.

*Hypotheses.* Quasi-compactness and quasi-separatedness of `𝒳` and finite presentation of `𝓖` are
both needed. The statement concerns filtered colimits; no commutation of sections with infinite
products is asserted.

*Source:* [StacksColimit], 0GQZ, Lemma 103.13.5.

*Needs:* SchemeAndStackFoundations §1.22 (quasi-coherent modules on stacks).
*Lean:* none; specified in the README only.

**Checks.**

- For an infinite direct sum `M = ⊕_{n∈ℕ} R` the sections of `𝓔 ⊗_R M` are `⊕_n Γ(𝓔)`; for the
  product `∏_n R` no such statement is made, and the expansion principle of Layer 12 never uses one.
- On a non-quasi-compact scheme `⊔_{n∈ℕ} Spec R` the global sections of `O ⊗ M` are `∏_n M`, and
  `colim` over finitely generated submodules of `M` fails to reach them when `M` is not finitely
  generated; the qcqs hypothesis is necessary.

- On `Spec R` with finitely presented source `R^n`, a homomorphism into a filtered colimit is specified by `n` elements, which occur together at a finite stage. An infinitely generated free source need not have this property.

### 11.20 Integral automorphic forms with arbitrary coefficient modules

Define `integralForms`. On Lan's good-prime PEL toroidal model `M^tor_H` over `O_{F₀,(□)}`, the
proper smooth algebraic stack attached to a compatible choice of smooth projective cone
decompositions, let `ω_tor = ∧^top Lie^∨_{G^tor/M^tor}` be the Hodge invertible sheaf of the
tautological semi-abelian scheme. For `k ≥ 0` and an arbitrary `O_{F₀,(□)}`-module `M` define
`AF(k, M) = Γ(M^tor_H, ω_tor^{⊗k} ⊗_{O_{F₀,(□)}} M)`, the automorphic forms of naive parallel weight
`k` with coefficients in `M`. For vector coefficients put `AF(W, M) = Γ(M^tor_H, Ecan(W) ⊗_R M)` and
`AF_cusp(W, M) = Γ(M^tor_H, Esub(W) ⊗_R M)`, with `Ecan` and `Esub` from 5.10. The coefficient
module is tensored inside the sheaf: `Γ(Ecan(W)) ⊗_R M` is a different module in general. As a
functor of `M`, `AF(W, −)` is left exact and commutes with filtered colimits, and it does not depend
on the cone decomposition.

*Hypotheses.* `M` is arbitrary: it need not be flat, finitely generated or an algebra. The weight is
the naive parallel weight of the Hodge line or a representation `W` as in 5.10.

*Source:* [LanPEL], Definition 7.1.1.1 and Remark 7.1.1.3, p.532; Lemma 7.1.1.4, pp.532–533.

The API:

- `integralForms_map`: an `R`-linear map `M → N` induces `AF(W, M) → AF(W, N)`, with identity and
  composition laws.
- `integralForms_colimit`: `AF(W, colim_i M_i) = colim_i AF(W, M_i)` for a filtered system, by
  11.19.
- `integralForms_fan`: for a refinement `Σ′` of `Σ`, pullback gives `AF_Σ(W, M) ≅ AF_{Σ′}(W, M)` and
  the same for cusp forms (ShimuraCompactifications §4.10 `ToroidalRefinement.cohomology_iso`).
- `integralForms_cusp_include`: `AF_cusp(W, M) → AF(W, M)`, induced by `I_D ⊂ O`, is injective.
- `integralForms_charZero`: for `M = L` a characteristic-zero field over the base, `AF(W, L)` and
  `AF_cusp(W, L)` are 11.1 and 11.2 of the automorphic bundle of `W`.

*Needs:* 5.10 (`integralLeviCoefficient`); 11.1 (`classicalForms`); 11.2 (`cuspForms`); 11.19
(`qcqsSectionsColimit`); ShimuraCompactifications §7.3 (`IntegralToroidalModel`);
ShimuraCompactifications §4.10 (`ToroidalRefinement.cohomology_iso`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) `AF(k, 0) = 0`.
- (compatibility) for `M` a characteristic-zero field the module is the
  classical space `M(J, K; L)` of 11.1 for the determinant-Hodge coefficient of weight `k`.
- (characterisation) for `0 → R →^p R → R/p → 0` with `p` a
  nonzerodivisor on the flat model, the sequence `0 → AF(k, R) → AF(k, R) → AF(k, R/p)` is exact and
  the last map is onto exactly when `H¹(M^tor_H, ω_tor^k)` has no `p`-torsion. The alternative
  `AF(k, R) ⊗_R M` would make the last map onto in every case, so it fails as soon as that `H¹` has
  `p`-torsion.
- (compatibility) the module does not change when `Σ` is replaced by a
  smooth projective refinement.

### 11.21 The classical VB coefficient normalization

Prove `classicalVBTateNormalization`. In BCGP's Hodge-type setting, fix neat tame `K^p`, a p-adic
field large enough for the split group and reflex embeddings, compatible toroidal fans, and the
rational Hodge–Tate `M`-torsor and finite-algebraic `VB⁰` constructed in 10.6–10.8. For an algebraic Levi
coefficient `L_κ` identify `VB⁰_Σ(L_κ)≃ω^{κ,sm}(κ(μ))`, where `ω^{κ,sm}=colim_{K_p}ω^κ_{K_p}` has the
classical rational structure. Transport the comparison when the group action moves fans, using
compatible refinements. The `μ`-weight twist belongs to this identification; §4.8's coherent
convention is untwisted.

*Source:* [BCGP], §4.5, proof end p.78.

*Needs:* 10.6–10.8 (actual Hodge-type toroidal tower, rational period torsor
and algebraic descent); 3.1, 3.3; 1.5, 1.10; 5.3, 5.6.
*Lean:* none; specified in the README only.

**Checks.**

- For the tensor unit `κ=0` the twist is zero. In §4.8 the underlying coherent `ω^κ` is used without
  retaining the §4.5 twist twice.

- For `GSp₄` and `κ=(1,0;−1)`, the coefficient is `ω_A(−1)⊗O^sm`.
- Tensoring with a central character of nonzero `μ`-degree changes the Tate
  twist by that degree; the tensor-unit check alone would miss its sign.

### 11.22 Products of integral forms

Construct `integralForms_mul`. In the good-prime PEL setting of 11.20, with coefficient base `R`
(`O_{F₀,(□)}` for scalar weights, an `R₀`-algebra for representations of `M₀` as in 5.10), let
`W, W′` be representations of `M₀` over `R` that are locally free of finite presentation and
`M, M′` arbitrary `R`-modules. The product
`AF(W, M) ⊗_R AF(W′, M′) → AF(W ⊗_R W′, M ⊗_R M′)`, `f ⊗ g ↦ f·g`, is the composite of the
multiplication `Γ(𝓕) ⊗_R Γ(𝓖) → Γ(𝓕 ⊗ 𝓖)` of sections of quasi-coherent modules on `M^tor_H` with
the isomorphism `(Ecan(W) ⊗_R M) ⊗ (Ecan(W′) ⊗_R M′) ≅ Ecan(W ⊗_R W′) ⊗_R (M ⊗_R M′)` induced by
0.4's tensor isomorphism for the associated bundles of the principal `M₀`-bundle `E^can_{M₀}` of
5.10. For scalar weights `k, l ≥ 0` it is `AF(k, M) ⊗_R AF(l, M′) → AF(k + l, M ⊗_R M′)` through
`ω_tor^{⊗k} ⊗ ω_tor^{⊗l} = ω_tor^{⊗(k+l)}`. For a commutative `R`-algebra `B`, composing with the
coefficient map of the multiplication `B ⊗_R B → B` makes `AF(•, B) = ⊕_{k≥0} AF(k, B)` a
commutative graded `B`-algebra, with unit the image of `1 ∈ B` in `AF(0, B)`, and makes `AF(•, M)`
a graded module over `AF(•, R)`.

In the ramified Hilbert setting of 11.15, let `R` be a Noetherian `O`-algebra and `U` a
sufficiently small level prime to `p`, and let `Λ_U(R)` be the set of `(k, m) ∈ ℤ^Θ × ℤ^Θ` for
which `χ_{k+2m,R}` is trivial on `O_F^× ∩ U`; it is a subgroup, since
`χ_{n+n′,R} = χ_{n,R}χ_{n′,R}`. For `(k, m), (k′, m′) ∈ Λ_U(R)` the isomorphism
`A_{k,m,R} ⊗ A_{k′,m′,R} ≅ A_{k+k′,m+m′,R}` of 11.15 gives the product
`Γ(Y_R, A_{k,m,R}) ⊗_R Γ(Y_R, A_{k′,m′,R}) → Γ(Y_R, A_{k+k′,m+m′,R})`, and
`⊕_{(k,m)∈Λ_U(R)} Γ(Y_R, A_{k,m,R})` is a commutative `Λ_U(R)`-graded `R`-algebra with unit
`1 ∈ Γ(Y_R, A_{0,0,R}) = Γ(Y_R, O)`. These section modules are the spaces `M_{k,m}(U; R)` of 12.17.

*Hypotheses.* Those of 11.20 (neat level, smooth projective `Σ`) and of 11.15 (Noetherian `R`,
sufficiently small `U` prime to `p`). The modules `M, M′` need not be flat, finitely generated or
algebras. A form with coefficients in `M` need not come from `AF(W, R) ⊗_R M` (11.20), so the
product is formed on the coefficient sheaves. Neither product is an isomorphism in general.

*Source:* none; the products are composites of the multiplication of sections with the tensor
isomorphisms of 0.4, 5.10 and 11.15, and each listed property follows from the corresponding
property of those isomorphisms and of pullback of quasi-coherent modules.

The API:

- `integralForms_mul_assoc`: the product is associative for the associativity isomorphisms of the
  representations and coefficient modules, commutative in the form `f·g = σ(g·f)` for the swaps `σ`
  of `W ⊗ W′` and `M ⊗ M′`, and has unit `1 ∈ AF(R, R) = Γ(M^tor_H, O)`, using `Ecan(R) = O` (5.10).
- `integralForms_mul_map`: for `R`-linear `u : M → N`, `u′ : M′ → N′` and `M₀`-equivariant
  `v : W → W₁`, `v′ : W′ → W₁′`, `(u ⊗ u′)_*(f·g) = u_*f · u′_*g` and
  `(v ⊗ v′)_*(f·g) = v_*f · v′_*g` (11.20 `integralForms_map`, 5.10 `integralLeviCoefficient_map`).
- `integralForms_mul_cusp`: since `Esub(W) ⊗ Ecan(W′) = Ecan(W ⊗ W′) ⊗ I_D`, the product restricts
  to `AF_cusp(W, M) ⊗_R AF(W′, M′) → AF_cusp(W ⊗ W′, M ⊗ M′)`, compatibly with the injections of
  11.20 `integralForms_cusp_include`; `⊕_k AF_cusp(k, B)` is a graded ideal of `AF(•, B)`.
- `integralForms_mul_fan`: the refinement identifications of 11.20 `integralForms_fan` preserve
  products.
- `integralForms_mul_charZero`: for a field `L` of characteristic zero over the base and
  `M = M′ = L`, the product composed with the coefficient map of the multiplication
  `L ⊗_R L → L` is 11.1's `classicalForms_multiply` under 11.20 `integralForms_charZero`.
- `hilbertForms_mul`: the Hilbert product is associative, commutative and unital, and commutes with
  the base change maps along `R → R′` of Noetherian `O`-algebras (11.15
  `ramifiedHilbertLine_baseChange`); the unit condition over `R` implies it over `R′`.

*Needs:* 11.20 (`integralForms`); 5.10 (`integralLeviCoefficient`); 0.4 (`associatedCoefficient`);
11.1 (`classicalForms`); 11.15 (`ramifiedHilbertLine`); ShimuraCompactifications §4.10
(`ToroidalRefinement.cohomology_iso`); SchemeAndStackFoundations §1.22 (quasi-coherent modules on
stacks).

*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) If `M = 0` or `M′ = 0` the product is zero, and `1·f = f` for `1 ∈ AF(0, R)`.
- (computation) On a boundary chart where `ω_tor` is trivialized by `du/u`,
  `(q^a(du/u)^k ⊗ m)·(q^b(du/u)^l ⊗ m′) = q^{a+b}(du/u)^{k+l} ⊗ (m ⊗ m′)`; for a nonzerodivisor `p`
  and `M = M′ = R/p` the target coefficient module is `R/p ⊗_R R/p = R/p`.
- (non-example) For `M = R/p` a form in `AF(k, R/p)` need not lift to `AF(k, R)`: by 11.20's Check
  the reduction is onto exactly when `H¹(M^tor_H, ω_tor^k)` has no `p`-torsion. So multiplying lifts
  over `R` and reducing does not define the product; the product of sections of the coefficient
  sheaves does.
- (computation) Over a nonzero `R` flat over `O`, every pair in `Λ_U(R)` has `k + 2m` parallel, by
  the descent dichotomy of 11.15, and this condition is preserved by sums, as the Hilbert product
  requires.

### Examples

- For a proper geometrically connected model the unit coefficient has `H⁰ = L`, while on `Spec L[t]`
  the sections `1, t, t², …` are independent; properness is essential (11.1).
- For an arithmetic Hilbert weight with `k = 4`, `w = 2` at one embedding the determinant exponent
  is `m = −1`; replacing it by its absolute value changes the central character (11.11, 11.12).
- For the rational shears `S_x(a, b) = (a + b, b)` and `S_y(a, b) = (a, a + b)` and the constant
  factor `J(g, x) = g`, `J(S_xS_y, x)(1, 0) = (2, 1)` while `J(S_yS_x, x)(1, 0) = (1, 1)`; the slash
  adapter sends the constant `(1, 0)` to `(1, −1)` under `S_xS_y` (11.3, 11.4).
- For `0 → ℤ_(p) → ℤ_(p) → 𝔽_p → 0` the map `AF(k, ℤ_(p)) → AF(k, 𝔽_p)` is onto exactly when
  `H¹(ω_tor^k)` has no `p`-torsion (11.20).

### Dependencies

Layers 0–6; AlgebraicModularFormsAndSerreWeights R15.1; ComplexComparisonPartII C2;
HilbertModularVarietiesAndShimuraCurves H0–H4; PELModuli M0, M1.7, M5; ShimuraCompactifications Layer 4,
Layer 7, Layer 8; TauCetiRoadmap RepresentationTheory/ClassicalGroups Layer 2; Mathlib `SlashAction`,
`ModularForm`, `CuspForm`; 7.3–7.5 and 10.6–10.8.

## Layer 12: Hecke action and Fourier expansions

This layer works in four distinct geometric settings: determinant-weight good-prime PEL
coefficients, finite projective vector coefficients on the same PEL models, prime-to-`p` ramified
Hilbert coefficients, and the characteristic-zero classical Siegel comparison; each target names its
base and model. The scalar expansion is ShimuraCompactifications §7.15 `HodgeLineFJ`, valued in the base-level
modules `Γ(M^Z, p_*Ψ_Φ(ℓ) ⊗ L_Φ^k ⊗_R M)`; 12.2 reads its coefficients on the abelian torsor, in the
modules `Γ(C_Φ, Ψ_Φ(ℓ) ⊗ L_Φ^k ⊗_R M)`, through the coefficient base-change comparison.
This layer proves the expansion principle for `HodgeLineFJ` through that description — injectivity on prime quotients, then finite
modules by a prime filtration, then arbitrary modules by filtered colimits — and the geometric
detection hypotheses are established before that algebraic reduction. It then constructs geometric
Hecke operators, extends expansions to vector coefficients and to Diamond's ramified Hilbert
setting, and states the classical Siegel Hodge–Tate decompositions.

### 12.1 The coefficient trace adapter

Construct `coefficientTrace`. For a finite locally free morphism `π : X → Y` of schemes the trace
`Tr_π : π_*O_X → O_Y` is AdicSpacesPartIII R3.8's `AlgebraicGeometry.Scheme.Hom.finiteTrace`, with
its `O_Y`-linearity, its unit law `Tr_π ∘ π^♯ = deg(π)·id`, its composition law and its base-change
law supplied there. The targets here are its two extensions. For a finite locally free
`O_Y`-module `𝓕` the projection formula `π_*π^*𝓕 ≅ π_*O_X ⊗ 𝓕` gives the coefficient trace
`Tr_{π,𝓕} : π_*π^*𝓕 → 𝓕`, which is `Tr_π ⊗ id_𝓕` under that isomorphism, natural in `𝓕`,
transitive along composites of finite locally free morphisms and compatible with base change along
any `Y′ → Y`. For a representable finite locally free morphism of algebraic stacks `π : 𝒳 → 𝒴`
and a finite locally free `𝓕` on `𝒴`, define `Tr_{π,𝓕}` by descent along a flat atlas of `𝒴`,
gluing by the base-change law; it is independent of the atlas and restricts to the scheme-level map
on every atlas chart.

*Hypotheses.* `π` is finite and locally free, and representable in the stack case; the trace of a
finite morphism that is not flat is not defined by this construction. No averaging by the degree is
involved, so the degree need not be invertible.

*Source:* [StacksTrace], 0BVH, Section 49.3.

The API:

- `coefficientTrace_tensor`: `Tr_{π,𝓕} = Tr_π ⊗ id_𝓕` under the projection formula, and
  `Tr_{π,O_Y} = Tr_π`.
- `coefficientTrace_natural`: a map `𝓕 → 𝓖` of finite locally free modules commutes with
  `Tr_{π,𝓕}` and `Tr_{π,𝓖}`.
- `coefficientTrace_comp`: `Tr_{π∘π′,𝓕} = Tr_{π,𝓕} ∘ π_*Tr_{π′,π^*𝓕}` for finite locally free
  `π′ : X′ → X`.
- `coefficientTrace_baseChange`: formation commutes with base change along `Y′ → Y`.
- `coefficientTrace_stack`: the descended trace on a stack is independent of the flat atlas and
  satisfies the same laws.

*Needs:* AdicSpacesPartIII R3.8 (`AlgebraicGeometry.Scheme.Hom.finiteTrace`, `finiteTrace_comp_unit`,
`finiteTrace_comp`, `finiteTrace_baseChange`); Mathlib `Algebra.trace_algebraMap_of_basis`,
`Algebra.trace_trace`, `LinearMap.trace_baseChange`; SchemeAndStackFoundations Layer 1 (§1.1,
§1.22).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) for `π = id` and every `𝓕`, `Tr_{π,𝓕} = id_𝓕`.
- (computation) for `X = Spec R[t]/(t² − a) → Y = Spec R` and `𝓕 = O_Y²`, the coefficient trace
  sends `(1, t)` to `(2, 0)` and `(t, t²)` to `(0, 2a)`; it is not divided by the degree.
- (non-example) for the trivial cover `X = ⊔_{i=1}^{p} Y` over an `𝔽_p`-scheme, `Tr_{π,O}(1) = p = 0`;
  an operator defined by averaging over the fibre does not exist there, while the trace does.
- (non-example) for the normalization of a nodal curve over a field, `π` is finite but not flat, and
  no coefficient trace is defined by this construction.

### 12.2 The torsor-level description of the scalar expansion

Prove `ScalarFourierJacobi.torsorDescription`. On Lan's smooth good-prime PEL toroidal model over the
allowed Noetherian coefficient base `R`, a field or Dedekind domain, fix `k ≥ 0`, an `R`-module `M`,
a cusp label `(Φ, δ)` with abelian torsor `p : C_Φ → M^Z` over the finite étale cover of the
boundary moduli space, the character lines `Ψ_Φ(ℓ)` for `ℓ ∈ P_Φ^∨` and the boundary determinant
line `L_Φ`. ShimuraCompactifications §7.15's `HodgeLineFJ` is the scalar expansion
`AF(k, M) → [∏_ℓ Γ(M^Z, p_*Ψ_Φ(ℓ) ⊗ L_Φ^k ⊗_R M)]^{Γ_Φ}`, obtained by completed restriction along the
stratum, the Hodge-line identification and the homogeneous decomposition of the completed charts.
Construct the comparison `c_{ℓ,M} : p_*Ψ_Φ(ℓ) ⊗_R M → p_*(Ψ_Φ(ℓ) ⊗_R M)` of quasi-coherent modules
on `M^Z`, natural in `M` with identity and composition laws, compatible with the cusp-representative
transports and the `Γ_Φ`-action, and such that `Γ(M^Z, −)` of its target tensored with `L_Φ^k` is
the torsor-level module `Γ(C_Φ, Ψ_Φ(ℓ) ⊗ p^*L_Φ^k ⊗_R M)`, by adjunction and the projection formula
for the invertible `L_Φ^k`. Prove that `c_{ℓ,M}` is an isomorphism when `M` is flat over `R`, and,
for every `M`, when `R^i p_*Ψ_Φ(ℓ)` is locally free over `M^Z` for every `i ≥ 0`: the derived
projection formula gives `Rp_*(Ψ_Φ(ℓ) ⊗_R M) ≅ Rp_*Ψ_Φ(ℓ) ⊗^L_R M`, and local freeness kills the
Tor terms in its degree-zero cohomology. For `ℓ` with `R^{>0} p_*Ψ_Φ(ℓ) = 0` and `p_*Ψ_Φ(ℓ)` locally
free the second condition holds. The torsor-level description of the expansion is the identity
`Γ(c_{ℓ,M}) ∘ HodgeLineFJ^{(ℓ)} = FJ^{C,(ℓ)}`, where
`FJ^{C,(ℓ)} : AF(k, M) → Γ(C_Φ, Ψ_Φ(ℓ) ⊗ p^*L_Φ^k ⊗_R M)` is the coefficient of degree `ℓ` read on
the torsor charts: restrict `ω_tor^k ⊗_R M` to every finite boundary thickening, use the homogeneous
toric charts and the Hodge-line identification to extract the degree-`ℓ` section, and pass to the
inverse limit of thickenings; no tensor product is interchanged with an infinite product or inverse
limit. The family `FJ^C` is defined for every `M`, takes values in the full-stabilizer invariant
family of these modules with the fan's completion support, and its constant term is restriction to
the boundary stratum under the boundary Hodge-line identification; the coefficient modules of
§7.15 are identified with the torsor-level modules exactly where `c_{ℓ,M}` is bijective, and the
expansion principle of 12.3–12.10 is proved for `FJ^C` and inherited by `HodgeLineFJ` through the
identity above.

*Hypotheses.* `R` is a field or a Dedekind domain of good characteristic for the PEL datum, the
level is neat and `Σ` is smooth and projective. No flatness of `M` is assumed for `FJ^C`; the two
sufficient conditions for `c_{ℓ,M}` are the only base-change assertions made, and `HodgeLineFJ` is
used with §7.15's own construction.

*Source:* [LanPEL], Definition 7.1.1.1 and Lemma 7.1.1.5, pp.532–533, Lemmas 7.1.2.1–7.1.2.2 and
the composition (7.1.2.3), pp.534–535, whose last identification is the comparison `c_{ℓ,M}`, and
Propositions 7.1.2.8–7.1.2.13, pp.537–538; [LanHigher], equation (5.5), Proposition 5.6 and
Corollaries 5.8–5.9, pp.11–13.

The API:

- `ScalarFourierJacobi.comparison`: the map `c_{ℓ,M}`, with its naturality in `M`, its transport
  under cusp representatives and its `Γ_Φ`-compatibility.
- `ScalarFourierJacobi.comparison_flat`: `c_{ℓ,M}` is an isomorphism for `M` flat over `R`.
- `ScalarFourierJacobi.comparison_locallyFree`: `c_{ℓ,M}` is an isomorphism for every `M` when
  every `R^i p_*Ψ_Φ(ℓ)` is locally free.
- `ScalarFourierJacobi.torsorCoefficient`: the torsor-level coefficient `FJ^{C,(ℓ)}` and the
  identity `Γ(c_{ℓ,M}) ∘ HodgeLineFJ^{(ℓ)} = FJ^{C,(ℓ)}`.
- `ScalarFourierJacobi.torsorCoefficient_map`: naturality of `FJ^C` in `M` with identity and
  composition laws, cusp transport, independence of the cone and of the fan through the common
  boundary completion, and the constant-term identification.

*Needs:* 11.20 (`integralForms`); ShimuraCompactifications §0.8
(`TauCeti.Toric.Relative.torusEmbedding`), §0.11 (`TauCeti.Toric.Relative.stratumQuotientIso`),
§1.4 (`CuspLabel`), §1.5 (`CuspLabel.arithmeticStabilizer`), §4.10
(`ToroidalRefinement.cohomology_iso`), §6.1 (`SemiAbelianScheme`), §6.7 (`UniversalDegeneration`),
§7.3 (`IntegralToroidalModel`), §7.4 (`IntegralToroidalModel.formalCompletion`),
§7.15 (`HodgeLineFJ`); AdicSpacesPartIII F0;
SchemeAndStackFoundations §§1.1, 2.6 and 2.18 (quasi-coherent descent, higher direct images, derived
tensor products and the projection formula).
*Lean:* none; specified in the README only.

**Checks.**

- For `M = R/I`, including nonflat residue coefficients, the local section
  `q^n(du/u)^k ⊗ m` has torsor-level coefficient `m` at `n` and zero elsewhere.
- On the rank-one formal chart over `R/I`, `(1−q)⁻¹` has coefficient `1` in every degree;
  finite-support extraction or tensoring an infinite coefficient product cannot replace completion.
- For the tensor unit the constant term of `1` is `1`, and changing the cusp representative
  transports it by the actual boundary-line map; at `M = R` the comparison is the identity and the
  torsor-level coefficients are those of §7.15.
- (non-example) for an abelian scheme `p : A → Spec R` over a discrete valuation ring with
  uniformizer `ϖ` and a line bundle `Ψ` on `A` that is nontrivial of degree zero on the generic
  fibre and trivial on the special fibre, `p_*Ψ = 0`, since it is torsion-free with zero generic
  fibre, while `p_*(Ψ ⊗_R R/ϖ) = H⁰(A_0, O) = R/ϖ`; so `c_{R/ϖ}` is not surjective, `R¹p_*Ψ` is
  torsion rather than locally free, and neither sufficient condition applies. Tensoring a
  base-level coefficient module with a nonflat `M` therefore does not compute the torsor-level
  coefficient in general.

### 12.3 Left exactness of Hodge-section coefficient change

Prove `integralForms_coefficient_leftExact`. For a short exact coefficient sequence `0→N→M→Q→0` on the
supplied R-flat model, prove `0→AF(k,N)→AF(k,M)→AF(k,Q)` is left exact. Local freeness of the Hodge
coefficient and R-flatness on the atlas give exactness after tensoring; descend the quasi-coherent
sequence and take sections. Surjectivity onto `AF(k,Q)` is not asserted.

*Hypotheses.* The toroidal model X is flat over R and `omega_tor^k` is locally free over `O_X`, as
supplied by ShimuraCompactifications Layer 7 and by 5.10 and 11.20. Sections and tensor products are
taken on the actual algebraic stack or an equivalent descent presentation, not its coarse space.

*Source:* [LanPEL], First paragraph of the proof of 7.1.2.14, printed p. 539.

*Needs:* 12.2 (`ScalarFourierJacobi.torsorCoefficient`); 11.20 (`integralForms`); ShimuraCompactifications Layer 7 (§7.3 `IntegralToroidalModel`,
§7.4 `IntegralToroidalModel.formalCompletion`); SchemeAndStackFoundations Layer 1 (§1.22, §1.1);
Mathlib `Module.Flat` (tensoring with a flat module preserves injections); 5.3
(`canonicalExtension`); 11.1 (`classicalForms`).
*Lean:* none; specified in the README only.

**Checks.**

- `N=M` and `Q=0` recovers the identity inclusion.
- For the flat affine rank-one chart over Z, the coefficient sequence Z --2--> Z to Z/2 remains left
  exact.
- Dropping R-flatness is invalid: on Spec `F_p` over Z the locally free `O_X`-module `O_X` turns Z --p-->
  Z into the zero map. Local freeness over `O_X` alone is insufficient.

### 12.4 Left exactness of invariant coefficient families

Prove `FJCoefficient.invariantFamily_leftExact`. For the same short exact coefficient sequence,
prove left exactness of `0→G(N)→G(M)→G(Q)`, including the products over character degrees and full
stabilizer invariants. On each R-flat abelian-torsor chart use locally free tensoring and section
left exactness. Products have componentwise unique kernel lifts; equivariance and uniqueness make
those lifts invariant. Neither right exactness of invariants nor their commutation with filtered
colimits is used.

*Hypotheses.* Each `C_Phi` is flat over R and each character-Hodge coefficient sheaf `Psi_Phi(ell)`
tensor `L_Phi^k` is invertible on `C_Phi`. These geometric facts come from ShimuraCompactifications Layer 6
and Layer 7. The full stabilizer actions are R-linear, preserve the transported coefficient sequence, and
are the transported actions of 12.2 `ScalarFourierJacobi.torsorCoefficient`. The stabilizer need not be finite or
have invertible order.

*Source:* [LanPEL], 7.1.2.14, first paragraph and exact-row diagram on printed p. 539.

*Needs:* 12.2 (`ScalarFourierJacobi.torsorCoefficient`); ShimuraCompactifications Layer 7
(§7.3 `IntegralToroidalModel`, §7.4 `IntegralToroidalModel.formalCompletion`); ShimuraCompactifications Layer 1 (§1.4 `CuspLabel`,
§1.5 `CuspLabel.arithmeticStabilizer`); ShimuraCompactifications Layer 6 (§6.1 `SemiAbelianScheme`,
§6.7 `UniversalDegeneration`); SchemeAndStackFoundations Layer 1 (§1.22,
§1.1); Mathlib `Module.Flat` (tensoring with a flat module preserves injections).
*Lean:* none; specified in the README only.

**Checks.**

- A trivial `C_p`-action on `F_p` has its entire module as invariants, even though averaging by p is
  undefined.
- For the unipotent `C_p`-action on `F_p^2` with generator (a,b) sent to (a+b,b), the equivariant
  sequence 0 to `F_p` to `F_p^2` to `F_p` to 0 is exact, but the map on invariants to the final `F_p` is
  zero. This rejects a false right-exactness claim.
- Infinite degree products are allowed here, but their interchange with a filtered union is not
  inferred.

### 12.5 The prime-quotient coefficient case

Prove `FourierJacobi.injective_primeQuotient`. For a prime ideal p of the field or Dedekind base R,
including `p=0`, put `S=R/p`. Assume the chosen base-changed strata meet every irreducible component of
the reduced model `X_S` and the completed coefficient charts are compatible with this base change.
Then the joint expansion on `AF(k,S)` is injective. At neat level use ShimuraCompactifications Layer 7
(§7.10 `IntegralToroidalModel.strata_detect_geometricComponents`) with its good-prime regular base and
fan/no-self-intersection assumptions; non-neat coverage requires a separate branch or level-descent
comparison. Zero coefficients give zero completed sections, finite-stalk Krull separation gives zero
near the selected strata, and reducedness plus component detection gives global zero.

*Hypotheses.* The good-prime model of ShimuraCompactifications Layer 7 is smooth over the regular base R;
hence X and each residue-field model used here are reduced and locally Noetherian, with locally free
pulled-back Hodge line. ShimuraCompactifications Layer 7 supplies separated homogeneous coefficient extraction and
its identification with completion of the actual Hodge sheaf; SchemeAndStackFoundations
§§1.1, 1.22 supplies the passage through a flat atlas. Local adic separation of a finite stalk at a proper ideal is already a pinned Mathlib
theorem, and ordinary coherent-section detection near a closed subset is AdicSpacesPartIII F0
(sections near a closed subset). Use `AF(k,R/p) = Gamma(X_S,omega_S^k)` through the closed-base-change
sheaf identification. Do not replace this by `AF(k,R) tensor_R S` without a base-change theorem.

The base-change step compares finite thickenings first: `(P/I^(n+1)P)⊗_R S≃P_S/I_S^(n+1)P_S`. These
identifications commute with n and chart transport, so their inverse systems can be compared without
moving tensor past an arbitrary inverse limit. At a selected stratum point, the Noetherian finite
stalk is separated at its proper stratum ideal by Mathlib's existing Krull-intersection theorem. The
corresponding completion-detection theorem gives an open zero locus; reducedness and fibrewise
component coverage make it dense in each component. Carry this zero-locus argument through the
actual flat atlas, without requiring every affine atlas chart to meet a selected stratum.

*Source:* [LanPEL], 7.1.2.14(1), p. 539; 6.4.1.1(2)-(5), p. 520; 6.4.1.2, p. 523; [StacksKrull],
00IP, Lemma 10.51.4; [StacksStein], 0A18, Theorem 76.36.4 and Lemma 76.36.9 (also tag 0E0D); [EGAI],
Chapter I, Proposition 10.8.11 and proof, printed p. 197 (physical PDF 196).

*Needs:* 12.2 (`ScalarFourierJacobi.torsorCoefficient`); ShimuraCompactifications Layer 7
(§7.3 `IntegralToroidalModel`, §7.4 `IntegralToroidalModel.formalCompletion`, §7.10 `IntegralToroidalModel.strata_detect_geometricComponents`);
AdicSpacesPartIII F0 (`FormalScheme.completion`, completion of coherent sheaves, sections near a
closed subset, after EGA I (10.8.11)); SchemeAndStackFoundations Layer 1 (§1.22,
§1.1); Mathlib `Module.Flat` (tensoring with a flat module preserves injections);
Mathlib `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`; Mathlib `IsHausdorff.of_isLocalRing`; Mathlib
`AdicCompletion.of_injective`.
*Lean:* none; specified in the README only.

**Checks.**

- A nonempty stratum on a smooth connected component over a field detects a line-bundle section.
- Two disjoint smooth curves with all selected strata on only one component violate the detection
  hypothesis and admit an undetected section.
- For a general smooth R-scheme, total-space detection alone need not imply residue-fiber detection:
  Spec R and its open subscheme Spec R[1/p] provide the elementary warning. This example is not
  asserted to be a PEL boundary stratum or a counterexample to Lan's theorem.
- For `X=P1_R` with its two disjoint relative boundary sections, each whole boundary section meets the
  unique component of every geometric fiber. Removing the closed fiber from one section destroys
  fiberwise density although that open still meets the total component. This distinguishes the
  needed relative-stratum hypothesis from mere total-space density.
- At a Tate chart with `A=R[q]`, `I=(q)`, `P=A` and `S=R/p`, every finite-thickening comparison sends the
  class of `q^j` to the same class for `0<=j<=n`. It makes no assertion that tensor commutes with all
  inverse limits.
- For a nonzero module over `F₂`, completion at the unit ideal is zero and its canonical map is not
  injective. This rejects omitting the proper-ideal condition from the local finite-stalk argument.

### 12.6 Propagation through a coefficient extension

Prove `FourierJacobi.injective_of_extension`. For the two actual left-exact coefficient rows of
`0→N→M→Q→0`, injectivity of FJ on `AF(k,N)` and `AF(k,Q)` implies injectivity on `AF(k,M)`. Apply Mathlib's
short-complex monicity theorem to the natural expansion morphism; its first-row monomorphisms and
exactness are 12.3 and 12.4. Nonsplit coefficient extensions and torsion are allowed. Surjectivity
of the last global-section map is unnecessary.

*Hypotheses.* Use the exact section row, the monic first coefficient-family map, and the naturality
squares supplied by 12.3, 12.4 and 12.2 `ScalarFourierJacobi.torsorCoefficient`. Do not add a surjectivity assumption on `AF(k,M)` to
`AF(k,Q)`, or invert a coefficient characteristic or a stabilizer order.

*Source:* [LanPEL], The left-exact coefficient functors in the proof of 7.1.2.14, pp.539–540.

*Needs:* 12.2 (`ScalarFourierJacobi.torsorCoefficient`); 12.3
(`integralForms_coefficient_leftExact`); 12.4 (`FJCoefficient.invariantFamily_leftExact`); Mathlib
`CategoryTheory.ShortComplex.mono_τ₂_of_exact_of_mono`.
*Lean:* none; specified in the README only.

**Checks.**

- The nonsplit sequence 0 to Z/2 to Z/4 to Z/2 to 0 tests the nilpotent-torsion step.
- The argument still applies when the last section-row map is not surjective.
- With `N=0` or `Q=0` it agrees with naturality under the induced coefficient isomorphism.

### 12.7 Finite coefficients by a prime filtration

Prove `FourierJacobi.injective_of_finite`. If the prime-quotient geometric hypotheses hold for every
p, deduce FJ injectivity for every finitely generated R-module. Use the existing Noetherian
prime-filtration induction: zero coefficients, transport from a module linearly equivalent to R/p,
and propagation through a short exact coefficient sequence. Repeated prime factors, `R/pⁿ` and finite
nonfree projective coefficients are included. The prime filtration does not assert finite length,
and coefficient surjectivity is not section surjectivity.

*Hypotheses.* R is the indicated field or Dedekind domain, hence Noetherian. No
principal-ideal-domain or semilocal assumption is made. Use the existing Mathlib induction for any
commutative Noetherian R and Module.Finite R M. Its prime case is a finite module N together with a
linear equivalence to R/p, so preserve that form across module universes. No complete local
coefficient category is required.

*Source:* [StacksPrime], 00L0, Lemma 10.62.1; [LanPEL], 7.1.1.4 and the reduction in 7.1.2.14(1),
pp.532–533, 539–540; [MathlibPrime], `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`,
with its preceding RelSeries existence theorem, at the pinned Mathlib commit.

*Needs:* 12.5 (`FourierJacobi.injective_primeQuotient`); 12.6
(`FourierJacobi.injective_of_extension`); 12.2 (`ScalarFourierJacobi.torsorCoefficient`); Mathlib
`IsNoetherianRing.exists_relSeries_isQuotientEquivQuotientPrime`; Mathlib
`IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`.
*Lean:* none; specified in the README only.

**Checks.**

- The filtration of Z/4 by 0, 2(Z/4), Z/4 has two Z/2 factors and must be accepted although Z/4 is
  nonreduced as a ring.
- A nonprincipal invertible ideal over a Dedekind ring is covered as a finite module without
  asserting that it is free.
- The zero module has the empty filtration and an injective expansion map.

### 12.8 Joint injectivity at a component-detecting collection of cusps

Prove `FourierJacobi.expansionPrinciple`. In Lan's setting choose finitely many nonempty strata
whose union meets every irreducible component of X. Use ShimuraCompactifications §7.10 `IntegralToroidalModel.strata_detect_geometricComponents`
and §7.11 `IntegralToroidalModel.nonneat_descent` to relate this total-space hypothesis to the
prime-quotient detection used above, including non-neat descent. Then the torsor-level family `FJ^C_I` of 12.2 on `AF(k,M)` is injective for every `R`-module `M`, and
through the identity `Γ(c) ∘ HodgeLineFJ = FJ^C` so is ShimuraCompactifications §7.15's
`HodgeLineFJ_I` on `AF(k,M)` for every `M`, with no condition on `c`: a map whose composite with
`Γ(c)` is injective is injective. A section comes from a finitely
generated submodule `N⊂M` by qcqs section-colimit compatibility. Naturality and injection `G(N)→G(M)`
reduce its vanishing to the finite-coefficient theorem. There is no interchange of an infinite
coefficient product with a filtered colimit.

*Hypotheses.* The source's smooth proper good-prime PEL model, k nonnegative, and M an arbitrary
R-module. The finite collection is component-detecting in the source's sense. No claim is made that
any chosen single cusp detects all components. Use the actual qcqs stack section/filtered-colimit
comparison. No colimit theorem for the infinite Fourier-Jacobi coefficient product is assumed.

For an arbitrary M, lift a section to `AF(k,N)` for a finite submodule N. If its expansion becomes
zero over M, use the injective coefficient-family map `G(N)→G(M)` to make it zero over N and apply
finite-coefficient injectivity. Only the section functor commutes with this colimit; no
colimit/product identity is needed for G.

*Source:* [LanPEL], 7.1.2.14(1), proof, and the module reduction in 7.1.1.4, pp.532–533, 539–540;
[StacksColimit], 0GQZ, Lemma 103.13.5, `G=O_X`.

*Needs:* ShimuraCompactifications §7.10 (`IntegralToroidalModel.strata_detect_geometricComponents`),
§7.11 (`IntegralToroidalModel.nonneat_descent`); 12.7 (`FourierJacobi.injective_of_finite`); 12.2 (`ScalarFourierJacobi.torsorCoefficient`); ShimuraCompactifications Layer 7
(§7.3 `IntegralToroidalModel`,
§7.4 `IntegralToroidalModel.formalCompletion`); 12.4 (`FJCoefficient.invariantFamily_leftExact`); 11.20 (`integralForms`);
SchemeAndStackFoundations Layer 1 (§1.22, §1.1); Mathlib `Module.Flat`
(tensoring with a flat module preserves injections); 11.1 (`classicalForms`); 11.19
(`qcqsSectionsColimit`).
*Lean:* none; specified in the README only.

**Checks.**

- On the disjoint union of two proper connected curves, expansion at a cusp on only one component
  does not detect a section supported on the other.
- The nonsplit prime-filtration step covers `R/p^2`; geometric pointwise vanishing alone does not.
- For `M=R[1/p]/R`, each finite set of elements lies in a finitely generated torsion submodule, so the
  same argument applies.
- Product/colimit warning: over a field, for M the direct sum of countably many copies of the field,
  the sequence of distinct basis vectors in the product `M^N` does not lie in `N^N` for any
  finite-dimensional submodule N. This rules out the unused interchange of these two operations.

### 12.9 Recognition of a coefficient submodule from expansions

Prove `FourierJacobi.coefficientRecognition`. For `M₁⊂M` and the same detecting cusps, a section in
`AF(k,M)` comes from `AF(k,M₁)` exactly when every chosen expansion lies in the corresponding image of
the invariant coefficient family with `M₁` coefficients; the family is the torsor-level one of 12.2,
and the same holds for `HodgeLineFJ` and the base-level family, for every `M₁ ⊂ M`, by the composite
identity `Γ(c) ∘ HodgeLineFJ = FJ^C` and the naturality of `c` and of `HodgeLineFJ` in the
coefficient module. Map the section to `M/M₁`, use naturality and
injectivity for that quotient, then the kernel/image equality of the AF row. The quotient need not
be finite or flat, so the arbitrary-coefficient theorem is essential.

*Hypotheses.* The standing good-prime PEL and component-detection hypotheses. Use the geometric
coefficient functors and the inclusion M1 into M; membership is in their images, not an informal
statement about scalar entries.

*Source:* [LanPEL], 7.1.2.14(2) and its exact-row diagram, pp.539–540.

*Needs:* 12.8 (`FourierJacobi.expansionPrinciple`); 12.2 (`ScalarFourierJacobi.torsorCoefficient`); 12.3
(`integralForms_coefficient_leftExact`); 12.4 (`FJCoefficient.invariantFamily_leftExact`).
*Lean:* none; specified in the README only.

**Checks.**

- For `M1=M` the conclusion is automatic.
- For `M1=0` it reduces to joint injectivity.
- For `M=R[1/p]` and `M1=R`, the quotient is torsion: injectivity only for torsion-free coefficients is
  inadequate for this application.

### 12.10 Cuspidality from boundary restrictions

Prove `FourierJacobi.cusp_iff_boundaryRestriction`. For a neat smooth toroidal model with reduced
relative normal-crossings boundary D, suppose the boundary coefficient sequence remains exact after
tensoring with the chosen M. The image of `Γ(X,ω_tor^k(−D)⊗_R M)` consists exactly of sections
restricting to zero on D. If the boundary charts detect that restriction, this is equivalent to
vanishing of the required constant terms at all proper boundary labels. Over a nonreduced base
geometric-point vanishing is insufficient, and a single maximal-cusp constant term does not replace
all boundary restrictions.

*Hypotheses.* Neatness, smoothness and the stated relative normal-crossings boundary; use Layer 5's
actual subcanonical extension. For nonflat M, retain the relative flatness/exactness checks of the
boundary sequence. No general-coarse-space vector-bundle claim is included.

*Source:* [LanIntro], 4.2.7, printed p. 50.

*Needs:* 11.20 (`integralForms`); 12.2 (`ScalarFourierJacobi.torsorCoefficient`); ShimuraCompactifications Layer 7
(§7.3 `IntegralToroidalModel`,
§7.4 `IntegralToroidalModel.formalCompletion`); ShimuraCompactifications Layer 6 (§6.1 `SemiAbelianScheme`,
§6.7 `UniversalDegeneration`); 5.4 (`subcanonicalExtension`); 11.2 (`cuspForms`).
*Lean:* none; specified in the README only.

**Checks.**

- On a one-variable formal chart, divisibility by q is equivalent to zero constant coefficient.
- A higher-dimensional boundary coefficient may be a nonzero form on a lower-dimensional boundary
  even when a scalar constant at a deeper cusp is zero.
- Koecher extension of sections does not force their boundary restriction to vanish.

### 12.11 Geometric Hecke operators on classical sections

Construct `ClassicalHecke.operator`. For an admissible prime-to-characteristic g let `K_g=K∩gKg⁻¹` and
use `X_K←p₁X_Kg→p₂X_K`. On compatible toroidal refinements the actual coefficient realization gives
`θ_g:p₂*E→p₁*E`. Define `H_g=tr_p₁ θ_g p₂*` on `Γ(X_K,E⊗_R M)`, then `T_g=ν(g)H_g` for the specified
K-bi-invariant multiplicative unit-valued character `ν`. Trace is the coefficient trace of 12.1
transported through the supplied toric-refinement comparison. Prove independence of representatives
and refinement, coefficient-map compatibility and preservation of subcanonical sections using the
reduced-boundary transport.

*Hypotheses.* Use actual bundle sections, including coefficients inside the sheaf; `Γ(E)⊗M` is not
substituted. p1 is finite locally free on a compatible intermediate model; a further fan refinement
can be proper rather than finite. Its coefficient-sensitive pushforward comparison is required. `θ_g`
uses the right-translation and isogeny convention; `ν` is part of the level/weight normalization, not
division by every correspondence degree.

*Source:* [LanPEL], 6.4.3.1–6.4.3.4, pp.527–530; [Diamond22], §6.1, weight/level pullback
convention, p.23; [BCGP], §1.8, pp.17–18.

The API:

- `ClassicalHecke.operator`: The R-linear composite `ν(g)tr_p1 θ_g` `p2*` on the actual section module.
- `ClassicalHecke.operator_one`: The identity correspondence with `ν(1)=1` acts as identity.
- `ClassicalHecke.coefficient_map`: An R-linear coefficient map `M→N` commutes with `T_g`, by
  coefficient-compatible pullback, trace and `θ_g`.
- `ClassicalHecke.refinement`: Transport across the Layer 5 section comparison along a common fan
  refinement intertwines `T_g`, with identity and composition laws.

*Needs:* TauCetiRoadmap.AdelicAlgebraicGroups §4.5 (*Hecke correspondences*,
*Degree of a Hecke correspondence*); 5.10 (`integralLeviCoefficient`); ShimuraCompactifications Layer 4
(§4.10 `ToroidalRefinement.cohomology_iso`, §4.9 `ToroidalRefinement.pushforward_boundaryIdeal`, §4.1 `ToroidalRefinement`,
§4.4 `ToroidalRefinement.choice_comparison`, §4.3 `ToroidalHeckeSpan`); 11.20 (`integralForms`); SchemeAndStackFoundations Layer 1
(§1.22); Mathlib `Module.Flat` (tensoring with a flat module preserves injections);
Mathlib `Algebra.trace_algebraMap_of_basis`; 3.1 (`automorphicVectorBundle`); 3.8
(`coefficientTensorHecke`); 1.10 (`principalHeckePullback`); 5.3 (`canonicalExtension`); 5.4
(`subcanonicalExtension`); 5.6 (`fanIndependentSections`); 6.4
(`generalBoundaryFunctoriality`); 11.1 (`classicalForms`); 11.2 (`cuspForms`); 12.1
(`coefficientTrace`); 11.15 (`ramifiedHilbertLine`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The identity correspondence acts as identity on canonical
  and subcanonical sections.
- (computation) For a finite-free degree-d chart and the trivial
  bundle, the raw operator on 1 is d, not 1; the normalized value is `ν(g)d`.
- (compatibility) Over C, after the imported modular
  comparison and correct coset orientation, GL2 `det⁻¹`-scaled isogeny pull-identify-trace agrees with
  the existing HeckeRing.GL2.heckeRingHomCharSpace action; at an unramified prime its coefficients
  have the character-weighted `ℓ^(k−1)` term. At weight zero, `ℓ=2` gives `3/2`.
- For the same modular normalization at `ℓ=3`, the value is `4/3`; the constant `3/2` fails.
- At `ℓ=5` the same normalization gives `6/5`, retaining the degree `ℓ+1` and its `ℓ⁻¹` factor.

### 12.12 Convolution law for the geometric Hecke action

Prove `ClassicalHecke.convolution`. With these correspondence, coefficient-cocycle,
trace/base-change and multiplicative-normalization hypotheses, extend `[KgK]↦T_g` to a unital ring
homomorphism from the existing integral Hecke ring to `End_R Γ(X_K,E⊗_R M)`. Its action restricts to
cusp sections. Compare the inverse/right-coset orientation with HeckeCosetModule convolution and
retain the integer multiplicities from the correspondence decomposition.

*Hypotheses.* Require the full double-coset fibre-product/Mackey decomposition, not a false
Cartesian square for an arbitrary normal finer level. Coefficient traces satisfy composition and
finite-flat base change; normalization `ν` is multiplicative and bi-K-invariant.

*Source:* [BCGP], §1.8, Hecke conventions, pp.17–18; [Diamond22], §6.1, p.23.

*Needs:* 12.11 (`ClassicalHecke.operator`); TauCetiRoadmap.AdelicAlgebraicGroups §4.5 (*Cartesian
squares of level maps*, with its hypothesis `U′L = U`); Tau Ceti
`HeckeCosetModule.instRingHeckeRing`; Tau Ceti `HeckeRing.GL2.heckeRingHomCharSpace`;
SchemeAndStackFoundations Layer 1 (§1.22); Mathlib `Module.Flat` (tensoring with a
flat module preserves injections); 12.1 (`coefficientTrace`).
*Lean:* none; specified in the README only.

**Checks.**

- The identity coset maps to identity and a sum maps to the sum of operators.
- In the good GL2 prime case the transported formula recovers the existing analytic convolution
  action, including its character term.
- A normalization chosen by dividing each coset by its degree need not be a multiplicative
  character; the construction does not silently permit it.

### 12.13 Hecke action at non-neat level

Prove `ClassicalHecke.nonNeatDescent`. For a normal neat K′⊲K with finite quotient `Γ`, identify
sections of the actual equivariant coefficient on `[X_K′/Γ]` with `Γ(X_K′,E⊗_R M)^Γ`. Construct the
K-Hecke action on this equalizer using the `K_g` correspondence and common neat covers of both legs.
Prove stability, independence of cover and agreement with stack pull-identify-trace. The AdelicAlgebraicGroups §4.5
Cartesian comparison requires its `U′L=U` hypothesis; normality of a chosen cover alone does not
supply that square or its double coset.

*Hypotheses.* The quotient means the stack with its bundle action; no coarse-space vector bundle
descent is assumed. No inversion of `|Γ|` is required for the equalizer. Hecke compatibility uses the
refined correspondence and Mackey sum, not restriction of a single K′-double-coset operator.

*Source:* [Diamond22], §6.1, non-small U and normal fine U′, p.23; §6.2, normal-level invariants
argument immediately before Proposition 6.2.1, p.24; [LanPEL], 7.1.2.6–7.1.2.8, pp.536–537.

*Needs:* 12.11 (`ClassicalHecke.operator`); 12.12 (`ClassicalHecke.convolution`);
TauCetiRoadmap.AdelicAlgebraicGroups §4.5 (*Cartesian squares of level maps*, with its hypothesis
`U′L = U`); SchemeAndStackFoundations Layer 1 (§1.1, §1.22);
ShimuraCompactifications Layer 4 (§4.1 `ToroidalRefinement`, §4.4 `ToroidalRefinement.choice_comparison`, §4.9 `ToroidalRefinement.pushforward_boundaryIdeal`,
§4.10 `ToroidalRefinement.cohomology_iso`).
*Lean:* none; specified in the README only.

**Checks.**

- For the trivial action of `C_p` on `F_p`, invariants are `F_p`, while the group sum is zero.
- For the unipotent `C_p` action on `F_p²`, taking invariants does not preserve the surjection to the
  second-coordinate quotient. The proof uses only the equalizer, not exactness of invariants.
- Do not assume `K′∩K_g=K′∩gK′g⁻¹`; AdelicAlgebraicGroups §4.5’s Cartesian theorem requires its additional product
  condition.

### 12.14 Tate and analytic q-expansion comparison

Prove `FourierJacobi.modular_qExpansion_comparison`. Specialize rank-one FJ to R15.1's Tate
q-expansion and its analytic comparison with UpperHalfPlane.qExpansion h at `q=exp(2πiτ/h)`, using the
same differential frame. At full level `n≥3` the family of AlgebraicModularFormsAndSerreWeights R15.1
is `Tate(qⁿ)` over `ℤ[1/n,ζ_n][[q]]`, with Kodaira–Spencer sending the square of the invariant
differential to n dq/q. Import the all-component integral principle, cusp exact sequence and
geometric modular Hecke operators from R15.2. Compare their normalization with the existing analytic
Hecke action.

*Hypotheses.* Match the selected cusp, width h>0 in the actual subgroup strict periods, roots of
unity and descent data. Levels 1 and 2 use the stack or rigidifying-cover descent of R15.1. One
infinity constant detects cuspidality only in the full modular group case already proved in Mathlib.

*Source:* [LanPEL], 7.1.2.1–7.1.2.4, pp.534–535; [LanIntro], §4.2.7, pp.49–50.

*Needs:* 12.2 (`ScalarFourierJacobi.torsorCoefficient`); 12.11
(`ClassicalHecke.operator`); AlgebraicModularFormsAndSerreWeights Layer 1 (*Geometric modular forms*,
*All-weight analytic comparison*); AlgebraicModularFormsAndSerreWeights Layer 2 (*The q-expansion
principle*, *Integral geometric Hecke operators*, *The equivariant cuspidal sequence*); Mathlib
`UpperHalfPlane.qExpansion`; Mathlib `ModularForm.qExpansion_injective`; Mathlib
`ModularForm.isCuspForm_iff_coeffZero_eq_zero`; Tau Ceti `HeckeRing.GL2.heckeRingHomCharSpace`;
TauCetiRoadmap.ModularForms Layer 2 (`heckeRingHomCharSpace`).
*Lean:* none; specified in the README only.

**Checks.**

- Retain n dq/q at `Tate(q^n)`; replacing du/u with a base differential loses the convention.
- The local monomial `q^r(du/u)^k` has coefficient 1 in degree r and 0 elsewhere; this is a local
  chart test, not a global existence claim.
- Import the modular principle for one cusp per component and all-cusp cuspidality; analytic
  injection alone supplies neither statement over torsion coefficients.

### 12.15 Fourier–Jacobi expansion with vector coefficients

Construct `VectorFourierJacobi.expansion`. On Lan's neat good-prime PEL model over a Noetherian
allowed coefficient algebra R, let W be a finite projective representation of the actual Levi.
Import Ecan(W) and its boundary pullback identification with a locally free `E₀(W)` on the abelian
torsor C. For any M define `degree-ℓ` coefficients `Γ(C,Ψ(ℓ)⊗E₀(W)⊗_R M)` and extract them by completed
restriction. Keep the completion support and full stabilizer transports before taking invariants. In
general characteristic zero use 6.2 `generalBoundaryCoefficientComparison`;
ShimuraCompactifications §5.1 supplies its underlying descended geometric maps. The boundary filtration on C need not descend to its
stabilizer quotient.

*Hypotheses.* The PEL bundle W is finite projective and the fan smooth/projective as in Lan Higher
§2; arbitrary infinite-dimensional or p-adic analytic representations are not included. The
degree-zero coefficient module is `Γ(C,Ψ(ell)⊗E0⊗M)`. Definition 5.10 also treats higher cohomology,
which is not replaced here by a degree-zero product. E0’s filtration is on C. Its graded pieces
descend locally over the lower base, but the whole filtration need not descend through the
stabilizer quotient.

*Source:* [LanHigher], Author-hosted preprint, Proposition 5.6 and proof, pp.11–13; Remark 5.7,
p.13; [LanHigher], Author-hosted preprint, Corollaries 5.8–5.9 and Definition 5.10, p.13; [Milne90],
VII.4, Conjecture 4.1, p.102.

The API:

- `VectorFourierJacobi.expansion`: Given the actual finite-projective representation bundle and its
  completed boundary identification, return the R-linear vector expansion into the full-stabilizer
  invariant family of sections of `Ψ(ell)` tensor E0(W) `tensor_R M`.
- `VectorFourierJacobi.coefficient`: Extract the degree-ell section of `Ψ(ell)⊗E0(W)⊗M` from the
  completed boundary restriction.
- `VectorFourierJacobi.coefficient_map`: An equivariant R-linear representation map `W→W′` and a
  coefficient map `M→M′` induce commuting degreewise maps, respecting identities and composition.
- `VectorFourierJacobi.transport`: A cusp transport moves the lattice degree, `Ψ` and E0 together and
  intertwines extraction.
- `VectorFourierJacobi.determinant`: The determinant-Hodge representation specializes to the
  torsor-level scalar coefficients of 12.2, under Layer 5’s supplied boundary bundle isomorphism.
- `VectorFourierJacobi.refinement`: The canonical section comparison for a common fan refinement
  intertwines vector expansions and has its cocycle law.

*Needs:* 12.2 (`ScalarFourierJacobi.torsorCoefficient`); 5.10
(`integralLeviCoefficient`); ShimuraCompactifications §§4.9 and 4.10 (`ToroidalRefinement.pushforward_boundaryIdeal`,
`ToroidalRefinement.cohomology_iso`); 11.20 (`integralForms`); ShimuraCompactifications §5.1
(`ToroidalCanonicalModel.general_functorial`); ShimuraCompactifications §§6.1 and 6.7 (`SemiAbelianScheme`,
`UniversalDegeneration`); 3.1 (`automorphicVectorBundle`); 3.3
(`leviHighestWeightConvention`); 5.3 (`canonicalExtension`); 5.1 (`boundaryCoefficientChart`);
6.1 (`generalCanonicalExtension`); 6.2
(`generalBoundaryCoefficientComparison`, for general data); 11.1 (`classicalForms`).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For `W=0` or `M=0` every coefficient and
  expansion is zero.
- (computation) On a trivial rank-two local coefficient
  bundle and rank-one chart, `q^n(v1,v2)` has vector coefficient (v1,v2) at n and zero at other
  degrees.
- (compatibility) For the determinant-Hodge
  representation giving `ω^k` the expansion equals the scalar map after the actual boundary-line
  identification.
- (non-example) on the rank-one formal chart `R[[q]]` over a
  nonzero ring, `(1 − q)⁻¹` has coefficient `1` in every degree; a coefficient target with finite
  support loses valid completed sections.
- (non-example) on an affine toric surface the origin
  completion of `k[x, y]` is `k[[x, y]]` and the completion of the face chart `D(y)` along `x = 0`
  is `k[y, y⁻¹][[x]]`; no ring map between them extends the face immersion, since `1 − y` is a unit
  in `k[[x, y]]` but its constant coefficient is not a unit in `k[y, y⁻¹]`. Cone expansions are
  compared through the common boundary completion and its maps to the stratum completions.
- (non-example) for the trivial action of the cyclic group of
  order `p` on `𝔽_p` the invariants are all of `𝔽_p`; a construction that multiplies by the group
  sum or divides by `p` does not give the invariant coefficient family.

### 12.16 Expansion principle for locally free automorphic coefficients

Prove `VectorFourierJacobi.expansionPrinciple`. Let R be Noetherian and X qcqs smooth over R in the
supplied setup. Require finite-rank locally free Ecan, R-flat abelian-torsor charts with locally
free `E₀`, the actual formal graded comparison/descent, and finitely many strata meeting every
irreducible component of `X_(R/p)` for each prime p. Then joint vector FJ is injective for every
R-module M and recognizes images from `M₁⊂M`. Its boundary-zero criterion identifies Esub sections
when the relative boundary tensor sequence is exact. Use prime filtrations, the two left-exact rows
and qcqs colimits as in the scalar proof.

*Hypotheses.* The component condition is fibrewise after every prime reduction, including the zero
prime when present; total-model density alone is not used as this hypothesis. Use the sheaf colimit
theorem on qcqs stacks via Layer 1, or schemes at neat level. Products of coefficient modules are not
asserted to commute with filtered colimits. This is a derived vector-bundle extension of Lan’s
scalar argument, with the formal identification from Higher Koecher’s principle; it is not claimed
as a literal statement of either paper.

*Source:* [LanPEL], Proposition 7.1.2.14, pp.539–540; [LanHigher], Author-hosted preprint,
Proposition 5.6, p.11.

*Needs:* 12.15 (`VectorFourierJacobi.expansion`); 12.2 (`ScalarFourierJacobi.torsorCoefficient`); 12.3
(`integralForms_coefficient_leftExact`); 12.4 (`FJCoefficient.invariantFamily_leftExact`); 12.7
(`FourierJacobi.injective_of_finite`); 12.9 (`FourierJacobi.coefficientRecognition`); 12.10
(`FourierJacobi.cusp_iff_boundaryRestriction`); AdicSpacesPartIII F0 (sections near a closed subset,
after EGA I (10.8.11)); SchemeAndStackFoundations Layer 1 (§1.1,
§1.22); ShimuraCompactifications Layer 4 (§4.10 `ToroidalRefinement.cohomology_iso`,
§4.9 `ToroidalRefinement.pushforward_boundaryIdeal`); 5.10 (`integralLeviCoefficient`); 11.20 (`integralForms`); 5.3
(`canonicalExtension`); 5.4 (`subcanonicalExtension`); 11.1 (`classicalForms`); 11.2 (`cuspForms`);
11.19 (`qcqsSectionsColimit`).
*Lean:* none; specified in the README only.

**Checks.**

- `W=det^k` recovers the scalar principle with the same component and coefficient hypotheses.
- A rank-two direct sum is detected component by component; the theorem does not collapse
  coefficients to a scalar.
- The nonsplit Z/4 extension is included. The Iwahori Hilbert special fibre with a component
  disjoint from all cusps fails the required hypothesis.

### 12.17 Hilbert cusp q-expansions and coefficient lines

Construct `HilbertQExpansion.map`. Let `F≠ℚ` be totally real, p possibly ramified, O the valuation
ring of a sufficiently large p-adic field with embedding set `Θ`, and `U=U^p GL₂(O_F,p)`. For a
Noetherian O-algebra R and integer vectors (k,m), require `χ_(k+2m),R` to be trivial on `O_F×∩U`. Use
the actual ramified splitting-model line `A_(k,m)` and `M_(k,m)(U;R)=Γ(Y,A)=Γ(Ymin,j_*A)`. For cusp
data `0→I→H→J→0` with polarization and level, set `Λ=d_F⁻¹I⁻¹J`. Choose fine prime-to-p `N≥3`, `ζ_N∈O` and a
splitting of H. Its coefficient line is `D_(k,m),c=⊗_θ(I⁻¹)_θ^{kθ}⊗(d_F(IJ)⁻¹)_θ^{mθ}`. Define the
expansion into completed line-valued series indexed by `N⁻¹Λ_+∪{0}`; prove splitting, representative
and fine-level transport with the actual unit action. The minimal pushforward need not be locally
free.

*Hypotheses.* All the weight, level and trivial-unit-character conditions are part of the
definition; `p=2` and ramified p are not discarded. The ramified Pappas–Rapoport splitting model and
its automorphic line are 7.1 and 11.15, and the Hilbert cusp
geometry and semi-abelian coefficient comparison are 7.3–7.5. The series includes zero and totally positive degrees in
the stated fractional lattice; the coefficient line and unit action cannot be replaced by a naked
scalar monoid algebra.

*Source:* [Diamond22], §6.1 and §6.2, pp.23–25.

The API:

- `HilbertQExpansion.map`: The R-linear formal restriction `q_c` into the coefficient-line series in
  the specified fractional positive lattice.
- `HilbertQExpansion.coeff`: Extract the `D_c⊗R` coefficient of `t∈N⁻¹Λ_+∪{0}`, including zero.
- `HilbertQExpansion.transport`: The canonical lattice/line isomorphism for a cusp representative or
  splitting change intertwines the transformed series; transports compose.
- `HilbertQExpansion.coefficient_map`: A Noetherian O-algebra map `R→R′` commutes with each
  coefficient after base change of the actual form.
- `HilbertQExpansion.fineLevel`: Restriction to a fine U(N) and any cusp above c gives the same
  expansion after the canonical line/lattice identifications.

*Needs:* 7.3–7.5 (ramified boundary model, line-valued formal charts and
unit descent); 7.1–7.2 (open filtration and cusp data);
11.11–11.15 (weights, fields, unit characters and actual ramified line).
*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) The zero form has zero coefficient in every degree; over
  the zero coefficient ring all forms and coefficients vanish.
- (computation) On a chosen formal cusp chart and
  coefficient-line trivialization, `q^t d` has coefficient d at t and zero elsewhere; no global form
  or unit invariance of this local monomial is asserted.
- (non-example) A family supported at a positive t moved to a
  different degree by a cusp unit, with nonzero coefficient only at t, is not invariant unless its
  full transported orbit satisfies the unit relation. It cannot be declared the expansion of a
  descended form.

### 12.18 Hilbert q-expansion principle

Prove `HilbertQExpansion.expansionPrinciple`. In this prime-to-p Hilbert setting, take cusps S
meeting every connected component of Ymin, equivalently surjecting onto `F_+×\A_F,f×/det(U)`.
Diamond's `q_S` is injective. For a Noetherian O-subalgebra `R′⊂R`, coefficients in `D_c⊗_O` R′ at every
`c∈S` recognize a form over R′. Use 7.5–7.6 for the actual formal charts and detection on every relevant
geometric residue component, then 12.5–12.9's finite-module devissage on those charts. For general U descend from a normal fine cover by invariants. General Iwahori special
fibres can have irreducible components without cusps, so this detection principle does not extend to
them.

*Hypotheses.* Retain the weight/unit condition over both rings and the exact prime-to-p level U. The
determinant surjectivity is the source’s component condition, not merely the choice of one
representative in a polarization class. The smooth-proper Stein argument in 7.6 applies on a fine
prime-to-`p` splitting compactification. Descent from the normal fine cover uses
left exactness of invariants and a faithful coefficient extension, not smoothness
of a coarse quotient or exactness of its invariant functor.

*Source:* [Diamond22], Proposition 6.2.1 and following Iwahori warning, p.24.

*Needs:* 12.17; 7.5–7.6 (completed coefficient descent and fibrewise cusp
detection); 12.5–12.9 (prime quotients, extensions, finite modules, filtered colimits
and coefficient recognition), 12.4 (left exact invariants);
HilbertModularVarietiesAndShimuraCurves H2–H3; SchemeAndStackFoundations Layer 1
(§1.1, §1.22).
*Lean:* none; specified in the README only.

**Checks.**

- A set of infinity cusps covering the determinant classes gives an injective map.
- Coefficients in `R′=O` inside its fraction field detect the corresponding integral form in the
  stated setup.
- For U0(P) the source explicitly warns that components may contain no cusp, so the same criterion
  is not available.

### 12.19 Hilbert cusp forms and all cusp constants

Prove `HilbertQExpansion.cusp_iff_constantTerms`. Define the Hilbert cusp space as the kernel of the
product of constant-term maps over all cusps, with each constant in its actual line `D_c⊗_O R` and
cusp-unit invariants. Under the canonical/subcanonical comparison and exact boundary tensor sequence
this equals the image of `Γ(Ytor,A_(k,m)(−D)⊗_O R)`. Constants are independent of the splitting. In
§6.3's characteristic-zero or O-flat setting a nonparallel pair `(kθ,mθ)` has zero invariant constants
and every form is cuspidal; no such assertion is made for arbitrary torsion coefficients.

*Hypotheses.* Use every required boundary component and its unit/line action. One infinity
coefficient at arbitrary level is insufficient. 7.5 supplies the precise reduced boundary ideal and
tensor exactness on the ramified toric cover before taking invariants; Koecher extension does not replace the cusp ideal.

*Source:* [Diamond22], §6.3, pp.25–26.

*Needs:* 12.17; 7.3–7.5 (actual canonical extension, reduced boundary ideal
and flat boundary sequence); 5.4 (subcanonical convention); 11.15;
12.4 and 12.10 (left exact descent and the all-boundary restriction criterion).
*Lean:* none; specified in the README only.

**Checks.**

- At all cusps a local `q^t d` with t strictly positive has zero constant; a local constant d has its
  actual `D_c` value.
- The source’s nonparallel flat-coefficient case makes the cusp and full section spaces equal;
  torsion coefficients require rechecking the character ideal.
- No automatic cusp assertion follows merely because the Hilbert minimal boundary has codimension
  greater than one.

### 12.20 Hecke action on Fourier–Jacobi coefficients

Prove `ClassicalHecke.expansion_compat`. Complete the actual Hecke correspondence at its cusps and
define the coefficient operator `H_g^FJ` by its lattice transport, coefficient-bundle identification
and finite trace. Prove `FJ∘T_g=ν(g)H_g^FJ∘FJ`, compatible with coefficient change and refinement. At
a good modular `ℓ∤N` this becomes `b_n=a_(ℓn)+χ(ℓ)ℓ^(k−1)a_(n/ℓ)`, including `n=0` and with the second
coefficient zero if `ℓ∤n`. In Diamond's normalized Hilbert coefficients, for `v∤np` use
`r_m^t(T_v f)=r_m^(ϖ_v t)(f)+Nm(v)r_m^(ϖ_v⁻¹t)(S_v f)`; for `U₁(n)` and `v|n` omit the second term. Keep the
coefficient-line/χ_m normalization and actual central correspondence `S_v`.

*Hypotheses.* Require formal trace/base-change and actual degree/cusp maps from ShimuraCompactifications Layers 4 and 6; ordinary
toric inclusions alone do not give them. The modular geometric normalization requires `ℓ` invertible
and the source’s good-prime hypotheses. Diamond’s displayed formulas use primes outside p; no saving
trace or `U_p` at p is inferred. Retain the different cusp/component t in the Hilbert formula and its
character normalization.

*Source:* [Diamond22], Proposition 6.5.1, equation (6.1) and Remark 6.5.2, pp.27–29; [LanPEL],
5.4.3.8–5.4.3.10 and 6.4.3, pp.438–439 and 527–530.

*Needs:* 12.11 (`ClassicalHecke.operator`); 12.13 (`ClassicalHecke.nonNeatDescent`); 12.14
(`FourierJacobi.modular_qExpansion_comparison`); 12.17 (`HilbertQExpansion.map`); 12.15
(`VectorFourierJacobi.expansion`); ShimuraCompactifications Layer 4 (§4.1 `ToroidalRefinement`,
§4.4 `ToroidalRefinement.choice_comparison`, §4.9 `ToroidalRefinement.pushforward_boundaryIdeal`, §4.10 `ToroidalRefinement.cohomology_iso`);
ShimuraCompactifications Layer 6 (§6.1 `SemiAbelianScheme`, §6.7 `UniversalDegeneration`);
7.3–7.5 (the actual ramified level/isogeny maps and completed coefficient transport); AlgebraicModularFormsAndSerreWeights Layer 2 (*Integral
geometric Hecke operators*); Tau Ceti `HeckeRing.GL2.twistedHeckeSlashSum_diagCosetGamma0_of_prime`.
*Lean:* none; specified in the README only.

**Checks.**

- For a local modular sequence supported in degree r and n not divisible by `ℓ`, only the `a_(ℓn)` term
  contributes; when `ℓ|n` the second term has `χ(ℓ)ℓ^(k−1)`.
- At `n=0` the good modular operator gives `(1+χ(ℓ)ℓ^(k−1))a_0`; this also tests the normalization on
  constant weight-zero forms.
- Over `R/p²` at `ℓ≠p`, coefficient change and the normalized operator commute; reduction at p does not
  erase a missing integral trace construction.
- Higher-rank coefficients move through abelian-torsor sections, rather than being scalar Fourier
  coefficients.

### 12.21 Classical algebraic bundles in the Hodge–Tate coefficient functor

Prove `SiegelHT.classicalVB_equivariance`. Import Layer 11's `μ`-normalized classical `VB⁰` identification for
finite-dimensional algebraic M-dominant `L_κ`, neat tame `K^p` and a sufficiently large p-adic field E.
Compare coherent level cohomology with `colim_{K_p}RΓ(X_KpK^p,ω^κ_Kp)`, a complex of smooth admissible
`G(ℚ_p)`-representations, with the corresponding normalization. Give the subcanonical version using
the actual boundary ideal, and compatibility with level maps, prime-to-p Hecke maps and fan changes
through common refinements. For `GSp₄` the `(1,0;−1)` check gives `ω_A(−1)⊗O^sm`. 10.8 constructs the functor and proves its finite-dimensional descent by
function descent on the actual tower, and identifies its derived cohomology with this colimit.

*Hypotheses.* The bundle is finite-dimensional and algebraic, not a locally analytic Coleman
coefficient. Retain the `μ` normalization; §4.8 uses untwisted coherent bundles and applies its Tate
twists separately. Use only 10.8's finite-algebraic subcategory and retain its Tate action.

*Source:* [BCGP], §§4.6.1–4.6.2, pp.81–82; §§4.5.17–4.5.22 for refinement context.

*Needs:* 10.6–10.8 (tower, torsor, function/coefficient descent and cohomology);
11.21; 5.3, 5.4–5.6; 6.4; 12.11;
ShimuraCompactifications Layer 4 (§4.10 `ToroidalRefinement.cohomology_iso`, §4.3 `ToroidalHeckeSpan`);
SchemeAndStackFoundations Layer 2 (§§2.6, 2.18).
*Lean:* none; specified in the README only.

**Checks.**

- The `(1,0;−1)` coefficient is `ω_A(−1)`, not untwisted `ω_A`.
- At `κ=0` the actual constant coefficient matches the classical structure sheaf with its supplied
  normalization.
- The cusp comparison uses `ω_Kp^κ(−D_Kp)` on every finite model and the actual boundary maps, not
  ordinary `Γ` on the open Shimura variety.

### 12.22 Classical Siegel Hodge–Tate decomposition

Prove `SiegelHT.decomposition`. For BCGP's finite-level `GSp₄` toroidal model, take an integral
dominant `κ=(k₁,k₂;w)` with `0≥k₁≥k₂` and `k₁+k₂+w` even. Let `V_κ∨` be the actual canonical
pro-Kummer-étale coefficient. With the untwisted coherent convention of §4.8 put `λ₀=(k₁,k₂;−w)`,
`λ₁=(2−k₁,k₂;−w)`, `λ₂=(3−k₂,k₁+1;−w)`, `λ₃=(3−k₂,3−k₁;−w)`, and `2a₀=k₁+k₂+w`, `2a₁=2−k₁+k₂+w`,
`2a₂=4−k₂+k₁+w`, `2a₃=6−k₁−k₂+w`. For `i≥0` specify the `G_ℚp×T_KpK^p`-equivariant comparison `Hⁱ(X,V_κ∨)⊗_ℚp C_p≃⊕_{j=0}³H^(i−j)(X,ω^λj)(−a_j)`, with negative coherent degrees zero. Use the
logarithmic/pro-Kummer cohomology in the source, its actual comparison and dual BGG/Kostant inputs;
a spectral sequence alone does not establish the displayed decomposition.

*Hypotheses.* Keep all four weights, central weight `−w`, shifts `i−j` and separate Tate twists `−a_j`.
Parity makes every `a_j` integral. 8.2 constructs the canonical
Kummer coefficient, 8.3 identifies its de Rham realization, and 8.4
constructs the ordinary filtered period comparison and degeneration.
9.1–9.3 supplies the relative resolution, its geometric dual and the
coherent graded pieces. The comparison is over the local reflex field `ℚ_p`
with the rational `GSp₄` representation, so the displayed Galois action is
`G_{ℚ_p}`. If coefficients are extended to a finite extension `L/ℚ_p`, extend both
sides along `ℚ_p→L→C_p`; do not replace the base Galois group without also
changing the field of definition.
For `κ=0` the four `λ_j` are `(0,0;0)`, `(2,0;0)`, `(3,1;0)`, `(3,3;0)` and `a_j=0,1,2,3`. At `i=0` only the `j=0`
term can survive. The parity test excludes `(0,0;1)`, so half-weight division is exact integer
division only under the hypothesis. 9.3 combines the ordinary log comparison with the
coherent graded calculation to give this canonical decomposition. It is a
finite-level construction, independent of Layer 10 and 12.21.

*Source:* [BCGP], §4.8.1 and Theorem 4.8.2, pp.101–102; [FC90], VI §6, Theorem 6.2(i),
p.241 (the classical `p`-adic comparison), and VI §5, Theorem 5.5(i), pp.233–234
(dual BGG degeneration).

*Needs:* 8.2–8.4; 9.1–9.3; 3.3, 3.5–3.6; 5.3, 5.7;
11.16; 12.12 (Hecke convolution); SchemeAndStackFoundations Layer 2
(§§2.6, 2.18).
*Lean:* none; specified in the README only.

**Checks.**

- For `κ = 0` the coherent weights are `(0,0;0)`, `(2,0;0)`,
  `(3,1;0)`, `(3,3;0)` and the doubled Tate exponents `0, 2, 4, 6`.
- (non-example) `(0, 0; 1)` fails the parity condition and its first doubled
  exponent is odd, so halving it is not integer division.
- (computation) for `κ = (0,−2;2)`, the coherent weights are
  `(0,−2;−2)`, `(2,−2;−2)`, `(5,1;−2)`, `(5,3;−2)` and doubled exponents `0,2,8,10`.
  This tests the sign of the central weight and distinguishes the four Weyl terms away from zero.

- At `κ=(0,0;0)`, `λj=(0,0;0),(2,0;0),(3,1;0),(3,3;0)` and `a_j=0,1,2,3`.
- At `i=0` only the `j=0` summand can survive; negative coherent degree is zero.
- For `κ=(0,0;1)`, parity fails and the integral GSp4 representation in this convention is
  unavailable; a formula using integer truncation of half-weights is rejected.

### 12.23 Compact-support Siegel Hodge–Tate decomposition

Prove `SiegelHT.decomposition_compactSupport`. For exactly the datum, integral weight, coefficient
and Tate convention of 12.22, specify `H_cⁱ(X,V_κ∨)⊗_ℚp C_p≃⊕_{j=0}³H^(i−j)(X,ω^λj(−D))(−a_j)`,
equivariantly for `G_ℚp×T_KpK^p`. Here `X` in the coherent terms is the proper toroidal model, `U=X−D`, and
the left side means `H_c^i(U_{ℚ̄_p},V_κ∨)`, constructed by 8.5. The latter
constructs the supported period kernel and duality; 9.2–9.3 supplies the
`−D` dual BGG complex and degeneration.

*Hypotheses.* Use the same four `λ_j` and `a_j`, all component boundary ideals and compact-support
functoriality. Use 8.5's supported comparison and 9.3's compact-support graded
comparison, compatibly with the support-forgetting map and the dual-coefficient trace.
Every coherent term carries `−D`, in addition to its Tate twist.

*Source:* [BCGP], Theorem 4.8.2, compact-support display, pp.101–102; [FC90], VI §6,
Theorem 6.2(i), p.241, and VI §5, Proposition 5.4(2) and Theorem 5.5(ii), pp.233–234
(boundary ideal and compact-support dual BGG degeneration).

*Needs:* 8.2–8.3, 8.5 (compact-support periods, comparison and duality);
9.2–9.3; 12.22 (the coefficient/weight convention); 12.12;
5.3, 5.4, 5.7; 11.16; EtaleDualityAndPerverseSheaves §§0.1–0.6, 2.2;
SchemeAndStackFoundations Layer 2 (§§2.6, 2.18).
*Lean:* none; specified in the README only.

**Checks.**

- At `κ=0` the four coherent terms have twists `−D` and Tate shifts `0,−1,−2,−3`, with their degree shifts
  retained.
- When D is empty the boundary twist is identity and the proper compact-support theory agrees with
  the ordinary one under the supplier comparison.
- When D is nonempty, silently using `ω^λ` in place of `ω^λ(−D)` fails the cusp-coefficient convention.

### 12.24 Coefficient functors of flat two-term complexes

Construct `flatComplexCoefficient`. Let `R` be a commutative ring and `d : P⁰ → P¹` an `R`-linear
map of flat `R`-modules, with `Z = ker d` and `Q = coker d`. For an `R`-module `B` put
`κ_d(B) = ker(d ⊗ id_B : P⁰ ⊗_R B → P¹ ⊗_R B)`, and for an `R`-linear `u : B → B′` let `κ_d(u)` be
the restriction of `id_{P⁰} ⊗ u`. Then `κ_d` is left exact, commutes with filtered colimits and
with flat base change, has a universal-coefficient sequence, admits the dévissage from prime
quotients to arbitrary coefficients, and keeps these properties on eigen-submodules of group
actions, as listed in the API.

Each assertion is elementary. Left exactness, filtered colimits and flat base change follow from
exactness of tensoring with the flat modules `P⁰`, `P¹`, `R′` and of filtered colimits. The
universal-coefficient sequence follows from the `Tor` sequences of `0 → Z → P⁰ → d(P⁰) → 0` and
`0 → d(P⁰) → P¹ → Q → 0`, which give `Tor_1^R(d(P⁰), B) ≅ Tor_2^R(Q, B)` and
`ker(d(P⁰) ⊗_R B → P¹ ⊗_R B) ≅ Tor_1^R(Q, B)`. The dévissage uses prime filtrations of finitely
generated modules over a Noetherian ring, the extension step of 12.6 (left exactness of the source
and injectivity of the target on the first term), and the union of the finitely generated
submodules of `B` with the same injectivity; over a Dedekind domain `κ_d(R) → κ_d(Frac R)` is
injective, so injectivity at `Frac R` gives it at `R`. Eigen-submodules are kernels of natural maps
into finite products of copies of `κ_d`, and such kernels keep left exactness, filtered colimits
and flat base change, the last by naturality for the maps `b ↦ b ⊗ r`.

In this roadmap `AF(W, −)` and `AF_cusp(W, −)` of 11.20 are such functors (12.26), so their left
exactness and commutation with filtered colimits are instances, and so is 12.3. Each single degree
`Γ(C_Φ, Ψ_Φ(ℓ) ⊗ L_Φ^k ⊗_R M)` of the coefficient family of 12.4 is one by the same atlas
presentation; the product over all degrees is not one in general, and 12.4 uses only left
exactness of products and invariants. The passage of 12.6–12.8 from prime quotients to arbitrary
coefficients is the dévissage with `F = AF(k, −)`, `G` the invariant coefficient family of 12.4
and `η` the torsor-level expansion `FJ^C` of 12.2. The Hilbert constant-term modules of 12.25 are
finite products of such functors.

The norm and idempotent descriptions of eigen-submodules are supplied by Tau Ceti and are not
targets. For a finite group `Δ`, a character `ψ : Δ → R^×` and a representation `ρ` of `Δ` on an
`R`-module `V`, put `V[ψ] = ⨅_{δ∈Δ} Module.End.eigenspace (ρ δ) (ψ δ)`, Tau Ceti's
`Representation.charEigenspace ρ ψ`. The element `N_ψ = Σ_{δ∈Δ} ψ(δ)⁻¹δ` acts as
`Representation.charSum ρ ψ`, which maps `V` into `V[ψ]` and is multiplication by `|Δ|` on `V[ψ]`
(`Representation.charSum_apply_mem`, `Representation.charSum_apply_of_mem`, in
`TauCeti.RepresentationTheory.LinearCharacter.Eigenspace`); so `|Δ|·V[ψ] ⊂ N_ψV ⊂ V[ψ]`, and
`N_ψ² = |Δ|N_ψ` (`Representation.charSum_comp_charSum`). If `|Δ|` is invertible in `R`,
`e_ψ = |Δ|⁻¹N_ψ` is the idempotent `TauCeti.charIdempotent ψ` of `R[Δ]` and `V[ψ] = e_ψV`
(`TauCeti.isIdempotentElem_charIdempotent`, `Representation.range_asAlgebraHom_charIdempotent`, in
`TauCeti.RepresentationTheory.GroupAlgebra.CharIdempotent`). Without that invertibility the second
inclusion can be strict (Checks), so the eigen-submodule is `V[ψ]` and not the image of an
idempotent.

*Hypotheses.* `P⁰` and `P¹` are flat; they need not be finitely generated or projective. The group
`Δ` of the eigen-submodule statement need not be finite, and its order is inverted only in the
idempotent description. No assertion concerns infinite products, which `κ_d` does not preserve in
general.

*Source:* none; every assertion is elementary and derived above.

The API:

- `flatComplexCoefficient_map`: `κ_d` is an `R`-linear functor with identity and composition laws,
  and `κ_d(R) = Z`.
- `flatComplexCoefficient_leftExact`: for every exact `0 → B′ → B → B″` the sequence
  `0 → κ_d(B′) → κ_d(B) → κ_d(B″)` is exact. Flatness of `P⁰` (Mathlib
  `Module.Flat.lTensor_exact`) gives the injectivity and lifts an element of the middle kernel to
  `P⁰ ⊗_R B′`, and flatness of `P¹` puts that lift in `κ_d(B′)`.
- `flatComplexCoefficient_colimit`: for a filtered system `(B_i)` the map
  `colim_i κ_d(B_i) → κ_d(colim_i B_i)` is an isomorphism.
- `flatComplexCoefficient_universal`: the natural map `Z ⊗_R B → κ_d(B)` is Mathlib's
  `LinearMap.tensorKer` (`Mathlib.RingTheory.Flat.Equalizer`, with the tensor factors exchanged),
  an isomorphism for flat `B` (`LinearMap.tensorKerEquiv`). Tau Ceti's
  `LinearMap.surjective_tensorKer_iff` and `LinearMap.injective_tensorKer_iff`
  (`TauCeti.LinearAlgebra.TensorProduct.TensorKer`) reduce its surjectivity and injectivity to
  injectivity of `d(P⁰) ⊗_R B → P¹ ⊗_R B` and of `Z ⊗_R B → P⁰ ⊗_R B`, and
  `LinearMap.bijective_tensorKer_of_flat` gives bijectivity when `Q` and `d(P⁰)` are flat. The
  target is the natural exact sequence `0 → Tor_2^R(Q, B) → Z ⊗_R B → κ_d(B) → Tor_1^R(Q, B) → 0`:
  so the comparison map `Z ⊗_R B → κ_d(B)` is injective for every `B` when `R` is a field or a
  Dedekind domain, and an isomorphism whenever `Tor_1^R(Q, B) = Tor_2^R(Q, B) = 0`, for instance
  when `B` or `Q` is flat.
- `flatComplexCoefficient_baseChange`: for a ring map `R → R′`, `d ⊗_R R′` is a map of flat
  `R′`-modules with `κ_{d⊗R′}(B′) = κ_d(B′)` for every `R′`-module `B′`; if `R′` is flat over `R`,
  the natural map `κ_d(B) ⊗_R R′ → κ_d(B ⊗_R R′)` is an isomorphism, Mathlib's
  `LinearMap.tensorKerEquiv` for `d ⊗ id_B` and the flat module `R′`.
- `flatComplexCoefficient_devissage`: let `F` be `κ_d`, or any additive functor from `R`-modules to
  abelian groups that is left exact in the above sense and commutes with filtered colimits, let `G`
  be a functor from `R`-modules to abelian groups sending injective maps to injective maps, and
  `η : F → G` a natural transformation. If `R` is Noetherian and `η_{R/𝔭}` is injective for every
  prime `𝔭` of `R`, then `η_B` is injective for every `R`-module `B`. If `R` is a field or a
  Dedekind domain, injectivity of `η_{Frac R}` and of `η_{R/𝔪}` for every maximal ideal `𝔪`
  suffices. `G` need not commute with filtered colimits.
- `flatComplexCoefficient_eigen`: let a group `Δ` act on `κ_d` by natural `R`-linear automorphisms,
  for instance through automorphisms of `P⁰` and `P¹` commuting with `d`, let `S ⊂ Δ` be a finite
  generating set, `ψ : Δ → R^×` a character and `ρ_B` the representation of `Δ` on `κ_d(B)`. The
  eigen-submodule `κ_d(B)[ψ] = ⨅_{δ∈Δ} Module.End.eigenspace (ρ_B δ) (ψ δ)`, of the `x` with
  `δx = ψ(δ)x` for all `δ ∈ Δ`, is Tau Ceti's `Representation.charEigenspace ρ_B ψ`
  (`TauCeti.RepresentationTheory.LinearCharacter.Eigenspace`), the eigenpart of `κ_d(B)` in
  SchemeAndStackFoundations §2.23a. It is the module of invariants of the twist of `ρ_B` by `ψ⁻¹`
  (`Representation.charEigenspace_eq_invariants_charTwist`), hence by Tau Ceti's
  `Representation.mem_invariants_iff_of_closure_eq_top` (`TauCeti.RepresentationTheory.Invariants`)
  the kernel of `x ↦ (sx − ψ(s)x)_{s∈S}` into `∏_{s∈S} κ_d(B)`, and `ψ = 1` gives the invariants
  (`Representation.charEigenspace_one`). For one `B` and flat `R → R′`, Tau Ceti's
  `Representation.invariantsBaseChangeEquiv` (`TauCeti.RepresentationTheory.BaseChange`, for `Δ`
  finitely generated) applied to that twist, with `flatComplexCoefficient_baseChange`, gives
  `κ_d(B ⊗_R R′)[ψ] = κ_d(B)[ψ] ⊗_R R′`. The target is `B ↦ κ_d(B)[ψ]` as a functor: it is left
  exact and commutes with filtered colimits, composing these properties of `κ_d` with those of
  eigenparts of modules (SchemeAndStackFoundations §2.23a, `Δ` being finitely generated), and the
  dévissage applies to it. If `Δ` acts through `P⁰` and `P¹`, then `κ_d(B)[ψ] = κ_{d_ψ}(B)` for the
  map of flat modules `d_ψ : P⁰ → P¹ × ∏_{s∈S} P⁰`, `x ↦ (dx, (sx − ψ(s)x)_{s∈S})`.

*Needs:* Mathlib `Module.Flat` (tensoring with a flat module preserves injections); Mathlib
`Module.Flat.lTensor_exact`; Mathlib `LinearMap.tensorKer`, `LinearMap.tensorKerEquiv`; Mathlib
`TensorProduct.directLimitLeft` (tensor products commute with direct limits); Mathlib
`Module.End.eigenspace`, `Representation.invariants`; Mathlib
`IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`; Mathlib
`CategoryTheory.ShortComplex.mono_τ₂_of_exact_of_mono`; Tau Ceti
`LinearMap.surjective_tensorKer_iff`, `LinearMap.injective_tensorKer_iff`,
`LinearMap.bijective_tensorKer_of_flat`; Tau Ceti `Representation.charEigenspace`,
`Representation.charEigenspace_eq_invariants_charTwist`, `Representation.charEigenspace_one`,
`Representation.mem_invariants_iff_of_closure_eq_top`, `Representation.invariantsBaseChangeEquiv`;
Tau Ceti `Representation.charSum`, `TauCeti.charIdempotent`; SchemeAndStackFoundations §2.23a
(character eigenparts of modules: left exactness and commutation with filtered colimits).

*Lean:* none; specified in the README only.

**Checks.**

- (computation) For `R = ℤ`, `P⁰ = P¹ = ℤ` and `d` multiplication by an integer `n ≥ 2`: `Z = 0`,
  `Q = ℤ/n` and `κ_d(B) = B[n] ≅ Tor_1^ℤ(ℤ/n, B)`; `κ_d(ℚ) = 0`, and `κ_d(𝔽_ℓ)` is `𝔽_ℓ` if `ℓ | n`
  and `0` otherwise. On `0 → ℤ → ℤ → ℤ/n → 0`, with first map multiplication by `n`, the last map
  `κ_d(ℤ) = 0 → κ_d(ℤ/n) = ℤ/n` is not onto: `κ_d` is left exact and not right exact.
- (non-example) With the same `d`, `n = p` prime, `G = 0` and `η = 0`, `η_ℚ` is injective because
  `κ_d(ℚ) = 0`, while `η_{𝔽_p}` is not: the residue fields cannot be dropped from the dévissage.
- (non-example) For `P⁰ = ⊕_{n∈ℕ} ℤ`, `P¹ = 0` and `d = 0`, the canonical map
  `κ_d(∏_{i∈ℕ} ℤ) = ⊕_n ∏_i ℤ → ∏_i κ_d(ℤ) = ∏_i ⊕_n ℤ` misses the family `(e_i)_i` of basis
  vectors, so `κ_d` does not commute with infinite products.
- (non-example) For `d` multiplication by `p` on `ℤ` and the non-flat `ℤ → 𝔽_p`,
  `κ_d(ℤ) ⊗ 𝔽_p = 0` while `κ_d(𝔽_p) = 𝔽_p`; flat base change needs flatness.
- (computation) For the trivial action of `Δ = C_p` on `V = 𝔽_p`, `V[1] = V` while
  `N_1V = pV = 0`; defining invariants as the image of the norm fails.

### 12.25 Hilbert constant-term modules and the total constant term

Construct `HilbertConstantTerm.module`. In the prime-to-`p` Hilbert setting of 12.17 (`F ≠ ℚ`
totally real, `p` possibly ramified, `p = 2` included), let `U` be a sufficiently small level prime
to `p`, `(k, m) ∈ ℤ^Θ × ℤ^Θ`, and `Cusp(U)` the set of cusps of 7.2, identified there with
`B(F)_+\GL₂(A_{F,f})/U`, where `B(F)_+` is the group of upper triangular matrices in `GL₂(F)`
with totally positive determinant. It is finite. The finite part of the adelic Iwasawa
decomposition (AdelicAlgebraicGroups §3.1, for `GL₂`, its upper Borel `B` and `K_v = GL₂(O_v)` at
the finite places) gives `GL₂(A_{F,f}) = B(A_{F,f})·GL₂(Ô_F)`, with `Ô_F` the profinite completion
of `O_F`. For representatives `k_1, …, k_r` of the finitely many left cosets of `GL₂(Ô_F) ∩ U`
in the compact group `GL₂(Ô_F)`, every cusp is `B(F)_+bk_iU` for some `i` and some
`b ∈ B(A_{F,f})`, and `b` matters only through its class in `B(F)_+\B(A_{F,f})/V_i`, where
`V_i = B(A_{F,f}) ∩ k_iUk_i⁻¹` is compact open in `B(A_{F,f})`. Finiteness of class numbers
(AdelicAlgebraicGroups §3.4) for the linear algebraic group `B` makes `B(F)\B(A_{F,f})/V_i`
finite, and each of its classes is a union of at most `2^{[F:ℚ]}` classes for `B(F)_+`, whose
index in `B(F)` is the order `2^{[F:ℚ]}` of `F^×/F^×_+`. For cusp data `c̃` with a splitting, as
in 12.17, and `γ = (α β; 0 δ)` in the cusp stabilizer `Γ_{c,U}` of 7.5, written in that
splitting, put
`ε_c̃(γ) = χ_m(α)χ_{k+m}(δ) ∈ O^×`; it is a character of `Γ_{c,U}`, as the diagonal entries of
upper triangular matrices are multiplicative. At `t = 0` the splitting phase is `1`, and 7.5's
coefficient relation says that the constant coefficient `r_0 ∈ D_{k,m,c̃} ⊗_O B` of a descended
family satisfies `r_0 = ε_c̃(γ)r_0` for every `γ ∈ Γ_{c,U}`. Let `I_c̃ ⊂ O` be the ideal generated
by the elements `ε_c̃(γ) − 1`, `γ ∈ Γ_{c,U}`, and `ϖ` a uniformizer of `O`. For an `O`-module `B`
let `C_c̃(B) = {x ∈ D_{k,m,c̃} ⊗_O B : ε_c̃(γ)x = x for all γ ∈ Γ_{c,U}}`, the submodule fixed by
the stabilizer. As `D_{k,m,c̃}` is free of rank one, `C_c̃(B) = D_{k,m,c̃} ⊗_O B[I_c̃]`, where
`B[I]` is the submodule killed by `I`: this is `D_{k,m,c̃} ⊗_O B` if `ε_c̃` is trivial, `0` if
`I_c̃ = O`, and `D_{k,m,c̃} ⊗_O B[ϖ^r]` if `I_c̃ = ϖ^rO` with `r ≥ 1`. The constant-term module
`C_{k,m}(U; B)` is the module of families `(x_c̃)` indexed by all cusp data of level `U` with
splittings, `x_c̃ ∈ D_{k,m,c̃} ⊗_O B`, compatible under the transports of 12.17 at `t = 0`, on
which splitting changes act trivially (7.5). Choosing one datum per cusp identifies it with
`∏_{c∈Cusp(U)} C_c(B)`; stabilizer invariance is compatibility under self-transports.

For a Noetherian `O`-algebra `R` with `(k, m) ∈ Λ_U(R)` (11.22), the total constant term
`const_U : M_{k,m}(U; R) → C_{k,m}(U; R)` sends `f` to the degree-zero coefficients
`HilbertQExpansion.coeff` of its expansions `q_c̃(f)`. It lands in the compatible families by the
transports of 12.17 and the descent relation of 7.5, and its kernel is the Hilbert cusp space of
12.19.

IntegralIwasawaTheory §9.3 (*Integral cusp-constant lifting*) defines a different module,
`C_{p,k}(ψ, B)`: on its own Hilbert cusp geometry at parallel weight `k`, the eigenmodule, for a
character `ψ` of the narrow ray group acting by diamond operators, of the sum of the constant lines
at the admissible `p`-unramified cusps, those whose cusp automorphisms act trivially on the line.
`C_{k,m}(U; B)` is formed instead on the splitting models of Layer 7 at prime-to-`p` level, where
every cusp is `p`-unramified, and for all `(k, m)`; at a cusp whose stabilizer acts nontrivially on
the line it keeps `D_{k,m,c} ⊗_O B[I_c]`, which is zero for `O`-flat `B`, so that on such `B` only
the full lines at the other cusps remain, as in §9.3, but is nonzero for `B = O/I_c` when
`I_c ≠ O` (second Check); and its eigen-submodules below are for characters of the level group
`U/U′`, not of the narrow ray group.

*Hypotheses.* `U` and the levels `U′` below are prime to `p`, and every level at which forms, cusp
constants or `const` are formed is sufficiently small. For the action of `U/U′` only `U′` has to
be, and `U ⊂ GL₂(Ô_F)`: right translation by `δ ∈ U` then changes level structures only, a level
map between models of the equal levels `U′` and `δ⁻¹U′δ`, and no model of level `U` is used, so
`U` may be the `K₀(𝔫)` of `levelGroup_lowerRight`, which contains `−1` and is not neat. For `U`
not sufficiently small and `c = B(F)_+gU′`, `Γ_{c,U}` denotes `B(F)_+ ∩ gUg⁻¹`, the set of
`b ∈ B(F)_+` with `gδ ∈ bgU′` for some `δ ∈ U`. The unit condition `(k, m) ∈ Λ_U(R)`, given by
the formula of 11.22 also when `U` is not sufficiently small, is imposed at the larger level `U`
wherever forms or the action of `U/U′` occur. `C_{k,m}(U; B)` is defined for every `O`-module `B`,
`const_U` on the forms of 12.17 over Noetherian `O`-algebras. Formation of `C_{k,m}(U; −)` commutes
with flat base change but not with reduction modulo `ϖ` when some `I_c` is a proper nonzero ideal.

*Source:* none; the finiteness of `Cusp(U)` is derived above from AdelicAlgebraicGroups §§3.1 and
3.4, the formula for `C_c̃`, the properties of `const_U` and the level statements in the API below
from 7.1–7.5, 11.22, 12.17, 12.18 and 12.24, the comparison over `ℂ` from 7.1, 11.9, 11.12 and
11.18, and the level group of `K₀(𝔫)` from Tau Ceti's lower-right character.

The API:

- `HilbertConstantTerm.module_map`: an `O`-linear map `B → B′` induces
  `C_{k,m}(U; B) → C_{k,m}(U; B′)`, with identity and composition laws. Each factor `C_c(−)` is the
  coefficient functor of the flat two-term complex `D_{k,m,c} → D_{k,m,c}` given by a generator
  `a_c` of `I_c` (12.24), so `C_{k,m}(U; −)` is left exact and commutes with filtered colimits; as
  `R[I_c] = ker(a_c : R → R)`, `C_{k,m}(U; R) ⊗_R R′ = C_{k,m}(U; R′)` for flat maps `R → R′` of
  `O`-algebras.
- `HilbertConstantTerm.const_map`: `const_U` is `R`-linear and natural in maps `R → R′` of
  Noetherian `O`-algebras (12.17 `HilbertQExpansion.coefficient_map`).
- `HilbertConstantTerm.const_mul`: for the products of 11.22 and the isomorphisms
  `D_{k,m,c̃} ⊗_O D_{k′,m′,c̃} ≅ D_{k+k′,m+m′,c̃}` of 7.4, `const_U(fg) = const_U(f)·const_U(g)` and
  `const_U(1) = 1`; hence the Hilbert cusp spaces of 12.19 form a graded ideal of the algebra of
  11.22. Formal restriction is multiplicative because the chart trivializations of 7.4 are
  compatible with tensor products, and the degree-zero coefficient of a product receives only the
  product of the degree-zero coefficients, since two elements of `N⁻¹Λ_+ ∪ {0}` with sum `0` are
  both `0`.
- `HilbertConstantTerm.const_level`: for sufficiently small prime-to-`p` levels `U′ ⊂ U` with
  `(k, m) ∈ Λ_U(R)`, also `(k, m) ∈ Λ_{U′}(R)`; the level map `Y_{U′} → Y_U` of 7.3 and 7.5 pulls
  `M_{k,m}(U; R)` back to `M_{k,m}(U′; R)`, cusps map by `B(F)_+gU′ ↦ B(F)_+gU`, and the component
  of `const_{U′}(f|_{U′})` at a cusp `c′` is the image of the component of `const_U(f)` at the image
  cusp under the canonical line identification. This follows from 12.17
  `HilbertQExpansion.fineLevel` for a fine level `U(N) ⊂ U′`, applied to `U′` and to `U`, since the
  line identifications for `U(N) ⊂ U′` are isomorphisms.
- `HilbertConstantTerm.levelGroup`: for `U′` normal in `U` and `Δ = U/U′`, `Δ` acts `R`-linearly
  on `M_{k,m}(U′; R)` by `f ↦ δ·f`, the pullback along the right translation by `δ ∈ U`, a level
  map `Y_{U′} → Y_{δ⁻¹U′δ} = Y_{U′}` of 7.3 descended through 7.5. This is a left action, as right
  translation by `δδ′` is right translation by `δ` followed by right translation by `δ′`. A level
  map is not an isogeny: on the fine-level cover of 7.5 it changes only the level structure of the
  universal family, and the identification of the pulled-back line with `A_{k,m}` is induced by
  the identity of that family on the lines `ω_θ`, `δ_θ` of 7.1, with no determinant, norm or unit
  factor. The action is therefore multiplicative for the products of 11.22, compatibly with the
  tensor isomorphisms of 11.15. `Δ` acts on `Cusp(U′)` on the right,
  `c = B(F)_+gU′ ↦ cδ = B(F)_+gδU′`, the convention `[x, a] ↦ [x, aδ]` of AdelicAlgebraicGroups
  §4.5 (*Hecke correspondences*) read on the double cosets of 7.2. For cusp data `c̃` at `c` with a
  splitting, the datum `c̃δ` at `cδ` obtained by right translation has the same sequence
  `0 → I → H → J → 0`, splitting and orientation, and its level orbit translated by `δ`. So
  `D_{k,m,c̃δ} = D_{k,m,c̃}`, and the transport along the translation is the identity of this
  module, a level map acting on `I` and `J` by the identity (7.4
  `ramifiedBoundaryCoefficientLines_transport`). `Δ` acts on the left on `C_{k,m}(U′; R)` by
  `(δx)_c̃ = x_{c̃δ}`, both `(δ(δ′x))_c̃` and `((δδ′)x)_c̃` being `x_{c̃δδ′}`, and `const_{U′}` is
  `Δ`-equivariant (7.5 `ramifiedHilbertFormalDescent_refine`): the constant term of `δ·f` at `c̃`
  is the constant term of `f` at `c̃δ`, in the same module. A scalar `ε ∈ O_F^× ∩ U` fixes every
  cusp; as the element `ε·1` of `Γ_{c,U}` it fixes every degree and phase in 7.5's relation and has
  character value `χ_m(ε)χ_{k+m}(ε) = χ_{k+2m,R}(ε)`, which is `1` by the unit condition at `U`, so
  with 12.18 these scalars `ε·1` act trivially on `M_{k,m}(U′; R)` and on `C_{k,m}(U′; R)`; the
  scalar matrices of `U` that are not of this form need not. No uniformization of `Y_{U′}(ℂ)` is
  fixed here and no function on `GL₂(A_F)` is attached to a form. The complex comparison of this
  roadmap is for `R` a field of characteristic zero embedded in `ℂ`, where `k + 2m = w` is parallel
  (11.22): on the generic fibre `ω_θ` and `δ_θ` are the embedding factors of
  HilbertModularVarietiesAndShimuraCurves H5.3 (7.1), so `A_{k,m}` is there the coefficient of
  11.12 of weight `(k, w)`, whose sections 11.9 and 11.18 compare with holomorphic sections over
  the analytic quotients of 0.7; there `δ` acts by pullback along the analytified right
  translation, with the same identity on the lines. For a character `ψ : Δ → R^×`,
  `M_{k,m}(U′; R)[ψ]` and `C_{k,m}(U′; R)[ψ]` are the eigen-submodules
  `⨅_{δ∈Δ} Module.End.eigenspace (ρ δ) (ψ δ)` of 12.24 for these actions `ρ`, the `x` with
  `δx = ψ(δ)x` for all `δ ∈ Δ`; the second, as a functor of `R`-modules, has the properties of
  12.24 `flatComplexCoefficient_eigen`, and `const_{U′}` maps the first into the second.
  Evaluation at one cusp `c` in each `Δ`-orbit identifies `C_{k,m}(U′; R)[ψ]` with the product over
  the orbits of `{x ∈ C_c(R) : σ_c(δ)x = ψ(δ)x for all δ ∈ Δ_c}`, where `Δ_c` is the stabilizer of
  `c`, `I_c` the ideal of `c` at level `U′`, and `σ_c : Δ_c → (O/I_c)^×` the action of `Δ_c` on
  `C_c(R)`. This is well defined: an element of `Δ_c` acts on the factor at `c` through the
  self-transport of an element of `Γ_{c,U}`, which multiplies `D_{k,m,c}` by a unit of `O` and is
  determined by the element of `Δ_c` only modulo `Γ_{c,U′}`; elements of `Γ_{c,U′}` multiply by
  units in `1 + I_c`, by 7.5's relation at `t = 0` and the definition of `I_c`, and `I_c` kills
  `C_c(R)`. No division by `|Δ|` occurs.
- `HilbertConstantTerm.levelGroup_lowerRight`: for a nonzero ideal `𝔫 ⊂ O_F` prime to `p`, let
  `K₁(𝔫) ⊂ K₀(𝔫)` be the matrices `(a b; c d) ∈ GL₂(Ô_F)` with `c ∈ 𝔫Ô_F`, for `K₁(𝔫)` also with
  `d − 1 ∈ 𝔫Ô_F` (Tau Ceti `IsDedekindDomain.FiniteAdeleRing.level1` and
  `IsDedekindDomain.FiniteAdeleRing.level0`, the images of `TauCeti.GL2K1` and `TauCeti.GL2K0` for
  the ideal `𝔫Ô_F` of `Ô_F`). The lower-right entry `d_δ ∈ (Ô_F/𝔫Ô_F)^× = (O_F/𝔫)^×` of
  `δ ∈ K₀(𝔫)` is a surjective character with kernel `K₁(𝔫)` (`TauCeti.GL2K0.lowerRight`,
  `TauCeti.GL2K0.lowerRight_surjective`, `TauCeti.GL2K1.subgroupOf_GL2K0`) and identifies
  `Δ = K₀(𝔫)/K₁(𝔫)` with `(O_F/𝔫)^×`; the upper-left entry is a character of `K₀(𝔫)` that does not
  factor through `Δ` unless `(O_F/𝔫)^×` is trivial, as `diag(u, 1) ∈ K₁(𝔫)` for every `u ∈ Ô_F^×`
  (`IsDedekindDomain.FiniteAdeleRing.integralGL_diagGL_mem_level1`). Let `U′ = K₁(𝔫)` be
  sufficiently small, `U = K₀(𝔫)` (Hypotheses), `χ : (O_F/𝔫)^× → R^×` a character and
  `ψ(δ) = χ(d_δ)`. Then `M_{k,m}(K₁(𝔫); R)[ψ]` consists of the `f` with `δ·f = χ(d_δ)f` for every
  `δ ∈ K₀(𝔫)`, and the components of `const_{K₁(𝔫)}(f)` satisfy
  `const_{c̃δ}(f) = χ(d_δ)·const_c̃(f)` in `D_{k,m,c̃} ⊗_O R` for every cusp datum `c̃` and every
  `δ ∈ K₀(𝔫)`. As `O_F^× ⊂ K₀(𝔫)`, the unit condition at `K₀(𝔫)` asks `χ_{k+2m,R}` to be trivial
  on all of `O_F^×`, which for nonzero `R` flat over `O` means `k + 2m = w` parallel with
  `N(ε)^w = 1` for every unit `ε`; the scalars `ε·1`, `ε ∈ O_F^×`, then act trivially, so both
  eigen-submodules are killed by every `χ(ε) − 1`, `ε ∈ O_F^×`, and vanish when `R` is a domain and
  `χ` is nontrivial on the image of `O_F^×`. At the cusp at infinity `c_∞ = B(F)_+K₁(𝔫)`,
  `δ ∈ K₀(𝔫)` fixes `c_∞` exactly when `δ ∈ bK₁(𝔫)` for some
  `b = (α β; 0 d) ∈ B(F)_+ ∩ GL₂(O_F)`; then `α, d ∈ O_F^×` and `δ` has the class `d mod 𝔫` of the
  scalar `d`. So `Δ_{c_∞}` is the image of `O_F^×` and acts trivially on `C_{c_∞}(R)`; for `χ`
  trivial on that image and a cusp datum `c̃_∞` at `c_∞`, every `x ∈ C_{c_∞}(R)` is the component at
  `c̃_∞` of exactly one `ψ`-eigenvector supported on the orbit of `c_∞`, and its component at
  `c̃_∞δ` is `χ(d_δ)x`.

*Needs:* 7.1 (`ramifiedHilbertOpenSplittingModel`: the lines `ω_θ`, `δ_θ` and their compatibility
with prime-to-`p` level maps); 7.2 (`ramifiedHilbertCuspData`); 7.3
(`ramifiedHilbertBoundaryModel`); 7.4 (`ramifiedBoundaryCoefficientLines`); 7.5
(`ramifiedHilbertFormalDescent`); 0.7 (`analyticCoefficient`); 11.9
(`analyticClassicalComparison`); 11.12 (`hilbertCoefficient`); 11.15 (`ramifiedHilbertLine`);
11.18 (`numberFieldFormsBaseChange`); 11.22 (`integralForms_mul`); 12.17 (`HilbertQExpansion.map`);
12.18 (`HilbertQExpansion.expansionPrinciple`); 12.19 (`HilbertQExpansion.cusp_iff_constantTerms`);
12.24 (`flatComplexCoefficient`); AdelicAlgebraicGroups §3.1 (*Adelic Iwasawa decomposition and
integration formula*), §3.4 (*Finiteness of class numbers*), §4.5 (*Hecke correspondences*);
HilbertModularVarietiesAndShimuraCurves H5.3 (Hilbert Hodge splitting and descent); Tau Ceti
`Representation.charEigenspace`, `IsDedekindDomain.FiniteAdeleRing.level0`,
`IsDedekindDomain.FiniteAdeleRing.level1`,
`IsDedekindDomain.FiniteAdeleRing.integralGL_diagGL_mem_level1`, `TauCeti.GL2K0.lowerRight`,
`TauCeti.GL2K0.lowerRight_surjective`, `TauCeti.GL2K1.subgroupOf_GL2K0`.

*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For `(k, m) = (0, 0)`, `1 ∈ M_{0,0}(U; O)` has constant `1` at every cusp, since
  `D_{0,0,c̃} = O` with identity chart maps (7.4); as `1 ∈ C_c(O) = O[I_c]`, every `I_c` is zero and
  `C_c(B) = B`. Over the zero ring all these modules vanish.
- (computation) If `ε_c` has image `{±1}` and `p = 2`, then `I_c = 2O`, `C_c(O) = 0` and
  `C_c(O/2O) = D_{k,m,c} ⊗_O O/2O`, so `C_{k,m}(U; O) ⊗_O O/2O → C_{k,m}(U; O/2O)` is not onto; for
  odd `p` the same character gives `I_c = O`, and both modules vanish.
- (computation) On a chart, `(a + Σ_{t≠0} a_t q^t)(b + Σ_{t≠0} b_t q^t)` has constant `ab`, while
  its coefficient at a nonzero `t` is `ab_t + a_tb + Σ_{s+s′=t, s,s′≠0} a_sb_{s′}`: constant terms
  are multiplicative and higher coefficients are not.
- (non-example) If a stabilizer `Δ_c` has order divisible by `p` and `σ_c` is trivial, then for
  `R = O/ϖO` and `ψ = 1` the orbit of `c` contributes a copy of `C_c(R)`, nonzero unless `I_c = O`,
  to the invariants, while the image of `Σ_{δ∈Δ}δ` on that orbit is divisible by `|Δ_c|`, hence
  zero: the invariants are not the image of the norm.
- (computation) On a `Δ`-orbit with trivial stabilizers, every `x ∈ C_c(R)` extends uniquely to a
  `ψ`-eigenvector supported on the orbit, for every `ψ`.
- (computation) Let `F = ℚ(√5)`, `φ = (1 + √5)/2`, and `𝔫` divisible by `7`, prime to `p`, with
  `K₁(𝔫)` sufficiently small; take `R = O` with a primitive cube root of unity `ζ ∈ O`, `k = (2, 2)`
  and `m = (0, 0)`. Then `χ_{k+2m}(ε) = N(ε)² = 1` on `O_F^×`, the unit condition at `K₀(𝔫)`, and
  `ε_c̃(γ) = N(d)² = 1` for the unit lower-right entry `d` of `γ`, so every `C_c(O)` is
  `D_{k,m,c}`. Since `5` is not a square modulo `7`, `O_F/7 = 𝔽₄₉`, on which Frobenius is
  conjugation; so `φ⁸ = φφ̄ = −1`, and the image `⟨φ⟩` of `O_F^× = ±φ^ℤ` in the cyclic group
  `𝔽₄₉^×` of order `48` has order `16`. The class of `2 ∈ 𝔽₇^×`, of order `3`, generates the
  quotient; let `χ` be the character of `(O_F/𝔫)^×` through `(O_F/7)^×` that is trivial on `⟨φ⟩`
  and has `χ(2) = ζ`. Let `s ∈ Ô_F^×` be `2` at `7` and `1` elsewhere, `δ = diag(1, s) ∈ K₀(𝔫)`
  and `δ′ = diag(s, 1) ∈ K₁(𝔫)`: `ψ(δ) = ζ`, `ψ(δ′) = 1`, and `c_∞δ ≠ c_∞` because `2 ∉ ⟨φ⟩`.
  For `x ∈ C_{c_∞}(O)`, the `ψ`-eigenvector of `levelGroup_lowerRight` with component `x` at `c̃_∞`
  has components `ζx` at `c̃_∞δ` and `ζ²x` at `c̃_∞δ²`. Taking `χ(d_δ)⁻¹` for `ψ(δ)`, or letting
  `Δ` act through `x_{c̃δ⁻¹}`, exchanges `ζx` and `ζ²x`; taking the upper-left entry would give
  `δ′ ∈ K₁(𝔫)`, which acts trivially, the eigenvalue `ζ`.

### 12.26 Level-group eigen-submodules of integral forms

Prove `integralForms_levelEigen`. In the good-prime PEL setting of 11.20, with coefficient base `R`
(`O_{F₀,(□)}` for scalar weights, an `R₀`-algebra for representations of `M₀` as in 5.10), let
`K′ ⊂ K` be open compact subgroups of `G(Ẑ^□)` with `K′` neat and normal in `K`, put `Δ = K/K′`,
fix a smooth projective cone decomposition at level `K′` invariant under `K`, and write `AF_{K′}`
for the modules of 11.20 at level `K′`, on `M^tor_{K′,R} = M^tor_{K′} ×_{S₀} Spec R`.

Presentation. Choose a smooth surjection `V₀ → M^tor_{K′,R}` from an affine scheme and an étale
surjection `V₁ → V₀ ×_{M^tor_{K′,R}} V₀` from an affine scheme; they exist because the model is
quasi-compact and separated (ShimuraCompactifications §7.3). The sheaf condition along this atlas
gives `AF_{K′}(W, M) = ker(Γ(V₀, Ecan(W)) ⊗_R M → Γ(V₁, Ecan(W)) ⊗_R M)` for the difference of
the two pullbacks, and both modules are `R`-flat because `V₀` and `V₁` are smooth over `R` and
`Ecan(W)` is locally free (5.10). So `AF_{K′}(W, −)` is a coefficient functor of a flat two-term
complex (12.24), and so is `AF_{cusp,K′}(W, −)` with `Esub(W)`. In particular
`AF_{K′}(W, M ⊗_R R′) = AF_{K′}(W, M) ⊗_R R′` for flat `R → R′`, and for `R` a field or a Dedekind
domain there is an exact sequence `0 → AF_{K′}(W, R) ⊗_R M → AF_{K′}(W, M) → Tor_1^R(Q, M) → 0`,
with `Q` the cokernel of the presentation.

Action. For `δ ∈ K`, `K′ ∩ δK′δ⁻¹ = K′`, so the correspondence of 12.11 at level `K′` has `p₁` the
identity and `H_δ = θ_δ ∘ p₂^*` is an `R`-linear automorphism of `AF_{K′}(W, M)` preserving the
cusp forms. By 12.12 with `ν = 1`, `H_{δδ′} = H_δ ∘ H_{δ′}`, since `[K′δK′]·[K′δ′K′] = [K′δδ′K′]`
for elements normalizing `K′`, and `H_δ` is the identity for `δ ∈ K′`; so `δ ↦ H_δ` is a
representation of `Δ` (a left action), whose invariants are the level-`K` forms of 12.13. The
action is natural in `M` and compatible with fan refinement (12.11).

Eigen-submodules. For a character `ψ : Δ → R^×` put
`AF_{K′}(W, M)[ψ] = ⨅_{δ∈Δ} Module.End.eigenspace (H_δ) (ψ δ)`, the `f` with `H_δf = ψ(δ)f` for
all `δ ∈ Δ` (Tau Ceti's `Representation.charEigenspace` of `δ ↦ H_δ`, as in 12.24), and likewise
for cusp forms; for `ψ = 1` this is the module of level-`K` forms of 12.13. As functors of `M`
these are left exact, commute with filtered colimits, satisfy
`AF_{K′}(W, M ⊗_R R′)[ψ] = AF_{K′}(W, M)[ψ] ⊗_R R′` for flat `R → R′`, and admit the dévissage of
12.24. With `N_ψ = Σ_δ ψ(δ)⁻¹H_δ`, Tau Ceti's `Representation.charSum` (12.24),
`|Δ|·AF_{K′}(W, M)[ψ] ⊂ N_ψ AF_{K′}(W, M) ⊂ AF_{K′}(W, M)[ψ]`, and
`AF_{K′}(W, M)[ψ] = e_ψ AF_{K′}(W, M)` when `|Δ|` is invertible in `R`.

Recognition. Under the hypotheses of 12.9 for scalar weights, or of 12.16 for vector weights, at
level `K′`, and for `M₁ ⊂ M`, a form `f ∈ AF_{K′}(W, M)[ψ]` lies in `AF_{K′}(W, M₁)[ψ]` exactly when
its expansions at the chosen cusps lie in the images of the `M₁`-coefficient family: 12.9 or 12.16
puts `f` in `AF_{K′}(W, M₁)`, and the eigen-condition descends because
`AF_{K′}(W, M₁) → AF_{K′}(W, M)` is injective and `Δ`-equivariant.

*Hypotheses.* `K′` is neat and normal in `K` and the cone decomposition is `K`-invariant; `K` need
not be neat. The order of `Δ` is inverted only for the idempotent description. Base change of
eigen-submodules is asserted for flat `R → R′` only.

*Source:* none; the presentation is the sheaf condition on a quasi-compact separated stack, and the
remaining assertions are derived above from 12.11–12.13, 12.24 and 12.9 or 12.16.

*Needs:* 11.20 (`integralForms`); 5.10 (`integralLeviCoefficient`); 12.24
(`flatComplexCoefficient`); 12.11 (`ClassicalHecke.operator`); 12.12 (`ClassicalHecke.convolution`);
12.13 (`ClassicalHecke.nonNeatDescent`); 12.9 (`FourierJacobi.coefficientRecognition`); 12.16
(`VectorFourierJacobi.expansionPrinciple`);
ShimuraCompactifications §7.3 (`IntegralToroidalModel`), §4.3 (`ToroidalHeckeSpan`);
SchemeAndStackFoundations §1.22 (quasi-coherent modules on stacks); Tau Ceti
`Representation.charEigenspace`, `Representation.charSum`, `TauCeti.charIdempotent`.

*Lean:* none; specified in the README only.

**Checks.**

- (degenerate) For `K′ = K` the group `Δ` is trivial, only `ψ = 1` occurs, and
  `AF_{K′}(W, M)[1] = AF_{K′}(W, M)`.
- (computation) In weight `0` with `W = R`, `H_δ(1) = 1` for every `δ` (12.11's trivial-bundle
  Check, `p₁` having degree `1`), so `1` is `Δ`-invariant and `N_1(1) = |Δ|·1`; over a residue
  field of `R` whose characteristic divides `|Δ|`, the invariant form `1` is killed by `N_1`, and no
  averaging operator `|Δ|⁻¹N_1` exists there.

### Examples

- The formal series `(1 − q)⁻¹` has coefficient `1` in every degree over a nonzero ring; a
  finite-support coefficient target loses valid completed sections (12.15).
- Over `ℤ/4` reduction to `ℤ/2` is not injective and `2` is a nonzero nilpotent; the expansion proof
  uses both terms of an extension rather than testing residue fields only (12.6).
- For the shear action of `C₂` on `(ℤ/2)²` the second-coordinate quotient is onto before invariants
  and not after; only left exactness of invariants is used (12.4).
- In the Siegel comparison `κ = 0` gives coherent weights `(0,0;0)`, `(2,0;0)`, `(3,1;0)`,
  `(3,3;0)`, Tate twists `0, −1, −2, −3` and coherent degrees `i, i−1, i−2, i−3`; every compactly
  supported term additionally carries the twist by `−D`, and the weight `(0,0;1)` fails the parity
  condition (12.22).
- At a good prime `ℓ ∤ N` the modular Hecke operator acts on expansions by
  `b_n = a_{ℓn} + χ(ℓ) ℓ^{k−1} a_{n/ℓ}`, with the second term zero when `ℓ ∤ n` (12.20).

### Dependencies

Layers 0–11; ShimuraCompactifications Layers 0–8; AdelicAlgebraicGroups §§3.1, 3.4, 4.5; AdicSpacesPartIII F0;
SchemeAndStackFoundations Layers 1–2; AlgebraicModularFormsAndSerreWeights R15.1–R15.2;
HilbertModularVarietiesAndShimuraCurves H2, H3; Tau Ceti Hecke rings;
7.3–7.6, 8.1–8.5, 9.1–9.3 and 10.6–10.8.


## Worked examples

- For `GL₂`, the tautological compact-dual line has degree `−1`, while the cohomological modular
  Hodge coefficient of weight `k` is `ω^k`. The coefficient/dual comparison determines the sign;
  identifying both by an unqualified character would reverse a weight (0.5, 11.10).
- On a proper geometrically connected model the unit coefficient has section space `L`. On
  `Spec L[t]` it has the infinite independent family `1, t, t², …`. Properness is essential to the
  finite-dimensional statement (11.1).
- At a two-component boundary crossing, cusp membership is divisibility by `q₁q₂`. After a blow-up
  the exceptional boundary can have a different pullback multiplicity; ideal pushforward compares
  cusp sections (5.4, 5.5).
- For an arithmetic Hilbert weight with `k = 4`, `w = 2` at one embedding, the determinant exponent
  is `−1`. Replacing it by a nonnegative exponent changes the central character (11.11).
- A formal series `(1 − q)⁻¹` has nonzero coefficients in all degrees over a nonzero ring. A
  finite-support coefficient target loses valid completed sections (12.15).
- Over `ℤ/4`, reduction to `ℤ/2` is not injective, and the coefficient `2` is a nonzero nilpotent.
  The expansion proof uses both terms of an extension rather than testing only residue fields (12.6,
  12.7).
- For the shear action of `C₂` on `(ℤ/2)²`, the second-coordinate quotient is surjective before
  invariants and not after. Only the left-exact invariant functor enters the argument (12.4).
- In the Siegel comparison `κ = 0` gives coherent weights `(0,0;0)`, `(2,0;0)`, `(3,1;0)`,
  `(3,3;0)`, Tate exponents `0, −1, −2, −3` and coherent degrees `i, i−1, i−2, i−3`. Every
  compact-support term additionally has the twist by `−D`. The putative weight `(0,0;1)` fails
  parity and must not be accepted by integer division of a half-weight (12.22).
- In weight zero the normalized modular Hecke operator at an unramified prime `ℓ` sends `1` to
  `ν(g)·(ℓ + 1) = (ℓ + 1)/ℓ`, with `ν = det⁻¹`; the raw pull-trace operator gives `ℓ + 1` (12.11).
  The Checks of 12.11 give `3/2`, `4/3` and `6/5` at primes
  `2`, `3` and `5` respectively.

The roadmap's endpoint is usable classical and cuspidal coefficients over their actual number fields
and over the specified integral PEL and Hilbert bases, with coherent functorial maps, Hecke actions
and coefficient-detecting expansions.

## Downstream consumers

- **HodgeTateAndCanonicalSubgroups** §§1–2, 7.29–7.30 use the Hodge tensors, principal
  bundle, automorphic realizations and nilpotent-residue boundary extensions of Layers 0–5;
  its Layers 6–7 compare their smooth-pair instance with 8.1–8.3. 10.1 uses
  CohomologyComparisons §6.2's shared package and retains the identification for its
  §§3.4, 3.6–3.8 cyclotomic-base abelian-family weak/strong subgroup assertions: its
  `TauCeti.HodgeTate.canonicalSubgroup` is this finite flat subgroup with the same
  congruence, base-change, nesting and quotient maps. Its additional pointwise Harder–Narasimhan
  construction agrees on the overlap by subgroup uniqueness; its wider ranges, degree formula
  and integral Hodge–Tate estimates remain there.
- **PerfectoidShimuraVarieties** (S6) uses the canonical principal bundle, automorphic
  bundle functor, boundary extensions and classical VB normalization (Layers 0–11), and the
  rational tower/Levi-torsor and finite-algebraic `VB⁰` constructions of 10.2–10.8.
  Its §§1.3–1.22 use 10.2–10.3's Hasse charts, good triples and anticanonical Frobenius tower;
  §§1.23–1.28 use 10.4's minimal Siegel tower and period map; §1.29 uses 10.5's toroidal
  tower; §3.8(c) uses 10.6's closed Hodge-type toroidal tower on the induced fan system.
  The identifications are over the same finite-level spaces, preserve the completed rings and
  boundary ideals, and use the action and fixed/full-similitude dictionary of Layer 10 above.
  Its rational Levi comparison is 10.7 with that same Tate twist. Genuine-minimal,
  pre-abelian and general-data extensions and locally analytic coefficients remain there.
- **AutomorphicGaloisRepresentationsPartII** (AG2.1a, AG2.4) uses automorphic bundles and their
  canonical and subcanonical extensions (Layers 3–5).
- **OverconvergentAutomorphicForms** (O1, O6, O8), **AbelianVarietiesIsogenousToNoJacobian**,
  **TorsionCohomologyInfrastructure** (TC.1), **AutomorphicBundlesPartII**, and the
  Iwasawa-theoretic roadmaps (AutomorphicPadicLFunctions, AutomorphicCongruences) use classical
  forms, Hecke operators and the expansion principle (Layers 11–12).

## Scope and ownership

The roadmap owns:

- the representation-factorization adapter for ShimuraData's coefficient group `Gᶜ = G/Z_s`,
  ineffective-stabilizer descent, the comparison of its filtration parabolic with the opposite
  Hodge–Tate coefficient convention, the linear realization of associated coefficients, compact-dual coefficients and their analytic
  and algebraic descents (Layer 0);
- the canonical principal bundle of Hodge and abelian type, through finite tensor stabilizers,
  the defining-tensor specialization of ShimuraVarieties §7.0i, the tensor-preserving de Rham frame torsor, its filtration reduction, the
  special-point normalization and Hecke pullback (Layer 1), and its general-data version through
  connected conjugation and second jets (Layer 2);
- the automorphic vector bundle functor, highest-weight conventions, the Betti, étale and filtered
  de Rham realizations of full-group representations and their comparison (Layer 3), with the
  general-data versions (Layer 4);
- canonical and subcanonical extensions over toroidal models, their behaviour under fan refinement,
  logarithmic extensions of full-group connections, coherent pushforward to the minimal model,
  rationality, the goodness of invariant metrics relative to the canonical extension and
  Hirzebruch–Mumford proportionality, and the integral coefficients on good-prime PEL models
  (Layer 5), with the
  general-data versions (Layer 6);
- the ramified splitting-model compactifications, degeneration coefficient lines, formal cusp
  descent and residue-component detection (Layer 7);
- the smooth-pair specialization of the shared log-adic and Kummer-étale carriers, its additional
  pro-Kummer-étale site and perfectoid basis, canonical coefficient systems, log periods and the ordinary and
  compact-support comparisons (Layer 8), and the relative/geometric Siegel dual BGG
  construction with coherent graded pieces and degeneration (Layer 9);
- the Siegel application of the shared small-Hasse canonical-subgroup package supplied by
  CohomologyComparisons §6.2, the rational Siegel and closed Hodge-type perfectoid toroidal
  towers, their rational Levi period torsor
  and finite-algebraic `VB⁰` descent (Layer 10);
- classical and cuspidal forms, the automorphy-factor adapter to Mathlib's `SlashAction`, the
  analytic comparison, the modular, Hilbert, Siegel and unitary weight conventions, integral forms
  with arbitrary coefficient modules, the ramified Hilbert weight line and the classical VB
  normalization (Layer 11);
- geometric Hecke operators and their convolution law, the expansion principle with arbitrary
  coefficients, vector-valued Fourier–Jacobi expansions, Diamond's ramified Hilbert q-expansions,
  the Hecke action on expansions, and the classical Siegel Hodge–Tate decompositions (Layer 12).
- products of integral forms in the good-prime PEL and ramified Hilbert settings (11.22), the
  coefficient functors of flat two-term complexes behind coefficient change, Hilbert constant-term
  modules at prime-to-`p` level for weights `(k, m)` with the total constant term, and level-group
  eigen-submodules of integral forms (12.24–12.26).

It leaves to other roadmaps:

- **Shimura data and varieties.** The central quotient is ShimuraData §4.9; filtration parabolics,
  their Hodge sign and Levi, compact duals and reflex flags are ShimuraData §§3.7–3.9, and variations
  of Hodge structure are its §§3.1–3.6; the Borel embedding into a representation's flag variety and
  homogeneous variations are ShimuraVarieties §P.3; the analytic tower, minimal compactification, CM reciprocity,
  canonical models, conjugation and canonical towers are ShimuraVarieties Layers 1–8; PEL data and their
  universal families are PELModuli M0, M1.7, M5; Hilbert data, Deligne–Pappas families, polarization/unit quotients and central kernels are
  HilbertModularVarietiesAndShimuraCurves H0–H4. Its H5.3–H5.4 supply the characteristic-zero
  coefficient lines and their descent; Layer 7 constructs the ramified splitting model and cusps.
- **Compactifications (bundle partner).** Fans, cusp labels, toroidal models, refinements, toroidal
  Hecke spans, degeneration families, good-prime PEL models and Hilbert cusp charts are
  ShimuraCompactifications Layers 0–8, which supplies the finite-level boundary geometry. In particular
  the scalar Fourier–Jacobi expansion of Hodge-line sections — its coefficient modules, independence
  of the cone and of the cone decomposition, invariance under the cusp stabilizer, functoriality in
  the coefficient module and the restriction to a boundary stratum through the constant term — is
  ShimuraCompactifications §7.15 (`HodgeLineFJ`), valued in the base-level modules
  `Γ(M^Z, p_*Ψ_Φ(ℓ) ⊗ L_Φ^k ⊗_R M)` for every coefficient module `M`; that map is the definition.
  12.2 is its torsor-level description: the comparison of those modules with the modules
  `Γ(C_Φ, Ψ_Φ(ℓ) ⊗ L_Φ^k ⊗_R M)` on the abelian torsor, the coefficient base-change lemma that
  governs it, and the reading of the coefficients on the torsor; 12.3–12.10 and 12.15–12.16 are
  theorems about `HodgeLineFJ` through that description. The refinement
  invariance of canonical and cuspidal cohomology with arbitrary coefficient modules is
  ShimuraCompactifications Layer 4 (§4.10 `ToroidalRefinement.cohomology_iso`), and Dimitrov's tame Hilbert
  q-expansion principle is ShimuraCompactifications Layer 8 (§8.42 `HilbertModular.qExpansion_injective`); Layer 12
  treats Diamond's prime-to-`p` ramified setting, including `p = 2`, which its Layer 8 does not cover. The
  semiample Hodge line, finite generation of its section algebra and the ample positive power on
  the minimal model are ShimuraCompactifications Layer 7 (§7.13 `IntegralToroidalModel.hodgeLine_semiample`, §7.14 `IntegralToroidalModel.hodgeSectionAlgebra_fg`,
  §7.17 `IntegralMinimalModel.hodgeLine_ample`); only their coefficient comparisons are used here.
- **Tau Ceti roadmaps.** The analytic theory of elliptic modular forms, including the automorphy
  sheaf on the coarse curve and the dimension formulas, is ModularForms Layer 10C, and its Hecke
  ring and nebentypus action are ModularForms Layer 2; this roadmap compares its `GL₂` coefficients
  with them and does not define a second modular-form carrier or Hecke algebra. Borel–Weil line
  bundles `G_ℂ ×_B ℂ_{−λ}` on full flag manifolds are RepresentationTheory/LieGroups Layer 8; they
  do not replace coefficients for a Hodge parabolic on a reflex compact dual. Schur functors and the
  highest-weight classification of `GLₙ` are RepresentationTheory/ClassicalGroups Layers 2–3. The
  generic finite locally free sheaf, tensor, dual, pullback and determinant APIs are
  AlgebraicVectorBundles Layers L0A–L0C. General affine-group quotients and dynamic parabolic
  representability are ReductiveGroups Layers 3 and 7 (Layer 8 for general bases). The
  Deligne torus and its cocharacter `μ` are ReductiveGroupsPartII RG2.0a.3; level quotients, neat
  levels and Hecke correspondences of adelic groups are AdelicAlgebraicGroups §§4.3–4.5.
- **Other roadmaps.** Geometric modular forms, their q-expansion principle and Katz's integral Hecke
  operators are AlgebraicModularFormsAndSerreWeights R15.1–R15.2, compared here with the uniform
  construction. Coherent analytification and projective GAGA are ComplexComparisonPartII C0 and C2.
  Relative de Rham cohomology of abelian schemes, its Hodge sequence and Gauss–Manin connection are
  AbelianSchemesAndArithmeticModuli A4. Geometric contracted products and twisting are SchemeAndStackFoundations §1.16.
  Torsors, fpqc descent of quasi-coherent sheaves,
  quasi-coherent sheaves on algebraic stacks, coarse moduli spaces and tame stacks are
  SchemeAndStackFoundations Layer 1 and AlgebraicModuliForArithmeticGeometry §§3.1 and 5.3. Formal
  completion along a closed subset is AdicSpacesPartIII F0. The parallel-weight constant-term module
  `C_{p,k}(ψ, B)` at the admissible `p`-unramified cusps, with characters of the narrow ray group
  acting by diamond operators, and its integral lifting theorem are IntegralIwasawaTheory §9.3;
  12.25 says how its own module differs.
- **Log-adic foundations.** PrismaticCohomologyPartIV §8.60 owns log-adic structures,
  logification, pullback, integral fs charts, the Kummer-étale site and finite-free local systems
  on it. Layer 8 uses these carriers on smooth pairs and their pulled-back closed strata and
  constructs the additional pro-Kummer-étale site, all-root basis and period comparisons.
- **Later work and neighbouring theories.** Higher integral coherent cohomology and
  Hecke-equivariant perfect complexes belong to AutomorphicBundlesPartII; locally analytic and
  overconvergent weights to OverconvergentAutomorphicForms. The rational Hodge-type tower,
  Levi period torsor and finite-algebraic `VB⁰` used here are Layer 10. Integral Hodge–Tate refinements,
  additional canonical-subgroup regions and general locally analytic VB theory belong to
  HodgeTateAndCanonicalSubgroups and PerfectoidShimuraVarieties. The shared cyclotomic-base
  abelian-family canonical-subgroup package is supplied by CohomologyComparisons §6.2 and
  used in 10.1; PerfectoidShimuraVarieties uses
  the rational tower and algebraic coefficient descent.
  Multiplicativity of Siegel Fourier–Jacobi expansions,
  their comparison with analytic Fourier series beyond rank one, and q-expansions of analytic
  `p`-adic families of Hilbert forms are consumer interfaces, not targets here.

## Exact supplier contracts

### From Mathlib (pinned)

- Linear coefficients and slash actions: `SlashAction`, `SlashAction.slash_mul`,
  `LinearEquiv.trans`, `LinearEquiv.trans_symm`, `LinearEquiv.symm_apply_eq`,
  `LinearEquiv.automorphismGroup`, `LinearEquiv.applyDistribMulAction`; the scalar `GL₂` conventions
  `UpperHalfPlane.denom_ne_zero`, `UpperHalfPlane.denom_cocycle`, `UpperHalfPlane.denom_cocycle'`,
  `ModularForm.SL_slash_apply`, `ModularForm.slash_action_eq'_iff`, `ModularForm.smul_slash` (the
  last records the determinant-sign semilinearity).
- Analytic modular forms: `ModularForm`, `CuspForm`, `UpperHalfPlane.qExpansion`,
  `ModularForm.qExpansion_injective`, `ModularForm.isCuspForm_iff_coeffZero_eq_zero` (the
  constant-coefficient cusp criterion is the full-level case only), and the unnormalized
  finite-index sums `ModularForm.trace`, `CuspForm.trace`, which are not the geometric trace.
- Scheme modules: `AlgebraicGeometry.Scheme.Modules`, `.presheaf`, `.pushforward`,
  `.pushforward_obj_obj`, `SheafOfModules.sections`, `SheafOfModules.sectionsMap`,
  `AlgebraicGeometry.tilde.isoTop` (evaluation of affine tilde modules).
- Algebra used in the expansion principle: `CategoryTheory.ShortComplex.mono_τ₂_of_exact_of_mono`
  (no epimorphism hypothesis on the last map),
  `IsNoetherianRing.exists_relSeries_isQuotientEquivQuotientPrime`,
  `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`,
  `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`, `IsHausdorff.of_isLocalRing`,
  `AdicCompletion.of_injective` (finite-stalk separation at a proper ideal),
  `PowerSeries.isUnit_iff_constantCoeff` (the completion obstruction), and for traces
  `Algebra.trace_algebraMap_of_basis`, `Algebra.trace_trace`, `LinearMap.trace_baseChange`.
- Cocharacter inversion: `AddMonoidAlgebra.mapDomainBialgHom` and `LaurentPolynomial.invert`.
- Coefficient functors of flat two-term complexes and their eigen-submodules (12.24–12.26):
  `Module.Flat.lTensor_exact`, `LinearMap.tensorKer` and `LinearMap.tensorKerEquiv` (kernels under
  flat tensoring), `TensorProduct.directLimitLeft`, `Module.End.eigenspace`,
  `Representation.invariants`.

### From Tau Ceti (pinned)

- Dynamic subgroups of a cocharacter `l : H →ₐc[R] R[T;T⁻¹]` of an affine group `Spec H`:
  `TauCeti.Cocharacter.parabolic`, `TauCeti.Cocharacter.levi`, `TauCeti.Cocharacter.unipotent`, with
  the Levi decomposition on points (`TauCeti.Cocharacter.limit_mem_levi`,
  `TauCeti.Cocharacter.unipotent_sup_levi`); representability of these subfunctors is not supplied
  at the pins; its general theory belongs to ReductiveGroups Layers 7–8.
- Algebraic-group quotients: `TauCeti.CommHopfAlgCat.centerQuotientFppfSheaf` and the general
  `TauCeti.CommHopfAlgCat.fppfQuotientSheaf` by a normal subgroup, with its torsor square
  `TauCeti.CommHopfAlgCat.isPullback_fppfQuotientTorsor`; representability is supplied by
  ReductiveGroups Layer 3, with ShimuraData §4.9 supplying the particular quotient by `Z_s`.
- Hecke rings: `HeckeCosetModule.instRingHeckeRing`, `HeckeRing.GL2.heckeRingHomCharSpace`,
  `HeckeRing.GL2.twistedHeckeSlashSum_diagCosetGamma0_of_prime` (analytic nebentypus action at good
  primes), and the sheafified tensor product `AlgebraicGeometry.Scheme.Modules.tensorProduct`.
- Kernels under tensoring and character eigen-submodules (12.24–12.26):
  `LinearMap.surjective_tensorKer_iff`, `LinearMap.injective_tensorKer_iff`,
  `LinearMap.bijective_tensorKer_of_flat` (`TauCeti.LinearAlgebra.TensorProduct.TensorKer`);
  `Representation.charEigenspace`, the infimum of the Mathlib eigenspaces
  `Module.End.eigenspace (ρ δ) (ψ δ)`, with `Representation.charEigenspace_eq_invariants_charTwist`
  and `Representation.charEigenspace_one`, the character sum `Representation.charSum`
  (`Representation.charSum_apply_mem`, `Representation.charSum_apply_of_mem`,
  `Representation.charSum_comp_charSum`) (`TauCeti.RepresentationTheory.LinearCharacter.Eigenspace`);
  `Representation.mem_invariants_iff_of_closure_eq_top` (`TauCeti.RepresentationTheory.Invariants`);
  `Representation.invariantsBaseChangeEquiv` (`TauCeti.RepresentationTheory.BaseChange`);
  `TauCeti.charIdempotent`, `TauCeti.isIdempotentElem_charIdempotent`,
  `Representation.range_asAlgebraHom_charIdempotent`
  (`TauCeti.RepresentationTheory.GroupAlgebra.CharIdempotent`).
- Congruence levels of `GL₂` over the finite adeles and their level group (12.25):
  `IsDedekindDomain.FiniteAdeleRing.level0`, `IsDedekindDomain.FiniteAdeleRing.level1`
  (`TauCeti.RingTheory.DedekindDomain.FiniteAdeleRing.CongruenceLevel`),
  `IsDedekindDomain.FiniteAdeleRing.integralGL_diagGL_mem_level1`
  (`TauCeti.RingTheory.DedekindDomain.FiniteAdeleRing.CongruenceLevel.Determinant`), and the
  lower-right character `TauCeti.GL2K0.lowerRight` of `K₀(I)` with
  `TauCeti.GL2K0.lowerRight_surjective` and its kernel `TauCeti.GL2K1.subgroupOf_GL2K0`
  (`TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Congruence.Level`).

### From TauCetiRoadmap roadmaps

- **AlgebraicVectorBundles.** L0A (sheaf tensor, internal Hom, pullback and duality), L0B
  (finite locally free sheaves and their finite projective affine models), L0C (exterior,
  symmetric and determinant operations). The new construction in 0.4 is descent of an
  associated coefficient along a group torsor, not a second vector-bundle carrier.
- **ReductiveGroups.** Layer 3 (normal subgroup quotients and their representability), Layer 7
  (parabolics, Levis and the dynamic route). ShimuraData §4.9 supplies the central quotient used
  in 0.1; its §3.7 supplies the filtration parabolic used in 0.3's opposite-coefficient adapter.

- **ModularForms.** Layer 10C (the automorphy sheaf on the coarse curve `X(Γ)`) and Layer 2
  (`heckeRingHomCharSpace` and the arithmetic normalization of `T_n`): the analytic side of 11.10
  and 12.14.
- **RepresentationTheory/ClassicalGroups.** Layer 2 (`schurFunctor`) and Layer 3 (`DominantWeight`,
  the theorem of the highest weight for `GLₙ`): complex Schur coefficients of 11.16 and the
  highest-weight labels of 3.3. The rational, nonsplit and integral forms needed for Levi
  coefficients are additional and are specified in 3.3 and 5.10.
- **ReductiveGroupsPartII.** RG2.0a.3 (*deligne-torus*, the cocharacter `μ : z ↦ (z, 1)`): the
  convention for `μ_h`.
- **AdelicAlgebraicGroups.** §4.3 (`Neat.IsNeatLevel`), §4.5 (*Hecke correspondences*;
  *Degree of a Hecke correspondence*; *Cartesian squares of level maps*, which
  needs `U′L = U`): the group-theoretic part of the Hecke targets of Layer 12. §3.1 (*Adelic
  Iwasawa decomposition and integration formula*, whose finite part for `GL₂` and
  `K_v = GL₂(O_v)` is `GL₂(A_{F,f}) = B(A_{F,f})·GL₂(Ô_F)`) and §3.4 (*Finiteness of class
  numbers*, for every linear algebraic group over `F`, applied to the upper Borel `B` of `GL₂`):
  the finiteness of the cusp set in 12.25.
- **ArakelovGeometryAndAbelianHeights.** §§5.1a–5.1d (Poincaré growth along a normal crossings
  divisor, good forms, good metrics and the uniqueness of the extension, Chern forms of good
  metrics): 5.3a–5.3b.
- **CharacteristicClasses.** C4.1–C4.2 (invariant polynomials, Chern–Weil forms and their
  comparison with Chern classes): 5.3b.

### From other roadmaps

| Roadmap and layer | Used for |
|---|---|
| SchemeAndStackFoundations §§1.1, 1.15–1.16, 1.22–1.23, 2.6, 2.18, 4.8–4.9 | torsors and geometric contracted products, fpqc descent, coherent sheaves on stacks, coarse spaces, formal functions and Stein factorization |
| SchemeAndStackFoundations §2.23a | character eigenparts of modules, `⨅ g, Module.End.eigenspace (ρ g) (ψ g)`, the carrier of the eigen-submodules of 12.24–12.26, with their left exactness, filtered colimits and flat base change |
| AlgebraicModuliForArithmeticGeometry §3.1 (`affineFpqcQuasicoherentDescent`, `spaceFpqcQuasicoherentDescent`), §5.3 (`ArithmeticModuli.tame_finite_flat_descent`, for finite algebras) | fpqc descent of coefficients and tame descent of finite algebras |
| AdicSpacesPartIII F0 (`FormalScheme.completion`, `FormalScheme.completion.map`, completion of coherent sheaves, sections near a closed subset after EGA I (10.8.11)) | formal boundary charts |
| ComplexComparisonPartII C0 (`CoherentAnalytification`, `coherentPullbackOperations`), Layer 2 (`projectiveGeometricDictionaries`) | analytification and projective GAGA |
| AbelianSchemesAndArithmeticModuli A4 (`AbelianH1dR`, `AbelianTate`, `exteriorCohomology`) | relative `H¹_dR`, Hodge sequence, Gauss–Manin, Tate modules |
| ShimuraData Layer 2 (the Hermitian symmetric domain, 5.3a), §§3.1–3.6 (variations of Hodge structure), §§3.7–3.9 (parabolic of the Hodge filtration, compact dual, compact dual over the reflex field), §§4.2–4.3, 4.9 | filtration parabolic with its sign and Levi, compact duals and their reflex-field descent, rational variations, additional centre hypotheses and the shared `Z_s`, `Gᶜ` quotient |
| AlgebraicModularFormsAndSerreWeights R15.1 (*Geometric modular forms*, *All-weight analytic comparison*), R15.2 (*The q-expansion principle*, *Integral geometric Hecke operators*, *The equivariant cuspidal sequence*) | the `GL₂` specialization |
| ShimuraVarieties §P.3, Layers 1–2, 4–8, §8.22 | the Borel embedding into a representation's flag variety and homogeneous variations; towers, minimal compactification, CM reciprocity, canonical models, conjugation |
| PELModuli M0, M1.7, M5.2, M5.5 | PEL data, the moduli problem `M_H` with its universal family, the Siegel moduli `A_{g,D,n}` (M5.2) and the unitary datum of signature `(1,1)` (M5.5, `unitaryDatum_U11`) |
| HilbertModularVarietiesAndShimuraCurves H0–H4 | Hilbert data, Deligne–Pappas families, polarization/unit quotients and central kernels; H5.3 (Hilbert Hodge splitting and descent) and H5.4 (algebraic Hilbert weights and central units) supply characteristic-zero coefficients and descent |

### From the logarithmic, perfectoid and derived suppliers

| Roadmap and section | Exact input |
|---|---|
| PerfectoidSpaces Layers P0–P4, §§P6.8, P7.11–P7.12, P7.16 | Almost modules, perfectoid root algebras, tilting, almost purity (§§P3.11–P3.13), profinite products, represented tilde-limits and their gluing, and the pro-étale site. These supply the local algebras and sites; Layer 8 constructs their horizontal logarithmic extensions. |
| PerfectoidTowers §§P8.14, P8.21 | Zariski-closed embeddings and the perfectoid closed-limit construction for compatible closed loci in a tower. 10.6 supplies the strictly compatible Hodge-type toroidal embeddings to which this applies. |
| AdicEtaleGeometry §§A1.2–A1.7, A1.12 | Finite étale chart algebras, stability, étale sites, points and descent, and the pro-étale site. Layer 8 uses these in the pro-Kummer construction over the shared Kummer-étale site. |
| PrismaticCohomologyPartIV §8.60 | `TauCeti.LogAdic.LogStructure`, `logification`, `logPullback`, `IntegralChart`, `KummerEtaleSite`, and `NoetherianFsLogAdicSpace.kummerSite`, `.kummerTopology`, `.LocalSystem`, `.trivialLogSite`; the shared locally noetherian fs carriers specialized in 8.1. |
| AdicSpacesPartII Layer R0; AdicSpacesPartIII Layers F0, R2 | Analytic morphisms and charts; formal completions of locally Noetherian schemes, coherent formal modules and sections near a closed subset; admissible blow-ups and generic fibres. Formal completion uses `FormalScheme.completion` and its map API, compatible with SchemeAndStackFoundations §4.8. |
| PadicHodgeTheory §§0.1, 2.1–2.4, 2.7, 7.1–7.3 | Tate–Sen descent and de Rham rings from PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3; completed structure and period sheaves on perfectoids and profinite products; filtered Poincaré and Faltings; finite-coefficient primitive comparison and finiteness; filtered connections, relative de Rham pairs and the relative Hodge–Tate filtration. The proper and smooth hypotheses are retained. Layer 8 constructs the horizontal-boundary and supported variants. |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.19, R07.2.21, R07.6.6 | The rational Hodge–Tate sequence, the `BT₁` Hasse invariant, and `illusieObstructionHomomorphisms` with its co-Lie cone, square-zero lifting criterion and functoriality. CohomologyComparisons §6.2 supplies the shared cyclotomic-base abelian-family small-Hasse subgroup and quotient package; 10.1 applies it to Siegel families. |
| DerivedModuleAlgebra §§0.4, 0.8 | The full cotangent complex and transitivity triangle used by the co-Lie obstruction argument. |
| DerivedDeRhamCohomology §§1.14–1.22 | Filtered derived categories, filtered completion, completed tensors, and the stated valid exchanges with derived operations. This is the filtered categorical infrastructure of Layers 8 and 9. |
| EnhancedDerivedSheaves §§0.1–0.4, E1.1–E1.4, E1.8, E2:towers.1, E3.1–E3.4 | Enhanced ringed-site operations, extension by zero, quasi-coherent descent, derived inverse limits, coherent diagrams and colimits. Limits are taken in the enhancement. |
| ClassicalAdicEtaleCohomology §8.2 | Proper algebraic/analytic finite-coefficient comparison on the normalized finite covers in Layer 8, before derived inverse limits and rationalization. |
| AdicCoefficientsAndComparisons Layer L0 | Integral coefficient systems, rationalization and completed coefficient operations. |
| EtaleCohomologyFoundations §§0.7, F.2.3, F.5; EtaleDualityAndPerverseSheaves §§0.1–0.6, 2.2 | Localization and proper supports, the exceptional adjoint, finite-coefficient traces and duality, and the compatible recollement. 8.5 constructs the supported logarithmic period comparison and its compatibility with these maps. |
| CohomologyComparisons §§6.1–6.2 | §6.1 supplies the one-boundary-variable modular-curve logarithmic period calculation, used as the compatibility specialization of Layer 8, with no higher-dimensional logarithmic site. §6.2 supplies `smallHasseCanonicalSubgroups` for abelian families of arbitrary dimension, with weak/strong bounds, uniqueness, the point criterion, base change, functoriality, strong quotient identities and polarization compatibility, used by 10.1. |
| RepresentationTheory/LieHighestWeight Layers 2–7 | Highest weights, PBW and universal enveloping algebras, Verma modules and central characters. ArithmeticLocallySymmetricSpaces ALS.F.5 and ALS.4.5 supply the Chevalley–Eilenberg complex and `LocallySymmetric.kostant_splittingField`; Layer 9 specializes its weights and constructs the relative resolution. |

- **ShimuraVarieties §7.0i** (`TauCeti.Shimura.abelian_absolute_hodge`) supplies Deligne's
  theorem and its horizontal abelian-family form, with Betti, de Rham, étale and Tate transport.
  1.2 applies it to the defining tensor family; 1.3 adds canonical-reflex-field descent.
- **AlgebraicModularFormsAndSerreWeights R15.1**, *Integral elliptic logarithmic de Rham
  extension*, supplies the integral rank-two elliptic bundle, Hodge sequence, connection and
  Tate lattice. 5.7 compares its elliptic specialization with this input.

### From the bundle partner ShimuraCompactifications

The geometric inputs are §0.15 `ArithmeticFan.exists_smoothProjective_refinement` with its
invariant integral piecewise-linear polarization, §0.8 `TauCeti.Toric.Relative.torusEmbedding`, §0.11
`TauCeti.Toric.Relative.stratumQuotientIso`, §0.9 `TauCeti.Toric.Relative.faceOpenImmersion`;
§§1.1, 1.3 (the boundary datum of a rational boundary component and its boundary torsors, for
5.3a), §1.4 `CuspLabel`, §1.5 `CuspLabel.arithmeticStabilizer`; §2.3 `ToroidalSpace`, §2.6
`ToroidalSpace.smooth_normalCrossings`, §2.7 `ToroidalSpace.algebraization`, §2.8
`ToroidalSpace.toMinimal`, §3.1 `ToroidalCanonicalModel.general`; §4.1
`ToroidalRefinement`, §4.3 `ToroidalHeckeSpan`, §4.4 `ToroidalRefinement.choice_comparison`,
§4.9 `ToroidalRefinement.pushforward_boundaryIdeal`, §4.10 `ToroidalRefinement.cohomology_iso`,
§5.1 `ToroidalCanonicalModel.general_functorial`; §6.1 `SemiAbelianScheme`, §6.7
`UniversalDegeneration`, §6.12 `MumfordDegeneration.tate_compare`; §7.3 `IntegralToroidalModel`,
§7.4 `IntegralToroidalModel.formalCompletion`, §7.10
`IntegralToroidalModel.strata_detect_geometricComponents`, §7.11
`IntegralToroidalModel.nonneat_descent`, §7.12 `IntegralToroidalModel.logKodairaSpencer`,
§7.13 `IntegralToroidalModel.hodgeLine_semiample`, §7.14
`IntegralToroidalModel.hodgeSectionAlgebra_fg`, §7.17 `IntegralMinimalModel.hodgeLine_ample`;
§8.14 (cusp data and the trace pairing), §8.23 `HilbertModular.toroidal_exists`, §8.25
`HilbertModular.boundary_formal`, §8.38 `HilbertModular.minimal_formal`, and §8.42
`HilbertModular.qExpansion_injective`, on its Layer 8's stated tame-level range.

ShimuraCompactifications §7.21 `IntegralToroidalModel.formallyCanonical` supplies the geometric criterion;
5.10 proves it for its additional general Levi coefficients. Its §4.10 applies to every
finite-rank locally free `E` with `E′=f^*E`; over its field or Dedekind good base it
also allows arbitrary coefficient modules. 5.5 identifies the canonical extensions
with this pullback when §4.10 is applied here. Formal canonicity is the separate
§7.21 boundary property verified in 5.10.
ShimuraCompactifications §5.1 supplies descended geometric maps; 6.2 supplies their
mixed-boundary coefficient comparison.

§7.15 `HodgeLineFJ` is the scalar Fourier–Jacobi expansion, valued in the base-level
modules `Γ(M^Z, p_*Ψ_Φ(ℓ) ⊗ L_Φ^k ⊗_R M)`. 12.2 constructs the comparison of these
modules with the torsor-level modules `Γ(C_Φ, Ψ_Φ(ℓ) ⊗ L_Φ^k ⊗_R M)`, proves it bijective
for flat `M` and under a local-freeness condition on the higher direct images of
`Ψ_Φ(ℓ)`, and reads the coefficients of `HodgeLineFJ` on the torsor through it; no
base-change isomorphism beyond those two cases is assumed from §7.15.

### Boundary and comparison suppliers used by the end theorems

| End targets | Construction in this roadmap | Lower-tier or bundle input |
|---|---|---|
| 11.15, 12.17–12.20 (ramified Hilbert) | 7.1–7.6: open splitting model, cusp classification, ordinary gluing, coefficient lines, completed descent and fibrewise cusp detection | HilbertModularVarietiesAndShimuraCurves H1–H3; ShimuraCompactifications Layers 0–7's generic toric and degeneration machinery |
| 11.21, 12.21 | 10.1–10.8: rational tower, period Levi torsor and finite-algebraic function/coefficient descent | CohomologyComparisons §6.2; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1/R07.2/R07.6; PerfectoidSpaces; PadicHodgeTheory §§2.1–2.4, 7.1–7.3; the partner's finite-level models |
| 12.22 | 8.1–8.4 and 9.1–9.3: local system, ordinary log comparison, relative and geometric dual BGG, degeneration | lower-tier étale, local period, filtered-derived, LieHighestWeight and log Kodaira–Spencer inputs |
| 12.23 | 8.5 and 9.2–9.3: supported period kernels, compact comparison, `−D` dual BGG and duality | EtaleDualityAndPerverseSheaves §§0.1–0.6, 2.2 and the preceding local/ordinary constructions |

Layer 8 extends the smooth pro-étale period theory to horizontal boundary
charts of arbitrary dimension; the modular-curve specialization in
CohomologyComparisons §6.1 supplies the compatible one-variable calculation.
It does not supply the higher-dimensional site or support construction.
Layer 9 specializes ArithmeticLocallySymmetricSpaces ALS.4.5
and adds the relative-resolution calculation beyond LieHighestWeight's Verma/PBW theory. Layer 10 uses only the rational
local period theory from lower roadmaps and these horizontal local results.
The finite-level cohomology decompositions use no completed-cohomology or
perfectoid-tower theorem. The construction order within Layer 10 reads the
independent `qcqsSectionsColimit` (11.19) and coefficient trace
(12.1) before their uses; neither depends on any comparison target.

## References

- **Milne90.** J. S. Milne, *Canonical models of (mixed) Shimura varieties and automorphic vector bundles*. Corrected author revision, 11 March 2018; cited chapter and page numbering. [Milne90]

[Milne90]: https://www.jmilne.org/math/xnotes/AA.pdf

- **Milne88.** J. S. Milne, *Automorphic vector bundles on connected Shimura varieties*. Author TeX copy of Invent. Math. 92 (1988), pp.91–128 [Milne88]

[Milne88]: https://jmilne.org/math/articles/1988aT.pdf

- **LanIntro.** Kai-Wen Lan, *An Example-Based Introduction to Shimura Varieties*. Author-hosted introduction; cited section and printed page numbering. [LanIntro]

[LanIntro]: https://www.kwlan.org/articles/intro-sh-ex.pdf

- **AG.** F. Andreatta, E. Z. Goren, B. Howard, K. Madapusi Pera, *Faltings heights of abelian varieties with complex multiplication*. Version of record, Annals of Mathematics 187 (2018), 391–531 [AG]

[AG]: https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n2-p03-p.pdf

- **CS.** A. Caraiani, P. Scholze, *On the generic part of the cohomology of compact unitary Shimura varieties*. Version of record, Annals of Mathematics 186 (2017), 649–766 [CS]

[CS]: https://annals.math.princeton.edu/wp-content/uploads/annals-v186-n3-p01-p.pdf

- **BCGP.** G. Boxer, F. Calegari, T. Gee, V. Pilloni, *Modularity theorems for abelian surfaces*. arXiv:2502.20645v1, 28 February 2025. [BCGP]

[BCGP]: https://arxiv.org/pdf/2502.20645v1

- **HLTT.** M. Harris, K.-W. Lan, R. Taylor, J. Thorne, *On the rigid cohomology of certain Shimura varieties*. Author-hosted manuscript; cited manuscript page numbering. [HLTT]

[HLTT]: https://www.kwlan.org/articles/rigcoh.pdf

- **HarrisLoc.** M. Harris, *Beilinson–Bernstein localization over Q and periods of automorphic forms*. Author-hosted manuscript; cited manuscript page numbering. [HarrisLoc]

[HarrisLoc]: https://webusers.imj-prg.fr/~michael.harris/BBlocalization_web.pdf

- **HarrisBundles.** M. Harris, *Vector bundles (Cours 2013, 4fibres)*. Author-hosted course notes, 2013. [HarrisBundles]

[HarrisBundles]: https://webusers.imj-prg.fr/~michael.harris/Cours_2013/4fibres.pdf

- **HarrisLog.** M. Harris, *Logarithmic growth (Cours 2013, 8logarithmique)*. Author-hosted course notes, 2013. [HarrisLog]

[HarrisLog]: https://webusers.imj-prg.fr/~michael.harris/Cours_2013/8logarithmique.pdf

- **HarrisToric.** M. Harris, *Torus embeddings (Cours 2013, 7torique)*. Author-hosted course notes, 2013. [HarrisToric]

[HarrisToric]: https://webusers.imj-prg.fr/~michael.harris/Cours_2013/7torique.pdf

- **Deligne.** P. Deligne (notes by J. S. Milne), *Hodge cycles on abelian varieties*. Revised author TeX copy, 1 October 2018, of LNM 900 (1982), pp.9–100 [Deligne]

[Deligne]: https://jmilne.org/math/Documents/Deligne82.pdf

- **Diamond21.** Fred Diamond, *Geometric weight-shifting operators on Hilbert modular forms in characteristic p*. arXiv:2011.14128v2, 18 September 2021. [Diamond21]

[Diamond21]: https://arxiv.org/pdf/2011.14128v2

- **LanPEL.** Kai-Wen Lan, *Arithmetic compactifications of PEL-type Shimura varieties*. Author-hosted thesis revision, 14 March 2021, with book numbering. [LanPEL]

[LanPEL]: https://www.kwlan.org/articles/cpt-PEL-type-thesis-revision.pdf

- **LanErrata.** Kai-Wen Lan, *Arithmetic compactifications of PEL-type Shimura varieties - Errata*. 14 March 2021 [LanErrata]

[LanErrata]: https://www.kwlan.org/articles/cpt-PEL-type-book-pup-err.pdf

- **StacksPrime.** The Stacks Project Authors, *Lemma 10.62.1: prime filtrations of finite modules*. Use the cited tag and numbered statement; chapter numbering follows the linked text. [StacksPrime]

[StacksPrime]: https://stacks.math.columbia.edu/tag/00L0

- **StacksKrull.** The Stacks Project Authors, *Krull's intersection theorem*. Use the cited tag and numbered statement; chapter numbering follows the linked text. [StacksKrull]

[StacksKrull]: https://stacks.math.columbia.edu/tag/00IP

- **StacksColimit.** The Stacks Project Authors, *Filtered colimits and finitely presented modules on algebraic stacks*. Use the cited tag and numbered statement; chapter numbering follows the linked text. [StacksColimit]

[StacksColimit]: https://stacks.math.columbia.edu/tag/0GQZ

- **ConradLuminy.** Brian Conrad, *Reductive group schemes*, in Autour des schémas en groupes I, Panoramas et Synthèses 42–43 (2014); author-hosted copy; page numbers as printed in that copy. [ConradLuminy]

[ConradLuminy]: https://math.stanford.edu/~conrad/papers/luminysga3.pdf

- **StacksTrace.** The Stacks Project Authors, *Section 49.3: Discriminant of a finite locally free morphism* (the trace `Trace_π` of a finite locally free morphism). Use the cited tag; chapter numbering follows the linked text. [StacksTrace]

[StacksTrace]: https://stacks.math.columbia.edu/tag/0BVH

- **StacksProjective.** The Stacks Project Authors, *Finite projective modules*. Use the cited tag and numbered statement; chapter numbering follows the linked text. [StacksProjective]

[StacksProjective]: https://stacks.math.columbia.edu/tag/00NX

- **StacksStein.** The Stacks Project Authors, *Stein factorization for algebraic spaces*. Use the cited tag and numbered statement; chapter numbering follows the linked text. [StacksStein]

[StacksStein]: https://stacks.math.columbia.edu/tag/0A18

- **StacksConnected.** The Stacks Project Authors, *Stein factorization*,
  Lemma 37.53.6, tag 0AY8 (proper reduced total space over a normal integral
  base, with generic global functions equal to the base field).

[StacksConnected]: https://stacks.math.columbia.edu/tag/0AY8

- **MathlibPrime.** Jinzhao Pan and the Mathlib contributors, *Prime filtrations and exact-sequence induction for finite modules*. Mathlib commit 6b7abb3c7686292736be2955bd3eb9ebf63b456a [MathlibPrime]

[MathlibPrime]: https://github.com/leanprover-community/mathlib4/blob/6b7abb3c7686292736be2955bd3eb9ebf63b456a/Mathlib/RingTheory/Ideal/AssociatedPrime/Finiteness.lean

- **EGAI.** A. Grothendieck, with J. Dieudonné, *Éléments de géométrie algébrique I: Le langage des schémas*. Publications Mathématiques de l’IHÉS 4 (1960), journal scan served by Numdam [EGAI]

[EGAI]: https://www.numdam.org/article/PMIHES_1960__4__5_0.pdf

- **LanHigher.** Kai-Wen Lan, *Higher Koecher’s principle*. Author-hosted preprint; cover directs readers to Mathematical Research Letters 23 (2016), 163–199, DOI 10.4310/MRL.2016.v23.n1.a9 for the official version. Locators below use the preprint pagination, not journal pagination. [LanHigher]

[LanHigher]: https://www.kwlan.org/articles/Koecher.pdf

- **Diamond22.** Fred Diamond, *Compactifications of Iwahori-level Hilbert modular varieties*. arXiv:2211.06922v2, 10 April 2025 (PDF cover date) [Diamond22]

[Diamond22]: https://arxiv.org/pdf/2211.06922v2

- **FC90.** G. Faltings and C.-L. Chai, *Degeneration of Abelian Varieties*, Ergebnisse der
  Mathematik und ihrer Grenzgebiete (3) 22, Springer, 1990. Locators use printed book pages.

[FC90]: https://doi.org/10.1007/978-3-662-02632-8

- **Scholze15.** Peter Scholze, *On torsion in the cohomology of locally symmetric varieties*.
  arXiv:1306.2070v2. Locators use the manuscript's Roman chapter/section numbers and printed pages.

[Scholze15]: https://arxiv.org/abs/1306.2070v2

- **PS16.** Vincent Pilloni and Benoît Stroh, *Cohomologie cohérente et représentations galoisiennes*.
  Author-hosted manuscript, Appendix A; manuscript pagination, accessed 16 October 2026.

[PS16]: https://webusers.imj-prg.fr/~benoit.stroh/coco.pdf

- **Lan22.** Kai-Wen Lan, *Closed immersions of toroidal compactifications of Shimura varieties*.
  Author-hosted manuscript, accessed 16 October 2026; manuscript pagination.

[Lan22]: https://www.kwlan.org/articles/cpt-tor-imm.pdf

- **DLLZ.** Hansheng Diao, Kai-Wen Lan, Ruochuan Liu and Xinwen Zhu,
  *Logarithmic adic spaces: some foundational results*. Author-hosted manuscript,
  accessed 16 October 2026; manuscript pagination.

[DLLZ]: https://www.kwlan.org/articles/log-adic.pdf

- **DLLZRH.** Hansheng Diao, Kai-Wen Lan, Ruochuan Liu and Xinwen Zhu,
  *Logarithmic Riemann–Hilbert correspondences for rigid varieties*.
  arXiv:1803.05786v4, 30 October 2022; manuscript pagination.

[DLLZRH]: https://arxiv.org/pdf/1803.05786v4

- **LLZ.** Kai-Wen Lan, Ruochuan Liu and Xinwen Zhu,
  *De Rham comparison and Poincaré duality for rigid varieties*. Author-hosted
  manuscript, accessed 16 October 2026; manuscript pagination.

[LLZ]: https://www.kwlan.org/articles/comp-dual.pdf

- **RC22.** Juan Esteban Rodríguez Camargo, *Locally analytic completed cohomology*.
  arXiv:2209.01057v4, 9 April 2026; manuscript pagination.

[RC22]: https://arxiv.org/pdf/2209.01057v4

- **Mumford77.** D. Mumford, *Hirzebruch's proportionality theorem in the non-compact case*, Invent. Math. 42 (1977), 239–272. Locators use its theorem and page numbering. [Mumford77]

[Mumford77]: https://eudml.org/doc/142502
