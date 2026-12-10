<!-- Mirror of https://skaleagents.com/resources/open-ingress-rule-review . The site is canonical. -->

# Open ingress rule review

A checklist for catching a 0.0.0.0/0 ingress rule in a Terraform change before it merges.

An open ingress rule slipped through a deploy, and you want a check on the branch before the next merge.

## What you should get

Each rule open to the world in the change, with the port it opens, what sits behind it, and the line it is on.

## Checklist

- An ingress rule allows 0.0.0.0/0 or ::/0, and the diff shows the from and to port.
- The port is a management or data port (22, 3389, 3306, 5432, 6379, 9200, 27017), not 80 or 443 behind a load balancer.
- A security group accepts traffic from another group that is itself open.
- A private-looking rule is attached to a resource in a public subnet.
- A managed database, cache, or search cluster has a public access flag.
- The same change adds a wildcard IAM action, an unencrypted store, or a committed secret.
- Run npx -y @skaleagents/swarm scan --changed --fail-on high in CI, so the next one fails the build.

## Open ingress rule review

Review the Terraform or CloudFormation change I paste for ingress rules open to the internet.

Use only the files I give you. If the resource a rule is attached to is missing, ask for it before you rate the finding.

For each rule:
- Quote the rule and the line.
- State the port range and what listens behind it.
- Say whether the rule is reachable, based on the subnet and route table in the files.
- Give one change, and how to confirm it after apply.

Then list anything else in the same change that usually travels with it: IAM wildcards, unencrypted storage, committed secrets.

If the SkaleAgents MCP server is connected, call scan_iac on the changed files. If it is not, run: npx -y @skaleagents/swarm scan --changed --fail-on high

## Related resources

- [Public exposure review](https://skaleagents.com/resources/public-exposure-review.md)
- [Public database review](https://skaleagents.com/resources/public-database-review.md)
- [Repeatable review notes](https://skaleagents.com/resources/repeatable-review-notes.md)

The HTML page is https://skaleagents.com/resources/open-ingress-rule-review. Use Actions there to copy the prompt or open it in an assistant.
