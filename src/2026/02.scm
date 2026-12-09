(use-modules)

(define (solve input)
  (let* ([travel-table
         #(#(6 1 2 3 4 5)
           #(5 6 1 2 3 4)
           #(4 5 6 1 2 3)
           #(3 4 5 6 1 2)
           #(2 3 4 5 6 1)
           #(1 2 3 4 5 6))]
         [roygbv (λ (c)
                   (string-index "roygbv" c))]
         [final-position
          (string-fold
           (λ (char last+total)
             (let* ([last (car last+total)]
                    [total (cdr last+total)]
                    [distance (vector-ref
                               (vector-ref travel-table (roygbv last))
                               (roygbv char))])
               (cons char (+ total distance))))
           '(#\r . 0)
           input)])
    (cdr final-position)))

(define (part-1 input)
  (solve input))

(define (part-2 input)
  "Not implemented")

(values part-1 part-2)
