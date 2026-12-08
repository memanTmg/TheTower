extends Node2D

const INTERIOR = preload("res://house_scene/house_1_interior.tscn")

# To find area2d and label nodes
@onready var detection_area = $Area2D
@onready var prompt = $Area2D/Label

var player_nearby = false

func _ready():
	prompt.hide()
	detection_area.body_entered.connect(_on_body_entered)
	detection_area.body_exited.connect(_on_body_exited)

func _process(_delta):
	if player_nearby and Input.is_action_just_pressed("interact"):
		print("E pressed!")
		get_tree().change_scene_to_packed(INTERIOR)


func _on_body_entered(body):
	if body.is_in_group("player"):
		player_nearby = true
		prompt.show()

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_nearby = false
		prompt.hide()
