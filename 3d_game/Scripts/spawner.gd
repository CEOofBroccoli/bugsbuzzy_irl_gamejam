extends Node3D

const ENEMY_SCENE = preload("res://scenes/enemy.tscn")
@onready var audio_stream_player = $AudioStreamPlayer


func _on_timer_timeout():
	var enemy = ENEMY_SCENE.instantiate()
	enemy.global_position = global_position
	# Optional: match rotation (3D uses rotation, not global_rotation)
	enemy.rotation = rotation
	add_child(enemy)
	print("Enemy spawned!")
