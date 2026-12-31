# Phase boundaries

A **phase** is a chunk of work inside a session: the interview, one ticket's
implementation, the review. It ends when the developer thinks "we are done
with that". The **phase boundary** is the gap between two phases, and the only
place this decision belongs. Mid-phase, continue, or split what is left into
subagents. Interrupting a phase makes the agent lose the thread.

## The options

| Option         | What it does                                                                                        |
| -------------- | --------------------------------------------------------------------------------------------------- |
| **Continue**   | Stay in the session. No context switch.                                                             |
| **Clear**      | Empty the context window and start from nothing. The harness's own clear or new-session command.    |
| **`handover`** | Write the conversation into a file that a fresh session, harness, directory, or colleague can read. |
| **Subagent**   | Send a tightly scoped task to a fresh context window and get a report back.                         |

Harnesses may offer a built-in compaction. Treat it as a lossy last resort
that stays in the same session, and prefer `handover` when state must survive.

## The tree

Work top to bottom at the boundary. The first **yes** wins.

1. **Can you continue?** Yes when the next phase needs this phase as a
   **primary source** (the interview feeding the specification, for example),
   or the window has room left for the next phase to fit. Continuing costs
   nothing and loses nothing, so rule it out first.
2. **Is everything here irrelevant to what comes next?** Then **clear**. It is
   the cheapest move. Clearing relevant context loses the reasoning behind
   what was built, and reading the diff back does not return it.
3. **Does the work need to travel?** Use **`handover`** only for a new
   harness, a new directory or repository, a colleague, or a side task forked
   off mid-phase. A handover buys portability. When nothing travels, skip it.
4. **Can the task run unattended?** When it is scoped tightly enough to run
   without steering (an independent review of a diff, for example), send it
   to a **subagent** started with a fresh context window, and leave this
   session untouched.
5. **Otherwise**, stay in the loop: write a **`handover`** for the same
   directory, or use the harness's compaction with an instruction naming what
   the next phase needs.

## Typical boundaries in the Workflow

| Boundary                                         | Usual move                                                                                          |
| ------------------------------------------------ | --------------------------------------------------------------------------------------------------- |
| `workflow-01` to `workflow-02` to `workflow-03`  | Continue. Each reads the previous as a primary source.                                              |
| `workflow-03` to `workflow-04`                   | Clear. The tickets and the specification carry the state.                                           |
| Between two tickets in `workflow-04`             | Clear. A ticket needs only itself and the specification.                                            |
| `workflow-04` to code review of the whole branch | Subagent with a fresh context window.                                                               |
| Implementation to `workflow-05-improve`          | Continue, so the session is still the primary source. After a clear, point it at the session's log. |

## Primary and secondary sources

Every move except continuing turns a **primary source** (the session as it
happened) into a **secondary source** (a summary of it). The trade is always
the same: less noise and more room, in return for lossiness. That is why
continuing is asked first. Pay the lossiness only when staying costs more than
it saves.

## These are judgement calls

Each question has taste in it, and the same boundary can go two ways on two
days. The value is asking in order, at the boundary.
