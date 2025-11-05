extends Area2D

@export var damage : int = 1

func _on_player_entered(body):
	body.hurt(damage)
