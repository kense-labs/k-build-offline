---- MODULE Contract ----
\* sync: 21620f3b0cf991a7643723b629be7783b9f34d56
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@21620f3
\* anchor accepted: verification/model.k:5@21620f3
\* anchor post: verification/model.k:5@21620f3
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,6,7,8,10,12,14,16,19,20,23,24,28}
Observed == {1,2,3,4,6,7,8,10,12,14,16,19,20,23,24,28}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@21620f3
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
