extends Control
var unlock_cookies = 20
var starting = true
const STORY = {0: ["Story will unlock as you continue."], 1:
	["The room smells of brown sugar and warm batter. As you breathe it in, your spine tingles pleasantly.",
	"The room smells of brown sugar and warm batter. As you breathe it in, your spine tingles pleasantly.",
	"Your body's instantly calmed by the familiar scent, but your mind is anything but.",
	"You're no longer baking. Instead, as you close your eyes to stop the tears before they fall, you're transported back to that time.",
	"...Everything smells of Grandma. Lovely Grandma.",
	"It's the same kitchen physically. But is it really the same? The kitchen you remember never made you feel this empty, this hollow. It was the warmest place on earth back then.",
	"You open your eyes again, slowly but surely. The golden-brown crust baked into the rims of the cookies, flakes up. Tantalising, delectable. They look amazing. But...",
	"But baking the cookies feels like grasping for something that's never quite in your reach. Missing half the time, yet hitting the mark the other half.",
	"Maybe baking more cookies will help you remember.",
	"You've finished this chapter."],
	2: ["As you lift the next batch of cookies from the baking paper, you lean against the kitchen counter.",
	"You're washed back in a pleasant stream of memory.",
	"Sitting on the counter, swinging your legs and eagerly peering up at Grandma as she stirred the batter.",
	"She stood, facing you. She'd always pretend that she wouldn't give the batter to you to lick.",
	"You both knew the truth. She'd end up caving in the end with a frown on her face, secretly glowing in joy.",
	"Out of all the scents you remembered her by - her perfume, the smell of her body wash, her shampoo, the scent of cookies were the ones that meant the most to you.",
	"That day you'd left for school early, forgotten to say bye to her.",
	"Blahblah"]}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func show_line():
	$TextBox.text = STORY[self.get_meta("chapter")][self.get_meta("line")]
	
	
func _on_show_chapter_pressed() -> void:
	var line = self.get_meta("line")
	var chapter = self.get_meta("chapter")
	var max_lines = len(STORY[chapter])
	if %cookie.clicks > unlock_cookies and line==max_lines and (chapter + 1 < len(STORY)):
		$ClickToContinue.text = "Click to Continue"
		$ShowChapter.text = "Unlocked! Press 'click to continue' to read."
		%shop.love += 1
		%shop/Stats.text = ("1 click = " + str(%shop.cookie_increment) + 
		" cookies!\n(1 cookie = 1 coin)" +
		"\nLove: " + str(%shop.love)
		+ " (multiplier, get from reading story)")
		%shop.cookie_increment = %shop.cookie_increment * (%shop.love)
		self.set_meta("line", 0)
		self.set_meta("chapter", chapter + 1)
		show_line()
		unlock_cookies *= 2
		%shop.modify_stats()
	
	#$ClickToContinue.text = "max lines, current lines, chapter" + str(max_lines)+ " "+ str(line) + " "+str(chapter) + " " + str(len(STORY))
		


func _on_click_to_continue_pressed() -> void:
	var line = self.get_meta("line")
	var chapter = self.get_meta("chapter")
	var max_lines = len(STORY[chapter])
	if line < max_lines:
		$ShowChapter.text = ("Chapter ongoing.")
		self.set_meta("line", line + 1)
		$TextBox.text = STORY[chapter][line]
	if line == max_lines and chapter != len(STORY) - 1:
		$ClickToContinue.text = "Unlock next chapter to continue."
		if %cookie.clicks < unlock_cookies:
			$ShowChapter.text = ("You need " + str(unlock_cookies - %cookie.clicks) + " more cookies to unlock the next chapter.")
		elif %cookie.clicks > unlock_cookies:
			$ShowChapter.text = ("Unlock next chapter ($" + str(unlock_cookies) + ")")
	elif line == max_lines and chapter == len(STORY) - 1:
		$ClickToContinue.text = "You've finished."
		$ShowChapter.text = "You've finished the story."
	if starting:
		starting = not starting
		$ClickToContinue.text= "Click to continue"
	
	
			
		
