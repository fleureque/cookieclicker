extends Node2D

var coins = 0
var cookie_increment = 1
var upgrade_price = 20

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_add_click_pressed() -> void:
	if coins > upgrade_price:
		cookie_increment += 1
		coins -= upgrade_price
		upgrade_price = int(upgrade_price * 2.5)
		%Stats.text = "1 click = " + str(cookie_increment) + " cookies!\n(1 cookie = 1 coin)" 
	else:
		pass
	$add_click.text = "Add 1 cookie per click ($" + str(upgrade_price) + ")"
