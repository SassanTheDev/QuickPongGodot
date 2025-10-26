extends CharacterBody2D

var speed_multiplier
func _ready():
	speed_multiplier = 1.05
	velocity = Vector2(randf_range(-1, 1), randf_range(-0.3, 0.3)).normalized() * 400


func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
