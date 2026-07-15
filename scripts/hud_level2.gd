extends CanvasLayer

var score = 0
var objetivo = 10
var fase = 2

@onready var label = $Score
@onready var label_fase = $Fase

func _ready():
	label.text = str(score)
	label_fase.text = "Fase " + str(fase)

func add_score(value):
	score += value
	label.text = str(score)
	
	if score >= objetivo:
		get_parent().get_node("Portal").aparecer()
	
func avancar_fase():
	var portal = get_parent().get_node("Portal")
	portal.aparecer()

func proxima_fase():
	fase += 2
	score = 0
	objetivo = fase * 10
	label.text = str(score)
	label_fase.text = "Fase " + str(fase)
