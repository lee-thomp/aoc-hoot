(define-module (year-2026 day-02)
  #:use-module (srfi srfi-1)
  #:use-module (ice-9 hash-table)
  #:use-module (aoc common)
  #:export (part-1 part-2))

(define (hashq-inc! table key)
  (hashq-set! table key
              (+ (hashq-ref table key) 1)))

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
         [waypoints (string->list input)]
         [final-position
          (fold
           (λ (waypoint last+total)
             (let* ([last (car last+total)]
                    [total (cdr last+total)]
                    [distance (vector-ref
                               (vector-ref travel-table (roygbv last))
                               (roygbv waypoint))])
               (cons waypoint (+ total distance))))
           '(#\r . 0)
           waypoints)])
    (cdr final-position)))

(define (rearrange input)
  (let* ([colors (string->list "rvbgyo")]
         [color-counts (alist->hashq-table
                        (map (λ (x) (cons x 0)) colors))])
    (string-for-each
     (λ (c) (hashq-inc! color-counts c))
     input)
    (apply string-append
           (map (λ (color)
                  (let ([count (hashq-ref color-counts color)])
                    (make-string count color)))
                colors))))

(define (part-1 input)
  (-> input
      string-trim-both
      solve))

(define (part-2 input)
  (-> input
      string-trim-both
      rearrange
      solve))

