#lang racket/base
(provide current_step_receiver emit_step)

(define current_step_receiver (make-parameter #f))

(define (emit_step before after)
  (define receiver (current_step_receiver))
  (when receiver
    (receiver before after)))
