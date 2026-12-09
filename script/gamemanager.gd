extends Node2D
	
var player_last_position : Vector2

@onready var player =$"../y_sort/substitute mc"

func enter_house(interior_scene : PackedScene):
	get_tree().change_scene_to_packed(interior_scene)
	player_last_position = player.global_position
