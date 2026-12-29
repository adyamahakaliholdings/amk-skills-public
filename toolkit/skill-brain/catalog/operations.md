# Catalog: operations (7 skills)

Format: name | what it does | repo key | path inside repo
Fetch with: scripts/fetch_skill.sh REPO_KEY PATH

- business-operations-skills | Route internal operations requests to the right BizOps skill: process, vendors, capacity, internal comms, SOPs, procurement. Use whenever the user asks where the... | lib | business-operations/skills/business-operations-skills
- capacity-planner | Size an ops or support team and plan headcount: Erlang C queue models, utilization risk, hiring order. Use whenever the user asks how many agents or staff they need, if... | lib | business-operations/skills/capacity-planner
- internal-comms | Use when announcing a reorg, tool rollout, policy change, leadership change, layoff or acquisition internally. Builds the announcement with... | lib | business-operations/skills/internal-comms
- knowledge-ops | Use when writing, checking or cleaning up SOPs and runbooks. Generates them with sop_generator.py, checks 5W2H completeness and links with runbook_validator.py and... | lib | business-operations/skills/knowledge-ops
- process-mapper | Use when documenting an end-to-end business process (procurement, onboarding, handoffs) and finding where work waits. Maps it with process_documenter.py, measures stages... | lib | business-operations/skills/process-mapper
- procurement-optimizer | Cut spend on software and suppliers: SaaS audit, category spend review, slow purchasing cycles, supplier consolidation. Use whenever the user asks which tools or vendors... | lib | business-operations/skills/procurement-optimizer
- vendor-management | Use when scoring or auditing vendors: scorecards, SLA compliance and service credits, third-party risk tier or a tier-1 vendor review. Runs vendor_scorer.py,... | lib | business-operations/skills/vendor-management
