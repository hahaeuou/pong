extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_left_score_area_body_entered(_body: Node2D) -> void:
	$RightScore.p2_score += 1
	$Ball.call("new_round")


func _on_right_score_area_body_entered(_body: Node2D) -> void:
	$LeftScore.p1_score += 1
	$Ball.call("new_round")
