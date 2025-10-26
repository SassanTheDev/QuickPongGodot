extends Sprite2D
var paddle_offset = 75
var s_ball
var random_ball_pos = 0
var s_player
var is_hit = false
func _ready():
	s_player = get_parent().get_node("Player")
	s_ball = get_parent().get_node("Ball")
func _physics_process(_delta):
	if(s_player.is_hit):
		s_player.is_hit = false
		random_ball_pos = randf_range(-100, 100)
		print(random_ball_pos)
	if(s_ball.visible and !is_hit):
		position.y = s_ball.position.y - paddle_offset + random_ball_pos


func onBodyEntered(body, direction):
	body.velocity = Vector2(direction.x, direction.y) * 400
	body.velocity *= body.speed_multiplier
	body.speed_multiplier += 0.2
	is_hit = true

func onTopBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(-0.8, -0.8))

func onTopMidBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(-0.4, -0.4))

func onMidBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(-1, 0))

func onBotMidBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(-0.4, 0.4))

func onBotBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(-0.8, 0.8))
