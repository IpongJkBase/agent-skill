#!/usr/bin/env python3
"""Instal semua skill agent-skill ke folder custom-skills Muse."""
import pathlib, shutil, subprocess, sys

REPO = "https://github.com/IpongJkBase/agent-skill.git"
TUJUAN = pathlib.Path.home() / "workspace" / "custom-skills"

def main() -> int:
    kerja = pathlib.Path.cwd() / "agent-skill"
    if not kerja.exists():
        subprocess.run(["git", "clone", "--depth", "1", REPO], check=True)
    sumber = kerja / "skills"
    TUJUAN.mkdir(parents=True, exist_ok=True)
    jumlah = 0
    for skill in sorted(sumber.iterdir()):
        if (skill / "SKILL.md").exists():
            shutil.copytree(skill, TUJUAN / skill.name, dirs_exist_ok=True)
            jumlah += 1
    print(f"{jumlah} skill terinstal ke {TUJUAN}")
    return 0

if __name__ == "__main__":
    sys.exit(main())
