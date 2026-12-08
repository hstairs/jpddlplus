(define (problem blockgrouping)
(:domain blockgrouping)
(:objects 
	b0 - block
	b1 - block
	b2 - block
)


(:init
	(= (x b0) 18)
	(= (y b0) 18)
	(= (x b1) 1)
	(= (y b1) 1)
	(= (x b2) 17)
	(= (y b2) 4)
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

	(<= (- (x b0) (x b1)) 0.2)
	(>= (- (x b0) (x b1)) -0.2)
	(<= (- (y b0) (y b1)) 0.2)
	(>= (- (y b0) (y b1)) -0.2)

	(<= (- (x b1) (x b2)) 0.2)
	(>= (- (x b1) (x b2)) -0.2)
	(<= (- (y b1) (y b2)) 0.2)
	(>= (- (y b1) (y b2)) -0.2)


))
)

