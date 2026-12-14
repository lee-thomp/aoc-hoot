(use-modules (ice-9 match)
             (ice-9 receive)
             (srfi srfi-1)
             (rnrs base)
             (aoc common))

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
    (receive (rest digit) (div-and-mod n 10)
      (let ([new-result (+ result
                           (* place (if (= digit x)
                                        y
                                        digit)))])
        (if (zero? rest)
            new-result
            (loop rest
                  (* place 10)
                  new-result))))))

(define (oct screen)
  (let loop ([n screen]
             [place 1]
             [result 0])
    (if (zero? n)
        result
        (receive (rest digit) (div-and-mod n 8)
          (loop rest
                (* place 10)
                (+ result (* place digit)))))))

(define (run-presses presses)
  (let loop ([ps presses]
             [screen 0])
    (if (null? ps) screen
        (loop (cdr ps)
              (match (car ps)
                [`(append  ,A)    (+ A (* 10 screen))]
                [`(mul     ,A)    (* screen A)]
                [`(div     ,A)    (div screen A)]
                [`(replace ,A ,B) (replace screen A B)]
                ['(oct)           (oct screen)]
                ['(backspace)     (div screen 10)])))))

(define (solve input)
  (let* ([ops (parse-buttons input)]
         [presses (sequence-up-to-3 ops)])
    (apply + (delete-duplicates
              (map run-presses presses)))))

(define (part-1 input)
  (-> input
      string-trim-both
      solve))

(define (part-2 input)
  "Not implemented")

(values part-1 part-2)
