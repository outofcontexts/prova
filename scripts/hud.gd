extends CanvasLayer

var score = 0
var objetivo = 3
var fase = 1
var portal = false

@onready var label = $Score
@onready var label_fase = $Fase

func _ready():
	label.text = str(score)
	label_fase.text = "Fase " + str(fase)

func add_score(value):
	score += value
	label.text = str(score)
	
	if score >= objetivo and not portal:
		portal = true
		avancar_fase()
	
func avancar_fase():
	var portal = get_parent().get_node("Portal")
	portal.aparecer()

func proxima_fase():
	fase += 1
	score = 0
	objetivo = fase * 10
	label.text = str(score)
	label_fase.text = "Fase " + str(fase)
	
	if get_tree():
		get_tree().reload_current_scene()
