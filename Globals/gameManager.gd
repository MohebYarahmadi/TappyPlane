extends Node

const MAIN = preload("uid://bu71c00sm0tnq")
const GAME = preload("uid://cnvb2te3xudyx")


func load_main_scene() -> void:
	get_tree().change_scene_to_packed(MAIN)

func load_game_scene() -> void:
	get_tree().change_scene_to_packed(GAME)
