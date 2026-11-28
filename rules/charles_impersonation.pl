% Impersonation of relatives or customer care

:- discontiguous claims_to_be/2, asks_for/2, creates_urgency/1, from_unknown_sender/1.

% Sample messages

% msg_c1: "Hi Mum, this is my new number. Send 5000 now, it's urgent."
claims_to_be(msg_c1, relative).
from_unknown_sender(msg_c1).
asks_for(msg_c1, money).
creates_urgency(msg_c1).

% msg_c2: "Safaricom Care: confirm your M-Pesa PIN to avoid suspension."
claims_to_be(msg_c2, customer_care).
asks_for(msg_c2, pin).

% msg_c3: "Hi, it's your cousin. Are you home tonight?"
claims_to_be(msg_c3, relative).

% Rules (impersonation)

% Rule 1: unknown number claiming to be a relative and asking for money
red_flag(M) :-
    claims_to_be(M, relative),
    from_unknown_sender(M),
    asks_for(M, money).

% Rule 2: "customer care" asking for a PIN
red_flag(M) :-
    claims_to_be(M, customer_care),
    asks_for(M, pin).

% Rule 3: pretends to be someone trusted, rushes you and asks for money
red_flag(M) :-
    claims_to_be(M, _),
    creates_urgency(M),
    asks_for(M, money).
