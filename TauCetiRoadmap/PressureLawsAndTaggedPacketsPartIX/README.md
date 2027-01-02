# Roadmap: pressure laws and tagged packets, part IX: corrections of a sign, the token lemma, vocabularies and the lane of the perturbation gate

**Summary.** The end goals this roadmap serves are three statements, each made given named inputs: the zeros of the completed L-function of an elliptic curve over ℚ lie on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of the curve is the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). They are reached through the packet estimates of PressureLawsAndTaggedPackets, whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX proves; this ninth part supplies the last block of that proof at the prime 2: the correction of a sign, the token lemma, finite vocabularies and one lane of the perturbation gate.

Everything is stated for a game over a field K, with signals Ω → K read at watches and tasks Get(g, ·) done at cost e^(−g). A correction divides by −2, so its widths are taken in the focus mode at one embedding σ, with values in O_K[1/2]. The headline theorems:

- *Correction of a sign.* If K has characteristic 0, the game is live, Fuel(focus σ, C) holds, ρ ≥ 32, v is a sign and two families of children are allowed against v with budgets c_false, c_true, then Get(ρ, ·) gives y_i with y_i − v of width c_i in focus(σ), alike to each other and to v on every hue on which the children are, and lying on every track on which the children are funded.
- *Payment.* If C ≥ 1, max(e^(10^6), 10^40·C) ≤ A ≤ t and n is an allocation of k ≥ 1 tokens to a real triple, some α_0, α_1, α_2, β ≥ 0 have cost(n_j) ≤ α_j − β whenever n_j > 0 and α_0 + α_1 + α_2 − β + 10^29·C·precision(t, k) ≤ cost(k), the cost being built on the width potential k − √k/2.
- *The token lemma.* In the setting of the first theorem, with max(e^(10^6), 10^40·C) ≤ A ≤ t, 1 ≤ m ≤ L ≤ 2m, a bit v and slot inputs x_i(u), u ∈ [1/A, A], with x_i(u) − v of width allowance(A, t, thin_i), Get(t, ·) gives outputs y_i with y_i − v of width tokError(m, A, t, thin_i), alike to each other and to v on every hue on which the inputs are, and carrying m tokens within e^(−5t)/m of z + log L in log frequency on every track on which v lies at order 0 and each x_i(u) carries one token within e^(−4t) of z + log u. For inputs from a finite pool, one finite set of output errors serves every live game.
- *The lane of the perturbation gate.* Over a number field, in a live game, with Scale(m, L, a), a prefix fuel at ϖ, 32 ≤ A ≤ g, a response table giving vocabularies at the addresses of precision at least A and a layout valid for them, Win(0.9·n_K·L·e^(−g), ·) gives two O_K-valued signals in the target cubes: the first carries m tokens on every track the readings supply, the two are alike on every hue on which the readings are alike to the goals, and on a hue on which the readings are alike to the centres the first is alike to a ϖ-weighted sum of pure outputs of the prefix codes plus 2^(kL) times the booster code.

PressureLawsAndTaggedPacketsPartV supplies games, modes and layouts; PressureLawsAndTaggedPacketsPartVI widths, fuel, the selector and cut words; PressureLawsAndTaggedPacketsPartVII pure outputs and prefix fuel; PressureLawsAndTaggedPacketsPartVIII triforms and the reference folio of a sign; PressureLawsAndTaggedPackets designs, Scale and Cube.

Below, Layer 1 corrects a sign against a folio; Layer 2 allocates tokens to shares, runs the induction over token counts and pays for it with the width potential; Layer 3 proves the token lemma and finite vocabularies; Layer 4 assembles one lane of the perturbation gate.

## Conventions

- **Numbering.** The other parts of this family cite section N of this part as §N, with its clause letters. It is the section k.N of Layer k: §§1–3 are 1.1–1.3, §§4–6 are 2.4–2.6, §§7–9 are 3.7–3.9 and §§10–11 are 4.10–4.11; §6(e), for instance, is 2.6(e). Every section keeps its clause letters (a), (b), ….
- **The other parts.** PressureLawsAndTaggedPackets is cited by its section ids: its Conventions (Arch K, n_K, bands), §2.9 (Scale(m, L, a): m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0; Cube(w) of y ∈ O_K: `abs(har_σ(y)) ≤ e^w/2` for every σ) and §2.10 (designs). PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII are numbered as this part is: the section that the family cites as §N of a part lies in its Layer k and has the id k.N, so that Part V's §§3, 4 and 8 are its 2.3, 2.4 and 4.8, Part VI's §§3, 6, 7, 11, 12 and 13 are its 1.3, 1.6, 2.7, 3.11, 3.12 and 3.13, Part VII's §§5, 8, 10 and 11 are its 2.5, 3.8, 3.10 and 4.11, and Part VIII's §§1, 3, 5, 6, 7 and 8 are its 1.1, 2.3, 2.5, 3.6, 3.7 and 3.8. The sections cited are these: PressureLawsAndTaggedPacketsPartV 2.3 (stages, ports, points, hues), 2.4 (watches, games, Win, Get, integer signals, live games, the rules of Win and Get) and 4.8 (modes, digits, layouts and the notions of its 4.8(c)); PressureLawsAndTaggedPacketsPartVI 1.3(d) (`e_o(1) = 0`), 1.6 (likeness and tracks), 2.7 (knives, the selector, Cuts), 3.11 (widths), 3.12 (fuel and the binary selector in a live game) and 3.13 (cut words); PressureLawsAndTaggedPacketsPartVII 2.5 (layers and pure outputs), 3.8 (the prefix relation) and 4.11 (integral signals, prefix fuel, the integral prefix code of its 4.11(c), which this part calls the integral transaction, and the multipliers tint); PressureLawsAndTaggedPacketsPartVIII 1.1 (triforms), 2.3 (resolutions), 2.5 (triangles and tiles), 3.6 (out pairs and output words), 3.7 (shares, children, patches, Replaces, Funded) and 3.8 (folios and the reference folio of a sign).
- **Fields and embeddings.** K is a field and Arch K the set of ring maps K → ℂ (the Conventions of PressureLawsAndTaggedPackets, read for any field). A field with a ring map to ℂ has characteristic 0, so the hypothesis "K has characteristic 0" of 1.3(b), 3.8 and 3.9(d) holds as soon as the embedding σ they name exists, and that of 3.9(e) as soon as Arch K is nonempty (with Arch K empty, 3.9(e) has no address and holds trivially). `n_K = [K : ℚ]` is Mathlib's `Module.finrank ℚ K`. O_K is the integral closure of ℤ in K (Mathlib `NumberField.RingOfIntegers`), and an O_K-valued signal is read as K-valued.
- **Games.** Watches w = (R, e), games, states, steps, scopes, Win(c, Π), Get(g, Π) = Win(e^(−g), Π), integer signals of size w and live games are those of PressureLawsAndTaggedPacketsPartV 2.4(a)–(b); the rules of Win and Get used below (pure tasks, weakening, chaining, pairs, batches of n tasks, families with summable costs) are its 2.4(c). Inside Get(g, Π), "at every watch" means at every watch of the final scope U. The signals of a game live on a type Ω in the universe of K; Vocabulary (3.9(c)) quantifies over exactly these games, and the product (3.9(a)) of a family of them indexed by a type in that universe is again one.
- **Stages.** On a stage R over K, points o have a rate r_o > 0 and a slice e_o (the slice s_i of the point o = (i, r_o) of PressureLawsAndTaggedPacketsPartV 2.3(e)); a hue h is a port that is All and an ideal. Like_h(x, y) means that x − y lies on h, and a track T is a family of ports T(k, r), k ∈ ℕ, r ∈ ℝ, each All and closed under K-scalars, with T(0, 0) everything and T(j, a)·T(k, b) ⊆ T(j + k, a + b); On(T, k, x) says `e_o x ∈ T(k, r_o)` at every point, and Window(T, k, z, ε, x) says the same at the points with `abs(log r_o − z) ≤ ε` (PressureLawsAndTaggedPacketsPartVI 1.6).
- **Modes and widths.** A mode is wide or focus(σ), σ ∈ Arch K, with admissible values O_K, respectively O_K[1/2], and active embeddings all of Arch K, respectively σ alone (PressureLawsAndTaggedPacketsPartV 4.8(b)). PressureLawsAndTaggedPacketsPartV states the modes of its 4.8(b), and the addresses, response tables, admissible noise and layouts of its 4.8(c), for a number field K; their definitions use nothing of a number field beyond Arch K, O_K and O_K[1/2], which make sense for every field, and they are read here for any field K, with O_K the integral closure of ℤ in K, as PressureLawsAndTaggedPacketsPartVI 3.11 reads the modes. The validity of a layout, with the clauses on Feed and the multipliers tint that it contains, is a hypothesis only in 4.11, where K is a number field. Width_z(a, x) (PressureLawsAndTaggedPacketsPartVI 3.11): x has finite range, its values are admissible in z and `abs(σ′(x(ω))) ≤ e^a` at every active σ′; "x has width a in z" says the same. An element c ∈ K is *z-bounded by a* if it is admissible in z and `abs(σ′c) ≤ e^a` at every active σ′: the condition on constants of PressureLawsAndTaggedPacketsPartVI 3.11(a). Fuel(z, C) is that of PressureLawsAndTaggedPacketsPartVI 3.12: C ≥ 1, and the mode digitizes at (10^6, D) for some D ≥ 1 with 10^6 + D ≤ C, so that in fact C ≥ 10^6 + 1. The routes below use only C ≥ 1, and a Check computed at a small value of C tests the arithmetic of a bound, not an instance of fuel.
- **Signs and bits.** A sign is a signal with values in {1, −1} (PressureLawsAndTaggedPacketsPartVIII 3.8(a)); a bit is a signal with values in {0, 1} (3.8). The signed form of a bit v is 1 − 2v, and back(y) = (−2)^(−1)(y − 1). Witness: the bits 0 and 1 have signed forms 1 and −1, and back(1) = 0, back(−1) = (−2)^(−1)·(−2) = 1.
- **Junk values.** As in Mathlib, x/0 = 0 and log 0 = 0. The quantities precision, radius and Center of 2.4 enter only at counts k ≥ 1, except in 3.7(b)–(c), where a child may have count 0 (then radius(t, 0) = 0) and a coordinate s_j of a share may be 0 (then log s_j = 0). The statements 2.6(b)–(c), 2.6(g) and 3.7(d) also meet counts 0, where shape(0) = 0 and bonus(0) is read with log 0 = 0; they hold there as stated (for instance cost(A, t, thin, 0) = −t − A·t²/10 ≤ −t = tokError(0, A, t, thin) under the flag thin, and both are 0 without it).
- **Letters.** ρ is the parameter of a resolution (a real ρ ≥ 32, PressureLawsAndTaggedPacketsPartVIII 2.3(a)); o is a point; t is the precision of the token lemma; π is a patch; s is a share; ω is an element of Ω; j indexes the coordinates of a triple in Layers 1–3 and the lanes of a layout in Layer 4; τ is a token of a layout; R is a stage and A_R its algebra, while A alone is the real parameter of the slots and the reserve, and ℛ is a response table (written R in PressureLawsAndTaggedPacketsPartV 4.8(c)); i ∈ {false, true} indexes the two branches of a correction or a token; N is the index of the triform and of the selector in "for all large N" (Mathlib's filter `Filter.atTop`), written n in PressureLawsAndTaggedPacketsPartVIII 1.1(a). A triple is X = (X_0, X_1, X_2) with total X_0 + X_1 + X_2.
- **Words with other meanings.** *Sound* is here the token predicate of 3.7(a), and is not the soundness of a tile (PressureLawsAndTaggedPacketsPartVIII 2.5(a)) or of a folio (PressureLawsAndTaggedPacketsPartVIII 3.8(a)); the three are kept apart by their arguments. *Allows* (1.2(a)) is a predicate and *allowance* (2.6(a)) a number; the budget c of Allows is a real and *cost* (2.6(a)) a function. *Center* (2.4(a)) is a predicate on log masses, and center_i a map of a design. The prefix codes p_j of a layout are not the prefix code of PressureLawsAndTaggedPacketsPartVII 3.10.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0; SH is its folder lean/OAI/NumberTheory/RankCircuits/Sharp and GT = SH/Gate. It is machine-written and unrefereed, consulted as text: a Locator line names the file and the declarations of a section there, in plain type, and every such declaration has a closed proof term there, so the statement is proved in the collection's Lean development. A clause that the library does not state, as 2.4(e) and 2.6(g), is named as such on its Status line. "Status: T1" says that the route written in the section is complete from Mathlib, the cited sections and earlier sections, every inequality it uses being written out. OAI26RHE, the manuscript, is cited by printed number.
- **Formal statements.** A Lean name in backticks that is not Mathlib's is a declaration of the companion file Suggested.lean, in the namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIX. That file states, against the pinned Mathlib, the payment theorem 2.6(e) and five results of Layer 2 that the token recursion rests on (2.4(b), the centre and window laws of 2.4(d), 2.5(a) and the square-root gap of 2.6(b)), each law of an allocation in the form of 2.4(e) or 2.6(g), for every triple, with the definitions of 2.4(a) and 2.6(a) that they need. The correction theorem 1.3(b), the sharing theorem 2.5(c), the token lemma 3.8, the theorems of 3.9 and the lane theorem 4.11(d) are statements about games, stages, modes, widths, triforms, folios, designs and layouts, the objects of PressureLawsAndTaggedPackets and of Parts V–VIII, which neither pinned library has; they are targets of this README alone.

## Layer 1: Corrections of a sign against a folio

This layer realises the triform of PressureLawsAndTaggedPacketsPartVIII in a live game, with explicit widths, and uses it to correct a sign: given children allowed against a sign v, it produces a signal that the reference folio of v evaluates on the children. Throughout 1.1 and 1.2, G is a live game over K, z is a mode, Fuel(z, C) holds (so C ≥ 1), and tri is the triform of PressureLawsAndTaggedPacketsPartVIII 1.1(a) at the corner knife (0.9, 0.01), read at a watch w = (R, e) as tri_w (PressureLawsAndTaggedPacketsPartVIII 1.1(f)): `tri_w(X) = tri_(N,o)(e X_0, e X_1, e X_2)` for a triple X of signals, N and the point o understood.

### 1.1 Realised triforms

Let g ≥ 32.

- **(a)** If x_0, x_1, x_2 are signals of widths a_0, a_1, a_2 in z, then Get(g, some signal d of width `a_0 + a_1 + a_2 + 2Cg` has, at every watch w, for all large N, `e_o(w.e d) = tri_(N,o)(w.e x_0, w.e x_1, w.e x_2)` at every point o).
- **(b)** If X and Y are triples of signals with X_j and Y_j of width a_j and X_j − Y_j of width a_j − β for j = 0, 1, 2, then Get(g, some d of width `a_0 + a_1 + a_2 − β + 4Cg` has, at every watch w, for all large N, `e_o(w.e d) = tri_w(X) − tri_w(Y)` at every point o).
- **(c)** If x has width a and u is a cut word of length 6 (PressureLawsAndTaggedPacketsPartVI 3.13), then Get(g, some y of width a + 10Cg, with y = 0 when x = 0, has Reads_w(u, x, y) at every watch w).

Route. (a) Run three binary selectors (PressureLawsAndTaggedPacketsPartVI 3.12(c)) at the corner knife and budget g + 2, which is allowed since 32 ≤ g + 2 and `e^(−g−2) ≤ e^(−34) ≤ 0.01`: on (x_0, x_1x_2), on (x_1, x_2x_0) and on (x_2, x_0x_1). Products add widths (PressureLawsAndTaggedPacketsPartVI 3.11(a)), so the outputs s_0, s_1, s_2 have width `S = a_0 + a_1 + a_2 + C(g + 2)` each. Two of the tasks combine into Get(g + 1) and that with the third into Get(g), by the rule for pairs (PressureLawsAndTaggedPacketsPartV 2.4(c); c + 1 is at most each budget). Put `d = x_0(x_1x_2) − (s_0 + (s_1 + s_2))`. Then s_1 + s_2 has width S + 1, s_0 + (s_1 + s_2) width S + 2, and x_0x_1x_2 width `a_0 + a_1 + a_2 ≤ S + 2`, so d has width `S + 3 = a_0 + a_1 + a_2 + Cg + 2C + 3`, which is at most `a_0 + a_1 + a_2 + 2Cg` because `C(g − 2) ≥ 30 ≥ 3`. For all large N the outputs read, at every point o, as the three select terms of the triform (the predicate Cuts of PressureLawsAndTaggedPacketsPartVI 2.7), so the equation is the definition of tri. (b) Apply (a) at budget g + 2 to the triples (X_0 − Y_0, X_1, X_2), (Y_0, X_1 − Y_1, X_2) and (Y_0, Y_1, X_2 − Y_2); each output has width `Σa − β + 2C(g + 2)`, and the three tasks combine into Get(g) as in (a). The sum of the outputs has width `Σa − β + 2Cg + 4C + 2 ≤ Σa − β + 4Cg` (as `2Cg − 4C − 2 = 2C(g − 2) − 2 ≥ 58`), and it realises tri(X) − tri(Y) by the difference formula of PressureLawsAndTaggedPacketsPartVIII 1.1(b). (c) If x = 0, take y = 0 at no cost. Otherwise reading a word (PressureLawsAndTaggedPacketsPartVI 3.13(b)) gives width `a + C(g + 6 + 1)·6 = a + 6Cg + 42C`, which is at most a + 10Cg as 42 ≤ 4g.

Status: T1. Locator: OAI26lib, GT/Correction.lean (Game.triform, Game.triform_diff, Game.read6).

*Needs:* PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartVI 2.7; PressureLawsAndTaggedPacketsPartVI 3.11; PressureLawsAndTaggedPacketsPartVI 3.12; PressureLawsAndTaggedPacketsPartVI 3.13; PressureLawsAndTaggedPacketsPartVIII 1.1.

**Checks.**

- *The constant of (c).* At g = 32 a word of length 6 is read at width `a + C(32 + 6 + 1)·6 = a + 234C` (PressureLawsAndTaggedPacketsPartVI 3.13(b)), within the bound a + 320C of (c) for every C; the bound a + 6Cg = a + 192C that the leading term alone suggests would fail there, so the constant 10 absorbs the term 42C.

### 1.2 Allowances and the correction of one patch

Let v : Ω → K be a signal and x children over the signals: a triple x(s) of signals for every share s (PressureLawsAndTaggedPacketsPartVIII 3.7(a)).

- **(a)** *Definition.* Allows(z, C, ρ, c, v, x) holds when x(s)_j = v whenever s_j ≤ e^(−ρ) (the predicate Spare(ρ, v, x) of PressureLawsAndTaggedPacketsPartVIII 3.7(a)), and for every share s there are α_0, α_1, α_2 ≥ 0 and β ≥ 0 such that x(s)_j − v has width α_j − β in z for each j and `α_0 + α_1 + α_2 − β + 10^29·C·ρ ≤ c`.
- **(b)** If, at a watch w, the cut word u reads y from v and d from x − v, then it reads y + d from x.
- **(c)** Let ρ be a resolution (a real ρ ≥ 32) and Allows(z, C, ρ, c, v, x). For every patch π of ρ (PressureLawsAndTaggedPacketsPartVIII 3.7(a)): Get(10^13·ρ, some d of width c − 10^12·ρ has the following at every watch w at which the tile of π is sound for v (PressureLawsAndTaggedPacketsPartVIII 2.5(a)): some triple Z has Replaces(π, w, x, Z) and, for all large N, `e_o(w.e d) = value_π(w, N, o, Z) − value_π(w, N, o, X_π)` at every point o, where X_π is the triple of signals of the tile of π).
- **(d)** If d has width a in focus(σ), so has (−2)^(−1)·d.
- **(e)** Let Fuel(focus σ, C) and Allows(focus σ, C, ρ, c, v, x) hold. For every folio f of the resolution ρ (PressureLawsAndTaggedPacketsPartVIII 3.8(a)): Get(2ρ, some y with y − v of width c in focus(σ) has Eval(f, w, x, y) at every watch w at which f is sound for v).

Route. (b) The action of a cut word and the slices are linear. (c) Allows at the share s of π gives α_j and β. Read x(s)_j − v through the j-th cut word cut_j of the tile (of length 6, PressureLawsAndTaggedPacketsPartVIII 2.5(a)) by 1.1(c) at budget 10^14·ρ (which is ≥ 32); the three reads together fit in Get(10^13·ρ + 1), since `3 ≤ e^(9·10^13·ρ − 1)` (the rule for batches, PressureLawsAndTaggedPacketsPartV 2.4(c)). Their outputs f_j have width `α_j − β + 10^15·Cρ`, and f_j = 0 when x(s)_j = v. Put Z = X_π + f and `B_j = α_j + 10^26·Cρ`. The signal X_π,j is integer of size 10^25·ρ, so it has width `10^25·ρ ≤ B_j − 1` (PressureLawsAndTaggedPacketsPartVI 3.11(a)); Z_j has width B_j (as `α_j − β + 10^15·Cρ ≤ B_j − 1`, β ≥ 0), and `Z_j − X_π,j = f_j` has width B_j − β. Then 1.1(b) at budget 10^14·ρ gives d₀ of width `ΣB − β + 4·10^14·Cρ` with `e_o(w.e d₀) = tri_w(Z) − tri_w(X_π)` for all large N. Reading d₀ through the output word of the out pair of π (of length 2, PressureLawsAndTaggedPacketsPartVIII 3.6(a)) at budget 10^14·ρ gives d of width

    ΣB − β + 4·10^14·Cρ + 2C(10^14·ρ + 3) = Σα − β + 3·10^26·Cρ + 6·10^14·Cρ + 6C
                                          ≤ c − 10^29·Cρ + 3·10^26·Cρ + 6·10^14·Cρ + 6C ≤ c − 10^12·ρ,

using C ≥ 1 and ρ ≥ 32. Each later step runs at budget `10^14·ρ ≥ 10^13·ρ + 2`, so the chain fits in Get(10^13·ρ) (PressureLawsAndTaggedPacketsPartV 2.4(c)). Where the tile is sound for v, cut_j reads X_π,j from v (PressureLawsAndTaggedPacketsPartVIII 2.5(c)), so by (b) it reads Z_j from x(s)_j; and if s_j ≤ e^(−ρ), then x(s)_j = v, f_j = 0 and Z_j = X_π,j. This is Replaces. The value equation holds because the output word is linear and is read on d₀. (d) (−2)^(−1) lies in O_K[1/2] and `abs(σ((−2)^(−1))) = 1/2 ≤ e^0`, so it is focus(σ)-bounded by 0, and a constant bounded by 0 times a signal of width a has width a (PressureLawsAndTaggedPacketsPartVI 3.11(a)). (e) Run (c) for every page of f, all in Get(2ρ): there are at most e^(10^12·ρ) pages (PressureLawsAndTaggedPacketsPartVIII 3.8(a)) and `e^(10^12·ρ) ≤ e^(10^13·ρ − 2ρ)`. Put `y = v + (−2)^(−1)·Σ_k d_k`; the sum has width c, being a sum of at most e^(10^12·ρ) signals of width c − 10^12·ρ, and (d) applies. Where f is sound for v, `e_o(w.e v) = (−2)^(−1)·Σ_k value_k(w, N, o, X_k)` for every N, so for large N (finitely many pages) `e_o(w.e y) = (−2)^(−1)·Σ_k value_k(w, N, o, Z_k)`, which is Eval.

Status: (a) a definition; (b)–(e) T1. Locator: OAI26lib, GT/Correction.lean (Allows, Watch.Reads.fix, Game.correct_one, Width.half, Game.correct_folio).

*Needs:* §1.1; PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; PressureLawsAndTaggedPacketsPartVI 3.11; PressureLawsAndTaggedPacketsPartVI 3.12; PressureLawsAndTaggedPacketsPartVI 3.13; PressureLawsAndTaggedPacketsPartVIII 2.3; PressureLawsAndTaggedPacketsPartVIII 2.5; PressureLawsAndTaggedPacketsPartVIII 3.6; PressureLawsAndTaggedPacketsPartVIII 3.7; PressureLawsAndTaggedPacketsPartVIII 3.8.

**Checks.**

- *Constant children and the saving β.* If every x(s)_j equals v, Allows(z, C, ρ, c, v, x) holds for every budget c: Spare holds, each difference is 0 and has every width, so α = 0 and any β ≥ max(0, 10^29·C·ρ − c) serve. A nonzero difference bounds the saving: if x(s)_j − v takes a value δ with `abs(σ′δ) = e^μ` at an active σ′, its width α_j − β is at least μ, so β ≤ α_j − μ. The saving is shared by the three coordinates, as 1.1(b) needs.
- *Spare cannot be paid for.* If x(s)_j ≠ v at a share s with s_j ≤ e^(−ρ) (for instance s = (1/2, 1/2, 0), j = 2), Allows fails whatever the budget c, since the payment clause does not touch the Spare clause.
- *The focus mode is needed in (d).* For K = ℚ in the wide mode the constant signal 1 on a nonempty Ω has width 0, but (−2)^(−1)·1 = −1/2 is not in ℤ = O_ℚ and has no width; in focus(σ) it has width 0.

### 1.3 The correction theorem

- **(a)** *Definition.* For children x_false, x_true, signals y_false, y_true, a watch w, a signal v and a real prec, Correct(prec, w, v, x, y) holds when:
  - (cross) for every hue h and i, i′ ∈ {false, true}, if Like_h(w.e x_i(s)_j, w.e x_i′(s)_j) for all shares s and all j, then Like_h(w.e y_i, w.e y_i′);
  - (base) for every hue h and i, if Like_h(w.e x_i(s)_j, w.e v) for all s and j, then Like_h(w.e y_i, w.e v);
  - (track) for every track T, every i, point o and k ∈ ℕ, Funded(prec, w, T, x_i, o, k) (PressureLawsAndTaggedPacketsPartVIII 3.7(a)) gives `e_o(w.e y_i) ∈ T(k, r_o)`.
- **(b)** *Theorem.* Let K have characteristic 0, G be live, Fuel(focus σ, C) hold, ρ ≥ 32, v be a sign and Allows(focus σ, C, ρ, c_i, v, x_i) hold for both i. Then Get(ρ, some y_false, y_true with y_i − v of width c_i in focus(σ) have Correct(ρ, w, v, x, y) at every watch w).

Route. The reference folio of a sign (PressureLawsAndTaggedPacketsPartVIII 3.8(c)) gives Get(ρ + 1, some folio f is sound for v at every watch). Then 1.2(e) for both i at budget 2ρ, paired into Get(2ρ − 1) (two tasks, 2 ≤ e), is chained after it, as ρ + 1 ≤ 2ρ − 1 (PressureLawsAndTaggedPacketsPartV 2.4(c)). At a watch of the final scope, f is sound for v, so Eval(f, w, x_i, y_i) holds for both i, and Eval(f, w, v, v) holds for the constant children v (PressureLawsAndTaggedPacketsPartVIII 3.8(b)). Cross and base are comparisons of two evaluations, and track is the track law of an evaluation (both in PressureLawsAndTaggedPacketsPartVIII 3.8(b)).

The manuscript states operations of two and three slots, with the identity 3ΣG(b, b) − 2ΣG(b, b, b) = b on a common bit, for its node polynomials (OAI26RHE, Lemma 3.122, p. 251). Here only the ternary operation occurs, on signs, with tri(v, v, v) = −2·e_o(v) (PressureLawsAndTaggedPacketsPartVIII 1.1(d)), so that the correction is v minus one half of the sum over the patches of the value of the replaced patch minus the value of the reference patch.

Status: (a) a definition; (b) T1. Locator: OAI26lib, GT/Correction.lean (Correct, Game.correct).

*Needs:* §1.2; PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; PressureLawsAndTaggedPacketsPartVI 1.6; PressureLawsAndTaggedPacketsPartVI 3.11; PressureLawsAndTaggedPacketsPartVI 3.12; PressureLawsAndTaggedPacketsPartVIII 3.7; PressureLawsAndTaggedPacketsPartVIII 3.8; PressureLawsAndTaggedPacketsPartVI 1.3 (for the Check only); PressureLawsAndTaggedPacketsPartVIII 1.1 (for the Check and the paragraph on the manuscript only).

**Checks.**

- *The factor (−2)^(−1).* On a positive x with x² = 1 the product term of the triform is e_o(x) and each of the three select terms is sel(x, x·x) = sel(x, 1) = e_o(x), so tri(x, x, x) = −2·e_o(x) (PressureLawsAndTaggedPacketsPartVIII 1.1(d)). The sum of the reference values of a sound folio of a sign v is therefore multiplied by (−2)^(−1) to return e_o(w.e v); a factor 1/2 would return −e_o(w.e v), which differs from it at every point where the slice is nonzero. A constant sign cannot tell the two apart, since `e_o(1) = 0` at every point (PressureLawsAndTaggedPacketsPartVI 1.3(d)).

### Examples

Reading a signal through a word of length 6 at g = 32, with the constant 234C against 320C; constant children allowed at every budget; the factor (−2)^(−1) on a positive square root of 1, which a constant sign cannot detect; the failure of (−2)^(−1) in the wide mode over ℚ.

### Dependencies

1.1 uses PressureLawsAndTaggedPacketsPartV 2.3 (points), PressureLawsAndTaggedPacketsPartV 2.4, PressureLawsAndTaggedPacketsPartVI 2.7, PressureLawsAndTaggedPacketsPartVI 3.11, PressureLawsAndTaggedPacketsPartVI 3.12, PressureLawsAndTaggedPacketsPartVI 3.13 and PressureLawsAndTaggedPacketsPartVIII 1.1. 1.2 uses 1.1, PressureLawsAndTaggedPacketsPartV 2.3 (points), PressureLawsAndTaggedPacketsPartV 2.4, PressureLawsAndTaggedPacketsPartV 4.8, PressureLawsAndTaggedPacketsPartVI 3.11, PressureLawsAndTaggedPacketsPartVI 3.12, PressureLawsAndTaggedPacketsPartVI 3.13, PressureLawsAndTaggedPacketsPartVIII 2.3, PressureLawsAndTaggedPacketsPartVIII 2.5, PressureLawsAndTaggedPacketsPartVIII 3.6, PressureLawsAndTaggedPacketsPartVIII 3.7 and PressureLawsAndTaggedPacketsPartVIII 3.8. 1.3 uses 1.2, PressureLawsAndTaggedPacketsPartV 2.3 (points and hues), PressureLawsAndTaggedPacketsPartV 2.4, PressureLawsAndTaggedPacketsPartV 4.8, PressureLawsAndTaggedPacketsPartVI 1.6, PressureLawsAndTaggedPacketsPartVI 3.11, PressureLawsAndTaggedPacketsPartVI 3.12, PressureLawsAndTaggedPacketsPartVIII 3.7 and PressureLawsAndTaggedPacketsPartVIII 3.8, and, for its Check and its paragraph on the manuscript only, PressureLawsAndTaggedPacketsPartVI 1.3 and PressureLawsAndTaggedPacketsPartVIII 1.1.

## Layer 2: Allocations, nets of centres and the width potential

Apart from the sharing theorem 2.5(c), this layer is plain arithmetic on reals and natural numbers. It splits a token count k among the three coordinates of a share, controls log masses and windows of log frequency along the split, runs a strong induction over token counts inside a game, and pays each node's overhead from a square-root gap of a width potential. A *share* is a vector s ∈ ℝ³ with 0 ≤ s_j ≤ 0.95 for each j and s_0 + s_1 + s_2 = 1: an interior vector of PressureLawsAndTaggedPacketsPartVIII 1.1(a), as in its 3.7(a).

### 2.4 Allocations, precisions and centres

- **(a)** *Definitions.* An *allocation* of k ∈ ℕ to a share s is a triple n ∈ ℕ³ with n_0 + n_1 + n_2 = k and, for each j, `n_j ≤ 0.99k`, `abs(n_j − s_j·k) ≤ 4` and `n_j ≤ 50·s_j·k`. The same total and the same three clauses define an allocation of k to any triple s ∈ ℝ³ (`Allocation`); the token recursion allocates to shares, and the laws (e) and 2.6(g) are stated for every triple. For t ∈ ℝ and k ∈ ℕ, precision(t, k) = 100(t + log k) (`precision`) and radius(t, k) = e^(−5t)/k (`radius`). For a ∈ ℝ, Center(k, a) (`Center`) means `abs(a − log k) ≤ 2 + 10^5/k`; a *centre of k* is an a with Center(k, a).
- **(b)** For k ≥ 2 every share has an allocation of k (`exists_allocation`).
- **(c)** If 1 ≤ k ≤ L ≤ 2k, then Center(k, log L). radius(t, k) > 0 for k > 0, and precision(t, k) ≥ 32 for t ≥ 32 and k > 0.
- **(d)** Let n be an allocation of k to a share s, t ≥ 32 and j ∈ {0, 1, 2}.
  - If k > 0, then n_j < k.
  - If n_j > 0, then k > 0 and s_j > 0.
  - If s_j ≤ e^(−precision(t, k)), then n_j = 0.
  - If n_j > 0 and Center(k, a), then Center(n_j, a + log s_j) (the centre law).
  - If n_j > 0, r, q > 0, `abs(log r − (z + a)) ≤ 1.001·radius(t, k)` and `abs(q/r − s_j) ≤ e^(−precision(t, k))`, then `abs(log q − (z + a + log s_j)) ≤ radius(t, n_j)` (the window law).
- **(e)** *For every triple.* The five laws of (d) hold for an allocation n of k to any triple s ∈ ℝ³, for t ≥ 32 and j ∈ {0, 1, 2}; in particular the centre law (`Allocation.center`) and the window law (`Allocation.window`). (d) is the case of a share.

Route. (b) Two coordinates i ≠ j of s are at least 1/50: if s_0 < 1/50, then s_1 and s_2 are at least 1 − 0.95 − 1/50; if s_0 ≥ 1/50 > s_1, then s_2 ≥ 1 − 0.95 − 1/50. Put f_l = ⌊s_l(k − 2)⌋ (Mathlib `Nat.floor`); then Σf ∈ (k − 5, k − 2], so ρ′ = k − 1 − Σf lies in {1, 2, 3}, and n = f plus ρ′ at i plus 1 at j has total k. The coordinates n_i, n_j are at least 1 and exceed (k − 2)/50, hence are at least 0.01k (by n ≥ 1 for k ≤ 100, and by (k − 2)/50 ≥ k/100 for k > 100); so every coordinate is at most k − 0.01k. From f_l ≤ n_l ≤ f_l + 4 and `s_l(k − 2) − 1 < f_l ≤ s_l(k − 2)` one gets `−2s_l − 1 < n_l − s_l·k ≤ 4 − 2s_l`. At i and j, `n_l ≤ k ≤ 50·s_l·k`; elsewhere n_l = f_l ≤ s_l·k. (c) `0 ≤ log L − log k ≤ log 2 ≤ 2`; precision(t, k) ≥ 100t for k ≥ 1. (d), (e) The routes below use the total and the three clauses of an allocation only, never 0 ≤ s_j ≤ 0.95 or s_0 + s_1 + s_2 = 1, so they prove (e), and (d) is its case of a share. The first two claims come from n_j ≤ 0.99k and n_j ≤ 50·s_j·k. Third: if s_j ≤ e^(−precision(t, k)) and n_j ≥ 1, then k ≥ 1 and `1 ≤ n_j ≤ 50·s_j·k ≤ 50k·e^(−100t)·k^(−100) ≤ 50·e^(−3200) < 1`, which is absurd. For x, y > 0, the bounds x − y ≤ δy and y − x ≤ δx give `abs(log x − log y) ≤ δ`, by log u ≤ u − 1 (Mathlib `Real.log_le_sub_one_of_pos`) at u = x/y and u = y/x. Fourth: with x = s_j·k, y = n_j and δ = 200/n_j one has `s_j·k − n_j ≤ 4 ≤ 200` and `n_j − s_j·k ≤ 4 ≤ (200/n_j)·s_j·k` (as n_j ≤ 50·s_j·k); so `abs(a + log s_j − log n_j) ≤ 2 + 10^5/k + 200/n_j ≤ 2 + 10^5/n_j`, as `n_j/k ≤ 0.99 ≤ 1 − 200/10^5`. Fifth: put ρ_k = radius(t, k) ≤ 1. Since s_j ≥ 1/(50k) and t ≥ 32, `e^(−precision(t, k)) = e^(−100t)·k^(−100) ≤ e^(−5t)/(10^5·k²) ≤ (ρ_k/1000)(s_j/2)`; so q/r ≥ s_j/2, and with δ = ρ_k/1000 one gets `abs(log(q/r) − log s_j) ≤ ρ_k/1000`. Hence `abs(log q − (z + a + log s_j)) ≤ 1.002·ρ_k ≤ ρ_k/0.99 ≤ e^(−5t)/n_j`.

Status: (a) definitions; (b)–(e) T1. Locator: OAI26lib, GT/Shares.lean (Token.Allocation, Token.allocate, Token.precision, Token.radius, Token.Center, Token.Center.root, Token.radius_pos, Token.precision_big, Token.Allocation.lt, Token.Allocation.positive, Token.Allocation.share_pos, Token.Allocation.zero, Token.Allocation.center, Token.Allocation.window). The library allocates to a share only, and its laws are those of (d); the allocations to any triple in (a) and the clause (e) are stated here, proved by the route above.

*Needs:* PressureLawsAndTaggedPacketsPartVIII 1.1; PressureLawsAndTaggedPacketsPartVIII 3.7.

**Checks.**

- *No allocation of 1.* For k = 1 the clause n_j ≤ 0.99 forces n = 0, whose total is 0 ≠ 1; so (b) starts at k = 2, and the token recursion treats k = 1 as a leaf (3.8(a)). For k = 0 the triple 0 is an allocation of every share.
- *A computed allocation.* For s = (1/2, 1/2, 0) and k = 2 the route takes i = 0, j = 1, f = 0, ρ′ = 1 and n = (1, 1, 0); it is the only allocation, since n_2 ≤ 50·0·2 forces n_2 = 0 and n_0, n_1 ≤ 1.98.
- *The proportionality clause.* Without `n_j ≤ 50·s_j·k`, the triple (1, 0, 1) would allocate 2 to (1/2, 1/2, 0): it has total 2, coordinates at most 1.98 and `abs(n_j − s_j·k) ≤ 1`. It gives a token to a coordinate with s_j = 0, which the third law of (d), and with it the Spare clause of 3.7(d), excludes.
- *The radius shrinks with k.* The window law (d) loses a factor 1.002 at each split and recovers it from n_j ≤ 0.99k through the 1/k in the radius (1.002·0.99 = 0.99198 < 1); with a radius e^(−5t) independent of k the last inequality would read 1.002·e^(−5t) ≤ e^(−5t), which fails.
- *Junk values.* radius(t, 0) = e^(−5t)/0 = 0 and precision(t, 0) = 100t (log 0 = 0); Center(1, a) means `abs(a) ≤ 100002`.

### 2.5 Nets of centres and the strong induction

- **(a)** For t ≥ 32 and k ≥ 1, some finite set S of reals has `#S ≤ e^(20(t + log k))`, all its members centres of k, and every centre of k within 0.001·radius(t, k) of a member (`exists_centerNet`).
- **(b)** *Definition.* For a predicate P(U, k, a) on scopes U of a game, k ∈ ℕ and a ∈ ℝ: Through(P, n, U) means P(U, k, a) for all k with 1 ≤ k < n and all centres a of k.
- **(c)** *Theorem (sharing).* Let G be a game (live or not), t ≥ 32, and let P pass to smaller scopes (P(U, k, a) and V ⊆ U give P(V, k, a)). Suppose that for every k ≥ 1, every centre a of k and every scope U with Through(P, k, U), Get(precision(t, k), Π) holds, where Π(V) says: if V ⊆ U, then P(V, k, b) for every b with `abs(a − b) ≤ 0.001·radius(t, k)`. Then Get(t, Through(P, n)) for every n ≥ 1.

Route. (a) With δ = 0.001·radius(t, k) and h = 2 + 10^5/k ≤ 10^6, take `S = {log k − h + iδ : 0 ≤ i ≤ ⌊2h/δ⌋}`. Its members lie within h of log k. A centre a gives i = ⌊(a − log k + h)/δ⌋ ≤ ⌊2h/δ⌋ with `a − δ < log k − h + iδ ≤ a`. And `#S ≤ 2h/δ + 1 = 2000·h·k·e^(5t) + 1 ≤ e^(20t)·k^20`, as 4·10^9 ≤ e^(15t). (c) Prove by induction on n ≥ 1 the stronger statement Win(e^(−t)(1 − 1/n), Through(P, n)), and weaken (PressureLawsAndTaggedPacketsPartV 2.4(c)). For n = 1 the property holds of every scope and costs 0. From k to k + 1: take a net S of k by (a) and g = 10(t + log k), for which `e^(−g) = e^(−10t)·k^(−10) ≤ e^(−t)/(2k²) ≤ e^(−t)(1/k − 1/(k + 1))`. After a scope U with Through(P, k, U) is reached, the steps at all a ∈ S fit in Get(g), since `#S ≤ e^(20(t + log k)) ≤ e^(precision(t, k) − g)` (the rule for batches, PressureLawsAndTaggedPacketsPartV 2.4(c)); the total cost is `e^(−t)(1 − 1/k) + e^(−g) ≤ e^(−t)(1 − 1/(k + 1))`. On V ⊆ U, P(V, j, b) holds for j < k by Through(P, k, U) and monotonicity, and for j = k because b lies within δ of a member of S.

Status: (a), (c) T1; (b) a definition. Locator: OAI26lib, GT/Sharing.lean (Token.centers, Token.Through, Token.share).

*Needs:* §2.4; PressureLawsAndTaggedPacketsPartV 2.4.

**Checks.**

- *A computed net.* At t = 32 and k = 1: h = 100002 and δ = 0.001·e^(−160), so S has ⌊2h/δ⌋ + 1 ≈ 2·10^8·e^(160) ≈ e^(179) members, well below the bound e^(640).
- *The base of the induction.* Through(P, 1, U) holds for every P and U (no k satisfies 1 ≤ k < 1), so Win(0, Through(P, 1)) holds; the cost e^(−t)(1 − 1/n) is 0 there and stays below e^(−t) for all n.

### 2.6 The width potential and the reserve

Let thin be a flag, A, t, C reals and k ∈ ℕ.

- **(a)** *Definitions.*
  - shape(k) = k − √k/2 (`shape`);
  - reserve(C) = max(e^(10^6), 10^40·C) (`reserve`);
  - speed = e^(−t) if thin, and A·t if not (`speed`);
  - bonus(k) = t + (A/100)·t·max(0, 10t − log k) if thin, and 0 if not (`bonus`);
  - cost(A, t, thin, k) = speed·shape(k) − bonus(k) (`cost`);
  - need(C, A, t, thin, k) = max(0, bonus(k) + 10^29·C·precision(t, k) − speed·√k/1000);
  - allowance(A, t, thin) = −A·t² if thin, and 100t if not.

  The token error tokError(k, A, t, thin), equal to k·e^(−t) − t if thin and A·k·t if not, is that of PressureLawsAndTaggedPacketsPartV 4.8(c).
- **(b)** shape(k) ≥ 0, and `shape(n_0) + shape(n_1) + shape(n_2) + √k/1000 ≤ shape(k)` for every allocation n of k > 0 to a share (the square-root gap).
- **(c)** reserve(C) ≥ 1000. If 32 ≤ A ≤ t, then speed ≥ 0, bonus ≥ 0 and cost(A, t, thin, k) ≤ tokError(k, A, t, thin). If 1000 ≤ A ≤ t, then allowance(A, t, thin) + 1 ≤ cost(A, t, thin, 1).
- **(d)** Let C ≥ 1, reserve(C) ≤ A ≤ t and k ≥ 1. If not thin, need(C, A, t, thin, k) = 0. If thin and 10t ≤ log k, then `10^29·C·precision(t, k) ≤ e^(−t)·√k/1000`. For 1 ≤ j ≤ 0.99k, need(C, A, t, thin, k) ≤ bonus(j).
- **(e)** *Theorem (payment).* For C ≥ 1, reserve(C) ≤ A ≤ t, k ≥ 1 and an allocation n of k to a share s, there are α_0, α_1, α_2 ≥ 0 and β ≥ 0 with `cost(A, t, thin, n_j) ≤ α_j − β` whenever n_j > 0, and `α_0 + α_1 + α_2 − β + 10^29·C·precision(t, k) ≤ cost(A, t, thin, k)`.
- **(f)** If Center(1, a) and reserve(C) ≤ A, then 1/A ≤ e^a ≤ A.
- **(g)** *For every triple.* (b) and (e) hold for an allocation n of k to any triple s ∈ ℝ³ (2.4(a)), with the same hypotheses on C, A, t and k: the square-root gap (`Allocation.shape_gap`) and the payment theorem (`Allocation.payment`). (b) and (e) are the case of a share.

Route. (b) √k ≤ k for k ≥ 1, and shape(0) = 0. Next, `1.003·√n_j ≤ √k`, since n_j ≤ 0.99k and 1.003·√0.99 < 1; so `√n_j ≥ 1.003·n_j/√k`, and `Σ_j shape(n_j) ≤ k − 0.5015·√k ≤ shape(k) − √k/1000`. (c) `e^(10^6) ≥ 1 + 10^6` (Mathlib `Real.add_one_le_exp`). speed is e^(−t) > 0 or At ≥ 0, and bonus is 0 or t plus a product of nonnegative numbers (A, t ≥ 32). If thin, `e^(−t)·shape(k) − bonus ≤ k·e^(−t) − t`; if not, `At·shape(k) ≤ Akt`. At k = 1 (shape 1/2, log 1 = 0) the thin cost is `e^(−t)/2 − t − At²/10 ≥ 1 − At²`, since `0.9At² ≥ 900t² ≥ t + 1`; the other cost is `At/2 ≥ 500t ≥ 100t + 1`. (d) `log k ≤ 4k^(1/4)` (log u ≤ u − 1 at u = k^(1/4)). Not thin: `t + log k ≤ 10t√k`, so `10^29·C·100(t + log k) ≤ 10^32·C·t√k ≤ At√k/1000`, as A ≥ 10^40·C. Thin with 10t ≤ log k: `precision(t, k) ≤ 110·log k ≤ 1000k^(1/4)`; `10^40·C ≤ A ≤ t ≤ e^t`; and `k^(1/4) ≥ e^(2.5t) ≥ e^t·t ≥ 10^40·C·e^t`, which gives the claim, since with precision(t, k) ≤ 1000k^(1/4) it suffices that `10^35·C·e^t ≤ k^(1/4)`. Third claim: not thin, need = 0 = bonus(j); thin with 10t ≤ log k, need ≤ bonus(k) = t ≤ bonus(j) by the second claim; thin with 10t > log k, `log j ≤ log k − 0.01` (log(j/k) ≤ j/k − 1) and `10^29·C·precision(t, k) < 10^29·C·1100t ≤ (A/100)·t·0.01`, so `need ≤ t + (A/100)t(10t − log k + 0.01) ≤ bonus(j)`. (e) Take α_j = speed·shape(n_j) and β = need(C, A, t, thin, k): (d) applies to each n_j ≥ 1, as n_j ≤ 0.99k, and then (b) together with `need ≥ bonus(k) + 10^29·C·precision(t, k) − speed·√k/1000` gives the second inequality. (f) `abs(a) ≤ 2 + 10^5` and A ≥ e^(10^6). (g) The routes of (b) and (e) use the total and the three clauses of an allocation only (n_j ≤ 0.99k, and n_j ≤ k), never 0 ≤ s_j ≤ 0.95 or s_0 + s_1 + s_2 = 1, so they hold for every triple.

The potential shape is the collection's own device: its square-root gap at each node pays that node's overhead.

Status: (a) definitions; (b)–(g) T1. Locator: OAI26lib, GT/Reserve.lean (Token.shape, Token.shape_nonneg, Token.Allocation.gap, Token.reserve, Token.reserve_big, Token.reserve1000, Token.speed, Token.bonus, Token.cost, Token.speed_nonneg, Token.bonus_nonneg, Token.cost_le, Token.one, Token.needed, Token.fat, Token.large_k, Token.covered, Token.pay, Token.Center.leaf); GT/Tokens.lean (Token.allowance); SH/Layout.lean (Encoder.tokError). The library states the gap and the payment (Token.Allocation.gap, Token.pay) for an allocation to a share, as (b) and (e); the clause (g) is stated here, proved by the route above.

*Needs:* §2.4; PressureLawsAndTaggedPacketsPartV 4.8.

**Checks.**

- *Computed shapes.* shape(0) = 0, shape(1) = 1/2, shape(4) = 3, shape(100) = 95.
- *The gap at k = 100.* For the allocation (34, 33, 33) of 100 to (1/3, 1/3, 1/3): `Σ shape(n_j) = 100 − (√34 + 2√33)/2 ≈ 91.34`, below `shape(100) − √100/1000 = 94.99`.
- *A linear potential has no gap.* With shape(k) = k the three children sum to exactly shape(k), and (b) would ask k + √k/1000 ≤ k, which fails for every k ≥ 1; the payment theorem would then have nothing to pay the overhead with.
- *The reserve.* reserve(C) = e^(10^6) whenever 10^40·C ≤ e^(10^6), so for every C ≤ e^(900000) (as 10^40 < e^(93)); at A = reserve(C) the slots of 3.7 then range over [e^(−10^6), e^(10^6)]. For larger C, reserve(C) = 10^40·C. In either case reserve(C) ≤ A gives both A ≥ e^(10^6), which (c) and (f) use, and A ≥ 10^40·C, which (d) uses; a reserve of 10^40·C alone would fail (f) at C = 1, where Center(1, a) allows a = 100002 > log(10^40) ≈ 92.1.
- *cost against tokError at k = 1.* Thin: cost = e^(−t)/2 − t − At²/10, below tokError = e^(−t) − t; not thin: cost = At/2, below tokError = At.

### Examples

The allocation (1, 1, 0) of 2 to (1/2, 1/2, 0) and the absence of an allocation of 1; the triple (1, 0, 1) that a definition without proportionality would admit; the net at t = 32, k = 1; the shapes at k = 0, 1, 4, 100 and the gap of (34, 33, 33); reserve(C) = e^(10^6) for all C up to e^(900000).

### Dependencies

2.4 uses PressureLawsAndTaggedPacketsPartVIII 1.1 and PressureLawsAndTaggedPacketsPartVIII 3.7 (shares) and Mathlib. 2.5 uses 2.4 and PressureLawsAndTaggedPacketsPartV 2.4. 2.6 uses 2.4 and PressureLawsAndTaggedPacketsPartV 4.8 (the token error).

## Layer 3: The token lemma and finite vocabularies

This layer defines the token predicate, which carries a count of tokens in windows of log frequency and agreement on hues from slot inputs to outputs, proves the token lemma by the strong induction of 2.5 with the corrections of Layer 1 at each node, and turns it into finite vocabularies of output errors by one construction on a product of games. The *slots* of A ∈ ℝ are the reals u with 1/A ≤ u ≤ A.

### 3.7 Slots and soundness

- **(a)** *Definition.* Let w be a watch on Ω, t, a ∈ ℝ, k ∈ ℕ, v : Ω → K, and let x_i(u) and y_i be signals (i ∈ {false, true}, u a slot of A). Sound(t, w, v, x, k, a, y) holds when:
  - (cross) for every hue h and i, i′, if Like_h(w.e x_i(u), w.e x_i′(u)) for every slot u, then Like_h(w.e y_i, w.e y_i′);
  - (base) for every hue h and i, if Like_h(w.e x_i(u), w.e v) for every slot u, then Like_h(w.e y_i, w.e v);
  - (track) for every track T, every i and every z ∈ ℝ, if On(T, 0, w.e v) and Window(T, 1, z + log u, e^(−4t), w.e x_i(u)) for every slot u, then Window(T, k, z + a, radius(t, k), w.e y_i).
- **(b)** If t ≥ 32 and u is a slot with `abs(log u − b) ≤ 0.001·radius(t, 1)`, then Sound(t, w, v, x, 1, b, (x_i(u))_i). For every a, Sound(t, w, v, x, 0, a, (v, v)).
- **(c)** *Joining.* Let t ≥ 32, n(s) be an allocation of k to each share s, and d_i (i ∈ {false, true}) children with d_i(s)_j = v whenever n(s)_j = 0, such that Sound(t, w, v, x, n(s)_j, a + log s_j, (d_i(s)_j)_i) for all s and j, Correct(precision(t, k), w, v, d, y) holds and `abs(a − b) ≤ 0.001·radius(t, k)`. Then Sound(t, w, v, x, k, b, y).
- **(d)** Let C ≥ 1, reserve(C) ≤ A ≤ t, k ≥ 1, n(s) allocations of k, and d children with d(s)_j = v whenever n(s)_j = 0 and with d(s)_j − v of width cost(A, t, thin, n(s)_j) in a mode z. Then Allows(z, C, precision(t, k), cost(A, t, thin, k), v, d).

Route. (b) At a point o with `abs(log r_o − (z + b)) ≤ radius(t, 1)`: `abs(log r_o − (z + log u)) ≤ 1.001·radius(t, 1) ≤ 2e^(−5t) ≤ e^(−4t)`, so the window of x_i(u) applies. For k = 0, On(T, 0, w.e v) gives every window of order 0 (PressureLawsAndTaggedPacketsPartVI 1.6(b)), and likeness is reflexive. (c) Cross and base: those of the children, then those of Correct. Track: at a point o with `abs(log r_o − (z + b)) ≤ radius(t, k)`, Funded(precision(t, k), w, T, d_i, o, k) holds with the counts n(s): they total k; n(s)_j = 0 when s_j ≤ e^(−precision(t, k)) (2.4(d)); at a point q with `abs(r_q/r_o − s_j) ≤ e^(−precision(t, k))`, the child is v when n(s)_j = 0, and On(T, 0, w.e v) applies; otherwise its window around z + a + log s_j applies, because `abs(log r_o − (z + a)) ≤ 1.001·radius(t, k)` and 2.4(d) gives `abs(log r_q − (z + a + log s_j)) ≤ radius(t, n(s)_j)`. The track clause of Correct concludes. (d) Spare comes from 2.4(d) (t ≥ reserve(C) ≥ 32); the payment clause from 2.6(e), a zero difference having every width.

Status: (a) a definition; (b)–(d) T1. Locator: OAI26lib, GT/Tokens.lean (Token.Slot, Token.Sound, Token.Sound.leaf, Token.Sound.zero, Token.Sound.join, Token.allow).

*Needs:* §1.2; §1.3; §2.4; §2.6; PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; PressureLawsAndTaggedPacketsPartVI 1.6; PressureLawsAndTaggedPacketsPartVI 3.11; PressureLawsAndTaggedPacketsPartVIII 3.7.

**Checks.**

- *Count 0.* The constant outputs (v, v) are sound at count 0 for every centre, so a child that receives no tokens may be v itself: this is how 3.8(a) fills the coordinates with n(s)_j = 0, at width 0.
- *The leaf radius.* At t = 32 a leaf may sit 0.001·e^(−160) away from its centre; the input window e^(−128) is wider than the output window e^(−160) by a factor e^(32), which absorbs the shift.

### 3.8 The token lemma

A bit v has the signed form 1 − 2v, which is a sign, and back(1 − 2v) = v for back(y) = (−2)^(−1)(y − 1) (Conventions).

- **(a)** *Theorem (signed form).* Let K have characteristic 0, G be live, Fuel(focus σ, C) hold, reserve(C) ≤ A ≤ t, thin_i be flags (i ∈ {false, true}), v a sign, and x_i(u) signals for the slots u of A with x_i(u) − v of width cost(A, t, thin_i, 1) in focus(σ); let n ≥ 1 and Center(n, b). Then Get(t, some y_false, y_true with y_i − v of width cost(A, t, thin_i, n) in focus(σ) have Sound(t, w, v, x, n, b, y) at every watch w).
- **(b)** *Theorem (token lemma).* Let K have characteristic 0, G be live, Fuel(focus σ, C) hold, reserve(C) ≤ A ≤ t, 1 ≤ m ≤ L ≤ 2m, thin_i be flags, v a bit, and x_i(u) − v of width allowance(A, t, thin_i) in focus(σ) for all i and all slots u. Then Get(t, some y_false, y_true with y_i − v of width tokError(m, A, t, thin_i) in focus(σ) have Sound(t, w, v, x, m, log L, y) at every watch w).

Route. (a) Apply 2.5(c) to P(U, k, a): some y with y_i − v of width cost(A, t, thin_i, k) has Sound(t, w, v, x, k, a, y) at every watch of U. P passes to smaller scopes, and Through(P, n + 1) contains P(·, n, b). The step at a centre a of k, given Through(P, k, U):
  - for k = 1, u = e^a is a slot (2.6(f)), and y = (x_i(u))_i serves on every V and for every b near a, at no cost (3.7(b));
  - for k ≥ 2, choose an allocation n(s) of k for each share (2.4(b)). A child with n(s)_j = 0 is the constant v, with difference 0 and Sound at count 0 (3.7(b)). Otherwise 1 ≤ n(s)_j < k and a + log s_j is a centre of n(s)_j (2.4(d)), so Through gives children of widths cost(n(s)_j) with Sound at (n(s)_j, a + log s_j) at every watch of U. Then 3.7(d) gives Allows at precision(t, k) ≥ 32 for both i (2.4(c)); 1.3(b) at that precision gives y of widths cost(k) with Correct; and 3.7(c) gives Sound(k, b) on every V ⊆ U for every b with `abs(a − b) ≤ 0.001·radius(t, k)`.

(b) The signed forms of x_i(u) and v differ by −2(x_i(u) − v), which has width allowance + 1 ≤ cost(1) (2.6(c), A ≥ 1000). Then (a) at n = m and b = log L (a centre of m by 2.4(c)) gives y′; and y_i = back(y′_i) has `y_i − v = (−2)^(−1)(y′_i − (1 − 2v))`, of width cost(m) ≤ tokError (1.2(d), 2.6(c)). Soundness passes to back: hues are compatible with affine maps; for tracks, `e_o(1) = 0` (PressureLawsAndTaggedPacketsPartVI 1.3(d)) and closure under scalars turn On(T, 0, w.e v) into On(T, 0, w.e(1 − 2v)), the windows of x_i(u) into those of 1 − 2x_i(u), and the window of y′_i into that of back(y′_i) (PressureLawsAndTaggedPacketsPartVI 1.6(b)).

The manuscript states a token lemma for a prime p and the widths of its Definition 3.120, in a case Single (p = 2 and one fixed embedding, where B = 0) and a case Global (all embeddings), each in two versions Exact and High, at cost at most e^(−g): at most Ce^g slots with parameters bounded above and away from 0, an output y with a width bound for y − b of the form Cm(g + B) + max(w, mw) (Exact) or max(mw, 2mw) (High), leaf counts and frequency fractions within relative error e^(−g) of u/m, agreement on positive micros, the ideal assertion and one finite alphabet; its proof rounds counts and masses to a grid, attaches a polynomial in z to each node and takes a Taylor step in High (OAI26RHE, 3.6.5, Definition 3.120 and Lemma 3.121, p. 250; the proof of the token lemma, pp. 254–255). Here only the case Single occurs (the prime 2, one embedding σ, values in O_K[1/2]): all slots u ∈ [1/A, A]; two flags, thin and not thin, with slot errors of width −At² or 100t and output errors of width me^(−t) − t or Amt in place of the versions Exact and High; the track clause carries m tokens under both flags; counts and fractions become the track clause (windows of radius e^(−5t)/m in log frequency), agreement and the ideal assertion become the cross and base clauses; children are taken for all shares with allocations, with a net of centres and the potential of 2.6, and with no polynomial in z and no Taylor step; the finite alphabet is 3.9.

Status: T1. Locator: OAI26lib, GT/Tokens.lean (Game.grow_sign, Bit, Token.signed, Token.back, Token.sign, Token.forward_back, Token.signed_like, Token.back_like, Token.scale, Token.cost_forward, Token.cost_back, Game.grow).

*Needs:* §1.2; §1.3; §2.4; §2.5; §2.6; §3.7; PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; PressureLawsAndTaggedPacketsPartVI 1.3; PressureLawsAndTaggedPacketsPartVI 1.6; PressureLawsAndTaggedPacketsPartVI 3.11; PressureLawsAndTaggedPacketsPartVI 3.12; PressureLawsAndTaggedPacketsPartVIII 3.8.

**Checks.**

- *Signed form and back.* The bits 0 and 1 have signed forms 1 and −1, and back returns 0 and 1. The plausible variant back′(y) = (y + 1)/2 sends 1 to 1 and −1 to 0, exchanging the bits; it would turn outputs near the signed form of v into outputs near 1 − v.
- *The input error at k = 1.* Not thin, at A = t = 1000 (the least values for which 2.6(c) compares them): allowance + 1 = 100001, below cost(1) = At/2 = 500000; so the doubled input error of the signed form fits the leaf budget of (a).
- *A bit is not a sign.* The bit 0 is not a sign, so (a) does not apply to v directly; this is why (b) passes through 1 − 2v, at the price of the factor −2 in the input error and (−2)^(−1) in the output error.

### 3.9 Products of games and finite vocabularies

- **(a)** *Definitions.* For a watch w on Ω and f : Ω → Ω′, the watch push(w, f) on Ω′ has the same stage and the map x ↦ w.e(x ∘ f). The *product* of games G_ι (ι ∈ I): its type is the disjoint union of the types Ω_ι; its states are the families (s_ι); sees((s_ι)) = {push(w, inclusion of Ω_ι) : ι ∈ I, w ∈ sees_ι(s_ι)}; Step(s, s′, c) holds iff Step_ι(s_ι, s′_ι, c) for every ι. It is a game, and it is live if every G_ι is.
- **(b)** *Definition.* For an address (σ_A, t_A, thin_A, pool) (PressureLawsAndTaggedPacketsPartV 4.8(c), read for any field as the Conventions say: an embedding σ_A ∈ Arch K, a real t_A, a flag thin_A and a finite pool ⊆ K) and A ∈ ℝ, a *request* for (v, x), where x_i(u) are signals for i ∈ {false, true} and the slots u of A, says: v is a bit, and for all i, u and ω ∈ Ω the value x_i(u)(ω) − v(ω) lies in the pool and is focus(σ_A)-bounded by allowance(A, t_A, i or thin_A), the value i = true counting as the flag set. Then x_i(u) − v has width allowance(A, t_A, i or thin_A) in focus(σ_A).
- **(c)** *Definition.* Vocabulary(A, m, L, address, F), for a finite F ⊆ K, holds when for every live game G over K, every signal v and every x with a request for (v, x): Get(t_A, some y_false, y_true have, for all i and ω, y_i(ω) − v(ω) ∈ F and focus(σ_A)-bounded by tokError(m, A, t_A, i or thin_A), and Sound(t_A, w, v, x, m, log L, y) at every watch w).
- **(d)** *Theorem (vocabulary).* Let K have characteristic 0, Fuel(focus σ_A, C) hold, reserve(C) ≤ A ≤ t_A and 1 ≤ m ≤ L ≤ 2m. Then some finite F ⊆ K has Vocabulary(A, m, L, address, F).
- **(e)** *Theorem (response table).* Let K have characteristic 0, Fuel(focus σ, C) hold for every σ ∈ Arch K, reserve(C) ≤ A and 1 ≤ m ≤ L ≤ 2m. Then some response table ℛ (PressureLawsAndTaggedPacketsPartV 4.8(c)) has Vocabulary(A, m, L, address, ℛ(address)) for every address with t_A ≥ A.

Route. (a) The laws of a game hold coordinatewise. Liveness: from (s_ι), every G_ι makes its compact (or split) move on the restriction of the integer signal to Ω_ι, an integer signal of the same size; the family of the states reached is a step at cost e^(−g); every watch it sees is the push of a watch seen in a factor, and there the slope of the signal is that of its restriction; for the split move the pieces are glued. (b) The range lies in the finite pool. (d) Suppose not. For each finite F ⊆ K choose a live game G_F, a request (v_F, x_F) and a state s_F from which no step at cost e^(−t_A) reaches a state all of whose scopes have the property with F. In the product of the G_F, live by (a), the glued signals form a request, its conditions being pointwise. The token lemma 3.8(b), with flags thin_i = (i or thin_A), reaches from the state (s_F) a state s′ with outputs y; the values of y_i − v form a finite set F₀, widths having finite range. Then s′_(F₀) is reached from s_(F₀) at cost e^(−t_A), and for every scope U ⊆ sees(s′_(F₀)) of G_(F₀) the restrictions of y to Ω_(F₀) differ from v_(F₀) by values in F₀, with the bound of the width, and are sound at every w ∈ U: push(w, inclusion) is seen at s′, and it applies to a signal on the disjoint union as w applies to the restriction to Ω_(F₀), the restrictions of the glued v and x being v_(F₀) and x_(F₀). This contradicts the choice of s_(F₀). (e) Apply (d) to each address with t_A ≥ A and choose.

The route runs one construction on the disjoint union of all would-be counterexamples and reads the bound in one factor; it uses of live games only that they are closed under products. The finite set F is not constructed: it depends on A, the address (embedding, precision, flag and input pool), m and L, and not on frequency scales. The manuscript asserts one finite alphabet for fixed parameters and finite input alphabets (OAI26RHE, Lemma 3.121, p. 250), and its proof obtains finite alphabets by fixing, for given alphabets and width bounds, how inputs are presented by bits (the proof of Lemma 3.122, pp. 251–254).

Status: (a) definitions, with the claims T1; (b) and (c) definitions; (d) and (e) T1. Locator: OAI26lib, GT/Vocabulary.lean (Watch.push, Game.product, Game.product.sees, Game.product.glue, the instance of Live on Game.product, Token.Request, Token.Request.width, Token.Vocabulary, Token.vocabulary, Token.responses).

*Needs:* §2.6; §3.7; §3.8; PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; PressureLawsAndTaggedPacketsPartVI 3.11; PressureLawsAndTaggedPacketsPartVI 3.12.

**Checks.**

- *Degenerate products.* The product of the empty family has an empty type, one state and no watches, and is live; the product of one game G is G with its type relabelled by the inclusion, push(w, inclusion) corresponding to w.
- *push along the identity* is w itself, and push(push(w, f), f′) = push(w, f′ ∘ f).
- *The pool gives the width.* Without the finite pool a request would not give a width: on Ω = ℕ with v = 0, the values x(ω) = 2^(−ω) all lie in O_K[1/2] with `abs(σ x(ω)) ≤ 1`, but x has infinite range, and widths ask for a finite range.

### Examples

The constant outputs at count 0; the signed forms 1 and −1 of the bits and the variant of back that exchanges them; the input error at A = t = 1000; the empty and one-factor products; a bounded signal of infinite range, which has no width.

### Dependencies

3.7 uses 1.2 (Allows), 1.3 (Correct), 2.4, 2.6, PressureLawsAndTaggedPacketsPartV 2.3 (points and hues), PressureLawsAndTaggedPacketsPartV 2.4 (watches), PressureLawsAndTaggedPacketsPartV 4.8 (modes), PressureLawsAndTaggedPacketsPartVI 1.6, PressureLawsAndTaggedPacketsPartVI 3.11 and PressureLawsAndTaggedPacketsPartVIII 3.7. 3.8 uses 1.2, 1.3, 2.4, 2.5, 2.6, 3.7, PressureLawsAndTaggedPacketsPartV 2.3 (points and hues), PressureLawsAndTaggedPacketsPartV 2.4, PressureLawsAndTaggedPacketsPartV 4.8, PressureLawsAndTaggedPacketsPartVI 1.3, PressureLawsAndTaggedPacketsPartVI 1.6, PressureLawsAndTaggedPacketsPartVI 3.11, PressureLawsAndTaggedPacketsPartVI 3.12 and PressureLawsAndTaggedPacketsPartVIII 3.8. 3.9 uses 2.6, 3.7, 3.8, PressureLawsAndTaggedPacketsPartV 2.3 (slopes, for liveness), PressureLawsAndTaggedPacketsPartV 2.4, PressureLawsAndTaggedPacketsPartV 4.8, PressureLawsAndTaggedPacketsPartVI 3.11 and PressureLawsAndTaggedPacketsPartVI 3.12 (fuel).

## Layer 4: The lane of the perturbation gate

This layer assembles one lane of the perturbation gate: a front from the prefix codes of a layout, read through the integral transaction of PressureLawsAndTaggedPacketsPartVII, and one boost per token, from a vocabulary, combined through the output clause of a valid layout into O_K-valued signals within the target cube whose upshot the later parts read at stations. Throughout, d is a design over K (PressureLawsAndTaggedPackets §2.10) with messages M, sensors I, bands b_i, centres center_i and goals goal_i : M → O_K, and target v_d. PressureLawsAndTaggedPackets §2.10 states designs for number fields; the definitions of 4.10 use only these data, which make sense over every field, and the layouts, addresses and admissible noise of PressureLawsAndTaggedPacketsPartV 4.8(c) are read over every field in the same way (Conventions, "Modes and widths"). Let l be a layout of d with L lanes (PressureLawsAndTaggedPacketsPartV 4.8(c)): k ∈ ℕ, prefix codes p_j : M → O_K (j < L), a bound z_l ∈ ℝ, a booster code r : M → O_K, and a finite set of tokens τ, each with an address (σ_τ, t_τ, thin_τ, pool_τ), bits bit_τ : M → ℤ and a coefficient c_τ ∈ K. Let ϖ ∈ O_K, soft be a flag, m ∈ ℕ, a, g, C ∈ ℝ and b a band. Here C is the constant of the cube in the output clause of a valid layout (PressureLawsAndTaggedPacketsPartV 4.8(c)), the C for which l is valid in 4.11; it is neither the constant of the fuel of Layers 1–3 nor the constant C_f of a prefix fuel.

### 4.10 Supplies, upshots and the pieces of a lane

Let R be a stage over K.

- **(a)** *Definition.* Supply(soft, a, b, g, μ, X, T, z), for μ : (M → O_K) → A_R, X : I → A_R, a track T and z ∈ ℝ, holds when On(T, 0, μ(c)) for every c : M → O_K, and Window(T, 1, z + log u, e^(−4g), X_i) for every u > 0 and every sensor i with Supplies(soft, a, g, b, u, b_i) (PressureLawsAndTaggedPacketsPartV 4.8(c)).
- **(b)** *Definition.* Upshot(l, ϖ, soft, m, a, b, g, μ, X, Y, Z), for Y, Z ∈ A_R, holds when:
  - (track) for every track T and point o, Supply(soft, a, b, g, μ, X, T, log r_o − log L) gives `e_o Y ∈ T(m, r_o)`;
  - (specialize) for every hue h, if Like_h(X_i, μ(goal_i)) for all i, then Like_h(Y, Z);
  - (decode) for every hue h, if Like_h(X_i, μ(center_i)) for all i, there are U_0, …, U_(L−1) ∈ A_R with Pure(L, μ(p_j), U_j) for all j (PressureLawsAndTaggedPacketsPartVII 2.5(b)) and `Like_h(Y, Σ_j ϖ^j U_j + 2^(kL)·μ(r))`.

  Front(l, ϖ, soft, m, a, b, g, μ, X, P), for P ∈ A_R, holds when the track clause holds for P and the decode clause holds with `Like_h(P, Σ_j ϖ^j U_j)`.
- **(c)** *Definition.* An *input* of d on Ω consists of msg : Ω → M and readings x_i : Ω → O_K with x_i(ω) − center_i(msg(ω)) admissible noise for i (PressureLawsAndTaggedPacketsPartV 4.8(c)), for all i and ω. At a watch w: μ_w(c) = w.e(c ∘ msg), X_w(i) = w.e(x_i), and the bit signal of the token τ is β_τ(ω) = bit_τ(msg(ω)).
- **(d)** *Definition.* Boost(input, w, soft, m, a, b, g, τ, y), for y_false, y_true : Ω → K, holds when:
  - (track) for every track T and point o, Supply(soft, a, b, g, μ_w, X_w, T, log r_o − log L) gives `e_o(w.e y_false) ∈ T(m, r_o)`;
  - (specialize) for every hue h, if Like_h(X_w(i), μ_w(goal_i)) for all i, then Like_h(w.e y_false, w.e y_true);
  - (bit) for every hue h, if Like_h(X_w(i), μ_w(center_i)) for all i, then Like_h(w.e y_false, w.e β_τ).
- **(e)** *Definitions.* frontWidth(B, g) = L·z_l + B·L·(g + log L). Token outputs y of τ are *sized* for (m, A, ℛ), ℛ a response table, if for both i and every ω the value y_i(ω) − β_τ(ω) lies in ℛ(σ_τ, t_τ, thin_τ, pool_τ) and is focus(σ_τ)-bounded by tokError(m, A, t_τ, i or thin_τ). For a flag special, targetWidth(special) = v_d + L·Cg if soft holds and special does not, and v_d + L·e^(−g) otherwise.

Status: definitions. Locator: OAI26lib, GT/Perturb.lean (Lane.Supply, Lane.Upshot, Lane.Front, Lane.Input, Lane.Input.message, Lane.Input.sensor, Lane.Input.bit, Lane.Boost, Lane.frontWidth, Lane.Sized, Lane.targetWidth).

*Needs:* PressureLawsAndTaggedPackets §2.10; PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; PressureLawsAndTaggedPacketsPartVI 1.6; PressureLawsAndTaggedPacketsPartVI 3.11; PressureLawsAndTaggedPacketsPartVII 2.5; PressureLawsAndTaggedPacketsPartVI 1.3 (for the third Check only).

**Checks.**

- *Widths at one lane.* For L = 1, frontWidth(B, g) = z_l + Bg (log 1 = 0), and targetWidth is v_d + Cg (soft, not special) or v_d + e^(−g).
- *The two target widths.* At L = 2 and g = 32, targetWidth is v_d + 64C for the generic output of a soft lane and v_d + 2e^(−32) for its specialisation: the two cubes of the output clause of a valid layout (PressureLawsAndTaggedPacketsPartV 4.8(c)) at special = false and special = true.
- *Upshot with the trivial hue.* For the trivial hue h = {0}, Like_h(Y, Z) says that the slice of Y − Z at every point vanishes; the specialize clause then asks the generic and special outputs to agree at every point wherever every reading agrees at every point with its goal. It asks nothing of a slice that belongs to no point (points have rates r_o > 0): Y = 1 and Z = 0 are like on every hue, as the slice of 1 at every point is 0 (PressureLawsAndTaggedPacketsPartVI 1.3(d), as in the Check of 1.3), although 1 ≠ 0.

### 4.11 The lane transaction

Let K be a number field, G live, an input of d on the type Ω of G, Scale(m, L, a) (PressureLawsAndTaggedPackets §2.9), and l valid for (ϖ, soft, m, a, b, g, A, B, C, ℛ) (PressureLawsAndTaggedPacketsPartV 4.8(c)). A *prefix fuel* f at ϖ (PressureLawsAndTaggedPacketsPartVII 4.11(b)) is a real C_f with Fuel(wide, C_f) and a real W ≥ 0 with `abs(σϖ) ≤ e^W` for all σ; its constant is B_f = 1000(16C_f + W + 1).

- **(a)** *Front.* If f is a prefix fuel at ϖ, g ≥ 32 and B = B_f, then Get(g + 1, some p : Ω → O_K with `abs(σ(p(ω))) ≤ e^(frontWidth(B_f, g))` for all ω and σ has Front(l, ϖ, soft, m, a, b, g, μ_w, X_w, w.e p) at every watch w).
- **(b)** *Boost.* If A ≥ 1 and Vocabulary(A, m, L, address_τ, ℛ(address_τ)) holds for the token τ, then Get(t_τ, some y sized for (m, A, ℛ) has Boost(input, w, soft, m, a, b, g, τ, y) at every watch w).
- **(c)** *Assembly* (for an input on any type Ω). If `abs(σ(p(ω))) ≤ e^(frontWidth(B, g))` for all ω and σ and every y_τ is sized for (m, A, ℛ), then for each value of the flag special some z : Ω → O_K has Cube(targetWidth(special)) of every z(ω) and `z = p + 2^(kL)·Σ_τ c_τ y_τ(special)`. At a watch w where Front holds for P and Boost holds for every y_τ, the elements `Y_special = P + 2^(kL)·Σ_τ c_τ·w.e(y_τ(special))` satisfy Upshot(l, ϖ, soft, m, a, b, g, μ_w, X_w, Y_false, Y_true).
- **(d)** *Theorem (lane of the perturbation gate).* Let f be a prefix fuel at ϖ, B = B_f, 32 ≤ A ≤ g, and Vocabulary(A, m, L, address, ℛ(address)) hold for every address with t_A ≥ A. Then Win(0.9·n_K·L·e^(−g), some z_false, z_true : Ω → O_K with Cube(targetWidth(special)) of every z_special(ω) have Upshot(l, ϖ, soft, m, a, b, g, μ_w, X_w, w.e z_false, w.e z_true) at every watch w).

Route. (a) The prefix clause of validity gives, for each lane j, a sensor i_j with Supplies(soft, a, g, b, 1, b_(i_j)), center_(i_j) = tint(ϖ, m, j)·p_j and abs(σ(center_(i_j)(·) + noise)) ≤ e^(z_l); so the readings x_(i_j) and the fillers p_j ∘ msg (by the size clause) are bounded by e^(z_l). The integral transaction (PressureLawsAndTaggedPacketsPartVII 4.11(c)), with the multipliers tint(ϖ, m, j), for which `ϖ^n·tint(ϖ, m, j)^m = ϖ^j` with n ≤ L (PressureLawsAndTaggedPacketsPartVII 4.11(d)), gives Get(g + 1, some y with `abs(σy) ≤ e^(L·z_l + (16C_f + W + 1)·L·(g + log L)) ≤ e^(frontWidth(B_f, g))` — as 16C_f + W + 1 ≥ 1 and g + log L ≥ 0 — and, at every watch, the prefix relation of order m at precision g with the multipliers tint(ϖ, m, j) between the readings x_(i_j), the fillers p_j ∘ msg and y (PressureLawsAndTaggedPacketsPartVII 3.8(a))). Track: the windows of the readings (Supply at u = 1, log 1 = 0) and On(T, 0, ·) of the fillers (Supply at c = p_j) are the hypotheses of the track clause of the prefix relation. Decode: if Like_h(X_w(i), μ_w(center_i)) for all i, the reading of lane j is h-like to tint(ϖ, m, j) times its filler, and the specialize clause of the prefix relation gives the U_j with Pure. (b) For each slot u of A the booster clause of validity gives a sensor i_u with Supplies(soft, a, g, b, u, b_(i_u)) and c_u with Feed(A, address_τ, bit_τ, i_u, c_u). The slot inputs are x_false(u) = c_u·x_(i_u) and x_true(u) = c_u·(goal_(i_u) ∘ msg). β_τ is a bit (bits clause) and equals c_u·(center_(i_u) ∘ msg) (Feed). Request: x_i(u) − β_τ is c_u·(reading − centre) or c_u·(goal − centre), which lies in the pool and is bounded at σ_τ by e^(allowance(A, t_τ, i or thin_τ)) by the normal and special clauses of Feed, and lies in O_K[1/2] as c_u does. The vocabulary gives y, sized. Boost: track — β_τ has On(T, 0, ·) (Supply at c = bit_τ); each reading X_w(i_u) has Window(T, 1, (log r_o − log L) + log u, e^(−4g), ·) (Supply at the sensor i_u, as u ≥ 1/A > 0), which shrinks to e^(−4t_τ) (t_τ ≥ g by the tokens clause) and scales by c_u to the window of w.e x_false(u); the track clause of Sound at z = log r_o − log L and a = log L gives the window of radius radius(t_τ, m) > 0 around log r_o, which contains o. Specialize — the cross clause of Sound from false to true. Bit — its base clause. (c) The output clause of validity at x = p(ω), the message msg(ω), special and e_τ = y_τ(special)(ω) − β_τ(ω), which lie in ℛ(address_τ) ∩ O_K[1/2] with the required bound, gives `z(ω) = p(ω) + 2^(kL)(r(msg ω) + Σ_τ c_τ e_τ)` with the cube, and `Σ_τ c_τ bit_τ = r` (representation clause). Upshot: track — e_o is additive and T(m, r_o) is closed under sums and scalars; specialize — the specialize clauses of the boosts, scaled and summed; decode — the decode clause of the front, `μ_w(r) = Σ_τ c_τ·w.e β_τ` and the bit clauses of the boosts. (d) Run (a) at cost e^(−g−1) and (b) for every token at cost e^(−t_τ) (A ≤ g ≤ t_τ) together (PressureLawsAndTaggedPacketsPartV 2.4(c)), then (c) for both values of special. Cost: `e^(−g−1) ≤ 0.4·n_K·L·e^(−g)` (e^(−1) < 0.4 and n_K, L ≥ 1) and `Σ_τ e^(−t_τ) ≤ n_K·L·e^(−g)/2` (budget clause).

The manuscript states the perturbation of a packet at bounded cost in width as its Lemma 3.138 (p. 276), in two cases Soft and Hard, and proves it in 3.6.14 "Encoding perturbations" (pp. 278–280), 3.6.15 "Recovering entropy by specialization" (p. 280) and 3.6.16 "Bounding the height of the unspecialized sum" (p. 282). In 3.6.14 the added tuple Y is the sum of a prefix, a bridge and encoded archimedean coordinates: the prefix is the output of the prefix construction of 3.6.8 (p. 257) on L packets of a lower order q; a bridge datum (Definition 3.140, p. 279) is an element r of O with real coordinates in a fixed interval, written Σ_i b_i z_i with bits z_i and b_i ∈ O, each bit carried by a token of 3.6.5 in the case Global, with P inverted and multiplied by N·b_i (N = P^(nL)); and at each of J binary positions one bit for each real coordinate is carried by a token in the case Single at its embedding, multiplied by an element of O near 2^(−j)·e^w in that coordinate and near 0 in the others. Each slot of a token is fed a mask carrying the simple tag of that slot divided by a positive integer; there are two ranges (Definition 3.139, p. 278): Far, with the version Exact at t ≥ 10g and cost at most e^(−t), slot errors at most e^(Ct) and token errors at most e^(Cmt); and Top, in Hard only, with the version High at parameter 10g and slot errors at most e^(−A₂g/2); for the specialisation S each mask gives way to its centre plus a pad in [0, P), and all tokens are computed again. 3.6.15 states that S − Y has zero band projections, that e(Z + S) ≤ e(Z + Y), and a lower bound for e(S); 3.6.16 bounds the energy of the packet formed from Z + Y. Here the lane output `Y = prefix + 2^(kL)·Σ_τ c_τ y_τ` has one sum of token outputs, equal at zero error to 2^(kL)·r for the booster code `r = Σ_τ c_τ bit_τ`; every token is in a focus mode (one embedding σ_τ, values in O_K[1/2], the manuscript's case Single), with its own precision t_τ ≥ g and flag thin_τ, where the manuscript has the case Global for the bridge and the ranges Far and Top. Which tokens, bits, coefficients and pools occur is the layout's choice: a valid layout is a hypothesis here (PressureLawsAndTaggedPacketsPartV 4.8(c)), and a supply of valid layouts, with its comparison with Definitions 3.139 and 3.140, belongs to PressureLawsAndTaggedPacketsPartX (its 3.10(f)). The specialisation Z takes the goals in place of the readings (slot inputs c_u·(goal_(i_u) ∘ msg); by validity a goal is its centre, or its centre plus 1 on a pad sensor) and keeps the prefix of Y, and the specialize clause compares Y with it in every hue. The prefix has order m from order-one sensors in one gate, with tint = ϖ on the lanes j ≥ m only (PressureLawsAndTaggedPacketsPartV 4.8(c)), where the manuscript takes L packets of a lower order q. The entropy and energy accounting of 3.6.15–3.6.16 is not in this part: PressureLawsAndTaggedPacketsPartX derives the property Works of a design from (d) in its perturbation game (its 2.8(b)).

Status: (a)–(c) T1; (d) T1, proved in the collection's Lean development. Locator: OAI26lib, GT/Perturb.lean (Lane.front, Lane.boost, Lane.assemble, Lane.combine, Lane.perturb).

*Needs:* §2.4; §2.6; §3.7; §3.8; §3.9; §4.10; PressureLawsAndTaggedPackets §2.9; PressureLawsAndTaggedPackets §2.10; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; PressureLawsAndTaggedPacketsPartVI 1.6; PressureLawsAndTaggedPacketsPartVI 3.12; PressureLawsAndTaggedPacketsPartVII 2.5; PressureLawsAndTaggedPacketsPartVII 3.8; PressureLawsAndTaggedPacketsPartVII 4.11.

**Checks.**

- *The multipliers.* For m = 1 and L = 2: tint(ϖ, 1, 0) = 1 and tint(ϖ, 1, 1) = ϖ, and `ϖ^0·1^1 = ϖ^0`, `ϖ^0·ϖ^1 = ϖ^1`, with n = 0 ≤ L in both cases (PressureLawsAndTaggedPacketsPartVII 4.11(d)); a multiplier ϖ on every lane would ask ϖ^n·ϖ = 1 at j = 0, impossible for a non-unit ϖ.
- *The cost of (d).* At n_K = L = 1 the front costs e^(−g−1) ≈ 0.368·e^(−g) and the tokens at most e^(−g)/2, in total at most 0.868·e^(−g) ≤ 0.9·e^(−g).
- *The constant of the front.* A prefix fuel has C_f ≥ 10^6 + 1 (Conventions). At C_f = 10^6 + 1 and W = 0, 16C_f + W + 1 = 16000017 and B_f = 16000017000; the bound of the integral transaction, `L·z_l + 16000017·L·(g + log L)`, lies below frontWidth(B_f, g) = `L·z_l + 16000017000·L·(g + log L)`, as g + log L ≥ 0. A constant B_f equal to 16C_f + W + 1 itself would also do here; the factor 1000 is the margin that PressureLawsAndTaggedPacketsPartVII 4.11(b) builds into the constant.

### Examples

frontWidth and targetWidth at one and two lanes; the multipliers of one token order on two lanes; the cost 0.868·e^(−g) at n_K = L = 1; the constant B_f = 16000017000 of the prefix fuel (10^6 + 1, 0).

### Dependencies

4.10 uses PressureLawsAndTaggedPackets §2.10, PressureLawsAndTaggedPacketsPartV 2.3, PressureLawsAndTaggedPacketsPartV 2.4, PressureLawsAndTaggedPacketsPartV 4.8, PressureLawsAndTaggedPacketsPartVI 1.6, PressureLawsAndTaggedPacketsPartVI 3.11 and PressureLawsAndTaggedPacketsPartVII 2.5, and, for its third Check only, PressureLawsAndTaggedPacketsPartVI 1.3. 4.11 uses 2.4 (radius), 2.6 (allowance), 3.7, 3.8, 3.9, 4.10, PressureLawsAndTaggedPackets §2.9, PressureLawsAndTaggedPackets §2.10, PressureLawsAndTaggedPacketsPartV 2.4, PressureLawsAndTaggedPacketsPartV 4.8, PressureLawsAndTaggedPacketsPartVI 1.6, PressureLawsAndTaggedPacketsPartVI 3.12 (the fuel of a prefix fuel), PressureLawsAndTaggedPacketsPartVII 2.5, PressureLawsAndTaggedPacketsPartVII 3.8 and PressureLawsAndTaggedPacketsPartVII 4.11.

## Downstream consumers

- PressureLawsAndTaggedPacketsPartX, the proof of the gate step, takes the reserve and its bounds (2.6(a), (c)) and the response table (3.9(e)) for the constants of the gate step (its 4.11); vocabularies (3.9(c)), the target width (4.10(e)) and the lane transaction (4.11(d)) in its perturbation gate on desks (its 2.8(b)); and supplies and the clauses of the upshot (4.10(a)–(b)) at the stations of a desk (its 1.5(f)–(h)). In the library these uses sit in SH/Test (Transmission.lean, Perturbation.lean, Homing.lean).

## Scope and ownership

This roadmap owns the realisation of triforms with widths in a live game (1.1), allowances and the correction of a sign against a folio, with the predicate Correct and the correction theorem (1.2, 1.3), allocations of token counts to shares with precisions, radii and centres (2.4), nets of centres, the predicate Through and the sharing theorem (2.5), the width potential with the reserve, speed, bonus, cost, need and allowance and the payment theorem (2.6), slots and the token predicate Sound with its leaf, zero, joining and allowance laws (3.7), bits with their signed forms and the token lemma (3.8), products of games, requests, vocabularies and the response-table theorem (3.9), and the pieces and the transaction of one lane of the perturbation gate (Layer 4).

It leaves to named roadmaps:

- to PressureLawsAndTaggedPacketsPartV the settings of the gate: stages, points and hues (its 2.3), watches, games, Win, Get, integer signals, live games and the rules of Win and Get (its 2.4), modes, digits, Supplies, the token error tokError, the multipliers tint, addresses, response tables, admissible noise, Feed, layouts and their validity (its 4.8). The token error is used above, not defined again; allowance (2.6(a)) is this roadmap's, and it matches the two bounds of Feed;
- to PressureLawsAndTaggedPacketsPartVI likeness and tracks with their laws (its 1.6), `e_o(1) = 0` (its 1.3(d)), the selector and Cuts (its 2.7), widths and the condition on constants (its 3.11), fuel and the binary selector in a live game (its 3.12), cut words, Reads and reading a word (its 3.13);
- to PressureLawsAndTaggedPacketsPartVII pure outputs (its 2.5(b)), the prefix relation (its 3.8(a)), prefix fuel with its constant, the integral transaction and the multipliers lemma (its 4.11(b)–(d));
- to PressureLawsAndTaggedPacketsPartVIII interior vectors, the corner knife, the triform with its difference formula, its value on signs and its form at a watch (its 1.1), resolutions (its 2.3), tiles with their cut words of length 6, their soundness and reads (its 2.5), output words of length 2 (its 3.6), shares, children, Spare, patches, values, Replaces and Funded (its 3.7), folios with their pages, soundness, Eval, the laws of Eval, signs and the reference folio of a sign (its 3.8);
- to PressureLawsAndTaggedPackets the field conventions (Arch K, n_K, bands, in its Conventions), Scale and Cube (its 2.9) and designs (its 2.10);
- to PressureLawsAndTaggedPacketsPartX the tests at stations (its Layer 1 and its 2.7), the supply of digits and of valid layouts (its 3.9 and 3.10), the perturbation game on desks (its 2.8) and the proof of the gate step (its 4.11), which consume this roadmap.

This roadmap states the token lemma at the prime 2 in the focus mode at one embedding, with the ternary triform as its node operation. It does not treat the manuscript's token lemma for a general prime, with operations of two and three slots indexed by lists of ratios, a polynomial at each node and a Taylor step, stated with positive micros and ideals of an ultrapower of a spectral ring (OAI26RHE, Lemmas 3.121 and 3.122, pp. 250–254); that lemma enters only the comparison paragraphs of 1.3, 3.8, 3.9 and 4.11. Nor does it treat the entropy and energy accounting of the manuscript's 3.6.15–3.6.16.

No section uses a zero of a zeta function, the effective count of primes, a germ along an ultrafilter or a Witt vector; the finiteness of integers of bounded house in a number field enters only through the integral transaction of PressureLawsAndTaggedPacketsPartVII 4.11(c), used in 4.11(a).

## Exact supplier contracts

### From Mathlib

- `Real.log_le_sub_one_of_pos` (log x ≤ x − 1 for x > 0) and `Real.add_one_le_exp` (x + 1 ≤ e^x), in the routes of 2.4–2.6.
- `Real.log`, `Real.exp`, `Real.sqrt` and `Nat.floor` (⌊·⌋₊, with `Nat.floor_le` and `Nat.lt_floor_add_one`), with the junk values log 0 = 0 and x/0 = 0.
- `Finset` and `Finset.card` (the finite sets F of 3.9 and the nets of 2.5), `Filter.atTop` ("for all large N"), `NumberField.RingOfIntegers` (O_K) and `Module.finrank` (n_K = `Module.finrank ℚ K`).

### From Tau Ceti

Nothing is used from the pinned Tau Ceti.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- Conventions: Arch K (ring maps K → ℂ, read here for any field), n_K, bands, the Hartley coordinate har_σ.
- 2.9: Scale(m, L, a) (m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0), used in 4.11 for m ≥ 1 and L ≥ 1; Cube(w) of y ∈ O_K, used in 4.11(c)–(d).
- 2.10: designs, with messages M, sensors I, bands b_i, log widths w_i, precisions prec_i, centres center_i and goals goal_i : M → O_K, the pad and the target v (written v_d here). Only these data are used, in 4.10 and 4.11.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- 2.3: stages over K, ports, points o with rate r_o and slice e_o, hues.
- 2.4: watches w = (R, e), games, scopes, Win and Get, integer signals, live games (2.4(b)) and the rules of Win and Get (2.4(c)): pure tasks, weakening, chaining (Get(a, Π), c + 1 ≤ a and Get(c + 1, ·) inside give Get(c, ·)), pairs (c + 1 at most both budgets), batches (n tasks at Get(a) give Get(b) when n ≤ e^(a−b)) and finite families of Win.
- 4.8(b): the modes wide and focus(σ), admissible values (O_K, O_K[1/2]) and active embeddings, stated there for a number field and read here for any field K, with O_K the integral closure of ℤ in K (Conventions, "Modes and widths").
- 4.8(c): Supplies(soft, a, g, b, u, c); tokError(m, A, t, thin) (m·e^(−t) − t if thin, A·m·t if not); tint(ϖ, m, j) (1 for j < m, ϖ for j ≥ m); addresses (σ_A, t_A, thin_A, pool) and response tables; admissible noise; Feed(A, address, bit, i, c) with its clauses c ∈ O_K[1/2], c·center_i = bit, normal (bounds e^(−At²) if thin and e^(100t) if not) and special (bound e^(−At²)); layouts of a design with L lanes; validity for (ϖ, soft, m, a, b, g, A, B, C, ℛ) with its clauses bits and representation, injectivity, gap, divisibility, lift, size, prefix, tokens (t_τ ≥ g), budget (Σ_τ e^(−t_τ) ≤ n_K·L·e^(−g)/2), booster and output. Addresses, response tables, admissible noise and layouts are stated there beside a design over a number field and read here for any field (Conventions, "Modes and widths"); validity, with its clauses on Feed and tint, is a hypothesis only in 4.11, over a number field.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI

- 1.3(d): `e_o(1) = 0` at every point.
- 1.6: Like_h, an equivalence compatible with sums, differences, scalars and finite sums (1.6(a)); tracks, On and Window, with On giving every window, windows holding for 1, closed under sums, differences, finite sums and scalars, and passing to smaller radii (1.6(b)).
- 2.7: knives, the selector select_(N,o) and the predicate Cuts.
- 3.11: Width_z(a, x) and its laws (3.11(a)): monotonicity, 0 has every width, negatives, products add widths, sums (two signals of width a give width a + 1; #s signals of width a give width b when #s ≤ e^(b−a)), a constant z-bounded by b times a signal of width a has width a + b, and an integer signal of size a has width a.
- 3.12: Fuel(z, C): C ≥ 1 and some D ≥ 1 with 10^6 + D ≤ C at which z digitizes (so C ≥ 10^6 + 1; only C ≥ 1 is used above), and the binary selector in a live game (3.12(c)): for a knife d with e^(−g) ≤ η, g ≥ 32 and inputs of widths a and b, Get(g, an output of width a + b + Cg realising Cuts_d at every watch).
- 3.13: cut words, their length, act and Reads_w; reading a word (3.13(b)): Get(g, an output of width a + C(g + |u| + 1)·|u| read from the input by u).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVII

- 2.5(b): Pure(L, p, y).
- 3.8(a): the prefix relation Prefix(m, g, ϖ, tint, x, p, y), with its track and specialize clauses.
- 4.11(b): prefix fuel f = (C_f, W) at ϖ and its constant B_f = 1000·β(C_f, W), where β(C, W) = 16C + W + 1 (its 3.10), written out here.
- 4.11(c): the integral transaction (the integral prefix code of PressureLawsAndTaggedPacketsPartVII): for a prefix fuel (C_f, W) at ϖ, a live game over a number field, Scale(m, L, a), g ≥ 32, O_K-valued inputs and fillers bounded by e^w at every embedding and multipliers t_j with ϖ^n·t_j^m = ϖ^j for some n ≤ L, Get(g + 1, an O_K-valued y bounded by exp(Lw + (16C_f + W + 1)·L·(g + log L)) at every embedding, in the prefix relation of order m at precision g with the inputs and fillers at every watch).
- 4.11(d): the multipliers tint(ϖ, m, j) satisfy that hypothesis.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVIII

- Conventions: triples and their totals.
- 1.1(a): interior vectors, the corner knife (0.9, 0.01) and the triform tri_(N,o); 1.1(b): its difference formula; 1.1(d): tri(x, x, x) = −2·e_o(x) for positive x with x² = 1; 1.1(f): the triform at a watch.
- 2.3(a): resolutions, reals ρ ≥ 32.
- 2.5(a), (c): tiles with signals integer of size 10^25·ρ and cut words of length 6, their soundness Sound(w, v), and the reads of a sound tile.
- 3.6(a): out pairs and their output words of length 2.
- 3.7(a): shares, children, Spare, patches, value, Replaces and Funded.
- 3.8(a): pages (at most e^(10^12·ρ)), folios, their soundness, Eval and signs; 3.8(b): the laws of Eval (constant children, comparison on a hue, track law); 3.8(c): the reference folio of a sign, Get(ρ + 1, a folio sound for v), for K of characteristic 0 and G live.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, commit 25d68c0; machine-written, not refereed). Cited: 3.6.5 with Definition 3.120 and Lemma 3.121 (p. 250), Lemma 3.122 (p. 251), the proof of the token lemma (pp. 254–255), 3.6.8 (p. 257), Lemma 3.138 (p. 276), 3.6.14 (pp. 278–280) with Definition 3.139 (p. 278) and Definition 3.140 (p. 279), 3.6.15 (p. 280) and 3.6.16 (p. 282).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (repository openai/math, commit 25d68c0, folder lean/OAI/NumberTheory/RankCircuits/Sharp; machine-written, not refereed). Cited: Gate/Correction.lean, Gate/Shares.lean, Gate/Sharing.lean, Gate/Reserve.lean, Gate/Tokens.lean, Gate/Vocabulary.lean, Gate/Perturb.lean and Layout.lean, by declaration on the Locator lines above.
