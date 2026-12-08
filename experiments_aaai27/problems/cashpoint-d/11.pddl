(define (problem cashpoint)
(:domain cashpoint)
(:objects 
	location0 - location
	location1 - location
	currency0 - currency
	item0 - item
	item1 - item
)


(:init
	(at location1)
	(canwithdraw location1)
	(canbuy location0 item0)
	(canbuy location1 item1)
	(currencyOf item0 currency0)
	(currencyOf item1 currency0)
	(= (inpocket currency0) 0)
	(= (currency_goal currency0) 20)
	(= (price item0) 43)
	(= (price item1) 21)
	(= (balance currency0) 186)
)
(:goal (and
	(bought item0)
	(bought item1)
	(have_enough currency0)
))
)

