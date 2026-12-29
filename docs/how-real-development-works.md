# For you (humans): How real development works

Real development is a loop: **plan → save small steps → check → preview → share.** Use [big-three](../skills/big-three/SKILL.md) to plan, [big-three-loop](../skills/big-three-loop/SKILL.md) to build, and [big-three-review](../skills/big-three-review/SKILL.md) to check.

1. **Plan.** Measuring before you cut. Write down what you want and what "done" looks like. Without a plan, your agent guesses.
   `Use big-three to plan this job. Tell me what could go wrong, in simple words. Do not build yet.`
2. **Save small steps.** Code is the instructions. A repo is the folder that holds them and their history. A branch is a side copy, like a photocopy you can scribble on. A commit is a saved snapshot, like a save point in a game. A pull request asks to add your side copy back.
   `Use big-three-loop to build this in small steps. Work on a branch, save each working step, and open a draft pull request.`
3. **Check.** A test is a small check that the code still does what it should. CI means those checks run by themselves whenever a change is proposed, like a smoke alarm.
   `Use big-three-review to check this change. Write a test, run it, and show me the output.`
4. **Preview.** A preview is a practice copy of the site. Without it, visitors see the mistake first.
   `Show me a preview and explain what changed. Do not make anything live.`
5. **Share.** Merge means adding your side copy to the main code. You decide when to do this.
   `Use big-three-review one more time. If everything passes, wait for my OK before merging.`

Your agent chooses the tools for each step from [its toolbox](../README.md#for-your-agent-the-toolbox). You do not need to read or learn those.

[Back to start](../README.md)
