(define (problem cashpoint)
(:domain cashpoint)
(:objects 
	location0 - location
	location1 - location
	currency0 - currency
	item0 - item
	item1 - item
	item2 - item
)


(:init
	(at location1)
	(canwithdraw location1)
	(canbuy location1 item0)
	(canbuy location1 item1)
	(canbuy location0 item2)
	(currencyOf item0 currency0)
	(currencyOf item1 currency0)
	(currencyOf item2 currency0)
	(= (inpocket currency0) 0)
	(= (currency_goal currency0) 45)
	(= (price item0) 39)
	(= (price item1) 20)
	(= (price item2) 46)
	(= (balance currency0) 225)
)
(:goal (and
	(bought item0)
	(bought item1)
	(bought item2)
	(have_enough currency0)
))
)

