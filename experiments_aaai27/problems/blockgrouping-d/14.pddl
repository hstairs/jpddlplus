(define (problem blockgrouping)
(:domain blockgrouping)
(:objects 
	b0 - block
	b1 - block
	b2 - block
	b3 - block
)


(:init
	(= (x b0) 1)
	(= (y b0) 1)
	(= (x b1) 15)
	(= (y b1) 8)
	(= (x b2) 4)
	(= (y b2) 13)
	(= (x b3) 7)
	(= (y b3) 8)
	(= (max_x) 20)
	(= (min_x) 0)
	(= (max_y) 20)
	(= (min_y) 0)
)
(:goal (and
	(<= (- (x b0) (x b3)) 0.2)
	(>= (- (x b0) (x b3)) -0.2)
	(<= (- (y b0) (y b3)) 0.2)
	(>= (- (y b0) (y b3)) -0.2)


	(<= (- (x b1) (x b2)) 0.2)
	(>= (- (x b1) (x b2)) -0.2)
	(<= (- (y b1) (y b2)) 0.2)
	(>= (- (y b1) (y b2)) -0.2)


))
)

