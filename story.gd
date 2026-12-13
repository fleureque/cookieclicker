extends Control
var unlock_cookies = 20
const STORY = {1:
	["The faint scent of ginger drifts through the air.",
	"For the first time in a long time, you feel tears springing to your eyes.",
	"It smells like Grandma's cookies.",
	"After inheriting Grandma's estate, everything's felt like a dream.",
	"Your mind hasn't been clear, either.",
	"Who knows how you managed to scrape all these ingredients together?",
	"Heck, you've made 20 cookies already."
	],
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
	if %cookie.clicks > unlock_cookies:
		self.set_meta("line", 0)
		show_line()


func _on_click_to_continue_pressed() -> void:
	var line = self.get_meta("line")
	var chapter = self.get_meta("chapter")
	var max_lines = len(STORY[chapter])
	if line < max_lines:
		self.set_meta("line", line + 1)
		$TextBox.text = STORY[chapter][line]
