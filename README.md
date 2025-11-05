# Janecoin

SIP-010 fungible token implemented in Clarity using Clarinet.

## Prerequisites
- Clarinet >= 3.x (Linux/macOS)
  - Check: `clarinet --version`
  - Install (Linux): see https://github.com/hirosystems/clarinet or use the install script.

## Project layout
- `Clarinet.toml` — project manifest
- `contracts/sip010-ft-trait.clar` — local SIP-010 trait
- `contracts/janecoin.clar` — Janecoin contract (SIP-010 compliant)

## Quick start
```bash
# Type-check all contracts
clarinet check

# Open Clarinet console (interactive devnet)
clarinet console
```

### In the console
```clarity
# Set the owner once (only first call succeeds)
::set-owner '<PRINCIPAL>

# Mint tokens as owner
::mint u1000 '<RECIPIENT_PRINCIPAL>

# Transfer tokens (caller must be the sender)
::transfer u100 'SENDER_PRINCIPAL 'RECIPIENT_PRINCIPAL none

# Inspect balances and supply
::get-balance 'PRINCIPAL
::get-total-supply
```

Replace placeholders with devnet principals (e.g., `wallet_1`, `wallet_2` in the console, or concrete ST addresses).

## Contract interface
The contract implements the SIP-010 core trait:
- `transfer(amount, sender, recipient, memo)` -> `(response bool uint)`
- `get-balance(owner)` -> `uint`
- `get-total-supply()` -> `(optional uint)`
- `get-decimals()` -> `uint` (6)
- `get-symbol()` -> `(optional string-utf8 32)` ("JANE")
- `get-name()` -> `(optional string-utf8 32)` ("Janecoin")
- `get-token-uri()` -> `(optional string-utf8 256)`

Owner-gated helpers:
- `set-owner(new-owner)` — callable once to set the token admin
- `mint(amount, recipient)` — only owner can mint

## Notes
- The contract uses Clarity built-ins (`define-fungible-token`, `ft-transfer?`, `ft-get-balance`, `ft-get-supply`).
- `transfer` requires `tx-sender == sender` for authorization.
