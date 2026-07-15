extends Area2D

func _ready():
	visible = false
	$CollisionShape2D.set_deferred("disabled", true)

func aparecer():
	visible = true
	$CollisionShape2D.set_deferred("disabled", false)
	
	position = Vector2(
		randi_range(0, 960),
		randi_range(0, 540)
	)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		#get_tree().change_scene_to_file('res://scenes/level2.tscn')
		visible = false
		$CollisionShape2D.set_deferred("disabled", true)
		
		var hud = get_parent().get_node("HUD")
		hud.proxima_fase()
