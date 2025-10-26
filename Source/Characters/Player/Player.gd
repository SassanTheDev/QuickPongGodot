extends Sprite2D
var is_hit = false
var paddle_offset = 75
var s_opponent
func _ready():
	s_opponent = get_parent().get_node("Opponent")
func _physics_process(_delta):
	# Get global mouse Y position
	var mouse_y := get_global_mouse_position().y
	#print(mouse_y - paddle_offset)
	#if(mouse_y - paddle_offset >= 175 and mouse_y - paddle_offset <= 905):
	global_position.y = mouse_y - paddle_offset

func onBodyEntered(body, direction):
	body.velocity = Vector2(direction.x, direction.y) * 400
	body.velocity *= body.speed_multiplier
	body.speed_multiplier += 0.2
	is_hit = true
	s_opponent.is_hit = false

func onTopBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(0.8, -0.8))

func onTopMidBodyEntered(body: Node2D) -> void:
	body.velocity = Vector2(0.4, -0.4) * 400
	onBodyEntered(body, Vector2(0.4, -0.4))

func onMidBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(1, 0))

func onBotMidBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(0.4, 0.8))

func onBotBodyEntered(body: Node2D) -> void:
	onBodyEntered(body, Vector2(0.8, 0.8))
