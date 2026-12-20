---- MODULE Contract ----
\* sync: 4353be707c213c7a4e5f55874b22f37fc7dbea97
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4353be7
\* anchor accepted: verification/model.k:5@4353be7
\* anchor post: verification/model.k:5@4353be7
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7}
Observed == {3,4,5,6,7}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4353be7
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
