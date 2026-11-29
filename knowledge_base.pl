% KRR project: online scams and digital fraud
:- dynamic has_mpesa_confirmation/1.
:- discontiguous red_flag/1, red_flag/2, asks_for/2,
   creates_urgency/1, from_unknown_sender/1, claims_to_be/2,
   claims_sent_by_mistake/1, asks_to_send_back/1.

% ---- 1. M-Pesa sent by mistake----
claims_sent_by_mistake(mpesa1).
from_unknown_sender(mpesa1).
asks_to_send_back(mpesa1).
creates_urgency(mpesa1).
claims_sent_by_mistake(mpesa2).
asks_to_send_back(mpesa2).
has_mpesa_confirmation(mpesa2).
claims_sent_by_mistake(mpesa3).

red_flag(M) :- asks_to_send_back(M), from_unknown_sender(M).
red_flag(M) :- claims_sent_by_mistake(M),
    \+ has_mpesa_confirmation(M).

% ---- 2. M-Pesa reversal----
claims_wrong_transfer(rev1).
asks_to_return_money(rev1).
from_unknown_sender(rev1).
creates_urgency(rev1).
asks_for(rev1, money).

red_flag(M, wrong_transfer_claim) :- claims_wrong_transfer(M).
red_flag(M, unknown_sender) :- from_unknown_sender(M).
red_flag(M, urgent_money_request) :-
    creates_urgency(M), asks_for(M, money).

% ---- 3. Phishing links ----
has_link(phish1).
has_link(phish2).
has_link(phish3).
claims_to_be(phish1, bank).
claims_to_be(phish2, kra).
domain_mismatch(phish1).
domain_mismatch(phish2).
creates_urgency(phish1).
asks_for(phish1, password).
asks_for(phish2, pin).

red_flag(X) :- has_link(X), domain_mismatch(X).
red_flag(X) :- asks_for(X, pin).
red_flag(X) :- asks_for(X, password).
red_flag(X) :- creates_urgency(X), has_link(X).
red_flag(X) :- claims_to_be(X, bank), asks_for(X, password).

% ---- 4. Impersonation ----
claims_to_be(msg_c1, relative).
from_unknown_sender(msg_c1).
asks_for(msg_c1, money).
creates_urgency(msg_c1).
claims_to_be(msg_c2, customer_care).
asks_for(msg_c2, pin).
claims_to_be(msg_c3, relative).

red_flag(M) :- claims_to_be(M, relative),
    from_unknown_sender(M), asks_for(M, money).
red_flag(M) :- claims_to_be(M, customer_care), asks_for(M, pin).
red_flag(M) :- claims_to_be(M, _), creates_urgency(M),
    asks_for(M, money).

% ---- 5. Fake investments ----
promises_high_return(msg_inv1).
asks_for(msg_inv1, money).
creates_urgency(msg_inv1).
from_unknown_sender(msg_inv1).
claims_endorsement(msg_inv2).
unverified_claim(msg_inv2).
asks_for(msg_inv2, money).
from_known_contact(msg_inv3).

red_flag(M, 'Promises high investment returns and asks for money') :-
    promises_high_return(M), asks_for(M, money).
red_flag(M, 'Creates urgency while asking for money') :-
    creates_urgency(M), asks_for(M, money).
red_flag(M, 'Asks for money from an unknown sender') :-
    asks_for(M, money), from_unknown_sender(M).
red_flag(M, 'Claims unverified endorsement while asking for money') :-
    claims_endorsement(M), unverified_claim(M), asks_for(M, money).

% ---- Shared ----
red_flag(M) :- red_flag(M, _).
likely_scam(M) :- red_flag(M).
explain_scam(M, Reasons) :-
    findall(R, red_flag(M, R), Reasons), Reasons \= [].
