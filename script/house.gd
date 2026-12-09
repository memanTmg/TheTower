extends Node2D

@export var interior_scene : PackedScene

var player_last_position : Vector2

# To find area2d and label nodes
@onready var detection_area = $Area2D
@onready var prompt = $Area2D/Label
@onready var player = $"../substitute mc"

var player_nearby = false

func _ready():
	prompt.hide()
	detection_area.body_entered.connect(_on_body_entered)
	detection_area.body_exited.connect(_on_body_exited)

func _process(_delta):
	if player_nearby and Input.is_action_just_pressed("interact"):
		player_last_position = player.global_position
		get_tree().change_scene_to_packed(interior_scene)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_nearby = true
		prompt.show()

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_nearby = false
		prompt.hide()
