# 구름 러그 적용 · 2026-11-17

구름 러그 v1을 앱 컬렉션과 방 꾸미기에 등록했습니다. 기존 큰 소품과 같이 보상형 광고 2회로 영구 획득합니다.

1. **내 정보 → 컬렉션 → 아이템 → 구름 러그**에서 획득합니다.
2. **홈 → 내 방 → 꾸미기 → 벽·바닥 → 구름 러그**를 선택합니다.
3. 방의 러그 자리를 눌러 배치하고 **완료**로 저장합니다.

원화는 변경하지 않았습니다. 앱용 q90 WebP는 95,558바이트이며 투명도가 PNG와 정확히 같습니다. 원본은 `design/rooms/rainy_window/items/cloud_rug-v1.png`, 패키징 소스는 `design/png-sources/rooms/shared_items/cloud_rug.png`, 앱 파일은 `assets/rooms/shared_items/cloud_rug.webp`입니다.

## 자동 검증

- [관련 테스트](flutter-tests.log) **140개 통과**: 광고 1회 진행률 복원, 2회 영구 획득, 기본 러그 유지, 꾸미기 화면에서 배치·교체, 저장 후 홈 렌더링, 모든 방의 배치 복원을 확인했습니다.
- [글꼴 검사](font-tests.log) **6개 통과**: 7개 지원 언어에 이름을 추가하고 내장 글꼴 지원을 확인했습니다.

## Android 화면 검증

`emulator-5554`, 1080×2400, 한국어 UI에서 네이티브 터치로 확인했습니다. QA 프로필은 별도 저장 키로 격리했으며 보상은 검증용 제공자로 재현했습니다. 실제 광고 송출을 검증한 것은 아닙니다.

| 단계 | 결과 | 화면 |
| --- | --- | --- |
| 컬렉션 | 구름 러그 원화·이름·광고 0/2 표시 | [획득 전](02-collection-locked.png) |
| 첫 보상 | 미보유, 진행률 1/2 | [진행률](03-first-reward.png) |
| 두 번째 보상 | 영구 보유, 기존 러그는 그대로 | [획득](04-owned.png) |
| 꾸미기 | 벽·바닥 탭에서 라벤더 러그와 함께 선택 가능 | [선택 목록](05-rug-picker.png) |
| 배치 완료 | 아홀로틀 아래 구름 러그 배치·저장 | [내 방](06-room-placed.png) |
| 프로세스 재시작 | 아래 응답 지연에서 회복한 뒤 소유·배치 유지, 홈 표시 확인 | [복구된 홈](08-home-recovered.png) |

각 화면의 JSON 상태와 [검증 요약](device-validation.json)을 함께 보관했습니다. Flutter 오류 수는 0이며, 원래 Flutter 저장 키의 [검증 전](preferences-before.json)·[검증 후](preferences-after.json) 해시가 같습니다.

재시작 중 Android 응답 없음(ANR)이 한 번 발생했습니다. [당시 화면](07-restart-anr.png)과 [로그](emulator-restart-anr.txt)에 `BOOT_COMPLETED` → 기존 `SobraSeasonalReminderReceiver` 브로드캐스트 처리가 기록돼 있습니다. ‘Wait’를 누른 뒤 홈·아홀로틀·구름 러그가 정상적으로 표시되고 VM 읽기 요청에도 응답했습니다. 해당 수신기 코드는 이번 작업에서 변경하지 않았으며, 구체적인 지연 원인까지 확정하거나 수정한 것은 아닙니다. 재시작 검증을 무오류 통과로 분류하지 않습니다.

재현 도구: `tool/preview_cloud_rug.dart` 및 `python3 tool/axolotl_android_probe.py ... --serial emulator-5554 --extension ext.sobra.cloudRugQaSnapshot --output output/cloud-rug-integration-20261117`.

## 설치 APK

[sobrita-cloud-rug-debug.apk](sobrita-cloud-rug-debug.apk)는 일반 `lib/main.dart` 진입점으로 빌드한 Android arm64 debug APK입니다. 아홀로틀과 구름 러그가 모두 포함돼 있고, 실제 광고 제공자를 사용하며 QA 보상 제공자는 포함하지 않습니다. 패키지 안의 구름 러그가 소스 WebP와 동일한지 확인했습니다. [빌드 로그](normal-apk-build.log) · [해시 및 검사 결과](sobrita-cloud-rug-debug.json).

검증을 마친 뒤 에뮬레이터에 이 일반 APK를 다시 설치했습니다. [설치 성공 로그](normal-apk-restored.log).

Play 스토어 배포 및 실제 휴대폰 설치는 이 작업에 포함하지 않습니다.
