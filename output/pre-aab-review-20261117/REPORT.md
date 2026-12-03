# Sobrita AAB 제작 전 점검 — 2026-11-17

판정: **출시 후보 확정 전 조치 필요.** 아홀로틀·구름 러그 기능 테스트는 통과했으나, 보상형 광고 로딩 제한과 이전 기기 검사에서 발생한 ANR을 먼저 처리해야 한다. 이번 작업은 점검이며 제품 소스·광고 콘솔 설정을 수정하거나 AAB를 제작·업로드하지 않았다.

## 발견 사항

### 1. 보상형 광고의 30초 로딩 제한이 느린 정상 응답을 버린다

- [AdMobRewardedAdPort](/Users/jaewook/dev_app/sobra_app/lib/services/admob_rewarded_ad_port.dart:49)는 기본 30초 후 로드를 종료한다. 이후 `onAdLoaded`가 도착하면 광고를 폐기한다(110행 전후).
- 같은 날 실제 Unity 단일 소스 검사에서는 토큰 생성 08:53:07.436 → 서버 매핑 08:53:37.715 → 로드 성공 08:53:38.436으로 약 31초가 걸렸다. [실제 검사 보고서](/Users/jaewook/dev_app/sobra_app/output/mediation-verification/2026-11-17/REPORT.md:43).
- 이런 응답 지연이 앱의 일반 획득 경로에서도 발생하면 광고를 보여주지 못하고 획득 진행이 막힌다. 이미 시청한 광고 보상 유실을 입증한 것은 아니며, 입찰 0건의 원인으로도 단정하지 않는다.
- 현재 전체 테스트에는 기본 30초 경과 후 늦게 도착한 광고를 폐기하는 동작을 검증한 테스트가 포함되어 통과했다. 테스트 통과와 운영상 적절한 제한 시간은 별개다.
- 조치: SDK 포트 제한을 예를 들어 60초로 조정할 때, [상위 서비스의 45초 제한](/Users/jaewook/dev_app/sobra_app/lib/services/rewarded_ad_service.dart:81)도 더 길게 맞춘다. 늦은 응답·재시도·동의 변경 보호를 유지하고 실제 앱에서 두 네트워크 각각 보상 획득을 검증한다.

### 2. 이전 재시작 검사에서 발생한 ANR의 원인이 미확정이다

- 구름 러그 기기 검사 중 Android가 `BOOT_COMPLETED`를 `SobraSeasonalReminderReceiver`에 전달하는 과정에서 ANR을 기록했다. [ActivityManager 원본](/Users/jaewook/dev_app/sobra_app/output/cloud-rug-integration-20261117/emulator-restart-anr.txt:4), [당시 화면](/Users/jaewook/dev_app/sobra_app/output/cloud-rug-integration-20261117/07-restart-anr.png).
- 사용자가 기다리기를 선택하는 경로로 회복됐고 러그 소유·배치 데이터는 유지됐다. 이번 점검에서 새로 재현한 ANR은 아니다.
- [현재 수신기](/Users/jaewook/dev_app/sobra_app/android/app/src/main/kotlin/com/sobra/app/sobra_app/SobraSeasonalReminder.kt:199)는 알림 복원을 동기 실행한다. 그러나 로그의 스택 수집이 시간 초과되어 이 코드가 정확한 병목이라고 확정할 수 없다. 당시 시스템 CPU·I/O 부하도 높았다.
- Android 공식 문서에 따르면 프로세스 시작 시간도 브로드캐스트 제한 시간에 포함되므로, 수신기와 앱 초기화를 함께 조사해야 한다. [Android ANR 진단 문서](https://developer.android.com/topic/performance/anrs/diagnose-and-fix-anrs).
- 조치: 시작·부팅·업데이트 수신 경로의 타이밍과 스택을 수집하고, 원인을 해결한 뒤 재시작/업데이트 검사를 반복한다. 캐릭터나 러그 이미지가 원인이라는 증거는 없다.

### 3. 종료 팝업 광고에는 Liftoff 매핑이 없다

- 현재 AdMob 네이티브 그룹 `3442136469`는 활성 상태이며 `native`, `native_exit` 두 광고 단위를 포함한다.
- Liftoff의 일반 `native`는 `NATIVE-1706917`로 매핑되어 있다.
- `native_exit`는 매핑 편집 창에서 **이 광고 단위에 대한 매핑이 생성되지 않았습니다**로 표시됐다. 그룹에도 Liftoff 매핑이 **미완료**로 나타난다.
- 영향: 종료 팝업에서 Liftoff 참여가 빠진다. AdMob 자체 광고까지 모두 중단되거나 앱이 종료되는 문제는 아니다. 이전 단일 소스 점검 범위도 `native_exit`를 제외했다.
- 조치: 종료 팝업에도 Liftoff를 참여시키려는 경우 해당 지면을 별도 매핑하고 표시를 검사한다. 의도적으로 제외한 것이라면 이 상태를 명시한다.

### 4. 화면 비교 테스트 두 건이 실패한다

| 테스트 | 확인된 차이 | 판단 |
|---|---|---|
| `ad_expansion_proposal_test.dart` · `2 · Colección` | 소품 보유 표시 `5 de 19` → `5 de 20`; 188픽셀, 0.04% | 구름 러그 추가에 따른 정상 개수 변화. 기준 이미지 갱신 필요 |
| `budget_native_ad_test.dart` · `the slot sits under the last category` | 상단 카드 오른쪽 미치 이미지 표시 유무; 6,522픽셀, 0.78% | 광고 위치·숫자·기타 화면은 동일. 이미지 로딩 완료 시점을 고정한 뒤 기준 이미지 확인 필요 |

실패 이미지를 직접 비교했다. 이 두 실패만으로 기능 회귀를 단정하지 않지만, 전체 테스트가 모두 통과했다고 볼 수는 없다. 이번 점검에서는 기준 이미지를 덮어쓰지 않았다.

## 현재 통과한 검사

| 검사 | 결과 |
|---|---|
| `flutter test --no-pub --concurrency=2` | **1,237 통과 / 3 건너뜀 / 2 실패**. 실패는 위 화면 비교 두 건 |
| Android `:app:testDebugUnitTest` | 개인정보 동의 파싱 8건 + Meta 동의 정책 6건 = **14건 통과** |
| `flutter analyze --no-pub` | 오류 0, 경고 7, 정보 36. 모두 `tool/`, `output/`의 검사·이미지 제작 스크립트. 제품 `lib/` 진단 없음. 명령 전체는 비정상 종료 코드 1 |
| Gradle 릴리스 의존성 해석·서명 보고 | 성공. release 변형에 release 서명 구성 적용, 키 파일 및 필수 설정 존재 확인 |
| 버전 | 로컬 `1.0.19+32`; Play Console 최신 App Bundle 및 프로덕션은 `31 (1.0.19)`. 게시 대기 변경 없음 |

로그: [Flutter 테스트](/Users/jaewook/dev_app/sobra_app/output/pre-aab-review-20261117/flutter-tests.log), [정적 분석](/Users/jaewook/dev_app/sobra_app/output/pre-aab-review-20261117/flutter-analyze.log), [Android 검사](/Users/jaewook/dev_app/sobra_app/output/pre-aab-review-20261117/android-verification.log).

## 캐릭터·소품 적용

- 아홀로틀은 컬렉션에 등록되어 있고 보상형 광고 목표가 2회다. 1회 진행 저장 → 재로드 → 2회째 영구 획득, 캐릭터 선택 → 저장 → 홈 복원 테스트가 통과했다.
- 아홀로틀 작화 버전 5와 애니메이션 6종(idle/activity/processing/positive/success/warning), Android 위젯 이미지 4장이 현재 소스에 있다. Flutter 에셋 경로가 등록되어 있다.
- 구름 러그도 광고 2회 후 영구 획득이다. 1회 진행 저장·재로드, 소유권 유지, 벽과 바닥 메뉴 선택, 러그 위치 배치, 저장 후 홈 복원, 모든 방의 러그 위치 호환 테스트가 통과했다.
- 획득만으로 기존 캐릭터나 러그를 자동 교체하지 않는다. 기존과 같이 꾸미기에서 선택하고 완료하면 적용된다.
- 이번 전체 테스트의 광고 보상은 가짜 광고 포트로 제어한 기능 검사다. 실제 Unity/Liftoff 광고를 통한 새 앱 버전의 2회 획득을 이번에 새로 수행한 것은 아니다.

## 광고 설정·의존성

현재 콘솔을 읽기 전용으로 확인했다.

| 항목 | 확인 결과 |
|---|---|
| AdMob 보상형 그룹 | 활성, 모든 국가/지역, Unity·Liftoff 준비됨/파트너 활성/매핑 완료 |
| Unity | Game ID `800436544`, `BP_Rewarded_Android` 활성; AdMob 매핑과 일치 |
| Liftoff | App ID `6af7a7f19c293d5e925b1a6c`, `REWARD-7498859`와 `NATIVE-1706917` 활성, In-App Bidding 사용; 대응 매핑과 일치 |
| 기본 광고 ID | 소스와 콘솔 일치. release는 실광고 활성, debug/profile은 샘플 광고 사용 |
| 실제 앱 진입점 | `lib/main.dart`에서 실제 동의 컨트롤러·AdMob 보상 포트 사용. 미리보기 가짜 광고 진입점 사용 안 함 |

실제 해석된 버전:

- Google Mobile Ads Flutter `9.1.0`, Android SDK `25.5.0`.
- Unity Flutter `1.12.0`, Android 어댑터 `4.21.0.0`, Unity SDK `4.20.1`. Unity Flutter 패키지 자체가 SDK `4.20.1`을 선언하므로 어댑터와 숫자가 다르다는 이유만으로 오류로 보지 않았다. [공식 Unity 연동 문서](https://developers.google.com/admob/flutter/mediation/unity).
- Liftoff Flutter `1.5.7`, Android 어댑터 `7.7.9.0`, SDK `7.7.9`. 공식 변경 이력의 검증 기준은 Google Mobile Ads Flutter `9.2.0`이나 설치된 패키지는 `^9.1.0`을 허용한다. 현재 해석·컴파일 오류는 없었으며, 공식 검증 조합과 완전히 같다고 표현하지 않는다. [공식 Liftoff 연동 문서](https://developers.google.com/admob/flutter/mediation/liftoff-monetize).

이전 같은 날의 [실제 네트워크 검사](/Users/jaewook/dev_app/sobra_app/output/mediation-verification/2026-11-17/REPORT.md)에서 Unity 보상형 표시·SDK 보상 콜백, Liftoff 보상형/네이티브 fill·표시가 기록되어 있다. 이는 이번 새 실기기 검사 또는 모든 국가에서의 광고 송출 보장을 뜻하지 않는다. Liftoff 앱 설정 화면이 내용을 표시하지 않아 앱 전체 테스트 모드 상태는 이번 콘솔 검사로 재확인하지 못했다.

## 출시 전 남은 검증

1. 보상형 로딩 제한을 정합성 있게 조정하고, 실제 앱에서 네트워크별 보상 획득·취소·재시도를 확인한다.
2. 이전 ANR의 원인을 조사하고 재시작/업데이트 안정성을 재검증한다.
3. `native_exit`의 Liftoff 참여 범위를 정리하고, 두 화면 비교 테스트를 안정화한다.
4. 수정 후 릴리스 AAB를 빌드하여 최종 서명·버전·에셋 포함·설치/업그레이드를 검증한다.

현재 작업 트리에는 광고·캐릭터·러그 외에도 저축 목표 상품 기능과 개인정보 관련 수정이 함께 있다. 그대로 빌드하면 이 변경들도 포함된다. 이번 전체 테스트에는 해당 기능 테스트도 포함되어 있지만 새 릴리스 AAB를 만든 뒤 수행하는 설치·업그레이드 검증은 남아 있다.
