extends Area2D

var direction: Vector2
const SPEED: float = 600.0
var bullet_damage: float = 10.0


func _process(delta: float) -> void:
	
	if direction:
		position += direction * SPEED * delta
	else:
		position += Vector2(1,0) * SPEED * delta
	
	if position.x > 1152 || position.x < 0:
		self.queue_free()
		#print("REMOVEU")
	if position.y > 648 || position.y < 0:
		self.queue_free()
		#print("REMOVEU")


func _on_body_entered(body: Node2D) -> void:
	#print(body.name)
	#if body.name == "Enemy":
	#	body.enemy_hp -= bullet_damage
	#	self.queue_free()
		
	if body.is_in_group("enemies"):
		body.take_damage(bullet_damage) 
		self.queue_free()
