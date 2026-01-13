extends RigidBody3D

var result = 1
var checktimer = 0
var checktime = 1
var posnodes

func _process(delta: float) -> void:
	#print(checktimer)
	checktimer += delta
	if checktimer > checktime:
		posnodes = $PosNodes.get_children()
		var ymax = 0
		for i in posnodes:
			if i.position.y > ymax:
				ymax = i.position.y
				result = i.name
		
		checktimer = 0
		print(result)
