extends CharacterBody2D
## Multiplier to addition to ball's y velocity from paddle's y velocity.
@export var moving_plat_efficiency := 0.2
@export var speed := 216.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_round()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		var platform_speed = PhysicsServer2D.body_get_state(collision.get_collider().get_rid(), PhysicsServer2D.BODY_STATE_LINEAR_VELOCITY)
		velocity += platform_speed * moving_plat_efficiency if collision.get_collider() is AnimatableBody2D else Vector2.ZERO
		velocity *= 1.04
		print(platform_speed)


func new_round():
	print("new round")
	var angle = randf_range(-PI / 4, PI / 4) if randf() < 0.5 else randf_range(-PI / 4, PI / 4) + PI
	position = Vector2(600, 450)
	velocity = Vector2(cos(angle), sin(angle)).normalized() * speed
