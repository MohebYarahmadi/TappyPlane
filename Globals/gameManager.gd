extends Node

const MAIN = preload("uid://bu71c00sm0tnq")
const GAME = preload("uid://cnvb2te3xudyx")
const SIMPLE_CHAGGE = preload("uid://ciya0n35p63u")

var next_scene: PackedScene

func change_to_next() -> void:
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)

func load_main_scene() -> void:
	next_scene = MAIN
	get_tree().change_scene_to_packed(SIMPLE_CHAGGE)

func load_game_scene() -> void:
	next_scene = GAME
	get_tree().change_scene_to_packed(SIMPLE_CHAGGE)
