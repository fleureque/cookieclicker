extends Control
var unlock_cookies = 20
const STORY_CHAPTERS = {0:
	["How long was it since you saw your grandma?"],
	1: []}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_show_chapter_pressed() -> void:
	if %cookie.clicks > unlock_cookies:
		$TextBox.text = STORY_CHAPTERS[self.get_meta("chapter")][0]


func _on_click_to_continue_pressed() -> void:
	pass # Replace with function body.
