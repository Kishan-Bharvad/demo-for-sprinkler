;; (defun C:SPRINKLER-LINE (/ blk p1 p2 a s c index dist total-dist color blkname start-point num-lines line-dist offset)
;;   ;; Prompt user to select a block in the current drawing
;;   (setq blk (car (entsel "\nSelect sprinkler block: ")))
;;   (while T
;;     (if (and blk (setq start-point (getpoint "\nStart of line or <exit>: ")))
;;       (progn
;;         ;; Get the block name from the selected entity
;;         (setq blkname (cdr (assoc 2 (entget blk))))
;;         (setq p2 (getpoint start-point "\nEnd of line: "))
;;         (setq a (angle start-point p2))
;;         (setq total-dist (distance start-point p2))

;;         ;; Prompt user for the number of parallel lines
;;         (setq num-lines (getint "\nEnter the number of parallel lines: "))
;;         ;; Prompt user for the distance between parallel lines
;;         (setq line-dist (getdist "\nEnter the distance between parallel lines: "))

;;         ;; Loop through each parallel line
;;         (repeat num-lines
;;           (setq offset (* line-dist (setq line-index (1- num-lines)))) ; Calculate the offset distance
;;           (setq p1 start-point) ; Reset p1 to the start point for each parallel line
;;           (setq dist 0.0) ; Reset dist for each parallel line
;;           (setq index 0) ; Reset index for each parallel line

;;           ;; Draw the sprinkler blocks and lines for this parallel line
;;           (while (<= dist total-dist)
;;             ;; Insert the block
;;             (entmake (list
;;                       '(0 . "INSERT")
;;                       (cons 2 blkname) ; Block name
;;                       (cons 10 (polar p1 (+ a (/ pi 2)) offset)) ; Insertion point with offset
;;                       '(41 . 1.0)     ; X scale
;;                       '(42 . 1.0)     ; Y scale
;;                       '(43 . 1.0)     ; Z scale
;;                       (cons 50 a)    ; Rotation angle (aligned with the line)
;;                     ))
;;             ;; Draw line segment (if not the first point)
;;             (if (> dist 0.0)
;;               (progn
;;                 (setq color (get-color (1- index))) ; Use index for line color
;;                 (entmake (list
;;                           '(0 . "LINE")
;;                           (cons 10 (polar (polar p1 (+ a (/ pi 2)) offset) a -3.0)) ; Start point with offset
;;                           (cons 11 (polar p1 (+ a (/ pi 2)) offset)) ; End point with offset
;;                           (cons 62 color)             ; Color
;;                         ))
;;               )
;;             )
;;             (setq dist (+ dist 3.0))
;;             (setq index (1+ index))
;;             (setq p1 (polar p1 a 3.0)) ; Move 3 meters along the line
;;           ); while

;;           (setq num-lines (1- num-lines)) ; Decrement the number of lines for the next iteration
;;         ); repeat
;;       ); progn
;;     ); if
;;     (princ)
;;   )
;; ); defun

;; (defun get-color (index)
;;   (cond 
;;     ((<= index 1) 1) ; Red for first two blocks (most distant)
;;     ((and (> index 1) (< index 4)) 3) ; Green for the next four blocks)
;;     ((and (> index 3) (< index 10)) 6) ; Magenta for the next ten blocks)
;;     ((and (> index 9) (< index 15)) 4) ; Cyan for the next fifteen blocks)
;;     ((and (> index 14) (< index 30)) 7) ; White for the next thirty blocks)
;;     ((and (> index 29) (< index 60)) 151) ; Light blue for the next sixty blocks)
;;     (t 5) ; Blue for remaining blocks)
;;   )
;; )




(defun C:SPRINKLER-LINE (/ blk p1 p2 a s c index dist total-dist color blkname start-point num-lines line-dist offset direction)
  ;; Prompt user to select a block in the current drawing
  (setq blk (car (entsel "\nSelect sprinkler block: ")))
  (while T
    (if (and blk (setq start-point (getpoint "\nStart of line or <exit>: ")))
      (progn
        ;; Get the block name from the selected entity
        (setq blkname (cdr (assoc 2 (entget blk))))
        (setq p2 (getpoint start-point "\nEnd of line: "))
        (setq a (angle start-point p2))
        (setq total-dist (distance start-point p2))

        ;; Determine if the line is horizontal or vertical
        (setq is-horizontal (or (< (abs (- (cadr start-point) (cadr p2))) 0.001))) ; Check if Y coordinates are almost equal
        (princ "is-horizontal : ")(princ is-horizontal)(princ "\n")
        (setq is-vertical (or (< (abs (- (car start-point) (car p2))) 0.001))) ; Check if X coordinates are almost equal
        (princ "is-vertical : ")(princ is-vertical)(princ "\n")

        ;; Prompt user for the direction of parallel lines
        (cond
          (is-horizontal
            (initget "Up Down")
            (setq direction (getkword "\nDraw parallel lines [Up/Down]: ")))
          
          (is-vertical
            (initget "Left Right")
            (setq direction (getkword "\nDraw parallel lines [Left/Right]: ")))

          (t
            (princ "\nLine is neither horizontal nor vertical. Exiting.")
            (exit))
        )


        ;; Prompt user for the number of parallel lines
        (setq num-lines (getint "\nEnter the number of parallel lines: "))
        ;; Prompt user for the distance between parallel lines
        (setq line-dist (getdist "\nEnter the distance between parallel lines: "))

        ;; Loop through each parallel line
        (repeat num-lines
          (setq offset (* line-dist (setq line-index (1- num-lines)))) ; Calculate the offset distance
          ;; Adjust offset direction based on user input
          (cond
            ((and is-horizontal (eq direction "Up"))
              (setq offset (* offset 1.0))) ; Positive offset for upward
            ((and is-horizontal (eq direction "Down"))
              (setq offset (* offset -1.0))) ; Negative offset for downward
            ((and is-vertical (eq direction "Right"))
              (setq offset (* offset 1.0))) ; Positive offset for right
            ((and is-vertical (eq direction "Left"))
              (setq offset (* offset -1.0))) ; Negative offset for left
          )
          (setq p1 start-point) ; Reset p1 to the start point for each parallel line
          (setq dist 0.0) ; Reset dist for each parallel line
          (setq index 0) ; Reset index for each parallel line

          ;; Draw the sprinkler blocks and lines for this parallel line
          (while (<= dist total-dist)
            ;; Insert the block
            (entmake (list
                       '(0 . "INSERT")
                       (cons 2 blkname) ; Block name
                       (cons 10 (polar p1 (+ a (/ pi 2)) offset)) ; Insertion point with offset
                       '(41 . 1.0)     ; X scale
                       '(42 . 1.0)     ; Y scale
                       '(43 . 1.0)     ; Z scale
                       (cons 50 a)    ; Rotation angle (aligned with the line)
                     ))
            ;; Draw line segment (if not the first point)
            (if (> dist 0.0)
              (progn
                (setq color (get-color (1- index))) ; Use index for line color
                (entmake (list
                           '(0 . "LINE")
                           (cons 10 (polar (polar p1 (+ a (/ pi 2)) offset) a -3.0)) ; Start point with offset
                           (cons 11 (polar p1 (+ a (/ pi 2)) offset)) ; End point with offset
                           (cons 62 color)             ; Color
                         ))
              )
            )
            (setq dist (+ dist 3.0))
            (setq index (1+ index))
            (setq p1 (polar p1 a 3.0)) ; Move 3 meters along the line
          ); while

          (setq num-lines (1- num-lines)) ; Decrement the number of lines for the next iteration
        ); repeat
      ); progn
    ); if
    (princ)
  ); while
); defun

(defun get-color (index)
  (cond 
    ((<= index 1) 1) ; Red for first two blocks (most distant)
    ((and (> index 1) (< index 4)) 3) ; Green for the next four blocks)
    ((and (> index 3) (< index 10)) 6) ; Magenta for the next ten blocks)
    ((and (> index 9) (< index 15)) 4) ; Cyan for the next fifteen blocks)
    ((and (> index 14) (< index 30)) 7) ; White for the next thirty blocks)
    ((and (> index 29) (< index 60)) 151) ; Light blue for the next sixty blocks)
    (t 5) ; Blue for remaining blocks)
  )
)