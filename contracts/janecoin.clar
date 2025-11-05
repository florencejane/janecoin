;; Janecoin SIP-010-compatible fungible token

(impl-trait .sip010-ft-trait.sip010-ft-trait)

(define-fungible-token janecoin)

(define-data-var owner (optional principal) none)

(define-constant ERR-NOT-AUTHORIZED u100)
(define-constant ERR-OWNER-ALREADY-SET u101)
(define-constant ERR-OWNER-NOT-SET u102)

;; --- SIP-010 Read-onlys ---
(define-read-only (get-decimals) u6)
(define-read-only (get-symbol) (some "JANE"))
(define-read-only (get-name) (some "Janecoin"))
(define-read-only (get-token-uri) (some "https://example.com/janecoin.json"))

(define-read-only (get-balance (who principal))
  (ft-get-balance janecoin who)
)

(define-read-only (get-total-supply)
  (some (ft-get-supply janecoin))
)

;; --- Core transfer ---
(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
  (begin
    (asserts! (is-eq tx-sender sender) ERR-NOT-AUTHORIZED)
    (ft-transfer? janecoin amount sender recipient)
  )
)

;; --- Ownership & minting ---
(define-public (set-owner (new-owner principal))
  (begin
    (asserts! (is-none (var-get owner)) ERR-OWNER-ALREADY-SET)
    (var-set owner (some new-owner))
    (ok true)
  )
)

(define-read-only (get-owner)
  (var-get owner)
)

(define-private (assert-owner)
  (let ((o (var-get owner)))
    (asserts! (is-some o) ERR-OWNER-NOT-SET)
    (asserts! (is-eq (unwrap-panic o) tx-sender) ERR-NOT-AUTHORIZED)
    true
  )
)

(define-public (mint (amount uint) (recipient principal))
  (begin
    (assert-owner)
    (ft-mint? janecoin amount recipient)
  )
)
