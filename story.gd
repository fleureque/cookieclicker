extends Control
var unlock_cookies = 20
const STORY = {1:
	["The room smells of brown sugar and warm batter. As you breathe it in, your spine tingles pleasantly.",
	"Your body's instantly calmed by the familiar scent, but your mind is anything but.",
	"You're no longer baking. Instead, as you close your eyes to stop the tears before they fall, you're transported back to that time.",
	"...Everything smells of Grandma. Lovely Grandma.",
	"It's the same kitchen physically. But is it really the same? The kitchen you remember never made you feel this empty, this hollow. It was the warmest place on earth back then.",
	"You open your eyes again, slowly but surely. The golden-brown crust baked into the rims of the cookies, flakes up. Tantalising, delectable. They look amazing. But...",
	"But baking the cookies feels like grasping for something that's never quite in your reach. Missing half the time, yet hitting the mark the other half.",
	"Maybe baking more cookies will help you remember."],
	2: []}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func show_line():
	$TextBox.text = STORY[self.get_meta("chapter")][self.get_meta("line")]
	
	
func _on_show_chapter_pressed() -> void:
	var line = self.get_meta("line")
	var chapter = self.get_meta("chapter")
	var max_lines = len(STORY[chapter])
	if %cookie.clicks > unlock_cookies and line==max_lines:
		self.set_meta("line", 0)
		show_line()
		unlock_cookies *= 2
		$ShowChapter.text = ("Next chapter needs " + str(unlock_cookies)
		+ " cookies to unlock. (Finish current chapter first)")

		


func _on_click_to_continue_pressed() -> void:
	var line = self.get_meta("line")
	var chapter = self.get_meta("chapter")
	var max_lines = len(STORY[chapter])
	if line < max_lines:
		self.set_meta("line", line + 1)
		$TextBox.text = STORY[chapter][line]
	elif line==max_lines:
		$ShowChapter.text = ("Show next chapter (" + str(unlock_cookies)
		+ " cookies needed)")
