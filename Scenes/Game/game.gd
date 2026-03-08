extends Node
const PIPES = preload("uid://cqw1mv1g66iyx")


@onready var pipes_holder: Node = $PipesHolder
@onready var upper_spawn: Marker2D = $UpperSpawn
@onready var lower_spawn: Marker2D = $LowerSpawn

@export var m_Space: float = 0.0


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		GameManager.load_main_scene()
		


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_pipes()


func spawn_pipes() -> void:
	var new_pipe: Pipes = PIPES.instantiate()
	var random_y: float = randf_range(
		upper_spawn.position.y,
		lower_spawn.position.y
	)
	new_pipe.position = Vector2(
		randf_range(
			upper_spawn.position.x,
			upper_spawn.position.x + m_Space
		),
		random_y
	)
	pipes_holder.add_child(new_pipe)
	

func _on_spawn_timer_timeout() -> void:
	spawn_pipes()
