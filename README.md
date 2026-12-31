# B4-2 · 컴퓨터가 갑자기 느려지거나 멈췄을 때 원인 찾아 고치기

**[공부자료 전체 목차](study/README.md)** · [실습 기록지와 이슈 양식](study/07-record.md) · [복습 14문제](study/09-quiz.md) · [발표 연습](study/10-talk.md)

## B4-1을 마쳤다면

이전 관제 로그의 PID 옆에 적힌 CPU와 MEM은 시스템 전체 값입니다. 이번에는 대상 프로세스의 지표를 따로 수집해 종료 직전의 앱 로그와 비교합니다.

- [B4-1 관제 코드와 B4-2의 차이](study/monitor.md#s2-3) · [PID별 관제 실습](study/monitor.md#s2-4)
- [명령어 22개와 단계별 바로가기](study/commands.md)
- [가상 로그 3건으로 이슈 작성 연습](study/cases.md) · [보조 스크립트와 검증 범위](study/monitor.md#s2-5)

Linux에서 프로그램이 종료되거나 멈췄을 때, 같은 프로세스의 관제 수치와 실행 로그를 시간순으로 연결해 원인을 설명하는 연습입니다.

## 처음 공부할 때

1. [실행 환경과 환경변수 준비](study/01-setup.md)
2. [프로세스 찾기와 관제 자료 수집](study/02-observe.md)
3. [메모리 누수와 MemoryGuard](study/03-memory.md)
4. [CPU 과점유와 Watchdog](study/04-cpu.md)
5. [교착상태와 스레드별 대기 분석](study/05-lock.md)
6. [보너스 · 스케줄링 알고리즘 추론](study/06-schedule.md)

막히는 표현은 [용어·명령어 사전](study/08-words.md)에서 찾아보세요. 오프라인에서는 [통합 HTML](study/B4-2.html)을 다운로드해 브라우저로 열면 됩니다.

> 교재의 수치와 로그는 연습용 예시입니다. 실제 실습 결과는 각 장애의 설정 변경 전후로 나누어 기록하세요.
