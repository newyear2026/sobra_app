# 아홀로틀 앱 적용 검증 · 2026-11-17

승인된 v5 아홀로틀을 컬렉션, 광고 2회 영구 획득, 방 캐릭터 선택과 저장, 공통 애니메이션, Android 홈 위젯에 연결했습니다.

사용 경로: **내 정보 → 컬렉션 → Axolotl → 보상형 광고 2회**로 획득한 뒤 **홈 → 내 방 → 꾸미기 → 캐릭터 → Axolotl → 완료**에서 적용합니다. 획득만으로 기존 선택 캐릭터가 바뀌지는 않습니다.

## 자동 검증

[Flutter 테스트 로그](flutter-tests.log): 관련 6개 파일 **148개 통과**. 광고 1회 진행률 복원, 2회 영구 획득, 미획득 선택 거부, 방 선택 저장, 앱 다시 로드 후 홈 표시, 스프라이트 및 애니메이션을 포함합니다.

## Pixel 3 기기 화면 검증

Android 에뮬레이터 `Pixel_3` / `emulator-5556`, 1080×2160, 한국어 UI에서 네이티브 터치로 조작했습니다. 읽기 전용 VM 스냅샷을 화면과 함께 보관했습니다.

| 단계 | 확인 결과 | 증거 |
| --- | --- | --- |
| 컬렉션 | Axolotl 표시, 미보유 0/2 | [화면](02-collection-locked.png) · [상태](02-collection-locked.json) |
| 첫 보상 | 미보유, 진행률 1 | [화면](03-after-first-reward.png) · [상태](03-after-first-reward.json) |
| 두 번째 보상 | 영구 보유, 획득 안내 | [화면](04-unlocked.png) · [상태](04-unlocked.json) |
| 캐릭터 선택 | Michi 옆에 보유 중인 Axolotl 표시 | [화면](05-character-picker.png) · [상태](05-character-picker.json) |
| 선택 완료 | 저장된 캐릭터 ID가 axolotl | [화면](06-room-selected.png) · [상태](06-room-selected.json) |
| 프로세스 재시작 | 소유·선택 유지, 홈에서 아홀로틀 대기 애니메이션 렌더러 활성 | [화면](07-home-restarted.png) · [상태](07-home-restarted.json) |

모든 체크포인트의 Flutter 오류 수는 0입니다. 재시작 후 이번 실행의 보상 수는 0이며 소유와 선택이 복원됐습니다.

보상은 `tool/preview_axolotl.dart`의 **검증용 보상 제공자**로 재현했습니다. 실제 광고 송출·광고 수익이나 물리 휴대폰 검증을 의미하지 않습니다. Android 위젯은 리소스 연결과 APK 빌드를 확인했으며 런처 배치 조작은 검증하지 않았습니다.

QA는 별도 SharedPreferences 접두사를 사용했습니다. 기존 14개 설정 값의 해시는 [검증 전](pixel3-preferences-before.json)과 [검증 후](pixel3-preferences-after.json)가 동일합니다. 재현 도구는 `tool/axolotl_android_probe.py`입니다.

## 설치 APK

[sobrita-axolotl-debug.apk](sobrita-axolotl-debug.apk) — 일반 `lib/main.dart` 진입점, Android arm64, debug 빌드. 실제 광고 제공자를 사용하며 QA 보상 제공자는 포함하지 않습니다. 6종 동작 WebP가 소스와 일치하는지 확인했습니다. [파일 해시와 검사 결과](sobrita-axolotl-debug.json) · [빌드 로그](normal-apk-build.log).

검증 후 Pixel 3에 이 일반 APK를 재설치하고 실행했습니다. VM 진입점이 `package:sobra_app/main.dart`이며 QA 확장이 등록되지 않았음을 확인했습니다. [재설치 로그](normal-apk-restored.log).

Play 스토어 배포나 연결된 실제 휴대폰 설치는 수행하지 않았습니다.
