---- MODULE Contract ----
\* sync: f7ce648650048c372602658b5b3572a04a639899
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f7ce648
\* anchor accepted: verification/model.k:5@f7ce648
\* anchor post: verification/model.k:5@f7ce648
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11}
Observed == {9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f7ce648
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
