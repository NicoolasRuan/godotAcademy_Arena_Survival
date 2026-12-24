extends Node2D

@export var bullet: PackedScene
@export var enemy: PackedScene


const max_screen_width = 1152
const max_screen_heigth = 648

var points: int = 0
var points_per_enemy: int = 100
var enemies_in_scene: int = 0

func _on_player_shoot(bullet_position: Vector2, bullet_last_direction: Vector2) -> void:
	var new_bullet = bullet.instantiate()
	add_child(new_bullet)
	new_bullet.position = bullet_position
	new_bullet.direction = bullet_last_direction

func _on_enemy_enemy_defeated() -> void:
	points += points_per_enemy
	enemies_in_scene-=1
	
	$Hud.update_points_text(points)
	$Hud.update_enemies_alive_text(enemies_in_scene)

func _on_timer_timeout() -> void:
	#print("current connections: ", $Player.follow_position.get_connections().size())
	var new_enemy = enemy.instantiate()
	add_child(new_enemy)
	new_enemy.position = _generate_enemy_pos()
	
	# update enemies alive HUD
	enemies_in_scene+=1
	$Hud.update_enemies_alive_text(enemies_in_scene)
	
	# connecting signals
	new_enemy.enemy_defeated.connect(_on_enemy_enemy_defeated)
	$Player.follow_position.connect(new_enemy._on_player_follow_position)
	
	# restarting timer
	$Timer.start(randi_range(1, 3))
	

func _generate_enemy_pos() -> Vector2:
	var pos = Vector2.ZERO
	var side = randi_range(0, 3)
	
	match side:
		0:
			pos.x = 5
			pos.y = randi_range(5, max_screen_heigth - 5) 
		1: 
			pos.x = max_screen_width - 5
			pos.y = randi_range(5, max_screen_heigth - 5)
		2: 
			pos.y = 5
			pos.x = randi_range(5, max_screen_width - 5)
		3: 
			pos.y = max_screen_heigth - 5
			pos.x = randi_range(5, max_screen_width - 5) 
	return pos
			
