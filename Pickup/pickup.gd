extends Area2D

# export allows you to change the variable in the editor, rather than just through code
# very useful for testing and fine-tuning
@export var healing: int = 1

func _on_body_entered(body):
	# I reuse the hurt function to instead heal the player
	body.hurt(healing)
	# queue_free deletes the node, so it's picked up
	queue_free()
