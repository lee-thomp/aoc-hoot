(use-modules (srfi srfi-1))

(define (foo less input)
  (let ([ids (map string->number
                  (string-split input #\newline))]
        [id-counts (make-hash-table)])
    (map (λ (id)
           (let ([maybe-count (hashq-ref id-counts id)])
             (if maybe-count
                 (hashq-set! id-counts id (+ 1 maybe-count))
                 (hashq-set! id-counts id 0))))
         ids)
    (let* ([id-count-list (hash-map->list cons id-counts)]
           [sorted-id-counts (sort id-count-list
                                   (λ (x y)
                                     (less (cdr x)
                                           (cdr y))))]
           [first-three (map car
                             (take sorted-id-counts 3))]
           [result (apply * first-three)])
      result)))

(define (part-1 input)
  (foo > input))

(define (part-2 input)
  (foo < input))

(values part-1 part-2)
