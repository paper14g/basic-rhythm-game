extends Node2D

var notes = [
	[3.25, 4, 5.5, 12.25, 15.3, 15.5, 19.5, 23.3, 24, 24.5,28.5, 32.3, 33.5,36.25,39.3,40.375,40.5,44.25,49.5,54.5,56,60.5,64.5,65.5],
	[4.25, 6.5, 8, 8.375, 11.5, 12.5, 16.375, 19.25, 22.9, 23.75, 25.5, 30,32.5,35.5,38.5,39.75,43.25,46.9,48,51.25,55.3,57.5,61.5,63],
	[6.9, 7.75, 9.5, 11.25, 14.5, 15.75, 16.5, 20.25, 23.5, 29.5, 31,36.5,38.9,40,41.5,44.5,47.3,47.75,48.375,48.5,52.25,52.5,55.5,55.75,59.5,62.5],
	[3.5, 7.3, 7.5, 8.5, 14.9, 16, 17.5, 20.5, 22.5, 24.375, 27.5, 30.5, 35.25,39.5,43.5,46.5,47.5,51.5,54.9,56.375,56.5,62,64.3]
]

var score := 0

var combo := 0

var timing := ""



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for lane in notes:
		for i in lane.size():
			lane[i] -= 0.25
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	queue_redraw()
	for i in 4:
		var lane = notes[i]
		while not lane.is_empty():
			var note = lane[0]
			if note < $Conductor.beat - 0.5:
				lane.pop_front()
				combo = 0
				timing = "Miss..."
			else:
				break
	SignalBus.final_score = score
	
	if score == 97000:
		SignalBus.rank = "S+"
	if score >= 97000 * 0.95 and score <= 97000:
		SignalBus.rank = "S"
	if score >= 97000 * 0.9 and score <= 97000 * 0.95:
		SignalBus.rank = "A+"
	if score >= 97000 * 0.85 and score <= 97000 * 0.9:
		SignalBus.rank = "A"
	if score >= 97000 * 0.8 and score <= 97000 * 0.85:
		SignalBus.rank = "B"
	if score >= 97000 * 0.75 and score <= 97000 * 0.8:
		SignalBus.rank = "C"
	if score >= 97000 * 0.65 and score <= 97000 * 0.75:
		SignalBus.rank = "D"
	

func _draw() -> void:
	for i in 5:
		var start = Vector2(100 * i + 200, 0)
		var end = Vector2(100 * i + 200, 720)
		draw_line(start, end, Color.WHITE)
		if i < 4:
			var center = 100 * (i + 0.5) + 200
			var label_pos = Vector2(center - 47, 600 + 47)
			draw_string(ThemeDB.fallback_font, label_pos, str(i+1), HORIZONTAL_ALIGNMENT_CENTER, 100, 40)
	var judge_start = Vector2(200, 600)
	var judge_end = Vector2(100 * 4 + 200, 600)
	draw_line(judge_start, judge_end, Color.WHITE)
	for i in 4:
		for note in notes[i]:
			var y = 600 + 100 * ($Conductor.beat - note)
			var start = Vector2(100 * i + 200, y)
			var end = Vector2(100 * (i+1) + 200, y)
			draw_line(start, end, Color.LIGHT_BLUE, 5)
	draw_string(ThemeDB.fallback_font, Vector2(720, 60), "Score: " + str(score), HORIZONTAL_ALIGNMENT_LEFT, -1, 32)
	draw_string(ThemeDB.fallback_font, Vector2(720, 400), "Timing: " + str(timing), HORIZONTAL_ALIGNMENT_LEFT, -1, 32)
	draw_string(ThemeDB.fallback_font, Vector2(720, 600), "Combo: " + str(combo), HORIZONTAL_ALIGNMENT_LEFT, -1, 32)
	draw_string(ThemeDB.fallback_font, Vector2(720, 500), "Max Combo: " + str(SignalBus.max_combo), HORIZONTAL_ALIGNMENT_LEFT, -1, 32)
	draw_string(ThemeDB.fallback_font, Vector2(720, 200), "Beats Elapsed: " +str(snapped($Conductor.beat, 0.1)), HORIZONTAL_ALIGNMENT_LEFT, -1, 32)
	
	
	
func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("1"):
		_handle_lane_press(0)
	elif event.is_action_pressed("2"):
		_handle_lane_press(1)
	elif event.is_action_pressed("3"):
		_handle_lane_press(2)
	elif event.is_action_pressed("4"):
		_handle_lane_press(3)

func _handle_lane_press(lane: int) -> void:
	var lane_notes = notes[lane]
	if lane_notes.is_empty():
		return
	var note = lane_notes[0]
	var off = abs($Conductor.beat - note)
	
	if off < 0.1:
		lane_notes.pop_front()
		timing = "Perfect!"
		score += 1000
		if combo >= SignalBus.max_combo:
			SignalBus.max_combo += 1
		combo += 1
	elif off < 0.3:
		lane_notes.pop_front()
		timing = "Great!"
		score += 750
		if combo >= SignalBus.max_combo:
			SignalBus.max_combo += 1
		combo += 1
	elif off < 0.5:
		lane_notes.pop_front()
		score += 500
		if combo >= SignalBus.max_combo:
			SignalBus.max_combo += 1
		combo += 1
		timing = "Okay!"

	
