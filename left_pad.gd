extends AnimatableBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("p1_up") and position.y > 0:
		position.y -= 900 * delta
	if Input.is_action_pressed("p1_down") and position.y < 900:
		position.y += 900 * delta
