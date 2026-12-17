(define-module (year-2026 day-06)
  #:use-module (srfi srfi-1)
  #:use-module (ice-9 match)
  #:use-module (ice-9 receive)
  #:use-module (aoc common)
  #:export (part-1 part-2))

(define (set-neighbour! table node neighbour)
  (let ([neighbours (hash-ref table node '())])
    (unless (member neighbour neighbours)
      (hash-set! table node (cons neighbour neighbours)))))

(define (read-manual manual)
  ;; This is uggo
  (let ([nodes (make-hash-table)]
        [lines (string-split manual #\newline)])
    (for-each (λ (line)
                (let* ([digits (string-split line (char-set #\- #\,))]
                       [node+neighbours (map string->number digits)])
                  (match node+neighbours
                    [(a b) (begin
                             (set-neighbour! nodes a b)
                             (set-neighbour! nodes b a))]
                    [(a b c) (begin
                               (set-neighbour! nodes a b)
                               (set-neighbour! nodes a c)
                               (set-neighbour! nodes b a)
                               (set-neighbour! nodes c a))]
                    [(a b c d) (begin
                                 (set-neighbour! nodes a b)
                                 (set-neighbour! nodes a c)
                                 (set-neighbour! nodes a d)
                                 (set-neighbour! nodes b a)
                                 (set-neighbour! nodes c a)
                                 (set-neighbour! nodes d a))]
                    [(a b c d e) (begin
                                   (set-neighbour! nodes a b)
                                   (set-neighbour! nodes a c)
                                   (set-neighbour! nodes a d)
                                   (set-neighbour! nodes a e)
                                   (set-neighbour! nodes b a)
                                   (set-neighbour! nodes c a)
                                   (set-neighbour! nodes d a)
                                   (set-neighbour! nodes e a))])))
              lines)
    nodes))

(define (find-first-corner nodes)
  (call-with-prompt
      'return
    (λ ()
      (hash-for-each (λ (node neighbours)
                       (when (= (length neighbours) 2)
                         (abort-to-prompt 'return node neighbours)))
                     nodes))
    (λ (_k node neighbours)
      (values node neighbours))))

(define (find-diagonal-neighbour nodes shared-neighbours nodes-seen)
  (call-with-prompt
      'return
    (λ ()
      (hash-for-each (λ (node neighbours)
                       (when (and (not (member node nodes-seen))
                                  (lset<= = shared-neighbours neighbours))
                         (abort-to-prompt 'return node neighbours)))
                     nodes))
    (λ (_k node neighbours)
      (values node neighbours))))

(define (traverse-diagonally nodes)
  (receive (corner-node corner-neighbours) (find-first-corner nodes)
    (let loop ([neighbours corner-neighbours]
               [nodes-seen (list corner-node)])
      (if (null? neighbours)
          nodes-seen
          (receive (next-node next-neighbours)
              (find-diagonal-neighbour nodes neighbours nodes-seen)
            (loop (lset-difference = next-neighbours neighbours)
                  (cons next-node nodes-seen)))))))

(define (find-middle diagonal)
  (let* ([len (length diagonal)]
         [middle (quotient len 2)])
    (list-ref diagonal middle)))

(define (part-1 input)
  (-> input
      string-trim-both
      read-manual
      traverse-diagonally
      find-middle))

(define (part-2 input)
  "Not implemented")
