# Roadmap: pressure laws and tagged packets, part XII: the coarse step, the cut and packet estimates

**Summary.** In the source collection's formal proofs, the packet estimates of
PressureLawsAndTaggedPackets feed three end goals, each stated there given named inputs: for elliptic
curves over `ℚ`, every zero of the completed L-function lies on the central line `Re s = 1`
(ZerosOfEllipticLFunctions) and the rank equals the order of vanishing at `s = 1`
(RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are
finite (TateShafarevichFiniteness). This roadmap proves those packet estimates, and the coarse input
of the same roadmap, from the interfaces PressureLawsAndTaggedPackets states. It is the last stage of
a development in twelve parts whose first part is PressureLawsAndTaggedPackets.

Throughout, `P` is a setup of desks over a number field `F` and a scene, and `K` is a number field
Galois over `ℚ` with a ring map `κ : K → F`; the main theorems assume the world rules with the tag rule
(WAPI), the pressure laws, harvest, Gaussian coupons and destruction of PressureLawsAndTaggedPackets.
The objects are *batches* over `K`: desks carrying an injective signal into `𝒪_K` on finitely many
lanes, tagged on a band `b` at an order `m`, with an entropy and a height per lane. A *wing* rescales
a band and an order so that each batch flying on it at a width `w` becomes a pair (cost, deficit) in
`ℝ²`: the cost is a multiple of the excess of the height over the entropy, and the deficit is the
entropy missing below `n_K(w − R_K/2) − mℓ_b`, divided by `n_K L`.

The headline theorems are these.

- *The coarse step.* If the gates of `κ` hold with some constant `C ≥ 1` (a *studio*), then for all
  large `t`, every dyadic `m` with `e^(0.4t) ≤ m ≤ 2e^(t/2)` and all large widths `w`, some band within
  `e^(−2t)` of `(e^t, 1.5e^t)` carries a batch in the cube of width `w`, tagged at order `m`, with
  entropy per lane at least `n_K(w − R_K/2) − mℓ_b − e^(−t)` and excess at most `E·m²e^(−t)t`, `E`
  independent of `t`, `m` and `w`. If `K` is also totally complex, destruction then yields calibration
  and the prime count `abs(θ(y) − y) ≤ C′√y(1 + log y)²` for `y ≥ 1`.
- *The cut.* If moreover `K` is totally complex, then for every narrow wing of relative bandwidth
  `p`, every `g ≥ 1` and every width `w` with `4r_K e^(−w) ≤ e^(−g)`, some batch flies at `w` with
  deficit at most `4e^(−g)` and cost at most `p·R_K/2 + c(C)(p log(3/p) + g⁶/L)`, where `L` is the
  scale of the wing and `c(C)` depends on `C` alone.
- *Propagation.* Assume WAPI. For every `C ≥ 1` there is `D ≥ 1` such that every setup over a number
  field `F` Galois over `ℚ` and containing a square root of `−1` that satisfies the pressure laws,
  harvest, Gaussian coupons, destruction and has engines with constant `C` satisfies the packet
  estimates with constant `D` and the prime count above; `D` depends on `C` only.
- *The two-objective programme.* Behind the coarse step and the cut lies a theorem on regions of pairs
  (cost, deficit) indexed by a parameter `u ∈ [0, 1]` and a width: for every `C ≥ 1` there is `D ≥ 1`
  such that a seed law at cost `X ≥ 0` and lag `Θ ≥ 1`, a hard step of constant `C`, scale `M ≥ 1` and
  no added charge, and a soft step of constant `C` and relative bandwidth `0 < p ≤ 1` give, for every
  `g ≥ 1`, pairs at arbitrarily large widths with deficit at most `e^(−g)` and cost at most
  `X + D(p log(3/p) + g⁶/M)`. A coarse form, with no soft step, reaches cost `Dt` and deficit
  `e^(−10t)` for all large `t` when `X` and `Θ` are at most `Ct`, `M ≥ e^(t/10)` and the hard step
  carries the charge `C(t + g)`.

PressureLawsAndTaggedPackets supplies the setups, desks, batches and every interface used here;
RankAndOrderOfVanishing supplies the statement of the prime count; Mathlib supplies splitting fields,
totally complex fields and ranks of rings of integers. The propagation theorem is the input of the
uniform fees of SimultaneousArithmeticRealization.

## How to read the build

Layer 0 below builds the working calculus: tags and power tags, reveals and merges of desks, batches
and chests, the ledger of cold costs, receipts and docks, swaps and bids, wings and their flights, the
descent of widths, a scalarised two-objective programme on regions of pairs, and kites with their
seed law. Layer 1 runs perturbation plans on raw Gaussian sources. Layer 2 proves one advance, the
hard and soft steps of the programme on a kite, margins from calibration and the coarse step. Layer 3
proves the cut, builds masks and payloads and recodes integer digits to all branches. Layer 4 proves
the propagation theorem and compares the result with the manuscript's localized packet estimate.

## Conventions

- **Inherited notation.** As in the Conventions of PressureLawsAndTaggedPackets: `n_K = [K : ℚ]`,
  `wt_K = 1/n_K`, `R_K = log abs(d_K)/n_K ≥ 0`, `Arch K` the ring maps `K → ℂ`, the Hartley coordinate
  `har_σ(y) = Re σ(y) + Im σ(y)`, bands `b = (a_b, b_b)` with `0 < a_b < b_b`, `ℓ_b = log(b_b/a_b)`,
  `μ_b = 1/a_b − 1/b_b`, `c·b = (c·a_b, c·b_b)` for `c > 0`, `log#X` and `rangeLog`. A band `c` is
  *contained* in `b`, written `c ⊆ b`, when `a_b ≤ a_c` and `b_c ≤ b_b`. `r_K ≥ 1` is the tiling radius
  of PressureLawsAndTaggedPackets §2.12 (written `r_F` there). "For all large `w`" is the filter `atTop`
  and "frequently" its frequently.
- **Setups and maps.** `P` is a setup over `(F, S)` (PressureLawsAndTaggedPackets §1.9); `κ`, `ι`, `j`
  are ring maps from number fields into `F`. The letter `P` followed by an argument, `P(1/2)`, is the
  statement `P(σ)` of RankAndOrderOfVanishing §4.1 at `σ = 1/2`: some `C > 0` has
  `abs(θ(y) − y) ≤ C·√y·(1 + log y)²` for every `y ≥ 1`.
- **Desks and batches.** For a desk `x` on `α`: `H_x(f)` is the entropy of `f : α → A`, `e_x = H_x(id)`,
  `ht_x` the height, `liquid_x(t)` the price of a ticket `t`, and `cold_x(t) = Q_x(none, 0, t)` the
  *cold cost* of an exact test `t`. A batch `x` with lane set `N` has entropy and height per lane
  `e(x) = e_x/#N` and `h(x) = ht_x/#N` and excess `excess_x(b, m) = h(x) − (mμ_b/n_K)·e(x)`
  (PressureLawsAndTaggedPackets §1.10). A batch whose desk and signal are named separately is written
  `(x, X)`.
- **Tickets.** For `d : Arch F → ℝ`, `postage(d) = wt_F Σ_σ d_σ` and `stamp(d, f)` is the ticket
  `σ ↦ exact(d_σ, f)`; a ticket `t` pulled back along `π` is `σ ↦ t_σ ∘ π`.
- **Marks and cubes.** For a lane set `N` and `X : α → N → 𝒪_K`, `Mark(κ, b, m, x, X)` means
  `PowerTag(κ, b, m, x, X(·)(l))` for every lane `l`; `Cubic(w, X)` means that every value of `X` lies
  in the cube `Cube(w)`, that is `abs(har_σ) ≤ e^w/2` at every `σ`; a batch is *sealed*,
  `Sealed(κ, b, m, w)`, when its signal is marked and cubic, that is `Tagged(κ, b, m)` and `Cube(w)` of
  PressureLawsAndTaggedPackets §1.10. For maps `X` on `α` and `Y` on `β` into an abelian group,
  `join(X, Y)(a, b) = X(a) + Y(b)`.
- **Root mean squares.** For `y ∈ ℝ^N` with `N` finite and `r ∈ ℝ`, `RMS(y, r)` means `r ≥ 0` and
  `Σ_l y_l² ≤ #N·r²`.
- **Pairs and regions.** A *pair* `h = (h.x, h.d) ∈ ℝ²` (`Pair`) is a cost and a deficit; a *region*
  `R` (`Region`) assigns to reals `u`, `w` a set `R(u, w)` of pairs.
- **Letters with one meaning.** The plan units are `uₑ = 1/(n_K L)` and `uₕ = a/L`; the postage of a
  plan is `ω = 2·fee`; its refund rate is `ρ₀`; the read depth of a sensor is `dep_i`; the extra of a
  margin is `η`; the tuning parameter of 2.7 is `τ`; the parameter of a kite is `u ∈ [0, 1]`. The
  letter `B` is the bound of a good design (PressureLawsAndTaggedPackets §2.10) in Layers 1 and 2 and a
  finite alphabet `B ⊆ 𝒪_K` in Layer 3, as in the packet estimates of PressureLawsAndTaggedPackets
  §2.12. *Hard* and *Soft* (0.12) are properties of regions, not the hard and soft modes of designs; a
  *cut* (3.11) is not a cut of a stage or of a word.
- **Statuses.** A route marked (T1) is complete from Mathlib, the cited sections and earlier sections.
  A route marked (T2) outlines, in order, the steps of the formal library OAI26lib with what each
  takes; the statement is exact. "Proved in the formal library" marks a statement with a closed term
  in OAI26lib; that library and the manuscript OAI26RHE are machine-written and unrefereed.
- **Sources.** OAI26RHE is cited by printed number; OAI26lib by path and declaration under
  `lean/OAI/NumberTheory/RankCircuits`, with `Protocols/` short for its folder `Sharp/Protocols/`; the
  files of the library's consumers named at the end of 4.15 are given by their path under
  `lean/OAI/NumberTheory/`. Library declarations are named in plain type and are not Lean names of
  this roadmap.
- **Numbering.** Layer 0 numbers its sections 0.1–0.14. Layers 1–4 number theirs consecutively after
  the point across the four layers: 1.1–1.5, 2.6–2.10, 3.11–3.14 and 4.15–4.16. Clauses are lettered
  within a section, and a primed letter (3.11(c′), 4.15(b′)) marks a general form placed beside the
  clause it generalises.
- **The analytic input.** Destruction (PressureLawsAndTaggedPackets §2.11) enters in two ways. Its
  first clause, caps, gives comfort (1.2(c)), the floor (0.13(c)) and safety (2.7(b)); it is the only
  clause that the coarse step (2.10(b)) uses, through the floor in the seed law (0.14(e)) and through
  comfort and safety inside the hard step (2.9(a), (b)), and PressureLawsAndTaggedPackets §2.13
  derives it from the pressure laws and rebates. Its second clause, applied to the coarse step in
  2.10(c), gives calibration, used at order one in 2.8 and through it in 2.9 and 3.11, and `P(1/2)`,
  which 4.15 outputs. PressureLawsAndTaggedPackets §5.8 derives destruction along a route through
  zeros obtained from a shadow (its §§5.3–5.4), which this roadmap does not follow: every use of
  calibration or of `P(1/2)` without hypothesis rests on that route. No other statement here takes an
  input on zeros or on a count of primes; the instance of harvest takes the qualitative prime number
  theorem (Mathlib `Chebyshev.tendsto_theta_div_atTop`). Nothing here asserts a Riemann hypothesis.

## Layer 0: the working calculus of tagged batches

The calculus on which the perturbation plans and the steps of Layers 1–3 run: tags and power tags,
reveals and merges of desks, batches and chests, the ledger of cold costs, receipts and docks, swaps
and bids, wings and their flights, the descent of widths, a scalarised two-objective programme on
regions of pairs, order-one Gaussian batches and kites with their seed law. It is the working calculus
of the high-frequency step of the twelve-part development, the subject of its eleventh part
(PressureLawsAndTaggedPacketsPartXI), together with the facts on flows (0.2(e)), lattice points
(0.4(b)) and the Ruzsa inequality (0.8(a)) that its routes take; it is stated in this roadmap, at the
generality the coarse step and the cut need, as the scope at the end says. Throughout, `x` is a desk on
`α` of the setup `P` and `κ : K → F`.

### 0.1 Tags and power tags

Let `f`, `g : α → 𝒪_K`, let `b`, `c` be bands and `m ∈ ℕ`.

- (a) For a world `w`, a frame `G`, a cell `U`, an embedding `v : K → ℂ_p` and `n ∈ ℕ`, the maps `f`
  with `Tag_w(G, U, v, n, f)` are closed under sums and differences. When `α` is finite they are
  closed under multiplication by a constant of `𝒪_K`, and for ring maps `j : K → L` and
  `v′ : L → ℂ_p` with `v′ ∘ j = v`, `Tag_w(G, U, v, n, f)` gives `Tag_w(G, U, v′, n, j ∘ f)`.
- (b) `Vanish_x(f)` gives `PowerTag(κ, b, m, x, f)`. The maps with `PowerTag(κ, b, m, x, ·)` contain
  the constants and are closed under sums, differences, finite sums and multiplication by constants;
  `PowerTag(κ, b, m, x, f)` and `Vanish_x(g − f)` give `PowerTag(κ, b, m, x, g)`; power tags pass from
  `b` to every `c ⊆ b` (PressureLawsAndTaggedPackets §1.9 passes them to bands strictly inside `b`; here
  `c` may share an end with `b`); for ring maps `j : K → L` and `κ′ : L → F` with `κ′ ∘ j = κ`,
  `PowerTag(κ, b, m, x, f)` gives `PowerTag(κ′, b, m, x, j ∘ f)`; and `PowerTag(κ, b, 1, x, f)` holds
  exactly when `Tag_x(b, κ ∘ f)`. Under WAPI, for `K` Galois, `PowerTag(κ, b, m, x, f)` and
  `Carries(x, f; y, g)` give `PowerTag(κ, b, m, y, g)`.
- (c) `Overlap(b; l, r)` means `a_l = a_b`, `b_r = b_b` and `a_r < b_l`. Then power tags on `l` and on
  `r` give a power tag on `b`, and a batch tagged `(κ, l, m)` and `(κ, r, m)` is tagged `(κ, b, m)`.
- (d) For a band `b` with `b_b ≤ 2a_b`, `ε > 0` and `y ∈ ℝ` there are bands `l`, `r` with
  `Overlap(b; l, r)`, `b_c ≤ (3/2)a_c` and `ℓ_b ≤ 16ℓ_c` for `c = l, r`, `ℓ_l + ℓ_r ≤ ℓ_b + ε` and
  `(μ_l + μ_r)y ≤ μ_b(y + 1)`.

Route (T1). (a) A tag is membership of the projected signal in the `n`-th power of the ideal
`branch(v, 0)` (PressureLawsAndTaggedPackets §§1.4–1.5); the projected signal of `f` is a finite sum
over `α`, additive in `f` and multiplied by `1 ⊗ c` with `f`, and the ring map induced by `j`
carries `branch(v′ ∘ j, 0)` into `branch(v′, 0)`. (b) Vanishing kills the coordinates of the
projected signal in an integral basis; the closure laws are (a) at every place, frame and inner
band; a smaller band has fewer inner bands; at order one a tag says that the ghost-zero evaluation of
`κ ∘ f` vanishes, which depends on `f` only through `κ ∘ f`; transport along carrying is the tag
rule of PressureLawsAndTaggedPackets §2.1. (c) Fix `z` with `a_r < z < b_l`: a band inside `b` is
inside `l` or inside `r`, or the cut law of PressureLawsAndTaggedPackets §1.3 at `q₁ = z` writes its
projected signal as the sum of two such. (d) `l = (a_b, (a_b + b_b)/2)` and `r = (s, b_b)` with
`(2/3)b_b < s < (a_b + b_b)/2`; `(b − a)/b ≤ ℓ ≤ (b − a)/a` gives `ℓ_b ≤ 16ℓ_c`, and continuity of
`log` and of `1/s` as `s` tends to the midpoint gives the last two. (OAI26lib: Protocols/World.lean, Tag.add,
Tag.sub, Tag.mul_const, Tag.map; Protocols/PowerTag.lean; Protocols/Overlap.lean, Overlap, Overlap.tag,
Overlap.batch, split_band.)

*Needs:* PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10 and 2.1.

**Checks.**

- For `b = (1, 2)`, `l = (1, 3/2)` and `r = (s, 2)` with `s` increasing to `3/2`:
  `ℓ_l + ℓ_r → log(3/2) + log(4/3) = log 2 = ℓ_b`, `μ_l + μ_r → 1/3 + 1/6 = 1/2 = μ_b`, and
  `ℓ_r > log(4/3) ≈ 0.2877` gives `16ℓ_r > 4.6 > ℓ_b ≈ 0.6931`.
- The split with `a_r = b_l = 3/2` is not an overlap: a band inside `b` that contains `3/2` in its
  interior cuts into `(a_j, 3/2)` and `(3/2, b_j)`, neither of which lies inside `l = (1, 3/2)` or
  `r = (3/2, 2)` (inside is strict at both ends), so the route of (c) gives nothing for such a band,
  and the definition of `Overlap` asks `a_r < b_l`.

### 0.2 Reveals, merges, holding and vanishing

Assume Grading (PressureLawsAndTaggedPackets §2.3).

- (a) A *reveal* of `f : α → A` on `x` is a pair `(k, r)` of a desk `k` on `α` and a real `r` that is
  a kernel of `(x, f)` in the sense of Grading and has a block for every `ε > 0`; Grading gives every
  `(x, f)` a reveal. Every reveal has `Dom(k, id; x, id)`, `Carries(x, id; k, id)`,
  `e_k = e_x − H_x(f)`, `Vanish_k(f)`, `r ≥ 0`, `liquid_k(t) + r ≤ liquid_x(t)` for every ticket `t` (so
  `ht_k + r ≤ ht_x`), and `d·H_x(f) + cold_k(t) ≤ cold_x(t + exact(d, f))` for `d ≥ 0` and exact `t`.
- (b) A *merge* of desks `x` on `α` and `y` on `β` is a desk `z` on `α × β` given by the merge clause of
  Grading for the context of the two. Every merge has `Carries(x, id; z, pr₁)`, `Carries(y, id; z, pr₂)`,
  `e_z = e_x + e_y`, `H_z(f ∘ pr₁) = H_x(f)`, `H_z(g ∘ pr₂) = H_y(g)` and
  `liquid_z(σ ↦ t_σ ∘ pr₁ + u_σ ∘ pr₂) ≤ liquid_x(t) + liquid_y(u)`, so `ht_z ≤ ht_x + ht_y`. A merge `z`
  of a finite family of desks `z_i` on `A_i` is a desk on `Π_i A_i` with `Carries(z_i, id; z, ev_i)`,
  `ht_z ≤ Σ_i ht_(z_i)` and `e_z = Σ_i e_(z_i)`. Merges exist.
- (c) For `π : β → α`, `Holds(x, y, π)` means `Carries(x, id; y, π)` and `H_y(f ∘ π) ≤ H_x(f)` for every
  map `f` on `α`. It is reflexive and composes, and gives `Carries(x, f; y, f ∘ π)` and
  `Vanish_y(f ∘ π)` from `Vanish_x(f)`. `Carries(x, id; y, π)` and `Dom(y, π; x, id)` give
  `Holds(x, y, π)`; hence `Holds(x, k, id)` for a reveal `(k, r)`, `Holds(x, y, prev)` from
  `Upgrade(x, y, prev, c)` (PressureLawsAndTaggedPackets §2.9), and `Holds(x, z, pr₁)`,
  `Holds(y, z, pr₂)` for a merge `z` of `x` and `y`.
- (d) If `Vanish_x(f)` and `g` is a function of `f`, then `Vanish_x(g)`. *Separation:* for a forward
  world `w` on a finite `α`, a map `f : α → β` vanishes on `w` (`proj_(G,U)(l ∘ f) = 0` for every frame
  `G`, positive cell `U` and `l : β → A_inf`) as soon as, for every frame `G` and all `a`, `a′` with
  `f(a) ≠ f(a′)`, some `g : α → ℤ` with `g(a) ≠ g(a′)` has `proj_(G,U)(g) = 0` on every positive cell
  `U`. Under Probing, `Vanish_x(f)` and `Vanish_x(g)` give `Vanish_x(a ↦ (f(a), g(a)))`, and vanishing
  of every coordinate of a family of maps gives vanishing of the family; under Probing and Grading,
  `Vanish_x(f)` gives `H_x(f) = 0`, so `Vanish_x(id)` gives `e_x = 0`.
- (e) Consequences of the flow laws (PressureLawsAndTaggedPackets §1.8), for contexts `c`, `c′`,
  starts `s` and tests `t`, `u`: costs are nonnegative and monotone in the test;
  `Q(v, s, t + u) ≤ Q(v, s, t) + x·ent(f)` whenever `u ≤ exact(d, f)`, `x ≥ 0` and `u` shifted by `−x`
  lies below `t + reveals(s)`; `ent` is nonnegative, does not increase under composition with a map,
  is unchanged under composition with an injective map, vanishes on constant maps, satisfies
  `ent((f, g)) ≤ ent(f) + ent(g)`, and is additive on products of contexts; and, for an abelian group
  `A`, `f : Ω_c → A`, `g : Ω_c′ → A` and any map `u` on `Ω_c′`,
  `ent_c(f) + ent_c′(u) ≤ ent_(c×c′)((y, y′) ↦ (f(y) + g(y′), u(y′)))` (the *triangular law*).

Route. (a) (T1) Grading's kernel and block; the kernel's budget at zero depths with the empty
request, whose rebate is `0`, and Grading's monotonicity of tickets (`exact(0, f) ≤ exact(0, id)`).
(b) (T1) The merge clause for the context of the desks, with (e) for the entropy of the identity of a
product and the ticket bound at zero tickets. (c) (T1) Carrying along the identity composes; Dom with
the trivial spectator gives `H_y(f ∘ π) ≤ H_x(f)`. (d) The first claim and the claims on products,
families and entropy are T1; separation is T2, in the library's steps: for each frame, the elements
of the signal model whose projections vanish on every cell left of some negative level form a
subalgebra, and so do those whose projections also vanish on every positive cell (the product rule of
PressureLawsAndTaggedPackets §1.3); a subalgebra of the functions on a finite set contains every
function whose values it separates; forwardness and the hypothesis place the valuations needed in the
second subalgebra, and the ghost components of PressureLawsAndTaggedPackets §1.4 conclude. Pairs and
families follow with indicator functions of values of one coordinate; for the entropy, the image desk
of `(x, f)` has entropy `H_x(f)` and its world is quiet along the identity, so the quiet law of Probing
gives `0`. (e) (T1) From the laws empty, monotone, ready, convex, product and the bound by `ent`: a
convex function of a shift that is bounded above is constant, and the product law with one test zero
gives the triangular law. (OAI26lib: Protocols/Desk.lean, Reveal, merge_pair, merge_pi; Protocols/Holds.lean;
DeskTheory/Core.lean; DeskTheory/Vanish.lean, vanish_of_sep, Vanish.H_zero; Flow/Motion.lean.)

*Needs:* PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9, 2.2, 2.3 and 2.9.

### 0.3 Batches from images and reveals; sealed batches

Assume Grading; let `I`, `J` be finite nonempty sets and `f : α → I → 𝒪_K`.

- (a) For a batch `y`, `Out(x, f, E, H; y)` means: each lane of `y` has some `i ∈ I` such that `x`
  carries `f(·)(i)` into the coordinate of the signal of `y` at that lane; each value of the signal of
  `y` is a value of `f`; `e(y) = E`; and `h(y) ≤ H`. `Copy(x′, y)` is `Out` of the desk and signal of a
  batch `x′` with `E = e(x′)` and `H = h(x′)`. Under WAPI, for `K` Galois, `Out(x, f, E, H; y)` and
  `PowerTag(κ, b, m, x, f(·)(i))` for every `i` make `y` tagged `(κ, b, m)`; `Out` and `Cube(w)` of
  every value of `f` give `Cube(w)` of `y`.
- (b) *Spread.* For a batch `x` and a bijection from `I` onto (lanes of `x`) × `J`, a merge of `#J`
  copies of the desk of `x`, with the signal read through the bijection, is a batch `y` with lanes `I`
  and `Copy(x, y)`.
- (c) *Image.* The desk `x` and `f` give a batch `y` with lanes `I`, `Out(x, f, H_x(f)/#I, ht_x/#I; y)`,
  `Carries(x, f; y, signal of y)` and every signal value of the form `f(a)`. A reveal `(k, r)` of `f` on
  `x` and `ε > 0` give a batch `y`, with lanes the product of the index set of a block and `I`, and
  `Out(x, f, H_x(f)/#I, r/#I + ε; y)`.
- (d) Under harvest, for `K` Galois, every batch tagged `(κ, b, m)` has `excess(b, m) ≥ 0`.
  `Mark(κ, b, m, x, ·)` is closed under sums, differences and passage to `c ⊆ b`, and holds for
  vanishing maps. Under WAPI and the pressure laws, for `K` Galois: marks pass along `Holds(x, y, π)`
  from `X` to `X ∘ π`, and from `X` on `x` and `Y` on `y` to `join(X, Y)` on a merge of `x` and `y`;
  `Mark(κ, b, m, x, X)` and `Cubic(w, X)` give a batch `y` sealed `(κ, b, m, w)` with
  `#N·e(y) = H_x(X)` and `#N·h(y) ≤ ht_x`; and, for a reveal `(k, r)` of `X` and `ε > 0`, one with
  `#N·e(y) = H_x(X)` and `#N·h(y) ≤ r + ε` (for a given reveal this clause uses WAPI and `K` Galois
  only). Under WAPI and harvest, for `K` Galois, `(mμ_b/n_K)·H_x(X) ≤ r` for every reveal `(k, r)` of
  `X` with `Mark(κ, b, m, x, X)`.
- (e) For a batch `y` with lanes `N`, `#N·excess_y(b, m) = ht_y − (mμ_b/n_K)·e_y`; `Copy(x, y)` gives
  `excess_y(b, m) ≤ excess_x(b, m)`.

Route (T1). (a) 0.1(b) lane by lane; cubes are conditions on values. (b) 0.2(b): entropy `#J·e_x`
and height at most `#J·ht_x` over `#J` times the lanes. (c) Grading's image desk; for the reveal, the
block: a desk on maps from its index set to `range f`, with entropy `#B·H_x(f)`, height at most
`#B(r + ε′)` and a carry from each copy. (d) Harvest (PressureLawsAndTaggedPackets §2.6) with the
single entry (identity, `b`, `m`), in its clause for a Galois field mapped into the field of the
setup, gives `(mμ_b/n_K)·H_x(signal) ≤ ht_x`, and `H_x(signal) = e_x` for an injective signal; the
batches of (c); `ε → 0` for the last claim. (e) The definitions. (OAI26lib: Protocols/Batches.lean, Out,
Copy, spread, Desk.image_batch, Reveal.out, Tagged.harvest; Protocols/Sealed.lean, Mark, Sealed, batch,
harvest.)

*Needs:* §§0.1 and 0.2; PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5 and 2.6.

### 0.4 Chests

- (a) Under the pressure laws, `H_x(f) ≤ log#A` for `f : α → A` with `A` finite, and
  `H_x(f) ≤ #N·log#s` for `f : α → N → A` with all values in a finite set `s`.
- (b) *Lattice points in boxes.* For `c`, `s`, `w : Arch K → ℝ` put
  `box(c, s) = {y ∈ 𝒪_K : abs(har_σ(y) − c_σ) ≤ s_σ/2 for all σ}`. If `box(c, s)` is nonempty and
  `s_σ + 2r_K ≤ e^(w_σ)` for all `σ`, then `log#box(c, s) ≤ Σ_σ w_σ − n_K R_K/2`; if
  `e^(w_σ) + 2r_K ≤ s_σ` for all `σ`, then `box(c, s)` is nonempty and
  `Σ_σ w_σ − n_K R_K/2 ≤ log#box(c, s)`. Every `c ∈ ℝ^(Arch K)` has some `y ∈ 𝒪_K` with
  `abs(har_σ(y) − c_σ) ≤ r_K` for all `σ`. The *chest* `chest(K, w)` is the set of `y ∈ 𝒪_K` with
  `Cube(w)`; if `4r_K ≤ e^w`, it is nonempty and
  `abs(log#chest(K, w) − n_K(w − R_K/2)) ≤ n_K·4r_K/e^w`.
- (c) Under the pressure laws, `Cubic(w, X)` and `4r_K ≤ e^w` give
  `H_x(X) ≤ #N·n_K(w − R_K/2 + 4r_K/e^w)`. Cubic is stable under composition with a map, increase of
  the width and negation; `Cubic(u, X)`, `Cubic(v, Y)` and `e^u + e^v ≤ e^w` give `Cubic(w, X + Y)` and
  `Cubic(w, join(X, Y))`.
- (d) Under the pressure laws, every finite nonempty `s ⊆ 𝒪_K` and finite nonempty `N` carry a batch
  `(x, X)` with lanes `N`, values in `s`, `e_x = #N·log#s` and `ht_x = 0` (a *full batch* on `s`); for
  `s = chest(K, w)` with `4r_K ≤ e^w` it has `Cubic(w, X)`.

Route (T1). (a) `H_x(f) ≤ rangeLog f` (PressureLawsAndTaggedPackets §1.8), and `f` factors through
`s^N`. (b) The tiling of PressureLawsAndTaggedPackets §2.12 is a fundamental domain `T` of the
Hartley lattice of `𝒪_K`, of volume `abs(d_K)^(1/2)`, inside the sup-ball of radius `r_K`. The
translates `T + y` with `y ∈ box(c, s)` are disjoint and lie in the box of sides `s_σ + 2r_K`; the
translates that meet the box of sides `e^(w_σ)` about `c` cover it and have `y ∈ box(c, s)`; compare
volumes (Mathlib `MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_mono`). For the
rounding, `c − y ∈ T` for some lattice point `y`. For chests, take `c = 0` and `s_σ = e^w` at the
widths `w ± 4r_K/e^w`: `(e^w − 2r_K)(1 + 4r_K/e^w) ≥ e^w` when `4r_K ≤ e^w`, and `1 + z ≤ e^z`. (c) (a),
(b) and the triangle inequality for `har_σ`. (d) Grading's fresh desk on `s^N`. (OAI26lib:
Protocols/Chest.lean, alphabet_cap, chest, chest_exp, cap, full; Analytic/Box.lean.)

*Needs:* §0.2; PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5 and 2.12; Mathlib
`MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_mono`, `Real.add_one_le_exp`.

**Checks.**

- For `K = ℚ`, `har(y) = y` and `R_ℚ = 0`, so `chest(ℚ, w)` is the set of integers with
  `abs(y) ≤ e^w/2`. At `e^w = 100` it has `101` elements and `log 101 − log 100 ≈ 0.00995`, within
  `4r_ℚ/100 ≥ 0.04`. With the cube read as `abs(har_σ) ≤ e^w` instead of `e^w/2`, the count would be
  `201` and `log 201 − log 100 ≈ 0.698`, outside the bound: the half in the cube is the convention.

### 0.5 Cold costs, stamps and tapes

Assume the pressure laws.

- (a) `cold_x(0) = 0`; `cold_x` is monotone; `cold_x(t + exact(d, f)) ≤ cold_x(t) + d·H_x(f)` for
  `d ≥ 0`, and the same for finite sums; for a merge `x` of a context `c`, `cold_x(t) = Q_c(none, 0, t)`;
  for a merge `z` of `x` and `y`, `cold_z(t ∘ pr₂) = cold_y(t)`. For a reveal `(k, r)` of `f` on `x`, a
  ticket `t` and `d : Arch F → [0, ∞)`, `liquid_k(t) + r + postage(d)·H_x(f) ≤ liquid_x(t + stamp(d, f))`.
- (b) A *shot* of `f` is a desk `x′` with a reveal of `f` on it; its entropy `e(S) = H_x′(f)` and price
  `r(S)` are those of the reveal. For maps `f_i : α → W_i` (`i ∈ I`) and a finite `s ⊆ I`, a *tape* of
  `(x, s, f)` is: a shot `S_i` of every `f_i` with `Holds(x, x′_i, id)`, and a desk `k` with
  `Holds(x, k, id)` and `Vanish_k(f_i)` for `i ∈ s`, such that `e_k + Σ_(i∈s) e(S_i) = e_x`,
  `ht_k + Σ_(i∈s) r(S_i) ≤ ht_x`,
  `liquid_k(t) + Σ_(i∈s) postage(d_i)·e(S_i) ≤ liquid_x(t + Σ_(i∈s) stamp(d_i, f_i))` for tickets `t`
  and `d_i ≥ 0`, and `cold_k(t) + Σ_(i∈s) d_i·e(S_i) ≤ cold_x(t + Σ_(i∈s) exact(d_i, f_i))` for exact
  `t` and `d_i ≥ 0`. Every `(x, s, f)` has a tape.

Route (T1). (a) 0.2(e) and the merge law with a spectator; the stamped bound is the kernel's budget
with the empty request. (b) Induction on `s`: reveal the next `f_i` on the desk of the previous step; the kernel's
entropy clause, budget, stamped budget and subgradient add the new terms; Holds composes and carries
vanishing (0.2(c)). (OAI26lib: Protocols/Tariff.lean, cold, cold_add, cold_merge, cold_snd, stamp_budget;
Protocols/Tape.lean, Shot, Tape, make.)

*Needs:* §0.2; PressureLawsAndTaggedPackets §§1.8, 2.3 and 2.5.

### 0.6 Receipts and refundable mail

Assume the pressure laws.

- (a) A *receipt* for `(x, mail, ticket, ρ)`, with `mail : α → A`, is a desk `k` and a real `income`
  with `Holds(x, k, id)`, `Vanish_k(mail)`, `e_k + income = e_x`, `ht_k + ρ·income ≤ liquid_x(ticket)`
  and `cold_k(t) + d·income ≤ cold_x(t + exact(d, mail))` for exact `t` and `d ≥ 0`; then
  `income ≤ H_x(mail)`. `Refundable(mail, ticket, ρ)` means that every desk `y` on `β` and `π : β → α`
  have a receipt for `(y, mail ∘ π, ticket ∘ π, ρ)`. It passes to `(mail ∘ π, ticket ∘ π, ρ)`;
  `Refundable(mail, 0, 0)` holds; and if maps `post_j : A → W_j` (`j ∈ J`, `J` finite) are jointly
  injective and `d_j : Arch F → [0, ∞)` have `postage(d_j) = ρ` and, for all `j` and `σ`, `d_j(σ) = 0`
  or `exact(d_j(σ), post_j ∘ mail) ≤ ticket_σ`, then `Refundable(mail, ticket, ρ)`.
- (b) If every desk `z` with `Carries(x, id; z, id)` and `Vanish_z(X)` has `e_z = 0`, then
  `H_x(X) = e_x`; in particular `Vanish_x(R)` with `a ↦ (X(a), R(a))` injective gives `H_x(X) = e_x`.
  *Equip:* `Upgrade(x, y, π, c)`, `Refundable(mail, ticket, ρ)` on `α` and sensors `s_i : α → V`
  (`I` finite) with `a ↦ (mail(a), (s_i(a))_i)` injective give `Refundable(mail ∘ π, ticket ∘ π, ρ)`,
  and `Vanish_z(q)` for every desk `z` and map `q` with `Carries(y, id; z, q)`, `Vanish_z(mail ∘ π ∘ q)`
  and `Vanish_z(s_i ∘ π ∘ q)` for all `i`. *Cold cap:* for `D`, `u ≥ 0` and `d_i ≥ 0`, if
  `u·H_x(mail) ≤ M`, `u·H_x(X_i) ≤ v_i` and `t ≤ exact(D, mail) + Σ_i exact(d_i, X_i)`, then
  `u·cold_x(t) ≤ D·M + Σ_i d_i·v_i`.

Route (T1). (a) The cap is the cold clause at `t = 0`, `d = 1`; `Refundable(mail, 0, 0)`: the reveal of
`mail ∘ π`, with its entropy as income; the assembly: a tape of the messages `post_j ∘ mail ∘ π`, whose
desk kills the joint message and hence `mail ∘ π` (0.2(d)); the stamped clause and Grading's
monotonicity of tickets give the refund, and the tape's cold clause at equal depths gives the cold
clause. (b) The kernel of the reveal of `X` has entropy `0 = e_x − H_x(X)`; for `R`,
`H_x(X) ≥ H_x((X, R)) − H_x(R) = e_x` (0.2(d)–(e)); equip: (a) for the refund and the vanishing clause
of the upgrade with 0.2(d); cold cap: 0.5(a). (OAI26lib: Protocols/Parcel.lean, Receipt, Refundable,
assemble; Protocols/Ticketed.lean, full_signal, equip, cold_cap.)

*Needs:* §§0.2 and 0.5; PressureLawsAndTaggedPackets §§2.3, 2.5 and 2.9.

### 0.7 Docks

- (a) Under the pressure laws, `H_x((f_i)_i) ≤ Σ_i H_x(f_i)` for a finite family.
- (b) Under WAPI and the pressure laws, for `K` Galois, a finite index set `T`, maps
  `f_i : α → 𝒪_K` and bands `b_i` (`i ∈ T`), some desk `y` has `Dom(y, id; x, id)`,
  `Carries(x, id; y, id)`, `e_x ≤ e_y + Σ_(i∈T) ℓ_(b_i)` and `PowerTag(κ, b_i, 1, y, f_i)` for `i ∈ T`.
- (c) If moreover `f_i : α → N → 𝒪_K`, `b_(b_i) ≤ 2a_(b_i)` and `ε > 0`, then for
  `c_i = (a_(b_i), 2a_(b_i)e^δ)` with `δ = ε/(#T + 1)` (so `b_i ⊆ c_i`, `2a_(c_i) < b_(c_i)` and
  `ℓ_(c_i) = log 2 + δ`) some desk `y` has `Dom(y, id; x, id)`, `Carries(x, id; y, id)`,
  `e_x ≤ e_y + #N·(#T·log 2 + ε)` and `Mark(κ, c_i, 1, y, f_i)` for `i ∈ T`.

Route (T1). (a) 0.5(a) with unit depths. (b) Induction on `T` by the sensor clause of the pressure laws
(PressureLawsAndTaggedPackets §2.5; loss `e_x − e_y ≤ ℓ_b`), with 0.1(b) for the earlier tags along the
carry and for order-one tags. (c) (b) on `T × N` with the bands `c_i`: the loss is
`#T·#N·(log 2 + δ)` and `#T·δ ≤ ε`. (OAI26lib: Protocols/Dock.lean, joint_cap, dock, land.)

*Needs:* §§0.1 and 0.5; PressureLawsAndTaggedPackets §§2.1 and 2.5.

### 0.8 Independent sums, rigs and swaps

Assume the pressure laws; `A` is an abelian group.

- (a) For desks `x` on `α`, `y` on `β` and maps `X : α → A`, `Y : β → A`, `combine(x, X, y, Y)` is the
  entropy of `join(X, Y)` on the context of the two desks (PressureLawsAndTaggedPackets §1.7); it
  equals `H_z(join(X, Y))` for every merge `z` of `x` and `y`. It is symmetric and at least `H_x(X)`
  and `H_y(Y)`. *Ruzsa inequality:*
  `H_y(Y) + combine(x, X, z, Z) ≤ combine(x, X, y, Y) + combine(y, −Y, z, Z)` for a third desk `z` with
  `Z`. `Dom(x, X; y, Y)` gives `combine(x, X, z, Z) ≤ combine(y, Y, z, Z)`. `Vanish_z(V − U)` gives
  `H_z(U) ≤ H_z(V)`, so `Vanish_y(Y − U)` gives `combine(x, X, y, U) ≤ combine(x, X, y, Y)`.
- (b) A *rig* is a desk `y` on `β` with a map `Y : β → A`, a mail map on `β`, a ticket and a real `ρ`
  with `Refundable(mail, ticket, ρ)`, and sensors `s_i : β → V` (`i ∈ I`, `I` finite), such that every
  desk `z` with `Carries(y, id; z, π)`, `Vanish_z(mail ∘ π)` and `Vanish_z(s_i ∘ π)` for all `i` has
  `Vanish_z(π)` (the *clearing clause*). Its test is `test(D, d) = exact(D, mail) + Σ_i exact(d_i, s_i)`.
  A *standby* is a pair `(z, π)` with `Holds(y, z, π)` and `Vanish_z(mail ∘ π)`. By 0.6(b),
  `Upgrade(x, y, π, c)`, `Refundable(mail, ticket, ρ)` on `α` and sensors `s_i` on `α` with
  `a ↦ (mail(a), (s_i(a))_i)` injective make `y`, any `Y : β → A`, `mail ∘ π`, `ticket ∘ π`, `ρ` and
  `(s_i ∘ π)_i` a rig.
- (c) A *swap* of a batch `(x, X)` into a rig consists of a reveal of `join(X, Y)` on a merge of `x`
  and `y`, with kernel `k` and price `r`; a receipt for `(k, mail ∘ pr₂, ticket ∘ pr₂, ρ)`, with desk
  `k′` and income; and a tape of `k′`, all `i` and the maps `s_i ∘ pr₂`, with shots `S_i`. Swaps exist,
  and the desk of each shot with `pr₂` is a standby. *Balance:* the desk of the tape has entropy `0`,
  `combine(x, X, y, Y) + income + Σ_i e(S_i) = e_x + e_y` and `income ≤ H_y(mail)`. *Expense:*
  `r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket)`. *Paid:* for `h`, `D`, `d_i ≥ 0`,
  `h·combine(x, X, y, Y) + D·income + Σ_i d_i·e(S_i)` is at most the cold cost on the merge of
  `test(D, d) ∘ pr₂ + exact(h, join(X, Y))`, and, if `Free(y, test(D, d), Y, h)`
  (PressureLawsAndTaggedPackets §2.9), at most `cold_y(test(D, d)) + h·e_x`.

Route (T1). (a) The Ruzsa inequality: the triangular law of 0.2(e) on the context of `y` and the
context of `x` and `z` gives `H_y(Y) + combine(x, X, z, Z) ≤ ent((Y + X, X + Z))`; the injective map
`(p, q) ↦ (p, q − p)` and subadditivity (0.2(e)) bound this by
`combine(x, X, y, Y) + combine(y, −Y, z, Z)`. Domination is the spectator clause of Dom through the
merge identity; for vanishing, `H_z(U) ≤ H_z((V, V − U)) ≤ H_z(V)` by 0.2(d)–(e). (c) Existence by
0.2(a), 0.6(a) and 0.5(b); on the desk of the tape the mail and the sensors vanish, so `pr₂` vanishes
by the clearing clause, and `join(X, Y)` vanishes, so the injective pair `(X(a) + Y(b), b)` vanishes and
the entropy is `0` by 0.2(d); the balance adds the entropy clauses of the reveal, the receipt and the
tape; the expense adds the ticket bound of the kernel, the refund and the cost of the tape to
`liquid(ticket ∘ pr₂) ≤ ht_x + liquid_y(ticket)`; paid: the subgradient of the reveal, then the cold
clauses of the receipt and the tape; the free bound uses 0.5(a) and the Free clause along
`Carries(y, id; merge, pr₂)`. (OAI26lib: Protocols/Mixing.lean, join, combine, ruzsa, dom_left, via_add;
Protocols/Swap.lean, Rig, Rig.test, Rig.Standby, Swap, make, total, expense, paid, warm; Protocols/Ticketed.lean,
equip.)

*Needs:* §§0.2, 0.5 and 0.6; PressureLawsAndTaggedPackets §§1.7, 2.3, 2.5 and 2.9.

### 0.9 Bids

For a rig `g` (0.8(b)), reals `e₀`, `h₀ > 0` (units of entropy and height) and `D`, `sp ≥ 0`, a *bid*
of `g` at `(e₀, h₀, q, D, sp, E, C)` consists of reals `M`, `ω`, `v_i`, `p_i`, `r_i` with `h₀ρ = e₀ω`,
`ω ≤ sp`, `p_i ≤ D`, `e₀·H_y(mail) ≤ M`, `e₀·H_z(s_i ∘ π) ≤ v_i` for every standby `(z, π)`,
`M + Σ_i v_i ≤ e₀·e_y + E`, `h₀·liquid_y(ticket) ≤ ωM + Σ_i (r_i + p_i v_i) + C`, and either `q = D`, or
`q ≤ D`, `Free(y, test(D, (D − p_i)_i), Y, D − q)` and `e₀·cold_y(test(D, (D − p_i)_i)) ≤ DM + Σ_i (D − p_i)v_i`.
The *credit* of a shot `S` of `s_i ∘ π` on a standby is
`h₀·r(S) − p_i·e₀·e(S) − r_i + sp·(v_i − e₀·e(S))`; the bid is *settled* if every credit is `≥ 0`.

*Payout.* Under the pressure laws, for a swap of `(x, X)` into `g` and `Δ` with
`e₀·combine(x, X, y, Y) = e₀·e_x + Δ`: the losses
`M − e₀·income` and `v_i − e₀·e(S_i)` are `≥ 0` with sum at most `Δ + E`;
`Σ_i p_i(v_i − e₀·e(S_i)) ≤ qΔ + DE`; and
`h₀·r + Σ_i credit(S_i) ≤ h₀·ht_x + C + qΔ + DE + sp·(Δ + E)`, so
`h₀·r ≤ h₀·ht_x + C + qΔ + DE + sp·(Δ + E)` when the bid is settled.

Route (T1). Signs from `income ≤ H_y(mail)` and the standby bound; the sum from the balance of 0.8(c)
times `e₀` and the entropy clause. In the second alternative of the free clause, the free bound of
0.8(c) times `e₀`, the cold clause and `e₀·combine = e₀·e_x + Δ` give
`(D − q)Δ ≤ D·(mail loss) + Σ_i (D − p_i)·loss_i`; in the first, `(D − q)Δ = 0`. Hence
`Σ_i p_i·loss_i ≤ D·(sum of losses) − (D − q)Δ ≤ qΔ + DE`. The payout is the expense of 0.8(c) times
`h₀` with `h₀ρ = e₀ω`, the liquid clause and `ω ≤ sp`. (OAI26lib: Protocols/Bid.lean, Bid, credit, Settled,
payout, payout_settled.)

*Needs:* §0.8; PressureLawsAndTaggedPackets §§2.5 and 2.9.

### 0.10 Wings, flights, slim rigs and stains

- (a) A *wing* `t = (b, m, L, a)` is a band, an order and reals with `Scale(m, L, a)` and `Fit(a, b)`
  (PressureLawsAndTaggedPackets §2.9). Its *high band* is `high(t) = L·b`, its prices are
  `p_t = aμ_b` and `q_t = rate(m, L, a, b) = (m/L)p_t`. Then `0 < q_t ≤ p_t ≤ 2`,
  `ℓ_b ≤ 2p_t ≤ 4ℓ_b`, `b_b ≤ 2a_b`, the high band has ratio at most `2`, `ℓ_high = ℓ_b` and
  `a·m·μ_high = q_t`. Its *low wing* is `(b, 1, 1, a)`, with `q = p` and high band `b`. For a batch `x`
  over `K`: `e_t(x) = e(x)/(n_K L)`, `h_t(x) = a·h(x)/L`,
  `cost_t(x) = h_t(x) − q_t·e_t(x) = a·excess_x(high, m)/L`,
  `fuel_t(w) = (w − R_K/2 − mℓ_b/n_K)/L` and `deficit_t(w, x) = fuel_t(w) − e_t(x)`. The batch *flies*
  on `t` at `w` if it is sealed `(κ, high(t), m, w)`, and `lot_t(w)` is the set of pairs
  `(cost_t(x), deficit_t(w, x))` of the batches flying at `w`. `Copy(x, y)` gives `e_t(y) = e_t(x)` and
  `cost_t(y) ≤ cost_t(x)`; `w/L − R_K/2 − 1 ≤ fuel_t(w) ≤ w/L`; under Grading and harvest, for `K`
  Galois, flying batches have cost `≥ 0`. For a lane set `N`, `eu_N = 1/(#N·n_K L)` and
  `hu_N = a/(#N·L)` satisfy `eu_N·e_x = e_t(x)` and `hu_N·ht_x = h_t(x)` for a batch `x` with lanes `N`.
- (b) Under WAPI, for `K` Galois: `Mark(κ, high, m, x, X)`, `Cubic(w, X)`, a reveal `(k, r)` of `X`
  and `ε > 0` give a batch `y` flying at `w` with `e_t(y) = eu_N·H_x(X)` and
  `h_t(y) ≤ hu_N·r + ε`. For a batch `x` with lanes `N` and a rig `g` with `A = (N → 𝒪_K)` put
  `gain(x, g) = eu_N·combine(x, X, y, Y) − e_t(x)`; under the pressure laws it is `≥ 0`, and
  `eu_N·H_y(Y) ≤ e_t(x) + gain(x, g)`. *Flight:* under WAPI and the pressure laws, for `K` Galois, if
  `x` flies at `w`, a swap of `x` into `g` has shots `S_i`, `g` has a bid at
  `(eu_N, hu_N, q′, D, sp, E, C)`, `Mark(κ, high, m, y, Y)`, `Cubic(v, Y)`, `e^w + e^v ≤ e^(w′)` and
  `ε > 0`, then some `z` flies at `w′` with `e_t(z) = e_t(x) + gain(x, g)` and
  `cost_t(z) + Σ_i credit(S_i) ≤ cost_t(x) + C + (q′ − q_t)·gain(x, g) + DE + sp·(gain(x, g) + E) + ε`.
- (c) `Slim(g, v, H)` means: some desk `z` with `Dom(z, id; y, id)` and `S : β → N → 𝒪_K` have
  `Vanish_z(Y − S)`, `Cubic(v, S)` and `H ≤ H_z(S)`. Under the pressure laws it gives `H ≤ H_y(Y)`,
  and for batches `x`, `u` with lanes `N`, `Cubic(v′)` of the signal of `u`, `e^v + e^(v′) ≤ e^(V′)`
  and `4r_K ≤ e^(V′)`:
  `H + combine(x, u) ≤ combine(x, g) + #N·n_K(V′ − R_K/2 + 4r_K/e^(V′))`, where `combine(x, g)` is
  `combine(x, X, y, Y)` and `combine(x, u)` that of the two batches. *Clip:* under WAPI and the
  pressure laws, for `K` Galois, if `x` flies at `w`, `Slim(g, v, H)`, `e^v + e^(v′) ≤ e^(V′)` and
  `4r_K ≤ e^(v′)`, some `y` flies at `v′` with `h_t(y) ≤ h_t(x)` and
  `deficit_t(v′, y) ≤ gain(x, g) + fuel_t(V′) − eu_N·H + (4r_K/e^(V′) + 4r_K/e^(v′))/L`.
- (d) *Stain:* under WAPI and the pressure laws, for `K` Galois, batches `v` and `x` with lanes `N`
  and `Mark(κ, b, m)` of the signal of `x`, some batch `y` with lanes `N` has `Mark(κ, b, m)` of its
  signal, `Carries(v, signal; y, signal)`, every value of its signal a value of the signal of `v`,
  `e_y = e_x + e_v − combine(x, v)` (desk entropies) and `ht_y ≤ ht_x + ht_v`.

Route (T1). (a) For every band `a_bμ_b ≤ ℓ_b ≤ b_bμ_b` (`1 − 1/y ≤ log y ≤ y − 1` at `y = b_b/a_b`,
Mathlib `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`); with Fit,
`p_t ≤ a/a_b ≤ 2`, `p_t ≤ 2a_bμ_b ≤ 2ℓ_b` and `ℓ_b ≤ b_bμ_b ≤ 2aμ_b = 2p_t`; `0 < m/L ≤ 1`;
`μ_(L·b) = μ_b/L` and `ℓ_(L·b) = ℓ_b`; for the fuel, `R_K ≥ 0`, `L ≥ 1` and `ℓ_b ≤ log 1.7 ≤ 1`; harvest
by 0.3(d). (b) 0.3(d) with `ε/hu_N`; the flight: (b) for the reveal of the join inside the swap, with
marks joined (0.3(d)) and cubes added (0.4(c)); then the payout of 0.9 with `e₀ = eu_N`, `h₀ = hu_N`,
`Δ = gain`. (c) The income bound by 0.8(a) and Dom; the gap by the Ruzsa inequality of 0.8(a) through
the slim desk, the slim vanishing and domination, and 0.4(c) for `−S` joined with `u`; the clip: the
full chest batch at `v′` (0.4(d)) stained by `x` (d), with 0.4(b) for the size of the chest and the gap
times `eu_N`. (d) Reveal the join on a merge of `x` and `v`; on the kernel the second coordinate has
full entropy (0.6(b)); its mark is that of the vanishing join minus the mark of `x` (0.3(d)); then the
image batch (0.3(c)). (OAI26lib: Protocols/Wings.lean, Wing, Wing.high, Wing.p, Wing.q, Wing.low;
Protocols/Flying.lean, Wing.eu, Wing.hu, Wing.fuel, Wing.e, Wing.h, Wing.cost, Wing.deficit, Wing.Fly,
Wing.lot, cash_out; Protocols/Flight.lean, gain, step, Slim, gap, Wing.clip; Protocols/Staining.lean, stain.)

*Needs:* §§0.1, 0.2, 0.3, 0.4, 0.6, 0.8 and 0.9; PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6
and 2.9; Mathlib `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`.

**Checks.**

- The wing `t = ((1, 1.5), 1, 1, 1)` has `p_t = q_t = 1 − 1/1.5 = 1/3` and `ℓ_b = log 1.5 ≈ 0.405`, and
  `ℓ_b ≤ 2p_t ≈ 0.667 ≤ 4ℓ_b ≈ 1.622`. With `m = 3`, `L = 4`, `a = 1` and band `(1, 1.5)`,
  `q_t = (3/4)(1/3) = 1/4` while `p_t = 1/3`: the two prices differ exactly when `m < L`, and
  `a·m·μ_high = 1·3·(1/3)/4 = 1/4 = q_t` (`μ_high = μ_b/L`).
- `cost_t = a·excess(high, m)/L`: a plausible variant with `excess(b, m)` of the low band would carry
  `μ_b` in place of `μ_b/L` and differ by the factor `L` in the entropy term.
- The cost bound of (a) needs the flow laws, which Grading contains and harvest does not. Take a setup
  over `ℚ` whose flow breaks them: one desk `x` on a single letter, with liquid `0` and cost `5` for
  the exact read of the identity at depth `1` and `0` for every other test. Harvest holds (every
  `H_x(f)` with `f` valued in `J → 𝒪_ℚ` is `0`), but `e_x = 5`. The batch with one lane and the zero
  signal flies on every wing at every width, and on `((1, 1.5), 3, 4, 1)`, where `μ_high = 1/12`, its
  cost is `(1/4)·(0 − 3·(1/12)·5) = −0.3125 < 0`. Under the flow laws an injective signal has the
  entropy of the identity, which this flow violates (`0 ≠ 5`).

### 0.11 The radix register and the descent of widths

- (a) Let `n ≥ 2`, `k ≥ 1` and `f : {0, …, k − 1} → 𝒪_K`, and fix a rounding map
  `approx : ℝ^(Arch K) → 𝒪_K` with `abs(har_σ(approx(c)) − c_σ) ≤ r_K` for all `c` and `σ` (one exists
  by 0.4(b)). Put `roll(0) = 0`, `roll(i + 1) = n·roll(i) + f(i)`, `mirror_i(y)_σ = har_σ(y)·n^(i−k)` and
  `digit_i = roll(i) − approx(mirror_i(roll(k)))`. Then `roll(k)` and the digits determine `f`. If every
  `f(i)` lies in `Cube(w)`: `abs(har_σ(roll(i)) − mirror_i(roll(k))_σ) ≤ e^w/(2(n − 1))` for `i ≤ k`;
  `roll(k)` lies in `Cube(w + k log n)`; and if `e^w/(n − 1) + 2r_K ≤ e^v`, every digit lies in
  `Cube(v)`. For maps `f(i)` on a desk, marks of the family give power tags of each `roll(i)`, and, if
  `roll(k)` vanishes, marks of the digits. These hold for every rounding map.
- (b) *Descent.* Under the pressure laws, WAPI and harvest, for `K` Galois: a batch `x` sealed
  `(κ, b, m, w)`, `v ≤ w` and `4r_K ≤ e^v` give a batch `y` sealed `(κ, b, m, v)` with
  `excess_y(b, m) ≤ excess_x(b, m)` and `e(x) ≤ e(y) + n_K(w − v + 4r_K/e^v + 3e^(v−w))`. For a wing
  `t`, `x` flying at `w` gives `y` flying at `v` with `cost_t(y) ≤ cost_t(x)` and
  `deficit_t(v, y) ≤ deficit_t(w, x) + (4r_K/e^v + 3e^(v−w))/L`.

Route. (a) (T1) Decoding: equal registers and equal digits give equal `roll(j)` for every `j ≤ k`, since
the rounded term depends on the register only, and then `f(j) = roll(j + 1) − n·roll(j)`; closeness by
downward induction, exact at `k`, the error plus `e^w/2` being divided by `n` at each step, with fixed
point `e^w/(2(n − 1))`; at `i = 0` it gives the cube of `roll(k)`; a digit lies within
`e^w/(2(n − 1)) + r_K ≤ e^v/2` of `0`; tags by 0.1(b). (b) (T2) The library's steps:
`n = ⌈e^w/(e^v − 2r_K)⌉ + 1` has `e^w/(n − 1) + 2r_K ≤ e^v` and
`log n ≤ w − v + 4r_K/e^v + 2e^(v−w)`; take `k > (w + 1)e^(w−v)` and spread `x` over `k` copies (0.3(b));
reveal the registers of the `k` copies of each lane; on the kernel the digits are tagged, cubic at `v`
and of entropy `e − H(register)` (0.6(b) and decoding); their image batch (0.3(d)); the excess by the
harvest bound for the reveal (0.3(d)); the entropy by 0.4(c) for the registers, divided by `k`. The
wing form divides by `n_K L`. (OAI26lib: Protocols/Cashbox.lean, roll, mirror, digit, decode, close;
Protocols/Shift.lean, radix, descend; Protocols/Flying.lean, Fly.descend.)

*Needs:* §§0.1, 0.2, 0.3, 0.4, 0.6 and 0.10; PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6 and 2.12.

**Checks.**

- `K = ℚ`, `n = 10`, `k = 2`, `f = (3, 4)`: `roll = (0, 3, 34)`; `mirror_1(34) = 3.4` and
  `mirror_0(34) = 0.34`; with rounding to the nearest integer, `digit_1 = 3 − 3 = 0` and
  `digit_0 = 0 − 0 = 0`, and `f(1) = roll(2) − 10·roll(1) = 4`, `f(0) = roll(1) − 10·roll(0) = 3`. The
  closeness bound at `e^w = 10` (the cube `abs(y) ≤ 5`) is `10/18 ≈ 0.556`, and
  `abs(3 − 3.4) = 0.4`, `abs(0 − 0.34) = 0.34` are within it.

### 0.12 The scalarised two-objective programme

- (a) For reals `k`, `g`, pairs `h`, `l`, `h′`, `l′` and a real `t`, `Exchange(k, g; h, l, h′, l′, t)`
  means `t ≥ 0`, `h′.x + l′.x ≤ h.x + l.x + g(1 + t)`, `h′.d ≤ l.d + k`, `h′.d ≤ h.d − t + k` and
  `l′.d ≤ l.d + t + k`. For families of sets of pairs `H(u)` and `J(v)`, `AtWidth(H, J, X, Θ)` means:
  (high) for some `D`, every `u ∈ [0, 1]` has `h.x ≥ 0` and `h.d ≥ −1` on `H(u)` and a member with
  `h.x ≤ 0` and `h.d ≤ D`; (low) every `v ∈ [0, 2]` has `l.x ≥ 0` and `l.d ≥ −1` on `J(v)` and a member
  with `l.x ≤ X` and `l.d ≤ Θ`; (exchange) for `u ∈ [0, 1]`, `v ∈ (u, 2]`, `h ∈ H(u)` and `l ∈ J(v)`
  there are `h′ ∈ H(u)`, `l′ ∈ J(v)` and `t` with `Exchange(Θ log(8/(v − u)), v − u; h, l, h′, l′, t)`.
  For a region `R`: `Seed(R, X, Θ)` means that for all large `w` some `J` has
  `AtWidth(u ↦ R(u, w), J, X, Θ)`; `Reach(R, x, d)` means that frequently some `u ∈ [0, 1]` and
  `h ∈ R(u, w)` have `h.x ≤ x` and `h.d ≤ d`; for `M`, `C ∈ ℝ` and `c : ℝ → ℝ`, `Hard(R, M, C, c)` means
  that for every `g ≥ C`, for all large `w`, every `u ∈ [0, 1]` and `h ∈ R(u, w)` have some `w′ ≥ w` and
  `h′ ∈ R(u, w′)` with `h′.d ≤ e^(−g)` and `h′.x ≤ h.x + Cg⁴(max(0, h.d) + e^(−g) + 1/M) + c(g)`; and
  `Soft(R, p, C)` means that for every `g ≥ C` and every `W`, for all large `w`, every `u ∈ [0, 1]` and
  `h ∈ R(u, w)` have `w′ ≥ W`, `h′ ∈ R(u, w′)`, `w″ ≥ W`, `h″ ∈ R(u, w″)` and `t` with
  `0 ≤ t ≤ h.d + e^(−g)`, `h′.d ≤ h.d − t + e^(−g)`, `h′.d ≤ Cg`, `h′.x ≤ h.x + e^(−g)(1 + t)`,
  `h″.d ≤ t + e^(−g)` and `h″.x ≤ h.x + Cpg`.
- (b) *Theorem.* (coarse) For every `C ≥ 1` there is `D ≥ 1` (the library's is `122C + 406C⁶`) such that
  for all large `t`, all `M ≥ e^(t/10)`, every region `R` and all `X`, `Θ` with `0 ≤ X ≤ Ct` and
  `1 ≤ Θ ≤ Ct`, `Seed(R, X, Θ)` and `Hard(R, M, C, g ↦ C(t + g))` give `Reach(R, Dt, e^(−10t))`. (sharp)
  For every `C ≥ 1` there is `D ≥ 1` such that for `M ≥ 1`, `0 < p ≤ 1`, every `R`, `X ≥ 0` and `Θ ≥ 1`,
  `Seed(R, X, Θ)`, `Hard(R, M, C, 0)` and `Soft(R, p, C)` give
  `Reach(R, X + D(p log(3/p) + g⁶/M), e^(−g))` for every `g ≥ 1`. The two clauses are
  `exists_reach_coarse` and `exists_reach_sharp`, on the carriers `Pair`, `Region`, `Exchange`,
  `AtWidth`, `Seed`, `Reach`, `Hard` and `Soft` of (a).
- (c) *Scalarisation.* A set `A` of pairs is *admissible* if it is nonempty with `h.x ≥ 0` and
  `h.d ≥ −1` on `A`; for `s ≥ 0` put `B_A(s) = inf_(h∈A) (h.x + s(h.d + 1))`: it is finite, `≥ 0`,
  nondecreasing in `s`, and at most `x + s(d + 1)` when a member has `h.x ≤ x` and `h.d ≤ d`. With
  `wd(Θ, z, s) = 3Θs(log(8/(zs)) + 4)` and `margin_A(s) = (1 − z)(B_A(s) − wd(Θ, z, s))`: if
  `0 < z < 1`, `0 < s ≤ 1`, `Θ ≥ 1`, `A` and `T` are admissible and every `h ∈ A`, `l ∈ T` admit
  `h′ ∈ A`, `l′ ∈ T` and `t` with `Exchange(Θ log(8/(zs)), zs; h, l, h′, l′, t)`, then
  `margin_A(2s) − margin_A(s) ≤ B_T(2(1 − z)s) − B_T((1 − z)s)`. *Width lemma:* `AtWidth(H, J, X, Θ)`,
  `Θ ≥ 1`, `X ≥ 0` and `z = 1/n` with `n ≥ 2` give `u ∈ [0, 1]` and `h ∈ H(u)` with `h.x ≤ Y` and
  `h.d ≤ Y/z²`, where `Y = X + 100z(X + Θ)`. So `Seed(R, X, Θ)` gives `Reach(R, Y, Y/z²)` and, for
  `p > 0`, `Reach(R, X + p, d)` for some `d`; and `Reach(R, x, d)` with `Seed(R, X, Θ)` gives `d ≥ −1`.

Route. (c) The exchange inequality (T1). For an exchange,
`h′.x + 2s(h′.d + 1) + l′.x + (1 − z)s(l′.d + 1) ≤ h.x + s(h.d + 1) + l.x + (2 − z)s(l.d + 1) + zs + 3sk`
(add the cost clause, `s` times the copy and high-shift clauses and `(1 − z)s` times the low-shift
clause, and use `(3 − z)sk ≤ 3sk` for `k ≥ 0`); since `wd(2s) − wd(s) ≥ zs + 3sΘ log(8/(zs))`, the
infimum over `h ∈ A` gives `B_A(2s) + B_T((1 − z)s) ≤ B_A(s) + l.x + (2 − z)s(l.d + 1) + wd(2s) − wd(s)`
for every `l ∈ T`. Multiply by `1 − z` and add `z` times `B_T((1 − z)s) ≤ l.x + (1 − z)s(l.d + 1)`:
the objective `l.x + s(l.d + 1)` is affine in `s` and `(1 − z)(2 − z)s + z(1 − z)s = 2(1 − z)s`, so the
right side becomes `l.x + 2(1 − z)s(l.d + 1)` (the concavity of `B_T` between `(1 − z)s` and
`(2 − z)s`), and the infimum over `l ∈ T` gives the inequality. The width lemma (T2), in the
library's steps: by contradiction on a dyadic grid of parameters, with the scales `s_i = z²2^(i−N)`
and the points `u_j = z·s_0·j`; the sum of margins over the grid minus the sum of the `B` of the low
sets decreases from scale to scale by the exchange inequality, which bounds the margin at `z²`. (b) coarse
(T1): a hard step turns `Reach(x, d)` with `d ≥ 0` and `1 ≤ C ≤ g` into
`Reach(x + Cg⁴(d + e^(−g) + 1/M) + c(g), e^(−g))`; the width lemma at `n = 2` gives
`Reach(101Ct, 404Ct)`, and hard steps at `g = C`, `t^(1/4)` and `10t` end at deficit `e^(−10t)` and
cost `(122C + 406C⁶)t`. (b) sharp (T2), the library's steps: soft steps at `g = 5y` for `y` descending
to `G = 2A log(3/p)` (with `e^(−G) ≤ p`) bring the deficit to `5CG` at cost `X + 3p`; a clip at the
near-infimal deficit gives `Reach(X + (4 + 10CG)p, e^(−2G))`; hard steps at `g = 2(y + 1)`, `y ≥ G`,
with the potential `X − 2e^(−y) + 16y⁶/M`, reach deficit `e^(−g)` at added cost `2e^(−G) + 16g⁶/M`; the
library's `D` is `16 + 20CA`. The lower envelope `B_A` is a weighted-sum infimum of the two
objectives; the argument is an exchange inequality, telescoping and steps, not linear programming
duality. (OAI26lib: Sharp/LP.lean, Pair, Region, Exchange, AtWidth, Seed, Reach, Hard, Soft,
Solution; Sharp/LP/Exchange.lean, Sharp/LP/Reach.lean; the width lemma Sharp/LP/Seed.lean,
Integral.width, Seed.integrate, Seed.precise; Sharp/LP/Coarse.lean, Sharp/LP/Iterate.lean;
the theorem Sharp/LP/Solution.lean, solution. Proved in the formal library.)

*Needs:* Mathlib `Real.exp`, `Real.log`, `Filter.atTop`, `Filter.Frequently`, `sInf`.

**Checks.**

- A region with one constant pair `R(u, w) = {(0, 0)}` satisfies `Reach(R, 0, 0)` and
  `Hard(R, M, C, c)` for `C ≥ 0`, `M > 0` and every `c ≥ 0` (take `h′ = h`: `0 ≤ e^(−g)` and
  `0 ≤ Cg⁴(e^(−g) + 1/M) + c(g)`), but not `Reach(R, x, d)` for any `d < 0`: reach is not vacuous.
  It also satisfies `Seed(R, X, Θ)` for `X ≥ 0` and `Θ ≥ 0`, with every low set `{(0, 0)}` and `t = 0`
  (the cost clause reads `0 ≤ v − u` and the slack `Θ log(8/(v − u))` is `≥ 0` because `v − u ≤ 2`),
  and `Soft(R, p, C)` for `C`, `p ≥ 0` (take `h′ = h″ = h` and `t = 0`), so the hypotheses of (b) can
  all hold at once.
- At `s = 0`, `B_A(0) = inf h.x`; for `A = {(0, 0), (1, −1)}`, `B_A(s) = min(s, 1)`, nondecreasing and
  concave in `s`, as an infimum of affine functions.

### 0.13 Order-one Gaussian batches, band costs and the floor

- (a) Under the pressure laws and Gaussian coupons (PressureLawsAndTaggedPackets §2.8), for `g ≥ 10`
  and all large `v`, every band `b` with `b_b ≤ 2a_b` has a batch `x` sealed `(κ, b, 1, v + g + 1)` with
  `e(x) ≥ vol_K(v) − ℓ_b − 5n_K e^(−g)` and `h(x) ≤ feeG_b(v) + 100e^(−g)/a_b`. For a wing `t` with band
  `b`, such a batch has `cost_low(x) ≤ a·target_K(b) + 210e^(−g)` and
  `deficit_low(v + g + 1, x) ≤ g + 2`, `low` being the low wing of `t`.
- (b) For a band `b` with `b_b ≤ 2a_b`: `edge(b) ≤ μ_b(1 + log(1/(a_bμ_b)))/2`, `ℓ_b ≤ 1`,
  `target_K(b) ≤ μ_b(R_K/2 + 2 log(3/(a_bμ_b)))` and `a_b·target_K(b) ≤ R_K/2 + 10`; for a wing `t`
  with band `b` and `0 < p₀ ≤ min(1, p_t)`, `a·target_K(b) ≤ p_t(R_K/2 + 4 log(3/p₀))`.
- (c) *Floor.* For `m ∈ ℕ`, `T ≥ 0` with `Caps(κ, m, T)` (PressureLawsAndTaggedPackets §2.11) and
  `ε > 0`, for all large `w` every wing of order `m` and every batch flying on it at `w` have deficit
  at least `−ε`. Under destruction, for `K` Galois, such a `T` exists for every `m`, and with Grading
  and harvest, for all large `w`, every pair of the lot at `w` of a wing of order `m` has `h.x ≥ 0`
  and `h.d ≥ −1`. Under the pressure laws, every wing has at every `w` a pair in its lot with
  `h.x ≤ 0` and `h.d ≤ w/L`. For every `ε > 0`, `4r_K/e^w ≤ ε` for all large `w`.

Route (T1). (a) The coupons of Gaussian with one band, width `v`, constant precision `g`, `span(g)`
lanes, zero centres and one message: the alphabet bound gives the entropy, the ticket bound at depth
`1` with constant forecasts the height, the alphabet's bound `abs(har_σ) ≤ e^(v+g)` the cube, and the
tags are order-one marks by 0.1(b); then `feeG_b(v) − μ_b(vol_K(v) − ℓ_b)/n_K = target_K(b)`,
`a·100/a_b ≤ 200` and `p·5e^(−g) ≤ 10e^(−g)`. (b) The edge bound reduces to
`b_b⁻¹ log(b_b/a_b) ≤ μ_b`, which is `log y ≤ y − 1` at `y = b_b/a_b`; the target bound uses
`a_bμ_b ≤ ℓ_b ≤ 1`, `wt_K ℓ_b ≤ 1`, `γ > 0` and `3/2 ≤ 2 log 3`; then `p′ log(3/p′) ≤ 3 − p′` for
`p′ = a_bμ_b ≤ 1`; for a wing, `a_bμ_b ≥ p_t/2 ≥ p₀/2`. (c) The cube clause of Caps with
`ℓ_high = ℓ_b` gives `deficit ≥ −Te^(−w)/L`; cost by 0.10(a); the zero pair from Grading's fresh desk
on one point with the zero signal; the last claim since `e^w → ∞`. (OAI26lib: Protocols/Single.lean, single,
low_cost, low_deficit; Protocols/BandCost.lean, edge, ell_one, target, coarse_target, Wing.target;
Protocols/Floor.lean, debit, floor, bounds, zero.)

*Needs:* §§0.1, 0.3, 0.4 and 0.10; PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.8 and 2.11.

**Checks.**

- At `b = (1, 3/2)` and `K = ℚ(i)`: `edge(b) ≈ 0.318257` against the bound
  `(1/3)(1 + log 3)/2 ≈ 0.349768`; `target_K(b) ≈ 0.098844` against `(1/3)(log 2/2 + 2 log 9) ≈ 1.580`;
  and `a_b·target_K(b) ≈ 0.0988 ≤ log 2/2 + 10`.

### 0.14 Kites and the seed exchange

Assume the pressure laws.

- (a) A wing is *narrow* if `a_b = a` and `b_b ≤ (3/2)a`; then `p_t = 1 − a/b_b ≤ 1/3`. For a band `b`
  with `b_b ≤ (3/2)a_b`, `m > 0` and a power of two `L` with `m ≤ L ≤ 2m`, some narrow wing has order
  `m`, this `L` and high band `b`. A *kite* `k` is a narrow wing (its *base*, with price `p`) and a real
  `r` with `0 < r ≤ p/10000`. Put `drift(u) = a·r·min(max(u, 0), 2)`; `wing_k(u)` is the base with band
  `(a − drift(u), b_b + drift(u))`, which fits; `wing_k(0)` is the base, the bands grow with `u`, and for
  `0 ≤ u ≤ v ≤ 2` both ends move by `r(v − u)a` and `0 ≤ p(wing_k(v)) − p(wing_k(u)) ≤ 8r(v − u)`, so
  `p ≤ p(wing_k(u)) ≤ p + 16r` and `q(wing_k(u)) ≤ 2p` for `u ∈ [0, 2]`. The *region* of the kite is
  `region_k(u, w) = lot_(wing_k(u))(w)`. A batch flying at `w` on any wing, with `4r_K ≤ e^w`, has
  `e_t(x) ≤ (w + 1)/L`. *Fold:* for `u ∈ [0, 1]`, a batch flying at `w` on `wing_k(u)`, with
  `4r_K ≤ e^w`, flies on the base with `cost_base ≤ cost_u + 16r(w + 1)` and
  `deficit_base ≤ deficit_u + 4r`.
- (b) For wings `t`, `s` with the same `a`, `m` and `L`, `Gap(t, s, ε)` means `0 < ε ≤ 1`,
  `a_(b_s) + εa ≤ a_(b_t)`, `b_(b_t) + εa ≤ b_(b_s)` and `p_s − p_t ≤ 8ε`; then `q_s + ε − q_t ≤ 9ε`. Put
  `delay(t, D, ε) = D log(2L/ε)`. In a kite, `0 ≤ u < v ≤ 2` gives
  `Gap(wing_k(u), wing_k(v), r(v − u))`.
- (c) *Seeder.* Under WAPI, for `K` Galois, let `Gap(t, s, ε)`, `SeedGate(D)` for `κ`
  (PressureLawsAndTaggedPackets §2.9), `v ≥ 0`, `z` a batch with lanes `N × {0, …, L − 1}` flying for
  the low wing of `s` at `v`, and `f` a batch with the same lanes and `Cubic(v)`. There are `y` on `β`,
  `π` from `β` to the product of the letters of `z` and `f`, and `Y : β → N → 𝒪_K` with
  `Upgrade(merge of z and f, y, π, #N·L·ε)`, `Mark(κ, high(t), m, y, Y)`,
  `Cubic(Lv + L·delay(t, D, ε), Y)`,
  `Free(y, exact(10, f ∘ pr₂ ∘ π) + exact(10 − p_s, z ∘ pr₁ ∘ π), Y, 10 − (q_s + ε))`, and `e_k = 0` for
  every `k` with `Carries(y, id; k, id)`, `Vanish_k((z ∘ pr₁ − f ∘ pr₂) ∘ π)` and `Vanish_k(Y)`. Its rig
  (0.8(b)) has the filler `f` as mail, refundable at rate `0` with ticket `0`, and the low batch as
  only sensor; if `ht_f = 0` it carries the bid at `(eu_N, hu_N, q_s + ε, 10, 0, ε, cost_low(z))` with
  `M = e_low(f)`, `v_1 = e_low(z)`, postage `0`, `p_1 = p_s` and `r_1 = 0`. If `4r_K ≤ e^v` and
  `e_f = #N·L·log#chest(K, v)`, then `e_low(z) ≤ eu_N·H_y(Y) + 4`. If `ht_f = 0`, a swap of a batch `x`
  with lanes `N` into the rig gives `l` in the low lot of `s` at `v` with `l.x` at most the credit of the
  swap's shot plus `ε` and `l.d ≤ deficit_low(v, z) + gain(x, rig) + ε`.
- (d) *Exchange.* Under WAPI and harvest, for `K` Galois: `Gap(t, s, ε)`, `SeedGate(D)` for `κ` with
  `D ≥ 1`, `delay(t, D, ε) + R_K + 20 ≤ λ`, `12ε ≤ φ` and `4r_K ≤ e^v` give, for every `h ∈ lot_t(Lv)`
  and every `l` in the lot of the low wing of `s` at `v`, pairs `h′ ∈ lot_t(Lv)` and `l′` in that low
  lot and `Δ` with `Exchange(λ, φ; h, l, h′, l′, Δ)`.
- (e) *Seed law.* For a kite put `starting(K) = (p + 16r)R_K/2 + 10p log(3/p)`, which lies in
  `[0, R_K + 30]`, and `lag(K, D) = (3D + R_K + 20)log(3L/r)`, which is `≥ 1` for `D ≥ 1`. Under WAPI,
  Gaussian coupons, harvest and destruction, for `K` Galois and `SeedGate(D)` for `κ` with `D ≥ 1`:
  `Seed(region_k, starting(K), lag(K, D))`. Destruction enters only through `Caps(κ, m, ·)` and
  `Caps(κ, 1, ·)`, `m` the order of the base.

Route. (a)–(b) (T1) The narrow wing of a band `b` has band `b/L` and `a = a_b/L`; `drift ≤ 2ar ≤ a/5000`
gives the fit of `wing_k(u)`; `0 ≤ a(1/x − 1/y) = da²/(xy) ≤ 4d` for `y = x + da`, `d ≥ 0`, `x ≥ a/2`, at
both ends of the band; `q ≤ p(wing_k(u)) ≤ p + 16r ≤ 2p`; the entropy bound by 0.4(c) with
`R_K ≥ 0` and `4r_K/e^w ≤ 1`; the fold by narrowing (0.1(b)), `0 ≤ q(wing_k(u)) − q ≤ 8r`,
`0 ≤ e_t(x) ≤ w + 1`, and `ℓ(wing_k(u)) − ℓ_b ≤ log(1 + r) + log(1 + 2r) ≤ 3r`; for (b),
`q_s − q_t = (m/L)(p_s − p_t)`. (c) (T2) The seed gate with the scale of `t`, inner band that of `t`,
outer band that of `s`, the given `ε`, the lanes of `z` and the filler; the bid's clauses from 0.2(c),
0.6 and the loss of the upgrade; the income on the kernel of the reveal of `(z − f) ∘ π` by 0.6(b) and
0.4(b)–(c); the recovered pair by 0.10(b) and the loss bound of 0.9. (d) (T2) Copy both inputs to
common lanes (0.3(b)); full filler, seeder, a swap of `x` into its rig; the flight (0.10(b)) to
`Lv + L·delay + 1`, the descent to `Lv` (0.11(b)); with `Δ = gain ≥ 0` the four clauses come from the
flight, the recovered pair, (b), `fuel_t(Lv) ≤ fuel_low(v) + R_K + 1` and the income bound. (e) (T2)
For large `w`, `H(u) = region_k(u, w)` and `J(v)` the lot of the low wing of `wing_k(v)` at `w/L`; bounds
and the zero pair by 0.13(c); seed pairs by 0.13(a)–(b) at `g = 10 log(3/p)`; the exchange by (b) and
(d) with `ε = r(v − u)`, `λ = lag·log(8/(v − u))` and `φ = v − u`. (OAI26lib: Protocols/Wings.lean, Kite,
Kite.drift, Kite.wing, Kite.increase, Kite.bounds; Protocols/Sink.lean, Wing.Narrow, Wing.make;
Protocols/Fold.lean, entropy_bound, fold; Protocols/Seeder.lean, Gap, delay, Gap.seed; Protocols/SeedRig.lean;
Protocols/SeedExchange.lean, exchange; Protocols/Single.lean, starting; Protocols/Seed.lean, lag, seed;
Protocols/CoarseShape.lean, Kite.starting_bound.)

*Needs:* §§0.1, 0.2, 0.3, 0.4, 0.6, 0.8, 0.9, 0.10, 0.11, 0.12 and 0.13; PressureLawsAndTaggedPackets
§§2.1, 2.5, 2.6, 2.8, 2.9 and 2.11.

**Checks.**

- The narrow wing with band `(1, 3/2)` (so `a = 1`) has `p = 1 − 1/1.5 = 1/3`, the largest price a
  narrow wing allows; with `r = 1/30000 = p/10000`, `drift(1) = 1/30000` and
  `p(wing_k(1)) = 1/(1 − 1/30000) − 1/(1.5 + 1/30000) ≈ 0.333381`, within `p + 8r ≈ 0.333600`.
- At `p = 1/3` and `r = p/10000`: `10p log(3/p) = (10/3)log 9 ≈ 7.324` and
  `(p + 16r)R_K/2 ≈ 0.1669·R_K`, so `starting(K) ≤ R_K + 30` with room; at `ℚ` it is `≈ 7.324`.

### Examples

The split of the band `(1, 2)` into overlapping halves (0.1); the chest of `ℚ` at `e^w = 100` (0.4);
the register of `34` in base `10` (0.11); the wing with band `(1, 3/2)` at `m = 3`, `L = 4` (0.10); the
narrow wing of price `1/3` and its kite (0.14).

### Dependencies

0.1 needs PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10 and 2.1. 0.2 needs
PressureLawsAndTaggedPackets §§1.3–1.9, 2.2, 2.3 and 2.9. 0.3 needs 0.1, 0.2 and
PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5 and 2.6. 0.4 needs 0.2 and
PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5 and 2.12. 0.5 needs 0.2 and
PressureLawsAndTaggedPackets §§1.8, 2.3 and 2.5. 0.6 needs 0.2, 0.5 and PressureLawsAndTaggedPackets
§§2.3, 2.5 and 2.9. 0.7 needs 0.1, 0.5 and PressureLawsAndTaggedPackets §§2.1 and 2.5. 0.8 needs 0.2,
0.5, 0.6 and PressureLawsAndTaggedPackets §§1.7, 2.3, 2.5 and 2.9. 0.9 needs 0.8 and
PressureLawsAndTaggedPackets §§2.5 and 2.9. 0.10 needs 0.1–0.4, 0.6, 0.8, 0.9 and
PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6 and 2.9. 0.11 needs 0.1–0.4, 0.6, 0.10 and
PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6 and 2.12. 0.12 needs only the libraries. 0.13 needs 0.1,
0.3, 0.4, 0.10 and PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.8 and 2.11. 0.14 needs
0.1–0.4, 0.6, 0.8–0.13 and PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.9 and 2.11.

## Layer 1: perturbation plans on raw Gaussian sources

A perturbation plan is a good design of PressureLawsAndTaggedPackets §2.10 attached to a wing. This
layer runs it on the raw desks of the Gaussian coupons: addresses and refunds of its messages,
comfort from caps, raw sources and their tallies, trials and their slim specialisation, and the
finance of a trial, with margins that pay for the noise of its sensors. Throughout, `ι : K → F`.

### 1.1 Plans and their quantities

- (a) A *plan* over `K` is a design over `K` (PressureLawsAndTaggedPackets §2.10: owners `J` with
  fibres of two, messages `M` with jointly bijective maps `post_j`, a target `v`, a finite set `I` of
  sensors with bands `b_i`, log widths `w_i` and precisions `prec_i`, a fee, centres `center_i` and
  goals `goal_i : M → 𝒪_K`, a set `pad ⊆ I`) together with a wing `t = (b, m, L, a)` (0.10(a)), reals
  `C`, `D`, `B`, `g` and a mode, soft or hard, such that `1 ≤ C`, `1 ≤ D`, `1 ≤ B`, `C ≤ g`,
  `Good(m, L, a, b, g, C, D, B)` holds in that mode, and `B ≤ w_i` for every `i`.
- (b) Its quantities: `uₑ = 1/(n_K L)`; `uₕ = a/L`; `ω = 2·fee`; `price_i = aμ_(b_i)`; `ε = e^(−g)`;
  `size = log#M`; `error_i = Σ_(σ∈Arch K) e^(−prec_i(σ))`; `shelf_i = vol_K(w_i) − ℓ_(b_i) + 4·error_i`;
  `limit_i = uₑ·shelf_i`; `ref_i = uₕ·target_K(b_i)`; `cap = uₑ·size`;
  `room_i(σ) = w_i + 2e^(−prec_i(σ))`; `wall_i = w_i + B + 1`; `d₀ = fee/a` and the refund rate
  `ρ₀ = 2·wt_K·d₀`; for `ν : N → M`, `parcel_j(ν) = post_j ∘ ν` and `cue_σ = parcel_(owner σ)`; for
  `msg : α → N → M`, `ticket(ι, msg)` is the ticket on `α` giving to `σ ∈ Arch F` the exact read at
  depth `d₀` of `cue_(σ∘ι) ∘ msg`; `period = Π_i Π_σ span(prec_i(σ))`; `pads = #pad·log 2`;
  `U = Σ_(i∉pad) ℓ_(b_i)`; `v_in = v + Lε`; `v_out = v + L·Cg` in soft mode and `v + Lε` in hard mode;
  `toll = C + 10`; the read depth `dep_i = toll − price_i`; `quote = q_t + ε` in soft mode and `toll`
  in hard mode; `charge(η) = 100Cε + ε + η`; `spread = ω + ε`; `prem(K, C, D) = DC(R_K/2 + 10)`; and
  `Φ(Δ) = 100Cε + 2ε + (quote − q_t)Δ + 10ε·toll + spread·(Δ + 10ε)`.
- (c) A map `X : α → N → 𝒪_K` *fits* sensor `i` if
  `RMS((har_σ X(a, l))_(l∈N), e^(room_i(σ)))` for every letter `a` and `σ ∈ Arch K`; it is *noise* for
  `i` if `RMS((har_σ X(a, l))_l, e^(w_i))` for all `a` and `σ` and `Cubic(wall_i, X)`.
- (d) `0 < ε ≤ 1`; `0 < price_i ≤ C log 2`, so `price_i ≤ C`; `0 ≤ error_i ≤ n_K`;
  `Σ_i uₑ·error_i ≤ ε`; `uₕ·excess_x(b_i, 1) = uₕ·h(x) − price_i·uₑ·e(x)` for every batch `x` over `K`;
  and `feeG_(b_i)(w) = target_K(b_i) + wt_K μ_(b_i)(vol_K(w) − ℓ_(b_i))`.

Route of (d) (T1). `price_i ≤ C·a_(b_i)μ_(b_i) ≤ Cℓ_(b_i) ≤ C log 2`, since `a ≤ C·a_(b_i)` and
`b_i ≤ 2a_(b_i)` are clauses of Good and `a_bμ_b = 1 − a_b/b_b ≤ ℓ_b` for every band; `error_i ≤ n_K`
since `prec_i ≥ 10` and `#Arch K = n_K`; `Σ_i error_i ≤ n_K Lε` is a clause of Good; the excess
identity is the definition of the excess at order `1`; the identity for `feeG` expands the definitions
of PressureLawsAndTaggedPackets §§1.11 and 2.8. (OAI26lib: Protocols/Plan.lean, Plan, price_bound,
error_bound, errors, price_batch; Protocols/Padded.lean, room, wall, Fits, Noise; Protocols/Address.lean, depth,
rate, parcel, cue, ticket; Protocols/Raw.lean, period; Protocols/Slim.lean, pads, inner, outer; Protocols/Finance.lean,
toll, readDepth, quote, charge; Protocols/Margin.lean, premium, spread; Protocols/Advance.lean, feeFor;
Protocols/Tally.lean, cap; Analytic/Marker.lean, target.)

*Needs:* §§0.1, 0.3 and 0.10; PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8 and 2.10.

**Checks.**

- The identity for `feeG` at `K = ℚ(i)`, `b = (1, 3/2)` and `w = 0`: the left side is
  `(1/3)(1 − γ)/2 + edge(b) ≈ 0.070464 + 0.318257 = 0.388721`; on the right
  `vol_K(0) = 2((1 + log 2π)/2 − (log 2)/2) ≈ 2.144730`, and
  `0.098844 + (1/6)(2.144730 − 0.405465) ≈ 0.388721`. Without the term `−R_K/2` in `vol_K` the right
  side would be `≈ 0.504246`.
- A sensor band `(1, 2)` with `a = 1` has `price = 1/2 ≤ C log 2` for every `C ≥ 1`
  (`log 2 ≈ 0.6931`); a sensor band `(1, 3)` would give `2/3 ≤ C log 3` but violates `b_i ≤ 2a_i`.

### 1.2 Addresses and padded envelopes

- (a) `Σ_(σ∈Arch K) f(owner σ) = 2·Σ_j f(j)` for every `f : J → ℝ`; `ν ↦ (parcel_j(ν))_j` is a bijection
  from the maps `N → M` onto `Π_j (N → range post_j)`; `Σ_σ rangeLog(cue_σ) = 2·#N·size`; and
  `uₕ·ρ₀ = uₑ·ω`.
- (b) Under the pressure laws, `Refundable(msg, ticket(ι, msg), ρ₀)` (0.6(a)): the ticket of the plan is
  refundable for the messages at the refund rate.
- (c) A plan is *comfortable* (for `ι`) if for `m = 0` and `m = 1` some `T ≥ 0` has `Caps(ι, m, T)`
  (PressureLawsAndTaggedPackets §2.11) and `T·e^(−w_i) ≤ e^(−B)` for every `i`. *Theorem:* for `K`
  Galois over `ℚ` and `P` with destruction, for every `B` some `W` has: every plan with that `B` and all
  `w_i ≥ W` is comfortable.
- (d) Under WAPI and the pressure laws, for `K` Galois and `N` nonempty: for a comfortable plan, a desk
  `x` and `X : α → N → 𝒪_K` fitting sensor `i`, `H_x(X) ≤ #N·(shelf_i + ℓ_(b_i))`; if moreover
  `Mark(ι, b_i, 1, x, X)`, then `H_x(X) ≤ #N·shelf_i`, hence `eu_N·H_x(X) ≤ limit_i`.

Route. (a) (T1) Each fibre of `owner` has two elements; the `post_j` are jointly bijective; the log of a
product; `uₕρ₀ = (a/L)(2d₀/n_K) = 2·fee/(n_K L) = uₑω`. (b) (T2) The assembly of refunds of 0.6(a) with
the payment `d₀` at `σ` when `owner(σ ∘ ι) = j` and `0` otherwise: restriction `σ ↦ σ ∘ ι` is
`[F : K]`-to-one, so each payment has postage `2·wt_F·[F : K]·d₀ = ρ₀`; then (a). (c) (T1) The first
clause of destruction gives `T`, `T′` for `m = 0`, `1`, and `T·e^(−w) ≤ e^(−B)` for all large `w`. (d)
(T2) Pass to the image batch of `X` (0.3(c)), apply the second clause of Caps with the widths
`room_i(σ)`, and bound `Σ_σ (room_i(σ) + T·e^(−room_i(σ)) + (1 + log 2π)/2 − R_K/2)` by
`shelf_i + ℓ_(b_i)`, since `T·e^(−room_i(σ)) ≤ T·e^(−w_i) ≤ e^(−B) ≤ e^(−prec_i(σ))` (`prec_i ≤ B`);
order `0` is the empty tag. (OAI26lib: Protocols/Address.lean, addresses, parcels, refund, postage_eq,
cue_cost; Protocols/Padded.lean, Comfortable, eventually_comfortable, Comfortable.plain, Comfortable.marked,
Comfortable.cap.)

*Needs:* §§0.3, 0.6, 0.10 and 1.1; PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5 and 2.11.

**Checks.**

- At `K = ℚ(i)` with one owner `j`, both embeddings belong to `j` and `Σ_σ f(owner σ) = 2f(j)`. Over
  `ℚ` no design exists: `Arch ℚ` has one element, and the fibres of `owner` cannot have two.

### 1.3 Raw sources and tallies

- (a) For a plan and a lane set `N`, a *raw source* consists of finite sets `s_i` of maps `N → 𝒪_K` with
  `(w_i, prec_i, s_i)` an alphabet (PressureLawsAndTaggedPackets §2.8) and a desk `x` on the letters
  `(ν, (y_i)_i)`, `ν : N → M`, `y_i ∈ s_i`, carrying the conclusion of Gaussian for the bands `b_i`,
  widths `w_i`, precisions `prec_i` and readings `reading_i((ν, y), l) = center_i(ν(l)) + y_i(l)`: the
  tags `Tag_x(b_i, ι ∘ reading_i(·, l))`, the entropy
  `e_x = log#(N → M) + Σ_i (log#s_i − #N·ℓ_(b_i))`, and the ticket bound. The plan is *available* if
  every `N` with `period | #N` has a raw source.
- (b) *Theorem.* If `P` has Gaussian coupons, some `T` has: every plan with `T + B ≤ w_i` for all `i` is
  available.
- (c) For a raw source: `Mark(ι, b_i, 1, x, reading_i)`; the letter is determined by
  `(ν, (reading_i)_i)`; `abs(σ(reading_i(z, l) − center_i(ν(l)))) ≤ e^(w_i + prec_i(σ))`; and the noise
  `y_i` is noise for `i`.
- (d) *Tallies*, `N` nonempty: `uₕ·(feeG_(b_i)(w_i) + (100/a_(b_i))·wt_K·error_i) ≤ ref_i + price_i·limit_i + 100C·uₑ·error_i`;
  `cap + Σ_i limit_i ≤ eu_N·e_x + 9ε`; and
  `hu_N·liquid_x(ticket(ι, msg)) ≤ ω·cap + Σ_i (ref_i + price_i·limit_i) + 100Cε`, `msg` the message
  coordinate.

Route (T1). (b) The coupon of Gaussian for `ι` gives a constant `T`; a plan with `T + B ≤ w_i` meets its
hypotheses with `g_i = prec_i` (`b_i ≤ 2a_(b_i)`, `10 ≤ prec_i ≤ B` and `prec_i(σ̄) = prec_i(σ)` by Good,
so `T + prec_i(σ) ≤ T + B ≤ w_i`; `span(prec_i(σ))` divides `period`, which divides `#N`), and the coupon
for the messages `N → M` and `z_(i,l)(ν) = center_i(ν(l))` gives the desk. (c) From the definitions,
the bounds of the alphabet at `σ` and `σ̄` (`abs(σ(y))² = (har_σ(y)² + har_σ̄(y)²)/2`), and
`e^(w_i + prec_i(σ)) ≤ e^(w_i + B) ≤ e^(wall_i)/2`; the order-one form of a power tag (0.1(b)). (d) The
first by 1.1(d): `uₕ·wt_K μ(vol − ℓ) = price_i·uₑ·(shelf_i − 4·error_i)` and
`uₕ(100/a_(b_i))wt_K ≤ 100C·uₑ`; the second from the size of the alphabet,
`#N(vol_K(w_i) − 5·error_i) ≤ log#s_i`, times `eu_N = uₑ/#N`, with 1.1(d); the third from the ticket
bound at depth `d₀` with the forecasts of Good, 1.2(a) and the first. (OAI26lib: Protocols/Raw.lean, Raw,
Available, available, reading, marked, inj, bound, noise; Protocols/Tally.lean, sensor_fee, base, entropy,
liquid.)

*Needs:* §§0.1, 0.10, 1.1 and 1.2; PressureLawsAndTaggedPackets §§1.9, 2.8 and 2.10.

### 1.4 Trials and the slim specialisation

- (a) The plan *works* if its design works (PressureLawsAndTaggedPackets §2.10) for the plan's mode,
  `m`, `L`, `a`, `b`, `g` and `C`. A *trial* over `N` is a raw source `x` with a desk `y` on `β`, a map
  `prev` from `β` to the letters and `Y`, `Z : β → N → 𝒪_K` satisfying the conclusion of Works for `x`,
  `msg` and the readings `X_i = reading_i`: the upgrade at cost `#N·n_K·L·e^(−g)`, tags of `Y` of order
  `m` on `L·b`, the cube bounds, the free read in soft mode and the vanishing clause. *Theorem:* an
  available plan that works has a trial over every `N` with `period | #N`.
- (b) Write `read_i = reading_i ∘ prev`, `msg_y = msg ∘ prev`, `goal_i(z, l) = goal_i(msg_y(z, l))` and
  `noise_i = y_i ∘ prev`. Under the pressure laws, the *rig of the trial* (0.8(b), from the upgrade,
  `Y`, the refund of 1.2(b) and the noises as sensors) has, for `N` nonempty:
  `eu_N·H_y(msg_y) ≤ cap` (`msg_y` is its mail); `cap + Σ_i limit_i ≤ eu_N·e_y + 10ε`;
  `hu_N·liquid_y(ticket(ι, msg) ∘ prev) ≤ ω·cap + Σ_i (ref_i + price_i·limit_i) + 100Cε`; `noise_i` is
  noise for `i`; `read_i − goal_i` fits sensor `i`, and so does `read_i` in soft mode; and, under WAPI
  for `K` Galois, `Mark(ι, b_i, 1, y, read_i)` and `Mark(ι, b_i, 1, z, noise_i ∘ π)` for every standby
  `(z, π)` of the rig.
- (c) `fuel_t(v) ≤ cap − uₑ(U + pads) + ε`. For a comfortable plan, under WAPI and the pressure laws,
  for `K` Galois and `N` nonempty: (pin) a desk `z` with `Holds(y, z, id)` and
  `Mark(ι, b_i, 1, z, goal_i)` for `i ∈ pad` has `eu_N·H_z(δ) ≤ Σ_i limit_i + uₑ·U`, where
  `δ = (read_i − goal_i)_i`; (slim) some `H` has `Slim(rig, v_in, H)` (0.10(c)) and
  `fuel_t(v) − 12ε ≤ eu_N·H`.

Route (T2). (a) Works applied to the raw desk with 1.3(c). (b) The mail: entropy at most the log of the
alphabet (0.4(a)) with `log#(N → M) = #N·size`; the entropy: 1.3(d) and the loss of the upgrade, `ε` in
units `eu_N`; the liquid bound: the ticket clause of the upgrade and 1.3(d); fits: noise moved by at
most `e^(w_i − prec_i)` (Good: `abs(σ(goal − centre)) ≤ 1`, and in soft mode
`abs(σ(centre)) ≤ e^(w_i − prec_i)`); marks along Holds (0.3(d)) and on standbys, where the centres
vanish. (c) The first is the entropy clause of Good divided by `n_K L`; pin: the joint cap (0.7(a)) and
1.2(d), unpadded sensors by the plain bound and padded ones by the marked bound; slim: pads on the
goals of the padded sensors at total loss `pads + ε` (0.7(c)), reveal `δ`, and on its kernel the
vanishing clause of the run makes `Y − Z` vanish and `Z` carry the whole entropy (0.6(b)), bounded by
(b), pin and the first. (OAI26lib: Protocols/Trial.lean, Trial, Works, trial, rig, mail, entropy, liquid,
noise, soft, aim, marked, gone; Protocols/Slim.lean, effective, pin, slim.)

*Needs:* §§0.2, 0.3, 0.4, 0.6, 0.7, 0.8, 0.10, 1.1, 1.2 and 1.3; PressureLawsAndTaggedPackets §§2.1, 2.5
and 2.10.

### 1.5 Finance and margins

- (a) A *margin* with extra `η` of a plan is a family `(r_i)_(i∈I)` of reals with
  `Σ_i (ref_i − r_i) ≤ ε + η` and, for every `i` and every batch `x′` over `K` sealed
  `(ι, b_i, 1, wall_i)` with `uₑ·e(x′) ≤ limit_i`,
  `r_i ≤ uₕ·excess_(x′)(b_i, 1) + ε·(limit_i − uₑ·e(x′))`.
- (b) `ref_i ≤ C(R_K/2 + 10)/L`. *Theorem (coarse margin).* Under the pressure laws and harvest, for `K`
  Galois, a plan in hard mode with `prem(K, C, D)·(g + log L) ≤ η` has a margin with extra `η`, all
  `r_i = 0`.
- (c) *Withdrawal.* Under WAPI, for `K` Galois and `N` nonempty: for a margin, a sensor `i`, a desk `x′`
  with `Mark(ι, b_i, 1, x′, X)`, `X` noise for `i`, `eu_N·H_(x′)(X) ≤ limit_i`, and a reveal `(k, r)` of
  `X` on `x′`:
  `0 ≤ hu_N·r − price_i·eu_N·H_(x′)(X) − r_i + spread·(limit_i − eu_N·H_(x′)(X))`.
- (d) *Finance.* Under the pressure laws, for a trial in soft mode,
  `Free(y, exact(toll, msg_y) + Σ_i exact(dep_i, noise_i), Y, toll − quote)`
  (PressureLawsAndTaggedPackets §2.9). For a comfortable plan, under WAPI and the pressure laws, for
  `K` Galois and `N` nonempty: in soft mode, `eu_N` times the cold cost of that test is at most
  `toll·cap + Σ_i dep_i·limit_i`; and a margin with extra `η` makes the rig of the trial carry a bid
  (0.9) at `(eu_N, hu_N, quote, toll, spread, 10ε, charge(η))` with mail bound `cap`, sensor bounds
  `limit_i`, postage `ω`, prices `price_i` and refunds `r_i`, and this bid is settled.

Route (T2). (b) For the bound on `ref_i`: `a ≤ C·a_(b_i)` and `a_(b_i)·target_K(b_i) ≤ R_K/2 + 10`
(0.13(b)) when `target_K(b_i) ≥ 0`, and `ref_i ≤ 0` otherwise; for the coarse margin,
`Σ_i ref_i ≤ #I·C(R_K/2 + 10)/L` with `#I ≤ DL(g + log L)` (Good, hard mode), and each earning clause
from `excess ≥ 0` under harvest (0.3(d)). (c) The batch of the reveal (0.3(d)) and the earning clause.
(d) Free from the free clause of the run, the read of `read_i` refocused to `noise_i` because
`read_i = centre(msg) + noise_i`; the cold estimate by the cold cap of 0.6(b) with 1.2(d); the fields of
the bid from 1.2–1.4 and the sum of the margin; settlement by (c). (OAI26lib: Protocols/Margin.lean, Margin,
premium, ref_bound, coarse, spread, Margin.withdraw; Protocols/Finance.lean, refocus, free, cold_estimate,
bid, settled.)

*Needs:* §§0.2, 0.3, 0.6, 0.9, 0.10, 0.13, 1.1, 1.2, 1.3 and 1.4; PressureLawsAndTaggedPackets §§2.1, 2.3,
2.5, 2.6, 2.9 and 2.10.

### Examples

The identity for `feeG` at the reference band over `ℚ(i)` (1.1); the owner sum at `ℚ(i)` (1.2).

### Dependencies

1.1 needs 0.1, 0.3, 0.10 and PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8 and 2.10. 1.2 needs 0.3,
0.6, 0.10, 1.1 and PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5 and 2.11. 1.3 needs 0.1, 0.10, 1.1, 1.2
and PressureLawsAndTaggedPackets §§1.9, 2.8 and 2.10. 1.4 needs 0.2, 0.3, 0.4, 0.6, 0.7, 0.8, 0.10, 1.1–1.3
and PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10. 1.5 needs 0.2, 0.3, 0.6, 0.9, 0.10, 0.13, 1.1–1.4
and PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.6, 2.9 and 2.10.

## Layer 2: advances, the two steps on a kite, and the coarse step

One advance moves a pair of a lot to a wider width at a controlled cost; tuned plans turn it into the
hard and soft steps of the programme of 0.12 on the region of a kite; the coarse margin (1.5(b)) and the
margin from calibration (2.8) make the plans ready; and the coarse clause of 0.12(b) with the seed law of
0.14(e) proves the coarse input of PressureLawsAndTaggedPackets §2.11. Throughout, `ι : K → F`.

### 2.6 Readiness and one advance

- (a) A plan is *ready* with extra `η` if it is available (1.3), works (1.4), is comfortable (1.2) and
  has a margin with extra `η` (1.5).
- (b) For reals `y`, `z` with `y ≤ z − g`, `e^z + e^y ≤ e^(z + Lε)`; hence
  `e^(v_in) + e^(v − g) ≤ e^(v + 2Lε)`.
- (c) *Theorem (advance).* Under WAPI and the pressure laws, for `K` Galois: let a plan be ready with
  extra `η`, let `w`, `w′` be reals with `e^w + e^(v_out) ≤ e^(w′)`, and let `h ∈ lot_t(w)`. There are
  `Δ ≥ 0` and `h′ ∈ lot_t(w′)` with `h′.x ≤ h.x + Φ(Δ) + η`, `h′.d = h.d − Δ + (w′ − w)/L` and
  `h′.d ≤ 12ε + (w′ − v)/L`; and, if `4r_K/e^(v−g) ≤ ε`, some `k ∈ lot_t(v − g)` has `k.d ≤ Δ + 16ε`
  and `k.x ≤ h.x + q_t·((w − (v − g))/L + k.d − h.d)`.

Route. (b) (T1) `e^y ≤ e^z·ε` and `1 + Lε ≤ e^(Lε)`. (c) (T2) The library's steps: spread the flying
batch over `N` = (its lanes) × `{1, …, period}` (0.3(b); copies keep cost and deficit); a trial over `N`
(1.4(a)), its margin and slim specialisation (1.4(c)); a swap of the spread desk into the rig of the
trial (0.8(c)); one flight with the bid of 1.5(d) (0.10(b)) gives a batch flying at `w′` with `e_t`
increased by the gain `Δ ≥ 0` and cost at most `cost + charge(η) + ε + (quote − q_t)Δ + 10ε·toll + spread·(Δ + 10ε)`
minus the credits of the bid, which are `≥ 0` by settlement; the deficit bound from the slim income
(0.10(b)–(c)) and 1.4(c); the last clause from the clip of 0.10(c) with the slim specialisation and (b).
(OAI26lib: Protocols/Advance.lean, Ready, feeFor, shift, fit_clip, advance.)

*Needs:* §§0.3, 0.8, 0.10, 1.1, 1.2, 1.3, 1.4 and 1.5; PressureLawsAndTaggedPackets §§2.1 and 2.5.

**Checks.**

- (b) at `y = z − g`: `e^z(1 + e^(−g)) ≤ e^z·e^(e^(−g)) ≤ e^(z + Lε)` since `L ≥ 1`; at `g = 1`, `L = 1`:
  `1 + e^(−1) ≈ 1.367879 ≤ e^(e^(−1)) ≈ 1.444668`.

### 2.7 Tuning; the hard and the soft step

- (a) A plan is *tuned* at `(τ, A)` if `10000C ≤ A ≤ τ` and `g = 2τ`. Then `1 ≤ τ` and
  `20ε ≤ e^(−τ)`; for `Δ ≥ 0`, `Φ(Δ) ≤ e^(−τ)(1 + Δ)` in soft mode, and in hard mode
  `Φ(Δ) ≤ 500Cτ²(Δ + ε)` and, if `Δ ≤ d + 3ε + 3τ/L`, `Φ(Δ) ≤ Aτ⁴(max(0, d) + e^(−τ) + 1/L)`.
- (b) `Safe(m, ε′, w)` means: for all `w′ ≥ w`, every wing `t` of order `m` and every `h ∈ lot_t(w′)`,
  `−ε′ ≤ h.d`. *Theorem:* for `K` Galois and `P` with destruction, every `ε′ > 0` and `m` have
  `Safe(m, ε′, w)` for all large `w`.
- (c) *Theorem (hard step).* Under WAPI and the pressure laws, for `K` Galois: for a plan tuned at
  `(τ, A)`, with `Safe(m, ε, w)` (`m` the order of its wing), ready with extra `η`, in hard mode, with
  `v ∈ [w + g, w + g + 1]`, and `h ∈ lot_t(w)`: some `w′ ≥ w` and `h′ ∈ lot_t(w′)` have
  `h′.d ≤ e^(−τ)` and `h′.x ≤ h.x + Aτ⁴(max(0, h.d) + e^(−τ) + 1/L) + η`.
- (d) *Theorem (soft step).* Under WAPI and the pressure laws, for `K` Galois: for a plan tuned at
  `(τ, A)`, with `Safe(m, ε, w)`, ready with extra `0`, in soft mode, with
  `v ∈ [w − 8LCτ, w − 8LCτ + 1]`, a real `p′` with `q_t ≤ 2p′`, `W ≤ v − g`, `4r_K/e^(v−g) ≤ ε` and
  `h ∈ lot_t(w)`: there are `w′ ≥ W`, `h′ ∈ lot_t(w′)`, `w″ ≥ W`, `h″ ∈ lot_t(w″)` and `Δ ≥ 0` with
  `Δ ≤ h.d + e^(−τ)`, `h′.d ≤ h.d − Δ + e^(−τ)`, `h′.d ≤ Aτ`, `h′.x ≤ h.x + e^(−τ)(1 + Δ)`,
  `h″.d ≤ Δ + e^(−τ)` and `h″.x ≤ h.x + Ap′τ`.

Route. (a) (T1) `e^τ ≥ τ ≥ A ≥ 10000C ≥ 20` gives `20ε = 20e^(−2τ) ≤ e^(−τ)` and
`1000Cε ≤ e^(−τ)`. Soft mode: `fee ≤ ε` (Good), so `spread ≤ 3ε` and `quote − q_t = ε`, and
`Φ(Δ) ≤ 110Cε + 102ε + 4εΔ + 30ε² ≤ (110C + 132)ε + 4εΔ ≤ 1000Cε + 20εΔ ≤ e^(−τ)(1 + Δ)`. Hard mode:
`fee ≤ Cg² = 4Cτ²` (Good), `0 < q_t`, `quote − q_t ≤ toll ≤ 11C`, `spread ≤ 8Cτ² + 1 ≤ 10Cτ²`, and
`Φ(Δ) ≤ 312Cτ²ε + 21Cτ²Δ ≤ 500Cτ²(Δ + ε)`; then
`Δ + ε ≤ d + 4ε + 3τ/L ≤ 3τ(max(0, d) + e^(−τ) + 1/L)`, as `d ≤ 3τ·max(0, d)` and `4ε ≤ e^(−τ)`, and
`500Cτ²·3τ = 1500Cτ³ ≤ Aτ⁴`. (b) (T1) The floor of 0.13(c), from the caps of destruction at `m`.
(c)–(d) (T2) The advance (2.6(c)) with `w′ = v_out + Lε` (hard) or `w + Lε` (soft), the gap
`e^w + e^(v_out) ≤ e^(w′)` from 2.6(b) and the bounds on `v`; `Safe` at `w′` bounds
`Δ ≤ h.d + 3ε + 3τ/L` (hard) or `Δ ≤ h.d + 2ε` (soft); (a) bounds `Φ(Δ)`; in soft mode the second output
is the last clause of the advance at `v − g`, whose cost increment is at most `q_t·30Cτ ≤ Ap′τ`.
(OAI26lib: Protocols/Tune.lean, Tune, bounds, tiny, soft_fee, crude_fee, hard_fee; Protocols/Update.lean, Safe, safe,
hard, soft_step.)

*Needs:* §§0.10, 0.13, 1.1 and 2.6; PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 and 2.11.

**Checks.**

- The doubling `g = 2τ` is what makes `20ε ≤ e^(−τ)`: with `g = τ`, `ε = e^(−τ)` and `20ε ≤ e^(−τ)`
  fails for every `τ`; with `g = 2τ` it holds as soon as `e^τ ≥ 20`, that is `τ ≥ 2.9957`.
- The soft constant: at `C = 1`, `110C + 132 = 242 ≤ 1000C`.

### 2.8 Margins at order one from calibration

*Theorem.* Let `K` be a number field, `ι : K → F` with `Calibrated(ι)` (PressureLawsAndTaggedPackets
§2.11), and reals `C ≥ 1`, `B ≥ 1`, `a > 0` and `g`. There is `W` such that every plan with these `C`,
`g` and `B`, whose wing has this `a`, and with `w_i ≥ W` for all `i` has a margin with extra `0` (1.5(a)).
Calibration is used at order `1` only, for the sensor bands of the plan. Proved in the formal library.

Route (T1). (1) For `y ≤ shelf_i`:
`1 + abs(y − n_K·wall_i) ≤ (shelf_i − y) + n_K(R_K + B + 20)`, since
`shelf_i − n_K·wall_i = n_K((1 + log 2π)/2 − R_K/2 − B − 1) − ℓ_(b_i) + 4·error_i` with
`0 < ℓ_(b_i) ≤ log 2`, `0 ≤ error_i ≤ n_K` (1.1(d)) and `1 ≤ (1 + log 2π)/2 ≤ 3/2`, so
`abs(shelf_i − n_K·wall_i) ≤ n_K(R_K/2 + B + 6)`. (2) Take `δ > 0` with
`δ·a·n_K(R_K + B + 20) ≤ e^(−g)/B`. For `y` with `uₑ·y ≤ limit_i`, as `uₕ = a·n_K·uₑ`, (1) gives
`uₕ·δ(1 + abs(y − n_K·wall_i)) ≤ ε(limit_i − uₑ·y) + ε/B`. (3) Calibration at order `1`, with lower
bound `min(a/C, 1/B)`, upper bound `C·a` and error `δ`, gives `W` such that for `w ≥ W` every band
`b′` with `min(a/C, 1/B) ≤ a_(b′) ≤ Ca`, `b_(b′) ≤ 2a_(b′)` and `b_(b′) − a_(b′) ≥ min(a/C, 1/B)` and
every batch `x′` with `Cube(w)` and tagged `(ι, b′, 1)` have
`target_K(b′) − δ(1 + abs(e(x′) − n_K w)) ≤ excess_(x′)(b′, 1)`; at `w = wall_i` this is the term
bounded in (2) with `y = e(x′)`. (4) Put `r_i = ref_i − ε/B`: then `Σ_i (ref_i − r_i) = #I·ε/B ≤ ε`
(`#I ≤ B`, Good); for a batch `x′` sealed `(ι, b_i, 1, wall_i)` with `uₑ·e(x′) ≤ limit_i`, the bands
`b_i` meet the conditions of (3) (Good: `a/C ≤ a_(b_i) ≤ Ca`, `b_i ≤ 2a_(b_i)`, `b_i − a_(b_i) ≥ 1/B`)
and `wall_i ≥ w_i ≥ W`, so (2) gives `r_i ≤ uₕ·excess_(x′)(b_i, 1) + ε(limit_i − uₑ·e(x′))`.
(OAI26lib: Protocols/MarginSharp.lean, distance, rent, sharp.)

*Needs:* §§1.1 and 1.5; PressureLawsAndTaggedPackets §2.11.

**Checks.**

- `(1 + log 2π)/2 ≈ 1.418939` lies in `[1, 3/2]`, as step (1) uses.

### 2.9 Kites: the two steps of the scalarised programme

*Theorem.* Let `K` be Galois over `ℚ`, `P` with the pressure laws, harvest, Gaussian coupons and
destruction, `k` a kite with base wing `(b, m, L, a)` and `p = aμ_b`, and `C`, `D ≥ 1` with
`Gates(ι, C, D)` (PressureLawsAndTaggedPackets §2.10).

- (a) For each mode, every `g ≥ C` and every `η` with [`Calibrated(ι)` and `η = 0`] or [hard mode and
  `prem(K, C, D)(g + log L) ≤ η`]: for all large `v`, every real `u` has a plan ready with extra `η`
  whose wing is `wing_k(u)`, with constant `C`, this `g` and this mode, and `v ≤ v_plan ≤ v + 1`.
- (b) Under WAPI, for `A ≥ 10000C` and `c : ℝ → ℝ` such that every `g ≥ A` has [`Calibrated(ι)` and
  `c(g) = 0`] or `prem(K, C, D)(2g + log L) ≤ c(g)`: `Hard(region_k, L, A, c)`. The coarse step (2.10)
  uses only the second alternative.
- (c) Under WAPI, `Calibrated(ι)` gives `Soft(region_k, p, A)` for `A ≥ 10000C`.

Proved in the formal library. Route (T2). (a) The perturbation clause of Gates at the scale of the base
and `g` gives `B` and, for every `T` and all large `v`, designs for every fitting band that are good,
work, and have `v ≤ v_d ≤ v + 1` and all `w_i ≥ T`; `wing_k(u)` fits; take `T` at least `B` (the
condition `B ≤ w_i` of a plan), the threshold of availability plus `B` (1.3(b)), the threshold of
comfort (1.2(c)) and, under calibration, that of 2.8; the margin is that of 2.8 or the coarse margin of
1.5(b). (b) For `g ≥ A`: plans of (a) at precision `2g` in hard mode for `v = w + 2g` and all large `w`;
`Safe(m, e^(−2g), w)` (2.7(b)); they are tuned at `(g, A)`; the hard step (2.7(c)) at `τ = g`. (c) Plans
at `2g` in soft mode with extra `0`, for `v = w − 8LCg`; `Safe`; `W ≤ v − 2g` and
`4r_K/e^(v−2g) ≤ e^(−2g)` for large `w` (0.13(c)); `q` of every `wing_k(u)`, `u ∈ [0, 1]`, is at most
`2p` (0.14(a)); the soft step (2.7(d)) with `p′ = p`. (OAI26lib: Protocols/Perturb.lean, Kite.plans,
Kite.hard, Kite.soft.)

*Needs:* §§0.12, 0.13, 0.14, 1.1, 1.2, 1.3, 1.4, 1.5, 2.6, 2.7 and 2.8; PressureLawsAndTaggedPackets
§§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11.

### 2.10 The coarse step

Assume the pressure laws.

- (a) `Shape(k, t)` for a kite `k` and a real `t` means `t ≥ 10`, the high band of the base is
  `(e^t, 1.5e^t)` and `r = e^(−4t)`. For `t ≥ 10` and `m = 2^j > 0` some kite has `Shape(k, t)` with the
  order and the `L` of its base both equal to `m` (its base has `p = 1/3`); then `La = e^t`; for
  `u ∈ [0, 1]` the high band of `wing_k(u)` is within `e^(−2t)` of `(e^t, 1.5e^t)` at both ends;
  `cost_(wing_k(u))(x) ≤ Ct` gives `excess_x(high(wing_k(u)), m) ≤ CL²e^(−t)t`; and for `D ≥ 1`,
  `100(D + R_K + 20) ≤ A` and `log L ≤ t`, `lag(K, D) ≤ At`. *Sink:* under WAPI and harvest, for `K`
  Galois, `Reach(region_k, C, d)` and `4r_K/e^w ≤ ε ≤ 1` give `u ∈ [0, 1]` and a batch flying at `w` on
  `wing_k(u)` with cost at most `C` and deficit at most `d + 2ε`; for a wing `t`, `deficit_t(w, x) ≤ d`
  gives `e(x) ≥ n_K(w − R_K/2) − mℓ_high − n_K L d`.
- (b) *Theorem.* A *studio* `Studio(P, κ, C)` means `C ≥ 1` and `Gates(κ, C, D)` for some `D ≥ 1`. Let
  `F` be a number field, `S` a scene, `P` a setup over `(F, S)`, `K` Galois over `ℚ` and `κ : K → F`,
  under WAPI, the pressure laws, harvest, Gaussian coupons and destruction. Then `Studio(P, κ, C)` gives
  `Coarse(κ)` (PressureLawsAndTaggedPackets §2.11). Proved in the formal library.
- (c) *Where calibration enters.* If moreover `K` is totally complex, the elimination clause of
  destruction applied to (b) gives `Calibrated(κ)` and `P(1/2)`. Neither statement mentions a zero.
  PressureLawsAndTaggedPackets §5.8 derives destruction along a route through the zeros obtained from a
  shadow, which this roadmap does not follow: calibration and `P(1/2)` obtained from (b) without the
  hypothesis of destruction rest on that route. 3.11(c) uses the first component and 4.15(b) the second.

Route. (a) (T2) The kite is the narrow wing of 0.14(a) with high band `(e^t, 1.5e^t)` and `m = L`, with
`r = e^(−4t) ≤ p/10000`; `La = e^t` is the lower end of that band; `L·drift(u) ≤ e^(−3t)` for
`u ∈ [0, 1]`; `cost_u(x) = a·excess_x(high of wing_k(u), m)/L` (0.10(a)); `log(3L/r) ≤ 6t` in
`lag(K, D)`; sink: reach gives `v ≥ w` with `3e^(w−v) ≤ ε` and a batch flying at `v` on some
`wing_k(u)`, `u ∈ [0, 1]`, with cost at most `C` and deficit at most `d`, and the descent of 0.11(b) from
`v` to `w` (`4r_K ≤ e^w`) keeps the cost and adds at most `(4r_K/e^w + 3e^(w−v))/L ≤ 2ε` to the
deficit; the last claim is the definition of the deficit, with `ℓ_high = ℓ_b`. (b) (T2 over 2.9(b) and
0.12–0.14; the last steps in full) (1) Put `A = max(10000C, 100(D + R_K + 20), 2·prem(K, C, D))` and let
`E` be the constant of the coarse clause of 0.12(b) at `A`. (2) For large `t`, every kite with
`Shape(k, t)`, `e^(t/10) ≤ L` and `log L ≤ t` has `Reach(region_k, Et, e^(−10t))`: the coarse clause
with `M = L`, `X = starting(K) ≤ R_K + 30 ≤ At`, `Θ = lag(K, D) ∈ [1, At]`, the seed law of 0.14(e) from
the seed gate of the studio, and 2.9(b) with `c(g) = A(t + g)` by its second alternative, since
`prem(K, C, D)·(2g + log L) ≤ (A/2)(2g + t) ≤ A(t + g)`. (3) For large `t` with `t ≥ log n_K` and
`m = 2^j` with `e^(0.4t) ≤ m ≤ 2e^(t/2)`, the kite of (a) with `L = m` has `log L ≤ t` and
`e^(t/10) ≤ L`; for `4r_K/e^w ≤ e^(−10t)`, the sink gives `u` and `x` flying at `w` on `wing_k(u)` with
cost at most `Et` and deficit at most `3e^(−10t)`: its band is within `e^(−2t)` of `(e^t, 1.5e^t)`, it
has `Cube(w)` and is tagged `(κ, band, m)`,
`e(x) ≥ n_K(w − R_K/2) − mℓ − 3n_K L e^(−10t) ≥ n_K(w − R_K/2) − mℓ − e^(−t)` (`n_K`, `L ≤ e^t`), and
its excess is at most `Em²e^(−t)t` by (a). So Coarse holds with the constant `E`. (c) The composition
of (b) with the elimination clause of destruction. (OAI26lib: Protocols/CoarseShape.lean, Shape, shape,
Shape.scale, Shape.ends, Shape.excess, Shape.lag_bound; Protocols/Sink.lean, Wing.recover_e, Kite.sink;
Protocols/Coarse.lean, Studio, Studio.reach_coarse, Studio.coarse, Studio.calibrate; the classes in
Analytic/Calibration.lean.)

*Needs:* §§0.10, 0.11, 0.12, 0.13, 0.14 and 2.9; PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.8,
2.10 and 2.11; RankAndOrderOfVanishing §4.1.

**Checks.**

- At `t = 10`: `r = e^(−40) ≈ 4.25·10^(−18) ≤ 1/30000`; `L·drift(u) ≤ La·r = e^(10)e^(−40) = e^(−30)`,
  within `e^(−20)`; `log(3L/r) ≤ log 3 + 10 + 40 ≈ 51.1 ≤ 60`.
- `m = 2^14 = 16384` lies in `[e^(0.4t), 2e^(t/2)]` at `t = 22` (`e^(8.8) ≈ 6634`,
  `2e^(11) ≈ 119748`); the manuscript's lower bound `t³ = 10648` would also admit it, while
  `m = 8192` passes the bound `e^(0.4t)` and fails `t³`.

**Comparison with the manuscript.** For large `t` and a dyadic `m` between `t³` and `2e^(t/2)`, with
`ma = e^t`, OAI26RHE Lemma 3.130 (p. 264) fixes one interval `I`, wider than `(1, 1.5)` at each end by
some `θ` with `0 < θ < e^(−5t)`, and gives, at every width `w` for which `e^w` is an integer, a ready
packet tagged at order `m` on the band `maI` in the box of side `e^w` of an integral basis, with scaled
excess at most `Cmt` and entropy deficit at most `e^(−t)`; its constants depend on the field and the
basis. The statement here differs: `e^(0.4t) ≤ m` in place of `t³ ≤ m`; for each large `w` its own band
within `e^(−2t)` of `(e^t, 1.5e^t)` (`u` depends on `w`) in place of one interval; a cube in Hartley
coordinates (the term `n_K R_K/2`) in place of a basis box; the bound `excess ≤ Cm²e^(−t)t`, which is
the manuscript's bound with `La = e^t` and `L = m`; no ready packets; and `κ` any ring map from a Galois
`K`. In route, the averaging over band endpoints of 3.6.9 (its paragraph on that averaging, p. 262,
before Definition 3.128) is here the seed law over `u ∈ [0, 1]` with the scalarisation of 0.12(c), not
an average over endpoints and slopes; the initial bound by a full box desk with a sensor is here the
order-one Gaussian batches of 0.13(a); the claim inside the proof of Lemma 3.130 (an improvement of the
excess at a fixed large `g`, then `√t`, then `3t`) is here 2.9(b) with charge `A(t + g)`, used at
`g = A`, `t^(1/4)` and `10t`; the removal of a lowest digit (3.6.9) is the descent of 0.11(b); order `m`
comes from order one in one seed gate at the prime `2` with `L = m`, with no induction on the order and
no oscillators (3.6.12, p. 273; Definition 3.137, p. 274). The calibration of 3.6.11–3.6.12 (pp.
266–273) enters only through destruction.

### Examples

The coarse kite at `t = 10` (2.10); the advance's gap inequality at `g = L = 1` (2.6).

### Dependencies

2.6 needs 0.3, 0.8, 0.10, 1.1–1.5 and PressureLawsAndTaggedPackets §§2.1 and 2.5. 2.7 needs 0.10, 0.13,
1.1, 2.6 and PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 and 2.11. 2.8 needs 1.1, 1.5 and
PressureLawsAndTaggedPackets §2.11. 2.9 needs 0.12, 0.13, 0.14, 1.1–1.5, 2.6–2.8 and
PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and 2.11. 2.10 needs 0.10–0.14, 2.9,
PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.8, 2.10 and 2.11 and RankAndOrderOfVanishing §4.1.

## Layer 3: the cut, masks, payloads and recoding

The sharp clause of the programme turns the two steps on a kite into the cut: batches at every width on
every narrow wing, with cost at the main term `p·R_K/2` plus an error `p log(3/p) + g⁶/L`. Masks rescale
the cut to any short band; two masks dye a full batch on an arbitrary small alphabet (the payload); and
recoding integer digits along a `ℤ`-basis gives the packet estimates of PressureLawsAndTaggedPackets
§2.12 at every branch. Throughout, `ι : K → F`.

### 3.11 The cut

- (a) `Cut(P, ι, D)` means: for every narrow wing `t` (0.14(a)), every `g ≥ 1` and every `w` with
  `4r_K/e^w ≤ e^(−g)`, some batch `x` over `K` flying on `t` at `w` has `deficit_t(w, x) ≤ 4e^(−g)` and
  `cost_t(x) ≤ p_t·R_K/2 + D·(p_t log(3/p_t) + g⁶/L)`.
- (b) For `C ≥ 1`, fix a constant `s(C) ≥ 1` for which the sharp clause of 0.12(b) holds at the
  constant `10000C`, and put `c(C) = s(C) + 11`. Every statement below holds for every such choice; the
  formal library makes one.
- (c) *Theorem.* Under WAPI, for `K` Galois over `ℚ` and totally complex and `P` with the pressure laws,
  harvest, Gaussian coupons and destruction: a studio for `(ι, C)` gives `Cut(P, ι, c(C))`. Proved in
  the formal library.
- (c′) *General form.* Under WAPI, for `K` Galois over `ℚ`, `P` with the pressure laws, harvest,
  Gaussian coupons and destruction, and `ι` with `Calibrated(ι)`: a studio for `(ι, C)` gives
  `Cut(P, ι, c(C))`. The theorem (c) follows from (c′) and 2.10(c).

Route (T2). (1) For a kite `k` with base `t`, `p = p_t` and `g ≥ 1`:
`Reach(region_k, start_k + s(C)(p log(3/p) + g⁶/L), e^(−g))`, where `start_k = starting(K)` of 0.14(e).
This is the sharp clause with `M = L`, `0 < p ≤ 1`, `X = start_k ≥ 0` and the seed of the kite (0.14(e),
from the seed gate of Gates, with lag `≥ 1`), and the hard step of 2.9(b) with `c = 0` and the soft step
of 2.9(c), at `A = 10000C`, both under `Calibrated(ι)`, which 2.10(c) gives when `K` is totally complex.
(2) Given `t` narrow, `g ≥ 1` and `w`, put `r = min(p/10000, e^(−g)/4, p/(8R_K + 16(w + 1)))` (here
`w > 1` since `4r_K e^(−w) ≤ e^(−1)` and `r_K ≥ 1`) and take the kite with base `t` and this `r`; the
sink of 2.10(a) turns (1) into `u ∈ [0, 1]` and `x` flying on `wing_k(u)` at `w` with cost at most
`start_k + s(C)(…)` and deficit at most `3e^(−g)`; the fold of 0.14(a) returns to the base wing at the
extra cost `16r(w + 1)` and deficit `4r ≤ e^(−g)`. (3) `start_k + 16r(w + 1) ≤ pR_K/2 + p + 10p log(3/p)`
by the choice of `r`, and `p ≤ p log(3/p)` (`p ≤ 1/3`), so the cost is at most
`pR_K/2 + c(C)(p log(3/p) + g⁶/L)`. (OAI26lib: Protocols/Cut.lean, Cut, Studio.stretch, Studio.cutRate,
Studio.cutRate_pos, Studio.cut.)

*Needs:* §§0.10, 0.12, 0.14, 2.9 and 2.10; PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10
and 2.11.

**Checks.**

- At the largest narrow price `p = 1/3`: `p log(3/p) = (1/3)log 9 ≈ 0.7324 ≥ p`, so `p ≤ p log(3/p)`
  holds with room; it fails for `p > 3/e ≈ 1.10`, which no narrow wing reaches.
- The main term at `ℚ(i)` and `p = 1/3` is `pR_K/2 = (log 2)/6 ≈ 0.1155`.

### 3.12 Load and masks

- (a) `1 ≤ discFactor(m) ≤ 4` (PressureLawsAndTaggedPackets §2.12). For `m ≥ 1` some `L = 2^k` has
  `m ≤ L ≤ 2m` and `L² ≤ m²·discFactor(m)`. Put
  `load(K, D, ℓ, m, w, g) = w + m(discFactor(m)·R_K/2 + D log(2/ℓ)) + Dg⁶/ℓ`; for `D ≤ C`, `0 < ℓ ≤ 1`
  and `g ≥ 1`, `load(K, D, ℓ, m, w, g) + (C − D) ≤ load(K, C, ℓ, m, w, g)`. Put `paint(D) = 10⁸·D`.
- (b) For a wing `t` and a batch `x` over `K`: `h(x) = mμ_(L·b)(L·e_t(x) + (L/q_t)cost_t(x))` and
  `(L/q_t)p_t = L²/m`. If `D ≥ 1`, `g ≥ 1`, `0 < ℓ ≤ 1`, `ℓ ≤ 16ℓ_(L·b)`, `L² ≤ m²·discFactor(m)`,
  `e_t(x) ≤ (w + 12g + 1)/L` and `cost_t(x) ≤ p_t R_K/2 + D(p_t log(3/p_t) + (8g)⁶/L)`, then
  `h(x) ≤ mμ_(L·b)·load(K, paint(D), ℓ, m, w, g)`.
- (c) A *mask* for `(ι, D, b, ℓ, m, w, g)` is a batch `x` over `K` sealed `(ι, b, m, w + 12g)` with
  `n_K(w + 12g − R_K/2 − m e^(−g)/10) − mℓ_b ≤ e(x)` and `h(x) ≤ mμ_b·load(K, D, ℓ, m, w, g)`.
- (d) *Theorem.* Under the pressure laws: if `Cut(P, ι, D)` with `D ≥ 1`, `b` is a band with
  `b_b ≤ 3a_b/2`, `0 < ℓ ≤ 1` with `ℓ ≤ 16ℓ_b`, `m ≥ 1`, `r_K ≤ e^w` and `g ≥ 1`, there is a mask for
  `(ι, paint(D), b, ℓ, m, w, g)`.

Route. (a) (T1) `L = m` when `m` is a power of `2`, and otherwise the power of `2` in `(m, 2m]` (Mathlib
`exists_nat_pow_near`), with `L² ≤ 4m²`; `load(C) − load(D) = (C − D)(m log(2/ℓ) + g⁶/ℓ) ≥ C − D`, the
factor being at least `g⁶/ℓ ≥ 1`. (b) (T2) The identities from the definitions (`μ_(L·b) = μ_b/L`,
`q_t = (m/L)p_t`, `a·m·μ_high = q_t`); the bound from `ℓ ≤ 32p_t ≤ 64q_t`, `log(3/p_t) ≤ 10 log(2/ℓ)`,
`(L/q_t)p_t ≤ m·discFactor(m)` and `(L/q_t)D(8g)⁶/L + 12g + 1 ≤ (8⁶·64 + 13)Dg⁶/ℓ ≤ 10⁸Dg⁶/ℓ`. (d) (T2)
`L` from (a); the narrow wing `t` with band `(1/L)·b`, order `m`, this `L` and `a = a_b/L` (0.14(a)), whose
high band is `b`; the cut at `(8g, w + 12g)`, whose hypothesis `4r_K ≤ e^(w + 4g)` holds;
`e_t ≤ (w + 12g + 1)/L` (0.14(a)); the recovery of entropy from the deficit (2.10(a)) with
`L·4e^(−8g) ≤ m e^(−g)/10`; then (b). (OAI26lib: Protocols/Load.lean, load, load_slack, disc, dyad, paint,
Wing.height_cost, Wing.pricing, Wing.pay, Mask, Cut.mask; Sharp/Target.lean, discFactor.)

*Needs:* §§0.10, 0.14, 2.10 and 3.11; PressureLawsAndTaggedPackets §§1.10, 2.5 and 2.12; Mathlib
`exists_nat_pow_near`.

**Checks.**

- `m = 3`: `L = 4` and `L² = 16 ≤ 9·4 = 36`; with the factor `1` in place of `4`, `16 ≤ 9` fails, so
  the factor `4` of `discFactor` is needed off the powers of `2`. `m = 8`: `L = 8` and `64 ≤ 64·1`.
- `load(ℚ, 1, log 2, 1, 0, 1) = log(2/log 2) + 1/log 2 ≈ 1.059660 + 1.442695 = 2.502355`.
- `8⁶·64 + 13 = 16777229 < 10⁸`.

### 3.13 Dyeing and the payload

- (a) A finite `B ⊆ 𝒪_K` is *w-small* if `abs(σ(c)) ≤ e^w` for `c ∈ B` and `σ ∈ Arch K`; a batch *uses*
  `B` if all its signal values lie in `B`. A batch using a w-small `B` lies in `Cube(w + 2)`.
- (b) *Theorem (dye).* Under WAPI and the pressure laws, for `K` Galois and `N` nonempty: for a mask `x`
  on lanes `N` for `(ι, D, b, ℓ, m, w, g)` with `m ≥ 1`, `r_K ≤ e^w` and `g ≥ 1`, a w-small `B` and a batch
  `v` on lanes `N` using `B`, some batch `y` on lanes `N` uses `B`, is tagged `(ι, b, m)`, receives the
  signal of `v` (`Carries(v, signal; y, signal)`) and has `e(y) ≥ e(v) − mℓ_b − n_K m e^(−g)/4` and
  `h(y) ≤ h(v) + mμ_b·load(K, D, ℓ, m, w, g)`. Under WAPI, for `K` Galois, masks pass to copies.
- (c) `Payload(P, ι, C)` means: for every band `b` with `b_b ≤ 2a_b`, `m ≥ 1`, `w` with `r_K ≤ e^w`,
  nonempty w-small `B ⊆ 𝒪_K` and `g ≥ 1`, some batch `x` over `K` tagged `(ι, b, m)` uses `B` and has
  `e(x) ≥ log#B − mℓ_b − n_K m e^(−g)` and `h(x) ≤ mμ_b·load(K, C, ℓ_b, m, w, g)`.
- (d) *Theorem (payload).* Under WAPI and the pressure laws, for `K` Galois: `Cut(P, ι, D)`, `D ≥ 1` and
  `paint(D) + 1 ≤ C` give `Payload(P, ι, C)`.

Route. (a) (T1) `abs(har_σ(c)) ≤ 2·abs(σ(c)) ≤ 2e^w ≤ e^(w+2)/2`, as `4 ≤ e²`. (b) (T2) The stain of
`v` by `x` (0.10(d)) gives `y` tagged on `b`, carrying the signal of `v`, with values among those of
`v`, `ht_y ≤ ht_x + ht_v` and `e_y = e_x + e_v − combine`; the combine is at most the cube cap (0.4(c))
at width `w + 12g + e^(−g)/20` (`x` in `Cube(w + 12g)`, `v` in `Cube(w + 2)`); with the entropy bound of
the mask the loss is at most `mℓ_b + n_K m e^(−g)/4`. (d) (T2) Split `b` into overlapping halves `l`, `r`
(0.1(d): ratios at most `3/2`, `ℓ_b ≤ 16ℓ_l` and `≤ 16ℓ_r`, `ℓ_l + ℓ_r ≤ ℓ_b + e^(−g)/2`,
`(μ_l + μ_r)X ≤ μ_b(X + 1)` for `X = load(K, paint(D), ℓ_b, m, w, g)`); masks on `l` and `r` with
`ℓ = ℓ_b` (3.12(d)); spread both over the product of their lane sets (0.3(b)); the full batch on `B`
(0.4(d): entropy `log#B` per lane, height `0`); dye it by the first mask, then by the second; the tags
on `l` (carried) and on `r` give the tag on `b` (0.1(c)); entropy at least
`log#B − m(ℓ_l + ℓ_r) − n_K m e^(−g)/2 ≥ log#B − mℓ_b − n_K m e^(−g)`; height at most
`m(μ_l + μ_r)X ≤ mμ_b(X + 1) ≤ mμ_b·load(K, C, …)` by 3.12(a). (OAI26lib: Protocols/Dye.lean, Small, Uses,
Small.cubic, Mask.copy, Mask.dye; Protocols/Payload.lean, Payload, Cut.payload. The files Sharp/Payload/Mix.lean
and Sharp/Payload/Beacon.lean serve the digit layouts of PressureLawsAndTaggedPacketsPartX
and are not used here.)

*Needs:* §§0.1, 0.3, 0.4, 0.10, 3.11 and 3.12; PressureLawsAndTaggedPackets §§1.10, 2.1 and 2.5.

**Checks.**

- In `ℚ(i)`, `c = 1 + i` has `abs(σ(c)) = √2` at both embeddings and `har_σ(c) ∈ {2, 0}`; so `{c}` is
  w-small at `w = log √2 ≈ 0.3466`, and `abs(har_σ(c)) = 2 ≤ 2√2 ≈ 2.83` and
  `2 ≤ e^(2.3466)/2 ≈ 5.22`, as (a) asserts.

### 3.14 Recoding and the packets

- (a) For `ι : K → F`, `f : α → ℤ` and a desk `x`, `PowerTag(ι, b, m, x, f)` (`f` read in `𝒪_K`) gives
  `PowerTag(j, b, m, x, f)` (`f` read in `𝒪_F`) for every ring map `j : F → F`.
- (b) For a finite `B ⊆ ℤ` with `abs(z) ≤ e^w` on `B`, its image `digits(B)` in `𝒪_K` is w-small and has
  `#B` elements.
- (c) *Theorem (recode).* Under WAPI and the pressure laws, for `K` Galois: for a batch `x` over `K`
  tagged `(ι, b, m)` using `digits(B)` and a `ℤ`-basis `(v_i)_(i∈I)` of `𝒪_F`, some batch `y` over `F`,
  tagged `(j, b, m)` for every ring map `j : F → F`, all of whose coordinates in that basis lie in `B`,
  has `e(y) = n_F·e(x)` and `h(y) ≤ n_F·h(x)`.
- (d) `λ_K = 2(n_K + R_K + r_K)` has `2 ≤ λ_K`, `2n_K ≤ λ_K`, `2R_K ≤ λ_K` and `2r_K ≤ λ_K`. For `C ≥ 1`,
  `C + 8λ_K + Cλ_K⁶ ≤ D`, `m ≥ 1`, `0 < ℓ ≤ 1` and real `w`, `g`:
  `load(K, C, ℓ, m, w + λ_K, λ_K g) ≤ w + mD log(2/ℓ) + Dg⁶/ℓ`.
- (e) *Theorem (packets).* Under WAPI and the pressure laws, for `K` Galois, `ι : K → F` and `C`, `D` as
  in (d): `Payload(P, ι, C)` and `Payload(P, j, C)` for every ring map `j : F → F` give `Packets(P, D)`
  (PressureLawsAndTaggedPackets §2.12).

Route. (a) (T1) The transport of power tags along ring maps (0.1(b): `PowerTag` through `ι` of `f`
gives `PowerTag` through `ι′` of `k ∘ f` when `ι′ ∘ k = ι`), with `ι′ = j`: `j` is a `ℚ`-algebra map of
the finite-dimensional `F` (Mathlib `RingHom.toRatAlgHom`), hence bijective (Mathlib `AlgHom.bijective`),
and `k = j⁻¹ ∘ ι` has `j ∘ k = ι` and fixes the integers. (b) (T1) Integers map to themselves under every
embedding, and `ℤ → 𝒪_K` is injective. (c) (T2) The letters of `y` are maps `a : I → (letters of x)`;
the desk is a merge of `#I` copies of the desk of `x` (0.2(b): entropies add, the height is at most the
sum); the signal of lane `l` is `Σ_i f(a_i, l)·v_i`, with `f(a, l) ∈ B` the integer whose image is the
signal of `x`; it is injective because the signal of `x` is; each lane is a sum of constants `v_i` times
integer signals carried from `x` along the `i`-th projection, tagged through every `j` by (a) and 0.1(b);
`#I = n_F` (Mathlib `NumberField.RingOfIntegers.rank`). (d) (T1) `R_K ≥ 0`, `r_K ≥ 1`; `Cλ_K⁶ ≤ D`;
`log(2/ℓ) ≥ log 2 ≥ 1/2` and `discFactor(m)R_K/2 ≤ 2R_K ≤ λ_K`, so
`discFactor(m)R_K/2 + C log(2/ℓ) + λ_K ≤ (C + 8λ_K)log(2/ℓ) ≤ D log(2/ℓ)`; multiply by `m ≥ 1`. (e) (T1
given (a)–(d)) The branch clause is `Payload(P, j, C)` with `load(C) ≤ load(D)` (3.12(a)); for the
second clause apply `Payload(P, ι, C)` at width `w + λ_K` (`r_K ≤ e^(λ_K) ≤ e^(w + λ_K)` for `w ≥ 0`),
precision `λ_K·g` and the alphabet `digits(B)`, then (c):
`e(y) ≥ n_F(log#B − mℓ_b − n_K m e^(−λ_K g)) ≥ n_F(log#B − mℓ_b − m e^(−g))`, since
`n_K e^(−λ_K g) ≤ n_K e^(−2n_K g) ≤ e^(−g)` for `g ≥ 1`, and
`h(y) ≤ n_F mμ_b·load(K, C, ℓ_b, m, w + λ_K, λ_K g) ≤ n_F mμ_b(w + mD log(2/ℓ_b) + Dg⁶/ℓ_b)` by (d),
`ℓ_b ≤ log 2`. (OAI26lib: Protocols/Recode.lean, digit_tag, digits, dig_small, recode; Protocols/Spin.lean, lint,
lint_bound, Payload.absorb, Payload.packets.)

*Needs:* §§0.1, 0.2, 3.12 and 3.13; PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5 and 2.12; Mathlib
`RingHom.toRatAlgHom`, `AlgHom.bijective`, `NumberField.RingOfIntegers.rank`.

**Checks.**

- `n_K e^(−λ_K g) ≤ e^(−g)` at `n_K = 1`, `g = 1`: `λ_ℚ ≥ 4` gives `e^(−4) ≈ 0.0183 ≤ e^(−1) ≈ 0.3679`; at
  `n_K = 2`, `g = 1` the route's bound `n_K e^(−2n_K g)` is `2e^(−4) ≈ 0.0366 ≤ e^(−1)`, and the
  quantity itself is at most `2e^(−6) ≈ 0.0050`, since `λ_K ≥ 2(2 + 0 + 1) = 6`.
- At `K = ℚ` with `r_ℚ = 1`: `λ_ℚ = 4`, and (d) asks `D ≥ C + 32 + 4096C`, that is `D ≥ 4129` at `C = 1`.

### Examples

The w-small set `{1 + i}` of `ℚ(i)` (3.13); `discFactor` and the dyadic `L` at `m = 3` and `m = 8` (3.12);
the absorption constant over `ℚ` (3.14).

### Dependencies

3.11 needs 0.10, 0.12, 0.14, 2.9, 2.10 and PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10 and
2.11. 3.12 needs 0.10, 0.14, 2.10, 3.11, PressureLawsAndTaggedPackets §§1.10, 2.5 and 2.12 and Mathlib.
3.13 needs 0.1, 0.3, 0.4, 0.10, 3.11, 3.12 and PressureLawsAndTaggedPackets §§1.10, 2.1 and 2.5.
3.14 needs 0.1, 0.2, 3.12, 3.13, PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5 and 2.12 and Mathlib.

## Layer 4: the propagation theorem

The propagation theorem composes the coarse step, the cut, the payload and recoding at one base field,
the splitting field of `X² + 1`, so that the constant of the packet estimates depends only on the gate
constant. A comparison with the manuscript's localized packet estimate closes the layer.

### 4.15 Propagation: the term that closes the class of packets

- (a) A number field with a square root of `−1` is totally complex. The splitting field `K₀` of `X² + 1`
  over `ℚ` is a number field, Galois over `ℚ`, has a square root of `−1`, and has a ring map into every
  number field that has one.
- (b) *Theorem.* Assume WAPI. For every `C ≥ 1` there is `D ≥ 1` such that for every number field `F`
  Galois over `ℚ` with a square root of `−1`, every scene `S` and every setup `P` over `(F, S)` with the
  pressure laws, harvest, Gaussian coupons, destruction and `Engines(P, C)`
  (PressureLawsAndTaggedPackets §2.10): `Packets(P, D)` (PressureLawsAndTaggedPackets §2.12) and
  `P(1/2)`. The library's `D` is `k + 8λ_(K₀) + k·λ_(K₀)⁶` with `k = paint(c(C)) + 1 = 10⁸·c(C) + 1`
  (3.11(b), 3.12(a), 3.14(d)): it depends on `C` only, not on `F`. Proved in the formal library.
- (b′) *General form.* Assume WAPI. Let `C ≥ 1`, let `K` be a number field Galois over `ℚ` and totally
  complex, `k = paint(c(C)) + 1` and `D_K(C) = k + 8λ_K + k·λ_K⁶`. For every number field `F` Galois over
  `ℚ` with a ring map `K → F`, every scene `S` and every setup `P` over `(F, S)` with the pressure laws,
  harvest, Gaussian coupons, destruction and `Engines(P, C)`: `Packets(P, D_K(C))` and `P(1/2)`. The
  theorem (b) is (b′) at `K = K₀`, with (a).
- (c′) *The field as its own base.* For a number field `F` Galois over `ℚ` and totally complex, (b′) at
  `K = F` and `ι = id` gives `Packets(P, D_F(C))` and `P(1/2)` for every setup over `(F, S)` with these
  hypotheses, with a constant that depends on `F`.

Route. (a) (T1) A real embedding `e` would give `e(i)² = −1 < 0` (Mathlib
`NumberField.InfinitePlace.embedding_of_isReal`, `NumberField.InfinitePlace.not_isReal_iff_isComplex`);
the splitting field is normal (Mathlib `Polynomial.SplittingField.instNormal`) and separable in
characteristic zero (Mathlib `Algebra.IsSeparable.of_integral`), hence Galois (`isGalois_iff`); it
contains a root of `X² + 1` (`Polynomial.SplittingField.splits`) and lifts into `F`
(`Polynomial.SplittingField.lift`), where `X² + 1 = (X − i)(X + i)` splits. (b) (T1 as a composition)
`F` is totally complex by (a); a ring map `ι : K₀ → F` by (a); `Engines(P, C)` gives studios for
`(ι, C)` and for `(j, C)` for every ring map `j : F → F`, `K₀` and `F` being Galois and totally complex;
3.11(c) gives `Cut(P, ·, c(C))`, 3.13(d) (`paint(c(C)) + 1 ≤ k`) gives `Payload(P, ·, k)`, and 3.14(e)
(`k + 8λ + kλ⁶ ≤ D`) gives `Packets(P, D)`; `P(1/2)` is the second component of 2.10(c) for `ι`, `K₀`
being totally complex. (b′) The same composition at `K`; `F` is totally complex because a real place of
`F` would restrict along `K → F` to a real place of `K` (Mathlib `NumberField.isTotallyComplex_of_algebra`
with the algebra structure of the ring map). (c′) (b′) with `K = F`. (OAI26lib: Protocols/IField.lean, tc_of_i,
common_field; Protocols/Propagate.lean, propagate; the statement Propagate in Sharp/Flowering.lean.)

*Needs:* §§2.10, 3.11, 3.12, 3.13 and 3.14; PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10,
2.11 and 2.12; RankAndOrderOfVanishing §4.1; Mathlib `Polynomial.SplittingField`,
`Polynomial.SplittingField.lift`, `Polynomial.SplittingField.splits`,
`Polynomial.SplittingField.instNormal`, `isGalois_iff`,
`Algebra.IsSeparable.of_integral`, `NumberField.IsTotallyComplex`,
`NumberField.InfinitePlace.embedding_of_isReal`, `NumberField.InfinitePlace.not_isReal_iff_isComplex`,
`NumberField.isTotallyComplex_of_algebra`.

**Checks.**

- `K₀ ≅ ℚ(i)` has `n = 2`, `d = −4` and `R_(K₀) = log 2 ≈ 0.6931`. The field `ℚ(√−2)` is totally
  complex and has no square root of `−1`, so the converse of the first claim of (a) fails; (b′) at
  `K = ℚ(√−2)` covers `F = ℚ(√−2)`, which (b) does not, with a constant that depends on `K`.
- `ℚ(√2)` has a real embedding and no square root of `−1`; it is excluded by both (b) and (b′).

**Where the inputs are proved.** The packet estimates of PressureLawsAndTaggedPackets §2.12 are proved,
for the setups of (b), by the theorem of (b). Its hypotheses are discharged elsewhere in the twelve-part
development. Destruction is PressureLawsAndTaggedPackets §5.8, under WAPI, from the pressure laws,
harvest and rebates, its caps being PressureLawsAndTaggedPackets §2.13 and its second clause resting on
the route through zeros named in the Conventions. The other inputs are the subjects of other parts: WAPI
of PressureLawsAndTaggedPacketsPartIII, from its prism statement; the pressure laws, harvest (which
takes the qualitative prime number theorem, Mathlib `Chebyshev.tendsto_theta_div_atTop`), rebates and
Gaussian coupons (from the sensor laws of PressureLawsAndTaggedPackets §2.5 at a finite place of `F` of
degree one) of PressureLawsAndTaggedPacketsPartIV; and `Engines(P, C)`, the gate step, stated in
PressureLawsAndTaggedPacketsPartV and proved in PressureLawsAndTaggedPacketsPartX, for every Galois `F`,
every scene with tripods and every setup with the pressure laws. This roadmap does not compose these
into an unconditional statement. In the formal library (paths under `lean/OAI/NumberTheory/`), the
uniform fees (EllipticRank/Ambient/Fees.lean and EllipticRank/Ambient/Score.lean) compose the gate step,
the propagation theorem, harvest, rebates and destruction at every host of a Galois field with a square
root of `−1`, with the uniform constant `max(10⁸D, 10¹²)`, and use the monotonicity of the packet
estimates in their constant (EllipticRank/Ambient/Toll.lean); the two clauses of the packet estimates
are applied in RankCircuits/Frost/Swatch.lean, to cubes in a `ℤ`-basis of the ring of integers and to
cubes of rational integers; BSD/RADCOM/C02/Market/Sources.lean applies 3.11(c) and 3.13(d) directly.

### 4.16 The manuscript's statements and the library's

This section is a comparison and states no target. OAI26RHE states Theorem 3.24 (localized packet
estimate, p. 122) for a Galois `K` with its embeddings, a base of dimension `b + 1` with a unit vector
and tripod factors, and a finite list of data (a sector, a basis and a box, a branch, a band of
logarithmic length at most `.61`, an order `m ≥ 1`, `0 < ε ≤ 1`): one finite family of pressure systems,
the same for the whole list and with ordinary minimal heights, carries for each datum a packet of the
sector's type whose averages over the systems obey a lower bound for entropy per unit mass and an
upper bound for height per unit mass; §3.6 (p. 242) argues the half-space case, assembled in 3.6.17
(p. 284). This roadmap proves 4.15(b) with the packet estimates of PressureLawsAndTaggedPackets §2.12
and does not claim Theorem 3.24.

Against the half-space case of Theorem 3.24 the packet estimates differ as follows: (1) half-space only,
with no sector, mass, type or aperture; (2) one given setup, with no family of systems, no average and
no ordinary minimal height; (3) the coefficient field is the field `F` of the setup, Galois with a
square root of `−1`, where the manuscript takes any Galois field; (4) a branch is a ring map `F → F`,
where the manuscript takes a Galois element with a conjugated basis (for Galois `F` the two sets
coincide); (5) the alphabet is any finite nonempty `B ⊆ 𝒪_F` in the ball of radius `e^w` at every
embedding (`r_F ≤ e^w`), with entropy `log#B − …`, where the manuscript takes a box of integral side in
an integral basis; (6) there is no basis term; (7) the band ratio is at most `2` (`ℓ ≤ log 2`), where the
manuscript asks `ℓ ≤ .61`; (8) the loss is `n_F·m·e^(−g)` with `g ≥ 1`, where the manuscript has a loss
linear in `ε` with `0 < ε ≤ 1`; (9) the height error is `C·g⁶/ℓ`, where the manuscript has a logarithm of
an expression in the base dimension, `R_K` and the box over `εℓ`; (10) the discriminant coefficient
`m/2` holds only for `m` a power of `2` and is `2m` otherwise (`discFactor`); (11) the constant `D`
depends on the gate constant `C` through 4.15(b), uniformly in `F`, where the manuscript's constant is
absolute; (12) tags are memberships in the `m`-th power of the branch ideal on every band strictly
inside `b`, at every frame and finite place, and a packet is a batch with entropy and height per lane;
(13) the second clause (all branches at once, integer coordinates in a given `ℤ`-basis, no discriminant
term) has no counterpart in Theorem 3.24. Besides, `P(1/2)` comes out of the same theorem, where the
manuscript counts prime ideals in §3.8 (p. 287).

The routes differ in five ways: (R1) no induction on the order: the manuscript argues its estimates
(S), (H) and (O) of 3.6.12 (p. 273) together by induction along `m = Lq` through Lemma 3.138 (p. 276),
while order `m` is reached here from order one in one seed gate (PressureLawsAndTaggedPackets §2.9,
inside Gates; the seed transaction of PressureLawsAndTaggedPacketsPartVII and the proof of the gate
step in PressureLawsAndTaggedPacketsPartX) and the sharp clause of 0.12(b) is applied to one region
(3.11); (R2) calibration is used at order one only, for the sensor bands of a plan (2.8), where
3.6.11–3.6.12 subtract a quadratic form at order `m`; the cost here subtracts nothing, its lower bound being harvest and the main term `p·R_K/2`
entering as the cost of the seed; (R3) the oscillators of Definition 3.137 (p. 274) and the estimate (O)
have no counterpart, and (S) and (H) appear merged in the sharp clause; (R4) the hypothesis of Lemma
3.138, the weak estimate at the lower order, is replaced by calibration (soft and hard steps, 2.9) or by
harvest with the premium `prem(K, C, D)` (hard and coarse steps); (R5) the energy increments of Lemma
3.138 become `e^(−g)(1 + t)` and `Ag⁴(max(0, d) + e^(−g) + 1/M)` (0.12(a)), with the final error `g⁶/L`.
The encoding of 3.6.14–3.6.16 (pp. 278–282) corresponds to the plans, trials, slim specialisation,
finance and advance of 1.1–2.6, the encoding itself being the digit layouts of
PressureLawsAndTaggedPacketsPartX; the branches of 3.6.17 obtained by recoding correspond to the
branch clause through a studio for every `j : F → F`, and its integral-basis boxes to the second
clause through 3.14(c).

*Needs:* §4.15; PressureLawsAndTaggedPackets §2.12.

### Examples

The field `ℚ(i)` as the base `K₀` and the field `ℚ(√−2)` as a base of (b′) (4.15).

### Dependencies

4.15 needs 2.10, 3.11, 3.12, 3.13, 3.14, PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10,
2.11 and 2.12, RankAndOrderOfVanishing §4.1 and Mathlib. 4.16 needs 4.15 and PressureLawsAndTaggedPackets
§2.12.

## Downstream consumers

- SimultaneousArithmeticRealization, in its uniform fees, applies 4.15(b) at the gate constant to
  obtain `D`, takes the uniform constant `max(10⁸D, 10¹²)`, and uses 4.15(a) for `ℚ(i)`; it needs the
  form of 4.15(b) whose constant does not depend on `F`.
- InterpolationAtRetainedPlaces takes the packet estimates of PressureLawsAndTaggedPackets §2.12 as a
  hypothesis, discharged through the uniform fees above.
- The end goals named in the Summary (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing,
  TateShafarevichFiniteness) receive the packet estimates through the source collection's assemblies
  named at the end of 4.15.

## Scope and ownership

This roadmap owns the perturbation plans, their quantities and the statements of Layer 1; readiness,
the advance, tuning, safety, the hard and soft steps, the margin from calibration, the two steps on a
kite, the shape of a coarse kite, the sink and the coarse step of Layer 2; the cut, load, masks, dyeing,
the payload, recoding and the absorption of Layer 3; and the propagation theorem with its general forms
in Layer 4.

This roadmap also owns Layer 0, the working calculus of the high-frequency step of the development,
whose subject is that of its eleventh part (PressureLawsAndTaggedPacketsPartXI): the coarse step and the
cut cannot be stated or proved without it. Layer 0 includes the consequences of the flow laws (0.2(e))
and the counting of lattice points of `𝒪_K` in Hartley boxes (0.4(b)), whose subject is that of the
fourth part (PressureLawsAndTaggedPacketsPartIV), and the Ruzsa inequality for the entropy of a flow
(0.8(a)), whose subject is that of the fifth part (PressureLawsAndTaggedPacketsPartV); each is stated at
the generality its uses here need.

Stated by PressureLawsAndTaggedPackets and cited above: signal models and ghost components (its
§§1.3–1.4); setups, desks, tickets, tags, power tags, vanishing, dominance and carrying (its
§§1.5–1.9); batches, cubes and the excess (its §1.10); the edge and the target (its §1.11); WAPI (its
§2.1), Probing (its §2.2), Grading (its §2.3), the pressure laws (its §2.5), harvest (its §2.6),
Gaussian coupons with `vol_K`, `feeG` and `span` (its §2.8), upgrades, free reads, Scale, Fit, the
rate and seed gates (its §2.9), designs, Good, Works, Gates and Engines (its §2.10), caps, the coarse
input, calibration and destruction (its §2.11), and `discFactor`, the tiling radius and the packet
estimates (its §2.12); named in prose, caps from the pressure laws and rebates (its §2.13) and the
derivation of destruction (its §5.8). Stated by
RankAndOrderOfVanishing: the statement `P(σ)` (its §4.1). Mathlib has the field theory of 4.15(a), the
bijectivity of algebra endomorphisms of a finite-dimensional field, the rank of a ring of integers and
the measure theory of 0.4(b).

This roadmap does not treat the instances of the interfaces (WAPI, the pressure laws, harvest, rebates,
Gaussian coupons, destruction, engines) and does not compose them into an unconditional statement; it
does not claim the manuscript's Theorem 3.24, which 4.16 only compares. *Studio* here is not the studio
of other developments of the source collection, and *payload* and *mask* are not those of other
roadmaps of the repository.

## Exact supplier contracts

### From Mathlib

- `Polynomial.SplittingField`, `Polynomial.SplittingField.lift`, `Polynomial.SplittingField.splits` and
  `Polynomial.SplittingField.instNormal`: the splitting field of a polynomial over a field, its lift
  into any field in which the polynomial splits, and its normality (4.15(a)).
- `isGalois_iff` and `Algebra.IsSeparable.of_integral`: Galois is separable and normal, and an integral
  extension in characteristic zero is separable (4.15(a)).
- `NumberField.IsTotallyComplex`, `NumberField.InfinitePlace.embedding_of_isReal`,
  `NumberField.InfinitePlace.not_isReal_iff_isComplex` and `NumberField.isTotallyComplex_of_algebra`:
  total complexity, the real embedding of a real place, and the passage of total complexity to an
  extension (4.15(a), (b′)).
- `RingHom.toRatAlgHom` and `AlgHom.bijective`: a ring map of fields of characteristic zero is a
  `ℚ`-algebra map, and an algebra endomorphism of a finite-dimensional simple algebra is bijective
  (3.14(a)).
- `NumberField.RingOfIntegers.rank`: `𝒪_F` has `ℤ`-rank `[F : ℚ]` (3.14(c)).
- `exists_nat_pow_near`: for `x ≥ 1` and `y > 1` some `n` has `yⁿ ≤ x < y^(n+1)` (3.12(a)).
- `MeasureTheory.measure_biUnion_finset` and `MeasureTheory.measure_mono`: additivity of a measure on a
  finite disjoint union and monotonicity (0.4(b)).
- `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos` and `Real.one_sub_inv_le_log_of_pos`: the
  elementary inequalities `x + 1 ≤ e^x`, `log x ≤ x − 1` and `1 − 1/x ≤ log x` (0.4, 0.10).
- `Real.exp`, `Real.log`, `Filter.atTop`, `Filter.Frequently` and `sInf`: the notions of 0.12.
- `Chebyshev.tendsto_theta_div_atTop`: named only, as the analytic input of harvest's instance.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §§1.3–1.5: signal models with the cut law and the product rule, ghost components and the ideal
  `branch(v, 0)`, worlds, tags and carrying; used in 0.1 and 0.2(d).
- §§1.6–1.8: tests, flows, contexts, dominance and the flow laws; used in 0.2.
- §1.9: setups, desks, `H_x`, `e_x`, `ht_x`, tickets, `liquid`, `Vanish`, `Tag_x`, `PowerTag` with its
  passage to lower orders and inner bands.
- §1.10: batches, `Tagged`, `Cube`, the excess, and the Hartley comparison of cubes and absolute values.
- §1.11: `edge` and `target_K`.
- §2.1: WAPI, with the tag rule for Galois `K`.
- §§2.2, 2.3 and 2.5: Probing, Grading (fresh desks, monotone tickets, merges, images, kernels and
  blocks) and the pressure laws with the sensor clause.
- §2.6: harvest, in its clause for a Galois field mapped into the field of the setup.
- §2.8: Gaussian coupons, `vol_K`, `feeG_b`, `span`, alphabets and forecasts.
- §2.9: Upgrade, Free, Scale, Fit, `rate` and SeedGate.
- §2.10: designs, Good in both modes, Works, Gates with its perturbation clause, and Engines.
- §2.11: Caps, Coarse, Calibrated and destruction with its two clauses.
- §2.12: `discFactor`, the tiling radius `r_F` with its tiling, and the packet estimates
  `Packets(P, C)` with their branch clause and their clause for all branches.
- Named in prose and not a prerequisite: §2.13, caps from the pressure laws and rebates; §5.8, the
  derivation of destruction; and §§5.3–5.4.

### From TauCetiRoadmap.RankAndOrderOfVanishing

- §4.1: the statement `P(σ)`, used at `σ = 1/2` as a conclusion of 2.10(c) and 4.15(b).

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*,
  OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed): Theorem 3.24
  (p. 122), §3.6 (p. 242), 3.6.9 with Definition 3.127 (p. 261), Definition 3.128 (p. 262), Lemma 3.130
  (p. 264), 3.6.11 (p. 266), 3.6.12 (p. 273), Definition 3.137 (p. 274), Lemma 3.138 (p. 276),
  3.6.14–3.6.16 (pp. 278–282), 3.6.17 (p. 284), §3.8 (p. 287).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math at commit 25d68c0, folder `lean/OAI/NumberTheory/RankCircuits` (Lean 4 with Mathlib; machine-written, not
  refereed): the folder `Sharp/Protocols`, the files `Sharp/LP.lean` and `Sharp/LP/`, `Sharp/Target.lean`,
  `Sharp/Flowering.lean`, `Analytic/Marker.lean`, `Analytic/Calibration.lean`, `Analytic/Box.lean`,
  `DeskTheory/Core.lean`, `DeskTheory/Vanish.lean`, `Flow/Motion.lean` and `Frost/Swatch.lean`, cited by
  path and declaration in the sections above; and, outside that folder, the consumer files `Fees.lean`,
  `Score.lean` and `Toll.lean` of `lean/OAI/NumberTheory/EllipticRank/Ambient/` and
  `lean/OAI/NumberTheory/BSD/RADCOM/C02/Market/Sources.lean`, named in 4.15.
