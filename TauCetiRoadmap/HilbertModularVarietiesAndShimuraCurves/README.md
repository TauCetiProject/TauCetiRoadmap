# Roadmap: Hilbert modular varieties and quaternionic Shimura curves

**Summary.** Over a totally real number field F, Hilbert modular varieties classify abelian varieties of dimension [F:ℚ] with an action of the integers of F and a polarization of prescribed shape. Quaternionic Shimura curves are attached to quaternion algebras over F split at exactly one real place. This roadmap constructs both at finite level, with the integral, cohomological and p-adic structures that arithmetic applications use. Totally definite quaternion algebras give finite sets instead of curves, carrying modules of quaternionic forms.

The first main theorem is the Čerednik–Drinfeld uniformisation. Let B be split at exactly one real place and division at a finite place v, with maximal level at v and the other levels as in Boutot–Zink. Let B̌ be definite at every real place, split at v and equal to B elsewhere. After unramified base change and with an explicit descent datum, the completion along v of the curve's canonical integral model is the quotient by B̌× of `B_f×/U` times Drinfeld's formal model of the projective line over Fᵥ minus its Fᵥ-rational points. It respects level changes and Hecke operators, and at sufficiently small tame level the model is regular and semistable.

The second is Ihara's lemma for a totally definite quaternion algebra D over any totally real field, split at a finite place w. For a compact open level H unramified at w, the two degeneracy pullbacks send pairs of 𝔽ₗ-valued functions on the finite set `D×\D_f×/H` to functions at Iwahori level H₀(w). After localizing at any non-Eisenstein maximal ideal of the Hecke algebra this map is injective, even when [F:ℚ] is odd or l is ramified in F. Eisenstein ideals are those containing Tᵥ − 2 and Sᵥ − 1 for almost all v split in some finite abelian extension of F. Without localization the constant pair (1, −1) lies in the kernel.

The third is Manning and Shotton's Ihara lemma for the Shimura curves. Let l > 2 and let D be a quaternion division algebra split at exactly one real place, with level K sufficiently small and hyperspecial at a split finite place w. Let m be non-Eisenstein, with absolutely irreducible residual Galois representation whose image has order divisible by l, plus a condition when l = 5. Take finite coefficients over the residue field, acted on by the level away from w and trivially by rational central stabilizers. Then the degeneracy map from two copies of étale H¹ at level K to H¹ at level K₀(w) is injective after localizing at m. For a finite free integral lattice lifting them, it is injective with saturated image and finite free cokernel.

The fourth concerns Taylor's moduli spaces of Hilbert–Blumenthal abelian varieties whose torsion at two distinct odd primes is identified, compatibly with Weil pairings, with two prescribed Galois modules. A chosen geometric component descends to its field of definition, where it is smooth, geometrically irreducible and quasi-projective. Under six explicit conditions on the residual representation, an auxiliary prime p and CM data, Taylor's space over a totally real field has local points above l and p, given by explicitly constructed abelian varieties. With real points under a sign condition, these are the local input to potential modularity.

Every theorem below keeps the prime, level, lattice and component hypotheses that make it true: a polarization-class quotient, a selected Weil-pairing component and a fine moduli space are different objects, and a construction in characteristic zero gives nothing integral at a ramified prime. [Suggested.lean](Suggested.lean) states no theorem: Mathlib and Tau Ceti lack the moduli spaces, models and cohomology these theorems need.

Within Tau Ceti, the roadmap builds on PELModuli for moduli of polarized abelian schemes with endomorphisms and level, and on ShimuraVarieties for the canonical models defining the quaternionic curves. GL2AutomorphicRepresentationsAndTransfer supplies quaternionic forms, their Hecke operators and the quaternionic transfer to GL₂. PotentialModularityAndCompatibleSystems uses the torsion twists in its Moret–Bailly arguments. GL2ModularityLifting uses the definite modules, Taylor–Wiles levels and the Ihara lemma.

The seven Hilbert layers run from trace lattices and moduli, through integral models and levels, to the torsion twists. The quaternionic layers run from the canonical curves and Drinfeld's local geometry to the curves' cohomology and Ihara's lemma; the next section shows how they interleave.

## How to read the build

The layers carry the identifiers by which other roadmaps cite them. The numbered layers interleave according to the prerequisites below; their subsection identifiers remain the citation keys. Local Drinfeld geometry (R18.5, part 1) precedes the quaternionic PEL comparison (R18.2, part 1). Arithmetic uniformisation (R18.5, part 2) then supplies the division-prime input to the integral models (R18.2, part 2). Sections R18.5.17a and R18.5.18 use the split Hecke normalization (§R18.3.6) and the residual quaternionic Hecke ideal (§R18.3.15); these two sections and §§R18.3.1–R18.3.3, on which they rest, use only suppliers and are built before R18.5, part 2. After R18.4.24a, the central-torus comparison R18.4.24b and the supplier specialization R18.4.25a, build cohomological automorphic eigenspaces, then the R34.6 adapter and extensions early rank-two eigensystem realisation and local compatibility (§R18.3.29), then early finite-level quaternionic Galois–Hecke realization (§R18.4.27), before the local-type and patching consumers. The remaining localized-control targets of R18.3, part 2 follow these early targets. Subsection identifiers are the citation keys; the table gives their build order across the interleaving. Section R18.5.15 opens the arithmetic uniformisation part.

| Layer | Delivers |
| --- | --- |
| H0 | Integral trace lattices, their duals and stabilizers, and the centres of the Hilbert data, using the supplied derived-group comparison. |
| H1 | Ordered polarizations, the Hilbert PEL instance, the determinant condition, tame levels, good-prime representability, Weil pairings and the complex comparison. |
| H2 | Deligne–Pappas local and integral models at every prime, the Rapoport and ordinary loci, the Hasse ideal and formal Hasse neighbourhoods. |
| H3 | Unit-square kernels, the finite tame polarization group, the arithmetic polarization quotient and Hecke isogenies. |
| H4 | Hybrid, scalar-multiplier and arithmetic full levels, integral `Γ₀` levels, effective level groups and the connected unit limit. |
| H5 | The rational modular comparison, real-quadratic cusps, Hodge splitting, algebraic weights and a nonprincipal ramified example. |
| H6 | Paired torsion Isom torsors, twisted moduli and their component descent, real and finite local points, and the Allen restriction variant. |
| R18.1 | The one-real-split quaternionic datum, its canonical curve, effective stabilizers and the Yuan–Zhang PEL bridge. |
| R18.5, part 1 | Local geometry §§1–6; arithmetic stabilizers §7a; height labels and very free actions §§8–10; separated chart quotient §11; arithmetic quotient §7; auxiliary PEL factors §12; integral moduli, polarized isogeny classes and basic uniformisation §§12a–12c; quaternionic transfer §13 and quotient graphs §14. |
| R18.2, part 1 | §§1–3: PEL instance, small levels and quaternionic p-divisible sheaf; then split-place comparison and its finite-level fields (§R18.5.19); then §§4–7: connected/finite PEL comparisons, split integral model and torus bridge. |
| §§R18.3.1–R18.3.3, R18.3.6, R18.3.15 | Definite class sets, integral weights, fixed-central-character forms, the split Hecke normalization and the residual quaternionic Hecke ideal, built early because §§R18.5.17a–R18.5.18 use them. |
| R18.5, part 2 | Čerednik–Drinfeld uniformisation, the rational case, Eichler orders with their local levels, indices and right ideal classes, class-set refinement fibres and Brandt matrices, dual graphs and monodromy and the all-level tower. |
| R18.2, part 2 | Integral model towers, coarse and ℚ-factorial models, Hecke extensions, the arithmetic Hodge line, integral p-divisible groups, Kodaira–Spencer and the CM-bridge comparisons. |
| R18.3, part 1 | The remaining targets: neat-level reduction, pairings, norm-factor forms, the definite Ihara lemma, Taylor–Wiles levels, quaternionic transfer and dyadic twists. |
| R18.4, early geometry | §§R18.4.1–R18.4.25, including the supplied geometric comparison (§R18.4.24a), central-torus comparison (§R18.4.24b) and specialized FrankeInput (§R18.4.25a), ending with cohomological automorphic eigenspaces. |
| R18.3.29 | early rank-two eigensystem realisation and local compatibility: R34.6 realization/compatibility adapter and the Taylor/Kisin, degree-one and stable-lattice extensions. |
| R18.4.27 | Hecke-valued early finite-level quaternionic Galois–Hecke realization from those individual representations. |
| R18.4, remaining targets | §R18.4.26 and §§R18.4.28–R18.4.36: local types, patching, Ihara, saturation and the supplied Saito projector specialization and purity. |
| R18.3, part 2, §§30–32 | The Steinberg obstruction, localized control and ramified signs, using the preceding individual and Hecke-valued realizations. |
| R18.6 | The interfaces consumed by arithmetic applications; it has no targets of its own. |

The headline theorems require Hilbert and quaternionic moduli, their integral and formal models, adelic quaternionic forms and arithmetic coefficient cohomology. These carriers are not available at the pins, so [Suggested.lean](Suggested.lean) contains no theorem signatures. The lattice, unit-group, congruence-level, class-set and linear-algebra APIs below specify the infrastructure for those results.

## Conventions

**Hilbert data (H0–H6).** F is a totally real number field, `g=[F:ℚ], O=O_F` its ring of integers, `𝔡` its absolute different and `Σ` its set of real embeddings. For a nonzero invertible ordered fractional ideal c write `D=𝔡⁻¹` for the trace-dual ideal (not a quaternion algebra). The rational Hilbert groups are

```text
G  = Res_{F/ℚ} GL₂,      G* = G ×_{Res_{F/ℚ} G_m} G_m,
```

where the maps are the determinant and the scalar inclusion. A star always denotes the scalar-determinant group. Its full domain has two common-sign components, whereas G has independent signs at the real embeddings; the chosen positive connected domain is `ℍ^Σ`. The homological convention for h and the trace-form sign are those of §H0.0, used consistently in the complex moduli comparison.

Lattices use row vectors:

```text
L_c = O ⊕ c⁻¹𝔡⁻¹,   L_c^# = c ⊕ 𝔡⁻¹ = c·L_c,   ψ_{c,a}(x,y) = Tr_{F/ℚ}(a(x₁y₂ − x₂y₁)),  a ∈ c.
```

This is a family of integral forms; no generator of c is chosen. The balance law is `ψ_{c,ba}(x,y)=ψ_{c,a}(bx,y)=ψ_{c,a}(x,by)`; it is not an O-linear scalar multiplication on the `ℤ`-valued output. An ordered module has a selected positive component at each real embedding, and an ordered ideal isomorphism preserves those components.

Unless a target says otherwise, `N≥4` is prime to p, the tame `μ_N` level is a map `𝔡⁻¹⊗μ_N→A[N]`, and the generic full `p^n` level is a frame of `A∨[p^n]`. The level action is `γ·α=α∘adj(γ)`: adjugation reverses products, so this is a left action. A compatible local isomorphism `β:c⁻¹O_p≅𝔡⁻¹(1)` fixes the pairing multiplier, and replacing `β` by `uβ` replaces the multiplier b by `u⁻¹b`. Integral `Γ₀` levels are finite locally free subgroup schemes, including non-étale ones; full constant frames are characteristic-zero data.

Let `U=O_F×, U⁺` its totally positive subgroup, `U_M={u∈U : u≡1 mod MO}` and `S_M={u² : u∈U_M}`. Square roots in `U_M` need not be totally positive. Distinguish `Δ(M)=U⁺/S_M` from `Δ_n(N)=(U_{p^n}∩U⁺)/S_{p^nN}`, from the ineffective scalar image `Z_n` and from a selected pairing-multiplier fibre. Polarization quotients retain their quotient stacks; a coarse torsor assertion requires trivial geometric stabilizers for the relevant action (§H3.6). The connected inverse limit stabilizes to its images `I_n⊂Δ_n(N)`; at `p=2` the projections onto the whole of `Δ_n(N)` need not stabilize to isomorphisms (§H4.19).

**Quaternionic curves (R18.1, R18.2, R18.4, R18.5).** B/F is a division quaternion algebra split at exactly the designated embedding τ among the real places. Its canonical compact curve is defined over `τ(F)`, identified with F only through `τ`. Fix a maximal finite adelic order `O_B` and all local splittings. At v|p write `K=(F_v^{ur})^` for the completed maximal unramified extension; an auxiliary reflex completion K′ is a different field. The effective pro-level centre is the closure of `F×` in `B_f×`, whereas a finite arithmetic stabilizer on `ℍ` is divided by its rational scalar subgroup. The split rational modular case is stated separately and has its cusps. In R18.4 the level is sufficiently small in the effective central quotient, so the curve is smooth and proper with no cusps; coefficients are the integers O of a finite extension of `ℚ_l`, the algebraic coefficient lattice is level-stable with the specified central character and is trivial on every rational scalar stabilizer `Γ_g∩F×`. Its finite étale reductions descend through the effective central kernel at every level and correspondence in use (§R18.4.1). These coefficient hypotheses apply throughout R18.4, including the compact automorphic comparisons. A perfect integral pairing is an extra hypothesis wherever integral duality is used. Hodge–Tate weights here are filtration indices, so `HT(ε_p)=−1`; negate the labelled weights of FiniteFlatGroupsAndIntegralPadicHodgeTheory when importing its statements.

**Local Drinfeld geometry (R18.5).** `K/ℚ_p` is finite, with integers `O_K`, uniformizer `π`, residue field k of size q, completed algebraic closure C and completed maximal unramified extension Ǩ; valuations satisfy `ord_K(π)=1`. Group heights are `O_K`-relative: absolute Barsotti–Tate height is `[K:ℚ_p]` times relative group height. For quasi-isogenies, relative height is the logarithm of degree to base q after clearing denominators, and absolute p-height is `[k:𝔽_p]` times that relative height. A special strict formal `O_D`-module has relative height four and Lie rank two. The framing quasi-isogeny follows Boutot–Zink (from the variable object to the fixed one); Boutot–Carayol reverse it, and the comparisons invert it and change the sign of heights accordingly. The normalized homography action, the BZ height shift `ord_K(det)` and the BZ right `Π⁻¹` descent translation are distinct maps. The canonical Yuan–Zhang datum uses the central-twist adapter of §R18.1.1a: its descent element is `s=Nrd(Π)Π⁻¹`, with the norm embedded centrally at v. Raw BZ local moduli conventions are retained until that adapter is applied. For the global statements F is totally real and B/F is split at exactly one real place `τ` and division at v|p; the invariant exchange B̌ is definite at every real place, split at v and agrees with B elsewhere, with the fixed local and away-from-v identifications of the sources. Central scalars act trivially on P¹ and on the tree and are removed before freeness is tested. Dual graphs are multigraphs: loops and repeated edges are kept, and an edge reversed by an element of a finite arithmetic stabilizer is deleted in Kurihara's sense rather than turned into a loop.

**Definite algebras (R18.3).** For the Khare–Wintenberger specializations F has even degree, D/F is totally definite and split at the finite places where a `GL₂` splitting is used, and O denotes the integers of a sufficiently large finite extension of `ℚ_p` with residue field k. A finite free coefficient representation `τ` and a continuous character `ψ:A_{F,f}×/F×→O×` satisfy `τ(z)=ψ(z)⁻¹` on `U∩A_{F,f}×`. The level U is compact open, except in the explicitly stated dyadic variant with full division factors. The general-field class-set, coefficient and form adapters (§§R18.3.1–R18.3.3), norm-fibre and Ihara targets (§§R18.3.7–R18.3.8), and characteristic-zero transfer targets (§§R18.3.19–R18.3.22) impose neither parity of `[F:ℚ]` nor unramifiedness of the coefficient prime in F; they retain their stated local splitting and coefficient-model hypotheses. The Hecke polynomial `X²−T_vX+q_vS_v` uses arithmetic Frobenius; purity statements use geometric Frobenius; `q_v` is a unit in k in every residual evaluation.

**Topological coefficients (R18.4).** Ordinary sheaf/singular comparison uses ArithmeticLocallySymmetricSpaces ALS.F.3, `LocallySymmetric.SheafDerived.isoSingular`, for any commutative coefficient ring and arbitrary local-system stalks on semi-locally contractible spaces. For a relative pair (T,Z), Z is closed and semi-locally contractible; to identify relative cohomology with compact supports on T ∖ Z, T is compact Hausdorff. These hypotheses hold on the supplied finite CW and Borel–Serre models and are retained in the Hilbert, quaternionic and central-torus applications. Restriction, coefficient maps, pullbacks and support maps use that comparison; traces use ALS.F.3's proper finite-fibre pushforward and the stalk-sum map for finite covers of locally compact Hausdorff spaces. Section R18.4.12 constructs the arithmetic bidual adapter and the ordinary/derived-adic comparison using the supplied finite-cell models.

## Layer H0: Integral Hilbert data and trace lattices

Transport the rational Hilbert data of PELModuli M5.4 and ShimuraData §§5.3–5.4, then construct the c-dependent integral lattice, different and polarization family.

### H0.0 Rational Hilbert data and trace embedding

Transport the full Hilbert datum and the star Hilbert datum as convention adapters to ShimuraData §§5.3–5.4 and PELModuli M5.4, respectively, for a totally real number field F of degree g. Their rational groups are `G = Res_{F/ℚ} GL₂` and `G* = G ×_{Res_{F/ℚ} G_m} G_m`. The rational star datum and trace embedding are owned by PELModuli, and the full datum and star inclusion by ShimuraData. Their domains have respectively independent and common signs.

Put `C=diag(1,−1)` on column vectors in every real factor. Transport the supplied h by `h=C h_PEL C⁻¹`: its τ-component sends `a+bi` to `[[a,b],[−b,a]]`. Transport the supplied positive trace form by the same C. Write the supplied rational trace form as `ψ₀(x,y)=Tr_{F/ℚ}(x₁y₂−x₂y₁)`; the transported positive Riemann form is `ψ₀(C⁻¹x,C⁻¹y)=−ψ₀(x,y)`. Transport the supplied closed trace embedding to `GSp(V,−ψ₀)`, with group map `j_new(g)=C j_PEL(C⁻¹gC)C⁻¹`, which is again the standard action on the transported coordinates. This keeps `ψ(x,h(i)x)>0`. The integral family of §H0.4 retains `ψ₀`, recording this sign at the Siegel comparison. For row vectors, `(xg)ᵀ=gᵀxᵀ`; transpose reverses composition, so the right row action and left column action are compared with that reversal.

Transport the supplier's splitting-field group identifications, field/base-change compatibilities, scalar determinant multiplier, alternating nondegenerate trace form, faithful closed immersion and h-compatibility. The reflex fields remain `ℚ`, and C identifies the chosen positive domains after the corresponding relabelling of half-planes. Sections H0.1 and H0.3–H0.5 construct the centre specialization and c-dependent integral refinements; they do not reconstruct the rational datum.

**Checks.**

- For `F = ℚ`, the two fibre-product groups identify with `GL₂`, the reflex field is `ℚ` and the full domain has two components.
- For a real quadratic field the independent-sign domain has four components, while the common-sign domain has two; the selected upper-half-plane product is the same.
- For `F=ℚ`, on the standard rational basis, `ψ₀(e₁,e₂) = 1`, `h(i)e₁ = −e₂` and `−ψ₀(e₁,h(i)e₁) = 1`; reversing the trace-form sign changes this last value.
- A scalar `t` in every factor has multiplier `t²`; independent determinants in the factors do not define a scalar multiplier when they differ.
- A nonzero vector is detected by the trace pairing after extending scalars; the zero form fails nondegeneracy even though it is alternating.

(Source: [BHW23](#references), Notation 5.1 and §5.1, pp.1740–1743, and §8.1, p.1766; [Rap78](#references), §1, pp.257–264. The trace and component formulas are the indicated restrictions of scalars.)

*Needs:* PELModuli M5.4 and M0.12; ShimuraData §§5.3–5.4; Mathlib `Algebra.trace` and its nondegeneracy for finite separable field extensions.

### H0.1 Derived groups and algebraic centres

**Theorem.** On §H0.0’s groups G and G*, compute the algebraic centres and dimensions: `Z(G)=Res_{F/ℚ}G_m`. Z(G*) is the subgroup of scalar matrices `t I₂` with t² in the diagonal `G_m`, including its finite geometric components; its identity component is diagonal `G_m`. Dimensions are 4g and 3g+1. No connectedness of the full centre of G* is assumed.

*Proof route.* Base change the imported groups to a splitting field: G becomes `∏GL₂` and G* the common-determinant subgroup. Use the derived-group comparison of ShimuraData §5.4, transported through §H0.0, and compute centralizers factor by factor; preserve the equations `t_τ²=t_σ²` as scheme equations, not merely real points. Descend the comparisons along the imported restriction-of-scalars and fibre-product maps.

**Checks.**

- For F = ℚ, both groups have dimension 4 and centre G_m.
- For real quadratic F, the group dimensions are 8 and 7, and the imported derived groups both have dimension 6.
- Over a splitting field for real quadratic F, the star centre has components t₂ = t₁ and t₂ = −t₁; at (t₁,t₂) = (1,−1) the squares agree but the point is outside the diagonal identity component.

(Source: [BHW23](#references) Notation 5.1, pp.1740–1741; the centre and dimension formulas follow by computing the scalar-determinant fibre product.)

*Needs:* ShimuraData §5.4 (derived-group and adjoint comparison); [§H0.0 Rational Hilbert data and trace embedding](#h00-rational-hilbert-data-and-trace-embedding); [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs).

### H0.2 Independent signs and common signs

**Comparison.** Transport ShimuraData §5.4's star inclusion through the C and row/column adapters of §H0.0. The resulting map identifies the common-sign G* domain `H^Σ` ⊔ `(H⁻)^Σ` with the corresponding two components of the G domain `(H^±)^Σ`. The latter has `2^g` components; both have complex dimension g and reflex field `ℚ`. The connected positive domains are equal, but the full conjugacy classes differ for g>1.

*Proof route.* Apply ShimuraData §§5.3–5.4 to its supplied data and conjugate both sides by C. Its component count, dimension, connected adjoint comparison and reflex field are preserved by this datum isomorphism. Record the relabelling of upper and lower half-planes on both sides.

**Checks.**

- For `F=ℚ` the transported inclusion is the identity on the full two-component datum.
- For real quadratic F, C exchanges the two common-sign components while the full domain still has four components.
- A tuple with opposite determinant signs stays outside G* after conjugation by C.

(Source: [BHW23](#references) Notation 5.1, pp.1740–1741; compute the real conjugacy classes using the determinant sign at each embedding.)

*Needs:* ShimuraData §§5.3–5.4; [H0.1 Derived groups and algebraic centres](#h01-derived-groups-and-algebraic-centres); [§H0.0 Rational Hilbert data and trace embedding](#h00-rational-hilbert-data-and-trace-embedding); [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs).

### H0.3 Polarization lattice

**Definition.** For a nonzero invertible fractional ideal c of O, let `D=FractionalIdeal.dual ℤ ℚ O=d⁻¹` and `L_c=O⊕c⁻¹D⊂F²`, with row-vector convention. This is the integral lattice refining §H0.0’s rational representation. For an integral ideal c, `K_c` is its finite adelic stabilizer; a column convention uses the transpose-conjugate lattice.

*Construction.* Reuse the pinned fractional ideal and trace-dual carriers; define only this Hilbert lattice. Use invertibility of c and the trace-dual formula to identify the second summand. Fix the row convention before calculating stabilizers.

Its API:

- Construct `L_c` as the O-submodule `O×c⁻¹d⁻¹` of `F×F`.
- `(x, y)∈L_c` iff `x∈O` and `y∈c⁻¹d⁻¹`.
- `L_c` is projective of rank 2 over O and free of rank 2g over `ℤ`.
- For `a∈F×`, `diag(1, a⁻¹)` carries `L_c` to `L_{ac}` in the row convention.

**Checks.**

- For F = ℚ and c = ℤ, L_c = ℤ²; for c = 2ℤ, L_c = ℤ ⊕ (1/2)ℤ. The vector (0,1/2) lies in the latter but not in ℤ².
- `L_c` is defined for a nonprincipal c without choosing a generator.
- For `c=O` the second summand is the pinned trace dual of O, not O unless d is trivial.

(Source: [BHW23](#references) Notation 5.1(3) and Definition 5.2(1), pp.1740–1741.)

*Needs:* [§H0.0 Rational Hilbert data and trace embedding](#h00-rational-hilbert-data-and-trace-embedding); [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs); Mathlib `FractionalIdeal.dual`, `FractionalIdeal.dual_eq_mul_inv`.

### H0.4 Integral trace polarization family

**Definition.** For `a∈c` and `x, y∈L_c` set `ψ_{c, a}(x, y)=Tr_{F/ℚ}(a(x₁y₂−x₂y₁))∈ℤ`. This is a family parametrized O-linearly by c, rather than a canonical principal symplectic form. Nonzero a gives a nondegenerate rational alternating form; totally positive a has the polarization sign prescribed in §H0.0 (negate the form if the positive h(i) convention is used).

*Construction.* Multiply the wedge in `c⁻¹d⁻¹` by `a∈c`, obtaining `d⁻¹`. Apply the pinned trace-dual membership criterion to obtain an integer. Restrict the imported rational trace form, recording its sign and parameter. For `b∈O` move b between the parameter and either lattice argument inside the commutative trace expression. This gives the balancing law and the precise O-module action on the form family.

Its API:

- Map c to the alternating ℤ-bilinear forms on `L_c` by `a↦ψ_{c, a}`.
- Evaluation is `Tr(a(x₁y₂−x₂y₁))`.
- `ψ_{a+b}=ψ_a+ψ_b` and `ψ_0=0`.
- For every number field F, parameter a and vector x in F², `ψ_a(x,x) = 0`.
- For nonzero c, `a∈c` and `x,y∈L_c`, the value `ψ_{c,a}(x,y)` is an integer: `∃ n ∈ ℤ, ψ_a(x,y) = n`.
- For every number field F, the rational form on F² has zero radical exactly when its parameter a is nonzero.
- For `b∈O`, `ψ_{ba}(x, y)=ψ_a(bx, y)=ψ_a(x, by)`. This specifies the O-action on the family of ℤ-bilinear forms; it is not scalar multiplication of their `ℤ`-valued outputs.

**Checks.**

- Over `ℚ, c=ℤ, a=1` its value on the two standard basis vectors is 1.
- The `a=0` form is zero, hence is not declared nondegenerate.
- For `F=ℚ(√2)`, the second summand uses `d⁻¹=(2√2)⁻¹O`, preventing a false O² self-duality assertion.

(Source: [BHW23](#references) Notation 5.1(3), p.1740; compare DP §2.12.)

*Needs:* [H0.3 Polarization lattice](#h03-polarization-lattice); [§H0.0 Rational Hilbert data and trace embedding](#h00-rational-hilbert-data-and-trace-embedding); [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs); Mathlib `Submodule.mem_traceDual`, `Algebra.trace`.

### H0.5 Trace-dual lattice and its stabilizer

**Theorem.** For `ψ(x, y)=Tr(x₁y₂−x₂y₁)`, the ℤ-dual lattice of `L_c` is `c⊕d⁻¹=c L_c`. Its finite adelic row stabilizer is the unit group `K_c` of the order `[[Ô,(cd)⁻¹Ô],[cdÔ,Ô]]`: equivalently, its matrices have these entry ideals and determinant in `Ô×`. Invertibility over `A_{F,f}` alone is insufficient. Intersecting with `G*(A_f)` imposes rational scalar determinant. These are equalities of lattices and groups, including nonprincipal c.

*Proof route.* Dualize the two summands using the pinned fractional-ideal trace-dual formula. Use the row action: `L_c γ⊆L_c` determines the four entry ideals, and `L_c γ=L_c` additionally requires determinant in `Ô×`. The adjugate then preserves the same order and division by the unit determinant gives its inverse. Apply the calculation locally, then take restricted products.

**Checks.** For `F=ℚ` and `c=ℤ, K_c=GL₂(Ẑ)`. The matrix diag(2,1) satisfies the integral entry conditions and belongs to `GL₂(A_{ℚ,f})`, but contracts `ℤ₂²` strictly and is excluded by its nonunit determinant. The identity satisfies both conditions.

(Source: [BHW23](#references) Notation 5.1(3) and Definition 5.2(1), pp.1740–1741; the displayed order is interpreted through its units to enforce lattice equality.)

*Needs:* [H0.3 Polarization lattice](#h03-polarization-lattice), [H0.4 Integral trace polarization family](#h04-integral-trace-polarization-family); Mathlib `FractionalIdeal.dual_eq_mul_inv`, `FractionalIdeal.dual_dual`.

### H0.6 Hodge and abelian type witnesses

**Theorem.** §H0.0’s transport of PELModuli M5.4’s trace embedding of (G*, X*) into the Siegel datum, with the sign fixed by the integral trace family, is a Hodge-type witness in ShimuraVarieties §P.1. The identity `Res SL₂→Res SL₂` on the derived groups induces the common connected adjoint datum, and is an abelian-type witness in ShimuraVarieties §P.1 for (G, X). It does not assert a Hodge-type embedding of the exact group G.

*Proof route.* Verify closed immersion and compatibility with h for §H0.0’s map, not just faithfulness of a real representation. Use the common derived group and connected adjoint domains for the central-isogeny condition. Separate the integral lattice refinement from the rational type assertion.

**Checks.**

- At F=ℚ the transported witness is the genus-one Siegel datum.
- The C transport changes both h and the trace-form sign, preserving positivity.
- For g>1 the derived identity does not turn the exact full group G into the supplied scalar-determinant G*.

(Source: [BHW23](#references) Notation 5.1, extension p.1741.)

*Needs:* [H0.1 Derived groups and algebraic centres](#h01-derived-groups-and-algebraic-centres), [H0.2 Independent signs and common signs](#h02-independent-signs-and-common-signs), [H0.4 Integral trace polarization family](#h04-integral-trace-polarization-family); [§H0.0 Rational Hilbert data and trace embedding](#h00-rational-hilbert-data-and-trace-embedding); [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs).

### Examples

For `F=ℚ` and `c=ℤ` the lattice is `ℤ²` and `ψ_{ℤ,1}((1,0),(0,1))=1`. For `F=ℚ(√2)` the different is (2√2), so the second summand of `L_O` is `(2√2)⁻¹O` and O² is not self-dual for the trace form. For a real quadratic field the full G domain has four components and the G* domain two.

### Dependencies

This layer uses PELModuli (M0.12, M5.4); ShimuraData (§§5.3–5.4); ShimuraVarieties (§§P.1–P.3); Mathlib `Algebra.trace`, `FractionalIdeal.dual`, `FractionalIdeal.dual_dual`, `FractionalIdeal.dual_eq_mul_inv`, `Submodule.mem_traceDual`.

## Layer H1: Hilbert–Blumenthal moduli and pairings

Specialize the relative abelian-scheme and PEL theory to ordered polarization modules. Keep the full determinant polynomial, the tame row-level convention and the finite-flat Weil pairing in every comparison.

### H1.0 Serre tensor by a projective polarization module

**Supplied specialization.** For any scheme S, an abelian scheme `A/S` with a unital O_F-action i and a finite projective O_F-module P, this is `relativeSerreTensor` of AbelianSchemesAndArithmeticModuli §A1.3a at R = O_F and M = P. Commutativity gives P its right action and the resulting tensor its O_F-action. The tensor is the supplied abelian scheme representing `T ↦ P ⊗_{O_F} A(T)`, with its universal balanced map. Its functoriality in P and A, identity and composition laws, finite sums, unit comparison, independence of projective splittings and arbitrary base change are the specializations of `relativeSerreTensor-functoriality` and `relativeSerreTensor-base-change`. In particular an invertible nonprincipal fractional ideal defines the tensor without a generator.

Use AbelianSchemesAndArithmeticModuli §A4.7a, `relativeSerreTensor-lie-tate`, for `Lie(P ⊗_O A/S) ≅ P ⊗_O Lie(A/S)` and, for every prime ℓ invertible on S, `T_ℓ(P ⊗_O A) ≅ P ⊗_O T_ℓ A`, including finite ℓ-power torsion and transition maps. Over a field the Tate comparison is Galois equivariant. The Lie comparison has no invertibility restriction on S.

The Hilbert-specific API gives invertible-module cancellation and tensor-Hom adjunction for O-linear homomorphisms, and the dual comparison `(b ⊗_O A)∨ ≅ b⁻¹ ⊗_O A∨` for an invertible O-module b, where `b⁻¹ = Hom_O(b,O)`. Retain the finite-flat comparison `(P ⊗_O A)[n] ≅ P ⊗_O A[n]` for every integer `n ≥ 1` over arbitrary S, even when n is not invertible: the right side is the finite locally free summand of `A[n]^r` cut out by any projective splitting of P. Exactness of projective tensor identifies this summand with the kernel of [n], and supplied independence and base change make the comparison canonical. This extends the finite-torsion comparison beyond A4.7a's stated domains. (Sources: AbelianSchemesAndArithmeticModuli §§A1.3a, A4.7a; [Conrad, Serre tensor](#references), §7, Theorems 7.2 and 7.5, pp.101–103, for finite-flat kernels; [Rap78](#references), §1, pp.257–264; [DP94](#references), §§2.1, 2.6, pp.64–65, for ordered polarization and tensor evaluation.)

**Checks.**

- `O_F ⊗ A` is canonically `A`, with its original action and identity universal map.
- The zero projective module gives the zero abelian scheme, and `O_F² ⊗ A` gives `A × A`.
- An invertible nonprincipal `c` still defines the tensor, and `c⁻¹ ⊗ (c ⊗ A)` is canonically `A`; no chosen basis of `c` occurs in this isomorphism.
- Changing the idempotent presentation preserves the universal balanced map and every induced torsion comparison.
- For a supersingular elliptic curve in characteristic p and `P=ℤ`, the finite-flat p-torsion comparison is the identity on `A[p]`; its geometric-point p-adic Tate module is zero and is not a lisse rank-two realization.

*Needs:* AbelianSchemesAndArithmeticModuli §§A1.3a, A4.7a, A2, A3.1–A3.3, A6.25; finite projective O_F-modules and their duals.

### H1.1 Ordered polarization module

**Definition.** An ordered invertible O-module is a projective rank-one O-module c with, for each real embedding `τ, a` chosen component `c_τ^+` of `(c⊗_{O, τ}ℝ)\{0}`. Its positive cone is the set of elements whose images lie in all selected components. Fractional ideals have the standard embedding order, and ordered isomorphisms preserve each component.

*Construction.* Transport the projective rank-one module to a fractional ideal; retain the ordering as part of the object. Define positivity using real scalar extension, agreeing with the pinned totally-positive predicate for the standard O object.

Its API:

- Package the invertible O-module with the chosen real half-lines.
- The intersection of their inverse images in c.
- A module isomorphism is ordered iff it sends each selected real half-line to the selected half-line.
- For standard `c=O`, its cone equals `{a∈O` | NumberField.IsTotallyPositive(a:F)}.

**Checks.**

- For `O=ℤ` the standard cone consists of positive integers.
- Multiplication by `−1` is not an automorphism of the standard ordered module.
- An invertible nonprincipal ideal with its embedding cones is admitted without a basis.

(Source: [Tay02](#references) §1, p.10, ordered invertible OM-module.)

*Needs:* Tau Ceti `NumberField.IsTotallyPositive`; Mathlib `FractionalIdeal.dual`.

### H1.2 Symmetric real multiplication polarizations

**Definition.** For an A1 abelian scheme A/S of relative dimension g with unital injective real multiplication `ι:O→End_S(A), P(A, ι)` is the étale sheaf of O-linear maps `f:A→A∨` satisfying `f=f∨` under A2 biduality. `P(A, ι)^+` is the subsheaf of polarizations, defined by A2 ampleness. On the Hilbert locus the sheaf is an invertible O-module with its embedding-wise order; the evaluation condition is imposed by the separate c-polarization definition.

*Construction.* Use the imported dual and Hom sheaf to equalize f and `f∨` and impose O-linearity. The positive cone comes from ample line bundles via A2; define the DP evaluation condition separately from a single positive homomorphism. Use the Serre tensor of §H1.0 and étale localization to interpret c as an ordered locally constant sheaf.

Its API:

- The symmetric O-linear Hom sheaf `P(A, ι)`.
- The subsheaf of positive homomorphisms from A2 ampleness.
- A section is an O-linear map equal to its bidual transpose.
- Pullback is the A2 Hom/duality base-change map on the stipulated Hilbert locus.
- Two sections of `P(A, ι)` agree if their underlying `A→A∨` morphisms agree; the symmetry and O-linearity proofs add no extra section data.

**Checks.**

- For a geometric elliptic curve the symmetric Hom group is `ℤ`, with its degree-positive ray.
- Zero is symmetric and is excluded from the positive cone.
- If `λ` is a polarization, `−λ` is symmetric but not positive.

(Source: [DP94](#references) §§1.1–1.5 and 2.1, pp.60–64.)

*Needs:* [H1.1 Ordered polarization module](#h11-ordered-polarization-module); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A1`, `A2`, `A3`.

### H1.3 Ordered c-polarization

**Definition.** For an ordered invertible O-module c and a real-multiplication abelian scheme A/S, a c-polarization is an ordered isomorphism `c_S≅P(A, ι)`, preserving the positive cones, whose evaluation `A⊗_O c→A∨` is an isomorphism. The Serre tensor is the supplied specialization of §H1.0; duality and positivity come from AbelianSchemesAndArithmeticModuli A2/A3. This is the DP condition, including nonprincipal c.

Its API:

- The ordered isomorphism with the DP evaluation condition.
- The induced evaluation isomorphism `A⊗_O c≅A∨`.
- Evaluation and positivity commute with arbitrary base change.
- Every positive section gives a polarization whose Rosati involution fixes O.

**Checks.**

- For `F=ℚ, c=ℤ` this is the principal elliptic polarization.
- The negative symmetric map reverses the cone and is not a c-polarization.
- No global generator of c is required.

(Source: [DP94](#references) §§1.1–1.5 and 2.1, pp.60–64.)

*Needs:* [H1.2 Symmetric real multiplication polarizations](#h12-symmetric-real-multiplication-polarizations), [H1.1 Ordered polarization module](#h11-ordered-polarization-module); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A3`, `A3.9`.

### H1.4 Hilbert PEL instance

**Construction.** For c as in H1, specialize M0/M1 with `B=F, *=id, V=F², L=L_c` and the c-indexed integral trace polarization family. At primes where a chosen positive `a∈c` and d give the good PEL lattice hypotheses, this is the usual trace-pairing PEL datum; the homological h and positivity sign agree with H0. At other primes it is a generic-fibre datum with a DP integral extension constructed in H2, not an application of M2 smoothness.

*Construction.* Insert the actual lattice and scalar involution into M0; verify `ψ(ax,y)=ψ(x,ay)`. Use H0 type witnesses and A2 positivity to match M1’s homological convention. List every inverted prime of the chosen good lattice; do not propagate that list to H2.

Its API:

- The specialization map from the ordered c-polarization data to M0/M1.
- The adjoint action of every `a∈F` is the identity involution `a↦a`.
- The integral lattice is `L_c` and its trace dual is c `L_c`.
- The specialized M1 objects are exactly H1’s HBAV objects with the listed level and determinant conditions.

**Checks.**

- For `F=ℚ, c=ℤ` obtain the genus-one PEL object.
- For nonprincipal c the lattice comparison retains c rather than replacing it by O.
- A ramified prime failing the perfect-lattice condition cannot be declared smooth by M2.

(Source: [BHW23](#references) Notation 5.1 and Definition 5.3, pp.1740–1741.)

*Needs:* [H0.6 Hodge and abelian type witnesses](#h06-hodge-and-abelian-type-witnesses), [H0.5 Trace-dual lattice and its stabilizer](#h05-trace-dual-lattice-and-its-stabilizer), [H1.3 Ordered c-polarization](#h13-ordered-c-polarization); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M0.5`, `M1.2`; Mathlib `AlgebraicGeometry.Scheme`.

### H1.5 Full Hilbert determinant condition

**Theorem.** In characteristic zero, and on the integral Rapoport locus, Lie(A) is rank one over `O⊗𝒪_S` and for every `a∈O` its characteristic polynomial is `Norm_{F/ℚ}(T−a)`. This full polynomial is the M0 determinant condition; equality of traces alone is insufficient in ramified characteristic. The all-base DP implication is proved in H2 from flatness of the universal model and pullback, not from equality on geometric points.

*Proof route.* Use the characteristic-zero Hilbert multiplicities and the free rank-one module on the Rapoport locus to compute the regular-representation norm polynomial. Store all characteristic-polynomial coefficients in M0’s determinant interface and its base-change compatibility. For the ramified non-Rapoport locus use H2’s universal-flatness argument. A DP⇔Kottwitz converse is neither used nor asserted.

(Source: [DP94](#references) Proposition 2.7 and Corollary 2.9, pp.65–66.)

*Needs:* [H1.4 Hilbert PEL instance](#h14-hilbert-pel-instance); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A4`; [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M0.18`.

### H1.6 Hilbert tame level functors

**Definition.** Over `ℤ[1/N], N≥4`, the tame `μ_N` level is an O-linear closed immersion `d⁻¹⊗_ℤμ_N→A[N]`. Define the `K₀(c, N), K₁(c, N)` and K(c, N) variants through the corresponding finite-flat subgroup, marked quotient/Cartier-dual generator, and full lattice-level conditions. Their adelic groups are the row stabilizers of H0 with reductions respectively [[*,*],[0,*]], [[*,*],[0,1]], and `I₂`. The `μ_N` functor matches this `K₁` convention, not an unexplained `e₁` convention.

*Construction.* Specialize the imported finite-flat torsion and M1 level functors with `d⁻¹` visible. Use Cartier duality and the chosen row convention to identify the marked quotient and lower-right 1 subgroup. Define isomorphisms and base change through M1, retaining rigidity `N≥4`.

Its API:

- An O-linear closed immersion `d⁻¹⊗μ_N→A[N], N` invertible.
- Pullback preserves the level and closed immersion.
- The complex lattice stabilizer is `K₁(c, N)` with lower-right entry 1.
- The full-level, marked-quotient and subgroup levels have their compatible forgetful maps.

**Checks.**

- For `F=ℚ` the `μ_N` inclusion is the direct multiplicative Y_μ(N) marking. The separate point-model
  comparison uses the specified W_N⁻¹.
- If N is not invertible, the same level is not silently treated as an étale constant basis.
- Conjugating the row convention by the standard symplectic matrix converts the marked `e₂` quotient stabilizer to the `e₁` stabilizer.

(Source: [BHW23](#references) Definitions 5.2 and 5.4(1), pp.1741–1742.)

*Needs:* [H1.3 Ordered c-polarization](#h13-ordered-c-polarization), [H0.5 Trace-dual lattice and its stabilizer](#h05-trace-dual-lattice-and-its-stabilizer); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A3`; [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M1.7`.

### H1.7 Good-prime representability and universal family

**Theorem.** For the H1 PEL instance with M2’s good-prime hypotheses, the specialized moduli is a smooth separated finite-type algebraic stack. If `N≥4` rigidifies all automorphisms it is an algebraic space with its descended universal HBAV. Scheme and quasi-projective assertions require the DP representability/ample hypotheses used in H2 or the polarized ample-line construction in H6; they are not inferred merely from trivial inertia. The all-prime DP algebraic-space construction and its scheme refinement scheme representability of the DP model (§H2.2b) are H2 targets.

*Proof route.* Apply M2 only after checking the integral lattice and determinant hypotheses. Check that an automorphism fixing the `μ_N` marking and polarization is trivial at the stipulated tame level. Distinguish the representable algebraic-space statement from the stronger DP scheme statement.

**Checks.**

- At an unramified good prime the smooth moduli construction applies.
- At a ramified prime M2 good-prime smoothness gives no conclusion; use the DP construction instead.
- Rigidifying `N≥4` removes inertia, but the global scheme formulation still uses scheme representability of the DP model (§H2.2b).

(Source: [BHW23](#references) §5.1.2, pp.1744–1745.)

*Needs:* [H1.4 Hilbert PEL instance](#h14-hilbert-pel-instance), [H1.5 Full Hilbert determinant condition](#h15-full-hilbert-determinant-condition), [H1.6 Hilbert tame level functors](#h16-hilbert-tame-level-functors); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M2.8`, `M2.9`.

### H1.8 Linearized Hilbert Weil pairing

**Construction.** For an integer `m≥1` invertible on S and a c-polarized HBAV, define `ẽ_m:A[m]×A∨[m]→d⁻¹⊗_ℤμ_m` by `ẽ_m(x, y)(a)=e_m(ax, y)`. Under the trace identification `d⁻¹≅Hom_ℤ(O,ℤ)`, it is perfect O-bilinear and `Tr∘ẽ_m=e_m`. Combining `λ⁻¹` with it gives an alternating pairing on `A∨[m]` with target `c d⁻¹⊗μ_m`; equivalently its first argument is twisted by `c⁻¹` and the target is `d⁻¹⊗μ_m`. The pairing on integral finite-flat torsion is an fppf pairing, not a pairing just of geometric points.

*Construction.* Use the A3 Weil pairing and its Rosati adjointness to make `a↦e_m(ax,y)` O-linear. Apply the trace-dual identification; prove perfectness by the imported Cartier-dual Weil perfectness. Transport through the actual `λ` and retain the `c⁻¹` twist.

Its API:

- The O-linearized pairing on `A[m]×A∨[m]`.
- `Tr(ẽ_m(x, y))=e_m(x, y)`.
- `ẽ_m(ax, y)=a·ẽ_m(x, y)=ẽ_m(x, ay)`.
- The construction commutes with base change and compatible torsion transition maps.

**Checks.**

- For `O=ℤ, d=ℤ` the linearized and original Weil pairings agree.
- For ramified F the target is `d⁻¹⊗μ_m`, rather than a canonically identified `O⊗μ_m`.
- Pairing either zero torsion section gives the identity section of `μ_m` and the zero additive linearization.

(Source: [BHW23](#references) Definition 5.6 and equation (5.1), p.1743.)

*Needs:* [H1.3 Ordered c-polarization](#h13-ordered-c-polarization), [H0.5 Trace-dual lattice and its stabilizer](#h05-trace-dual-lattice-and-its-stabilizer); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A3`; Mathlib `Submodule.mem_traceDual`, `AlgebraicGeometry.Scheme`.

### H1.9 Pairing and ideal change laws

**Theorem.** At p, choose `β:c⁻¹O_p≅d⁻¹(1)`. If `β′=u β` with `u∈O_p×` and the pulled-back pairing is `b·⟨` , `⟩_β`, then `b′=u⁻¹b`. Rescaling a c-polarization by `η∈O×,+` while fixing the `A∨` basis changes b to `η⁻¹b`. An ordered isomorphism `c→c′` transports both `λ` and `β` and yields a comparison functor; totally positive multiplication and changes of roots of unity satisfy the corresponding multiplicative cocycle laws. The `μ_N` comparison does not make `c d⁻¹(1)` canonically trivial.

*Proof route.* Compare `β` and `u β` in the determinant pairing to get `b′=u⁻¹b`. Replace `λ⁻¹` by `η⁻¹λ⁻¹` to calculate polarization rescaling. Use Serre tensor functoriality and multiply the scalar changes to prove the cocycle identities.

(Source: [BHW23](#references) Definition 5.6, equation (5.2), footnote(2), pp.1743–1744; Lemma 8.9, p.1769.)

*Needs:* [H1.8 Linearized Hilbert Weil pairing](#h18-linearized-hilbert-weil-pairing), [H1.1 Ordered polarization module](#h11-ordered-polarization-module), [H1.6 Hilbert tame level functors](#h16-hilbert-tame-level-functors).

### H1.10 Complex Hilbert moduli comparison

**Comparison.** For `N≥4` and the selected ideal/lattice data, `X(c, μ_N)_ℂ` identifies with `Sh_{K₁*(c, N)}(G*, X*)`, and the variants identify with their matching `K, K₀, K₁` levels. The isomorphism is induced by polarized homology with the trace lattice and the H0 datum. It includes M3’s actual component decomposition; changing ideal representatives or `β/root` choices changes the displayed moduli trivialization by the H1 comparison laws.

*Proof route.* Apply M3 to the checked Hilbert instance, using A5’s homological polarization convention. Identify the lattice stabilizers through H0 and the tame marking through H1. Keep the ker¹/component labels unless their vanishing is separately proved; verify every level and ideal-change map.

(Source: [BHW23](#references) §5.1.2, pp.1744–1745.)

*Needs:* [H1.4 Hilbert PEL instance](#h14-hilbert-pel-instance), [H1.6 Hilbert tame level functors](#h16-hilbert-tame-level-functors), [H1.9 Pairing and ideal change laws](#h19-pairing-and-ideal-change-laws); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M3.4`, `M3.6`.

### H1.11 Toric rank of real-multiplication degenerations

**Theorem.** Let S be a scheme and G/S a semi-abelian scheme of relative dimension `g=[F:ℚ]`, that is, a smooth separated commutative group scheme of finite type whose geometric fibres are extensions `0→T_s̄→G_s̄→B_s̄→0` of an abelian variety (the pinned `TauCeti.AlgebraicGeometry.AbelianVariety`) by a torus, with a unital ring homomorphism `ι:O→End_S(G)`. A torus over a field k is an affine group scheme of finite type over k whose coordinate Hopf algebra becomes a split torus over an algebraic closure (the pinned `TauCeti.torusAffineGroupSchemeProperty`); the pinned anti-equivalence `TauCeti.torusCommHopfAlgCatOpEquivTorusAffineGroupSchemeCat` identifies such tori with their coordinate Hopf algebras, on which the character groups below are defined. A homomorphism from a torus to an abelian variety over `k(s̄)` is zero (proof route), so `T_s̄` contains every subtorus of `G_s̄`; hence `T_s̄` and the toric rank `dim T_s̄` depend only on `G_s̄`.

- (i) **Dichotomy.** At every geometric point s̄, `dim T_s̄` is 0 or g. If it is 0, `G_s̄` is an abelian variety. If it is g, then `B_s̄=0`, `G_s̄=T_s̄` is a torus, and its character group `X*(T_s̄)=Hom(T_s̄,𝔾_m)` (the pinned `TauCeti.CommHopfAlgCat.geometricCharacterGroup` of the coordinate Hopf algebra of `T_s̄`), with the O-action induced by ι, is an invertible O-module.
- (ii) **Semistable reduction.** Let R be a discrete valuation ring with fraction field K and residue field k, and let A/K be an abelian variety of dimension g with a unital ring homomorphism `O→End_K(A)` and semistable reduction in the sense of NeronModelsAndSemistableAbelianVarieties §3.1. Either A has good reduction, or the identity component of the special fibre of its Néron model is a torus of dimension g. In the second case its character lattice, with its Galois action as given by the pinned `TauCeti.TorusCommHopfAlgCat.characterLatticeFunctor` on its coordinate Hopf algebra, is an invertible O-module, and `Gal(k^sep/k)` acts on it O-linearly through a character with values in `{±1}`.
- (iii) **No intermediate strata.** For G as in (i), every point of S has either an abelian-variety fibre or a geometric fibre that is a torus; no fibre has both a nonzero torus and a nonzero abelian quotient, so the stratification of S by toric rank has only the ranks 0 and g.

The Rapoport and Deligne–Pappas conditions are not used; only the unital O-action and the relative dimension g enter. Abelian varieties, tori over a field with their coordinate Hopf algebras, character lattices with their Galois action, the extension of homomorphisms to Néron models, the triviality of pointed morphisms from the projective line to an abelian variety and the torsion units of a field with a real place are pinned Tau Ceti declarations, named where they enter; semi-abelian schemes and their toric rank are not, and the target is the definition above with (i)–(iii).

*Proof route.* (i) A homomorphism from a torus to an abelian variety over the algebraically closed field `k(s̄)` is zero: the torus is split, a homomorphism from `𝔾_m^r` to a commutative group scheme is the product of its restrictions to the r factors, each restriction extends from `𝔾_m` to `ℙ¹` because an abelian variety is proper and `ℙ¹` is a regular curve, and a morphism from `ℙ¹` to an abelian variety that sends a rational point to zero is zero (the pinned `TauCeti.AlgebraicGeometry.projectiveLine.eq_one_of_comp_eq_one`). Applied to a subtorus T′ of `G_s̄` followed by `G_s̄→B_s̄`, this puts T′ inside `T_s̄`; applied to `T_s̄` followed by an endomorphism of `G_s̄` and by `G_s̄→B_s̄`, it shows that every endomorphism of `G_s̄` preserves `T_s̄`, and ι induces a unital action of O on `X*(T_s̄)`, a free ℤ-module of rank `dim T_s̄≤g`. Then `X*(T_s̄)⊗ℚ` is a vector space over F, so `dim T_s̄` is a multiple of g. If `dim T_s̄=g`, then `dim B_s̄=0`, and `X*(T_s̄)` is a finitely generated torsion-free O-module of rank one, hence invertible. (ii) Each endomorphism in the image of O extends uniquely to the Néron model (NeronModelsAndSemistableAbelianVarieties §1.5; at the pin `TauCeti.AlgebraicGeometry.Neron.NeronModel.extendHom` with `extendHom_id`, `extendHom_comp` and `isMonHom_extendHom_iff`), so O acts unitally on the model, on the maximal torus T of the identity component of its special fibre and on `X*(T)` (§2.4 there); by semistability that identity component is semi-abelian of dimension g (§3.1 there). Apply (i) over an algebraic closure of k. Toric rank 0 is good reduction, because for a semistable abelian variety toric rank zero is equivalent to good reduction, and toric rank g leaves abelian rank 0, because the toric and abelian ranks add up to the dimension (both §3.1 there). The Galois action commutes with O, so it factors through `Aut_O(X*(T))=O×`; a continuous action on a finitely generated discrete module has finite image, and the torsion of `O×` is `{±1}` because F has a real embedding (the pinned `TauCeti.NumberField.Units.torsionOrder_eq_two_of_isReal`). (iii) is (i) at each point.

*Needs:* NeronModelsAndSemistableAbelianVarieties §§1.5, 2.4, 3.1; AbelianSchemesAndArithmeticModuli §§A0.1, A1.1; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety`, `TauCeti.torusAffineGroupSchemeProperty`, `TauCeti.torusCommHopfAlgCatOpEquivTorusAffineGroupSchemeCat`, `TauCeti.CommHopfAlgCat.geometricCharacterGroup`, `TauCeti.TorusCommHopfAlgCat.characterLatticeFunctor`, `TauCeti.AlgebraicGeometry.projectiveLine.eq_one_of_comp_eq_one`, `TauCeti.AlgebraicGeometry.Neron.NeronModel.extendHom`, `TauCeti.AlgebraicGeometry.Neron.NeronModel.isMonHom_extendHom_iff`, `TauCeti.NumberField.Units.torsionOrder_eq_two_of_isReal`.

**Checks.**

- For `F=ℚ` the theorem is the dichotomy between elliptic curves and one-dimensional tori, and the character in (ii) is trivial for split and nontrivial for nonsplit multiplicative reduction.
- For `F=ℚ(√2)` a geometric fibre of toric rank one would make `√2` act on `X*(T)≅ℤ` by an integer whose square is 2; there is none.
- Without the O-action the conclusion fails: for an elliptic curve E over a field, `E×𝔾_m` is semi-abelian of dimension two with toric rank one, so it carries no unital action of the integers of a real quadratic field.

(Source: [Rap78](#references) §2.9.1, p.273: for a split semistable bad degeneration with O-action over a complete discretely valued field, the character group of the toric part is a torsion-free O-module of positive rank, so the abelian part vanishes and the torus has a projective rank-one character module. Parts (i)–(iii) in the stated generality follow from the rank count in the proof route.)

### Examples

Over `ℚ` an ordered c-polarization with `c=ℤ` is a principal polarization of an elliptic curve. For the nonprincipal ideal `c=(2,√10)` of `ℤ[√10]` the polarization module is not free, and the c-polarization is defined without choosing a generator.

### Dependencies

This layer uses earlier layers H0; AbelianSchemesAndArithmeticModuli (A1, A2, A3, A4, A6.25); PELModuli (M0, M1, M2, M3); Tau Ceti `NumberField.IsTotallyPositive`; Mathlib `AlgebraicGeometry.Scheme`, `FractionalIdeal.dual`, `Submodule.mem_traceDual`. §H1.11 also uses AbelianSchemesAndArithmeticModuli §A0.1; NeronModelsAndSemistableAbelianVarieties §§1.5, 2.4, 3.1.

## Layer H2: Deligne–Pappas models and ordinary neighbourhoods

Construct the prime-to-p tame integral moduli problem at every p, including 2 and the primes ramified in F. Good-prime smoothness and all-prime flatness have different hypotheses. Schemes may be used on fine étale presentations; the global scheme formulation uses scheme representability of the DP model (§H2.2b).

### H2.1 Hilbert self-orthogonal local model

**Definition.** For a base S, the Hilbert local model `LM_O/S` classifies `(O⊗𝒪_T)`-submodules `W⊂(O⊗𝒪_T)²` which are locally direct summands of rank g as `𝒪_T`-modules and satisfy `W=W^⊥` for the `O⊗𝒪_T`-valued wedge pairing. It is the corresponding closed subscheme of the rank-g Grassmannian. Rank-one freeness over `O⊗𝒪_T` is an open condition, not part of the whole local model at ramified primes.

*Construction.* Use the imported Grassmannian to impose O-stability and self-orthogonality as closed conditions. Use a local trivialization of the c-polarization module to identify the pairing with the standard wedge. Define the open rank-one locus separately.

Its API:

- The closed self-orthogonal O-stable Grassmannian model.
- T-points are exactly the specified rank-g self-orthogonal direct summands.
- Construction commutes with arbitrary base change.
- The open rank-one `O⊗𝒪_T` submodule locus is the Rapoport local-model locus.

**Checks.**

- For `O=ℤ` obtain `ℙ¹_S`, the space of lines in `𝒪_S²`.
- After an étale splitting of O at an unramified prime obtain a product of g projective lines.
- For k[T]/T², the submodule generated by `Te₁` and `Te₂` is self-orthogonal of k-dimension 2 but not free of rank-one over k[T]/T².

(Source: [DP94](#references) §3.2, p.68, and §4.1, pp.70–71.)

*Needs:* [H0.5 Trace-dual lattice and its stabilizer](#h05-trace-dual-lattice-and-its-stabilizer); [AlgebraicModuliForArithmeticGeometry](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md) `§1.3`.

### H2.2 Deligne–Pappas integral Hilbert model

**Construction.** Fix a nonzero ordered invertible integral ideal `c, N≥4` with `(N, Norm(c))=1`, and p∤N. The `DP μ_N` functor of H1, including the evaluation isomorphism, has a separated finite-type algebraic-space model over `ℤ_(p)`, with its universal HBAV; an auxiliary sufficiently fine full tame level gives an étale presentation. Its ℚ-fibre is H1’s canonical geometric Hilbert variety. The scheme formulation is scheme representability of the DP model (§H2.2b), proved from this all-prime DP construction and its ample-line descent, beyond the good-prime M2 theorem.

*Construction.* Construct the DP functor using the imported abelian and level objects, and use DP2.1’s full-level representability. Pass from a fine full tame presentation to the `μ_N` functor by the matching finite level quotient and effective descent. Compare the generic fibre via H1; do not use M2’s good-prime smoothness to prove an arbitrary-prime statement.

Its API:

- The integral algebraic-space moduli object with universal HBAV.
- Morphisms `T→X_DP` correspond functorially to DP c-polarized HBAVs with `μ_N` level over T.
- Its ℚ-fibre identifies with the H1 canonical moduli variety with matching level.
- Prime-to-p tame level forgetful maps and the universal family commute with pullback.

**Checks.**

- For `F=ℚ, c=ℤ` recover the good integral `Y_μ(N)` moduli problem of ModularCurves §5.1a.
- For `F=ℚ(√2), p=2, N=5` the DP evaluation functor is allowed; the whole model is not declared smooth.
- N divisible by p is excluded from this prime-to-p tame construction.

(Source: [DP94](#references) §2.1, p.64; BHW §5.1.2, p.1744.)

*Needs:* [H1.3 Ordered c-polarization](#h13-ordered-c-polarization), [H1.6 Hilbert tame level functors](#h16-hilbert-tame-level-functors), [H1.10 Complex Hilbert moduli comparison](#h110-complex-hilbert-moduli-comparison); [AlgebraicModuliForArithmeticGeometry](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md) `§3.5`; [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M1.11`.

### H2.2a Finite étale descent with an ample line

**Theorem.** Let S be affine noetherian and Y/S quasi-projective of finite type. For a free action of a finite constant group H, construct the quotient scheme Y/H and descend every H-linearized ample invertible sheaf with its actual cocycle. The quotient is quasi-projective over S. Also prove effective descent of quasi-projective schemes along finite étale surjections of affine noetherian bases when an ample-line cocycle is supplied. The group need not be commutative and its order need not be invertible on S. Descend compatible proper polarized abelian families separately using AlgebraicModuliForArithmeticGeometry §3.5.

*Proof route.* Form the algebraic-space quotient using §§5.1–5.4. For an ample A on Y, the conjugate tensor `⊗_{h∈H}h*A` is ample and has the permutation linearization. Construct H-stable affine neighborhoods of each finite orbit by products of suitably chosen ample sections; their invariant affine rings give quotient charts and glue. For a linearized line the free-action torsor gives effective module descent. Products of translates of sections give an ample descended power. For finite étale base descent, pass to a finite Galois splitting cover and apply the same semilinear construction, retaining the supplied line cocycle. Identity and composition follow from effective descent.

**Checks.**

- `H=1` returns Y and its line.
- The nonproper modular curve Y(N) is allowed; proper-family descent alone does not construct its twist.
- A noncommutative symplectic Isom group is allowed; freeness comes from its action on the splitting torsor.
- A free constant `C_p`-action in characteristic p is allowed; no averaging by 1/p is used.

(Source: [Stacks, Groupoids §25, Lemma 39.25.3, tag 0CCJ](https://stacks.math.columbia.edu/tag/0CCJ), finite locally free quasi-projective descent; [Stacks, Algebraic Spaces §14, Lemma 66.14.2, tag 07S7](https://stacks.math.columbia.edu/tag/07S7), finite locally free free actions on quasi-projective schemes; the invariant affine construction supplies the stated ample descent.)

*Needs:* AlgebraicModuliForArithmeticGeometry §§1.4, 3.5, 5.1–5.4 (very ample powers, module descent and effective finite algebraic-space quotients).

### H2.2b Scheme representability of the DP model

**Theorem.** Under §H2.2's hypotheses on c, N and p, the representing algebraic space `X_DP` is a scheme over `ℤ_(p)`. Construct a sufficiently fine full prime-to-p level presentation with an ample line: choose a positive element of c giving a polarization, construct its polarized-moduli parameter scheme with a projective embedding from ample powers on the abelian schemes, and prove the DP polarized-moduli comparison finite: rigidity makes its fibres discrete, and the positive Rosati norm bounds the images of fixed real-multiplication generators in the endomorphism lattice, giving finite fibres; combine quasi-finiteness with DP properness. Pull back an ample line along this finite comparison. Construct the norm line and its permutation cocycle for the finite level-forgetting group. Since the `μ_N` functor is rigid, this presentation is a finite étale torsor for its effective level group. Apply §H2.2a to descend an ample power and obtain the scheme. No assumption that the level-group order is prime to p is made.

**Checks.**

- For `F=ℚ` this gives the integral Y_μ(N) scheme of ModularCurves §5.1a.
- For `F=ℚ(√2)`, `p=2` and `N=5`, scheme representability holds without asserting smoothness.
- A finite level group of order divisible by p still admits the torsor/norm-line descent; trivial inertia alone would not prove scheme representability.

(Source: [BHW23](#references) §5.1.2, p.1744, for the scheme formulation; [DP94](#references) §2.1, p.64, for the proper comparison to polarized moduli and full-level presentation; §H2.2a for the ample descent.)

*Needs:* [H2.2 Deligne–Pappas integral Hilbert model](#h22-delignepappas-integral-hilbert-model), [H2.2a Finite étale descent with an ample line](#h22a-finite-étale-descent-with-an-ample-line); AbelianSchemesAndArithmeticModuli §§A2.6–A2.8; AlgebraicModuliForArithmeticGeometry Layers 1–2 (projective parameter schemes and ample lines).

### H2.3 Flatness and normality at every prime

**Theorem.** For the DP model at p∤N, its structure map is flat and locally a complete intersection of relative dimension g; each geometric special fibre is normal, and its nonsmooth locus has codimension at least 2. The total space over `ℤ_(p)` is normal. If p∤disc(F) the whole model is smooth. These assertions hold at `p=2`; ramified p may have singular points.

*Proof route.* Apply Grothendieck–Messing to identify the polarized O-linear deformation functor with LM: DP3.3, including square-zero and nonreduced bases. For each Eisenstein factor, use the DP4.3 graph chart with N equations in 2 N variables and special fibre dimension N to prove flat local-complete-intersection structure. Use DP4.2 strata dimensions to obtain regularity in codimension-one, combine with Cohen–Macaulay `S₂`, and descend through the étale charts.

(Source: [DP94](#references) Theorem 2.2, Corollary 2.3, Theorem 3.3, Proposition 4.4 and §4.5, pp.64–73.)

*Needs:* [H2.1 Hilbert self-orthogonal local model](#h21-hilbert-self-orthogonal-local-model), [H2.2 Deligne–Pappas integral Hilbert model](#h22-delignepappas-integral-hilbert-model); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A4`; [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.4.20–R07.4.24`, `R07.6.8`.

### H2.4 DP determinant identity on arbitrary bases

**Theorem.** The universal DP HBAV satisfies the full norm characteristic-polynomial identity for every `a∈O` on Lie(A). Therefore so does every pullback, including nonreduced bases. Proof uses H2 flatness and the generic H1 determinant identity; it does not infer a sheaf identity merely from field-valued points. This implication does not identify a determinant-only moduli functor with the DP functor.

*Proof route.* On an étale affine presentation, write the characteristic-polynomial coefficients of the locally free Lie bundle. They agree with the norm coefficients after inverting p by H1; flatness makes the coordinate ring p-torsion-free. The coefficient identities descend and pull back to every test scheme.

(Source: [DP94](#references) Proposition 2.7, p.65, and Theorem 2.2, p.64.)

*Needs:* [H1.5 Full Hilbert determinant condition](#h15-full-hilbert-determinant-condition), [H2.3 Flatness and normality at every prime](#h23-flatness-and-normality-at-every-prime), [H2.2 Deligne–Pappas integral Hilbert model](#h22-delignepappas-integral-hilbert-model); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A4`.

### H2.5 Rapoport locus

**Definition.** `X_R⊂X_DP` is the open locus where `ω_A` (equivalently, via the polarized Hodge sequence, the relevant Lie module) is locally free of rank-one over `O⊗𝒪_S`. It has smooth structure map of relative dimension g. At unramified p it is all of `X_DP`; at ramified p its complement in each special fibre has codimension at least 2. No characteristic-zero embedding decomposition is imposed on a ramified integral base.

*Construction.* Use the open rank-one freeness condition on the imported differential bundle. Match it to the smooth local-model stratum and use H2 étale charts. Use the unramified factor splitting only where `O⊗𝒪_S` is étale.

Its API:

- The open rank-one `O⊗𝒪_S` locus of the DP model.
- Membership is local rank-one freeness of `ω_A` over `O⊗𝒪_S`.
- The open subspace and `ω` commute with pullback.
- Its structure map is smooth of relative dimension g.

**Checks.**

- For `F=ℚ` the differential bundle is a line and `X_R=X_DP`.
- For p∤disc(F), `X_R` is the whole model.
- The k[T]/T² local-model module `⟨Te₁, Te₂⟩` fails the rank-one freeness test.

(Source: [AIP §16](#references) §3.1, p.10, definition of the Rapoport open; [DP94](#references) Theorem 2.2, p.64, smoothness of this open.)

*Needs:* [H2.2 Deligne–Pappas integral Hilbert model](#h22-delignepappas-integral-hilbert-model), [H2.1 Hilbert self-orthogonal local model](#h21-hilbert-self-orthogonal-local-model), [H2.3 Flatness and normality at every prime](#h23-flatness-and-normality-at-every-prime); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A4`.

### H2.5a Ordered polarization transport under Serre tensor

For a c-polarized HBAV A/S and an invertible O-module b, equip b ⊗_O A with the ordered polarization module c ⊗_O b⁻². Give b⁻² its positive square ray at every real embedding. The dual comparison of §H1.0 and cancellation identify its evaluation with the original DP evaluation tensored by b⁻¹, hence it is an isomorphism. The Lie comparison identifies its Lie module with b ⊗_O Lie(A/S), so the Rapoport rank-one condition is preserved in both directions. These statements hold over every base, including residue characteristic 2 and primes ramified in F, with no trivialization of b. (Sources: [Rap78](#references), §1, pp.257–264; [DP94](#references), §§2.1, 2.6, pp.64–65.)

**Checks.**

- For b = O, the tensor, the ordered module and the evaluation are the original ones.
- For F = ℚ, c = ℤ and b = 2ℤ, the transported polarization module is (1/4)ℤ; b ⊗ (c b⁻²) = (1/2)ℤ = b⁻¹c, which is the module in the dual comparison. Using c b² instead would give 8ℤ.
- Changing a local generator of b by −1 leaves its inverse-square ray positive; using b⁻¹ in place of b⁻² would reverse the ray.
- Tensoring a rank-one Lie module by an invertible module leaves rank 1, while a rank-two Lie module remains rank 2 and does not enter the Rapoport locus.

*Needs:* §H1.0 (tensor, cancellation, dual and Lie comparisons); §§H1.1–H1.3 (ordered polarizations and DP evaluation); §H2.5 (Rapoport locus).

### H2.6 Ordinary locus and its Rapoport inclusion

**Theorem.** Define the ordinary locus by `A[p^∞]` having ordinary slopes 0 and 1 (height 2g, dimension g), or equivalently invertible determinant Verschiebung on `ω` in characteristic p, using R07.2. For every rational p, this open lies in `X_R`, so its completed neighborhood has the smooth Rapoport geometry. At a ramified prime, `ω` is rank-one over `O⊗k` on this locus; it need not split into embedding lines over the integral base.

*Proof route.* Import the intrinsic ordinary BT criterion from R07.2. Apply the O-linear multiplicative/étale decomposition and the polarized ordinary deformation calculation as in AIP §5.2.4 to identify `ω` as the rank-one `O⊗k` module. Use openness of `X_R` and complete along the ordinary special-fibre open. Hida 9.1 is corroboration only under its own unramified hypotheses.

(Source: [AIP §16](#references) §5.2.4, pp.22–23, ordinary/Rapoport inclusion; §3.1, p.10, Hasse invariant.)

*Needs:* [H2.5 Rapoport locus](#h25-rapoport-locus); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A4`; [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.2`.

### H2.7 Hilbert Hasse ideal

**Definition.** On the special fibre, specialize the generic R07.2 invariant `Ha(A[p])=det(V*)∈(det ω_A)^{⊗(p−1)}`. On an integral formal trivializing chart define `I_Ha=(p,Ĥa)`, where Ĥa is any lift of that section. Changes of trivialization multiply the reduction by a unit, and changes of lift add p times a section, so these ideals glue. It defines the ordinary open by invertibility of Ha; the generic `BT₁` invariant and Fargues LF remain owned by R07.2.

*Construction.* Import det(V*) and its base-change/ordinary criterion from R07.2. Trivialize its actual determinant line, lift locally, and compare two lifts modulo p. Glue the ideals using unit transition functions, retaining `p=2` where the exponent `p−1` is 1.

Its API:

- The coherent chartwise ideal (p,Ĥa) on the Hilbert formal model.
- Replacing Ĥa by Ĥa+pf leaves the ideal unchanged.
- Changing a line trivialization by a unit gives the same glued ideal.
- Ha is invertible exactly on the intrinsic ordinary locus supplied by R07.2.

**Checks.**

- At `p=2` the line is `det ω`, with exponent 1.
- The generators (p,Ĥa) and (p,Ĥa+pf) define equal ideals.
- For a supersingular elliptic fibre the invariant vanishes and the point is not ordinary.

(Source: [AIP §16](#references) §3.1, p.10, determinant Hasse invariant and Hodge ideal.)

*Needs:* [H2.6 Ordinary locus and its Rapoport inclusion](#h26-ordinary-locus-and-its-rapoport-inclusion); [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.2`.

### H2.8 Formal Hasse neighborhoods and lift independence

**Construction.** For a complete p-adic base and a rational `0≤ε=a/b<1`, specialize R2’s section-domain construction to `det ω` and Ha. On each trivializing chart take the admissible blowup chart for `(Ĥa^b, p^a)` in which `Ĥa^b` generates, with p-torsion removed; its generic fibre is `|Ĥa|≥|p|^{a/b}`. The chartwise models glue and the rational domain is independent of the lift. The strict `ε<1` is essential; no identical lift-independence assertion is made at `ε=1`.

*Construction.* Apply the exact R2 construction to the Hilbert line and the ordinary formal base. Compare Ĥa and Ĥa+pf using `|p|<|p|^ε`, and use the nonarchimedean triangle inequality to equate the rational subsets. Use R2’s blowup/gluing result; distinguish any AIP indexed-thickening convention from the chosen `ε` convention.

Its API:

- The formal model and adic rational domain for a/b<1.
- Generic fibre is the inequality `|Ĥa|^b≥|p|^a` on each chart.
- Two lifts congruent modulo p determine equal rational domains for `ε<1`.
- For `ε≤ε′<1` the ε-domain embeds into the ε′-domain.

**Checks.**

- `ε=0` means `|Ĥa|=1` on the integral generic fibre.
- The same rational inequality and lift comparison works at `p=2`.
- At `ε=1` the lifts 0 and p of the zero special-fibre section give respectively empty and whole inequality domains.

(Source: [AIP §16](#references) §3.2, Definition 3.1, pp.10–11, formal thickenings; rational-domain comparison by AdicSpacesPartIII R2 (formal schemes, generic fibres and Hasse domains).)

*Needs:* [H2.7 Hilbert Hasse ideal](#h27-hilbert-hasse-ideal); [AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md) `R2.10`.

### H2.9 Polarization representatives at bad primes

**Comparison.** For any narrow ideal class and `m=p N≠0`, the pinned coprime-representative theorem supplies an integral representative c with gcd(Norm(c), `p N)=1`. Ordered isomorphisms and H1 pairing-choice laws identify the corresponding generic and DP moduli descriptions, and composition obeys the comparison cocycle. Choosing this representative simplifies the integral lattice; it does not remove ramification of F at p or identify different narrow classes.

*Proof route.* Use the pinned theorem instead of reproving approximation for narrow classes. Transport the ordered polarization and tame marking along the positive ideal isomorphism. Check the evaluation and local-pairing diagrams under that transport.

(Source: [BHW23](#references) Definition 5.2 and footnote(2), pp.1741,1744.)

*Needs:* [H1.9 Pairing and ideal change laws](#h19-pairing-and-ideal-change-laws), [H2.2 Deligne–Pappas integral Hilbert model](#h22-delignepappas-integral-hilbert-model); Tau Ceti `NumberField.NarrowClassGroup.exists_mk0_eq_and_isCoprime_absNorm`.

### H2.10 Geometric irreducibility of the special fibre

**Theorem.** Let c, N and p be as in §H2.2 (c a nonzero ordered invertible integral ideal, `N≥4` with `(N, Norm(c))=1`, and p∤N). Let `X_DP` be the Deligne–Pappas model over `ℤ_(p)` with tame `μ_N` level (§H2.2), a scheme by §H2.2b, let `X_R⊂X_DP` be its Rapoport locus (§H2.5), all of `X_DP` when p∤disc(F), and let `X^ord⊂X_DP⊗𝔽_p` be its ordinary locus (§H2.6).

- (i) **Special fibre.** `X_DP⊗𝔽_p` is geometrically irreducible over `𝔽_p`: `X_DP⊗K` is irreducible for every field K of characteristic p, that is, its structure morphism to `Spec 𝔽_p` satisfies Mathlib `AlgebraicGeometry.GeometricallyIrreducible`. Hence it is geometrically connected (Mathlib `AlgebraicGeometry.GeometricallyConnected`, by Tau Ceti `TauCeti.AlgebraicGeometry.GeometricallyIrreducible.geometricallyConnected`).
- (ii) **Ordinary locus.** `X^ord` is a nonempty open subscheme of `X_DP⊗𝔽_p`, hence dense in it, and it is geometrically irreducible; in particular `X^ord⊗𝔽̄_p` is irreducible and connected.
- (iii) **Comparison with full level.** Let `M_N(c)` be the moduli space over `ℤ[1/N]` of triples `(A, λ, α)` over S: an abelian scheme A/S of relative dimension g with a unital action of O whose Lie algebra is locally free of rank one over `O⊗𝒪_S`, an isomorphism `λ:P(A, ι)≅c_S` preserving the positive cones (§H1.2), and an O-linear isomorphism `α:(O/NO)²≅A[N]`; it is an algebraic space smooth over `ℤ[1/N]`. On `M_N(c)` the evaluation `A⊗_O c→A∨` of §H1.3 formed with `λ⁻¹` is an isomorphism. Over `𝔽̄_p`, a primitive N-th root of unity and a generator of `𝔡⁻¹/N𝔡⁻¹` over `O/NO` give an O-linear closed immersion `j₀:𝔡⁻¹⊗μ_N→(O/NO)²` onto the first factor; let `Γ_{j₀}⊂GL₂(O/NO)` be its stabiliser, acting on `M_N(c)` by `α↦α∘γ⁻¹`. Then `(A, λ, α)↦(A, λ⁻¹, α∘j₀)` is a `Γ_{j₀}`-invariant morphism `κ:M_N(c)⊗𝔽̄_p→X_DP⊗𝔽̄_p` that maps the `𝔽̄_p`-points of its source onto the `𝔽̄_p`-points of `X_R⊗𝔽̄_p`, so it is surjective on `𝔽̄_p`-points when p∤disc(F), and the ordinary locus of `M_N(c)⊗𝔽̄_p` is `κ⁻¹(X^ord⊗𝔽̄_p)`.

These statements include `p=2` and the primes dividing disc(F), where `X_DP⊗𝔽_p` need not be smooth and κ reaches only the Rapoport locus. Geometric irreducibility and connectedness of morphisms of schemes are pinned Mathlib and Tau Ceti declarations, named where they enter; Hilbert–Blumenthal moduli, their ordinary loci and the comparison κ are not, and the target is (i)–(iii). Deligne–Ribet write the polarization datum as `λ:P(A)≅c`, with no evaluation condition, and the `μ_N` level with source `O⊗μ_N`; the DP datum is `λ⁻¹`, and over `𝔽̄_p` the two sources of the level differ by the choice of a generator of `𝔡⁻¹/N𝔡⁻¹`.

*Proof route.* (iii) On geometric fibres the composite of the evaluation with the map `A→A⊗_O c` induced by a totally positive `a∈c` is the polarization `λ⁻¹(a)`, so the evaluation is an isogeny between abelian schemes of relative dimension g; its degree is locally constant (AbelianSchemesAndArithmeticModuli §A3.1). Every connected component of `M_N(c)` has a complex point, since `M_N(c)` is smooth, hence flat, over `ℤ[1/N]`. At a complex point put `Λ=H₁(A(ℂ), ℤ)`, a projective O-module of rank two. Then `H₁(A∨(ℂ), ℤ)=Hom_O(Λ, 𝔡⁻¹(1))` and `P(A)=Hom_O(∧²_OΛ, 𝔡⁻¹(1))` ([DR80] (4.2)), and on `H₁`, through λ, the evaluation is `P(A)⊗_OΛ→Hom_O(Λ, 𝔡⁻¹(1))`, `f⊗t↦f(t∧−)` up to sign, an isomorphism because Λ is locally free of rank two. So the degree is one and the evaluation is an isomorphism; `(A, λ⁻¹, α∘j₀)` is a DP c-polarized HBAV with `μ_N` level (§§H1.3, H1.6), which defines κ, and κ is `Γ_{j₀}`-invariant because `γ∘j₀=j₀`. κ takes values in `X_R`, the locus where the Lie algebra is locally free of rank one over `O⊗𝒪_S` (§H2.5). Conversely, the HBAV of a point of `X_R⊗𝔽̄_p` satisfies the Rapoport condition of `M_N(c)`. `A[N](𝔽̄_p)` is free of rank two over `O/NO` ([DR80] p.254), and the image of the level β is a free rank-one submodule, hence a direct summand with free complement over the finite product of local rings `O/NO`; so `β=α∘j₀` for an O-linear basis α, and the point is `κ(A, λ′⁻¹, α)` for its c-polarization λ′. Ordinarity depends only on A. (i) `M_N(c)` is the Rapoport locus of the Deligne–Pappas space of full level N ([DP94] §2.1), which is flat and locally a complete intersection of relative dimension g over `ℤ[1/N]` with normal fibres, and in each fibre the complement of `M_N(c)` has codimension at least 2 ([DP94] Theorem 2.2, Corollary 2.3 and the strata dimensions of §4.2, which §§H2.3 and H2.5 state at `μ_N` level). Rapoport's compactification of that space is proper over `ℤ[1/N]`, again has normal fibres and contains it as a dense open subspace of each fibre, so its Stein factorisation is finite étale over `ℤ[1/N]` and its fibres over the factorisation are geometrically irreducible ([DP94] §2.4, p.65). Hence the connected components of `M_N(c)⊗𝔽̄_p` correspond to those over ℂ and, as there ([DR80] p.255), are indexed by the generators of a free rank-one `O/NO`-module: the index of `(A, λ, α)` is the image of `e₁∧e₂` under `∧²α`, the Weil pairing and λ, so `α↦α∘γ⁻¹` multiplies it by `det γ⁻¹`. The group `Γ_{j₀}` consists of the matrices `[[1, b],[0, u]]` with `u∈(O/NO)×`, so it acts transitively on these components, which are irreducible since `M_N(c)⊗𝔽̄_p` is smooth. Hence every `𝔽̄_p`-point of `X_R⊗𝔽̄_p` lies in `κ(Z)` for one component Z, and the closure of the irreducible set `κ(Z)` contains the closed points of `X_R⊗𝔽̄_p`, which are dense in it. As `X_DP⊗𝔽̄_p` has pure dimension g and the complement of `X_R` in it has codimension at least 2 (§§H2.3, H2.5), `X_R⊗𝔽̄_p` is dense in it, so `X_DP⊗𝔽̄_p` is irreducible. Over the separably closed `𝔽̄_p` irreducibility is geometric (Tau Ceti `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed`), and for a field K of characteristic p the base change to a field containing K and `𝔽̄_p` surjects onto `X_DP⊗K`. (ii) `X^ord` is open (§H2.6). The ordinary locus of `M_N(c)⊗𝔽̄_p` is nonempty ([DR80] p.255; the proof of Theorem (4.5) constructs an ordinary HBAV over a finite field with full level N and polarization module c), so `X^ord` is nonempty by (iii). A nonempty open subscheme of an irreducible scheme is irreducible and dense, and the base change of `X^ord` to a field is a nonempty open subscheme of the irreducible base change of `X_DP⊗𝔽_p`.

*Needs:* §§H1.2, H1.3, H1.6, H2.2, H2.2b, H2.3, H2.5, H2.6; AbelianSchemesAndArithmeticModuli §§A2.5, A3.1; Mathlib `AlgebraicGeometry.GeometricallyIrreducible`, `AlgebraicGeometry.GeometricallyConnected`; Tau Ceti `TauCeti.AlgebraicGeometry.GeometricallyIrreducible.geometricallyConnected`, `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed`.

**Checks.**

- For `F=ℚ` and `c=ℤ` every p∤N is allowed, and `X_DP⊗𝔽̄_p` is `Y_μ(N)⊗𝔽̄_p` (§H2.2, first Check), an irreducible smooth curve whose non-ordinary points form a proper closed subset by (ii), hence a finite set.
- With the full level of (iii) the special fibre is not geometrically connected: `M_N(c)⊗𝔽̄_p` has `#(O/NO)×` connected components, permuted transitively by `GL₂(O/NO)` through the determinant; for `F=ℚ` these are the `φ(N)` components of `Y(N)⊗𝔽̄_p`, on which the Weil pairing of the basis takes its `φ(N)` primitive values. The stabiliser `Γ_{j₀}` already has every unit as a determinant.
- For `F=ℚ(√5)`, where 2 is inert, the theorem applies at `p=2` for every odd `N≥5` prime to `Norm(c)`, and κ is surjective on `𝔽̄_2`-points. For `F=ℚ(√2)` and `p=2`, where 2 ramifies and §H2.2 still constructs the model (its second Check), (i) and (ii) hold although `X_DP⊗𝔽_2` is not asserted to be smooth, and the `𝔽̄_2`-points that κ reaches are exactly those of `X_R⊗𝔽̄_2`, whose complement in the surface `X_DP⊗𝔽̄_2` has codimension at least 2 (§H2.5) and so is a finite set of closed points.

(Source: [DR80](#references) §4, p.254, HBAVs with the Rapoport condition, the polarization module and (4.2); p.255, the full-level moduli space, smooth over `ℤ[1/N]`, the indexing of its geometric connected components, and its ordinary locus; Theorem (4.5) and its proof, pp.256–258, for ordinary points with full level and given polarization module; Corollary (4.6) and its proof, p.258, for the passage to `μ_N` level through the stabiliser of an immersion. The compactification asserted on p.255 is not proper at the primes dividing disc(F); [DP94](#references) introduction, pp.59–60, and §2.4, p.65, give the proper compactification of the Deligne–Pappas full-level space and the irreducibility of the fibres of its Stein factorisation at every prime not dividing the level.)

### Examples

If p∤disc(F) the Deligne–Pappas model is smooth and equals its Rapoport locus. At a ramified p the Rapoport locus is open and smooth of relative dimension g, and its complement in each special fibre has codimension at least 2 (§§H2.3, H2.5). Both statements include `p=2`.

### Dependencies

This layer uses earlier layers H0, H1; AbelianSchemesAndArithmeticModuli (A2, A4); AdicSpacesPartIII (R2); AlgebraicModuliForArithmeticGeometry (Layers 1–2, §3.5, §§5.1–5.4); FiniteFlatGroupsAndIntegralPadicHodgeTheory (R07.2, R07.4.20–R07.4.24, R07.6); PELModuli (M1); Tau Ceti `NumberField.NarrowClassGroup.exists_mk0_eq_and_isCoprime_absNorm`. §H2.10 also uses AbelianSchemesAndArithmeticModuli §A3.1; Mathlib `AlgebraicGeometry.GeometricallyIrreducible`, `AlgebraicGeometry.GeometricallyConnected`; Tau Ceti `TauCeti.AlgebraicGeometry.GeometricallyIrreducible.geometricallyConnected`, `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed`.

## Layer H3: Polarization quotients and Hilbert Hecke maps

Identify the exact unit-square kernels, prove their finiteness and construct the arithmetic polarization-class quotient. Isogenies transport the polarization ideal, so correspondences act on the union of its components.

### H3.1 Tame congruence units

**Definition.** Let `U=O×` and `U⁺=NumberField.totallyPositiveIntegerUnits F`. For a nonzero integral ideal a, define `U_a=ker(U→(O/a)×)`; for an integer M>0 write `U_M=U_{MO}`. Only the congruence subgroup is new; total positivity and subgroup kernels use the pinned carriers.

*Construction.* Use reduction of units and its kernel for `U_a`. Use the square homomorphism on the abelian unit group and the pinned positivity-of-squares theorem to construct `S_M` in `U⁺`.

Its API:

- The subgroup `η≡1` modulo a.
- `η∈U_a` iff `(η−1)∈a`.
- If `a⊂b` then `U_a⊂U_b`.

**Checks.**

- For `O=ℤ, N≥3, U_N={1}` and `S_N={1}`.
- Both `η and−η` have totally positive square, but only those congruent 1 modulo N contribute to `S_N`.
- Congruence of `η²` to 1 modulo N alone does not imply `η∈U_N`.

(Source: [BHW23](#references) Proposition 8.4 and Lemma 8.12, pp.1766,1771.)

*Needs:* Tau Ceti `NumberField.totallyPositiveIntegerUnits`, `NumberField.sq_mem_totallyPositiveIntegerUnits`; Mathlib `QuotientGroup.mk'`.

### H3.2 Congruence square image

**Definition.** For M>0 let `S_M` be the image of `U_M` under `η↦η²` in the pinned subgroup `U⁺` of totally positive units. The square-root congruence is part of this definition. The image is a normal subgroup since `U⁺` is abelian.

Its API:

- The image `S_M≤U⁺` of the square homomorphism on `U_M`.
- `u∈S_M` iff `u=η²` for some `η∈U_M`.
- If M divides M′, then `S_{M′}≤S_M`.

**Checks.**

- For `F=ℚ, M≥3` the image is the trivial subgroup.
- Every image element lies in NumberField.totallyPositiveIntegerUnits F by the pinned square-positivity theorem.
- For `F=ℚ(√2), M=12, ε⁸` is not in `S_12` although `ε⁸≡1` modulo 12: its only roots `±ε⁴` both fail the congruence.

(Source: [BHW23](#references) Proposition 8.4 and Lemma 8.12, pp.1766,1771.)

*Needs:* [H3.1 Tame congruence units](#h31-tame-congruence-units); Tau Ceti `NumberField.sq_mem_totallyPositiveIntegerUnits`.

### H3.3 Positive unit action on polarizations

**Construction.** For the fine `DP μ_N` object, `η∈U⁺` sends `(A, ι, λ, μ_N)` to `(A, ι, ηλ, μ_N)`. This gives an action compatible with base change and the H1 moduli comparisons. The O-linear automorphism [η] of A gives `(A, ι, η²λ, η⁻¹μ_N, ηα)≅(A, ι, λ, μ_N, α)`, with the last marking on `A∨`. The scalar isomorphisms from `U_N` make `S_N` act trivially, so the action factors through `Δ(N)`. This factorization does not identify geometric point stabilizers with `S_N`.

*Construction.* Scale the ordered identification by a positive unit; evaluation remains an isomorphism. Use Rosati adjointness and the actual dual level convention to verify the three isomorphism diagrams. Use the explicit scalar diagrams to kill `S_N`. Rigidity of a polarized marked object does not exclude an isomorphism between distinct polarization scalings.

Its API:

- The `U⁺` action on the c-polarized fine moduli functor.
- The unit 1 acts identically.
- `ηθ` acts as `η` after `θ`.
- The isomorphism induced by [η] identifies the square polarization change `λ ↦ η²λ` with the scalar changes `μ_N ↦ η⁻¹μ_N` and `α ↦ ηα` of the tame and dual-level markings.

**Checks.**

- For `F=ℚ` the positive unit group is trivial.
- `−1` is not an allowed polarization-scaling unit for the standard positive cone.
- A root `η≡1 mod N` supplies a scalar isomorphism for `η²`; non-scalar endomorphisms can give additional point stabilizers.
- At `F=ℚ(√3), c=O_F, N=7`, take `E/ℂ` with `End(E)=ℤ[i]`, `A=E²` with product polarization and `ι(√3)=S=[[1,1+i],[1−i,−1]]`. Then `S†=S`, `S²=3I`, and the Rosati-fixed integral centralizer is `ℤ[S]`: its rational Hermitian part is `ℚ+ℚS`, and the entries force both coefficients integral. Thus this is an ordered DP object. Put `u=7+4√3`, `η=u²=97+56√3` and `f=i(7I+4S)`. One has `f†f=ι(η)`. Modulo 7, `f=4iS` is an involution with trace zero; its +1 eigenspace is a line over `ℤ[i]/7=𝔽₄₉`, on which `S=−2i`, hence is free of rank one over `O_F/7`. A marking `𝔡⁻¹⊗μ₇` onto this line is fixed by f. Consequently `[η]` fixes this moduli point, although `η≡−1 mod 7` excludes `η∈S_7`. Its class has order two since `−u²∈U_7`. This also has `7∤disc(F)=12` and permits `p=5`.

(Source: [BHW23](#references) Lemma 8.2, Definition 8.3 and Proposition 8.4, pp.1765–1766.)

*Needs:* [H1.3 Ordered c-polarization](#h13-ordered-c-polarization), [H1.6 Hilbert tame level functors](#h16-hilbert-tame-level-functors), [H3.2 Congruence square image](#h32-congruence-square-image), [H2.2 Deligne–Pappas integral Hilbert model](#h22-delignepappas-integral-hilbert-model).

### H3.4 Finite tame polarization group

**Definition.** For `N≥4`, define `Δ(N)=U⁺/S_N` with `S_N=U_N²` as in congruence units. The quotient uses the normal subgroup inside `U⁺`, with its natural projection. It is not `U⁺/((U⁺∩U_N)²)`, nor a quotient by units merely congruent 1 after squaring.

*Construction.* Form the quotient in the pinned normal-subgroup carrier. Keep the square-root congruence subgroup before taking its square image.

Its API:

- The quotient `U⁺/S_N`.
- The projection `U⁺→Δ(N)`.
- `η` and `θ` have the same class iff `ηθ⁻¹=ν²` for some `ν∈U_N`.
- For N|M the inclusion `S_M⊂S_N` induces `Δ(M)→Δ(N)`.
- For a group J, any homomorphism `U⁺→J` killing `S_N` factors uniquely through `Δ(N)`.

**Checks.**

- For `F=ℚ, N≥4, Δ(N)` is trivial.
- Every `ν∈U_N` maps `ν²` to 1 in `Δ(N)`.
- The denominator permits square roots that are not totally positive; replacing it by positive-root squares can change the quotient.

(Source: [BHW23](#references) Proposition 8.4, p.1766.)

*Needs:* [H3.2 Congruence square image](#h32-congruence-square-image); Mathlib `QuotientGroup.mk'`.

### H3.5 Finiteness of the tame quotient

**Theorem.** For every `M>0, Δ(M)` is finite. More precisely, `[U:U_M]<∞` because O/MO is finite, and finite generation of U plus the pinned square-class/unit theorem gives `[U⁺:U_M²]<∞`. For totally real F of degree g, every subgroup of U has square-class size at most `2^g`; this bound will also be used for the connected groups in H4.

*Proof route.* Use the finite residue-unit target to bound the congruence index. Apply the pinned Dirichlet structure theorem to `U_M` and its finite torsion subgroup; do not prove that theorem again. Combine subgroup indices with positivity of unit squares.

**Checks.**

- For `F=ℚ` the totally positive unit quotient is trivial at every positive M.
- The bound concerns square classes, not the groups themselves: for a subgroup P of U the quotient `P/P²` has order at most `2^g`, and it is trivial for `P=1` even when `F=ℚ(√2)`, where `U/U²` has order 4; by contrast `Δ(0)=U⁺/U_0²=U⁺` is infinite as soon as the unit rank is positive, so the theorem needs `M>0`.
- The quotient uses squares of `U_M`, including roots that are not totally positive; replacing them by squares of `U_M∩U⁺` can change its size.

(Source: [BHW23](#references) Proposition 8.4, p.1766.)

*Needs:* [H3.4 Finite tame polarization group](#h34-finite-tame-polarization-group); Tau Ceti `NumberField.units_sq_index_eq`, `NumberField.unitsMulEquivTorsionProdMultiplicative`.

### H3.6 Arithmetic Hilbert quotient

**Theorem.** With the exact `μ_N` convention, construct the finite quotient `X_G(c,μ_N)=X(c,μ_N)/Δ(N)` in algebraic spaces and the quotient stack `[X(c,μ_N)/Δ(N)]`. The stack atlas is a finite étale Δ(N)-torsor; its coarse quotient has the G canonical Hilbert variety as generic fibre through ShimuraVarieties §§8.1–8.5, 8.22. On the integral DP model the same stack and finite coarse quotient exist. Let `X^free` be the complement of the union of fixed loci of nonidentity elements of Δ(N). This invariant open has trivial geometric stabilizers on every fibre, and `X^free→X^free/Δ(N)` is a finite étale torsor. The whole coarse map is not asserted étale. A universal HBAV descends only with a verified descent datum.

*Proof route.* Factor the action using the scalar diagrams, form the quotient groupoid and use finite effective quotients. The standard atlas identity `X×_[X/Δ]X≅Δ×X` proves the stack torsor. The diagonal of X is separated, so the finitely many fixed loci are closed; outside their union the action is free. Apply the free finite-action theorem there. Identify generic coarse points and the canonical model by H1's comparison and datum functoriality. Equivariant Hecke correspondences descend as quotient stacks and as coarse correspondences; coarse torsor base-change arguments use only the free locus.

**Checks.**

- For `F=ℚ`, Δ(N) is trivial and the stack and coarse quotient coincide with X.
- The `F=ℚ(√3), N=7` CM point of §H3.3 has nontrivial order-two inertia in the quotient stack and is excluded from `X^free`.
- An integral torsor restriction uses trivial stabilizers on all its geometric fibres; generic freeness alone does not suffice.

(Source: [BHW23](#references) Proposition 8.4, p.1766, for the action and quotient; the torsor conclusion here is for the quotient stack and the coarse free locus, with nonfree points as in §H3.3. [Stacks, Lemma 66.14.2, tag 07S7](https://stacks.math.columbia.edu/tag/07S7), for free finite actions.)

*Needs:* [H3.3 Positive unit action on polarizations](#h33-positive-unit-action-on-polarizations), [H3.5 Finiteness of the tame quotient](#h35-finiteness-of-the-tame-quotient), [H1.10 Complex Hilbert moduli comparison](#h110-complex-hilbert-moduli-comparison); AlgebraicModuliForArithmeticGeometry §§5.1–5.4; SchemeAndStackFoundations §§1.19–1.23 (quotient stacks and coarse moduli); ShimuraVarieties §8.3.

### H3.7 Polarization ideal representative comparisons

**Comparison.** The disjoint union of Hilbert moduli over a list of narrow ideal-class representatives has explicit comparison isomorphisms for a new list: choose ordered ideal isomorphisms and transport `λ`, lattices and `β`. Their composites obey H1’s cocycle; changing the comparison by a totally positive unit acts on the G* description and disappears after the G polarization-class quotient. Different ideal classes remain different labels.

*Proof route.* Use the pinned narrow-class finiteness to form the finite list. Apply the ordered ideal isomorphism comparison on each class and verify pairings and marking. Track the unit ambiguity explicitly before and after the arithmetic quotient.

(Source: [BHW23](#references) §8.4.1, p.1776, the dependence on the polarization ideal before Lemma 8.22.)

*Needs:* [H1.9 Pairing and ideal change laws](#h19-pairing-and-ideal-change-laws), [H2.9 Polarization representatives at bad primes](#h29-polarization-representatives-at-bad-primes), [H3.6 Arithmetic Hilbert quotient](#h36-arithmetic-hilbert-quotient); Tau Ceti `NumberField.NarrowClassGroup.instFinite`.

### H3.8 Hecke isogenies between polarization components

**Theorem.** Let S be a scheme over `ℤ[1/N], (A, ι, λ, μ_N) a` c-polarized HBAV over S with its tame `μ_N`-marking `(§H1.6), a⊂O a` nonzero ideal, and `D⊂A[a] a` closed O-stable subgroup scheme that is finite étale over S, étale locally isomorphic to the constant O-module `⊕_i O/b_i`, and disjoint from the image of `μ_N`. Disjointness is automatic when a is prime to N, and étaleness is automatic for a finite locally free D when a is invertible on S. Put `b=∏_i b_i`, the Fitting ideal of D as an O-module; it is locally constant on S. Then:

- (i) **Quotient structure.** `B=A/D` carries a unique HBAV structure `(ι′, λ′, μ′_N)` for which `φ:A→B` is a morphism of HBAVs. Here `ι′` is the quotient action, `μ′_N=φ∘μ_N`, and `λ′` is the unique cb-polarization with `λ∘(φ_D⊗c)=φ^∨∘λ′` as maps `B⊗cb→A^∨`, where `φ_D:B⊗b→A` is the map whose composite with `φ` is the natural map `B⊗b→B`.
- (ii) **Cyclic step.** If D is étale locally isomorphic to O/b, then `λ′` is obtained as follows. Dualizing `A=A⊗b⁻¹⊗b→A⊗b⁻¹` and using `λ` identifies `A[b]^∨` with `A[b]⊗cb`. The Weil pairing `A[b]×(A[b]⊗cb)→𝔾_m⊗𝔡⁻¹` is alternating and O-linear, so the exact annihilator of D is the Cartier dual of `D′=A[b]/D`. Hence `(A/D)^∨≅(A^∨⊗b)/(D′)^∨≅(A/D)⊗cb`, and this isomorphism is `λ′`. A general D has a filtration by O-stable subgroups with cyclic graded pieces; composing the cyclic steps gives the `λ′` of (i), independently of the filtration by the uniqueness in (i).
- (iii) **Ordered target and its classes.** Let c′ be in the narrow class of cb and `ε:cb≅c′` an isomorphism carrying the positive cone of cb onto that of c′. Then `λ′_ε=λ′∘(1⊗ε⁻¹)` is a c′-polarization. The isomorphism class of `(B, ι′, λ′_ε, μ′_N)` depends only on the class of `ε` modulo `S_N=U_N² (§H3.2)`: if `ε` is replaced by `u²ε` with `u∈U_N`, multiplication by `u⁻¹` on B is an isomorphism between the two quadruples, and it fixes `μ′_N` because `u≡1 mod N`. The ordered ideal-isomorphism classes `[ε]` form a torsor under `Δ(N)=U⁺/S_N`; their associated HBAV isomorphism classes can have additional stabilizers.
- (iv) **Correspondence.** For cyclic D with annihilator a, the functor of triples `(A, D, [ε])` over the fine `μ_N`-model is represented by a disjoint union, indexed by the classes `[ε]`, of copies of the quotient by `(O/a)^×` of the open subscheme of the universal A[a] consisting of points that generate O/a. The projection `π₁` forgets D and `[ε]`; `π₂` sends the triple to `(B, λ′_ε, μ′_N)` on the c′-component. Both projections are finite over `ℤ[1/N]` away from the primes dividing a. Over a list `c₁,…,c_{h⁺}` of narrow class representatives the union of these correspondences runs from the `c_i`-component to the `c_j`-component with `[c_j]₊=[c_i a]₊`. A single c-component is preserved only when [a]₊ is trivial.
- (v) **Descent to the arithmetic quotient.** By the uniqueness in `(i), λ′` depends O-linearly on `λ`: replacing `λ` by `ηλ` for `η∈U⁺` replaces `λ′` by `ηλ′`. So the correspondence commutes with the U⁺-action of §H3.3, and on the arithmetic quotients of §H3.6 the choice of `[ε]` disappears: changing `ε` by `η∈U⁺` changes `λ′_ε` by `η⁻¹`. Changing the representatives `c_i` by ordered ideal isomorphisms transports the correspondence through the comparisons of §H3.7. Hence the correspondence on the arithmetic Hilbert quotient is independent of the choices of representatives and of `ε`.

Nothing is asserted at primes dividing a, where D need not be étale. The integral finite-flat subgroup levels of §H4.8 are a separate statement.

*Proof route.* Construct `ι′` and `μ′_N` directly. For a cyclic D build `λ′` from the two isogenies through `A⊗b⁻¹`, the identification of `A[b]^∨` with `A[b]⊗cb`, and Cartier duality of the annihilator (KL05 §1.9). Check that `λ′` is a polarization by pulling back along `φ`, and that it satisfies the diagram in (i). Uniqueness holds because homomorphism groups of abelian schemes are torsion-free, so two maps that agree after composing with the isogenies `φ^∨` and `φ_D⊗c` are equal. Compose cyclic steps for a general D, which is how BHW23 prove Lemma 8.22. Verify the u²-independence by the explicit isomorphism `u⁻¹`. For representability, write the triple functor as a disjoint union over the classes `[ε]` of quotients of the generator locus of the universal A[a]. Then check O-linearity in `λ` and transport along §H3.7. Finally descend the equivariant correspondence through the stack quotient and its coarse quotient of §H3.6; use a coarse torsor only on the free locus.

**Checks.**

- For trivial D, `b=O` and the ordered quotient is A itself; changing ε still gives the positive-unit orbit.
- If `[a]₊` is nontrivial, the Hecke correspondence changes the narrow polarization component, even on the free locus.
- The H3.3 CM point can identify distinct `[ε]` as HBAV classes; quotient descent of the correspondence does not make the coarse polarization map a torsor there.

(Source: [BHW23](#references) Lemma 8.22 and diagram (8.7), pp.1776–1777, for the general D and the characterization of `λ′`; [KL05](#references) §1.9, author version pp.7–9, for the cyclic construction, the classes `[ε]` modulo squares of `U_N` and representability, and §1.10, p.9, for the union over narrow class representatives and finiteness of the two projections.)

*Needs:* [H3.7 Polarization ideal representative comparisons](#h37-polarization-ideal-representative-comparisons), [H3.6 Arithmetic Hilbert quotient](#h36-arithmetic-hilbert-quotient), [H3.4 Finite tame polarization group](#h34-finite-tame-polarization-group), [H1.8 Linearized Hilbert Weil pairing](#h18-linearized-hilbert-weil-pairing); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A2`, `A3`; Tau Ceti `NumberField.NarrowClassGroup.instFinite`.

### Examples

For `F=ℚ` the totally positive units are trivial and every `Δ(M)` is trivial. For `F=ℚ(√3), ε=2+√3` generates U modulo {±1} and is totally positive, so `Δ(1)=⟨ε⟩/⟨ε²⟩` has order two. For `F=ℚ(√2)`, the fundamental unit 1+√2 has norm `−1`; its square generates `U⁺` and `Δ(1)` is trivial. A generator of `U⁺` need not generate U modulo torsion.

### Dependencies

This layer uses earlier layers H1, H2; AbelianSchemesAndArithmeticModuli (A2, A3); AlgebraicModuliForArithmeticGeometry (§§5.1–5.4); ShimuraVarieties (§§8.1–8.5, 8.22); the Tau Ceti roadmap SchemeAndStackFoundations (§§1.19–1.23); Tau Ceti `NumberField.NarrowClassGroup.instFinite`, `NumberField.sq_mem_totallyPositiveIntegerUnits`, `NumberField.totallyPositiveIntegerUnits`, `NumberField.unitsMulEquivTorsionProdMultiplicative`, `NumberField.units_sq_index_eq`; Mathlib `QuotientGroup.mk'`.

## Layer H4: Full levels, effective actions and connected limits

Construct the hybrid, scalar-multiplier and arithmetic full levels with their distinct comparison maps. Integral subgroup levels use group schemes. The connected unit limit is finite and stabilizes to its images; the unit limit of the whole space behaves differently.

### H4.1 Hybrid full Hilbert level

**Definition.** Over characteristic-zero S with a fixed c-polarization and `μ_N` marking, a hybrid full `pⁿ` level is an `O/pⁿ` O-linear isomorphism `α_n:(O/pⁿ O)²≅A∨[pⁿ], n≥1`. Denote its fine moduli by `X_Γ(pⁿ)`. It retains `λ` and allows an arbitrary O-unit Weil multiplier. This is a generic-fibre basis; no such constant étale basis is imposed on characteristic p torsion.

*Construction.* Specialize the M1 finite étale frame functor to `A∨[pⁿ]`. Keep the c-polarization and `μ_N` marking on each object. Use H1’s good characteristic-zero comparison for representability.

Its API:

- A full `O/pⁿ O` basis of `A∨[pⁿ]` on the geometric c-polarized moduli.
- `Forgetα_n` to the fine tame c-polarized moduli.
- For `r≤n` use `[p^{n−r}]` on torsion and reduction of the basis to obtain `α_r`.
- `λ⁻¹∘(α_n⊗c⁻¹)` identifies the corresponding basis of `A[pⁿ]` only after the `c⁻¹` twist.

**Checks.**

- For `F=ℚ, c=ℤ` obtain the usual full generic elliptic level on the dual curve.
- For nonprincipal c a basis of `A∨[pⁿ]` does not canonically give an untwisted basis of `A[pⁿ]`.
- For an ordinary elliptic curve in characteristic p, E[p] includes `μ_p` and is not a constant étale rank p² group.

(Source: [BHW23](#references) Definition 5.4(4), Remark 5.5 and §8.2, pp.1742,1768.)

*Needs:* [H1.3 Ordered c-polarization](#h13-ordered-c-polarization), [H1.6 Hilbert tame level functors](#h16-hilbert-tame-level-functors), [H1.8 Linearized Hilbert Weil pairing](#h18-linearized-hilbert-weil-pairing); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A3`; [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M1.7`.

### H4.2 Hilbert full-level pairing multiplier

**Construction.** For a compatible local generator `β:c⁻¹O_p≅d⁻¹(1)`, pull back `ẽ_{pⁿ}` using `λ⁻¹(α_n⊗c⁻¹)` and `α_n`. There is a unique `b_n∈(O/pⁿ O)×` such that this pairing is `b_n` times the β-determinant pairing. The construction is a map `e_{n, β}:X_Γ(pⁿ)→(O/pⁿ O)×`, compatible with torsion reduction. `β` is an auxiliary trivialization, with the exact change law of H1.

*Construction.* Use perfect alternating O-linear forms on a rank-two free residue module to obtain a unique unit ratio. Use `β` to express that ratio and H1’s law to compare choices. Check the ratio under every reduction map, rather than choosing `β` independently at each n.

Its API:

- The unique unit ratio of the pulled-back pairing to the `β` pairing.
- `e_{n, β}(α)=b` iff the two forms differ by multiplication by b.
- The multiplier reduces compatibly from `pⁿ` to `p^r`.
- Replacing `β` by `u β` replaces the multiplier by `u⁻¹b`.

**Checks.**

- A basis carrying the `β` form to the actual pairing has multiplier 1.
- `β′=u β` gives `b′=u⁻¹b`.
- For a nonscalar residue unit u the multiplier u is not a G* multiplier relative to the fixed `β`.

(Source: [BHW23](#references) Definition 5.6, equation (5.2), p.1743; equation (8.4), p.1769.)

*Needs:* [H4.1 Hybrid full Hilbert level](#h41-hybrid-full-hilbert-level), [H1.8 Linearized Hilbert Weil pairing](#h18-linearized-hilbert-weil-pairing), [H1.9 Pairing and ideal change laws](#h19-pairing-and-ideal-change-laws).

### H4.3 Scalar-similitude geometric full level

**Definition.** Let `S_n` be the image of `(ℤ/pⁿ ℤ)×` in `(O/pⁿ O)×`. Define `X_Γ*(pⁿ)=e_{n, β}^{−1}(S_n)` inside the hybrid moduli. Its bases are the G* full-level structures of BHW Definition 5.7, and its acting level group `is{γ∈GL₂(O/pⁿ O):det γ∈S_n}`. A choice of one root/multiplier component is further data and is not folded into this definition.

*Construction.* Take the inverse image of the scalar residue-unit subgroup under the actual multiplier map. Use the trace dictionary to check agreement with the rational-similitude definition. Keep the union of scalar multiplier components until a component is explicitly selected.

Its API:

- The scalar-multiplier subfunctor of hybrid full level.
- A basis is geometric full level iff its multiplier belongs to `S_n`.
- The natural inclusion `β₁` into the hybrid space.
- H1’s comparison identifies the subfunctors for two compatible `β` choices after the stated basis transport.

**Checks.**

- For `F=ℚ, S_n=(O/pⁿ O)×`, so geometric and hybrid full levels coincide.
- For g>1 with nonscalar residue units, `β₁` misses their multiplier fibres and is not surjective.
- Fixing one primitive root picks one scalar multiplier component; the entire G* definition does not fix that root.

(Source: [BHW23](#references) Definition 5.7, p.1743; Lemma 8.10, p.1770.)

*Needs:* [H4.2 Hilbert full-level pairing multiplier](#h42-hilbert-full-level-pairing-multiplier), [H0.6 Hodge and abelian type witnesses](#h06-hodge-and-abelian-type-witnesses).

### H4.4 Adjugate action on dual levels

**Theorem.** For `γ∈GL₂(O/pⁿ O)`, let `γ∨=adj(γ)=det γ·γ⁻¹`. The rule `γ·α=α∘γ∨` gives a left action on hybrid levels because `adj(γδ)=adj δ·adj γ`. It changes the pairing multiplier by `det γ`, since `det(adj γ)=det γ` in rank-two. Scaling `λ` by `η∈U⁺` changes that multiplier by `η⁻¹`. The actions commute; the G* action is obtained by the scalar determinant restriction.

*Proof route.* Reuse the pinned adjugate anti-multiplicativity and rank-two determinant formula. Compute the pulled-back alternating form under `α∘adj γ`. Apply H1’s λ-rescaling law to obtain `η⁻¹` and verify commuting actions.

**Checks.**

- The identity matrix fixes every frame.
- `uI₂` acts by u, since `adj(uI₂)=uI₂` in rank two. Precomposition by the inverse would act by `u⁻¹`, and precomposition by `det γ·γ` would act by `u³`.
- Precomposition by γ gives a right action. Over `ℤ/pⁿℤ` with `n≥1`, take `u=[[1,1],[0,1]]` and `v=[[1,0],[1,1]]`; then `uv=[[2,1],[1,1]]` and `vu=[[1,1],[1,2]]` differ, so this rule fails the left-action law on a faithful frame.

(Source: [BHW23](#references) Remark 5.8 and Lemma 8.9, pp.1744,1769–1770.)

*Needs:* [H4.1 Hybrid full Hilbert level](#h41-hybrid-full-hilbert-level), [H4.2 Hilbert full-level pairing multiplier](#h42-hilbert-full-level-pairing-multiplier), [H3.3 Positive unit action on polarizations](#h33-positive-unit-action-on-polarizations); Mathlib `Matrix.adjugate_mul_distrib`, `Matrix.det_adjugate`.

### H4.5 Unit squares versus scalar levels

**Theorem.** For `η∈U_N`, its polarization action by `η²` on the hybrid full-level space equals the level action of the scalar matrix `η⁻¹I₂`. Consequently `S_{pⁿ N}=U_{pⁿ N}²` acts trivially at full `pⁿ` level and is exactly the kernel supplied by scalar isomorphisms; this is not a claim about every geometric point stabilizer. This statement uses the dual-level action and the fixed tame `μ_N` convention; it is recalculated for another tame level.

*Proof route.* Insert `η` into the H3 HBAV isomorphism diagrams. Because `η∈U_N` the tame marking is unchanged; for a scalar rank-two matrix `adj(ηI)=ηI`. The scalar acts trivially on `α_n` exactly when `η≡1` modulo `pⁿ`, and p∤N combines the congruences.

**Checks.**

- For F=ℚ the positive-unit square relation is trivial.
- A scalar root in `U_N` but outside `U_{pⁿ}` changes the full frame even though its square is trivial at tame polarization level.
- The H3.3 CM example illustrates why scalar-kernel calculations do not determine all point stabilizers.

(Source: [BHW23](#references) Lemma 8.12, p.1771.)

*Needs:* [H4.4 Adjugate action on dual levels](#h44-adjugate-action-on-dual-levels), [H3.3 Positive unit action on polarizations](#h33-positive-unit-action-on-polarizations), [H3.2 Congruence square image](#h32-congruence-square-image).

### H4.6 Arithmetic full Hilbert level

**Definition.** Define `X_{G, Γ(pⁿ)}` as the polarization-class quotient of the hybrid fine moduli by `Δ(pⁿ N)=U⁺/U_{pⁿ N}²`. Its coarse moduli interpretation retains(A, `ι,[λ], μ_N, α_n`), with isomorphisms acting on the dual basis. Denote `β₂` the coarse quotient map and retain `[X_Γ(pⁿ)/Δ(pⁿ N)]` as its quotient stack. Its atlas is a Δ(pⁿ N)-torsor; the coarse map is a torsor only on the action-free locus. A local HBAV representative may be used for this interpretation; no universal HBAV on the whole arithmetic quotient is part of this definition.

*Construction.* Use the exact full-level kernel and the finite quotient supplied by §§5.1–5.4. Check the polarization-class coarse interpretation with its dual-level isomorphism convention. Compare `β₂` to the G canonical finite-level map by §§8.1–8.5, 8.22.

Its API:

- The quotient `X_Γ(pⁿ)/Δ(pⁿ N)`.
- Invariant maps from the hybrid space factor uniquely through `β₂`.
- The level reductions commute with the corresponding `Δ` quotient maps.
- Geometric points have the stated polarization-class and dual-basis interpretation.

**Checks.**

- For `F=ℚ` the positive-unit quotient is trivial and all three full levels agree.
- The composite `β₂β₁` need not be surjective and is not a torsor merely from the quotient description of `β₂`.
- The coarse interpretation supplies no automatic descended universal abelian scheme.

(Source: [BHW23](#references) Lemma 8.16(1), p.1772.)

*Needs:* [H4.1 Hybrid full Hilbert level](#h41-hybrid-full-hilbert-level), [H4.5 Unit squares versus scalar levels](#h45-unit-squares-versus-scalar-levels), [H3.4 Finite tame polarization group](#h34-finite-tame-polarization-group), [H3.5 Finiteness of the tame quotient](#h35-finiteness-of-the-tame-quotient); [AlgebraicModuliForArithmeticGeometry](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md) `§§5.1–5.4`.

### H4.7 Induction from scalar pairing components

**Comparison.** For fixed `β, X_Γ(pⁿ)≅[(O/pⁿ O)××X_Γ*(pⁿ)]/S_n`, where a residue unit u acts through diag(u,1) and `S_n` acts antidiagonally. Thus `β₁` is the scalar-multiplier inclusion and `β₂` is the unit polarization quotient; their distinct images and groups are visible. The assertion is on the generic fibre with compatible pairings.

*Proof route.* Translate a multiplier b to a scalar multiplier using diag(b,1). Compute the ambiguity as `S_n` using the H4 determinant action. Check the induced quotient isomorphism on finite étale frame functors and after base change.

(Source: [BHW23](#references) Corollary 8.11, p.1771.)

*Needs:* [H4.3 Scalar-similitude geometric full level](#h43-scalar-similitude-geometric-full-level), [H4.4 Adjugate action on dual levels](#h44-adjugate-action-on-dual-levels), [H4.6 Arithmetic full Hilbert level](#h46-arithmetic-full-hilbert-level).

### H4.8 Integral Iwahori and higher subgroup levels

**Definition.** An integral `Γ₀(pⁿ)` level is a finite locally free O-stable subgroup `C⊂A[pⁿ]` of `rank p^{ng}`, such that every c-indexed polarized Weil pairing vanishes on `C×C`. Require its generic fibre C[1/p] to be étale locally `O/pⁿ O` of rank one. The inclusion `C⊂A[pⁿ]` imposes pⁿ-annihilation; any stronger ideal-annihilator or flat-closure refinement is a separate ideal-annihilator and flat-closure comparison. For a naive integral functor retain precisely these conditions; any flat closure or refined local-model variant is separately stated. `Γ₁` is an integral generator condition only when its group-scheme formulation has been specified; a full constant basis is restricted to the generic fibre.

A flagged integral level consists of inclusions `0=C₀⊂C₁⊂⋯⊂C_n⊂A[pⁿ]`, with each `C_i⊂A[pⁱ]`, for `1≤i≤n`, a level satisfying all the preceding conditions at exponent i, in particular finite locally free of rank `p^{ig}` and isotropic for the level-i pairings. Integral forgetting is truncation of this flag; it is not defined on the unflagged naive functor by intersection with lower torsion.

*Construction.* Use the finite-flat subgroup and pairing carriers to impose these conditions at every step. Pull back the entire flag under base change and truncate for `1≤r≤n`; truncation preserves each stipulated rank and pairing condition and satisfies identity/composition laws. After inverting p the lower terms are uniquely `C_i=p^{n−i}C_n=C_n∩A[pⁱ]`, so the flagged and unflagged generic functors agree. For `F=ℚ`, consume ModularCurves Layers 3B–3D and 8 for finite-flat subgroups, Drinfeld generators and cyclicity; the naive Hilbert functor is not identified with that integral cyclic functor. No flatness or splitting-model identification is asserted for the flagged functor.

Its API:

- The finite locally free O-stable isotropic subgroup-scheme level.
- The integral flag with the required finite-flat ranks and isotropy at every exponent.
- Subgroup, rank, isotropy and flags pull back to any base.
- On the generic fibre it is the stated `O/pⁿ O` rank-one subgroup level.
- For `1≤r≤n`, truncate a flagged integral level to its first r terms, compatibly with arbitrary base change and composition. Only on the generic fibre is this induced by `C_n↦C_n∩A[pʳ]` on unflagged levels.

**Checks.**

- For an ordinary elliptic curve, the multiplicative `μ_{pⁿ}` subgroup is a valid `rank pⁿ` integral `Γ₀` level.
- The zero subgroup has the wrong rank for `n≥1`.
- Replacing `μ_p` by its geometric points loses its scheme rank and fails the test.
- In characteristic p, `C₂=E[p]⊂E[p²]` has rank p² and is isotropic for the p²-pairing, with vacuous generic condition. But `C₂∩E[p]=E[p]` has rank p² and `[p]C₂=0`; neither gives a rank-p lower level. A flag must supply such a `C₁` independently.
- On an ordinary elliptic curve, `C_i=μ_{pⁱ}` is a flag; forgetting from exponent two to one returns `μ_p` and commutes with base change.

(Source: [BHW23](#references) Definition 5.4(2–3), p.1742, for generic levels; [ModularCurves](../ModularCurves/README.md) Layers 3B–3D and 8, following Katz–Mazur §§1.4, 3.4, 6.4–6.5, for the elliptic finite-flat/Drinfeld comparison; integral flags as specified here.)

*Needs:* [H2.2 Deligne–Pappas integral Hilbert model](#h22-delignepappas-integral-hilbert-model), [H1.8 Linearized Hilbert Weil pairing](#h18-linearized-hilbert-weil-pairing); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A3`; [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.1`; [ModularCurves](../ModularCurves/README.md) `Layers 3B–3D, 8`.

### H4.9 Polarization quotient at subgroup level

**Comparison.** On the generic fibre the `Γ₀(pⁿ)` subgroup-level squares over the quotient stack `[X/Δ(N)]` are 2-Cartesian, since the forgetful map to X is equivariant. For coarse quotients assert the Cartesian square after restricting over `X^free/Δ(N)` of §H3.6. There the same Δ(N)-torsor acts before and after adjoining C. Any invariant rational Hasse neighborhood restricts this finite-level Cartesian diagram. No perfectoid limit theorem is proved or imported here.

*Proof route.* Use `ηC=C` for scalar units on O-stable subgroups in the H3 moduli isomorphism. Apply the quotient-stack pullback identity to the equivariant subgroup functor; use free descent for the coarse Cartesian square over the stated free locus. Restrict to the Hasse domain after verifying invariance of Ha under polarization changes.

**Checks.**

- For F=ℚ the stack square is the ordinary fine modular square.
- Above the H3.3 CM fixed point, coarse Cartesianity cannot be inferred from the quotient-stack identity.
- On any invariant Hasse open inside the free locus, base change retains the coarse torsor square.

(Source: [BHW23](#references) Lemma 8.5, p.1766.)

*Needs:* [H4.8 Integral Iwahori and higher subgroup levels](#h48-integral-iwahori-and-higher-subgroup-levels), [H3.6 Arithmetic Hilbert quotient](#h36-arithmetic-hilbert-quotient), [H2.8 Formal Hasse neighborhoods and lift independence](#h28-formal-hasse-neighborhoods-and-lift-independence).

### H4.10 Connected polarization and residue component groups

**Definition.** For `n≥1` put `A_n=U_{pⁿ}∩U⁺, B_n=U_{pⁿ N}`, and `Δ_n(N)=A_n/B_n²`. For `r≤n` inclusion induces `Δ_n→Δ_r`; these maps need be neither injective nor surjective. This group preserves a selected paired component and differs from the whole-space quotient `Δ(pⁿ N)=U⁺/B_n²`.

*Construction.* Use `B_n²⊂A_n` and form its normal-subgroup quotient. Use the nested congruence subgroups to define and compose transition homomorphisms. Keep the connected numerator `A_n` separate from the full positive-unit numerator.

Its API:

- `A_n/B_n²` with the indicated level transitions.
- Classes of `η, θ∈A_n` agree iff `ηθ⁻¹=ν²` for `ν∈B_n`.
- Reduction from n to r is induced by inclusion and satisfies identity/composition laws.

**Checks.**

- For `F=ℚ` all `Δ_n(N)` are trivial.
- For `F=ℚ(√2), p=3, N=4` the inclusion-induced `Δ₁(4)→Δ(4)` is not injective, as the counterexamples of [H4.19 Counterexamples to the printed unit stabilization proof](#h419-counterexamples-to-the-printed-unit-stabilization-proof) show.
- For `η∈U_{pⁿ N}`, the class of `η²` is trivial in `Δ_n(N)`.

(Source: [BHW23](#references) Definition 8.14 and Lemma 8.16, pp.1771–1773.)

*Needs:* [H3.2 Congruence square image](#h32-congruence-square-image), [H3.4 Finite tame polarization group](#h34-finite-tame-polarization-group); Mathlib `QuotientGroup.mk'`.

### H4.11 Residue polarization components

**Definition.** For `n≥1` define `𝒰_n=(O/pⁿ O)×/image (U⁺)`, using reduction of the pinned totally positive units. This is the fixed-c arithmetic multiplier-component group; over all polarization classes it occurs as the kernel in the narrow ray-class extension.

*Construction.* Form the two quotients on their explicit subgroup carriers. Use `B_n²⊂A_n` and the nested subgroup inclusions to define level transition maps. Keep the inclusion `A_n⊂U⁺` separate from any injectivity claim after quotienting.

Its API:

- The quotient of residue units by the positive-unit image.
- The residue-unit projection to `𝒰_n`.
- Two units have equal classes iff their ratio is the reduction of a totally positive global unit.
- Residue reduction induces compatible maps `𝒰_n→𝒰_r` for `r≤n`.

**Checks.**

- For `F=ℚ` the image is {1}, so `𝒰_n=(ℤ/pⁿ ℤ)×`.
- Reduction of every positive global unit has trivial class.
- The group for fixed c omits nontrivial narrow ideal classes and is not the whole arithmetic component set.

(Source: [BHW23](#references) Definition 8.14 and Lemma 8.16, pp.1771–1773.)

*Needs:* [H3.1 Tame congruence units](#h31-tame-congruence-units); Mathlib `QuotientGroup.mk'`.

### H4.12 Full and connected component comparisons

**Theorem.** With BHW’s fixed c and tame `μ_N` convention, after a splitting/cyclotomic base and the required component choice, `π₀(X_Γ*(pⁿ))=(ℤ/pⁿ ℤ)×, π₀(X_Γ(pⁿ))=(O/pⁿ O)×`, and `π₀(X_{G, Γ(pⁿ)})=𝒰_n` for that c-fibre. Over all c classes the arithmetic labels form the narrow ray-class extension by `Cl⁺(O)`. `β₂` lifts to a Δ(pⁿ N)-torsor over the whole-space quotient stack and a Δ_n(N)-torsor over a paired-component quotient stack. The corresponding coarse maps are torsors only where their respective actions have trivial geometric stabilizers. Base-field Galois actions on the labels are retained.

*Proof route.* Use strong approximation for the imported derived `Res SL₂` group and compute determinant double cosets at this exact tame level. Use the multiplier induction comparison to pass from scalar to O-unit labels. Compute the subgroup preserving the selected multiplier component and divide its scalar kernel, giving `A_n/B_n²`.

**Checks.**

- For F=ℚ the positive-unit groups are trivial.
- A chosen pairing component uses Δ_n(N), not the whole-space Δ(pⁿN).
- A nontrivial geometric stabilizer gives stack inertia rather than a coarse torsor fibre.

(Source: [BHW23](#references) Lemmas 8.15–8.16, pp.1771–1773.)

*Needs:* [H4.10 Connected polarization and residue component groups](#h410-connected-polarization-and-residue-component-groups), [H4.7 Induction from scalar pairing components](#h47-induction-from-scalar-pairing-components), [H3.7 Polarization ideal representative comparisons](#h37-polarization-ideal-representative-comparisons), [H4.6 Arithmetic full Hilbert level](#h46-arithmetic-full-hilbert-level), [H4.11 Residue polarization components](#h411-residue-polarization-components); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `§4.2`; [ShimuraVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md) `§8.3`.

### H4.13 Effective finite level groups

**Definition.** For `0≤m≤n, n≥1`, define `Γ₀(pᵐ, pⁿ)={γ∈GL₂(O/pⁿ O): γ₂₁∈pᵐ O/pⁿ O}`. Its `Γ₀*` subgroup imposes determinant in the scalar image of `(ℤ/pⁿ ℤ)×`. These act on generic full-level frames and forget to the stipulated subgroup level.

*Construction.* Use the lower-left congruence and the scalar determinant condition to define the matrix subgroups. Identify the image of `U_N` by its kernel `U_{pⁿ N}`. Form the two central quotients with the exact combined action relation.

Its API:

- The lower-left congruence subgroup of `GL₂(O/pⁿ O)`.
- Membership is exactly the lower-left ideal condition.
- The scalar-determinant subgroup `Γ₀*≤Γ₀`.

**Checks.**

- For `m=0` the lower-left condition is void and `Γ₀=GL₂(O/pⁿ O)`.
- For `m=n` the lower-left entry is 0 in `O/pⁿ O`.
- For `F=ℚ, N≥4, U_N={1}`; hence `Z_n` is trivial and `PΓ₀=Γ₀`.

(Source: [BHW23](#references) Definition 8.17 and §8.3.1, pp.1773–1775.)

*Needs:* [H4.4 Adjugate action on dual levels](#h44-adjugate-action-on-dual-levels), [H4.5 Unit squares versus scalar levels](#h45-unit-squares-versus-scalar-levels), [H3.2 Congruence square image](#h32-congruence-square-image); Mathlib `QuotientGroup.mk'`.

### H4.14 Diagonal level and polarization group

**Definition.** Define `E(pᵐ, pⁿ)=(Γ₀(pᵐ, pⁿ)×U⁺)/image (η↦(ηI₂, η²), η∈U_N)`. The subgroup is central. For the left adjugate frame action and positive polarization action this is the scalar relation killed in the joint action; point stabilizers need not be scalar.

Its API:

- The central quotient E by the square relation.
- The product-group projection to E.
- `(ηI₂, η²)` maps to 1 for `η∈U_N`; these generate exactly the kernel.
- The joint level/polarization action factors through E using H4’s unit-square calculation.

**Checks.**

- For `F=ℚ, N≥4, E=Γ₀`.
- Its second coordinate is `η²`, matching Rosati polarization scaling.
- The relation `(ηI₂, η)` generally changes the paired moduli and is not substituted.

(Source: [BHW23](#references) Definition 8.17 and §8.3.1, pp.1773–1775.)

*Needs:* [H4.13 Effective finite level groups](#h413-effective-finite-level-groups), [H4.5 Unit squares versus scalar levels](#h45-unit-squares-versus-scalar-levels), [H3.2 Congruence square image](#h32-congruence-square-image); Mathlib `QuotientGroup.mk'`.

### H4.15 Ineffective scalar level subgroup

**Definition.** Let `Z_n` be the image of `U_N` under scalar reduction `η↦ηI₂` in `Γ₀(pᵐ, pⁿ)`. It is central and its kernel is `U_{pⁿ N}`, because p and N are coprime. Thus `Z_n≅U_N/U_{pⁿ N}`; the tame congruence is not dropped.

Its API:

- The central image `Z_n` of `U_N` in `Γ₀`.
- `γ∈Z_n` iff `γ=ηI₂` for `η∈U_N`.
- `Z_n≅U_N/U_{pⁿ N}`.

**Checks.**

- For `F=ℚ, N≥4, Z_n={I₂}`.
- For `η∈U_N` and `u=[[1,1],[0,1]]`, both products `(ηI₂)u` and `u(ηI₂)` equal `[[η,η],[0,η]]` after reduction; replacing the scalar image by a noncentral diagonal subgroup fails this computation.
- For `F=ℚ, N=5, p=2` and `n=1, −1` fails the tame congruence but reduces to 1. Thus the reduction of `−I₂` belongs to `Z₁` via the representative 1; membership is existential in the tame-congruent representative.
- For `F=ℚ, N=5, p=3` and `n=1, U_N={1}` and `−I₂≠I₂`, so `−I₂` is not in `Z₁`. Quotienting by every residue scalar would erase a nontrivial element.

(Source: [BHW23](#references) Definition 8.17 and §8.3.1, pp.1773–1775.)

*Needs:* [H4.13 Effective finite level groups](#h413-effective-finite-level-groups), [H3.1 Tame congruence units](#h31-tame-congruence-units).

### H4.16 Effective projective level group

**Definition.** Define `PΓ₀(pᵐ, pⁿ)=Γ₀(pᵐ, pⁿ)/Z_n` using the actual ineffective scalar subgroup, not all residue scalar matrices. It acts effectively on the arithmetic full-level moduli over `Γ₀` subgroup level.

Its API:

- The quotient `PΓ₀=Γ₀/Z_n`.
- The normal-subgroup quotient projection.
- An action trivial on `Z_n` factors uniquely through `PΓ₀`.

**Checks.**

- For `F=ℚ, N≥4, PΓ₀=Γ₀`.
- The projection kills exactly `Z_n`.
- For `F=ℚ` and p odd the scalar `−I₂` survives; this quotient is not `PGL₂`.

(Source: [BHW23](#references) Definition 8.17 and §8.3.1, pp.1773–1775.)

*Needs:* [H4.13 Effective finite level groups](#h413-effective-finite-level-groups), [H4.15 Ineffective scalar level subgroup](#h415-ineffective-scalar-level-subgroup); Mathlib `QuotientGroup.mk'`.

### H4.17 Finite-level torsors and diagonal exact sequences

**Theorem.** In characteristic zero with the stated fine tame level, `X_Γ*→X_Γ₀*` is a Γ₀* torsor and `X_Γ→X_Γ₀*` a Γ₀ torsor. For the arithmetic maps use quotient stacks: the full-to-subgroup map is a PΓ₀ torsor and the diagonal hybrid-to-arithmetic-subgroup map an E torsor, with exact sequences `1→Γ₀→E→Δ(N)→1` and `1→Δ(pⁿ N)→E→PΓ₀→1`. On coarse spaces the same conclusions hold over opens where the relevant actions have trivial geometric stabilizers; for the diagonal map this means the E-action is free, not merely the frame action. No universal nonsplitting assertion is imposed on these extensions.

*Proof route.* Use finite étale frame moduli to prove the first two torsor diagrams. Calculate the two central quotient kernels directly from the H4 square relation. Obtain the arithmetic and diagonal torsor diagrams from the quotient-stack Cartesian squares and the exact group sequences. Pass to coarse torsor diagrams only on the respective free loci of §H3.6 and §H4.6.

**Checks.**

- For F=ℚ the positive-unit quotient vanishes and the fine frame torsors remain.
- The H3.3 CM stabilizer prevents deducing a coarse diagonal torsor solely from tame rigidity.
- An exact sequence of acting groups alone does not prove that their actions on coarse spaces are free.

(Source: [BHW23](#references) Proposition 8.18, diagram (8.6), Lemma 8.19, pp.1773–1775.)

*Needs:* [H4.13 Effective finite level groups](#h413-effective-finite-level-groups), [H4.12 Full and connected component comparisons](#h412-full-and-connected-component-comparisons), [H4.9 Polarization quotient at subgroup level](#h49-polarization-quotient-at-subgroup-level), [H4.16 Effective projective level group](#h416-effective-projective-level-group), [H4.14 Diagonal level and polarization group](#h414-diagonal-level-and-polarization-group).

### H4.18 Finite connected unit limit and stable images

**Theorem.** For every p including 2, the finite groups `Δ_n(N)` have the uniform bound `|Δ_n(N)|≤[U:U_N]·2^g`. Their inverse limit `Δ_∞(N)` is finite. Let `I_n` be the image of `Δ_∞→Δ_n`; the surjective transition maps `I_{n+1}→I_n` are isomorphisms for n≫0, so `Δ_∞≅I_n` eventually. The literal assertion `Δ_∞≅Δ_n` via projection for all large n is false at `p=2`. The whole-space inverse limit lim `Δ(pⁿ N)` is a separate profinite group and is not covered by this bound.

*Proof route.* Write `B_n=U_{pⁿ}∩U_N` and `A_n=U_{pⁿ}∩U⁺`. Bound `[A_n:B_n²]` by `[A_n:A_n∩B_n]·[B_n:B_n²]≤[U:U_N]·2^g` using the pinned unit structure. If an inverse limit had more than that bound many distinct elements, a common finite level would separate them, contradicting the bound; thus the limit is finite. The projections onto `I_n` have surjective transitions; their bounded nondecreasing cardinalities eventually stabilize, hence those transitions become isomorphisms. Do not replace `I_n` by `Δ_n` without an additional proof.

(Source: [BHW23](#references) Lemma 8.20, p.1775, corrected statement; the explicit countercalculations below.)

*Needs:* [H4.10 Connected polarization and residue component groups](#h410-connected-polarization-and-residue-component-groups), [H3.5 Finiteness of the tame quotient](#h35-finiteness-of-the-tame-quotient); Tau Ceti `NumberField.unitsMulEquivTorsionProdMultiplicative`.

### H4.19 Counterexamples to the printed unit stabilization proof

**Application**. For `F=ℚ(√2), ε=1+√2: (i) p=3, N=4, η=ε⁴=17+12√2` lies in `U_4` and `η≡−1` modulo 3, so `η²` defines a nonzero class in `Δ₁(4)` which is zero in `Δ(4)`; neither `root±η` lies in `U_12`. (ii) `p=2, N=5` and `n≥2, U_{2ⁿ}=⟨ε^{2ⁿ}⟩` and `U_{2ⁿ 5}=⟨ε^{3·2ⁿ}⟩`, hence `Δ_n(5)≅ℤ/6` with transition multiplication by 2. Its inverse limit is `ℤ/3`; the original maps never stabilize to isomorphisms.

*Proof route.* For (i), compute `η mod 4` and 3 and use that the only field square roots of `η² are±η`. For (ii), verify `O×={±ε^k}` by reducing a positive unit to the interval [`1,ε`) and using the Pell norm equation. Recurrence for `ε^{2ᵐ}=a_m+b_m√2` gives `v₂(b_m)=m`; negative signs fail mod 4. Compute the order of `ε mod 5` as 12. Combine the congruence orders and positive-unit condition, obtaining the cyclic quotients and multiplication-by 2 transitions. The 2-primary factor dies in the inverse limit and the 3-primary factor survives.

(Source: [BHW23](#references) Lemma 8.20 proof, p.1775; explicit countercalculation.)

*Needs:* [H4.10 Connected polarization and residue component groups](#h410-connected-polarization-and-residue-component-groups), [H3.4 Finite tame polarization group](#h34-finite-tame-polarization-group).

### Examples

The adjugate reverses products, `adj(γδ)=adj(δ)adj(γ)`, so `α↦α∘adj(γ)` is a left action; at `p=2` the stabilization counterexamples of §H4.19 show that the projections onto the whole of `Δ_n(N)` need not stabilize.

### Dependencies

This layer uses earlier layers H1, H0, H3, H2; AbelianSchemesAndArithmeticModuli (A3); AdelicAlgebraicGroups (Layer 4); AlgebraicModuliForArithmeticGeometry (§§5.1–5.4); FiniteFlatGroupsAndIntegralPadicHodgeTheory (R07.1); PELModuli (M1); ShimuraVarieties (§§8.1–8.5, 8.22); the Tau Ceti roadmap ModularCurves (Layers 3B–3D, 8); Tau Ceti `NumberField.unitsMulEquivTorsionProdMultiplicative`; Mathlib `Matrix.adjugate_mul_distrib`, `Matrix.det_adjugate`, `QuotientGroup.mk'`.

## Layer H5: Modular comparisons, Hodge factors and algebraic weights

Normalize the rational case against the modular-curve moduli conventions. Build the restricted cusp and open Hodge-line calculations needed here, and test characteristic-zero descent on a nonprincipal ramified example.

### H5.1 Rational modular-curve comparison

**Comparison.** For `F=ℚ` both imported Hilbert groups are `GL₂, d=ℤ`, and a c-polarization becomes the elliptic principal polarization after the positive generator of c is fixed. The μ_N-embedding level is directly Y_μ(N) of ModularCurves §5.1a and
ShimuraVarieties §8.14 at conventional K₁(N)={c≡0,d≡1}; match its family,
canonical Tate marking and dt/t with the standard frame (τ/N,1/N)ᵗ.
The point-model comparison to Y₁(N), at `K₁^{pt}(N)={a≡1,c≡0}`, is W_N⁻¹
of ModularCurves §5.1a, with its kernel-pairing condition, dual-isogeny unit
and Atkin–Lehner complex parameter.
Match full and Γ₀ levels through the specified period representation and projections. Then all three full-level spaces and their quotients agree with §§8.1–8.5, 8.22/§§3.1, 3.14, 8.1 modular curves, with compatible level and Hecke maps. A fixed-root full pairing component has its actual cyclotomic field.

*Proof route.* Use the imported rational group equalities and identify the c lattice by its chosen positive generator. Use the direct multiplicative comparison, and ModularCurves §5.1a's specified inverse
only for the separate point-model statement. In full level use ShimuraVarieties §P.4's
ρ(A)=det(A)A⁻ᵗ. Tame K₀(c,N) retains ⟨Q⟩; last-row K₁(c,N)
retains the multiplicative marking α with α(e_N(P,Q))=Q. The point Q
is retained by `K₁^{pt}`, which is a separate level. The source p-level action of
H4.4 is γ·α=α∘adj(γ) on A∨[pⁿ]; for F=(αe₁,αe₂)ᵗ it is canonical
right γᵗ. Thus H4.13’s upper-triangular source Γ₀(pᵐ,pⁿ) retains ⟨P⟩,
whereas canonical upper-triangular K₀ retains ⟨Q⟩. Its comparison uses
the genuine right J=[[0,1],[-1,0]] translation. At the Tate cusp
F=(q^(1/pⁿ),ζ_(pⁿ)), these are respectively ⟨q^(1/pⁿ)⟩ and μ_(pⁿ).
The direct tame Y_μ map preserves its multiplicative marking α.
Compare every p-level forgetful/isogeny map with §§8.1–8.5, 8.22 and §§3.1, 3.14, 8.1; retain the field of a selected root component.

(Source: [BHW23](#references) Definitions 5.2–5.7 and Remark 5.8, pp.1741–1744, specialized to `F=ℚ.`)

*Needs:* ModularCurves §5.1a; ShimuraVarieties §P.4;  [H0.2 Independent signs and common signs](#h02-independent-signs-and-common-signs), [H1.6 Hilbert tame level functors](#h16-hilbert-tame-level-functors), [H4.4 Adjugate action on dual levels](#h44-adjugate-action-on-dual-levels), [H4.6 Arithmetic full Hilbert level](#h46-arithmetic-full-hilbert-level), [H4.8 Integral Iwahori and higher subgroup levels](#h48-integral-iwahori-and-higher-subgroup-levels), [H4.13 Effective finite level groups](#h413-effective-finite-level-groups); [ModularCurvesPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ModularCurvesPartII/README.md) `§§3.1, 3.14, 8.1`; [ShimuraVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md) `§8.14`, `§8.15`, `§§8.9–8.13`, `§8.21`.

**Checks.** At the Tate frame (q^(1/pⁿ),ζ_(pⁿ)), canonical K₀ retains
μ_(pⁿ), while H4.13’s transposed source p-level retains ⟨q^(1/pⁿ)⟩.
The direct tame μ_N marking is unchanged by this source p-level comparison.

### H5.2 Real quadratic domains and minimal cusps

**Theorem.** For real quadratic F the Hilbert domains have complex dimension 2, with four independent-sign G components and two common-sign G* components. Let 𝔫 be a nonzero tame ideal coprime to the different, dividing neither 2 nor 3, and let c be coprime to 𝔫, as in Dimitrov’s `Γ₁(c,𝔫)` construction. Specialize ShimuraVarieties §8.18 (`CanonicalModel.minimal_defined_over_reflex`) to the actual canonical Hilbert open model at this `Γ₁(c,𝔫)` level, retaining the pure datum, specified complex comparison, neat-cover and finite-quotient hypotheses. Identify its boundary as the finite union of zero-dimensional cusp schemes. Over `ℚ`, the cusp indexed by its ideal data is `Spec(ℚ(ζ_e)^{H_C})`, with e the exponent of the cusp quotient b′/b and `H_C` its finite unit action. For a specified characteristic-zero field L, its base change is `Spec(L⊗_ℚ ℚ(ζ_e)^{H_C})`; retain this finite étale L-algebra, which need not be a field. In dimension two the boundary has codimension two. Toroidal boundary divisors and the divisor boundary of a product of compactified modular curves are distinct objects.

Retain Dimitrov's tame-ideal range: 𝔫 is coprime to the discriminant of F and divides neither 2 nor 3, c is prime to 𝔫, and the torsion-free moduli input of Dimitrov §3 is used. Other levels need a separate canonical finite-level comparison.

*Proof route.* Specialize H0 to two real embeddings and identify the actual canonical open at the stipulated level by H1.10 and H3.6. Import its minimal compactification from ShimuraVarieties §8.18. The specified complex Baily–Borel comparison identifies this compactification with the characteristic-zero model of Dimitrov Theorem 8.6. Apply part (iv) for the explicit cusp schemes.

**Checks.**

- Two real embeddings give complex dimension two and respectively four G-domain components and two G*-domain components.
- Each minimal cusp scheme is zero-dimensional; its codimension is two, whereas a toroidal boundary component is a divisor.
- A nontrivial `H_C` acts on `ℚ(ζ_e)`: retain its invariant field before base change. For `e=5` and `H_C={±1}`, that field is `ℚ(√5)`.
- For `e=3`, trivial `H_C` and `L=ℚ(ζ₃)`, the base-changed cusp algebra is `L×L`; replacing the tensor product by the compositum L loses a component.
- The compactification contains the same canonical open at the chosen level; an unrelated projective compactification supplies no cusp identification.

(Source: [Dim05](#references) §8, Theorem 8.6(iv), p.548; tame-ideal hypotheses in the introduction, p.525, and §3.)

*Needs:* [H0.2 Independent signs and common signs](#h02-independent-signs-and-common-signs), [H1.10 Complex Hilbert moduli comparison](#h110-complex-hilbert-moduli-comparison), [H3.6 Arithmetic Hilbert quotient](#h36-arithmetic-hilbert-quotient); [AlgebraicModuliForArithmeticGeometry](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md) `§§5.1–5.4`; [ShimuraVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md) `§§8.1–8.5, 8.18, 8.22`.

### H5.3 Hilbert Hodge splitting and descent

**Comparison.** In characteristic zero, `ω_A` is locally free of rank one over `O_F⊗𝒪`. Over a field L containing every embedding `F→L`, the orthogonal idempotents of `F⊗L` give `ω_A⊗L=⊕_τ ω_τ`, with each `ω_τ` an invertible sheaf. Galois permutations of the embeddings and their semilinear descent maps recover the unsplit `O_F⊗𝒪` bundle. Identify each factor on the open moduli variety with the Hodge line in the algebraic coefficient construction, by applying the polarized de Rham Hodge sequence to the universal family. Use the existing tensor, exterior power and determinant functors. At a ramified integral prime the embedding idempotents do not exist in general; use the unsplit module and its filtration. Extension over a compactification requires its own semiabelian and boundary hypotheses.

*Proof route.* Use rank-one freeness on the generic fibre and split the coefficient algebra `F⊗L`. Identify the embedding components with the Hodge lines of the universal family. Use the imported descent before splitting; contrast this with non-étale `O⊗k` at a ramified prime.

(Source: [Dia21](#references) §§3.1–3.2, pp.9–12, specialized to the characteristic-zero fibre; [BHW23](#references) §7.1, pp.1759–1760, Hodge and modified Hodge bundles.)

*Needs:* [H2.5 Rapoport locus](#h25-rapoport-locus), [H1.4 Hilbert PEL instance](#h14-hilbert-pel-instance); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A4`; Tau Ceti roadmap [AlgebraicVectorBundles, roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicVectorBundles/README.md).

### H5.4 Algebraic Hilbert weights and central units

**Theorem.** For a field L splitting F, take integers `(k_τ, w)` with `k_τ≡w mod 2` and `m_τ=(w−k_τ)/2`. Let `P_τ` be the rank-two de Rham factor and `N_τ=det(P_τ)`. Construct the line `⊗_τ(ω_τ^{⊗k_τ}⊗N_τ^{⊗m_τ})`, using dual powers for negative exponents. Under a scalar t its coefficient character is `∏_τ τ(t)^{k_τ+2m_τ}=Norm_{F/ℚ}(t)^w`. Prove descent through the effective central kernel exactly when this character is trivial on the scalar stabilizers of the selected level. Totally positive units have norm one; for odd w the remaining norm `−1` units must be absent or their sign action trivialized. Compare with the classical algebraic Hilbert weight convention on the open characteristic-zero variety. Nonalgebraic p-adic weights and integral ramified embedding splittings require other constructions.

*Proof route.* Fix Diamond's parity and determinant-exponent convention: `k_τ≡w (mod 2)` and `m_τ=(w−k_τ)/2`. Check the action of each central scalar on the descended coefficient line, not just on the domain. Use positivity and `Norm(η)=1` for positive units; check finite signs rather than declaring every central action trivial.

(Source: [Dia21](#references) §3.2, Definition 3.2.1 and the paritious-weight paragraph, p.12.)

*Needs:* [H5.3 Hilbert Hodge splitting and descent](#h53-hilbert-hodge-splitting-and-descent), [H3.6 Arithmetic Hilbert quotient](#h36-arithmetic-hilbert-quotient), [H4.15 Ineffective scalar level subgroup](#h415-ineffective-scalar-level-subgroup); Tau Ceti roadmap [AlgebraicVectorBundles, roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicVectorBundles/README.md).

### H5.5 Nonprincipal and ramified comparison example

**Application**. Take `F=ℚ(√10), O=ℤ[√10], c=(2,√10), N=7, p=5`. The ideal c has norm 2 and is not principal: a generator would have norm±2, impossible modulo 5. The prime p ramifies since `disc(F)=40`, while c and N are prime to p. Construct `L_c` and its dual c `L_c`, the DP model and its Rapoport/ordinary locus with this label. Over a splitting field `ω` has two lines; over the ramified residue base this splitting is not imposed.

*Proof route.* Compute O, disc(F), the quotient O/c and the norm-form congruence `a²−10b²=±2`. Apply H0’s trace-dual formula with the genuine nonprincipal ideal. Apply the arbitrary-prime H2 model with 5∤7 and verify that it does not assert global smoothness or integral embedding splitting.

(Source: [BHW23](#references) Notation 5.1(3), p.1740, and §5.1.2, p.1744; explicit norm and ramification calculations for `ℚ(√10)`; [DP94](#references) Theorem 2.2, p.64, for the integral model used in the example.)

*Needs:* [H0.5 Trace-dual lattice and its stabilizer](#h05-trace-dual-lattice-and-its-stabilizer), [H2.9 Polarization representatives at bad primes](#h29-polarization-representatives-at-bad-primes), [H2.6 Ordinary locus and its Rapoport inclusion](#h26-ordinary-locus-and-its-rapoport-inclusion), [H5.3 Hilbert Hodge splitting and descent](#h53-hilbert-hodge-splitting-and-descent).

### Examples

Take `F=ℚ(√10), O=ℤ[√10], c=(2,√10), N=7` and `p=5 (§H5.5): c` is not principal, since a generator would have norm ±2, which is impossible modulo 5; `p=5` ramifies because `disc(F)=40`. Over a splitting field `ω` has two lines; over the ramified residue base no splitting is imposed.

### Dependencies

ModularCurves §5.1a and ShimuraVarieties §P.4 supply the direct tame
Y_μ comparison and the ρ label dictionary of H5.1.

This layer uses earlier layers H0, H1, H4, H3, H2; AbelianSchemesAndArithmeticModuli (A4); AlgebraicModuliForArithmeticGeometry (§§5.1–5.4); ModularCurvesPartII (§§3.1, 3.14, 8.1); ShimuraVarieties (§§8.1–8.5, 8.9–8.15, 8.18, 8.21, 8.22); the Tau Ceti roadmaps AlgebraicVectorBundles.

## Layer H6: Paired torsion twists and local realizations

Construct the paired Isom torsors and descend the fine moduli space and its family. A selected component has a field of definition. Local nonemptiness is a theorem about the explicitly constructed abelian variety and its markings, under the stated CM and finite-flat hypotheses.

### H6.1 Simultaneous torsion Isom torsor

**Definition.** Let K be a characteristic-zero field and `ℓ₁≠ℓ₂` distinct odd primes, with paired torsion markings at levels `𝔫₁, 𝔫₂`. Each `𝔫_i` is either the full level `ℓ_iO` or, as in Taylor's construction (§H6.5), a prime ideal of O above `ℓ_i` that is unramified over `ℓ_i`. A retained extra tame marking is prime to `ℓ₁ℓ₂`. In the elliptic specialization the two full odd torsion levels themselves supply a fine marking, and a prime level unramified over an odd `ℓ_i` is rigidifying as well, since the kernel of `GL₂(O_{𝔫_i})→GL₂(O/𝔫_i)` has no nontrivial element of finite order. For `i=1,2` let `V_i` be a finite étale `G_K`-module locally free of rank 2 over `O/𝔫_i`, equipped with a perfect alternating pairing `∧²V_i≅(c d⁻¹/𝔫_ic d⁻¹)⊗μ_{ℓ_i}`. Define the symplectic O-linear Isom torsor from the standard torsion module with its matching pairing to `V_i`, and take their product. Its finite structural group is the product of the two symplectic automorphism groups; it need not be commutative.

*Construction.* Construct the finite étale sheaf of actual pairing-preserving O-module isomorphisms. Use the given determinant/pairing identity to ensure the torsor exists locally and identify its structural group. Keep the product cocycle and its pairing target, rather than only the abstract representation dimensions.

Its API:

- The product of the actual finite pairing-preserving Isom torsors.
- Sections are precisely the two O-linear symplectic identifications.
- The torsor pulls back with `V_i` and their actual pairing targets.
- A splitting-field frame gives the cocycle `σ↦frame⁻¹σ(frame)`, and changing the frame gives a cohomologous cocycle.
- Two sections of the simultaneous Isom torsor agree if both underlying `O/𝔫_i`-linear maps agree; pairing-preservation proofs add no extra data.

**Checks.**

- For the standard paired modules with fixed frames, the torsor has a rational section and the twist is untwisted.
- A two-dimensional representation whose determinant is not the required cyclotomic pairing character has no equivariant paired Isom section.
- Changing both splitting frames by group elements leaves the descended twist canonically isomorphic.

(Source: [Tay02](#references) §1, p.13, simultaneous torsion moduli.)

*Needs:* [H1.8 Linearized Hilbert Weil pairing](#h18-linearized-hilbert-weil-pairing), [H4.2 Hilbert full-level pairing multiplier](#h42-hilbert-full-level-pairing-multiplier); [AlgebraicModuliForArithmeticGeometry](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md) `§3.5`.

### H6.2 Twisted Hilbert torsion moduli

**Construction.** Twist the fine paired `level-(𝔫₁, 𝔫₂)` Hilbert moduli and its universal HBAV by the inverse action of the actual paired torsion Isom torsor. The descended K-space classifies `(A, ι, λ, μ_N, α₁, α₂)` when the Hilbert tame marking is retained, and `(A, ι, λ, α₁, α₂)` when the torsion levels themselves supply the fine marking. In both cases `α_i:V_i≅A∨[𝔫_i]` preserves the c d⁻¹-valued pairing. Over a splitting field it is isomorphic to the untwisted paired `level-(𝔫₁, 𝔫₂)` space. This construction uses effective finite noncommutative descent, not the commutative-Γ torsor twist `torsorTwistSpace` of AlgebraicModuliForArithmeticGeometry §4.5.

*Construction.* Construct the characteristic-zero fine `level-(𝔫₁, 𝔫₂)` torsion moduli using M1/M2 and its actual complex component from M3. For the retained Hilbert `μ_N` convention compare with H4; for Allen’s elliptic specialization use the two full odd torsion levels as the fine marking, without an independent `μ_N` datum. Form the contracted product with the inverse/right-versus-left action. Before descent, restrict an ample line from the projective normal minimal compactification of ShimuraVarieties §8.18 to the untwisted fine moduli. Verify the actual canonical open model, pure Hilbert datum and fixed level of H1.10 and H4, passing to a neat cover and taking its finite quotient for a nonneat fixed level. Tensor the conjugates of this line over the finite splitting field and give the explicit permutation cocycle. Apply finite étale descent with an ample line (§H2.2a) to descend the open scheme along the possibly noncommutative Isom torsor. Descend the polarized universal abelian family separately using AlgebraicModuliForArithmeticGeometry §3.5. Verify the moduli universal property by twisting the paired frames in both directions.

Its API:

- The descended simultaneous paired torsion moduli space.
- T-points correspond to the stipulated HBAV and paired `α_i` data.
- A splitting field and chosen paired frames identify the twist with the untwisted `level-(𝔫₁, 𝔫₂)` moduli.
- The fine universal HBAV descends through the verified cocycle and pulls back to the untwisted family.

**Checks.**

- The trivial framed torsor yields the original fine moduli and family.
- An unpaired abstract `GL₂` torsor can mix Weil-pairing components and is not as this twist.
- A cohomologous frame cocycle yields an isomorphism preserving the universal moduli interpretation.

(Source: [Tay02](#references) §1, p.13, moduli quintuple and smoothness.)

*Needs:* finite étale descent with an ample line (§H2.2a); ShimuraVarieties §8.18 (`CanonicalModel.minimal_defined_over_reflex`, with the actual canonical fixed-level open model and its pure Hilbert datum); [H6.1 Simultaneous torsion Isom torsor](#h61-simultaneous-torsion-isom-torsor), [H4.1 Hybrid full Hilbert level](#h41-hybrid-full-hilbert-level), [H4.3 Scalar-similitude geometric full level](#h43-scalar-similitude-geometric-full-level); [AlgebraicModuliForArithmeticGeometry](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md) `§3.5`; [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M1.9`, `M2.8`, `M3.6`; Mathlib `AlgebraicGeometry.Scheme`.

### H6.3 Selected component descent and irreducibility

**Theorem.** Choose a geometric paired-multiplier and narrow-class component of the twisted full-level variety. Its label has a finite Galois orbit, so the component descends to its finite field of definition `K_C`; it descends to K when that label is `G_K`-fixed. The descended component is smooth of dimension g and geometrically irreducible, and the fine universal HBAV restricts to it. Use the ample line and its conjugate-tensor cocycle constructed before descent in §H6.2. This proves that the component is a quasi-projective `K_C`-scheme. A point over a splitting field alone does not show that the component label is `G_K`-fixed.

*Proof route.* Use the exact multiplier/component labels and their Galois action to compute the stabilizer field. Use the complex quotient by the connected symmetric domain and DP’s normal connected-fibre result to obtain geometric irreducibility of the chosen component. Descend smoothness and the fine universal family; obtain quasi-projectivity through the actual ample-line supplier and norm/descent along `K_C`.

**Checks.**

- A `G_K`-fixed label descends to K; a label with a nontrivial orbit requires its stabilizer field `K_C`.
- The elliptic specialization is an open modular curve, and its ample-line descent does not require properness of the open curve.
- At nonneat fixed level, the finite quotient of the neat projective minimal model supplies the containing projective model; uniqueness of the open model alone gives no ample line.
- Over an algebraic closure the paired Isom torsor is trivial, so the selected twisted component is isomorphic to its untwisted component and remains geometrically irreducible even when the residual image is soluble.

(Source: [DP94](#references) §2.4, p.65, geometric irreducibility after Stein factorization; quasi-projectivity uses the canonical open immersion into the projective normal minimal compactification of ShimuraVarieties §8.18 (`CanonicalModel.minimal_defined_over_reflex`); [Tay02](#references) §1, p.13, fine simultaneous torsion moduli and connectedness.)

*Needs:* finite étale descent with an ample line (§H2.2a); ShimuraVarieties §8.18 (`CanonicalModel.minimal_defined_over_reflex`, with the actual canonical fixed-level open model and its pure Hilbert datum); [H6.2 Twisted Hilbert torsion moduli](#h62-twisted-hilbert-torsion-moduli), [H4.12 Full and connected component comparisons](#h412-full-and-connected-component-comparisons), [H1.10 Complex Hilbert moduli comparison](#h110-complex-hilbert-moduli-comparison); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A2`; [AlgebraicModuliForArithmeticGeometry](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md) `§3.5`.

### H6.4 Real torsion points with polarization signature

**Theorem.** At a real place of `K_C`, require the prescribed `V_i` to have the polarization-compatible odd involution: in a real split `O/ℓ_i` frame, complex conjugation has one+ and `one−` eigendirection and reverses the cyclotomic pairing. If the chosen component’s real signature is compatible, the real HBAV obtained from the ordered trace-polarized real analytic lattice gives paired torsion identifications and a real point on that component. The real local locus is a nonempty open around it. Even residual modules or a mismatched component are not covered.

*Proof route.* Use the ordered module and trace sign to construct the real polarized complex torus with its real involution. Apply A5 algebraicity and compute the torsion conjugation eigenspaces and alternating pairing. Match the prescribed paired frames and the selected component label; use smoothness for the real open.

**Checks.**

- For `F=ℚ` and odd ℓ, a real elliptic curve has one `+1` and one `−1` torsion eigendirection, with cyclotomic determinant `−1`.
- For odd ℓ, the involution `+I₂` has determinant `1` and cannot reverse a perfect alternating pairing with cyclotomic conjugation action `−1`.
- A geometric component whose label is moved by complex conjugation has no real point; the component label must satisfy the real compatibility hypothesis.

(Source: [Tay02](#references) Lemma 1.4, internal p.13, real HBAV construction.)

*Needs:* [H6.3 Selected component descent and irreducibility](#h63-selected-component-descent-and-irreducibility), [H0.4 Integral trace polarization family](#h04-integral-trace-polarization-family), [H1.1 Ordered polarization module](#h11-ordered-polarization-module); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A5`.

### H6.5 Finite local Hilbert torsion points

**Theorem.** Under the input contract (C1)–(C6) below, the twisted moduli space X of Taylor's construction has points over the completions of the base field at every place above the two auxiliary characteristics l and p. The points come from explicitly constructed HBAVs (O1)–(O4); no other local Galois module is claimed to be realizable. Notation: the base field is a totally real field K (Taylor's F). The field of real multiplication is the totally real field M of (C5), so the F, O and g of H0–H4 are M, `O_M` and `[M:ℚ]` here. Frobenius elements are arithmetic, `ε` is the mod-l cyclotomic character and `ε_p` the p-adic one.

*Input contract.*

- (C1) **Residual data.** l is an odd prime, `k/𝔽_l` is finite, and `ρ̄:G_K→GL₂(k)` is continuous with `det ρ̄=ε` globally, and supplied with a perfect `G_K`-equivariant alternating pairing `a_λ:∧²V_λ≅k(1)`. Thus `det ρ̄(c)=−1` for every complex conjugation c. At each place v|l there is a continuous character `χ_v:G_v→k^×` such that `ρ̄|_{G_v}` is an extension of `χ_v` by `εχ_v⁻¹`; the extension class may be zero. The local-point theorem assumes (C1)–(C6); no insolubility hypothesis is needed for these local constructions.
- (C2) **Weil numbers at l.** Let `ζ` be a primitive `(#k^×)-th` root of unity and `π_l=(1+√(1−4l))/2`. Then `π_l` is a root of `X²−X+l`, so it is an ordinary Weil l-number. Put `N₀=ℚ(ζ,√(1−4l))`. The prime l is unramified in `N₀` and its residue fields there are isomorphic to k; fix `λ₀|l` in `N₀` with `O_{N₀}/λ₀≅k`, and choose the square root `√(1−4l)` so that `π_l` is a unit at `λ₀`. Since `π_lπ_l^c=l` and `π_l+π_l^c=1`, exactly one of `π_l, π_l^c` lies in `λ₀`; with the other choice every `β_v` below would lie in `λ₀`, and no `b_v` could match the nonzero residue `χ_v(φ_v)`. For v|l choose a totally tamely ramified Galois extension `F̃_v/K_v` of minimal degree over which `χ_v` is unramified, and include this field and a Frobenius lift `φ_v∈G_{F̃_v}` in the input data. Require transport of the construction between choices after passage to a common extension. Put `f_v=[k(v):𝔽_l]` and `q_v=#k(v)`. Put `β_v=ζ^{b_v}π_l^{f_v}`, with `b_v` chosen so that `β_v≡χ_v(φ_v) mod λ₀`; then `β_vβ_v^c=q_v`. Let `χ̃_v:W_{K_v}→N₀^×` be the Teichmüller lift of `χ_v` when `χ_v²=1`. When `χ_v²≠1`, let `χ̃_v` be the character that sends `φ_v` to `β_v` and is the Teichmüller lift of `χ_v` on inertia.
- (C3) **The auxiliary prime.** `p≠l` is an odd prime satisfying four conditions. At every `w|p, ρ̄` is unramified and `ρ̄(Frob_w)` has distinct eigenvalues, which lie in k. p splits completely in the Hilbert class field of `N₀`. p splits completely in K, so that `K_w=ℚ_p`; the global determinant condition gives `det ρ̄(Frob_w)=p` in k. Finally p is prime to `β_v−β_v^c` for every v|l. Fix a prime `℘₀` of `N₀` above p. For each w|p choose `α′_w` in the ring of integers of `ℚ(π_l)`, of norm p and prime to `℘₀`. It exists because p splits completely in the Hilbert class field of `ℚ(π_l)`, which lies in that of `N₀`; the order `ℤ[π_l]` equals that ring of integers only when `1−4l` is squarefree. Then put `α_w=ζ^{a_w}α′_w` with `a_w` chosen so that `α_w` is congruent modulo `λ₀` to an eigenvalue of `ρ̄(Frob_w)`.
- (C4) **The CM character.** L/K is a totally imaginary quadratic extension not contained in `K(ζ_p)`, in which each v|l splits as `v₁v₁^c` and each w|p as `w₁w₁^c`. The character `ψ:G_L→(N̄_{0,℘₀})^×` is continuous, with `det Ind_{G_L}^{G_K}ψ=ε_p`. Its reduction `ψ̄` agrees with `χ̃_v` modulo `℘₀` on `W_{L_{v₁}}=W_{K_v}`. The restriction `ψ|_{G_{w₁}}` is unramified, and `ψ̄` sends `Frob_{w₁}` to `α_w mod ℘₀`. Taylor's Lemma 1.1 constructs such L and `ψ`. Write `ψ̄_{v₁}` and `ψ̄_{v₁^c}` for the restrictions of `ψ̄` to the two places above v, both viewed as characters of `G_v`; then `ψ̄_{v₁}ψ̄_{v₁^c}=ε̄_p` on `G_v`, and, when `χ_v²≠1`, the condition `p∤β_v−β_v^c` gives `ψ̄_{v₁}≠ψ̄_{v₁^c}` by evaluating on `φ_v`. When `χ_v²=1`, put `a=ψ̄_{v₁}`. Then `a²=1` and `ψ̄_{v₁^c}=ε̄_p a⁻¹`, so `ψ̄_{v₁}≠ψ̄_{v₁^c}` if and only if `q_v≢1 mod p`, since `ε̄_p` is unramified at v with arithmetic Frobenius value `q_v mod p`. Distinctness is not required for local points.
- (C5) **The coefficient CM field.** `N/N₀` is a Galois CM extension in which the primes above l split and the primes above p are unramified, and `℘|℘₀` is a prime of N such that `ψ̄` takes values in `O_N/℘`. Fix `λ|λ₀` in N and let M be the maximal totally real subfield of N, with `λ_M=λ∩O_M` and `℘_M=℘∩O_M`. Since `√(1−4l)∈N₀` is not real, `N=M(√(1−4l))`. The number `1−4l` is a square at every prime above l (it is `≡1 mod l`) and above p (p splits in `ℚ(√(1−4l))`), so `λ_M` and `℘_M` split in N, and `O_M/λ_M≅k`.
- (C6) **Ordered class condition.** The norm map from the class group of N to the narrow class group of M is surjective. This holds whenever N/M is ramified at some finite place, because the narrow Hilbert class field of M then meets N only in M. It is used in (O2) and (O3) to make the polarization module isomorphic to `O_M` as an ordered module. A weaker condition suffices: the narrow class of the polarization module produced there lies in the image of the norm.

An M-HBAV over a field is a triple (A, i, j). Here A is an abelian variety of dimension `[M:ℚ], i:O_M↪End(A)`, and j is an ordered isomorphism from the standard ordered module `O_M^+` onto the module P(A, i) of symmetric `O_M`-linear maps `A→A^∨`, ordered by its polarizations. These are the objects of §H1.3 with `c=O_M`. Let `V_λ` be the `O_M/λ_M`-vector space scheme of `ρ̄` and `V_℘` the `O_M/℘_M`-vector space scheme of `Ind_{G_L}^{G_K}ψ̄`, each with a fixed alternating isomorphism `a_λ, a_℘` to its Cartier dual. The moduli space X/K classifies `(A, i, j, m_λ, m_℘)`, where `m_λ:V_λ≅A[λ_M]` and `m_℘:V_℘≅A[℘_M]` carry `a_λ, a_℘` to the j(1)-Weil pairings. X is the prime-level case `𝔫₁=λ_M, 𝔫₂=℘_M` of §H6.2, with `A[𝔫_i]` and `A^∨[𝔫_i]` identified through j(1); both primes are unramified in M. It is fine because `λ_M` is unramified over the odd prime l, so the kernel of `GL₂(O_{M,λ_M})→GL₂(O_M/λ_M)` has no nontrivial element of finite order. It is smooth and geometrically connected.

*Conclusions.*

- (O1) **Multiplicative case: v|l with `χ_v²=1`.** There is an M-HBAV `(A_v, i_v, j_v)` over `K_v` with potentially multiplicative reduction, `A_v[λ_M]≅ρ̄|_{G_v}` and `A_v[℘_M]≅ψ̄_{v₁}⊕ψ̄_{v₁^c}`. A quadratic twist through `[−1]∈O_M^×` twists both torsion modules by `χ_v`, so one may take `χ_v=1`; the two characters `ψ̄_{v₁}` and `ψ̄_{v₁^c}` then become 1 and `ε̄_p`. The extension class of `ρ̄|_{G_v}` is a class `q̄∈H¹(G_v, k(ε))≅K_v^×⊗_ℤ𝔡_M⁻¹/λ_M𝔡_M⁻¹`. Choose `q₀∈K_v^×⊗℘_M𝔡_M⁻¹` reducing to q̄; this is possible because `℘_M` and `λ_M` are coprime. Then choose `q₁∈K_v^×⊗℘_Mλ_M𝔡_M⁻¹` so that the valuation of `q=q₀q₁` is totally positive in `𝔡_M⁻¹`. Let `A_v` be the Tate HBAV with `A_v(K̄_v)≅(K̄_v^×⊗𝔡_M⁻¹)/q^{O_M}` as `O_M[G_v]`-modules. Its `λ_M`-torsion is the extension of k by `k(ε)` with class q̄. Its `℘_M`-torsion splits as `(μ_p⊗𝔡_M⁻¹/℘_M𝔡_M⁻¹)⊕O_M/℘_M`, because q lies in the `℘_M`-divisible part.
- (O2) **Ordinary case: v|l with `χ_v²≠1`.** There is an M-HBAV over `K_v` with potentially good ordinary reduction (good over `F̃_v`) and the same two torsion identifications. It is built in four steps.
  - Honda–Tate gives a simple ordinary `A₀/k(v)` of dimension `[ℚ(β_v):ℚ]/2` with `End(A₀)≅O_{ℚ(β_v)}` and Frobenius `β_v`. Its Verschiebung is `β_v^c`, so `A₀[β_v^c](k̄)≅O_{ℚ(β_v)}/(β_v^c)`, and `A₀[l](k̄)≅O_{ℚ(β_v)}/(l, β_v^c)` is supported at the primes where `β_v` is a unit. Taylor writes `O_{ℚ(β_v)}/(β_v^c)` for the l-torsion; the two agree only when `f_v=1`, and only the support is used below.
  - The Serre tensor `A₁=A₀⊗_{O_{ℚ(β_v)}}O_N` (with `ℚ(β_v)⊂N₀⊂N`) has `i₁:O_N↪End(A₁)` and an ordinary Frobenius `β_v`. A polarization of `A₀` together with the pairing `(a, b)↦tr_{N/ℚ(β_v)}(ab^c)` gives a polarization `μ₁` whose Rosati involution is complex conjugation.
  - The symmetric `O_M`-linear maps `A₁→A₁^∨` form `a∩M` for a fractional ideal a of N, ordered by total positivity. Replacing `A₁` by `A₁/A₁[b]` for an ideal b of N replaces `a∩M` by `abb^c∩M`, so by (C6) one can arrange `P(A₁, i₁|O_M)≅O_M^+`, which gives an M-HBAV `(A₁, i₁|O_M, j₁)`.
  - Lift and descend. By Serre–Tate theory, lifts of `(A₁, i₁|O_M, j₁)` to `O_{F̃_v}` correspond to classes in `H¹_f(G_{F̃_v}, O_{M,l}(ε(χ̃′_v)⁻²))`. Here `χ̃′_v` is the unramified extension of `χ̃_v|_{W_{F̃_v}}`, valued in `O_{N,(β_v^c)}^×≅O_{M,l}^×`, and `H¹_f` is the whole of H¹ because `(χ̃′_v)²` has infinite order. Triples over `K_v` that restrict to such a lift correspond to pairs `(χ′, x): χ′:G_v→O_{M,l}^×` agrees with `χ̃_v` on `W_{F̃_v}`, and x is a `Gal(F̃_v/K_v)`-invariant class. The descent data come from the automorphisms `i₁(γ)` with `γγ^c=1`, which act on classes through `γ²`. Take `χ′=χ̃_v` and choose `x∈H¹(G_v, O_{M,l}(εχ̃_v⁻²))` whose λ-component reduces to the class of `ρ̄|_{G_v}`. Such an x exists because `H²(G_v, O_{M,λ}(εχ̃_v⁻²))=0`: it is dual to `H⁰(G_v, (M_λ/O_{M,λ})(χ̃_v²))`, which vanishes since `χ_v²≠1`.

  The `λ_M`-torsion is then `ρ̄|_{G_v}`. The `℘_M`-torsion is étale. It splits into the ℘-line and the `℘^c`-line: Frobenius acts on them by `β_v` and `β_v^c`, and inertia by the Teichmüller lift of `χ_v` and its inverse, through the descent datum `γ` with `γγ^c=1`. These are `ψ̄_{v₁}` and `ψ̄_{v₁^c}=ε̄_pψ̄_{v₁}⁻¹`.

- (O3) **The auxiliary characteristic: w|p.** There is an M-HBAV over `K_w=ℚ_p` with good ordinary reduction, `A_w[λ_M]≅ρ̄|_{G_w}` and `A_w[℘_M]≅ψ̄_{w₁}⊕ψ̄_{w₁^c}`. Taylor leaves this case to the reader. The route is (O2) with `α_w` in place of `β_v` and no descent step: Honda–Tate over `𝔽_p` with Frobenius `α_w`, the Serre tensor to `O_N`, the class adjustment by (C6), and the canonical Serre–Tate lift, the one with split extension class. The `λ_M`-torsion is unramified with Frobenius eigenvalues `α_w` and `α_w^c mod λ`. These are the two distinct eigenvalues of `ρ̄(Frob_w)`, since `α_wα_w^c=p=det ρ̄(Frob_w)` in k. The `℘_M`-torsion is the sum of the étale and multiplicative parts of the canonical lift. Because `α′_w` is prime to `℘₀`, the étale part has Frobenius `α_w mod` ℘ and is `ψ̄_{w₁}`; the multiplicative part is `ε̄_pψ̄_{w₁}⁻¹=ψ̄_{w₁^c}`.
- (O4) **Matching the fixed pairings.** Each HBAV of (O1)–(O3) gives a `K_x`-point of X once the torsion identifications carry `a_λ` and `a_℘` to the Weil pairings. A residual module with a chosen direct-sum decomposition into two character lines has diagonal automorphisms of every determinant, including when the characters coincide, so every alternating form on it is matched. This covers the `℘_M`-parts, `ρ̄|_{G_w}`, and `ρ̄|_{G_v}` when it is split. On a nonsplit `λ_M`-part at v|l every automorphism has square determinant. For distinct graded characters it is scalar; for a self-extension it has the form `aI+bN`, where `N²=0`, with determinant a². The condition `χ_v²=1` does not force distinct graded characters when `K_v` contains `μ_l`. There one rescales the chosen extension class by a unit u: q̄ in (O1), the λ-component of x in (O2). The module is unchanged up to an isomorphism of determinant u, the Weil pairing on its graded pieces is unchanged, and so the pulled-back form is multiplied by u. Taylor compresses this step into the remark that the alternating forms are equivalent. Together with the real points of §H6.4, this gives `X(K_x)≠∅` at every place x of K above l, p and `∞`.

Nothing is asserted at other places, for other residual modules, or for local modules outside the shapes in (C1).

*Proof route.* Follow the conclusions. (O1) uses Kummer theory and the Tate HBAV of Rapoport §2.9. (O2) uses Honda–Tate, the Serre tensor, the class-group adjustment, Serre–Tate lifting through `H¹_f`, and Galois descent from `F̃_v`. (O3) is the same without descent, and (O4) is the rescaling argument. The Honda–Tate input is stated here as the structured ordinary CM instance that is needed: a simple ordinary abelian variety over a finite field with prescribed CM Weil number and maximal-order endomorphisms, whose l-torsion is computed from its Frobenius. For the Tate HBAV, the algebraization of the rigid quotient by a lattice with totally positive valuation pairing, and its polarization module, are Rapoport §2.9.4–2.9.6. The general polarized rigid uniformization is in NeronModelsAndSemistableAbelianVarieties §3.14.

**Checks.**

- Over `K=ℚ`, `l=3`, `ρ̄=diag(εδ,1)` with δ the even quadratic character of ℚ(√13) has the stated local shape at 3 but fails the global pairing input `det ρ̄=ε`.
- Over ℚ₃(ζ₃), a nonsplit unipotent self-extension has nonscalar automorphisms `I+bN`, all of determinant one; arbitrary alternating pairings still require extension-class rescaling.
- For a ramified quadratic character over ℚ₅, both ℚ₅(√5) and ℚ₅(√10) are minimal-degree tame choices killing its ramification; neither is a distinguished smallest field.
- Take `l=7`, `k=𝔽₇`, `K=ℚ(α)` with `α³−3α+1=0`, `p=19`, and `ρ̄=diag(ε̄₇,1)`. The polynomial has discriminant 81, no root modulo 7 and roots 3, 7, 9 modulo 19; thus K is totally real, 7 is inert and 19 splits completely. At each `w|19` the residual eigenvalues are 5 and 1. Here `χ_v=1`, `q_v=343≡1 mod 19`, and `N₀=ℚ(√−3)` has class number one with 19 split. Choose `π₇=(1+3√−3)/2` unit at `λ₀` and `b_v=0`. Then `β_v=−10−9√−3` has distinct reductions 7 and 11 at the primes over 19, yet `ψ̄_{v₁}=ψ̄_{v₁^c}=1`. The quadratic branch therefore need not have distinct characters even under (C3); rescaling either chosen line still adjusts any alternating pairing.

(Source: [Tay02](#references) §1, pp.6–10, for the residual data, the Weil numbers and the auxiliary prime, Lemma 1.1 and the choice of `L, ψ, N` and M; Lemma 1.2 and proof, pp.10–12; Lemma 1.3, p.12; and the moduli space and its local points, p.13. [Rap78](#references) §§2.9.1–2.9.6, pp.273–274, for the Tate HBAV, its torsion and its polarization module.)

*Needs:* [H6.3 Selected component descent and irreducibility](#h63-selected-component-descent-and-irreducibility), [H6.1 Simultaneous torsion Isom torsor](#h61-simultaneous-torsion-isom-torsor), [H6.4 Real torsion points with polarization signature](#h64-real-torsion-points-with-polarization-signature), [H1.3 Ordered c-polarization](#h13-ordered-c-polarization); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A4`, `A2`, `A3`; [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.4.20–R07.4.24`, `R07.6.8`; [NeronModelsAndSemistableAbelianVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md) `§3.14`; [ArithmeticGaloisDuality](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticGaloisDuality/README.md) `D7.4`; [ClassFieldTheory](../ClassFieldTheory/README.md) `Layers 12, 13`; Tau Ceti `NumberField.NarrowClassGroup.instFinite`, and for (C3) `TauCeti.ClassFieldTheory.hilbertClassField`, `TauCeti.ClassFieldTheory.fieldRange_le_hilbertClassField_iff`, `TauCeti.ClassFieldTheory.ncard_primesOver_eq_finrank_iff_rayClassArtinMap_idealClass_eq_one` and `TauCeti.ClassFieldTheory.hilbertClassArtinEquiv_mk`, for (C6) `TauCeti.ClassFieldTheory.narrowHilbertClassField`, `TauCeti.ClassFieldTheory.narrowHilbertClassArtinEquiv` and `TauCeti.ClassFieldTheory.fieldRange_le_narrowHilbertClassField_iff`.

### H6.6 Allen elliptic twists and Weil restriction

**Construction.** Under Allen Assumption 7.2.6 (`ℓ₂` splitting in the coefficient fields; the two residual images containing `SL₂`; `ℓ₁,ℓ₂` unramified in F, outside each `S_i`, of good reduction for E, and `>2m_i+3`), put `K=FF₁⁺` and fix `r_i′` with determinant `ε_{ℓ₂}^{−1}`. Define `Y_i/K` to classify elliptic D with symplectic `α₁:E[ℓ₁]≅D[ℓ₁]` and `α₂:V_{r_i′}∨≅D[ℓ₂]`. This is the paired elliptic specialization of the simultaneous Isom-torsor twist; its selected geometric component is a smooth geometrically irreducible curve. The second residual module is dualized so its pairing has cyclotomic multiplier.

*Construction.* Specialize the paired simultaneous torsion twist to `F=ℚ`. Dualize `V_{r_i′}` so its determinant and alternating pairing have cyclotomic multiplier, and use the stipulated symplectic identifications. Use the fine full-level elliptic moduli at the two distinct odd auxiliary primes, and the selected fixed-pairing component. Over a splitting field this component is the connected modular curve, hence is smooth, geometrically irreducible and one-dimensional. No independent `μ_N` marking is stored in `Y_i`; the two full odd torsion identifications already eliminate elliptic automorphisms. Apply the finite noncommutative descent required, under the supplier contracts, for the twist and the component. Weil restriction is the separate [H6.7 Allen restriction of torsion moduli](#h67-allen-restriction-of-torsion-moduli), not part of this construction.

Its API:

- The symplectic elliptic moduli `Y_i`.
- Points are D with the two stipulated paired torsion isomorphisms.
- Over a splitting field it is the compatible Weil-multiplier component of the full elliptic level moduli.

**Checks.**

- The undualized second module has inverse cyclotomic determinant and generally fails the pairing condition.
- `Y_i` has dimension 1.
- When both paired modules are torsion of one elliptic curve, that curve with identity maps gives a point.

(Source: [ACC+23](#references) §7.2.5, published pp.1103–1106.)

*Needs:* [H6.2 Twisted Hilbert torsion moduli](#h62-twisted-hilbert-torsion-moduli), [H6.3 Selected component descent and irreducibility](#h63-selected-component-descent-and-irreducibility), [H5.1 Rational modular-curve comparison](#h51-rational-modular-curve-comparison); Mathlib `AlgebraicGeometry.Scheme`.

### H6.7 Allen restriction of torsion moduli

**Construction.** For `K=FF₁⁺, k=F⁺F₁⁺` in Allen §7.2.5, define `X_i=Res_{K/k}Y_i` using A6’s quasi-projective finite-separable restriction of scalars. It is smooth and geometrically irreducible of dimension `[K:k]=2`. The universal family on `Y_i` gives an abelian-family restriction comparison over `X_i`. At a real place, `X_i(ℝ)=Y_i(ℂ)`, so this CM case requires no real odd involution.

*Construction.* Specialize the actual paired torsion twist to `F=ℚ` and use `V_{r_i′}∨` so its determinant is `ε_{ℓ₂}`. Use A6 finite-separable Weil restriction of the quasi-projective scheme `Y_i`. Use the splitting-product comparison to compute smoothness, dimension and geometric irreducibility; do not repeat the generic Weil-restriction theorem.

Its API:

- `X_i=Res_{K/k}Y_i`.
- `X_i(L)=Y_i(K⊗_k L)`.
- Its geometric base change is the product of the conjugate `Y_i`.
- The finite-étale A6 restriction of the pulled-back elliptic family has relative dimension [K:k].

**Checks.**

- For the quadratic CM extension, `X_i` has dimension 2.
- For a real place of `k, K⊗_k ℝ≅ℂ` and `X_i(ℝ)=Y_i(ℂ)`.
- For `K=k` the restriction is `Y_i` itself.

(Source: [ACC+23](#references) §7.2.5, published pp.1103–1106.)

*Needs:* [H6.6 Allen elliptic twists and Weil restriction](#h66-allen-elliptic-twists-and-weil-restriction); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A6.30`, `A6.31`, `A6.32`; Mathlib `AlgebraicGeometry.Scheme`.

### H6.8 Allen finite local elliptic points

**Theorem.** Retain Allen’s auxiliary-prime and local finite-flat hypotheses. Above `L₀∪{ℓ₁}`, use E after a finite unramified extension whose Frobenius powers match the two paired residual modules. Above `ℓ₂`, when the residual dual is the prescribed supersingular finite-flat type or a peu-ramifié ordinary extension, construct a good-reduction D after a finite unramified extension and pair both torsion identifications. In the ordinary case lift the negative residual extension class using Lemma 7.2.2 and Serre–Tate. For supersingular D descended from `𝔽_{ℓ₂}`, Frobenius over k(w) uses its residue degree: its squared scalar is `(−ℓ₂)^{[k(w):𝔽_{ℓ₂}]}`, not universally `−ℓ₂`.

*Proof route.* At places away from `ℓ₂` choose a common finite unramified extension killing the finite Frobenius discrepancies while preserving the pairing determinant. In the supersingular case choose the compatible finite-flat local type and compute the Frobenius scalar with the actual residue degree; enlarge the unramified degree until the `prime-to-ℓ₂` torsion matches. In the ordinary case choose an ordinary reduction and kill its finite residual unramified characters; use the `H_f` lift surjectivity and the negative class to obtain the dual residual extension. Check the component/pairing and good reduction at every place; use the precise local finite-flat classification and Serre–Tate input rather than assuming every residual module is realized.

(Source: [ACC+23](#references) §7.2.5, published pp.1104–1105; Lemma 7.2.2, published pp.1098–1099; [ACC+23](#references) Lemma 7.1.8(1), pp.1091–1092, with `ℤ_l` coefficients and unramified base; the connected–étale refinement is on p.1105.)

*Needs:* [H6.6 Allen elliptic twists and Weil restriction](#h66-allen-elliptic-twists-and-weil-restriction), [H6.7 Allen restriction of torsion moduli](#h67-allen-restriction-of-torsion-moduli); [AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md) `A4`; [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.4.20–R07.4.24`, `R07.6.8`.

### H6.9 Geometric and local input export

**Application**. Supply for potential modularity the selected smooth geometrically irreducible quasi-projective `K_C`-scheme, its dimension, field of definition, fine universal family and all constructed nonempty real/finite local opens with their exact local extension and reduction conditions. In the Allen case export `X_i` over k and the corresponding Weil-restriction family, with dimension [K:k]. Moret–Bailly is a downstream theorem consuming these witnesses; it is not a prerequisite proving their existence.

*Proof route.* Assemble the verified component and local constructions into one typed export with all fields and opens. Check every local open refers to that component and base field, not a point on an unrelated split component. Pass the bundle of inputs to the potential-modularity owner; no edge returns from its modularity theorem.

(Source: [ACC+23](#references) §7.2.5, published pp.1103–1106.)

*Needs:* [H6.4 Real torsion points with polarization signature](#h64-real-torsion-points-with-polarization-signature), [H6.5 Finite local Hilbert torsion points](#h65-finite-local-hilbert-torsion-points), [H6.8 Allen finite local elliptic points](#h68-allen-finite-local-elliptic-points), [H6.7 Allen restriction of torsion moduli](#h67-allen-restriction-of-torsion-moduli).

### Examples

In Allen's restriction case `X_i=Res_{K/k}Y_i` is smooth and geometrically irreducible of dimension `[K:k]=2`, and `X_i(ℝ)=Y_i(ℂ)` at a real place, so no real odd involution is needed (§H6.7). The selected Hilbert component has dimension `[F:ℚ]` instead.

Condition (C6) of §H6.5 is not automatic. For `l=5` and `k=𝔽₅` one has `ζ=i` and `N₀=ℚ(i, √−19)`, whose real subfield is `ℚ(√19)`. The fundamental unit 170+39√19 of `ℚ(√19)` has norm +1 and is totally positive, so the narrow class number is 2 although the class number is 1. The genus field `ℚ(i, √−19)` is unramified over `ℚ(√19)` at every finite place, so it is the narrow Hilbert class field. If `N=N₀`, the norm from the class group of N misses the nontrivial narrow class, and the wide-class argument cannot make the polarization module ordered-principal.

### Dependencies

This layer uses earlier layers H0, H1, H2, H4, H5; AbelianSchemesAndArithmeticModuli (A2, A3, A4, A5, A6); AlgebraicModuliForArithmeticGeometry (§3.5); ArithmeticGaloisDuality (D7); FiniteFlatGroupsAndIntegralPadicHodgeTheory (R07.4.20–R07.4.24, R07.6); NeronModelsAndSemistableAbelianVarieties (§3.14); PELModuli (M1, M2, M3); ShimuraVarieties (§8.18); the Tau Ceti roadmap ClassFieldTheory (Layers 12, 13); Tau Ceti `NumberField.NarrowClassGroup.instFinite`, `TauCeti.ClassFieldTheory.hilbertClassField`, `TauCeti.ClassFieldTheory.hilbertClassArtinEquiv_mk`, `TauCeti.ClassFieldTheory.fieldRange_le_hilbertClassField_iff`, `TauCeti.ClassFieldTheory.ncard_primesOver_eq_finrank_iff_rayClassArtinMap_idealClass_eq_one`, `TauCeti.ClassFieldTheory.narrowHilbertClassField`, `TauCeti.ClassFieldTheory.narrowHilbertClassArtinEquiv`, `TauCeti.ClassFieldTheory.fieldRange_le_narrowHilbertClassField_iff`; Mathlib `AlgebraicGeometry.Scheme`.

## Layer R18.1: Quaternionic canonical curves and the PEL bridge

Use the existing quaternion-algebra, Shimura-datum and canonical-model theories. Identify the one-real-split datum and its reflex field, and construct the auxiliary CM bridge without mistaking it for a moduli interpretation of the original group.

### R18.1.1 One-real-split quaternionic datum

**Construction.** Given a quaternion F-algebra B split at the specified real embedding `τ` and ramified at all other real embeddings, form `G_B=Res_{F/ℚ}B×` on the existing quaternion and restriction-of-scalars carriers. Set `h_B(z)=([[x, y],[−y, x]]⁻¹,1,…,1)` for `z=x+iy` under `B_τ≅M₂(ℝ)`. Its full conjugacy class is `H^±`. Verify §P.1’s SV1–SV3; its real central weight need not be ℚ-rational when `[F:ℚ]>1`, which §P.1 treats as a separate predicate. A totally definite B yields a finite class set in R18.3 instead.

*Construction.* Use the existing quaternion conjugation/norm and restriction-of-scalars group, with the chosen real splitting. Compute the three adjoint Hodge types at `τ` and type (0,0) at compact real factors. At `τ` the induced involution is Cartan on `PGL₂`; at the other factors the identity is Cartan because they are compact. The rational adjoint group is ℚ-simple and h is nontrivial on it.

Its API:

- The §P.1 datum with one specified real split factor and the displayed h.
- Its conjugacy domain is `H^±` and its connected domain is H.
- Changing the real matrix splitting conjugates h and yields the same datum class.
- The adjoint real group is `PGL₂(ℝ)` times compact quaternionic projective groups.

**Checks.**

- For `B=M₂(ℚ)`, the complex domain is the modular `H^±` domain.
- A totally definite algebra with no chosen split real place does not produce this curve datum.
- For degree g>1 with exactly one real split factor the domain is still one-dimensional.

(Source: [YZ18](#references) §4.1, p.561, displayed h and uniformization.)

*Needs:* [ReductiveGroupsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroupsPartII/README.md) `RG2.0a`; [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs); Tau Ceti roadmap [QuadraticFormInvariants, layer 2 quaternion algebras and the four fold splitting criterion](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/QuadraticFormInvariants/README.md#layer-2-quaternion-algebras-and-the-four-fold-splitting-criterion); Mathlib `AlgebraicGeometry.Scheme`.

### R18.1.1a Central twist from the BZ datum

**Comparison.** Keep the Yuan–Zhang datum h of §R18.1.1. Write `h_BZ(z)=([[x,−y],[y,x]],1,…,1)` and define `δ:S→(Res_{F/ℚ} G_m)_ℝ` by `δ(z)=(|z|⁻²,1,…,1)`, so `h=h_BZδ`. The reduced-norm cocharacters of h and `h_BZ` at the distinguished embedding are `t⁻¹` and t, respectively. Apply BZ Proposition 8.4 over the common reflex field `E=τ(F)`: the identity on the complex double quotient induces a geometric isomorphism from the BZ tower to the h tower, equivariant for the same finite Hecke labels and levels, with descent twisted by the central reciprocity cocycle of δ. This is a comparison of canonical models with different descent data.

Locally at `ν|v`, fix a division uniformizer Π and put `π_v=Nrd(Π)` exactly. The inverse local reflex norm of δ sends `a∈F_v×` to the central idele `z_a`, equal to a at v and 1 elsewhere. At maximal division level units act trivially, so this twist is unramified. On the arithmetic formal quotient let `D_BZ=id_Ω×R_(Π⁻¹)×τ_c`, with `τ_c=Spf τ⁻¹`. Then the h descent is `D_h=R_(z_π_v)∘D_BZ=id_Ω×R_s×τ_c`, where `s=z_π_vΠ⁻¹`. Thus the comparison q satisfies `q∘D_h=(id×τ_c)∘q` to the canonical h completion. Here `ord_v Nrd(s)=+1`, and at maximal division level s has the class of Π. The exact element s, rather than a class representative, is used in descent diagrams.

At higher local level use Corollary 8.5's full central Galois cocycle on the geometric generic-fibre tower. Inertia corresponding under arithmetic reciprocity to a unit u contributes `R_(z_u)` in addition to the BZ action. Replacing the Frobenius uniformizer by `uπ_v` changes the central correction by `z_u`; retain this unit and the associated inertia change. No assertion that the twist is unramified survives when central units leave the level. Local RZ spaces, framings and height labels in §§R18.5.4–R18.5.12 retain their BZ conventions; the central twist is applied when comparing them to the canonical h curve. Coefficient sheaves and universal modules pulled through this comparison carry the same central cocycle on their fibres.

*Proof route.* Compute δ and its cocharacter on the restriction-of-scalars centre. Use BZ (8.11), its inverse reflex norm, and Corollary 8.5 to obtain the local cocycle. Combine its central translation with Theorem 6.7's BZ descent. BZ (7.1)–(7.2) identifies the induced action on a constant component set with the displayed translation; the inverse on the base adds no further inverse. Centrality gives level and Hecke compatibility without changing their labels. Extend the maximal-level comparison to stable models by uniqueness, then pass to completions.

**Checks.**

- For `F=ℚ`, B of discriminant 6, maximal levels at 2 and 3, principal level `1+7M₂(ℤ₇)` at 7 and maximal levels elsewhere, the norm component quotient is `(ℤ/7)×`. The 2-uniformizer idele has class `c₂=4`, while `c₂⁻¹=2`. Arithmetic Frobenius for h translates by 4; the BZ descent translates by 2. Multiplying by the central 2-idele contributes `c₂²=2`, giving `2·2=4` modulo 7. These classes have order three and remain distinguished after further tame shrinking.
- Since `π_v=Nrd(Π)`, `sΠ⁻¹=π_vΠ⁻²` is a division-order unit. Replacing s by Π is permitted at maximal division level; at a higher level that unit must be retained.
- For `F=ℚ` the centre has cocharacter `μ_δ(t)=t⁻¹`; its inverse local reflex norm contributes `π_v`, not `π_v⁻¹`. Adjoint homographies and the geometric tree are unchanged.

(Source: [YZ18](#references) §4.1, p.561; [BZ22](#references) (1.1), p.1, Theorem 6.7, pp.49–51, (7.1)–(7.2), p.52, Proposition 8.4 and Corollary 8.5 with (8.11), pp.55–56.)

*Needs:* [R18.1.1 One-real-split quaternionic datum](#r1811-one-real-split-quaternionic-datum); ShimuraVarieties §§4.1–4.2, 4.9, 8.6–8.7; ClassFieldTheory Layer 12; StableReduction Layer 5.

### R18.1.2 Quaternionic reflex field and dimension

**Theorem.** For the one-real-split quaternionic datum, the reflex field is `τ(F)⊂ℂ` and the Shimura variety has complex dimension 1. The cocharacter type is nontrivial only at `τ`, so its Galois stabilizer fixes that embedding. This differs from the Hilbert datum’s reflex field `ℚ` and from the auxiliary PEL bridge field F′, which generally only contains `τ(F)`.

*Proof route.* Compute the geometric cocharacter class factor by factor, using its unique active real embedding. Apply the imported reflex-stabilizer definition to identify `τ(F)`. Use the `H^±` domain identification for dimension 1.

(Source: [YZ18](#references) §4.1, p.561, canonical curves over F; compare Proposition 3.1, p.551.)

*Needs:* [R18.1.1 One-real-split quaternionic datum](#r1811-one-real-split-quaternionic-datum); [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs).

### R18.1.3 Canonical quaternionic curve and uniformization

**Construction.** For compact open `U⊂G_B(A_f)`, apply the general canonical-model theory at the datum’s reflex field `τ(F)`, obtaining `Sh_U(G_B, X_B)`. Its complex points are `G_B(ℚ)\ (H^±×G_B(A_f)/U)`. Level and datum maps are the §§8.1–8.5, 8.22 maps with their effective-kernel hypotheses. The curve is proper when B is division; the split rational case is the nonproper modular curve and obtains cusps from §§3.1, 3.14, 8.1. No general abelian moduli interpretation of this exact `G_B` is asserted.

*Construction.* Apply §§8.1–8.5, 8.22’s canonical-model output for this exact datum and field; §§8.1–8.5, 8.22 covers it although its central weight need not be ℚ-rational. Compare the complex double cosets with the displayed real splitting and reflex embedding. Use quaternionic anisotropy/properness in the division case and the imported modular case when `B=M₂(ℚ)`.

Its API:

- The canonical finite-level curve over `τ(F)`.
- Its complex analytic space is the displayed double-coset quotient.
- For `U′⊂U` the canonical level map commutes with Hecke maps and complex uniformization.
- For `F=ℚ, B=M₂(ℚ)`, matching levels identify it with §§3.1, 3.14, 8.1’s modular curve.

**Checks.**

- The split rational curve is noncompact before modular compactification.
- An indefinite quaternion algebra over `ℚ` ramified at two finite primes yields a compact curve.
- The totally definite datum is not passed to this one-dimensional constructor.

(Source: [YZ18](#references) §4.1, p.561, complex uniformization and compactness.)

*Needs:* [R18.1.1 One-real-split quaternionic datum](#r1811-one-real-split-quaternionic-datum), [R18.1.2 Quaternionic reflex field and dimension](#r1812-quaternionic-reflex-field-and-dimension); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `§3.4`; [ModularCurvesPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ModularCurvesPartII/README.md) `§§3.1, 3.14, 8.1`; [ShimuraVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md) `§8.5`, `§8.3`, `§§8.1–8.5, 8.22`; Mathlib `AlgebraicGeometry.Scheme`.

### R18.1.4 Quaternionic central kernel and small levels

**Theorem.** At finite complex level, quotient `Γ_g=B_+×∩g Ug⁻¹` by its rational scalar subgroup before measuring freeness on H. On the adelic inverse tower the ineffective central subgroup is the closure of `F×` in `B_f×`; it is not in general the discrete subgroup `F×`. For the compact division case and `U⊂(1+NÔ_B)×` with `N≥3`, the effective `Γ_g` acts freely and each compact connected component has `genus≥2`. No `genus≥2` conclusion is applied to the noncompact split rational curve.

*Proof route.* Separate the rational archimedean stabilizer from the adelic closure kernel of the entire tower. For a noncentral fixed-point `γ`, its generated field is CM and `γ/γ̄` is a root of unity congruent 1 modulo N; `N≥3` forces it to be 1, hence `γ` central. After removing those scalars, obtain a free H uniformization; compactness and hyperbolic area give `genus≥2`.

(Source: [YZ18](#references) §4.1, pp.561–562 and Proposition 4.1.)

*Needs:* [R18.1.3 Canonical quaternionic curve and uniformization](#r1813-canonical-quaternionic-curve-and-uniformization); [ReductiveGroupsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroupsPartII/README.md) `RG2.0`, `RG2.3`; [ShimuraVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md) `§8.3`.

### R18.1.5 Yuan–Zhang PEL bridge groups

**Definition.** Choose a quadratic CM extension E/F and nearby CM types `Φ₁, Φ₂` differing at `τ`. Define `G″=Res_{F/ℚ}(B××_{F×}E×)`, quotienting by `(a⁻¹, a)`. Its derived group is Res B¹; `ν(b, e)=(Nrd(b) eē, e/ē)` identifies its derived quotient with `Res F××Res E¹`. Define G′ by `ν₁` lying in diagonal `G_m`. Lift the datum with `h_E(z)=(1, z⁻¹,…, z⁻¹)`. The bridge is auxiliary; it does not redefine the quaternionic datum.

*Construction.* Use the imported central quotient and restriction-of-scalars constructions with the specified `(a⁻¹,a)` kernel. Compute `ν` and its kernel from the quaternion reduced norm and CM conjugation. Combine `h_B` and `h_E` and verify that `ν₁` is rational scalar on h′.

Its API:

- The central quotient G″ and scalar `ν₁` subgroup G′ on imported group carriers.
- `ν₁=Nrd(b) eē` and `ν₂=e/ē`.
- Both bridge groups have derived group Res B¹.
- The lifted h′ is induced by (`h_B`, `h_E`) with the displayed CM-type convention.

**Checks.**

- The pair `(a⁻¹, a)` has `ν₁=1` and `ν₂=1` for every `a∈F×`.
- An arbitrary `ν₁∈F×` is allowed in G″ but not in G′ unless it is rational scalar.
- At `τ` the `h_E` factor is 1; at all other CM factors it is `z⁻¹`.

(Source: [YZ18](#references) §3.1, pp.550–551, defining `G″, ν` and G′.)

*Needs:* [R18.1.1 One-real-split quaternionic datum](#r1811-one-real-split-quaternionic-datum); [ReductiveGroupsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroupsPartII/README.md) `RG2.0a`; [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs).

### R18.1.6 Weighted CM reflex field of the bridge

**Theorem.** The reflex field F′ of (G′, h′), and likewise(G″, h″), is the field fixing the weighted CM type `Φ₁+Φ₂=2(Φ₁∩Φ₂)+τ₁+τ₂`. It contains `τ(F)`, because a stabilizer fixes the unique weight-one pair and hence its restriction to F. Equality `F′=F` is not asserted. In Carayol’s special `E=F(√λ), λ∈ℚ<0`, with the displayed nearby types and `g=[F:ℚ]`, the minimal reflex field is `F′=ℚ` when `g=1`, and `F′=E` in the chosen embedding when `g>1`. In degree one `Φ₁∩Φ₂=∅` and both embeddings of E have weight one, so the whole absolute Galois group fixes the weighted type. Base change from `ℚ` to E remains available.

*Proof route.* Compute the cocharacter multiplicities on E through the two nearby types. Identify the Galois stabilizer of the weighted set and its unique weight-one restriction. For `g>1` in the special case, a weight-two embedding exists; preserving it forces the chosen embedding of `ℚ(√λ)` to be fixed. Together with the unique weight-one restriction to F, this gives stabilizer field E. For `g=1` the weight function is constant one and its stabilizer field is `ℚ`. Preserve the inclusion `τ(F)⊂F′` in the comparison maps.

**Checks.**

- For `F=ℚ` and `E=ℚ(i)`, the types `{τ₁}` and `{τ₂}` have empty intersection; their sum has weights `(1,1)`, invariant under exchange of the two embeddings, and minimal reflex field `ℚ`.
- For `F=ℚ(√5)` and `E=F(i)` with the special nearby types, the weights over the active real place are `(1,1)` and over the other real place `(2,0)`; the stabilizer fixes both `τ(F)` and i, giving `F′=E`.
- In degree one, a compact quaternionic curve of discriminant 6 still has bridge reflex field `ℚ`; quaternionic division does not remove the degree-one exception.

(Source: [YZ18](#references) Proposition 3.1, p.551; special case §3.2, p.552; §5.1, p.571.)

*Needs:* [R18.1.5 Yuan–Zhang PEL bridge groups](#r1815-yuanzhang-pel-bridge-groups), [R18.1.2 Quaternionic reflex field and dimension](#r1812-quaternionic-reflex-field-and-dimension); [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs).

### R18.1.7 Quaternionic PEL bridge instance

**Construction.** Let `B′=B⊗_FE, V′=B′` with its left B′ module structure. Choose invertible `γ′` with `γ̄′=−γ′` and with the required archimedean positivity. Set `ψ′(v, w)=Tr_{E/ℚ}Trd_{B′/E}(γ′v w̄)`, and `*=γ′⁻¹ℓ̄γ′`. Specialize M0/M1 to obtain the G′ PEL moduli over F′: abelian schemes up to isogeny, B′ action with the full determinant condition determined by `Φ₁+Φ₂`, polarization with this Rosati involution, and U′-orbit of rational adelic similitude frames. An arbitrary anti-fixed `γ′` need not be polarizing.

*Construction.* Compute alternation, nondegeneracy and the adjoint involution from `γ̄′=−γ′`. Check the positivity of `γ′` against h′ rather than inferring it from anti-fixity. Apply the imported rational PEL moduli construction and identify the weighted characteristic polynomial; characteristic-zero trace data here determines the semisimple multiplicities, but the full determinant condition remains the stored interface.

Its API:

- The M0/M1 specialization with `B′, ψ′,*` and h′.
- The exact reduced-trace formula for `ψ′`.
- `ψ′(ℓv, w)=ψ′(v,ℓ*w) with*=γ′⁻¹ℓ̄γ′`.
- The four data of YZ p.552 are the corresponding rational PEL moduli objects at sufficiently small U′.

**Checks.**

- `γ′=0` is excluded: it would make `ψ′` degenerate.
- Replacing a polarizing `γ′` by `−γ′` reverses the archimedean sign and cannot pass the same positivity test.
- The left B′ action has exactly the stated Rosati involution, including the `γ′` conjugation.

(Source: [YZ18](#references) §3.1, p.552, equations (3.1.1)–(3.1.2) and four moduli conditions.)

*Needs:* [R18.1.5 Yuan–Zhang PEL bridge groups](#r1815-yuanzhang-pel-bridge-groups), [R18.1.6 Weighted CM reflex field of the bridge](#r1816-weighted-cm-reflex-field-of-the-bridge); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M0.5`, `M0.18`, `M1.9`, `M3.4`; Mathlib `AlgebraicGeometry.Scheme`.

### R18.1.8 Quaternionic and PEL connected comparisons

**Comparison.** After base change to an algebraic closure containing F′ and choosing compatible identity components, the quaternionic tower component `X⁰` and the PEL component `X′⁰` have the YZ Proposition 4.2 isomorphism, intertwining the identified effective positive-norm stabilizers through `G_B→G″`. For ideals n supported at p and prime to `d_B`, and sufficiently small `U^p` depending on n, there is a matching `U′^p` and a finite-level connected comparison `X_{n, U^p}⁰≅X′_{n, U′^p}⁰`. Its field and descent maps must be specified: the printed Proposition 4.4 says “over K” without defining K in this passage; construct its local field and descent datum from Carayol’s connected moduli comparison. The ambient canonical models use `τ(F)⊂F′` from §R18.1.6; in degree one both are `ℚ`. Replacing this base by E is an additional base change; the selected connected components still require their own field of definition.

*Proof route.* Identify the connected adjoint domains and the effective positive-norm arithmetic actions, preserving all central quotients. Apply the finite-level subgroup comparison with n prime to `d_B` and choose `U^p` small enough for that n. Descend a finite-type comparison only after choosing its actual field of definition and checking the required local/unramified field used by R18.2; do not invent K from the notation.

**Checks.**

- For `F=ℚ` and `E=ℚ(i)`, both ambient canonical models have base `ℚ`; adjoining i is not required by the bridge reflex field.
- A selected geometric connected component need not descend to the reflex field; the comparison retains its field of definition even when `F′=ℚ`.
- In degree one at p, the minimal reflex completion is `ℚ_p`; a comparison made after extending to a chosen completion of E carries that additional base change explicitly.

(Source: [YZ18](#references) Propositions 4.2 and 4.4, p.563; [Car86](#references) notation following §0, p.155, §§4.5.1–4.5.5, pp.188–189.)

*Needs:* [R18.1.3 Canonical quaternionic curve and uniformization](#r1813-canonical-quaternionic-curve-and-uniformization), [R18.1.4 Quaternionic central kernel and small levels](#r1814-quaternionic-central-kernel-and-small-levels), [R18.1.7 Quaternionic PEL bridge instance](#r1817-quaternionic-pel-bridge-instance); [ShimuraVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md) `§8.3`.

### R18.1.9 Torus bridge for quaternionic towers

**Comparison.** Let `Ψ=Φ₁∩Φ₂` and Y/F′ be the zero-dimensional CM torus Shimura tower for `Res_{E/ℚ}G_m` with `h_Ψ(z)=(1, z⁻¹,…, z⁻¹)`. The product datum map induces `X×_FY→X″` over F′, and the tower comparison `(X×_FY)/Δ(A_{F,f}×)≅X″` uses the twisted diagonal `z↦(z, z⁻¹)`. At finite levels use the image U″ of `U×J` and the induced surjective map; an identical finite quotient description at all levels is not automatic. For `g=1`, `Ψ=∅`, the torus cocharacter is trivial and Y has reflex field `ℚ`, so this product comparison is over `ℚ`. The Tate-module tensor and integral extensions belong to R18.2.

*Proof route.* Apply the generic torus datum/canonical-model supplier to `Ψ` and form the product over the common reflex field. Compute the kernel of `B××E×→G″` as the twisted diagonal `F×` and compare the complex tower quotients including central closures. Check finite-level image groups separately; pass the specific map to R18.2 for the Tate/p-divisible tensor comparison.

**Checks.**

- In degree one `Ψ=∅` gives the trivial cocharacter, fixed by every Galois automorphism, so Y has reflex field `ℚ`.
- For `F=ℚ` and `E=ℚ(i)`, the product datum map is over `ℚ`; its base change to `ℚ(i)` does not change the minimal reflex field.
- A scalar pair `(z,z⁻¹)` maps to the identity in G″ also in degree one; the pair `(2,2)` instead has nonidentity image 4.

(Source: [YZ18](#references) §5.1, pp.571–572, product map and twisted diagonal quotient.)

*Needs:* [R18.1.5 Yuan–Zhang PEL bridge groups](#r1815-yuanzhang-pel-bridge-groups), [R18.1.6 Weighted CM reflex field of the bridge](#r1816-weighted-cm-reflex-field-of-the-bridge), [R18.1.3 Canonical quaternionic curve and uniformization](#r1813-canonical-quaternionic-curve-and-uniformization); [ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md#p1-pure-data-and-special-pairs); [ShimuraVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md) `§8.5`.

### Examples

For `F=ℚ` and B indefinite of discriminant 6 the canonical curve is compact, has no cusps, and is defined over `ℚ` through the unique real embedding. For a real quadratic F the reflex field is `τ(F)`, not `ℚ`.

### Dependencies

This layer uses AdelicAlgebraicGroups (Layer 3); ModularCurvesPartII (§§3.1, 3.14, 8.1); PELModuli (M0, M1, M3); ReductiveGroupsPartII (RG2.0, RG2.0a, RG2.3); ShimuraVarieties (§§P.1–P.3, 4.1–4.2, 4.9, 8.1–8.7, 8.22); the Tau Ceti roadmaps ClassFieldTheory (Layer 12), QuadraticFormInvariants (Layer 2), StableReduction (Layer 5); Mathlib `AlgebraicGeometry.Scheme`.

## Layer R18.5, part 1: Local Drinfeld geometry, very free quotients and auxiliary PEL factors

Construct the analytic half-plane, its tree and its formal moduli interpretation before using them for integral quaternionic curves; K is a finite extension of `ℚ_p` throughout. The chart-separation predicate needs only a given action on the tree, not the quotient theorem it helps prove. The paired height lattice and the auxiliary PEL local factors prepare the division-prime proof of uniformisation through basic PEL uniformisation.

### R18.5.1 Drinfeld upper half-plane

**Definition.** The Drinfeld half-plane `Ω_K` is the rigid analytic open `P¹_K\P¹(K)`, formed by removing the K-rational analytic points. `Ω_K(C)=P¹(C)\P¹(K)=C\K` in the affine chart with infinity removed. `PGL₂(K)` acts by homographies. This is not the algebraic complement of a Zariski-closed subscheme P¹(K). The affinoid exhaustion supplies its actual analytic open structure.

*Construction.* Construct the standard rational affinoids in P¹ using the imported analytic geometry. Glue their increasing open union and prove its C-point description. Use homographies to transport rational affinoids and descend the centre-trivial `GL₂` action.

Its API:

- Its C-points are P¹(C) minus P¹(K).
- `PGL₂(K)` acts through the usual fractional linear formula.
- The affine chart identifies the C-points with C minus K.
- Scalar extension identifies the `Ω_K` affinoid exhaustion with its C-exhaustion; it does not replace the removed set by P¹(C).

**Checks.**

- The point infinity is excluded.
- For `z∈K₂\K` in a quadratic extension, z lies in `Ω_K(C)`.
- Every central scalar in `GL₂(K)` acts trivially.
- Removing finitely many K-rational points is insufficient: all P¹(K) must be excluded.

(Source: [BC91](#references) Part I §§1–2, pp.49–53; [CDN20](#references) §1.2, pp.12–13.)

*Needs:* [AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md) `R2.3`; [ReductiveGroupsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroupsPartII/README.md) `RG2.2`.

### R18.5.2 Affinoid exhaustion and tree reduction

**Construction.** For `n≥0`, set `P_{n+1}=P¹(O_K/π^{n+1})` and let `U_n` be `P¹_C` minus the union of open balls of radius `|π|ⁿ` centered at lifts of `P_{n+1}` in the standard projective metric. The complement is independent of the lifts. These affinoids increase to `Ω_C`. The norm-class reduction `r:Ω_C→|T_K|` is PGL₂(K)-equivariant, and `U_n` is the inverse image of the closed tree ball of radius n about the standard vertex. Tree vertices are homothety classes of rank-two lattices; adjacent representatives satisfy `πL⊊L′⊊L`.

*Construction.* Import the `GL₂` Bruhat–Tits tree specialization, including the norm-class realization. Compute vertex/edge affinoids using the two adjacent lattice bases. Identify the finite-ball inverse images and prove increasing exhaustive union.

Its API:

- Each `U_n` descends from an affinoid over K.
- `U_n⊂U_{n+1}` and their union is `Ω_C`.
- `U_n=r⁻¹` of the radius-n tree ball.
- `r(gz)=g r(z)` for `g∈PGL₂(K)`.

**Checks.**

- For `q=2 a` vertex has 3 incident edges.
- The radius-one tree ball has q+2 vertices.
- Scaling a lattice changes neither its vertex nor the reduction class.
- For `K=ℚ₂` and `n=1`, `z=2` is removed by its class modulo 4; the three centers 0,1,∞ modulo 2 with strict radius 1/2 would incorrectly retain it.

(Source: [CDN20](#references) §§1.1–1.2, pp.11–13; the strict open balls require centers modulo `π^{n+1}` at radius `|π|ⁿ`, correcting the index in §1.2. The `X_n` and formal opens of §R18.5.3 keep their original indices.)

*Needs:* [R18.5.1 Drinfeld upper half-plane](#r1851-drinfeld-upper-half-plane); [ReductiveGroupsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroupsPartII/README.md) `RG2.2`.

### R18.5.3 Standard Drinfeld formal model

**Construction.** Start with `X₀=P¹_O_K` and form `X_n` by blowing up every smooth k-rational special-fibre point of `X_{n−1}`; take the π-adic completions. Remove the smooth k-rational points from `X_n` to form the formal open `Ũ_n`. Then `Ũ_n⊂Ũ_{n+1}`, its generic fibre is `U_n` over K, and `Ω̂=⋃Ũ_n` is a flat regular semistable formal model of `Ω_K`. Its components are `P¹_k` indexed by tree vertices and its nodes by tree edges, locally `xy=π`. The full `GL₂(K)` action factors through `PGL₂(K)`.

*Construction.* Use the existing admissible blow-up and generic-fibre-invariance API. Compute the exceptional and strict-transform components and edge charts. Glue formal opens, not an inverse limit of the projective blow-up models; extend the group action through lattice charts.

Its API:

- The generic fibre of `Ω̂` is `Ω_K`.
- At an edge the completed local equation is `xy=π`.
- Special-fibre components and nodes identify with tree vertices and edges.
- The `PGL₂(K)` action extends the analytic homography action.

**Checks.**

- The initial vertex component is `P¹_k` with its q+1 rational attaching points.
- For `q=2` each component meets three branches in the full model.
- For `e=2, xy=π′²` is a singular total-space local ring; regularity is not preserved.

(Source: [CDN20](#references) §1.2, pp.12–13; [BC91](#references) Part I §3, pp.53–55.)

*Needs:* [R18.5.2 Affinoid exhaustion and tree reduction](#r1852-affinoid-exhaustion-and-tree-reduction); [AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md) `R2.2`, `R2.5`; Tau Ceti roadmap [StableReduction, layer 1 nodes normalization and dual graphs](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-1-nodes-normalization-and-dual-graphs).

### R18.5.4 Special formal quaternionic moduli

**Definition.** Let D/K be the local division quaternion algebra, `O_D` its maximal order containing the unramified quadratic order `O₂`. A strict special formal `O_D`-module X over a π-nilpotent `O_Ǩ`-scheme has `O_K`-height 4 and Lie(X) locally free of rank one over `O₂⊗O_K O_S` (hence rank two over `O_S`), with strict `O_K` action. Fix a framing `Φ` over k̄. The functor `M_Dr(0)` classifies `(X, ρ)` where `ρ:X_S̄→Φ_S̄` is an `O_D`-linear quasi-isogeny of relative height zero, modulo compatible isomorphism. M̃ allows heights `2m, m∈ℤ`. BC uses the inverse framing arrow; invert it when comparing conventions.

Import generic formal Lie groups, p-divisible groups, dimension and absolute-height carriers from R07.1–R07.2. Construct here the strict `O_K`-action, meaning that `O_K` acts on Lie through the structure map, and the `O_K`-relative group height h characterized by `rank X[π]=q^h`. Prove `height_p(X)=[K:ℚ_p]h`. For an `O_K`-linear quasi-isogeny define relative height by `log_q` of degree after clearing a power of π; prove that absolute isogeny height is `[k:𝔽_p]` times this height. Add the special `O_D`-action and framed moduli data on these carriers.

*Construction.* Specialize the generic p-divisible/Cartier-module carrier with the `O_D` action and special Lie condition. Form the isomorphism-class functor with height-zero framing. Check base change, arrow reversal and the locally constant relative-height components.

Its API:

- Lie is rank one over `O₂⊗O_S`.
- Pull back X and its special-fibre framing along every nilpotent-base map.
- A framing quasi-isogeny `δ` acts by `δ∘ρ`.
- The arbitrary-height functor decomposes into the height-2m components.

**Checks.**

- The framing object with identity `ρ` lies in `M_Dr(0)`.
- When `[K:ℚ_p]=2` the absolute group p-height is 8.
- Multiplication by π has relative isogeny height four and absolute isogeny height `4[k:𝔽_p]`; for ramified K this differs from the group’s absolute height.
- An `O_D`-module whose `Lie O₂` action has ranks (2,0) is not special.

(Source: [BC91](#references) Part II §2, pp.73–77, with special modules at (2.1), p.73; (5.16), p.98; Definition 8.1, p.107; [BZ22](#references) §5, pp.38–39, (5.18)–(5.20).)

*Needs:* [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.1`, `R07.2`.

### R18.5.5 Drinfeld representability theorem

**Theorem.** The special formal `O_D`-module functor `M_Dr(0)` is represented by `Ω̂⊗O_K O_Ǩ`. The equivalence is functorial on π-nilpotent bases, not just a bijection on geometric points, and identifies the universal special formal module. The group of framing quasi-isogenies is `GL₂(K)`; on height zero the normalized action factors through `PGL₂(K)`.

Strict special modules, fixed frame and arrow convention as above.

*Proof route.* Use Dieudonné–Cartier theory to construct the rank-two lattice/sheaf data and its critical-index filtration. Compare with the lattice-chart functor representing `Ω̂`, using BC II §§5–8. Prove both natural transformations inverse on nilpotent bases and match the universal object/actions.

(Source: [BC91](#references) Part II Theorems 8.2,8.4, pp.107–109.)

*Needs:* [R18.5.4 Special formal quaternionic moduli](#r1854-special-formal-quaternionic-moduli), [R18.5.3 Standard Drinfeld formal model](#r1853-standard-drinfeld-formal-model); [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.2`.

### R18.5.6 Height action and Frobenius descent

**Comparison.** Normalize arbitrary-height `M̃_Dr≅M_Dr(0)×ℤ` by a division uniformizer `Π` and its Hecke shift `h(Π)`. Under BZ §5.9, `δ∈GL₂(K)` acts by `(ω, m)↦(pr(δ) ω, m+ord_K det δ)`, where `pr(δ)=h(Π)^{−ord det δ}δ` on height zero. The product identification is independent of `Π`. For the BZ datum, arithmetic descent uses `τ_c=Spf τ⁻¹` and the separate right `Π⁻¹` Hecke translation in Theorem 6.7. Apply §R18.1.1a before passing to the canonical datum of this roadmap: its central correction replaces this translation by right s. Neither translation is the normalized `PGL₂` action.

*Proof route.* Identify each height component with height zero using `h(Π)`. Compute the valuation shift and central scalar correction. Compare the BZ Frobenius diagram with BZ 6.7 and (7.1)–(7.2), then apply the central reciprocity cocycle of §R18.1.1a.

**Checks.**

- An element of `SL₂(K)` has zero height shift; its homography can still be nontrivial.
- The central matrix `π·id` has determinant valuation two and trivial homography, so ignoring its height action loses two components.
- The arithmetic order-three component test of §R18.1.1a uses right s for h; the raw BZ `Π⁻¹` translation gives the inverse cycle.

(Source: [BZ22](#references) Proposition 5.9, p.39; Theorem 6.7, p.49.)

*Needs:* central twist from the BZ datum (§R18.1.1a); [R18.5.5 Drinfeld representability theorem](#r1855-drinfeld-representability-theorem).

### R18.5.7a Arithmetic stabilizers and finite components

**Theorem.** Let F be totally real, B/F division split at exactly τ and division at v, and B̌ the totally definite invariant exchange split at v. At `U_v=O_{B,v}×` and fixed compact open tame level `U^v`, compute the finite component representatives and the valuation-zero groups `Γ_g={b∈B̌×∩gU^vg⁻¹ : ord_v Nrd(b)=0}`. Their effective images in `PGL₂(F_v)` are discrete and cocompact. Nested tame levels give subgroups of finite index and compatible component maps. This target constructs the groups and their finiteness properties, independently of their formal quotients.

*Proof route.* Apply adelic class-number finiteness and approximation to B̌, retain the norm-valuation component, and remove the rational scalar kernel before using the tree action. Use discreteness and compactness modulo the centre to obtain discrete cocompact projective stabilizers.

**Checks.**

- Rational central units act trivially on the tree and are removed from each effective `Γ_g`.
- Valuation-zero elements preserve the parity of vertices; their displacements are even.
- Shrinking a tame level gives finite-index subgroups, while cocompactness does not itself exclude torsion.

(Source: [BZ22](#references) §6, proof of Proposition 6.6, pp.47–48; [BC91](#references) Part III §§5.1–5.3.2, pp.139–143.)

*Needs:* [R18.5.6 Height action and Frobenius descent](#r1856-height-action-and-frobenius-descent); AdelicAlgebraicGroups §§3.4, 4.2–4.3; ReductiveGroupsPartII RG2.2.

### R18.5.8 Auxiliary PEL height lattice

**Definition.** The height labels of the distinguished auxiliary PEL local factor form `Λ = {(a,b)` in `ℤ` squared : 2 ∣ a+b}, with componentwise addition. Quaternionic height m embeds as (m,m). The difference character `(a,b) ↦ (a−b)/2`; its kernel in `Λ` is the diagonal and it identifies `Λ` modulo the diagonal with `ℤ`. Both coordinates are half the corresponding relative quasi-isogeny heights, in the conventions of BZ (5.13) and (5.23).

Use the polarized paired `q₀` and `conjugate-q₀` factors of BZ, with the BZ framing arrow Ȳ to X̄. These two integer labels are not absolute p-heights.

*Construction.* Use the polarization relation to impose parity of the two half-heights. Apply the height translations in BZ (5.15) to identify the components with the height-zero component times `Λ`. Check the diagonal embedding in (6.39). For the quotient description, use `a−b` even; `(r,−r) ↦ r` and zero difference forces `a=b`.

Its API:

- A pair (a,b) is in `Λ` exactly when 2 ∣ a+b.
- `Λ` is closed under componentwise addition, contains zero and is closed under negation, agreeing with the existing additive-subgroup vocabulary.
- For every m in `ℤ, (m,m)` is in `Λ`; the map is injective and additive.
- On `Λ` the integer `(a−b)/2` is additive, surjective and has kernel the diagonal.

**Checks.**

- (1,0) is not a permitted label; using all of `ℤ²` fails.
- `(1,−1)` is permitted and has difference character 1; using only the diagonal fails.
- `(−1,−1)` is permitted and has difference zero; using nonnegative heights fails.
- Adding (1,1) preserves `Λ` and the difference character; changing only one coordinate by 1 does not preserve `Λ`.

(Source: [BZ22](#references) §5, (5.10) and (5.12), pp.36–37; (5.13), (5.15), (5.23), Proposition 5.11, pp.37–40; §6, (6.39), p.48 ((5.10) labels the open and closed pieces RZ(a,b) by half the relative heights of the two quasi-isogeny components, (5.12) shows a+b is even, (5.23) writes RZ as RZ(0,0) times `Λ`, and (6.39) maps the quaternionic heights diagonally into `Λ`; the difference-character quotient is an elementary consequence))

*Needs:* [R18.5.6 Height action and Frobenius descent](#r1856-height-action-and-frobenius-descent); Mathlib `AddSubgroup`.

### R18.5.9 Very free action on Drinfeld charts

**Definition.** For the effective projective arithmetic group `Γ` acting on the imported Bruhat–Tits tree T, call the action very free when every gamma different from 1 and every vertex x satisfy `d_T(x,γx)>2`, where `d_T` counts edges. The light predicate also makes sense for an actual group action on a set equipped with a specified ℕ-valued distance. In the geometric use this distance must be the tree distance. This is a sufficient chart-separation condition, stronger than an action free on vertices.

`Γ` is the image in `PGL₂(K)`, after removing the scalar kernel, of the determinant-valuation-zero arithmetic stabilizer. In the geometric theorem `Γ` is discrete and cocompact.

*Construction.* Import the tree, its action and edge-count distance from ReductiveGroupsPartII:RG2.2. Apply BC Part III 5.3.1 to the effective arithmetic group and retain the strict bound greater than 2. Small tame level produces this condition for the arithmetic groups of [R18.5.7 Arithmetic Drinfeld quotient](#r1857-arithmetic-drinfeld-quotient); that is the separate theorem [R18.5.10 Very free arithmetic stabilizers at small tame level](#r18510-very-free-arithmetic-stabilizers-at-small-tame-level), not part of this definition or of the quotient theorem.

Its API:

- For an actual group action, the condition is the universal strict displacement bound greater than 2.
- If `d(x,x)=0`, the condition excludes every nonidentity vertex stabilizer.
- Restriction to a subgroup preserves the condition with the induced action and the same distance.
- Conjugating `Γ` by a tree isometry preserves the condition; the distance is transported by that isometry.

**Checks.**

- The trivial group satisfies the predicate for every vertex set; requiring the bound for the identity would fail.
- On the integer line with edge distance `|x−y|, n` acts by `x ↦ x+3n`; every nonzero n has displacement at least 3.
- The free action `n: x ↦ x+2n` fails: `n=1` has displacement 2.
- An action with a nonidentity element fixing a vertex fails even if other orbits have long displacement.
- The rule `move(g,v)=v+3` for every element of C₂ fails the identity axiom, so it is not a group action at all, even though every nonidentity displacement exceeds two.

(Source: [BC91](#references) Part III §5.3.1, pp.141–142 (Strict displacement greater than two allows standard formal vertex charts to descend and glue))

*Needs:* [ReductiveGroupsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroupsPartII/README.md) `RG2.2`; Mathlib `MulAction`.

### R18.5.10 Very free arithmetic stabilizers at small tame level

**Theorem.** In the setting of [R18.5.7a Arithmetic stabilizers and finite components](#r1857a-arithmetic-stabilizers-and-finite-components) (B/F with `B_v` division, B̌ totally definite and split at v, `U_v = O_{B,v}^×`), fix a tame level `U^v_0`. There is an open compact `U^v_1 ⊂ U^v_0` such that for every open compact `U^v ⊂ U^v_1` and every g in the finite adelic group away from v, the image in `PGL₂(F_v)` of `Γ_g = {b ∈ B̌^× ∩ gU^v g⁻¹ : ord_v Nrd b = 0}` acts very freely on the Bruhat–Tits tree: every nonidentity element moves every vertex a distance greater than 2. Since `ord_v Nrd b = 0`, these displacements are even, so the condition says that no nonidentity element has displacement 0 or 2.

F totally real; B/F split at exactly one real place and division at v above p; B̌ exchanges the invariants at that real place and at v; the fixed away-v identification of B̌ with B.

`Γ_g` is projected to `PGL₂(F_v)` after removing the central kernel; the tree is the imported Bruhat–Tits tree of `PGL₂(F_v)` with edge-count distance.

*Proof route.* Let J be the adjoint group of B̌. It is anisotropic at every real place, so J(F) is discrete in `J(A_{F,f})`, and the image of each `Γ_g` in `J(F_v)` is discrete and cocompact (BZ, proof of Proposition 6.6, p.48). For the finitely many double-coset representatives at level `U^v_0` and a finite set of vertex representatives modulo each image, the elements moving some representative vertex by at most 2 lie in a compact subset of `J(F_v)`, hence form a finite set S by discreteness. Every nonidentity element of S is nontrivial in `J(A^v_{F,f})`, because `J(F) → J(A^v_{F,f})` is injective; choose `U^v_1` normal in `U^v_0` whose images avoid the finitely many elements of S other than 1. Every double coset at a smaller level `U^v ⊂ U^v_1` is represented by `δgk` with `δ` in `B̌^×`, g a representative at level `U^v_0` and k in `U^v_0`; `Γ_{gk}` at level `U^v` lies in `Γ_g` at level `U^v_1` because `U^v_1` is normal in `U^v_0`, and conjugation by `δ` is an isometry of the tree, so the bound persists for all of them.

**Checks.**

- For every sufficiently small tame level, every projected `Γ_g` satisfies [R18.5.9 Very free action on Drinfeld charts](#r1859-very-free-action-on-drinfeld-charts).
- The statement is about the projected groups after the scalar kernel is removed; central elements of `B̌^×` act trivially on the tree and are not counted.
- Freeness on vertices (no nonidentity element with displacement 0) is weaker and is the condition used in BZ's proof of Proposition 6.6; very freeness additionally excludes displacement 2.

(Source: [BC91](#references) Part III §5.3.1, pp.141–142 (Asserts that the stabilizers act very freely on the tree once the tame level is small enough, and uses this to glue the standard vertex charts); [BZ22](#references) §6, proof of Proposition 6.6, p.48 (The discreteness and smallness argument, there given for fixed-point-free action of the projected groups on the building; the same argument with displacement at most 2 gives very freeness))

*Needs:* [R18.5.9 Very free action on Drinfeld charts](#r1859-very-free-action-on-drinfeld-charts), [R18.5.7a Arithmetic stabilizers and finite components](#r1857a-arithmetic-stabilizers-and-finite-components); [ReductiveGroupsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroupsPartII/README.md) `RG2.2`.

### R18.5.11 Separated Drinfeld quotient charts

**Theorem.** Let `Γ` be a discrete cocompact subgroup of `PGL₂(K)` acting very freely on T. The standard Drinfeld vertex charts descend to the quotient formal curve `Γ \ Ω̂` and glue with their original edge overlap charts. Its special fibre has one `P1_k` for each vertex orbit and one ordinary node of thickness 1 for each unoriented edge orbit. The quotient map is injective on each radius-one vertex neighbourhood in the tree. There is a proper algebraic curve model whose completion is this formal quotient, with smooth rigid generic fibre `Γ \ Ω`; regularity and semistability follow from the original charts. Each normalized rational component has q+1 distinct attaching points, so the special fibre is stable.

The effective `Γ` action satisfies very free action on Drinfeld charts. Construct the separated quotient by the stated chart gluing here, and apply Grothendieck's algebraization theorem from AdicSpacesPartIII:F0.8 after constructing an ample line. This theorem uses no general finite-stabilizer quotient assertion.

*Proof route.* If two vertices in one radius-one ball were identified, a nonidentity translate would move a vertex by at most two. Use very freeness to rule this out. Glue the actual BC Part I charts along edge charts, then take a finite fundamental domain for cocompactness to obtain a proper formal curve over O. Algebraize it with Grothendieck's algebraization theorem (AdicSpacesPartIII:F0.8), given a line bundle whose reduction to the special fibre is ample; construct that line here as the relative dualizing line of the semistable formal curve. On each normalized rational component its degree is `−2+(q+1)=q−1>0`, hence it is ample on the proper special fibre. Its compatible restrictions to the thickenings give the line required by F0.8. Read the local equations `xy=π`, identify component and node orbits, and count the q+1 distinct branches on each normalized P¹. Since q is at least 2, every rational component has at least three special points.

**Checks.**

- The chart theorem is sufficient under very freeness; mere vertex freeness is not used as the chart hypothesis.
- No assertion of regularity survives arbitrary ramified base change: `xy=π` becomes `xy=u` times `π_L^e`.
- The unramified local charts have thickness one.
- For `q=2` the dualizing degree on each normalized rational component is one; without an ample line the conditional F0.8 algebraization theorem cannot be applied.

(Source: [BC91](#references) Part I §§2–3, pp.51–55; Part III §5.3.1, pp.141–142 (Standard vertex and edge charts and the sufficient smallness condition for gluing their quotient); [CDN20](#references) §1.2, pp.12–13 (The blow-up union has reduced tree-indexed rational components and original node charts))

*Needs:* [R18.5.9 Very free action on Drinfeld charts](#r1859-very-free-action-on-drinfeld-charts), [R18.5.3 Standard Drinfeld formal model](#r1853-standard-drinfeld-formal-model); [AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md) `R2`, `F0.8`; Tau Ceti roadmap [StableReduction, layer 1 nodes normalization and dual graphs](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-1-nodes-normalization-and-dual-graphs); Tau Ceti roadmap [StableReduction, layer 5 regular and minimal models](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-5-regular-and-minimal-models).

### R18.5.7 Arithmetic Drinfeld quotient

**Construction.** For B/F division split at `τ` only and division at v, let B̌ exchange invariants at `{τ, v}`, so it is totally definite and split at v. For compact level U with `U_v=O_{B,v}×` and small `U^v`, form `B̌×\ [(Ω̂⊗O_Fv O_Fv̌)×B_f×/U]`, using fixed away-v identifications; `B̌_v×` acts by homography and the local valuation component `ord_v` Nrd. Its finite component decomposition uses `Γ_g={b∈B̌×∩gU^v g⁻¹:ord_v det b=0}`, projected to `PGL₂(F_v)`. These projected groups are discrete cocompact and become torsion-free with sufficiently small tame level.

Global `B/F, τ, v` and level as stated; effective central quotient and finite component representatives fixed.

*Construction.* Apply adelic finiteness and approximation for the definite exchange algebra. Compute the valuation-zero stabilisers and their effective projective images. Apply very free arithmetic stabilizers at small tame level (§R18.5.10) to the groups of §R18.5.7a, then construct their separated quotients and relative dualizing ample lines by separated Drinfeld quotient charts (§R18.5.11). Algebraize using AdicSpacesPartIII F0.8 only after this ample-line construction.

Its API:

- Connected pieces are the specified projective `Γ_g` quotients after unramified base change.
- Each effective `Γ_g` is discrete and cocompact in `PGL₂(F_v)`.
- Nested tame levels give the corresponding finite quotient maps.
- At sufficiently small level the proper formal curve algebraizes with the same generic fibre.

**Checks.**

- Central scalar homographies are ineffective; their valuation effect is retained separately.
- At free level an edge orbit has node chart `xy=π`.
- A quotient with a nontrivial effective vertex stabiliser cannot use the free-action regularity argument.

(Source: [BZ22](#references) §1, pp.1–3; §6, pp.45–50; [BC91](#references) Part III §§5.1–5.3.2, pp.139–143.)

*Needs:* arithmetic stabilizers and finite components (§R18.5.7a), very free arithmetic stabilizers at small tame level (§R18.5.10), separated Drinfeld quotient charts (§R18.5.11); [R18.5.6 Height action and Frobenius descent](#r1856-height-action-and-frobenius-descent); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `Layer 3`, `Layer 4`; [AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md) `R2`; Tau Ceti roadmap [StableReduction, layer 5 regular and minimal models](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-5-regular-and-minimal-models).

### R18.5.12 Local factors of the auxiliary quaternionic PEL space

**Comparison.** For the precise BZ auxiliary PEL datum and chosen compatible framing object, the distinguished local RZ functor is `Ω̂_K` over `O_Ǩ` times `Λ`. The other `p_i` local RZ functors, with their prescribed rigidifications, are constant sheaves `G•_π/K•_π`, after the choice (5.7). Thus the global local factor is the product of the distinguished factor and these discrete coset factors. On (omega,(a,b)), a framing quasi-isogeny (delta1,delta2) acts by (pr(delta1)omega,(a+ord det delta1,b+ord det delta2)), with scalar-product constraint `δ₁δ₂` in `K×`. The corrected Weil datum in BZ Theorem 6.3 translates the distinguished labels by (1,1); its conversion to the BZ theorem’s inverse base automorphism is right multiplication by `Π⁻¹` on the finite-adelic factor. These are the BZ datum and local labels; §R18.1.1a supplies the additional central twist to the canonical h datum.

Distinguished level is maximal and its multiplier subgroup is `O_K` units; other local factors obey BZ (4.6) and (6.31). Preserve the polarization classes and rigidifications in Definitions 5.3 and 5.6.

*Proof route.* Use the strict special-formal-module representability already proved in [R18.5.5 Drinfeld representability theorem](#r1855-drinfeld-representability-theorem). Apply BZ Lemma 5.10 and Proposition 5.11 to the distinguished polarized factor; label it with [R18.5.8 Auxiliary PEL height lattice](#r1858-auxiliary-pel-height-lattice). For each other `p_i`, transport the rigidification to the chosen constant étale framing group and its multiplicative dual; BZ Proposition 5.4 identifies the functor with its coset sheaf. Compute both heights after the central correction in (6.16), as in Theorem 6.3. Keep this arithmetic datum separate from the normalized framing-group action.

**Checks.**

- The auxiliary factor is not just `Ω̂` times one height integer.
- The discrete other-prime factors cannot be omitted when F has several primes above p.
- Switching BC and BZ framing arrows inverts the quasi-isogeny; do not carry the same height sign across both conventions.

(Source: [BZ22](#references) §5, Definitions 5.3 and 5.6, Proposition 5.4, Lemma 5.10, Proposition 5.11, pp.35–40; Theorem 6.3 proof, pp.44–45 (The polarized local-factor decomposition, its action and the corrected height translation))

*Needs:* [R18.5.8 Auxiliary PEL height lattice](#r1858-auxiliary-pel-height-lattice), [R18.5.5 Drinfeld representability theorem](#r1855-drinfeld-representability-theorem), [R18.5.6 Height action and Frobenius descent](#r1856-height-action-and-frobenius-descent); [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.1`, `R07.2`; PELModuli M0–M1 (the auxiliary PEL datum and its moduli carriers).

### R18.5.12a Auxiliary integral PEL moduli and deformation comparison

Use the auxiliary CM extension L/F, split at every place above p, and the BZ datum of §R18.1.7 with the polarization and rigidifications of §R18.5.12. Write p₀ = v. Fix K• = K•_p K•^p with K•_p = ∏ᵢ(K_qᵢ × M_pᵢ) under the two CM-factor identifications of BZ (4.3)–(4.6): K_q₀ is the full order-lattice automorphism group, M_p₀ = O_Fv×, and for i > 0 take any open compact K_qᵢ in the corresponding lattice automorphism group and any open M_pᵢ ⊂ O_Fpᵢ×. K•^p is compact open. These conditions retain the local polarization multiplier groups rather than replacing them by a single rational multiplier.

Construct the integral auxiliary moduli functor of BZ Definition 4.6 on O_Eν-schemes: abelian schemes with the specified order action, homogeneous polarization, prime-to-p level and the other p-adic rigidifications, with the stated determinant condition. Construct its coarse model and its étale sheafification comparison at sufficiently small tame level as in Proposition 4.21; obtain other tame levels by finite effective quotients. Its formal completion represents the restriction of that sheaf to nilpotent O_Ěν-bases. This division-prime representability is a target here; its local charts come from special formal modules, not good-prime PEL smoothness. Use polarized Serre–Tate theory to identify deformations, including order actions and rigidifications, with deformations of the corresponding local p-divisible factors. Prove formal étaleness of the assembly map of §R18.5.12c by this identification and prove its representability and local finite presentation. (Source: [BZ22](#references), Definition 4.6, pp.20–21; Proposition 4.21 and proof, pp.31–33; construction (6.2)–(6.5), pp.40–41.)

Its API:

- Pullback preserves the order action, polarization class, determinant condition and all level data over every nilpotent base.
- At tame level acting trivially modulo an integer m ≥ 3 prime to p on a fixed integral lattice, the fine polarized charts give the coarse functor's étale sheafification; shrinking to such a level and taking its finite quotient gives the original level.
- For each nilpotent thickening, lifting the structured abelian object and lifting its structured p-divisible group give equivalent deformation groupoids, with the same automorphisms.

**Checks.**

- At p = 2 take m = 3: m is a unit in ℤ₂, whereas taking m = 2 fails the stipulated prime-to-p condition.
- At a Drinfeld node over a square-zero base k[ε]/(ε²), the two tangent coordinates satisfy xy = 0: (ε,0) and (0,ε) are distinct deformations. Replacing the formal chart by its reduced geometric point would lose both tangent directions.
- At the identity thickening, the deformation comparison is the identity functor and sends the identity automorphism to itself; quotienting only isomorphism classes before descent loses this law.

*Needs:* §§R18.1.7, R18.5.4–R18.5.5, R18.5.12; PELModuli M0–M1 and M4 (moduli carriers and finite effective quotients); AbelianSchemesAndArithmeticModuli A4 and A4.CR.7.2 (polarized Serre–Tate and Grothendieck–Messing deformation theory); FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1–R07.2 (finite-flat quotients and polarized p-divisible groups).

### R18.5.12b Polarized isogeny class of the auxiliary special fibre

For any two geometric special-fibre objects of §R18.5.12a, prove that there is an order-linear rational quasi-isogeny respecting their homogeneous polarizations up to F×. Prove the unpolarized order-linear quasi-isogeny comparison for these geometric special-fibre objects. For a fixed object A₀, prove that the natural maps End⁰_order(A₀) ⊗ ℚ_p → End⁰_order(A₀[p∞]) and End⁰_order(A₀) ⊗ A_f^p → End_order⊗A_f^p(V^p A₀) are isomorphisms, respecting the Rosati involutions. These are the basic-isogeny endomorphism comparisons of BZ (6.8), restricted to this auxiliary datum. All local factors, including the rigidified factors away from v, participate. Then prove the polarized correction: if an unpolarized quasi-isogeny pulls λ₂ back to λ₁u, solve u = f d* d in the order-linear rational endomorphism algebra, with f ∈ F× and d invertible. Here * is the Rosati involution of λ₁; solutions form the similitude torsor for the actual F-multiplier group of the BZ datum.

Establish its local-to-global principle by identifying the derived group and abelian quotient of this group and its inner form. Transport PELModuli M0.9 and M3.2's simply connected and even-rank unitary Hasse arguments through restriction from F to ℚ, retaining F-valued multipliers: the abelian quotient reduces to the CM norm-one torus and the split multiplier torus, so its obstruction is killed by the cyclic Hasse norm theorem. Prime-to-p levels give the local polarized comparison away from p; the framed special and rigidified factors give it at p; positivity gives it at every real place. This proves the torsor has a rational point. KRZ's rational-multiplier unitary datum is not identified with BZ's group without this comparison. Only existence of a rational quasi-isogeny is needed here; no prime-to-p degree conclusion is imported. (Sources: [BZ22](#references), (6.8)–(6.11), p.42, and Proposition 6.2, p.43; [KRZ20](#references), Proposition 7.1.11 and proof, pp.117–118.)

**Checks.**

- For the same framed object on both sides, u = 1 has the solution f = 1, d = 1; the correction and the quasi-isogeny are identities.
- In a real positive-definite factor, d* d is positive for invertible d. The scalar u = −1 cannot be corrected with a positive multiplier; the positivity of the two polarizations excludes this local obstruction.
- For F = ℚ(√2), the multiplier f = 3+2√2 has positive conjugates 3±2√2 and norm 1, but is not rational; replacing F-valued multipliers by ℚ-valued ones loses this datum.
- Multiplying a quasi-isogeny by the central scalar 2 multiplies its polarization factor by 4. Invertibility in the rational endomorphism algebra admits it even at p = 2; requiring an integral isomorphism would exclude a valid quasi-isogeny.

*Needs:* §R18.5.12a; §R18.5.12 (local framed factors); PELModuli M0.9 and M3.2 (Hasse arguments); AdelicAlgebraicGroups §4.1 (simply connected Hasse principle); ClassFieldTheory Layer 13 (cyclic Hasse norm theorem), at the pin `TauCeti.ClassFieldTheory.cyclicHasseNorm` and its placewise form `TauCeti.ClassFieldTheory.isGlobalNorm_iff_isLocalNormEverywhere`; AbelianSchemesAndArithmeticModuli A2 and A4.CR.7.2 (Rosati involution and rational Dieudonné realization).

### R18.5.12c Basic PEL uniformisation and its Weil datum

Fix a geometric object A₀ of §R18.5.12a, a polarization representative and a prime-to-p frame. Let Xᵢ be its local p-divisible factors and let I be its group of order-linear self-quasi-isogenies preserving the homogeneous polarization up to F×. On nilpotent O_Ěν-schemes S, the local space RZ is the product of the functors of §R18.5.12: its points are polarized structured Yᵢ with framing arrows ρᵢ from Yᵢ on the special fibre of S to Xᵢ, and the other-prime rigidifications. Construct the morphism

    Θ: I(ℚ) \ (RZ × G•(A_f^p)/K•^p) → Â•_K• ⊗ O_Ěν.

The target is the completed coarse PEL model of §R18.5.12a. On the special fibre, construct the abelian object isogenous to A₀ with p-divisible factors Yᵢ by finite-flat quotients after clearing the framing denominators; lift it by polarized Serre–Tate theory and transport the prime-to-p frame and every rigidification. Prove independence of the cleared denominators and of the representative of the adelic coset. The diagonal action is (ρᵢ,g) ↦ (αᵢρᵢ,α^p g) for α ∈ I(ℚ). Prove that Θ is an isomorphism of formal schemes, compatible with permitted level changes and Hecke correspondences. (Source: [BZ22](#references), (6.2)–(6.14) and Proposition 6.2, pp.40–43.)

The proof uses §R18.5.12a for étaleness and §R18.5.12b for surjectivity on geometric points. Prove that two framed objects have the same image exactly when their framings differ by I(ℚ), using rigidity of quasi-isogenies; thus the quotient map is also universally injective. At sufficiently small tame level the effective action is free, and an étale universally injective surjection is an isomorphism. Descend from a normal small tame level by the same finite group on both sides.

Equip the source with Weil descent by postcomposing each ρᵢ with the relative Frobenius Xᵢ → τ*Xᵢ, covering τ on coefficients; prove Θ intertwines it with the target's base-change datum. Establish the cocycle by composition of relative Frobenius and transport through Serre–Tate lifting. This is the raw PEL datum of BZ (6.15); §R18.5.12's corrected (1,1) translation and §R18.1.1a's canonical central twist are subsequent comparisons. (Sources: [BZ22](#references), Proposition 6.2 and (6.15), p.43; [KRZ20](#references), Lemma 7.3.1, p.122, and Proposition 7.3.2, p.123.)

Its API:

- Changing the fixed frame acts on both the arithmetic quotient and the constructed map by the induced isomorphism; the unframed PEL image is unchanged.
- Hecke translations and permitted level projections commute with Θ, including the finite tame quotients.
- The Weil datum commutes with Θ, and its second iterate uses the composed framing Xᵢ → τ*Xᵢ → τ²*Xᵢ.

**Checks.**

- With Yᵢ = Xᵢ, every ρᵢ = 1 and g = 1, the special-fibre image is A₀ with its chosen structure. Composing all framings and g by one α ∈ I(ℚ) gives the same quotient point.
- After the corrected-height comparison, (0,0) maps to (1,1) in one Weil step and (2,2) in two; replacing postcomposition by inverse Frobenius gives the opposite signs and fails that comparison.
- For B/ℚ of discriminant 6 at v = 2, the division invariant is 1/2 and the swapped invariant is 0. Construct Θ for the auxiliary PEL datum first; §R18.5.13 then selects the quaternionic components. The good-prime representability theorem alone supplies no such Θ at 2.

*Needs:* §§R18.5.12a–R18.5.12b, R18.5.12; §R18.5.7 (formal arithmetic quotient); AbelianSchemesAndArithmeticModuli A1–A4 (rigidity, finite-flat quotients and polarized Serre–Tate lifting); PELModuli M4 (finite effective quotient descent).

### R18.5.13 Quaternionic transfer from basic PEL uniformisation

**Comparison.** For the BZ datum, at maximal division-prime level and the other p-adic levels of BZ (6.31), the formal quaternionic uniformisation map factors through the selected open-and-closed quaternionic components of the auxiliary PEL model of Definition 6.5 and is an isomorphism onto those components. The inclusion on local labels is `m ↦ (m,m)`. The rational automorphism group inclusion is controlled by the exact central sequence `1 → F× → B̌× × L× → I(ℚ) → 1`, where L/F is the auxiliary CM extension, with kernel `c ↦ (c, c⁻¹)`. After a cofinal tame shrinking, the induced quotient inclusion is open and closed and hits every selected component. Transporting the PEL uniformisation and its corrected twist first gives the BZ quaternionic formal completion. Apply central twist from the BZ datum (§R18.1.1a) to obtain the canonical h completion with right `s=Nrd(Π)Π⁻¹` descent, compatibly with the same Hecke labels of `B^×(A_f)` for varying levels of the permitted form (BZ Theorem 6.7 and Corollary 8.5). This division-prime proof route does not use Carayol's split-place connected comparison.

Choose auxiliary CM/tame levels as in BZ Definition 6.5 and (6.31). Retain the central kernel and all components of the selected BZ tower before applying the central twist to the canonical h tower.

Consume the formal isomorphism of §R18.5.12c, whose deformation, polarized isogeny-class and Weil-descent prerequisites are constructed in §§R18.5.12a–R18.5.12c.

*Proof route.* Identify B̌ using (6.22) and compute the central exact sequence (6.34). Its sequence of rational points is exact by Hilbert 90 for the CM extension L/F: for `x ∈ I(ℚ)` with `x'x = f ∈ F×`, the element f/Nrd(x) of `L^×` has norm 1 to F because `Nrd(x')Nrd(x) = f²`, so it equals `σ(k)/k` for some `k ∈ L×` (Mathlib `groupCohomology.exists_div_of_norm_eq_one`), and then `xk⁻¹` lies in `B̌^×`. In Proposition 6.6 the torus `L×/F×` is anisotropic at infinity; shrink the auxiliary level using the finite relevant unit classes and the congruence argument so that no extra CM translate identifies two quaternionic points. Insert [R18.5.12 Local factors of the auxiliary quaternionic PEL space](#r18512-local-factors-of-the-auxiliary-quaternionic-pel-space) into §R18.5.12c’s basic PEL isomorphism, then use the diagonal height embedding (6.39) and Proposition 6.6 to obtain an open-and-closed immersion of the arithmetic formal quotients. Follow the proof of Theorem 6.7: take compatible special-fibre points over a cofinal system of levels, use properness to choose a compatible framing, and use Hecke transitivity to meet every selected component. Open-and-closed immersion plus surjectivity gives the isomorphism. Convert the corrected PEL Weil datum using Theorem 6.3; the BZ formula is id on `Ω̂` and right multiplication by `Π⁻¹` on the adelic quotient, together with `τ_c=Spf τ⁻¹`. Compose with the central `z_π_v` translation of §R18.1.1a to obtain right s for the canonical h curve.

**Checks.**

- A geometric component isomorphism alone does not prove surjectivity onto all canonical components.
- A raw inclusion of `B̌×` in `I(ℚ)` is insufficient without the inverse-diagonal central kernel.
- The division-prime theorem uses no bridge determinant comparison at ramified places.

(Source: [BZ22](#references) §6, Proposition 6.2 and Theorem 6.3, pp.43–45; (6.22), p.45; (6.29)–(6.31), p.46; Definition 6.5, Proposition 6.6 and Theorem 6.7 with its proof, pp.47–51 (Source-specific quaternionic inclusion, central-kernel injectivity, complete component coverage, and descent transport))

*Needs:* §R18.5.12c (basic PEL uniformisation); central twist from the BZ datum (§R18.1.1a); [R18.5.12 Local factors of the auxiliary quaternionic PEL space](#r18512-local-factors-of-the-auxiliary-quaternionic-pel-space), [R18.5.7 Arithmetic Drinfeld quotient](#r1857-arithmetic-drinfeld-quotient), [R18.1.1 One-real-split quaternionic datum](#r1811-one-real-split-quaternionic-datum); [AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md) `R2`; [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M4`; Mathlib `DoubleCoset.Quotient`, `DoubleCoset.eq`, `groupCohomology.H1ofAutOnUnitsUnique`, `groupCohomology.exists_div_of_norm_eq_one`.

### R18.5.14 Kurihara graph with lengths for arithmetic quotients

**Theorem.** Let `Γ` be a discrete cocompact subgroup of `PGL₂(K)`. Form the formal/algebraic Mumford quotient by first using a normal finite-index Schottky subgroup and then its effective finite quotient. Its dual graph with lengths is `(Γ \ T)*`: take orbits of vertices and oriented edges, delete the edge orbits fixed by reversal, and retain loops and repeated edges among the rest. The length of a retained edge is the order of the stabilizer in `Γ` of any lifted oriented edge. The algebraic model is normal, proper and flat, its generic fibre is smooth of genus `1 + #edges − #vertices` of `(Γ \ T)*` (Kurihara Proposition 3-2, p.286), and its reduced connected special fibre has split ordinary nodes and rational normalizations of components. At an edge of length m the completed local equation is `xy=πᵐ`. Resolution replaces it by a path of m unit-length edges; it preserves cycle homology and the weighted cycle pairing. For positive generic genus, obtaining the minimal regular model also successively contracts rational components of valence one, as in Kurihara Proposition 3-4; valence-two components are not contracted merely for failing stability.

`Γ` acts effectively in `PGL₂(K)`; all oriented-edge stabilizers are finite. Construct the quotient using the actual Drinfeld/Mumford model and a finite-index normal Schottky subgroup. Minimal regular-model statements require generic genus greater than zero.

This is an arithmetic quotient comparison; the generic graph-with-lengths, resolution, Jacobian character lattice and monodromy theorem belong to StableReduction and Layer 4.

*Proof route.* Construct the Mumford quotient by a finite-index normal Schottky subgroup `Γ1` with `det Γ1` trivial modulo squares (Kurihara §3, p.284), algebraize it with AdicSpacesPartIII:F0.8, and divide by the finite group `Γ/Γ1`, which acts effectively on the projective model (Kurihara p.285). Use Kurihara Proposition 3-2 to identify components, split branches, length and the local ring. Edge inversions identify two branches and remove that node; BC Part III §5.4.3 explains the deletion. Use Kurihara Lemma 3-3 for the local finite quotient and the subsequent blow-up description on p.288. A thickness-m edge subdivides to m unit edges after resolving the `xy=πᵐ` singularity. Apply the existing normalization and regular-model suppliers, then the Layer 4 graph/character-lattice theorem. Under subdivision a cycle has the same coefficient on every new segment, hence contributes m times the original edge coefficient product. The generic weighted extension is an extension of that supplier, not constructed here.

**Checks.**

- If `Γ` is Schottky, there are no reversed fixed edge orbits, stabilizers are trivial and every length is one, recovering [R18.5.17 Quaternionic dual graph identification](#r18517-quaternionic-dual-graph-identification).
- An inverted edge must disappear; treating it as a retained loop is wrong.
- A node of thickness m>1 is not regular and cannot be fed to an unweighted regular-model formula without resolution.
- Genus check: the generic genus is the first Betti number of `(Γ \ T)*`, so a quotient whose reduced graph is a tree has genus zero and no minimal regular model statement applies.

(Source: [Kur79](#references) §3, Definition 3-1, pp.285–286; Proposition 3-2, pp.286–287; Lemma 3-3 and blow-up discussion, p.288; Proposition 3-4, p.289 (Arithmetic quotient graph including inversions, edge stabilizer lengths, node local rings and regularization); [BC91](#references) Part III §§5.4.1–5.4.4, pp.144–146 (The arithmetic quotient graph deletes fixed reversals; stabilizers produce thicker node equations and descent acts on the graph))

*Needs:* [R18.5.3 Standard Drinfeld formal model](#r1853-standard-drinfeld-formal-model), [R18.5.7 Arithmetic Drinfeld quotient](#r1857-arithmetic-drinfeld-quotient); [AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md) `R2`, `F0.8`; [NeronModelsAndSemistableAbelianVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md) `§4.2`, `§§4.3–4.4`; Tau Ceti roadmap [StableReduction, layer 1 nodes normalization and dual graphs](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-1-nodes-normalization-and-dual-graphs); Tau Ceti roadmap [StableReduction, layer 4 blowups and intersection theory on arithmetic surfaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-4-blowups-and-intersection-theory-on-arithmetic-surfaces); Tau Ceti roadmap [StableReduction, layer 5 regular and minimal models](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-5-regular-and-minimal-models); Mathlib `LinearMap`.

### Examples

For `K=ℚ_p` the tree is (p+1)-regular and the radius-one ball has p+2 vertices; for `q=2` each vertex has three edges. The paired heights `(1,−1)` and (2,0) both lie in `Λ` and have difference character 1, while `(2,−1)` does not lie in `Λ`. Translation by 3 on the integer line is a very free chart action; translation by 2 is free on vertices but not very free.

### Dependencies

This layer uses earlier layers R18.1; AbelianSchemesAndArithmeticModuli (A1–A4, A4.CR.7.2); AdelicAlgebraicGroups (Layer 3, Layer 4); AdicSpacesPartIII (F0, R2); FiniteFlatGroupsAndIntegralPadicHodgeTheory (R07.1, R07.2); NeronModelsAndSemistableAbelianVarieties (Layer 4); PELModuli (M0–M1, M3.2, M4); ReductiveGroupsPartII (RG2.2); the Tau Ceti roadmaps ClassFieldTheory (Layer 13), StableReduction (Layers 1, 4, 5); Tau Ceti `TauCeti.ClassFieldTheory.cyclicHasseNorm`, `TauCeti.ClassFieldTheory.isGlobalNorm_iff_isLocalNormEverywhere`; Mathlib `AddSubgroup`, `DoubleCoset.Quotient`, `DoubleCoset.eq`, `LinearMap`, `MulAction`, `groupCohomology.H1ofAutOnUnitsUnique`, `groupCohomology.exists_div_of_norm_eq_one`.

## Layer R18.2, part 1: Quaternionic PEL comparisons

Fix the auxiliary CM extension, the trace lattice and the effective central kernels. Compare the generic connected components and their torsion first; this comparison is the input to arithmetic uniformisation.

### R18.2.1 Quaternionic auxiliary PEL instance

**Construction.** For `E=F(√λ), λ<0` rational with p split in `Q(√λ)`, specialize the shared PEL datum to `B′=B⊗_F E, V′=B′, ψ′(x, y)=Tr_{E/ℚ} Trd_{B′/E}(γ′xȳ)`, and involution `b*=γ′⁻¹ b̄γ′`. At p use `O_{B′,p}=O_{B,p}^*⊕O_{B,p}` and the self-dual lattice `O_{B,p}^∨⊕O_{B,p}`. Verify the special `O_{B,v}` Lie condition and zero Lie component away from v. This full regular representation has abelian dimension `4[F:ℚ]`; the Morita-reduced E-representation has dimension `2[F:ℚ]`. Generic PEL moduli and representability are imports.

`γ′` chosen with the required positivity; sufficiently small tame level; integral trace/different factors retained.

*Construction.* Check involution, trace pairing and positivity on the existing PEL carriers. Compute the split `E_p` factors, dual lattice and determinant/Lie condition; use Carayol §2 and YZ §3.2, with the corrected dimension. Use the PEL representability theorem only at its verified good primes; division-prime geometry is supplied independently by R18.5.

Its API:

- The specialized pairing is `Tr_{E/ℚ} Trd(γ′xȳ)`, with its induced involution.
- The chosen p-lattice equals its pairing dual.
- The active v-part is special of rank one over the unramified quadratic order, and the complementary Lie part is zero.
- The represented generic curve is the auxiliary canonical X′ at the specified level.

**Checks.**

- For `F=ℚ` the full B′ regular representation yields abelian dimension 4, not 2.
- For `F=ℚ` the Morita-reduced E-instance yields abelian dimension 2.
- If the trace lattice is not self-dual, `O_{B,p}⊕O_{B,p}` fails the perfect-pairing test; replacing the first factor by its dual passes.

(Source: [YZ18](#references) §§3.1–3.2, pp.551–555.)

*Needs:* [R18.1.7 Quaternionic PEL bridge instance](#r1817-quaternionic-pel-bridge-instance), [R18.1.3 Canonical quaternionic curve and uniformization](#r1813-canonical-quaternionic-curve-and-uniformization); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M0`, `M1`, `M2`.

### R18.2.2 Effective small level and genus

**Theorem.** If `U⊂(1+N O_B)^×` with integer `N≥3`, each geometric connected component of `X_U` has genus at least 2 and its arithmetic group acts freely on the upper half-plane after quotienting by `F×`. The effective tower action divides out the closure of `F×` in `B_f×`; for `F≠Q` the closure must not be replaced by the discrete rational centre.

Compact curve hypothesis; principal level `N≥3`.

*Proof route.* Specialize [R18.1.4 Quaternionic central kernel and small levels](#r1814-quaternionic-central-kernel-and-small-levels) to the compact canonical tower and the chosen principal integral order level. Reuse its scalar-stabilizer, central-closure and hyperbolic genus conclusions; no second small-level theorem is constructed in R18.2.

(Source: [YZ18](#references) §4.1, pp.561–562, Proposition 4.1.)

*Needs:* [R18.1.4 Quaternionic central kernel and small levels](#r1814-quaternionic-central-kernel-and-small-levels).

### R18.2.3 Quaternionic p-divisible sheaf

**Definition.** On the pro-level canonical curve define `H_n=(B_p/O_{B,p}×X)/U_p(n)`, with `U_p(n)=(1+n O_{B,p})^×` acting on the fibre by right multiplication and n supported above p. For each fixed torsion level m, shrink tame level until `U_p(1)/U_p(m)` acts freely; `H_n[m]` then descends as a finite étale `O_{B,p}`-module on that finite generic level. Do not assert a common finite tame level for the entire p-divisible group without proof.

The local pro-level action is free, and its lift to coefficients retains the central scalar representation; n may be 1. An effective action on the base alone does not define the coefficient action.

*Construction.* Use the quotient/torsor construction on the imported tower. Construct compatible finite torsion sheaves, verifying freeness at each torsion level. Take the filtered union and descend each finite stage, with tame level allowed to depend on that stage.

Its API:

- `H_n[m]` has fibre `m⁻¹O_{B,p}/O_{B,p}`.
- Pullback along n′-level to n-level identifies `H_n` with `H_n′`.
- At split v, `e11H_v` identifies with Carayol `E∞`.
- For each m a sufficiently small tame level supports its descended finite étale sheaf.

**Checks.**

- `H_n[O_F]=0`.
- For `F_v=ℚ_p` and `B_v=M₂(ℚ_p), H_v[p]` has geometric cardinality `p^4`; `e11H_v[p]` has cardinality `p^2`.
- A local unit u sends a fibre element x to xu; replacing it by ux generally gives a different action.

(Source: [YZ18](#references) §4.1, p.562, p-divisible groups.)

*Needs:* [R18.2.2 Effective small level and genus](#r1822-effective-small-level-and-genus), [R18.1.3 Canonical quaternionic curve and uniformization](#r1813-canonical-quaternionic-curve-and-uniformization); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M1`.

### R18.5.19 Split-place comparison and its finite-level fields

**Comparison.** For Carayol's split finite-place quaternionic and auxiliary PEL towers, with the fixed neutral-component identifications and sufficiently small compatible tame levels, Proposition 4.4.3 gives an isomorphism of level-zero neutral components and their `O_p`-linear p-divisible groups over `F_p^nr`, equivariant for Carayol's inclusion of coefficient extension groups `Δ⁰_coef/SL₂(O_p)→Δ⁰′_coef/SL₂(O_p)`. Here `Δ_coef` and `Δ′_coef` denote the extensions before quotienting by rational central scalars; their effective quotients `Δ̄` and `Δ̄′` act on the curves. The effective isomorphism of the geometric bases does not identify these coefficient extensions. Section 4.5.1 lifts it to the unions of p-power level structures above these level-zero components over `F_p^nr`. For each finite n, Section 4.5.5 compares the chosen neutral connected components over `F_pⁿ`, the abelian extension of `F_p^nr` inside `F_p^ab` that corresponds under local class field theory to the group `U_pⁿ` of units congruent to 1 modulo `pⁿ` (Carayol's notations, p.155); `U_p⁰` is all units, so `F_p⁰ = F_p^nr`. The compatible auxiliary tame level can depend on n. Comparison of a full union over `F_p^nr` and comparison of one selected component over `F_pⁿ` are different contracts. No division-prime or all-n common-tame conclusion follows from these split-place statements.

B at p is `M₂(F_p)`; use the Carayol determinant, reciprocity and right-Galois-action conventions. On the split rank-two Morita coefficient, a rational central scalar z acts by `z_p⁻¹`, although its effective action on the curve is trivial. Retain this scalar representation in the extension-group inclusion and in every finite torsion descent.

The finite torsion component field `F_pⁿ` corresponds by local class field theory to `U_pⁿ`; use Carayol's geometric-Frobenius normalization. Completing the comparison field gives the corresponding completed-field statement, not a descent to a smaller field.

*Proof route.* Use the equivariant geometric connected comparison of §4.2 and compare the two extension groups in §§4.3–4.4. The inertia quotient identifies the descent to `F_p^nr`. Retain the `O_p`-linear p-divisible comparison in Proposition 4.4.3. Pass to compatible torsion-trivialization spaces above the neutral level-zero component as in §4.5.1. Apply the norm-one/tame quotient in §4.5.2 and the neutral-component conclusion of §4.5.5 over its stated `F_pⁿ`. Distinguish field of definition from a theorem of minimality of that field, which is not asserted here.

**Checks.**

- The theorem never assumes `B_p` division.
- At odd p, the rational diagonal scalar −1 is identity in the effective curve group but acts by −1 on nonzero p-torsion. The local element `−1_p∈SL₂(O_p)` also moves the lift in the principal torsor; its associated-bundle relation does not make a vector equal to its negative over a fixed lift.
- `F_p⁰` is `F_p^nr`; for positive n, `F_pⁿ` can be ramified over it.

- The statement gives an auxiliary level for each fixed n, not one small tame level working uniformly at all n.
- For a split place with nontrivial level-n inertia, the full union is defined over `F_p^nr` while a selected connected component is defined over `F_pⁿ`; identifying the latter with a component already defined over `F_p^nr` would incorrectly remove its inertia permutation.

(Source: [Car86](#references) Notations, pp.155–156; §§4.2–4.5, especially Proposition 4.4.3, p.188, and §4.5.1–4.5.5, pp.188–189 (Unramified descent at level zero, torsion-level unions and the explicitly larger fields of selected finite-level components))

*Needs:* [R18.1.8 Quaternionic and PEL connected comparisons](#r1818-quaternionic-and-pel-connected-comparisons), [R18.2.3 Quaternionic p-divisible sheaf](#r1823-quaternionic-p-divisible-sheaf).

### R18.2.4 Connected quaternionic and PEL comparison

**Comparison.** Over F̄ identify the identity pro-components `X⁰` and `X′⁰` equivariantly for the norm-positive effective groups `Δ̄≅Δ̄′`. At split v, after the indicated norm-one quotient, use split-place comparison and its finite-level fields (§R18.5.19): the neutral level-zero components `X₁⁰,X′₁⁰` are defined over `F_v^nr`, and the unions of torsion-level structures descend over that field. On them identify `H|X₁⁰` with `H′|X′₁⁰`, equivariantly for the inclusion of coefficient extensions of §R18.5.19. Only the underlying geometric bases carry the effective isomorphism `Δ̄≅Δ̄′`. The comparison is of connected components with specified descent, not an isomorphism of the full unrelated global towers.

The auxiliary split CM choice and effective central kernels are fixed.

*Proof route.* Reuse [R18.1.8 Quaternionic and PEL connected comparisons](#r1818-quaternionic-and-pel-connected-comparisons) for the geometric connected components over a common algebraic closure; apply Carayol §4.2 for the pro-tower and norm-one quotient. The geometric supplier does not settle arithmetic descent; use the earlier §R18.5.19 for the exact split-place fields and equivariance, and complete those fields only by base change. At division v this target asserts only the geometric comparison over F̄. Transport the p-divisible coefficients by §§4.2.3 and 4.4.3, retaining the coefficient extensions and their local scalar action. The norm-one quotient preserves Carayol's inclusion; the effective isomorphism of the bases is a separate statement.

**Checks.**

- At split v the level-zero neutral components and their divisible groups are compared over `F_v^nr`.
- At division v the geometric F̄-comparison gives no split-place arithmetic descent theorem.
- The base comparison is equivariant for the effective norm-positive groups, whereas coefficients use the unquotiented extension inclusion.
- At odd p, −1 is trivial on the curve and nontrivial on p-torsion; identifying these two acting groups fails this test.

(Source: [YZ18](#references) §4.1, Propositions 4.2–4.3, pp.562–563; [Car86](#references) §§4.2 and 4.4, pp.183–188, connected canonical and auxiliary PEL curves.)

*Needs:* split-place comparison and its finite-level fields (§R18.5.19); [R18.2.1 Quaternionic auxiliary PEL instance](#r1821-quaternionic-auxiliary-pel-instance), [R18.2.3 Quaternionic p-divisible sheaf](#r1823-quaternionic-p-divisible-sheaf), [R18.1.8 Quaternionic and PEL connected comparisons](#r1818-quaternionic-and-pel-connected-comparisons).

### R18.2.5 Finite-level PEL comparison

**Comparison.** For n supported above p and coprime to `d_B`, and tame `U^p` sufficiently small depending on n, choose `U′^p` so that the geometric connected n-level quaternionic and auxiliary PEL curves are isomorphic; the maps and the finite torsion coefficient stages that descend at the chosen tame level agree under this isomorphism, with the coefficient-extension inclusion retained. The whole p-divisible system remains on the pro-level base. At a split place the level-zero neutral components and the union of the level structures descend to `F_v^nr`, whereas a selected connected component at level n is defined over the finite extension `F_vⁿ` of Carayol §4.5.5; the auxiliary tame level may depend on n. Neither statement is extended to division places or to one tame level uniform in n (Carayol Proposition 4.4.3 and §§4.5.1–4.5.5, pp.184–189; [R18.5.19 Split-place comparison and its finite-level fields](#r18519-split-place-comparison-and-its-finite-level-fields)).

n prime to the quaternion discriminant; smallness depends on n.
At split v use §R18.5.19 for the arithmetic comparison: the full union above the neutral level-zero component is over `F_v^nr`, and a selected connected n-component is over `F_vⁿ`. The completed-field comparison is its base change. No descent of that selected component to K is inferred.

*Proof route.* Use the connected and coefficient comparisons to identify level trivialisations. Choose finite-level tame subgroups killing the effective residual action as in Carayol Proposition 4.5.5. The named R18.1 supplier gives the geometric finite-level comparison only. Use the exact Carayol descent field and cocycle of the earlier §R18.5.19; at a split place the exact fields and equivariance are those of §R18.5.19; any extension to another field needs a separate descent proof.

**Checks.**

- For `n=0` the field is `F_v^nr`.
- For nontrivial level-n inertia, a chosen connected component uses `F_vⁿ`, although the full union is over `F_v^nr`.
- Tame level can depend on n; one level working for every n is not supplied.

(Source: [YZ18](#references) Proposition 4.4, pp.563–564; [Car86](#references) notation following §0, p.155, §§4.5.1–4.5.5, pp.188–189.)

*Needs:* split-place comparison and its finite-level fields (§R18.5.19); [R18.2.4 Connected quaternionic and PEL comparison](#r1824-connected-quaternionic-and-pel-comparison), [R18.1.8 Quaternionic and PEL connected comparisons](#r1818-quaternionic-and-pel-connected-comparisons).

### R18.2.6 Carayol split-place integral model

**Theorem.** If `B_v` is split, `U_v=GL₂(O_v)` and tame level is sufficiently small, `X_U` has a proper smooth model over `O_v` with canonical generic fibre; at principal `vⁿ` level the normalised cover is the regular model representing the Drinfeld-basis level problem on the special one-dimensional height-two `O_v`-divisible group. Transition and tame Hecke maps extend over `O_v`. Higher v-level models are not asserted smooth or semistable.

Carayol assumes `[F:ℚ]>1`; for Q use the modular or fake-elliptic supplier separately. The p-components away from v meet the source’s fixed-level hypotheses.

*Proof route.* Construct the auxiliary integral moduli problem by Carayol §5 and its special p-divisible factor. Apply Serre–Tate/deformation theory to this `O_v`-divisible group, allowing its ordinary étale part, and Drinfeld bases in §§6–7; no connectedness condition is imposed at split v. Transfer through the connected PEL comparison and normalisation in §9.

**Checks.**

- At maximal split v-level the model is smooth over `O_v`.
- At an ordinary point the one-dimensional height-two `O_v`-divisible group has a nonzero étale part and is not formal.
- At higher v-level the regular Drinfeld-basis model need not be smooth or semistable.

(Source: [Car86](#references) §0.2, pp.151–154; §5.4, pp.191–192; §§6–7, pp.194–198; §9, pp.207–210.)

*Needs:* [R18.2.5 Finite-level PEL comparison](#r1825-finite-level-pel-comparison); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M2`, `M4`; Tau Ceti roadmap [StableReduction, layer 5 regular and minimal models](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-5-regular-and-minimal-models).

### R18.2.7 Torus bridge and Tate coefficients

**Comparison.** Import the canonical torus Y and datum morphism `(X×Y)/Δ(A_{F,f}×)≅X″` from R18.1, with `Δ(z)=(z, z⁻¹)` and effective rational-central closures. On `X₁×Y₁`, identify `f₁*T(H″)` with `π₁*T(H)⊗_{O_{E,p}}π₂*T(I)`, where `I=(E_p/O_{E,p}×Y)/O_{E,p}×`. The two centre actions cancel and `H″|X′=H′`.

E embeds in B; the maximal order contains `O_{E,p}`, not merely its units; prescribed nearby CM types.

*Proof route.* Apply the imported torus bridge to the actual coefficient actions `x(b,e)=exb`. Compute the three Tate lattices and tensor over `O_{E,p}`. Check diagonal centre cancellation and finite-torsion descent.

(Source: [YZ18](#references) §5.1, pp.571–573, Proposition 5.1.)

*Needs:* [R18.2.3 Quaternionic p-divisible sheaf](#r1823-quaternionic-p-divisible-sheaf), [R18.1.9 Torus bridge for quaternionic towers](#r1819-torus-bridge-for-quaternionic-towers); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M1`.

### Examples

The effective small-level condition removes the rational scalar stabilizer, so a level is small exactly when its effective image acts freely; a real-quadratic central unit can act trivially on `ℍ` while lying in the arithmetic group.

### Dependencies

This layer uses earlier layers R18.1; PELModuli (M0, M1, M2, M4); the Tau Ceti roadmaps StableReduction (Layer 5).

## Layer R18.5, part 2: Čerednik–Drinfeld uniformisation, graphs and towers

Apply the local Drinfeld construction with the exact global level and descent conventions. At a division prime the quotient at maximal local level gives the semistable model; uniformisation of the generic fibre at higher level makes no unqualified claim of integral semistability. The compatible level structures are established before the all-level theorem, which is deduced from them.

### R18.5.15 Čerednik–Drinfeld uniformisation

**Theorem.** For totally real F, B split at exactly τ among the real places and division at the finite place v, `U_v=O_{B,v}×` and the other p-adic factors and tame level as in BZ (6.31), the completion of the canonical integral Shimura curve over `O_Eν` identifies with `B̌×\ [(Ω̂_Fv⊗O_Fv O_Eν̌)×B_f×/U]`. Here `E=τ(F), E_ν=F_v`. It is compatible with level transitions and Hecke operators at the permitted levels. With `τ_c=Spf τ⁻¹`, natural descent corresponds on the quotient to `id_Ω×R_s×τ_c`, where `s=z_π_vΠ⁻¹` and `π_v=Nrd(Π)`, as in §R18.1.1a. The BZ quotient is first twisted by this central reciprocity cocycle; all finite Hecke labels and levels remain the same. For small tame level the model is regular semistable and stable. At the division prime the proof runs through the basic PEL uniformisation transfer of [R18.5.13 Quaternionic transfer from basic PEL uniformisation](#r18513-quaternionic-transfer-from-basic-pel-uniformisation); it does not use the split-place field comparison. The theorem uses the local formal-quotient and PEL-uniformisation targets. One is the separated formal Drinfeld quotient with its dualizing ample line, constructed here in §R18.5.11 and assembled arithmetically in §R18.5.7; AdicSpacesPartIII F0.8 supplies algebraization conditional on that line. The other is basic PEL uniformisation for the auxiliary datum, constructed here in §§R18.5.12a–R18.5.12c.

All local factors match BZ (6.31); sufficiently small `U^v` for the final stable/regular claim.

*Proof route.* Use §R18.5.12c, with its polarized isogeny-class theorem and deformation comparison. Identify the local RZ factor with Drinfeld moduli, and transfer from the auxiliary PEL curve via the open-and-closed component comparison. Apply BZ Theorem 6.7 and the central-twist comparison of §R18.1.1a, checking the exact right-s Frobenius diagram; obtain regular/stable geometry from Corollary 6.8.

**Checks.**

- At maximal division-prime level and sufficiently small tame level the original node charts have thickness one.
- For B/ℚ of discriminant 6 and v = 2, the real invariant is 0 and the local invariant is 1/2, so the hypotheses hold. For M₂(ℚ), the invariant at 2 is 0, so the division-prime hypothesis fails.
- The arithmetic descent uses right s on the adelic factor, separately from the homography action on Ω̂. The order-three norm-component Check of §R18.1.1a distinguishes it from right Π⁻¹.
- The division-prime theorem uses the quotient dualizing ample line and PEL transfer, and uses no ramified bridge determinant comparison.

(Source: [BZ22](#references) Theorem 6.7 and Corollary 6.8, pp.49–50.)

*Needs:* central twist from the BZ datum (§R18.1.1a); [R18.5.7 Arithmetic Drinfeld quotient](#r1857-arithmetic-drinfeld-quotient), [R18.2.1 Quaternionic auxiliary PEL instance](#r1821-quaternionic-auxiliary-pel-instance), [R18.1.3 Canonical quaternionic curve and uniformization](#r1813-canonical-quaternionic-curve-and-uniformization), [R18.1.2 Quaternionic reflex field and dimension](#r1812-quaternionic-reflex-field-and-dimension), [R18.5.13 Quaternionic transfer from basic PEL uniformisation](#r18513-quaternionic-transfer-from-basic-pel-uniformisation), [R18.5.12c Basic PEL uniformisation and its Weil datum](#r18512c-basic-pel-uniformisation-and-its-weil-datum).

### R18.5.16 Rational-field comparison

**Comparison.** For `F=ℚ, a` division quaternion algebra ramified at p and split at infinity, and maximal p-level with sufficiently small tame `U^p`, specialize the uniformisation to BC III Theorem 5.2. Match its left/right actions via the chosen algebra anti-isomorphism and its Frobenius–determinant twist with the BZ convention followed by §R18.1.1a's central correction. The isomorphism also compares the universal special formal `O_D` modules. The split `B=M₂(Q)` modular curve is outside this division-prime assertion.

*Proof route.* Apply the totally real theorem with `F=ℚ`. Identify the invariant-swapped definite algebra and BC’s level component set. Match anti-isomorphism, determinant-valuation descent and universal formal module.

**Checks.**

- For B of discriminant 6 at `v=2`, retain §R18.1.1a's level-7 component quotient: the corrected Frobenius class is 4 rather than 2.
- The split algebra `M₂(ℚ)` has no division-prime special formal module and is excluded.
- Passing between opposite framing arrows reverses quasi-isogeny heights; it does not reverse the central reciprocity cocycle.

(Source: [BC91](#references) Part III Theorem 5.2 and comments, pp.140–142.)

*Needs:* [R18.5.15 Čerednik–Drinfeld uniformisation](#r18515-čerednikdrinfeld-uniformisation); [ModularCurvesPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ModularCurvesPartII/README.md) `§§3.1, 3.14, 8.1`.

### R18.5.16a Eichler orders and right ideal classes

**Definition.** Let F be a number field with ring of integers `O_F` and D a quaternion algebra over F, that is, a central simple F-algebra of dimension four, split or not and definite or not. Orders and maximal orders are the pinned `TauCeti.IntegralOrder.IsOrder` and `TauCeti.IntegralOrder.IsMaximalOrder` with base ring `O_F`, fraction field F and algebra D, and the left order of an `O_F`-submodule M of D is the pinned `Submodule.leftOrder`, `{α∈D : αM⊆M}` (ClassicalArithmeticCompletion §§7.4, 7.20, 7.21). An Eichler order is an `O_F`-order R ⊂ D that is the intersection of two maximal orders, which may coincide. At a finite place v write `O_v`, `𝔭_v=ϖ_vO_v`, `k_v`, `q_v=#k_v`, `D_v=D⊗_F F_v` and `R_v=O_v⊗_{O_F}R`. For e≥0 the standard order of level `𝔭_v^e` is `O₀(𝔭_v^e)={(a b; c d)∈M₂(O_v) : c∈𝔭_v^e}`; its unit group is the level `K₀(𝔭_v^e)` of AutomorphicLFunctionsAndLocalFactors AL.2.2.1, equal to `GL₂(O_v)` at e=0, and `K₁(𝔭_v^e)⊂K₀(𝔭_v^e)` is that section's last-row subgroup, of the matrices with `d≡1 mod 𝔭_v^e`. These are the local levels at which GL2AutomorphicRepresentationsAndTransfer §R17.3.8d forms its Hecke operators. The level of R is the ideal `𝔑=∏_v𝔭_v^{e_v}` for which every split `D_v` has a splitting `j_v:D_v≅M₂(F_v)` with `j_v(R_v)=O₀(𝔭_v^{e_v})`, and `e_v=0` where `D_v` is a division algebra. Put `R̂=∏_vR_v⊂D⊗_F𝔸_{F,f}`; `D_f×=(D⊗_F𝔸_{F,f})×` carries the units topology of AdelicAlgebraicGroups §5.3. For x∈`D_f×` put `I(x)=D∩xR̂` and `Cl(R)=D×\D_f×/R̂×`.

**Theorem.** Item 1 holds over every discrete valuation ring, and the local statements of item 4 over every commutative local ring. The other items hold for every number field F and every quaternion algebra D over it, except where item 8 says otherwise.

1. *Local form.* Let A be a discrete valuation ring with fraction field K and maximal ideal `𝔭=ϖA`, and put `O₀(𝔭^e)={(a b; c d)∈M₂(A) : c∈𝔭^e}` for e≥0; the other items use the case `A=O_v`. For an A-order O in `M₂(K)` the following are equivalent: O is the intersection of two maximal orders; O is `GL₂(K)`-conjugate to some `O₀(𝔭^e)`; O contains a `GL₂(K)`-conjugate of the diagonal subalgebra `A×A`. The exponent e is unique, since the reduced discriminant of `O₀(𝔭^e)` is `𝔭^e`. The two maximal orders are unique as well: for `O₀(𝔭^e)` they are the endomorphism rings of the column lattices `A²` and `A⊕𝔭^e`, the ends of the path of length e in the tree of homothety classes of A-lattices in `K²`, which is the Bruhat–Tits tree when `A=O_v`.
2. *Local–global.* R is Eichler exactly when every `R_v` is: conjugate to `O₀(𝔭_v^{e_v})` where `D_v` splits, and the unique maximal order of `D_v` where it does not. The level is well defined and prime to the discriminant of D, and the reduced discriminant of R is that discriminant times 𝔑.
3. *Completed levels.* `R̂×` is a compact open subgroup of `D_f×` and `R=D∩R̂`. At a split v, `j_v` carries `R_v×` onto `K₀(𝔭_v^{e_v})`. Let `U₁(R)⊂R̂×` be the subgroup of elements whose component at every v with `e_v≥1` lies in `j_v⁻¹(K₁(𝔭_v^{e_v}))`. It is compact open and normal in `R̂×`, and the lower-right entries modulo `𝔭_v^{e_v}` give `R̂×/U₁(R)≅∏_{v|𝔑}(O_v/𝔭_v^{e_v})×≅(O_F/𝔑)×`, by the normality and the quotient of AutomorphicLFunctionsAndLocalFactors AL.2.2.1 at each v dividing 𝔑. For each of the two maximal orders R⁺ whose intersection is R, `[R̂⁺×:R̂×]=∏_{v|𝔑}q_v^{e_v−1}(q_v+1)` and `[R̂⁺×:U₁(R)]=∏_{v|𝔑}q_v^{2e_v−2}(q_v²−1)`. The group `R̂×` depends only on R, whereas `U₁(R)` depends on the fixed splittings `j_v`. For Eichler orders `R′⊂R`, `[R̂×:R̂′×]` is the product of the local indices `[R_v×:R′_v×]` over the finitely many places where `R′_v≠R_v`.
4. *Levels and indices.* Let A be a commutative local ring with maximal ideal 𝔪 and I an ideal of A, and let `K₀(I)={(a b; c d)∈GL₂(A) : c∈I}` and `K₁(I)={γ∈K₀(I) : d−1∈I}` be the preimages under reduction modulo I of the upper-triangular subgroup `TauCeti.GL2Borel` of `GL₂(A/I)` and of the kernel of its lower-right diagonal character, the second component of `TauCeti.GL2Borel.diag`. These are the entry conditions of AutomorphicLFunctionsAndLocalFactors AL.2.2.1, whose groups are the case `A=O_v`, `I=𝔭_v^e`: `K₀(𝔭_v^e)=O₀(𝔭_v^e)×` and `K₁(𝔭_v^e)`, with `K₁(𝔭_v^e)` normal in `K₀(𝔭_v^e)` and quotient `(O_v/𝔭_v^e)×` there. The statements below differ from AL.2.2.1's only in holding over every commutative local ring A and every ideal I.
   - *Reduction.* The bottom row modulo I, `γ↦(0,1)γ mod I`, identifies the right cosets `K₁(I)\GL₂(A)` with the unimodular rows of `(A/I)²`, the pairs generating the unit ideal, and `K₀(I)\GL₂(A)` with the projective line `ℙ¹(A/I)`, the unimodular rows modulo `(A/I)×`. Over every commutative ring, γ and γ′ lie in one right coset of `K₀(I)` exactly when their bottom rows agree modulo I up to a unit of `A/I`.
   - *Indices.* If I≠A and `A/I` is finite, with `q=#(A/𝔪)`, then `q·[GL₂(A):K₀(I)]=#(A/I)·(q+1)` and `q²·[GL₂(A):K₁(I)]=#(A/I)²·(q²−1)`. For a discrete valuation ring with finite residue field and e≥1, where `#(O_v/𝔭_v^e)=q_v^e`, this gives `[GL₂(O_v):K₀(𝔭_v^e)]=q_v^{e−1}(q_v+1)`, `[GL₂(O_v):K₁(𝔭_v^e)]=q_v^{2e−2}(q_v²−1)` and `[K₀(𝔭_v^e):K₁(𝔭_v^e)]=q_v^{e−1}(q_v−1)`, the order of AL.2.2.1's quotient `(O_v/𝔭_v^e)×`.
   - *Lattices.* `[M₂(O_v):O₀(𝔭_v^e)]=q_v^e` as additive groups. For e≥1, `γ↦γ(O_v⊕𝔭_v^e)` identifies `GL₂(O_v)/K₀(𝔭_v^e)` with the sublattices `L⊂O_v²` whose quotient is isomorphic to `O_v/𝔭_v^e`, so there are `q_v^{e−1}(q_v+1)` of them.
5. *Adjacent order.* Let r be a split place with `e_r=0` and n∈`D_f×` equal to 1 away from r with `j_r(n_r)=(0 1; ϖ_r 0)`. Then `R′=D∩(R̂∩nR̂n⁻¹)` is an Eichler order of level `𝔑𝔭_r` that agrees with R away from r, with `j_r(R′_r)=O₀(𝔭_r)`. The element n normalizes `R̂′`, `n_r²=ϖ_r` is central, and `[R_r×:R′_r×]=q_r+1`.
6. *Ideal classes.* `I(x)` is a locally principal right fractional R-ideal with completions `x_vR_v`, and `x↦I(x)` identifies `Cl(R)` with the locally principal right fractional R-ideals modulo left multiplication by `D×`, by ClassicalArithmeticCompletion §§7.72 and 7.78 for B=D and Λ=R, whose unit group contains the full archimedean factors. Further `I(γxu)=γI(x)` for γ∈`D×`, u∈`R̂×`, and right multiplication by a central idele z replaces `I(x)` by `𝔞(z)I(x)`, where `𝔞(z)` is the fractional `O_F`-ideal of z. The set `Cl(R)` is finite by AdelicAlgebraicGroups §5.3, *quaternion-class-sets*.
7. *Left orders and stabilizers.* The right order of `I(x)` is R, and its left order, `Submodule.leftOrder` of `I(x)` as an `O_F`-submodule of D, is `D∩xR̂x⁻¹`, an Eichler order of level 𝔑. Its unit group `D×∩xR̂×x⁻¹` is the stabilizer of AdelicAlgebraicGroups §5.3 at `U=R̂×`, and conjugation by `x⁻¹` carries it onto the stabilizer `Γ_x=R̂×∩x⁻¹D×x` used by the evaluation of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b. Its intersection with `F×` is `O_F×`.
8. *Definite weights.* If F is totally real and D is totally definite, then D is a division algebra, since it embeds in `D⊗_{F,σ}ℝ≅ℍ`. The reduced norm of every element of `D×` is totally positive (AdelicAlgebraicGroups §4.6, *quaternion-norm-images*). The weight `w(x)=[(D∩xR̂x⁻¹)×:O_F×]` is finite by AdelicAlgebraicGroups §5.3, *definite-quaternion-stabilizers*, and depends only on the class of x. Over `ℚ`, `w(x)` is half the order of the unit group of the left order.

*Proof route.* For item 1, A is a principal ideal domain, so every maximal A-order in `M₂(K)` is conjugate to `M₂(A)` and is `End(L)` for a column lattice L. Put the two maximal orders in elementary-divisor position: they are `End(L)` and `End(L′)` with `L=Ae₁⊕Ae₂` and `L′=𝔭^ae₁⊕𝔭^{a+e}e₂`, and the intersection is conjugate to `O₀(𝔭^e)`. If O contains the diagonal idempotents `e₁₁` and `e₂₂`, then `e₁₁Oe₁₁=Ae₁₁` and `e₂₂Oe₂₂=Ae₂₂` because elements of an order are integral and A is integrally closed. So `O=(A 𝔭^b; 𝔭^a A)` for integers a and b, closure under products forces a+b≥0, and conjugation by `diag(1,ϖ^b)` carries O onto `O₀(𝔭^{a+b})`. The maximal orders containing `O₀(𝔭^e)` are the `End(A⊕𝔭^c)=(A 𝔭^{−c}; 𝔭^c A)` with 0≤c≤e. Two of them, with parameters c≤d, meet in `(A 𝔭^{−c}; 𝔭^d A)`, which is `O₀(𝔭^e)` only for c=0 and d=e; this recovers the pair as the two ends of the path of length e. These steps use only that A is a principal ideal domain, so neither completeness nor a finite residue field is needed. Being Eichler is a local property by the local–global dictionary for lattices (ClassicalArithmeticCompletion §§7.55, 7.72). For item 4, the bottom row of an invertible matrix generates the unit ideal. If the bottom rows of γ and γ′ agree modulo I up to a unit λ, the bottom row of `γ′γ⁻¹` is `λ(0,1)` modulo I; conversely the lower-right entry of an element of `K₀(I)` is a unit modulo I, because its determinant is congruent to ad, and the same computation with λ=1 describes `K₁(I)`. Over a local ring a unimodular row of `(A/I)²` lifts to a row (x,y) of `A²` with x or y a unit, which is the bottom row of `(1 0; x y)` or of `(0 −1; x y)`, and units of `A/I` lift to units of A; this gives the surjectivity of both reductions. The ring `A/I` is local with maximal ideal `𝔪/I` of index q, so the unimodular rows are the pairs not both in `𝔪/I`, of which there are `#(A/I)²(1−q⁻²)`, and `#(A/I)×=#(A/I)(1−q⁻¹)`. The lattice index is read off the lower-left entry. `GL₂(O_v)` acts transitively on the sublattices with cyclic quotient `O_v/𝔭_v^e`, with stabilizer `K₀(𝔭_v^e)` at `O_v⊕𝔭_v^e`, so orbit–stabilizer and the unit index count them. Item 3 is assembled from the local statements of item 4 and from AL.2.2.1's normality and quotient at each v dividing 𝔑: `R̂×` and `U₁(R)` contain the product of the unit groups of the completions of a maximal order at almost all places, and conjugation by `diag(1,ϖ_v^{e_v})` carries `End(O_v⊕𝔭_v^{e_v})` onto `M₂(O_v)` and `O₀(𝔭_v^{e_v})` onto its transpose, so both maximal orders above `R_v` give the same local index. Item 5 is the matrix identity `n_rM₂(O_r)n_r⁻¹∩M₂(O_r)=O₀(𝔭_r)` together with `n_rO₀(𝔭_r)n_r⁻¹=O₀(𝔭_r)`. For items 6 and 7 compute completions: the left order of `I(x)` has completions `x_vR_vx_v⁻¹`, and `γI(x)=I(x)` exactly when `x⁻¹γx∈R̂×`.

**Checks.**

- In `M₂(ℤ_p)` the order `ℤ_p+pM₂(ℤ_p)` has index `p³`, like `O₀(p³)`. Every element is congruent to a scalar modulo `pM₂(ℤ_p)`, so its only idempotents are 0 and 1, whereas every Eichler order contains a conjugate of the diagonal idempotents. It is not Eichler, and a level read off from the index alone would misclassify it.
- Over the discrete valuation ring `ℤ_(2)`, which is not complete, `O₀(4)` lies in exactly three maximal orders, `End(A⊕𝔭^c)` for c=0,1,2. The pair with c∈{0,1} meets in `O₀(2)`, the pair with c∈{1,2} meets in `(A 𝔭⁻¹; 𝔭² A)`, which is conjugate to `O₀(2)`, and only the pair with c∈{0,2} meets in `O₀(4)`. Taking any two maximal orders above the order, or reading the level off the number of vertices (three) rather than the path length (two), gives the wrong pair or the wrong level.
- For Hamilton's algebra over `ℚ`, ramified at `{2,∞}`, the Hurwitz order is maximal, `Cl` has one element, the unit group has order 24 and the weight is 12. Its Eichler suborder of level 3 again has one class, now with a unit group of order 6 and weight 3: the 24 Hurwitz units act on `ℙ¹(𝔽₃)` through `SL₂(𝔽₃)`, transitively, with point stabilizers of order 6. The masses `1/12` and `1/3` differ by the factor `3+1` of Eichler's mass formula.
- For the rational algebra ramified at `{37,∞}` and a maximal order there are three right ideal classes but only two isomorphism classes of left orders. The class set is not the type set, and stabilizers belong to classes.
- Over a real quadratic F, `O_F×` lies in every left-order unit group and has positive rank, so `w` must be an index over `O_F×`; the order of the unit group modulo `{±1}` is infinite.
- At e=1 the index of item 4 is `q_v+1`; the additive index `q_v` of `O₀(𝔭_v)` in `M₂(O_v)` is a different number.
- Over `ℤ_2` at e=2 the projective line `ℙ¹(ℤ/4)` has six points, the four `(1:t)` together with `(0:1)` and `(2:1)`, so `[GL₂(ℤ_2):K₀(4)]=6=2·3`. The twelve unimodular rows of `(ℤ/4)²` give `[GL₂(ℤ_2):K₁(4)]=12`, so `[K₀(4):K₁(4)]=12/6=2`, the order of AL.2.2.1's quotient `(ℤ/4)×`. Counting `ℙ¹(O_v/𝔭_v^e)` as `q_v^e+1` points, as for a field with `q_v^e` elements, gives five.
- The bottom row is an invariant of right cosets, not of left cosets: for `w=(0 −1; 1 0)`, with bottom row (1,0), and `k=(1 1; 0 1)∈K₁(I)`, the product `wk=(0 −1; 1 1)` has bottom row (1,1). So `γK₁(I)↦` bottom row is not well defined, while `K₁(I)γ↦` bottom row is.
- The level `U₁(R)` depends on the splittings: conjugation by `(0 1; ϖ_v^e 0)`, which normalizes `O₀(𝔭_v^e)`, carries `(a b; c d)` to `(d cϖ_v^{−e}; ϖ_v^eb a)`, so it exchanges the condition `d≡1` with `a≡1` and does not preserve `K₁(𝔭_v^e)`, whereas it preserves `K₀(𝔭_v^e)`.

(Source: [Voi21](#references) Definition 23.4.1 and Proposition 23.4.3, pp.382–383, stated for complete discrete valuation rings, whose proof uses only that the base is a principal ideal domain, and Corollary 10.5.5 for the maximal orders of `M₂(K)` over such a base, for item 1 over every discrete valuation ring; 23.4.11–23.4.14, p.384; 23.4.19, p.385; Lemma 26.4.1, pp.438–439; 26.4.3, pp.439–440, for the projective line of a commutative ring and `#ℙ¹(O_v/𝔭_v^e)=q_v^e+q_v^{e−1}`; Lemma 26.6.7, p.446; Lemma 27.6.8, p.469. The last-row reduction and the index of `K₁(I)` over a local ring are proved from the definitions.)

*Needs:* [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md#74-orders-in-finite-dimensional-algebras) `§§7.4, 7.20, 7.21, 7.55, 7.72, 7.78`; [AdelicAlgebraicGroups §5.3](../AdelicAlgebraicGroups/README.md#53-definite-quaternion-groups), *quaternion-class-sets* and *definite-quaternion-stabilizers*, and [§4.6](../AdelicAlgebraicGroups/README.md#46-compact-abelian-quotients-and-quaternion-norms), *quaternion-norm-images*; AutomorphicLFunctionsAndLocalFactors AL.2.2.1, for the levels `K₀(𝔭_v^e)`, `K₁(𝔭_v^e)` with their normality and lower-right quotient; [GL2AutomorphicRepresentationsAndTransfer §§R16.1.3, R17.3.8b, R17.3.8d](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738b-quaternionic-level-forms-evaluation-and-norms); Tau Ceti `TauCeti.IntegralOrder.IsMaximalOrder`, `Submodule.leftOrder`, `TauCeti.GL2Borel`, `TauCeti.GL2Borel.diag`; Mathlib `IsDiscreteValuationRing`, `IsLocalRing.ResidueField`, `Matrix.GeneralLinearGroup.map`, `QuotientGroup.rightRel`, `IsCoprime`, `IsDedekindDomain.FiniteAdeleRing`, `DoubleCoset.Quotient`.

### R18.5.16b Class-set refinement fibres

**Theorem.** Let G be a group, Γ ≤ G a subgroup and U′ ≤ U ≤ G subgroups. The statement is purely group-theoretic: the groups carry no topology and need not be finite. For x∈G put `Γ_x=U∩x⁻¹Γx`, which acts on the left cosets `U/U′` by left multiplication. The refinement map `Γ\G/U′→Γ\G/U`, `ΓgU′↦ΓgU`, is surjective, and `Γ_xuU′↦ΓxuU′` is a well-defined bijection from the orbit set `Γ_x\U/U′` onto its fibre over `ΓxU`. Consequently:

1. If `Γ\G/U` and `[U:U′]` are finite, then `#(Γ\G/U′)=Σ_{ΓxU∈Γ\G/U}#(Γ_x\U/U′)`, for any choice of representatives x.
2. If each `Γ_x` acts trivially on `U/U′`, that is, lies in `⋂_{u∈U}uU′u⁻¹`, the largest normal subgroup of U contained in U′, then `#(Γ\G/U′)=[U:U′]·#(Γ\G/U)`, an infinite cardinal or index being read as zero.

For a quaternion algebra D over a number field, `G=D_f×`, `Γ=D×` and open levels `U′⊂U`, the double-coset spaces are the class sets `Cl(U′)` and `Cl(U)` of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b, finite for every open level, and `Γ_x` is the stabilizer of its evaluation at x. The formulas then compute `#Cl(U′)` from `Cl(U)`, the finite local quotient `U/U′` and the action of the global stabilizers on it; for `U=R̂×` and `U′=R̂′×` with `R′⊂R` an Eichler order of level `𝔑𝔭_v^e` and `e_v=0`, `[U:U′]=q_v^{e−1}(q_v+1)` by §R18.5.16a, item 4.

Its API:

- *Surjectivity and finiteness.* The refinement map is surjective (Tau Ceti `DoubleCoset.quotientMapOfLERight_surjective`). Every fibre is a quotient of `U/U′`, so it is finite whenever `[U:U′]` is; no finiteness of `Γ_x` is needed.
- *Representatives.* For γ∈Γ and u∈U the stabilizer at `γxu` is `u⁻¹Γ_xu`, and the bijections at x and at `γxu` are related by the map `u′U′↦uu′U′` of `U/U′`, which carries the action of `u⁻¹Γ_xu` to that of `Γ_x`.
- *Transitivity.* For `U″≤U′≤U` the bijections are compatible with the projection `U/U″→U/U′` and with the composite of refinement maps (Tau Ceti `DoubleCoset.quotientMapOfLERight_trans`).
- *Normal refinements.* When U′ is normal in U the orbit set is a group quotient: the fibre over `ΓxU` is `(U/U′)/π(Γ_x)`, with π the projection `U→U/U′`.
- *Exact index.* When `[U:U′]` is finite, the fibre over `ΓxU` has `[U:U′]` elements exactly when `Γ_x` acts trivially on `U/U′`; otherwise it has fewer.

*Proof route.* Inversion carries `Γ\G/U` bijectively onto `U\G/Γ` (Tau Ceti `DoubleCoset.doubleCoset_inv`), and `TauCeti.preimage_orbit_eq_doubleCoset` identifies `U\G/Γ` with the U-orbits on `G/Γ`, so that the refinement map becomes the map from U′-orbits to U-orbits. The stabilizer of `x⁻¹Γ` in U is `Γ_x`, and Tau Ceti `TauCeti.stabilizerOrbitRelQuotientEquivOrbitRelMapFiber` identifies the fibre with `Γ_x\U/U′`; under inversion its coset map becomes `Γ_xuU′↦ΓxuU′`. Item 1 sums the fibre cardinalities over the finitely many classes, and item 2 is `TauCeti.card_fiber_orbitRel_map_of_stabilizer_le_normalCore` in every fibre.

**Checks.**

- At `U′=U` every fibre is one point. For Γ trivial every `Γ_x` is trivial, and `#(G/U′)=[U:U′]·#(G/U)`.
- In the symmetric group `S₃` let t be a transposition, `Γ=U′=⟨t⟩` and `U=S₃`. There is one class at U, and Γ fixes the coset `U′` and exchanges the other two cosets, because a transposition is its own centralizer in `S₃`; so `Γ\S₃/U′` has two elements, while `[U:U′]=3`. With `U′` the alternating group `A₃` instead, which is normal, the image of Γ is all of `U/U′≅C₂` and `Γ\S₃/A₃` has one element; with `Γ=U′=A₃` every stabilizer lies in the normal core `A₃` and there are `2=[S₃:A₃]·1` classes.
- For `D=M₂(ℚ)`, `U=GL₂(Ẑ)` and `U′` the elements of U whose component at a prime ℓ lies in `K₀(ℓ)`, the class set `Cl(U)` is one point with `Γ_1=GL₂(ℤ)`, which is infinite. It acts on `U/U′≅GL₂(ℤ_ℓ)/K₀(ℓ)`, a set of `ℓ+1` elements, through its reduction modulo ℓ, transitively since `SL₂(ℤ)` surjects onto `SL₂(𝔽_ℓ)`; so `Cl(U′)` is one point. The fibre is finite because `U/U′` is, not because `Γ_1` is.
- At the Hurwitz level U of Hamilton's algebra over `ℚ`, with U′ the unit group of the Eichler order of level 3, `[U:U′]=4` and `Γ_1` is the group of 24 Hurwitz units, which acts transitively on `U/U′`; so `Cl(U′)` has one element (§R18.5.16a Checks). The product formula of item 2 does not apply, since the Hurwitz units do not lie in the normal core of U′.

(Source: the decomposition of a double coset `ΓxU` into `Γ`–`U′` double cosets, which is the double-coset form of the orbit-fibre equivalence for a group action in Tau Ceti `TauCeti.GroupTheory.DoubleCoset.Fiber`; [Voi21](#references) 26.4.3, pp.439–440, for the count of `ℙ¹(O_v/𝔭_v^e)` used in the quaternionic checks.)

*Needs:* Tau Ceti `DoubleCoset.quotientMapOfLERight`, `DoubleCoset.quotientMapOfLERight_surjective`, `DoubleCoset.quotientMapOfLERight_trans`, `DoubleCoset.doubleCoset_inv`, `TauCeti.preimage_orbit_eq_doubleCoset`, `TauCeti.stabilizerOrbitRelQuotientEquivOrbitRelMapFiber`, `TauCeti.card_fiber_orbitRel_map_of_stabilizer_le_normalCore`; Mathlib `DoubleCoset.Quotient`, `DoubleCoset.mk`, `MulAction.orbitRel.Quotient`, `MulAut.conj`, `Subgroup.subgroupOf`, `Subgroup.normalCore`, `Subgroup.relIndex`; [R18.5.16a Eichler orders and right ideal classes](#r18516a-eichler-orders-and-right-ideal-classes) and [GL2AutomorphicRepresentationsAndTransfer §R17.3.8b](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738b-quaternionic-level-forms-evaluation-and-norms) for the quaternionic application.

### R18.5.16c Neighbour ideals and Brandt matrices

**Definition.** Let R be an Eichler order of level 𝔑 in a quaternion algebra D over a number field F (§R18.5.16a), and v a finite place where `D_v` splits and which does not divide 𝔑, so that `j_v(R_v)=M₂(O_v)`. For a locally principal right fractional R-ideal I, a v-neighbour of I is a right R-ideal J⊂I with `J_w=I_w` for w≠v and `I_v/J_v` a simple right `R_v`-module; equivalently `ϖ_vI_v⊊J_v⊊I_v`, and then `nrd(J)=𝔭_v·nrd(I)`. For representatives `I_1,…,I_h` of `Cl(R)` the Brandt matrix `B(v)` has entries `B(v)_{ij}=#{v-neighbours J of I_i with [J]=[I_j]}`; on functions on `Cl(R)` it acts by `(B(v)f)([I])=Σ_J f([J])`, the sum over the v-neighbours of I. Let `s_v` be the permutation `[I]↦[𝔭_vI]` of `Cl(R)`, which is right multiplication by the central idele `ϖ_v`.

**Theorem.**

1. The v-neighbours of `I(x)` are the ideals `I(xy)` for the cosets `yR̂×⊂R̂×η_vR̂×`, where `η_v` is `j_v⁻¹(diag(ϖ_v,1))` at v and 1 elsewhere. Distinct cosets give distinct neighbours, and there are `q_v+1` of them, in bijection with `ℙ¹(k_v)` and with the sublattices `L⊂O_v²` with `O_v²/L≅k_v` (the case e=1 of §R18.5.16a, item 4). Every v-neighbour is locally principal.
2. `B(v)` does not depend on the representatives or on `j_v`, has nonnegative integer entries, and each of its rows sums to `q_v+1`. On functions it is `f↦(x↦Σ_{y∈R̂×η_vR̂×/R̂×}f(xy))`. In the opposite-ring convention of GL2AutomorphicRepresentationsAndTransfer §R17.3.8d, with `U=R̂×` and trivial coefficients, this is the operator of the inverse double coset, `[Uη_v⁻¹U]=S_v⁻¹T_v` by the inversion formula there.
3. For distinct such places v and w, `B(v)B(w)=B(w)B(v)`, and every `B(v)` commutes with `f↦f∘s_w`.
4. *Weighted symmetry.* Let F be totally real, D totally definite and `w_i=w(I_i)` the weights of §R18.5.16a. Then `w_j·B(v)_{ij}=w_i·B(v)_{j,s_v(i)}`. Equivalently, for the pairing `⟨f,g⟩=Σ_if(I_i)g(I_i)/w_i`, the adjoint of `B(v)` is `f↦B(v)(f∘s_v⁻¹)`. In particular `B(v)` is self-adjoint when `𝔭_v` is principal, so always over `ℚ`.

*Proof route.* Right multiplication by `x_v⁻¹` reduces item 1 to `R_v=M₂(O_v)`. There the right ideals strictly between `ϖ_vM₂(O_v)` and `M₂(O_v)` consist of the matrices whose columns reduce into a fixed line of `k_v²`. Each is `βM₂(O_v)` with β in the double coset of `diag(ϖ_v,1)`, and the line determines the coset `βGL₂(O_v)`. A neighbour is glued from this local datum by ClassicalArithmeticCompletion §7.72. Representative independence and commutation follow from GL2AutomorphicRepresentationsAndTransfer §R17.3.8d after inversion, which is an anti-isomorphism of Hecke rings; `s_w` commutes with neighbour formation because central ideals commute with all lattices. For item 4 count the pairs (I,J), with J a v-neighbour of I, up to left multiplication by `D×`, weighting each pair by the reciprocal of the index of `O_F×` in its stabilizer. Fixing I in class i, the pairs are the orbits of the finite group `leftOrder(I_i)×/O_F×` on the `B(v)_{ij}` neighbours, of total weight `B(v)_{ij}/w_i`. Fixing J in class j, `I↦𝔭_vI` matches the ideals of which J is a v-neighbour with the v-neighbours of J in class `s_v(i)`, of total weight `B(v)_{j,s_v(i)}/w_j`.

**Checks.**

- On constant functions `B(v)` acts by `q_v+1`, with repeated classes counted. Merging neighbours in the same class would give a smaller eigenvalue.
- For the rational algebra ramified at `{23,∞}` with a maximal order there are three classes, with weights 2, 1 and 3, and `B(2)` in the row convention above is `((1,2,0),(1,1,1),(0,3,0))`. Its rows sum to 3, `B(2)·diag(2,1,3)` is symmetric and `diag(2,1,3)·B(2)` is not, so the weights act on the column side.
- Over `F=ℚ(√10)` with `D=(−1,−1)_F`, which is ramified exactly at the two real places, the prime `𝔭₂` above 2 is not principal. A v-neighbour of `I_i` in its own class would be `γI_i` with `nrd(γ)O_F=𝔭₂`. So every diagonal entry of `B(𝔭₂)` vanishes. For the maximal order of [Voi21](#references) Example 41.3.16, `𝔭₂O=(1+i)O`, and `s_{𝔭₂}` is the identity, so `B(𝔭₂)` is self-adjoint although `𝔭₂` is not principal: principality is sufficient for self-adjointness, not necessary. There are four classes and `B(𝔭₂)=((0,0,0,3),(0,0,2,1),(0,3,0,0),(1,2,0,0))`, the transpose of Voight's matrix; its rows sum to 3, item 4 with `s_{𝔭₂}` the identity forces weights proportional to (12,2,3,4), and Eichler's mass formula for a maximal order in a totally definite algebra ramified at no finite place, `Σ_i1/w_i=2^{1−[F:ℚ]}|ζ_F(−1)|h_F=2⁻¹·(7/6)·2=7/6` with `ζ_F(−1)=7/6` and `h_F=2`, fixes them at (12,2,3,4). The proportional weights (24,4,6,8) also satisfy item 4 but give mass 7/12.
- Over a real quadratic F, dividing the left-order unit groups only by `{±1}` gives infinite weights; item 4 uses the index over `O_F×`.

(Source: [Voi21](#references) 41.2.2 and Definition 41.2.4, pp.767–768; Definition 41.2.12, p.769; Proposition 41.3.1, p.770; 41.3.4, p.771; 41.4.1 and Proposition 41.4.3, pp.773–774; Examples 41.1.2 and 41.1.11, pp.764 and 766, and 41.3.16, p.773; Main Theorem 26.1.5 with (26.1.8), for the mass. Voight indexes the columns by the ideal whose subideals are counted, so his matrices are the transposes of `B(v)`.)

*Needs:* [R18.5.16a Eichler orders and right ideal classes](#r18516a-eichler-orders-and-right-ideal-classes); [GL2AutomorphicRepresentationsAndTransfer §R17.3.8d](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738d-hecke-operators-on-quaternionic-forms); [AdelicAlgebraicGroups §5.3](../AdelicAlgebraicGroups/README.md#53-definite-quaternion-groups), *definite-quaternion-stabilizers*; [ClassicalArithmeticCompletion §7.72](../ClassicalArithmeticCompletion/README.md#772-ideles-and-lattice-gluing-for-an-arithmetic-order).

### R18.5.17 Quaternionic dual graph identification

**Comparison.** At small maximal division-prime level, the geometric special-fibre dual graph is the finite disjoint union of `Γ_g\T_K` corresponding to the arithmetic quotient components. Vertices index rational components and edges index nodes, with loops and repeated edges retained in the quotient graph. The graph carries the Frobenius permutation induced by the right-s descent of §§R18.1.1a and R18.5.15, and Hecke/level maps are the transported adelic correspondences on vertex/edge orbits.

Tame level sufficiently small for free local charts; generic dual multigraph supplied by StableReduction.

*Proof route.* Read the quotient’s local semistable charts and index its components and intersections. Apply the generic normalization/dual-graph API with branch incidence, including loops. Transport descent, Hecke and level correspondences through uniformisation.

**Checks.**

- The discriminant-6, level-7 example of §R18.1.1a has the order-three component permutation induced by right s; right `Π⁻¹` gives its inverse.
- A loop contributes a node with two branches on the same component and remains an edge of the dual multigraph.
- Two distinct nodes between the same two components remain two distinct edges; collapsing them changes cycle homology.

(Source: [BC91](#references) Part III §5.4, pp.144–146 (graph); with the general monodromy theorem in Layer 4; [YZ18](#references) §8.3, ‘Multiplicity function: the superspecial case’, pp.619–620.)

*Needs:* [R18.5.15 Čerednik–Drinfeld uniformisation](#r18515-čerednikdrinfeld-uniformisation), [R18.5.3 Standard Drinfeld formal model](#r1853-standard-drinfeld-formal-model); Tau Ceti roadmap [StableReduction, layer 1 nodes normalization and dual graphs](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-1-nodes-normalization-and-dual-graphs).

### R18.5.17a Definite class-set graph at a split prime

**Construction and comparison**. Let F be any totally real number field, D/F totally definite, R an Eichler order of level prime to a finite split place r, and `U=R̂×`, with `U_r=GL₂(O_r)` under the fixed splitting. Take n trivial away from r and `n_r=[[0,1],[π_r,0]]`, and put `R′=D ∩ (R̂ ∩ nR̂n⁻¹)`. Thus R′ agrees with R away from r and is the adjacent Iwahori order at r. Use the right ideal class sets `Cl(R)=D×\D_f×/R̂×` and `Cl(R′)` of §R18.5.16a, R′ being the adjacent Eichler order of item 5 there, with endpoint maps `a([x])=[x]` and `b([x])=[xn]`.

The tree comparison uses `V_r=Cl(R)/F_r×` and `E_r=Cl(R′)/F_r×`, where the local centre acts through its central ideles. Its uniformizer acts by the ideal class of r; this quotient need not be omitted over F. On these quotients n gives edge reversal, since `n²` is a local central uniformizer. With the away-r component indices of AdelicAlgebraicGroups §4.4, identify the resulting weighted dart graph with `⊔_g Γ_g\T_r`, where `Γ_g` is the image of `D× ∩ gU^r g⁻¹` in `PGL₂(F_r)`. Endpoint maps and reversal are part of the identification. A single `Γ_g\T_r` corresponds to its component; strong approximation for D¹ at r does not collapse the reduced-norm component indices of D×.

Use the order of the finite effective vertex or directed-edge stabilizer as its weight. Over `F=ℚ` this is `|R_x×|/2` or `|R′_x×|/2`, respectively. Over general F divide out the actual rational scalar stabilizer before taking the order; the raw order-unit group can be infinite. Keep loops, parallel edges and the reversal of darts. For the geometric dual graph of §R18.5.17 retain its determinant-parity subgroup and component cover; for the shared bipartite graph interface use the two vertex copies and the maps a,b. A reversed edge at a coarse quotient is treated by §R18.5.14's deletion convention, rather than counted as an ordinary loop.

The integral Brandt matrices of §R18.5.16c on free vertex and edge divisor modules, dual to the function operators of §R18.3.6, give NeronModelsAndSemistableAbelianVarieties Layer 4's `HeckeFamily`. Index the operators by split places where R is maximal: away from r use the `T_v,S_v` double cosets of §R18.3.6 on both class sets. At the exceptional place r use vertex adjacency `T_r` and the edge Iwahori operator `U_r`, which counts successor darts without immediate reversal, with orbit multiplicities. On the r-central quotient its incidence identities are `a_* U_r=q_r b_*` and `b_* U_r=T_r b_*−a_*`; hence it preserves the common kernel of the endpoint maps. Prove commutation, equivariance of both incidence maps away from r, and compatibility with the weighted Gram map and inverse-coset adjoints. Transport these actions through the tree comparison, retaining central `S_v` operators. This target follows the class-set graph interface of the Imperial College London FLT project.

*Proof route.* Use the completed-lattice and ideal-class dictionary and the adjacent-order computation of §R18.5.16a, and identify the fibres of the endpoint map a with the orbits of the vertex stabilizers on `ℙ¹(k_r)` by the refinement-fibre bijection of §R18.5.16b. The stabilizers of a vertex and an ordered adjacent pair in `GL₂(F_r)` are `F_r×GL₂(O_r)` and `F_r×U′_r`. Apply the S-arithmetic decomposition of AdelicAlgebraicGroups §4.4 and its D¹ strong approximation theorem, retaining the norm fibres. Orbit–stabilizer gives the weights and local neighbour multiplicities. The shared finite Hecke operators give the Brandt matrices and incidence identities. Relate these arithmetic weights to geometric node thickness only through the quotient-chart hypotheses of §R18.5.14.

**Checks.**

- Over `ℚ`, a principal r makes its local central idele trivial on both ordinary class sets. The Hurwitz maximal order has 24 units and effective weight 12, rather than 24.
- At a split r with trivial coefficients, the Brandt operator on constant functions is multiplication by `q_r+1`, even when several neighbours have the same class. Replacing the multigraph by a simple graph loses this multiplicity.
- For a real quadratic F, `O_F×` has positive rank: dividing `R_x×` only by `{±1}` does not produce a finite stabilizer. The effective central quotient does.
- In the rational standard Shimura-curve case the parity-preserving quotient has two vertex copies, as in [Zha14] (3.14)–(3.17). The one-copy class-set correspondence is not already that special-fibre graph.

(Source: [Zha14](#references) §3.4, pp.208–209, (3.14)–(3.17); [BC91](#references) Part III §5.4, pp.144–146; the general-field comparison is the displayed local stabilizer calculation and AdelicAlgebraicGroups §4.4.)

*Needs:* [R18.5.16a Eichler orders and right ideal classes](#r18516a-eichler-orders-and-right-ideal-classes), [R18.5.16b Class-set refinement fibres](#r18516b-class-set-refinement-fibres), [R18.5.16c Neighbour ideals and Brandt matrices](#r18516c-neighbour-ideals-and-brandt-matrices); [GL2AutomorphicRepresentationsAndTransfer §R17.3.8d](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738d-hecke-operators-on-quaternionic-forms) for the Hecke operators; [AdelicAlgebraicGroups §4.4](../AdelicAlgebraicGroups/README.md#44-double-cosets-and-level-topology) and [AdelicAlgebraicGroups §4.2](../AdelicAlgebraicGroups/README.md#42-strong-approximation-and-arithmetic-closures); [GL2AutomorphicRepresentationsAndTransfer §R17.1.5](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1715-swapped-quaternion-invariants-in-arithmetic-applications); [NeronModelsAndSemistableAbelianVarieties Layer 4](../NeronModelsAndSemistableAbelianVarieties/README.md#layer-4-picard-schemes-of-semistable-curves-and-the-monodromy-pairing), [§4.2](../NeronModelsAndSemistableAbelianVarieties/README.md#42-characters-are-integral-graph-cycles) for the weighted graph and `HeckeFamily`; [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization); [R18.5.14 Kurihara graph with lengths for arithmetic quotients](#r18514-kurihara-graph-with-lengths-for-arithmetic-quotients).

### R18.5.18 Quaternionic character lattice and monodromy

**Comparison.** For the Jacobian of a small-level semistable uniformized curve, identify the toric character lattice with `H₁(Γ_g\T_K, ℤ)`, compatibly with Hecke and the right-s descent of §R18.5.17. Under the generic semistable-Jacobian monodromy theorem the pairing is the oriented cycle edge pairing `Σ_e` thickness(e) `a_e` `b_e`. At the unramified regular maximal-level model thickness is 1. Its cokernel presents the geometric component group using the dual lattice; Frobenius descent determines the arithmetic group.

Generic semistable Jacobian/Néron and graph monodromy theorem supplied; connected component handled separately.

*Proof route.* Apply the supplied character-lattice theorem to the identified nodal graph. Compute all edge lengths from `xy=π` charts. Transport Hecke/Frobenius action and distinguish geometric component-group cokernel from its descended points.

**Checks.**

- A graph consisting of one loop of thickness one has character lattice `ℤ` and cycle pairing `(a,b)↦ab`.
- A tree has zero cycle homology and hence zero toric character lattice; counting all edges without the cycle condition gives a wrong rank.
- On the order-three component quotient of §R18.1.1a, Frobenius must transport character lattices by the corrected right-s permutation before arithmetic invariants are taken.

(Source: [BC91](#references) Part III §5.4, pp.144–146 (graph); with the general monodromy theorem in Layer 4.)

*Needs:* [R18.5.17 Quaternionic dual graph identification](#r18517-quaternionic-dual-graph-identification); [NeronModelsAndSemistableAbelianVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md) `Layer 4`; [WeightsInEtaleCohomology](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/WeightsInEtaleCohomology/README.md) `R34.3, Proper specialization over an arithmetic trait`; Tau Ceti roadmap [StableReduction, layer 6 numerical types and picard torsion](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-6-numerical-types-and-picard-torsion).

**Torsion realization**. Let X/F be a smooth proper quaternionic Shimura curve with sufficiently small tame level and maximal level at two distinct finite division places `r₁,r₂` of B. Let `J=Pic⁰(X/F)`, and let ℓ be a rational prime different from both residue characteristics. At each rᵢ assume the semistable uniformisation hypotheses of §R18.5.15, and use the exchanged definite algebra supplied by GL2AutomorphicRepresentationsAndTransfer §R17.1.5. Construct `TwoPlaceSemistableTorsionDatum` satisfying `TwoPlaceSemistableTorsionLaws` from NeronModelsAndSemistableAbelianVarieties §4.14 on the single global module `T=J[ℓ](F̄)`, with its continuous Galois action and commuting Hecke action. Use the integral Hecke ring in `End_F(J)` generated by the shared good-place presentation of §R18.3.15 and the distinguished bad-place correspondences `t_r₁,t_r₂`; its actions on the lattices, component groups and T all come from these same endomorphisms. For a finite S containing all bad-reduction places and all places above ℓ, use the actual integral Frobenius polynomials `P_v` of the good fibres for its shared global good-place laws.

More explicitly, write `X_i=H₁(Γ_i\T_rᵢ,ℤ)` for the character lattice of the comparison above, retaining all arithmetic components. The local filtration has `T_iᵗ=T_i⁰=Hom(X_i,μ_ℓ)` and `T_iᶠ=T^{I_rᵢ}`; the abelian-quotient term is zero. Construct the specialization exact sequences of geometric groups

```text
0 → T_iᵗ → T^{I_rᵢ} → Φ_i[ℓ] → 0,
Φ_i = coker(X_i → X_i∨),
```

where the map to the dual lattice is the thickness-weighted monodromy map. The graph and Brandt identifications use §R18.5.17a with the actual parity/component cover. Prove Hecke equivariance, the dual action on `Hom(X_i,μ_ℓ)`, compatibility with the component-group action, and agreement of the two local structures with the same global T. For arithmetic Frobenius let Fᵢ be its action on Xᵢ obtained from the corrected right-s descent; its toric action is `f ↦ q_rᵢ · (f ∘ Fᵢ⁻¹)`. Identify the distinguished bad-place correspondences with their transported actions, keeping the inverse, dual and central factors. Under the additional operator hypothesis that `t_rᵢ` gives both the character-dual and period actions, deduce the supplier’s `SemistableTorsionFrobeniusLaws`: arithmetic Frobenius is `q_rᵢ t_rᵢ` on `T_iᵗ` and `t_rᵢ` on `T/T_iᵗ`. An involutive Atkin–Lehner normalization is used only when the central action makes it involutive.

*Proof route.* Apply the character-lattice comparison above at both division places. The uniformized Jacobian has totally toric connected special fibre. Prime-to-residue-characteristic torsion specialization to the Néron model over the strict henselization identifies inertia invariants with special-fibre torsion. Multiplication by ℓ is surjective on the geometric torus, giving the displayed exact sequence onto `Φ_i[ℓ]`. Transport the toric and component maps, including their adjoints, through the shared `HeckeFamily`. Good-reduction specialization and the good-fibre characteristic polynomial give unramifiedness and `P_v(F_v)=0` on T outside S. Continuity of the action on the finite module gives a common finite Galois extension through which both local structures factor. Data and their laws remain separate in the supplier's interface.

**Checks.**

- A split Tate factor with parameter of valuation ℓ has `X_i=ℤ`, monodromy `[ℓ]` and `Φ_i[ℓ]=ℤ/ℓ`. Its toric subgroup is strictly smaller than `T^{I_rᵢ}`; specialization cannot be replaced by zero.
- Both local structures have underlying module `J[ℓ](F̄)` of dimension `2 dim J` over `𝔽_ℓ`. Choosing unrelated modules of that dimension does not give a two-place datum.
- If ℓ equals either residue characteristic, the finite-étale specialization argument does not apply. The target retains both exclusions, including when the places lie over different rational primes.
- On the order-three component quotient of §R18.1.1a, the toric Frobenius formula uses the inverse corrected permutation and the cyclotomic factor; replacing it by an involution loses the descent action.

(Source: [BC91](#references) Part III §5.4, pp.144–146; [Zha14](#references) §6.3, pp.228–229, for the inertia-invariant torsion extension; NeronModelsAndSemistableAbelianVarieties §§4.2–4.5 for graph monodromy and the component cokernel.)

*Needs:* [R18.5.15 Čerednik–Drinfeld uniformisation](#r18515-čerednikdrinfeld-uniformisation), [R18.5.17a Definite class-set graph at a split prime](#r18517a-definite-class-set-graph-at-a-split-prime); [NeronModelsAndSemistableAbelianVarieties Layer 4](../NeronModelsAndSemistableAbelianVarieties/README.md#layer-4-picard-schemes-of-semistable-curves-and-the-monodromy-pairing), including its two-place torsion interface in [§4.14](../NeronModelsAndSemistableAbelianVarieties/README.md#414-semistable-torsion-with-commuting-coefficient-actions) (`TwoPlaceSemistableTorsionDatum`, `SemistableJacobianTorsion`), and `§§5.0a–5.0c`; [GL2AutomorphicRepresentationsAndTransfer §R17.1.5](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1715-swapped-quaternion-invariants-in-arithmetic-applications); [R18.3.15 Residual quaternionic Hecke ideal](#r18315-residual-quaternionic-hecke-ideal).

### R18.5.20 Compatible Drinfeld level structures on the uniformized tower

**Comparison.** For sufficiently small tame level in the CDN20 global division-prime setup, pullback of the quaternionic special formal `O_D`-module under uniformisation agrees, with its action and framing convention, with the universal Drinfeld module. Therefore its finite generic-fibre torsion-level functors are the Drinfeld covers `M_n` in the CDN congruence convention, and the quotient identifies the entire inverse system `Sh_n(U)^an` with `B̌×\[M_n×B̌(A_f^v)×/U]` for n at least 1. These identifications commute with forgetting local level, shrinking tame level and away-v Hecke correspondences, and carry the full central-twisted Weil action of §R18.1.1a. At higher level both the exact Frobenius translation and the unit inertia correction are retained. This contract refers to an actual module comparison; unrelated isomorphisms of the base curves do not induce it. It makes no semistability or regularity assertion for all integral higher-level covers.

Translate CDN's B (definite) to this document's B̌, CDN's B̌ (indefinite) to B, and CDN's local F to K. Use its exact division congruence subgroup `Ǧ_n=1+ϖ_Dⁿ O_D` for n at least 1, where `ϖ_D` is a division-algebra uniformizer.

At each actual finite moduli level take a fine tame cover on which the universal special formal module exists. Quotient equivariance of this module is part of the theorem, not assumed from a coarse universal family.

*Proof route.* Use the uniformisation with the universal special formal module in BC Part III Theorem 5.2 and the BZ moduli-compatible construction (6.2)–(6.7), transported to the quaternionic selected components. Pull back the module along §R18.1.1a's geometric central-twist comparison, transporting its fibre descent by the central cocycle, and identify it with §R18.2.3's module before applying any torsion-level functor. Identify the canonical-model tower at v with torsion-level spaces of the generic p-divisible group H of [R18.2.3 Quaternionic p-divisible sheaf](#r1823-quaternionic-p-divisible-sheaf). Its ideal-indexed levels `U_p(n) = 1 + nO_{B,p}` give, at v, only the levels `1 + πᵐ O_D = 1 + Π^{2m} O_D`; the odd division levels `Ǧ_{2m+1}` need the Π-torsion `X[Π^{2m+1}]` of the module itself. Apply the same finite torsion-level functor on both actual modules and the exact `Ǧ_n` division congruence convention. The forgetful maps commute because they are restrictions of compatible trivializations. Descend along the effective arithmetic action and compare with CDN Proposition 5.4. Keep rigid generic fibres throughout the higher-level conclusion.

**Checks.**

- Confusing powers of the central uniformizer with powers of the division uniformizer changes the level.
- The assertion is functorial in n and U, not merely levelwise existence.
- Dropping smallness can remove the natural universal formal-module datum on a coarse quotient.

(Source: [CDN20](#references) §4.1, p.34 (division congruence convention); §5.2.1–5.2.2, Proposition 5.4 and Remark 5.5, pp.40–43 (Congruence-level rigid tower and simultaneous transition compatibility); [BC91](#references) Part III Theorem (5.2), pp.140–141, §5.3.2, p.142, Theorem (5.5), p.146 (Module-compatible rational uniformisation and the loss of a natural universal module at a nonsmall coarse quotient); [BZ22](#references) §6, (6.2)–(6.7), pp.40–42; Theorem 6.7, pp.50–51 (The uniformisation morphism is constructed from the actual p-divisible group, not just the underlying formal curve))

*Needs:* central twist from the BZ datum (§R18.1.1a); [R18.5.13 Quaternionic transfer from basic PEL uniformisation](#r18513-quaternionic-transfer-from-basic-pel-uniformisation), [R18.2.3 Quaternionic p-divisible sheaf](#r1823-quaternionic-p-divisible-sheaf), [R18.5.4 Special formal quaternionic moduli](#r1854-special-formal-quaternionic-moduli), [R18.5.5 Drinfeld representability theorem](#r1855-drinfeld-representability-theorem); [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.1`.

### R18.5.21 All-level Drinfeld tower uniformisation

**Theorem.** In CDN20 §5.2.1, E is totally real with `E_𝔭=K`; B̌ is split at exactly ∞₀ among real places and division at 𝔭; B exchanges these invariants and is definite. With the fixed identifications of local and away-𝔭 groups, sufficiently small tame U and the exact congruence subgroups `Ǧ_n` at 𝔭, there are rigid isomorphisms `Sh_n(U)^an≅B×\ [M_n×B(A_f^𝔭)×/U]` for every `n≥1`, compatible in n, U and with the full central-twisted Galois action of §R18.1.1a, including its unit corrections. `M_n` is the corresponding Drinfeld cover defined by the universal special formal module’s level structure. The theorem is on rigid generic fibres; it does not assert every high-level integral cover is semistable without alteration. The compatible level structures of [R18.5.20 Compatible Drinfeld level structures on the uniformized tower](#r18520-compatible-drinfeld-level-structures-on-the-uniformized-tower) are established first; the all-level statement is deduced from them, never the reverse.

Exact CDN20 tower convention `Ǧ_n` retained; U sufficiently small.

*Proof route.* Construct the generic Drinfeld covers from the universal formal module and matching local congruence levels. Use the identification of §R18.5.20: through the maximal-level isomorphism of §R18.5.15 (built on §§R18.5.12c and R18.5.13 and BC Part III Théorème (5.2)), the v-part of the quaternionic p-divisible group H of §R18.2.3 is the pullback of the universal special formal module, so the level-n covers on both sides are the torsors of level structures of one and the same p-divisible group, obtained by applying the finite torsion-level functors of §R18.5.4 to it. No uniformisation of the auxiliary PEL family at p-level is used, and the good-prime theory of PELModuli M2 contributes nothing at the division prime. The maximal-level theorem alone does not give the tower: the compatibility of the trivialisations in n is the content of §R18.5.20. Apply CDN Proposition 5.4 and verify the commuting transitions and away-level actions.

**Checks.**

- The transition from `n+1` to n restricts a torsion trivialization; composing two transitions agrees with restriction directly to the lower level.
- At higher division level s and Π can differ by a unit outside the level; their right actions cannot then be identified.
- Generic-fibre tower uniformisation does not imply regular semistability of every integral higher-level cover.

(Source: [CDN20](#references) §5.2.1–5.2.2, pp.40–43, Proposition 5.4; [BC91](#references) Part III §5.5, Théorème (5.5), p.146.)

*Needs:* central twist from the BZ datum (§R18.1.1a); [R18.5.5 Drinfeld representability theorem](#r1855-drinfeld-representability-theorem), [R18.5.15 Čerednik–Drinfeld uniformisation](#r18515-čerednikdrinfeld-uniformisation), [R18.2.3 Quaternionic p-divisible sheaf](#r1823-quaternionic-p-divisible-sheaf), [R18.5.20 Compatible Drinfeld level structures on the uniformized tower](#r18520-compatible-drinfeld-level-structures-on-the-uniformized-tower), [R18.5.4 Special formal quaternionic moduli](#r1854-special-formal-quaternionic-moduli); [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.1`.

### Examples

For B over `ℚ` of discriminant pq with p a division prime, the special fibre of the maximal-level model at p is a union of P¹'s indexed by the vertices of a finite quotient of the tree of the definite algebra of discriminant `q·∞`; an edge reversed by an element of the stabilizer is deleted rather than turned into a loop.

### Dependencies

This layer uses earlier layers R18.5, R18.2, R18.1, and §§R18.3.1–R18.3.3, R18.3.6 and R18.3.15, which are built before this layer (see How to read the build); ClassicalArithmeticCompletion (§§7.4, 7.20, 7.21, 7.55, 7.72, 7.78); AdelicAlgebraicGroups (§§4.6, 5.3, AdelicAlgebraicGroups §4.2, §4.4); GL2AutomorphicRepresentationsAndTransfer (R16.1.3, R17.1.5, R17.3.8b, R17.3.8d); AutomorphicLFunctionsAndLocalFactors (AL.2.2.1); FiniteFlatGroupsAndIntegralPadicHodgeTheory (R07.1); ModularCurvesPartII (§§3.1, 3.14, 8.1); NeronModelsAndSemistableAbelianVarieties (Layer 4, §§5.0a–5.0c); WeightsInEtaleCohomology (R34.3); the Tau Ceti roadmaps StableReduction (Layers 1, 6); Tau Ceti `TauCeti.IntegralOrder.IsMaximalOrder`, `Submodule.leftOrder`, `TauCeti.GL2Borel`, `TauCeti.GL2Borel.diag`, `DoubleCoset.quotientMapOfLERight`, `DoubleCoset.quotientMapOfLERight_surjective`, `DoubleCoset.quotientMapOfLERight_trans`, `DoubleCoset.doubleCoset_inv`, `TauCeti.preimage_orbit_eq_doubleCoset`, `TauCeti.stabilizerOrbitRelQuotientEquivOrbitRelMapFiber`, `TauCeti.card_fiber_orbitRel_map_of_stabilizer_le_normalCore`; Mathlib `DoubleCoset.Quotient`, `DoubleCoset.mk`, `IsCoprime`, `IsDedekindDomain.FiniteAdeleRing`, `IsDiscreteValuationRing`, `IsLocalRing.ResidueField`, `Matrix.GeneralLinearGroup.map`, `MulAction.orbitRel.Quotient`, `MulAut.conj`, `QuotientGroup.rightRel`, `Subgroup.normalCore`, `Subgroup.relIndex`, `Subgroup.subgroupOf`.

## Layer R18.2, part 2: Integral quaternionic models and Hodge comparisons

Construct the model tower from split-prime deformation theory and division-prime uniformisation. Extend level maps, Hodge lines and p-divisible groups, keeping the fine and coarse cases apart, then prove the integral comparisons along the CM bridge.

### R18.2.8 Regular quaternionic model tower

**Theorem.** Let n be coprime to `d_B` and `U^p⊂U^p(N)` for an integer `N≥3` prime to p. The minimal regular models `X_{n, U^p}/O_v` form a projective system extending canonical level maps. At v∤n the model is smooth if `B_v` splits and a semistable relative Mumford curve if `B_v` is division. The division case has maximal local level.

Fine principal tame level as stated; no assertion for arbitrary level at `d_B`.

*Proof route.* Use split-place Carayol geometry and the division-place formal uniformisation separately. Use `genus≥2` minimal regular-model uniqueness and the effective-level freeness argument of YZ Theorem 4.5. Extend transition maps through the common moduli/normalisation interpretation.

(Source: [YZ18](#references) §4.2, Theorem 4.5, pp.564–565.)

*Needs:* [R18.2.2 Effective small level and genus](#r1822-effective-small-level-and-genus), [R18.2.6 Carayol split-place integral model](#r1826-carayol-split-place-integral-model), [R18.5.15 Čerednik–Drinfeld uniformisation](#r18515-čerednikdrinfeld-uniformisation); Tau Ceti roadmap [StableReduction, layer 5 regular and minimal models](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-5-regular-and-minimal-models).

### R18.2.9 Coarse quaternionic integral models

**Theorem.** For any decomposed compact open U maximal at each prime dividing `d_B`, construct `X_U` as the effective finite quotient of a sufficiently small normal fine model. It is normal, projective and flat over `O_F`, independent of the auxiliary prime used to rigidify level, and has canonical generic fibre. The quotient map is finite of degree the effective group order; it need not be flat everywhere or have regular target.

Fine normal cover `U′⊂U` and effective group Ū/Ū′; maximality at `d_B`.

*Proof route.* Choose auxiliary p coprime to 2`d_B` with maximal `U_p` and principal p-level. Take the finite invariant quotient on the imported scheme-quotient carrier. Compare two auxiliary primes using the regular tower; deduce normality, projectivity and flatness over the Dedekind base.

(Source: [YZ18](#references) §4.2, p.565 and Corollary 4.6.)

*Needs:* [R18.2.8 Regular quaternionic model tower](#r1828-regular-quaternionic-model-tower); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M4`; Tau Ceti roadmap [StableReduction, layer 0 relative curves and extensions of dvrs](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-0-relative-curves-and-extensions-of-dvrs); Mathlib `AlgebraicGeometry.Flat`.

### R18.2.10 Integral Hecke extensions

**Theorem.** For admissible levels maximal at `d_B`, a finite generic level map extends to the model tower. Tame Hecke correspondences whose local v-component preserves the specified model problem extend via the two finite maps from the common intersection level, with composition and generic-fibre agreement. Finite étaleness over `O_v` is asserted only when local p-level/lattice data are unchanged and the relevant PEL deformation criterion applies.

Both source, target and intersection levels satisfy the model hypotheses. No unqualified extension of every p-isogeny as an étale map.

*Proof route.* Use the projective-system maps and transport the adelic g-action through the local integral moduli interpretation. Apply finite-map comparison and normalization for each leg. Check Hecke composition on the generic fibre and use separatedness for uniqueness.

(Source: [YZ18](#references) Theorem 4.5 and Corollary 4.6, pp.564–566.)

*Needs:* [R18.2.8 Regular quaternionic model tower](#r1828-regular-quaternionic-model-tower), [R18.2.9 Coarse quaternionic integral models](#r1829-coarse-quaternionic-integral-models); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `Layer 4`.

### R18.2.11 ℚ-factorial coarse models

**Theorem.** If L/F is finite and unramified at all finite places where B ramifies or U is not maximal, `X_U⊗O_L` is ℚ-factorial: every Weil divisor has a positive multiple Cartier. This does not assert regularity of the coarse model.

U maximal at `d_B`; unramified base change at the bad set.

*Proof route.* Use regular fine covers after the allowed base extension. Apply the product norm over the finite quotient to local divisor equations. Use two auxiliary primes to cover the entire arithmetic surface.

(Source: [YZ18](#references) Corollary 4.6(2), p.566.)

*Needs:* [R18.2.9 Coarse quaternionic integral models](#r1829-coarse-quaternionic-integral-models); Tau Ceti roadmap [StableReduction, layer 4 blowups and intersection theory on arithmetic surfaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-4-blowups-and-intersection-theory-on-arithmetic-surfaces).

### R18.2.12 Quaternionic arithmetic Hodge line

**Construction.** On the normal ℚ-factorial compact curve model construct the hermitian rational line `L_U`, using invertible sheaves, the rational Picard group and norms under finite covers. It is compatible with admissible level pullback; at fine level and maximal `U_v` it is the relative dualizing line. At an archimedean point z its metric has `‖dz‖=2` Im z. On the coarse generic fibre, as a rational divisor class, `L_U=ω_{X_U/F}+Σ_Q(1−1/e_Q)[Q]`, where `e_Q` is the effective ramification index. Construct the local extension as the norm of the fine dualizing line divided by the effective cover degree; prove independence of the cover and glue using two distinct auxiliary primes. The metric is part of this quaternionic line construction; intersection heights require additional arithmetic intersection theory.

U maximal at `d_B`; fine models and rational line bundles supplied; `e_Q` is the effective ramification index.

*Construction.* Apply the generic divisor/line and norm/descent API on each rigidifying cover. Normalize by the effective degree and glue; the regular model tower proves independence. Check the archimedean metric against the explicit Hodge calculation, using the corrected sign.

Its API:

- Every admissible level map pulls `L_target` back to `L_source`.
- At fine maximal local level `L_U|O_v` is the relative dualizing line.
- At branch point Q the correction coefficient is `1−1/e_Q`.
- Under uniformisation the differential dz has norm 2 Im z.
- Any system of hermitian Q-line bundles on the models `X_U` (U maximal at `d_B`) that is compatible with level pullback, equals the relative dualizing line at fine level and maximal `U_v`, and has archimedean metric `|dz|=2` Im z, is canonically isomorphic to `L_U` (YZ Theorem 4.7, uniqueness).

**Checks.**

- When every `e_Q=1`, the generic `L_U` equals `ω`.
- At an effective ramification point of index 2, the correction is [Q]/2.
- At `z=i, |dz|=2`.
- At `z=1+i`, the norm of dz is 2, whereas `2|z|=2√2`.
- At real z the formula gives 0; it defines a norm on the Hodge line only for `z∈ℍ`.

(Source: [YZ18](#references) §4.2, Theorem 4.7 and its proof, pp.567–568.)

*Needs:* [R18.2.11 ℚ-factorial coarse models](#r18211-ℚ-factorial-coarse-models), [R18.2.10 Integral Hecke extensions](#r18210-integral-hecke-extensions); Tau Ceti roadmap [JacobianChallenge, layer a line bundles divisors picard group degree](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/JacobianChallenge/README.md#layer-a-line-bundles-divisors-picard-group-degree); Tau Ceti roadmap [AlgebraicVectorBundles, roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicVectorBundles/README.md).

### R18.2.13 Integral quaternionic p-divisible group

**Theorem.** For n prime to `d_B` the generic `H_n` extends over the pro-limit of fine models over `O_K`. Its v-factor is a strict special `O_{B,v}`-divisible group and the factors away from v are étale. At a division place the v-factor is formal; at a split place it is the matrix-algebra Morita lift of a one-dimensional height-two `O_v`-divisible group, which may have an étale part. The completed maximal-local-level model is the deformation space with the prescribed `O_B`-action; `n=v^a n′` level classifies a Drinfeld `v^a`-basis and a full étale n′-level structure. At division v the allowed n has `a=0`.

Strict `O_v`-module convention; active relative Lie rank 2 and `O_v`-height 4; absolute p-height `4[F_v:ℚ_p]`.

*Proof route.* Transfer the auxiliary PEL p-divisible group using connected components and finite torsion descent. Apply Carayol deformation theory at split v and Drinfeld representability at division v. Recover the exact integral level problem; retain strictness and coefficient component conditions.

**Checks.**

- At an ordinary split-place point, `H_v=G²` with G ordinary of height two; its étale quotient has `O_v`-height two, so `H_v` is not formal.
- At a division place the special `O_{B,v}`-divisible group is formal of `O_v`-height four.
- Morita reduction at split v gives dimension one and height two; the full `H_v` has dimension two and height four.

(Source: [YZ18](#references) Theorem 4.9, pp.568–569.)

*Needs:* [R18.2.3 Quaternionic p-divisible sheaf](#r1823-quaternionic-p-divisible-sheaf), [R18.2.8 Regular quaternionic model tower](#r1828-regular-quaternionic-model-tower), [R18.5.5 Drinfeld representability theorem](#r1855-drinfeld-representability-theorem); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M1`.

### R18.2.14 Integral quaternionic Kodaira–Spencer

**Theorem.** Let v|p, allowing `F_v/ℚ_p` ramified, and let `X_{U,v}` be a finite regular fine proper model at maximal v-level over `O_v^{ur}`, the integers of the completed maximal unramified extension K of `F_v`. It is smooth for split `B_v`, and semistable with node equation `xy=π_v` for division `B_v`. First define the finite-level algebraic line `N_U=L_U^{⊗2}(−d_{B,v})` from §R18.2.12, where `L_U=ω_{X_{U,v}}` at this fine level and `d_{B,v}` is zero in the split case and the reduced special fibre in the division case.

Let `q:𝔛_v→X_{U,v}` be the pro-limit of compatible fine tame models and H the integral v-divisible group of §R18.2.13 on that pro-model, a strict special `O_{B,v}`-module of `O_v`-height 4 and relative dimension 2. Form its covariant Dieudonné crystal and Hodge filtration on the completed pro-model `𝔛̂_v`, or on its local PEL deformation charts, not on the finite model. For `J=ker(O_v⊗_{ℤ_p}O_{𝔛̂_v}→O_{𝔛̂_v})`, put

```text
M = D(H)/J·D(H),   W^t = ω_{H^t}/J·D(H) ⊂ M,   W = Lie(H)^∨,   N_pro = det W ⊗ det W^t.
```

Then:

- (i) **Saturated filtration.** `0→W^t→M→Lie(H)→0` is an exact sequence of locally free `O_{𝔛̂_v}`-modules of ranks 2, 4 and 2, stable under `O_{B,v}`. This is the saturated relative filtration. When `F_v/ℚ_p` is unramified it is the summand of the absolute Hodge filtration cut out by the idempotent of the structure embedding.
- (ii) **Kodaira–Spencer on the pro-model.** The descended Gauss–Manin connection induces `N_pro≅q*ω_{X̂_{U,v}}^{⊗2}(−d_{B,v})≅q*N̂_U`. This comparison is compatible with local PEL charts and tame level changes, with their coefficient-extension actions.
- (iii) **Finite-level determinant descent.** Prove that this comparison carries the coefficient determinant action to the pullback action on `q*N̂_U`, including rational central scalars and the entire tame descent groupoid. A scalar a acts with reciprocal weights on the two rank-two Hodge factors; their determinant multipliers `a²` and `a⁻²` cancel. The functorial deformation/connection comparison supplies the cocycle on overlaps. Thus `N_pro` and its Kodaira–Spencer map descend as `N̂_U≅ω_{X̂_{U,v}}^{⊗2}(−d_{B,v})` on the finite formal model. Algebraize that descended isomorphism by proper Grothendieck existence on `X_{U,v}`. The line N_U is already algebraic by its definition; no descent of the whole H to `X_{U,v}` is required.

The quotient of `ω_{H^t}` by `J·ω_{H^t}` (the raw τ-quotient) is not used: when `F_v/ℚ_p` is ramified it does not inject into M.

*Proof route.* All crystalline and tangent calculations take place on the completed pro-model or its local PEL charts. (i) Strictness says that `O_v` acts on Lie(H) through the structure map, so `J·D(H)⊂ω_{H^t}` and the sequence is exact. For local freeness, it suffices that D(H) is locally free over `O_v⊗_{ℤ_p}O_{𝔛̂_v}`. At a closed point the Dieudonné module over the perfect residue field is free over `O_v⊗W(k̄)`: that ring is a finite product of discrete valuation rings, and Frobenius permutes the factors, which forces equal ranks. The fibrewise criterion for flatness over the finite flat `O_{𝔛̂_v}`-algebra `O_v⊗O_{𝔛̂_v}` then gives local freeness of D(H), so M is locally free of rank 4. Lie(H) is locally free of rank 2 by §R18.2.13, hence so is `W^t`. (ii) Over a first-order thickening, Grothendieck–Messing identifies the `O_{B,v}`-stable lifts of `ω_{H^t}` with `O_{B,v}`-linear maps `ω_{H^t}→Lie(H)`. A lift is strict exactly when it contains `J·D(H)`, that is, when the map kills `J·D(H)`. So the tangent space of strict `O_{B,v}`-deformations is `Hom_{O_{B,v}⊗O_{𝔛̂_v}}(W^t, Lie(H))`, and since `𝔛̂_v` is the universal deformation space (§R18.2.13), `ω_{𝔛̂_v}^∨≅Hom_{O_{B,v}}(W^t, Lie(H))`. The Gauss–Manin connection is `O_v`-linear because `O_v`-constants have zero differential, so it preserves `J·D(H)`. Take determinants as in YZ18. At split v the matrix idempotents give the result directly. At division v use the `O_{K₀}`-eigenspaces and the j-grading with `j₁j₂=π_v`. The identity `πω²=N_pro` holds wherever one of `j₁, j₂` is invertible, that is, away from the nodes, where both can be nonunits. Extend the isomorphism of line bundles across the nodes, which have codimension two in each regular two-dimensional finite deformation chart. (iii) Functoriality of the connection and determinant comparison identifies the tame descent cocycle with the pullback cocycle of N_U. Verify the reciprocal central weights before descending. Apply proper existence only to the resulting finite-level formal isomorphism.

**Checks.**

- At split v the pro-level comparison pulls back `N_U=L_U²`; at division v it pulls back `L_U²(−[special fibre])`.
- For `[F:ℚ]>1`, any fixed finite tame level contains the away-p components of an infinite-order global unit ε. Its away-p action is trivial on `X/U_p`, since diagonal ε is central and its p-component lies in U_p, but acts by `ε_v^{±1}` on coefficients and is detected at some finite torsion stage. No fixed tame shrink descends this entire prescribed coefficient system.
- On the determinant line the same scalar contributes `ε_v² ε_v⁻²=1`; this cancellation permits line descent without group descent.
- Proper existence on `X_{U,v}` applies to a formal line and map already descended there, not to a line defined only on `𝔛̂_v`.

(Source: [YZ18](#references) Theorem 4.9, pp.568–569, and Theorem 4.10 with proof, pp.569–570. The paragraph after Theorem 4.10, p.570, defines the finite-level line `N(n)=L(n)²(−d_B)` and its pro-level pullback comparison. The source writes the Hodge pieces of the relative crystal without constructing them at ramified v; the saturated construction (i) and the strict tangent computation in the proof route supply that step.)

*Needs:* [R18.2.13 Integral quaternionic p-divisible group](#r18213-integral-quaternionic-p-divisible-group), [R18.2.12 Quaternionic arithmetic Hodge line](#r18212-quaternionic-arithmetic-hodge-line); AbelianSchemesAndArithmeticModuli §A4.CR.7.2; CrystallineCohomology §CR.7.3; AlgebraicModuliForArithmeticGeometry §3.5 (line descent); SchemeAndStackFoundations §1.22 (descent cocycles); Tau Ceti roadmap [StableReduction, layer 4 blowups and intersection theory on arithmetic surfaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/StableReduction/README.md#layer-4-blowups-and-intersection-theory-on-arithmetic-surfaces).

### R18.2.15 Integral torus-bridge model

**Theorem.** Over `K′=(F′_{v′}^{ur})^`, where F′ is the minimal bridge reflex field of §R18.1.6 and `v′|v`, the bridge identifies `X″₁` with the quotient of `X₁×Y₁`. Extending `Y₁` by copies of Spec `O_K′` transports the model of `X₁` to a flat model of `X″₁` and its open-and-closed `X′₁` components. It is smooth if `B_v` splits and has stable Mumford fibres if `B_v` is division; ramified K′/K base change need not preserve regularity.

For `g=1`, `F′=ℚ` and `K′=(ℚ_p^{ur})^=K`; passing to a completion of E is an additional base change. The bridge’s effective quotient and descent data are supplied.

*Proof route.* Extend the zero-dimensional unramified torus components. Descend the product model along the effective diagonal action. Compute the completed node after ramified base change.

**Checks.**

- For `F=ℚ`, `E=ℚ(i)` and an indefinite B of discriminant 6, at any p the minimal bridge completion has `K′=K=(ℚ_p^{ur})^`.
- If p splits in E in degree one, each completion of E at p is already `ℚ_p`; choosing one does not enlarge K′.
- Under a further ramified extension with `π=uϖᵉ`, `e>1`, a node `xy=π` becomes `xy=uϖᵉ`; its loss of regularity comes from that extension, not from a nonexistent degree-one reflex extension.

(Source: [YZ18](#references) §5.2, pp.573–574.)

*Needs:* [R18.2.7 Torus bridge and Tate coefficients](#r1827-torus-bridge-and-tate-coefficients), [R18.2.8 Regular quaternionic model tower](#r1828-regular-quaternionic-model-tower); [AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md) `R2.2`.

### R18.2.16 Pointwise p-divisible extension

**Theorem.** Let L/K′ be finite. For points `y∈Y₁(L), x′∈X′₁(L), x″∈X″₁(L)`, assume verified finite-local descent: a finite local field `L₀/ℚ_p` embedded continuously in L, and crystalline `G_{L₀}`-stable Tate lattices with all endomorphisms and pairing tensors, whose restrictions to `G_L` give the three pointwise Tate lattices and their bridge tensor map. In §R18.2.17 require the same finite-local descent for the quaternionic factor `H_x` as well. Require weights in {0,1} in the supplier convention (equivalently {0,−1} for the covariant convention here), including the tensor lattice. Then the corresponding `I_y`, `H′_x′`, `H″_x″` extend uniquely over `O_L` by base change of their Barsotti–Tate realizations over `O_{L₀}`. For H″ use the Tate tensor, checking that at each embedding only one factor contributes weight `−1` so that no weight `−2` occurs. The `p=2` case requires the integral Barsotti–Tate classification including the dyadic theorem. This is pointwise and does not by itself construct a global universal abelian scheme.

The descent lattices and their crystalline weight condition are input data; finite L/K′ alone does not imply them. Full faithfulness over complete mixed-characteristic DVRs identifies the extensions and their structure maps; a finite extension used to lift a bridge point must retain these descent data.

*Proof route.* Compute the torus crystalline character and componentwise weights. Tensor with the strict quaternionic factor, excluding simultaneous weight `−1`. Apply FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.4.20 only over the finite local field L₀, including at `p=2`, and base change the resulting groups to `O_L`. Tate full faithfulness transports endomorphisms and the stipulated tensors and proves uniqueness. For the bridge tensor use its verified crystalline lattice realization over L₀, not a classification over L itself.

**Checks.**

- K′ has algebraically closed residue field and infinite degree over `ℚ_p`; finite L/K′ is not a finite local field.
- A crystalline descended lattice of weights {0,1} over finite L₀ has a Barsotti–Tate realization at `p=2` as well as odd p, and its base change gives the claimed extension.
- Tensoring two weight-one factors would produce weight two and falls outside the hypothesis; the supplied bridge descent excludes this.

(Source: [YZ18](#references) Proposition 5.2, p.574.)

*Needs:* [R18.2.7 Torus bridge and Tate coefficients](#r1827-torus-bridge-and-tate-coefficients), [R18.2.13 Integral quaternionic p-divisible group](#r18213-integral-quaternionic-p-divisible-group); [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.4`.

### R18.2.17 Filtered bridge crystal comparison

**Comparison.** Let L/K′ be finite and x″ the image of an L-point (x, y) of `X₁×Y₁`, with the verified finite-local crystalline lattice descent of §R18.2.16, including the bridge tensor and its endomorphisms. The covariant filtered integral Dieudonné module of `H″_{x″}` is the coefficient tensor of those of `H_x` and `I_y` over `O_{E,p}⊗O_K`, base-changed to `O_L`. Form the structured crystalline comparison over the finite local descent field of §R18.2.16 and transport it by crystalline base change to `O_L`; the tensor lattice has weights in the Barsotti–Tate range. Assume moreover that `F_v/ℚ_p` is unramified. First select the `O_v`-factor of `O_{F,p}` by its central idempotent. Then `O_v⊗_{ℤ_p}O_K` is a product of copies of `O_K`, and its structure-embedding τ-part is an exact idempotent summand, and on τ-parts

```text
W(H″^t) ≅ W(H^t) ⊗_{O_{E,K}} W(I^t),   W(H″) ≅ W(H) ⊗_{O_{E,K}} W(I^t)^∨,
```

with `W(I_y)=0` and `W(I_y^t)` free of rank one over `O_{E,K}=O_{E,v}⊗_{O_v}O_K`. When `F_v/ℚ_p` is ramified only the first sentence is asserted.

The integral crystalline comparison and Hodge filtration are used on the finite-local descent data, including `p=2`, then base-changed to `O_L`; no essential-surjectivity theorem over arbitrary finite L/K′ is assumed. The bridge model over `O_{K′}` is not assumed regular: at nodes its local equation is `xy=π_{K′}^e` when K′/K has ramification index e, so the comparison is pointwise over `O_L`.

*Proof route.* Apply the Tate tensor comparison and the integral crystalline functor (Kisin for `p≠2`; Kim, Lau and Liu for `p=2`, as cited in YZ18) to identify the filtered modules. At unramified v take the idempotent summand of the structure embedding, which is exact. Use that `I_y` has no Lie algebra on the τ-part, so it shifts H's Hodge pieces by a rank-one twist without creating a second filtration step.

**Checks.**

- For `F_v=ℚ_p` the selected structure-embedding factor is `O_K` itself.
- For `F=ℚ[t]/(t³−t²−3t+1)` at `p=37`, the simple root 30 gives an unramified v, while the double root 4 gives a ramified quadratic factor; only the selected `O_v`-factor is split by this argument.
- A ramified v has no integral embedding idempotent of this kind; the τ-part formulas require unramifiedness.

(Source: [YZ18](#references) Proposition 5.3 and its proof, pp.574–575, and the τ-quotients and Proposition 5.4, p.575. The source takes τ-quotients without a ramification hypothesis; their exactness is proved here only when `F_v/ℚ_p` is unramified.)

*Needs:* [R18.2.16 Pointwise p-divisible extension](#r18216-pointwise-p-divisible-extension); [FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md) `R07.4`, `R07.2`.

### R18.2.18 Bridge Hodge determinant cancellation

**Theorem.** Assume `F_v/ℚ_p` is unramified and the point data have the verified finite-local descent of §§R18.2.16–R18.2.17. At the point x″ of §R18.2.17 the rank-one torus factor twists `W(H″^t)` by `W(I^t)` and W(H″) by its dual. Hence `det W(H″)⊗det W(H″^t)≅(det W(H)⊗det W(H^t))⊗O_L` as `O_L`-lattices in the generic fibre of `ω^{⊗2}` at x″, using the pullback comparison `N_pro≅q*N_U` and finite-level `N_U≅ω^{⊗2}(−d_{B,v})` of §R18.2.14, evaluated at a compatible pro-level lift of the point. The identified determinant lattice is independent of that lift by the determinant descent cocycle. Combined with §R18.2.14 this gives `N_{x″}=det W(H″)⊗det W(H″^t)`. The theorem is not asserted when `F_v/ℚ_p` is ramified. There the type decomposition of the Hodge pieces of H″, which is not a strict `O_v`-module, is not an exact direct-summand decomposition. The saturated construction of §R18.2.14 needs strictness and does not apply. No equality `Hom_{O_E}=Hom_{O_B}` and no unrestricted `O_E`-linear universal deformation is claimed.

`F_v/ℚ_p` unramified; the pointwise integral extensions of §R18.2.16 and the comparison of §R18.2.17.

*Proof route.* Use the τ-part tensor formulas of §R18.2.17. The rank-one factor `W(I^t)` and its dual cancel in the product of the two determinants. Transport the generic Kodaira–Spencer isomorphism `N≅ω²` through the bridge pullback to fix the ambient generic line before comparing its `O_L`-lattices. Identify the result with the Kodaira–Spencer line of §R18.2.14 through the deformation-theoretic chain of YZ §5.2: the Hom of the τ-parts of H″, the Hom of the τ-parts of H tensored up to `O_{K′}`, the `O_{B,v}`-Hom, and finally `ω^{−1}`. The false identification of a rank-two Hom with a rank-one Hom is avoided by working with the `O_{B,v}`-linear Hom throughout.

**Checks.**

- When the torus Hodge line is trivial, the determinant product is N without an additional twist.
- Twisting two rank-two Hodge pieces by a line and its dual contributes opposite determinant exponents and cancels.
- At split v, `d_{B,v}=0` and the product lies in the generic fibre of `ω^{⊗2}`; the tangent Hom line is `ω^{−1}` and is a different object.

(Source: [YZ18](#references) Proposition 5.4, the deformation computation after it, and Corollary 5.5, pp.575–576.)

*Needs:* [R18.2.17 Filtered bridge crystal comparison](#r18217-filtered-bridge-crystal-comparison), [R18.2.14 Integral quaternionic Kodaira–Spencer](#r18214-integral-quaternionic-kodairaspencer).

### R18.2.19 Carayol congruence relation at a split place

**Theorem.** Assume `[F:ℚ]>1` and let v be a finite place where B splits, with the fixed identification `B_v=M₂(F_v)`, a uniformizer `ϖ_v`, residue field `k_v` with `q_v` elements and an algebraic closure `k̄_v`. For `n≥0` put `K_vⁿ=ker(GL₂(O_v)→GL₂(O_v/ϖ_vⁿ))`. For a compact open subgroup H of the away-from-v factor of `B_f×`, sufficiently small for n, let `M_{n,H}` be the model of §R18.2.6 at level `K_vⁿH`: smooth and proper for `n=0`, and for `n≥1` the regular model over `M_{0,H}` representing Drinfeld bases of level n of its one-dimensional height-two `O_v`-divisible group E. Let `O_vⁿ` be the ring of integers of the field `F_vⁿ` of §R18.5.19, `M_{n,H}⊗̄O_vⁿ` the normalisation of `M_{n,H}⊗O_vⁿ`, and `M_{n,H}⊗̄k̄_v` its special fibre. Group actions are on the right, and local reciprocity sends geometric Frobenius elements to uniformizers, as in §R18.5.19.

- (i) **Special fibres.** `M_{n,H}⊗̄O_vⁿ` is regular; its special fibre is reduced and smooth outside the supersingular points, those at which E is formal of height two.
- (ii) **Components.** For a direct summand A of rank one of the `O_v/ϖ_vⁿ`-module `(ϖ_v^{−n}O_v/O_v)²`, the closed subscheme `(M_{n,H}⊗̄k̄_v)_A` on which the universal Drinfeld basis vanishes on A is smooth. These subschemes cover the special fibre, two distinct ones meet exactly in the supersingular points, and the branches through a supersingular point are indexed by `ℙ¹(O_v/ϖ_vⁿ)`.
- (iii) **Actions.** The limit `M⊗̄k̄_v` of the `M_{n,H}⊗̄k̄_v` over n and H carries a right action of `B_f××W(F_v^{ab}/F_v)` that lifts to E up to isogeny, written `E⁰`. Let `A₁` be the line of vectors `(x,0)ᵗ` in `F_v²` and `(M⊗̄k̄_v)_{A₁}` the limit of the subschemes of (ii) for the lines `(A₁∩ϖ_v^{−n}O_v²)/O_v²`. It is stable under the elements whose `GL₂(F_v)`-component is upper triangular.
- (iv) **Congruence relation.** For σ in `W(F_v^{ab}/F_v)`, the image in `Gal(F_v^{ab}/F_v)` of the Weil group of `F_v` (the pinned `TauCeti.ClassFieldTheory.WeilGroup`), let `[σ]∈F_v×` correspond to σ under local reciprocity: it is the element that the pinned `TauCeti.ClassFieldTheory.geometricArtinMap` of `F_v` sends to σ. It exists because the classes of Weil elements are exactly the values of the arithmetic Artin map (`TauCeti.ClassFieldTheory.mem_range_artinMap_iff`), which has the same image as the geometric one (`TauCeti.ClassFieldTheory.range_geometricArtinMap`), and it is unique by `TauCeti.ClassFieldTheory.injective_geometricArtinMap`. For `b∈F_v` let u be the element with `GL₂(F_v)`-component `[[ [σ], b ], [0, 1]]`, Weil component σ and trivial components away from v, and put `n(u)=−ord_v([σ])`. Then u maps each point x of `(M⊗̄k̄_v)_{A₁}` to itself and induces on the fibre `E⁰_x` of `E⁰` at x the `n(u)`-th power of the absolute `q_v`-Frobenius `F_{q_v}` of that fibre. Since u fixes x, it acts on the residue field `κ(x)`, and its action on `E⁰` gives a quasi-isogeny of the fibre `E_x` of E to itself lying over that action. On each finite level `E_x[ϖ_vᵐ]`, a scheme over `k_v`, `F_{q_v}` is the pinned `AlgebraicGeometry.Scheme.qPowerFrobenius`, a group homomorphism lying over `a↦a^{q_v}` on `κ(x)`. At a closed point `κ(x)=k̄_v`, on which u acts as σ does, by `a↦a^{q_v^{n(u)}}`, and `F_{q_v}` is invertible up to isogeny but not as a homomorphism, so for `n(u)<0` the power `F_{q_v}^{n(u)}` is a quasi-isogeny. At an arbitrary point, for `n(u)<0` the assertion is the one for `u^{−1}`, which is of the same form with `n(u^{−1})=−n(u)`: `u^{−1}` induces `F_{q_v}^{−n(u)}` on `E⁰_x`.

The relation concerns only elements of this form and describes their action point by point; it says nothing directly about the central element `ϖ_v` or about matrices that are not upper triangular. Absolute Frobenius, the local Weil group and local reciprocity are pinned Tau Ceti declarations; Shimura curves, their integral models and Hecke or Frobenius correspondences on them are not, and the target is (i)–(iv).

*Proof route.* (i) and (ii) come from the regular Drinfeld-level models over `M_{0,H}`, the study of the fibres of their maps to the schemes of connected components, and normalisation over `O_vⁿ`; the actions in (iii) are those of the tower and of the Weil group on `O_vⁿ`. For (iv), the elements with σ in the inertia subgroup `W(F_v^{ab}/F_v^{nr})` and `b∈O_v` act as the identity (first Check). Together with `([[ϖ_v^{−1},0],[0,1]], σ^{−1})`, σ the geometric Frobenius element with `[σ]=ϖ_v`, for which `n=1`, they generate the group of all u: every u is a power of that element times an element with `n=0`, and conjugation by that element multiplies b by `ϖ_v^{−1}`; since the pointwise statement passes to products and inverses, it suffices to treat that element. Prove the corresponding statement on the curves of the auxiliary group of unitary similitudes with the same derived group, which are moduli of abelian varieties: at an ordinary closed point x of the `A₁`-component, the auxiliary counterpart of `diag(ϖ_v^{−1},1)` divides by the radicial subgroup of order `q_v` of the divisible group, which is the kernel of its relative `q_v`-Frobenius, so it sends x to its conjugate x′ under σ and maps the fibre at x to the fibre at x′ by that relative Frobenius. The Weil component `σ^{−1}` takes x′ back to x, so u fixes x, and the composite map of the fibre at x to itself is the absolute Frobenius `F_{q_v}`. Ordinary closed points are dense, which reduces the statement to them. Transport the statement to the quaternionic tower through the isomorphism of neutral components with their divisible groups (§§R18.2.4, R18.5.19) and the transitivity on connected components of the away-from-v group, which commutes with u.

*Needs:* §§R18.2.4, R18.2.6, R18.5.19; Tau Ceti `AlgebraicGeometry.Scheme.qPowerFrobenius`, `TauCeti.ClassFieldTheory.WeilGroup`, `TauCeti.ClassFieldTheory.geometricArtinMap`, `TauCeti.ClassFieldTheory.mem_range_artinMap_iff`, `TauCeti.ClassFieldTheory.range_geometricArtinMap`, `TauCeti.ClassFieldTheory.injective_geometricArtinMap`.

**Checks.**

- For σ in the inertia subgroup, `[σ]` is a unit, `n(u)=0` and σ acts trivially on `k̄_v`; by (iv), for every `b∈F_v` the element u fixes each point x of `(M⊗̄k̄_v)_{A₁}` and induces the identity on `E⁰_x`. For `b∈O_v` this is immediate, and u is even the identity of `(M⊗̄k̄_v)_{A₁}` and of `E⁰` over it: its matrix lies in `GL₂(O_v)` and leaves every Drinfeld basis that vanishes on `A₁` unchanged, and u preserves each connected component of the tower over `F_v^{ab}` because its matrix has determinant `[σ]`. The same holds for every `b∈F_v`: u is then the conjugate, by a power of the element of the next Check, of an element with `b∈O_v`, and that element preserves `(M⊗̄k̄_v)_{A₁}` by (iii).
- For σ a geometric Frobenius element with `[σ]=ϖ_v`, the element `([[ϖ_v^{−1},0],[0,1]], σ^{−1})` has `n=1`: its Weil component acts on `k̄_v` by `a↦a^{q_v}`, and at each closed point x it induces on `E⁰_x` the absolute Frobenius `F_{q_v}`, which lies over that same map. Its inverse `([[ϖ_v,0],[0,1]], σ)` has `n=−1` and induces `F_{q_v}^{−1}` on `E⁰_x`, which exists only up to isogeny: on `E_x` itself `F_{q_v}` is the relative `q_v`-Frobenius from `E_x` to its base change `E_x^{(q_v)}` along `a↦a^{q_v}`, an isogeny that is not an isomorphism, followed by the projection `E_x^{(q_v)}→E_x`, an isomorphism of schemes because `a↦a^{q_v}` is bijective on `k̄_v`. So the relation is a statement about `E⁰`, not about E.
- A supersingular point lies on every component of (ii), in particular on the `A₁`-component; there `E⁰` is formal of height two, and u fixes the point x and induces `F_{q_v}^{n(u)}` on `E⁰_x`.
- `[F:ℚ]=1` is excluded, as in §R18.2.6.

(Source: [Car86](#references) §1.4.2, p.160, and §1.5, p.161, for the action of `GL₂(O_v)` on column vectors and on `E⁰`; §4.1.2, pp.182–183, for the elements that preserve each connected component; §§9.4.3–9.4.4, p.208, for the components over a point of the scheme of connected components; §10.1, pp.209–210, for the normalised special fibre and the actions; §10.3, Proposition (normalised special fibre, the form used here), Variante (reduced special fibre) and Remark, pp.210–211; §10.4, pp.211–212, for the proof through the unitary curves and the reduction to ordinary closed points. [Car86a](#references) §§1.6.1–1.6.4, pp.416–417, states (i)–(iii) in the form used here; its §1.6.4, p.417, states (iv) for the action on the whole of `(M⊗̄k̄_v)_{A₁}` and of `E⁰` over it, not point by point.)

### Examples

At v∤n with `B_v` division the minimal regular model at maximal local level is a semistable relative Mumford curve; at split v with `U_v=GL₂(O_v)` it is smooth. At principal `v^n` level the regular model represents Drinfeld-basis level structures, and no smoothness or semistability is claimed for it (§§R18.2.6, R18.2.8).

### Dependencies

This layer uses earlier layers R18.2, R18.5; AdelicAlgebraicGroups (Layer 4); AdicSpacesPartIII (R2); AbelianSchemesAndArithmeticModuli (§A4.CR.7.2); AlgebraicModuliForArithmeticGeometry (§3.5); CrystallineCohomology (§CR.7.3); FiniteFlatGroupsAndIntegralPadicHodgeTheory (R07.2, R07.4); PELModuli (M1, M4); the Tau Ceti roadmaps AlgebraicVectorBundles, JacobianChallenge (Layer A), SchemeAndStackFoundations (§1.22), StableReduction (Layers 0, 4, 5); Mathlib `AlgebraicGeometry.Flat`.

## Layer R18.3, part 1: Definite forms, transfer and auxiliary levels

Use AdelicAlgebraicGroups §5.3, *quaternion-class-sets* and *definite-quaternion-stabilizers*, for the finite class sets and the stabilizers modulo the centre, and GL2AutomorphicRepresentationsAndTransfer §§R17.3.8a–R17.3.8d for the algebraic coefficient modules with their determinant normalization, the finiteness of `Cl(U)` at every open level, the quaternionic level forms `M(U,A)=M_D(U,A)` with evaluation at class representatives and central characters, the classical forms and the Hecke operators with their opposite-ring law; fixed-central-character algebraic forms (§R18.3.3) is their central-character adapter. Specialize GL2AutomorphicRepresentationsAndTransfer §§R16.6.3, R17.3.9 to totally definite quaternion algebras with the adelic central quotient. The class-set, coefficient and fixed-central-character adapters (§§R18.3.1–R18.3.3), norm-fibre and Ihara targets (§§R18.3.7–R18.3.8), and characteristic-zero transfer targets (§§R18.3.19–R18.3.22) apply to every totally real F. D/F is totally definite, O is the ring of integers of a finite extension of `ℚ_p` with residue field k, U is compact open (or has the explicitly specified dyadic full division factors), and `τ(z)=ψ(z)⁻¹` on `U∩A_{F,f}×`. Each local splitting, stable lattice, common coefficient-model and pairing hypothesis remains in force. The other targets retain the even-degree and unramified-p Khare–Wintenberger hypotheses unless their own statements give a larger domain. The geometry of class sets and auxiliary levels is kept apart from Frobenius control, and every isotropy denominator, factorial obstruction and dyadic sign choice stays explicit. The degree-two quaternionic transfer supplied by GL2AutomorphicRepresentationsAndTransfer is specialized in §§R18.3.19–R18.3.22. The definite Ihara lemma over an arbitrary totally real field (§R18.3.8) is the input that the Ihara argument of R18.4 needs beyond the even-degree Khare–Wintenberger setting.

### R18.3.1 Definite quaternionic class set

**Definition.** Form the central quotient of the class set `Cl(U)=D×\D_f×/U` of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b, `C_U=D×\D_f×/(U A_{F,f}×)`. Its effective stabiliser at t is `Γ_t=(U A_{F,f}×∩t⁻¹D×t)/F×`. Use the quotient by the rational centre before asserting finiteness. Changing t by dtu z transports the stabiliser and its coefficient action by conjugation.

*Construction.* Map the class set `D×\\D_f×/U`, finite for every open U by GL2AutomorphicRepresentationsAndTransfer §R17.3.8b and AdelicAlgebraicGroups §5.3, *quaternion-class-sets*, onto `C_U` by the right adelic centre action. Its finiteness descends to this quotient. Consume the finiteness of compact stabilizers modulo their central units, AdelicAlgebraicGroups §5.3, *definite-quaternion-stabilizers*; the extra central-quotient stabilizers are controlled by the finite unit and ideal square classes in KW §7.2. For a dyadic full-division level, choose a compact sublevel U⁰ with `UZ/U⁰Z` finite, using division valuation parity, and apply the same argument. Transport the representative-change maps of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b and compute the effective coefficient action of §R18.3.3; no second class-set or compact-stabilizer theory is constructed.

Its API:

- The carrier is Mathlib's `DoubleCoset.Quotient` of `D×` and `U·A_{F,f}×` in `D_f×`.
- For definite D and admissible U the class set is finite.
- At t the acting finite group is `(UZ∩t⁻¹D×t)/F×`.
- Equivalent representatives give conjugate stabilisers and canonically transported invariant modules.

**Checks.**

- For a real quadratic F, quotienting by `F×` removes its infinite central units; the unquotiented arithmetic group is not finite.
- A class with `Γ_t=1` contributes exactly W, with no averaging denominator.
- Two representatives agree exactly when `t′=dtu z` for `d∈D×, u∈U` and `z∈A_{F,f}×`.
- For `F=ℚ` and D ramified at `{p,∞}`, the central class set and evaluation apply although the field degree is odd.

(Source: [KW09](#references) §7 (opening), pp.57–59, display (5); §7.2, pp.61–62.)

*Needs:* [GL2AutomorphicRepresentationsAndTransfer §R17.3.8b](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738b-quaternionic-level-forms-evaluation-and-norms); [AdelicAlgebraicGroups §5.3](../AdelicAlgebraicGroups/README.md#53-definite-quaternion-groups), *quaternion-class-sets* and *definite-quaternion-stabilizers*; [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `§3.4`, `Layer 3`; Tau Ceti `NumberField.card_elementaryTwoQuotient_units`; Mathlib `DoubleCoset.Quotient`, `DoubleCoset.eq`.

### R18.3.2 Quaternionic integral weights

**Construction.** Specialize GL2AutomorphicRepresentationsAndTransfer §R16.6.3 coefficient lattices to parallel weight `k≥2: W_k=⊗_{σ:F→E} Sym^{k−2} O²`, using chosen splittings at v|p and the restricted `U_p` action. The centre acts by `N_{F/Q}(z)^{k−2}`; hence `ψ` near p must have inverse this action. For `p=2 KW` uses `k=2`. At a dyadic ramified division place use its discrete order-two quotient and one of the two sign characters, rather than a nonexistent `GL₂` splitting.

For the general-field coefficient construction choose the local splittings and a U-stable integral coefficient model explicitly; in the displayed split model D is split at each active p-adic weight place and E contains every embedding of F. No degree parity or unramifiedness of p in F is needed for this tensor construction. The KW specialization retains its unramified-p hypothesis and its weight-two restriction at `p=2`.

*Construction.* Import integral symmetric powers and tensor coefficient lattices with their semigroup actions. Supply the level forms of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b with the inverse right action `v|u=τ(u)⁻¹v` on this lattice. For a natural column factor `Sym^n(O²)`, the symmetric-power comparison of GL2AutomorphicRepresentationsAndTransfer §R17.3.8a, through the change of variables `J=[[0,1],[−1,0]]` identifies this right action with its polynomial module `L_{n,−n}`: `P|γ(z)=det(γ)^{−n}(cz+d)^n P((az+b)/(cz+d))`. Tensor this comparison over the embeddings and retain the determinant scalar on every Hecke coset. For the dual coefficient use the contragredient `τ∨(u)λ=λ∘τ(u)⁻¹`, so `⟨λ,v|u⟩=⟨τ∨(u)λ,v⟩`. The pairing identification with the dual symmetric power is integral only with its stated unit-denominator hypotheses. Check the product of central scalar powers and its inverse character. For a division dyadic factor distinguish maximal compact from the full `D_v×` and its sign extension.

Its API:

- Parallel weight k over a degree-d field has `rank (k−1)^d`.
- A scalar z acts by `N(z)^{k−2}`.
- Scalar extension commutes with the tensor of symmetric-power lattices.
- At `k=2` the lattice is the trivial rank-one O-representation.

**Checks.**

- For any d, weight 2 has rank 1.
- For `d=2` and `k=4` the rank is 9.
- At a coefficient prime ramified in F, the tensor lattice still has the stated rank when the local splitting and stable integral model are given.
- At `p=2` and `k=4` the natural pairing on `Sym²(Z₂²)` pairs X² with Y² to ±2 and XY with itself to ±1, so its Gram matrix has determinant ±4 and it is not perfect over `Z₂`.

(Source: [KW09](#references) §7 (opening), pp.58–59; [Tay06](#references) §1, pp.741–742.)

*Needs:* [GL2AutomorphicRepresentationsAndTransfer §§R17.3.8a–R17.3.8b](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738a-algebraic-coefficient-modules-and-determinant-normalization); [GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md#r1663-hilbert-cohomological-algebraic-weights); Mathlib `Representation`.

### R18.3.3 Fixed-central-character algebraic forms

**Definition and comparison**. In the module `M(U,W_A)=M_D(U,W_A)` of quaternionic level forms of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b, take the central ψ-submodule of functions `f:D_f×→W_A` satisfying `f(dgu)=τ(u)⁻¹f(g), f(gz)=ψ(z) f(g)`. Evaluation at class representatives identifies `S_{τ, ψ}(U, A)` with `⊕_{t∈C_U} W_A^{Γ_t}`. Use the adelic central quotient: a discrete-centre hypothesis alone does not cover `O_F×` of positive rank.

F is any totally real field. A is an O-algebra; a finite free U-stable coefficient module τ and ψ satisfy the stated central compatibility and extend by scalars. The tensor model of §R18.3.2 is used only with its chosen local splittings; arbitrary compatible coefficient modules use the supplied abstract evaluation directly.

*Proof route.* GL2AutomorphicRepresentationsAndTransfer §R17.3.8b (central characters), with AutomorphicFormsOnReductiveGroups §7.6, extends the right coefficient action from U to UZ by `v|(uz)=ψ(z)τ(u)⁻¹v`, well defined because `τ(z)=ψ(z)⁻¹` on `U∩Z`, and identifies the central ψ-submodule with the level forms at the open level UZ, to which evaluation applies. The extended action is trivial on rational central elements, so the stabilizer action factors through `Γ_t` of §R18.3.1. The inverse-action identity is `v|(uu′)=(v|u)|u′`; keep the coefficient comparison of §R18.3.2. For noncompact dyadic factors extend this action by the chosen division characters on the same abstract carrier; use §R18.3.1 for finiteness, since compactness is not a premise of abstract evaluation. The evaluation/reconstruction and transport maps are the supplied maps under these identifications. Restrict the Hecke action of GL2AutomorphicRepresentationsAndTransfer §R17.3.8d on `M(U,W_A)` to this central ψ-submodule; use its original coefficient semigroup action for Hecke and the extended UZ action for evaluation.

Its API:

- Evaluate and recover are inverse linear maps; invariance characterizes allowable values
- Representative transport and coefficient intertwiners commute with evaluation, with identity/composition laws
- Inverting a left representation gives the right coefficient action, with the reversed endomorphism composition required by the right-action convention `Δ^op→End_R(A)` of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b.

**Checks.**

- Trivial effective stabilizers give unrestricted coefficients at every class.
- For the sign C₂-action over `Z₂`, the integral evaluation component is zero while the mod-two invariant component is `F₂`.
- Replacing t by dtu z transports both stabilizer and coefficient value and preserves the recovered function.
- For `t∈U∩Z`, the decompositions `uz=(ut)(t⁻¹z)` act equally by `τ(t)⁻¹=ψ(t)`; omitting this inverse breaks the central-character specialization.
- Two noncommuting coefficient operators satisfy the inverse right-action order, rather than a left-action order; test the associated singleton Hecke cosets under inversion.

(Source: [KW09](#references) §7 (opening), pp.58–59, display (5).)

*Needs:* [GL2AutomorphicRepresentationsAndTransfer §§R17.3.8a–R17.3.8d](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738b-quaternionic-level-forms-evaluation-and-norms); [AutomorphicFormsOnReductiveGroups §7.6](../AutomorphicFormsOnReductiveGroups/README.md#76-central-character-algebraic-modular-forms); [R18.3.1 Definite quaternionic class set](#r1831-definite-quaternionic-class-set), [R18.3.2 Quaternionic integral weights](#r1832-quaternionic-integral-weights).

### R18.3.4 Neat-level reduction and base change

**Theorem.** If every effective `Γ_t` has order invertible in `O, S_{τ, ψ}(U, O)` is finite free and base change to every O-algebra A identifies `S(U, O)⊗A` with S(U, A). Thus reduction modulo the uniformizer is surjective. Taylor Lemma 1.1 ensures this when p>3 is unramified in F in its stated compact definite setup. For `p=2` or 3 use a specified auxiliary torsion-free level, not the automatic p>3 argument.

All stabiliser orders prime to p, or an explicitly constructed auxiliary effective torsion-free level.

*Proof route.* Apply the averaging idempotent `|Γ_t|⁻¹Σγ` to each finite free coefficient module. Its image is a direct summand and scalar extension commutes with the idempotent. Under the alternative hypothesis every effective `Γ_t` is trivial, so no averaging is needed; such levels are supplied by §R18.3.16. The effective torsion-free case uses the explicitly constructed levels of §R18.3.16.

(Source: [Tay06](#references) Lemma 1.1 and Corollary 1.2, pp.738–739; [KW09](#references) §8.2, p.73; §8.4, p.77.)

*Needs:* [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms); Mathlib `Module.Free`, `Module.Finite`.

### R18.3.5 Perfect quaternionic pairing

**Theorem.** For a perfect τ-pairing satisfying the determinant/central-character similitude law and prime-to-p effective stabilisers, the sum over class representatives, weighted by `|Γ_t|⁻¹` and `ψ(Nrd t)⁻¹`, is a perfect O-pairing on S(U, O). For the standard differential pairing on `Sym^{k−2}`, require its factorial entries to be units (Taylor uses `2≤k≤p+1`). The adjoint of [UgU] is `ψ(Nrd g)[Ug⁻¹U]` with the matching coefficient action.

A perfect integral coefficient pairing and unit isotropy denominators; Taylor weight range only where invoked.

*Proof route.* Use the invariant direct-summand decomposition and average the coefficient pairing. Check representative independence using the similitude factor. Reverse the finite double-coset correspondence to compute its adjoint.

(Source: [Tay06](#references) §1, pp.741–742.)

*Needs:* [R18.3.4 Neat-level reduction and base change](#r1834-neat-level-reduction-and-base-change); [GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md#r1663-hilbert-cohomological-algebraic-weights); [§R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms).

### R18.3.6 Split Hecke normalization

**Comparison.** At `v∉S` with `D_v=M₂(F_v), U_v=GL₂(O_v)` and unramified coefficients, use AutomorphicFormsOnReductiveGroups §0.6's operators on invariants through `HeckeCoset` and specialize §R18.3.3's double-coset action: `T_v=[U diag(π_v,1) U], S_v=[U diag(π_v, π_v) U]=ψ(π_v)`. The arithmetic Satake polynomial is `X²−T_vX+q_vS_v`. The coefficient action extends to the selected Hecke monoid containing the level and cosets in use. All change-of-level and commuting away-place actions are supplied by that shared operator interface and checked with these local and coefficient conventions.

*Proof route.* Identify the opposite-Hecke action of GL2AutomorphicRepresentationsAndTransfer §R17.3.8d on `M(U,W_A)` with AutomorphicFormsOnReductiveGroups §0.6’s shared operator on invariants, and restrict to the central ψ-submodule. Its slash is `(f|δ)(g)=τ(δ)⁻¹f(gδ⁻¹)`; apply it to inverse cosets to obtain the present operators `Σ_i τ(δ_i)f(gδ_i)`. Transport multiplication through the double-coset inversion anti-involution, along with the coefficient determinant scalar `ν_alg(ϖ_v)^e` of GL2AutomorphicRepresentationsAndTransfer §R17.3.8a. Compute the `q_v+1` terms of `T_v` and the singleton central coset `S_v`, and match the arithmetic Satake normalization to R17.3. Inversion exchanges `T_v` with `S_v⁻¹T_v` and `S_v` with `S_v⁻¹` before this transport.

(Source: [KW09](#references) §7 (opening), p.59; §7.4, p.65.)

**Checks.**

- At a good split place with trivial coefficients, `T_v` has `q_v+1` terms.
- The central singleton acts by `ψ(π_v)`, fixing `S_v` rather than its inverse.
- Two noncommuting normalizing singleton cosets detect the opposite multiplication; inverse-coset transport restores the stated composition.

*Needs:* [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms); [AutomorphicFormsOnReductiveGroups §0.6](../AutomorphicFormsOnReductiveGroups/README.md#06-hecke-operators-on-invariants); [GL2AutomorphicRepresentationsAndTransfer §§R17.3.8a, R17.3.8d](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738d-hecke-operators-on-quaternionic-forms); Mathlib `HeckeCoset`, `IsHeckeTriple`.

### R18.3.7 Norm-factor forms and Eisenstein support

**Theorem.** For parallel weight 2 and compatible finite character, and equally for residual k-valued forms whose finite coefficient action is killed by the level, the forms factoring through Nrd are exactly the SL₂-invariant local branch under the strong-approximation hypotheses of KW §7.1. Their good-place Hecke eigenvalues give sums of characters, so their localization at a non-Eisenstein maximal ideal vanishes. Following KW §7, a maximal ideal m of `T_ψ(U)` is Eisenstein if `T_v−2` and `S_v−1` lie in m for all but finitely many places v split in a fixed finite abelian extension of F; non-Eisenstein means not Eisenstein. No Galois representation is constructed here.

Weight 2; strong approximation for D¹ at a chosen split finite place w, with hyperspecial w-level and trivial w-coefficient action. F is any totally real field in the following norm-fibre comparison.

For D/F totally definite and compact open H with hyperspecial `H_w` at the split place w, the norm-fibre comparison identifies the norm quotient of `D×\\D_f×/(D_f¹H)` with `Nrd(D×)\\A_{F,f}×/Nrd(H)`, and proves `Nrd(D×)=F_+×`, where `F_+×` is the totally positive subgroup. Thus a function invariant under H and `D¹(F_w)` factors through the finite narrow ray-class quotient `Q_H⁺=F_+×\\A_{F,f}×/Nrd(H)`. A fixed central character imposes the additional relation `h(a z²)=ψ(z)h(a)`; for trivial ψ it is the further quotient by adelic scalar squares. This relation does not replace `F_+×` by `F×`.

*Proof route.* Obtain the rational norm image from the local norm images and the Hasse–Minkowski scalar-representation theorem applied to the quaternion norm form: finite-place reduced norms are surjective, and real norms of D are positive. Use strong approximation for D¹ at w to pass from local invariance to constancy on these norm fibres. For a norm character χ the good operators have eigenvalues `(1+q_v)χ(π_v)` and `χ(π_v)²`. Over an algebraic closure of the residual field, every simple constituent of the finite abelian norm-quotient module is a character, even when its order is divisible by l. Class field theory gives a finite abelian extension splitting all these characters. This proves Eisenstein support without assuming a semisimple integral or residual character decomposition.

**Checks.**

- For `F=ℚ` at maximal finite level the positive norm quotient is trivial, and constants have `T_v=q_v+1`, `S_v=1`.
- For `F=ℚ(√3)`, D totally definite and unramified at every finite place, and maximal H, `Q_H⁺=Cl⁺(F)` has order two while `Cl(F)=1`. The Minkowski bound is `√12/2<2`; the equation `x²−3y²=−1` is impossible modulo 3, so there is no norm-minus-one unit. The nontrivial narrow character gives a nonconstant norm-invariant function in odd characteristic and survives the scalar-square quotient.
- A scalar z changes its norm argument by z²; a nontrivial ψ requires the displayed transformation law rather than an invariant function on the scalar quotient.
- If l divides the narrow quotient order, its function module need not split into characters, but every simple constituent still has the stated Eisenstein support.

(Source: [KW09](#references) §7 (opening), pp.59–60, definition of Eisenstein maximal ideals and proof of Lemma 7.1; [PRR23](#references) §1.5.2, Theorem 1.34, pp.43–44, for the rational norm image.)

*Needs:* [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `§4.2`; [GlobalQuadraticForms](../GlobalQuadraticForms/README.md) `§§5.5, 6.1`; [QuadraticFormInvariants](../QuadraticFormInvariants/README.md) `Layers 2, 6`; [ClassFieldTheory](../ClassFieldTheory/README.md) `Layer 12`, at the pin `TauCeti.ClassFieldTheory.rayClassField` and `TauCeti.ClassFieldTheory.rayClassArtinEquiv`.

### R18.3.8 Definite Ihara lemma over an arbitrary totally real field

**Theorem.** Let F be any totally real field and D/F a totally definite quaternion algebra, with associated group G, unramified at a finite place w. For a compact open `H⊂G(A_{F,f})` unramified at w, write `Y_H=G(F)\G(A_{F,f})/H` for the finite definite set, `H⁰(Y_H,F_l)` for `F_l`-valued functions on it, and S for a finite set of places containing those above l, the infinite places, w and every place where H or D ramifies. The anaemic Hecke algebra `T^S` acts by the double-coset operators `T_v` and `S_v` at the split places `v∉S`, and its central part acts through the effective central quotient `Z(A_{F,f})/(F×(H∩Z(A_{F,f})))`. For every non-Eisenstein maximal ideal m of `T^S⊗ℤ_l` the map `π₁*+π₂*: H⁰(Y_H,F_l)_m⊕H⁰(Y_H,F_l)_m→H⁰(Y_{H₀(w)},F_l)_m` is injective, and dually the two trace maps `H₀(Y_{H₀(w)},F_l)_m→H₀(Y_H,F_l)_m²` form a surjection. No parity condition on `[F:ℚ]` and no condition that l be unramified in F is imposed.

D is totally definite and split at w; H is compact open and unramified at w; l is any prime; m is non-Eisenstein in the sense of [R18.3.7 Norm-factor forms and Eisenstein support](#r1837-norm-factor-forms-and-eisenstein-support), applied to the Hecke algebra away from S.

The theorem has constant F_l coefficients and needs no central-character extraction. After proving the independent definite injectivity clause of §R18.4.21, restrict this injective map to any compatible character part; duality gives the homological character-quotient corollary. Exactness on longer sequences uses that injectivity clause, not the Ihara theorem.

*Proof route.* Use AdelicAlgebraicGroups §5.3, *quaternion-class-sets*, for the finiteness of `Y_H`, and GL2AutomorphicRepresentationsAndTransfer §§R17.3.8b and R17.3.8d for its evaluation and Hecke action, over arbitrary totally real F; apply fixed-central-character algebraic forms (§R18.3.3) only when taking the fixed-central-character part. The sets `Y_H` and `C_H` differ by the adelic central quotient; no even-degree hypothesis enters. Put `ω=diag(ϖ_w,1)`: `π₁` is induced by `x↦x` and `π₂` by `x↦xω⁻¹`, which is defined on `Y_{H₀(w)}` because `ωH₀(w)ω⁻¹⊂H`. If (f,g) lies in the kernel, then `f(x)=−g(xω⁻¹)` for all x; so f is invariant under H and under `ω⁻¹Hω`, since `f(xω⁻¹hω)=−g(xω⁻¹h)=f(x)` for h∈H, and these two groups together generate a group containing `H^w·SL₂(F_w)`. [MS19](#references) p.35 prints `g(xω)` at this step; with its own `π₂=ρ_{ω⁻¹}` (§2.11, p.10) the function `x↦g(xω)` is not invariant under `H₀(w)`, since `k=(1 1; 0 1)∈H₀(w)` has `ω⁻¹kω=(1 ϖ_w⁻¹; 0 1)∉H`. Apply norm-fibre comparison (§R18.3.7): strong approximation for D¹, split at w, makes f factor through `Nrd(D×)\\A_{F,f}×/Nrd(H)=F_+×\\A_{F,f}×/Nrd(H)`. Keep the separate relation `h(a z²)=ψ(z)h(a)` on a central-character part. The character-constituent argument of §R18.3.7 puts this entire narrow norm module on Eisenstein support; localizing at a non-Eisenstein m kills it, giving injectivity. Dualize for the trace statement.

**Checks.**

- Injectivity of `π₁*+π₂*` after localization at non-Eisenstein m, for every totally real F.
- For `F=ℚ` and D ramified at `{2,∞}, H` maximal: `Y_H` has one point; the kernel of `π₁*+π₂*` consists of the pairs `(f,−f)` with f constant, which are norm-factoring, so injectivity holds exactly after localizing away from the Eisenstein ideal.
- Without localization the map is not injective: the constant pair `(1,−1)` lies in its kernel.
- At maximal finite level over `ℚ(√3)`, the nonconstant narrow norm character of §R18.3.7 is another Eisenstein kernel branch in odd characteristic; replacing the narrow quotient by the trivial wide quotient loses it, even after imposing trivial central character.

(Source: [MS19](#references) §6.2, Theorem 6.8 and its proof, pp.34–35 (Definite Ihara lemma for a totally definite quaternion algebra over any totally real F, by SL₂-generation and strong approximation for the reduced-norm-one group; MS attribute earlier versions to Ribet over `ℚ` and to Taylor over F))

*Needs:* [AdelicAlgebraicGroups §5.3](../AdelicAlgebraicGroups/README.md#53-definite-quaternion-groups), *quaternion-class-sets*; [GL2AutomorphicRepresentationsAndTransfer §§R17.3.8b, R17.3.8d](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738d-hecke-operators-on-quaternionic-forms); [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization), [R18.3.7 Norm-factor forms and Eisenstein support](#r1837-norm-factor-forms-and-eisenstein-support); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `§3.4`, `§4.2`; [§R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms).

### R18.3.9 Definite Ihara degeneracy map

**Theorem.** At a finite place `w∉Σ` (so D is split at w), with w added to S for the Hecke algebra, compact U with hyperspecial `U_w` and a finite-dimensional residual coefficient module `W̄_τ` over k on which `U_w` acts trivially, the degeneracy map `S_{W̄_τ, ψ̄}(U, k)²→S_{W̄_τ, ψ̄}(U₀(w), k), (f₁, f₂)↦f₁+diag(1, π_w) f₂`, has kernel supported on the norm-factor Eisenstein branch. Hence it is injective after non-Eisenstein localization (KW Lemma 7.1). This theorem supplies the residual input to KW Corollary 7.5; arbitrary coefficient-algebra base change and an integral indefinite Ihara theorem are not consequences of Lemma 7.1.

F is totally real of even degree, p is unramified in F, and D/F is totally definite, with finite ramification set `Σ` as in KW §7. U is compact open. `W̄_τ` is a finite-dimensional continuous representation over the finite residue field k, with `ψ̄:A_{F,f}×/F×→k×` and `τ̄(z)=ψ̄(z)⁻¹` on `U∩A_{F,f}×`. The residual action factors through a finite quotient. `w∉Σ`, `U_w=GL₂(O_w)`, `U_w` acts trivially on `W̄_τ`, and the smaller level changes only its w-component to the Iwahori `U₀(w)`. The Hecke algebra omits w.

*Proof route.* Pass to an open subgroup that kills the finite residual coefficient action. A kernel relation then forces `f₁` to be invariant under `U·SL₂(F_w)`. Use generation by the two conjugate maximal compact subgroups at w, and apply strong approximation for the norm-one quaternion group. The resulting function factors through Nrd and is killed by non-Eisenstein localization. The integral control theorem [R18.4.3 Integral torsion and reduction criteria](#r1843-integral-torsion-and-reduction-criteria) uses this residual injectivity together with its separate equal-rank and characteristic-zero comparisons.

(Source: [KW09](#references) §7 (opening), Lemma 7.1, p.60.)

*Needs:* [R18.3.7 Norm-factor forms and Eisenstein support](#r1837-norm-factor-forms-and-eisenstein-support); [§R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms).

### R18.3.10 Quaternionic isotropy exponent bound

**Theorem.** For an auxiliary split place w∤p with hyperspecial local control, write `N_w=|GL₂(k_w)|`. The Sylow-p subgroups of all `Γ_t` have exponent dividing `2N_w` in the compact-level case and `4N_w` in KW’s allowed noncompact dyadic division-factor case. For compact U the reduced norm on `Γ_t(U)` maps to `T=((A_{F,f}×)²V∩F×)/(F×)²`, where `V=∏_{v<∞}O_v×`; this map need not be surjective. In the allowed noncompact case this norm sequence is asserted for `Γ_t(U⁰)` only, where U⁰ is the compact sublevel. Its target has exact sequence `0→O_F×/(O_F×)²→target→Cl(O_F)[2]→0`. Only finite p-subgroups, not the entire finite norm-one group, inject through reduction at the auxiliary place of residue characteristic different from p. The reduction kernel is pro-residue-characteristic. The norm sequence is left exact, with no surjectivity assertion onto its final square-class term.

U, V and the distinguished w satisfy KW §7.2. In the noncompact case `Γ_t(U⁰)` is normal in `Γ_t(U)` with elementary-two quotient, induced by `UZ/U⁰Z`; this gives the extra factor two in the exponent bound.

*Proof route.* Control the norm-one subgroup by injective reduction at w and divide by ±1. Bound the norm-square quotient by its unit/class-group two-torsion sequence. Combine exponents, distinguishing `p=2` and the extra elementary-two level quotient.

**Checks.**

- For compact U, all finite valuations of a reduced norm are even modulo scalar squares, as required by T.
- Let `F=ℚ(√17)` and `D=(−1,−1)_F`, with maximal orders containing i and j, full division factors at the two places above 2 and maximal compact units elsewhere. Then `b=i+j` has `b²=−2`, `Nrd(b)=2`, and defines an order-two class in `Γ_1(U)`. Its norm has odd valuation at both dyadic places, so it lies outside T and the class lies outside `Γ_1(U⁰)`. Scalar changes multiply the norm by a square and cannot repair its valuations.
- An elementary-two extension of a group with Sylow-p exponent dividing `2N_w` has Sylow-p exponent dividing `4N_w`, without a norm map on the whole extension to T.

(Source: [KW09](#references) §7.2, displays (6)–(7), pp.61–62.)

*Needs:* [R18.3.1 Definite quaternionic class set](#r1831-definite-quaternionic-class-set); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `§3.4`, `Layer 3`; Tau Ceti `NumberField.card_elementaryTwoQuotient_units`.

### R18.3.11 Base-changed local characters annihilate isotropy

**Theorem.** Let F′/F be totally real with w split and impose KW Lemma 7.3 residue-field divisibility at the chosen Iwahori places. Choose `χ₀` of p-power order equal to the p-part of `2p(4N_w)`, and `χ=χ₀^{4N_w}`. Then `χ` kills every effective stabiliser; it is nontrivial, and when `p=2` has order 4. Its local action is through the ratio a/d of the triangular reduction. This statement concerns a given F′ and local characters; choosing global auxiliary fields belongs to potential modularity.

The prescribed residue fields admit `χ₀`, and all isotropy exponents divide `4N_w`.

*Proof route.* Compute the norm-ratio image of a stabiliser using the exponent bound. Raise the local character to `4N_w` and verify it vanishes on that image. Check its remaining p-power order, including dyadic order four.

(Source: [KW09](#references) §7.3, Lemma 7.3 and its proof, pp.62–63.)

*Needs:* [R18.3.10 Quaternionic isotropy exponent bound](#r18310-quaternionic-isotropy-exponent-bound).

### R18.3.12 Quaternionic Taylor–Wiles level

**Construction.** For any finite Q away S with D split, `q_v≡1 mod pⁿ`, and fixed p-power N divisible by all Sylow-p isotropy exponents, let `Δ′_v` be the maximal p-quotient of `k_v×` and `Δ_v=Δ′_v/Δ′_v[N]`. Put `U′_v=Iwahori` and `U_v=ker(a/d:U′_v→Δ_v)`, with unchanged factors away Q. Then `U′_Q/U_Q=Δ_Q=∏_vΔ_v`. The quotient kills N-torsion; it is not the quotient by Nth powers.

N and Q are inputs; no existence or selection of Taylor–Wiles primes is claimed.

*Construction.* Use the cyclic residue-unit group to construct `Δ′` and its N-torsion quotient. Define the ratio on invertible triangular reductions and its open normal kernel. Identify the product quotient and lifts diag(h,1).

Its API:

- `Δ_Q` is the product of the maximal residue p-quotients modulo their N-torsion.
- `U′_Q/U_Q≅Δ_Q` via the product diagonal ratios.
- `U_Q` is open normal in `U′_Q`.
- For `Q′⊂Q` the level and diamond quotient forget the factors `Q\Q′`.

**Checks.**

- At `Q=∅, Δ_Q=1` and `U_Q=U`.
- For `Δ′=C₈` and `N=2, Δ=C₄`.
- For `Δ′=C₈` and `N=2` the quotient by Nth powers has order 2, and is the wrong quotient.

(Source: [KW09](#references) §7.4, p.63 (auxiliary levels before Lemma 7.4).)

*Needs:* [R18.3.10 Quaternionic isotropy exponent bound](#r18310-quaternionic-isotropy-exponent-bound); [§R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms); Mathlib `QuotientGroup.mk`.

### R18.3.13 Stabiliser equality at Taylor–Wiles level

**Theorem.** For the level above, every character of `Δ_Q` kills the effective isotropy at `U′_Q`; the effective stabilisers at `U_Q` and `U′_Q` agree. Consequently `Δ_Q` acts freely on the class-set fibres `C_{U_Q}→C_{U′_Q}`. The invariant coefficient modules attached to all twists have equal O-rank; modulo the uniformizer their identifications are Hecke-equivariant, while arbitrary integral twist identifications need not be.

N kills all p-isotropy exponents; `Δ_Q` is the quotient by `Δ′[N]`.

*Proof route.* Map stabilisers to residue p-quotients and use their exponent bound. Their images vanish in `Δ_Q`, so level reduction preserves isotropy. Compare coefficient invariants and free class-set fibres; distinguish integral and residual Hecke compatibility.

(Source: [KW09](#references) §7.4, proof of Lemma 7.4, display (8), pp.64–65.)

*Needs:* [R18.3.12 Quaternionic Taylor–Wiles level](#r18312-quaternionic-taylorwiles-level), [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms).

### R18.3.14 Integral diamond freeness

**Theorem.** Under KW Lemma 7.4’s coefficient and level hypotheses, `S_{τ, ψ}(U_Q, O)` is finite free over `O[Δ_Q]`, of `rank rank_O S_{τ, ψ}(U′_Q, O)`. On each free `Δ_Q`-orbit, the common finite-free invariant coefficient summand gives a regular `O[Δ_Q]` factor. The localized non-Eisenstein direct factors inherit freeness when the Hecke idempotent is `Δ_Q`-equivariant.

Invariant coefficient summands finite free as established in the KW setting; an arbitrary representation without this condition is not covered.

*Proof route.* Use the free orbit decomposition and equal stabiliser invariant modules. Identify each orbit module with `O[Δ_Q]⊗_O W^{Γ_t}`. Use locality of the p-group algebra over the local O-ring for finite projective localized factors.

(Source: [KW09](#references) §7.4, Lemma 7.4(2), p.64 (proof p.65).)

*Needs:* [R18.3.13 Stabiliser equality at Taylor–Wiles level](#r18313-stabiliser-equality-at-taylorwiles-level); Mathlib `MonoidAlgebra`, `Module.Free`.

### R18.3.15 Residual quaternionic Hecke ideal

**Construction.** Use AutomorphicFormsOnReductiveGroups §§5.8a, 7.3a's shared universal anemic algebra `𝕋^S = MvPolynomial ({v ∉ S} × Fin 2) O`, with its O-algebra-map eigensystems and kernel eigen-ideals. The polynomial algebra is a presentation; the faithful image of its action on the chosen quaternionic module is the acting Hecke algebra. Specialize its [`galoisAnemicEigenSystem`](../AutomorphicFormsOnReductiveGroups/README.md#58b-galois-eigensystems) to a continuous residual `ρ̄:G_E→GL₂(k)` unramified outside S: evaluate `T_v` at `tr ρ̄(Frob_v), S_v` at `q_v⁻¹det ρ̄(Frob_v)`, and coefficients by `O→k`, with arithmetic Frobenius and `q_v` invertible in k. Define `m_ρ̄` as the kernel. Surjectivity of coefficient reduction makes this a maximal ideal. For an acting quotient `𝕋^S/I`, the evaluation factors precisely under the explicit hypothesis `I⊆m_ρ̄`; prove existence and uniqueness of that factorization using the ideal quotient. A given residual representation does not imply this inclusion, and this construction supplies no automorphic eigensystem existence theorem. The polynomial kernel construction uses the layer’s arithmetic Frobenius dictionary and surjective coefficient reduction. CDN §4.1.3 motivates the abstract kernel, but its geometric reciprocity and `ψ=χ_cyc det ρ` convention are different; its displayed values are not the arithmetic normalization used here.

For the CDN application p>2, local `F=ℚ_p`, global E even degree with p completely split, `D₀` definite and finite-unramified; keep E distinct from the earlier auxiliary CM field. `q_v` is a unit in k; arithmetic Frobenius convention fixed.

*Construction.* Specialize the supplier’s universal presentation to the quaternionic good places and its eigensystem map to the given residual traces and determinants. Here O acts on k through the specified coefficient reduction, so polynomial evaluation is an O-algebra map. Use `V={v ∉ S}` as the variable index and Mathlib’s polynomial carrier directly, without introducing a second universal algebra. Use surjective coefficient reduction for maximality of the kernel. Galois-to-Hecke compatibility is not part of this target: the descent factorization through the acting Hecke algebra is constructed only under the explicit hypothesis that the relations of the acting quotient vanish under evaluation, and it is not inferred from a formal evaluation.

Its API:

- `T_v` evaluates to `tr ρ̄(Frob_v)`.
- `S_v` evaluates to `q_v⁻¹ det ρ̄(Frob_v)`.
- Surjective `O→k` makes the evaluation kernel maximal.
- For an acting quotient `𝕋^S/I` with `I⊆m_ρ̄`, the abstract evaluation factors uniquely through that quotient; the factorisation is constructed only under this explicit relation-kernel inclusion, and it commutes with polynomial evaluation.

**Checks.**

- In `k=F₇, q=3` and `determinant=6` give `S=2`.
- The arithmetic polynomial has constant term `qS=det ρ̄(Frob)`.
- The kernel of `Z→Q` is zero and not maximal; surjectivity cannot be dropped.
- In the acting quotient with relation `T_v=0, a` proposed trace value one prevents descent.

(Source: [CDN23](#references) §4.1.3, pp.48–49.)

*Needs:* [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization); [§R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms); [AutomorphicFormsOnReductiveGroups §§5.8a–5.8b, 7.3a](../AutomorphicFormsOnReductiveGroups/README.md#58a-universal-anemic-presentation-and-eigensystems); Mathlib `MvPolynomial.eval₂Hom`, `RingHom.ker`, `RingHom.ker_isMaximal_of_surjective`.

### R18.3.16 Effective neat level without a field-degree assertion

**Theorem.** For any compact open U, there is a compact open `U′⊂U` whose image in `PGL₁(D)(A_f)` is contained in a neat compact open subgroup. Every effective `Γ_t(U′)` is trivial. Thus evaluation identifies S(U′,O) with a finite direct sum of coefficient lattices and commutes with every O-algebra base change. This theorem imposes no bound on [F′:F] and makes no field extension.

U is compact. Neatness is imposed on the adjoint group, not just a faithful representation of `D×`.

*Proof route.* Apply the existing neat-level existence theorem to `PGL₁(D)`, and take an open compact subgroup of its inverse image inside U. The image of `Γ_t` is a finite subgroup of a neat arithmetic subgroup; neat torsion-freeness makes it trivial. Use the existing finite class-set and §R18.3.3 evaluation contracts, with `Γ_t=1`.

**Checks.**

- Central units of a real quadratic field survive in `D×` and disappear in the effective quotient.
- At `Γ=1` evaluation commutes with `O→k` even at `p=2`.
- Automatic p>3 neatness in Taylor’s all-finite-split/unramified setup is not asserted for arbitrary F,D.

(Source: [KW09](#references) §7 opening, pp.57–59, evaluation (5) (The finite effective stabilisers are precisely those whose triviality is needed); [Tay06](#references) Lemma 1.1 and Corollary 1.2, pp.738–739 (Distinguishes prime-to-p isotropy and its base-change conclusion from the stronger auxiliary projective-smallness argument))

*Needs:* [R18.3.1 Definite quaternionic class set](#r1831-definite-quaternionic-class-set), [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `§3.4`, `§4.3`.

### R18.3.17 Division valuation and central-character extension

**Construction.** For a nonarchimedean quaternion division algebra `D_v`, put `ν_D=v_v∘Nrd:D_v×→ℤ`, with `O_D×=ker ν_D`. Then `ν_D(F_v×)=2Z`, and `D_v×/(F_v×O_D×)≃ℤ/2ℤ`. For `ψ_v` unramified and a chosen `r∈O×` with `r²=ψ_v(Nrd Π)⁻¹`, where `ν_D(Π)=1`, the character `τ_r(g)=r^{ν_D(g)}` extends the trivial compact coefficient action and has `τ_r(z)=ψ_v(z)⁻¹` on scalars. The two extensions are r and `−r`. This is the coefficient action `τ`, so the associated right-translation eigenvalue is `r⁻¹`.

v is finite and `D_v` is division; `ν_D` is normalized to be surjective.

`ψ_v:F_v×→O×` is unramified. A square root is chosen after a finite coefficient extension if necessary; this extension is recorded.

*Construction.* Specialize the extended division valuation in PRR §1.4.2 to index two: twice that valuation equals v∘Nrd, has image Z, and its units are `O_D×`. A division uniformiser has norm valuation one. Central norm is its square. The scalar subgroup has even valuation and surjects onto 2Z, giving the parity quotient. An unramified central character is determined by the norm valuation; the square-root identity proves central compatibility and classifies all extensions trivial on `O_D×`.

Its API:

- `τ_r` is a character of `D_v×`: `ν_D` is additive, so `τ_r(gh)=τ_r(g)τ_r(h)`, and a central uniformizer π has `τ_r(π)=r²`.
- `ν_D` is additive and its kernel is `O_D×`.
- The quotient by scalar and compact elements is `ℤ/2ℤ`.
- `τ_r(g)=r^{ν_D(g)}` and `τ_r(Π)=r`.
- `τ_r(z)=ψ_v(z)⁻¹` for every scalar z.
- Extensions trivial on `O_D×` and compatible with `ψ` are exactly the roots r of the displayed square identity.
- A ring map carrying r and `ψ` transports the character; identity and composition agree.
- When `p=2` the choices r and `−r` have identical reductions, without being equal integrally.

**Checks.**

- For `ψ_v=1` the two values at `Π` are 1 and `−1`.
- For `ψ_v(Nrd Π)=4` in a coefficient ring containing 1/2, `r=1/2` satisfies central compatibility and `r=1` does not.
- A scalar uniformiser has `ν_D=2` and acts by r², as required by `ψ_v⁻¹`. For `r=2∈ℚ×`, the values at valuations 2 and −2 are 4 and 1/4, distinguishing the coefficient character from its inverse.
- Over `Z_2`, the characters with values ±1 at `Π` reduce to the same `F_2`-character.

(Source: [PRR23](#references) §1.4.2, pp.31–33, (1.16) and the uniformiser construction (For index two, twice the extended valuation is v∘Nrd, takes all integer values, and has the stated maximal compact kernel); [KW09](#references) §7 opening, pp.57–58; §7.1, Lemma 7.2 and remark, pp.60–61 (The full division factors and their uniformiser eigenvalues determine the dyadic coefficient extension and inverse Galois sign))

*Needs:* [R18.3.2 Quaternionic integral weights](#r1832-quaternionic-integral-weights); [SmoothRepresentationsOfLocalGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SmoothRepresentationsOfLocalGroups/README.md) `SR.0.4`; Tau Ceti `QuaternionAlgebra.normForm_coe`.

### R18.3.18 Dyadic division-place sign extensions

**Theorem.** At a dyadic division place with `U_v=D_v×`, its maximal compact `U_v⁰` has quotient `U_vF_v×/(U_v⁰F_v×)` of order two. For weight two, each choice of sign extends the compact coefficient action; over characteristic two the two reductions agree. With a set `Σ₀` of such places there are `2^{|Σ₀|}` sign choices. Compactness-based arguments must use `U⁰` and retain this quotient. Prove the local quotient by using the reduced-norm valuation: `O_D×` is its valuation kernel, a division uniformizer has reduced-norm valuation one, and a scalar uniformizer has valuation two. Modulo `F_v×` only the parity remains. This calculation supplies the two local coefficient extensions without an appeal to a local `GL₂` classification. Extend at an explicitly specified finite set of full division factors using chosen roots `r_v²=ψ_v(Nrd Π_v)⁻¹`. Changing signs gives `2^{|Σ′|}` extensions with identical dyadic reductions. For KW sign control take `Σ′=Σ`, including division places away from two. Values ±1 alone suffice only when the unramified central character value is one.

KW noncompact variant allowed only at the specified dyadic division factors; weight two.

*Proof route.* Use the local valuation on the division algebra and its centre-square valuation. Identify the effective quotient and its two characters. Take products and reduce signs in characteristic two.

Its API:

- Each extension restricts to the given compact coefficient action on `U_v⁰F_v×` and is compatible with the central character.
- Changing the sign at a place of `Σ₀` is an involution on the set of extensions; sign changes at distinct places commute, and changing no sign is the identity.
- The two extensions at a place have equal reductions to the residue field of characteristic two, with no change of coefficients.

**Checks.**

- Empty `Σ′` gives one extension.
- One factor gives two distinct integral actions with equal dyadic reduction.
- Over `ℤ₂`, take `ψ_v(Nrd Π_v)=9`: the roots `r=±1/3` are units, are distinct integrally and have equal reduction. Their right-translation eigenvalues are `±3`, whose squares are 9; `r=±1` fails scalar compatibility.

(Source: [KW09](#references) §7 (opening), pp.58–59.)

*Needs:* [R18.3.2 Quaternionic integral weights](#r1832-quaternionic-integral-weights), [R18.3.17 Division valuation and central-character extension](#r18317-division-valuation-and-central-character-extension); Tau Ceti roadmap [QuadraticFormInvariants, roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/QuadraticFormInvariants/README.md).

### R18.3.19 Finite quaternion local transfer needed by the definite comparison

**Finite-level comparison**. The local correspondence, character identity, norm-character/Steinberg comparison and twist compatibility are supplied by GL2AutomorphicRepresentationsAndTransfer §§R17.1.1–R17.1.4. The target here is their compatibility with the fixed split identifications, central character and finite-level Hecke actions of §§R18.3.2–R18.3.6.

Smooth admissible characteristic-zero representations over C; coefficient-field descent is a separate GL2AutomorphicRepresentationsAndTransfer §R16.6.3 contract.

Haar measures and the unnormalized split double-coset action are fixed; the elliptic character relation identifies corresponding representations.

*Comparison.* Apply the supplied correspondence with the fixed quaternion splitting and coefficient action. Its elliptic sign and its norm-character/Steinberg branch determine which representations contribute to the finite-level module; transport the unnormalized double-coset action through that identification.

**Checks.**

- A full `O_B×`-fixed division representation is unramified one-dimensional; its transfer is Steinberg, not an unramified principal series.
- An irreducible unramified principal series with two distinct Satake parameters is outside the classical division image.
- For `F=ℚ` the same local comparison at a ramified finite place has no field-degree restriction.

(Source: [JL70](#references) Theorem 4.3(i),(v) and the degree-one special-representation paragraph, p.66; Theorem 15.1, p.239 and its proof, p.248; Proposition 15.5, pp.246–248 (The local correspondence preserves central characters and twists; the degree-one case gives Steinberg. Proposition 15.5 proves the opposite elliptic-character relation, and Theorem 15.1 classifies the local image. Theorems 14.2 and 14.4 are global statements and do not supply this local character identity))

*Needs:* GL2AutomorphicRepresentationsAndTransfer §§R17.1.1–R17.3.9; [SmoothRepresentationsOfLocalGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SmoothRepresentationsOfLocalGroups/README.md) `SR.0.1–SR.0.2`, `SR.0.4`, `SR.3`, `SR.3.4`, `SR.3.3`.

### R18.3.20 Real weight and dual convention in quaternion transfer

**Finite-level comparison**. The real quaternionic/discrete-series correspondence is supplied by GL2AutomorphicRepresentationsAndTransfer §R17.1.3 and its cohomological convention by §R16.6.3. The target here is the inverse coefficient-action and norm-twist comparison for the integral form module of §R18.3.3.

`k≥2`; the parallel weight and algebraic central character satisfy the common parity condition.

Complexification is via a fixed embedding `K→C`; p-adic algebraic norm factors are transported with `ψ`, not erased.

*Comparison.* Import Tau Ceti’s existing SU(2) symmetric powers, dimensions, irreducibility and classification. Extend the existing type by the specified real norm character, using GL2AutomorphicRepresentationsAndTransfer §R16.6.3 algebraic-weight transport; SU(2) representation theory is imported from Tau Ceti. Match the parameters `η(x,y)` and `η′(x,y)` in BR Remark 9.6; their difference gives `k−1` and their central characters determine the norm twist. Use the evaluation functional on the dual coefficient type in Taylor’s construction to pin the inverse action.

**Checks.**

- `k=2` has coefficient rank one and discrete-series weight two.
- `k=4` has SU(2)-dimension three and discrete-series weight four.

- Changing `ψ` without the algebraic norm correction fails the central-character comparison.

(Source: [BR10](#references) §§9.2–9.3, pp.18–20, Remark 9.6; §13.1, p.32 (The real discrete-series and quaternionic type have matching parameters and the elliptic character sign); [Tay06](#references) Lemma 1.3 and its proof, pp.740–742 (Supplies the p-adic to complex conversion and the dual weight in the function realization); [Car86a](#references) §0.10, pp.411–412 (Specifies the quaternionic symmetric-power type including its norm twist))

*Needs:* GL2AutomorphicRepresentationsAndTransfer §§R17.1.1–R17.3.9; [R18.3.2 Quaternionic integral weights](#r1832-quaternionic-integral-weights); [GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md#r1663-hilbert-cohomological-algebraic-weights); Tau Ceti `TauCeti.SU2.symPower`, `TauCeti.SU2.finrank_symPower`, `TauCeti.SU2.isIrreducible_symPower`, `TauCeti.SU2.existsUnique_nonempty_equiv_symPower`.

### R18.3.21 Degree-two global inner-form spectral transfer

**Finite-level comparison**. Global transfer and multiplicity one are supplied by GL2AutomorphicRepresentationsAndTransfer §§R17.3.1–R17.3.6. The target here identifies the finite-level characteristic-zero decomposition of §R18.3.3 with the corresponding fixed-vector spaces, excluding its norm branch; it makes no assertion that integral lattices decompose.

Algebraic weights and central character are transported to C using GL2AutomorphicRepresentationsAndTransfer §R16.6.3 and the real-weight target; unitarise by the appropriate norm twist before applying the unitary theorem.

Only the classical square-integrable local image is included: the extended discrete transfer in BR also handles `GL₂` residual representations and cannot alone justify calling every image cuspidal.

The general inner-form assertion concerns a global division algebra B. For globally split `B=M₂(F)`, use identity on the cuspidal spectrum; dimension greater than one alone does not exclude Eisenstein representations.

*Comparison.* Apply the supplied transfer to the discrete decomposition and remove the one-dimensional norm summands. Evaluate the remaining summands on the coefficient dual and U-fixed vectors. The actual split double cosets give the `T_v` and `S_v` compatibility.

**Checks.**

- At weight two with trivial `ψ` the constant norm form is removed.
- At a split good place the polynomial remains `X²−T_v X+q_v S_v`.
- An integral congruence between cusp and norm branches does not imply an integral direct-sum decomposition.
- The globally split algebra is not an instance of the division-spectrum assertion; its noncuspidal Eisenstein representations are not silently called cuspidal.

(Source: [BR10](#references) Theorem 18.1 and Proposition 18.2, pp.44–45 (Proved global discrete transfer and its cuspidal/residual distinction replace reliance on the conjectural converse in the older source); [JL70](#references) Theorem 14.4, p.238; Theorem 16.1 and proof discussion, pp.252–254 (Classical quaternionic formulation; the converse proof is only sketched there, so this source alone is not used to close that direction); [Tay06](#references) Lemma 1.3, pp.740–741 (The definite all-finite-split case realizes exactly the weight space quotient by norm forms))

*Needs:* GL2AutomorphicRepresentationsAndTransfer §§R17.1.1–R17.3.9; [R18.3.19 Finite quaternion local transfer needed by the definite comparison](#r18319-finite-quaternion-local-transfer-needed-by-the-definite-comparison), [R18.3.20 Real weight and dual convention in quaternion transfer](#r18320-real-weight-and-dual-convention-in-quaternion-transfer), [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms), [R18.3.7 Norm-factor forms and Eisenstein support](#r1837-norm-factor-forms-and-eisenstein-support); [GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md#r1663-hilbert-cohomological-algebraic-weights); [AutomorphicSpectralTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AutomorphicSpectralTheory/README.md) `§4.5`, `§4.7`, `Layer 6`.

### R18.3.22 Definite Jacquet–Langlands realization

**Finite-level comparison**. The definite correspondence, split Hecke compatibility and rational-model comparison are supplied by GL2AutomorphicRepresentationsAndTransfer §§R17.3.7–R17.3.9. The target here transports the chosen actual coefficient realization to the finite integral module after inverting its uniformizer, compatibly with the pairing and inverse coefficient action of §§R18.3.3–R18.3.6.

Characteristic zero; exclude one-dimensional norm characters and fix embeddings/splittings.

*Comparison.* Decompose the finite-level module into automorphic representations of `D×` using the discrete-spectrum input of AutomorphicSpectralTheory Layer 4, as packaged in [R18.3.21 Degree-two global inner-form spectral transfer](#r18321-degree-two-global-inner-form-spectral-transfer). Match the infinity types by [R18.3.20 Real weight and dual convention in quaternion transfer](#r18320-real-weight-and-dual-convention-in-quaternion-transfer) and the local components at ramified places by [R18.3.19 Finite quaternion local transfer needed by the definite comparison](#r18319-finite-quaternion-local-transfer-needed-by-the-definite-comparison). Use the GL2AutomorphicRepresentationsAndTransfer §R16.4.5 rational-model comparison only after the coefficient field and descent obstruction have been handled.

**Checks.**

- For `F=ℚ` and D ramified at `{p,∞}`, a weight-two Steinberg cusp at p contributes with its maximal-division-level character partner.
- Constants in weight two lie in the norm branch and are excluded.
- A nonunit factorial or isotropy denominator prevents an integral perfect-pairing claim; the characteristic-zero comparison retains the explicitly chosen rational pairing.

(Source: [BR10](#references) §1.5, pp.5–7; §18.1, Theorem 18.1(a)–(b), pp.44–45, specialized to quaternion inner forms; [KW09](#references) §7, pp.59–60, finite-level application.)

*Needs:* GL2AutomorphicRepresentationsAndTransfer §§R17.1.1–R17.3.9; [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms), [R18.3.7 Norm-factor forms and Eisenstein support](#r1837-norm-factor-forms-and-eisenstein-support), [R18.3.21 Degree-two global inner-form spectral transfer](#r18321-degree-two-global-inner-form-spectral-transfer), [R18.3.20 Real weight and dual convention in quaternion transfer](#r18320-real-weight-and-dual-convention-in-quaternion-transfer), [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization); [AdelicAlgebraicGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdelicAlgebraicGroups/README.md) `§4.5`; [GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md#r1663-hilbert-cohomological-algebraic-weights).

### R18.3.23 Liftable reduction with isotropy

**Construction.** For each finite effective `Γ_t` acting on the O-free coefficient lattice W, let `L_t` be the image of `W^{Γ_t}⊗_O k→(W⊗_O k)^{Γ_t}`. Evaluation identifies the image of reduction `S(U,O)⊗k→S(U,k)` with the direct sum of these `L_t`. This reduction map is injective, but its image need not be all residual forms. Use the existing invariant submodule and image operations; `L_t` is a named application of them, not a new invariant theory.

O is a DVR; W is finite free; the effective action is integral and finite.

*Construction.* `W^{Γ}` is saturated in W because each invariance equation has torsion-free target W. Therefore reduction of the inclusion is injective. Evaluation commutes with reduction of actual integral functions and identifies its image term by term. Prime-to-p averaging gives surjectivity when `|Γ|` is a unit; retain only the image in general.

Its API:

- The image inclusion is a k-linear map into residual invariant coefficients.
- A residual invariant vector is in `L_t` exactly when it is the reduction of an integral invariant vector.
- The induced map `W^Γ⊗k→W_k^Γ` is injective for W torsion-free over a DVR. More generally, over any domain, if an invariant vector in a torsion-free representation is divisible by a nonzero scalar in W, its quotient is invariant too.
- If `|Γ|` is invertible, `L_t` equals the full invariant submodule. For any finite Γ over a commutative ring O with invertible `|Γ|`, an equivariant surjective O-linear coefficient map carries integral invariants onto target invariants by averaging; no torsion-free or residue-field hypothesis is needed for this assertion.
- Intertwining coefficient maps carry liftable vectors to liftable vectors; identity and composition are inherited from images.
- The global liftable subspace is the direct sum over class representatives, naturally under their transport.

**Checks.**

- The `Z_2` sign representation of `C₂` has zero liftable image but one-dimensional residual invariants.
- For a trivial `C₂` action on `Z_2` the liftable image is the full `F_2`.
- For `C₃` over `Z_2` averaging makes every residual invariant liftable. For the cyclic coordinate-shift action on `ℤ³`, both integral and mod-two invariants are diagonal, and every residual diagonal has an integral invariant lift.
- For the direct sum of the trivial and sign `Z_2` characters the liftable subspace has dimension one while residual invariants have dimension two. The same representation on `ℤ²` has liftable image `{(a,0):a∈F_2}` under coordinatewise reduction.

(Source: [KW09](#references) Lemma 7.4(1) and proof, pp.64–65 (The comparison is between images of integral reduction, not all residual forms); [Tay06](#references) Corollary 1.2, p.738 (Prime-to-p isotropy is the stronger situation where arbitrary base change is available))

*Needs:* [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms); Mathlib `Representation.invariants`, `Module.Free`, `Module.Finite`.

### R18.3.24 Common liftable image of Taylor–Wiles coefficient twists

**Theorem.** For a fixed admissible Q and exponent bound N, enlarge O to contain the values of all characters of `Δ_Q`. For every `χ:Δ_Q→O×`, evaluation at the same representatives identifies the underlying O-modules `S_{W(χ),ψ}(U′_Q,O)` with the same direct sum `W^{Γ_t}`; reduction gives identical Hecke-stable liftable subspaces in the residual form space. The integral identifications need not intertwine Hecke. Equal reduction images do not identify the entire residual form space when p divides an isotropy order.

`Q, U′_Q, U_Q` and `Δ_Q` use the N-torsion quotient convention. Here U′_Q is the Iwahori level of §R18.3.12, distinct from the compact sublevel U⁰ of §R18.3.10. Characters reduce to 1 in k.

*Proof route.* By the stabiliser theorem every `Δ_Q`-character restricts trivially to `Γ_t`. Evaluation gives identical invariant lattices; the reduction-image construction identifies the common liftable image. The generic Hecke sums reduce to the same operators because the p-power character values reduce to one; no integral Hecke equivariance is asserted.

**Checks.**

- `Q=∅` gives the identity image.

- The dyadic sign example still has residual vectors outside the liftable image.
- For a single auxiliary place, the character twist is a representation of U′_v through `U′_v/U_v=Δ_v`; the kernel level U_v and the compact dyadic sublevel U⁰ are different objects.

(Source: [KW09](#references) Lemma 7.4(1), pp.64–65 (Uses triviality on isotropy and the common reduction image, with a non-Hecke integral comparison))

*Needs:* [R18.3.12 Quaternionic Taylor–Wiles level](#r18312-quaternionic-taylorwiles-level), [R18.3.13 Stabiliser equality at Taylor–Wiles level](#r18313-stabiliser-equality-at-taylorwiles-level), [R18.3.23 Liftable reduction with isotropy](#r18323-liftable-reduction-with-isotropy).

### R18.3.25 Quadratic norm characters descend to dyadic auxiliary level

**Theorem.** Choose an exponent bound `N=2^b` with `b≥0`. If `v∈Q` has `v₂(q_v−1)=a≥n>b`, then every `u∈U_{Q,v}` has square determinant in `k_v×`. Consequently any quadratic idele character `χ` unramified outside Q and trivial at the prescribed other factors satisfies `χ(Nrd U_Q)=1`. Together with `Nrd(z)=z²` this makes the norm twist preserve level and central character.

`p=2`, weight two; the finite Q is given, lies away from 2 and the bad factors, and `q_v≡1` modulo `2ⁿ`.

`Δ_v=Δ′_v/Δ′_v[N]`, where `Δ′_v` is the maximal 2-power quotient of `k_v×`. The condition n>b is explicit.

*Proof route.* In the cyclic 2-primary group `C_{2^a}`, the kernel of the quotient by N-torsion is generated by the `2^{a−b}` power of a generator, hence lies in the squares. The odd-order part is also made of squares. For an Iwahori matrix, det modulo v is `a d=(a/d)d²`. Its diagonal ratio lies in that kernel, so its determinant is a square. Apply the local quadratic character to the norm; outside Q use its stated triviality or unramified unit condition. Scalars have square norm.

**Checks.**

- For `Δ′=C₈` and `N=2`, the ratio kernel is {0,4}, contained in the square subgroup {0,2,4,6}.
- For `N=1` the ratio kernel is trivial in the 2-primary quotient, hence still square; this edge case satisfies the determinant conclusion.
- At `Δ′=C₂,N=2` the whole ratio group survives as kernel and contains a nonsquare; the strict inequality a>b is essential.

(Source: [KW09](#references) §7.4, pp.63–64; §7.5 preceding Proposition 7.6, p.66 (Provides the quotient convention and uses square determinants to prove well-definedness of the twist))

*Needs:* [R18.3.12 Quaternionic Taylor–Wiles level](#r18312-quaternionic-taylorwiles-level); Tau Ceti `QuaternionAlgebra.normForm_coe`.

### R18.3.26 Dyadic reduced-norm twist

**Construction.** For `p=2` and a given quadratic character `χ:G_n/2G_n→O×`, split at S and infinity and unramified outside Q, with `2ⁿ>N` ensuring `χ(Nrd U_Q)=1`, define `T_χf(g)=χ(Nrd g) f(g)`. This O-linear involution preserves the weight, level and central character because `Nrd(z)=z²`. Existence of `χ` and selection of Q belong to the modularity-lifting arguments that use this construction.

`p=2`; `χ²=1`; prescribed `χ` is trivial on the level norms.

*Construction.* Multiply the fixed-central-character functions by `χ∘Nrd`. Check left `D×` invariance, level invariance and the square on the centre. Use `χ²=1` to obtain the inverse and verify reduction `χ≡1 mod` the dyadic maximal ideal.

Its API:

- `T_χf(g)=χ(Nrd g) f(g)`.
- `T_χ∘T_χ=id` for `χ²=1`.
- The central character remains `ψ` since `χ(z²)=1`.
- At residue characteristic two the reduction of `T_χ` is the identity.

**Checks.**

- The trivial `χ` gives the identity.
- A central scalar z contributes `χ(z²)=1`.
- An order-four character with `χ(z)=i` changes the scalar action by `−1` and does not preserve `ψ`.

(Source: [KW09](#references) §7.5, p.66, before Proposition 7.6.)

*Needs:* [R18.3.12 Quaternionic Taylor–Wiles level](#r18312-quaternionic-taylorwiles-level), [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms), [R18.3.25 Quadratic norm characters descend to dyadic auxiliary level](#r18325-quadratic-norm-characters-descend-to-dyadic-auxiliary-level); Mathlib `LinearEquiv`.

### R18.3.27 Dyadic twist and Hecke transport

**Theorem.** For the norm twist, `T_v` and `U_v` are multiplied by `χ(π_v), S_v` is fixed, and `(f|⟨h⟩)_χ=χ(h)⁻¹(f_χ|⟨h⟩)`. Since `χ≡1` modulo the dyadic uniformizer, the residual maximal ideal is preserved. These equations transport the localized Taylor–Wiles modules and their ranks and coinvariants as in Proposition 7.6, conditional on the given auxiliary character.

The dyadic norm-twist hypotheses and compatible local diamond lifts.

*Proof route.* Move the norm multiplier through each finite coset sum. Use norm of `diag(π,1)`, scalar `diag(π,π)`, and diag(h,1). Reduce the units modulo the dyadic maximal ideal and transport the localized free module.

(Source: [KW09](#references) Proposition 7.6, pp.66–67.)

*Needs:* [R18.3.26 Dyadic reduced-norm twist](#r18326-dyadic-reduced-norm-twist), [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization).

### R18.3.28 Unramified Iwahori root and degeneracy normalisation

**Theorem.** For an irreducible unramified principal series of `GL₂(L)` with normalized inducing characters `χ₁,χ₂`, its Iwahori fixed space has dimension two, with `U_v` eigenvalues `a=q^{1/2}χ₁(π), b=q^{1/2}χ₂(π)`. The spherical Hecke polynomial is `(X−a)(X−b)=X²−T_v X+q_v S_v`. When `a−b` is a unit in the local integral Hecke algebra, the selected root summand is separated integrally. In the right-translation convention the map `ξ_v(f)=A_v f−R_diag(1,π)f` lands in the summand reducing to `α_v`, where `A_v≡α_v` and `α_v≠β_v`.

v∤p, D split at v, `U_v=GL₂(O_v)`, and coefficients trivial at v.

The coefficient field contains the square root used for normalized induction; statements of T,S,U are independent of this auxiliary choice.

After localization `q≡1 mod p` and the two residual roots are distinct; Hecke algebras are completed so Hensel lifting applies.

*Proof route.* Use Taylor Lemma 1.6(2) for the local principal-series fixed-vector calculation and diamond action. On the two old vectors compute the U matrix in Taylor’s convention; the characteristic polynomial fixes the q S constant term. Lift the simple root by Hensel and apply the explicit `ξ_v` formula; the unit difference gives the complementary projectors.

**Checks.**

- At `q=1` modulo p, roots 1 and 2 in `F₃` are distinct and separate; two roots both equal to 1 do not.
- The constant term is qS, not S.
- The statement does not count a Steinberg component as a second spherical old vector.

(Source: [Tay06](#references) Lemma 1.6(2), pp.744–745; Lemma 2.2 and proof, pp.747–748 (The fixed-vector calculation and degeneracy matrix determine both selected-root and normalization conventions); [KW09](#references) §7.4 between Lemma 7.4 and Corollary 7.5, pp.65–66 (Records the selected root `ξ_v` in the quaternionic setting))

*Needs:* [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization); [SmoothRepresentationsOfLocalGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SmoothRepresentationsOfLocalGroups/README.md) `SR.2.2`, `SR.2.3`, `SR.3.4`.

### Examples

For weight two the coefficient module has rank one; for degree two and weight four it has rank nine; the derivative-normalized Sym² pairing has determinant ±4 and is not perfect over `ℤ₂`. In `C₈` with `N=2` the N-torsion kernel {0,4} gives the quotient `C₄`, while the subgroup of doubles gives `C₂`.

### Dependencies

This layer uses AdelicAlgebraicGroups (Layer 3, Layer 4, §4.5, §5.3); AutomorphicFormsOnReductiveGroups (§§0.6, 5.8a–5.8b, 7.3a, 7.6); GL2AutomorphicRepresentationsAndTransfer (R16.2.13, R16.4.5, R16.6.3, R17.1.1–R17.3.9); AutomorphicSpectralTheory (Layer 4, Layer 6); SmoothRepresentationsOfLocalGroups (SR.0.1–SR.0.2, SR.0.4, SR.2, SR.3); the Tau Ceti roadmaps ClassFieldTheory (Layer 12), GlobalQuadraticForms (§§5.5, 6.1), QuadraticFormInvariants; Tau Ceti `NumberField.card_elementaryTwoQuotient_units`, `QuaternionAlgebra.normForm_coe`, `TauCeti.ClassFieldTheory.rayClassField`, `TauCeti.ClassFieldTheory.rayClassArtinEquiv`, `TauCeti.SU2.existsUnique_nonempty_equiv_symPower`, `TauCeti.SU2.finrank_symPower`, `TauCeti.SU2.isIrreducible_symPower`, `TauCeti.SU2.symPower`; Mathlib `DoubleCoset.Quotient`, `DoubleCoset.eq`, `HeckeCoset`, `IsHeckeTriple`, `LinearEquiv`, `Module.Finite`, `Module.Free`, `MonoidAlgebra`, `MvPolynomial.eval₂Hom`, `QuotientGroup.mk`, `Representation`, `Representation.invariants`, `RingHom.ker`, `RingHom.ker_isMaximal_of_surjective`.

## Layer R18.4: Coefficient cohomology, Ihara's lemma and finite-level comparisons

Attach algebraic coefficient systems to the compact curves and compare their cohomology and Hecke actions, using the existing topological local-coefficient construction. Integral freeness and saturation need their own torsion and residual-vanishing hypotheses; a characteristic-zero transfer theorem does not supply them. The Ihara argument follows Manning–Shotton. It runs through a non-Eisenstein auxiliary prime, local deformation models, a Taylor–Wiles datum and a patched module with its flatness, and ends at the large-image residual lemma and its integral saturation. The Saito projector computes the weight of the coefficient summand of the auxiliary PEL family.

### R18.4.1 Quaternionic algebraic local systems

**Construction.** Specialize the shared automorphic local-system construction to `X_U` and a level-stable algebraic B×-representation W that is trivial on every rational scalar stabilizer `Γ_g∩F×`. Require its finite étale reductions to descend through the effective central kernel at every level and correspondence in use. On each complex component `Γ\H`, the Betti system is `(H×W)/Γ`; on the canonical curve the étale `O/lⁿ` systems descend the matching finite-level torsors, compatibly in n. Identify their pullbacks to the complex analytic curve using the fixed coefficient/dual convention. At split quaternionic p-level the rank-two Morita factor of H supplies the standard geometric representation on the framed cover; its coefficient constructions give local systems on the finite-level curve only when they satisfy these scalar-descent conditions. Parallel automorphic weight k uses the corresponding tensor and central twist of `Sym^{k−2}` constituents; automorphic weight two has the trivial rank-one coefficient system.

*Construction.* Import the generic coefficient-lattice and local-system descent API. Factor the arithmetic coefficient action through the effective scalar quotient before forming the associated bundle. Descend each finite reduction through that same kernel and compare the finite torsor descriptions. Apply generic Betti–étale comparison to the coefficient systems, retaining all embeddings and duals.

Its API:

- On `Γ\H` the system is the Γ-associated W-bundle.
- Reduction modulo `lⁿ` is the descended finite-level torsor coefficient system.
- Level pullback identifies the corresponding local systems.
- Trivial W gives the constant local system in both realizations.

**Checks.**

- The trivial rank-one representation gives the constant O-system.
- A rank-r lattice gives fibre rank r, not r times the covering degree.
- On a loop acting by `−1` on W, parallel transport is `−1`; the constant system is wrong when 2 is invertible.
- For `F=ℚ(√2)` the line `W=σ∘Nrd` fails scalar descent: take `u=(1+√2)^{2m}≡1 mod N` with m positive. It fixes H but acts by `σ(u)²≠1` on W. Every sufficiently deep tame level still contains such a unit.

(Source: [Car86](#references) §1.4, pp.159–160; §4.4, pp.186–188.)

*Needs:* [R18.2.3 Quaternionic p-divisible sheaf](#r1823-quaternionic-p-divisible-sheaf); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.1`; [GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md#r1663-hilbert-cohomological-algebraic-weights); Tau Ceti `TauCeti.LocalCoefficientSystem`.

### R18.4.2 Quaternionic finite-level cohomology

**Construction.** Apply the imported cohomology functors to define `M_U=H¹_et(X_U, F̄, L_O)` and `M_U^B=H¹_B(X_U(C), L_O)`, with continuous `G_F` action on the étale side and finite O-modules. The good-place and change-level Hecke correspondences act by coefficient transport followed by pullback and trace. The Betti–étale comparison is Hecke-equivariant; integral O-freeness is a separate theorem, not part of the definition.

The ordinary Betti/sheaf and integral Betti–étale identifications assume the topological hypotheses of ALS.F.3 stated in §R18.4.12 and the finite-cell completion comparison of §R18.4.12. The finite reductions and their derived adic comparison retain their finite-coefficient statements independently.

*Construction.* Import étale/Betti finiteness, coefficient comparison and pull-push for finite correspondences. Specialize all functors to the canonical quaternionic curve. Check compositions against generic Hecke convolution and away-place commutativity.

Its API:

- A correspondence acts by `p₂,*∘coefficientTransport∘p₁*`.
- Level pullback and trace compose with the degree on a finite étale cover.
- Betti–étale comparison intertwines the Hecke actions.
- `G_F` commutes with correspondences defined over F.

**Checks.**

- Constant rational coefficients on a connected genus-two curve give dimension 4.
- The identity correspondence acts as the identity.
- For a finite étale cover of degree d, `trace∘pullback=d` on cohomology.

(Source: [CDN20](#references) §5.2.1, proof of Proposition 5.2, pp.41–42.)

*Needs:* [R18.4.1 Quaternionic algebraic local systems](#r1841-quaternionic-algebraic-local-systems), [R18.2.10 Integral Hecke extensions](#r18210-integral-hecke-extensions); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.3`, `ALS.5a`; [EtaleCohomologyFoundations, §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EtaleCohomologyFoundations/README.md); [ClassicalAdicEtaleCohomology, §§1.1–1.5, 9.2–9.7, 11.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ClassicalAdicEtaleCohomology/README.md); [ComplexComparisonPartII, §§C6.3–C6.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexComparisonPartII/README.md).

### R18.4.3 Integral torsion and reduction criteria

**Theorem.** For a maximal ideal m of the good-place Hecke algebra, write `m*=ι(m)` for its corresponding ideal on the Tate-dual coefficients, where `ι(T_v)=S_v⁻¹T_v` and `ι(S_v)=S_v⁻¹`. If `H⁰(X, L_k)_m` and `H⁰(X, L_k∨(1))_{m*}` vanish, then the localized `H¹(X, L_O)_m` is finite free over O, `H²(X, L_O)_m` has no O-torsion, and `H¹(X, L_O)_m⊗k→H¹(X, L_k)_m` is an isomorphism. No equality `m=m*` is assumed. Proving these vanishings for the intended non-Eisenstein systems is an explicit quaternionic coefficient-system obligation; arbitrary non-Eisenstein language alone is not substituted for them.

O is the ring of integers of a finite extension of `ℚ_l`, and the algebraic coefficient lattice is U-stable with a specified central character, trivial on each rational scalar stabilizer, and has finite reductions descending through the effective central kernel as in §R18.4.1; an integral coefficient pairing is required where duality is used. Generic integral coefficient long exact sequences, Poincaré duality, and compatible Hecke localization.

*Proof route.* For a uniformizer λ and residue field k, localize the coefficient sequence `0→L_O→L_O→L_k→0`, with first map multiplication by λ, at m. The first vanishing kills `H¹(X,L_O)_m[λ]`. Residual Poincaré duality pairs `H²(X,L_k)_m` with `H⁰(X,L_k∨(1))_{m*}`, so the second vanishing kills `H²(X,L_k)_m`. The coefficient sequence and Nakayama then give `H²(X,L_O)_m=0`. Finiteness over the DVR gives freeness of H¹, and the same sequence gives the reduction isomorphism, retaining m on the original coefficients and m* on the dual throughout.

**Checks.**

- For constant coefficients on a connected proper curve, unlocalized H⁰ is k, so the criterion needs a localization killing this term.
- The zero localized coefficient module gives the zero free H¹ and its reduction isomorphism.
- At `l=2` a rank-one sign monodromy becomes trivial modulo two; characteristic-zero H⁰ vanishing alone does not supply the residual criterion.
- A good-place eigensystem `(T_v,S_v)=(1,2)` over `F₇` has adjoint `(4,4)`. These maximal ideals differ, so vanishing of the dual group at m cannot replace its vanishing at m*.

(Source: [MS19](#references) §§2.9–2.10, Propositions 2.3–2.4 and their proofs, pp.9–10, for the Eisenstein property of `H⁰` and `H²` with coefficients, the curve duality `H²(X,A)≅H⁰(X,A∨)∨` and the adjoints `S_v*=S_v⁻¹`, `T_v*=S_v⁻¹T_v`; [NT16](#references) Proposition 3.7(3), pp.31–32, for inverse-double-coset adjoints. The freeness of `H¹`, the vanishing of `H²` and the reduction isomorphism follow from the coefficient sequence as in the proof route.)

*Needs:* [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology); [ArithmeticLocallySymmetricSpaces, ALS.5a.4](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md#als5a4-hecke-adjoints-inverse-double-cosets-and-restrictioncorestriction); [EtaleCohomologyFoundations, §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EtaleCohomologyFoundations/README.md); [ClassicalAdicEtaleCohomology, §§1.1–1.5, 9.2–9.7, 11.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ClassicalAdicEtaleCohomology/README.md); [ComplexComparisonPartII, §§C6.3–C6.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexComparisonPartII/README.md).

### R18.4.4 Quaternionic cohomological duality

**Comparison.** Specialize Poincaré duality to obtain the perfect rational pairing `H¹(X, L_E)×H¹(X, L_E∨(1))→E`. At integral level the duality is a derived duality; it gives a perfect O-pairing on localized H¹ only under the preceding torsion/vanishing criteria and a chosen perfect coefficient lattice pairing. Pullback is adjoint to trace, and Hecke adjoints reverse the correspondence with its coefficient similitude factor.

*Proof route.* Apply generic smooth proper curve duality and the coefficient evaluation map. Compare to Betti cup product and oriented fundamental class. Reverse the correspondence and invoke the integral torsion criterion when asserting perfection over O.

(Source: [NT16](#references) Proposition 3.7(1)–(3), pp.31–32, for the derived Verdier duality and its exchange of `[UgU]` with the transpose of `[Ug⁻¹U]`; [MS19](#references) §2.9, proof of Proposition 2.3, p.10, for the curve duality and the adjoints `S_v*=S_v⁻¹`, `T_v*=S_v⁻¹T_v`.)

*Needs:* [R18.4.3 Integral torsion and reduction criteria](#r1843-integral-torsion-and-reduction-criteria); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.3`, `ALS.5a`; [EtaleCohomologyFoundations, §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EtaleCohomologyFoundations/README.md); [ClassicalAdicEtaleCohomology, §§1.1–1.5, 9.2–9.7, 11.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ClassicalAdicEtaleCohomology/README.md); [ComplexComparisonPartII, §§C6.3–C6.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexComparisonPartII/README.md).

### R18.4.5 Cohomological degeneracy maps

**Construction.** At w with B split, hyperspecial level and coefficient system unramified at w, the two canonical maps `X_{U₀(w)}→X_U` induce `δ=(δ₁*, δ₂*):M_U²→M_{U₀(w)}`. Their trace maps give the dual degeneracy map. They commute with `G_F` and away-w Hecke operators; the pullback/trace composition matrix is obtained from the local double-coset computation with degree `q_w+1`. Integral injectivity and saturated image require an Ihara theorem with explicit hypotheses, and are not inferred from the definite Lemma 7.1.

O is the ring of integers of a finite extension of `ℚ_l`, and the algebraic coefficient lattice is U-stable with a specified central character, trivial on each rational scalar stabilizer, and has finite reductions descending through the effective central kernel as in §R18.4.1; an integral coefficient pairing is required where duality is used. The coefficient action extends to the local semigroup; the two level morphisms use a specified `diag(1, π_w)`.

*Construction.* Build the two maps by intersection of U with its conjugate. Transport the coefficient sheaf and apply generic pullback and trace. Compute the degree and off-diagonal double cosets; use the integral Ihara input separately.

Its API:

- `δ` maps (a, b) to `δ₁*a+δ₂*b` with transported coefficients.
- The reverse map is the pair of coefficient-compatible traces.
- Both maps intertwine all Hecke correspondences away w.
- Each hyperspecial-to-Iwahori map has degree `q_w+1`.

**Checks.**

- For residue field `F₂` the covering degree is 3.
- The diagonal trace–pullback composition is `q_w+1`.
- At a division place there is no hyperspecial `GL₂-to-Iwahori` map of this shape.

(Source: [KW09](#references) §7, Lemma 7.1, p.60, definite analogue only; curve pullback and trace use the canonical level maps and proper-smooth cohomology functoriality.)

*Needs:* [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology), [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.3`.

### R18.4.6 Finite-level invariants and trace control

**Theorem.** For a finite effective étale Galois level cover `X_{U′}→X_U` with group `Δ` of order invertible in the coefficient ring and compatible local systems, pullback identifies `H¹(X_U, L)` with `H¹(X_{U′}, L)^Δ` and `|Δ|⁻¹trace` is its inverse on invariants. When p divides `|Δ|`, replace this assertion by the Hochschild–Serre spectral sequence and coefficient torsion terms; no unconditional integral invariants equality is asserted.

O is the ring of integers of a finite extension of `ℚ_l`, and the algebraic coefficient lattice is U-stable with a specified central character, trivial on each rational scalar stabilizer, and has finite reductions descending through the effective central kernel as in §R18.4.1; an integral coefficient pairing is required where duality is used. Cover finite étale on the generic fibre and genuinely effective; `|Δ|` invertible for the displayed equality.

*Proof route.* Apply the generic Cartan–Leray/Hochschild–Serre sequence. Average the finite group to kill higher group cohomology. Check trace/pullback and their equivariance under the away-level Hecke algebra.

**Checks.**

- The identity cover has `Δ=1` and normalized trace is the identity.
- For a degree-two cover with 2 invertible, trace composed with pullback is twice the identity and the inverse on invariants uses division by two.
- At residue characteristic two that averaging operator is unavailable; the Hochschild–Serre terms must be retained.

(Source: [YZ18](#references) §4.2, construction of the coarse models, p.565.)

*Needs:* [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology), [R18.2.2 Effective small level and genus](#r1822-effective-small-level-and-genus); [EtaleCohomologyFoundations, §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EtaleCohomologyFoundations/README.md); [ClassicalAdicEtaleCohomology, §§1.1–1.5, 9.2–9.7, 11.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ClassicalAdicEtaleCohomology/README.md); [ComplexComparisonPartII, §§C6.3–C6.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexComparisonPartII/README.md).

### R18.4.7 Hecke action on quaternionic connected components

**Construction.** For a sufficiently small level K of an indefinite quaternion division algebra D/F split at exactly one real place, retain every geometric connected component. Reduced norm identifies their indexing torsor with `C_K=F_{f}^{×}/(F^{×,+}ν(K))`. On the free finite A-module `A[C_K]`, at v outside the discriminant, level and coefficient-action set, `T_v` acts by (`q_v+1`) times translation by the class `c_v` of a uniformizer, and `S_v` by translation by `c_v²`. On a component character `χ` the spherical polynomial is `(X−χ(c_v))(X−q_vχ(c_v))`. This is a geometric component-action specialization of the existing `GL₂` Hecke normalization.

F totally real; D division and split at exactly one real place; K sufficiently small in the effective central quotient.

A finite coefficient algebra; the two spherical double cosets have `volume(K_v)=1`; translations use the right-level convention.

*Construction.* Use canonical quaternionic components and reduced-norm strong approximation to obtain the finite component torsor. Every representative in `K diag(π_v,1) K` has norm class `c_v`, and the double coset has `q_v+1` right cosets. The scalar double coset has norm class `c_v²`. Extend these permutations A-linearly; the character calculation agrees with §3a.1’s polynomial `X²−T_vX+q_vS_v`.

Its API:

- `T_v[e_c]=(q_v+1)[e_{c c_v}]`.
- `S_v[e_c]=[e_{c c_v²}]`, so `S_v` is invertible.
- At `χ` the two roots are `χ(c_v)` and `q_vχ(c_v)`.
- Extend the right permutation of the finite component torsor to `A[C_K]` by A-linearity; an equivariant identification of torsors induces the corresponding module isomorphism.
- A-linear maps out of `A[C_K]` are equal if they agree on every component basis vector.
- Translation by 1 is the identity; translation by c then d is translation by cd, and translation by `c⁻¹` is its inverse. The dual function model acts by f(xc).
- `A→B` sends each basis vector to the same indexed B-basis vector and commutes with T and S; identity and composite coefficient maps agree.

**Checks.**

- For `C_K=1` and `A=F_7, q_v=3, T_v=4` and `S_v=1`.
- For `C_K` cyclic of order 3 and `c_v` a generator, `S_v` is a nonidentity permutation.
- Multiplying `π_v` by `O_v×` leaves both operators unchanged.

(Source: [MS19](#references) §§2.7–2.9 and proof of Proposition 2.3, pp.8–10 (The component Hecke action forces a reducible unramified characteristic polynomial))

*Needs:* [R18.1.3 Canonical quaternionic curve and uniformization](#r1813-canonical-quaternionic-curve-and-uniformization), [R18.4.1 Quaternionic algebraic local systems](#r1841-quaternionic-algebraic-local-systems); [IntegralHeckeAndGaloisDeterminants](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/IntegralHeckeAndGaloisDeterminants/README.md) `§3a.1`.

### R18.4.8 Residual Eisenstein vanishing

**Theorem.** Let `L_k` be the finite k-local system from a continuous finite-image K-representation, trivial on `K∩Z(F)`, whose action factors through finitely many finite places. Let m be a maximal ideal of the away spherical Hecke algebra with associated absolutely irreducible residual two-dimensional representation. Then `H⁰(X_K,L_k)_m=H²(X_K,L_k)_m=0`. The same conclusion holds for `L_k∨(1)` at the adjoint ideal m*. No bound on the algebraic weight relative to l is required.

The compact curve, level and all components satisfy [R18.4.7 Hecke action on quaternionic connected components](#r1847-hecke-action-on-quaternionic-connected-components).

k is a finite field of characteristic l; the associated residual representation is given in the matched cohomological Hecke/Frobenius convention.

*Proof route.* Trivialize `L_k` at a finite normal finer level. Degree-zero sections embed in component sections with fibre coefficients; their good-place Hecke characters have the reducible polynomial computed by [R18.4.7 Hecke action on quaternionic connected components](#r1847-hecke-action-on-quaternionic-connected-components). Use existing ray-class reciprocity (with inverse arithmetic Artin map for the stipulated geometric convention) to realize each component character as `η` on `G_F`. Its two cohomological Frobenius roots give `η⊕ε⁻¹η`. Chebotarev density and semisimple reconstruction contradict absolute irreducibility for a character supported at m. This is Proposition 2.4’s argument, without assuming the level quotient semisimple. Use curve duality and the adjoint involution to transfer the degree-zero calculation for `L_k∨(1)` at m* to degree two for `L_k` at m.

**Checks.**

- A residual Eisenstein ideal can have `H⁰≠0`; irreducibility is indispensable.
- Use no idempotent averaging over a quotient of order divisible by l.

(Source: [MS19](#references) Propositions 2.3–2.4, pp.9–10 (Constant and finite local coefficient cohomology in degrees zero and two has Eisenstein support))

*Needs:* [R18.4.7 Hecke action on quaternionic connected components](#r1847-hecke-action-on-quaternionic-connected-components); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.4.10`, `ALS.5a.4`; [IntegralHeckeAndGaloisDeterminants](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/IntegralHeckeAndGaloisDeterminants/README.md) `§1.2`; [ClassFieldTheory](../ClassFieldTheory/README.md) `Layer 12`, at the pin `TauCeti.ClassFieldTheory.rayClassArtinEquiv`; Tau Ceti roadmap [Chebotarev, layer 10 dirichlet density chebotarev](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/Completed/Chebotarev/README.md#layer-10-dirichlet-density-chebotarev).

### R18.4.9 Adjoint Hecke localization and integral duality

**Comparison.** For finite free O-local coefficients on the compact curve, the integral Poincaré pairing pairs the m-factor of `H¹(L_O)` with the m*-factor of `H¹(L_O∨(1))`, where m* is the image of m under the anti-involution `T_v*=S_v⁻¹T_v` and `S_v*=S_v⁻¹`. Non-Eisenstein support is preserved by this involution. Under residual degree-zero vanishings on the two factors the pairing is perfect over O, and pullback is adjoint to trace. No equality `m=m*` is assumed.

O is the valuation ring of a finite extension of `ℚ_l`; the coefficients and their dual descend through the effective level.

The residual system and its adjoint factor have vanishing `H⁰` as in [R18.4.8 Residual Eisenstein vanishing](#r1848-residual-eisenstein-vanishing).

*Proof route.* Identify the inverse double cosets: `diag(π⁻¹,1)` is centrally translated from `diag(π,1)`, giving `S⁻¹T`; invert the central scalar double coset to get `S⁻¹`. Apply the derived [R18.4.4 Quaternionic cohomological duality](#r1844-quaternionic-cohomological-duality) and [R18.4.3 Integral torsion and reduction criteria](#r1843-integral-torsion-and-reduction-criteria) to these two localized factors. After residual vanishings eliminate adjacent-degree obstructions, derived duality restricts to a perfect degree-one lattice pairing. The trace identity follows from generic finite-level duality.

**Checks.**

- A central character of order greater than two can have `m*≠m`; the target retains both factors.
- The degree-one pairing is integral only after the stated vanishings.

(Source: [MS19](#references) §2.7 and proof of Proposition 2.3, pp.8–10 (The Hecke adjoint involution relates degrees zero and two); [Mil](#references) Theorem 24.1 and Remark 24.2, pp.144–145 (Curve duality and the trace normalization are compatible))

*Needs:* [R18.4.4 Quaternionic cohomological duality](#r1844-quaternionic-cohomological-duality), [R18.4.3 Integral torsion and reduction criteria](#r1843-integral-torsion-and-reduction-criteria), [R18.4.8 Residual Eisenstein vanishing](#r1848-residual-eisenstein-vanishing); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.5a.2`.

### R18.4.10 Non-Eisenstein integral cohomology control

**Application**. For the finite free O-local system `L_O` on `X_K` and a non-Eisenstein maximal ideal m as above, `H⁰(L_O)_m=H²(L_O)_m=0, H¹(L_O)_m` is finite free over O, and `H¹(L_O)_m⊗_O k→H¹(L_k)_m` is an isomorphism. For every `n≥1` the analogous `O/λⁿ` coefficient reduction is an isomorphism. These statements apply at both hyperspecial and sufficiently small Iwahori levels with coefficients descending there.

All localized cohomology groups are finite O-modules as in the [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology).

Finite free coefficients and their residual dual satisfy [R18.4.8 Residual Eisenstein vanishing](#r1848-residual-eisenstein-vanishing).

*Proof route.* Apply [R18.4.8 Residual Eisenstein vanishing](#r1848-residual-eisenstein-vanishing) to `L_k` and its Tate dual, keeping the adjoint ideal. The coefficient exact sequence and Nakayama kill `H²(L_O)_m`; degree-zero torsion-free sections vanish by reduction. The same sequence makes `H¹(L_O)_m` λ-torsion-free. Apply the control theorem and the pinned PID finite-torsion-free freeness result. Induct on n using coefficient sequences to obtain every finite reduction.

**Checks.**

- The proof applies to all n, not merely rational coefficients.
- No corresponding unqualified freeness assertion is made for an open Hilbert variety.

(Source: [MS19](#references) Proposition 2.4, p.10, and §2.10, p.10 (Residual Eisenstein vanishing supplies the finite-level integral reduction needed for homology and cohomology); [Mil](#references) Theorem 24.1, p.144 (Duality controls the adjacent degree in the coefficient sequence))

*Needs:* [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology), [R18.4.3 Integral torsion and reduction criteria](#r1843-integral-torsion-and-reduction-criteria), [R18.4.9 Adjoint Hecke localization and integral duality](#r1849-adjoint-hecke-localization-and-integral-duality); Mathlib `Module.free_of_finite_type_torsion_free'`.

### R18.4.11 Finite-cover reduction for Ihara coefficients

**Theorem.** Let `H^w` be an open normal subgroup of `K^w` trivializing a finite k-representation `Λ` of `K^w`, trivial on `K∩Z(F)`. At a non-Eisenstein ideal, injectivity of the constant-coefficient degeneracy map at every sufficiently small finer `H^w` implies injectivity for `L_Λ` at K. The quotient `K^w/H^w` may have order divisible by l.

The degeneracy prime w is split for D and `K_w` is hyperspecial.

The coefficient action is away from w; the same normal subgroup is used at both w-levels.

*Proof route.* Use the finite-cover Hochschild–Serre sequence, not division by the covering degree. Its initial `H¹(Δ,H⁰(X_H,k)⊗Λ)` term vanishes after non-Eisenstein localization by [R18.4.8 Residual Eisenstein vanishing](#r1848-residual-eisenstein-vanishing); `H⁰` itself vanishes there. Identify H¹ at K with the Δ-invariants of the localized finer cohomology tensored with `Λ`. An equivariant injective degeneracy map remains injective after invariants.

**Checks.**

- A cover quotient of l-power order is an acceptance case; averaging is unavailable.
- Coefficients acting nontrivially at w are outside this reduction.

(Source: [MS19](#references) Lemma 6.4 and proof, p.34 (Finite local coefficients reduce to constant coefficients by Hochschild–Serre and degree-zero vanishing))

*Needs:* [R18.4.8 Residual Eisenstein vanishing](#r1848-residual-eisenstein-vanishing), [R18.4.5 Cohomological degeneracy maps](#r1845-cohomological-degeneracy-maps); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.6.2`.

### R18.4.12 Arithmetic coefficient adapter for twisted Betti cohomology

**Comparison.** Let R be a commutative ring and W a finite projective R-representation of the arithmetic component group. Assume the spaces are semi-locally contractible; for relative pairs (T,Z), assume Z closed and semi-locally contractible, and T compact Hausdorff when computing compact supports on T ∖ Z. Use finite covers of locally compact Hausdorff spaces for traces. Then the ordinary Betti local system `L_W` is compared with Tau Ceti’s existing twisted cochain complex applied to `L_(W∨)` and target R: its cochains take `Hom_R(W∨,R)`, identified with W by biduality. This yields `H^i_B(X_K,L_W)`, naturally for coefficient maps, level pullback and Hecke trace. Applying the existing complex to `L_W` itself would compute dual coefficients.

Finite projective fibres; effective small level; all arithmetic components and the prescribed local coefficient action retained. This includes finite free O-lattices and complex algebraic coefficient systems, with these same topological hypotheses.

For a complete DVR O with finite residue field and a compatible finite projective O-local system on a supplied finite CW model, or a finite relative Borel–Serre pair for compact support, also identify `C^•(X,W) ≃ Rlim_n C^•(X,W/λⁿ)`, compatibly with its sheaf realization, coefficient change, level maps, traces and support maps. This is the comparison used to pass from derived adic realizations to ordinary nonconstant O-cochains. For complex coefficients on the connected-compact quotient apply ALS.F.3 directly with the same topological hypotheses.

*Proof route.* Read the actual twisted complex: it is linear Yoneda applied to twisted chains and is contravariant in its coefficient local system. Use fibrewise finite-projective biduality to identify `Hom_R(W∨,R)` with W, with transport carried by the dual inverse action. Apply ALS.F.3 and ALS.1.4; identify covering transfer with the sum of the finitely many stalk maps under proper finite-fibre pushforward, and verify the trace square under the supplied comparison. For the complete DVR specialization use the supplied finite cellular model with local coefficients: each term is finite projective over O, is λ-adically complete and has surjective reductions. The termwise Mittag–Leffler property kills the derived-limit error on this bounded cochain model, not necessarily on its cohomology groups. Compare it naturally with singular cochains and the sheaf realization using ALS.F.3. Transport covering transfers, coefficient change and relative pairs through these comparisons; the arbitrary-stalk sheaf/singular resolution is supplied by ALS.F.3.

**Checks.**

- For W rank one with monodromy a unit u, the adapted coefficient transport is u; the unadapted Hom complex has `u⁻¹`.
- For the trivial rank-one representation, the adapter gives the ordinary constant R-cochain complex and identity coefficient transport.
- On a circle with an O-line of monodromy u, cellular cochains are `[O → O]` with differential `u⁻¹−1`, which is the normalization of AlgebraicTopology Layer 6 and of the pinned complex applied to `L_(W∨)`, and a unit multiple of `u−1`. Their derived inverse limit of reductions is this same complex, including when `u−1` is a nonunit and H¹ has torsion.
- For O = ℤ₂ and circle monodromy −1, both realizations give [ℤ₂ → ℤ₂] with differential −2, H⁰ = 0 and H¹ = 𝔽₂. Over ℂ the same differential is invertible and both groups vanish.
- For the interval relative to its two endpoints, the constant-coefficient map R → R² is diagonal, so relative H⁰ = 0 and H¹ = R, agreeing with compact supports on the open interval.
- For a two-sheeted cover the trace of (a,b) is a+b, hence trace after pullback is multiplication by 2, including over ℤ₂; no division by the degree is used.
- For `W=0`, the twisted cochains, and hence every cohomology group, are zero; no extra constant summand is inserted.

(Source: ArithmeticLocallySymmetricSpaces ALS.F.3 and ALS.1.4 (arbitrary-stalk sheaf/singular comparison), ALS.2.4 (finite relative models); ComplexComparisonPartII §§C6.1, C6.6 (finite local systems and derived adic realization); [Car86a](#references) §§2.1–2.2, pp.417–420 (Arithmetic representations define local systems on quaternionic components); [Mil](#references) Theorem 21.1 and Remark 21.2, pp.129–131 (Finite local coefficient étale/Betti comparison is compatible with the sheaf interpretation))

*Needs:* [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.F.3`, `ALS.1.4`, `ALS.1.1`, `ALS.2.4`, with the stated absolute and relative topological hypotheses; Tau Ceti roadmap [AlgebraicTopology, Layer 6: cohomology, products and manifold duality](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicTopology/README.md#layer-6-cohomology-products-and-manifold-duality); Tau Ceti `TauCeti.LocalCoefficientSystem`, `TauCeti.LocalCoefficientSystem.pullback`, `TauCeti.LocalCoefficientSystem.monodromyRepresentation`.

### R18.4.13 Finite-level Hilbert support comparison

**Comparison.** For a smooth finite-level Hilbert modular variety Y over a number field, algebraic integral coefficients from the Hilbert arithmetic local-system construction, and an embedding into C, finite `O/λⁿ` étale and Betti cohomology agree naturally in every degree, with ordinary and compact supports and the map `H_c^i→H^i`. Passing to compatible O-adic systems gives their derived integral comparison. Inner cohomology is the image of this support map; its rational Hecke eigenspaces use ALS.5a–ALS.5b. No compactness, integral torsion-freeness or degree-g concentration is inferred.

The level is small enough for a smooth scheme or the declared effective groupoid treatment; coefficients are genuinely defined on both sides. Any use of H4.17 as a coarse torsor retains its geometric-freeness hypothesis. A quotient-stack torsor alone supplies no integral invariants comparison on a coarse space.

Support comparisons, constructible extension by zero and inverse-system hypotheses are those of ComplexComparisonPartII §§C6.3–C6.6.

Identifying a derived O-adic realization with ordinary nonconstant O-cochains additionally assumes the topological hypotheses of ALS.F.3 stated in §R18.4.12 and uses §R18.4.12's finite relative model and completion comparison. Its rational ALS applications retain the topological hypotheses of ALS.F.3 stated in §R18.4.12 over the chosen characteristic-zero coefficient ring.

*Proof route.* Specialize the arithmetic-local-system and level-pullback targets to the Hilbert space, using the bidual adapter for existing Betti complexes. Import the finite étale/Betti support and trace-orientation comparisons from C6.3–C6.6; take the compatible derived O-adic system. Define the inner groups by the actual image of `H_c→H` and use functoriality to transport Hecke actions; the geometric boundary is not discarded.

**Checks.**

- For a proper smooth finite-level variety, `H_c^i→H^i` is an isomorphism and inner cohomology equals ordinary cohomology.
- For the support-comparison test `Y=𝔸¹` over an algebraically closed characteristic-zero field with constant finite nonzero coefficients, `H⁰` is the coefficient module whereas `H_c⁰=0`; their degree-zero image is zero. This tests the imported comparison before its Hilbert specialization.
- Zero coefficients give zero ordinary, compactly supported and inner groups in every degree.

(Source: [Mil](#references) Theorem 21.1 and Remark 21.2, pp.129–131 (Finite local coefficient comparison extends to constructible support calculations); [Del80](#references) Corollary 3.3.6, printed p.206 (Inner cohomology is the image between the two support theories, not the entire ordinary group))

*Needs:* [H3.8 Hecke isogenies between polarization components](#h38-hecke-isogenies-between-polarization-components), [H4.17 Finite-level torsors and diagonal exact sequences](#h417-finite-level-torsors-and-diagonal-exact-sequences), [R18.4.12 Arithmetic coefficient adapter for twisted Betti cohomology](#r18412-arithmetic-coefficient-adapter-for-twisted-betti-cohomology); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.1.1`, `ALS.1.2`, `ALS.5a.3`; [ComplexComparisonPartII, §§C6.3–C6.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexComparisonPartII/README.md#c63-finite-level-artin-comparison-for-constructible-coefficients).

### R18.4.14 GL₂ degeneracy Gram operator

**Definition.** For a commutative Hecke coefficient algebra A acting on an A-module `M, q∈N, T∈A` and `S∈A×`, define `G_(q,T,S)` on `M⊕M` by `(x,y)↦((q+1)x+S⁻¹Ty,Tx+(q+1)y)`. Put `Δ=(q+1)²−S⁻¹T²` and `J(x,y)=((q+1)x−S⁻¹Ty,−Tx+(q+1)y)`. Then `GJ=JG=Δ` id. The chosen ordering corresponds to `T=π_{2,*}π₁*`.

All scalar operations use the actual commuting Hecke image; S is a unit, not tacitly one.

*Construction.* Form the A-linear product map using scalar endomorphisms and the displayed four entries. Expand compositions to get the scalar `Δ`; commutativity cancels mixed terms. Match the central involution `T*=S⁻¹T` in the geometry below.

Its API:

- `pr₁G(x,y)=(q+1)x+S⁻¹Ty`.
- `pr₂G(x,y)=Tx+(q+1)y`.
- `GJ=JG=Δ` id.
- Extending scalars carries G, J and `Δ` to the same formulas over the new algebra.
- For an A-module M, commuting scalars `T∈A, S∈A×` and q, construct G,J as A-linear product maps with the displayed entries, and `Δ∈A`.
- Two product-valued linear maps are equal exactly when their first and second component maps agree; the displayed entries therefore determine G uniquely.
- Every A-linear `f:M→N` intertwines `G_M` with `G_N` and `J_M` with `J_N` under `f×f`; this includes identities and composites.

**Checks.**

- With `T=0` the matrix is (q+1) times identity, and `Δ=(q+1)²`.
- Over `ℚ`, `q=2, T=3, S=2` gives `G(0,1)=(3/2,3)`; removing `S⁻¹` fails.
- For `q=2,T=3,S=1` over `ℚ`, `Δ=0` and `G(1,−1)=0`.

(Source: [MS19](#references) §§2.6–2.7 and §2.11, pp.8,10–11 (Right-level maps and double cosets determine the two trace-pullback entries; the matrix is derived here with the central adjoint retained))

*Needs:* [R18.4.9 Adjoint Hecke localization and integral duality](#r1849-adjoint-hecke-localization-and-integral-duality); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.3.5–ALS.3.7`.

### R18.4.15 Geometric degeneracy Gram identity

**Theorem.** At a split hyperspecial prime w, take `ω=diag(π_w,1)`, `K_0(w)` with lower-left entry divisible by `π_w`, `π₁=ρ_1` and `π₂=ρ_(ω⁻¹)`. Both maps `X_(K_0(w))→X_K` have degree `q_w+1`. For coefficients acted on away from w, `δ=π₁*+π₂*:M²→M_0` and `δ†=(π_{1,*},π_{2,*})`. With `T_w=π_{2,*}π₁*` and `S_w` the central scalar double coset, `δ†δ=G_(q_w,T_w,S_w)`.

Use the maps and coefficient identifications of the [R18.4.5 Cohomological degeneracy maps](#r1845-cohomological-degeneracy-maps).

All cohomology is localized at an away Hecke ideal compatible with these maps; integral traces have their unnormalized degree convention.

*Proof route.* Count cosets for both maps, obtaining diagonal trace-pullback `q_w+1`. The composite `π_{2,*}π₁*` is the `diag(π_w,1)` double coset in the stipulated right-action convention. The reverse composite is its inverse double coset, centrally translated by `S_w⁻¹`. Substitute the four entries in [R18.4.14 GL₂ degeneracy Gram operator](#r18414-gl₂-degeneracy-gram-operator).

**Checks.**

- Changing the ordering of `π₁` and `π₂` transposes the off-diagonal entries; the declared ordering remains fixed.
- The double-coset identity holds before assuming residual Ihara.

(Source: [MS19](#references) §2.11, pp.10–11, with §2.7, p.8 (The two right-level degeneracy maps and the central spherical operator fix the normalization))

*Needs:* [R18.4.5 Cohomological degeneracy maps](#r1845-cohomological-degeneracy-maps), [R18.4.14 GL₂ degeneracy Gram operator](#r18414-gl₂-degeneracy-gram-operator), [R18.4.9 Adjoint Hecke localization and integral duality](#r1849-adjoint-hecke-localization-and-integral-duality); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.3.8`.

### R18.4.16 Unit-discriminant oldspace splitting

**Theorem.** If `Δ=(q_w+1)²−S_w⁻¹T_w²` is a unit in the localized Hecke image, then `r=Δ⁻¹Jδ†` is an integral left inverse of `δ`. Thus the old module `im δ` is a direct summand of `M_0` and `δ` is injective. With free `M_0` the quotient is O-free. The hypothesis `Δ∈A×` is sufficient for this splitting, not necessary for Ihara saturation.

[R18.4.15 Geometric degeneracy Gram identity](#r18415-geometric-degeneracy-gram-identity); all scalar operators commute and `Δ` is a unit.

The freeness conclusion additionally assumes O a DVR and `M_0` finite free.

*Proof route.* Use the adjugate identity to compute `rδ=Δ⁻¹JG=id`. The idempotent `δr` gives `M_0=im δ⊕ker r`. Finite direct summands of a free DVR module are finite torsion-free and hence free.

**Checks.**

`- Δ≡0 mod λ` does not prove failure of residual Ihara; no converse is asserted.

- The left inverse contains the central operator in J.

(Source: [MS19](#references) §§2.7 and 2.11, pp.8,10–11 (The trace and degeneracy operators supply the input; this unit-discriminant conclusion is an explicit algebraic deduction))

*Needs:* [R18.4.15 Geometric degeneracy Gram identity](#r18415-geometric-degeneracy-gram-identity); Mathlib `Module.free_of_finite_type_torsion_free'`.

### R18.4.17 Residual injectivity and DVR saturation

**Theorem.** For a DVR O with uniformizer `λ`, finite free O-modules M,N and an O-linear `f:M→N`, injectivity of `f mod λ` is equivalent to f being injective with finite free cokernel. Equivalently f is injective and im f is saturated in N. Here saturated means `λy∈im f` implies `y∈im f`; all nonzero scalars then have the same property.

O is a nonfield DVR; `λ` generates its maximal ideal; M and N are finite free.

*Proof route.* If `f mod λ` is injective, divide a purported kernel vector by its minimal coordinate valuation to contradict reduction. If `λy=f(x)`, reduction gives `x=λx′`; torsion-freeness of N gives `y=f(x′)`. Thus the cokernel has no λ-torsion, hence no torsion. Apply the pinned finite-torsion-free freeness theorem. Conversely a short exact sequence with a free cokernel stays exact after tensoring k, so `f mod λ` is injective.

**Checks.**

- Multiplication by `λ` on O is injective but has nonsaturated image and zero residual map.
- The assertion needs both source and target free; rational injectivity alone is insufficient.

(Source: [MS19](#references) Theorem 6.5, p.34, and §2.10, p.10 (The residual theorem is intended for integral localized modules; the equivalence here is the separate DVR algebra needed to deduce saturation))

*Needs:* Mathlib `IsDiscreteValuationRing`, `Module.free_of_finite_type_torsion_free'`.

### R18.4.18 Auxiliary unipotent prime

**Theorem.** Suppose `l>2, ρ̄:G_F→GL₂(k)` is absolutely irreducible with finite image whose order is divisible by l. Outside any prescribed finite set there is a split good prime q with `Nq≡1 mod l` and `ρ̄(Frob_q)` conjugate to a nonidentity unipotent matrix. This auxiliary prime is distinct from the Taylor–Wiles primes with distinct residual eigenvalues.

F totally real; k a finite field of characteristic l; extend k to contain the matrix entries.

The excluded set contains l, the discriminant, all level and coefficient-action primes, and the intended degeneracy prime w.

*Proof route.* Cauchy’s theorem gives an element of order l in the residual image; in dimension two it is a nonidentity unipotent, conjugate to `J=(1,1;0,1)`. In a finite extension containing the splitting field and `F(ζ_l)`, lift this element to `σ₀` and take `σ=σ₀^(1−l)`. Its residual matrix remains J and its cyclotomic character becomes one. Apply number-field Chebotarev to this conjugacy class. Inverting Frobenius changes to a conjugate nonidentity unipotent and leaves `Nq≡1` intact.

**Checks.**

- Requiring two distinct residual eigenvalues at this q would contradict its role.
- For an exceptional residual image this argument does not produce q.

(Source: [MS19](#references) Lemma 6.9 and proof, pp.35–36 (Chebotarev jointly prescribes a unipotent residual element and trivial residual cyclotomic value))

*Needs:* [R18.4.7 Hecke action on quaternionic connected components](#r1847-hecke-action-on-quaternionic-connected-components); Tau Ceti roadmap [Chebotarev, layer 10 dirichlet density chebotarev](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/Completed/Chebotarev/README.md#layer-10-dirichlet-density-chebotarev).

### R18.4.19 Local deformation models for quaternionic Ihara

**Construction.** For the auxiliary q, residual unramified J and fixed determinant `θ=ψε⁻¹`, choose `O=W(k)[ζ+ζ⁻¹]` with `ζ a` primitive lth root and `π=(ζ−ζ⁻¹)²`. The q-local fixed-determinant quotients are `R_ps=O[[X,Y₁,P,R]]/(X²Y₁−π), R_unip=O[[X,Y₂,P,R]]/(XY₂), R_nr=R_unip/(X)` and `R_N=R_unip/(Y₂)`. Their residual coordinates identify `Y₁=Y₂=Y`, with `k[[X,Y,P,R]]/(X²Y)→k[[X,Y,P,R]]/(XY)`. At v|l use `R_v`, the reduced O-flat quotient of the framed ring with determinant `θ` whose characteristic-zero points are the lifts that become semistable over the specified finite extension `L′/F_v` with parallel Hodge–Tate weights {0,1}. Spec `R_v` is equidimensional of relative dimension `3+[F_v:ℚ_l]` over O, that is, of Krull dimension `4+[F_v:ℚ_l]`. At v∤l the unrestricted fixed-determinant framed rings are O-flat of relative dimension 3.

l>2; at q the finite-order `ψ` is unramified and `det ρ̄=ψε⁻¹ mod π`.

O has the stated minimal ramification during the regular-model flatness argument. Unrestricted coefficient enlargement is made only after the argument by faithful flatness.

At v|l choose L′ making the finite set of local Weil–Deligne types with the prescribed `K_v⁰` invariants semistable and trivializing `ψ` there.

*Construction.* Apply the generic framed representability target, using local finite Galois cohomology for the finiteness hypothesis, then impose determinant `θ`. At q impose the inertia characteristic polynomials and the unipotent level-raising relation of MS §3.3. In its coordinates eliminate the determinant variable `δ`. Propositions 3.5–3.7 give the four-variable presentations and the common residual coordinate. `R_ps` is regular because its defining equation has uniformizer term; `R_nr` and `R_N` are formal power-series rings.

At v|l the quotient is constructed from Kisin's theorem, not from a predicate on points.

- Let E be the fraction field of `O`, `R^□` the framed lifting ring of `ρ̄|_{G_{F_v}}` over O, and `A=R^□[1/l]`. For each inertial type `τ` trivial on `I_{L′}` and the Hodge type `v₀` of parallel weights {0,1}, Kisin's Theorem (2.7.6) gives a quotient `A^{τ,v₀}` of A characterized on all finite E-algebras B: a map `A→B` factors through `A^{τ,v₀}` exactly when the specialized representation is potentially semistable of type `τ` and Hodge type `v₀`. Let `A^{L′-st}` be the union of these quotients over the finitely many such `τ`; this is Kisin's quotient for semistability over L′ with weights in [0,1].
- Put `R^{□,L′-st}=R^□/𝔞`, where 𝔞 is the kernel of `R^□→(A^{L′-st})_red`. It is O-flat, being a subring of a `ℚ_l`-algebra, and reduced, being a subring of a reduced ring.
- Its points in finite extensions of E are exactly the lifts that are semistable over L′ with weights {0,1}: Kisin's characterization at fields, together with the Jacobson property of A.
- Imposing determinant `θ` gives `R_v`. Because l>2, the framed ring is the completed tensor product of the fixed-determinant ring and the deformation ring of `det ρ̄` (MS (1)). At a point semistable over L′ with weights {0,1}, the determinant differs from `θ` by a residually trivial character that is unramified on `G_{L′}`. Its unique square root deforming the trivial character has the same property, so twisting identifies `R^{□,L′-st}` with `R_v` completed-tensored with the deformation ring of such characters. The generic fibre of that ring has dimension one: unramified twists, together with finitely many finite-order characters of the inertia of `F_v` that are trivial on the inertia of L′.
- Dimension: Kisin's Theorem (3.3.4) makes `Spec A^{τ,v₀}` equidimensional of dimension `d²+dim_E(ad D/Fil⁰ad D)=4+[F_v:ℚ_l]` for `d=2` and weights {0,1}, with a dense formally smooth open subscheme. Fixing `θ` removes this one-dimensional factor, so the generic fibre of `R_v` has dimension `3+[F_v:ℚ_l]`. A complete local O-flat domain has Krull dimension one more than its generic fibre, which gives Krull dimension `4+[F_v:ℚ_l]` on every component of `R_v`.

Its API:

- Reduction of `R_ps` maps onto `R_unip` modulo `π` with the same X,Y and smooth coordinates.
- `R_nr=R_unip/(X)` and `R_N=R_unip/(Y)`, with these branch labels fixed.
- `R_ps` is regular over the specified O; `R_nr` and `R_N` are formally smooth over O.
- A map from `R^□` to a finite extension of E factors through `R_v` exactly when the lift has determinant `θ` and becomes semistable with weights {0,1} over L′; `R_v` is reduced, O-flat, and the closure of these points.
- Continuous local O-algebra maps from `R_ps` to a complete separated local O-algebra B correspond to choices of `X,Y₁,P,R` in `m_B` satisfying `X²Y₁=π`; the analogous `R_unip` maps satisfy `XY₂=0`. Evaluation on these coordinates determines the map uniquely.
- The unrestricted framed `fixed-θ` ring represents continuous lifts in the chosen frame, naturally in Artinian O-algebras.
- Spec `R_v` is equidimensional of relative dimension `3+[F_v:ℚ_l]` over O, and its generic fibre has a dense formally smooth open subscheme.
- The unramified and N branch projections kill X and `Y₂` respectively, with their quotient universal properties; all smooth framing parameters survive these maps.

**Checks.**

- Modulo `π`, the class XY is nonzero in k[[X,Y]]/(X²Y) but zero in k[[X,Y]]/(XY).
- In the unramified branch `X=0` while Y remains a free coordinate; swapping the labels fails.
- The fixed-determinant q presentation has four variables; adjoining a free determinant coordinate changes its dimension.
- For `F_v=ℚ_l, R_v` has Krull dimension 5 and generic fibre of dimension 4; the framed quotient without the determinant condition has Krull dimension 6 and generic fibre of dimension `5=d²+[F_v:ℚ_l]`. A quotient whose count does not drop by one when `θ` is fixed has not removed the twisting factor.
- A characteristic-zero lift with weights {0,1} whose Weil–Deligne type is nontrivial on the inertia of L′ is potentially semistable but not a point of `R_v`; a quotient defined by potential semistability alone would contain it. L′ is chosen so that the types of all `K_v⁰`-fixed representations are trivial on its inertia.

(Source: [MS19](#references) display (1) and §§3.1–3.3, Remark 3.4 and Propositions 3.5–3.7, pp.13–17, for the fixed-determinant conversion, the regular principal-series model and the nodal unipotent model; §3.2, p.14, and §3.6, pp.17–18, for the use of the l-adic quotient and the choice of L′. [Kis08](#references) Theorem (2.7.6), p.534, for the potentially semistable quotient of a given type and Hodge type; Corollary (2.6.2), p.532, and the theorem of the introduction, pp.513–514, for semistability over a given finite extension; §(3.3.3) and Theorem (3.3.4), p.540, for the framed ring, equidimensionality, the dimension formula and the dense formally smooth open.)

*Needs:* [R18.4.18 Auxiliary unipotent prime](#r18418-auxiliary-unipotent-prime); [ArithmeticGaloisDuality](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticGaloisDuality/README.md) `D7.4`; [LocalGaloisDeformationRings, §§1.1, 1.15–1.16](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/LocalGaloisDeformationRings/README.md#11-the-local-framed-deformation-ring); [FiniteFlatGroupsAndIntegralPadicHodgeTheory, §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md#r0730-comparison-of-period-rings-and-realizations).

### R18.4.20 Finite-level Taylor–Wiles prime datum

The following three targets use the same totally real F, odd prime l, residual representation, fixed determinant and local conditions as the selection theorem below. The two image assumptions are absolute irreducibility over `F(ζ_l)` and the stated exceptional `l=5` exclusion; l may ramify in F.

**Theorem.** For each `n≥1` and each nonzero class in the adjoint dual Selmer group, construct a Frobenius conjugacy class outside S, trivial on `F(ζ_{lⁿ})`, whose residual representation has distinct eigenvalues and whose localization detects that class. Prove the detecting-element assertion using the image hypotheses, then apply Chebotarev to obtain arbitrarily many such primes.

**Checks.**

- A detected class has nonzero localization.
- A scalar Frobenius cannot replace the distinct-eigenvalue class.
- Ramification of l in F is allowed.

(Source: [MS19](#references) §4.2, Lemma 4.10, pp.22–24, and its reference to Kisin Proposition 3.2.5 for the detecting argument.)

**Theorem.** Successively choose detecting primes for a class in the common localization kernel until it vanishes. Pad to a fixed cardinal r with distinct primes having the same congruence and eigenvalue conditions. Export sets `Q_n` disjoint from S with zero modified adjoint dual Selmer group, chosen residual eigenvalues, and `Nv≡1 mod lⁿ`.

**Checks.**

- Zero initial dual Selmer still permits padding.
- Repeatedly detecting one already killed class does not kill an independent class.
- No prime in `Q_n` is the repeated-eigenvalue auxiliary q.

(Source: [MS19](#references) §4.2, Lemma 4.10, pp.22–24.)

**Theorem.** For these `Q_n` and the local models of §R18.4.19, compute the fixed-determinant global tangent and obstruction dimensions by the Selmer localization sequence and global duality. Construct uniform presentations with g variables and prove `dim R_loc=r+j−g+1`, where `j=4|Σ|−1`; adjoining the g variables gives dimension `r+j+1`. This is the numerical calculation for the same framed and unframed determinant θ.

**Checks.**

- Framing adds j parameters.
- Changing the determinant functor changes the count.
- The regular and nodal q-models have the dimensions of §R18.4.19 even when l ramifies in F.

(Source: [MS19](#references) §4.2, Lemma 4.10, pp.22–24.)

**Theorem.** For the large-image residual representation and exceptional `l=5` condition of [R18.4.32 Large-image residual Ihara lemma](#r18432-large-image-residual-ihara-lemma), fix finite S and local conditions as above. With `Σ` the framed finite places, `j=4|Σ|−1`, there exist integers r,g and sets `Q_n` outside S, `|Q_n|=r`, with `Nv≡1 mod lⁿ` and two distinct residual Frobenius eigenvalues at `v∈Q_n`. Choose one eigenvalue at each v. The framed fixed-determinant global ring `R_(S∪Q_n)^{□,θ}` admits a surjection `R_loc[[x₁,…,x_g]]→R_(S∪Q_n)^{□,θ}`. The unframed ring represents strict-equivalence deformations with the same determinant `θ`, and framing is formally smooth of relative dimension j. Set `R_∞=R_loc[[x₁,…,x_g]]` and `S_∞=O[[y₁,…,y_r,w₁,…,w_j]]`; `dim R_loc=r+j−g+1` and `dim R_∞=dim S_∞=r+j+1`.

`ρ̄|_(G_F(ζ_l))` absolutely irreducible; for `l=5` with projective image `PGL₂(F₅), ker` proj `ρ̄` is not contained in `G_F(ζ₅)`.

Finite-order `ψ` trivial on the central level, `θ=ψε⁻¹`, and exactly the same `θ` for framed and unframed functors.

The local deformation models and global ramification set satisfy MS §4.2, with `Σ` containing all l-adic places and auxiliary q.

*Proof route.* Use arithmetic Galois finiteness and generic representability to construct the global fixed-determinant strict and framed functors. Absolute irreducibility removes noncentral infinitesimal automorphisms, giving j frame parameters. The adjoint Selmer/dual Selmer calculation selects r Taylor–Wiles primes with chosen distinct eigenvalues and kills the dual Selmer obstruction. Construct the detecting-element and dual-Selmer-killing steps here as specified above, importing only Selmer structures. Apply the generic minimal-presentation and relation-bound algebra to obtain the uniform surjections and the displayed numerical dimension equality, as in MS Lemma 4.10.

**Checks.**

- The auxiliary q has repeated eigenvalues; `Q_n` has distinct eigenvalues and excludes q.
- A framed ring with determinant `θ` cannot map by forgetting frames to an unframed ring with determinant `ψ`.
- A totally real F ramified at l remains in scope; the selection uses the three theorems of this section (the detecting Frobenius class, the prime selection and the dimension count) here rather than the unramified-field supplier.

(Source: [MS19](#references) §4.2 and Lemma 4.10, pp.22–24 (Taylor–Wiles primes, global framed presentations and matching numerical dimensions are available under these image hypotheses))

*Needs:* GlobalGaloisDeformations §§3.3–3.7; [R18.4.19 Local deformation models for quaternionic Ihara](#r18419-local-deformation-models-for-quaternionic-ihara); [ArithmeticGaloisDuality](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticGaloisDuality/README.md) `R02.4.4`; [LocalGaloisDeformationRings, §§1.1, 1.15–1.16](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/LocalGaloisDeformationRings/README.md#11-the-local-framed-deformation-ring); [SelmerIwasawaCohomology](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SelmerIwasawaCohomology/README.md) `Layer 2`.

### R18.4.21 Exact central-character localization

**Theorem.** Let `Γ_K=Z(A_f)/(Z(F)(K∩Z(A_f)))` act freely at the sufficiently small effective level, and let A be a finite local `ℤ_l`-algebra. Put `A∨=Hom_Z_l(A,ℚ_l/ℤ_l)`, with A acting by precomposition with multiplication. The modules `H¹(X_K,A∨)_m` and `H⁰(Y_K,A∨)_m` are injective `A[Γ_K]`-modules. Thus ψ-parts are exact on the particular cohomological sequences with these injective kernels, and Pontryagin duality gives the corresponding homological character quotients, with inverse characters under contragredient duality. This remains valid when l divides `|Γ_K|` and supplies the central-character steps in the patching filtration. The symbol `A∨` denotes the coefficient Pontryagin dual, not `Hom_A(A,A)` or an unspecified dual of H¹.

m non-Eisenstein; `ψ` compatible with the central level and coefficients.

Smallness makes the finite central quotient action free, not just an action of an ineffective center.

The definite clause is independent of Ihara: a free finite Γ_K-set is a disjoint union of regular orbits, so its A∨-valued functions are a finite sum of coinduced injective modules. Localization at the commuting Hecke algebra is a direct summand here and preserves injectivity. This clause precedes the character-part corollary of §R18.3.8; the constant-coefficient Ihara theorem precedes that corollary independently.

*Proof route.* Apply the finite-cover Hochschild–Serre sequence to the free central quotient action. Degrees zero and two vanish after non-Eisenstein localization. Apply the `Hom_{A[Γ_K]}(-,H¹(X_K,A∨)_m)` calculation in MS Lemma 2.5 to arbitrary finite `A[Γ_K]`-modules. Non-Eisenstein concentration makes this functor exact, proving injectivity. On the definite side the free finite orbits give a coinduced module with injective coefficient cogenerator `A∨`. Take ψ-parts only in the sequences to which this injectivity applies. Pontryagin duality converts them to the homological quotient sequences with the contragredient character. Use the finite central group algebra and the residual central-character block in the final Nakayama step.

**Checks.**

- For A = 𝔽₂ and one free C₂-orbit, the function module has dimension 2; the generator swaps coordinates, its fixed subspace has dimension 1, and it is coinduced and injective without dividing by 2.
- For one fixed point instead, the trivial 𝔽₂[C₂]-module has dimension 1 and is not injective: the augmentation of the regular module has no equivariant section, since every fixed vector (a,a) has augmentation 0.

- A central quotient with l-torsion is allowed; the proof does not divide by its order.
- This statement concerns the localized arithmetic modules, not arbitrary `A[Γ_K]`-modules.
- For `A=k[x,y]/(x,y)²`, the socle of A has dimension two, so A is not self-injective. Its k-dual is an injective cogenerator. Replacing the coefficient Pontryagin dual by A would invalidate the general finite-algebra statement.

(Source: [MS19](#references) §1.4, p.7; §2.12 and Lemma 2.5, pp.10–11; end of proof of Theorem 6.5, p.38 (Central-character extraction is exact by injectivity, and the final character reduction is removed by Nakayama))

*Needs:* Mathlib `Representation.coind` and `Rep.resCoindAdjunction` (the definite free-orbit clause); [R18.4.8 Residual Eisenstein vanishing](#r1848-residual-eisenstein-vanishing); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.6.2`.

### R18.4.22 Auxiliary-prime integral types

**Construction.** Let `G_q=GL₂(k_q), B_q` its upper Borel, `q≡1 mod l, l>2` and O as in the local-model target. The permutation representation `Ind_(B_q)^(G_q)1` splits over O as `1⊕St_O`, where `St_O` is the sum-zero complement (q+1 is a unit). Choose a tame character `χ:k_q×→O[ζ]×` of exact order l. The characteristic-zero type `σ_ps=Ind(χ⊗χ⁻¹)` has an E-model by its Schur-index/descent result and an O-lattice with residual nonsplit sequence `0→1_k→σ_{ps,k}→St_k→0`. Fix this orientation of the lattice; the reverse extension is not interchangeable. Inflate all types through `GL₂(O_q)→G_q`.

The chosen E is the fraction field of `W(k)[ζ+ζ⁻¹]`; scalar extension to `E(ζ)` defines the inducing characters.

Prescribed central character is unramified at q, so its restriction to `GL₂(O_q)` matches the types.

*Construction.* Construct the permutation representation on `P¹(k_q)`; average only its q+1 basis coordinates, which is permissible since q+1 is a unit. Descend the self-inverse principal-series type from `E(ζ)` by its finite-group Schur-index theorem. Choose a lattice whose socle is `1_k` using the specified nonsplit-extension lattice theorem. Construct these two finite representation-theory comparisons here as part of the auxiliary-prime type target, using the smooth category supplied by SmoothRepresentationsOfLocalGroups SR.0. Reduce the chosen lattice; the order-l characters become trivial but the lattice reduction is the nonsplit extension, rather than a semisimple direct sum.

Its API:

- `Ind_B^G 1=1⊕St_O` with its constant and sum-zero inclusions.
- The specified lattice gives the exact nonsplit `0→1_k→σ_{ps,k}→St_k→0`.
- Inflation has trivial principal-congruence action and the prescribed unramified central restriction.
- Changing the selected lattice by homothety gives an isomorphic integral type and the same extension orientation.
- Realize `Ind_B^G 1` as O-valued functions on `P¹(k_q)`, constants as the trivial summand and `St_O` as the kernel of the coordinate sum.
- Since `q+1∈O×`, the mean `(q+1)⁻¹Σ_x f(x)` is a G-equivariant retraction onto constants; its complement projects onto `St_O`. Both projections are idempotent and sum to the identity.
- The selected stable lattice in the E-model of `σ_ps` is characterized up to homothety by residual trivial socle; its quotient is `St_k` and the extension is nonsplit.

**Checks.**

- For `q=11,l=5` the dimensions are 1,11,12 and 12 is a unit in O.
- The residual principal-series lattice has trivial socle and a nonsplit Steinberg quotient; replacing it by `1⊕St` fails.
- For `l=2` and q odd, q+1 is not a unit; the splitting step is unavailable.

(Source: [MS19](#references) §3.5, equation (2), p.17 (The principal-series lattice has a residual extension with trivial submodule and Steinberg quotient; the permutation representation splits integrally); [EGS15](#references) Lemma 4.1.1 and proof, p.16 (An irreducible residually multiplicity-free representation has a unique lattice up to homothety with a prescribed simple socle or cosocle))

*Needs:* [R18.4.19 Local deformation models for quaternionic Ihara](#r18419-local-deformation-models-for-quaternionic-ihara); [SmoothRepresentationsOfLocalGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SmoothRepresentationsOfLocalGroups/README.md) `SR.3`.

### R18.4.23 Supersingular cohomology filtration

**Theorem.** At the auxiliary q, the smooth proper hyperspecial integral model and regular Iwahori model have special fibre consisting of two copies of the hyperspecial curve meeting transversely at supersingular points. The supersingular set is Hecke-equivariantly identified with the definite quaternionic double-coset set for the inner form ramified at the original discriminant together with q and the split real place. After non-Eisenstein localization, `H¹(X_(K_0(q)),k)` has a functorial Hecke-module filtration with graded pieces `N, M⊕M, N`, where `M=H¹(X_K,k)` and `N=H⁰(Y_(K^q),k)`. The ψ-parts and dual homology filtration remain exact. This statement forgets Galois action; no unstated Tate twists are assigned to the graded pieces.

q∤l and outside level/discriminant; sufficiently small level and good integral models.

The auxiliary residual unipotent Frobenius and non-Eisenstein ideal satisfy the hypotheses of the specialization filtration.

*Proof route.* Specialize the regular-model tower at the new split q. The two components and finite étale/supersingular correspondence are MS Theorems 2.6 and 2.10. Identify the definite supersingular function module using the general-field definite theorem [R18.3.8 Definite Ihara lemma over an arbitrary totally real field](#r1838-definite-ihara-lemma-over-an-arbitrary-totally-real-field); the restricted KW coefficient specialisation is insufficient. Use the normalization and vanishing-cycle exact sequences and the degree-zero/degree-two vanishings to identify the remaining degree-one filtration. The proper curve specialization and nodal vanishing-cycle sequence are imported from LefschetzPencilsAndVanishingCycles §§7a.1–7a.2. Use [R18.4.21 Exact central-character localization](#r18421-exact-central-character-localization) and finite-dimensional duality to transfer the filtration to the actual homological modules with transition and degeneracy maps.

**Checks.**

- The definite inner form exchanges two places, maintaining the parity of the quaternion ramification set.
- The filtration is a Hecke-module assertion, not an identification of the two copies of N as Galois representations.
- Without the localized H⁰ and H² vanishings, extra normalization and specialization terms remain; the three displayed graded pieces alone do not describe the cohomology.

(Source: [MS19](#references) Theorems 2.6, 2.10 and 2.11, pp.11–13 (Good and Iwahori models, supersingular identification and the N,M²,N filtration supply the geometric transfer))

*Needs:* [R18.2.8 Regular quaternionic model tower](#r1828-regular-quaternionic-model-tower), [R18.2.6 Carayol split-place integral model](#r1826-carayol-split-place-integral-model), [R18.4.18 Auxiliary unipotent prime](#r18418-auxiliary-unipotent-prime), [R18.4.8 Residual Eisenstein vanishing](#r1848-residual-eisenstein-vanishing), [R18.4.21 Exact central-character localization](#r18421-exact-central-character-localization), [R18.3.8 Definite Ihara lemma over an arbitrary totally real field](#r1838-definite-ihara-lemma-over-an-arbitrary-totally-real-field); [LefschetzPencilsAndVanishingCycles](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/README.md) `§7a.1`, `§7a.2`.

### R18.4.24 Early quaternionic Jacquet–Langlands bridge

**Theorem.** Let F be totally real, B/F split at exactly the real place τ and split at the finite place q, and D/F obtained by exchanging the invariants at τ and q. Fix compatible central character, cohomological weights and away-from-q levels, q-Iwahori level on B and maximal division level on D. Consume the global correspondence, local compatibility, split-place Hecke matching, multiplicity one and rational-model conditions from GL2AutomorphicRepresentationsAndTransfer §§R17.3.1, R17.3.3, R17.3.5–R17.3.9. On the non-norm cuspidal part, the common finite-level characteristic-zero eigensystems are exactly those whose GL₂ component at q is discrete series and has the specified level invariants. Compare the corresponding automorphic multiplicity spaces over an actual common field E of definition; this does not identify all H¹ with all H⁰ or identify integral lattices.

Let A be the common spherical Hecke algebra away from q and the other bad places. For the matched modules, write `I_B` and `I_D` for the kernels of its indefinite and definite actions. Then `I_B⊂I_D`, so the definite Hecke image is a quotient of the indefinite image. The same inclusion holds for the integral images when both modules are finite torsion-free over the coefficient DVR O and their generic fibres are the matched E-realizations. Localize away from the norm-character/Eisenstein part, as in MS Lemma 4.12.

An actual common E-model, after the coefficient enlargement allowed by §R17.3.8, is required. Rationality-field equality alone supplies no such model. The finite-level indefinite cohomological and definite form realizations and their coefficient duals are those of §§R18.4.2 and R18.3.3.

The cohomological realization retains §R18.4.12's non-finite coefficient input over O and the characteristic-zero coefficient fields used; definite form modules themselves need no topological comparison.

*Proof route.* Apply the supplied global transfer to B and D with their fixed local identifications. Match the local invariant spaces at τ and q and the finite-level eigensystems away from the bad set. Use the supplied multiplicity and E-model comparisons to obtain `I_B⊂I_D` after tensoring with E. For an integral element in `I_B`, its action on the definite module vanishes over E and hence already over O by torsion-freeness. This proves the required quotient of integral Hecke images.

**Checks.**

- For `F=ℚ`, B of discriminant 6 is split at `q=5`; exchanging 5 and ∞ gives a definite D of finite discriminant 30. The comparison uses 5-Iwahori level on B and maximal division level on D, with matching levels elsewhere.
- A principal-series `π_q` contributes no q-division definite eigensystem; a Steinberg twist has a division-character partner when its maximal-level invariants are nonzero.
- A rank-two Galois factor in H¹ prevents an unqualified `H⁰≅H¹` statement.
- If an integral endomorphism becomes zero over E, torsion-freeness makes it zero over O; on `O/ϖ` this implication fails, since tensoring with E kills the whole module.

(Source: [BR10](#references) §1.5, pp.5–6, Theorem 18.1, pp.44–45, for the supplied correspondence; [MS19](#references) Lemma 4.12 and proof, p.25, for the finite-level Hecke-kernel inclusion and torsion-free descent.)

*Needs:* [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology), [R18.3.3 Fixed-central-character algebraic forms](#r1833-fixed-central-character-algebraic-forms); [GL2AutomorphicRepresentationsAndTransfer](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md) `§§R17.3.1, R17.3.3, R17.3.5–R17.3.9`, `§R16.6.3`.

### R18.4.24a Quaternionic geometric semistable comparison

**Comparison.** Specialize the geometric semistable-period comparison of WeightsInEtaleCohomology R34.3 to a proper regular strictly semistable model `𝒳/O_L` of a smooth proper quaternionic curve, with `L/ℚ_p` finite and a fixed finite coefficient field `E/ℚ_p`. Identify `D_st(H¹_et(𝒳_L̄,E))` with the coefficient-extended Hyodo–Kato realization and its de Rham filtration after extension to L. Put `e_L=v_L(p)` with `v_L(π)=1`: period monodromy is `N_p=N_HK/e_L`, not the raw HK operator. Retain Frobenius on the full coefficient algebra, Galois/Weil descent, pullback, pushforward and algebraic correspondences through their declared coefficient embeddings.

For a proper strictly semistable auxiliary Kuga model with the Saito correspondence supplied by R34.3, restrict the comparison to its cohomological projector image, retaining duals and Tate twists. Its existence and model hypotheses are required independently of the Galois realization. Over a finite extension of the completed maximal unramified field, use the supplier's separate verified finite-local descent contract rather than treating that field as finite over `ℚ_p`.

**Checks.**

- At good smooth reduction `N=0` and the comparison is crystalline.
- For a split Tate curve `E_π` over ramified L, raw `N_HK` has coefficient 1 and `N_p` coefficient `1/e_L` in the valuation basis.
- Under ramified base change of index d, both raw `N_HK` and `e_L` multiply by d; `N_p` and its descent remain unchanged.
- A cohomological projector need not be an idempotent in the algebraic correspondence ring.

(Source: [Sai09](#references) §§7–8, pp.32–36; WeightsInEtaleCohomology R34.3, ‘Saito’s semistable model and period comparison’ and ‘the geometric semistable-period comparison’, with its normalization `N_HK=e_LN_p`.)

*Needs:* WeightsInEtaleCohomology R34.3 (geometric semistable-period comparison, Saito model and coefficient projector); [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology).

### R18.4.24b Quaternionic central torus comparison

**Comparison.** Let `G_B=Res_{F/ℚ}B×` with the compact quaternionic datum and coefficients satisfying §R18.4.1. Use ALS's maximal ℚ-split centre A∞, balanced central character and all real components. Write `Y_K` for its quotient with full K∞ and `Y_K°` for the connected-compact cover obtained by replacing K∞ with K∞°. Retain the action of `C∞=K∞/K∞°`; full-K∞ relative cohomology is the C∞-invariant part of the connected-compact cohomology. Construct the projection `Y_K°→X_K(ℂ)` by quotienting the remaining positive real centre `T∞=(ℝ_{>0})^Σ/A∞`. In logarithmic coordinates put `V∞=ℝ^Σ/ℝ(1,…,1)` and `Λ_K=log|Γ_g∩F×|`. The fibre is the compact torus `Λ_K\V∞`, of dimension `[F:ℚ]−1`. Rational scalar triviality makes the coefficient system a pullback from the curve. Prove that pullback identifies degree-one cohomology on the non-norm cuspidal summand and commutes with level pullback. For `K′⊂K`, write `δ=[Λ_K:Λ_K′]`; then `tr_Y∘p_K′*=δ·p_K*∘tr_X`. Thus dividing the arithmetic trace by δ identifies it with curve trace. Hecke intersection levels have unchanged central lattice, so their δ is one and the unnormalized Hecke actions agree. Keep the balanced central character and norm-character summands explicit.

Assume the topological hypotheses of ALS.F.3 stated in §R18.4.12 on both arithmetic quotients, the curve, their coefficient systems, central-torus projection and all level and trace maps. This is the non-finite sheaf/singular input of §R18.4.12; the supplied finite coefficient comparison alone does not identify these complex cochains.

*Construction.* Compute the homogeneous spaces using the fixed real splittings: `Y_K°` has the two-sign curve domain together with the positive central directions modulo A∞. Construct the finite-cover adapter at the relative-cochain level, with the C∞ action retained. Use the supplier's connected-compact K′∞ formulation in AutomorphicSpectralTheory §5.14 before taking finite component-group invariants; an isomorphism on invariant cohomology alone does not recover the cover. Scalar units at finite level have finite index in `O_F×`, so Dirichlet's unit lattice makes each fibre compact. Identify its cohomology with the exterior algebra on the dual of its logarithmic lattice. In the fibre-cohomology spectral sequence the extra degree-one terms come from degree-zero curve coefficients. On a non-norm cuspidal summand those degree-zero terms vanish: invariants under the derived group contribute only norm characters. The edge map is therefore an isomorphism in degree one on that summand. Transport the complex orientation and covering degrees. The finite isogeny on central fibres contributes δ to trace; this accounts for the stated normalization and its composition law.

**Checks.**

- For `F=ℚ`, T∞ is trivial and the connected-compact arithmetic cover has the curve domain. The full-K∞ quotient still takes C∞ invariants and must not identify the two orientations prematurely.
- For real quadratic F, the ALS symmetric space has real dimension three and the connected-compact cover has a circle fibre over the curve; quotienting only A∞ does not give the curve domain.
- With constant coefficients a connected fibre has nonzero H¹ when `[F:ℚ]>1`; the norm-character contribution cannot be removed from the full cohomology by declaring pullback an isomorphism.
- The coefficient line `σ∘Nrd` of §R18.4.1 fails scalar descent and is excluded from this pullback comparison.
- A degree-two cover of the central circle multiplies arithmetic trace by two; the curve trace is recovered only after the δ factor is removed.

(Source: ArithmeticLocallySymmetricSpaces, Conventions and ALS.5b.1, for the quotient, connected-compact cover and de Rham complex; AutomorphicSpectralTheory §5.14, K′∞ and component-group transport; [Car86](#references), §1, pp.154–156, for the two-sign quaternionic domain and central quotient; Mathlib `NumberField.Units.instZLattice_unitLattice` and `NumberField.Units.dirichletUnitTheorem.unitLattice_span_eq_top` for the full logarithmic unit lattice.)

*Needs:* [R18.4.1 Quaternionic algebraic local systems](#r1841-quaternionic-algebraic-local-systems); ArithmeticLocallySymmetricSpaces ALS.1, ALS.5b.1, ALS.F.5–ALS.F.7; AutomorphicSpectralTheory §5.14; AdelicAlgebraicGroups §3.4; Mathlib `NumberField.Units.instZLattice_unitLattice`.

### R18.4.25a Compact quaternionic automorphic comparison input

**Theorem.** Specialize AutomorphicSpectralTheory §5.14 (`franke_input`, from §§5.10 and 5.12) to `G_B`, neat K and the finite-dimensional complex algebraic W satisfying §R18.4.1, summand by summand when W is reducible. Retain the supplier's ℚ-split-centre quotient, balanced central character, full K∞ and all real components. Use the connected-compact relative-cochain adapter and central-torus comparison of §R18.4.24b to transport its Hecke and level compatibility to the non-norm cuspidal degree-one curve realization; take C∞ invariants only when returning to the full-K∞ quotient.

Assume the topological hypotheses of ALS.F.3 stated in §R18.4.12 on the connected-compact quotient and curve with the systems and maps of §R18.4.24b. This hypothesis is separate from the supplied Franke input.

*Proof route.* Apply the supplied Franke theorem and ALS.5b.4 on `Y_K` with exactly these conventions. Since `G_B` is anisotropic modulo its centre, there are no proper rational parabolics and its cuspidal-support decomposition has only the `G_B` summand. Norm characters are still present in that summand and are separated when passing to the curve's non-norm degree-one contribution. Use §R18.4.24b's connected-compact cochain comparison, edge isomorphism, coefficient descent and trace normalization to identify the curve contribution, retaining C∞ throughout. No equality of the full arithmetic quotient with the Shimura curve is used.

**Checks.**

- For constant weight-two coefficients the non-norm degree-one comparison selects the two weight-two discrete-series orientations at the split real place.
- There is no proper-parabolic Eisenstein summand for `G_B`, but norm characters remain distinct from non-norm cuspidal representations.
- For real quadratic F, first remove the circle fibre of §R18.4.24b before identifying the curve contribution.
- An open modular curve with at least two cusps has boundary classes and lies outside this compact specialization.

(Source: AutomorphicSpectralTheory §§5.10, 5.12, 5.14 (`franke_input`); ArithmeticLocallySymmetricSpaces ALS.5b.4; [CDN20](#references) §5.2.1, Proposition 5.2, pp.41–42, for the quaternionic cohomological specialization.)

*Needs:* AutomorphicSpectralTheory §§5.10, 5.12, 5.14; ArithmeticLocallySymmetricSpaces ALS.5b.1, ALS.5b.4, ALS.F.5–ALS.F.7; [R18.4.24b Quaternionic central torus comparison](#r18424b-quaternionic-central-torus-comparison); [R18.4.1 Quaternionic algebraic local systems](#r1841-quaternionic-algebraic-local-systems).

### R18.4.25 Cohomological automorphic eigenspaces

**Comparison.** Over a splitting characteristic-zero field, identify the cuspidal Hecke eigenspaces of the algebraic coefficient H¹ of `X_U` with the automorphic representations cohomological at the split real place and of the specified algebraic type at the other real places. For trivial coefficients the split real component has weight-two discrete series. Galois action on the multiplicity space is retained, but identifying it with a two-dimensional `ρ_π` and proving local–global compatibility are additional Galois representation and local compatibility theorems. The characteristic-zero comparison uses compact quaternionic automorphic comparison input (§R18.4.25a) and ArithmeticLocallySymmetricSpaces ALS.5b.4, the discrete spectrum of AutomorphicSpectralTheory Layer 4, actual common E-models from GL2AutomorphicRepresentationsAndTransfer §R16.6.3 and the early Jacquet–Langlands bridge of this layer; it does not depend on the early Galois target or on Taylor–Wiles control. Supply the automorphic/cohomological isotypic comparison and its Galois multiplicity factor. The early rank-two Galois identification is owned by [R18.3.29 Early rank-two eigensystem realisation and local compatibility](#r18329-early-rank-two-eigensystem-realisation-and-local-compatibility); it is not taken from AutomorphicGaloisRepresentations and is not a claim that all isotypic H¹ has rank two.

O is the ring of integers of a finite extension of `ℚ_l`, and the algebraic coefficient lattice is U-stable with a specified central character, trivial on each rational scalar stabilizer, and has finite reductions descending through the effective central kernel as in §R18.4.1; an integral coefficient pairing is required where duality is used. Characteristic zero; actual coefficient-field models; the specialized compact Matsushima input of §R18.4.25a, the central-torus comparison of §R18.4.24b and imported strong multiplicity one.

Assume the topological hypotheses of §R18.4.12 on the spaces and maps of §§R18.4.24b–R18.4.25a over the characteristic-zero rings used in the Betti, sheaf and automorphic realizations. Integral-to-ordinary Betti identifications also retain the topological hypotheses of ALS.F.3 stated in §R18.4.12 and the completion comparison of §R18.4.12.

*Proof route.* Compute the degree-one relative Lie algebra cohomology at the split real place. Apply compact quaternionic automorphic comparison input (§R18.4.25a), ALS.5b.4 with the connected-compact adapter and the non-norm degree-one isomorphism of §R18.4.24b, with the discrete spectrum of AutomorphicSpectralTheory Layer 4 and actual common E-models from GL2AutomorphicRepresentationsAndTransfer §R16.6.3. Apply [R18.4.24 Early quaternionic Jacquet–Langlands bridge](#r18424-early-quaternionic-jacquetlanglands-bridge) and the transfer targets [R18.3.21 Degree-two global inner-form spectral transfer](#r18321-degree-two-global-inner-form-spectral-transfer), [R18.3.20 Real weight and dual convention in quaternion transfer](#r18320-real-weight-and-dual-convention-in-quaternion-transfer) with exact infinity types. The Galois identification is the separate target [R18.3.29 Early rank-two eigensystem realisation and local compatibility](#r18329-early-rank-two-eigensystem-realisation-and-local-compatibility).

**Checks.**

- Constant weight-two coefficients select weight-two discrete series at the split real place.
- A two-dimensional automorphic level-invariant factor with a rank-two Galois multiplicity factor gives four-dimensional isotypic H¹.
- The compact comparison uses the supplier specialization of §R18.4.25a and the central-torus comparison of §R18.4.24b; for real quadratic F the intervening ALS space has a circle fibre.
- For `F=ℚ`, B of discriminant 6 and `q=5`, the early definite bridge uses D of finite discriminant 30, with 5-Iwahori level on B and maximal division level on D; it requires no even-degree hypothesis.

(Source: [CDN20](#references) §5.2.1, pp.41–42, Proposition 5.2.)

*Needs:* compact quaternionic automorphic comparison input (§R18.4.25a), quaternionic central torus comparison (§R18.4.24b); [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology), [R18.3.21 Degree-two global inner-form spectral transfer](#r18321-degree-two-global-inner-form-spectral-transfer), [R18.3.20 Real weight and dual convention in quaternion transfer](#r18320-real-weight-and-dual-convention-in-quaternion-transfer), [R18.3.22 Definite Jacquet–Langlands realization](#r18322-definite-jacquetlanglands-realization), [R18.4.24 Early quaternionic Jacquet–Langlands bridge](#r18424-early-quaternionic-jacquetlanglands-bridge); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.5a–ALS.5b`; [GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md#r1663-hilbert-cohomological-algebraic-weights); [AutomorphicSpectralTheory, §§4.5–4.7](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AutomorphicSpectralTheory/README.md#45-finite-multiplicity-in-the-discrete-spectrum).

### R18.3.29 Early rank-two eigensystem realisation and local compatibility

**Theorem.** Let F be any totally real field and π a cuspidal automorphic representation of `GL₂(𝔸_F)` of parallel weight `k≥2`, with an actual coefficient-field model. Its eigenpacket f is given either by a non-norm eigenform in `S_{k,ψ}(U,O)_m` through §§R18.3.21–R18.3.22 or by cohomological automorphic eigenspaces (§R18.4.25) on the compact quaternionic curve. Let ψ be its arithmetic central character, including the algebraic weight factor, and retain the acting maximal ideal m wherever a residual assertion is made. In the definite realization, `π_v` is discrete series at every finite v where D ramifies. Say that `π` satisfies Carayol's hypothesis (C) if `[F:ℚ]` is odd or `π_w` is discrete series at some finite place w. For `[F:ℚ]>1` under (C), use the rank-two multiplicity and source-qualified local compatibility supplied by WeightsInEtaleCohomology R34.6; retain its auxiliary-place quadratic base-change reduction where used. This theorem transports that representation and extends it to the Taylor/Kisin and degree-one cases below. After a finite extension of coefficients there is a continuous `ρ_f:G_F→GL₂(O′)` with a stable O′-lattice satisfying (a)–(c).

- (a) **Existence and unramified places.** At every finite v∤p outside the level of `f, ρ_f` is unramified and `ρ_f(Frob_v)` has characteristic polynomial `X²−T_v(f)X+q_vS_v(f)`, with `Frob_v` arithmetic. This holds for every such f: by Carayol's Theorem A when (C) holds, and by Taylor's Theorem 2 when `[F:ℚ]` is even.
- (b) **Finite places v∤p, under (C).** The Frobenius-semisimplified Weil–Deligne representation of `ρ_f|_{G_v}` corresponds to `π_v` under the normalization fixed below. Hypothesis (C) holds automatically whenever `π` is discrete series at some finite place, for instance when D ramifies at a finite place or when `π_v` is a twist of the Steinberg representation. If `π_v` is the Steinberg representation twisted by an unramified character, then `ρ_f|_{G_v}` is an extension of `γ` by `ε_pγ` for an unramified character `γ` with `γ²=ψ_v`.
- (c) **Places v|p.** If the residual representation of m is absolutely irreducible, then `ρ_f|_{G_v}` is potentially semistable with parallel Hodge–Tate weights `{0,1−k}`, and its Frobenius-semisimplified Weil–Deligne representation corresponds to `π_v`. When (C) holds the same is true without the residual hypothesis. In particular, in the definite realization, if `k=2`, `D_v` is division, and `U_v=O_{D_v}×` with trivial local coefficient action (or `U_v=D_v×` with the specified central-compatible unramified coefficient character), then `π_v` is an unramified Steinberg twist and `ρ_f|_{G_v}` is semistable and is an extension of `γ` by `ε_pγ` with `γ` unramified and `γ²=ψ_v`. This is the case used by KW Lemma 7.2.

Not asserted: local compatibility at a place v∤p where `π_v` is not discrete series, when `[F:ℚ]` is even and `π` has no finite discrete-series component. No target of this roadmap uses it. The Steinberg exclusion (§§R18.3.30–R18.3.31) concerns places where `π_v` is a Steinberg twist, and the sign target (§R18.3.32) concerns places where D ramifies; in both cases (C) holds.

**Normalization.** Carayol, Taylor, Saito, Kisin, MS and EGS state the attached representation `ρ_π` with geometric Frobenius. In that convention `ρ_π(Frob_v^{geom})` has characteristic polynomial `X²−t_vX+N(v)s_v`, and Carayol's Hecke correspondence `σ(π_v)` is the contragredient of the Langlands parameter twisted by `|·|^{1/2}`, with `det σ(π_v)=χ_{π_v}⁻¹ω_v⁻¹`. The arithmetic convention of KW and of this layer is the contragredient `ρ_f=ρ_π^∨`. In the filtration-index convention fixed above, `ρ_π` has parallel Hodge–Tate weights `{0,k−1}` and `ρ_f` has `{0,1−k}`. The labelled weights in the finite-flat supplier are their negatives; this sign conversion does not change either representation or its filtration. Then `ρ_f(Frob_v^{arith})` is the transpose of `ρ_π(Frob_v^{geom})`, so the characteristic polynomial is unchanged, and `det ρ_f=(det ρ_π)⁻¹=ε_pψ`. Here `ψ` is attached to the central character by arithmetic reciprocity; the same idèle character attached by geometric reciprocity gives the inverse Galois character, which is the `ψ` of `det ρ_π=ψε_p⁻¹` in MS and EGS.

The stable lattice has the residual eigensystem under discussion. Realizing an arbitrary residual polynomial system as an acting eigensystem is not asserted.

The route through cohomological automorphic eigenspaces (§R18.4.25) retains the topological hypotheses of ALS.F.3 stated in §R18.4.12 and §R18.4.12's integral completion comparison wherever an ordinary nonconstant Betti realization is used.

*Proof route.*

- (a) In the definite realization transfer f to π; in the curve realization use its supplied cuspidal eigenpacket. For degree greater than one under (C), import R34.6's cohomological decomposition and actual coefficient-field models, and identify its rank-two Galois multiplicity with the one in this curve realization through the matching finite-part model, coefficient sheaf/dual and Hecke actions. In parallel weight k take `k_i=w=k` in that supplier's general multiweight interface. Do not construct a second Carayol multiplicity. Outside (C) use Taylor's congruence construction. In degree one use Carayol's compact quaternionic construction or the classical parabolic realization of ModularCurvesPartII §§14.1–14.4a and AlgebraicModularFormsAndSerreWeights R15.5A.1–R15.5A.2 as appropriate. Take the contragredient, then choose the stable lattice for the acting residual eigensystem.
- (b) On the shared degree-greater-than-one range, transport R34.6's Carayol/Saito local parameter through its local-Langlands normalization bridge, then take the contragredient as above. In degree one apply Carayol's Theorem A directly to the supplied compact realization, or the classical realization and its local comparison. Compare the resulting local parameters, including duals and twists. For a Steinberg twist the special Weil–Deligne representation has Frobenius eigenvalues on the two lines differing by `q_v`, which gives the triangular shape with `γ²=ψ_v (KW` Lemma 7.2, proof).
- (c) In R34.6's range import its potential semistability and Frobenius-semisimplified compatibility, with coefficient embeddings, descent and `N_p=N_HK/e_L` retained. Its geometric realization and Hodge filtration give the stated parallel weights after taking the dual. For the additional branch outside (C) apply Kisin's Theorem 4.3 under the absolute residual irreducibility hypothesis, using Taylor's congruences and the potentially semistable quotients. In degree one use the elliptic modular p-adic compatibility theorem cited in [Sai09], introduction p.1 and reference [S], p.46, on the classical realization; identify the compact quaternionic realization by its matching eigenpacket. This degree-one route carries no residual irreducibility hypothesis. For `k=2` at a Steinberg place above p, the Weil–Deligne representation is unramified with `N≠0`, so `ρ_f|_{G_v}` is semistable with Hodge–Tate weights {0,−1}. In its weakly admissible module the kernel of N is the only line stable under `φ` and N. Weak admissibility makes this line, with the induced filtration, an admissible sub-object, and the corresponding sub-representation is `ε_pγ`. This gives the extension of `γ` by `ε_pγ`.

**Overlap comparison.** After a common coefficient extension admitting both finite-part models, the coefficient-model comparison and matching Hecke actions identify the multiplicity with R34.6's representation. Thus `ρ_f≅ρ_R34.6^∨` on the overlap, with the same arithmetic good-prime polynomial and the converted local parameters. Any Taylor/Kisin realization on that overlap has the same good-prime traces and determinants; Chebotarev and Brauer–Nesbitt identify its semisimplification with this absolutely irreducible representation. This compares fraction-field representations, not arbitrary stable lattices. No identification over a rationality field is made without an actual model and descent datum.

**Checks.**

- At weight two the arithmetic representation has weights `{0,−1}`, with its ordinary line `ε_pγ` of weight −1, whereas the cohomological dual has `{0,1}`.
- For v∤p Steinberg, the two diagonal Frobenius eigenvalues differ by the cyclotomic `q_v` factor.
- At a division p-place a non-character irreducible representation with invariants only at deeper level transfers to a supercuspidal representation; the general conclusion is potentially semistable compatibility, not the unramified Steinberg extension.
- The determinant at a good split place is `q_v` `S_v`, not `S_v`.
- This construction must precede [R18.3.31 Localized eigenroot and coinvariant control](#r18331-localized-eigenroot-and-coinvariant-control), and its R34.6 supplier and extensions use no part of that target.
- For the supplied decomposition, if the finite-level automorphic factor has dimension two and the Galois multiplicity factor dimension two, the isotypic cohomology has dimension four; extract the multiplicity factor rather than declaring all of it rank two.
- Conversion: with geometric eigenvalues `α, β` of `ρ_π(Frob_v^{geom}), ρ_f(Frob_v^{arith})` has the same eigenvalues `α, β`, not `α⁻¹, β⁻¹`; taking `ρ_f=ρ_π` instead would give `X²−(t_v/N(v)s_v)X+1/(N(v)s_v)`.

(Source: WeightsInEtaleCohomology R34.6, ‘Hilbert eigensummands and local monodromy weights’, for the shared realization, coefficient descent and source-qualified compatibility; [Car86a](#references) §0.3, p.409, for hypothesis (C); §§0.4–0.5, pp.409–410, for the geometric class-field normalization and the Hecke correspondence; Theorem A, pp.410–411; §§0.10–0.11, pp.411–412, for the Shimura-curve construction. [Tay89](#references) Conjecture 1 and Theorem 2, pp.265–266, for existence when `[F:ℚ]` is even. [Sai09](#references) Theorem 0, pp.10–11, and Theorem 1, p.12. [Kis08](#references) §(4.1), p.542, and Theorem (4.3) with proof, pp.543–544. [KW09](#references) §7, p.60, for the arithmetic convention, and Lemma 7.2 with proof, pp.60–61.)

*Needs:* WeightsInEtaleCohomology R34.6 (Carayol/Saito rank-two multiplicity, coefficient-model descent and source-qualified compatibility); ModularCurvesPartII §§14.1–14.4a; AlgebraicModularFormsAndSerreWeights R15.5A.1–R15.5A.2; [R18.3.21 Degree-two global inner-form spectral transfer](#r18321-degree-two-global-inner-form-spectral-transfer), [R18.3.22 Definite Jacquet–Langlands realization](#r18322-definite-jacquetlanglands-realization), [R18.4.2 Quaternionic finite-level cohomology](#r1842-quaternionic-finite-level-cohomology), [R18.4.25 Cohomological automorphic eigenspaces](#r18425-cohomological-automorphic-eigenspaces); [ArithmeticGaloisRepresentations](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md) `§1.6`, `§1.2`, `§1.9`, `§2.4`; [FiniteFlatGroupsAndIntegralPadicHodgeTheory, §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md#r0730-comparison-of-period-rings-and-realizations); [R18.4.24a Quaternionic geometric semistable comparison](#r18424a-quaternionic-geometric-semistable-comparison).

### R18.4.27 Early finite-level quaternionic Galois–Hecke realization

**Theorem.** Consider the compact quaternionic curve with constant weight-two coefficients, a non-Eisenstein maximal ideal m with absolutely irreducible residual representation `ρ̄`, and a finite-order central character `ψ` lifting `det ρ̄·ε`. Let T be the localized O-flat Hecke image acting on H¹. Then T carries a continuous representation `ρ_T:G_{F,S}→GL₂(T)` with the following properties.

- At `v∉S`, with `Frob_v` geometric, `det(X−ρ_T(Frob_v))=X²−T_vX+q_vS_v`.
`- det ρ_T=ψε⁻¹`.

- At each `v|l, ρ_T` is `K_v⁰`-semistable in the sense of §R18.4.19: the specialization of `ρ_T` at every characteristic-zero point of T becomes semistable over the field L′ chosen there, with parallel Hodge–Tate weights {0,1}.

Consequently the unframed global ring with determinant `θ=ψε⁻¹` and these local conditions surjects onto T, compatibly with finer levels; the separate local-type target supplies the q-type factorization. No modularity-lifting theorem is used.

The cohomology module is finite free by [R18.4.10 Non-Eisenstein integral cohomology control](#r18410-non-eisenstein-integral-cohomology-control) and the Hecke image is the actual image on it.

Coefficient field enlarged to split residual `ρ̄`; ψ-central part treated by [R18.4.21 Exact central-character localization](#r18421-exact-central-character-localization).

Every cohomological/automorphic identification used here retains the topological hypotheses of ALS.F.3 stated in §R18.4.12 of §§R18.4.12 and R18.4.25; integral ordinary Betti realizations also use the finite-cell completion comparison.

*Proof route.*

- **Characteristic-zero points.** T is reduced and finite flat over O. Its maps `x:T→O′` to finite extensions correspond to cuspidal `π_x` of `GL₂(𝔸_F)` of parallel weight two, cohomological at the split real place, that transfer to the quaternion algebra B (§§R18.4.24–R18.4.25). Because B is split at exactly one real place, Carayol's hypothesis (C) of the preceding §R18.3.29 holds for every `π_x`: either `[F:ℚ]` is odd, or B ramifies at some finite place, where `π_x` is then discrete series.
- **Away from l.** Apply the preceding early rank-two eigensystem realisation and local compatibility (§R18.3.29) to the curve eigenpacket `π_x`. Its R34.6 Carayol realization, or the stated degree-one realization, gives the rank-two cohomological representation `ρ_{π_x}` with local compatibility at every v∤l under (C). Take the dual of its arithmetic form to use the geometric normalization below.
- **At v|l.** The same preceding individual theorem supplies the R34.6 compatibility adapter and its stated extensions, including the Frobenius-semisimplified Weil–Deligne parameter. The geometric comparison of §R18.4.24a retains the period normalization. Since `π_{x,v}` has `K_v⁰`-fixed vectors, the choice of L′ in §R18.4.19 (MS §3.6) makes `ρ_{π_x}|_{G_{L′}}` semistable with weights {0,1}.
- **Gluing.** Interpolate the determinants into T using §4.1, then reconstruct `ρ_T` with §1.3 at the absolutely irreducible residue.
- **Local conditions.** The map from the unrestricted global deformation ring to T sends each local framed ring at v|l into T. Every characteristic-zero point of T factors through the reduced O-flat quotient of §R18.4.19, and T is reduced and O-flat, so the intersection of the kernels of its points is zero. Hence the map factors through the local quotient, as in KW's proof of the analogous factorization.
- **Surjectivity and uniqueness.** The universal property supplies `R^θ→T`, which is surjective because the traces and determinants of Frobenius away from S generate T. Chebotarev gives uniqueness and compatibility between levels.

**Checks.**

- This is the minimal input that AutomorphicGaloisRepresentations would otherwise supply; it uses no modularity-lifting result.
- Arithmetic Frobenius uses the normalized reciprocal polynomial; the stated `q_vS_v` determinant is geometric.
- If one `π_x` had a Weil–Deligne parameter at v|l not trivialized on inertia by L′, the factorization through the v|l quotient would fail; the choice of L′ from the finitely many `K_v⁰`-types is what makes the local condition hold at every point.

(Source: [MS19](#references) Lemma 4.11, p.24, and §3.6, pp.17–18; [EGS15](#references) §6.2, pp.34–36, for the Hecke-valued representation and its characteristic polynomials; [Car86a](#references) Theorems A, B′ and §§0.10–0.11, pp.410–412; [Sai09](#references) Theorem 1, p.12; [Kis08](#references) Theorem (4.3), p.543; [KW09](#references) Lemma 9.1 and its proof, pp.80–81, for the factorization through the local quotients.)

*Needs:* [R18.4.10 Non-Eisenstein integral cohomology control](#r18410-non-eisenstein-integral-cohomology-control), [R18.4.19 Local deformation models for quaternionic Ihara](#r18419-local-deformation-models-for-quaternionic-ihara), [R18.4.21 Exact central-character localization](#r18421-exact-central-character-localization), [R18.4.24 Early quaternionic Jacquet–Langlands bridge](#r18424-early-quaternionic-jacquetlanglands-bridge), [R18.4.25 Cohomological automorphic eigenspaces](#r18425-cohomological-automorphic-eigenspaces), [R18.3.29 Early rank-two eigensystem realisation and local compatibility](#r18329-early-rank-two-eigensystem-realisation-and-local-compatibility); [ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) `ALS.5b.1`, `ALS.5a–ALS.5b`; [AutomorphicSpectralTheory, §§4.5–4.7](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AutomorphicSpectralTheory/README.md#45-finite-multiplicity-in-the-discrete-spectrum); [GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md#r1663-hilbert-cohomological-algebraic-weights); [FiniteFlatGroupsAndIntegralPadicHodgeTheory, §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md#r0730-comparison-of-period-rings-and-realizations); [IntegralHeckeAndGaloisDeterminants](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/IntegralHeckeAndGaloisDeterminants/README.md) `§4.1`, `§1.3`, `§3a.1`; Tau Ceti roadmap [Chebotarev, layer 10 dirichlet density chebotarev](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/Completed/Chebotarev/README.md#layer-10-dirichlet-density-chebotarev).

### R18.4.26 Definite and indefinite Jacquet–Langlands eigenspaces

**Comparison.** Over any totally real F, for quaternion algebras `D⁰` and B with invariants exchanged at a finite place v and the designated real place, and a cuspidal `GL₂` representation discrete series at every ramified place of either algebra, apply the two global JL correspondences. At levels transported away `{v, τ}`, identify their away-place Hecke eigensystems and multiplicity factors over actual common rational models. At v the split `GL₂` representation and its division JL partner remain different carriers; the full definite functions and the full curve H¹ are not isomorphic.

O is the ring of integers of a finite extension of `ℚ_l`, and the algebraic coefficient lattice is U-stable with a specified central character, trivial on each rational scalar stabilizer, and has finite reductions descending through the effective central kernel as in §R18.4.1; an integral coefficient pairing is required where duality is used. The transfer domain and infinity weights match; actual common coefficient realizations as in [R18.3.22 Definite Jacquet–Langlands realization](#r18322-definite-jacquetlanglands-realization).

*Proof route.* Exchange the invariants of the two quaternion algebras at the places concerned, under the hypotheses of the CDN comparison. Apply [R18.4.24 Early quaternionic Jacquet–Langlands bridge](#r18424-early-quaternionic-jacquetlanglands-bridge) and [R18.3.21 Degree-two global inner-form spectral transfer](#r18321-degree-two-global-inner-form-spectral-transfer) separately for both ramification sets in the more general domain. Take the specified level invariants and preserve the Hecke operators away from those places.

**Checks.**

- For `F=ℚ` and distinct finite primes p, q, B of discriminant pq and definite D⁰ of finite discriminant p are compared by exchanging q and ∞. This is the reverse finite-place direction from §R18.4.24: use maximal division level on B at q and q-Iwahori level on D⁰, selecting an unramified Steinberg twist on the split side.
- At the exchanged finite place a Steinberg twist and its division character are different local representations with matched Hecke data elsewhere.
- A rank-two curve Galois multiplicity factor prevents identification of the full definite H⁰ with full curve H¹.

(Source: [CDN20](#references) §5.2.1, pp.40–42.)

*Needs:* [R18.3.22 Definite Jacquet–Langlands realization](#r18322-definite-jacquetlanglands-realization), [R18.4.25 Cohomological automorphic eigenspaces](#r18425-cohomological-automorphic-eigenspaces), [R18.3.21 Degree-two global inner-form spectral transfer](#r18321-degree-two-global-inner-form-spectral-transfer), [R18.4.24 Early quaternionic Jacquet–Langlands bridge](#r18424-early-quaternionic-jacquetlanglands-bridge).

### R18.4.28 Early quaternionic local type correspondence

**Theorem.** At q∤l with `q≡1 mod l` and residual unramified J, local Langlands in the cohomological normalization and local Jacquet–Langlands give the following characteristic-zero support criteria for the prescribed determinant: spherical/trivial type implies `R_nr`; Steinberg type implies `R_unip`; a discrete-series representation compatible with the q-ramified quaternion algebra implies `R_N`; the principal-series inertial type `χ⊕χ⁻¹` for an order-l tame character `χ` implies `R_ps`. For the definite module only the discrete-series alternative occurs. These are factorization assertions for actual cohomological Galois actions, not equivalences for every deformation.

Inflate the finite `GL₂(k_q)` types to `GL₂(O_q)`, with central character compatible with `ψ`.

The underlying Weil–Deligne representation is that of the early quaternionic cohomological realization, with geometric reciprocity and its specified dual/twist.

*Proof route.* For spherical vectors inertia is trivial. Steinberg and principal-series types are detected by their inertia polynomial and the Frobenius/monodromy relation; substitute the defining conditions of MS §3.3. The q-ramified quaternion algebra matches precisely discrete-series `GL₂` representations via local Jacquet–Langlands, so use its N branch. Apply local-global compatibility at q∤l to the actual cohomology representations. The integral factorization follows from O-flatness and the scheme-theoretic characteristic-zero closures in the local models.

**Checks.**

- Steinberg residual support belongs to the union `XY=0`; it is not identified integrally with only one branch.
- No general local Langlands theory is duplicated; this finite list of inputs is independent of GL2AutomorphicRepresentationsAndTransfer.

(Source: [MS19](#references) §3.6, Proposition 3.10, pp.17–18, and Propositions 4.20–4.21, p.30 (Local types cut out the four local deformation quotients supporting the patched modules); [Car86a](#references) §0.5, Theorem A and Theorem B′, pp.410–412 (The geometric cohomological Weil–Deligne normalization and prime-to-l local compatibility are specified))

*Needs:* [R18.4.19 Local deformation models for quaternionic Ihara](#r18419-local-deformation-models-for-quaternionic-ihara), [R18.4.24 Early quaternionic Jacquet–Langlands bridge](#r18424-early-quaternionic-jacquetlanglands-bridge), [R18.4.27 Early finite-level quaternionic Galois–Hecke realization](#r18427-early-finite-level-quaternionic-galoishecke-realization); [SmoothRepresentationsOfLocalGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SmoothRepresentationsOfLocalGroups/README.md) `SR.3`.

### R18.4.29 Quaternionic Ihara patching functor

Define a weak patching system over the integers `O` of a finite extension of `ℚ_l`, with finite residue field, by fixing `S∞ = O[[z₁,…,z_d]]`, annihilating ideals `I_n` eventually contained in every open ideal of `S∞` and finitely generated modules `M_n` with uniformly bounded minimal numbers of generators. A fixed nonprincipal ultrafilter defines the mathematical module `P(M) = lim_a ∏_𝒰(M_n/aM_n)`, over open ideals `a`. The residual version has `ϖM_n = 0` eventually. Define compatible patching algebras and their module morphisms on these systems. Prove finite generation, coefficient quotients, functorial identity/composition, the augmentation isomorphism for an eventually constant quotient system, and finite freeness for systems free of fixed rank over `S∞/I_n`. Exactness requires the MCM quotient conditions of MS Lemma 4.7; it is not asserted for arbitrary inverse systems. This is the weak-patching foundation used for the type functors below. (Source: [MS19](#references), Definition 4.1 and Propositions 4.2–4.6, pp.19–21; Lemma 4.7, p.21.)

**Checks for the patching module.**

- The constant zero system gives the zero module, including after every coefficient quotient.
- For `M_n = S∞/I_n` with the standard cofinal powers-of-augmentation ideals and their annihilators, the patched module has rank one over `S∞`; replacing every module by a rank-two free module gives rank two.
- An eventually constant finite quotient `M_n/aM_n = C` patches to `C` modulo `a`; finitely many exceptional levels do not change this value.
- Uniform generator bounds are essential: an unbounded direct sum of residue-field copies does not satisfy the definition.

**Construction.** Build the ordinary finite-level type functor `σ↦M_∞(σ)` from the full localized H¹ dual at auxiliary Taylor–Wiles levels, and the definite functor `N_∞`. At `Q_n` use `Δ_n`, the product of maximal l-power residue-field multiplicative quotients, and chosen `U_v` eigenvalues. The finite-level homology modules are finite free over `O[Δ_n]`, with augmentation identifying them with the base-level modules. Frame with j variables and patch over `S_∞` to `R_∞`. `M_∞` is exact on finite `σ`, has the prescribed augmentation `M_∞(σ)⊗_(S_∞)O=M_0(σ)`, and is maximal Cohen–Macaulay on its local-type ring for free `σ`, and modulo `π` for residual `σ`. Patch the N,M²,N filtration compatibly. The full two-dimensional cohomological Galois multiplicity is retained; the functor is not a multiplicity-one module. For a finite torsion type `σ`, its dual means `Hom_O(σ,E/O)`. For a free integral type use the compatible finite `σ/λⁿ` systems and inverse limit to obtain an O-free homology dual, not `Hom_O(H¹(O),E/O)` treated as O-free.

Use the Taylor–Wiles datum, early Galois–Hecke action, local type support and exact central-character parts at every level.

The generic patching theorem must expose cofinal ideals `I_n=((1+y_i)^(l^(e_ni))−1), e_ni≥n`, matched dimensions and maximal Cohen–Macaulay quotients in each exact patched sequence.

The residual filtration is patched only under the exactness hypotheses of MS Lemma 4.7; arbitrary inverse-limit patching is not asserted exact.

*Construction.* Form the fine levels as kernels of the residue-field quotient at `Q_n`; localize `U_v` at the chosen residual eigenvalues and prove the `O[Δ_n]` freeness and augmentation isomorphisms from the finite-level cover action and non-Eisenstein concentration. Adjoin frame variables and apply the MS weak-patching contract required of §R18.4.29. Keep its noetherian, cofinal-ideal and uniform-generator hypotheses, finite-level freeness and numerical equality. No domain hypothesis is imposed on the reducible local tensor product; the existing domain Kisin criterion is not used as if it covered this case. For a finite type `σ` use the arithmetic local coefficient sheaf of `σ∨` in cohomology, dualize and patch; pass compatibly through `σ/πⁿ` for integral free types. Patch the filtration using MCM residual graded quotients; use the early local type theorem to factor each action through `R_nr`, `R_unip`, `R_ps` or `R_N`.

Its API:

- `M_∞(σ)⊗_(S_∞)O≅M_0(σ)`, naturally in `σ` and level.
- Finite type exact sequences give exact patched sequences under the MCM quotient criterion.
- `1, St, σ_ps` and definite N have respectively nr, unip, ps and N support.
- The patched q-Iwahori module has graded pieces `N_∞, M_∞², N_∞` and agrees with `M_∞⊕M_∞(St)` by the Iwahori splitting.
- For a single fixed compatible patching datum and ultrafilter, maps of finite types induce R∞-linear maps of patched modules; identities and composites agree, naturally with augmentation and level maps.
- For a free O-type, construct its patched module from the compatible finite `σ/πⁿ` systems and inverse limit. Reduction to each `σ/πⁿ` agrees under the stated cofinal/freeness hypotheses; a torsion Pontryagin dual is not declared O-free.
- Exactness is asserted for the admissible systems of MS Lemma 4.7, not every inverse system; multiplication by `πⁿ` can become zero after patching despite each finite-level map being injective.

**Checks.**

- The zero type produces zero, which is handled separately from nonzero MCM support claims.
- The augmentation returns full H¹ dual, including its rank-two Galois factor; replacing it by a rank-one multiplicity space fails.
- The type lattice sequence gives `0→M_∞(1)→M_∞(σ_{ps,k})→M_∞(St_k)→0` with the declared orientation.

(Source: [MS19](#references) Lemma 4.7, p.21; Propositions 4.14 and 4.16, pp.26–27; Theorem 4.17, p.28; Theorem 4.19, p.30; Propositions 4.20–4.21, p.30 (The finite-level systems patch with exactness, augmentation, MCM and local support under these hypotheses))

*Needs:* [R18.4.20 Finite-level Taylor–Wiles prime datum](#r18420-finite-level-taylorwiles-prime-datum), [R18.4.27 Early finite-level quaternionic Galois–Hecke realization](#r18427-early-finite-level-quaternionic-galoishecke-realization), [R18.4.21 Exact central-character localization](#r18421-exact-central-character-localization), [R18.4.28 Early quaternionic local type correspondence](#r18428-early-quaternionic-local-type-correspondence), [R18.4.22 Auxiliary-prime integral types](#r18422-auxiliary-prime-integral-types), [R18.4.23 Supersingular cohomology filtration](#r18423-supersingular-cohomology-filtration); the commutative-algebra targets stated above.

### R18.4.30 Patched Steinberg branch flatness

Prove the regular-base flatness specialization of DeformationAndDerivedPatchingAlgebra §3.3's generic module miracle flatness: let `A → R` be a local homomorphism of noetherian local rings, A regular, M a finite MCM R-module and `dim R=dim A+dim(R/m_A R)`. For nonzero M, prove the supplier's support-dimension equality. Put `d=dim A`; the maximal ideal of A has d generators and `dim Supp_R M=dim R`. The dimension bound for quotienting a finite module by d elements and support containment give

`dim R−d ≤ dim Supp_(R/m_A R)(M/m_A M) ≤ dim(R/m_A R)=dim R−d`.

The quotient is nonzero by Nakayama. Thus the two bounds coincide and the supplier theorem makes M A-flat. Treat M=0 separately. Verify this specialization on the actual patched local-type rings, retaining all formally smooth factors. Prove the nodal thickening transfer: for a field `k`, `A = k[[X,Y]]/(X²Y)`, an `A`-algebra `R` and an exact sequence of `R`-modules `0 → L → M → N → 0`, assume `M` is `A`-flat, `XL = 0` and `XYN = 0`. Then `N = M/(XY)M` is flat over `B = A/(XY)` and `N/XN ≅ L`. Finally prove the nodal filtration transfer: let `R` be a complete local noetherian `B = k[[X,Y]]/(XY)`-algebra with residue field `k`; let `M` be `B`-flat, `YN = 0`, `N` flat over `B/(Y)`, `L ≅ M/XM` and `P ≅ L ⊕ M`. If `P` has a filtration with graded pieces `N`, `L ⊕ L`, `N` in that order, then `0 → N → M/YM → N → 0` is exact as `R`-modules. These are theorem targets with their displayed inputs and conclusions; no domain hypothesis is added. (Source: DeformationAndDerivedPatchingAlgebra §3.3 (generic module flatness); [MS19](#references), Lemmas 5.1–5.3, pp.31–33.)

**Theorem.** With the preceding finite-level patching datum, `M_∞(1)` is flat over `R_nr`, `N_∞` is flat over `R_N` and `M_∞(σ_{ps,O})` is flat over the regular `R_ps`. Residually `M_∞(St_k)` is flat over `B=k[[X,Y]]/(XY)` (with the retained formal smooth parameters), `M_∞(St_k)/X≅M_∞(1_k)`, and there is an exact sequence `0→N_∞→M_∞(St_k)/Y→N_∞→0`. All identifications are `R_∞`-linear and commute with the w-degeneracy maps.

The local rings are precisely the minimal-ramification models above, and the nonzero modules have the stated MCM dimension equality.

The type sequence and N,M²,N filtration are exact and compatible; zero modules are treated as flat separately.

*Proof route.* Apply the regular-base flatness specialization above to `R_nr`,`R_N`,`R_ps`. Verify the ambient ring dimension formula in the actual patched local tensor product and deduce the support-dimension equality for each nonzero MCM module by the displayed bounds. Treat `M=0` separately. Use the nodal thickening transfer above (MS Lemma 5.2): over `A=k[[X,Y]]/(X²Y)`, an exact `0→L→M→N→0` with M A-flat, `XL=0, XYN=0` yields `N=M/(XY)M` flat over B and `N/XN≅L`. For Proposition 6.11 use the residual ps patched ambient ring, on which `M(σ_ps)` acts, before passing to the unipotent quotient. Apply the nodal filtration transfer above (MS Lemma 5.3) to `M=M_∞(St_k), L=M/XM`, the Iwahori decomposition `P=L⊕M` and its N,L²,N filtration. Its hypotheses include N flat over B/(Y). Obtain the stated exact sequence modulo Y. For Proposition 6.12 use the residual unipotent patched ambient ring; the ps ring does not carry the coordinate-preserving B-algebra structure. This corrects the two swapped ambient rings printed on p.38.

**Checks.**

- For `A=k[[t]]`, `R=A[[x]]` and `M=R`, the closed-fibre support has dimension one and `2=1+1`; the specialization gives A-flatness.
- For `A=k[[t]]`, `R=A` and `M=k`, the MCM hypothesis fails and M is not A-flat; the ambient ring dimension formula alone is insufficient.
- For `M=0`, flatness holds without assigning it the nonzero support dimension used above.
- Replacing X²Y by XY before applying the first lemma invalidates its kernel calculation.
- All smooth framing factors survive; the fixed-determinant q-local core has four variables.

(Source: DeformationAndDerivedPatchingAlgebra §3.3 (generic module flatness); [MS19](#references) Lemmas 5.1–5.3, pp.31–33; Propositions 6.10–6.12, pp.37–38 (Regular-base flatness and the two nodal transfer lemmas yield the Steinberg branch identities))

*Needs:* [R18.4.29 Quaternionic Ihara patching functor](#r18429-quaternionic-ihara-patching-functor), [R18.4.19 Local deformation models for quaternionic Ihara](#r18419-local-deformation-models-for-quaternionic-ihara); DeformationAndDerivedPatchingAlgebra §3.3 (generic module miracle flatness); the two nodal transfer targets stated above.

### R18.4.31 Patched degeneracy surjectivity

**Theorem.** For constant residual coefficients and the large-image datum, the homological trace map `M_{∞,K_0(w)}(St_k)→M_{∞,K}(St_k)²` is surjective. Specializing by X and then the `S_∞` augmentation gives the surjective finite-level trace `H₁(X_(K_0(w)),k)_m→H₁(X_K,k)_m²`, first on the chosen central character and then on the whole localized module.

The [R18.4.30 Patched Steinberg branch flatness](#r18430-patched-steinberg-branch-flatness) exact sequences are constructed at K and `K_0(w)` compatibly.

The target source levels at w are small and hyperspecial/Iwahori, and definite Ihara is available from R18.3.

*Proof route.* Form the commuting two-row short exact diagram modulo Y with outer terms `N_∞` and `N_∞²`. Use the general-field definite Ihara theorem [R18.3.8 Definite Ihara lemma over an arbitrary totally real field](#r1838-definite-ihara-lemma-over-an-arbitrary-totally-real-field) (MS Theorem 6.8) to make the two outer trace maps surjective after augmentation; the existing restricted KW definite degeneracy theorem alone does not cover this F. The finite patched cokernels vanish by Nakayama; the short exact diagram then makes the middle map modulo Y surjective. Apply Nakayama again with Y in the maximal ideal to get the full Steinberg map surjective. Tensor with the unramified branch `X=0`, using [R18.4.30 Patched Steinberg branch flatness](#r18430-patched-steinberg-branch-flatness), then specialize `S_∞` to k. Remove the central character quotient by the finite central-algebra Nakayama argument.

**Checks.**

- Use surjectivity of finite cokernels and Nakayama; no exactness of tensoring an arbitrary short exact sequence is assumed.
- The proof never uses an `R=T` theorem or a patching outcome of modularity lifting.

(Source: [MS19](#references) Proof of Theorem 6.5, p.38 (A compatible exact diagram transfers definite trace surjectivity to the curve through the two branch specializations))

*Needs:* [R18.4.30 Patched Steinberg branch flatness](#r18430-patched-steinberg-branch-flatness), [R18.3.8 Definite Ihara lemma over an arbitrary totally real field](#r1838-definite-ihara-lemma-over-an-arbitrary-totally-real-field), [R18.4.21 Exact central-character localization](#r18421-exact-central-character-localization), [R18.4.5 Cohomological degeneracy maps](#r1845-cohomological-degeneracy-maps).

### R18.4.32 Large-image residual Ihara lemma

**Theorem.** Let l>2, D/F a quaternion division algebra split at exactly one real place, K sufficiently small and hyperspecial at a split finite place w, and `Λ a` finite k-representation of `K^w` trivial on the rational central stabilizers. Let m be non-Eisenstein with absolutely irreducible `ρ̄_m`. Assume l divides `|ρ̄_m(G_F)|`. If `l=5` and proj `ρ̄_m(G_F)≅PGL₂(F₅)`, assume ker proj `ρ̄_m` is not contained in `G_F(ζ₅)`. Then `δ:H¹_et(X_K,L_Λ)_m²→H¹_et(X_(K_0(w)),L_Λ)_m` is injective. The exceptional condition is automatic if `√5∉F`. The theorem allows w|l only when the coefficient action is away from w. It makes no assertion for `l=2` or the exceptional small images.

All coefficient and effective smallness hypotheses above; the same away Hecke ideal is used at both levels.

*Proof route.* Choose the auxiliary unipotent q and the minimal coefficient ring. Construct the Taylor–Wiles systems and their local-type patching functor without modularity lifting. Apply [R18.4.31 Patched degeneracy surjectivity](#r18431-patched-degeneracy-surjectivity) and finite-dimensional duality to get constant residual cohomological injectivity. Use [R18.4.11 Finite-cover reduction for Ihara coefficients](#r18411-finite-cover-reduction-for-ihara-coefficients) to extend to `Λ`; descend or extend the finite coefficient field by faithful flatness.

**Checks.**

- The statement does not replace the large-image condition by absolute irreducibility alone.
- The local coefficient factorization at w must be checked even when w lies over l.
- The proof uses two l-adic inputs: the potentially semistable local quotient of §R18.4.19 (Kisin) and the l-adic local–global compatibility of §R18.4.27 (Saito, Kisin). It also uses the local flatness, weak-patching and auxiliary-type targets of §§R18.4.22, R18.4.29–R18.4.30, SelmerIwasawaCohomology §§2A.1–2A.5, GlobalGaloisDeformations §§3.3–3.7 and the MS detecting, selection and dimension targets of §R18.4.20 here. These are inputs of the proof, not additional image hypotheses.

(Source: [MS19](#references) Theorem 6.5 and Remarks 6.6–6.7, p.34; proof, p.38 (The residual Ihara result has the large-image and `l=5` Taylor–Wiles hypotheses, and is proved for arbitrary finite coefficients away from w))

*Needs:* [R18.4.18 Auxiliary unipotent prime](#r18418-auxiliary-unipotent-prime), [R18.4.31 Patched degeneracy surjectivity](#r18431-patched-degeneracy-surjectivity), [R18.4.11 Finite-cover reduction for Ihara coefficients](#r18411-finite-cover-reduction-for-ihara-coefficients).

### R18.4.33 Integral Ihara saturation

**Theorem.** Under [R18.4.32 Large-image residual Ihara lemma](#r18432-large-image-residual-ihara-lemma), let `L_O` be a finite free O-lattice system with reduction `Λ` and coefficient action away from w. Then `δ:H¹_et(X_K,L_O)_m²→H¹_et(X_(K_0(w)),L_O)_m` is injective and its image is saturated; the cokernel is finite free over O. A finite extension of coefficient DVRs preserves injectivity, saturation and a finite-free cokernel. After reduction to `O/λⁿ` the map is a split injection with finite-free cokernel over `O/λⁿ`; no λ-torsion-freeness of this Artinian cokernel is asserted. This is an integral consequence of the residual theorem and the established control isomorphisms; it is independent of `Δ` being a unit.

The localized source and target have the finite-free and reduction statements of [R18.4.10 Non-Eisenstein integral cohomology control](#r18410-non-eisenstein-integral-cohomology-control).

All image, smallness and coefficient hypotheses of the residual theorem hold.

*Proof route.* Identify reduction of the integral degeneracy map with the residual map by functorial cohomology control. Apply [R18.4.32 Large-image residual Ihara lemma](#r18432-large-image-residual-ihara-lemma) and [R18.4.17 Residual injectivity and DVR saturation](#r18417-residual-injectivity-and-dvr-saturation) to obtain injectivity and finite-free cokernel. Tensor the resulting split short exact sequence of finite-free DVR modules to any coefficient extension or `O/λⁿ`.

**Checks.**

- A level-raising ideal with `Δ≡0` is still allowed by Ihara.
- The result is not asserted for arbitrary integral weights that act nontrivially at w.
- For the inclusion `O→O², x↦(x,0)`, the reduced cokernel is `O/λⁿ`. It is free over `O/λⁿ` but has nonzero λ-torsion, so DVR saturation cannot be asserted after Artinian reduction.

(Source: [MS19](#references) Theorem 6.5, p.34, with §2.10 and Lemma 6.4, pp.10,34 (Residual injectivity and local coefficient control are the inputs; saturation is derived here by the stated DVR criterion))

*Needs:* [R18.4.10 Non-Eisenstein integral cohomology control](#r18410-non-eisenstein-integral-cohomology-control), [R18.4.32 Large-image residual Ihara lemma](#r18432-large-image-residual-ihara-lemma), [R18.4.17 Residual injectivity and DVR saturation](#r18417-residual-injectivity-and-dvr-saturation), [R18.4.5 Cohomological degeneracy maps](#r1845-cohomological-degeneracy-maps).

### R18.4.34 Saito quaternionic coefficient projector

**Finite-level specialization**. Let `g=[F:ℚ], k=(k_i,w)` with `k_i≥2`, all `k_i≡w mod 2` and `w≥max_i k_i`. Use Saito’s actual CM/PEL bridge `M×N→M″` and CM elliptic family `A₀→N₀`, not an elliptic family on M. After a splitting coefficient field L, the PEL endomorphism algebra is a product of two `M₂(L)` factors at each i; select the indicated second/conjugate factor and a rank-one matrix idempotent `e_i`. Its action on `R¹a_*L_λ` has rank two. Import Saito’s model and the degree-one, Young/symmetric/determinant and CM projectors from WeightsInEtaleCohomology R34.3, ‘Hilbert and Shimura models’, and specialize them to the matching finite levels. They give `X=α*A^{g(w−2)}×β*A₀^{a}, a=(g−1)(w−2)`, and an L-linear algebraic correspondence e. Write `q₀=(2g−1)(w−2)`. The only nonzero projected `R^j c_*` is `j=q₀`, with `eR^q₀c_*=pr₁*F(k)⊗β*F(χ₀)^a`. Here `F(χ₀)`, after forgetting the torus action, has Tate type `L_λ(−1)`. Leray yields `eH^j(X_Ē,L_λ)≅H^{j−q₀}(M_F̄,F(k))⊗H⁰(N_Ē,F(χ₀)^a), G_E-` and Hecke-equivariantly. Selecting an actual CM eigensummand `L_λ(−a)` identifies the selected `degree-(q₀+1)` factor with `H¹(M,F(k))(−a)`.

Small compatible levels and stable lattices admit the stated PEL and CM abelian schemes and maps `α,β`; the effective descent is part of the coefficient system.

All determinant exponents `(w−k_i)/2` are nonnegative; rational idempotents have denominators, so exclude their support for an integral action.

For the good-model comparison require Saito Lemma 4: p splits in the chosen imaginary quadratic `E₀`, the quaternion algebra is split at the distinguished p-place, K″ has the stated hyperspecial p-component, and compatible level changes retain the p-components (hence induce prime-to-p isogenies). The actual PEL and CM abelian schemes and correspondences extend under these hypotheses; `λ∤p`.

For the invoked semistable-model form of Saito Lemma 4, choose a further sufficiently small level with every geometric curve component of genus greater than one; at a good smooth model the same correspondence extension applies directly.

*Specialization.* Match the supplied α,β bridge, PEL and CM families, coefficient field embeddings, finite levels and lattice pairs with the quaternionic objects of §§R18.2.1 and R18.4.1. Transport the supplied correspondence and projected Leray comparison through these actual identifications, verifying the selected second/conjugate matrix factor and the degree shift q₀. Keep the bridge identity `α*F″(k)≅pr₁*F(k)⊗β*F(χ̄)^a`, where `χ₀=χχ̄`. The selected CM elliptic projector has image `F(χ)` in R¹, of weight one. Tensoring its a factors with the bridge factors `F(χ̄)^a` gives `F(χ₀)^a`; only after this tensor product and forgetting the torus action is the correction Tate `(−a)`. Verify Lemma 4's split-p, fixed-p-component and genus hypotheses before importing the extended model. Preserve its coefficient-linear cohomological projector, descent and prime-to-p isogenies. Choose the CM eigensummand before extracting H¹(−a); no saturated integral image follows from rational projection.

Its API:

- Each selected `e_iR¹` has rank two, and its symmetric/determinant projector has the advertised representation.
- `eR^j c_*=0` for `j≠q₀` and the `j=q₀` row is F(k) tensored with the stated CM correction.
- The Leray comparison is `G_E`- and Hecke-equivariant in all degrees.
- Under the split-p, hyperspecial PEL and fixed-p-level hypotheses of Lemma 4, extend the actual abelian schemes and prime-to-p correspondences, compatibly with good-fibre specialization; exclude projector denominators for integral actions.
- On every declared cohomological realization the induced action satisfies `e_*²=e_*` and commutes with the indicated Galois and Hecke actions. The L-linear algebraic correspondence itself is not required to satisfy equality `e∘e=e` in the correspondence ring.
- Compatible level maps with unchanged p-components give prime-to-p isogenies of the PEL/CM families, intertwine the projectors and satisfy identity/composition compatibility on their cohomological summands.

**Checks.**

- For `w=k_i=2, q₀=a=0` and the degree-one comparison returns constant weight-two curve cohomology.
- For `g=2,w=4, q₀=6` and `a=2`: the selected degree is seven and the cohomology factor is `H¹(F(k))(−2)`.
- At a good CM elliptic fibre, F(χ) and F(χ̄) each have weight one; their product F(χ₀) has weight two and Tate type `(−1)` after forgetting the torus action. Identifying either R¹ constituent alone with `(−1)` fails this weight test.
- For `k=(6,2),w=4` the exponent `(w−6)/2` is negative; the direct tensor construction is excluded.
- An idempotent containing `1/λ` does not define an integral projector on an O-lattice.

(Source: [Sai09](#references) §§4–5, pp.19–25; §§6.1–6.3 and Lemma 3, pp.25–30; Lemma 4, pp.32–33 (The coefficient projector uses higher-dimensional quaternionic PEL powers and a CM correction, with an explicit degree shift and good-model correspondence extension))

*Needs:* [R18.2.1 Quaternionic auxiliary PEL instance](#r1821-quaternionic-auxiliary-pel-instance), [R18.4.1 Quaternionic algebraic local systems](#r1841-quaternionic-algebraic-local-systems); [PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md) `M3`; [WeightsInEtaleCohomology](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/WeightsInEtaleCohomology/README.md) `R34.3, Hilbert and Shimura models; Saito’s semistable model and period comparison`.

### R18.4.35 Quaternionic and inner-cohomology purity

**Theorem.** At a good proper model prime `p, λ∤p`, the rank-two Morita summands `V_i` of the genuine quaternionic PEL family are pure of geometric weight one. The raw tensor coefficient `⊗_i Sym^(n_i)V_i⊗det(V_i)^(d_i)(b)` has weight `r=Σ_i n_i+2Σ_i d_i−2b`, hence H¹ on the proper curve has weight r+1. For Saito’s normalized F(k), the selected `degree-(q₀+1)` smooth proper cohomology is pure of weight `q₀+1` and equals `H¹(F(k))(−a)`; therefore H¹(F(k)) has weight `q₀+1−2a=w−1`, and its twist (b) has weight `w−1−2b`. The statement descends from `G_E` to `G_F` at places where the actual coefficient representation is unramified, by taking powers of Frobenius. For a smooth open Hilbert model and a lisse pure coefficient of weight r, its inner `H_!^j=im(H_c^j→H^j)` is pure of weight r+j. No whole-open-cohomology purity, bad-reduction purity or rational/integer Frobenius polynomial for an arbitrary L-projector factor is asserted.

Good smooth proper spreading for the indicated abelian scheme, curve and total projector variety; coefficients and projectors extend at p.

All algebraic and parity hypotheses of [R18.4.34 Saito quaternionic coefficient projector](#r18434-saito-quaternionic-coefficient-projector); its CM eigensummand exists over the chosen coefficient field.

For the open Hilbert clause the actual sheaf extends as lisse pure of weight r on the chosen smooth finite-field fibre.

In the raw tensor formula the `n_i` are nonnegative integers and the `d_i` and `b` are integers; negative determinant exponents are inverse line powers over the rational coefficient field.

*Proof route.* Import abelian Weil purity and the operations on pure representations to obtain the raw rank-two tensor weight; apply proper smooth direct-image/cohomology purity. Use [R18.4.34 Saito quaternionic coefficient projector](#r18434-saito-quaternionic-coefficient-projector) and its good-model comparison. The selected smooth proper `H^(q₀+1)` has that weight; its CM factor has weight 2a. Subtract 2a and calculate `(2g−1)(w−2)+1−2(g−1)(w−2)=w−1`. Use generic weights operations for the Tate twist. For descent compare `Frob_u` with `Frob_v^f` at an unramified place; the absolute values of the fth powers imply the same weight at v. For the open Hilbert clause import §7.12, whose compact-support upper and ordinary-support lower bounds meet on the image.

**Checks.**

- For `g=2,w=4` the coefficient H¹ weight is three, not seven.
- Raw coefficients and normalized F(k) must not be assigned the same weight merely because they use the same abelian family.
- One factor with `n₁=2, d₁=−1, b=1`: `Sym²V₁⊗det(V₁)^(−1)` is the trace-zero part of `End(V₁)`, of weight 0, and the twist (1) lowers it to `r=2−2−2=−2`, so H¹ has weight −1. Reading the twist as raising weight gives 2 and 3. A twist `b=1/2` is not defined over the rational coefficient field without a chosen square root of the residue cardinality, which is why b is an integer.

(Source: [Sai09](#references) Lemma 3, p.30, and Lemma 4, pp.32–33 (The projector realizes normalized coefficients with the CM twist on a good total-space model); [Del80](#references) Corollaries 3.3.4–3.3.6, printed p.206 (The two support bounds imply pure inner cohomology; proper smooth purity is their proper specialization))

*Needs:* [R18.4.34 Saito quaternionic coefficient projector](#r18434-saito-quaternionic-coefficient-projector), [R18.4.13 Finite-level Hilbert support comparison](#r18413-finite-level-hilbert-support-comparison); [DeligneWeightsAndPurity](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/DeligneWeightsAndPurity/README.md) `§1.4`, `§4.3`, `§7.12`; [WeightsInEtaleCohomology](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/WeightsInEtaleCohomology/README.md) `R34.1, Linear algebra operations and rational integrality`, `R34.2, Purity and integral polynomials at good reduction`.

### R18.4.36 Quaternionic coefficient purity

**Theorem.** At a finite good place away l, a specified algebraic projector on the auxiliary abelian scheme gives a rank-two lisse coefficient constituent pure of weight one. An algebraic symmetric/tensor coefficient system of total geometric weight r is pure of weight r; since X is proper smooth, H¹(X, L) is pure of weight r+1 for geometric Frobenius. The quaternionic rank-two constituent and its projector must be verified; an elliptic-family purity theorem alone is insufficient for this higher-dimensional auxiliary PEL family. The weight is computed through the Saito projector and the coefficient-purity theorem of this layer ([R18.4.34 Saito quaternionic coefficient projector](#r18434-saito-quaternionic-coefficient-projector), [R18.4.35 Quaternionic and inner-cohomology purity](#r18435-quaternionic-and-inner-cohomology-purity)); the model and projector are supplied by WeightsInEtaleCohomology R34.3 and specialized at the finite quaternionic levels here.

O is the ring of integers of a finite extension of `ℚ_l`, and the algebraic coefficient lattice is U-stable with a specified central character, trivial on each rational scalar stabilizer, and has finite reductions descending through the effective central kernel as in §R18.4.1; an integral coefficient pairing is required where duality is used. Good smooth fibre; l invertible; compatible Frobenius-commuting projectors and actual pure coefficient constituents.

*Proof route.* Apply the Saito projector [R18.4.34 Saito quaternionic coefficient projector](#r18434-saito-quaternionic-coefficient-projector) to isolate the rank-two Morita constituent of the auxiliary PEL family. Check the Morita/splitting constituent and the symmetric/tensor weight arithmetic. Apply [R18.4.35 Quaternionic and inner-cohomology purity](#r18435-quaternionic-and-inner-cohomology-purity), that is proper smooth Weil II purity, to H¹.

**Checks.**

- For weight-two trivial coefficients, H¹ has geometric weight one.
- A rank-two Morita summand has weight one; the entire auxiliary R¹ is not thereby a rank-two local system.
- A Tate twist by b subtracts 2b from the coefficient and cohomology weights, with the supplied projector and embedding retained.

(Source: [YZ18](#references) §3.2, moduli problem F1, U′p, pp.553–554, the auxiliary family only; specialize the R34.3 coefficient projector with its coefficient embeddings and model hypotheses; [Del80](#references) §3.3, Theorem 3.3.1, p.204, and Corollaries 3.3.4–3.3.6, p.206, pure coefficients on a smooth proper curve.)

*Needs:* [R18.4.1 Quaternionic algebraic local systems](#r1841-quaternionic-algebraic-local-systems), [R18.4.34 Saito quaternionic coefficient projector](#r18434-saito-quaternionic-coefficient-projector), [R18.4.35 Quaternionic and inner-cohomology purity](#r18435-quaternionic-and-inner-cohomology-purity).

### Examples

For the degeneracy Gram operator with `q=2, T=3` and `S=1` the discriminant `(q+1)²−S⁻¹T²` vanishes and `(1,−1)` lies in the kernel; for `S=2` the operator sends (0,1) to (3/2,3). A trivial component group with `q_v=3` gives `T_v=4` and `S_v=1`.

### Dependencies

This layer uses earlier layers R18.2, R18.3, R18.1, H3, H4; AdelicAlgebraicGroups (§3.4); AlgebraicModularFormsAndSerreWeights (R15.5A.1–R15.5A.2); ArithmeticGaloisDuality (D7, R02.4); ArithmeticGaloisRepresentations (§§1.2, 1.6, 1.9, 2.4); ArithmeticLocallySymmetricSpaces (ALS.1–ALS.4, ALS.5a–ALS.5b, ALS.6, ALS.F.3, ALS.F.5–ALS.F.7); GL2AutomorphicRepresentationsAndTransfer (§§R16.2.13, R16.4.5, R16.6.3, R17.3.1, R17.3.3, R17.3.5–R17.3.9); AutomorphicSpectralTheory (Layers 4, 6, §§5.10, 5.12, 5.14); ClassicalAdicEtaleCohomology (§§1.1–1.5, 9.2–9.7, 11.1), EtaleCohomologyFoundations (§§F.0–F.4), ComplexComparisonPartII (§§C6.3–C6.6); DeformationAndDerivedPatchingAlgebra (§3.3); LocalGaloisDeformationRings (§§1.1, 1.15–1.16); GlobalGaloisDeformations (§§3.3–3.7); DeligneWeightsAndPurity (DWP.1, DWP.4, DWP.7); IntegralHeckeAndGaloisDeterminants (Layer 1, §3a.1, Layer 4); LefschetzPencilsAndVanishingCycles (§§7a.1–7a.2); ModularCurvesPartII (§§14.1–14.4a); PELModuli (M3); FiniteFlatGroupsAndIntegralPadicHodgeTheory (§§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28); SelmerIwasawaCohomology (Layer 2); SmoothRepresentationsOfLocalGroups (SR.3); WeightsInEtaleCohomology (R34.1, R34.2, R34.3, R34.6); the Tau Ceti roadmaps AlgebraicTopology (Layer 6), Chebotarev (Layer 10), ClassFieldTheory (Layer 12); Tau Ceti `TauCeti.ClassFieldTheory.rayClassArtinEquiv`, `TauCeti.LocalCoefficientSystem`, `TauCeti.LocalCoefficientSystem.monodromyRepresentation`, `TauCeti.LocalCoefficientSystem.pullback`; Mathlib `IsDiscreteValuationRing`, `Module.free_of_finite_type_torsion_free'`, `NumberField.Units.instZLattice_unitLattice`, `Rep.resCoindAdjunction`, `Representation.coind`.

## Layer R18.3, part 2: Early Galois compatibility and localized control

With finite-level cohomology and its characteristic-zero eigenspaces available, identify the Galois representations attached to the relevant eigensystems at the finite level. Then prove the localized control of auxiliary-level modules that Taylor–Wiles arguments consume. No step uses patching or Taylor–Wiles control itself. The standing hypotheses of part 1 apply to §§R18.3.30–R18.3.32; the individual realization §R18.3.29 has the general totally real field domain stated there.

### R18.3.30 Distinct unramified residual roots exclude Steinberg

**Theorem.** Let `v∤p, q_v≡1 mod p`, and let `ρ_f` be a rank-two representation with a stable lattice whose residual semisimplification is unramified at v and has two distinct Frobenius eigenvalues. If its local semisimplification were `ε_p γ⊕γ` for an unramified `γ`, both residual Frobenius eigenvalues would be equal. Thus no unramified twist of Steinberg compatible with `ρ_f` can contribute to this residual system. Applied using early local compatibility, this supplies the characteristic-zero rank equality in KW Corollary 7.5.

A genuine stable lattice and its residual semisimplification are given; the local special shape is supplied by the early compatibility target when applied to eigenforms.

v∤p; arithmetic Frobenius gives `ε_p(Frob_v)=q_v`; `q_v≡1` in k.

*Proof route.* The special local representation has semisimplified characteristic polynomial `(X−q_v γ(Frob_v))(X−γ(Frob_v))`. Its integral unit-valued `γ` reduces to a single value because `q_v≡1`; lattice reduction preserves the characteristic polynomial. Contradict the distinct-root polynomial of the given residual representation, and combine with the Iwahori fixed-space calculation.

**Checks.**

- For `q≡1` in `F₃, γ=2` yields the repeated root 2.
- If q≢1 the two special roots can be distinct, so the congruence hypothesis cannot be omitted.

(Source: [KW09](#references) Corollary 7.5 proof, p.66 (The local–global input is used only to rule out special components at the selected primes); [Tay06](#references) Lemma 2.2 proof, p.747 (The same exclusion gives equality of ranks after selecting the simple root))

*Needs:* [R18.3.29 Early rank-two eigensystem realisation and local compatibility](#r18329-early-rank-two-eigensystem-realisation-and-local-compatibility), [R18.3.28 Unramified Iwahori root and degeneracy normalisation](#r18328-unramified-iwahori-root-and-degeneracy-normalisation); [ArithmeticGaloisRepresentations](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md) `§2.4`, `§1.9`.

### R18.3.31 Localized eigenroot and coinvariant control

**Theorem.** Let m be non-Eisenstein and let the specified residual system be unramified at each `v∈Q`, with `q_v≡1 mod p` and two distinct arithmetic Frobenius eigenvalues `α_v, β_v`. Retain a characteristic-zero local compatibility hypothesis at these auxiliary places: for every constituent in this localized module, its two-dimensional Galois representation has stable O-lattice with this residual system, and its Frobenius-semisimple Weil–Deligne parameter agrees with the normalized local `GL₂` parameter. Establish the local Steinberg exclusion from these hypotheses: a Steinberg twist has Frobenius eigenvalue ratio `q_v`, hence equal residual eigenvalues when `q_v≡1`, contrary to `α_v≠β_v`. With that exclusion, choose the Hensel root `A_v` lifting `α_v` in `X²−T_vX+q_vψ(π_v)`. Localization at `U_v−α_v` is finite free over `O[Δ_Q]`, of rank `rank_O S(U, O)_m`, and its `Δ_Q`-coinvariants identify with `S(U, O)_m` through `ξ_v(f)=A_v f−diag(1, π_v) f`. The geometric freeness theorem alone makes no assertion that such Galois representations or compatibility data exist.

Residual irreducibility/non-Eisenstein localization; `q_v≡1 mod p`, distinct `α_v, β_v`; actual characteristic-zero local–global compatibility supplied.

*Proof route.* Apply the Hensel eigenroot factorization and construct the `ξ_v` maps. Use [R18.3.29 Early rank-two eigensystem realisation and local compatibility](#r18329-early-rank-two-eigensystem-realisation-and-local-compatibility), the selected-root map [R18.3.28 Unramified Iwahori root and degeneracy normalisation](#r18328-unramified-iwahori-root-and-degeneracy-normalisation) and [R18.3.30 Distinct unramified residual roots exclude Steinberg](#r18330-distinct-unramified-residual-roots-exclude-steinberg) to exclude the unwanted Steinberg branch at Q and obtain the characteristic-zero isomorphism and equal ranks. Use the residual [R18.3.9 Definite Ihara degeneracy map](#r1839-definite-ihara-degeneracy-map) theorem (KW Lemma 7.1) as in KW Corollary 7.5 to prove integral surjectivity. Take the `Δ_Q`-equivariant direct factor and prove the coinvariant/rank comparison.

(Source: [KW09](#references) §7.4, construction of `ξ_v` and Corollary 7.5 with proof, pp.65–66.)

*Needs:* [R18.3.14 Integral diamond freeness](#r18314-integral-diamond-freeness), [R18.3.9 Definite Ihara degeneracy map](#r1839-definite-ihara-degeneracy-map), [R18.3.29 Early rank-two eigensystem realisation and local compatibility](#r18329-early-rank-two-eigensystem-realisation-and-local-compatibility), [R18.3.30 Distinct unramified residual roots exclude Steinberg](#r18330-distinct-unramified-residual-roots-exclude-steinberg), [R18.3.28 Unramified Iwahori root and degeneracy normalisation](#r18328-unramified-iwahori-root-and-degeneracy-normalisation), [R18.3.22 Definite Jacquet–Langlands realization](#r18322-definite-jacquetlanglands-realization), [R18.3.6 Split Hecke normalization](#r1836-split-hecke-normalization).

### R18.3.32 Fixed ramified signs throughout a localized eigensystem

**Theorem.** Assume the early Galois/local compatibility target. At each finite `v∈Σ`, with `U_v=O_Dv×` for p>2 and `U_v=D_v×` for `p=2`, the representations attached to all eigenforms in `S_{k₀,ψ}(U,O)_m` have a common unramified character `γ_v` and shape `[[ε_p γ_v,*],[0,γ_v]]`, with `γ_v²=ψ_v`. For p>2, under the residual-sign identifiability hypotheses below, the common residual system distinguishes the two square roots; for `p=2` the full division-level coefficient extension fixes the actual uniformiser eigenvalue and hence the lift. In the stated arithmetic Frobenius and right-translation conventions, `γ_v(Frob_v)` equals the eigenvalue `λ_v` of `R_Π`, where `ν_D(Π)=1`. At a full division factor `λ_v=r_v⁻¹`, so `γ_v(Frob_v)` is the inverse coefficient-action value, not the inverse of `λ_v`. The extension class need not be independent of the eigenform.

m is non-Eisenstein and is an actual acting eigensystem; all eigenforms have the common residual representation.

Parallel weight `k₀=2` if `p=2`; `Σ` is disjoint from v|p when `k₀>2`; `ψ_v` is unramified at `Σ`.

At `p=2` use full `D_v×` at every `v∈Σ`, not only those above 2, and fix the chosen central-compatible extension.

For odd p and v∤p require either `1+q_v` nonzero in k or the common residual local representation to be ramified. For v|p retain p unramified in F, so the residual cyclotomic inertia character is nontrivial.

*Proof route.* The finite local transfer identifies compact-fixed division components with unramified Steinberg twists. Apply the early compatibility target to obtain `γ_{v,f}²=ψ_v`. For odd p at v∤p, if `1+q_v` is nonzero the common residual trace `(1+q_v)γ_v(Frob_v)` distinguishes the roots. If the residual representation is ramified, its nonzero unipotent inertia has a unique invariant line, distinguishing the unramified quotient character. At v|p use the nontrivial residual cyclotomic inertia character under the unramified-field hypothesis. Opposite roots in characteristic zero have distinct reductions for odd p. For `p=2` the full division-level coefficient character `τ_r(Π)=r` fixes `R_Π=r⁻¹`. Local transfer sends that right-action character to the Steinberg twist `κ` with `κ(Nrd Π)=r⁻¹`. Arithmetic local compatibility gives `γ(Frob_v)=r⁻¹`, independently of f.

**Checks.**

- At `p=2` the two integral roots reduce equally, so residual data alone cannot fix the sign.
- Fixing `U_v=D_v×` and its coefficient character fixes the local lift even at `p=2`.
- The upper-right extension class may vary while `γ_v` is fixed.
- At `p=3, q_v≡−1, γ(Frob_v)=1` or `−1` gives the same unordered local residual pair `{1,−1}`; an unramified residual representation does not identify the sign.
- Over `ℤ₂`, for `ψ_v(Nrd Π)=9` and coefficient root `r=±1/3`, the two roots are distinct units with equal reduction. The corresponding `R_Π` eigenvalue and `γ(Frob_v)` are `±3`, whose squares are 9. Taking the inverse right-action eigenvalue would give `±1/3` and square `1/9`, contradicting `γ²=ψ`.

(Source: [KW09](#references) Lemma 7.2 and remark, pp.60–61 (Gives the level hypotheses and separates the odd-prime residual argument from the dyadic full-level argument. The uniformizer value is computed from the declared right-translation action; the residual sign inference is restricted by the hypotheses above); [Tay06](#references) Lemma 1.7(1), pp.744–745; arithmetic reciprocity convention, p.733 (For the corresponding Steinberg quotient character away from p, its arithmetic uniformizer value equals the U eigenvalue, consistent with the direct right-translation value after local transfer))

*Needs:* [R18.3.17 Division valuation and central-character extension](#r18317-division-valuation-and-central-character-extension), [R18.3.19 Finite quaternion local transfer needed by the definite comparison](#r18319-finite-quaternion-local-transfer-needed-by-the-definite-comparison), [R18.3.29 Early rank-two eigensystem realisation and local compatibility](#r18329-early-rank-two-eigensystem-realisation-and-local-compatibility), [R18.3.15 Residual quaternionic Hecke ideal](#r18315-residual-quaternionic-hecke-ideal).

### Examples

For `q≡1 mod p` the two diagonal Frobenius factors of a special representation have the same residual root, which is exactly what the distinct-root hypothesis of localized control excludes.

### Dependencies

This layer uses earlier layers R18.3, R18.4; ArithmeticGaloisRepresentations (§§1.1–1.12, §2.4); FiniteFlatGroupsAndIntegralPadicHodgeTheory (§§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28) and §R18.4.27.

## Layer R18.6: Interfaces for arithmetic applications

This layer has no targets of its own. It names what the arithmetic applications consume:

- the canonical varieties and their fields, finite levels and effective stabilizers from H1–H4 and R18.1;
- the model, Hodge-line and torsion comparisons from R18.2;
- the definite coefficient modules, their isotropy exponents, the definite Ihara lemma and the conditional auxiliary-level controls from R18.3;
- the integral coefficient cohomology, the Ihara lemma and the saturation hypotheses from R18.4, retaining the topological hypotheses of ALS.F.3 stated in §R18.4.12 for every non-finite ordinary sheaf/singular identification and §R18.4.12's finite-cell completion comparison for nonconstant O-coefficients;
- the arithmetic Drinfeld quotient, its central-twisted right-s descent action of §R18.1.1a and the corresponding graph, monodromy and tower comparisons from R18.5; the definite class-set `HeckeFamily` of §R18.5.17a and the two-place Shimura-Jacobian torsion realization of §R18.5.18 use the shared Néron-model interfaces; at higher level retain the full unit inertia correction.

For potential modularity, use H6's selected quasi-projective component, its field of definition, its universal family and the constructed real and finite local opens. Each application carries the prime, lattice, component and level hypotheses of the construction it uses. Several things are not provided: local torsion realizability beyond the contract of §H6.5, an unconditional integral Ihara lemma, the bridge determinant comparison at places with `F_v/ℚ_p` ramified, local–global compatibility at non-discrete-series places for fields of even degree when `π` has no finite discrete-series component, a universal family on every coarse quotient, and any proof of Moret–Bailly or of modularity lifting (KW09 §§7.4–7.5, pp.63–67; ACC+23 §7.2.5, pp.1103–1106; CDN20 §§5.2.1–5.2.2, pp.40–43).

## Scope of the comparison theorems

The targets distinguish the following mathematical hypotheses and domains.

- Effective torsion-free levels are constructed by projective neatness in §R18.3.16. The prime-to-p averaging theorem §R18.3.4 uses unit stabilizer orders; it makes no additional auxiliary field-degree claim.
- The odd-prime sign inference of KW Lemma 7.2(i), p.61, fails as written when `q_v≡−1 (mod p)` at an unramified residual place, since the two signs then have the same unordered residual Frobenius data. §R18.3.32 therefore assumes `1+q_v≠0` in k, residual ramification, or the cyclotomic inertia argument above p.
- In the ordinary case of Taylor's Lemma 1.2 (p.11) the polarization module is made principal through the norm from the class group of N. The argument there uses the wide Hilbert class field of M, so it proves surjectivity onto the wide class group only; an ordered isomorphism j needs the narrow class. §H6.5 therefore adds the hypothesis (C6), which holds when N/M is ramified at some finite place. Taylor leaves Lemma 1.3 to the reader; §H6.5 (O3) supplies its route.
- The algebraic-space construction of §H2.2 is refined to a scheme by scheme representability of the DP model (§H2.2b); every global scheme use of the DP model includes this refinement.
- The pointwise bridge extension and filtered comparison of §§R18.2.16–R18.2.18 require verified finite-local crystalline lattice descent, including the bridge tensor. The τ-part and determinant comparisons of §§R18.2.17–R18.2.18 additionally require `F_v/ℚ_p` unramified. Yuan–Zhang take τ-quotients of the Hodge pieces of H″ (p.575), which are not exact there, and H″ is not a strict `O_v`-module, so the saturated construction of §R18.2.14 does not apply. A relative filtered tensor comparison for such groups would be needed.
- The separated quotient of the formal Drinfeld curve by a discrete cocompact group, its effective finite quotients and an ample line bundle on it (§§R18.5.7, R18.5.11) are constructed here from AdicSpacesPartIII §§F0.7–F0.8, R2.2–R2.6. Basic PEL uniformisation for the auxiliary datum is constructed in §§R18.5.12a–R18.5.12c on the PELModuli M0–M1 carriers and consumed by §R18.5.13.

The local targets retain these hypotheses and construct the quotients, uniformisation and patching inputs specified above.

## Downstream consumers

- **AutomorphicGaloisRepresentations** constructs Galois representations from the quaternionic models, cohomology and uniformisation (R18.2, R18.4, R18.5, including §§R18.5.16a–R18.5.16b and R18.5.19–R18.5.21), with the quaternionic PEL bridge instance of §R18.1.7 and the early rank-two realisation and fixed ramified signs of §§R18.3.29 and R18.3.32.
- **GL2ModularityLifting** and **SerreWeightAndLevelOptimisation** use the interfaces of R18.6: definite modules, Taylor–Wiles levels, localized control, the Ihara lemma and level raising, and the graph and monodromy comparisons. SerreWeightAndLevelOptimisation also uses the early rank-two realisation of §R18.3.29.
- **PotentialModularityAndCompatibleSystems** uses the paired torsion twists with their local points (H6) for Moret–Bailly arguments, the ordered polarization modules and linearized Weil pairings of §§H1.1 and H1.8, the Deligne–Pappas model and ordinary locus of §§H2.2–H2.2b and H2.6, and the definite modules of R18.3.
- **PadicFamilies** and **OrdinaryAutomorphicFormsAndModularityLifting** use the definite integral forms of R18.3. PadicFamilies also uses the Eichler orders and class-set refinement fibres of §§R18.5.16a–R18.5.16b, and, for its Hilbert q-expansions and ordinary towers, the Hilbert moduli, integral models, polarization quotients and levels of H1–H4 with the Hodge splitting and algebraic weights of §§H5.3–H5.4.
- **QuaternionArithmetic** uses the canonical curve and its complex uniformization (R18.1), the central quotient of the definite class set (§R18.3.1) and the definite class-set graph with its integral Brandt matrices (§R18.5.17a), which is built on the Eichler orders, right ideal classes and Brandt matrices of §§R18.5.16a and R18.5.16c.
- **HodgeTateAndCanonicalSubgroups** uses the Deligne–Pappas model of c-polarized HBAVs with its normality, determinant identity and Rapoport locus (§§H2.2–H2.5), the Hilbert Hasse ideal and formal Hasse neighborhoods (§§H2.7–H2.8), and the hybrid, scalar-similitude and arithmetic full levels with their adjugate action and the integral Iwahori levels of H4 (§§H4.1, H4.3, H4.4, H4.6, H4.8). **PerfectoidShimuraVarieties** uses the rational Hilbert datum of §H0.0, the linearized Weil pairings of §§H1.8–H1.9, the polarization quotients of H3, the full levels, effective actions and connected limits of H4, and the modular-curve comparison of H5. **HodgeTateAndCanonicalSubgroups** also uses the ordinary locus of the Deligne–Pappas model (§H2.6) and the geometric irreducibility of its special fibre with the comparison to full level (§H2.10).
- **HeegnerPointEulerSystems** and **GrossZagierAndArithmeticHeights** use the quaternionic curves, their integral models, Hodge line and uniformisation (R18.1–R18.5).
- **CompletedCohomologyAndLocalGlobalCompatibility** uses the definite class sets, coefficient forms, neat-level base change, split Hecke normalization, residual Hecke ideal and definite Jacquet–Langlands realization of R18.3 (§§R18.3.1–R18.3.4, R18.3.6, R18.3.15, R18.3.19–R18.3.22) and the finite-level Shimura-curve cohomology, its residual Eisenstein vanishing and its cohomological automorphic eigenspaces of R18.4 (§§R18.4.2, R18.4.8, R18.4.25).
- The finite-level Saito specialization of §R18.4.34 gives arithmetic applications the quaternionic coefficient realization; its model, projector and geometric comparison come from WeightsInEtaleCohomology R34.3. The shared Carayol/Saito rank-two realization and source-qualified compatibility come from R34.6 through the arithmetic adapter of §R18.3.29.
- Automorphic-bundle, compactification and height applications use the restricted Hodge-line, cusp and metric targets listed under Scope and ownership. The quaternionic transfer theory is supplied by GL2AutomorphicRepresentationsAndTransfer as recorded above.

## Scope and ownership

The Serre tensor specialization in §H1.0 is supplied by AbelianSchemesAndArithmeticModuli §§A1.3a, A4.7a; its invertible-module duality and ordered polarization transport belong here. This roadmap owns the specializations of general Shimura, PEL, abelian-scheme and automorphic theory to Hilbert modular varieties, to one-real-split quaternionic Shimura curves and to totally definite quaternion algebras. It also owns the arithmetic constructions that only these spaces need. For the Hilbert strand these are the integral trace lattices, the Deligne–Pappas local and global models, the Hilbert Hasse ideal, the unit-square kernels and polarization quotients, the hybrid, scalar and arithmetic full levels, and the paired torsion twists with their local points. For the quaternionic strand they are the canonical curve and its CM bridge, the Drinfeld half-plane, its formal model and moduli interpretation, the arithmetic Drinfeld quotient and the Čerednik–Drinfeld theorem, integral model towers, the coefficient cohomology of the curves with its Hecke, duality and degeneracy structure, and the Ihara lemma. For quaternion orders they are Eichler orders, with their local form over every discrete valuation ring and, over every number field, their completed levels and right ideal classes, together with the neighbour ideals and their Brandt matrices at places prime to the level (§§R18.5.16a, R18.5.16c), on which the definite class-set graph of §R18.5.17a is built. They also include, over every commutative local ring A and ideal I, the bottom-row reduction of the right cosets of the lower-left and last-row congruence subgroups `K₀(I)`, `K₁(I)` of `GL₂` and their indices; these groups are those of AutomorphicLFunctionsAndLocalFactors AL.2.2.1, which takes A to be the valuation ring of a nonarchimedean local field and `I=Pⁿ`, and the statements here differ from it only in that generality. They further include the completed levels `R̂×` and `U₁(R)` of an Eichler order (§R18.5.16a) and the fibres of refinement maps between double-coset spaces of an arbitrary group with the resulting class-number formulas (§R18.5.16b). QuaternionArithmetic consumes this roadmap (R18.1, §R18.3.1 and §R18.5.17a) and is not one of its suppliers. For definite algebras they are the central quotient and fixed-central-character adapters to the quaternionic level forms of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b, the integral pairings and isotropy-sensitive reduction, the Taylor–Wiles auxiliary levels and the dyadic twists. AutomorphicLFunctionsAndLocalFactors AL.2.2.1 owns the local levels `K₀(Pⁿ)` and `K₁(Pⁿ)` of `GL₂` over the valuation ring O of a nonarchimedean local field, the normality of `K₁(Pⁿ)` in `K₀(Pⁿ)` and the lower-right isomorphism `K₀(Pⁿ)/K₁(Pⁿ)≅(O/Pⁿ)×`, which GL2AutomorphicRepresentationsAndTransfer §R16.1.3 also proves; GL2AutomorphicRepresentationsAndTransfer owns the algebraic coefficient modules with their determinant normalization (§R17.3.8a), the quaternionic level forms with their evaluation equivalence, level maps and central characters, and the finiteness of the class sets at every open level (§R17.3.8b), the classical quaternionic forms with their stabilizer actions (§R17.3.8c) and their Hecke operators with the right-coset decompositions at the levels `K₀`, `K₁` (§R17.3.8d), on the abstract carrier of AutomorphicFormsOnReductiveGroups §§7.4–7.6; AdelicAlgebraicGroups owns the finiteness of quaternionic class sets and the definite stabilizer theorem; ClassicalArithmeticCompletion owns orders, lattices and their idelic classification.

The following specializations retain the level, coefficient and polarization conditions needed by these varieties:

- the characteristic-zero Hilbert cusps of real quadratic fields at tame `Γ₁(c,𝔫)` level (§H5.2);
- the open Hodge-line splitting with its scalar descent, and the algebraic Hilbert weights (§§H5.3–H5.4);
- the hermitian norm metric on the quaternionic Hodge line (§R18.2.12);
- the structured ordinary Honda–Tate construction used for finite local points (§H6.5);
- the finite-level coefficient, norm-twist and Hecke comparisons for the quaternionic transfer supplied by GL2AutomorphicRepresentationsAndTransfer (§§R18.3.19–R18.3.22 and §R18.4.24);
- the division-place parity characters (§R18.3.17);
- the arithmetic normalization and additional Taylor/Kisin, degree-one and lattice extensions of the Carayol/Saito core supplied by WeightsInEtaleCohomology R34.6, used before Taylor–Wiles arguments (§R18.3.29 and §R18.4.27);
- the local deformation datum and Taylor–Wiles prime datum of the Ihara argument (§§R18.4.19–R18.4.20).

These targets supply the arithmetic applications of §R18.6. General toroidal and minimal compactifications, general automorphic bundles, arithmetic heights, the general Jacquet–Langlands correspondence, Galois representations attached to general Hilbert modular forms, Moret–Bailly and modularity lifting are not constructed here; they consume the outputs listed in §R18.6.

Tau Ceti roadmaps supply the general objects, and nothing they contain is repeated here:

| Tau Ceti roadmap | Material used here |
| --- | --- |
| AbelianSchemesAndArithmeticModuli §§A1.3a, A4.7a | The general Serre tensor, its maps, sums, independence of projective splittings and arbitrary base change; Lie and prime-to-characteristic Tate comparisons. Section H1.0 retains invertible-module duality and finite-flat torsion comparisons; §H2.5a constructs ordered polarization transport. The finite-flat comparisons apply outside A4.7a's invertibility or locally nilpotent characteristic hypotheses. The tensor of two varying p-divisible factors in R18.2 is outside this finite-projective-module construction. |
| AdelicAlgebraicGroups (§§3.4, 4.2–4.6, 5.3) | Reduction theory, class-number finiteness, compactness of anisotropic quotients, neat levels, strong approximation and level maps; reduced-norm images of quaternion algebras, finite quaternionic class sets and the definite stabilizer theorem. |
| AutomorphicFormsOnReductiveGroups (§§0.6, 5.8a–5.8b, 7.3a, 7.4, 7.6) | Finite Hecke operators on invariants through `HeckeCoset`, the shared universal anemic algebra `𝕋^S`, and its arithmetic eigensystems and eigen-ideals; the abstract level-form carrier with its evaluation equivalence and its central-character submodule. |
| NeronModelsAndSemistableAbelianVarieties (Layer 4) | Weighted graph cycles, Gram maps and component cokernels, with the shared `HeckeFamily` and `SemistableTorsionDatum` / `TwoPlaceSemistableTorsionDatum` interfaces. |
| GL2AutomorphicRepresentationsAndTransfer (§§R17.1.5, R17.3.8a–R17.3.8d) | Quaternion ramification sets, their realization and comparison, including the exchange of a finite and a real invariant; algebraic coefficient modules with their determinant normalization; finite class sets `D×\D_f×/U` at every open level, and quaternionic level forms with evaluation, representative changes, level maps, central characters and norms; classical forms with their stabilizer actions; Hecke operators with their right-coset decompositions, the opposite-ring law and the inversion formula. |
| AutomorphicLFunctionsAndLocalFactors, AL.2.2.1 | The local levels `K₀(Pⁿ)` and `K₁(Pⁿ)` of `GL₂` over the valuation ring of a nonarchimedean local field, the normality of `K₁(Pⁿ)` in `K₀(Pⁿ)` and the lower-right isomorphism `K₀(Pⁿ)/K₁(Pⁿ)≅(O/Pⁿ)×` at positive depth. Section R18.5.16a adds the bottom-row reduction of their right cosets and their indices over every commutative local ring. |
| ReductiveGroupsPartII (RG2.0–RG2.3) | Restriction of scalars and central quotients of quaternionic groups, their real and local points, integral quaternion-order levels and the Bruhat–Tits tree of `GL₂`. |
| SmoothRepresentationsOfLocalGroups (SR.0–SR.3) | Smooth and admissible representations, smooth characters, normalized parabolic induction, Iwahori invariants, Steinberg and square-integrable representations. |
| IntegralHeckeAndGaloisDeterminants (§§1.2, 1.3, 3a.1, 4.1) | Determinant reconstruction, the GLₙ Hecke polynomial, the Frobenius normalization conversion and compact determinant gluing. |
| QuadraticFormInvariants, Layer 2 | Quaternion algebras, their splitting, reduced norm and trace. |
| ClassicalArithmeticCompletion, Layer 7 (§§7.4, 7.20, 7.21, 7.54–7.55, 7.72, 7.78) | Orders, left orders and maximal orders; locally free lattices and their completions; idelic gluing of lattices over an arithmetic order and the double-coset classification of its rank-one lattices, specialized to Eichler orders in §§R18.5.16a and R18.5.16c. |
| AlgebraicVectorBundles, L0 | Finite locally free sheaves, tensor products, duals, exterior powers and determinants, specialized here to Hodge and determinant lines. |
| StableReduction, Layers 0, 1, 4, 5, 6 | Relative curves over DVRs, nodes and dual multigraphs, blow-ups and divisors on arithmetic surfaces, regular and minimal models, numerical types. |
| SchemeAndStackFoundations §§1.19–1.23 | Algebraic and Deligne–Mumford stacks, quotient stacks, quasi-coherent modules on stacks and coarse moduli spaces, used for the arithmetic Hilbert quotient and for descent cocycles. |
| JacobianChallenge, Layer A | Line bundles, divisor classes, Picard groups and degree, used for the rational quaternionic Hodge line. |
| ModularCurves | The elliptic moduli problems and their paired torsion twists, specialized in H5 and H6. |
| ClassFieldTheory, Layers 12, 13; Chebotarev, Layer 10 | Ray-class characters and reciprocity (Layer 12); the Hilbert and narrow Hilbert class fields with their splitting and unramifiedness properties, and the cyclic Hasse norm theorem (Layer 13), present at the pinned Tau Ceti under the names of the ClassFieldTheory contract; infinitude of Frobenius classes (Chebotarev). Used in the central twist of §R18.1.1a, the norm-factor forms of §R18.3.7, residual Eisenstein vanishing (§R18.4.8), the auxiliary-prime and ordered-class conditions of §H6.5, the Hasse principle of §R18.5.12b, and the auxiliary primes and early Galois arguments of §§R18.4.18 and R18.4.27. |
| DeformationAndDerivedPatchingAlgebra, §3.3 | Generic module miracle flatness over a regular local base; §R18.4.30 proves the MCM support-dimension specialization for the patched local-type rings. |
| AlgebraicTopology, Layer 6 | Direct and cellular cochains and cohomology with local coefficients, the cellular-to-singular comparison, and the identification of cochains with coefficients in the dual system with Hom of twisted chains, which is the pinned Tau Ceti twisted cochain complex; this roadmap adds only the arithmetic finite-free dual adapter. |

Cross-roadmap references name the supplier and its section or target. The exact contracts are stated below. PELModuli M5.4 owns the rational star datum and trace embedding; ShimuraData §§5.3–5.4 owns the full datum, domain inclusion and the isomorphisms on derived groups and adjoint data. Section H0.0 transports their conventions; the c-dependent integral refinements belong here.

## Exact supplier contracts

### From Mathlib

At the pinned Mathlib, trace duality and the different come from `Algebra.trace`, `Submodule.mem_traceDual`, `FractionalIdeal.dual`, `FractionalIdeal.dual_eq_mul_inv` and `FractionalIdeal.dual_dual`. Group quotients and coefficient modules use `DoubleCoset.Quotient` and `DoubleCoset.eq`, `QuotientGroup.mk`, `Representation` and `Representation.invariants`, `MonoidAlgebra`, `Module.Finite` (finite generation, not finite cardinality) and `Module.Free`. The full-level action uses `Matrix.adjugate_mul_distrib` and `Matrix.det_adjugate`. The residual Hecke evaluation uses `MvPolynomial.eval₂Hom`, `RingHom.ker` and `RingHom.ker_isMaximal_of_surjective`, the last only under coefficient surjectivity. Schemes and their properties use `AlgebraicGeometry.Scheme` and `AlgebraicGeometry.Flat`, and DVR coefficients use `IsDiscreteValuationRing` and `Module.free_of_finite_type_torsion_free'`. The basic PEL descent cocycle uses `groupCohomology.H1ofAutOnUnitsUnique` and `groupCohomology.exists_div_of_norm_eq_one` (Hilbert 90). The paired height lattice is an `AddSubgroup` and the chart condition a predicate on a `MulAction`. Free-orbit function modules use `Representation.coind` and `Rep.resCoindAdjunction` from `Mathlib/RepresentationTheory/Coinduced.lean`; their specialization at the trivial subgroup gives coinduction from the coefficient module. The local levels of §R18.5.16a use `Matrix.GeneralLinearGroup.map`, `Ideal.Quotient.mk`, `QuotientGroup.rightRel`, `IsCoprime`, `Subgroup.index`, `IsLocalRing.maximalIdeal` and `IsLocalRing.ResidueField`; the refinement fibres of §R18.5.16b use `DoubleCoset.mk`, `MulAction.orbitRel.Quotient`, `MulAut.conj`, `Subgroup.subgroupOf`, `Subgroup.normalCore` and `Subgroup.relIndex`. For §H2.10, `AlgebraicGeometry.GeometricallyIrreducible` (module `Mathlib.AlgebraicGeometry.Geometrically.Irreducible`) and `AlgebraicGeometry.GeometricallyConnected` (module `Mathlib.AlgebraicGeometry.Geometrically.Connected`) say that every base change of a morphism of schemes to a field is irreducible, respectively connected; the first module also passes geometric irreducibility to an open subscheme that still surjects onto the base.

### From Tau Ceti

At the pinned Tau Ceti, `NumberField.IsTotallyPositive`, `NumberField.totallyPositiveIntegerUnits` and `NumberField.sq_mem_totallyPositiveIntegerUnits` supply positivity and the containment of unit squares. `NumberField.unitsMulEquivTorsionProdMultiplicative`, `NumberField.units_sq_index_eq` and `NumberField.card_elementaryTwoQuotient_units` supply the structure of the unit group and the order of its square classes. The narrow class group comes with `NumberField.NarrowClassGroup.instFinite` and `NumberField.NarrowClassGroup.exists_mk0_eq_and_isCoprime_absNorm`. The ray, Hilbert and narrow Hilbert class fields with their Artin isomorphisms and maximality properties, the splitting criterion for an admissible modulus and the cyclic Hasse norm theorem are pinned Tau Ceti declarations; they are listed by name in the ClassFieldTheory contract below. `QuaternionAlgebra.normForm_coe` gives the norm z² of a central element. `TauCeti.SU2.symPower`, `TauCeti.SU2.finrank_symPower`, `TauCeti.SU2.isIrreducible_symPower` and `TauCeti.SU2.existsUnique_nonempty_equiv_symPower` give the representations of SU(2) used at the definite real places. `TauCeti.LocalCoefficientSystem`, with `pullback`, `monodromyRepresentation` and `constantFunctor`, is the fundamental-groupoid carrier of Betti coefficients. The library module `TauCeti.AlgebraicTopology.Cohomology.Twisted.Basic` supplies `TauCeti.LocalCoefficientSystem.twistedCochainComplex`, `twistedCohomology` and `twistedCochainComplexCoefficientMap`; it is contravariant in coefficients, so the finite-free arithmetic coefficient W enters through its dual (§R18.4.12). None of these is redefined here. The module `TauCeti.RingTheory.DedekindDomain.Different.DualFamily` also supplies `TauCeti.exists_trace_mul_algebraMap_eq` and `TauCeti.exists_sum_trace_mul_smul_eq` for finite projective integral closures. H0 keeps only the alternating two-summand polarization lattice and its ideal-dependent stabilizer. `TauCeti.NumberTheory.HeckeRing.GL2.Degree` supplies `HeckeRing.GL2.degree_diagCoset_prime_pow` and `HeckeRing.GL2.deg_heckeT` for the rational integral `GL₂` Hecke ring; the targets here concern its local quaternionic and totally real coefficient actions, not that generic degree theory. The module `TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Borel` supplies the upper-triangular subgroup `TauCeti.GL2Borel` of `GL₂` over every commutative ring, with `TauCeti.GL2Borel.mem_iff` and its diagonal projection `TauCeti.GL2Borel.diag`; the levels `K₀(I)` and `K₁(I)` of §R18.5.16a are their pullbacks from `GL₂(A/I)`. The module `TauCeti.GroupTheory.DoubleCoset.Map` supplies the refinement maps `DoubleCoset.quotientMapOfLERight` with `DoubleCoset.quotientMapOfLERight_surjective` and `DoubleCoset.quotientMapOfLERight_trans`, and `TauCeti.GroupTheory.DoubleCoset.Fiber` supplies, for an arbitrary group action, the orbit-fibre equivalence `TauCeti.stabilizerOrbitRelQuotientEquivOrbitRelMapFiber` with `TauCeti.card_fiber_orbitRel_map_of_stabilizer_le_normalCore`; §R18.5.16b is their double-coset form. For §H1.11, `TauCeti.AlgebraicGeometry.AbelianVariety` (module `TauCeti.AlgebraicGeometry.AbelianVariety.Basic`) is the abelian variety over a field, and `TauCeti.AlgebraicGeometry.projectiveLine.eq_one_of_comp_eq_one` (module `TauCeti.AlgebraicGeometry.AbelianVariety.RationalCurves`) says that a morphism from the projective line to an abelian variety sending a rational point to the identity is trivial; the module `TauCeti.AlgebraicGeometry.AffineGroupScheme.Torus` supplies tori over a field as affine group schemes of finite type, `TauCeti.torusAffineGroupSchemeProperty`, with the anti-equivalence `TauCeti.torusCommHopfAlgCatOpEquivTorusAffineGroupSchemeCat` from their coordinate Hopf algebras; `TauCeti.CommHopfAlgCat.geometricCharacterGroup` (module `TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.CharacterLattice.Basic`) and `TauCeti.TorusCommHopfAlgCat.characterLatticeFunctor` (module `TauCeti.Algebra.AlgebraicGroup.Torus.CharacterLattice.Functoriality`) supply the character lattice of such a coordinate Hopf algebra with its continuous Galois action; `TauCeti.AlgebraicGeometry.Neron.NeronModel.extendHom`, `extendHom_id` and `extendHom_comp` (module `TauCeti.AlgebraicGeometry.Neron.Model`) and `TauCeti.AlgebraicGeometry.Neron.NeronModel.isMonHom_extendHom_iff` (module `TauCeti.AlgebraicGeometry.Neron.GroupLaw`) extend homomorphisms to Néron models, functorially and as group homomorphisms; `TauCeti.NumberField.Units.torsionOrder_eq_two_of_isReal` (module `TauCeti.NumberTheory.NumberField.Units.Basic`) gives torsion order 2 for a number field with a real place, so its torsion units are ±1. For §R18.2.19, `AlgebraicGeometry.Scheme.qPowerFrobenius` (module `TauCeti.AlgebraicGeometry.Frobenius.Iterate`) is the absolute q-power Frobenius of a scheme over a finite field with q elements, applied there to the finite levels of the divisible group at a point, and `TauCeti.ClassFieldTheory.geometricArtinMap` (module `TauCeti.NumberTheory.ClassFieldTheory.Local.GeometricArtinMap`) is the local reciprocity map normalized so that a uniformizer goes to a geometric Frobenius class, with the same image as the arithmetic map by `TauCeti.ClassFieldTheory.range_geometricArtinMap` (same module), injective in characteristic zero by `TauCeti.ClassFieldTheory.injective_geometricArtinMap` (module `TauCeti.NumberTheory.ClassFieldTheory.LocalExistence.ArtinMap`); `TauCeti.ClassFieldTheory.WeilGroup` (module `TauCeti.NumberTheory.ClassFieldTheory.WeilGroup.Basic`) is the local Weil group, and `TauCeti.ClassFieldTheory.mem_range_artinMap_iff` (module `TauCeti.NumberTheory.ClassFieldTheory.WeilGroup.ArtinMap`) says that the values of the arithmetic Artin map are exactly the classes of Weil elements in the abelianized absolute Galois group. For §H2.10, `TauCeti.AlgebraicGeometry.GeometricallyIrreducible.geometricallyConnected` (module `TauCeti.AlgebraicGeometry.Geometrically.Irreducible`) derives geometric connectedness from geometric irreducibility, and `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed` (same module) identifies, over a separably closed field, the irreducible components of a scheme with those of its base change to any algebra with irreducible spectrum, in particular to any field extension.

### From Tau Ceti roadmaps

The general objects of the table under Scope and ownership are imported with the following contracts:

- **AdelicAlgebraicGroups.** Compactness modulo the centre and finiteness of definite class sets, with rational and adelic central quotients kept apart (§§3, 3.4). Neat levels and their torsion-freeness (§4.3). Strong approximation for quaternion norm-one groups with a noncompact split finite factor, and level-map degrees and effective stabilisers (§4.2). Strong approximation is never used for a torus. The definite example over `ℚ` (§5) is a check, not the general input. Reduced-norm images of a quaternion algebra over a number field, locally and globally (§4.6, *quaternion-norm-images*). For a quaternion algebra D over any number field, the class sets `D×\D_f×/U` at compact open levels are finite, with representatives, factorizations `g=γx_iu` and surjective refinement maps; for totally definite D and a compact subgroup U, the stabilizer `D×∩xUx⁻¹` is finite modulo its rational central subgroup `F×∩xUx⁻¹`, and finite over `ℚ` (§5.3, *quaternion-class-sets* and *definite-quaternion-stabilizers*).
- **ClassicalArithmeticCompletion** (Layer 7). Orders, left orders and maximal orders in finite-dimensional algebras over noetherian domains (§§7.4, 7.20, 7.21), present at the pins as `TauCeti.IntegralOrder.IsOrder`, `TauCeti.IntegralOrder.IsMaximalOrder` and `Submodule.leftOrder`, the left order `{x∈E : xM⊆M}` of a submodule M of an algebra E (module `TauCeti.RingTheory.IntegralOrder.LeftOrder`), which is an order when M is a lattice over a noetherian domain (`Submodule.leftOrder_isOrder`) and is Λ itself for a subalgebra Λ (`Subalgebra.leftOrder_toSubmodule`). Locally free lattices over an order, and the determination of a lattice by its completions (§§7.54–7.55). For an order Λ in a semisimple algebra B over a number field, an idele α gives the right Λ-lattice `I(α)=B∩∏_vα_vΛ_v` with completions `α_vΛ_v`, and `I(α)=I(β)` exactly when `αU(Λ)=βU(Λ)` (§7.72, `OrderIdeles.completion` and `OrderIdeles.unit_change`); α↦I(α) identifies `B×\J(B)/U(Λ)` with the isomorphism classes of locally free rank-one right Λ-lattices (§7.78). Sections R18.5.16a and R18.5.16c specialize these to Eichler orders in quaternion algebras; §R18.5.17a uses the adjacent Eichler order of §R18.5.16a at a split prime, with the other local orders fixed. The `RamifiedExactlyAt` predicate, its rational definite/indefinite specializations, realization and uniqueness belong to [GL2AutomorphicRepresentationsAndTransfer §R17.1.5](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1715-swapped-quaternion-invariants-in-arithmetic-applications); the order targets do not duplicate them.
- **ReductiveGroupsPartII.** Restriction of scalars, central quotients and fibre products of quaternionic groups, including `Res B×`, its norm-one derived group and the quotient `(B×E×)/{(a⁻¹,a)}` with its norm and conjugation maps (RG2.0a). Real and local points with their topology (RG2.0). The lattice and norm-class realization of the Bruhat–Tits tree of `GL₂`, with adjacency, valence q+1 and the `PGL₂` action (RG2.2). Integral quaternion-order levels `(1+NÔ_B)×` and their nesting (RG2.3).
- **SmoothRepresentationsOfLocalGroups.** Smooth and admissible representations and smooth characters (SR.0); normalized parabolic induction and Iwahori invariants (SR.2); Steinberg and square-integrable representations (SR.3). The additional local constructions in §§R18.3.19 and R18.4.22 are: character distributions with elliptic orthogonality for the degree-two quaternionic correspondence; an E-model for the order-l principal series of `GL₂(k_q)` with its Schur-index descent and the two residual factors 1 and St when `q≡1 mod l`; and the stable lattice with trivial socle of EGS Lemma 4.1.1 together with the local type computations of MS Proposition 3.10.
- **IntegralHeckeAndGaloisDeterminants.** Reconstruction of a representation from an algebraically closed or continuous determinant (Layer 1), the GLₙ Hecke polynomial `X²−T_vX+q_vS_v` with the arithmetic-to-geometric Frobenius conversion (§3a.1), and compact determinant gluing (Layer 4).
- **QuadraticFormInvariants** (Layer 2): quaternion algebras, conjugation, reduced norm and trace, real matrix splitting and CM scalar extension.
- **StableReduction** (Layers 0, 1, 4, 5, 6). Relative curves and DVR extensions, distinguishing ramified from unramified base change. Nodes, normalization and dual multigraphs with thickness, branches, loops and repeated edges. Codimension-two extension and Cartier divisors on regular surfaces. Regular proper models and the uniqueness of the minimal regular model in positive genus. Numerical types. Finite group quotients of models are not part of Layer 5 and are constructed here.
- **ClassFieldTheory** (Layers 12, 13). The following objects and statements of these layers are present at the pinned Tau Ceti without `sorry`. For a modulus 𝔪 of a number field K, `TauCeti.ClassFieldTheory.rayClassField` is the class field of the ray subgroup of 𝔪, and `TauCeti.ClassFieldTheory.rayClassArtinEquiv` identifies the ray class group of 𝔪 with its Galois group (module `TauCeti.NumberTheory.ClassFieldTheory.ClassFields.RayClassField`). For a finite abelian extension L/K and a modulus admissible for it, `TauCeti.ClassFieldTheory.rayClassArtinMap` is the ray-class Artin map, and `TauCeti.ClassFieldTheory.ncard_primesOver_eq_finrank_iff_rayClassArtinMap_idealClass_eq_one` says that a prime ideal prime to the modulus splits completely in L exactly when its ray-class Artin symbol is trivial (module `TauCeti.NumberTheory.ClassFieldTheory.Global.AdmissibleModulus.Reciprocity`). The Hilbert and narrow Hilbert class fields `TauCeti.ClassFieldTheory.hilbertClassField` and `TauCeti.ClassFieldTheory.narrowHilbertClassField` are the ray class fields of the trivial modulus and of the modulus of all real places. Their Artin isomorphisms `TauCeti.ClassFieldTheory.hilbertClassArtinEquiv` and `TauCeti.ClassFieldTheory.narrowHilbertClassArtinEquiv` start from the class group and the narrow class group; `TauCeti.ClassFieldTheory.hilbertClassArtinEquiv_mk` evaluates the first on the class of an ideal. A finite abelian extension of K lies in the Hilbert class field exactly when it is unramified at every finite prime and every infinite place (`TauCeti.ClassFieldTheory.fieldRange_le_hilbertClassField_iff`), and in the narrow Hilbert class field exactly when it is unramified at every finite prime (`TauCeti.ClassFieldTheory.fieldRange_le_narrowHilbertClassField_iff`). The cyclic Hasse norm theorem is `TauCeti.ClassFieldTheory.cyclicHasseNorm`, with its placewise form `TauCeti.ClassFieldTheory.isGlobalNorm_iff_isLocalNormEverywhere` (module `TauCeti.NumberTheory.ClassFieldTheory.Global.HasseNorm.Basic`). The pin does not state the splitting criterion in the Hilbert class field that (C3) of §H6.5 uses, that a prime of K splits completely in the Hilbert class field exactly when it is principal; it is the case of the trivial modulus of the pinned criterion, through `TauCeti.ClassFieldTheory.rayClassArtinEquiv_apply` and `TauCeti.ClassFieldTheory.hilbertClassArtinEquiv_mk`, and ClassFieldTheory Layer 13 states it. The Artin map of ClassFieldTheory is arithmetic and is inverted wherever a geometric normalization is declared.
- **AlgebraicVectorBundles** (L0), **JacobianChallenge** (Layer A), **ModularCurves**, **Chebotarev** (Layer 10) and **AlgebraicTopology** (Layer 6), as in the table.
- **SchemeAndStackFoundations** (§§1.19–1.23). Algebraic and Deligne–Mumford stacks, quotient stacks, quasi-coherent modules on stacks with their descent, and coarse moduli spaces, used for the arithmetic Hilbert quotient (§H3.6) and for the descent cocycles of the integral Kodaira–Spencer comparison (§R18.2.14).

### From neighbouring roadmap layers

The contracts below distinguish general supplied theory from the specializations and additional constructions owned here.

**[AdicSpacesPartIII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdicSpacesPartIII/README.md).** Admissible formal schemes, admissible blow-ups, the generic-fibre functor and its inversion of admissible blow-ups, Hasse and section domains and their formal models (R2), and Grothendieck algebraization for a line bundle with ample reduction (F0). Sections R18.5.7 and R18.5.11 construct the separated quotient of the locally finite-type semistable formal Drinfeld curve by a discrete cocompact effective arithmetic group. This construction includes the gluing of the standard charts under the very free condition, the quotient by a finite group of a Schottky quotient, and a line bundle with ample reduction on it. Layers used: `F0.8`, `R2`, `R2.5`, `R2.2`, `R2.3`, `R2.10`.

**[AlgebraicModuliForArithmeticGeometry](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md).** Relative Grassmannians with closed invariant-subbundle conditions (§1.3). Proper polarized descent and coherent/line-bundle descent (§3.5). Effective finite étale descent for the open quasi-projective torsion twists is constructed here in finite étale descent with an ample line (§H2.2a), including noncommutative finite groups and an explicit ample-line cocycle. Finite effective quotients in algebraic spaces, free finite actions as finite étale torsors, and their base change (§§5.1–5.4). Layers used: `§1.3`, `§3.5`, `§§5.1–5.4`.

**[AbelianSchemesAndArithmeticModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md).** Relative abelian schemes with real multiplication, base change and rigidity (A1). Section A1.3a supplies `relativeSerreTensor`, `relativeSerreTensor-functoriality` and `relativeSerreTensor-base-change` for a unital action of any associative ring R and a finite projective right R-module over any scheme. Section H1.0 uses R = O_F; the CM tensor in H6.5 uses the same general supplier. Section A4.7a supplies `relativeSerreTensor-lie-tate`: Lie comparison over any base, lisse Tate comparison for a prime invertible on the base, and contravariant de Rham and crystalline comparisons in their stated domains. Duals with biduality, symmetric O-linear homomorphisms, positive polarizations and the Rosati involution (A2). Cartier-dual finite-flat torsion with its perfect Weil pairing, and quotients by finite locally free O-stable subgroups with polarization descent (A3). The Hodge sequence with O-action and its Lie characteristic polynomial, the polarized O-linear Grothendieck–Messing comparison with the local model, and Serre–Tate deformations (A4). Algebraization of polarized complex tori with the period lattice (A5). Weil restriction along finite separable extensions for quasi-projective schemes and abelian schemes (A6). Layers used: `A1`, `A1.3a`, `A2`, `A3.9`, `A3`, `A4`, `A4.7a`, `A5`, `A6.32`, `A6.30`, `A6.31`. Section H1.11 also uses the abelian-scheme carrier of A0.1.

**[ArithmeticGaloisRepresentations](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md).** Continuous representations and their stable lattices, lattice independence by determinants, reduction and scalar extension (§§1.1–1.12); Frobenius semisimplification and the unnormalised special objects with arithmetic degree convention (§2.4). Layers used: `§1.6`, `§1.9`, `§1.2`, `§2.4`.

**[ArithmeticGaloisDuality](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticGaloisDuality/README.md).** Local duality with coefficient fields (D7) and global finiteness (R02.4). Layers used: `D7.4`, `R02.4.4`.

**[NeronModelsAndSemistableAbelianVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md).** The polarized rigid uniformization of a semistable abelian variety, with its lattice and valuation pairing (§3.14); §H6.5 uses it with Rapoport's Tate HBAV, whose real multiplication and polarization module are computed there. The character lattice of a semistable Jacobian with its graph-homology description, the thickness-weighted monodromy pairing and the component group (Layer 4). The shared weighted-graph and Hecke-family interfaces of [§4.2](../NeronModelsAndSemistableAbelianVarieties/README.md#42-characters-are-integral-graph-cycles) own the geometry-free weighted bipartite graph, its Gram map and component cokernel, and `HeckeFamily` with incidence and adjoint compatibility. The torsion interface of [§4.14](../NeronModelsAndSemistableAbelianVarieties/README.md#414-semistable-torsion-with-commuting-coefficient-actions) owns `SemistableTorsionDatum` over a commutative Hecke ring with distinguished bad-place operators. The latter separates the torsion, Galois, toric and specialization data from their exactness, Frobenius and Hecke laws; its `TwoPlaceSemistableTorsionDatum` uses one torsion module with both local structures. Sections R18.5.17a–R18.5.18 supply the quaternionic realizations on these interfaces. Section R18.5.14 constructs resolution of thickness for the nonregular `xy=π^m` charts of arithmetic quotients, so that weighted pairings can be compared (§R18.5.14). Layers used: `§3.14`, `Layer 4`, `§4.2`, `§§4.3–4.4`. Section H1.11 also uses the extension of homomorphisms to Néron models (§1.5), the toric character lattice of the identity fibre (§2.4) and the semistable reduction predicate with its rank count (§3.1).

**[SelmerIwasawaCohomology](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SelmerIwasawaCohomology/README.md).** Selmer structures and adjoint dual Selmer groups (§§2A.1–2A.5). The MS Lemma 4.10 detecting-element, prime-selection and dimension calculations over arbitrary totally real F are targets of §R18.4.20 here, with no unramifiedness assumption on l in F. Layers used: `§§2A.1–2A.5`.

**AbelianSchemesAndArithmeticModuli §A4.CR.7.2 and CrystallineCohomology §CR.7.3.** The former supplies the crystalline Dieudonné crystal of a Barsotti–Tate group, local freeness, Hodge filtration, variance/Tate-twist comparison and Grothendieck–Messing deformation theory on the stated PD-nilpotent thickenings, at every prime. The latter supplies relative crystalline direct images and the Gauss–Manin connection. No strict `O_v`-relative filtration is imported. At a ramified v the strict `O_v`-relative filtration is built here from the absolute crystal as the saturated quotient (§R18.2.14), because the raw τ-quotient is not exact. Sections used: A4.CR.7.2 and CR.7.3.

**[EtaleCohomologyFoundations, §§F.0–F.4](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EtaleCohomologyFoundations/README.md); [ClassicalAdicEtaleCohomology, §§1.1–1.5, 9.2–9.7, 11.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ClassicalAdicEtaleCohomology/README.md); [ComplexComparisonPartII, §§C6.3–C6.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexComparisonPartII/README.md).** Use scheme finite and derived integral étale coefficients, finite-cover descent, trace and Poincaré duality; algebraic-to-adic comparison and integral proper pairings on curves; and the finite constructible, supported and integral étale/Betti comparisons. Each trace keeps its degree and orientation, and each inverse system keeps its derived-limit hypotheses.

**[LocalGaloisDeformationRings, §§1.1, 1.15–1.16, 3.1–3.9](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/LocalGaloisDeformationRings/README.md); [GlobalGaloisDeformations, §§3.3–3.7](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GlobalGaloisDeformations/README.md).** Use continuous framed representability and minimal local/global presentations, the Hodge-type quotients with their point criterion and dimensions, and generic global presentations. The MS Taylor–Wiles selection in §R18.4.20 is constructed here under its own image hypotheses; the unramified-field selection of GlobalGaloisDeformations §§5.7–5.8 is not used. Weak patching over noetherian coefficient rings without a domain assumption is constructed in §R18.4.29, with MS Definition 4.1 and Propositions 4.2–4.6. DeformationAndDerivedPatchingAlgebra §3.3 supplies generic module miracle flatness. Section R18.4.30 specializes it by proving the support-dimension equality for MCM patched modules and owns the two nodal transfer lemmas of MS Lemmas 5.2–5.3.

**[FiniteFlatGroupsAndIntegralPadicHodgeTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md).** Finite locally free subgroup schemes with Cartier duality, rank and O-action, finite torsion levels, Tate modules, Cartier duals, formal Lie groups and height (R07.1). The strict `O_K`-action, special `O_D`-action, relative heights and framed quasi-isogeny moduli are constructed in §§R18.5.4–R18.5.5. The integral Dieudonné and Cartier theory on nilpotent bases, the Hasse invariant `Ha=det(V*)` in `(det ω)^{p−1}` with its ordinary criterion at every p including 2 (R07.2.21), and Serre–Tate compatibility for the paired polarized auxiliary factor (R07.2). The crystalline Barsotti–Tate classification over `O_L` for finite `L/ℚ_p` at every prime including 2 (R07.4). Pointwise use over finite extensions of the completed maximal unramified field requires the verified finite-local descent hypothesis of §R18.2.16. Grothendieck–Messing with endomorphism and polarization structure is supplied by AbelianSchemesAndArithmeticModuli §§A4.7, A4.CR.7.2; finite-flat base change and twisting use R07.6.8. The residual local realization in Allen Lemma 7.1.8 is constructed in §H6.8, with its stated finite-extension hypotheses. Absolute p-height is the relative height times `[K:ℚ_p]`. Layers used: `R07.1`, `R07.2`, `R07.4`, `R07.4.20–R07.4.24`, `R07.6.8`.

**[LefschetzPencilsAndVanishingCycles](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/README.md).** The specialization sequence, the normalization cohomology and the étale resolution of normalizations for semistable curves (LPV.7a). Layers used: `§7a.1`, `§7a.2`.

**[ArithmeticLocallySymmetricSpaces](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md).** Arithmetic local systems and their Betti and sheaf realizations (ALS.1); Hecke correspondences on complexes with their composition and operator formula (ALS.3); Eisenstein maximal ideals (ALS.4); the de Rham comparison, the characteristic-zero cohomological decomposition and finite-level derived duality with Hecke adjoints and Verdier–Poincaré duality (ALS.5a–ALS.5b); Hochschild–Serre for finite covers (ALS.6). Use ALS.F.3’s `LocallySymmetric.SheafDerived.isoSingular` with arbitrary stalks, semi-local contractibility, and closed semi-locally contractible boundary for relative pairs; compact-support identification uses a compact Hausdorff ambient space. Finite-cover traces are the stalk sums through its proper finite-fibre pushforward on locally compact Hausdorff spaces. Section R18.4.12 transports these supplied comparisons to the arithmetic coefficient convention, over O, its fraction field and ℂ as well as finite rings. The automorphic comparison ALS.5b.4 also assumes `LocallySymmetric.FrankeInput`. Its compact quaternionic instance is supplied by AutomorphicSpectralTheory §5.14 (`franke_input`) and specialized here as compact quaternionic automorphic comparison input (§R18.4.25a). The connected-compact cover and remaining positive real centre are handled by quaternionic central torus comparison (§R18.4.24b), with Hecke, level and component compatibility, before identifying curve cohomology. Layers used: `ALS.1`, `ALS.1.1`, `ALS.1.2`, `ALS.1.4`, `ALS.3`, `ALS.3.8`, `ALS.3.5–ALS.3.7`, `ALS.4.10`, `ALS.5a–ALS.5b`, `ALS.5b.1`, `ALS.5a`, `ALS.5a.3`, `ALS.5a.4`, `ALS.5a.2`, `ALS.6.2`.

**[GL2AutomorphicRepresentationsAndTransfer, §§R16.2.13, R16.4.5, R16.6.3, R17.1.1–R17.1.4, R17.3.1–R17.3.9](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md).** Use the real `GL₂` discrete series, cohomological weight convention, finite coefficient-field models, local quaternionic transfer, global multiplicity-one transfer and its definite finite-level realization. The coefficient lattice of §R18.3.2 specializes Mathlib symmetric powers and Tau Ceti `TauCeti.symPowerRep`. [ArithmeticLocallySymmetricSpaces, ALS.F.6–ALS.F.7](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md) supplies automorphic function spaces and relative Lie cohomology; [AutomorphicSpectralTheory, §§4.5–4.7](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AutomorphicSpectralTheory/README.md) supplies the discrete spectrum and finite multiplicity. The transfer applications retain the coefficient dual, norm twist and actual common coefficient realizations.

**AutomorphicLFunctionsAndLocalFactors, AL.2.2.1.** For a nonarchimedean local field with valuation ring O and maximal ideal P, the subgroups `K₀(Pⁿ)={g∈GL₂(O) : g₂₁∈Pⁿ}` and `K₁(Pⁿ)={g∈K₀(Pⁿ) : g₂₂−1∈Pⁿ}`, both equal to `GL₂(O)` at n=0; at positive depth the normality of `K₁(Pⁿ)` in `K₀(Pⁿ)` and the isomorphism `K₀(Pⁿ)/K₁(Pⁿ)≅(O/Pⁿ)×` induced by the lower-right entry, which GL2AutomorphicRepresentationsAndTransfer §R16.1.3 also proves before building its adelic product levels from these groups. They are used at `O=O_v` and `P=𝔭_v` as the levels `K₀(𝔭_v^e)` and `K₁(𝔭_v^e)` of §R18.5.16a, in the completed level `U₁(R)` and in the Hecke operators of GL2AutomorphicRepresentationsAndTransfer §R17.3.8d. Section R18.5.16a, item 4, states the bottom-row reduction of their right cosets and their indices over every commutative local ring, which AL.2.2.1 does not state.

**[GL2AutomorphicRepresentationsAndTransfer, §§R17.3.8a–R17.3.8d](../GL2AutomorphicRepresentationsAndTransfer/README.md#r1738a-algebraic-coefficient-modules-and-determinant-normalization); [AutomorphicFormsOnReductiveGroups, §§7.4, 7.6](../AutomorphicFormsOnReductiveGroups/README.md#74-algebraic-modular-forms-with-their-actual-coefficient-action).** For a quaternion algebra D over any number field, split or not and definite or not, the following are taken from these sections and not restated. Section R17.3.8a: the polynomial coefficient modules `L_{n,s}` over every commutative ring with their right `∏GL₂` action, basis and base change, the comparison with the twisted symmetric powers `TauCeti.symPowerRep`, the normalized determinant with the scalar `ν_alg(ϖ_v)^e` that separates it from the algebraic one on a coset of determinant valuation e, and the monoids `Σ₀(ϖ_v^t)` and `Σ₁(ϖ_v^t)` with the nebentypus twist. Section R17.3.8b: the module `M_D(U,A)` of level forms, the specialization of AutomorphicFormsOnReductiveGroups §7.4's carrier at `G₀=D_f×`, `Γ=D×` and a level U inside a monoid Δ that acts on an arbitrary R-module A on the right through `Δ^op→End_R(A)`; the finiteness of `Cl(U)=D×\D_f×/U` for every open U, compact or not; evaluation at class representatives with stabilizers `Γ_x=U∩x⁻¹D×x`, representative changes, restriction, trace and colimits; the central ψ-submodule of AutomorphicFormsOnReductiveGroups §7.6, identified with the level forms at the open level `U𝔸_{F,f}×` through the ψ-extended coefficient action; and the norms. Section R17.3.8c: the classical forms, their dimension, coefficient extension and independence of splittings, and the averaging projectors of finite stabilizer images in the definite case. Section R17.3.8d: the operators `T_v`, `T_{v²}`, `S_v`, `U_{ϖ_v}` and the diamond operators, the right-coset decompositions of their double cosets at `GL₂(O_v)`, `K₀(𝔭_v^t)` and `K₁(𝔭_v^t)`, the opposite-ring composition law, the good-place relation, the inversion `[Uη_v⁻¹U]=S_v⁻¹T_v` and commutation at distinct places. Sections R18.3.1–R18.3.3 adapt these to the adelic central quotient and fixed central character, retaining that carrier and its evaluation equivalence. Evaluation there has no compactness hypothesis and finiteness holds for every open level, so full dyadic division factors use the same carrier with their specified extended action; the finiteness of their effective stabilizers is proved using a compact level of finite index modulo the centre. Sections R18.5.16c and R18.5.17a take the Hecke operators from §R17.3.8d. The bottom-row reduction and the indices of the levels `K₀(I)`, `K₁(I)` over every commutative local ring, the completed Eichler levels and the refinement fibres are constructed here, in §§R18.5.16a–R18.5.16b; the levels at `O_v` with their normality and lower-right quotient come from AutomorphicLFunctionsAndLocalFactors AL.2.2.1.

**[AutomorphicFormsOnReductiveGroups, §§0.6, 5.8a–5.8b, 7.3a](../AutomorphicFormsOnReductiveGroups/README.md#58a-universal-anemic-presentation-and-eigensystems).** The shared Hecke contract supplies operators on invariants from Mathlib's `HeckeCoset` and `IsHeckeTriple`, including representative independence, multiplication and coefficient/level maps. Its GL₂ presentation is the universal anemic algebra `𝕋^S = MvPolynomial ({v ∉ S} × Fin 2) O`; an eigensystem in an O-algebra A is an O-algebra map `𝕋^S → A`, with eigen-ideal its kernel. The faithful image in a given endomorphism ring is that realization's Hecke algebra. Section R18.3.6 transports the quaternionic inverse/opposite convention to these operators, and §R18.3.15 supplies the residual Galois evaluation and its conditional descent to the faithful image. This use of operators on invariants follows the interface of the Imperial College London FLT project.

**Quaternionic transfer contract (GL2AutomorphicRepresentationsAndTransfer §§R17.1.1–R17.3.9).** Over a nonarchimedean local field `L`, irreducible admissible representations of its quaternion division algebra correspond to the essentially square-integrable representations of `GL₂(L)`. Central characters and twists agree, matching elliptic characters have opposite signs, and `κ ∘ Nrd` corresponds to `St ⊗ (κ ∘ det)`. At real ramified places the `SU(2)` type `Sym^(k−2)` corresponds to discrete-series weight `k`, with the norm twist that matches central characters. Globally, for a quaternion division algebra, the non-norm discrete spectrum corresponds with multiplicity one to cuspidal `GL₂` representations square-integrable at every ramified place; transfer is identity at split places. It gives inverse transfer, twists, split `T_v` and `S_v` compatibility, strong multiplicity one and actual compatible models after a finite coefficient-field enlargement when Schur descent requires it. These are supplied theorems, rather than additional targets here. For a globally split algebra use the identity on the cuspidal spectrum; being infinite-dimensional alone does not exclude Eisenstein classes. The applications in §§R18.3.19–R18.3.22 fix the coefficient dual, finite-level realization, arithmetic Hecke normalization and integral-pairing comparison; no integral direct-sum or equality of lattices follows from this characteristic-zero contract.

**[DeligneWeightsAndPurity](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/DeligneWeightsAndPurity/README.md).** The Weil estimate for abelian varieties (DWP.1), purity for smooth projective varieties (DWP.4) and the cohomological bounds of Weil II 3.3.2–3.3.6 (DWP.7). Layers used: `§1.4`, `§4.3`, `§7.12`.

**[ModularCurvesPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ModularCurvesPartII/README.md).** The canonical rational modular curves with tame `μ_N` and point-level comparisons, finite-flat `Γ₀` levels and the split quaternionic identification (§§3.1, 3.14, 8.1). Layers used: `§§3.1, 3.14, 8.1`.

**[ComplexComparisonPartII, §§C6.3–C6.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ComplexComparisonPartII/README.md).** Use finite constructible étale/Betti comparison, its compact-support and lower-shriek functoriality, and its derived integral realization. Trace orientation for the arithmetic coefficient adapter is fixed in §R18.4.13 by the complex orientation and finite-cover degree; the comparison preserves the actual map from compactly supported to ordinary cohomology.

**[ShimuraVarieties, §§P.1–P.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md).** Pure datum axioms, datum maps, products, Hodge- and abelian-type conditions, the Cartan adjoint criterion, cocharacter classes and reflex fields are supplied there. The rational Hilbert specializations are supplied by PELModuli M5.4 and ShimuraData §§5.3–5.4; §H0.0 supplies their convention adapters.

**[ShimuraData, §§5.3–5.4](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraData/README.md).** The full restriction-of-scalars Hilbert datum, independent-sign domain, reflex field and common-sign star inclusion are supplied there, including §5.4’s identification of both derived groups with Res SL₂ and the inclusion’s isomorphism on derived groups and adjoint data. The star datum and rational trace embedding come from PELModuli M5.4. These suppliers precede H0; §H0.0 transports h, the trace sign and row/column conventions, and §H0.2 transports their domain comparison.

**[WeightsInEtaleCohomology](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/WeightsInEtaleCohomology/README.md).** Purity under linear-algebra operations (R34.1), purity of Tate modules with good reduction (R34.2) and proper specialization over a trait (R34.3). R34.3 also constructs the Hilbert–Shimura Saito model/projector and the geometric semistable-period comparison. Sections R18.4.24a and R18.4.34 specialize these inputs to the quaternionic finite levels here, retaining coefficient embeddings, descent and `N_p=N_HK/e_L`. R34.6 owns the common Carayol/Saito cohomological decomposition, rank-two Galois multiplicity with actual coefficient-model descent and source-qualified p-adic compatibility for degree greater than one under (C), including the source's auxiliary-place/base-change reduction. Section R18.3.29 consumes that core through its arithmetic contragredient adapter; the Taylor/Kisin branch outside (C), degree-one routes and stable-lattice extensions belong here. The weight arithmetic is computed in §§R18.4.35–R18.4.36. Layers used: `R34.1, Linear algebra operations and rational integrality`, `R34.2, Purity and integral polynomials at good reduction`, `R34.3, Proper specialization over an arithmetic trait`, `R34.6, Hilbert eigensummands and local monodromy weights`.

**[AutomorphicSpectralTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AutomorphicSpectralTheory/README.md).** The discrete spectrum with multiplicity spaces, separated from its residual and cuspidal parts, and the spectrum of a compact quotient (Layer 4). The Franke comparison and cuspidal-support theorem, yielding `franke_input` (§§5.10, 5.12, 5.14), are specialized in §R18.4.25a with the supplier’s rational split-centre, balanced-character and full K∞ conventions. The trace formula (Layer 6). GL2AutomorphicRepresentationsAndTransfer §§R17.1.1–R17.3.9 supplies the quaternionic matching and transfer; its degree-two specialization in §§R18.3.19–R18.3.22 retains ramified discrete-series matching and excludes norm-character transfers. Layers used: `§4.7`, `§4.5`, `§§5.10, 5.12, 5.14`, `Layer 6`.

**[PELModuli](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/PELModuli/README.md).** Integral PEL data with involution, trace-dual lattice, signature and determinant condition (M0). Moduli functors, PEL abelian schemes, `O_B`-actions, p-divisible torsion and level descent, change of lattice and prime, and the characteristic-zero adelic moduli space (M1). Good-prime representability with its universal family (M2). Complex points and algebraization of components (M3). Canonical-model comparison, finite normal level changes and finite effective coarse quotients, with no universal family on an arbitrary normalization (M4). M5.4 supplies the principal Hilbert datum, its rationalization, positive trace form and closed trace embedding with multiplier and h-compatibility; H0 transports these rational objects and constructs the c-dependent integral lattices. Sections R18.5.12a–R18.5.12c construct basic Rapoport–Zink uniformisation for the auxiliary quaternionic datum (Boutot–Zink Proposition 6.2): the framed polarized quasi-isogeny quotient, Serre–Tate local étaleness, the Hasse-principle surjectivity onto special-fibre points and Weil equivariance, with the p-adic local levels retained. Section R18.5.13 constructs the selected open-and-closed canonical-model embedding with its closure (Boutot–Zink Definition 6.5, Proposition 6.6), with the inverse-diagonal central quotient and cofinal auxiliary levels. Layers used: `M0`, `M0.18`, `M0.5`, `M1`, `M1.11`, `M1.9`, `M1.7`, `M1.2`, `M2`, `M2.8`, `M2.9`, `M3`, `M3.6`, `M3.4`, `M4`, `M5.4`.

**[FiniteFlatGroupsAndIntegralPadicHodgeTheory, §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md).** Use period functors, weak admissibility and admissibility, and filtered (φ,N)-modules with descent and their Weil–Deligne normalization for potentially semistable representations. Section R18.4.24a specializes the geometric proper semistable comparison supplied by WeightsInEtaleCohomology R34.3, retaining descent, coefficient embeddings, normalized monodromy and the dual/twist convention. [LocalGaloisDeformationRings, §0.2](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/LocalGaloisDeformationRings/README.md) supplies its finite-coefficient and every-prime descent extension.

**[ShimuraVarieties](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ShimuraVarieties/README.md).** Canonical finite-level models over the reflex field with complex uniformization, finite level maps, datum functoriality and the `GL₂` comparisons at full, `Γ₁` and `Γ₀` level (§§8.1–8.5, 8.22). The canonical models of the one-real-split quaternionic datum are used even though its central weight need not be ℚ-rational. This includes small-level effective quotients, properness and descent along datum maps. Layers used: `§§8.1–8.5, 8.22`, `§8.5`, `§8.3`, `§§8.9–8.13`, `§8.15`, `§8.14`, `§8.21`.

### Convention comparison inputs

ModularCurves §5.1a supplies Y_μ and W_N⁻¹, and ShimuraVarieties §P.4
supplies the canonical ρ realization and tame projections. The comparison with
the transposed source p-level action and groups of H4.4 and H4.13 is derived
in H5.1.

## References

Page numbers are printed pages unless an entry says otherwise. Each source is cited at its claim by theorem, section and page.

- **[ACC+23]** Patrick Allen, Frank Calegari, Ana Caraiani, Toby Gee, David Helm, Bao V. Le Hung, James Newton, Peter Scholze, Richard Taylor and Jack A. Thorne, [Potential automorphy over CM fields](https://math.uchicago.edu/~fcale/papers/Ramanujan.pdf). Annals of Mathematics 197 (2023), 897–1113; published pagination.
- **[AIP §16]** Fabrizio Andreatta, Adrian Iovita and Vincent Pilloni, [The adic, cuspidal, Hilbert eigenvarieties](https://www.imo.universite-paris-saclay.fr/~vincent.pilloni/Hilbert_adicfinal.pdf). Author version dated 16 May 2016.
- **[BC91]** Jean-François Boutot and Henri Carayol, [Uniformisation p-adique des courbes de Shimura: les théorèmes de Cerednik et de Drinfeld](https://www.numdam.org/item/AST_1991__196-197__1_0.pdf). Astérisque 196–197 (1991), article pp.45–158; full-volume PDF.
- **[BHW23]** Christopher Birkbeck, Ben Heuer and Chris Williams, [Overconvergent Hilbert modular forms via perfectoid modular varieties](https://www.numdam.org/item/10.5802/aif.3560.pdf). Annales de l’Institut Fourier 73 (2023), 1709–1794; published PDF.
- **[BR10]** Ioan Alexandru Badulescu and David Renard, [Unitary Dual of GL(n) at Archimedean Places and Global Jacquet–Langlands Correspondence](https://imag.umontpellier.fr/~ioan-badulescu/Files/br_jl.pdf). Author preprint dated 16 November 2009 of Compositio Mathematica 146 (2010), 1115–1164; locators use preprint pages.
- **[BZ22]** Jean-François Boutot and Thomas Zink, [On the p-adic uniformization of quaternionic Shimura curves](https://arxiv.org/pdf/2212.06886v1). arXiv:2212.06886v1, 13 December 2022 (text dated 15 December).
- **[CDN20]** Pierre Colmez, Gabriel Dospinescu and Wiesława Nizioł, [Cohomologie p-adique de la tour de Drinfeld: le cas de la dimension 1](https://arxiv.org/pdf/1704.08928v2). arXiv:1704.08928v2, 7 June 2018; source for JAMS 33 (2020), 311–362.
- **[CDN23]** Pierre Colmez, Gabriel Dospinescu and Wiesława Nizioł, [Factorisation de la cohomologie étale p-adique de la tour de Drinfeld](https://arxiv.org/pdf/2204.11214). arXiv:2204.11214v2; source for Forum of Mathematics Pi 11 (2023), e16.
- **[Car86]** Henri Carayol, [Sur la mauvaise réduction des courbes de Shimura](https://www.numdam.org/item/CM_1986__59_2_151_0.pdf). Compositio Mathematica 59 (1986), 151–230; published scan.
- **[Car86a]** Henri Carayol, [Sur les représentations l-adiques associées aux formes modulaires de Hilbert](https://www.numdam.org/item/10.24033/asens.1512.pdf). Annales scientifiques de l’École Normale Supérieure, série 4, 19 (1986), 409–468; published Numdam scan.
- **[DP94]** Pierre Deligne and Georg Pappas, [Singularités des espaces de modules de Hilbert, en les caractéristiques divisant le discriminant](https://www.numdam.org/item/CM_1994__90_1_59_0.pdf). Compositio Mathematica 90 (1994), 59–79.
- **[Conrad, Serre tensor]** Brian Conrad, [Gross–Zagier revisited](https://library.slmath.org/books/Book49/files/05conrad.pdf), in *Heegner Points and Rankin L-Series*, MSRI Publications 49 (2004), 67–163, §7, Theorems 7.2 and 7.5, pp.101–103.
- **[Del80]** Pierre Deligne, [La conjecture de Weil. II](https://www.numdam.org/article/PMIHES_1980__52__137_0.pdf). Publications mathématiques de l’IHÉS 52 (1980), 137–252.
- **[Dia21]** Fred Diamond, [Geometric weight-shifting operators on Hilbert modular forms in characteristic p](https://arxiv.org/pdf/2011.14128v2). arXiv:2011.14128v2, 18 September 2021.
- **[Dim05]** Mladen Dimitrov, [Compactifications arithmétiques des variétés de Hilbert et formes modulaires de Hilbert pour Γ₁(c,𝔫)](https://gitlabpages.univ-lille.fr/dimitrov/articles/Pad15-Di.pdf). Author-hosted typeset text, printed pp.525–551.
- **[EGS15]** Matthew Emerton, Toby Gee and David Savitt, [Lattices in the cohomology of Shimura curves](https://arxiv.org/pdf/1305.1594v3). arXiv:1305.1594v3, 19 November 2014; internal pages.
- **[JL70]** Hervé Jacquet and Robert P. Langlands, [Automorphic Forms on GL(2)](https://publications.ias.edu/sites/default/files/automorphic-forms-on-gl2-rpl_1.pdf). Lecture Notes in Mathematics 114 (1970); author-hosted typed reproduction.
- **[KRZ20]** Stephen Kudla, Michael Rapoport and Thomas Zink, [On the p-adic uniformization of unitary Shimura curves](https://arxiv.org/pdf/2007.05211v2). arXiv:2007.05211v2 (16 May 2023).
- **[KL05]** Mark Kisin and King Fai Lai, [Overconvergent Hilbert modular forms](http://people.math.harvard.edu/~kisin/dvifiles/hmf.dvi). American Journal of Mathematics 127 (2005), 735–783; locators use the pages of the author's version (TeX output dated 4 February 2004).
- **[Kis08]** Mark Kisin, [Potentially semi-stable deformation rings](https://www.ams.org/journals/jams/2008-21-02/S0894-0347-07-00576-0/S0894-0347-07-00576-0.pdf). Journal of the American Mathematical Society 21 (2008), 513–546; published PDF.
- **[KW09]** Chandrashekhar Khare and Jean-Pierre Wintenberger, [Serre’s modularity conjecture (II)](https://www.math.ucla.edu/~shekhar/papers/proofs.pdf). Author copy proofs.pdf, 98 pages, dated 30 May 2009; published Inventiones 178 (2009), 505–586.
- **[Kur79]** Akira Kurihara, [On some examples of equations defining Shimura curves and the Mumford uniformization](https://repository.dl.itc.u-tokyo.ac.jp/record/39680/files/jfs250303.pdf). Journal of the Faculty of Science, University of Tokyo, Section IA 25 (1979), 277–300; published scan.
- **[MS19]** Jeffrey Manning and Jack Shotton, [Ihara’s lemma for Shimura curves over totally real fields via patching](https://arxiv.org/pdf/1907.06043v2). arXiv:1907.06043v2, 27 July 2020; internal pages 1–40.
- **[NT16]** James Newton and Jack A. Thorne, [Torsion Galois representations over CM fields and Hecke algebras in the derived category](https://arxiv.org/pdf/1511.04913v1). Forum of Mathematics, Sigma 4 (2016), e21; locators use arXiv:1511.04913v1, internal pages.
- **[Mil]** James S. Milne, [Lectures on Étale Cohomology](https://www.jmilne.org/math/CourseNotes/LEC.pdf). Version 2.21, 22 March 2013.
- **[PRR23]** Vladimir Platonov, Andrei Rapinchuk and Igor Rapinchuk, [Algebraic Groups and Number Theory, Volume 1](https://doi.org/10.1017/9781139017756.004). Second edition, Cambridge Studies in Advanced Mathematics 205 (2023).
- **[Rap78]** Michael Rapoport, [Compactifications de l’espace de modules de Hilbert–Blumenthal](https://www.numdam.org/item/CM_1978__36_3_255_0.pdf). Compositio Mathematica 36 (1978), 255–335.
- **[Sai09]** Takeshi Saito, [Hilbert modular forms and p-adic Hodge theory](https://arxiv.org/pdf/math/0612077v2). arXiv:math/0612077v2, 11 December 2006; internal pages.
- **[Tay02]** Richard Taylor, [Remarks on a conjecture of Fontaine and Mazur](https://virtualmath1.stanford.edu/~rltaylor/fm.pdf). Journal of the Institute of Mathematics of Jussieu 1(1) (2002), 125–143. Roadmap locators use the linked author's internal pagination.
- **[Tay06]** Richard Taylor, [On the Meromorphic Extension of Degree Two L-Functions](https://ems.press/content/book-chapter-files/27484?nt=1). Documenta Mathematica Extra Volume Coates (2006), 729–779; revised 28 June 2006.
- **[Tay89]** Richard Taylor, [On Galois representations associated to Hilbert modular forms](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0098/LOG_0019.pdf). Inventiones Mathematicae 98 (1989), 265–280; GDZ scan of the published article.
- **[Voi21]** John Voight, [Quaternion Algebras](https://doi.org/10.1007/978-3-030-56694-4). Graduate Texts in Mathematics 288, Springer (2021); open-access published PDF.
- **[Zha14]** Wei Zhang, [Selmer groups and the indivisibility of Heegner points](https://intlpress.com/site/pub/files/_fulltext/journals/cjm/2014/0002/0002/CJM-2014-0002-0002-a002.pdf). Cambridge Journal of Mathematics 2 (2014), 191–253; §§3.4, 6.3.
- **[YZ18]** Xinyi Yuan and Shou-Wu Zhang, [On the averaged Colmez conjecture](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n2-p04-p.pdf). Annals of Mathematics 187 (2018), 533–638; published PDF.
- **[DR80]** Pierre Deligne and Kenneth A. Ribet, [Values of abelian L-functions at negative integers over totally real fields](https://eudml.org/doc/142740). Inventiones mathematicae 59 (1980), 227–286.
