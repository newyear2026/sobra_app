# Pixel 3 실제 쇼핑몰 가격 가져오기 검증

2026-11-17, 멕시코시티 시간 약 10:08–10:16. **실제 상품 링크 3개 모두 가격 가져오기와 목표 저장에 성공했습니다.**

[실제 화면 비교](gallery.html) · [검증 값](validation.json) · [복원 확인](restoration.json)

| 쇼핑몰 | 상품 | 페이지 판매가격 | 앱 입력값 | 결과 |
|---|---|---:|---:|---|
| Amazon México | adidas 60s 4.0, 검정 24.5cm | MX$1,349.00 | MX$1,349 | 일치 |
| Mercado Libre | iPhone 15 128 GB, Azul | MX$16,254.54 | MX$16,254.54 | 일치 |
| Walmart México | AirPods 4, blancos | MX$3,399.00 | MX$3,399 | 일치 |

## 실제 실행

- Pixel_3 / `emulator-5556`, Android 16 / API 36, 1080×2160, 440 dpi. Android System WebView **157.0.8103.50**.
- 본 앱의 실제 목표 화면, `GoalItemEditor`, `GoalProductBrowserScreen`, 가격 추출 코드, 저장소를 사용했습니다. 테스트용 상품 응답이나 가짜 가져오기 함수는 주입하지 않았습니다.
- 별도 debug 진입점 `tool/preview_goal_items.dart`로 `sobra.liveImportQa.20261117.` 접두사의 환경을 만들었습니다. 기본 가계부와 분리하며 광고·결제 초기화를 생략합니다. 입력과 스크롤은 Android 네이티브 입력, 이미지는 Android 화면 캡처입니다. VM 확장은 상태와 위젯 위치를 읽는 데만 사용했습니다.
- 각 상품 페이지의 현재 판매가격을 화면으로 확인한 다음 **상품 정보 읽기**를 눌렀습니다. 읽어 온 가격을 수동 수정하지 않고 저장했습니다.
- Amazon은 월 할부금 136.92 대신 판매가 1,349를, Mercado Libre는 다른 색상 16,330·보상판매 최대 15,000·월 할부금 1,354.55 대신 선택 상품의 판매가 16,254.54를 가져왔습니다.
- 세 물건의 합계는 **MX$21,002.54**이며 링크·상품명·사진 URL·쇼핑몰명이 저장됐습니다. 상품 사진도 목표 목록/입력 화면에서 확인했습니다.
- 앱 강제 종료 후 재실행해 목표와 세 물건 전체 데이터가 동일함을 확인했습니다.
- 가져오기와 저장만으로 지출이 생기지 않았습니다. 오늘 생활비 500 / 주기 예산 3,000 / 예상 현금 5,000 MXN은 그대로였습니다.
- 기존 기본 접두사 `flutter.`의 설정 8개를 XML 요소 값 기준으로 비교해 변경이 없었습니다. 원래 설치 APK를 SHA-256으로 확인해 복원했고, 키보드 설정도 원래 값으로 되돌렸습니다.
- `flutter test test/goal_product_import_test.dart test/goal_items_test.dart`: **28개 통과**. QA 진입점 정적 분석: 문제 없음.

## 테스트 중 관찰

- 새 debug APK의 첫 실행에서 `Application does not have a focused window` 응답 지연 안내가 한 번 나타났습니다. 대기 후 앱이 정상 진입했고, 이후 QA 재실행에서는 새 ANR이 발생하지 않았습니다. 초기 실행 시간이나 실기기 성능을 보증하는 테스트는 아닙니다.
- 처음 Mercado Libre의 긴 주소를 ADB로 입력할 때 끝부분이 누락됐습니다. 이때 존재하지 않는 페이지가 표시됐고, 앱은 상품 정보를 확인하지 못했다는 안내와 직접 입력 복귀를 제공했습니다. 이것은 해당 쇼핑몰의 가격 추출 실패로 집계하지 않았습니다. QA 도구에 짧은 단위 입력과 입력값 완전 일치 검증을 추가하고, 올바른 상품 ID 링크로 다시 실행해 성공했습니다.
- 이번 세 유효 상품에서는 보안 확인 화면이 나타나지 않았습니다. CAPTCHA 완료 이후 흐름은 이번 검사 범위에 포함하지 않습니다.
- 가격은 당시 선택 옵션의 페이지 표시값입니다. 모든 상품·옵션·단축 링크, 배송비·쿠폰·결제 최종액, 실제 결제, 실물 Pixel 3은 검사하지 않았습니다. 저장 가격은 자동 갱신되지 않습니다.
- 앱의 상품 가격 추출 로직은 이번 검증에서 수정할 필요가 없었습니다. QA 도구와 기록만 보완했습니다.

## 상품 주소와 증거

- [Amazon 상품](https://www.amazon.com.mx/dp/B0DHZVB27Q): [판매가](04-amazon-sale-price.png), [가져오기](06-amazon-import-settled.png), [저장 상태](07-goal-saved.json).
- [Mercado Libre 상품](https://www.mercadolibre.com.mx/p/MLM1027172667): [판매가](15-mercado-main-price.png), [가져오기](16-mercado-imported.png). 쇼핑몰에서 상품 이름이 포함된 정식 주소로 이동했고 그 주소를 저장했습니다.
- [Walmart 상품](https://www.walmart.com.mx/ip/airpods-4/00019594968846): [판매가](18-walmart-sale-price.png), [가져오기](19-walmart-imported.png).
- [세 물건이 저장된 목표](20-three-shop-goal.png), [전체 저장 데이터](20-three-shop-goal.json), [재실행 데이터](21-after-restart.json).
- `00`, `08`–`10` 캡처는 탐색/불완전한 초기 입력/로딩 진단 기록입니다. 최종 성공 증거는 위 링크를 사용합니다.
