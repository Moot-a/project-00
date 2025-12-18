extends StaticBody3D

var hp = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func take_hit():
	if hp <= 0:
		print("destroyed")
	hp -= 1
	print(hp)
