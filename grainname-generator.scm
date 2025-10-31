#!/usr/bin/env steel
;; grainname-generator.scm - Playful graindevname and grainorder generator
;;
;; 🌊⚒️ Glow G2 Saturn Mode: Generate names with dark humor and persistence.
;; 
;; Why this? Sometimes you need a name. Sometimes you need to feel
;; the permutation space. Sometimes you just want to see what's possible.
;;
;; This is playful. It generates graindevnames (cvcnc pattern) and
;; grainorder codes (6-char permutation). It's fun. That's the point.

;; Graindevname alphabet (cvcnc pattern)
;; c = consonant, v = vowel, c = consonant, n = number, c = consonant
(define consonants '(#\b #\c #\d #\f #\g #\h #\j #\k #\l #\m #\n #\p #\r #\s #\t #\v #\w #\x #\z))
(define vowels '(#\a #\e #\i #\o #\u))
(define numbers '(#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9))

;; Grainorder alphabet (x b f g h q c l m n s v z)
;; Alphabetical order: b c f g h l m n q s v x z
(define grainorder-alphabet '(#\b #\c #\f #\g #\h #\l #\m #\n #\q #\s #\v #\x #\z))

;; Random element from list
(define (random-element lst)
  ;; Why this? Simple random selection.
  ;; In full Steel, we'd use a proper RNG seeded with graintime.
  ;; For now, this is playful - use system random if available.
  (let ((len (length lst)))
    (if (= len 0)
        #f
        (list-ref lst (random len)))))

;; Generate a graindevname (cvcnc pattern)
(define (generate-graindevname)
  ;; Pattern: consonant-vowel-consonant-number-consonant
  ;; Examples: kae3g, bor7k, lix2n, mav5d
  (let ((c1 (random-element consonants))
        (v (random-element vowels))
        (c2 (random-element consonants))
        (n (random-element numbers))
        (c3 (random-element consonants)))
    (string-append (string c1) (string v) (string c2) (string n) (string c3))))

;; Generate multiple graindevnames
(define (generate-graindevnames count)
  ;; Why this? Sometimes you need options.
  ;; Generate a bunch, pick your favorite.
  (let loop ((remaining count)
             (names '()))
    (if (= remaining 0)
        (reverse names)
        (loop (- remaining 1)
              (cons (generate-graindevname) names)))))

;; Generate a random grainorder code (6 chars, no repeats)
(define (generate-grainorder)
  ;; Why random? Sometimes you want to see what's possible.
  ;; Not sequential - just a valid grainorder code.
  ;; Uses grainorder alphabet: b c f g h l m n q s v x z
  (let ((available (list-copy grainorder-alphabet))
        (code '()))
    (let loop ((remaining 6))
      (if (= remaining 0)
          (list->string (reverse code))
          (let ((char (random-element available)))
            (set! available (remove char available))
            (loop (- remaining 1))
            (set! code (cons char code)))))))

;; Generate multiple grainorder codes
(define (generate-grainorders count)
  ;; Why this? See the permutation space.
  ;; Generate valid codes, see what they look like.
  (let loop ((remaining count)
             (codes '()))
    (if (= remaining 0)
        (reverse codes)
        (loop (- remaining 1)
              (cons (generate-grainorder) codes)))))

;; Main interactive mode
(define (interactive-mode)
  ;; Why interactive? More fun than batch generation.
  ;; You can keep generating until you find something you like.
  (displayln "🌊⚒️ Grain Name Generator - Glow G2 Saturn Mode")
  (displayln "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
  (displayln "")
  (displayln "Commands:")
  (displayln "  devname        - Generate one graindevname (cvcnc)")
  (displayln "  devnames N     - Generate N graindevnames")
  (displayln "  grainorder     - Generate one grainorder code")
  (displayln "  grainorders N  - Generate N grainorder codes")
  (displayln "  help           - Show this help")
  (displayln "  quit           - Exit")
  (displayln "")
  
  (let loop ()
    (display "🌊> ")
    (let ((input (read-line)))
      (cond
       ((equal? input "devname")
        (displayln (string-append "  " (generate-graindevname)))
        (loop))
       ((string-prefix? "devnames " input)
        (let ((count-str (substring input 9)))
          (let ((count (string->number count-str)))
            (if count
                (for-each (lambda (name)
                            (displayln (string-append "  " name)))
                          (generate-graindevnames count))
                (displayln "  Invalid number"))))
        (loop))
       ((equal? input "grainorder")
        (displayln (string-append "  " (generate-grainorder)))
        (loop))
       ((string-prefix? "grainorders " input)
        (let ((count-str (substring input 12)))
          (let ((count (string->number count-str)))
            (if count
                (for-each (lambda (code)
                            (displayln (string-append "  " code)))
                          (generate-grainorders count))
                (displayln "  Invalid number"))))
        (loop))
       ((equal? input "help")
        (displayln "  Commands: devname, devnames N, grainorder, grainorders N, help, quit")
        (loop))
       ((equal? input "quit")
        (displayln "🌊⚒️ Carrying forward...")
        (exit 0))
       (else
        (displayln "  Unknown command. Type 'help' for commands.")
        (loop))))))

;; Batch mode (non-interactive)
(define (batch-mode args)
  ;; Why batch mode? Scriptable, for automation.
  ;; Generate names, pipe to other tools, etc.
  (cond
   ((equal? (car args) "devname")
    (displayln (generate-graindevname)))
   ((equal? (car args) "devnames")
    (if (null? (cdr args))
        (for-each displayln (generate-graindevnames 10))
        (let ((count (string->number (cadr args))))
          (if count
              (for-each displayln (generate-graindevnames count))
              (displayln "Invalid count")))))
   ((equal? (car args) "grainorder")
    (displayln (generate-grainorder)))
   ((equal? (car args) "grainorders")
    (if (null? (cdr args))
        (for-each displayln (generate-grainorders 10))
        (let ((count (string->number (cadr args))))
          (if count
              (for-each displayln (generate-grainorders count))
              (displayln "Invalid count")))))
   (else
    (displayln "Usage: grainname-generator.scm [devname|devnames [N]|grainorder|grainorders [N]]")
    (displayln "       Or run without args for interactive mode"))))

;; Main entry point
(define (main)
  (let ((args (command-line)))
    (if (null? args)
        (interactive-mode)
        (batch-mode args))))

;; Run main
(main)

