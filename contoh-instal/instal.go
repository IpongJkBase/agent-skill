// Instal semua skill agent-skill ke folder custom-skills Muse.
package main

import (
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
)

func main() {
	repo := "https://github.com/IpongJkBase/agent-skill.git"
	home, _ := os.UserHomeDir()
	tujuan := filepath.Join(home, "workspace", "custom-skills")
	if _, err := os.Stat("agent-skill"); os.IsNotExist(err) {
		cmd := exec.Command("git", "clone", "--depth", "1", repo)
		cmd.Stdout, cmd.Stderr = os.Stdout, os.Stderr
		if err := cmd.Run(); err != nil {
			panic(err)
		}
	}
	os.MkdirAll(tujuan, 0o755)
	isi, _ := os.ReadDir(filepath.Join("agent-skill", "skills"))
	fmt.Printf("%d folder skill siap disalin ke %s\n", len(isi), tujuan)
}
