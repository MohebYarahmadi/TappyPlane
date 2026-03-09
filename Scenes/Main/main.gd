extends Control

@onready var high_score_label: Label = $MarginContainer/HighScoreLabel

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("power"):
		GameManager.load_game_scene()
		
	
	if event is InputEventScreenTouch:
		GameManager.load_game_scene()


func _ready() -> void:
	get_tree().paused = false
	update_high_score_label()


func update_high_score_label() -> void:
	high_score_label.text = "%03d" % ScoreManager._high_score
