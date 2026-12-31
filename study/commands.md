# 명령어를 누르면 해당 STEP으로 이동합니다

[옵션과 기호 사전](symbols.md) · [공부방](README.md) · [OS 용어](08-words.md) · [관제 코드](monitor.md#s2-5)

영어는 일반 단어의 뜻과 기능을 기억하는 표현을 함께 적었다. 대문자와 소문자는 구분한다.

| 명령 | 영어 뜻과 핵심 동작 |
|---|---|
| [`id`](01-setup.md#s1-1) | identity · 신원과 사용자 번호를 조회한다. |
| [`uname`](01-setup.md#s1-1) | Unix name · 커널과 머신 정보를 조회한다. |
| [`pwd`](01-setup.md#s1-1) | print working directory · 현재 작업 폴더의 절대 경로를 출력한다. |
| [`ls`](01-setup.md#s1-1) | list · 폴더 항목과 권한을 나열한다. |
| [`chmod`](01-setup.md#s1-2) | change mode · 파일의 접근 권한을 바꾼다. |
| [`export`](01-setup.md#s1-3) | 내보내다 · 자식 프로세스에 변수를 전달한다. |
| [`mkdir`](01-setup.md#s1-3) | make directory · 지정한 폴더를 만든다. |
| [`test`](01-setup.md#s1-4) | 검사하다 · 권한 등 조건의 참과 거짓을 종료 상태로 돌려준다. |
| [`echo`](01-setup.md#s1-4) | 되돌려 말하다 · 인자로 받은 확인 문구를 출력한다. |
| [`ss`](01-setup.md#s1-4) | socket statistics · 소켓과 수신 포트를 조회한다. |
| [`head`](monitor.md#s2-4) | 머리 · 파일 앞부분을 출력한다. |
| [`bash`](monitor.md#s2-4) | Bourne Again Shell · 파일 안의 셸 명령을 실행한다. |
| [`date`](01-setup.md#s1-4) | 날짜 · 수집 시각을 출력한다. |
| [`ps`](02-observe.md#s2-1) | process status · 현재 프로세스 상태를 한 번 조회한다. |
| [`grep`](02-observe.md#s2-1) | global regular expression print · 패턴에 맞는 행을 골라 출력한다. |
| [`top`](02-observe.md#s2-2) | 상위 작업 · 갱신 구간의 작업별 CPU 등을 반복 표시한다. |
| [`set`](monitor.md#s2-4) | 설정하다 · 셸이 덮어쓰기를 처리하는 방식을 정한다. |
| [`tail`](monitor.md#s2-4) | 꼬리 · 파일 마지막 줄부터 최신 기록을 확인한다. |
| [`read`](script.md#s2-8) | 읽다 · 입력 행의 각 값을 셸 변수에 나눠 담는다. |
| [`printf`](script.md#s2-9) | print formatted · 지정한 형식으로 값들을 출력한다. |
| [`sleep`](script.md#s2-9) | 쉬다 · 다음 표본 전에 일정 시간 기다린다. |
| [`exit`](script.md#s2-6) | 나가다 · 상태 코드를 남기며 스크립트를 끝낸다. |

## 같은 철자, 다른 역할

- **-o** · ps는 출력 열을 정한다. B4-1의 pgrep은 가장 오래된 대상을 선택한다.
- **-H** · top은 스레드를 표시한다. ss는 머리글을 생략한다.
- **-u** · id는 사용자 번호를 출력한다. pgrep은 지정 계정의 프로세스를 고른다.

[이전 · 용어](08-words.md) · [목차](README.md) · [다음 · 복습](09-quiz.md)
