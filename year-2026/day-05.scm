(define-module (year-2026 day-05)
  #:use-module (ice-9 match)
  #:use-module (ice-9 receive)
  #:use-module (srfi srfi-1)
  #:use-module (srfi srfi-43)
  #:use-module (aoc common)
  #:export (part-1 part-2))

(define (ascii-int->integer c)
  (- (char->integer c)
     (char->integer #\0)))

(define (parse-buttons input)
  (let ([buttons (string-split input #\space)])
    (map (λ (button)
           (match (string->list button)
             [(#\[ A #\])               `(append  ,(ascii-int->integer A))]
             [(#\[ #\* A #\])           `(mul     ,(ascii-int->integer A))]
             [(#\[ #\/ A #\])           `(div     ,(ascii-int->integer A))]
             [(#\[ A #\- #\> B #\])     `(replace ,(ascii-int->integer A)
                                                  ,(ascii-int->integer B))]
             [(#\[ #\o #\c #\t #\])     `(oct)]
             [(#\[ #\b #\k #\s #\p #\]) `(backspace)]
             [_ 'unimplemented]))
         buttons)))

(define (extend ns lists)
  (append-map (λ (n)
                (map (λ (l)
                       (cons n l))
                     lists))
              ns))

(define (sequence-up-to-3 ns)
  (let* ([seq-0 '(())]
         [seq-1 (extend ns seq-0)]
         [seq-2 (extend ns seq-1)]
         [seq-3 (extend ns seq-2)])
    (append seq-0 seq-1 seq-2 seq-3)))

(define (replace screen x y)
  (let loop ([n screen]
             [place 1]
             [result 0])
    (let* ([digit (remainder n 10)]
           [rest  (quotient  n 10)]
           [new-result (+ result
                          (* place (if (= digit x)
                                       y
                                       digit)))])
      (if (zero? rest)
          new-result
          (loop rest
                (* place 10)
                new-result)))))

(define (oct screen)
  (let loop ([n screen]
             [place 1]
             [result 0])
    (if (zero? n)
        result
        (let ([digit (remainder n 8)]
              [rest  (quotient  n 8)])
          (loop rest
                (* place 10)
                (+ result (* place digit)))))))

(define (run-presses screen presses)
  (let loop ([ps presses]
             [s screen])
    (if (null? ps) s
        (loop (cdr ps)
              (match (car ps)
                [`(append  ,A)    (+ A (* 10 s))]
                [`(mul     ,A)    (* s A)]
                [`(div     ,A)    (quotient s A)]
                [`(replace ,A ,B) (replace s A B)]
                ['(oct)           (oct s)]
                ['(backspace)     (quotient s 10)])))))

(define (solve input)
  (let* ([ops (parse-buttons input)]
         [presses (sequence-up-to-3 ops)])
    (apply + (delete-duplicates
              (map (λ (ps) (run-presses 0 ps)) presses)))))

(define (enumerate-presses screen buttons)
  (map (λ (b)
         (run-presses screen (list b)))
       buttons))

(define (set-screen-found! screen vec buttons)
  (unless (or (>= screen (vector-length vec))
              (vector-ref vec screen))
    (vector-set! vec screen screen)
    (let ([next-screens (enumerate-presses screen buttons)])
      (map (λ (next)
             (set-screen-found! next vec buttons))
           next-screens))))

(define (sum-reachable-screens buttons)
  (let ([possible-screens (make-vector 10000 #f)])
    (set-screen-found! 0 possible-screens buttons)
    (vector-fold (λ (_ state value)
                   (+ state (if value value 0)))
                 0
                 possible-screens)))

(define (part-1 input)
  (-> input
      string-trim-both
      solve))

(define (part-2 input)
  (-> input
      string-trim-both
      parse-buttons
      sum-reachable-screens))

