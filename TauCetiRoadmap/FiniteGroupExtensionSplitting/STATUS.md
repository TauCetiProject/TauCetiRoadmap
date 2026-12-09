<!--tauceti-status:v1 {"roadmap":"FiniteGroupExtensionSplitting","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"9a902ef2c6902cf83820c5ec11de5e62247df11f225525b71576b932fbfd74ce","roadmap":"FiniteGroupExtensionSplitting","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: FiniteGroupExtensionSplitting

This file documents the status of the FiniteGroupExtensionSplitting roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. The four headline theorems are proved: Gaschütz's splitting theorem, its Sylow form, the invariant-complement theorem and the cohomological splitting criterion. The last missing piece of Layer 1 has also landed, and the README's main counterexamples, including Baer's non-abelian one, are now formal theorems.

### Named results

- **Gaschütz's splitting theorem** — if an abelian normal subgroup N has a complement inside a subgroup H whose index is prime to |N|, then N has a complement in G. Solvability, centrality and coprimality of |N| with [G : N] are not assumed ([`exists_isComplement'_of_coprime_index`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Gaschutz.html#Subgroup.IsLocalComplement.exists_isComplement'_of_coprime_index)). A cohomological version only needs the index to be prime to the exponent of N ([`exists_isComplement'_of_coprime_exponent`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Quotient/Restriction.html#Subgroup.IsLocalComplement.exists_isComplement'_of_coprime_exponent)).
- **Sylow detection of complements** — an abelian normal p-subgroup has a complement in G if and only if it has one in a Sylow p-subgroup ([`exists_isComplement'_iff_sylow`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Sylow.html#IsPGroup.exists_isComplement'_iff_sylow)).
- **The invariant-complement theorem** — let a finite q-group A act on W and preserve an abelian normal p-subgroup N, with p ≠ q. If N is complemented in a Sylow p-subgroup, then N has an A-stable complement in W. No coprimality of |A| and |W| is needed, while p ≠ q and the stability of N are both necessary ([`exists_invariant_complement`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Invariant/Basic.html#Subgroup.exists_invariant_complement)).
- **The cohomological splitting criterion** — for any group, an abelian normal N has a complement exactly when the class of the quotient extension in H²(G ⧸ N, N) vanishes ([`exists_complement_iff_cohomologyClass_eq_zero`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Quotient/Cohomology.html#Subgroup.exists_complement_iff_cohomologyClass_eq_zero)). Together with the restriction formula for that class, it gives a second proof of Gaschütz's theorem.
- **Baer's counterexample** — in the central product SL(2, 3) ∗ C₄ of order 48, the normal subgroup Q₈ has a complement in the Sylow 2-subgroup of index 3 but none in the whole group. This shows that Gaschütz's theorem needs N to be abelian ([`exists_not_isMulCommutative_and_isLocalComplement_and_not_exists_isComplement'`](https://taucetiproject.org/docs/TauCeti/Examples/GroupTheory/Complement/BaerCounterexample.html#TauCeti.exists_not_isMulCommutative_and_isLocalComplement_and_not_exists_isComplement')).

### Notable definitions and infrastructure

- **The Gaschütz complement** ([`gaschutzComplement`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Gaschutz.html#Subgroup.IsLocalComplement.gaschutzComplement)) — the zero locus of the crossed transfer of a local complement's projection, normalized by an inverse of [G : H] modulo |N|. It makes the complement explicit, and it is well defined up to conjugation by N. Every complement containing the local one arises this way.
- **The crossed transfer** ([`crossedTransfer`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Transfer/Crossed.html#TauCeti.crossedTransfer)) — a twisted transfer that moves crossed homomorphisms from a finite-index subgroup up to G. On N it raises elements to the power [G : H], which is what lets coprimality be used.
- **The local crossed-projection dictionary** ([`localCrossedProjectionEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/CrossedProjection.html#Subgroup.localCrossedProjectionEquiv)) — local complements of N in H correspond to normalized crossed maps H → N. It is compatible with conjugation and restriction. Under it, conjugating a complement by an element of N matches adding a principal crossed map, on any intermediate subgroup.

### Roadmap coverage

Layers 0, 2 and 3 were already done, and Layer 1 is now done too. Its last item, §1.5 for normalized crossed maps on an intermediate subgroup H, is proved ([`map_subtype_zeroLocus_add_smul_sub`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/CrossedProjection.html#Subgroup.map_subtype_zeroLocus_add_smul_sub)). Most of the README's checks are now formalized:
- S₃ over A₃, A₄ over V₄ and C₄ over C₂;
- the C₄ × C₃ control showing that the local-complement hypothesis is needed;
- the separation of D₈ from Q₈ in H²(C₂, C₄), via the general statement for C₂ₙ;
- the non-splitting of the centre of SL₂(R) and of Q₈;
- Baer's counterexample;
- both sharpness examples for the invariant-complement theorem.

Whether the remaining A₄-based checks of §3.2–§3.3 are formalized is not established here.

## The frontier

- **Downstream use** — the README names local finite group theory beyond the Schur–Zassenhaus range as the consumer of these complement-existence theorems. Nothing here has been consumed yet in the supplied material.
- **Remaining worked checks** — the README's A₄ instances of the invariant-complement theorem are one example. In A₄ with A = C₃ acting through (1 2 3), ⟨(1 2 3)⟩ should be the unique A-stable complement of V₄, including in the internal form inside S₄. These are illustrations, not milestones.
