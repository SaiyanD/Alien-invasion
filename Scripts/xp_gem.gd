extends Area2D

@export var xp_value: int = 5

func _ready() -> void:
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _draw() -> void:
	draw_circle(Vector2.ZERO, 5.0, Color.GREEN)



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.call("add_xp", xp_value)
		queue_free()
