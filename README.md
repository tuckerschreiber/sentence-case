# sentence-case

> A rules file for AI coding tools that are tired of watching you write "Get Started".

---

## The Problem

Somewhere, right now, a button says **"Get Started"**.

It's wrong. It's been wrong for years. Nobody has said anything. The designer who wrote it has since left the company. It lives in the codebase like a cursed artifact, silently uppercasing its way through your UI while your users wonder why your app speaks like a Victorian newspaper.

Meanwhile, "Sign In" glares at you from the nav. "Learn More" haunts the landing page. "Delete Account" lurks in settings, dressed for a black-tie event.

**This repo fixes that.** Load it into your AI tool of choice and never think about it again.

---

## Install

```bash
git clone https://github.com/tuckerschreiber/sentence-case
cd sentence-case
chmod +x setup.sh
./setup.sh
```

The setup script will ask which tool you're using and put the right file in the right place. Supports:

| Tool | Config location |
|------|----------------|
| **Claude Code** | `~/.claude/skills/` or `.claude/skills/` |
| **Cursor** | `.cursor/rules/sentence-case.mdc` |
| **GitHub Copilot** | `.github/copilot-instructions.md` |
| **Windsurf** | `.windsurf/rules/sentence-case.md` |
| **Aider** | `CONVENTIONS.md` + `.aider.conf.yml` |
| **Continue.dev** | `.continue/rules/sentence-case.md` |
| **Other** | Copy `INSTRUCTIONS.md` anywhere |

---

## What It Does

Once loaded, your AI tool will:

- **Silently auto-correct** title case violations in UI copy as it writes them — no announcements, no fanfare, just correct copy
- **Know the difference** between "Get Started" (wrong) and "Sign in with GitHub" (fine, GitHub is a proper noun)
- **Respect your config** — if you've deliberately chosen title case for something, declare it in `.sentence-case.md` and it'll leave it alone

You can also ask it to audit existing copy:

> *"Audit this file for sentence case violations"*

It'll find everything, explain each fix, and rewrite them.

---

## The Rules

| ❌ No | ✅ Yes | Why |
|-------|--------|-----|
| Get Started | Get started | It's a button, not a chapter title |
| Sign In | Sign in | Same |
| Learn More | Learn more | Same |
| First Name | First name | Form label, not a proper noun |
| Something Went Wrong | Something went wrong | Errors don't need the ceremony |
| Are You Sure? | Are you sure? | Modal titles aren't headlines |
| Save Changes | Save changes | Button |
| Sign in with GitHub | Sign in with GitHub ✓ | GitHub is a proper noun, relax |
| macOS Settings | macOS Settings ✓ | macOS is a trademark, it stays |

---

## Optional Config

If your team has made deliberate choices that break the rules, create `.sentence-case.md` in your project root:

```markdown
# Sentence Case Exceptions

## Brand names (always preserve)
- Acme Pro

## Deliberate title case (team has voted, motion carried)
- "Get Started" — yes we know, it's our thing, leave it alone

## Feature names treated as proper nouns
- Advanced Analytics
- Smart Sync
```

The AI will read this file and respect whatever's in it. No questions asked. (It may judge you silently.)

---

## Manual Install

If you'd rather not run the script:

**Claude Code (global):**
```bash
mkdir -p ~/.claude/skills/sentence-case
cp SKILL.md ~/.claude/skills/sentence-case/SKILL.md
```

**Cursor:**
```bash
mkdir -p .cursor/rules
cp formats/cursor.mdc .cursor/rules/sentence-case.mdc
```

**GitHub Copilot:**
```bash
mkdir -p .github
cp formats/copilot.md .github/copilot-instructions.md
```

**Windsurf:**
```bash
mkdir -p .windsurf/rules
cp formats/windsurf.md .windsurf/rules/sentence-case.md
```

**Aider:**
```bash
cp INSTRUCTIONS.md CONVENTIONS.md
echo "read: CONVENTIONS.md" >> .aider.conf.yml
```

**Continue.dev:**
```bash
mkdir -p .continue/rules
cp INSTRUCTIONS.md .continue/rules/sentence-case.md
```

---

## FAQ

**Q: What if my designer insists on Title Case?**
A: Show them this repo. If that doesn't work, add it to `.sentence-case.md` as a team exception and document it so future engineers know it was intentional and not just vibes.

**Q: Does this work for languages other than English?**
A: No. Sentence case is already complicated enough in English. You're on your own for German, where every noun gets a capital letter and the language just accepts that.

**Q: My entire codebase is in title case. What do I do?**
A: Ask your AI tool to "audit sentence case violations across the project". Then take a walk. It'll be okay.

**Q: Is this overkill?**
A: Consistency in copy is the difference between a product that feels polished and one that feels like it was built by seven different people over five years who never talked to each other. So: no.

**Q: Why is there a separate file for each tool?**
A: Each tool has its own format and frontmatter requirements. `INSTRUCTIONS.md` is the universal source of truth; everything else is a wrapper around it.

---

## Contributing

Found a case the rules handle wrong? Open an issue. Found a tool that's not supported? PRs welcome — add a file to `formats/` and a case to `setup.sh`.

---

*Built with Claude Code. Zero designers were harmed in the making of this skill.*
