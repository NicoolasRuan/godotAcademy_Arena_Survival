extends RigidBody2D

signal enemy_defeated

const enemy_speed: float = 50.0
var enemy_hp: float = 20.0

var player_pos: Vector2

func _ready() -> void:
	#print(player.position)
	set_gravity_scale(0)
	add_to_group("enemies")

func take_damage(amount: int) -> void:
	enemy_hp -= amount
	
	if(enemy_hp <= 0):
		enemy_defeated.emit()
		self.queue_free()
	
func _physics_process(delta: float) -> void:
	move_and_collide(position.direction_to(player_pos) * delta * enemy_speed)

func _on_player_follow_position(pos: Vector2) -> void:
	player_pos = pos
