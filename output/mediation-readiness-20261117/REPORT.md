# Sobrita 미디에이션 출시 준비 확인 — 2026-11-17

확인 대상: `com.sobra.app.sobra_app`. Play Console, AdMob, Liftoff의 로그인된 화면과 현재 프로젝트를 확인했다. 시간 기준은 America/Mexico_City다.

## 확인 결과

| 항목 | 확인한 상태 | 남은 작업 |
| --- | --- | --- |
| Play 프로덕션 | 최신 활성 버전 `31 (1.0.19)`, 출시율 100% | 어댑터 포함 출시 빌드의 업로드·검증·프로덕션 출시 |
| Play 내부 테스트 | 비활성, `버전 없음` | `+32가 내부 테스트에 배포됨`이라는 전제는 현재 콘솔과 일치하지 않음 |
| 로컬 소스 | `1.0.19+32`, Liftoff Flutter adapter `^1.5.7`, Unity `^1.12.0` | 로컬 소스와 Play에 배포된 번들은 구분해야 함 |
| AdMob 유럽 규정 | 흔히 사용되는 파트너 자동 포함, 199개. Liftoff / Liftoff Monetize and Vungle Exchange (GVL 667), Unity Ads / Unity Technologies SF (GVL 1549)가 체크됨 | 추가 변경 불필요 |
| AdMob 미국 주 규정 | 활동 중인 파트너 사용, 342개. Liftoff와 Unity Ads 체크됨 | 파트너 목록 추가 불필요. SDK의 실제 거부 신호 전달 여부는 별도 검증 필요 |
| Liftoff 앱 | Sobrita App ID `6af7a7f19c293d5e925b1a6c`, Active 체크, 테스트 모드 미체크 | 테스트 모드 변경 불필요 |
| Liftoff 보상형 | `REWARD-7498859`, Active, In-App Bidding 사용 | 변경 불필요 |
| Liftoff 네이티브 | `NATIVE-1706917`, Active, In-App Bidding 사용 | 변경 불필요 |
| Unity | 당일 진단 로그에 Game ID `800436544`, SDK 초기화 `production mode`. 현재 Unity 앱 화면도 같은 Game ID와 Sobrita 패키지를 표시함 | 로그만으로 모든 대시보드 테스트 재정의나 실제 낙찰을 검증한 것은 아님 |
| 테스트 기기 | 현재 ADB에는 에뮬레이터 2대만 연결됨. 당일 검사 보고서는 Sobra_Fresh_Test 에뮬레이터에서 종료 시 `Test stopped`와 `Single ad source test / Inactive`를 확인했다고 기록함 | 연결되지 않은 실제 폰의 현재 설정은 확인하지 못함 |

## 이번에 저장한 Play 데이터 보안 변경

공식 Unity Ads 공개표와 Liftoff 안내를 기존 선언과 비교했다. 기존의 대략적 위치, 구매 내역, 앱 상호작용, 진단, 기기 ID 선언을 유지하며 다음을 보완했다.

- **사용자 ID:** 수집·공유, 비임시, 필수, 목적은 앱 기능으로 추가.
- **구매 내역:** 공유를 추가하고 수집·공유 목적에 애널리틱스 및 광고·마케팅을 추가. 기존 수집 목적의 앱 기능은 유지. Unity 공개표의 필수 수집 표시에 맞춰 선택 수집에서 필수로 변경.
- **대략적인 위치·진단·기기 또는 기타 ID:** 수집·공유 목적에 앱 기능 추가.
- 앱 상호작용의 기존 수집·공유 목적은 새 SDK 공개 항목을 포함하므로 유지.

Play가 **변경사항 저장 완료**를 표시했고, 게시 개요에 **데이터 보안 변경 1개 / 아직 검토를 위해 제출되지 않음**이 나타났다. 심사 제출이나 프로덕션 출시는 수행하지 않았다. 저장 직후 Play의 빠른 자동 검사가 진행 중이었으며 그 검사 통과를 확인한 상태는 아니다.

## 출시 전 추가 확인 사항

1. **Crashlytics 신고 보완 완료(후속 요청):** 현재 `lib/services/firebase_telemetry.dart`는 Android release에서 기본적으로 Crashlytics 수집을 켜고 오류를 전송한다. 후속 요청에 따라 비정상 종료 로그를 수집됨·비임시·필수·애널리틱스 목적으로 추가하여 저장했다. Firebase가 개발자를 대신해 처리하는 서비스 제공자 전송은 Play의 공유 예외에 해당하므로 이 항목의 공유는 선택하지 않았다. 미리보기에서 수집되는 앱 정보 및 성능에 비정상 종료 로그가 추가되고 목적이 애널리틱스임을 확인했다.
2. **미국 거부 신호 연결 보완 필요(후속 점검):** AdMob의 `SOBRITA` 미국 메시지는 게시됨 상태였다(최종 수정 2026-11-12). 그러나 앱은 UMP 완료 후 광고 요청 가능 여부만 확인하며 `setCCPAStatus`/`setCCPAConsent` 또는 동등한 네트워크별 opt-out 호출이 없다. 설치된 Flutter 플러그인은 이 API를 제공하지만 자동 호출하지 않는다. 로컬 Android SDK 및 Unity 어댑터에서도 UMP의 GPP 저장 키를 읽는 경로는 확인하지 못했다. 따라서 미국 사용자의 거부 선택이 두 네트워크에 정상 전달된다는 판정을 내릴 수 없으며, 사용자의 '문제없으면 제출' 조건에 따라 심사 제출은 보류했다. 상세 근거는 `US-CONSENT-FOLLOWUP.md` 참조.
3. **Unity 조건부 수집:** 공식 문서는 Acquire Optimization 사용 시 기타 앱 활동(사용 시간)을 추가로 공개하도록 설명한다. 현재 대시보드에서 이 설정의 활성 여부는 확정하지 못했으며 해당 조건부 항목은 임의로 추가하지 않았다.
4. **개인정보처리방침 일치:** 로컬 `docs/privacy-policy.md`에는 새 두 공급업체의 명시적 설명이 없다. Play에 연결된 공개 Google 문서와 이번 신고를 맞추는 작업은 별도이며, 공개 문서 본문 수정이나 검증은 하지 않았다.

유럽·미국 주 파트너 목록은 해당 지역 설정이다. 멕시코의 일반 광고 요청에서 이 두 목록의 누락이 원인이라고 볼 근거는 없고, 이번에는 두 목록 모두 포함 상태였다. 프로덕션 빌드와 네트워크 수요·입찰·노출 여부는 별도다.

## 증거

- `data-safety-before.txt`: 변경 전 공개 미리보기.
- `data-safety-after.txt`: 변경 후 공개 미리보기.
- `publishing-state.txt`, `data-safety-saved.jpg`: 저장 후 게시 개요.
- 이전 당일 테스트: `../mediation-verification/2026-11-17/REPORT.md` 및 해당 폴더의 로그.
- 로컬 코드·SDK 구성만 조회했다. 앱 코드, 광고 단위, 입찰·바닥가격, 개인정보 파트너 목록, 테스트 모드는 변경하지 않았다.

## 공식 참고

- [Unity Ads Google Play 데이터 보안 공개표](https://docs.unity.com/en-us/grow/ads/privacy/google-data-safety)
- [Liftoff 데이터 보안 안내](https://support.vungle.com/hc/en-us/articles/5035287250331-Google-Play-Data-Safety-Questionnaire-for-Liftoff-Monetize)
- [Liftoff Advanced Settings의 공개 항목 및 개인정보 처리](https://support.vungle.com/hc/en-us/articles/360047780372-Advanced-Settings)
- [Google Liftoff Flutter 통합](https://developers.google.com/admob/flutter/mediation/liftoff-monetize)
- [Google Unity Flutter 통합](https://developers.google.com/admob/flutter/mediation/unity)
