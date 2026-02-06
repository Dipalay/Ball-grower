extends Control

@onready var pilka: Panel = $Panel
var rozmiar = 60.0
const CEL = 400.0

func _ready():
	pilka.size=Vector2(rozmiar,rozmiar)
	pilka.position=get_viewport_rect().size/2-pilka.size/2
	
func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		rozmiar+=15.0
		pilka.size=Vector2(rozmiar,rozmiar)
		pilka.position=get_viewport_rect().size/2-pilka.size/2
		if rozmiar>=CEL:
			pilka.get_theme_stylebox("panel").bg_color = Color(1, 0.3, 0.3)
			print("You won! Size: ", rozmiar)
