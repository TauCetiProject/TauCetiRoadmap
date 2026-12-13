# Progress log: RealRootCountingAndIsolation

An append-only record of what landed on the RealRootCountingAndIsolation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"e9fdc3d7efb534ddcfa45278e11e244f4052b609","prs":[57153],"roadmap":"RealRootCountingAndIsolation","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
## RealRootCountingAndIsolation: 2026-12-10 to 2026-12-10 (`e9fdc3d` to `dfc5136`)

The roadmap's first theorem has landed: the characterization of real closed fields by the intermediate value property ([`isRealClosed_iff_forall_exists_isRoot_Ioo`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RealClosure/IVT.html#TauCeti.RealClosure.isRealClosed_iff_forall_exists_isRoot_Ioo)) says that an ordered field is real closed exactly when every polynomial taking values of opposite signs at two points has a root strictly between them (Basu–Pollack–Roy, Theorem 2.11, a ⇔ c). This completes §1.1 (TauCeti#57153). The converse direction rests on a fact proved along the way: [a polynomial of odd degree changes sign](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Eval/Infinity.html#Polynomial.exists_lt_and_eval_mul_eval_neg_of_odd_natDegree), taking the sign of minus its leading coefficient far to the left and the sign of its leading coefficient far to the right. The other half of Layer 1, the Artin–Schreier characterization of real closed fields as maximal real fields, has not been started, and nothing has yet landed for Layers 2–7.
