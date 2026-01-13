extends Node

var HAND_SCORES := {
	"1s": "Value of 1s",
	"2s": "Value of 2s",
	"3s": "Value of 3s",
	"4s": "Value of 4s",
	"5s": "Value of 5s",
	"6s": "Value of 6s",

	"1 Pair": "Value of pair",
	"2 Pair": "Value of pairs",
	"3 of a Kind": "Value of 3oak",
	"4 of a Kind": "Value of 4oak",
	"5 of a Kind (Bugle)": 50,
	"Full House": "Value of hand",

	"Small Straight": 15,
	"Medium Straight": 25,
	"Large Straight": 35,

	"All odds": "Value of evens",
	"All evens": "Value of odds",

	"Anything under 15": "Value of hand if 15 or under, else 0",
	"Anything over 20": "Value of hand if 20 or over, else 0",

	"Snake Eyes (SRFBT)": "Value of other 3 dice (excluding the two 1s)",
	"Double Down": "Value of hand (same as last turn’s hand)",
	"Evil Pair": "2x pair value (discard pair first)",
	"Evil 3OAK": "2x 3oak value (discard 3oak first)",

	"Quick Pair": "Value of pair (+15 if first scored hand)",
	"Quick 3": "Value of 3oak (+20 if first scored hand)",

	"Hourglass": "Chance (half value if hourglass expired)",
	"Topdeck": "Value of scoring dice (must be first roll)",
	"Mulligan": "Value of scoring dice (second roll only)"
}


func _on_button_pressed() -> void:
	var Hand1Path = $"Hand1/Hand Type/Label"
	var Hand2Path = $"Hand2/Hand Type/Label"
	var Hand3Path = $"Hand3/Hand Type/Label"
	var Hand4Path = $"Hand4/Hand Type/Label"
	var Hand5Path = $"Hand5/Hand Type/Label"
	
	var keysarray = HAND_SCORES.keys()
	keysarray.shuffle()
	
	Hand1Path.text = keysarray[0]
	Hand2Path.text = keysarray[1]
	Hand3Path.text = keysarray[2]
	Hand4Path.text = keysarray[3]
	Hand5Path.text = keysarray[4]


func _on_reset_pressed() -> void:
	var scorepaths = [$"Hand1/P1Score/LineEdit",
					$"Hand1/P2Score/LineEdit",
					$"Hand2/P1Score/LineEdit",
					$"Hand2/P2Score/LineEdit",
					$"Hand3/P1Score/LineEdit",
					$"Hand3/P2Score/LineEdit",
					$"Hand4/P1Score/LineEdit",
					$"Hand4/P2Score/LineEdit",
					$"Hand5/P1Score/LineEdit",
					$"Hand5/P2Score/LineEdit"]
	
	for i in scorepaths:
		i.text = ""
