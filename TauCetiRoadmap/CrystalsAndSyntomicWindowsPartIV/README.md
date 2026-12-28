# Roadmap: crystals and syntomic windows, part IV: the crystal of a universal vector extension

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group and the
rank and leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of
those inputs, that the formula follows once one primary part of `Ш` is finite, has a formal proof
whose step at the characteristic rests on the crystal built here, through the later parts
CrystalsAndSyntomicWindowsPartV to CrystalsAndSyntomicWindowsPartVII and through
FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV. This fourth part builds that
crystal: free modules `M(T) = T^(2n)` with Frobenius, Verschiebung and a connection, over weakly
complete rings `T` on which a prime `p` is regular, without divided powers, as values of an initial
object.

A *base* is a surjection `π : R → K` through which every map to a ring killing `p` factors, with a
universal vector extension `U = (E, q, i)` of rank `n`, with coordinates, of a commutative group `A`
over `Spec K`. A *shell* on a base gives every map `s : R → T` an abelian group holding the vectors
`M(T)`, the points of `E` modulo `p` and the first-order vectors; it is *initial* when every
homomorphism of fibres modulo `p` out of it, into any shell on any base, acts on it in exactly one
compatible way. The headline theorems are these.

- *The lifted case.* If `p` is a prime and `U`, over `Spec R`, stays universal at every map into a
  weakly complete test ring, then the points of `E` and the vectors, glued along the weak logarithms
  of the points trivial modulo `p`, form an initial shell.
- *Models.* Given the weak universality of universal vector extensions over dagger-finite rings, the
  base of every model has an initial shell; a model is a retract, modulo `p`, of a group with a
  universal vector extension over a weakly complete, dagger-finite ring `R` with `p` regular and
  `R/pR` a principal ideal domain.
- *The crystal.* On an initial shell, for `T` weakly complete with `p` regular and a Frobenius lift
  `σ`, the matrices `Φ` and `V` of Frobenius and Verschiebung satisfy `VΦ = ΦV = p`; exactly one
  matrix `P` has `ΦP = diag(p, 1)`, it is invertible, `V = P·diag(1, p)`, and `P` is the matrix of a
  display over the `p`-frame `(T, pT, σ, pa ↦ σ(a))`. For a derivation `δ` of `T`, let `θ(q)` be the
  first-order variation of a point `q` along `δ`, `∇` its value on vectors, which is `δ + G` for a
  matrix `G`, and `d(q)` the vector with `Φ·d(q)` equal to the Frobenius image of `q` minus its image
  under `σ`; when `δσ = pσδ`, `∇(d q) = θ(q) − V(σ∘θ(q))`.
- *Crystal theories.* Given weak universality there is a crystal theory: these data with their laws
  for every model, and comparison matrices between models that are multiplicative, compute tangent
  maps modulo `p` and send Verschiebung to `V`.

It rests on CrystalsAndSyntomicWindows for Frobenius and Verschiebung on fibres, lifts to universal
vector extensions and coordinates; on CrystalsAndSyntomicWindowsPartIII for weak universality and the
weak logarithm; on AbelianDualityAndLiftingPartII for test rings, universal vector extensions and
models; on FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII for frames, normal pairs and the laws
of a display; and on Tau Ceti for the frame of a Frobenius lift and the tilde module.

## How to read the build

Layer 1 below builds bases, arrows, shells, responses, initial shells and the group `Q` of a shell
(1.1), and the uniqueness of initial shells on one base, at test rings, up to a canonical isomorphism
(1.5). Layer 2 builds initial shells: for a lifting (2.2), then for retracts and models (2.3). Layer 3
builds the crystal of an initial shell, its Frobenius, Verschiebung, connection, display matrix,
packages and the class of crystal theories (3.4), its transport between initial shells on one base (3.6)
and the functoriality of its display (3.7).

## Conventions

- **Rings and universes.** Rings are commutative with `1` and lie in one universe. The formal library
  OAI26lib works in universe `0` (rings in `Type`), so its statements are the case of that universe;
  where a section says the collection's Lean development proves a statement, the universe-`0` case is
  meant, it is a target beside the general one, and it follows from it by specialisation. This roadmap
  reads the collection's proofs as text and does not build them.
- **The integer `p`.** In 1.1, 1.5 and 2.3(a), (b), and in 3.4(a), (c) and (g), `p` is any natural
  number; it is a prime in 2.2, 3.4(b), (d), 3.6 and 3.7, and the prime of a model in 2.3(c) and
  3.4(e), (f), (h). Weak completeness, test rings (weakly complete, with `p = 0` or `p` regular; every
  ring in which `p = 0` is one), dagger-finite rings and reductions (onto, with kernel `pT`) are taken
  at `p`, as in AbelianDualityAndLiftingPartII §§1.1(a) and 1.1(b). A *good test ring* is a ring
  weakly complete at `p` on which `p` is regular, as in CrystalsAndSyntomicWindowsPartIII. Every ring
  `T` has the reduction `T → T/pT`.
- **Groups, points and maps.** As in CrystalsAndSyntomicWindows, a commutative group `G` over
  `Spec K` is given by its groups of points `G(s)` over ring maps `s : K → T`, and `φ : T → T′`
  induces `G(φ) : G(s) → G(φ∘s)`. Vector extensions with coordinates of rank `n`, universality at `s`
  for a class of rings, and universal vector extensions (whose `A` is an abelian scheme) are those of
  AbelianDualityAndLiftingPartII §§1.2(b) and 1.2(c), written `U = (E, q, i)` with `q : E → A` and
  `i : Tⁿ → E(s)`; homomorphisms of fibres `f : (A, s) → (B, t)` are those of
  AbelianDualityAndLiftingPartII §1.1(c). Tangent modules and tangent maps, Frobenius `Fr` and
  Verschiebung `V` on fibres with `V∘Fr = p` and `Fr∘V = p`, the universal lifting problem, the lift
  `f̃` of a homomorphism of fibres with its linear part `L_f`, tangent bases and coordinates, and the
  maps `pc` and `ṽ` are those of CrystalsAndSyntomicWindows §§2.3(a), (b), (d), (e), (g), (h) and (i).
- **Dual numbers.** `T[ε]` is the ring of dual numbers of `T`, `c : T → T[ε]` the inclusion,
  `e₀ : T[ε] → T` the map `ε ↦ 0`, `m_a : T[ε] → T[ε]` the map `ε ↦ aε` for `a ∈ T`, and `φ[ε]` the
  coefficientwise map of `φ : T → S`. For a derivation `δ` of `T`, `1 + εδ` is the ring map
  `a ↦ a + δ(a)ε`, the edge map of CrystalsAndSyntomicWindowsPartII §1.1(c). Dual numbers of a test
  ring are a test ring (CrystalsAndSyntomicWindows §1.2(a)), and `ρ[ε]` is a reduction when `ρ` is
  one (CrystalsAndSyntomicWindowsPartII §1.2, its paragraph on dual numbers).
- **Coordinates and blocks.** `Idx = {1, …, n} ⊔ {1, …, n}` and `M(T) = T^Idx`; the first block holds
  Lie coordinates and the second vector coordinates, as in the coordinates of
  CrystalsAndSyntomicWindows §2.3(g), and a vector is written `(v₁, v₂)`. Matrices act on column
  vectors, and ring maps act on vectors and matrices entrywise. `D = diag(p, 1)` and `E = diag(1, p)`
  are the matrices of CrystalsAndSyntomicWindows §1.1(l): `DE = ED = p`, their entries are integers,
  so every ring map fixes them, and `x ↦ Dx` is injective when `p` is regular. Witness: for `n = 1`,
  `p = 3` and `v = (1, 1)`, `Dv = (3, 1)` and `Ev = (1, 3)`; modulo `3`, `Dv` becomes `(0, 1)`, a
  vector coordinate only, and this is how `D` sends vectors into the points modulo `p` in 1.1(g)(ii).
- **Letters.** `E` is the total space of `U`; the diagonal matrix `E` occurs only inside matrix
  products (`V = PE`, `DE = p`) and is called the matrix `E` in prose. `P` is the display matrix of
  3.4(d); the idempotent of 2.3(b) is written `pr_s`. `I` and `J` are the matrices of 2.3(a); the
  finite index sets of 1.1(f) are `ℐ` and `𝒥`. The word *window* is kept for the coefficient windows
  of the family; the structure of 3.4(d) is a *display over a frame*. Base, arrow, shell, response,
  lifting and package are this roadmap's words, each defined at first use; `f_*`, `L(f)`, `τ`, `κ`,
  `λ_f` and `Φ` are its notation.
- **Routes and statuses.** A route marked T1 is complete from Mathlib, the pinned Tau Ceti, the cited
  sections and earlier sections, every side condition written out. A route marked T2 states the result
  exactly and outlines the formal library's route step by step, the side conditions being the
  library's. The routes of 1.5, 3.6 and 3.7 are written here and are complete in the T1 sense.
- **The family's suppliers.** CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII,
  CrystalsAndSyntomicWindowsPartIII and AbelianDualityAndLiftingPartII are cited by the ids their
  headings carry. The family also cites a section by its minor id alone: `§N(x)` of such a roadmap is
  section `N` of the layer that holds it, with its clause letter (Part III `§4(c)` is
  CrystalsAndSyntomicWindowsPartIII §4.4(c)). The *Needs:* lines cite CrystalsAndSyntomicWindowsPartIII
  by its ids and name the other three of these roadmaps without ids; the `### Dependencies` of each
  layer list, section by section and clause by clause, the ids each section uses from all four.
- **Numbering.** In that short form this roadmap's `§N` is its section with minor id `N`: `§1`, `§2`,
  `§3` and `§4` are 1.1, 2.2, 2.3 and 3.4, so that `§1(g)(iv)` is 1.1(g)(iv) and `§4(e)` is 3.4(e).
  Clause letters, numerals and the labels (S1)–(S13), (R1)–(R4), (L1)–(L7), (D1)–(D4), (M1)–(M3), (N)
  and (C1)–(C4) are those the family's citations of this roadmap use. The sections 1.5, 3.6 and 3.7
  have no short form.
- **Locators.** Paths in OAI26lib locators are relative to the folder
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` of the repository, at the commit the references give;
  declaration names follow the path, in parentheses.
- **Acceptance test.** `Suggested.lean` states no theorem. The lifting lemmas of 1.1(f) are statable on
  Mathlib's matrices, but they are lemmas on arbitrary matrices over an arbitrary ring, not headlines,
  and stay README targets; the module docstring says so. The four headlines of the summary speak of
  objects that neither Mathlib nor Tau Ceti has at the pins (groups given by their points over a base,
  universal vector extensions with coordinates, homomorphisms of fibres, shells and initial shells, the
  weak logarithm and the class of weak universality), and the crystal headline (3.4(b)–(d)) also needs a
  display over a frame, which Tau Ceti does not define (it has the frame
  `TauCeti.DisplayFrame.ofFrobeniusLift`, normal pairs and the tilde module `TauCeti.DisplayFrame.Tilde`
  that carries a display's normal representation). The module docstring names each of them as
  not statable, with these missing carriers, and nothing is stated in their place.

## Layer 1: Shells and initial shells over weakly complete test rings

### 1.1 Bases, arrows, shells, responses, initial shells and the group Q

Throughout this section `p` is a natural number. Two statements of CrystalsAndSyntomicWindows used
here and in 3.4(c) involve `p`, the matrix `D` (CrystalsAndSyntomicWindows §1.1(l)) and the dual
numbers of a test ring (CrystalsAndSyntomicWindows §1.2(a)); that roadmap states both for every natural
number `p`, and they are used so.

**(a) Bases.** A *base* `X` consists of rings `R` and `K`; a surjective ring map `π : R → K` through
which every ring map from `R` to a ring in which `p = 0` factors (equivalently, `ker π ⊆ pR`); a
commutative group `A` over `Spec K`; a universal vector extension `U = (E, q, i)` of `A` of rank `n`;
and coordinates for `U`. For `s : R → T` and `j : T → S` with `p = 0` in `S`, `s_j : K → S` is the
map with `j∘s = s_j∘π`, unique because `π` is onto. Subscripts `X`, `Y` distinguish bases:
`Idx_X`, `M_X(T)`. For `p = 0` in `T` and `v ∈ M(T)`, `τ(v) ∈ E(c∘s_id)` is the point over `T[ε]`
that reduces to `0` and has coordinates `v` in the tangent basis of `E`; `τ(0, w) = i(εw)`
(CrystalsAndSyntomicWindows §2.3(g)). Definition. (OAI26lib, CrystallineCohomology/Arrow.lean: Base,
Base.down, Base.factors, Base.uniq; Shell.lean: Base.Idx, Base.M; LinearBasics.lean: Base.thick.)

**Checks.**
- The factorisation clause is `ker π ⊆ pR`: `ℤ → ℤ/p²` qualifies (`p²ℤ ⊆ pℤ`), while for `p ≠ 1`
  `ℤ[x] → ℤ`, `x ↦ 0`, does not, since `ℤ[x] → (ℤ/p)[x]` kills `p` but not `x`; for `p = 1`,
  `pR = R` and every surjection qualifies. With `K = R` and `π = id` the clause holds for every `R`;
  the base of a lifting has this form.
- For `n = 0`, `A = E = Spec K`, every `E(s)` is `0`, `Idx` is empty and `M(T) = 0`.

**(b) Arrows.** For bases `X`, `Y`, a ring `T`, `s : R_X → T` and `t : R_Y → T`, an *arrow*
`f : (X, s) → (Y, t)` assigns to every `j : T → S` with `p = 0` in `S` a homomorphism of fibres
`f_j : (A_X, s_j) → (A_Y, t_j)`, such that for every `φ : S → S′`, `f_(φ∘j)` is the base change of
`f_j` along `φ`: a homomorphism of fibres modulo `p`, kept as a natural family. Arrows have identities,
composites, sums and base changes `φ^*f : (X, φ∘s) → (Y, φ∘t)` along every `φ : T → D`, with
`(φ^*f)_j = f_(j∘φ)`; composition is associative and unital and commutes with base change. If
`ρ : T → S` is a reduction, `f ↦ f_ρ` is a bijection from the arrows `(X, s) → (Y, t)` to the
homomorphisms of fibres `(A_X, s_ρ) → (A_Y, t_ρ)`, whose inverse `g ↦ [g]` respects identities,
composites and sums. The thickening `f[ε] = c^*f` has `e₀^*(f[ε]) = f` and `m_a^*(f[ε]) = f[ε]`.
Route T1: every `j` with `p = 0` in its target factors through `ρ`, uniquely since `ρ` is onto
(AbelianDualityAndLiftingPartII §1.1(b)), so `f_j` is the base change of `f_ρ`; the identities on
`f[ε]` hold because `e₀∘c = id` and `m_a∘c = c`. (OAI26lib, CrystallineCohomology/Arrow.lean: Arrow,
ext_red, lift, eval_lift, bc, bc_bc, comp, comp_assoc, id, lift_id, lift_comp, lift_add;
ArrowJet.lean: thick, red_thick, scale_thick, map_thick.)

**Checks.**
- If `p = 0` in `T`, `id_T` is a reduction (its kernel is `0 = pT`), and the arrows `(X, s) → (Y, t)`
  are exactly the homomorphisms of fibres `(A_X, s_id) → (A_Y, t_id)`.

**(c) Shells.** A *shell* `H` on a base `X` consists of: for every ring `T` and `s : R → T`, an abelian
group `H(s)`; for test rings `T`, `S` and `φ : T → S`, an additive `H(φ) : H(s) → H(φ∘s)`; for a test
ring `T`, an additive `vec : M(T) → H(s)`; for a ring `T` with `p = 0`, an additive
`sp : E(s_id) → H(s)`; and for a test ring `T`, an additive `jet : M(T) → H(c∘s)` (`T[ε]` is a test
ring). Axioms, all rings being test rings:
- (S1) `H(id) = id` and `H(ψ)∘H(φ) = H(ψ∘φ)`;
- (S2) `H(φ)(vec v) = vec(φ∘v)`;
- (S3) `vec` is injective;
- (S4) for a reduction `ρ : T → S`, `H(ρ)` is onto, and (S5) every element of its kernel is `vec(v)`
  for some `v`;
- (S6) for `p = 0` in `T` and `φ : T → S`, `H(φ)(sp x) = sp(E(φ)x)`;
- (S7) `sp(i(w)) = vec(0, w)`;
- (S8) if `sp(x) = vec(v)` then `q(x) = 0`;
- (S9) `H(φ[ε])(jet v) = jet(φ∘v)`;
- (S10) `H(e₀)(jet v) = 0`;
- (S11) `H(m_a)(jet v) = jet(av)`;
- (S12) `jet(pv) = vec(ε·pv)`;
- (S13) if `p = 0` in `T`, `jet(v) = sp(τ(v))`.

A shell is an ambient system of groups holding the vectors, the points modulo `p` and the first-order
vectors. Definition. (OAI26lib, CrystallineCohomology/Shell.lean: Shell, with the fields map_id,
map_map, map_vec, vec_inj, red_surj, red_ker, map_sp, sp_i, sp_exact, map_jet, red_jet, scale_jet,
jet_p, jet_sp.)

**Checks.**
- For `n = 0` the zero shell (`H(s) = 0`, all maps `0`) is a shell: `M(T) = 0` and `E(s_j) = 0`.
- Vectors alone are no shell once `A` has a nonzero point over some `s_id` with `p = 0` in `T`: with
  `H(s) = M(T)` and `vec = id`, every `sp(x)` lies in `vec(M(T))`, so (S8) would force `q(x) = 0` for
  every `x ∈ E(s_id)`, while `q` is onto `A(s_id)`.
- (S5) is an inclusion, not an equality: for `p = 0` in a nonzero `T` and `n ≥ 1`, `id_T` is a
  reduction and `H(id_T) = id` by (S1) has kernel `0`, while `vec(M(T)) ≅ T^(2n)` is nonzero. By
  (S5), (S2) and (S3) at `S`, the kernel of `H(ρ)` is exactly `vec(p·M(T))`, which is `0` there.

**(d) First consequences**, for a shell `H` and test rings.
- (i) For `p = 0` in `T`: `sp(x) = vec(v)` exactly when `x = i(w)` and `v = (0, w)` for some `w`; `sp`
  is injective.
- (ii) For a reduction `ρ`: if `H(ρ)(x) = vec(w)`, then `x = vec(v)` with `ρ∘v = w`.
- (iii) If `jet(v) = vec(εw)` then `v = w`; `jet` is injective.
- (iv) For a reduction `ρ : T → S`, an element of `H(c∘s)` killed by `H(e₀)` and by `H(ρ[ε])` is
  `vec(ε·pv)` for some `v ∈ M(T)`.
- (v) For a reduction `ρ`, an `x ∈ H(c∘s)` with `H(e₀)(x) = 0` and `H(ρ[ε])(x) = sp(y)` for some point
  `y` is `jet(v)` for some `v`.

Route T1. (i) (S8) gives `x = i(w)`; then (S7) and (S3); `sp(x) = 0` forces `w = 0`. (ii) Lift `w` to
`v₀`; `x − vec(v₀)` is `vec(u)` by (S5), and `ρ∘(v₀ + u) = w` by (S2) and (S3). (iii) If `p = 0` in
`T`: `sp(τ v) = vec(εw)` gives, by (i), `τ(v) = i(u)` with `(0, u) = εw`, so `w₁ = 0`, `u = εw₂` and
`τ(v) = i(εw₂) = τ(0, w₂)`, and `τ` is injective. If `p` is regular: `p·jet(v) = vec(ε·pw)` and
`jet(pv) = vec(ε·pv)` by (S12), so `pv = pw` by (S3). For injectivity take `w = 0`. (iv) `ρ[ε]` is a
reduction; by (S5), (S2) and (S3) the element is `vec(u)` with `ρ[ε]∘u = 0`, so `u = p(a + εb)`
(`p` divides `a + εb` exactly when it divides `a` and `b`); `H(e₀)` gives `vec(pa) = 0`, so `pa = 0`
and `u = ε·pb`. (v) `sp(E(e₀)y) = H(ρ)(H(e₀)x) = 0`, so `y = τ(w̄)`; lift `w̄` to `w`; `x − jet(w)` is
killed by `H(e₀)` ((S10)) and by `H(ρ[ε])` ((S9), (S13)), so by (iv) and (S12) it is `jet(pv)`.
(OAI26lib, CrystallineCohomology/Shell.lean: sp_vec, sp_inj, red_vec, jet_recog, jet_inj, ker_vec_p,
ker_ep_p, exists_jet; LinearBasics.lean: Reduction.vSurj, Reduction.vDiv, ep, exists_ep.)

**(e) Responses and initial shells.** Let `H` be a shell on `X`, `H′` a shell on `Y`, `T` a ring and
`f : (X, s) → (Y, t)` an arrow. A *response* of `H′` to `f` consists, for every test ring `S` and
`j : T → S`, of an additive `val_j : H(j∘s) → H′(j∘t)` and an `S`-linear `lin_j : M_X(S) → M_Y(S)`,
with:
- (R1) `H′(φ)∘val_j = val_(φ∘j)∘H(φ)` for `φ : S → D`;
- (R2) `val_j(vec v) = vec(lin_j v)`;
- (R3) if `p = 0` in `S`, `val_j(sp x) = sp(f̃_j(x))`, where `f̃_j : E_X(s_j) → E_Y(t_j)` is the lift
  of `f_j` (CrystalsAndSyntomicWindows §2.3(e));
- (R4) `val_(c∘j)(jet v) = jet(lin_j v)`.

An *initial shell* on `X` is a shell `H` together with, for every base `Y` (at the same `p`), every
shell `H′` on `Y`, every test ring `T`, all `s`, `t` and every arrow `f : (X, s) → (Y, t)`, a response
of `H′` to `f`, such that any two responses of `H′` to `f` are equal. No category is declared: its
objects would be the shells on all bases and a morphism an arrow with a response to it, and *initial*
means exactly this clause, which quantifies over every base, every shell on it and every test ring
(`p = 0` or `p` regular).

For initial shells `H` on `X` and `H′` on `Y` put `f_* = val_id : H(s) → H′(t)` and let
`L(f) ∈ M_(Idx_Y × Idx_X)(T)` be the matrix of `lin_id`. Prove:
- `f_*(vec v) = vec(L(f)v)`; `f_*(sp x) = sp(f̃_id x)` if `p = 0` in `T`; `f[ε]_*(jet v) = jet(L(f)v)`;
- `H′(φ)∘f_* = (φ^*f)_*∘H(φ)` and `φ(L(f)) = L(φ^*f)` for `φ : T → D` of test rings;
- `id_* = id` and `L(id) = 1`; `f ↦ f_*` and `f ↦ L(f)` are additive; and for `g : (Y, t) → (Z, u)` and
  an initial shell on `Z`, `(g∘f)_* = g_*∘f_*` and `L(g∘f) = L(g)L(f)`;
- *modulo `p`*: for `j : T → S` with `p = 0` in `S`, `j(L(f))` is the matrix of the tangent map of
  `f̃_j` in the tangent bases of `E_X`, `E_Y`; its first block is the tangent map of `f_j` in the
  tangent bases of `A_X`, `A_Y`, and it sends `(0, w)` to `(0, L_(f_j)w)`.

Route T1: both sides of each identity are responses to one arrow (the maps `val_(j′∘j)`, `lin_(j′∘j)`
of a response to `f` form a response to `j^*f`; composites, sums and identities of responses are
responses; `lin` is determined by `val` through (R2) and (S3)). Modulo `p`: if `p = 0` in `T`,
`jet(L(f)v) = f[ε]_*(sp τ(v)) = sp(f̃(τ v)) = jet(Tan(f̃)v)` by (S13) and (R3), and `jet` is injective;
in general apply `φ = j`; the two blocks are CrystalsAndSyntomicWindows §§2.3(g) and 2.3(e).
Definitions and T1. (OAI26lib, CrystallineCohomology/Response.lean: Response, ext, id, comp, add, bc,
Initial, send, lin, send_id, send_comp, send_add, lin_id, lin_comp, lin_add, send_vec, send_sp,
send_bc, map_send, map_lin, send_jet; Tangent.lean: tanAction, tanAction_coord, tanAction_fst,
tanAction_right, Initial.lin_special, Initial.lin_mod.)

**Checks.**
- For `n = 0` the zero shell is initial: its groups are `0`, so the zero maps are a response to every
  arrow and the only one.
- Shape modulo `p`: in (Lie, vector) blocks, `j(L(f))` is `[[Tan f_j, 0], [∗, L_(f_j)]]`. A matrix with
  a nonzero (Lie, vector) block would send the vector point `τ(0, w) = i(εw)` to a point whose image in
  `A` is nonzero, which `f̃_j` never does, as `q∘f̃_j = f_j∘q`.
- `L(p·id) = p·1` by additivity; modulo `p` its first block is `Tan(p·id) = p = 0`, as it must be.

**(f) Matrices along a surjection with kernel in the Jacobson radical.** Let `T` be weakly complete
and `ρ : T → S` a reduction; more generally, let `T` be any ring and `ρ : T → S` a surjection whose
kernel lies in the Jacobson radical of `T` (a reduction of a weakly complete ring is one: its kernel is
`pT`, and `1 − pa` is a unit for every `a`: the sequence `(aⁿ)` has linear growth, so it has a sum `b`
(AbelianDualityAndLiftingPartII §1.1(a)), and `(1 − pa)b − 1` lies in every `pⁿT`, whose intersection
is `0`).
- (i) A square matrix `A` over `T` with `ρ(A) = 1` is invertible.
- (ii) Let `e ∈ M_𝒥(T)` with `e² = e`, and let `a ∈ M_(𝒥×ℐ)(S)` and `b ∈ M_(ℐ×𝒥)(S)` satisfy `ba = 1`
  and `ab = ρ(e)` (`ℐ`, `𝒥` finite). Then there are `i₀ ∈ M_(𝒥×ℐ)(T)` and `j₀ ∈ M_(ℐ×𝒥)(T)` with
  `ρ(i₀) = a`, `ρ(j₀) = b`, `j₀i₀ = 1` and `i₀j₀ = e`.

Route T1. (i) `ρ` is onto with kernel in the Jacobson radical, so it is a local homomorphism (Mathlib
`RingHom.isLocalHom_iff_ker_le_jacobson`), and a local homomorphism applied entrywise reflects the
invertibility of square matrices (Tau Ceti `Matrix.isUnit_map_iff`); `ρ(A) = 1` is invertible, hence so
is `A`. Alternatively, `ρ(det A) = det ρ(A) = 1` (Mathlib `RingHom.map_det`), so `det A − 1` lies in the
Jacobson radical and `det A = 1 + (det A − 1)` is a unit (Mathlib `Ring.mem_jacobson_iff`, in the form
`Ideal.isUnit_of_sub_one_mem_jacobson`); a square matrix with unit determinant is invertible (Mathlib
`Matrix.isUnit_iff_isUnit_det`). For a reduction of a weakly complete ring, `A = 1 + p·B` for a matrix
`B` over `T`, and this case is Tau Ceti's `Matrix.isUnit_det_one_add_smul` (for `r` in the Jacobson
radical, `det(1 + r·B)` is a unit) with `r = p`. (ii) Lift `a`, `b` to `a₀`,
`b₀` (`ρ` is onto); put `i₀ = e·a₀`, so `e·i₀ = i₀` and `ρ(i₀) = aba = a`; `b₀i₀` reduces to `1`, so it
has an inverse `d` by (i); put `j₀ = d·b₀·e`, so `j₀e = j₀`, `ρ(j₀) = bab = b` (`ρ(d) = 1`) and
`j₀i₀ = d·b₀·i₀ = 1`. Then `g = i₀j₀` has `g² = g` and `eg = g = ge`, and `u = 1 − e + g` reduces to
`1`, so it is invertible; `ug = g − eg + g² = g` and `ue = e − e + ge = g`, hence `g = e`. (OAI26lib,
CrystallineCohomology/MatrixLift.lean: Reduction.matrix_surj, matrix_unit, lift_matrix_factorization.)

**Checks.**
- The kernel condition is needed: `ρ : ℤ → 𝔽_p` and the `1 × 1` matrix `1 + p` reduce to `1`, but
  `1 + p` is not a unit of `ℤ`, whose Jacobson radical is `0`; over `ℤ_p` it is a unit.
- (ii) with `𝒥 = {1, 2}`, `ℐ = {1}`, `T = ℤ_p`, `S = 𝔽_p`, `c ∈ ℤ_p` and `e = [[1, 0], [c, 0]]`
  (idempotent), `a = (1, c̄)ᵀ`, `b = (1, 0)`: the naive lifts `a₀ = (1, c + p)ᵀ`, `b₀ = (1, 0)` give
  `a₀b₀ = [[1, 0], [c + p, 0]] ≠ e`, while the route's `i₀ = e·a₀ = (1, c)ᵀ` and `j₀ = (1, 0)` give
  `i₀j₀ = e` and `j₀i₀ = 1`.

**(g) The group `Q`.** Let `H` be an initial shell on `X` (only (vi) uses more than the shell). For a
test ring `T` and `s : R → T`, `Q(s) ⊆ H(s)` is the subgroup of the `x` such that, for every ring `S`
with `p = 0` and every `j : T → S`, `H(j)(x)` lies in `sp(E(s_j))`; for `T` not a test ring,
`Q(s) = H(s)`. For a test ring `T`:
- (i) `red_j : Q(s) → E(s_j)` is the additive map with `sp(red_j x) = H(j)(x)`, and
  `pt_j = q∘red_j : Q(s) → A(s_j)`;
- (ii) `ins : M(T) → Q(s)`, `ins(v) = vec(Dv)`, and `red_j(ins v) = i(j∘v₂)`;
- (iii) `ins` is injective if `p` is regular on `T`;
- (iv) for a reduction `ρ : T → S`, `red_ρ` and `pt_ρ` are onto and `M(T) → Q(s) → A(s_ρ)` (`ins`, then
  `pt_ρ`) is exact; so for a good test ring `T` the sequence `0 → M(T) → Q(s) → A(s_ρ) → 0` is exact;
- (v) `H(φ)` maps `Q(s)` into `Q(φ∘s)` for `φ : T → T′` of test rings, `H(φ)(ins v) = ins(φ∘v)`, and
  `red_(j′)(H(φ)x) = E(ψ)(red_j x)` whenever `ψ∘j = j′∘φ`;
- (vi) for an initial shell `H′` on `Y` and an arrow `f : (X, s) → (Y, t)`, `f_*` maps `Q(s)` into
  `Q(t)`, and `red_j(f_* x) = f̃_j(red_j x)`;
- (vii) an element of `Q(c∘s)` killed by `H(e₀)` is `jet(v)` for some `v ∈ M(T)`, and
  `red_(j[ε])(jet v) = τ(j∘v)` for `j : T → S` with `p = 0` in `S`.

Route T1. (i) (d)(i). (ii) `D ≡ diag(0, 1)` modulo `p`, so `H(j)(vec(Dv)) = vec(0, j∘v₂) = sp(i(j∘v₂))`
by (S2) and (S7). (iii) `x ↦ Dx` is injective (CrystalsAndSyntomicWindows §1.1(l)), and (S3). (iv) For
`y ∈ E(s_ρ)` take `x` with `H(ρ)(x) = sp(y)` ((S4)); every `j` factors as `j̄∘ρ` and
`H(j)(x) = sp(E(j̄)y)` by (S6), so `x ∈ Q(s)` and `red_ρ(x) = y`; `q` is onto on points.
`pt_ρ(ins v) = q(i(ρ∘v₂)) = 0`. If `pt_ρ(x) = 0`, then `red_ρ(x) = i(w)` and `H(ρ)(x) = vec(0, w)`, so
`x = vec(v)` with `ρ∘v = (0, w)` by (d)(ii); `v₁ = pu` and `x = ins(u, v₂)`. (v) (S1), (S2), (S6).
(vi) `H′(j)(f_* x) = (j^*f)_*(sp(red_j x)) = sp(f̃_j(red_j x))` by (e) and (R3). (vii) (d)(v) with the
reduction `T → T/pT`, then (S9) and (S13). Definition and T1. (OAI26lib, CrystallineCohomology/Q.lean:
vmap_D, red_D, exists_D, Q, reduce, reduce_surj, ins, val_ins, ins_inj, reduce_ins, point, point_surj,
exact, mapQ, mapQ_ins, mapQ_id, mapQ_mapQ, reduce_mapQ, sendQ, val_sendQ, reduce_sendQ, exists_jet_q,
reduce_jet.)

**Checks.**
- `p = 0` in `T`, say `T = 𝔽_p`: taking `j = id`, `Q(s) = sp(E(s_id)) ≅ E(s_id)`, and `ins` is
  `v ↦ sp(i(v₂))`, which kills the Lie block, `ins(1, 0) = vec(p, 0) = 0`; so (iii) needs `p` regular,
  and the sequence of (iv) reads `M(T) → E(s_id) → A(s_id) → 0`.
- `D`, not `E`: `{v : vec(v) ∈ Q(s)} = D·M(T) = {v : v₁ ∈ pT}`, by (d)(i) over `T/pT`. With the matrix
  `E` in place of `D`, `vec(E(1, 0)) = vec(1, 0)` would not lie in `Q(s)`: over `T/pT` it is not the
  image of a point, its first block being nonzero.

*Needs:* Mathlib `RingHom.isLocalHom_iff_ker_le_jacobson`, `RingHom.map_det`, `Ring.mem_jacobson_iff`,
`Ideal.isUnit_of_sub_one_mem_jacobson`, `Matrix.isUnit_iff_isUnit_det`, `DualNumber`; Tau Ceti
`Matrix.isUnit_map_iff`, `Matrix.isUnit_det_one_add_smul`; and the sections of CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII that the Dependencies of this layer
list for this section.

### 1.5 Uniqueness of initial shells

Let `H` and `H′` be initial shells on one base `X`. For a test ring `T` and `s : R → T`, let
`1_s : (X, s) → (X, s)` be the identity arrow, `u_s = (1_s)_* : H(s) → H′(s)` the map of the response
of `H′` to `1_s`, and `U_s = L(1_s) ∈ M_Idx(T)` its matrix (1.1(e), with `H` as source and `H′` as
target). Prove:
- (a) `u_s` is an additive bijection, whose inverse is the corresponding map from `H′` to `H`; it is
  natural, `H′(φ)∘u_s = u_(φ∘s)∘H(φ)`; it carries `sp` to `sp` and `vec(v)` to `vec′(U_s v)`, and
  `u_(c∘s)` carries `jet(v)` to `jet′(U_s v)`; and it maps `Q(s)` onto `Q′(s)` with
  `red′_j∘u_s = red_j`.
- (b) `U_s` is invertible, `φ(U_s) = U_(φ∘s)` for maps of test rings, and `j(U_s) = 1` for every
  `j : T → S` with `p = 0` in `S`; so `U_s = 1 + pN_s` for a matrix `N_s`, unique when `p` is regular.
- (c) `u` is the only family of additive maps that, with some `lin`, is a response of `H′` to the
  identity arrows; and for an arrow `f : (X, s) → (Y, t)` and initial shells `H̄`, `H̄′` on `Y` with
  their maps `ū`, `Ū`: `f_*′∘u_s = ū_t∘f_*` and `L′(f)·U_s = Ū_t·L(f)`, where `f_*`, `L` are taken
  from `H` to `H̄` and `f_*′`, `L′` from `H′` to `H̄′`.

Route, written here: identities and composites of responses are responses, and responses are unique
(1.1(e)); the composite of the response of `H′` to `1_s` with that of `H` to `1_s` (from `H′`) is a
response of `H` to `1_s`, hence the identity, and symmetrically; `Q`, `red` and naturality are 1.1(g)(v),
(vi) with `f̃ = id`; modulo `p`, 1.1(e) makes `j(U_s)` the tangent matrix of the lift of the identity,
which is `1`; (c) is uniqueness of the response of `H̄′` to `1_t∘f = f∘1_s`.

**Checks.**
- `U_s` need not be `1`. For an initial shell `H` and a square matrix `N₀` over `R` indexed by `Idx`,
  put `H′(s) = H(s)`, `vec′_s(v) = vec_s(s(1 + pN₀)v)`, `jet′_s(v) = jet_s(s(1 + pN₀)v)` and
  `sp′ = sp`. On test rings `s(1 + pN₀)` is invertible (it is `1` when `p = 0`, and has determinant
  `≡ 1` modulo `p` with `p` in the Jacobson radical when `p` is regular), (S7) and (S13) hold because
  `pN₀` vanishes when `p = 0`, and (S12) holds as `jet′(pv) = vec(ε·p·s(1 + pN₀)v) = vec′(ε·pv)`; so
  `H′` is an initial shell, and `u_s = id` with `U_s = s(1 + pN₀)⁻¹ ≠ 1` as soon as `p·s(N₀) ≠ 0`.
- For `H′ = H`, `u = id` and `U = 1`.

*Needs:* 1.1.

### Examples

- For `n = 0` (`A = Spec K`) every group of a shell may be `0`; the zero shell is initial, `Q = 0`, and
  the exact sequence of 1.1(g)(iv) is `0 → 0 → 0 → A(s_ρ) → 0` with `A(s_ρ)` a point.
- For `p = 0` in `T`, `Q(s) ≅ E(s_id)` and `ins` factors through the vector block.
- The rescaled initial shell of the Check of 1.5, with `U_s = s(1 + pN₀)⁻¹`.

### Dependencies

1.1 uses CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e) and 2.3(g),
CrystalsAndSyntomicWindowsPartII §1.2 and AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c),
1.2(b) and 1.2(c); 1.5 uses 1.1.

## Layer 2: Initial shells of liftings, retracts and models

### 2.2 The lifted case

Throughout this section `p` is a prime. Points trivial modulo `p`, their congruence subgroups, tiny
points and the coordinates of the logarithmic derivative are those of CrystalsAndSyntomicWindowsPartIII
§§2.2(b), 2.2(c) and 2.2(f): a point `x ∈ G(s)` is *trivial modulo `a ∈ T`* if every ring map out of `T`
killing `a` sends it to `0`. Weak logarithms, arcs, arc-liftable groups and interpolation are those of
CrystalsAndSyntomicWindowsPartIII §§4.4(a) and 4.4(c)–(g).

**(a) Liftings.** A *lifting* `Λ` consists of a ring `R`; a commutative group `A` over `Spec R`; a
universal vector extension `U = (E, q, i)` of `A` of rank `n`; coordinates for `U`; and the hypothesis
that for every test ring `T` and every `s : R → T`, `U` is universal at `s` for the class of test rings
(AbelianDualityAndLiftingPartII §1.2(c)), so that the universal lifting problem of
CrystalsAndSyntomicWindows §2.3(d) has its theorem for that class. Its base `X_Λ` has `K = R` and
`π = id`. Definition. (OAI26lib, CrystallineCohomology/LiftQuot.lean: Lifting, base.)

**(b) The shell of a lifting.** For `s : R → T` let `Rel(s) ⊆ E(s) × M(T)` be the set of pairs
`(i(u) + x, −((0, u) + v))` with `u ∈ Tⁿ`, `x ∈ E(s)` trivial modulo `p`, and `v` a weak logarithm of
`x` in the tangent basis of `E`. It is a subgroup: the points trivial modulo `p` form a subgroup
(CrystalsAndSyntomicWindowsPartIII §2.2(c)); `0` is a weak logarithm of `0` and weak logarithms add
(CrystalsAndSyntomicWindowsPartIII §4.4(f)); `−v` is a weak logarithm of `−x` by the definition
(CrystalsAndSyntomicWindowsPartIII §4.4(a)), tiny points being additive in their vector
(CrystalsAndSyntomicWindowsPartIII §2.2(b)). Put `H_Λ(s) = (E(s) × M(T))/Rel(s)`, with
`κ : E(s) → H_Λ(s)` and `vec : M(T) → H_Λ(s)` from the two factors; `H_Λ(φ)` is induced by `E(φ) × φ`;
`sp = κ` (for `p = 0` in `T`); `jet(v) = κ(τ(v))`, where `τ(v) ∈ E(c∘s)` is the first-order point with
coordinates `v`. So `κ(i(u)) = vec(0, u)`, `κ(x) = vec(v)` for `x` trivial modulo `p` with weak
logarithm `v`, and every element is `κ(y) + vec(w)`. *Theorem*: `H_Λ` is a shell on `X_Λ`.

Route T2, by axiom. (S3): if `vec(w) = 0` then `0 = i(u) + x` and `w = −((0, u) + v)`; `x = i(−u)` is
a vector point trivial modulo `p`, whose weak logarithm is `(0, −u)`
(CrystalsAndSyntomicWindowsPartIII §4.4(g)(iii)), and weak logarithms over a test ring are unique
(CrystalsAndSyntomicWindowsPartIII §4.4(f)), so `w = 0`. (S7): the relation with `x = 0`. (S8): for
`p = 0` in `T` a point trivial modulo `p` is `0`, so `κ(y) = vec(w)` gives `y = i(u)`. (S4):
`E(s) → E(ρ∘s)` is onto (CrystalsAndSyntomicWindows §1.2(i)), as is `M(T) → M(S)`. (S5): if
`κ(y) + vec(w)` dies under `ρ`, then `E(ρ)(y) = i(ū)` and `ρ∘w = −(0, ū)` (points trivial modulo `p`
over `S` vanish); lift `ū` to `u`; `y − i(u)` maps to `0` under `ρ`, hence is trivial modulo `p`
(every map killing `p` factors through `ρ`) and has a weak logarithm `l` (`T` is a test ring, `p` a
prime and `E` arc-liftable, CrystalsAndSyntomicWindowsPartIII §§4.4(d) and 4.4(f)); so
`κ(y) + vec(w) = vec(l + (0, u) + w)`. (S12): `τ(pv)` is trivial modulo `p` with weak logarithm `ε·pv`
(CrystalsAndSyntomicWindowsPartIII §4.4(g)(ii)). (S13) is the definition; (S1), (S2), (S6) and
(S9)–(S11) are naturality. (OAI26lib, CrystallineCohomology/LiftQuot.lean: M, Log, exists_log,
neg_log, relations, Group, pair, fromE, vec, decomp, fromE_eq_vec, fromE_i, fromE_log, vec_inj;
LiftShell.lean: vmap, map, map_fromE, map_vec, red_surj, red_ker, sp, sp_eq, shell.)

**Checks.**
- `p = 0` in `T`: the only point trivial modulo `p` is `0`, so `Rel(s) = {(i(u), −(0, u))}` and
  `H_Λ(s)` is the pushout of `E(s) ← Tⁿ → M(T)` along `i` and `u ↦ (0, u)`.
- The kernel of `κ` contains every point `x` trivial modulo `p` with `p·x = 0`, when `T` is a good test
  ring: `x` has a weak logarithm `v` (`E` is arc-liftable, CrystalsAndSyntomicWindowsPartIII §§4.4(d)
  and 4.4(f)), `p·v` is one of `p·x = 0`, and so is `0`, so `p·v = 0` (additivity and uniqueness over a
  test ring), `v = 0` as `p` is regular on `T`, and `κ(x) = vec(0) = 0`.
- The points trivial modulo `p` must enter `Rel(s)`. With the vector points alone, the pushout `H°(s)`
  of `E(s) ← Tⁿ → M(T)` at a good test ring `T`, (S5) fails as soon as some `y ∈ E(s)` is trivial
  modulo `p` with `q(y) ≠ 0` (for `T = ℤ_p` and `n ≥ 1`, lift a nonzero point of `A(s)` that dies
  modulo `p` to `E(s)`, and subtract a vector point so that the lift dies modulo `p`): `κ°(y)` dies
  under the reduction `T → T/pT`, as `y` does, but `κ°(y) = vec°(w)` would force `y = i(u)` and so
  `q(y) = 0`.
- `n = 0`: `E(s) = 0`, `M(T) = 0` and `H_Λ = 0`.

**(c) The problem of an arrow.** Let `Y` be a base, `H′` a shell on `Y`, `T` a test ring and
`f : (X_Λ, s) → (Y, t)` an arrow. For `a ∈ A(s)` and `y ∈ H′(t)`, `y` *lies over* `a` if there is
`x ∈ E(s)` with `q(x) = a` such that `H′(j)(y) − sp(f̃_j(E(j)x)) ∈ vec(M_Y(S))` for every `j : T → S`
with `p = 0` in `S`. The pairs `(a, y)` form a subgroup `Γ` of `A(s) × H′(t)`; it projects onto `A(s)`
(take `x` over `a`, a reduction `ρ` of `T`, and lift `sp(f̃_ρ(E(ρ)x))` by (S4); every `j` factors
through `ρ`), and its fibre over `0` is `vec(M_Y(T))` (if `y` lies over `0` with `x = i(u)`, then
`H′(ρ)(y) ∈ vec(M_Y(S))` by (S7), so `y ∈ vec(M_Y(T))` by 1.1(d)(ii)). With the same data at every
`(D, j : T → D)`, `D` a test ring, for the arrow `j^*f`, the groups `H′(j∘t)` and `vec` of `H′`, this is
a problem in the sense of CrystalsAndSyntomicWindows §2.3(d) for `A`, the class of test rings and the
index set `Idx_Y`. By (a) it has exactly one solution `F = F_f`, `F_j : E(j∘s) → H′(j∘t)`, and
`F(i(v)) = vec(Lv)` with `L` linear. Route T2. (OAI26lib, CrystallineCohomology/LiftProblem.lean:
special, special_eq, special_i, map_special, Ok, ok_sub, ok_dom, ok_ker, ok_special, map_ok,
problem.)

**(d) Theorem (the lifted case).** `H_Λ`, with the responses constructed below, is an initial shell on
`X_Λ`. No class is assumed: universality on test rings is a field of `Λ`. Route T2, in five steps, for
`f`, `H′` as in (c).
- *Step 1 (modulo `p`, and on points trivial modulo `p`).* If `p = 0` in `T`, then `F = sp∘f̃_id`
  (this is a solution; uniqueness). If `x` is trivial modulo `p`, `F(x) ∈ vec(M_Y(T))`:
  `H′(ρ)(F x) = F_ρ(E(ρ)x) = 0` for a reduction `ρ`, and (S5).
- *Step 2 (linearity on first-order points).* `F_c(τ(v))` is killed by `H′(e₀)` and reduces under
  `ρ[ε]` to `sp` of a point, so by 1.1(d)(v) `F_c(τ(v)) = jet(λ_f(v))` for a unique
  `λ_f(v) ∈ M_Y(T)`; `λ_f` is additive, and `T`-linear by (S11) with `m_a^*(f[ε]) = f[ε]`. Moreover
  `F(i(w)) = vec(λ_f(0, w))`: by naturality `F_c(i(εw)) = vec(ε·Lw)`, while `τ(0, w) = i(εw)` gives
  `jet(λ_f(0, w))`; apply 1.1(d)(iii).
- *Step 3 (the discrepancy).* For `x` trivial modulo `p` with weak logarithm `v` there is exactly one
  `w(x) ∈ M_Y(T)` with `F(x) = vec(w(x) + λ_f(v))` (Step 1 and (S3)); `x ↦ w(x)` is additive and natural
  under maps of test rings, and `w(τ(pv)) = 0`, because `F_c(τ(pv)) = jet(p·λ_f(v)) = vec(ε·p·λ_f(v))` by
  (S12) and the weak logarithm of `τ(pv)` is `ε·pv`.
- *Step 4 (constancy).* Let `δ` be a derivation of `T` whose map `1 + εδ : T → T[ε]` agrees with `c`
  on `s(R)` and on `t(R_Y)`, with `(1 + εδ)^*f = f[ε]`. Then `δ(w(x)) = 0` coordinatewise:
  `E(1 + εδ)(x) = E(c)(x) + τ(u)` with `u` divisible by `p` for `x` trivial modulo `p`
  (CrystalsAndSyntomicWindowsPartIII §2.2(f)), so naturality, additivity and Step 3 give, for the
  arrow `f[ε]`, `w(x) + εδ(w(x)) = w(x) + 0`.
- *Step 5 (vanishing).* `w(x) = 0`. If `p = 0` in `T`, `x = 0`. Otherwise `T` is a good test ring and
  there is an arc over it: a good test ring `S` with `i₁ : T → S`, retractions `left, right : S → T` of
  `i₁`, a derivation `δ` of `S` vanishing on `i₁(T)` and an additive `ℓ : S → T` with
  `p·ℓ(δr) = right(r) − left(r)` (CrystalsAndSyntomicWindowsPartIII §4.4(c), `p` being a prime), and a
  point `y` of `E` over `S`, trivial modulo `p`, with `E(left)(y) = 0` and `E(right)(y) = p·x`
  (interpolation, CrystalsAndSyntomicWindowsPartIII §§4.4(d) and 4.4(e)). By Step 4 for `i₁^*f` (`δ`
  vanishes on `i₁(T)`), `δ(w(y)) = 0`, so `right∘w(y) = left∘w(y)`, that is `p·w(x) = w(p·x) = w(0) = 0`,
  and `p` is regular on `T`.

Conclusion: `F(x) = vec(λ_f(v))` for `x` trivial modulo `p` with weak logarithm `v`, so
`(y, m) ↦ F(y) + vec(λ_f(m))` vanishes on `Rel(s)` (on a generator it is
`vec(λ_f(0, u)) + vec(λ_f(v)) − vec(λ_f((0, u) + v))`) and defines `val : H_Λ(s) → H′(t)`; with
`lin = λ_f`, and the same at every `(D, j)`, it is a response of `H′` to `f` ((R3) by Step 1, (R4) by
Step 2). Uniqueness: for any response, `x ↦ val_j(κ(x))` is a solution of the problem of (c) (by (R1),
(R3) and, on vector points, (R2)), hence equals `F`; then `lin = λ_f` by (R4) and 1.1(d)(iii), and every
element of `H_Λ` is `κ(y) + vec(w)`. (OAI26lib, CrystallineCohomology/LiftSolution.lean: Sol, solve,
solE, solE_unique, solE_i, specialSol, solE_special, solE_faint, unique_response; LiftLinear.lean:
solE_in_sp, exists_lin, lin, solE_jet, lin_ep, solE_i_lin; LiftArc.lean: Discrepancy, exists_disc,
unique, add, map, jet, constant, vanishes, solE_log; LiftInitial.lean: respects, send, send_vec,
send_sp, send_jet, response, initial; for the cited notions Faint.lean, HasLog.lean and Arc.lean.)

**Checks.**
- `n = 0`: `H_Λ = 0`, which is initial (1.1(e), Checks).
- Step 2 at `w`: the vector point `i(εw)` is `τ(0, w)`, so `λ_f(0, w)` is both the coefficient of `ε`
  in `F_c(i(εw))` and the value `Lw` of the linear part of `F`; this pins `λ_f(0, w) = Lw`.

*Needs:* 1.1; CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c), 4.4(d),
4.4(e), 4.4(f) and 4.4(g); and the sections of CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII that the Dependencies of this layer
list for this section.

### 2.3 Retracts and the initial shell of a model

**(a) Retract data.** Let `p` be a natural number, `X` and `Y` bases and `H` an initial shell on `Y`.
Suppose that `R_X` is a test ring and that a ring map `γ : R_Y → R_X` and arrows
`ι : (X, id) → (Y, γ)` and `r : (Y, γ) → (X, id)` over `R_X` are given with `r∘ι = id`. Then
`e = L(ι∘r) ∈ M_(Idx_Y)(R_X)` is idempotent, and there are `I ∈ M_(Idx_Y × Idx_X)(R_X)` and
`J ∈ M_(Idx_X × Idx_Y)(R_X)` with `JI = 1` and `IJ = e` such that, for every `j : R_X → S` with
`p = 0` in `S`, `j(I)` and `j(J)` are the matrices of the tangent maps of `ι̃_j` and `r̃_j`. Route T1:
for a reduction `ρ` of `R_X` let `a`, `b` be those matrices at `ρ`; `ba = 1` by functoriality of lifts
and tangent maps (CrystalsAndSyntomicWindows §§2.3(a) and 2.3(e)), `ab = ρ(e)` by 1.1(e) modulo `p`;
apply 1.1(f)(ii); every `j` factors through `ρ`. A pair `(I, J)` is chosen. (OAI26lib,
CrystallineCohomology/Summand.lean: Summand, Fits, Initial.unique_val, Matrices, ir_ir,
exists_matrices, matrices.)

**Checks.**
- `X = Y`, `γ = id`, `ι = r = id`: `e = 1`, and `I = J = 1` is a valid choice.
- `JI = 1` and `IJ = e` give `tr(e) = tr(JI) = 2n_X` in `R_X`: the idempotent has the trace of the
  identity of `M_X`, whatever `n_Y` is.

**(b) The shell of a retract.** In (a), for a test ring `T` and `s : R_X → T`, let
`pr_s = (s^*(ι∘r))_*` on `H(s∘γ)`, an idempotent, and `H_X(s) = {x ∈ H(s∘γ) : pr_s(x) = x}`; for `T`
not a test ring, `H_X(s) = H(s∘γ)`. With `H_X(φ)` the restriction of `H(φ)`, `vec_X(v) = vec(s(I)v)`,
`sp_X(x) = sp(ι̃(x))` and `jet_X(v) = jet(s(I)v)`, `H_X` is a shell on `X`, and with the responses
below it is an initial shell on `X`. Route T2.
- The three maps land in `H_X`: `pr_s(vec(s(I)v)) = vec(s(eI)v)` and `eI = IJI = I`;
  `pr_s(sp(ι̃x)) = sp(ι̃(r̃(ι̃x))) = sp(ι̃x)`; jets likewise.
- (S3): (S3) of `H` and `JI = 1`. (S4): lift in `H` and apply `pr_s`. (S5): a fixed `x` killed by
  `H(ρ)` is `vec(v) = pr_s(vec v) = vec(s(IJ)v) = vec_X(s(J)v)`. (S7): for `p = 0` in `T`, `s(I)` is
  the tangent matrix of `ι̃`, which sends `(0, w)` to `(0, L_ι w)`, so
  `sp(ι̃(i(w))) = sp(i_Y(L_ι w)) = vec(s(I)(0, w))`. (S8): if `sp(ι̃x) = vec(s(I)v)` then
  `ι(q(x)) = q(ι̃x) = 0` and `q(x) = r(ι(q x)) = 0`. (S12): (S12) of `H`. (S1), (S2), (S6) and
  (S9)–(S11) restrict from `H`. (S13): `jet(s(I)v) = sp(τ_Y(s(I)v)) = sp(ι̃(τ_X v))`.
- Responses: for an arrow `f : (X, s) → (Z, u)` to a shell `H″` on a base `Z`, `val` is the restriction
  to `H_X` of the response of `H″` to `f∘s^*r : (Y, s∘γ) → (Z, u)` that the initial shell `H` carries,
  and `lin` is the `lin` of that response times `s(I)`.
- Uniqueness: `pr_s`, as a map `H(s∘γ) → H_X(s)`, is onto and, with the matrix `s(J)`, is a response of
  `H_X` to `s^*r`; a response of `H″` to `f` composed with it is a response of `H″` to `f∘s^*r`, which is
  unique because `H` is initial.

(OAI26lib, CrystallineCohomology/Summand.lean: proj, proj_proj, mI, mR, mR_mI, mI_mR, proj_mI, map_mI,
mI_special, mI_ep; SummandPoints.lean: fixed, Group, inc, ret, inc_ret, ret_inc, map, vec, jet, sp;
SummandShell.lean: shell; SummandInitial.lean: respI, respR, arrI, arrR, toI, toR, toR_surj, answer,
unique, initial.)

**Checks.**
- `X = Y`, `ι = r = id`, `I = J = 1`: `pr_s = id` and `H_X = H`.

**(c) The initial shell of a model.** A *model* `m` (AbelianDualityAndLiftingPartII §3.5(e)) consists of
a prime `p`; a ring `R`, weakly complete at `p` and dagger-finite, on which `p` is regular; a reduction
`π : R → k` onto a principal ideal domain `k`; a commutative group `A` over `Spec k` with a universal
vector extension `U` of rank `n`; a commutative group `B` over `Spec R` with a universal vector extension
`U_B`; and homomorphisms of fibres `j : (A, id_k) → (B, π)` and `r : (B, π) → (A, id_k)` with
`r∘j = id`. So `A` is a retract of `B` modulo `p`; `B` is not required to lift `A`.
`Idx_m = {1, …, n} ⊔ {1, …, n}`. Its base `X_m` is `(R, k, π, A, U)` with coordinates for `U`, which
exist (CrystalsAndSyntomicWindowsPartIII §3.3(c)) and are chosen. *Theorem.* Given the class of weak
universality (CrystalsAndSyntomicWindowsPartIII §1.1: for every natural number `p`, every ring `K`
dagger-finite at `p`, every universal vector extension over `Spec K`, every test ring `T` and every
`s : K → T`, the extension is universal at `s` for the class of test rings), `X_m` has an initial shell
`H_m`. Route T1 from (b) and 2.2(d): `(R, B, U_B)` with chosen coordinates (which exist,
CrystalsAndSyntomicWindowsPartIII §3.3(c)) is a lifting `Λ` by the class; with `γ = id_R`, the arrows
`ι = [j]` and `[r]` of 1.1(b) for the reduction `π` satisfy `[r]∘ι = [r∘j] = id`; apply (b) to the
initial shell `H_Λ` of 2.2(d). `H_m` depends on the choices made (two systems of coordinates and the
pair `(I, J)`); what follows uses only that `H_m` is an initial shell on `X_m`, and 1.5 relates any two
such at every test ring. (OAI26lib, CrystallineCohomology/Model.lean: Model; ModelInitial.lean: base,
lifting, summand, initial; WeakCompletion/WeakUniversality.lean: WeakUniversality.)

**Checks.**
- `A = Spec k` (`n = 0`): `B = Spec R` with `j = r = id` is a model, and `H_m = 0`.
- The model's base satisfies 1.1(a): `π` is a reduction, so `ker π = pR`.

*Needs:* 1.1, 2.2; CrystalsAndSyntomicWindowsPartIII §§1.1 and 3.3(c); and the sections of
CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII that the Dependencies of this layer list
for this section.

### Examples

- For `p = 0` in `T`, `H_Λ(s)` is the pushout of `E(s)` and `M(T)` along the vector points.
- For `n = 0`, `H_Λ` is `0` at every ring (2.2(b), Checks), and every initial shell on a base of rank
  `0`, `H_m` among them, is `0` at every test ring (1.5(a), against the zero shell). At a ring that is
  not a test ring the axioms of a shell and of initiality impose nothing: the zero shell given the
  group `ℤ/2` at those rings alone is still an initial shell, and 2.3(b) keeps all of `H(s∘γ)` there.
- For a model whose `j` and `r` are inverse isomorphisms (`B` lifts `A`), `ι∘r = [j∘r] = id`, so
  `e = 1`, `pr_s = id`, and `H_m(s) = H_Λ(s)` as groups, with `vec` composed with `s(I)`.

### Dependencies

2.2 uses 1.1, CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e) and 2.3(g),
CrystalsAndSyntomicWindowsPartII §1.1(c), CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f),
4.4(a), 4.4(c), 4.4(d), 4.4(e), 4.4(f) and 4.4(g), and AbelianDualityAndLiftingPartII §§1.1(a),
1.1(b), 1.2(b) and 1.2(c); 2.3 uses 1.1, 2.2,
CrystalsAndSyntomicWindows §§2.3(a), 2.3(e) and 2.3(g), CrystalsAndSyntomicWindowsPartIII §§1.1 and
3.3(c), and AbelianDualityAndLiftingPartII §§1.1(b) and 3.5(e).

## Layer 3: The crystal of an initial shell and the class of crystal theories

### 3.4 Frobenius, Verschiebung, connection, the display matrix, packages and crystal theories

In this section `p` is any natural number in (a), (c) and (g); it is a prime in (b) and (d) and, as
part of the model, in (e), (f) and (h). A *Frobenius lift* of `T` is an endomorphism `σ` with `p`
dividing `σ(x) − x^p` for every `x` (CrystalsAndSyntomicWindows §1.1(l)).

**(a) Comparison matrices.** Let `X`, `Y` be bases with initial shells `H`, `H′`, `T` a test ring,
`ρ : T → S` a reduction, `s : R_X → T` and `t : R_Y → T`. For a homomorphism of fibres
`g : (A_X, s_ρ) → (A_Y, t_ρ)` put `C(g) = L([g]) ∈ M_(Idx_Y × Idx_X)(T)`. Then `C` is additive;
`C(id) = 1` (`Y = X`, `H′ = H`, `t = s`); `C(g′∘g) = C(g′)C(g)` for a third base with an initial shell;
and `ρ(C(g))` is the matrix of the tangent map of `g̃` in the tangent bases of `E_X`, `E_Y`. Route T1:
1.1(b) and 1.1(e). (OAI26lib, CrystallineCohomology/FAction.lean: ws, cmp, cmp_eq, cmp_id, cmp_comp,
cmp_mod, cmp_red, send_nat.)

**Checks.**
- `C(p·id) = p·1`, and `ρ(p·1) = 0` is the tangent matrix of `p·id` modulo `p`.
- For an isomorphism `g`, `C(g⁻¹)C(g) = C(id) = 1`.

**(b) Frobenius and Verschiebung.** Let `H` be an initial shell on `X`, `T` a test ring, `σ` a
Frobenius lift of `T` and `s : R → T`; then `j∘σ = Frob_S∘j` for `j : T → S` with `p = 0` in `S`, so
`(σ∘s)_j = Frob_S∘s_j`. The arrows `Fr_s : (X, s) → (X, σ∘s)` and `Ver_s : (X, σ∘s) → (X, s)` have as
components the `Fr` and `V` of CrystalsAndSyntomicWindows §2.3(b) for `(A, s_j)`. Put `Φ = L(Fr_s)` and
`V = L(Ver_s)` in `M_Idx(T)`.
- (i) `(Ver_s)_*∘(Fr_s)_* = p` on `H(s)`, `(Fr_s)_*∘(Ver_s)_* = p` on `H(σ∘s)`, and `VΦ = ΦV = p`.
- (ii) `φ(Φ_(s,σ)) = Φ_(φ∘s,σ′)` for `φ : T → T′` of test rings and a Frobenius lift `σ′` of `T′` with
  `φσ = σ′φ`.
- (iii) For every `j : T → S` with `p = 0` in `S`, the first block of `j∘(Φv)` is `0`.
- (iv) For a reduction `ρ`, the first block of `ρ(V)w` is the tangent map of
  `V : (A, Frob∘s_ρ) → (A, s_ρ)` applied to `w₁`, in the tangent basis of `A`; and if `ρ∘v = (0, w)`
  then `ρ∘(Vv) = 0`.
- (v) `C(V) = V`, for the Verschiebung `(A, (σ∘s)_ρ) → (A, s_ρ)` and `C` of (a) from `σ∘s` to `s`.
- (vi) If `p` is regular on `T`, `v ↦ Φv` is injective.

Route T1. (i) An arrow `(X, s) → (X, s)` whose component at a reduction is `p·id` is `p·[id]` and acts
by `p` (1.1(b), 1.1(e)); `V∘Fr = p` and `Fr∘V = p` (CrystalsAndSyntomicWindows §2.3(b)); then (S3).
(ii) `φ^*Fr_s = Fr_(φ∘s)` and 1.1(e). (iii) 1.1(e) modulo `p`: the first block is the tangent map of
`Fr`, which is `0` (CrystalsAndSyntomicWindows §2.3(b)). (iv) 1.1(e) modulo `p`; the tangent map of
`Ṽ` sends `(0, w)` to `(0, L_V w)`, and `L_V = 0` because `Ṽ` kills vector points
(CrystalsAndSyntomicWindows §2.3(i)). (v) `Ver_s = [V]`. (vi) `VΦ = p`. (OAI26lib,
CrystallineCohomology/FAction.lean: residue, square, fro, tw_sqr, fr, versch, eval_fr, eval_versch,
fr_bc, send_vf, send_fv, φ, V, send_fr_vec, Vφ, φV, map_φ, φ_fst_zero, cmp_versch, V_fst,
V_right_zero, φ_inj.)

**Checks.**
- Modulo `p`, in (Lie, vector) blocks, (iii), (iv) and 1.1(e) give `Φ ≡ [[0, 0], [b, M]]`, with `M`
  the matrix of the linear part `L_Fr` of the lift of `Fr` (CrystalsAndSyntomicWindows §2.3(e)), and
  `V ≡ [[Tan V, 0], [a, 0]]`. `VΦ` then vanishes modulo `p` by the shapes alone, while
  `ΦV ≡ [[0, 0], [b·Tan V + M·a, 0]]`: that `ΦV ≡ 0` is the one further relation
  `b·Tan V + M·a ≡ 0` between the two starred blocks, which says that the tangent map of `F̃r∘Ṽ = p`
  vanishes modulo `p`. The shapes alone do not give it: for `n = 1`, `Tan V = b = 1` and `a = M = 0`
  satisfy them with `ΦV ≡ [[0, 0], [1, 0]]`.
- `ℤ_p` with `σ = id` is a good test ring with a Frobenius lift (`x^p ≡ x` modulo `p`); then
  `σ∘s = s` and `Fr_s`, `Ver_s` are arrows from `(X, s)` to itself whose composites act by `p`.

**(c) The connection.** Let `H` be an initial shell on `X`, `T` a good test ring, `s : R → T` and `δ` a
derivation of `T`, with its map `1 + εδ : T → T[ε]`. Maps `u, u′ : R → D` are *near* if
`j∘u = j∘u′` for every `j` with `p = 0` in its target; then `1_(u,u′) : (X, u) → (X, u′)` is the arrow
with identity components. For a derivation `δ₁` with `(1 + εδ₁)∘s` near `c∘s`, put
`diff_(δ₁)(x) = (1_((1+εδ₁)∘s, c∘s))_*(H(1 + εδ₁)(x)) − H(c)(x) ∈ H(c∘s)`; `δ₁ = pδ` always qualifies.
There is exactly one additive `θ = θ_(s,δ) : H(s) → M(T)` with `diff_(pδ)(x) = jet(p·θ(x))`; put
`∇(v) = θ(vec v)`.
- (i) `θ′(f_* x) = L(f)·θ(x)` for an arrow `f : (X, s) → (Y, t)` to an initial shell `H′`, `θ′` being
  that of `H′` at `(t, δ)`.
- (ii) For `φ : T → T′` of good test rings, a derivation `δ′` of `T′` and `a₀ ∈ T′` with
  `δ′(φa) = a₀·φ(δa)` for all `a`: `θ′(H(φ)x) = a₀·(φ∘θ(x))`.
- (iii) `∇(av) = a∇(v) + δ(a)v`, so `∇(v) = δ∘v + Gv` for a matrix `G = G_(s,δ) ∈ M_Idx(T)`, and
  `φ(G_(s,δ)) = G_(φ∘s,δ′)` when `δ′φ = φδ`.
- (iv) If `(1 + εδ)∘s` is near `c∘s` and `q ∈ Q(s)`, then `diff_δ(q) = jet(θ(q))`.
- (v) *Modulo `p`.* Let `ρ : T → S` be a reduction. If `q, q′ ∈ Q(s)` have `red_ρ(q) = red_ρ(q′)`, then
  `ρ∘θ(q) = ρ∘θ(q′)`. If `δ′` is a derivation of `S` with `ρδ = δ′ρ` that fixes the point `s_ρ` (`δ′`
  vanishes on `s_ρ(K)`), then for `q ∈ Q(s)`, `ρ∘θ(q)` is the coordinate vector, in the tangent basis
  of `E`, of the logarithmic derivative of `red_ρ(q)` along `δ′` (CrystalsAndSyntomicWindowsPartII
  §§1.1(c)–(e)), and its first block is that of `pt_ρ(q)` in the tangent basis of `A`.

Route T2. *Existence*: `diff_(pδ)(x)` is killed by `H(e₀)` and by `H(ρ[ε])` for a reduction `ρ`
(modulo `p` the map `1 + εpδ` is `c`), so it is `vec(ε·pv) = jet(pv)` by 1.1(d)(iv) and (S12); `v` is
unique since `jet` is injective and `p` is regular. (i) `diff` and jets commute with responses
(1.1(e)). (ii) Naturality of `diff` under `φ`, and (S11). (iii) By (S2) for the map of `pδ` and the
linearity of `L`, `p·∇(av) = p·(a∇(v) + δ(a)v)`, and `p` is regular. (iv) `diff_δ(q)` lies in
`Q(c∘s)` and is killed by `H(e₀)`, hence is `jet(v)` (1.1(g)(vii)); `H(m_p)` carries `diff_δ` to
`diff_(pδ)`, so `pv = p·θ(q)`, and `p` is regular. (v) First claim: `q − q′` is killed by `H(ρ)`, so it
is `vec(pv)` by (S5), (S2) and (S3), and `θ(vec(pv)) = p∇(v)`. Second: `(1 + εδ)∘s` is near `c∘s`,
`red_(ρ[ε])(diff_δ q) = E(1 + εδ′)(red_ρ q) − E(c)(red_ρ q)` by 1.1(g)(v), (vi), and it is
`τ(ρ∘θ(q))` by (iv) and 1.1(g)(vii). (OAI26lib, CrystallineCohomology/Theta.lean: Near, arrow, move,
moveQ, diff, diffQ, diff_q_isJet, diff_p_isJet, scale_diff_p, pjet, pjet_inj, theta, theta_eq,
theta_send, theta_q, theta_map_scaled, theta_map, nabla, nabla_smul, linG, G, nabla_G, theta_vec,
G_map, theta_dlog, fst_theta_dlog.)

**Checks.**
- `pδ` qualifies: for `j` with `p = 0` in its target, `j(a + pδ(a)ε) = j(a)`. `δ` itself need not: if
  `δ(s(a)) ∉ pT` for some `a ∈ R`, then modulo `p` the maps `(1 + εδ)∘s` and `c∘s` differ at `a` by
  `δ(s(a))ε`.
- `δ(p) = 0`, so (iii) gives `∇(pv) = p∇(v)`; for the constant basis vectors `e_i`, `∇(e_i) = Ge_i`, so
  `G` is the matrix of `∇` on the standard basis.

**(d) The matrix `P` and the map `d`.** Let `H` be an initial shell on `X`, `T` a good test ring, `σ` a
Frobenius lift of `T` and `s : R → T`.
- (i) For every `v ∈ M(T)` there is exactly one `u` with `Φu = Dv`, and `u = Pv` for a matrix
  `P = P_(s,σ) ∈ M_Idx(T)`; so `ΦP = D`.
- (ii) `P` is invertible.
- (iii) `V = PE`.
- (iv) `φ(P_(s,σ)) = P_(φ∘s,σ′)` for `φ : T → T′` of good test rings with `φσ = σ′φ`.
- (v) For a reduction `ρ`: `ρ(V)w = ρ(P)(w₁, 0)`, and the first block of `ρ(P)(x̄, 0)` is the tangent
  map of `V : (A, Frob∘s_ρ) → (A, s_ρ)` applied to `x̄`, in the tangent basis of `A`.
- (vi) For `q ∈ Q(s)`, `(Fr_s)_*(q) − H(σ)(q)` lies in `Q(σ∘s)`, its image under `red_ρ` is
  `−i(pc(red_ρ q))` (`pc` of CrystalsAndSyntomicWindows §2.3(h) at `s_ρ`, `ρ` a reduction), and it is
  `ins(n(q))` for exactly one `n(q) ∈ M(T)`. Put `d(q) = P·n(q)`: `d = d_(s,σ) : Q(s) → M(T)` is
  additive and `vec(Φ(d q)) = (Fr_s)_*(q) − H(σ)(q)` in `H(σ∘s)`.
- (vii) `d(ins v) = Dv − P(σ∘v)`.
- (viii) `d′(H(φ)q) = φ∘d(q)` in the situation of (iv).
- (ix) If `ρ∘d(q) = ρ(P)x` for a reduction `ρ` and `x ∈ M(S)`, then `x₂ = −pc(red_ρ q)`.
- (x) For a derivation `δ` of `T` with `δσ = pσδ`: `∇(d q) = θ(q) − V(σ∘θ(q))` and
  `∇(P(σ∘v)) = V(σ∘∇(Dv))`.
- (xi) Let `ρ` be a reduction, `δ` a derivation of `T`, `δ′` a derivation of `S` with `ρδ = δ′ρ` that
  fixes the point `Frob∘s_ρ`, `q ∈ Q(s)` and `x ∈ A(Frob∘s_ρ)` with `red_ρ(q) = ṽ(x)` (`ṽ` of
  CrystalsAndSyntomicWindows §2.3(i)). Then `ρ∘θ(q) = ρ(P)(ℓ, 0)`, `ℓ` the coordinate vector in the
  tangent basis of `A` of the logarithmic derivative of `x` along `δ′`.
- (xii) Let `σ₁` be a Frobenius lift of `T[ε]` with `σ₁(ε) = 0` and `q ∈ Q(c∘s)` with `H(e₀)(q) = 0`.
  Then `q = jet(v)` and `d_(c∘s,σ₁)(q) = εv`; so for a reduction `ρ` and a Lie index `i`, `ρ` of the
  `ε`-coefficient of `d(q)_i` is the `i`-th coordinate, in the tangent basis of `A`, of the tangent
  vector `pt_(ρ[ε])(q) ∈ A(c∘s_ρ)`.

Route T1. (i) `ρ∘(Dv) = (0, ρ∘v₂)`, so `ρ∘(V·Dv) = 0` by (b)(iv) and `V·Dv = pu`; then
`p·Φu = ΦV·Dv = p·Dv`, and `p` is regular; uniqueness and linearity by (b)(vi). (ii) By (b)(iii) the
first block of `Φv` is divisible by `p`, so `Φv = Du′ = ΦPu′` and `v = Pu′`: `P` is onto, hence
invertible (Mathlib `Matrix.mulVec_surjective_iff_isUnit`). (iii) `ΦVv = pv = DEv = ΦPEv`. (iv) (b)(ii)
and (b)(vi). (v) The matrix `E` is `diag(1, 0)` modulo `p`; (b)(iv). (vi) By 1.1(g)(v), (vi),
`red_ρ((Fr_s)_* q) = F̃r(red_ρ q)` and `red_ρ(H(σ)q) = E(Frob)(red_ρ q)`, and
`i(pc x) = E(Frob)x − F̃r(x)` (CrystalsAndSyntomicWindows §2.3(h)); so `pt_ρ` vanishes, and 1.1(g)(iii),
(iv) apply at `σ∘s`; `vec(ΦP·n) = vec(D·n) = ins(n)`. (vii)
`vec(Φ·d(ins v)) = vec(ΦDv) − vec(D(σ∘v)) = vec(Φ(Dv − P(σ∘v)))` by (S2) and (i); cancel by (S3) and
(b)(vi). (viii) The same computation with (b)(ii) and 1.1(e). (ix) `ρ(P)` is invertible, so
`x = ρ∘n(q)`; `red_ρ(ins n(q)) = i(ρ∘n(q)₂) = −i(pc(red_ρ q))`, and `i` is injective. (x) Apply
`θ_(σ∘s,δ)` to `(Fr_s)_*(vec(d q)) = (Fr_s)_*(q) − H(σ)(q)`: by (c)(i) the first two terms give
`Φ∇(d q)` and `Φθ(q)`; by (c)(ii) with `φ = σ` and `a₀ = p`, which is where `δσ = pσδ` enters, the last
gives `p·(σ∘θ(q)) = ΦV(σ∘θ(q))`; cancel `Φ`. The second identity is the first at `q = ins(v)`, by
(vii) and `θ(ins v) = ∇(Dv)`. (xi) Take `q′ ∈ Q(σ∘s)` with `pt_ρ(q′) = x` (1.1(g)(iv));
`red_ρ((Ver_s)_* q′) = Ṽ(red_ρ q′) = ṽ(x) = red_ρ(q)`, so by (c)(v), (c)(i) and (v),
`ρ∘θ(q) = ρ∘(Vθ(q′)) = ρ(P)((ρ∘θ(q′))₁, 0)`, and `(ρ∘θ(q′))₁ = ℓ` by (c)(v) at `σ∘s`. (xii) `σ₁`
factors through `e₀`, so `H(σ₁)(q) = 0` and `vec(Φ·d(q)) = (Fr)_*(q)`; applying `(Ver)_*` gives
`vec(p·d(q)) = p·q = jet(pv) = vec(ε·pv)` by 1.1(g)(vii) and (S12); `p` is regular on `T[ε]`; then
1.1(g)(vii) for `pt`.

*The display (T1, from (i)–(iii)).* Let `F_σ = (T, pT, σ, σ_div)`, where the divided Frobenius
`σ_div : pT → T` is `pa ↦ σ(a)` (well defined, `p` being regular; it is not the `σ₁` of (xii)): as `p`
is regular on `T` and lies in its Jacobson radical (`T` is weakly complete), this is a `p`-frame in the
sense of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3, Tau Ceti's
`TauCeti.DisplayFrame.ofFrobeniusLift` with frame constant `p`
(`TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`). Put `M = M(T)` and
`M₁ = D·M`. Then `M = L ⊕ T_Lie` with `L` the vector block and `T_Lie` the Lie block, and
`M₁ = L ⊕ pT_Lie`, so `(M, M₁)` is a normal pair (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII
§0.6; Tau Ceti `TauCeti.NormalPair`, `Submodule.NormalDecomposition`). The `σ`-semilinear maps
`F : M → M`, `F(x) = V(σ∘x)`, and `F₁ : M₁ → M`, `F₁(Dx) = P(σ∘x)` (well defined, `x ↦ Dx` being
injective, and `σ` fixing the matrices `D` and `E`), satisfy the laws of a display over `F_σ`, which
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 states over the Dieudonné–Witt frame and Lau
states over every frame as the laws of his windows (Lau14, Section 2.1 and Lemma 2.3, arXiv
numbering; Section 2A of the published version): `F(Dx) = PED(σ∘x) = p·F₁(Dx)`;
`F₁(pa·x) = σ_div(pa)·F(x) = σ(a)·F(x)`, because `pa·x = D(E(a·x))` and `V = PE`; and the image of
`F₁` generates `M`, `P` being invertible. As
`F(x₁, 0) + F₁(0, x₂) = P(σ∘x)`, `P` is the matrix of the normal representation `Ψ` (defined by `F₁` on
`L` and `F` on `T_Lie`) in the two blocks. Equivalently, the linear map `τ M₁ → M`, `[y]₁ ↦ F₁(y)`,
`[x] ↦ F(x)`, out of the tilde module `τ M₁` (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.8,
read over `F_σ`; Tau Ceti `TauCeti.DisplayFrame.Tilde`; well defined by the second law) has matrix
`P` in the basis of the symbols `[e]₁` of the unit vectors `e` of `L` and `[e]` of those of `T_Lie`
(`TauCeti.DisplayFrame.tildeBasis`), so it is an isomorphism. And
`Φ(F₁(y)) = σ∘y` on `M₁`, by (i), so `Φ` is the matrix of Lau's operator `V♯`, the unique linear map
with `V♯(F₁(y)) = 1 ⊗ y` (Lau14, Lemma 2.3), while `V` is the matrix of the linearisation `F♯` of `F`.
No identification with the display of a `p`-divisible group
(FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.13, over a complete Noetherian local ring with
perfect residue field) is stated; (i) below lists what a comparison with Dieudonné theory would need.
(OAI26lib, CrystallineCohomology/Display.lean: D_mem,
linP, P, φP, P_unit, V_PE, linP_apply, P_map, V_left, fst_P, theta_vtil, discrep, reduce_discrep, n,
ins_n, d, d_eq, d_spec, d_pc, d_ins, d_map, nabla_d, nabla_P, d_p, map_thin, inf_d; the docstring of
Display.lean calls `P` the display matrix and `D·M` the filtered lattice.)

**Checks.**
- `ΦP = D` and `V = PE` give `ΦV = ΦPE = DE = p`, as (b)(i) says. `P` is not `Φ⁻¹`: for `n ≥ 1` and
  `T ≠ 0`, `Φ` is not invertible over `T` (its first block vanishes modulo `p`, and `p` is not a unit of
  `T`), while `P = Φ⁻¹D` over `T[1/p]`.
- (xii) is not vacuous: if `σ` is a Frobenius lift of `T`, then `σ₁(a + bε) = σ(a)` is one of `T[ε]`
  with `σ₁(ε) = 0`; writing `σ(a) − a^p = pt`, `σ₁(a + bε) − (a + bε)^p = p(t − a^(p−1)bε)`.
- The normal decomposition: for `n = 1`, `M₁ = D·M = pT × T`; with the blocks swapped one gets
  `E·M = T × pT`, which is not `M₁`.
- `p = 2`: `F_σ` has frame constant exactly `2` (`σ(2a) = 2σ(a) = 2·σ_div(2a)`), so it is a `2`-frame,
  unlike the Dieudonné–Witt frame `D_R` over `R = ℤ_2`, whose constant `2 − [4]` has ghost components
  `2 − 4^(2ⁿ)`, that is `−2, −14, −254, …`, and differs from `2` (the constant of `D_R` is `2` exactly
  when `4R = 0`, as for `R = ℤ/4` or `𝔽_2`: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3,
  Checks); for instance `T = ℤ_2`, `σ = id`.

**(e) Packages.** Let `m` be a model (2.3(c)). A *package* `c` of `m` consists of coordinates for `U`
(CrystalsAndSyntomicWindows §2.3(g)) and: for every ring `T` and `s : R → T`, an abelian group `Q(s)`
and an additive `ins : M(T) → Q(s)`; for `φ : T → T′`, an additive `Q(φ) : Q(s) → Q(φ∘s)`; for
`ρ : T → S` and `r : k → S` with `ρ∘s = r∘π`, an additive `red : Q(s) → E(r)`, with
`pt = q∘red : Q(s) → A(r)`; for every derivation `δ` of `T`, a matrix `G_(s,δ) ∈ M_Idx(T)` and an
additive `θ_(s,δ) : Q(s) → M(T)`, with `∇(x) = δ∘x + Gx`; for every endomorphism `σ` of `T`, a matrix
`P_(s,σ) ∈ M_Idx(T)` and an additive `d_(s,σ) : Q(s) → M(T)`, with `V = P·E`; subject to these laws.
- *Local laws*, for a good test ring `T`: (L1) `ins` is injective; (L2) `Q(id) = id`; for every
  Frobenius lift `σ` of `T`, (L3) `P` is invertible and (L4) `d(ins x) = Dx − P(σ∘x)`; for every
  derivation `δ` of `T`, (L5) `θ(ins x) = ∇(Dx)`; for a Frobenius lift `σ` and a derivation `δ` with
  `δ(σa) = p·σ(δa)` for all `a`, (L6) `∇(d y) = θ(y) − V(σ∘θ(y))` and (L7)
  `∇(P(σ∘x)) = V(σ∘∇(Dx))`.
- *Reduction laws*, for a good test ring `T`, a reduction `ρ : T → S` and `ρ∘s = r∘π`: (D1)
  `red(ins x) = i(ρ∘x₂)`; (D2) `red` is onto; (D3) `M(T) → Q(s) → A(r)` (`ins`, then `pt`) is exact at
  `Q(s)`; (D4) `pt` is onto. With (L1), `0 → M(T) → Q(s) → A(r) → 0` is exact.
- *Naturality laws*, for good test rings `T`, `T′` and `φ : T → T′`: `Q(φ)(ins x) = ins(φ∘x)`;
  `φ(P_(s,σ)) = P_(φ∘s,σ′)` and `d′(Q(φ)y) = φ∘d(y)` for Frobenius lifts with `φσ = σ′φ`;
  `φ(G_(s,δ)) = G_(φ∘s,δ′)` and `θ′(Q(φ)y) = φ∘θ(y)` for derivations with `φδ = δ′φ`;
  `red′(Q(φ)y) = E(ψ)(red y)` for `ψ : S → S′` with `ψ∘r = r′` and `ψ∘ρ = ρ′∘φ`; and
  `Q(ψ)(Q(φ)y) = Q(ψ∘φ)(y)` for `ψ : T′ → T″` with `T″` a good test ring.
- *Laws modulo `p`*, for a good test ring `T`, a reduction `ρ : T → S`, `ρ∘s = r∘π`,
  `r′ = Frob_S∘r` and a Frobenius lift `σ` of `T`: (M1) for `x ∈ Tan_(r′) A` with coordinate vector
  `x̄`, the first block of `ρ(P)(x̄, 0)` is the coordinate vector of `Tan(V)(x)`,
  `V : (A, r′) → (A, r)`; (M2) if `ρ∘d(q) = ρ(P)x` for `q ∈ Q(s)` and `x ∈ M(S)`, then
  `x₂ = −pc(red q)`; (M3) for derivations `δ` of `T` and `δ′` of `S` with `δ(σa) = p·σ(δa)`,
  `ρδ = δ′ρ` and `δ′` fixing the point `r′`, and for `q ∈ Q(s)` and `x ∈ A(r′)` with
  `red(q) = ṽ(x)`: `ρ∘θ(q) = ρ(P)(ℓ, 0)`, `ℓ` the coordinate vector of the logarithmic derivative of
  `x` along `δ′`.
- *First-order law* (N), for a good test ring `T`, a reduction `ρ : T → S` with `ρ∘s = r∘π`, a
  Frobenius lift `σ₁` of `T[ε]` with `σ₁(ε) = 0`, `q ∈ Q(c∘s)` with `Q(e₀)(q) = 0` and `i ≤ n`: `ρ` of the
  `ε`-coefficient of the `i`-th Lie coordinate of `d_(c∘s,σ₁)(q)` is the `i`-th coordinate of the
  tangent vector of `pt(q) ∈ A(c∘r)` (the point minus the lift of its reduction under `ε ↦ 0`,
  CrystalsAndSyntomicWindows §2.3(a)), `pt` taken for `ρ[ε]`.

*The three-term complex.* For `T` good, `σ` a Frobenius lift and `δσ = pσδ`, the maps
`M(T) → M(T) ⊕ M(T) → M(T)`, `x ↦ (Dx − P(σ∘x), ∇(Dx))` and `(y, z) ↦ ∇(y) − z + PE(σ∘z)`, compose to
`0` by (L7); `(d, θ) : Q(s) → M(T) ⊕ M(T)` lands in the kernel of the second map by (L6) and restricts
along `ins` to the first by (L4) and (L5); so, for a reduction `ρ : T → S` and `ρ∘s = r∘π`, by (D3) and
(D4) it induces a map from `A(r)` to the middle cohomology. The left copy of `M(T)` is the coordinate
module of `ins`, which enters the crystal's coordinates through `D`. Status: definitions; the complex
T1. (OAI26lib, CrystallineCohomology/Point.lean: GoodTest, QCData, point, nabla, V, LocalLaw, RedLaw,
MapLaw, Law, and the complex in its docstring; Package.lean: ModLaw, Package.)

**Checks.**
- The composite at `x`: `∇(Dx − P(σ∘x)) − ∇(Dx) + PE(σ∘∇(Dx)) = −∇(P(σ∘x)) + V(σ∘∇(Dx)) = 0` by (L7).
- The induced map is well defined: two `q` with `pt(q) = a` differ by `ins(x)` (D3), whose image
  under `(d, θ)` is the image of `x` under the first map.
- `n = 0`: `M(T) = 0`; at a good test ring, where (L1), (D3) and (D4) apply, `Q(s)` is `A(r)`, a
  point, and the complex is `0 → 0 → 0`. At other rings no law applies, and `Q(s)` may be any group.

**(f) The package of an initial shell.** Let `m` be a model and `H` an initial shell on `X_m`. The
following is a package `c_H` of `m`: the coordinates of `X_m`; `Q(s)` of 1.1(g) for every `T`; for a
good test ring `T`, `ins` and `red_ρ` of 1.1(g) (`p = 0` in `S`, because `r : k → S` and `p = 0` in
`k`) and `G`, `θ` of (c); for good test rings `T`, `T′`, `Q(φ) = H(φ)`; for a good test ring `T` and a
Frobenius lift `σ`, `P` and `d` of (d); in every other case the map or the matrix is `0`. Route T1 from
(c), (d) and 1.1(g): (L1), (L2), (D1)–(D4) and the first, sixth and seventh naturality laws are
1.1(g)(ii)–(v) with (S1); (L3), (L4), (L6), (L7), (M1), (M2), (M3) and (N) are (d)(ii), (vii), (x),
(v), (ix), (xi) and (xii), the matrix `V = P·E` of the package being the `V` of (b) by (d)(iii) ((d)(xi)
holds without `δσ = pσδ`); (L5) is the definition of `∇`; the other naturality laws are (c)(ii),
(c)(iii), (d)(iv) and (d)(viii). Because of the zeros the laws say nothing outside good test rings and
Frobenius lifts; because coordinates and the pair `(I, J)` of 2.3 are chosen, a model has a package,
not a distinguished one, and 3.6 relates, at every test ring, any two packages so obtained from
initial shells on one base `X_m`; at a ring that is not a test ring, `Q(s) = H(s)` depends on the
initial shell. (OAI26lib,
CrystallineCohomology/TheoryProof.lean: total, yes, qc, qc_ins, qc_map, qc_red, qc_point, qc_G,
qc_nabla, qc_theta, qc_P, qc_d, qc_V, localLaw, redLaw, mapLaw, modLaw, package.)

**(g) Headline: the class of crystal theories.** A *point* of a model `m` on a ring map `ρ : T → S` is
a pair `x = (s_x : R → T, r_x : k → S)` with `ρ∘s_x = r_x∘π`. A *family of packages* `C` gives a
package `C_m` of every model `m` (all `p`, `R`, `k`, `π`, `A`, `U` at once, the rings in one universe).
For a natural number `p` and `ρ : T → S`, a *comparison* of `C` at `ρ` gives, for all models `m`, `m′`
for `p` and points `x` of `m`, `y` of `m′` on `ρ`, an additive map `c_(x,y)` from the homomorphisms of
fibres `(A, r_x) → (A′, r_y)` to `M_(Idx_m′ × Idx_m)(T)` such that:
- (C1) `c_(x,x)(id) = 1`;
- (C2) `c_(x,z)(g∘f) = c_(y,z)(g)·c_(x,y)(f)` for points `x`, `y`, `z` of three models;
- (C3) for `v` in the tangent module of `E` at `r_x`, with coordinate vector `v̄`, `ρ(c_(x,y)(f))·v̄` is
  the coordinate vector of `Tan(f̃)(v)`, `f̃` the lift of CrystalsAndSyntomicWindows §2.3(e) and the
  tangent bases of `E`, `E′` those of `C_m`, `C_m′`;
- (C4) for `p` prime, points `x`, `y` of one model `m`, a Frobenius lift `σ` of `T` with
  `σ∘s_x = s_y`, `p = 0` in `S` and `Frob_S∘r_x = r_y`: `c_(y,x)(V) = P·E`, the matrix `V` of `C_m` at
  `(s_x, σ)`, for the Verschiebung `V : (A, r_y) → (A, r_x)` of CrystalsAndSyntomicWindows §2.3(b).

A *crystal theory* consists of a family of packages `C` and, for every natural number `p`, every good
test ring `T` and every reduction `ρ : T → S`, a comparison of `C` at `ρ`. The class of crystal
theories has exactly these two fields; it is data, not a proposition. Definition. (OAI26lib,
CrystallineCohomology/Theory.lean: Model.Pt, FamilyData, Comparison, Theory.)

**Checks.**
- (C1) and (C2) make `c(f)` invertible for an isomorphism `f`, with inverse `c(f⁻¹)`.
- (C4) has the direction of 3.4(b): `V` goes from the Frobenius twist `r_y = Frob∘r_x` to `r_x`, as
  `Ver_s` goes from `(X, σ∘s)` to `(X, s)` with `s_y = σ∘s_x`; the source of `V` being `(A, r_y)`,
  `c_(x,y)(V)` is defined only when `r_y = r_x`, so whenever `r_y ≠ r_x` the type of `V` pins the
  direction. For `T = ℤ_p`, `S = 𝔽_p` and `σ = id`, `s_y = s_x` and `r_y = Frob∘r_x = r_x`, so `y = x`
  and both readings are `c_(x,x)(V)`.
- For `p` not a prime there is no model (2.3(c)), and a comparison at `p` is the empty family.

**(h) Theorem (the construction).** Given the class of weak universality, there is a crystal theory:
`C_m = c_(H_m)` for the initial shell `H_m` of 2.3(c), and `c_(x,y)(f) = C(f)` of (a) for `H_m`, `H_m′`
at `s_x`, `s_y` and `ρ`. Route T1 from (a)–(f) and 2.3(c), given the class of weak universality: (f);
(C1)–(C3) are (a), the tangent bases being those of `X_m`, `X_m′`; (C4) is (b)(v) with (d)(iii). The
class of weak universality is proved in the collection's Lean development by a term without hypotheses
(CrystalsAndSyntomicWindowsPartIII §1.1), and the formal library's assembly file defines one crystal
theory by applying this construction to that term; this definition is closed. The later parts take a
crystal theory, or a package of a model, as given, and that assembly gives this one. (OAI26lib,
CrystallineCohomology/TheoryProof.lean: Model.Pt.I, family, comparison and the instance of Theory;
Assembly/BirchSwinnertonDyer.lean: WeakUniversality.functionBSD, Crystal.Theory.functionBSD.)

**Checks.**
- (C1) for the construction: `C(id) = L([id]) = L(id) = 1`.

**(i) Comparison and known results.** AbelianSchemesAndArithmeticModuli §A4.6 defines, for an abelian
scheme `A₀` over `S₀` and a divided-power thickening `S₀ → S` in which `p` and the divided powers are
locally nilpotent, a locally free module `D(A₀)_S` of rank `2g`, identified with `H¹_dR` of every lift
and independent of the lift; AbelianSchemesAndArithmeticModuli §A4.7 is Grothendieck–Messing for
abelian schemes; AbelianSchemesAndArithmeticModuli §A4.CR.7.2 is the contravariant crystalline
Dieudonné crystal of a Barsotti–Tate group, with `F`, `V` and `FV = VF = p` in characteristic `p`.
These are counterparts, not homes, of the statements here, which live on weakly complete rings with
`p` regular, for every prime, without divided powers, as values of an initial object; no crystalline
site occurs. No statement of this roadmap compares `M(T)` with `Φ`, `V`, `∇` to those objects. What
would identify them:
- (1) a common domain, the quotients `T/pⁿ → T/p` of a good test ring with divided powers on `(p)`,
  where AbelianSchemesAndArithmeticModuli §A4.6 applies when these are locally nilpotent and
  AbelianSchemesAndArithmeticModuli §A4.CR.7.2 on base-compatible thickenings (by a Check of
  AbelianSchemesAndArithmeticModuli §A4.6, the canonical divided powers of `(2)` in `ℤ/4` are not
  locally nilpotent);
- (2) variance: by (C3) `M(T)` modulo `p` is the tangent space of `E`, and by
  AbelianSchemesAndArithmeticModuli §A4.2 `Lie E(A)` is the dual of `H¹_dR`, so, `E` being identified
  with that `E(A)`, `M(T)` would be the dual of `D`;
- (3) the independence of the lift, against (C1) and (C2) for two models of one `A`, a model being a
  retract and not a lift;
- (4) `Φ` and `V`, induced covariantly by the Frobenius and Verschiebung of `A`, against the transposes
  of the `F` and `V` of AbelianSchemesAndArithmeticModuli §A4.CR.7.2;
- (5) the vector block, the kernel of `Tan E → Tan A`, against the annihilator of the Hodge subbundle
  `ω_A` of the sequence of AbelianSchemesAndArithmeticModuli §A4.2;
- (6) `∇` against the base-change isomorphisms of the crystal along the two maps `c, 1 + εδ : T → T[ε]`.

The universal vector extension is set against AbelianSchemesAndArithmeticModuli §A4.2 in
CrystalsAndSyntomicWindows §2.3(e). The manuscript OAI26TCD has no counterpart of the crystal or of its
class. One contact: its Section 13.3.1 (Definition 13.10, p. 68, and (13.2), (13.4), p. 69) takes `V`
to be the substitution `t ↦ t^p` on `p`-typical curves of a formal group and `F = pV⁻¹`, with
`FV = VF = p`, on a rational Dieudonné module; the modules here are integral, live on weakly complete
lifts and come from the universal vector extension.

*Needs:* 1.1, 2.3; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.8 and 0.11;
AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and A4.CR.7.2 (for the comparison of (i) only); Mathlib
`Matrix.mulVec_surjective_iff_isUnit`, `Derivation`, `DualNumber`; Tau Ceti
`TauCeti.DeltaRing.IsFrobeniusLift`, `TauCeti.DisplayFrame.ofFrobeniusLift`,
`TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`, `TauCeti.NormalPair`,
`Submodule.NormalDecomposition`, `TauCeti.DisplayFrame.Tilde`, `TauCeti.DisplayFrame.tildeBasis`;
CrystalsAndSyntomicWindowsPartIII §1.1; and the sections of CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII that the Dependencies of this layer
list for this section.

### 3.6 Transport of the crystal between initial shells on one base

Let `p` be a prime, `H` and `H′` initial shells on one base `X`, and `u_s`, `U = U_s` as in 1.5; let
`T` be a good test ring, `s : R → T`, `σ` a Frobenius lift and `δ` a derivation of `T`; primes denote
the data of 3.4 for `H′`. Prove:
- (a) `θ′∘u_s = U·θ` on `H(s)`; so `∇′(Uv) = U∇(v)` and `G′ = (UG − δ(U))U⁻¹`;
- (b) `Φ′ = σ(U)·Φ·U⁻¹` and `V′ = U·V·σ(U)⁻¹`;
- (c) `P′ = U·P·W`, where `W` is the unique matrix with `D·W = σ(U)⁻¹·D`; writing `σ(U)⁻¹ = 1 + pN`,
  `W = 1 + END`, which has entries in `T`;
- (d) `d′∘u_s = U·d` on `Q(s)`, and `u_s∘ins = ins′∘(D⁻¹UD)`, where `D⁻¹UD = 1 + EN′D` for
  `U = 1 + pN′` has entries in `T`;
- (e) for initial shells `H̄`, `H̄′` on a base `Y` with their maps `Ū`, and `C`, `C′` of 3.4(a) taken from
  `H` to `H̄` and from `H′` to `H̄′`: `C′(g) = Ū_t·C(g)·U_s⁻¹`.

So at every test ring the data of the package `c_H` of a model (3.4(f)) are determined by the base
`X_m` up to this transport and the bijections `u_s` of 1.5(a), whatever initial shell on `X_m` is used,
and in particular whatever coordinates of `U_B` and pair `(I, J)` produced it in 2.3. At a ring that is
not a test ring, `Q(s) = H(s)` is not constrained by the base, and 1.5 gives no map there (Checks
below).

Route, written here. (a) `u` is natural and commutes with the identity arrows of 3.4(c) (1.5(a), (c)),
and carries `jet(v)` to `jet′(Uv)`, so `diff′_(pδ)(u x) = u(diff_(pδ)(x)) = jet′(U·pθ(x))`, and
`θ′(u x) = Uθ(x)` by the uniqueness in 3.4(c); for vectors `∇′(Uv) = θ′(u(vec v)) = U∇(v)`, and
expanding `∇ = δ + G` with `δ(Uv) = δ(U)v + Uδ(v)` gives `G′U = UG − δ(U)`. (b) The arrows
`1_(σ∘s)∘Fr_s` and `Fr_s∘1_s` are equal, so 1.5(c) gives `Φ′U_s = U_(σ∘s)Φ`, and
`U_(σ∘s) = σ(U_s)` by 1.5(b); likewise `V′U_(σ∘s) = U_s V`. (c) `σ(U) ≡ 1` modulo `p` (1.5(b)), so
`σ(U)⁻¹ = 1 + pN` and `D(1 + END) = D + pND = (1 + pN)D`; then `Φ′(UPW) = σ(U)ΦPW = σ(U)DW = D`, and
`P′` is the unique matrix with `Φ′P′ = D` (3.4(d)(i)). (d) Apply `u_(σ∘s)` to
`vec(Φ d q) = (Fr_s)_*(q) − H(σ)(q)`: by (b) and 1.5(a) this gives
`vec′(Φ′U·d(q)) = vec′(σ(U)Φ·d(q)) = (Fr_s)′_*(u q) − H′(σ)(u q) = vec′(Φ′d′(u q))`, and `Φ′` is
injective (3.4(b)(vi)); for `ins`, `u(vec(Dv)) = vec′(UDv) = vec′(D·D⁻¹UDv)`. (e) 1.5(c) with
`f = [g]`.

**Checks.**
- Compatibility: `V′Φ′ = UVσ(U)⁻¹σ(U)ΦU⁻¹ = p`; `Φ′P′ = D`; and
  `P′E = UPWE = UPEσ(U)⁻¹ = V′`, since `WE = E + ENDE = E(1 + pN) = Eσ(U)⁻¹`.
- The swapped formula fails. For the rescaled shell of 1.5 on a base of rank `n ≥ 1` with `R = GW`,
  at the good test ring `GW` and `s = id` (CrystalsAndSyntomicWindows §1.1(c); in this Check `T` is
  the coordinate of `GW`, and `σ(T) = T^p`), with
  `N₀ = −T(1 + pT)⁻¹·1`, `U = (1 + pT)·1` and `σ(U) = (1 + pT^p)·1`; the variant `Φ″ = UΦσ(U)⁻¹` would
  give the `2n × 2n` scalar matrix `V′Φ″ = p·((1 + pT)/(1 + pT^p))²`, which is not `p`. For `n = 0` all
  these matrices are empty and the two formulas agree.
- The sign of `G′`: for `U = u·1`, `G′ = G − u⁻¹δ(u)·1`; at a constant basis vector,
  `∇′(ue_i) = δ(u)e_i + uG′e_i = uGe_i = U∇(e_i)`, while `G + u⁻¹δ(u)·1` would leave `2δ(u)e_i` over.
  For `u = 1 + pT` and `δ = T d/dT` on `GW` (`T` its coordinate), `u⁻¹δ(u) = pT(1 + pT)⁻¹`.
- Nothing is transported outside test rings. On the base `X_m` of the model of rank `0` of the Check of
  2.3(c) (`A = Spec k`, `B = Spec R`), take `H = H_m`, which is `0` at every ring, and `H′` the zero
  shell given the group `ℤ/2` at the rings that are not test rings, an initial shell (Examples of
  Layer 2). The ring `R[1/p]` is nonzero (`p` is regular on `R ≠ 0`) and not weakly complete
  (`1 − p·(1/p) = 0` is not a unit), so at `s : R → R[1/p]` the packages `c_H` and `c_H′` have
  `Q(s) = 0` and `Q′(s) = ℤ/2`, of orders `1` and `2`, and no `u_s` is defined; at every test ring both
  are `0`.

*Needs:* 1.5, 3.4; 2.3 (for the last Check only); and, for the Checks only, the section of
CrystalsAndSyntomicWindows that the Dependencies of this layer list for this section.

### 3.7 Functoriality of the display

Let `p` be a prime, `X`, `Y` bases with initial shells `H`, `H′`, `T` a good test ring with a Frobenius
lift `σ`, `ρ : T → S` a reduction, `s : R_X → T` and `t : R_Y → T`. Write `Δ_X(s, σ)` for the display
`(M_X(T), D·M_X(T), F, F₁)` of 3.4(d) over `F_σ`, and `Δ_Y(t, σ)` likewise. A *morphism of displays*
is a `T`-linear map carrying the first submodule into the second and commuting with `F` and with `F₁`,
as for the displays of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11, read over `F_σ`.
Prove:
- (a) for a homomorphism of fibres `g : (A_X, s_ρ) → (A_Y, t_ρ)`, the matrix `C = C(g)` of 3.4(a)
  carries `D·M_X(T)` into `D·M_Y(T)`, that is, `D⁻¹CD` has entries in `T`;
  `Φ_Y·C = σ(C)·Φ_X`; `C·V_X = V_Y·σ(C)`; and `C·P_X = P_Y·σ(D⁻¹CD)`. So `C(g)` is a morphism of
  displays `Δ_X(s, σ) → Δ_Y(t, σ)`, and with 3.4(a), `g ↦ C(g)` is an additive functor from
  homomorphisms of fibres over `ρ` to displays over `F_σ`;
- (b) for a map `φ : T → T′` of good test rings and a Frobenius lift `σ′` of `T′` with `φσ = σ′φ`, a
  strict map of frames `F_σ → F_σ′` (Tau Ceti `TauCeti.DisplayFrame.Hom.ofFrobeniusLift`), the base
  change of `Δ_X(s, σ)` along it (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.12, its
  displays read over `F_σ` as above) is `Δ_X(φ∘s, σ′)`: base change along a strict frame homomorphism
  applies `φ` to the matrix of the normal representation (Lau14, Section 2.1, arXiv numbering), and
  `φ(V_(s,σ)) = V_(φ∘s,σ′)` and `φ(P_(s,σ)) = P_(φ∘s,σ′)`; and
  `φ(C(g)) = C(g′)` for the base change `g′` of `g` along the map `S → T′/pT′` induced by `φ`.

Route, written here. Frobenius and Verschiebung are natural for homomorphisms of fibres
(CrystalsAndSyntomicWindows §2.3(b): `Fr∘g = g^(p)∘Fr` and `V∘g^(p) = g∘V`), so `Fr_t∘[g] = σ^*[g]∘Fr_s`
and `Ver_t∘σ^*[g] = [g]∘Ver_s` as arrows; apply `L` (1.1(e)), with `L(σ^*[g]) = σ(C)`. Modulo `p`, `C`
has the shape `[[∗, 0], [∗, ∗]]` in (Lie, vector) blocks (1.1(e)), so `D⁻¹CD` is integral. Then
`Φ_Y·P_Y·σ(D⁻¹CD) = D·σ(D⁻¹CD) = σ(C)·D = σ(C)·Φ_X·P_X = Φ_Y·C·P_X`, and `Φ_Y` is injective
(3.4(b)(vi)); `C·V_X = V_Y·σ(C)` is `F`-compatibility, and `C·P_X = P_Y·σ(D⁻¹CD)` is
`F₁`-compatibility on `M₁ = D·M`. (b) The base-changed pair is `(M(T′), D·M(T′))` (`φ` entrywise,
with the extended filtration), and the base change transports `Ψ` through the isomorphism of
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.9 from `T′ ⊗ τ(M₁)` to its tilde module, which
sends `1 ⊗ [e]₁` and `1 ⊗ [e]` to the symbols of the unit vectors of `M(T′)`; so the base-changed
`Ψ` has matrix `φ(P_(s,σ))`; then 3.4(b)(ii), 3.4(d)(iv) with `V = PE`, and `φ(L([g])) = L(φ^*[g])`
with `φ^*[g] = [g′]` (1.1(b), 1.1(e)).

**Checks.**
- For `n = 1` and `C = [[a, b], [c, d]]`, `D⁻¹CD = [[a, b/p], [pc, d]]`: integral exactly when `p`
  divides the (Lie, vector) entry `b`, which 1.1(e) guarantees.
- `Φ = C(Fr)` for `Fr : (A, s_ρ) → (A, Frob∘s_ρ)` from `s` to `σ∘s`: it carries all of `M` into
  `D·M`, its first block vanishing modulo `p` (3.4(b)(iii)).
- `g = p·id` gives `C = p·1`, a morphism of displays; `g = id` gives `C = 1`.

*Needs:* 1.1, 3.4; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.9, 0.11 and 0.12; Tau Ceti
`TauCeti.DisplayFrame.Hom.ofFrobeniusLift`; and the section of CrystalsAndSyntomicWindows that the
Dependencies of this layer list for this section.

### Examples

- `T = ℤ_p` with `σ = id`: the frame `(ℤ_p, pℤ_p, id, pa ↦ a)` and, for every initial shell, a display
  on `(M(ℤ_p), D·M(ℤ_p))` with `F = V` (as `σ = id`), `F₁(Dx) = Px` and normal representation `P`, and
  `VΦ = p`. `P` itself is not the map `F₁`: for `n = 1`, `p = 3` and `P = [[0, 1], [1, 0]]`,
  `F₁(3, 1) = P(1, 1) = (1, 1)`, while `P(3, 1) = (1, 3)`.
- For `n = 0` every package has `Q(s) = 0` at every good test ring `T`, since `M(T)` and `A(r)` are `0`
  ((L1), (D3), (D4)); its matrices there are empty and the three-term complex is `0 → 0 → 0`. The laws
  say nothing at other rings: a package may give `Q(s) = ℤ/2` for `s` into a field of characteristic
  `p`, which is not a good test ring (`p` is not regular on it).
- The rescaled shell of 1.5 over `GW`, with `T` the coordinate of `GW` and `U = (1 + pT)·1`,
  transporting `Φ` to `(1 + pT^p)Φ(1 + pT)⁻¹`.

### Dependencies

3.4 uses 1.1 and, for (h), 2.3; CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e),
2.3(g), 2.3(h) and 2.3(i); CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d) and 1.1(e);
CrystalsAndSyntomicWindowsPartIII §1.1; AbelianDualityAndLiftingPartII §§1.1(b) and 3.5(e);
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.8 and 0.11; and, for the comparison
of (i) only, AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and A4.CR.7.2.

3.6 uses 1.5 and 3.4, and 2.3 for its last Check; its Checks use CrystalsAndSyntomicWindows §1.1(c).

3.7 uses 1.1, 3.4, CrystalsAndSyntomicWindows §2.3(b) and
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.9, 0.11 and 0.12.

## Downstream consumers

- CrystalsAndSyntomicWindowsPartV uses 3.4(g) (the class, with (C1)–(C4)) and the naturality
  laws of 3.4(e) (degrees of isogenies and Frobenius traces on the crystal); it uses the class and its
  comparisons, not the construction.
- CrystalsAndSyntomicWindowsPartVI uses 3.4(d) (the `p`-frame of a Frobenius lift) and 3.4(e)
  (packages: `Q`, `ins`, `pt`, `red`, `d`, `θ` and their laws), for Selmer complexes and the syntomic
  window comparison.
- CrystalsAndSyntomicWindowsPartVII uses 3.4(e) (the package of a model, its tangent basis and
  the first-order law (N)), for the deep tails.
- FunctionFieldLeadingTermsPartIII uses 3.4(g) and 3.4(h) (the crystal of a model, one of the
  classes its input over the torus takes), and FunctionFieldLeadingTermsPartIV uses 3.4(g) and
  3.4(h) through the formal library's closed crystal theory.

## Scope and ownership

This roadmap owns bases, arrows, shells, responses, initial shells and the group `Q` of a shell (1.1),
with the lifting of invertible matrices and of splittings of idempotents along a surjection whose kernel
lies in the Jacobson radical (1.1(f)), and the uniqueness of initial shells on one base, at test rings,
up to a canonical isomorphism (1.5); the initial shell of a lifting (2.2), of a retract and of a model
(2.3); and the crystal of an initial shell: comparison matrices, the Frobenius and Verschiebung
matrices, the connection, the display matrix with the display over the frame of a Frobenius lift,
packages, the class of crystal theories and its construction from weak universality (3.4), the transport
of the crystal between initial shells on one base (3.6) and the functoriality of its display (3.7).

Cited and not restated:

- Frobenius lifts and the matrices `D`, `E`; dual numbers of test rings; lifting of points along
  reductions; tangent maps; `Fr` and `V` on fibres with their naturality; the universal lifting problem;
  lifts of homomorphisms of fibres to universal vector extensions; tangent bases and coordinates; the
  maps `pc` and `ṽ`: CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 1.2(i), 2.3(a), 2.3(b), 2.3(d),
  2.3(e), 2.3(g), 2.3(h) and 2.3(i).
- Edge maps, derivations fixing a point and logarithmic derivatives; dual numbers of a reduction:
  CrystalsAndSyntomicWindowsPartII §§1.1(c)–(e) and 1.2.
- Good test rings, weak universality, tiny points and points trivial modulo `a`, the coordinates of the
  logarithmic derivative, coordinates of a model, the weak logarithm, arcs, arc-liftable groups and
  interpolation: CrystalsAndSyntomicWindowsPartIII §§1.1, 2.2(b), 2.2(c), 2.2(f), 3.3(c), 4.4(a) and
  4.4(c)–(g).
- Weakly complete, test and dagger-finite rings; reductions; homomorphisms of fibres over two bases;
  vector extensions, universality and universal vector extensions; models:
  AbelianDualityAndLiftingPartII §§1.1(a)–(c), 1.2(b), 1.2(c) and 3.5(e). That `1 − pa` is a unit in
  a weakly complete ring is derived above, in 1.1(f), from the definition of weak completeness.
- Frames, `p`-frames and strict maps; normal pairs; the tilde module and its base change along strict
  maps; the laws of a display and its base change:
  FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.8, 0.9, 0.11 and 0.12, and Tau Ceti's
  `TauCeti.DisplayFrame.ofFrobeniusLift`, `TauCeti.DisplayFrame.Hom.ofFrobeniusLift`,
  `TauCeti.NormalPair` and `TauCeti.DisplayFrame.Tilde`.
- Already in the libraries, and cited at the sections that use them: a surjection whose kernel lies in
  the Jacobson radical is a local homomorphism, and a local homomorphism applied entrywise reflects the
  invertibility of square matrices, which together give 1.1(f)(i); the determinant criterion for
  invertible matrices, the reduction map on determinants, and the invertibility of `1 + r·B` for `r` in
  the Jacobson radical, which is the case of a reduction (1.1(f)(i), the alternative route); surjective
  matrices are invertible (3.4(d)(ii)); the `p`-frame of a Frobenius lift (3.4(d)).

Comparisons only, used by no route: the degree-one divided-power realization, Grothendieck–Messing and
the crystalline Dieudonné crystal of AbelianSchemesAndArithmeticModuli §§A4.6, A4.7 and A4.CR.7.2,
with the universal vector extension of AbelianSchemesAndArithmeticModuli §A4.2 (3.4(i)); the rational
Dieudonné modules of the manuscript's Section 13.3.1 (3.4(i)).

Not in this part: degrees of isogenies and Frobenius traces on the crystal, probes, Selmer complexes
and the syntomic window comparison, and deep tails at the two ends, which the later parts named under
Downstream consumers above state.

## Exact supplier contracts

### From Mathlib

- `RingHom.isLocalHom_iff_ker_le_jacobson` (Mathlib/RingTheory/Jacobson/Ideal.lean: a surjective map of
  commutative rings is a local homomorphism exactly when its kernel lies in the Jacobson radical).
- `RingHom.map_det` (Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean: a ring map commutes with
  determinants); `Ring.mem_jacobson_iff` (Mathlib/RingTheory/Jacobson/Ideal.lean: `x` lies in the
  Jacobson radical exactly when `1 + xy` is a unit for every `y`) and
  `Ideal.isUnit_of_sub_one_mem_jacobson` (same file: `r` is a unit when `r − 1` lies in the Jacobson
  radical); `Matrix.isUnit_iff_isUnit_det` and
  `Matrix.mulVec_surjective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean: a square
  matrix over a commutative ring is invertible exactly when its determinant is a unit, exactly when
  `v ↦ Av` is onto).
- `DualNumber`, `Derivation`.

### From Tau Ceti

- `Matrix.isUnit_map_iff` (LinearAlgebra/Matrix/Nonsingular/Inverse.lean): a local homomorphism of
  commutative rings applied entrywise preserves and reflects the invertibility of square matrices
  (1.1(f)(i)).
- `Matrix.isUnit_det_one_add_smul` (LinearAlgebra/Matrix/Determinant/Basic.lean): for `r` in the
  Jacobson radical of a commutative ring and a square matrix `B`, `det(1 + r·B)` is a unit (1.1(f)(i),
  for a reduction).
- `TauCeti.DeltaRing.IsFrobeniusLift` (RingTheory/DeltaRing/Basic.lean): `p` divides `σ(x) − x^p` for
  every `x`.
- `TauCeti.DisplayFrame.ofFrobeniusLift` and `TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`
  (RingTheory/DisplayFrame/FrobeniusLift.lean): for a ring `S` on which `p` is regular and lies in the
  Jacobson radical, and a Frobenius lift `φ`, the frame `(S, pS, φ, φ₁)` with `φ₁(pa) = φ(a)`, a
  `p`-frame; `TauCeti.DisplayFrame.Hom.ofFrobeniusLift`: a ring map intertwining two such Frobenius
  lifts is a strict map of these frames.
- `TauCeti.NormalPair` and `Submodule.NormalDecomposition` (RingTheory/DisplayFrame/NormalPair.lean):
  a module with a submodule `M₁` admitting a decomposition `M = L ⊕ T`, `M₁ = L ⊕ I·T` with finite
  free summands.
- `TauCeti.DisplayFrame.Tilde` and `TauCeti.DisplayFrame.tildeBasis`
  (RingTheory/DisplayFrame/Tilde.lean): for a frame `(S, I, φ, φ₁)` and a submodule `M₁` of an
  `S`-module `M` in the universe of `S`, the tilde module `τ M₁`, generated by `φ`-semilinear symbols
  `[x]₁` for `x ∈ M₁` and `[y]` for `y ∈ M` with `[a·y]₁ = φ₁(a)·[y]` for `a ∈ I`; for a normal
  decomposition `M = L ⊕ T` with finite bases `(lᵢ)` of `L` and `(tₖ)` of `T`, the basis `[lᵢ]₁`,
  `[tₖ]`.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

- §1.1(l): Frobenius lifts at a natural number `p`; `π(σx) = π(x)^p` for a reduction `π`; `D` and `E`
  with `DE = ED = p`, fixed by ring maps, `x ↦ Dx` injective when `p` is regular.
- §1.2(a): for every natural number `p`, the dual numbers of a test ring are a test ring. §1.2(i): for
  `R` weakly complete and `φ : R → S` onto with kernel in the radical of `pR`, `E(s) → E(φ∘s)` and
  `A(s) → A(φ∘s)` are onto for a universal vector extension of an abelian scheme.
- §2.3(a): tangent maps of homomorphisms of fibres, additive and functorial. §2.3(b): `Fr` and `V` on
  fibres of a smooth commutative group in characteristic `p`, `V∘Fr = p`, `Fr∘V = p`, tangent map of
  `Fr` zero, both natural: `Fr∘f = f^(p)∘Fr` and `V∘f^(p) = f∘V`. §2.3(d): the universal lifting
  problem, with exactly one solution, linear on vectors, when `U` is universal for the class used.
  §2.3(e): the lift `f̃` with `q′∘f̃ = f∘q` and `f̃(i(v)) = i′(L_f v)`, additive, functorial and
  compatible with base change. §2.3(g): the tangent sequence, tangent bases and coordinates, the
  coordinates of `i(εv)` being `(0, v)` and the first block that of the image in `Tan A`. §2.3(h): `pc`
  with `i(pc x) = E(Frob)(x) − F̃r(x)`. §2.3(i): `ṽ`, with `ṽ(q x) = Ṽ(x)` and `Ṽ` killing vector
  points.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartII

- §1.1(c): the edge map `x ↦ x + εDx` of a derivation `D`. §1.1(d): a derivation fixes a point. §1.1(e):
  the logarithmic derivative `G(edge_D)(x) − G(edge_0)(x) ∈ Tan_s G` of a point along a derivation
  fixing its base point, additive and natural. §1.2, its paragraph on dual numbers: `p` divides
  `a + bε` exactly when it divides `a` and `b`, and `r[ε]` is a reduction when `r` is.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII

- Its conventions: good test rings (weakly complete with `p` regular).
- §1.1: the class of weak universality: for every natural number `p`, every `K` dagger-finite at `p`,
  every universal vector extension over `Spec K`, every test ring `T` and every `s : K → T`, the
  extension is universal at `s` for the class of test rings.
- §2.2(b): jets and tiny points `tiny_a(v)` for `a² = 0`, additive in `v` and natural. §2.2(c): points
  trivial modulo `a` form the congruence subgroup at `aT`; a point trivial modulo `0` is `0`; for
  `a² = 0` they are the tiny points. §2.2(f): for a derivation `δ` with `δ∘s = 0` and `x` trivial
  modulo a natural number `d`, `d` divides the coordinates of `G(1 + εδ)(x) − G(c)(x)`.
- §3.3(c): for a model, `U` and `U_B` have coordinates.
- §4.4(a): weak logarithms. §4.4(c): for `p` prime, every good test ring has an arc. §4.4(d): the total
  space of a universal vector extension is arc-liftable. §4.4(e): interpolation along an arc. §4.4(f):
  for `p` prime, an arc-liftable group and a test ring, a point trivial modulo `p` has a weak logarithm;
  for every `p`, `0` is one of `0`, weak logarithms add and are natural, and over a test ring they are
  unique. §4.4(g): values on tiny points, on jets (`ε·pv` for `τ(pv)`) and on vector points (`(0, v)`
  for `i(v)` when `p` divides `v`).

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

- §1.1(a): weak completeness (`p`-adic separatedness, and a sum for every sequence of linear growth),
  test rings and dagger-finite rings at a natural number `p`; every ring in which `p = 0` is a test ring.
  This roadmap uses that the sequence `(aⁿ)` has linear growth, so that in a weakly complete ring
  `1 − pa` is a unit for every `a` and `p` lies in the Jacobson radical (1.1(f)). §1.1(b):
  reductions (onto, kernel `pR`). §1.1(c): homomorphisms of fibres over two bases, with sums, composites
  and base change.
- §1.2(b): vector extensions with coordinates of rank `n`. §1.2(c): normalised cocycles, splittings,
  universality at `s` for a class of rings, and universal vector extensions (`A` an abelian scheme of
  relative dimension `n`, `E` smooth, universal at every `s` for all rings).
- §3.5(e): models of `(A, U)` over a reduction `π : R → k` at a prime `p`: `R` weakly complete,
  dagger-finite, with `p` regular; `k` a principal ideal domain; `B` over `Spec R` with a universal
  vector extension; homomorphisms of fibres `j`, `r` with `r∘j = id` (written `i`, `r` there).

### From TauCetiRoadmap.FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII

- §0.3: frames `(S, I, φ, φ₁)` with `I + pS` in the Jacobson radical, the frame constant `θ` with
  `φ(a) = θφ₁(a)`, `p`-frames (`θ = p`) and strict maps.
- §0.6: normal pairs `(M, M₁)` with `M = L ⊕ T`, `M₁ = L ⊕ IT`, finite free summands.
- §0.8: the tilde module `τ(M, M₁)` of a normal pair over a frame, functorial in the pair, which is
  `φ*L ⊕ φ*T` in normal coordinates (3.4(d)).
- §0.9: for a strict frame map and a normal pair, the canonical isomorphism from the base change of
  the tilde module to the tilde module of the base-changed pair, natural and compatible with
  composites (3.7(b)).
- §0.11: displays over the Dieudonné–Witt frame, with semilinear `Φ`, `Φ₁` satisfying
  `Φ₁(ax) = φ₁(a)Φ(x)`, `Φ = θΦ₁` on `M₁` and `Φ₁(M₁)` generating `M`, and the equivalent normal
  representation `Ψ`; this roadmap reads these laws over the frame of a Frobenius lift.
- §0.12: the base change of a display along a strict frame map, transporting `Ψ` through the
  isomorphism of §0.9, functorial on morphisms of displays; read, as §0.11, over the frame of a
  Frobenius lift (3.7(b)).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

- §§A4.2, A4.6, A4.7 and A4.CR.7.2: the universal vector extension `E(A)` of an abelian scheme, with
  `Lie E(A)` dual to `H¹_dR` and the Hodge sequence `0 → ω_A → H¹_dR → Lie(A^∨) → 0`; the degree-one
  divided-power realization; Grothendieck–Messing for abelian schemes; and the contravariant
  crystalline Dieudonné crystal of a Barsotti–Tate group. Used only by the comparison of 3.4(i), by no
  route.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  github.com/openai/math, folder lean/OAI, commit 25d68c0 (Lean 4 with Mathlib, Apache License 2.0),
  2026. Machine-written and not refereed; read as text for definitions and routes.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December
  19, 2026 edition, same repository and commit. Not peer reviewed.
- [Lau14] E. Lau, *Relations between Dieudonné displays and crystalline Dieudonné theory*, Algebra
  Number Theory 8 (2014), 2201–2262; arXiv:1006.2720v4, whose Section 2.1 is Section 2A of the
  published version.
