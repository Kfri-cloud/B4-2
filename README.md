# B4-2 · 컴퓨터가 갑자기 느려지거나 멈췄을 때 원인 찾아 고치기

**[공부자료 전체 목차](study/README.md)** · [실습 기록지와 이슈 양식](study/07-record.md) · [복습 10문제](study/09-quiz.md) · [발표 연습](study/10-talk.md)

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
