# QuotaSense examples

These examples show how the QuotaSense skills and add-ons work together. Each example has its own folder with a README, sample config files and a demo script that writes demo data, so you can see the result before you set up a real agent.

Each example needs QuotaSense installed and running on your machine. Get QuotaSense at [quotasense.com](https://quotasense.com).

## The examples

| Folder | Uses | What you see |
|---|---|---|
| [`agent-log-in-tmux`](agent-log-in-tmux/) | The agent-log skill and the tmux add-on | Your quota in the tmux status bar and your agent's log lines in a tmux pane. Claude Code writes a line when it starts or finishes a long task, switches model or waits for a quota reset. |

## Related repos

- [QuotaSense/skills](https://github.com/QuotaSense/skills): the agent-log skill and hooks for Claude Code, Codex and other agents.
- [QuotaSense/addons](https://github.com/QuotaSense/addons): add-ons that show your QuotaSense data in tmux, VS Code, Waybar, SwiftBar and other tools.

## Licence

MIT, see [LICENSE](LICENSE).
