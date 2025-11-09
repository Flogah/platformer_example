extends Area2D

# export allows simple tweaking right in the editor, instead of just through code
# using a variable for such a simple code snippet might seem overkill, but it's good practice to not just use numbers in functions
# give everything good names
@export var damage : int = 1

func _on_player_entered(body):
	body.hurt(damage)
