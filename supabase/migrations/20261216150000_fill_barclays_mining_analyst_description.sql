-- Barclays Investment Bank Mining, Analyst - Toronto (JR-0000138313).
-- Hunter published this row on 16 December 2026 from the collector's proposal, which carries a
-- title and a location but no posting body: the row went live with description_status 'missing',
-- an empty description and no salary. Read from the Barclays careers posting on 16 December 2026
-- and filled in here.
--
-- Written to match changes already applied to the live database on 16 December 2026; idempotent.
--
-- The specialization is corrected from 'Mergers & Acquisitions' to 'Metals & Mining'. The posting's
-- business area is Coverage and M&A, but the seat is on the Mining Group and every stated duty is
-- sector coverage, so the sector is the more useful filter. Note the board still carries 'Mining',
-- 'Mining & Metals' and 'Metals & Mining' as three separate values; that is worth collapsing, but
-- not in this migration.
--
-- NOT STATED in the posting, so left null rather than guessed: application deadline, workplace type,
-- term dates.

UPDATE public.jobs SET
  specialization  = 'Metals & Mining',
  salary_min      = 125000,
  salary_max      = 170000,
  salary_currency = 'CAD',
  salary_period   = 'year',
  application_url = 'https://barclays.wd3.myworkdayjobs.com/External_Career_Site_Barclays/job/Toronto-Bay-Wellington-Tower-L47/Investment-Bank-Mining--Analyst_JR-0000138313/apply',
  source_url      = 'https://search.jobs.barclays/job/-/-/13015/104657867760',
  source_name     = 'Barclays careers site',
  summary = $s$Analyst seat on Barclays' Mining coverage team in Toronto, advising clients on strategic transactions across the sector. Posted 15 December 2026 against an existing vacancy, on a permanent contract. Base salary is published at C$125,000 to C$170,000, with the role also eligible for an incentive award.$s$,
  description_text = $d$Barclays is hiring an Analyst into its Investment Bank Mining group in Toronto, within Coverage and M&A.

The role advises clients on a range of strategic transactions and provides financial solutions tailored to client needs, working across a variety of assets and assignments in the sector in support of the Mining Group. Communication skills matter: the analyst interacts with internal and external stakeholders and is expected to deliver fast, high-quality client service.

What the posting asks for: experience building and maintaining complex models to support strategic decision-making; proficiency interpreting and evaluating income statements, balance sheets, cash flow statements and multi-layered debt structures; and experience supporting high-profile transactions including M&A, IPOs and secondary offerings.

Other skills Barclays says it values highly: creating client-ready materials covering valuation, deal structures and strategic insight; working with senior bankers and clients to deliver recommendations and transaction updates; and deep-dive research on the Mining sector, including competitive benchmarking and trend forecasting.

Candidates may be assessed on risk and controls, change and transformation, business acumen, strategic thinking, and digital and technology skills, alongside job-specific technical skills.

The stated purpose of the role is to build and maintain client relationships, understand client needs and financial goals, and propose appropriate investment banking solutions. Accountabilities include relationship development with corporate clients, idea generation to expand the client base, in-depth financial analysis and due diligence, working with legal and compliance on transaction documentation, collaborating with Capital Markets, Sales and Trading, Research and Risk Management, and engaging clients on climate, transition strategy and sustainable finance where applicable.

Base salary range: C$125,000 to C$170,000. The published range covers base salary only and excludes other compensation and benefits. The position is eligible for an incentive award.

Contract: permanent. Location: Toronto, Canada. The posting is for an existing vacancy. Reference code JR-0000138313.$d$,
  description_status      = 'verified',
  description_verified_at = now(),
  last_verified_at        = now(),
  data_quality_notes = $n$Published by Hunter on 2026-12-16 from the collector's proposal: Barclays Investment Bank Mining Group analyst, Toronto; employer posting live, advisory role. Description, salary band and apply link read from the Barclays careers posting on 16 December 2026 and verified against it; specialization corrected from Mergers & Acquisitions to Metals & Mining to match the Mining Group coverage the posting describes. Date live 15 December 2026 is stated in the posting. NOT STATED in the posting: application deadline, workplace type, and term dates.$n$,
  updated_at = now()
WHERE source_record_id = 'barclays:JR-0000138313';
