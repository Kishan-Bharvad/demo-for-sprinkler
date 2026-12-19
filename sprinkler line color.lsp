(defun C:SPRINKLER-LINE (/ blk p1 p2 a s c index dist total-dist color blkname start-point num-lines line-dist offset side)
  ;; Prompt user to select a block in the current drawing
  (setq blk (car (entsel "\nSelect sprinkler block: ")))
  (while T
    (if (and blk (setq p1 (getpoint "\nStart of line or <exit>: ")))
      (progn
        ;; Get the block name from the selected entity
        (setq blkname (cdr (assoc 2 (entget blk))))
        (setq p2 (getpoint p1 "\nEnd of line: "))
        (setq a (angle p1 p2))
        (setq total-dist (distance p1 p2))

        ;; Determine if the line is horizontal or vertical based on the angle
        (setq is-horizontal (or (< (abs (- a 0.0)) 0.1) ; Angle is close to 0° (horizontal)
                                (< (abs (- a pi)) 0.1))) ; Angle is close to 180° (horizontal)
        (setq is-vertical (or (< (abs (- a (/ pi 2))) 0.1) ; Angle is close to 90° (vertical)
                              (< (abs (- a (* 3 (/ pi 2)))) 0.1))) ; Angle is close to 270° (vertical)

        ;; Prompt user for the number of parallel lines
        (setq num-lines (getint "\nEnter the number of parallel lines: "))
        ;; Prompt user for the distance between parallel lines
        (setq line-dist (getdist "\nEnter the distance between parallel lines: "))

        ;; Ask user for the side to draw parallel lines
        (if is-horizontal
          (progn
            (initget "Above Below")
            (setq side (getkword "\nDraw parallel lines Above or Below? [Above/Below]: "))
            (if (eq side "Above")
              (setq offset-direction (* line-dist 1.0)) ; Above
              (setq offset-direction (* line-dist -1.0)) ; Below
            )
          )
          (if is-vertical
            (progn
              (initget "Left Right")
              (setq side (getkword "\nDraw parallel lines Left or Right? [Left/Right]: "))
              (if (eq side "Left")
                (setq offset-direction (* line-dist -1.0)) ; Left
                (setq offset-direction (* line-dist 1.0)) ; Right
              )
            )
          )
        )

        ;; Loop through each parallel line
        (repeat num-lines
          (setq offset (* offset-direction (setq line-index (1- num-lines)))) ; Calculate the offset distance
          (setq p1 p2) ; Start from the end point (p2) and move backward
          (setq dist total-dist) ; Start from the total distance and move backward
          (setq index 0) ; Reset index for each parallel line

          ;; Draw the sprinkler blocks and lines for this parallel line
          (while (>= dist 0.0)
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
            ;; Draw line segment (if not the last point)
            (if (< dist total-dist)
              (progn
                (setq color (get-color (1- index))) ; Use index for line color
                (entmake (list
                          '(0 . "LINE")
                          (cons 10 (polar (polar p1 (+ a (/ pi 2)) offset) a 3.0)) ; Start point with offset
                          (cons 11 (polar p1 (+ a (/ pi 2)) offset)) ; End point with offset
                          (cons 62 color)             ; Color
                        ))
              )
            )
            (setq dist (- dist 3.0)) ; Move backward by 3 meters
            (setq index (1+ index)) ; Increment the index for color logic
            (setq p1 (polar p1 a -3.0)) ; Move backward along the line
          ); while

          (setq num-lines (1- num-lines)) ; Decrement the number of lines for the next iteration
        ); repeat
      ); progn
    ); if
    (princ)
  )
  (princ)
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