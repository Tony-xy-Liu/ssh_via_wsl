# SSH via WSL

Original code by [RodneyMKay](https://gist.github.com/RodneyMKay/d2e4286ec6ed95845e5493139e1f09e5#file-build-zig). Nearly no changes were made. [His notes are here](./Original_from_RodneyMKay.md).

This uses zig to compile a windows executable for bouncing ssh calls in windows to WSL. This lets the VScode SSH extension use the linux SSH, with benefits such as multiplexing with controlmaster.

## Compiling the executable

Have a look at releases if you just want to use. Otherwise:

[get zig](https://zig.guide/getting-started/installation/)

in powershell:
```
zig build
```
executable appears at `./zig-out\bin\ssh_via_wsl.exe`
