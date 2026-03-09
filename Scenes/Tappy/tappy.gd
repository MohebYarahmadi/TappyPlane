extends CharacterBody2D

class_name Tappy

#signal on_plane_died

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
const JUMP_POWER: float = -350.0
var m_run_speed: int = 350
var m_gravity: float = ProjectSettings.get("physics/2d/default_gravity")
var m_jumped: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("power"):
		m_jumped = true
		velocity.y = JUMP_POWER
	
	if event is InputEventScreenTouch:
		m_jumped = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func get_input() -> void:
	velocity.x = 0
	var right: bool = Input.is_action_pressed("ui_right")
	var left: bool = Input.is_action_pressed("ui_left")

	if right:
		velocity.x += m_run_speed
	if left:
		velocity.x -= m_run_speed

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	fly(delta)
	#get_input()
	move_and_slide()
	
	if is_on_floor():
		die()


func fly(delta: float) -> void:
	velocity.y += m_gravity * delta
	if m_jumped:
		velocity.y = JUMP_POWER
		m_jumped = false
		animation_player.play("thrust")


func die() -> void:
	#on_plane_died.emit()
	SignalHub.emit_on_plane_died()
	get_tree().paused = true
