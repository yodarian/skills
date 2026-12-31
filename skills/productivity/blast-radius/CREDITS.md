# Credits

This skill is an original implementation shaped by:

- [Merge Danger](https://github.com/mattpocock/skills/blob/main/skills/engineering/pr/SKILL.md)
  in Matt Pocock's PR skill, especially its one-way and two-way door framing.
- [Blast Radius](https://github.com/cursor/plugins/blob/main/pstack/skills/blast-radius/SKILL.md)
  by Poteto (Lauren), especially its focus on proving the safety fact beyond
  the visible diff, and its five-step evidence ladder from an unsupported claim
  up to a reproduction in the running application.

The evidence level names, the up-front classification of the change as narrow,
contained, wide, or systemic, the fixed surface map, and the report format are
original. The one-way and two-way door framing follows Matt Pocock's PR skill;
only the halt when a one-way door is unproven is original. The report omits
Cursor's multi-model `arena` step, its `unslop` pass over the write-up, its
instruction to strip private data, and its instruction to paste the script
output. It also omits the PR-body template from the PR skill.
