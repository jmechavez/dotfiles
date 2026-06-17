#!/usr/bin/env python3
import i3ipc
import signal
import sys

def on_window_focus(ipc, event):
    global prev_focused, prev_workspace
    focused = event.container
    workspace = ipc.get_tree().find_focused().workspace().num
    if focused.id != prev_focused.id:
        focused.command("opacity 1")
        if workspace == prev_workspace:
            prev_focused.command("opacity 0.8")
        prev_focused = focused
        prev_workspace = workspace

def remove_opacity(ipc):
    for workspace in ipc.get_tree().workspaces():
        for w in workspace:
            w.command("opacity 1")
    ipc.main_quit()
    sys.exit(0)

if __name__ == "__main__":
    ipc = i3ipc.Connection()
    prev_focused = ipc.get_tree().find_focused()
    prev_workspace = prev_focused.workspace().num
    for window in ipc.get_tree():
        if not window.focused:
            window.command("opacity 0.8")
    for sig in [signal.SIGINT, signal.SIGTERM]:
        signal.signal(sig, lambda signal, frame: remove_opacity(ipc))
    ipc.on("window::focus", on_window_focus)
    ipc.main()
