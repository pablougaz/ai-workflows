# Upstream provenance

Adapted from `mattpocock/skills` at commit
`4ae2317ddb22b046e26455e4f9c9b3aaaf62212d` (plugin version 1.3.2):

- `skills/engineering/grill-with-docs/SKILL.md`: composes grilling and domain modeling.
- `skills/productivity/grilling/SKILL.md`: decision tree, prerequisite frontier, numbered rounds,
  recommendations and explicit shared-understanding confirmation.
- `skills/engineering/domain-modeling/`: `SKILL.md`, `GLOSSARY-FORMAT.md`,
  `ADR-FORMAT.md` define domain
  language, code contradictions, lazy documents and selective ADRs.

Source: https://github.com/mattpocock/skills/tree/4ae2317ddb22b046e26455e4f9c9b3aaaf62212d

The XP adaptation bundles the relevant behavior rather than calling the
upstream skills at runtime. It adds persisted Q&A/tree state, revision-bound
approval, partial-answer and changed-prerequisite handling, and an XP planner
handoff. Repository facts use available inspection tools without requiring
subagents. It retains the XP package's story/task and evidence contracts.

The upstream MIT license is reproduced in `upstream-license.txt` and applies
to the adapted portions. Upgrading the separately installed Matt Pocock
bundle does not silently change this adaptation.
