---- MODULE Contract ----
\* sync: a41edd127c6f44dc5519a3cc78921d506ba95814
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a41edd1
\* anchor accepted: verification/model.k:5@a41edd1
\* anchor post: verification/model.k:5@a41edd1
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,7,9,12,14,17,19}
Observed == {2,4,7,9,12,14,17,19}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a41edd1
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
