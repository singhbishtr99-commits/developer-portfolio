# DeveloperPortfolio Capstone: Step-by-Step Guide

Do this on YOUR Linux machine (the faculty verify YOUR hardware). The ZIP I gave you has every file pre-written; you only fill in your details.

## Step 0: Replace the placeholders (do this once)

These words appear in the files and must be replaced with your real details:
`YOUR_NAME`, `YOUR_ROLL_NO`, `YOUR_UNIVERSITY`, `YOUR_BATCH`, `YOUR_USERNAME`, `YOUR_LINKEDIN_ID`, plus `YOUR_CERTIFICATION`, `YOUR_TRACK`, `YOUR_FOCUS_AREAS` in the roadmap.

After you clone the repo (Step 1), find them all with:
```bash
grep -rn "YOUR_" .
```
Quick replace (edit the values first):
```bash
sed -i 's/YOUR_NAME/Asha Verma/g; s/YOUR_ROLL_NO/23CS101/g; s/YOUR_UNIVERSITY/ABC University/g; s/YOUR_BATCH/2026-2030/g; s/YOUR_USERNAME/ashaverma/g; s/YOUR_LINKEDIN_ID/asha-verma/g' README.md index.html ShellScripts/*.sh Portfolio/learning_roadmap.md
```

## Step 1: Create and clone the repository

1. GitHub → New repository → name exactly **DeveloperPortfolio** → **Public** → Create.
2. In your terminal:
```bash
cd ~
git clone https://github.com/<your-username>/DeveloperPortfolio.git
cd DeveloperPortfolio
git config user.name "Your Name"
git config user.email "you@example.com"
```
3. Unzip my ZIP and copy everything into this folder (keep the folder layout). Then rename:
```bash
mv _gitignore .gitignore   # only if your copy came as _gitignore
mkdir -p Linux ShellScripts API Portfolio Screenshots
```
4. Install tools: `sudo apt install curl jq -y`

First commit:
```bash
git add .gitignore README.md && git commit -m "chore: add gitignore and README"
git push -u origin main
```

## Step 2: Q1 Linux (25 marks)

Run these and read the values:
```bash
lscpu | grep -E "Model name|^CPU\(s\)"
free -h
lsblk -d -o NAME,SIZE,ROTA,TYPE      # ROTA 0 = SSD, 1 = HDD
cat /etc/os-release | head -3
uname -a
```
Open `Linux/system_profile.md` and replace every `<...>` in the table with your values. The binary section is already filled in (75 = 1001011, 110101 = 53); read it and make sure you understand it, since faculty may ask.

Create the command output file:
```bash
: > Linux/commands_output.txt
echo "### ls -la ~" >> Linux/commands_output.txt;      ls -la ~ >> Linux/commands_output.txt
echo "### ps aux | head -10" >> Linux/commands_output.txt; ps aux | head -10 >> Linux/commands_output.txt
echo "### df -h" >> Linux/commands_output.txt;          df -h >> Linux/commands_output.txt
echo "### free -h" >> Linux/commands_output.txt;        free -h >> Linux/commands_output.txt
```
Commit:
```bash
git add Linux/ && git commit -m "docs: add system profile and Linux command outputs" && git push
```

## Step 3: Q2 Shell scripts (25 marks)

The scripts are ready (I tested both). Make sure your name and roll number are in them (Step 0).
```bash
chmod +x ShellScripts/*.sh
./ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh ~/DeveloperPortfolio
```
- Take a screenshot of the backup success message and save it as `Screenshots/backup_demo.png`.
- Also test the error cases for the faculty: `./ShellScripts/backup.sh` (prints Usage) and `./ShellScripts/backup.sh /nope` (prints error).
```bash
git add ShellScripts/ && git commit -m "feat: add sysinfo and backup shell scripts"
git add Screenshots/backup_demo.png && git commit -m "docs: add backup demo screenshot"
git push
```

## Step 4: Q3 GitHub and API (25 marks)

```bash
curl https://api.github.com/users/<your-username> > API/github_profile.json
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
cat API/sample_posts.json | jq length
```
Optional, to see status codes for your summary:
```bash
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/<your-username>   # 200
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/this-user-does-not-exist-12345   # 404
```
`API/api_summary.md` is pre-written. Read it and reword the REST API paragraph in your own words (the task says "in your own words"; copying will look like plagiarism).
```bash
git add API/ && git commit -m "data: add GitHub and JSONPlaceholder API responses and summary" && git push
```
Part A checklist: the repo needs **at least 8 commits** with prefixes (feat:, docs:, chore:, data:). Check with `git log --oneline`. If you have fewer than 8 by the end, make real small commits (for example, separate commits for the resume, roadmap, screenshots, website, README updates) rather than empty ones.

## Step 5: Q4 Portfolio (25 marks)

**A. Resume (5):** make a one-page resume in Word or Google Docs, export it to `Portfolio/resume.pdf`. It must have: header with your LinkedIn and GitHub URLs, education, technical skills, and a project entry "DeveloperPortfolio" with the GitHub link.
```bash
git add Portfolio/resume.pdf && git commit -m "docs: add technical resume PDF"
```

**B. Roadmap (5):** edit `Portfolio/learning_roadmap.md`: pick your track and one certification.
```bash
git add Portfolio/learning_roadmap.md && git commit -m "docs: add personalised learning roadmap"
```

**C. Profiles (5):**
- GitHub: profile photo, bio with university + 2 skills, a profile README repo (create a repo named exactly your username, with a skills table and project links), pin DeveloperPortfolio.
- LinkedIn: photo, headline with university + 2 skills, education filled, DeveloperPortfolio added as a project with the GitHub link.
- Screenshots: `Screenshots/github_profile.png` and `Screenshots/linkedin_profile.png`.
```bash
git add Screenshots/ && git commit -m "docs: add GitHub and LinkedIn profile screenshots"
```

**D. GitHub Pages (10):** `index.html` is ready. After replacing placeholders:
```bash
git add index.html && git commit -m "feat: add GitHub Pages portfolio website" && git push
```
Then GitHub → Settings → Pages → Source: Deploy from a branch → main → / (root) → Save. Wait 2 to 3 minutes and open `https://<username>.github.io/DeveloperPortfolio`.

## Step 6: Final checks before evaluation

```bash
git log --oneline          # 8 or more conventional commits
ls                         # Linux ShellScripts API Portfolio Screenshots README.md index.html
grep -rn "YOUR_" .         # must print nothing
git status                 # clean, everything pushed
```
- README links to GitHub and LinkedIn and shows all three screenshots (they must exist in `Screenshots/`).
- Repo is Public; the folders are visible on GitHub.
- Keep terminals and browser tabs open for the live check: git log, running both scripts, the live website, GitHub and LinkedIn profiles.

## Suggested commit order (gets you well past 8 commits)

1. chore: add gitignore and README
2. docs: add system profile and Linux command outputs
3. feat: add sysinfo and backup shell scripts
4. docs: add backup demo screenshot
5. data: add GitHub and JSONPlaceholder API responses and summary
6. docs: add technical resume PDF
7. docs: add personalised learning roadmap
8. docs: add GitHub and LinkedIn profile screenshots
9. feat: add GitHub Pages portfolio website
10. docs: update README with screenshots and links
