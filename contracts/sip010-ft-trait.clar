(define-trait sip010-ft-trait
  (
    ;; Core SIP-010 interface (UTF-8 where applicable)
    (transfer (uint principal principal (optional (buff 34))) (response bool uint))
    (get-balance (principal) uint)
    (get-total-supply () (optional uint))
    (get-decimals () uint)
    (get-symbol () (optional (string-utf8 32)))
    (get-name () (optional (string-utf8 32)))
    (get-token-uri () (optional (string-utf8 256)))
  )
)
