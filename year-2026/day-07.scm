(define-module (year-2026 day-07)
  #:use-module (srfi srfi-9)
  #:use-module (ice-9 match)
  #:use-module (aoc common)
  #:export (part-1 part-2))

(define-record-type <coordinate>
  (make-coord x y)
  coord?
  (x coord-x)
  (y coord-y))

(define (show-coordinates coord)
  (let ([x (coord-x coord)]
        [y (coord-y coord)])
    (format #f "~a,~a" x y)))

(define (offset a b)
  (let ([ax (coord-x a)]
        [ay (coord-y a)]
        [bx (coord-x b)]
        [by (coord-y b)])
    (make-coord (+ ax bx)
                (+ ay by))))

(define (midpoint a b)
  (let* ([sum (offset a b)]
         [sum-x (coord-x sum)]
         [sum-y (coord-y sum)])
    (make-coord (/ sum-x 2)
                (/ sum-y 2))))

(define (parse-instructions input)
  (let* ([lines (string-split input #\newline)]
         [instructions (map (λ (line)
                              (string-split line (char-set #\space
                                                           #\,)))
                            lines)]
         [directions (make-hash-table)])
    (for-each
     (λ (insn)
       (apply hash-set! directions
              (match insn
                [`(,a "is" "at" ,x ,y)            `(,a (at ,(make-coord
                                                             (string->number x)
                                                             (string->number y))))]
                [`(,a "is" ,x ,y "from" ,b)       `(,a (from ,b
                                                             ,(make-coord
                                                               (string->number x)
                                                               (string->number y))))]
                [`(,a "is" "between" ,b "and" ,c) `(,a (between ,b ,c))])))
     instructions)
    directions))

(define (eval-directions directions location)
  (match (hash-ref directions location)
    [`(at ,xy) xy]
    [`(from ,b ,xy) (offset (eval-directions directions b)
                            xy)]
    [`(between ,b ,c) (midpoint (eval-directions directions b)
                                (eval-directions directions c))]))

(define (part-1 input)
  (let* ([directions (-> input
                         string-trim-both
                         parse-instructions)]
         [shovel (eval-directions directions "SHOVEL")])
    (show-coordinates shovel)))

(define (part-2 input)
  "Not implemented")
