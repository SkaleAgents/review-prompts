<!-- Mirror of https://skaleagents.com/resources/repeatable-review-notes . The site is canonical. -->

# Repeatable review notes

A checklist for making infrastructure review notes the same on every run, so a recheck shows what is new, fixed, or unchanged.

Your assistant gives a different set of review notes for the same diff, and you cannot tell which ones to trust.

## What you should get

A review setup where findings carry a rule id and a location, accepted findings sit in a baseline, and a recheck reports only the change.

## Checklist

- The review scope is the diff plus the resources it touches, not whatever the assistant retrieved.
- Each finding has a rule id and a file location, not only a paragraph of prose.
- One severity scale is applied by rule, not by tone.
- Run npx -y @skaleagents/swarm scan --write-baseline .skaleagents-baseline.json once, and commit the file.
- Later runs of npx -y @skaleagents/swarm scan --changed --json report only findings that are not in the baseline.
- A finding you accept on purpose has a skaleagents-ignore comment with a reason on the line above it.
- You compare two runs field by field before you trust a new model or a new prompt.

## Repeatable review notes

Review the diff I paste, and make the notes repeatable.

Use only the files I give you. Do not write commentary I did not ask for.

Return findings as a table with these columns: rule id, severity, file and line, resource, and one-sentence finding. Use one severity scale: critical, high, medium, low.

If I give you a previous run, add a Delta column with one of: new, fixed, unchanged. Match findings by rule id, file, and resource, not by wording.

If the SkaleAgents MCP server is connected, call scan_iac on the files and use its rule ids. If it is not, run: npx -y @skaleagents/swarm scan --changed --json

## Related resources

- [Pre-deploy reliability review](https://skaleagents.com/resources/pre-deploy-reliability-review.md)
- [Dependency CVE scan](https://skaleagents.com/resources/dependency-cve-scan.md)
- [App and infrastructure review checklist](https://skaleagents.com/resources/app-and-infra-review-checklist.md)

The HTML page is https://skaleagents.com/resources/repeatable-review-notes. Use Actions there to copy the prompt or open it in an assistant.
