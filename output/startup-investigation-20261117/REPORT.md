# 시작 지연 및 AAB 미디에이션 재검증 — 2026-11-17

## 결론

- 현재 제공된 **1.0.20+33 AAB에 Unity Ads와 Liftoff Monetize SDK 및 AdMob 어댑터가 모두 포함**되어 있다. 최종 AAB에서 만든 앱에서도 두 어댑터의 `ready` 상태를 확인했다.
- 기존 37.3초 지연은 이번 반복 검사에서 재현되지 않았다. 이전 별도 ANR의 상세 스택은 Flutter 화면 생성이 에뮬레이터 OpenGL 응답을 기다리는 상태였다. **에뮬레이터 그래픽 경로가 유력하나, 스택이 없는 37.3초 사례의 단일 원인까지 확정한 것은 아니다.**
- 기존 그래픽 설정에서 일반 실행 9회와 업데이트 설치 직후 3회가 모두 정상 종료됐다. 첫 화면 표시 시간은 0.969–1.935초였다.
- 소프트웨어 그래픽 모드는 더 느렸으므로 원래 auto/host 설정으로 복원했다. 데이터 초기화는 하지 않았다.
- 재현된 앱 시작 결함이 없어 **출시 코드와 기존 AAB는 변경하지 않았다.** 진단 테스트 소스만 이 증거 폴더에 보관했다. 새 AAB 생성·Play 업로드는 하지 않았다.

## 측정 조건 및 결과

- 대상: `Sobra_Fresh_Test`, `emulator-5554`, Android API 36, arm64.
- 다른 에뮬레이터와 실제 연결 기기는 조작하지 않았다.
- 각 앱 시작은 force-stop 후 실행. AAB에서 추출한 release APK를 사용했다. 기존 QA 데이터 유지를 위해 APK 서명만 debug 키로 바꿨으며, 원본 AAB는 정식 release 키 서명 그대로다.
- 시간은 `am start -W`의 Android `TotalTime`으로, **첫 표시까지의 시간**이다. 모든 초기화·네트워크 완료까지의 시간을 뜻하지 않는다. 최종 화면 진입은 별도 UI 덤프와 스크린샷으로 확인했다.
- 소프트웨어 그래픽 첫 실행은 OS 부팅 직후이므로 안정화 후 반복 실행과 구분했다. 7.241초를 넘긴 첫 표본에서 진단 스크립트가 중단되었고, 후속 6회는 별도 표본이다.

| 조건 | 횟수 | 범위 | 중앙값 |
|---|---:|---:|---:|
| 기존 그래픽, 앱 완전 종료 후 실행 | 6 | 0.969–1.498초 | 1.069초 |
| 동일 APK 업데이트 설치 직후 | 3 | 1.562–1.935초 | 1.723초 |
| 소프트웨어 그래픽, 에뮬레이터 부팅 직후 | 1 | 7.241–7.241초 | 7.241초 |
| 소프트웨어 그래픽, 부팅 안정화 후 | 6 | 2.412–3.011초 | 2.546초 |
| 기존 그래픽 복원 + 최종 배포본 복원 | 3 | 1.035–1.388초 | 1.039초 |

근거: 각 `*-results.json`, `*-launch.txt`, `*-logcat.txt`; 실행 스크립트 `startup_probe.py`.

## 원인 구분

### 이전 상세 스택

`../aab-release-20261117/prior-anr-detail.txt`의 13:42 사례에서:

- main: `FlutterJNI.nativeSurfaceCreated` → Flutter surface 생성 완료 대기.
- raster: `qemu_pipe_read` → `QemuPipeStream::commitBufferAndReadFully` → `glGetUniformLocation_enc`.
- 당시 알림 작업 자체는 별도 worker에서 빠르게 완료됐다.

이는 해당 사례의 에뮬레이터 그래픽 응답 대기 증거다. 이후 업데이트 안내 테스트의 37.313초 사례에는 동일 시점 스택이 없으므로 같은 원인이라고 단정하지 않는다.

1.0.19+32와 1.0.20+33의 `libflutter.so`와 주요 native DEX 해시가 동일하다 (`engine-comparison.json`). 업데이트 안내 변경으로 Flutter 엔진 또는 native 광고 SDK가 교체되지는 않았다.

### 광고 초기화

소스상 명시적인 MobileAds 초기화는 준비된 Flutter 앱의 post-frame 단계에 시작한다. 최종 복원 로그에서는 첫 표시 이후 Google / Unity / Liftoff 모두 준비된다. 이 사실은 모든 native provider가 첫 프레임 전에 아무 일도 하지 않는다는 뜻은 아니지만, 관측된 긴 그래픽 대기를 광고 SDK 초기화로 단정할 근거는 없다.

최종 복원 첫 실행 (`host-restored-logcat.txt`):

- 15:47:56.161: 첫 화면 표시, 1.388초.
- 15:47:59.172: Google ready 0.01초, Liftoff ready 0.15초, Unity ready 1.34초.

### 시작 로고 독립 측정

Android 네이티브 로고는 20프레임, 1,585개 path, 126,993개 사각형 subpath의 2,099,906바이트 AnimatedVectorDrawable이다. 별도 진단용 debug 빌드에서 Flutter Activity나 광고 초기화를 실행하지 않고 동일 리소스의 inflate/첫 software Canvas draw를 측정했다.

| 리소스 | 읽기 | 첫 그리기 |
|---|---:|---:|
| 기존 animated vector | 377.85ms | 27.72ms |
| 기존 정지 PNG | 4.90ms | 9.16ms |

벡터 리소스 비용은 약 0.41초다. 단일 샘플이며 실제 시스템 splash 하드웨어 렌더링 전체 비용을 재현한 벤치마크는 아니다. 최적화 여지는 있지만, 이 측정만으로 37초 지연의 원인이라고 판단하거나 승인된 애니메이션을 정지 이미지로 바꾸지는 않았다.

근거: `splash-complexity.json`, `artwork-benchmark-debug.txt`, `artwork-times.txt`, `StartupArtworkDiagnostic.kt`.

최초 진단 도구를 R8 최적화된 release APK에 직접 연결한 시도는 Kotlin 테스트 의존성 이름 불일치로 실패했다 (`NoClassDefFoundError: kotlin.jvm.internal.Intrinsics`). 이는 계측 도구 호환성 문제이며 일반 앱 실행에서 발생한 오류가 아니다. 동일 리소스의 debug 빌드에서 계측 1개가 통과했고, 측정 후 원래 release APK를 복원했다. 진단 소스는 출시 소스 트리에 남기지 않았다.

## 미디에이션 포함 검증

AAB DEX의 실제 class definition을 검사했다 (`mediation-in-aab.json`):

- `com.google.ads.mediation.unity.UnityMediationAdapter`
- `com.unity3d.ads.UnityAds`
- `com.google.ads.mediation.vungle.VungleMediationAdapter`
- `com.vungle.ads.VungleAds`

현재 의존성:

| 네트워크 | Flutter 플러그인 | Android 어댑터 | SDK |
|---|---|---|---|
| Unity Ads | gma_mediation_unity 1.12.0 | 4.21.0.0 | 4.20.1 |
| Liftoff Monetize | gma_mediation_liftoffmonetize 1.5.7 | 7.7.9.0 | 7.7.9 |

`ready`는 초기화 완료 증거다. 개별 요청의 입찰/광고 재고/수익 발생을 보장하지 않는다. 사용자가 직접 처리하기로 한 **native_exit 콘솔 매핑은 별도**이며, 이번 작업에서 변경하지 않았다. 광고 클릭·실제 광고 시청 검사는 이번 시작 검사에 포함하지 않았다.

## 검증

- startup / AdMob consent / rewarded port Flutter 테스트 **34개 통과** (`startup-ad-tests.log`).
- 독립 시작 로고 Android 계측 **1개 통과**. 진단 build/test 결과는 별도 로그.
- 최종 release 복원 실행 3회 **1.388초 / 1.039초 / 1.035초**.
- 최종 복원 실행 구간 로그에서 앱 fatal exception / ANR 없음. 최초 계측 도구 실패 기록과 일반 앱 실행을 구분했다.
- 최종 `lastanr`, UI 및 화면: `final-lastanr.txt`, `final-ui.xml`, `final-screen.png`.
- 실제 기기에서의 시작 성능 및 간헐 지연 완전 해소는 이번 에뮬레이터 반복 검사만으로 보장하지 않는다.

## 사용 가능한 AAB

`../update-announcement-20261117/sobrita-1.0.20+33-release.aab`

- Version: **1.0.20+33**
- Bytes: **125,958,302**
- SHA-256: `966761fe6be12c6d0166a10c5b9bf5b8bb55925768c1081287076556ee81cc65`
- 원본 release 서명 유지. 이번 검사 중 변경되지 않음.

그래픽 모드 비교 참고: [Android 공식 에뮬레이터 가속 문서](https://developer.android.com/studio/run/emulator-acceleration). 이번 환경에서는 software보다 기존 host 경로가 빨랐다.
