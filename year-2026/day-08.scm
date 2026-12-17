(define-module (year-2026 day-08)
  #:use-module (ice-9 match)
  #:use-module (ice-9 receive)
  #:export (part-1 part-2))

(define (solve seed start len)
  (let ([end (+ start len)])
    (let loop ([str seed]
               [step 0])
      (if (> (string-length str) end)
          (substring str (- start 1) (- end 1))
          (let* ([letters (substring str step (+ (* step 2) 1))]
                 [rletters (string-reverse letters)])
            (loop (string-append str rletters) (+ step 1)))))))

(define (parse-input input)
  (let ([words (string-split input (char-set #\newline
                                             #\space))])
    (match words
      [`("Seed:" ,seed
         "Password" "start:" ,start
         "Password" "length:" ,len) (list seed
                                          (string->number start)
                                          (string->number len))]
      [_ #f])))

(define (part-1 input)
  (let ([args (parse-input (string-trim-both input))])
    (if args (apply solve args)
        "Bad input)")))

(define (part-2 input)
  "Not implemented")
