# sentence-case

> A Claude Code skill for engineers who are tired of buttons that look like they're attending a formal dinner.

---

## The Problem

Somewhere, right now, a button says **"Get Started"**.

It's wrong. It's been wrong for years. Nobody has said anything. The designer who wrote it has since left the company. It lives in the codebase like a cursed artifact, silently uppercasing its way through your UI while your users wonder why your app speaks like a Victorian newspaper.

Meanwhile, "Sign In" glares at you from the nav. "Learn More" haunts the landing page. "Delete Account" lurks in settings, dressed for a black-tie event.

**This skill fixes that.**

---

## What It Does

Loads into your Claude Code agent and makes it constitutionally incapable of writing "Get Started" without immediately correcting itself to "Get started".

- **Passive mode** — silently auto-corrects title case in UI copy as you write. Like a copy editor who never takes breaks and doesn't charge by the hour.
- **Active mode** — invoke `/sentence-case` to audit a file, or `/sentence-case audit` to go scorched earth on the whole project.
- **Smart** — knows "GitHub" stays "GitHub" and "iPhone" stays "iPhone". It's not a monster.
- **Configurable** — if your brand *actually* decided "Get Started" is your thing (we don't judge), add a `.sentence-case.md` and declare it sacred.

---

## Install

**For a single project** (inflict correctness on your whole team):

```bash
mkdir -p .claude/skills/sentence-case
cp SKILL.md .claude/skills/sentence-case/SKILL.md
```

**For yourself, everywhere, forever** (become the sentence case vigilante you were always meant to be):

```bash
mkdir -p ~/.claude/skills/sentence-case
cp SKILL.md ~/.claude/skills/sentence-case/SKILL.md
```

---

## Usage

Just... write code. Claude will handle it.

Or invoke it directly:

```
/sentence-case          → audit current file
/sentence-case audit    → audit the whole project
```

---

## Optional Config

If your team has Opinions, create `.sentence-case.md` in your project root:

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
| Sign in with GitHub | Sign in with GitHub | GitHub is a proper noun, relax |
| macOS Settings | macOS Settings | macOS is a trademark, it stays |

---

## FAQ

**Q: What if my designer insists on Title Case?**
A: Show them this repo. If that doesn't work, update `.sentence-case.md` and document it as a team decision so future engineers know it was intentional and not just vibes.

**Q: Does this work for languages other than English?**
A: No. Sentence case is already complicated enough in English. You're on your own for German, where every noun gets a capital letter and the language just accepts that.

**Q: My entire codebase is in title case. What do I do?**
A: `/sentence-case audit`. Then take a walk. It'll be okay.

**Q: Is this overkill?**
A: Consistency in copy is the difference between a product that feels polished and one that feels like it was built by seven different people over five years who never talked to each other. So: no.

---

## Contributing

Found a case the skill handles wrong? Open an issue. We take sentence case very seriously here, and also not seriously at all.

---

*Built with Claude Code. Zero designers were harmed in the making of this skill.*
