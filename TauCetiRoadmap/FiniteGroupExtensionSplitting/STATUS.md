<!--tauceti-status:v1 {"roadmap":"FiniteGroupExtensionSplitting","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"506ab138794a6a9500f54b15287acabe976480145fb5b46d80550254f731bc65","roadmap":"FiniteGroupExtensionSplitting","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: FiniteGroupExtensionSplitting

This file documents the status of the FiniteGroupExtensionSplitting roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. The roadmap's four main theorems are proved: Gaschütz's splitting theorem, its Sylow form, the invariant-complement theorem and the cohomological splitting criterion. The README's main counterexamples, including Baer's, are formal theorems too. What remains is a single worked check and use downstream.

### Named results

- **Gaschütz's splitting theorem**: suppose an abelian normal subgroup N has a complement inside a subgroup H whose index is prime to |N|. Then N has a complement in G, without assuming solvability, centrality, or that |N| is coprime to [G : N] ([`exists_isComplement'_of_coprime_index`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Gaschutz.html#Subgroup.IsLocalComplement.exists_isComplement'_of_coprime_index)). A cohomological version only needs the index to be prime to the exponent of N ([`exists_isComplement'_of_coprime_exponent`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Quotient/Restriction.html#Subgroup.IsLocalComplement.exists_isComplement'_of_coprime_exponent)).
- **Sylow detection of complements**: an abelian normal p-subgroup has a complement in G if and only if it has one in a Sylow p-subgroup ([`exists_isComplement'_iff_sylow`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Sylow.html#IsPGroup.exists_isComplement'_iff_sylow)).
- **The invariant-complement theorem**: let a finite q-group A act on W and preserve an abelian normal p-subgroup N, with p ≠ q. If N has a complement in a Sylow p-subgroup, then it has an A-stable complement in W. No coprimality of |A| and |W| is needed ([`exists_invariant_complement`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Invariant/Basic.html#Subgroup.exists_invariant_complement)). It is also proved in an [internal form](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Invariant/Internal.html#Subgroup.exists_invariant_local_complement) for subgroups of a larger group.
- **The cohomological splitting criterion**: for any group, an abelian normal subgroup N has a complement exactly when the class of the quotient extension in H²(G ⧸ N, N) vanishes ([`exists_complement_iff_cohomologyClass_eq_zero`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Quotient/Cohomology.html#Subgroup.exists_complement_iff_cohomologyClass_eq_zero)). Combined with the restriction formula for that class, it gives a second proof of Gaschütz's theorem.
- **Baer's counterexample**: in the central product SL(2, 3) ∗ C₄, Q₈ has a complement in the Sylow 2-subgroup but none in the whole group. So Gaschütz's theorem needs N to be abelian ([`exists_not_isMulCommutative_and_isLocalComplement_and_not_exists_isComplement'`](https://taucetiproject.org/docs/TauCeti/Examples/GroupTheory/Complement/BaerCounterexample.html#TauCeti.exists_not_isMulCommutative_and_isLocalComplement_and_not_exists_isComplement')).

### Notable definitions and infrastructure

- **The crossed-projection dictionary**: complements of N correspond to normalized crossed maps G → N, with a complement corresponding to its projection onto N ([`crossedProjectionEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/CrossedProjection.html#Subgroup.crossedProjectionEquiv)). The [local version](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/CrossedProjection.html#Subgroup.localCrossedProjectionEquiv) does the same on an intermediate subgroup H and is compatible with conjugation and restriction. This dictionary is what turns the existence of complements into a question about cocycles.
- **The crossed transfer** ([`crossedTransfer`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Transfer/Crossed.html#TauCeti.crossedTransfer)): a twisted transfer that moves crossed homomorphisms from a finite-index subgroup up to G. On N it raises elements to the power [G : H], and that is where coprimality enters.
- **The Gaschütz complement** ([`gaschutzComplement`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Complement/Gaschutz.html#Subgroup.IsLocalComplement.gaschutzComplement)): the zero locus of the normalized crossed transfer of a local complement's projection. It gives the complement explicitly, and it is well defined up to conjugation by N.

### Roadmap coverage

All four layers are done. Layer 0 has local and global complements and the splitting dictionaries, including the [local one](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Quotient/Local.html#Subgroup.localQuotientSplittingEquiv) for intermediate subgroups. Layer 1 has the crossed-projection criterion, equivariance and restriction, and §1.5 on intermediate subgroups. Layer 2 has the crossed transfer, Gaschütz's theorem and the cohomological route. Layer 3 has Sylow detection and both forms of the invariant-complement theorem. Most of the README's checks are formal:
- S₃ over A₃, and A₄ over V₄;
- C₄ over C₂, with C₄ × C₃ as the control for the local-complement hypothesis;
- the dihedral and quaternion classes in H²(C₂, C₂ₙ);
- non-splitting for the centre of SL₂(R);
- Baer's counterexample;
- both sharpness examples for the invariant-complement theorem.

The A₄ instance of §3.2 is effectively covered: a point stabilizer is [the unique complement of V₄ it normalizes](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Alternating/KleinFour.html#TauCeti.isComplement'_kleinFour_and_stabilizer_le_normalizer_iff), and any two complements are [conjugate by a unique element of V₄](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Alternating/KleinFour.html#TauCeti.existsUnique_kleinFour_conj_smul_eq).

## The frontier

- **The S₄ check of the internal form**: §3.3 asks for W = A₄ inside S₄ with A = ⟨(1 2 3)⟩, giving D = ⟨(1 2 3)⟩. I searched the index and found no declaration stating this instance. The equivalent A₄ uniqueness statement exists, so this is an illustration, not a milestone.
- **Downstream use**: the README names local finite group theory beyond the Schur–Zassenhaus range as the consumer of these complement-existence theorems. Nothing in the supplied material shows them being used there yet.
