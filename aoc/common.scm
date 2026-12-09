(define-module (aoc common)
  #:export (->))

(define-syntax ->
  (syntax-rules ()
    [(_) #f]
    [(_ x) x]
    [(_ x f) (f x)]
    [(_ x f rest ...) (-> (f x) rest ...)]))
