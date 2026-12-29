# Catalog: research (20 skills)

Format: name | what it does | repo key | path inside repo
Fetch with: scripts/fetch_skill.sh REPO_KEY PATH

- deep-research | Produce cited research reports from multiple web sources using firecrawl and exa MCP tools — plan sub-questions, search and deep-read sources, then synthesize findings... | ecc | skills/deep-research
- exa-search | Neural search via Exa MCP for web, code, and company research. Use when the user needs web search, code examples, company intel, people lookup, or AI-powered deep... | ecc | skills/exa-search
- market-research | Conduct market research, competitive analysis, investor due diligence, and industry intelligence with source attribution and decision-oriented summaries. Use when the... | ecc | skills/market-research
- research-ops | Evidence-first current-state research workflow for ECC. Use when the user wants fresh facts, comparisons, enrichment, or a recommendation built from current public... | ecc | skills/research-ops
- clinical-research | Use when designing a prospective clinical study: choosing primary and secondary endpoints, estimating sample size and power, or scoring feasibility before submission.... | lib | research-ops/skills/clinical-research
- deepread | Use when the user asks to deeply read a book, article, PDF, or document set; extract claims and evidence; build a knowledge map; or learn through Feynman explanation and... | lib | research/deepread
- dossier | Use for diligence or meeting prep on a specific company, person or organization ('prep me for a meeting with X', 'due diligence on Y'). Tests the user's stated... | lib | research/dossier/skills/dossier
- grants | Use for any NIH funding question ('find grants for my research', 'which NIH institute'). Maps the idea to institutes, study sections and NOSIs via RePORTER, matches... | lib | research/grants/skills/grants
- interview-mapper | Use when coding or making sense of one interview transcript (customer, JTBD, expert, usability, exit). Extracts verbatim-grounded nuggets with extract_nuggets.py,... | lib | research-ops/skills/interview-mapper
- litreview | Use when starting a literature review or a literature-based project. Plans the search (PICO, SPIDER) with framework_recommender.py, searches PubMed and OpenAlex with... | lib | research/litreview/skills/litreview
- market-research | Use for market sizing (TAM, SAM, SOM both top-down and bottom-up), survey sample sizes or segment scoring. Runs market_sizer.py, sample_size_planner.py and... | lib | research-ops/skills/market-research
- meta-research | Use when a wrong answer is expensive: strategy research, comparing several products or markets, validating a hypothesis with outside data. Fans out searches and... | lib | research/meta-research/skills/meta-research
- notebooklm | Use for anything in Google NotebookLM: querying notebooks, adding sources, generating Audio or Video Overviews, reports, flashcards or slides. Drives the browser; needs... | lib | research/notebooklm/skills/notebooklm
- patent | Use for prior-art search, freedom-to-operate, patent landscape, acquisition diligence or litigation prior art. Picks the use case with sub_use_case_router.py, searches... | lib | research/patent/skills/patent
- product-research | Use when planning or synthesizing user research: choosing the method, deciding how many participants, or turning coded notes into insights. Runs study_designer.py,... | lib | research-ops/skills/product-research
- pulse | Use for what people are saying right now about a topic (trends, sentiment, complaints, tool comparisons) across Reddit, Hacker News and the web in a recent window.... | lib | research/pulse/skills/pulse
- research | Use for any research request that doesn't clearly match a research specialist ('research X', 'look into Y'). Routes with classifier.py to pulse, grants, litreview,... | lib | research/research/skills/research
- research-finance | Use for R&D program money: multi-period budgets with indirect cost split, burn and runway against milestones, or capitalize vs expense routing. Runs... | lib | research-ops/skills/research-finance
- research-ops-skills | Use when an enterprise research request needs routing (clinical study design, R&D finance, market sizing, user research): 'what sample size', 'R&D budget'. Lists the... | lib | research-ops/skills/research-ops-skills
- syllabus | Use when the user shares a course syllabus or outline and wants supplementary readings. Groups topics with topic_grouper.py, finds recent peer-reviewed papers and writes... | lib | research/syllabus/skills/syllabus
