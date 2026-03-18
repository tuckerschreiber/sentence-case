# Sentence Case Rules for UI Copy

When writing or modifying UI copy, enforce sentence case by default. Auto-correct violations without announcing them.

## When to use sentence case

Apply sentence case to:
- Buttons: "Get started", "Sign in", "Learn more", "Try for free"
- Form labels: "Email address", "First name", "Date of birth"
- Error and success messages: "Something went wrong", "Changes saved"
- Tooltips and helper text
- Modal titles: "Are you sure?", "Delete this item?"
- Toast notifications: "Link copied to clipboard"
- Nav items (common nouns): "Settings", "Dashboard", "Billing"
- Page and section headings (by default)

## When to preserve title case or custom casing

Never change:
- Brand names and trademarks: "Stripe", "GitHub", "macOS", "iPhone", "YouTube"
- Proper nouns: company names, product names, people, places
- Quoted titles of external works (books, films, songs)
- Legal document titles

## Config overrides

If a `.sentence-case.md` file exists in the project root, read it before applying rules. Treat anything listed there as a declared exception — preserve it as written.

## Examples

| Wrong | Right | Why |
|-------|-------|-----|
| Get Started | Get started | Button text |
| Sign In | Sign in | Button / nav |
| Learn More | Learn more | CTA |
| First Name | First name | Form label |
| Something Went Wrong | Something went wrong | Error message |
| Are You Sure? | Are you sure? | Modal title |
| View All | View all | Link / button |
| Save Changes | Save changes | Button |
| Sign in with GitHub | Sign in with GitHub | GitHub is a proper noun — leave it |
| macOS Settings | macOS Settings | macOS is a trademark — leave it |

## Audit command

When asked to audit copy (e.g. `/sentence-case` or "audit sentence case"), scan the target file(s) for violations, report each one with: original → corrected + one-line reason, then rewrite them all.
