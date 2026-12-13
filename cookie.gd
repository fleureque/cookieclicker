extends Node2D

@onready var character_body_2d: CharacterBody2D = $CharacterBody2D
var clicks = 0


func _ready() -> void:
	character_body_2d.input_pickable = true
	character_body_2d.input_event.connect(_on_character_input_event)


func _on_character_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		clicks += 1
		$CharacterBody2D/ClicksCounter.text = "Clicks: " + str(clicks)
		
