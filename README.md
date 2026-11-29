# scam_detector_kr

A knowledge-based scam detector written in Prolog. It checks a message against a set of scam warning signs, says whether it is likely a scam, and can explain why.

This is a group project for the Knowledge Representation and Reasoning (KRR) unit.

## The problem

Online scams and digital fraud are part of daily life in Kenya. Mobile money gives scammers a direct way to reach people and take their money in seconds, and students and young people looking for opportunities are easy targets. Victims often feel ashamed and do not report it, so the scammers keep going.

Scammers change their stories, but the tricks behind them stay similar: they create urgency, pretend to be someone trustworthy, ask for money or secret details, and push you to skip thinking. Most people do not have the time or the knowledge to spot these signs every time, and many have nobody to ask.

## Our approach

Spotting a scam is a knowledge and reasoning problem. An experienced person looks at a message and mentally runs a set of rules: does it create urgency, does it ask for a PIN, does it come from an unknown number? The more of these are true, the more likely it is a scam.

This project writes that knowledge down once, as facts and rules, and lets Prolog reason with it:

- **Facts** describe a message, for example `asks_for(msg_c1, money).` or `creates_urgency(msg_c1).`
- **Rules** turn warning signs into red flags, for example:

```prolog
red_flag(M) :- claims_to_be(M, customer_care), asks_for(M, pin).
likely_scam(M) :- red_flag(M).
```

- **`red_flag(M, Reason)`** also gives a reason, and **`explain_scam(M, Reasons)`** collects the reasons into a list, so the system can show why a message looks suspicious.

Predicate names shared by the whole group: `asks_for/2`, `creates_urgency/1`, `from_unknown_sender/1`, `claims_to_be/2`, `red_flag/1`, `red_flag/2` and `likely_scam/1`.

## Scam types covered

| Scam type | What the rules look for |
| --- | --- |
| Fake M-Pesa "sent by mistake" | An unknown sender asking for money back, or a claim of a mistaken payment with no M-Pesa confirmation |
| Fake M-Pesa reversal | A claimed wrong transfer, an unknown sender, or an urgent request for money |
| Phishing links | A link whose domain does not match, a request for a PIN or password, or urgency combined with a link |
| Impersonation of relatives or customer care | A "relative" from an unknown number asking for money, "customer care" asking for a PIN, or an impersonator rushing you for money |
| Fake investment schemes | Promises of high returns, urgency or an unknown sender combined with a request for money, or an unverified endorsement |

## Team

Built together by the KRR group:

- Elvis
- Zawadi
- Ray
- Tabitha
- Charles

## Repository structure

```
scam_detector_kr/
├── .gitattributes        tells GitHub the .pl files are Prolog
├── README.md
└── knowledge_base.pl     the merged knowledge base
```

## How to run

You need [SWI-Prolog](https://www.swi-prolog.org/). In a terminal, from the folder with the file:

```
swipl knowledge_base.pl
```

You can also paste the file into [SWISH](https://swish.swi-prolog.org/) and run the queries there without installing anything.

## Example queries

```prolog
?- likely_scam(msg_c1).      % a "relative" asking for money from an unknown number
true.

?- likely_scam(msg_c3).      % a normal message from a relative
false.

?- likely_scam(msg_inv3).    % a normal message from a known contact
false.

?- setof(X, likely_scam(X), L).
L = [mpesa1, mpesa3, msg_c1, msg_c2, msg_inv1, msg_inv2, phish1, phish2, rev1].
```

`setof` lists each flagged message once. Plain `likely_scam(X)` repeats a message for every rule it matches.

## Limitations

- The system only knows the patterns that were written down. A scam with a new pattern is not flagged until someone adds a rule.
- There is no confidence score. A message either matches a rule or it does not.
- The sample messages are short and made up, so real messages would need more rules and more testing.

## AI use declaration

**Tools:** ChatGPT (OpenAI), Claude (Anthropic), and Gemini (Google).

AI assistance with learning, development, testing, and integration of the group's Prolog knowledge base:

- Drafting and refining facts and rules in plain English to describe warning signs associated with scam messages, including fake M-Pesa reversal messages and fake investment schemes.
- Translating facts and rules into Prolog, including use of the required `red_flag/2` predicate pattern to maintain consistency with the group's format.
- Drafting the merged `group.pl` file and combined statements document, which the group checked, ran, and corrected, and suggesting how to divide the work, arrange the video order, and organize the repository.
- Explaining predicate calculus, Prolog fundamentals (variables, facts, rules, `:-`, the comma as AND, and `\+`), and the logic symbols ∀ and ∧, including how facts, rules, and deduction connect to the scam-detection problem.
- Explaining the purpose of `red_flag(M, Reason)` and how the system identifies and provides reasons why a message may be suspicious.
- Explaining why the merged Prolog file needed a `discontiguous` directive, and reviewing compatibility between sections. This review identified a `red_flag/1` versus `red_flag/2` mismatch, clashing message names, and spelling/typing errors.
- Assisting with testing the knowledge base in SWI-Prolog by explaining queries such as `red_flag(msg1, Reason)`, retrieving multiple solutions using the semicolon, and reviewing positive scam cases, negative/clean messages, and merged knowledge-base checks.
- Helping interpret SWI-Prolog output and warnings, including warnings about redefined static procedures, and troubleshooting rules such as `likely_scam/1` and `explain_scam/2` after code was run and tested.
