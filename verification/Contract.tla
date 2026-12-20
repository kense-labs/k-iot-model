---- MODULE Contract ----
\* sync: 4ca6d0e9c4925947dbb8f38691317ec4c0bcba8f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4ca6d0e
\* anchor accepted: verification/model.k:5@4ca6d0e
\* anchor post: verification/model.k:5@4ca6d0e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,11}
Observed == {6,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4ca6d0e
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
