# LFZ — Linux From Zero

This is a personal learning project. It is not a distro. It will not be finished. It is not meant for you to use.

---

## What is this?

LFZ is me building a Linux-based system from scratch — not by following a guide and copying commands, but by researching every component before touching it.

The goal is understanding, not a product.

Every layer of the stack gets the same treatment:
- What problem did this solve when it was invented?
- What are the alternatives?
- What breaks if I remove it?

Then I build it.

---

## What's in here?

- `docs/` — my research notes in plain English. One file per concept. Written by me, for me.
- `phases/` — the actual build, broken into phases from bootloader to shell.
- `tools/` — scripts to make building and testing less painful.

### The phases

| Phase | What |
|-------|------|
| 0 | Bootloader — own the machine |
| 1 | Protected mode — go deeper |
| 2 | C environment — give C a home |
| 3 | Interrupts — the machine talks back |
| 4 | Memory — paging and allocation |
| 5 | Init — PID 1 |
| 6 | FeraShell — a shell, built by me |

---

## FeraShell

Part of this project is building a shell called FeraShell (FS). It started as "strip Bash down" but the direction isn't decided yet — that's the point. I'll know what it should be once I understand what a shell actually is at the syscall level.

---

## What this is not

- Not a guide you should follow
- Not stable, usable, or safe for anything
- Not being maintained for anyone else
- Not going to be finished on any timeline

If you found this — cool. Feel free to read the notes. But don't expect updates, support, or a working system.

---

## Why?

Because LFS (Linux From Scratch) tells you what to do.

I wanted to know *why*.
