extends Node2D


var start_pos = 0

var maxpos = 700
var minposs = -300



func _ready() -> void:
	for child in get_children():
		child.position.y = random_obstacle_y_position()



func _process(delta: float) -> void:
	if  $"..".paused == true:
		return
	
	
	for child in get_children():
		child.position.x -= 2
		

func reset_obstacle_position(id:int):
	var node = get_child(id)
	print("before y= ", node.position.y )
	node.position.x = start_pos
	node.position.y = random_obstacle_y_position()
	print("after y= ", node.position.y )



func random_obstacle_y_position():
	return randf_range(200.0, 500.0)


func _on_obstacle_out_view(id:int) -> void:
	reset_obstacle_position(id)


func _on_collision_checker_body_entered(body: Node2D) -> void:
	$"..".paused = true
	$"..".lose()
