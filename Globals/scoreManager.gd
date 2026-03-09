extends Node

const SCORES_PATH: String = "user://tappyscore.res"	# .tres for text format file

var _high_score: int = 0:
	get:
		return _high_score
	set(value):
		if value > _high_score:
			_high_score = value
			save_high_score()


func _ready() -> void:
	load_high_score()


func load_high_score() -> void:
	if ResourceLoader.exists(SCORES_PATH):	
		var hsr: HighScoreResource = load(SCORES_PATH)
		if hsr: _high_score = hsr._high_score
	

func save_high_score() -> void:
	var hsr: HighScoreResource = HighScoreResource.new()
	hsr._high_score = _high_score
	ResourceSaver.save(hsr, SCORES_PATH)
