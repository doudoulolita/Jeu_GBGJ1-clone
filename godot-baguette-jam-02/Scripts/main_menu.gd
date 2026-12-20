extends Control

@onready var MainPart = $CenterContainer/StartPart
@onready var BeforeQuitPart = $CenterContainer/BeforeQuitPart
@onready var Loading = $CenterContainer/Loading
@onready var LoadingBar = $CenterContainer/Loading/ProgressBar
@onready var CurrentPart

var _progress := []
var _loaded_scene: PackedScene = null
var _elapsed := 0.0
var _loading := false
var _load_done := false
const MIN_SHOW_TIME := 1.0
const SCENE_PATH := "res://Scenes/Levels/level_01.tscn"

func _ready() -> void:
	Loading.visible = false
	BeforeQuitPart.hide()
	MainPart.show()
	CurrentPart = MainPart

func _show_part(new_part) -> void:
	CurrentPart.hide()
	new_part.show()
	CurrentPart = new_part

func _on_play_button_pressed():
	CurrentPart.hide()
	Loading.visible = true
	_loading = true
	_load_done = false
	_elapsed = 0.0
	_progress = []
	_loaded_scene = null
	ResourceLoader.load_threaded_request(SCENE_PATH)

func _process(delta: float) -> void:
	if not _loading:
		return
	_elapsed += delta
	if not _load_done:
		var status := ResourceLoader.load_threaded_get_status(SCENE_PATH, _progress)
		if not _progress.is_empty():
			LoadingBar.value = _progress[0] * 100.0
		match status:
			ResourceLoader.THREAD_LOAD_LOADED:
				_load_done = true
				LoadingBar.value = 100.0
				_loaded_scene = ResourceLoader.load_threaded_get(SCENE_PATH)
			ResourceLoader.THREAD_LOAD_FAILED:
				push_error("Échec : " + SCENE_PATH)
				_loading = false
				Loading.visible = false
				CurrentPart.show()
				return
	if _load_done and _elapsed >= MIN_SHOW_TIME:
		_loading = false
		get_tree().change_scene_to_packed(_loaded_scene)

func _on_return_button_pressed() -> void:
	_show_part(MainPart)

func _on_quit_button_pressed() -> void:
	_show_part(BeforeQuitPart)

func _on_final_quit_button_pressed() -> void:
	if OS.has_feature("web"):
		get_tree().paused = true
		$EndScreen.show()
		await get_tree().create_timer(5).timeout
		get_tree().quit()
		return
	get_tree().quit()
