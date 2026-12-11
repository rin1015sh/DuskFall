extends RefCounted
## 브라우저(웹 빌드 — GitHub Pages) 저장 도우미. 데스크톱에서는 같은 일을 파일로 한다.
##   - user://는 웹에서 IndexedDB다. 사파리는 사이트 저장소를 지울 수 있어(7일 동안 안 열면 — ITP) 영구 저장을 요청하고,
##     저장을 파일로 내보내기/가져오기 할 수 있게 한다(백업·기기 옮기기).
##   - 가져오기는 <input type=file>을 연다. 사파리·크롬 모두 '사용자가 누른 직후'에만 열리므로 단추를 누른 그 프레임에 부른다.

const MIME := "application/json"

static var _pick_cb: JavaScriptObject = null  # 콜백이 GC되지 않게 잡아 둔다
static var _on_pick: Callable


static func is_web() -> bool:
	return OS.has_feature("web")


## 영구 저장 요청(크롬은 대개 허락, 사파리는 홈 화면 앱이면 허락). 결과를 기다리지 않는다.
static func request_persist() -> void:
	if not is_web():
		return
	JavaScriptBridge.eval("try{if(navigator.storage&&navigator.storage.persist){navigator.storage.persist()}}catch(e){}", true)


## 저장 글을 파일로 내보낸다. 웹: 내려받기(아이패드는 '파일' 앱), 데스크톱: user://exports/ 에 써서 경로를 돌려준다.
static func export_text(file_name: String, text: String) -> String:
	if is_web():
		JavaScriptBridge.download_buffer(text.to_utf8_buffer(), file_name, MIME)
		return file_name
	DirAccess.make_dir_recursive_absolute("user://exports")
	var p := "user://exports/" + file_name
	var f := FileAccess.open(p, FileAccess.WRITE)
	if f == null:
		return ""
	f.store_string(text)
	f.close()
	return ProjectSettings.globalize_path(p)


## 파일 고르기 → on_text(글). 웹은 브라우저 파일 창, 데스크톱은 Godot 파일 창(parent 아래).
## 웹: 브라우저(크롬·사파리)는 '사용자 클릭 이벤트 안'에서만 파일 창을 연다. Godot는 입력을 다음 프레임에 처리하므로
##   단추를 '누를 때'(action_mode = 누름) 이 함수를 불러 준비만 해 두고, 손을 뗄 때 오는 DOM click/pointerup 안에서 연다.
static func import_text(parent: Node, on_text: Callable) -> void:
	_on_pick = on_text
	if is_web():
		_install()
		JavaScriptBridge.eval("window.duskfallArm&&window.duskfallArm()", true)
		return
	var fd := FileDialog.new()
	fd.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	fd.access = FileDialog.ACCESS_FILESYSTEM
	fd.filters = PackedStringArray(["*.json ; Save"])
	fd.use_native_dialog = true
	parent.add_child(fd)
	fd.file_selected.connect(func(path: String) -> void:
		on_text.call(FileAccess.get_file_as_string(path))
		fd.queue_free())
	fd.canceled.connect(fd.queue_free)
	fd.popup_centered(Vector2i(800, 500))


## 한 번만: 파일을 읽으면 Godot 콜백을 부르는 <input>과, 준비된 동안 다음 클릭에서 그것을 여는 문서 듣개.
static func _install() -> void:
	if _pick_cb != null:
		return
	_pick_cb = JavaScriptBridge.create_callback(_web_picked)
	var win: JavaScriptObject = JavaScriptBridge.get_interface("window")
	win.duskfallPicked = _pick_cb
	JavaScriptBridge.eval("""(function(){if(window.duskfallArm)return;var armed=0;
function open(){var i=document.createElement('input');i.type='file';i.accept='.json,application/json,text/plain';
i.style.position='fixed';i.style.left='-1000px';document.body.appendChild(i);i.addEventListener('change',function(){var f=i.files&&i.files[0];
if(!f){i.remove();return}var r=new FileReader();r.onload=function(){window.duskfallPicked(String(r.result));i.remove()};
r.onerror=function(){i.remove()};r.readAsText(f)});i.click()}
window.duskfallArm=function(){armed=Date.now()};
function fire(){if(armed&&Date.now()-armed<3000){armed=0;open()}}
document.addEventListener('pointerup',fire,true);document.addEventListener('touchend',fire,true);document.addEventListener('click',fire,true)})();""", true)


static func _web_picked(args: Array) -> void:
	if _on_pick.is_valid() and not args.is_empty():
		_on_pick.call(str(args[0]))
