extends Node2D

@onready var character_body_2d: CharacterBody2D = $CookieBody
@export var clicks = 0

func _ready() -> void:
	character_body_2d.input_pickable = true
	character_body_2d.input_event.connect(_on_character_input_event)


func _on_character_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var cookie_increment = %shop.cookie_increment
		clicks += cookie_increment
		$ClicksCounter.text = "Cookies: " + str(clicks)
		%shop.coins += %shop.cookie_increment
		%main_ui/Coins.text = "Coins: " + str(%shop.coins)
		$CookieBody/CookieAnimationTimer.start(0.1)
		$CookieBody/AnimatedSprite2D.animation = "clicked"
		%main_ui/Kitty.texture = load("res://kitty_yawn.png")
		$CookieAdd.text = "+ " + str(cookie_increment)
		%story.change_ctc_display()


func _on_cookie_animation_timer_timeout() -> void:
	$CookieBody/AnimatedSprite2D.animation = "default"
	%main_ui/Kitty.texture = load("res://kitty.png")
	$CookieAdd.text = ""
