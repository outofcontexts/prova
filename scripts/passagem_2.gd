extends Area2D

func _ready():
	visible = false
	$CollisionShape2D.set_deferred("disabled", true)

func aparecer():
	visible = true
	$CollisionShape2D.set_deferred("disabled", false)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		get_tree().change_scene_to_file('res://scenes/fim.tscn')
		visible = false
		$CollisionShape2D.set_deferred("disabled", true)
		
		var hud = get_parent().get_node("HUD")
		hud.proxima_fase()
