extends Area2D

const TILE_SIZE = 110

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		$CollisionShape2D.set_deferred("disabled", true)
		$AnimatedSprite2D.play("collect")
		
		await get_tree().create_timer(0.3).timeout
		
		var hud = get_parent().get_node("HUD")
		hud.add_score(1)
		
		position = Vector2(
			randi_range(0, 960),
			randi_range(0, 540)
		)
		
		$AnimatedSprite2D.play("idle")
		$CollisionShape2D.set_deferred("disabled", false)
