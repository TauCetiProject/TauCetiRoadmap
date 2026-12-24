# Roadmap: activation of projected products, part V

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies carry, as one field of their data over a number field, the *activation inequality* that ActivationOfProjectedProductsPartII states, and SimultaneousArithmeticRealization builds the hosts that carry it; this roadmap proves the inequality and proves none of the three results.

An *activation problem* on a finite set ι has inputs, multipliers and outputs, each carrying a sector of slopes, and a relation of edges; a *studio* is a number field F, a scene, costs, a kit, a chart and units D, Z > 0. A problem has *light* for a real c when some prism for it is valid with claim c. A *crowd* of a problem in a studio is a batch of fresh sector stations with alphabet ℤ/2, one per input and multiplier, and its *activation* is the entropy, in the start trace of its roots, of the sector projections of the products of its bits along the edges. A studio *has calls* when, for every problem with light for c, c·D/Z is at most the activation of each of its crowds.

Its headline theorems:
- *Light from certificates.* If an activation problem has a matrix certificate or a scalar certificate valid at 1 with claim at least c, it has light for c; a certificate valid at M, repeated over finite sets R of shards and W of repeats with #W ≤ M, gives a certificate of the repeated problem valid at 1 with claim multiplied by #R·#W.
- *Calls from a bank.* If the costs of a studio have, at some embedding of its field into ℂ_2, an arena that is a bank, the studio has calls.
- *The activation inequality.* A studio with calls satisfies the activation inequality. Hence so does every studio whose costs carry a bank arena at an embedding of its field into ℂ_2, and for every scene with modular prices and every number field F some costs over them make every studio with that field, scene and costs satisfy it.

ActivationOfProjectedProductsPartII states the inequality and supplies problems, certificates, realms and the angular projection; ActivationOfProjectedProductsPartIV supplies light, banks, beacons, cabins and the radar at the prime 2; ActivationOfProjectedProducts supplies traces, feet, bids and the entropy at a foot; PressureLawsAndTaggedPacketsPartIV supplies sectors, the polar form of Λ and fresh sector stations, and PressureLawsAndTaggedPacketsPartIII arenas and the theorem that WAPI holds.

Below, Layer 1 builds microscopic grids inside the blocks of a matrix certificate and collars around the cones of a scalar certificate, proves light, and computes the Λ-mass of a sector's cone between two levels; Layer 2 defines crowds and calls, meshes sectors, compares station prices under the radar and derives calls from a bank; Layer 3 splits residues modulo 2^k into binary digits, recovers products from differences, trades a crowd for leakage through trays, staggers the digits, and proves the activation inequality from a call.

## Conventions

- **Sources and status.**
  - OAI26TSF is the manuscript, cited by printed numbers and pages. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory/EllipticRank/Apex, abbreviated AX, followed by declaration names in plain type, which are the library's names and not Lean names of this roadmap. Both are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, with every side inequality written out; "T1 given X" names the sections the route applies whole. *T2*: the statement is exact; the route names the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section that only defines has status *definitions*; 3.15 is a *comparison*.
  - A *deep term* is a hypothesis a filed statement carries and another section discharges: WAPI (the world rules and the tag rule of PressureLawsAndTaggedPackets §2.1) in 2.9(d) and 3.14(d), discharged by PressureLawsAndTaggedPacketsPartIII §4.9(d) in 2.9(e) and 3.14(e). The hypothesis of 3.14(f) that the scene has modular prices is not a deep term: no section of this roadmap discharges it, and it stays a hypothesis of 3.14(f).
- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§15; here the minor id is that number, and each clause keeps its letter:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–5 | 1.1–1.5 | repetition; grids for a block; the facets of a grid; light from a matrix certificate; collars and scalar certificates |
  | §§6–9 | 2.6–2.9 | crowds, activation and calls; meshing a sector; the station comparison and the relay; the answer, the credit and the call |
  | §§10–14 | 3.10–3.14 | digits; recovering products from differences; trays and the exchange; packs and the release; the activation inequality |
  | §15 | 3.15 | what the manuscript states |

  Section 1.16 and the clauses 2.9(e), 3.10(d), 3.14(e) and 3.14(f) have no counterpart in that numbering.
- **The family.** ActivationOfProjectedProducts is Part I, ActivationOfProjectedProductsPartII Part II and ActivationOfProjectedProductsPartIV Part IV. Their sections are cited by the ids whose minor number is the number the family uses, with the family's clause letters: Part I §§1.1 (environments, roots, the symbol space Ω), 1.2 (charts, sound charts, support, rates), 2.3 (stitching), 2.4 (chart prices), 3.6 (traces, bills), 3.7 (test values, feet), 3.8 (bids, appending at a fee, liveness), 4.9 (start traces, independent parts), 4.10 (chart prices as prices of manifested configurations, the value of a foot at a finite place), 4.11 (the entropy H_τ(G, f) at a foot), 5.12 (batches, fresh batches) and 5.13 (rosters and start values); Part II §§1.1 (booths and offers), 1.2 (types on a station), 1.18 (the type, slope and height of fresh sector stations for all costs), 2.6 (studios, galleries, typed signals), 2.8 (realms, agreement ≡), 2.9 (free deductions), 3.11 (splits), 3.12 (colorful signals, the angular projection proj_J), 3.13 (facing, products, apart families), 4.14 (problems, groupings, specifications, blocks, certificates, chunks, knots and tangents), 4.15 (outputs, xCap, yCap, Ready and the activation inequality) and 4.16 (cheap signals, open stations, outputs and their depth rule); Part IV §§1.1 (stencils, desks, the bank class), 1.2 (chords), 2.8 (banks from scenes), 3.9 (tints, spots, facets, prisms, light), 3.10 (momentum cells and boxes), 3.11 (bins), 3.13 (beacons and the shine theorem), 4.14 (halos, dab forms, coasts), 4.16 (cabins, Shield, Back, toll, Radar) and 4.17 (the radar theorem). PressureLawsAndTaggedPackets is cited by its sections 1.1, 1.2 and 2.1, PressureLawsAndTaggedPacketsPartII by 1.2, 1.3 and 1.13, PressureLawsAndTaggedPacketsPartIII by 1.2 and 4.9, PressureLawsAndTaggedPacketsPartIV by 2.2, 5.10 and 5.11, and ArithmeticTensorProductFormulaPartX by 2.5.
- **Letters.** One letter names one object throughout:
  - ι a finite set; Mom = ℝ^({∗} ⊔ ι) the momentum space with its Euclidean norm, ∗ the vertical coordinate and p_∗ the vertical coordinate of p; n = #ι + 1 = dim Mom; dir(x) = (1, x) for a slope x.
  - A = (X, Y, Z, s_X, s_Y, s_Z, edge) an activation problem; its *wires* are X ⊔ Y with color(x) = s_X(x), color(y) = s_Y(y); [a, b] a range, θ a share; R a finite set of shards, W of repeats; I the repeats and k the number of digits of Layer 3, with Â = A^(R, I × Fin k).
  - 𝒢 = (G_X, G_Y, G_Z, gx, gy, gz, rel_𝒢) a grouping; s = (q, h, δ, P, axes) a specification with n_ax = #axes; B a block with columns Col, rows Row, lanes Lane, parameter t, widths w, input centres ξ_j, multiplier centre η, radii rad_X, rad_Y, form χ and scores f_x, f_y, f_z; i, κ, j index columns, rows and lanes; γ indexes the blocks of a certificate; c is a claim.
  - L = (U, V, H, l, m, r, col, row) a grid; λ a grid label; ν a key of a grid; Q = (q, δ, I_Q, x, y, z, K) a scalar certificate.
  - E = (F, S, H, kit, a, D, Z) a studio: a number field F, a scene S, costs H over (S, F), a kit of H, a chart a of S on ι and units D, Z > 0; v an embedding of F into ℂ_2; 𝒜 an arena.
  - Γ a crowd; 𝔅 a beacon, C a coast, o a port and Ψ a cabin; τ a trace, G a foot, d and ρ depths, β the bound of a bid.
  - Sectors are K, L, J; Λ, mass and the angular measure are those of PressureLawsAndTaggedPacketsPartIV §5.10.
- **Boxes, densities, knots.** box(c₀, w) = {p ∈ Mom : |p_k − c₀_k| ≤ w_k/2 for every k ∈ {∗} ⊔ ι}, w the full widths; its interior is given by the strict inequalities. dens(ϱ) = c_d/ϱ^(n+1), c_d the angular constant of PressureLawsAndTaggedPacketsPartIV §5.10 (d = #ι), is the density of Λ at radius ϱ. For a positive integer N, a real w and i < N, knot_N(w, i) = (i + 1/2)·w/N − w/2, and tangent(c₀, z) = 2c₀z − c₀² (Part II §4.14(e)).
- **Residues.** Bits_k = ℤ/2^k and Dig = ℤ/2; a residue modulo N is read by its value in [0, N) when it is cast to another ring.
- **Conventions with a witness.**
  - *Digits, least significant first.* 6 ∈ ℤ/8 has digits (digit_0, digit_1, digit_2) = (0, 1, 1): 0·1 + 1·2 + 1·4 = 6. Read most significant first, the same digits would name 3.
  - *The top bit.* lift places a digit at 2^(k−1): in ℤ/8, lift(1) = 4 and lift(1) + lift(1) = 8 = 0 = lift(1 + 1).
  - *Knots.* knot_2(2, 0) = −1/2 and knot_2(2, 1) = 1/2; at z = 0.3, within 1/2 of the knot 1/2, tangent(1/2, 0.3) = 0.05 > tangent(−1/2, 0.3) = −0.55.
  - *The polar form.* For ι empty, Λ on Mom = ℝ has density 1/p² on (0, ∞), so Λ({1 ≤ p_∗ ≤ 2}) = 1 − 1/2 = 1/2, the mass of the slab of the band (1, 2) in PressureLawsAndTaggedPackets §1.2.
  - *The share.* At an edge, θ = q_∗ is the vertical coordinate of the multiplier momentum q when the input and multiplier momenta p, q sum to level 1; the input carries 1 − θ.
- **Words with other meanings.** A *grid label* (1.3) is not the color of a wire, and its *intercept* is not a fee of appending; the *panes* of a grid (1.3) are not the windows of PressureLawsAndTaggedPacketsPartIII §1.2. cap(E, A) (2.6) is not the cap of a desk of Part IV §1.1(b); Ready(A, k, a, b, M, c) of Part II §4.15(b) is not the readiness of a coast of Part IV §4.14(c); a *spot* of Part IV §3.9(b) is not a spot of Part I (a root or a declaration); a *chart* a of the scene (PressureLawsAndTaggedPacketsPartIV §5.10(f)) is not a chart of an environment (Part I §1.2), and 2.8 uses both; a *cabin* (Part IV §4.16) is not the cabin of PressureLawsAndTaggedPacketsPartV; the digits of 3.10 are not the *Digits* of a mode of a number field of PressureLawsAndTaggedPacketsPartV §4.8(b). rate(i) (3.11) is the rate of the station of a wire, and charge(u) (3.12) the total rate paid along depths u.
- **Choices.** Three constructions use a choice, and every statement holds for every choice: the interior slopes σ_i that shift the output collars (1.5), the bijections that match the lanes of a facet with the lanes of a block or with the indices of a multiplier (1.3, 1.5), and the order of the faces in the angular projection (Part II §3.12(c), whose independence up to agreement is Part II §3.13(e)). A good grid for each block (1.4), a crowd off a finite set of roots (3.14) and a good beacon (2.9) are obtained by existence statements inside routes and are never data of a statement.
- **Universes.** Sets of labels, alphabets, index sets of problems, certificates and groupings, and the sets R, W and I lie in the lowest universe, as in the library.
- **Formal statements.** The roadmap's Lean file states nothing. Its three headline theorems are statements about activation problems, certificates, prisms, studios, traces, arenas, beacons and cabins, which are carriers of other roadmaps and not of the pinned libraries; the file's docstring names, for each headline, the carriers it lacks. The digits of 3.10 and the separation by grid labels of 1.3(a) are statable at the pins, on Mathlib's `ZMod`, `finFunctionFinEquiv`, reals and `Fin`, but they are not headline theorems, and they stay targets of this README.

## Layer 1: light from certificates

This layer repeats a problem over shards and repeats, builds a microscopic grid inside each block of a matrix certificate, proves that its facets form a valid prism, turns a scalar certificate into a prism of collars, and computes the Λ-mass of a sector's cone between two levels, which the collars use.

### 1.1 Repetition of a problem

Let A be an activation problem on ι (Part II §4.14(a)) and R (shards), W (repeats) finite sets.

- The *repetition* A^(R,W) has inputs R × W × X, multipliers R × Y and outputs R × W × Z, sectors read on the last coordinate (s_X(r, w, x) = s_X(x), s_Y(r, y) = s_Y(y), s_Z(r, w, z) = s_Z(z)), and an edge ((r, w, x), (r′, y), (r″, w″, z)) exactly when r = r′ = r″, w = w″ and (x, y, z) is an edge of A. Within a shard all repeats share the multipliers.
- A grouping 𝒢 of A (Part II §4.14(c)) repeats to 𝒢^(R,W) on R × W × G_X, R × G_Y and R × W × G_Z, with the maps acting on the last coordinate and rel(·, ·, ·) holding when the shard coordinates agree, the repeat coordinates of the first and third groups agree and rel_𝒢 holds of the last coordinates.
- A block B of 𝒢 and a shard r give the block B^(r,W) of 𝒢^(R,W): the columns and rows of B, lanes W × Lane, groups x(i, (w, j)) = (r, w, x(i, j)), y(κ, i) = (r, y(κ, i)), z(κ, (w, j)) = (r, w, z(κ, j)), centre ξ_(w,j) = ξ_j and scores f_x(i, (w, j)) = f_x(i, j), f_z(κ, (w, j)) = f_z(κ, j), everything else that of B.

**Statement.**

(a) If A has range [a, b], so has A^(R,W); if 𝒢 is valid for A, 𝒢^(R,W) is valid for A^(R,W).

(b) If #W ≤ M and A scalar-activates at (M, c), then A^(R,W) scalar-activates at (1, #R·#W·c).

(c) If #W ≤ M and A activates at (M, c), then A^(R,W) activates at (1, #R·#W·c).

Route (T1).
- (a) Cones and edges are read on the last coordinates, so every edge of the repetition lies over an edge of A with the same sectors, and the range condition is A's; rel holds of the repeated groups exactly when the coordinates agree and rel_𝒢 holds of the original groups, which by validity of 𝒢 is the edge relation.
- (b) Take a scalar certificate Q valid at M with claim ≥ c and the certificate with the same q and δ, index set R × W × I_Q, (r, w, i) ↦ ((r, w, x_i), (r, y_i), (r, w, z_i)) and sector K_i. Every clause of validity at 1 is the original one except two. Diagonal: an edge from (r, w, x_i) through (r′, y) to (r″, w″, z_(i′)) forces r = r′ = r″, w = w″ and an edge (x_i, y, z_(i′)), so i = i′ and y = y_i. Load at (r, y): the indices with multiplier (r, y) are the (r, w, i) with y_i = y, so the left side is #W·Σ_(y_i = y) mass(K_i) ≤ M·Σ_(y_i = y) mass(K_i) ≤ q·mass(s_Y(y))/δ, masses being ≥ 0 (PressureLawsAndTaggedPacketsPartIV §5.10(b)). The claim (1 − 10⁴q)·log 2·Σ mass is multiplied by #R·#W ≥ 0.
- (c) Take a matrix certificate (𝒢, s, (B_γ)_γ) valid at M with claim ≥ c, and key the blocks of the new certificate by pairs (r, γ): block (r, γ) is B_γ^(r,W). Every block clause at (s, 1) is the original one except the column count, P²⁰⁰·#W·#Lane·1 ≤ P²⁰⁰·#Lane·M ≤ #Col, and the row count, whose hypothesis that the lanes are nonempty passes from W × Lane to Lane. The repeated relation forces equal shard coordinates of the three groups and equal repeat coordinates of the input and output groups, and gives rel_𝒢 on the original groups, so the clauses chi and select follow from the original ones. claim(B_γ^(r,W)) = #W·claim(B_γ), so the claim is multiplied by #R·#W.

*Needs:* PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartII 4.14.

Problems, ranges, groupings, blocks and the two kinds of certificate are those of ActivationOfProjectedProductsPartII §4.14(a)–(c).

Locators: OAI26lib AX/ACT/Cloning.lean (Problem.repeatOn, Problem.Range.repeatOn, Grouping.repeatOn, Grouping.Valid.repeatOn, Hop.Activates.repeatOn, ACT.Block.repeatOn, ACT.Block.Valid.repeatOn, ACT.Block.claim_repeatOn, ACT.Activates.repeatOn); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**

- *One shard, one repeat.* For singletons R and W the repetition is A relabelled, and (b) with M ≥ 1 returns a certificate valid at 1 with the same claim, as it must: validity at M ≥ 1 implies validity at 1, the load clause only weakening as M decreases.
- *Shards do not share multipliers.* With multipliers Y shared by the shards (edges asking only r = r″), the indices with multiplier y would be the (r, w, i) with y_i = y for every shard r, the load at y would be #R·#W·Σ_(y_i = y) mass(K_i), and (b) would need #R·#W ≤ M; with multipliers R × Y it needs only #W ≤ M.
- *No repeats.* For W empty the repetition has no inputs, its certificate no indices, and the claim is 0 = #R·0·c.

### 1.2 Grids for a block

Let s be a valid specification and B a block of a grouping, valid at (s, 1) (Part II §4.14(c)), with columns Col, rows Row, lanes Lane, parameter t, widths w and radii rad_X, rad_Y. For naturals a′, b′, Square(s, a′, b′) is the set of maps from the axes of s to Fin a′ × Fin b′; it has (a′b′)^n_ax elements.

- A *grid* L for (s, B) is naturals U, V, H, l, m, a real r and injections col : Square(s, H, V) × Fin l → Col and row : Square(s, H + U, U) × Fin m → Row.
- load(B) = (rad_Y/rad_X)^(n+1)/t^n.
- L is *good* if s is valid, B is valid at (s, 1), P ≤ V, (1 + t)V ≤ U, 0 < r < 1, 1 − q ≤ r^n, #Lane ≤ q²·l, and, if Lane is nonempty, (1 − 200q)·#Col ≤ (HV)^n_ax·l and (1 + load(B))·l ≤ m.

**Statement.** If s is valid and B is valid at (s, 1), a good grid for (s, B) exists.

Route (T1). n_ax ≤ 12, P ≥ 1/q ≥ 10⁶, so qP ≥ 1, and 0 < t ≤ P.
- (i) V = ⌈P⌉, U = ⌈(1 + t)V⌉, H = UV, all ≥ 1: P ≤ V ≤ P + 1 ≤ P², U ≤ (1 + P)(P + 1) + 1 ≤ P⁴ and HV ≤ P⁸. (1 − q)U ≤ (1 + t)V since U ≤ (1 + t)V + 1 and q(1 + t)V ≥ 1; (1 − q)(V + 1) ≤ V since qV ≥ 1; and 1 − 3q ≤ (1 − q)², so (1 − 3q)(H + U)U = (1 − 3q)U²(V + 1) ≤ (1 + t)HV.
- (ii) c_col = (HV)^n_ax ≤ P⁹⁶ and c_row = ((H + U)U)^n_ax. The column clause of B, P²⁰⁰·#Lane ≤ #Col, gives #Lane·c_col ≤ (qP)³·P¹⁰⁰·#Lane ≤ q³P²⁰⁰·#Lane ≤ q³·#Col.
- (iii) (1 − 3q)^n_ax ≥ 1 − 36q (Bernoulli) and 1 − 50q ≤ (1 − q)(1 − 36q), so (1 − 50q)·c_row ≤ (1 − q)(1 + t)^n_ax·c_col. With the row clause of B, (1 − q)·#Col·(1 + t)^n_ax·(1 + load(B)) ≤ #Row for Lane nonempty: (1 − 50q)(1 + load(B))·#Col/c_col ≤ #Row/c_row.
- (iv) If Lane is empty take l = m = 0. Otherwise x₀ = #Col/c_col ≥ q⁻³ by (ii), so qx₀ ≥ 1; take l = ⌊(1 − 100q)x₀⌋ and m = ⌊#Row/c_row⌋. Then c_col·l ≤ #Col and c_row·m ≤ #Row; l ≥ (1 − 100q)x₀ − 1 ≥ (1 − 200q)x₀; q²l ≥ q²(1 − 200q)x₀ ≥ q³x₀ ≥ #Lane; and (1 + load)·l ≤ (1 + load)(1 − 100q)x₀ ≤ (1 − 50q)(1 + load)x₀ − 1 ≤ #Row/c_row − 1 < m, using 50q(1 + load)x₀ ≥ 1 and (iii).
- (v) r^n → 1 as r → 1 from below gives r.
- (vi) Square(s, H, V) × Fin l has c_col·l ≤ #Col elements and Square(s, H + U, U) × Fin m has c_row·m ≤ #Row, so the injections exist.

*Needs:* ActivationOfProjectedProductsPartII 4.14; Mathlib `Nat.ceil`, `Nat.ceil_lt_add_one`, `Nat.floor`, `Nat.lt_floor_add_one`, `one_add_mul_le_pow`, `Function.Embedding.nonempty_of_card_le`.

Specifications and blocks, with their column and row clauses, are those of ActivationOfProjectedProductsPartII §4.14(c).

Locators: OAI26lib AX/ACT/Grid.lean (ACT.Square, ACT.card_square, ACT.Grid, ACT.Block.load, ACT.Grid.Good, ACT.Grid.round, ACT.Grid.columns, ACT.Grid.fraction, ACT.Grid.rows), AX/ACT/Choice.lean (ACT.Grid.sizes, ACT.Grid.trim, ACT.Grid.assign, ACT.Grid.exists_good); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**

- *A computed grid.* For q = 10⁻⁶, P = 10⁶ and t = 1: V = 10⁶, U = 2·10⁶, H = 2·10¹² and HV = 2·10¹⁸ ≤ P⁸. Here (H + U)U = 4·10¹⁸ + 4·10¹² exceeds (1 + t)HV = 4·10¹⁸, while (1 − 3q)(H + U)U ≈ 4·10¹⁸ − 8·10¹² does not: the slack 1 − 3q in (i) is needed.
- *No lanes.* For Lane empty, l = m = 0 makes every clause hold (#Lane = 0 ≤ q²·0, the last two clauses void) and the injections are from empty sets.
- *The exponent.* load uses n = dim Mom = #ι + 1: for ι empty, load(B) = (rad_Y/rad_X)²/t, the factor of the row clause of Part II §4.14(c) at d = 0.

### 1.3 The microscopic facets of a grid

*Grid labels.* For naturals H, U, V with U, V ≥ 1 a grid label is λ = (λ₁, λ₂) ∈ Fin H × Fin(UV). Writing λ₂ = b′ + V·a′ (Mathlib `finProdFinEquiv`): kx(λ) = a′ = ⌊λ₂/V⌋ ∈ Fin U, kz(λ) = ⌊λ₂/U⌋ ∈ Fin V, left(λ) = (λ₁, λ₂ mod V) ∈ Fin H × Fin V and right(λ) = (λ₁ + kx(λ), λ₂ mod U) ∈ Fin(H + U) × Fin U. For r > 0: slope_r(λ) = 2(knot_U(r, kx(λ)) + λ₁·r/U), intercept_r(λ) = knot_U(r, kx(λ))², and score_λ(p) = slope_r(λ)·p − intercept_r(λ) for real p.

*Panes.* Let L be a grid for (s, B). A *key* ν assigns a grid label for (H, U, V) to each axis; Key(L) has (HUV)^n_ax elements. Widths: wX(k) = r·w(k)/U on the axes and r·w(k) off them, wY = t·wX, wZ = (1 + t)·wX. Offsets: offX(ν)(k) = knot_U(w(k), kx(ν_k)) and offZ(ν)(k) = knot_V(w(k), kz(ν_k)) on the axes, 0 off them. Panes: PX(ν, j) = box(ξ_j + offX(ν), wX), PY(ν) = box(η + offZ(ν) − offX(ν), wY), PZ(ν, j) = box(ξ_j + η + offZ(ν), wZ). Scores, with slopes and intercepts at width w(k): φX(ν, j)(p) = Σ_axes score_(ν_k)(p_k − ξ_j(k)), φY(ν)(p) = Σ_axes (slope(ν_k)·(p_k − η_k) + intercept(ν_k)), φZ(ν, j)(p) = Σ_axes slope(ν_k)·(p_k − ξ_j(k) − η_k). column(ν, i) = col((left(ν_k))_k, i) and line(ν, κ) = row((right(ν_k))_k, κ).

*Facets.* For a key ν and a bijection e of the lanes of a chunk with n′ = #Lane lanes onto Lane, Facet(ν, e) (Part IV §3.9(c)) has chunk (l, m, #Lane); rate rate_X = (1 − q)·dens(rad_X)·Π_k wX(k) at its input slots and rate_Y = (1 − q)·dens(rad_Y)·Π_k wY(k) at its multiplier slots, the products over {∗} ⊔ ι; the form χ of B; the input spot (i, j) with set PX(ν, e(j)), tag x(column(ν, i), e(j)), first score f_x(column(ν, i), e(j)) and second score φX(ν, e(j)); the multiplier spot (κ, i) with set PY(ν), tag y(line(ν, κ), column(ν, i)), first score f_y at that pair and second score φY(ν); the output spot (κ, j) with set PZ(ν, e(j)), tag z(line(ν, κ), e(j)), first score f_z at that pair and second score φZ(ν, e(j)).

**Statement.**

(a) |knot_U(r, kx(λ)) − knot_V(r, kz(λ))| ≤ r/(2U) + r/(2V); right(λ) = right(λ′) gives slope_r(λ) = slope_r(λ′); λ is determined by (left(λ), kx(λ)) and by (right(λ), kz(λ)); and if left(λ) = left(λ′) and |p − knot_U(r, kx(λ))| < r/(2U), then score_λ′(p) ≤ score_λ(p), with equality only if λ = λ′.

(b) p ∈ PX(ν, j) and p′ ∈ PY(ν) give p + p′ ∈ PZ(ν, j); and φX(ν, j)(p) + φY(ν)(p′) = φZ(ν, j)(p + p′) for all p, p′ ∈ Mom.

(c) For L good, on each axis k: |p_k − ξ_j(k) − knot_U(w(k), kx(ν_k))| < w(k)/(2U) on PX(ν, j), and |p_k − ξ_j(k) − η_k − knot_V(w(k), kz(ν_k))| < w(k)/(2V) on PZ(ν, j); PX(ν, j) lies in the block box bx(j), PY(ν) in by, and PZ(ν, j) in the interior of bz(j).

(d) For L good: if column(ν, i) = column(ν′, i′), line(ν′, κ) = line(ν″, κ′), p ∈ PX(ν, j), p′ ∈ PY(ν′), p + p′ ∈ PZ(ν″, j) and φX(ν, j)(p) + φY(ν′)(p′) ≤ φZ(ν″, j)(p + p′), then ν = ν′ = ν″, i = i′ and κ = κ′.

(e) For L good, every Facet(ν, e) is good (Part IV §3.9(c)) for the tint (q, h, δ, 0).

(f) For L good, (1 − 10⁴q)·claim(B)·h ≤ (1 − 1000q)·Σ_ν fuel(Facet(ν, e)), where claim(B) = #Col·#Lane·dens(rad_X)·Π_(k∈ι) w(k) is the term of B in the claim of a matrix certificate (Part II §4.14(c)).

Route (T1).
- (a) With λ₂ = b′ + V·a′, knot_U(r, a′) − knot_UV(r, λ₂) = (r/(UV))·(V/2 − b′ − 1/2), of absolute value < r/(2U) as 0 ≤ b′ < V; likewise with U and V exchanged; then the triangle inequality. slope_r(λ) = 2((right(λ)₁ + 1/2)·r/U − r/2). λ₂ = (λ₂ mod V) + V·kx(λ) = (λ₂ mod U) + U·kz(λ) and λ₁ = right(λ)₁ − kx(λ). score_λ(p) = tangent(knot_U(r, kx(λ)), p) + 2λ₁·(r/U)·p, and of two tangent lines of the square at distinct knots of spacing r/U the one at the knot within r/(2U) of p is strictly larger at p (Part II §4.14(e)).
- (b) Widths add (wX + wY = wZ), centres add, and scores telescope axis by axis.
- (c) r < 1 gives the bound on PX; (1 + t)V ≤ U and r < 1 give (1 + t)·r·w/U < w/V, the bound on PZ. |knot_N(w, i)| + w/(2N) ≤ w/2 (Part II §4.14(e)) gives the boxes on the axes, bx(j) being box(ξ_j, w) and bz(j) having widths w on the axes and (1 + t)w off them; on PY on an axis, |p_k − η_k| ≤ w/(2U) + w/(2V) + t·r·w/(2U) ≤ 3w/(2P) ≤ 3w/P, the half-width of by, as V ≥ P, U ≥ (1 + t)V ≥ V and t·r·V < U; off the axes r < 1 suffices.
- (d) Injectivity of col and row gives left(ν_k) = left(ν′_k), right(ν′_k) = right(ν″_k), i = i′ and κ = κ′. By (a), φZ(ν″, j) = φZ(ν′, j), so by (b) φX(ν, j)(p) ≤ φX(ν′, j)(p); by (c) and (a) each term of φX(ν′, j)(p) is at most the matching term of φX(ν, j)(p), with equality only if ν_k = ν′_k, so ν = ν′. p + p′ lies within w/(2V) of the knots of kz(ν′_k) and of kz(ν″_k), which are w/V apart unless equal (Part II §4.14(e)), so with right(ν′_k) = right(ν″_k) and (a), ν′ = ν″.
- (e) The tint is good (Part IV §3.9(a)). ∗ is an axis with w(∗) = h, ξ_j(∗) = 1 and η_∗ = δ (Part II §4.14(c)), so by (c) p_∗ is within h/2 of 1 on PX, within qδ of δ on PY (the clause of by) and within h/2 of 1 + δ on PZ. So the panes lie in {p_∗ > δ/2}, are good spots and offer rate_X and rate_Y (Part IV §3.10(b): the norm is at most rad_X on bx(j) ⊇ PX(ν, j) and at most rad_Y on by ⊇ PY(ν)). Covers come from (c) and the covers of the block (PZ lies in the interior of bz(j), whose points are covered); the shells |p_∗ − 1| ≤ h/2 ≤ 2q on PX, |p_∗ − δ| ≤ qδ on PY, |p_∗ − 1| ≤ δ + h/2 ≤ 2q on PZ (δ ≤ qh), and |χ − 1| ≤ h/8 on by ⊇ PY; the clauses for w = 0; rel on the tags from the first clause of the block; exact matches by (b), (c) and the score equality of the block. Wet: rate_X, rate_Y > 0 and rate_X = load(B)·rate_Y (Π wY = t^n·Π wX), so l·(rate_X + rate_Y) = (1 + load(B))·l·rate_Y ≤ m·rate_Y, with #Lane ≤ q²·l.
- (f) fuel(Facet(ν, e)) = l·#Lane·rate_X; there are (HUV)^n_ax keys and U^n_ax·Π_k wX(k) = r^n·Π_k w(k), so Σ_ν fuel = (HV)^n_ax·l·(1 − q)·r^n·#Lane·dens(rad_X)·Π_k w(k), while claim(B)·h = #Col·#Lane·dens(rad_X)·Π_k w(k), the products over {∗} ⊔ ι. If Lane is empty both sides vanish; otherwise 1 − 10⁴q ≤ (1 − 1000q)(1 − 200q)(1 − q)², (1 − 200q)·#Col ≤ (HV)^n_ax·l and 1 − q ≤ r^n.

*Needs:* §1.2; PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartIV 3.9; ActivationOfProjectedProductsPartIV 3.10; Mathlib `finProdFinEquiv`.

Blocks, chunks with Wet, knots and tangents are those of ActivationOfProjectedProductsPartII §4.14(c)–(e); tints, spots, facets and box spots those of ActivationOfProjectedProductsPartIV §§3.9 and 3.10(b).

Locators: OAI26lib AX/ACT/Ink.lean (ACT.Ink.Color, x, z, left, right, fine, close, slope, fee, score, slope_eq, left_ext, right_ext, select), AX/ACT/Windows.lean (ACT.Grid.Key, wx, wy, wz, dx, dz, X, Y, Z, add, Good.x_pin, Good.wfit, Good.z_pin, Good.x_dom, Good.z_interior, Good.y_dom), AX/ACT/Tints.lean (ACT.Grid.column, line, sx, sy, sz, add_score, Good.select), AX/ACT/Facet.lean (ACT.Spec.tint, ACT.Grid.α, β, chunk, lane, facet, Good.gx, Good.gy, Good.gz, Good.rate_ratio, Good.wet, Good.facet), AX/ACT/Flood.lean (ACT.Grid.fuel, ore, Good.total, Good.flood); proved in the collection's Lean development.

*Status:* definitions; T1.

**Checks.**

- *A grid label.* For H = 1, U = 2, V = 3 and λ = (0, 5): kx = 1, kz = 2, left = (0, 2), right = (1, 1). At r = 1, knot_2(1, 1) = 1/4 and knot_3(1, 2) = 1/3, 1/12 apart, within 1/4 + 1/6; slope = 2·(1/4) = 1/2 = 2((1 + 1/2)/2 − 1/2).
- *The intercept is needed.* For U = 3, r = 1 and λ₁ = 0 the knots are −1/3, 0 and 1/3. At p = 0.05, within 1/6 of the knot 0, the scores with intercepts are 0, −0.0778 and −0.1444 at the knots 0, 1/3 and −1/3, so the knot 0 wins, as (a) says; the scores slope·p without intercepts are 0, 0.0333 and −0.0333, and the wrong knot 1/3 wins.
- *The fuel identity for ι empty.* With axes {∗}, U·wX(∗) = r·h = r^n·w(∗) at n = 1.

### 1.4 A matrix certificate gives light

**Statement.** If A activates at (1, c), then Light(A, c).

Route (T1 given 1.2 and 1.3). Take a matrix certificate (𝒢, s, (B_γ)_γ) valid at 1 with claim ≥ c, a good grid L_γ for each block (1.2) and a bijection e_γ of lanes for each. The prism has the grouping 𝒢, the tint (q, h, δ, 0) and the facets Facet(ν, e_γ) of L_γ indexed by the pairs (γ, ν), ν a key of L_γ. It is valid (Part IV §3.9(d)): the tint is good (0 < h ≤ q, δ ≤ qh ≤ q, q ≤ 10⁻⁶, w = 0); range and grouping are those of the certificate; the facets are good (1.3(e)); the forms agree by the clause chi of the certificate; select: if spots of the facets (γ, ν), (γ′, ν′), (γ″, ν″) have rel-related tags, p, p′, p + p′ lie in their sets and the first scores satisfy f_x(p) + f_y(p′) ≤ f_z(p + p′), then the points lie in the block boxes (1.3(c)), the clause select of the certificate gives γ = γ′ = γ″ and equal columns, rows and lanes, so equal facet lanes, and the score equality of the block gives equality; if moreover the second scores satisfy φX + φY ≤ φZ, 1.3(d) gives ν = ν′ = ν″ and equal batch indices. Payoff: c·h ≤ (1 − 10⁴q)·log 2·Σ_γ claim(B_γ)·h ≤ (1 − 1000q)·log 2·Σ_(γ,ν) fuel by 1.3(f).

*Needs:* §§1.2 and 1.3; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartIV 3.9.

Matrix certificates are those of ActivationOfProjectedProductsPartII §4.14(c); prisms and light those of ActivationOfProjectedProductsPartIV §3.9(d), (e).

Locators: OAI26lib AX/ACT/Light.lean (ACT.Activates.light); proved in the collection's Lean development.

*Status:* T1 given 1.2 and 1.3.

**Checks.**

- *No blocks.* A matrix certificate without blocks has claim 0 and gives the prism without facets, which is valid with every claim c ≤ 0 and with none above, as the Check of Part IV §3.9 says.

### 1.5 Collars and scalar certificates

For a sector K, μ ∈ Mom and reals ℓ, h, the *cuff* is cuff(K, μ, ℓ, h) = {p : |p_∗ − ℓ| ≤ ℓh/2 and p − μ ∈ cone(K)}, and spot(K, μ, ℓ, h, ϑ) is the spot (Part IV §3.9(b)) with set cuff(K, μ, ℓ, h), tag ϑ and both scores 0.

Let Q = (q, δ, I_Q, x, y, z, K) be a scalar certificate of A (Part II §4.14(b)) and σ = (σ_i) a family of slopes with σ_i in the interior of s_Z(z_i); shift_σ(i, h) = h·dir(σ_i). Q *works at h for σ* if Q is valid at 1, 0 < h ≤ q, and for every i, p ∈ cuff(K_i, 0, 1 − δ, h) and p′ ∈ cuff(s_Y(y_i), 0, δ, h): p + p′ ∈ cuff(s_Z(z_i), shift_σ(i, h), 1, h). The *prism of Q at h for σ*, with bijections e = (e_y): the grouping with A's own X, Y, Z, identity maps and relation edge; the tint (q, h, δ, (1 − δ)/δ); and for each y ∈ Y, with F_y = {i : y_i = y}, a facet with chunk (1, 1, #F_y), lanes matched with F_y by e_y, form χ(p) = p_∗/δ, rate rx(i) = (1 − 4q)·h·mass(K_i) at the input slot of lane i and ry(y) = (1 − 4q)·(h/δ)·mass(s_Y(y)) at the multiplier slot, input spot spot(K_i, 0, 1 − δ, h, x_i), multiplier spot spot(s_Y(y), 0, δ, h, y) and output spot spot(s_Z(z_i), shift_σ(i, h), 1, h, z_i).

**Statement.**

(a) For ℓ > 0, h ≤ 1 and μ ∈ cone(K), spot(K, μ, ℓ, h, ϑ) is good.

(b) For ℓ > 0, 0 < h ≤ q ≤ 1/10 and a real e₀ ≤ (1 − 4q)·(h/ℓ)·mass(K), spot(K, 0, ℓ, h, ϑ) offers e₀.

(c) For every family σ of interior slopes, a scalar certificate valid at 1 works at some h for σ.

(d) If Q works at h for σ, the facets of its prism are good for its tint, and Light(A, c′) holds for every c′ ≤ claim(Q).

(e) If A scalar-activates at (1, c), then Light(A, c).

Route.
- (a) (T1) The cuff is closed and lies in the compact set {p ∈ cone(K) : p_∗ ≤ ℓ + ℓh/2}, since cone(K) + μ ⊆ cone(K); its interior, {p : |p_∗ − ℓ| < ℓh/2 and p − μ in the interior of cone(K)}, is the cut of the momentum cell {p_∗ > ℓ − ℓh/2} by {|p_∗ − ℓ| < ℓh/2} and by the translate of the interior of cone(K), so it is a momentum cell (Part IV §3.10(a)), as ℓ − ℓh/2 > 0.
- (b) (T1 given 1.16) The interior of cuff(K, 0, ℓ, h) is {p in the interior of cone(K) : α < p_∗ < α′} with α = ℓ(1 − h/2) > 0 and α′ = ℓ(1 + h/2), so by 1.16 its Λ-mass is mass(K)·(1/α − 1/α′) = (h/ℓ)·mass(K)/(1 − h²/4). It is positive, mass(K) being > 0 (PressureLawsAndTaggedPacketsPartIV §5.10(b)), and it exceeds (1 − 4q)(h/ℓ)·mass(K) ≥ e₀, so max(e₀, 0) is below it. The library bounds r^(−2) below by (ℓ + ℓh/2)^(−2) on the interval instead, which gives (h/ℓ)·mass(K)/(1 + h/2)², enough since (1 − 4q)(1 + h/2)² < 1 for 0 < h ≤ q.
- (c) (T1) (s₁, s₂, s₃, u, u′) ↦ s₂·dir(u) + s₃·dir(u′) − s₁·dir(σ_i) is continuous, and at (0, 1 − δ, δ) it maps K_i × s_Y(y_i) into the interior of cone(s_Z(z_i)), as (1 − δ)·dir(u) + δ·dir(u′) = dir((1 − δ)u + δu′) and by the mix clause of Q. By compactness of K_i × s_Y(y_i) some ε > 0 serves all (s₁, s₂, s₃) within ε of it. For 0 < h < ε with h ≤ q the points of the two input cuffs are s₂·dir(u) and s₃·dir(u′) with |s₂ − (1 − δ)| ≤ (1 − δ)h/2 and |s₃ − δ| ≤ δh/2, and their sum has vertical coordinate within h/2 of 1.
- (d) (T1) The tint is good (0 < h ≤ q, 0 < δ ≤ q ≤ 10⁻⁶, w = (1 − δ)/δ > 0); the range is that of Q; the grouping is valid (identity maps); all facets have the same form. The spots are good by (a); they offer their rates by (b) with ℓ = 1 − δ (rx(i) ≤ (1 − 4q)(h/(1 − δ))·mass(K_i)) and ℓ = δ; covers from K_i ⊆ s_X(x_i). On the input sets |p_∗ − 1| ≤ δ + h/2 ≤ 2q and |χ(p) − w| = |p_∗ − (1 − δ)|/δ ≤ wh/2; on the multiplier sets |p_∗ − δ| ≤ δh/2 ≤ qδ and |χ(p) − 1| ≤ h/2; on the output sets |p_∗ − 1| ≤ h/2, and each lies in the interior of cone(s_Z(z_i)), the shift being interior; the clauses for w = 0 are void. Wet, scalar case: the rates are positive, and by the load clause at M = 1, Σ_(i∈F_y) rx(i) = (1 − 4q)h·Σ_(F_y) mass(K_i) ≤ q·ry(y) ≤ 4q·ry(y). Edges and exact matches come from Q and from "works". Select: a relation between the input spot of lane i of facet y, the multiplier spot of facet y′ and the output spot of lane i′ of facet y″ is an edge (x_i, y′, z_(i′)), so the diagonal clause gives i = i′ and y′ = y_i, hence y = y′ = y″ and equal lanes, with one column and one row; the scores are zero. Payoff: Σ_y fuel = (1 − 4q)h·Σ_i mass(K_i), and c′·h ≤ (1 − 10⁴q)·log 2·h·Σ_i mass(K_i) ≤ (1 − 1000q)(1 − 4q)·log 2·h·Σ_i mass(K_i).
- (e) (T1) (c) and (d).

*Needs:* §1.16; PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartIV 3.9; ActivationOfProjectedProductsPartIV 3.10; Mathlib `IsCompact.eventually_forall_of_forall_eventually`.

Problems, scalar certificates, chunks and Wet are those of ActivationOfProjectedProductsPartII §4.14(a), (b), (d); tints, spots, facets, prisms and momentum cells those of ActivationOfProjectedProductsPartIV §§3.9 and 3.10(a).

Locators: OAI26lib AX/Hop/Cuff.lean (Hop.cuff, cuff_open, cuff_vert, cuff_cone, spot, spot_good, angular_interior, spot_offers), AX/Hop/Mix.lean (Hop.Cert.shift, shift_in, Works, Valid.works), AX/Hop/Step.lean, AX/Hop/Light.lean (Hop.Cert.prism, fuel, fuel_sum, single, Works.light, Hop.Activates.light); proved in the collection's Lean development.

*Status:* definitions; (a), (c)–(e) T1, given PressureLawsAndTaggedPacketsPartIV §5.10 and ActivationOfProjectedProductsPartIV §§3.9 and 3.10(a); (b) T1 given 1.16.

**Checks.**

- *A collar computed.* For K = [−1, 1] (d = 1, mass 1/√2), ℓ = 1 and h = q = 1/10: the exact mass of the interior of the cuff (1.16) is 0.0707107/0.9975 ≈ 0.070888, the library's lower bound 0.0707107/1.1025 ≈ 0.064137, and the rate (b) asks for (1 − 0.4)·0.1·0.707107 ≈ 0.042426.
- *The shift is needed.* The cuff of s_Z(z_i) at μ = 0 contains points r·dir(x) with x on the boundary of s_Z(z_i), which lie on the boundary of cone(s_Z(z_i)) and fail the clause of Part IV §3.9(c) that asks the output set to lie in the interior of its cover; the interior vector shift_σ(i, h) moves the cuff inside.
- *h ≤ 0 in (a).* For h < 0 the cuff is empty and for h = 0 it lies in the hyperplane {p_∗ = ℓ}; in both cases its interior is empty, and the empty set is a momentum cell, the cut of Mom by {0 < −1} (Part IV §3.10(a), the form 0 with the bound −1 ≠ 0). So (a) holds for every h ≤ 1, as stated, and the library's spot_good carries the same hypotheses.

### 1.16 The Λ-mass of a sector between two levels

Let K be a sector of slopes (PressureLawsAndTaggedPacketsPartIV §5.10(a)) and α, α′ reals with 0 < α < α′.

**Statement.** Λ({p ∈ cone(K) : α ≤ p_∗ ≤ α′}) = Λ({p in the interior of cone(K) : α < p_∗ < α′}) = mass(K)·(1/α − 1/α′).

Route (T1). Apply the polar form of Λ (PressureLawsAndTaggedPacketsPartIV §5.10(c)) to the indicator of each set, which vanishes on {p_∗ ≤ 0} since α > 0. For r > 0 the point r·dir(x) has vertical coordinate r and lies in cone(K) exactly when x ∈ K, so the closed set has Λ-mass ∫_α^α′ r^(−2)·mass(K) dr = mass(K)·(1/α − 1/α′). The interior of cone(K) is given by the strict face inequalities (PressureLawsAndTaggedPacketsPartIV §5.10(a)), so at each level r ∈ (α, α′) the open set differs from the closed one by the points r·dir(x) with x on the boundary of K, a null set for the angular measure (PressureLawsAndTaggedPacketsPartIV §5.10(b), convex sets of slopes having null boundary), and the two end levels contribute nothing to the integral over r.

This section is a fact about sectors and Λ alone; it belongs in PressureLawsAndTaggedPacketsPartIV Layer 5, beside its §5.10(c), and is stated here.

*Needs:* PressureLawsAndTaggedPacketsPartIV §5.10; PressureLawsAndTaggedPackets §1.2 (for the first Check only).

Locators: written here; OAI26lib AX/Hop/Cuff.lean (angular_interior, spot_offers) proves the lower bound that the route of 1.5(b) compares with.

*Status:* T1.

**Checks.**

- *No slopes.* For ι empty the one sector has mass 1 and cone [0, ∞), and the statement reads Λ({α ≤ p ≤ α′}) = 1/α − 1/α′, the density being 1/p² (c_0 = 1); at (α, α′) = (1, 2) this is 1/2, the mass of the slab of the band (1, 2) of PressureLawsAndTaggedPackets §1.2.
- *Half an interval.* For d = 1, K = [0, 1] has mass 1/(2√2) ≈ 0.353553, and the statement gives ≈ 0.176777 for (α, α′) = (1, 2); integrating the density (1/2)·|p|^(−3) of Λ over {1 ≤ p_∗ ≤ 2, 0 ≤ p₁ ≤ p_∗} gives the same value. With the length of K (which is 1) in place of mass(K), the formula would give 1/2, the mass of the whole slab.
- *The cuff.* For α = ℓ(1 − h/2) and α′ = ℓ(1 + h/2), 1/α − 1/α′ = (h/ℓ)/(1 − h²/4); at ℓ = h = 1 both sides are 4/3 = 2 − 2/3.

### Examples

The repetition with one shard and one repeat; the grid with q = 10⁻⁶, P = 10⁶, t = 1; the grid label (0, 5) for (H, U, V) = (1, 2, 3); the knots −1/3, 0, 1/3 separated by tangent scores; the collar of [−1, 1] at h = 1/10; the prism without facets; the Λ-mass 0.176777 of the cone of [0, 1] between the levels 1 and 2.

### Dependencies

1.1 needs PressureLawsAndTaggedPacketsPartIV §5.10 and ActivationOfProjectedProductsPartII 4.14. 1.2 needs ActivationOfProjectedProductsPartII 4.14 and Mathlib. 1.3 needs 1.2, PressureLawsAndTaggedPacketsPartIV §5.10, ActivationOfProjectedProductsPartII 4.14, ActivationOfProjectedProductsPartIV 3.9 and ActivationOfProjectedProductsPartIV 3.10. 1.4 needs 1.2, 1.3, ActivationOfProjectedProductsPartII 4.14 and ActivationOfProjectedProductsPartIV 3.9. 1.5 needs 1.16, PressureLawsAndTaggedPacketsPartIV §5.10, ActivationOfProjectedProductsPartII 4.14, ActivationOfProjectedProductsPartIV 3.9 and ActivationOfProjectedProductsPartIV 3.10. 1.16 needs PressureLawsAndTaggedPacketsPartIV §5.10, and its first Check PressureLawsAndTaggedPackets §1.2.

## Layer 2: calls from a bank

This layer defines crowds of fresh sector bits, their activation and calls, meshes a sector by sectors that face finitely many others, compares station prices under the radar, and derives calls from a bank arena at an embedding into ℂ_2.

### 2.6 Crowds, activation and calls

Let E = (F, S, H, kit, a, D, Z) be a studio on ι (Part II §2.6(a)) and A an activation problem on ι.

- cap(E, A) = Σ over the wires i of mass(color(i))·log 2·(D/Z).
- The *post* of a wire i is the fresh sector station on color(i) with alphabet ℤ/2 for H and the chart a (PressureLawsAndTaggedPacketsPartIV §5.11); its slope is mass(color(i))·log 2 (Part II §1.18), so its rate (Part I §1.2(a)) is mass(color(i))·log 2·(D/Z).
- A *crowd* Γ of A in E is a batch of the posts, one seat per wire (Part I §5.12(c)); crew(Γ) is its tuple of seat signals, roots(Γ) its roots and sym(Γ) its joint signal, so wire(crew Γ) = sym(Γ).
- For f = (f_i) indexed by the wires with f_i : Ω_E → ℤ/2: f is *typed* if each f_i is typed on color(i) (Part II §2.6(b)); wire(f) is the tuple; prod(f)(z) = Σ over the (x, y) with edge(x, y, z) of proj_(s_Z(z))(f_x·f_y) (Part II §3.12), and prod(f) is the tuple over Z.
- activation(Γ) = H_start(roots Γ)(exact(0, sym Γ), prod(crew Γ)), the entropy at the foot exact(0, sym Γ) of the start trace of roots(Γ) (Part I §§4.9 and 4.11).
- E *has calls*, Call(E), if for every problem A, every crowd Γ of A in E and every real c with Light(A, c) (Part IV §3.9(e)), c·(D/Z) ≤ activation(Γ).

**Statement.**

(a) For every finite set of roots there is a crowd of A in E whose roots are disjoint from it.

(b) If f is typed and wire(f) is supported on a set of roots s, so is prod(f); crew(Γ) is typed; and prod(crew Γ) is live at exact(d, sym Γ) in every trace, for every real d.

(c) p_start(exact(d, sym Γ)) = d·cap(E, A) for every real d, the start trace being that of roots(Γ).

(d) For reals d, ρ let high(d, ρ) = exact(d, sym Γ) + exact(d + ρ, prod(crew Γ)). Then high(d, ρ) is a foot of the start trace; for ρ ≥ 0, p_start(high(0, ρ)) = ρ·activation(Γ) and d·cap(E, A) + ρ·activation(Γ) ≤ p_start(high(d, ρ)) for every real d.

Route (T2).
- (a) Fresh batches exist off every finite set of roots (Part I §5.12(d)).
- (b) Sums and products keep support (Part I §1.2(ii)), and so do projections of colorful signals (Part II §3.12(b), (d)); the types come from the fresh station, whose identity has type color(i) (Part II §1.18), through its seats (Part II §2.6(b)); signals on roots read at a common depth are live (Part I §4.9(c)).
- (c) The start value of all roots read at depth d is d times the sum of their rates (Part I §§4.9(b) and 5.13(d)); exact(d, sym Γ) and that test of the roots bound each other, and the rates of the roots are those of the posts, summing to cap(E, A).
- (d) A foot stays a foot when a read of a signal live at it is added (Part I §3.8(e)); p(G@0 + exact(ρ, f)) = ρ·H for ρ ≥ 0 (Part I §4.11(a)); for the bound, stitch the free read of prod(crew Γ) at −d given exact(−d, sym Γ) with high(d, ρ): ρ·activation(Γ) ≤ p_start(exact(−d, sym Γ)) + p_start(high(d, ρ)) = −d·cap(E, A) + p_start(high(d, ρ)) by (c).

*Needs:* PressureLawsAndTaggedPacketsPartIV §§5.10 and 5.11; ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 1.2; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProducts 5.12; ActivationOfProjectedProducts 5.13; ActivationOfProjectedProductsPartII 1.18; ActivationOfProjectedProductsPartII 2.6; ActivationOfProjectedProductsPartII 3.12; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartIV 3.9; ActivationOfProjectedProductsPartIV 3.13.

The clauses of the family it uses: ActivationOfProjectedProducts §§1.1, 1.2(a), (c), (ii), 3.6, 3.7, 3.8(a), (d), (e), 4.9(b), (c), 4.11(a), 5.12(c), (d) and 5.13(d); ActivationOfProjectedProductsPartII §§1.18, 2.6(a), (b), 3.12(b), (d) and 4.14(a); ActivationOfProjectedProductsPartIV §§3.9(e) and 3.13.

Locators: OAI26lib AX/Relay/Crowd.lean (Ping.cap, posts, rate, Crowd, crowd, Typed.on, crew, typed, gate_live, activation, base, high, high_good, price_zero, high_bound, Call), AX/Relay/Ping.lean (Ping.Typed, wire, sum, gate); proved in the collection's Lean development.

*Status:* definitions; T2.

**Checks.**

- *A problem without wires.* For X and Y empty, cap(E, A) = 0, the crowd is the empty batch, prod(crew Γ) is the empty tuple and activation(Γ) = 0, the entropy of a constant (Part I §4.11(c)); every prism for A has fuel 0, so Light(A, c) only for c ≤ 0, and Call holds for such A in every studio.
- *(c) at depth 1.* For ι empty, X = {x}, Y = {y} and both colors the one sector of mass 1: cap(E, A) = 2·log 2·D/Z, and p_start(exact(1, sym Γ)) is the sum of the rates log 2·D/Z of the two posts.

### 2.7 Meshing a sector

Facing (a sector J faces L if J ⊆ L or the interior of cone(J) misses cone(L)) and apart families (distinct members have disjoint interiors) are those of Part II §3.13(a), (c).

**Statement.** For a sector K and finitely many sectors L_z there is a finite apart set 𝒮 of sectors whose cones cover cone(K), each member of 𝒮 facing every L_z.

Route (T1 given PressureLawsAndTaggedPacketsPartIV §5.10(a) and Part II §3.11(a)). Let 𝒟 be the finite set of the faces of the L_z, and side(f) = {x : f(dir x) ≤ 0}. By induction on the subsets 𝒟′ ⊆ 𝒟: for every sector K there is an apart 𝒮 covering cone(K), each member J inside K and, for every f ∈ 𝒟′, J ⊆ side(f) or J ⊆ side(−f). For 𝒟′ empty take {K}. Adding f: if K lies in side(f) or side(−f), keep the set for K; otherwise K splits (Part II §3.11(a)) into the sectors K₁ = K ∩ side(f) and K₂ = K ∩ side(−f), and the union of the sets for K₁ and K₂ serves: the interior of cone(K₁) lies in {f < 0}, x ↦ f(dir x) being affine and not constant on K, and cone(K₂) in {f ≥ 0}, so members from the two sets have disjoint interiors; and a point ϱ·dir(x) of cone(K) lies in cone(K₁) or cone(K₂) according to the sign of f(dir x). Facing: if the interior of cone(J) meets cone(L_z) at p, then J ⊆ side(−f) is impossible for a face f of L_z, since f ≠ 0 is ≥ 0 on cone(J), hence > 0 on its interior, while f(p) ≤ 0; so J satisfies every face inequality of L_z and J ⊆ L_z.

Known: for sectors this is the subdivision of a convex set with interior by finitely many hyperplanes into its cells with interior. ScatteringDiagrams §1.1 has the corresponding complex for presentations by rational functionals, and TuttePolynomialAndArrangements §3.1 defines the regions of a real arrangement, the components of the complement of its hyperplanes, without the statement that their closures cover or the cut of a convex set. ActivationOfProjectedProductsPartII plans a section at the end of ConvexAnalysisAndDuality Layer 1 on cuts of a convex body by hyperplanes: a closed convex set P with interior in a finite-dimensional real space, cut by finitely many nonconstant affine functions, is covered by its cells with interior, which have disjoint interiors and each lie on one side of every cut. That statement would give 2.7 directly: take P = K in the space of slopes and the nonconstant functions x ↦ f(dir x), f a face of some L_z; the cells with interior are sectors inside K, apart, covering, and each lies in side(f) or side(−f) for every such face (trivially when f(dir x) is constant), and facing follows as above. The route above, the library's induction, does not need that section.

*Needs:* PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartII 3.11; ActivationOfProjectedProductsPartII 3.13.

Splits are those of ActivationOfProjectedProductsPartII §3.11(a), facing and apart families those of ActivationOfProjectedProductsPartII §3.13(a), (c).

Locators: OAI26lib AX/Relay/Apart.lean (mesh_sector); proved in the collection's Lean development.

*Status:* T1 given PressureLawsAndTaggedPacketsPartIV §5.10(a) and ActivationOfProjectedProductsPartII §3.11(a).

**Checks.**

- *An interval against two.* For d = 1, K = [−1, 1], L₁ = [0, 2] and L₂ = [−3, −1/2]: the face −p₁ of L₁ splits K at 0, and the face p₁ + p_∗/2 of L₂ splits [−1, 0] at −1/2, giving {[−1, −1/2], [−1/2, 0], [0, 1]}. It is apart and covers cone(K); [0, 1] lies in L₁ and its cone interior misses cone(L₂); [−1, −1/2] lies in L₂ and its cone interior misses cone(L₁); the cone interior of [−1/2, 0] misses both. Without the faces of L₂, the member [−1, 0] would not face L₂: it is not inside L₂ and its cone interior meets cone(L₂).

### 2.8 The station comparison and the relay

In this section S is a scene, a a chart of S on ι (PressureLawsAndTaggedPacketsPartIV §5.10(f)), 𝔅 a beacon for (A, a) (Part IV §3.13(a)), C a coast of 𝔅 (Part IV §4.14(c)) and Ψ a cabin on a set α, with ports o, port bits send(o), wire bits wire_i, In and Out; in (d), S and a are the scene and chart of a studio E and α = Ω_E. Part IV §4.16 defines a cabin on a finite nonempty set α as bits wire_i : α → ℤ/2 for the wires and echo_(j,K) : α → ℤ/2 for the entries j and K ∈ sea(j), with air_j, In, Out, the ports, their bits and the predicates Shield and Back on configurations on α given by formulas whose only sums are over the wires, the entries and the finite sets sea(j). Here a cabin on any set α is the same data with the same formulas, and its pull-back along a map β → α of label sets composes every bit with that map. Radar(H, v, C) of that section speaks of cabins on finite nonempty sets only: the route of (c) applies it to the cabin pulled back to the labels of a trial of s, a finite nonempty set (PressureLawsAndTaggedPacketsPartIV §2.2), and the route of (d) applies (c) on the labels of a gallery. In (c) the set α is itself finite and nonempty: a station on α is a ready reel on a finite nonempty set of labels Ω, a ready reel is a stock, and the port Ω → α of a stock is onto (PressureLawsAndTaggedPacketsPartIV §2.2). Cabins on arbitrary sets are needed only for the cabin on Ω_E of (d) and of 2.9. For d > 0 and e = (e_i) indexed by the wires with every e_i ≥ 0, guard(d, e) is the sum of the records of send(o) at the sites here(a, dab_(color(o), d)(f)), f a face of color(o) (Part IV §§4.14(a) and 4.16), and of the records of wire_i at core(−e_i).

**Statement.**

(a) guard(d, e) is good and commutes with pulling back the cabin along maps of label sets; Shield(d, x + guard(d, e)) holds if x holds every send(o) at core(0), and Back(e, x + guard(d, e)) holds for every x.

(b) For a booth (Part II §1.1(a)) whose station gives each send(o) the type color(o) (Part II §1.2(a)), and a configuration x holding each send(o) at core(μ): shift_μ guard(d, e) is offered over x at price 0 (Part II §1.1(c)).

(c) *Station comparison.* Let F be a number field, H costs over (S, F) (PressureLawsAndTaggedPacketsPartII §1.3), v : F → ℂ_2 an embedding with Radar(H, v, C) (Part IV §4.16), a kit of H, Ψ a cabin on α, s a station on α (PressureLawsAndTaggedPacketsPartIV §2.2) giving each send(o) the type color(o), μ real and x a good configuration holding each send(o) at core(μ). Then price_s(x + shift_μ In) + credit(𝔅) − toll(𝔅) ≤ price_s(x + shift_μ Out), In and Out those of Ψ and the prices those of the reel of s at the flavour fin(2, v).

(d) *Relay.* Under Radar(H, v, C) for the costs H of E, let Ψ be a cabin on Ω_E with each send(o) typed on color(o) (Part II §2.6(b)), τ a trace and Bid_τ(v, shore + near, β). Then Bid_τ(v, shore + far, β − (credit(𝔅) − toll(𝔅))/Z), where shore = Σ_o exact(0, send(o)), near = Σ_j exact(beat/D, air_j), far = Σ_i exact(depth(i)/D, wire_i), widened at the mode (2, v).

Route (T2).
- (a) The definitions.
- (b) Each guard record is a move, along the types, of a read held at the vertical site μ: the forms dab(f) are ≤ 0 on dir(color(o)) (Part IV §4.14(a); this is where d > 0 is used) and −e_i·p_∗ ≤ 0 on dir(color(i)); a read offered at one form is offered, for a signal of type K, at every form that is smaller on dir(K), and finite sums of offers at price 0 are offers at price 0 (Part II §§1.1(c) and 1.2(a)).
- (c) For p₀ < credit(𝔅) − toll(𝔅) the radar gives d and e. Adding shift_μ guard(d, e) changes neither price: by (b) in the booth of s at the place (2, v) with the lab of the kit and no test, whose value at a good configuration is the price of the reel (Part II §1.1(a)), and by monotonicity of the price of the reel. Both prices are limits along the horizon of the bills of trials (PressureLawsAndTaggedPacketsPartIV §2.2); for clocks ≥ 0, which is eventual along the horizon, the trial configuration is valid and its cost equals, by the shift law of costs (PressureLawsAndTaggedPacketsPartII §1.3), the cost of a valid configuration plus the guard plus the pulled-back In or Out, to which the radar applies by (a); take limits, then let p₀ increase.
- (d) At each sound chart (Part I §1.2(a), (c)) and clock the bill is the chart price, at the origin of the clock, of the prolog plus the test (Part I §3.6(i)); a chart price is, over Z, the price of the reel of the gallery at the manifested configuration less its price at 0 (Part I §4.10(a)), reads at depth e′/D becoming records at core(e′ − D·u) for the start u; a typed signal has its type on the gallery of every large sound chart (Part II §2.6(b)); apply (c) with the kit of E, s the gallery, μ = −D·u, x the manifested prolog and shore, and the cabin Ψ pulled back along emb_c (Part I §1.2(a)), a cabin on the labels of the gallery: the manifested shore holds each of its port bits at core(μ), and the manifested far and near are shift_μ of its In and Out.

*Needs:* PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3; PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10; ActivationOfProjectedProducts 1.2; ActivationOfProjectedProducts 2.4; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProductsPartII 1.1; ActivationOfProjectedProductsPartII 1.2; ActivationOfProjectedProductsPartII 2.6; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartIV 3.13; ActivationOfProjectedProductsPartIV 4.14; ActivationOfProjectedProductsPartIV 4.16; ActivationOfProjectedProductsPartIV 1.1 (for the second Check only).

The clauses of the family it uses: ActivationOfProjectedProducts §§1.2(a), (c), 2.4, 3.6(i), 3.8 and 4.10(a); ActivationOfProjectedProductsPartII §§1.1(a), (c), 1.2(a), 2.6(b) and 4.14(a), and §4.14(d) in the second Check; ActivationOfProjectedProductsPartIV §§3.13, 4.14(a), (c) and 4.16, and §1.1(a) in the second Check.

Locators: OAI26lib AX/Relay/Guard.lean (Beacon.Cabin.guard, guard_comp, good_guard, shield_guard, back_guard, offer_guard), AX/Relay/Station.lean (Beacon.Cabin.fl, station_price), AX/Relay/Bid.lean (Beacon.mode, Beacon.Cabin.shore, near, far, Legal, relay); proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *The depth of a guard record.* For the face −p_∗ of a sector K and d > 0, −(−p_∗)(tip_K(d)) = d, so dab_(K,d)(−p_∗) = −(log 2/d)·p_∗, whose site is core(−log 2/d): the guard holds port bits below core(0), deeper as d → 0, and dab(−p_∗) = −log 2/d < 0 on every dir(x), as (b) needs.
- *No wires.* If A has no wires and 𝔅 is good, the fleet of 𝔅 has no slots, since every point of a slot window lies in the cone of the color of some wire (Part IV §3.13(a)) and a slot window is nonempty (its rate is positive and below its mass, Part IV §1.1(a)); and it has no entries, since a chunk with lanes and no columns is not wet (Part II §4.14(d)). Then the coast has no ports, In = Out = 0, toll(𝔅) = credit(𝔅) = 0, and (c) reads price_s(x) ≤ price_s(x).

### 2.9 The answer, the credit and the call

For 𝔅, C and a typed f: the *raw bit* of an entry j of the fleet of 𝔅 is raw(f, j) = Σ f_i·f_(i′) over the ordered pairs (i, i′) of wires with joins(j; i, i′) (the chord of joins(j) at f, Part IV §§1.2(a) and 4.14(c)), so that air_j = raw(f, j) − Σ_K echo_(j,K) for a cabin on Ω_E (2.8) with wire bits f; and deep(f) = Σ_i exact(depth(i)/D, f_i).

**Statement.**

(a) If 𝔅 is good, f is typed and point(j) = gz(z), then proj_(s_Z(z))(raw(f, j)) agrees with prod(f)(z) (Part II §2.8).

(b) *Answer.* If 𝔅 is good, f is typed, Radar(H, v, C′) holds for every coast C′ of 𝔅 and Bid_τ(v, exact(0, wire f) + exact(beat/D, prod f), β), then Bid_τ(v, deep(f), β − (credit(𝔅) − toll(𝔅))/Z).

(c) *Credit.* If 𝔅 is good, Radar(H, v, C′) holds for every coast C′ of 𝔅 and Γ is a crowd of A in E, then credit(𝔅)/Z ≤ (beat/D)·activation(Γ).

(d) *Call.* Under WAPI (PressureLawsAndTaggedPackets §2.1), for every studio E, every embedding v of its field into ℂ_2 and every arena 𝒜 of its costs at v (PressureLawsAndTaggedPacketsPartIII §1.2(b)) that is a bank (Part IV §1.1(d)): Call(E).

(e) For every studio E whose costs have, at some embedding of its field into ℂ_2, an arena that is a bank: Call(E).

Route.
- (a) (T1) Projection is additive; by the edge clause of the beacon and the validity of the grouping the ordered pairs joined at j are the (x, y) with edge(x, y, z), for the z with gz(z) = point(j).
- (b) (T2) For each entry j, 2.7 for the origin sector of raw(f, j) against the s_Z(z) gives an apart cover; raw(f, j) agrees with the sum of its projections on the pieces (Part II §3.13(c)); the pieces inside some s_Z(z) with gz(z) = point(j) are projections of prod(f)(z) by (a), held where prod(f) is; the others form the sets sea(j) of a coast, their cone interiors missing {CoverZ(point j, ·)}; the cabin (f, (proj_K raw(f, j))_(j, K ∈ sea(j))) has its port bits typed, its shore and near are free given exact(0, wire f) and exact(beat/D, prod f) (Part II §2.9), and 2.8(d) with a read-down gives the bid.
- (c) (T1 given (b), 2.6 and Part I) With ρ = beat/D, 2.6(d) and the bound of the value of a foot at a finite place by its cold value (Part I §4.10(b)) give Bid_start(v, exact(0, sym Γ) + exact(ρ, prod(crew Γ)), ρ·activation(Γ)); (b) gives the bid ρ·activation(Γ) − (credit(𝔅) − toll(𝔅))/Z for deep(crew Γ); its value at v in the start trace is Σ_i (depth(i)/D)·mass(color(i))·log 2·(D/Z) = toll(𝔅)/Z (Part I §5.13(d)), and the value of a valid test is at most every bid (Part I §3.8(a)); so toll(𝔅)/Z ≤ ρ·activation(Γ) − (credit(𝔅) − toll(𝔅))/Z.
- (d) (T1 given Part IV §§3.13(b) and 4.17) For Light(A, c), Part IV §3.13(b) gives a good beacon 𝔅 for (A, a) with beat·c ≤ credit(𝔅), and Part IV §4.17 the radar at every coast, 𝒜 being a bank; by (c), (beat/D)·c·(D/Z) ≤ credit(𝔅)/Z ≤ (beat/D)·activation(Γ); divide by beat/D > 0.
- (e) (T1) WAPI holds (PressureLawsAndTaggedPacketsPartIII §4.9(d)); then (d).

WAPI is a deep term of (d), an instance argument used through Part IV §4.17; (e) discharges it.

*Needs:* §§2.6, 2.7 and 2.8; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9; PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.10; ActivationOfProjectedProducts 5.13; ActivationOfProjectedProductsPartII 2.6; ActivationOfProjectedProductsPartII 2.8; ActivationOfProjectedProductsPartII 2.9; ActivationOfProjectedProductsPartII 3.12; ActivationOfProjectedProductsPartII 3.13; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartIV 1.1; ActivationOfProjectedProductsPartIV 1.2; ActivationOfProjectedProductsPartIV 3.9; ActivationOfProjectedProductsPartIV 3.13; ActivationOfProjectedProductsPartIV 4.14; ActivationOfProjectedProductsPartIV 4.16; ActivationOfProjectedProductsPartIV 4.17.

The clauses of the family it uses: ActivationOfProjectedProducts §§3.6, 3.8(a), 4.9, 4.10(b) and 5.13(d); ActivationOfProjectedProductsPartII §§2.6(b), 2.8, 2.9, 3.12(d), 3.13(c) and 4.14(c); ActivationOfProjectedProductsPartIV §§1.1(d), 1.2(a), 3.9(e), 3.13(b), 4.14(c), 4.16 and 4.17.

Locators: OAI26lib AX/Relay/Ping.lean (Ping.call, Typed.color, held, agrees), AX/Relay/Return.lean (Ping.back, answer), AX/Relay/Crowd.lean (Ping.credit), AX/Relay/Call.lean (call); (a)–(d) proved in the collection's Lean development; (e) is their composition with PressureLawsAndTaggedPacketsPartIII §4.9(d), written here.

*Status:* (a) T1; (b) T2; (c) T1 given (b), 2.6 and Part I; (d) T1 given Part IV §§3.13(b) and 4.17; (e) T1 given (d) and PressureLawsAndTaggedPacketsPartIII §4.9(d).

**Checks.**

- *Ordered pairs.* For a problem with one edge (x, y, z) and the identity grouping, only the ordered pair (x-wire, y-wire) joins at the entry pointing at z, so raw(f, j) = f_x·f_y and (a) gives prod(f)(z) up to agreement; summing both orders would give 2·f_x·f_y = 0 in ℤ/2.
- *The arithmetic of (c) and (d).* toll/Z ≤ ρ·activation − (credit − toll)/Z is credit/Z ≤ ρ·activation, with ρ = beat/D and beat = (log 2)/8 ≈ 0.086643; with beat·c ≤ credit it gives c·D/Z ≤ activation, the inequality of Call.

### Examples

The problem without wires, for which Call holds in every studio; the mesh {[−1, −1/2], [−1/2, 0], [0, 1]} of [−1, 1] against [0, 2] and [−3, −1/2]; the guard record of −p_∗ at core(−log 2/d); the raw bit f_x·f_y of a single edge.

### Dependencies

2.6 needs PressureLawsAndTaggedPacketsPartIV §§5.10 and 5.11, ActivationOfProjectedProducts 1.1, ActivationOfProjectedProducts 1.2, ActivationOfProjectedProducts 3.6, ActivationOfProjectedProducts 3.7, ActivationOfProjectedProducts 3.8, ActivationOfProjectedProducts 4.9, ActivationOfProjectedProducts 4.11, ActivationOfProjectedProducts 5.12, ActivationOfProjectedProducts 5.13, ActivationOfProjectedProductsPartII 1.18, ActivationOfProjectedProductsPartII 2.6, ActivationOfProjectedProductsPartII 3.12, ActivationOfProjectedProductsPartII 4.14, ActivationOfProjectedProductsPartIV 3.9 and ActivationOfProjectedProductsPartIV 3.13. 2.7 needs PressureLawsAndTaggedPacketsPartIV §5.10, ActivationOfProjectedProductsPartII 3.11 and ActivationOfProjectedProductsPartII 3.13. 2.8 needs PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3, PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10, ActivationOfProjectedProducts 1.2, ActivationOfProjectedProducts 2.4, ActivationOfProjectedProducts 3.6, ActivationOfProjectedProducts 3.8, ActivationOfProjectedProducts 4.10, ActivationOfProjectedProductsPartII 1.1, ActivationOfProjectedProductsPartII 1.2, ActivationOfProjectedProductsPartII 2.6, ActivationOfProjectedProductsPartII 4.14, ActivationOfProjectedProductsPartIV 3.13, ActivationOfProjectedProductsPartIV 4.14 and ActivationOfProjectedProductsPartIV 4.16, and its second Check ActivationOfProjectedProductsPartIV 1.1. 2.9 needs 2.6, 2.7, 2.8, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartII §1.3, PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9, PressureLawsAndTaggedPacketsPartIV §5.10, ActivationOfProjectedProducts 3.6, ActivationOfProjectedProducts 3.8, ActivationOfProjectedProducts 4.9, ActivationOfProjectedProducts 4.10, ActivationOfProjectedProducts 5.13, ActivationOfProjectedProductsPartII 2.6, ActivationOfProjectedProductsPartII 2.8, ActivationOfProjectedProductsPartII 2.9, ActivationOfProjectedProductsPartII 3.12, ActivationOfProjectedProductsPartII 3.13, ActivationOfProjectedProductsPartII 4.14, ActivationOfProjectedProductsPartIV 1.1, ActivationOfProjectedProductsPartIV 1.2, ActivationOfProjectedProductsPartIV 3.9, ActivationOfProjectedProductsPartIV 3.13, ActivationOfProjectedProductsPartIV 4.14, ActivationOfProjectedProductsPartIV 4.16 and ActivationOfProjectedProductsPartIV 4.17.

## Layer 3: the activation inequality

This layer splits residues modulo 2^k into binary digits, recovers products from differences, defines trays and proves the exchange that trades a crowd for the leakage of the given signals, staggers the digits of a pack, and proves the activation inequality from a call.

### 3.10 Digits of ℤ/2^k and of ℤ/N^k

For x ∈ Bits_k and j < k, digit_j(x) ∈ Dig is coordinate j of the inverse of Mathlib `finFunctionFinEquiv : (Fin k → Fin 2) ≃ Fin (2^k)`, f ↦ Σ_j f(j)·2^j, at the value of x. lift(b) = b·2^(k−1) for b ∈ Dig, read as 0 or 1; scale(j) = 2^(k−1−j); low(j, x) = Σ_(i<j) digit_i(x)·2^i·scale(j).

**Statement.**

(a) Σ_j digit_j(x)·2^j = x in Bits_k; the digits determine x.

(b) For k ≥ 1, lift : Dig → Bits_k is additive and injective, and lift(b·b′) = lift(b)·b′ for b, b′ ∈ Dig, b′ read in Bits_k as 0 or 1.

(c) For j < k: scale(j)·x = low(j, x) + lift(digit_j(x)).

(d) *Every base.* Let N ≥ 2 and k ≥ 1. For x ∈ ℤ/N^k and j < k let digit_j(x) ∈ ℤ/N be coordinate j of the inverse of `finFunctionFinEquiv : (Fin k → Fin N) ≃ Fin (N^k)` at the value of x, lift(b) = b·N^(k−1) for b ∈ ℤ/N, scale(j) = N^(k−1−j) and low(j, x) = Σ_(i<j) digit_i(x)·N^i·scale(j), residues modulo N read by their values. Then Σ_j digit_j(x)·N^j = x and the digits determine x; lift : ℤ/N → ℤ/N^k is additive and injective, and lift(b·b′) = lift(b)·b′; and scale(j)·x = low(j, x) + lift(digit_j(x)) for j < k. (a)–(c) are the case N = 2.

Route (T1).
- (a) Mathlib `finFunctionFinEquiv_apply`, cast to Bits_k (in base N for (d)).
- (b) 2·2^(k−1) = 2^k = 0 and 2^(k−1) ≠ 0 in Bits_k for k ≥ 1. In base N: the value of b + b′ is val(b) + val(b′) − N·[val(b) + val(b′) ≥ N], and N·N^(k−1) = 0; val(b)·N^(k−1) is divisible by N^k only if N divides val(b) < N, that is b = 0 (Mathlib `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt`); val(b·b′) ≡ val(b)·val(b′) modulo N, and N·N^(k−1) = 0.
- (c) Expand x by (a): N^i·N^(k−1−j) is N^(k−1) for i = j and 0 for i > j.

Known: BooleanCircuitsAndBitArithmetic §4.1 states the word equivalence, under which the numeral Σ_i b_i·2^i is a bijection from {0, 1}^k onto [0, 2^k); Mathlib's `finFunctionFinEquiv` is that bijection in every base, and (a) reads it in ℤ/N^k. Tau Ceti `TauCeti.zmodAddMulEquiv` is the two-digit mixed-radix case, residues modulo m·n as pairs (a′, b′) ↦ a′ + m·b′.

*Needs:* Mathlib `finFunctionFinEquiv`, `finFunctionFinEquiv_apply`, `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt`.

Locators: OAI26lib AX/Leak/Roll.lean (Roll.read, sum_read, ext, vanish, two_dies, cases, lift, inj, link, scale, low, peel); (a)–(c) proved in the collection's Lean development; (d) is written here.

*Status:* T1.

**Checks.**

- *Peeling.* In ℤ/8 with x = 5 (digits 1, 0, 1): scale(1)·5 = 10 = 2 = low(1, 5) + lift(digit_1(5)) = 2 + 0; scale(0)·5 = 20 = 4 = 0 + lift(1).
- *A wrong lift.* b ↦ b read in ℤ/8 without the shift is not additive: 1 + 1 = 0 in ℤ/2, while 1 + 1 = 2 ≠ 0 in ℤ/8; with the shift, 4 + 4 = 0.
- *Base three.* In ℤ/9 the residue 7 has digits (1, 2), 1 + 2·3 = 7; lift(2) + lift(2) = 6 + 6 = 3 = lift(1) = lift(2 + 2).
- *k = 0.* ℤ/N^0 is the zero ring, so lift : ℤ/N → ℤ/1 is not injective; this is why (b) and (d) ask k ≥ 1.

### 3.11 Recovering products from differences

Let E be a studio, A a problem, f and g typed families (2.6) and τ a trace of E.lex (Part I §3.6). rate(i) = mass(color(i))·log 2·(D/Z) is the rate of the post of the wire i.

**Statement.**

(a) If wire(f) is live at a test G (Part I §3.8), so is prod(f).

(b) Each f_i is cheap at rate(i) (Part II §4.16(a)), wire(f) is cheap at cap(E, A), and f − g is typed.

(c) If a > 0, A has range [a, 1 − a] and ρ ≤ 1, then for every real d, exact(d + ρ, prod g) may be appended to exact(d, wire f) + exact(d, wire g) + exact(d + ρ, prod f) + exact(d + 1/a, wire f − wire g) at fee 0 in τ.

Route (T1 given Part II §§2.8, 2.9, 3.12(d), 3.13(b), 4.16(a), (b)).
- (a) prod(f)(z) is a finite sum of projections of products of live signals (Part II §4.16(b); products by Part I §3.8(d)).
- (b) Typed signals with two values are cheap at mass·log 2·(D/Z) (Part II §4.16(a)); tuples add; differences of typed signals are typed (Part II §2.6(b)).
- (c) By Part II §2.9 it suffices that every realm holding the four reads holds prod(f) − prod(g) at d + ρ. Path by path, f_x·f_y − g_x·g_y = f_x·(f − g)_y + (f − g)_x·g_y, and projections are additive up to ≡ (Part II §3.12(d)). By the product rule (Part II §3.13(b)) the projection of f_x·(f − g)_y to s_Z(z) is held at every c₀ ≤ d·p_∗ + (d + 1/a)·q_∗ for p ∈ cone(s_X(x)), q ∈ cone(s_Y(y)), p + q ∈ cone(s_Z(z)) and p_∗ + q_∗ = 1; the range gives q_∗ ≥ a, so d·p_∗ + (d + 1/a)·q_∗ = d + q_∗/a ≥ d + 1 ≥ d + ρ. Likewise for (f − g)_x·g_y, with p_∗ = 1 − q_∗ ≥ a.

*Needs:* §2.6; PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProductsPartII 2.6; ActivationOfProjectedProductsPartII 2.8; ActivationOfProjectedProductsPartII 2.9; ActivationOfProjectedProductsPartII 3.12; ActivationOfProjectedProductsPartII 3.13; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartII 4.16.

The clauses of the family it uses: ActivationOfProjectedProducts §§3.6 and 3.8(d); ActivationOfProjectedProductsPartII §§2.6(b), 2.8, 2.9, 3.12(d), 3.13(b), 4.14(a) and 4.16(a), (b).

Locators: OAI26lib AX/Leak/Cross.lean (Ping.paths, Typed.live, Typed.sub, fee, Typed.cheap, Typed.pack, recover); proved in the collection's Lean development.

*Status:* T1 given ActivationOfProjectedProductsPartII §§2.8, 2.9, 3.12(d), 3.13(b) and 4.16(a), (b).

**Checks.**

- *The depth 1/a.* At the share q_∗ = a the cross term is held at d + a·(1/a) = d + 1; reading the difference at d + 1 instead of d + 1/a would give only d + a at that share, short of d + ρ for ρ > a.
- *ρ ≤ 1.* At q_∗ = a exactly the cross term reaches depth d + 1 and no more, so the clause fails to follow from the product rule for ρ > 1.

### 3.12 Trays and the exchange

Let τ be a trace, G a test, f a typed family, V = (V_z) signals indexed by the outputs, u : wires → ℝ and w : Z → ℝ depths, and β real. charge(u) = Σ_i u_i·rate(i); Tray(f, V, u, w, β) is Bid_τ(cold, G@0 + Σ_i exact(u_i, f_i) + Σ_z exact(w_z, V_z), β + charge(u)); strike(d, ρ) = G@0 + exact(d, wire f) + exact(d + ρ, prod f).

**Statement.**

(a) *Serve.* If f is typed, wire(f) is live at G, G is a foot, every u_i ≥ 0 and every realm holding each f_i at u_i holds each V_z at w_z, then Tray(f, V, u, w, 0).

(b) *Toast.* If wire(f) and a signal F′ are live at G, G is a foot and every realm holding F′ at 1 holds each V_z at w_z, then Tray(f, V, 0, w, H_τ(G, F′)).

(c) *Replace.* Tray(f, V, u, w, β) and the realm rule "f_i at u_i for all i and V_z at w_z give W_z at w_z" give Tray(f, W, u, w, β).

(d) *Carry.* Tray(f, V, u₁, w₁, β), Tray(f, V, u₂, w₂, 0), u = u₁ + u₂ and w ≤ w₁ + w₂ give Tray(f, V, u, w, β).

(e) *Settle.* Tray(f, prod(f), d, d + ρ, β) with constant depths gives Bid_τ(cold, strike(d, ρ), β + d·cap(E, A)).

(f) *Exchange.* If f is typed, wire(f) is live at G, G is a foot, Bid_τ(cold, strike(d, ρ), β), a > 0, A has range [a, 1 − a], 0 ≤ ρ ≤ 1, d ≥ 0, and Γ is a crowd of A in E whose roots are disjoint from those of τ, then ρ·activation(Γ) ≤ β + (1/a)·cap(E, A) − (d + 1/a)·H_τ(G, wire f).

Route (T2).
- (a) G@0 has the bid 0 (G a foot, Part I §§3.7(c) and 3.8(a)); each f_i, free at depth 0 as wire(f) is live, climbs to u_i ≥ 0 for the fee u_i·rate(i) (3.11(b)); the V_z are then free by Part II §2.9.
- (b) G@0 + exact(1, F′) has the bid H_τ(G, F′) (Part I §4.11(a)); exact(0, wire f) is free; the V_z by Part II §2.9.
- (c) Part II §2.9, then a read-down.
- (d) Stitching the two bids (Part I §3.8(a)): G@0 is kept, the depths of the reads add, and charge(u) = charge(u₁) + charge(u₂).
- (e) Part II §2.9, a tuple being held where its components are; the charge of the constant depth d is d·cap(E, A).
- (f) In σ = τ + roots(Γ), with D′ = 1/a: (0) G@0 + exact(t′, wire f), for every real t′, and strike(d, ρ) are feet of τ (G a foot, wire(f) live, 3.11(a)), so p_τ(strike(d, ρ)) ≤ β; (1) strike(d, ρ) + exact(d, sym Γ) has the bid β + d·cap(E, A) (independent parts, Part I §4.9(d), and 2.6(c)); (2) wire(f) − sym(Γ) climbs from d to d + D′ for D′·cap(E, A) (3.11(b)); (3) 3.11(c) with g = crew(Γ) frees exact(d + ρ, prod(crew Γ)); (4) G@0 + exact(0, wire f) + exact(D′, sym Γ) has the bid D′·cap(E, A), and exact(D′, prod(crew Γ)) and the difference at 0 are free; (5) stitching (3) and (4), G@0 + exact(d + D′, wire f − sym Γ) + high(d + D′, ρ) has the bid β + d·cap + 2D′·cap; (6) reading down to G@0 + exact(d + D′, wire f) + high(d + D′, ρ), whose value in σ is (d + D′)·H_τ(G, wire f) + p_start(high(d + D′, ρ)) ≥ (d + D′)·H_τ(G, wire f) + (d + D′)·cap + ρ·activation(Γ) (2.6(d)), gives (f).

*Needs:* §§2.6 and 3.11; ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.9; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProductsPartII 2.8; ActivationOfProjectedProductsPartII 2.9; ActivationOfProjectedProductsPartII 4.14.

The clauses of the family it uses: ActivationOfProjectedProducts §§1.1, 3.6, 3.7(c), 3.8(a), 4.9(d) and 4.11(a); ActivationOfProjectedProductsPartII §§2.8, 2.9 and 4.14(a).

Locators: OAI26lib AX/Leak/Tray.lean (Ping.cost, Tray, Tray.serve, toast, replace, carry, settle), AX/Leak/Exchange.lean (Ping.strike, exchange); proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *The bookkeeping of (f).* Steps (1)–(6) give (d + D′)·H + (d + D′)·cap + ρ·activation ≤ β + d·cap + 2D′·cap, which is (f); at a = 1/2 (range [1/2, 1/2]), d = 0 and ρ = 1 it reads activation(Γ) ≤ β + 2·cap(E, A) − 2·H_τ(G, wire f).
- *A tray at no depth.* Serve with u = 0 gives a bid 0 + charge(0) = 0 for G@0 with the V_z: G@0 has value 0 at a foot.

### 3.13 Packs and the release

Let R and I be finite, k a natural number and Â = A^(R, I × Fin k) (1.1). A *pack* is (f, g) with f : Ω_E → (R → I → X → Bits_k) and g : Ω_E → (R → Y → Dig), each f(·)(r, i, x) typed on s_X(x) and each g(·)(r, y) typed on s_Y(y). Its *bits*: the wire (r, (i, j), x) of Â carries digit_j(f(r, i, x)), and the wire (r, y) carries g(r, y). time(j) = 2k − 2j for j < k.

**Statement.**

(a) The bits are typed; if (f, g) is live at G, so is wire(bits); if moreover G is a foot, H_τ(G, (f, g)) ≤ H_τ(G, wire(bits)).

(b) *Release.* If Ready(A, k, a, b, M, c) (Part II §4.15(b)), (f, g) is live at G and G is a foot, then Tray(bits, prod(bits), 2k, 2k + 1 − (b − a)·2k, H_τ(G, output(f, g))) with constant depths, output(f, g) being that of Part II §4.15(a).

Route (T2).
- (a) Digits are functions of f, and (f, g) is a function of the bits (3.10(a)); H decreases under functions (Part I §4.11(c)).
- (b) For the output (r, (i, j), z) of Â let raised be the output of A at (r, i, z) with f replaced by scale(j)·f; it agrees with scale(j) times the output (Part II §4.16(e), additivity). (1) Toast with F′ = output(f, g): raised read at 1, inputs at 0, value H_τ(G, output). (2) Serve with inputs at time(j) on the digit-j wires and at 0 on the multipliers: by 3.10(c), low(j, f) is held at time(j) + 2, the digits i < j sitting at time(i) ≥ time(j) + 2, and lift(digit_j f) at time(j); by the depth rule of Part II §4.16(e) under the range [a, b] (outputs held at c₀ whenever c₀ ≤ d′(1 − θ) + e′θ for θ ∈ [a, b]) raised is held at (1 − b)·time(j). (3) Carry (1) and (2), and replace by 3.10(c): the output with lift(digit_j f) is raised minus the output with low(j, f), which is held at 1 + (1 − b)·time(j), as (time(j) + 2)(1 − θ) ≥ (1 − b)·time(j) + 1 for θ ≤ b ≤ 1/2. (4) Serve with inputs at 2k − time(j) and multipliers at 2k holds that output at 2k − (1 − a)·time(j), as (2k − time(j))(1 − θ) + 2kθ ≥ 2k − (1 − a)·time(j) for θ ≥ a; carry gives inputs at 2k and outputs at 2k + 1 − (b − a)·time(j) ≥ 2k + 1 − (b − a)·2k; the output with lift(digit_j f) agrees with lift(prod(bits)(z)) (3.10(b)), and lift is injective.

*Needs:* §§1.1, 2.6, 3.10, 3.11 and 3.12; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProductsPartII 2.6; ActivationOfProjectedProductsPartII 2.8; ActivationOfProjectedProductsPartII 2.9; ActivationOfProjectedProductsPartII 3.12; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartII 4.15; ActivationOfProjectedProductsPartII 4.16.

The clauses of the family it uses: ActivationOfProjectedProducts §§3.7, 3.8 and 4.11(c); ActivationOfProjectedProductsPartII §§2.6(a), (b), 2.8, 2.9, 3.12(d), 4.14(a), 4.15(a), (b) and 4.16(e).

Locators: OAI26lib AX/Leak/Break.lean (Roll.Pack, Pack.bit, typed, all, live, height, tick, atX, view, raise, loft, raised, raised_agree, raised_peel, paths, loft_agree), AX/Leak/Stagger.lean (Roll.Pack.time, before, front, peak, crest, release); proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Stagger depths.* For k = 3, time = 6, 4, 2 for j = 0, 1, 2, and time(i) ≥ time(j) + 2 for i < j.
- *b ≤ 1/2 is used.* At θ = b = 1/2 and time(j) = 2, (time + 2)(1 − θ) = 2 = (1 − b)·time + 1; at b = 3/4 the left side is 1 and the right side 1.5, and step (3) fails.
- *The release depth.* For a = b the outputs are read at 2k + 1, a full unit above the inputs; at (b − a)·2k = 1 they are read at 2k, with no bump.

### 3.14 The activation inequality

**Statement.**

(a) If Ready(A, k, a, b, M, c) and #I·k ≤ M, then Light(Â, #R·#I·k·c); and cap(E, Â) = xCap(E, A, R, I, k) + yCap(E, A, R) (Part II §4.15(a)).

(b) If Call(E), then for every pack (f, g), Ready(A, k, a, b, M, c) with #I·k ≤ M, trace τ and foot G of τ with (f, g) live at G: (1 − (b − a)·2k)·#R·#I·k·c·(D/Z) ≤ H_τ(G, output(f, g)) + (2k + 1/a)·(xCap + yCap − H_τ(G, (f, g))).

(c) Call(E) implies that E satisfies the activation inequality (Part II §4.15(c)).

(d) *Headline.* Under WAPI, for every studio E, every embedding v of its field into ℂ_2 and every arena 𝒜 of its costs at v that is a bank (Part IV §1.1(d)), E satisfies the activation inequality.

(e) For every studio E whose costs have, at some embedding of its field into ℂ_2, an arena that is a bank, E satisfies the activation inequality.

(f) For every scene S with modular prices (PressureLawsAndTaggedPacketsPartII §1.13(e), recalled in ArithmeticTensorProductFormulaPartX §2.5) and every number field F there are costs H over (S, F) such that every studio with field F, scene S and costs H, whatever its kit, chart and units D, Z > 0, satisfies the activation inequality.

Route.
- (a) (T1 given 1.1, 1.4 and 1.5) W = I × Fin k has #W = #I·k ≤ M; 1.1(b) or (c) gives scalar activation or activation of Â at 1 with claim #R·#I·k·c, of the kind Ready names, and 1.5(e) or 1.4 gives light. The wires (r, (i, j), x) have color s_X(x) and the wires (r, y) color s_Y(y), so cap(E, Â) splits into xCap and yCap.
- (b) (T1 given 2.6, 3.12, 3.13 and (a)) a ≤ b ≤ 1/2 makes the range [a, b] a range [a, 1 − a], which passes to Â (1.1(a)); ρ = 1 − (b − a)·2k lies in [0, 1]; take a crowd Γ of Â with roots disjoint from those of τ (2.6(a)); by (a) and Call(E), #R·#I·k·c·(D/Z) ≤ activation(Γ), which multiplied by ρ ≥ 0 stays true; 3.13(b) and 3.12(e) give Bid_τ(cold, strike(2k, ρ), H_τ(G, output) + 2k·cap(E, Â)); 3.12(f) gives ρ·activation(Γ) ≤ H_τ(G, output) + (2k + 1/a)·cap(E, Â) − (2k + 1/a)·H_τ(G, wire(bits)); conclude by 3.13(a), 2k + 1/a ≥ 0 and (a).
- (c) (T1) f and g with their types form a pack, and (f, g) is live at G when f and g are (Part I §3.8(d)); apply (b).
- (d) (T1 given 2.9(d) and (c)).
- (e) (T1 given 2.9(e) and (c)); equivalently (d) with PressureLawsAndTaggedPacketsPartIII §4.9(d).
- (f) (T1 given (e), Part IV §2.8(b) and Mathlib) Part IV §2.8(b) gives costs H over (S, F) with, at every prime p and every embedding F → ℂ_p, an arena that is a bank. F has an embedding into ℂ_2: ℂ_2 is algebraically closed of characteristic 0 (Mathlib `PadicComplex.isAlgClosed`, `PadicComplex.charZero`), and F is algebraic over ℚ (Mathlib `IsAlgClosed.lift`). Then (e).

What (d)–(f) do not say: F need not be Galois over ℚ; the costs are any costs carrying such an arena, those of Part IV §2.8(b) when the scene has modular prices; no statement is made at odd primes, the banks that Part IV §2.8(b) builds at odd primes playing no role here. The library has no declaration with statement (d), (e) or (f): it composes (c) with the call of 2.9(d) inside the term of a host, at an arbitrary embedding into ℂ_2 (AX/Hospitality.lean, hospitality). WAPI is a deep term of (d), through 2.9(d); that S has modular prices stays a hypothesis of (f), which no section of this roadmap discharges.

*Needs:* §§1.1, 1.4, 1.5, 2.6, 2.9, 3.12 and 3.13; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartII §§1.3 and 1.13; PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9; ArithmeticTensorProductFormulaPartX §2.5; ActivationOfProjectedProducts 1.1; ActivationOfProjectedProducts 3.6; ActivationOfProjectedProducts 3.7; ActivationOfProjectedProducts 3.8; ActivationOfProjectedProducts 4.11; ActivationOfProjectedProductsPartII 2.6; ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartII 4.15; ActivationOfProjectedProductsPartII 4.16; ActivationOfProjectedProductsPartIV 1.1; ActivationOfProjectedProductsPartIV 2.8; ActivationOfProjectedProductsPartIV 3.9; Mathlib `IsAlgClosed.lift`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`.

The clauses of the family it uses: ActivationOfProjectedProducts §§1.1, 3.6, 3.7, 3.8(d) and 4.11, its clause (c) in the second Check; ActivationOfProjectedProductsPartII §§2.6(a), 4.14(a), 4.15 and 4.16(a), (c); ActivationOfProjectedProductsPartIV §§1.1(d), 2.8(b) and 3.9(e).

Locators: OAI26lib AX/Leak/Spirit.lean (Roll.Pack.cap, glow, play, Call.spirit), AX/Relay/Call.lean (call), AX/Spirit.lean (Drum.output, Drum.xCap, Drum.yCap, Drum.Ready, Drum.val, Spirit), AX/Hospitality.lean (hospitality); (a)–(c) proved in the collection's Lean development; (d) is the composition of (c) with call; (e) and (f) are written here.

*Status:* (a) T1 given 1.1, 1.4 and 1.5; (b) T1 given 2.6, 3.12, 3.13 and (a); (c) T1; (d) T1 given 2.9(d) and (c); (e) T1 given (d) and PressureLawsAndTaggedPacketsPartIII §4.9(d); (f) T1 given (e), Part IV §2.8(b) and Mathlib.

**Checks.**

- *The constants.* At a = b = 1/4 and k = 2 the factor 1 − (b − a)·2k is 1 and the loss coefficient 2k + 1/a is 8.
- *The narrow limit.* At (b − a)·2k = 1 the left side of (b) is 0, and the right side is ≥ 0: H_τ(G, output) ≥ 0 and H_τ(G, (f, g)) ≤ xCap + yCap (Part II §4.16(a), (c), Part I §4.11(c)).
- *The cap of Â.* For ι empty, X = {x}, Y = {y}, R and I singletons and k = 3: cap(E, Â) = (3 + 1)·log 2·D/Z, with xCap = 3·log 2·D/Z and yCap = log 2·D/Z.
- *No Galois hypothesis.* F = ℚ(2^(1/3)) is not Galois over ℚ, and x³ − 2 has three distinct roots in ℂ_2, algebraically closed of characteristic 0, so F has three embeddings into ℂ_2 and (e) and (f) apply to it.

### 3.15 What the manuscript states

The manuscript OAI26TSF reaches the activation inequality through its own definitions. Its Definition 8.41 (p. 203) takes the activation to be the entropy of the outputs read at depth one over a generator at zero: here activation(Γ) (2.6) for fresh binary inputs, and H_τ(G, output(f, g)) in Part II §4.15(c). The differences, one line each:
1. Its Proposition 8.43 (p. 203) works at any prime p with shares in [a, b] ⊂ (0, 1): with Act the activation, Act∗ that of the standalone test of its Definition 8.42 (p. 203, kN copies) and L the leakage defined there, Act ≥ (1 − (b − a)(k − 1)/(1 − b))₊·(Act∗ − L/a)/N for every positive integer N, the whole difference divided by N. Here 3.14(b) works at p = 2 with b ≤ 1/2, the factor 1 − (b − a)·2k multiplies #R·#I·k times the claim of a certificate, nothing is divided, the loss (2k + 1/a)(xCap + yCap − H(f, g)) stands outside the factor, and f is typed and live rather than fresh.
2. Its digit depths (k − i)/(1 − b) (§8.6.1, pp. 205–206, the depths on p. 206): here time(j) = 2k − 2j (3.13).
3. Its last assertion, a bound on the leakage of original fresh inputs: no counterpart here.
4. The kN copies of its Definition 8.42, which share y, are here the repeats I × Fin k of Â, with #I = N; the shards R are added (1.1).
5. Its Definition 8.61 (p. 222), with the scalar bound hA(1 − A/M): here Light (Part IV §3.9(e)), whose facets may also be matrix-shaped, with the bins made in Part IV §§3.11 and 3.13; the scalar certificates of 1.5 are a simpler sufficient form, with rates from the masses of collars (1.16).
6. Its Assumption 8.62 (p. 222) is an assumption, checked in its §9.5 (pp. 262–264) by Proposition 8.43 at the prime two with Theorem 8.45 (p. 204); here Call is proved from a bank (2.9(d), (e)) and, with 3.14(b), gives the activation inequality (3.14(c)).
7. Its Theorem 14.1, stated in its §14.2 (pp. 387–388) and proved on pp. 388–391, bounds the cost of a pure task with explicit sizes, which its proof takes on pp. 389–390: radial bins separated by quadratic scores, windows shrunk by a factor, a subdivision of the input windows into about (1 + t)S⁴ parts matched with one of the output windows into about S⁴ parts through their product number of positions, gradients of columns and rows among about S⁷ values per axis, grouped and scored by the affine pieces of a separable convex piecewise affine function. 1.2–1.4 have the same matching, with V = ⌈P⌉, U = ⌈(1 + t)V⌉, H = UV, the trim r in place of the shrinking factor and tangent lines of the square at knots as scores; they take the sizes as hypotheses (the column and row clauses of a block), conclude light, and leave the radial bins to Part IV §§3.11 and 3.13.

*Needs:* §§1.1, 1.2, 1.3, 1.4, 1.5, 1.16, 2.6, 2.9, 3.13 and 3.14; ActivationOfProjectedProductsPartII 4.15; ActivationOfProjectedProductsPartIV 3.9; ActivationOfProjectedProductsPartIV 3.11; ActivationOfProjectedProductsPartIV 3.13.

The clauses of the family it compares with: ActivationOfProjectedProductsPartII §4.15(c); ActivationOfProjectedProductsPartIV §§3.9(e), 3.11 and 3.13.

Locators: OAI26TSF Definitions 8.41 and 8.42 and Proposition 8.43 (p. 203), Theorem 8.45 (p. 204), §8.6.1 (pp. 205–206, the depths on p. 206), Definition 8.61 and Assumption 8.62 (p. 222), §9.5 (pp. 262–264), §14.2 and the statement of Theorem 14.1 (pp. 387–388), its proof (pp. 388–391, the sizes on pp. 389–390).

*Status:* the manuscript states; the comparisons are written here.

### Examples

The digits (0, 1, 1) of 6 in ℤ/8 and the peeling of 5; the residue 7 of ℤ/9 in base three; the stagger depths 6, 4, 2 for k = 3; the constants 1 and 8 at a = b = 1/4, k = 2; the three embeddings of ℚ(2^(1/3)) into ℂ_2.

### Dependencies

3.10 needs Mathlib. 3.11 needs 2.6, PressureLawsAndTaggedPacketsPartIV §5.10, ActivationOfProjectedProducts 3.6, ActivationOfProjectedProducts 3.8, ActivationOfProjectedProductsPartII 2.6, ActivationOfProjectedProductsPartII 2.8, ActivationOfProjectedProductsPartII 2.9, ActivationOfProjectedProductsPartII 3.12, ActivationOfProjectedProductsPartII 3.13, ActivationOfProjectedProductsPartII 4.14 and ActivationOfProjectedProductsPartII 4.16. 3.12 needs 2.6, 3.11, ActivationOfProjectedProducts 1.1, ActivationOfProjectedProducts 3.6, ActivationOfProjectedProducts 3.7, ActivationOfProjectedProducts 3.8, ActivationOfProjectedProducts 4.9, ActivationOfProjectedProducts 4.11, ActivationOfProjectedProductsPartII 2.8, ActivationOfProjectedProductsPartII 2.9 and ActivationOfProjectedProductsPartII 4.14. 3.13 needs 1.1, 2.6, 3.10, 3.11, 3.12, ActivationOfProjectedProducts 3.7, ActivationOfProjectedProducts 3.8, ActivationOfProjectedProducts 4.11, ActivationOfProjectedProductsPartII 2.6, ActivationOfProjectedProductsPartII 2.8, ActivationOfProjectedProductsPartII 2.9, ActivationOfProjectedProductsPartII 3.12, ActivationOfProjectedProductsPartII 4.14, ActivationOfProjectedProductsPartII 4.15 and ActivationOfProjectedProductsPartII 4.16. 3.14 needs 1.1, 1.4, 1.5, 2.6, 2.9, 3.12, 3.13, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartII §§1.3 and 1.13, PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9, ArithmeticTensorProductFormulaPartX §2.5, ActivationOfProjectedProducts 1.1, ActivationOfProjectedProducts 3.6, ActivationOfProjectedProducts 3.7, ActivationOfProjectedProducts 3.8, ActivationOfProjectedProducts 4.11, ActivationOfProjectedProductsPartII 2.6, ActivationOfProjectedProductsPartII 4.14, ActivationOfProjectedProductsPartII 4.15, ActivationOfProjectedProductsPartII 4.16, ActivationOfProjectedProductsPartIV 1.1, ActivationOfProjectedProductsPartIV 2.8 and ActivationOfProjectedProductsPartIV 3.9. 3.15 needs 1.1–1.5, 1.16, 2.6, 2.9, 3.13, 3.14, ActivationOfProjectedProductsPartII 4.15, ActivationOfProjectedProductsPartIV 3.9, ActivationOfProjectedProductsPartIV 3.11 and ActivationOfProjectedProductsPartIV 3.13.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the roadmaps below refers to the section with minor id n (Conventions).
- *SimultaneousArithmeticRealization* (its section on hosts and hospitality, §16 in its family's numbering) uses 3.14 on its *Needs:* line: its route composes 3.14(d), and 3.14(e), (f) are the unconditional forms, the latter composing the banks from scenes of ActivationOfProjectedProductsPartIV with 3.14(e); its Parts III and V name 3.14(d) in prose, their hosts taking the activation inequality as a hypothesis.
- *The family:* ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIII and ActivationOfProjectedProductsPartIV name 1.4, 1.5(e), 2.9(d), 3.14(c) and 3.14(d) in prose, as the end of the chain by which the activation inequality of ActivationOfProjectedProductsPartII §4.15(c) is proved: the engines of nominal inner data are hydro engines (ActivationOfProjectedProductsPartIII), scenes with modular prices give costs with bank arenas at every finite place and light gives a good beacon (ActivationOfProjectedProductsPartIV), certificates give light (1.4, 1.5), a bank at an embedding into ℂ_2 gives the radar and the radar a call (2.9), and a call the inequality (3.14).
- ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness state the three end results of the Summary. The source collection's formal assemblies reach those results and carry the activation inequality as a field of the hosts that SimultaneousArithmeticRealization builds; 3.14 serves the three results through those assemblies, and the three roadmaps do not cite this roadmap.
- Roadmaps that split residues modulo a power into digits may cite 3.10(d); roadmaps that need the Λ-mass of a cone between two levels may cite 1.16.

## Scope and ownership

This roadmap owns:
- the repetition of problems, groupings and blocks over shards and repeats, and of both kinds of certificate (1.1); grids for a block and their existence (1.2); grid labels, panes, scores and the facets of a grid with their goodness and fuel (1.3); light from a matrix certificate (1.4); cuffs, collar spots, scalar certificates that work, their prisms and light (1.5); the Λ-mass of a sector's cone between two levels (1.16);
- cap(E, A), posts, crowds, crew, prod, activation and Call (2.6); the meshing of a sector (2.7); cabins on every set of labels, the guard, the station comparison and the relay (2.8); raw bits, the answer, the credit and the call from a bank, with and without WAPI as a hypothesis (2.9);
- digits, lift, scale and low in ℤ/2^k and in ℤ/N^k (3.10); the recovery of products from differences, rates of wires (3.11); trays, serve, toast, replace, carry, settle and the exchange (3.12); packs, their bits, staggered depths and the release (3.13); the activation inequality from a call, under WAPI, without it, and from modular prices (3.14); the comparison with the manuscript (3.15).

2.7 is stated here: ActivationOfProjectedProductsPartII §3.13(a) performs the same slicing recursion inside the route of its refinement principle for typed signals and states no geometric meshing lemma. 1.16 is a fact about sectors and Λ that belongs in PressureLawsAndTaggedPacketsPartIV Layer 5, beside its §5.10(c), and is stated here; PressureLawsAndTaggedPackets §1.2 states its case of a whole slab, and ActivationOfProjectedProductsPartIV §4.14(b) the first moment of the same set.

It cites and does not restate:
- environments, roots and Ω, charts, sound charts, support and rates, stitching, chart prices, traces and bills, test values and feet, bids, appending at a fee and liveness, start traces and independent parts, chart prices as prices of manifested configurations and the value of a foot at a finite place, the entropy at a foot, batches and fresh batches, rosters (ActivationOfProjectedProducts §§1.1, 1.2, 2.3, 2.4, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.12 and 5.13);
- booths and offers, types on a station, the type, slope and height of fresh sector stations for all costs, studios, galleries and typed signals, realms and agreement, free deductions, splits, the angular projection, facing, products and apart families, problems, groupings, specifications, blocks, both kinds of certificate, chunks, knots and tangents, outputs, xCap, yCap, Ready and the activation inequality, cheap signals, open stations and the depth rule of outputs (ActivationOfProjectedProductsPartII §§1.1, 1.2, 1.18, 2.6, 2.8, 2.9, 3.11, 3.12, 3.13, 4.14, 4.15 and 4.16);
- the bank class, chords, banks from scenes, tints, spots, facets, prisms and light, momentum cells and box spots, bins, beacons and the shine theorem, halos, dab forms and coasts, cabins, Shield, Back, the toll, Radar, and the radar theorem (ActivationOfProjectedProductsPartIV §§1.1, 1.2, 2.8, 3.9, 3.10, 3.11, 3.13, 4.14, 4.16 and 4.17);
- scenes and Λ (PressureLawsAndTaggedPackets §§1.1 and 1.2) and WAPI, the world rules together with the tag rule (its §2.1); configurations, costs and their shift law, and modular prices of a scene (PressureLawsAndTaggedPacketsPartII §§1.2, 1.3 and 1.13); arenas and the theorem that WAPI holds (PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9); reels, stations, prices at a flavour, labs and kits (PressureLawsAndTaggedPacketsPartIV §2.2), sectors, cones, mass, the angular measure, the polar form of Λ and charts of a scene (its §5.10), and fresh sector stations (its §5.11); scenes with modular prices as recalled in ArithmeticTensorProductFormulaPartX §2.5.

Already in the library: the base-N numeral equivalence (Mathlib `finFunctionFinEquiv`), the two-digit mixed-radix equivalence of residues (Tau Ceti `TauCeti.zmodAddMulEquiv`), that ℂ_2 is algebraically closed and of characteristic 0 (Mathlib `PadicComplex.isAlgClosed`, `PadicComplex.charZero`) and embeddings of algebraic extensions into algebraically closed fields (Mathlib `IsAlgClosed.lift`).

Boundaries:
- *Only the prime 2.* The radar is at embeddings into ℂ_2 only, and so are 2.9 and 3.14; the banks that ActivationOfProjectedProductsPartIV builds at the other primes play no role here, and the manuscript's form at any prime is a comparison (3.15), not a target.
- *The predicate is ActivationOfProjectedProductsPartII's.* 3.14 proves the activation inequality of its §4.15(c) and does not restate it.
- *The radar is ActivationOfProjectedProductsPartIV's.* 2.8 uses Radar as its §4.16 defines it, and 2.9 applies its §4.17.
- *Hosts are SimultaneousArithmeticRealization's.* The construction of a host (estate, tripods, the chart of the star scene) is not treated here; 3.14(f) supplies the activation inequality that a host carries.

## Exact supplier contracts

### From Mathlib

- `finFunctionFinEquiv : (Fin n → Fin m) ≃ Fin (m ^ n)`, f ↦ Σ_i f(i)·m^i, and `finFunctionFinEquiv_apply` (3.10); `ZMod.natCast_eq_zero_iff` ((a : ZMod b) = 0 ↔ b ∣ a), `ZMod.val_lt` (3.10).
- `finProdFinEquiv : Fin m × Fin n ≃ Fin (m * n)`, (a, b) ↦ b + n·a (1.3).
- `Nat.ceil`, `Nat.ceil_lt_add_one`, `Nat.floor`, `Nat.lt_floor_add_one`, `one_add_mul_le_pow` (1 + n·a ≤ (1 + a)^n for a ≥ −2), `Function.Embedding.nonempty_of_card_le` (1.2).
- `IsCompact.eventually_forall_of_forall_eventually` (1.5(c)).
- `PadicComplex` (ℂ_[p]) with `PadicComplex.isAlgClosed` and `PadicComplex.charZero`, and `IsAlgClosed.lift`, an algebra map from an algebraic extension of a domain into an algebraically closed extension (3.14(f)).

### From Tau Ceti

- `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply`: residues modulo m·n as pairs (a′, b′) ↦ a′ + m·b′ with inverse x ↦ (val x mod m, val x div m); compared in 3.10.

### From TauCetiRoadmap.ActivationOfProjectedProducts

- §1.1: environments, roots and the symbol space Ω (a)–(c); §1.2: charts, sound charts, support and the rate e·D/Z of a station (a), (c), (ii).
- §2.3(d): stitching; §2.4: chart prices.
- §3.6: traces and bills (b), (i); §3.7: test values and feet, with (c); §3.8: bids, appending at a fee, liveness and stitching of bids, with (a), (d), (e).
- §4.9: start traces and independent parts (b)–(d); §4.10: chart prices as prices of manifested configurations (a) and the value of a foot at a finite place at most its cold value (b); §4.11: p_τ(X@0 + exact(d, f)) = d·H_τ(X, f) for d ≥ 0 (a), and H decreasing under functions and subadditive (c).
- §5.12: batches (c) and fresh batches off every finite set of roots (d); §5.13(d): start values of rosters.

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

- §1.1: booths (a) and offers (c); §1.2(a): types on a station and moves of offers along types; §1.18: on the fresh sector station with alphabet A for all costs, the identity has type K, the slope is mass(K)·log #A and the height is 0.
- §2.6: studios (a) and typed signals with their closure, including the signals of a seat of a station (b); §2.8: realms and agreement; §2.9: what every realm deduces may be appended at fee 0.
- §3.11(a): the trichotomy of splits; §3.12: colorful signals and the angular projection, (b) and (d); §3.13: facing (a), products (b) and apart families with the resolution of a typed signal over an apart cover (c).
- §4.14: problems and ranges (a), scalar certificates (b), groupings, specifications, blocks and matrix certificates (c), chunks and Wet (d), knots and tangents (e); §4.15: outputs, xCap and yCap (a), Ready (b) and the activation inequality (c); §4.16: cheap signals (a), outputs of typed signals (b), open stations and input and multiplier pads (c), and the depth rule of outputs under a range (e).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartIV

- §1.1(d): the bank class; §1.2(a): chords.
- §2.8(b): for a scene with modular prices and a number field, costs with a bank arena at every prime and every embedding into ℂ_p.
- §3.9: tints (a), spots (b), facets (c), prisms (d) and Light (e); §3.10: momentum cells (a) and box spots offering (1 − q)·dens(ϱ)·Π w_k (b); §3.11: bins; §3.13: beacons, credit (a) and the shine theorem (b), beat = (log 2)/8.
- §4.14: dab forms (a) and coasts with sea, joins and depth (c); §4.16: cabins on finite nonempty sets, whose formulas 2.8 applies on every set, ports, Shield, Back, In, Out, toll and Radar(H, v, C), which quantifies over cabins on finite nonempty sets; §4.17: under WAPI, a bank arena at v : F → ℂ_2 and a good beacon give Radar(H, v, C) at every coast.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes; §1.2: Λ and the mass of slabs (Conventions, 1.16); §2.1: the world rules, the tag rule and their conjunction WAPI (2.9(d), 3.14(d)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.2: configurations, goodness, holding, records, shifts and pull-backs; §1.3: costs over (S, F) with their flavours and the shift law (2.8); §1.13(e): scenes with modular prices (3.14(f)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §1.2(b): arenas for costs at an embedding v : F → ℂ_p (2.9, 3.14); §4.9(d): WAPI holds (2.9(e), 3.14(e)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §2.2: clocks and the horizon, reels, prices at a flavour as limits of bills of trials, stations, labs and kits (2.8).
- §5.10: Mom, slopes, dir, sectors with their faces and cones (a), the angular measure with 0 < mass(K) ≤ 1 and null boundaries of convex sets (b), Λ with density c_d/|p|^(n+1) and its polar form ∫ f dΛ = ∫_0^∞ ∫ r^(−2)·f(r·dir(x)) d(angular)(x) dr for f ≥ 0 measurable vanishing on {p_∗ ≤ 0} (c), and charts of a scene (f) (Layer 1, 2.7, 2.8).
- §5.11: the fresh sector station of a sector with alphabet α (2.6).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartX

- §2.5: scenes with modular prices, recalled from PressureLawsAndTaggedPacketsPartII §1.13(e) (3.14(f)).

### Compared only

- BooleanCircuitsAndBitArithmetic §4.1, the word equivalence (3.10).
- ConvexAnalysisAndDuality Layer 1, at whose end ActivationOfProjectedProductsPartII plans a section on cuts of a convex body by hyperplanes; ScatteringDiagrams §1.1; TuttePolynomialAndArrangements §3.1 (2.7).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Definitions 8.41 and 8.42 and Proposition 8.43 (p. 203), Theorem 8.45 (p. 204), §8.6.1 (pp. 205–206, the depths on p. 206), Definition 8.61 and Assumption 8.62 (p. 222), §9.5 (pp. 262–264), §14.2 and the statement of Theorem 14.1 (pp. 387–388), its proof (pp. 388–391, the sizes on pp. 389–390).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under EllipticRank/Apex.
