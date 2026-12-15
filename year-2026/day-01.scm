(define-module (year-2026 day-01)
  #:use-module (srfi srfi-1)
  #:use-module (ice-9 hash-table)
  #:export (part-1 part-2))

(define (solve compare input)
  (let* ([ids (map string->number
                   (string-split
                    (string-trim-both input)
                    #\newline))]
         [unique-ids (delete-duplicates ids)]
         [id-table (alist->hashq-table
                    (map (λ (x) (cons x 0))
                         unique-ids))])
    (map (λ (id)
           (let ([count (hashq-ref id-table id)])
             (hashq-set! id-table id (+ 1 count))))
         ids)
    (let* ([sorted-ids
            (sort unique-ids
                  (λ (x y)
                    (let ([x-count (hashq-ref id-table x)]
                          [y-count (hashq-ref id-table y)])
                      (compare x-count y-count))))]
           [first-three (take sorted-ids 3)]
           [result (apply * first-three)])
      result)))

(define (part-1 input)
  (solve > input))

(define (part-2 input)
  (solve < input))

