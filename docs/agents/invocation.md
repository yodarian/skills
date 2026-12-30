# Skill invocation

Each skill declares who may start it. Use the skill frontmatter and the
relevant harness configuration as the source of truth.

## Human-invoked skills

A human-invoked skill is an explicit workflow choice. The user starts it by
name, and the agent does not select it automatically.

Set `disable-model-invocation: true` in the skill frontmatter. Harnesses that
support an `agents/openai.yaml` file should also set
`policy.allow_implicit_invocation: false` there.

Keep the description short and useful to a person choosing a command. Describe
the job of the skill, not a list of phrases that might trigger it.

## Model-invoked skills

A model-invoked skill may be selected by the agent when the task matches its
purpose. It may also be started explicitly by the user.

Leave `disable-model-invocation` unset. In harnesses that use
`agents/openai.yaml`, leave the implicit-invocation policy enabled. Write the
description for the model: include the situations in which the skill is
useful.

Use model invocation only when the agent can apply the skill without waiting
for a separate human decision. If choosing the skill is itself a meaningful
workflow decision, make it human-invoked.

## Skill dependencies

When a skill needs another model-invoked skill, instruct the agent to call the
Skill tool with the required skill name. Do not rely on a markdown link or a
slash-command mentioned in prose to perform the call.

Call the Skill tool separately for each dependency. A human-invoked skill
cannot be called by another skill; tell the user to start it instead.

## Domain context

Reading a project's glossary is ordinary context gathering. It becomes a
domain-modeling activity only when the agent actively challenges terminology,
tests it against examples, and records the resulting decisions or glossary
changes.
