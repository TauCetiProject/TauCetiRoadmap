# Progress log: ProjectiveConfigurationTheorems

An append-only record of what landed on the ProjectiveConfigurationTheorems roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"bcc18a939fa63abd28d04ef50921a4b0dd4cea20","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#13344"],"roadmap":"ProjectiveConfigurationTheorems","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
## ProjectiveConfigurationTheorems: 2026-12-07 to 2026-12-07 (`bcc18a9` to `faebe01`)

The roadmap's first headline result has landed: [Desargues' theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Desargues.html#Projectivization.desargues) in the projective space of a module over any division ring. It says that two triangles in perspective from a point, with corresponding sides on distinct lines, are in perspective from a line (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/13344). This is item 1.1 of the roadmap. The README asks for no bound on the dimension and allows the centre to be a vertex, and the docstring is consistent with that; the declaration list does not show the full signature.

Alongside it came a small layer of collinearity facts for projective points that the proof uses and later items will need. The [line through two distinct points is two-dimensional](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collinear.html#Projectivization.finrank_submodule_sup_submodule), three points are collinear [exactly when the third lies on the line through the first two](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collinear.html#Projectivization.isCollinear_triple_iff_submodule_le_sup), and two distinct lines [meet in at most one point](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collinear.html#Projectivization.meet_unique). A normalisation lemma rewrites a third point on the line through `o` and `a` with representatives `w` and `o.rep + w`. That is the rescaling step in the coordinate proof of Desargues. Pappus' theorem and its commutativity criterion, Fano's theorem, and the later layers have not started.
