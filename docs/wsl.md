# Working in WSL

## Always Building Artifacts in Linux File System

Note that Windows is case-insensitive, whereas Linux is case-sensitive. This difference often causes compilation errors. To avoid these issues, we recommend building artifacts directly within the Linux file system.

## Cloning Repositories on Windows

> **References:**
> - [https://stackoverflow.com/q/2517190]
> - [https://stackoverflow.com/a/59761201]

Developers using Git for Windows often encounter formatting issues related to line endings and symbolic links.
To prevent this, please apply the following configurations when cloning a repository:
- `core.autocrlf=false`
- `core.symlinks=true`

For example:
```
git clone --config core.autocrlf=false --config core.symlinks=true https://github.com/OpenNuvoton/buildroot_2024.git
```

If an existing repository has already been affected by incorrect settings, use the following commands to reset it:
```
git rm -rf --cached .
git reset --hard HEAD
```
