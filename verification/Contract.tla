---- MODULE Contract ----
\* sync: 54774416b9cfd93c26dc76c76b7c46c865b33fd9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5477441
\* anchor accepted: verification/model.k:5@5477441
\* anchor post: verification/model.k:5@5477441
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,15,16,17}
Observed == {9,10,15,16,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5477441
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
