# Roadmap: interpolation at retained places

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness). It serves them through the headline of its family, the performance that InterpolationAtRetainedPlacesPartV is to prove, constructing interpolation data at all retained places from six named hypotheses under the statements PrismAPI and WAPI, on the stage data, racks and cold slots that InterpolationAtRetainedPlacesPartII to InterpolationAtRetainedPlacesPartIV are to build from the tools stated here; the proofs of the zeros and the rank apply that construction, and the proof of finiteness repeats it with further data. This roadmap is the first of the five parts, and it proves none of the three results and none of the six hypotheses.

Its objects live over a number field K of degree D = [K : ℚ], a finite set L of lanes with C = D·#L, and a setup P of desks over K in the sense of PressureLawsAndTaggedPackets: a flow whose desks carry finite alphabets, entropies H_x, heights, and worlds at the finite places, in which a *tag* records that a projected Witt signal lies in a power of a branch ideal. A *mark* is a predicate on pairs (desk, map) closed under differences, under carrying from one desk to another, and containing the vanishing maps; a *dye* is a mark on maps with values in O_K that ignores nonzero multipliers; and the *hue* of a stamp and a colour σ ∈ Gal(K/ℚ) is the dye of maps tagged, through σ, by the band and the order of the stamp. Every statement that needs K Galois over ℚ says so.

Its headline theorems:
- *The entropy ceiling.* Let K be Galois, P a setup over K with Harvest, k a kit of K with surcharge o, s_i (i ∈ I) stamps with pairwise ordered bands and thicknesses t_i ≤ b, n ∈ ℕ and w ≥ 0. If f : α → O_K^L is a map on a desk x whose kit coordinates are at most e^w in absolute value and every lane of f is tagged by every hue of every s_i, then H_x(f) ≤ C·(max(0, w − n·Σ_i t_iℓ_i) + o + 100·log(4 + o + w + 2·#I·(nb + 1))), ℓ_i the logarithmic length of the band of s_i.
- *The spin.* If P has Grading and the packet estimates Packets(P, c), K is Galois, L is nonempty, the order m of a stamp s at n is positive, w ≥ 10 and g ≥ 1, then for all reals u, v some desk carries injective blocks of rod pairs bounded by e^u and e^v and of pads tagged by the hues of s, with entropy per block at least C·(u + v + D·w − m·ℓ_s − D·m·e^(−g)) and height per block at most C times the duty of the packet estimates.
- *The discount.* Let K be Galois, A an atlas of meshes and prisms at (K, p, n, b) with b ≥ 0, P a setup over K with the pressure laws, s a stamp with s.b ≤ b, M an integral family of L × L matrices indexed by Gal(K/ℚ), realised at every chip by a family r of linear maps, and X a land such that X and its preimage under r contain the canonical berth of s and X contains p^m and U^dusk times the separated berth. Let fee(v), for an embedding v of K into ℂ_p, be the length of X over the separated berth summed over the cells of the mesh with the weights 1/a_i − 1/b_i, and lint = D²·#L·m·(2bn·log p + 1)·e^(−n). Then every saving at most the mean of fee(v) over the D embeddings, minus lint, is a discount: some allowances ρ(v) have mean at least the saving, and at each v reading m base-p digits of the kit coordinates of a masked signal at depth 2bn costs at most 2bn·m·log p·D²·#L − ρ(v).
- *The dial.* For a wise restriction system (X, r) over the slots of a station and a live slot s, the maps dial(s)(x) form a radial view on [s.a, s.b] whose rank at a notch x is the dimension of X at the part of s below x; if dim X(t) = k·res μ_t for every slot t ≤ s, the slice over every cell (x, y) of s has rank k·res μ_s(x, y).

Four neighbours place it. PressureLawsAndTaggedPackets and its Parts supply what the statements are about: setups, flows, tags, Grading, Harvest, the packet estimates, prisms with the proof of PrismAPI, decks and the calculus of tags. RestrictionSpacesOfStations and its Parts supply kits, stamps, slots and radial views, kit coordinates, the lattices of a prism, and the atlases, lands and berths of the discount. SimultaneousFeasibilityOfPrices and GlobalAndLocalRegisters supply the palettes, registers and ores of the last layer. InterpolationAtRetainedPlacesPartII to InterpolationAtRetainedPlacesPartV apply the tools stated here.

Below, Layer 1 builds marks, shades, dyes, the hue and the dye mask; Layer 2 the operations on packets and the entropy bounds for tagged and trimmed signals; Layer 3 tagged batches from the packet estimates, wheels and twists; Layer 4 radial views from wise restriction systems; Layer 5 hearing at a prism, lattice values, mesh coupons with their price and the discount; Layer 6 rich palettes, pools and product ores.

## Conventions

- **Numbering.** The family numbers the sections of this roadmap §1–§21, with their clause letters; here the minor id of a section is that number, and every clause letter is kept. A citation "§n" or "§n(x)" of this roadmap in the family's numbering means the section with minor id n and its clause (x); the roadmaps that use this one cite it by the ids below.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | marks; shades, dyes and clearing; saturation of tags and the hue; wire marks, crayons and the dye mask |
  | §§5–11 | 2.5–2.11 | packet operations; columns, sinks, envelopes and loads; integer boxes; small decks and cubes; the entropy ceiling; masked caps and the coat; granules and exact sequences |
  | §§12–14 | 3.12–3.14 | swatches and the direct load; wheels and the spin; common denominators and twists |
  | §15 | 4.15 | notches, wise restriction systems and the dial |
  | §§16–19 | 5.16–5.19 | hearing, coefficient modules and blends; posted tags; weaves and values; discounts |
  | §§20–21 | 6.20–6.21 | rich palettes and broad scripts; pools, paints and product ores |
  | — | 5.22 | mesh coupons and their price |

  Section 5.22 has no counterpart in the family's numbering and takes the next free minor id; 5.19 uses it. The primed clauses (1.3(a′), 1.3(b′), 1.4(a′)–(c′), 2.10(b′), 2.10(c′), 3.12(c′), 3.12(d′), 3.13(b′), 3.14(b′)) lie outside that numbering: each is the clause before it without the hypothesis PrismAPI.
- **Four suppliers named on the Needs lines.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and SimultaneousArithmeticRealization are named on the *Needs:* line of each section that uses them, without section ids; the `### Dependencies` of the layer lists, section by section, the sections of theirs that the section uses, each with its section sign. The exact supplier contracts below list them too. Every other supplier is cited on the *Needs:* lines by its sections.
- **Sources and status.** OAI26TSF (M2) is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* and OAI26BSD (M1) the manuscript *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with RC = lean/OAI/NumberTheory/RankCircuits, Fr = RC/Frost, Re = RC/Rectangle, RP = Re/Probe, RM = Re/Mail and ER = lean/OAI/NumberTheory/EllipticRank; these are the library's names, not Lean names of this roadmap. All three are machine-written and unrefereed. The manuscripts are comparisons, and a statement only a manuscript makes is said to be the manuscript's. Definitions specify the objects of the declarations that the Locators lines name, and the theorem clauses are proved in the collection's Lean development under their stated hypotheses, in the files those lines name, where PrismAPI is an instance argument; the primed clauses and the remark of 1.1(b) that "stronger" is a preorder have no declaration there and rest on the routes written here. A T1 route takes no step from the library other than one its status names (the status of 5.19 names one), and a T2 route names the library's steps. Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, every inequality written out. *T2*: the statement is exact and the route names the library's steps in order, with the side conditions of the library. *Definitions*: a part of a section without a theorem. "T1 given cited" marks a route complete from the cited statements, among them T2 statements of this roadmap or of a supplier.
- **PrismAPI.** PrismAPI is the statement of PressureLawsAndTaggedPacketsPartIII §3.7, kept under that name; a clause "under PrismAPI" assumes it, and PressureLawsAndTaggedPacketsPartIII §3.8 proves it, which gives each such clause its primed form. WAPI is the conjunction of the world rules and the tag rule of PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §4.9(c) derives it from PrismAPI, and PressureLawsAndTaggedPacketsPartIII §4.9(d) proves it.
- **Fields and colours.** K is a number field in the lowest universe, O_K its ring of integers, D = [K : ℚ], R_K = log|d_K|/D the root discriminant logarithm, d_K the discriminant of K (PressureLawsAndTaggedPackets, Conventions), Gal = Gal(K/ℚ) the group of ℚ-automorphisms of K, Arch K the set of ring maps K → ℂ (D of them, Mathlib `NumberField.Embeddings.card`) and wt = 1/D. For K Galois, #Gal = D (Mathlib `IsGalois.card_aut_eq_finrank`). A finite place is v = (p, ι_v) with ι_v : K → ℂ_p a ring map (PressureLawsAndTaggedPackets, Conventions). L is a finite set of lanes and C = D·#L; the colours of a lane are the elements of Gal.
- **Setups and flows.** Setups P over (K, S), desks, the alphabet of a desk, H_x(f), e_x = H_x(id), ht_x, Carries, Dom, Vanish, Tag, PowerTag and batches are those of PressureLawsAndTaggedPackets §§1.5, 1.9 and 1.10; reads, tests, exact(d, f), contexts, the costs Q, ent and the flow laws those of PressureLawsAndTaggedPackets §§1.6–1.8; entries, separated families and Tagged those of PressureLawsAndTaggedPackets §2.6. Decks with mk, map, prod, point, support, + and ent are those of PressureLawsAndTaggedPacketsPartV §1.1 and §1.2; a *packet* p of a flow is a desk d_p with an injective signal σ_p, with deck p̄ (SimultaneousArithmeticRealizationPartII §1.1(c)), and the preorder x ≤ y on decks and budgets are those of SimultaneousArithmeticRealizationPartII §1.1(a)–(b). "Under" is RestrictionSpacesOfStations §4.16(a).
- **Bands and stamps, with a witness.** A band b = (a, b) has 0 < a < b, ℓ_b = log(b/a) and μ_b = 1/a − 1/b (PressureLawsAndTaggedPackets, Conventions). A stamp s (RestrictionSpacesOfStations §1.6) has a band (a_s, b_s) with b_s ≤ 2a_s, a thickness t_s > 0 and the order m_s(n) = ⌈n·t_s⌉; ℓ_s is the ℓ of its band and μ_b(s) = 1/a_s − 1/b_s the μ of its band. In Layer 4, μ_s is RestrictionSpacesOfStations' fine length t_s·ℓ_s and μ_s(l, r) its form on a cell. Witness: for the band (1, 2) with thickness 1/2, ℓ_s = log 2 ≈ 0.693147, μ_b(s) = 1/2, the fine length is μ_s ≈ 0.346574, and m_s(3) = ⌈3/2⌉ = 2.
- **Lattices of a prism.** For a prism P at (v, J) (PressureLawsAndTaggedPacketsPartIII §3.7), T = R ⊗ O_K, π = p ⊗ 1, U = u ⊗ 1, F = T[1/(πU)] with ι : T → F and κ : K → F, O = ι(T), congruence modulo an element and I(x), canonical lattices lat(x), branch powers, stitching st, separated lattices sep(j, m), cabins X = (j, m) with code c_X, branch powers β_X(σ) = β(j, σ)^m and ghost lattice g_X, realisations of branch messages, and len are those of RestrictionSpacesOfStationsPartIV; its crate C(k, d) = p^k·O + U^d·O is written crate(k, d) here, C being D·#L.
- **Hyperfinite notation.** In 4.15 and 6.21, ℝˢ is the standard internal type of ℝ, ★ the quotation, and internal types, families and predicates, legality and packing are those of HyperfiniteLengthCategories §§2.4, 2.5 and 4.9–4.12 and its Conventions; scales, the order ≼ of magnitudes, moderate and tiny elements, the residue field R_G with val and res, and small types are those of HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 2.7 and its Conventions.
- **Words with other meanings.** Each is fixed here by its place.
  - *palette*: the palettes of SimultaneousFeasibilityOfPrices §1.6(c) (Layer 6). The library calls two other objects palette: the mark of a family of shades on wires (1.4), written wire(sh) here, and the dual of the hearing of the standard payload (5.16), written coef(h, w) here.
  - *coupon*: the coupons of SimultaneousFeasibilityOfPrices §1.6(b) (Layer 6, the manuscript's demands) and the *mesh coupons* of 5.22, which the library and the route of PressureLawsAndTaggedPacketsPartIV §3.7 call coupons.
  - *flare*: the bound flare(k, A, d, g, u, v) of 3.14; the coefficient of a symbol under the projection to a slab (5.16), which the library calls flare, is written spot(w)(a).
  - *Fits*: Fits(k, w, a) of 2.10; the condition c.b·h ≤ d_D·μ on a ray (5.16), which the library calls Fits, is written Reach(h).
  - *read*: read(k, p, m, z, σ) of 5.19; the image zone of a paint (6.21), which the library calls read, is written yield(d, 𝔪).
  - *cap*: the capacity cap(x) of GlobalAndLocalRegisters §3.9(b) (6.21); the bound of 2.10, which the library calls cap, is written mcap.
  - *slice*: slice(p, f) of 2.5 is a packet; the slices of radial views of RestrictionSpacesOfStations §3.11(b) (4.15) are written "radial slice".
  - *rod*: Rod = O_K^L in 2.10 and 3.13 (the library's name); the rods of RestrictionSpacesOfStationsPartV §2.7 from L to L are its *pens*, written so in 5.19.
  - *m, K, C*: m is a mark in Layer 1 and the order m_s(n) or the number of digits in Layers 3 and 5; the mill of GlobalAndLocalRegisters §5.13 is written 𝔪; the submodule of F^L in 5.18 is written Θ; the length category of 4.15 is written ℒ. In Layer 6, L, G, M and dust are the numbers of the scale of a palette (SimultaneousFeasibilityOfPrices §1.5), not lanes.
  - *pane*: the panes of 5.16 are those of RestrictionSpacesOfStationsPartV §1.1, a pair (k_D, d_D) of naturals, written with the index D so that k stays the kit.
  - *notch*: a notch of a slot (4.15) is a point of its band; the notches of RestrictionSpacesOfStationsPartII §1.6 are other objects.
  - *fork*: a fork of 3.14 is a family A : Gal → K^(L×L) of matrices (the library's name); the forks of RestrictionSpacesOfStationsPartIV §2.7, cited in 5.17, are pairs of clean elements of T whose images in F are coprime.
  - *act*: act(A) on wires (1.4) multiplies v(σ) by A(σ) in K; on vectors of O_K^L (3.14, 5.17(d), 5.18(b) and Masked in 5.19) act(A) is that of RestrictionSpacesOfStationsPartII §1.3(a), which reads every entry of A that is not integral as 0 and agrees with the product A·x in K^L when A is integral.
  - *Homonyms in other roadmaps*: the dyes, hues, marks and paints on fair boats of RestrictionSpacesOfStationsPartVI, the shaded letters and dyes of SimultaneousArithmeticRealizationPartIII, the shards of SimultaneousArithmeticRealizationPartII (finite nonempty sets of repetitions, compared through lifts in its §2.3; the shard of a load in 2.6(d) is a packet), the sinks, loads, dyes, spins and cubes of batches of PressureLawsAndTaggedPacketsPartXII and the condition Cube(w) of PressureLawsAndTaggedPackets §1.10, the envelopes of the ArithmeticTensorProductFormula family and the condition Envelope(p, R, t) on frames of ObstructionToMixingPartII, the comparison Discount(v, X, Y, φ) of bills at a fee of ActivationOfProjectedProducts §3.8, the marks of ArithmeticTensorProductFormulaPartVII §2.4 (a proposition with statistics), and the rich spaces of HyperfiniteLengthCategoriesPartV are other objects. The packet estimates Packets(P, c) of PressureLawsAndTaggedPackets §2.12 are a condition on a setup; the packets of a flow are desks with injective signals.
- **Junk values.** ⌊n/0⌋ = 0 (integer division) and log 0 = 0 (Mathlib's `Real.log`); side(x) = 1 for x ≤ 0; ent x/#I is used with I nonempty; a maximum over Gal is over a nonempty set.
- **Formal statements.** The companion Lean file states, against the pinned Mathlib alone, two statements of the roadmap that are statable at the pins, both auxiliary bounds on its own integer boxes and chunks: the first counting bound of 2.7(b) with the side it uses (`side`, `log_card_le_mul_log_side`) and the separation of granules of 2.11(a) with the chunk (`chunk`, `eq_of_chunk_eq_of_modEq`). The second bound of 2.7(b) follows from the first, as 2.7 says, and is a target of the README only. The common denominators of 1.2(a) and 3.14(a) are applications of Mathlib `IsLocalization.exist_integer_multiples_of_finite` and `exists_integral_multiples`, which 1.2 and 3.14 cite, and the facts 2.7(a) follow from Mathlib `Nat.le_ceil` and `Nat.ceil_lt_add_one` and Lean core `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` with the monotonicity of exp and log, as 2.7 says; the Lean file does not restate them. None of the headlines is statable at the pins: the ceiling 2.9(b), the spin 3.13(b), the discount 5.19 and the dial 4.15(b)–(c), like the masked cap and the coat 2.10(b)–(c), the direct load 3.12(d), the value 5.18(b), the price 5.22, the finiteness of codes 6.20(a) and the product of ores 6.21(a), are about setups, flows, desks, prisms, lattices of a prism, grids and their codes, length categories at a scale, registers and palettes, which are in neither the pinned Mathlib nor the pinned Tau Ceti; the module docstring names them as not statable.

## Layer 1: marks and the tag dye

Marks are predicates on maps from the alphabets of desks that survive differences, carrying and vanishing; dyes are the marks of integral maps blind to nonzero multipliers, and clearing denominators turns a dye into a mark of maps with values in K. The hue of a stamp and a colour is the basic dye, and the dye mask asks the hues of every colour on the differences v − A(σ)u.

### 1.1 Marks

Let P be a setup over a number field and A an abelian group. A *mark* m with values in A assigns to every type α, every desk x of P on α and every map f : α → A a proposition m(x, f) such that:
- (difference) m(x, f) and m(x, g) give m(x, f − g);
- (carry) m(x, f) and Carries(x, f; y, g), for a desk y on a type β and g : β → A, give m(y, g);
- (vanish) Vanish_x(f) gives m(x, f);
- (zero) m(x, 0) holds.

m *accepts* a packet p of the flow of P on A (SimultaneousArithmeticRealizationPartII §1.1(c)) if m(d_p, σ_p). For a homomorphism l : B → A, the *pull* is pull(m, l)(x, f) = m(x, l ∘ f); for a family (m_i)_i of marks with values in A, all((m_i)_i)(x, f) means m_i(x, f) for every i, and both(m, m′) is all of the pair; the *trivial mark* holds everywhere. m is *stronger* than n if m(x, f) implies n(x, f) for all x and f.

**Statement.**

(a) m(x, f) gives m(x, −f); m(x, f) and m(x, g) give m(x, f + g); m(x, F_i) for every i in a finite set s gives m(x, Σ_(i∈s) F_i); and m(x, g) together with Vanish_x(f − g) gives m(x, f).

(b) pull(m, l), all((m_i)_i), both(m, m′) and the trivial mark are marks; "stronger" is a preorder.

Route (T1).
- (a) −f = 0 − f, f + g = f − (−g) and f = (f − g) + g; induction on s, the empty sum being 0.
- (b) Carries and Vanish quantify over every map out of the set of values (PressureLawsAndTaggedPackets §§1.5 and 1.9), so Carries(x, f; y, g) gives Carries(x, l ∘ f; y, l ∘ g) and Vanish_x(f) gives Vanish_x(l ∘ f); l ∘ (f − g) = l ∘ f − l ∘ g and l ∘ 0 = 0.

*Needs:* PressureLawsAndTaggedPackets §§1.5 and 1.9; PressureLawsAndTaggedPacketsPartXI §1.2; SimultaneousArithmeticRealizationPartII §1.1.

Locators: OAI26lib Fr/Mark.lean (Mark, accepts, neg, add, of_sub, sum, pull, all, both, Stronger).

*Status:* definitions; T1.

**Checks.**
- *The zero map vanishes, so a mark is never empty.* The predicate that holds nowhere satisfies the difference and carry laws vacuously but fails the vanish and zero laws, the zero map vanishing on every desk; it is not a mark, while the trivial mark is.
- *Equality with zero is not a mark in general.* The predicate "f = 0" satisfies the difference and zero laws; on a desk whose worlds are point models every map vanishes (PressureLawsAndTaggedPacketsPartXI §1.2, Checks), so there the vanish law would ask every map to be 0.
- *The trivial group.* For A = 0 every map is 0, and every mark with values in A holds everywhere.

### 1.2 Shades, dyes and clearing denominators

Let K be a number field. A *shade* is a mark m with values in K such that m(x, f) gives m(x, a ↦ c·f(a)) for every c ∈ K. A *dye* is a mark m with values in O_K such that m(x, a ↦ c·f(a)) holds exactly when m(x, f) does, for every nonzero c ∈ O_K. For f : α → K, d ∈ O_K and g : α → O_K, d *clears* f to g if d ≠ 0 and g(a) = d·f(a) in K for every a.

**Statement.**

(a) If α is finite, some d clears f, to the map sending a to the element of O_K equal to d·f(a); two maps on finite sets have a common d clearing both.

(b) For a dye m, Pass_m(x, f) means that some d clears f to some g with m(x, g). If d clears f to h, Pass_m(x, f) holds exactly when m(x, h) does. Pass_m is a shade, written shade(m), and for f : α → O_K, shade(m)(x, f read in K) holds exactly when m(x, f) does.

Route (T1).
- (a) K is the localisation of O_K at its nonzero elements (Mathlib `IsLocalization.exist_integer_multiples_of_finite`); for two maps apply it on the disjoint union of their domains.
- (b) If e clears f to k with m(x, k), then e·h = d·k in O_K, so m(x, h) ⟺ m(x, e·h) ⟺ m(x, d·k) ⟺ m(x, k) by the dye law. The shade laws: the alphabets of desks are finite (PressureLawsAndTaggedPackets §1.9), so (a) applies. For the difference and carry laws take one d clearing both maps: d clears f − g to the difference of the two cleared maps, and each cleared map is the composite of the original with the single map K → O_K sending c to d·c when d·c is integral and to 0 otherwise, so Carries(x, f; y, g) carries the cleared maps (1.1(b)). Vanish_x(f) gives Vanish_x of the cleared map through the same composite; the zero law with d = 1; the constant law: c = 0 gives the zero map, and otherwise e clears the constant c to u ≠ 0, e·d clears c·f to u·g, and m(x, u·g) ⟺ m(x, g).

Classification: (a) is the existence of a common denominator in O_K for finitely many elements of K, Mathlib's lemma for every localisation.

*Needs:* §1.1; PressureLawsAndTaggedPackets §1.9; Mathlib `IsLocalization.exist_integer_multiples_of_finite`.

Locators: OAI26lib Fr/Shade.lean (Shade, Dye, Clears, recast, exists_recast, exists_recast₂, Pass, pass_iff, pass_mul, shade, shade_iff).

*Status:* definitions; T1.

**Checks.**
- *Two clearings of one map.* Over ℚ the map (1/2, 1/3) on two points is cleared by 6 to (3, 2) and by 12 to (6, 4) = 2·(3, 2); for a dye the two give the same value of Pass, 2 being a nonzero multiplier, as (b) says.
- *d ≠ 0 is needed.* With d = 0 allowed, 0 would clear every f to the zero map, Pass_m would hold everywhere by the zero law, and shade(m) would be the trivial mark whatever m is.

### 1.3 Saturation of tags; the hue

Let K be Galois over ℚ. For n ∈ ℕ, a stamp s and σ ∈ Gal, entry(n, s, σ) = (σ, band of s, m_s(n)) is an entry of K (PressureLawsAndTaggedPackets §2.6), and the *hue* hue(n, s, σ) is the predicate on maps f : α → O_K with hue(n, s, σ)(x, f) = Tagged_x(entry(n, s, σ), f), that is PowerTag(σ, band of s, m_s(n), x, f) (PressureLawsAndTaggedPackets §1.9).

**Statement.**

(a) Assume PrismAPI. For a world w at p on a type α (PressureLawsAndTaggedPackets §1.5), a frame G, a set U, an embedding v : K → ℂ_p, n ∈ ℕ, f : α → O_K and a nonzero c ∈ O_K: Tag_w(G, U, v, n, a ↦ c·f(a)) holds exactly when Tag_w(G, U, v, n, f) does.

(a′) The equivalence of (a) holds without assuming PrismAPI.

(b) Under PrismAPI, hue(n, s, σ) is a dye; and for stamps s′ ≤ s, shade(hue(n, s, σ)) is stronger than shade(hue(n, s′, σ)).

(b′) hue(n, s, σ) is a dye, and the monotonicity of (b) holds, without assuming PrismAPI.

Route.
- (a) (T2, the library's steps) PrismAPI gives a prism at (v, 0) with μ < 1. A tag of order n is membership of the projected signal in branch(v, 0)^n (PressureLawsAndTaggedPackets §§1.4 and 1.5), that is divisibility by the n-th power of the image of β(0, id) (PressureLawsAndTaggedPacketsPartIII §4.9(a)–(b)). The coordinates of c·f in an integral basis are integer combinations of those of f, so the signal of c·f is (1 ⊗ c) times that of f, and the projection commutes with this factor. The evaluation of 1 ⊗ c at the node (0, id) is v(c) ≠ 0, so the prime nonzerodivisor β(0, id) (PressureLawsAndTaggedPacketsPartIII §3.7, consequences) does not divide 1 ⊗ c, and its powers cancel. The converse is multiplication.
- (a′) (T1) (a) with PressureLawsAndTaggedPacketsPartIII §3.8.
- (b) (T1 given (a)) Differences: PressureLawsAndTaggedPacketsPartXI §1.1(a). Carry: under PrismAPI, WAPI holds (PressureLawsAndTaggedPacketsPartIII §4.9(c)), and PowerTag passes along Carries (PressureLawsAndTaggedPacketsPartXI §1.1(b)), the tag rule acting on horizontally bounded slab cells. Vanish and zero: vanishing maps and constants carry every PowerTag (PressureLawsAndTaggedPacketsPartXI §1.1(b)). The dye law is (a) at every finite place, frame and inner band. Monotonicity: s′ ≤ s gives t_(s′) ≤ t_s, so m_(s′)(n) ≤ m_s(n), and every band inside the band of s′ lies inside that of s; PowerTag passes to lower orders and inner bands (PressureLawsAndTaggedPackets §1.9); both shades are then evaluated through one clearing d (1.2(b)).
- (b′) (T1) The route of (b) with (a′) for the dye law and WAPI from PressureLawsAndTaggedPacketsPartIII §4.9(d).

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPackets §§1.4, 1.5, 1.9, 2.1 and 2.6; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; PressureLawsAndTaggedPacketsPartXI §1.1; RestrictionSpacesOfStations §1.6.

Locators: OAI26lib RC/W/Tag.lean (tag_mul_cancel) for (a); Fr/Crayon.lean (entry, hue, hue_mono).

*Status:* (a) T2; (a′) T1 from (a); (b) definition, T1 given (a); (b′) T1.

**Checks.**
- *Order zero.* m_s(0) = 0, every tag of order 0 holds (PressureLawsAndTaggedPackets §1.5), and hue(0, s, σ) is the trivial dye.
- *The order rounds up and is monotone.* For stamps with one band and thicknesses 0.3 ≥ 0.2, the orders at n = 5 are ⌈1.5⌉ = 2 ≥ ⌈1⌉ = 1, and at n = 3 both are 1; a floor in place of the ceiling would give the order 1 to the thickness 0.3 at n = 5, below 5·0.3.
- *c ≠ 0 is needed in (a).* At c = 0 the left side is the tag of the zero map, which holds at every order because its signal is 0; the equivalence at c = 0 would make every map tagged at every order.

### 1.4 Wire marks, crayons and the dye mask

Let K be Galois and L finite. A *spectrum wire* is a map v : Gal × L → K, written v(σ)(i); the wires form an abelian group. For shades sh(σ, i) (σ ∈ Gal, i ∈ L), the *wire mark* wire(sh) is all over (σ, i) of pull(sh(σ, i), v ↦ v(σ)(i)) (1.1(b)), a mark with values in the wires. The *crayon* crayon(L, n, s) is wire(sh) with sh(σ, i) = shade(hue(n, s, σ)) (1.2(b)), the hue being a dye under PrismAPI by 1.3(b) and without it by 1.3(b′). The map spray : O_K^L → wires is spray(v)(σ)(i) = v(i). For A : Gal → K^(L×L), act(A) on wires is act(A)(v)(σ) = A(σ)·v(σ); maskMap(A)(u, v) = spray(v) − act(A)(spray(u)) is a homomorphism O_K^L × O_K^L → wires; and the *dye mask* dyeMask(n, s, A) = pull(crayon(L, n, s), maskMap(A)) is a mark on pairs (u, v) ∈ O_K^L × O_K^L: for every colour σ, the tags of entry(n, s, σ) on every lane of v − A(σ)u, read after clearing denominators (the record tags of M2 Definition 8.14, p. 173, which tag every lane of the output minus a matrix combination of the inputs).

**Statement.**

(a) Assume PrismAPI. crayon(L, n, s) is stronger than crayon(L, n, s′) for stamps s′ ≤ s; and for f : α → O_K^L, crayon(L, n, s)(x, spray ∘ f) holds exactly when Tagged_x(entry(n, s, σ), f(·)(i)) holds for all σ and i.

(b) If A(σ)_ij ≠ 0 implies sh(σ, i) = sh(σ, j), then wire(sh) is stronger than pull(wire(sh), act(A)); so, under PrismAPI, crayon(L, n, s) is stronger than its pull along act(A) for every A.

(c) Assume PrismAPI. If Vanish_x(u) for u : α → O_K^L, then dyeMask(n, s, A)(x, (u, v)) holds exactly when Tagged_x(entry(n, s, σ), v(·)(i)) holds for all σ and i.

(a′), (b′), (c′) (a), the crayon clause of (b) and (c) hold without assuming PrismAPI.

Route (T1).
- (a) 1.3(b) and 1.2(b).
- (b) The i-th row of act(A) applied to F is Σ_j A(σ)_ij·F(·)(σ)(j), a finite sum (1.1(a)) of zero maps (where A(σ)_ij = 0) and of constant multiples, by the shade law, of maps marked by sh(σ, j) = sh(σ, i). The crayon's shades do not depend on the lane.
- (c) act(A) ∘ spray ∘ u is a function of u and vanishes (PressureLawsAndTaggedPacketsPartXI §1.2(d)), so by 1.1(a) the mark at (u, v) is the crayon at spray ∘ v; then (a).
- The primed clauses: the same routes with 1.3(b′) in place of 1.3(b).

*Needs:* §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartXI §1.2; RestrictionSpacesOfStations §1.6.

Locators: OAI26lib Fr/Crayon.lean (SpectrumWire, palette, crayon, crayon_mono, spray, spray_iff, act, maskMap, dyeMask, act_palette, act_crayon, dyeMask_vanish).

*Status:* definitions; T1.

**Checks.**
- *The identity message.* For A(σ) = 1 for every σ, maskMap(A)(u, v) = spray(v − u), and the dye mask asks every tag of entry(n, s, σ), for every σ, on every lane of the one difference v − u: the equal restrictions in all colours of M2 Example 8.15 (p. 174).
- *The coupling condition of (b).* For A(σ) with the single nonzero entry A(σ)_12 = 1, row 1 of act(A)(F) is F(σ)(2); the pull marks lane 1 by what marks lane 2, so the conclusion of (b) needs sh(σ, 2) to be stronger than sh(σ, 1), which the hypothesis sh(σ, 1) = sh(σ, 2) provides.

### Examples

Clearing (1/2, 1/3) over ℚ by 6 and by 12 (1.2); the trivial hue at n = 0 (1.3); the identity message, whose dye mask tags one difference in every colour (1.4).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §§1.5 and 1.9, PressureLawsAndTaggedPacketsPartXI §1.2 and SimultaneousArithmeticRealizationPartII §1.1. 1.2 needs 1.1 and PressureLawsAndTaggedPackets §1.9. 1.3 needs 1.1, 1.2, PressureLawsAndTaggedPackets §§1.4, 1.5, 1.9, 2.1 and 2.6, PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9, PressureLawsAndTaggedPacketsPartXI §1.1 and RestrictionSpacesOfStations §1.6; its primed clauses are the ones that need PressureLawsAndTaggedPacketsPartIII §3.8. 1.4 needs 1.1, 1.2, 1.3, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartXI §1.2 and RestrictionSpacesOfStations §1.6.

## Layer 2: packet operations and entropy bounds

The operations on packets that keep the marks they carry and the entropy of their decks; subadditivity over columns, sinks, envelopes and loads with the shard of a load; integer boxes and small decks; the entropy ceiling of maps tagged by profiles of stamps and trimmed in kit coordinates; the masked cap and the coat; granules and the bound by an exact sequence.

### 2.5 Sprigs, clasps and packet operations

Assume Grading(P) (PressureLawsAndTaggedPackets §2.3). For decks x, y over a type A, x is a *sprig* of y if x is under y and ent x = ent y.

**Statement.**

(a) If x is a desk given by Grading's merge clause for a context c, then mk(single x, 0, f) is a sprig of mk(c, s, f) for every map f on the symbols of c and all starts s.

(b) For a desk x on α and f : α → A, clasp(x, f) is the packet whose desk is a desk y given by Grading's image clause for (x, f) and whose signal is the inclusion of the range of f into A. Its height is at most ht_x; its deck has ent = H_x(f) and is a sprig of mk(single x, 0, f); and Carries(x, f; y, inclusion).

(c) For packets p, q, meld(p, q) has as desk a merge of d_p and d_q (PressureLawsAndTaggedPacketsPartXI §1.2(b)) and signal (σ_p, σ_q); its deck is a sprig of prod(p̄, q̄); and if a mark m accepts p, then pull(m, pr₁) accepts meld(p, q), and likewise for q with pr₂. For a homomorphism f, route(p, f) = clasp(d_p, f ∘ σ_p); its deck is a sprig of map(p̄, f), and m accepts route(p, f) if pull(m, f) accepts p. For a homomorphism f, slice(p, f) has as desk the desk k of a reveal of f ∘ σ_p on d_p (PressureLawsAndTaggedPacketsPartXI §1.2(a)) and signal σ_p; then Vanish_k(f ∘ σ_p), its deck is under p̄ and is a kernel of (p̄, f) (RestrictionSpacesOfStations §4.14(a)), and every mark accepting p accepts it. For packets r_i (i in a finite set), foldPackets(r) has as desk a desk given by Grading's merge clause for the product of their one-desk contexts and signal (σ_(r_i))_i; its deck is a sprig of Π_i r̄_i (SimultaneousArithmeticRealizationPartII §1.2(c)), and pull(m, eval_i) accepts it if m accepts r_i.

Route (T1). Merged and image desks: their Dom clauses give "under" (RestrictionSpacesOfStations §4.16(b)); the H of a merged desk is the ent of its context, and the image desk has e = H_x(f); Carries along the coordinates moves marks (1.1); a packet's deck has ent = e(d_p) (SimultaneousArithmeticRealizationPartII §1.1(c)). slice: the reveal gives Dom(k, id; d_p, id), Carries(d_p, id; k, id), Vanish_k(f ∘ σ_p), H_k(f ∘ σ_p) = 0 and e_k = e(d_p) − H_(d_p)(f ∘ σ_p); composing with σ_p gives k̄ under p̄, hence k̄ ≤ p̄, ent map(k̄, f) = 0 and ent p̄ = ent k̄ + ent map(p̄, f).

*Needs:* §1.1; PressureLawsAndTaggedPackets §2.3; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartXI §1.2; RestrictionSpacesOfStations §§4.14 and 4.16; SimultaneousArithmeticRealizationPartII §§1.1 and 1.2.

Locators: OAI26lib Fr/Packet.lean (Sprig, sprig_merge, clasp, meld, route, slice, slice_vanish, slice_under, slice_kernel, foldPackets).

*Status:* definitions; T1.

**Checks.**
- *Slicing by zero and by the identity.* slice(p, 0) has e_k = e(d_p) − 0, so its deck keeps the entropy of p̄; slice(p, id) has e_k = e(d_p) − ent(σ_p) = 0, the deck of a kernel of the identity.
- *A meld keeps entropy.* The deck of meld(p, q) has entropy e(d_p) + e(d_q) (merges add entropies, PressureLawsAndTaggedPacketsPartXI §1.2(b)), which is ent prod(p̄, q̄) = ent p̄ + ent q̄ (PressureLawsAndTaggedPacketsPartV §1.2(b)), as a sprig must.

### 2.6 Columns, sinks, envelopes and loads

Let F be a flow, I a set (finite where a clause says so), A a type in (a) and an abelian group from the deck clauses on, and column_i : A^I → A the evaluation at i.

**Statement.**

(a) Under the flow laws, for I finite: ent_c(f) ≤ Σ_i ent_c(f(·)(i)) for every context c and f : Ω_c → A^I; for a deck x over A^I, ent x ≤ Σ_i ent map(x, column_i); and if I is nonempty, some i has ent x/#I ≤ ent map(x, column_i).

(b) For a deck x over A^I, M ∈ ℕ and u ∈ ℝ, Sink(x, M, u) means: ent(Σ_(j∈J) map(x, column_(k_j))) ≤ u for every finite set J with #J ≤ M + 1 and every k : J → I, the sums of decks being independent sums. If Sink(x, M, u), then q ≤ map(x, column_i) (SimultaneousArithmeticRealizationPartII §1.1(b)) and m ≤ M + 1 give ent(m·q) ≤ u. If Sink(x, M, u), then under the flow laws, for I finite and nonempty: ent x/#I ≤ u; and if m ≤ M, x has budget b (SimultaneousArithmeticRealizationPartII §1.1(a)), q ≤ map(x, column_i) and ent x/#I ≤ ent q, then Quote_m(q, b/#I, 2(u − ent x/#I)) (RestrictionSpacesOfStations §4.15(a)).

(c) For a mark r with values in A and R ⊆ A, Envelope(r, R, M, u) means: H_x(Σ_(j∈J) f_j) ≤ u for every finite set J with #J ≤ M + 1, every desk x on a type α and all f_j : α → A with r(x, f_j) and values in R. A *load* of (r, R) is a finite nonempty set I of blocks, a desk x on α and f : α → A^I with r(x, f(·)(i)) and f(a)(i) ∈ R for all i and a; its *floor* is H_x(f)/#I, its *price* ht_x/#I and its *deck* mk(single x, 0, f).

(d) Assume Grading and Envelope(r, R, M, u). Every load has Sink(deck, M, u). Let i be a block with ent(deck)/#I ≤ ent map(deck, column_i), which exists by (a), and shard = clasp(x, f(·)(i)) (2.5(b)). Then r accepts the shard; its values lie in R; its deck is a sprig of map(deck, column_i); floor ≤ ent(shard deck); ent(n·(shard deck)) ≤ u for n ≤ M + 1, in particular ent(shard deck) ≤ u; and Quote_n(shard deck, price, 2(u − floor)) for n ≤ M.

Route (T1).
- (a) Induction on the finite set: a map into A^∅ is constant, of ent 0, and f is a function of the pair (f(·)(i), the rest), with ent of a pair at most the sum and ent monotone under functions (PressureLawsAndTaggedPacketsPartIV §1.1(f)); the deck form on a representative (PressureLawsAndTaggedPacketsPartV §1.2(b)); the largest column carries at least the mean.
- (b) m·q ≤ m·map(x, column_i) (SimultaneousArithmeticRealizationPartII §1.1(b)), and Sink with J = Fin m and k constant gives the first claim; J one point gives ent map(x, column_i) ≤ u for every i, and (a) gives ent x/#I ≤ u. Quote: by the second rule of RestrictionSpacesOfStations §4.15(a) it suffices to quote block(q, I) at (b, 2#I·u − 2 ent x), and by the first, with y = x of budget b, that gap_m(block(q, I), x) ≤ 2#I·u − 2 ent x. Here ent block(q, I) = #I·ent q ≥ ent x (SimultaneousArithmeticRealizationPartII §1.2(d)); by (a), ent(block(q, I) + m·x) ≤ Σ_j ent(q + m·map(x, column_j)) ≤ Σ_j ent(map(x, column_i) + m·map(x, column_j)) ≤ #I·u (Sink with J = {∗} ⊔ Fin m, #J = m + 1 ≤ M + 1); so 2·ent(block + m·x) − ent block − ent x ≤ 2#I·u − 2 ent x.
- (d) A sum of #J copies of columns is the deck of the product of #J copies of x (SimultaneousArithmeticRealizationPartII §1.2(a)); a desk y merging that context has H_y equal to its ent and carries each copy (Grading), so each pulled column is marked by r with values in R, and Envelope gives the sink. The shard by 2.5(b); floor = ent(deck)/#I ≤ ent map(deck, column_i) = ent(shard deck), a sprig keeping entropy; the shard deck lies below the column in the preorder (under gives ≤, RestrictionSpacesOfStations §4.16(b)); the rest by (b), the deck having budget ht_x.

Classification: (a) is subadditivity of the flow entropy over a finite family, from the binary law of PressureLawsAndTaggedPacketsPartIV §1.1(f); its counterpart for Shannon entropy, EntropyAndSourceCoding §1.1, is compared only.

*Needs:* §§1.1 and 2.5; PressureLawsAndTaggedPackets §§1.7, 1.8 and 2.3; PressureLawsAndTaggedPacketsPartIV §1.1; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; RestrictionSpacesOfStations §§4.15 and 4.16; SimultaneousArithmeticRealizationPartII §§1.1 and 1.2.

Locators: OAI26lib Fr/Shard.lean (subarray, column, subcolumns, big_column, Sink, Envelope, Load with floor, price, deck, shard and quote).

*Status:* definitions; T1.

**Checks.**
- *No columns.* For I empty every map into A^∅ is constant, of ent 0 (PressureLawsAndTaggedPacketsPartIV §1.1(f)), and (a) reads 0 ≤ 0; the clause "some i" needs I nonempty, there being no i.
- *A diagonal deck.* For a deck y over A and x its push along a ↦ (a, a), ent x = ent y (an injective push) and both columns are y: (a) reads ent y ≤ 2·ent y, and the largest column has ent x/2 ≤ ent y; the mean, not the sum, is what one column carries.
- *One block.* For #I = 1 the floor is H_x(f), the only column is the whole deck, and the quote of (d) is Quote_n(shard deck, ht_x, 2(u − H_x(f))).

### 2.7 Boxes of integers

For x ∈ ℝ, side(x) = ⌈e^x⌉ ∈ ℕ (Mathlib `Nat.ceil`), X(x) = {0, …, side(x) − 1} ⊆ ℤ, and In(x, n), for n ∈ ℤ, means 0 ≤ n < e^x.

**Statement.**

(a) side(x) > 0; e^x ≤ side(x) < e^x + 1; x ≤ log side(x); and log side(x) ≤ x + 1 for x ≥ 0. n ∈ X(x) exactly when In(x, n); In(x, n) gives |n| < e^x; In(x, m) and In(x, n) give |m − n| < e^x. For d ∈ ℕ, |m − n| < d and m ≡ n mod d give m = n.

(b) Let I be finite, α finite and nonempty, and f : α → ℤ^I injective. If |f(a)_i − f(b)_i| < e^x for all a, b and i, then log #α ≤ #I·log side(x). If x ≥ 0 and |f(a)_i| ≤ e^x for all a and i, then log #α ≤ #I·(x + 2).

In the companion Lean file side is `side`, and the first bound of (b) is `log_card_le_mul_log_side`.

Route (T1).
- (a) The ceiling: e^x ≤ side(x) (Mathlib `Nat.le_ceil`) and side(x) < e^x + 1 (Mathlib `Nat.ceil_lt_add_one`, e^x ≥ 0); e^x + 1 ≤ e^(x+1) since e^x·(e − 1) ≥ 1 for x ≥ 0; the last clause: d divides m − n and |m − n| < d, so m − n = 0 (Lean core `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`).
- (b) a ↦ (f(a)_i mod side(x))_i is injective by the last clause of (a), the differences being below e^x ≤ side(x), so #α ≤ side(x)^#I. For the second bound, |f(a)_i − f(b)_i| ≤ 2e^x < e^(x+1); apply the first at x + 1, with log side(x + 1) ≤ x + 2.

Classification: counting the points of a box through residues, elementary. M2 Definition 8.12 (p. 172) takes as box the integer points of [0, e^u)^d with e^u a positive integer; X(x) has ⌈e^x⌉ points and is that box for d = 1 when e^x is an integer.

*Needs:* Mathlib `Nat.ceil`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.exp`, `Real.log`; Lean core `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`.

Locators: OAI26lib Re/Tin.lean (side, X, In, mod_inj, log_card, log_card_le).

*Status:* T1.

**Checks.**
- *Values.* side(0) = 1, side(1) = 3, side(2) = 8 and side(2.5) = 13, with log 13 ≈ 2.564949 between 2.5 and 3.5.
- *x ≥ 0 is needed.* side(−10) = 1 and log 1 = 0 > −9 = x + 1.
- *(b) is sharp.* For α = X(1)² and f the inclusion, #α = 9 = side(1)², and both sides of the first bound are 2·log 3 ≈ 2.197225.

### 2.8 Small decks and cubes

Let F be a flow, A and B abelian groups, I a set (finite where a clause says so) and f : A → ℤ^I a homomorphism. For a deck d over A and w ∈ ℝ, Small(f, w, d) means |f(a)_i| ≤ w for every a in the support of d and every i.

**Statement.**

(a) Small is monotone in w; for homomorphisms p : A → B and g : B → ℤ^I, Small(g ∘ p, w, d) holds exactly when Small(g, w, map(d, p)); Small(f, 0, 0); Small(f, w, d) and Small(f, z, d′) give Small(f, w + z, d + d′), hence Small(f, e^w, d) and Small(f, e^z, d′) give Small(f, e^(max(w, z) + 1), d + d′); Small(f, w, d) gives Small(f, n·w, n·d) for n ∈ ℕ; Small(f, e^w, d) and n ≤ e^x give Small(f, e^(w + x), n·d). Under the flow laws, if I is finite, f is injective, w ≥ 0 and Small(f, e^w, d), then ent d ≤ #I·(w + 2).

(b) Let I be finite and e : A → ℤ^I an additive bijection. Box(e, w, a) means In(w, e(a)_i) for every i; embed(b) = e⁻¹(i ↦ b_i), for b : I → X(w), is injective, and the boxed a are its values. If F is good (SimultaneousArithmeticRealizationPartII §1.1(d)), cube(F, e, w) is the packet whose desk is that of a fresh packet on X(w)^I and whose signal is embed composed with the fresh packet's signal; its deck has budget 0, entropy #I·log side(w) ≥ #I·w, support the boxed set, and Small(e, e^w, ·).

Route (T1).
- (a) The supports of map and + (PressureLawsAndTaggedPacketsPartV §1.1(b)–(c)); e^w + e^z ≤ 2e^max(w, z) ≤ e^(max(w, z) + 1); induction on n; n·e^w ≤ e^(x + w). Entropy: ent d ≤ log #support(d) (PressureLawsAndTaggedPacketsPartV §1.2(b)) and 2.7(b) on the support.
- (b) 2.7(a); the fresh packet of a good flow has a surjective signal, height 0 and e = log #(X(w)^I); a packet's deck has ent = e(d_p) and support the range of its signal (SimultaneousArithmeticRealizationPartII §1.1(c)).

*Needs:* §2.7; PressureLawsAndTaggedPackets §§1.7 and 1.8; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousArithmeticRealizationPartII §1.1.

Locators: OAI26lib Re/Capacity.lean (Small and its laws, ent_le, embed, Box, cube, ent_cube, support_cube, small_cube).

*Status:* T1.

**Checks.**
- *The exponent step.* At w = z = 3, e³ + e³ ≈ 40.171 ≤ e⁴ ≈ 54.598; the law without the + 1 fails whenever w = z, since 2e^w > e^w.
- *A cube over ℤ.* For A = ℤ, I a point, e = id and w = 1, the cube has support X(1) = {0, 1, 2}, entropy log 3 ≈ 1.098612 ≥ 1, and Small(id, e, ·), as 2 < e.
- *Infinitely many coordinates.* For I = ℕ, A = ℤ and f(a)(i) = a for every i, the point deck at 1 has Small(f, 1, ·), every coordinate giving |1| ≤ 1, and the sum of two such decks, of support {1} + {1} = {2} (PressureLawsAndTaggedPacketsPartV §1.1(c)), has Small(f, 2, ·), as the sum law says; only the entropy clause and (b), which count #I, ask I finite.

### 2.9 The entropy ceiling of tagged trimmed signals

Let k be a kit of K (RestrictionSpacesOfStations §1.4), coord_L : O_K^L ≅ ℤ^(L × Arch K) its coordinates and surcharge(k) = log D + cost + 1 its surcharge (RestrictionSpacesOfStationsPartII §1.3). For f : α → O_K^L, Trim(k, w, f) means |coord_L(f(a))_j| ≤ e^w for all a and j. For stamps s_i (i ∈ I finite) and n ∈ ℕ, profiles(s, n) is the family (i, σ) ↦ entry(n, s_i, σ) of entries of K (1.3), and slush(n, b, d, w, o) = o + 100·log(4 + (o + w) + 2d·(nb + 1)). Write t_i, ℓ_i and m_i for t_(s_i), ℓ_(s_i) and m_(s_i)(n).

**Statement.**

(a) Trim(k, w, f) gives |σ(f(a)_i)| ≤ e^(surcharge(k) + w) for every σ ∈ Arch K. If the bands of the s_i are pairwise ordered (b_i ≤ a_j or b_j ≤ a_i for i ≠ j), profiles(s, n) is separated (PressureLawsAndTaggedPackets §2.6). ℓ_s ≤ 1 for a stamp s. For K Galois: ℓ(profiles(s, n)) = Σ_i m_iℓ_i and breadth(profiles(s, n)) = Σ_i m_i; n·Σ_i t_iℓ_i ≤ ℓ(profiles(s, n)) ≤ breadth(profiles(s, n)); and breadth(profiles(s, n)) ≤ #I·(nb + 1) when every t_i ≤ b.

(b) (the ceiling) Let K be Galois, P a setup over K with Harvest (PressureLawsAndTaggedPackets §2.6), x a desk on α, the bands of the s_i pairwise ordered, t_i ≤ b for every i, w ≥ 0, Trim(k, w, f) and Tagged_x(entry(n, s_i, σ), f(·)(j)) for all i, σ and j ∈ L. Then H_x(f) ≤ C·(max(0, w − n·Σ_i t_iℓ_i) + slush(n, b, #I, w, surcharge(k))).

Route (T1).
- (a) The first bound of RestrictionSpacesOfStationsPartII §1.3(b); ordered bands are disjoint open intervals; ℓ_s = log(b/a) ≤ log 2 < 1 (RestrictionSpacesOfStations §1.6(b)); wt·Σ over I × Gal of a function of i is Σ_i of it, as #Gal = D (Mathlib `IsGalois.card_aut_eq_finrank`); n·t_i ≤ m_i = ⌈n·t_i⌉ < n·t_i + 1 ≤ nb + 1, and ℓ_i ≤ 1.
- (b) The second clause of Harvest with J = L, the separated family profiles(s, n) and B = surcharge(k) + w ≥ 0, the sizes coming from (a): wt·H_x(f) ≤ #L·(max(0, B − ℓ(e)) + 100·log(4 + B + breadth(e) + ℓ(e))). Multiply by D. As ℓ(e) ≥ n·Σ_i t_iℓ_i and surcharge(k) ≥ 0, max(0, surcharge(k) + w − ℓ(e)) ≤ max(0, w − n·Σ_i t_iℓ_i) + surcharge(k); as ℓ(e) ≤ breadth(e) ≤ #I·(nb + 1) and log is monotone, the logarithm is at most log(4 + (surcharge(k) + w) + 2#I·(nb + 1)).

Comparison: the paragraph after M2 Theorem 8.19 (p. 175) bounds the entropy of wide outputs by Σ_j w_j + w − µ + ϵ∗ per ωSndN, and, under the theorem's third condition, every output with (w − µ)⁺ in place of w − µ; here the bound is unnormalised, n·Σ_i t_iℓ_i plays the part of nµ and slush that of the error.

*Needs:* §1.3; PressureLawsAndTaggedPackets §2.6; RestrictionSpacesOfStations §§1.4 and 1.6; RestrictionSpacesOfStationsPartII §1.3; Mathlib `IsGalois.card_aut_eq_finrank`.

Locators: OAI26lib Fr/Ceiling.lean (Trim, profiles, sep_profiles, ell_profiles, breadth_profiles, slush, ceiling).

*Status:* definitions; T1.

**Checks.**
- *A computed profile.* For K = ℚ(i) (D = 2), the stamps ((1, 1.5), t = 1/2) and ((1.5, 2), t = 1), whose bands are ordered, and n = 4: m = (2, 4), ℓ(profiles) = 2·log 1.5 + 4·log(4/3) ≈ 1.961659, equal to n·Σ_i t_iℓ_i because both n·t_i are integers; breadth = 6 ≤ #I·(nb + 1) = 10 for b = 1.
- *Ordered bands are needed.* For the bands (1, 1.6) and (1.4, 2) the entries of one colour have overlapping bands, the profile is not separated, and Harvest does not apply.
- *No stamps.* For I empty, ℓ = breadth = 0 and the ceiling is the untagged bound C·(w + o + 100·log(4 + o + w)) of Harvest; at w = 0 and o = 1 it is C·slush(n, b, 0, 0, 1) = C·(1 + 100·log 5) ≈ 161.943791·C for every n and b, while one stamp, at n = 3 and b = 1, raises the slush to slush(3, 1, 1, 0, 1) = 1 + 100·log 13 ≈ 257.494936.
- *All three terms at work.* For one stamp ((1, 2), t = 1), n = 2, b = 1, w = 2 and surcharge o = 1, the maximum is 2 − 2·log 2 ≈ 0.613706 and slush(2, 1, 1, 2, 1) = 1 + 100·log 13 ≈ 257.494936, so the ceiling is ≈ 258.108642·C; without the factor n in n·Σ_i t_iℓ_i the maximum would be 2 − log 2 ≈ 1.306853.

### 2.10 Masked caps and the coat

Let k be a kit and L finite. Rod = O_K^L. For a ∈ Rod, Fits(k, w, a) means |coord_L(a)_j| ≤ e^w for every j; Bounds(k, u, v)(a₁, a₂) = Fits(k, u, a₁) ∧ Fits(k, v, a₂); and the *masked cap* is mcap(n, s, b, u, v, o) = u + 2 + max(0, v − n·t_sℓ_s) + slush(n, b, 1, v, o). Assume Grading.

**Statement.**

(a) If J is finite with #J ≤ e^d and Fits(k, u, a_j) for every j, then Fits(k, u + d, Σ_j a_j). Trim(k, u, f) and u ≥ 0 give H_x(f) ≤ C·(u + 2).

(b) Assume PrismAPI, K Galois and Harvest(P). Let u, v ≥ 0, t_s ≤ b, A : Gal → K^(L×L) and f : α → Rod × Rod with Bounds(k, u, v) at every value and dyeMask(n, s, A)(x, f). Then H_x(f) ≤ C·mcap(n, s, b, u, v, surcharge(k)); for f injective this bounds e_x.

(c) (the coat) Assume PrismAPI, K Galois and Harvest(P). If u + d ≥ 0, v + d ≥ 0, t_s ≤ b and M + 1 ≤ e^d (M ∈ ℕ), then Envelope(dyeMask(n, s, A), Bounds(k, u, v), M, C·mcap(n, s, b, u + d, v + d, surcharge(k))) (2.6(c)).

(b′), (c′) (b) and (c) hold without assuming PrismAPI.

Route (T1).
- (a) |Σ_j c_j| ≤ #J·e^u ≤ e^(u + d) coordinatewise; for the entropy, 2.8(a) for the deck mk(single x, 0, f) with the injective homomorphism coord_L, #(L × Arch K) = C (Mathlib `NumberField.Embeddings.card`), and ent mk(single x, 0, f) = H_x(f).
- (b) For f injective, take a reveal (k′, ρ) of f₁ = pr₁ ∘ f on x (PressureLawsAndTaggedPacketsPartXI §1.2(a)). The mask passes to k′ along Carries(x, id; k′, id), and Vanish_(k′)(f₁) makes it the tags of f₂ = pr₂ ∘ f (1.4(c)). Then e_(k′) = H_(k′)(f) ≤ H_(k′)(f₁) + H_(k′)(f₂) = H_(k′)(f₂) (PressureLawsAndTaggedPacketsPartIV §1.1(f), with H_(k′)(f₁) = 0) and e_x = H_x(f₁) + e_(k′); H_x(f₁) ≤ C·(u + 2) by (a), and H_(k′)(f₂) ≤ C·(max(0, v − n·t_sℓ_s) + slush(n, b, 1, v, surcharge(k))) by 2.9(b) with the one stamp s. For general f, the image desk of (x, f) (PressureLawsAndTaggedPackets §2.3) has e = H_x(f), an injective signal, and the mask along Carries.
- (c) A sum of #J ≤ M + 1 ≤ e^d masked maps is masked (1.1(a)) and has Bounds(k, u + d, v + d) by (a); then (b) at u + d and v + d.
- (b′), (c′) The same routes with 1.4(c′).

*Needs:* §§1.1, 1.4, 2.6, 2.8 and 2.9; PressureLawsAndTaggedPackets §§2.3 and 2.6; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §1.1; PressureLawsAndTaggedPacketsPartV §1.2; PressureLawsAndTaggedPacketsPartXI §1.2; RestrictionSpacesOfStations §§1.4 and 1.6; RestrictionSpacesOfStationsPartII §1.3; Mathlib `NumberField.Embeddings.card`.

Locators: OAI26lib Fr/Coat.lean (Rod, Fits, Bounds, fits_sum, trim_cap, cap, masked_cap, coat).

*Status:* definitions; T1.

**Checks.**
- *A computed cap.* For n = 2, the stamp ((1, 2), t = 1), b = 1, u = v = 1 and o = 1: v − n·tℓ = 1 − 2·log 2 ≈ −0.386294, so the maximum is 0, and mcap = 1 + 2 + 0 + (1 + 100·log 12) ≈ 252.490665.
- *The empty sum.* For J empty the sum is the zero map, of entropy 0, and the coat's bound is nonnegative because mcap ≥ u + d + 2 + slush > 0 for u + d ≥ 0.

### 2.11 Granules and exact sequences

**Statement.**

(a) For m ∈ ℕ, b ∈ ℝ and n ∈ ℤ, chunk(m, b, n) is ⌊n/m⌋ read in ℤ/side(b − log m). If m > 0, |i − j| < e^b, chunk(m, b, i) = chunk(m, b, j) and i ≡ j mod m, then i = j. If g ≤ w, then log side(w) ≤ w + e^(−g).

In the companion Lean file the chunk is `chunk`, and the separation of (a) is `eq_of_chunk_eq_of_modEq`.

(b) Under Grading: H_x(f) ≤ log #A for f : α → A with A finite; for β finite, g ≤ w − log m and f : α → ℤ^β, H_x(a ↦ (chunk(m, w + e^(−g), f(a)_i))_i) ≤ #β·(w − log m + 2e^(−g)).

(c) Under Grading, let x be a desk on α, v a finite place or none, h ≥ 0, I finite, f : α → A, g : α → B, r_i : α → β (i ∈ I) and q ∈ ℝ, such that g(a) = g(b) and r_i(a) = r_i(b) for all i imply f(a) = f(b), and Q_x(v, 0, t + exact(h, r_i)) ≤ Q_x(v, 0, t) + q for every i and every test t. Then Q_x(v, 0, exact(h, f)) ≤ h·H_x(g) + #I·q.

Route (T1).
- (a) i − j = (⌊i/m⌋ − ⌊j/m⌋)·m, so |⌊i/m⌋ − ⌊j/m⌋| < e^(b − log m) ≤ side(b − log m), and 2.7(a). side(w) < e^w + 1 ≤ e^w·(1 + e^(−g)), as e^(w − g) ≥ 1, and log(1 + y) ≤ y (Mathlib `Real.log_le_sub_one_of_pos`).
- (b) The flow law ent ≤ rangeLog (PressureLawsAndTaggedPackets §1.8); the values lie in (ℤ/side(w + e^(−g) − log m))^β, and (a) with g ≤ w + e^(−g) − log m.
- (c) Induction on subsets s ⊆ I: Q(v, 0, exact(h, g) + Σ_(i∈s) exact(h, r_i)) ≤ h·H_x(g) + #s·q, starting from the flow law Q(v, 0, exact(h, g)) ≤ h·ent g (PressureLawsAndTaggedPackets §1.8). The hypothesis on f gives exact(h, f) ≤ exact(h, g) + Σ_i exact(h, r_i) (PressureLawsAndTaggedPackets §1.6), and Q is monotone in the test (PressureLawsAndTaggedPacketsPartIV §1.1(a)).

*Needs:* §2.7; PressureLawsAndTaggedPackets §§1.6, 1.8 and 2.3; PressureLawsAndTaggedPacketsPartIV §1.1; Mathlib `Real.log_le_sub_one_of_pos`.

Locators: OAI26lib Fr/Granule.lean (chunk, chunk_sep, log_side_fine, range_size, chunk_cost, exact_sequence).

*Status:* definitions; T1.

**Checks.**
- *A chunk separates.* For m = 3 and b = 2, side(2 − log 3) = ⌈e²/3⌉ = 3. The integers 7 and 1 are congruent mod 3 at distance 6 < e² ≈ 7.389, and their chunks 2 and 0 differ, as (a) requires; 10 and 1 are congruent mod 3 with equal chunks (⌊10/3⌋ = 3 ≡ 0 = ⌊1/3⌋ mod 3), and they are distinct at distance 9 > e², so the distance hypothesis is needed.
- *The fine bound.* For w = g = 1/2: log side(1/2) = log 2 ≈ 0.693147 ≤ 1/2 + e^(−1/2) ≈ 1.106531; for w = 3, g = 1: log 21 ≈ 3.044522 ≤ 3 + e^(−1) ≈ 3.367879.

### Examples

The slices of a packet by 0 and by the identity (2.5); the diagonal deck with two equal columns (2.6); side(1) = 3 and the box X(1)² (2.7); the cube over ℤ with support {0, 1, 2} (2.8); the profile of two stamps over ℚ(i) (2.9); the masked cap at n = 2 (2.10); chunks of 7, 1 and 10 at m = 3 (2.11).

### Dependencies

2.5 needs 1.1, PressureLawsAndTaggedPackets §2.3, PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2, PressureLawsAndTaggedPacketsPartXI §1.2, RestrictionSpacesOfStations §§4.14 and 4.16 and SimultaneousArithmeticRealizationPartII §§1.1 and 1.2. 2.6 needs 1.1, 2.5, PressureLawsAndTaggedPackets §§1.7, 1.8 and 2.3, PressureLawsAndTaggedPacketsPartIV §1.1, PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2, RestrictionSpacesOfStations §§4.15 and 4.16 and SimultaneousArithmeticRealizationPartII §§1.1 and 1.2. 2.7 needs only the libraries. 2.8 needs 2.7, PressureLawsAndTaggedPackets §§1.7 and 1.8, PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 and SimultaneousArithmeticRealizationPartII §1.1. 2.9 needs 1.3, PressureLawsAndTaggedPackets §2.6, RestrictionSpacesOfStations §§1.4 and 1.6 and RestrictionSpacesOfStationsPartII §1.3. 2.10 needs 1.1, 1.4, 2.6, 2.8, 2.9, PressureLawsAndTaggedPackets §§2.3 and 2.6, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartIV §1.1, PressureLawsAndTaggedPacketsPartV §1.2, PressureLawsAndTaggedPacketsPartXI §1.2, RestrictionSpacesOfStations §§1.4 and 1.6 and RestrictionSpacesOfStationsPartII §1.3. 2.11 needs 2.7, PressureLawsAndTaggedPackets §§1.6, 1.8 and 2.3 and PressureLawsAndTaggedPacketsPartIV §1.1.

## Layer 3: tagged batches from the packet estimates

The packet estimates of PressureLawsAndTaggedPackets give tagged batches with coordinates in an integer box; copied along spreads they give loads of the dye mask and wheels whose pads are tagged in every colour. Twists by a common denominator turn the dye mask into hues of integral maps.

### 3.12 Swatches and paints from packets

Let k be a kit, w ∈ ℝ, s a stamp, n ∈ ℕ, m = m_s(n) and σ ∈ Gal. A batch b over K (PressureLawsAndTaggedPackets §1.10) is a *swatch* for (k, w, s, n, σ) if every kit coordinate of every lane value lies in X(w) (2.7) and every lane is Tagged(entry(n, s, σ)) (1.3). Put duty(s, n, c, g, w, Δ) = m·μ_b(s)·(w + m·(Δ + c·log(2/ℓ_s)) + c·g⁶/ℓ_s) and bill(s, n, g, N) = m·ℓ_s + N·m·e^(−g).

**Statement.**

(a) If a ℤ-basis (b_τ) of O_K has |σ(b_τ)| ≤ e^B for all σ ∈ Arch K and all τ, with B ≥ 0, then r_K ≤ 10·D·e^B, r_K the radius of PressureLawsAndTaggedPackets §2.12; for a kit k and w ≥ 10, r_K ≤ e^(surcharge(k) + w).

(b) Assume Packets(P, c) (PressureLawsAndTaggedPackets §2.12), m > 0 and g ≥ 1. If w ≥ 10, for each σ some batch b is a swatch for (k, w, s, n, σ) with D·w − bill(s, n, g, D) ≤ e_b and h_b ≤ duty(s, n, c, g, surcharge(k) + w, discFactor(m)·R_K/2). If w ≥ 0, some batch b is a swatch for (k, w, s, n, σ) for every σ at once, with D·(w − bill(s, n, g, 1)) ≤ e_b and h_b ≤ D·duty(s, n, c, g, w, 0).

(c) Under PrismAPI and K Galois, Copy(a, b) (PressureLawsAndTaggedPacketsPartXI §1.3(a)) and a swatch a for (k, w, s, n, σ) make b a swatch for (k, w, s, n, σ), with e_b = e_a and h_b ≤ h_a. Under Grading, for L nonempty and batches a_t (t in a finite set), there are a finite nonempty set I and batches b_t with lanes I × L and Copy(a_t, b_t) for every t; and for lanes I × L and y ∈ ℝ, y/#I = #L·(y/N) with N = #(I × L).

(c′) The first sentence of (c) holds without assuming PrismAPI.

(d) (the direct load) Assume Grading, PrismAPI, K Galois, L nonempty, Packets(P, c), m > 0, w ≥ 0, g ≥ 1 and A : Gal → K^(L×L). Some load p of (dyeMask(n, s, A), Bounds(k, 0, w)) (2.6(c), 2.10) has C·(w − bill(s, n, g, 1)) ≤ floor(p) and price(p) ≤ C·duty(s, n, c, g, w, 0).

(d′) (d) holds without assuming PrismAPI.

Route (T1 given the cited statements).
- (a) The integral basis gives a tiling of radius 1 + Σ_τ max_σ |har_σ(b_τ)| ≤ 1 + 2D·e^B (PressureLawsAndTaggedPacketsPartIV §4.8(b)–(c), with |har_σ(y)| ≤ 2|σ(y)|), and r_K is within 1 of the least radius, so r_K ≤ 2 + 2D·e^B ≤ 10·D·e^B, as D·e^B ≥ 1. For a kit take B = cost (RestrictionSpacesOfStations §1.4(a)): 10·D·e^cost ≤ D·e^cost·e^(1 + w) = e^(surcharge(k) + w), since e^(1 + w) ≥ e^11 ≥ 10.
- (b) The branch clause of Packets at κ = σ, with the band of s (b_s ≤ 2a_s), the set B of elements of O_K whose kit coordinates lie in X(w), whose conjugates are at most e^(surcharge(k) + w) (RestrictionSpacesOfStationsPartII §1.3(b)), and (a) for r_K: e ≥ log #B − m·ℓ_s − D·m·e^(−g), with log #B = D·log side(w) ≥ D·w (2.7(a)); a batch tagged (σ, band of s, m) has every lane Tagged(entry(n, s, σ)). The clause for all colours with the kit's basis and X(w) ⊆ ℤ, whose elements are at most e^w: e ≥ D·(log side(w) − m·ℓ_s − m·e^(−g)) ≥ D·(w − bill(s, n, g, 1)).
- (c) Out keeps the values of the signal and carries every lane from a lane (PressureLawsAndTaggedPacketsPartXI §1.3(a)), with the carry of hues (1.3(b)); I = Π_t (lanes of a_t), and b_t is the spread of a_t along I × L ≅ (lanes of a_t) × (Π_(t′≠t) lanes of a_(t′) × L) (PressureLawsAndTaggedPacketsPartXI §1.3(b)).
- (d) The second clause of (b) gives a batch b; spread it along the identity of (lanes of b) × L to a batch b′ with Copy(b, b′). The load has the lanes of b as blocks, the desk x of b′, and f(y)(i) = (0, j ↦ signal(y)(i, j)). The mask holds by 1.4(c), because constants vanish on every desk (PressureLawsAndTaggedPacketsPartXI §1.1(b)); Bounds(k, 0, w) holds by In(w) and |0| ≤ e^0. f is injective, so floor = e_x/#(lanes of b) = #L·e_(b′) = #L·e_b ≥ C·(w − bill(s, n, g, 1)); likewise price = #L·h_(b′) ≤ #L·h_b ≤ C·duty(s, n, c, g, w, 0).
- (c′), (d′) The same routes with 1.3(b′) and 1.4(c′); the carry of tags along Copy needs WAPI, which holds (PressureLawsAndTaggedPacketsPartIII §4.9(d)).

Comparison: M2 recalls before Definition 8.14 (p. 173) a one-record estimate, with e ≥ du − mλ − ϵdm and a height bound with the terms 12mR, Cm·log(2/λ) and (u + B)/(mϵλ), for each sector mass and on average; here the error is D·m·e^(−g), the discriminant term discFactor(m)·R_K/2, the remainder c·g⁶/ℓ_s, with no sector and no average.

*Needs:* §§1.3, 1.4, 2.6, 2.7 and 2.10; PressureLawsAndTaggedPackets §§1.10, 2.3 and 2.12; PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9; PressureLawsAndTaggedPacketsPartIV §4.8; PressureLawsAndTaggedPacketsPartXI §§1.1 and 1.3; RestrictionSpacesOfStations §§1.4 and 1.6; RestrictionSpacesOfStationsPartII §1.3.

Locators: OAI26lib Fr/Swatch.lean (duty, bill, Swatch, rad_le, mono_paint, all_paint, Swatch.copy, align, direct_load); RC/Analytic/Box.lean (rad_bound).

*Status:* T1 given the cited statements; (c′) and (d′) T1 from (c), (d) and the cited statements.

**Checks.**
- *The radius for ℚ(i).* The basis (1, i) has |σ(b_τ)| = 1, so B = 0 and (a) gives r ≤ 20; its Hartley matrix is ((1, 1), (1, −1)), the basis tiling has radius 1 + (1 + 1) = 3, and r ≤ 4.
- *The discriminant factor.* discFactor(m) = 1 for m = 1, 2, 4 and 4 for m = 3 (PressureLawsAndTaggedPackets §2.12), so the branch duty at m = 3 carries the term 3·2R_K.
- *Per lane against per desk.* For #I = 3 blocks, #L = 2 and a desk height 12, the price is 12/3 = 4 = #L·(12/6), the per-lane height times #L.

### 3.13 Wheels and the spin

A *wheel* of P on L consists of a finite nonempty set I, a desk x on α, rods : α → I → Rod × Rod and pads : α → I → Gal → Rod, such that a is determined by (rods(a), pads(a)). Put dutyB(k, s, n, c, g, w) = duty(s, n, c, g, surcharge(k) + w, discFactor(m)·R_K/2). The wheel is *ready* for (k, s, n, c, g, u, v, w) if:
1. for every i ∈ I, σ ∈ Gal and j ∈ L, the map a ↦ pads(a)(i)(σ)_j is Tagged_x(entry(n, s, σ));
2. every kit coordinate of every pad value lies in X(w);
3. every rod value satisfies Bounds(k, u, v);
4. C·(u + v + (D·w − bill(s, n, g, D))) ≤ e_x/#I;
5. ht_x/#I ≤ C·dutyB(k, s, n, c, g, w).

**Statement.**

(a) Under Grading, for I and L finite nonempty and w ∈ ℝ, some desk x on a type α and injective f : α → Rod^I have Fits(k, w, f(a)_i) for all a and i, C·w ≤ e_x/#I and ht_x ≤ 0.

(b) (the spin) Under Grading, PrismAPI, K Galois, L nonempty, Packets(P, c), m > 0, w ≥ 10 and g ≥ 1, for all reals u, v some wheel is ready for (k, s, n, c, g, u, v, w).

(b′) (b) holds without assuming PrismAPI.

Route (T1).
- (a) Grading's fresh desk on X(w)^(I × L × Arch K), with e = log # and ht = 0, and f the kit embedding (2.8(b)): e_x/#I = C·log side(w) ≥ C·w (2.7(a)).
- (b) 3.12(b) gives for each σ a swatch a_σ; 3.12(c) gives batches b_σ with lanes J × L and Copy(a_σ, b_σ), swatches again; (a) over J at u and at v gives desks x and y. The wheel has the desk pair(pair(x, y), Π_σ d(b_σ)) (PressureLawsAndTaggedPacketsPartXI §1.2(b)), rods from x and y and pads from the b_σ, tags along the carries of the product and the merges (1.3(b)). Its entropy is e_x + e_y + Σ_σ e(d(b_σ)), with e(d(b_σ))/#J = #L·e_(b_σ) ≥ #L·(D·w − bill(s, n, g, D)) summed over the D colours; its height is at most ht_x + ht_y + Σ_σ ht(d(b_σ)) ≤ Σ_σ ht(d(b_σ)), with ht(d(b_σ))/#J = #L·h_(b_σ) ≤ #L·dutyB(k, s, n, c, g, w).
- (b′) The same route with 3.12(c′).

*Needs:* §§1.3, 2.7, 2.8, 2.10 and 3.12; PressureLawsAndTaggedPackets §§2.3 and 2.12; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartXI §§1.2 and 1.3; RestrictionSpacesOfStations §§1.4 and 1.6; RestrictionSpacesOfStationsPartII §1.3.

Locators: OAI26lib Fr/Spin.lean (Wheel, dutyB, Wheel.Ready, rod_block, spin).

*Status:* definitions; T1.

**Checks.**
- *The fresh desk at two widths.* At w = 2.5, side = 13 and e_x/#I = C·log 13 ≈ 2.564949·C ≥ 2.5·C; at w = −1, X(−1) = {0}, the fresh desk has one point, e_x = 0 ≥ −C, and every rod is 0, which satisfies Fits(k, −1, 0).
- *The readiness bound at a computed point.* For K = ℚ(i) (D = 2), #L = 1, a stamp with m = 1 and ℓ_s = log 2, g = 1 and u = v = 0, w = 10: readiness 4 asks e_x/#I ≥ 2·(20 − log 2 − 2e^(−1)) ≈ 37.1422.

### 3.14 Common denominators and twists

A *fork* is A : Gal → K^(L×L). For d ∈ ℕ, Denom(A, d) means d > 0 and every d·A(σ) is integral (RestrictionSpacesOfStations §1.1). twist(A, d, σ)(p₁, p₂) = d·p₂ − act(d·A(σ))(p₁) ∈ O_K^L, with act of RestrictionSpacesOfStationsPartII §1.3(a), and flare(k, A, d, g, u, v) = max(u + max_σ rowHt(d·A(σ)), v + log d) + 2·surcharge(k) + g + 10, rowHt of RestrictionSpacesOfStations §1.1.

**Statement.**

(a) If every A(σ) is integral, Denom(A, 1); every fork has Denom(A, d) for some d.

(b) Denom(A, d) gives twist(A, d, σ)(p) = d·maskMap(A)(p)(σ) in K^L. If Denom(A, d), then under PrismAPI and K Galois, dyeMask(n, s, A)(x, f) holds exactly when Tagged_x(entry(n, s, σ), a ↦ twist(A, d, σ)(f(a))_i) holds for all σ and i.

(b′) The second sentence of (b) holds without assuming PrismAPI: if Denom(A, d) and K is Galois, the equivalence holds.

(c) Denom(A, d) gives v + g + 10 ≤ flare(k, A, d, g, u, v); flare(k, A, 1, g, u, v) = max(u + max_σ rowHt(A(σ)), v) + 2·surcharge(k) + g + 10; and Bounds(k, u, v)(p) gives Fits(k, flare(k, A, d, g, u, v) − g − 4, twist(A, d, σ)(p)).

Route (T1).
- (a) The entries of all A(σ) are finitely many elements of K, and a nonzero integer y makes y·x integral for each of them (Mathlib `exists_integral_multiples`, for ℤ ⊆ ℚ ⊆ K); take d = |y|. Equally, a common denominator t ≠ 0 in O_K (1.2(a)) and d = |N_(K/ℚ)(t)|, which lies in t·O_K (Mathlib `Ideal.absNorm_mem`).
- (b) act(d·A(σ)) is multiplication by d·A(σ), an integral matrix (RestrictionSpacesOfStationsPartII §1.3(a)); then 1.2(b) with d clearing a ↦ maskMap(A)(f(a))(σ)_i to the twist.
- (c) log d ≥ 0 and surcharge(k) ≥ 0. With q = flare − g − 10: |coord(d·p₂)| ≤ d·e^v = e^(v + log d) ≤ e^q; |coord(act(d·A(σ))(p₁))| ≤ e^(u + rowHt(d·A(σ)) + 2·surcharge(k)) ≤ e^q (RestrictionSpacesOfStationsPartII §1.3(b)); the sum is at most 2e^q ≤ e^(q + 6) = e^(flare − g − 4).
- (b′) The same route with 1.4(c′).

*Needs:* §§1.2 and 1.4; PressureLawsAndTaggedPacketsPartIII §3.7; RestrictionSpacesOfStations §§1.1, 1.4 and 1.6; RestrictionSpacesOfStationsPartII §1.3; Mathlib `exists_integral_multiples`, `Ideal.absNorm_mem`.

Locators: OAI26lib Fr/Twist.lean (Fork, Denomu, one_denom, exists_denomu, twist, twist_tag, flare, flare_one, twist_size).

*Status:* definitions; T1.

**Checks.**
- *A computed twist.* Over ℚ with one lane, A = (1/2) and the kit of cost 0 (surcharge 1): Denom(A, 1) fails and Denom(A, 2) holds; twist(A, 2, id)(p₁, p₂) = 2p₂ − p₁; flare(k, A, 2, 0, 0, 0) = log 2 + 2 + 10 ≈ 12.693147; Bounds(k, 0, 0) allows p₁, p₂ ∈ {−1, 0, 1}, whose twists lie in [−3, 3], inside e^(flare − 4) ≈ 5961.9.
- *The denominator is needed before act.* act reads the non-integral entry 1/2 as 0 (RestrictionSpacesOfStationsPartII §1.3, Checks), so act(A(σ)) itself would forget the fork; the twist is taken at d·A(σ), where act is multiplication.
- *Denom is needed in the equivalence of (b).* Over ℚ with one lane and A = (1/2), take d = 1, where Denom(A, 1) fails: twist(A, 1, id)(p₁, p₂) = p₂, act reading 1/2 as 0. For f = (u, 0) with u : α → ℤ, the right side is the tag of the zero map, which always holds, while the left side is shade(hue(n, s, id))(x, −u/2), that is hue(n, s, id)(x, u) by 1.2(b) with the clearing 2 and the dye law at −1 (1.3(b′)); without Denom(A, d) the equivalence would make every integer map tagged at every order. At d = 2 the twist of (u, 0) is −u, and both sides are hue(n, s, id)(x, u).

### Examples

The radius of ℚ(i), at most 4 (3.12); the fresh desk at w = 2.5 and at w = −1 (3.13); the twist 2p₂ − p₁ of the fork (1/2) over ℚ (3.14).

### Dependencies

3.12 needs 1.3, 1.4, 2.6, 2.7, 2.10, PressureLawsAndTaggedPackets §§1.10, 2.3 and 2.12, PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9, PressureLawsAndTaggedPacketsPartIV §4.8, PressureLawsAndTaggedPacketsPartXI §§1.1 and 1.3, RestrictionSpacesOfStations §§1.4 and 1.6 and RestrictionSpacesOfStationsPartII §1.3; its primed clauses are the ones that need PressureLawsAndTaggedPacketsPartIII §4.9. 3.13 needs 1.3, 2.7, 2.8, 2.10, 3.12, PressureLawsAndTaggedPackets §§2.3 and 2.12, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartXI §§1.2 and 1.3, RestrictionSpacesOfStations §§1.4 and 1.6 and RestrictionSpacesOfStationsPartII §1.3. 3.14 needs 1.2, 1.4, PressureLawsAndTaggedPacketsPartIII §3.7, RestrictionSpacesOfStations §§1.1, 1.4 and 1.6 and RestrictionSpacesOfStationsPartII §1.3.

## Layer 4: radial views from wise restriction systems

A restriction system on the slots of a station is wise when it splits every live slot at every notch into the parts below and above; the splitting conjugates the first projection into a family of idempotents of X(s), the dial, which is a radial view with the ranks of the parts.

### 4.15 Notches and wise restriction systems

Let z be station parameters at G (RestrictionSpacesOfStations §1.7), ℒ a length category at G with a signature (HyperfiniteLengthCategoriesPartIII §2.4), X a map from slots (RestrictionSpacesOfStations §1.6) to objects of ℒ and r(s, t) : X(s) → X(t) maps. A *notch* of a slot s is x ∈ ℝˢ with s.a < x < s.b; fore(s, x) = s|(s.a, x) and aft(s, x) = s|(x, s.b) are the restrictions of RestrictionSpacesOfStations §1.6(d). (X, r) is *wise* if X and r are legal (HyperfiniteLengthCategories §§4.9–4.11), r(s, s) = id for every live s (RestrictionSpacesOfStationsPartII §1.1(a)), r(t, u) ∘ r(s, t) = r(s, u) for live s, t ≤ s and u ≤ t, and for live s and a notch x the pair map (r(s, fore(s, x)), r(s, aft(s, x))) : X(s) → X(fore) × X(aft) is bijective (binary products and bijective maps of HyperfiniteLengthCategoriesPartIII §§3.10 and 3.13).

**Statement.**

(a) For a notch x of s: fore(s, x) ≤ s and aft(s, x) ≤ s; (s.a, x) and (x, s.b) are cells of s; fore ends and aft begins at x, so they are apart; μ_s = μ_fore + μ_aft; and t ≤ s gives t ≤ fore if t.b ≤ x and t ≤ aft if x ≤ t.a.

(b) For (X, r) wise, put dial(s)(x) = (pair map)⁻¹ ∘ (r(s, fore), 0) if s is live and x is a notch of s, dial(s)(x) = id if s.b ≤ x, and dial(s)(x) = 0 otherwise. Then dial(s) is a radial view of X(s) (RestrictionSpacesOfStations §3.11(b)), legal in (X, r). For live s:
- dial(s) is a radial view on [s.a, s.b];
- two elements of X(s) with equal images under r(s, t) for every t ≤ s with t.b ≤ x or x ≤ t.a are equal;
- for a notch x, r(s, fore) ∘ dial(s)(x) = r(s, fore) and r(s, aft) ∘ dial(s)(x) = 0;
- for t ≤ s, r(s, t) ∘ dial(s)(x) is r(s, t) if t.b ≤ x and 0 if x ≤ t.a; and r(s, t) ∘ dial(s)(x) = dial(t)(x) ∘ r(s, t);
- for (Y, q) wise and maps f(t) : X(t) → Y(t) with q(s, t) ∘ f(s) = f(t) ∘ r(s, t) for t ≤ s, dial_q(s)(x) ∘ f(s) = f(s) ∘ dial_r(s)(x);
- rank dial(s)(x) = dim X(fore(s, x)) for a notch x.

(c) If s is live, k ∈ R_G and dim X(t) = k·res μ_t for every slot t ≤ s, the radial slice of dial(s) over a cell (x, y) of s has rank k·res μ_s(x, y).

Route (T1).
- (a) RestrictionSpacesOfStations §1.6(c)–(d).
- (b) Maps agreeing on elements are equal (HyperfiniteLengthCategoriesPartIII §3.12(a)). Separation: x ≥ s.b or x ≤ s.a by t = s, and otherwise injectivity of the pair map. The halves from pair map ∘ inverse = id; the clauses on t ≤ s from r(s, t) = r(fore, t) ∘ r(s, fore), respectively through aft, fore and aft being live (RestrictionSpacesOfStationsPartII §1.1(c)). The commutations and dial(x) ∘ dial(y) = dial(min(x, y)) by separation; dial(s.a) = 0 and dial(s.b) = id. Rank: r(s, fore) is onto and ker dial(s)(x) = ker r(s, fore), then rank–nullity (HyperfiniteLengthCategoriesPartIII §3.12(c)).
- (c) rank dial(s)(y′) = k·res μ_s(s.a, y′) for s.a ≤ y′ ≤ s.b: 0 at s.a, dim X(s) = k·res μ_s at s.b, and dim X(fore) with μ_fore = μ_s(s.a, y′) at a notch. The rank of a radial slice is the difference of the ranks (RestrictionSpacesOfStations §3.11(c)). res is additive on arguments moderate at G (HyperfiniteLengthCategoriesPartII §2.6): μ_s(s.a, x) and μ_s(x, y) lie in [0, t_s], and t_s is moderate at d for live s (RestrictionSpacesOfStationsPartII §1.1(c)), hence at G, as d < of(bar) ≤ r < G (RestrictionSpacesOfStationsPartII §1.1(a)–(b); RestrictionSpacesOfStations §1.7(a); HyperfiniteLengthCategoriesPartII §§1.2(c)–(d) and 1.4(b)); and μ_s(s.a, x) + μ_s(x, y) = μ_s(s.a, y).

Classification: dial(s) is a resolution of the identity in the algebraic form of RestrictionSpacesOfStations §3.11(d): a splitting X(s) ≅ X(fore) × X(aft) conjugates the first projection to an idempotent of X(s), and wise systems supply these splittings compatibly with restriction. The spectral families of orthogonal projections on a Hilbert space (UnboundedOperators §1.5) are its counterpart in analysis, compared only. With k ≥ 0 and val k ≼ 1, (c) says that dial(s) is sized on (s, k) (RestrictionSpacesOfStations §3.12).

*Needs:* RestrictionSpacesOfStations §§1.6, 1.7, 3.11 and 3.12; RestrictionSpacesOfStationsPartII §1.1; and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib Fr/Dial.lean (Notch, fore, aft, Wise, dial, legal_dial, dial_res, dial_map, notch_rank, dial_rank).

*Status:* definitions; T1.

**Checks.**
- *Fine lengths add at a notch.* For s = ((1, 2), t = 1) and x = 1.5: μ_fore = log 1.5 ≈ 0.405465, μ_aft = log(4/3) ≈ 0.287682, and the sum is log 2 ≈ 0.693147 = μ_s.
- *Complementary ranks.* At a notch, dial(s)(x) and id − dial(s)(x) have ranks dim X(fore) and dim X(aft), whose sum is dim X(s) by the bijective pair map.
- *0 below, id above.* The reversed convention (id for x ≤ s.a, 0 for x ≥ s.b) fails dial(x) ∘ dial(y) = dial(min(x, y)) at x ≤ s.a < s.b ≤ y whenever X(s) ≠ 0: the composite is id ∘ 0 = 0, while dial(min(x, y)) = id.

### Examples

The notch 1.5 of the slot ((1, 2), t = 1), with fine lengths log 1.5 and log(4/3) (4.15).

### Dependencies

4.15 needs RestrictionSpacesOfStations §§1.6, 1.7, 3.11 and 3.12; RestrictionSpacesOfStationsPartII §1.1; HyperfiniteLengthCategories §§2.4, 4.9, 4.10 and 4.11; HyperfiniteLengthCategoriesPartII §§1.2, 1.4 and 2.6; and HyperfiniteLengthCategoriesPartIII §§2.4, 3.10, 3.12 and 3.13.

## Layer 5: lattice values at a prism and the discount

At a prism, what a world hears of an integer payload through a ray is an R-module, and its dual with respect to the pane is the module of coefficient rows. Blends of a signal by such rows land in the ghost lattice of a cabin plus a crate when the signal is posted, that is divisible by the branch powers; weaves turn this into a lattice value of a letter, mesh coupons collect values over the cells of a mesh into a bound on the cost of reading digits, and the discount reads that bound for masked signals at an atlas.

Throughout the layer, fix a prism P at (v, J) (PressureLawsAndTaggedPacketsPartIII §3.7) with local ring R, element u, mesh μ, residue count q and map : R → A_inf, and its ring T = R ⊗ O_K with F, ι, κ and O (RestrictionSpacesOfStationsPartIV §§1.4 and 2.6).

### 5.16 Hearing, coefficient modules and blends

The panes, rays, hearing and values below are the pane and probe data that the route of PressureLawsAndTaggedPacketsPartIV §3.7 uses for the rebates. A *pane* D (RestrictionSpacesOfStationsPartV §1.1) is a pair (k_D, d_D) of naturals; its ideal is 𝔡 = (p^(k_D), u^(d_D)) of R, and for a finite set N, floor_D(N) = 𝔡^N ⊆ R^N. For an R-submodule X of R^N, dual(X) = {r ∈ R^N : r·y ∈ 𝔡 for every y ∈ X}, with r·y = Σ_i r_i·y_i. A *ray* Ra = (D, E, c) is a pane, a frame E and a band c = (c.a, c.b), with the label (E, slab_E(c), k_D) (PressureLawsAndTaggedPackets §1.5). For a world w at p on a finite type α, h ∈ ℝ and x : α → ℤ^N, the *hearing* is hears(h, w, x) = {r ∈ R^N : Hit_w(label, 0, h, a ↦ map(r·x(a)))}, the integer coordinates of x being read in R, an R-submodule of R^N; Reach(h) means c.b·h ≤ d_D·μ; and the *coefficient module* is coef(h, w) = dual(hears(h, w, (e_a)_a)) ⊆ R^α, e_a the a-th unit vector. For f : α → O_K, wave(w, E, c)(f) ∈ W(A_w) ⊗ O_K is the projection to slab_E(c) of the signal of f (PressureLawsAndTaggedPackets §§1.4 and 1.5), and waves(x)(l) = wave(w, E, c)(x(·)(l)) for x : α → O_K^L. overMap : T → W(A_w) ⊗ O_K is induced by map and the scalar map A_inf → W(A_w); for a T-submodule X of T^L, extend(X) is the W(A_w) ⊗ O_K-span of overMap(X). *Value*(D, w, E, c, z, ρ) means: some T-submodule X of T^L containing (π^(k_D), U^(d_D))^L has waves(z) ∈ extend(X) and ρ ≤ len(X, T^L) (RestrictionSpacesOfStationsPartIV §1.1). In waves, extend and Value, L is any finite set of lanes; 5.18(b) and 5.19 take them on the lanes Gal × L. For c : α → R and x : α → O_K^L, blend(c, x) = Σ_a ι(c(a) ⊗ 1)·κ(x(a)) ∈ F^L; spot(w)(a) = proj_(E, slab_E(c))(e_a) ∈ W(A_w); and for y : α → T, overcast(w, y) = Σ_a spot(w)(a)·overMap(y(a)) and undercast(c, y) = ι(Σ_a c(a)·y(a)).

**Statement.**

(a) Let N be finite, x : α → ℤ^N and r ∈ R^N. Under Reach(h): dual(coef(h, w)) = hears(h, w, (e_a)_a); r ∈ hears(h, w, x) exactly when (Σ_a c(a)·x(a))·r ∈ 𝔡 for every c ∈ coef(h, w); and for an R-submodule X of R^N containing floor_D(N), dual(X) ⊆ hears(h, w, x) exactly when Σ_a c(a)·x(a) ∈ X for every c ∈ coef(h, w).

(b) blend is additive in x; if A·x(a) = y(a) in K^L for every a (A ∈ K^(L×L)), then blend(c, y) = κ(A)·blend(c, x); blend(c, x) ∈ O^L; undercast(c, (1 ⊗ x(a)_i)_a) = blend(c, x)_i; and overcast(w, 1 ⊗ f) = wave(w, E, c)(f).

(c) Under Reach(h), for c ∈ coef(h, w): if a T-submodule X of T^L contains (π^(k_D), U^(d_D))^L and Σ_a spot(w)(a)·overMap(y(a)) ∈ extend(X) for y : α → T^L, then Σ_a c(a)·y(a) ∈ X; and if overMap(t) divides overcast(w, y) for t ∈ T and y : α → T, then undercast(c, y) ∈ I(t) + crate(k_D, d_D) (RestrictionSpacesOfStationsPartIV §§1.5 and 2.9).

(d) For R-submodules X, H of R^N containing floor_D(N), a ∈ R and the R-submodule Y = {y : a·y ∈ X} (the preimage of X under multiplication by a): dual(Y) ⊆ H exactly when a·r ∈ H for every r ∈ dual(X). For N finite, an integer payload x : α → ℤ^N, r ∈ R^N and e ∈ ℕ: u^e·r ∈ hears(h, w, x) exactly when Hit_w(label, −e·μ, h, a ↦ map(r·x(a))); for t ≥ 0, t·c.b ≤ e·μ and r ∈ hears(h − t, w, x) give u^e·r ∈ hears(h, w, x); and e·μ ≤ t·c.a and u^e·r ∈ hears(h, w, x) give r ∈ hears(h − t, w, x).

(e) (salvage) For a T-submodule X of T^N, x, y : α → O_K^N with 1 ⊗ y(a) ∈ X for every a, and δ : N → T with δ(i)·e_i ∈ X and overMap(δ(i)) dividing wave(w, E, c)(x(·)_i − y(·)_i) for every i: waves(x) ∈ extend(X).

Route.
- That hears(h, w, x) is an R-submodule (T2, the library's steps): the zero map hits, Deep_k(c, 0) holding for every c (PressureLawsAndTaggedPackets §1.4, Checks); Hit is closed under sums of maps, from the closure of Deep_k under sums (RC/W/Slope.lean, World.Hit.add); and r ↦ (a ↦ map(r·x(a))) is additive and sends c·r to map(c) times the map of r, Hit being closed under multiplication by an element of A_inf (RP/Ray.lean, tone_add, tone_smul and hears; RP/ScalarHit.lean, hit_zero and hit_smul).
- (b), (e) (T1) Linearity of ι, κ and of the projection; κ(a) = ι(1 ⊗ a) (RestrictionSpacesOfStationsPartIV §1.4(a)); the projected signal of f is Σ_a proj(e_a)·(1 ⊗ f(a)) for α finite (the route of PressureLawsAndTaggedPacketsPartXI §1.1(a)). For (e), waves(y) is the combination of the overMap(1 ⊗ y(a)) with the coefficients spot(w)(a), and waves(x) − waves(y) = Σ_i (quotient)·overMap(δ(i)·e_i).
- (a), (c), (d) (T2, the library's steps) Reach(h) gives floor_D(N) ⊆ hears (RP/Ray.lean), and dual(dual(X)) = X for floor_D(N) ⊆ X (Re/Local/Dual.lean); a projected combination in the image of 𝔡 gives hearing; the coordinates of extend(X) pair with dual(X) into the image of 𝔡 (RP/Extend.lean), and the second clause of (c) is the first on the one-lane plane through t; map(u) is Teichmüller with |ghost_0(map(u))| = e^(−μ) (PressureLawsAndTaggedPacketsPartIII §3.7), so multiplying by u^e shifts the intercept of Hit by −e·μ (RP/ScalarHit.lean), and c.a < q₁ < c.b on the slab compares the intercepts.

Comparison: M2 Definition 8.20 (p. 176) and §8.2.5 price joint equations on rectangles of digits by rows of Witt scalars; here a coefficient row annihilates every heard payload modulo the pane.

*Needs:* PressureLawsAndTaggedPackets §§1.4 and 1.5; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §3.7; PressureLawsAndTaggedPacketsPartXI §1.1; RestrictionSpacesOfStationsPartIV §§1.1, 1.4, 1.5 and 2.9; RestrictionSpacesOfStationsPartV §1.1.

Locators: OAI26lib RP/Blend.lean (palette, dual_palette, heard_iff, hears_iff, blend); RP/HueLink.lean (flare, overcast, undercast, of_wave, of_blend); RP/Reel.lean (heard_u, played_lo, played_hi); RP/Salvage.lean (salvage); RP/ScalarHit.lean (hit_zero, hit_smul) and RC/W/Slope.lean (World.Hit.add); the objects RP/{Ray, Wave, Extend, Value}.lean and Re/Local/{Annex, Dual}.lean.

*Status:* definitions; (b) and (e) T1; that the hearing is an R-submodule, and (a), (c) and (d), T2.

**Checks.**
- *The pane with k_D = 0.* Then 𝔡 = R, floor_D(N) = R^N and dual(X) = R^N for every X; a T-submodule containing (1, U^(d_D))^L is T^L, of length 0 over T^L, and waves(z) ∈ extend(T^L) always; so Value(D, w, E, c, z, ρ) holds exactly when ρ ≤ 0.
- *The windows of (d).* With μ = 0.1, e = 2 and the band c = (1, 1.5), multiplying by u² keeps hearing at the depth raised by every t ≤ 0.2/1.5 ≈ 0.133333, and dividing gives hearing at the depth lowered by every t ≥ 0.2; for t between the two, neither clause applies, the slab having positive width.
- *Blends of constants.* For x constant with value z ∈ O_K^L, blend(c, x) = ι((Σ_a c(a)) ⊗ 1)·κ(z).

### 5.17 Posted tags; dispatch, solo and duo

Write d_D for the depth of a pane D = (k_D, d_D), independently of the natural denominators d below. Let X = (j, m) be a cabin (RestrictionSpacesOfStationsPartIV §4.16) with code c_X, branch powers β_X(σ) = β(j, σ)^m, ghost lattice g_X, lat = lat(c_X) and sep = sep(j, m). For a ray, a world w and f : α → O_K, *Posted*_X(Ra, w, σ, f) means that overMap(β_X(σ)) divides wave(w, E, c)(f). Let K be Galois and α finite.

**Statement.**

(a) If overMap(β_X(σ)) divides y for every σ, then overMap(c_X) divides y. If 0 ≠ d ∈ ℕ, t ∈ T, y : α → T, Posted_X(Ra, w, σ, f) and d·ι(y(a)) ≡ ι(t)·κ(f(a)) mod β_X(σ) for every a, then overMap(β_X(σ)) divides overcast(w, y).

(b) (dispatch) Under Reach(h), for c ∈ coef(h, w), x : α → lat, 0 ≠ d ∈ ℕ, t ∈ T and f : Gal → α → O_K with Posted_X(Ra, w, σ, f(σ)) and d·x(a) ≡ ι(t)·κ(f(σ)(a)) mod β_X(σ) for all σ and a: Σ_a ι(c(a) ⊗ 1)·x(a) ∈ g_X + crate(k_D, d_D).

(c) For z ∈ O_K^L, κ ∘ z ∈ lat^L, and blend(c, x) = Σ_a ι(c(a) ⊗ 1)·κ(x(a)) for x : α → O_K^L. (solo) Under Reach(h), for c ∈ coef(h, w) and x with Posted_X(Ra, w, σ, x(·)_i) for all σ and i: blend(c, x) ∈ g_X^L + crate(k_D, d_D)^L.

(d) If r realises A at X (RestrictionSpacesOfStationsPartIV §4.17) and d·A(σ) is integral, then κ(act(d·A(σ))(x)_i) ≡ d·r(κ ∘ x)_i mod β_X(σ). (duo) If moreover Reach(h), c ∈ coef(h, w), t ∈ T with ι(t)·r(lat^L) ⊆ lat^L, d ≠ 0, every d·A(σ) integral, and Posted_X(Ra, w, σ, a ↦ d·y(a)_i − act(d·A(σ))(x(a))_i) for all σ and i, then ι(t)·(blend(c, y) − r(blend(c, x))) ∈ g_X^L + crate(k_D, d_D)^L.

Route.
- (a) (T2, the library's steps) c_X is the product of the branch powers β_X(σ), each clean (RestrictionSpacesOfStationsPartIV §3.10), and products of powers of distinct branch elements dividing an element divide it (PressureLawsAndTaggedPacketsPartIII §4.9(a)); d is cancelled, its evaluation at the node being nonzero.
- (b)–(d) (T1 given (a) and 5.16(c)) Write x(a) ≡ ι(y(a)) mod c_X with y(a) ∈ T, as lat = O + I(c_X) (RestrictionSpacesOfStationsPartIV §2.6(a)); (a) for each σ, then for c_X; 5.16(c) with t = c_X gives undercast(c, y) ∈ g_X + crate(k_D, d_D), and x(a) − ι(y(a)) ∈ g_X. Solo is dispatch lane by lane with d = t = 1. The congruence of (d) holds entry by entry (RestrictionSpacesOfStationsPartIV §§3.12 and 4.17), congruence being a ring congruence (RestrictionSpacesOfStationsPartIV §1.5(a)); duo is dispatch for z(a) = ι(t)·(κ ∘ y(a) − r(κ ∘ x(a))) ∈ lat^L.
- The forks of RestrictionSpacesOfStationsPartIV §2.7 enter through its §3.10 alone, whose branch powers fork pairwise; no focus is used here.

Comparison: M2 Definition 8.16 (p. 174) maps (y, (x_j)) to the residues (y − Σ_j A_ji x_j)_i in ⊕_i (T/β_i^(m_i))^N; dispatch and duo put coefficient blends of such residues in the ghost lattice plus a crate.

*Needs:* §5.16; PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9; RestrictionSpacesOfStationsPartII §1.3; RestrictionSpacesOfStationsPartIV §§1.4, 1.5, 2.6, 2.7, 2.9, 3.10, 3.12, 4.15, 4.16 and 4.17.

Locators: OAI26lib RM/Dispatch.lean (Posted, combine_over, overcast_branch, dispatch); RM/Bundle.lean (cast, sum_blend, solo, Letter.duo).

*Status:* (a) T2; (b)–(d) T1 given (a) and 5.16(c).

**Checks.**
- *Order zero.* For a cabin with m = 0, β_X(σ) = 1, every Posted holds, and g_X = F (RestrictionSpacesOfStationsPartIV §4.16(b)): dispatch, solo and duo hold with nothing to prove.
- *The rationals.* For K = ℚ there is one colour, c_X = β_X(id) = X_j^m, and the first clause of (a) is the identity.

### 5.18 Weaves and the value of a letter

For a cabin X put I = Gal × L and let braid : T^I → F^L be braid(y)_i = st(σ ↦ ι(y(σ, i))), the stitching of RestrictionSpacesOfStationsPartIV §3.10 at the branch powers of X; for a T-submodule Θ of F^L, weave(Θ) = braid⁻¹(Θ).

**Statement.**

(a) braid(y)_i ≡ ι(y(σ, i)) mod β_X(σ), and braid(y) ∈ sep^L. Let g_X^L ⊆ Θ. Then y ∈ weave(Θ) as soon as some z ∈ Θ has ι(y(σ, i)) ≡ z_i mod β_X(σ) for all σ and i; len(weave(Θ), T^I) = len(Θ, sep^L); β_X(σ)·e_(σ,i) ∈ weave(Θ); and if p^k·sep^L ⊆ Θ and U^d·sep^L ⊆ Θ, then (π^k, U^d)^I ⊆ weave(Θ).

(b) (value) For a pane D = (k_D, d_D), let r realise A at X with every A(σ) integral, lat^L ⊆ Θ, r(lat^L) ⊆ Θ, p^(k_D)·sep^L ⊆ Θ and U^(d_D)·sep^L ⊆ Θ, and let z : α → O_K^I and x, y : α → O_K^L satisfy: overMap(β_X(σ)) divides wave(w, E, c)(a ↦ z(a)(σ, i) + y(a)_i − act(A(σ))(x(a))_i) for all σ and i. Then Value(D, w, E, c, z, len(Θ, sep^L)).

Route (T1 given the cited statements).
- (a) RestrictionSpacesOfStationsPartIV §§3.10 and 3.12(a). braid(y) − z ≡ 0 mod every β_X(σ), hence modulo c_X, so braid(y) − z ∈ g_X^L ⊆ Θ (RestrictionSpacesOfStationsPartIV §3.10). The length: braid maps T^I onto sep^L modulo g_X^L ⊆ Θ (RestrictionSpacesOfStationsPartIV §3.12(a)), so the transfer of relative indices along braid (RestrictionSpacesOfStationsPartIV §1.1(a)) gives ind(weave(Θ), T^I) = ind(Θ, sep^L). braid(π^k·y + U^d·y′) = p^k·braid(y) + U^d·braid(y′).
- (b) Put Y = weave(Θ). The offsets 1 ⊗ (act(A(σ))(x(a))_i − y(a)_i) lie in Y by (a), with z′ = r(κ ∘ x(a)) − κ ∘ y(a) ∈ Θ (5.17(d) with d = 1); the vectors β_X(σ)·e_(σ,i) lie in Y by (a), and (π^(k_D), U^(d_D))^I ⊆ Y; then 5.16(e), and len(Y, T^I) = len(Θ, sep^L).

*Needs:* §§5.16 and 5.17; RestrictionSpacesOfStationsPartII §1.3; RestrictionSpacesOfStationsPartIV §§1.1, 1.4, 1.5, 3.10, 3.12, 4.15, 4.16 and 4.17.

Locators: OAI26lib RM/Braid.lean (braid, braid_sep, weave, weave_in, weave_cost, weave_floor); RM/Salvo.lean (Letter.value).

*Status:* definitions; T1 given the cited statements.

**Checks.**
- *Order zero.* For m = 0, g_X = F, so g_X^L ⊆ Θ forces Θ = F^L; then weave(Θ) = T^I, sep(j, 0) = F, and both lengths in (a) are 0.
- *The single vectors.* braid(β_X(σ)·e_(σ,i)) has the lane i equal to the stitching of the family with β_X(σ) at σ and 0 elsewhere, congruent to 0 modulo every β_X(τ), hence in g_X.

### 5.19 Discounts

Let K be Galois, k a kit and L finite. In this section P is a setup over K, not the prism fixed for the layer; the prisms are those of the atlas, P_v = P_c at each embedding v and chip c = (v, i) (RestrictionSpacesOfStationsPartV §1.1). For a prime p, m ∈ ℕ, z : Gal → O_K^L and σ ∈ Gal, read(k, p, m, z, σ)_(l,τ) = coord_L(z(σ))_(l,τ) mod p^m ∈ ℤ/p^m. For a band s, n ∈ ℕ, A : Gal → K^(L×L), a desk x on α and z : α → (Gal → O_K^L), Masked(s, n, A, x, z) means: some u, y : α → O_K^L have PowerTag(σ, s, n, x, a ↦ z(a)(σ)_i + y(a)_i − act(A(σ))(u(a))_i) (PressureLawsAndTaggedPackets §1.9) for all σ and i. Discount(P, k, s, n, p, A, h, m, saving) means: some function ρ on the embeddings v : K → ℂ_p has saving ≤ Σ_v wt·ρ(v) and, for every v, every desk x, every z with Masked(s, n, A, x, z) and every test t, Q_x((p, v), 0, t + exact(h, read ∘ z)) ≤ Q_x((p, v), 0, t) + h·m·log p·D²·#L − ρ(v).

**Statement (discount).** Let A be an atlas at (K, p, n, b) (RestrictionSpacesOfStationsPartV §1.1(a)) with b ≥ 0, P a setup over K with Laws(P) (PressureLawsAndTaggedPackets §2.5), s a stamp with s.b ≤ b, and M : Gal → K^(L×L) with every M(σ) integral. Assume:
1. r is a pen on L (RestrictionSpacesOfStationsPartV §2.7) with Note(s, r, M) (RestrictionSpacesOfStationsPartV §3.16, the message being M at every embedding);
2. X is a land on L (RestrictionSpacesOfStationsPartV §1.2) with B_s(canon) ≤ X and B_s(canon) ≤ r^*(X) (RestrictionSpacesOfStationsPartV §§2.7 and 3.10);
3. B_s(sep) ≤ (p^m)^*(X) and B_s(sep) ≤ (U^dusk)^*(X), for the ballast p^m and the gust U^dusk of RestrictionSpacesOfStationsPartV §2.8, where dusk(c) = depth(P_c, 2bn, i) at the chip c = (v, i) (RestrictionSpacesOfStationsPartV §1.1(c));
4. saving ≤ Σ_v wt·fee(v) − lint, where fee(v) = Σ_i (1/a_i − 1/b_i)·len_(v,i)(X, B_s(sep)) is the req of RestrictionSpacesOfStationsPartV §1.6 and lint = D²·#L·m·(2bn·log p + 1)·e^(−n).

Then Discount(P, k, band of s, m_s(n), p, M, 2bn, m, saving).

Route (T1 given the cited statements and the library's step Chip.tag_div). Put ρ(v) = fee(v) − lint; Σ_v wt = 1 gives the first condition. For v, x and z masked by (u, y), form the mesh coupon (5.22, with the setup P in place of G, F′ = K and v′ = v) at the mesh of A, at the prism P_v, for the world x_(p,v), m digits and depth 2bn, of the map z read on Gal × L, with the value len_(v,i)(X, B_s(sep)) at the cell i, so that the coupon's sum is fee(v). Each value comes from 5.18(b) at the room of s at the chip (v, i) (RestrictionSpacesOfStationsPartV §3.10): lat and sep are there the berths B_s(canon) and B_s(sep), the letter is r_(v,i) by Note, the conditions p^m·sep ⊆ X and U^dusk·sep ⊆ X are hypothesis 3, and the divisibility comes from the power tag. At a chip lit by s, s.b ≤ b puts the cell, scaled by the shift of the room, inside the band of s, and the divisibility is the tag on that slab (PressureLawsAndTaggedPacketsPartIII §4.9(a); OAI26lib Chip.tag_div); at an unlit chip the order of the room is 0. The price of the coupon (5.22, which states as a theorem the coupon bound of the route of PressureLawsAndTaggedPacketsPartIV §3.7) bounds the cost by #(Gal × L × Arch K)·m·(2bn·log p·(1 + err) + μ_v) − fee(v), the exact read of read ∘ z lying below that of the digits of the coordinates; #(Gal × L × Arch K) = D²·#L, and err, μ_v ≤ e^(−n) give D²·#L·m·(2bn·log p·(1 + err) + μ_v) ≤ 2bn·m·log p·D²·#L + lint.

Comparison: M2 Theorem 8.19 (p. 175) subtracts Σ_v n_v gap_v, gap_v being the cokernel length of Definition 8.16 (p. 174) integrated against dr/r² over the shell (1, p); here the saving fee(v) sums over the cells of the mesh the length of X over the separated berth times ∫ dr/r² over the cell, in the localised ring of the prism.

*Needs:* §§5.18 and 5.22; PressureLawsAndTaggedPackets §§1.9 and 2.5; PressureLawsAndTaggedPacketsPartIII §4.9; PressureLawsAndTaggedPacketsPartIV §3.7; RestrictionSpacesOfStations §§1.4 and 1.6; RestrictionSpacesOfStationsPartII §1.3; RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.6, 2.7, 2.8, 3.10 and 3.16; Mathlib `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`.

Locators: OAI26lib Re/Sale.lean (read, Masked, Discount); RM/Price.lean (lint, dusk, Chip.tag_div, discount).

*Status:* definitions; T1 given the cited statements and the library's Chip.tag_div (RM/Price.lean), which gives the divisibility at a lit chip.

**Checks.**
- *The allowance is exact at the atlas's bounds.* For D = 2, #L = 1, m = 1, b = 1, n = 1, p = 2 and err = μ_v = e^(−1): D²·#L·m·(2bn·log p·(1 + err) + μ_v) ≈ 9.056652, and 2bn·m·log p·D²·#L + lint ≈ 5.545177 + 3.511475 = 9.056652.
- *No saving.* With saving = −lint and X = B_s(sep) at every chip, fee(v) = 0 and the discount allows the naive cost h·m·log p·D²·#L plus lint; the saving is what the lengths of X over the separated berth buy.

### 5.22 Mesh coupons and their price

Let g be a mesh of the shell (1, p) with N cells, err = e^δ − 1 and cells i with endpoints a_i < b_i (RestrictionSpacesOfStationsPartV §1.1), and depth(P, h, i) = ⌈b_i·h/μ⌉ its ceiling depth there. For a frame E, k_D ∈ ℕ and h ∈ ℝ, the *scanner* of (g, P, E, k_D, h) has at the cell i the pane D_i = (k_D, depth(P, h, i)) and the ray (D_i, E, (a_i, b_i)). For a world w at p on a finite α, L finite, f : α → O_K^L and r ∈ ℝ, a *mesh coupon* Coupon(g, P, w, k_D, h, f, r) is a frame E and reals ρ_i, one for each cell i, with Value(D_i, w, E, (a_i, b_i), f, ρ_i) (5.16) for every cell i and r ≤ Σ_i (1/a_i − 1/b_i)·ρ_i; the endpoints a_i, b_i stay those of the cell, and the values ρ_i are chosen independently of them. For a ℤ-basis (b_ι)_(ι ∈ B) of O_K, dig_k ∘ f : α → (ℤ/p^(k_D))^(L × B) reads every basis coordinate of every lane of f modulo p^(k_D).

**Statement (price).** Let G be a setup over a number field F′ whose flow satisfies the flow laws (PressureLawsAndTaggedPackets §1.8) and which has Probing (PressureLawsAndTaggedPackets §2.2), x a desk of G on α, v′ : F′ → ℂ_p, (b_ι)_(ι ∈ B) a ℤ-basis of O_K and h ≥ 0; the setup's field F′ and its embedding v′ are independent of K and of the embedding v of the prism P, which is the layer's prism, and only the prime p is shared. If Coupon(g, P, x_(p,v′), k_D, h, f, r), then for every test t on α:

    Q_x((p, v′), 0, t + exact(h, dig_k ∘ f)) ≤ Q_x((p, v′), 0, t) + #(L × B)·k_D·(h·log p·(1 + err) + μ) − r.

Route (T2, the library's steps).
1. The scanner has fit h: b_i·h ≤ depth(P, h, i)·μ at every cell (RestrictionSpacesOfStationsPartV §1.1(c)), which is Reach(h) for each ray.
2. T is free over R on 1 ⊗ (b_ι) (Mathlib `Algebra.TensorProduct.basis`); the value X_i of each cell, read in these coordinates, is an R-submodule Y_i of R^(L × B) containing floor_(D_i)(L × B), with len(Y_i, R^(L × B)) = len(X_i, T^L) (RestrictionSpacesOfStationsPartIV §1.1(a)).
3. Each ray hears its module: dual(Y_i) ⊆ hears(h, x_(p,v′), coordinates of f), by waves(f) ∈ extend(X_i) and 5.16(a), (c) (RP/Wave.lean, Ray.hear_extended).
4. The scanner's rebate: under the flow laws and Probing, reading the digits costs, against every test, at most Σ_i (1/a_i − 1/b_i)·(len(floor_(D_i)(L × B), R^(L × B)) − len(Y_i, R^(L × B))), the probes of a cell costing at most the mass of the cell times the widened length (RP/Scan.lean, tune and price; RP/Tune.lean; RP/Pays.lean).
5. len(floor_(D_i)(L × B), R^(L × B)) = #(L × B)·k_D·depth(P, h, i)·μ, as #R/𝔡 = q^(k_D·depth) (RestrictionSpacesOfStationsPartIV §2.9(b)); and Σ_i (1/a_i − 1/b_i)·depth(P, h, i)·μ ≤ Σ_i (1/a_i − 1/b_i)·(b_i·h + μ) = h·N·err + μ·(1 − 1/p) ≤ h·log p·(1 + err) + μ, since b_i/a_i = 1 + err and N·(e^δ − 1) ≤ N·δ·e^δ = log p·(1 + err).
6. Each ρ_i ≤ len(X_i, T^L) = len(Y_i, R^(L × B)), and r ≤ Σ_i (1/a_i − 1/b_i)·ρ_i.

The route of PressureLawsAndTaggedPacketsPartIV §3.7 (its steps 1–3) uses meshes, panes, values and mesh coupons inline, with the same bound; this section isolates that intermediate statement of the route, which 5.19 uses. The statement belongs in PressureLawsAndTaggedPacketsPartIV, at the end of its Layer 3 (primes in windows, recurrence over periods, harvest and rebates), beside the rebates it serves; it is stated here, in the generality of a setup with the flow laws and Probing and of every prism and mesh, as that roadmap's own statement is the rebates Rebates(G).

*Needs:* §5.16; PressureLawsAndTaggedPackets §§1.4, 1.5, 1.6, 1.7, 1.8 and 2.2; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §1.1; RestrictionSpacesOfStationsPartIV §§1.1 and 2.9; RestrictionSpacesOfStationsPartV §1.1; Mathlib `Algebra.TensorProduct.basis`, `Nat.ceil`.

Locators: OAI26lib RP/Value.lean (Value, Mesh.Coupon, Mesh.price); RP/Scan.lean (Scanner, Scanner.tune, Scanner.price); RP/Pays.lean (Pays); RP/Mesh.lean; RP/Depth.lean.

*Status:* definitions; T2.

**Checks.**
- *The depth sum.* For p = 2, N = 10, h = 1 and μ = 0.01: Σ_i (1/a_i − 1/b_i)·⌈b_i·h/μ⌉·μ ≈ 0.720167 ≤ h·log 2·(1 + err) + μ ≈ 0.752897, with N·err ≈ 0.717735 ≤ log 2·(1 + err) ≈ 0.742897; for p = 3, N = 5, h = 2 and μ = 0.3 the last cell ends at 3 exactly, so its depth is ⌈2·3/0.3⌉ = 20, the depths are (9, 11, 13, 17, 20), and the sum is ≈ 2.562739 against the bound ≈ 3.037151; an endpoint rounded above 3, giving the last cell the depth 21, would add 0.3·(3^(−4/5) − 1/3) ≈ 0.024573.
- *Zero digits.* For k_D = 0 every value has ρ_i ≤ 0 (5.16, Checks), so r ≤ 0 and the bound is at least 0; reading zero digits is reading a constant, which costs nothing (PressureLawsAndTaggedPacketsPartIV §1.1(o) and (a)). For p = 2 and N = 1 the one cell is (1, 2), and the value ρ = 0 gives a coupon with r ≤ (1 − 1/2)·0 = 0; a definition that tied the value to the endpoint a = 1 would ask for Value(D, w, E, (1, 2), f, 1), which fails at k_D = 0, so it would leave no zero-digit coupon.

### Examples

The pane with k_D = 0, whose values are the ρ ≤ 0 (5.16); cabins of order 0, where dispatch, solo, duo and the value hold trivially (5.17, 5.18); the allowance lint at D = 2, p = 2, n = 1 (5.19); the depth sum of the mesh of (1, 2) into ten cells (5.22).

### Dependencies

5.16 needs PressureLawsAndTaggedPackets §§1.4 and 1.5, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartIV §3.7, PressureLawsAndTaggedPacketsPartXI §1.1, RestrictionSpacesOfStationsPartIV §§1.1, 1.4, 1.5 and 2.9 and RestrictionSpacesOfStationsPartV §1.1. 5.17 needs 5.16, PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9, RestrictionSpacesOfStationsPartII §1.3 and RestrictionSpacesOfStationsPartIV §§1.4, 1.5, 2.6, 2.7, 2.9, 3.10, 3.12, 4.15, 4.16 and 4.17. 5.18 needs 5.16, 5.17, RestrictionSpacesOfStationsPartII §1.3 and RestrictionSpacesOfStationsPartIV §§1.1, 1.4, 1.5, 3.10, 3.12, 4.15, 4.16 and 4.17. 5.22 needs 5.16, PressureLawsAndTaggedPackets §§1.4, 1.5, 1.6, 1.7, 1.8 and 2.2, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartIV §1.1, RestrictionSpacesOfStationsPartIV §§1.1 and 2.9 and RestrictionSpacesOfStationsPartV §1.1. 5.19 needs 5.18, 5.22, PressureLawsAndTaggedPackets §§1.9 and 2.5, PressureLawsAndTaggedPacketsPartIII §4.9, PressureLawsAndTaggedPacketsPartIV §3.7, RestrictionSpacesOfStations §§1.4 and 1.6, RestrictionSpacesOfStationsPartII §1.3 and RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.6, 2.7, 2.8, 3.10 and 3.16.

## Layer 6: rich palettes and product ores

In this layer L, G, M and dust are the numbers of the scale of a palette (SimultaneousFeasibilityOfPrices §1.5), not lanes. In 6.20(b)–(d) the palette is palette(x) of a cast x, whose scale is the scale I of the dial of the script's stage, and M_I is the number M of that scale; g(one) and Pair(one) are the grid and the register pair of the stage at a one-point shard, U_t and roll_t the set U and the roll of the script t, and request(r, j, S), award(j), win(j) and score(j) the coupon of a demand, the award, the winning key and the score of a cast, all in the notation of SimultaneousArithmeticRealization §§2.7, 2.8, 3.12 and 3.13.

### 6.20 Rich palettes and broad scripts

Fix a palette 𝒫 (SimultaneousFeasibilityOfPrices §1.6(c)) and an extra E (SimultaneousFeasibilityOfPrices §1.7(a)). For a coupon d (SimultaneousFeasibilityOfPrices §1.6(b)), RichAt(E, d) means: some S ∈ ℝ, key k and isomorphism i : shape(k) ≅ src(d) have accept(d with the value S) and, for every menu m and every table p ∈ E(m), S ≤ L·rkey_p(seed k) − 2L·ask(d, offer, p, single(seed k) turned by i) − cost(key k) + dust (SimultaneousFeasibilityOfPrices §§1.4, 1.6 and 1.7). For a predicate eligible on keys, Rich(E, eligible) means: for every code src, codes dst(t) for t in the roll, n ∈ ℕ and eligible keys k_1, …, k_n with vol(src), the volume of the bundle shape of (k_1, …, k_n) and every vol(dst(t)) at most G and n ≤ G, and for every family of tests, RichAt(E, (src, that shape, its bundle, dst, the tests, 0)).

**Statement.**

(a) For a grid whose masses are all positive, the codes of volume at most x are finitely many. dyadic(bits) is the roll Ω = {0, …, 2^bits − 1} × {0, 1} with fair bit the second coordinate; #Ω = 2^(bits + 1).

(b) For a stage t (SimultaneousArithmeticRealization §2.8), the small codes, the codes of g(one) of volume at most M_I, are finitely many. A *line* over (U, roll), U a type, consists of n ≤ M_I, a noise list {1, …, n} → U ⊔ {none}, a small code src, small codes dst(j) for j in the roll, and homomorphisms src × Π_(i≤n) Pair(one) → dst(j); a line has the data of a demand (SimultaneousArithmeticRealization §3.12(c)); and for U finite the lines are finitely many.

(c) A script t (SimultaneousArithmeticRealization §3.12(d)) is *broad* if every line over (U_t, roll_t) is the demand of some j. The *eligible* keys are mark(mask(u)) for u ∈ U ⊔ {none}. If t is broad, x is a cast at r with Meets (SimultaneousArithmeticRealization §3.13(c)) and E is an extra of palette(x) with RichAt(E, request(r, j, 0)) for every j, then Rich(E, eligible).

(d) If t is broad and x is a cast at r with Meets, then Rich(extra(x), eligible), extra(x) being that of SimultaneousArithmeticRealization §3.15(c).

Route (T1).
- (a) With m = 1 + Σ_c 1/mass(c), mass(c)·m ≥ 1 for every colour, so a code of n slots and volume at most x has n ≤ vol·m ≤ x·m; codes are pairs (n, a colouring of {1, …, n}).
- (b) The masses ω(c)·width/W are positive (SimultaneousArithmeticRealization §2.8); finite shapes have finitely many homomorphisms.
- (c) G ≤ M_I (SimultaneousFeasibilityOfPrices §1.5(b)), so the data with the keys mask(u_i) form a line; broadness gives j with that demand, and request(r, j, 0) is the coupon in question.
- (d) (c) with S = score(j), the key win(j), the identity of src(j), acceptance of award(j) = request(r, j, score(j)), and, for p ∈ extra(x)(m), the winner inequality of Direct (SimultaneousArithmeticRealization §3.13(e)) rearranged; ask does not depend on S.

*Needs:* SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 and 1.7; and the sections of SimultaneousArithmeticRealization that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Flux/Rich.lean (RichAt, Rich); ER/Flux/Broad.lean (dyadic, SmallCode, Line, Broad, Eligible, rich); ER/Flux/BroadGate.lean (Cast.rich).

*Status:* definitions; T1.

**Checks.**
- *Codes of a computed grid.* For two colours with masses 1/2 and 1/3, m = 1 + 2 + 3 = 6, and the codes of volume at most 1 are eight: the empty code, two of one slot, four of two slots and the code with three slots of mass 1/3, all with n ≤ x·m = 6.
- *Positive masses are needed.* A colour of mass 0 gives codes of every length and volume 0, so infinitely many of volume at most x for every x ≥ 0.
- *The smallest dyadic roll.* dyadic(0) is {0} × {0, 1}, with #Ω = 2 = 2^1, and 2·E f(β) = f(0) + f(1).

### 6.21 Pools, paints and product ores

Let z be an input (GlobalAndLocalRegisters §2.5) with internal frame f, scale G and roll space Ω. A *pool* r of z consists of a book, an internal predicate on the keys of the catalog of f, with ★Rich(extra of f, book) (6.20), Ω being small at G (HyperfiniteLengthCategoriesPartII §2.7). A *paint* of r into a register B (GlobalAndLocalRegisters §3.7) consists of registers src and trap, a fine batch ∈ Ore(src) (GlobalAndLocalRegisters §3.9), arrows out : src → B and lock : src → trap, and ★(every slot of batch satisfies book); paints are legal. For a mill 𝔪 (GlobalAndLocalRegisters §5.13), yield(d, 𝔪) is the image under out of ker(zone(batch), lock) (HyperfiniteLengthCategoriesPartIII §3.12), a legal zone of B. Prediction(𝔪, r) means: some internal p on (shapes, raw recipes) has, for every register B and every paint d, an element a = ★p(B, d) moderate at G with ht(yield(d, 𝔪)) ≤ res a ≤ (1 + δ)·ht(yield(d, 𝔪)), δ that of 𝔪.

**Statement.**

(a) Let I be internal and small at G, W a legal family of registers indexed by I, and x(i) ∈ Ore(W(i)) a legal family. Then orePi(x) ∈ Ore(many(W)) (GlobalAndLocalRegisters §3.7), the transfer of the product bundle Π_i x(i) (SimultaneousFeasibilityOfPrices §1.4(b)), is legal; it projects to x(i) along eval_i (GlobalAndLocalRegisters §3.9(a)); it satisfies the book of a pool if every x(i) does; count and cap of orePi(x) are the hyperfinite sums of those of the x(i); and if every x(i) is fine, then orePi(x) is fine and, for every mill 𝔪, zone(orePi(x)) = Π_i zone(x(i)) (HyperfiniteLengthCategoriesPartIII §§4.15 and 4.17(c)).

Route (T1). W and x are internal families (GlobalAndLocalRegisters §3.7(c); HyperfiniteLengthCategories §4.12), and many(W) is the transfer of the product (GlobalAndLocalRegisters §3.7(b)); the projection is the i-th block of slots; counts and rates add over a sigma type; fineness by the residue sum over a type small at G (HyperfiniteLengthCategoriesPartII §4.12(b)). zone(orePi(x)) ⊆ Π_i zone(x(i)), its image under eval_i being zone(x(i)) (GlobalAndLocalRegisters §5.13(v)), and dim zone(orePi(x)) = res cap(orePi(x)) = Σ_i res cap(x(i)) = Σ_i dim zone(x(i)) = dim Π_i zone(x(i)) (GlobalAndLocalRegisters §5.13(v); HyperfiniteLengthCategoriesPartIII §4.17(c)), so the two are equal (HyperfiniteLengthCategoriesPartIII §2.7(b)).

Comparison: the product batch that GlobalAndLocalRegistersPartV is to define transfers the same product bundle of SimultaneousFeasibilityOfPrices §1.4(b) over a family small at G on the catalog of tokens; orePi is that construction on the ores of the input's catalog.

*Needs:* §6.20; GlobalAndLocalRegisters §§2.5, 3.7, 3.8, 3.9 and 5.13; SimultaneousFeasibilityOfPrices §1.4; and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Flux/Pool.lean (Book, Pool, Pool.Paint, Paint.read, Prediction; Dye there is the raw recipe on shapes and bundles, and Pool.Paint is the paint of this section); ER/Flux/OrePi.lean (orePi, proj, admits, fine, ingot).

*Status:* definitions; T1.

**Checks.**
- *The empty family.* For I empty, many(W) is the empty register and orePi(x) the empty bundle, with count 0 and cap 0 (empty hyperfinite sums), and zone(orePi(x)) is the empty product, of dimension 0.
- *Two factors.* For I with two elements, zone(orePi(x)) = zone(x(1)) × zone(x(2)) is the product law of a mill for fine ores (GlobalAndLocalRegisters §5.13(v)).

### Examples

The eight codes of volume at most 1 for the masses 1/2 and 1/3, and dyadic(0) (6.20); the empty family of ores (6.21).

### Dependencies

6.20 needs SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 and 1.7; and SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15. 6.21 needs 6.20; GlobalAndLocalRegisters §§2.5, 3.7, 3.8, 3.9 and 5.13; HyperfiniteLengthCategories §§2.4, 2.5, 4.9, 4.10, 4.11 and 4.12; HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7 and 4.12; HyperfiniteLengthCategoriesPartIII §§2.7, 3.12, 4.15 and 4.17; and SimultaneousFeasibilityOfPrices §1.4.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the family's numbering refers to the section with minor id n (Conventions).
- *InterpolationAtRetainedPlacesPartII* is to use marks (1.1), the cancellation of a nonzero multiplier in a tag (1.3(a)), hues (1.3(b)), finite subadditivity and loads (2.6(a), 2.6(c)), integer boxes (2.7, 2.7(a)), the entropy ceiling (2.9, 2.9(b)), Fits and masked caps (2.10, 2.10(a)), granules and exact sequences (2.11(a)–(c)), swatches (3.12, 3.12(b)–(c)), wheels (3.13, 3.13(a)), the discount (5.19) and rich palettes (6.20, 6.20(a)–(d)), the last four in many-input forms of its own; it is also to extend the masked cap and the coat (2.10(b)–(c)) and twists and Denom (3.14) to many inputs.
- *InterpolationAtRetainedPlacesPartIII* is to use marks (1.1), hues (1.3(b)), crayons (1.4, 1.4(a)), the finite subadditivity of 2.6(a), integer boxes (2.7(b)), profiles (2.9, 2.9(a)) and orePi (6.21(a)).
- *InterpolationAtRetainedPlacesPartIV* is to use crayons and the dye mask (1.4), the finite subadditivity of 2.6(a) and the dial (4.15).
- *InterpolationAtRetainedPlacesPartV* is to use integer boxes (2.7, 2.7(a)–(b)), twists (3.14), hearing, coefficient modules and blends (5.16, 5.16(a)–(b)), the shifts of hearing (5.16(d)) and duo (5.17(d)).
- *VerticalFluxReductionPartII* and *VerticalFluxReductionPartIII* are to use rich palettes (6.20) and pools, paints and Prediction (6.21); RestrictionToSynchronizedIntervalsPartVIII is to use a pool whose book is the transfer of an eligibility (6.21).
- The marks and dyes of 1.1–1.2, the integer boxes of 2.7 and the granules of 2.11(a) are stated for every setup, every abelian group and every number field, for roadmaps that need them.

## Scope and ownership

This roadmap owns:
- marks, their pulls, conjunctions and acceptance of packets (1.1); shades, dyes, clearing and the shade of a dye (1.2); saturation of tags under nonzero multipliers, entries and hues (1.3); wire marks, crayons, spray, act on wires, maskMap and the dye mask (1.4);
- sprigs, clasps, meld, route, slice and foldPackets (2.5); finite subadditivity of the flow entropy, sinks, envelopes, loads and shards (2.6); integer boxes (2.7); small decks and the cube of a good flow (2.8); trims, profiles, slush and the entropy ceiling (2.9); rods, Fits, Bounds, the masked cap and the coat (2.10); chunks and the bound by an exact sequence (2.11);
- swatches, duty, bill, the bound on r_K from a basis, Copy of swatches and the direct load (3.12); wheels, readiness and the spin (3.13); forks, Denom, twists and flare (3.14);
- notches, wise restriction systems and the dial (4.15);
- hearing, coefficient modules, blends, spots, overcasts and undercasts, the shifts of hearing and salvage (5.16); posted tags, dispatch, solo and duo (5.17); braids, weaves and the value of a letter (5.18); read, Masked, Discount and the discount theorem (5.19); mesh coupons and their price (5.22), which belong with PressureLawsAndTaggedPacketsPartIV §3.7, whose route uses them inline;
- the finiteness of the codes of bounded volume of a grid whose masses are positive, a statement on the grids of SimultaneousFeasibilityOfPrices §1.1 alone that no other roadmap states, and RichAt, Rich, dyadic rolls, lines and broad scripts (6.20); pools, paints, yields, Prediction and orePi (6.21).

It cites and does not restate:
- setups, desks, worlds, tags, PowerTag, flows, tests, the flow laws, batches, entries, Harvest, Grading, Laws, Probing and the packet estimates (PressureLawsAndTaggedPackets §§1.3–1.10, 2.1–2.3, 2.5, 2.6 and 2.12); prisms, PrismAPI and its proof, branch kernels, the tag rule and WAPI (PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9); the consequences of the flow laws and tilings (PressureLawsAndTaggedPacketsPartIV §§1.1 and 4.8) and the rebates, whose route holds the pane and probe data and the coupon bound (PressureLawsAndTaggedPacketsPartIV §3.7); decks and their entropy (PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2); the calculus of tags, reveals, merges, Out, Copy and spreads (PressureLawsAndTaggedPacketsPartXI §§1.1–1.3);
- sizes and rowHt, kits, stamps, slots, cells and restrictions, station parameters, radial views, sized views, kernels, quotes and "under" (RestrictionSpacesOfStations §§1.1, 1.4, 1.6, 1.7, 3.11, 3.12 and 4.14–4.16); live slots, coordinates, act and the surcharge (RestrictionSpacesOfStationsPartII §§1.1 and 1.3); lengths, the localised ring, congruences, canonical lattices, forks, crates, stitching, separated lattices, matrix maps, cabins and realisations (RestrictionSpacesOfStationsPartIV §§1.1, 1.4, 1.5, 2.6, 2.7, 2.9, 3.10, 3.12 and 4.15–4.17); atlases, meshes, panes and scanners, lands, req, pens, winds, rooms, berths and notes (RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.6, 2.7, 2.8, 3.10 and 3.16);
- budgets, the entropy preorder, packets of a flow, good flows, independent products and blocks (SimultaneousArithmeticRealizationPartII §§1.1 and 1.2); dials, stages, demands, scripts, casts, Meets, Direct and extra(x) (SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15);
- grids, shapes, codes, bundles and product bundles, scales, rolls, coupons, palettes, menus, extras and tables (SimultaneousFeasibilityOfPrices §§1.1 and 1.4–1.7); inputs, registers, many, the signature, Ore, fine, cap and mills (GlobalAndLocalRegisters §§2.5, 3.7–3.9 and 5.13);
- internal types, the quotation, legality and internal families (HyperfiniteLengthCategories §§2.4, 2.5 and 4.9–4.12); scales, moderate elements, mids, residue fields, small types and residue sums (HyperfiniteLengthCategoriesPartII §§1.2, 1.4, 2.6, 2.7 and 4.12); length categories, zones, binary products, kernels, rank–nullity, bijective maps, hyperfinite products and their dimensions (HyperfiniteLengthCategoriesPartIII §§2.4, 2.7, 3.10, 3.12, 3.13, 4.15 and 4.17).

Already in the library: common denominators for a finite family in a localisation (Mathlib `IsLocalization.exist_integer_multiples_of_finite`) and natural ones in a finite extension of ℚ (Mathlib `exists_integral_multiples`), cited in 1.2(a) and 3.14(a).

Boundaries:
- The family restates the collection's formal proof of its theorem on raw stations, the formal counterpart of M2 Theorem 15.1, *Interpolation at all retained places* (p. 399), with its Definitions 15.2–15.16 (pp. 399–405) and its proof in §15.2 (p. 406), together with M1 Definitions 3.28–3.32 (pp. 50–52), 3.42 and 3.44 (pp. 63 and 68) and Proposition 3.43, *Uniformity in the coefficient field* (p. 63), and with M2 Theorem 8.19 (p. 175) for the supply. This roadmap holds the tools that the other four parts are to apply, and it cites none of them.
- The family's headline is the performance of InterpolationAtRetainedPlacesPartV, which is to prove the delivered interpolation data of InterpolationAtRetainedPlacesPartIII, whose conclusion contains the veto of ObstructionToMixingPartIII §6.21(b), from six hypotheses under PrismAPI and WAPI: the goal of the mixing obstruction (ObstructionToMixingPartIII §6.21(d), proved by the theorem of that section); Audience (SimultaneousArithmeticRealization §3.15(e), proved in SimultaneousArithmeticRealizationPartV §5.24(c)); Hospitality (SimultaneousArithmeticRealization §4.16(a), proved in SimultaneousArithmeticRealization §4.16(b) from the modular prices of the star scene, which ArithmeticTensorProductFormulaPartX §4.2(a) proves); some K0 ≥ 10^12 with uniform fees (SimultaneousArithmeticRealization §4.17(a), given by its clause (c), which rests on the library's step on the zeros of its zeta functions); readiness of the selection oracle (HyperfiniteLengthCategoriesPartV §1.2(d), proved in SimultaneousNearMinimizers §4.21); and a delivery (GlobalAndLocalRegisters §5.15(d), to be constructed in GlobalAndLocalRegistersPartV §6.16(d)). This roadmap states none of them and asserts none of them; the collection's production theorem gives the eight arguments by these terms.
- The section page, the cold page and the plus page (RestrictionSpacesOfStationsPartII §§3.8, 3.9 and 5.19(a)) are fields of the fairness hypothesis of RestrictionSpacesOfStationsPartVI §1.2; InterpolationAtRetainedPlacesPartIV is to prove them by its theorem on cold slots and InterpolationAtRetainedPlacesPartV to carry them into the fairness of a boat, then to apply the headline of RestrictionSpacesOfStationsPartVI (its §5.31). This roadmap states none of that.
- The hypotheses its statements take are PrismAPI (with the primed forms without it), Grading, Harvest, Laws, Probing, the flow laws and the packet estimates Packets(P, c). The uniform fees of the family's headline (SimultaneousArithmeticRealization §4.17(a)) contain Laws, Harvest and the packet estimates for the setup of every host; Laws contains Grading and Probing (PressureLawsAndTaggedPackets §2.5), and Grading contains the flow laws (PressureLawsAndTaggedPackets §2.3).
- RestrictionSpacesOfStationsPartIV owns len and gap; PressureLawsAndTaggedPacketsPartIV §3.7 proves the rebates with meshes, panes, values and mesh coupons inside its route; this roadmap states mesh coupons and their price in 5.22, citing the meshes, panes and scanners of RestrictionSpacesOfStationsPartV §1.1.
- The product batch of GlobalAndLocalRegistersPartV and orePi (6.21) are the transfer of one product bundle on two catalogs; neither roadmap takes a section from the other.

## Exact supplier contracts

### From Mathlib

- `IsLocalization.exist_integer_multiples_of_finite` (a finite family of fractions has a common denominator in the submonoid) (1.2(a)).
- `exists_integral_multiples` (for a finite set of a finite extension of the fraction field of a domain A, a nonzero y ∈ A with every y·x integral), `Ideal.absNorm_mem` (the absolute norm of an ideal lies in it) (3.14(a)).
- `IsGalois.card_aut_eq_finrank` (#Gal(K/ℚ) = [K : ℚ] for K Galois), `NumberField.Embeddings.card` (#Arch K = [K : ℚ]) (2.9, 2.10, 5.19).
- `Nat.ceil`, `Nat.le_ceil` (a ≤ ⌈a⌉), `Nat.ceil_lt_add_one` (⌈a⌉ < a + 1 for a ≥ 0), `Real.exp`, `Real.log` (with log 0 = 0), `Real.log_le_sub_one_of_pos` (log x ≤ x − 1) (2.7, 2.11, 5.22); and, from Lean core, which Mathlib imports, `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` (d | n and |n| < |d| give n = 0) (2.7).
- `Algebra.TensorProduct.basis` (R ⊗ O_K is free over R on 1 ⊗ a basis of O_K) (5.22).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §§1.3–1.5: signal models and the cut law, ghost sequences, signals and branch ideals, worlds, Hit, Tag and Carries (1.1, 1.3, 5.16, 5.22).
- §§1.6–1.8: reads, tests, exact(d, f), flows, contexts, Q, ent and the flow laws, among them Q(v, 0, exact(d, f)) ≤ d·ent(f) and ent ≤ rangeLog (2.6, 2.8, 2.11, 5.22).
- §1.9: setups, desks with finite nonempty alphabets, H_x, e_x, ht_x, Dom, Vanish, PowerTag (1.1–1.3, 5.19). §1.10: batches over K with lanes, h and e per lane (3.12).
- §2.1: the world rules, the tag rule and WAPI (1.3). §2.2: Probing (5.22). §2.3: Grading with its fresh desks, merge, image, kernel and block clauses (2.5, 2.6, 2.10, 2.11, 3.12, 3.13). §2.5: Laws (5.19).
- §2.6: entries, separated families, Tagged, and Harvest with its second clause wt·H_x(f) ≤ #J·(max(0, B − ℓ(e)) + 100·log(4 + B + breadth(e) + ℓ(e))) (1.3, 2.9, 2.10).
- §2.12: discFactor, r_K and the packet estimates Packets(P, c) with the branch clause and the clause for all colours (3.12, 3.13).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §3.7: prisms at (v, J) with their conditions and consequences (β(i) prime, integers prime to p units), and the statement PrismAPI (1.3, 1.4, 2.10, 3.12–3.14, 5.16–5.18, 5.22).
- §3.8: PrismAPI holds (the primed clauses).
- §4.9(a)–(d): the branch kernels and products of powers of branch elements, the tag rule and WAPI under PrismAPI, and WAPI (1.3, 3.12, 5.17, 5.19).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1: the order on tests, monotonicity of Q, and the calculus of ent (constant maps have ent 0, ent of a pair at most the sum, monotonicity under functions, ent of an injective map) (2.6, 2.10, 2.11, 5.22).
- §3.7: the rebates Rebates(G) for a setup whose flow satisfies the flow laws and which has Probing; its route holds the pane and probe data (meshes, panes, scanners, values) and the coupon bound, which 5.16 and 5.22 state as sections of their own (5.16, 5.19).
- §4.8(b)–(c): the tiling of a basis with its radius, and the radius r_K (3.12).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- §1.1: decks, mk, map, prod, +, supports (2.5, 2.6, 2.8). §1.2: ent of decks, ent ≤ log #support, subadditivity on pairs (2.5, 2.6, 2.8, 2.10).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI

- §1.1: closure of tags under sums, differences and constant multiples, PowerTag of vanishing maps and constants, transport along Carries under WAPI (1.3, 3.12, 5.16).
- §1.2: reveals with their kernel facts, merges and products of desks, vanishing of functions of vanishing maps (1.1, 1.4, 2.5, 2.10, 3.13).
- §1.3: Out, Copy, spreads and the tags of copies (3.12, 3.13).

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §1.1: rowHt and integral matrices (3.14). §1.4: kits with |σ(b_τ)| ≤ e^cost (2.9, 2.10, 3.12–3.14, 5.19). §1.6: stamps, orders, slots, cells, fine lengths and restrictions (1.3, 1.4, 2.9, 2.10, 3.12–3.14, 4.15, 5.19). §1.7: station parameters and roofs (4.15).
- §3.11: radial views, slices and their ranks, resolutions of the identity; §3.12: sized views (4.15).
- §4.14(a): kernels of decks; §4.15(a): quotes; §4.16: "under" and its link with Dom (2.5, 2.6).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

- §1.1: live slots, liveness of smaller slots, moderation of their parameters (4.15).
- §1.3: coeff and act, coord_L, the surcharge log D + cost + 1 and its three size bounds (2.9, 2.10, 3.12–3.14, 5.17–5.19).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIV

- §1.1: relative indices, lengths and the transfer (5.16, 5.18, 5.22). §1.4: F, ι, κ and lattices (5.16–5.18). §1.5: congruences and I(x) (5.16–5.18). §2.6: canonical lattices (5.17). §2.7: forks (5.17). §2.9: crates and their lengths (5.16, 5.17, 5.22).
- §3.10: branch powers and stitching; §3.12: separated lattices and representatives (5.17, 5.18).
- §4.15: matrix maps; §4.16: cabins, codes, ghost lattices and lattice options; §4.17: realisations of branch messages (5.17, 5.18).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartV

- §1.1: meshes of the shell (1, p), atlases, chips, ceiling depths, panes and scanners with their fit (5.16, 5.19, 5.22). §1.2: lands (5.19). §1.6: len at a chip and req (5.19).
- §2.7: pens, r^* (5.19). §2.8: winds, gusts and ballasts (5.19). §3.10: rooms, ghosts and berths (5.19). §3.16: notes (5.19).

### From TauCetiRoadmap.SimultaneousArithmeticRealization

- §2.7: dials, with the scale I, its number M written M_I, and dust; §2.8: stages, g(r), Pair(r) and positive masses; §3.12: demands, scripts, request(r, j, S); §3.13: casts, Meets, palette(x), Direct; §3.15: extra(x) (6.20).

### From TauCetiRoadmap.SimultaneousArithmeticRealizationPartII

- §1.1: budgets, the entropy preorder, packets of a flow and their decks, good flows with fresh packets (1.1, 2.5, 2.6, 2.8). §1.2: independent products and blocks of decks (2.5, 2.6).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- §1.1: grids, shapes, codes and volumes; §1.4: bundles and product bundles; §1.5: scales; §1.6: rolls, coupons, ask and palettes; §1.7: menus, extras, tables and rkey (6.20, 6.21).

### From TauCetiRoadmap.GlobalAndLocalRegisters

- §2.5: inputs; §3.7: registers and many; §3.8: the signature; §3.9: projection of bundles, cap, Ore and fine ores; §5.13: mills with zones and their product law (6.21).

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.4: internal types and the standard internal type ℝˢ; §2.5: transfer and the quotation ★; §§4.9–4.11: spaces, laws, legal elements and the closure rules of legality; §4.12: packing and internal families (4.15, 6.21).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.2: scales, the order of scales, moderate and tiny elements; §1.4: mids of scales; §2.6: the residue field R_G with val and res, additive on moderate arguments; §2.7: small types; §4.12: residue sums (4.15, 6.21).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §2.4: length categories at a scale; §2.7: dimensions and detection of zones; §3.10: binary products; §3.12: maps, images, kernels and rank–nullity; §3.13: bijective maps; §4.15: hyperfinite products; §4.17: dimensions of hyperfinite products (4.15, 6.21).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Definition 8.12 (p. 172); the one-record estimate before Definition 8.14 and Definition 8.14 (p. 173); Example 8.15 and Definition 8.16 (p. 174); Theorem 8.19 (p. 175); Definition 8.20 (p. 176) and §8.2.5; Theorem 15.1 and Definition 15.2 (p. 399); Definition 15.16 (p. 405); §15.2 (p. 406).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, OpenAI Math Release preprint, December 19, 2026 edition (same repository, folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Definition 3.28 (p. 50); Definition 3.32 (p. 52); Definition 3.42 and Proposition 3.43 (p. 63); Definition 3.44 (p. 68).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under RankCircuits/Frost, RankCircuits/Rectangle (Tin, Capacity, Sale, Probe, Mail), RankCircuits/W/Tag.lean, RankCircuits/W/Slope.lean, RankCircuits/Analytic/Box.lean and EllipticRank/Flux, and the family's headline is located at EllipticRank/Production.lean (production) and EllipticRank/Ambient/{Perform, Delivered, Premiere}.lean (perform, Delivered, Showpiece.Premiere).
