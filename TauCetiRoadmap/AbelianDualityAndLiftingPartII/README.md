# Roadmap: abelian duality and lifting, part II: universal vector extensions, lifting of abelian schemes along henselian pairs, and models over weakly complete rings

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group, with the
rank and leading-coefficient formula of Birch and Swinnerton-Dyer, for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. It is
reached through the parts of CrystalsAndSyntomicWindows, AbelianDualityOnToriPartII,
FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV, which take from here the
universal vector extensions of abelian schemes and the models of abelian varieties over weakly
complete rings on the formal route to one of those inputs, the finiteness of one primary part of
`Ш`. It continues AbelianDualityAndLifting, whose dual pairs, Poincaré classes and statements on the
dual it uses.

It works over a henselian pair `(R, I)` with an integer `p ≥ 1` that vanishes in `R/I`. It builds
universal vector extensions in cocycle form, the embedded deformation theory that lifts a
projectively embedded abelian scheme, and weakly complete rings, in which every series `Σ pⁿ xₙ`
whose terms grow at most linearly in degree has a sum. Its headline theorems are these.

- *Lifting with a separating class.* Let `(R, I)` be a henselian pair with `R/I` Noetherian, `p ≥ 1`
  an integer zero in `R/I`, `G` an abelian scheme over `R/I` with a relatively ample line bundle, and
  `P` a line bundle on `G` such that on every fibre the kernel of the Mumford map of `P` has trivial
  `p`-torsion subgroup scheme. Then `G` is the reduction of a projective abelian scheme over `R`. The
  formal library proves this for `R` Noetherian and `R/I` a principal ideal domain, given four named
  classes.
- *Polarised lifting.* Over every henselian pair `(R, I)`, a polarised abelian scheme over `R/I`
  whose polarisation has degree invertible on `R/I` is the reduction of a polarised abelian scheme
  over `R`.
- *Universal vector extensions.* An abelian scheme `A` over a ring `K` has a universal vector
  extension in cocycle form if and only if `H¹(A, O_A)` is a free `K`-module.
- *Models.* Let `p ≥ 1` and `(R, pR)` be a henselian pair with `k = R/pR` Noetherian and every finite
  projective `k`-module free, `A` and `D` abelian schemes over `k` with relatively ample line bundles,
  and `P` a line bundle on `A × D` whose Mumford kernel has trivial `p`-torsion on every fibre, as
  for a dual pair. Then `A` is a retract of the reduction of a projective abelian scheme over `R`
  with a universal vector extension; when `k` is a field this holds for every abelian variety `A`
  (take its dual and the Poincaré bundle). The formal library proves this for `p` prime and a
  nonzerodivisor of `R`, `R` weakly complete at `p` and a quotient of the weak completion of a ring
  of finite type over `ℤ`, and `k` a principal ideal domain (with a dual pair) or a field, given five
  named classes.

AbelianSchemesAndArithmeticModuli gives `E(A)`, rigidity, Mumford maps and the kernels `K(L)`;
SchemeAndStackFoundations gives henselian pairs, embedded deformations, Hilbert schemes and the Euler
sequence; AdicSpacesPartIV gives weak completions, over a complete discrete valuation ring and over
any subring; PELModuli gives the Siegel moduli stacks behind polarised lifting.

Layer 1 below treats weakly complete rings and universal vector extensions; Layer 2 lifts flat closed
subschemes and full projective embeddings of abelian schemes along henselian surjections; Layer 3
proves the lifting theorems and the existence of models.

## Conventions

- **Rings, schemes, universes.** Rings are commutative. Schemes lie in one universe; the formal
  library OAI26lib works with `Scheme.{0}` and rings in `Type`, and "proved in the formal library"
  refers to that case. "Of finite type over `R`" means separated and of finite type over `Spec R`.
  `p` is a natural number unless a statement says it is prime.
- **Two kinds of objects.** Sections 1.1, 1.2, 2.3, 2.4 and 3.5 are stated, as the formal library
  states them, for the objects of AbelianDualityAndLifting §1.1: commutative groups over a scheme `S`
  (commutative group objects over `S`, separated and of finite type) with their points over
  ring-valued points of `S`, sections over a morphism, Cartesian arrows along a morphism of bases,
  pairings `P ∈ Pic(G ×_S H)` with values `P(x, y)`, biadditivity and dual pairs
  (AbelianDualityAndLifting §1.1 (b)), rows, same rows and faithful pairings (AbelianDualityAndLifting
  §1.1 (c), (d)); an *abelian scheme* there is such a group that is smooth with geometrically connected
  fibres and projective in the sense of DivisorClassesOnSurfacesOverFiniteFields §10.1 (a closed
  immersion into `S × ℙ^N_ℤ` over `S`), and a dual pair is one of such abelian schemes. Points, `Pic`,
  `H¹(X, O_X)` and the Lie algebra are those of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1:
  Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass` and
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`. Sections 1.6 and 3.7–3.9 are stated for
  *the Tau Ceti objects*: the abelian schemes of AbelianSchemesAndArithmeticModuli §A0.1 (Tau Ceti's
  `TauCeti.AlgebraicGeometry.AbelianScheme`), their polarisations (AbelianSchemesAndArithmeticModuli
  §A2.5), Mumford maps (AbelianSchemesAndArithmeticModuli §A2.3), line-bundle classes and the
  cohomology of quasi-coherent modules; in 1.6 the universal vector extension of 1.2(c) is read with
  `A` such an abelian scheme. Every abelian scheme of the first kind is one of the second kind, and one
  of the second kind with a closed immersion into `S × ℙ^N_ℤ` over `S` is one of the first kind
  (AbelianDualityAndLifting §1.1 (a)).
- **Routes and statuses.** A *complete route* uses only Mathlib, the pinned Tau Ceti, cited sections
  of other roadmaps and earlier sections. It proves the statement for the line classes and
  cohomology just named; it reaches the formal library's own objects only through the
  identifications described in DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, which no
  statement here asserts. *The library's route* is the route the formal library takes for a
  statement stated exactly, given step by step. "Proved in the formal library" means a declaration
  with a closed term there; the entry for OAI26lib under References names it.
- **Named classes.** Some statements assume named classes, as the formal library does: (Rig), the
  rigidity statement among the instance arguments in the Conventions of AbelianDualityAndLifting
  (`Γ(S, O_S) → Γ(A, O_A)` bijective for every abelian scheme `A` over a locally Noetherian `S`);
  *the lower bound*, the inequality `rdim_x(A) ≤ h¹(A, O_A)` for every abelian variety `A` over a field
  and every point `x` of `A` (AbelianDualityAndLifting §1.2 (b)); *the class of the dual*, the sixteen
  statements on the dual of AbelianDualityAndLifting §2.4, of which this roadmap uses (existence),
  (pair), (swap) and (polar); and four classes stated here, (BC) in 1.2(d), (UV) in 1.2(e), (Hilb)
  in 2.3(c) and (Mod) in 3.5(e), each with its proof. "Given (Rig)" means the statement assumes it.
  No statement here assumes the resolution statement (R) or (R₀) of
  DivisorClassesOnSurfacesOverFiniteFields §10.6; the formal library's closed terms of the class of
  the dual and of the lower bound pass through (R₀).
- **Numbering.** The sections are numbered across the layers: Layer 1 holds 1.1, 1.2 and 1.6, Layer 2
  holds 2.3 and 2.4, Layer 3 holds 3.5, 3.7, 3.8 and 3.9. The clause letters and the labels (BC),
  (UV), (Hilb), (Mod), (H1), (H2), (c1), (c2), (d1), (d2) are fixed.
- **Needs lines and Dependencies.** They cite the sections of the other roadmaps, AbelianDualityAndLifting
  included, by the roadmap's name and the section's number after a section sign.
- **Cocycle sign.** A trivialisation `t` of an additive cocycle `c` satisfies
  `t(φ_*x) = φ(t(x)) + c(x, φ)`; so every rule `t`, natural or not, defines the cocycle
  `c_t(x, φ) = t(φ_*x) − φ(t(x))`, of which it is a trivialisation.
- **Separation sign.** For sections `x`, `z` of a group `A` over the same base and `L ∈ Pic A`,
  `δ_x(z) = (x + z)^*L − x^*L` (`translationDifference`). Over an abelian variety,
  `δ_x(z) − δ_0(z) = P(x, φ_L z)` for the Poincaré class `P`, so `δ_x(z)` is independent of `x`
  exactly when `z ∈ K(L) = ker φ_L`.

**Checks.**

- Cocycle sign: on `X = Spec ℤ`, which has one point `x` over every ring, take the rule `t_R = 1` if
  `R` is a field and `t_R = 0` otherwise. For `φ : ℤ → ℚ`, `c_t(x, φ) = t_ℚ − φ(t_ℤ) = 1 − 0 = 1`, and
  the section `x ↦ (x, t(x))` of `P_(c_t)` is natural: `φ_*(x, 0) = (x, 0 + 1) = (x, t_ℚ)`. With the
  opposite sign, `φ_*(x, 0) = (x, −1) ≠ (x, t_ℚ)`, and `t` would not be a trivialisation. A rule that is
  natural, such as `t(x) = x^*u` on `Spec ℤ[u]`, gives the zero cocycle.
- Separation sign: for an elliptic curve `E` over a field and `L = O(m·0)`, `φ_L = [m]` under the
  positive self-duality (AbelianSchemesAndArithmeticModuli §A2.3), so `K(L) = E[m]`; for `m = 1` every
  `z ≠ 0` changes `δ_x(z)` with `x`.

## Layer 1: Rings and universal vector extensions

### 1.1 Weakly complete rings, reductions and homomorphisms after base change

**(a) Weak completeness.** Let `A` be a ring, `C ⊆ A` a subring and `p ∈ ℕ`. Linear growth over `C`,
sums, weak completeness over `C` at `p`, the weak completion `W` of `A` over `C` at `p`, weak
completeness at `p` with the weak completion `A†`, and dagger-finite rings are those of
AdicSpacesPartIV §F1.19: a sequence `(xₙ)` in `A` has linear growth over `C` if some finite
`s ⊆ A` makes every `xₙ` a `C`-linear combination of products of at most `n + 1` elements of `s`;
`a` is a sum of `(xₙ)` if `a ≡ x₀ + p x₁ + ⋯ + p^(n−1) x_(n−1)` modulo `pⁿA` for every `n`; `A` is
weakly complete over `C` at `p` if `⋂ₙ pⁿA = 0` and every sequence of linear growth over `C` has a
sum; `W` is the subring of `∏ₙ A/pⁿA` of the reductions of the partial sums of the sequences of
linear growth over `C`; "at `p`" alone, and `A†`, refer to the image of `ℤ`; and a ring is
dagger-finite at `p` if it is a quotient of `B†` for some ring `B` of finite type over `ℤ`. Define
`A` to be a *test ring at `p`* if it is weakly complete at `p` and either `p = 0` in `A` or `p` is a
nonzerodivisor of `A`.

Prove:

- (i) A `p`-adically complete and separated ring is weakly complete over every `C`; weak completeness
  over `C = A` is `p`-adic completeness with separatedness; weak completeness over `C` passes to every
  smaller subring; every ring in which `p = 0` is a test ring at `p` (`pⁿA = 0` for `n ≥ 1`, and `x₀`
  is a sum of `(xₙ)`).
- (ii) For all `A`, `C` and `p`, from AdicSpacesPartIV §F1.19(a): weak completion is a functor, `A → W`
  is bijective when `A` is weakly complete over `C`, and the weak completion over `C = A` is the
  `p`-adic completion of `A`.
- (iii) For every `p ∈ ℕ`, a ring dagger-finite at `p` is Noetherian and weakly complete at `p`, and
  `R′†` is dagger-finite at `p` for every `R′` of finite type over such an `R`; for `p` prime this is
  AdicSpacesPartIV §F1.19(b).
- (iv) Two further cases, for `T` weakly complete at `p`. If a finite `s ⊆ T` meets every class modulo
  `pT` (for instance when `T` maps onto a finite ring with kernel `pT`), `T` is dagger-finite at `p`:
  every element is a sum of a sequence with terms in `s`, so the extension
  `ℤ[X_b : b ∈ s]† → T` of `X_b ↦ b` is onto. If `R` is dagger-finite at `p`, a quotient of `B†`,
  `f : R → T` a ring map and `X ⊆ T` finite, the image of the extension `(B[X])† → T` is a subring of
  `T`, dagger-finite at `p`, containing `X` and `f(R)` (the two extensions of `B → T` to `B†` agree).
- (v) *Flatness*, for every `p ∈ ℕ`: for `R` dagger-finite at `p` and `R′` of finite type over `R`, the
  canonical map `R′ → R′†` is flat. Route: `R′` is Noetherian and `R′†` is dagger-finite at `p`, hence
  Noetherian with `p` in its Jacobson radical; `R′†/pⁿR′† = R′/pⁿR′`, so the `p`-adic completions of
  `R′` and `R′†` agree; that completion is flat over the Noetherian `R′` (Mathlib
  `AdicCompletion.flat_of_isNoetherian`) and faithfully flat over `R′†` (Tau Ceti
  `AdicCompletion.faithfullyFlat_of_le_jacobson`); a ring map whose composite with a faithfully flat
  map is flat is flat.

The weak-completeness predicate is invariant under ring isomorphisms carrying `C` to its image, and a
sum, when it exists, is unique, by separatedness.

**(b) Reductions.** A ring map `π : R → k` is a *reduction at `p`* if it is onto and `π(x) = 0`
exactly when `p` divides `x`, that is `ker π = pR`.

**(c) Homomorphisms after base change.** Let `A` be a commutative group over `Spec k`, `B` one over
`Spec l` (AbelianDualityAndLifting §1.1 (a)), and `s : k → R`, `t : l → R` ring maps. A *homomorphism
from `A` to `B` over `(s, t)`* is, for every ring map `j : R → T`, an additive map from the points of
`A` over `j ∘ s` to the points of `B` over `j ∘ t`, natural in `T`: a homomorphism `A_R → B_R` of the
base changes. Prove that these form an abelian group, compose over a common middle base, and base
change along every `R → R′`; that a homomorphism `A → B` over `k` gives one over `(s, s)`; and that,
for Cartesian arrows `X → A` along `Spec s` and `Y → B` along `Spec t`, homomorphisms from `A` to `B`
over `(s, t)` correspond bijectively and additively to homomorphisms `X → Y` over `R`, compatibly with
composition.

**(d) Free flat modules.** A ring `R` *has free flat modules* if every finite flat `R`-module is free.
A principal ideal domain has free flat modules (Mathlib `Module.free_of_finite_type_torsion_free`:
finite torsion-free modules over it are free).

**Comparison.** For `A` finitely generated over its subring `C`, the weak completion of `A` over `C`
at `p` is Tau Ceti's `TauCeti.Dagger.weakCompletion` with `O = C` and `π = p`, a subring of the
`p`-adic completion (AdicSpacesPartIV §F1.19). For `p` prime and `B` of finite type over `ℤ`, `B†` is
the weak completion `(B ⊗ ℤ_p)†` of AdicSpacesPartIV §F1.5 (AdicSpacesPartIV §F1.19(b)); by the
presentation there, a ring is dagger-finite at `p` exactly when it is a weakly complete finitely
generated `ℤ_p`-algebra `ℤ_p⟨Y⟩†/J` (Tau Ceti `TauCeti.Dagger.IsWeaklyCompleteFG`).

**Checks.**

- `ℤ_p` is a test ring at `p`, and `ℤ† = ℤ_p`: every integer sequence has linear growth over `ℤ`
  (take `s = {1}`), so `ℤ†` is the whole `p`-adic completion.
- `ℤ` is not weakly complete at `p ≥ 3`, as `1 − p` is not a unit; at `p = 2`, `1 − 2·2 = −3` is not a
  unit, and the sequence `0, 1, 0, 1, …` has the `2`-adic sum `2/(1 − 4) = −2/3 ∉ ℤ`.
- `ℤ_(p)` is not weakly complete at `p`, although `1 − pa` is a unit for every `a`: the sequence with
  `xₙ = 1` when `n` is a square and `0` otherwise has linear growth over `ℤ`, and its `p`-adic sum
  `Σ_k p^(k²)` has non-periodic digits, so it is not rational. The unit condition alone does not
  characterise weak completeness.
- At `p = 0` every ring is weakly complete, hence a test ring (`p = 0` in it), and the weak completion
  is `A`. At `p = 1` only the zero ring is weakly complete, since `⋂ 1ⁿA = A`.
- `ℤ[√−5]` does not have free flat modules: the ideal `(2, 1 + √−5)` is finite and flat (projective of
  rank one) but not principal, so not free. A Dedekind domain need not have free flat modules.
- `ℤ → 𝔽_p` is a reduction at `p`, and so is `ℤ_p → 𝔽_p`; `ℤ_p → 𝔽_p` with `p` replaced by `p²` is not
  (`p ∉ p²ℤ_p` maps to `0`).

*Status.* Complete route for the definitions, for (c), (d) and for (i), (ii) and (iv); the
statements (iii) on dagger-finite rings have a complete route (AdicSpacesPartIV §F1.19(b)) for `p`
prime and the library's route for other `p`, which is that the `p`-adic completion of `B`, a
Noetherian ring, is faithfully flat over `B†`, whence `B†` is Noetherian. (c), (d), the statements
(ii) on weak completions and the statements (iii) and (iv) on dagger-finite rings, the last three
for every `p ∈ ℕ`, are proved in the formal library with no class argument; (v) is proved there for
every `p ∈ ℕ`, also with no class argument, with a complete route for `p` prime and the library's
route otherwise.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; AdicSpacesPartIV §§F1.5 and F1.19;
Mathlib `AdicCompletion.flat_of_isNoetherian`, `Module.free_of_finite_type_torsion_free`,
`Module.Flat`; Tau Ceti `AdicCompletion.faithfullyFlat_of_le_jacobson`,
`TauCeti.Dagger.weakCompletion`, `TauCeti.Dagger.IsWeaklyCompleteFG`; AbelianDualityAndLifting §1.1.

### 1.2 Universal vector extensions in cocycle form

**(a) Additive cocycles.** An *additive cocycle* on a scheme `X` is a rule assigning `c(x, φ) ∈ T` to
every ring `R`, point `x ∈ X(R)` and ring map `φ : R → T`, with
`c(x, ψ ∘ φ) = ψ(c(x, φ)) + c(φ_*x, ψ)`. A *trivialisation* of `c` is a rule `t(x) ∈ R` with
`t(φ_*x) = φ(t(x)) + c(x, φ)`. Cocycles form a group and pull back along morphisms `Y → X`. Prove that
`P_c(R) = X(R) × R`, with `φ_*(x, t) = (φ_*x, φ(t) + c(x, φ))`, is a `𝔾_a`-torsor over `X`, trivial
over every affine scheme over `X`, whose sections are the trivialisations of `c`; that every
`𝔾_a`-torsor over `X` arises so; and hence that cocycles modulo those with a trivialisation form a
group isomorphic to `H¹(X, O_X)`. Route: classes of fppf `𝔾_a`-torsors are the first cohomology of
the big fppf site (SchemeAndStackFoundations §§1.15 and 2.3); for the sheaf of a quasi-coherent
module this is Zariski cohomology (SchemeAndStackFoundations §§2.9 and 2.10,
*quasiCoherent_topology_comparison*), which vanishes on affine schemes (SchemeAndStackFoundations
§2.6); so every such torsor is trivial over each affine scheme over `X`, and choosing a section
`σ(x)` over each point `x` gives the cocycle `c(x, φ) = φ_*σ(x) − σ(φ_*x)`.

**(b) Vector extensions with coordinates.** For a commutative group `A` over a scheme `S`: a number
`n`, a commutative group `E` over `S`, a homomorphism `q : E → A` and, for every ring `T` and
`T`-point `s` of `S`, an additive map `i_s : Tⁿ → E(s)`, natural in ring maps and injective, with
image the kernel of `q` on `E(s)`; and `q` onto on the points over every `s`. So `E` is an extension
of `A` by `𝔾_aⁿ` with a chosen basis of the kernel. The last clause holds for every such extension:
the fibre of `q` over a point of `A` with values in a ring is a `𝔾_aⁿ`-torsor over an affine scheme,
trivial by (a). Tau Ceti has a section for extensions of affine group schemes by the vector group of
a projective module (`TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection`).

**(c) Universality.** Let `A` be over `Spec K`, `s : K → R` a ring map and `𝒯` a class of rings. A
*normalised cocycle over `s`* is a rule `c(φ; x) ∈ D` for rings `T`, `D` of `𝒯` under `R`, a map
`φ : T → D` over `R` and `x ∈ A(T)`, with `c(φ; 0) = 0` and `c(ψ ∘ φ; x) = ψ(c(φ; x)) + c(ψ; φ_*x)`.
A *splitting* of `c` on a vector extension `E` is a rule `σ(z) ∈ T` for `z ∈ E(T)` with `T` in `𝒯`
under `R`, such that `σ(0) = 0`, `σ(z + i(r·v)) = σ(z) + r·σ(i(v))` for `r ∈ T` and `v ∈ Tⁿ`, and
`σ(φ_*z) = φ(σ(z)) + c(φ; q z)`; so `σ ∘ i` is `T`-linear. `E` is *universal over `s` for `𝒯`* if
every normalised cocycle has exactly one splitting and every rule `f_T : A(T) × A(T) → T` natural in
the rings of `𝒯` under `R` is constant, `f(x, y) = f(0, 0)`. A *universal vector extension* of `A` is
a vector extension with coordinates such that `A` is an abelian scheme, `n` is the relative dimension
of `A` at every point, `E` is smooth over `K`, and `E` is universal over every `s : K → T` for the
class of all rings. It is `E(A)` of AbelianSchemesAndArithmeticModuli §A4.2 with a basis of
`ω_(A^∨)` (Comparison below). The formal library has a second notion of universal vector extension,
which it describes as the one for characteristic zero; it is not this one.

**(d) (BC), the library's class.** Let `R` be a Noetherian domain, `f : X → Spec R` projective and
smooth, `i ∈ ℤ` and `n ∈ ℕ`. If for every field `k` and every `R → k` the base change `X_k` has
`dim_k Hⁱ(X_k, O) = n`, then `Hⁱ(X, O_X)` is a finite flat `R`-module, and for every ring map
`R → R′` and every base change `X′` of `X` along it, `Hⁱ(X, O_X) ⊗_R R′ → Hⁱ(X′, O_(X′))` is
bijective. Here `Hⁱ` is the cohomology of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, `0`
for `i < 0`. It is the case of JacobianChallenge §C.2 with `F = O_X` on a reduced Noetherian affine
base. Route: JacobianChallenge §C.2 gives a bounded complex `K` of finite projective `R`-modules
with `Hⁱ(X′, O) = Hⁱ(K ⊗ R′)` for every `R′`; by Grauert there, `Hⁱ(K)` is finite locally free of
rank `n` and `Hⁱ(K) ⊗ κ(y) → Hⁱ(K ⊗ κ(y))` is onto at every prime `y`. Write `W` for the cokernel of
`d : Kⁱ → K^(i+1)`; for every `R`-module `M` the cokernel of `Hⁱ(K) ⊗ M → Hⁱ(K ⊗ M)` is
`Tor₁(W, M)` (tensor `0 → im d → K^(i+1) → W → 0` and `0 → Hⁱ(K) → Kⁱ/im d^(i−1) → im d → 0` with
`M`), so `Tor₁(W, κ(y)) = 0` at every `y` and the finite module `W` is flat, hence projective; then
both sequences split, `Tor₁(W, M) = 0` and `Hⁱ(K) ⊗ M → Kⁱ/im d^(i−1) ⊗ M` is injective, so
`Hⁱ(K) ⊗ R′ → Hⁱ(K ⊗ R′)` is bijective for every `R′`.

**(e) Existence.** Let `R` be a Noetherian domain with free flat modules (1.1(d)) and `A` an abelian
scheme over `Spec R`. Given (Rig), (BC) and the lower bound, `A` has a universal vector extension.
(UV), the library's class: for `R` a principal ideal domain and `A` an abelian scheme over `Spec R`,
`A` has a universal vector extension. Route: the relative dimension `n` of `A` is constant (`Spec R`
is connected) and `ω_(A^∨)` is finite locally free of rank `n` (AbelianSchemesAndArithmeticModuli
§§A1.3 and A2.1(2)), so free (1.1(d)); for a basis `u : ω_(A^∨) ≅ Rⁿ`, `E(A)` of
AbelianSchemesAndArithmeticModuli §A4.2 with `i` the inverse of `V(u)` is a vector extension with
coordinates of rank `n` whose map `u` in the Comparison is this isomorphism, hence universal; no
class argument is used. (UV) follows by 1.1(d). Recorded, the library's route, which does not use
`E(A)`: it builds `E` as the fibre product over `A` of the `𝔾_a`-torsors of cocycles (a) of a basis
of `H¹(A, O_A)`, a free module stable under base change by (BC) and AbelianDualityAndLifting §1.2 on
the fibres, with the group law given by the primitivity of these classes, and proves universality
from the basis and the constancy of functions ((Rig), and (BC) in degree `0`).

**Comparison.** Let `A` be an abelian scheme over `Spec K` of relative dimension `n` and `(E, q, i)` a
vector extension with coordinates of rank `n`. AbelianSchemesAndArithmeticModuli §A4.2 gives a unique
linear `u : ω_(A^∨) → Kⁿ` and a unique homomorphism of extensions `h : E(A) → E` inducing `V(u)` on
the kernels. Prove: `E` is a universal vector extension if and only if `u` is an isomorphism, and
then `h` is an isomorphism. Route: over `s : K → T`, normalised cocycles are the additive cocycles
on `A_T` vanishing along `0`, and every class of `H¹(A_T, O)` has one (a). A splitting `σ` of `c`
with `λ = σ ∘ i` is an isomorphism of `𝔾_a`-torsors `λ_*E_T → P_c` respecting the points over `0`:
given `λ` there is at most one, functions on `A_T` being constant (AbelianSchemesAndArithmeticModuli
§A0.3(1), which for the abelian scheme `A × A` gives the last clause of (c)), and there is one exactly
when the classes agree. So `E` is universal over `s` if and only if `λ ↦ [λ_*E_T]`,
`Hom_T(Tⁿ, T) → H¹(A_T, O)`, is bijective; this map is `Θ_T(λ ∘ u)`, where `Θ_T(μ) = [μ_*E(A)_T]` is
the bijection of AbelianSchemesAndArithmeticModuli §A4.2 for `F = O` followed by
`Ext¹(A_T, 𝔾_a) → H¹(A_T, O)`. That last map is injective: a section `σ` of an extension with
`σ(0) = 0` is additive, `σ(x + y) − σ(x) − σ(y)` being a function on `A_T × A_T` vanishing at `0`. By
AbelianSchemesAndArithmeticModuli §A4.2 (naturality, base change), `Θ_T` is the base change
of `Θ_K`, a linear map of finite locally free `K`-modules of rank `n`
(AbelianSchemesAndArithmeticModuli §§A1.3, A2.1(2) and A4.4(1)) that is injective, hence bijective,
on field fibres: an isomorphism. So `E` is universal over every `s` exactly when `u` is an
isomorphism; `h` is then one, as `V(u)` and `id_A` are, and `E` is smooth over `K`, being a torsor
over the smooth `A` under the smooth group `𝔾_aⁿ` (SchemeAndStackFoundations §1.35).

**Checks.**

- `A = Spec K`: `n = 0`, `E = A`; every normalised cocycle and every splitting is `0`, every rule
  `f` is constant, and `E` is a universal vector extension.
- For an elliptic curve over a field, `n = 1` and `H¹(A, O_A)` is a line.
- The cocycle identity at `φ = ψ = id` gives `c(x, id) = 2c(x, id)`, so `c(x, id) = 0`; and
  `P_c` is a functor: `(ψφ)_*(x, t)` and `ψ_*(φ_*(x, t))` both have second coordinate
  `ψφ(t) + ψ(c(x, φ)) + c(φ_*x, ψ)`.
- The linearity clause of a splitting is needed. For an elliptic curve `C` over `𝔽_p`,
  AbelianSchemesAndArithmeticModuli §A4.2 gives `h : E(C) → 𝔾_a` restricting to `ψ(t) = tᵖ − at` on the
  kernel, where Frobenius acts on the line `H¹(C, O_C)` by `a ∈ 𝔽_p` (for another `a` the pushout
  `Fr(c) − a·c` of the class `c` of `E(C)` along `ψ` is not `0` and no such `h` exists). For the zero
  cocycle, `σ = 0` and `σ = h` both satisfy `σ(0) = 0`, naturality and
  `σ(z + i(v)) = σ(z) + σ(i(v))`, but only `0` satisfies `σ(z + i(r·v)) = σ(z) + r·σ(i(v))`, because
  `ψ(rv) ≠ rψ(v)` for `r ∉ 𝔽_p`. Without it uniqueness of splittings fails.
- (BC) for `R` a field is flat base change; for `X = ℙ¹_R` and `i = 1`, `n = 0` and `H¹(X, O_X) = 0`.
  For `i < 0`, `Hⁱ = 0`, so the hypothesis holds only with `n = 0`.
- The cokernel formula of the route of (BC): for `K = [R →(t) R]` in degrees `0, 1` over `R = k[t]`
  and `i = 0`, `W = R/(t)`, `H⁰(K) = 0`, and `H⁰(K ⊗ κ(0)) = k = Tor₁(R/(t), κ(0))`, while at `t ≠ 0`
  both are `0`; `h⁰` jumps at `0`, the hypothesis of (BC) fails, and so does base change.

*Status.* (a)–(c): complete route, definitions, with the identification in (a) argued here; (d):
complete route, proved in the formal library with no class argument; the Comparison: complete route;
(e): complete route, proved in the formal library given (Rig), (BC) and the lower bound.

*Needs:* §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; JacobianChallenge §C.2;
SchemeAndStackFoundations §§1.15, 1.35, 2.3, 2.6, 2.9 and 2.10; AbelianSchemesAndArithmeticModuli
§§A0.3, A1.3, A2.1, A4.2 and A4.4; Tau Ceti
`TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection`; AbelianDualityAndLifting §§1.1 and
1.2.

### 1.6 Universal vector extensions over every ring

For every ring `K` and every abelian scheme `A` over `Spec K`, `A` has a universal vector extension
if and only if the `K`-module `H¹(A, O_A)` is free. Its rank is then the relative dimension of `A`,
which is constant on `Spec K`. Route. If: `H¹(A, O_A) ≅ Lie(A^∨)` (AbelianSchemesAndArithmeticModuli
§A4.2) is free of some rank `m`, so `ω_(A^∨)` is free of rank `m`; as `R¹π_*O_A` is locally free of
rank the relative dimension (AbelianSchemesAndArithmeticModuli §A4.4(1)), `A` has constant relative
dimension `m`; a basis gives a vector extension `E(A)` with coordinates whose map `u` is an
isomorphism, universal by the Comparison of 1.2. Only if: for a universal vector extension of rank
`n`, the Comparison at `T = K` makes `Hom_K(Kⁿ, K) → H¹(A, O_A)`, `λ ↦ [λ_*E]`, a `K`-linear
bijection. So 1.2(e) and (UV) follow from 1.6 for the Tau Ceti objects, without (Rig), (BC), the
lower bound or the domain hypothesis: over a ring with free flat modules, `H¹(A, O_A)`, finite
locally free by AbelianSchemesAndArithmeticModuli §A4.4(1), is free.

**Checks.**

- `K = 0`: `Spec K` is empty, `H¹ = 0` is free, and every vector extension with coordinates is
  universal.
- A base with two components: for `K = k × k` and `A` an elliptic curve over the first factor and the
  square of one over the second, `H¹(A, O_A) = k × k²` is projective but not free, the relative
  dimension takes the values `1` and `2`, and no `n` satisfies the rank clause of a universal vector
  extension.
- Over `ℤ_p`, every abelian scheme has one, `ℤ_p` being a principal ideal domain.

*Status.* Complete route, through the Comparison of 1.2.

*Needs:* §1.2; AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2 and A4.4;
SchemeAndStackFoundations §1.35.

### Examples

- For `R = ℤ_p` and an elliptic curve `A` over `ℤ_p`, the universal vector extension is `E(A)`, an
  extension of `A` by `𝔾_a`, with the coordinate given by a basis of the line `ω_(A^∨)`.
- `𝔽_p[[t]]` is a test ring at `p`, as is every ring with `p = 0`; it is not dagger-finite at `p`,
  since a quotient of `B†` in which `p = 0` is a quotient of `B†/pB† = B/pB`, finitely generated over
  `𝔽_p`, while `𝔽_p[[t]]` has uncountable dimension. `ℤ[t]† = ℤ_p⟨t⟩†` (AdicSpacesPartIV §F1.19(b)
  with AdicSpacesPartIV §F1.5) is dagger-finite at `p` with `p` a nonzerodivisor.

### Dependencies

1.1 needs DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, AbelianDualityAndLifting §1.1,
AdicSpacesPartIV §F1.5 and AdicSpacesPartIV §F1.19, with Mathlib and Tau Ceti. 1.2 needs 1.1,
AbelianDualityAndLifting §§1.1 and 1.2,
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, JacobianChallenge §C.2,
SchemeAndStackFoundations §§1.15, 1.35, 2.3, 2.6, 2.9 and 2.10, and
AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2 and A4.4. 1.6 needs 1.2,
AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2 and A4.4, and SchemeAndStackFoundations §1.35.

## Layer 2: Embedded lifting

### 2.3 Lifting a flat closed subscheme along a henselian surjection

**(a) Henselian surjections.** A ring map `p : R → S` is a *henselian surjection* if it is onto, its
kernel lies in the Jacobson radical of `R`, and for every smooth ring map `f : R → P` and every
`g : P → S` with `g ∘ f = p` there is `x : P → R` with `x ∘ f = id` and `p ∘ x = g`. Prove that this
holds exactly when `p` is onto and `(R, ker p)` is a henselian pair (Mathlib `HenselianRing`).
Route: SchemeAndStackFoundations §0.14: étale algebras are smooth, so the lifting property gives the
second characterisation there (Tau Ceti `TauCeti.henselianRing_iff_forall_comp_surjective`);
conversely the ideal of a henselian pair lies in the Jacobson radical and *henselian_smooth_lifting*
gives `x`.

**(b) Small extensions, liftable, unobstructed.** A *small extension* is a pair of surjections
`q : B → A`, `r : A → k` with `B` a local ring and `k` a field, and an element `ε ≠ 0` of `B` killed by
the maximal ideal with `ker q = (ε)` (SchemeAndStackFoundations §4.2 has it for `B` Artinian). For a
ring map `q : B → A`, `X` of finite type over `A`, `Y` of finite type over `B` and `i : X → Y`, `i` is
*liftable along `q`* if there are `X′` flat of finite type over `B`, a closed immersion `i′ : X′ → Y`
over `B` and a Cartesian arrow `c : X → X′` along `Spec q` with `i′ ∘ c = i`. For `p : R → S`, `X`
over `S`, `Y` over `R` and `i : X → Y` over `Spec p`, `i` is *unobstructed* if, for every small
extension with `A` and `B` Artinian local, all ring maps `b : R → B` and `a : S → k` with
`r ∘ q ∘ b = a ∘ p`, every `U` flat of finite type over `A` with a closed immersion `j : U → Y_B` over
`Spec q`, and every `Z` over `k` that is the base change of `U` along `r` and of `X` along `a`,
compatibly with `j` and `i`, the map `j` is liftable along `q`.

**(c) (Hilb), the library's class.** Let `R` be Noetherian, `S` a principal ideal domain,
`p : R → S` a henselian surjection, `X` flat of finite type over `S`, `Y` flat and projective over
`R`, and `i : X → Y` a closed immersion over `Spec p`. If `i` is unobstructed, then `i` is liftable
along `p`: some closed subscheme `X′ ⊆ Y`, flat over `R`, has `X′ ⊗_R S = X`. Route: `Y` carries a
relatively very ample sheaf and `X` is a closed subscheme of `Y ⊗ S` flat over `S`. Unobstructedness
is the lifting condition of SchemeAndStackFoundations §4.28(a) at every point of `Spec S`, the
kernels there being reached by small extensions; SchemeAndStackFoundations §4.28(b) for the henselian
pair `(R, ker p)` of (a) gives `X′`. The route uses neither that `S` is a principal ideal domain nor
flatness of `Y`: (Hilb) is the case of SchemeAndStackFoundations §4.28(b) with those hypotheses added.
At a point `s` of `Spec S`, the tangent space of the fibre of the Hilbert scheme at the point given by
`X` is `H⁰(X_s, N)`, `N` the dual of the conormal sheaf of `X_s` in `Y_s`
(AlgebraicModuliForArithmeticGeometry §8.4, where it is `Hom(I_(X_s), O_(X_s))`); when `X_s` is
regularly immersed in `Y_s`, unobstructedness asks the obstruction of SchemeAndStackFoundations
§4.27(a) in `H¹(X_s, N) ⊗ J` to vanish on every small extension. Recorded, the library's route,
which builds no Hilbert scheme: it forms a chart, an
`R`-algebra `P` of finite type with a point `v : P → S` over `p` whose points cut out closed
subschemes of base changes of `Y`, the one at `v` being `X`; the points at which the subscheme cut
out is flat are stable under base change and lift along small extensions (by unobstructedness, the
solution of the lifting problem in the chart being unique); an abstract closure statement for such
sets over a henselian pair gives `x : P → R` over `v`, and the subscheme at `x` is `X′`.

**Checks.**

- `X = Y ⊗ S`: `X′ = Y`. `X` empty: `X′` empty.
- The Jacobson condition alone does not make a henselian surjection: `ℤ_(5) → 𝔽_5` has kernel in the
  Jacobson radical of the local ring `ℤ_(5)`, but for the étale algebra `P = ℤ_(5)[T]/(T² + 1)` and
  `g(T) = 2` (`2² + 1 = 5`) there is no section, since `−1` is not a square in `ℚ`. `ℤ → 𝔽_5` fails the
  Jacobson condition (`5 ∉ Jac(ℤ) = 0`).
- `k[x]/(x³) → k[x]/(x²) → k` is a small extension with `ε = x²`; `q : k[x]/(x³) → k` is not, as its
  kernel `(x)` is not killed by `x`.

*Status.* Complete route with SchemeAndStackFoundations §4.28; (Hilb) is proved in the formal library
with no class argument.

*Needs:* DivisorClassesOnSurfacesOverFiniteFields §10.1; SchemeAndStackFoundations §§0.14, 1.31,
4.2, 4.14, 4.27 and 4.28; AlgebraicModuliForArithmeticGeometry §8.4; Mathlib `HenselianRing`; Tau Ceti
`TauCeti.henselianRing_iff_forall_comp_surjective`; AbelianDualityAndLifting §1.1.

### 2.4 The lifting criterion, separation of `p`-torsion and the direction lemma

For `Z` smooth over a field `k`, `T_Z` is its tangent bundle; for `Y` smooth over `R`, `T_Y` is its
relative tangent bundle; a morphism `Z → Y` over `Spec k → Spec R` has a differential `T_Z → T_Y|Z`.

**(a) Full embeddings are unobstructed.** Let `p : R → S` be a ring map, `G` a commutative group over
`Spec S`, `Y` smooth of finite type over `R` and `i : G → Y` a morphism over `Spec p`. `i` is *full*
if for every field `k`, every `a : S → k` and every Cartesian arrow `f : Z → G` along `Spec a` with
`Z` an abelian variety, the map `H¹(Z, T_Z) → H¹(Z, T_Y|Z)` induced by the differential of `i ∘ f` is
onto. Given (Rig) and the lower bound: if `G` is an abelian scheme, `Y` is proper over `R` and `i` is
full, then `i` is unobstructed (2.3(b)). Route: in the data of 2.3(b), `Z = U_k = G_k` is an abelian
variety, `J = (ε) ≅ k`, and `U`, flat and proper over the Artinian local `A` with smooth fibre, is
smooth. (1) AbelianSchemesAndArithmeticModuli §A1.10(2)(b) gives `m : U ×_A U → U` lifting the group
law of `Z`. (2) The obstruction `o ∈ H²(Z, T_Z)` to lifting `U` to a flat `B`-scheme is `0`: `T_Z` is
trivialised by a basis `θ₁, …, θ_g` of invariant 1-forms, and SchemeAndStackFoundations §4.27(c) for
`pr₁`, `pr₂` and `m` gives `m^*θⱼ(o) = pr₁^*θⱼ(o) + pr₂^*θⱼ(o)`, invariant forms being additive; so
`θⱼ(o) ∈ H²(Z, O)` is primitive; a primitive class of degree `d ≥ 2` is `0`, because `H*(Z, O)` is the
exterior algebra on `V = H¹(Z, O)` compatibly with products and pullbacks
(AbelianSchemesAndArithmeticModuli §A4.4, with AbelianDualityAndLifting §1.2) and the component
`∧^d V → V ⊗ ∧^(d−1) V` of the coproduct is injective. (3) In `0 → T_Z → T_Y|Z → N → 0` on `Z ⊆ Y_k`
the boundary of `ob(U) ∈ H¹(Z, N)` is `o = 0` (SchemeAndStackFoundations §4.27(b)), so `ob(U)` comes
from `H¹(Z, T_Y|Z)`; fullness makes `H¹(Z, T_Y|Z) → H¹(Z, N)` zero; so `ob(U) = 0` and `j` is liftable
(SchemeAndStackFoundations §4.27(a)). The library obtains (1) by the induction of
AbelianSchemesAndArithmeticModuli §A1.10(2)(b).

**(b) The criterion.** An abelian scheme `G` over `Spec S` *lifts along* `p : R → S` if there are an
abelian scheme `H` over `Spec R` and a Cartesian arrow `G → H` along `Spec p`. Let `R` be Noetherian,
`S` a principal ideal domain, `p : R → S` a henselian surjection, `G` an abelian scheme over `S`, `Y`
smooth and projective over `R`, and `i : G → Y` a closed immersion over `Spec p`. Given (Rig), (Hilb)
and the lower bound: if `i` is full, `G` lifts along `p`. Route: by (a) and (Hilb) some closed
`X′ ⊆ Y`, flat over `R`, has `X′ ⊗ S = G`. `X′` is projective, and smooth over `R`: its non-smooth
locus is closed and misses the fibre over `V(ker p)`, so it is empty by remark (J) of
AbelianSchemesAndArithmeticModuli §A1.10. By AbelianSchemesAndArithmeticModuli §A1.10(2), for the
henselian pair `(R, ker p)`, `X′` has a group law lifting that of `G` and is an abelian scheme. The
library obtains the law in the same way: it lifts the graph of the group law in `X′³` by (Hilb),
reads a flat lift of a graph as a graph, and gets the group law by rigidity over the Jacobson radical.
The nearest statements elsewhere are different: AbelianSchemesAndArithmeticModuli §A4.7 lifts along
nilpotent divided-power thickenings through the Hodge filtration, §A4.8 algebraises polarised formal
lifts over complete Noetherian local rings, and §A4.12 lifts principally polarised abelian surfaces
at finite level for `p > 2`. Here the pair is henselian, neither nilpotent nor complete local, the
datum is a projective embedding with a cohomological condition, no polarisation is lifted and no
uniqueness is asserted.

**(c) Separation.** Let `A` be a commutative group over a field `k`, `L ∈ Pic A` and `p ∈ ℕ`. `L`
*separates `p`-torsion* (`SeparatesTorsion`) if for every `k`-scheme `T` and every section `z` of `A`
over `T` with `p·z = 0`: if `δ_x(z) = δ_y(z)` for every `X → T` and all sections `x`, `y` of `A` over
`X` (with `z` pulled back to `X`, and `δ` the class `translationDifference` of the Conventions), then
`z = 0`. The definition makes sense over any base scheme, and `Suggested.lean` states it so. The
property is invariant under isomorphisms and does not depend on the chosen base change of a group.
Argued here, for `A` an abelian variety: for `x` the universal point of `A_T` and `y = 0`, the
hypothesis says that `t_z^*L − L` on `A_T` comes from `T`, that is `z ∈ K(L)(T)`; conversely for
`z ∈ K(L)(T)` every `δ_x(z)` is the pullback of one class from `T`. So `L` separates `p`-torsion
exactly when `K(L)[p] = 0` as a group scheme, `K(L) = ker φ_L` (AbelianSchemesAndArithmeticModuli
§A3.6). In Tau Ceti, `K(L)` is the kernel of the Mumford family `TauCeti.GroupScheme.mumfordPicardMap`.

- (c1) Given the class of the dual: if `A`, `D` are in duality by `P`, then `K(P)[p] = 0` on `A × D`
  for every `p`, that is `K(P) = 0`; the proof does not use `p·z = 0`. Route: for `z = (z₁, z₂)` and
  `x = (a, d)`, biadditivity (AbelianDualityAndLifting §2.4 (pair)) gives
  `δ_x(z) − δ_0(z) = P(a, z₂) + P(z₁, d)`. If this is `0` for all `a`, `d`: `d = 0` shows that `z₂` and
  `0` have the same row, so `z₂ = 0` (`P` is faithful, AbelianDualityAndLifting §1.1 (f)); `a = 0` gives
  `z₁ = 0` by the same for `P^t` (AbelianDualityAndLifting §2.4 (swap)).
- (c2) Given the class of the dual: for `A` an abelian variety and `L`, `H ∈ Pic A`, if
  `K(L)[p] = 0`, then `K(L + p·H)[p] = 0`. Route: with `D`, `P` dual to `A`
  (AbelianDualityAndLifting §2.4 (existence)) and `f : A → D` satisfying the polarisation equation for
  `H` (AbelianDualityAndLifting §2.4 (polar)), `(x + z)^*H − x^*H = P(x, f z) + z^*H`, and
  `p·P(x, f z) = P(x, f(p z)) = 0` when `p z = 0`; so `p·H` adds to `δ_x(z)` the term `p·z^*H`,
  independent of `x`. For the Tau Ceti objects this is `φ_(L+p·H) = φ_L + p·φ_H`
  (AbelianSchemesAndArithmeticModuli §A2.3), which agrees with `φ_L` on `p`-torsion.

**(d) The direction lemma.** Let `ι` be a finite set, `ℙ = ℙ^ι` over `ℤ` with its Euler sequence
(SchemeAndStackFoundations §5.14(a)), `A` a commutative group smooth over a field `k` and `i : A → ℙ`
any morphism, with `L = i^*O(1)` and `di : T_A → i^*T_ℙ`. For `v ∈ Lie A` let `ξ_v` be the invariant
vector field with value `v`.

- (d1) No class; `A` need not be an abelian variety. If `p = 0` in `k`, `L` separates `p`-torsion,
  and `di(ξ_v)` is the image of a section `w` of `L^ι`, then `v = 0`. Route: let `z_v ∈ A(k[ε])` be
  the point of the kernel of reduction with tangent vector `v`; `v ↦ z_v` is additive and injective,
  so `p·z_v = 0`. For `X` over `k[ε]` and `x ∈ A(X)`, `x + z_v` is the first-order motion of `x` along
  `ξ_v` with parameter the image of `ε`; its tangent section `x^*di(ξ_v)` is the image of `x^*w`, so
  `(x + z_v)^*L = x^*L` by SchemeAndStackFoundations §5.14(b). Thus `δ_x(z_v) = 0` for all `x`, so
  `z_v = 0` and `v = 0`.
- (d2) Given (Rig) and the lower bound: if `A` is an abelian variety, `p = 0` in `k`, `K(L)[p] = 0` and
  `L` is acyclic (`Hⁱ(A, L) = 0` for every `i > 0`; the route uses `H¹(A, L) = 0`), then
  `H¹(di) : H¹(A, T_A) → H¹(A, i^*T_ℙ)` is onto. Neither `p` prime nor `i` an immersion is asked.
  Route: let `∂⁰`, `∂¹` be the boundary maps of the Euler sequence into `H¹(A, O)` and `H²(A, O)`.
  (1) `β(v) = ∂⁰(di(ξ_v))` is injective on `Lie A` by (d1), and `dim Lie A = dim A = h¹(A, O)`
  (AbelianDualityAndLifting §§1.1 (f) and 1.2), so `β` is bijective. (2) `T_A = O_A ⊗ Lie A`, and
  `∂¹ ∘ H¹(di)` sends `a ⊗ v` to the cup product of `a` with `β(v)` up to sign, boundary maps being
  linear over the cohomology of `O`; `H¹ ⊗ H¹ → H²` is onto (AbelianSchemesAndArithmeticModuli §A4.4);
  so `∂¹ ∘ H¹(di)` is onto. (3) `H¹(A, L^ι) = 0`, so `∂¹` is injective; hence `H¹(di)` is onto.

**Checks.**

- `A = Spec k`: `Lie A = 0` and every statement is trivial; every class separates `p`-torsion.
- (c1) for an elliptic curve `E = A = D`: `K(P) = 0` on `E × E`, and `P` is not ample (its restriction
  to `E × 0` is trivial), so separation does not need ampleness.
- (c) at `p = 0`: `0·z = 0` for every `z`, so separating `0`-torsion is `K(L) = 0`, the condition (c1)
  gives for every `p`.
- (c2) with `p` explicit: on an elliptic curve `E` over `k` with `p = char k`, `L = H = O(0)`:
  `L + p·H = O((p + 1)·0)`, `K = E[p + 1]`, and `E[p + 1][p] = E[gcd(p, p + 1)] = 0`. Twisting by `H`
  instead of `p·H` fails at `p = 2`: `L + H = O(2·0)` has `K = E[2]` and `E[2][2] = E[2] ≠ 0`.
- (d) for a plane cubic: `E ⊆ ℙ²` by `|3·0|`, `L = O(3·0)`, `K(L) = E[3]`; for a prime
  `p = char k ≠ 3`, `K(L)[p] = 0`, and the Euler sequence gives `H⁰(i^*T_ℙ) → H¹(O) → H¹(E, L)³ = 0`,
  so `∂⁰` is onto the line `H¹(E, O)` and `β` is a bijection between two lines, as (d2) says.
- (a), step (2): in `∧V` with `V` of dimension two and basis `e₁, e₂`, the coproduct component of
  `e₁ ∧ e₂` in `V ⊗ V` is `e₁ ⊗ e₂ − e₂ ⊗ e₁ ≠ 0` in every characteristic, so `e₁ ∧ e₂` is not primitive.

*Status.* (a) and (b): complete routes with AbelianSchemesAndArithmeticModuli §A1.10 and
SchemeAndStackFoundations §§4.27 and 4.28, proved in the formal library given (Rig), the lower bound
and, for (b), (Hilb); (c): definition, the description by `K(L)` argued; (c1), (c2): complete routes,
proved given the class of the dual; (d1): complete route with SchemeAndStackFoundations §5.14, proved
with no class argument; (d2): complete route, proved given (Rig) and the lower bound.

*Needs:* §2.3; AbelianSchemesAndArithmeticModuli §§A1.10, A2.3, A3.6 and A4.4;
SchemeAndStackFoundations §§4.27, 4.28 and 5.14; AbelianDualityAndLifting §§1.1, 1.2 and 2.4.

### Examples

- Over `R = ℤ_p`, `S = 𝔽_p`, the Weierstrass embedding of an elliptic curve `E` over `𝔽_p` into
  `ℙ²_(ℤ_p)` is full for every `p`: the Euler sequence gives `H¹(E, L)³ → H¹(E, i^*T_ℙ) → H²(E, O) = 0`
  with `L = O(3·0)` and `H¹(E, L) = 0`, so `H¹(E, i^*T_ℙ) = 0`; for `p ≠ 3` this is also (d2). So `E`
  lifts to `ℤ_p` by (b).
- For `A = E × E′` a product of elliptic curves and `L = O(0) ⊠ O(0)`, `K(L) = 0`, so `L` separates
  `p`-torsion for every `p`, while `O(2·0) ⊠ O(0)` does not separate `2`-torsion.

### Dependencies

2.3 needs DivisorClassesOnSurfacesOverFiniteFields §10.1, AbelianDualityAndLifting §1.1 (Cartesian
arrows), SchemeAndStackFoundations §§0.14, 1.31, 4.2, 4.14, 4.27 and 4.28, and
AlgebraicModuliForArithmeticGeometry §8.4 (tangent spaces of Hilbert spaces). 2.4 needs 2.3,
AbelianDualityAndLifting §§1.1, 1.2 and 2.4,
AbelianSchemesAndArithmeticModuli §§A1.10, A2.3, A3.6 and A4.4, and SchemeAndStackFoundations
§§4.27, 4.28 and 5.14.

## Layer 3: Lifting with a separating class, and models

### 3.5 Lifting given a class with no `p`-torsion in its kernel; models

**(a) Separation on the fibres.** For `G` a commutative group over `Spec S`, `P ∈ Pic G` and
`p ∈ ℕ`: `P` *separates `p`-torsion on the fibres* (`SeparatesTorsionOnFibres`) if for every field
`k`, every `a : S → k` and every Cartesian arrow `f : Z → G` along `Spec a`, `f^*P` separates
`p`-torsion on `Z` (2.4(c)). For abelian fibres this says `K(P_k)[p] = 0` for every field-valued point
of `Spec S`; it suffices to ask it at the residue fields of the points of `Spec S`, the triviality of
a group scheme over a field being kept by every field extension. `Suggested.lean` states the
definition for an abelian scheme over any base scheme, the case that 3.8 and 3.9 use, its fibres
being base changes of Tau Ceti's `AbelianScheme`.

**(b) (H1).** Let `R`, `S` be rings, `R` Noetherian, `S` a principal ideal domain, `π : R → S` a
henselian surjection (2.3(a)), `p ∈ ℕ` with `p = 0` in `S` and `0 < p`, `G` an abelian scheme over
`Spec S`, and `P ∈ Pic G` separating `p`-torsion on the fibres ((a); for abelian fibres this is
`K(P_Z)[p] = 0`, 2.4(c)). Given (Rig), the lower bound, (Hilb) and the class of the dual, `G` lifts
along `π` (2.4(b)), to an abelian scheme projective over `Spec R`. `p` is not asked to be prime. For
the Tau Ceti objects, where it holds with no named class (it follows from 3.8),
`Suggested.lean` states it as `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing`.
Route. (1) Embedded form, given (Rig), the lower bound and (Hilb): if `i : G → ℙ^ι` is such that
`G → ℙ^ι_R` is a closed immersion, `L = i^*O(1)` is acyclic on `G` and its class has `K[p] = 0` on the
fibres, then `G` lifts. Indeed `Y = ℙ^ι_R` is smooth and projective over `R` with `T_Y` the pullback of
`T_ℙ`; on a fibre `Z = G_k`, `p = 0` in `k`, the class of `(i ∘ f)^*O(1)` has `K[p] = 0`, and it is
acyclic on `Z`: a bounded complex of finite projective `S`-modules computing the cohomology of `L`
after every base change (JacobianChallenge §C.2) is exact in positive degrees, hence split there, and
stays exact after `⊗ k`. So 2.4(d2) applies to `i ∘ f`, `i` is full, and 2.4(b) gives the lift.
(2) Choose an invertible sheaf `M` of class `P` and an ample `H` on `G`. For `n` large, `H^(pn) ⊗ M`
is very ample relative to `G → Spec S` (AlgebraicModuliForArithmeticGeometry §1.4,
*amplePowersAndFixedTwists*: `G` is proper over the Noetherian `S`, and `H^p` is ample as `0 < p`) and
acyclic (SchemeAndStackFoundations §2.6, *ample_serre_vanishing*, over `S`), so it is `i^*O(1)` for an
embedding as in (1); its class `P + p·n·[H]` has `K[p] = 0` on the fibres by 2.4(c2) on each `Z`.
Apply (1). The embedding is by `P + p·n·[H]`; `P` itself need not be ample (2.4, Checks).

**(c) The exported case.** With `R`, `S`, `π`, `p` as in (b), a dual pair `(A, D, P)` over `Spec S`
(AbelianDualityAndLifting §1.1 (b)) and the same four classes: `A × D` lifts along `π`. Route: `A × D`
is an abelian scheme; on a field fibre `A_k` and `D_k` are in duality by `P_k`, so `K(P_k)[p] = 0` on
`A_k × D_k` (2.4(c1)) for every choice of base change (2.4(c)); apply (b).

**(d) Weakly complete rings give henselian surjections.** If `R` is weakly complete at `p` (1.1(a))
and `π : R → k` is a reduction at `p`, then `π` is a henselian surjection. More generally, for `R`
weakly complete at `p`, `φ : R → S` onto with kernel in the radical of `pR`, a smooth ring map
`f : A → B` and ring maps `i : A → R`, `j : B → S` with `φ ∘ i = j ∘ f`, there is `x : B → R` with
`x ∘ f = i` and `φ ∘ x = j`. Route: PadicDifferentialEquationsAndRigidCohomology §RD.3.56, with
`ker π = pR`, and 2.3(a). For `φ`, `(R, ker φ)` is a henselian pair (SchemeAndStackFoundations §0.14,
permanence under radicals and smaller ideals: Tau Ceti `Ideal.henselianRing_radical` and
`Ideal.henselianRing_of_le`), and `x` comes from a lift of `B ⊗_A R → S`.

**(e) (H2): models.** Let `π : R → k` be a ring map, `p ∈ ℕ`, `A` a commutative group over `Spec k`
and `U` a universal vector extension of `A` (1.2(c)). A *model of `(A, U)` over `π` at `p`* consists
of: `p` is prime; `R` is weakly complete at `p`; `p` is a nonzerodivisor of `R`; `R` is dagger-finite
at `p`; `π` is a reduction at `p`; `k` is a domain; `k` is a principal ideal ring; a commutative group
`B` over `Spec R`; a universal vector extension of `B`; homomorphisms `i : A → B_k` and
`r : B_k → A` over `k`, `B_k` the reduction of `B`, with `r ∘ i = id`, where `i` is over `(id_k, π)`
and `r` over `(π, id_k)` in the sense of 1.1(c). So `A` is a retract of `B_k`. `A` itself is not
asserted to lift, and no field relates the vector extension of `B` to `U`.

(Mod), the library's class, with two fields. Let `p` be prime, `R` weakly complete at `p` with `p` a
nonzerodivisor, `R` dagger-finite at `p`, and `π : R → k` a reduction at `p`. (pair) If `k` is a
principal ideal domain, `(A, D, P)` is a dual pair over `Spec k` and `U` is a universal vector
extension of `A`, then a model of `(A, U)` exists. (field) If `k` is a field and `A` has a universal
vector extension `U`, then a model of `(A, U)` exists.

Route, given (Rig), the lower bound, the class of the dual, (Hilb) and (BC). (pair): `R` is
Noetherian (AdicSpacesPartIV §F1.19(b)) and a domain with free flat modules (AdicSpacesPartIV
§F1.19(c)); `π` is a henselian surjection (d); `p = 0` in `k` and `0 < p`. By (c) there are an abelian
scheme `B` over `R` and a Cartesian arrow `c : A × D → B` along `Spec π`, and `B` has a universal
vector extension by 1.2(e). Let `i` be the inclusion `A → A × D` followed by `c`, and `r` the inverse
of `c` on `B_k` followed by the projection to `A` (1.1(c)); `r ∘ i = id`. (field): `A` is an abelian
variety, as it has a universal vector extension; AbelianDualityAndLifting §2.4 (existence) and (pair)
give a dual pair `(A, D, P)` over `Spec k`; apply (pair). (Mod) also follows from 3.9 and 3.5(d) for
the Tau Ceti objects.

**Checks.**

- `A = Spec k`: `B = Spec R` with `i = r = id`.
- `R = ℤ_p`, `k = 𝔽_p`, `A` an elliptic curve: `B` is an abelian surface over `ℤ_p` lifting `A × A`,
  `D = A` with its Poincaré class.
- `p` composite: `p = 6` and `S = 𝔽₂[t]` satisfy (b) (`6 = 0` in `S`); the condition on `P` is then
  `K(P_Z)[6] = 0`, that is `K(P_Z)[2] = 0` and `K(P_Z)[3] = 0`. On an elliptic fibre `E`, `O(3·0)` has
  `K = E[3]`, which has no `2`-torsion but fails the condition; `O(0)` satisfies it.
- `p` in the Jacobson radical does not replace weak completeness in (d): `5` lies in the Jacobson
  radical of `ℤ_(5)` and `ℤ_(5) → 𝔽_5` is a reduction at `5`, but it is not a henselian surjection
  (2.3, Checks); consistently, `ℤ_(5)` is not weakly complete (1.1, Checks).

*Status.* (b): complete route, proved in the formal library given (Rig), the lower bound, (Hilb) and
the class of the dual; (c): complete route, proved given the same; (d): complete route with
PadicDifferentialEquationsAndRigidCohomology §RD.3.56, proved with no class argument; (e): complete
route, proved given (Rig), the lower bound, the class of the dual, (Hilb) and (BC).

*Needs:* §§1.1, 1.2, 2.3 and 2.4; JacobianChallenge §C.2; SchemeAndStackFoundations §§0.14 and 2.6;
AlgebraicModuliForArithmeticGeometry §1.4; AdicSpacesPartIV §F1.19;
PadicDifferentialEquationsAndRigidCohomology §RD.3.56; Tau Ceti `Ideal.henselianRing_radical`,
`Ideal.henselianRing_of_le`; AbelianDualityAndLifting §§1.1 and 2.4.

### 3.7 Lifting polarised abelian schemes along henselian pairs

Let `(R, I)` be a henselian pair, `S = R/I`, `G` an abelian scheme over `Spec S`
(AbelianSchemesAndArithmeticModuli §A0.1) and `λ : G → G^∨` a polarisation
(AbelianSchemesAndArithmeticModuli §A2.5) whose degree is invertible on `S`: the locally constant
degree function `d` has `d(s) ≠ 0` in `κ(s)` for every `s ∈ Spec S`. Then there are an abelian scheme
`H` over `Spec R`, a polarisation `μ` of `H` and an isomorphism of polarised abelian schemes
`(H, μ) ×_R S ≅ (G, λ)`; `H` is projective over `Spec R`. Nothing here is Noetherian: `I` need not be
finitely generated.

Route. (1) The relative dimension `g` and the degree `d` are locally constant
(AbelianSchemesAndArithmeticModuli §§A1.1 and A2.5). The kernel `ker λ` is finite locally free of
rank `d²`, so it is killed by `d²` (Deligne's theorem, Tau Ceti
`TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`), an integer invertible on
`S`; multiplication by `d²` is then zero and acts on the Lie algebra of each fibre as a unit, so the
fibres are étale and `ker λ` is finite étale, with the nondegenerate alternating pairing of
AbelianSchemesAndArithmeticModuli §A3.6 étale locally (`λ` is `φ_L` étale locally,
AbelianSchemesAndArithmeticModuli §A2.6); so the type `D = (d₁ | ⋯ | d_g)` of `ker λ`, étale
locally `(⊕ ℤ/dᵢ)²`, is locally constant. `Spec S` is
quasi-compact, so these invariants are constant on the pieces of a finite decomposition
`S = ∏ S_j`; its idempotents lift to `R` (SchemeAndStackFoundations §0.14), `R = ∏ R_j` with
`(R_j, I R_j)` henselian (Tau Ceti `RingHom.henselianRing_of_surjective`), and it suffices to treat
one piece. (2) `d_g` is a unit of `S`, hence of `R`, as `I` lies in the Jacobson radical; so
`Spec R → Spec ℤ[1/d_g]`. (3) Reduction to a Noetherian pair. `R` is the filtered union of its
subrings `R_α` of finite type over `ℤ[1/d_g]`; with `I_α = I ∩ R_α`, `S` is the filtered union of the
Noetherian rings `S_α = R_α/I_α`. By AbelianSchemesAndArithmeticModuli §A2.11 there are `α` and a
polarised abelian scheme `(G_α, λ_α)` over `Spec S_α` of relative dimension `g` and degree `d` with
`(G_α, λ_α) ×_(S_α) S ≅ (G, λ)`. As `d = d₁⋯d_g` and `d_g` is invertible in `S_α`, `ker λ_α` is finite
étale with locally constant type, as in (1); the locus where its type is `D` is open and closed and
contains the image of `Spec S`, so after enlarging `α` it is `Spec S_α` (Stacks, Lemma 32.4.10, tag
05F4). The henselization `R_α^h` of the pair `(R_α, I_α)` is Noetherian, `(R_α^h, I_α R_α^h)` is a
henselian pair with `R_α^h/I_α R_α^h = S_α`, and `R_α → R` extends to `ψ : R_α^h → R`, as `(R, I)` is
henselian (Tau Ceti `TauCeti.Henselization.isNoetherianRing`, `TauCeti.Henselization.henselian`,
`TauCeti.Henselization.quotient_pow_bijective` at `n = 1`, `TauCeti.Henselization.existsUnique_lift`).
If `(H_α, μ_α)` over `Spec R_α^h` lifts `(G_α, λ_α)`, its base change `(H, μ)` along `ψ` lifts `(G, λ)`:
the two maps `R_α^h → S`, through `S_α` and through `ψ`, are `R_α`-algebra maps that kill `I_α R_α^h`,
and `R_α` maps onto `R_α^h/I_α R_α^h`, so they agree. So we may assume `R`, and with it `S`,
Noetherian. (4) The Siegel moduli stack `A_(g,D,1)` over `ℤ[1/d_g]` (PELModuli §M5.2)
is a smooth separated algebraic stack of finite type with finite diagonal (PELModuli §§M2.4 and
M2.8); at level `1` its objects are abelian schemes of relative dimension `g` with a polarisation
whose kernel has type `D`, the liftability condition of PELModuli §M1.5 being the type of the kernel;
for `g = 0` it is the base `A_(0,∅,1) = Spec ℤ` of PELModuli §M5.2. It is defined on the locally
Noetherian schemes over `ℤ[1/d_g]` (PELModuli §M1.7), among them `Spec R`, `Spec S` and every scheme
of finite type over them, and `(G, λ)` is a point of it over `Spec S`. (5) Its base change to
`Spec R` is smooth over `Spec R` with
finite, hence quasi-affine, diagonal, so SchemeAndStackFoundations §1.31 (*Stacks.henselian_essSurj*)
gives a point over `Spec R` restricting to `(G, λ)` up to isomorphism. (6) `H` is projective: the graph
bundle `M = (id, μ)^*P` has `M³` relatively very ample and `π_*(M³)` locally free
(AbelianSchemesAndArithmeticModuli §A2.6), so `H` embeds as a closed subscheme of the projective
bundle of `π_*(M³)`, which, `Spec R` being affine, is closed in some `ℙ^N_R`.

**Checks.**

- `g = 0`: `G = Spec S`, the only polarisation has degree `1`, and `H = Spec R`.
- Elliptic curves: over `(ℤ_5, 5ℤ_5)`, the curve `y² = x³ + x` over `𝔽_5` with its principal
  polarisation lifts to the curve with the same equation over `ℤ_5`, whose discriminant
  `−16·(4·1³ + 27·0²) = −64` is a unit at `5`.
- Only existence is asserted: `y² = x³ + x` and `y² = x³ + x + 5` over `ℤ_5` both reduce to
  `y² = x³ + x` over `𝔽_5`, their discriminants `−64` and `−16·679` are units at `5`, and their
  `j`-invariants `1728` and `1728·4/679 = 6912/679` differ, so the two lifts are not isomorphic.
- A pair that is not Noetherian: `R` the `5`-adic completion of `ℤ_5[x₁, x₂, …]` and `I = 5R`, with
  `S = 𝔽_5[x₁, x₂, …]`. The curve `y² = x³ + x` over `S` with its principal polarisation (`g = 1`,
  `D = (1)`) comes from `S_α = 𝔽_5`, the image of `R_α = ℤ[1/2]`; the same equation over the
  henselization of `(ℤ[1/2], 5ℤ[1/2])`, a Noetherian ring, is a lift, and its base change along `ψ`
  lifts the curve over `R`.

*Status.* Complete route, through AbelianSchemesAndArithmeticModuli §A2.11, PELModuli §M5.2 and
SchemeAndStackFoundations §1.31.

*Needs:* DivisorClassesOnSurfacesOverFiniteFields §10.1; SchemeAndStackFoundations §§0.14 and 1.31;
AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6, A2.11 and A3.6; PELModuli §§M1.5,
M1.7, M2.4, M2.8 and M5.2; Tau Ceti `RingHom.henselianRing_of_surjective`,
`TauCeti.AlgebraicGeometry.AbelianScheme`,
`TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`,
`TauCeti.Henselization.isNoetherianRing`, `TauCeti.Henselization.henselian`,
`TauCeti.Henselization.quotient_pow_bijective`, `TauCeti.Henselization.existsUnique_lift`.

### 3.8 Lifting with a separating class over every henselian pair

Let `(R, I)` be a henselian pair with `S = R/I` Noetherian, `p ≥ 1` an integer with `p = 0` in `S`,
`G` an abelian scheme over `Spec S` admitting a relatively ample line bundle, and `P ∈ Pic G` such
that for every field `k` and every morphism `Spec k → Spec S` the pullback of `P` to `G_k` separates
`p`-torsion (2.4(c)): the condition of 3.5(a), which says `K(P_k)[p] = 0`, `K(P_k) ⊆ G_k` the kernel of
the Mumford map of `P_k` (AbelianSchemesAndArithmeticModuli §§A2.3 and A3.6), and which it suffices to
ask at the residue fields `κ(s)`, `s ∈ Spec S`. Then there is an abelian scheme `H` over `Spec R`,
projective over `Spec R`, with `H ×_R S ≅ G` as abelian schemes. `Suggested.lean` states this as
`exists_lift_of_separatesTorsionOnFibres`. With the identifications of the Conventions, (H1) and
3.5(c) follow: a principal ideal domain is Noetherian, a henselian surjection is a henselian pair
(2.3(a)), and a projective abelian scheme has a relatively ample line bundle.

Route. (1) Let `H₀` be relatively ample on `G`. For `n` large, `L = P ⊗ H₀^(pn)` is relatively very
ample (AlgebraicModuliForArithmeticGeometry §1.4, *amplePowersAndFixedTwists*, over the Noetherian
`S`), so `φ_L` is a polarisation (AbelianSchemesAndArithmeticModuli §A2.5) of degree `d(s) = χ(L_s)`,
with `K(L_s)` finite locally free of rank `χ(L_s)²` (AbelianSchemesAndArithmeticModuli §A3.6(3)).
(2) `φ_L = φ_P + pn·φ_(H₀)` (AbelianSchemesAndArithmeticModuli §A2.3) agrees with `φ_P` on `p`-torsion,
so `K(L_s)[p] = K(P_s)[p] = 0`. (3) Let `ℓ` be the characteristic of `κ(s)`; it is a prime dividing
`p`, so `K = K(L_s)` has `K[ℓ] = 0`, hence `K[ℓᵃ] = 0` for all `a`. By Deligne's theorem (Tau Ceti
`TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`) `K` is killed by its rank
`N = ℓᵃm` with `ℓ ∤ m`, and `K = K[ℓᵃ] × K[m] = K[m]`. Multiplication by `m` is zero on `K` and acts on
its Lie algebra as `m`, a unit, so `Lie K = 0` and `K` is étale; its geometric points form a group of
order `N` killed by `m`, so `ℓ ∤ N`. Thus `d(s)` is invertible in `κ(s)` for every `s`. (4) 3.7 applied
to `(G, φ_L)` gives `H`.

**Checks.**

- `G = Spec S`: every class has `K = 0`, and `H = Spec R`.
- An elliptic curve `E` over `𝔽_p` with `P = O(0)` and `H₀ = O(0)`: for `L = O((1 + pn)·0)` the
  polarisation `φ_L = [1 + pn]` has degree `d = χ(L) = 1 + pn` (its kernel `E[1 + pn]` has rank
  `(1 + pn)²`), prime to `p`, so 3.7 applies; with `P = O(p·0)` instead, `K(P)[p] = E[p] ≠ 0`
  and the hypothesis fails, although for `E` supersingular `E[p]` has no nonzero point over any field:
  the condition is on the group scheme, not on its points over fields.
- `p = 1`: then `S = 0`, `I = R`, and `I` in the Jacobson radical forces `R = 0`; the statement is
  empty.

*Status.* Complete route, through 3.7.

*Needs:* §§2.4 and 3.7; AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A3.6;
AlgebraicModuliForArithmeticGeometry §1.4; Tau Ceti
`TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`.

### 3.9 Models over henselian pairs `(R, pR)`

Let `p ≥ 1` be an integer and `R` a ring such that `(R, pR)` is a henselian pair and `k = R/pR` is
Noetherian with every finite projective `k`-module free. Let `A`, `D` be abelian schemes over `Spec k`
admitting relatively ample line bundles and `P ∈ Pic(A ×_k D)` separating `p`-torsion on the fibres
(the condition of 3.8: `K(P_s)[p] = 0` on `(A × D)_s` for every `s ∈ Spec k`). Then there are an
abelian scheme `B` over `Spec R`, projective over `Spec R`, whose module `H¹(B, O_B)` over `R` (`B`
being a scheme over `Spec R` through its structure morphism, `abelianSchemeOver`) is free, so that `B`
has a universal vector extension (1.6), and homomorphisms `i : A → B_k`,
`r : B_k → A` with `r ∘ i = id_A`. `Suggested.lean` states this as
`exists_model_of_separatesTorsionOnFibres`. For `k` a field the hypotheses hold for every abelian
variety `A`, with `D = A^∨` and `P` its Poincaré bundle (AbelianSchemesAndArithmeticModuli §A2.2),
whose Mumford map on `A × A^∨` is an isomorphism; for a dual pair `(A, D, P)` they hold by 2.4(c1),
and what (c1) uses, (pair) and (swap) of AbelianDualityAndLifting §2.4 and the faithfulness of
AbelianDualityAndLifting §1.1 (f), are statements that AbelianDualityAndLifting proves for abelian
varieties over a field, not named classes. So (Mod) follows, for the Tau Ceti objects, with no named
class and without weak completeness, dagger-finiteness or regularity of `p`, which enter (Mod) only
through 3.5(d) and AdicSpacesPartIV §F1.19.

Route. 3.8 for the henselian pair `(R, pR)`, `G = A × D` and `P` gives `B` projective with
`B_k ≅ A × D`; `i` and `r` are the inclusion and the projection. `H¹(B, O_B)` is the module of global
sections of `R¹π_*O_B`, finite locally free (AbelianSchemesAndArithmeticModuli §A4.4(1);
SchemeAndStackFoundations §2.6), hence finite projective; its reduction `H¹(B_k, O)` is finite
projective over `k`, hence free of some rank `n`; a lifted basis gives `Rⁿ → H¹(B, O_B)`, onto by
Nakayama (Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `pR` lying in the Jacobson
radical), split as the target is projective, with finitely generated kernel `Q` satisfying `Q = pQ`,
so `Q = 0`.

**Checks.**

- `R = ℤ_p`, `k = 𝔽_p`, `A = E` an elliptic curve, `D = E` with the Poincaré class: `B` is an abelian
  surface over `ℤ_p` and `H¹(B, O_B) ≅ ℤ_p²`.
- `k = 𝔽_p × 𝔽_p` has the projective module `𝔽_p × 0` that is not free; the freeness hypothesis on
  `k` is what makes `H¹(B, O_B)` free when the relative dimension of `A × D` differs on the two points.
- 3.9 is wider than (Mod): for `R = ℤ_p[[x, y]]`, which is `p`-adically complete, so that `(R, pR)` is
  a henselian pair, and `k = 𝔽_p[[x, y]]`, a Noetherian local ring over which finite projective modules
  are free (Nakayama), 3.9 applies, while `k` is not a principal ideal domain and (Mod)(pair) does not.

*Status.* Complete route, through 3.8 and 1.6.

*Needs:* §§1.6 and 3.8; AbelianSchemesAndArithmeticModuli §§A2.2 and A4.4; SchemeAndStackFoundations
§2.6; Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `Module.Projective`.

### Examples

- `R = ℤ_p`, `k = 𝔽_p`: (Mod) and 3.9 give, for every abelian variety `A` over `𝔽_p`, an abelian
  scheme `B` over `ℤ_p` lifting `A × A^∨`, with a universal vector extension.
- `R = ℤ[t]† = ℤ_p⟨t⟩†` and `k = 𝔽_p[t]`: `R` is weakly complete and dagger-finite at `p` with `p`
  regular, and `ℤ[t] → 𝔽_p[t]` extends to a reduction at `p`; `k` is a principal ideal domain, so
  (Mod)(pair) applies to dual pairs over `𝔽_p[t]`.

### Dependencies

3.5 needs 1.1, 1.2, 2.3, 2.4, AbelianDualityAndLifting §§1.1 and 2.4,
JacobianChallenge §C.2, SchemeAndStackFoundations §§0.14 and 2.6,
AlgebraicModuliForArithmeticGeometry §1.4, AdicSpacesPartIV §F1.19 and
PadicDifferentialEquationsAndRigidCohomology §RD.3.56. 3.7 needs
DivisorClassesOnSurfacesOverFiniteFields §10.1, SchemeAndStackFoundations §§0.14 and 1.31,
AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6, A2.11 and A3.6, and PELModuli §§M1.5, M1.7,
M2.4, M2.8 and M5.2. 3.8 needs 2.4, 3.7, AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A3.6 and
AlgebraicModuliForArithmeticGeometry §1.4. 3.9 needs 1.6, 3.8, AbelianSchemesAndArithmeticModuli
§§A2.2 and A4.4 and SchemeAndStackFoundations §2.6.

## Downstream consumers

- CrystalsAndSyntomicWindows and its Parts II–VII use the weak completions, test rings and
  reductions of 1.1(a), (b), the homomorphisms over two bases of 1.1(c), the free flat modules of
  1.1(d), the additive cocycles, vector extensions with coordinates and universality of 1.2(a)–(c)
  with the Comparison of 1.2, the existence 1.2(e), the henselian surjections of 2.3(a), 3.5(d) and
  the models of 3.5(e); its Part III also uses AdicSpacesPartIV §F1.19(b), (c) through
  1.1. Its weak universality on weakly complete test rings is its own.
- AbelianDualityOnToriPartII uses 1.2(b), (c) and (e).
- FunctionFieldLeadingTermsPartIII uses 1.2(e), 3.5(e) and 3.9; FunctionFieldLeadingTermsPartIV uses
  1.2(d), (e), 2.3(c) and 3.5(e), through the closed terms of the formal library's assembly file.

Through them this roadmap reaches DivisorClassesOnSurfacesOverFiniteFields §10.7, where the joints of
the formal route are stated.

## Scope and ownership

This roadmap owns test rings, the consequences of weak completeness listed in 1.1(a) and the
statements on dagger-finite rings at every `p ∈ ℕ` (1.1); reductions, homomorphisms over two bases
and rings with free flat modules (1.1); additive cocycles, vector extensions with coordinates,
universality and the universal vector extension in cocycle form, with its existence criterion and
the classes (BC) and (UV) (1.2, 1.6); henselian surjections, small extensions in the form used here,
liftable and unobstructed embeddings and the class (Hilb) (2.3); full embeddings, the lifting
criterion, separation of `p`-torsion and the direction lemma (2.4); and the lifting of abelian
schemes along henselian pairs with its consequences, models and the class (Mod) (3.5, 3.7–3.9).
Lifting abelian schemes along henselian pairs is the subject of this roadmap, so 3.7 is stated here
rather than as a consequence in PELModuli, whose smooth moduli stacks it uses.

It leaves to the named roadmaps:

- AbelianDualityAndLifting: commutative groups over a base, the formal library's abelian schemes,
  sections, Cartesian arrows, pairings, biadditivity, duality by `P`, dual pairs, rows and faithful
  pairings (its §1.1); `h¹(A, O_A) = dim A` and the lower bound (its §1.2); the class of the dual (its
  §2.4); the rigidity class (Rig) (its Conventions).
- DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1: points, `Pic`, `H¹(X, O_X)`, the Lie algebra,
  and the description of the identifications with the formal library's objects.
- DivisorClassesOnSurfacesOverFiniteFields §10.1: projectivity of a morphism.
- AbelianSchemesAndArithmeticModuli: the universal vector extension `E(A)` with its Ext-universal
  property (§A4.2), rigidity along nilpotent ideals (§A1.2) and along the Jacobson radical of a
  Noetherian ring with the lifting of group laws (§A1.10), Mumford maps, polarisations and `K(L)`
  (§§A2.3, A2.5, A3.6), the descent of polarised abelian schemes along directed colimits of rings
  (§A2.11), and the other lifting theorems (§§A4.7, A4.8, A4.12).
- AdicSpacesPartIV: weak completions of finitely generated algebras over a complete discrete
  valuation ring (§F1.5); linear growth, sums, weak completeness over a subring at every `p ∈ ℕ`, the
  weak completion with its universal property, dagger-finite rings and their Noetherian and
  free-module properties (§F1.19).
- PadicDifferentialEquationsAndRigidCohomology: the henselian property of `A†` for `A` finitely
  generated over a complete discrete valuation ring (§RD.3.38) and of every ring weakly complete over
  a subring at `p` (§RD.3.56).
- SchemeAndStackFoundations: henselian pairs (§0.14), lifting over them (§1.31), torsors (§1.15) and
  the smoothness of torsors under smooth groups (§1.35), quasi-coherent cohomology (§§2.6, 2.9, 2.10),
  deformations of smooth schemes (§4.6), embedded deformations of regularly immersed subschemes with
  their obstruction (§4.27), Hilbert schemes (§4.14) with the smoothness criterion at a point and the
  lifting over henselian pairs (§4.28), and the Euler sequence of `ℙ^ι` with first-order motions
  (§5.14).
- AlgebraicModuliForArithmeticGeometry: relative very ampleness of fixed twists (§1.4) and the tangent
  spaces `Hom(I_Z, O_Z)` of Hilbert spaces (§8.4).
- JacobianChallenge §C.2: cohomology and base change.
- PELModuli: the Siegel moduli stacks.

Tau Ceti's `TauCeti.Dagger.weakCompletion` already has the weak completion of a finitely generated
algebra over any ring with its quotients, separatedness, uniqueness of maps and functoriality; the
clauses it covers are cited in AdicSpacesPartIV §F1.19, and this roadmap uses it as the carrier of
the weak completion in that case.

Crystals, Frobenius lifts, syntomic windows, tori, Selmer complexes and L-functions are not treated
here; the roadmaps that build them on this one are listed under Downstream consumers above. The
characteristic-zero notion of universal vector extension of the formal library and the weak
universality on weakly complete test rings are not this roadmap's.

## Exact supplier contracts

### From Mathlib

- `HenselianRing` (henselian pairs); `AdicCompletion.flat_of_isNoetherian` (the adic completion of a
  Noetherian ring is flat over it); `Module.free_of_finite_type_torsion_free` (finite torsion-free
  modules over a principal ideal domain are free); `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`
  (Nakayama); `IsRegular`, `IsPrincipalIdealRing`, `Module.Flat`, `Module.Projective`; the group
  structure on morphisms into a group object (`CategoryTheory.Hom.group`), used to write the
  group law of sections in `Suggested.lean`.

### From Tau Ceti

- Weak completions (RingTheory/Dagger): `TauCeti.Dagger.weakCompletion` (defined for every ring `O`,
  every `π ∈ O` and every finitely generated `O`-algebra) and `TauCeti.Dagger.IsWeaklyCompleteFG`, in
  1.1 and through AdicSpacesPartIV §F1.19.
- `AdicCompletion.faithfullyFlat_of_le_jacobson` (an adic completion along an ideal in the Jacobson
  radical is faithfully flat once flat).
- Henselian pairs: `RingHom.henselianRing_of_surjective`, `Ideal.henselianRing_radical`,
  `Ideal.henselianRing_of_le`, `TauCeti.henselianRing_iff_forall_comp_surjective`.
- The henselization of a pair (RingTheory/Henselization), in the route of 3.7:
  `TauCeti.Henselization.isNoetherianRing` (Noetherian over a Noetherian ring),
  `TauCeti.Henselization.henselian` (a henselian pair), `TauCeti.Henselization.quotient_pow_bijective`
  (`R/Iⁿ` unchanged) and `TauCeti.Henselization.existsUnique_lift` (the universal property).
- `TauCeti.AlgebraicGeometry.AbelianScheme` with its base change and products
  (`TauCeti.AlgebraicGeometry.AbelianScheme.baseChange`, `TauCeti.AlgebraicGeometry.AbelianScheme.prod`),
  `TauCeti.AlgebraicGeometry.IsProjective`, `TauCeti.AlgebraicGeometry.LineBundleClass` with
  `TauCeti.AlgebraicGeometry.LineBundleClass.pullback` and
  `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple`, and
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` with its module structure over the base ring
  (`AlgebraicGeometry.Scheme.Modules.cohomologyBaseModule`).
- The Mumford family `TauCeti.GroupScheme.mumfordPicardMap`, whose kernel is `K(L)` (2.4(c)).
- `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` (Deligne's theorem).
- `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection` (sections of extensions of affine group
  schemes by a vector group of a projective module).

### From TauCetiRoadmap.AbelianDualityAndLifting

The first part of this pair. §1.1: commutative groups over a
base with their points and sections, Cartesian arrows, pairings and their values; in (a) the
comparison of the good projective commutative groups over `S` with the abelian schemes of
AbelianSchemesAndArithmeticModuli §A0.1 that are projective over `S`; in (b) biadditivity, duality by
`P` over a field and dual pairs (fibrewise duality); in (c) and (d) rows, same rows and faithful
pairings; in (f) the faithfulness of duality and the relative dimension `dim G` of a good group over a
field. §1.2: `h¹(A, O_A) = dim A` for every abelian variety over a field, with (b) the lower bound
`rdim_x(A) ≤ h¹(A, O_A)`. §2.4: the sixteen statements on the dual over a field, of which (existence),
(pair), (swap) and (polar) are used. The rigidity statement (Rig) among the instance arguments of its
Conventions.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII

§1.1: points over ring-valued points, line classes, cohomology of quasi-coherent modules, the Lie
algebra, and the paragraph on the formal library's line classes and cohomology.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

§10.1: a projective morphism is one with a closed immersion into the base times a projective space
over `ℤ`. §10.6 ((R₀)) and §10.7 (the joints of the formal route) appear in prose only.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A0.1 (abelian schemes), §A0.3(1) (universal functions), §A1.1 (relative dimension), §A1.3 (invariant
differentials, `ω_A` locally free of rank `g`), §A2.1(2) (the dual of the same dimension), §A2.2 (dual
and Poincaré bundle), §A2.3 (Mumford map, `φ_(L⊗M) = φ_L + φ_M`), §A2.5 (polarisations and their
degree), §A2.6 (representatives, graph bundle, `M³` relatively very ample), §A3.6 (`K(L)`, its rank
`χ(L_s)²`, the commutator pairing), §A4.2 (`E(A)`, `Hom(ω_(A^∨), F) ≅ Ext¹(A, V(F))`, `Lie(A^∨) ≅ R¹π_*O_A`),
§A4.4 (exterior structure, local freeness and base change of `R^iπ_*O_A`), and §§A4.7, A4.8, A4.12,
named as different statements in 2.4(b). §A1.10: the remarks (J), on closed subsets of proper schemes
over a Noetherian ring missing the fibre over `V(I)` for `I` in the Jacobson radical, and (I), on
morphisms of proper schemes with flat source that are isomorphisms modulo `I`; clause (1), rigidity
of morphisms into smooth separated group schemes along such an `I`, with the injectivity of
`Hom_R(A, B) → Hom_(R/I)(A₀, B₀)`; clause (2), group laws on smooth proper deformations of abelian
schemes, (a) the law determined by a lift of the group law and (b) its existence over Artinian local
rings and, for projective deformations, over henselian pairs; used in 2.4(a), (b). §A2.11
(*polarizedLimitDescent*): over the colimit `S` of a directed system of rings `S_α`, abelian schemes
and their homomorphisms come from some `S_α`, a homomorphism to the dual whose base change to `S` is
a polarisation is one over some `S_β`, and a constant relative dimension and a constant degree are
constant over some `S_β`; used in the route of 3.7.

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.14 (*henselian_pair_characterisations*, *henselian_pair_permanence*, *henselian_smooth_lifting*),
§1.15 (torsors and torsor classes), §1.31 (*Stacks.henselian_essSurj*), §2.3 (the first cohomology as
torsor classes), §2.6 (*qcoh_higherDirectImages*, *ample_serre_vanishing*, vanishing on affines),
§§2.9 and 2.10 (*quasiCoherent_topology_comparison*), §4.2 (small extensions), §4.14
(*hilbert_quot_schemes*). §1.35 (*Torsor.smooth_of_smooth*): a torsor under a smooth group scheme is
smooth over the base, used in the Comparison of 1.2 and in 1.6. §4.27
(*embedded_deformation_obstruction*): for a surjection `B → A` of Artinian local rings with kernel `J`
killed by the maximal ideal and a flat closed subscheme `U` of `Y_A` with regularly immersed closed
fibre `Z`, (a) the obstruction `ob(U) ∈ H¹(Z, N) ⊗ J` to a flat embedded lift and the torsor of lifts,
(b) its image under the boundary map is the obstruction of §4.6 to deforming `U`, (c) its
naturality; used in 2.3 and 2.4(a). §4.28 (*hilbert_smooth_at_of_lifting*,
*hilbert_henselian_lifting*): (a) smoothness of a Hilbert scheme at a point from lifting along small
extensions, (b) the lifting of a flat closed subscheme over a Noetherian henselian pair when (a)'s
lifting condition holds over every point of the closed fibre; used in 2.3(c) and 2.4. §5.14
(*euler_sequence*, *first_order_motion*): (a) the Euler sequence `0 → O_X → L^ι → f^*T_ℙ → 0` for
`f : X → ℙ^ι`, (b) first-order motions of `f` given by sections of `L^ι` keep `f^*O(1)`; used in
2.4(d).

### From TauCetiRoadmap.AdicSpacesPartIV

§F1.5 (the weak completion `S†` of a finitely generated algebra over a complete discrete valuation
ring, its presentation, noetherianity, reductions and universal property among weakly complete
finitely generated algebras). §F1.19 (*relative-weak-completeness*): linear growth, sums, weak
completeness over a subring at `p ∈ ℕ`, the weak completion and dagger-finite rings, with (a) the
quotients, weak completeness, universal property and regularity of `p` of the weak completion, the
units `1 − pa` and the integral clause, (b) for `p` prime the comparison `B† = (B ⊗ ℤ_p)†`, its
Noetherian and faithfully flat properties and dagger-finiteness of `R′†`, (c) the domain and
free-module clauses; used in 1.1 and 3.5.

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

§RD.3.38 (`A†` henselian along `π` for `A` finitely generated over a complete discrete valuation ring),
named as the special case of §RD.3.56. §RD.3.56: a ring weakly complete over a subring at `p` is
henselian along `pA`, so maps from smooth algebras to `A/pA` lift; used in 3.5(d).

### From TauCetiRoadmap.JacobianChallenge

§C.2: the bounded complex of finite projective modules computing cohomology after every base change,
semicontinuity, cohomology and base change at points, and Grauert's theorem on a reduced base.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§1.4 (*amplePowersAndFixedTwists*: for `X` proper over a Noetherian `S`, `A` ample and `B` fixed,
`B ⊗ A^m` is relatively very ample for `m` large); §8.4 (Hilbert spaces of proper flat subschemes and
their tangent spaces `Hom(I_C, O_C)`, recalled in 2.3(c)).

### From TauCetiRoadmap.PELModuli

§M1.5 (level structures and their liftability), §M1.7 (the moduli problem, on locally Noetherian
schemes), §M2.4 (finite unramified Isom schemes), §M2.8
(representability and smoothness) and §M5.2 (the Siegel moduli stack `A_(g,D,n)` over `ℤ[1/(n d_g)]`,
smooth, separated, of finite type).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints,
  github.com/openai/math, folder lean/OAI, commit 25d68c0 (Apache License 2.0); machine-written, not
  refereed, read as text. FF is AlgebraicGeometry/FunctionFieldBSD and MW is
  NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer. It proves the statements of 1.1–3.5 for
  its own line classes and cohomology:
  - 1.1: definitions WC, DaggerRing, WTest and DagFinite in FF/WeakCompletion/Defs.lean; linear growth,
    sums and weak completeness (Growth, HasDigits, WeaklyComplete with of_adicComplete, adicComplete,
    mono, isUnit and mem_jacobson) in MW/WeakCompletion.lean; the weak completion and its properties
    (weakSubalgebra, Weak, bijective_modPower, hom_ext, weaklyComplete, lift, inWeak_bijective, map,
    isRegular) in MW/WeakRing.lean; the integral clause in MW/Integrality.lean
    (WeaklyComplete.of_integral); dagger-finite rings and flatness (DagFinite.flat_unit) in
    FF/WeakCompletion/Noetherian.lean; the case `p = 0` and the two further cases in
    FF/WeakCompletion/WC.lean; the domain and free-module clauses in FF/InfinitesimalLifting/DagFree.lean
    (dagDomain, dagFree); reductions (Reduction) in FF/CrystallineCohomology/Scalar.lean; homomorphisms
    over two bases (HomOver) in FF/WeakCompletion/HomOver.lean and their Cartesian description (equiv)
    in FF/WeakCompletion/HomCart.lean; free flat modules over a principal ideal domain in
    FF/InfinitesimalLifting/FFree.lean.
  - 1.2: cocycles and trivialisations (Cocy, Triv, pull) in FF/InfinitesimalLifting/Cocy.lean; UVBase,
    Cocy, Split, IsUniversal and UVE in FF/InfinitesimalLifting/UVE.lean, whose header describes the
    characteristic-zero notion; the class UVBC and nonempty_uve in FF/InfinitesimalLifting/UVFamily.lean,
    its instance in UVBCProof.lean; the class UVExists in UVSpec.lean, its instance in UVProof.lean;
    the construction in UVConstruct.lean and Coord.lean; closed terms Lift.UVBC.functionBSD (no
    argument) and Lift.UVExists.functionBSD (from UVBC, RigidTheory and AVLower) in
    FF/Assembly/BirchSwinnertonDyer.lean.
  - 2.3: Hensel, Unobstructed and the class Hilbert in FF/InfinitesimalLifting/Hilbert.lean, small
    steps in Step.lean; the instance in FF/CoherentSheaves/HilbertSchemes/Proof.lean; closed term
    Lift.Hilbert.functionBSD, with no argument.
  - 2.4: Full, Full.unob, Lifts, prodLift and criterion in FF/InfinitesimalLifting/Criterion.lean,
    with Artin.lean, GraphLift.lean and Ob2.lean; delta, Separates, dual and twist in Separates.lean;
    obstruct and full in Direction.lean; the Euler sequence in Euler.lean.
  - 3.5: FiberSep, of_embedding, of_separates, lifts_product, hensel and model_pair in
    FF/InfinitesimalLifting/ModelProof.lean; WC.smooth_lift in FF/WeakCompletion/Lift.lean; the
    structure Model in FF/CrystallineCohomology/Model.lean; the class ModelExists in
    FF/InfinitesimalLifting/ModelSpec.lean, its instance in ModelProof.lean; closed term
    Lift.ModelExists.functionBSD from RigidTheory, AVLower, DualTheory, Hilbert and UVBC.

  The library exports only lifts_product and the instance of ModelExists from ModelProof.lean; (H1),
  its embedded form and 3.5(d) are internal there. Sections 1.6 and 3.7–3.9 are not in the library.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint,
  December 19, 2026 edition, same repository. It states nothing on lifting abelian varieties,
  universal vector extensions or weak completions, and is listed for provenance only.
- [Stacks] The Stacks project authors, *The Stacks project*: Tag 02HX (More on Morphisms, Lemma
  37.12.1), Tag 02VL (Descent, Lemma 35.23.29), Tag 0CZU (Quot and Hilbert Spaces, Remark 99.7.9),
  cited in SchemeAndStackFoundations §§1.35, 4.27 and 4.28; Tag 05F4 (Limits of Schemes, Lemma
  32.4.10), cited in 3.7 and AbelianSchemesAndArithmeticModuli §A2.11; Tags 01ZM, 01Z6, 07RP, 07RR,
  09MT and 0B8W (Limits of Schemes, Lemmas 32.10.1, 32.4.13, 32.8.10, 32.8.15, 32.4.15 and 32.10.3)
  and Tags 055F, 055I and 0D2S (More on Morphisms, Lemmas 37.28.3, 37.28.6 and 37.50.3), cited in
  AbelianSchemesAndArithmeticModuli §A2.11.
