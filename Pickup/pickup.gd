extends Area2D

func _on_body_entered(body):
	# I reuse the hurt function to instead heal the player
	body.hurt(-1)
	# queue_free deletes the node, so it's picked up
	queue_free()
