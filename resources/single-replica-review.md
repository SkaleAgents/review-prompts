<!-- Mirror of https://skaleagents.com/resources/single-replica-review . The site is canonical. -->

# Single replica review

A checklist for finding the deploy settings that turn one failed replica into a full outage.

You are about to deploy a service and want to know what happens when the one replica serving traffic goes down.

## What you should get

A short list of single points of failure in the manifest, each with the field that causes it and the change that removes it.

## Checklist

- A workload sets replicas to 1, or leaves replicas unset, with no autoscaler that raises it.
- A serving container has no readiness probe, so traffic reaches a process that cannot answer yet.
- A long-running container has no liveness probe, so a hung process is never restarted.
- The deploy strategy is Recreate, or a rolling update allows every pod to be unavailable at once.
- Sessions, uploads, or queue state live on the instance's local disk and vanish with it.
- Replicas sit in one zone or on one node, so they fail together.
- The database or cache behind the service is a single node with no failover.

## Single replica review

Review the deploy files I paste for single points of failure.

Use only the manifests and infrastructure files I give you. If the autoscaler, the database definition, or the ingress lives in another file, ask for it before you call the service redundant.

For each finding:
- Quote the resource and the field.
- Say what fails when that one component goes down.
- Give one change as a diff, and how to confirm it after apply.

Order findings by what takes the service down first. Skip anything you cannot point at in the text.

If the SkaleAgents MCP server is connected, call scan_iac on the files first. If it is not, run: npx -y @skaleagents/swarm scan <path>

## Related resources

- [Kubernetes single point of failure review](https://skaleagents.com/resources/kubernetes-single-point-of-failure-review.md)
- [Pre-deploy reliability review](https://skaleagents.com/resources/pre-deploy-reliability-review.md)
- [AI workload cost and latency review](https://skaleagents.com/resources/ai-workload-cost-latency-review.md)

The HTML page is https://skaleagents.com/resources/single-replica-review. Use Actions there to copy the prompt or open it in an assistant.
