# 09 · 자료를 덮고 푸는 10문제

답을 열기 전에 **판단과 근거를 한 문장씩** 말한다.

### 1. PID가 사라진 두 장애를 처음에 어떻게 나눌까?

<details>
<summary>정답과 이유</summary>

같은 회차에서 마지막 경고와 직전 지표를 대조한다. 메모리 증가와 MemoryGuard, CPU 급등과 Watchdog을 각각 짝짓는다.

</details>

### 2. RSS가 51200에서 81920 KiB로 늘었다. 얼마 증가했나?

<details>
<summary>정답과 이유</summary>

차이는 30720 KiB다. 1024로 나누면 30 MiB다. 두 점만으로 지속적인 누수까지 확정할 수 없다.

</details>

### 3. 앱이 SELF-TERMINATED를 남겼다. 커널이 죽인 걸까?

<details>
<summary>정답과 이유</summary>

그 문구는 앱의 자체 종료를 지지한다. 커널 개입은 시스템 기록 등 독립된 증거가 필요하다.

</details>

### 4. ps는 8%인데 top에는 96%가 찍혔다. 어느 쪽을 버릴까?

<details>
<summary>정답과 이유</summary>

둘 다 남긴다. 실행 기간 평균과 최근 구간 값이라 급등한 순간의 차이를 설명할 수 있다.

</details>

### 5. CPU 기준과 멀티스레드 옵션을 동시에 바꿨더니 종료가 사라졌다. 원인은?

<details>
<summary>정답과 이유</summary>

어느 변경 때문인지 분리할 수 없다. 한 조건을 고정하고 다른 하나만 바꾼 쌍을 다시 만든다.

</details>

### 6. PID가 남고 STAT가 Z다. 교착인가?

<details>
<summary>정답과 이유</summary>

이미 종료되어 부모의 상태 수거를 기다리는 좀비다. 실행 중인 스레드의 순환 대기 증거가 아니다.

</details>

### 7. A가 X를 쥐고 Y를 기다린다. B는 Y를 쥐고 작업 중이다. 무엇이 빠졌나?

<details>
<summary>정답과 이유</summary>

B도 A가 가진 X를 기다린다는 간선이 없다. B가 작업을 끝내 Y를 풀 수 있다면 단순 경합일 수 있다.

</details>

### 8. 교착의 네 조건을 말하고 하나를 깨 보자.

<details>
<summary>정답과 이유</summary>

상호 배제, 점유 대기, 비선점, 순환 대기다. 모두 같은 순서로 락을 얻도록 하면 역순 획득에 따른 순환을 막는다.

</details>

### 9. M1은 70초 종료, M2는 120초에 직접 중단했다. 차이는?

<details>
<summary>정답과 이유</summary>

최소 50초 더 생존했다. M2가 120초에 자체 종료했다고 쓰면 안 된다.

</details>

### 10. A, B, C, A 순으로 출력됐다. 확정 가능한 사실은?

<details>
<summary>정답과 이유</summary>

출력 순서와 각 진행률이다. 멀티코어 실행이나 대기도 섞일 수 있어 고정 시간 할당은 가설이다.

</details>

---

[이전](08-words.md) · [목차](README.md) · [사전](08-words.md) · [기록지](07-record.md) · [다음](10-talk.md)
