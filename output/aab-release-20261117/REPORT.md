# Sobrita 수정·재검증·릴리스 AAB — 2026-11-17

요청한 수정과 검증을 완료하고 릴리스 AAB를 제작했다. 이번에 수행한 테스트에서 추가 실패나 앱 ANR/충돌은 발견되지 않았다. `native_exit`의 Liftoff 설정은 사용자가 직접 진행하기로 하여 변경하지 않았다. Play Console 업로드·배포는 하지 않았다.

## 전달 파일

- [sobrita-1.0.19+32-release.aab](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/sobrita-1.0.19+32-release.aab)
- 버전 이름 `1.0.19`, 버전 코드 `32`, 패키지 `com.sobra.app.sobra_app`.
- 파일 크기 **123,104,933 bytes** (123.1 MB).
- SHA-256: `1db960b3f09e77d944ad37c00c0ccb462e376180a42aa72c3f487c3cab3335d8`.
- release 업로드 키 서명 확인. 기존 서명 보고서의 release 인증서 지문과 일치한다.
- 빌드 명령: `flutter build appbundle --release --no-pub --target lib/main.dart`.

## 수정 내용

1. 보상형 광고 SDK 포트의 로딩 제한을 **30초 → 60초**, 상위 서비스의 제한을 **45초 → 75초**로 조정했다. 31초·55초 후 성공한 광고가 실제 SDK 콜백 경로를 통해 보상으로 기록되고, 두 번째 보상 후 아홀로틀 소유권이 저장되는 회귀 테스트를 추가했다. 타임아웃 이후 늦은 응답 폐기, 재시도, 동의 변경 보호는 유지했다.
2. 부팅·업데이트 알림 수신기의 저장소 읽기, 알람 복원, 알림 이미지 생성을 메인 스레드에서 분리했다. `goAsync()`의 종료를 성공·예외 모두에서 보장한다. 앱에서 예약·취소·빠른 입력 알림을 변경하는 작업도 같은 전용 큐에서 실행하여 이전 복원이 새 취소를 덮어쓰는 경쟁을 방지했다. Flutter 콜백은 메인 스레드로 돌려준다.
3. 구름 러그 추가에 따른 소품 개수 `5 de 19 → 5 de 20`을 화면 비교 기준에 반영했다. 예산 화면 테스트는 미치 아틀라스 디코딩을 기다린 뒤 비교하도록 안정화했다. 변경 픽셀 영역은 기존 검사에서 확인한 개수 및 미치 이미지 영역에 한정된다.
4. 광고 release 활성 방식에 대한 `pubspec.yaml` 설명을 현재 코드와 일치시켰다. 광고 네트워크 SDK 버전 및 콘솔 설정은 변경하지 않았다.

## ANR 추가 진단

이전 검사에서는 알림 수신기 이름만 확인했지만, 이번에는 Android bugreport에서 누락됐던 상세 스택을 확보했다.

- 메인 스레드: `FlutterJNI.onSurfaceCreated`에서 화면 렌더링 시작을 기다림.
- Flutter raster 스레드: 에뮬레이터 `libEGL_emulation.so / qemu_pipe_read / glGetUniformLocation_enc`에서 응답 대기.
- 이전 quick-entry 수신기는 약 40ms, fixed-reminder 수신기는 약 1ms에 완료되어 있었다. seasonal 수신기는 메인 렌더링 대기에 밀린 상황이다.
- 따라서 이 기록을 알림 복원 함수 자체의 확정 버그로 해석하지 않는다. 에뮬레이터 그래픽 경로의 지연이 확인됐으며 알림 비동기화는 별도의 시작 부담·메인 스레드 차단을 줄이는 보강이다.
- 검사 중 에뮬레이터의 설치 응답도 지연되어 해당 Sobrita 테스트 에뮬레이터를 데이터 삭제 없이 재시작했다. 다른 에뮬레이터와 연결된 실제 휴대전화는 변경하지 않았다.

[당시 상세 스택](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/prior-anr-detail.txt), [Android 저장 ANR 기록](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/dropbox-anr.txt).

## 검증 결과

| 검사 | 결과 |
|---|---|
| 전체 Flutter 테스트 | **1,240 통과 / 3 건너뜀 / 실패 0** |
| 제품·테스트 정적 분석 (`flutter analyze --no-pub lib test`) | **No issues found** |
| Android JVM 단위 테스트 | **14 통과** |
| Android 기기 테스트 | **10 통과**: 실제 Unity/Liftoff 동의 API 3, Meta 시작 동의 4, 비동기 알림 3 |
| AAB 릴리스 빌드 | 성공, 136.4초 |
| Google bundletool 구조 검증 | 통과 |
| JAR 서명 검증 | `jar verified`; release 업로드 인증서 일치 |
| 릴리스 매니페스트 | `debuggable=false`, 버전 코드 32 |
| 에셋 포함 | 아홀로틀 애니메이션 6종·구름 러그가 원본과 바이트 일치, Android 위젯 이미지 4장 포함 |
| 네이티브 라이브러리 | 64비트 ELF의 16KB 정렬 확인, AAB `PAGE_ALIGNMENT_16K` |
| AAB에서 추출한 릴리스 APK 업데이트 설치 | 성공 |
| 완전 종료 후 실행 3회 | **1,955 / 1,815 / 2,412ms**, 모두 정상 시작 |
| 업데이트 수신기 처리 | **10 / 1 / 31ms**, 모두 종료 |
| 실제 에뮬레이터 재부팅 후 시작 | **1,533ms**, 아홀로틀·구름 러그 유지 |
| 재부팅 수신기 처리 | **3 / 2 / 0ms**, 모두 종료 |
| 릴리스 런타임 로그 | 검사 구간 앱 ANR·충돌·Flutter 미처리 오류 없음 |

테스트 방식: 최종 AAB에서 bundletool로 만든 릴리스 APK를 기존 에뮬레이터 앱에 업데이트 설치했다. 기존 테스트 설치의 데이터 유지를 위해 **검사용 APK에만 debug 인증서**를 사용했고, 전달 AAB는 **release 업로드 인증서**로 서명되어 있다. 아홀로틀·러그를 소유·선택한 이전 QA 데이터를 비어 있던 기본 저장 키에 복사해 화면과 업데이트/재부팅 유지 여부를 확인했다. 가짜 광고 포트·QA 진입점은 릴리스 바이너리에 사용하지 않았다.

이번 기기 테스트는 새 광고 두 편을 실제 시청해 소유권을 획득하는 검사가 아니다. 네트워크 광고 표시의 기존 증거는 같은 날 [미디에이션 검사](/Users/jaewook/dev_app/sobra_app/output/mediation-verification/2026-11-17/REPORT.md)에 있고, 이번에는 실제 SDK 동의 API·광고 콜백 회귀·획득 저장·최종 릴리스 실행을 확인했다. 광고 fill은 네트워크 상황에 따라 달라질 수 있다.

## 근거

- [Flutter 전체 테스트](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/flutter-tests.log)
- [광고 회귀 테스트](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/rewarded-tests.log)
- [정적 분석](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/flutter-analyze.log)
- [Android 기기 테스트](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/android-instrumentation.log)
- [빌드 로그](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/aab-build.log)
- [에셋·ELF·체크섬 검사](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/artifact-check.json)
- [재부팅 후 화면](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/release-after-reboot.png)
- [재부팅 후 ANR 상태](/Users/jaewook/dev_app/sobra_app/output/aab-release-20261117/release-reboot-lastanr.txt)

기존 작업 트리에 있던 저축 목표·개인정보 관련 변경도 이 AAB에 포함되어 있다. 전체 테스트는 이 상태의 소스로 실행했다. `native_exit` Liftoff 매핑과 Play Console 업로드·배포는 별도다.
