extends Node2D

@onready var character_body_2d: CharacterBody2D = $CharacterBody2D
var clicks = 0

func _ready() -> void:
	character_body_2d.input_pickable = true
	character_body_2d.input_event.connect(_on_character_input_event)


func _on_character_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var cookie_increment = %shop.cookie_increment
		clicks += cookie_increment
		$CharacterBody2D/ClicksCounter.text = "Cookies: " + str(clicks)
		%shop.coins += %shop.cookie_increment
		%shop/Coins.text = "Coins: " + str(%shop.coins)
		$CharacterBody2D/CookieAnimationTimer.start(0.1)
		$CharacterBody2D/AnimatedSprite2D.animation = "clicked"
		


func _on_cookie_animation_timer_timeout() -> void:
	$CharacterBody2D/AnimatedSprite2D.animation = "default"
