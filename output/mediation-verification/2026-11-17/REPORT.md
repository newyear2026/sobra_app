# Sobrita Unity Ads / Liftoff 연결 검사 — 2026-11-17

검사 범위: 현재 연결된 보상형 및 일반 네이티브 광고. native_exit 제외.
현지 시간: America/Mexico_City, 08:47–09:05.

## 결과

| 네트워크 / 형식 | 기존 AdMob 광고 단위 | 검사 결과 |
|---|---|---|
| Unity 보상형 | ca-app-pub-2706404530136726/2239406637 | 단일 소스 테스트에서 로드, Unity 테스트 영상 표시, SDK Rewarding ad 및 정상 종료 확인 |
| Liftoff 보상형 | ca-app-pub-2706404530136726/2239406637 | 단일 소스 테스트에서 Fill, 광고 표시 및 닫기 확인 |
| Liftoff 일반 네이티브 | ca-app-pub-2706404530136726/9277878691 | 단일 소스 테스트에서 Fill, 네이티브 소재 표시 확인 |

Sobra_Fresh_Test API 36 에뮬레이터에서 현재 로컬 소스의 debug 1.0.19+32를 빌드·설치했다. 앱 일반 화면은 Google 샘플 광고를 사용하므로, Ad Inspector에서 위 **기존 실제 광고 단위**를 선택해 out-of-context 테스트 요청을 보냈다. 새 QA 광고 단위나 새 매핑을 만들지 않았다. 이 결과는 현 빌드의 네트워크 연결/광고 표시 검사이며, Play 배포본 전체 사용자에 대한 실광고 낙찰·수익 또는 앱 내부 보상 저장 성공을 의미하지 않는다. Liftoff 소재에는 테스트 표시가 보이지 않아 비과금 여부까지 단정하지 않는다.

## SDK와 실제 매핑

- Google Mobile Ads Android 25.5.0 / Flutter GMA 9.1.0.
- Unity adapter 4.21.0.0 / SDK 4.20.1: 초기화 성공, 2,515 ms.
- Liftoff adapter 7.7.9.0 / SDK 7.7.9: 초기화 성공, 357 ms.
- Unity 실제 요청: Game ID `800436544`, placement `BP_Rewarded_Android`.
- Liftoff 실제 요청: App ID `6af7a7f19c293d5e925b1a6c`, 보상형 `REWARD-7498859`, 일반 네이티브 `NATIVE-1706917`.
- Unity 유효 입찰 토큰 생성과 Liftoff 입찰 토큰 생성을 로그에서 확인.

## Unity 입찰·낙찰 0건의 해석

검사 전 AdMob 이번 달 Sobrita 집계:

| 소스 / 형식 | Requests | Bid requests | Bids in auction | Winning bids | Impressions |
|---|---:|---:|---:|---:|---:|
| Unity / 보상형 | 13 | 13 | 0 | 0 | 0 |
| Liftoff / 보상형 | 12 | 0 | 0 | 0 | 0 |
| Liftoff / 일반 네이티브 | 19 | 0 | 0 | 0 | 0 |

Unity에는 입찰 요청이 전달됐지만, 경매 참여 기준을 충족한 입찰이 집계되지 않았다. 단순히 경매에서 다른 광고에 패배한 상태로 설명할 수 없다.

08:50:59 기존 보상형 단위의 일반 테스트 요청은 AdMob이 Fill/Won. **View all bidders**에서 Unity와 Liftoff는 모두 **No ad returned**였다. Google 문서상 이는 광고를 반환하지 않았거나 입찰하지 않은 상태다. `Submitted bid`(입찰했으나 패배)와 다르다. 이후 단일 소스 검사에서 두 소스가 실제 광고를 반환했으므로, 현재 빌드에서 매핑이 전혀 작동하지 않는 문제는 재현되지 않았다.

운영 요청 13건 각각의 내부 무응찰 사유는 이 화면에 공개되지 않는다. 광고 수요/지역·사용자 조건 또는 가격 기준 중 어느 하나가 직접 원인인지까지 확정할 증거는 없다. 보상형 바닥가격은 Google optimized / All prices였고 이번 검사에서 `No ads meet eCPM floor` 오류는 관찰하지 않았다. 따라서 바닥가격을 원인으로 단정하거나 운영 설정을 바꾸지 않았다. 정확한 구매자 측 원인은 운영 요청의 buyer data / request ID를 통한 네트워크 측 확인이 필요하다.

## 요청별 관찰과 별도 시간 초과 문제

- 08:52:00 Unity 첫 단일 소스 요청: 실제 placement 로드 시작 후 30초에 SDK TIMEOUT. 검사 UI에도 `Request timed out` 표시.
- 08:53:07.436 Unity 재요청 토큰 생성 → 08:53:37.715 서버 매핑 → 08:53:38.436 로드 성공. Inspector의 adapter latency는 **734 ms**지만 전체 요청은 **약 31초**였다.
- 08:53:56 Unity 표시 시작. Unity 테스트 영상 및 `Test game android` 엔드카드 확인. 08:55:51.901 `Rewarding ad`, 08:55:51.915 `Finished showing ad`.
- 08:57:10 Liftoff 보상형 Fill, adapter latency **1,565 ms**. Candy Crush 소재 표시·닫기 확인. 앱 내 보상 적립 콜백은 이번 Inspector 경로로 검증하지 않았다.
- 08:59:01 Liftoff 일반 네이티브 Fill, adapter latency **1,251 ms**. Revolut 제목·본문·미디어 표시 확인.

앱의 `lib/services/admob_rewarded_ad_port.dart:49`는 전체 로드 대기 시간을 **30초**로 제한한다. 30초 뒤 도착한 광고는 103–105행에서 dispose한다. 따라서 이번 성공 요청과 같은 지연이 앱 경로에서도 생기면 광고가 도착해도 버려질 수 있다. 이는 **입찰 0건의 직접 원인으로 입증된 것은 아니며**, 별도의 광고 표시 실패 요인이다. 60초 정도로 늘린 뒤 실제 앱 보상 흐름에서 검증하는 개선을 권장한다. 이번 진단에서는 소스 코드를 수정하지 않았다.

## 증거와 참고

- `sobrita-diagnostic-logcat.txt`: SDK 초기화, 매핑, Unity timeout/성공/보상/종료 및 Liftoff 요청. 긴 입찰 토큰은 가림.
- `unity-test-ad.png`, `liftoff-rewarded.png`, `liftoff-native.png`: 실제 검사 화면.
- [Google Ad Inspector 입찰 결과 정의](https://developers.google.com/admob/android/ad-inspector/troubleshoot-ad-units)
- [Google Unity Flutter 통합 가이드](https://developers.google.com/admob/flutter/mediation/unity)
- [AdMob 입찰 보고서 지표 정의](https://support.google.com/admob/answer/10979428?hl=en)

네이티브 미리보기 종료 과정에서 스토어 화면이 나타났으나 설치나 로그인은 하지 않았다. 광고의 Install/Play Now 버튼을 눌러 검증하는 절차는 수행하지 않았다.

## 정리 완료

- Ad Inspector에서 `Test stopped` 및 `Single ad source test / Inactive` 확인 후 Inspector를 닫았다.
- 캡처를 위해 임시 변경했던 Android Studio 저장 경로는 원래 `/Users/jaewook/Desktop`으로 복원했다.
- 에뮬레이터에는 정상 debug 1.0.19+32가 남아 있으며 기존 앱 데이터는 유지했다. 이전 설치 APK는 `/private/tmp/sobrita-original-debug-31.apk`에 보관했다.
- 운영 AdMob/Unity/Liftoff 설정, 광고 단위, 바닥가격, 매핑은 변경하지 않았다. Play 업로드나 배포도 하지 않았다.
- 앱 소스 변경 없이 진단 APK 빌드 성공. 결과 파일만 이 폴더에 추가했다.
