# Roadmap: two-step nilpotent Galois groups of imaginary quadratic fields

**Summary.** For a number field `K`, let `G_K^2` be the Galois group of the compositum of all
finite Galois extensions of `K` whose Galois group is nilpotent of class at most `2`, and
`G_K^2(ℓ)` its maximal pro-`ℓ` quotient. Koymans and Pagano prove that these groups do not
determine `K`. For a prime `ℓ` and imaginary quadratic fields `K₁`, `K₂` with class numbers prime
to `ℓ`, the groups `G_{K₁}^2(ℓ)` and `G_{K₂}^2(ℓ)` are isomorphic as topological groups, provided
that at `ℓ = 2` the prime `2` is inert in both fields, and at `ℓ = 3` neither `K_i ⊗ ℚ₃` is
isomorphic to `ℚ₃(ζ₃)`. Since a profinite group of nilpotency class at most `2` is the product of
its maximal pro-`ℓ` quotients, the full groups `G_K^2` of `ℚ(√−11)`, `ℚ(√−19)`, `ℚ(√−43)`,
`ℚ(√−67)` and `ℚ(√−163)` are all isomorphic, so two non-isomorphic number fields can have
isomorphic two-step nilpotent Galois groups. The condition at `2` cannot be dropped: `G^2` of
`ℚ(√−7)` is not isomorphic to those five. The reason is a positive result: for every number field
`K`, a group-theoretic property of characters singles out the quadratic character `χ₋₁` of
`K(√−1)/K`, so its kernel is preserved by every automorphism of `G_K^2(2)`. Independently, for the
fields of the theorem the kernel of the cyclotomic character is preserved by every automorphism of
`G_K^2(ℓ)`, a property of weakly Rado groups.

The proof attaches to `G_K^2(ℓ)` the data of DecoratedRadoGroups: the vertices are the places `v`
of `K` with `q(v) ≡ 1 mod ℓ` together with the cyclotomic and anticyclotomic `ℤ_ℓ`-extensions,
each with a character `π_v`, and the labels `λ(x, y) = π_x(Frob_y)` record the cup products
`π_x ∪ π_y`. Class field theory, Poitou–Tate and Tate's tame relation show that `G_K^2(ℓ)` is a
two-step nilpotent pro-`ℓ` group on this graph, Hilbert reciprocity gives the reciprocity law at
`ℓ = 2`, and Chebotarev's theorem in auxiliary fields `K(S₀, m)` shows that the graph is weakly
Rado. DecoratedRadoGroups then supplies the isomorphism.

The roadmap consumes DecoratedRadoGroups, for decorated graphs, the groups on `(Ω, f, g)` and the
isomorphism and characteristic-kernel theorems; ClassFieldTheory, for global and local reciprocity,
local invariants and Hilbert reciprocity; GlobalNumberFields, for ray class groups and their exact
sequence; ArithmeticGaloisDuality, for the local–global principle in degree two with its dyadic
exception; and Tau Ceti's Chebotarev density theorem, maximal pro-`p` quotients and tame
presentation.

Layer 0 is group theory: the class-two quotients, the product decomposition of pronilpotent groups,
and inflation from abelian quotients, with the consequence for cup products and Tate's vanishing.
Layer 1 shows that `G_K^2(ℓ)` is a weakly Rado group for odd `ℓ`, Layer 2 does the same at
`ℓ = 2`, and Layer 3 proves the theorems and verifies the hypotheses for the five fields.

## Conventions

- **Source and numbering.** "KP" is Koymans–Pagano, *Two-step nilpotent extensions are not
  anabelian*, Math. Z. 306 (2024), art. 31, and its arXiv version arXiv:2301.10342v1. Locators are
  section and statement numbers ("KP Prop. 6.3", "KP §1.5"), which are the same in both versions;
  their page numbers differ, and pages are not cited. Unnumbered passages are located by the nearest
  numbered statement. Where KP's statement needs repair, the section states the repaired form and
  says what was repaired.
- **Fields and hypotheses.** `K` is an imaginary quadratic number field: `[Field K] [NumberField K]`,
  `finrank ℚ K = 2`, `[IsTotallyComplex K]`. `h = #Cl(K)`. `K` is **admissible at `ℓ`** (`IsAdmissible ℓ K`)
  if `ℓ ∤ h`, and moreover `2` is inert in `K` when `ℓ = 2` (the ideal `2𝒪_K` is prime), and
  `K ⊗_ℚ ℚ₃` has no primitive cube root of unity when `ℓ = 3`. The last condition says that `K ⊗ ℚ₃`
  is not isomorphic to `ℚ₃(ζ₃)` as a `ℚ₃`-algebra: if `3` splits or is inert, `K ⊗ ℚ₃` is `ℚ₃ × ℚ₃`
  or unramified, and neither contains `ζ₃`.
- **Class-two quotients.** `G_K = Field.absoluteGaloisGroup K` with the Krull topology. For a
  profinite group `G`, KP's closed lower central series `γ̄_1 = G`, `γ̄_{k+1} = closure[γ̄_k, G]` is
  1-based; Tau Ceti's `TauCeti.pLowerCentralSeries 0 G k` is 0-based, `γ̄_{k+1} = λ_k`. So
  `G^2 := G / λ_2` (`classTwoQuotient G`), and `G^2(ℓ)` is `TauCeti.maximalProPQuotient ℓ (G^2)`
  (`classTwoProP G ℓ`). `G(ℓ)` is `TauCeti.maximalProPQuotient ℓ G`.
- **Commutators and Frobenius.** `[a, b] = a b a⁻¹ b⁻¹`. `Frob_w` is an arithmetic Frobenius at `w`
  (ClassFieldTheory, Conventions C.6), defined up to conjugacy and inertia; for a place `𝔚` above `w`
  of a finite Galois extension unramified at `w`, `Frob_𝔚` is the element. `σ_w` is a generator of the
  image of tame inertia at `w` with `π_w(σ_w) = 1`, and `[Frob_w, σ_w] = σ_w^{q(w)−1}` (Tau Ceti
  `TauCeti.iwasawaSigma_mul_iwasawaTau_mul_inv`).
- **Logarithm and labels.** A logarithm normalization `log_ℓ : 1 + qℤ_ℓ ≅ ℤ_ℓ` (`q = ℓ` for odd `ℓ`,
  `q = 4` for `ℓ = 2`) is fixed, as in DecoratedRadoGroups (Conventions, *Logarithm*); every
  statement holds for each. Labels are DecoratedRadoGroups' order-free labels, defined by
  `π_x ∪ π_y + λ(x, y) θ̃_y − λ(y, x) θ̃_x = 0`. For the Galois groups below they read
  `λ(x, y) = π_x(Frob_y)` for every finite vertex `y` and every vertex `x ≠ y` (1.4, 2.7). KP's labels are
  related to them by `λ(v, w) = λ^KP(v, w)`, `λ(w, v) = −λ^KP(w, v)` for `v < w`.
- **Characters and symbols.** `π_fcyc : G_K → ℤ_ℓ^×` is the `ℓ`-adic cyclotomic character, and
  `π_cyc` its projection to the principal units `1 + qℤ_ℓ` (dividing by the Teichmüller part for odd
  `ℓ`, by `±1` for `ℓ = 2`). For `a ∈ K^×`, `χ_a : G_K → 𝔽₂` is the Kummer character of `K(√a)/K`
  (Tau Ceti `TauCeti.kummerCharacter`, in
  `FieldTheory/GaloisCohomology/MuTwo/KummerCharacter.lean`).
  Hilbert symbols `(a, b)_w` are written additively, with values in `𝔽₂`;
  `χ_a(Art_w(b)) = (a, b)_w`: ClassFieldTheory §6.1 (Tau Ceti
  `TauCeti.ClassFieldTheory.localArtinMap_quadratic_eq_hilbertSymbol`, on the layer `K_w(√a)`,
  against the symbol of §5.1), with §7.1 for the absolute Artin map.
- **Roots of unity.** For the Kummer coordinates of 1.5 and 2.8 a primitive root of unity `ζ` of
  order `ℓ^N` is fixed in `K̄`, and `μ_{ℓ^k}` is identified with `ℤ/ℓ^k` for `k ≤ N` by
  `i_k(ζ^{ℓ^{N−k}}) = 1`; these identifications are compatible with reduction.

## Layer 0: class-two quotients

### 0.1 The class-two quotients

For a profinite group `G`: `λ_2 = TauCeti.pLowerCentralSeries 0 G 2` is a closed normal subgroup,
and `G^2 = G/λ_2` is a profinite group of class at most `2`, through which every continuous
homomorphism from `G` to a Hausdorff topological group of class at most `2` factors uniquely.
`G^2(ℓ)` is pro-`ℓ` of class at most `2` and has the same universal property for pro-`ℓ` targets
of class at most `2`; it is also `G(ℓ)/λ_2(G(ℓ))` (`nonempty_classTwoProP_equiv`), since both are
universal for the same targets. Both constructions are functorial for continuous homomorphisms,
and isomorphisms of topological groups induce isomorphisms. For a field `K`, let `K^2` be the
compositum of the finite Galois extensions of `K` with Galois group of class at most `2`. Then `K^2`
is the separable part of the fixed field of `λ_2(G_K)` in the algebraic closure, and
`Gal(K^2/K) ≅ G_K^2` (Mathlib's `InfiniteGalois` correspondence). When `K` is perfect, in particular
for a number field, `K^2` is the whole fixed field. When `K` is imperfect, of characteristic `p`, it
is smaller: every automorphism of the algebraic closure over `K` fixes the `p`-power roots of the
elements of `K`, and those outside `K` are not separable over `K`.

*Needs:* Tau Ceti `TauCeti.pLowerCentralSeries`, `TauCeti.maximalProPQuotient`,
`TauCeti.existsUnique_continuousMonoidHom_maximalProPQuotient`; Mathlib `InfiniteGalois`.

**Checks.**

- `G = ℤ_ℓ²`: `G^2 = G(ℓ) = G^2(ℓ) = G`.
- For the free pro-`ℓ` group `F` on two generators, `F^2(ℓ)` is the Heisenberg group over `ℤ_ℓ`,
  of class exactly `2`, while `F^ab = ℤ_ℓ²`; so `G^2` is not `G^ab` in general.

### 0.2 Pronilpotent groups are products of their pro-`ℓ` quotients

A profinite group `G` of class at most `2` (more generally, one whose finite continuous quotients are
nilpotent) is isomorphic, as a topological group, to `∏_ℓ G(ℓ)` over all primes `ℓ`, by the product
of the quotient maps (`nonempty_continuousMulEquiv_pi_maximalProPQuotient`). Proof: each finite quotient
`G/U` is nilpotent, hence the product of its Sylow subgroups, and `G(ℓ)/…` is its `ℓ`-Sylow quotient;
pass to the limit over `U`. Consequently, for every field `K`, `G_K^2 ≅ ∏_ℓ G_K^2(ℓ)`, and an
isomorphism `G_{K₁}^2 ≅ G_{K₂}^2` induces isomorphisms `G_{K₁}^2(ℓ) ≅ G_{K₂}^2(ℓ)` for every `ℓ`
(0.1). Conversely, isomorphisms for every `ℓ` give an isomorphism of `G^2` (KP §8.2).

*Needs:* §0.1; Mathlib `IsPGroup`, `Sylow`, `Group.IsNilpotent`; Tau Ceti `TauCeti.maximalProPQuotient`.

**Checks.**

- `G = ℤ̂`: `ℤ̂ ≅ ∏_ℓ ℤ_ℓ`.
- `G = S₃` is not nilpotent and is not the product of its pro-`ℓ` quotients `ℤ/2` and `1`.

### 0.3 Inflation from abelian quotients

Let `G` be profinite, `ρ : G → A` a continuous homomorphism to a profinite abelian group, and `B`
a finite abelian group or `ℤ_ℓ`, with trivial action. For `c ∈ H²(A, B)` (continuous cochains):

1. `ρ^* c = 0` in `H²(G, B)` if and only if `ρ` lifts to a continuous homomorphism `G → E_c`, where
   `1 → B → E_c → A → 1` is the topological extension of class `c` (Tau Ceti
   `TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv`).
2. `E_c` has class at most `2`, and is pro-`ℓ` when `A` and `B` are. Hence the inflation of `c` to
   `G` vanishes if and only if its inflation to `G^2` vanishes, and, when `A` and `B` are pro-`ℓ`, if
   and only if its inflation to `G^2(ℓ)` vanishes. A lift to `E_c` factors through `G^2` (resp.
   `G^2(ℓ)`) by 0.1.
3. **Cup products of characters.** For continuous `χ, χ' : G → ℤ/n`, `χ ∪ χ' = 0` in `H²(G, ℤ/n)`
   if and only if the same holds for the induced characters of `G^2`, and, for `n = ℓ^k`, of
   `G^2(ℓ)` (`isContCoboundary_cup_comp_iff`): apply 2 to `A = ℤ/n × ℤ/n` and the cup class of the two
   coordinates. This is the comparison lemma that the proof of KP Thm. 1.4(b) uses without
   statement.

*Needs:* §0.1; ProfiniteCohomology §2.1, §8.1; Tau Ceti
`TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv`.

**Checks.**

- `G = ℤ/4`, `χ = χ'` the reduction mod `2`: `χ ∪ χ = 0` (the Bockstein of a character that lifts
  to `ℤ/4`), and also in `G^2 = G`. For `G = ℤ/2`, `χ ∪ χ ≠ 0`.

### 0.4 Freeness on the abelianization

For a number field `K`, `G_K^2` and every `G_K^2(ℓ)` are free on their abelianization in the sense of
DecoratedRadoGroups §4.5, so that `ν : ∧²_prof (G_K^2)^ab ≅ [G_K^2, G_K^2]` (DecoratedRadoGroups
§4.4); this is the case `c = 1` of Miyake–Opolka, Thm. 2 (i), as KP §1.4 notes. Proof. Let
`c ∈ H²(G_K^ab, ℚ/ℤ)`; it comes from some `c_n ∈ H²(G_K^ab, ℤ/n)` (ProfiniteCohomology §4.3). Its
inflation to `G_K` dies in `H²(G_K, ℚ/ℤ) = 0` (Tate), so by the sequence of
`0 → ℤ/n → ℚ/ℤ → ℚ/ℤ → 0` it is `δψ` for a character `ψ : G_K → ℚ/ℤ`. `ψ` factors through `G_K^ab`,
so `c_n − δψ` has the same image `c` in `H²(G_K^ab, ℚ/ℤ)` and vanishes when inflated to `G_K`;
by 0.3 its inflation to `G_K^2` vanishes, hence so does that of `c`. The same argument with
`ℤ/ℓ^k` and `ℚ_ℓ/ℤ_ℓ` gives the statement for `G_K^2(ℓ)`, using that `H²(G, ℚ/ℤ)` of a pro-`ℓ`
group is its `ℓ`-primary part.

*Needs:* §0.3; DecoratedRadoGroups §4.4, §4.5; ArithmeticGaloisRepresentations §7.6; ProfiniteCohomology
§4.3, §5.3.

## Layer 1: odd `ℓ`

Throughout, `ℓ` is odd and `K` is admissible at `ℓ`. The pro-`ℓ` part of `𝒪_K^×` is trivial: the
only roots of unity of an imaginary quadratic field have order dividing `4` or `6`, and `ζ₃ ∈ K`
only for `K = ℚ(√−3)`, which is not admissible at `3`.

### 1.1 The vertices and the characters

[KP §6, Prop. 6.1]. `Ω_fin` is the set of finite places `v` of `K` with `q(v) := #𝒪_K/v ≡ 1 mod ℓ`;
`f(v) = v_ℓ(q(v) − 1)`; `g(v) ∈ (ℤ/ℓ^{f(v)})^×` is defined by `q(v) ≡ 1 + ℓ^{f(v)} g(v) mod ℓ^{2f(v)}`.
`Ω_fin` is countably infinite and every level `f = n` is taken by infinitely many places (Chebotarev
in `K(ζ_{ℓ^{n+1}})`). For `v ∈ Ω_fin` there is a character `π_v : G_K ↠ ℤ/ℓ^{f(v)}` totally ramified
at `v` and unramified elsewhere: tensoring `0 → (𝒪_K/v)^×/𝒪_K^× → Cl(K, v) → Cl(K) → 0` with `ℤ_ℓ`
identifies the `ℓ`-part of the ray class group of modulus `v` with the cyclic group
`(𝒪_K/v)^× ⊗ ℤ_ℓ` of order `ℓ^{f(v)}`. One `π_v` is fixed for each `v`; every statement below holds for
every choice. `π_{v_ℓ(1)} = log_ℓ ∘ π_cyc : G_K ↠ ℤ_ℓ` (surjective since `K` is linearly disjoint from the
cyclotomic `ℤ_ℓ`-extension of `ℚ`), and `π_{v_ℓ(2)} : G_K ↠ ℤ_ℓ` is a fixed anticyclotomic character
(complex conjugation acts on it by `−1`).

*Needs:* GlobalNumberFields Layer 2; ClassFieldTheory §11.1, §13.1; Tau Ceti
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`.

**Checks.**

- `K = ℚ(i)`, `ℓ = 5`: the places above `5` are not in `Ω_fin`; the two places above `41` are, with
  `f = 1`, `g = 8 mod 5 = 3` (`41 = 1 + 5·8`); the place above `3` (inert, `q = 9`) is not.
- `ℓ = 3`, `K = ℚ(√−3)`: `𝒪_K^× ⊗ ℤ₃ = μ₃ ≠ 0` and the ray class argument fails; this field is
  excluded by admissibility.

### 1.2 The abelianization

[KP Prop. 6.2]. `π_• = (π_v)_{v∈Ω}` factors through `G_K(ℓ)` and identifies `G_K(ℓ)^ab` with
`ℤ_ℓ² × ∏_{v∈Ω_fin} ℤ/ℓ^{f(v)}`, as topological groups. Proof as in KP: injectivity of the dual by
restriction to inertia at `v ∈ Ω_fin` and the independence of the cyclotomic and anticyclotomic
characters; surjectivity of the dual by removing ramification with the `π_v` and
`π_{v_ℓ(1)}, π_{v_ℓ(2)}`, and `Cl(K)[ℓ] = 0`.

*Needs:* §1.1; ClassFieldTheory §11.1, §13.1.

### 1.3 `G_K^2(ℓ)` is a group on `(Ω, f, g)`

[KP Prop. 6.3]. `S_K := (G_K^2(ℓ), π_•)` satisfies (C1)–(C4) of DecoratedRadoGroups §5.2. (C1) is
0.1 and (C2) is 1.2 with 0.1. (C3): for `x ≠ y` the class `π_x ∪ π_y + a θ̃_y − b θ̃_x` is shown to vanish
in `H²(G_K, ℤ/ℓ^{f(x,y)})` for suitable `a, b`, and then in `H²(G_K^2(ℓ), ·)` by 0.3, since it is
inflated from the abelian quotient `ℤ/ℓ^{f(x)} × ℤ/ℓ^{f(y)}` (with `ℤ_ℓ` for infinite vertices).
Vanishing in `G_K` is local triviality everywhere and `Ш²(K, ℤ/ℓ^n) = 0`
(ArithmeticGaloisDuality §R02.4.5a(3) with §R02.4.5b, as `8 ∤ ℓ^n`):

1. `π_x ∪ π_y` is unramified, hence trivial, at every place outside `{x, y}` and the places above
   `ℓ`; above `ℓ` it is trivial because `K_𝔩` has no `ℓ`-th root of unity (admissibility at `3`;
   automatic for `ℓ ≥ 5`, as `[K_𝔩 : ℚ_ℓ] ≤ 2 < ℓ − 1`), so `G_{K_𝔩}(ℓ)` is free pro-`ℓ` (Tau Ceti
   `TauCeti.nonempty_continuousMulEquiv_freeProP_of_not_mu`), so `H²(G_{K_𝔩}(ℓ), ℤ/ℓ^n) = 0`; the
   restriction of `π_x ∪ π_y` to `G_{K_𝔩}` is inflated from `G_{K_𝔩}(ℓ)`, hence trivial; `∞` is complex.
2. At `v ∈ Ω_fin`, `θ̃_v` restricts to a generator of `H²(G_{K_v}, ℤ/ℓ^{f(v)}) ≅ Br(K_v)[ℓ^{f(v)}]`,
   cyclic of order `ℓ^{f(v)}`, because `G_{K_v}(ℓ)^ab = ℤ_ℓ × ℤ/ℓ^{f(v)}` and inflation is injective on
   `Ext¹`; and `θ̃_v` is trivial at every other place.
3. So `a`, `b` can be chosen to kill the class at `y` and at `x`. For the pair
   `{v_ℓ(1), v_ℓ(2)}` with `ℤ_ℓ` coefficients, vanishing modulo every `ℓ^n` passes to `ℤ_ℓ` by the
   compactness argument of DecoratedRadoGroups §4.3, step 2.

(C4) is the case `x = v_ℓ(1)` of 1.4 below with the computation `π_{v_ℓ(1)}(Frob_w) = log_ℓ q(w)`.

*Needs:* §§0.1, 0.3, 1.2; DecoratedRadoGroups §5.2, §4.3; ArithmeticGaloisDuality §R02.4.5a,
§R02.4.5b; ClassFieldTheory §5.1; Tau Ceti `TauCeti.nonempty_continuousMulEquiv_freeProP_of_not_mu`.

### 1.4 The labels

[KP Prop. 6.4, order-free]. For every finite vertex `w` and every vertex `x ≠ w`,
`λ(x, w) = π_x(Frob_w) mod ℓ^{f(x,w)}`. Proof: evaluate the continuous homomorphism of `G_K` to the
model group of the pair `(x, w)` (DecoratedRadoGroups §5.5, with the coordinate of DecoratedRadoGroups
§5.7) on the relation `[Frob_w, σ_w] = σ_w^{q(w)−1}`: the left side is the determinant of
`(π_x, π_w)` on `(Frob_w, σ_w)`, which is `π_x(Frob_w)` since `π_x(σ_w) = 0`, `π_w(σ_w) = 1`; the right
side is `λ(x, w)` by the normalization of `θ_w`. With `x = v_ℓ(1)` this is (C4):
`λ(v_ℓ(1), w) = log_ℓ(q(w)) mod ℓ^{f(w)} = logLabel(f(w), g(w))`. The graph `Φ_{S_K}` of DecoratedRadoGroups
§5.3 therefore has `λ(x, y) = π_x(Frob_y)` for all `x ≠ y`, `y` finite.

*Needs:* §1.3; DecoratedRadoGroups §5.3, §5.5, §5.7; Tau Ceti
`TauCeti.iwasawaSigma_mul_iwasawaTau_mul_inv`.

**Checks.**

- The KP labels of Prop. 6.4, `λ^KP(w, v) = −π_w(Frob_v)` for `v < w`, become `λ(w, v) = π_w(Frob_v)`:
  the sign is absorbed by the convention.
- `π_{v_ℓ(1)}(Frob_w) ≡ log_ℓ q(w) mod ℓ^{f(w)}` has valuation exactly `f(w) − 1`, so the label
  `λ(v_ℓ(1), w)` is never a unit when `f(w) ≥ 2`.

### 1.5 The auxiliary fields `K(S₀, m)` and their Galois groups

[KP §6, between the proof of Prop. 6.4 and Cor. 6.5, repaired]. Fix `m ≥ 1`, a finite
`S₀ ⊆ Ω_fin`, `k_s = min(m, f(s))`, the root of unity `ζ` of order `ℓ^{2m}`, and for `s ∈ S₀` a
generator `α_s` of `𝔭_s^h` and `β_s ∈ K̄` with `β_s^{ℓ^{k_s}} = α_s`. Let

```text
P(S₀, m) = (∏_{s∈S₀} ℤ/ℓ^{k_s})_κ × (∏_{s∈S₀} ℤ/ℓ^{k_s})_ρ ⋊ ((ℤ/ℓ^{2m})^× × ℤ/ℓ^m),
(κ, ρ, c, b)(κ′, ρ′, c′, b′) = (κ + cκ′, ρ + ρ′, cc′, b + b′),
```

and `π(S₀, m) : G_K → P(S₀, m)`,
`σ ↦ ((i_{k_s}(σβ_s/β_s))_s, (π_s(σ) mod ℓ^{k_s})_s, π_fcyc(σ) mod ℓ^{2m}, π_{v_ℓ(2)}(σ) mod ℓ^m)`, a
continuous homomorphism (the first coordinate is a cocycle for the cyclotomic action). `K(S₀, m)` is
the fixed field of its kernel, the compositum of `K(ζ, β_s : s ∈ S₀)`, the field of
`π_{v_ℓ(2)} mod ℓ^m` and the field of `(π_s mod ℓ^{k_s})_s`.

**Theorem.** `π(S₀, m)` maps `Gal(K(S₀, m)/K)` isomorphically onto
`H(S₀, m) = {(κ, ρ, c, b) : c mod ℓ ∈ W}`, where `W ⊆ (ℤ/ℓ)^×` is the image of `Gal(K(ζ_ℓ)/K)` under the
mod-`ℓ` cyclotomic character: `W = (ℤ/ℓ)^×` unless `K ⊆ ℚ(ζ_ℓ)`, when `W` has index `2`. In particular
the image contains every element with `c ≡ 1 mod ℓ`, which is what 1.6 uses.

Proof. Let `E` be the compositum of `K(ζ)`, the field of `π_{v_ℓ(2)} mod ℓ^m` and that of `ρ`. Write
`π_fcyc = ω · exp(π_{v_ℓ(1)})` with `ω` of order prime to `ℓ`, the character of `K(ζ_ℓ)/K`. By 1.2 the
characters `π_{v_ℓ(1)}, π_{v_ℓ(2)}, (π_s)_s` are jointly surjective onto a pro-`ℓ` group, and `ω` has
order prime to `ℓ`, so `Gal(E/K)` maps onto `{(c, b, ρ) : c mod ℓ ∈ W}`. Over `E`, which contains
`μ_ℓ`, Kummer theory embeds `Gal(K(S₀, m)/E)` into `⊕_s ℤ/ℓ^{k_s}`; if the image were proper, some
nonzero `ψ` into `ℤ/ℓ` would kill it, so `α_T := ∏_s α_s^{a_s}` (`a ≠ 0` mod `ℓ`) would have an `ℓ`-th
root in `E`, and `K(ζ_ℓ, α_T^{1/ℓ}) ⊆ E` would be abelian over `K`. It is not: `α_T` is not an `ℓ`-th
power in `K(ζ_ℓ)` (its valuation at some `s` is `h a_s`, prime to `ℓ`, and `s` is unramified in
`K(ζ_ℓ)`), and `Gal(K(ζ_ℓ)/K)` acts on `Gal(K(ζ_ℓ, α_T^{1/ℓ})/K(ζ_ℓ)) ≅ μ_ℓ` through `ω`, which is
nontrivial since `ζ_ℓ ∉ K`. Comparing orders gives the theorem.

KP states that `π(S₀, m)` is an isomorphism onto `P(S₀, m)` for the compositum of
`K(red_{ℓ^{2m}} ∘ π_{v_ℓ(1)})`, `K(red_{ℓ^m} ∘ π_{v_ℓ(2)})`, `K(α_s^{1/ℓ^{k_s}})` and `K(π_s)`.
As stated there, the first field does not contain `ζ_{ℓ^{2m}}`, which the coordinate
`π_fcyc mod ℓ^{2m}` needs, the fourth has degree `ℓ^{f(s)}` while only `π_s mod ℓ^{k_s}` is
recorded, and the map is not onto when `K ⊆ ℚ(ζ_ℓ)`. Defining `K(S₀, m)` as the fixed field of the
kernel and computing the image repairs all three.

*Needs:* §§1.1, 1.2; ProfiniteCohomology §9.6; ClassFieldTheory §13.1.

**Checks.**

- `K = ℚ(√−11)`, `ℓ = 11`: `K ⊂ ℚ(ζ₁₁)`, so `W` is the subgroup of squares, of index `2`, and `π(S₀, m)`
  is not onto `P(S₀, m)`.
- `S₀ = ∅`, `m = 1`, `K ⊄ ℚ(ζ_ℓ)`: `K(∅, 1) = K(ζ_{ℓ²}) · K(π_{v_ℓ(2)} mod ℓ)` has degree
  `ℓ(ℓ − 1) · ℓ = |P(∅, 1)|`.

### 1.6 The Frobenius coordinates and the weak Rado property

[KP Cor. 6.5, repaired]. Let `n ≥ 1`, `v ∈ Ω_fin − S₀`, `𝔙` a place of `K(S₀, n)` above `v` and
`F = Frob_𝔙`, with `f(v) = n`. Then `π_fcyc(F) = q(v)` determines `f(v)`, `g(v)` and `λ(v_ℓ(1), v)`;
`λ(v_ℓ(2), v) = b(F)`; `λ(s, v) = ρ_s(F)`; and there is `c_v ∈ (ℤ/ℓ^n)^×`, independent of `s`, with
`h · λ(v, s) = c_v · κ_s(F)` in `ℤ/ℓ^{k_s}`. For the last: write `π_v ∘ Art_v` on `𝒪_v^×` as
`u ↦ −c_v · i_n(ū^{(q(v)−1)/ℓ^n})` (`c_v` a unit since `π_v` is totally ramified at `v`), and apply
global reciprocity to `π_v` and the principal idele `α_s`: the term at `s` is `h π_v(Frob_s)`, the term
at `v` is `−c_v i_n((α_s/v)_{ℓ^n})`, all others vanish (`π_v` is unramified there and `α_s` a unit, or
the place is complex), and `(α_s/v)_{ℓ^{k_s}} ≡ Fβ_s/β_s mod 𝔙`.

**Corollary (KP Cor. 6.5).** `S_K` is weakly Rado (DecoratedRadoGroups §5.8). Given a request over a
finite `S₀` (DecoratedRadoGroups §1.4) with level `n`, unit `α`, incoming labels `in_s`, outgoing labels
`out_s` and label `λ₂` from `v_ℓ(2)`, the element `x = ((h·out_s)_s, (in_s)_s, c, λ₂)` with
`c ≡ 1 + ℓ^n α mod ℓ^{2n}` lies in `H(S₀, n)` (1.5); Chebotarev gives infinitely many `v ∉ S₀` with a
place `𝔙` above it and `π(S₀, n)(Frob_𝔙) = x`, and by the Frobenius coordinates `v` realizes the request
up to `γ = c_v`. No order on `Ω` is used; KP's requirement "`v > s` for each `s ∈ S`" is not needed with
order-free labels.

*Needs:* §§1.4, 1.5; DecoratedRadoGroups §1.4, §5.8; ClassFieldTheory §7.1, §11.1; Tau Ceti
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`.

### 1.7 Isomorphism at odd `ℓ`

[KP Thm. 6.6]. For `K₁`, `K₂` admissible at the odd prime `ℓ`, `G_{K₁}^2(ℓ) ≅ G_{K₂}^2(ℓ)` as
topological groups (`nonempty_continuousMulEquiv_classTwoProP_of_odd`): both are weakly Rado groups
on countable `(Ω, f, g)` (1.3, 1.6), and DecoratedRadoGroups §5.9 applies. With
DecoratedRadoGroups §5.10, `ker(π_cyc : G_K^2(ℓ) → 1 + ℓℤ_ℓ)` is preserved by every automorphism of
`G_K^2(ℓ)` (KP Thm. 1.4(a)), since `ker π_{v_ℓ(1)} = ker π_cyc`.

*Needs:* §§1.3, 1.6; DecoratedRadoGroups §5.9, §5.10.

## Layer 2: `ℓ = 2`

Throughout, `K` is admissible at `2`: imaginary quadratic, `h` odd, `2` inert, so `K₂ ≅ ℚ₄`, the
unramified quadratic extension of `ℚ₂`, and `K ≠ ℚ(i)`. The `2`-part of `𝒪_K^×` is `{±1}`. `K` is
linearly disjoint from `ℚ(ζ_{2^∞})`, every subfield of which other than `ℚ` is ramified at `2`.
`Ω_fin` is the set of all odd finite places, with `f(v) = v₂(q(v) − 1) ≥ 1` and `g(v)` as in 1.1. By
genus theory these are the fields `ℚ(√−p)`, `p ≡ 3 mod 8` prime; that equivalence is not used.

### 2.1 The units of `ℚ₄` modulo squares

[KP Prop. 7.1]. With `U = 𝒪_{K₂}^×`: `U/U²` is an `𝔽₂`-vector space with basis `ε = 2 + √5`, `−1`,
`u₀ = 2√5 − 5`, and the Hilbert pairing on this basis is

```text
(ε, ε) = 1   (ε, −1) = 1   (ε, u₀) = 0
(−1, −1) = 0   (−1, u₀) = 0   (u₀, u₀) = 0.
```

So `u₀` is the unramified class (it pairs trivially with every unit and nontrivially with `2`), and the
pairing is nondegenerate on `⟨ε, −1⟩`. Proof by computation in `ℚ₄ = ℚ₂(√5)`: square classes of
units depend only on the class mod `8`, and `(−1, −1) = 0` since `−1 = ζ₃ + ζ₃²` is a sum of two
squares.

An identification `K₂ = ℚ₂(√5)`, that is a square root `√5` of `5` in `K₂`, is fixed once and for
all. The other one replaces `ε` by `2 − √5 = −ε^{−1}`, of the class of `−ε`, and so changes which
generator of a prime of level `1` is normalized in 2.4; every statement below holds for either
choice.

*Needs:* ClassFieldTheory §5.1, §14.1.

**Checks.**

- Over `ℚ₂` the classes of `−1` and `5` satisfy `(−1, −1) = 1`, `(5, 5) = 0`: the matrix for `ℚ₄` is not
  that of `ℚ₂`.
- `2√5 − 5 ≡ u₀` and `(u₀, 2) = 1`; computed in `K₂` for `K = ℚ(√−3), ℚ(√−11), ℚ(√−19), ℚ(√−43)`.

### 2.2 Local `H²` at `2`

[KP Prop. 7.2]. For `n ≥ 1`, reduction `H²(G_{K₂}, ℤ/2^n) → H²(G_{K₂}, ℤ/2)` is an isomorphism, and
both groups have order `2`: by local Tate duality `|H²(G_{K₂}, ℤ/2^n)| = |μ_{2^n}(K₂)| = 2`, and
injectivity of reduction follows by induction on `n` from the sequence of
`0 → ℤ/2^{n−1} → ℤ/2^n → ℤ/2 → 0` and the fact that `H¹(G_{K₂}, ℤ/2)/2^{n−1}H¹(G_{K₂}, ℤ/2^n)` has
order `2`.

*Needs:* ClassFieldTheory §5.1; ProfiniteCohomology §5.3.

### 2.3 The local–global principle in degree two

[KP Lemma 7.3]. A class `θ ∈ H²(G_K, ℤ/2^n)` that is locally trivial at every odd place is trivial.
Its reduction `c` mod `2` is trivial at `2` by Hilbert reciprocity (`∞` is complex), so `θ` is trivial
at `2` by 2.2, hence everywhere locally; `Ш²(K, ℤ/2^n) = 0` because the dyadic exception of
Grunwald–Wang does not occur: `2` is totally ramified in `K(ζ_{2^k})/K` since it is inert in `K`
(ArithmeticGaloisDuality §R02.4.6).

*Needs:* §2.2; ClassFieldTheory §14.1; ArithmeticGaloisDuality §R02.4.5a, §R02.4.6.

### 2.4 The characters `π_v` and normalized generators

[KP Prop. 7.4, with the case `f(v) = 1` repaired]. For `s ∈ Ω_fin`, `𝔭_s^h` is principal; write the class
of a generator `α` in `U/U²` (2.1) as `ε^x (−1)^y u₀^z`.

1. `x = (α, −1)₂ = [f(s) = 1]`: by Hilbert reciprocity for `(α, −1)`, the only other nonzero term is
   `(α, −1)_s = h · [q(s) ≡ 3 mod 4]`, and `(α, −1)₂ = x` by 2.1.
2. Exactly one of `α`, `−α` has `y = 0`, equivalently `(α, −ε)₂ = 0`; it is the **normalized generator**
   `α_s` (`(α, −ε)₂ = (α, −1)₂ + (α, ε)₂ = y`).

For `v ∈ Ω_fin` there is a character `π_v : G_K ↠ ℤ/2^{f(v)}`, totally ramified at `v`, unramified at the
other odd places, with

```text
(N)   π_v(Art₂(u)) = 2^{f(v)−1} (ε, u)₂   for every u ∈ U,
```

which is KP's `π_v|_{G_{K₂}} = π_v(unr) + χ_ε`; and `2π_v` cuts out the maximal abelian `2`-extension of
`K` unramified outside `v`, of degree `2^{f(v)−1}`. Existence for `f(v) ≥ 2` is KP's proof: lift the
character `π_v(0)` of that extension (the lifting class is trivial by Hilbert reciprocity and the
local–global principle for `Br[2]`), twist by `χ_{γ_q}` to remove ramification at odd `q ≠ v`, then by
`χ₂` and `χ₋₁` to reach the shape (N) up to a multiple of `χ_ε`, which is forced to be `1` by the
definition of `π_v(0)`. For `f(v) = 1` the lift does not start (`π_v(0)` is trivial, and KP's proof
would produce no ramification at `v`); there `π_v := χ_{α_v}`, which satisfies (N) by 1–2 and 2.1.
One `π_v` is fixed for each `v`.

3. For normalized `α_s`, `π_s mod 2 = χ_{α_s}`: the difference is a quadratic character unramified at
   every odd place (tame inertia at `s` has one character of order `2`) and trivial on `Art₂(U)` (by (N),
   1, 2 and 2.1, both sides give `[f(s) = 1](ε, u)₂`), hence unramified everywhere and `0`, as
   `Cl(K)[2] = 0`. For a non-normalized `α`, `π_s mod 2 = χ_α + (α, −ε)₂ χ₋₁`.

`π_{v₂(1)} = log₂ ∘ π_cyc : G_K ↠ ℤ₂`, and `π_{v₂(2)} : G_K ↠ ℤ₂` is a fixed character with
`π_{v₂(2)} mod 2 = χ₋₁`. The maximal abelian pro-`2` extension of `K` unramified outside `2` has group
`(1 + 2𝒪_{K₂})/{±1} ≅ ℤ₂²` (class field theory, `h` odd, global units `±1`), and `χ₋₁` is a nonzero
character of it, so such a character exists, and `(π_{v₂(1)}, π_{v₂(2)})` maps that group isomorphically
onto `ℤ₂²`. Moreover `π_fcyc = (−1)^{π_{v₂(2)}} · log₂^{−1}(π_{v₂(1)})`: the sign of `π_fcyc(σ)` is `−1`
exactly when `σ(i) = −i`, that is when `χ₋₁(σ) = 1`.

*Needs:* §§2.1, 2.3; GlobalNumberFields Layer 2; ClassFieldTheory §6.1, §7.1, §11.1, §13.1, §14.1;
ProfiniteCohomology §9.8.

**Checks.**

- `K = ℚ(√−11)`, with `√5 ∈ K₂` chosen so that `(1 + √−11)/2 ≡ (1 − √5)/2 mod 2`: the prime
  `((1 + √−11)/2)` has norm `3`, `f = 1`; its normalized generator is `−(1 + √−11)/2`, while
  `(1 − √−11)/2` is already normalized (with the other `√5`, the signs are exchanged). The prime
  `((3 + √−11)/2)` has norm `5`, `f = 2`, and `(3 + √−11)/2` is normalized for either choice.
- For `f(v) = 1` the unramified-outside-`v` extension is trivial (`2^{f(v)−1} = 1`), so the construction
  of KP's proof yields a character unramified at `v`; `χ_{α_v}` is ramified at `v`.

### 2.5 The abelianization

[KP Prop. 7.5]. `π_•` factors through `G_K(2)` and identifies `G_K(2)^ab` with
`ℤ₂² × ∏_{v∈Ω_fin} ℤ/2^{f(v)}`. The proof of 1.2 applies, with 2.4 for the places above `2`.

*Needs:* §2.4; GlobalNumberFields Layer 2; ClassFieldTheory §11.1, §13.1.

### 2.6 `G_K^2(2)` is a reciprocity group

[KP Props. 7.6, 7.7, Cor. 7.8]. `S_K := (G_K^2(2), π_•)` is a two-step nilpotent pro-`2` group on
`(Ω, f, g)` (DecoratedRadoGroups §5.2) with labels `λ(x, y) = π_x(Frob_y)` for `y` finite. The proof of
1.3 and 1.4 applies, with 2.3 in place of `Ш²(K, ℤ/ℓ^n) = 0` and the local analysis at `2` replaced by
2.3: `π_x ∪ π_y + a θ̃_y − b θ̃_x` is chosen trivial at the odd places, hence globally trivial.
(C4) at `2`: `λ(v₂(1), w) = log₂ q(w) mod 2^{f(w)}` for `f(w) ≥ 2`, and
`λ(v₂(2), w) mod 2 = χ₋₁(Frob_w) = [q(w) ≡ 3 mod 4] = [f(w) = 1]`.

**Reciprocity (KP Cor. 7.8).** For distinct `v, w ∈ Ω_fin`,
`λ(v, w) + λ(w, v) ≡ [f(v) = f(w) = 1] mod 2`, which is the law of DecoratedRadoGroups §1.2. Proof: by
2.4(3) with normalized generators, `λ(v, w) mod 2 = χ_{α_v}(Frob_w) = (α_v, α_w)_w` and
`λ(w, v) mod 2 = (α_v, α_w)_v`; Hilbert reciprocity leaves the dyadic term, which by 2.4(1–2) and 2.1 is
`x_v x_w (ε, ε)₂ = [f(v) = 1][f(w) = 1]`.

*Needs:* §§0.3, 2.3, 2.4, 2.5; DecoratedRadoGroups §1.2, §5.2, §5.3, §5.5, §5.7; ClassFieldTheory
§6.1, §14.1; Tau Ceti `TauCeti.iwasawaSigma_mul_iwasawaTau_mul_inv`.

**Checks.**

- `K = ℚ(√−11)` with `√5` as in the Check of 2.4, `v = ((1 + √−11)/2)` with
  `α_v = −(1 + √−11)/2` and `w = ((1 − √−11)/2)` with `α_w = (1 − √−11)/2`, both of norm `3` and
  level `1`: `χ_{α_v}(Frob_w) = 1` and `χ_{α_w}(Frob_v) = 0`, sum `1` (with the other `√5` the two
  values are exchanged). With `w` replaced by `((3 + √−11)/2)` (norm `5`, level `2`) both are `0`.
- For normalized generators of about `3000` pairs of primes of small norm in each of `ℚ(√−11)`,
  `ℚ(√−59)` and `ℚ(√−83)` (`h = 1, 3, 3`), `χ_{α_v}(Frob_w) + χ_{α_w}(Frob_v) = [f(v) = f(w) = 1]`.

### 2.7 The auxiliary fields at `2` and their Galois groups

[KP §7 before Cor. 7.9, which leaves the group unidentified]. Fix `m ≥ 1`, a finite `S₀ ⊆ Ω_fin`,
`k_s = min(m, f(s))`, `N = 2m + 1`, the root of unity `ζ` of order `2^N`, normalized generators `α_s`
(2.4) and `β_s` with `β_s^{2^{k_s}} = α_s`. `P(S₀, m)` and `π(S₀, m)` are as in 1.5 with `ℓ = 2`, except
that the cyclotomic coordinate is `π_fcyc mod 2^{2m+1}` in `(ℤ/2^{2m+1})^×`. `K(S₀, m)` is the fixed field
of `ker π(S₀, m)`.

**Theorem.** `π(S₀, m)` maps `Gal(K(S₀, m)/K)` isomorphically onto

```text
H(S₀, m) = {(κ, ρ, c, b) ∈ P(S₀, m) : b ≡ [c ≡ 3 mod 4] mod 2, and κ_s ≡ ρ_s mod 2 for every s ∈ S₀},
```

the kernel of the surjective homomorphism `P(S₀, m) → 𝔽₂^{1+|S₀|}`,
`(κ, ρ, c, b) ↦ (b + [c ≡ 3 mod 4], (κ_s + ρ_s)_s)` (additive on `κ` mod `2` because units are odd), a
normal subgroup of index `2^{1+|S₀|}`. With non-normalized generators the relations read
`κ_s ≡ ρ_s + (α_s, −ε)₂ [c ≡ 3 mod 4]`.

Proof.

1. *The image lies in `H`.* `π_fcyc(σ) ≡ 3 mod 4` iff `σ(i) = −i` iff `χ₋₁(σ) = 1` iff `π_{v₂(2)}(σ)` is odd.
   `κ_s(σ) mod 2 = χ_{α_s}(σ)` (reduce the Kummer coordinate to `√α_s = β_s^{2^{k_s−1}}`), and
   `ρ_s(σ) mod 2 = χ_{α_s}(σ)` by 2.4(3).
2. *The abelian part.* Let `E` be the compositum of `K(ζ)`, the field of `π_{v₂(2)} mod 2^m` and that of
   `ρ`. Through 2.5 and `π_fcyc = (−1)^{π_{v₂(2)}} log₂^{−1}(π_{v₂(1)})` (2.4), `Gal(E/K)` is the image of
   `(a, b, r) ↦ ((−1)^b log₂^{−1}(a) mod 2^N, b mod 2^m, (r_s mod 2^{k_s})_s)` on `ℤ₂² × ∏_v ℤ/2^{f(v)}`,
   which is `{(c, b, ρ) : b ≡ [c ≡ 3 mod 4]}`, of order `2^{N+m−2+Σk_s}`.
3. *The Kummer part.* `√α_s ∈ E` by 1, so `Gal(K(S₀, m)/E)` embeds into `⊕_s 2ℤ/2^{k_s}`, of order
   `2^{Σk_s − |S₀|}`. The embedding is onto: otherwise a nonzero `ψ : x ↦ Σ_{s∈T} (x_s/2 mod 2)`, with
   `∅ ≠ T ⊆ {s : k_s ≥ 2}`, kills it, so `δ_T = ∏_{s∈T} β_s^{2^{k_s−2}}`, a fourth root of
   `α_T = ∏_{s∈T} α_s`, lies in `E`, and `K(i, δ_T) ⊆ E`. But `K(i, δ_T)` is the splitting field of
   `X⁴ − α_T` over `K` and is dihedral of order `8`: `α_T` has odd valuation `h` at each `s ∈ T`, also in
   `K(i)`, so `X⁴ − α_T` is irreducible over `K` and `[K(i, δ_T) : K(i)] = 4`; for `τ` fixing `δ_T` with
   `τ(i) = −i` and `σ` with `σ(δ_T) = iδ_T`, `τστ^{−1} = σ^{−1} ≠ σ`. This contradicts `E/K` abelian.
4. *Count.* `[K(S₀, m) : K] = 2^{N+m−2+Σk_s} · 2^{Σk_s−|S₀|} = |H(S₀, m)|`.

The conjugacy class of `x = (κ, ρ, c, b) ∈ H(S₀, m)` with `c ≡ 1 mod 2^m` (a condition only for `m ≥ 2`)
is `{(uκ, ρ, c, b) : u ∈ (ℤ/2^N)^×}`, the conjugation scaling, and lies in `H(S₀, m)`.

Compared with KP's construction in §6 read at `ℓ = 2`, the target `P(S₀, m)` is too large by the
factor `2^{1+|S₀|}`, and the cyclotomic coordinate is taken modulo `2^{2m+1}` rather than `2^{2m}`: at
`m = 1` a request (DecoratedRadoGroups §1.4) prescribes `λ(v₂(1), v) ∈ ℤ/2` freely for `f(v) = 1`, and
`λ(v₂(1), v) = log₂(−q(v)) mod 2 = [q(v) ≡ 3 mod 8]` needs `q(v) mod 8`.

*Needs:* §§2.4, 2.5; ProfiniteCohomology §9.6, §9.8; ClassFieldTheory §13.1.

**Checks.**

- `S₀ = {s}`, `f(s) = 1`, `m = 1`: `K(S₀, 1) = K(ζ₈, √α_s)`, of degree
  `8 = |H| = 2^{2+3+1−2−1}`, while `|P| = 32`.
- `S₀ = {s}`, `f(s) ≥ 2`, `m = 2`: `[K(ζ₃₂) : K] = 16`, then factors `2` (`π_{v₂(2)} mod 4` beyond
  `χ₋₁`), `4` (`π_s mod 4`) and `2` (`α_s^{1/4}` over `K(√α_s)`): `256 = |H| = 2^{4+5+2−2−1}`.
- For two `s, t` with `f ≥ 2` in `ℚ(√−11)`, `ℚ(√−59)`, `ℚ(√−83)`, all `16` values of the quartic residue
  symbols `((α_s/v)₄, (α_t/v)₄)` occur at primes `v` with `q(v) ≡ 1 mod 4`: there is no relation among
  Kummer coordinates beyond `κ ≡ ρ mod 2`.

### 2.8 The Frobenius coordinates and the weak Rado property at `2`

[KP Cor. 7.9, proved]. Let `n ≥ 1`, `v ∈ Ω_fin − S₀`, `𝔙` a place of `K(S₀, n)` above `v`,
`F = Frob_𝔙`, `f(v) = n`. Then:

1. `π_fcyc(F) = q(v) mod 2^{2n+1}` determines `f(v)`, `g(v)` and `λ(v₂(1), v) = π_{v₂(1)}(F) mod 2^n`, which is
   `logLabel(n, g(v))` for `n ≥ 2` and `[q(v) ≡ 3 mod 8]` for `n = 1` (`log₂` maps `1 + 8ℤ₂` onto `2ℤ₂`);
2. `λ(v₂(2), v) = b(F)` and `λ(s, v) = ρ_s(F)`;
3. there is `c_v ∈ (ℤ/2^n)^×`, independent of `s`, with
   `h · λ(v, s) = c_v · (κ_s(F) + δ_s)` in `ℤ/2^{k_s}`, where `δ_s = [n = 1 = f(s)]`.

For 3, apply global reciprocity to `π_v` and `α_s` as in 1.6. There is one more term, at `2`:
`π_v(Art₂(α_s)) = 2^{n−1} (ε, α_s)₂ = 2^{n−1} [f(s) = 1]` by (N) and 2.4(1–2), whose reduction modulo
`2^{k_s}` is `δ_s`, and `−δ_s = δ_s = c_v δ_s`. Reduced modulo `2`, 2 and 3 give the reciprocity law of 2.6.

**Corollary (KP Cor. 7.9).** `S_K` is weakly Rado. Given a request over `S₀` with level `n`, unit `α`,
`λ₁` (the label from `v₂(1)`), `λ₂`, `in_s`, `out_s`, satisfying `out_s ≡ in_s + [f(s) = 1][n = 1] mod 2`,
put `x = ((h·out_s − δ_s)_s, (in_s)_s, c, λ₂)` with `c ≡ 1 + 2^n α mod 2^{2n}` if `n ≥ 2`, and `c ≡ 3`
(`λ₁ = 1`) or `7` (`λ₁ = 0`) mod `8` if `n = 1`. Then `x ∈ H(S₀, n)` (`λ₂ ≡ [n = 1] ≡ [c ≡ 3 mod 4]`, and
`h·out_s − δ_s ≡ in_s mod 2` by the request's reciprocity condition), and a Chebotarev place `v` with
`π(S₀, n)(Frob_𝔙) = x` realizes the request up to `γ = c_v`, by 1–3. This is the statement that
every request allowed by KP Def. 3.5 is realized by an element of `H(S₀, n)` up to the conjugation scaling.

*Needs:* §§2.6, 2.7; DecoratedRadoGroups §1.4, §5.8; ClassFieldTheory §7.1, §11.1; Tau Ceti
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`.

**Checks.**

- `n = 1 = f(s)`: `λ(v, s) ≡ κ_s(F) + 1` and `λ(s, v) ≡ κ_s(F)` mod `2`, so `λ(v, s) + λ(s, v) = 1`; dropping
  `δ_s` would contradict the reciprocity law.

### 2.9 Isomorphism at `2`

[KP Thm. 7.10]. For `K₁`, `K₂` admissible at `2`, `G_{K₁}^2(2) ≅ G_{K₂}^2(2)`
(`nonempty_continuousMulEquiv_classTwoProP_two`): both are weakly Rado groups (2.6, 2.8), and
DecoratedRadoGroups §5.9 applies. With DecoratedRadoGroups §5.10, `ker(π_cyc : G_K^2(2) → 1 + 4ℤ₂)` is
preserved by every automorphism of `G_K^2(2)`.

*Needs:* §§2.6, 2.8; DecoratedRadoGroups §5.9, §5.10.

## Layer 3: the theorems

### 3.1 Theorem 1.2

[KP Thm. 1.2]. For a prime `ℓ` and imaginary quadratic `K₁`, `K₂` admissible at `ℓ`,
`G_{K₁}^2(ℓ) ≅ G_{K₂}^2(ℓ)` as topological groups (`nonempty_continuousMulEquiv_classTwoProP`). This is
1.7 for odd `ℓ` and 2.9 for `ℓ = 2`.

*Needs:* §§1.7, 2.9.

### 3.2 The five fields

For `p ∈ {11, 19, 43, 67, 163}`, `K = ℚ(√−p)` is admissible at every prime `ℓ`
(`isAdmissible_of_discr`): `h = 1` (Tau Ceti
`TauCeti.NumberField.classNumber_eq_one_of_mem_heegnerDiscriminants`); `p ≡ 3 mod 8`, so `2` is
inert; and `3` is unramified in `K`, so `K ⊗ ℚ₃` contains no `ζ₃`.

*Needs:* Tau Ceti `TauCeti.NumberField.classNumber_eq_one_of_mem_heegnerDiscriminants`; Mathlib
`KummerDedekind`.

**Checks.**

- `ℚ(√−3)` is admissible at `2` and at every `ℓ ≥ 5`, but not at `3`: `K ⊗ ℚ₃ = ℚ₃(ζ₃)`. This is why KP
  Cor. 1.3 lists five fields and not six.
- `ℚ(√−6)` is admissible at `3` although `3` ramifies: `ℚ₃(√−6) ≠ ℚ₃(√−3)`, since `2` is not a square in `ℚ₃`;
  so the condition is "no `ζ₃` in `K ⊗ ℚ₃`", not "`3` unramified".
- `ℚ(√−7)`: `h = 1`, but `2` splits, so it is not admissible at `2`.

### 3.3 Corollary 1.3 and Theorem 1.1

[KP Cor. 1.3, Thm. 1.1, §8.2]. For `K, L` among the five fields of 3.2, `G_K^2 ≅ G_L^2`
(`nonempty_continuousMulEquiv_classTwoQuotient_heegner`): by 0.2 it suffices that
`G_K^2(ℓ) ≅ G_L^2(ℓ)` for every `ℓ`, which is 3.1 with 3.2. Hence there are non-isomorphic number fields
with isomorphic two-step nilpotent Galois groups (`exists_isEmpty_ringEquiv_nonempty_classTwoQuotient`); e.g.
`ℚ(√−11)` and `ℚ(√−19)`, which have different discriminants.

*Needs:* §§0.2, 3.1, 3.2.

### 3.4 Characterizing `χ₋₁`

[KP Thm. 8.1]. Let `K` be any number field and `χ₀ : G_K → 𝔽₂` continuous such that for every continuous
`χ : G_K → 𝔽₂`, `χ₀ ∪ χ = 0` in `H²(G_K, 𝔽₂)` if and only if `χ` lifts to a character `G_K → ℤ/4`. Then
`χ₀ = χ₋₁` (`isChiNegOne_of_cup`). Moreover `χ₋₁` has this property
(`isContCoboundary_cup_iff_of_isChiNegOne`): `χ₋₁ ∪ χ_a = χ_a ∪ χ_a` (Kummer: `(a, a) = (a, −1)`), and `χ ∪ χ` is the
Bockstein of `χ`, which vanishes exactly when `χ` lifts to `ℤ/4`. Proof of the first statement as in KP:
if `χ₋₁ = 0`, every `χ` lifts, so `χ₀ ∪ χ = 0` for all `χ`; local nondegeneracy of the Hilbert pairing
makes `χ₀` locally trivial everywhere (every local quadratic character at one place is the restriction
of a global one, by Grunwald–Wang for exponent `2`), hence `0`, as `Ш¹(K, ℤ/2) = Ш¹(K, μ₂) = 0`.
Symmetrically `χ₀ = 0` forces `χ₋₁ = 0`. If both are nonzero and distinct, they are independent, and the
claim of KP (a `χ⁽³⁾ = χ_{γ_{n₁}γ_{n₂}}` built by Chebotarev and two applications of the pigeonhole
principle, with `χ⁽¹⁾ ∪ χ⁽³⁾ = 0 ≠ χ⁽²⁾ ∪ χ⁽³⁾`) contradicts the property for one of them.

**In particular** (KP Thm. 8.1, last sentence), for every number field `K`, every automorphism of
the topological group `G_K^2(2)` preserves `ker(χ₋₁ : G_K^2(2) → 𝔽₂)` (`map_ker_chiNegOne`).
Characters of `G_K` with values in `𝔽₂` or `ℤ/4` are those of `G_K^2(2)` (0.1), and by 0.3(3) cup
products of `𝔽₂`-characters vanish in `G_K^2(2)` exactly when they vanish in `G_K`; so the property
above is a property of `G_K^2(2)` alone, preserved by automorphisms, and `χ₋₁` is the only
character that has it. No hypothesis on `K` enters.

*Needs:* §§0.1, 0.3; ClassFieldTheory §5.1, §14.1; ArithmeticGaloisDuality §R02.4.5b, §R02.4.6;
ProfiniteCohomology §8.6, §9.8; Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet`.

**Checks.**

- `K = ℚ(i)`: `χ₋₁ = 0`, every quadratic character lifts to `ℤ/4` locally and globally, and the
  characterized character is `0`.
- `K = ℚ`: `χ₋₁ ∪ χ₋₁ = (−1, −1) ≠ 0` (ramified at `2` and `∞`), so `χ₋₁` does not lift to `ℤ/4`, matching
  the property with `χ = χ₋₁`.

### 3.5 Theorem 1.4

[KP Thm. 1.4]. Let `K` be imaginary quadratic and admissible at `ℓ`. Every automorphism of the
topological group `G_K^2(ℓ)` preserves `ker π_cyc` (1.7, 2.9; `map_ker_cyc`), and, for `ℓ = 2`, also
`ker χ₋₁` (3.4, which holds for every number field). In Lean, `ker π_cyc` is described through
Mathlib's `cyclotomicCharacter`: `σ ∈ G_K` maps into it exactly when `π_fcyc(σ)` has finite order
in `ℤ_ℓ^×`, since the torsion of `ℤ_ℓ^×` is `μ_{ℓ−1}` (`±1` for `ℓ = 2`) and `1 + qℤ_ℓ` is
torsion-free.

*Needs:* §§1.7, 2.9, 3.4.

### 3.6 Corollary 1.5

[KP Cor. 1.5]. For `K` among the five fields of 3.2, `G_{ℚ(√−7)}^2` is not isomorphic to `G_K^2`
(`isEmpty_continuousMulEquiv_classTwoQuotient_sqrt_neg_seven`). An isomorphism would induce
`G_{ℚ(√−7)}^2(2) ≅ G_K^2(2)` (0.2), carrying the unique character with the property of 3.4 (read in
`G^2(2)` by 0.3) to the unique one, so `χ₋₁` of `ℚ(√−7)` would lift to `ℤ/4` if and only if `χ₋₁` of `K`
does. Over `K`, `χ₋₁ ∪ χ₋₁ = (−1, −1)` is trivial everywhere: at `K₂ = ℚ₄` (2.1), at the odd places
(units) and at `∞` (complex); so it is `0` (2.3) and `χ₋₁` lifts. Over `ℚ(√−7)`, `2` splits, so
`(−1, −1)` is nonzero at both places above `2` (`ℚ₂`), and `χ₋₁` does not lift.

*Needs:* §§0.2, 0.3, 2.3, 3.2, 3.4; ClassFieldTheory §14.1.

**Checks.**

- `ℚ(√−7)` is admissible at every odd `ℓ` (`h = 1`, and `3` is unramified), so `G^2(ℓ)` of `ℚ(√−7)` and of the
  five fields agree for every odd `ℓ` (3.1): the difference sits entirely at `2`.

## Conjectures and the literature around the theorem

KP state two conjectures, which are open and are not targets of this or any Tau Ceti roadmap:
Conjecture 1.6, that the maximal pronilpotent quotients of `G_K` and `G_L` are isomorphic for `K, L` among
the five fields of 3.2, and Conjecture 1.7, that `G_K(ℓ) ≅ G_L(ℓ)` for `K, L` as in Thm. 1.2. Their formal
home is google-deepmind/formal-conjectures. Shimizu (arXiv:2303.02931, Conjecture 7.12 with
Remark 7.15 (i)) predicts, for the class of finite `ℓ`-groups and fields with a complex place, that
every isomorphism `G_K(ℓ) ≅ G_L(ℓ)` comes from a field isomorphism; this contradicts Conjecture 1.7
(Shimizu, Remark 7.15 (iii)), and hence Conjecture 1.6, for the five fields. Shimizu proves the
relative form (Thm. 7.11): if `ℓ = 2` or `K` or `L` has a complex place, an isomorphism
`G_K(ℓ) ≅ G_L(ℓ)` compatible with the restrictions to the maximal abelian pro-`ℓ` quotient of `G_ℚ`
is induced by a unique isomorphism `L(ℓ)/L ≅ K(ℓ)/K`; Shimizu states it for maximal pro-`𝒞`
quotients, `𝒞` a full class of finite groups. Applied at one `ℓ`, it shows that an isomorphism of
the pronilpotent quotients of `G_K` and `G_L` compatible with the restrictions to `Gal(ℚ^ab/ℚ)`
forces `K ≅ L`.

## Beyond this roadmap

This section is a roadmap for a roadmap. Do not implement it; it describes directions for future
roadmaps only.

- The decorated hypergraphs that would describe the class-`3` and higher quotients (KP §1.5, on
  Question 2 and after Conj. 1.7), whose pseudo-randomness Chebotarev's theorem does not control.
- KP's reproof of the class-`2` case of the minimal ramification theorem (Plans; Kisilevsky–Sonn), whose
  details the authors leave to the reader.
- `G_ℚ^2` (KP Question 1; Berrevoets).
- Whether every isomorphism of the groups of 3.1 shuffles places (KP §1.5).
- The two-step solvable analogue (KP §1.3).

## Downstream consumers

No roadmap on main consumes this one.

## Scope and ownership

This roadmap owns: the class-two quotients `G^2` and `G^2(ℓ)` of profinite groups and their universal
properties; the product decomposition of pronilpotent profinite groups; the inflation principle of 0.3 and
the cup-product comparison; freeness on the abelianization of `G_K^2` and `G_K^2(ℓ)` for number fields; the
vertices, characters and labels attached to an admissible imaginary quadratic field, the auxiliary fields
`K(S₀, m)` with their Galois groups `H(S₀, m)`, and the weak Rado property of `G_K^2(ℓ)` at odd `ℓ` and at
`2`; KP Thms. 1.1, 1.2, 1.4, 6.6, 7.10, 8.1, Cors. 1.3, 1.5, 6.5, 7.8, 7.9, Props. 6.1–6.4, 7.1–7.7 and
Lemma 7.3.

It does not own:

- **Decorated graphs and groups on `(Ω, f, g)`**: DecoratedRadoGroups, including the Rado and weak Rado
  conditions, the back-and-forth isomorphism, the model groups and Props. 4.14, 5.9.
- **Class field theory**, Hilbert reciprocity and local duality: ClassFieldTheory.
- **Ray class groups and the ray-class exact sequence**: GlobalNumberFields.
- **Poitou–Tate and Grunwald–Wang**: ArithmeticGaloisDuality.
- **Tate's vanishing `H²(G_K, ℚ/ℤ) = 0`**: ArithmeticGaloisRepresentations §7.6.
- **The Chebotarev density theorem**, maximal pro-`p` quotients, Shafarevich's freeness theorem for local
  fields, the tame presentation and class numbers of the Heegner fields: Tau Ceti.
- **Continuous cohomology, cup products, the Bockstein and Kummer theory**: ProfiniteCohomology.

## Exact supplier contracts

### From DecoratedRadoGroups

- **Conventions** `LogNormalization` and `logLabel`.
- **§1.2, §1.4** The reciprocity law, requests over finite sets and `IsWeaklyRado`.
- **§§4.3–4.5** The `ℤ_ℓ`-coefficient argument of 4.3 step 2, the commutator map `ν_G` and
  `IsFreeOnAbelianization`.
- **§5.2** `TwoNilpotentGroupOn` with (C1)–(C4); **§5.3** the order-free labels and `IsGraph`; **§§5.5, 5.7**
  the model group of a pair and the coordinate cochains; **§5.8** `TwoNilpotentGroupOn.IsWeaklyRado`;
  **§5.9** `nonempty_continuousMulEquiv`; **§5.10** `map_ker_χOne`.

### From ClassFieldTheory

- **§5.1** Local invariants, `Br(K_v)[n]` cyclic of order `n` when `μ_n ⊂ K_v`, the local Hilbert pairing
  and local duality for `H²(G_{K_v}, ℤ/n)`.
- **§6.1** Finite local reciprocity, with the quadratic test
  `TauCeti.ClassFieldTheory.localArtinMap_quadratic_eq_hilbertSymbol`: `χ_a(Art_v(b)) = (a, b)_v`.
- **§7.1** The absolute local Artin map, mapping units onto inertia.
- **§11.1** `globalArtinMap`, trivial on principal ideles (`globalArtinMap_principal`), with arithmetic
  Frobenius at unramified primes.
- **§13.1** Class fields of moduli: ray class fields and their Galois groups
  (`gal_rayClassField_equiv_rayClassGroup`).
- **§14.1** `hilbertProductFormula`.

### From GlobalNumberFields (completed)

- **Layer 2: moduli and ray class carriers**: `RayClassGroup` and the ray-class exact sequence
  `𝒪_K^× → (𝒪_K/𝔪)^× → Cl(K, 𝔪) → Cl(K) → 0`, used in §§1.1, 2.4 and 2.5.

### From ArithmeticGaloisDuality

- **§R02.4.5a** (3): `Ш²(K, ℤ/n)` is dual to `Ш¹(K, μ_n)`.
- **§R02.4.5b** `Ш¹(K, μ_n) = 0` when `8 ∤ n`.
- **§R02.4.6** The exact dyadic obstruction for `Ш¹(K, μ_{2^k})`, absent when `2` is totally ramified in
  `K(ζ_{2^k})/K`.

### From ArithmeticGaloisRepresentations

- **§7.6** *Projective lifting*: `H²(G_K, ℚ/ℤ) = 0` for a number field `K`.

### From ProfiniteCohomology

- **§2.1, §8.1** The explicit `H²` and the `(1, 1)` cup product; **§4.3** coefficient colimits; **§5.3** the
  long exact sequence; **§8.6** the Bockstein, equal to the cup square in degree one
  (`TauCeti.explicitBockstein1_eq_explicitCup11_self`); **§9.6** the Kummer isomorphism; **§9.8** the mod-2
  Kummer characters `TauCeti.kummerCharacter` and `TauCeti.kummerCup`.

### From Tau Ceti

- `NumberField.Chebotarev.infinite_frobeniusPrimeSet` (`NumberTheory/Chebotarev/Density/Chebotarev.lean`).
- `TauCeti.pLowerCentralSeries` (`Topology/Algebra/Group/LowerCentralSeries.lean`).
- `TauCeti.maximalProPQuotient`, `TauCeti.existsUnique_continuousMonoidHom_maximalProPQuotient`
  (`Topology/Algebra/Group/Profinite/MaximalProP.lean`); `TauCeti.IsProP`.
- `TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv` (`Topology/Algebra/GroupExtension/`).
- `TauCeti.nonempty_continuousMulEquiv_freeProP_of_not_mu` (`NumberTheory/LocalField/ProP/Free.lean`).
- `TauCeti.iwasawaSigma_mul_iwasawaTau_mul_inv` (`NumberTheory/LocalField/Tame/Presentation.lean`).
- `TauCeti.NumberField.classNumber_eq_one_of_mem_heegnerDiscriminants`
  (`NumberTheory/ClassNumberOne/`).

### From Mathlib

- `Field.absoluteGaloisGroup`, `InfiniteGalois`, `QuotientGroup` with its topology,
  `ContinuousMulEquiv`, `NumberField.classNumber`, `NumberField.discr`, `IsTotallyComplex`,
  `Algebra.TensorProduct`, `PadicInt`, `IsPrimitiveRoot`, `Sylow`.

## References

- P. Koymans and C. Pagano, *Two-step nilpotent extensions are not anabelian*, Math. Z. **306**
  (2024), art. 31; arXiv:2301.10342v1, with the same numbering — §1 (Thms. 1.1, 1.2, 1.4,
  Cors. 1.3, 1.5, Conjs. 1.6, 1.7), §6 (Props. 6.1–6.4, Cor. 6.5, Thm. 6.6), §7 (Props. 7.1, 7.2,
  Lemma 7.3, Props. 7.4–7.7, Cors. 7.8, 7.9, Thm. 7.10), §8 (Thm. 8.1).
- J. Neukirch, A. Schmidt and K. Wingberg, *Cohomology of Number Fields*, 2nd ed., Grundlehren 323,
  Springer, 2008 — Thm. 7.5.11, Cor. 9.1.10, as cited by KP; used through the suppliers above.
- K. Miyake and H. Opolka, *On nilpotent extensions of algebraic number fields I*, Nagoya Math. J.
  **125** (1992), 1–14 — Thm. 2 (i).
- R. Shimizu, *The pro-𝒞 anabelian geometry of number fields*, arXiv:2303.02931 — Thm. 7.11,
  Conjecture 7.12, Remark 7.15 (i), (iii), numbered as in v2 (2026). In v1 (2023) Thm. 7.11 is
  Cor. 7.11 and Remark 7.15 (iii) is absent; Conjecture 7.12 and Remark 7.15 (i) are the same.
