# Unity 추가 수집 확인 및 Play 데이터 보안 보완

검증일: 2026-11-17 · Sobrita Android (`com.sobra.app.sobra_app`)

## 결과

Sobrita Game ID `800436544`에 대해 Unity Ads SDK 4.20.1이 새 초기화 응답으로 받은 설정에서 **앱 상태 이벤트 수집과 인앱 구매 이벤트 수집이 활성화**되어 있었다. 빠져 있던 Play 데이터 보안의 **앱 활동 → 기타 작업**을 추가하고 변경 1건을 심사에 제출했다.

이는 대시보드에서 Acquire Optimization이라는 이름의 토글을 직접 확인한 결과는 아니다. 현재 UI에는 그 토글이 보이지 않는다. 대신 실제 SDK에 내려오는 서버 설정과 그 설정에 따라 실행되는 SDK 코드를 확인하여, 추가 신고가 필요한 앱 활동 수집 경로가 켜져 있다는 근거를 확보했다.

## 실제 서버 설정 검증

Sobra_Fresh_Test API 36 에뮬레이터에 임시 instrumentation 테스트를 설치했다. 공식 Unity SDK를 Sobrita Game ID로 production mode 초기화하고 초기화 성공 후 설정을 읽었다. 테스트 앱에서 광고를 로드하거나 표시하는 API는 호출하지 않았다.

| 설정 | 확인값 |
|---|---|
| Unity SDK | 4.20.1 |
| Game ID | 800436544 |
| testMode | false |
| collectLifecycleEvents | **true** |
| enableIapEvent | **true** |
| collectIlrData | false |
| collectAccelerometer | false |

SDK의 `AndroidHandleGatewayInitializationResponse`는 `collectLifecycleEvents`가 true일 때 `LifecycleEventObserver`를 실행한다. 해당 observer는 앱의 활성/비활성 전환으로 lifecycle 요청을 구성해 Unity gateway로 전송하는 경로를 갖는다. Unity의 공식 데이터 공개표는 앱 사용 시간에 관한 이러한 추가 앱 활동을 별도 유형으로 공개하도록 안내한다.

- 런타임 확인: **1개 테스트 통과**, 23.311초. 로그 시각 12:42:05(기기 표시).
- 테스트 중 tester consent=true, userOptOut=false를 **검증용 프로세스에만** 지정했다. 사용자 기기나 앱 출시 소스에 이 강제값을 추가하지 않았다.
- 임시 소스는 별도 Gradle init script로 androidTest 빌드에만 연결했다. 출시 코드와 Unity 대시보드 설정은 변경하지 않았다.
- 실제 광고 노출, 구매, Meta/Firebase 이벤트 전송 및 모든 국가·기기 조합의 수집 결과를 재검증한 테스트가 아니다. 서버의 실제 이벤트 수신 패킷까지 검사한 것은 아니다.

증거: `verified-collection-flags.json`, `collection-flags.log`, `runtime-probe-direct.log`, `UnityCollectionProbeTest.java`, `probe.init.gradle`, `sdk-sha256.txt`, `InitializationResponse.txt`, `LifecycleEventRequest.txt`.

## 데이터 보안 변경

| 항목 | 변경값 |
|---|---|
| 데이터 유형 | 앱 활동 → **기타 작업** 추가 |
| 수집 / 공유 | 모두 선택 |
| 임시 처리 | 아니요 |
| 필수 / 선택 | 필수 수집 |
| 수집 목적 | 애널리틱스, 광고 또는 마케팅, 사기 예방·보안·규정 준수 |
| 공유 목적 | 애널리틱스, 광고 또는 마케팅, 사기 예방·보안·규정 준수 |

구매 이벤트는 기존 구매 내역 신고에 포함되어 있어 추가 변경하지 않았다. 기존 앱 상호작용, 사용자 ID, 대략적인 위치, 진단, 기기 ID 및 Crashlytics 비정상 종료 로그 응답은 유지했다. 필수 수집 표시는 법적 동의·거부권을 면제한다는 뜻이 아니다.

기존 공개 개인정보처리방침은 이미 Unity의 앱 사용 시간 수집을 기능 활성 시의 처리로 설명하고 있으므로 해당 공개 범위에 포함된다. URL도 유지했다.

증거: `app-activity-before.txt`, `other-activity-answers.txt`, `data-safety-updated-preview.txt`.

## 제출 상태

- 앞서 제출한 데이터 보안 신고(제출 28)는 **2026-11-17 12:21에 ‘출시됨’**으로 확인됐다. 증거: `prior-submission-28.txt`.
- 이번 추가 신고는 저장 후 **데이터 보안 변경 1개만** Google에 전송했다.
- 제출 후 Play Console의 **검토 중인 변경사항**으로 이동했다. 최종 확인 시 빠른 자동 검사가 진행 중이며, 검사가 끝나면 심사로 넘어가는 상태였다. 이번 추가 신고의 심사 승인·공개 완료는 아직 확인되지 않았다.
- 앱 바이너리를 업로드하거나 프로덕션에 출시하는 변경은 포함하지 않았다.

증거: `data-safety-submitted.txt`, `data-safety-submitted.jpg`.

## 대시보드에서 확인한 사항

현재 Monetization v2 앱 설정의 API purchase key와 MMP 연결은 미설정이다. 조직 설정과 프로젝트 Developer Data 화면에서도 Acquire Optimization이라는 별도 on/off 스위치는 확인할 수 없었다. Developer Data의 Unity Ads 접근 권한은 부여되어 있었으나, Unity Engine·외부 데이터 연결을 포함하는 별도 접근 권한이므로 이를 광고 SDK의 수집 토글로 간주하지 않았다. 조직 전체나 다른 프로젝트의 설정을 바꾸지 않았다.

## 공식 근거

- [Unity SDK Google Play 데이터 공개표](https://docs.unity.com/en-us/grow/ads/privacy/google-data-safety): 기타 앱 활동의 수집·공유·비임시·필수 및 목적.
- [Unity 프로젝트 설정](https://docs.unity.com/en-us/grow/dashboard/get-started/project/settings): Acquire Optimization 설명.
- [Google Play 데이터 보안 작성 안내](https://support.google.com/googleplay/android-developer/answer/10787469): 앱과 포함 SDK의 수집·공유 공개 책임.

전체 법률 준수를 보증하는 감사가 아니라, 현재 SDK 설정에 대한 확인과 해당 신고 누락 보완이다.
