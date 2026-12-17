extends Node2D

@onready var time_label = $main_screen/HBoxContainer/VBoxContainer/Time
@onready var point_label = $main_screen/HBoxContainer/VBoxContainer/Point
@onready var tittle = $main_screen/HBoxContainer/VBoxContainer/Tittle
@onready var time_label_osd = $Time
@onready var point_label_osd = $Point

var is_start = false
static var auto_start := false
var paused = true

var time := 0.0
var point := 0

func _ready() -> void:
	if auto_start:
		time_label_osd.show()
		point_label_osd.show()
		paused = false
		is_start = true
		$main_screen.hide()

func lose():
	paused = true
	time_label.show()
	point_label.show()
	point_label_osd.hide()
	time_label_osd.hide()
	tittle.text = "You Lose"
	$main_screen.show()
	time_label.text = "Time Survive: "+str(int(time))
	point_label.text = "Poin :" +str(point)


func _process(delta: float) -> void:
	if paused: return

	time += delta
	time_label_osd.text = "Time: "+str(int(time))
	point_label_osd.text = "Point: "+str(point)
	
	if $CharacterBody2D.position.y  > 800:
		lose()


func _on_button_pressed() -> void:
	if is_start:
		auto_start = true
		get_tree().reload_current_scene()

	time_label_osd.show()
	point_label_osd.show()
	paused = false
	is_start = true
	$main_screen.hide()


func _on_button_2_pressed() -> void:
	get_tree().quit()


func _on_point_checker_body_entered(body: Node2D) -> void:
	point += 1
	$CharacterBody2D.spawn_box()
