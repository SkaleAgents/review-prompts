<!-- Mirror of https://skaleagents.com/resources/app-and-infra-review-checklist . The site is canonical. -->

# App and infrastructure review checklist

One reusable checklist for the files a change touches in an app repository: infrastructure, CI, dependencies, and committed secrets.

Your chat reviews differ from run to run, and you want one checklist that covers the app repository and its infrastructure files.

## What you should get

A single findings list for the change, grouped by file type, that you can re-run and compare, with the application logic review kept separate.

## Checklist

- Infrastructure files in the change (Terraform, Kubernetes, CloudFormation, Compose, Dockerfiles) are checked for open ingress, public databases, privilege, and single replicas.
- CI workflow files are checked for scripts that expand issue, pull request, or branch-name text from outside contributors.
- The lockfile is checked for known CVEs, using exact pinned versions and not package.json ranges.
- No file in the change contains a committed key, token, or password.
- Findings carry a rule id and a file location, and accepted ones sit in .skaleagents-baseline.json.
- A team rule that the scanner does not know is added to .skaleagents-rules.json instead of repeated in review comments.
- Application logic, such as authorization and input handling, is reviewed by a person or by the assistant on pasted code. The scanner does not read it.

## App and infrastructure review checklist

Review the change I paste across the application repository and its infrastructure.

Use only the files I give you. Group findings by file type: infrastructure, CI workflows, dependencies, secrets, application code. Say "not provided" for a group when I gave you no files for it.

For each finding:
- Give the rule id if one exists, the file, and the line.
- Say what it exposes or breaks, in one sentence.
- Give one change.

Keep application code findings in their own group and mark them as read from pasted text, because no scanner checked them.

If the SkaleAgents MCP server is connected, call scan_iac on the infrastructure and CI files and scan_dependencies on the lockfile. If it is not, run: npx -y @skaleagents/swarm scan --changed --cves --fail-on high

## Related resources

- [Repeatable review notes](https://skaleagents.com/resources/repeatable-review-notes.md)
- [Dependency CVE scan](https://skaleagents.com/resources/dependency-cve-scan.md)
- [Open ingress rule review](https://skaleagents.com/resources/open-ingress-rule-review.md)

The HTML page is https://skaleagents.com/resources/app-and-infra-review-checklist. Use Actions there to copy the prompt or open it in an assistant.
