(define-module (year-2026 day-03)
  #:use-module (ice-9 receive)
  #:use-module (srfi srfi-1)
  #:use-module (srfi srfi-9)
  #:use-module (aoc common)
  #:export (part-1 part-2))

(define-record-type <map>
  (make-map data width)
  map?
  ;; Map data is stored as a vector of chars instead of a string cause Hoot's
  ;; `string-ref' turns out to be a lot slower than `vector-ref'
  (data  map-data)
  (width map-width))

(define (input->map input)
  (let ([width (string-index input #\newline)]
        [data (list->vector
               (filter (λ (c)
                         (not (char=? #\newline c)))
                       (string->list input)))])
    (make-map data width)))

(define-record-type <square>
  (make-square x y size)
  square?
  (x    square-x)
  (y    square-y)
  (size square-size))

(define (enumerate-squares grid-size)
  (let loop-b ([size 1]
               [n (- grid-size 1)])
       (let loop-a ([a 0]
                    [b 0])
         (let ([square (make-square a b size)])
           (cond [(= a b n) (cons square
                                  (if (zero? n) '()
                                      (loop-b (+ size 1) (- n 1))))]
                 [(= a n)   (cons square
                                  (loop-a 0 (+ b 1)))]
                 [else      (cons square
                                  (loop-a (+ a 1) b))])))))

(define (contains-square? grid-map square)
  (let* ([grid-width (map-width grid-map)]
         [size (square-size square)]
         [nw (+ (square-x square)
                (* grid-width (square-y square)))]
         [ne (+ nw size)]
         [sw (+ nw
                (* size
                   grid-width))]
         [se (+ sw size)])
    (apply char=? #\#
           (map (λ (offset)
                  (vector-ref (map-data grid-map) offset))
                (list nw ne sw se)))))

(define (solve input)
  (let* ([grid-map (input->map input)]
         [size (map-width grid-map)]
         [squares (enumerate-squares (- size 1))])
    (fold (λ (square count)
            (if (contains-square? grid-map square)
                (+ count 1)
                count))
          0
          squares)))

(define (part-1 input)
  (-> input
      string-trim-both
      solve))

(define (part-2 input)
  "Not implemented")

