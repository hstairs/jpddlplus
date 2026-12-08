(define (problem blockgrouping)
(:domain blockgrouping)
(:objects 
	b0 - block
	b1 - block
	b2 - block
)


(:init
	(= (x b0) 5)
	(= (y b0) 3)
	(= (x b1) 4)
	(= (y b1) 6)
	(= (x b2) 8)
	(= (y b2) 1)
	(= (max_x) 20)
	(= (min_x) 0)
	(= (max_y) 20)
	(= (min_y) 0)
)
(:goal (and
	(<= (- (x b0) (x b2)) 0.2)
	(>= (- (x b0) (x b2)) -0.2)
	(<= (- (y b0) (y b2)) 0.2)
	(>= (- (y b0) (y b2)) -0.2)


))
)

