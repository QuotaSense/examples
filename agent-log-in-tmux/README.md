# Agent log in tmux

In this example, Claude Code writes short log lines with the QuotaSense agent-log skill. You watch your quota and those lines in tmux.

## What you will see

- The tmux status bar shows your quota at the right, for example `QS 5h 8% · 7d 7% · resets Sun 02:30`.
- Prefix + L opens a pane with your agent's newest log lines, for example:

```
QuotaSense agent log (times in UTC)
09:42  milestone  finished: search in the webapp, 14 tests pass
09:41  switch  sonnet to opus for the final review
09:41  milestone  resumed: search page and tests
09:41  note  waiting on the 5h limit, resets in approx. 40 min
09:41  switch  opus to sonnet for the test fixes
09:40  milestone  started: add search to the webapp
```

Claude Code writes a line when it starts or finishes a long task, switches model or stops to wait for a quota reset. The same lines show on the Log card in the QuotaSense app. With QuotaSense Free, the Log shows the last 5 lines of the past 24 hours.

## Files

| File | What it is |
|---|---|
| `tmux.conf.snippet` | The tmux add-on line and a key that opens the log pane. |
| `log-pane.sh` | Prints the newest agent log lines every 30 seconds. tmux runs it in the log pane. |
| `CLAUDE.md.snippet` | Text for your `CLAUDE.md` that tells Claude Code when to write a log line. |
| `demo.sh` | Writes 6 sample log lines, so you can see the result without running an agent. |

## Setup

You need tmux, jq and curl.

1. Install QuotaSense from [quotasense.com](https://quotasense.com) and let it finish its first run.
2. Turn on the agent log. Open QuotaSense's `config.json` and set `"agent_log": true`. On Linux and macOS the file is `~/.local/share/quotasense/config.json`. On Windows it is `%LOCALAPPDATA%\quotasense\config.json`. While the agent log is off, `quotasense log` writes nothing.
3. Install the skill. Copy `agent-log/SKILL.md` from [QuotaSense/skills](https://github.com/QuotaSense/skills) to `~/.claude/skills/agent-log/SKILL.md`. Then add the text of `CLAUDE.md.snippet` to your `CLAUDE.md`. You can also merge `agent-log/hooks.json` from QuotaSense/skills into the `hooks` section of `~/.claude/settings.json`. Those hooks log "context compacted" and "session ended, N tokens".
4. Add the tmux add-on line. Clone this repo to `~/quotasense-examples`, or change the path in the last line of `tmux.conf.snippet`. Add the lines of `tmux.conf.snippet` to `~/.tmux.conf`, then run `tmux source-file ~/.tmux.conf`. The status line comes from the tmux add-on in [QuotaSense/addons](https://github.com/QuotaSense/addons).
5. Run the demo. In tmux, press prefix + L to open the log pane. In another pane, run `bash ~/quotasense-examples/agent-log-in-tmux/demo.sh`. The log pane shows each new line within 30 seconds.

After the demo, start Claude Code as usual. It writes its own lines when a long task starts or ends, when it switches model and when it waits for a quota reset.

## How it works

- `quotasense log --kind milestone|switch|note "text"` adds one line to the QuotaSense Log on this machine. A line has at most 80 characters, and longer text is cut.
- `demo.sh` runs `quotasense build` after each line, so the snapshot holds the new line at once. Without the demo, QuotaSense builds the snapshot on its regular cycle.
- `log-pane.sh` reads `snapshot.json` from the local QuotaSense API at `http://127.0.0.1:8765` and shows the agent lines. Set `QUOTASENSE_URL` if your QuotaSense uses another port.
- QuotaSense keeps at most 20 agent lines per machine per hour and drops the rest. The demo writes 6 lines, so you can run it 3 times in one hour.

## Privacy

Do not put prompt text, replies, file contents, secrets or project names in log lines. The skill tells Claude Code these rules, but you must check what it writes. QuotaSense strips control characters, collapses whitespace and truncates lines to 80 characters. It does not detect or remove secrets. `log-pane.sh` and the tmux line only read from QuotaSense on your machine and send nothing anywhere else.
