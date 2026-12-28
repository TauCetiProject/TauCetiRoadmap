# Roadmap: crystals and syntomic windows, part VI: frames and Selmer complexes over the punctured line, probes and Euler lifts, the local syntomic resolution and the syntomic window comparison

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group `Ш` and
the rank and leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over
global function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One
of those inputs, that the formula follows once one primary part of `Ш` is finite, has a formal proof
whose step at the characteristic rests on the syntomic window comparison stated here;
FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV apply it on the torus over the
prime field, and through them FunctionFieldLeadingTerms reaches
DivisorClassesOnSurfacesOverFiniteFields. This sixth part of CrystalsAndSyntomicWindows builds Selmer
complexes of a commutative group over `Spec 𝔽_p[T, T⁻¹]` with local conditions at the ends `0` and
`∞`, a local syntomic theory on lifts with a Frobenius lift and a derivation, and the comparison.

Throughout, `p` is a prime, `A` and `B` are commutative groups over `Spec 𝔽_p[T, T⁻¹]` forming a dual
pair, `U` is a universal vector extension of `A` with a model `m` over the weak completion `GW` of
`ℤ[T, T⁻¹]` at `p` and index set `I = I_Lie ⊔ I_vec`, and `c` is a package of `m` with display
matrices `P` and `V`. The headline theorems:

- *The syntomic window comparison.* There is `C` (one may take `a + 2b + 2` when the entries of `P`
  and `V` have supports `a` and `b`) such that for all `n > 0`, all `j ≥ C·n` and every condition `d`
  on `A` at the two ends satisfying the tail hypothesis at depth `j`, the cohomology of the fibre of
  `pⁿ` on the geometric Selmer complex of `d`, with its Frobenius, is that of the complex of a square
  on `Slot(j)` and `Slot(⌊j/2⌋)`, shifted by one, with the inverse Witt Frobenius. Here `Slot(j)` is
  the group of functions `I × (−j, j) → W(𝔽̄_p)/pⁿ`, and the square's top and bottom maps are
  `x ↦ Dx − P·σ(x)` and `x ↦ x − V·σ(x)` read on window coefficients (`D` diagonal, `p` on `I_Lie`
  and `1` on `I_vec`).
- *The local syntomic resolution.* For an Euler lift over a strictly henselian ring `S`, given the
  Cartier, Artin–Schreier and restricted Verschiebung statements of the earlier parts,
  `0 → A(S) → Q̄ → M̄ ⊕ M̄ → M̄ → 0` is exact, where `Q̄` is the lift torsor modulo `pⁿ` and
  `M̄ = (T/pⁿ)^I` for the ring `T` of the lift; the maps are a lift followed by `pⁿ`, the crystalline
  operators `(d, θ)`, and the connection minus Verschiebung.
- *The window.* For `j > 0` the Selmer complex of the module coefficients modulo `pⁿ` with tails of
  order `j` has cohomology only in degree `1`, identified with `Slot(j)` by exactly one isomorphism
  compatible with the connecting map from the two ends.
- *Frames.* A frame (an arithmetic complex mapping to a geometric one whose Frobenius fixes the image)
  is good, that is, its map to its Weil complex is a quasi-isomorphism on the fibres of
  multiplication by every `n > 0`, exactly when each such `n` acts invertibly on the cohomology of
  the fibre of that map; any two good members of a short exact sequence of frames make the third
  good; and good frames carry a cup product of degree `2` commuting with connecting maps without
  sign.

It rests on CrystalsAndSyntomicWindows (rings of the punctured line, Laurent windows, the
Artin–Schreier sequence), CrystalsAndSyntomicWindowsPartII (unit `p`-bases, adic lifts, the Cartier
sequence, restricted Verschiebung), CrystalsAndSyntomicWindowsPartIV (packages),
DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the étale sheaf of a commutative group) and
SchemeAndStackFoundations (Godement cochains on the small étale site). Its consumers are
CrystalsAndSyntomicWindowsPartVII, the FunctionFieldLeadingTerms parts and AbelianDualityOnTori.

## How to read the build

Layer 0 below is homological algebra in an abelian category: mapping fibres with their sign, frames,
goodness and its criterion, the cup product, and the two lemmas the comparison ends with. Layer 1
builds frames and Selmer complexes of a commutative group over the punctured line from Godement
cochains on Mathlib's small étale site (1.1). Layer 2 is the local theory: probes and Euler lifts with
their étale and strictly local existence (2.2), the lift torsor modulo `pⁿ` with its square (2.3) and
the local syntomic resolution (2.4). Layer 3 globalises: presheaves on affine étale charts,
coefficient systems and dossiers (3.5), the window of the module coefficients and the point
coefficients (3.6), and tails, spans and the comparison with its constant (3.7).

## Conventions

- **Rings, schemes and universes.** Rings are commutative with `1`. A *strictly henselian* ring is a
  strictly henselian local ring, Tau Ceti's `TauCeti.IsStrictlyHenselianLocalRing` (henselian, with
  separably closed residue field). Rings and schemes lie in one universe; Godement cochains on the
  small étale site are products over geometric points and lie one universe higher
  (SchemeAndStackFoundations, its section on Godement cochains on the small étale site), and so do the
  complexes of 1.1(e)–(i) and of Layer 3 and the sheaf that 3.5(a) builds from a presheaf on charts,
  whose sections are families over geometric points; wherever that sheaf or its sections are compared
  with a sheaf or a group in the universe of `X` (3.5(a)(ii), 3.5(b), 3.6(c) and the Checks of 3.5),
  the latter is first lifted to the universe above. The formal library OAI26lib works in universe `0`;
  where a section says that the collection's Lean development proves a statement, the universe-`0`
  case is meant, it follows from the general statement by specialisation, and this roadmap says of it
  only that Lean accepts a proof, by the repository's own account; nothing was built for it.
- **The prime and the rings of the punctured line.** `p` is a prime. `G = 𝔽_p[T, T⁻¹]`; the ends are
  `v ∈ {0, ∞}`, with `Lᵥ = 𝔽_p((T))` and `ιᵥ : G → Lᵥ` sending `T` to `T` at `0` and to `T⁻¹` at `∞`
  (NeronModelsAndHeights §1.1(a)). `k` is the algebraic closure of `𝔽_p`, `a` its arithmetic
  Frobenius and `φ = a⁻¹`; `Gᵍ = k[T, T⁻¹]` and `Lᵍᵥ = ℓ`, the subfield of `k((T))` of series
  returning under `a` (fixed by some power of `a`, that is, with all coefficients in one finite
  subfield of `k`);
  `c` denotes the base-change maps `G → Gᵍ` and `Lᵥ → Lᵍᵥ`, and `φ∘c = c` (CrystalsAndSyntomicWindows
  §1.1(a)). `GW` is the weak completion of `ℤ[T, T⁻¹]` at `p` with reduction `rGW : GW → G` and
  Frobenius lift `σGW : T ↦ T^p` (CrystalsAndSyntomicWindows §1.1(c)); `G_c` is the `p`-adic
  completion of `W[T, T⁻¹]` and `L_c` the ring of periodic elements of the `p`-adic completion of
  `W((T))`, with `ιᵥ : G_c → L_c`, `σ`, `δ`, `a` and `φ` (CrystalsAndSyntomicWindows §1.1(h), (i));
  `c` also denotes the map `GW → G_c` induced by `ℤ → W` (CrystalsAndSyntomicWindows §1.1(h)), as
  in `ιᵥ(c(P_ik))` of 3.6(b)(v).
  `W = W(k)`, `Wₙ = W/pⁿ`, `a_W` is the Witt Frobenius, `φ_W = a_W⁻¹`, and `z : ℤ_p → Wₙ` the
  canonical map (CrystalsAndSyntomicWindows §1.1(f)). `R/pⁿ` is written `R_n`.
- **Groups and their étale sheaves.** A commutative group over a scheme, its points `A(s)` over an
  `R`-point `s` and homomorphisms are those of AbelianDualityAndLifting §1.1(a); by Yoneda such a group
  is a commutative group scheme. For a morphism `s : X → S` the étale sheaf `A_s` on Mathlib's small
  étale site of `X`, its global sections (the `S`-morphisms `X → A`), its stalks (the points over the
  strict localisations) and its pull-back maps are DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  §1.2(a)–(c). Every sheaf and every cohomology group of this roadmap is on Mathlib's small étale site
  (`AlgebraicGeometry.Scheme.smallEtaleTopology`); `RΓ(X, F)` denotes the Godement complex of global
  sections `Γ(X, G^(•+1)(F))` of the section on Godement cochains on the small étale site of
  SchemeAndStackFoundations Layer 2, strictly functorial along morphisms of schemes. That section
  (*Godement cochains on the small étale site*) and the section *Étale direct images along integral
  morphisms: exactness, geometric lifts and stalks* are the two sections that RankGapsOnThickCrosses
  adds at the end of SchemeAndStackFoundations Layer 2. This roadmap cites both by their titles, as
  SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) and
  SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms).
- **Two theorems the formal library takes as hypotheses.** *Integral base change*: base change and
  stalk formulas for direct images along integral and finite morphisms, SchemeAndStackFoundations
  §2.11 (`finite_pushforward_exact`) and SchemeAndStackFoundations Layer 2 (its section on étale direct
  images along integral morphisms, `finite_pushforward_stalk`). *(QC)*: for every affine
  scheme `X` and `i > 0`, `Hⁱ(X_ét, O_X) = 0`, which is SchemeAndStackFoundations §2.10
  (`quasiCoherent_topology_comparison`) together with Tau Ceti's
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (SchemeAndStackFoundations
  §2.6). The formal library assumes both as class arguments; here they are theorems of their homes,
  every statement is written without them, and a route that uses one says so.
- **Statuses.** A route marked T1 is complete from Mathlib, the pinned Tau Ceti, the cited sections
  and earlier sections, every identity and inequality it uses written out. A route marked T2 states the
  result exactly and outlines the formal library's route step by step, its side conditions being the
  library's.
- **The family's suppliers.** CrystalsAndSyntomicWindows and its Parts II and IV,
  AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights are cited by the
  section ids of their own READMEs: a family citation `§N(x)` of such a part is the section with minor
  id `N`, with its clause letter (CrystalsAndSyntomicWindows §§1.1, 2.3, 3.4;
  CrystalsAndSyntomicWindowsPartII §§1.1, 1.2, 2.4, 3.5, with the named paragraphs *Lifting* and
  *Laurent examples* of §1.2 and its Addition 3; CrystalsAndSyntomicWindowsPartIV §§2.3, 3.4;
  AbelianDualityAndLifting §§1.1, 3.5; AbelianDualityAndLiftingPartII §§1.1, 1.2, 3.5;
  NeronModelsAndHeights §1.1). The *Needs:* lines name these roadmaps without ids, and the
  `### Dependencies` of each layer list, section by section and clause by clause, the ids used. A
  *good test ring* is a ring weakly complete at `p` (AbelianDualityAndLiftingPartII §1.1(a)) in which
  `p` is regular, the notion of the conventions of CrystalsAndSyntomicWindowsPartIII. A *reduction*
  `ρ : T → S` is a surjective ring map with kernel `pT`.
- **The fibre and its sign.** The fibre of a map of complexes `f : X → Y` is Mathlib's mapping cocone
  (0.8(a)); read in the relative coordinates of Tau Ceti's
  `CochainComplex.mappingCocone.relativeCoordinates`, it has degree-`i` term `Xⁱ ⊕ Y^(i−1)` and
  differential `d(x, y) = (dx, f x − dy)`, and its connecting map `δ : H^(i−1)(Y) → Hⁱ(fibre f)`
  sends the class of a cycle `y` to the class of `(0, −y)`. This sign is used everywhere and is pinned
  by the first Check of 0.8. For `n ∈ ℕ`, `X ⫽ n` is the fibre of `n·id_X` and a map `u` induces
  `u ⫽ n`.
- **Numbering.** A short citation `§N(x)` of this part, in the form the family's texts use, is the
  section with minor id `N`, clause letters and numerals kept: 1.1 (`§1`), 2.2, 2.3, 2.4 (`§§2–4`)
  and 3.5, 3.6, 3.7 (`§§5–7`), so that `§1(j)` is 1.1(j) and `§7(e)` is 3.7(e). The section 0.8 and
  the clauses 1.1(k), 2.2(h) and 3.7(g) are general forms beside the statements they generalise,
  which follow from them.
- **Names.** "Probe" here is the ring-theoretic probe of 2.2(a), not the affine cover of
  CrystalsAndSyntomicWindowsPartIII §1.1(a); "window" is the isomorphism of 3.6(b)(iii), built on the
  window projection of CrystalsAndSyntomicWindows §1.1(k); "tail" is the subgroup of Laurent series
  of order at least `j` of CrystalsAndSyntomicWindows §1.1(k), and the tail hypothesis is the predicate
  of 3.7(a); "frame" is the frame of 0.8 and 1.1.
- **Local letters.** A letter introduced in a section, a clause or a lemma keeps that meaning there,
  over the one fixed above: `k` is also the target of the coordinate base `π : R → k` of 2.2 and an
  index of Laurent coefficients in 3.6; `F`, `G`, `H` are also objects of a lemma (2.4(d)), frames
  (0.8) and, for `G`, a component of a package; `T` is also the ring of a probe or a lift and a complex
  (0.8(f)); `c` is also a package; `d` is also a differential and the operator `d` of a package; `a`
  is also a bound for supports (3.7); `B` is also a complex (0.8(f)), a group of window coefficients
  (3.6(d)) and an ind-étale algebra (2.2(h)).
- **Locators.** Paths in OAI26lib locators are relative to the folder
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` of the repository, at the commit the references give,
  except those that begin with `NumberTheory/`, which are relative to `lean/OAI`; declaration names
  follow the path.
- **Acceptance test.** The Lean file states against the pinned libraries the headlines they can
  carry: the commutation of the cup product with connecting maps (`Frame.cup_comp_δ`), the criterion
  of goodness by the fibre of `hs` (`Frame.good_iff`), the two-out-of-three property
  (`Frame.good_two_out_of_three`), the point-frame criterion (`pointFrame_good_iff`) and the two
  lemmas on fibres that end the comparison (`fibre_matches_of_shortExact`, `fibre_matches_shift`), all
  in an abelian category on Mathlib's cochain complexes, with the definitions they need (`fibreδ`,
  `Frame`, `Frame.weil`, `Frame.hs`, `Frame.Good`, `Frame.Hom`, `Frame.cupMod`, `Frame.cup`,
  `pointFrame`, `Matches`); and Euler lifts over ind-étale algebras (`EulerLift.exists_indEtale`),
  with the definitions `IsUnitPBasis`, `IsReduction`, `IsCoordBase` and `EulerLift`. Passing to `pⁿ`
  (2.4(d)), squares (2.3(b)) and WinCmp (3.6(d)) are not headlines and stay in this README. Three
  headlines are not stated there. The local resolution (2.4(e)) and the comparison (3.7) speak of
  commutative groups over a base given by their points, universal vector extensions, models and
  packages; the pins have commutative group objects over a base, abelian schemes and weak
  completions, but not universal vector extensions in cocycle form, models or packages. The window
  (3.6(b)) speaks of the total complex of the dossier `mFile(m, n, j)`, which needs the Godement
  cochains on the small étale site (SchemeAndStackFoundations, its section on Godement cochains on the
  small étale site), which neither pinned library has, and the sheaf on étale charts of a coefficient
  system (3.5), a construction rather than a simple definition.

## Layer 0: Mapping fibres and frames in an abelian category

The homological algebra of frames uses only mapping fibres, long exact sequences, the five lemma and
diagram chases, so it is stated once for cochain complexes in an abelian category `𝒜` (Mathlib's
`CochainComplex 𝒜 ℤ`). The corresponding statements of 1.1 are its case `𝒜` = abelian groups.

### 0.8 Frames in an abelian category

Let `𝒜` be an abelian category; for `n ∈ ℕ`, `n·id_X` is the `n`-fold sum of the identity.

**(a) Fibres.** The fibre of a map `f : X → Y` is Mathlib's mapping cocone,
`fibre f = CochainComplex.mappingCocone f`, the mapping cone shifted by `−1`, with the projection
`π = CochainComplex.mappingCocone.fst f : fibre f → X` and the inclusion `ι : Y[−1] → fibre f`. The
libraries give its form and its sign:
- for complexes of modules over a ring, its degree-`i` term is `Xⁱ ⊕ Y^(i−1)` with differential
  `d(x, y) = (dx, f x − dy)`, `π(x, y) = x` and `ι(y) = (0, y)`, in the coordinates of Tau Ceti's
  `CochainComplex.mappingCocone.relativeCoordinates` (Mathlib's first coordinate and the negative of
  its second); Tau Ceti's `CochainComplex.mappingCocone.prodModel` is this model with literal
  products, isomorphic to the cocone (`CochainComplex.mappingCocone.prodModelIsoMappingCocone`);
- the connecting map `δ : H^(i−1)(Y) → Hⁱ(fibre f)` of the triangle of the cocone (`fibreδ`) sends
  the class of a cycle `y` to the class of `(0, −y)`, that is, `δ = −Hⁱ(ι)` (Tau Ceti
  `CochainComplex.mappingCocone.liftCycles_homologyπ_shiftMap_triangle_mor₃` and
  `CochainComplex.mappingCocone.relativeCoordinates_inr_v`), and with `H(f)` and `H(π)` it gives the
  exact sequence `⋯ → H^(i−1)(X) → H^(i−1)(Y) → Hⁱ(fibre f) → Hⁱ(X) → Hⁱ(Y) → ⋯`, the homology
  sequence of the degreewise split sequence `0 → Y[−1] → fibre f → X → 0`;
- a commutative square `g∘a = b∘f` (with `g : X′ → Y′`, `a : X → X′`, `b : Y → Y′`) gives the map of
  fibres `(x, y) ↦ (a x, b y)`, Tau Ceti's `CochainComplex.mappingCocone.mapOfHomotopy` of the
  square, the shift by `−1` of Mathlib's `CochainComplex.mappingCone.map`
  (`CochainComplex.mappingCocone.mapOfHomotopy_ofEq`), which commutes with the projections
  (`CochainComplex.mappingCocone.mapOfHomotopy_fst`) and is functorial
  (`CochainComplex.mappingCocone.mapOfHomotopy_comp`).

Prove:
- the maps of fibres of commutative squares commute with `ι` and with `δ`;
- for a short exact sequence `f′ → f → f″` of maps (two degreewise short exact sequences, of sources
  and of targets, with `f′`, `f`, `f″` between them), the fibres form a degreewise short exact
  sequence whose connecting map `∂` satisfies `∂∘δ = −δ∘∂_Y`, where `∂_Y` is the connecting map of the
  sequence of targets;
- for `u : X → Y` and `n ∈ ℕ`, `fibre(u ⫽ n)` and `(fibre u) ⫽ n` are isomorphic, by
  `(x, x′, y, y′) ↦ (x, y, x′, −y′)` in the model `(X ⫽ n)ⁱ = Xⁱ ⊕ X^(i−1)`.

**(b) Frames.** A *frame* (`Frame`) is complexes `ar` and `geo` with maps `Φ : geo → geo` and
`res : ar → geo` such that `Φ∘res = res`. Its Weil complex is `W = fibre(id − Φ)` (`Frame.weil`),
and `hs : ar → W` is `(res, 0)` (`Frame.hs`), a map of complexes because `(id − Φ)∘res = 0`. The
frame is *good* (`Frame.Good`) if `hs ⫽ n` is a quasi-isomorphism for every `n > 0`. For a good
frame, `n > 0` and `i`, the operation cupMod `Hⁱ(ar) → H^(i+2)(ar ⫽ n)` (`Frame.cupMod`) is
`Hⁱ(res)`, then `δ` of the fibre `W`, then `δ` of the fibre of `n·id_W`, then the inverse of the
isomorphism `H^(i+2)(hs ⫽ n)`; cup `= H^(i+2)(π)∘cupMod` (`Frame.cup`). Maps of frames (`Frame.Hom`)
are pairs of maps on `ar` and `geo` commuting with `res` and `Φ`; a sequence of frames is short exact
if it is short exact on `ar` and on `geo`, in the abelian category of complexes, that is, degreewise.
Prove: cupMod and cup are natural for maps of good frames, and for a short exact sequence of frames
`F → G → K` with `F` and `K` good (so `G` is good, by (d)), every `n > 0` and `x ∈ Hⁱ(K.ar)`,
`∂(cup x) = cup(∂ x)` in `H^(i+3)(F.ar)`, with no sign, where `∂` is the connecting map of the
sequence of arithmetic complexes (`Frame.cup_comp_δ`).

**(c) Goodness is unique divisibility.** Prove: a frame is good if and only if `n·id` is an
automorphism of `Hⁱ(fibre hs)` for every `i` and every `n > 0` (`Frame.good_iff`); for `𝒜` the abelian
groups, if and only if every `Hⁱ(fibre hs)` is uniquely divisible, that is, a `ℚ`-vector space.

**(d) Two out of three.** Prove: in a short exact sequence of frames `F → G → K`, if two of `F`, `G`,
`K` are good, so is the third (`Frame.good_two_out_of_three`).

**(e) The point frame.** For objects `A`, `B`, a map `r : A → B` and an endomorphism `φ` of `B` with
`φ∘r = r`, the point frame (`pointFrame`) has `ar = A`, `geo = B` in degree `0`, `Φ = φ` and
`res = r`. Prove: it is good if and only if `n·id` is an automorphism of `ker r`, of
`ker(id − φ)/im r` (the cohomology of `A → B → B` with maps `r` and `id − φ` at `B`) and of
`coker(id − φ)` for every `n > 0` (`pointFrame_good_iff`); in particular it is good when `r` is a
monomorphism with image `ker(id − φ)` and `n·id` is an automorphism of `coker(id − φ)` for every
`n > 0`.

**(f) Two lemmas on fibres.** Say that endomorphisms `f` of `X` and `g` of `Y` *match* (`Matches`) if
there is an isomorphism `e : X → Y` with `e∘f = g∘e`.
- (i) Let `A → Q → Z` (maps `i`, `j`) and `T → Q → P` (maps `k`, `l`) be degreewise short exact
  sequences of complexes, `κ = l∘i : A → P`, and `a, t, q, z, b` endomorphisms of `A, T, Q, Z, P`
  commuting with `i, j, k, l`. Then in every degree the map induced by `(a, b)` on `H(fibre κ)` matches
  the map induced by `(t, z)` on `H(fibre(j∘k))` (`fibre_matches_of_shortExact`).
- (ii) Let `α : T → Z` and a degreewise short exact sequence `Z → M → B` (maps `β`, `γ`) carry
  compatible endomorphisms; let `T`, `M`, `B` have cohomology in degree `1` only; let `N` be a complex
  with `Nⁱ = 0` for `i ∉ {0, 1, 2}` and an endomorphism `ν`, with isomorphisms `H¹(T) ≅ N⁰`,
  `H¹(M) ≅ N¹`, `H¹(B) ≅ N²` compatible with the endomorphisms and carrying `H¹(β)∘H¹(α)` and
  `H¹(γ)` to the differentials of `N`. Then for every `i` the map induced on `Hⁱ(fibre α)` matches
  `H^(i−1)(ν)` (`fibre_matches_shift`).

Routes (T1). (a) The model is a complex because `f d x − (f d x − d d y) = 0`; in Mathlib's own
coordinates the middle component of the differential is `−f`, and changing the sign of the
`Y`-summand gives the relative coordinates. The long exact sequence is Mathlib's homology sequence
of the split sequence (`CategoryTheory.ShortComplex.ShortExact.δ`,
`CategoryTheory.ShortComplex.ShortExact.homology_exact₁`,
`CategoryTheory.ShortComplex.ShortExact.homology_exact₂`,
`CategoryTheory.ShortComplex.ShortExact.homology_exact₃`); its connecting map
`Hⁱ(X) → H^(i+1)(Y[−1]) = Hⁱ(Y)` is `H(f)` (a lift of a cycle `x` is `(x, 0)`, and
`d(x, 0) = (0, f x)`), and the sequence above is that sequence read from `H^(i−1)(Y)`. In relative
coordinates the map of fibres of a square is `(x, y) ↦ (a x, b y)` (for complexes of modules, Tau
Ceti `CochainComplex.mappingCocone.relativeCoordinates_mapOfHomotopy` with the zero homotopy), so it
commutes with `ι`, hence with `δ = −H(ι)`. The anticommutation: if `b` lifts a cycle `c` and `db` is
the image of `e`, then `(0, −b)` lifts `(0, −c)` and `d(0, −b) = (0, db)`, so `∂(δ c)` is the class
of `(0, e)`, which is `−δ(∂ c)`. The last isomorphism is checked on components:
`d(x, x′, y, y′) = (dx, nx − dx′, ux − dy, ux′ − ny + dy′)` and
`d(x, y, x′, y″) = (dx, ux − dy, nx − dx′, ny − ux′ + dy″)` agree under `y″ = −y′`. (b) Naturality
from the two laws of a map of frames and the naturality of `δ`; the connecting map `∂` of a short
exact sequence commutes with `H(res)`, `H(hs ⫽ n)` and `H(π)` and anticommutes with each `δ` of a
fibre, and cupMod contains two such `δ`, so the signs cancel. (c) `hs ⫽ n` is a quasi-isomorphism
iff its fibre is acyclic (long exact sequence of (a); for the cone, Tau Ceti
`CochainComplex.quasiIso_iff_acyclic_mappingCone`, the shift by `−1` changing no acyclicity); that
fibre is `(fibre hs) ⫽ n` by the last clause of (a); and `Y ⫽ n` is acyclic iff `n·id` is injective
and surjective on every `Hⁱ(Y)`, by the long exact sequence
`H^(i−1)(Y) → H^(i−1)(Y) → Hⁱ(Y ⫽ n) → Hⁱ(Y) → Hⁱ(Y)` with outer maps `n·id`. (d) A short exact
sequence of frames gives short exact sequences of the Weil complexes and of the fibres of `hs`; the
objects on which every `n·id` is an automorphism are closed under kernels and cokernels of maps
between them (the inverse of `n·id` commutes with every map) and under extensions (five lemma), so
in the long exact cohomology sequence each `Hⁱ` of the third fibre is an extension of a kernel by a
cokernel of maps between such objects. The two cases with the middle or the first term unknown are
also the five lemma (Mathlib `CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono`)
applied to `hs ⫽ n`. (e) `fibre hs` is `A → B → B` in degrees `0, 1, 2` with maps `r` and
`−(id − φ)`, so its cohomology is `ker r`, `ker(id − φ)/im r` and `coker(id − φ)`; then (c). (f)(i)
With `u = (l, j) : Q → P × Z` and the endomorphisms `q` and `b × z`: as `j∘i = 0`,
`(x, y) ↦ (i x, (y, 0))` maps `fibre κ` to `fibre u`, with cokernel `fibre(id_Z)`, which is
contractible (a cycle `(v, w)` is `d(w, 0)`); as `l∘k = 0`, `(x, w) ↦ (k x, (0, w))` maps
`fibre(j∘k)` to `fibre u` with cokernel `fibre(id_P)`; both are quasi-isomorphisms commuting with
the endomorphisms. (ii) Write `d⁰`, `d¹` for the differentials of `N` out of degrees `0` and `1`.
From `Z → M → B`: `H¹(β)` is a monomorphism with image `ker H¹(γ)`, `∂ : H¹(B) → H²(Z)` is an
epimorphism with kernel `im H¹(γ)`, and `Hⁱ(Z) = 0` for `i ∉ {1, 2}`. From the fibre of `α`:
`Hⁱ(fibre α) = 0` for `i ∉ {1, 2, 3}`; `H¹(π)` identifies `H¹(fibre α)` with `ker H¹(α)`, which the
first isomorphism carries onto `ker d⁰`; `δ : H¹(Z) → H²(fibre α)` is an epimorphism with kernel
`im H¹(α)`, and `H¹(β)` followed by the second isomorphism identifies `H¹(Z)` with `ker d¹` and
`im H¹(α)` with `im d⁰`; `δ : H²(Z) → H³(fibre α)` is an isomorphism, and `∂` with the third
isomorphism identifies `H²(Z)` with `N²/im d¹`. All the maps are natural, so they commute with the
endomorphisms.

(OAI26lib, NumberTheory/Transcendence/Geo/Cx/Fiber.lean: fiber, π, ι, shortExact, map, δ, δ_cl, les,
naturality, qiso_map; SelmerComplexes/Frame.lean: mf, Hom.mf, Hom.Qmod, Frame, W, hs, Good, cupMod,
cup; SelmerComplexes/FrameAPI.lean: Hom, ShortExact, left, mid, Hom.cupMod, Hom.cup,
ShortExact.δ_cupMod, ShortExact.δ_cup; SelmerComplexes/FrameSingle.lean: point, good_point;
SyntomicCohomology/ComplexCalc.lean: Match, kernel_cmp, exchange, present, Shape, total. The formal
library has these for its own complexes of abelian groups; (c), the third case of (d) and the
converse in (e) are stated here.) The cone and its triangle are classical (Stacks Project, Definition
13.9.1, Tag 014E).

*Needs:* Mathlib `CochainComplex.mappingCocone`, `CochainComplex.mappingCocone.fst`,
`CochainComplex.mappingCocone.lift`, `CochainComplex.mappingCocone.triangle`,
`CochainComplex.mappingCone.map`, `CategoryTheory.ShortComplex.ShortExact.δ`,
`CategoryTheory.ShortComplex.ShortExact.homology_exact₂`,
`CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono`; Tau Ceti
`CochainComplex.mappingCocone.relativeCoordinates`, `CochainComplex.mappingCocone.mapOfHomotopy`,
`CochainComplex.mappingCocone.relativeCoordinates_mapOfHomotopy`,
`CochainComplex.mappingCocone.liftCycles_homologyπ_shiftMap_triangle_mor₃`,
`CochainComplex.quasiIso_iff_acyclic_mappingCone`.

**Checks.**
- *The sign of `δ`.* For `f : 0 → Y` with `Y = ℤ` in degree `0`, `fibre f` is `ℤ` in degree `1`
  (the summand `Y⁰`) with zero differentials, and `δ : H⁰(Y) = ℤ → H¹(fibre f) = ℤ` sends `1` to
  `−1`. The convention "`y ↦ (0, y)`" gives `+1`. This tells the two normalisations of `δ` apart and
  fixes the sign of the boundary clause of 1.1(j), which has one fibre connecting map. It leaves the
  anticommutation in (a) and "no sign" in (b) as they are: with `δ′ = −δ`, `∂∘δ = −δ∘∂_Y` gives
  `∂∘δ′ = −δ′∘∂_Y`, and cupMod contains two fibre connecting maps, so their signs cancel.
- *Goodness fails for integral coefficients.* The point frame `A = B = ℤ`, `r = id`, `φ = id` has
  `coker(id − φ) = ℤ`, on which `2·id` is not onto: not good. With `A = B = ℚ` it is good.
- *(c) and (e) go beyond injectivity.* The point frame `A = B = ℚ`, `r = 0`, `φ = id` is good by (e)
  (`ker r = ℚ`, `ker(id − φ)/im r = ℚ`, `coker(id − φ) = ℚ`), although `r` is not injective; a
  criterion asking `r` to be injective misses it.
- *Finite coefficients.* The point frame `A = B = ℤ/ℓ`, `r = id`, `φ = id` (the points of the
  constant group `ℤ/ℓ` over a finite field and over its algebraic closure, with Frobenius) is not good:
  `ℓ·id` is zero on `coker(id − φ) = ℤ/ℓ`, a class in degree `2` of `fibre hs` that no arithmetic
  complex concentrated in degree `0` can cancel.

### Examples

- For a `ℚ`-vector space `B` with an endomorphism `φ`, `A = ker(id − φ)` and `r` the inclusion, the
  point frame is good, by (e): `ker r = 0`, `ker(id − φ)/im r = 0` and `coker(id − φ)` is a `ℚ`-vector
  space.
- `fibre(id_X)` is contractible for every `X`: a cycle `(v, w)` is `d(w, 0)`; so `X ⫽ 1` is acyclic
  (Tau Ceti `CochainComplex.mappingCocone.acyclic_mappingCocone_id`).

### Dependencies

0.8 needs only Mathlib's cochain complexes, mapping cocones, homology sequences and the five lemma,
and Tau Ceti's relative coordinates, maps and connecting maps of mapping cocones.

## Layer 1: Selmer complexes of a commutative group over the punctured line

### 1.1 Frames, carriers and Selmer conditions

*Complexes.* Complexes are Mathlib's `CochainComplex AddCommGrpCat ℤ`, with their maps, cohomology
and quasi-isomorphisms (`QuasiIso`). The fibre of `f : X → Y` is that of 0.8(a) for `𝒜` the abelian
groups, Mathlib's `CochainComplex.mappingCocone f`, read in the relative coordinates of 0.8(a)
(abelian groups being `ℤ`-modules): degree-`i` term `Xⁱ × Y^(i−1)`, `d(x, y) = (dx, f x − dy)`,
`π(x, y) = x`, `ι(y) = (0, y)`; these are the coordinates `CochainComplex.mappingCocone.fst` and
minus `CochainComplex.mappingCocone.snd` of the cocone, in whose own coordinates the differential is
`(x, y′) ↦ (dx, −f x − dy′)`, so that `(x, y) ↦ (x, −y)` passes between the two. Its connecting map
`δ : H^(i−1)(Y) → Hⁱ(fibre f)` sends the class of a cycle `y` to that of `(0, −y)`, and this sign is
kept everywhere. A commutative square gives a map of fibres (0.8(a)). For `n ∈ ℕ`, `X ⫽ n` is the
fibre of `n·id_X`, and a map `u` gives `u ⫽ n`.

**(a) Frames.** A frame is complexes `ar` and `geo`, a map `Φ : geo → geo` and a map `res : ar → geo`
with `Φ∘res = res`, an equality of maps of complexes. `W` is the fibre of `id − Φ`, and
`hs : ar → W` is `x ↦ (res x, 0)`, a map of complexes because `(id − Φ)∘res = 0`. The frame is good if
for every `n > 0`, `hs ⫽ n : ar ⫽ n → W ⫽ n` is a quasi-isomorphism. These are the frames, Weil
complexes and goodness of 0.8(b) for `𝒜` the abelian groups (`Frame` over `AddCommGrpCat`).

**(b) The cup product.** For a good frame, `n > 0` and `i`, cupMod `: Hⁱ(ar) → H^(i+2)(ar ⫽ n)` is
`Hⁱ(res)`, then `δ` of the fibre `W` into `H^(i+1)(W)`, then `δ` of the fibre of `n·id_W` into
`H^(i+2)(W ⫽ n)`, then the inverse of the bijection `H^(i+2)(hs ⫽ n)`; cup `= H^(i+2)(π)∘cupMod :
Hⁱ(ar) → H^(i+2)(ar)`. Both raise the degree by `2`.

**(c) Maps and short exact sequences of frames.** A map of frames `F → G` is a pair of maps of
complexes `a` on `ar` and `g` on `geo` with `G.res∘a = g∘F.res` and `G.Φ∘g = g∘F.Φ`; a sequence of
frames is short exact if it is so in each degree on `ar` and on `geo`. In a short exact sequence
`F → G → K`: if `G` and `K` are good, `F` is good; if `F` and `K` are good, `G` is good. cupMod and cup
are natural for maps of good frames, and for a short exact sequence of good frames cup commutes with
the connecting maps with no sign: `∂(cup x) = cup(∂ x)` (`Frame.cup_comp_δ` over `AddCommGrpCat`).

**(d) The point frame.** For abelian groups `A`, `B`, an additive `r : A → B` and an endomorphism `φ`
of `B` with `φ∘r = r`, the point frame has `ar = A` and `geo = B` in degree `0`. If `r` is injective,
the image of `r` is the kernel of `id − φ`, and `n` is bijective on `B/(id − φ)B` for every `n > 0`,
the point frame is good.

**(e) Banks, cospans and pockets.** A *bank* is a complex `U`, complexes `Lᵥ` (`v ∈ {0, ∞}`) and maps
`resᵥ : U → Lᵥ`; its complex `C`, the complex with compact support, is the fibre of `U → ∏ᵥ Lᵥ`. A
*cospan* adds complexes `Dᵥ` and maps `incᵥ : Dᵥ → Lᵥ`; its total complex `tot`, the Selmer complex
of the local conditions `Dᵥ`, is the fibre of `U × ∏ᵥ Dᵥ → ∏ᵥ Lᵥ`,
`(u, e) ↦ (resᵥ u − incᵥ eᵥ)ᵥ`, and `C → tot` is `u ↦ (u, 0)`. Short exact sequences of banks (of
cospans) give short exact sequences of `C` (of `tot`). A *pocket* is a scheme `X`, schemes `Tᵥ` with
morphisms `fᵥ : Tᵥ → X`, an abelian sheaf `U` on `X_ét`, abelian sheaves `Lᵥ` on `(Tᵥ)_ét` and maps
`resᵥ : fᵥ⁻¹U → Lᵥ`; its bank takes the Godement complexes of global sections `RΓ(X, U)` and
`RΓ(Tᵥ, Lᵥ)` (SchemeAndStackFoundations, its section on Godement cochains on the small étale site),
with the maps given by the strict functoriality of
Godement cochains along `fᵥ` followed by `resᵥ`, and its `C` is the bank's. Maps of pockets (morphisms
`g : X′ → X` and `gᵥ : T′ᵥ → Tᵥ` with `fᵥ∘gᵥ = g∘f′ᵥ`, and maps `g⁻¹U → U′`, `gᵥ⁻¹Lᵥ → L′ᵥ`
compatible with `res`) and short exact sequences of pockets over the same schemes (short exact on
stalks) give maps and short exact sequences of `C`: on a stalkwise short exact sequence of sheaves the
Godement complex of global sections is short exact in each degree.

**(f) The pocket of a group.** For a commutative group `A` over `Spec G`, `tipᵥ : Spec Lᵥ → Spec G` is
`Spec ιᵥ` and `tipᵍᵥ` is `Spec(c∘ιᵥ)`. The pocket of `A` has `X = Spec G`, `Tᵥ = Spec Lᵥ` with `tipᵥ`,
`U = A_id` and `Lᵥ = A_tipᵥ`, with the pull-back maps of DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2(c); its geometric pocket has `X = Spec Gᵍ`, `U = A_(Spec c)`, `Tᵥ = Spec Lᵍᵥ` and `Lᵥ = A_tipᵍᵥ`.
Base change along `c` and the Frobenius `φ` give maps of pockets, the latter fixing the former
(`φ∘c = c`).

**(g) Conditions.** A condition `d` on `A` is, for each `v`, subgroups `arᵥ ⊆ A(tipᵥ)` and
`geoᵥ ⊆ A(tipᵍᵥ)` such that base change along `c` maps `arᵥ` into `geoᵥ` and `geoᵥ` is stable under
`φ`. It is *sound* if for each `v` base change `arᵥ → geoᵥ` is injective with image the kernel of
`id − φ` on `geoᵥ`, and `n` is bijective on `geoᵥ/(id − φ)geoᵥ` for every `n > 0`.

**(h) The frame of a condition.** For a condition `d`, `ar` is the total complex of the cospan whose
bank is that of the pocket of `A`, with `Dᵥ = arᵥ` in degree `0` and `incᵥ` the inclusion of points
into degree-`0` Godement sections; that is, the fibre of
`RΓ(Spec G, A) × ∏ᵥ arᵥ → ∏ᵥ RΓ(Spec Lᵥ, A)`. `geo` is the same with the geometric pocket and `geoᵥ`;
`Φ` and `res` are the maps of total complexes induced by `φ` and by `c`. `Φ` fixes `res` because
`φ∘c = c` on rings and Godement cochains are strictly functorial.

**(i) The compact frame, end classes and localisation.** The compact frame of `A` has `ar = C` of the
pocket of `A`, `geo = C` of its geometric pocket, and `Φ`, `res` the maps of `C` induced by `φ` and by
`c` (`Φ∘res = res` as in (h)). For the pocket of `A`, `A(tipᵥ) ≅ H⁰(Lᵥ)` (points are the global
sections, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(a), and `H⁰` of a Godement complex is
the global sections by that section of SchemeAndStackFoundations), and the end classes
`∏ᵥ A(tipᵥ) → H¹(C)` are this isomorphism followed by the connecting map `δ` of the fibre `C`. For a
condition `d`, `Q(d) = ∏ᵥ A(tipᵥ)/arᵥ`, and `loc` from the points of `A` over `Spec G` to `Q(d)`
restricts a point to the two ends; `loc x = 0` if and only if `x` restricts into `arᵥ` for both `v`.

**(j) Low degrees.** Let `d : S → T` be a map of complexes and `loc : X → Q` additive, with additive
`left : H⁰(S) → X` and `right : H⁰(T) → Q` such that `right∘H⁰(d) = loc∘left`; `loc x = right y`
implies `left s = x` and `H⁰(d) s = y` for some `s`; `left s = 0` and `H⁰(d) s = 0` imply `s = 0`;
`right` is onto; and `H^(−1)(T) = 0`. Then
`0 → H⁰(fibre d) → X → Q → H¹(fibre d) → ker H¹(d) → 0` is exact, with maps `left∘H⁰(π)`, `loc`, the
map `Δ` determined by `Δ∘right = δ`, and `H¹(π)`. *Boundary*: let commuting squares `(f, i)` from
`d₀` to `d′` and `(g, q)` from `d′` to `d` induce a short exact sequence
`fibre d₀ → fibre d′ → fibre d` with connecting map `∂`; if `b ∈ H⁰(fibre d)`, `y ∈ H⁰(S′)` and
`z ∈ H⁰(T₀)` satisfy `left(H⁰(g) y) = left(H⁰(π) b)` and `H⁰(d′) y = H⁰(i) z`, then `−∂ b = δ z` in
`H¹(fibre d₀)`. *Cospans*: for a cospan, with `X = H⁰(U)` and onto maps `qᵥ : H⁰(Lᵥ) → Qᵥ` with
kernel the image of `H⁰(incᵥ)`, such that `H⁰(incᵥ)` is injective, `qᵥ∘H⁰(resᵥ) = locᵥ` and
`H^(−1)(∏ᵥ Lᵥ) = 0`, these hypotheses hold for `U × ∏ᵥ Dᵥ → ∏ᵥ Lᵥ`, whose fibre is `tot`. Maps of
cospans and of pockets compose, compatibly with `tot` and `C`.

**(k) Goodness, general form.** A frame is good if and only if every `Hⁱ` of the fibre of `hs` is
uniquely divisible; in a short exact sequence of frames any two good members make the third good; and
the point frame of (d) is good if and only if `ker r`, `ker(id − φ)/r(A)` and `B/(id − φ)B` are
uniquely divisible. These are 0.8(c)–(e) for abelian groups; the two cases of (c) and the statement of
(d) follow from them.

That a frame of étale cohomology is good (Hochschild–Serre for the constant field) is not stated here:
it is clause (a) of the section *The Frobenius fibre sequence over a finite field and rational descent
of Picard groups* that DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds at the end of
GaloisActionOnEtaleCohomology Layer 2.

Routes. (a), (b), (e)–(i) are definitions (T1); (a)–(d) and (k) are the case of abelian groups of 0.8,
with the routes written there. (c) T1: in a short exact sequence of frames, `W` and the fibres of `n`
are short exact in each degree, and `hs ⫽ n` maps the long exact sequence of `ar ⫽ n` to that of
`W ⫽ n`; the five lemma gives both cases. Naturality and the sign are 0.8(b). (d) T1: `W ⫽ n` is
`B → B × B → B` in degrees `0, 1, 2`, `x ↦ ((id − φ)x, n x)`, `(y, x) ↦ n y − (id − φ)x`; `ar ⫽ n` is
`n : A → A`; `hs ⫽ n` is `r`, then `a ↦ (0, r a)`. On `H⁰` both are the `n`-torsion of
`A ≅ ker(id − φ)`. On `H¹`: `(0, r a) = ((id − φ)x′, n x′)` forces `x′ = r a′` and `a = n a′`; a
cycle `(y, x)` has `n y ∈ (id − φ)B`, so `y = (id − φ)x′` (`n` injective on the quotient) and
`(y, x) − d x′ = (0, r a)`. On `H²`: `B/(nB + (id − φ)B) = 0` (`n` onto on the quotient). (e) The
fibre of a degreewise short exact sequence of maps is degreewise short exact; on sections a Godement
step is a product of stalks, the stalks of a Godement sheaf are filtered colimits of products of
stalks, and products and filtered colimits of short exact sequences of abelian groups are exact, so a
stalkwise short exact sequence of sheaves gives degreewise short exact Godement complexes of global
sections. (i) `loc x = 0` means that the restriction of `x` to each end lies in `arᵥ`, by definition
of `Q(d)`. (j) T1, by the long exact sequence of the fibre of `d`. `left∘H⁰(π)` is injective:
`H⁰(π)` is (`H^(−1)(T) = 0`), and `s = H⁰(π) b` has `H⁰(d) s = 0`, so `left s = 0` forces `s = 0`. At
`X`: `loc(left s) = right(H⁰(d) s) = 0` for such `s`; `loc x = 0 = right 0` gives `s` with
`left s = x`, `H⁰(d) s = 0`, which comes from the fibre. `Δ` is well defined: `right y = 0 = loc 0`
gives `s` with `H⁰(d) s = y`, so `δ y = 0`. At `Q`: if `loc x = right y`, some `s` has `left s = x`,
`H⁰(d) s = y`, so `Δ(loc x) = δ(H⁰(d) s) = 0`; if `δ y = 0` then `y = H⁰(d) s` and
`right y = loc(left s)`. At `H¹`: `ker H¹(π) = im δ = im Δ`, and `im H¹(π) = ker H¹(d)`. Boundary:
take cycles `ỹ`, `z̃` of `y`, `z` and `w` with `d′ỹ − i z̃ = dw`; `c = (ỹ, w)` in the fibre of `d′` has
`dc = (0, i z̃)`, the image of `(0, z̃)`; the image of `c` in the fibre of `d` is a cycle of class `b`
(its first component is `g ỹ`, and `left∘H⁰(π)` is injective), so `∂ b` is the class of `(0, z̃)`,
which is `−δ z`. Cospans: `left` is the projection and `right = (qᵥ)`; they commute with `loc` because
`qᵥ∘H⁰(incᵥ) = 0`; if `loc x = right y` then `resᵥ x − yᵥ = H⁰(incᵥ) eᵥ` and `s = (x, e)`; if
`left s = 0` and `H⁰(d) s = 0` then `s = (0, e)` with `H⁰(incᵥ) eᵥ = 0`, so `e = 0`.

Counterparts. The manuscript's Definition 13.6 (the Weil-étale groups of the Néron model, with the cup
product by the character of the Weil group) is the counterpart of (a)–(b) (OAI26TCD, Definition 13.6,
p. 65); the formal library takes any pair of complexes, its cup lives on `ar` and needs goodness, it
works modulo each `n` and states no integral form, and (c) and (d) have no counterpart there.
SelmerIwasawaCohomology §2.21 has `C` and `tot` of (e) under these names for Galois cochains, and it
and ArithmeticGaloisDuality §D7.7 have the shape of (h).

Status: T1 throughout (the routes of (c), (d) and (j) are written above). (OAI26lib,
NumberTheory/Transcendence/Geo/Cx/Basic.lean: Cx, Cx.Hom, H, Qiso;
NumberTheory/Transcendence/Geo/Cx/Fiber.lean: fiber, π, ι, map, δ, δ_cl, les;
SelmerComplexes/Frame.lean: Frame, W, hs, Good, cupMod, cup; SelmerComplexes/FrameAPI.lean: Hom,
ShortExact, left, mid, Hom.cupMod, Hom.cup, ShortExact.δ_cup; SelmerComplexes/FrameSingle.lean:
point, good_point; SelmerComplexes/Cospan.lean: Bank, Bank.C, Cospan, tot, toTot, ShortExact.C,
ShortExact.tot; SelmerComplexes/Pocket.lean: Pocket, Arrow, Hom, bank, C, ShortExact.C;
SelmerComplexes/AGp.lean: pocket, pocketG, pocketBase, pocketFrob; SelmerComplexes/Condition.lean:
tip, tipg, Condition, Sound, Q, loc, loc_eq_zero_iff; SelmerComplexes/Selmer.lean: compactFrame,
endPair, frame; SelmerComplexes/Low.lean: Low, inj, exact_inc, delta, exact_delta, exact_out,
out_surj, boundary; SelmerComplexes/CospanLow.lean: low, Hom.fst_natural;
NumberTheory/Transcendence/Geo/Topos/GodExact.lean for the exactness in (e). The formal library's
complexes and étale sheaves are its own; this section states them on Mathlib's complexes and
Mathlib's small étale site.)

*Needs:* §0.8; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; SchemeAndStackFoundations
Layer 2 (its section on Godement cochains on the small étale site); Mathlib
`CochainComplex.mappingCocone`, `CochainComplex.mappingCocone.fst`,
`CochainComplex.mappingCocone.snd`, `QuasiIso`, `AlgebraicGeometry.Scheme.smallEtaleTopology`; and
the sections of NeronModelsAndHeights, CrystalsAndSyntomicWindows and AbelianDualityAndLifting that
the Dependencies of this layer list for this section.

**Checks.**
- *The zero group.* For `A = 0` every condition is `0`, `ar` and `geo` are `0`, and the frame is
  good.
- *The sign of the boundary clause.* In (j) take `d₀ = 0 → T₀` with `T₀ = ℤ` in degree `0`, `d′`
  the identity of `ℤ` and `d = ℤ → 0`, with the squares `(0, id)` and `(id, 0)`, and `X = ℤ`,
  `left = id`, `Q = 0`. The sequence `fibre d₀ → fibre d′ → fibre d` is `ℤ[−1] → fibre(id_ℤ) → ℤ`;
  `b = 1` lifts to `1` in degree `0` of `fibre(id_ℤ)`, whose differential is `(0, 1)`, the image of
  `(0, 1)` in degree `1` of `fibre d₀`, so `∂ b` is the class of `(0, 1)`. The hypotheses force
  `y = z = 1`, and `δ z` is the class of `(0, −1)`, which is `−∂ b`; with the convention
  `y ↦ (0, y)` the clause would read `∂ b = δ z`.
- *Sound conditions and the point frame.* A sound condition is exactly one for which each point frame
  `(arᵥ, geoᵥ, φ, c)` satisfies the hypotheses of (d); the condition `arᵥ = geoᵥ = 0` is sound, and
  the condition `arᵥ = 0`, `geoᵥ = A(tipᵍᵥ)` is sound only if the `φ`-invariants of `A(tipᵍᵥ)`
  vanish, since the image of `arᵥ` must be the kernel of `id − φ`.

### Examples

- For the trivial group the pocket, the compact frame and the frame of every condition are zero.
- For the cospan with `Dᵥ = 0`, `tot = C`; for `Dᵥ = Lᵥ` and `incᵥ = id`, `tot` is quasi-isomorphic to
  `U` (the fibre of the projection `U × ∏ Lᵥ → ∏ Lᵥ` twisted by `res`).

### Dependencies

1.1 needs 0.8 (fibres, frames and goodness), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2
(clauses (a) and (c): the sheaf `A_s`, its sections, stalks and pull-backs), SchemeAndStackFoundations
Layer 2 (its section on Godement cochains on the small étale site: `etaleGodement_cohomology`,
`etaleGodement_functorial`), NeronModelsAndHeights §1.1 (clause (a): `G`, `Lᵥ`, `ιᵥ`),
CrystalsAndSyntomicWindows §1.1 (clause (a): `Gᵍ`, `ℓ`, `c` and `φ`) and AbelianDualityAndLifting
§1.1 (clause (a): commutative groups over a base).

## Layer 2: Probes, Euler lifts and the local syntomic resolution

### 2.2 Probes and Euler lifts

**(a) Probes.** Let `π : R → k` be a ring map. A *probe* over `π` is rings `T` and `S` with ring
maps `s : R → T`, `r : k → S`, `ρ : T → S`, `σ : T → T` and an additive derivation `δ` of `T` such
that `T` is a good test ring, `ρ` is a reduction (onto, with `ρ x = 0` if and only if `p` divides
`x`), `ρ∘s = r∘π`, `σ` is a Frobenius lift (`p` divides `σ x − x^p` for every `x`), and
`δ(σ x) = p·σ(δ x)` for every `x`. So `(T, pT, σ, σ₁)`, with `σ₁(pa) = σ(a)` well defined because
`p` is regular in `T`, is a `p`-frame: `p` lies in the Jacobson radical of `T`, since for every
`x ∈ T` the element `1 + px` is a unit, with inverse the sum of the sequence `((−x)ⁿ)`, which has
linear growth (AbelianDualityAndLiftingPartII §1.1(a)); so it is Tau Ceti's
`TauCeti.DisplayFrame.ofFrobeniusLift`, a `p`-frame by
`TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`, and it is the frame over which
CrystalsAndSyntomicWindowsPartIV §3.4(d) reads its display matrix `P` and its map `d`. It is not a
frame in the sense of 0.8 and 1.1. A map of probes is a pair of ring maps `φ : T → T′`, `ψ : S → S′`
commuting with `s`, `r`, `ρ`, `σ` and `δ`; it is determined by `φ`.

**(b) Euler lifts.** A *coordinate base* is `π : R → k` with `τ ∈ R` such that `π` is a reduction,
`p` is regular in `R` and `π τ` is a unit `p`-basis of `k` (CrystalsAndSyntomicWindowsPartII
§1.2(a)). An *Euler lift* over `r : k → S` is a ring `T` with `s`, `ρ`, `σ`, `δ` as in (a) such that
`p` is regular in `T`, `T` is `p`-adically complete (Mathlib's `IsAdicComplete` for the ideal `(p)`),
`ρ` is a reduction, `ρ∘s = r∘π`, `r(π τ)` is a unit `p`-basis of `S` with Euler derivation `δ_S`
(the derivation of `S` with `δ_S(r(π τ)) = r(π τ)`, unique by CrystalsAndSyntomicWindowsPartII
§1.2(b)), `σ` is a Frobenius lift, `ρ(δ x) = δ_S(ρ x)` for every `x`, `σ(s τ) = (s τ)^p` and
`δ(s τ) = s τ`. Prove: an Euler lift satisfies `δ∘σ = p·σ∘δ` and so is a probe (a `p`-adically
complete and separated ring is weakly complete, AbelianDualityAndLiftingPartII §1.1(a)(i), so `T` is
a good test ring). In the Lean file a unit `p`-basis is `IsUnitPBasis`, a reduction `IsReduction`, a
coordinate base `IsCoordBase` and an Euler lift `EulerLift`, which carries `δ_S` as data with the law
`δ_S(r(π τ)) = r(π τ)`. From here on in this section `(π, τ)` is a coordinate base, and Euler lifts
are taken for it.

**(c) Rigidity.** For Euler lifts `X` over `r` and `Y` over `r′` and a ring map `ψ : S → S′` with
`ψ∘r = r′`, there is exactly one map of probes `X → Y` with second component `ψ`; these maps compose,
and the identity is one.

**(d) Existence from a lift.** Let `T` be `p`-adically complete with `p` regular, `ρ : T → S` a
reduction, and `r(π τ)` a unit `p`-basis of `S`. Then there is an Euler lift over `r`.

**(e) Étale and strictly local existence.** Let `X` be an Euler lift over `r : k → S`. (i) For every
étale ring map `i : S → B` there is an Euler lift over `i∘r`. (ii) For every geometric point `x` of
`Spec S` there is an Euler lift over `x∘r`, where `x` also denotes the map from `S` to the strict
localisation of `S` at `x`.

**(f) The lifts of the torus.** `GW` with `τ = T` and reduction `rGW` is a coordinate base (`T` is a
unit `p`-basis of `G`, CrystalsAndSyntomicWindowsPartII §1.2, *Laurent examples*). The global lift is
`G_c` over `c : G → Gᵍ`; the local lifts are `L_c` over `c∘ιᵥ`; with the base probe `GW → G` they
give probes, and the maps `ιᵥ` (global to local), `φ` on the global and on the local lifts, and base
to global and to local are maps of probes, with `ιᵥ∘φ = φ∘ιᵥ`.

**(g) Vectors modulo `pⁿ`.** For an index set `I` and a ring `T`, the reduction
`(I → T) → (I → T_n)` is onto with kernel `pⁿ·(I → T)`; it is natural in `T`, compatible with
`n + 1 → n`, and every additive map from `I → T` killing `pⁿ·(I → T)` factors through it.

**(h) Euler lifts over ind-étale algebras, general form.** Let `p` be a prime, `(π, τ)` a coordinate
base, `X` an Euler lift over `r : k → S` and `B` a colimit of a small filtered diagram of étale
`S`-algebras (Tau Ceti's `TauCeti.Algebra.IndEtale`). Then there is an Euler lift over `k → S → B`
(`EulerLift.exists_indEtale`). Strict localisations are
such colimits (Tau Ceti `TauCeti.StrictHenselization.indEtale`), so (e)(ii) is the case of (h) where
`B` is the strict localisation, and (h) holds with no integral base change.

Routes. (a), (f) are definitions with the checks of their laws (T1). (b) T1 given the uniqueness of
adic lifts of CrystalsAndSyntomicWindowsPartII §1.2, *Lifting* (a ring map out of `T` into a
complete `p`-regular ring is determined by its reduction and its value at `s τ`): the maps
`x ↦ σx + ε·δ(σx)` and `x ↦ σx + ε·p·σ(δx)` into `T[ε]/ε²` agree after reduction, since
`ρ(δ(σ y)) = δ_S(ρ(y)^p) = p·ρ(y)^(p−1)·δ_S(ρ y) = 0` in characteristic `p`, and agree at `s τ`,
since `δ(σ(s τ)) = δ((s τ)^p) = p·(s τ)^(p−1)·s τ = p·(s τ)^p = p·σ(δ(s τ))`. (c) T2: the map is the
adic lift of `ψ∘ρ` sending `s τ` to `s τ` (CrystalsAndSyntomicWindowsPartII §1.2, *Lifting*); it
commutes with `s`, `σ` and `δ` by the same uniqueness, checked after reduction and at `s τ`; two
maps with the same `ψ` agree after reduction and at `s τ`. (d) T2: take this `T` and `ρ`, with `s`,
`σ` and `δ` the adic lifts of CrystalsAndSyntomicWindowsPartII §1.2, *Lifting*; the formal library
states existence only. (e) T2, the formal library's route: (i) `ρ` is onto with kernel `pT`;
HabiroRings §0.2 (for a ring, an ideal `I` and an étale algebra over the quotient there is an étale
algebra `E` lifting it, with no condition on `I`; NeronModelsAndSemistableAbelianVarietiesPartII
§1.9 uses the same lifting) gives an étale `T`-algebra `E` with `E/pE ≅ B`, so that `E → B` is a
reduction; `p` is regular in `E` by flatness; the `p`-adic completion of `E` is complete and keeps
the reduction (HabiroRings §0.4: the completion `W_L` of a lift has `W_L/pⁿW_L ≅ E/pⁿE` and is
complete) and the regularity of `p` (the computation written in the route of (h) below); the image
in `B` of the unit `p`-basis of `S` is a unit `p`-basis (CrystalsAndSyntomicWindowsPartII §1.2(e),
étale algebras); then (d). (ii) With integral base change: let `y` be the geometric point of
`Spec T` under `x`; for the closed immersion `Spec S → Spec T`, `x` is the only geometric point over
`y` and the strict local ring of `S` at `x` is the tensor product over `T` of the strict local ring
of `T` at `y` with `S` (SchemeAndStackFoundations Layer 2, its section on étale direct images along
integral morphisms, `finite_pushforward_stalk`, with SchemeAndStackFoundations §2.11, applied to the
structure sheaf of `Spec S`: its direct image has sections `T′ ⊗_T S` on an affine étale
`Spec T′ → Spec T`, so its stalk at `y`, the colimit of these over the étale neighbourhoods of `y`,
is the strict local ring of `T` at `y` tensored with `S`, while by that section it is the stalk at
`x`, one factor for the one lift), so the map of strict local rings is onto with kernel generated by
`p`; the strict localisation of `T` is flat over `T`, so `p` stays regular; the image of the unit
`p`-basis in the strict localisation of `S` is a unit `p`-basis (CrystalsAndSyntomicWindowsPartII
§1.2(e), strict henselisation); completion and (d)
end the proof. (g) T1: Mathlib's quotient by `pⁿ`, coordinatewise. (h) T1: write `B = colim B_i`
with `B_i` étale over `S`; take Euler lifts `X_i` over `B_i` by (e)(i) and the unique maps between
them by (c), which form a filtered diagram of rings by the uniqueness in (c). Its colimit `T∞` is
`p`-regular (a filtered colimit of injective multiplications by `p`) with `T∞/p = colim B_i = B`.
Its `p`-adic completion `T` is `p`-adically complete (Mathlib `AdicCompletion.isAdicComplete`, `(p)`
being finitely generated), has `T/pT ≅ B`, and is `p`-regular: if `p·x = 0` with `x = (x_m)` in
`lim T∞/p^m`, a lift `x̃_m` has `p·x̃_m ∈ p^m T∞`, so `x̃_m ∈ p^(m−1)T∞` and `x_(m−1) = 0` for every
`m`. The image of `r(π τ)` in `B` is a unit `p`-basis: an element of `B` comes from some `B_i`,
where it has an expansion `Σ_(e<p) c_e^p t^e`; two expansions equal in `B` are equal in some `B_j`,
where the expansion is unique (CrystalsAndSyntomicWindowsPartII §1.2(e) for each étale `B_i`; its
argument for towers of rings is this one). Then (d).

Status: (a), (f) T1 (definitions); (b) T1; (g) T1 (Mathlib's quotient); (c)–(e) T2; (h) T1.
(OAI26lib, SyntomicCohomology/Probe.lean: Probe, Map, Map.ext, Map.id, Map.comp;
CrystallineCohomology/Point.lean and Scalar.lean for the scalar and point maps;
SyntomicCohomology/EulerLift.lean: CoordBase, EulerLift, rel, probe, map_exists, map, map_ψ, map_ext,
map_id, map_map, exists_of_lift; SyntomicCohomology/LiftExist.lean: etale, stalk (the latter with the
class EtIntegralBC); Gerbes/StrictFiber.lean and Gerbes/Closed.lean for the strict fibres of a closed
immersion; SyntomicCohomology/EulerLa.lean, Probes.lean and MV.lean for the lifts of the torus and
vectors modulo `pⁿ`; NumberTheory/Transcendence/PeriodRelations/Crystalline/LogAxes.lean for the
formal library's own lift of étale algebras along `T → S`.)

*Needs:* HabiroRings §§0.2 and 0.4; SchemeAndStackFoundations §2.11; SchemeAndStackFoundations Layer
2 (its section on étale direct images along integral morphisms); Mathlib `IsAdicComplete`,
`AdicCompletion`, `AdicCompletion.isAdicComplete`; Tau Ceti `TauCeti.Algebra.IndEtale`,
`TauCeti.StrictHenselization.indEtale`, `TauCeti.StrictHenselization.algebra`,
`TauCeti.DisplayFrame.ofFrobeniusLift`, `TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`; the
Conventions of CrystalsAndSyntomicWindowsPartIII (good test rings); and the sections of
CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIV and
AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this section.

**Checks.**
- *`δσ = pσδ` on the torus.* On `G_c`, `δ(σ(T^i)) = δ(T^(pi)) = pi·T^(pi) = p·σ(i·T^i) = p·σ(δ(T^i))`.
  At the end `∞`, write `t` for the variable of the Laurent series, so that `ι_∞(T) = t⁻¹`; the
  derivation there sends `t^i` to `ε_∞·i·t^i` with the sign `ε_∞ = −1` of the Euler derivation at that
  end (CrystalsAndSyntomicWindows §1.1(h)), that is `δ_∞(t^i) = −i·t^i`, and
  `δ_∞(ι_∞ T) = δ_∞(t⁻¹) = t⁻¹ = ι_∞(δ T)`; with `ε_∞ = +1` the left side would be `−t⁻¹`, so `ι_∞` is
  a map of probes only with that sign.
- *The Euler normalisation.* With `δ = d/dT` instead of `T·d/dT` on `ℤ_p[T]` and `σ(T) = T^p`,
  `δ(σ T) = p·T^(p−1)` while `p·σ(δ T) = p`, so the law `δσ = pσδ` of (b) fails; with `δ(s τ) = s τ`,
  `δ(σ T) = p·T^p = p·σ(T) = p·σ(δ T)`.
- *(h) beyond étale.* The strict henselisation of `Gᵍ = k[T, T⁻¹]` at the point `T = 1` is ind-étale
  over `Gᵍ` but not étale: it is a local domain of dimension one, and no algebra of finite type over a
  field is (such algebras are Jacobson rings). So (e)(i) does not cover it and (h) does.

### 2.3 The lift torsor modulo `pⁿ` and its square

Let `A` over `Spec G` have a universal vector extension `U` and a model `m` over `GW`
(AbelianDualityAndLiftingPartII §§1.2(c) and 3.5(e)) with index set `I = I_Lie ⊔ I_vec`, two copies of
`{1, …, n_A}` for the relative dimension `n_A` of `A` (CrystalsAndSyntomicWindowsPartIV §2.3(c)), and
`c` a package of `m` (CrystalsAndSyntomicWindowsPartIV §3.4(e)): for a probe `X`, the group `Q(X)`
with `ins : M(X) = (I → T) → Q(X)`, `point : Q(X) → A(X.r)`, `d, θ : Q(X) → M(X)`, the matrices `P`,
`V` and the connection `∇ = δ + G`, with their laws (L1)–(L7), (D1)–(D4), the laws modulo `p`
(M1)–(M3) and naturality. Fix `n`.

**(a) The lift torsor.** `Q̄(X) = Q(X)/pⁿ·ins(M(X))` and `M̄(X) = I → T_n`. The map `ins̄ : M̄ → Q̄` is
injective, `point̄ : Q̄ → A(X.r)` is onto with kernel the image of `ins̄`, and `liftP : A(X.r) → Q̄`
sends `a` to the class of `pⁿ q` for any `q` with `point q = a`; `liftP∘point̄ = pⁿ` and
`point̄∘liftP = pⁿ`. All are natural in maps of probes; `ins̄` and `point̄` (and `d̄`, `θ̄` of (c)) are
compatible with the reduction from `n + 1` to `n`, and `liftP` is not: the reduction of `liftP a` at
`n + 1` is `p·liftP a` at `n`.

**(b) Squares.** A *square* is abelian groups `T` and `B` with `top : T → T`, `bot : B → B` and
`left, right : T → B` such that `right∘top = bot∘left`; its complex is `T → T × B → B` in degrees
`0, 1, 2`, with `x ↦ (top x, left x)` and `(y, z) ↦ right y − bot z` (the composite is
`right(top x) − bot(left x) = 0`). A map of squares is a pair of additive maps `T → T′` and `B → B′`
commuting with the four arrows; it gives a map of complexes, functorially.

**(c) The square of a probe.** `d̄`, `θ̄ : Q̄ → M̄` are `d` and `θ` modulo `pⁿ`; `∇̄` and `bot̄` are
`x ↦ δ∘x + G x` and `x ↦ x − V·σ(x)` modulo `pⁿ`. Then `∇̄∘d̄ = bot̄∘θ̄`, `d̄∘liftP = 0` and
`θ̄∘liftP = 0`. The square of `X` is `top = d̄∘ins̄`, `left = θ̄∘ins̄`, `right = ∇̄`, `bot = bot̄`; on a
representative `x`, `top x = D x − P·σ(x)` with `D` the diagonal matrix with `p` on `I_Lie` and `1` on
`I_vec`, and `left x = ∇(D x)`. All are natural in maps of probes.

**(d) Modulo `p`.** Let `ν : M(X) → (I → S)` be the reduction and `P₁ = P mod ρ`, which is bijective;
`H` sends `y : I_Lie → S` to `P₁(y, 0)` and is injective, `F` is `H` on the Lie part, and
`ψ(y) = y − F(y^(p))` is the map `x ↦ x − L(x^(p))` of CrystalsAndSyntomicWindowsPartII §2.4, clause
(5), and of its Addition 3. Write `d₁`, `θ₁` for `d`, `θ` followed by `ν`, and `q̄` for the reduction
of `q ∈ Q(X)` to a point of the vector extension over `r` (the map `red` of
CrystalsAndSyntomicWindowsPartIV §3.4(e)). Then:
- (1) `ν∘bot = ψ∘ν`;
- (2) if `ν v` vanishes on `I_vec`, `d₁(ins v) = −P₁((ν v)^(p))`;
- (3) if `d₁ q = P₁ y`, the `I_vec`-part of `y` is `−pc(q̄)` (`pc` of CrystalsAndSyntomicWindows
  §2.3(h));
- (4) for a tangent vector `w` of `A` at `Frob∘r`, the Lie part of `H(coordinates of w)` is the
  coordinates of `J w`, `J` the tangent map of Verschiebung.

Let further `t` be a unit `p`-basis of `S` with derivation `δ_S`, `ρ∘δ = δ_S∘ρ`, and
`∇₁ = δ_S + G mod ρ`. Then:
- (5) `∇₁∘ν = ν∘∇` and `∇₁∘d₁ = ψ∘θ₁` on `Q(X)`;
- (6) if `q̄ = ṽ(a)` (CrystalsAndSyntomicWindows §2.3(i)), `θ₁ q = H(dlog a)`, `dlog` the logarithmic
  derivative of CrystalsAndSyntomicWindowsPartII §1.1(e) in the package's tangent coordinates;
- (7) if `δ_S y_i = 0` for every `i`, there is `q` with `d₁ q = H y` and `θ₁ q = 0`;
- (8) `∇₁(H y) = H(δ_S∘y)`.

Routes. (a) T1 given CrystalsAndSyntomicWindowsPartIV §3.4(e): two lifts of `a` differ by `ins x`, and
`pⁿ·ins x` is `0` in `Q̄`; the rest comes from the laws (L1) and (D2)–(D4) (`ins` injective, `point`
onto with kernel the image of `ins`). The reduction of `liftP a = [pⁿ q]` from `n + 1` to `n` is
`[p^(n+1) q] = p·[pⁿ q]`. (b) T1. (c), (d) T2: the identities of the square are the laws (L4)–(L7) of
CrystalsAndSyntomicWindowsPartIV §3.4(e) reduced modulo `pⁿ` (`d(ins x) = Dx − P(σ∘x)`,
`θ(ins x) = ∇(Dx)`, `∇(d y) = θ(y) − V(σ∘θ(y))`, `∇(P(σ∘x)) = V(σ∘∇(Dx))`), and the square's complex is
that roadmap's three-term complex modulo `pⁿ`; in (d), (1) and (2) are `V = P·E` and (L4) read
modulo `p`, `E` being the diagonal matrix with `1` on `I_Lie` and `p` on `I_vec` (so `D·E = p`), and `D`
and `E` reducing to the projections on `I_vec` and on `I_Lie`; (3) is (M2), (4) is (M1)
and (6) is (M3), and (5), (7), (8) follow the formal library's identities from the laws of the package,
`pc` and `ṽ`.

Status: (a) T1 given CrystalsAndSyntomicWindowsPartIV §3.4(e); (b) T1; (c), (d) T2. (OAI26lib,
SyntomicCohomology/Qbar.lean: Qbar, insBar, insBar_injective, pointBar, pointBar_surjective,
exact_pointBar, liftP, liftP_pointBar, pointBar_liftP, mapBar, qdown, qdown_insBar, pointBar_qdown;
SyntomicCohomology/Square.lean: Square, Square.Hom, cx, map; SyntomicCohomology/QSquare.lean: dbar,
θbar, nablaBar, botBar, nablaBar_dbar, dbar_liftP, θbar_liftP, square, square_top_vmk,
square_left_vmk, dbar_mapBar, θbar_mapBar; SyntomicCohomology/ProbeMod.lean: ν, B, B_bijective, H,
H_injective, F, ψ, ν_botHom, d₁_ins, d₁_right, fst_H, θ₁_til, ν_nabla, nab_d₁, H_image, nab_H.)

*Needs:* §2.2; and the sections of AbelianDualityAndLifting, AbelianDualityAndLiftingPartII,
CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and CrystalsAndSyntomicWindowsPartIV that
the Dependencies of this layer list for this section.

**Checks.**
- *`liftP` is not compatible with `n + 1 → n`.* In the split case `Q = M ⊕ A(X.r)` with `ins` and
  `point` the inclusion and the projection (the only laws (a) uses), `Q̄_n = M_n ⊕ A(X.r)` and
  `liftP_n(a) = (0, pⁿa)`; the reduction of `liftP_(n+1)(a) = (0, p^(n+1)a)` is `p·liftP_n(a)`, and
  differs from `liftP_n(a)` as soon as `pⁿa ≠ p^(n+1)a`. Also `liftP_n(point̄(m, a)) = (0, pⁿa) =
  pⁿ·(m, a)` in `M_n ⊕ A(X.r)`, as (a) says.
- *The square's complex.* For `T = B = ℤ` and all four arrows the identity, the complex
  `ℤ → ℤ² → ℤ`, `x ↦ (x, x)`, `(y, z) ↦ y − z`, is exact; with `(y, z) ↦ y + z` the composite would be
  `2x ≠ 0`.
- *`top` at the vector coordinates.* For `x` supported on `I_vec`, `top x = x − P·σ(x)` (weight `1`),
  and for `x` supported on `I_Lie` its diagonal part is `p·x`: the weights of the window rule in
  3.6(d) are these diagonal entries.

### 2.4 The local resolution

Let `X` be a probe as in 2.3. Fix `n ≥ 0`. The Cartier statement (Cart) of
CrystalsAndSyntomicWindowsPartII §2.4, the Artin–Schreier statement of CrystalsAndSyntomicWindows §3.4
and the restricted Verschiebung statement (RV) of CrystalsAndSyntomicWindowsPartII §3.5(e) are
universally quantified statements; where one of them is assumed below, it is assumed in the generality
of its home, and the data at hand lie within it: `A` is an abelian scheme over `Spec G`, since it has
a universal vector extension (AbelianDualityAndLiftingPartII §1.2(c)), and `G` is a principal ideal
domain. The routes use them only at the data of `X`: the Artin–Schreier statement for `A` and `U` at
`r` and `Frob∘r`, (Cart) for `A` over `S`, with the unit `p`-basis `t` of (b), at the same maps, and
(RV) for the dual pair `(A, B, 𝒫)` of (c) at the same maps.

**(a)** If `S` is strictly henselian, `ψ` is onto.

**(b)** Let the Cartier statement (Cart) of CrystalsAndSyntomicWindowsPartII §2.4 and the
Artin–Schreier statement of CrystalsAndSyntomicWindows §3.4 hold, and let `t` be a unit `p`-basis of
`S` with derivation `δ_S`. Then `p` is injective on `Q(X)`; and if moreover `ρ∘δ = δ_S∘ρ` (the
derivation condition), `d₁ q = 0` and `θ₁ q = 0` imply `q ∈ p·Q(X)`.

**(c)** If `S` is strictly henselian, the restricted Verschiebung statement (RV) of
CrystalsAndSyntomicWindowsPartII §3.5(e) holds, and `A` has a dual pair `(B, 𝒫)`
(AbelianDualityAndLifting §1.1(b)), then under the hypotheses of (b) every pair `(a, b)` with
`∇₁ a = ψ b` is `(d₁ q, θ₁ q)` for some `q`.

**(d) Passing to `pⁿ`.** Let `f : F → G` and `g : G → H` be additive with `g∘f = 0`, `p` injective on
`H`, and such that `p z = g y` implies `p w = y − f x` for some `x`, `w`. Then for every `n`,
`pⁿ z = g y` implies `pⁿ w = y − f x` for some `x`, `w`.

**(e) Modulo `pⁿ`.** (i) If `S` is strictly henselian, `bot̄` is onto. (ii) Under the hypotheses of (b)
without the derivation condition, `liftP` is injective. (iii) Under the hypotheses of (b),
`d̄ q = 0` and `θ̄ q = 0` imply `q = liftP a` for some `a`. (iv) Under the hypotheses of (c), every
`(a, b)` with `∇̄ a = bot̄ b` is `(d̄ q, θ̄ q)`. Hence for an Euler lift `X` over a strictly henselian
`S`, under the three statements and a dual pair,
`0 → A(X.r) → Q̄ → M̄ ⊕ M̄ → M̄ → 0`, with maps `liftP`, `(d̄, θ̄)` and `(a, b) ↦ ∇̄ a − bot̄ b`, is
exact. Its first map is a lift followed by `pⁿ`: its composite with `point̄` is multiplication by
`pⁿ`. For `n > 0` this differs from the identity at every point `a` with `(pⁿ − 1)a ≠ 0`, for instance
a point of infinite order, and equals it when `A(X.r) = 0` (for `n = 0`, `liftP` is the inverse of
`point̄`).

Routes. (a) T2: Lang's theorem for `x ↦ x − L(x^(p))` over a strictly henselian ring, Addition 3 of
CrystalsAndSyntomicWindowsPartII in its case `G = 𝔾_aⁿ`, `f(x) = L·x^(p)`: over a strictly henselian
local ring `R` with `p = 0`, `x ↦ x − L·x^(p)` is onto `Rⁿ` for every `n × n` matrix `L` over `R`.
(b) T2, the formal library's route: the reduction of `p q` is `ṽ` (CrystalsAndSyntomicWindows §2.3(i))
of the Frobenius image of `point q`; if `p q = 0`, `ṽ` is injective (Artin–Schreier) and Frobenius on
points is injective (Cart), so `point q = 0`, `q = ins x`, and `p x = 0` forces `x = 0`; for the second
clause `pc` of the reduction of `q` vanishes (2.3(d)(3)), so the reduction is `ṽ` of some `a`
(Artin–Schreier); `θ₁ q = 0` makes `dlog a` vanish (2.3(d)(6), `H` injective), so `a` is the Frobenius
image of a point `b` (Cart); subtract `p·v` with `point v = b` and divide by `p`. (c) T2: `pc` onto
(Artin–Schreier) adjusts `d₁`; the Cartier sequence at the Lie algebra (Cart, and (RV), which says
that the restricted `p`-th power of a tangent vector is the tangent map of Verschiebung followed by
transport along Frobenius, 2.3(d)(4)) and the image of `H` (2.3(d)(7)) give `q`. (d) T1, by induction
on `n`. For `n = 0` take `x = 0`, `w = y`. For `n + 1`: from `p(pⁿ z) = g y` the hypothesis gives
`p w₁ = y − f x₁`; then `p·g(w₁) = g(y) − g(f x₁) = p(pⁿ z)`, so `g(w₁) = pⁿ z` by injectivity of `p`
on `H`; by induction `pⁿ w = w₁ − f x₂`; then `p^(n+1) w = p w₁ − p f x₂ = y − f(x₁ + p x₂)`. (e) T1
from (a)–(d) and 2.3: (i) (d) with `f = bot`, `g = 0` and `H = M(X)` (`p` regular), the base case from
(a) and `ν∘bot = ψ∘ν`, the kernel of `ν` being `p·M(X)`; (ii) by (b), `pⁿ` is injective on `Q(X)`
(induction), and `liftP a = 0` means `pⁿ q = pⁿ ins x`, so `q = ins x` and `a = point q = 0`; (iii)
(d) with `f = 0` and `g = (d, θ)`, the base case from (b); (iv) (d) with `f = (d, θ)` and
`g = (a, b) ↦ ∇ a − bot b` (`g∘f = 0` is the law `∇∘d = bot∘θ`, `p` regular on `M(X)`), the base
case from (c) after reduction by `ν`. Exactness at the end is (i): for `b ∈ M̄` choose `b′` with
`bot̄ b′ = −b`; then `(0, b′) ↦ −bot̄ b′ = b`.

Status: (a)–(c) T2; (d), (e) T1 given (a)–(c). (OAI26lib, SyntomicCohomology/ProbeExact.lean:
ψ_surjective, red₁_p, Q_regular, div_aux, exact_left, diff_H, cycle_C, cycle_H, exact_cycle;
SyntomicCohomology/ProbeResolution.lean: upgrade, botBar_surjective, liftP_injective, pair, diff,
liftP_of_zero, lift_cycle.)

*Needs:* §§2.2, 2.3; ReductiveGroupsPartII Layer RG2.3 (the section on Lang's theorem over a strictly
henselian ring that CrystalsAndSyntomicWindowsPartII adds to it as its Addition 3); Tau Ceti
`TauCeti.IsStrictlyHenselianLocalRing`; and the sections of CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII that the
Dependencies of this layer list for this section.

**Checks.**
- *`p` must be injective on `H` in (d).* With `F = 0`, `G = ℤ`, `H = ℤ/p` and `g` the reduction, the
  hypothesis holds (`p z = g y` forces `y ∈ pℤ`, and `w = y/p` works), but for `n = 2`, `p²z = g y`
  holds with `y = p` and no `w` has `p²w = p`.
- *(d) at `n = 1` is the hypothesis, at `n = 0` it is trivial.* For `n = 0`, `z = g y` gives
  `w = y`, `x = 0`.
- *The first map is not the inclusion.* For `A(X.r) = 0`, `Q̄ = M̄` and the sequence is
  `0 → 0 → M̄ → M̄ ⊕ M̄ → M̄ → 0`; in general `point̄(liftP a) = pⁿa`, which for `n > 0` differs from
  `a` for a point `a` of infinite order. For `n = 0`, `Q̄ = A(X.r)`, `M̄ = 0`, `liftP` is the inverse
  of `point̄` and the sequence is `0 → A(X.r) → A(X.r) → 0 → 0 → 0`.

### Examples

- The global and local lifts of the torus (2.2(f)) are Euler lifts over `Gᵍ` and over `ℓ`, and every
  étale `Gᵍ`-algebra and every strict localisation of `Gᵍ` carries one (2.2(e), (h)).
- For the zero group the index set is empty (`n_A = 0`, so `I = ∅`), hence `M̄ = 0`, `Q̄ = 0` and
  `liftP = 0`: every term of the local resolution, and of the complex `0 → M̄ → M̄ ⊕ M̄ → M̄ → 0` of
  the square with maps `(top, left)` and `right − bot`, is `0`.

### Dependencies

2.2 needs HabiroRings §§0.2 and 0.4 for (e)(i), SchemeAndStackFoundations §2.11 and
SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms) for
(e)(ii), Tau Ceti's frames of a Frobenius lift for (a) and its ind-étale algebras and strict
henselisations for (h); of the family it uses CrystalsAndSyntomicWindowsPartII §1.2 (its clauses (a),
(b) and (e) and its paragraphs *Lifting* and *Laurent examples*), CrystalsAndSyntomicWindowsPartIV §3.4
(its clause (d), the display read over the frame of a probe), CrystalsAndSyntomicWindows §1.1 (its
clauses (c), (h) and (i), the rings of the torus), AbelianDualityAndLiftingPartII §1.1 (its clause
(a), weak completeness and good test rings) and the Conventions of CrystalsAndSyntomicWindowsPartIII
(good test rings, for (a)). 2.3 needs 2.2; of the family it uses
AbelianDualityAndLifting §1.1 (its clause (a), points of a group), AbelianDualityAndLiftingPartII §1.2
(its clause (c), universal vector extensions), AbelianDualityAndLiftingPartII §3.5 (its clause (e),
models), CrystalsAndSyntomicWindowsPartIV §2.3 (its clause (c), the index set of a model),
CrystalsAndSyntomicWindowsPartIV §3.4 (its clause (e), packages), CrystalsAndSyntomicWindows §2.3 (its
clauses (h) and (i)), CrystalsAndSyntomicWindowsPartII §1.1 (its clause (e)) and
CrystalsAndSyntomicWindowsPartII §2.4 (its clause (5)). 2.4 needs 2.2 (Euler lifts and unit
`p`-bases), 2.3, Tau Ceti's strictly henselian local rings and, for (a), the case `𝔾_aⁿ` of the
section on Lang's theorem that CrystalsAndSyntomicWindowsPartII adds to ReductiveGroupsPartII Layer
RG2.3 as its Addition 3; of the family it uses CrystalsAndSyntomicWindows §2.3 (its clauses (h) and
(i)), CrystalsAndSyntomicWindows §3.4 (the Artin–Schreier statement), CrystalsAndSyntomicWindowsPartII
§2.4 (the Cartier statement), CrystalsAndSyntomicWindowsPartII §3.5 (its clause (e)),
AbelianDualityAndLifting §1.1 (its clause (b), dual pairs) and AbelianDualityAndLiftingPartII §1.2 (its
clause (c): a group with a universal vector extension is an abelian scheme).

## Layer 3: Coefficient systems, the window and the syntomic window comparison

### 3.5 Coefficient systems and dossiers

**(a) Presheaves on charts.** For a scheme `X`, an *étale chart* is an affine scheme `Spec R` with an
étale map to `X`, an object of Mathlib's `AlgebraicGeometry.Scheme.AffineEtale X`. A *presheaf on
charts* gives an abelian group for every chart, an abelian group (the stalk) for every geometric point
`x` of `X`, and for every lift of `x` to a chart a germ map from the group of the chart to the stalk at
`x`; restriction maps are not part of the data. It *restricts* if for every map of charts `V → U`
every section over `U` has a section over `V` with the same germs. It *has stalks* if it restricts,
every stalk element is a germ, and a section whose germ at a lift of `x` vanishes has all its germs
zero on some chart mapping to the given one through which the lift factors. It then defines an
abelian sheaf on Mathlib's small étale site of `X`, whose sections over an étale `U → X` are the
families of stalk elements over the geometric points of `U` that are, near every point, germs of a
section on a chart, and whose stalk at each geometric point is the given stalk; the presheaf is
*valid* if moreover, for every chart `U`, the map from its group to the sections of that sheaf over
`U` is bijective. Prove:
- (i) let `F′ → F → F″` be additive maps on charts and on stalks, compatible with germs, exact on
  every chart and on every stalk, injective on stalks and onto on charts; if `F′` and `F″` are valid
  and `F` restricts, `F` is valid;
- (ii) if the stalks are identified with those of a given abelian sheaf on `X_ét` and the group of every
  chart with its sections over the chart, compatibly with germs, the presheaf is valid and its sheaf
  maps to the given sheaf compatibly with these identifications;
- (iii) a presheaf is *acyclic* if it is valid and `Hⁱ` of its sheaf on `X` vanishes for `i > 0`;
  extensions as in (i) of acyclic presheaves are acyclic, and acyclicity is transported along
  isomorphisms compatible with germs;
- (iv) for `X` affine, the structure presheaf (`Γ(U, O)` on a chart `U`, the strict local ring at a
  geometric point) and, for a finite set `I`, its `I`-th power are acyclic.

**(b) Coefficient systems.** For a coordinate base `π` (2.2(b)), a *coefficient system* is a functor
`F` from probes over `π` (2.2(a)) to abelian groups; a map is a natural transformation. For an Euler
lift `Y` over `r : k → S`, 2.2(e)(i) gives an Euler lift over every étale chart of `Spec S` and
2.2(e)(ii) one over the strict localisation at every geometric point, with the maps of 2.2(c) between
them; `F.pre Y` is the presheaf on charts of `Spec S` with `F` of these lifts as groups and stalks and
`F` of these maps as germs. `F` is *valid* if `F.pre Y` is valid for every `S`, `r` and Euler lift `Y`
over `r`. Prove: a valid `F` gives an abelian sheaf on `(Spec S)_ét` for every `Y`, maps of sheaves for
maps of Euler lifts, functorially, and `F(Y) ≅` the global sections of that sheaf, naturally. A
sequence of coefficient systems is a *triple at* `Y` if it is injective, exact and onto at `Y`.
Products of valid systems are valid; in a sequence that is a triple at every probe, the middle is
valid if the outer two are; the kernel of a map of valid systems is valid, with no surjectivity
hypothesis.

**(c) Dossiers.** Over the coordinate base `GW → G` of 2.2(f), a *dossier* is a valid coefficient
system `c` with, for each `v`, a subgroup `deepᵥ` of `c(local probe v)` stable under `c(φ)`. Its
cospan has `U` the Godement complex of global sections of the sheaf of `c` on the global lift, `Lᵥ`
those on the local lifts, `resᵥ` the maps given by `ιᵥ`, `Dᵥ = deepᵥ` in degree `0` and `incᵥ` the
inclusion through `F(Y) ≅` sections; `tot` is its total complex (1.1(e)): the fibre of
`RΓ(global, c) × ∏ᵥ deepᵥ → ∏ᵥ RΓ(localᵥ, c)`. `φ` gives `Φ : tot → tot`. A map of dossiers is a map
of coefficient systems carrying `deepᵥ` into `deepᵥ`; it gives a map of `tot` commuting with `Φ`,
additively in the map. Products, projections, pairings, kernels with their inclusions and
factorisations through kernels exist, and `Hⁱ(tot(F × F′)) ≅ Hⁱ(tot F) × Hⁱ(tot F′)`.

**(d) Short exact sequences.** A sequence `F → G → K` of dossiers is *short exact* if it is a triple
at every Euler lift over a strictly henselian ring and on `deepᵥ` for each `v`. Prove: then
`tot F → tot G → tot K` is short exact in every degree; and if `f : F → G` is onto at every Euler lift
over a strictly henselian ring and on `deepᵥ`, then `ker f → F → G` is short exact.

Routes. (a) T2, the formal library's: its sheaf is built from the presheaf on the basis of charts by
its own construction of sheaves from stalks and germs. On Mathlib's site the same object is the
sheaf on the affine étale site of `X` whose sections over a chart are the families of stalk elements
that near every point are germs of a section on an affine chart, as in (a), transported by
`AlgebraicGeometry.Scheme.AffineEtale.sheafEquiv` (sheaves on the small affine étale site are
sheaves on the small étale site), with the given stalks at the points
`AlgebraicGeometry.Scheme.pointSmallEtale`; for a valid presheaf its sections over a chart are
exactly the families of germs of the elements of the chart's group. (i) With `f`, `g` on charts and
`i`, `j` on stalks: for `b` in a stalk take a chart section `c` of `F″` with germ `j b` and `d` with
`g d = c`; `b − germ(d)` is `i` of the germ of a chart section `a` of `F′`, and `f a + d`, on a
common chart, has germ `b`. If the germ at `t` of `b ∈ F(U)` is `0`, `g b` has zero germs on a chart
`V` through `t` (`F″` has stalks), so the restriction `b′` of `b` to `V` has `g b′ = 0` (`F″` valid)
and `b′ = f a` with the germ of `a` at `t` zero (`i` injective); then `a` and `b′` have zero germs
on a smaller chart (`F′`). Bijectivity: if `b` has zero germs then `g b = 0`, `b = f a`, `a` has
zero germs, so `a = 0`; for a section `s`, `j∘s` is the germs of some `c = g b`, and
`s − germs(b) = i∘a` with `a` a section of the sheaf of `F′` (`i` injective on stalks), the germs of
some `r`; `s` is the germs of `f r + b`. (ii) By transport. (iii) By the long exact sequence of the
sheaves, which are short exact on stalks; transport by a map bijective on stalks, hence on
cohomology. (iv) (ii) with the structure sheaf and (QC) (SchemeAndStackFoundations §2.10 with Tau
Ceti `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`); for the power,
(ii) with the product sheaf, whose cohomology is the product. The formal library leaves three facts
of this route unwritten: that such families form a sheaf with these stalks, that stalk maps carrying
chart germs to chart germs are maps of sheaves, and the facts used in (iii) and (iv); on Mathlib's
site the first two are the sheaf condition and stalks of the sheafification, and the third is (QC).
(b) T1 given (a). `F.pre Y` restricts: along a map of charts take `F` of the map of 2.2(c) between
the chosen lifts; germs agree by the uniqueness in 2.2(c). Maps: for a map of Euler lifts, `F` of
the maps of 2.2(c) between the strictly local lifts carries germs of chart sections to germs of
chart sections (same uniqueness); composites are checked on stalks. Global sections: the lift chosen
over the identity chart is isomorphic to `Y` by 2.2(c), so `F(Y) ≅` the group of that chart `≅` the
sections over `Spec S`, naturally by the same uniqueness. Extensions: (a)(i) at the chosen lifts,
which are probes; the triples give exactness on charts and stalks, injectivity on stalks and
surjectivity on charts; the middle restricts as above. Products: `F → F × G → G` is a triple.
Kernels: let `D` be the kernel of the map of sheaves (stalks the kernels; sections the sections of
the sheaf of `F` with germs in them); `(ker f)(chart) → D(chart)` is injective (`F` valid) and onto:
a section of `D` is the germs of some `a ∈ F(chart)`, and `f a` has zero germs, so `f a = 0` (`G`
valid); then (a)(ii). (c) T1 (definitions). (d) T1 given (a), (b): the strict localisations are
Euler lifts over strictly henselian rings (2.2(e)(ii)), so the sequences of sheaves are short exact
on stalks and their Godement complexes of global sections are short exact in each degree (1.1(e));
with the sequences of the `deepᵥ`, 1.1(e) gives the total complexes.

Status: (a) T2; (b), (d) T1 given (a); (c) T1 (definitions). (OAI26lib, EtaleCohomology/EtPre.lean:
EtAff, EtPre, Restricts, Stalks, Valid, valid_ext, valid_of_equiv; EtaleCohomology/EtPreRing.lean;
EtaleCohomology/EtPreOK.lean: OK, OK.o, OK.vector (the latter two with the class QCEt);
SyntomicCohomology/Coeff.lean: Coeff, Coeff.Hom, pre, restricts, Valid, Valid.ab, Valid.arrow,
global_secs (with the class EtIntegralBC); SyntomicCohomology/CoeffOps.lean;
SyntomicCohomology/Dossier.lean: Dossier, tot, Φ, Hom, Hom.tot, natural_Φ, tot_add, SES, SES.tot (with
the class EtIntegralBC); SyntomicCohomology/DossierOps.lean.)

*Needs:* §§1.1, 2.2; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; SchemeAndStackFoundations
§2.10; SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site);
Mathlib `AlgebraicGeometry.Scheme.AffineEtale.sheafEquiv`,
`AlgebraicGeometry.Scheme.pointSmallEtale`,
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`; Tau Ceti
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`,
`TauCeti.IsStrictlyHenselianLocalRing`.

**Checks.**
- *Valid is more than having stalks.* The presheaf on charts with group `Γ(U, ℤ) ⊕ ℤ` on a chart
  `U`, stalk `ℤ` and germs those of the first summand restricts (restrict the first summand, keep the
  second) and has stalks, and its sheaf is the constant sheaf `ℤ`; it is not valid, since `(0, 1)`
  maps to the zero section.
- *The structure presheaf on a point.* For `X = Spec k` with `k` separably closed, the charts are the
  finite products of copies of `k`, the stalk is `k`, and the structure presheaf is valid with sheaf
  `O`; its cohomology vanishes in positive degrees, as (iv) asserts, while on `X = Spec 𝔽_p` the
  presheaf `U ↦ Γ(U, ℤ/p)` of sections of the constant sheaf `ℤ/p`, with stalks `ℤ/p`, is valid by
  (ii) with `H¹ = Hom(Ẑ, ℤ/p) = ℤ/p ≠ 0`, so (iv) is special to quasi-coherent coefficients.
- *The constant presheaf is not valid.* On `X = Spec 𝔽_p`, the presheaf with group `ℤ/p` on every
  chart, stalk `ℤ/p` and the identity as every germ map restricts and has stalks, and its sheaf is the
  constant sheaf `ℤ/p`; it is not valid, since over the chart `Spec(𝔽_p × 𝔽_p)` the sheaf has sections
  `(ℤ/p)²` while the presheaf has `ℤ/p`, and over the empty chart (the zero ring) the sheaf has `0`.

### 3.6 Modules, points and the window

Let `A`, `U`, `m` be as in 2.3, `n ≥ 0` and `j ∈ ℕ`. For an end `v`, the reading of
`L_c/pⁿ` into Laurent series `Wₙ((t))` in the coordinate of the end is the injective map of
CrystalsAndSyntomicWindows §1.1(i), and the reading of `G_c/pⁿ` into `Wₙ[T, T⁻¹]` is its bijective
global form, with `read(ιᵥ g) = ιᵥ(read g)`, where the coefficient of `ιᵥ g` at `k` is that of `g`
at `k` for `v = 0` and at `−k` for `v = ∞`. The tail of order `j`, `tail(n, j) ⊆ L_c/pⁿ`, is the
subgroup of `x` whose reading has every coefficient of index `< j` equal to `0`
(CrystalsAndSyntomicWindows §1.1(k)); it is stable under `φ`.

**(a) Module coefficients.** `modules(m, n)` is the coefficient system `X ↦ M̄(X) = I → T_n`, with
maps induced by the ring maps. Prove: it is valid, and at every Euler lift its presheaf is acyclic.
`mFile(m, n, j)` is the dossier with `c = modules(m, n)` and `deepᵥ` the `x` with every coordinate in
`tail(n, j)`.

**(b) The window.** Write `F = mFile(m, n, j)`.
- (i) If `j > 0`, `Hⁱ(tot F) = 0` for `i ≠ 1`.
- (ii) The connecting map `δ : ∏ᵥ M̄(localᵥ) → H¹(tot F)` (of the fibre of 1.1(e), through `H⁰` of the
  local complexes) is onto, and `δ y = 0` if and only if there is `g ∈ M̄(global)` with
  `yᵥ − ιᵥ g ∈ deepᵥ` for both `v`.
- (iii) Let `Slot(I, n, j)` be the group of functions `I × (−j, j) → Wₙ` (integers strictly between
  `−j` and `j`) and `read_j(y)(i, k) = (coefficient k of the reading of y_0(i)) − (coefficient −k of
  the reading of y_∞(i))`, coordinatewise the projection of CrystalsAndSyntomicWindows §1.1(k). There
  is exactly one additive isomorphism `window : H¹(tot F) → Slot(I, n, j)` with
  `window∘δ = read_j`.
- (iv) `window(Φ x)(i, k) = φ_W(window(x)(i, k))`.
- (v) *The rule.* Let `f` be an endomorphism of `F`, `P` an `I × I` matrix over `GW` and `D : I → ℕ`
  such that at every local probe `f(class of a)_i = class of D_i·a_i − Σ_k ιᵥ(c(P_ik))·σ(a_k)`. Let
  `b ∈ ℕ` with every `P_ik` of support `b` (CrystalsAndSyntomicWindows §1.1(j): modulo `p^e` its
  coefficients vanish at indices of absolute value `> b·e`, for every `e`) and `b·n ≤ j`. Then the
  endomorphism `h` of `Slot(I, n, j)` with `h∘window = window∘H¹(f)` satisfies
  `h(x)(i, l) = D_i·x(i, l) − Σ_k Σ_(l′ ∈ (−j, j)) z(P_ik coefficient at l − p·l′)·a_W(x(k, l′))`.

**(c) Point coefficients.** `points(A)` is `X ↦ A(X.r)`, the points of `A` over `S` through `r`.
Prove: it is valid, and at an Euler lift over `r` its sheaf is `A_r`
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2). For a condition `d`, `pointFile(d)` is the
dossier with `c = points(A)` and `deepᵥ = geoᵥ` of `d`. There is a map
`cmp : tot(pointFile d) → geo` of the frame of `d` (1.1(h)) with `Φ∘cmp = cmp∘Φ`, and `cmp` is a
quasi-isomorphism.

**(d) The window comparison relation.** For a finite set `I`, matrices `P, V : I × I → (ℤ → ℤ_p)` of
coefficient sequences, weights `w : I → ℕ`, `n, m ∈ ℕ`, a complex `X` and an endomorphism `Φ` of `X`,
*WinCmp* holds if there are: a square (2.3(b)) with `T = Slot(I, n, m)` and
`B = Slot(I, n, ⌊m/2⌋)` whose top `h` satisfies the rule
`h(x)(i, l) = w_i·x(i, l) − Σ_(i′) Σ_(l′ ∈ (−m, m)) z(P_ii′(l − p·l′))·a_W(x(i′, l′))` and whose
bottom satisfies the same rule with `V`, weights `1` and `l′ ∈ (−⌊m/2⌋, ⌊m/2⌋)`; an endomorphism of
the square acting on both `T` and `B` by `φ_W = a_W⁻¹` in each coordinate; and for every `i` an
additive isomorphism `e : Hⁱ(X) → H^(i−1)` of the square's complex with
`e∘Hⁱ(Φ) = H^(i−1)(endomorphism)∘e`. The left and right arrows of the square are only asserted to
exist.

Routes. (a) T1 given 3.5(a): by induction on `n` along `0 → M̄_n → M̄_(n+1) → (I → S) → 0` (first map
`x ↦ p·x` on representatives, second the reduction `ν`), a triple at every probe: injective since
`p^(n+1) | p x` implies `pⁿ | x` (`p` regular), exact since `ker ν = p·M`, onto since `ρ` is; the case
`n = 0` is the zero system, and the quotient is the `I`-th power of the structure presheaf
(3.5(a)(iii), (iv)). The tails: the reading of `φ x` is `φ_W` applied to the coefficients of the
reading of `x`, so orders are kept. (b) T1. (i) In the long exact sequence
`⋯ → H^(i−1)(∏ L) → Hⁱ(tot) → Hⁱ(U × ∏ D) → Hⁱ(∏ L) → ⋯` the groups `H^q(U)` and `H^q(Lᵥ)` vanish for
`q ≠ 0` by (a) (and in negative degrees), and `Dᵥ` sits in degree `0`; so `Hⁱ(tot) = 0` for
`i ∉ {0, 1}`, and for `i = 0` the map `H⁰(U × ∏ D) → H⁰(∏ L)`, `(g, e) ↦ (ιᵥ g − eᵥ)`, is injective:
if `ιᵥ g ∈ deepᵥ` for both `v` then the reading of `g`, a Laurent polynomial over `Wₙ`, has coefficient
`0` at every `k ≤ 0` (order `≥ j > k` at `0`) and at every `k ≥ 0` (`−k ≤ 0 < j` at `∞`), so `g = 0`
and then `e = 0`. (ii) `H¹(U × ∏ D) = 0` gives `δ` onto; `δ y = 0` iff `y = (ιᵥ g − eᵥ)` with
`eᵥ ∈ deepᵥ`. (iii) CrystalsAndSyntomicWindows §1.1(k)(i), (ii), written out: `read_j` kills `ι g`
(coefficient `k` of `g` minus coefficient `k` of `g`) and the deep pairs (coefficients `k < j` at `0`
and `−k < j` at `∞` vanish for `k ∈ (−j, j)`). Conversely if `read_j y = 0`, put `g_k` = coefficient
`k` of the reading of `y_0` for `k < 0` and coefficient `−k` of the reading of `y_∞` for `k ≥ 0`
(finitely many nonzero, the series being bounded below); then the reading of `y_0 − ι_0 g` vanishes
below `j` (for `0 ≤ k < j` use `read_j y(k) = 0`) and that of `y_∞ − ι_∞ g` vanishes below `j` (for
`0 < k < j` use `read_j y(−k) = 0`); `g` comes from `G_c/pⁿ` by bijectivity of the reading. `read_j` is
onto: take the polynomial `Σ_k x_k T^k` at `0` and `0` at `∞`. So `read_j` and `δ` are onto with the
same kernel, and `window` exists and is unique. (iv) `Φ∘δ = δ∘φ` by naturality of the fibre, and
`read_j(φ y) = φ_W∘read_j(y)` coefficientwise. (v) By (ii)–(iii) and additivity it suffices
(CrystalsAndSyntomicWindows §1.1(k)(iii), written out) that for a Laurent polynomial `e` over `Wₙ`
whose images at both ends have order `≥ −j` and any `y`,
`read_j(ιᵥ e·σ(yᵥ))(l) = Σ_(l′) e_(l − p l′)·a_W(read_j(y)(l′))`, with `σ` acting by `t ↦ t^p` and
`a_W` on coefficients. Write `y = y′ + ι g + t` with `y′ = (Σ_(l′) read_j(y)(l′) t^(l′), 0)` and `t` of
order `≥ j` at both ends (by (iii) applied to `y − y′`). Then `ιᵥ e·σ(ιᵥ g) = ιᵥ(e·σ g)` is killed by
`read_j`; `e·σ(tᵥ)` has order `≥ −j + p·j ≥ j` because `(p − 2)·j ≥ 0`, so it is killed; and on `y′`
the coefficient of `e·σ(Σ y′_(l′) t^(l′))` at `l` is `Σ_(l′) e_(l − p l′)·a_W(y′_(l′))`, the end `∞`
contributing `0`. For `e` the reading of `c(P_ik)` modulo `pⁿ`, its coefficient at `m` is `z` of the
coefficient of `P_ik` at `m`, which vanishes for `|m| > b·n`, so its order at both ends is
`≥ −b·n ≥ −j` by `b·n ≤ j`. (c) T2: validity by 3.5(a)(ii), the stalks at strict localisations being
the points of `A` over the strict local rings (DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2(a)); `cmp` is the map of total complexes of the map of cospans given by these identifications on
`U` and `Lᵥ` and the identity on `Dᵥ`, so it is a quasi-isomorphism by the five lemma on the long
exact sequences of the fibres; `Φ∘cmp = cmp∘Φ` since the maps commute with `φ`. (d) A definition.

Counterparts. The form over `Wₙ` with tails and the rule are stated here; SchemeAndStackFoundations
§2.6's top-degree computation of `Hⁿ(ℙⁿ, O(d))` by Laurent monomials and SchemeAndStackFoundations
§2.2's Čech computation of quasi-coherent cohomology have the same two-chart shape.

Status: (a) T1 given 3.5(a); (b) T1; (c) T2; (d) T1 (definition). (OAI26lib,
SyntomicCohomology/Modules.lean: modules, reduction, triple, valid, mFile;
SyntomicCohomology/ModuleWindow.lean: δ, surj_δ, vanish, acyclic, concentrated, read, read_surjective,
existsWindow, window, window_δ, window_Φ, formula, rule; LaurentSeries/Window.lean: readG, readL,
readL_injective, readG_bijective, readL_ι, readL_φ, ltail, ltail_φ, proj, proj_surjective,
proj_eq_zero, eq_zero_of_ltail, proj_φ, proj_mul_σ; LaurentSeries/Bound.lean for supports;
LaurentSeries/WDefs.lean: win, Wn, aWn, φWn, zWn; SyntomicCohomology/PointCoeff.lean: points, valid,
pointFile, cmp, cmp_Φ, cmp_qiso (with the class EtIntegralBC); DworkTrace/WinCmp.lean: Slot,
Slot.Rule, WinCmp. The modules and window files use the classes EtIntegralBC and QCEt.)

*Needs:* §§1.1, 2.2, 2.3, 3.5; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; Mathlib
`WittVector`, `LaurentSeries`, `PadicInt`; and the sections of CrystalsAndSyntomicWindows that the
Dependencies of this layer list for this section.

**Checks.**
- *The window at depth one.* For `n = 1` and `j = 1` the window `(−1, 1)` is `{0}` and
  `Slot(I, 1, 1) = k^I` (`W₁ = k`); in one coordinate, `window` sends the class of `(y_0, y_∞)` to
  the constant coefficient of `y_0` minus that of `y_∞`: the polar parts at the two ends are
  absorbed by Laurent polynomials, and only the difference of the constants survives, as for
  `H¹(ℙ¹, O(−2)) ≅ k`.
- *`j > 0` is needed in (i).* Take `j = 0`, `n > 0` and `I` nonempty, and let `g` be the constant `1`
  in one coordinate and `0` in the others. Then `ι_0(g)` and `ι_∞(g)` lie in the tail of order `0` (no
  coefficient of negative index), so `(g, (ι_0 g, ι_∞ g))` lies in the kernel of
  `H⁰(U × ∏ D) → H⁰(∏ L)`, `(g, e) ↦ (ιᵥ g − eᵥ)`, which is `H⁰(tot F)` as `H^(−1)(∏ L) = 0`; it is
  nonzero because the reading of `g` has the coefficient `1 ≠ 0` of `Wₙ`. For `n = 0` or `I = ∅`
  the module coefficient system of (a), the total complex of `mFile(m, n, j)` and `Slot(I, n, j)`
  are `0` (`T_0 = 0`, `W₀ = 0`), and the conclusion of (i) holds at `j = 0` too; the point
  coefficients of (c), `X ↦ A(X.r)`, do not depend on `n` and need not vanish.
- *The rule at `p = 2`.* For `n = 1`, `j = 2`, `D = 0` and `P` the scalar matrix `−T` (support `1`,
  `1·1 ≤ 2`), `f` acts in each coordinate by `a ↦ ιᵥ(T)·σ(a)`, and the rule gives, in one
  coordinate, in the window coordinates `l = −1, 0, 1` of `W₁^3`,
  `h(x) = (a_W(x(−1)), 0, a_W(x(0)))` (the pairs with `l − 2l′ = 1` are `(1, 0)` and `(−1, −1)`).
  Directly: `y = (Σ x(l′) t^(l′), 0)` has `T·σ(y_0) = Σ a_W(x(l′)) t^(2l′+1)`, with exponents
  `−1, 1, 3`, whose projection is the same. For `x = (0, 1, 0)` this is `(0, 0, 1)`, the Check of
  CrystalsAndSyntomicWindows §1.1(k). A rule with `φ_W` in place of `a_W` would give `φ_W(x(0))`,
  which differs from `a_W(x(0)) = x(0)^2` as soon as `x(0) ∉ 𝔽_4`.
- *WinCmp for the empty index set.* For `I = ∅`, `Slot(∅, n, m) = 0`, the square's complex is `0`,
  and WinCmp holds exactly when `X` is acyclic.

### 3.7 Tails, spans and the comparison

Let `A`, `U`, `m`, `c` be as in 2.3, `d` a condition on `A` (1.1(g)), `n, j ∈ ℕ`, and `Q̄ᵥ`, `M̄ᵥ` the
groups of 2.3 at the local probe `v` (`L_c` over `Lᵍᵥ`). A *tail vector of depth* `j` is an element of
`M̄ᵥ` with every coordinate in `tail(n, j)`.

**(a) Tails.** A *tail side* at `v` with deep subgroup `E ⊆ A(tipᵍᵥ)` is a subgroup `B ⊆ Q̄ᵥ` such
that: `bot̄` maps the tail vectors of depth `⌊j/2⌋` bijectively onto themselves; the map of `Q̄ᵥ`
induced by `φ` maps `B` into `B`; `ins̄ x ∈ B` if and only if `x` is a tail vector of depth `j`;
`point̄` maps `B` into and onto `E`; `θ̄` maps `B` into the tail vectors of depth `⌊j/2⌋`; `d̄` maps `B`
into and onto the tail vectors of depth `j`; and for `q ∈ B` with `d̄ q = 0` there is `a ∈ E` with
`liftP a = q`. The *tail hypothesis* `Tail(c, d, n, j)` holds if at both ends there is a tail side with
`E = geoᵥ` of `d`. Only the geometric half of `d` enters; soundness is not assumed.

**(b) Spans.** `Q̄` is a coefficient system (`X ↦ Q̄(X)`, with the maps induced by maps of probes), and
`modules(m, n) → Q̄ → points(A)` (`ins̄`, `point̄`) is a triple at every probe (2.3(a)). Given tail
sides `W`, the dossier `Q_W` has `c = Q̄` (valid by 3.5(b), an extension of valid systems) and
`deepᵥ = Bᵥ`. With `T = mFile(m, n, j)` and `B = mFile(m, n, ⌊j/2⌋)` there are maps of dossiers
`ins : T → Q_W`, `point : Q_W → pointFile(d)`, `lift : pointFile(d) → Q_W` (from `liftP`) with
`point∘lift = pⁿ`, `d̄ : Q_W → T`, `θ̄ : Q_W → B`, `bot̄ : B → B`, `∇̄ : T → B`, `top = d̄∘ins`,
`left = θ̄∘ins` with `∇̄∘top = bot̄∘left`, `diff : T × B → B`, `(y, z) ↦ ∇̄ y − bot̄ z`,
`Z = ker diff` and `pair = (d̄, θ̄) : Q_W → Z`.

**(c) Exactness.** (i) `T → Q_W → pointFile(d)` is a short exact sequence of dossiers. (ii)
`Z → T × B → B` is short exact. (iii) If the Cartier, Artin–Schreier and restricted Verschiebung
statements hold, in the generality of their homes as in 2.4 (the route uses them at the data of each
Euler lift over a strictly henselian ring), and `A` has a dual pair, `pointFile(d) → Q_W → Z` (`lift`,
`pair`) is short exact.

**(d) Homological algebra.** The two lemmas of 0.8(f) for complexes of abelian groups: (i) for short
exact sequences `A → Q → Z` (maps `i`, `j`) and `T → Q → P` (maps `k`, `l`) of complexes,
`κ = l∘i`, and endomorphisms `a, t, q, z, b` of `A, T, Q, Z, P` commuting with `i, j, k, l`, in every
degree `H` of the map induced by `(a, b)` on the fibre of `κ` matches `H` of the map induced by
`(t, z)` on the fibre of `j∘k : T → Z`; (ii) for `α : T → Z` and a short exact sequence `Z → M → B`
(maps `β`, `γ`) with compatible endomorphisms, `T`, `M`, `B` with cohomology only in degree `1`, and a
complex `N` concentrated in degrees `0, 1, 2` with an endomorphism `ν` and isomorphisms
`H¹(T) ≅ N⁰`, `H¹(M) ≅ N¹`, `H¹(B) ≅ N²` compatible with the endomorphisms and carrying
`H¹(β)∘H¹(α)` and `H¹(γ)` to the differentials of `N`, for every `i`, `Hⁱ` of the map induced by
`(t, z)` on the fibre of `α` matches `H^(i−1)(ν)`.

**(e) The syntomic window comparison, the class (headline).** For every prime `p`, all commutative
groups `A` and `B` over `Spec G` with a class `𝒫` making them a dual pair (AbelianDualityAndLifting
§1.1(b)), every universal vector extension `U` of `A`, every model `m` over `GW`
(AbelianDualityAndLiftingPartII §3.5(e)) and every package `c` of `m`
(CrystalsAndSyntomicWindowsPartIV §3.4(e)), there is `C ∈ ℕ` such that for all `n > 0`, all `j` with
`C·n ≤ j` and every condition `d` on `A` with `Tail(c, d, n, j)`, WinCmp (3.6(d)) holds for the
coefficient sequences (in `ℤ_p`) of the matrices `P` and `V` of `c` at the identity point with
`σGW`, the weights `p` on `I_Lie` and `1` on `I_vec`, `n`, `j`, the complex `geo ⫽ pⁿ` of the frame of
`d` and its endomorphism `Φ ⫽ pⁿ`. `C` depends on the pair, `U`, `m` and `c` only, and `d` comes last.

**(f) The instance.** The Cartier and restricted Verschiebung statements
(CrystalsAndSyntomicWindowsPartII §§2.4 and 3.5(e)) and the Artin–Schreier statement
(CrystalsAndSyntomicWindows §3.4), with integral base change and (QC), give the comparison with
`C = a + 2b + 2`, where `a` and `b` bound the supports of all entries of `P` and `V`
(CrystalsAndSyntomicWindows §1.1(j)).

**(g) The comparison, general form.** For every `(p, A, B, 𝒫, U, m, c)` as in (e), the conclusion of
(e) holds with `C = a + 2b + 2`, `a` and `b` supports of all entries of `P` and `V`. This is (f) with
its five inputs supplied by their homes: the Cartier statement is a theorem of
CrystalsAndSyntomicWindowsPartII §2.4, the restricted Verschiebung statement of
CrystalsAndSyntomicWindowsPartII §3.5(e), the Artin–Schreier statement of CrystalsAndSyntomicWindows
§3.4 (there given the degree of Verschiebung, AbelianDualityAndLifting §3.5(c)), integral base change
of SchemeAndStackFoundations §2.11 and of the section on étale direct images along integral morphisms
of SchemeAndStackFoundations Layer 2 (or, avoiding it, 2.2(h) in
place of 2.2(e)(ii)), and (QC) of SchemeAndStackFoundations §2.10 with Tau Ceti. It is the content of
the formal library's closed term of the class.

Routes. (a), (b) T1 (definitions); the maps of (b) preserve the deep subgroups by the fields of (a):
`∇̄` maps deep into deep because a tail vector `y` of depth `j` is `d̄ q` with `q ∈ B`, and
`∇̄ d̄ q = bot̄ θ̄ q`; `lift` does because `a ∈ geoᵥ` is `point̄ q` with `q ∈ B` and
`liftP(point̄ q) = pⁿ q`. (c) T1 given 2.4 and 3.5(d): (i) on probes by 2.3(a); on deep, `ins̄` is
injective, exactness by the `ins̄` field and 2.3(a), onto by the `point̄` field. (ii) At Euler lifts
over strictly henselian rings `bot̄` is onto (2.4(e)(i)), so `diff` is onto (`(0, b′)` with
`bot̄ b′ = −b`); on deep by the bijectivity of `bot̄` on tail vectors; then 3.5(d). (iii) At an
Euler lift over a strictly henselian `S`, with its own unit `p`-basis and derivation condition,
2.4(e)(ii)–(iv); on deep: `lift` injective by 2.4(e)(ii) at the local lift, exactness by the last
field of (a), and `pair` onto: for `(y, b) ∈ Z` with deep coordinates choose `q ∈ B` with
`d̄ q = y`; then `bot̄ θ̄ q = ∇̄ y = bot̄ b` with `θ̄ q` and `b` tail vectors of depth `⌊j/2⌋`,
where `bot̄` is injective, so `θ̄ q = b`. (d) T1: 0.8(f) for `𝒜` the abelian groups. (e) The
statement. (f) T1 given (c), (d) and 3.6(c), for `j ≥ 2`, `a·n ≤ j` and `b·n ≤ ⌊j/2⌋`: (1) `cmp`
(3.6(c)) is a quasi-isomorphism commuting with `Φ`, so it induces a quasi-isomorphism of the fibres
of `pⁿ` (five lemma), and `Hⁱ(Φ ⫽ pⁿ)` matches `Hⁱ` of the endomorphism of the fibre of `pⁿ` on
`tot(pointFile d)`. (2) (d)(i) with `A = tot pointFile(d)`, `Q = tot Q_W`, `Z = tot Z` from
(c)(iii), `T = tot T` and `P = tot pointFile(d)` from (c)(i), and `κ = point∘lift = pⁿ`, the
endomorphisms `Φ`: the fibre of `pⁿ` matches the fibre of `pair∘ins : tot T → tot Z`. (3) (d)(ii)
with `α = pair∘ins`, `β`, `γ` from (c)(ii), `M = T × B`, the cohomology in degree `1` only by
3.6(b)(i) (`j > 0` and `⌊j/2⌋ > 0`), and `N` the complex of the square on `Slot(I, n, j)` and
`Slot(I, n, ⌊j/2⌋)` whose arrows are `H¹` of `top`, `left`, `right`, `bot` transported by the
windows of 3.6(b)(iii) (and `Hⁱ(tot(T × B)) ≅ Hⁱ(tot T) × Hⁱ(tot B)`, 3.5(c)); the compatibility
with the differentials holds because `pair` followed by the inclusion of `Z` is `(d̄, θ̄)` and
`diff = ∇̄∘pr₁ − bot̄∘pr₂`. (4) The endomorphism of the square is `φ_W` coordinatewise by
3.6(b)(iv); the top rule is 3.6(b)(v) with `f = top`, `D` the weights, the matrix `P` (whose image
at the local probe is `P` at the identity point, by naturality of `P` along base to local) and
`b = a`; the bottom rule is 3.6(b)(v) at depth `⌊j/2⌋` with `f = bot̄`, `D = 1` and `V`. Side
conditions, written out: CrystalsAndSyntomicWindows §1.1(j) gives `a`, `b` with every entry of `P`
of support `a` and of `V` of support `b`; put `C = a + 2b + 2`; for `n > 0` and
`j ≥ (a + 2b + 2)·n`: `j ≥ 2n ≥ 2`; `a·n ≤ (a + 2b + 2)·n ≤ j`; `2·b·n ≤ j`, so `b·n ≤ ⌊j/2⌋` (`b·n`
is an integer at most `j/2`); and `⌊j/2⌋ ≥ 1`. (g) T1 given (f) and its five homes, with 2.2(h) in
place of the route of 2.2(e)(ii) where integral base change is to be avoided.

Status: (a)–(c) T1 as stated; (d) T1; (e) the statement, which the collection's Lean development
proves by a closed term, the instance applied to its closed terms of the five classes; (f) T1 given
(c), (d) and 3.6(c); (g) T1 given (f). (OAI26lib, SyntomicCohomology/Tail.lean: mtail, TailSide, Tail;
SyntomicCohomology/Span.lean: middle, triple, Span, Q, ins, point, ses_point, lift, point_lift, T, B,
TB, bot, right, top, left, comm, diff, Z, pair, diff_surj, diff_surj_deep, pair_exact_deep,
pair_surj_deep; SyntomicCohomology/SpanExact.lean: ses_diff, ses_pair (with the classes Cartier, AS,
RestrictedV); SyntomicCohomology/ComplexCalc.lean: Match, kernel_cmp, exchange, present, Shape,
total; SyntomicCohomology/ComparisonStatement.lean: the class Comparison;
SyntomicCohomology/Comparison.lean: sq, phi, rule_top, rule_bot, shape, match_mf, matched,
conclusion, and the instance with the class arguments Cartier, AS, RestrictedV, EtIntegralBC and
QCEt; Assembly/BirchSwinnertonDyer.lean: the closed term Syn.Comparison.functionBSD.)

*What the formal library says about Kato and Trihan.* The docstring of the formal library's instance
says that it is used in place of the syntomic comparison part of the work of Kato and Trihan [KT03].
The manuscript cites that work for the rank formula and the leading-coefficient formula when one
primary part of `Ш` is finite (OAI26TCD, §1.1, p. 2) and for its general conditional theorem
(OAI26TCD, §13.2, p. 63), and in §13.4 (pp. 69–70) obtains its identity from its equation (13.4)
and a lemma, without passing through the leading-coefficient formula.
DivisorClassesOnSurfacesOverFiniteFields §5.3 states the theorem of Kato and Trihan, and
PurityForFlatCohomology §2.1 states a key formula of this kind over perfect schemes; the torus
`Spec G` is not perfect.

*What this roadmap does not compare.* The formal library's complexes and étale sheaves are its own;
this roadmap states 1.1 and Layer 3 on Mathlib's cochain complexes and small étale site, so no bridge
between the two enters. `Q̄` is not compared here with a syntomic or crystalline object: what would
identify it is an isomorphism of the coefficient system `Q̄` on Euler lifts with the sections of a
syntomic or crystalline sheaf of `A` modulo `pⁿ`, compatible with `ins̄` and `point̄`. `geo` of the
frame of `d` is not compared with flat cohomology of `A[pⁿ]`: what would identify `geo ⫽ pⁿ` is an
isomorphism, natural in `d`, with a compactly supported flat cohomology complex of `A[pⁿ]` over
`Spec Gᵍ` with the local conditions of `d`. The manuscript works instead with the subsheaf of sections
with trivial reduction, which has a filtration with coherent graded pieces, and so needs no finer
topology than Zariski's (OAI26TCD, §13.3.1, pp. 68–69, after Definition 13.10); here the
corresponding step for the module coefficients of 3.6(a) is (QC).

*Needs:* §§0.8, 1.1, 2.2, 2.3, 2.4, 3.5, 3.6; SchemeAndStackFoundations §§2.10 and 2.11;
SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms); Tau
Ceti `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`; and the sections of
AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII and CrystalsAndSyntomicWindowsPartIV that the Dependencies of this
layer list for this section.

**Checks.**
- *The constant.* For `a = 0`, `b = 1` the constant `a + 2b + 2 = 4` gives, at `n = 1`, `j ≥ 4` and
  `⌊j/2⌋ ≥ 2 ≥ b·n`. The choice `C = a + b = 1` would allow `j = 1`, where `⌊j/2⌋ = 0 < b·n = 1` and
  the bottom window `(0, 0)` is empty. For `a = 0`, `b = 3` and `n = 1` the choice
  `C = a + b + 2 = 5` would allow `j = 5`, where `⌊j/2⌋ = 2 < b·n = 3`, while `a + 2b + 2 = 8` gives
  `⌊j/2⌋ ≥ 4 ≥ 3`. For `a = b = 0` the choice `C = a + 2b = 0` would allow `j = 0`,
  where 3.6(b)(i) fails (its second Check), and `C = a + 2b + 1 = 1` would allow `j = 1`, where the
  bottom depth `⌊j/2⌋` is `0`. So both the `2b` and the `+ 2` are used.
- *Degrees.* For `T`, `M`, `B` with cohomology in degree `1` only, `fibre α` has cohomology in degrees
  `1, 2, 3`: `H¹ = ker H¹(α)`, `H² = H¹(Z)/im H¹(α)`, `H³ = H²(Z) = coker H¹(γ)`; and `N` has
  `H⁰ = ker d⁰ = ker H¹(α)` (`H¹(β)` injective), `H¹ = ker H¹(γ)/im d⁰` and `H² = coker H¹(γ)`, which
  is the shift by one in WinCmp.
- *The zero group.* For `A = 0` (so `I = ∅`), every condition is `0`, `geo = 0`, `Slot = 0`, and the
  comparison holds with every `C`.
- *Only the geometric half.* Two conditions with the same `geoᵥ` and different `arᵥ` have the same
  tail hypothesis and the same `geo`, so (e) says the same of both.

### Examples

- The window of 3.6(b) uses the model only through its index set `I`:
  `H¹(tot mFile(m, n, j)) ≅ Slot(I, n, j)` for `j > 0`, which for `n = 1` and `j = 1` is `k` in each
  coordinate, `k^I` in all. For `A = 0` the index set is empty and the window is `0`.
- For `P` and `V` Laurent polynomials of degree at most `a` and `b` in absolute value, the supports of
  CrystalsAndSyntomicWindows §1.1(j) are `a` and `b`, and the comparison holds for `j ≥ (a + 2b + 2)·n`.

### Dependencies

3.5 needs 1.1 (cospans, Godement complexes and their exactness), 2.2 (Euler lifts over charts and
strict localisations, rigidity), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2,
SchemeAndStackFoundations §2.10, SchemeAndStackFoundations Layer 2 (its section on Godement cochains on
the small étale site), Mathlib's affine étale site and Tau Ceti's strictly henselian local rings. 3.6
needs 1.1, 2.2, 2.3, 3.5 and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (its clause (a),
stalks); of the family it uses CrystalsAndSyntomicWindows §1.1 (its clauses (d), (f), (i), (j) and
(k): Laurent coefficients in `ℤ_p`, readings, supports, tails and the window projection with its
rule). 3.7 needs 0.8 (its clause (f)), 1.1, 2.2 (the local probes, and for (g) its
clauses (e)(ii) and (h)), 2.3, 2.4, 3.5 and 3.6 and, for (g),
SchemeAndStackFoundations §§2.10 and 2.11 and SchemeAndStackFoundations Layer 2 (its section on étale
direct images along integral morphisms); of the family it uses AbelianDualityAndLifting §1.1 (its
clause (b)), AbelianDualityAndLiftingPartII §3.5 (its clause (e)), CrystalsAndSyntomicWindows §1.1
(its clauses (d) and (j)), CrystalsAndSyntomicWindows §3.4 (the Artin–Schreier statement),
CrystalsAndSyntomicWindowsPartII §2.4 (the Cartier statement), CrystalsAndSyntomicWindowsPartII §3.5
(its clause (e)) and CrystalsAndSyntomicWindowsPartIV §3.4 (its clause (e)).

## Downstream consumers

- CrystalsAndSyntomicWindowsPartVII: conditions (1.1(g)), whose deep conditions are conditions in this
  sense; probes and the local probes with their Frobenius (2.2(a), (f)), its sea probe being a probe of
  2.2; the lift torsor, squares and the square of a probe (2.3, 2.3(b), (c)); the tails of 3.6; tail
  sides and the tail hypothesis (3.7(a)), which its headline proves for the deep conditions, so that
  3.7(e) applies to them.
- FunctionFieldLeadingTerms: frames and Selmer complexes (1.1, clauses (a) and (c)–(i)).
- FunctionFieldLeadingTermsPartII: 1.1(a)–(c) and (g)–(j), the low-degree sequence for a cospan among
  them, used as stated.
- FunctionFieldLeadingTermsPartIII: frames and the cup product (1.1(a), (b)), squares (2.3(b)), the
  window and WinCmp (3.6(b), (d)) and the comparison (3.7(e), through its general form 3.7(g)).
- FunctionFieldLeadingTermsPartIV: the exactness of Godement complexes (1.1(e)) and the comparison
  (3.7(e), (g)).
- AbelianDualityOnTori: the fibre and the sign of its connecting map, frames, maps of frames, banks,
  cospans, pockets, conditions and the compact frame (1.1, opening and clauses (a)–(c), (e)–(g), (i)).
- AbelianDualityOnToriPartII: pockets and the pocket of a group (1.1(e), (f)).

Through FunctionFieldLeadingTerms the family reaches the joints of the formal route that
DivisorClassesOnSurfacesOverFiniteFields §10.7 describes.

## Scope and ownership

This roadmap owns: frames, their Weil complexes, goodness, its criterion and the cup product, in an
abelian category and for abelian groups (0.8, 1.1(a)–(d), (k)); banks, cospans, pockets, the pocket of
a commutative group over the punctured line, conditions at the two ends, the frame of a condition, the
compact frame and the low-degree sequence (1.1(e)–(j)); probes, coordinate bases and Euler lifts with
their rigidity and their étale, strictly local and ind-étale existence (2.2); the lift torsor modulo
`pⁿ`, squares and the square of a probe (2.3); the local syntomic resolution (2.4); presheaves on
affine étale charts, coefficient systems and dossiers (3.5); the module and point coefficients, the
window and its rule, and the predicate WinCmp (3.6); tails, spans, the two lemmas on fibres in the
form used, and the syntomic window comparison with its instance and its general form (3.7). The
generic mapping-fibre form of a Selmer complex of a cospan of complexes is owned here; Selmer complexes
of Galois cochains are SelmerIwasawaCohomology §2.21's.

Already in the libraries and cited in 0.8(a), not stated here: the fibre of a map of complexes
(Mathlib's `CochainComplex.mappingCocone`), its relative coordinates `(x, y)` with differential
`(dx, f x − dy)` for complexes of modules, the sign `y ↦ (0, −y)` of its connecting map, and the map
of fibres of a commutative square with its compatibility with the projections and with composition
(Tau Ceti `CochainComplex.mappingCocone.relativeCoordinates`,
`CochainComplex.mappingCocone.liftCycles_homologyπ_shiftMap_triangle_mor₃`,
`CochainComplex.mappingCocone.mapOfHomotopy`); the criterion that a map is a quasi-isomorphism exactly
when its cone is acyclic (Tau Ceti `CochainComplex.quasiIso_iff_acyclic_mappingCone`); and the frames of
a Frobenius lift (Tau Ceti `TauCeti.DisplayFrame.ofFrobeniusLift`), cited in 2.2(a).

It leaves to named roadmaps:
- CrystalsAndSyntomicWindows: the rings of the punctured line and their maps, readings into Laurent
  series, supports, tails and the window projection with its multiplication rule (§1.1), `pc` and `ṽ`
  (§2.3) and the Artin–Schreier statement (§3.4);
- CrystalsAndSyntomicWindowsPartII: `dlog` (§1.1), unit `p`-bases with their Euler derivation and
  their stability, adic lifts and the Laurent examples (§1.2), the Cartier statement and the map `ψ`
  (§2.4), the restricted Verschiebung statement (§3.5(e)), and Lang's theorem over a strictly henselian
  ring, which it adds to ReductiveGroupsPartII Layer RG2.3 as its Addition 3;
- CrystalsAndSyntomicWindowsPartIII: the convention of good test rings;
- CrystalsAndSyntomicWindowsPartIV: models with their index sets (§2.3(c)), the display matrix over the
  frame of a Frobenius lift (§3.4(d)), and packages of a model, their laws and the three-term complex
  (§3.4(e));
- AbelianDualityAndLifting (commutative groups over a base and dual pairs, §1.1),
  AbelianDualityAndLiftingPartII (weak completeness, universal vector extensions and models, §§1.1,
  1.2, 3.5) and NeronModelsAndHeights (the Laurent rings and end maps, §1.1);
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII: the étale sheaf of a commutative group scheme
  (§1.2), and, through the section it adds to GaloisActionOnEtaleCohomology Layer 2 (the Frobenius
  fibre sequence over a finite field), the goodness of étale frames over a finite field, which this
  roadmap does not state;
- SchemeAndStackFoundations: Godement cochains on the small étale site and étale direct images along
  integral morphisms (the two sections RankGapsOnThickCrosses adds to its Layer 2), finite pushforward
  (§2.11) and the comparison of quasi-coherent cohomology across topologies (§2.10);
- HabiroRings: lifting étale algebras along any quotient and completing the lift (§§0.2, 0.4).

This roadmap does not prove the tail hypothesis for particular families of conditions, and does not
treat the arithmetic of sound conditions, heights at the ends or volumes; the roadmaps that use 3.7
for those are listed under Downstream consumers above.

Comparisons only, not used: SelmerIwasawaCohomology §2.21 and ArithmeticGaloisDuality §D7.7 (Selmer
complexes of Galois cochains as mapping fibres); PurityForFlatCohomology §2.1 (the crystalline key
formula over perfect schemes); DivisorClassesOnSurfacesOverFiniteFields §5.3 (the theorem of Kato and
Trihan, whose syntomic step the formal library's instance replaces); SchemeAndStackFoundations §§2.2
and 2.6 (two-chart computations of the same shape as the window);
NeronModelsAndSemistableAbelianVarietiesPartII §1.9 (the lifting of étale algebras of HabiroRings §0.2,
as one step of its route). The comparison is stated over the torus over `𝔽_p` only: the window uses the
two ends of `𝔾_m` and the Laurent structure of `G_c` and `L_c`.

## Exact supplier contracts

### From Mathlib

- `CochainComplex`, `AddCommGrpCat`, `QuasiIso`: complexes of abelian groups and quasi-isomorphisms.
- `CochainComplex.mappingCocone`, `CochainComplex.mappingCocone.fst`,
  `CochainComplex.mappingCocone.snd`, `CochainComplex.mappingCocone.lift`: the mapping cocone, which is
  the fibre of 0.8(a), its projection to the source, its second coordinate (a cochain of degree `−1`)
  and its maps in.
- `CochainComplex.mappingCocone.triangle`: the triangle `fibre f → X → Y → (fibre f)[1]`, whose third
  map induces on cohomology the connecting map `δ` of 0.8(a) (`fibreδ`).
- `CochainComplex.mappingCone.map`: the map of mapping cones induced by a commutative square, whose
  shift by `−1` is the map of fibres of 0.8(a).
- `HomologicalComplex.single`, `HomologicalComplex.homologyMap`,
  `CategoryTheory.ShortComplex.ShortExact`: complexes concentrated in one degree, the maps induced
  on cohomology, and short exact sequences (of complexes, degreewise).
- `CategoryTheory.ShortComplex.ShortExact.δ`, `CategoryTheory.ShortComplex.ShortExact.homology_exact₁`,
  `CategoryTheory.ShortComplex.ShortExact.homology_exact₂`,
  `CategoryTheory.ShortComplex.ShortExact.homology_exact₃`: the long exact homology sequence of a short
  exact sequence of complexes in an abelian category.
- `CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono`: the five lemma.
- `AlgebraicGeometry.Scheme.smallEtaleTopology`, `AlgebraicGeometry.Scheme.AffineEtale`,
  `AlgebraicGeometry.Scheme.AffineEtale.sheafEquiv`, `AlgebraicGeometry.Scheme.pointSmallEtale`,
  `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`: the small étale site, its affine form, the
  equivalence of their sheaf categories, and its points with their joint conservativity.
- `IsAdicComplete`, `AdicCompletion`, `AdicCompletion.isAdicComplete`: `p`-adic completeness and
  completion; the completion at a finitely generated ideal is complete.
- `Derivation`, `IsSMulRegular`: derivations, and regular elements.
- `WittVector`, `WittVector.frobeniusEquiv`, `LaurentSeries`, `PadicInt`: Witt vectors of `k` with
  their Frobenius, Laurent series and `ℤ_p`.

### From Tau Ceti

- `TauCeti.Algebra.IndEtale`: an algebra that is a small filtered colimit of étale algebras.
- `TauCeti.IsStrictlyHenselianLocalRing`: strictly henselian local rings (henselian, with separably
  closed residue field).
- `TauCeti.StrictHenselization.algebra`, `TauCeti.StrictHenselization.indEtale`: the strict
  henselisation at a geometric point as the colimit of pointed étale neighbourhoods, which is
  ind-étale.
- `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`: quasi-coherent modules
  on an affine scheme have no Zariski cohomology in positive degrees.
- `CochainComplex.mappingCocone.relativeCoordinates`,
  `CochainComplex.mappingCocone.relativeCoordinates_inr_v`,
  `CochainComplex.mappingCocone.prodModel`,
  `CochainComplex.mappingCocone.prodModelIsoMappingCocone`: for complexes of modules, the
  coordinates `(x, y)` on the mapping cocone with differential `(dx, f x − dy)`, the second being
  minus Mathlib's, and the model with literal products.
- `CochainComplex.mappingCocone.liftCycles_homologyπ_shiftMap_triangle_mor₃`: the connecting map of
  the cocone sends the class of a cycle `y` to the class of `inr y`, which is `(0, −y)` in relative
  coordinates.
- `CochainComplex.mappingCocone.mapOfHomotopy`, `CochainComplex.mappingCocone.mapOfHomotopy_ofEq`,
  `CochainComplex.mappingCocone.mapOfHomotopy_fst`, `CochainComplex.mappingCocone.mapOfHomotopy_comp`:
  the map of fibres of a square, for a strictly commuting square the shift of Mathlib's map of
  mapping cones, commuting with the projections and functorial.
- `CochainComplex.mappingCocone.relativeCoordinates_mapOfHomotopy`: for complexes of modules and a
  homotopy `h` from `g∘a` to `b∘f` (the square of 0.8(a)), the map of fibres reads
  `(x, y) ↦ (a x, b y + h x)` in relative coordinates, so `(x, y) ↦ (a x, b y)` for a strictly
  commuting square.
- `CochainComplex.quasiIso_iff_acyclic_mappingCone`,
  `CochainComplex.mappingCocone.acyclic_mappingCocone_id`: a map is a quasi-isomorphism exactly when
  its mapping cone is acyclic; the fibre of an identity is acyclic.
- `TauCeti.DisplayFrame.ofFrobeniusLift`, `TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift`: for a ring
  with `p` regular and in its Jacobson radical and a Frobenius lift `σ`, the `p`-frame
  `(T, pT, σ, pa ↦ σ(a))`.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

- §1.1(a), (c), (f), (h), (i): the rings `Gᵍ`, `ℓ`, `GW`, `G_c`, `L_c`, `W`, `Wₙ` with `c`, `a`, `φ`,
  `σ`, `δ`, `ιᵥ`, the reductions and the readings into Laurent series (injective at the ends,
  bijective globally).
- §1.1(d): the Laurent coefficients `c_i : GW → ℤ_p`, read modulo `pⁿ` on the reduction to
  `(ℤ/pⁿ)[T, T⁻¹]`; they give the coefficient sequences of `P` and `V` in 3.6(b)(v), 3.6(d) and
  3.7(e).
- §1.1(j): supports of elements of `GW`, and a common support for a matrix.
- §1.1(k)(i)–(iii): tails, the window projection, its kernel and the multiplication rule.
- §2.3(h), (i): the maps `pc` and `ṽ`.
- §3.4: the Artin–Schreier statement (`ṽ` injective with image `ker pc`, `pc` onto over strictly
  henselian rings), which that section proves given the degree of Verschiebung of
  AbelianDualityAndLifting §3.5(c).

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartII

- §1.1(e): the logarithmic derivative `dlog`.
- §1.2(a), (b), (e) and the paragraphs *Lifting* and *Laurent examples*: unit `p`-bases, the unique
  Euler derivation of a unit `p`-basis, their stability under étale algebras, towers and strict
  henselisation, adic lifts and their uniqueness, and the unit `p`-basis `T` of the Laurent rings.
- §2.4: the Cartier statement (Cart), with clause (5) and the map `x ↦ x − L(x^(p))`.
- §3.5(e): the restricted Verschiebung statement (RV).
- Its Addition 3 to ReductiveGroupsPartII Layer RG2.3, in the case `𝔾_aⁿ`: over a strictly henselian
  local ring with `p = 0`, `x ↦ x − L·x^(p)` is onto for every square matrix `L`.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII

- Its conventions: good test rings (weakly complete at `p`, with `p` regular).

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV

- §2.3(c): models, with the index set `I = I_Lie ⊔ I_vec`, two copies of `{1, …, n}` for the relative
  dimension `n` of `A`.
- §3.4(d): the display matrix `P` and the map `d` at a good test ring with a Frobenius lift, and the
  display over the `p`-frame of the lift.
- §3.4(e): packages of a model, with `Q`, `ins`, `red`, `pt`, `θ`, `G`, `P`, `d`, the local laws
  (L1)–(L7), the reduction laws (D1)–(D4), the laws modulo `p` (M1)–(M3), naturality and the three-term
  complex.

### From TauCetiRoadmap.AbelianDualityAndLifting

- §1.1(a), with its Conventions: commutative groups over a base, with their groups of points.
- §1.1(b): dual pairs.

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

- §1.1(a): weak completeness at `p`.
- §1.2(c): universal vector extensions in cocycle form.
- §3.5(e): models over `GW`.

### From TauCetiRoadmap.NeronModelsAndHeights

- §1.1(a): `G = 𝔽_p[T, T⁻¹]`, `𝔽_p((T))` and the end maps `ι_0`, `ι_∞`.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

- §1.2(a)–(c): the sheaf `A_s` on Mathlib's small étale site, its global sections, its stalks (points
  over strict localisations), functoriality and pull-back maps.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §2.6, §2.10 (`quasiCoherent_topology_comparison`): with the Tau Ceti declaration above, (QC).
- §2.11 (`finite_pushforward_exact`) and the section *Étale direct images along integral morphisms:
  exactness, geometric lifts and stalks* that RankGapsOnThickCrosses adds to Layer 2
  (`finite_pushforward_stalk`): integral base change.
- The section *Godement cochains on the small étale site* that RankGapsOnThickCrosses adds to Layer 2:
  `etaleGodement_cohomology`, `etaleGodement_functorial` (strict functoriality),
  `etaleGodement_structureSheaf`.

### From TauCetiRoadmap.HabiroRings

- §0.2: for every ring, ideal `I` and étale algebra over the quotient, an étale lift `E` with
  `E/IE` isomorphic to it, with no condition on `I`.
- §0.4: the `I`-adic completion `W_L` of a lift, complete, with `W_L/IⁿW_L ≅ E/IⁿE`, for `I` finitely
  generated.

### From TauCetiRoadmap.ReductiveGroupsPartII

- Layer RG2.3, the section on Lang's theorem over a strictly henselian ring that
  CrystalsAndSyntomicWindowsPartII adds as its Addition 3, at the end of that layer (after
  §RG2.3.10); it contains §RG2.3.7(a), Lang's theorem over an algebraic closure of a finite field, as
  a case (after `x ↦ x⁻¹`).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  github.com/openai/math, folder `lean/OAI`, commit 25d68c0 (2026); Apache License 2.0;
  machine-written, not refereed; read as text.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December
  19, 2026 edition, same repository and commit; not peer reviewed. Cited: §1.1, p. 2; §13.2, p. 63;
  Definition 13.6, p. 65; §13.3.1, pp. 68–69; §13.4, pp. 69–70; reference [39], p. 77.
- [KT03] K. Kato and F. Trihan, *On the conjectures of Birch and Swinnerton-Dyer in characteristic
  p > 0*, Invent. Math. 153 (2003), 537–592; p. 541 (the rank and leading-coefficient formulas when
  one primary part of `Ш` is finite), as cited in [OAI26TCD], §1.1.
- [Stacks] The Stacks Project Authors, *The Stacks Project*, chapter Derived Categories,
  Definition 13.9.1 (Tag 014E): the cone of a map of complexes.
