# Contributing to Halkurd

First of all, thank you for taking the time to contribute. Halkurd is a community project, and every contribution - code, documentation, translations, bug reports, or even just spreading the word - makes a real difference.

## Ways to Contribute

You do not need to write code to help. Some of the most valuable contributions are:

- Bug reports - tell us when something is broken
- Translations - Arabic, Kurdish, and beyond
- Documentation - fix typos, clarify steps, write guides
- Design - wallpapers, icons, themes
- Testing - run Halkurd in QEMU/VirtualBox and report what you find
- Code - fix bugs, add features, write new tools
- Ideas - tell us what would make Halkurd better

## Reporting Bugs

Before reporting, please:

1. Check if the issue is already reported (search existing issues)
2. Try to reproduce it on the latest version (v1.2)
3. Gather as much information as possible (command output, error messages, screenshots)

Then open an issue at: https://github.com/karamuser/halkurd/issues

Please include:

- What you did (steps to reproduce)
- What you expected to happen
- What actually happened
- Halkurd version (halkurd-version)
- Hardware or VM info if relevant

## Code Contributions

### Getting started

git clone https://github.com/karamuser/halkurd.git
cd halkurd

### Workflow

1. Fork the repository on GitHub
2. Clone your fork locally
3. Create a branch with a descriptive name (feature/..., fix/..., docs/...)
4. Make your changes
5. Test your changes - see the section below
6. Commit with a clear message (see below)
7. Push to your fork
8. Open a Pull Request against main

### Coding style

- Keep tools lightweight. Every tool should be as small and simple as possible. If a tool can be a 30-line Bash script instead of a 300-line Python program, it should be Bash.
- One job per tool. Follow the Unix philosophy: each tool does one thing, and does it well.
- No heavy dependencies. Avoid adding dependencies unless they are already part of the Debian 12 base system. If a new dependency is required, document it clearly in the pull request.

### Languages

Preferred languages, in order of preference:

1. Bash - for system scripts and CLI tools
2. C - for low-level tools (compiled with gcc -static when possible)
3. Python 3 + Tkinter - for GUI tools (must work out of the box, no pip install)

### Naming convention

Every Halkurd tool must start with halkurd-.

Examples:

- Good: halkurd-update, halkurd-backup, halkurd-net
- Bad: update, my_backup_tool

The canonical name in /usr/local/bin/ always starts with halkurd-. Shortcuts or aliases are allowed but must not replace the canonical name.

### Tool placement

- Bash tools -> halkurd_sys_incode/tools/bash/
- C source -> halkurd_sys_incode/tools/c/
- Python tools -> halkurd_sys_incode/tools/python/

### Testing your changes

Before submitting a pull request, please test your tool in QEMU or VirtualBox running Halkurd v1.2 or newer. If your tool requires new packages, list them clearly in the pull request description.

For Bash tools, please run:

bash -n your-tool.sh

to verify syntax before committing.

### Commit messages

Keep them short and clear:

- fix(halkurd-update): handle empty manifest
- feat(halkurd-net): add wifi toggle option
- docs: clarify build steps for Kali
- style: fix typo in README

### Pull Request checklist

- Tool starts with halkurd- prefix
- Tested in QEMU or VirtualBox
- bash -n passes (for Bash tools)
- No new heavy dependencies
- Documentation updated if needed
- Tested with the latest Halkurd version

## Translations

To help translate Halkurd, you can:

- Improve existing Arabic or Kurdish strings
- Add a new language (please open an issue first to coordinate)
- Translate the wiki or the website

## Licensing

By contributing to Halkurd, you agree that your contributions will be licensed under the GPL-3.0 license (see LICENSE in the repository root).

If you are contributing code that was originally written by someone else, please ensure its license is compatible with GPL-3.0.

## Code of Conduct

Be respectful. This is a community project run by a student and volunteers. Do not be dismissive of questions, and treat every question as a valid question. Everyone was a beginner once.

## Questions

- Open a GitHub Issue
- Or email: albarekaram206@gmail.com

---

Thank you for being part of Halkurd.

