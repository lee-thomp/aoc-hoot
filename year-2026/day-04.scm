(define-module (year-2026 day-04)
  #:use-module (srfi srfi-1)
  #:use-module (aoc common)
  #:export (part-1 part-2))

(define (add-to-bin! bins c index)
  (let* ([bin (vector-ref bins index)]
         [bin+c (cons c bin)])
    (vector-set! bins index bin+c)))

(define (barcode->bins barcode n)
  (let ([bins (make-vector n '())])
    (let loop ([index 0]
               [colours (string->list barcode)])
      (if (null? colours) bins
          (begin
            (add-to-bin! bins (car colours) index)
            (loop (modulo (+ index 1) n) (cdr colours)))))))

(define (bin-agrees? bin)
  (let ([legible-colours (filter (λ (c)
                                   (not (char=? #\? c)))
                                 bin)])
    ;; Hoot's `char=?' misbehaves with zero or one char as input
    (if (< (length legible-colours) 2) #t
        (apply char=? legible-colours))))

(define (bins-agree? bins)
  (fold (λ (bin last)
          (and last
               (bin-agrees? bin)))
        #t
        (vector->list bins)))

(define (find-barcode-repeat barcode)
  (let ([limit (string-length barcode)])
    (let loop ([n 1])
      (let ([bins (barcode->bins barcode n)])
        (cond [(bins-agree? bins) n]
              [(= n limit) #f]          ; Does this ever hit?
              [else (loop (+ n 1))])))))

(define (solve input)
  (fold (λ (barcode count)
          (+ count (find-barcode-repeat barcode)))
        0
        (string-split input #\newline)))

(define (part-1 input)
  (-> input
      string-trim-both
      solve))

(define (part-2 input)
  (let* ([lines (string-split input #\newline)]
         [barcode (apply string-append lines)])
    (find-barcode-repeat barcode)))

