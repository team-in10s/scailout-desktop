# Scailout

Scailout 공개 배포 저장소예요. 코드는 비공개 저장소에 있고, 여기에는 설치 파일과 연결 설정만 있어요. 비밀값은 넣지 않아요.

## Mac 앱 (운영자용)

Apple Silicon(M1 이상) 전용이에요. 터미널에 한 줄 붙여 넣으면 최신 버전을 받아 설치하고 열어요 (관리자 웹 "Mac 앱 설치" 버튼이 이 명령을 복사해 줘요):

```
curl -fsSL https://raw.githubusercontent.com/team-in10s/scailout-desktop/main/install.sh | sh
```

`updates/latest.json`이 가리키는 이 저장소 릴리스만 받고, 서명을 확인한 뒤 `/Applications`(쓸 수 없으면 `~/Applications`)에 넣어요. 앱은 `app.scailout.com` 계정으로 로그인해요.

손으로 설치하려면 [Releases](https://github.com/team-in10s/scailout-desktop/releases/latest)에서 `Scailout_<버전>_aarch64.dmg`를 받아요.

1. dmg를 열고 Scailout을 응용 프로그램 폴더로 끌어다 놓아요.
2. 처음 한 번은 Finder → 응용 프로그램에서 Scailout을 **우클릭 → 열기 → 열기**로 열어요. 그래도 막히면 시스템 설정 → 개인정보 보호 및 보안 → "그래도 열기"를 눌러요. 회사 자체 서명 앱이라(Apple 공증 전) 처음 한 번만 필요해요.
3. 회사 Google 계정으로 로그인해요.

0.1.2부터 앱이 스스로 업데이트해요. 켤 때 새 버전이 있으면 먼저 바꾸고 열고, 켜 둔 동안에는 쓰지 않을 때(회의 녹음 중이 아닐 때) 알림 후 잠깐 다시 열려요. 업데이트 정보: [`updates/latest.json`](updates/latest.json)

## Claude Code 플러그인

```
/plugin marketplace add team-in10s/scailout-desktop
/plugin install scailout-client@scailout   # 고객
/plugin install scailout-admin@scailout    # 운영자
```

설치한 뒤 `/mcp`에서 서버를 골라 Scailout 계정으로 로그인해요. 고객 계정은 `/mcp/client`, 운영자 계정은 `/mcp/admin`에만 연결돼요.

staging에 붙일 때는 Claude Code를 띄우기 전에 `export SCAILOUT_MCP_URL=https://staging-v3-api.scailout.com`을 정해요.

## Claude·ChatGPT·Cursor에서 직접 연결

앱별 단계 안내: [guides/connect-ai.md](guides/connect-ai.md) (AI 앱에 이 문서 주소를 주면 대신 안내해 줘요)

| 앱 | 넣을 주소 |
|---|---|
| 고객 | `https://mcp.scailout.com/mcp/client` |
| 운영자 | `https://mcp.scailout.com/mcp/admin` |

앱의 "커스텀 커넥터" 또는 MCP 서버 추가 화면에 주소를 넣고 로그인하면 돼요. 토큰을 따로 만들 필요는 없어요.

## 라이선스

- Mac 앱 회의 녹음은 [Cicada](https://github.com/wquguru/cicada)(Apache-2.0)를 포함해요.
