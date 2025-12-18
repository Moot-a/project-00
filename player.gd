extends Camera3D

@onready var aim_ray: RayCast3D = $AimRay

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("chop"):
		aim_ray.force_raycast_update()
		if aim_ray.is_colliding():
			var colliding_node := aim_ray.get_collider() as Node
			if colliding_node == null:
				print("Hit, but collider wasn't a Node")
				return
			if colliding_node.is_in_group("tree"):
				colliding_node.take_hit()
				print("Hit tree: ", colliding_node.name)
			else:
				print("Hit not tree: ", colliding_node.name)
		else:
			print("Miss")
