# ⚡ CrowdPulse — Many Phones, One Synchronized Live Stage

<p align="center">
  <img src="docs/CrowdPulse_Executive_Summary.png" alt="CrowdPulse Executive Summary Infographic" width="100%" />
</p>

<p align="center">
  <a href="https://crowdpulse.serverpod.space/"><img src="https://img.shields.io/badge/Serverpod%20Cloud-LIVE%20ONLINE-0B6B4D?style=for-the-badge&logo=dart&logoColor=white" alt="Serverpod Cloud Live" /></a>
  <img src="https://img.shields.io/badge/Track-01%20%C2%B7%20Here%2C%20Together-FF4D2D?style=for-the-badge" alt="Track 01" />
  <img src="https://img.shields.io/badge/Flutter-3.50.3-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter 3.50.3" />
  <img src="https://img.shields.io/badge/Serverpod-4.2.0-1BE7FF?style=for-the-badge" alt="Serverpod 4.2.0" />
  <img src="https://img.shields.io/badge/PostgreSQL-Managed%20Cloud-336791?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL" />
  <img src="https://img.shields.io/badge/Tests-5%2F5%20Passing-84CC16?style=for-the-badge" alt="Tests Passing" />
</p>

**CrowdPulse** is a real-time, multi-device shared stage built for the **LightHouse × Serverpod Hackathon (Track 01: *Here, Together*)**. Instead of another passive polling form or chat box, CrowdPulse turns every smartphone and laptop in the room into one synchronized kinetic canvas, rapid-fire Blitz Quiz arena, live ranked podium, and multilingual **Gnani Voice** stage—backed by **Serverpod WebSocket Streams** and **Managed PostgreSQL** on **Serverpod Cloud**.

---

## 🌐 Live Deployment & Submission Links

| Resource | Details |
| :--- | :--- |
| **Team Name** | **Moscow Warriors** — Kabir Roy (Lead), Pulkit Agrawal, Aritra Mahanty, Tejas Ranjeet |
| **Live Web App (Serverpod Cloud)** | https://crowdpulse.serverpod.space/ |
| **Live API Endpoint** | https://crowdpulse.api.serverpod.space/ |
| **Serverpod Cloud Project ID** | `crowdpulse` |
| **GitHub Repository** | https://github.com/Kabirroy12345/LightHouse_Hackathon |
| **Executive 1-Page Infographic** | [PDF](docs/CrowdPulse_Executive_Summary.pdf) · [PNG](docs/CrowdPulse_Executive_Summary.png) |
| **Full 6-Slide Pitch Deck** | [PPTX](docs/CrowdPulse_Pitch_Deck.pptx) · [PDF](docs/CrowdPulse_Pitch_Deck.pdf) |
| **AI-Narrated Demo Video (~2.5 min)** | [Watch / Download MP4](docs/CrowdPulse_Demo_Video.mp4) |

---

## 🚀 Core Experience (Built for a 3-Minute Multi-Device Demo)

### 1. Instant 2-Second Join & Deep-Link QR Stage
- **Host Authentication:** Hosts sign in through **Serverpod Auth** (`EmailOtpIdpBaseEndpoint`) to create and control persistent PostgreSQL rooms.
- **Zero-Friction Guest Entry:** Audience members scan the in-app **QR Code** (`?room=CODE`) or enter the 6-character code, pick a stage nickname and neon color, and receive a server-generated `joinToken` (`serverOnly`).

### 2. Live Pulse Wall (`CustomPainter` @ 60fps)
- Every tap fires color-coded **Ripples**, **Sparks**, **Claps**, or **`SURGE +5`** bursts across all connected screens simultaneously via `Stream<RoomEvent>`.
- **Draw Trail Mode:** Drag across the screen to paint synchronized glowing light trails onto the shared stage.
- **SuperPulse Milestones:** Every **25 collective room energy** triggers a full-stage neon surge wave across all phones.

### 3. Synchronized Blitz Quiz & Live Poll Arena
- **1-Tap Host Deck:** Launch 4 built-in starter rounds or compose custom scored quizzes and polls with synced server countdown timers.
- **Anti-Cheat Answer Masking:** `correctOptionIndex` is stripped by the server while voting is active and only revealed when the host clicks **Reveal & Score**.
- **Speed-Bonus Scoring:** Faster correct answers earn **100–150 points**; PostgreSQL unique constraints enforce one vote per participant per round.

### 4. Agentic AI Stage Co-Pilot & Multilingual Gnani Voice
- **Autonomous Observe → Reason → Act Loop:** The **AI Stage Co-Pilot** (`CopilotEndpoint.runStageCopilot`) inspects live PostgreSQL room telemetry (active device count, room energy, pulse velocity, past rounds, and leaderboard spread), plans the highest-impact next action (Quiz, Crowd Poll, or Podium Finale), executes it live across every device, and records an auditable trace in `crowd_copilot_log`.
- **LLM + Resilient Policy:** Uses `geminiApiKey` (`gemini-2.5-flash`) or `openaiApiKey` (`gpt-4o-mini`) via Serverpod Cloud passwords when configured, and seamlessly falls back to a context-aware Telemetry Stage Director policy when no LLM key is set.
- **Gnani Voice (`Timbre v3.0`) Integration:** Hosts can broadcast announcements across **10 Indian languages & Indian English** (`en-IN`, `hi-IN`, `bn-IN`, `ta-IN`, `te-IN`, `kn-IN`, `mr-IN`, `gu-IN`, `ml-IN`, `pa-IN`) using `gnaniApiKey` stored strictly in Serverpod Cloud passwords—with automatic browser Web Speech + visual caption fallback.

---

## 📸 Live Multi-Device Screenshots

<table>
  <tr>
    <td width="50%">
      <strong>Landing &amp; Auth Lobby</strong><br />
      <img src="docs/assets/demo_1_landing.png" alt="Landing Screen" />
    </td>
    <td width="50%">
      <strong>QR Invite Modal (Deep-Link <code>?room=CODE</code>)</strong><br />
      <img src="docs/assets/demo_2_qr_invite.png" alt="QR Invite Modal" />
    </td>
  </tr>
  <tr>
    <td width="50%">
      <strong>Pulse Wall — 2 Devices Syncing Live Ripples &amp; Light Trails</strong><br />
      <img src="docs/assets/demo_3_pulse_wall_host.png" alt="Pulse Wall Host" />
    </td>
    <td width="50%">
      <strong>Blitz Quiz Arena — Live Tally, Reveal &amp; Speed-Bonus Score</strong><br />
      <img src="docs/assets/demo_4_blitz_host.png" alt="Blitz Arena Host" />
    </td>
  </tr>
</table>

<p align="center">
  <strong>Mobile Phone View — Synchronized Live Stage Podium</strong><br />
  <img src="docs/assets/demo_5_podium_guest.png" alt="Mobile Guest Podium" width="320" />
</p>

---

## 🏗️ System Architecture & Database Schema

```mermaid
flowchart LR
    H["Host Device (Web / Mobile)<br/>Serverpod Auth + AI Co-Pilot"] -->|Typed RPC + Stream| S["Serverpod 4.2 Server<br/>Room, Voice &amp; Copilot Endpoints"]
    G["Guest Phones (?room=CODE)<br/>Flutter + Riverpod"] -->|joinToken + Stream| S
    S -->|session.messages Broadcast| H
    S -->|session.messages Broadcast| G
    S -->|ACID ORM + Telemetry| DB[("Managed PostgreSQL<br/>6 Tables + Migrations")]
    S -->|Optional LLM Secret| AI["Gemini 2.5 / OpenAI Planner<br/>(or Telemetry Policy Fallback)"]
    S -->|session.passwords['gnaniApiKey']| GV["Gnani Timbre v3.0 TTS API<br/>(or Device Speech Fallback)"]
```

### PostgreSQL Schema (`crowdpulse_server/lib/src/models/`)
| Model | Table | Key Columns &amp; Constraints |
| :--- | :--- | :--- |
| `Room` | `crowd_room` | Unique 6-char `code`, `title`, `hostUserId` (`serverOnly`), `activeMode`, `energyScore`, `isActive`, `voiceLanguage`, `voiceName` |
| `RoomParticipant` | `crowd_participant` | FK `roomId` (`Cascade`), `displayName`, `colorHex`, `userId` (`serverOnly`), unique `joinToken` (`serverOnly`), `score`, `pulseCount`, `isHost` |
| `RoomRound` | `crowd_round` | FK `roomId` (`Cascade`), `prompt`, `roundType`, `optionsJson`, `correctOptionIndex`, `status`, `durationSeconds`, `endsAt` |
| `RoundVote` | `crowd_round_vote` | Unique composite index `(roundId, participantId)`, `optionIndex`, `pointsAwarded`, `votedAt` |
| `PulseMark` | `crowd_pulse_mark` | Indexed `(roomId, createdAt)`, `kind` (`ripple` / `spark` / `clap` / `boost` / `stroke`), normalized `(x, y, endX, endY)` |
| `CopilotLog` | `crowd_copilot_log` | Indexed `(roomId, createdAt)`, `goalPrompt`, `observedSummary`, `toolsUsed`, `reasoning`, `actionType`, `generatedPrompt`, `voiceCue`, `provider` |

---

## 🔒 Security & Engineering Verification

- **No Secrets in Git:** `crowdpulse_server/config/passwords.yaml` is gitignored and never committed. Optional `gnaniApiKey`, `geminiApiKey`, and `openaiApiKey` are configured at runtime via `serverpod cloud password set`.
- **Server-Side Authorization:** Every host operation verifies `session.authenticated` + `room.hostUserId`; every guest action verifies a CSPRNG-generated `joinToken`.
- **Verification Results:**
  - `dart analyze --fatal-infos` (`crowdpulse_server`): **0 issues**
  - `dart analyze --fatal-infos` (`crowdpulse_flutter`): **0 issues**
  - `dart test` (`crowdpulse_server` against embedded PostgreSQL): **3/3 integration tests passing** (`room_endpoint_test.dart` covers auth gates, 2-device WebSocket stream fan-out, forged token rejection, quiz masking, duplicate vote blocking, scoring, voice fallback, and Agentic AI Co-Pilot execution + audit logging)
  - `flutter test` (`crowdpulse_flutter`): **2/2 unit tests passing**
  - `serverpod cloud status live`: **Running (`1/1` podlet ready)** on `crowdpulse.serverpod.space`

---

## 🛠️ Repository Layout

```text
crowdpulse/
├── crowdpulse_server/         # Serverpod 4.2 backend, .spy.yaml models, endpoints, migrations & web bundle
│   ├── lib/src/endpoints/     # RoomEndpoint, VoiceEndpoint & CopilotEndpoint
│   ├── lib/src/models/        # 6 PostgreSQL tables + DTOs + CrowdPulseException
│   ├── lib/src/services/      # RoomService, GnaniVoiceService & StageCopilotService
│   ├── migrations/            # crowdpulse-initial & copilot-agent SQL migrations
│   ├── test/integration/      # Embedded PostgreSQL + stream + AI Co-Pilot integration tests
│   └── scloud.yaml            # Linked Serverpod Cloud project configuration
├── crowdpulse_client/         # Generated type-safe Dart client
├── crowdpulse_flutter/        # Responsive Flutter Web + Mobile client (Riverpod + CustomPainter)
│   └── lib/
│       ├── core/              # Theme, Blitz presets & cross-platform audio player
│       ├── providers/         # AuthLobbyController & RoomController
│       ├── features/          # LandingScreen & RoomScreen
│       └── widgets/           # PulseStageCanvas, BlitzArenaView, CopilotStageCard, Podium, QR & Voice
└── docs/                      # Pitch deck (PPTX/PDF), Executive Summary (PNG/PDF), Demo MP4 & screenshots
```

---

## 💻 Run Locally or Redeploy

### Run Locally (2-Device Test)
```bash
cd crowdpulse_server
serverpod start
```
Open `http://localhost:8082/` in two browser windows (or a phone on your LAN). Local dev verification codes are printed directly in the server console logs.

### Deploy Updates to Serverpod Cloud
```bash
cd crowdpulse_server
serverpod run flutter_build
serverpod cloud deploy
```

### (Optional) Enable Gnani Timbre v3.0 Secret
```bash
cd crowdpulse_server
serverpod cloud password set gnaniApiKey
serverpod cloud deploy
```

---

<p align="center">
  Built with ⚡ by <strong>Team Moscow Warriors</strong> (Kabir Roy, Pulkit Agrawal, Aritra Mahanty, Tejas Ranjeet) for the <strong>LightHouse × Serverpod Hackathon</strong>
</p>
