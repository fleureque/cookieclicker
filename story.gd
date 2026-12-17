extends Control
var unlock_cookies = 20
var starting = true
const STORY = {
	0: ["Story will unlock as you continue."], 
	1: ["You woke up 3 hours ago in a trance, staring down at a bowl of cookie batter.",
	"For some reason, you haven't questioned how you got here or why.",
	"Actually, you can't remember anything apart from the faint outline of a woman.",
	"Your grandma, right?",
	"And this is her house, right?",
	"You don't know why she isn't here either.",
	"To avoid confronting the truth, you baked 20 cookies.",
	"But your head is spinning. The cookies seem to be running around and swimming in circles.",
	"It's hard to grab them...",
	"You've finished this chapter."],
	2: ["The room smells of brown sugar and warm batter. As you breathe it in, your spine tingles pleasantly.",
	"The room smells of brown sugar and warm batter. As you breathe it in, your spine tingles pleasantly.",
	"Your body's instantly calmed by the familiar scent, but your mind is anything but.",
	"You're no longer baking. Instead, as you close your eyes to stop the tears before they fall, you're transported back to that time.",
	"...Everything smells of Grandma. Lovely Grandma.",
	"It's the same kitchen physically. But is it really the same? The kitchen you remember never made you feel this empty, this hollow. It was the warmest place on earth back then.",
	"You open your eyes again, slowly but surely. The golden-brown crust baked into the rims of the cookies, flakes up. Tantalising, delectable. They look amazing. But...",
	"But baking the cookies feels like grasping for something that's never quite in your reach. Missing half the time, yet hitting the mark the other half.",
	"Maybe baking more cookies will help you remember.",
	"You've finished this chapter."],
	3: ["As you lift the next batch of cookies from the baking paper, you lean against the kitchen counter.",
	"You're washed back in a pleasant stream of memory.",
	"Sitting on the counter, swinging your legs and eagerly peering up at Grandma as she stirred the batter.",
	"She stood, facing you. She'd always pretend that she wouldn't give the batter to you to lick.",
	"You both knew the truth. She'd end up caving in the end with a frown on her face, secretly glowing in joy.",
	"Out of all the scents you remembered her by - her perfume, the smell of her body wash, her shampoo, the scent of cookies were the ones that meant the most to you.",
	"That day you'd left for school early, forgotten to say bye to her.",
	"You've finished this chapter."],
	4: ["That day, you felt bad the whole day.",
	"You rushed home to see her again.",
	"And when you got home, you came home to an empty kitchen.",
	"... was that right?",
	"No. She was there. She waved to you and invited you in for cookies.",
	"No! Was she or was she not?",
	"Your mind blurs. You reach for the batter and force yourself to think.",
	"No use.",
	"You've finished this chapter."],
	5: ["There's a knocking at the door, jolting you almost awake in a trance.",
	"That's right. You haven't seen anyone for a while.",
	"In fact, how long has it been?",
	"You open the door hesitantly, only to see a black void outside.",
	"Your heartrate quickens and you slam the door shut, breathng heavily.",
	"Everything blurs again, and a sharp ringing resounds in your mind.",
	"You race back to the cookies, leaning over the counter to calm yourself down.",
	"As soon as you take in their scent, the pain suddenly subsides.",
	"Yes, that's right - you need to make more...",
	"You've finished this chapter."],
	6: ["Your arms hurt. Everything is tired, so tired.",
	"But you can't stop. Your body's operating on its own, and you march to the tank, peering inside.",
	"Dough and cookie batter swirls around inside.",
	"Come to think of it, since when was the tank here?",
	"You're sure this wasn't in grandma's house back then.",
	"You spin around and see cookies, cookies and more cookies, piled on top of each other.",
	"Maybe it's time to get rid of some...",
	"Your eyes drift towards the door, and you flinch away.",
	"You're scared to see that mass of solid black again.",
	"Just seeing the door makes your body tremble.",
	"But there really is hardly any room left in the house...",
	"You shake your head. Just make more cookies. Bake more.",
	"After all, isn't it the only way you can remember her?",
	"You've finished this chapter."],
	7: ["Her house has since turned into a whole industrial factory.",
	"When you try to remember how all the industrial-grade mixers and batter tanks came here, your mind swims again.",
	"The cookies have piled up so much that now you're running out of space to store them.",
	"You walk over to a pile and slowly try to stack your newest cookie on.",
	"...And you scream as it tumbles down.",
	"Great, cookies all over you now.",
	"You lean down to pick them up, but your legs give way.",
	"The stench of the cookies is overpowering now.",
	"You wait a while before picking yourself back up. More cookies. You need more.",
	"You've finished this chapter."],
	8: ["As you lift the whisk, you see a slip of paper sticking out from underneath.",
	"Strange. Was this here before?",
	"There's a phone number scrawled on it in hasty handwriting.",
	"Underneath, a note. You squint as you try to read it.",
	"Hm. The note doesn't seem to be legible.",
	"No, that's not right. It's written properly. Why can't you read it?",
	"You squint at it even more closely. No matter what, nothing works.",
	"You commit yourself to reading it.",
	"You've finished this chapter."],
	9: ["You start to recognise the writing on the note.",
	"It's from Grandma.",
	"'Make some cookies when you feel alone, sweet. - xx, Granny!'",
	"Your heart lurches.",
	"You stumble over to the cookies again.",
	"Oh no. Oh no. You wanted to forget.",
	"You... you wanted to forget!",
	"The sweetness floats up your nose and almost suffocates you.",
	"Your hand flies to your head as a pang of pain rocks you from your spot on the floor.",
	"A sob slips from your lips.",
	"You miss her. You miss her, so, so much.",
	"Cookies. Cookies. Stories always describe a loved object as bringing a ghost back to life.",
	"You know it somewhere deep within you.",
	"No matter how much you bake, she'll never come back.",
	"You've finished this chapter."],
	10: ["You don't even know what you're baking for anymore.",
	"She's gone. It hurts. Everything hurts.",
	"Your mind's been reeling on and on, the stench of cookies is disorienting, and you're tired.",
	"Tired...",
	"What does anything mean? Why are you still baking?",
	"The void's still spiralling outside. You bring your hands up to your eyes.",
	"Instead of hands, you see static. Everything's fuzzy again.",
	"You stumble around, disoriented, before clanging into an industrial mixer.",
	"A sharp jolt of pain wakes you up again.",
	"Huh. Since when was the house drowning in cookies?",
	"There's no space to walk around anymore.",
	"You've finished this chapter."],
	11: ["For the last few days, you've been baking less frequently.",
	"How else are you meant to remember her, though?",
	"You feel guilt. Crushing, inundating guilt.",
	"Every time a wave of it rushes over you, you bite into a cookie.",
	"But it's almost sickening now.",
	"Scrap 'almost'. It IS sickening. You want to puke.",
	"But it'll be worse to stand up. You're scared to open that door.",
	"You still remember that spiralling mass outside.",
	"Moreover, you don't even remember what your life before this resembled.",
	"You've forgotten everything.",
	"You've finished this chapter."],
	12: ["No. You can't take it anymore. You stand up, force yourself to your feet.",
	"The door's close. You can feel it. You grab a cookie.",
	"It crumbles and flakes in your fingers. You grimace.",
	"Steadying yourself, you slam it away.",
	"You dig, dig and dig your way through the cookies, tears streaming down.",
	"Tears? You're crying? Why? Why can't you control yourself at all?",
	"Such a slave to your emotions.",
	"With an anguished scream, you take a fistful of cookies and throw them at the wall.",
	"Hah... every inch of you is covered in greasy crumbs.",
	"You continue, slowly making your way to the door.",
	"You've finished this chapter."],
	13: ["You're at the door now.",
	"Your breathing picks up. You're scared.",
	"But forget that. There's nothing left for you here.",
	"Grandma wanted you to be free. She wanted you to feel less alone.",
	"But it's gotten to a point. You've baked to the point where even YOU don't remember yourself.",
	"A bitter smile forms on your face.",
	"You slam open the door, body shaking at the prospect of seeing that swirling sludge again.",
	"But instead, you see a bright blue sky against a normal-looking alleyway.",
	"A pile of cookies tumbles through the doorframe and lands on the asphalt outside.",
	"Your chest tightens.",
	"You've finished this chapter."],
	14: ["You lie there staring at the outside world for a while.",
	"Was normalcy always this beautiful?",
	"The gentle flush of the sun pressing through clouds, almost bleeding into them.",
	"A soft humming of the earth, the soft ridges of grey on grey under your feet...",
	"You're overwhelmed for a second. More tears spring to your eyes.",
	"A shiver runs up your spine. But for the first time, it's not in fear.",
	"You stare back into the house.",
	"Whatever trapped you there?",
	"They're happy tears now. Your shoulders quake as you break down sobbing.",
	"Even your tears feel beautiful. The thin, fragile rim of light tracing itself down the outside.",
	"You take another step out."],
	15: ["The feeling of wind against your face is foreign, but it sends pleasant tingles jolting through you.",
	"Your chest feels eerily light.",
	"A woman passes by. She sees you and stops, eyes wide.",
	"'It's you...' she says.",
	"You nod up at her shyly.",
	"'I never thought you'd come out again, dear.'",
	"You laugh, a laugh that soars and jumps, flowing right out of you.",
	"'I managed. I managed, somehow.' You wipe the tears from your eyes.",
	"'Oh, darling...!' Her face crumples with yours. 'Come here...'",
	"She wraps you in a soft embrace.",
	"The two of you stay like this for a long time, before you part your lips.",
	"...Care for a cookie?"]
	}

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
	change_ctc_display()
	var line = self.get_meta("line")
	var chapter = self.get_meta("chapter")
	var max_lines = len(STORY[chapter])
	if starting:
		starting = not starting
		$ClickToContinue.text= "Click to continue"
	if line < max_lines:
		self.set_meta("line", line + 1)
		$TextBox.text = STORY[chapter][line]
		
func change_ctc_display():
	var line = self.get_meta("line")
	var chapter = self.get_meta("chapter")
	var max_lines = len(STORY[chapter])
	if line < max_lines:
		$ShowChapter.text = "Chapter " + str(chapter) + " ongoing."
	if line == max_lines and chapter != len(STORY) - 1:
		$ClickToContinue.text = "Unlock next chapter to continue."
		if %cookie.clicks < unlock_cookies:
			$ShowChapter.text = ("You need " + str(unlock_cookies - %cookie.clicks) + " more coins to unlock the next chapter.")
		elif %cookie.clicks > unlock_cookies:
			$ShowChapter.text = ("Unlock next chapter ($" + str(unlock_cookies) + ")")
	elif line == max_lines and chapter == len(STORY) - 1:
		$ClickToContinue.text = "You've finished."
		$ShowChapter.text = "You've finished the story."
