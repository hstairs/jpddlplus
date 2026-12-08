(define (problem counters)
(:domain counters)
(:objects 
	counter0 - counter
	counter1 - counter
	counter2 - counter
)


(:init
	(= (max_int) 6)
	(= (value counter0) 3)
	(= (value counter1) 6)
	(= (value counter2) 6)
)
(:goal (and
	(<= (+ (value counter0) 1) (value counter1))
	(<= (+ (value counter1) 1) (value counter2))
))
)

