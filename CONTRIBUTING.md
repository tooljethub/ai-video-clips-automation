# Contributing

Thanks for helping improve this AI video clips / YouTube Shorts automation
workflow.

## Ground rules

- **Original work only.** Do not submit copyrighted code, clips, music, fonts,
  templates, or text you do not have the right to share under MIT.
- **No secrets.** Never commit API keys, tokens, passwords, cookies, or
  personal data. If you spot one, report the file and line only — never paste
  the value.
- **Free tools, named generically.** Refer to tool categories (free editor,
  free encoder, free speech-to-text) unless a specific tool's licence clearly
  allows the use you describe; always add a licence caution.
- **No platform abuse.** Nothing that automates logins, evades rate limits,
  mass-posts, or violates a platform's terms.
- **Keep the locked profile coherent.** Changes to the frame, caption, hook,
  or cadence rules should update `README.md` and the matching `docs/` file in
  the same pull request, with the reason stated.

## Making a change

1. Fork and create a branch: `docs/<topic>`, `skills/<name>`, or `fix/<topic>`.
2. Keep edits small and verifiable. Update `CHANGELOG.md` under `[Unreleased]`.
3. Run the checks:

   ```bash
   bash tests/verify.sh
   ```

4. Open a pull request describing what changed, why, and how you verified it.

## Skill contributions

New skills live in `skills/<skill-name>/SKILL.md` with front matter (`name`,
`description`), a "When to use" section, numbered steps, inputs/outputs, and a
short checklist. Keep each skill self-contained and free of secrets.
