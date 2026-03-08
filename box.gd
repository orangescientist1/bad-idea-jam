extends CharacterBody3D

@onready var camera: Camera3D = $"../Camera3D"
var _rotateSpeed := 2

func _physics_process(delta: float) -> void:
	var input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if input_dir != Vector2.ZERO:
		rotate_y((input_dir.x * _rotateSpeed) * delta)
		rotate_x((input_dir.y * _rotateSpeed) * delta)
