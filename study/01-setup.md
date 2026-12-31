# 01 · 실행 전에 실패 원인 줄이기

[목차](README.md) · [명령어 사전](commands.md) · [기록지](07-record.md)

[1-1 내 환경에서 어느 파일을 실행할까?](#s1-1)

[1-2 앱이 요구하는 값을 어떻게 넘길까?](#s1-2)

<a id="s1-1"></a>

## STEP 1-1. 내 환경에서 어느 파일을 실행할까?

**목표** · 부팅 조건에서 실패한 경우와 실행 중 발생한 장애를 구분한다.

> 바이너리는 특정 운영체제와 CPU에서 실행되도록 만든 파일이다. 원문 본문은 `agent-leak-app`, 데이터 설명은 `agent-app-leak` 순서로 쓴다. 실제 압축을 푼 뒤 보이는 이름을 기준으로 한다.

**실행 조건** · Linux Bash, 일반 사용자, 제공 ZIP을 풀어 둔 폴더. Windows PowerShell에 그대로 입력하지 않는다. 처음 한 번과 환경이 바뀔 때 확인한다.

### ① 계정과 CPU, 파일을 확인한다

현재 사용자 번호, CPU 종류, 작업 위치, 숨김 파일을 포함한 상세 목록을 순서대로 읽는다.

```bash
id -u
uname -m
pwd
ls -la
```

| 구성 | 의미 |
|---|---|
| `id -u` | identity(신원) 정보를 보여 준다. user 옵션으로 유효 사용자 번호만 출력한다. |
| `uname -m` | Unix name(시스템 이름 정보) 중 machine(기계 종류)을 출력한다. |
| `pwd` | print working directory. 작업 중인 디렉터리의 절대 경로를 출력한다. |
| `ls -la` | list. long 상세 형식과 all 숨김 항목 포함을 합친다. 첫 열은 종류와 권한이다. |

**예상 판독** · `1000`이면 일반 사용자 예다. `0`이면 중단하고 일반 계정으로 전환한다. `x86_64`는 x86 계열, `aarch64`는 arm64 계열 후보를 고른다. 실제 호환성은 배포 안내로 확인한다. `-rwxr-xr-x`의 첫 세 권한 `rwx`는 소유자가 읽고 쓰고 실행할 수 있다는 뜻이다.

### ② 실행할 경로를 지정한다

아래의 파일명은 원문 10쪽을 따른 예시다. 목록에 맞춰 **한 파일만** 지정한다. 두 번째 줄은 소유한 실습 파일에 실행 권한이 없을 때만 쓴다.

```bash
APP=./agent-app-leak-x86
chmod u+x "$APP"
```

| 구성 | 의미 |
|---|---|
| `APP=`, `./` | 현재 셸 변수에 값을 저장한다. 점은 현재 디렉터리, 슬래시는 경로 구분이다. 등호 양옆은 붙인다. |
| `chmod u+x` | change mode. user(소유자)에게 execute(실행) 권한만 더한다. 이후에도 유지된다. |
| `"$APP"` | 달러 기호로 변수 값을 꺼낸다. 큰따옴표로 공백이 있는 경로도 한 인자로 유지한다. |

**다른 결과** · `Exec format error`라면 아키텍처와 Linux용 파일 여부를 다시 대조한다. `Permission denied`라면 소유권과 실행 권한부터 본다. 이 단계의 오류는 장애 3건의 증거가 아니다.

<a id="s1-2"></a>

## STEP 1-2. 앱이 요구하는 값을 어떻게 넘길까?

> 환경변수는 셸이 새로 시작하는 프로그램에 넘기는 이름과 값이다. 이미 실행 중인 앱에는 나중에 바꾼 값이 전달되지 않는다.

**실행 조건** · STEP 1-1의 같은 터미널 A. 전용 실습 폴더에서 진행한다. 아래는 현재 폴더를 홈으로 정한 예시이며 기존 설정 파일은 수정하지 않는다.

### ① 경로와 기본값을 준비한다

설정을 내보내고 필요한 폴더를 만든다. 새 셸에서는 다시 설정한다. 아래 세 가지 실험값은 학습용 시작점이다.

```bash
export AGENT_HOME="$PWD"
export AGENT_PORT=15034
export AGENT_UPLOAD_DIR="$AGENT_HOME/upload_files"
export AGENT_KEY_PATH="$AGENT_HOME/api_keys"
export AGENT_LOG_DIR="$AGENT_HOME/logs"
export MEMORY_LIMIT=128
export CPU_MAX_OCCUPY=100
export MULTI_THREAD_ENABLE=false
mkdir -p "$AGENT_UPLOAD_DIR" "$AGENT_KEY_PATH" "$AGENT_LOG_DIR"
```

| 구성 | 의미 |
|---|---|
| `export` | 내보내다. 뒤에 지정한 변수를 자식 프로세스 환경에 넣는다. |
| `AGENT_HOME`, `$PWD` | 앱의 기준 폴더를 현재 작업 경로로 정한다. PWD는 셸이 관리하는 변수다. |
| `AGENT_PORT` | 연결을 받는 번호다. `15034` 고정이다. |
| `UPLOAD_DIR`, `KEY_PATH`, `LOG_DIR` | 각각 업로드 폴더, 키를 담는 경로, 기록 폴더라는 뜻이다. 실제 변수에는 앞에 `AGENT_`가 붙는다. |
| `MEMORY_LIMIT` | 메모리 한도. 정수 50~512, 단위 MB. 값에 MB를 붙이지 않는다. |
| `CPU_MAX_OCCUPY` | CPU 최대 점유 기준. 정수 10~100, 단위 %. 숫자만 넣는다. |
| `MULTI_THREAD_ENABLE` | 여러 실행 흐름 허용 여부. true/false, 1/0, yes/no 허용. |
| `mkdir -p` | make directory. parents 옵션은 필요한 상위 폴더까지 만들고 이미 있는 디렉터리는 유지한다. |

### ② 키 파일과 로그 쓰기, 포트를 확인한다

원문 4쪽 표의 **실습용 지정 문자열**을 `api_keys/secret.key`에 정확히 저장한다. 기존 파일이 있다면 먼저 실습용인지 확인한다. 실제 키나 파일 내용은 캡처하지 않는다.

```bash
test -r "$AGENT_KEY_PATH/secret.key" && echo key-readable
test -w "$AGENT_LOG_DIR" && echo log-writable
ss -ltn 'sport = :15034'
```

| 구성 | 의미 |
|---|---|
| `test -r`, `test -w` | 조건을 검사한다. readable은 현재 계정의 읽기 가능 여부, writable은 쓰기 가능 여부다. |
| `&&`, `echo` | 왼쪽 성공 시에만 오른쪽을 실행한다. echo는 뒤의 확인용 문구를 출력한다. |
| `ss -ltn` | socket statistics. listening(대기 중), TCP, numeric(숫자 표시) 조건으로 소켓을 조회한다. |
| `'sport = :15034'` | 작은따옴표 안 조건을 그대로 넘겨 로컬 포트가 15034인 행을 고른다. |

**예상 판독** · 두 확인 문구가 나오고 시작 전 포트 표에 헤더만 있으면 해당 TCP 리스너가 보이지 않는다. 키 내용 일치와 실제 바인딩 성공은 앱 부팅 로그로 따로 확인한다. `0.0.0.0`은 모든 로컬 IPv4 인터페이스를 뜻하므로 격리 환경을 사용한다.

**막히면** · 포트 행이 이미 있으면 이전 실행인지 확인한다. 다른 사람의 프로세스를 종료하지 않는다. `ss`가 없으면 조회 실패로 기록하고 부팅 로그의 바인딩 오류를 확인한다.

<details>
<summary>복습 · B 터미널에서 한도를 바꾸면 A에서 실행 중인 앱도 바뀔까?</summary>

아니다. A에서 값을 내보내고 앱을 새로 시작해야 한다. 새 PID도 다시 찾는다.

</details>

---

[이전](README.md) · [목차](README.md) · [사전](08-words.md) · [기록지](07-record.md) · [다음](02-observe.md)
