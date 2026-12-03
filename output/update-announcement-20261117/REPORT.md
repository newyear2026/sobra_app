# Sobrita 1.0.20 — 다국어 2페이지 업데이트 안내

## 결과

- 1페이지: 한 목표에 여러 물건 추가, 순서 지정, 구매 내역·잔액 안내.
- 2페이지: 아홀로틀·구름 러그. 각각 보상형 광고 2회 후 영구 획득 안내.
- 한국어·영어·스페인어·포르투갈어·일본어·독일어·프랑스어 지원. 국가가 아니라 앱에서 선택한 언어를 사용한다.
- 공통 그림에는 글씨가 없다. 그림 속 목표 제목·상품명까지 Flutter 번역 문자열로 표시한다.
- 가로 스와이프, 다음·확인, 페이지 점, 닫기 지원. 짧은 화면·큰 글씨에서는 본문을 세로로 스크롤한다.
- 기존 업데이트 후 버전당 1회 표시 규칙을 유지한다. 신규 설치에는 표시하지 않는다.
- 설정 > 새로운 소식 > 이미지로 보기에서 같은 안내를 다시 열 수 있다.
- 화면 읽기에서 다음·확인 버튼이 대화상자 전체와 합쳐지지 않도록 독립된 버튼 영역과 단일 레이블을 제공한다.

## 시안과 제작

- 7개 언어 비교: `design/update/1.0.20/gallery.html`.
- 실제 제품 위젯을 Flutter에서 렌더링한 이미지: `design/update/1.0.20/preview-*.png`.
- 내장 이미지 생성 도구로 그림 2장 제작. 원본, 프롬프트, 재생성 명령은 `design/update/1.0.20/README.md`.
- 최종 APK의 기기 화면: `device-tour-final-1.png`, `device-tour-final-2.png`.

## 배포 파일

- 파일: `sobrita-1.0.20+33-release.aab`
- 버전: **1.0.20+33**, 패키지 `com.sobra.app.sobra_app`, debuggable=false.
- 크기: 125,958,302 bytes.
- SHA-256: `966761fe6be12c6d0166a10c5b9bf5b8bb55925768c1081287076556ee81cc65`.
- 기존 1.0.19+32와 같은 release 업로드 인증서: `99:A6:25:AB:FA:34:81:F7:94:96:3D:26:5F:DF:1B:48:60:D6:58:58:8C:85:D4:D3:B8:EA:60:5C:C0:EF:F4:86`.
- bundletool 구조 검사, JAR 서명 검사 통과. 그림 2장·아홀로틀 애니메이션 6종·구름 러그가 소스와 바이트 단위로 일치한다.
- 이전 1.0.19+32 AAB에는 이 안내가 없으므로 새 파일을 사용해야 한다.
- Play Console 업로드·배포는 하지 않았다. `native_exit` 콘솔 설정은 사용자가 진행하기로 한 범위 그대로다.

## 검증

- 전체 Flutter 테스트: **1,258 통과 / 3 건너뜀 / 0 실패** (`flutter-tests.log`).
- 이후 접근성 수정 포함 안내·번역·기존 공지 회귀 테스트: **71 통과 / 0 실패** (`final-focused-tests.log`).
- 마지막 변경 후 7개 언어 이미지 비교: **7 통과** (`preview-golden-verification.log`).
- `320×568`, 글씨 크기 100%·200%에서 7개 언어 양 페이지, 본문 스크롤·닫기·다음 버튼 검증.
- 정적 분석: No issues found (`flutter-analyze.log`).
- AAB에서 추출한 릴리스 APK를 `Sobra_Fresh_Test`에 업데이트 설치. 테스트 설치 데이터 유지를 위해 **검증용 APK에만 debug 인증서**를 사용했으며, 전달 AAB는 release 키로 서명했다.
- 1.0.19 → 1.0.20 업데이트 시 안내 표시 확인. 최종 APK에서 설정으로 다시 열기, 다음으로 2페이지 이동, 독립된 접근성 버튼 레이블 확인.
- 재부팅 후 시작 2,748ms, 안내 확인 후 다시 완전 종료·실행 1,538ms. 두 경우 모두 안내가 반복되지 않고 홈으로 진입했다. 확인 버튼이 공지 내역으로 돌아오는 것도 검증했다.

## 시작 지연 관찰

반복 설치·재실행 도중 에뮬레이터에서 시작 지연을 관찰했다. 기록상 최초 화면 표시 37.3초, `am start -W` 시간 초과가 있었고 당시 `dumpsys activity lastanr`는 새 ANR이 없다고 보고했다. 에뮬레이터를 완전히 종료하고 같은 데이터로 다시 시작한 뒤에는 2.748초에 정상 실행됐다. 이번 검사만으로 지연의 원인을 단정하거나 완전히 해결했다고 주장하지 않는다. 관련 로그를 보존했으며 실제 기기의 배포 전 시작 확인은 별도다.

## 주요 코드

- `lib/widgets/release_highlights_dialog.dart`
- `lib/widgets/release_announcement.dart`
- `lib/data/release_notes.dart`
- `lib/screens/release_notes_screen.dart`
- `lib/l10n/app_*.arb`, generated localizations
- `test/release_highlights_test.dart`
- `tool/preview_release_highlights_test.dart`

최근 5개 버전 유지 규칙에 따라 1.0.15의 오래된 공지와 번역 키를 제거하고 1.0.20 공지를 추가했다. 기존 계절 선물·세일 공지 흐름은 유지했다.
