# Roadmap: diophantine approximation and transcendence

**Summary.** How well can an algebraic number be approximated by rational numbers? Which values of the exponential function are transcendental, and how small can a nonzero linear form in logarithms of algebraic numbers be? This roadmap develops the classical answers and applies them to Diophantine equations. Conjectures are never assumed: Schanuel's and Littlewood's conjectures enter only as explicit hypotheses.

The basic objects are heights, which measure the arithmetic size of algebraic numbers, polynomials and subspaces. The absolute height H(α) of an algebraic number of degree d is the d-th root of its Mahler measure: the leading coefficient of its primitive integer minimal polynomial times the product of max(1, |z|) over the complex roots z of that polynomial. For a rational p/q in lowest terms it is max(|p|, q). Only finitely many algebraic numbers have bounded degree and bounded height.

The first main theorem is Roth's: for a real algebraic number α and every κ > 2, only finitely many rationals ξ satisfy |ξ − α| ≤ H(ξ)^(−κ). Its proof builds an integer polynomial in many variables vanishing to high order at (α, …, α), and Roth's lemma bounds its order of vanishing at points with rational coordinates of rapidly increasing height. For example, `Σ_{k≥1} b^(−3^k)` is transcendental for every integer b ≥ 2, because its partial sums approximate it too well.

Schmidt's Subspace theorem extends this to several linear forms. Let n ≥ 2 and let L₁, …, Lₙ be linearly independent linear forms in n variables with algebraic coefficients. For all C, δ > 0, the nonzero integer points x with |L₁(x)⋯Lₙ(x)| ≤ C‖x‖^(−δ) lie in finitely many proper subspaces of ℚⁿ. The roadmap also proves Schlickewei's p-adic version, and the absolute quantitative version of Evertse and Ferretti, which explicitly bounds the number of subspaces needed for solutions of large height. This part also contains the theorem of Evertse, Schlickewei and Schmidt: over a field K of characteristic zero, an equation a₁x₁ + ⋯ + aₙxₙ = 1 with nonzero coefficients has at most exp((6n)^(3n)(r + 1)) solutions with no vanishing subsum in any subgroup of (K^×)ⁿ of rank at most r.

Transcendence begins with the Lindemann–Weierstrass and Gelfond–Schneider theorems. Baker's theorem says that if logarithms λ₁, …, λₙ of algebraic numbers are linearly independent over ℚ, then 1, λ₁, …, λₙ are linearly independent over the algebraic numbers. Baker's lower bound fixes the λᵢ and a degree bound D, and gives an effectively computable C > 0 such that a nonzero form γ + β₁λ₁ + ⋯ + βₙλₙ, with algebraic coefficients of degree at most D and absolute height at most B, has absolute value at least (eB)^(−C). Matveev's theorem makes this explicit for forms b₁λ₁ + ⋯ + bₙλₙ with integer coefficients.

These bounds make Diophantine equations effectively solvable. For integers b ≠ 0 and n ≥ 2 and f ∈ ℤ[X] without multiple zeros, of degree at least 3 if n = 2 and at least 2 otherwise, the integer solutions of b yⁿ = f(x) are finite in number and explicitly bounded.

The last part studies values of functions satisfying differential or functional equations. An E-function, such as e^z, is a series Σ aₙzⁿ/n! with algebraic coefficients that satisfies a linear differential equation over ℚ̄(z), the conjugates and common denominators of its coefficients growing at most geometrically. The Siegel–Shidlovskii theorem says: if E-functions f₁, …, fₙ satisfy a system T f′ = M f, with T a polynomial and M a polynomial matrix, both with algebraic coefficients, and ξ is algebraic with ξ·T(ξ) ≠ 0, then the values fᵢ(ξ) have the same transcendence degree over ℚ as the functions fᵢ over ℂ(z). Nesterenko's theorem on modular values gives the algebraic independence of π and e^π.

The roadmap rests on Mathlib's number fields, heights and power series, and on Tau Ceti's geometry of numbers. It takes places and the product formula from GlobalNumberFields, and contour integral estimates for Gelfond–Schneider from ContourIntegration. The SubspaceTheorem and HeightsAndUnits roadmaps use its heights. Several headline results, Roth's theorem among them, are already proved in Tau Ceti.

The paragraphs above follow the six layers in order, from heights in Layer 0 to special functions and Ax–Schanuel in Layer 5.

## How to read the build

Layer 0 fixes heights and approximation; Layer 1 proves Roth by auxiliary polynomials. Layer 2 builds jets and homogenization before its quantitative Subspace applications and recurrence bounds. Layer 3 develops transcendence and logarithmic estimates; Layer 4 uses them for equations. Layer 5 develops arithmetic differential equations, specialisation and functional transcendence. Local prerequisites name earlier constructions in the subsection; §§2.9 and 2.4 consume the product theorem of §2.8. `Suggested.lean` is the acceptance test: it states the headline theorems of the layers against the pinned Mathlib and Tau Ceti, with the few definitions those statements need, and pins by `#check` the headline theorems that the pinned Tau Ceti already proves. The constructions, complete APIs and Checks below are equally part of the roadmap.

## Conventions

Algebraic-number fields have characteristic zero. F_x is the primitive integer minimal polynomial with positive leading coefficient a₀ and degree d; its transcendental junk value is 1. H_naive is its largest coefficient modulus, M its Mahler measure, and house the largest conjugate modulus (junk value 0). Integrality and denominator claims assume algebraicity. Absolute scalar heights are `NumberField.absMulHeight₁`, `absLogHeight₁`; relative heights are `Height.mulHeight`, `mulHeight₁`, `logHeight`, `logHeight₁`. Thus M=H_abs^d and H_K=H_abs^[K:ℚ]. Coefficient heights are projective; constants have logarithmic height zero. Relative sup heights of coefficients, entries and Plücker points use Height.AdmissibleAbsValues; their logarithms are the logarithms of the multiplicative heights. The subspace’s relative Euclidean height and subspaceHeight differ by the [K:ℚ]-th root, including the zero subspace. Plücker coordinates use Set.powersetCard and the standard exterior-power basis; changing the coordinate order only permutes and signs them.

Real-lattice minima are Tau Ceti’s `ZLattice.successiveMin` on Mathlib’s ConvexBody carrier, with zero in the interior of the body and central symmetry for Minkowski’s bounds. The index i : Fin d means the (i+1)-st minimum; outside those hypotheses the minimum takes the junk value 0. Minkowski’s bounds hold for every additive Haar measure μ, with body volume and covolume taken for the same μ, so changing μ rescales both by the same factor; the default is `volume`. No second minima carrier is introduced.

Coordinate norms are sup norms. Infinite-place values are |σ_v(x)|^(mult(v)/[K:ℚ]), with mult 1 or 2; finite values are ideal-normalized moduli to power 1/[K:ℚ]. The product on K× is 1. Extension weights multiply by [L_w:K_v]/[L:K]. Absolute twisted heights on ℚ̄ give zero at zero; their Euclidean variant satisfies N^(−1/2)H₂≤H≤H₂ on nonzero N-tuples. `rationalSuccessiveInfimum` and `rationalInfimumSpace` use K-points; their absolute analogues are separate targets.

Divided derivatives use binomial coefficients; ordinary order k contributes k!. Wronskian rows are derivative orders, columns functions, starting at zero; the empty determinant is 1. Weighted index is the infimum of nonzero Taylor-coefficient weights, ∞ at zero. Zero weights use extended nonnegative division; finiteness needs positive weights. Native binary homogenization uses coordinate 0 affine, 1 homogenizing. Logarithms carry chosen branches, principal only when specified. ord_p(p)=1; ramification and residue degree remain separate. E-series use a_n/n!, G-series a_n. Conjectures are hypotheses.

## Layer 0: heights and approximation exponents

### 0.0 Geometric estimates on the library lattice carriers

For a discrete full ℤ-lattice Λ in a d-dimensional real normed space and a ConvexBody B with zero in its interior, use Tau Ceti's real minima `ZLattice.successiveMin` Λ B i, i : Fin d (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`). The i-th minimum is the least t≥0 for which t•B contains i+1 linearly independent lattice vectors (`ZLattice.successiveMin_isLeast`), and a basis of the ambient space consisting of lattice vectors attains all minima at once in gauge (`ZLattice.exists_basis_gauge_eq_successiveMin`). Outside these hypotheses the minimum takes the junk value 0. A compact convex set with zero in its interior is packaged as this body; central symmetry is imposed where the product theorem needs it. (E19, ch. 2, §2.3, Lem. 2.8, pp. 23–24.)

**Checks.**

- For ℤ^d and B=[−1,1]^d, each minimum is 1.
- For ℤ² and B=[−2,2]×[−1,1], the minima in index order are 1/2 and 1.
- The zero-dimensional space has an empty family of minima and empty product 1.
- For the unit square scaled by 2, the minima halve; a definition that scales the lattice instead gives the opposite normalization.

Minkowski's second theorem: for a discrete full lattice Λ, an additive Haar measure μ and a centrally symmetric ConvexBody B, Tau Ceti's `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` gives μ(B)∏ᵢλᵢ≤2^d covol_μ(Λ), and, with zero in the interior of B, `ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measure` gives 2^d covol_μ(Λ)/d!≤μ(B)∏ᵢλᵢ (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`). Body volume and covolume use the same μ, so a common change of Haar normalization preserves both bounds. The zero-dimensional body has volume and covolume 1 and the product is empty. (E19, ch. 2, Thm. 2.9, pp. 24–27.)

**Checks.**

- For ℤ^d and B=[−1,1]^d the volume is 2^d and every minimum is 1, so the upper bound is an equality.
- For ℤ^d and the cross-polytope Σ|x_i|≤1 the volume is 2^d/d! and every minimum is 1, so the lower bound is an equality.
- For ℤ² and B=[−4,4]×[−1,1] the minima are 1/4 and 1 and volume(B)∏λ_i=4=2²; replacing ∏λ_i by λ_1² gives 1, below the lower bound 2, so the product of all minima is essential.

Minkowski's linear forms theorem is Tau Ceti's `Matrix.exists_ne_zero_int_abs_sum_mul_le` (`TauCeti/NumberTheory/GeometryOfNumbers/LinearForms.lean`): for a nonempty finite index type, an invertible real square matrix A and nonnegative bounds bᵢ with ∏ᵢbᵢ≥|det A|, some nonzero integer vector z has |(Az)ᵢ|≤bᵢ for every i. The inequalities include the determinant-equality boundary, and ∏ᵢbᵢ≥|det A|>0 forces every bᵢ>0. (E19, ch. 2, Cor. 2.6, p. 20, states it with the strict inequality ∏ᵢbᵢ>|det A|; the closed form is the compact case of Minkowski's convex-body theorem, Mathlib's `MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_le_measure`, applied to the compact box {x : |(Ax)ᵢ|≤bᵢ}.)

For a finite family vᵢ in a real or complex inner-product space, Tau Ceti's `Matrix.det_gram_le_prod_norm_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`) gives det Gram(v)≤∏ᵢ‖vᵢ‖², in the order of `ComplexOrder` for complex scalars, so the Gram determinant is real; `Matrix.posSemidef_gram` and `Matrix.PosSemidef.det_nonneg` give its nonnegativity. Dependent and empty families are included, with determinant and product 1 in the empty case. (E19, ch. 2, Exercise 2.11, p. 31, and its Gram–Schmidt argument; the complex statement follows by the same Hermitian orthogonalization.)

**Checks.**

- The standard basis gives determinant, Gram determinant and norm products all equal to 1.
- A repeated vector gives determinant zero, including the complex pair (1,i) in ℂ as a one-dimensional complex space.
- The real rows (1,0),(1,1) give determinant 1 and product √2; the Gram determinant is 1 and the squared-norm product 2.

These estimates precede §§0.3–0.4 and §2.5.

*Needs:* the Tau Ceti declarations above, on Mathlib's discrete submodules, ConvexBody, covolume and Gram carriers, and Mathlib's first convex-body theorem.

### 0.1 Primitive polynomials and coefficient height

For a characteristic-zero field F, `primitiveMinpoly x` is Tau Ceti's `TauCeti.primitiveMinpoly` (`TauCeti/FieldTheory/Minpoly/Primitive.lean`): it clears denominators in minpoly ℚ x and takes the primitive integer multiple Fₓ with positive leading coefficient a₀; for transcendental x, Fₓ=1. For algebraic x this is the unique primitive, positive-leading-coefficient polynomial proportional to minpoly ℚ x. (E19, ch. 3, §3.1, p. 41; E19, ch. 6, §6.1, Thm. 6.1, p. 108; E19, ch. 3, Lem. 3.7, pp. 42-43.)

Its API includes `aeval_primitiveMinpoly`: For algebraic x, F_x(x)=0; `isPrimitive_primitiveMinpoly`: F_x is primitive; `leadingCoeff_primitiveMinpoly_pos`: The leading coefficient a₀ of F_x is positive; `irreducible_primitiveMinpoly`: For algebraic x, F_x is irreducible in ℤ[X]; `natDegree_primitiveMinpoly`: deg F_x=deg minpoly ℚ x; `primitiveMinpoly_dvd_iff`: For algebraic x and P∈ℤ[X]: F_x∣P in ℤ[X]↔P(x)=0; A primitive irreducible P∈ℤ[X] with positive leading coefficient and P(x)=0 equals F_x; `primitiveMinpoly_eq_minpoly_int`: For x integral over ℤ, F_x=minpoly ℤ x; `primitiveMinpoly_ratCast`: F_(p/q)=qX − p for q∈ℚ written in lowest terms (den q)X − num q; `primitiveMinpoly_map`: Characteristic-zero field embeddings preserve F_x; `primitiveMinpoly_eq_of_minpoly_eq`: If minpoly ℚ x=minpoly ℚ y (x, y possibly in different fields) then F_x=F_y; hence conjugates share F; `primitiveMinpoly_of_not_isAlgebraic`: F_x=1 for x transcendental over ℚ; `isIntegral_leadingCoeff_primitiveMinpoly_smul`: For x algebraic over ℚ, a₀·x is integral over ℤ (Evertse Lemma 3.7). Transcendental junk has leading coefficient 1; `natDenominator_dvd_leadingCoeff_primitiveMinpoly`: For x algebraic over ℚ, Algebra.natDenominator x divides a₀. For transcendental x, denominator 0 cannot divide junk leading coefficient 1.

**Checks.**

- primitiveMinpoly ((2/3 : ℚ) : ℝ)=3X − 2.
- primitiveMinpoly ((1 + 2√3)/5)=25X² − 10X − 11.
- primitiveMinpoly (liouvilleNumber 10)=1.
- primitiveMinpoly (1/2)≠minpoly ℤ (1/2): the integral minimal polynomial is 0 at a non-integral element, so it is the wrong definition.
- primitiveMinpoly √2=minpoly ℤ √2 (= X² − 2).
- For x=liouvilleNumber 10, ¬ IsIntegral ℤ x and Algebra.natDenominator x=0, whereas F_x.leadingCoeff=1.

`naiveHeight x` is Tau Ceti's `TauCeti.naiveHeight` (`TauCeti/NumberTheory/Height/Naive.lean`), the coefficient sup norm H(x)=maxᵢ|[Xⁱ]Fₓ|. This is a real-valued function on every characteristic-zero field, with H(x)=1 for transcendental x. (E19, ch. 3, §3.1, p. 41; E19, ch. 3, Exercise 3.1, p. 41; Bugeaud, §2, Def. 2.1, p. 4.)

Its API includes `naiveHeight_eq_iSup`: H(x)=sup_i |coeff_i F_x|; `one_le_naiveHeight`: 1≤H(x); `naiveHeight_inv`: H(x⁻¹)=H(x) (Evertse Exercise 3.1(i)); `naiveHeight_map`: H(f x)=H(x) for a ring homomorphism f of characteristic-zero fields; `naiveHeight_eq_of_minpoly_eq`: Conjugates (equal minimal polynomials) have equal naive height; `inv_naiveHeight_add_one_le_norm`: (H(x) + 1)⁻¹≤|x| for nonzero algebraic x∈ℂ (Evertse Exercise 3.1(ii)); `norm_le_naiveHeight_add_one`: |x|≤H(x) + 1 for algebraic x∈ℂ (Evertse Exercise 3.1(ii)); `natDenominator_le_naiveHeight`: den(x)≤H(x) for algebraic x; `naiveHeight_intCast`: H(n)=max(|n|, 1) for n∈ℤ.

**Checks.**

- naiveHeight ((1 + 2√3)/5)=25.
- naiveHeight 0=1.
- naiveHeight √2=2.
- naiveHeight √2≠absMulHeight₁ √2 (2 versus √2): the naive height is not the Weil height.
- naiveHeight (2/3)=mulHeight₁ (2/3 : ℚ) (= 3).

For q=p/r in lowest terms, r>0, H(q)=max(|p|,r)=Height.mulHeight₁ q, independently of the characteristic-zero field containing q; these are Tau Ceti's `TauCeti.naiveHeight_ratCast` and `TauCeti.naiveHeight_ratCast_eq_mulHeight₁` (`TauCeti/NumberTheory/Height/Naive.lean`). (E19, ch. 3, §3.1, p. 41; E19, ch. 6, §6.1, p. 107.)

For algebraic x, map Fₓ to ℚ[X] to obtain a₀·minpoly ℚ x. Thus deg Fₓ=deg x and, in any splitting field, Fₓ=a₀∏ᵢ(X−x⁽ⁱ⁾); in characteristic zero the conjugates are distinct. (E19, ch. 3, §3.1, p. 41; E19, ch. 6, Thm. 6.1, p. 108.)

Use `IsLocalization`: `integerNormalization`, `integerNormalization_aeval_eq_zero`; `Polynomial`: `primPart`, `isPrimitive_primPart`, `IsPrimitive`, `supNorm`, `C_leadingCoeff_mul_prod_multiset_X_sub_C`; `dvd_iff_map_cast_dvd_map_cast`, `irreducible_iff_irreducible_map_cast`; `minpoly`: `dvd`, `irreducible`; `isIntegral_leadingCoeff_smul`, `transcendental_liouvilleNumber`; `Algebra`: `natDenominator`, `natDenominator_dvd_iff`; `Polynomial.IsRoot.norm_lt_cauchyBound`; `Rat.mulHeight₁_eq_max`.

### 0.2 Mahler measure, house and absolute height

`mahlerMeasure x` is Tau Ceti's `TauCeti.mahlerMeasure` (`TauCeti/NumberTheory/Height/MahlerMeasure.lean`), the polynomial Mahler measure of Fₓ over ℂ. For algebraic x of degree d, M(x)=a₀∏ᵢmax(1,|x⁽ⁱ⁾|), including the leading coefficient. Set M(x)=1 for transcendental x. (E19, ch. 6, §6.1, Thm. 6.1, p. 108; E19, ch. 6, Thm. 6.1, p. 109; Smyth, §1, formula (2), p. 322.)

Its API includes `mahlerMeasure_eq_leadingCoeff_mul_prod`: M(x)=a₀ · ∏ over the complex roots z of minpoly ℚ x of max(1, |z|); `one_le_mahlerMeasure`: 1≤M(x); `leadingCoeff_le_mahlerMeasure`: a₀≤M(x); `mahlerMeasure_ratCast`: M(p/q)=max(|p|, q) for p/q in lowest terms; `mahlerMeasure_inv`: M(x⁻¹)=M(x); `mahlerMeasure_map`: M(f x)=M(x) for ring homomorphisms of characteristic-zero fields; `mahlerMeasure_eq_of_minpoly_eq`: Conjugates have equal Mahler measure; `mahlerMeasure_eq_one_iff`: For algebraic x: M(x)=1↔x=0 or x is a root of unity (Kronecker); `finite_setOf_mahlerMeasure_le`: Finitely many algebraic z∈ℂ of degree≤d with M(z)≤B (Northcott for M).

**Checks.**

- mahlerMeasure (1/2)=2.
- mahlerMeasure √2=2.
- mahlerMeasure φ=φ for the golden ratio φ.
- mahlerMeasure i=1 (a root of unity).
- mahlerMeasure 0=1.
- mahlerMeasure (1/2)≠|N_(ℚ/ℚ)(1/2)|: the Mahler measure keeps the leading coefficient and discards conjugates inside the unit disc.

*Needs:* §0.1.

The field-independent `house x` is Tau Ceti's `TauCeti.house` (`TauCeti/NumberTheory/Height/House.lean`), the largest modulus of a complex root of minpoly ℚ x, with value 0 when x is transcendental. Its distinction from the number-field house is that F need not itself be a number field or have a chosen complex embedding. (E19, ch. 3, §3.4, p. 52; E19, ch. 3, p. 52; E19, ch. 3, Exercise 3.5, Exercise 3.6, p. 58; Smyth, §3, p. 324.)

Its API includes `house_nonneg`: 0≤⌈x⌉; `norm_le_house`: |x|≤⌈x⌉ for algebraic x∈ℂ; `house_map`: ⌈f x⌉=⌈x⌉ for ring homomorphisms of characteristic-zero fields; `house_eq_of_minpoly_eq`: Conjugates have equal house; `house_mul_le`: ⌈xy⌉≤⌈x⌉⌈y⌉ for algebraic x, y∈ℂ; `house_add_le`: ⌈x + y⌉≤⌈x⌉ + ⌈y⌉ for algebraic x, y∈ℂ; `house_pow`: ⌈x^n⌉=⌈x⌉^n for algebraic x∈ℂ; `house_ratCast`: ⌈q⌉=|q| for q∈ℚ; `one_le_house`: 1≤⌈x⌉ for a nonzero algebraic integer (Evertse Lemma 3.6); `house_eq_one_iff`: For a nonzero algebraic integer: ⌈x⌉=1↔x is a root of unity (Kronecker); `house_le_mahlerMeasure`: ⌈x⌉≤M(x) for algebraic integers; `mahlerMeasure_le_leadingCoeff_mul_max_one_house_pow`: M(x)≤a₀ · max(1, ⌈x⌉)^(deg x).

**Checks.**

- house √2=√2.
- house ((1 − √5)/2)=(1 + √5)/2.
- |(1 − √5)/2| < house ((1 − √5)/2): the house is not the absolute value of the given embedding.
- house (0 : ℂ)=0.
- house i=1.
- house (2 : ℚ)=NumberField.house (2 : ℚ).

For x in a number field K, the field-independent house is maxσ|σ(x)|=NumberField.house x; this is Tau Ceti's `TauCeti.house_eq_numberField_house` (`TauCeti/NumberTheory/Height/House.lean`). (E19, ch. 3, p. 52.)

For number fields K⊆L and a commutative-monoid-valued g on InfinitePlace K, prod_infinitePlace_comap_pow_mult is the identity ∏w g(w|K)ᵐʷ=∏v g(v)^(mᵥ[L:K]), equivalently Σw|v mʷ=mᵥ[L:K]; it is Tau Ceti's `NumberField.InfinitePlace.prod_comap_pow_mult` (`TauCeti/NumberTheory/NumberField/InfinitePlace/Mult.lean`). Real places have multiplicity 1 and complex places multiplicity 2. (Wu, §2, Lem. 2.2, p. 3; Yang, p. 4.)

**Checks.**

- For L=ℚ(i) over ℚ the single complex place has multiplicity 2=1·[L:ℚ].
- For L=ℚ(2^(1/3)) over ℚ there are one real and one complex place; their multiplicities add to 3=[L:ℚ], whereas the number of places is 2.
- For L=ℚ(√2) over ℚ two real places lie over the real place, so g(v)=2 gives 4 on both sides.

For a finite tuple x over number fields K⊆L, mulHeight_pow_finrank is the identity Hrel,K(x)^[L:K]=Hrel,L(x), including the zero tuple (both values 1), and mulHeight₁_pow_finrank is its scalar case, applied to (x,1). They are Tau Ceti's `NumberField.mulHeight_algebraMap` and `NumberField.mulHeight₁_algebraMap` (`TauCeti/NumberTheory/Height/NumberField.lean`). (Wu, §2, Lem. 2.5, p. 4; Yang, p. 4.)

**Checks.**

- (2,1) has relative height 2 over ℚ and 4 over ℚ(i); relative height is not invariant under extension.
- (√2,1) has relative height 2 over ℚ(√2) and 4 over ℚ(√2,i).
- The zero tuple has value 1 over every field, consistent with 1^[L:K]=1.

A ring isomorphism of number fields preserves relative tuple height and scalar height (mulHeight_ringEquiv): these are Tau Ceti's `NumberField.mulHeight_ringEquiv` and `NumberField.mulHeight₁_ringEquiv` (same file), the degree-one case of mulHeight_pow_finrank for the algebra structure transported along the isomorphism. (Yang, p. 4.)

**Checks.**

- The automorphism √2↦−√2 of ℚ(√2) sends (1+√2,1) to (1−√2,1); both have relative height 1+√2, although |1+√2| and |1−√2| differ at a fixed real embedding.
- The isomorphism ℚ[X]/(X²−2)≅ℚ(√2) sends (X,1) to (√2,1); both have relative height 2.
- A rational tuple keeps its height in every isomorphic copy of K, since e fixes ℚ.

For x∈K with K a number field of degree D, absMulHeight₁_eq is the identity Habs(x)=Hrel,K(x)^(1/D), identifying the native definition through ℚ(x) with computation in K; it is Tau Ceti's `NumberField.absMulHeight₁_eq_rpow` (same file). (Wu, §2, Def. 2.7, p. 4; Smyth, §1, p. 323.)

**Checks.**

- For √2 the relative height is 2 in ℚ(√2) and 4 in ℚ(√2,i); both give Habs(√2)=√2, while omitting the degree root gives 2.
- For x=2/3 in ℚ, Habs(x)=Hrel,ℚ(x)=3; in ℚ(i) the relative height is 9 and the square root is again 3.
- Habs(0)=1, the height of the pair (0,1).

Equal rational minimal polynomials give equal absolute heights in any characteristic-zero fields, Tau Ceti's `NumberField.absMulHeight₁_eq_of_minpoly_eq` (same file); hence absolute height is invariant under field embeddings (`NumberField.absMulHeight₁_map`), and transcendental elements, whose minimal polynomial is 0, have the junk value 1. (Yang, p. 4; Smyth, §1, p. 323.)

**Checks.**

- √2∈ℝ and −√2∈ℂ have minimal polynomial X²−2 and the same absolute height √2.
- π and e are transcendental, have minimal polynomial 0, and both take the junk value 1.
- 2 and 1/2 have different minimal polynomials but the same absolute height 2; the converse implication fails.

The absolute projective height `absoluteProjectiveTupleHeight x` of a finite tuple x in a characteristic-zero field is Tau Ceti's `TauCeti.absoluteProjectiveTupleHeight` (`TauCeti/NumberTheory/Height/ProjectiveTuple.lean`). If every coordinate is algebraic, it is `Height.mulHeight` of x computed in the number field ℚ(x) generated by the coordinates, raised to 1/[ℚ(x):ℚ]; otherwise it is the junk value 1. The zero tuple has value 1, the projective convention of `Height.mulHeight_zero`. The same file proves `TauCeti.absoluteProjectiveTupleHeight_eq` (for x in a number field K it equals Hrel,K(x)^(1/[K:ℚ])), `TauCeti.absoluteProjectiveTupleHeight_comp` (invariance under homomorphisms of characteristic-zero fields) and `TauCeti.absMulHeight₁_eq_absoluteProjectiveTupleHeight` (Habs(x) is the absolute height of (x,1)). (Wu, §2, Lem. 2.5 and Def. 2.7, p. 4; Yang, p. 4.)

**Checks.**

- (√2,1) has relative height 2 in ℚ(√2) and 4 in ℚ(√2,i); both computations give absolute height √2.
- (2/3,1) has relative height 3 over ℚ and 9 over ℚ(i); its absolute height 3 is Habs(2/3).
- (1/3,1/3) has absolute height 1, as (1,1) does, while appending a coordinate 1 gives (1,1/3,1/3) of height 3.
- The zero tuple has value 1, whereas the Euclidean height2 of §2.5 is 0 there.

For a primitive P∈ℤ[X] and a finite place w of a number field, the radius-one Gauss norm of the mapped polynomial is 1. Every integer has |·|_w≤1; if w lies over the prime p, primitivity gives a coefficient prime to p, which has |·|_w=1. Over ℚ this is Mathlib's `Polynomial.isPrimitive_iff_forall_gaussNorm_eq_one`. (Smyth, §1, p. 323; Wu, §3, Lem. 3.1, p. 5.)

**Checks.**

- 2X+3 is primitive; at a place over 2 or over 3 one of its coefficients is a unit, so the Gauss norm is 1.
- 2X+2 is not primitive; at a place over 2 its Gauss norm is |2|_w<1.
- The constant 1 has Gauss norm 1 at every finite place; the zero polynomial is not primitive and is excluded.

*Needs:* Mathlib's `Polynomial.gaussNorm` and the finite places of the supplier contract.

If that primitive P splits as a∏b∈s(X−b), prove w(a)∏b∈s max(1,w(b))=1 at every finite place. The radius-one Gauss norm is multiplicative at a nonarchimedean place (`Polynomial.gaussNorm_mul`), equals w(a) on the constant a (`Polynomial.gaussNorm_C`) and max(1,w(b)) on X−b; the roots in s are counted with multiplicity. Applied to the primitive-positive `primitiveMinpoly`, whose leading coefficient is a₀ rather than 1, this is the finite-place factor of M(x)=Habs(x)^d. (Wu, §3, Lem. 3.1, p. 5.)

**Checks.**

- For 2X−1, with a=2 and the root 1/2, the place over 2 gives |2|_w·max(1,|1/2|_w)=1.
- X²−2=(X−√2)(X+√2) over ℚ(√2) has a=1, and |√2|_w<1 at the place over 2, so the product is 1.
- The monic rational minimal polynomial X−1/2 gives max(1,|1/2|_w)≠1 over 2, so the leading coefficient must be kept; for the primitive (2X−1)²=4(X−1/2)² the double root must be counted twice.

*Needs:* the preceding Gauss-norm statement; §0.1.

For every x in a characteristic-zero field, M(x)=Habs(x)^d and log M(x)=d·habs(x), where d=deg minpoly ℚ x. At transcendental x this reads 1=1⁰. These are Tau Ceti's `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` and `TauCeti.log_mahlerMeasure_eq_mul_absLogHeight₁` (`TauCeti/NumberTheory/Height/Absolute.lean`). (Smyth, §1, p. 323; Wu, §3, Prop. 3.1, p. 6; Yang, pp. 1-4.)

*Needs:* the preceding finite-place product statement; mulHeight_pow_finrank, absMulHeight₁_eq, `absMulHeight₁_eq_of_minpoly_eq`; Mathlib's product formula; §0.1.

For the same d, H(x)≤binom(d,⌊d/2⌋)M(x)≤2ᵈM(x), including d=0 at transcendental x; these are Tau Ceti's `TauCeti.naiveHeight_le_choose_natDegree_div_two_mul_mahlerMeasure` and `TauCeti.naiveHeight_le_two_pow_mul_mahlerMeasure` (`TauCeti/NumberTheory/Height/Comparison.lean`). (E19, ch. 6, Thm. 6.1, p. 108; Wu, §3, Lem. 3.3, p. 6.)

*Needs:* §0.1.

The Landau bound M(x)≤√(d+1)H(x) holds with the same conventions; it is Tau Ceti's `TauCeti.mahlerMeasure_le_sqrt_natDegree_add_one_mul_naiveHeight` (same file). (E19, ch. 6, Thm. 6.1, pp. 108-109; Wu, §3, Lem. 3.3, p. 6.)

*Needs:* §0.1.

Combine these bounds to obtain 2⁻ᵈH(x)≤Habs(x)^d≤√(d+1)H(x). On ℚ the three multiplicative heights coincide. (E19, ch. 6, Thm. 6.1, p. 108; Wu, §3, Thm. 3.4, p. 6.)

*Needs:* §0.1.

Use `Polynomial`: `mapMahlerMeasure`, `mahlerMeasure`, `mahlerMeasure_eq_leadingCoeff_mul_prod_roots`, `pow_eq_one_of_mahlerMeasure_eq_one`, `finite_mahlerMeasure_le`, `card_roots'`, `gaussNorm`, `IsPrimitive`, `gaussNorm_mul`, `gaussNorm_C`, `SplittingField`, `supNorm_le_choose_natDegree_div_two_mul_mahlerMeasure`, `mahlerMeasure_le_sqrt_natDegree_add_one_mul_supNorm`, `mahlerMeasure_le_sqrt_sum_sq_norm_coeff`; `NumberField`: `house`, NumberField.house_eq_sup', `exists_conjugate_one_le_norm`, `house_mul_le`, `house_add_le`, `NumberField.mulHeight_eq`, `instAdmissibleAbsValues`, `absMulHeight₁`, `prod_abs_eq_one`, `mulHeight₁_eq`; `range_eval_eq_rootSet_minpoly`, `pow_eq_one_of_norm_eq_one`, `card`; `NumberField.InfinitePlace`: `mult_mul_finrank`, `inertiaDeg_eq_finrank`, `sum_inertiaDeg_eq_finrank`, `comap_apply`, `card_filter_mk_eq`; `Height`: `mulHeight`, `mulHeight₁_eq_mulHeight`, `mulHeight₁`; `NumberField.FinitePlace`: `equivHeightOneSpectrum_symm_apply_algebraMap`, `add_le`; `Ideal.sum_ramification_inertia_eq_finrank`; `NumberField.RingOfIntegers.rank`; `Module.finrank_mul_finrank`; `IntermediateField.adjoinRootEquivAdjoin`; `IntermediateField.adjoin.finrank`; `NumberField.HeightOneSpectrum.adicAbv_intCast_le_one`; `Finset.gcd_eq_sum_mul`; `Rat.iSup_finitePlace_apply_eq_one_of_gcd_eq_one`; `Polynomial.SplittingField.splits`; `Polynomial.Splits.roots_map_of_injective`; `Nat.choose_le_two_pow`.

### 0.3 Finiteness and size estimates

For d∈ℕ and B∈ℝ, the algebraic α∈ℂ with degree ≤d and H(α)≤B form a finite set of cardinality ≤d(2⌊B⌋₊+1)^(d+1); it is empty for B<1. The count is the number (2⌊B⌋₊+1)^(d+1) of integer coefficient vectors of size at most B times the d roots of each. (E19, ch. 1, proof of Thm. 1.7(ii), p. 5; Wu, §3, proof of Thm. 3.4, p. 6.) This is Tau Ceti's `TauCeti.finite_setOf_naiveHeight_le` (`TauCeti/NumberTheory/Height/Counting.lean`), stated there in any field of characteristic zero.

*Needs:* §0.1.

Bounded-degree Northcott finiteness is Tau Ceti's `TauCeti.finite_setOf_absMulHeight₁_le` (`TauCeti/NumberTheory/Height/Absolute.lean`): for d∈ℕ and B∈ℝ, the algebraic α of degree ≤d with Habs(α)≤B in any characteristic-zero field F form a finite set. The field containing α is allowed to vary. For such α of degree e≤d, `mahlerMeasure_eq_absMulHeight₁_pow` gives M(α)=Habs(α)^e≤max(1,B)^d. The coefficient bounds leave finitely many primitive integer minimal polynomials, each with at most d roots in F. This gives the ℂ and algebraic-closure versions without fixing a number field. (Wu, §3, Thm. 3.4, p. 6; Yang, p. 1.)

**Checks.**

- Roots of unity of every order have Habs=1, so without the degree bound the set is infinite.
- For B<1 the set is empty, since Habs≥1.
- For d=1 and B=1 the set is {−1,0,1}.
- The same finite set is obtained inside ℚ, ℝ or ℂ; no complex embedding of the entire ambient field is required.

*Needs:* §0.2.

For every k∈ℕ, binom(k,⌊k/2⌋)√(k+1)≤2ᵏ, with ⌊k/2⌋ the natural quotient k/2; this is Tau Ceti's `Nat.choose_middle_mul_sqrt_le_two_pow` (`TauCeti/Data/Nat/Choose/Central.lean`). For even k=2n the ratio of consecutive values of binom(2n,n)√(2n+1)/4ⁿ is √((2n+1)(2n+3))/(2n+2)≤1 by `Nat.succ_mul_centralBinom_succ`, and the value at n=0 is 1. For odd k=2n+1 use binom(2n+1,n)=binom(2n+2,n+1)/2 and √(2n+2)≤√(2n+3). (P22, Lem. 3.2.9, p. 83.)

**Checks.**

- k=0 gives 1·1=1, an equality.
- k=2 gives 2√3≤4, whereas binom(k,⌊k/2⌋)(k+1)≤2ᵏ fails there (6>4); the square root is essential.
- k=5 gives 10√6≤32, with ⌊5/2⌋=2.

*Needs:* Mathlib's central binomial coefficients.

For complex polynomials f=∏ⱼfⱼ of degree d, coefficient sup norms satisfy ∏ⱼ‖fⱼ‖∞≤2ᵈ‖f‖∞ and ‖f‖∞≤2ᵈ∏ⱼ‖fⱼ‖∞. A zero factor makes both inequalities 0≤0. (Wu, §3, Lem. 3.5, Lem. 3.6, p. 7.)

For a nonzero algebraic integer x of degree d, H(x)≤(2 house(x))ᵈ; this is Tau Ceti's `TauCeti.naiveHeight_le_two_mul_house_pow` (`TauCeti/NumberTheory/Height/House.lean`). (E19, ch. 3, Exercise 3.6, p. 58.)

*Needs:* §0.1; §0.2.

Algebraic integers in ℂ of degree ≤d and house ≤C form a finite set, of cardinality at most Σk=0..d k(2⌊(2max(C,1))ᵏ⌋₊+1)ᵏ. (E19, ch. 3, Exercise 3.6, p. 58; E19, ch. 5, Corollary 5.11, p. 93.) This is Tau Ceti's `TauCeti.finite_setOf_isIntegral_house_le` (`TauCeti/NumberTheory/Height/Counting.lean`), stated there in any field of characteristic zero.

*Needs:* §0.2.

For a number field K of degree D and a complex embedding σ, every nonzero algebraic integer x∈K satisfies 1≤|σ(x)|·house(x)^(D−1): its norm is a nonzero rational integer and is at most |σ(x)| times the product of the other D−1 conjugates. If only b·x is integral for an integer b≥1, apply this to bx and use house(bx)=b·house(x). The field degree D can exceed the degree d of x, which the next statement uses. Both forms are proved in Tau Ceti, as `NumberField.one_le_norm_mul_house_pow` and, at the element level, `TauCeti.inv_norm_le_pow_mul_house_pow_of_mem_rootSet`. (E19, ch. 3, Exercise 3.7(i), p. 60.)

For nonzero algebraic z∈ℂ of degree d, |z|≥den(z)⁻ᵈ house(z)^(1−d); this is Tau Ceti's `TauCeti.inv_norm_le_natDenominator_pow_mul_house_pow` (`TauCeti/NumberTheory/Height/House.lean`). The bound applies to each conjugate, and den(z)=1 for algebraic integers. (E19, ch. 3, Exercise 3.7, p. 60.)

*Needs:* §0.2.

An algebraic integer whose real and imaginary coordinates under every embedding have absolute value ≤2/3 is zero: each conjugate has modulus ≤2√2/3<1. (E19, ch. 3, Lem. 3.19, p. 52.)

For K of degree d, N>dM, A≥1 and a∈(𝓞 K)^(M×N) with every coefficient house ≤A, there is a nonzero rational integer vector x in its kernel with ‖x‖∞≤(3NA)^(dM/(N−dM)). The unknowns are in ℤ. This is Tau Ceti's `NumberField.exists_ne_zero_int_vec_abs_le_of_house_le` (`TauCeti/NumberTheory/NumberField/SiegelsLemma.lean`). (E19, ch. 3, Thm. 3.20, p. 52; E19, ch. 3, Thm. 3.20, p. 53; E19, ch. 6, §6.2, p. 116.)

Use `Polynomial`: `card_roots'`, `supNorm`, `supNorm_le_choose_natDegree_div_two_mul_mahlerMeasure`, `mahlerMeasure_mul`, `mahlerMeasure_le_sqrt_natDegree_add_one_mul_supNorm`; `Nat`: `succ_mul_centralBinom_succ`, `choose_le_two_pow`; `NumberField.Embeddings.coeff_bdd_of_norm_le`; `NumberField`: `exists_conjugate_one_le_norm`, `norm_norm_le_norm_mul_house_pow`, `house`, `mixedEmbedding`, NumberField.house_eq_sup'; `Algebra`: `natDenominator`, `natDenominator_dvd_iff`, `isIntegral_norm`, `norm_ne_zero_iff`; `IntermediateField.adjoin.finrank`; `isIntegral_algHom_iff`; `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`.

### 0.4 Dirichlet and Kronecker approximation

For m,n≥1, A∈ℝ^(m×n) and Q>1, there are y∈ℤⁿ∖{0}, x∈ℤᵐ with ‖y‖∞≤Q and |(Ay)ᵢ−xᵢ|≤Q^(−n/m); this is Tau Ceti's `Matrix.dirichlet_linearForms` (`TauCeti/NumberTheory/DiophantineApproximation/Dirichlet.lean`), proved from the closed-boundary linear-forms theorem. (E19, ch. 1, Thm. 1.1, p. 1; E19, ch. 1, Thm. 1.3, p. 2; E19, ch. 2, Corollary 2.6, p. 20; E19, ch. 2, Corollary 2.7, p. 21, and its proof, pp. 21–22; E19, ch. 2, Exercise 2.6, p. 22.)

*Needs:* §0.0 successive minima and linear forms.

If m,n≥1 and Ay∈ℤᵐ for integer y only when y=0, infinitely many pairs (y,x), y≠0, satisfy |(Ay)ᵢ−xᵢ|≤‖y‖∞^(−n/m). (E19, ch. 2, Exercise 2.6, p. 22; E19, ch. 2, Corollary 2.7, p. 21.) This is `Matrix.dirichlet_linearForms_infinite` (same file).

For n≥1, α∈ℝⁿ and Q>1, there are integers x,y with 0<y≤Qⁿ and |xᵢ−αᵢy|≤Q⁻¹. (E19, ch. 1, Thm. 1.4(i), p. 3.) This is `TauCeti.simultaneous_dirichlet` (same file).

If n≥1 and some αᵢ is irrational, infinitely many primitive tuples (x,y) with y>0 satisfy |αᵢ−xᵢ/y|≤y^(−1−1/n). Primitive means gcd(x₁,…,xₙ,y)=1. (E19, ch. 1, Thm. 1.4(ii), p. 3; E19, ch. 2, Corollary 2.7(i), p. 21.)

If 1,α₁,…,αₙ are ℚ-linearly independent, n≥1, infinitely many integer pairs (x,y), y≠0, satisfy |α·y−x|≤‖y‖∞⁻ⁿ. (E19, ch. 2, Corollary 2.7(ii), p. 21; E19, ch. 7, Lem. 7.6, p. 142.) This is `TauCeti.dirichlet_linearForm_infinite` (same file), whose hypothesis that Σⱼαⱼyⱼ is an integer only for y=0 is this independence.

If yₖ>0, xₖ/yₖ≠α and |xₖ−αyₖ|→0 for integer xₖ,yₖ, then α is irrational. (E19, ch. 1, Lem. 1.9, p. 6.)

For 1,α₁,…,αₙ ℚ-linearly independent, any θ∈ℝⁿ and ε>0, infinitely many integer tuples satisfy |αᵢy−xᵢ−θᵢ|≤ε for every i. (E19, ch. 2, Thm. 2.22, p. 34; E19, ch. 2, Thm. 2.22, pp. 35-36; E19, ch. 2, Corollary 2.21, p. 33.) This is Tau Ceti's `TauCeti.kronecker_approximation` (`TauCeti/NumberTheory/DiophantineApproximation/Kronecker.lean`).

*Needs:* Mathlib bounded-intersection finiteness from the supplier contract.

Use `Irrational`.

### 0.5 Exponents of approximation

The irrationality exponent `irrationalityExponent ξ` is Tau Ceti's `TauCeti.irrationalityExponent` (`TauCeti/NumberTheory/DiophantineApproximation/Exponent.lean`): sup{ofReal p : LiouvilleWith p ξ} in ℝ≥0∞. Exact approximants are excluded. For irrational ξ it also equals the supremum of p with |ξ−r|<den(r)⁻ᵖ for infinitely many distinct r∈ℚ. (Sondow, §2, Def. 2, p. 3; E19, ch. 1, §1.2, p. 3; Bugeaud, §1, Def. 1.1, p. 1.)

Its API includes `one_le_irrationalityExponent`: 1≤μ(ξ); `le_irrationalityExponent_of_liouvilleWith`: LiouvilleWith p ξ→ofReal p≤μ(ξ); `liouvilleWith_of_lt_irrationalityExponent`: ofReal p < μ(ξ)→LiouvilleWith p ξ; For irrational ξ: μ(ξ)=sup of the p such that |ξ − r| < den(r)^(-p) for infinitely many r∈ℚ; μ(ξ)=⊤↔Liouville ξ; μ(q)=1 for q∈ℚ; `two_le_irrationalityExponent_iff`: 2≤μ(ξ)↔ξ irrational; μ(ξ + r)=μ(ξ) for r∈ℚ; μ(rξ)=μ(ξ) for r∈ℚ, r≠0; μ(−ξ)=μ(ξ); `ae_irrationalityExponent_eq_two`: μ(ξ)=2 for Lebesgue-almost every ξ.

**Checks.**

- irrationalityExponent (1/2)=1.
- irrationalityExponent √2=2.
- irrationalityExponent (liouvilleNumber 10)=⊤.
- irrationalityExponent 0≠⊤: the exact approximations 0=0/n are excluded.

For θ∈ℝⁿ, Tau Ceti's `TauCeti.linearFormExponent θ` (`TauCeti/NumberTheory/DiophantineApproximation/LinearFormExponent.lean`) is the supremum of w with 0<|x₀+Σⱼxⱼθⱼ|≤‖x‖∞⁻ʷ for infinitely many x∈ℤⁿ⁺¹; all n+1 coordinates enter the norm. Mahler's exponent `mahlerExponent n ξ` is Tau Ceti's `TauCeti.mahlerExponent` (same file), the case θ=(ξ,…,ξⁿ). Suprema lie in ℝ≥0∞, so negative w contribute 0. (Bugeaud, §2, Def. 2.1, p. 4; Bugeaud, §1, Def. 1.2, p. 2.)

Its API includes: For irrational ξ: w(ξ) + 1=μ(ξ); `le_linearFormExponent_of_infinite`: If the solution set for w is infinite then ofReal w≤w(θ); w_m(ξ)≤w_n(ξ) for m≤n.

**Checks.**

- linearFormExponent ![√2]=1.
- linearFormExponent ![1/2]=0: dropping the condition 0 < |…| would give ⊤.
- linearFormExponent of the empty vector=0.
- linearFormExponent ![liouvilleNumber 10]=⊤, matching irrationalityExponent=⊤.

**Checks for Mahler’s polynomial exponent.**

- mahlerExponent 1 √2=1.
- mahlerExponent 0 ξ=0: constant integer polynomials give no positive exponent.
- mahlerExponent 2 √2=1. The exact polynomial X²−2 is excluded by the nonzero-value condition; admitting its integer multiples would give ∞.

`simultaneousExponent θ` is Tau Ceti's `TauCeti.simultaneousExponent` (`TauCeti/NumberTheory/DiophantineApproximation/SimultaneousExponent.lean`): the supremum in ℝ≥0∞ of λ with maxⱼ|x₀θⱼ−xⱼ|≤|x₀|⁻λ for infinitely many integer tuples with x₀≠0. Exact approximations are allowed; λₙ(ξ)=λ(ξ,…,ξⁿ). (Bugeaud, §2, Def. 2.2, p. 5.)

Its API includes: For irrational ξ: λ(ξ) + 1=μ(ξ); `simultaneousExponent_eq_top_of_forall_rat`: λ(θ)=⊤ when every θ_j is rational; `simultaneousExponent_le_comp`: λ(θ)≤λ(θ ∘ f) for an injective reindexing f : Fin m→Fin n.

**Checks.**

- simultaneousExponent ![√2]=1.
- simultaneousExponent ![1/2, 1/3]=⊤.
- simultaneousExponent of the empty vector=⊤.
- simultaneousExponent ![√2, √3]≤1.

The exponent `algebraicApproximationExponent n ξ` is Tau Ceti's `TauCeti.algebraicApproximationExponent` (`TauCeti/NumberTheory/DiophantineApproximation/AlgebraicExponent.lean`): the supremum of w with 0<|ξ−α|≤H(α)⁻ʷ⁻¹ for infinitely many distinct complex algebraic α of degree ≤n. The height is naive, and α need not be real. Removing α≠ξ changes the set by at most one point and leaves infinitude unchanged. (Bugeaud, §2, Def. 2.1, p. 4; E19, ch. 7, Thm. 7.8, p. 144.)

Its API includes: For irrational ξ: w*_1(ξ) + 1=μ(ξ); w*_m(ξ)≤w*_n(ξ) for m≤n; `algebraicApproximation_infinite_iff_allow_eq`: For every n, ξ and real w, the set of algebraic α of degree≤n satisfying 0 < |ξ − α|≤H(α)^(-w-1) is infinite iff the same set with only |ξ − α|≤H(α)^(-w-1) is infinite. Their difference is contained in {ξ}.

**Checks.**

- algebraicApproximationExponent 1 √2=1.
- algebraicApproximationExponent 0 ξ=0 for every ξ.
- algebraicApproximationExponent 1 (1/2)=0; the infinitude quantifier ranges over distinct algebraic numbers.
- algebraicApproximationExponent 1 (liouvilleNumber 10)=⊤, matching μ=⊤.
- The set of algebraic α of degree≤1 with |1/2 − α|≤H(α)^(-2) is not infinite, even when the exact approximant α=1/2 is allowed. Exact equality contributes a single point, not infinitely many approximants.

*Needs:* §0.1.

For every θ∈ℝⁿ, λ(θ)≥1/n; this is Tau Ceti's `TauCeti.inv_card_le_simultaneousExponent` (`TauCeti/NumberTheory/DiophantineApproximation/SimultaneousExponent.lean`), which includes n=0, where both sides are ∞. Rational tuples have λ=∞ (`TauCeti.simultaneousExponent_eq_top_of_forall_rat`, same file). (Bugeaud, §2, Thm. 2.5, p. 6.)

*Needs:* §0.4.

For 1,θ₁,…,θₙ ℚ-linearly independent, w(θ)≥n; this is Tau Ceti's `TauCeti.card_le_linearFormExponent` (`TauCeti/NumberTheory/DiophantineApproximation/LinearFormExponent.lean`). In particular wₙ(ξ)≥n if ξ is not algebraic of degree ≤n, which is `TauCeti.natCast_le_mahlerExponent` (same file). (Bugeaud, §2, Thm. 2.5, p. 6; E19, ch. 7, Lem. 7.6, p. 142.)

*Needs:* §0.4.

For every real ξ and every n, w*ₙ(ξ)≤wₙ(ξ); this is Tau Ceti's `TauCeti.algebraicApproximationExponent_le_mahlerExponent` (`TauCeti/NumberTheory/DiophantineApproximation/AlgebraicExponent.lean`), which needs no hypothesis on ξ. (Bugeaud, §2, Thm. 2.5, p. 6; E19, ch. 7, Thm. 7.8, p. 144.)

*Needs:* §0.1.

For irrational ξ and consecutive reduced convergents pₖ/qₖ, pₖ₊₁/qₖ₊₁, 1/(qₖ(qₖ+qₖ₊₁))<|ξ−pₖ/qₖ|≤1/(qₖqₖ₊₁), the upper bound holding for every real ξ. These are Tau Ceti's `Real.one_div_lt_abs_sub_convergent` and `Real.abs_sub_convergent_le` (`TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Basic.lean`). (E19, ch. 1, Exercise 1.7(iv)–(v), p. 8; Sondow, §3, p. 5.)

For irrational ξ, μ(ξ)=1+limsup log qₖ₊₁/log qₖ, with the limsup computed in ℝ≥0∞ and the finitely many terms with qₖ=1 assigned 0; this is Tau Ceti's `TauCeti.irrationalityExponent_eq_one_add_limsup` (same file). Prove the partial-quotient form μ(ξ)=2+limsup log aₖ₊₁/log qₖ, with the same conventions. (Sondow, §3, Thm. 1, p. 5; E19, ch. 1, Exercise 1.7, p. 9.)

Use `LiouvilleWith`, `liouvilleWith_one`, `forall_liouvilleWith_iff`, `Liouville`, `ae_not_liouvilleWith`, `Irrational`, `liouville_liouvilleNumber`; `LiouvilleWith`: `mono`, `irrational`; `Real`: `infinite_rat_abs_sub_lt_one_div_den_sq_of_irrational`, `convergent`, `convs_eq_convergent`, `exists_rat_eq_convergent`; `Liouville.exists_pos_real_of_irrational_root`; `Convex.norm_image_sub_le_of_norm_deriv_le`; [Polynomial.card_roots'](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Polynomial/Roots.html#Polynomial.card_roots'); `GenContFract`: `sub_convs_eq`, `determinant`, `abs_sub_convs_le`.

### 0.6 Bad approximation and the Littlewood proposition

`BadlyApproximable ξ` is Tau Ceti's `TauCeti.BadlyApproximable` (`TauCeti/NumberTheory/DiophantineApproximation/BadlyApproximable.lean`): irrationality of ξ and existence of c>0 such that q·dist(qξ,ℤ)≥c for every integer q≥1. (E19, ch. 2, §2.2, Exercise 2.7, p. 23; E19, ch. 2, Exercise 2.7, p. 23.)

Its API includes `BadlyApproximable.irrationalityExponent_eq`: Badly approximable ⇒ μ(ξ)=2; `badlyApproximable_of_natDegree_minpoly_eq_two`: Irrational real algebraic numbers of degree 2 are badly approximable; `BadlyApproximable.not_liouville`: Badly approximable numbers are not Liouville numbers; `BadlyApproximable.add_ratCast`: Stable under ξ ↦ ξ + r, r∈ℚ; `BadlyApproximable.ratCast_mul`: Stable under ξ ↦ rξ, r∈ℚ^×.

**Checks.**

- BadlyApproximable √2.
- ¬ BadlyApproximable q for q∈ℚ.
- ¬ BadlyApproximable (liouvilleNumber 10).
- BadlyApproximable φ.

*Needs:* §0.5.

`LittlewoodConjecture` is Tau Ceti's `TauCeti.LittlewoodConjecture` (same file): ∀α,β∈ℝ, ∀ε>0, ∃y∈ℤ, y≥1 and y·dist(yα,ℤ)·dist(yβ,ℤ)<ε. It remains an explicit hypothesis. The case with α not badly approximable is Tau Ceti's `TauCeti.littlewood_of_not_badlyApproximable` (same file), and the case with β not badly approximable follows by symmetry. For arbitrary α,β infinitely many y≥1 have the product ≤1; this is Tau Ceti's `Real.infinite_setOf_mul_le_one` (`TauCeti/NumberTheory/DiophantineApproximation/Dirichlet.lean`). (E19, ch. 2, p. 23; E19, ch. 2, Exercise 2.6, p. 22.)

Its API includes `littlewood_of_not_badlyApproximable`: For α not badly approximable, every β and ε > 0, some y≥1 has y‖yα‖‖yβ‖ < ε; `infinite_setOf_mul_le_one`: For all α, β, infinitely many y≥1 satisfy y‖yα‖‖yβ‖≤1.

**Checks.**

- For q∈ℚ, β∈ℝ, ε > 0 there is y≥1 with y‖yq‖‖yβ‖ < ε.
- For α=liouvilleNumber 10, every β and ε > 0 there is y≥1 with y‖yα‖‖yβ‖ < ε.
- It is false that for every α and ε > 0 some y≥1 has y‖yα‖ < ε (√2 is a counterexample), so the conjecture genuinely needs two numbers.

*Needs:* §0.4.

Use `Irrational`, `Liouville`; `Liouville.exists_pos_real_of_irrational_root`.

### Examples

The rational number 2/3 has F_x=3X−2 and all three scalar heights H_naive=M=H_abs=3. For √2, H_naive=M=2 while H_abs=√2. The empty approximation vector has w=0 and λ=∞, distinguishing linear-form from simultaneous approximation.

### Dependencies

Mathlib number fields, heights, polynomials, continued fractions and real measure theory; §0.0 and Mathlib bounded-intersection finiteness.

## Layer 1: auxiliary polynomials and Roth’s theorem

### 1.1 Coefficient length and the Thue construction

For f∈ℤ[X] of degree d≥1 and a complex root α, its degree-d binary homogenization F satisfies |F(x,y)|≤2^(d−1)M(f)max(|x|,y)ᵈ|α−x/y| for integer x and y>0. For coprime x,y the maximum is H(x/y). This is Tau Ceti's `Polynomial.norm_eval_homogenize_le_mahlerMeasure_mul_norm_div_sub` (`TauCeti/Analysis/Polynomial/MahlerMeasure.lean`), stated for every f∈ℂ[X] with root α and every complex point with y≠0, with the sup norm of (x,y). (E19, ch. 6, Thm. 6.1, p. 108.)

For algebraic α∈ℂ of degree d≥1 and ξ∈ℚ∖{α}, |ξ−α|≥2^(1−d)M(α)⁻¹H(ξ)⁻ᵈ; this is Liouville's inequality, Tau Ceti's `IsAlgebraic.inv_le_norm_ratCast_sub` (`TauCeti/NumberTheory/DiophantineApproximation/Liouville/Basic.lean`), where M(α) is the Mahler measure of `TauCeti.primitiveMinpoly` α. (E19, ch. 6, Thm. 6.1, pp. 107-108.)

*Needs:* §0.2.

For a seminormed coefficient ring, `Polynomial.l1Norm P` is Tau Ceti's `Polynomial.l1Norm` (`TauCeti/Analysis/Polynomial/L1Norm.lean`): Σi∈support(P)‖P.coeff i‖, the coefficient length; the zero polynomial has length 0. (E19, ch. 6, §6.2, p. 116.)

Its API includes `Polynomial.l1Norm_zero`: ‖0‖=0; `Polynomial.l1Norm_nonneg`: 0≤‖P‖; `Polynomial.l1Norm_eq_sum_range`: ‖P‖=∑_(i=0)^(natDegree P) ‖coeff P i‖; `Polynomial.l1Norm_C`: ‖C a‖=‖a‖; `Polynomial.l1Norm_monomial`: ‖a X^n‖=‖a‖; `Polynomial.l1Norm_neg`: ‖−P‖=‖P‖; `Polynomial.norm_coeff_le_l1Norm`: ‖coeff P i‖≤‖P‖; `Polynomial.supNorm_le_l1Norm`: Mathlib's supNorm P≤‖P‖; ‖P‖≤(natDegree P + 1) supNorm P; `Polynomial.l1Norm_eq_zero_iff`: Over a normed ring, ‖P‖=0 iff P=0; For P∈ℂ[X], M(P)≤‖P‖ (Mathlib's mahlerMeasure_le_sum_norm_coeff).

**Checks.**

- ‖(X − 1)^2‖=4 in ℤ[X].
- ‖1‖=1 in ℤ[X].
- For X − 2∈ℂ[X]: supNorm=2 and ‖X − 2‖=3, so the ℓ¹-norm is not Mathlib's sup norm.
- ‖(X + 1)(X − 1)‖=2 < 4=‖X + 1‖ ‖X − 1‖: the norm is only submultiplicative.

Coefficient length satisfies ‖P+Q‖₁≤‖P‖₁+‖Q‖₁ over a seminormed ring; this is Tau Ceti's `Polynomial.l1Norm_add_le` (`TauCeti/Analysis/Polynomial/L1Norm.lean`). (E19, ch. 6, p. 116.)

Over a seminormed ring, ‖PQ‖₁≤‖P‖₁‖Q‖₁; this is `Polynomial.l1Norm_mul_le` (same file). (E19, ch. 6, p. 116.)

Over a normed field, |P(z)|≤‖P‖₁max(1,|z|)^deg P; this is `Polynomial.norm_eval_le_l1Norm_mul` (same file), proved over every seminormed ring with ‖1‖=1. (E19, ch. 6, p. 116.)

Over a normed field, ‖P(X+a)‖₁≤‖P‖₁(1+|a|)^deg P; this is `Polynomial.l1Norm_comp_X_add_C_le` (same file), proved over every seminormed ring with ‖1‖=1. (E19, ch. 6, p. 116.)

Over a seminormed ring with ‖1‖=1, the univariate Hasse derivative obeys ‖DᵏP‖₁≤2^natDegree P‖P‖₁; this is `Polynomial.l1Norm_hasseDeriv_le` (same file). Identify it with P⁽ᵏ⁾/k! only in characteristic zero. (E19, ch. 6, p. 116.)

For algebraic α∈ℂ of degree d, b≥1 with bα integral, 0<ε<1/2 and r≥1, there are Pᵣ,Qᵣ∈ℤ[X], not both zero, of degree ≤⌊(1/2+ε)dr⌋, such that (X−α)ʳ divides Pᵣ−αQᵣ and each length is ≤C₁ʳ, where C₁=(48b max(1,house α))^(d(1+1/ε)). This is Tau Ceti's `TauCeti.exists_thue_auxiliary_polynomials` (`TauCeti/NumberTheory/DiophantineApproximation/Thue/Auxiliary.lean`), for α in any field of characteristic zero; the constant 48b is the one proved there. (The construction is E19, ch. 6, Lem. 6.10 and its proof, pp. 118–119, whose Siegel-lemma bound (6b max(1,house α))^(d(1+1/ε)r) is for the largest coefficient; the length is at most deg+1 times that, which the larger constant absorbs.)

*Needs:* §0.3.

If F∈ℚ[X], β is algebraic with rational minimal polynomial f and (X−β)ᵐ divides F over ℂ, then fᵐ divides F over ℚ; this is Tau Ceti's `minpoly.pow_dvd_iff` (`TauCeti/FieldTheory/Minpoly/PowDvd.lean`), an equivalence for every separable β, hence for every algebraic β in characteristic zero. (E19, ch. 6, Lem. 6.11, p. 120.)

For the preceding Thue polynomials with d≥2, any ξ₁,ξ₂∈ℚ admit k∈ℕ with k≤d(2εr+1) and DᵏPᵣ(ξ₁)≠ξ₂DᵏQᵣ(ξ₁); this is Tau Ceti's `TauCeti.exists_hasseDeriv_aeval_ne_mul_of_dvd` (`TauCeti/NumberTheory/DiophantineApproximation/Thue/Nonvanishing.lean`), for 0≤ε<1/2, and `TauCeti.exists_hasseDeriv_aeval_ne_mul_of_natDegree_le` (same file) keeps the integer form k+d(r−1)≤2N for a degree bound N<dr. (E19, ch. 6, Lem. 6.12, pp. 120-121.)

Suppose r≥1, 0≤k≤r, ε>0, d≥1, C₁≥0, deg P,deg Q≤(1/2+ε)dr and ‖P‖₁,‖Q‖₁≤C₁ʳ. If DᵏP−αDᵏQ=V(X−α)^(r−k), then |V(z)|,|DᵏQ(z)|≤C₂ʳ on |z−α|≤1, where C₂=2^((1/2+ε)d)(1+|α|)^(1+(1/2+ε)d)C₁. These are Tau Ceti's `TauCeti.norm_eval_le_pow_of_hasseDeriv_sub_eq_mul` and `TauCeti.norm_eval_hasseDeriv_le_pow_of_norm_sub_le_one` (`TauCeti/NumberTheory/DiophantineApproximation/Thue/AnalyticBound.lean`), with δ=(1/2+ε)d, over every seminormed (commutative) ring with ‖1‖=1 and for every exponent of X−α. (E19, ch. 6, Lem. 6.13, pp. 121-122.)

For algebraic α of degree d≥2 and κ>d/2+1, sufficiently large good rational approximants ξ₁ control all others: H(ξ)≤H(ξ₁)^λ when both errors are ≤H⁻κ and H(ξ₁)≥C. Explicitly ε=(κ−1−d/2)/((2κ+2)d), C=max(e,(2C₂)^(2/(εd))) and λ=1+2(1+κd)/(dε), using C₁,C₂ above. Tau Ceti's `TauCeti.thue_gap_principle` (`TauCeti/NumberTheory/DiophantineApproximation/Thue/GapPrinciple.lean`) proves this for complex α with some C≥1 and λ≥1; the explicit ε, C and λ remain the target here. (E19, ch. 6, Thm. 6.9, pp. 122-123; E19, ch. 6, Thm. 6.14, p. 124.)

For real algebraic α of degree d≥3 and κ>d/2+1, only finitely many ξ∈ℚ satisfy |ξ−α|≤H(ξ)⁻κ. This is Tau Ceti's `TauCeti.thue_approximation_real` (`TauCeti/NumberTheory/DiophantineApproximation/Thue/GapPrinciple.lean`), which allows every degree d≥2; `TauCeti.thue_approximation` (same file) is the form for complex α. This gives no effective list of solutions. (E19, ch. 6, Thm. 6.9, p. 115; E19, ch. 6, p. 110.)

Use `Polynomial`: `homogenize`, `mahlerMeasure`, `mahlerMeasure_eq_leadingCoeff_mul_prod_roots`, `C_leadingCoeff_mul_prod_multiset_X_sub_C`, `supNorm`, `mahlerMeasure_le_sum_norm_coeff`, `taylor`, `hasseDeriv`, `Polynomial.hasseDeriv_coeff`, `taylor_coeff`, `rootMultiplicity`, `pow_rootMultiplicity_dvd`, `wronskian`, `natDegree_wronskian_lt_add`, `Polynomial.hasseDeriv_mul`, `lt_rootMultiplicity_iff_isRoot_iterate_derivative`, `factorial_smul_hasseDeriv`; `IsAlgClosed.card_roots_eq_natDegree`; `Rat.mulHeight₁_eq_max`; `Height.mulHeight₁`; `minpoly`: `irreducible`, `dvd`; `Liouville.exists_pos_real_of_irrational_root`; `isIntegral_leadingCoeff_smul`, `minpoly`; `NumberField`: `house`, `finite_setOfPred_mulHeight₁_le`; `Irreducible.separable`.

### 1.2 Divided partial derivatives and weighted index

Over a commutative semiring, the Hasse derivative `MvPolynomial.hasseDeriv d` is Tau Ceti's (`TauCeti/Algebra/MvPolynomial/HasseDeriv/Basic.lean`): the linear operator Dᵈ(Xᵐ)=∏ⱼbinom(mⱼ,dⱼ)X^(m−d), with zero if any dⱼ>mⱼ. It preserves integer coefficients and agrees with factorial-divided partial differentiation over a ℚ-algebra. (P22, §2.6, Lem. 2.6.1, pp. 68-69.)

Its API includes: ∂^d(a x^m)=(∏_j binom(m_j, d_j)) a x^(m−d); ∂^0=id; k! ∂^(k e_i) P=(∂/∂x_i)^k P (Mathlib's pderiv iterated); If deg_(x_i) P < d_i then ∂^d P=0; deg_(x_i)(∂^d P)≤deg_(x_i) P − d_i.

**Checks.**

- ∂^(2,0)(x_0^3 x_1)=3 x_0 x_1 over ℤ.
- ∂^d 1=0 for d≠0.
- ∂^(2)(x_0^2)=1 while (∂/∂x_0)^2 x_0^2=2: the divided derivative is not the ordinary one.
- ∂^(e_1)((X^2)(x_1))=(2X)(x_1): agreement with Mathlib's univariate Hasse derivative.

The finite Hasse Taylor expansion P(a+y)=Σd DᵈP(a)yᵈ is Tau Ceti's MvPolynomial.eval_add_eq_finsum_hasseDeriv (`TauCeti/RingTheory/MvPolynomial/HasseDeriv/Taylor.lean`), over every commutative semiring. (P22, §3.5.3, p. 100.)

For an absolute value v on a commutative ring, v([Xᵐ]DᵈP)≤2^|m+d|v([X^(m+d)]P); this is Tau Ceti's MvPolynomial.abv_coeff_hasseDeriv_le (`TauCeti/Algebra/MvPolynomial/HasseDeriv/Basic.lean`), for v with values in an ordered domain. (P22, §2.6, §3.4.6, pp. 71.)

For nonarchimedean v the factor 2^|m+d| can be omitted; this is MvPolynomial.abv_coeff_hasseDeriv_le_of_isNonarchimedean (same file). (P22, §3.4.6, p. 92.)

The weighted index `MvPolynomial.weightedIndex` is Tau Ceti's (`TauCeti/RingTheory/MvPolynomial/WeightedIndex.lean`): over a commutative semiring, `weightedIndex r a P` is inf{Σⱼiⱼ/rⱼ : DⁱP(a)≠0} in ℝ≥0∞. Empty infima are ∞. Positive integer weights make the index of a nonzero polynomial finite and rational. (P22, §2.6, Def. 2.6.2, p. 69.)

Its API includes: Ind_(a,r)(0)=∞; For r_j≠0: Ind_(a,r)(P)=0 iff P(a)≠0; For r_j≠0 and P≠0 the index is finite; For an injective ring map f: Ind_(f∘a,r)(map f P)=Ind_(a,r)(P).

**Checks.**

- Ind_((0,0),(3,3))(x_0^3 − x_1^2)=2/3 over ℚ.
- Over ℚ (or any nontrivial commutative ring), Ind_(a,r)(1)=0 for every a,r, including zero weights.
- Ind_((0,0),(1,2))(x_0 x_1)=3/2, not the total order of vanishing 2: the index is weighted.
- In one variable, Ind_(β,r)((x_0 − β)^m)=m/r (order of vanishing divided by the weight).

Over a commutative semiring without zero divisors, Ind(PQ)=Ind(P)+Ind(Q) for all weights, including zero weights and zero factors; this is Tau Ceti's MvPolynomial.weightedIndex_mul (`TauCeti/RingTheory/MvPolynomial/WeightedIndex.lean`). (P22, Exercise 2.19, p. 72.)

For any P,Q over a commutative semiring, min(Ind(P),Ind(Q))≤Ind(P+Q); this is MvPolynomial.min_weightedIndex_le_add (same file). (P22, §3.4.7, p. 93, and Exercise 3.6, p. 95, over a subfield of ℂ; the argument, additivity of the Hasse derivatives, works over every commutative ring.)

Over every commutative semiring and for all weights, Ind(P)≤Ind(DᵈP)+Σⱼdⱼ/rⱼ; this is MvPolynomial.weightedIndex_le_weightedIndex_hasseDeriv_add (same file). (P22, §3.4.7, p. 94, p. 99.)

Renaming the variables along an injection preserves the index when the point and weights are pulled back along the injection; this is MvPolynomial.weightedIndex_rename (same file), with no finiteness of the variable sets. (P22, Lem. 2.6.1 and Def. 2.6.2, pp. 68–69, via the Hasse coefficient formula.)

For an integer c≥1 and positive weights, Ind with weights cr equals Ind with weights r divided by c; this is MvPolynomial.weightedIndex_smul_weight (same file), which also covers c=0 and zero weights by division in ℝ≥0∞. (P22, §3.4.6, p. 93.)

For nonzero univariate p placed in coordinate i and positive weights, Ind(p(Xᵢ))=rootMultiplicity(p,aᵢ)/rᵢ; this is MvPolynomial.weightedIndex_toMvPolynomial (same file), which also covers zero weights. (P22, Lem. 3.4.3, p. 90.)

The Hasse coefficient formula is [Xᵐ]DᵈP=∏ⱼbinom(mⱼ+dⱼ,dⱼ)[X^(m+d)]P, Tau Ceti's MvPolynomial.hasseDeriv_coeff (`TauCeti/Algebra/MvPolynomial/HasseDeriv/Basic.lean`). (P22, §2.6, Lem. 2.6.1, pp. 68-69.)

The divided Leibniz formula Dᵈ(PQ)=Σa+b=d DᵃP·DᵇQ is Tau Ceti's MvPolynomial.hasseDeriv_mul (`TauCeti/RingTheory/MvPolynomial/HasseDeriv/Taylor.lean`). (E19, ch. 6, p. 117.)

Composition is DᵃDᵇ=∏ⱼbinom(aⱼ+bⱼ,aⱼ)D^(a+b), Tau Ceti's MvPolynomial.hasseDeriv_comp (`TauCeti/Algebra/MvPolynomial/HasseDeriv/Basic.lean`). (P22, §2.6, Lem. 2.6.1, pp. 68-69.)

Hasse derivatives commute with coefficient ring maps, in particular ℤ→ℚ→ℝ; this is MvPolynomial.hasseDeriv_map (same file). (P22, §2.6, Lem. 2.6.1, pp. 68-69.)

On p(Xᵢ), D^(keᵢ) is the native univariate kth Hasse derivative placed in coordinate i, and derivatives using another coordinate vanish; these are MvPolynomial.hasseDeriv_single_toMvPolynomial and MvPolynomial.hasseDeriv_toMvPolynomial_eq_zero (same file). (P22, §2.6, Lem. 2.6.1, pp. 68-69.)

For t∈ℝ≥0∞, t≤Ind(P) iff all jets of weight <t vanish; the threshold is strict. This is MvPolynomial.le_weightedIndex_iff (`TauCeti/RingTheory/MvPolynomial/WeightedIndex.lean`). (P22, §2.6, p. 69.)

For nonzero P and positive weights, Ind(P)≤ΣⱼdegreeOf j P/rⱼ, which is MvPolynomial.weightedIndex_le_sum_degreeOf (same file); if each partial degree is ≤rⱼ then Ind(P)≤n. (P22, §2.6, p. 69.)

Use `MvPolynomial`: `pderiv`, `rename`; `Polynomial`: `hasseDeriv`, `toMvPolynomial`, `taylor_coeff`, `rootMultiplicity`, `pow_rootMultiplicity_dvd`, `Polynomial.hasseDeriv_mul`, `Polynomial.hasseDeriv_coeff`.

### 1.3 Coefficient heights and products

For K with admissible absolute values, `MvPolynomial.mulHeight` and `MvPolynomial.logHeight` are Tau Ceti's (`TauCeti/NumberTheory/Height/MvPolynomial.lean`): the projective height of the coefficient vector and its logarithm, identified with the native Finsupp logarithmic height by Tau Ceti's MvPolynomial.logHeight_eq_finsupp in the same file. For a nonzero polynomial over a number field this is Σw|∞ mʷ log maxμ|Pμ|w + Σv finite log maxμ|Pμ|v. It is relative; divide by [K:ℚ] for the absolute normalization. (P22, §3.2, Def. 3.2.1, Lem. 3.2.2, p. 80.)

Its API includes: h(P)≥0; h(0)=0; h(cP)=h(P) for c≠0 (projectivity; Pottmeyer, Lemma 3.2.2); h(c)=0 for a constant; h is invariant under injective renaming of variables; The place-by-place formula over a number field (Mathlib's NumberField.mulHeight_eq).

**Checks.**

- h(2x_0 + 4)=log 2 over ℚ.
- h(5)=0.
- h(x_0 − q)=Mathlib's logHeight₁ q for q∈ℚ.
- h(2x_0 + 2)=0, not log 2=log of the largest coefficient: the height is projective.

`Polynomial.mulHeight` and `Polynomial.logHeight` are Tau Ceti's (`TauCeti/NumberTheory/Height/Polynomial/Basic.lean`): the projective height of the coefficients of K[X] and its logarithm, with `Polynomial.logHeight_eq_finsupp`. Embedding the polynomial into one multivariate coordinate preserves this height. (P22, §3.2, Def. 3.2.1, p. 80.)

Its API includes `Polynomial.logHeight_nonneg`: h(p)≥0; `Polynomial.logHeight_zero`: h(0)=0; `Polynomial.logHeight_C_mul`: h(cp)=h(p) for c≠0; `Polynomial.logHeight_X_sub_C`: h(X − β)=logHeight₁ β (Mathlib's height of β).

**Checks.**

- h(X − 2)=log 2 over ℚ.
- h(7)=0.
- h(X^2 − 1/4)=log 4 (the primitive multiple is 4X^2 − 1).
- h(X − 1/2)=log 2, although every coefficient has absolute value≤1: the height sees denominators.

**Relative coefficient and entry interfaces.** For arbitrary
`Height.AdmissibleAbsValues K`, prove the finite-support/finite-tuple dictionary
first. Mathlib's two Finsupp heights are not defined from each other.
`Finsupp.mulHeight x` is Height.mulHeight of x restricted to the finite type
x.support. `Finsupp.logHeight x`, declared inside `namespace Height`, elaborates
to Real.log (Height.mulHeight ⇑x), the height of the coercion to a function on
the whole (possibly infinite) index type; Mathlib's
`Finsupp.logHeight_eq_log_mulHeight` records only that unfolding. Neither
`Polynomial.logHeight_eq_finsupp` nor MvPolynomial.logHeight_eq_finsupp is
therefore definitional. Prove Finsupp.mulHeight_coe_eq:
Height.mulHeight ⇑x=Finsupp.mulHeight x with no finiteness on the index type, and
derive Finsupp.logHeight_eq_log_finsuppMulHeight:
Finsupp.logHeight x=Real.log (Finsupp.mulHeight x); both polynomial log bridges
go through this identity. Also prove Finsupp.mulHeight_eq_mulHeight_comp: the height
is Height.mulHeight (x ∘ e) for any injective e:ι→α from a finite ι whose range
contains the support; and invariance of the Finsupp height under multiplication by a scalar c≠0. Then
prove the dictionary for both polynomial heights, scaling invariance for nonzero scalars, height 1
for constants and monomials, height of X−a equal to Height.mulHeight₁ a,
injective variable renaming and placement in one coordinate. Prove the tuple sum bound
for w:κ→K, a nonempty finset s and f:α→ι→κ with
finite ι, κ, H(i ↦ Σ_(a∈s) w(f a i))≤#s^totalWeight(K)·H(w); sums of coordinates
of one projective point cost #s^totalWeight(K). Prove its signed form
Height.mulHeight_sum_sign_comp_le, with summands multiplied by ε a i∈{1,−1},
from the unsigned bound and Mathlib's Segre relation `Height.mulHeight_fun_mul_eq`
by doubling the alphabet (the tuple (1,−1) has height 1), and the logarithmic
forms. The naive two-tuple bound H(x+y)≤C·H(x)H(y) is false for every C, since
scaling y fixes its right-hand side; state that as a theorem over ℚ: for x=(1,0)
and y=(0,c), H(x)H(y)=1 while H(x+y)=H(1,c)=mulHeight₁ c is unbounded in c∈ℚ. The global step
needs that a nonzero tuple has local factor 1 at all but finitely many
nonarchimedean values, which Mathlib proves only as the private
`Height.hasFiniteMulSupport_iSup_nonarchAbsVal`; reprove it or reach it with
`import all`. The product bound H(fg)≤N^totalWeight(K)H(f)H(g) with
N=min(deg f,deg g)+1 is Tau Ceti's `Polynomial.mulHeight_mul_le`
(`TauCeti/NumberTheory/Height/Polynomial/Basic.lean`); Mathlib's
`Height.mulHeight_linearMap_apply_le` charges the cardinality of the whole source
index and does not give this constant. The lower Gelfond bound below retains its
number-field hypotheses. The matrix height `matrixMulHeight A` is Tau Ceti's
`Matrix.mulHeight` (`TauCeti/NumberTheory/Height/Matrix.lean`), Height.mulHeight
of the entry tuple on m×n for finite m,n, with `Matrix.logHeight` and its
projective, scaling and reindexing API; a linear form uses Height.mulHeight of
its coefficient tuple. matrixMulHeight_mul_le, H(AB)≤(#n)^totalWeight(K)H(A)H(B)
for a nonempty finite inner index n, is Tau Ceti's `Matrix.mulHeight_mul_le` (same
file), proved by the tuple sum bound on the Segre tensor of the entries
indexed by (m×n)×(n×p). Matrix entry height is distinct from row-space Plücker
height. Over number fields, all relative coefficient and entry heights raise to
[L:K] on extension; their absolute versions are the degree roots from §0.2.
(P22 §3.2, Definition 3.2.1; BG06 §1.6, Lemma 1.6.3 and §2.8,
Remark 2.8.7; Mathlib Height.mulHeight_linearMap_apply_le and
Polynomial.gaussNorm_mul.)

**Checks.**

- Over ℚ, X+1 has coefficient height 1 and (X+1)² has height 2, meeting the convolution factor 2; coefficient height is not multiplicative.
- For f=g=1+X the coefficients 1, 2, 1 of fg are sums over 1, 2, 1 pairs; with N=2 slots, coefficients 0 and 2 each use one zero-padding slot.
- A one-row matrix (1,2) has relative entry height 2 over ℚ and 4 over ℚ(i); its line has absolute Euclidean height √5. These are different height objects.
- The zero and empty coefficient or entry tuples have projective height 1. A matrix product with empty inner index is zero; (#n)^totalWeight(K)=0 over ℚ, so the product bound requires n nonempty.
- The form (1/3,1/3) has projective coefficient height 1; appending a coordinate 1 gives affine height 3. Absolute heights keep these values after field extension.

*Needs:* Mathlib Height, Finsupp, Gauss norms and §0.2 for the absolute adapters.

Nonzero polynomials with disjoint variable sets satisfy h(PQ)=h(P)+h(Q). (P22, Exercise 3.3, p. 85.)

For nonzero integer P viewed over ℚ, h(P)≤log maxμ|Pμ|, with equality for primitive coefficient vectors. (P22, §3.5.2, p. 98.)

For a,b∈ℕ, binom(a,⌊a/2⌋)binom(b,⌊b/2⌋)≤binom(a+b,⌊(a+b)/2⌋). (P22, Lem. 3.2.8, p. 83.)

Use §0.3’s central-binomial estimate binom(d,⌊d/2⌋)√(d+1)≤2ᵈ. (P22, Lem. 3.2.9, p. 83.)

Complex polynomials in n variables satisfy ‖f‖∞‖g‖∞≤2^(degreeOf 1 (fg)+⋯+degreeOf n (fg))‖fg‖∞, the exponent being the sum of the partial degrees of fg, not its total degree. In one variable this reads ‖f‖∞‖g‖∞≤2^deg(fg)‖fg‖∞, Tau Ceti's `Polynomial.prod_supNorm_le_two_pow_mul_supNorm_prod` (`TauCeti/Analysis/Polynomial/SupNorm/Factor.lean`). (P22, Lem. 3.2.10, p. 84.)

For nonzero f,g in n variables over a number field of degree D, h(f)+h(g)≤h(fg)+D(degreeOf 1 (fg)+⋯+degreeOf n (fg))log 2. In one variable this is h(f)+h(g)≤h(fg)+D deg(fg)log 2, Tau Ceti's `Polynomial.logHeight_add_logHeight_le_logHeight_mul_add` (`TauCeti/NumberTheory/Height/Polynomial/Factor.lean`). (P22, Prop. 3.2.12, pp. 84-85.)

For nonzero univariate P over a number field K, β∈K and r≥deg P, prove ordβ(P)h(β)≤h(P)+[K:ℚ]r log 2. If r h(β)≥σ⁻¹(h(P)+4r[K:ℚ]), σ>0, then the index is ≤σ. (P22, Lem. 3.4.3, pp. 90-91.)

*Needs:* §1.2.

For finitely many polynomials over an integral domain with absolute value v, v([Xᵐ]∏ₖfₖ)≤2^(ΣⱼdegreeOf j(∏ₖfₖ))∏ₖmaxa v([Xᵃ]fₖ). (P22, p. 84.)

The univariate coefficient-height adapter agrees with the multivariate adapter after placement in one coordinate. (P22, §3.4.6, p. 93.)

Use `Finsupp.logHeight`; `Height`: `mulHeight`, `logHeight₁_eq_logHeight`, `Height.mulHeight_fun_mul_eq`, `Height.mulHeight_smul_eq_mulHeight`, `logHeight₁`, `Height.mulHeight_comp_equiv`; `NumberField`: `NumberField.mulHeight_eq`, `instAdmissibleAbsValues`, `totalWeight_eq_finrank`; `Rat.mulHeight_eq_max_abs_of_gcd_eq_one`; `Polynomial`: `supNorm`, `mahlerMeasure_mul`, `mahlerMeasure_le_sqrt_natDegree_add_one_mul_supNorm`, `supNorm_le_choose_natDegree_div_two_mul_mahlerMeasure`, `gaussNorm_mul`, `pow_rootMultiplicity_dvd`, `toMvPolynomial`; `NumberField.InfinitePlace`: `embedding`, `mult`; `MvPolynomial.degreeOf`.

### 1.3a Spherical heights of multihomogeneous forms

Let `K` be a number field, `N ≥ 1`, `ℓ ≥ 1`, and `P ∈ K[s_1, …, s_ℓ]` a nonzero polynomial in `ℓ` groups `s_i = (s_{i,1}, …, s_{i,N})` of `N` variables, homogeneous of degree `e_i` in the group `s_i`. Let `S^{2N−1} ⊂ ℂ^N` be the unit sphere of the standard Hermitian norm and `ν_N` the normalised spherical measure on it: Mathlib's `MeasureTheory.Measure.toSphere` of the Lebesgue measure of `ℂ^N ≅ ℝ^{2N}`, divided by its total mass `2N·vol(unit ball)`. This is the normalised rotation-invariant measure of BanachSpaceTheory B7 on the unit sphere of `ℝ^{2N}`, invariant under every linear isometry, in particular under the unitary group. For an embedding `σ : K → ℂ` and a finite place `𝔭` of `K` put `m^sph_σ(P) = ∫_{(S^{2N−1})^ℓ} log |σ(P)(u_1, …, u_ℓ)| dν_N(u_1)⋯dν_N(u_ℓ)`, let `|P|_𝔭` be the largest `|·|_𝔭` of a coefficient of `P` (the Gauss norm), and put `h_sph(P) = (1/[K:ℚ]) · (Σ_𝔭 log |P|_𝔭 + Σ_σ m^sph_σ(P))`, where `|·|_𝔭` is ideal-normalised and the sum over `σ` counts conjugate embeddings separately. The Gauss norm `|P|_𝔭` is Mathlib's `MvPowerSeries.gaussNorm` of `P`, viewed as a power series, for the absolute value `|·|_𝔭` and the weights `1`. Write `harmonic(k) = Σ_{j=1}^{k} 1/j`, so `harmonic(0) = 0`.

Prove: (i) `log |σ(P)|` is integrable on `(S^{2N−1})^ℓ` for the product measure `ν_N^{⊗ℓ}`, so that `m^sph_σ(P)` is the integral of an integrable function; `h_sph(aP) = h_sph(P)` for `a ∈ K^×`; and `h_sph(P)` does not change when `K` is replaced by a finite extension; (ii) `h_sph(PQ) = h_sph(P) + h_sph(Q)` for nonzero `P`, `Q` multihomogeneous in the same `ℓ` groups; (iii) if `ℓ = 1` and `P` has degree `e`, then `|σ(P)(u)| ≤ exp(m^sph_σ(P) + (e/2)·harmonic(N − 1))` for every `u ∈ S^{2N−1}`.

For (i), `log |σ(P)|` is bounded above on the compact `(S^{2N−1})^ℓ`, and the averaging in the route of (iii), applied to one group of variables at a time, at a point where `σ(P) ≠ 0`, bounds the integral of its negative part (Tonelli for nonnegative functions). Scaling: `m^sph_σ(aP) = log |σ(a)| + m^sph_σ(P)`, and the product formula (Mathlib `NumberField.prod_abs_eq_one`). Extension: each `σ` has `[L:K]` extensions to `L`, and the Gauss norms at the primes of `L` above `𝔭` are those at `𝔭`, the local degrees adding up to `[L:K]`. For (ii), the Gauss norm is multiplicative: Mathlib's `MvPowerSeries.gaussNorm_mul_eq_mul`, whose dominance hypothesis holds at the lexicographically least exponents at which `P` and `Q` attain their Gauss norms (or `Polynomial.gaussNorm_mul` after a Kronecker substitution into one variable); and `log |PQ| = log |P| + log |Q|`, both terms being integrable by (i).

For (iii) with `N = 1`, `|σ(P)|` is constant on `S^1` and (iii) is an equality. Let `N ≥ 2` and `u ∈ S^{2N−1}` with `σ(P)(u) ≠ 0` (otherwise there is nothing to prove). For `x ∈ S^{2N−1}` write `x = ξ·u + x′` with `ξ = Σ_k ū_k x_k` and `x′ ⊥ u`, and for real `θ` let `V_θ` be the unitary map of `ℂ^N` that fixes `u` and multiplies every vector orthogonal to `u` by `e^{iθ}`, so that `V_θ x = ξ·u + e^{iθ}x′`. The polynomial `g(λ) = σ(P)(ξ·u + λx′)` has `g(0) = ξ^e·σ(P)(u)` and `g(e^{iθ}) = σ(P)(V_θ x)`; factoring it and applying Mathlib's `circleAverage_log_norm_sub_const_eq_posLog` gives, when `ξ ≠ 0`, `e·log |ξ| + log |σ(P)(u)| ≤ (1/2π)·∫_0^{2π} log |σ(P)(V_θ x)| dθ`. Integrate over `x` for `ν_N`. Each `V_θ` is a linear isometry and preserves `ν_N`, so the right side integrates to `m^sph_σ(P)` (Tonelli, the integrand being bounded above). On the left, `∫ log |Σ_k ū_k x_k| dν_N(x) = −½·harmonic(N − 1)`: the spherical mean of the logarithm of a linear form of norm `1` (Philippon 1991, Proposition 4, p. 266). This gives `log |σ(P)(u)| ≤ m^sph_σ(P) + (e/2)·harmonic(N − 1)`.

(Philippon 1991, §1, pp. 257–258, for the means of `log |P|` over products of unit spheres, compared with the Mahler measure in Théorème 1, p. 255, and Corollaire 2, p. 264, which give the integrability in (i); §2, pp. 265–266 and 273, for the height of a form as the sum of its local measures, independent of a scalar factor by the product formula, displayed there with the Mahler measure at the infinite places; the invariance under extension and (ii) are derived here from the definition. BGS94, Corollary 1.4.3 and (1.4.10), as quoted in Bost 2001, proof of (4.29), for (iii).)

**Checks.**

- `N = 1`: `S^1` is the unit circle, `σ(P) = σ(a)·∏_i s_{i,1}^{e_i}` has constant modulus `|σ(a)|` on `(S^1)^ℓ`, `harmonic(0) = 0`, and (iii) is an equality when `ℓ = 1`.
- Over `ℚ`, `P = s_{1,1}` and `2P` have the same spherical height: at the place `2` the Gauss norm contributes `log |2|_2 = −log 2`, and the spherical mean contributes `+log 2`. Dropping the finite places would make the height depend on the scalar.
- The sphere, not the torus: for `N = 2` and `P = s_{1,1}s_{1,2}`, `|P| = 1` on the torus `|s_{1,1}| = |s_{1,2}| = 1`, which lies outside `S^3`, while `sup_{S^3} |P| = ½`, attained where `|s_{1,1}| = |s_{1,2}| = 2^{−1/2}`. The Mahler measure of a polynomial in several variables is the mean of `log |P|` over the torus (in one variable, Mathlib's `Polynomial.mahlerMeasure`, the measure used in §0.2); the spherical mean is a different normalisation.

*Needs:* Mathlib `MeasureTheory.Measure.toSphere`, `MvPowerSeries.gaussNorm`, `MvPowerSeries.gaussNorm_mul_eq_mul`, `Polynomial.gaussNorm_mul`, `circleAverage_log_norm_sub_const_eq_posLog`, `NumberField.prod_abs_eq_one`; BanachSpaceTheory B7 (the normalised spherical measure with its rotation invariance).

### 1.4 Wronskians and separation of variables

This section consumes Tau Ceti's Hasse Wronskian `Polynomial.hasseWronskian` with the API listed under the Tau Ceti supplier contract: det(Dᵏgₗ) with rows 0≤k<m over a commutative ring, the empty determinant 1, the factorial comparison with the ordinary Wronskian, g₀g₁′−g₀′g₁ for two members, sign under permutations, coefficient maps, vanishing on dependent families over a domain in every characteristic, and the nonvanishing criterion over a field of characteristic zero. (P22, §3.3, Def. 3.3.1, Lem. 3.3.2, Prop. 3.3.3, Remark 3.3.6, pp. 85-87.)

**Checks.**

- W(1, X, X^2)=1 over ℚ.
- W(X, 2X)=0.
- W(1, X)=1.
- The classical Wronskian det(derivative^[k] g_l) of (1, X, X^2) is 2, not 1: the normalisation matters.
- Over 𝔽₂, 1 and X² are linearly independent but their two-column Hasse Wronskian is zero. The nonvanishing criterion needs characteristic zero.
- Over ℤ/4ℤ the singleton constant 2 is dependent, since 2·2=0, but W(2)=2≠0. A commutative ring is insufficient for dependence to imply vanishing; the characteristic-zero ring ℚ×ℚ has the analogous example (1,0).

#### Degree and multiplicity estimates for polynomial spaces

Prove `natDegree_add_derivative_orders_le`: for a commutative ring R, a family g : Fin ℓ → R[X] and a nonzero Hasse Wronskian W(g), `natDegree W(g) + Σ_{k<ℓ} k ≤ Σ_j natDegree g_j`, that is, deg W(g)+ℓ(ℓ−1)/2≤Σⱼdeg gⱼ; no domain or characteristic hypothesis is needed. Expand the determinant: each term is ±∏ⱼD^(σ(j))gⱼ for a permutation σ of Fin ℓ; the k-th Hasse derivative lowers the degree by at least k or vanishes (Mathlib's lemma `natDegree_hasseDeriv_le` of namespace `Polynomial` and the vanishing of the k-th Hasse derivative of a polynomial of degree less than k, both over any semiring), so a nonzero term has every factor nonzero, which forces deg gⱼ≥σ(j) for every j, and its degree is at most Σⱼdeg gⱼ−Σₖk because the degree of a product is at most the sum of the degrees, zero divisors among the coefficients only lowering it. The nonvanishing hypothesis is needed: for g=(1,1) the Wronskian is 0 and 0+1≤0 fails. Over ℤ the family (1, X, X²) has W=1 and gives the equality 0+3=0+1+2. When every deg gⱼ≤d this gives natDegree W(g)+ℓ(ℓ−1)/2≤ℓd, and the coarse bound natDegree W(g)≤ℓd holds even for a zero Wronskian: it is Tau Ceti's `MvPolynomial.degreeOf_genWronskian_le` read through `MvPolynomial.genWronskian_single_toMvPolynomial` and `Polynomial.degreeOf_toMvPolynomial`. (Derived here from the determinant of P22, Def. 3.3.1, p. 85, and the degree bound for Hasse derivatives; Mathlib's `Polynomial.natDegree_wronskian_lt_add` is the case ℓ=2.)

Let V≤K[X] have dimension ℓ with a basis b indexed by Fin ℓ, let 0≠f∈V and a∈K, and let m be the root multiplicity of f at a. Prove that (X−a)^((m+1)−ℓ) divides W(b), over every field; the exponent uses natural subtraction, so it is max(0, m−ℓ+1). Extend f to a basis c of V with c₀=f. By the Leibniz rule for Hasse derivatives, (X−a)^m∣f gives (X−a)^(m−k)∣Dᵏf in every characteristic, so each entry of the column of f in W(c) is divisible by (X−a)^(m−(ℓ−1)). Since W is multilinear and alternating in its columns, W(c)=det(P)·W(b) for the change-of-basis matrix P, a nonzero constant; Tau Ceti's `Polynomial.hasseWronskian_update_add_smul` and `Polynomial.hasseWronskian_comp_perm` are its elementary cases. The same identity makes the root multiplicity of W(b) at a independent of the basis, and `Polynomial.hasseWronskian_map` with Mathlib's lemma `eq_rootMultiplicity_map` of namespace `Polynomial` makes it invariant under an injective homomorphism of coefficient fields; neither invariance needs a characteristic hypothesis. Do not require every vector of V to vanish to order m. (Derived here from P22, Def. 3.3.1, p. 85.)

Over a field of characteristic zero W(b)≠0 by `Polynomial.hasseWronskian_ne_zero_of_linearIndependent`, so the divisibility gives the numerical bound rootMultiplicity a W(b)≥(m+1)−ℓ. Prove `sum_multiplicity_lower_bounds_le_natDegree`: for a finite set S of points with a nonzero f_a∈V at each a∈S, Σ_(a∈S)((mult_a f_a+1)−ℓ)≤natDegree W(b), by summing the numerical bounds and using that the root multiplicities of the nonzero W(b) at distinct points sum to at most its degree. Characteristic zero is needed for the numerical bounds: over 𝔽₂ with V=span(1,X²), f=X² and a=0, the bound is (2+1)−2=1, while W(b)=0 has root multiplicity 0. The zero-dimensional space has no nonzero f, and the empty set of points gives the empty sum. (Derived here; the inputs are P22, Prop. 3.3.3, p. 86, through `Polynomial.hasseWronskian_ne_zero_of_linearIndependent`, and Mathlib's lemmas `count_roots` and `card_roots'` of namespace `Polynomial`.)

**Checks.**

- For ℓ=1 the multiplicity bound is an equality: W(b)=b₀ is a nonzero multiple of f.
- For V=span(1,X^m), m≥1, and f=X^m, W(1,X^m)=mX^(m−1) has root multiplicity m−1=(m+1)−2 at zero over ℚ, so the bound is attained.
- For V=span(1,X,…,X^(ℓ−1)) the Hasse Wronskian is the unitriangular determinant 1, and the degree estimate is the equality 0+ℓ(ℓ−1)/2=Σ_(j<ℓ)j.
- For ℓ=2 the degree estimate reads natDegree W(g₀,g₁)+1≤natDegree g₀+natDegree g₁ for a nonzero Wronskian, which is Mathlib's `Polynomial.natDegree_wronskian_lt_add`.
- Over 𝔽₂ with V=span(1,X²) and f=X², the divisibility X∣W(b)=0 holds while the numerical bound 1≤0 fails: characteristic zero is used only for the numerical consequences.

The generalized Wronskian is Tau Ceti's `MvPolynomial.genWronskian`, det(∂^(Dₖ)fₗ) for derivative rows D : Fin m → σ →₀ ℕ, with the API listed under the Tau Ceti supplier contract. An admissible row family satisfies |Dₖ|≤k with indices starting at 0; admissibility is a hypothesis of the criterion, not part of the definition. The determinant and map identities hold over a commutative ring; the vanishing implication needs an integral domain R and dependence over R, for every row family; admissibility and characteristic zero are needed only for the converse. (P22, Def. 3.3.5, p. 87.)

**Checks.**

- W_(0, e₀)(x₀, x₁)=−x₁: the rows are (x₀, x₁) and (1, 0).
- For m=0 the generalized Wronskian is 1.
- W_D(x_0, x_0)=0 for every D.
- W_(0, e₀)(1, x₀)=1, the one-variable Wronskian W(1, X).
- Over ℤ/4ℤ the dependent singleton C 2 and row order 0 give W_(0)(C 2)=C 2≠0.

The multivariable results of P22 §§3.3–3.4 that Roth's lemma uses are consumed from Tau Ceti, with the statements given under the supplier contract: the generalized Wronskian criterion over a field of characteristic zero, `MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero` (P22, Thm. 3.3.7, p. 87), proved through the Kronecker substitution of P22, Exercise 3.5, p. 89 (the weights Bʲ with B larger than every partial degree separate the exponents of the family by uniqueness of base-B expansions; Tau Ceti allows any separating weight and takes the chain rule in Hasse form at a point); the separation of one variable, `MvPolynomial.exists_sum_mul_linearIndependent` (P22, Lem. 3.3.8, p. 88), with no hypothesis P≠0 since the zero polynomial is the empty sum; the factorisation of the separated determinant, `MvPolynomial.det_hasseDeriv_sum_mul_toMvPolynomial` (P22, Lem. 3.3.9, pp. 88-89); the partial-degree bound `MvPolynomial.degreeOf_genWronskian_le` (P22, §3.4.5, p. 91); the height bound `MvPolynomial.logHeight_det_hasseDeriv_le` (P22, §3.4.6, pp. 92-93), in which totalWeight K=[K:ℚ] for a number field by Mathlib's `NumberField.totalWeight_eq_finrank`; and the sum estimate `TauCeti.mul_min_le_sum_max_sub_div`, whose case m=k+1 is P22, Lem. 3.4.8 and Exercise 3.7, pp. 94-95.

Prove the height bound in the form used by Roth's lemma: for a number field K of degree D, P≠0 in finitely many variables with degreeOf j P≤rⱼ, Σⱼrⱼ≤2r₁ and m≤r₁+1, every m×m determinant W of Hasse derivatives of P satisfies h(W)≤m(h(P)+4r₁D). Derive it from `MvPolynomial.logHeight_det_hasseDeriv_le` with log m!≤m·log m≤m(m−1)≤m·r₁ and 1+4·log 2<4. Under the degree-ratio hypotheses of Roth's lemma, rⱼ₊₁≤σrⱼ with σ≤1/2 gives Σⱼrⱼ≤2r₁, and m=s+1 with s≤rₙ≤r₁ gives h(W)≤(s+1)(h(P)+4r₁D). For m=0 the determinant is 1 and both sides vanish. (P22, §3.4.6, pp. 92-93.)

*Needs:* §1.3.

Use `Polynomial`: `hasseDeriv`, `wronskian`, `factorial_smul_hasseDeriv`; `Matrix.det_apply`; `MvPolynomial`: `aeval`, `pderiv`, `degreeOf`, `vars`; `MvPowerSeries.gaussNorm_mul_le`; `IsNonarchimedean.apply_sum_le`; `NumberField`: `totalWeight_eq_finrank`, `mulHeight_eq`.

### 1.5 Roth’s index estimate and auxiliary polynomial

For K a number field, n≥1, P≠0, β∈Kⁿ, 0<σ≤1/2 and positive rᵢ, assume degreeOf i P≤rᵢ, rᵢ₊₁≤σrᵢ and rᵢh(βᵢ)≥σ⁻¹(h(P)+4nr₁[K:ℚ]). Then Indβ,r(P)≤2nσ^(1/2^(n−1)); this is Roth's lemma, Tau Ceti's `TauCeti.weightedIndex_le_of_logHeight_le` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/IndexEstimate.lean`). (P22, Thm. 3.4.1, pp. 90-94.)

*Needs:* §1.3; §1.4; §1.2.

For positive integer rᵢ and 0<ε<1, count the dᵢ∈{0,…,rᵢ} with Σᵢdᵢ/rᵢ≤(n/2)(1−ε): there are at most ∏ᵢ(rᵢ+1)exp(−ε²n/4). (P22, Lem. 2.6.4, pp. 69-70.)

For algebraic α of degree d, 0<ε<1 and n≥1 with exp(ε²n/4)≥2d, there is, for every positive rᵢ, a nonzero P∈ℤ[X₁,…,Xₙ] with partial degrees ≤rᵢ, diagonal index ≥(n/2)(1−ε) and |Pμ|≤C^(Σrᵢ) for C=12b max(1,house α), where b is Fα’s leading coefficient. This is Tau Ceti's `TauCeti.exists_roth_auxiliary_polynomial` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/Auxiliary/Basic.lean`), which assumes only ε≥0 and 2d≤exp(ε²n/2), for any integer b≥1 with bα integral; the constant 12b max(1,house α) is the one proved there. (P22, Thm. 2.6.5, pp. 70–72, whose part (iii) bounds the height by (4H(α))^(r₁+⋯+rₙ) instead; the one-variable construction is E19, ch. 6, Lem. 6.10 and its proof, pp. 118–119, whose bound (6b max(1,house α))^(d(1+ε⁻¹)r) is for the largest coefficient; §1.1 consumes the length form with 48b.)

*Needs:* §0.3; §1.2.

Every infinite S⊆ℚ contains β₁,…,βₙ with h(β₁)≥L and h(βᵢ₊₁)≥M h(βᵢ), for n≥1 and arbitrary real L,M. (P22, §3.5, p. 97.)

For n≥1, 0<ε<1/12, σ=(5ε/4)^(2^(n−1)), C₁≥0, M≥2/σ and L>0 with L≥σ⁻¹(5C₁/2+5n), take h(β₁)≥L, h(βᵢ₊₁)≥M h(βᵢ), D≥5h(βₙ), rᵢ=⌊D/h(βᵢ)⌋. Then rᵢ≥1, Σrᵢ≤2D/L and rᵢ₊₁≤σrᵢ; if H≤C₁Σrᵢ, then σ⁻¹(H+4nr₁)≤rᵢh(βᵢ). (P22, §3.5.2, pp. 97-99.)

For an integer P with positive degree bounds rᵢ, Σrᵢ≤2D/L, log|Pμ|≤C₁Σrᵢ, C₁≥log 2, diagonal index ≥(n/2)(1−ε) and index at β∈ℚⁿ ≤5nε/2, choose a Hasse derivative Q of P with Q(β)≠0, diagonal index ≥(1/2−3ε)n and log|Qμ|≤4C₁D/L. Partial degrees stay ≤rᵢ. (P22, Lem. 3.5.7, p. 99.) This is Tau Ceti's `TauCeti.exists_roth_hasseDeriv` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/DerivativeSelection.lean`), for every ε≥0.

*Needs:* §1.2.

Suppose Q∈ℤ[X₁,…,Xₙ] has partial degrees ≤rᵢ with rᵢ≥1, diagonal index at α∈ℝ ≥t≥0, |βᵢ−α|≤H(βᵢ)⁻κ for β∈ℚⁿ, κ≥0, and rᵢh(βᵢ)≥D′≥0. If Q(β)≠0, then log|Q(β)|≤log maxμ|Qμ|+Σrᵢ(log 2+log max(1,|α|))+2Σlog(rᵢ+1)−κD′t. (P22, §3.5.3, pp. 100-102; P22, Exercise 3.10, p. 104.)

*Needs:* §1.2.

For Q∈ℤ[X₁,…,Xₙ], partial degrees ≤rᵢ and Q(β)≠0 at β∈ℚⁿ, log|Q(β)|≥−Σᵢrᵢ log den(βᵢ); this is Tau Ceti's `TauCeti.neg_sum_mul_log_den_le_log_abs_eval` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/ValueBounds.lean`). (P22, §3.5.3, pp. 99-100.)

Use `Matrix.det_apply`; `Real`: `abs_exp_sub_one_sub_id_le`, `add_one_le_exp`; `isIntegral_leadingCoeff_smul`; `NumberField`: `house`, `finite_setOfPred_mulHeight₁_le`; `Height`: `logHeight₁`, `mulHeight₁`; `Rat.mulHeight₁_eq_max`.

### 1.6 Roth’s theorem and binary forms

For real algebraic α and κ>2, the set {ξ∈ℚ:|ξ−α|≤H(ξ)⁻κ} is finite; this is Roth's theorem, Tau Ceti's `IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/Theorem.lean`), which needs no irrationality hypothesis. Its proof supplies no height bound or enumeration. (E19, ch. 6, Thm. 6.2, Exercise 6.1, p. 110; P22, Thm. 3.0.1, §3.5, pp. 73.)

*Needs:* §1.5; §1.3.

For the same α,κ there is c>0 with |ξ−α|≥cH(ξ)⁻κ for every ξ∈ℚ with ξ≠α; this is `IsAlgebraic.exists_pos_mul_mulHeight₁_rpow_neg_le_abs_sub` (same file), and the method does not compute c. (E19, ch. 6, Thm. 6.2, Exercise 6.1, p. 110.)

For any complex algebraic α and κ>2 there is c>0 with this inequality for all ξ∈ℚ∖{α}; this is `IsAlgebraic.exists_pos_mul_mulHeight₁_rpow_neg_le_norm_sub` (same file). (E19, ch. 6, Thm. 6.2, p. 110.)

*Needs:* §1.1.

For real algebraic α and p>2, ¬LiouvilleWith p α, hence μ(α)≤2; this is Tau Ceti's `IsAlgebraic.not_liouvilleWith` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/Theorem.lean`). Rational α still has μ(α)=1. (E19, ch. 6, Exercise 6.1, Thm. 6.2, pp. 109-110.)

Prove `transcendental_tsum_inv_pow_three_pow`: for every integer b≥2, Σk≥1 b^(−3ᵏ) is transcendental. (E19, ch. 6, Exercise 6.5, p. 132.)

*Needs:* §1.1.

A nonzero complex binary form of degree d with no squared linear factor and no Y factor is a₀∏i=1..d(X−αᵢY), with a₀≠0 and distinct αᵢ. (E19, ch. 6, Thm. 6.3, p. 111.)

For a square-free integer binary form F of degree d≥3 and κ>2, there is c>0 with |F(x,y)|≥c max(|x|,|y|)^(d−κ) whenever F(x,y)≠0. (E19, ch. 6, Thm. 6.3, pp. 111-112.) This is the Thue–Roth inequality, Tau Ceti's `MvPolynomial.IsHomogeneous.exists_pos_mul_max_abs_rpow_le_abs_eval` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/BinaryForm.lean`), stated there for every degree d.

An integer binary form whose F(X,1) has at least three distinct complex zeros has a square-free integer binary divisor of degree ≥3. (E19, ch. 6, Corollary 6.4, p. 112.) This is Tau Ceti's `MvPolynomial.IsHomogeneous.exists_dvd_isHomogeneous_not_sq_dvd` (`TauCeti/RingTheory/Polynomial/BinaryForm.lean`), whose divisor has degree equal to the number of distinct complex zeros of F(X,1).

thue_equation_finite: for such a binary form and m∈ℤ∖{0}, F(x,y)=m has finitely many integer solutions; this is Tau Ceti's `MvPolynomial.IsHomogeneous.finite_setOf_eval_eq_of_three_le_card_roots` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/BinaryForm.lean`). Effective bounds are developed in Layer 4. (E19, ch. 6, Corollary 6.4, pp. 112-113.)

Use `Height.mulHeight₁`; `Irrational`, `LiouvilleWith`, `Transcendental`; `LiouvilleWith.irrational`; `NumberField.finite_setOfPred_mulHeight₁_le`; `MvPolynomial.IsHomogeneous`; `Polynomial`: `homogenize`, `C_leadingCoeff_mul_prod_multiset_X_sub_C`, `IsPrimitive`; `IsAlgClosed.card_roots_eq_natDegree`; `Rat.mulHeight₁_eq_max`; `Polynomial.IsPrimitive.Int.dvd_iff_map_cast_dvd_map_cast`.

### 1.7 Block substitution and nonzero jets

For block-linear substitution Xₕₗ=Σa AₕₗaYₕa over a commutative semiring, set c_(e,k)=[Tᵏ]∏ₕₗ(Σa AₕₗaTₕa)^eₕₗ. If c_(e,k)≠0, then Σa kₕa=Σₗeₕₗ in every block. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- Over ℚ, the coefficient of X₀X₁ in (X₀+X₁)² is 2.
- Over ℚ, the coefficient of X₀ in (X₀+X₁)² is zero.
- The coefficient for e=k=0 is 1 even for an empty substitution matrix; the empty product has value 1.

For that substitution, D_Yᵏ((D_XⁱF)(AY))=Σe∈E(k) c_(e,k)∏ₕₗbinom(iₕₗ+eₕₗ,iₕₗ)(D_X^(i+e)F)(AY), where E(k) consists of nonnegative e with Σₗeₕₗ=Σa kₕa in each block. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- For F=X₀² over ℚ, D¹((D¹F)(2Y))=4; omitting the composition binomial coefficient would give 2.
- Substituting X↦0 into D⁰(X²+1) gives 1; its positive-order Hasse derivative is zero.

*Needs:* §1.2.

A nonzero substituted jet at y forces some original jet D^(i+e)F(Ay)≠0 with the same block-degree equations e∈E(k). (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- For F=X₀−X₁ and X₀=X₁=Y over ℚ, the composed polynomial is zero although D_(1,0)F=1 and D_(0,1)F=−1.
- For the identity substitution and F=X², the zero-order jet evaluated at 2 is 4.

For block-homogeneous F of degrees dₕ over a commutative semiring, DʲF≠0 forces Σₗjₕₗ≤dₕ and gives residual block degrees dₕ−Σₗjₕₗ. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- For F=X_(0,0)²X_(1,0) over ℚ, D_(1,0)F=2X_(0,0)X_(1,0), of residual block degrees (1,1).
- D³(X²)=0 over ℚ, although 3≤2 is false; nonzero cannot be omitted from the order bound.

*Needs:* §1.2.

If every supported monomial of F has block degree ≤dₕ, each individual parameter degree of F(AY) is ≤dₕ. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- Substituting X₀=X₁=Y into X₀X₁ gives Y², with individual Y-degree 2, although each original individual degree is 1.
- For the zero polynomial over ℚ, every individual degree is zero.

For block-homogeneous H of degrees δₕ, a nonzero value H(x) with zero block xₕ forces δₕ=0. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- For H=X_(0,0)² over ℚ, H evaluated at the zero block is 0.
- A constant polynomial 3 on one empty block evaluates to 3.

Replacing blocks of degree 0 by arbitrary vectors preserves H(x), simultaneously in all such blocks. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- For H=X_(1,0)² over ℚ, H(0,2)=H(−3,2)=4.
- For H=1+X over ℚ, H(0)=1 but H(−1)=0: nonzero evaluation at zero does not imply independence without homogeneity.

Use `MvPolynomial`: `IsWeightedHomogeneous`, `isWeightedHomogeneous_X`, `eval₂_monomial`, `eval_eval₂`, `as_sum`, `degreeOf_le_iff`, `eval₂Hom_eq_zero`, `eval₂_congr`; `MvPolynomial.IsWeightedHomogeneous`: `C_mul`, `sum`, `pow`, `prod`; `Finsupp.instLocallyFiniteOrder`.

### Examples

The divided Wronskian of (1,X,X²) is 1, while the ordinary determinant is 2. Interchanging (1,X) gives W(X,1)=−1. The weighted index of X₀X₁ at zero with weights (1,2) is 3/2. In characteristic two X²−X vanishes at every integer image, so integer-grid nonvanishing requires characteristic zero.

### Dependencies

Layer 0 heights, Northcott and Siegel; Mathlib Hasse derivatives, coefficient operations, matrices and finite-dimensional linear algebra; for §1.3a, BanachSpaceTheory B7 (the normalised spherical measure and its invariance under linear isometries) and Mathlib's spherical measure, Gauss norms and circle averages.

## Layer 2: subspace theorems and multiplicative groups

### 2.1 Linear forms, general position and absolute values

General position `InGeneralPosition` is Tau Ceti's `TauCeti.InGeneralPosition` (`TauCeti/LinearAlgebra/LinearIndependent/GeneralPosition.lean`): for coefficient vectors Lᵢ in n variables over a field, `InGeneralPosition L` asserts linear independence of every subfamily of n distinct members. This permits r<n, although the product theorems require r≥n. (E19, ch. 7, §7.1, Thm. 7.4, p. 140; E19, ch. 7, §7.1, p. 137.)

Its API includes `InGeneralPosition.linearIndependent`: If InGeneralPosition L and S : Finset ι has #S=n then the subfamily (L i)_(i∈S) is linearly independent; InGeneralPosition L↔for every injective e : Fin n→ι, det (fun k j ↦ L (e k) j)≠0; If Fintype.card ι=n then InGeneralPosition L↔LinearIndependent F L; For n=2: InGeneralPosition L↔for all i≠j the vectors L i and L j are linearly independent (no two forms are proportional); If InGeneralPosition L and e : κ→ι is injective then InGeneralPosition (L ∘ e); `InGeneralPosition.smul`: If InGeneralPosition L and c : ι→F with c i≠0 for all i, then InGeneralPosition (fun i ↦ c i • L i); `InGeneralPosition.map`: If σ : F →+* F' is a ring homomorphism of fields and InGeneralPosition L then InGeneralPosition (fun i ↦ σ ∘ L i) (used for Galois transport in Lemma 7.11); If A is an invertible n × n matrix over F and InGeneralPosition L, then InGeneralPosition (fun i ↦ Aᵀ.mulVec (L i)), i.e. general position is preserved by the linear change of variables x ↦ A x; For every n≥1 the n + 1 forms X_1, …, X_n, X_1 + ⋯ + X_n are in general position over any field.

**Checks.**

- Over ℚ with n=2, the family ![![1,0], ![0,1], ![1,1]] is in general position.
- Over ℚ with n=2, the family ![![1,0], ![0,1], ![1,0]] (a repeated form) is not in general position.
- Over ℚ with n=3, the family X_1, X_2, X_1 + X_2, X_3 is pairwise linearly independent but not in general position (a definition by pairwise independence would accept it).
- Over any field, the n standard coordinate forms (ι=Fin n) are in general position; with #ι=n general position is exactly linear independence.
- Over ℝ the three forms x_1 + √2x_2 + √3x_3, x_1 − √2x_2 + √3x_3, x_1 − √2x_2 − √3x_3 of Evertse (7.5) are in general position (determinant 4√6≠0).

For n independent linear forms over a valued field, the inverse coefficient matrix gives |x|≤C′ maxᵢ|Lᵢ(x)|, with C′=n max(1,maxᵢⱼ|(L⁻¹)ᵢⱼ|) at an archimedean place; omit n at a nonarchimedean place. (E19, ch. 7, Lem. 7.5, p. 141; E19, ch. 8, Lem. 8.9, p. 164.)

Every absolute value on ℚ at p or ∞ extends to a number field K and is induced by an embedding into an algebraic closure of ℚₚ or into ℂ, respectively. (E19, ch. 8, §8.1.3, pp. 157–158; E19, ch. 8, Lem. 8.5, p. 160.)

Every continued absolute value on a number field extends to its algebraic closure, with the corresponding embedding into ℂ or an algebraically closed p-adic completion. The embedding must preserve the chosen absolute value. (E19, ch. 8, §8.1.3, p. 158; E19, ch. 8, §8.1.3, Lem. 8.5, p. 160; EF13, §3.1, p. 13.)

For u∈ℚ× and a finite set S of primes, |u|∞∏p∈S|u|p=1 iff u=±∏p∈S p^zₚ with zₚ∈ℤ. For a nonzero integer g the same partial product is ≥1. (E19, ch. 8, Lem. 8.11, p. 165.)

For n≥2 and real α₁,…,αₙ linearly independent over ℚ, with |αₙ| maximal, infinitely many nonzero integer x satisfy |Σαᵢxᵢ|≤|αₙ|n^(n−1)‖x‖∞^(1−n). (E19, ch. 7, Lem. 7.6, p. 142; E19, ch. 2, Corollary 2.6, p. 20.)

*Needs:* §0.0 successive minima and linear forms.

Use `dotProduct`, `AbsoluteValue`, `PadicAlgCl`, `padicNorm`, `spectralNorm_unique_field_norm_ext`, `irrational_sqrt_two`, `norm_image_sub_le_of_norm_deriv_le_segment_01'`; `Matrix`: `linearIndependent_rows_iff_isUnit`, `nonsing_inv_mul`; `IsAlgClosed.lift`; `PadicAlgCl.norm_extends`; `padicNormE.eq_padic_norm'`; `padicNorm.eq_zpow_of_nonzero`; `Rat`: `Rat.mulHeight_eq_max_abs_of_gcd_eq_one`, `mulHeight₁_eq_max`; `Real.infinite_rat_abs_sub_lt_one_div_den_sq_of_irrational`; `Height.mulHeight₁`.

### 2.2 Norm forms

If α₁,…,αₙ in a number field are ℚ-independent, their vectors of values under the complex embeddings are linearly independent. (E19, ch. 7, Lem. 7.10, p. 146.)

Let K=ℚ(θ) have degree d and normal closure with Galois group S_d. For ℚ-independent α₁,…,αₙ in K, the d conjugate linear forms Σσ(αᵢ)Xᵢ are in general position. (E19, ch. 7, Lem. 7.11, p. 147.)

*Needs:* §2.1.

Under the preceding full S_d hypothesis with n<d, the norm equation N_K/ℚ(Σαᵢxᵢ)=c has finitely many integer solutions for every c∈ℚ; c=0 forces x=0. (E19, ch. 7, Thm. 7.9, p. 146; E19, ch. 7, Thm. 7.9, p. 148.)

*Needs:* §2.9.

If an additive module M in a number field contains μ𝓞_L for μ≠0 and a subfield L other than ℚ or an imaginary quadratic field, then N(ξ)=N(μ) has infinitely many ξ∈M, obtained from norm-one units of L. (E19, ch. 7, Thm. 7.13, pp. 149–150; E19, ch. 7, p. 150.)

*Needs:* Mathlib’s Dirichlet unit theorem.

Prove `schmidt_normForm`, Schmidt's norm form theorem in its finiteness direction: for a free finite-rank integer module M inside a number field, all equations N(ξ)=c with c∈ℚ, c≠0, have finitely many solutions if M contains no μ𝓞_L as in the preceding obstruction. This is the implication (i)⇒(ii) of the cited theorem; the converse is the preceding obstruction. It needs the full norm-form theorem, not only the S_d case. (E19, ch. 7, Thm. 7.13, p. 149.)

*Needs:* §2.9.

Use `Module.Basis.extend`; `Algebra`: `discr_not_zero_of_basis`, `discr_eq_det_embeddingsMatrixReindex_pow_two`, `norm_eq_prod_embeddings`, `norm_norm`; `Matrix.linearIndependent_rows_iff_isUnit`; `Polynomial.Gal.galActionHom`; `NumberField.isUnit_iff_norm`.

### 2.3 p-adic approximation and unit equations over ℚ

Let S contain ∞ and finitely many primes, with an algebraic target αₚ in each chosen completion. For κ>2 and C>0 there are finitely many ξ∈ℚ with ∏p∈S min(1,|ξ−αₚ|p)≤CH(ξ)⁻κ. (E19, ch. 8, Thm. 8.6, p. 161; E19, ch. 8, Thm. 8.7, Thm. 8.6, p. 163.)

*Needs:* §2.9.

A nonzero square-free binary form of degree n≥1 over a characteristic-zero field splits over its algebraic closure as a nonzero constant times n pairwise nonproportional linear factors, including a possible Y factor. (E19, ch. 8, Thm. 8.10, p. 165.)

*Needs:* §2.1.

Prove `finite_thueMahler`, Mahler's theorem on Thue–Mahler equations: for a square-free integer binary form of degree ≥3 and finitely many primes p₁,…,p_s, the primitive integer pairs with |F(x,y)|=∏pᵢ^zᵢ, zᵢ∈ℤ, form a finite set. An empty prime set gives |F|=1. (E19, ch. 8, Thm. 8.10, p. 165; E19, ch. 8, Thm. 8.10, p. 166.)

*Needs:* §2.9.

Prove finite_two_term_unit_equation_rat: for a finitely generated Γ≤ℚ× and a,b∈ℚ×, the equation ax+by=1 has finitely many (x,y)∈Γ². (E19, ch. 8, Thm. 8.12, p. 167; E19, ch. 8, p. 167.)

Nondegenerate solutions `IsNondegenerateSolution` are Tau Ceti's `TauCeti.IsNondegenerateSolution` (`TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean`): `IsNondegenerateSolution a x` asserts Σaᵢxᵢ=1 and Σi∈I aᵢxᵢ≠0 for every nonempty index subset I. This includes the full subset. (E19, ch. 8, §8.3, p. 168.)

Its API includes: IsNondegenerateSolution α x→Σ_i α_ix_i=1; IsNondegenerateSolution α x→I.Nonempty→Σ_(i∈I) α_ix_i≠0; IsNondegenerateSolution α x→∀ i, α_i x_i≠0 (singleton subsums); `IsNondegenerateSolution.map`: For a ring homomorphism φ : K →+* K' that is injective on the finitely many elements Σ_(i∈I) α_ix_i, IsNondegenerateSolution α x→IsNondegenerateSolution (φ ∘ α) (φ ∘ x) (the specialisation step of ESS §3); If ι has one element and α_i x_i=1 then IsNondegenerateSolution α x; `IsNondegenerateSolution.restrict`: If Σ_i α_i x_i=1, the subsum over I vanishes, and every nonempty subsum of the complement is nonzero, then restriction to the complement is a nondegenerate solution. Choosing I maximal among vanishing subsets ensures this condition; choosing I minimal does not.

**Checks.**

- Over ℚ with α=(1, 1), x=(1/2, 1/2) is a non-degenerate solution.
- Over ℚ with α=(1, −1, 1), x=(2, 2, 1) solves α·x=1 but is degenerate (the subsum 2 − 2=0); a definition checking only the total sum would accept it.
- With one unknown, x=α⁻¹ is the unique solution and it is non-degenerate.
- For two unknowns, (x, y) is non-degenerate iff αx + βy=1, αx≠0 and βy≠0.

`IsNondegenerateHomogeneousSolution` is Tau Ceti's `TauCeti.IsNondegenerateHomogeneousSolution` (same file): `IsNondegenerateHomogeneousSolution a x` asserts Σaᵢxᵢ=0 and nonvanishing of every proper nonempty subsum. Its projective use requires at least two terms and nonzero coefficients and coordinates. (E19, ch. 8, p. 169.)

Its API includes `IsNondegenerateHomogeneousSolution.sum_eq_zero`: Σ_i α_ix_i=0; `IsNondegenerateHomogeneousSolution.smul`: For λ≠0, IsNondegenerateHomogeneousSolution α x→IsNondegenerateHomogeneousSolution α (λ • x); For ι=Option κ, α none=−1 and x none=1: IsNondegenerateHomogeneousSolution α x↔IsNondegenerateSolution (α ∘ some) (x ∘ some); `IsNondegenerateHomogeneousSolution.merge`: If x_p=βx_q (p≠q) and x is non-degenerate, then dropping x_p and replacing α_q by α_q + βα_p gives a non-degenerate solution with one unknown fewer (proof of Theorem 8.14); Each x_i with α_i≠0 is non-zero when #ι≥2.

**Checks.**

- Over ℚ, α=(1, 1, −1), x=(1, 1, 2) is non-degenerate.
- Over ℚ, α=(1, −1, 1, −1), x=(1, 1, 1, 1) solves the equation but the proper subsum 1 − 1 vanishes.
- With two unknowns and α_0,α_1≠0, every nonzero solution of α_0x_0 + α_1x_1=0 is nondegenerate, both coordinates are nonzero, and x_0/x_1=−α_1/α_0.
- x=(1, 1/2, 1/2) with α=(−1, 1, 1) is non-degenerate iff (1/2, 1/2) is a non-degenerate solution of y_1 + y_2=1.

For n≥2 and Γ≤ℚ× finitely generated, the homogeneous equation Σi=0..n aᵢxᵢ=0 with aᵢ≠0 and xᵢ∈Γ has its solutions in finitely many proper subspaces of its solution hyperplane. (E19, ch. 8, Lem. 8.15, p. 170.)

*Needs:* §2.9.

For n≥1, homogeneous unit solutions admit a finite set U′⊂ℚ× such that each solution has some ratio xᵢ/xⱼ∈U′ with i≠j. (E19, ch. 8, Lem. 8.16, pp. 170–171; E19, ch. 8, Lem. 8.16, p. 171.)

For nondegenerate homogeneous unit solutions there is a finite U containing every ratio xᵢ/xⱼ; fixing one coordinate therefore gives finitely many projective solutions. (E19, ch. 8, Thm. 8.14, p. 170; E19, ch. 8, Thm. 8.14, p. 171.)

Prove finite_nondegenerate_solutions_rat: for every n≥1, nonzero rational coefficients and a finitely generated Γ≤ℚ×, the nondegenerate solutions of Σaᵢxᵢ=1 in Γⁿ form a finite set. (E19, ch. 8, Thm. 8.14, p. 170; E19, ch. 8, §8.3, p. 169.)

Use `PerfectField.separable_iff_squarefree`; `Polynomial.nodup_roots`; `IsAlgClosed.splits_domain`; `MvPolynomial.IsHomogeneous`; `Subgroup.FG`.

### 2.4 Finite-rank multiplicative groups and recurrences

closedFormRecurrence: for a complex recurrence E with characteristic polynomial having nonzero constant term, every solution u admits polynomials P_θ indexed by the distinct characteristic roots, with deg(P_θ)<multiplicity(θ), such that u(n)=Σ_θ P_θ(n)θ^n for all n≥0. This includes the order-zero recurrence, whose only solution is zero; a simple recurrence has constant P_θ. For (X−1)², u(n)=n is represented by P_1=X, so repeated roots cannot be treated by constant coefficients. This is Tau Ceti's `LinearRecurrence.exists_eq_sum_eval_mul_pow` (`TauCeti/Algebra/LinearRecurrence/ClosedForm.lean`), over any field of characteristic zero in which the characteristic polynomial splits; over ℂ it splits by `IsAlgClosed.splits`. (E19, ch. 8, Thm. 8.17, pp. 172–173; Mathlib `LinearRecurrence.charPoly`.) *Needs:* Tau Ceti `LinearRecurrence.exists_eq_sum_eval_mul_pow`.

A finitely generated algebra over an algebraically closed field of characteristic zero admits a specialisation fixing the base field and preserving nonvanishing of any specified finite set of units. This reduces the finite data of a unit equation to algebraic coefficients. (ESS02, §3, Lem. 3.1, pp. 815–816; ESS02, §3, Lem. 3.1.)

Prove `absolutePerturbedUnitEquation` (and its unperturbed restriction exists_subspaces_unit_equation_algebraic): let Γ≤(ℚ̄×)^n have finite rank r and n≥2. The y=xz with x∈Γ, h_aff(z)≤n⁻¹exp(−(5n)^(3n))(1+h_aff(x)) and Σyᵢ=1 lie in at most exp((5n)^(3n)(r+1)) proper subspaces. Here h_aff is the absolute affine logarithmic tuple height, log H_proj(1,x), with H_proj the absolute tuple height `absoluteProjectiveTupleHeight` of §0.2. Over a containing number field K it is Height.logHeight (Fin.cons 1 x)/[K:ℚ]. `absoluteLogHeightAff` (Tau Ceti's `TauCeti.absoluteLogHeightAff`) realizes it on tuples in any characteristic-zero field, ℚ̄ included, and absoluteLogHeightAff_eq gives the containing-field formula from absoluteProjectiveTupleHeight_eq and absoluteProjectiveTupleHeight_comp; absoluteLogHeightAff_nonneg gives nonnegativity and absoluteLogHeightAff_one gives zero on the tuple of ones. (ESS02, §2, Thm. 2.1, p. 815, with the perturbation budget used in §11 (11.19); EF13, §1.3, p. 4.)

**Checks.**

- z=(1,…,1) has h_aff=0 and recovers the unperturbed interface.
- For rational t≠0, h_aff(t,t)=h_abs(t), so h_aff(1/3,1/3)=log 3 although the projective tuple height is zero.
- In Γ=⟨(2,1)⟩ take x_k=(2^k,1), z_k=(1/(2^k+1),1/(2^k+1)), k≥0. Then y_k=x_k z_k has sum 1 and ratio 2^k. Its perturbation has h_aff(z_k)=log(2^k+1), violating the stated budget; a projective height would wrongly accept this infinite family of distinct directions.

*Needs:* §2.8 for large solutions; the following small-height foundation and rank packing for small solutions.

**Small-height hyperplane foundation.** On (ℚ̄×)^n use Tau Ceti's
`TauCeti.scalarSumHeight` (`TauCeti/NumberTheory/Height/ScalarSum.lean`),
`scalarSumHeight x`=Σ_i h_abs(x_i); the same file proves h_aff(x)≤h_s(x)≤n h_aff(x),
h_s(x^−1)=h_s(x) and h_s(xz)≤h_s(x)+h_s(z). For n≥2 and b_i≠0,
prove smallHeightHyperplaneBound: b·w=1 has at most q₀(n)=exp((4n)^(3n))
nondegenerate algebraic solutions with h_s(w)<q₀(n)^−1. Degrees and b's
height are unrestricted. (ESS02 §7 (7.4)–(7.7), §11 Proposition 11.1;
Schmidt, *Heights of points on subvarieties of G_m^n*, Theorem 4, pp.157–187.)
The Schmidt small-point argument, including its auxiliary-polynomial construction,
height bounds for intersections and torsion-coset separation, is a target here:
smallHeightHyperplaneSeparation constructs a finite set of at most q₀(n)
points containing this small nondegenerate locus. Use the coefficient-height
and Siegel APIs to construct separating polynomials, apply the product formula
to nonzero evaluations, and induct on intersections with the hyperplane;
positive-dimensional torus translates force a vanishing subsum and are excluded.
The quantitative degree/height bookkeeping must give the displayed q₀(n),
without a degree or discriminant term. This proof branch precedes the unit-equation
assembly and uses no unit-equation finiteness theorem. *Needs:* §0.2 absolute
tuple heights, §1.3 coefficient heights, §2.5 Euclidean and subspace heights, the
§2.8 fixed-field Siegel lemma exists_ne_zero_height2_le; §1.2 auxiliary jets; Mathlib polynomial ideals, Nullstellensatz
and dimension; the small-point intersection and torsion-coset estimates just specified.

**Checks.**

- For n=1, b₁w₁=1 has the unique solution b₁^−1; the induction starts there.
- For (2,1/2), h_s=h_aff=2 log 2; for (2,2), h_s=2 log 2, h_aff=log 2 and the projective logarithmic height is zero. These fix both comparisons without identifying the heights.
- Roots of unity have scalar height zero at arbitrarily large degrees; Northcott with a degree bound cannot supply this theorem.
- Degenerate solutions such as (t,−t,1) to w₁+w₂+w₃=1 are excluded by the vanishing subsum, regardless of height.

**Rank packing and the two height regimes.** Prove finiteRankHeightPacking:
for a finitely generated rank-r group, the logarithms of a basis modulo torsion
give the norm ψ(u)=h_s(a^u) on ℝ^r; torsion contributes zero.
For C>0, δ₀>0, every δ₀-separated set in {ψ≤C} has cardinality at most
(1+2C/δ₀)^r. Disjoint ψ-balls of radius δ₀/2 and their volumes prove this;
positivity uses the fixed-field torsion kernel and lattice discreteness, with
no quantitative lower-height constant in the cardinal bound. Put C=4n²log n
and δ₀=1/(2q₀). Obtain at most (16n³q₀)^r centers b and, for every
x with h_aff(x)≤4n log n, a center with h_s(xb^−1)<1/(2q₀).
For the perturbation budget above, h_s(z)≤exp(−(5n)^(3n))(1+4n log n)<1/(2q₀),
so h_s(yb^−1)<q₀^−1. Apply the small-height foundation to the equation
Σ b_i w_i=1. Nondegenerate small solutions number at most q₀(16n³q₀)^r;
degenerate ones lie in at most 2^n subsum hyperplanes. (ESS02 §§7–8,
Lemma 11.2 and Corollary 11.3, pp.824–835.)

Build unitEquationHeightAssembly: for h_aff(x)>4n log n use the
special-point packing of ESS02 §8, the local log pattern and centered
weights of §9, then the absolute parametric theorem in §2.8. Prove the
large-solution cover bound 2^(2(n+9)^2)(8n²+2n)^(n+4+r) (ESS02 Corollary
10.2). Add it to 2^n+q₀(16n³q₀)^r and verify the sum is less than
exp((5n)^(3n)(r+1)). No S-unit enlargement occurs. (ESS02 §§8–12.)
*Needs:* smallHeightHyperplaneBound, finiteRankHeightPacking, §2.8.

**Checks.**

- For r=0 there is one center and at most q₀ nondegenerate small solutions, regardless of the torsion group's size.
- In rank one the separated-point bound is 1+2C/δ₀, the interval-length packing bound.
- The small-solution test includes h_aff(x)=4n log n; the large branch uses strict greater-than.
- exp(−(4n)^(3n))(1+4n log n) is larger than q₀^−1, so it cannot satisfy the small-error inequality used here; the specified budget with 5n does.

**Finite-data reduction and induction.** Build finiteRankUnitEquationReduction:
any finite solution set and its witnesses x,z are contained in one number
field and the subgroup generated by its finitely many x has rank ≤r.
Prove that the uniform finite-set cover gives a cover of the whole set:
if no t proper subspaces cover it, successive span/cover induction produces
a finite witness with that same failure. No fixed field or finite generating
set for the original group is assumed. (ESS02 §6, Lemma 6.1.)
For the nondegenerate count, translate by a to a coset, adjoin its translating
point (rank ≤r+1), apply the cover with z=1 and induct on n by eliminating
a coordinate using each extra linear relation. Divide into nonvanishing blocks
before invoking the lower-dimensional induction, retaining ranks of their
images. The §4 inequalities give exp((6n)^(3n)(r+1)). For general
characteristic-zero fields specialize finite sets, adjoining inverses of
coordinate differences and all nonzero subsums to preserve distinctness and
nondegeneracy. (ESS02 §§3–4, Lemmas 3.1–3.2 and proof of Theorem 1.1.)
*Needs:* unitEquationHeightAssembly, §2.3 nondegeneracy, Mathlib
Nullstellensatz and subgroup rank under homomorphisms.

**Checks.**

- A finite subset of a finite-rank group of radicals of 2 is handled inside its own finitely generated subgroup; the full group need not be finitely generated.
- At n=1 the coefficient equation has at most one solution, independently of r.
- Specialization must preserve x_i−x'_i for a distinguishing coordinate of each pair; preserving only individual nonzero coordinates does not preserve distinct solutions.

Prove `card_nondegenerate_solutions_le`, the Evertse–Schlickewei–Schmidt bound: over a field of characteristic zero, a multiplicative subgroup Γ≤(K×)^n of finite rank r has at most exp((6n)^(3n)(r+1)) nondegenerate solutions of Σaᵢxᵢ=1 with aᵢ≠0. ESS02 work over an algebraically closed field; the general case follows by embedding K into its algebraic closure, which keeps the rank and the solutions. (ESS02, Thm. 1.1, p. 808; ESS02, §3, Lem. 3.2.)

Prove `finite_nondegenerate_solutions`: for a finitely generated Γ≤K× in characteristic zero and nonzero aᵢ, the nondegenerate solutions of Σaᵢxᵢ=1 in Γⁿ form a finite set. It follows from the preceding bound, since Γⁿ has finite rank. Its case n=2 is finite_two_term_unit_equation: for nonzero a, b no proper subsum of ax+by vanishes, so every solution of ax+by=1 in Γ² is nondegenerate and there are finitely many. (E19, ch. 8, Thm. 8.13, p. 168.)

*Needs:* §2.4 small/large height assembly, finite-data reduction and induction below.

For a finitely generated Γ≤K× in characteristic zero, nonzero coefficients aᵢ and n≥3, all solutions of a₁x₁+⋯+aₙxₙ=0 in Γⁿ lie in finitely many proper subspaces of that hyperplane. This follows by grouping minimal vanishing subsums. (E19, ch. 8, Thm. 8.13, p. 168; E19, ch. 8, §8.3, pp. 168–169; ESS02, Abstract.)

**Checks.**

- For two terms, x₁−x₂=0 has the infinitely many solutions (2^k,2^k), k∈ℤ, in Γ=⟨2⟩. They fill the only nonzero direction of the solution hyperplane; its sole proper subspace is zero. The requirement n≥3 is necessary.
- If all coefficients vanish, the equation imposes no constraint on Γⁿ. Nonzero coefficients are necessary for the stated covering theorem.

*Needs:* §2.3.

`LinearRecurrence.IsNondegenerate` is Tau Ceti's (`TauCeti/Algebra/LinearRecurrence/Nondegenerate.lean`): a linear recurrence with nonzero constant characteristic coefficient is `LinearRecurrence.IsNondegenerate` if no quotient of two distinct characteristic roots is a root of unity. Repeated roots are permitted; the simple exponential-sum application below assumes distinct roots. (E19, ch. 8, §8.4, p. 173.)

Its API includes `LinearRecurrence.IsNondegenerate.root_ne_zero`: E.IsNondegenerate→θ∈E.charPoly.roots→θ≠0; `LinearRecurrence.IsNondegenerate.not_isOfFinOrder_div`: E.IsNondegenerate→θ, θ' distinct roots→¬ IsOfFinOrder (θ / θ'); `LinearRecurrence.isNondegenerate_iff_pow`: E.IsNondegenerate↔constant term non-zero and for distinct roots θ, θ' and every N≥1, θ^N≠θ'^N; `LinearRecurrence.IsNondegenerate.of_dvd`: If E.IsNondegenerate and E'.charPoly∣E.charPoly with E'.charPoly.coeff 0≠0, then E'.IsNondegenerate (passage to the minimal recurrence); `LinearRecurrence.isNondegenerate_of_order_le_one`: A recurrence of order≤1 with non-zero constant term is non-degenerate (at most one root).

**Checks.**

- The Fibonacci recurrence (order 2, coeffs ![1, 1]) is non-degenerate.
- The recurrence u(h + 2)=−u(h) (coeffs ![−1, 0]) is degenerate: its roots ±i have ratio −1.
- The order-1 recurrence u(h + 1)=2u(h) is non-degenerate.
- u(h + 2)=2u(h + 1) − u(h) has the double root 1 and no pair of distinct roots, so it is non-degenerate; its solutions u(h)=a + bh have at most one zero unless u=0, consistent with Skolem–Mahler–Lech.

Prove `skolem_mahler_lech_simple`: for nonzero distinct characteristic roots with no root-of-unity quotient, a simple exponential sum u_m=Σgᵢαᵢ^m with g not identically zero has only finitely many zeros m∈ℕ. (E19, ch. 8, Thm. 8.18, p. 174; E19, ch. 8, pp. 174–175; E19, ch. 8, p. 175.)

*Needs:* closedFormRecurrence in §2.4.

Prove `ncard_zeros_simple_recurrence_le` in the case without root-of-unity quotients: for n≥3, distinct αᵢ≠0 and aᵢ≠0 in a field of characteristic zero, the zero set in ℤ of Σaᵢαᵢ^m is a union of at most exp((6n)^(3n)) singletons and arithmetic progressions. If no root quotient is a root of unity, the same number bounds the finite zero set. ESS02 work over an algebraically closed field; the general case follows by embedding K into its algebraic closure, which keeps the zero set and the hypotheses on the αᵢ. (ESS02, Thm. 1.2, pp. 812–813; ESS02, §5, Thm. 1.2.)

*Needs:* §2.3.

Use `MvPolynomial`: `vanishingIdeal_zeroLocus_eq_radical`; `AlgebraicClosure`, `LinearRecurrence`, `IsOfFinOrder`; `Height.logHeight`; `Subgroup.FG`; `LinearRecurrence`: `charPoly`, `IsSolution`; `Matrix.det_vandermonde_ne_zero_iff`.

### 2.5 Absolute twisted heights and subspace weights

All twisted-height positivity, scaling, shifting and asymptotic contracts below assume Q≥1. For n≥1 define the absolute absoluteTwistedHeight L c Q on ℚ̄ⁿ by ∏w maxᵢ(|Lᵢw(x)|w Q^(−cᵢw)), where Q≥1, the local forms are independent and assume finitely many distinct values, and c has finite support with Σᵢcᵢv=0. Over E/K use cᵢw=d(w|v)cᵢv, d(w|v)=[E_w:K_v]/[E:K]; the value is independent of E. The typed `twistedHeight`, its K-rational restriction using the same normalized places, is Tau Ceti's `TauCeti.twistedHeight`, with the coordinate forms `TauCeti.coordForms` (`TauCeti/NumberTheory/Height/Twisted/Basic.lean`), the determinant `TauCeti.deltaL` (`TauCeti/NumberTheory/Height/Twisted/Determinant.lean`) and the degree-normalized absolute value `TauCeti.GlobalNumberFields.normAbs` (`TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean`). (EF13, §2.2, p. 9; EF13, §1.1, pp. 2–3.)

Its API includes `normAbs`: Degree-normalization adapter: normAbs v x=(TauCeti.GlobalNumberFields.normalizedAbsValue v x)^(1/[K:ℚ]). GlobalNumberFields’s value includes complex multiplicity, but no field-degree root; its product formula and finite multiplicative support are imported; `twistedHeight`: twistedHeight L c Q x=∏ᶠ v, max_i ‖L v i ⬝ᵥ x‖_v · Q^(−c v i) for x≠0 in K^n, and 0 for x=0; `coordForms`: coordForms K n: the coordinate forms X_1, …, X_n at every place; `deltaL`: deltaL L=Δ_L=∏ᶠ v, ‖det(L_1^(v), …, L_n^(v))‖_v (EF (2.11)); `IsTwistedData`: IsTwistedData L c bundles (2.4)–(2.9): n≥2, independence at each place, finitely many distinct forms, finite support of c, Σ_i c_(iv)=0 and Σ_v max_i c_(iv)≤1; `twistedHeight_zero`: twistedHeight L c Q 0=0 (n≥1); `twistedHeight_pos`: Under (2.5)–(2.7), x≠0→0 < twistedHeight L c Q x; `twistedHeight_smul`: Under (2.5)–(2.7), for a∈K^*: twistedHeight L c Q (a • x)=twistedHeight L c Q x (product formula); If x≠0, L v i=X_i for all v, i and c=0 then twistedHeight L 0 Q x=(Height.mulHeight x)^(1/[K:ℚ]), the absolute multiplicative height; `twistedHeight_shift`: EF Lemma 7.2(i): under (2.5)–(2.7), if d_(iv)=c_(iv) − θ_v with finitely many θ_v≠0 and Θ=Σ_v θ_v, then twistedHeight L d Q x=Q^Θ · twistedHeight L c Q x; EF Lemma 7.3(i): under (2.5)–(2.7), for an invertible K-linear φ of K^n, twistedHeight (L ∘ φ) c Q x=twistedHeight L c Q (φ x); `twistedHeight_one`: For x≠0: twistedHeight L c 1 x=∏ᶠ v, max_i ‖L v i ⬝ᵥ x‖_v (independent of c).

**Checks.**

- Over ℚ with L=coordinates, c_∞=(1/2, −1/2) and c=0 at primes: twistedHeight L c Q ![1, 0]=Q^(−1/2) for Q≥1.
- In a quadratic field, normAbs_v(2,4)=(√2,2) at a real place and (2,4) at a complex place; normAbs_v(0,1)=(0,1).
- For Q=1 the twisted height does not depend on c.
- Over ℚ with L=coordinates and c=0, the twisted height of a primitive x∈ℤ^n (cast to ℚ^n) is max_i |x_i|.
- Over ℚ with L=coordinates and c=0, twistedHeight of 2 • ![1, 0] equals that of ![1, 0] (= 1): the twisted height is projective, unlike a norm, which would double.

**Checks for the absolute extension.**

- With coordinate forms and zero weights, the algebraic vector (√2,1) has absolute twisted height √2. Computing in ℚ(√2) or ℚ(√2,i) gives the same value; the relative height in ℚ(√2) is 2.
- The zero algebraic vector has absolute twisted height 0, excluding the native projective-height junk value 1.
- For forms over ℚ and weights c_∞=(1/2,−1/2), the vector (1,0) has height Q^(−1/2) for Q≥1 after every finite field extension. Local weights must be multiplied by the extension multiplicities.

**Height of the determinant tuple.** For the finite set F={L₁,…,L_r} of distinct forms occurring
in L (EF13 (2.6)), `formSystemHeight F`=H_L (EF13 (2.12)) is the §0.2
`absoluteProjectiveTupleHeight` of the tuple of determinants det(e₁,…,eₙ), indexed by the
injections e of Fin n into F. Reordering an injection changes its determinant only by a sign, so
this is the height of the tuple indexed by the n-element subsets of F, where an ordering is chosen
only to compute each determinant. Local independence supplies a nonzero coordinate; the tuple
is therefore nonzero. Prove that over K the height is ∏_v max_e normAbs_v(det e), with the
normalization `normAbs` of `TauCeti.deltaL`, and prove formSystemHeight_reindex, field-extension invariance, 1≤H_L,
deltaL_le_formSystemHeight, and the compound inverse-matrix bound
H_aff^*(Â₁^−1,…,Â_s^−1)≤H_L^(R^n) under EF13 (8.1)–(8.9), including
the coordinate system at the distinguished place. Here H_aff^* appends 1 to
the whole coefficient tuple. Cramer's rule expresses those coefficients as
ratios of the determinant coordinates. For the augmented algebraic systems
of §2.8 prove formSystemHeight_augmented_le: H_L is at most n^(n/2) times the product of the absolute augmented row heights. The ≤RD conjugate rows each have augmented height ≤H*, and coordinate rows have height 1, giving H_L≤n^(n/2)(H*)^(DR)
after the Galois transport. This is a height of all minors, distinct from Δ_L
and from individual Euclidean form heights. (EF13 (2.11)–(2.12), Lemma 5.1
and Lemma 11.5, pp.9,23,47.) *Needs:* §0.2 absolute tuple heights and their
field independence, §0.0 Gram bound, determinants and local independence.

**Checks.**

- For the rational forms X,Y,X+Y, the three two-by-two minors are 1,1,−1, so H_L=1; the largest Euclidean row height is √2.
- Permuting these forms changes signs and enumeration but keeps H_L=1. Computing in ℚ(i) also gives 1.
- For this collection §2.8's C₂=(2H_L)^(m₂^(2m₂)) is 2^(m₂^(2m₂)), while its inverse-compound coefficient bound is 1.
- Over ℚ take the system (X,X+2Y) at the place 3 and (X,Y) at every other place. The distinct forms X,Y,X+2Y have minors 1, 2 and −1 up to sign, so the archimedean place contributes 2 and the place 2 contributes max(1,1/2,1)=1, giving H_L=2, while Δ_L=|2|₃=1: H_L is not Δ_L.
- For the single system (2X,Y) at every place the only nonzero minors are ±2, and the product formula gives H_L=1; taking the largest minor at the archimedean place alone would give 2, so H_L is a height of the tuple of minors, not of its largest entry.

The coordinate and determinant adapters have the following APIs. Tau Ceti's `TauCeti.coordForms_apply` identifies the i-th form with X_i and `TauCeti.linearIndependent_coordForms` proves independence in every dimension (`TauCeti/NumberTheory/Height/Twisted/Basic.lean`); `TauCeti.deltaL_const` gives Δ=1 for every constant invertible system, the coordinate forms included. For locally independent L, Δ_L>0 is `TauCeti.deltaL_pos`, which needs no finiteness of the set of distinct forms, and invariance of the determinant product under a common invertible K-linear change of coordinates is `TauCeti.deltaL_mul`, by the product formula (`TauCeti/NumberTheory/Height/Twisted/Determinant.lean`). All these are on the supplier place carrier. (EF13, §2.2, (2.4)–(2.11), pp. 8–9.)

**Checks for coordinate forms and determinant product.**

- In ℚ² the two coordinate forms evaluated at (3,4) give 3 and 4 in that order.
- In dimension zero the coordinate family is empty and each local determinant is 1; Δ=1.
- Multiplying the first coordinate form by 2 at infinity alone gives Δ=2 over ℚ.
- Multiplying that form by 2 at every place gives Δ=1, fixing the distinction between a local determinant and its adelic product.

`IsTwistedData` is a proposition bundling n≥2, local independence, finitely many form systems, finite weight support, each local sum zero, and global sum of local maximum weights at most 1. Its API extracts these six conditions and proves invariance under simultaneous permutation of forms and weights. The example adapter cExample a has weights (a,−a) at the unique rational infinite place and zero at finite places; cExample′ uses a=−1. Its API gives both summand formulas, local sum zero, and total local maximum |a|. (EF13, §2.2, (2.4)–(2.9), pp. 8–9.)

**Checks for normalized data and example weights.**

- Coordinate forms with zero weights in ℚ² satisfy `IsTwistedData`.
- With a=1/2 the example weights are (1/2,−1/2), their local sum is zero and the global maximum sum is 1/2.
- With a=2 the local sums remain zero but the global maximum sum is 2, so the data fail the normalization.
- A repeated coordinate form fails local independence even with zero weights.
- The a=0 example is zero at every place; the a=−1 example reverses the signs and has maximum sum 1.

For 1≤i≤n define absoluteSuccessiveInfimum i as inf{λ: the ℚ̄-span of points with twisted height ≤λ has dimension ≥i}. Put λ₀=0 and let absoluteInfimumSpace i be the intersection of these threshold spans over λ>λᵢ. The spaces descend to K; a strict gap λᵢ<λᵢ₊₁ gives dimension i. The typed versions `rationalSuccessiveInfimum` and `rationalInfimumSpace` instead take K-rational points and K-spans; they are Tau Ceti's `TauCeti.rationalSuccessiveInfimum` and `TauCeti.rationalInfimumSpace` (`TauCeti/NumberTheory/Height/Twisted/Infimum.lean`). (EF13, §9, p. 35; EF13, §9, Lem. 9.1, p. 36.)

Its API includes: rationalSuccessiveInfimum L c Q i := sInf {λ≥0 | i≤finrank K (span K {x | twistedHeight L c Q x≤λ})}; rationalInfimumSpace L c Q i := ⨅ λ > rationalSuccessiveInfimum L c Q i, span K {x | twistedHeight L c Q x≤λ}; For 0≤i≤j≤n, rationalSuccessiveInfimum L c Q i≤rationalSuccessiveInfimum L c Q j. The total real sInf at an out-of-range index is a junk value, so monotonicity must not be asserted beyond n; 0≤rationalSuccessiveInfimum L c Q i; EF Lemma 9.1(ii): if λ_k(Q) < λ_(k+1)(Q) then finrank (rationalInfimumSpace L c Q k)=k; For L=coordinates and c=0, rationalSuccessiveInfimum L 0 Q i=1 for 1≤i≤n (the successive minima of the absolute height are all 1).

**Checks.**

- Over ℚ with L=coordinates and c=0, the successive infima with 1≤i≤n equal 1.
- rationalSuccessiveInfimum L c Q 0=0 (dimension≥0 holds for every λ≥0).
- Over ℚ with L=coordinates, c_∞=(1/2, −1/2): λ_1(Q)=Q^(−1/2) (attained at e_1) and λ_2(Q)=Q^(1/2) (attained at e_2).
- In the preceding two-coordinate example with Q>1, λ₂(Q)≠λ₁(Q). At Q=1 both equal1, so the strict parameter hypothesis is necessary.
- With c=0, rationalInfimumSpace 0=⊥ and rationalInfimumSpace 1=⊤ (n≥1).
- With the two-coordinate weights above and Q>1, rationalInfimumSpace 1=span{e₁}; the strict gap excludes e₂.

**Checks for absolute infima and spaces.**

- Unweighted coordinate forms give λ_i=1 for 1≤i≤n even when all algebraic points are admitted. The zeroth infimum is 0.
- For the preceding rational two-coordinate weights and Q>1, the absolute infima are Q^(−1/2),Q^(1/2); the absolute gap space is the ℚ̄-line spanned by e₁ and descends to the corresponding ℚ-line.
- At Q=1 those infima coincide and the first absolute infimum space is the whole plane, excluding a rule that always selects a coordinate line.

The absolute Euclidean height `absoluteHeight2 x` is Tau Ceti's `TauCeti.absoluteHeight2` (`TauCeti/NumberTheory/Height/Arakelov/Absolute.lean`), zero at x=0, with Euclidean norm at infinite places, max norm at finite places and degree-normalized exponents; its K-rational restriction is Tau Ceti's `TauCeti.height2` (`TauCeti/NumberTheory/Height/Arakelov/Basic.lean`). For x∈ℚ̄^N≠0, N⁻¹/²H₂(x)≤H(x)≤H₂(x), with H the §0.2 `absoluteProjectiveTupleHeight` (`TauCeti.absoluteProjectiveTupleHeight_le_absoluteHeight2` and `TauCeti.absoluteHeight2_le_sqrt_natCard_mul_absoluteProjectiveTupleHeight`); this is the comparison max≤ℓ²≤√N·max at each infinite place. Use the native `plucker` coordinates and `relativePluckerPoint` specified below. `subspaceHeight U` is the [K:ℚ]-th root of `relativeSubspaceArakelovHeight U`, the relative Euclidean height of that same Plücker point. Basis independence follows because a basis change multiplies the wedge by a nonzero determinant, which the product formula removes. The zero and whole subspaces have height 1; a form uses its coefficient-vector height. (EF13, §6.3, p. 29; EF13, §6.1, p. 27.)

Its API includes `TauCeti.height2`: height2 y := ∏ over infinite places of (Σ_i |σ_w(y_i)|²)^(mult w/(2[K:ℚ])) times ∏ᶠ over finite places of (max_i ‖y_i‖_v)^(1/[K:ℚ]), for y : ι→K; `plucker`: plucker x : Set.powersetCard ι p→K, the maximal minors of x:Fin p→ι→K, with ι any finite linearly ordered type; `subspaceHeight`: subspaceHeight T := relativeSubspaceArakelovHeight(T)^(1/[K:ℚ]), equivalently height2 of the nonzero Plücker vector, including its singleton coordinate at T=⊥ or T=⊤; subspaceHeight_bot: subspaceHeight ⊥=1; subspaceHeight_top: subspaceHeight ⊤=1; subspaceHeight_span_singleton: For x≠0 and n≥2, subspaceHeight (K ∙ x)=height2 x; subspaceHeight_le_prod: EF (6.11): for linearly independent x_1, …, x_p spanning T, subspaceHeight T≤∏_i height2 (x_i); EF (6.13): subspaceHeight T^⊥=subspaceHeight T, where T^⊥={y | ∀ x∈T, y ⬝ᵥ x=0}; Struppeck–Vaaler (EF (6.12)): subspaceHeight (T₁ ⊓ T₂) · subspaceHeight (T₁ ⊔ T₂)≤subspaceHeight T₁ · subspaceHeight T₂; `one_le_subspaceHeight`: 1≤subspaceHeight T; `finite_subspaceHeight_le`: Northcott for subspaces (Schmidt 1967): for every B the set of subspaces T of K^n with subspaceHeight T≤B is finite; for K=ℚ, a subspace T of ℚ^n and any ℤ-basis b of T ∩ ℤ^n, subspaceHeight T is the Euclidean norm of the Plücker vector of b (including T=⊥, where both sides are 1); the covolume of T ∩ ℤ^n in its real span is the K=ℚ case of §2.8's kernelLattice_covolume.

**Checks.**

- Over ℚ, height2 ![1,1]=subspaceHeight (ℚ ∙ ![1, 1])=√2.
- height2 (0:ℚ²)=0, whereas height2 ![2,2]=√2; it is projective.
- height2 ![3,4]=5.
- plucker of the empty basis is 1; the 2×2 identity minor is 1, and swapping its rows gives −1.
- subspaceHeight ⊥=subspaceHeight ⊤=1.
- Over ℚ, the span of e_1, …, e_p in ℚ^n has subspaceHeight 1.
- Over ℚ, subspaceHeight (ℚ ∙ ![2, 2])=√2, not 2√2: the height of a subspace does not depend on the chosen (non-primitive) spanning vector.
- Over ℚ, the hyperplane {x | ![1, 2, 2] ⬝ᵥ x=0} has subspaceHeight 3=‖(1, 2, 2)‖_2 (by (6.13)).

Northcott for subspaces, finite_subspaceHeight_le, is Tau Ceti's `Submodule.finite_subspaceHeight_le` (`TauCeti/NumberTheory/Height/Arakelov/Subspace/Basic.lean`): for every B only finitely many subspaces of K^ι, of all dimensions together, have subspaceHeight at most B. One route: a bound on subspaceHeight T bounds the absolute sup height of its Plücker vector, hence its relative height over K. After scaling a nonzero Plücker coordinate to 1, each other coordinate y satisfies Height.mulHeight₁ y≤Height.mulHeight of the Plücker vector (`Height.mulHeight₁_eq_mulHeight`, `Height.mulHeight_comp_le`), so fixed-field Northcott `NumberField.finite_setOfPred_mulHeight₁_le` leaves finitely many Plücker vectors. A subspace is determined by its Plücker vector up to scaling, and its dimension takes n+1 values.

**Checks for Northcott for subspaces.**

- For B<1 the set is empty, since subspaceHeight T≥1.
- Over ℚ in ℚ² with B=1 the set is {⊥, ℚ∙e₁, ℚ∙e₂, ⊤}: the line spanned by a primitive integer vector (a,b) has height √(a²+b²).
- Over ℚ̄ the lines spanned by (1,ζ), ζ a root of unity, all have absolute Euclidean height √2; the field K must be fixed.

**Checks for the absolute Euclidean height.**

- absoluteHeight2(√2,1)=√3, whereas the maximum-norm absolute height is √2.
- absoluteHeight2(0,0)=0 and absoluteHeight2(1,1)=√2.
- Computing the height of (√2,1) in ℚ(√2) or ℚ(√2,i) gives √3 in both fields. Forgetting the complex multiplicity or the degree root changes the latter computation.

**Height and duality compatibility.** height2_baseExtension, that height2 is unchanged
under an extension of number fields K→E, is Tau Ceti's `TauCeti.height2_algebraMap`
(`TauCeti/NumberTheory/Height/Arakelov/Extension.lean`), with `RingEquiv.height2_comp`
for isomorphisms: as in mulHeight_pow_finrank, the Euclidean factor at a place of E over
w is the factor at w raised to the local degree, the local degrees above w add to [E:K],
and the exponents 1/[E:ℚ] absorb [E:K].
For a p-dimensional U≤K^ι, n=#ι, prove subspaceHeight_sup_le comparing its sup and Euclidean Plücker heights by
H_sup(U)≤subspaceHeight U≤binom(n,p)^(1/2)H_sup(U), with both absolute; H_sup is
`absoluteProjectiveTupleHeight` of the same Plücker vector, identified with
relativeSubspaceHeight(U)^(1/[K:ℚ]) by
relativeSubspaceHeight_eq_absoluteProjectiveTupleHeight. The comparison is
max≤ℓ²≤√N·max at the infinite places.
Prove orthogonalBilin_eq_dualAnnihilator_comap:
U.orthogonalBilin(dotProductBilin K K)=U.dualAnnihilator.comap(Module.piEquiv ι K K),
for U≤K^ι over any field K and finite coordinate type ι.
Through it, subspaceHeight_orthogonal reduces to the complementary-minor identity: up to
a common nonzero factor and signs, the Plücker coordinates of U^⊥ are the complementary
Plücker coordinates of U, so the local Euclidean and max norms agree at every place.
For subspaceHeight_inf_mul_sup_le, extend a basis of U∩W to bases of U and W. At every
place the Plücker norms satisfy ‖U∩W‖‖U+W‖≤‖U‖‖W‖, by the Koteljanskii inequality for
Gram determinants at infinite places and its non-archimedean analogue at finite places;
the product over places gives the inequality of heights. (EF13 §6.1 (6.11)–(6.13), §6.3.)

**Checks.**

- For (√2,1), height2 is √3 computed in ℚ(√2) and in ℚ(√2,i); the products without degree roots are 3 and 9, so the exponents 1/[E:ℚ] are what make the base-extension statement hold.
- For the zero two-tuple height2 is 0, while Mathlib's projective `Height.mulHeight` of the zero tuple is 1.
- The rational line span(1,2) has sup Plücker height 2 and Euclidean height √5; its transported annihilator is span(−2,1) and has Euclidean height √5.
- Over ℚ(i), span(1,i) is its own dot-product perpendicular. Duality still applies, without claiming a direct-sum decomposition.

*Needs:* prod_infinitePlace_comap_pow_mult and the place-extension interface, `absoluteProjectiveTupleHeight`, Mathlib determinants, Gram matrices and dual annihilators.

**Relative Euclidean projective normalization.** For x:ι→K, ι finite and K a
number field of degree D, the relative Euclidean projective height
`arakelovMulHeight x` is Tau Ceti's `TauCeti.arakelovMulHeight`
(`TauCeti/NumberTheory/Height/Arakelov/Basic.lean`): 1 at zero and H₂(x)^D
otherwise. The same file has its logarithm, the affine version
`TauCeti.arakelovMulHeightAff` obtained by appending 1,
`TauCeti.arakelovMulHeight_eq_height2` with the zero case explicit, positivity,
scaling invariance (`TauCeti.arakelovMulHeight_smul`, `TauCeti.height2_smul`)
and reindexing (`TauCeti.arakelovMulHeight_comp_equiv`,
`TauCeti.height2_comp_equiv`); `TauCeti.absoluteHeight2` extends the nonzero
theory to algebraic tuples in any characteristic-zero field, with value 0 at
zero and junk value 1 on tuples with a transcendental coordinate, and
`TauCeti.absoluteProjectiveTupleHeight_smul` gives scaling by nonzero algebraic
scalars. For x≠0, Habs(x)≤H₂(x)≤√(#ι)Habs(x). Prove
arakelovMulHeight_sup_comparison:
H_K(x)≤arakelovMulHeight(x)≤(#ι)^(D/2)H_K(x), with ι nonempty for
the upper comparison at zero. Its extension and ring-isomorphism transport are
`TauCeti.arakelovMulHeight_algebraMap`, by which the relative height raises to
[E:K] on extension, and `RingEquiv.arakelovMulHeight_comp`, in the file of
height2_baseExtension. Projective descent in an algebraic ambient field uses
the scaling theorems. (EF13 §6.1, (6.1)–(6.4),
§6.3; Mathlib Height.mulHeight_zero and NumberField.mulHeight_eq.)

**Checks.**

- Over ℚ, (1,1) and (2,2) both have absolute sup height 1 and Euclidean height √2; the relative Euclidean projective height is √2.
- At zero, arakelovMulHeight and Height.mulHeight are 1, while height2 is 0. On the empty coordinate type the projective heights are 1; the upper comparison with factor 0 needs a nonempty type.
- Extending (√2,1) from ℚ(√2) to ℚ(√2,i) changes relative Euclidean height from 3 to 9 and keeps absolute Euclidean height √3.
- Scaling the rational pair (1,2) by a transcendental number in ℂ changes the defined absolute tuple height to its junk value 1; the algebraicity hypothesis on scaling cannot be removed.

*Needs:* §§0.2,2.5 and the place-extension contract.

**Native Plücker heights.** For any commutative ring R, linearly ordered
coordinate type ι and x:Fin p→ι→R, the Plücker coordinates `plucker x` on
Set.powersetCard ι p, the maximal minors of x, are Tau Ceti's `TauCeti.plucker`
(`TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`). For finite ι the same file
proves plucker_eq_exteriorPower_coordinates, that these are the coordinates of
exteriorPower.ιMulti R p x in (Pi.basisFun R ι).exteriorPower p
(`TauCeti.plucker_eq_repr_ιMulti`), and plucker_cauchyBinet,
det(x yᵀ)=Σ_s plucker(x)_s plucker(y)_s for x,y:Fin p→ι→R, including p=0 and
p>#ι (`TauCeti.det_mul_transpose_eq_sum_plucker_mul`); its conjugate form
`TauCeti.det_mul_conjTranspose_eq_sum_plucker_mul_star` identifies the squared
Euclidean Plücker norm at complex places with the Hermitian Gram determinant.
The Gram bound is Tau Ceti's `Matrix.det_gram_le_prod_norm_sq` (§0.0).
For a field K and U≤K^ι, the Plücker point `relativePluckerPoint U`, the
projective point of the Plücker vector of a basis of U, is Tau Ceti's
`Submodule.relativePluckerPoint` (`TauCeti/LinearAlgebra/Projectivization/Plucker.lean`),
with its independence of basis and injectivity in each rank; the vector is
nonzero because a linearly independent family has a nonzero maximal minor, and
in rank 0 the empty minor is 1. For `Height.AdmissibleAbsValues K`, the relative
sup height `relativeSubspaceHeight U` is Tau Ceti's
`Submodule.relativeSubspaceHeight` (`TauCeti/NumberTheory/Height/Subspace/Basic.lean`),
Projectivization.mulHeight of that point, with its logarithm,
`Submodule.relativeSubspaceHeight_span_range`, positivity, height 1 at zero and
whole space, rank-one compatibility with Height.mulHeight and the duality
`Submodule.relativeSubspaceHeight_euclideanDual` for the dot-product
perpendicular. Prove relativeSubspaceHeight_dualAnnihilator, the same duality
for the standard-basis transport of U.dualAnnihilator, from it and
orthogonalBilin_eq_dualAnnihilator_comap. This relative sup theory needs
neither a number field nor characteristic zero. Over number fields
`relativeSubspaceArakelovHeight` and its degree-root `subspaceHeight` are Tau
Ceti's `Submodule.relativeSubspaceArakelovHeight` and `Submodule.subspaceHeight`
(`TauCeti/NumberTheory/Height/Arakelov/Subspace/Basic.lean`), built from the same
coordinates with arakelovMulHeight. Both relative
subspace heights raise to [L:K] under extension. The duality, submodularity,
covolume and Northcott targets above use this one Plücker construction;
submodularity with constant 1 uses the Euclidean normalization.
Prove plucker_reindex and subspaceHeight_reindex for any coordinate
equivalence. A change of ordering only permutes coordinates and changes
their signs, so both heights are unchanged. Over any algebraic characteristic-zero field,
bounded-degree Northcott for projective points and subspaces means bounding
the degree of the field generated by coordinate ratios after one nonzero
coordinate is set to 1; apply §0.3 to those ratios. The basis-independent
Plücker point determines a subspace of its specified dimension.
(BG06 §2.8, (2.8.4)–(2.8.7), Proposition 2.8.10;
EF13 §6.1, (6.11)–(6.13); Mathlib exteriorPower.ιMultiDual_apply_ιMulti
and Set.powersetCard.ofFinEmbEquiv.)

**Checks.**

- For the rational line generated by (2,2), the native Plücker point has relative sup height 1, relative Euclidean height √2 and subspaceHeight √2; no primitive spanning vector is required. The line generated by (1,2) has relative sup height 2 and Euclidean height √5, as does its transported annihilator.
- For p=0 there is one minor, equal to 1; for p=n the determinant changes sign on a row swap and every projective subspace height remains 1. The line (√2,1) has relative Euclidean height 3 over ℚ(√2) and 9 over ℚ(√2,i); its absolute Euclidean height is √3 in both.
- Reindexing the line generated by (1,2) swaps its coordinates and gives the same height √5 and the transported annihilator; over ℚ̄ its fixed-height finiteness needs the degree bound, as the lines (1,ζ) show.
- Cauchy–Binet for the single row (1,i) and its conjugate gives Gram determinant 2 and squared Plücker norm 2; using the transpose without conjugation gives 0. At p=0 both sides are 1, and at p>#ι both sides vanish.

*Needs:* Mathlib’s exterior-power basis, Projectivization.mulHeight, Height.AdmissibleAbsValues, §0.2 field comparisons, the dual-annihilator adapter and §0.3 Northcott.

For U define localWeightᵥ(U) as the minimum sum of cᵢv over form subsets restricting to a basis of U*, and w(U)=Σv localWeightᵥ(U). This is supermodular: w(U+W)+w(U∩W)≥w(U)+w(W). Among proper U the maximum w(U)/(n−dim U) has a unique optimizer of smallest dimension, exceptionalSubspace; prove absoluteExceptionalSubspaceDescends for its absolute counterpart. Semistability means this space is zero, equivalently every proper subspace has weight ≤0. (EF13, §2.4, p. 11; EF13, §15, Lem. 15.1, p. 65; EF13, §15, Lem. 15.2, p. 66.)

Its API includes: localWeight L c v U : ℝ, the minimum of Σ_(i∈s) c v i over s with #s=finrank U and the forms L v i (i∈s) restricted to U linearly independent (0 if U=⊥); `weight`: weight L c U := Σᶠ v, localWeight L c v U; weightRatio L c U := (weight L c U − weight L c ⊤)/(n − dim U)=−µ(K^n, U) (EF (15.6)); under (2.8) it is w(U)/(n − dim U); For n≥1, independent local systems and finite support of c, there exists a proper T maximising weightRatio among proper subspaces and of minimal dimension among maximisers. Supermodularity gives uniqueness.  exceptionalSubspace L c is the unique minimum-dimensional maximiser for independent local systems with finite-support c. Use ⊥ as junk on invalid data; specifications require valid data; weight L c ⊥=0; weight L c ⊤=Σᶠ v, Σ_i c v i (= 0 under (2.8)); EF Lemma 15.1: weight (U₁ ⊓ U₂) + weight (U₁ ⊔ U₂)≥weight U₁ + weight U₂; exceptionalSubspace L c≠⊤; For independent local systems and finite-support c, every proper U satisfies weightRatio U≤weightRatio T, and T has minimal dimension among maximisers. Under Σ_i c_iv=0 this is the source’s w(U)/(n−dim U) comparison; Under (2.8): exceptionalSubspace L c=⊥↔∀ U≠⊤, weight L c U≤0 (semistability, EF (8.9)); EF Lemma 7.2(iii): shifting c_(iv) by θ_v (independent of i) does not change the exceptional subspace; EF Lemma 7.3(iii): exceptionalSubspace (L ∘ φ) c=(exceptionalSubspace L c).comap φ for invertible φ over K; EF Lemma 15.3: if every L^(v) consists of forms among X_1, …, X_n, X_1 + ⋯ + X_n, the exceptional subspace is cut out by equations Σ_(j∈I_i) x_j=0 for pairwise disjoint I_i.

**Checks.**

- With c=0 the exceptional subspace is ⊥.
- Over ℚ with L=coordinates, c_∞=(−1, 1) and c=0 elsewhere, the exceptional subspace is span{e_2}.
- In the same example, weight (span{![1, 1]})=−1 and weight (span{e_2})=1.
- The exceptional subspace maximises w(U)/(n − dim U), not w(U): over ℚ with n=3, L=coordinates and c_∞=(−1, 0, 1), both span{e_3} and span{e_2, e_3} have weight 1, but the ratios are 1/2 and 1, so T=span{e_2, e_3}; a definition taking a subspace of maximal weight and minimal dimension would wrongly give span{e_3}.

*Needs:* §2.1.

The weight adapters have APIs localWeight_bot, localWeight_top, weight_bot, weight_top, weightRatio_eq_of_local_sum_zero, and the supermodular inequality already stated. The local basis minimum exists for independent local forms; the global sum has finite support when c does. weightRatio uses proper U only in optimization, so its denominator n−dim U is positive. Its total value on U=⊤ is merely real division by zero and carries no optimization claim. (EF13, §15, Lem. 15.1 and (15.6), pp. 65–66.)

**Checks for local weight, global weight and ratio.**

- For rational coordinate forms and c_∞=(−1,1), the local and global weights of span(e₂) are 1, and those of span(1,1) are −1.
- The zero subspace has local and global weights zero and, for n≥1, ratio zero.
- With n=3 and c_∞=(−1,0,1), span(e₃) has weight 1 and ratio 1/2, while span(e₂,e₃) has weight 1 and ratio 1.
- If the same weights are zero at v, every local basis sum at v is zero, including for the whole space.

The intended exceptionalSubspace signature takes n≥1, L indexed by the supplier places, and c, and returns a K-submodule of K^n. Its valid-data contract assumes independence at each place and finite weight support. It constructs the unique minimum-dimensional proper maximizer of weightRatio; it does not depend on Q. The invalid-data value is ⊥. (EF13, §15, Lem. 15.2, pp. 66–68.)

Define twistedFiltration by the vertices of the upper convex hull of (dim U,w(U)): 0=T₀⊊⋯⊊T_r=Kⁿ with strictly decreasing segment slopes μ_l. Its penultimate term is exceptionalSubspace. The absolute filtration absoluteTwistedFiltration descends to this K-chain; the zero space has its one-term chain. The intended twistedFiltration signature returns a list of K-submodules from L and c. The strict-chain, penultimate-term and upper-hull contracts assume local independence and finite weight support, and the penultimate-term statement assumes n≥1. (EF13, §15, Lem. 15.4, p. 69; EF13, §15, Lem. 15.4, p. 70.)

Its API includes: twistedFiltration L c : List (Submodule K (Fin n→K)), the chain T_0 ⊊ ⋯ ⊊ T_r; The first term of twistedFiltration L c is ⊥; The last term of twistedFiltration L c is ⊤; twistedFiltration L c is a strictly increasing chain (List.Chain' (· < ·)); If r≥1, the term T_(r−1) equals exceptionalSubspace L c; The points (finrank T_l, weight T_l) are exactly the vertices of the upper convex hull of {(finrank U, weight U)}; The slopes µ(T_l, T_(l−1)) are strictly decreasing in l.

**Checks.**

- With c=0 and n≥1 the filtration is [⊥, ⊤]; for n=0 it is the single-term chain [⊥]=[⊤].
- Over ℚ with L=coordinates, c_∞=(−1, 1): the filtration is [⊥, span{e_2}, ⊤].
- The filtration has at most n + 1 terms.
- The filtration need not be a complete flag: with c=0 it has only the two terms ⊥ and ⊤ for every n≥2.
- For each of these rational coordinate examples, the absolute filtration is the ℚ̄-span of the displayed chain and restriction of its defining equations recovers the same chain after every finite base extension. In dimension zero it has one term; in the balanced two-coordinate case it has three.

**Adelic symmetric powers and absolute small vectors.** Build adelicSymmetricPowerHeight
for A∈GL_n(𝔄_K), using Euclidean norms at infinity and max norms at finite places,
normalized by [K:ℚ]. Require A to be integral invertible at almost every finite
place. Its subspace height uses the induced exterior power. The restricted
infinite product, extension invariance and local isometric reduction are part of
this target. For symmetric degree r, prove det(Sym^r A)=(det A)^binom(r+n−1,n).
Build absoluteBinarySmallBasis: for A∈GL₂(𝔄_K), r≥1, there are independent
algebraic y₁,y₂, each of coordinate-field degree at most r over K, with
H_A(y₁)H_A(y₂)≤2(r+1)^(1/r)C(K)^(2/r)|det A|_𝔄.
Here C(K)=|disc K|^(1/(2[K:ℚ])). Prove the fixed-field
adelic basis estimate in symmetric dimension r+1 from the §0.0 real
Minkowski second theorem and the ring-of-integers lattice. Factor the binary symmetric
forms over ℚ̄, use the local factor-height inequality, and select two independent
linear factors. The limit r→∞ removes C(K), giving product bound 2|det A|_𝔄
for infima, with arbitrarily close bases in finite extensions. (Roy–Thunder,
§§1,3–4, Lemmas 4.5,4.7–4.8, Lemma 5.2 and Proposition 5.3, pp.13–17.)
*Needs:* GlobalNumberFields's adeles and local extensions, §0.0 successive
minima and Tau Ceti's upper Minkowski bound `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume`, the covolume of the ring-of-integers lattice
(`NumberField.mixedEmbedding.covolume_integerLattice`), the §0.2 and §2.5 heights,
Mathlib symmetric powers, factorization and determinant API. All adelic-height and factor-selection
extensions in this paragraph are built here.

**Checks.**

- Sym^r of a diagonal two-by-two matrix has determinant (ab)^(r(r+1)/2).
- The factorization of X²−2Y² needs ℚ(√2); degree at most r refers to each selected factor's field, not a degree bound for their common compositum.
- For fixed K, (r+1)^(1/r)C(K)^(2/r) tends to 1, even when disc K≠1. Enlarging K in the fixed-field estimate alone does not give this limit.

**Absolute adelic minima and real-scale approximation.** Prove absoluteAdelicMinima:
for n≥2 and A as above, the ℚ̄-infima μ_i of H_A satisfy
|det A|_𝔄≤∏μ_i≤2^(n(n−1)/2)|det A|_𝔄. Prove the dual-height identity
H_A(U)=|det A|_𝔄 H_(A^−t)(U^⊥), reduce the first-minimum estimate by
induction to absoluteBinarySmallBasis, and modify one local norm along an
adapted flag to normalize all infima before multiplying. For every η>0 a
common finite extension contains independent x_i with H_A(x_i)≤(1+η)μ_i;
attainment at η=0 is not asserted. (Roy–Thunder, Theorem 1.1, Proposition 6.2
and Theorem 6.3, pp.17–20; ES02 §7 Proposition 7.1.)

Extend to independent local form systems with finitely many values and positive
real scales A_iv=1 outside finitely many places by absoluteMinimaRealScales.
Write D_A=∏_v |det L_v|_v/∏_i A_iv. Approximate each A_iv by the modulus
of a rational power of a nonunit local element; adjoin finitely many roots and
transport scales by local extension degrees. Let the multiplicative error tend
to 1. Replace Euclidean norms by sup norms, using H_sup≤H₂≤√n H_sup;
the product bounds become n^(−n/2)D_A≤∏λ_i≤2^(n(n−1)/2)D_A.
For form systems not coordinate outside a finite set, first factor out the local
max-norm of x: at almost every place every distinct coefficient matrix and its
inverse are integral, so this norm is independent of the selected matrix.
This makes the same finite adelic construction apply. Put A_iv=Q^c_iv to
obtain D_A=Δ_L Q^(−Σc_iv) and the next theorem, with no discriminant factor.
(ES02 §7 Corollary 7.2 and proof; EF13 §9 Proposition 9.2.)

**Checks.**

- Identity adelic data have D_A=1 and every infimum 1.
- Rational coordinate forms with c_∞=(1/2,−1/2) have product of infima 1 for every Q≥1, including irrational real Q.
- The approximating basis lives in a finite extension depending on η; neither an attained minimum nor a fixed field containing all approximants is required.
- A single local scale 2 changes D_A by 1/2; scaling a form globally by a rational nonzero number leaves its determinant product unchanged.

Prove absoluteMinkowskiSecondTheorem: for n≥2, independent local forms with finitely many values and finite weight support, let α=Σv,i cᵢv and Δ_L=∏v|det(L₁v,…,Lₙv)|v. For Q≥1, the absolute successive minima satisfy n^(−n/2)Δ_L Q^(−α)≤∏λᵢ≤2^(n(n−1)/2)Δ_L Q^(−α). This theorem concerns ℚ̄-minima; it is not the discriminant-free statement for K-rational minima. (EF13, §9, Prop. 9.2, p. 36.)

The absolute Davenport basis, gap spaces, filtration asymptotics and §2.8 compound construction consume this bound.

*Needs:* absoluteAdelicMinima and absoluteMinimaRealScales above.

Prove absoluteGapPrinciple: assume n≥2, local independence, ≤R distinct forms with R≥n, finite weights, Σᵢcᵢv=0 and Σv maxᵢcᵢv≤1. For 0<δ≤1 and A≥n^(1/δ), a single proper K-defined subspace contains all x with twisted height ≤Δ_L^(1/n)Q⁻δ throughout A≤Q<A^(1+δ/2). (EF13, §4, Prop. 4.2, p. 16; EF13, §4, Prop. 4.2, p. 18.)

*Needs:* §0.0 Hadamard inequalities.

Assume the preceding data are semistable and admit a finite place v₀ with Lᵢv₀=Xᵢ and cᵢv₀=0. Choose ε>0 so (1+ε)^(n+1)n2^(n²)<3^(n²), and (1+ε)²λᵢ<λᵢ₊₁ at every strict gap. Given independent gᵢ with H_L,c,Q(gᵢ)≤(1+ε/2)λᵢ, there are a finite extension and a permutation π yielding hᵢ with the same successive spans, |Lᵢw(hⱼ)|w≤n^(−s(w))Q^cᵢw off v₀ and |L_π(i),w(hⱼ)|w≤(3^(n²)min(λᵢ,λⱼ))^d(w|v₀) above v₀. This is absoluteDavenportBasis, the adapted-basis theorem. (EF13, §11, Lem. 11.3, pp. 43–44; EF13, §11, Lem. 11.3, p. 44.)

Use `NumberField`: `InfinitePlace`, `FinitePlace`, `prod_abs_eq_one`; `NumberField.InfinitePlace.mult`; `Height.mulHeight`; `Submodule.span`; `Module`: `finrank`, `finBasis`; `Matrix.det`; `Submodule`.

### 2.5a Elementary properties of the adelic heights `H_A`

Let `n ≥ 1` and `A = (A_v)_v ∈ GL_n(𝔄_K)`, integral invertible at almost every finite place, as in the paragraph on adelic symmetric powers of §2.5; write `H_A(x)` for adelicSymmetricPowerHeight and `H_A(U)` for its subspace height. Written out over a finite extension `E/K`, for nonzero `x ∈ E^n`, `H_A(x) = ∏_{w | ∞} |A_{v(w)} x|_w^(mult(w)/[E:ℚ]) · ∏_{w ∤ ∞} (max_i |(A_{v(w)} x)_i|_w)^(1/[E:ℚ])`, where `w` runs over the places of `E`, `v(w)` is the place of `K` below `w`, `A_{v(w)}` acts on `E_w^n` through `K_{v(w)} ⊂ E_w`, `|·|_w` is the Euclidean (Hermitian) norm on `E_w^n` at infinite `w`, `mult(w) ∈ {1, 2}`, and the absolute value of `E_w` is ideal-normalised at finite `w`. For an `E`-subspace `U ⊂ E^n` of dimension `p ≥ 1`, `H_A(U) = H_{Λ^p A}(y)` for a nonzero Plücker vector `y` of `U`, with `Λ^p A` acting on Plücker coordinates, and `H_A(0) = 1`. Over `E`, `H_A(x)` is `adelicHeight` and `H_A(U)` is `adelicSubspaceHeight`, with `A` acting on `E`-vectors through the extension map `𝔄_K → 𝔄_E`. Put `|det A|_𝔄 = ∏_v |det A_v|_v^(d_v)`, with `d_v = mult(v)/[K:ℚ]` at the infinite and `d_v = 1/[K:ℚ]` at the finite places of `K`.

Prove that the heights are well defined: `H_A(a·x) = H_A(x)` for `a ∈ E^×`, and `H_A(U)` does not depend on the Plücker vector. Prove the standard data: `H_1(x) = absoluteHeight2 x`, which is `height2 x` for `x ∈ K^n`, and `H_1(U) = subspaceHeight U` for `K`-subspaces `U ⊂ K^n` (`adelicSubspaceHeight_one`). Prove the change of basis: for `g ∈ GL_n(K)`, `H_{A·g}(g^(−1)x) = H_A(x)` and `H_{A·g}(g^(−1)U) = H_A(U)`. Prove the extreme cases: `H_A(E^n) = |det A|_𝔄` (`adelicSubspaceHeight_top`, where `|det A|_𝔄` is the `[K:ℚ]`-th root of the idele norm of `det A`); `H_A(E·x) = H_A(x)`; for `n = 1`, `H_A(x) = |det A|_𝔄` for every nonzero `x`.

*In Tau Ceti:* `Matrix.adelicHeight`, `Matrix.GeneralLinearGroup.adelicHeight_smul`, `Matrix.adelicHeight_one_eq_absoluteHeight2`, `Matrix.adelicHeight_one_algebraMap`, `Matrix.adelicHeight_mul_map_algebraMap`, for the height of vectors, its scalar invariance, its value at `A = 1` and its change of basis.

Scalar invariance and independence of the Plücker vector are the product formula for `E` (Mathlib `NumberField.prod_abs_eq_one`), since two Plücker vectors of `U` differ by a nonzero scalar. At the finitely many places where `A_v` is not integral invertible nothing changes; elsewhere `A_v` preserves the max norm (the local isometric reduction of §2.5), which gives the finiteness of the product and the value at `A = 1`, where the definition is that of `absoluteHeight2` and, through the Euclidean norm of the Plücker vector, of `subspaceHeight`. Change of basis: `(A·g)(g^(−1)x) = Ax` at every place, and `Λ^p(g^(−1))` maps a Plücker vector of `U` to one of `g^(−1)U`. For `U = E^n` a Plücker vector is a single nonzero coordinate times `e_1 ∧ ⋯ ∧ e_n`, `Λ^n A_v = det A_v`, and the product formula removes the coordinate; the factors `|det A_v|_w` at the places `w` above `v` then multiply to `|det A_v|_v^(d_v)` because the local degrees above `v` add up to `[E:K]`. A line `E·x` has the Plücker vector `x`, and `n = 1` is the computation for `U = E^1`.

(Roy–Thunder, §1: the height over every finite extension, the height of a line, the subspace height through the exterior power with its independence of the generator by the product formula, `H_A(0) = 1` and `H_A(E^n) = |det A|_𝔄`; p. 5 for the value at `A = 1` on subspaces; Proposition 4.2, (4.1), p. 11, with `m = n`, for the change of basis of vectors, which passes to subspaces through the exterior power. The case `n = 1` is the case `U = E^1`.)

**Checks.**

- `K = ℚ`, `n = 2`, `A_∞ = diag(1, e^(−c))`, `A_p = 1`: `H_A(e₂) = e^(−c)`, and `H_A(ℚ²) = e^(−c) = |det A|_𝔄`.
- `K = ℚ(i)`, `A = 1`, `x = (1, 1)`: the complex place has `mult = 2`, so `H_1(x) = (√2)^(2/2) = √2`, the value over `ℚ`; giving the complex place the exponent `1/[K:ℚ]` would give `2^(1/4)` and break the invariance under extension.
- `K = ℚ`, `n = 1`, `A_∞ = 2`, `A_p = 1`: `H_A(x) = 2·|x|_∞·∏_p |x|_p = 2` for every `x ≠ 0`; the infinite place alone would give `2|x|`.

*Needs:* §2.5 (adelicSymmetricPowerHeight with its adelic carrier, restricted product, extension invariance and local isometric reduction; `plucker`, `height2`, `absoluteHeight2`, `subspaceHeight`); GlobalNumberFields's adeles and local extensions; Mathlib `NumberField.prod_abs_eq_one`.

### 2.5b Submodularity of adelic subspace heights

Let `A ∈ GL_n(𝔄_K)` be as in §2.5a. For `K`-subspaces `V, W ⊂ K^n`, prove `H_A(V + W) · H_A(V ∩ W) ≤ H_A(V) · H_A(W)`. For `A = 1` this is the Struppeck–Vaaler inequality of §2.5 (subspaceHeight_inf_mul_sup_le), by the standard data of §2.5a.

At a place `v` of `K` give `K_v^n` the norm `|x|_{A,v} = |A_v x|_v` (Euclidean at the infinite places; at the finite places the max norm, which is the norm of the lattice `A_v^(−1)𝒪_v^n`) and its exterior powers the induced norms, so that `H_A(U) = ∏_v |y_U|_{A,v}^(d_v)` for a Plücker vector `y_U` of `U`. For `U′ ⊂ U`, extend a basis of `U′` by `z_1, …, z_k` to a basis of `U`; then `|y_U|_{A,v} = |y_{U′}|_{A,v} · |z̄_1 ∧ ⋯ ∧ z̄_k|_v`, the last norm being that of the images in `Λ^k(U/U′)` for the quotient norm of `|·|_{A,v}` (orthogonal projection at the infinite places, the quotient lattice at the finite places). Take `U′ = V ∩ W ⊂ U = V`, and `U′ = W ⊂ U = V + W` with the same `z_j`. The isomorphism `V/(V ∩ W) → (V + W)/W` induced by the inclusion does not increase quotient norms: at an infinite place the distance to `V ∩ W` is at least the distance to `W`, and at a finite place the map is integral for the quotient lattices. Its `k`-th exterior power therefore does not increase norms (Hadamard's inequality at the infinite places, the ultrametric bound on a determinant at the finite places), so `|y_{V+W}|_{A,v} · |y_{V∩W}|_{A,v} ≤ |y_V|_{A,v} · |y_W|_{A,v}` at every place, and the product over the places gives the inequality. If `V ⊂ W` the two sides are equal.

(Gaudron, Prop. 4.23, p. 61; its error term vanishes when the archimedean norms are Hermitian, as here.)

**Checks.**

- Over `ℚ` with `A = 1`, `V = ℚe₁`, `W = ℚ(1, 1)`: `V + W = ℚ²` and `V ∩ W = 0`, and the inequality reads `1 · 1 ≤ 1 · √2`, strictly.
- If every `A_v` is diagonal, `V = Ke₁` and `W = Ke₂` in `K²` give equality: both sides are `|det A|_𝔄`.
- `V ⊂ W` gives equality, `V + W = W` and `V ∩ W = V`.

*Needs:* §2.5a; §2.5 (subspaceHeight_inf_mul_sup_le, for the case `A = 1`); §0.0 Hadamard and Gram bounds; Mathlib determinants and exterior powers.

### 2.5c Northcott property of adelic subspace heights

Let `A ∈ GL_n(𝔄_K)` be as in §2.5a. Prove that there is a real number `c(A)` with `H_A(V) ≥ exp(−c(A) · dim V)` for every `K`-subspace `V ⊂ K^n`, and that for every real `B` only finitely many `K`-subspaces `V ⊂ K^n`, of all dimensions together, satisfy `H_A(V) ≤ B`. For `A = 1`, `c(A) = 0` is admissible (`one_le_subspaceHeight`), and the finiteness is `Submodule.finite_subspaceHeight_le`.

Let `T` be the finite set of places of `K` formed by the infinite places and the finite places at which `A_v` is not integral invertible. For `0 ≤ p ≤ n` and `v ∈ T`, the norm `y ↦ |Λ^p A_v y|_v` and the coordinate norm of `Λ^p K_v^n` (Euclidean at the infinite, max at the finite places) are comparable because `Λ^p A_v` is invertible: the first is at least `a_{p,v} > 0` times the second. At the places outside `T`, `Λ^p A_v` preserves the max norm (the local isometric reduction of §2.5). Applied to a Plücker vector of a `K`-subspace `V` of dimension `p`, this gives `H_A(V) ≥ c_p(A)·subspaceHeight(V)` with `c_p(A) = ∏_{v ∈ T} a_{p,v}^(d_v) > 0`. Since `subspaceHeight ≥ 1`, `H_A(V) ≥ c_p(A)`, so `c(A) = max_{1≤p≤n} max(0, −(log c_p(A))/p)` will do; and `H_A(V) ≤ B` forces `subspaceHeight(V) ≤ B/c_p(A)`, so Northcott for subspaces leaves finitely many `V` in each of the `n + 1` dimensions.

(Gaudron, Prop. 5.3, p. 64, with Prop. 4.12: the bound for the slopes `−log H_A(V)/dim V` and the finiteness of the subspaces of slope at least a given real, which is the finiteness above because the dimension takes finitely many values. The comparison of `H_A` with the untwisted height is Roy–Thunder, Lemma 3.1 and Proposition 4.1, pp. 8 and 11.)

**Checks.**

- Over `ℚ` with `A = 1` and `n = 2`, exactly six subspaces have `H_A ≤ √2`: `0`, `ℚ²`, `ℚe₁`, `ℚe₂`, `ℚ(1, 1)` and `ℚ(1, −1)`; the line `ℚ(a, b)` with `a, b` coprime has height `√(a² + b²)`.
- Over `ℚ` with `A_∞ = diag(1, e^(−c))`, `c > 0`, and `A_p = 1`, the line `ℚe₂` has `H_A = e^(−c) < 1`: unlike `subspaceHeight`, `H_A` can be smaller than `1`, and `c(A) = 0` is not admissible for this `A`.

*Needs:* §2.5a; §2.5 (`one_le_subspaceHeight`, `Submodule.finite_subspaceHeight_le`, the local isometric reduction).

### 2.6 Integer grids and hyperplanes

The sharp binary construction in this section precedes hyperplane nonvanishing,
then integer-grid nonvanishing, then the quantitative assembly in §2.8. It uses
§§1.2–1.3 and §2.5, and builds the following specialized intersection and height
theory for products of projective lines over algebraic fields of characteristic
zero. The elementary index estimate of §1.5 is a separate theorem.

**Binary index loci and intersection multiplicities.** Build binaryIndexLoci
on (ℙ¹)^m for m≥2, positive d and nonzero multihomogeneous F of multidegree d.
For t≥0 let Z_t be the locus where all divided derivatives of weight <t vanish;
there are finitely many relevant orders. Homogenize these derivatives back to
multidegree d by multiplying by block monomials, and saturate by the block
irrelevant ideals. Prove chart and projective-coordinate independence,
Z_0=(ℙ¹)^m, and that membership is weightedIndex≥t.
Build the effective cycles, Cartier cuts and multidegrees needed here:
for L=Σd_hL_h, L_h the hyperplane class of factor h, L_h²=0 and
(L_1⋯L_m)=1. Prove binaryIntersectionMultiplicity: if I is generated
by forms of multidegree d and its zero locus has codimension-s components Z_j,
then Σ_j length(O_(Z_j)/I O_(Z_j))(Z_j·L^e)≤(L^s·L^e), |e|=m−s.
Construct the cuts by integer combinations of at most C generators with
coefficients ≤C, C=m!∏d_h; retain the residual effective cycles, rather than
assuming the common zero locus is a complete intersection.
(E95 §§1–2, Lemmas 1,4,5 and (2.6)–(2.9).)

**Checks.**

- A nonzero constant has Z_t empty for t>0; the zero polynomial is excluded.
- On an affine chart, F=X₁^aX₂^b has index a/d₁+b/d₂ at the origin. At an equality threshold t this point belongs to Z_t, so the jet convention uses weight <t.
- For the principal ideal of X₁^a at a smooth point of its divisor the local length is a, not 1; replacing lengths by reduced components loses multiplicity.

**Persistent components and binary projections.** Prove binaryPersistentComponent:
if weightedIndex(F,P)≥ε, 0<ε≤m, putting ε′=ε/(m+1) gives an i∈{0,…,m}
and a component Z containing P common to Z_(iε′) and Z_((i+1)ε′).
For s=codim Z≥1 and δ_h=dim p_h(Z)−dim p_(h+1)(Z), where p_h projects
to factors h,…,m and the last empty projection has dimension 0, prove
length(O_Z/I O_Z)≥(ε′/s)^s∏d_h^(1−δ_h).
Construct the generic smooth projection and tangent-space calculation giving
this lower bound. Prove binaryProjectionMultidegrees: some e_h∈{0,1}
has Σe_h=dim Z, (Z·∏L_h^e_h)>0, all suffix sums
η_i=Σ_(j≥i)(δ_j−e_j)≥0, and
Σ_(i=2)^m η_i≥Σ_h dim π_h(Z)−dim Z.
Construct the generic hyperplane slices and the rank induction for this binary
projection lemma. Combine it with the multiplicity bound and degree ratios
d_h/d_(h+1)≥2m³/ε to show some π_h(Z) is the point P_h.
(E95 §4, Lemma 10; §5, Lemma 11 and (4.11).)

**Checks.**

- For a point all δ_h and e_h are 0, the multidegree is 1 and each coordinate projection is a point.
- For the diagonal in ℙ¹×ℙ¹, δ=(0,1) and e=(1,0) give η₂=1; both coordinate projections are full. The positive suffix sum detects this non-product component.
- For m=4, Θ=1/2 and d=(64³,64²,64,1), ε=mΘ=2 and ε′=2/5. These ratios are admitted; the elementary bound 8·(1/64)^(1/8)≈4.76 cannot establish index <2.

**Arithmetic heights of binary cycles.** Construct binaryArithmeticCycleHeight
for cycles on (ℙ¹)^m over ℚ̄ and nonnegative combinations of the L_h, normalized
by the field degree. Give its divisor recursion with finite-place intersection
lengths and archimedean integrals of logarithmic section norms for the
Fubini–Study metrics. Construct these local terms, their integrability and
field-extension invariance; prove independence of the section used in the
recursion, additivity and symmetry. Thus h(P_h,L_h)=log H₂(P_h),
h(Z,L^(m−s+1))≥0 for effective Z, and cutting by a nonvanishing section f
increases height by at most log H₂(coeff f)(Z·L^(m−s)).
Prove binaryArithmeticIntersectionBound: for integral generators of
multidegree d with every conjugate coefficient ℓ²-norm ≤H_σ, set
H=(∏_σ H_σ)^(1/D). The codimension-s components satisfy
Σ_j m_j h(Z_j,L^(m−s+1))≤m!∏d_h·(m²Σd_h+s log H).
Clear denominators and use the finite determinant ideal to obtain the
projective coefficient-height version; arbitrary generators cannot simply
be assumed integral and primitive in the original number field.
(E95 §3, (3.1)–(3.5), Lemmas 6–9; §5, (5.3)–(5.4).)

**Checks.**

- The point (1:1) has height log √2, so using the sup height 0 in this recursion is incorrect.
- A change of field from ℚ(√2) to ℚ(√2,i) keeps h((√2:1))=log √3; relative intersection heights would instead acquire the extension degree.
- Cutting a component by a section identically zero on it is excluded. The effective residual cycles from the preceding target contribute nonnegative heights and may be discarded only in the inequality.

**Binary index-height obstruction.** Prove binaryIndexHeightObstruction:
for m≥2, d_h>0, 0<Θ≤1, d_h/d_(h+1)≥2m²/Θ, nonzero binary
multihomogeneous F of degree d and nonzero algebraic pairs x_h, index≥mΘ
implies that some h satisfies
d_h log H₂(x_h)<(3m²/Θ)^m(Σd_h+log H₂(coeff F)).
Use the persistent component, its point projection and the arithmetic
intersection bound, retaining the strict numerical margin in the comparison
of the constants. This is the margin that permits the weak height hypothesis
in `sharp_roths_lemma`; E95's displayed strict height hypothesis alone does
not prove that boundary. (E95 §5, proof of Theorem 3; E96 §7, Lemma 23.)

**Checks.**

- Equality in all the lower height hypotheses still yields a contradiction to the strict obstruction.
- In m=4, Θ=1/2, d=(64³,64²,64,1), the height exponent is 96⁴ and the index threshold is 2; both constants remain those of the sharp theorem.
- Multiplying F by a nonzero algebraic scalar preserves its coefficient height and index. A zero pair is excluded because it is not a projective point.

Prove `sharp_roths_lemma`: let m≥2, d_h>0, 0<Θ≤1 and d_h/d_(h+1)≥2m²/Θ. For a nonzero polynomial F homogeneous of degree d_h in each binary block and nonzero algebraic pairs x_h with H₂(x_h)^d_h≥(exp(Σd_h)H₂(coeff F))^((3m²/Θ)^m), a Hasse jet of weight <mΘ is nonzero at x. The K-rational version is `sharp_roths_lemma`; weak≥is the formulation of E96 Lemma 23. (E96, §7, Lem. 23, preprint p. 64; E95, p. 1; E96, §1, preprint p. 2, §7.)

*Needs:* binaryIndexHeightObstruction and §§1.2,2.5.

Let m,N≥2, r_h>0, 0<ε≤1, r_h/r_(h+1)≥2m²/ε and F≠0 be homogeneous of degree r_h in N-variable blocks. If hyperplanes T_h have H₂(T_h)^r_h≥(exp(Σr_h)H₂(coeff F))^((N−1)(3m²/ε)^m), every choice of their bases admits nonzero integer combinations x_h with coefficient bounds N/ε and a nonzero jet at x of weight ≤2mε. (EF13, §12, Prop. 12.1, p. 49; EF13, §12, p. 49; E96, §7, Lem. 24, preprint p. 64; E96, §7, Lem. 25, preprint p. 67; E96, §7, Lem. 26, preprint p. 68.)

*Needs:* sharp_roths_lemma, the hyperplane restriction and grid-jet targets below, and §2.5.

For s∈ℕ and B>0, a=⌊B⌋ and b=⌊s/B⌋ satisfy s<(2a+1)(b+1), including s=0 and B<1. (E96, §7, Lem. 25, preprint p. 67.)

Over a characteristic-zero integral domain, a nonzero univariate polynomial of degree ≤s has a nonzero Hasse jet DⁱP(z) with z∈ℤ, |z|≤B and i≤s/B, for every B>0. (E96, §7, Lem. 25, preprint p. 67.)

**Checks.**

- Over ℚ, X(X−1)(X+1) vanishes on the entire B=1 grid, but its order-one Hasse derivative at 0 is −1. A value-only conclusion is false.
- For X³ and B=1/2, the only point is 0. Orders 0,1,2 vanish, but the order-three Hasse derivative is 1 and 3≤3/(1/2).
- Over 𝔽₂, X²−X is nonzero but vanishes at every integer image. With s=2 and B=3, the only allowed order is 0. Characteristic zero cannot be omitted.

For a commutative semiring, setting X₀=a commutes with Hasse differentiation in the remaining variables: Dᵈ(ev₀,a(D^(ke₀)P))=ev₀,a(D^(k,d)P). (E96, §7, Lem. 25, preprint p. 67.)

*Needs:* §1.2.

Under the characteristic-zero domain hypothesis and degreeOf₀ P≤s, choose |z|≤B and k≤s/B so Q=ev₀,z(D^(ke₀)P)≠0; every residual partial degree is at most the corresponding degree of P. (E96, §7, Lem. 25, preprint p. 67.)

*Needs:* §1.2.

Prove exists_rectangular_int_grid_jet: for nonzero P over a characteristic-zero integral domain with degreeOfⱼ P≤sⱼ and Bⱼ>0, there are integer zⱼ and jet orders dⱼ with |zⱼ|≤Bⱼ, dⱼ≤sⱼ/Bⱼ and DᵈP(z)≠0. Constants and no variables are included. (E96, §7, Lem. 25, preprint p. 67.)

**Checks.**

- For nonzero c∈ℚ the zero-order derivative of C c in zero variables evaluates to c.
- For P=(X₀³−X₀)X₁², budgets (1,1/2) and degree bounds (3,2), z=(0,0), d=(1,2) satisfy all bounds and DᵈP(z)=−1. Every order-zero grid value is zero.

*Needs:* §1.2.

With m≥1, N≥2, d_h>0 and ε>0, define w_d(u)=Σh,l u_hl/d_h. If w_d(i)<mε, Σl e_hl=Σa k_ha and k_ha≤d_hε/N for N−1 parameters per block, then w_d(i+e)<(2−1/N)mε<2mε. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- If k∈ℕ and k≤1/2 in ℝ, then k=0.
- With m=1,N=2,d=4,ε=1/2,i=0,e=k=1, the final weight is 1/4<3/4<1.

For independent vectors b_ha in each block over a field, a chosen parameter index and B≥1, any block-homogeneous H with H(Σa z_hab_ha)≠0 and integer |z_ha|≤B admits replacements within the same bound giving nonzero block representatives and the same value. A zero block can occur only with residual block degree zero. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- For H=1 over ℚ in two blocks of length 2, replacing both zero blocks by (1,0) preserves value 1 and makes both vectors nonzero.
- For H=X_(1,0)² over ℚ at blocks (0,0) and (2,0), replacing only the first block by (1,0) preserves value 4; zero coordinates inside the nonzero vectors are allowed.

*Needs:* §1.7.

Prove exists_nonzero_block_grid_jet_of_restriction: let K have characteristic zero, m≥1, N≥2, d_h>0 and 0<ε≤1. For block-homogeneous F and independent b_h1,…,b_h,N−1, assume w_d(i)<mε and the polynomial (DⁱF)(Σa Y_hab_ha)≠0. Then integer |z_ha|≤N/ε give nonzero blocks x_h and a jet j with w_d(j)<(2−1/N)mε and DʲF(x)≠0. (E96, §7, Lem. 26, preprint p. 68.)

**Checks.**

- For m=1,N=2,d=2,ε=1, F=X_(0,0)² and the line basis (1,0), z=1 and j=0 give a nonzero block, value 1, and weight 0<3/2.
- F=X₁ is nonzero over ℚ, but restriction to the line Y↦(Y,0) is the zero polynomial. F≠0 cannot replace the nonzero-restriction hypothesis.

*Needs:* §1.7; §1.2.

For an injective map of finite coordinate sets, extending a nonzero number-field vector by zero preserves H₂; in particular coordinate permutations preserve it. (E96, §1, preprint p. 2; §7, Lem. 24, preprint pp. 65–67.)

**Checks.**

- H₂(0,1,2,0)=H₂(1,2) over ℚ; padding and reindexing do not change the height.

*Needs:* §2.5.

Every nonzero subvector selected by an injective coordinate map has H₂ at most that of the original vector. (E96, §1, preprint p. 2; §7, Lem. 24, preprint pp. 65–67.)

*Needs:* §2.5.

For a nonzero number-field vector x and a≠0, H₂(ax)=H₂(x). (E96, §1, preprint p. 2; §7, Lem. 24, preprint pp. 65–67.)

**Checks.**

- Over ℚ, H₂(2,4,4)=3 and H₂(2,−1)²=5. Scaling the normal vector does not scale the projective height.

*Needs:* §2.5.

For a,b in a number field, H₂(b,−a)=H₂(a,b). (E96, §1, preprint p. 2; §7, Lem. 24, preprint pp. 65–67.)

**Checks.**

- H₂(0,0)=0 over ℚ. The binary swap/sign identity includes the zero vector; the large-pair theorem requires a nonzero pivot.

*Needs:* §2.5.

For N≥2 and b_p≠0, H₂(b)≤∏q≠p H₂(b_p,b_q). (E96, §1, preprint p. 2; §7, Lem. 24, preprint pp. 65–67.)

**Checks.**

- Over ℚ, H₂(1,2,2)=3 and H₂(1,2)²=5. The product bound is strict: 3<5.
- Over ℚ, H₂(1,1,1)²=3 whereas the native relative maximum height Height.mulHeight(1,1,1)=1.

*Needs:* §2.5.

Under those hypotheses some q≠p gives a nonzero binary direction (b_q,−b_p) orthogonal to (b_p,b_q) and H₂(b)≤H₂(b_q,−b_p)^(N−1). (E96, §1, preprint p. 2; §7, Lem. 24, preprint pp. 65–67.)

*Needs:* §2.5.

For nonzero P over a number field and a monomial Xᵃ, H₂(coeff(XᵃP))=H₂(coeff P); the coefficient vectors use their nonzero supports. (E96, §1, preprint p. 2; §7, Lem. 24, preprint pp. 65–67.)

Writing F∈K[E⊕B] as Q∈K[B][E], every nonzero outer coefficient Q_e has H₂(coeff Q_e)≤H₂(coeff F). (E96, §1, preprint p. 2; §7, Lem. 24, preprint pp. 65–67.)

Over a commutative semiring, coefficient slicing in E commutes with Hasse derivatives in B: (sumAlgEquiv(D^(inr_*i)F))_e=Dⁱ((sumAlgEquiv F)_e). (E96, §7, Lem. 24, preprint p. 66.)

**Checks.**

- For F=U²X³, the U² coefficient after the second Hasse X derivative is 3X, not 6X.

*Needs:* §1.2.

Let Q∈R[B][E] over a commutative semiring have no supported u with |u|<|e|. Under the substitutions X_b↦x_b+Σj A_bjU_j and outer variables ↦U_j, the coefficient of U^e is Q_e(x). (E96, §7, Lem. 24, preprint pp. 65–66.)

**Checks.**

- For F=X+U and X=U, the U coefficient after substitution is 2, whereas the original U coefficient evaluated at X=0 is 1. The selected outer degree 1 is not minimal; the hypothesis cannot be removed.

If F∈R[E⊕B] has block degrees d_h, a nonzero coefficient slice Q_e has binary block degrees d_h−s_h, where s_h=Σa e_ha≤d_h. (E96, §7, Lem. 24, preprint pp. 66–67.)

Over an infinite field, let F≠0, Q=sumAlgEquiv(F), x and A satisfy D^(inr_*i)F(u,x+Au)=0 for all u and all i∈J. A nonzero slice Q_e of minimal supported |e| satisfies DⁱQ_e(x)=0 for every i∈J. (E96, §7, Lem. 24, preprint pp. 65–66.)

**Checks.**

- F=U²(X−2Y+U)³ has zero U⁰ coefficient but nonzero U² coefficient (X−2Y)³. Setting U=0 would destroy the nonzero polynomial needed by the proof.
- At (X,Y)=(2,1), the second Hasse X derivative of (X−2Y)³ is 0 and the third is 1. Vanishing strictly below the index does not include the boundary.
- With no extra variables, the sole coefficient slice of X² is X². This is the N=2 case of the reduction.
- For UX−UX+U² the U coefficient is 0 and the U² coefficient is 1. The minimum is selected from the actual polynomial support after cancellation.

Over a nontrivial commutative semiring, multiplying a nonzero binary block-homogeneous polynomial of degrees δ_h by ∏h X_h,0^a_h keeps it nonzero and gives degrees δ_h+a_h. (E96, §7, Lem. 24, preprint pp. 66–67.)

**Checks.**

- X²(X−2Y)³ has weighted index 3/5 at (2,1) with both degree weights 5. The restored polynomial is homogeneous of degree 5.

For m,N≥2, d_h>0, 0<Θ≤1, ratios ≥2m²/Θ, nonzero block-homogeneous F over a number field and nonzero hyperplane normals b_h, assume H₂(b_h)^d_h≥(exp(Σd_h)H₂(coeff F))^((N−1)(3m²/Θ)^m). Then K-rational x_h in b_h⊥ and a Hasse order i of weight <mΘ give DⁱF(x)≠0. (E96, §7, Lem. 24, preprint pp. 64–67.)

*Needs:* §1.2.

A hyperplane T≤K^N, N≥2, has a nonzero normal b with T=b⊥ and subspaceHeight(T)=H₂(b). (E96, §7, equation (7.5) and Lem. 24, preprint p. 64.)

*Needs:* §2.5.

With §2.6’s hyperplane-nonvanishing hypotheses, every basis of each hyperplane admits i of weight <mΘ for which the substituted derivative polynomial is nonzero. This supplies the restriction hypothesis of the grid theorem. (E96, §7, Lem. 26, preprint p. 68; Lem. 24.)

*Needs:* §2.5.

Use `Nat`: `lt_floor_add_one`, `le_floor_iff`, `floor_le`; `Polynomial`: `factorial_smul_hasseDeriv`, `lt_rootMultiplicity_iff_isRoot_iterate_derivative`, `count_roots`, `card_roots'`; `MvPolynomial`: `finSuccEquiv`, `natDegree_finSuccEquiv`, `finSuccEquiv_coeff_coeff`, `degreeOf_coeff_finSuccEquiv`, `degreeOf_sum_le`, `eval_polynomial_eval_finSuccEquiv`, `coeff_monomial_mul`, `coeff_monomial_mul'`, `sumAlgEquiv`, `eval₂_sum`, `eval_eval₂`, `eval_zero`, `funext`; `LinearIndependent.ne_zero`; `finProdFinEquiv`; `NumberField.FinitePlace.hasFiniteMulSupport`; `Real`: `rpow_le_rpow`, `rpow_def_of_pos`, `rpow_le_rpow_iff`; `NumberField.prod_abs_eq_one`; `Finset.prod_one_add`; `Submodule`: `exists_le_ker_of_lt_top`, `eq_of_le_of_finrank_eq`, `mem_span_range_iff_exists_fun`; `Module.Dual.finrank_ker_add_one_of_ne_zero`; `Pi.basisFun`.

### 2.7 Block homogenization and indices

Work over a commutative ring R with finite block set B, affine variable set S, a block map b:S→B, and degrees d:B→ℕ. Write t_h(e)=Σ_(b(j)=h)e_j and A_d(e)=(d_h−t_h(e))_h⊕e. A polynomial is d-bounded when every supported e has t_h(e)≤d_h. Write H_d=blockHomogenize b d. The homogenizing coordinate belongs to its own block.

`blockHomogenize b d f` is Tau Ceti's `MvPolynomial.blockHomogenize` (`TauCeti/RingTheory/MvPolynomial/Block/Homogenize.lean`): Σe∈supp(f),∀h t_h(e)≤d_h coeff_e(f)X^A_d(e). It discards every monomial exceeding a block bound. For d-bounded f it is ordinary block homogenization without requiring localization. (E95, §1, pp. 221–222, p. 8.)

Its API includes: H_d(0)=0; H_d(f+g)=H_d(f)+H_d(g), without degree hypotheses; H_d(c·f)=c·H_d(f) for c∈R; For a unital ring map φ:R→A, H_d(map φ f)=map φ(H_d(f)). Zero coefficients created by φ are harmless; H_d(cY^e)=cX^(A_d(e)) if every t_h(e)≤d_h, and 0 otherwise; H_d(c)=c∏_h X_h0^(d_h); H_d(1)=∏_h X_h0^(d_h); H_0(f)=coeff_0(f), as a constant polynomial; For one block and one affine variable, rename the affine coordinate to 0 and the homogenizing coordinate to 1. Through uniqueAlgEquiv⁻¹, H_n(p) equals Polynomial.homogenize p n for all p and n.

**Checks.**

- Over ℚ, in one block of degree 2, y²−y homogenizes to Y²−X₀Y.
- The zero polynomial homogenizes to zero for degree 2.
- In one block of degree 1, y²+1 homogenizes to X₀, not Y²+X₀.
- Two variables in a single block of degree 1: y₁y₂ homogenizes to 0, even though each individual exponent is at most 1.
- Two variables in separate blocks, both degree 1: y₁y₂ homogenizes to Y₁Y₂.
- At degree 0, y+3 homogenizes to the constant 3.
- One block containing no affine variables, of degree 2: the constant 1 homogenizes to X₀².
- For one affine variable and degree 3, y+1 agrees with Polynomial.homogenize after sending inr to native coordinate 0 and inl to native coordinate 1.

The coefficient at u in H_d(f) is coeff_(u|S)(f) if u(inl h)+t_h(u|S)=d_h for every h, and zero otherwise, with no bound on f. (E95, §1, pp. 221–222, p. 8.)

For d-bounded f, A_d bijects its support onto that of H_d(f), preserving coefficients. (E95, §1, pp. 221–222, p. 8.)

For d-bounded f, H_d(f)(1,Y)=f as a polynomial. (E95, §1, pp. 221–222, p. 8.)

With one block and one affine variable, renaming inl to coordinate 1 and inr to coordinate 0 identifies H_n(p) with native Polynomial.homogenize p n, including n<deg p. (E95, §1, pp. 221–222, p. 8.)

For every f, H_d(f) is weighted homogeneous of degree d_h for each block-indicator weight; discarded overdegree terms cause no exception. (E95, §1, pp. 221–222, p. 8.)

A polynomial F homogeneous of degree d_h in each block satisfies H_d(F(1,Y))=F. (E95, §1, pp. 221–222, p. 8.)

For d-bounded f and a∈R^S, H_d(f)=Σγ∈Γ_d D^γf(a)∏h X_h0^(d_h−t_h(γ))∏j(Y_j−a_jX_b(j),0)^γ_j, where Γ_d consists of the nonnegative γ with every t_h(γ)≤d_h. (E95, §1, pp. 221–222, p. 8.)

*Needs:* §1.2.

For d-bounded f, the jet D^(κ⊕β)H_d(f)(1,a) is Σγ∈Γ_d,β≤γ,t_h(γ−β)≤κ_h D^γf(a)·∏j binom(γ_j,β_j)(−a_j)^(γ_j−β_j)·∏h binom(d_h−t_h(γ),κ_h−t_h(γ−β)). Thus only affine jets with t_h(γ)≤κ_h+t_h(β) contribute; both summation restrictions are necessary. (E95, §1, pp. 221–222, p. 8.)

**Checks.**

- Over ℚ, F=Y²−X₀Y has ∂F/∂X₀(1,1)=−1 while f(1)=0. Thus the source’s printed restriction to affine order β=0 when the homogeneous order is (1,0) is false.

*Needs:* §1.2.

For d-bounded f, D^(0⊕β)H_d(f)(1,a)=D^βf(a). (E95, §1, pp. 221–222, p. 8.)

*Needs:* §1.2.

For positive d_h and d-bounded f, all homogeneous jets at (1,a) of block weight <T vanish iff all affine jets at a of the corresponding weight <T vanish, for T∈[0,∞]. (E95, §1, pp. 221–222, p. 8.)

Under those hypotheses the affine and homogeneous weighted indices agree, including f=0 where both are ∞. (E95, §1, pp. 221–222, p. 8.)

**Checks.**

- For f=y²−y at a=1 and degree 2 over ℚ, both indices equal 1/2; derivatives of weight exactly 1/2 need not vanish.
- Over 𝔽₂, D²(y²−1)(1)=1, although the ordinary second derivative is 0. Hasse derivatives are necessary for the characteristic-free statement.

*Needs:* §1.2.

For nonzero d-bounded f over a number field, H₂(coeff H_d(f))=H₂(coeff f); this uses the Euclidean coefficient height. (E95, §1, pp. 221–222, p. 8.)

*Needs:* §2.6.

Use `MvPolynomial`: `monomial`, `as_sum`, `coeff_monomial`, `aeval`, `eval₂_monomial`, `uniqueAlgEquiv`, `coeff_uniqueAlgEquiv_symm`, `rename`, `IsWeightedHomogeneous`, `isWeightedHomogeneous_X`, `isWeightedHomogeneous_C`, `coeff_mul`; `Finsupp`: `sumElim`, `equivFunOnFinite`, `instLocallyFiniteOrder`; `Polynomial`: `homogenize`, `coeff_homogenize`; `add_pow`; `MvPolynomial.IsWeightedHomogeneous`: `sub`, `mul`, `pow`, `sum`.

### 2.8 Auxiliary polynomials and quantitative subspaces

The fixed-field and relative-field Siegel constructions below supply the
coefficient systems in this roadmap, including the basis form. Their real
successive-minima input is Tau Ceti's `ZLattice.successiveMin` and the upper
product bound is `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume`
(§0.0). They use the height foundation of §2.5.

**Saturated kernel-lattice covolume.** Prove kernelLattice_covolume here.
For a number field K of degree D, r₂ complex places, V≥0 and any K-subspace
W≤K^V of dimension m, construct Λ_W=W∩𝓞_K^V as a discrete full ℤ-lattice
in its real mixed-embedding span of dimension Dm. The ambient space is `PiLp 2 (fun _ : Fin V ↦ NumberField.mixedEmbedding.euclidean.mixedSpace K)`,
with one (Re,Im) copy per complex place, and Λ_W is measured by `ZLattice.covolume`
in the real span of W with its induced Euclidean volume. Mathlib's sup-normed
`mixedSpace` is not an inner-product space and does not fix this measure.
Prove covol(Λ_W)=(2^(−r₂)|disc K|^(1/2))^m·subspaceHeight(W)^D.
The lattice is the full saturated intersection; a finite-index sublattice
has a larger covolume and does not satisfy this identity. Prove the formula
from the archimedean Gram minors and the finite-place determinant ideal;
no freeness of W∩𝓞_K^V over 𝓞_K is assumed. The whole-space case consumes
`NumberField.mixedEmbedding.covolume_integerLattice`.
(Schmidt 1967, §3, Theorem 1; Fukshansky, §3, (17), p.6;
EF13, §6.1, p.27, height normalization.)
*Needs:* §2.5 heights, native mixed embeddings and ideal norms, and §0.0 Gram bounds.

**Checks.**

- W=K^V gives the V-th power of the ring-of-integers covolume; W=0 gives dimension zero and covolume 1.
- Over ℚ, W=ℚ·(1,2) has covolume and absolute Euclidean height √5; the sublattice generated by 2(1,2) has covolume 2√5.
- For K=ℚ(i), W=K·(1,i), subspaceHeight(W)=√2, its relative height is 2, and covol(Λ_W)=2. The complex-place and degree factors are both necessary.

Prove exists_ne_zero_height2_le, the fixed-field Siegel lemma. Let K have degree D and discriminant D_K. For U<V, U>0 and U nonzero linear forms in V variables, without a row-independence assumption, there is a nonzero kernel vector x with H₂(x)≤√V |D_K|^(1/(2D))(∏H₂(Lᵢ))^(1/(V−U)). Passing to a maximal independent subfamily only weakens the bound, since every nonzero form has H₂(Lᵢ)≥1. The kernel W then has dimension m≥V−U, and subspaceHeight W≤∏H₂(Lᵢ) by subspaceHeight_orthogonal and subspaceHeight_le_prod. Apply the first convex-body theorem of the supplier contract to the lattice W∩𝓞_K^V in the real Minkowski space of W, with Euclidean balls of a common radius at the infinite places. Use its covolume is (2^(−r₂)|D_K|^(1/2))^m·subspaceHeight(W)^D. The ball volumes give the factor √m≤√V, and an integral x has finite-place factors at most 1. (EF13, §13, Lem. 13.1, p. 50.)

**Checks.**

- Over ℚ with V=2 and the single form (1,2), the kernel is spanned by (−2,1) of height √5, within the bound √2·√5.
- Over ℚ the repeated form (1,1,0) with U=2, V=3 is allowed; the bound uses V−U=1 and gives 2√3, while the kernel vector (0,0,1) has height 1.
- A single nonzero form in one variable has zero kernel, so the hypothesis U<V is necessary.

*Needs:* §2.5 heights, duality and subspaceHeight_le_prod; kernelLattice_covolume and Mathlib’s first convex-body theorem.

**Extraction through field towers.** linearIndependent_card_le_finrank_mul is Tau Ceti's `LinearIndependent.card_le_finrank_mul` (`TauCeti/LinearAlgebra/LinearIndependent/Extraction/Basic.lean`):
let K and E be field extensions of F (the pinned statement allows any nontrivial F-algebra E), with K/F finite of degree D, V a
K-vector space and W an E-vector space, with compatible F-actions on both. For an F-linear map
f:V→W and any finite family u:ι→V with f∘u E-linearly independent,
#ι≤D dim_K(span_K u). Neither V nor W needs finite dimension. An F-basis
of span_K u has D dim_K(span_K u) members, and its images generate an
E-space containing f∘u.
Tau Ceti's `TauCeti.exists_linearIndependent_comp_of_lt_finrank_span` (same file), over any division ring K:
for u:Fin n→V and m:Fin k→ℕ, assume
j<dim_K(span_K{u_i:i≤m_j}) for every j:Fin k. Then there is
s:Fin k→Fin n with u∘s K-linearly independent and s_j≤m_j. The bounds m_j
need not be monotone; at stage j their prefix span contains a vector outside
the span of the j vectors already chosen.
Their combination is Tau Ceti's `TauCeti.exists_linearIndependent_comp_finrank_mul` (same file): if
u:Fin(Dk)→V has E-independent images under f, select k K-independent
members with s_j≤Dj, using zero-based indices. Specializing F=ℚ, E=ℝ and
f to the mixed embedding gives the selection used by siegelBasisExtraction.
(Ralf Stephan, [LinearIndependentRestrictScalars.lean](https://github.com/rwst/lean-code/blob/2eadabb0e181b894a4c49fb38b7e45daf6214b25/ForMathlib/LinearAlgebra/LinearIndependentRestrictScalars.lean),
the counting theorem, bounded-index selection theorem and degree-times-rank
corollary; BG06 §§2.9.10–2.9.18 for the number-field application.)

**Checks.**

- For K=ℚ(i), the mixed images of (1,0),(i,0),(0,1),(0,i) are real-linearly independent, but the first pair is K-dependent. The counting bound for that pair is 2≤2·1; omitting D would give the false inequality 2≤1. A K-independent pair can be selected with indices 0 and 2, within 0 and D.
- Over K=𝔽₄ and F=E=𝔽₂, an F-coordinate map K→F² sends an F-basis (1,α) to independent images. The same counting bound is 2≤2·1, so characteristic zero is unnecessary.
- For u=(e₁,e₂,e₃) and m=(2,1,2), every prefix has dimension greater than its stage. The selection s=(2,0,1) respects these nonmonotone bounds and remains independent.
- For k=0 the selected family and its bounds are empty; for the empty counting family both sides are zero.

*Needs:* Mathlib scalar towers, finite spans, `Module.finrank_mul_finrank`,
`Submodule.finrank_mono` and finite-family linear independence.

**Slices and extraction for the basis form of Siegel.** Prove siegelProductBallSlice:
for a k-dimensional subspace of ℝ^V, its central slice of [−1,1]^V has
intrinsic volume ≥2^k; for a k-dimensional complex subspace of ℂ^V, its slice
of the unit polydisc has real volume ≥π^k. Construct the product-of-balls
slicing argument, including the log-concave integral inequality used to obtain
the lower bounds; this specialized slicing work is owned here.
Apply `exists_linearIndependent_comp_finrank_mul` to prove
siegelBasisExtraction: in the Dk-dimensional mixed-embedding span of
a K-subspace W, a simultaneous real minimum family in W∩𝓞_K^V contains a
K-independent k-tuple whose j-th vector can be chosen among its first
D(j−1)+1 members. A K-span of j−1 vectors has real dimension D(j−1).
For the product of the local unit slices, the chosen vectors satisfy
∏Habs(x_j)≤(∏_(i=1)^(Dk)λ_i)^(1/D); finite-place factors are ≤1 and
monotonicity bounds each block of D minima from below by its first member.
For Euclidean local balls the same extraction bounds ∏H₂(x_j).
(BG06 Appendix C, Theorem C.3.8, §§2.9.10–2.9.18; the real-minima
calculus and product bound are the Tau Ceti declarations of §0.0.)

**Checks.**

- A coordinate k-plane has slice volume 2^k over ℝ and π^k over ℂ, including volume 1 at k=0.
- For D=2, a real independent pair can be K-dependent: 1 and i in K=ℚ(i). The second K-independent vector is selected among the first three real vectors, not necessarily the first two.
- For the rational line (1,1), the square slice has length 2√2≥2. A lattice of finite index changes the minima product; the saturated intersection is required for the height bound.

**Kernel bases of bounded height.** Prove siegelKernelBasis for any
matrix A:m×ι→K with arbitrary finite row and coordinate types,
M=#m, V=#ι, over a degree-D number field K, of rank R<V. With k=V−R,
its kernel has a K-basis x_1,…,x_k in 𝓞_K^V with
∏Habs(x_j)≤(2/π)^(kr₂/D)|disc K|^(k/(2D))H₂(rowSpace A).
Also prove the Euclidean bound
∏H₂(x_j)≤[(2^k/ω_k)^r₁(2^k/ω_(2k))^r₂]^(1/D)
|disc K|^(k/(2D))H₂(rowSpace A), where ω_a is the a-dimensional unit-ball
volume. Derive the one-vector bounds by taking the smallest height in the
basis. No independence of all rows and no freeness of the integral kernel
over 𝓞_K is assumed. Use saturated covolume, the upper product
bound, the local slice volumes and K-basis extraction. At K=ℚ the sup-height
product bound is √det(AAᵀ)/gcd(maximal minors) for a full-row-rank integral
matrix; dividing the content makes the vectors primitive. This case is
Tau Ceti's `Matrix.exists_linearIndependent_mulVec_eq_zero_prod_norm_le`
(`TauCeti/NumberTheory/Height/Arakelov/BombieriVaaler.lean`), consumed here.
(BG06 Theorem 2.9.4, Corollary 2.9.7, Proposition 2.9.18 and §2.8;
Bombieri–Vaaler, Theorems 1,2,8.)

**Checks.**

- The rational row (2,2) has Gram square root 2√2 and minor gcd 2, so the bound is √2 and is invariant under row scaling.
- Repeated rows (1,1,0) have rank 1 and kernel dimension 2; using the number of rows as rank loses a basis vector.
- For K=ℚ(i) and W=K(1,i), H₂(W)=√2 and covolume 2; the sup-height basis vector (1,i) has height 1 and satisfies the bound (2/π)^(1/2)·√2·√2=2(2/π)^(1/2), where the discriminant contributes 4^(1/4)=√2 and H₂(rowSpace A)=H₂(W)=√2.

**Relative-field Siegel and coefficient conditions.** Prove siegelRelativeKernelBasis:
for a finite extension F/K of degree r, A∈F^(M×V), restrict its equations
to K^V and let R be the rank of that K-linear system. If R<V and k=V−R,
its K-kernel has an integral K-basis with
∏Habs(x_j)≤|disc K|^(k/(2D))∏_(i=1)^M H₂,proj(A_i)^r,
where H₂,proj(y)=arakelovMulHeight(y)^(1/[F:ℚ]), including value 1 for a
zero row. In particular rM<V supplies V−rM independent solutions with
∏_(j≤V−rM)Habs(x_j)≤|disc K|^((V−rM)/(2D))∏H₂,proj(A_i)^r: keep the V−rM
vectors of smallest height, whose geometric mean is at most that of all k.
Dropping vectors alone does not lower the discriminant exponent. Construct the scalar-restriction matrix and kernel comparison,
then over a normal closure stack the r conjugates of each row. Its row space
is the extension of the restricted row space, by the invertible embedding
matrix; its height is ≤∏H₂,proj(A_i)^r by §2.5. Apply siegelKernelBasis and
descend the height by extension invariance. This bound does not use the
product of the heights of rows in an arbitrarily chosen F/K basis.
Package siegelCoefficientConditions on any finite monomial index set I:
a matrix of linear coefficient conditions with restricted rank R<#I has a
nonzero polynomial and a basis of the solution space with these bounds.
For total degree ≤d in s variables, #I=binom(d+s,s); for binary block degrees
d_h, #I=∏(d_h+1). Expose rank and #I separately and translate sup coefficient
height through §1.3. (BG06 Theorem 2.9.19 and proof, Corollaries 2.9.7–2.9.9;
W00 §3.2, Siegel's theorem.)

**Checks.**

- Over ℚ(√2)/ℚ the row (1,√2) restricts to rank 2: two unknowns leave no rational solution, but adding a zero third column gives the vector (0,0,1).
- For the basis 1,1000+√2 the coordinate rows are (1,−1000) and (0,1). Their separate heights change; the row space and the conjugate-row bound do not.
- A degree-zero polynomial and the condition that its sole coefficient vanish have R=#I=1, so no nonzero polynomial is promised. An empty condition matrix has rank 0, empty height product 1 and the monomial basis.

*Needs:* §§1.3,2.5, siegelKernelBasis, field embeddings and finite-extension linear algebra.

**Compound data for the gap.** Build absoluteCompoundGapData from EF13
(8.1)–(8.9), 1≤k<n and Q satisfying (11.8)–(11.9), using the adapted
basis of §2.5. Put p=n−k and N=binom(n,p). Index by lexicographically
ordered p-element subsets I_l and define compoundForms as the p-fold
exterior forms, compoundWeights ĉ_lv=Σ_(i∈I_l)c_iv, compoundVectors
ĥ_l=∧_(i∈I_l)h_i and compoundInfimaProducts ν_l=∏_(i∈I_l)λ_i.
The adapted permutation π induces the permutation π̂ by I_(π̂(l))=π(I_l).
These constructions commute with finite field extension. Define the
special-place compoundSpecialWeights by
ĉ_l,v₀(Q)=log(3^(n³)ν_(π̂⁻¹(l)))/log Q if π̂⁻¹(l)≠N, and
log(3^(n³)ν_(N−1))/log Q otherwise. Above v₀ multiply by d(w|v₀).
Here ν_l is lexicographically indexed, not sorted by size; ν_N and ν_(N−1)
are the largest and second largest products. Prove the evaluation bounds
|Ĺ_l,w(ĥ_j)|_w≤Q^ĉ_lw off v₀ and ≤Q^ĉ_lw(Q) above v₀ for j<N.
Prove Σ_l ĉ_lv=0 off v₀, max_l|ĉ_lv|≤(n−1)max_i c_iv,
Σ_(v≠v₀)max_l|ĉ_lv|≤n−1, Σ_l ĉ_l,v₀(Q)≤−δ/n and
max_l|ĉ_l,v₀(Q)|≤n. (EF13 §11 (11.10)–(11.22), Lemmas 11.3–11.5,
pp.43–48.) *Needs:* §2.5 absolute minima, adapted basis and exterior minors.

**Checks.**

- For n=3,k=1 and λ=(Q^(−1),Q^(1/2),Q^(1/2)), the two-fold products are (Q^(−1/2),Q^(−1/2),Q), with ν_(N−1)/ν_N=Q^(−3/2)=λ_k/λ_(k+1). One-fold products have last-two ratio 1.
- At v₀ the original weights vanish, but the special weights are logarithms of the modified products and need not vanish.
- The product Q^(Σ_l ĉ_l,v₀(Q))=3^(n³N)(∏λ_i)^binom(n−1,p−1)λ_k/λ_(k+1) is ≤Q^(−δ/n) under the stated threshold and gap hypotheses. For that numerical example and identity permutation, the modified sum is 81 log 3/log Q−3/2, hence ≤−1/3 for Q≥3^81. These examples test algebraic transport alone, without asserting semistability.

**Auxiliary polynomial in compound coordinates.** Prove
exists_compound_auxiliary_polynomial under EF13 (8.1)–(8.9), 1≤k<n,
N=binom(n,n−k), 0<ε≤1, m≥2nε⁻²log(4R/ε), positive integral r_h and
Q_h satisfying (11.8)–(11.9). There exists a specially constructed F≠0,
block-homogeneous of degrees r_h, with
H₂(coeff F)≤C_K(2^(3n)H_L^(R^n))^Σr_h,
C_K=|disc K|^(1/(2[K:ℚ])). For derivative order i expand
D^i F=Σ_(j∈U(r,i)) d^(v)_(i,j)(F) ∏_(h,l) Ĺ_l,v(X_h)^j_hl,
where residualBlockExponents U(r,i)={j≥0 : ∀h, Σ_l(i_hl+j_hl)=r_h}.
Define compoundDerivativeCoeff d^(v)_(i,j)(F) by this unique expansion.
For every i with Σ_(h,l)i_hl/r_h≤2mε and independently every j∈U(r,i),
the coefficient vanishes if
Σ_(h,l)ĉ_lv j_hl/r_h>4mnε max_a c_av off v₀, or if
Σ_(h,l)ĉ_l,v₀(Q_h)j_hl/r_h>−mδ/(nN)+4mnε at v₀.
Define compoundCoefficientProductNorm for the same expansion. For every derivative order i, including those outside the vanishing budget,
∏_v max_(j∈U(r,i))|d^(v)_(i,j)(F)|_v≤C_K(2^(6n)H_L^(2R^n))^Σr_h;
if the derivative is zero use coefficient norm zero. Build the weighted
support-counting inequalities of Lemmas 13.2–13.5, then apply the fixed-field
Siegel lemma exists_ne_zero_height2_le to these coefficient constraints. (EF13 §13
(13.21)–(13.29), Proposition 13.6 and its proof, pp.50–59.)
*Needs:* §2.5, absoluteCompoundGapData, formSystemHeight, §1.2 divided
jets and the fixed-field kernel estimate above.

**Checks.**

- D^1(X³)=3X²: i=1, j=2 and i+j=3. The derivative budget tests 1; a support-weight test uses 2.
- At i=0 the residual degree is r_h, and a bad nonconstant monomial of F already has coefficient zero. For the unrestricted polynomial X³ in identity form coordinates, d_(0,3)=1, so imposing a bad-support inequality must reject that polynomial.
- If an order exceeds a block degree, U(r,i) is empty and D^i F=0; no nonzero residual coefficient is invented.

Assume n≥2, ≤R independent distinct local forms with R≥n, finite weights, local sum zero, Σv maxᵢcᵢv≤1, 0<δ≤1, semistability and a finite coordinate place v₀ of zero weights. Put m₂=⌊61n⁶2^(2n)δ⁻²log(22n²2^nR/δ)⌋, ω₂=m₂^(5/2), C₂=(2H_L)^(m₂^(2m₂)). There are C₂≤Q₁<⋯<Q_m₂ such that every Q≥1 admitting a nonzero point of twisted height ≤Q⁻δ lies in [1,C₂)∪⋃h[Q_h,Q_h^ω₂). absoluteIntervalSemistable has these constants; its K-rational version gives an existential threshold. (EF13, §8, Thm. 8.1, p. 34; EF13, §8, p. 34.)

*Needs:* §2.5; §2.6.

Prove absoluteFiltrationAsymptotics: for the absolute upper-hull filtration with d_l=dim T_l and slopes μ_l, every δ>0 admits Q₀ such that Q≥Q₀ gives Q^(−μ_l−δ)≤λᵢ(Q)≤Q^(−μ_l+δ) for d_(l−1)<i≤d_l, and absoluteInfimumSpace(d_l,Q)=T_l. The K-rational asymptotic version is a separate target with its own minima. (EF13, §16, Thm. 16.1, p. 71.)

*Needs:* §2.5.

Each filtration term satisfies H₂(T_l)≤(max_L H₂(L))^(4^n). Consequently a finite effectively enumerable set of K-subspaces depending only on the forms contains every filtration term as weights vary. (EF13, §17, Prop. 17.5, p. 81; EF13, §2.4, p. 12.)

*Needs:* §2.5.

Under the normalized data of §2.5, put m₀=⌊10⁵2^(2n)n¹⁰δ⁻²log(3δ⁻¹R)⌋, ω₀=δ⁻¹log(3R), C₀=max(H_L^(1/R),n^(1/δ)). The exceptional subspace is effectively determinable; some C₀≤Q₁<⋯<Q_m₀ give: twisted height ≤Δ_L^(1/n)Q⁻δ and x outside that space imply Q∈[1,C₀)∪⋃h[Q_h,Q_h^ω₀). Endpoints are ineffective. absoluteIntervalResult retains these constants; interval_result is its K-rational existential-threshold version. (EF13, §2.4, Thm. 2.3, p. 12; EF13, §18, p. 82.)

*Needs:* §2.5.

Prove `parametric_subspace_theorem`, the parametric Subspace theorem for `IsTwistedData`: for the same normalized data, the finite set F of distinct forms of L and every real R≥#F, all small-height sets at Q≥C₀=max(H_L^(1/R),n^(1/δ)), with H_L=`formSystemHeight` F, are covered by one of at most 10⁶2^(2n)n¹⁰δ⁻³log(3δ⁻¹R)log(δ⁻¹log(3R)) proper K-defined subspaces. If all forms are coordinates or their sum, take C₀=n^(1/δ) and bound their number by 10⁶2^(2n)n¹⁰δ⁻³(log(6nδ⁻¹))². The typed target is the restriction to K-rational points, with the same threshold C₀; absoluteParametricSubspaceTheorem is the form on ℚ̄ⁿ. (EF13, §2.3, Thm. 2.1, p. 10; EF13, §1.3, Thm. 1.1, p. 4; EF13, §4, Thm. 2.1, Thm. 2.3, p. 20.)

*Needs:* §2.5.

For a finite set S of places, system forms L and exponents d, define the light adapters systemForms S L (L on S, coordinates outside S) and systemExponents S d ε (zero outside S and n/(n+ε) times the locally centered d on S). Use n≥2 and ε>0 for the system comparisons. Their APIs give evaluation on and off S, zero local weight sums, finite support, and the height comparison transporting each solution to parameter Q=H(x)^(1+ε/n) and δ=ε/(n+ε). (EF13, §5, (5.1)–(5.2), Lem. 5.1, pp. 21–23.)

**Checks.**

- S=∅ gives zero weights and coordinate forms everywhere.
- For n=2, ε=1 and d=(−3,0) at one selected place, the new weights are (−1,1).
- If d is constant in i at every selected place, all centered weights vanish.
- With a selected infinite place carrying forms (2X₁,X₂), those forms remain there while an unselected finite place has (X₁,X₂).

Prove absoluteAlgebraicSystemTransport: for n≥2, 0<ε≤1 and a finite-place inequality system with nonpositive dᵢv summing to −n−ε, algebraic forms of coefficient degree ≤D, augmented coefficient height ≤H* and ≤R distinct forms, pass to a Galois coefficient field K′. At v′|v transport L by τ_v′⁻¹ and set cᵢv′=d(v′|v)n/(n+ε)(dᵢv−n⁻¹Σⱼdⱼv), with coordinate forms and zero weights elsewhere. Then δ=ε/(n+ε), Q=H(x)^(1+ε/n), R′=RD+n and every Galois conjugate of a system solution has twisted height ≤Δ_L^(1/n)Q⁻δ; H_L≤n^(n/2)(H*)^(DR). All local extensions and determinant normalizations are retained. (EF13, §5, Lem. 5.1, p. 23.)

*Needs:* §2.5; §0.0 Hadamard inequalities.

Prove `subspace_theorem_for_systems`, the absolute quantitative Subspace theorem for systems: fix for every place v of K an extension |·|v to K̄ of its degree-normalized absolute value `normAbs v`, and take the data of the preceding system: n≥2, a finite set S of places, at each v∈S linearly independent forms L₁v,…,Lₙv with coefficients in K̄, inhomogeneous absolute heights H(1,Lᵢv)≤H*, [K(Lᵢv):K]≤D, at most R distinct forms, and dᵢv≤0 with Σv∈S Σᵢ dᵢv=−n−ε, 0<ε≤1. Then the x∈K̄ⁿ∖{0} with H(x)≥C₁=max((H*)^(1/(3RD)),n^(n/ε)) and |Lᵢv(σx)|v≤|σx|v A_v H(x)^dᵢv for every v∈S, every i and every σ∈Gal(K̄/K), where A_v=|det(L₁v,…,Lₙv)|v^(1/n) and |y|v=maxⱼ|yⱼ|v, lie in at most 10⁹2^(2n)n¹⁴ε⁻³log(3ε⁻¹RD)log(ε⁻¹log(3RD)) proper subspaces of K̄ⁿ defined over K. H is the absolute projective height `TauCeti.absoluteProjectiveTupleHeight`, and a subspace defined over K is the K̄-span of a K-subspace of Kⁿ. (EF13, §3.1–§3.3, (3.1)–(3.10), Thm. 3.1, pp. 12–14; EF13, §5, Thm. 3.1, p. 25.)

**Checks.**

- For x∈Kⁿ and forms with coefficients in K, so D=1, every σ∈Gal(K̄/K) fixes x and the forms, and the condition for all σ is the single inequality |Lᵢv(x)|v≤|x|v A_v H(x)^dᵢv; the K-points of the theorem are covered by the same subspaces. A statement for K-points only does not cover points of K̄ⁿ outside Kⁿ: applying it over each field K(x) gives a cover depending on that field.
- The zero vector satisfies every inequality, with both sides 0, and has projective height 1<C₁, since n^(n/ε)≥4 for n≥2; it is excluded by the height condition and by x≠0.
- S is never empty, since an empty S gives Σv∈S Σᵢ dᵢv=0≠−n−ε; at a place v∈S the n independent forms are distinct, so R≥n≥2, D≥1, log(3RD)≥log 6>1 and both logarithms in the bound are positive.
- For n=2, S={∞} over K=ℚ with the forms X₁−√2X₂ and X₂ (D=2, R=2) and d=(−2−ε,0): A_∞=|det|^(1/2)=1, and a primitive integer point x=(p,q) has |x|_∞=H(x)=max(|p|,|q|), so the conditions read |p−θq|≤max(|p|,|q|)^(−1−ε) and |q|≤H(x), with θ=±√2 the image of √2 under the embedding that defines the chosen extension at ∞. These are the approximations of Roth's theorem, and the theorem covers them by finitely many rational lines.

Prove absoluteSystemIntervalRefinement: for the same system put m₁=⌊10⁸2^(2n)n¹⁴ε⁻²log(3ε⁻¹RD)⌋ and ω₁=3nε⁻¹log(3RD). There are an effectively determinable proper exceptional space T and C₁≤H₁<⋯<H_m₁ such that each solution lies in T or has height in [1,C₁)∪⋃h[H_h,H_h^ω₁). The exceptional space belongs to a finite collection determined by the forms, while interval endpoints remain ineffective. The projective K-points outside T are finite. (EF13, §3.3, Thm. 3.3, p. 15; EF13, §1.1, p. 2.)

*Needs:* §2.5.

For q≥1 and 1/2≤γ<1 there is a finite set D of nonnegative vectors Γ with ΣΓᵢ=γ such that every nonnegative y with Y=Σyᵢ>0 admits Γ∈D with ΓᵢY≤yᵢ for all i. No cardinality bound is asserted. (ES02, §21, Lem. 21.1, p. 97.)

Use `Int.Matrix.exists_ne_zero_int_vec_norm_le`; `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`; `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`; `NumberField`: `prod_abs_eq_one`, `finite_setOfPred_mulHeight₁_le`; `Nat`: `lt_floor_add_one`, `floor_le`.

### 2.9 Subspace theorems and their first consequences

*Needs:* §2.1 general position, inverse-form bounds and extensions of absolute values; §2.8 for the product theorem.

Prove `subspace_theorem`, Schmidt's Subspace theorem: let n≥2 and L₁,…,Lₙ be independent linear forms with algebraic coefficients. For C,δ>0, all nonzero integer x with ∏ᵢ|Lᵢ(x)|≤C‖x‖∞⁻δ lie in finitely many proper ℚ-subspaces. (E19, ch. 7, Thm. 7.1, p. 138; Evertse, survey, §2, p. 4.)

Prove `subspace_theorem_general_position`: for r≥n≥2 algebraic linear forms in general position and C,δ>0, the inequality ∏ᵢ|Lᵢ(x)|≤C‖x‖∞^(r−n−δ) has its nonzero integer solutions in finitely many proper ℚ-subspaces. (E19, ch. 7, Thm. 7.4, pp. 140–141; E19, ch. 7, Thm. 7.4, Thm. 7.1, pp. 141–142.)

Prove `padic_subspace_theorem`, Schlickewei's p-adic Subspace theorem: let S contain ∞ and finitely many primes, with n≥2 independent algebraic linear forms at each place and chosen extensions of the absolute values. For C,ε>0, nonzero integer solutions of ∏p∈S∏ᵢ|Lᵢp(x)|p≤C‖x‖∞⁻ε lie in finitely many proper ℚ-subspaces. (E19, ch. 8, Thm. 8.7, p. 162; E19, ch. 8, p. 161; EF13, §1.1, p. 2.)

*Needs:* §2.8.

Prove `padic_subspace_theorem_general_position`: for rₚ≥n≥2 algebraic forms in general position at each p∈S and C,ε>0, primitive integer solutions of ∏p∈S∏ᵢ|Lᵢp(x)|p≤C‖x‖∞^(r∞−n−ε) lie in finitely many proper ℚ-subspaces. (E19, ch. 8, Thm. 8.8, p. 164; E19, ch. 8, Thm. 8.8, pp. 164–165.)

For n≥2, 0<ε≤1 and C>0, put Aᵢp=n max(1,maxⱼ|coefficientⱼ Lᵢp|p). A finite collection of exponent systems dᵢp≤0 with Σp,i dᵢp=−n−ε/2 covers every sufficiently large primitive solution of the preceding product inequality whose form values are nonzero: each such x satisfies |Lᵢp(x)|p≤Aᵢp‖x‖p‖x‖∞^dᵢp for one system. The lower height bound depends only on the displayed data. (ES02, §21, Lem. 21.1, p. 97; ES02, §21, Thm. 3.1, p. 97; EF13, §1.1, p. 2.)

*Needs:* §2.8.

There are finitely many effectively determinable proper subspaces depending only on the forms such that, for every C,δ>0, only finitely many solutions of the Subspace inequality lie outside them. The residual finite set has no effective height bound. (E19, ch. 7, Thm. 7.14, p. 151; EF13, §3, Thm. 3.3, p. 15.)

*Needs:* §2.8.

If an algebraic linear form vanishes at a nonzero integer x₀, every integer multiple of x₀ makes the product zero. Thus a proper subspace may contain infinitely many solutions. (E19, ch. 7, the remark before (7.3), p. 139.)

In three variables the forms X₁+√2X₂+√3X₃, X₁−√2X₂−√3X₃ and X₁−√2X₂+√3X₃ are independent, with determinant −4√6 in that row order. For 0<δ<1 their product inequality has infinitely many solutions on X₃=0 even after requiring a positive product of absolute values. (E19, ch. 7, the example of inequality (7.5), p. 140.)

Prove finite_two_forms_strict: in two variables, for independent algebraic forms and C,δ>0, imposing 0<|L₁(x)L₂(x)|≤C‖x‖∞⁻δ leaves only finitely many integer solutions. (E19, ch. 7, Lem. 7.3, p. 139.)

Prove roth_of_subspace_theorem: for complex algebraic α, κ>2 and C>0, finitely many rational ξ satisfy |ξ−α|≤CH(ξ)⁻κ. This includes rational α and its exact approximant. (E19, ch. 7, Corollary 7.2, pp. 138–139; E19, ch. 7, Corollary 7.2, p. 139.)

Prove finite_small_linear_form: for n≥1, algebraic αᵢ and C,δ>0, finitely many integer x satisfy 0<|Σαᵢxᵢ|≤C‖x‖∞^(1−n−δ). No independence assumption is needed because the exact zero values are excluded. (E19, ch. 7, Thm. 7.7, p. 143.)

Prove `finite_approximation_bounded_degree`: for complex algebraic ξ, d≥1, κ>d+1 and C>0, there are finitely many algebraic α of degree ≤d with |ξ−α|≤CH_naive(α)⁻κ. (E19, ch. 7, Thm. 7.8, p. 144.)

*Needs:* §0.1.

### Examples

The coordinate twisted height of (1,0) with c∞=(1/2,−1/2) is Q^(−1/2); its two infima are Q^(−1/2),Q^(1/2). The line spanned by (1,1) has H₂=√2, invariant under rescaling. The example forms in §2.1 have determinant 4√6 in the displayed Check order and −4√6 after swapping the last two rows. A vanishing form gives infinitely many multiples, so the Subspace theorem covers subspaces rather than asserting a finite solution set.

### Dependencies

Layers 0–1; §0.0 geometric estimates; GlobalNumberFields Layer 0 and its Tau Ceti place API; Mathlib finite-dimensional algebra and algebraic closures. Build §2.1's linear forms, general position and absolute-value extensions and then §§2.5–2.8 before the Subspace theorems of §2.9 and the quantitative applications in §§2.2–2.4.

## Layer 3: transcendence and logarithmic forms

### 3.1 Algebraic logarithms and Hermite integrals

`algebraicLogs` is Tau Ceti's `TauCeti.algebraicLogs` (`TauCeti/NumberTheory/Transcendental/AlgebraicLogs.lean`): the ℚ-submodule of ℂ whose underlying set is {λ∈ℂ:exp λ is algebraic over ℚ} (`TauCeti.mem_algebraicLogs`), so it is the ℚ-submodule of all algebraic logarithms. It contains every logarithm of each nonzero algebraic number, including nonprincipal branches λ+2πiℤ. Addition uses exp(λ+μ)=exp λ exp μ; rational division uses the algebraicity of roots. (W00, §1.1, Thm. 1.4, p. 3, PDF 23; E19, ch. 4, §4.3, p. 73.)

Its API includes `mem_algebraicLogs`: λ∈𝓛↔IsAlgebraic ℚ (exp λ); `mem_algebraicLogs_iff_exists_int`: λ∈𝓛↔∃ α≠0 algebraic, ∃ k : ℤ, λ=Complex.log α + k·2πi; `intCast_mul_two_pi_I_mem_algebraicLogs`: k·2πi∈𝓛 for every k : ℤ; `conj_mem_algebraicLogs`: λ∈𝓛→conj λ∈𝓛 (exp commutes with complex conjugation, conjugates of algebraic numbers are algebraic); `ofReal_log_mem_algebraicLogs`: For a positive rational q, (Real.log q : ℂ)∈𝓛.

**Checks.**

- 0∈algebraicLogs.
- π·i∈algebraicLogs, since exp(πi)=−1.
- 2πi∈algebraicLogs but 2πi ∉ Set.range Complex.log: a definition by principal logarithms only is wrong.
- ((Real.log 2 : ℝ) : ℂ)∈algebraicLogs, and it equals Complex.log 2.
- 1 ∉ algebraicLogs, by Hermite's theorem (§3.2) through `TauCeti.mem_algebraicLogs`: 𝓛 is not the set of algebraic numbers.

Every finite set of algebraic complex numbers lies in a finite Galois subfield of ℂ/ℚ. (E19, ch. 4, Thm. 4.11, Thm. 4.8, p. 69; Zhao, Basic.lean, proof of linearIndependent_exp' (the splitting field K of P in ℂ).)

A nonzero algebraic integer in a finite Galois subfield L⊂ℂ has a Galois conjugate of absolute value ≥1. (E19, ch. 3, Lem. 3.6, p. 42.)

The fundamental inequality of transcendence used below is the number-field size lower bound of §0.3: a nonzero algebraic integer of a number field of degree D has 1≤|σ(x)|·house(x)^(D−1) at every complex embedding σ.

Hermite's theorem, the transcendence of e=exp(1), is the case α=1 of the Hermite–Lindemann theorem of §3.2. (E19, ch. 4, §4.1, Thm. 4.1, p. 64.)

`hermiteIntegral f z` is Tau Ceti's `Polynomial.hermiteIntegral` (`TauCeti/NumberTheory/Transcendental/Lindemann/HermiteIntegral.lean`): z∫₀¹exp(z(1−t))f(zt)dt for f∈ℂ[X]. This is the segment integral of exp(z−u)f(u) from 0 to z. (E19, ch. 4, §4.1, p. 64.)

Its API includes `hermiteIntegral_eq_sumIDeriv`: F_f(z)=e^z(sumIDeriv f)(0)−(sumIDeriv f)(z), for every f and z; `norm_hermiteIntegral_le`: If ‖f(u)‖≤C for ‖u‖≤‖z‖ then ‖F_f(z)‖≤‖z‖ e^(‖z‖) C; `hermiteIntegral_add`: F_(f+g)=F_f + F_g; `hermiteIntegral_smul`: F_(c•f)=c • F_f; `hermiteIntegral_zero_right`: F_f(0)=0; `hermiteIntegral_C`: F_(C c)(z)=c (e^z − 1).

**Checks.**

- hermiteIntegral 1 z=exp z − 1.
- hermiteIntegral X 1=exp 1 − 2.
- hermiteIntegral f 0=0.
- hermiteIntegral X 1≠∫ u in 0..1, exp u * u (= 1): the kernel is e^(z−u), not e^u.
- hermiteIntegral f z=exp z * (z * ∫ x in 0..1, exp (−(x • z)) * f.eval (x • z)), the equivalent integral with kernel e^(−tz).

If C bounds |f(u)| on |u|≤|z|, then |hermiteIntegral f z|≤|z|exp(|z|)C; this is Hermite's estimate, Tau Ceti's `Polynomial.norm_hermiteIntegral_le` (`TauCeti/NumberTheory/Transcendental/Lindemann/HermiteIntegral.lean`). (E19, ch. 4, §4.1, Lem. 4.4, p. 65.)

For a finite exponential relation Σδⱼexp γⱼ=0, ΣδⱼhermiteIntegral f γⱼ=−ΣδⱼsumIDeriv(f)(γⱼ); this is `Polynomial.sum_mul_hermiteIntegral_of_sum_mul_exp_eq_zero` (same file). (E19, ch. 4, §4.1, Corollary 4.3, p. 64; E19, ch. 4, §4.2, Lem. 4.12(i)–(ii), p. 71.)

Use `IsAlgebraic`, `Transcendental`; `Complex`: `exp_nat_mul`, `exp_int_mul`, `exp_log`, `exp_eq_exp_iff_exists_int`, `exp_add`, `norm_exp`; `IsAlgebraic`: `mul`, `of_pow`, `inv_iff`; `IntermediateField.adjoin_rootSet_isSplittingField`; `IsGalois.of_separable_splitting_field`; `minpoly.irreducible`; `NumberField`: `exists_conjugate_one_le_norm`, `norm_norm_le_norm_mul_house_pow`, `house`, `house_nat_mul`; `AlgHom`: `restrictNormal'`, `restrictNormal_commutes`; `Algebra`: `isIntegral_norm`, `norm_ne_zero_iff`; `IsIntegrallyClosed.algebraMap_eq_of_integral`; `intervalIntegral.integral_eq_sub_of_hasDerivAt`; `Polynomial.sumIDeriv_eq_self_add`; `Polynomial`: `exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `sumIDeriv`; `FloorSemiring.tendsto_pow_div_factorial_atTop`; `Nat.exists_infinite_primes`; `intervalIntegral.norm_integral_le_of_norm_le_const`.

### 3.2 Formal exponential sums and Lindemann–Weierstrass

For an intermediate field L⊂ℂ, `expEval L`:L[L]→ₐ[L]ℂ is Tau Ceti's `TauCeti.LindemannWeierstrass.expEval` (`TauCeti/NumberTheory/Transcendental/Lindemann/ExpSum.lean`, stated for every commutative semiring with an algebra map to ℂ): Σδ_γ[γ]↦Σδ_γexp γ, where L[L]=AddMonoidAlgebra L L and [γ][γ′]=[γ+γ′]. It is the algebra lift of the exponential character. (E19, ch. 4, §4.2, p. 69; Zhao, Basic.lean, proof of algebraicIndependent_exp.)

Its API includes `expEval_single`: expEval L (single γ c)=c * exp γ; `expEval_apply`: expEval L x=Σ_(γ∈x.coeff.support) x.coeff γ * exp γ; expEval L (x * y)=expEval L x * expEval L y; expEval L (algebraMap L L[L] c)=c.

**Checks.**

- expEval L (single 0 c)=c.
- expEval L (single γ 1 * single γ' 1)=exp γ * exp γ'=exp (γ + γ').
- expEval ⊤ (single (π I) 1)=−1.
- For L=⊤: single 0 1 − single (2π I) 1≠0 but its image is 0; injectivity of expEval (the Lindemann-Weierstrass theorem) needs L⊆ℚ̄.
- expEval L=AddMonoidAlgebra.lift L ℂ L (expMonoidHom.comp (inclusion as a Multiplicative hom)).

`galConj τ` on L[L] is Tau Ceti's `TauCeti.LindemannWeierstrass.galConj` (same file): Σδ_γ[γ]↦Στ(δ_γ)[τ(γ)] for τ∈Gal(L/ℚ). It is a ring automorphism acting simultaneously on coefficients and exponents; fixedness means that τ permutes the supported coefficient–exponent pairs. (E19, ch. 4, §4.2, Thm. 4.11, p. 68.)

Its API includes `galConj_single`: galConj τ (single γ δ)=single (τ γ) (τ δ); `coeff_galConj`: (galConj τ x).coeff (τ γ)=τ (x.coeff γ); `galConj_refl`: galConj (AlgEquiv.refl)=RingEquiv.refl; `galConj_trans`: galConj (τ.trans σ)=(galConj τ).trans (galConj σ); `support_galConj`: (galConj τ x).coeff.support=(x.coeff.support).map τ; `forall_galConj_eq_iff`: (∀ τ, galConj τ x=x)↔∀ τ γ, x.coeff (τ γ)=τ (x.coeff γ); `galConj_prod_galConj`: For finite L/ℚ: galConj σ (∏_τ galConj τ x)=∏_τ galConj τ x (reindex τ ↦ τ.trans σ).

**Checks.**

- galConj τ (single 0 (q : L))=single 0 (q : L) for q∈ℚ.
- If I∈L and τ I=−I then galConj τ (single I I)=single (−I) (−I).
- If [L : ℚ]=2, s∈L and τ s=−s for the nontrivial τ, then single s 1 + single (−s) 1 is fixed by every galConj τ.
- If √2∈L and τ √2=−√2 then expEval L (galConj τ (single √2 1))=e^(−√2)≠e^(√2)=expEval L (single √2 1): evaluation is not Galois-equivariant.

For finite S⊂L, t=|S| and l,p∈ℕ, `auxPoly S l p γ` is Tau Ceti's `TauCeti.LindemannWeierstrass.auxPoly` (`TauCeti/NumberTheory/Transcendental/Lindemann/AuxPoly.lean`): (l^(tp)/(p−1)!)·(X−γ)^(p−1)∏γ′∈S,γ′≠γ(X−γ′)^p. If γ∈S, l≠0 and p≥1, its degree is tp−1. (E19, ch. 4, §4.2, Thm. 4.11, p. 70.)

Its API includes `natDegree_auxPoly`: γ∈S, l≠0, 1≤p ⇒ natDegree (auxPoly S l p γ)=S.card * p − 1; `auxPoly_map`: (auxPoly S l p γ).map τ=auxPoly (S.map τ) l p (τ γ) for τ : L ≃ₐ[ℚ] L; Values of the derivatives at the points of S.

**Checks.**

- auxPoly {γ} l p γ=C (l^p/(p−1)!) * (X − C γ)^(p−1).
- For L=⊥, S={0,1,…,n}, l=1, γ=0: auxPoly S 1 p 0=C (1/(p−1)!) * X^(p−1) * ∏_(a=1)^n (X − C a)^p (Evertse (4.3)).
- auxPoly {0, 1} 1 2 0=X^3 − 2X^2 + X.
- auxPoly {0} 1 3 0=C (1/2) * X^2: the coefficients are not algebraic integers, so the factor 1/(p−1)! must be tracked (Lemma 4.13(iii) divides by (p−1)!, not by p!).

For x=Σδ_γ[γ] with support S, `auxValue x l p γ` is Tau Ceti's `TauCeti.LindemannWeierstrass.auxValue` (`TauCeti/NumberTheory/Transcendental/Lindemann/AuxValue.lean`): −Σγ′∈S δ_γ′sumIDeriv(auxPoly S l p γ)(γ′). Its algebraic value lies in L. (E19, ch. 4, §4.2, Thm. 4.11, p. 71; E19, ch. 4, §4.2, Lem. 4.12(i)–(ii), p. 71.)

Its API includes: Analytic expression when expEval x=0; `auxValue_galConj`: τ (auxValue x l p γ)=auxValue x l p (τ γ) for Galois-fixed x; `isIntegral_auxValue`: integrality; `auxValue_ne_zero`: nonvanishing for large primes p; `norm_auxValue_le`: the bound C c^p/(p−1)!.

**Checks.**

- auxValue (single 0 1) l p 0=−l^p for p≥1.
- auxValue 0 l p γ=0.
- auxValue (single 0 1) 2 p 0=−2^p≠−1=auxValue (single 0 1) 1 p 0 for p≥1: M depends on the auxiliary integer l and is not an invariant of x.
- If expEval L x=0 then (auxValue x l p γ : ℂ)=Σ_(γ') (x.coeff γ' : ℂ) * hermiteIntegral ((auxPoly S l p γ).map (algebraMap L ℂ)) γ' (Lemma 4.12(i)).

If expEval L x=0, the complex image of auxValue equals Σγ′∈supp x δ_γ′hermiteIntegral(auxPoly S l p γ) γ′, for all l,p,γ. This is Tau Ceti's `TauCeti.LindemannWeierstrass.algebraMap_auxValue_eq_sum_hermiteIntegral` (`TauCeti/NumberTheory/Transcendental/Lindemann/AuxValue.lean`), consumed here. (E19, ch. 4, §4.2, Lem. 4.12(i)–(ii), p. 71.)

*Needs:* §3.1.

If x is fixed by every galConj, then τ(auxValue x l p γ)=auxValue x l p (τγ); for γ∈supp x, τγ is in the same support. This is Tau Ceti's `TauCeti.LindemannWeierstrass.auxValue_galConj` (same file), consumed here, which holds for every x in the form auxValue (galConj τ x) l p (τγ)=τ(auxValue x l p γ). (E19, ch. 4, §4.2, Lem. 4.12(i)–(ii), p. 71.)

For a number field L⊂ℂ, γ∈S, l≥1 with lγ′ integral for all γ′∈S, and prime p, put A_γ=l^t∏γ′≠γ(γ−γ′). This is integral and f^(p−1)(γ)=A_γ^p for f=auxPoly S l p γ. All other derivatives f^(j)(γ′), j≤p−1, vanish; for j≥p, f^(j)(γ′)/p is integral. These are Tau Ceti's `TauCeti.LindemannWeierstrass.eval_iterate_derivative_auxPoly_self`, `TauCeti.LindemannWeierstrass.eval_iterate_derivative_auxPoly_self_of_lt`, `TauCeti.LindemannWeierstrass.eval_iterate_derivative_auxPoly_of_ne` and `TauCeti.LindemannWeierstrass.isIntegral_eval_iterate_derivative_auxPoly_div` (`TauCeti/NumberTheory/Transcendental/Lindemann/AuxPoly.lean`), consumed here. (E19, ch. 4, §4.2, Lem. 4.13, p. 72.)

If every coefficient of x is integral, γ∈supp x and l clears its exponents, then every prime p>|N(δ_γ)N(A_γ)| makes auxValue x l p γ an integral nonzero element. These are Tau Ceti's `TauCeti.LindemannWeierstrass.isIntegral_auxValue` and `TauCeti.LindemannWeierstrass.auxValue_ne_zero` (`TauCeti/NumberTheory/Transcendental/Lindemann/AuxValue.lean`), consumed here. (E19, ch. 4, §4.2, Lem. 4.14, p. 72.)

For expEval L x=0 and l≥1 there are C,c>0 with |auxValue x l p γ|≤Cc^p/(p−1)! for every p≥1 and supported γ. These finitely many values are eventually all <1. These are Tau Ceti's `TauCeti.LindemannWeierstrass.norm_auxValue_le`, with the explicit bound (Σ|δ_γ′|)·R·exp(R)·(l(2R+1))^(tp)/(p−1)! when the support lies in |z|≤R, and `TauCeti.LindemannWeierstrass.eventually_norm_auxValue_lt_one` (same file), consumed here. (E19, ch. 4, §4.2, Lem. 4.15, Exercise 4.3, pp. 72-73.)

*Needs:* §3.1.

For L/ℚ finite Galois, a nonzero x∈L[L] fixed by every galConj has expEval L x≠0. This is Tau Ceti's `TauCeti.LindemannWeierstrass.expEval_ne_zero_of_forall_galConj_eq` (`TauCeti/NumberTheory/Transcendental/Lindemann/Galois.lean`), consumed here; `TauCeti.LindemannWeierstrass.expEval_injective` in the same file removes the invariance hypothesis. (E19, ch. 4, §4.2, Thm. 4.11, p. 68; E19, ch. 4, §4.2, Thm. 4.11, p. 71.)

*Needs:* §3.1.

For every injective family of algebraic exponents u, the family exp(uᵢ) is linearly independent over ℚ̄. This is Tau Ceti's `TauCeti.linearIndependent_exp` (`TauCeti/NumberTheory/Transcendental/Lindemann/Theorem.lean`), consumed here. (E19, ch. 4, §4.2, Thm. 4.8, p. 67; E19, ch. 4, §4.2, Thm. 4.11, Thm. 4.8, pp. 69-70; Zhao, Basic.lean, theorem linearIndependent_exp.)

*Needs:* §3.1.

Prove `Transcendence.transcendental_exp_of_isAlgebraic`, the Hermite–Lindemann theorem: for algebraic α≠0, exp α is transcendental over ℚ. If β=exp α were algebraic, then 1·exp α−β·exp 0=0 would be a nontrivial relation over ℚ̄ between the exponentials of the distinct algebraic numbers α and 0, contradicting Tau Ceti's `TauCeti.linearIndependent_exp`. (E19, ch. 4, §4.2, Corollary 4.9(i), p. 67; W00, §1.1, Thm. 1.2, p. 2.)

Prove `Transcendence.transcendental_pi`: π is transcendental over ℚ. If π were algebraic, so would be πi, and exp(πi)=−1 would contradict the Hermite–Lindemann theorem. (E19, ch. 4, §4.2, Corollary 4.9(ii), p. 67.)

If algebraic uᵢ are ℚ-linearly independent, exp(uᵢ) are algebraically independent over ℚ̄. The semiring signature uses the equivalent LinearIndependent ℕ condition. This is Tau Ceti's `TauCeti.algebraicIndependent_exp` (same file), consumed here. (E19, ch. 4, §4.2, Corollary 4.10, p. 67; Zhao, Basic.lean, theorem algebraicIndependent_exp.)

Every λ∈algebraicLogs with λ≠0 is transcendental: if λ were algebraic, the Hermite–Lindemann theorem would make exp λ transcendental, contradicting `TauCeti.mem_algebraicLogs`. The argument is branch-free; the principal logarithm alone would omit the nonzero logarithms 2πik of 1. (W00, §1.1, p. 2, the reformulation ℚ̄∩𝓛={0} after Thm. 1.2.)

*Needs:* §3.1.

Use `AddMonoidAlgebra`: `lift`, `lift_single`; `Complex`: `expMonoidHom`, `exp_pi_mul_I`, `isIntegral_I`; `MonoidAlgebra`: `mapDomainRingEquiv`, `mapRingEquiv`; `Polynomial`: `sumIDeriv`, `sumIDeriv_map`, `eval_map`, `aeval_iterate_derivative_self`, `aeval_iterate_derivative_of_lt`, `exists_iterate_derivative_eq_factorial_smul`; `Algebra`: `norm`, `norm_algebraMap`, `isIntegral_norm`, `norm_ne_zero_iff`; `IsIntegrallyClosed.algebraMap_eq_of_integral`; `FloorSemiring.tendsto_pow_div_factorial_atTop`; `Algebra.IsAlgebraic.exists_integral_multiples`; `Nat.exists_infinite_primes`; `TwoUniqueProds.toUniqueProds`; `linearIndependent_iff'`, `isAlgebraic_iff_isIntegral`, `irrational_pi`, `algebraicIndependent_iff`; `IsAlgebraic.restrictScalars`; `Real.pi_ne_zero`.

### 3.3 One-variable zero estimates and Gelfond–Schneider

For Schneider’s construction fix a number field K⊂ℂ of degree d, λ∈ℂ and β∈K with α=exp λ and γ=exp(βλ) in K. Constants depend only on K,λ,β. For Gelfond’s construction additionally assume λ≠0 and β∉ℚ, write h=[K:ℚ], m=2h+2 and choose an integer c₀≥1 with c₀α,c₀β,c₀γ integral. For positive n,q with q²=2mn set R_η(z)=Σa,b=1..q η_ab exp((a+bβ)λz); its constants depend only on K,λ,β,c₀. These fixed-data conventions apply to the respective estimates below.

For differentiable f:ℝ→ℝ and a finite nonempty set S of zeros, f′ has a set of |S|−1 zeros separating consecutive elements of S. (E19, ch. 4, §4.4, Exercise 4.5, p. 79.)

For r≥1, distinct real γₖ and nonzero pₖ∈ℝ[X], every finite zero set of Σpₖ(x)exp(γₖx) has size ≤Σ(1+deg pₖ)−1. This is Tau Ceti's `TauCeti.card_lt_of_sum_eval_mul_exp_eq_zero` (`TauCeti/Analysis/SpecialFunctions/Exp/ExponentialPolynomial.lean`), consumed here; `TauCeti.finite_setOf_sum_eval_mul_exp_eq_zero` in the same file is the finiteness of the full zero set. (E19, ch. 4, §4.4, Lem. 4.23, p. 79.)

An entire function with vanishing derivatives of orders <kᵢ at distinct aᵢ factors as f(z)=g(z)∏(z−aᵢ)^kᵢ with entire g. This is Tau Ceti's `AnalyticOnNhd.exists_eq_prod_pow_smul` (`TauCeti/Analysis/Analytic/ExtractZeros.lean`), consumed here, which states it for a function analytic on a neighbourhood of any set, with the multiplicities read from `analyticOrderAt`. (E19, ch. 4, §4.4, Lem. 4.24, p. 80; KW26, §3, p. 10.)

Under those multiplicity hypotheses, |aᵢ|≤R, R>0, T≥3R and |f(w)|≤M on |w|=T imply |f(z)|≤M(3R/T)^Σkᵢ on |z|≤R. This is Tau Ceti's `TauCeti.norm_le_mul_three_mul_div_pow` (`TauCeti/Analysis/Complex/Schwarz.lean`), consumed here, which needs f analytic only on a neighbourhood of the closed disc of radius T; `TauCeti.norm_le_mul_prod_div_pow` in the same file is the form with the product ∏(|z−aᵢ|/(T−|aᵢ|))^kᵢ. (E19, ch. 4, §4.4, Lem. 4.26, p. 80; W00, §2.2, Lem. 2.4, p. 37, PDF 57.)

Schneider's auxiliary function is Tau Ceti's `TauCeti.exists_schneider_auxiliary_algebraic` (`TauCeti/NumberTheory/Transcendental/GelfondSchneider/SchneiderAuxiliary.lean`), consumed here: for α, β, γ∈K there is c_1 > 0 such that for all integers L≥3 and D_1, D_2 with D_1D_2≥2dL² there are integers a_(ij) (0≤i < D_1, 0≤j < D_2), not all zero, with |a_(ij)|≤exp(c_1(D_1 log L + D_2L)), such that y_(ab) := Σ_(i,j) a_(ij)(a + bβ)^i α^(aj)γ^(bj)∈K vanishes for all a, b∈{1, …, L}. With α=exp λ and γ=exp(βλ), the function F(z) := Σ_(i,j) a_(ij) z^i e^(jλz) satisfies F(a + bβ)=y_(ab) for all integers a, b≥0, so F vanishes at z=a + bβ for a, b∈{1, …, L}. Integer coefficients are the stronger conclusion: they are algebraic integers of house |a_(ij)|. (E19, ch. 4, §4.4, Lem. 4.22, p. 77.)

Assume β ∉ ℚ. Parameters: M≥1 an integer, L := 2dM², D_1 := (2d)²M³, D_2 := 2dM (so D_1=√(2d)L^(3/2), D_2=√(2d)L^(1/2), D_1D_2=2dL²), c := 1 + ⌊√(2d)⌋, and F, a_(ij), y_(ab) as in Lemma 4.22 for these parameters. There is c_4 such that |F(a + bβ)|≤exp(c_4L^(3/2) log L − L²) for all integers 1≤a, b≤cL. This is Tau Ceti's `TauCeti.exists_norm_schneider_auxiliary_le_exp_rpow` (`TauCeti/NumberTheory/Transcendental/GelfondSchneider/AnalyticBound.lean`), consumed here: it holds for every coefficient family with |a_(ij)|≤exp(c_1(D_1 log L + D_2L)) whose function vanishes at a + bβ for 1≤a, b≤L, for all 0≤a, b≤cL and every c∈ℕ, with c_4 depending on β, λ, d, c_1 and c. (E19, ch. 4, §4.4, Lem. 4.27, pp. 80–81.)

Parameters: M≥1 an integer, L := 2dM², D_1 := (2d)²M³, D_2 := 2dM (so D_1=√(2d)L^(3/2), D_2=√(2d)L^(1/2), D_1D_2=2dL²), c := 1 + ⌊√(2d)⌋, and F, a_(ij), y_(ab) as in Lemma 4.22 for these parameters. There is c_5 such that for every field embedding σ : K→ℂ and all integers 1≤a, b≤cL: |σ(y_(ab))|≤exp(c_5L^(3/2) log L); hence house(y_(ab))≤exp(c_5L^(3/2) log L). This is Tau Ceti's `TauCeti.exists_house_schneider_value_le_exp_rpow` (`TauCeti/NumberTheory/Transcendental/GelfondSchneider/SchneiderAuxiliary.lean`), consumed here, which bounds the house for all integer coefficients with |a_(ij)|≤exp(c_1(D_1 log L + D_2L)) and all 0≤a, b≤cL. (E19, ch. 4, §4.4, Lem. 4.27(ii), pp. 80–81.)

Parameters: M≥1 an integer, L := 2dM², D_1 := (2d)²M³, D_2 := 2dM (so D_1=√(2d)L^(3/2), D_2=√(2d)L^(1/2), D_1D_2=2dL²), c := 1 + ⌊√(2d)⌋, and F, a_(ij), y_(ab) as in Lemma 4.22 for these parameters. Let m≥1 be an integer with mα, mβ, mγ integral. Then m^(D_1+2cLD_2)·y_(ab) is integral over ℤ for all integers 1≤a, b≤cL, and m^(D_1+2cLD_2)≤exp(c_6L^(3/2)). These are Tau Ceti's `TauCeti.isIntegral_intCast_pow_mul_schneider_value` (integrality, for all integer coefficients a_(ij) and all a, b≤B with exponent D_1+2BD_2) and `TauCeti.exists_abs_pow_schneider_exponent_le_exp_rpow` (the size of the denominator), both in `TauCeti/NumberTheory/Transcendental/GelfondSchneider/SchneiderAuxiliary.lean` and consumed here. (E19, ch. 4, §4.4, Lem. 4.27, pp. 80–81.)

Let α, β be real algebraic numbers with α > 0, α≠1 and β ∉ ℚ. Then α^β=e^(β log α) (Real.rpow, log the real logarithm) is transcendental. This is Tau Ceti's `TauCeti.transcendental_rpow` (`TauCeti/NumberTheory/Transcendental/GelfondSchneider/Theorem.lean`), consumed here. (E19, ch. 4, §4.4, Thm. 4.21, p. 76; E19, ch. 4, §4.4, Thm. 4.21, p. 82.)

*Needs:* §3.1.

For all k, t∈ℕ: R_η^(k)(t)=λ^k · Σ_(a,b) η_(ab)(a + bβ)^k α^(at)γ^(bt). This is Tau Ceti's `RingHom.iteratedDeriv_gelfond_auxiliary_natCast` (`TauCeti/NumberTheory/Transcendental/GelfondSchneider/Gelfond/Auxiliary.lean`), consumed here, stated for a ring homomorphism σ into ℂ with σ(α)=exp λ and σ(γ)=exp(σ(β)λ) and for any coefficients η. (KW26, §3, p. 7; Soundararajan–Petrow, p. 11.)

There is c_1≥1 such that for all positive integers n, q with q²=2mn there is η∈𝓞_K^(q×q), η≠0, with house(η_(ab))≤c_1^n n^((n+1)/2) for all a, b, and R_η^(k)(t)=0 for all 0≤k < n and t∈{1, …, m}. (KW26, §3, pp. 6-7; Soundararajan–Petrow, p. 14.)

Let ρ_1, …, ρ_N∈ℂ be pairwise distinct and c∈ℂ^N, c≠0. Then the entire function E(z) := Σ_i c_i e^(ρ_i z) is not identically zero; consequently its order of vanishing analyticOrderAt E z_0 is finite at every z_0∈ℂ. This is Tau Ceti's `TauCeti.analyticOrderAt_sum_mul_cexp_lt_card` (`TauCeti/Analysis/SpecialFunctions/Exp/ExponentialPolynomial.lean`), consumed here, with the sharper conclusion that the order is less than N; `TauCeti.exists_lt_card_iteratedDeriv_sum_mul_cexp_ne_zero` in the same file gives a nonzero derivative of order less than N at z_0. (KW26, §3, p. 8.)

Let η≠0 be as in Gelfond's auxiliary function: vanishing to order n at 1, …, m (Siegel's lemma over 𝓞_K). Then there are r≥n and t_0∈{1, …, m} with R_η^(k)(t)=0 for all k < r and all t∈{1, …, m}, and R_η^(r)(t_0)≠0. This is Tau Ceti's `RingHom.exists_iteratedDeriv_gelfond_auxiliary_ne_zero` (`TauCeti/NumberTheory/Transcendental/GelfondSchneider/Gelfond/Auxiliary.lean`), consumed here, which holds for every nonzero η and every nonempty finite set of natural numbers in place of {1, …, m}, and gives in addition r < q²; its algebraic form is `TauCeti.exists_gelfond_value_ne_zero` in the same file. (KW26, §3, pp. 7-8.)

There is c_2≥1 such that, for n, q, η, r, t_0 satisfying the preceding auxiliary-function and first-nonvanishing-derivative hypotheses, the number ρ := Σ_(a,b) η_(ab)(a + bβ)^r α^(at_0)γ^(bt_0)∈K is nonzero and |ρ|≥c_2^(−r) r^(−(h−1)(r+1)). (KW26, §3, p. 9; Soundararajan–Petrow, p. 15.)

*Needs:* §3.1.

There is c_3≥1 such that, for n, q, η, r, t_0 satisfying the preceding auxiliary-function and first-nonvanishing-derivative hypotheses and ρ the preceding algebraic derivative value: |ρ|=|λ|^(−r)|R_η^(r)(t_0)|≤c_3^r r^(((3−m)r+1)/2). (KW26, §3, pp. 9-12; Soundararajan–Petrow, pp. 14-15.)

Prove `GelfondSchneider.transcendental_exp_mul`, the Gelfond–Schneider theorem for an arbitrary nonzero logarithm: if λ∈algebraicLogs, λ≠0 and β is algebraic with β∉ℚ, then exp(βλ) is transcendental. The branch is arbitrary: exp λ=1 is allowed when λ=2πik with k≠0, and λ=2πi, β=−i/2 gives the transcendence of e^π. Tau Ceti's `TauCeti.transcendental_rpow` is the case of a positive real base and a real exponent. (E19, ch. 4, §4.3, Thm. 4.16, p. 73; W00, §1.1, Thm. 1.4 and its exponential reformulation, p. 3.)

*Needs:* §3.1.

For the principal branch: if α≠0,1 and β are algebraic and β∉ℚ, then α^β=`Complex.cpow` α β is transcendental. Apply the preceding theorem to λ=`Complex.log` α, which is nonzero because α≠1 and lies in algebraicLogs because exp(log α)=α. (E19, ch. 4, §4.3, Thm. 4.16, p. 73, with the principal logarithm.)

If α is algebraic and α ∉ ℚ·i then e^(πα) is transcendental. In particular e^π is transcendental. Apply the Gelfond–Schneider theorem to λ=πi∈algebraicLogs and β=−iα. (E19, ch. 4, §4.3, Corollary 4.17, p. 73.)

*Needs:* §3.1.

If λ_1, λ_2∈𝓛 are linearly independent over ℚ, they are linearly independent over ℚ̄: for β_1, β_2 algebraic, not both 0, β_1λ_1 + β_2λ_2≠0. (E19, ch. 4, §4.3, Corollary 4.18, p. 73; W00, §1.1, Thm. 1.4, p. 3, PDF 23.)

*Needs:* §3.1.

Use `exists_deriv_eq_zero`, `sub_smul_dslope`, `analyticOrderAt_mul`, `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`, `iteratedDeriv_cexp_const_mul`, `linearIndependent_monoidHom`, `analyticOrderAt_eq_top`, `analyticOrderAt_eq_nat_iff_iteratedDeriv_eq_zero`, `iteratedDeriv_mul`; `Polynomial`: `card_roots'`, `natDegree_derivative_lt`; `Real`: `exp_ne_zero`, `rpow_def_of_pos`; `Complex`: `differentiableOn_dslope`, `norm_le_of_forall_mem_frontier_norm_le`, `exp_nat_mul`, `exp_add`, `norm_exp`, `cpow_def_of_ne_zero`, `exp_log`, `exp_pi_mul_I`; `NumberField.house.exists_ne_zero_int_vec_house_le`; `Algebra.IsAlgebraic.exists_integral_multiples`; `NumberField`: `house_mul_le`, `house_add_le`, `house_pow_le`, `norm_embedding_le_house`, NumberField.house_eq_sup'; `IsIntegral`: `mul`, `add`; `AnalyticOnNhd.eqOn_zero_of_preconnected_of_frequently_eq_zero`; `Differentiable.analyticAt`.

### 3.4 Several-variable differential calculus

For z∈ℂⁿ use |z|=maxᵢ|zᵢ| and ‖z‖₁=Σᵢ|zᵢ|; for a multi-index use |σ|=maxᵢσᵢ, ‖σ‖₁=Σᵢσᵢ and σ!=∏ᵢσᵢ!. For entire f, |f|_R is the supremum on the closed polydisc of sup radius R. Each derivative bound below uses this sup radius, while total derivative orders use ‖σ‖₁.

Define Baker.mDeriv σ f by iterating ∂ᵢf(z)=fderiv ℂ f z(eᵢ), σᵢ times in increasing coordinate order. For entire f these derivatives commute. It is ordinary, not factorial-divided, differentiation. (W00, PDF 12-13.)

Its API includes: D^0 f=f; For entire f: D^(σ + e_i) f=∂_i (D^σ f); D^σ (f + g)=D^σ f + D^σ g for entire f, g; D^σ f is entire when f is; D^σ (z ↦ e^(w·z))=w^σ e^(w·z); The Leibniz expansion of D^σ(z^τ e^(w·z)).

**Checks.**

- mDeriv 0 f=f.
- For f(z)=z_0 z_1 on ℂ^2: mDeriv (Pi.single 0 1) f=fun z ↦ z 1.
- For n=1 and entire g : ℂ→ℂ: mDeriv (fun _ ↦ k) (fun z ↦ g (z 0))=fun z ↦ iteratedDeriv k g (z 0).
- For f(z)=z_0^2 on ℂ^2, mDeriv ![1, 1] f=0 while iteratedFDeriv ℂ 2 f z ![e_0, e_0]=2: D^σ is a mixed partial of multi-order σ, not the total derivative of order ‖σ‖ along one direction.

For f : ℂⁿ→ℂ entire, k∈{1,…,n} and ζ∈ℂ, construct the coordinate quotient across zₖ=ζ: an entire g with f=f₀+(zₖ−ζ)g, where f₀ is f with zₖ replaced by ζ. On zₖ≠ζ it is the difference quotient, and on zₖ=ζ its value is ∂ₖf. (W00, §4.3, proof of Lemma 4.8, Step 2, pp. 124–125.)

**Integral representation and coordinate degree control.** For f : ℂⁿ→ℂ entire, k∈{1,…,n} and ζ∈ℂ, put f₀(z)=f(z with zₖ replaced by ζ) and write the quotient g as ∫₀¹(∂ₖf)(z with zₖ replaced by ζ+t(zₖ−ζ))dt; then f=f₀+(zₖ−ζ)g. For 0≤|ζ|≤r<R prove |f₀|_R≤|f|_R and |g|_R≤2|f|_R/(R−r). If f has degree≤e in zⱼ, so do f₀ and g, and g has degree≤e−1 for j=k. Differentiation under the integral sign makes g entire. (W00 §4.3, Lemma 4.8, p.125, PDF145.)

Let P∈ℂ[X] be monic of degree p with all roots in the disc |ζ|≤r, let 0 < 5r≤R, k∈{1, …, n}, and f entire on ℂ^n. There are unique entire f_0, f_k with f=f_0 + f_k·P(z_k) and f_0 a polynomial in z_k of degree < p. Moreover |f_0|_R≤3^p|f|_R and |f_k|_R≤(3/R)^p|f|_R; if f is a polynomial of degree≤e in z_j (j≠k) so are f_0 and f_k. Finally, if (∂_k)^κ f vanishes on {z_k=ζ} for every root ζ of P and every κ < m_P(ζ) (the multiplicity), then f_0=0, i.e. f=f_k·P(z_k). (W00, §4.3, Lem. 4.8, pp. 123-126, PDF 143-146.)

Let P_1, …, P_n∈ℂ[X] be monic of degrees p_i with all roots in |ζ|≤r, 0 < 5r≤R, p := max p_i, E_i := P_i^(−1)(0). For every entire f on ℂ^n there are entire f_0, f_1, …, f_n with f=f_0 + Σ_i f_i·P_i(z_i), f_0 a polynomial of degree < p_j in each z_j, f_i a polynomial of degree < p_j in z_j for j > i, and |f_i|_R≤9^(np)R^(−p_i)|f|_R for i=0, 1, …, n (p_0 := 0). If D^κ f(ζ)=0 for all ζ∈E_1 × ⋯ × E_n and all κ∈ℕ^n with κ_i < m_(P_i)(ζ_i) for every i, then f_0=0. (W00, §4.3, Lem. 4.8, pp. 123, PDF 143.)

Prove Schwarz's lemma for Cartesian products. Let n≥1, let E₁,…,Eₙ⊂ℂ each have S₁ elements, E=E₁×⋯×Eₙ, let r>0 bound |ζ| on every Eᵢ and let R≥18ⁿr. If f is entire on ℂⁿ and D^σf(ξ)=0 for every ξ∈E and every σ∈ℕⁿ with |σ|<S₀, then |f|_r≤|f|_R·(R/(18ⁿr))^(−S₀S₁). Apply the decomposition of W00 Lemma 4.8, stated above, to Pᵢ(X)=∏_(ζ∈Eᵢ)(X−ζ)^S₀, then |Pᵢ|_r≤(2r)^(S₀S₁) and n·2^p·9^(np)≤18^(np) for p=S₀S₁≥1. (W00, §4.3, Prop. 4.7, p. 122, and its proof, pp. 129–130.)

**Degenerate Cartesian cases.** For S₀S₁=0 the statement is the maximum modulus bound |f|_r≤|f|_R, and the numerical comparison n·2^p·9^(np)≤18^(np) fails for p=0 and n≥2, so this case is proved separately. For n=0 the ambient space is a point and the statement is immediate.

Let x_1, …, x_(d_1) and y_1, …, y_(ℓ_1) be in ℂ^n; for t∈ℤ^(d_1) write tx := Σ t_ix_i and for s∈ℤ^(ℓ_1) write sy := Σ s_jy_j. For τ, σ∈ℕ^n define P^(σs)_(τt)(X, Y) := Σ_κ ∏_(ν=1)^n [σ_ν!τ_ν!/(κ_ν!(σ_ν − κ_ν)!(τ_ν − κ_ν)!)]·(Σ_i t_iX_(νi))^(σ_ν−κ_ν)(Σ_j s_jY_(νj))^(τ_ν−κ_ν)∈ℤ[X, Y], κ over 0≤κ_ν≤min(σ_ν, τ_ν). Then D^σ(z^τ e^((tx)·z))(sy)=P^(σs)_(τt)(x, y)·∏_(i,j) e^((x_i·y_j) t_is_j). The total degree of P^(σs)_(τt) in the X-variables is≤‖σ‖, in the Y-variables≤‖τ‖, and for T≥max(‖t‖, 1), S≥max(‖s‖, 1) its length (sum of absolute values of coefficients) is≤T^(‖σ‖)S^(‖τ‖) min{(1 + |τ|/(TS))^(‖σ‖), (1 + |σ|/(TS))^(‖τ‖)}. (W00, §4.4, Lem. 4.9, pp. 130-131, PDF 150-151.)

Prove the Thue–Siegel lemma for real linear forms. Let vᵢⱼ∈ℝ (1≤i≤ν, 1≤j≤μ), let U be a positive integer with U≥maxⱼΣᵢ|vᵢⱼ|, and let X and ℓ be positive integers with ℓ^μ<(X+1)^ν. Then some ξ∈ℤ^ν has 0<maxᵢ|ξᵢ|≤X and maxⱼ|Σᵢvᵢⱼξᵢ|≤UX/ℓ. The strict counting inequality is the pigeonhole step. (W00, §4.5, Lemma 4.11, pp. 132–133.)

Prove the Thue–Siegel lemma for complex linear forms. Let X be a positive integer, U,V>0 and uᵢⱼ∈ℂ (1≤i≤ν, 1≤j≤μ) with Σᵢ|uᵢⱼ|≤e^U for every j and (√2·X·e^(U+V)+1)^(2μ)≤(X+1)^ν. Then some ξ∈ℤ^ν has 0<maxᵢ|ξᵢ|≤X and maxⱼ|Σᵢuᵢⱼξᵢ|≤e^(−V). The uᵢⱼ need not be algebraic; split real and imaginary parts and apply the real lemma. (W00, §4.5, Lemma 4.12, p. 133.)

Let f be entire on ℂ^n and r > 0. For every σ∈ℕ^n: |D^σ f(0)|≤σ!·r^(−‖σ‖)·|f|_r; and for ζ∈ℂ^n with r≥1 + |ζ|: |D^σ f(ζ)|≤σ!·(r − |ζ|)^(−‖σ‖)|f|_r≤σ!·|f|_r. (W00, PDF 14.)

Prove the truncated Taylor interpolation bound. For 0<r<R, a positive integer T and F entire on ℂⁿ, |F|_r≤(1+√T)(r/R)^T|F|_R+Σ_(‖τ‖₁<T)|D^τF(0)|r^‖τ‖₁/τ!. Restrict to the complex line through a point of |z|=r where |F| is maximal, apply the one-variable Schwarz lemma of §3.3 to the Taylor remainder of order T, and bound the truncated series by Cauchy–Schwarz and Parseval. (W00, §4.5, Lemma 4.13, p. 134.)

*Needs:* §3.3.

Prove the construction of a small auxiliary function. Let L,n be positive integers, N,U,V,R,r positive reals and φ₁,…,φ_L entire on ℂⁿ; put W=N+U+V and assume W≥12n², e≤R/r≤e^(W/6), Σ_λ|φ_λ|_R≤e^U and (2W)^(n+1)≤LN(log(R/r))^n. Then some p∈ℤ^L has 0<max_λ|p_λ|≤e^N and |Σ_λp_λφ_λ|_r≤e^(−V). Use the truncated Taylor bound and the complex Thue–Siegel lemma on the Taylor coefficients at the origin. (W00, §4.5, Prop. 4.10, pp. 131–132, and its proof, pp. 135–136.)

Prove the independence of exponential polynomials: for pairwise distinct w₁,…,w_r∈ℂⁿ and polynomials p₁,…,p_r∈ℂ[z₁,…,zₙ], not all zero, the entire function Σₖpₖ(z)e^(wₖ·z) is not identically zero. Restrict to a line ζ↦ζu with the wₖ·u pairwise distinct and the nonzero pₖ(ζu) nonzero, then argue in one variable by induction on Σₖ(1+deg pₖ), dividing by one exponential and differentiating. The functions z^τexp((tx)·z) of §3.5 are independent because t↦tx is injective for ℚ-independent x₁,…,x_d₁; finite relations are the only ones considered. (Derived here; the case of constant coefficients is the one-variable statement of §3.3, KW26, §3, p. 8.)

Use `iteratedDeriv_mul`, `hasFDerivAt_integral_of_dominated_of_fderiv_le`; `Complex`: `norm_le_of_forall_mem_frontier_norm_le`, `norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`, `exp_ne_zero`; `intervalIntegral.integral_eq_sub_of_hasDerivAt`; `Polynomial`: `le_rootMultiplicity_iff`, `card_roots'`, `eq_zero_of_natDegree_lt_card_of_eval_eq_zero`; `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`; `MvPolynomial.funext`.

### 3.5 Schneider–Lang and Baker independence

Prove the Schneider–Lang criterion and Baker's theorem by Waldschmidt's direct route (W00, §§4.2–4.6). The construction fixes n≥1, 0≤d₀≤n<d=d₀+d₁, ℚ-independent x₁,…,x_d₁∈ℚ̄ⁿ, a complex basis y₁,…,yₙ and a number field K containing all x-coordinates, the y_hj for h≤d₀, and exp(xᵢ·yⱼ). With T₀,T₁≥2 let L=(T₀+1)^d₀(T₁+1)^d₁ and enumerate φ=z^τexp((tx)·z) with 0≤τ_h≤T₀, τ_h=0 for h>d₀ and 0≤tᵢ≤T₁. Write sy=Σsⱼyⱼ. All positive constants are chosen from these fixed data before the parameters; upper-bound constants may be enlarged to 1, but c₃,c₄,c₅ may be below 1. Use the norms of §3.4: the auxiliary function comes from §3.4's small-auxiliary-function construction, its nonvanishing from the independence of exponential polynomials, and the extrapolation from Schwarz's lemma for Cartesian products with n≥1 and positive grid-order product. The two budgets T₀ and T₁ stay independent.

There is c_1≥1 such that: if F=Σ_λ p_λφ_λ with p_λ∈ℤ, max|p_λ|≤e^N (N > 0), σ∈ℕ^n, s∈ℕ^n with |s| < S_1, and D^σF(sy)≠0, then log|D^σF(sy)|≥−c_1(N + ‖σ‖ log T_1 + T_0 log(S_1 + ‖σ‖) + T_1S_1). (W00, §4.6, p. 137, PDF 157.)

*Needs:* §3.4; §3.1.

Fix c₁≥1 satisfying the full Liouville bound (4.14) for these fixed data, uniformly over T₀,T₁≥2, S₁, N>0, coefficients bounded by exp N, grid points and nonzero jets. Choose constants before any T₀,T₁,S₀,S₁,E: c₂=Σ_j|y_j|+2, c₄=1/(2c₁), c₃=c₄^(1/n)6^(−1−1/n), c₆=c₂(d₀+d₁+Σ_iΣ_ν|x_iν|), c₅=c₃/c₆; c₃,c₄,c₅,c₆>0; c₇≥max{c₅^(−1),(2c₁/c₃)(n+1+log(n+1))} and c₈≥1+2nc₃. The following holds for all integers T_0,T_1,S_0,S_1≥2 and reals E≥e with L≥6^(2n+2)n^(2n)c_1, T_0 log(S_1E) + T_1S_1E≤c_5L^(1/n) log E (4.15), L^(1/n) log E > c_7(S_0 log(S_0T_1) + T_0 log(S_0S_1E) + T_1S_1E) (4.17) and S_0S_1≥c_8L^(1/n) (4.18): putting U := c_3L^(1/n) log E and N := c_4U, there are p_λ∈ℤ, not all 0, |p_λ|≤e^N, such that F := Σ p_λφ_λ is not identically zero, |F|_(c_2S_1)≤e^(−U), and D^σF(sy)=0 for all σ∈ℕ^n with |σ| < S_0 and all s∈ℕ^n with |s| < S_1. For every E′≥E the same coefficient budget satisfies N≤(S₀S₁/(2n))log E′. (W00, §4.6, pp. 138-139, PDF 158-159.)

*Needs:* §3.4.

Let F be as in Construction of the auxiliary function and its first vanishing (Waldschmidt §4.6, Steps 3-4) and let S_0' be the largest integer such that D^σF(sy)=0 for all σ∈ℕ^n with ‖σ‖ < S_0' and all s∈ℕ^n with |s| < S_1 (so S_0'≥S_0, and S_0' < ∞ since F ≢ 0). Choose σ^0, s^0 with ‖σ^0‖=S_0', |s^0| < S_1 and D^(σ^0)F(s^0y)≠0. There are positive c_9, c_10 depending only on x,y,d₀,d₁,n such that for every E'≥E: log|D^(σ^0)F(s^0y)|≤−(S_0'S_1/(2n)) log E' + c_9S_0' log S_0' + c_10(T_0 log(S_1E') + T_1S_1E'). (W00, §4.6, p. 140, PDF 160.)

*Needs:* §3.4.

Prove `Baker.schneiderLang`, the criterion of Schneider–Lang for ℂ^d₀×(ℂ^×)^d₁: let 0≤d₀≤n<d₀+d₁, let x₁,…,x_d₁∈ℚ̄ⁿ be ℚ-linearly independent and let y₁,…,yₙ be a basis of ℂⁿ, yⱼ=(y₁ⱼ,…,yₙⱼ). Then at least one of the (d₀+d₁)n numbers y_hj (h≤d₀) and exp(xᵢ·yⱼ) is transcendental. (W00, §4.1, Corollary 4.2, p. 117, proved directly in §4.6, pp. 136–141.)

Let x_1, …, x_d∈ℚ̄^n generate a subgroup of rank≥n + 1 and let {y_1, …, y_ℓ}⊆ℂ^n contain a basis of ℂ^n. Then at least one of the dℓ numbers x_i·y_j (1≤i≤d, 1≤j≤ℓ) does not belong to 𝓛. This is the case d₀=0 of the preceding criterion, after extracting n+1 rationally independent generators and n basis vectors. (W00, §4.1, Corollary 4.3, p. 118, PDF 138.)

*Needs:* §3.1.

Let x₁,…,x_d∈ℚ̄^d be ℚ-linearly independent and y₁,…,y_d a basis of ℂ^d whose first coordinates y₁ⱼ are algebraic. Then at least one of the d² numbers xᵢ·yⱼ does not belong to 𝓛. This is the case d₀=1, d₁=n=d of the criterion; for d=1 it is the Hermite–Lindemann theorem. (W00, §4.1, Corollary 4.4, p. 118.)

*Needs:* §3.1.

Let K be a number field of degree d, (β₁,…,β_d) a basis of K over ℚ and ℓ₁,…,ℓ_d∈𝓛. If β₁ℓ₁+⋯+β_dℓ_d∈ℚ̄ then ℓ₁=⋯=ℓ_d=0. Deduce it from the two preceding corollaries through the nondegenerate trace form of K. (W00, §4.2, Thm. 4.5, p. 119, proof in §4.2.4, pp. 120–121.)

*Needs:* §3.1.

Prove `Baker.linearIndependent_cons_one_of_linearIndependent_rat`, Baker's theorem in its general form: if λ₁,…,λₙ∈𝓛 are linearly independent over ℚ, then 1,λ₁,…,λₙ are linearly independent over ℚ̄, the coefficient field being `integralClosure ℚ ℂ`. Deduce it from the preceding theorem applied in the number field generated by the coefficients. (W00, §1.1, Thm. 1.6, p. 3, proof in §4.2.5, pp. 121–122.)

*Needs:* §3.1.

Prove transcendental_sum_mul_of_linearIndependent: for λ₁,…,λₙ∈𝓛 linearly independent over ℚ and algebraic β₁,…,βₙ not all zero, β₁λ₁+⋯+βₙλₙ is transcendental: if it were an algebraic β₀, then β₀·1−Σβᵢλᵢ=0 would contradict Baker's theorem. E19 states the case of nonzero βᵢ. (E19, ch. 4, §4.3, Thm. 4.19, pp. 73–74; W00, §1.1, p. 4.)

**Checks.**

- For the logarithms log 2, log 3, rational independence follows from unique prime factorization, and log 2+√2 log 3 is transcendental. Both the algebraic-coefficient and the independence hypotheses are used: log 2−(1/2)log 4=0 although the coefficients are algebraic.
- For n=1 and β₁=1 the statement is the transcendence of every nonzero λ∈𝓛, the Hermite–Lindemann theorem.
- For n=2 the independence of 1,λ₁,λ₂ over ℚ̄ contains the Gelfond–Schneider theorem: λ₂=βλ₁ with β algebraic irrational is excluded.

Let α_1, …, α_n be nonzero algebraic numbers that are multiplicatively independent, λ_i any logarithms of α_i (λ_i∈𝓛, e^(λ_i)=α_i), and β_1, …, β_n algebraic with (β_1, …, β_n) ∉ ℚ^n. Then α_1^(β_1)⋯α_n^(β_n) := e^(β_1λ_1+⋯+β_nλ_n) is transcendental. (E19, ch. 4, §4.3, Corollary 4.20, p. 74.)

*Needs:* §3.1.

Use `Algebra.IsAlgebraic.exists_integral_multiples`; `NumberField`: `house_mul_le`, `house_add_le`, `house_pow_le`; `Algebra`: `discr_not_zero_of_basis`, `discr_eq_det_embeddingsMatrixReindex_pow_two`.

### 3.6 Explicit archimedean logarithmic bounds

The quantitative construction is owned here. It uses the analytic estimates of
§3.4 (Cauchy, Schwarz and truncated Taylor bounds, the independence of
exponential polynomials and the Thue–Siegel lemmas) and Baker's theorem of §3.5
where independence is needed. The Waldschmidt, Matveev and two-logarithm
constructions below are separate routes: neither the qualitative theorem nor
Waldschmidt's constant supplies the sharper Matveev or two-logarithm constants.

**Derivative interpolation for the Waldschmidt measure.** The interpolation
carriers and their formal identities are Tau Ceti's, consumed here from
`TauCeti/NumberTheory/Transcendental/Waldschmidt/Interpolation/Data.lean`
and `TauCeti/NumberTheory/Transcendental/Waldschmidt/Interpolation/Matrix.lean`,
for the algebraic α_j=exp λ_j and algebraic β in the measure below.
One nonzero coefficient is normalized to −1 by `TauCeti.waldschmidtNormalize`
(`TauCeti.add_sum_mul_eq_neg_mul_waldschmidtLinearForm`: a form whose last
coefficient c_m is nonzero is −c_m times the normalized one), and
Λ=β₀+Σ_(j<m)β_jλ_j−λ_m is `TauCeti.waldschmidtLinearForm`. With
y_j=(0,e_j) for j<m and y_m=(β₀,β₁,…,β_(m−1)), the grid point s·y is
`TauCeti.waldschmidtPoint`, and F(z)exp(t(z₀+Σ_(j<m)λ_jz_j)) for a
polynomial F and t∈ℤ is `TauCeti.waldschmidtFunction`; F=z^τ gives f_(τ,t).
The σ-th derivative in z₀ at s·y is γ_(F,t)^(σ,s)exp(ts_mΛ) with
γ the coefficient-field factor `TauCeti.waldschmidtEntry`
(`TauCeti.iteratedDeriv_waldschmidtFunction`). For an operator P(∂/∂z₀) the
factor is `TauCeti.waldschmidtOperatorEntry`, bilinear in F and P, with its
Leibniz formula `TauCeti.waldschmidtOperatorEntry_eq_sum_hasseDeriv` and
entry identity `TauCeti.sum_mul_iteratedDeriv_waldschmidtFunction`. Replacing
the derivatives ∂^σ, σ<N, by the operators of a polynomial sequence, or the
monomials of degree ≤T by products of members of a polynomial sequence,
leaves the column and row spans unchanged
(`TauCeti.span_image_waldschmidtOperatorEntry_sequence`,
`TauCeti.span_image_waldschmidtOperatorEntry_prod_sequence`). The matrix is
`TauCeti.waldschmidtInterpolationMatrix`, and
`TauCeti.rank_waldschmidtInterpolationMatrix_le` bounds its rank, on columns
with s in a d-dimensional subspace containing (β₁,…,β_(m−1),−1), rows of
total degree ≤T₀ and |t|≤T₁, by L_d=binom(T₀+d,d)(2T₁+1); only this upper
bound is at the pins. For Baker's binomial polynomials
Δ(X;k)=(X+1)⋯(X+k)/k!,
`TauCeti/NumberTheory/Transcendental/Baker/Delta.lean` proves that
lcm(1,…,k)^m times the m-th divided derivative of Δ(X;k)^l is an integer at
integers
(`TauCeti.lcm_pow_mul_eval_hasseDeriv_multichoose_X_add_one_pow_mem_range_intCast`)
and has absolute value ≤2^(l(n+k+1)) at rational x with |x|≤n
(`TauCeti.abs_eval_hasseDeriv_multichoose_X_add_one_pow_le`).

Prove waldschmidtInterpolationData, the part the pins lack: for the entries
in the bases of W00 Definitions 9.9–9.10 (on the derivative side the
polynomials δ_b(z;σ) with b=S₀♯ and their derivatives; on the polynomial
side monomials in the general case and Baker's Δ in the homogeneous rational
case), that these families are polynomial sequences, so that the pinned span
identities apply, and the bounds of Lemma 9.11 on the total degree, the
length and the common denominator of the coefficient-field factor as a
polynomial in β. Keep all integer grid, derivative, degree and denominator
parameters separate.
(W00 §9.2.1, Definitions 9.9–9.10 and Lemma 9.11, pp. 272–273.)

**Checks.**

- At σ=0, τ=0, s=0 the entry is 1. At τ₀=σ=1 the Leibniz rule has both the derivative of z₀ and the derivative of the exponential.
- The normalization of a nonzero β_j changes its coefficient height and the field containing β; record both before using a height bound.
- Replacing ∂^σ by its Taylor coefficient introduces σ!, so the factorial D^σf(z)=σ!·(Taylor coefficient of order σ) must be used in every matrix entry.

**Rank and multiplicity for the interpolation matrix.** Prove
waldschmidtInterpolationRank under the following hypotheses: the α_j
generate multiplicative rank ≥m−1; S₀+1≥2T₀; the finite set S⊂ℤ^m has
‖s‖∞<T₀/4; (S₀+1)#S>2(m+1)T₀^mT₁; and either β₀≠0 or
(S−S)[2]∩ℂ(β₁,…,β_(m−1),−1)={0}.
Here A[r] denotes the r-fold sum of a finite set A. Choose a subspace V
containing that coefficient vector of smallest dimension
d with #π_V(S)≤(m+1)T₀^(m−d)/(d+1). On columns with
σ≤(m+1)S₀ and s∈((S−S)∩V)[m+1], the algebraic matrix has rank L_d.
Build the torus/additive-group multiplicity argument and the induction on
proper V′ that proves this assertion, including the subgroup obstruction and
the reduction of a short rational coefficient relation by Liouville.
(W00 §9.2.3, Proposition 9.16, Lemma 9.17; §9.3.2, Steps 1–2.)

**Checks.**

- The minimal V exists because V=ℂ^m qualifies; its dimension is positive because the last coefficient is −1.
- A grid lying on a proper coefficient subspace requires passage to V; counting only the original Cartesian grid would not prove full rank.
- Rational independence of λ implies only rank ≥m−1 for their exponentials: the branch λ=2πi has exponential 1. A rank-m assumption would exclude valid measure data.

**Arithmetic and analytic determinant bounds.** Prove
waldschmidtDeterminantBounds for the nonzero L_d-square minor Δ supplied
by the rank target, with the data and denominator bounds above. Set
V_d=(T₀+d)(2T₁+1)log E/(2d), and define
U₁=(2D−1)T₀log B₁+(m+1)(D−1)S₀log B₂+(D−1)S₀♯
+(D−1)log L_d+2(m+1)D(T₁+1)ΣS_jlog A_j,
U₂=T₀log(B₁^(D+1)E)+(m+1)S₀log(B₂E)+S₀♯+log(2L_d)+(m+1)U.
For the general and homogeneous rational bases of W00 §9.3.2, prove
log|Δ|≥−L_dU₁. Under |Λ|≤exp(−V_d), prove
log|Δ|<−L_dV_d/2+L_dU₂. Construct the integral Laurent-polynomial
representation of Δ after clearing denominators for the first bound.
For the second, prove the determinant order estimate with derivative loss,
apply the supplied Schwarz/Cauchy bounds, and bound the perturbation
exp(ts_mΛ)−1. The one-variable coefficient bounds supplied by §3.4 do
not themselves prove this determinant order estimate.
(W00 §§9.2.2,9.3.2, Proposition 9.13, Lemmas 9.14–9.15, Steps 3–4.)

**Checks.**

- A zero minor has no finite logarithmic lower bound; rank and nonvanishing are used before taking logarithms.
- Derivative rows decrease the determinant's order by at most L_d times the maximal derivative order; omitting this loss changes the upper estimate.
- Multiplying the minor by its denominator changes both its conjugate bounds and its distinguished absolute value; the same factor occurs on both sides of Liouville's inequality.

**Waldschmidt parameter choice and assembly.** Prove
waldschmidtParameterChoice: from exactly the hypotheses of
`waldschmidt_measure` below, construct positive integers T₀,T₁,S₀♯,S₀,S_j,
finite S⊂ℤ^m and positive U,B₁,B₂ satisfying the rank hypotheses,
using working height bounds Â_j and an interpolation radius Ê≥e. Carry
log Â_j≥h(α_j), Dlog Â_j≥1 and Σ|λ_j|/log Â_j≤D/Ê as hypotheses
of the determinant estimate; construct their comparison with the endpoint's
A_j,E as part of the parameter choice. Require |s·λ|≤U/(Ê(T₁+1)) and
the admissibility budget
V/2≥4DT₀log B₁+2(m+1)DS₀log B₂+DS₀♯+Dlog(2L)
+(m+1)U+2(m+1)D(T₁+1)ΣS_jlog Â_j,
where V=(T₀+1)(2T₁+1)log Ê/(2m) and L=binom(T₀+m,m)(2T₁+1).
Carry B₂≥e²(1+T₁/S₀♯),
the bound log B₁≥h(1:β₀:⋯:β_(m−1)) and
B₁≥2(m+1)T₀³S₀♯ΣS_j in the general case, or
B₁≥e+2e(m+1)T₀max_(j<m)(|b_m|S_j+|b_j|S_m), B₁≥3S₀♯
in the homogeneous rational case, and B₁^D,B₂^D≥Ê.
Prove the rounded choices satisfy
these inequalities and that the resulting mV is bounded by the exponent
in the displayed measure with C(m)=2^(m+25)m^(3m+9).
Combine the two bounds on Δ; undo coefficient normalization, treating
the case of only a constant coefficient by Liouville.
(W00 Theorem 9.19, Corollary 9.20, §§9.3.3–9.3.4, Proposition 9.18.)

**Checks.**

- m=1 and a coefficient tuple supported only on β₀ are included; there is no last nonzero logarithmic coefficient to normalize in that case.
- Choosing an integer by rounding must preserve strict grid-cardinality inequalities; equality of equations and unknowns supplies no determinant rank.
- Fixing λ and bounding each coefficient degree by d bounds the compositum degree by [ℚ(exp λ):ℚ]d^(m+1), so the derived power-law exponent is uniform over those coefficients.

Let m≥1 and C(m) := 2^(m+25)m^(3m+9). Let λ_1, …, λ_m∈𝓛 be linearly independent over ℚ, α_j := e^(λ_j), and β_0, …, β_m algebraic numbers, not all zero; D := [ℚ(α_1, …, α_m, β_0, …, β_m) : ℚ]. Let B, E, E*≥e and A_1, …, A_m > 0 be reals with log A_j≥max{h(α_j), E|λ_j|/D, (log E)/D}, log E*≥max{(1/D) log E, log(D/log E)}, B≥E*, and either (i) B≥max_i (D log A_i)/(log E) and log B≥max_(0≤i≤m) h(β_i), or (ii) β_0=0, β_i=b_i∈ℤ, b_m≠0 and B≥max_(1≤j<m)(|b_m|/log A_j + |b_j|/log A_m)(log E)/D. Then Λ := β_0 + β_1λ_1 + ⋯ + β_mλ_m≠0 and |Λ| > exp{−C(m)D^(m+2)(log B)(log A_1)⋯(log A_m)(log E*)(log E)^(−m−1)}. (W00, ch. 9, Thm. 9.1, pp. 251-252, PDF 271-272; W00, §9.3, Prop. 9.18, p. 286, PDF 306.)

*Needs:* waldschmidtInterpolationData, waldschmidtInterpolationRank, waldschmidtDeterminantBounds, waldschmidtParameterChoice and §3.1.

Prove `baker_lower_bound`, Baker's lower bound: for m,D≥1 and fixed arbitrary λᵢ∈algebraicLogs, there is an effectively computable C>0 such that every algebraic γ,βᵢ of degree ≤D with Λ=γ+Σβᵢλᵢ≠0 satisfies |Λ|≥(eB)⁻C, where B=max(H_abs γ,H_abs βᵢ). Using naive height only changes C by a D-dependent factor. (E19, ch. 5, §5.1, Thm. 5.2, p. 86.)

*Needs:* §3.1; §0.2; §0.1.

Prove baker_lower_bound_prod_sub_one: for fixed nonzero algebraic α₁,…,α_m, there is effective C′>0 such that ∏αᵢ^bᵢ≠1 implies |∏αᵢ^bᵢ−1|≥(eB)⁻C′ for integer b and B=max|bᵢ|. No logarithm branch is part of this multiplicative statement. (E19, ch. 5, §5.1, Corollary 5.3, pp. 86-87.)

*Needs:* §3.1; §0.2.

**Matveev auxiliary construction.** Build matveevAuxiliaryData for a
nonzero integer linear form in nonzero chosen logarithms, first with the
logarithms rationally independent and the last integer coefficient nonzero.
Use the generalized binomial polynomials Δ(z,l,H) of Matveev §8 and the
finite multipower sets L_s of §§9–11 to form
F_s(Y)=Σ_(l∈L_s)Σ_(l₀=0)^(L₀)p(l₀,l)Δ(2^(S−s)Y₀,l₀,H)Y^l,
L_(s+1)⊂(1/2)L_s. Construct these sets by lattice-point counts in the
truncated convex regions, with a volume lower bound and the common
denominator that makes all multipowers integral after transport.
Prove the integer-valued polynomial, divided-derivative and conjugate-size
bounds, the discriminant estimate of §14, and the strict deficit of initial
linear conditions relative to coefficients. Apply §2.8's Siegel theory to
produce a nonzero p with the coefficient bound of Lemma 15.2.
(Matveev §§8–15, (9.1)–(9.9), Lemmas 14.1–14.2,15.1–15.2.)

**Checks.**

- A derivative condition of order zero is evaluation, and ordinary order k retains the factorial conversion to the integer-valued basis.
- The initial linear system must have fewer independent equations than coefficient variables; an equal-size nonsingular system is excluded.
- Refinement L_(s+1)⊂(1/2)L_s preserves coefficient indexing and nonzero support. The retained polynomial is not inferred nonzero merely from an analytic approximation.

**Arithmetic extrapolation and halving.** Prove
matveevArithmeticExtrapolation with the auxiliary data and the explicit
parameters of §12: if |Λ| satisfies the smallness assumption (12.2), zeros
of the differential operators in (9.9) propagate from (s,ν) to (s,ν+1)
and then from (s,n) to (s+1,0). Construct the residue interpolation formula
(16.1) with multiplicity T+1 at each arithmetic-progression node, and prove
the two bounds on Q(z)/Q(ζ) in Lemma 16.1. Bound the analytic perturbation
by |exp(−Λz l_n/b_n)−1| and all other embeddings by the auxiliary coefficient
estimates. After clearing denominators, the product of conjugate moduli is
<1, forcing the algebraic evaluation to vanish. Prove the Kummer separation
needed when halving the argument; vanishing at integer points alone does
not give vanishing at their halves.
(Matveev §§16–18, (17.1)–(17.7), (18.1)–(18.5); §§6–7 for Kummer inputs.)

**Checks.**

- Λ=0 makes the perturbation zero, but cannot discharge the eventual nonzero-form conclusion; nonvanishing is carried into the assembly.
- For a real field there is one distinguished embedding; for a complex field its conjugate supplies a second small factor. These are the source's κ=1 and κ=2 cases.
- A square-root conjugate can change sign while its square is fixed. The Kummer comparison is used before separating coefficients after argument halving.

**Matveev zero estimate and parameter optimization.** Prove
matveevMultiplicityEstimate for nonzero exponential quasipolynomials on
Ga×Gm^n with the degree, grid and derivative inequalities (19.1)–(19.2).
Construct the differential-ideal multiplicity argument giving a proper
algebraic subgroup, classify it by its additive factor and its character
lattice, and bound its multidegrees by character minors. The §0.0
Gram and real-minima bounds give the small independent character vectors
of Proposition 19.2; prove its convex-volume comparison here.
Prove matveevParameterChoice: the explicit choices of §§10–12 satisfy
the auxiliary and extrapolation inequalities and turn that subgroup
obstruction into Theorem 2.1 under rational independence. For dependent
logarithms, use the rational relation lattice and its integer minors as
in §21 to reduce the form without losing the stated product of A_j.
With A_j≥max(Dh(α_j),|λ_j|,0.16), this gives Theorem 2.2 and Corollary 2.3
with exactly the C₁(n,κ) below. Verify both numerical alternatives in C₁
and the passage from the weighted B to B* by placing a maximal A_j last.
(Matveev §§19–21, Propositions 19.1–19.2, Theorems 2.1–2.2,
Corollary 2.3; §22 for the convex-volume proof.)

**Checks.**

- The tuple (log 2,log 4) is dependent and belongs to the §21 reduction, not the independent auxiliary theorem.
- α=1 with chosen logarithm 2πi is allowed; its height is zero but |λ| and the 0.16 floor remain in A.
- If A_n=max A_j, B=max(1,max|b_j|A_j/A_n)≤B* for a nonzero integer coefficient vector. Omitting the maximum or the coefficient nonvanishing invalidates that comparison.

Prove `matveev`, Matveev's theorem: let n≥1 and K⊆ℂ be a number field of degree D; κ := 1 if K⊆ℝ and κ := 2 otherwise. Let α_1, …, α_n∈K^×, λ_1, …, λ_n nonzero logarithms of them (λ_j∈𝓛 \ {0}, e^(λ_j)=α_j, arbitrary branches), b_1, …, b_n∈ℤ and Λ := b_1λ_1 + ⋯ + b_nλ_n≠0. Let A_j≥max{D·h(α_j), |λ_j|, 0.16} and B* := max|b_j|. Reorder so A_n=max_j A_j; the source’s weighted parameter B=max{1,max_j |b_j|A_j/A_n} then satisfies B≤B*. Then log|Λ| > −C_1(n)·D²·A_1⋯A_n·log(eD)·log(eB*), where C_1(n)=C_1(n, κ)=min{(1/κ)(en/2)^κ·30^(n+3)·n^(3.5), 2^(6n+20)}. (Matveev, §1, pp. 1217–1218, §2, Corollary 2.3, p. 1219, §21, p. 1266. BMS06, §9.1, Theorem 9.4 supplies the multiplicative consequence below, with different constants.)

*Needs:* matveevAuxiliaryData, matveevArithmeticExtrapolation, matveevMultiplicityEstimate, matveevParameterChoice and §3.1.

**Additive-to-multiplicative logarithm conversion.** Prove
logarithm_product_branch_reduction: for n≥1, α_j∈ℂ×, b_j∈ℤ,
B=max|b_j|, and 0<|∏α_j^b_j−1|<1/3, some integer k has |k|≤nB and
0<|kπi+Σb_jlog α_j|≤2|∏α_j^b_j−1|, using principal logarithms.
The branch integer is even; bound it from the principal arguments and prove
the local log(1+z) inequality. Use matveev on this augmented form with −1
and its logarithm πi, and absorb that extra A=π and |k|≤nB into the complex
constant of matveev_prod_sub_one. In a real field with the product close
to 1, its sign is positive; use log|α_j| to eliminate the sign factors and
obtain the real constant. For |product−1|≥1/3 use the trivial bound.
Derive matveev_rat by the rational specialization and the sharper
2/3 factor; do not identify a sum of logarithms with product−1.
(BMS06 §9.1, proof of Theorem 9.4; Matveev, §2, Cor. 2.3, p. 1219.)

**Checks.**

- The principal logarithms of two negative real factors can sum to 2πi although their product is positive; the branch correction or absolute-value logarithms are necessary.
- A product equal to 1 is excluded even when a chosen sum of logarithms is a nonzero multiple of 2πi.
- At |product−1|=1/3 the trivial branch applies. The rational bound retains 2/3 rather than silently claiming a unit prefactor.

Prove matveev_rat: for nonzero rational a₁,…,a_m and integer b with ∏aᵢ^bᵢ≠1, put B=max|bᵢ| and C′=(e/2)m^(4.5)30^(m+3)∏max(1,log H(aᵢ)). Then |∏aᵢ^bᵢ−1|≥(2/3)(eB)⁻C′; the factor 2/3 is retained in passing from the logarithmic bound. The constant is that of `matveev` with κ=1 and D=1, where C₁(m,1)·∏Aᵢ≤C′ for Aᵢ=max(1,log H(aᵢ)), through the conversion above. (Matveev, §2, Cor. 2.3, p. 1219; E19, ch. 5, §5.1, Thm. 5.4, p. 87 records the same constant C′ in the form |∏aᵢ^bᵢ−1|>(eB)^(−C′), without the factor 2/3.)

*Needs:* §0.2.

Prove matveev_prod_sub_one: let L⊆ℂ be a number field of degree D, α_1, …, α_n∈L^×, b∈ℤ^n, B := max|b_j| and Λ := α_1^(b_1)⋯α_n^(b_n) − 1≠0. Let A_j≥max{D·h(α_j), |log α_j|, 0.16} with log the principal logarithm. Then log|Λ| > −3·30^(n+4)(n + 1)^(5.5)D²(1 + log D)(1 + log(nB))A_1⋯A_n. If moreover L⊆ℝ, then log|Λ| > −1.4·30^(n+3)n^(4.5)D²(1 + log D)(1 + log B)A_1⋯A_n. (BMS06, §9.1, Thm. 9.4, p. 16; E19, ch. 5, §5.4, p. 101.)

*Needs:* §0.2.

Let a_1, a_2 be positive rational numbers≠1, b_1, b_2 nonzero integers and Λ := b_1 log a_1 − b_2 log a_2≠0 (real logarithms). Put log A_i := max(log H(a_i), 1). Then log|Λ|≥−24.34·(max{log(|b_1|/log A_2 + |b_2|/log A_1) + 0.14, 21})²·log A_1·log A_2. (LMN95, Corollaire 2 at D=1, whose condition log A_i≥max{h(α_i), |log α_i|/D, 1/D} reads log A_i≥max(log H(a_i), 1) here, since |log a|≤log H(a) for positive rational a; BMS06, §13, Lemma 13.1, p. 39 restates that condition. E19, ch. 5, §5.5, Exercise 5.4, p. 104 writes log H(a_i) for log A_i, which is a stronger claim when a_i∈{2, 1/2}.)

**Two-logarithm determinant construction.** Build twoLogInterpolationEstimate
for the positive rational data of `laurent_mignotte_nesterenko`. In the
multiplicatively independent case, construct the Laurent interpolation
matrix with rows (k,l), 0≤k<K, 0≤l<L, and columns (r,s) on an integer
rectangle, entries binom(rb₂+sb₁,k)a₁^(lr)a₂^(ls). Prove the rectangle
zero estimate supplying rank KL, construct a nonzero minor, bound its
rational denominator and modulus from below by the product formula,
and bound it from above using the real exponential perturbation governed
by b₁log a₁−b₂log a₂. Construct and verify the integer rectangle/degree
choices in the two regimes log(|b₁|/log A₂+|b₂|/log A₁)+0.14≥21
and <21, obtaining the displayed constant 24.34. Handle opposite signs
and multiplicative dependence by elementary real-log and rational-height
bounds; the determinant rank theorem is not asserted for dependent bases.
This is a separate two-variable zero estimate and parameter calculation,
not a specialization of the weaker many-logarithm constant.
(LMN95, Theorems 1–2 and their interpolation-determinant proofs;
E19 §5.5, Exercise 5.4, p.104.)

**Checks.**

- a₁=2, a₂=4, (b₁,b₂)=(3,1) give Λ=log 2≠0 and require the dependent-base branch; (2,1) gives Λ=0 and is excluded.
- Positive rationals below 1 have negative logarithms but positive log H; replacing log H by log a can make the right side have the wrong sign.
- If the logarithmic coefficient parameter is below 21, the bound uses 21², including at the threshold itself; the small-parameter regime cannot be omitted.
- a₁=2, a₂=3, b₁=b₂=1: log A₁=1, not log 2≈0.693, and log A₂=log 3≈1.099; the bracket is 21 and the bound is −24.34·441·1.099≈−11792. With log 2 in place of log A₁ it would read ≈−8174, which Corollaire 2 does not give.

*Needs:* §§0.2,1.3,3.4 for heights, denominator and analytic estimates; the rectangle zero estimate and optimization are part of twoLogInterpolationEstimate.

The endpoint dependency trace is
waldschmidtInterpolationData → waldschmidtInterpolationRank →
waldschmidtDeterminantBounds → waldschmidtParameterChoice → waldschmidt_measure
→ baker_lower_bound → baker_lower_bound_prod_sub_one;
matveevAuxiliaryData → matveevArithmeticExtrapolation →
matveevMultiplicityEstimate → matveevParameterChoice → matveev
→ logarithm_product_branch_reduction → matveev_prod_sub_one and matveev_rat;
twoLogInterpolationEstimate → laurent_mignotte_nesterenko.
For baker_lower_bound, extract a rational basis of the fixed logarithms and
bound the degrees and heights of the transformed coefficients by the fixed
rational change-of-basis matrix. Choosing E constant makes the measure's
exponent a fixed multiple of log(eB). For its multiplicative corollary use
the principal-log correction above; its finitely many added logarithms are
fixed and the branch coefficient is bounded by mB.

Use `NumberField`: `absLogHeight₁`, `absMulHeight₁`; `Complex`: `norm_log_one_add_half_le_self`, `exp_eq_exp_iff_exists_int`, `exp_log`, `log`; `Rat.mulHeight₁_eq_max`.

### 3.7 p-adic logarithmic bounds

The p-adic exponential-disc, Liouville, zero/coefficient and Hermite
interpolation estimates are the Yu local estimates below. The following Yu
construction, including its dependence on p and the displayed constants,
is owned here. Work first with ord_𝔭 normalized by ord_𝔭(p)=e_𝔭; the
normalization adapter comes after the substantive bound.

**Yu local arithmetic and analytic estimates.** Build yuLocalEstimates
in a finite extension of ℚ_p with ramification e and residue degree f.
Construct the normal-series calculus used by Yu: expansion at integral
points, divided derivatives, translation, products and finite-difference
interpolation, with explicit coefficient valuation and convergence-radius
bounds. Prove the normal-function interpolation bound of Yu 1990 Lemma 1.2,
with its positive rational radius parameter, positive grid/multiplicity
integers and auxiliary prime q≠p. Carry the separation and q-divisibility
hypotheses of that grid into its interpolation denominators. Prove the
polynomial evaluation valuation bound of Lemma 1.3 from polynomial length,
coordinate heights and denominators, and the binomial-polynomial bounds
of Lemmas 1.6–1.7. Prove yuOneFactorBound: for fixed algebraic α≠0
and α^b≠1, an explicit constant C depending on α and the place bounds
ord_𝔭(α^b−1)≤C(1+log max(1,|b|)). Separate nonunits, roots of unity
and principal units; on the last use a residue-field power followed by the
valuation of the logarithm and of b. This supplies n=1 rather than applying
the n≥2 theorem. (Yu 1990 §1, Lemmas 1.1–1.7; Yu 1994 §1,
Lemmas 1.1–1.2 and the retained preliminary statements.)

**Checks.**

- At p=2 the exponential disc is open at radius 1/2. A unit must be powered into that disc before the exponential/logarithm isometry is used.
- In a ramified field ord_𝔭(p)=e, while the ℚ_p-normalized additive valuation of p is 1. The local estimates distinguish them throughout.
- If ord_𝔭(α)≠0 and b≠0, ord_𝔭(α^b−1)≤0; a residue-class torsion factor is handled before the principal-unit logarithm.

**Yu auxiliary system and quantitative extrapolation.** Build
yuAuxiliaryConstruction for n≥2 and the Kummer-independent case:
q≠p, the auxiliary number field contains the required q-th roots of unity,
and the q-th root extension of the chosen generators has the degree
required by their independent classes in K×/(K×)^q. Construct the bounded
integer coefficient array p(λ,d₀,d) of Yu 1990 Lemma 2.1, using the index
ranges (2.53)–(2.54), the linear derivative/grid conditions (2.55) and
the strict equation deficit supplied by the parameter inequalities.
Prove yuQuantitativeExtrapolation: under a contrary large valuation
of Θ=∏α_j^b_j−1, propagate those equations through the q-fold support
refinements and divided-derivative grids for
0≤J≤⌊log L_n/log q⌋+1. At each step compare the local analytic upper
bound from yuLocalEstimates with the nonzero algebraic evaluation lower
bound; Kummer conjugates separate support classes, and the final shrinking
support contradicts the retained nonzero coefficient. Prove the conditional
Proposition 2.1 and Theorems 2.1–2.2 using the inequalities (2.27)–(2.29)
and their Yu 1994 replacements, including the separate dyadic constants.
(Yu 1990 §§2.1–2.6, Lemmas 2.1–2.4; Yu 1994 §2,
Proposition 2.1 and (2.26)°–(2.49)°.)

**Checks.**

- The initial coefficient array is nonzero and its denominator bound is used in every extrapolation step; the zero auxiliary function would satisfy every vanishing condition.
- Kummer dependence is not excluded by Θ≠0: (α₁,α₂)=(2,4) has dependent square classes and belongs to the descent target below.
- At the last support refinement, the q-exponent count and the derivative count are distinct parameters; a qualitative nonvanishing result supplies no bound for either.

**Kummer descent and Yu parameter assembly.** Prove yuKummerDescent:
remove the auxiliary Kummer independence and root-of-unity assumptions
by reducing dependent q-power classes, adjoining the necessary roots,
and descending ord_𝔭 and the height bounds to the generated field
K₀=ℚ(α₁,…,α_n). Build the root-extraction, Vahlen–Capelli and degree
comparisons of Yu 1990 §3 and their Yu 1994 modifications; the bounds
must account for changes of e and f under those extensions.
Prove yuParameterChoice: for exactly the data of `yu` below, including
principal complex log heights and arbitrary nonzero α_j, sort h_j,
construct the auxiliary parameters, verify the conditional inequalities,
and carry out each reduction case of Yu 1990 §4 with the replacements
in Yu 1994 §4. This proves the generated-field Theorem 1′ and its
§0.1 consequence ord_𝔭(Θ)<Φlog(dB), with exactly the Φ displayed below.
The residue-field cardinality contributes p^f−1, not p^e−1 or the
p² factor of the earlier theorem. If ∑b_j ord_𝔭(α_j)≠0, the valuation
of Θ is ≤0; handle the balanced case by the reduction and conditional
estimate, rather than imposing a new unit hypothesis on the endpoint.
(Yu 1990 §§3–4; Yu 1994 §§0.1–0.2,3–4, Theorem 1′.)

**Checks.**

- A generated rational field has d=f=1, so the factor is p−1; retaining the older p² would not give the specified theorem.
- An unramified quadratic local extension has e=1,f=2, whereas a totally ramified quadratic has e=2,f=1. Their residue factors are p²−1 and p−1 respectively.
- A tuple containing an element of nonzero valuation is allowed. If the total product valuation is nonzero, Θ has valuation ≤0; only the balanced product can require the deep estimate.

Let n≥2, α_1, …, α_n nonzero algebraic numbers, K := ℚ(α_1, …, α_n) of degree d, p a prime, 𝔭 a prime ideal of 𝓞_K above p with residue degree f_𝔭, and ord_𝔭 the exponent of 𝔭 in a nonzero fractional ideal. Let b∈ℤ^n \ {0} with α_1^(b_1)⋯α_n^(b_n)≠1, and reals h_1, …, h_n with h_j≥max(h(α_j), |log α_j|/(10d), log p) (log α_j with imaginary part in (−π, π], i.e. Complex.log). Then ord_𝔭(α_1^(b_1)⋯α_n^(b_n) − 1) < Φ·log(dB), where B := max(|b_1|, …, |b_n|, 3), h' := max(h_1, …, h_n, 1) and Φ := 22000·(9.5(n + 1)d/√(log p))^(2(n+1))·(p^(f_𝔭) − 1)·h_1⋯h_n·log(10ndh'). No p-adic logarithm occurs in the statement. (Yu 1994, §0.1, pp. 241-242; Yu 1990, Lem. 1.4, p.23, pp.24–25.)

*Needs:* yuLocalEstimates → yuAuxiliaryConstruction → yuQuantitativeExtrapolation → yuKummerDescent → yuParameterChoice.

**Valuation and multiplicative power-law adapter.** Prove
yuValuationAdapter: for Θ≠0,
|Θ|_𝔭=(p^f)^(−ord_𝔭 Θ) and its ℚ_p-normalized modulus is
p^(−ord_𝔭 Θ/e). Thus the constructed ord_𝔭 upper bound gives
|Θ|_𝔭>(p^f)^(−Φlog(dB)), exactly the adicAbv statement of `yu`.
For fixed algebraic inputs and place, absorb d and Φ into an effective
power-law constant for B≥1; for rationals with n≥2 this gives
yu_rat with C=2Φlog p since log max(B,3)≤2log(eB).
Use yuOneFactorBound when n=1 and a vacuous nonvanishing case when n=0.
Prove yu_fixedField_powerLaw for any fixed nonzero tuple in any containing
number field K and any finite place: compute the estimate in K₀=ℚ(α),
restrict the prime of K to K₀, then transport ord_𝔭 by the relative
ramification index and the ideal-normalized absolute value by the local
extension degree. Absorb these fixed factors into C. No hypothesis that
the tuple generates K is needed in this consumer theorem.
For the degree-normalized normAbs, taking the [K:ℚ]-th root divides
the power-law exponent by [K:ℚ].
(Yu 1994 §0.1; E19 §5.4, Theorem 5.16; Mathlib
IsDedekindDomain.HeightOneSpectrum.adicAbv and padicNorm.eq_zpow_of_nonzero.)

**Checks.**

- At Θ=p, adicAbv is p^(−ef), while the ℚ_p-normalized modulus is p^(−1). Omitting either e or f gives the wrong adapter.
- Over ℚ, e=f=d=1 and B=1 is covered by max(B,3); the power-law statement uses eB, not log B alone.
- Θ=0 has infinite additive valuation and is excluded; an adicAbv default at zero supplies no logarithmic lower bound.
- Extending rational inputs to ℚ(i) at a place over 2 doubles the additive valuation; the fixed-field constant absorbs that factor rather than reusing a generated-field binder unchanged.

For prime p, integer a≠0 with p|a when p is odd and 4|a when p=2, and b≥1, |(1+a)^b−1|p=|ab|p≥1/|ab|, equivalently v_p((1+a)^b−1)=v_p(a)+v_p(b). (E19, ch. 5, §5.5, Exercise 5.9(i), p. 106.)

For prime p and a∈ℚ× with |a|p=1, some c∈(0,1] gives |a^b−1|p≥c|b|p≥c/|b| for every integer b with a^b≠1. (E19, ch. 5, §5.4, Thm. 5.16, p. 101.)

Prove yu_rat: let p be a prime, a_1, …, a_m nonzero rational numbers with |a_i|_p=1, and b∈ℤ^m with a_1^(b_1)⋯a_m^(b_m)≠1; B := max|b_i|. Then |a_1^(b_1)⋯a_m^(b_m) − 1|_p≥(eB)^(−C), where C depends only on p, m and a_1, …, a_m; explicitly, for m≥2 one may take C=2Φ log p with Φ=22000·(9.5(m + 1)/√(log p))^(2(m+1))(p − 1)h_1⋯h_m log(10mh'), h_j := max(log H(a_j), |log a_j|/10, log p), h' := max(h_j, 1). The statement is multiplicative: no p-adic logarithm is chosen. (E19, ch. 5, §5.4, Thm. 5.16, p. 101.)

*Needs:* §0.2.

Use `NumberField.absLogHeight₁`; `Complex.log`; `IsDedekindDomain.HeightOneSpectrum.adicAbv`; `Int`: `emultiplicity_pow_sub_pow`, `two_pow_sub_pow'`; `padicNorm`; `Rat.mulHeight₁_eq_max`.

### 3.8 The Schanuel proposition and conditional consequences

Define `SchanuelConjecture` as the proposition that every ℚ-independent tuple x∈ℂⁿ has trdeg_ℚ ℚ(x,exp x)≥n. Conditional results take this proposition as an explicit hypothesis. (E19, ch. 4, §4.3, p. 75.)

Its API includes: SchanuelConjecture→LinearIndependent ℚ x→n≤trdeg ℚ ℚ(x, e^x); The unconditional case n=1; The unconditional case of algebraic x.

**Checks.**

- The n=0 instance of the inequality holds trivially (0≤trdeg).
- Unconditionally, for x=1: 1≤Algebra.trdeg ℚ ℚ(1, e) (e is transcendental).
- Unconditionally, for x=(1, √2): 2≤trdeg ℚ ℚ(1, √2, e, e^(√2)) (agreement with algebraicIndependent_exp).
- The variant with 'pairwise distinct' instead of 'linearly independent over ℚ' is false: x=(0) gives trdeg ℚ(0, 1)=0 < 1 (Evertse Exercise 4.4).
- For the ℚ-dependent x=(1, 2), trdeg ℚ(1, 2, e, e²)=1 < 2: dropping linear independence makes the inequality false.
- For x=(iπ) the inequality reads trdeg ℚ(iπ, −1)≥1, which holds unconditionally by the transcendence of π (§3.2).

Prove `SchanuelConjecture.algebraicIndependent_exp_one_pi`: assuming SchanuelConjecture, exp(1) and π are algebraically independent over ℚ. Apply the conjecture to x=(1, πi), which is ℚ-independent, and use exp(πi)=−1. (E19, ch. 4, §4.3, p. 75.)

Prove `SchanuelConjecture.algebraicIndependent_of_mem_algebraicLogs`: assuming SchanuelConjecture, every ℚ-independent tuple in algebraicLogs is algebraically independent over ℚ, since ℚ(λ, exp λ) is algebraic over ℚ(λ). (E19, ch. 4, §4.3, pp. 75-76.)

*Needs:* §3.1.

Use `Algebra.trdeg`; `IntermediateField.adjoin`; `Algebra.IsAlgebraic`: `isTranscendenceBasis_of_le_trdeg_of_finite`, `trdeg_le_cardinalMk`.

### Examples

The Hermite transform of 1 is e^z−1 and that of X at z=1 is e−2. The logarithm 2πi belongs to algebraicLogs although it is outside the range of the principal logarithm. For n=0 the mixed derivative is the identity; for f=z₀z₁ the orders (1,0) and (1,1) give z₁ and 1.

### Dependencies

Layer 0’s algebraic size and Siegel estimates and Layer 1’s polynomial coefficient calculus; Mathlib complex exponential, integrals, derivatives and algebraic independence; ContourIntegration for analytic supplier results.

## Layer 4: effective Diophantine equations

The lower-bound inputs in this layer are discharged by the following constructed
theorems. An application carrying a bound as a hypothesis also specializes the
named theorem to its finitely many fixed tuples and takes the maximum of their
constants. Empty tuples and rank-zero groups are handled separately.

| Application | Constructed lower-bound input and normalization |
| --- | --- |
| §4.2 exponential gaps and rational S-integer gaps | matveev_rat; absorb its 2/3 prefactor into one additional unit of exponent. The form is product−1. |
| §4.3 unit-equation exponent bound and Thue equations | baker_lower_bound_prod_sub_one, or matveev_prod_sub_one, for each embedding and the finite torsion/coefficient tuples. Additive matveev is used only through the branch adapter. |
| §4.4 superelliptic and Schinzel–Tijdeman reductions | The archimedean bounds of §3.6, with twoLogInterpolationEstimate supplying laurent_mignotte_nesterenko when the sharper two-logarithm input is used; the S-unit reductions use the next row. |
| §4.5 rational S-unit equation | yu_rat, with the sign −1 and primes different from p, all p-adic units; this is the ℚ_p-normalized modulus with e=f=1. |
| §4.5 finitely generated groups and Thue–Mahler | baker_lower_bound_prod_sub_one at infinity and yu_fixedField_powerLaw at finite places for the fixed coefficient/generator tuples. Its adicAbv is ideal-normalized; any use of the ℚ_p-normalized modulus divides ord by ramification. |

### 4.1 S-units and balanced divisors

For a finite set S of rational primes, use U_S=Set.unit S′ ℚ, where S′ is its corresponding set of height-one primes of 𝓞 ℚ. Tau Ceti's `TauCeti.mem_sUnits_rat_iff_num_den` gives: x∈U_S iff |num x| and den x have all their prime factors in S; `TauCeti.mem_sUnits_rat_iff_eq_sign_mul_prod`: x=ε∏p∈S p^z_p for a sign ε and integer exponents; the isomorphism sUnits_rat_mulEquiv : U_S≃*ℤˣ×Multiplicative(ℤ^S) recording the sign and the exponents v_p(x) is Tau Ceti's data `TauCeti.sUnitsRatMulEquiv`, whence finite generation and rank |S|. Tau Ceti's `TauCeti.mulHeight₁_sUnits_rat` gives H(x)=max(∏p∈S p^max(v_p(x),0),∏p∈S p^max(−v_p(x),0)). All three are in `TauCeti/NumberTheory/NumberField/SUnits/Rat/Structure.lean`. The sign-product and height formulas require S to contain primes only; the numerator–denominator criterion holds for every finite S⊆ℕ. (E19, ch. 5, Thm. 5.17, pp. 101–102.)

**Checks.**

- 12/5∈U_(2,3,5), with prime-exponent tuple (2,1,−1), and height 12.
- 7∉U_(2,3); testing v(x)=1 only at primes in S would accept it, whereas the defining condition tests primes outside S.
- U_∅={1,−1}; the sign factor cannot be suppressed.
- The defining valuation condition is exactly Mathlib’s S-unit condition, with v(x)=1 outside S′.
- The natural-number set {4} has empty prime subset, so 4 is not a unit away from that subset. Allowing 4 as a generator would accept it; the prime-only hypothesis is essential.

For a degree-d number field and unit tuple u of rank r, set c₁(u)=rΣⱼ‖logEmbedding(uⱼ)‖∞. `boundedDivisors u α` is Tau Ceti's `TauCeti.NumberField.Units.boundedDivisors` (`TauCeti/NumberTheory/NumberField/Units/Balanced.lean`): {γ∈𝓞_K:γ|α and house γ≤exp(c₁(u))|Nα|^(1/d)}. For maximal-rank u and α≠0 it is finite and represents every divisor modulo units. (E19, ch. 5, Corollary 5.11, pp. 93-94.)

Its API includes `mem_boundedDivisors`: γ∈D_u(α)↔γ∣α ∧ house γ≤e^(c₁(u))|N(α)|^(1/d); `boundedDivisors_finite`: α≠0 ⟹ D_u(α) is finite; `exists_mem_boundedDivisors_of_dvd`: u of maximal rank, α≠0, β∣α ⟹ β=ε·γ with γ∈D_u(α), ε a unit; `boundedDivisors_subset_dvd`: D_u(α)⊆{γ : γ∣α}; `one_mem_boundedDivisors`: α≠0 ⟹ 1∈D_u(α) (since |N(α)|≥1 and house 1=1); `boundedDivisors_mul_unit`: D_u(ηα)=D_u(α) for every unit η.

**Checks.**

- For K=ℚ and m≠0: D(m)={γ : γ∣m ∧ |γ|≤|m|}.
- For K=ℚ: D(6)={±1, ±2, ±3, ±6}.
- If α is a unit then every element of D_u(α) is a unit.
- If rank K≥1 then {γ : γ∣1} (all units) is infinite; a definition without the house bound would not give a finite set.

If b,x>0 and x≤a+b log x, then x≤2a+2b(log(2b)−1); for a=b this gives x≤2b log(2b). This follows from log t≤t−1 at t=x/(2b), and it turns the final inequalities of the proofs of E19, ch. 5, Cor. 5.5 and Thms. 5.12, 5.17 (pp. 88, 95, 102) into explicit bounds.

For any number-field embedding σ, minpoly_ℚ(σα)=minpoly_ℚ(α), hence degree, naive height and Mahler measure are unchanged. Constants depending only on these quantities are uniform over conjugates. (E19, ch. 5, Thm. 5.12, p. 95.)

*Needs:* §0.1; §0.2.

For a unit u in a degree-d number field, house u≥1 and house(u)^(−(d−1))≤|σu|≤house u. Thus |log|σu||≤(d−1)log house u. (E19, ch. 5, Lem. 5.9, p. 92.)

For d≥2 and a unit y, some embedding satisfies |σy|≤house(y)^(−1/(d−1)). (E19, ch. 5, Thm. 5.12, p. 95.)

For maximal-rank units u, let κ(u) be the sup-norm operator norm of the inverse log-coordinate map. If x=ζ∏uⱼ^eⱼ with ζ torsion, then |eⱼ|≤2(d−1)κ(u)log house x. (E19, ch. 5, Lem. 5.9, p. 91.)

For maximal-rank u and any v in logSpace K, some integer n satisfies ‖v−logEmbedding(∏uⱼ^nⱼ)‖∞≤Σ‖logEmbedding(uⱼ)‖∞. (E19, ch. 5, Lem. 5.10, p. 93.)

For α∈𝓞_K≠0, choose ε=∏uⱼ^nⱼ with |log w(εα)−d⁻¹log|Nα||≤c₁(u) at each infinite place. Hence exp(−c₁)|Nα|^(1/d)≤|σ(εα)|≤exp(c₁)|Nα|^(1/d). (E19, ch. 5, Lem. 5.10, pp. 92-93.)

For α≠0 and any unit tuple u, boundedDivisors u α is finite. (E19, ch. 5, Corollary 5.11, pp. 93-94.)

For α≠0, maximal-rank u and β|α, write β=εγ with ε a unit and γ∈boundedDivisors u α. (E19, ch. 5, Corollary 5.11, p. 93.)

Use `padicValRat`; `padicValRat`: `mul`, `inv`; `Nat`: `factoredNumbers`, `prod_factorization_pow_eq_self`; `Set.unit`; `Rat.HeightOneSpectrum.primesEquiv`; `Rat.mulHeight₁_eq_max`; `NumberField`: `house`, `one_le_house_of_isIntegral`, `norm_embedding_le_house`, `norm_norm_le_norm_mul_house_pow`, NumberField.house_eq_sup'; `NumberField.Units`: `logEmbedding`, `rank`, `norm`, `basisOfIsMaxRank`, `basisOfIsMaxRank_apply`, `sum_mult_mul_log`; `Real.log_le_sub_one_of_pos`; `minpoly.algHom_eq`; `RingHom.toRatAlgHom`; `Algebra.norm_eq_prod_embeddings`; `card`, `finite_of_norm_le`, `coeff_bdd_of_norm_le`; `logEmbedding_eq_zero_iff`, `logEmbedding_component`; `NumberField.InfinitePlace`: `norm_embedding_eq`, `prod_eq_abs_norm`, `sum_mult_eq`, `mult`; `Module.Basis.equivFunL`; `ContinuousLinearMap.le_opNorm`; `ZSpan`: `norm_fract_le`, `fract_apply`, `floor`.

### 4.2 Exponential equations and gaps

For prime p and positive integer n, v_p(n)log p≤log n. For a rational S-unit x, |v_p(x)|log p≤log H(x), so |v_p(x)|≤log H(x)/log 2. (E19, ch. 5, Thm. 5.6, p. 89.)

For integers a,b≥2, suppose C₁>0 gives |b^k a^(−l)−1|≥(e max(1,|k|,|l|))⁻C₁ whenever that product is not 1. Then positive m,n with a^m≠b^n satisfy |a^m−b^n|≥max(a^m,b^n)(e max(m,n))⁻C₁. (E19, ch. 5, Corollary 5.5, p. 88.) This is Tau Ceti's `TauCeti.max_pow_mul_rpow_neg_le_abs_pow_sub_pow` (`TauCeti/NumberTheory/ExponentialEquation/Gap.lean`), for all real a,b>0 and natural m,n.

Under that bound, a^m−b^n=k≠0 implies max(m,n)≤2(log|k|+C₁)/log 2+2(C₁/log 2)(log(2C₁/log 2)−1). (Derived here from the proof of E19, ch. 5, Corollary 5.5, p. 88, which gives |k|≥2^B(eB)^(−C₁) for B=max(m,n), with the inequality x≤a+b log x of §4.1.) For C₁≥0 this bound and the finiteness of the solutions of a^m−b^n=k are `TauCeti.max_le_of_pow_ne_pow` and `TauCeti.finite_setOf_pow_sub_pow_eq` (same file).

*Needs:* §4.1.

Prove `pow_sub_pow_eq_finite`: for a,b≥2 and k≠0, these positive exponent solutions are finite, with the preceding bound for C₁=1+(e/2)2^(4.5)30⁵max(1,log a)max(1,log b), the constant of the §3.6 rational bound for m=2 plus 1 for its factor 2/3. (E19, ch. 5, Corollary 5.5, p. 88; Matveev, §2, Cor. 2.3, p. 1219.)

*Needs:* §3.6.

Prove `tijdeman_gap`, Tijdeman's gap theorem: for a finite set S of t primes put C := 1 + (e/2)t^(4.5)30^(t+3)∏_(p∈S)max(1, log p), the constant of the §3.6 rational bound matveev_rat for the t primes plus 1 for its factor 2/3. Then positive integers x<y composed of primes of S satisfy y−x≥y(e log y/log 2)^(−C). For S=∅ the only such integer is 1 and the statement is empty. (E19, ch. 5, Thm. 5.6 and its proof, p. 89; Matveev, §2, Cor. 2.3, p. 1219.) For any C≥0 such that |∏_(p∈S)p^(e_p)−1|≥(e·max(1, max_p|e_p|))^(−C) whenever ∏_(p∈S)p^(e_p)≠1, the same gap is Tau Ceti's `TauCeti.mul_rpow_neg_le_sub_of_mem_factoredNumbers` (same file); the target supplies that C through matveev_rat.

Thus consecutive positive S-integers a_n, n≥1, satisfy a_n−a_(n−1)≥a_n/(c₁(log a_n)^c₂), with c₂=C and c₁=(e/log 2)^C. The same bound applies to every x<y. (E19, ch. 5, Thm. 5.6, p. 89.) Under the same conditional lower bound this form is `TauCeti.div_mul_rpow_le_sub_of_mem_factoredNumbers` (same file).

*Needs:* §3.6.

Use `pow_padicValNat_dvd`; `Rat.mulHeight₁_eq_max`; `Nat.factoredNumbers`.

### 4.3 Unit and Thue equations

The exponent bound for the unit equation is Tau Ceti's `TauCeti.NumberField.Units.max_abs_le_of_mul_add_mul_eq_one` (`TauCeti/NumberTheory/UnitEquation/ExponentBound.lean`): let K be a number field of degree d with unit rank r, u : Fin r→(𝓞 K)^× of maximal rank, α, β∈K^×, and C′≥0 such that for every embedding σ : K →+* ℂ, every γ∈{αζ, βζ : ζ∈torsion K} and every e∈ℤ^r with σ(γ∏_j u_j^(e_j))≠1: |σ(γ∏_j u_j^(e_j)) − 1|≥(e·max(1, max_j|e_j|))^(−C′). Put κ := 2(d − 1)κ(u), with κ(u) the operator norm of the exponent bound for units in §4.1 (E19, ch. 5, Lem. 5.9), H := max(house α, house β), A := κ(d − 1)(log H + C′) and B₀ := κ(d − 1)C′. If x, y∈(𝓞 K)^× satisfy αx + βy=1 and x=ζ_x∏u_j^(e_j), y=ζ_y∏u_j^(f_j) with ζ_x, ζ_y∈torsion K, then max(|e_j|, |f_j|)≤max(1, 2A + 2B₀(log(2B₀) − 1)) for every j. (From the proof of E19, ch. 5, Thm. 5.12, pp. 94–95: for the largest exponent B its final inequality (eB)^(−C′)≤H·e^(−B/(κ(d−1))) rearranges to B≤A + B₀ log B, and the inequality x≤a+b log x of §4.1 concludes.)

*Needs:* §4.1.

Let K be a number field and α, β∈K^×. The set of (x, y)∈(𝓞 K)^× × (𝓞 K)^× with αx + βy=1 is finite. Effectively: if rank K=0 the unit group is the finite group torsion K; if rank K≥1, let u=fundSystem K and C′ the maximum of the Corollary 5.3 constants for the finitely many tuples (γ, u_1, …, u_r) and (u_1, …, u_r), γ∈{αζ, βζ : ζ∈torsion K}, γ≠1; then every solution has exponent vectors (with respect to u) bounded by the exponent bound of the first statement of this section, so the solutions lie in the explicit finite region {ζ∏u_j^(e_j) : ζ∈torsion K, max|e_j|≤B}². (E19, ch. 5, Thm. 5.12, equation (5.3), p. 94.)

*Needs:* §4.1; §3.6.

In a commutative ring, (α₂−α₃)(X−α₁Y)+(α₃−α₁)(X−α₂Y)+(α₁−α₂)(X−α₃Y)=0. For distinct roots in a field and X−α₃Y≠0, division gives ((α₂−α₃)/(α₂−α₁))(X−α₁Y)/(X−α₃Y)+((α₃−α₁)/(α₂−α₁))(X−α₂Y)/(X−α₃Y)=1. (E19, ch. 5, Thm. 5.13, p. 97.)

For f∈ℤ[X] of degree d≥1 and leading coefficient a₀≠0, let g(X)=a₀^(d−1)f(X/a₀), F=f.homogenize d and G=g.homogenize d. Then G(a₀x,y)=a₀^(d−1)F(x,y); solutions of F=m biject to solutions of G=a₀^(d−1)m with a₀|x′. The distinct roots are multiplied by a₀. (E19, ch. 5, Thm. 5.13, p. 97.)

For monic g=∏i=1..d(X−θᵢ) over 𝓞_K, G(x,y)=∏(x−θᵢy). If G(x,y)=m≠0, each factor is a nonzero divisor of m and has |N|≤|m|^[K:ℚ]. (E19, ch. 5, Thm. 5.13, pp. 96-97.)

Let g∈ℤ[X] be monic with three distinct zeros θ₀, θ₁, θ₂ in 𝓞 K (K a number field, u=fundSystem K), m≠0 and D := D_u(m), the set of bounded divisor representatives of m defined in §4.1. For every (x, y)∈ℤ² with G(x, y)=m there are μ₀, μ₁, μ₂∈D and units ε₀, ε₁, ε₂ with x − θ_i y=μ_i ε_i, and (X, Y) := (ε₀/ε₂, ε₁/ε₂) solves the unit equation a(μ)X + b(μ)Y=1 with a(μ)=((θ₁ − θ₂)/(θ₁ − θ₀))(μ₀/μ₂), b(μ)=((θ₂ − θ₀)/(θ₁ − θ₀))(μ₁/μ₂). Conversely, when y≠0, λ := (x − θ₀y)/(x − θ₂y)=(μ₀/μ₂)X determines x/y=(θ₀ − λθ₂)/(1 − λ). (E19, ch. 5, Thm. 5.13, pp. 97-98.) The first assertion is Tau Ceti's `TauCeti.NumberField.Units.exists_mem_boundedDivisors_mul_add_mul_eq_one_of_eval_homogenize_eq` (`TauCeti/NumberTheory/UnitEquation/Thue/Basic.lean`), for every maximal-rank u and every g∈ℤ[X] with zeros θ₀, θ₁, θ₂∈𝓞 K, θ₁≠θ₀.

*Needs:* §4.1.

For q∈ℚ in a degree-d number field, relative mulHeight₁(q)=max(|num q|,den q)^d and relative logHeight₁(q)=d log max(|num q|,den q). (BG96, §3, p. 70.)

For an integral α in a degree-d number field, relative logHeight₁(α)≤d max(0,log house α). (BG96, §3, formula (8), p. 70.)

Let F∈ℤ[X, Y] be a binary form of degree d whose X^d-coefficient a₀ is nonzero and such that F(X, 1) has at least three distinct complex zeros, and let m≠0. Then {(x, y)∈ℤ² : F(x, y)=m} is finite. Explicitly, with m′ := a₀^(d−1)m, g and G as in the monic reduction g(X)=a₀^(d−1)f(X/a₀) above, θ₀, θ₁, θ₂ distinct zeros of g in the splitting field K of g (degree D), u=fundSystem K and B_T the maximum over (μ₀, μ₁, μ₂)∈D_u(m′)³ of the unit-equation exponent bound for (a(μ), b(μ)), every solution with y≠0 satisfies log H(a₀x/y)≤h_T := 4·log⁺(e^(c₁(u))|m′|) + 2B_T·Σ_j log house(u_j) + log⁺house(θ₀) + log⁺house(θ₂) + 2 log 2, and every solution satisfies max(|a₀x|, |y|)≤|m′|^(1/d)·e^(h_T). (Derived here from the proof of E19, ch. 5, Thm. 5.13, pp. 97–98, which states the effective finiteness; the bound h_T comes from a₀x/y=(θ₀−λθ₂)/(1−λ) with λ=(μ₀/μ₂)X and the height inequalities of §§0.2, 4.1.) For the form G of g, the height bound and the box are Tau Ceti's `TauCeti.NumberField.Units.logHeight₁_div_le_of_eval_homogenize_eq` and `TauCeti.NumberField.Units.max_abs_le_of_eval_homogenize_eq` (same file), for any bound B_T of the exponents of the unit equations; the statement for F follows through the monic reduction above, with m′ in place of m and a₀x in place of x.

*Needs:* §4.1.

Use `NumberField`: `norm_embedding_le_house`, `NumberField.mulHeight_eq`, `totalWeight_eq_finrank`, `logHeight₁_eq`; `NumberField.Units`: `exist_unique_eq_mul_prod`, `isMaxRank_fundSystem`, `fundSystem`, `torsion`; `Polynomial`: `homogenize`, `integralNormalization`, `integralNormalization_aeval_eq_zero`, `eval_homogenize`, `homogenize_finsetProd`, `SplittingField`; `IsIntegral`; `Algebra.norm_eq_prod_embeddings`; `Height`: `mulHeight₁_div_eq_mulHeight`, `logHeight₁_mul_le`, `logHeight₁_inv`, `logHeight₁_zpow`, `logHeight₁_prod_le`, `logHeight₁_add_le`, `logHeight₁_sub_le`; `NumberField.InfinitePlace.sum_mult_eq`; `NumberField.FinitePlace.norm_le_one`; `Rat.mulHeight₁_eq_max`.

### 4.4 Superelliptic equations and variable exponents

Let A := {±2^k3^l : k, l∈{0, 1, 2}} (18 integers). For every (x, y)∈ℤ² with y³=2x(x − 3) there are a, b∈A and u, v∈ℤ with 2x=au³, x − 3=bv³, and then au³ − 2bv³=6. Conversely, a solution (u, v) of au³ − 2bv³=6 with au³ even gives x := au³/2, and (x, y) solves y³=2x(x − 3) exactly when 2x(x − 3) is a cube. Hence the solution set of y³=2x(x − 3) is determined by the 324 Thue equations aU³ − 2bV³=6, each of which has finitely many solutions by the effective Thue-equation bound of §4.3 (aX³ − 2b has three distinct zeros). (E19, ch. 5, pp. 98-99.) The first assertion, with a and b among the divisors of 36 (the 18 elements of A), and the finiteness of the solution set are Tau Ceti's `TauCeti.exists_dvd_and_eq_mul_pow_three_of_pow_three_eq_two_mul_mul_sub_three` and `TauCeti.finite_setOf_pow_three_eq_two_mul_mul_sub_three` (`TauCeti/NumberTheory/SuperellipticEquation/WorkedExamples.lean`); that finiteness goes through Thue's theorem of §1.6 and is ineffective, whereas the bound of §4.3 makes the solutions explicit.

*Needs:* §4.3.

Prove `baker_superelliptic`, Baker's theorem on superelliptic equations: let b≠0 be an integer, n≥2 and f∈ℤ[X] without multiple zeros, with deg f≥2 if n≥3 and deg f≥3 if n=2. Then b·y^n=f(x) has only finitely many solutions (x, y)∈ℤ², and they can be determined effectively. Explicitly (Bérczes–Evertse–Győry 2013, Theorems 2.1 and 2.2 with K=ℚ, S={∞}, N := deg f, ĥ := log max(1, |b|, |coefficients of f|)): every solution satisfies log max(1, |x|), log max(1, |y|)≤(6N)^(14n³N³)·e^(8n²N³ĥ) if n≥3, and≤(4N)^(2^(12)N⁴)·e^(50N⁴ĥ) if n=2. (E19, ch. 5, Thm. 5.14, p. 98; BEG13, §2, p. 4.)

The explicit bounds follow the proofs of BEG13, Theorems 2.1 and 2.2, at K=ℚ and S={∞}: write x−αᵢ=γᵢξᵢⁿ over the splitting field of f with γᵢ from a finite set of bounded height, then reduce to a Thue equation over a number field M of bounded degree and discriminant when n≥3, and to a system of two Pell-type equations when n=2. Besides the logarithmic bounds of §§3.6–3.7 (in the form of BEG13, Prop. 3.10) and the reductions of §§4.3 and 4.5, this route consumes the discriminant estimates of BEG13 (Lemmas 3.1–3.4, 4.1 and 4.3), the regulator and class-number bounds of Lemma 3.5, the small-height S-unit multiple of Lemma 3.8, the height lower bound of Lemma 3.9 and the explicit Thue and Pell-system bounds of Propositions 3.11–3.12; these inputs are part of this target. (BEG13, §§3–4, pp. 5–22.)

*Needs:* §3.6; §3.7; §4.5; §4.3.

Prove `schinzel_tijdeman`, the Schinzel–Tijdeman theorem: let b≠0 be an integer and f∈ℤ[X] of degree N≥2 without multiple zeros. There is an effectively computable C, depending on f and b, such that if b·y^n=f(x) has a solution (x, y)∈ℤ² with y ∉ {0, ±1}, then n≤C. Explicitly (Bérczes–Evertse–Győry 2013, Theorem 2.3 with K=ℚ, S={∞}): n≤(10N²)^(40N)·e^(11Nĥ), ĥ=log max(1, |b|, |coefficients of f|). For n≤2 the bound holds trivially, since its right side exceeds 40^80. (E19, ch. 5, Thm. 5.15, p. 99; BEG13, §2, Thm. 2.3, p. 4.)

The explicit bound follows the proof of BEG13, Theorem 2.3, at K=ℚ and S={∞}: the archimedean and p-adic bounds of §§3.6–3.7 (in the form of BEG13, Prop. 3.10) together with Lemma 5.1 and the field-invariant estimates of BEG13 §3 used for `baker_superelliptic` (Lemmas 3.1–3.9); these inputs are part of this target. (BEG13, §5, pp. 22–29.)

*Needs:* §3.6; §3.7; §4.1.

Prove `tijdeman_catalan`, Tijdeman's theorem on Catalan's equation: there is an effectively computable constant C such that every solution of x^m − y^n=1 in integers x, y, m, n≥2 satisfies x^m, y^n≤C. (E19, ch. 5, §5.1, the Tijdeman/Catalan paragraph after Corollary 5.5, pp. 88–89.)

*Needs:* §3.6.

Use `padicValInt`.

### 4.5 Effective S-unit and Thue–Mahler equations

Use §3.7’s lifting-the-exponent identity with p prime, a≠0 and the extra condition 4|a for p=2. This supplies the rational valuation normalization in the S-unit bounds. (E19, ch. 5, Exercise 5.9(i), p. 106; E19, ch. 5, Thm. 5.16, p. 101.)

*Needs:* §3.7.

Let S be a finite set of primes. For x, y∈U_S with x + y=1 there are pairwise coprime integers u, v, w with w > 0, u + v=w, x=u/w, y=v/w, and |u|, |v|, w composed of primes of S. The map (x, y) ↦ (u, v, w) is a bijection from the solutions of x + y=1 in U_S² onto such triples, and max_p max(|v_p(x)|, |v_p(y)|)=max_p max(v_p(u), v_p(v), v_p(w)); each prime divides at most one of u, v, w. (E19, ch. 5, Thm. 5.17, pp. 101-102.) The bijection is Tau Ceti's `TauCeti.bijOn_num_num_den_of_add_eq_one` (`TauCeti/NumberTheory/UnitEquation/RatSUnit.lean`), for every finite S⊆ℕ.

*Needs:* §4.1.

The exponent bound for the rational S-unit equation is Tau Ceti's `TauCeti.abs_padicValRat_le_of_add_eq_one` (same file): let S be a finite set of primes and C≥0 such that for every p∈S, every sign ε∈{±1} and every b∈ℤ^S with b_p=0 and ε∏_q q^(b_q)≠1: |ε∏_q q^(b_q) − 1|_p≥(e·max(1, max_q|b_q|))^(−C) (this is Theorem 5.16 at p for the rationals −1 and q∈S∖{p}, all p-adic units). Then every solution (x, y)∈U_S² of x + y=1 satisfies |v_p(x)|≤max(1, (2C/log 2)·log(2C/log 2)) for every prime p, and so does |v_p(y)|, by symmetry. (From the proof of E19, ch. 5, Thm. 5.17, pp. 101–102, which gives (eB)^(−C)≤p^(−B) for the largest exponent B, with the inequality x≤a+b log x of §4.1 at a=b=C/log 2.)

*Needs:* §4.1.

For every finite set S of primes, x + y=1 has only finitely many solutions (x, y)∈U_S × U_S, and every solution satisfies |v_p(x)|, |v_p(y)|≤max(1, (2C_S/log 2)log(2C_S/log 2)) for all p, where C_S is the maximum over p∈S of the Theorem 5.16 constants C(p; −1, (q)_(q∈S∖{p})). The solutions therefore lie in the explicit finite box {x∈U_S : |v_p(x)|≤B for p∈S}, of 2(2⌊B⌋ + 1)^(|S|) elements (B≥1). For S=∅ there are no solutions; avoid taking a maximum over an empty set. (E19, ch. 5, Thm. 5.17 and its proof, pp. 101–102, made explicit as in the exponent bound above.)

*Needs:* §4.1; §3.7.

For y∈K× which is a unit outside finite S, write ℓ_w=m_w log w(y) at infinity and ℓ_v=log|y|v at finite places. Then Σℓ=0 and relative logHeight₁(y)=Σmax(0,ℓ)=½Σ|ℓ|; hence max|ℓ|≤2logHeight₁(y). (BG96, §3, Lem. 1, formula (12), p. 72.)

For s=|S|+#S_∞≥1, some place in S∪S_∞ satisfies ℓ_v(y)≤−logHeight₁(y)/s. (BG96, §3, Lem. 1, formula (12), p. 72.)

Let K be a number field and γ₁, …, γ_t∈K^× multiplicatively independent (∏γ_j^(z_j) a root of unity only for z=0). Let S be the finite set of finite places where some γ_j is not a unit and ℓ=(ℓ_v)_(v∈S∪S_∞) the S-logarithmic map. Then ℓ(γ₁), …, ℓ(γ_t) are ℝ-linearly independent, and with T_γ a left inverse of z ↦ Σz_jℓ(γ_j) and κ(γ) := 2‖T_γ‖: for every root of unity ζ∈K and z∈ℤ^t, max_j|z_j|≤κ(γ)·logHeight₁(ζ∏_jγ_j^(z_j)). (BG96, §3, Lem. 1, p. 71; E19, ch. 5, Lem. 5.9, p. 91.)

The exponent bound for unit equations in finitely generated groups is Tau Ceti's `TauCeti.NumberField.SUnit.max_abs_le_of_mul_add_mul_eq_one` (`TauCeti/NumberTheory/UnitEquation/FinitelyGenerated.lean`): let K, γ₁, …, γ_t, S and s be as above, κ a constant with the exponent–height inequality of the preceding statement (κ=κ(γ) for multiplicatively independent γ), a, b∈K^×, and C≥0 such that for every c∈{aζ, bζ : ζ root of unity in K} and every z∈ℤ^t with c∏γ_j^(z_j)≠1: (i) |σ(c∏γ_j^(z_j)) − 1|≥(e·max(1, max|z_j|))^(−C) for every embedding σ : K →+* ℂ (E19, ch. 5, Cor. 5.3, p. 86, which is baker_lower_bound_prod_sub_one of §3.6), and (ii) |c∏γ_j^(z_j) − 1|_v≥(e·max(1, max|z_j|))^(−C) for every v∈S (yu_fixedField_powerLaw of §3.7, the algebraic-number form of E19, ch. 5, Thm. 5.16, p. 101, proved from Yu 1994, §0.1). Put M := max(house a, house b, max_(v∈S) max(|a|_v, |b|_v)) (the pinned statement accepts any M bounding these quantities), A := 2κs(log M + C), B₀ := 2κsC. Then every solution x=ζ_x∏γ_j^(z_j), y=ζ_y∏γ_j^(w_j) of ax + by=1 satisfies max(|z_j|, |w_j|)≤max(1, 2A + 2B₀(log(2B₀) − 1)) for every j. (From the place estimate above (BG96, §3, proof of Lem. 1, formula (12), p. 72) gives a place v∈S∪S_∞ with ℓ_v(x)≤−logHeight₁(x)/s when the largest exponent Z occurs in x, and similarly for y; at an infinite place m_v≤2. With Z≤κ·logHeight₁ and hypothesis (i) or (ii), this gives Z≤A + B₀ log Z, and the inequality x≤a+b log x of §4.1 concludes. E19, ch. 5, Thm. 5.18, p. 103, states only the effective finiteness.)

*Needs:* §4.1.

Let K be a number field, Γ⊆K^× a finitely generated subgroup and a, b∈K^×. Then ax + by=1 has only finitely many solutions (x, y)∈Γ², and they lie in the explicit finite region of the exponent bound for finitely generated groups above, where C is the maximum of the Corollary 5.3 constants and of the constants of yu_fixedField_powerLaw (§3.7) for the finitely many relevant tuples and places of S. Theorems 5.12 (Γ=(𝓞 K)^×) and 5.17 (K=ℚ, Γ=U_S) are special cases. (E19, ch. 5, Thm. 5.18, pp. 102-103; BG96, §2, p. 68.)

*Needs:* §4.1; §3.6; §3.7.

Let K be a number field with class number h, P a finite set of nonzero prime ideals of 𝓞 K, and for 𝔭∈P let π_𝔭∈𝓞 K generate 𝔭^h. Let Γ_P⊆K^× be generated by (𝓞 K)^× and the π_𝔭 (finitely generated). For nonzero m∈𝓞 K there is an explicit finite set M_P(m)⊆𝓞 K∖{0}, one generator for each principal ideal of the form 𝔞·∏_(𝔭∈P)𝔭^(r_𝔭) with 𝔞∣(m) supported outside P and 0≤r_𝔭 < h, such that every nonzero β∈𝓞 K with v_𝔮(β)≤v_𝔮(m) for all prime ideals 𝔮 ∉ P lies in μ·Γ_P for some μ∈M_P(m). (Tzanakis–de Weger, §5, §6, pp. 230-233; E19, ch. 5, Corollary 5.11, p. 93.)

Let F∈ℤ[X, Y] be a binary form of degree d≥3 with X^d-coefficient a₀≠0 such that F(X, 1) has at least three distinct complex zeros, m≠0 an integer and p₁, …, p_s distinct primes. Then the set of (x, y, z₁, …, z_s)∈ℤ² × ℕ^s with gcd(x, y)=1 and F(x, y)=m·p₁^(z₁)⋯p_s^(z_s) is finite, and its elements lie in an explicit region assembled from the exponent bound for finitely generated groups, as for the effective Thue-equation bound of §4.3. (Tzanakis–de Weger, §1, equation (1), p. 223; Tzanakis–de Weger, §1, p. 223.)

*Needs:* §4.3.

Use `padicValRat.div`; `Nat.factoredNumbers`; `padicNorm.eq_zpow_of_nonzero`; `NumberField`: `prod_abs_eq_one`, `logHeight₁_eq`, `finite_setOfPred_logHeight₁_le`, `norm_embedding_le_house`, `classNumber`; `NumberField.FinitePlace.hasFiniteMulSupport`; `NumberField.Embeddings.pow_eq_one_of_norm_eq_one`; `Real.finrank_eq_int_finrank_of_discrete`; `ContinuousLinearMap.le_opNorm`; `Module.free_of_finite_type_torsion_free'`; `NumberField.RingOfIntegers.instFintypeClassGroup`; `pow_card_eq_one`; `UniqueFactorizationMonoid.fintypeSubtypeDvd`; `Submodule.IsPrincipal`; `IsDedekindDomain.HeightOneSpectrum.intValuation`.

### Examples

The dyadic condition in the valuation estimate is 4|a: a=4,b=2 gives ord₂((1+a)^b−1)=3=ord₂(a)+ord₂(b), while a=2,b=2 gives 3>2. A rank-zero unit lattice contributes torsion only. The balanced divisors for ℚ and β=5 may be chosen as {1,5}.

### Dependencies

Layers 0, 2 and 3; Mathlib ideal factorisation, class groups, unit lattices, logarithmic embedding, norms and prime valuations.

## Layer 5: special functions and functional transcendence

### 5.1 D-finite series and minimal equations

For a subfield k⊂ℂ, D-finiteness of f∈ℂ[[z]] over k is Tau Ceti's `PowerSeries.IsDFinite` k f (`TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean`): there are p₀,…,p_n∈k[z] with p_n≠0 and Σpᵢf^(i)=0. Equivalently its derivatives span a finite-dimensional k(z)-space; for coefficients in k this is equivalent to a polynomial recurrence Σqᵢ(n)c_(n+i)=0 with q_r≠0. (B08, §3.1, p. 11, and §3.2, proof of Prop. 3.2.1, p. 12; Fischler–Rivoal, Def. 1, p. 1.)

Its API includes `IsDFinite.add`: Sums of D-finite series are D-finite; `IsDFinite.mul`: Products of D-finite series are D-finite; `IsDFinite.derivative`: The derivative of a D-finite series is D-finite; k≤k′ and IsDFinite k f imply IsDFinite k′ f; `isDFinite_polynomial`: A polynomial with coefficients in k is D-finite over k; For f with coefficients in k: D-finite over k iff the coefficient sequence is P-recursive with polynomial coefficients in k[X].

**Checks.**

- PowerSeries.exp ℂ is D-finite over ℚ (f′ − f=0).
- Every polynomial p with coefficients in Q̄ is D-finite over Q̄: if p≠0, p f′−p′f=0 has nonzero leading coefficient p; if p=0, the order-zero equation 1·f=0 is a witness.
- Σ zⁿ is D-finite over ℚ ((1 − z) f′ − f=0).
- Σ z^(2^n) is not D-finite even over ℂ; a definition allowing the coefficients p_i to be arbitrary power series (rather than polynomials) would accept it.

Define dfiniteOrder k f as the least order of such an equation. Minimal equations p,p′ satisfy p′_n pᵢ=p_n p′ᵢ, so their monic rational operator is unique. Define IsMinimalSingularPoint by vanishing of the leading coefficient of every minimal equation; IsApparentSingularity means the operator has a full holomorphic solution basis there. (B06, §1, p. 1; B08, §3.4, Thm. 3.4.1, p. 14.)

Its API includes: There is an equation of order dfiniteOrder; Every equation has order≥dfiniteOrder; For minimal-order equations p,p′ over k with nonzero leading coefficients, p′_n p_i=p_n p′_i for all i; dfiniteOrder=0 iff f=0; ξ is a singular point of the minimal equation: the leading coefficient of every minimal equation vanishes at ξ.

**Checks.**

- exp has minimal order 1.
- (z − 1)eᶻ has order 1 and 1 is a singular point of its minimal equation (an apparent one).
- The zero series has order 0.
- exp has no finite singular point; a definition of 'singular point' using an arbitrary (non-minimal) equation such as (z − 1)(f′ − f)=0 would wrongly report z=1.

For a scalar equation of order r≥1 over k(z), define IsApparentSingularity at ξ to require that ξ is a singular point of its normalized operator and that the space of holomorphic solution germs at ξ has dimension r. This is a property of the operator, independent of multiplication of its equation by a nonzero rational function. Its API proves invariance under equation normalization, constructs a full holomorphic solution basis, and relates this basis to the minimal equation’s solution germs; it does not assert that evaluation at ξ is invertible. (B06, §2, Thm. 2.1, pp. 3–4; B08, §3.4, Thm. 3.4.1, p. 14.)

**Checks.**

- The equation (z−1)y′−zy=0 has its one-dimensional holomorphic basis (z−1)e^z at 1, although every solution vanishes there.
- The equation y′−y=0 has no singular point at 1; multiplying it by z−1 does not make its normalized operator singular.
- The Euler equation zy′−y/2=0 has no nonzero holomorphic solution germ at 0, so 0 is a genuine singularity.

For a holomorphic matrix A on a disc D of radius r>0, every initial vector y₀ admits a holomorphic solution y′=Ay on D with y(z₀)=y₀. Two such solutions agree on D. (B08, §2.2, Thm. 2.2.1, p. 9.)

Under §5.1’s positive-radius holomorphic-system hypotheses, evaluation at the centre is a linear isomorphism from the space of solutions restricted to the disc to ℂⁿ. Its dimension is n. (B08, §2.2, Thm. 2.2.1, p.9.)

For a scalar equation Σi=0..m pᵢy^(i)=0 with m≥1, holomorphic coefficients on a positive-radius disc and nowhere-zero p_m, every initial jet c₀,…,c_(m−1) admits a unique solution on that disc. The restricted solution space has dimension m. (B08, §2.1, p.8, §2.2, Thm. 2.2.1, p.9.)

Use `PowerSeries.derivative`; `Polynomial.coeToPowerSeries.ringHom`; `HasFPowerSeriesOnBall`, `AnalyticOnNhd`; `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

### 5.2 E-functions and G-functions

Define `IsEFunction a` by algebraic coefficients a_n, D-finiteness of Σa_nzⁿ/n! over ℚ̄, geometric conjugate bounds |σa_n|≤C^(n+1), and common positive integral multipliers d_n≤D^(n+1) for a₀,…,a_n. Its analytic sum `eFun a` is entire. This uses geometric coefficient growth. (Fischler–Rivoal, Def. 1, p. 1; B08, §3.1, p. 11.)

Its API includes `ePowerSeries`: The power series Σ a_n zⁿ/n!; `eFun`: The entire function z ↦ Σ a_n zⁿ/n!; The binomial convolution, so that ePowerSeries (hurwitzMul a b)=ePowerSeries a · ePowerSeries b; ePowerSeries (hurwitzMul a b)=ePowerSeries a * ePowerSeries b; Sums of E-functions are E-functions; Products of E-functions are E-functions; The derivative (shifted coefficients) of an E-function is an E-function; Applying a ring automorphism σ of ℂ to the coefficients gives an E-function (the Galois conjugate f^σ); eFun a is entire; The series Σ a_n zⁿ/n! converges to eFun a z for every z; All coefficients lie in one number field.

**Checks.**

- The constant sequence 1 (the exponential) is an E-function.
- a_n=n − 1 ((z − 1)eᶻ) is an E-function.
- e^(z²) (a_(2k)=(2k)!/k!, a_(odd)=0) is not an E-function in this normalisation; Siegel's (n!)^ε definition would also reject it, but a definition bounding |a_n/n!| instead of |a_n| would accept it.
- a_n=n! (the series 1/(1 − z)) is not an E-function; forgetting the factorial normalisation would accept it.

*Needs:* §5.1.

Define `IsGFunction a` by the same algebraic, conjugate and denominator bounds, with D-finiteness of Σa_nzⁿ. Equivalently this ordinary series is G iff its factorial-divided series is E. It has positive convergence radius. (B08, §4.1, p. 18; Fischler–Rivoal, Def. 1, p. 2.)

Its API includes: IsGFunction a↔IsEFunction a (Borel transform); Sums of G-functions; Cauchy products of G-functions; A G-function converges on a disc of positive radius.

**Checks.**

- Σ_(n≥1) zⁿ/n=−log(1 − z) is a G-function.
- Σ zⁿ (a_n=1) is a G-function.
- a_n=1/n! is not a G-function (its denominators n! grow faster than Dⁿ); a definition without the denominator condition would accept exp.
- Σ zⁿ is a G-function exactly when Σ zⁿ/n!=eᶻ is an E-function.

*Needs:* §5.1.

The coefficient adapters `ePowerSeries`, `eFun` and hurwitzMul retain the factorial normalization explicitly. Their APIs compute coefficients, zero data and constants, identify the entire sum with its formal Taylor series for E-data, and prove that Hurwitz convolution gives the product of the factorial-divided series and analytic sums. No convergence claim is made for arbitrary coefficient sequences. (B08, §3.1, p. 11, and §3.2, Prop. 3.2.1 and its proof, p. 12.)

**Checks for factorial-divided series.**

- Constant data a_n=1 give the native formal exponential, with coefficient at n=2 equal to 1/2.
- Zero data give zero.
- The sequence supported at n=2 with value 1 gives z²/2, excluding an ordinary-series adapter.

**Checks for analytic sums.**

- Constant data a_n=1 sum to exp z.
- Data supported at n=1 with value 1 sum to z, and data supported at n=0 with value c sum to c.
- Zero data sum to zero for every z.

**Checks for Hurwitz multiplication.**

- Multiplying two constant-one sequences gives 2^n, the coefficients of exp(2z).
- Multiplication by zero data gives zero data.
- Multiplying the two sequences supported at n=1 gives value 2 at n=2; ordinary convolution would give 1.

E-functions are closed under addition, the Hurwitz coefficient product and shift a_n↦a_(n+1), representing analytic multiplication and differentiation. (B08, Prop. 3.2.1, p. 12.)

*Needs:* §5.1.

If T F′=M F with polynomial T,M, every vector of fixed-degree monomials f^e, |e|=N, satisfies T(f^e)′=Σe′ M′_e,e′f^e′ with polynomial M′. Its singularities lie among the zeros of T. E-function coordinates give E-function monomials. (B06, proof of Thm. 1.3, p. 8.)

For rational E-coefficients a with f(1)=0, the entire quotient f(z)/(1−z) is E, with coefficients b_n=n!Σk≤n a_k/k!. (B06, Corollary 2.2, pp. 3-4; B08, Corollary 3.4.2, p. 15.)

For an E-function f=eFun a and the G-series g=Σa_nzⁿ, sufficiently large real x satisfies ∫₀∞exp(−xt)f(t)dt=x⁻¹g(x⁻¹). For u=t^mf, its kth derivative has Laplace transform x^k(−d/dx)^m[x⁻¹g(x⁻¹)]−Σj<k x^(k−1−j)u^(j)(0). For a polynomial differential operator L=Σ_(m,k)c_(m,k)t^m∂_t^k, define formalLaplaceOperatorTransfer L as Σ_(m,k)c_(m,k)(−∂_x)^m∘M_x^k acting on formal Laurent series at infinity, where M_x denotes multiplication by x. In the native Laurent coordinate X use x=X⁻¹ and ∂_x=−X²∂_X. Its API preserves addition, scalar multiplication and operator composition, and computes the two generators t↦−∂_x and ∂_t↦M_x. The analytic comparison for E-data is ℒ(Lf)=formalLaplaceOperatorTransfer(L)(ℒf)−Σ_(m,k)c_(m,k)(−∂_x)^m[Σ_(j<k)x^(k−1−j)f^(j)(0)], for sufficiently large real x. Thus the initial-value correction is part of the comparison. (B08, §5.4, p. 25, the Laplace-transform computation with the boundary terms retained.)

**Checks for the operator transfer.**

- The zero operator maps to zero, and the identity operator maps to the identity.
- For f(t)=e^t, g(x)=1/(x−1): ℒ(tf)=−g′=1/(x−1)², while ℒ(f′)=xg−1=g. Omitting the initial value f(0)=1 fails the second identity.
- The relation ∂_t t−t∂_t=1 maps to M_x(−∂_x)−(−∂_x)M_x=1. Reversing the sign of the transferred multiplication operator gives −1 instead.

Use `IsAlgebraic`, `minpoly`, `IsIntegral`; `Polynomial.aroots`; `MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`.

### 5.3 Differential systems and Galochkin denominators

Define `SolvesSystem T M F` on polynomial T, a finite square polynomial matrix M and a vector F of formal complex power series by TF_i′=Σ_jM_ijF_j. Its API proves closure under constant linear combinations of vector solutions for the same T,M, the component equations, multiplication of both T and M by a nonzero polynomial, and compatibility with the analytic differential equation wherever the series converge and T does not vanish. Every theorem interpreting this as F′=(M/T)F assumes T≠0. (B08, §2.2, p. 9; §4.4, p. 20.)

**Checks.**

- Formal exp solves the scalar system T=1,M=1.
- The same series fails T=1,M=0; constant series solve that system.
- T=M=0 makes the displayed relation hold for every F and supplies no differential equation, so T≠0 cannot be dropped from system interpretations.
- In dimension zero the vector equation is empty, with its unique empty solution.

Define scaledDividedSystemIterates T M by P₀=I and P_(m+1)=(T P′_m+P_mM−mT′P_m)/(m+1), with entrywise derivatives. For T≠0 and G=M/T these polynomial matrices equal T^m B_m, where y^(m)/m!=B_my. (B08, §4.4, p.20, §5.2, Lem. 5.2.1, p.22.)

Its API includes: P₀=I; (m+1)P_(m+1)=T P′_m + P_m M − m T′ P_m; Equal T and M give equal iterate families; For the scalar system T=1−z, M=1, every P_m=1.

**Checks.**

- For T=1−X and the 1×1 matrix M=1, P_m=1 for every m.
- For T=M=1 in size 1, P₂=1/2. This catches omitted factorial normalisation.
- For T=1 and M=0, P₀=I and P_(m+1)=0 for every m.

Define GalochkinCondition T M by T≠0 and existence of C>0 such that for every s≥1 a positive integer q≤C^s makes every coefficient of qP_m, m≤s, integral. Positive integral multipliers form an integer ideal, giving equivalence with the least-positive-denominator formulation. (B08, §4.4, p.20, §5.2, Lem. 5.2.1, p.22.)

Its API includes: T≠0; Extract C and the positive integer multiplier at each s≥1; Equal T,M give equivalent conditions; The scalar system y′=y/(1−z) satisfies the condition with q=1.

**Checks.**

- GalochkinCondition (1−X) (1×1 identity matrix), with P_m=1 and q_s=1.
- ¬ GalochkinCondition 1 (1×1 identity matrix): q_s=s! grows faster than C^s.
- GalochkinCondition 1 (zero matrix), with q_s=1.
- ¬ GalochkinCondition 0 M for every M.

For a nonzero G-function of minimal order n over ℚ̄(z), a polynomial equation Σpᵢg^(i)=0 over ℚ̄[z] with p_n≠0 at that order is regular or regular singular at 0: ord₀(p_n)−ord₀(pᵢ)≤n−i whenever pᵢ≠0. (B08, Thm. 5.1.2, Prop. 5.3.1, pp. 21-24.)

*Needs:* §5.1.

Use `Algebra.natDenominator_dvd_iff`; `NumberField.house.exists_ne_zero_int_vec_house_le`.

### 5.4 Specialisation and the Siegel–Shidlovskii method

For a finitely generated characteristic-zero field extension E/C, dim_E Ω_E/C=trdeg_C E, and the differentials of a transcendence basis form an E-basis. (Kirby, §3.3, proof of Thm. 3.8, p. 38, the dimension of Ω(E/C).)

Prove the fibre-comparison adapter for a field K, a finite-type domain A over K[z], torsion-free over K[z], and ξ∈K with (z−ξ)A≠A, dim(A/(z−ξ)A)+1=dim A. For a domain fibre, its fraction field has transcendence degree dim A−1 over K. Use Mathlib’s `ringKrullDim_quotient_add_one_of_mem_nonZeroDivisors` and Tau Ceti’s `height_eq_ringKrullDim_of_isMaximal`; the new interface packages their hypotheses for this fibre. (Stacks, Tags [00KV](https://stacks.math.columbia.edu/tag/00KV), [00OR](https://stacks.math.columbia.edu/tag/00OR), [00OS](https://stacks.math.columbia.edu/tag/00OS).)

**Checks.**

- For A=K[z], the fibre at ξ is K, of dimension zero, and dim A=1.
- For A=K[z,z⁻¹], the fibre at zero is zero; the proper-ideal hypothesis excludes it.
- For A=K with z acting as zero, the fibre at zero is K and its dimension does not drop. This algebra is not torsion-free over K[z].

Let f′=Af over ℂ(z) with functionally independent coordinates, 0<ε<1 and polynomial Q,Pᵢ of degree ≤N, not all zero, satisfying Qf−P=O(z^(N+M)). For sufficiently large N and M>N(1−ε)/n, det(P,(D−A)P,…,(D−A)^(n−1)P)≠0. (B08, §6.2, Thm. 6.2.7, p.29.)

*Needs:* §5.1.

Let n≥1 and functionally independent f∈ℂ[[z]]ⁿ solve f′=Af over ℂ(z). For 0<ε<1 there is N₀ such that N≥N₀, nonzero polynomial vector P of degrees ≤N and ord₀(ΣPᵢfᵢ)≥(n−ε)N imply det(P,(D+Aᵗ)P,…,(D+Aᵗ)^(n−1)P)≠0. (B08, §6.2, Prop. 6.2.1, pp.26–28, Thm. 6.2.6, pp.28–29.)

*Needs:* §5.1.

**Picard–Vessiot fields and analytic solutions.** This roadmap owns the
interfaces picardVessiotAnalyticComparison and picardVessiotFixedField used
in this subsection. For k=C(z), with C algebraically closed of characteristic
zero and derivation d/dz, construct a Picard–Vessiot ring for each finite
system Y′=AY: a simple differential k-algebra generated by a fundamental
matrix and its inverse determinant. Prove that it is a domain, that its fraction
field K has constants exactly C, and uniqueness up to differential k-isomorphism.
Realize its automorphism group as a finite-type reduced affine group using
[ReductiveGroups](../ReductiveGroups/README.md), Layers 0 and 3: consume
TauCeti.FiniteTypeCommHopfAlgCat, its identityComponent and componentGroupScheme
from the connected-group and component-group modules. These provide the group
carriers, identity-component inclusion and finite component quotient; the
Picard–Vessiot realization and the restriction theorem of §5.11 are owned here.
Its differential automorphism group G is a linear algebraic group acting
faithfully on the n-dimensional C-solution space. Prove the closed-subgroup/fixed-field
correspondence, K^G=k, and K^(G⁰) equal to the relative algebraic closure of k
in K, a finite Galois extension with group G/G⁰. For C=ℂ, realize K inside
meromorphic germs at an ordinary point using a fundamental analytic solution
matrix. Analytic transport along paths preserves differential and algebraic relations.
For finite algebraic subextensions of ℂ(z), path transport realizes every
Galois conjugate. Prove that scalar minimal orders for algebraic-coefficient
series agree over ℚ̄(z) and ℂ(z), and that at an algebraic point with a full
holomorphic solution basis, the convergent ℚ̄[[z−ξ]] solution space extends
by scalars to the complex analytic-germ space. Coefficient conjugation thus
transports this space and its evaluation kernel. (Singer, §1.3, Definition
1.3.2, Proposition 1.3.6, Theorem 1.3.9, Corollary 1.3.10 and the monodromy
construction preceding Definition 1.3.24, pp.10–14,18–19; B06, Lemma 2.3
and Theorem 2.5, pp.4–6.) *Needs:* §5.1 scalar equations and analytic local
solutions; §5.2 coefficient-field comparison; Mathlib fields, derivations,
matrix groups and algebraic closure; ReductiveGroups Layers 0 and 3. These Picard–Vessiot and analytic path-transport
constructions are targets here, distinct from Kähler differential rank.

**Checks.**

- For y′=y over ℂ(z), K=ℂ(z,e^z) has constants ℂ and G=G_m; analytic monodromy is trivial although G is nontrivial.
- For 2zy′=y, K=ℂ(z,√z), G has order two and G⁰ is trivial; its fixed field is all of K, a finite algebraic extension of the base.
- For y′=0, adjoining an independent constant would enlarge the constant field and is excluded by the Picard–Vessiot construction.
- At an ordinary algebraic point, algebraic initial data give algebraic Taylor coefficients; coefficient conjugation preserves the evaluation kernel without acting on arbitrary analytic functions.

**Identity-component orbit spanning.** Prove eFunction_identityOrbit_span:
for a nonzero E-function f and its minimal scalar equation L over ℂ(z) of
order n, the ℂ-span of G⁰·f in a Picard–Vessiot solution space is the whole
n-dimensional space. Construct the monic Wronskian equation of order m for
the orbit span. Its coefficients lie in K^(G⁰). Continue the resulting
relation along paths realizing all automorphisms of this finite Galois
extension; f is entire and returns to itself. Averaging these monic relations
gives an order-m equation over ℂ(z), so minimality forces m=n. Export the
same spanning statement for a vector E-function solution whose coordinates
are ℂ(z)-linearly independent, as used in desingularization.
(B06, Lemma 2.3, pp.4–5, and proof of Theorem 1.5, pp.8–9.)
*Needs:* picardVessiotFixedField, picardVessiotAnalyticComparison,
Wronskians and §5.2 entireness; no division at a general algebraic zero.

**Checks.**

- For exp z the nonzero G_m-orbit spans the one-dimensional solution space.
- For (z−1)e^z the orbit spans the scalar solution space, and every orbit element vanishes at 1.
- For the multivalued solution 1+√z, its minimal order is two, but the trivial identity component has a one-dimensional orbit span; entireness cannot be omitted from this descent argument.

Use `KaehlerDifferential`, `exists_isTranscendenceBasis`, `ringKrullDim`, `exists_integral_inj_algHom_of_fg`; `KaehlerDifferential`: `mvPolynomialBasis`, `isLocalizedModule`, `tensorKaehlerEquivOfFormallyEtale`; `Algebra.FormallyEtale.of_isSeparable`; `Algebra.IsAlgebraic.isSeparable_of_perfectField`; `Algebra.trdeg`; `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`; `MvPolynomial`: `ringKrullDim_of_isNoetherianRing`; `Submodule.span`; `Polynomial.coeToPowerSeries.ringHom`; `NumberField.house.exists_ne_zero_int_vec_house_le`.

### 5.5 Mahler systems and their values

Define IsMahlerFunction as follows. For integer q≥2 define IsMahlerFunction q f for a series with algebraic coefficients by Σi=0..n pᵢ(z)f(z^(qⁱ))=0 for nonzero polynomial data over ℚ̄. Equivalently f is a coordinate of F(z)=A(z)F(z^q), A∈GL_m(ℚ̄(z)). Use Mathlib’s `PowerSeries.expand r hr` for f(z^r), with hr:r≠0; its `expand_apply` identifies it with formal substitution by X^r. (AF17, §1, equation (1.1), p. 2; AF17, §1, p. 2.)

Its API includes: Sums of q-Mahler functions are q-Mahler; Products of q-Mahler functions are q-Mahler; f(z^q) is q-Mahler if f is; Polynomials with algebraic coefficients are q-Mahler; f is q-Mahler iff it is the first coordinate of a solution of F(z)=A(z)F(z^q) with A invertible over ℂ(z) (and algebraic entries).

**Checks.**

- Σ z^(2^n) is 2-Mahler.
- A series with f=(1 − z)f(z²) and algebraic coefficients is 2-Mahler.
- For q≥2, exp is not q-Mahler: the functions exp(z^(q^i)) with distinct exponents have no nontrivial polynomial-coefficient linear relation. A predicate allowing arbitrary power-series coefficient relations would fail this test.
- z is q-Mahler (z^q·z − z·z^q=0 is trivial; use p₀=z^q, p₁=−z).
- A constant series with transcendental value c is not a Mahler function in this algebraic-coefficient convention, although it solves the one-dimensional identity system A=1. The system equivalence must retain the algebraic coefficients of F and A and q≥2.

Define `IsMahlerRegularPoint` as follows. Define `IsMahlerRegularPoint q A α` for a square matrix A over ℂ(z) by q≥2, det A≠0, 0<|α|<1 and absence of poles of entries of both A and A⁻¹ at every α^(q^ℓ), ℓ≥0. Poles use reduced rational denominators. Singularities have no accumulation in the open unit disc. (AF17, §1, p. 2.)

Its API includes: Unfolding: q≥2, det A≠0, 0 < |α| < 1 and no α^(q^ℓ) is a zero of the denominator of an entry of A or A⁻¹; α regular implies α^q regular; For q≥2 and polynomial A with unit determinant every α in the punctured disc is regular.

**Checks.**

- For q≥2 and A=[[1, 0], [z, 1]] every 0 < |α| < 1 is regular.
- For q=2 and A=(1 − 2z)⁻¹, α=2^(−1/2) is not regular, since α²=1/2 is a pole of A; a definition testing only ℓ=0 would call it regular. For q=3 the same α is regular, since 2^(−3^ℓ/2)≠1/2 for every ℓ.
- For q≥2, the 0 × 0 system has determinant 1 and every point of the punctured disc is regular.
- The scalar zero matrix is not a regular system at 1/2, although all reduced entry denominators of A and its total inverse are 1. Testing denominators alone must not accept a singular matrix.
- For q=1 the identity matrix at 1/2 fails the q≥2 condition.

Every Mahler-system target below has q≥2 and an invertible matrix over ℚ̄(z).
All analytic targets start with a convergent germ: there is ρ>0 for
which each coefficient series is summable at every |z|<ρ. The formal predicate
alone does not stand for an analytic evaluation. Algebraic independence for
algebraic-coefficient germs over ℂ(z) is equivalent to absence of a nonzero
relation over ℚ̄[z], and their transcendence degrees over ℂ(z) and ℚ̄(z) agree.
(B08, Thm.3.3.1, p.13.)

**Meromorphic continuation and evaluation.** Construct mahlerMeromorphic q f
from a convergent q-Mahler germ. Given a system F(z)=A(z)F(z^q), set
A_ℓ(z)=A(z)A(z^q)⋯A(z^(q^(ℓ−1))). On each compact subdisc choose ℓ with
z^(q^ℓ) inside the initial convergence disc, and continue F by
A_ℓ(z)F(z^(q^ℓ)) as a meromorphic germ. Prove mahler_iterate_independent:
sufficiently deep iterates give the same germ, including across removable
singularities of the product. Prove exists_mahler_meromorphic, mahlerMeromorphic_spec and
the result is independent of the system and the
initial convergence radius, agrees with the Taylor germ, and uses Mathlib's
MeromorphicNFOn on the unit disc, with removable singularities filled and
value zero at poles. Values are asserted only under
AnalyticAt ℂ (mahlerMeromorphic q f) α, equivalently no pole in this normal
form. Prove mahlerMeromorphic_eq_tsum wherever the original Taylor terms
are summable and |α|<1; use Abel's theorem when α is on the Taylor circle
of convergence. Summability there excludes a meromorphic pole. Outside that
summability range the continuation, rather than tsum, defines the value.
(AF17, §1, p.2, meromorphic-disc convention and (1.2); iterated continuation
and the analytic identity theorem.) *Needs:* Mathlib meromorphic normal
forms, analytic power series, identity and Abel theorems; the system equivalence above.

**Checks.**

- For f(z)=1/(1−2z), q=2 and A(z)=(1−2z²)/(1−2z), the continued value at α=3/4 is −2. Taylor terms are (3/2)^m and are not summable.
- The same function has a pole at 1/2; its normal-form default value zero is excluded by the evaluation hypothesis.
- For g(z)=1−2z and A(z)=(1−2z)/(1−2z²), α=1/2 is a nonpole with value 0, but A⁻¹ has a pole there. Nonpole evaluation does not require regularity of this system.
- For the Fredholm germ, continuation agrees with its Taylor sum throughout |z|<1, and using ℓ or ℓ+1 gives the same value by F(z)=A(z)F(z²).

**Algebraic Mahler rationality.** Prove algebraic_mahler_rational: a q-Mahler
germ algebraic over ℚ̄(z) belongs to ℚ̄(z). The conclusion also holds for
meromorphic germs at zero satisfying such a relation: multiply by a power
of z to reduce to a power series. Record the equivalent version over ℂ(z)
by coefficient-field descent. The polynomial numerator and nonzero
denominator have algebraic coefficients. This supplies the functional
transcendence bridge used by the Fredholm example and by function-field
regularity. (Nishioka, Theorem 5.1.7; AF17, Lemma 2.2, p.10.)

**Checks.**

- Every algebraic-coefficient rational germ satisfies the conclusion, including 1/(1−2z).
- √(1−z) is algebraic and nonrational, so it cannot satisfy a q-Mahler relation for q≥2.
- z⁻¹ is covered by the meromorphic-germ version after multiplication by z; a restriction to holomorphic field elements would not suffice for regularity.

**Regularity of the generated function field.** Prove
mahler_function_field_regular: for convergent algebraic-coefficient F solving
an invertible rational Mahler system, ℚ̄(z) is algebraically closed in
L=ℚ̄(z)(F). The relative algebraic closure L′ is finite over ℚ̄(z): build
this finite-generation consequence for a finitely generated characteristic-zero
field extension. The inverse system makes L stable under z↦z^q. Hence all
iterates of any element of L′ stay in L′, are linearly dependent over ℚ̄(z),
and form a meromorphic Mahler germ. Algebraic Mahler rationality puts that
element in ℚ̄(z). In characteristic zero this gives geometric integrality
of the finitely generated function algebra. (AF17, Lemma 2.2, p.10.)
*Needs:* algebraic_mahler_rational, finite extension linear algebra, and the
finite-generation and geometric-integrality comparisons stated here.

**Checks.**

- For rational F the field L is ℚ̄(z), so the relative algebraic closure is the base field.
- With F=(Fredholm,1), regularity concerns every algebraic element of L, including rational quotients with poles at zero.
- ℚ̄(z)(√(1−z)) is not regular over ℚ̄(z); its relative algebraic closure has degree two and is excluded by Mahler rationality.

**Nishioka proof inputs: relation matrices and the auxiliary identity.** Build
mahler_orbit_relation_matrix for a convergent algebraic-coefficient system
and a regular algebraic α. For A_k as above, the polynomials over ℚ̄(z)
vanishing at (A_k(α),α^(q^k)) for all sufficiently large k form a proper
radical ideal I. Construct an invertible matrix φ over an algebraic closure
of ℚ̄(z) annihilating I, using Mathlib's
MvPolynomial.vanishingIdeal_zeroLocus_eq_radical and the nonvanishing of det A_k(α).
Build the needed analytic realization of its finitely many algebraic entries
off their finite branch/pole/zero set, choosing compatible branches along
sufficiently deep iterates. Prove the orbit-transport identity
P(φ(z)A_k(z),z^(q^k))=0 for P∈I.
Then prove mahler_auxiliary_relation_identity: for τ∈ℚ̄^n with τF(α)=0,
choose a sufficiently large k₀ and put ξ=α^(q^k₀) and
Θ_k(z)=A_k₀(α)φ(ξ)⁻¹φ(z)A_(k−k₀)(z), for k≥k₀.
The analytic germ τΘ_k₀(z)F(z) at ξ vanishes identically. Its proof constructs
auxiliary polynomials in the bounded-degree quotient by I, proves the
linear growth in the z-degree of that quotient's dimension, and combines
an analytic upper bound, orbit nonvanishing and the §0.3 Liouville lower
bound. These ideal, algebraic-germ realization, dimension-growth and auxiliary
estimates are owned here. (AF22, §2, Lemmas 2.2–2.8,2.11–2.13, steps
(AF),(UB),(NV),(LB), and Appendices A.1–A.2.)

**Checks.**

- For A=1 the orbit matrices are 1 and the relation ideal contains Y−1; φ=1 satisfies its equations.
- A singular α is excluded: an orbit matrix with zero determinant cannot provide the invertible relation matrix.
- The Fredholm system [[1,z],[0,1]] has det A_k=1 at every iterate; its functional nonrationality does not replace the auxiliary nonvanishing step.

**Nishioka specialization.** Prove `nishioka` for convergent algebraic-coefficient
F solving an invertible system over ℚ̄(z) and algebraic α regular for that
system with |α|<ρ: trdeg_ℚ̄ ℚ̄(F(α))=trdeg_ℚ̄(z) ℚ̄(z)(F).
Use the preceding auxiliary identity to lift linear value relations to
algebraic-function relations, then apply it to tensor monomial systems,
including the constant coordinate 1. Prove mahler_monomial_dimension_growth:
the span of monomials of degree at most d in a finite tuple generating a
field of transcendence degree t has dimension between c d^t and C d^t
for all large d, with c,C>0. Build this comparison using a transcendence
basis and finite module generation after denominator localization; it is
an explicit monomial-span comparison. Lifting gives the lower
transcendence-degree bound, invariant under the algebraic extension used
for φ. The reverse bound uses the finite-type fibre dimension interface
of §5.4. This proves the Nishioka input without first using the local
lifting theorem below. (AF17, Thm.1.1, p.3; AF22, §§2–4, Remark 4.2
and Appendix A.4.)

**Checks.**

- A rational tuple has functional and value transcendence degree zero.
- A tuple generating a field of transcendence degree t=0 has eventually bounded monomial-span dimension; the degree-one case has linear growth.
- For (Fredholm,1), functional transcendence gives t=1 and Nishioka gives transcendence of its value; nonrationality alone is insufficient.

**Generic relation-ideal specialization.** Prove relationIdeal_specialization:
for an algebraically closed characteristic-zero field k, a homogeneous prime
ideal P⊂k(z)[X₀,…,X_n] with geometrically integral quotient, and
J=P∩k[z,X₀,…,X_n], there is b∈k[z]∖{0} such that b(ξ)≠0 implies
that ev_ξ(J) is prime and has the same height as P. Include properness
of the fibre and preservation of homogeneous degree components. Build
this affine specialization theorem here by spreading geometric integrality
and generic flatness, then the dimension calculation from §5.4. The pinned
finite-type dimension theorems and native homogenization/localization supply
the dimension calculus; they do not supply geometric integrality or the
prime-fibre specialization. (AF17, Proposition 2.1 and (2.1)–(2.2), pp.8–9;
Stacks, Tags [0559](https://stacks.math.columbia.edu/tag/0559),
[0578](https://stacks.math.columbia.edu/tag/0578).)

**Checks.**

- J=(X₁−zX₀) specializes to the prime (X₁−ξX₀) of height one.
- The homogeneous prime (X₁²−(1+z)X₀²) has a quotient that is not geometrically integral over k(z); its fibres split, so generic primality requires the geometric hypothesis.
- J=(zX₁−X₀) retains height one even at ξ=0; a rank calculation from just one chosen coefficient matrix cannot substitute for the ideal statement.

**Local lifting and transport to regular points.** Prove
mahler_local_relation_lifting for convergent algebraic-coefficient germs
with regular generated function field and constant value transcendence
degree at every sufficiently small nonzero algebraic point. There is ρ′>0
such that every value relation of total degree d at 0<|β|<ρ′ lifts to a
functional relation over ℚ̄(z), regular at β, of the same degree d.
Apply relationIdeal_specialization to the homogenized relation ideal;
Nishioka supplies equal heights of the two prime ideals, so containment
becomes equality. Prove mahler_relation_transport: at a regular α,
transport the value relation to β=α^(q^ℓ) using A_ℓ(α), lift locally, and
pull back with A_ℓ(z)⁻¹ and z↦z^(q^ℓ). Substitution by an invertible linear
matrix preserves X-degree. Clear denominators regular at α and divide
by their nonzero value at α to recover the original relation exactly.
(AF17, Proposition 2.1, pp.8–9, and §2 local-to-global argument, pp.7–8.)
*Needs:* `nishioka`, mahler_function_field_regular, and the preceding ideal theorem.

**Checks.**

- For F=(1,z), the value relation X₁−αX₀ lifts to X₁−zX₀ and has degree one.
- For F=(1,z,z²), X₀X₂−X₁² lifts unchanged with degree two; transport preserves that degree.
- For g=1−2z at α=1/2 the original scalar matrix has singular inverse, so this transport theorem is inapplicable even though g(α)=0 exists.

**Linear and homogeneous lifting.** Prove mahler_polynomial_relation_basis:
the saturated module of polynomial relation vectors of algebraic-coefficient
germs has a polynomial basis whose evaluation has full row rank at every
algebraic point. Saturation follows because the series ring is a domain;
use the one-variable PID structure and primitive minors. Use the transported
local theorem and this basis to prove mahler_linear_relation, the equality
of linear value relations and evaluations of polynomial functional relations
at regular algebraic α. Rational relation vectors are evaluated only where
all entries are regular. Then prove mahler_homogeneous_lifting by applying
linear lifting to the degree-d monomial system (a symmetric tensor power of A).
It retains regularity and produces Q∈ℚ̄[z][X] homogeneous of exactly the
same degree d as P, with Q(z,F(z))=0 and Q(α,X)=P. Initial convergence
near zero suffices; values outside that disc use the continuation API.
(AF17, Lemma 3.2, Theorem 3.1, §3, pp.10–16; Thm.1.4 and Cor.1.5, pp.3–4.)

**Checks.**

- For F=(1,z), the relation module has basis (−z,1), with rank one after every evaluation.
- For F=(1,z,z²), the quadratic relation X₀X₂−X₁² is homogeneous of degree two both before and after lifting.
- The zero polynomial can be assigned any homogeneous degree; a nonzero degree-zero relation is impossible. Adding the constant coordinate 1 gives the inhomogeneous version without changing regularity.

**Removing system singularities at nonpole values.** Prove
mahler_remove_system_poles: for a convergent system over a number field
k containing α, with 0<|α|<1 and every coordinate a nonpole at α, embed it
in a larger system over k(z) whose coefficient matrix has no poles anywhere
on the forward orbit. Its first coordinates at α are λ_iF_i(α), with
λ_i∈k×. Build the convergent denominator product, finite jets at its zeros,
and the shifted-product normalization giving these algebraic multipliers.
Then prove mahler_regular_system_extension: if A already has no poles
on that orbit, enlarge by finitely many iterated coordinates so that α is
regular, retaining the original coordinates. These constructions remove
poles of A and then zeros of its determinant; neither assumes that the
original A⁻¹ is regular. (AF17, Lemmas 4.1–4.2, pp.16–20.)

**Checks.**

- For 1/(1−2z) at α=3/4, all-nonpole evaluation gives −2 even though the original Taylor series diverges.
- For g=1−2z at α=1/2 the zero value survives the extension, despite the original inverse-matrix pole.
- For a polynomial matrix with constant nonzero determinant such as the Fredholm matrix, the original point is already regular and no singularity removal is needed.

**Nonpole value descent.** Prove mahler_value_transcendental_or_mem_meromorphic:
for a convergent q-Mahler germ over a number field k containing algebraic α,
0<|α|<1 and no pole of the continued function at α, its continued value
is transcendental or belongs to k. More generally the ℚ̄-linear relation
space of finitely many such values is the ℚ̄-span of its k-linear relation
space. Assemble a common system over k and apply the preceding two
extensions, regular-point lifting and coefficient descent; polynomial
relation spaces descend to k by linear algebra on their k-coefficients.
Apply this to (f,1) for the scalar alternative.
Keep mahler_value_transcendental_or_mem as the summable-Taylor corollary,
using mahlerMeromorphic_eq_tsum to identify its value.
(AF17, Theorem 1.7 and Corollary 1.8, p.5.)

**Checks.**

- The meromorphic value of 1/(1−2z) at 3/4 is −2∈ℚ.
- The polynomial g=1−2z at 1/2 has value 0∈ℚ and is included without regularity of its original scalar system.
- A pole such as 1/(1−2z) at 1/2 is excluded; the normal-form zero there is not an arithmetic value.

**Fredholm functional and value transcendence.** Prove lacunary_not_rational
for F(z)=Σ_(n≥0)z^(2^n): no nonzero r and p∈ℂ[z] satisfy rF=p.
Coefficient comparison across arbitrarily long gaps proves this. The system
(F,1)^t=[[1,z],[0,1]](F(z²),1)^t gives the Mahler relation.
Use algebraic_mahler_rational to obtain transcendental_fredholm_function
over ℂ(z). The matrix and its inverse are polynomial with determinant one,
so every point in the punctured disc is regular. `nishioka` then gives
`transcendental_fredholm`: for algebraic α with 0<|α|<1,
Σ_(n≥0)α^(2^n) is transcendental. Identify that sum with the convergent
germ's value by its coefficients. (AF17, §1, p.2, classical example;
Nishioka, Theorem 5.1.7; AF17, Theorem 1.1, p.3.)

**Checks.**

- The Fredholm matrix [[1,z],[0,1]] and its inverse [[1,−z],[0,1]] have determinant one and no poles.
- At α=1/2 the value Σ2^(−2^n) is transcendental by the complete chain: nonrational → functionally transcendental → value transcendental.
- At α=0 the value is zero and the regular-point hypothesis fails; points on |α|=1 are outside the convergence and specialization domain.

Use `IsAlgebraic`, `RatFunc`, `AlgebraicIndependent`, `LaurentSeries`; `PowerSeries.expand`, `PowerSeries.expand_apply`, `PowerSeries.coeff_expand`; `Polynomial.coeToPowerSeries.ringHom`; `RatFunc.denom`; `PowerSeries.coeff_mul`.

### 5.6 Modular values and Ax–Schanuel

The arithmetic modular-values branch uses the following chain, built here on
Mathlib's normalized Eisenstein series. The functional Ax–Schanuel branch is
independent of this chain.

**Ramanujan equations and coefficient bounds.** Define modularQSeries Φ(q)
=(q,E₂(q),E₄(q),E₆(q)) on |q|<1 by the q-expansions with constant term 1
and coefficients −24σ₁,240σ₃,−504σ₅. Prove modularQSeries_eq, equality with the library
series under q=exp(2πiτ). Consume Mathlib’s
`Derivative.normalizedDerivOfComplex_E₂`,
`Derivative.normalizedDerivOfComplex_E₄` and
`Derivative.normalizedDerivOfComplex_E₆` in
Mathlib.NumberTheory.ModularForms.RamanujanFormula. Prove ramanujanQEquations
by transporting these identities with the chain rule:
θE₂=(E₂²−E₄)/12, θE₄=(E₂E₄−E₆)/3,
θE₆=(E₂E₆−E₄²)/2, θ=q d/dq. Prove integrality and polynomial
coefficient growth from σ_j(m)≤m^(j+1); derive coefficient bounds for
q^a E₂^b E₄^c E₆^e with a+b+c+e≤d on each closed disc of radius <1.
For q≠0, the derivative of q=exp(2πiτ) gives
(2πi)⁻¹d/dτ=q d/dq; use analyticity and continuity to extend the transported
identities to q=0. This q-coordinate and convolution bridge is owned here;
modular transformation laws and the three differential identities are supplied
by Mathlib/ModularForms. (Ramanujan, *On certain
arithmetical functions*, §1 (1.1)–(1.3); Fonseca §1 equations (R), §3.3
Lemma 3.19 and its proof, pp.1,17.)

**Checks.**

- The first coefficients are E₂=1−24q+…, E₄=1+240q+…, E₆=1−504q+….
- Each Ramanujan equation has zero constant term; the first equation has coefficient −24 at q, including its denominator 12.
- The derivative with respect to τ is 2πi θ, so an equation using d/dτ without this factor is excluded.

**D-property and the modular zero estimate.** Build ramanujanDProperty for
w=x₀∂₀+(x₁²−x₂)∂₁/12+(x₁x₂−x₃)∂₂/3+(x₁x₃−x₂²)∂₃/2
and Φ. Prove the functional algebraic independence via Mahler's j-equation,
then classify w-invariant irreducible subvarieties through (0,1,1,1): each
proper one lies in x₀=0 or x₂³−x₃²=0. Polynomial ideal stability and
Bézout/dimension arguments are targets here, using Mathlib ideals and the
finite-type dimension supplier; no arithmetic specialization follows merely
from functional independence. Define the D-property as a uniform bound c
on the order along Φ of a nonzero polynomial vanishing on each invariant
proper irreducible subvariety. Build the cycle-intersection proof of the
zero lemma, then there is C>0 such that every
nonzero P∈ℂ[x₀,…,x₃] has ord₀(P∘Φ)≤C(deg P)^4. Nonzero constants
have order 0. (Fonseca §3.1 Theorem 3.9, §3.2 Proposition 3.13,
Theorem 3.17 and Corollary 3.18, pp.10–16; Nesterenko–Philippon,
Chapter 3, §§2–3.) *Needs:* ramanujanQEquations, Mathlib analytic
orders, ideals and dimension; the invariant-ideal and cycle estimates above.

**Checks.**

- x₀∘Φ=q has order 1.
- (x₂³−x₃²)∘Φ=1728q+… has order 1, giving the D-property test on the discriminant locus.
- A nonzero constant has degree and order 0, while P=0 is excluded because its order is infinite.

**Controlled auxiliary polynomials and independence.** Prove
modularAuxiliaryPolynomial: for all large d there is nonzero integral P_d
with deg P_d≤d, log coefficient sup norm ≤C d log d and
c d^4≤ord₀(P_d∘Φ)≤C' d^4, with c>0. Impose vanishing of
M=⌊N/2⌋ initial coefficients on N=binom(d+4,4) unknown coefficients.
Then N−M≥N/2 and M/(N−M)≤1, while M≥d^4/48−1.
For all large d, M≥d^4/96; choose c=1/96 and increase the large-d threshold.
For matrix entries bounded by B≥1, the convolution bound at indices <M=O(d^4)
gives log B≤C₁d log d: each of at most d Eisenstein factors has coefficient
O(M^6), and the number of convolution terms is at most (M+1)^d.
Apply the §0.3 integer Siegel estimate `exists_ne_zero_int_vec_abs_le_of_house_le`
over ℚ in it gives ‖v‖∞≤(3NB)^(M/(N−M)), which is at
most 2(2NB)^(M/(N−M)) because M/(N−M)≤1, hence
log‖v‖∞≤log 2+log(2NB)=O(d log d).
The nonzero integral kernel vector gives P_d and modularZeroEstimate gives
its upper order bound.
Prove modularValueDerivativeSelection: for fixed 0<|z|<1 one can choose
k_d=O(d log d) with −αm_d≤log|(P_d∘Φ)^(k_d)(z)|≤−βm_d,
α>β>0 and m_d=ord₀(P_d∘Φ). Its proof uses integral nonzero initial
coefficients, Schwarz/Cauchy interpolation and the explicit parameter estimates
of Nesterenko–Philippon Chapter 3 Lemma 3.3. Define the integral operator
w^[k]=12^k w(w−1)…(w−k+1), prove its coefficients integral and
Q_d=w^[k_d]P_d has degree at most d+k_d=O(d log d). Iterating the
quadratic vector field adds at most O(k_d log(d+k_d)+k_d log k_d) to the
logarithmic coefficient bound, giving log sup norm O(d(log d)^2).
Since Q_d∘Φ=(12q)^k_d (P_d∘Φ)^(k_d), the added term
k_d log|12z| is O(d log d), of either sign, and is absorbed in positive
constants in −a d^4≤log|Q_d(Φ(z))|≤−b d^4. Prove
modularValueIndependenceCriterion, the r=4 case of Philippon's
polynomial-sequence criterion, with degree O(d log d), logarithmic coefficient
height O(d(log d)^2), and −a d^4≤log|Q_d(Φ(z))|≤−b d^4, a>b>0.
These satisfy the hypotheses of Fonseca Theorem 2.8 with r=4,
yielding trdeg_ℚ ℚ(Φ(z))≥3. (Fonseca §2.2 Theorem 2.8, §3.3 Lemmas
3.19–3.22, pp.5,17–18; Nesterenko–Philippon Chapter 3 Lemma 3.3;
Philippon, *Critères pour l'indépendance algébrique*, Theorem 1, pp.5–52.)
*Needs:* coefficient bounds, modularZeroEstimate, the §0.3 integer Siegel
estimate, §1.3 polynomial heights, the shared complex interpolation engine.

**Checks.**

- With N=binom(d+4,4) and M=⌊N/2⌋, N−M≥N/2 and M/(N−M)≤1; merely M<N does not bound the Siegel exponent.
- For d=2, N=15 and M=7 give nullity at least 8 and exponent 7/8. For d≥4 the bound M≥d^4/96 holds, including the floor error.
- The near-square choice M=⌊d^4/24⌋ has M/(N−M) asymptotic to d/10 and yields only O(d² log d) from this coefficient estimate.
- For k=2, w^[2]=144w(w−1); this is a falling factorial in w, not 144w².
- At a nonzero z with |12z|>1 the transfer increases the logarithmic absolute value; the O(d log d) error still has lower order than d^4.
- At τ=i the final theorem, E₂(i)=3/π and E₆(i)=0 yield algebraic independence of π and exp π. The nonzero condition excludes q=0, where Φ(0)=(0,1,1,1) is algebraic.

Prove `nesterenko`, Nesterenko's theorem: for τ in the upper half-plane and q=exp(2πiτ), at least three of q,E₂(τ),E₄(τ),E₆(τ) are algebraically independent over ℚ. Use constant term 1 and coefficients −24σ₁,240σ₃,−504σ₅ respectively. *Needs:* the preceding modular-values chain. (Waldschmidt, periods, §3, the unnumbered Nesterenko statement after (18), p. 443.)

Prove eisenstein_values_at_i: at τ=i, E₂(i)=3/π, E₆(i)=0 and q(i)=exp(−2π). (Waldschmidt, periods, §3, specialization following (18), p. 444.)

Prove `algebraicIndependent_pi_exp_pi`: π and exp π are algebraically independent over ℚ. (Waldschmidt, periods, §3, Thm. 17, p. 443.)

**The ordinary algebraic de Rham differential.** For a commutative ring A and a
commutative A-algebra B, write Ωʳ for Mathlib's `exteriorPower B r (KaehlerDifferential A B)`.
Construct the A-linear maps dᵣ : Ωʳ→Ωʳ⁺¹ with dᵣ(a·db₁∧⋯∧dbᵣ)=da∧db₁∧⋯∧dbᵣ
for a,b₁,…,bᵣ∈B, where d₀ is `KaehlerDifferential.D` A B under
exteriorPower.zeroEquiv and exteriorPower.oneEquiv. Prove that these elementary
values determine dᵣ, that dᵣ₊₁∘dᵣ=0, and the graded Leibniz rule
d(ω∧η)=dω∧η+(−1)ʳω∧dη for ω of degree r. In particular d(a)=da, d(db)=0 and
d(a db)=da∧db. The exterior power is strictly alternating, which matters in
characteristic two. Ax's argument below uses A=C and B=F for characteristic-zero
fields C⊆F; the construction itself needs no field or characteristic hypothesis.
(Stacks, Tag [0FKF](https://stacks.math.columbia.edu/tag/0FKF), construction
and equation [0FKG](https://stacks.math.columbia.edu/tag/0FKG);
Kirby §3.3, pp.30–31.)

**Checks.**

- Under the native degree-zero and degree-one equivalences, d₀(1)=0 and d₀(t)=dt for t∈C(t), with dt≠0. The scalar t does not retain degree zero.
- On C(t,u), d₁(t du)=dt∧du=−d₁(u dt)≠0. For degree-one ω the graded Leibniz rule has the minus sign: d(ωη)=dω·η−ω·dη.
- d is C-linear. On C(t), d₀(t·1)=dt≠t·d₀(1)=0, so F-linearity fails already in degree zero.
- Over 𝔽₂[t,u], dt∧dt=0 while dt∧du≠0; antisymmetry alone cannot replace strict alternation in characteristic two.

*Needs:* Mathlib's Kähler differentials, exterior powers and their degree-zero
and degree-one equivalences.

**Algebraic Cartan and Lie-derivative adapter.** Use the native contraction
i_D by Derivation.liftKaehlerDifferential D, of degree −1. Prove
algebraicCartanDegreeShift: the differential d raises and i_D lowers degree,
and L_D=i_Dd+di_D preserves it, with i_D=0 on degree zero. Define
lieDerivativeOneForm D as the unique C-linear operator supplied by
exists_lieDerivativeOneForm, with
L_D(a db)=D(a)db+a d(Db). Prove lieDerivativeOneForm_eq_cartan: after the
native degree-one equivalence, this operator is i_D²∘d₁+d₀∘i_D¹, where d is the
differential of the preceding paragraph and the superscript on i_D denotes its
source degree. Use the elementary-form laws of d in that comparison. Its API proves lieDerivativeOneForm_smul_D,
lieDerivativeOneForm_smul (L_D(aω)=D(a)ω+aL_Dω), and
lieDerivativeOneForm_evaluate:
(L_Dω)(D′)=D(ω(D′))−ω([D,D′]). Prove closedness of dy/y−dx for y≠0
using the differential d and d(y⁻¹)=−y⁻²dy.
(Kirby §3.3, Lemma 3.2 and Lemma 3.3, pp.30–31.)

**Checks.**

- The generator-defined Lie derivative agrees with Cartan’s formula i_D∘d+d∘i_D on degree one; on C(t) with D(t)=1 both send t dt to dt.
- D=0 gives L_Dω=0 for every ω.
- On C(t) with D(t)=1, L_D(t dt)=dt≠tL_D(dt)=0, excluding F-linearity.
- For D(t)=t, L_D(t dt)=2t dt; both differentiated factors contribute.
- For D(t)=1 and D′(t)=t, D(D′t)=[D,D′]t=1, so (L_D dt)(D′)=1−1=0.

*Needs:* the preceding ordinary de Rham differential, Mathlib contraction,
Kähler universality and derivation bracket.

For a characteristic-zero field F with a family of derivations Dⱼ and
C=⋂ker Dⱼ, suppose yᵢ≠0 and Dⱼxᵢ=Dⱼyᵢ/yᵢ. Set
ωᵢ=dyᵢ/yᵢ−dxᵢ∈Ω_F/C. F-linear dependence implies C-linear dependence:
apply the preceding Lie derivative to a minimal relation normalized to have
one coefficient 1. Closedness and evaluation on Dⱼ make L_Dⱼωᵢ=0;
minimality then forces every coefficient into C.
(Kirby, §3.3, Proposition 3.7, Step 1, pp.35–36.)

The following bounded algebraic development is owned here for
G=Gₐⁿ×Gₘⁿ. Use ReductiveGroups Layers 0 and 3 for affine group schemes
and closed subgroups, and Layer 4 for the diagonalizable anti-equivalence
and character lattices. All forms use Mathlib's Kähler modules on the
coordinate rings and function fields; ordinary exterior differentiation
uses the preceding ordinary de Rham differential. No semiabelian generalization is included.

**Algebraic closure of common constants.** Build axConstantFieldClosure.
Extend each Dⱼ uniquely from F to an algebraic closure F̄. For a separable
minimal polynomial p of a over F the extension satisfies
Dⱼa=−(Dⱼ applied to the coefficients of p)(a)/p′(a).
The common constants in F̄ are precisely C̄, the elements algebraic over C,
and C̄ is algebraically closed. Indeed, for a common constant a, differentiating
its monic minimal polynomial over F gives a polynomial of smaller degree
vanishing at a, so every coefficient belongs to C. Conversely, algebraic
elements over C are constants by separability. In particular F∩C̄=C.
Prove the native comparison F̄⊗_F Ω_F/C≃Ω_F̄/C̄, preserving da,
logarithmic differentials and constant-coefficient relations. Construct it
through the separable algebraic tower comparisons; Mathlib's
KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale supplies the
formally étale comparison. The extension and comparison for arbitrary
algebraic towers, including their finite-subextension compatibility, belong
here. Rational independence of x modulo C is equivalent to independence
of its image modulo C̄, since rational sums of x remain in F.
Prove that trdeg_C C(x,y)=trdeg_C̄ C̄(x,y) and that every finite derivative
submatrix has unchanged rank after extending F to F̄. Thus the algebraically
closed-constant argument descends to the stated F and C.
(Kirby, §3.2, Proposition 3.5 and §3.3, Theorem 3.8, pp.33,37–38;
Stacks, Tag [090W](https://stacks.math.columbia.edu/tag/090W), finite
separable extensions and formal étaleness; the minimal-polynomial
calculation above supplies the common-constant adapter.)

**Checks.**

- For F=ℚ(t), D(t)=1, the original constants are ℚ and the extended constants are ℚ̄; the adapter does not keep the original constant field unchanged.
- A rational sum of original xᵢ lying in C̄ lies in F∩C̄=C; independence modulo constants therefore survives this extension.
- With no derivations, C=F and C̄=F̄; independence modulo C is impossible for a nonempty tuple, while the empty tuple has rank and transcendence degree zero.
- The affine conic u²+v²+1=0 over ℚ is nonempty and has no ℚ-point; over ℚ̄ it has a point. Nonemptiness alone cannot justify the constant translation over an arbitrary C.

*Needs:* Mathlib algebraic closures, minimal polynomials, derivations and
Kähler tower maps; the separable extension and descent adapters above.

**Generated subgroups and vanishing invariant forms.** Build
axGeneratedSubgroupForms over an algebraically closed characteristic-zero
field C. For an irreducible reduced closed subvariety V⊆G through the
identity, the image of a finite product of V·V⁻¹ is a connected reduced
closed algebraic subgroup H_G, the smallest closed subgroup containing V.
The product-image equality holds on points over every algebraically closed
extension of C and determines the reduced subgroup structure.
Prove finite-product stabilization, not just existence of the intersection
of closed subgroups. If an invariant regular one-form η on G pulls back
to zero at the generic point of V, it pulls back to zero on H_G.
Vanishing on V is used on its dense smooth open; no torsion-freeness
of the Kähler module of a singular V is assumed. Use
m*η=pr₁*η+pr₂*η and inv*η=−η, and injectivity of pullback on generic
Kähler differentials under dominant separable maps to pass from a
surjective product map to H_G. Include the generic-point comparison:
for C⊆E⊆F of characteristic zero with E finitely generated over C,
Ω_E/C⊗_E F→Ω_F/C is injective; regular forms on an integral smooth
variety inject into forms at its generic point. These are the maps used
to turn a relation in Ω_F/C into vanishing on the algebraic locus.

Apply this to the locus of (x,y), translated by a C-point γ=(a,b),
with (x,y)↦(x−a,y/b), and
η=Σcᵢ(dYᵢ/Yᵢ−dXᵢ), where 0≠c∈Cⁿ. Nullstellensatz supplies γ;
translation preserves η. The locus is integral over the algebraically
closed C; it has a dense smooth open, which suffices for the generic
comparison. The product and translation identities are proved on the
native coordinate-ring Kähler modules and agree with evaluation in Ω_F/C.
(Kirby, §3.1, Lemma 3.1 and §3.3, Proposition 3.7, Step 2,
pp.29,36; Chevalley indecomposability as used there;
Stacks, Tag [00FV](https://stacks.math.columbia.edu/tag/00FV),
Nullstellensatz; Kirby, Theorem 3.8, pp.37–38, generic differential comparison.)

**Checks.**

- V={identity} generates the trivial subgroup, and every positive-degree form restricts to zero there.
- In Gₐ², the parabola V={(t,t²)} through zero generates all of Gₐ²: the target is the subgroup generated by V, not V itself.
- In Gₘ², V={(t,t²):t≠0} generates that same subtorus; 2dY₁/Y₁−dY₂/Y₂ vanishes on it.
- For a constant translation (a,b), d(Xᵢ−a)=dXᵢ and d(Yᵢ/bᵢ)/(Yᵢ/bᵢ)=dYᵢ/Yᵢ; bᵢ≠0 is required.

*Needs:* ReductiveGroups Layers 0 and 3; §5.4 differential rank and
separable generic comparisons; finite-product and form-transport targets above.

**Additive and torus separation.** Build axAdditiveTorusSeparation:
over an algebraically closed characteristic-zero C, every reduced closed
subgroup H_G⊆Gₐⁿ×Gₘⁿ is J×H, where J is a C-linear vector subgroup
and H is a closed subgroup of Gₘⁿ. Prove the required vector-subgroup
and quotient classification, closedness of the projection images, and
triviality of regular group homomorphisms from a diagonalizable group
to a vector group. Apply the common-quotient argument: divide each
projection by the kernel of the other; the common quotient is both a
vector group and diagonalizable, hence trivial. Torus subgroup and
quotient descriptions consume the supplied diagonalizable anti-equivalence.
For η above, its zero pullback to J×H implies that
ν=ΣcᵢdYᵢ/Yᵢ pulls back to zero on H, by restriction to {0}×H.
Since c≠0 and the logarithmic coordinate forms are a basis on Gₘⁿ,
H is proper. This uses the native pullback and restriction maps of the
preceding target; the assertion concerns forms on H, not just evaluation
at its constant points.
(Kirby, §3.3, Lemma 3.6 and Proposition 3.7, Step 3, pp.35–37;
ReductiveGroups Layer 4 / diagonalizable groups and tori.)

**Checks.**

- Gₐⁿ×{1} and {0}×Gₘⁿ split with one trivial factor; a proper additive factor alone does not make the torus factor proper.
- A regular homomorphism Gₘ→Gₐ is zero; the set-theoretic or analytic logarithm cannot supply a subgroup graph in this statement.
- In characteristic p the subgroup {(u,uᵖ):u∈Gₐ}⊆Gₐ² need not be a linear subspace; the vector classification requires characteristic zero.
- For c≠0, ν is nonzero on the whole torus even though evaluation at every C-point in Ω_C/C is zero; pointwise constant evaluation cannot test its restriction as a regular form.

*Needs:* the preceding generated-subgroup target; ReductiveGroups Layers
0,3,4, with the vector classification and separation proved here.

**Integral characters and the exponential differential equations.** Build
axTorusCharacterRelation. For a proper closed subgroup H⊊Gₘⁿ over
an algebraically closed characteristic-zero C, extract 0≠z∈ℤⁿ with
χ_z|H=1, where χ_z(Y)=∏Yᵢ^zᵢ. The character restriction map
ℤⁿ→X*(H) is surjective with nonzero kernel, by the supplied
diagonalizable anti-equivalence. For the constant coset y∈bH(F) obtained
above, χ_z(y)=χ_z(b)∈Cˣ. Prove the native Kähler and derivation rules
for every integral z, including negative exponents:
dχ_z/χ_z=ΣzᵢdYᵢ/Yᵢ and Dⱼχ_z(y)/χ_z(y)=ΣzᵢDⱼyᵢ/yᵢ.
The exponential equations then give Dⱼ(Σzᵢxᵢ)=0 for every j,
so Σzᵢxᵢ∈C. The differential adapter itself accepts any z and any
nonzero constant character value; properness supplies z≠0.
(Kirby, §3.3, Proposition 3.7, Steps 3–4, pp.37;
ReductiveGroups Layer 4 / character lattices and the diagonalizable anti-equivalence.)

**Checks.**

- On H={(u,u²)}, z=(2,−1) gives χ_z=1 and 2x₁−x₂∈C; the negative exponent contributes with its sign.
- On H=μ₂⊆Gₘ, z=2 annihilates H and z=1 does not; an annihilating character need not be primitive for a disconnected subgroup.
- For H=Gₘⁿ, the restriction map has zero kernel; properness is necessary to obtain nonzero z.
- Replacing χ_z(y)=a∈Cˣ by an arbitrary a∈Fˣ does not give Dⱼχ_z(y)=0; constancy is an essential hypothesis.

*Needs:* the preceding separation and form comparisons; ReductiveGroups
Layer 4; native integer powers, derivations and the common-constant hypothesis.

**Constant relations give integral relations.** Prove axIntegerRelation
for the original characteristic-zero F and arbitrary common constant
field C: a relation Σcᵢωᵢ=0 with 0≠c∈Cⁿ gives 0≠z∈ℤⁿ with
Σzᵢxᵢ∈C. Apply axConstantFieldClosure, then the generated-subgroup,
separation and character targets over C̄, and descend the rational sum
by F∩C̄=C. The coefficients c are allowed to be irrational;
z comes from the torus character lattice.
(Kirby, §3.3, Proposition 3.7, pp.35–37, specialized to Gₘⁿ.)

**Checks.**

- For n=1 and x,y∈C with y≠0, ω=0 and z=1 supplies the integral relation.
- Coefficients (1,√2) over C containing ℚ(√2) cannot be converted into an integral tuple by clearing rational denominators; the character extraction is required.
- For n=0 there is no nonzero coefficient relation and no nonzero integer tuple; the implication has an unsatisfied premise.

*Needs:* axConstantFieldClosure, axGeneratedSubgroupForms,
axAdditiveTorusSeparation and axTorusCharacterRelation.

If additionally xᵢ are ℚ-independent modulo C, then trdeg_C C(x,y)≥n+rank(Dⱼxᵢ). For one derivation and some D xᵢ≠0 this is ≥n+1. The arbitrary-constant-field theorem is axSchanuelGeneralConstants, with representative signature `ax_schanuel`. (Kirby, §1.1, Thm. 1.1, p. 2; Kirby, §3.3, Thm. 3.8, p. 37.)

For an arbitrary derivation family, its Jacobian rank is the maximum of
the finite-submatrix ranks, bounded by n. Choose a finite subfamily attaining
this rank for the dimension calculation; the common-constant field and
the dependence argument still use the entire family. The representative
Lean signatures use a finite family.

*Needs:* §5.4 differential rank, the preceding Lie-derivative dependence
argument and axIntegerRelation.

For multivariate formal series fᵢ∈ℂ[[t₁,…,t_m]] ℚ-independent modulo ℂ, trdeg_ℂ ℂ(f,exp f)≥n+rank J(f); `ax_schanuel_powerSeries` states the case of one variable, where f(0)=0 and rank J(f)=1. Define exp with the scalar constant factor and the formal exponential of the zero-constant part. The general target axSchanuelMultivariateSeries includes the constant-field identification; the one-variable zero-constant case with n≥1 gives ≥n+1. (BT, §1.2, Thm. 1.2.5, p. 4.)

Under those hypotheses, trdeg_ℂ ℂ(f)+trdeg_ℂ ℂ(exp f)≥n+rank J(f). (BT, §1.2, Corollary 1.2.6, p. 4.)

If also trdeg_ℂ ℂ(f)=rank J(f), then the exponentials are algebraically independent over ℂ; `ax_lindemann_weierstrass` states the case of one variable. (BT, §1.2, Corollary 1.2.7, p. 4; BT, §1.2, Corollary 1.2.15, p. 6.)

Use `EisensteinSeries`: `E2`, `E2_slash_action`, `D2_S`; `ModularForm`: `E₄`, `E₆`; `Function.Periodic.qParam`; `AlgebraicIndependent`, `KaehlerDifferential`, `Derivation`; `KaehlerDifferential.D`; `Algebra.trdeg`; `Matrix.rank`; `PowerSeries`: `exp`, `subst`.

### 5.7 Conditional independence of logarithms

The conditional consequences of Schanuel's conjecture are those of §3.8: `SchanuelConjecture.algebraicIndependent_exp_one_pi` makes e and π algebraically independent over ℚ, and `SchanuelConjecture.algebraicIndependent_of_mem_algebraicLogs` makes every ℚ-linearly independent tuple of algebraic logarithms algebraically independent over ℚ. Each takes the conjecture as an explicit hypothesis, and this section does not restate them. (BT, §1.2, p. 3; Waldschmidt, periods, §7.1, p. 455.)

The conjecture on algebraic independence of logarithms asserts that every finite tuple λ with every exp λᵢ algebraic that is linearly independent over ℚ is algebraically independent over ℚ. It is the conclusion of the second theorem of §3.8, so Schanuel's conjecture implies it; it is never assumed. Its case n=1 holds unconditionally, since a nonzero element of 𝓛 is transcendental (§3.2). For n=2 it asserts the algebraic independence of ℓ₁ and ℓ₂, which is open, while the transcendence of ℓ₁/ℓ₂ for ℚ-independent ℓ₁,ℓ₂∈𝓛 holds unconditionally by the Gelfond–Schneider theorem of §3.3. (Waldschmidt, periods, §7.1, p. 455; W00, §1.1, Thm. 1.4, p. 3.)

**Checks.**

- A nonzero ℓ with e^ℓ algebraic is transcendental (Hermite–Lindemann), unconditionally: this is the case n=1.
- log 2 and log 4 are algebraically dependent, so ℚ-linear independence cannot be dropped.
- The conjecture implies that log 2 and log 3 are algebraically independent.

*Needs:* §3.2; §3.3; §3.8.

Use `Algebra.trdeg`; `AlgebraicIndependent`; `Complex.exp`.

### 5.8 Galochkin's condition forces regular singularities with rational exponents

Let T≠0 and M be a polynomial and an n×n polynomial matrix with coefficients in ℚ̄ (hence in a number field K⊂ℂ) such that GalochkinCondition T M holds (§5.3), and put G=M/T. Then for every ξ∈ℙ¹(ℂ), with local parameter t=z−ξ (t=1/z at ξ=∞), the system y′=Gy is regular singular at ξ: some P∈GL_n(ℂ(z)) transforms it by y=Pw into a system dw/dt=Hw whose matrix H has at most a simple pole at t=0. For every such P the exponents at ξ, the eigenvalues of the residue of H at t=0, are rational numbers. Hence the local monodromy at ξ, the continuation of the solutions on a punctured disc at ξ once around ξ, is quasi-unipotent: its eigenvalues are roots of unity. For a scalar equation Σ_(i≤n)pᵢy^(i)=0 over ℚ̄[z] with p_n≠0 whose companion system satisfies the condition, this gives Fuchs's criterion ord_ξ(p_n)−ord_ξ(pᵢ)≤n−i whenever pᵢ≠0, at every finite ξ, the same criterion in the parameter 1/z at ∞, and rational roots of every indicial polynomial.

Prove the Bombieri–André theorem in the following form. Let K⊂ℂ be a number field containing the coefficients of T and M, and suppose GalochkinCondition T M. For a finite place v of K above the rational prime p, let `|·|_v` be the Gauss norm on `K_v(z)` with `|p|_v=1/p`, and let `R_v=min(1, liminf_m |P_m/T^m|_v^(−1/m))` be the generic radius of convergence of the system at v. Then Bombieri's condition holds: the sum over the finite places v of ([K_v:ℚ_p]/[K:ℚ])·log(1/R_v) is finite (the Bombieri–André theorem, DGS94, Theorem VII.2.1, with Galochkin's condition at VII.2.(2.3), p. 227, and Bombieri's at VII.2.(2.1), p. 226: the locators CDT gives where it applies the theorem in the proof of Theorem 7.3.3, p. 691). Consequently there is a set S of rational primes with `Σ_(p∈S) log p/p<∞` such that, for every rational prime p∉S and every prime 𝔭 of 𝒪_K above p, T and M have 𝔭-integral coefficients, T is nonzero modulo 𝔭, and the reduction of the system modulo 𝔭 has nilpotent p-curvature (PCurvature §§1.1, 1.5).

For the consequence, take a place v above p at which T and M are integral and `|T|_v=1`, and put `G_m=m!·P_m/T^m`, so that `y^(m)=G_m y`. These matrices are v-integral, the p-curvature of the reduction of the connection d/dz−M/T is the reduction of `−G_p`, and `G_(pk)` reduces to `G_p^k` (PCurvature §1.4 for the dual connection, and §1.3). If the p-curvature is not nilpotent, then |G_(pk)|_v=1 for every k, so log(1/R_v)≥lim_k log|(pk)!|_v^(−1)/(pk)=log p/(p−1), and v contributes at least log p/((p−1)[K:ℚ]) to Bombieri's sum. Hence the rational primes below such places satisfy Σ log p/(p−1)<∞; the finitely many primes below a place where T or M is not integral or |T|_v<1 are added to S.

Prove Katz's local monodromy theorem in the following form. Let K⊂ℂ be a number field and G an n×n matrix over K(z), and suppose that for every rational prime p outside a set of Dirichlet density zero and every prime 𝔭 of 𝒪_K above p, the reduction of y′=Gy modulo 𝔭 is defined (the entries of G are quotients of polynomials over 𝒪_K with denominators nonzero modulo 𝔭) and has nilpotent p-curvature. Then every ξ∈ℙ¹(ℂ) is a regular singular point of the system, and at every ξ the residue of every simple-pole form given by some P∈GL_n(ℚ̄(z)) has rational eigenvalues (Katz 1970, Theorem 13.0, p. 225, and its proof, pp. 225–228, there under nilpotence at every prime not invertible on the base, (9.1), p. 209). Katz's proof uses the primes twice, and a set of density one serves both times. At an irregular point, Turrittin's theorem (Katz 1970, Theorem 11.10, p. 218, proved there from the cyclic case, Theorem 11.9, pp. 214–215) gives, after a ramification t^a=z−ξ (t^a=1/z at ∞), a basis in which ∇(t·d/dt) has matrix t^(−ν)(B+O(t)) with ν≥1 and B not nilpotent; the hypothesis makes B nilpotent modulo the primes above infinitely many p, so its characteristic polynomial is X^n, a contradiction (p. 226). At a regular singular point it makes every eigenvalue d of the residue lie in the prime field modulo every prime above every p outside the exceptional set (pp. 227–228); all but finitely many of these p then split completely in the Galois closure L of ℚ(d), the primes that split completely in L have Dirichlet density 1/[L:ℚ] (Tau Ceti `NumberField.Chebotarev.hasDirichletDensity_splitCompletely`), and so L=ℚ.

The theorem follows. The set S above has Dirichlet density zero, since Σ_(p∈S) 1/p converges (Tau Ceti `NumberField.Set.hasDirichletDensity_zero_of_summable`), so Katz's theorem applies to G=M/T. A system with at most a simple pole at ξ and residue R has local monodromy with eigenvalues exp(2πiλ), λ running over the eigenvalues of R: a shearing moves these eigenvalues by integers into one set of representatives of ℂ/ℤ, giving a residue R′, and ComplexComparisonPartII §C5.6, applied to the connection with residue −R′, makes the monodromy conjugate to exp(2πiR′). Hence the rational exponents of a simple-pole form over ℚ̄(z) make the local monodromy quasi-unipotent, and for every P∈GL_n(ℂ(z)) giving a simple pole each residue eigenvalue μ has exp(2πiμ) a root of unity, so μ is rational. For the scalar equation, Fuchs's theorem (Katz 1970, Theorem 11.9, pp. 214–215), with the cyclic vector y, turns regular singularity into the criterion, and the indicial polynomial is the characteristic polynomial of the residue in the basis y, ϑy, …, ϑ^(n−1)y with ϑ=t·d/dt. (CDT, proof of Theorem 7.3.3, pp. 690–691, applies this composite.)

**Checks.**

- T=1−z, M=1 satisfies the condition (§5.3). In t=z−1 the system is dy/dt=−y/t, with residue −1 at z=1; in t=1/z it is dy/dt=y/(t(1−t)), with residue 1 at ∞. The solutions c/(1−z) are single-valued, so the monodromy is trivial.
- T=2z, M=1 has P_m=2^m·binom(1/2, m)=(−1)^(m−1)·C_(m−1)/2^(m−1), with C_k the Catalan numbers (m=1, 2, 3, 4 give 1, −1/2, 1/2, −5/8), so the condition holds with q_s=2^(s−1). The solution z^(1/2) has exponent 1/2 at 0 and −1/2 at ∞, and monodromy −1, a root of unity.
- T=1, M=1 fails the condition (§5.3). The solution e^z has an irregular singularity at ∞: in t=1/z the system is dw/dt=−w/t², and e^(1/t) grows faster than every power of 1/|t|, which no system with a simple pole allows. The hypothesis cannot be dropped.
- Katz's hypothesis counts rational primes, with every prime of K above each. For K=ℚ(√2), T=z and M=√2, the solution z^(√2) has exponent √2 at 0. At an odd prime 𝔭 of degree one, √2≡c∈𝔽_p and the p-curvature (c−c^p)·z^(−p) of y′=(c/z)y vanishes (PCurvature §1.4); these primes have Dirichlet density one among the primes of K. At an inert p, c^p=−c and the p-curvature is 2c·z^(−p)≠0, so the hypothesis fails on the inert primes, a set of rational primes of density 1/2. Counted over the primes of K it would hold, while the monodromy exp(2πi√2) is not a root of unity. The system fails Galochkin's condition: P_m=binom(√2, m), and at an inert p the numerator is a 𝔭-unit, so every admissible q_s is divisible by p^(v_p(s!)) for each inert p≤s, a product that outgrows every C^s.

*Needs:* §5.3; PCurvature §§1.1, 1.3–1.5; ComplexComparisonPartII §C5.6; Tau Ceti `NumberField.Set.hasDirichletDensity_zero_of_summable` and `NumberField.Chebotarev.hasDirichletDensity_splitCompletely`.

### 5.9 Chudnovsky's theorem

For a ℚ̄(z)-independent G-function solution of y′=Gy and nonzero T with integral polynomial T and M=TG, put P_m=T^m B_m where y^(m)/m!=B_my. The least positive integral multiplier q_s of every P_m, m≤s, satisfies q_s≤C^s for s≥1. Divide the unnormalized iterate by m! exactly once. (B08, Thm. 4.4.3, p. 20, §5.2, pp. 21-22; B08, §4.4, Def. 4.4.1, p.20, §5.2, Lem. 5.2.1, p.22.)

*Needs:* §5.2; §5.3; §5.4.

### 5.10 André's theorem and the Galochkin–Chudnovsky theorem

Prove `andre_eFunction_equation`, André's theorem: every E-function satisfies a nonzero equation z^m y^(m)+Σk<m z^kq_k(z)y^(k)=0 with q_k∈ℚ̄[z], deg q_k≤m−k; its only singularities are 0 and ∞. (B08, Thm. 3.4.1, p. 14, §5.4, p. 25.)

*Needs:* §5.2; §5.3; §5.9.

Prove `galochkin_chudnovsky`, the Galochkin–Chudnovsky theorem: for rational G-functions functionally independent over ℚ̄(z) and solving a rational differential system, some C>0 makes their values at a/b ℚ-independent whenever integers a≠0,b>0 satisfy b>C|a|^(n+1). (B08, Thm. 4.4.2, p. 20.)

*Needs:* §5.3; §5.9.

### 5.11 Holomorphic bases, Beukers' refinement and the Siegel–Shidlovskii theorem

At every z₀≠0, the minimal equation of an E-function has a full holomorphic solution basis. Its singularities away from 0 are therefore apparent. (B06, Thm. 2.1, p. 3.)

*Needs:* §5.1; §5.10.

**Conjugate composita and vanishing transfer.** Prove
picardVessiotConjugateCompositum: embed the Picard–Vessiot fields of the
finitely many coefficient-conjugate equations L^σ into a common meromorphic-germ
field at an ordinary point. Their differential compositum is the Picard–Vessiot
field of the direct-sum system, with constants ℂ. Restriction embeds its
algebraic group H into ∏G_σ and is surjective onto each G_σ. Prove
identityComponent_projection_surjective: a surjective morphism of linear
algebraic groups over an algebraically closed characteristic-zero field maps
H⁰ onto G_σ⁰. Prove closedness of the algebraic group image using
constructibility and translations; the finite component quotient makes the
image of H⁰ a finite-index closed subgroup of G_σ⁰, hence the whole connected
group. For these reduced groups in characteristic zero, smoothness and
translation of irreducible components make H⁰ irreducible. Thus a finite
cover by Zariski-closed subsets contains a subset equal to H⁰.

For f(1)=0, form the nonzero rational-coefficient E-function
F=∏_σ f^σ using a finite Galois coefficient field and §5.2 Hurwitz products.
Every H-image of F solves its minimal equation. If all these images vanish
at 1, define V_σ as the holomorphic local solution space and W_σ as its
evaluation kernel. The closed sets
{h∈H⁰ : π_σ(h)f^σ∈W_σ} cover H⁰, so one is all of H⁰.
Surjectivity and eFunction_identityOrbit_span give W_σ=V_σ for one σ;
the algebraic-coefficient local-space comparison then transports this equality
to the original equation. This is eFunction_conjugate_zero_transfer.
(B06, Lemma 2.4 and proof of Theorem 2.5, pp.5–6; Singer, §1.3,
Theorem 1.3.9, pp.13–14.) *Needs:* §5.4's Picard–Vessiot,
analytic path-transport and orbit targets; §5.2 conjugation and Hurwitz multiplication;
the rational zero theorem below supplies the vanishing of H·F.

**Checks.**

- Two copies of y′=y have diagonal compositum group G_m, not G_m×G_m; both restriction projections are nevertheless surjective.
- For F=(z−1)e^z and its rational coefficient field there is one factor; the closed evaluation kernel contains its entire orbit.
- The disconnected group μ₂ is the union of two proper closed points; the finite-cover argument uses the irreducible identity component, not the whole group.

Prove eFunction_rational_minimal_equation_zero: for a nonzero E-function
with rational Taylor coefficients and f(1)=0, every holomorphic local solution
of its minimal equation vanishes at 1, an apparent singularity. Use the
rational-coefficient isEFunction_div_one_sub of §5.2 and André's holomorphic
basis theorem above; this rational division proof bounds tails and denominators
directly. (B06, Corollary 2.2, pp.3–4.)

*Needs:* §5.2 rational division; André's holomorphic basis theorem above.

Prove eFunction_minimal_equation_zero: for a nonzero E-function with
f(ξ)=0, ξ∈ℚ̄×, every holomorphic local solution of its minimal equation
vanishes at ξ, an apparent singularity. Scale z by ξ, apply the rational
zero theorem to the conjugate product, and use eFunction_conjugate_zero_transfer.
(B06, Lemma 2.3, Lemma 2.4, Theorem 2.5, pp.4–6.)

**Checks.**

- For (z−1)e^z, the minimal equation is (z−1)y′−zy=0 and all holomorphic local solutions vanish at 1.
- The entire function sin(z−1) solves y″+y=0 and vanishes at 1, while cos(z−1) solves the same equation and equals 1 there. Its minimal order over ℂ(z) is two since cot(z−1) has infinitely many poles and cannot be rational; this ordinary analytic example is excluded by the E-function hypotheses.
- The point ξ=0 is excluded: sin z is an E-function vanishing there but cos z is a solution of its minimal equation with value 1.

*Needs:* the rational zero theorem, the differential-Galois targets of §5.4 and
the vanishing transfer above, §5.2 algebraic scaling and conjugation, and
André's holomorphic local bases.

For algebraically closed K⊂ℂ and series of K(z)-span dimension m, their polynomial-relation module has a K[z]-basis C₁,…,C_(n−m) whose specializations are linearly independent at every ξ∈K. The typed case K=ℂ and the general relationBasisSpecialisation are separate signatures. (B06, Lem. 3.1, p. 6.)

For E-functions solving T f′=M f over ℚ̄[z] and ξ∈ℚ̄ with ξT(ξ)≠0, every ℚ̄-linear relation among fᵢ(ξ) lifts to a polynomial relation Σcᵢ(z)fᵢ(z)=0 with cᵢ(ξ)=λᵢ. Functional independence therefore gives independence of values. (B06, Thm. 3.2, p. 6, and Corollary 1.4, p. 3.)

*Needs:* eFunction_minimal_equation_zero, relationBasisSpecialisation,
§5.1 ordinary-point initial data and polynomial jet interpolation; §5.2.

Prove `beukers_refined_siegel_shidlovskii`, Beukers' refinement: under those hypotheses, every homogeneous P∈ℚ̄[X] vanishing at f(ξ) lifts to Q∈ℚ̄[z][X] of the same X-degree, with Q(z,f(z))=0 and Q(ξ,X)=P. Adding f₀=1 gives the nonhomogeneous version. (B06, Thm. 1.2, Thm. 1.3, p. 2.)

*Needs:* beukers_linear_relation and isEFunction_monomials_solveSystem of §5.2.

Prove `siegel_shidlovskii`, the Siegel–Shidlovskii theorem; its transcendence degree over ℂ(z) is that of the subfield of ℂ⸨z⸩ generated over ℂ(z), with the algebra structure named `instAlgebraRatFuncAdjoin`. Under those hypotheses, trdeg_ℚ̄ ℚ̄(f(ξ))=trdeg_ℚ̄(z) ℚ̄(z)(f(z)), equivalently the functional transcendence degree over ℂ(z). (B06, Thm. 1.1, p. 2; André, §1.7, Corollary 1.7.1, pp. 6–7.)

*Needs:* §5.1; §5.2.

For an E-function and ξ∈ℚ̄× with f(ξ)=0, the entire quotient f(z)/(z−ξ) is E. (B06, Prop. 4.1, p. 8.)

*Needs:* eFunction_minimal_equation_zero, coefficient conjugation and
§5.3 rational tail estimates; §5.2. Vanishing for every conjugate at the
scaled point supplies uniform conjugate bounds for the quotient coefficients.

A functionally independent E-function system over ℚ̄(z) has f=B e, with E-functions e, polynomial B over ℚ̄, det B≠0, and a system for e over ℚ̄[z,1/z]. (B06, Thm. 1.5, p. 3, §4, pp. 8-9.)

*Needs:* eFunction_identityOrbit_span, André's holomorphic bases,
eFunction_minimal_equation_zero, isEFunction_div_linear, and the
following gauge adapter. The determinant vanishing order drops at each
linear-factor division, so the removal terminates.

**Gauge transformation.** Prove solvesSystem_gauge_transform: if F=B E,
F′=A F and B is invertible over ℂ(z), then
E′=(B⁻¹AB−B⁻¹B′)E. The analytic signature carries differentiability and
invertibility at its evaluation point. In beukers_removal_of_singularities,
use B over ℚ̄[z] with det B≠0; the transformed matrix has entries in
ℚ̄[z,1/z]. Its coefficient-field conclusion accompanies the E-function
and polynomial-factor conclusions. (B06, proof of Theorem 1.5, pp.8–9;
Mathlib derivative product rule and matrix inverse identities.)

**Checks.**

- For B=z−1 and A=1+1/(z−1), the transformed scalar coefficient is 1 away from 1; it extends to 1 there.
- For constant B the B′ term is zero and the transformation is conjugation by B.
- For B=1 both the system and coefficient matrix are unchanged; at det B=0 the pointwise inverse formula is not asserted.

Apply the E-function theorem to distinct algebraic exponents βᵢ: exp βᵢ are ℚ̄-linearly independent. (B08, §3.3, Thm. 3.3.2, p. 13.)

*Needs:* §3.2; §3.4.

### Examples

The E-series for exp z has a_n=1, whereas the same analytic function has G-series coefficients 1/n!, which fail the denominator bound. The scaled system recurrence T=1,M=1 gives P₂=1/2. For the Laplace transform g=1/(x−1), xg−1=g; the initial-value correction is essential. The dependent tuple (1,2) in Schanuel has transcendence degree 1, so distinctness cannot replace ℚ-independence.

### Dependencies

Layers 0 and 3; Mathlib power series, differential modules, algebraic independence and Kähler differentials; §5.4 owns Picard–Vessiot fields, differential Galois groups and their analytic comparisons; Tau Ceti finite type/integral dimension results; AlgebraicCurves, Layer 9 “Kähler differentials, residues, and the comparison”. §5.8 uses PCurvature §§1.1, 1.3–1.5 for the p-curvature of a reduction and its nilpotence, ComplexComparisonPartII §C5.6 for the local monodromy at a simple pole, and the Tau Ceti Dirichlet-density and Chebotarev declarations named there.

## Downstream consumers

Heights, auxiliary polynomials, unit equations and effective logarithmic bounds feed arithmetic geometry, integral-point calculations and computational number theory. The recurrence closed form of §2.4 and its zero-set bounds supply the exponential-polynomial interface for arithmetic recurrence applications. Specialisation and Ax–Schanuel supply arithmetic differential equations and functional-transcendence applications; the conditional independence conclusions always pass their conjecture hypothesis to consumers.

## Implementation sources

The mathematical contracts above specify the library. Ralf Stephan's CC0
proofs in [rwst/lean-code](https://github.com/rwst/lean-code/tree/2eadabb0e181b894a4c49fb38b7e45daf6214b25/ForMathlib)
provide source material for the following implementations. Adaptations retain
source attribution and use the Mathlib carriers in the supplier contracts.

| Source at commit 2eadabb | Target and consumer map | Normalization and generality |
| --- | --- | --- |
| [NumberTheory/HeightExtension.lean](https://github.com/rwst/lean-code/blob/2eadabb0e181b894a4c49fb38b7e45daf6214b25/ForMathlib/NumberTheory/HeightExtension.lean), NumberField.mulHeight_ratCast | Rational base-field case of §0.2 mulHeight_pow_finrank; §§1.3,2.5,2.8 consume the general extension contract | Relative heights raise to the extension degree; absolute heights take the total-degree root; zero projective height is 1. General K⊆L uses the place-extension contract. |
| [NumberTheory/HeightTuple.lean](https://github.com/rwst/lean-code/blob/2eadabb0e181b894a4c49fb38b7e45daf6214b25/ForMathlib/NumberTheory/HeightTuple.lean), Height.mulHeight_sum_comp_le and Matrix.mulHeight_mul_le | §1.3 matrixMulHeight_mul_le and finite-tuple coefficient estimates; auxiliary-polynomial consumers use §1.3 | Arbitrary admissible fields and finite index types; the archimedean constant has exponent totalWeight(K). Values use affine augmentation when required. Matrix entries and row-space Plücker coordinates remain separate. |
| [LinearAlgebra/LinearIndependentRestrictScalars.lean](https://github.com/rwst/lean-code/blob/2eadabb0e181b894a4c49fb38b7e45daf6214b25/ForMathlib/LinearAlgebra/LinearIndependentRestrictScalars.lean), its three extraction theorems | §2.8 linearIndependent_card_le_finrank_mul, `exists_linearIndependent_comp_of_lt_finrank_span` and `exists_linearIndependent_comp_finrank_mul`; siegelBasisExtraction feeds siegelKernelBasis and siegelRelativeKernelBasis | Arbitrary field towers, finite K/F and compatible scalar actions; selection preserves original vectors and the zero-based bound s_j≤[K:F]j. |

The real-minima and Gram–Hadamard inputs to these consumers are the pinned
Tau Ceti declarations of §0.0.
The Euclidean zero extension, relative Arakelov normalization, degree-root
adapter, native Plücker point and transported dual annihilator are all §2.5
interfaces of this foundation.

## Scope and ownership

Own the field comparisons of relative and absolute heights, absolute tuple heights, spherical heights of multihomogeneous forms, Euclidean and Plücker subspace heights with their duality and Northcott properties, the adelic heights `H_A` of vectors and subspaces with their submodularity and Northcott property, the fixed-field Siegel lemma, primitive minimal-polynomial and algebraic-element size adapters, approximation exponents, multivariate divided derivatives, weighted indices, auxiliary-polynomial nonvanishing, Roth and absolute Subspace theorems, finite-rank unit equations, recurrences, exponential transcendence, logarithmic bounds, effective Diophantine equations, E-/G-/Mahler functions, the Bombieri–André and Katz theorems that carry Galochkin's condition through nilpotent p-curvature to regular singularities with rational exponents (§5.8), the Picard–Vessiot and differential-Galois comparisons needed by E-function specialization, and exponential Ax–Schanuel with its contraction and Lie-derivative calculus on supplied ordinary algebraic forms, its generated-subgroup and additive/torus separation argument, and its arbitrary-constant-field descent.

The height, Mahler-measure, coefficient-height, subspace-height, Northcott and
Siegel foundation has one owner here: §§0.2–0.3,1.3,1.3a,2.5,2.5a–2.5c,2.8. All consumers in
this roadmap use those sections, and this foundation supplies the same interfaces
to other roadmaps. Its carriers (absolute tuple and affine heights, polynomial,
matrix, Euclidean and subspace heights, Plücker coordinates, approximation
exponents, Hasse derivatives, the weighted index, general position and
nondegenerate solutions) and their field comparisons are pinned Tau Ceti
declarations, named in the Tau Ceti supplier contract; these sections build on
them and do not define them again. Relative sup coefficient, matrix and Plücker heights use
`Height.AdmissibleAbsValues` over an arbitrary field; their coordinate types are
finite, and polynomial coefficients use the native Finsupp carrier. Number-field
hypotheses enter for Euclidean factors, field-degree roots, fixed-field
finiteness and Siegel's theorem. Absolute tuple heights also cover algebraic
elements in any characteristic-zero ambient field. Relative heights are primary
over a fixed field; absolute heights are their degree roots. The Euclidean vector
zero extension and the projective zero convention have explicit comparison
maps. Siegel's interfaces include bases and restriction through a finite field
extension; their counting and selection core is stated for arbitrary field towers,
without number-field or characteristic-zero hypotheses (§2.8). The foundation
uses one native Plücker point and its dual annihilator;
the dot-product perpendicular and the absolute Euclidean subspace height are
consumer adapters on that theory. Real successive minima, Minkowski's second
theorem, Minkowski's linear forms theorem and the Gram–Hadamard bound are pinned
Tau Ceti declarations (§0.0); number-field kernel lattices and their
covolume/height conversion belong here. Suggested library home:
`TauCeti/NumberTheory/Height/`.

Mathlib owns places, relative and absolute heights, number-field house, polynomial Mahler measure, univariate Hasse derivatives, power series and differential modules. The variants here concern arbitrary algebraic elements, coefficient vectors and auxiliary constructions. Fixed-field Northcott and Dirichlet’s unit rank, torsion/basis decomposition and infinitude criterion are supplied by Mathlib; bounded-degree finiteness in the algebraic closure, Kronecker’s theorem and the Mahler/absolute-height dictionary belong here (§§0.2–0.3). Mathlib’s `Orientation.abs_volumeForm_apply_le` and `Orientation.volumeForm_robust'` supply the real determinant form of Hadamard’s inequality, including the empty family. Tau Ceti's `Matrix.det_gram_le_prod_norm_sq` supplies the Gram-determinant upper bound for real and complex inner-product spaces and finite families in arbitrary ambient dimension.

GlobalNumberFields Layer 0 owns places, completions, extension multiplicities and product formula. The geometric estimates in §0.0 use Mathlib’s discrete lattice and covolume carriers. Integral quadratic lattices and their bounded-norm finiteness are Tau Ceti's `TauCeti.IntegralLattice` (`TauCeti/LinearAlgebra/IntegralLattice/Basic.lean`) and `TauCeti.IntegralLattice.IsPosDef.finite_setOf_norm_le` (`TauCeti/LinearAlgebra/IntegralLattice/PosDef/Finite.lean`), not used here; [EffectiveBounds](../../Completed/EffectiveBounds/README.md), Layer 0, owns the measure-free lattice counting and doubling interface. [AlgebraicCurves](../AlgebraicCurves/README.md), Layer 9, owns the Kähler/Weil differential comparison for function fields; the arbitrary finite-type differential rank and algebraic Cartan calculus are §5.4 and §5.6 here. The ordinary algebraic de Rham differential on Mathlib’s Kähler/exterior-power carriers, over an arbitrary commutative base ring, is constructed in §5.6 with its uniqueness, square-zero and graded Leibniz laws; Ax’s argument uses it over characteristic-zero fields. [ContourIntegration](../../Completed/ContourIntegration/README.md), Layer 2 “residues, the Cauchy primitive, and the classical residue theorem” and Layer 3 “the global (homological) Cauchy theorem”, supplies complex contour integrals and one-variable Cauchy estimates; the polydisc Cauchy, Schwarz and interpolation estimates are §3.4 targets here. [DifferentialGeometry](../DifferentialGeometry/README.md), the differential-forms and de Rham layers, owns smooth forms, distinct from Ax’s algebraic forms.

The shared foundations have the following single suppliers. Each dependency is on the
specified layers, independently of the supplier's later applications. The contracts below
are consumer interfaces and normalization adapters; they do not request another proof
of a supplied theorem.

| Consumer sections | Supplier and exported interface | Work owned here |
| --- | --- | --- |
| §0.0 and §2.5 real-lattice minima | Tau Ceti `ZLattice.successiveMin`, `ZLattice.successiveMin_isLeast`, `ZLattice.exists_basis_gauge_eq_successiveMin` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`) | Package compact convex sets as ConvexBody; retain the zero-based index i : Fin d and the library carrier |
| §0.0 and §2.5 Minkowski product bounds | Tau Ceti `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume`, `ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measure` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`) | Transport the Haar volume and the covolume together |
| §0.0 linear forms | Tau Ceti `Matrix.exists_ne_zero_int_abs_sum_mul_le` (`TauCeti/NumberTheory/GeometryOfNumbers/LinearForms.lean`) | Consume the non-strict coordinate bounds, including determinant equality |
| §§1–5 scalar and tuple heights | Tau Ceti `TauCeti.absoluteProjectiveTupleHeight` and `TauCeti.absoluteLogHeightAff` (`TauCeti/NumberTheory/Height/ProjectiveTuple.lean`), `NumberField.mulHeight_algebraMap` and `NumberField.absMulHeight₁_eq_rpow` (`TauCeti/NumberTheory/Height/NumberField.lean`), `TauCeti.finite_setOf_absMulHeight₁_le` (`TauCeti/NumberTheory/Height/Absolute.lean`); §0.2 records them as absoluteProjectiveTupleHeight, mulHeight_pow_finrank and absMulHeight₁_eq | Native relative Height carriers; absolute degree root; Mahler measure retains the leading coefficient; bounded-degree Northcott |
| §§1–5 coefficient and matrix heights | Tau Ceti `Polynomial.mulHeight`, `Polynomial.logHeight` and `Polynomial.mulHeight_mul_le` (`TauCeti/NumberTheory/Height/Polynomial/Basic.lean`), `MvPolynomial.mulHeight` and `MvPolynomial.logHeight` (`TauCeti/NumberTheory/Height/MvPolynomial.lean`), `Matrix.mulHeight` and `Matrix.mulHeight_mul_le` (`TauCeti/NumberTheory/Height/Matrix.lean`); §1.3 records the last two as matrixMulHeight and matrixMulHeight_mul_le | AdmissibleAbsValues generality; coefficients/entries have relative projective height; a linear form uses its coefficient tuple, a row space uses maximal minors |
| §§2,4–5 Euclidean and subspace heights | Tau Ceti `TauCeti.height2` and `TauCeti.arakelovMulHeight` (`TauCeti/NumberTheory/Height/Arakelov/Basic.lean`), `TauCeti.absoluteHeight2` (`TauCeti/NumberTheory/Height/Arakelov/Absolute.lean`), `TauCeti.plucker` (`TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`), `Submodule.relativePluckerPoint` (`TauCeti/LinearAlgebra/Projectivization/Plucker.lean`), `Submodule.relativeSubspaceHeight` (`TauCeti/NumberTheory/Height/Subspace/Basic.lean`), `Submodule.relativeSubspaceArakelovHeight` and `Submodule.subspaceHeight` (`TauCeti/NumberTheory/Height/Arakelov/Subspace/Basic.lean`) | height2 and subspaceHeight are absolute Euclidean adapters; vector zero height 0, projective zero height 1, zero-subspace height 1; dot-product perpendicular is transported dual annihilation |
| §§1–5 Siegel estimates | This roadmap §0.3 / integer Siegel estimate and §2.8 / Saturated kernel lattices; Extraction through field towers; Kernel bases of bounded height; Relative-field Siegel and coefficient conditions: kernelLattice_covolume, linearIndependent_card_le_finrank_mul, exists_linearIndependent_comp_of_lt_finrank_span, exists_linearIndependent_comp_finrank_mul, exists_ne_zero_height2_le, siegelKernelBasis, siegelRelativeKernelBasis | One owner for number-field kernel covolume, discriminant constants and basis bounds; the arbitrary-tower extraction is pinned Tau Ceti (§2.8) and the real-lattice inputs come from §0.0’s supplier |
| §5.6 exponential algebraic groups | [ReductiveGroups](../ReductiveGroups/README.md), Layers 0 and 3 / affine group schemes, Hopf ideals and closed subgroups; Layer 4 / diagonalizable groups and tori with their character lattices | Use the native group and subgroup carriers and the diagonalizable anti-equivalence; finite-product generation with vanishing forms, vector/torus separation, character-to-differential conversion and constant-field descent are owned here by axGeneratedSubgroupForms, axAdditiveTorusSeparation, axTorusCharacterRelation and axConstantFieldClosure |
| §0.0 Gram estimate | Tau Ceti `Matrix.det_gram_le_prod_norm_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`) | Consumption for complex coefficient estimates |

The pinned Tau Ceti geometry-of-numbers declarations in the table supply the real-lattice
foundation. The ordinary algebraic de Rham differential is constructed in §5.6 over
commutative rings, including strict alternation in characteristic two.
Absolute adelic minima, the degree-free small-height branch and Nesterenko's
arithmetic specialization are targets here. The saturated number-field
kernel-lattice covolume identity is owned here (§2.8).

## Exact supplier contracts

**From Mathlib.** `Height.AdmissibleAbsValues`, `Height.mulHeight`, `Height.logHeight`, `Finsupp.mulHeight` and `Projectivization.mulHeight` supply the relative sup-height carriers over arbitrary admissible fields. `Module.Basis.exteriorPower` indexes the induced basis by `Set.powersetCard`; `exteriorPower.ιMultiDual_apply_ιMulti` computes its coordinates as determinants. `minpoly`, `IsLocalization.integerNormalization`, `Polynomial.primPart`, `supNorm`, `mapMahlerMeasure`, `hasseDeriv` and `MvPolynomial.pderiv` supply polynomial reduction, size and derivatives over their stated coefficient rings. `NumberField.mulHeight_eq`, `mulHeight₁_eq` use complex multiplicity 2; `absMulHeight₁` defines the absolute scalar height; Layer 0 proves its field comparisons. `NumberField.house`, `exists_conjugate_one_le_norm`, `norm_embedding_le_house`, `norm_norm_le_norm_mul_house_pow` bound conjugates in a fixed number field; Layer 0’s versions concern arbitrary algebraic elements and denominators. `finite_setOfPred_mulHeight₁_le` is fixed-field Northcott.

`NumberField.InfinitePlace`, `FinitePlace` and `FinitePlace.equivHeightOneSpectrum` identify embeddings and prime ideals. `NumberField.Units.finrank_modTorsion`, the log embedding, torsion kernel and `exist_unique_eq_mul_prod` give rank r₁+r₂−1 and unit decomposition. `LiouvilleWith`, continued-fraction convergents, `LinearRecurrence.IsSolution`, `charPoly`, power series, derivations and transcendence degree supply the remaining foundations. The Hermite integral identity in §3.1 uses the fundamental theorem of calculus. `CliffordAlgebra.contractLeft`, `contractLeft_ι`, `contractLeft_ι_mul`, `contractLeft_algebraMap` and `contractLeft_contractLeft` supply contraction by a dual vector; apply them to `Derivation.liftKaehlerDifferential` on Kähler forms. Native declarations below retain their library hypotheses; names grouped under a namespace use that namespace as prefix.

**From Tau Ceti.** `TauCeti.GlobalNumberFields.Place` is `HeightOneSpectrum (𝓞 K) ⊕ InfinitePlace K`. `normalizedAbsValue` is ideal-normalized at finite places and |σ(x)|^mult at infinity, without the degree root. `hasFiniteMulSupport_normalizedAbsValue` and `finprod_normalizedAbsValue_eq_one` require x≠0. `normalizedAbsValue_inl_algebraMap` raises base values to local extension degree; the product above v raises them to [L:K], also at infinity. All place-indexed targets use this carrier, with finite places in the left summand and infinite places in the right. `normAbs` takes its degree root. §2.5a consumes `NumberField.adeleExtension` (`TauCeti/NumberTheory/NumberField/Global/Adeles/Extension.lean`), the ring map `𝔄_K → 𝔄_L` along an extension `L/K` of number fields, through which an adelic matrix over `K` acts on `L`-vectors, and `TauCeti.GlobalNumberFields.ideleNorm` (`TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Basic.lean`), which by `TauCeti.GlobalNumberFields.coe_ideleNorm` is the product of `|x_w|^mult(w)` over the infinite places and of the ideal-normalised `|x_v|_v` over the finite places, without the degree root; so `|det A|_𝔄` of §2.5a is the `[K:ℚ]`-th root of the idele norm of `det A`.

`TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` preserves dimension for faithful integral extensions; `ringKrullDim_eq_of_injective_of_isIntegral_mvPolynomial` computes dimension over an injected polynomial algebra; `ringKrullDim_tensorProduct_field_of_finiteType` handles field extension; `ringKrullDim_eq_toNat_trdeg` identifies dimension and transcendence degree for finite type domains. `TauCeti.height_eq_ringKrullDim_of_isMaximal` gives maximal-ideal height for a finite-type algebra over a field with irreducible spectrum. Mathlib’s `ringKrullDim_quotient_add_one_of_mem_nonZeroDivisors` applies to a nonzerodivisor contained in a prime of maximal height. Layer 5 packages these for the nonzero fibre over k[z].

Tau Ceti also supplies at the pins the geometry-of-numbers declarations of the table above; the size lower bounds `TauCeti.inv_norm_le_pow_mul_house_pow_of_mem_rootSet` and `TauCeti.inv_norm_le_natDenominator_pow_mul_house_pow` (`TauCeti/NumberTheory/Height/House.lean`), which give ‖z‖⁻¹≤bᵈ house(x)^(d−1) for every complex conjugate z of a nonzero algebraic x of degree d with b·x integral (b≥1), and b=den(x) in the second; the number-field fundamental inequality `NumberField.one_le_norm_mul_house_pow` (1≤|σ(x)|·house(x)^(D−1) for a nonzero algebraic integer x of a number field of degree D and every complex embedding σ) with its exponential form `NumberField.eq_zero_of_norm_le_exp_of_house_le_exp` (same file); the ℚ-space of algebraic logarithms `TauCeti.algebraicLogs`, with `TauCeti.mem_algebraicLogs`: λ∈𝓛 iff exp λ is algebraic over ℚ (`TauCeti/NumberTheory/Transcendental/AlgebraicLogs.lean`); Schneider's auxiliary function with integer coefficients `TauCeti.exists_schneider_auxiliary_algebraic` (`TauCeti/NumberTheory/Transcendental/GelfondSchneider/SchneiderAuxiliary.lean`, §3.3); and the rational S-unit isomorphism `TauCeti.sUnitsRatMulEquiv` (`TauCeti/NumberTheory/NumberField/SUnits/Rat/Structure.lean`), which records the sign and the p-adic valuations of a rational S-unit for a set S of primes. §5.8 consumes `NumberField.Set.hasDirichletDensity_zero_of_summable` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/DirichletDensity/Negligible.lean`): a set of primes of a number field with convergent Σ N(𝔭)^(−1) has Dirichlet density zero; and `NumberField.Chebotarev.hasDirichletDensity_splitCompletely` (`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean`): for a finite Galois extension L/K of number fields the primes of K that split completely in L have Dirichlet density 1/#Gal(L/K), Dirichlet density being Mathlib's `NumberField.Set.HasDirichletDensity`.

`Polynomial.hasseWronskian` (`TauCeti/RingTheory/Polynomial/HasseWronskian.lean`) is the Hasse Wronskian det(Dᵏgₗ), with rows 0≤k<m, of a family g : Fin m → R[X] over a commutative ring R; the empty determinant is 1. §1.4 consumes its API: `Polynomial.hasseWronskian_fin_zero`, `Polynomial.hasseWronskian_fin_one` and `Polynomial.hasseWronskian_fin_two` (families of length 0, 1 and 2, the last equal to Mathlib's `Polynomial.wronskian`); `Polynomial.prod_factorial_mul_hasseWronskian` (multiplying by ∏ₖk! gives the ordinary Wronskian); `Polynomial.hasseWronskian_comp_perm` and `Polynomial.hasseWronskian_update_add_smul` (the sign under a permutation, and invariance under adding a multiple of one member to another); `Polynomial.hasseWronskian_map` (coefficient ring maps); `Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent` (over a domain, dependence forces vanishing, in every characteristic); and `Polynomial.hasseWronskian_ne_zero_of_linearIndependent` with `Polynomial.linearIndependent_iff_hasseWronskian_ne_zero` (the criterion over a field of characteristic zero).

`MvPolynomial.genWronskian` (`TauCeti/RingTheory/MvPolynomial/HasseDeriv/Wronskian.lean`) is the generalized Wronskian det(∂^(Dₖ)fₗ) of a family f : Fin m → MvPolynomial σ R for derivative rows D : Fin m → σ →₀ ℕ over a commutative ring R, with the empty determinant 1; the admissibility |Dₖ|≤k is a hypothesis of the criterion, not part of the definition. §1.4 consumes `MvPolynomial.genWronskian_fin_zero` and `MvPolynomial.genWronskian_fin_one` (the empty family gives 1, a single member f₀ gives ∂^(D₀)f₀); `MvPolynomial.map_genWronskian` (coefficient ring maps); `MvPolynomial.genWronskian_single_toMvPolynomial` (the rows k·eᵢ on one-variable polynomials placed in Xᵢ give their Hasse Wronskian placed in Xᵢ); `MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent` (over a domain, every generalized Wronskian of a dependent family vanishes, for every row family and in every characteristic); `MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero` (over a field of characteristic zero, a family is independent if and only if some generalized Wronskian with admissible rows is nonzero); `MvPolynomial.det_hasseDeriv_sum_mul_toMvPolynomial` (for P=Σₖfₖ·gₖ(Xᵢ) with no fₖ involving Xᵢ and rows with (Dₖ)ᵢ=0, the determinant det(∂^(Dₖ+l·eᵢ)P) is W_D(f) times the Hasse Wronskian of the gₖ placed in Xᵢ); and `MvPolynomial.degreeOf_genWronskian_le` (`TauCeti/RingTheory/MvPolynomial/HasseDeriv/DegreeBound.lean`: if every member has partial degree at most N in Xᵢ, every generalized Wronskian of m members has partial degree at most mN there, for every row family). From the same library §1.4 consumes `MvPolynomial.exists_sum_mul_linearIndependent` (`TauCeti/RingTheory/MvPolynomial/SeparateVariable.lean`: over a field, P=Σ_(k<m)fₖ·gₖ(Xᵢ) with m≤degreeOf i P+1, linearly independent fₖ not involving Xᵢ whose partial degrees are at most those of P, and linearly independent one-variable gₖ of degree at most degreeOf i P); the Kronecker substitution of `TauCeti/RingTheory/MvPolynomial/Kronecker.lean`, namely `Finsupp.exists_injOn_weight` (some weight is injective on any finite set of exponent vectors), `MvPolynomial.linearIndependent_aeval_X_pow` (the substitution Xₛ↦T^(eₛ) preserves linear independence of a family whose supports lie where the weight e is injective), and `MvPolynomial.eval_hasseDeriv_aeval_X_pow` with `MvPolynomial.coeff_aeval_X_add_C_pow_sub_C_eq_zero` (the k-th Hasse derivative of the image, evaluated at a, is a combination with coefficients independent of the polynomial of the values of its Hasse derivatives ∂^ν at (a^(eₛ))ₛ, and only orders |ν|≤k contribute); `MvPolynomial.logHeight_det_hasseDeriv_le` (`TauCeti/NumberTheory/Height/MvPolynomial.lean`: over a field with admissible absolute values and finitely many variables, for P≠0 with degreeOf j P≤dⱼ, every n×n determinant of Hasse derivatives ∂^(Eₖₗ)P has height at most n·h(P)+totalWeight K·(log n!+2nΣⱼdⱼ·log 2)); `TauCeti.mul_min_le_sum_max_sub_div` (`TauCeti/NumberTheory/DiophantineApproximation/Roth/SumEstimate.lean`: for natural numbers m≤k+1 and real δ, Σ_(i<m)max(δ−i/k,0)≥m·min(δ/2,δ²/2), the real quotient i/0 being 0); and `Polynomial.degreeOf_toMvPolynomial` (`TauCeti/Algebra/Polynomial/Coeff/ToMvPolynomial.lean`: a one-variable polynomial placed in Xᵢ has partial degree in Xᵢ equal to its degree).

The carriers of Layers 0–4 named in this paragraph are Tau Ceti definitions at the pins, and this roadmap does not define them again: the approximation exponents `TauCeti.irrationalityExponent` (`TauCeti/NumberTheory/DiophantineApproximation/Exponent.lean`), `TauCeti.linearFormExponent` and `TauCeti.mahlerExponent` (`TauCeti/NumberTheory/DiophantineApproximation/LinearFormExponent.lean`) and `TauCeti.algebraicApproximationExponent` (`TauCeti/NumberTheory/DiophantineApproximation/AlgebraicExponent.lean`); the absolute heights `TauCeti.absoluteProjectiveTupleHeight` and `TauCeti.absoluteLogHeightAff` (`TauCeti/NumberTheory/Height/ProjectiveTuple.lean`); the Hasse derivative `MvPolynomial.hasseDeriv` (`TauCeti/Algebra/MvPolynomial/HasseDeriv/Basic.lean`) and the weighted index `MvPolynomial.weightedIndex` (`TauCeti/RingTheory/MvPolynomial/WeightedIndex.lean`); the coefficient and entry heights `Polynomial.mulHeight` (`TauCeti/NumberTheory/Height/Polynomial/Basic.lean`), `MvPolynomial.mulHeight` and `MvPolynomial.logHeight` (`TauCeti/NumberTheory/Height/MvPolynomial.lean`) and `Matrix.mulHeight` (`TauCeti/NumberTheory/Height/Matrix.lean`); the Plücker coordinates `TauCeti.plucker` (`TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`) and the Plücker point `Submodule.relativePluckerPoint` (`TauCeti/LinearAlgebra/Projectivization/Plucker.lean`); the Euclidean heights `TauCeti.height2` and `TauCeti.arakelovMulHeight` (`TauCeti/NumberTheory/Height/Arakelov/Basic.lean`) and `TauCeti.absoluteHeight2` (`TauCeti/NumberTheory/Height/Arakelov/Absolute.lean`); the subspace heights `Submodule.relativeSubspaceHeight` (`TauCeti/NumberTheory/Height/Subspace/Basic.lean`), `Submodule.relativeSubspaceArakelovHeight` and `Submodule.subspaceHeight` (`TauCeti/NumberTheory/Height/Arakelov/Subspace/Basic.lean`); general position `TauCeti.InGeneralPosition` (`TauCeti/LinearAlgebra/LinearIndependent/GeneralPosition.lean`); and nondegenerate solutions `TauCeti.IsNondegenerateSolution` and `TauCeti.IsNondegenerateHomogeneousSolution` (`TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean`). So are the primitive minimal polynomial `TauCeti.primitiveMinpoly` (`TauCeti/FieldTheory/Minpoly/Primitive.lean`), the naive height `TauCeti.naiveHeight` (`TauCeti/NumberTheory/Height/Naive.lean`), the Mahler measure `TauCeti.mahlerMeasure` (`TauCeti/NumberTheory/Height/MahlerMeasure.lean`) and the house `TauCeti.house` (`TauCeti/NumberTheory/Height/House.lean`) of an algebraic element (§§0.1–0.2); the simultaneous exponent `TauCeti.simultaneousExponent` (`TauCeti/NumberTheory/DiophantineApproximation/SimultaneousExponent.lean`) and the predicates `TauCeti.BadlyApproximable` and `TauCeti.LittlewoodConjecture` (`TauCeti/NumberTheory/DiophantineApproximation/BadlyApproximable.lean`) (§§0.5–0.6); the coefficient length `Polynomial.l1Norm` (`TauCeti/Analysis/Polynomial/L1Norm.lean`, §1.1); the scalar-sum height `TauCeti.scalarSumHeight` (`TauCeti/NumberTheory/Height/ScalarSum.lean`) and nondegenerate recurrences `LinearRecurrence.IsNondegenerate` (`TauCeti/Algebra/LinearRecurrence/Nondegenerate.lean`) (§2.4); the twisted height `TauCeti.twistedHeight` and the coordinate forms `TauCeti.coordForms` (`TauCeti/NumberTheory/Height/Twisted/Basic.lean`), the form determinant `TauCeti.deltaL` (`TauCeti/NumberTheory/Height/Twisted/Determinant.lean`) and the rational successive infima `TauCeti.rationalSuccessiveInfimum` and `TauCeti.rationalInfimumSpace` (`TauCeti/NumberTheory/Height/Twisted/Infimum.lean`) (§2.5); the adelic height of vectors `Matrix.adelicHeight` (`TauCeti/NumberTheory/Height/Adelic/Basic.lean`, §2.5a); block homogenization `MvPolynomial.blockHomogenize` (`TauCeti/RingTheory/MvPolynomial/Block/Homogenize.lean`, §2.7); Hermite's integral `Polynomial.hermiteIntegral` (`TauCeti/NumberTheory/Transcendental/Lindemann/HermiteIntegral.lean`), the algebraic logarithms `TauCeti.algebraicLogs` named above, and the evaluation, conjugation, auxiliary polynomial and auxiliary value of formal exponential sums `TauCeti.LindemannWeierstrass.expEval` and `TauCeti.LindemannWeierstrass.galConj` (`TauCeti/NumberTheory/Transcendental/Lindemann/ExpSum.lean`), `TauCeti.LindemannWeierstrass.auxPoly` (`TauCeti/NumberTheory/Transcendental/Lindemann/AuxPoly.lean`) and `TauCeti.LindemannWeierstrass.auxValue` (`TauCeti/NumberTheory/Transcendental/Lindemann/AuxValue.lean`) (§§3.1–3.2); and the bounded divisor representatives `TauCeti.NumberField.Units.boundedDivisors` (`TauCeti/NumberTheory/NumberField/Units/Balanced.lean`, §4.1). The same files prove the field comparisons of §0.2 (`NumberField.InfinitePlace.prod_comap_pow_mult` in `TauCeti/NumberTheory/NumberField/InfinitePlace/Mult.lean`; `NumberField.mulHeight_algebraMap`, `NumberField.mulHeight₁_algebraMap`, `NumberField.mulHeight_ringEquiv`, `NumberField.absMulHeight₁_eq_rpow` and `NumberField.absMulHeight₁_eq_of_minpoly_eq` in `TauCeti/NumberTheory/Height/NumberField.lean`), the product bounds `Polynomial.mulHeight_mul_le` and `Matrix.mulHeight_mul_le`, the Plücker identities `TauCeti.plucker_eq_repr_ιMulti` and `TauCeti.det_mul_transpose_eq_sum_plucker_mul`, and the comparison, duality and Northcott statements for subspace heights (`Submodule.subspaceHeight_le_sqrt_choose_mul_relativeSubspaceHeight_rpow`, `Submodule.relativeSubspaceHeight_euclideanDual`, `Submodule.subspaceHeight_euclideanDual`, `Submodule.instNorthcottRelativeSubspaceHeight`). A statement of Layers 0–4 about these carriers that one of these files proves is consumed from it; the API lists above record what the roadmap uses, whether a pinned file or this roadmap proves it. `Suggested.lean` keeps the names `irrationalityExponent`, `mahlerExponent`, `algebraicApproximationExponent`, `absoluteProjectiveTupleHeight`, `absoluteLogHeightAff`, `matrixMulHeight`, `MvPolynomial.weightedIndex`, `MvPolynomial.logHeight`, `plucker`, `relativeSubspaceHeight`, `arakelovMulHeight`, `relativeSubspaceArakelovHeight`, `subspaceHeight`, `InGeneralPosition`, `IsNondegenerateSolution` and `IsNondegenerateHomogeneousSolution` as abbreviations of these definitions, because the target signatures of SubspaceTheorem and HeightsAndUnits import them under these names; its headline statements use the Tau Ceti names.

The following headline theorems of this roadmap are proved at the pinned Tau Ceti, and `Suggested.lean` pins them by `#check` instead of restating them: `TauCeti.finite_setOf_absMulHeight₁_le` and `TauCeti.inv_norm_le_natDenominator_pow_mul_house_pow` (§0.3), `TauCeti.mahlerMeasure_eq_one_iff` (§0.2), `Matrix.dirichlet_linearForms` and `TauCeti.kronecker_approximation` (§0.4), `TauCeti.ae_irrationalityExponent_eq_two` (§0.5), `TauCeti.thue_approximation_real` (§1.1), `IsAlgebraic.finite_setOfPred_abs_sub_le_mulHeight₁_rpow_neg`, `IsAlgebraic.exists_pos_mul_mulHeight₁_rpow_neg_le_norm_sub`, `IsAlgebraic.not_liouvilleWith`, `MvPolynomial.IsHomogeneous.exists_pos_mul_max_abs_rpow_le_abs_eval` and `MvPolynomial.IsHomogeneous.finite_setOf_eval_eq_of_three_le_card_roots` (§1.6), `TauCeti.linearIndependent_exp` and `TauCeti.algebraicIndependent_exp` (§3.2), `TauCeti.transcendental_rpow` (§3.3), and the exponent bounds `TauCeti.NumberField.Units.max_abs_le_of_mul_add_mul_eq_one` (§4.3), `TauCeti.abs_padicValRat_le_of_add_eq_one` and `TauCeti.NumberField.SUnit.max_abs_le_of_mul_add_mul_eq_one` (§4.5), which take the lower bound for linear forms in logarithms as a hypothesis.

Tau Ceti also proves at the pins the following statements of Layers 0–4, which this roadmap consumes rather than proves; each is named at its statement above. §§0.1–0.2: the naive height of rationals of `TauCeti/NumberTheory/Height/Naive.lean`, the comparison with the number-field house in `TauCeti/NumberTheory/Height/House.lean`, the identity M=Habs^d of `TauCeti/NumberTheory/Height/Absolute.lean` and the binomial and Landau comparisons of `TauCeti/NumberTheory/Height/Comparison.lean`. §0.3: the counts of `TauCeti/NumberTheory/Height/Counting.lean`, the house bounds of `TauCeti/NumberTheory/Height/House.lean`, the central binomial bound of `TauCeti/Data/Nat/Choose/Central.lean` and Siegel's lemma of `TauCeti/NumberTheory/NumberField/SiegelsLemma.lean`. §§0.4 and 0.6: the Dirichlet theorems of `TauCeti/NumberTheory/DiophantineApproximation/Dirichlet.lean` and Kronecker's theorem of `TauCeti/NumberTheory/DiophantineApproximation/Kronecker.lean`. §0.5: the Dirichlet lower bounds and Koksma–Mahler comparison of `TauCeti/NumberTheory/DiophantineApproximation/SimultaneousExponent.lean`, `TauCeti/NumberTheory/DiophantineApproximation/LinearFormExponent.lean` and `TauCeti/NumberTheory/DiophantineApproximation/AlgebraicExponent.lean`, and the convergent error bounds and exponent formula of `TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Basic.lean`. §1.1: the homogenized Liouville bound of `TauCeti/Analysis/Polynomial/MahlerMeasure.lean`, Liouville's inequality of `TauCeti/NumberTheory/DiophantineApproximation/Liouville/Basic.lean`, the coefficient-length inequalities of `TauCeti/Analysis/Polynomial/L1Norm.lean`, the power-divisibility criterion of `TauCeti/FieldTheory/Minpoly/PowDvd.lean`, and Thue's auxiliary polynomials, derivative selection, value bounds, gap principle and approximation theorem of `TauCeti/NumberTheory/DiophantineApproximation/Thue/` (`Auxiliary.lean`, `Nonvanishing.lean`, `AnalyticBound.lean`, `GapPrinciple.lean`). §1.2: the Hasse-derivative identities and coefficient bounds of `TauCeti/Algebra/MvPolynomial/HasseDeriv/Basic.lean`, the Taylor expansion and Leibniz rule of `TauCeti/RingTheory/MvPolynomial/HasseDeriv/Taylor.lean` and the index calculus of `TauCeti/RingTheory/MvPolynomial/WeightedIndex.lean`. §1.3: the one-variable Gelfond bounds of `TauCeti/Analysis/Polynomial/SupNorm/Factor.lean` and `TauCeti/NumberTheory/Height/Polynomial/Factor.lean`. §§1.5–1.6: Roth's lemma, the auxiliary polynomial, the derivative selection, the value bound, Roth's theorem and the binary-form theorems of `TauCeti/NumberTheory/DiophantineApproximation/Roth/` (`IndexEstimate.lean`, `Auxiliary.lean`, `DerivativeSelection.lean`, `ValueBounds.lean`, `Theorem.lean`, `BinaryForm.lean`) and the square-free divisor of `TauCeti/RingTheory/Polynomial/BinaryForm.lean`. §2.4: the closed form of `TauCeti/Algebra/LinearRecurrence/ClosedForm.lean`. §2.5: the coordinate forms and determinant products of `TauCeti/NumberTheory/Height/Twisted/Basic.lean` and `TauCeti/NumberTheory/Height/Twisted/Determinant.lean`, and Northcott for subspaces in `TauCeti/NumberTheory/Height/Arakelov/Subspace/Basic.lean`. §2.5a: the adelic height of vectors, its scalar invariance, its value at `A = 1` and its change of basis, of `TauCeti/NumberTheory/Height/Adelic/Basic.lean`. §2.8: the Bombieri–Vaaler basis over ℤ of `TauCeti/NumberTheory/Height/Arakelov/BombieriVaaler.lean` and the extraction through field towers of `TauCeti/LinearAlgebra/LinearIndependent/Extraction/Basic.lean`. §3.1: Hermite's estimate and the integral identity along an exponential relation of `TauCeti/NumberTheory/Transcendental/Lindemann/HermiteIntegral.lean`. §3.2: the derivative values of the auxiliary polynomial of `TauCeti/NumberTheory/Transcendental/Lindemann/AuxPoly.lean`, the conjugation, integrality, nonvanishing and size of the auxiliary values of `TauCeti/NumberTheory/Transcendental/Lindemann/AuxValue.lean`, the theorem over a Galois number field of `TauCeti/NumberTheory/Transcendental/Lindemann/Galois.lean` and both forms of the Lindemann–Weierstrass theorem of `TauCeti/NumberTheory/Transcendental/Lindemann/Theorem.lean`. §3.3: the zero estimate for real exponential polynomials and the nonvanishing of complex exponential sums of `TauCeti/Analysis/SpecialFunctions/Exp/ExponentialPolynomial.lean`, the division by prescribed zeros of `TauCeti/Analysis/Analytic/ExtractZeros.lean`, Schwarz's lemma with prescribed zeros of `TauCeti/Analysis/Complex/Schwarz.lean`, and Schneider's auxiliary function, its extrapolation, house and denominator bounds, the derivatives and first nonvanishing derivative of Gelfond's auxiliary function and the real Gelfond–Schneider theorem of `TauCeti/NumberTheory/Transcendental/GelfondSchneider/` (`SchneiderAuxiliary.lean`, `AnalyticBound.lean`, `GelfondAuxiliary.lean`, `Theorem.lean`). §3.6: the interpolation carriers, entry identities, basis changes and rank bound of `TauCeti/NumberTheory/Transcendental/Waldschmidt/Interpolation/` (`Data.lean`, `Matrix.lean`) and the denominator and size bounds for Baker's binomial polynomials of `TauCeti/NumberTheory/Transcendental/Baker/Delta.lean`. §4.1: the rational S-unit criteria and height of `TauCeti/NumberTheory/NumberField/SUnits/Rat/Structure.lean`. §4.2: the conditional exponential-equation and gap bounds of `TauCeti/NumberTheory/ExponentialEquation/Gap.lean`. §4.3: the conditional unit-equation bound of `TauCeti/NumberTheory/UnitEquation/ExponentBound.lean` and the Thue reduction and bound of `TauCeti/NumberTheory/UnitEquation/Thue/Basic.lean`. §4.4: the worked example of `TauCeti/NumberTheory/SuperellipticEquation/WorkedExamples.lean`. §4.5: the coprime-triple bijection and conditional exponent bound of `TauCeti/NumberTheory/UnitEquation/RatSUnit.lean` and the conditional bound for finitely generated groups of `TauCeti/NumberTheory/UnitEquation/FinitelyGenerated.lean`. The unconditional and explicit forms of §§4.2–4.5 remain targets, with these conditional statements as their inputs.

**From other roadmaps.** GlobalNumberFields, Layer 0 “places, completions, and the product formula”, supplies the place-extension interface through the Tau Ceti declarations named above. Euclidean full lattices here use Mathlib directly. EffectiveBounds, Layer 0 “the geometry-of-numbers engine”, supplies measure-free packing and doubling on the Mathlib lattice carrier. AlgebraicCurves, Layer 9 “Kähler differentials, residues, and the comparison”, supplies the function-field comparison with Weil differentials. The universal Kähler module itself is Mathlib’s `KaehlerDifferential`, with `KaehlerDifferential.D` and `Derivation.liftKaehlerDifferential`; no second module is constructed here. The ordinary de Rham differential on exteriorPower B n (KaehlerDifferential A B) is a §5.6 target of this roadmap. ContourIntegration, Layers 2–3, supplies the one-variable integral estimates used in §3.3; the several-variable estimates of §3.4 are targets here. BanachSpaceTheory, B7 “local theory and Euclidean sections”, supplies the normalised spherical measure on the unit sphere of `ℂ^N ≅ ℝ^{2N}` with its invariance under linear isometries (§1.3a). PCurvature, Layer 1, supplies the p-curvature of a connection in characteristic p, its matrix formula, its behaviour under duals and its nilpotence (§§1.1, 1.3–1.5); §5.8 applies them to the reductions of a differential system modulo primes. ComplexComparisonPartII §C5.6 supplies regular singular connections and the local monodromy of a logarithmic extension, conjugate to exp(−2πi·Res) when the residue eigenvalues lie in one set of representatives of ℂ/ℤ; §5.8 uses it at a simple pole.


**Geometric, unit and series carriers from Mathlib.** `ZLattice.covolume` fixes the Haar-volume normalization; `ZSpan.setFinite_inter` gives finiteness of the points of the ℤ-span of a finite basis in a bounded set of a proper ambient space. `MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_le_measure` supplies Minkowski’s first theorem for a compact convex symmetric body and a discrete countable lattice with an additive fundamental domain, in a nontrivial finite-dimensional real normed space: volume at least 2^d times the fundamental-domain volume gives a nonzero lattice point. The successive-minima calculus, both second convex-body bounds, the linear forms theorem and the Hermitian Gram bound are the Tau Ceti declarations in the table above; the exact boundary and empty-family conventions are specified in §0.0. `Orientation.abs_volumeForm_apply_le` together with `Orientation.volumeForm_robust'` bounds real coordinate determinants; `Matrix.posSemidef_gram` and `Matrix.PosSemidef.det_nonneg` supply nonnegativity of real and complex Gram determinants.

`Set.unit S K` in `Mathlib.RingTheory.DedekindDomain.SInteger` is the sole S-unit subgroup, for a set S of height-one primes of a Dedekind domain with fraction field K. Its membership condition is v(x)=1 at every v outside S; `Set.unit_valuation_eq_one` and `Set.unitEquivUnitsInteger` identify its elements with units of the S-integer ring. For rational equations take the domain `𝓞 ℚ`, using `Rat.HeightOneSpectrum.primesEquiv` to identify its height-one primes with rational primes. No separate rational S-unit subgroup is defined. The algebraic-number field inside ℂ is `(algebraicClosure ℚ ℂ).toSubfield`. `PowerSeries.expand r hr` with r≠0 and `PowerSeries.expand_apply` supply f(z^r)=subst(X^r,f); `PowerSeries.coeff_expand` supplies the coefficient formula, with zero off exponents divisible by r. This is the sole expansion operator for Mahler systems; no separate coefficient construction is needed. The rational numerator, sign, exponent and height comparisons of §4.1 are adapters on this carrier.

`Submodule.orthogonalBilin` applied to `dotProductBilin K K` is the sole dot-product perpendicular: U^⊥={y : ∀x∈U, y·x=0}. It sends 0 to the whole space and the whole space to 0; over ℚ the perpendicular to span(1,2) is span(−2,1). §2.5 proves height comparisons for this supplier without introducing a second orthogonal-complement definition.

Mathlib's Lindemann–Weierstrass file `Mathlib/NumberTheory/Transcendental/Lindemann/AnalyticalPart.lean` keeps Hermite's integral and its bound private to the module, and its one public statement, `LindemannWeierstrass.exp_polynomial_approx`, is not consumed here. Hermite's integral and its estimates are Tau Ceti's (§3.1), and the Lindemann–Weierstrass theorems are Tau Ceti's (§3.2). `intervalIntegral.integral_eq_sub_of_hasDerivAt` and `Polynomial.sumIDeriv_eq_self_add` supply the calculus and finite-derivative identity behind §3.1.

## References

- **E19**: Jan-Hendrik Evertse, [Diophantine Approximation (lecture notes for the Leiden/Mastermath course), chapters 1–8](http://pub.math.leidenuniv.nl/~evertsejh/dio.shtml). 2019 edition, chapter PDFs dio19-1.pdf to dio19-8.pdf.
- **Bugeaud**: Yann Bugeaud, [Exponents of Diophantine approximation](https://arxiv.org/abs/1502.03052). arXiv:1502.03052v1 (2015).
- **Sondow**: Jonathan Sondow, [Irrationality measures, irrationality bases, and a theorem of Jarnik](https://arxiv.org/abs/math/0406300). arXiv:math/0406300 (2004).
- **Smyth**: Chris Smyth, [The Mahler measure of algebraic numbers: a survey](https://arxiv.org/abs/math/0701397). arXiv:math/0701397v2 (2008).
- **Wu**: Xiaorun Wu, [Diophantine geometry, week 08 notes: arithmetic heights](https://www.math.columbia.edu/~xiaorunw/diop/08.pdf). Columbia University Fall 2023 seminar, week 8 (30 October).
- **Yang**: Heesung Yang, [PMATH 940: Heights and arithmetic (notes of C. L. Stewart's course)](https://mathstat.dal.ca/~yanghs/notes.php?name=Heights). Course notes, 25 November 2015.
- **P22**: Lukas Pottmeyer, [Diophantine Approximation (lecture notes)](https://esaga.uni-due.de/f/lukas.pottmeyer/DioApp.pdf). 17 January 2022 version.
- **EF13**: Jan-Hendrik Evertse, Roberto G. Ferretti, [A further improvement of the Quantitative Subspace Theorem](https://arxiv.org/abs/1008.2340v1). arXiv:1008.2340v1.
- **ES02**: Jan-Hendrik Evertse, Hans Peter Schlickewei, [A quantitative version of the Absolute Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/00-abssub.pdf). J. reine angew. Math. 548 (2002), 21–127.
- **ESS02**: Jan-Hendrik Evertse, Hans Peter Schlickewei, Wolfgang M. Schmidt, [Linear equations in variables which lie in a multiplicative group](https://arxiv.org/abs/math/0409604v1). arXiv:math/0409604v1; Annals 155 (2002), 807–836.
- **E96**: Jan-Hendrik Evertse, [An improvement of the quantitative Subspace theorem](https://pub.math.leidenuniv.nl/~evertsejh/95-subspace.pdf). Author's preprint; published in Compositio Math. 101 (1996), 225–311 ([Numdam](https://www.numdam.org/item/CM_1996__101_3_225_0/)). Page locators are those of the preprint; its section, lemma and equation numbers are those of the journal version.
- **E95**: Jan-Hendrik Evertse, [An explicit version of Faltings' Product Theorem and an improvement of Roth's lemma](https://pub.math.leidenuniv.nl/~evertsejh/95-product.pdf). Acta Arith. 73 (1995), 215–248.
- **Evertse, survey**: Jan-Hendrik Evertse, [On the Quantitative Subspace Theorem](https://arxiv.org/abs/1008.2268v1). arXiv:1008.2268v1.
- **W00**: Michel Waldschmidt, [Diophantine Approximation on Linear Algebraic Groups. Transcendence Properties of the Exponential Function in Several Variables](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/dalag.pdf). Grundlehren der mathematischen Wissenschaften 326, Springer 2000.
- **KW26**: Michail Karatarakis, Freek Wiedijk, [A formalization of the Gelfond-Schneider theorem](https://arxiv.org/abs/2603.24823). arXiv:2603.24823v1, 25 March 2026.
- **Soundararajan–Petrow**: Kannan Soundararajan (notes by Ian Petrow), [Math 249A Fall 2010: Transcendental Number Theory (course notes)](http://math.stanford.edu/~ksound/TransNotes.pdf). notes dated 19 September 2011.
- **Matveev**: E. M. Matveev, [An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers. II](https://www.mathnet.ru/php/getFT.phtml?jrnid=im&paperid=314&what=fullteng&option_lang=eng). Published English article, Izvestiya: Mathematics 64 (2000), 1217–1269.
- **LMN95**: M. Laurent, M. Mignotte and Yu. Nesterenko, [Formes linéaires en deux logarithmes et déterminants d'interpolation](https://doi.org/10.1006/jnth.1995.1141). Journal of Number Theory 55 (1995), 285–321.
- **BG06**: E. Bombieri and W. Gubler, [Heights in Diophantine Geometry](https://doi.org/10.1017/CBO9780511542879). Cambridge University Press, 2006; §§2.8–2.9 and Appendix C.
- **Bombieri–Vaaler**: E. Bombieri and J. D. Vaaler, [On Siegel's lemma](https://doi.org/10.1007/BF01393823). Inventiones Mathematicae 73 (1983), 11–32.
- **Yu 1994**: Kunrui Yu, [Linear forms in p-adic logarithms III](http://archive.numdam.org/article/CM_1994__91_3_241_0.pdf). Compositio Mathematica 91 (1994) 241-276 (numdam).
- **Yu 1990**: Kunrui Yu, [Linear forms in p-adic logarithms II](http://archive.numdam.org/article/CM_1990__74_1_15_0.pdf). Compositio Mathematica 74 (1990) 15-113 (numdam).
- **BMS06**: Yann Bugeaud, Maurice Mignotte, Samir Siksek, [Classical and modular approaches to exponential Diophantine equations I. Fibonacci and Lucas perfect powers](https://arxiv.org/abs/math/0403046). Annals of Mathematics 163 (2006) 969-1018.
- **Zhao**: Yuyang Zhao (astrainfinita), [Lindemann–Weierstrass formalization](https://github.com/leanprover-community/mathlib4/pull/28013). Source implementation, commit 5a0057ccc26b13a4e361f503f5f765bf56a8d353.
- **BG96**: Yann Bugeaud and Kálmán Győry, [Bounds for the solutions of unit equations](http://matwbn.icm.edu.pl/ksiazki/aa/aa74/aa7416.pdf). Acta Arithmetica 74 (1996), 67-80.
- **BEG13**: Attila Bérczes, Jan-Hendrik Evertse and Kálmán Győry, [Effective results for hyper- and superelliptic equations over number fields](https://arxiv.org/abs/1301.7168). arXiv:1301.7168v1 (30 January 2013).
- **Tzanakis–de Weger**: N. Tzanakis and B. M. M. de Weger, [How to explicitly solve a Thue-Mahler equation](https://www.numdam.org/item/CM_1992__84_3_223_0.pdf). Compositio Mathematica 84 (1992), 223-288.
- **B06**: F. Beukers, [A refined version of the Siegel-Shidlovskii theorem](https://arxiv.org/abs/math/0405549). arXiv:math/0405549v3 (6 August 2004).
- **Singer**: Michael F. Singer, [Introduction to the Galois Theory of Linear Differential Equations](https://singer.math.ncsu.edu/papers/LMSlectures.pdf), §1.3, pp.10–19 (arXiv:0712.4124).
- **B08**: Frits Beukers, [E-functions and G-functions (lecture notes, Arizona Winter School 2008)](https://www.math.arizona.edu/~swc/aws/2008/08BeukersNotesDraft.pdf). draft of 26 February 2008.
- **Fischler–Rivoal**: S. Fischler and T. Rivoal, [On Siegel's problem for E-functions](https://arxiv.org/abs/1910.06817). arXiv:1910.06817v3 (4 June 2020).
- **Fukshansky**: Lenny Fukshansky, [Siegel’s lemma with additional conditions](https://arxiv.org/abs/math/0409375), arXiv:math/0409375v3, §3, equation (17), p.6.
- **Schmidt 1967**: W. M. Schmidt, [On heights of algebraic subspaces and diophantine approximations](https://annals.math.princeton.edu/1967/85-3/p04), Annals of Mathematics 85 (1967), 430–472, §3, Theorem 1.
- **AF22**: Boris Adamczewski and Colin Faverjon, [A new proof of Nishioka’s theorem in Mahler’s method](https://arxiv.org/abs/2210.14528), §§2–4 and Appendix A.
- **Nishioka**: Kumiko Nishioka, [Mahler Functions and Transcendence](https://doi.org/10.1007/BFb0093672), Lecture Notes in Mathematics 1631 (1996), Theorem 5.1.7.
- **AF17**: Boris Adamczewski and Colin Faverjon, [Méthode de Mahler : relations linéaires, transcendance et applications aux nombres automatiques](https://arxiv.org/abs/1508.07158). arXiv:1508.07158v2 (28 October 2016).
- **Kirby**: Jonathan Kirby, [The theory of the exponential differential equations of semiabelian varieties](https://arxiv.org/abs/0708.1352). arXiv:0708.1352v3, text dated 9 November 2021.
- **BT**: Benjamin Bakker and Jacob Tsimerman, [Lectures on the Ax–Schanuel conjecture](https://benjamin-bakker.github.io/montreal.pdf). Lecture notes.
- **Waldschmidt, periods**: Michel Waldschmidt, [Transcendence of periods: the state of the art](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/TranscendencePeriods.pdf). Pure and Applied Mathematics Quarterly 2 (2006), no. 2, 435-463.
- **André**: Yves André, [Solution algebras of differential equations and quasi-homogeneous varieties: a new differential Galois correspondence](https://arxiv.org/abs/1107.1179). arXiv:1107.1179v2 (14 July 2012).

- **Roy–Thunder**: D. Roy and J. L. Thunder, [An absolute Siegel's Lemma](https://gdz.sub.uni-goettingen.de/id/PPN243919689_0476), J. reine angew. Math. 476 (1996), 1–26, §§1–6.
- **Schmidt small points**: W. M. Schmidt, [Heights of points on subvarieties of G_m^n](https://doi.org/10.1017/CBO9780511662003.008), Number Theory, London Math. Soc. Lecture Note Ser. 235 (1996), 157–188, Theorem 4.
- **Fonseca**: T. J. Fonseca, [A geometric introduction to transcendence questions on values of modular forms](https://arxiv.org/abs/2011.14401), §§2.2,3.1–3.3.
- **Nesterenko–Philippon**: Y. V. Nesterenko and P. Philippon (eds.), *Introduction to algebraic independence theory*, Lecture Notes in Mathematics 1752 (2001), Chapter 3, §§2–3 and Lemma 3.3.
- **Philippon**: P. Philippon, [Critères pour l'indépendance algébrique](https://www.numdam.org/item/PMIHES_1986__64__5_0/), Publications Mathématiques de l'IHÉS 64 (1986), 5–52, Theorem 1.
- **Philippon 1991**: Patrice Philippon, [Sur des hauteurs alternatives I](https://eudml.org/doc/164780). Math. Ann. 289 (1991), 255–283.
- **BGS94**: Jean-Benoît Bost, Henri Gillet and Christophe Soulé, [Heights of projective varieties and positive Green forms](https://doi.org/10.1090/S0894-0347-1994-1260106-X). J. Amer. Math. Soc. 7 (1994), 903–1027.
- **Bost 2001**: Jean-Benoît Bost, [Algebraic leaves of algebraic foliations over number fields](http://www.numdam.org/item/PMIHES_2001__93__161_0/). Publ. Math. IHÉS 93 (2001), 161–221.
- **Gaudron**: Éric Gaudron, [Pentes des fibrés vectoriels adéliques sur un corps global](http://www.numdam.org/item/RSMUP_2008__119__21_0/). Rend. Sem. Mat. Univ. Padova 119 (2008), 21–95.
- **CDT**: Frank Calegari, Vesselin Dimitrov and Yunqing Tang, [The unbounded denominators conjecture](https://doi.org/10.1090/jams/1053). J. Amer. Math. Soc. 38 (2025), 627–702; [author's copy](https://www.math.uchicago.edu/~fcale/papers/UDC.pdf); arXiv:2109.09040. Cited by journal page.
- **Katz 1970**: N. M. Katz, [Nilpotent connections and the monodromy theorem: applications of a result of Turrittin](https://www.numdam.org/item/PMIHES_1970__39__175_0/), Publications Mathématiques de l'IHÉS 39 (1970), 175–232; (9.1), Theorems 11.9, 11.10 and 13.0.
- **DGS94**: B. Dwork, G. Gerotto and F. J. Sullivan, [An introduction to G-functions](https://doi.org/10.1515/9781400882540), Annals of Mathematics Studies 133, Princeton University Press (1994); Theorem VII.2.1 and VII.2.(2.1), (2.3), pp. 226–227, cited at the locators CDT gives in the proof of its Theorem 7.3.3.
