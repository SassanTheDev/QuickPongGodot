extends Node2D

var player_score = 0
var opponent_score = 0

func onPlayerScoreEntered(_body: Node2D) -> void:
	get_node("Ball").visible = false
	opponent_score += 1
	get_node("ScorePanel/OpponentScoreLabel").text = str(opponent_score)
	get_node("ScorePanel").visible = true
	get_node("Timer").start()


func onOpponentScoreEntered(_body: Node2D) -> void:
	get_node("Ball").visible = false
	player_score += 1
	get_node("ScorePanel/PlayerScoreLabel").text = str(player_score)
	get_node("ScorePanel").visible = true
	get_node("Timer").start()


func onTimerTimeout() -> void:
	get_node("Ball").visible = true
	get_node("Player").is_hit = true
	get_node("ScorePanel").visible = false
	get_node("Ball").position = Vector2(945, 550)
	get_node("Ball").velocity = Vector2(randf_range(-1, 1), randf_range(-0.3, 0.3)).normalized() * 400
	get_node("Ball").speed_multiplier = 1.05
