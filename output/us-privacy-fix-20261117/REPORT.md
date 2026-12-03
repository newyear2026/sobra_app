# Sobrita 미국 광고 개인정보 선택 전달 검증

날짜: 2026-11-17 · 대상: Android `com.sobra.app.sobra_app`

## 변경 내용

- UMP가 저장한 `IABGPP_HDR_GppString`과 `IABGPP_GppSID`를 공식 IAB Java codec 4.0.0으로 해석한다. 적용 대상 US National 및 주별 섹션 7–27, 기존 US Privacy 섹션 6을 처리한다.
- 판매·공유·맞춤 광고 중 하나라도 거부하거나 GPC가 켜져 있으면 Unity `userOptOut = true`, Liftoff `setCCPAStatus(false)`를 적용한다. 두 API의 Boolean 의미가 반대임에 주의한다.
- SDK 초기화 전과 후, 개인정보 선택 창을 닫은 직후에 동기화한다. `canRequestAds()`는 광고 요청 가능 여부로만 사용하며 개인정보 허용값으로 해석하지 않는다.
- 선택 변경 동안 광고 요청을 잠그고 이전 선택으로 캐시된 리워드/네이티브 광고 및 늦게 도착한 로드 응답을 폐기한다. 노출 횟수 제한은 유지한다.
- 알 수 없거나 잘못된 미국 신호는 SDK를 제한 상태로 만들고 광고 요청을 차단한다. 적용 대상 미국 섹션이 없으면 새로운 미국 허용값을 만들어 쓰지 않는다.
- 실제 UMP 초기 응답 `DBABL~BAAAAAAAAg`, 적용 섹션 `7`은 선택 필드가 모두 0이었다. 이 경우 두 SDK를 제한 상태로 두되 UMP가 허용한 광고 요청은 진행한다. 명시적 비거부 값이 생기면 갱신하므로, 미선택 상태에서는 맞춤 광고 수익이 제한될 수 있다.
- SDK 버전은 기존 Flutter 플러그인과 동일한 Unity 4.20.1 / Liftoff 7.7.9를 사용한다. Android API 24 호환을 위해 IAB codec의 Java 시간 API에 core-library desugaring을 적용한다.

## 검증 결과

| 검증 | 결과 | 증거 |
|---|---|---|
| Flutter 동의 순서, 실패 시 차단, 중복 요청, 캐시 무효화 회귀 테스트 | 53개 통과 | `flutter-tests.log` |
| GPP 단위 테스트 | 8개 통과; 21개 US 섹션의 허용/거부, GPC, sharing/targeted, 오류, 실제 UMP 문자열 포함 | `gpp-unit-tests.xml` |
| 실제 SDK API를 사용한 Android instrumentation | 3개 통과; 허용→거부→저장값 재적용→허용, 잘못된 신호 및 비미국 처리 | `sdk-device-tests.xml` |
| 실제 UMP 서버 응답, 미국 규제 지역 debug override | opt-out=true, 광고 요청 가능=true, 개인정보 옵션 필요=true; 두 어댑터 ready | `ump-us-runtime.log` |
| 변경 Dart 파일 정적 분석 | 문제 없음 | `analyze.log` |
| 릴리스 빌드 | 성공, 126.6초, APK 133.7 MB | `release-build.log` |

기기 검증 환경은 `Sobra_Fresh_Test` Android 16/API 36 에뮬레이터다. SDK getter로 Unity의 opt-out 값과 Liftoff의 `opted_out`/`opted_in` 값을 직접 검사했다. 저장값 재적용은 SDK 값을 초기 상태로 바꾼 뒤 다시 읽는 테스트이며, 실제 프로세스 종료·재시작을 재현한 테스트는 아니다. UMP 개인정보 창에서 사용자가 허용/거부를 직접 누르는 전체 UI 흐름과 광고 서버 수신 패킷은 검증하지 않았다. 물리적 휴대폰 테스트도 아니다.

테스트 전용 진입점은 `tool/us_privacy_probe.dart`이며 debug 모드에서만 실행된다. 광고 로드는 하지 않는다. 검증 후 에뮬레이터에는 일반 앱 진입점의 debug APK를 복원했다. 실제 출시 진입점에는 지역 강제 설정이 없다.

## 데이터 보안 및 배포

- 이전 요청에서 저장한 Liftoff/Unity SDK 데이터 항목 및 Crashlytics 비정상 종료 로그를 포함한 데이터 보안 변경 1개를 제출했다. 앱 출시 변경은 포함하지 않았다.
- 심사 제출 결과: Play Console의 **검토 중인 변경사항**으로 이동했고, 제출 직후 **일반적으로 발견되는 문제에 대한 빠른 검사 실행 중**으로 표시됐다. 자동 검사 후 검토로 넘어가는 단계이며 심사 승인 완료를 뜻하지 않는다. 증거: `data-safety-submitted.txt`, `data-safety-submitted.jpg`.
- 이 코드 수정은 로컬에만 적용되어 있다. 데이터 보안 심사는 앱 코드 배포와 별개이며, 사용자 기기에 반영하려면 수정 빌드를 별도로 출시해야 한다.
- 기존 작업 트리의 저축 목표 및 번역 등 다른 변경사항을 보존했다. 이 검증 빌드는 현재 작업 트리 전체를 포함하므로 곧바로 출시용으로 간주하지 않는다.

## 다시 검증하는 방법

```sh
flutter test test/admob_consent_service_test.dart test/admob_rewarded_ad_port_test.dart test/native_ad_policy_test.dart test/exit_native_ad_test.dart
cd android
./gradlew :app:testDebugUnitTest
ANDROID_SERIAL=<test-emulator> ./gradlew :app:connectedDebugAndroidTest
```

실제 UMP 확인은 테스트 에뮬레이터에서 `flutter run -d <test-emulator> -t tool/us_privacy_probe.dart`를 사용한다. SDK/어댑터를 올릴 때 명시한 네이티브 SDK 버전과 개인정보 API 동작을 함께 확인해야 한다.

## 공식 근거

- [Google Unity 미디에이션: 미국 주 개인정보 처리](https://developers.google.com/admob/flutter/mediation/unity#us_states_privacy_laws)
- [Google Liftoff 미디에이션: 미국 주 개인정보 처리](https://developers.google.com/admob/flutter/mediation/liftoff-monetize#us_state_privacy_laws)
- [Google UMP GPP 저장 키](https://developers.google.com/admob/android/privacy/us-iab-support)
- [Unity Android 개발자 개인정보 선택 API](https://docs.unity.com/en-us/ads-android/4.21.0/privacy/developer-consent/solution/custom-consent)
- [Liftoff Advanced Settings](https://support.vungle.com/hc/en-us/articles/360047780372-Advanced-Settings)
- [IAB 공식 Java GPP codec](https://github.com/IABTechLab/iabgpp-java)
