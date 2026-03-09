extends Node2D

class_name Pipes

@onready var laser: Area2D = $Laser
@onready var score_sound: AudioStreamPlayer = $ScoreSound

const SPEED: float = 120.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.on_plane_died.disconnect(on_plane_died)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.x -= SPEED * delta
	

func on_plane_died() -> void:
	disconnet_laser()


func disconnet_laser() -> void:
	if laser.body_exited.is_connected(_on_laser_body_exited):
		laser.body_exited.disconnect(_on_laser_body_exited)

	
func _on_screen_notifier_screen_exited() -> void:
	queue_free()


# Extra protection for notifier screen exited, maybe that not work properly
func _on_life_timer_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Tappy:
		body.die()


func _on_laser_body_exited(body: Node2D) -> void:
	if body is Tappy:
		score_sound.play()
		disconnet_laser()
		SignalHub.emit_on_point_scored()
