extends Node2D

var coins = 0
var cookie_increment = 1
var upgrade_price = 20
var grandmas = 0
var love = 0
var love_requirement = 1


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
		%Stats.text = ("1 click = " + str(cookie_increment) + 
		" cookies!\n(1 cookie = 1 coin)" 
		+ "\nGrandmas: " + str(grandmas) + 
		"\nLove: " + str(love)
		+ " (get love from unlocking story chapters)")
		 
	else:
		pass
	$add_click.text = "+1 cookie per click ($" + str(upgrade_price) + ")"


func _on_add_grandma_pressed() -> void:
	if love > love_requirement:
		love -= love_requirement
		grandmas += 1
