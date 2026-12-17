extends Node2D

var coins = 0
var cookie_increment = 1
var upgrade_price = 20
var love = 0
var oven_price = 20
var ovens = 0
var tank_price = 60
var tanks = 0
var mixers = 0
var mixer_price = 150

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$SecondTimer.start(0.1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func modify_stats():
	%Stats.text = ("1 click = " + str(cookie_increment) + 
	" cookies!\n(1 cookie = 1 coin)" +
	"\nLove: " + str(love)
	+ " (multiplier, get from reading story)")
	
	
func _on_add_click_pressed() -> void:
	if coins >= upgrade_price:
		cookie_increment += 1
		coins -= upgrade_price
		upgrade_price = int(upgrade_price * 2.5)
		modify_stats()
	else:
		pass
	$AddClick.text = "+1 cookie per click ($" + str(upgrade_price) + ")"


func _on_add_oven_pressed() -> void:
	if coins >= oven_price:
		coins -= oven_price
		ovens += 1
		oven_price = int(oven_price * 1.3)
		$AddOven.text = "Add oven ($" + str(oven_price) + "), " + str(ovens) + "/s"
		


func _on_second_timer_timeout() -> void:
	if ovens:
		var oven_increment = ovens * 1
		$OvenIncrement.text = "+" + str(oven_increment)
		coins += oven_increment
		%cookie.clicks += oven_increment
		
	if tanks:
		var tank_increment = tanks * 2
		$TankIncrement.text = "+" + str(tank_increment)
		coins += tank_increment
		%cookie.clicks += tank_increment
		
	if mixers:
		var mixer_increment = mixers * 4
		$MixerIncrement.text = "+" + str(mixer_increment)
		coins += mixer_increment
		%cookie.clicks += mixer_increment
	
	modify_stats()
	modify_display()
	%story.change_ctc_display()
	
	$SecondTimer.start(1)
	$FlashTimer.start(0.3)
	

func modify_display():
	%main_ui/Coins.text = "Coins: " + str(coins)
	%cookie/ClicksCounter.text = "Cookies: " + str(%cookie.clicks)

func _on_flash_timer_timeout() -> void:
	if $OvenIncrement.text:
		$OvenIncrement.text = ""
	if $TankIncrement.text:
		$TankIncrement.text = ""
	if $MixerIncrement.text:
		$MixerIncrement.text = ""


func _on_add_tank_pressed() -> void:
	if coins >= tank_price:
		coins -= tank_price
		tanks += 1
		tank_price = int(tank_price * 1.4)
		$AddTank.text = "Add tank ($" + str(tank_price) + "), " + str(tanks) + "/s"


func _on_add_mixer_pressed() -> void:
	if coins >= mixer_price:
		coins -= mixer_price
		mixers += 1
		mixer_price = int(mixer_price * 1.9)
		$AddMixer.text = "Add mixer ($" + str(mixer_price) + "), " + str(mixers) + "/s"
