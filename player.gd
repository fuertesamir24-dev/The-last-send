extends CharacterBody2D


@export var speed: float = 140.0
@export var gravity: float = 980.0



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	velocity = direction * speed
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == self:
		get_tree().change_scene_to_file("res://interior_cafe.tscn")


func _on_salida_2_body_entered(body: Node2D) -> void:
	if body == self:
		get_tree().change_scene_to_file("res://Test.tscn")
