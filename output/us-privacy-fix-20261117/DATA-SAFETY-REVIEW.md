# 데이터 보안 변경 내역 재검토

검토일: 2026-11-17. 대상: Sobrita Android. 이번 작업은 기록·코드·공개 방침·대시보드의 읽기 전용 재검토다. 신고나 공개 방침을 추가 변경하거나 심사 제출을 취소하지 않았다.

## 결론

변경한 데이터 유형과 목적은 Unity/Liftoff/Firebase의 공식 안내에 근거가 있다. 그러나 **앱 전체가 정책에 맞는 상태라고 판정할 수 없다.** 공개 개인정보처리방침에서 실제 구현에 포함된 분석·진단·광고 측정 서비스 설명이 빠져 있고, Unity 조건부 수집 설정과 Meta 개인정보 처리 연동이 미확인이다. 이전 작업에서 두 광고 SDK의 신호 테스트 통과를 확인했지만, 그것으로 공개 방침까지 검토됐다고 볼 수는 없다. 제출 전에 공개 방침 일치 여부를 확인하지 않은 것은 검토 누락이다.

Play Console은 현재 데이터 보안 변경 1개를 **검토 중**으로 표시한다. 이전에 보였던 빠른 자동 검사 진행 문구는 없어졌다. 심사 승인은 확인되지 않았다. Google은 심사 자체가 신고의 정확성과 완전성을 검증하는 절차는 아니라고 설명한다.

## 실제 변경한 내용

| 항목 | 이전 | 제출한 내용 | 근거 |
|---|---|---|---|
| 사용자 ID | 없음 | 수집·공유, 비임시, 필수, 수집·공유 목적: 앱 기능 | Unity 공식 공개표의 personal identifiers |
| 구매 내역 | 수집, 선택, 목적: 앱 기능 | 공유 추가, 필수로 변경. 수집 목적: 앱 기능·애널리틱스·광고/마케팅. 공유 목적: 애널리틱스·광고/마케팅 | Unity 공식 공개표의 purchase history |
| 대략적인 위치 | 수집·공유, 기존 목적 있음 | 수집·공유 목적에 앱 기능 추가 | Unity 및 Liftoff 공식 공개표 |
| 진단 | 수집·공유, 기존 목적 있음 | 수집·공유 목적에 앱 기능 추가 | Unity 공식 공개표 |
| 기기 또는 기타 ID | 수집·공유, 기존 목적 있음 | 수집·공유 목적에 앱 기능 추가 | Unity 공식 공개표 |
| 비정상 종료 로그 | 없음 | 수집만, 비임시, 필수, 목적: 애널리틱스. 공유 미선택 | Firebase Crashlytics 자동 수집 및 서비스 제공자 처리 |

기존 앱 상호작용과 전송 중 암호화 선언은 유지했다. 새 데이터 전송 기능을 켜거나 가계부 지출 금액·메모·사진을 광고사에 보내도록 변경한 작업은 아니다. 양식의 구매 내역 선언은 SDK/인앱 구매 관련 데이터 공개를 반영한 것이며, 사용자가 적은 모든 가계부 내역이 전송된다는 의미로 해석하면 안 된다.

## 근거가 확인된 부분

- Unity의 공식 데이터 보안 공개표는 personal identifiers와 purchase history를 수집·공유·필수·비임시로 표시한다. 구매 내역의 목적은 광고/마케팅 및 애널리틱스다. 따라서 이 항목들은 Liftoff가 아닌 Unity를 근거로 추가했다.
- Liftoff 공개표는 대략적 위치를 수집·공유하며 애널리틱스·앱 기능·광고/마케팅에 사용한다고 설명한다. 사용자 personal identifiers와 구매 내역은 아니라고 표시한다.
- Crashlytics는 스택, 앱 상태, 기기 메타데이터, 설치 UUID를 수집한다. 현재 `firebase_telemetry.dart`는 Android release에서 수집을 기본 활성화하고 오류 타입과 스택을 전송하며, 사용자가 이 수집 자체를 끄는 선택은 없다. 따라서 비임시·필수·애널리틱스 분류에 근거가 있다.
- Crashlytics를 개발자를 대신해 오류 분석하는 서비스 제공자로 사용하는 경우 Play의 공유 예외를 적용할 근거가 있다. 이는 네트워크로 전송하지 않는다는 뜻이 아니다. 향후 외부 서비스로 추가 내보내기하거나 다른 SDK도 crash logs를 공유하면 앱 전체 기준으로 다시 판단해야 한다.
- Play의 필수/선택은 수집 자체를 사용자가 선택할 수 있는지를 나타낸다. 필수 표시가 개인정보 동의나 지역별 거부권 의무를 면제하지 않는다. 일반 SDK 공개표만으로 앱별 실제 동작의 모든 조건을 보증할 수 없다.

## 확인된 문제와 남은 검증

### 1. 공개 개인정보처리방침 누락 — 우선 보완 필요

Play 미리보기에서 확인한 공개 Google 문서를 직접 읽었다. 현재 본문은 Google AdMob/UMP, Google Play, Android 백업과 Apple을 설명한다. Firebase Analytics·Crashlytics, Meta App Events, Unity Ads, Liftoff에 대한 설명은 없다. 로컬 초안에는 Firebase/Meta가 있지만 공개 문서에는 반영되어 있지 않다. 이들 서비스의 데이터 유형·목적·수신자·보관/삭제·사용자 선택을 실제 배포 구성에 맞춰 반영해야 한다.

Google User Data 정책은 데이터 보안과 개인정보처리방침이 관련 사항에서 일치해야 하며, 처리방침이 데이터 처리 및 공유 상대를 포괄적으로 설명하도록 요구한다. 현재 공개 문서는 수정된 신고 및 다음 출시 코드에 비해 불완전하다. 이는 구체적으로 확인된 정책 위험이며, 단순히 모든 광고사가 각각 이름으로 적혀 있지 않다는 형식상의 문제만을 뜻하지 않는다.

공개 URL: https://docs.google.com/document/d/e/2PACX-1vSecp4tYl5uwHTjbniW9nx_el_RmuX1tOoBcGps4m2jpmGOm1OpHQtrnsClYzgc7sshYyW1oSY39zXb/pub

본문 증거: `public-policy-audit.txt`. 문서 제목도 `제목 없는 문서`이므로 개인정보처리방침임을 명확히 표시하는 제목으로 정리하는 것이 적절하다.

### 2. Unity Acquire Optimization — 미확인

Unity 공식 안내는 이 옵션이 활성화되면 사용시간에 관한 기타 앱 활동 수집·공유를 공개하도록 한다. 이번 신고에 기타 앱 활동은 추가하지 않았다. 현재 Unity의 Sobrita 앱 화면에서 Game ID `800436544`, API purchase key 미설정, 프로젝트 Google Analytics 미연결 및 Google license key 미설정은 확인했다. 그러나 이들 값은 Acquire Optimization이 꺼져 있다는 증거가 아니다. 현재 표시된 화면에서 해당 옵션 상태를 확인하지 못했으므로 활성/비활성을 확정할 수 없다. 활성이라면 데이터 유형 보완이 필요하다.

### 3. Meta 자동 수집 — 이번 수정의 범위 밖인 미검증 경로

현재 Android release 구성은 Facebook SDK의 AutoLogAppEvents와 AdvertiserIDCollection을 켠다. 반면 새 개인정보 신호 코드는 Unity와 Liftoff만 갱신한다. 현재 소스 검색에서 Meta의 별도 데이터 처리 선택값을 적용하는 코드는 찾지 못했다. 따라서 Unity/Liftoff 테스트 통과를 Meta의 지역별 동의·거부 처리 검증으로 확대 해석하면 안 된다. Meta의 실제 배포 설정 및 적용 지역에 맞춘 검증이 별도로 필요하다. 이것만으로 모든 지역에서 법규 위반이라고 단정하지는 않는다.

### 4. 신고와 출시 버전의 범위

이번 개인정보 신호 수정은 로컬 코드에만 있다. Play 심사 제출은 새 코드 배포가 아니다. SDK 신고는 실제로 배포되는 버전과 일치시켜야 한다. 프로덕션 31 번들의 모든 동작을 다시 역검증한 감사는 수행하지 않았다.

## 증거 및 공식 문서

- 변경 전후: `../mediation-readiness-20261117/data-safety-before.txt`, `data-safety-after.txt`
- Crashlytics 추가: `../mediation-readiness-20261117/data-safety-crashlytics-preview.txt`
- 구현: `lib/services/firebase_telemetry.dart`, `android/app/src/main/AndroidManifest.xml`, `android/app/build.gradle.kts`, `android/app/src/main/kotlin/com/sobra/app/sobra_app/MediationPrivacy.kt`
- [Unity 데이터 공개표](https://docs.unity.com/en-us/grow/ads/privacy/google-data-safety)
- [Liftoff 데이터 공개표](https://support.vungle.com/hc/en-us/articles/5035287250331-Google-Play-Data-Safety-Questionnaire-for-Liftoff-Monetize)
- [Firebase 데이터 공개 안내](https://firebase.google.com/docs/android/play-data-disclosure#crashlytics)
- [Play 데이터 보안 정의·예외·검토 범위](https://support.google.com/googleplay/android-developer/answer/10787469)
- [Play User Data 정책](https://support.google.com/googleplay/android-developer/answer/10144311)

이 결과는 확인한 소스·화면·공식 문서의 대조이며, 모든 출시 버전과 SDK 서버 처리를 검증한 법적 적합성 보증은 아니다.
