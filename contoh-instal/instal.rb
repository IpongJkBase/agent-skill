#!/usr/bin/env ruby
# Instal semua skill agent-skill ke folder custom-skills Muse.
require "fileutils"

REPO = "https://github.com/IpongJkBase/agent-skill.git"
tujuan = File.join(Dir.home, "workspace", "custom-skills")

system("git", "clone", "--depth", "1", REPO) unless Dir.exist?("agent-skill")
FileUtils.mkdir_p(tujuan)
jumlah = 0
Dir.children("agent-skill/skills").sort.each do |nama|
  sumber = File.join("agent-skill", "skills", nama)
  next unless File.exist?(File.join(sumber, "SKILL.md"))
  FileUtils.cp_r(sumber, File.join(tujuan, nama))
  jumlah += 1
end
puts "#{jumlah} skill terinstal ke #{tujuan}"
