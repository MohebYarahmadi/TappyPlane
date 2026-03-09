extends Control

class_name GameUi


@onready var game_over_label: Label = $MarginContainer/GameOverLabel
@onready var score_lable: Label = $MarginContainer/ScoreLable

var _points: int = 0

func _ready() -> void:
	SignalHub.on_plane_died.connect(on_plane_died)
	SignalHub.on_point_scored.connect(on_point_scored)
	update_score_label()


func update_score_label() -> void:
	score_lable.text = "%03d" % _points

func on_plane_died() -> void:
	game_over_label.show()


func on_point_scored() -> void:
	_points += 1
	update_score_label()
