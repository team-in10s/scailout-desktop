# 내 AI 앱에 Scailout 연결하기

> 환경: **스테이징(테스트)**. 연결 주소는 `https://staging-v3-api.scailout.com/mcp/client` 예요.
> 정식 주소가 생기면 이 문서의 주소만 바뀌어요. Scailout 화면의 "앱 연결"에 보이는 주소가 항상 맞는 주소예요.

Scailout을 연결하면 Claude·ChatGPT 같은 AI 앱에서 우리 회사의 할 일, 연락 중인 고객, 타겟·전략, 미팅, 리드를 물어볼 수 있어요.
연결은 **MCP**라는 방식으로 해요. 어려운 설정은 없고, 주소를 넣은 뒤 Scailout 계정으로 로그인하면 끝이에요. 토큰이나 비밀번호를 복사할 필요는 없어요.

- 연결 주소(고객용): `https://staging-v3-api.scailout.com/mcp/client`
- 로그인하면 내 회사 데이터만 보여요. 승인·일정 선택 같은 결정은 AI 앱에서 하지 않고 Scailout 웹에서 해요.
- 연결을 끊고 싶으면 AI 앱의 커넥터(또는 MCP) 설정에서 Scailout을 지우면 돼요.

---

## AI에게 맡기기

> 이 부분은 이 문서를 읽은 AI 도우미에게 하는 안내예요. 사람은 건너뛰어도 돼요.

너는 사용자가 쓰는 AI 앱에 Scailout MCP 서버를 연결하도록 돕는다. 다음 순서를 지켜라.

1. 사용자가 연결 주소를 따로 알려 줬으면 그 주소를 쓴다. 없으면 위의 고객용 연결 주소를 쓴다.
2. 먼저 사용자에게 **어떤 AI 앱을 쓰는지** 물어본다. 보기: Claude 앱(데스크탑·웹 claude.ai), ChatGPT, Claude Code, Cursor, 그 밖의 앱.
   회사(팀) 요금제인지도 함께 물어본다. 회사 요금제는 관리자 허용이 필요할 수 있다.
3. 아래 "앱별 연결 방법"에서 그 앱의 단계만 골라 한 번에 한두 단계씩 쉬운 말로 안내한다. 각 단계 뒤에 "됐나요?"라고 확인한다.
4. 메뉴 이름이 사용자의 화면과 다르면, 비슷한 이름(커넥터·Connectors·앱·Apps·MCP·통합)을 찾게 돕는다. 메뉴를 지어내지 않는다.
5. 로그인 창이 뜨면 Scailout 계정(평소 Scailout에 로그인하는 계정)으로 로그인하고 "허용"을 누르라고 안내한다.
6. 연결이 끝나면 "이번 주에 내가 처리할 검토 요청을 정리해 줘"처럼 한 번 물어보게 해서 동작을 확인한다.
7. 비밀번호·토큰·인증 코드를 채팅에 붙여 넣으라고 하지 않는다. 사용자가 붙여 넣으면 지우고 다시 로그인하라고 안내한다.
8. 막히면 "자주 막히는 곳"을 보고, 그래도 안 되면 담당 매니저에게 화면을 캡처해 보내라고 안내한다.

---

## 앱별 연결 방법

### Claude 앱 (Mac·Windows 데스크탑, 웹 claude.ai)

1. Claude를 열고 왼쪽 아래 내 이름 → **설정(Settings)** 으로 가요.
2. **커넥터(Connectors)** 를 눌러요.
3. **사용자 지정 커넥터 추가(Add custom connector)** 를 눌러요.
4. 이름에 `Scailout`, 주소(URL)에 연결 주소를 넣고 **추가**를 눌러요.
5. **연결(Connect)** 을 누르면 Scailout 로그인 창이 떠요. 로그인하고 **허용**을 눌러요.
6. 새 대화에서 입력창 아래 도구(🔧 또는 "검색 및 도구") 메뉴에 Scailout이 켜져 있는지 확인해요.

- 회사(Team·Enterprise) 요금제는 조직 관리자가 먼저 커넥터를 추가해야 할 수 있어요.
- 데스크탑 앱과 claude.ai는 같은 계정이면 커넥터 설정을 같이 써요.

### ChatGPT

1. ChatGPT 웹에서 왼쪽 아래 내 이름 → **설정(Settings)** 으로 가요.
2. **앱과 커넥터(Apps & Connectors)** → **고급 설정(Advanced settings)** 에서 **개발자 모드(Developer mode)** 를 켜요.
3. 다시 **앱과 커넥터** 에서 **만들기(Create)** 를 눌러요.
4. 이름에 `Scailout`, MCP 서버 주소에 연결 주소를 넣고, 인증(Authentication)은 **OAuth** 를 골라요.
5. 만들기를 누르면 Scailout 로그인 창이 떠요. 로그인하고 **허용**을 눌러요.
6. 새 대화에서 **+** → 개발자 모드 또는 커넥터 목록에서 Scailout을 골라 써요.

- 개발자 모드는 Plus·Pro·Business 등 일부 요금제에서만 보여요. 회사(Business·Enterprise) 요금제는 관리자가 허용해야 해요.

### Claude Code (터미널)

1. 터미널에서 아래 명령을 실행해요. (주소는 연결 주소로)

   ```sh
   claude mcp add --transport http scailout https://staging-v3-api.scailout.com/mcp/client
   ```

2. Claude Code를 열고 `/mcp` 를 입력해요.
3. 목록에서 `scailout` 을 고르고 **Authenticate(로그인)** 를 골라요. 브라우저가 열리면 Scailout에 로그인하고 허용해요.

### Cursor

1. `~/.cursor/mcp.json` 파일을 열어요. 없으면 새로 만들어요. (Cursor 설정 → MCP → "Add new global MCP server" 를 눌러도 이 파일이 열려요.)
2. 아래 내용을 넣어요. 이미 다른 서버가 있으면 `mcpServers` 안에 `scailout` 항목만 더해요.

   ```json
   {
     "mcpServers": {
       "scailout": { "url": "https://staging-v3-api.scailout.com/mcp/client" }
     }
   }
   ```

3. Cursor 설정 → **MCP** 에서 `scailout` 옆의 로그인(Needs login) 을 눌러 Scailout에 로그인해요.

### 그 밖의 MCP 지원 앱 (Windsurf, VS Code, Gemini CLI 등)

- "MCP 서버 추가" 또는 "원격 MCP / HTTP MCP" 메뉴를 찾아요.
- 방식(transport)은 **HTTP**(Streamable HTTP)를 골라요. SSE만 있는 앱은 연결이 안 될 수 있어요.
- 주소에 연결 주소를 넣고, 인증은 **OAuth**(자동 로그인)를 골라요. 토큰 입력 칸은 비워 둬요.
- 저장하면 Scailout 로그인 창이 떠요. 로그인하고 허용해요.

---

## 연결되면 이렇게 물어보세요

- "이번 주에 내가 처리할 검토 요청을 급한 것부터 정리해 줘."
- "답장 온 고객 중 아직 미팅이 안 잡힌 곳을 알려 줘."
- "우리 타겟·전략을 세 줄로 요약해 줘."

## 자주 막히는 곳

| 증상 | 해결 |
|---|---|
| 로그인 창이 안 떠요 | 팝업 차단을 풀고 다시 "연결"을 눌러요. Claude Code는 `/mcp` 에서 다시 로그인해요. |
| "권한이 없어요"·403 | 고객용 주소(`/mcp/client`)인지 확인해요. 회사 계정으로 로그인했는지 확인해요. |
| 커넥터 메뉴가 없어요 | 요금제나 회사 관리자 설정 때문일 수 있어요. 관리자에게 "사용자 지정 커넥터 허용"을 요청해요. |
| 한동안 잘 되다가 안 돼요 | 로그인이 만료됐어요. 커넥터 설정에서 다시 연결(로그인)해요. |
| 데이터가 비어 보여요 | 다른 회사 계정으로 로그인했을 수 있어요. 연결을 지우고 다시 로그인해요. |
