#lang racket/base
(provide current_step_receiver emit_step current_step_wrapper)

(define current_step_receiver (make-parameter #f))
(define current_step_wrapper (make-parameter #f))

(define (emit_step who inputs results)
  (define receiver (current_step_receiver))
  (when receiver
    (receiver who inputs results)))


