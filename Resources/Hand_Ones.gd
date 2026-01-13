extends BugleHand
class_name Hand_Ones

func _init():
	hand_name = "Ones"

func score(dice: Array) -> int:
	var onescount = 0
	for i in dice:
		if i.value == 1:
			onescount += 1
	return onescount
