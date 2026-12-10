<!-- Mirror of https://skaleagents.com/resources/pre-deploy-reliability-review . The site is canonical. -->

# Pre-deploy reliability review

A checklist that asks one question before a deploy: if any single component fails, does the service keep serving traffic?

You are about to ship a service and want a short review of the config in the change, not a general architecture talk.

## What you should get

Findings ordered by what would take the service down first, each with the failure it predicts and the field to change.

## Checklist

- More than one replica, spread across zones or nodes.
- Readiness and liveness probes on every serving container.
- The load balancer health check matches the real health endpoint.
- A rolling update with a bounded maxUnavailable, and a graceful shutdown so in-flight requests finish.
- The database has a standby or managed failover, and backups are on.
- Every outbound call has a timeout, so one slow dependency cannot exhaust the workers.
- Migrations are safe to run before or after the code, not only at one moment.
- A rollback path that does not depend on the component being rolled back.
- An alert on a user-visible symptom, not only on CPU.

## Pre-deploy reliability review

Run a pre-deploy reliability review on the change I paste.

Ask one question of every component: if this fails, does the service keep serving traffic?

Use only the files I give you. If a deployment, service, ingress, or database definition is missing, ask for it before you rate that part.

For each finding:
- Name the component and quote the field.
- Say the failure it predicts, in one sentence.
- Give severity as critical, high, medium, or low, and the change as a diff.

Do not apply anything. Skip findings you cannot point at in the text.

If the SkaleAgents MCP server is connected, call scan_iac on the files and review_architecture for the design. If it is not, run: npx -y @skaleagents/swarm scan --changed

## Related resources

- [Single replica review](https://skaleagents.com/resources/single-replica-review.md)
- [Repeatable review notes](https://skaleagents.com/resources/repeatable-review-notes.md)
- [Public database review](https://skaleagents.com/resources/public-database-review.md)

The HTML page is https://skaleagents.com/resources/pre-deploy-reliability-review. Use Actions there to copy the prompt or open it in an assistant.
