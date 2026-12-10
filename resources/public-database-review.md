<!-- Mirror of https://skaleagents.com/resources/public-database-review . The site is canonical. -->

# Public database review

A checklist for finding every path that makes a database reachable from the internet in a deploy change.

You are about to push a Terraform or deploy change that touches a database, a security group, or a subnet.

## What you should get

Every route from the internet to the database in the change, with the line that opens each one and the order to close them.

## Checklist

- A database sets publicly_accessible to true, or enables public network access on its managed service.
- A security group rule opens a database port (3306, 5432, 6379, 9200, 27017) to 0.0.0.0/0 or ::/0.
- A database group accepts traffic from an application group that is itself open to the internet.
- The database sits in a subnet whose route table sends 0.0.0.0/0 to an internet gateway.
- A cache or search cluster has a public endpoint.
- A password or connection string is committed next to the exposure.
- Deletion protection, backups, and multi-zone failover are off on the same database.

## Public database review

Review the infrastructure change I paste for anything that makes a database reachable from the internet.

Use only the files I give you. Read the database, security group, subnet, and route table together. If one of them is missing, ask for it before you name a finding.

For each path:
- Quote the resource and the line that opens it.
- Name the other resources the path depends on, such as the security group and the route.
- Say which fix closes the path, and which fixes are only needed if the first one is skipped.

Report the paths as one list, not one list per resource. Skip style notes.

If the SkaleAgents MCP server is connected, call scan_iac on the changed files first. If it is not, run: npx -y @skaleagents/swarm scan --changed

## Related resources

- [Open ingress rule review](https://skaleagents.com/resources/open-ingress-rule-review.md)
- [Public exposure review](https://skaleagents.com/resources/public-exposure-review.md)
- [Pre-deploy reliability review](https://skaleagents.com/resources/pre-deploy-reliability-review.md)

The HTML page is https://skaleagents.com/resources/public-database-review. Use Actions there to copy the prompt or open it in an assistant.
