# Sudo-Pinentry-Curses

## Retirement notice

While this simple wrapper looks rad as fuck,
it has multiple practical issues:
1. wont work with doas reliably, because doas has BPD
2. i dont think you should keep password auth on for your user;
    i wrote about this in detail in pufka,
    but tl;dr either disable it completely or drop the password requirement

---

Use Pinentry-courses seemlessly with sudo.

The "plugin" respects shell interactivity and cached passwords.

![demo](demo.png)
