# Catalog: compliance (30 skills)

Format: name | what it does | repo key | path inside repo
Fetch with: scripts/fetch_skill.sh REPO_KEY PATH

- access-lifecycle | Use when preparing or running a user access review, checking that leavers lost their access, finding orphaned or ownerless service accounts, answering an auditor's... | lib | ra-qm-team/skills/access-lifecycle
- agent-decision-receipts | Use when an autonomous agent takes a side-effecting action (deploy, delete, pay, grant access) that may need proving later, or for EU AI Act Art. 12 record-keeping.... | lib | ra-qm-team/skills/agent-decision-receipts
- ai-act-readiness | EU AI Act readiness: risk tier, duties, deadlines. Load whenever AI ships in the EU or the user asks if the Act applies. | lib | compliance-os/skills/ai-act-readiness
- aims-audit | ISO 42001 AI readiness check. Use before a stage 1 or internal audit, or /compliance-os:aims-audit. | lib | compliance-os/skills/aims-audit
- capa-officer | Use for CAPA work in a medical device QMS: root cause analysis (5-Why, fishbone), corrective action plans, effectiveness checks or CAPA metrics. Tracks CAPAs with... | lib | ra-qm-team/skills/capa-officer
- cmmc-readiness | Use when a defense contractor or subcontractor is preparing for a CMMC 2.0 Level 2 self-assessment or C3PAO assessment, calculating or checking an SPRS score against... | lib | ra-qm-team/skills/cmmc-readiness
- compliance-os | Use when running several compliance frameworks at once: which apply, where controls overlap, a mock audit or one evidence checklist. Runs framework_selector.py,... | lib | compliance-os/skills/compliance-os
- compliance-readiness | Use for /compliance-os:compliance-readiness, or before adding a framework or planning the annual audit calendar. | lib | compliance-os/skills/compliance-readiness
- cra-readiness | Use when a company that sells software, connected devices or firmware in the EU asks whether the Cyber Resilience Act (CRA, Regulation 2024/2847) applies, has to report... | lib | ra-qm-team/skills/cra-readiness
- eu-ai-act-specialist | Use for EU AI Act (Regulation 2024/1689) compliance work: classifying an AI system's risk tier, planning the Art. 43 conformity route and Annex IV file, or listing... | lib | ra-qm-team/skills/eu-ai-act-specialist
- fda-consultant-specialist | Use for FDA medical device questions: 510(k) vs De Novo vs PMA, predicates and substantial equivalence, QMSR (21 CFR 820), HIPAA or device cybersecurity. Runs... | lib | ra-qm-team/skills/fda-consultant-specialist
- fda-qsr-audit-prep | Use for /compliance-os:fda-qsr-audit-prep, or before an FDA inspection, QMSR internal audit or Form 483 response. | lib | compliance-os/skills/fda-qsr-audit-prep
- gdpr-audit-prep | Use for /compliance-os:gdpr-audit-prep, or before a GDPR review, post-breach audit or DPA investigation. | lib | compliance-os/skills/gdpr-audit-prep
- gdpr-dsgvo-expert | Use for GDPR or DSGVO work: scanning a codebase for privacy risks, writing a DPIA or tracking data subject requests against the Art. 12(3) deadline. Runs... | lib | ra-qm-team/skills/gdpr-dsgvo-expert
- information-security-manager-iso27001 | Use when designing or running an ISO 27001 ISMS in HealthTech or MedTech: risk assessment, control implementation, certification or security incidents. Assesses risk... | lib | ra-qm-team/skills/information-security-manager-iso27001
- isms-audit-expert | Use for ISO 27001 audit work: internal or surveillance audits, Annex A control evidence, Statement of Applicability, nonconformities, Stage 1 and 2 prep. Plans... | lib | ra-qm-team/skills/isms-audit-expert
- iso13485-audit-prep | Use for /compliance-os:iso13485-audit-prep, or before an ISO 13485 internal audit or DHF closure. | lib | compliance-os/skills/iso13485-audit-prep
- iso27001-audit-prep | Use for /compliance-os:iso27001-audit-prep, or before an ISO 27001 internal, surveillance or stage 1 audit. | lib | compliance-os/skills/iso27001-audit-prep
- iso42001-specialist | Use for ISO/IEC 42001 AI management system work: gap analysis against Clauses 4-10, the AI risk register and Annex A controls, or the internal audit plan. Runs... | lib | ra-qm-team/skills/iso42001-specialist
- mdr-745-specialist | Use for EU MDR 2017/745 work: device classification under Annex VIII, technical file gaps (Annex II/III), clinical evaluation, PMS and PSUR cadence, notified body prep.... | lib | ra-qm-team/skills/mdr-745-specialist
- medical-device-software | Use for any question about the software inside a medical device, SaMD or regulated health app - which IEC 62304 safety class (A/B/C) it is and how much process and... | lib | ra-qm-team/skills/medical-device-software
- qms-audit-expert | Use for ISO 13485 internal audits: planning the program, running an audit, classifying findings or preparing for an external audit. Optimizes the schedule with... | lib | ra-qm-team/skills/qms-audit-expert
- quality-documentation-manager | Use for QMS document control: numbering, versioning, change control or 21 CFR Part 11 e-signatures. Validates documents with document_validator.py and tracks versions... | lib | ra-qm-team/skills/quality-documentation-manager
- quality-manager-qmr | Use for QMR duties under ISO 13485 5.5.2: management review, quality policy and objectives, quality KPIs and cost of quality. Tracks reviews with... | lib | ra-qm-team/skills/quality-manager-qmr
- quality-manager-qms-iso13485 | Build or maintain an ISO 13485 medical device QMS: design, documentation, CAPA, audit prep. Use whenever the user faces a 13485 certification audit or needs quality... | lib | ra-qm-team/skills/quality-manager-qms-iso13485
- ra-qm-skills | Router for regulatory and quality skills: ISO 13485, MDR, FDA, ISO 14971, CAPA, ISO 27001, ISO 42001, EU AI Act, GDPR, SOC 2. Use whenever a compliance request fits no... | lib | ra-qm-team/skills/ra-qm-skills
- regulatory-affairs-head | Use for medical device market access strategy: FDA 510(k), De Novo or PMA packages, CE marking under MDR, pre-sub meetings, agency deficiency responses or multi-market... | lib | ra-qm-team/skills/regulatory-affairs-head
- risk-management-specialist | Use for ISO 14971 medical device risk management: hazard analysis, FMEA, fault trees, risk controls, benefit-risk or residual risk. Runs fmea_analyzer.py and... | lib | ra-qm-team/skills/risk-management-specialist
- soc2-audit-prep | Use for /compliance-os:soc2-audit-prep, or before or during a SOC 2 Type II observation period. | lib | compliance-os/skills/soc2-audit-prep
- soc2-compliance | Use when the user asks to prepare for SOC 2 audits, map Trust Service Criteria, build control matrices, collect audit evidence, perform gap analysis, or assess SOC 2... | lib | ra-qm-team/skills/soc2-compliance
