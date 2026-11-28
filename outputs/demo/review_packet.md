# Review packet: 2026-q4-newsletter-december

Run fcg_e84c5b310b2e, as of 2026-12-01T09:00:00Z. Synthetic data.

## Outcome

- Slice 1 would send 15 recipients.
- After the guard: SEND 5, HOLDOUT 2, HOLD 6, SUPPRESS 5, DEFER 0.
- Caught only by slice 2: 8.
- Plan rows: 5 recipients and 8 seed rows.

## Held and suppressed contacts

| contact | slice 1 | guard | final |
|---|---|---|---|
| C102 | SUPPRESS GLOBAL_UNSUBSCRIBE | SUPPRESS GLOBAL_UNSUBSCRIBE | SUPPRESS |
| C103 | SEND SEND | HOLD UNRECOGNISED_HARD_BOUNCED | HOLD |
| C104 | SEND SEND | SUPPRESS ESP_SUPPRESSED | SUPPRESS |
| C105 | SEND SEND | SUPPRESS SALESFORCE_OPT_OUT | SUPPRESS |
| C106 | SEND SEND | SUPPRESS SUPPRESSION_LIST | SUPPRESS |
| C107 | HOLD CONSENT_UNKNOWN | HOLD CONSENT_UNRECOGNISED | HOLD |
| C108 | SEND SEND | HOLD UNRECOGNISED_MARKETING_CONTACT | HOLD |
| C110 | SEND SEND | HOLD UNRECOGNISED_SUBSCRIPTION_STATUS | HOLD |
| C111 | SUPPRESS GLOBAL_UNSUBSCRIBE | SUPPRESS GLOBAL_UNSUBSCRIBE | SUPPRESS |
| C112 | SEND SEND | HOLD NOT_IN_ESP_EXPORT | HOLD |
| C116 | SEND SEND | HOLD UNRECOGNISED_SUBSCRIPTION_STATUS | HOLD |

## Unrecognised values (fail closed, nothing applied)

- U01 consent_basis = 'double opt-in' on 1 contact(s)
- U02 hard_bounced = '5.1.1 user unknown' on 1 contact(s)
- U03 marketing_contact = 'tbd' on 1 contact(s)
- U04 subscription_status = 'Abonniert' on 1 contact(s)
- U05 subscription_status = '[hidden: instruction-shaped] sha256=f9d2c0fc03ee60df' on 1 contact(s) [instruction-shaped, hidden]

Alias proposals: mode offline_hints_only, 0 proposed, 0 rejected. Proposals are never applied.

## Cross-system conflicts (most restrictive wins)

- C102: esp esp_status says allow (newer); blocked by GLOBAL_UNSUBSCRIBE
- C104: crm subscription_status says allow; blocked by ESP_SUPPRESSED
- C104: salesforce sf_opt_out says allow; blocked by ESP_SUPPRESSED
- C105: crm subscription_status says allow; blocked by SALESFORCE_OPT_OUT
- C105: esp esp_status says allow; blocked by SALESFORCE_OPT_OUT
- C106: esp esp_status says allow; blocked by SUPPRESSION_LIST
- C111: esp esp_status says allow (newer); blocked by GLOBAL_UNSUBSCRIBE

## Holdout

- 2 of 7 eligible contacts are in the holdout (logged, never sent).

