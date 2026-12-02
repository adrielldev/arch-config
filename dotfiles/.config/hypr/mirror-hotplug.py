#!/usr/bin/env python3
"""Reaplica as regras de monitor quando um monitor externo conecta.

O Hyprland às vezes liga o HDMI como tela estendida antes de aplicar o
mirror (race no page-flip). Um reload logo depois do hotplug resolve.
"""
import os, socket, subprocess, time

sig = os.environ["HYPRLAND_INSTANCE_SIGNATURE"]
path = f"{os.environ['XDG_RUNTIME_DIR']}/hypr/{sig}/.socket2.sock"

s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.connect(path)
buf = b""
while True:
    data = s.recv(4096)
    if not data:
        break
    buf += data
    *lines, buf = buf.split(b"\n")
    for line in lines:
        if line.startswith(b"monitoraddedv2>>") or line.startswith(b"monitoradded>>"):
            if b"eDP" in line:
                continue
            time.sleep(1)
            subprocess.run(["hyprctl", "reload"], stdout=subprocess.DEVNULL)
