<!-- Mirror of https://skaleagents.com/resources/kubernetes-spof-linter-or-ai-review . The site is canonical. -->

# Kubernetes SPOF check: linter or AI review

What kube-score, Polaris and KubeLinter already check for single points of failure in Kubernetes manifests, and what an AI review adds on top of them.

You searched for a tool that finds single points of failure in a Kubernetes deployment config, and you want to know whether to run a linter, an AI review, or both.

## What you should get

A split between what a linter should gate in CI and what an assistant should read across files, plus a prompt that reviews your manifests and your linter output together.

## Checklist

- Run a Kubernetes linter in CI on every manifest. kube-score, Polaris and KubeLinter each flag a Deployment with too few replicas, a missing PodDisruptionBudget, and missing readiness and liveness probes.
- Spread is covered too: kube-score and KubeLinter check podAntiAffinity, and kube-score and Polaris check topology spread constraints.
- Pick the replica threshold on purpose. kube-score wants at least 2 replicas by default, Polaris fails a Deployment with only one, and KubeLinter's minimum-three-replicas wants 3.
- Treat the linter as the gate. Fixed rules give the same answer on every run, which an assistant does not.
- Use an AI review for what spans files and objects: a single-node database or cache, one load balancer, state on local disk, and whether a finding matters for this service.
- Paste the linter output into the review and ask for only what the linter did not check, so the two do not repeat each other.
- Re-run both after the fix, and keep an accepted finding in a baseline with a reason instead of ignoring it in the log.

## What the review reads, and what it does not prove

Coverage is read from each project's own check list on 10 December 2026: the kube-score check list, the Polaris reliability checks, and the KubeLinter checks. Check lists change, so confirm the rule names in the project docs. Kubescape's control library has readiness and liveness probe controls (C-0018 and C-0056), and its control names show none for replica count, PodDisruptionBudget, or spread, so confirm in its docs before you rely on it for those. Other scanners are not compared here. The SkaleAgents scanner checks three of these items by rule: a single replica with no autoscaler (K8S011), a missing readiness probe (K8S009), and a missing liveness probe (K8S010). That is fewer rules than any of the three linters. What SkaleAgents adds is the review prompt, which you run in your own assistant on Kubernetes and Terraform together, and an MCP tool that applies the same rules in your editor. The linters read Kubernetes objects. A single-node database defined in Terraform is outside what they read.

## Tools to use with it

- [kube-score check list](https://github.com/zegl/kube-score/blob/master/README_CHECKS.md): Replicas, PodDisruptionBudget, host anti-affinity, topology spread, probes, rolling update.
- [Polaris reliability checks](https://github.com/FairwindsOps/polaris/blob/master/docs/checks/reliability.md): Missing replicas, PodDisruptionBudget, topology spread, readiness and liveness probes.
- [Kubescape controls](https://github.com/kubescape/regolibrary/tree/master/controls): The control library, including the readiness and liveness probe controls.
- [KubeLinter checks](https://github.com/stackrox/kube-linter/blob/main/docs/generated/checks.md): Minimum replicas, anti-affinity, probes, PodDisruptionBudget settings.
- [Kubernetes single point of failure review](https://skaleagents.com/resources/kubernetes-single-point-of-failure-review): The checklist and prompt this page builds on.

## Review manifests and linter output together

Review the Kubernetes manifests I paste for single points of failure, alongside the linter output I paste.

Use only the manifests and the linter output I give you. If I did not paste linter output, say so and review the manifests alone.

1. List what the linter already reported, in one line each. Do not expand on those.
2. List single points of failure the linter did not report: a database, cache, or queue that is one pod or one node, one load balancer or ingress controller in front of everything, state on emptyDir or local disk, replicas that can share one node or zone, and a rolling update that can take every pod down.
3. For each item in step 2, quote the resource and the field, say what fails when that one component goes down, and give one change as a diff.
4. End with a list headed "Not shown in these files": live replica counts, node and zone layout, and managed database failover.

Do not call the service safe, and do not repeat a linter finding as if you found it.

If the SkaleAgents MCP server is connected, call scan_iac on the manifests first and report its rule ids. If it is not, run: npx -y @skaleagents/swarm scan <path>

## Related resources

- [Kubernetes single point of failure review](https://skaleagents.com/resources/kubernetes-single-point-of-failure-review.md)
- [Single replica review](https://skaleagents.com/resources/single-replica-review.md)
- [Pre-deploy reliability review](https://skaleagents.com/resources/pre-deploy-reliability-review.md)

The HTML page is https://skaleagents.com/resources/kubernetes-spof-linter-or-ai-review. Use Actions there to copy the prompt or open it in an assistant.
