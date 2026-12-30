# <Specification title>

**Status:** Confirmed
**Source:** <path or conversation reference to the confirmed understanding>
**Target:** <project and slug>

## Problem Statement

<Describe the problem from the affected user's or actor's perspective.>

## Proposed Solution

<Describe the intended outcome and how it addresses the problem.>

## User Stories

1. As an <actor>, I want <capability>, so that <benefit>.

<Add one story for each meaningful actor-facing behavior.>

## Implementation Decisions

- <Module or domain behavior to add or change>
- <Interface or contract that callers rely on>
- <Relevant schema, integration, or interaction decision>

Do not include incidental file paths or implementation details that the
confirmed understanding did not settle.

## Test Seam

**Primary seam:** <highest existing or newly proposed seam>

**Observable behavior:** <what a test can verify through that seam>

**Prior art:** <similar tests or test patterns already in the repository>

## Testing Decisions

- <Behavior that must be covered>
- <Important edge case>
- <Test level and fixture approach>

Test externally observable behavior rather than implementation details.

## Open Assumptions and Extension Seams

### <Open assumption>

**Current assumption:** <what planning assumes now>  
**Possible change:** <what a later answer could change>  
**Extension seam:** <policy, rule, interface, or other focused replacement point>

## Out of Scope

- <Explicit non-goal>

## Further Notes

<Context that helps implementation without becoming a new requirement.>
