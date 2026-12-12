# scripts/rules — 규칙 엔진

- 규칙은 `docs/rules/rulebook.md`(해당 단계만 — `grep -n '^## \|^### '`)와 결정 기록 `docs/rules/changes/`가 정한다. 코드 주석의 "changes.md 날짜"는
  `grep -rn "<날짜>" docs/rules/changes/`로 찾는다.
- 화면 좌표·노드를 모른다. 화면에 알릴 것은 EventBus 시그널로.
- 클래스·종족 이름을 코드에 적지 않는다 — `has_cap("<태그>")`(data/rules/capabilities.json).
- 칸 데이터는 GridWorld set_*·place_object·remove_object로만 바꾼다(바뀐 칸 기록).
- 규칙 코드를 바꾸면 `tests/`에 테스트를 더한다.
- 갈래 문서: 자유 탐험·소지품·장비·주문 준비·반응 묻기·퀘스트 `docs/tech/systems.md`, 맵 굽기 `docs/tech/maps.md`, 큰 맵·길찾기 성능 `docs/tech/perf.md`.
- 큰 파일(actions.gd·combat.gd·resolver.gd 등 800줄↑)은 grep으로 함수를 찾아 읽고, 새 기능은 새 파일로.
  정적 함수 묶음(2026-12-12 — 공개 API는 원래 파일 그대로): resolver_hit.gd(명중 뒤 단계·피해 굴림)·resolver_feats.gd(판정에 끼어드는 클래스·재주 기능),
  actions_weapon.gd(무기 액션 실행), combat_monster.gd(몬스터 행동 효과)·combat_extra.gd(기회 공격 보조·공격 뒤 클래스 기능),
  spell_effects.gd(주문 효과 적용·인스턴스 끝내기 보조), builder_spells.gd(캐릭터 생성 주문 배정·검증).
- 생물·상태·표면의 `source`는 생물(Object)일 때도 문자열일 때도 있다 — `==` 대신 `is_same()`으로 비교한다(B22).
