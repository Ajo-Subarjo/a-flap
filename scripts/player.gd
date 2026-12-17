extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

const BOX = preload("res://scene/box.tscn")

func _physics_process(delta: float) -> void:
	if $"..".paused: return

	velocity += get_gravity() * delta

	move_and_slide()
	

func _process(delta: float) -> void:
	if $"..".paused: return


	if Input.is_action_just_pressed("control"):
		print("pressd")
		velocity.y = JUMP_VELOCITY

	if velocity.y >= 200:
		var tween = create_tween()
		tween.set_trans(Tween.TRANS_SINE)
		tween.tween_property($".", 'rotation', deg_to_rad(40.0), 0.1).set_ease(Tween.EASE_IN)
		tween.tween_property($".", 'rotation', deg_to_rad(-5.0), 0.1).set_ease(Tween.EASE_IN)



func spawn_box():
	var box =  BOX.instantiate()
	box.global_position = $Marker2D.global_position
	get_tree().current_scene.add_child(box)
