# VSCode SSH Workaround

## Purpose

I use WSL2 and I configure my ssh hosts in `~/.ssh/config` in WSL.
To use remote development in VSCode, I want to be able to reuse the 
configuration from this file. However, the paths in there 
(for private keys for example) are provided with their UNIX name 
(e.g. ~/.ssh/somekey), so the Windows SSH binary VSCode uses
doesn't know where to find them.

There used to be a [workaround](https://stackoverflow.com/questions/60150466/can-i-ssh-from-wsl-in-visual-studio-code),
but this is no longer working, since more modern versions of node
don't allow calling bash scripts directly using spawn ([as seen here](https://nodejs.org/en/blog/vulnerability/april-2024-security-releases-2#command-injection-via-args-parameter-of-child_processspawn-without-shell-option-enabled-on-windows-cve-2024-27980---high)). 

Since I had heard of Zig as a programming language that makes compiling
small binaries easy, I thought I'd try my hand at writing a small Zig
Program which would allow me to use the SSH binary from WSL from VSCode.
This in turn then allows me to resuse the same configuration that I have
in my WSL instance.

## Function

This Zig code very simply takes all provided command line arguments,
removes the first one and prepends `C:\Windows\System32\wsl.exe ssh`.

In practice this means that...
this: `ssh.exe -V`
is executed as: `C:\Windows\System32\wsl.exe ssh -V`
