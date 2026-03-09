extends Node

const MAIN = preload("uid://bu71c00sm0tnq")
const GAME = preload("uid://cnvb2te3xudyx")
const SIMPLE_CHAGGE = preload("uid://ciya0n35p63u")
const COMPLEX_CHANGE = preload("uid://ial1v6i5tt86")

var next_scene: PackedScene
var cx: ComplexChange

func _ready() -> void:
	cx = COMPLEX_CHANGE.instantiate()
	add_child(cx)
	
func change_to_next() -> void:
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)


func start_transition(to_scene: PackedScene) -> void:
	next_scene = to_scene
	cx.play_anim()


func load_main_scene() -> void:
	start_transition(MAIN)
	#next_scene = MAIN
	#get_tree().change_scene_to_packed(SIMPLE_CHAGGE)

func load_game_scene() -> void:
	start_transition(GAME)
	#next_scene = GAME
	#get_tree().change_scene_to_packed(SIMPLE_CHAGGE)
