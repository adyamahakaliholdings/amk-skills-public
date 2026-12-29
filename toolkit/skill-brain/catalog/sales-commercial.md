# Catalog: sales-commercial (13 skills)

Format: name | what it does | repo key | path inside repo
Fetch with: scripts/fetch_skill.sh REPO_KEY PATH

- business-growth-skills | Use when a growth request needs routing between customer-success-manager, sales-engineer, revenue-operations and contract-and-proposal-writer. | lib | business-growth/skills/business-growth-skills
- channel-economics | Use for a direct vs partner channel review: fully loaded cost to serve, channel ROI and the best channel mix under constraints. Runs cost_to_serve_calculator.py,... | lib | commercial/skills/channel-economics
- commercial-forecaster | Use when building a bookings, ARR, pipeline or NRR forecast, or a commit, best-case and pipeline board number. Forecasts with bookings_forecaster.py, projects cohorts... | lib | commercial/skills/commercial-forecaster
- commercial-policy | Use when writing or revising discount rules: discount matrix, approver thresholds, exception flows and the deal framework sales works under. Builds the matrix with... | lib | commercial/skills/commercial-policy
- commercial-skills | Use when a commercial request needs routing (pricing, deal review, discounts, partners, channels, policy, RFPs, forecasts): 'review this deal', 'should we discount'.... | lib | commercial/skills/commercial-skills
- contract-and-proposal-writer | Use when drafting a freelance contract, proposal, SOW, NDA or MSA for US, EU, UK or DACH jurisdictions. Writes structured Markdown with docx conversion steps; not legal... | lib | business-growth/skills/contract-and-proposal-writer
- customer-success-manager | Use when reviewing customer accounts for health, churn risk or expansion. Scores health with health_score_calculator.py, churn with churn_risk_analyzer.py and upsell... | lib | business-growth/skills/customer-success-manager
- deal-desk | Use before closing a deal that needs a discount beyond AE authority, has a redlined MSA or unclear per-deal economics. Scores it with deal_scorer.py, names approvers... | lib | commercial/skills/deal-desk
- partnerships-architect | Use when deciding whether to sign a partner, at which tier (referral, reseller, OEM, SI, alliance), with what joint GTM and revshare. Runs partner_tier_classifier.py,... | lib | commercial/skills/partnerships-architect
- pricing-strategist | Use when choosing or revisiting pricing: seat, usage, value-based, freemium or hybrid, Van Westendorp willingness-to-pay analysis, or Good/Better/Best tiers. Runs... | lib | commercial/skills/pricing-strategist
- revenue-operations | Check sales pipeline and forecasts: pipeline coverage, forecast accuracy, magic number, CAC payback. Use whenever the user asks if pipeline is enough or how good... | lib | business-growth/skills/revenue-operations
- rfp-responder | Use when an RFP, RFI, RFQ or security or vendor questionnaire arrives. Parses mandatory vs weighted requirements with rfp_parser.py, drafts proof-point answers with... | lib | commercial/skills/rfp-responder
- sales-engineer | Use for pre-sales work: RFP coverage gaps, competitive feature matrices or planning and scoring a proof of concept. Runs rfp_response_analyzer.py,... | lib | business-growth/skills/sales-engineer
