# Crashlytics 및 미국 광고 거부 신호 후속 점검

확인일: 2026-11-17, America/Mexico_City. 대상: Sobrita / `com.sobra.app.sobra_app`.

후속 업데이트: 같은 날 사용자가 코드 수정을 승인한 뒤 UMP → Unity/Liftoff 연결과 광고 캐시 무효화를 구현했다. Flutter 53개, GPP 단위 8개, 실제 SDK instrumentation 3개 테스트 및 릴리스 빌드가 통과했다. 데이터 보안 변경 1개를 심사에 제출했고 제출 직후 자동 검사 진행 중임을 확인했다. 앱 코드 자체는 아직 로컬 변경이다. 자세한 범위와 한계는 [수정 검증 보고서](../us-privacy-fix-20261117/REPORT.md)에 기록했다. 아래는 수정 전 점검 기록이다.

## 실행 결과

- Play 데이터 보안에 **비정상 종료 로그** 추가 및 저장 완료.
- 수집됨, 비임시 처리, 필수 수집, 애널리틱스 목적. 공유는 선택하지 않음.
- 게시 개요에 데이터 보안 변경 1개가 **아직 검토를 위해 제출되지 않음**으로 표시됨.
- 미국 opt-out 연결을 정상 판정할 수 없어 사용자의 조건부 제출 요청에 따라 심사 제출하지 않음.
- 앱 코드와 광고 대시보드 설정은 변경하지 않음.

## 확인한 사실

1. AdMob 미국 메시지 목록에 `SOBRITA`, 영어(en-US), 최종 수정 2026-11-12, 게시됨이 표시됨.
2. `lib/services/admob_consent_service.dart`는 시작 시 UMP 갱신 및 폼 표시 후 `_refreshAccess()`에서 `canRequestAds()`를 확인하고 Mobile Ads를 초기화함. 개인정보 옵션을 다시 닫을 때도 같은 경로를 사용함.
3. `canRequestAds()`는 광고 요청 가능 여부이며 미국 개인정보 판매·공유 허용값을 의미하지 않음. 앱에는 GPP 해석, Unity `setCCPAConsent`, Liftoff `setCCPAStatus`, 또는 동등한 네이티브 opt-out 호출이 없음.
4. 설치된 `gma_mediation_unity` 1.12.0은 `setCCPAConsent`가 호출될 때 `privacy.consent` 메타데이터를 기록하고, `gma_mediation_liftoffmonetize` 1.5.7은 `VunglePrivacySettings.setCCPAStatus`를 호출함. 플러그인 연결 자체는 이 선택값을 자동 전달하지 않음.
5. 로컬 Android 캐시의 Unity SDK 4.20.1/4.21.0, Unity 어댑터 4.21.0.0, Liftoff SDK 7.7.9를 읽기 전용으로 검사함. `IABGPP`, `IABUSPrivacy`, `GppString` 참조는 발견되지 않음. Liftoff `PrivacyManager`는 GDPR TCF 키와 자체 `ccpa_status`를 사용하고, Unity는 개발자 동의 메타데이터/API를 사용함.

바이너리 문자열 검색만으로 서버의 모든 처리 경로가 없다고 증명할 수는 없다. 실제 미국 사용자 트래픽이나 거부 후 네트워크 패킷을 재현한 검사는 아니며, 현재 증거로는 자동 전달을 신뢰할 근거가 부족하다는 결론이다. Google의 두 네트워크 통합 안내 역시 네트워크별 개인정보 신호 처리를 개발자가 확인하도록 명시한다. Liftoff 문서는 명시적 opt-out 호출이 없으면 CCPA를 기본 opt-in으로 취급한다고 설명한다.

## 필요한 다음 작업

- UMP가 기록하는 GPP 선택값을 해석하여 미국의 판매·공유/타겟 광고 거부를 두 SDK의 opt-out API에 연결.
- 광고 SDK 초기화/요청 전 및 사용자가 개인정보 선택을 변경한 직후에 반영하고, 이전 선택으로 미리 로드된 광고 처리도 점검.
- 테스트 기기에서 미국 규제 지역을 강제하여 허용 → 거부 → 재실행 → 선택 변경을 검증. GPP 값과 각 SDK가 받는 선택값을 대조.
- 변경 빌드 검증과 신고 최종 점검 후 데이터 보안 심사 제출. 신고 제출 자체가 앱의 신호 전달 코드를 배포하지는 않음.

## 증거

- `data-safety-crashlytics-preview.txt`: 수집되는 비정상 종료 로그와 애널리틱스 목적.
- `data-safety-crashlytics-saved.jpg`: 저장된 신고 화면.
- `publishing-after-crashlytics.txt` / `.jpg`: 저장 후 미제출 상태.
- `admob-us-message-published.txt`: Sobrita 미국 메시지 게시 상태.
- `sdk-consent-inspection.json`: 로컬 SDK 키 참조 검사 결과.

## 공식 근거

- [Firebase 데이터 공개 안내](https://firebase.google.com/docs/android/play-data-disclosure#crashlytics): 스택, 앱 상태, 기기 메타데이터, 설치 UUID 및 오류 보고.
- [Play 데이터 보안 정의 및 공유 예외](https://support.google.com/googleplay/android-developer/answer/10787469): 서비스 제공자 전송과 애널리틱스 목적.
- [Google UMP 미국 사용자 안내](https://developers.google.com/admob/android/privacy/us-iab-support): UMP는 `IABGPP_GppSID` 및 `IABGPP_HDR_GppString`을 기록.
- [Google Unity Flutter 통합](https://developers.google.com/admob/flutter/mediation/unity#us_states_privacy_laws): 네트워크별 신호 전달 및 `setCCPAConsent`.
- [Google Liftoff Flutter 통합](https://developers.google.com/admob/flutter/mediation/liftoff-monetize#us_state_privacy_laws): 네트워크별 신호 전달 및 `setCCPAStatus`.
- [Liftoff Advanced Settings](https://support.vungle.com/hc/en-us/articles/360047780372-Advanced-Settings): 명시적 거부 호출이 없을 때의 CCPA 기본 동작.
