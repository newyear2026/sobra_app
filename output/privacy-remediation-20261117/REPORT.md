# Sobrita 공개 방침 및 Meta 개인정보 처리 보완

> 후속 확인: Unity SDK 서버 설정에서 추가 앱 활동 수집이 활성화된 것을 확인했고, 해당 데이터 보안 항목을 추가 제출했습니다. 최신 결과는 [Unity 추가 수집 확인 보고서](../unity-collection-audit-20261117/REPORT.md)를 참조하세요. 아래 미확인/검토 중 표시는 이 보고서 작성 시점의 기록입니다.

검증일: 2026-11-17 · Android `com.sobra.app.sobra_app`

## 완료된 변경

### 공개 개인정보처리방침

[기존 공개 URL](https://docs.google.com/document/d/e/2PACX-1vSecp4tYl5uwHTjbniW9nx_el_RmuX1tOoBcGps4m2jpmGOm1OpHQtrnsClYzgc7sshYyW1oSY39zXb/pub)을 유지하면서 Google Docs 원문을 수정하고, 저장 완료 및 공개 페이지의 새 본문까지 확인했다. 문서 제목은 `Sobrita Privacy Policy`, 업데이트 날짜는 2026-11-17이다.

- AdMob 미디에이션의 Unity Ads와 Liftoff Monetize: 수집 정보, 목적, 제3자 처리 및 각 회사 정책 링크를 추가했다.
- Firebase Analytics 및 Crashlytics: 사용 이벤트, 설치 식별자, 오류 유형·스택과 자동 진단 정보, 보관·삭제 설명을 추가했다. Firebase의 광고 ID/개인화 비활성화가 다른 광고 SDK의 수집까지 끄는 것은 아님을 명시했다.
- Meta App Events: 광고 설치·실행·구매 성과 측정, 식별자·설치 리퍼러·구매 이벤트의 조건부 처리, 정책 및 권리 행사 경로를 추가했다.
- 가계부 원문·메모·영수증과 SDK의 인앱 구매 정보를 구분했다. 앱 데이터 삭제가 이미 전송된 제3자 데이터까지 삭제하지 않는 점과 개인정보 선택/문의 경로를 보완했다.
- 아직 출시하지 않은 코드 동작을 현재 모든 사용자에게 적용된 것처럼 쓰지 않았다. 앱 버전·선택·설정에 따라 동작이 달라진다고 명시했다.
- Unity의 선택적 앱 사용 시간 수집은 Acquire Optimization 활성 시의 조건부 설명으로 공개했다. 활성 여부를 확인한 것으로 표현하지 않았다.

증거: `public-policy-before.txt`, `public-policy-updated.txt`, `public-policy-updated.html`, `public-policy-editor-readback.txt`, `public-policy-published-dom.txt`, `public-policy-published.jpg`.
저장소 사본: `docs/privacy-policy-published-en.md`. 기존 다국어 Markdown/HTML에는 이전 초안임을 표시하고 현재 공개본 링크를 추가했다. 해당 번역 초안을 최신 번역으로 간주하지 않는다.

### Meta 광고 거부 처리

이전 release manifest에서는 Meta 자동 이벤트와 광고 ID 수집이 켜져 있었으며, FacebookInitProvider가 UMP 확인 전에 SDK를 초기화할 수 있었다. 다음과 같이 수정했다.

1. FacebookInitProvider를 최종 manifest에서 제거하고 SDK 자동 초기화·자동 이벤트·광고 ID 수집의 기본값을 모두 false로 변경했다. 앱 자체의 release-only 사용 여부와 SDK 자동 시작을 분리했다.
2. UMP 정보 갱신 및 개인정보 선택 창을 열기 전에 Meta 처리를 제한한다. 유효한 지역/미국 신호와 광고 요청 가능 여부를 확인한 뒤에만 SDK를 수동 시작한다.
3. 미국 판매·공유·맞춤 광고 거부/GPC는 기존 IAB GPP 해석 결과를 공유한다. 이미 시작된 Meta SDK에는 `setDataProcessingOptions(["LDU"], 0, 0)`을 적용한다. 국가·주를 임의로 캘리포니아로 지정하지 않는다.
4. 거부 또는 불명확한 상태에서는 `setLimitEventAndDataUsage(true)`, 광고 ID 수집 false, 자동 이벤트 false, `EXPLICIT_ONLY` flush를 함께 적용한다. SDK를 아직 시작하지 않았다면 거부 신호를 설정하려고 SDK를 먼저 시작하지 않는다.
5. GDPR 적용 상태에서는 UMP의 `canRequestAds()`를 Meta 측정에 대한 별도 동의로 해석하지 않는다. 현재 별도의 Meta 동의가 없으므로 측정을 비활성화한다. 알려지지 않았거나 유효하지 않은 지역 신호도 비활성화한다. 알려진 미국 비거부 또는 명시적 비GDPR 상태에서는 다른 조건이 충족될 때만 활성화한다.

영향: 미국 거부 사용자, GDPR 적용 사용자 및 지역 확인이 안 된 사용자의 Meta 광고 성과 집계가 줄 수 있다. 이 제한은 AdMob 광고 요청 허용 자체와 별개다. 기존 Unity/Liftoff 거부 처리는 유지된다.

`LDU`는 Meta가 지원하는 주와 처리 조건에 따라 적용되므로 모든 주의 처리를 LDU 하나로 보장하지 않는다. SDK 18.3.0 소스에는 서버 설정이 로컬 자동 이벤트 값을 우선할 수 있는 경로가 있어, 초기화 차단과 flush 제한 및 전역 데이터 사용 제한을 함께 사용했다. 이 검증은 Meta 서버의 실제 수신·보관·사용 결과를 증명하는 네트워크 감사가 아니다.

## Unity 추가 수집 설정 확인 결과

대상: Sobrita: Pixel Pet Budget, Game ID `800436544`.

- 현재 앱 설정: API purchase key **Not set yet**.
- User Acquisition: Attribution provider **Not set**, Click URL/Start URL **Not set**.
- 기존 확인에서 Firebase 연동 및 프로젝트 Google license key도 미설정이었다.
- 현재 Monetization v2 및 연결된 프로젝트 설정에서 **Acquire Optimization 활성/비활성 상태나 별도 스위치를 확인하지 못했다**. 예전 프로젝트 monetization 설정 경로는 새 화면으로 이동한다.
- Developer Data 설정 안내는 조직의 여러 프로젝트를 대상으로 하는 별도 기능이다. 이를 Acquire Optimization과 동일한 설정으로 간주하거나, 관련 없는 프로젝트의 설정을 변경하지 않았다.

API 키나 MMP가 없다는 사실은 앱 사용 시간 수집이 꺼져 있다는 증거가 아니다. 따라서 Unity 추가 수집을 비활성화했다고 보고하거나, 그 가정으로 Play 데이터 보안의 ‘기타 앱 활동’을 확정하지 않았다. [Unity 공식 공개 가이드](https://docs.unity.com/en-us/grow/ads/privacy/google-data-safety)는 이 항목이 Acquire Optimization 활성 여부에 달려 있다고 설명한다.

확인에 필요한 Unity 문의 내용(전송하지 않음):
> For Android Game ID 800436544 (com.sobra.app.sobra_app), please confirm whether Acquire Optimization and app-usage-time collection are enabled. The current Monetization v2 app settings show no separate control. We want optional app-usage-time collection disabled; please identify the current control or confirm the effective server-side setting.

증거: `unity-app-settings-dom.txt`, `unity-app-settings.jpg`.

## 검증

| 항목 | 결과 |
|---|---|
| Flutter 동의 순서·실패 차단·광고 캐시 회귀 | 53개 통과 |
| Kotlin GPP 및 Meta 활성 조건 | 14개 통과 |
| 실제 Android SDK instrumentation | 7개 통과, 실패/오류/skip 0 |
| 변경 Dart 파일 정적 분석 | 문제 없음 |
| Release manifest | Meta 시작 provider 없음, SDK 자동 플래그 3개 false, 앱 release gate true |
| Release APK | 최종 변경 포함 빌드 성공 (2분 18초), `release-build-final.log` |

총 74개 테스트. Android 검증은 Sobra_Fresh_Test API 36 에뮬레이터에서 진행했다. 초기화된 Meta SDK 테스트는 실제 SDK의 setter와 저장된 LDU/국가/주 값을 검사하되, 가짜 앱 ID와 실행하지 않는 executor를 사용해 테스트 이벤트나 설정 요청을 전송하지 않았다. 물리적 휴대폰, 실제 Meta 서버 수신, 원격 이벤트 설정, 앱 전환 후 전체 광고 성과를 검증한 것은 아니다.

주요 증거: `flutter-tests.log`, `native-build.log`, `device-tests.log`, `sdk-device-tests.xml`, `TEST-com.sobra.app.sobra_app.MetaPrivacyPolicyTest.xml`, `analyze.log`, `release-manifest-check.txt`, `release-build-final.log`.

## 배포와 데이터 보안

- 공개 개인정보처리방침은 이미 반영됐다. 공개 URL은 동일하다.
- 앱 코드는 로컬 수정 상태이며 실제 사용자에게 배포하지 않았다. release APK에는 현재 작업 트리의 다른 작업도 포함되므로 이 결과만으로 출시를 승인한 것은 아니다.
- 앞서 제출한 Play 데이터 보안 변경은 확인 시 검토 중이었다. 이번에는 불명확한 Unity 설정을 근거로 추가 신고를 변경하거나 재제출하지 않았다.
- Unity 추가 수집 여부는 아직 확인이 필요하므로 전체 규정 준수나 모든 데이터 보안 항목의 정확성을 확정한 결과가 아니다.

## 근거

- [Unity SDK Google Play 데이터 안전](https://docs.unity.com/en-us/grow/ads/privacy/google-data-safety)
- [Unity 프로젝트 설정 / Acquire optimization](https://docs.unity.com/en-us/grow/dashboard/get-started/project/settings)
- [Meta 미국 데이터 처리 옵션](https://developers.facebook.com/documentation/app-events/guides/data-processing-options)
- [Meta Android 18.3.0 공식 배포 소스](https://repo.maven.apache.org/maven2/com/facebook/android/facebook-core/18.3.0/facebook-core-18.3.0-sources.jar)
- [Firebase Google Play 데이터 공개](https://firebase.google.com/docs/android/play-data-disclosure)
- [Firebase 데이터 보관 안내](https://firebase.google.com/support/privacy)
- [Google Play 데이터 보안 양식](https://support.google.com/googleplay/android-developer/answer/10787469)
