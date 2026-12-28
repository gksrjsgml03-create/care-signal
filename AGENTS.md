# 돌봄 시그널 작업 지침

- 사용자 대부분은 개발을 처음 접하는 사회복지학부 학생이다. 한국어로 목적과 다음 행동을 설명하고, 명령어에는 실행할 폴더와 성공 기준을 붙인다. 비밀번호, 인증번호, 개인 토큰 입력은 사용자의 공식 로그인 화면에서만 진행한다.
- 첫 작업에서 README.md, docs/HANDOVER.md, docs/START.md, docs/TEAM.md와 git status를 확인한다. 사용자 변경을 보존한다. 설치를 돕는 경우 먼저 도구와 기기 상태를 확인한다. Windows에서 영문 경로를 권장한다.
- 기본 개발 대상은 `care-signal/mobile`의 Flutter 앱이다. 부모 폴더의 JS/HTML은 별도 구형 시연판이다. 요청 범위에 해당하는 버전만 변경한다. mobile/README.md에 명령이 있다.
- lib/main.dart의 Dashboard와 Screen은 화면을 관리한다. 첫 네 Screen 순서가 하단 탭과 연결된다. lib/session.dart의 CareSession은 메모리 상태를 관리한다. 첫 문항만 복수 선택이다. 마지막 문항의 인덱스가 services 추천을 정한다. selected 우선, 마지막 선택 변경 시 초기화, sample과 clear 동작을 보존한다. 배열 순서를 바꾸면 UI의 고정 인덱스와 테스트를 검토한다.
- 시연용 앱이다. AI 문장 생성은 로컬 규칙이고 담당자 연계는 예시다. 실명, 상담 원문, 연락처, 키, 기기 식별자, 개인 경로를 테스트·로그·문서·커밋에 남기지 않는다. 실제 전송, 저장, 기관 연결, 자격 판정 기능은 별도 요구와 검토 없이 추가하지 않는다.
- 변경 후 mobile에서 `flutter pub get`, `flutter analyze`, `dart --enable-asserts test/session_check.dart`, `flutter test`를 실행한다. 관련 동작이 바뀌면 회귀 테스트를 추가한다. Android 빌드 변경 시 `flutter build apk --debug`도 확인한다. 웹판 작업은 해당 README를 따른다.
- 완료 시 변경 파일, 검사 결과와 미확인 사항, 학생이 직접 눌러 볼 순서를 설명한다. 주요 변경은 docs/HANDOVER.md에 반영한다. 커밋·푸시·배포는 요청 범위를 확인하고 진행한다. 올리기 전 staged diff와 작성자 개인정보를 점검한다. 서명 키, 빌드 결과물, 사용자별 설정을 커밋하지 않는다.
