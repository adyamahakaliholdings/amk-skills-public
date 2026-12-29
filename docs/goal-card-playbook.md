# For you (humans): Goal Card playbook

A Goal Card is a short recipe for your agent. You say what good looks like. Your agent builds it and checks the work. You show up at the end.

## 1. Write down what "done" means
Like a teacher's marking sheet, given before the test. Write the finished result in one sentence and 3 to 6 checks you can see. Without this, "make it better" means something different to everyone.

`Use big-three to turn my idea into a Goal Card with four checks we can mark pass or fail. Explain it like I am five.`

## 2. One job per branch
A branch is a side copy of the code. A pull request asks to add that side copy back. Give each job its own branch and draft pull request, so if one change breaks something, you can drop just that one.

`Use big-three-loop to do only the job on this Goal Card, on its own branch, and open a draft pull request. Do not merge.`

## 3. Put your house rules on the wall
`AGENTS.md` is a short rules file at the top of your project. Your agent reads it every time, so you do not have to repeat yourself. Keep it to one page: how to run tests, and hard limits like never merging without your OK.

`Use big-three to write a one-page AGENTS.md for my project. Ask me about my limits first.`

## 4. Preview before live
A preview is a practice copy, like a dress rehearsal. Look at it before real people do.

`Use big-three-review to check the preview. Show me proof for every check on the Goal Card, and do not merge without my OK.`

## Copy-paste Goal Card

```markdown
# Goal Card: <Project> - <Single Outcome>

**Goal:** <One sentence naming the exact finished result, delivered as a draft pull request.>

## Checks (all must pass)
- [ ] <Check 1>
- [ ] <Check 2>
- [ ] <Check 3>
- [ ] Works on a computer and on a phone (if it has screens)

## Rules
- Build, check every item, fix failures, and repeat without waiting for me.
- Stop only when every check passes, or when you need a decision only I can make.
- Never merge to production or send anything to customers without my OK.
- Ask before a cloud robot touches the code.
```

## Practice
Pick one small change. Write four checks for it in 60 seconds. If you cannot tell whether a check passed just by looking or running something, make it clearer.

## For your agent: the toolbox.

Your agent uses `goal-card-loop` to follow the card and opens other tools from [`toolkit/INDEX.md`](../toolkit/INDEX.md) when big-three routes it there. **You do not need to read or learn those tools.** If a build or merge check is missing, that never means "yes, merge." The agent asks you first.

[Back to start](../README.md)
