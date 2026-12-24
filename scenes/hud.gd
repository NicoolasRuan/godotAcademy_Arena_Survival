extends CanvasLayer

func update_points_text(value: int) -> void:
	$Points.set("text", str("points: ", value))

func update_enemies_alive_text(value: int) -> void:
	$Enemies.set("text", str("enemies alive: ", value))
