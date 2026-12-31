# B4-2 · 컴퓨터가 갑자기 느려지거나 멈췄을 때 원인 찾아 고치기

**[공부자료 전체 목차](study/README.md)** · [실습 기록지와 이슈 양식](study/07-record.md) · [복습 14문제](study/09-quiz.md) · [발표 연습](study/10-talk.md)

[옵션과 기호 사전](study/symbols.md) · [재실습 요약](study/quick.md)

**이번 목표** · 프로그램이 느려지거나 멈췄을 때, 같은 실행에서 모은 수치와 기록으로 원인을 좁히고 설정을 바꾼 전후를 설명한다. 처음이라면 아래 여섯 단계는 입력 없이 읽고 풀 수 있다.

## STEP 0 · 첫 명령 전에 알아둘 것

[STEP 0-1 터미널과 셸 · 어디에 입력할까?](study/00-basics.md#s0-1)

[STEP 0-2 경로와 권한 · 파일이 있는데 왜 안 열릴까?](study/00-basics.md#s0-2)

[STEP 0-3 변수와 인자 · 입력한 한 줄은 누가 읽을까?](study/00-basics.md#s0-3)

[STEP 0-4 IP·TCP·포트 · 연결과 응답은 어떻게 다를까?](study/00-basics.md#s0-4)

[STEP 0-5 프로세스·스레드 · 살아 있으면 일하고 있을까?](study/00-basics.md#s0-5)

[STEP 0-6 CPU·메모리 · 숫자의 기준부터 읽기](study/00-basics.md#s0-6)

## 실행 준비

[STEP 1-1 계정·CPU 종류·현재 위치와 파일 확인](study/01-setup.md#s1-1)

[STEP 1-2 실행 권한과 경로·따옴표 읽기](study/01-setup.md#s1-2)

[STEP 1-3 환경변수 설정과 폴더 만들기](study/01-setup.md#s1-3)

[STEP 1-4 키·로그 권한과 포트 확인 후 앱 실행](study/01-setup.md#s1-4)

## 프로세스와 로그 관찰

[STEP 2-1 앱의 PID 찾기와 ps 출력 읽기](study/02-observe.md#s2-1)

[STEP 2-2 top으로 CPU 급등과 스레드 대기 비교](study/02-observe.md#s2-2)

[STEP 2-3 B4-1 관제와 대상 프로세스 구분](study/monitor.md#s2-3)

[STEP 2-4 관제 실행과 로그 저장 기호 읽기](study/monitor.md#s2-4)

[STEP 2-5 관제 출력과 모의 시험 결과 확인](study/monitor.md#s2-5)

## 관제 스크립트 한 줄씩 읽기

[STEP 2-6 스크립트 실행 인자와 숫자 검사](study/script.md#s2-6)

[STEP 2-7 반복문과 명령 치환으로 표본 수집](study/script.md#s2-7)

[STEP 2-8 한 행 분해와 PID 재사용 검사](study/script.md#s2-8)

[STEP 2-9 출력 형식과 반복 종료 조건 확인](study/script.md#s2-9)

## 장애 분석과 보너스

[STEP 3-1 메모리 증가와 보호 종료 확인](study/03-memory.md#s3-1)

[STEP 3-2 메모리 한도 변경 전후 로그 풀이](study/cases.md#s3-2)

[STEP 4-1 대상 CPU 급등과 Watchdog 확인](study/04-cpu.md#s4-1)

[STEP 4-2 CPU 평균과 순간 사용률 구분](study/cases.md#s4-2)

[STEP 5-1 PID 생존과 스레드 정체 확인](study/05-lock.md#s5-1)

[STEP 5-2 순환 대기 추론과 회피 실험](study/05-lock.md#s5-2)

[STEP 5-3 마지막 네 줄로 락 대기 관계 그리기](study/cases.md#s5-3)

[STEP 6-1 워커 순서로 스케줄링 추론](study/06-schedule.md#s6-1)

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
