# 08 · 용어와 명령어 사전

[명령어 22개 · 이름을 눌러 실습 위치로 이동](commands.md)

[처음부터 읽는 기초 6단계](00-basics.md) · [포트와 연결](00-basics.md#s0-4) · [수치와 단위](00-basics.md#s0-6)

## 장애를 읽는 말

| 용어 | 한 문장으로 설명하기 |
|---|---|
| OS · Operating System | 운영체제는 실행할 작업에 CPU 시간과 메모리 등 자원을 배분한다. |
| CPU · Central Processing Unit | 중앙처리장치는 프로그램 명령을 수행한다. 코어는 독립적으로 명령을 실행하는 처리 단위다. |
| PID / TID · Process / Thread ID | 실행 중인 프로세스와 개별 스레드를 구분하는 번호다. |
| Stack / Heap | 스택은 함수 호출과 지역 실행 상태를 관리한다. 힙은 실행 중 동적 할당에 쓰이는 공간이다. |
| 가상 메모리 / RSS · Resident Set Size | 프로그램이 보는 주소 공간 중 물리 메모리에 올라온 부분을 RSS로 관찰한다. 공유 부분도 포함될 수 있다. |
| KiB / MiB / MB | 1 KiB는 1024바이트, 1 MiB는 1024 KiB다. 1 MB는 십진 기준 100만 바이트다. 앱 표기는 원문대로 남긴다. |
| OOM · Out of Memory | 메모리가 부족한 상황이다. 이번 과제의 OOM 분류에는 앱이 정한 한도 초과도 포함된다. |
| MemoryGuard / Watchdog | 메모리 보호 기능과 상태 감시 기능이다. 어느 쪽이 개입했는지 종료 직전 기록을 본다. |
| SIGTERM / SIGKILL | 종료 요청 신호와 강제 종료 신호다. 후자는 잡거나 무시할 수 없다. 실제 신호는 근거가 있을 때만 쓴다. [신호 매뉴얼](https://man7.org/linux/man-pages/man7/signal.7.html) |
| Latency / Throughput | 한 요청의 응답까지 걸리는 시간과 단위 시간당 처리량이다. CPU 사용률과 따로 측정한다. |
| Deadlock / Starvation | 교착은 서로의 자원을 기다려 진행할 수 없는 상태다. 기아는 다른 작업이 계속 선택돼 특정 작업이 오래 밀리는 현상이다. |
| Workaround / Root Cause | 임시 회피책은 증상이나 영향을 줄인다. 근본 원인은 장애를 발생시킨 조건이나 결함이다. |

## 명령을 목적별로 찾기

| 하고 싶은 일 | 찾아갈 명령과 해석 |
|---|---|
| 사용자와 실행 파일 확인 | [준비](01-setup.md) · `id` 신원, `uname` 시스템, `pwd` 절대 경로, `ls` 파일 목록, `chmod` 권한 변경 |
| 실행 조건 설정 | [환경](01-setup.md) · `export` 변수 전달, `mkdir` 폴더 생성, `test` 검사, `echo` 출력, `ss` 소켓 조회 |
| 관제 시작과 대상 찾기 | [관찰](02-observe.md) · `head` 앞부분, `bash` 셸 실행, `date` 시각, `ps` 상태, `grep` 검색 |
| 실시간 변화 | [CPU](04-cpu.md) · `top`의 대상 행과 여러 갱신 시점을 비교한다. |
| 대기 상태 | [교착](05-lock.md) · `ps -L`과 `top -H`로 스레드를 구분한다. |

**옵션은 명령과 묶어 기억한다.** `mkdir -p`는 상위 경로 생성, `ps -p`는 PID 선택이다. `head -n`은 줄 수, `top -n`은 반복 횟수다.

---

[이전](07-record.md) · [목차](README.md) · [사전](08-words.md) · [기록지](07-record.md) · [다음](09-quiz.md)
