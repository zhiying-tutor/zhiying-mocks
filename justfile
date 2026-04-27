session := "zhiying-mocks"

serve:
  tmux has-session -t {{session}} 2>/dev/null || tmux new -d -s {{session}} 'uv run zhiying-mocks'

stop:
  -tmux kill-session -t {{session}}

log:
  tmux attach -t {{session}}

lint:
  uv run ruff check src

fmt:
  uv run ruff format src
