<!-- Mirror of https://skaleagents.com/resources/kubernetes-single-point-of-failure-review . The site is canonical. -->

# Kubernetes single point of failure review

A checklist and prompt for an AI review of a Kubernetes deployment config: one replica, no disruption budget, no spread, no readiness probe, one database or load balancer.

You are about to deploy to Kubernetes and want an AI tool to read the manifests for anything that takes the service down when one pod, node, or zone fails.

## What you should get

Findings ordered by what fails first, each with the field, the failure it predicts, and the change as a diff, plus a plain list of what the files could not show.

## Checklist

- A Deployment or StatefulSet sets replicas to 1, or leaves replicas unset, with no HorizontalPodAutoscaler that targets it.
- No PodDisruptionBudget matches the pods, so a node drain can evict every replica at once.
- No podAntiAffinity and no topologySpreadConstraints, so all replicas can land on one node or one zone.
- A serving container has no readiness probe, so traffic reaches a pod that cannot answer yet. A long-running container has no liveness probe.
- The rolling update lets maxUnavailable equal the replica count, or the strategy is Recreate.
- One Ingress, Service of type LoadBalancer, or ingress controller pod fronts everything, and the load balancer health check does not match a real endpoint.
- The database, cache, or queue behind the service is one pod or one node, or its volume is tied to one node, with no failover.
- Sessions or uploads sit on emptyDir or the container's local disk and vanish when the pod restarts.

## What the review reads, and what it does not prove

The review reads the manifests, Helm output, and Terraform you paste or point the scanner at. It does not read the live cluster. It cannot see replica counts an autoscaler sets at runtime, how many nodes or zones you really have, or whether a managed database fails over. The SkaleAgents scanner checks three of the items above by rule: a single replica with no autoscaler (K8S011), a missing readiness probe (K8S009), and a missing liveness probe (K8S010). The assistant reads the rest from the text you paste, so treat those findings as a reading of the files, not a scan result. A clean answer means the files show no single point of failure. It does not prove the service survives one. Test that with a node drain or a failover drill.

## Tools to use with it

- [Probe and limit reviewer](https://skaleagents.com/bot-directory/01a1118c-8e3e-73ae-bd39-9fee3949f337): A published reviewer for probes and resource limits that you can run in your own assistant.
- [Kubernetes manifest reviewer](https://skaleagents.com/bot-directory/01a1118c-8e38-7017-b05b-2b142a2c04c0): A published reviewer for the rest of a Kubernetes manifest.
- [MCP config](https://skaleagents.com/mcp-config): Connect the SkaleAgents MCP server so the assistant can call scan_iac and review_architecture.

## Kubernetes single point of failure review

Review the Kubernetes deployment config I paste for single points of failure.

Use only the manifests, Helm output, and Terraform I give you. If the HorizontalPodAutoscaler, PodDisruptionBudget, Ingress, or database definition is in another file, ask for it before you call the service redundant.

Check each workload for:
- replicas, and whether an autoscaler targets it
- a PodDisruptionBudget that matches its pods
- podAntiAffinity or topologySpreadConstraints
- readiness and liveness probes
- rollingUpdate maxUnavailable, or a Recreate strategy
- one load balancer or ingress controller in front of everything
- a database, cache, or queue that is one pod or one node
- state on emptyDir or local disk

For each finding:
- Quote the resource and the field.
- Say what fails when that one pod, node, or zone goes down.
- Give one change as a diff, and how to confirm it after apply.

Order findings by what takes the service down first. End with a list headed "Not shown in these files" that names what you could not check, such as live replica counts, node and zone layout, and managed database failover. Do not call the service safe.

If the SkaleAgents MCP server is connected, call scan_iac on the manifests first and report its rule ids. If it is not, run: npx -y @skaleagents/swarm scan <path>

## Related resources

- [Kubernetes SPOF check: linter or AI review](https://skaleagents.com/resources/kubernetes-spof-linter-or-ai-review.md)
- [Single replica review](https://skaleagents.com/resources/single-replica-review.md)
- [Pre-deploy reliability review](https://skaleagents.com/resources/pre-deploy-reliability-review.md)

The HTML page is https://skaleagents.com/resources/kubernetes-single-point-of-failure-review. Use Actions there to copy the prompt or open it in an assistant.
