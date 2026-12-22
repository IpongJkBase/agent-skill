// Instal semua skill agent-skill ke folder custom-skills Muse (Node.js).
const { execSync } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");

const REPO = "https://github.com/IpongJkBase/agent-skill.git";
const tujuan = path.join(os.homedir(), "workspace", "custom-skills");
const kerja = path.join(process.cwd(), "agent-skill");

if (!fs.existsSync(kerja)) {
  execSync(`git clone --depth 1 ${REPO}`, { stdio: "inherit" });
}
fs.mkdirSync(tujuan, { recursive: true });
let jumlah = 0;
for (const nama of fs.readdirSync(path.join(kerja, "skills"))) {
  const sumber = path.join(kerja, "skills", nama);
  if (fs.existsSync(path.join(sumber, "SKILL.md"))) {
    fs.cpSync(sumber, path.join(tujuan, nama), { recursive: true });
    jumlah += 1;
  }
}
console.log(`${jumlah} skill terinstal ke ${tujuan}`);
