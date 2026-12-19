;; (defun C:deep-SPRINKLER-LINE (/ *error* blk blkname spacing p1 dir dist a p2 total-dist is-horizontal is-vertical num-lines line-dist side offset-direction line-index)
;;   (defun *error* (msg)
;;     (princ "\nError: ")
;;     (princ msg)
;;     (princ)
;;   )
  
;;   (setq blk (car (entsel "\nSelect sprinkler block: ")))
;;   (if (not blk)
;;     (exit)
;;   )
;;   (setq blkname (cdr (assoc 2 (entget blk))))
;;   (setq spacing (getdist "\nEnter distance between blocks: "))
  
;;   (while T
;;     (setq p1 (getpoint "\nStart of line or <exit>: "))
;;     (if (not p1)
;;       (exit)
;;     )
    
;;     (initget "Right Above Left Down")
;;     (setq dir (getkword "\nDirection [Right/Above/Left/Down]: "))
;;     (setq dist (getdist p1 "\nDistance from start point: "))
    
;;     (setq a (cond
;;               ((eq dir "Right") 0.0)
;;               ((eq dir "Above") (/ pi 2))
;;               ((eq dir "Left") pi)
;;               ((eq dir "Down") (* 3 (/ pi 2)))
;;             ))
;;     (setq p2 (polar p1 a dist))
;;     (setq total-dist dist)
    
;;     (setq is-horizontal (or (equal a 0.0 0.01) (equal a pi 0.01)))
;;     (setq is-vertical (or (equal a (/ pi 2) 0.01) (equal a (* 3 (/ pi 2)) 0.01)))
    
;;     ; Draw main line
;;     (entmake (list '(0 . "LINE") (cons 10 p1) (cons 11 p2)))
    
;;     ; Insert blocks and lines on main line
;;     (insert-blocks-and-lines p1 p2 a spacing total-dist blkname)
    
;;     ; Get parallel lines parameters
;;     (setq num-lines (getint "\nEnter number of parallel lines: "))
;;     (setq line-dist (getdist "\nEnter distance between parallel lines: "))
    
;;     (if is-horizontal
;;       (progn
;;         (initget "Above Below")
;;         (setq side (getkword "\nDraw parallel lines Above or Below? [Above/Below]: "))
;;         (setq offset-direction (if (eq side "Above") 1.0 -1.0))
;;       )
;;       (progn
;;         (initget "Left Right")
;;         (setq side (getkword "\nDraw parallel lines Left or Right? [Left/Right]: "))
;;         (setq offset-direction (if (eq side "Left") -1.0 1.0))
;;       )
;;     )
    
;;     ; Draw parallel lines
;;     (setq line-index 1)
;;     (repeat num-lines
;;       (setq offset (* offset-direction line-dist line-index))
;;       (setq offset-angle (if is-horizontal (+ a (/ pi 2)) (- a (/ pi 2))))
;;       (setq p1-offset (polar p1 offset-angle offset))
;;       (setq p2-offset (polar p2 offset-angle offset))
      
;;       ; Draw parallel line
;;       (entmake (list '(0 . "LINE") (cons 10 p1-offset) (cons 11 p2-offset)))
      
;;       ; Insert blocks and lines on parallel line
;;       (insert-blocks-and-lines p1-offset p2-offset a spacing total-dist blkname)
      
;;       (setq line-index (1+ line-index))
;;     )
;;   )
;;   (princ)
;; )


(defun C:deepseek-SPRINKLER-LINE (/ *error* blk blkname spacing p1 dir dist a p2 total-dist is-horizontal is-vertical num-lines line-dist side offset-direction line-index)
  (defun *error* (msg)
    (princ "\nError: ")
    (princ msg)
    (princ)
  )
  
  (setq blk (car (entsel "\nSelect sprinkler block: ")))
  (princ "blk : ")(princ blk)(princ "\n")
  (if (not blk)
    (exit)
  )
  (setq blkname (cdr (assoc 2 (entget blk))))
  (princ "blkname : ")(princ blkname)(princ "\n")
  (setq spacing (getdist "\nEnter distance between blocks: "))
  (princ "spacing : ")(princ spacing)(princ "\n")
  
  (while T
    (setq p1 (getpoint "\nStart of line or <exit>: "))
    (princ "p1 : ")(princ p1)(princ "\n")
    (if (not p1)
      (exit)
    )
    
    (initget "Right Above Left Down")
    (setq dir (getkword "\nDirection [Right/Above/Left/Down]: "))
    (setq dist (getdist p1 "\nDistance from start point: "))
    (princ "dir : ")(princ dir)(princ "\n")
    (princ "dist : ")(princ dist)(princ "\n")
    
    (setq a (cond
              ((eq dir "Right") 0.0)
              ((eq dir "Above") (/ pi 2))
              ((eq dir "Left") pi)
              ((eq dir "Down") (* 3 (/ pi 2)))
            ))
  
    (setq p2 (polar p1 a dist))
    (setq total-dist dist)
    
    (setq is-horizontal (or (equal a 0.0 0.01) (equal a pi 0.01)))
    (setq is-vertical (or (equal a (/ pi 2) 0.01) (equal a (* 3 (/ pi 2)) 0.01)))
    (princ "a : ")(princ a)(princ "\n")
    (princ "p2 : ")(princ p2)(princ "\n")
    (princ "total-dist : ")(princ total-dist)(princ "\n")
    (princ "is-vertical : ")(princ is-vertical)(princ "\n")
    (princ "is-horizontal : ")(princ is-horizontal)(princ "\n")
    
    ; Insert blocks and lines on main line
    (insert-blocks-and-lines p1 p2 a spacing total-dist blkname)
    
    (setq line-index 1)
    (while T
      (princ "line-index : ")(princ line-index)(princ "\n")
      (setq line-dist (getdist "\nEnter distance between parallel lines: "))
      (princ "line-dist : ")(princ line-dist)(princ "\n")
      
      (if is-horizontal
        (progn
          (initget "Above Below")
          (setq side (getkword "\nDraw parallel lines Above or Below? [Above/Below]: "))
          (setq offset-direction (if (eq side "Above") 1.0 -1.0))
        )
        (progn
          (initget "Left Right")
          (setq side (getkword "\nDraw parallel lines Left or Right? [Left/Right]: "))
          (setq offset-direction (if (eq side "Left") -1.0 1.0))
        )
      )

      (princ "side : ")(princ side)(princ "\n") ; Fixed from setq to princ
      (princ "offset-direction : ")(princ offset-direction)(princ "\n") ; Fixed
      (setq offset (* offset-direction line-dist line-index))
      (setq offset-angle (if is-horizontal (+ a (/ pi 2)) (- a (/ pi 2))))
      (setq p1-offset (polar p1 offset-angle offset))
      (setq p2-offset (polar p2 offset-angle offset))
      (princ "offset : ")(princ offset)(princ "\n")
      (princ "offset-angle : ")(princ offset-an)(princ "\n")
      (princ "p1-offset : ")(princ p1-offset)(princ "\n")
      (princ "p2-offset : ")(princ p2-offset)(princ "\n")  
      ; Insert blocks and lines on parallel line
      (insert-blocks-and-lines p1-offset p2-offset a spacing total-dist blkname)
      
      (setq line-index (1+ line-index))
    )
  )
  (princ)
)

(defun insert-blocks-and-lines (start end angle spacing total-dist blkname / current-pt index prev-pt color)
  (setq current-pt start)
  (setq index 0)
  (entmake (list '(0 . "INSERT") (cons 2 blkname) (cons 10 current-pt) (cons 50 angle)))
  
  (while (< (distance start current-pt) total-dist)
    (setq prev-pt current-pt)
    (setq current-pt (polar current-pt angle spacing))
    
    (if (> (distance start current-pt) total-dist)
      (setq current-pt end)
    )
    
    (entmake (list '(0 . "INSERT") (cons 2 blkname) (cons 10 current-pt) (cons 50 angle)))
    
    (setq color (get-color index))
    (entmake (list '(0 . "LINE") (cons 10 prev-pt) (cons 11 current-pt) (cons 62 color)))
    
    (setq index (1+ index))
  )
)

(defun get-color (index)
  (cond 
    ((<= index 1) 1)
    ((<= index 3) 3)
    ((<= index 9) 6)
    ((<= index 14) 4)
    ((<= index 29) 7)
    ((<= index 59) 151)
    (T 5)
  )
)

(princ "\nType SPRINKLER-LINE to start.")
(princ)