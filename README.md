<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/logo-light.png">
  <img alt="Skills" src="docs/images/logo-light.png" width="300">
</picture>

# Skills for people who have to live with the result

[![CI](https://github.com/cpo-labs/skills/actions/workflows/ci.yml/badge.svg)](https://github.com/cpo-labs/skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

My agent skills, from daily work with [Claude Code](https://code.claude.com/docs/en/skills).

An agent that writes code fast also makes the wrong decision fast. These eight
skills slow it down where that matters: before the plan is fixed, when a decision
is open, and when a session ends. The rest of the time they stay out of the way.

They are small, independent of each other, and plain Markdown. Take one, change
it, make it yours.

## Install in 30 seconds

```bash
npx skills@latest add cpo-labs/skills
```

Pick the skills you want, start a new session, done. The installer is
[skills.sh](https://skills.sh) and works with other agents too.

<details>
<summary><strong>Without npx</strong></summary>

```bash
git clone https://github.com/cpo-labs/skills.git
cd skills
./install.sh
```

This copies all eight into `~/.claude/skills/`. A skill you already have under the
same name is skipped, never overwritten. To install only one:

```bash
mkdir -p ~/.claude/skills
cp -R skills/baton ~/.claude/skills/
```

</details>

## Which one do I need?

| When this happens | Use | What you get |
|---|---|---|
| The plan sounds fine, but you have a bad feeling about it | [plan-interview](skills/plan-interview/SKILL.md) | One question at a time, each with a recommendation, until nothing important is open |
| You have one sentence and want to build | [blueprint](skills/blueprint/SKILL.md) | Goal, non-goals, assumptions, phases with visible results, risks |
| Two options, both plausible | [council](skills/council/SKILL.md) | Four voices that disagree on purpose, then a recommendation |
| The session is getting long | [baton](skills/baton/SKILL.md) | A handoff file with the state and exactly one next step |
| The agent forgets what you decided last week | [elephant](skills/elephant/SKILL.md) | Project memory as plain files: one fact per file, one index |
| A new repository, and nobody knows where things go | [projekt-init](skills/projekt-init/SKILL.md) | A small skeleton for vision, brief, agent instructions and memory |
| AI text that does not sound like you | [voiceprint](skills/voiceprint/SKILL.md) | A `VOICE.md` taken from your own writing, with evidence for every claim |
| Every generated page looks different | [brandkit](skills/brandkit/SKILL.md) | `DESIGN.md` and `VOICE.md` as the binding source for every render |

They combine well: `plan-interview` before `blueprint`, `voiceprint` as input for
`brandkit`, `baton` at the end of each session.

## Use

Say what you want, and Claude picks the skill from its description. Or call it by
name:

```
/plan-interview I want to move our file uploads to S3
/blueprint a CLI that finds duplicate photos and moves them to a review folder
/council monorepo or two repositories?
/baton save
```

A handoff file from `baton` looks like this:

```markdown
# Baton: invoice import
Date: 2026-06-11

## State
- Parser implemented in `src/parse.ts`, covered by `tests/parse.test.ts`
- Upload handler exists in `src/routes/upload.ts` but does not call the parser yet

## Next step
Wire `parseInvoice()` into the upload handler in `src/routes/upload.ts`
```

## Before you install

A skill is an instruction to your agent. Read it first, as you would read a shell
script from the internet. These are short enough for that: each is one file of
about 130 to 210 lines.

## Credits

`council` is adapted from [affaan-m/ECC](https://github.com/affaan-m/ECC) by Affaan
Mustafa (MIT), see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). The other
seven were written at [AppSales Labs](https://labs.appsales-consulting.de).

## More

I write about what works with agents, and what does not, on
[Better Call Salt](https://labs.appsales-consulting.de/salt/en/).

## License

[MIT](LICENSE)
