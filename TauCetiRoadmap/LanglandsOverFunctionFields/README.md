# Roadmap: automorphic representations and Langlands parameters over function fields

**Summary.** Let F be a global function field and let G be a connected reductive group over F. This
roadmap builds the objects that appear in the global Langlands correspondence for G, and the two
relations between them that the main conjectures are about. The first relation is between automorphic
representations of two groups. If ρ is an L-homomorphism between the complex L-groups of H and G, a
representation Π of G is a *weak lift* of a representation π of H along ρ when the Satake parameter of
Π is the image under ρ of that of π, at all but finitely many places. The second is between an
automorphic representation π of G and an `ℓ`-adic Langlands parameter σ, where ℓ is a prime different
from the characteristic. They *match* when the Satake parameter of π corresponds to the semisimple
part of the image under σ of Frobenius, at all but finitely many places. Functoriality and reciprocity
assert that weak lifts and matching objects exist. With the definitions here each takes a sentence to
state; neither is stated as a conjecture or proved.

The L-groups are formed with the Weil group of F, a dense subgroup of the absolute Galois group with
a finer topology. This matters already for GL₁: Hecke characters correspond to continuous characters
of the Weil group, and characters of the Galois group give only those of finite order.

There are four groups of theorems. Complex L-homomorphisms have finite image on the geometric Galois
group, in the cocycle sense, and are unramified at all but finitely many places. Automorphic forms
on G can be defined by admissibility at a single place; they automatically have moderate growth, so
that the definitions of Borel–Jacquet and of Mœglin–Waldspurger agree; and the local components of an
automorphic representation do not depend on the integral model used to define them.
An `ℓ`-adic parameter takes values in a finite extension of `ℚ_ℓ`, and has a semisimplification with
the same Frobenius classes. Finally, the two relations do not depend on the choices made and are
compatible with each other: if π matches σ, then Π is a weak lift of π along ρ exactly when Π matches
the composite of σ with ρ. Matching is also compared with the excursion decomposition of V. Lafforgue: a
representation occurring in the part of the space of cusp forms labelled by a Galois parameter σ matches σ.

[ReductiveGroupsPartII](../ReductiveGroupsPartII/README.md) supplies L-groups and L-homomorphisms over
any field. [FunctionFieldArithmetic](../FunctionFieldArithmetic/README.md) supplies adelic points,
constant terms and the finiteness of cusp forms.
[SmoothRepresentationsOfLocalGroups](../SmoothRepresentationsOfLocalGroups/README.md) supplies the
local theory and Satake parameters, and
[LanglandsParameterStacks](../LanglandsParameterStacks/README.md) the theory of completely reducible
subgroups. [GlobalShtukasAndFunctionFieldLanglands](../GlobalShtukasAndFunctionFieldLanglands/README.md)
constructs parameters from cuspidal automorphic forms; only the comparison in §4.6 depends on it.

Layer 1 treats the Weil group and complex L-homomorphisms over it. Layer 2 treats automorphic forms and
representations. Layer 3 defines weak lifts, the relation in functoriality. Layer 4 treats `ℓ`-adic
parameters and defines matching, the relation in reciprocity.

## Conventions

- **The field.** `k = 𝔽_q` is a finite field of characteristic p and F is a function field in one
  variable over k in which k is algebraically closed, as in the Conventions of
  FunctionFieldArithmetic. For a place v, `F_v` is the completion, `O_v` its ring of integers, `ϖ_v` a
  uniformizer, `d_v` the degree and `q_v = q^{d_v}`. `𝔸` is the ring of adeles of F and `C_F` the
  idele class group. Every place is nonarchimedean.
- **Galois groups.** `F̄` is Mathlib's `AlgebraicClosure F` and `Γ_F` is `Field.absoluteGaloisGroup F`
  with its Krull topology. Restriction to the separable closure is an isomorphism. `k̄` is the
  algebraic closure of k in `F̄`, and `Γ_F^geom` is the subgroup of `Γ_F` fixing `k̄`.
- **Frobenius.** `Frob_v` is geometric Frobenius, the inverse of `x ↦ x^{q_v}` on an algebraic closure of
  the residue field, and all Satake parameters and Frobenius classes are taken at `Frob_v`.
  FunctionFieldArithmetic writes `Fr_v` for it, whereas ModularityAndLanglandsExtensions §5.2 writes
  `Fr_v` for its inverse, arithmetic Frobenius; the symbol `Fr_v` is not used here. When arithmetic
  Frobenius is needed, to quote a supplier, it is written `φ_v`.
- **Class field theory.** `Art_F` and `Art_{F_v}` send uniformizers to geometric Frobenius elements. They
  are the composites with inversion of the maps in ArithmeticGaloisDuality, ClassFieldTheory and
  FunctionFieldArithmetic, which use arithmetic Frobenius.
- **Coefficients.** In Layers 1–3 all representations and L-groups have coefficients in ℂ, and `q^{1/2}` is
  the positive square root. Parabolic induction is normalized. In Layer 4, parameters have coefficients
  in `ℚ̄_ℓ`, which is Mathlib's `PadicAlgCl ℓ` with its `ℓ`-adic topology.
- **Groups.** H and G are connected reductive over F, and Ĥ and Ĝ are their pinned dual groups, over ℂ in
  Layers 1–3. Haar measures are left invariant, and give compact open subgroups rational volumes.

**Checks.**

- For `F = 𝔽_q(t)`, the places of degree one are the q + 1 rational points of the projective line.
- At a place of degree 2, a lift of `Frob_v` to `Γ_F` acts on `k̄` as the inverse of `x ↦ x^{q²}`, not as the
  inverse of `x ↦ x^q`.

## Layer 1: the Weil group and L-homomorphisms

### 1.1 The Weil group of a function field

Define the *Weil group* `W_F` as the subgroup of those `σ ∈ Γ_F` for which there is an integer n with
`σ(x^{q^n}) = x` for every `x ∈ k̄`, where for negative n this means `σ(x) = x^{q^{−n}}`. The integer n is
unique; call it the *degree* of σ, so that the geometric Frobenius of `k̄` has degree 1. Give `W_F` the
group topology for which `Γ_F^geom`, with its Krull topology, is an open topological subgroup. This is the
Weil group of the scheme `Spec F`, with the geometric point given by `F̄`, in the sense of
DeligneWeightsAndPurity §5.1, with the same topology and the same sign of the degree.

Prove the following.

- `1 → Γ_F^geom → W_F → ℤ → 0` is exact, the second map being the degree.
- `W_F` is a locally profinite Hausdorff group. The inclusion `W_F → Γ_F` is continuous and injective
  with dense image. It is not a topological embedding.
- `W_F` is normal in `Γ_F`.
- Let `M/F` be a finite separable extension inside `F̄`, with exact constant field `k_M` of degree f
  over k. Then `W_M = W_F ∩ Γ_M` is open in `W_F` and carries the subspace topology. On it, the degree
  over F is f times the degree over M. The map `W_F/W_M → Γ_F/Γ_M` is bijective.
- Let `Frob_q` be the q-power automorphism of `F̄`. Sending σ of degree n to `σ ∘ Frob_q^n` is an
  injective homomorphism from `W_F` to the automorphism group of the field `F̄`. Its image consists of
  automorphisms that are the identity on `k̄`, and it is the identity on `Γ_F^geom`. This is the
  comparison with the form of the Weil group used in GlobalShtukasAndFunctionFieldLanglands §4.3 for
  one curve, where partial Frobenius maps are used in place of Frobenius on constants.

*Needs:* DeligneWeightsAndPurity §5.1 (the Weil group of a connected scheme over a finite field);
AlgebraicCurves §0.2 (constant fields) and §8.1 (constant field extensions); Mathlib
`Field.absoluteGaloisGroup`.

**Checks.**

- The quotient `W_F/Γ_F^geom` is discrete and infinite cyclic, whereas `Γ_F/Γ_F^geom` is `Ẑ`. With the
  subspace topology from `Γ_F` the quotient would not be discrete.
- For `M = F·𝔽_{q²}`, `W_M` consists of the elements of even degree in `W_F`, so f = 2.

### 1.2 Local Weil maps

Let v be a place of F. A choice of F-embedding `j : F̄ → F̄_v` gives a continuous injective
homomorphism `Γ_{F_v} → Γ_F`. Prove that it restricts to a continuous homomorphism
`ι_v : W_{F_v} → W_F` from the local Weil group with its Weil topology, the *local Weil map*, and that
the following hold.

- The degree of `ι_v(σ)` is `d_v` times the local degree of σ, for which geometric Frobenius elements
  have degree 1. In particular `ι_v` maps the inertia group `I_v` into `Γ_F^geom`.
- `Γ_F` is the product of the image of `Γ_{F_v}` and `W_F`. Hence replacing j by another embedding
  replaces `ι_v` by `Int(w) ∘ ι_v ∘ Int(d)` for some `w ∈ W_F` and `d ∈ Γ_{F_v}`. The automorphism
  `Int(d)` of `W_{F_v}` preserves `I_v` and acts trivially on `W_{F_v}/I_v`.
- For a finite Galois extension M/F, all but finitely many v are unramified in M, and for these v
  `ι_v(I_v) ⊆ W_M`.
- Let C be the smooth projective curve over k with function field F, let S be a finite nonempty set of
  places, and let `U = C ∖ S`. The map from `W_F` to the Weil group of U, in the sense of
  DeligneWeightsAndPurity §5.1, is continuous, open and surjective. Its kernel is the closed normal subgroup
  of `W_F` generated by the groups `ι_v(I_v)` for `v ∉ S`.

Proof routes. The map `Γ_{F_v} → Γ_F` is injective because, by Krasner's lemma, every finite separable
extension of `F_v` is generated by an element of `j(F̄)`. For the last item, the kernel N of the map from
`Γ_F` to the étale fundamental group of U is the closed normal subgroup generated by the inertia groups at
the places outside S. It is contained in `Γ_F^geom`, and the Weil group of U is the group of elements of
integral degree in `Γ_F/N`. The `Γ_F`-conjugates of `ι_v(I_v)` are its `W_F`-conjugates, because
`Γ_F = Γ_{F_v}·W_F` and `Γ_{F_v}` normalizes `I_v`. The map is open because `Γ_F^geom` is compact.

*Needs:* §1.1; ClassFieldTheory §9.1 (the local Weil group and its topology); AlgebraicCurves
§6.1 (extensions of places) and §§7.1–7.2 (the different, for finiteness of ramification);
DeligneWeightsAndPurity §5.1; ArithmeticGaloisDuality §R02.3.2 (the Galois group of the maximal extension
unramified outside S); Mathlib `Field.absoluteGaloisGroup` and `IsKrasner.krasner`.

**Checks.**

- At a place of degree 2 the image of `ι_v` has even degrees only, so `ι_v` and `Γ_F^geom` do not
  generate `W_F`.
- `Γ_F = Γ_{F_v}·W_F` uses the profinite local group: `W_{F_v}·W_F = W_F` is a proper subgroup. So one
  cannot in general take d = 1 above.

### 1.3 Characters of the Weil group

Prove that `Art_F` induces an isomorphism of topological groups from `C_F` to the topological
abelianization `W_F^ab`. It takes the valuation degree of ideles to the degree of §1.1, and for every v
it is compatible with `Art_{F_v}`, the inclusion `F_v^× → C_F` and `ι_v`. Deduce that `χ ↦ χ ∘ Art_F` is
a bijection from continuous characters `W_F → ℂ^×` to continuous characters `C_F → ℂ^×`, and that the
following are equivalent for χ: it has finite order; it has finite image; it extends to a continuous
character of `Γ_F`.

Proof route: `Art_F` is the composite of inversion with the reciprocity map of the class formation, so it is
enough to treat the latter. It is injective on `C_F`, with image the
elements of `Γ_F^ab` of integral degree. `W_F^ab` is an extension of ℤ by a profinite group, and
`Γ_F^ab` is its profinite completion, so `W_F^ab → Γ_F^ab` is injective with the same image.

*Needs:* §§1.1–1.2; ArithmeticGaloisDuality §R02.3.2 (idele classes and the class formation of a global
function field); ClassFieldTheory §§7.1 and 9.1 (local reciprocity and the local Weil group).

**Checks.**

- For `z ∈ ℂ^×` the character `σ ↦ z^{deg σ}` corresponds to the Hecke character `x ↦ z^{deg x}`, where
  `deg x = Σ_v d_v ord_v(x_v)`. For `z = q^{−1}` this is the idele norm. Its value at `ϖ_v` is `q_v^{−1}`,
  which is also the value of the character of `W_F` at a lift of `Frob_v`. Arithmetic normalization would
  give `q_v`.
- This character extends to `Γ_F` exactly when z is a root of unity. So the idele norm is not a
  character of the Galois group.

### 1.4 Complex L-homomorphisms

Apply ReductiveGroupsPartII RG2.5.4 with `K = F`, `E = ℂ` and `W = W_F` or `W = Γ_F`. It gives the Weil
form `^LG_W = Ĝ(ℂ) ⋊ W_F` and the Galois form `^LG_Γ = Ĝ(ℂ) ⋊ Γ_F` of the L-group, and
L-homomorphisms, their equivalence, admissibility, inflation and pull-back. Write `ρ = (f, a)`, with
`f : Ĥ → Ĝ` algebraic and `a : W_F → Ĝ(ℂ)` a continuous cocycle.

Let `ρ : ^LH_W → ^LG_W` be an L-homomorphism, admissible or not. Its restriction to a place v is the
pull-back `ρ_v = ι_v^* ρ : Ĥ(ℂ) ⋊ W_{F_v} → Ĝ(ℂ) ⋊ W_{F_v}`. It is *unramified at v* if
`ρ_v(1, σ) = (1, σ)` for every `σ ∈ I_v`. Prove the following.

- The cocycle a is trivial on an open subgroup of `Γ_F^geom`, and takes finitely many values on
  `Γ_F^geom`.
- ρ is unramified at all but finitely many places.

By RG2.5.4 and the density in §1.1, inflation along `W_F → Γ_F` is injective on L-homomorphisms of
Galois forms, and the inflation of every such L-homomorphism is admissible.

Proof route: choose a finite Galois M/F such that `W_M` acts trivially on Ĝ. On the profinite group
`Γ_F^geom ∩ W_M` the cocycle is a continuous homomorphism to a closed subgroup of some `GL_n(ℂ)`, so
its kernel is open. The kernel contains `Γ_F^geom ∩ W_{M′}` for some finite Galois `M′ ⊇ M`. If v is
unramified in M′, then `ι_v(I_v)` lies in this intersection by §1.2.

*Needs:* §§1.1–1.2; ReductiveGroupsPartII RG2.5.2 and RG2.5.4; Tau Ceti
`ContinuousMonoidHom.isOpen_ker_of_compactSpace_of_totallyDisconnectedSpace`.

**Checks.**

- Take H trivial, `G = GL₂` and `ρ(w) = (!![1, deg w; 0, 1], w)`. This is an L-homomorphism,
  unramified everywhere, and it is not admissible.
- With coefficients in `ℚ̄_ℓ`, for ℓ ≠ p, the finiteness statement fails. Let `u ∈ F^×` be nonconstant,
  let χ be the `ℓ`-adic cyclotomic character, and let `c_u` be the Kummer cocycle of a compatible system of
  `ℓ`-power roots of u. Then `w ↦ !![χ(w), c_u(w); 0, 1]` is a continuous homomorphism with infinite image on
  `Γ_F^geom`, because u is not an `ℓ^n`-th power in `F·k̄` for large n. The proof uses the topology of ℂ.

## Layer 2: automorphic forms and representations

### 2.1 Automorphic forms

Let `G(𝔸)` be the topological group of FunctionFieldArithmetic §6.1. It is locally profinite. A
representation of it is *smooth* if every vector is fixed by a compact open subgroup, and
*admissible* if moreover the vectors fixed by each compact open subgroup form a finite-dimensional
space.

Let `C^∞([G])` be the space of functions `f : G(F)∖G(𝔸) → ℂ` that are right invariant under some compact
open subgroup, with `G(𝔸)` acting by right translation, `(R_g f)(x) = f(xg)`. An *automorphic form* on G
is a function `f ∈ C^∞([G])` whose right translates under `G(𝔸)` span an admissible representation.
Write `𝒜(G)` for the set of automorphic forms.

Prove the following.

- `𝒜(G)` is a subspace of `C^∞([G])`, stable under `G(𝔸)`. It is the sum of all admissible
  subrepresentations of `C^∞([G])`.
- Multiplication by a continuous character `G(F)∖G(𝔸) → ℂ^×` preserves `𝒜(G)`.
- Every automorphic form is *`Z(𝔸)`-finite*, where Z is the centre of G: its translates under `Z(𝔸)`
  span a finite-dimensional space.
- Every cuspidal function in the module `𝒜(G, U, Ξ; ℂ)` of FunctionFieldArithmetic §6.2 is an
  automorphic form.

Proof route: invariants under a compact open subgroup are exact on smooth complex representations, so
subrepresentations, quotients and finite sums of admissible representations are admissible. The third
item holds because `Z(𝔸)` preserves the finite-dimensional space of U-fixed vectors in the span of f.
The last follows from the finiteness of cusp forms at each level, FunctionFieldArithmetic §6.4.

*Needs:* FunctionFieldArithmetic §§6.1–6.4; SmoothRepresentationsOfLocalGroups SR.0.1–SR.0.4 (smooth and
admissible representations of locally profinite groups).

**Checks.**

- For the trivial group, `𝒜` is ℂ.
- Take `G = GL₁` and `F = 𝔽_q(t)`. Functions of level `∏_v O_v^×` are functions on `Pic = ℤ`, and such a
  function is an automorphic form exactly when its translates span a finite-dimensional space, that
  is, when it is a two-sided sequence satisfying a linear recurrence with nonzero constant term.
- So `x ↦ deg x` is an automorphic form on `GL₁`. Its translates span the functions 1 and deg, and
  `C_F` does not act on this span by scalars.
- The indicator function of the degree-zero ideles is a smooth function on `C_F` that is not an
  automorphic form.

### 2.2 Admissibility at one place

*Centres modulo their split part.* Let Z be a group of multiplicative type and of finite type over F, for
example the centre of a connected reductive group; it need not be smooth or connected. Let T be its
maximal split subtorus, let v be a place, and let `A ⊆ T(F_v)` be the group of the elements `λ(ϖ_v)`, for λ a
cocharacter of T. Prove that `Z(F)∖Z(𝔸)/A` is compact. Hence `Z(F)∖Z(𝔸)/A U_Z` is finite for every compact open
subgroup `U_Z` of `Z(𝔸)`.

Proof route. Let L/F be a finite Galois extension splitting Z, with group Γ, and let X be the character group
of Z over L.

- *Closed embedding.* A surjection `ℤ[Γ]^r → X` of Γ-modules gives a closed embedding of Z in
  `P = (Res_{L/F} GL₁)^r`, whose quotient Q is a torus. As `Q(F)` is closed and discrete in `Q(𝔸)`, the
  preimage S of `Q(F)` in `P(𝔸)` is closed. The subgroup `Z(𝔸)` is open in S, and `Z(𝔸)P(F)` is a union of its
  cosets, so it is open and closed in S. So `Z(F)∖Z(𝔸)` is a closed subgroup of `P(F)∖P(𝔸)`, which is a
  product of r copies of the idele class group of L.
- *Compact kernel.* The degrees of the F-rational characters of Z define a homomorphism from `Z(F)∖Z(𝔸)` to
  `Hom(X^Γ, ℤ)`. Up to positive factors, the degree of a coordinate in the idele class group of L is the
  degree of its norm, which is an F-rational character of P. By averaging over Γ, the F-rational characters
  of P span those of Z rationally. So the kernel of the homomorphism is the closed subgroup of the elements
  whose coordinates have degree zero, and it is compact because the degree-zero idele class group is.
- *Finite index.* The element `λ(ϖ_v)` maps to `χ ↦ d_v⟨χ, λ⟩`. The cocharacters of T are the Γ-invariant
  homomorphisms `X → ℤ`, and their pairing with `X^Γ` is perfect over ℚ, again by averaging. So the image of A
  has finite index in `Hom(X^Γ, ℤ)`.

*Constant terms and cuspidal functions.* For a proper parabolic subgroup P, let `CT_P` be the constant term on
`C^∞([G])` of FunctionFieldArithmetic §6.11, with P = G there. It is defined for all smooth functions, with no
condition on the centre, and commutes with right translation. A function in `C^∞([G])` is *cuspidal* if all its
constant terms vanish. Prove that, for every compact open subgroup U of `G(𝔸)`, the supports of all cuspidal
functions fixed by U lie in one subset of `[G]` that is compact modulo `Z(𝔸)`.

Proof route. Take Z to be the centre of G, and A as above. For functions that are also invariant under A, this
is FunctionFieldArithmetic §6.4 with `Ξ = A`. In general, the degrees of the F-rational characters of G define
a homomorphism deg from `G(𝔸)` to a lattice. It is trivial on `G(F)`, on U and on the adelic points of
unipotent radicals, and is injective on A. Let f be cuspidal and fixed by U, and let `f_d` be the product of f
with the indicator function of the elements of degree d. Then `f_d` is cuspidal and fixed by U, and so is
`Σ_{a ∈ A} R_a f_d`, which is invariant under A. At most one term of this sum is nonzero at each point, so its
support contains that of `f_d`.

*The criterion.* For `f ∈ C^∞([G])` prove that the following are equivalent:

1. f is an automorphic form;
2. for every place v, the translates of f under `G(F_v)` span an admissible representation of
   `G(F_v)`;
3. for some place v, the translates of f under `G(F_v)` span an admissible representation of `G(F_v)`.

For cuspidal f, prove that these hold if and only if f is `Z(𝔸)`-finite. These equivalent conditions are
the definition of an automorphic form in [Borel–Jacquet], §5.8, p. 201.

Proof route. Let `ℋ_v` be the algebra of locally constant compactly supported functions on `G(F_v)`. Call
a left ideal J of `ℋ_v` *admissible* if `ℋ_v/J` is an admissible representation of `G(F_v)`. The main step is
that, for every compact open U and every admissible J, the space `𝒱(U, J)` of functions in `C^∞([G])` fixed
by U and killed by J is finite-dimensional. Shrink U so that it is a product `U_v × U^v`, and enlarge J
so that `ℋ_v/J` is generated by the image of the idempotent of `U_v`. Argue by induction on the
semisimple F-rank of G.

- A function in `C^∞([G])` is cuspidal if its constant terms vanish along the finitely many maximal parabolic
  subgroups that contain a fixed minimal one, by the transitivity of constant terms in
  FunctionFieldArithmetic §6.11 and invariance under `G(F)`. So it is enough to consider these.
- Let P = MN be one of them, and let x run through a set of representatives of `P(𝔸)∖G(𝔸)/U`, which is finite
  by the Iwasawa decomposition. The constant term `CT_P(f)` of `f ∈ 𝒱(U, J)` is determined by the functions
  `m ↦ CT_P(f)(mx) = CT_P(R_x f)(m)` on `[M]`. Fix x, and write `x = x_v x^v`. Let e be the generator of
  `V = ℋ_v/J`. Translation by `x^v` commutes with `ℋ_v`, so there is a `G(F_v)`-equivariant map from V to
  `C^∞([G])` that sends `x_v e` to `R_x f`. For `u ∈ N(F_v)`, the functions `CT_P(R_u h)` and `CT_P(h)` agree on
  `M(𝔸)`. So `h ↦ CT_P(h)|_{M(𝔸)}` factors through the unnormalized Jacquet module `V_{N(F_v)}`, and
  `m ↦ CT_P(f)(mx)` is killed by the annihilator `J_x`, in the Hecke algebra of `M(F_v)`, of the image of
  `x_v e`. The ideal `J_x` does not depend on f, and it is admissible, because the Jacquet module is
  admissible. The function is right invariant under `M(𝔸) ∩ xUx^{−1}`. By induction, applied to M for each of
  the finitely many x, it lies in a finite-dimensional space.
- The common kernel of these constant terms consists of cuspidal functions. The generator of `ℋ_v/J` lies in a
  finite-dimensional space stable under `Z(F_v)`, so `Z(F_v)` acts on this kernel through a
  finite-dimensional quotient of its group algebra. Since `Z(F)∖Z(𝔸)/Z(F_v)(Z(𝔸) ∩ U)` is finite, by the
  statement on centres, the same holds for `Z(𝔸)`. The supports lie in a
  fixed set that is compact modulo `Z(𝔸)`, by the statement on cuspidal functions, so the kernel is
  finite-dimensional.

For 3 ⇒ 1, let J be the annihilator of f in `ℋ_v`, let `U′ = U′_v × U′^v` be any compact open subgroup of
this form that fixes f, and let W be the span of the translates of f under `G(𝔸)`. The projection of W to
its `U′^v`-fixed vectors is contained in the span `W′` of the translates under `G(F_v)` of elements of
`𝒱(U′, J)`, because operators away from v commute with `ℋ_v`. As `𝒱(U′, J)` is finite-dimensional, `W′` is a
quotient of a finite sum of copies of `ℋ_v/J`, so it is admissible. Hence `W^{U′}`, which is contained in the
`U′_v`-fixed vectors of `W′`, is finite-dimensional. Such `U′` are arbitrarily small, so W is admissible.

([Borel–Jacquet], Lemma 5.5, Theorem 5.6, Corollary 5.7 and Proposition 5.9, pp. 199–201.)

*Needs:* §2.1; ArithmeticGaloisDuality §R02.3.2 (compactness of degree-zero idele classes);
FunctionFieldArithmetic §§6.1, 6.4 and 6.11; ReductiveGroups §4.2 (groups of multiplicative type) and §7.3
(parabolic subgroups and Levi decompositions); ReductiveGroupsPartII RG2.4.4 (the Iwasawa decomposition for
an arbitrary parabolic subgroup); SmoothRepresentationsOfLocalGroups SR.1.3 (Hecke
modules), SR.2.2 (Jacquet modules) and SR.2.3 (the surjection from invariants to invariants of the
Jacquet module, which gives its admissibility).

**Checks.**

- For `G = GL₁` the conditions say that f is finite under `C_F`, or equivalently under `F_v^×` for one
  v. The equivalence holds because `C_F/F_v^×U` is finite for every compact open U.
- In the statement on centres, for `Z = GL₁`, `F = 𝔽_q(t)` and v of degree 2, the quotient of
  `Z(F)∖Z(𝔸)/A` by `∏_w O_w^×` has order 2. If Z is the norm-one torus of a separable quadratic extension of F
  then A is trivial and `Z(F)∖Z(𝔸)` is compact.
- The translation by x cannot be omitted from the proof. For the upper triangular Borel subgroup of `GL₂`, if
  `x_v` is the nontrivial Weyl element then right translation of `CT_P(f)` by `N(F_v)` at mx amounts to
  translation by lower triangular matrices at m, and is not trivial in general.
- For a noncuspidal function, `Z(𝔸)`-finiteness does not suffice. For split `PGL₂` the centre is
  trivial, and the indicator function of one point of the infinite set
  `PGL₂(F)∖PGL₂(𝔸)/PGL₂(∏_v O_v)` is not an automorphic form.

### 2.3 Automorphic representations

An *automorphic representation* of `G(𝔸)` is an irreducible representation isomorphic to a subquotient
of `𝒜(G)`. It need not be cuspidal, or occur as a subrepresentation. Prove the following.

- Every irreducible subquotient of `𝒜(G)` is admissible. Every nonzero subquotient of `𝒜(G)` has an
  irreducible subquotient.
- An automorphic representation π has a central character, a continuous character of `Z(F)∖Z(𝔸)`.
- If `χ : G(F)∖G(𝔸) → ℂ^×` is a continuous character, then `π ⊗ χ` is automorphic if and only if π is.
- If `G = G₁ × G₂`, the automorphic representations of G are the tensor products `π₁ ⊗ π₂` of automorphic
  representations of `G₁` and `G₂`.

Say that π is *cuspidal* if it is isomorphic to a subquotient of the space of cuspidal automorphic
forms, where cuspidal functions are those of §2.2.

Proof route for the first item: an irreducible subquotient `V₁/V₂` is generated by the image of some
`f ∈ V₁`, so it is a quotient of the span of the translates of f.

Proof route for products. An irreducible admissible representation of G is a tensor product `π₁ ⊗ π₂`, by the
factorization of simple modules at each level. Suppose that it is `V₁/V₂` with `V₂ ⊆ V₁ ⊆ 𝒜(G)`, where `V₁` is
generated by one form and so is admissible. Choose compact open subgroups `U₁` and `U₂` of `G₁(𝔸)` and
`G₂(𝔸)` such that `π_i` has nonzero `U_i`-invariants.

- For `g₂ ∈ G₂(𝔸)`, restriction to `G₁(𝔸) × {g₂}` maps the representation `V₁^{U₂}` of `G₁(𝔸)`, which is
  admissible, to `𝒜(G₁)`.
- As `V₁^{U₁ × U₂}` is finite-dimensional, finitely many `g₂` give a map `r : V₁^{U₂} → 𝒜(G₁)^m` that is
  injective on `U₁`-invariants. So `π₁` is not a subquotient of the kernel of r.
- `π₁` is a subquotient of `V₁^{U₂}`, because `V₁^{U₂}/V₂^{U₂} = π₁ ⊗ π₂^{U₂}`. So it is a subquotient of the
  image of r, and hence of `𝒜(G₁)`. The same argument applies to `π₂`.

Conversely, multiplication of functions embeds `𝒜(G₁) ⊗ 𝒜(G₂)` in `𝒜(G)`.

*Needs:* §§2.1 and 2.2; FunctionFieldArithmetic §6.11 (constant terms of smooth functions) and §7.7 (Eisenstein
constituents for `GL₂`, used in the last Check);
SmoothRepresentationsOfLocalGroups SR.0.4 (admissibility and Schur's lemma);
AutomorphicFormsOnReductiveGroups §3.4 (the factorization of simple modules over a tensor product).

**Checks.**

- The trivial group has one automorphic representation, the trivial one.
- The automorphic representations of `GL₁` are the continuous characters of `C_F`. The two-dimensional
  span of 1 and deg in §2.1 is not irreducible; its two constituents are both trivial.
- For every G the constant functions span an automorphic representation. For split `GL₂` the function 1 is
  not a cuspidal function: its constant term is 1.
- For `p ≠ 2`, every irreducible constituent of a representation induced from a character of the
  diagonal torus of `GL₂(𝔸)`, trivial on rational points, is automorphic. FunctionFieldArithmetic §7.7
  realizes it as a subquotient of `C^∞([GL₂])`, using finitely many Laurent coefficients of Eisenstein
  series at a point `ζ₀`. In the notation there, these coefficients depend only on the class of a section
  in `ℋ_f/(ζ − ζ₀)^{m+2}ℋ_f`, which is an admissible representation, so they are automorphic forms.

### 2.4 Reductive models and spherical vectors

A *reductive model* of G is a pair `(S, 𝒢)`, where S is a finite nonempty set of places and 𝒢 is a
reductive group scheme over the ring `O_S` of S-integers with generic fibre G. Prove the following.

- G has a reductive model. For any two reductive models `(S, 𝒢)` and `(S′, 𝒢′)` there is a finite set
  `S″ ⊇ S ∪ S′` such that the identity of G extends to an isomorphism of 𝒢 and 𝒢′ over `O_{S″}`. For
  `v ∉ S″`, `𝒢(O_v) = 𝒢′(O_v)` as subgroups of `G(F_v)`.
- For `v ∉ S`, `G_{F_v}` is unramified, `𝒢(O_v)` is a hyperspecial maximal compact subgroup, and the
  inertia group `I_v` acts trivially on Ĝ.
- For `v ∉ S` and an irreducible admissible representation `π_v` of `G(F_v)`, the space of vectors fixed
  by `𝒢(O_v)` has dimension at most 1.

Proof route for the last item: the spherical Hecke algebra is commutative by the Satake isomorphism,
and the space of fixed vectors is zero or a finite-dimensional simple module over it. This is the argument of
AutomorphicFormsOnReductiveGroups §3.5, which treats the finite places of a number field.

*Needs:* FunctionFieldArithmetic §6.1; ReductiveGroups §9D.4 and §9D.6 (relative reductive
groups and their finite presentation);
ReductiveGroupsPartII RG2.3.1 (reductive models over `O_v`) and RG2.5.1 (the Galois action on the dual
group); SmoothRepresentationsOfLocalGroups SR.1.3 (level algebras) and SR.4.1 (the Satake
isomorphism).

**Checks.**

- For `G = GL_n` the group scheme `GL_n` over any `O_S` is a reductive model, and
  `𝒢(O_v) = GL_n(O_v)`.
- For the units of a quaternion algebra D over F, S must contain every place where D is ramified.
- The Steinberg representation of `GL₂(F_v)` has no nonzero vector fixed by `GL₂(O_v)`, so the
  dimension can be 0.

### 2.5 Local components

By Flath's theorem, AutomorphicSpectralTheory §0.50, every irreducible admissible representation π of `G(𝔸)`
is a restricted tensor product `⊗′_v π_v` of irreducible admissible representations `π_v` of `G(F_v)`, and each
`π_v` is unique up to isomorphism. The `π_v` are the *local components* of π. The restricted tensor product
is formed with nonzero vectors fixed by `𝒢(O_v)` for almost all v, for some reductive model `(S, 𝒢)`. Prove
the following.

- The isomorphism classes of the `π_v` do not depend on the reductive model.
- For every reductive model `(S, 𝒢)`, `π_v` has a nonzero vector fixed by `𝒢(O_v)` for all but finitely
  many v.

Proof route: by §2.4 two reductive models have the same integral points at almost all places, and changing
finitely many of the chosen vectors does not change the restricted tensor product up to isomorphism.

*Needs:* §2.4; AutomorphicSpectralTheory §0.50 (restricted tensor factorization); FunctionFieldArithmetic
§6.1 (the restricted product description of `G(𝔸)`).

**Checks.**

- For `G = GL₁` and π automorphic this is the factorization `χ = ∏_v χ_v` of a character of `C_F`, with
  `χ_v` trivial on `O_v^×` for almost all v.
- The local components of the trivial representation are trivial.
- Restricted tensor products of irreducible admissible representations are usually not automorphic. For
  `GL₁`, `⊗′_v χ_v` is automorphic exactly when `∏_v χ_v` is trivial on `F^×`.

### 2.6 Moderate growth and the definition of Mœglin and Waldspurger

Choose a closed embedding `i : G → GL_n` over F. For `g ∈ G(𝔸)` let `‖g‖` be the product over all places v
of the largest of the absolute values of the entries of `i(g_v)` and `i(g_v^{−1})`. A function f on
`G(𝔸)` has *moderate growth* if there are real numbers c and r with `|f(g)| ≤ c‖g‖^r` for all g. Let
`𝔷_v` be the Bernstein centre of `G(F_v)`, acting on `C^∞([G])` by right translation, and call f
*`𝔷_v`-finite* if `𝔷_v f` is finite-dimensional. Prove the following.

- *Siegel sets with bounded unipotent part.* Let `P₀ = M₀N₀` be a minimal parabolic subgroup, with simple
  roots Δ and `H₀` as in FunctionFieldArithmetic §6.4, and let `T₀` be the maximal split torus in the centre
  of `M₀`. Fix a place v, and let `A ⊆ T₀(F_v)` be the group of the elements `λ(ϖ_v)`, for λ a cocharacter
  of `T₀`. For compact sets `ω_N ⊆ N₀(𝔸)` and `ω_M ⊆ M₀(𝔸)`, a finite set `Σ ⊆ G(𝔸)` and a real number c,
  put `A_c = {a ∈ A : ⟨α, H₀(a)⟩ ≥ c for all α ∈ Δ}` and `𝔖 = ω_N ω_M A_c Σ`. For every compact open U these
  can be chosen so that `G(𝔸) = G(F) 𝔖 U`.
- *Comparison of heights.* For every such set 𝔖 there is `C > 0` with `‖s‖ ≤ C‖γs‖` for all `s ∈ 𝔖` and all
  `γ ∈ G(F)`.
- Moderate growth does not depend on the embedding i.
- Every automorphic form has moderate growth.
- Let v be a place. A function `f ∈ C^∞([G])` is an automorphic form if and only if it is `𝔷_v`-finite.
- Let v be a place and K a maximal compact subgroup of `G(𝔸)`. A function `f : G(F)∖G(𝔸) → ℂ` is an
  automorphic form if and only if it has moderate growth, is locally constant, is K-finite under right
  translation, and is `𝔷_v`-finite. This is the definition of Mœglin and Waldspurger.

Proof route.

- *Smoothness.* If f is locally constant and K-finite, finitely many evaluations separate the points of
  the span of its K-translates, so K acts on this span with open kernel. So f is right invariant under a
  compact open subgroup. The converse is clear, as K is compact and open.
- *Finiteness.* Let f be fixed by `U_v`, and let V be the span of its translates under `G(F_v)`. If V is
  admissible, `𝔷_v f` lies in the finite-dimensional space of `U_v`-fixed vectors. If `𝔷_v f` is
  finite-dimensional, then `𝔷_v` acts on V through a finite-dimensional quotient, and V is admissible,
  because for each compact open subgroup the fixed vectors in the finitely generated representation V
  form a finitely generated module over `𝔷_v`. Now use §2.2.
- *Siegel sets.* By FunctionFieldArithmetic §6.4 for G, `G(𝔸) = G(F) P₀[c₁] Σ U`, where the unipotent part of
  an element of `P₀[c₁]` is arbitrary. By the same section for `M₀`, `M₀(F)∖M₀(𝔸)` is compact modulo the
  centre `Z₀` of `M₀`, and `Z₀(F)∖Z₀(𝔸)/A` is compact by the statement on centres in §2.2. Hence
  `M₀(𝔸) = M₀(F) ω_M A`. Write `nm ∈ P₀[c₁]` with `m = δ m′ a`. Then
  `nm = δ(δ^{−1}nδ)m′a`, and `δ^{−1}nδ` can be moved into `ω_N` by an element of `N₀(F)`, as `N₀(F)∖N₀(𝔸)` is
  compact.
- *Heights.* For `a ∈ A_c`, conjugation by `a^{−1}` does not expand `N₀(F_v)` by more than a constant, and a
  commutes with `M₀(𝔸)`. So `ω_N ω_M a ⊆ aω` for a fixed compact set ω, and it is enough to prove
  `‖a‖ ≤ ‖γa‖`. After a change of basis, which changes heights by bounded factors, `i(a)` is a diagonal
  matrix with entries `a_1, …, a_n ∈ F_v^×`. Let γ have a nonzero entry `γ_{rj}` in column j. By the product
  formula the product over all places of `|γ_{rj}a_j|` is `|a_j|_v`. So `‖γa‖ ≥ |a_j|_v`, and in the same way
  `‖γa‖ ≥ |a_j|_v^{−1}`, using the entries of `(γa)^{−1}`. Since a is 1 outside v, `‖a‖` is the largest of these
  numbers.
- *Growth.* Argue by induction on the semisimple F-rank. If f is fixed by U and `|f(s)| ≤ c′‖s‖^r` on 𝔖, then
  the comparison of heights gives such a bound at every point `γsu` of `G(𝔸)`. So it is enough to bound f on
  𝔖. Where some simple root is large, f is equal to its constant term along the corresponding maximal
  parabolic P = MN. This is given by finitely many functions on `[M]`, which are automorphic forms by the
  Jacquet module argument of §2.2, and have moderate growth by induction. The height of the component in
  `M(𝔸)` of an element of 𝔖 is bounded by a constant multiple of a power of the height of the element. The
  rest of 𝔖 is compact modulo `Z(𝔸)`, and there the bound follows from the `Z(𝔸)`-finiteness of f.

([Mœglin–Waldspurger], §I.2.2, pp. 20–23, for heights; §§I.2.7–I.2.8, pp. 27–29, for the comparison with
constant terms, which assumes no growth condition; §I.2.17, p. 37, for the definition; and §I.3.6,
p. 48, for another proof that it does not depend on v.)

*Needs:* §§2.1 and 2.2; FunctionFieldArithmetic §§6.1, 6.3 (compactness of `N₀(F)∖N₀(𝔸)`), 6.4 and 6.11;
ReductiveGroups §7.3 (parabolic
subgroups and Levi decompositions);
SmoothRepresentationsOfLocalGroups SR.3.2 (the Bernstein centre, and the finiteness of Hecke algebras over it).

**Checks.**

- On `GL₁` the automorphic form `x ↦ deg x` has moderate growth. The smooth function `x ↦ 2^{(deg x)²}` does
  not, and it is not an automorphic form.
- The comparison of heights fails if the unipotent part is not bounded. For `G = GL₂` and `F = 𝔽_q(t)`, the
  height of `!![1, t^r; 0, 1]` is unbounded as r grows, but this element is in `G(F)`, so `‖γs‖ = 1` for its
  inverse γ.
- Moderate growth and smoothness do not suffice: the indicator function of the degree-zero ideles is
  smooth and bounded, and is not an automorphic form by §2.1.

### Examples

For `G = GL₁`, Layer 2 recovers Hecke characters, with §2.1 showing that automorphic forms can be more
complicated than sums of characters. For the units of a quaternion division algebra, there are no
proper parabolic subgroups over F, so every automorphic form is cuspidal.

### Dependencies

Each section states its own needs.

## Layer 3: Satake parameters and weak lifts

### 3.1 Satake parameters

Let π be an irreducible admissible representation of `G(𝔸)`, for example an automorphic one, with
factorization `⊗′_v π_v`, and fix a reductive model `(S, 𝒢)`. A place v is *spherical for π* if `v ∉ S` and
`π_v` has a nonzero vector fixed by `𝒢(O_v)`. By §2.5 this holds for all but finitely many v.

Fix an embedding `F̄ → F̄_v`, and use it to identify the dual group of `G_{F_v}` with Ĝ. For v spherical
for π, let `c_v^ar(π)` be the spherical parameter of `π_v`, from SmoothRepresentationsOfLocalGroups SR.4.2.
It is a semisimple `Ĝ(ℂ)`-conjugacy class in the coset `Ĝ(ℂ) ⋊ φ_v` of `Ĝ(ℂ) ⋊ (W_{F_v}/I_v)`. Let `π^∨` be the
contragredient of π, and define the *Satake parameter* of π at v to be

```text
c_v(π) = { x⁻¹ : x ∈ c_v^ar(π^∨) },
```

a semisimple `Ĝ(ℂ)`-conjugacy class in the coset of `Frob_v = φ_v^{−1}`. Here an
element of `Ĝ(ℂ) ⋊ (W_{F_v}/I_v)` is *semisimple* if a lift of it to `Ĝ(ℂ) ⋊ W_{F_v}` is semisimple in the
sense of ReductiveGroupsPartII RG2.5.4; this does not depend on the lift, because `I_v` acts trivially
on Ĝ. Prove the following.

- Let `π_v` be a spherical constituent of the normalized induction of an unramified character χ of a
  maximal torus T in a Borel subgroup over `F_v`, and let `t_χ ∈ T̂(ℂ)` represent the parameter of χ, so that
  `c_v^ar(π)` is the class of `t_χ ⋊ φ_v`. Then `c_v(π)` is the class of `t_χ ⋊ Frob_v`, with the same `t_χ`.
- Let the embedding `F̄ → F̄_v` be composed with `γ ∈ Γ_F`. The new class is the image of the old one
  under the action of γ, or of its inverse according to the side of composition, on Ĝ.
- `c_v(π)` does not depend on the reductive model, for all but finitely many v.
- *Central twists.* Let χ be a continuous character of `G(𝔸)`. For almost all v its local component `χ_v` is
  trivial on `𝒢(O_v)`. Let `v ∉ S` be such a place, and let T be a maximal torus in a Borel subgroup of `𝒢`
  over `O_v`. The restriction of `χ_v` to `T(F_v)` is an unramified character, whose parameter is an element
  of the `Frob_v`-coinvariants of `T̂(ℂ)`. This parameter has a representative `z_χ` in the centre of
  `Ĝ(ℂ)`. If v is spherical for π and `c_v(π)` is the class of `t ⋊ Frob_v` with `t ∈ T̂(ℂ)`, then v is
  spherical for `π ⊗ χ`, and `c_v(π ⊗ χ)` is the class of `z_χ t ⋊ Frob_v`. This class does not depend on
  the choice of `z_χ`. For `G = GL_n` and `χ = ψ∘det`, one has `z_χ = ψ_v(ϖ_v)·1`.

Proof route for central twists. Let `X_*` be the cocharacter lattice of T over an unramified splitting
field, and `Q^∨ ⊆ X_*` the coroot lattice, with their actions of `Frob_v`. The parameter of `χ_v|_{T(F_v)}`
is the homomorphism `λ ↦ χ_v(λ(ϖ_v))` on the invariants of `X_*`.

- It is trivial on the invariants of `Q^∨`. The simple coroots form a basis of `Q^∨` that is permuted by
  `Frob_v`, so their orbit sums generate its invariants. Each orbit sum lifts to a cocharacter of the simply
  connected cover of the corresponding derived group of relative rank one. This cover is the restriction of
  scalars to `F_v` of `SL₂` or of a quasi-split `SU₃` over a finite extension of `F_v`. By the local
  Kneser–Tits theorem, applied over that extension, its group of points is perfect. So the pull-back of
  `χ_v` to it is trivial.
- The invariants of `X_*` modulo those of `Q^∨` embed in `X_*/Q^∨`. As `ℂ^×` is divisible, the homomorphism
  extends to `X_*/Q^∨ → ℂ^×`, which is an element `z_χ` of the centre of `Ĝ(ℂ)`.

Now let v be spherical for π. Then `π_v` is a constituent of the normalized induction `i(μ)` of an unramified
character μ of `T(F_v)`, and `c_v(π)` is the class of `t_μ ⋊ Frob_v` by the first item. Multiplication of
functions by `χ_v` is an isomorphism `i(μ) ⊗ χ_v ≅ i(μ·χ_v|_T)`, so `π_v ⊗ χ_v` is a constituent of the latter.
It has a nonzero vector fixed by `𝒢(O_v)`, because `χ_v` is trivial there. The parameter of `μ·χ_v|_T` is
represented by `z_χ t_μ`, so `c_v(π ⊗ χ)` is the class of `z_χ t_μ ⋊ Frob_v`. As `z_χ` is central, one may
replace `t_μ` by any `t ∈ T̂(ℂ)` for which `t ⋊ Frob_v` lies in `c_v(π)`.

Two choices of `z_χ` differ by `u·Frob_v(u)^{−1}` for some `u ∈ T̂(ℂ)`, and
conjugation by u then identifies the two classes, because u commutes with t.

*Needs:* §§1.2, 1.3, 2.3, 2.4 and 2.5; ReductiveGroups §7.3 (Borel subgroups); ReductiveGroupsPartII
RG2.1.2 (derived groups of relative rank one and their simply connected covers), RG2.4.4 (the local
Kneser–Tits theorem and perfectness), RG2.5.1, RG2.5.2 and RG2.5.4; SmoothRepresentationsOfLocalGroups SR.0.4
(contragredients), SR.2.2 (their compatibility with induction), SR.3.1 (unramified characters, used in the
last Check), SR.4.1 (unramified characters of a torus and the coinvariant dual torus) and SR.4.2.

**Checks.**

- For `G = GL₁` and a Hecke character χ unramified at v, `c_v(χ) = χ_v(ϖ_v) ⋊ Frob_v`. This is the value at
  `Frob_v` of the character of `W_F` corresponding to χ in §1.3.
- For the trivial representation of `GL₂(𝔸)`, `c_v` is the class of `diag(q_v^{1/2}, q_v^{−1/2}) ⋊ Frob_v`.
  It is not the identity, because induction is normalized.
- `c_v(π)` need not be the inverse of `c_v^ar(π)`. For `GL₁` the inverse is `χ_v(ϖ_v)^{−1} ⋊ Frob_v`, so
  defining `c_v` without the contragredient would replace χ by its inverse. For the idele norm the two
  values are `q_v^{−1}` and `q_v`.
- The element `z_χ` need not be unique. Let E/F be a separable quadratic extension, let `G = Res_{E/F} GL₁`,
  and let v be inert and unramified in E. Then `Ĝ(ℂ) = (ℂ^×)²`, and `Frob_v` exchanges the coordinates. If
  `χ_v` takes the value `z ≠ 1` at `ϖ_v ∈ E_v^×`, then `(z, 1)` and `(1, z)` are distinct and both represent
  it, and `(z, 1) ⋊ Frob_v` and `(1, z) ⋊ Frob_v` are conjugate.
- For `G = PGL₂`, let `χ_v` be the character `[g] ↦ (−1)^{ord_v(det g)}`. It is well defined, because
  scaling g multiplies `det g` by a square. It is trivial on `PGL₂(O_v)`, and `z_χ = −1 ∈ SL₂(ℂ)`. It is not
  unramified in the sense of SmoothRepresentationsOfLocalGroups SR.3.1, because `PGL₂(F_v)` is generated by
  its compact subgroups. So that notion is not the one used here.

### 3.2 The action of an L-homomorphism on Satake parameters

Let `ρ : ^LH_W → ^LG_W` be an admissible L-homomorphism. Let v be a place at which ρ is unramified, and
at which inertia acts trivially on Ĥ and Ĝ. Prove that `ρ_v` induces a homomorphism
`Ĥ(ℂ) ⋊ (W_{F_v}/I_v) → Ĝ(ℂ) ⋊ (W_{F_v}/I_v)` that maps the coset of `Frob_v` into the coset of `Frob_v`, and
semisimple `Ĥ(ℂ)`-conjugacy classes into semisimple `Ĝ(ℂ)`-conjugacy classes. Write `ρ_v(c)` for the class
containing the image of c. Prove that `(ρ′ ∘ ρ)_v(c) = ρ′_v(ρ_v(c))` when both ρ and ρ′ are unramified at v.

*Needs:* §§1.2 and 1.4; ReductiveGroupsPartII RG2.5.4.

**Checks.**

- For `ρ(z, w) = (diag(z, z), w)` from `GL₁` to `GL₂`, `ρ_v(z ⋊ Frob_v)` is the class of `diag(z, z) ⋊ Frob_v`.
- For the nonadmissible ρ in the Checks of §1.4 the image of `1 ⋊ Frob_v` is `!![1, d_v; 0, 1] ⋊ Frob_v`,
  which is not semisimple at any place.

### 3.3 Weak lifts

Let H and G be connected reductive groups over F, and let `ρ : ^LH_W → ^LG_W` be an admissible
L-homomorphism. Let π and Π be irreducible admissible representations of `H(𝔸)` and `G(𝔸)`. Say that Π is a
*weak lift* of π along ρ if, for all but finitely many places v of F:

- v is spherical for π and for Π;
- ρ is unramified at v;
- `c_v(Π) = ρ_v(c_v(π))`.

The first two conditions hold at almost all places for any π, Π and ρ, by §§2.5 and 1.4; they are
included so that the third makes sense. Nothing is required at the remaining places. For an
L-homomorphism `ρ : ^LH_Γ → ^LG_Γ` of Galois forms, a weak lift along ρ is a weak lift along its inflation,
which is admissible by §1.4.

([Borel], §15.2, p. 55, and §17.1, pp. 56–57, for a global field, with a compatibility at every place in
place of almost every place; [Arthur], §4, p. 44, for number fields.)

*Needs:* §§1.4, 2.5, 3.1 and 3.2; ReductiveGroups §6.1 (connected reductive groups);
ReductiveGroupsPartII RG2.5.4; GL2AutomorphicRepresentationsAndTransfer §R16.2.14 (irreducibility of
principal series of `GL₂`, used in a Check).

**Checks.**

- Take H trivial, `G = GL₁` and `ρ(w) = (χ(w), w)` for a continuous character χ of `W_F`. The Hecke
  character `χ ∘ Art_F` is a weak lift of the trivial representation, by §1.3. For `χ = z^{deg}` with z not
  a root of unity, ρ is not inflated from a Galois form.
- For `det : GL_n → GL₁` on dual groups, the L-homomorphism goes from `^LGL_n` to `^LGL₁`, and the central
  character of π is a weak lift of π.
- Take `H = GL₁`, `G = GL₂` and `ρ(z, w) = (diag(z, z), w)`. Let χ be a Hecke character. The normalized
  induction Π of `χ ⊗ χ` from the Borel subgroup is irreducible, because it is so at every place. It is a
  weak lift of χ, whereas `χ∘det` is not: `c_v(χ∘det)` is the class of
  `diag(χ_v(ϖ_v)q_v^{1/2}, χ_v(ϖ_v)q_v^{−1/2}) ⋊ Frob_v`.
- Take H trivial, `G = GL₂` and `ρ(w) = (!![1, deg w; 0, 1], w)`, which is not admissible. By §3.2 the third
  condition would fail at every place for every Π, since `c_v(Π)` is semisimple.

### 3.4 Formal properties

Prove the following.

- *Independence of choices.* Whether Π is a weak lift of π along ρ depends only on the isomorphism classes
  of π and Π and on the equivalence class of ρ. It does not depend on the embeddings `F̄ → F̄_v` or on the
  reductive models of H and G.
- *Identity.* π is a weak lift of itself along the identity. A weak lift of π along the identity is an
  irreducible admissible representation of `G(𝔸)` whose Satake parameters agree with those of π at almost
  all places.
- *Composition.* If Π is a weak lift of π along ρ, and Π′ is a weak lift of Π along ρ′, then Π′ is a weak
  lift of π along `ρ′ ∘ ρ`.
- *Twisting.* Let `H = GL_m` and `G = GL_n`, let `ρ = (f, a)`, and suppose that `f(z) = z^e` on scalar
  matrices z. If Π is a weak lift of π and χ is a Hecke character, then `Π ⊗ χ^e∘det` is a weak lift of
  `π ⊗ χ∘det`.
- *Galois forms.* Let L/F be a finite Galois extension such that the actions on Ĥ and Ĝ and the cocycle of
  a Galois-form ρ factor through `Gal(L/F)`. Then its inflation is unramified at every place unramified
  in L. At such a place its action on the coset of `Frob_v` is the map induced by ρ from
  `Ĥ(ℂ) ⋊ Gal(L/F)` to `Ĝ(ℂ) ⋊ Gal(L/F)`, with `Frob_v` sent to its image in `Gal(L/F)`.
- *Arithmetic Frobenius.* Π is a weak lift of π along ρ if and only if, for almost all v,
  `ρ_v(c_v^ar(π^∨)) = c_v^ar(Π^∨)`, with `c_v^ar` as in §3.1. So the relation defined with arithmetic
  Frobenius holds for contragredients exactly when the one defined here holds.

Proof route for the embeddings: by §1.2 a change of embedding replaces `ι_v` by `Int(w) ∘ ι_v ∘ Int(d)`.
Conjugation by `ρ(1, w) = (a(w), w)` differs from the action of w by an inner automorphism of `Ĝ(ℂ)`, so
it is compatible with the change of `c_v` in §3.1. At a place where `I_v` acts trivially on Ĝ, the group
`Γ_{F_v}` acts on Ĝ through a finite cyclic group generated by `Frob_v`, so d acts as a power of `Frob_v`.
Since `(Frob_v(g), Frob_v)` is conjugate to `(g, Frob_v)` by g, `Int(d)` fixes every conjugacy class in the
coset of `Frob_v`. For the last item, `ρ_v` commutes with inversion.

*Needs:* §§1.2, 1.4, 3.1, 3.2 and 3.3; ReductiveGroupsPartII RG2.5.4;
SmoothRepresentationsOfLocalGroups SR.0.4 (contragredients).

**Checks.**

- For composition it matters that the exceptional sets of places are finite: the union of the two
  exceptional sets is again finite.
- For the diagonal map `GL₁ → GL₂` of §3.3, `e = 1`, and the twisting property reads: if Π is a weak lift
  of χ then `Π ⊗ η∘det` is a weak lift of `χη`.

### Examples

When H is trivial and `G = GL₁`, weak lifts of the trivial representation are given by class field theory.

### Dependencies

Each section states its own needs.

## Layer 4: `ℓ`-adic parameters and matching

Throughout this layer ℓ is a prime different from p, and Ĝ also denotes the pinned dual group over `ℚ̄_ℓ`.

### 4.1 `ℓ`-adic parameters

An *`ℓ`-adic parameter* for G is a continuous homomorphism `σ : W_F → Ĝ(ℚ̄_ℓ) ⋊ W_F` over `W_F` that is
unramified at all but finitely many places. Here σ is *unramified at v* if `I_v` acts trivially on Ĝ and
`σ(ι_v(τ)) = (1, ι_v(τ))` for every `τ ∈ I_v`. Equivalently, `σ(w) = (b(w), w)` for a continuous cocycle
`b : W_F → Ĝ(ℚ̄_ℓ)` such that, for all but finitely many v, `I_v` acts trivially on Ĝ and b is trivial on
`ι_v(I_v)`. Without the condition on ramification, these are the L-homomorphisms over `W_F` with
coefficients in `ℚ̄_ℓ` from the trivial group, in the sense of ReductiveGroupsPartII RG2.5.4. Two parameters
are *equivalent* if they are conjugate under `Ĝ(ℚ̄_ℓ)`. No admissibility in the sense of RG2.5.4 is assumed.

Let M/F be a finite Galois extension such that `W_M` acts trivially on Ĝ, and let
`σ_M : W_F → Ĝ(ℚ̄_ℓ) ⋊ Gal(M/F)` be the composite of σ with the projection. The target is the group of
points of an affine algebraic group. Let `A_M(σ)` be the Zariski closure of the image of `σ_M`. Say that
σ is *semisimple* if the identity component of `A_M(σ)` is reductive, and *elliptic* if the
centralizer of σ in `Ĝ(ℚ̄_ℓ)` is finite modulo `Z(Ĝ)^{W_F}`, where Z(Ĝ) is the centre of Ĝ. For semisimple
Galois-valued parameters this is the definition of GlobalShtukasAndFunctionFieldLanglandsPartII §6.1.

Prove the following.

- Being unramified at v does not depend on the embedding `F̄ → F̄_v`. Being unramified at v, semisimple and
  elliptic depend only on the equivalence class of σ. Semisimplicity does not depend on M.
- σ is semisimple if and only if `A_M(σ)` is completely reducible in `Ĝ ⋊ Gal(M/F)`.
- The cocycle b takes values in `Ĝ(E)` for some finite extension E of `ℚ_ℓ` in `ℚ̄_ℓ`. This holds for every
  continuous cocycle, with no condition on ramification.
- σ is the restriction of a continuous homomorphism `Γ_F → Ĝ(ℚ̄_ℓ) ⋊ Γ_F` over `Γ_F` if and only if the
  image of b is contained in a compact subset of `Ĝ(ℚ̄_ℓ)`.
- For `G = GL_n`, equivalence classes of parameters are isomorphism classes of continuous n-dimensional
  representations of `W_F` over `ℚ̄_ℓ` that are unramified almost everywhere. Such a parameter is
  semisimple exactly when the representation is, and is semisimple and elliptic exactly when the
  representation is irreducible.
- For `G = GL₁`, every continuous character `W_F → ℚ̄_ℓ^×` is trivial on an open subgroup of `Γ_F^geom`, and
  is unramified at all but finitely many places.

Proof routes.

- *Finite extensions.* The restriction of b to the profinite group `Γ_F^geom ∩ W_M` is a homomorphism with
  compact image C. There are countably many finite extensions E of `ℚ_ℓ` in `ℚ̄_ℓ`, and `C ∩ Ĝ(E)` is closed
  in C, so by the Baire category theorem one of them is open in C. Its finitely many cosets, coset
  representatives of `Γ_F^geom ∩ W_M` in `Γ_F^geom`, and one element of degree 1 enlarge E by a finite
  extension.
- *Extension to `Γ_F`.* An open subgroup of finite index in `W_F` is `W_M` for a finite separable extension
  M of F. So `Γ_F` is the profinite completion of `W_F` with respect to its open subgroups of finite index,
  and a continuous homomorphism from `W_F` to a profinite group extends to `Γ_F`.
- *GL₁.* Use §1.3. The group `ℚ̄_ℓ^×` has an open subgroup V that is torsion-free and contains no
  nontrivial image of a pro-p group. Every open subgroup of `∏_v O_v^×` contains one of the form
  `∏_{v ∈ S} (1 + ϖ_v^n O_v) × ∏_{v ∉ S} O_v^×`, which is topologically generated by finite groups and pro-p
  groups. So a character that maps it into V is trivial on it.

*Needs:* §§1.1, 1.2 and 1.3; ReductiveGroupsPartII RG2.5.1, RG2.5.2 and RG2.5.4; LanglandsParameterStacks
§2.3 (complete reducibility in groups with several components) and §2.16 (its characterization in
characteristic zero).

**Checks.**

- For G a torus every parameter is semisimple, since `A_M(σ)` has a torus as identity component.
- For `z ∈ ℚ̄_ℓ^×` the character `z^{deg}` of `W_F` is a parameter for `GL₁`. It extends to `Γ_F` exactly when z
  is a unit in the ring of integers of `ℚ̄_ℓ`.
- For `G = GL₂`, `σ(w) = (!![1, deg w; 0, 1], w)` is a parameter, unramified everywhere, and is not
  semisimple.
- Semisimplicity is a condition on the image as a whole, and does not ask each `σ(w)` to be semisimple. A
  parameter for `GL₂` that is irreducible as a representation is semisimple, and if some `σ(w)` is a nontrivial
  unipotent element then it is not admissible in the sense of RG2.5.4. Such parameters arise from elliptic
  curves over F, but none is constructed here.
- Being unramified almost everywhere is a condition when `G = GL₂`. Suppose that `u_1, u_2, … ∈ F^×` are such
  that `u_i` has a simple zero at a place `v_i` at which `u_1, …, u_{i−1}` are units. The Kummer class of
  `∏_i u_i^{ℓ^i}` defines an extension of `ℚ_ℓ` by `ℚ_ℓ(1)` that is ramified at every `v_i`. For complex
  coefficients there is no such example, by §1.4.

### 4.2 Frobenius classes and semisimplification

Let σ be an `ℓ`-adic parameter, unramified at v. Fix an embedding `F̄ → F̄_v`. The image under `ι_v^* σ` of any
lift of `Frob_v` to `W_{F_v}` gives an element `σ(Frob_v)` of the coset `Ĝ(ℚ̄_ℓ) ⋊ Frob_v` in
`Ĝ(ℚ̄_ℓ) ⋊ (W_{F_v}/I_v)`, which does not depend on the lift. It has a unique factorization `su = us` in which
`u ∈ Ĝ(ℚ̄_ℓ)` is unipotent and s is semisimple, in the sense of §3.1. Define `c_v(σ)` to be the
`Ĝ(ℚ̄_ℓ)`-conjugacy class of s. It is a semisimple class in the coset of `Frob_v`. Prove the following.

- The factorization exists and is unique. For any M as in §4.1 in which v is unramified, it maps to the
  Jordan decomposition in `Ĝ(ℚ̄_ℓ) ⋊ Gal(M/F)`.
- `c_v(σ)` depends only on the equivalence class of σ. Under a change of the embedding `F̄ → F̄_v` it changes in
  the same way as `c_v(π)` in §3.1.
- For `G = GL_n`, `c_v(σ)` is determined by the characteristic polynomial of `σ(Frob_v)`.
- There is a semisimple parameter `σ^ss`, the *semisimplification* of σ, which is obtained by composing σ
  with the projection of an R-parabolic subgroup of `Ĝ ⋊ Gal(M/F)`, minimal among those containing `A_M(σ)`,
  onto an R-Levi subgroup. It is unique up to equivalence, and is equivalent to σ if σ is semisimple. If σ
  is unramified at v and v is unramified in M, then `σ^ss` is unramified at v and `c_v(σ^ss) = c_v(σ)`.

Proof route. In characteristic zero a unipotent element of finite order is trivial, so the unipotent
part of an element of `Ĝ ⋊ Gal(M/F)` lies in Ĝ. This gives the factorization.

Let P be an R-parabolic subgroup of `Ĝ ⋊ Gal(M/F)`, minimal among those containing `A_M(σ)`. The image of
`A_M(σ)` in an R-Levi subgroup of P lies in no proper R-parabolic subgroup of it, so it is completely
reducible there, and its identity component is reductive by LanglandsParameterStacks §2.16. So the
projection of `σ_M` has reductive Zariski closure. Now `σ^ss(w)` is by definition `(b′(w), w)`, where
`b′(w)` is the `Ĝ(ℚ̄_ℓ)`-coordinate of the projection of `σ_M(w)`. It is a semisimple parameter, because the
projection does not change the coordinate in `Gal(M/F)`. The projection is a limit of conjugations by a
cocharacter of Ĝ, so it preserves cosets of Ĝ and the values of invariant functions, and semisimple elements
in one coset with the same invariants are conjugate. This gives the statement on Frobenius classes.

The construction does not depend on M. Let `M′ ⊇ M` be another finite Galois extension of F. For a
cocharacter λ of Ĝ, the R-parabolic subgroup of `Ĝ ⋊ Gal(M′/F)` attached to λ is the preimage of the one of
`Ĝ ⋊ Gal(M/F)`, since conjugation by λ does not change the Galois coordinate and `Gal(M′/F)` acts on Ĝ through
`Gal(M/F)`. The same holds for R-Levi subgroups, and the limits agree on Ĝ-coordinates. So to compare
semisimplifications constructed with two different fields, one may replace both fields by their
compositum, and call it M.

For uniqueness, let `σ_1` and `σ_2` be two semisimple parameters obtained from σ in this way; the argument
also applies to `σ_1 = σ` if σ is semisimple. Choose a faithful representation V of `Ĝ ⋊ Gal(M/F)`.

- As `End(V)` is finite-dimensional, there is a finite set `T_0 ⊆ W_F` such that, for i = 1, 2 and every
  finite set `T ⊇ T_0`, the group generated by `σ_{i,M}(T)` spans the same subalgebra of `End(V)` as the
  image of `σ_{i,M}`. It therefore acts semisimply on V, so the identity component of its Zariski closure is
  reductive, and by LanglandsParameterStacks §§2.4 and 2.16 the tuple `σ_{i,M}(T)` has a closed
  `Ĝ(ℚ̄_ℓ)`-orbit.
- Both orbits lie in the closure of the orbit of the tuple `σ_M(T)`, which contains a unique closed orbit. So
  the set `X_T` of `g ∈ Ĝ(ℚ̄_ℓ)` that conjugate `σ_{1,M}(w)` to `σ_{2,M}(w)` for every `w ∈ T` is nonempty.
- The sets `X_T` are Zariski closed and decrease as T grows. As Ĝ is Noetherian, they are all equal for T large
  enough, and an element of their intersection conjugates `σ_1` to `σ_2`, because `W_M` acts trivially on Ĝ.

*Needs:* §§1.2, 3.1 and 4.1; ReductiveGroups §4.1 (Jordan decomposition); ReductiveGroupsPartII RG2.5.4;
LanglandsParameterStacks §§2.3, 2.4 and 2.16 (complete reducibility, closed orbits of tuples, and the
characteristic-zero criterion);
SmoothRepresentationsOfLocalGroups SR.4.1 (invariant functions on the Frobenius component).

**Checks.**

- For the unipotent parameter `!![1, deg w; 0, 1]` of §4.1, `c_v(σ)` is the class of `1 ⋊ Frob_v` and `σ^ss` is
  `w ↦ (1, w)`.
- For the parameter `z^{deg}` of `GL₁`, `c_v(σ) = z^{d_v} ⋊ Frob_v`.
- The `ℓ`-adic cyclotomic character of `W_F` is `(q^{−1})^{deg}`, so its class at v is `q_v^{−1} ⋊ Frob_v`. With
  arithmetic Frobenius it would be `q_v`.

### 4.3 Transport along an isomorphism of coefficients

There are isomorphisms of fields `ι : ℚ̄_ℓ ≅ ℂ`. None is continuous. Fix one. Prove the following.

- ι induces an isomorphism of abstract groups `Ĝ(ℚ̄_ℓ) ≅ Ĝ(ℂ)`, equivariant for `W_F`. At a place v at which
  `I_v` acts trivially on Ĝ it induces a bijection, also written ι, from semisimple `Ĝ(ℚ̄_ℓ)`-classes in the
  coset of `Frob_v` to semisimple `Ĝ(ℂ)`-classes in the coset of `Frob_v`.
- Let `ρ = (f, a) : ^LH_W → ^LG_W` be a complex L-homomorphism. Then `ι^{−1}ρ = (ι^{−1}f, ι^{−1} ∘ a)` is an
  L-homomorphism over `W_F` with coefficients in `ℚ̄_ℓ`. It is unramified at the same places as ρ, and is
  admissible if and only if ρ is. Transport is compatible with composition and equivalence.
- Suppose moreover that ρ is admissible, that ρ is unramified at v, and that `I_v` acts trivially on Ĥ and
  Ĝ. Then `ι^{−1}ρ` induces a map `(ι^{−1}ρ)_v` from semisimple `Ĥ(ℚ̄_ℓ)`-classes to semisimple
  `Ĝ(ℚ̄_ℓ)`-classes in the cosets of `Frob_v`, as in §3.2, and `(ι^{−1}ρ)_v = ι^{−1} ∘ ρ_v ∘ ι`.
- `χ ↦ ι ∘ χ` is a bijection from continuous characters `W_F → ℚ̄_ℓ^×` to continuous characters `W_F → ℂ^×`.

Proof route. For existence, both fields are algebraically closed of characteristic zero and have the
cardinality of the continuum. For the second item, a is locally constant by §1.4, since `Γ_F^geom` is open
in `W_F`, so `ι^{−1} ∘ a` is continuous although ι is not. For the last, characters on both sides are
locally constant, by §§1.4 and 4.1. The Jordan decomposition is compatible with isomorphisms of the
coefficient field.

*Needs:* §§1.4, 3.2, 4.1 and 4.2; ReductiveGroups §4.1 (Jordan decomposition and change of fields);
ReductiveGroupsPartII RG2.5.4; Mathlib `IsAlgClosed.ringEquiv_of_equiv_of_charZero`.

**Checks.**

- The composite of a general `ℓ`-adic parameter with ι is not continuous: if b has infinite image on
  `Γ_F^geom`, then `ι ∘ b` does too, contrary to §1.4. So only classes, and not parameters, are transported
  from `ℚ̄_ℓ` to ℂ.
- The choice of ι matters, already through `ι^{−1}(q^{1/2})`. For the trivial representation of `GL₂(𝔸)`,
  `ι^{−1}(c_v(1))` is the class of `diag(s^{d_v}, s^{−d_v}) ⋊ Frob_v` with `s = ι^{−1}(q^{1/2})`. If q is not a
  square, replacing s by −s multiplies it by the scalar `(−1)^{d_v}`.

### 4.4 Matching

Let π be an irreducible admissible representation of `G(𝔸)` and σ an `ℓ`-adic parameter for G. Say that π and
σ *match*, with respect to ι, if for all but finitely many places v of F:

- v is spherical for π;
- σ is unramified at v;
- `c_v(π) = ι(c_v(σ))`.

Prove the following.

- *Independence of choices.* Whether π and σ match depends only on the isomorphism class of π and the
  equivalence class of σ, and not on the embeddings `F̄ → F̄_v` or the reductive model.
- *Semisimplification.* π matches σ if and only if it matches `σ^ss`.
- *Twisting.* Let `G = GL_n`. If π matches σ and `χ : W_F → ℚ̄_ℓ^×` is a continuous character, then
  `π ⊗ (ι ∘ χ ∘ Art_F)∘det` matches `σ ⊗ χ`.
- *GL_n.* For `G = GL_n` the third condition says that ι takes the characteristic polynomial of
  `σ(Frob_v)` to that of the component of `c_v(π)` in `GL_n(ℂ)`.
- *GL₁.* A Hecke character ψ and a parameter χ for `GL₁` match if and only if `ψ = ι ∘ χ ∘ Art_F`. In
  particular every Hecke character matches exactly one parameter, and every parameter exactly one
  Hecke character.

Proof route for `GL₁`: use §§1.3 and 4.3, and the fact that a Hecke character that is trivial on `F_v^×` for
almost all v is trivial, by weak approximation.

*Needs:* §§1.2, 1.3, 2.4, 2.5, 3.1, 4.1, 4.2 and 4.3; AlgebraicCurves §0.5 (weak approximation);
GL2AutomorphicRepresentationsAndTransfer §R16.2.14
(irreducibility of principal series of `GL₂`, used in a Check).

**Checks.**

- With `s = ι^{−1}(q^{1/2})`, the trivial representation of `GL₂(𝔸)` matches the semisimple parameter
  `s^{deg} ⊕ s^{−deg}`. It does not match the trivial parameter.
- The normalized induction from the Borel subgroup of `GL₂` of the trivial character is irreducible. It
  matches both `1 ⊕ 1` and the unipotent parameter of §4.1. So without semisimplicity a parameter is not
  determined by its Frobenius classes.
- A general parameter does not extend to `Γ_F`. The Hecke character `x ↦ q^{−deg x}` matches
  `(q^{−1})^{deg}`, which does extend, as ℓ ≠ p, whereas `x ↦ z^{deg x}` for z transcendental matches
  `(ι^{−1}(z))^{deg}`, which extends for some ι and not for others.

### 4.5 Composition with L-homomorphisms

Let `ρ : ^LH_W → ^LG_W` be an admissible complex L-homomorphism and σ an `ℓ`-adic parameter for H. Prove the
following.

- `ρ_*σ = (ι^{−1}ρ) ∘ σ` is an `ℓ`-adic parameter for G. Its equivalence class depends only on those of ρ
  and σ, and `(ρ′ ∘ ρ)_*σ = ρ′_*(ρ_*σ)`.
- If σ and ρ are unramified at v then so is `ρ_*σ`, for all v at which `I_v` acts trivially on Ĥ and Ĝ, and
  `ι(c_v(ρ_*σ)) = ρ_v(ι(c_v(σ)))`.
- If σ is semisimple, so is `ρ_*σ`.
- Let π and Π be irreducible admissible representations of `H(𝔸)` and `G(𝔸)`, and suppose that π matches σ.
  Then Π is a weak lift of π along ρ if and only if Π matches `ρ_*σ`.

Proof route. For the second item, let `su` be the factorization of `σ(Frob_v)`. Then `ι^{−1}ρ` maps u to a
unipotent element of `Ĝ(ℚ̄_ℓ)` and s to a semisimple element, because ρ is admissible, and the images
commute. For the third, choose M such that `W_M` acts trivially on Ĥ and Ĝ, and let B be the Zariski
closure in `(Ĥ ⋊ Gal(M/F)) × (Ĝ ⋊ Gal(M/F))` of the set of pairs `(σ(w), (ι^{−1}ρ)(1, w))`.

- The first projection of B is `A_M(σ)`, whose identity component is reductive.
- The image of `w ↦ (ι^{−1}ρ)(1, w)` is an extension of a cyclic group, generated by a semisimple element, by
  a finite group, by §1.4. So the second projection of B has a torus as identity component.
- The unipotent radical of the identity component of B maps trivially to both factors, so it is trivial.
- `((h, w), (g, w)) ↦ (f(h)g, w)` is a homomorphism on B, by the compatibility identity in the definition of
  an L-homomorphism, and it maps B onto `A_M(ρ_*σ)`. Quotients of reductive groups are reductive.

*Needs:* §§1.4, 3.2, 3.3, 4.1, 4.2, 4.3 and 4.4; ReductiveGroups §4.1 (Jordan decomposition);
ReductiveGroupsPartII RG2.5.4.

**Checks.**

- For `ρ(z, w) = (diag(z, z), w)` from `GL₁` to `GL₂`, `ρ_*χ = χ ⊕ χ`.
- Take H trivial, so that ρ is a cocycle `W_F → Ĝ(ℂ)`. The trivial representation matches the unique
  parameter σ for H, and a weak lift of it along ρ is a representation that matches `ι^{−1} ∘ ρ`.
- Admissibility of ρ is needed for semisimplicity. For H trivial and the nonadmissible ρ of §1.4, `ρ_*σ` is
  the unipotent parameter of §4.1.

### 4.6 Comparison with excursion operators

GlobalShtukasAndFunctionFieldLanglands §5.10 decomposes a space of cusp forms into parts `H_σ`, indexed by
Galois parameters σ. At a good place, a spherical Hecke operator attached to a representation V of the local
L-group acts on `H_σ` by the trace of `σ(Frob_v)` on V. This section proves that the representations occurring
in `H_σ` match σ.

Use the hypotheses and notation of that section. Let 𝒢 be a connected parahoric model of G over the smooth
projective curve C with function field F, reductive over a nonempty open U; let N be a level and Ξ a central
lattice. Let F̃ be the fixed field of the kernel of the pinned action of `Γ_F` on the based root datum of G.
It is the smallest extension of F through which the action on Ĝ factors, and it is unramified over U. For a
place v in `U ∖ |N|`, let `Q_v` be the decomposition group of v in `Gal(F̃/F)`, which is cyclic and
generated by the image of `Frob_v`, and let `^LG_v = Ĝ ⋊ Q_v`. In statements about v, "spherical" and
`c_v(π)` refer to the reductive model `(S, 𝒢)` obtained by restricting 𝒢 to `C ∖ S`, for a finite nonempty
set S that contains `C ∖ U` and not v. They depend only on `𝒢(O_v)`, and not on S. For a finite-dimensional
algebraic representation V of `^LG_v` over `ℚ̄_ℓ`, let `h_{V,v}` be the spherical function of §1.12 there.
Its definition uses a square root of q in `ℚ̄_ℓ`, which is here `ι^{−1}(q^{1/2})`. A complex-valued
spherical function h acts on the vectors of `π_v` fixed by `𝒢(O_v)` by `∫ h(g)π_v(g) dg`, where `𝒢(O_v)` has
volume 1. Correspondingly, spherical functions act on cusp forms by `(T_h f)(g) = ∫ h(x) f(gx) dx`, as in
FunctionFieldArithmetic §6.6. Prove the following.

- *Action on a spherical vector.* Let π be an irreducible admissible representation of `G(𝔸)` such that `π_v`
  has a nonzero vector fixed by `𝒢(O_v)`. Then `ι(h_{V,v})` acts on the line of such vectors by the trace of
  `c_v(π)` on the complex representation `ιV`.
- *Criterion.* Let moreover σ be an `ℓ`-adic parameter unramified at v. Then `c_v(π) = ι(c_v(σ))` if and only
  if, for every V, `ι(h_{V,v})` acts on this line by `ι(Tr(σ(Frob_v) | V))`.
- *Inflation.* Let `σ : Γ_F → Ĝ(ℚ̄_ℓ) ⋊ Gal(F̃/F)` be one of the parameters of §5.10 there, and let `b(γ)`
  be the component of `σ(γ)` in Ĝ. Then `σ_W : w ↦ (b(w), w)` is a semisimple `ℓ`-adic parameter for G.
- *Matching.* Let π be an irreducible admissible representation of `G(𝔸)` with nonzero invariants under the
  level subgroup `K_N` of N. If the module `ι^{−1}(π^{K_N})` over the Hecke algebra of level `K_N` is
  isomorphic to a subquotient of `H_σ`, then π matches `σ_W`.
- *Stronger relations.* Two relations in GlobalShtukasAndFunctionFieldLanglandsPartII imply matching. Here the
  square root of q fixed there is taken to be the one that corresponds to the positive square root in ℂ. If a
  cuspidal representation belongs to σ in the sense of §2.1 there, then its transport to ℂ by ι matches
  `σ_W`. Let σ be a compatible global parameter of a discrete representation π over `ℚ̄`, in the sense of
  §7.3 there, for embeddings of `ℚ̄` in ℂ and `ℚ̄_ℓ` that are compatible with ι. Then the transport of π to
  ℂ matches the parameter `w ↦ (b(w), w)`, where b is the component of σ in Ĝ.

Proof routes.

- *Action.* Let `π_v` be a constituent of `i(μ)`. By SmoothRepresentationsOfLocalGroups SR.4.2, a spherical
  function acts on the fixed line by the value at `t_μ` of its Satake transform. For `ι(h_{V,v})` this is the
  trace of `t_μ ⋊ Frob_v` on `ιV`, and `t_μ ⋊ Frob_v` lies in `c_v(π)` by §3.1. So no contragredient enters.
- *Criterion.* The unipotent part of `σ(Frob_v)` commutes with the semisimple part, so it does not change the
  trace. The characters of all V span the invariant regular functions on the coset `Ĝ ⋊ Frob_v`, by §1.12
  there, and these separate semisimple classes.
- *Inflation.* As `W_F` is dense in `Γ_F`, the two images have the same Zariski closure.
- *Matching.* Fix one set S as above, without the condition on v. Every place v outside `S ∪ |N|` is
  spherical for π, and σ is unramified there. The operators `h_{V,v}` act
  on `H_σ`, and so on its subquotients, by the scalars in the criterion.
- *Stronger relations.* A representation belonging to σ has invariants that embed in `H_σ`. A compatible
  parameter satisfies the condition of §4.4 at every place outside a finite set, by definition.

Which representations occur in some `H_σ` is not discussed here.

*Needs:* §§1.1, 2.4, 2.5, 3.1, 4.1, 4.2, 4.3 and 4.4; GlobalShtukasAndFunctionFieldLanglands §1.12 (normalized
spherical functions) and §5.10 (the decomposition for a general group);
GlobalShtukasAndFunctionFieldLanglandsPartII §2.1 (cuspidal representations belonging to a parameter) and
§7.3 (compatible global parameters); FunctionFieldArithmetic §6.6 (the action of spherical functions);
SmoothRepresentationsOfLocalGroups
SR.4.1 (invariant functions on the Frobenius component) and SR.4.2 (the action on a spherical vector).

**Checks.**

- For `G = GL₁` and V the standard character, `h_{V,v}` is the indicator function of `ϖ_v O_v^×`, and acts on a
  Hecke character χ by `χ_v(ϖ_v)`. The criterion becomes `χ_v(ϖ_v) = ι(σ(Frob_v))`, as in §4.4.
- For `G = GL₂` and V the standard representation, `ι(h_{V,v})` is `q_v^{−1/2}` times the indicator function
  of `K_v diag(ϖ_v, 1) K_v`, where `K_v = GL₂(O_v)`. This double coset consists of `q_v + 1` left cosets of
  `K_v`. So the operator acts on the trivial representation by `q_v^{1/2} + q_v^{−1/2}`, the trace of the
  class in §3.1.
- Representations of `^LG_v`, and not only of `Ĝ ⋊ Gal(F̃/F)`, are needed. In the last Check of
  GlobalShtukasAndFunctionFieldLanglands §1.12, G is a product of two norm-one tori, and characters of the
  larger group do not distinguish the classes with coordinates z and `z^{−1}` at v.
- F̃ cannot be replaced by an arbitrary larger extension. For split `GL₁` over `F = 𝔽₃(t)`, with its constant
  model, U the projective line and N empty, `F̃ = F`. The trivial action also factors through `Gal(F(√t)/F)`,
  but `F(√t)` is ramified at 0 and ∞, where `Frob_v` has no well-defined image in this group.
- The choice of square root matters. For `GL₂`, using `−ι^{−1}(q^{1/2})` would multiply the function
  attached to the standard representation by `(−1)^{d_v}`.

### Examples

For the trivial group there is one parameter and one representation, and they match. For a torus every
parameter is semisimple.

### Dependencies

Each section states its own needs.

## Downstream consumers

The conjectures and theorems of the subject can be stated directly with §§3.3, 4.1 and 4.4. For orientation
only, and not as targets:

- *functoriality* along ρ, for G quasi-split, says that every automorphic representation of `H(𝔸)` has an
  automorphic weak lift along ρ;
- *reciprocity* has two halves: every automorphic representation of `G(𝔸)` matches a semisimple `ℓ`-adic
  parameter; and, for G quasi-split, every semisimple `ℓ`-adic parameter matches an automorphic
  representation.

By §4.5, the first half for H and the second half for G imply functoriality along ρ. Such statements should
not ask for a cuspidal weak lift.

Three roadmaps prove cases of reciprocity, and can state them with these definitions.
GlobalShtukasAndFunctionFieldLanglands §§5.9–5.10 attaches Galois parameters to spaces of cusp forms on a
connected reductive group, and §4.6 is the comparison with matching.
GlobalShtukasAndFunctionFieldLanglandsPartII §§2.1–2.2 and 7.3 studies the resulting relation for
cuspidal representations and stronger relations for discrete ones, with algebraic Satake parameters.
AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 proves the correspondence for `GL_r`, for cuspidal
representations with central character of finite order. The form of matching for `GL_n` in §4.4, by
characteristic polynomials, is meant for comparison with it.

Layer 2 is available to any roadmap that needs automorphic representations of a general reductive group
over a function field.

## Scope and ownership

This roadmap owns:

- the properties of the global Weil group of a function field, its local Weil maps, its maps to the Weil
  groups of open curves, and its abelianization;
- the finiteness and almost-everywhere unramifiedness of complex L-homomorphisms over it;
- automorphic forms and automorphic representations of connected reductive groups over function fields,
  their characterizations, their moderate growth, and the independence of their local components from the
  reductive model;
- the relation of being a weak lift along a complex L-homomorphism, and its formal properties;
- `ℓ`-adic parameters of the global Weil group, their semisimplification and Frobenius classes, their
  transport to complex coefficients, and the relation of matching;
- the comparison of matching with the action of spherical Hecke operators on the parts of the space of cusp
  forms labelled by Galois parameters. Matching is the general relation: it is defined for every irreducible
  admissible representation, every connected reductive group and every `ℓ`-adic parameter, and concerns almost
  all places.

It leaves to other roadmaps:

- the definition of the Weil group of a connected scheme over a finite field: DeligneWeightsAndPurity §5.1;
- Flath's theorem: AutomorphicSpectralTheory §0.50;
- functoriality over number fields: ModularityAndLanglandsExtensions §§5.2 and 5.12;
- L-groups and L-homomorphisms over a general field and general coefficients: ReductiveGroupsPartII RG2.5;
- Weil parameters of local fields and Galois parameters of global fields, with general coefficients:
  LanglandsParametersAndPacketsDictionary §3.3;
- complete reducibility and semisimplification for subgroups of reductive groups:
  LanglandsParameterStacks §§2.3, 2.4 and 2.16;
- adelic points, automorphic functions at a fixed level, constant terms and the finiteness of cusp forms:
  FunctionFieldArithmetic Layer 6;
- Eisenstein series: FunctionFieldArithmetic Layer 7;
- the Frobenius–Weil group of a product of curves, excursion operators, and the passage from cuspidal
  automorphic forms to `ℓ`-adic parameters: GlobalShtukasAndFunctionFieldLanglands;
- the relation of belonging to a parameter, which records an embedding in a part of the space of cusp forms;
  the algebraicity of Satake parameters; compatible global parameters of discrete representations, at all places
  outside a given set; and the theory of elliptic parameters:
  GlobalShtukasAndFunctionFieldLanglandsPartII §§2.1, 2.2, 6.1 and 7.3.

The following are not targets: any statement or case of functoriality or reciprocity beyond those in
§§3.4, 4.4, 4.5 and 4.6; the determination of a semisimple parameter by its Frobenius classes; local
functoriality and compatibility at every place; Arthur parameters and multiplicities; and the
characterization of all automorphic representations as constituents of representations induced from
cuspidal ones.

## Exact supplier contracts

### From AlgebraicCurves §§0.2, 0.5, 6.1, 7.1, 7.2 and 8.1

Constant fields (§0.2), weak approximation (§0.5), extensions of places (§6.1), the different and the finiteness
of ramification (§§7.1–7.2), and constant field extensions (§8.1).

### From ArithmeticGaloisDuality §R02.3.2

Ideles, idele classes and the degree over a function field; the compactness of degree-zero idele classes; the
Galois group of the maximal extension unramified outside a finite nonempty set of places;
and the class formation with its reciprocity map and local compatibility.

### From AutomorphicFormsOnReductiveGroups §3.4

Restricted tensor products of vector spaces and of idempotented algebras, and the factorization of
finite-dimensional simple modules over a tensor product. These are algebraic, and are used for the
nonarchimedean Hecke algebras only.

### From AutomorphicSpectralTheory §0.50

Flath's theorem for irreducible admissible representations of `G(𝔸)` over a function field, with the
uniqueness of the local factors.

### From ClassFieldTheory §§7.1 and 9.1

Local reciprocity, normalized by arithmetic Frobenius; and the local Weil group of a nonarchimedean local
field of any characteristic.

### From DeligneWeightsAndPurity §5.1

The Weil group of a connected scheme over a finite field, with its topology and geometric degree.

### From FunctionFieldArithmetic §§6.1–6.4, 6.6, 6.11 and 7.7

Adelic points and their restricted product description; automorphic function modules, constant terms, on
these modules and on all smooth functions, reduction theory, cusp forms and their finiteness; the action of
spherical functions; and Eisenstein constituents for `GL₂` in odd characteristic, used only in a Check.

### From GL2AutomorphicRepresentationsAndTransfer §R16.2.14

Irreducibility of principal series of `GL₂` over a local field of positive characteristic, used only in Checks.

### From GlobalShtukasAndFunctionFieldLanglands §§1.12 and 5.10

Normalized spherical functions attached to representations of the local L-group; and the decomposition of
cusp forms of a given level by semisimple Galois parameters, for a general connected reductive group, with
the action of the spherical functions on each part. Used only in §4.6.

### From GlobalShtukasAndFunctionFieldLanglandsPartII §§2.1 and 7.3

The relation between cuspidal representations and the parameters to which they belong, and compatible global
parameters of discrete representations. Used only in §4.6.

### From LanglandsParameterStacks §§2.3, 2.4 and 2.16

Complete reducibility for subgroups of reductive groups with several components; closed orbits of tuples and
semisimplification by projection to an R-Levi subgroup; and the criterion for complete reducibility in
characteristic zero.

### From ReductiveGroups §§4.1, 4.2, 6.1, 7.3, 9D.4 and 9D.6

The Jordan decomposition and its compatibility with homomorphisms and change of field; groups of
multiplicative type; connected reductive groups; parabolic subgroups and their Levi decompositions;
reductive group schemes over a base and their finite presentation.

### From ReductiveGroupsPartII RG2.1.2, RG2.3.1, RG2.4.4, RG2.5.1, RG2.5.2 and RG2.5.4

Derived groups of relative rank one and their simply connected covers; reductive models over the integers of
a local field; the Iwasawa decomposition for an arbitrary parabolic subgroup; the local Kneser–Tits theorem
and the perfectness of the groups it concerns; the pinned dual
group with its Galois action; the L-group for any group mapping to the Galois group; and L-homomorphisms
over any Hausdorff topological field, with their admissibility, inflation, pull-back and action on
semisimple elements.

### From SmoothRepresentationsOfLocalGroups SR.0, SR.1, SR.2.2, SR.2.3, SR.3.1, SR.3.2, SR.4.1 and SR.4.2

Smooth and admissible representations of locally profinite groups; Hecke algebras and their modules; Jacquet
modules and their invariants; unramified characters; the Bernstein centre; the Satake isomorphism; and
spherical parameters, normalized by arithmetic Frobenius. All are stated for local fields of either
characteristic.

### From Tau Ceti and Mathlib

Tau Ceti: `ContinuousMonoidHom.isOpen_ker_of_compactSpace_of_totallyDisconnectedSpace`, and the local Weil
group `TauCeti.ClassFieldTheory.WeilGroup` with `TauCeti.ClassFieldTheory.weilToAbsolute` and
`TauCeti.ClassFieldTheory.weilDegree`, whose degree is normalized by arithmetic Frobenius. Mathlib:
`Field.absoluteGaloisGroup`, `Field.absoluteGaloisGroup.mapOfAlgebra`, `IsKrasner.krasner`, `PadicAlgCl` and
`IsAlgClosed.ringEquiv_of_equiv_of_charZero`.

## References

- [Arthur] J. Arthur, *The principle of functoriality*, Bull. Amer. Math. Soc. 40 (2003), 39–53.
- [Borel] A. Borel, *Automorphic L-functions*, in *Automorphic forms, representations and L-functions*,
  Proc. Sympos. Pure Math. 33, part 2 (1979), 27–61.
- [Borel–Jacquet] A. Borel and H. Jacquet, *Automorphic forms and automorphic representations*, in
  *Automorphic forms, representations and L-functions*, Proc. Sympos. Pure Math. 33, part 1 (1979), 189–202.
- [Mœglin–Waldspurger] C. Mœglin and J.-L. Waldspurger, *Spectral decomposition and Eisenstein series*,
  Cambridge Tracts in Mathematics 113, Cambridge University Press, 1995.

[Arthur]: #references
[Borel]: #references
[Borel–Jacquet]: #references
[Mœglin–Waldspurger]: #references
