extends Control
var shop_vis = true
var speed_multiply = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_toggle_shop_vis_pressed() -> void:
	if shop_vis:
		%shop.visible = false
		shop_vis = false
		$toggle_shop_vis.text = "Show Shop"
	else:
		%shop.visible = true
		shop_vis = true
		$toggle_shop_vis.text = "Hide Shop"

func _on_speed_up_pressed() -> void:
	if speed_multiply:
		speed_multiply = false
		%cookie/CookieBody.speed /= 2
		%shop.cookie_increment /= 3
		%shop.cookie_increment = int(%shop.cookie_increment)
		%shop/Stats.text = "1 click = " + str(%shop.cookie_increment) + " cookies!\n(1 cookie = 1 coin)"
		$speed_up.text =  "Speed up cookie (2x), earn 3x cookies! (Inactive)"
	else:
		speed_multiply = true
		%cookie/CookieBody.speed *= 2
		%shop.cookie_increment = int(%shop.cookie_increment * 3)
		%shop/Stats.text = ("1 click = " + str(%shop.cookie_increment) + 
		" cookies!\n(1 cookie = 1 coin)" 
		+ "\nGrandmas: " + str(%shop.grandmas) + 
		"\nLove: " + str(%shop.love)
		+ " (get love from unlocking story chapters)")
		$speed_up.text =  "Speed up cookie (2x), earn 3x cookies! (Active)" 
		


func _on_about_pressed() -> void:
	var is_expanded = $about.get_meta("expanded")
	if is_expanded:
		$about.text = "Show Credits"
		$about.set_meta("expanded", false)
	else:
		$about.text = "Code by @fleureque (itch.io and GitHub), assets by @sty.bry (instagram). Click to hide."
		$about.set_meta("expanded", true)
		
