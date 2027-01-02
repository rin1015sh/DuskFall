extends RefCounted
## 줄바꿈을 낱말 사이에서만(2027-01-02): 엔진은 한글을 음절마다 끊어도 된다고 보아 "있 / 는"처럼 낱말 가운데에서 줄이 바뀌었다.
## 글 노드의 language를 아래 값으로 두면 띄어쓴 곳에서만 끊는다. 한 낱말이 줄보다 길 때만 낱말 안에서 끊는다(AUTOWRAP_WORD_SMART).
## TermInspect가 켜질 때 hook을 부르고, 그 뒤 화면에 붙는 글마다 저절로 걸린다.

const LANG := "ko@lw=phrase"


static func hook(tree: SceneTree) -> void:
	if not tree.node_added.is_connected(keep_words):
		tree.node_added.connect(keep_words)


static func keep_words(n: Node) -> void:
	if (n is Label or n is RichTextLabel or n is Button) and n.language == "":
		n.language = LANG
