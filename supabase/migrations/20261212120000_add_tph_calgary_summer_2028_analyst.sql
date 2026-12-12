-- Tudor, Pickering, Holt & Co. 2028 Investment Banking Summer Analyst, Calgary (opportunity 1142).
-- Read from the firm's own board (Perella Weinberg careers system) on 12 December 2026.
-- Written to match changes already applied to the live database on 12 December 2026; idempotent.

INSERT INTO public.companies (company_id, name, parent_company, company_type, website_domain, headquarters_country, status, notes)
VALUES ('tudor-pickering-holt', 'Tudor, Pickering, Holt & Co.', 'Perella Weinberg Partners', 'Investment Bank / Advisory', 'tphco.com', 'United States', 'active',
        'Energy-focused advisory practice. Founded 2004 as an energy research firm, launched investment banking in 2007 and joined Perella Weinberg Partners in 2016. The Canadian entity trades as Tudor, Pickering, Holt & Co. Securities - Canada, ULC and the Canadian desk is in Calgary. Added December 2026 for the Summer 2028 Calgary analyst seat.')
ON CONFLICT (company_id) DO NOTHING;

INSERT INTO public.jobs (
  external_job_id, company_id, company_name, title,
  location_display, city, province, country,
  category, specialization, seniority, employment_type, program_type,
  application_deadline, application_url, source_url, source_name,
  status, featured, summary, source_record_id, data_quality_notes,
  description_text, description_status, description_verified_at, last_verified_at
) VALUES (
  '1142', 'tudor-pickering-holt', 'Tudor, Pickering, Holt & Co.',
  '2028 Investment Banking Summer Analyst: Calgary',
  'Calgary, AB', 'Calgary', 'AB', 'Canada',
  'Investment Banking', 'Energy', 'Intern / Co-op', 'Internship', 'Internship',
  '2027-01-31',
  'https://pwpcareers.tal.net/vx/lang-en-GB/mobile-0/appcentre-5/brand-7/candidate/so/pm/1/pl/15/opp/1142-2028-Investment-Banking-Summer-Analyst-Calgary/en-GB',
  'https://pwpcareers.tal.net/vx/lang-en-GB/mobile-0/appcentre-5/brand-7/candidate/so/pm/1/pl/15/opp/1142-2028-Investment-Banking-Summer-Analyst-Calgary/en-GB',
  'Tudor, Pickering, Holt & Co. careers site (Perella Weinberg)',
  'active', false,
  $summary$Summer 2028 investment banking analyst seat on TPH's energy-focused Calgary desk, posted through Perella Weinberg's careers system. Applications close 31 January 2027. Open to candidates completing an undergraduate degree between December 2028 and June 2029, with demonstrated interest in energy financial services.$summary$,
  'tph:1142',
  $notes$Read from the firm's own board on 12 December 2026 (opportunity 1142); description verified against it. Deadline 31 January 2027 is stated in the posting. Eligibility is the standard December 2028 to June 2029 graduation window. The posting asks for demonstrated interest in energy financial services, which is the screen that matters at this desk. NOT STATED in the posting: compensation, term start and end dates, workplace type, and the opening date.$notes$,
  $desc$TPH & Co., the energy-focused advisory practice of Perella Weinberg Partners, is hiring a 2028 Investment Banking Summer Analyst for its Calgary office.

The firm describes a global internship program in which interns are partnered with industry experts and play a meaningful role on live projects, with exposure to clients and senior bankers across the firm. Its entrepreneurial environment is said to encourage interns to take on an outsized level of responsibility. The stated goal is to offer interns full-time Analyst positions and a path to Associate and beyond. The program includes a one-week training program plus an ongoing curriculum, a formal mentor and buddy program, wellness and volunteer initiatives, and team-building events.

Responsibilities: analysis and research of company and industry specific financial information; quantitative analysis and financial valuation; creating client presentations; engaging in due diligence processes; and coordinating the execution of advisory mandates as part of a deal team.

About you: completing an undergraduate degree between December 2028 and June 2029; historically competitive academic standing; intellectual curiosity and aptitude for problem solving and numerical analysis; a thorough grasp of financial concepts; a strong work ethic and a high level of personal integrity; a positive and collaborative attitude; clear and concise communication skills; a desire to take initiative; and demonstrated interest in working in energy financial services.

Application deadline: 31 January 2027.

TPH provides strategic and financial advice to investors, management teams, boards of directors, government bodies and other participants in the global energy industry. It was founded in 2004 as an independent, energy-focused research-only firm, launched its energy investment banking practice in 2007, and joined forces with Perella Weinberg Partners in 2016. Perella Weinberg Partners is an Equal Employment Opportunity employer.$desc$,
  'verified', now(), now()
)
ON CONFLICT (source_record_id) DO UPDATE SET
  title = EXCLUDED.title,
  application_deadline = EXCLUDED.application_deadline,
  description_text = EXCLUDED.description_text,
  description_status = EXCLUDED.description_status,
  data_quality_notes = EXCLUDED.data_quality_notes,
  last_verified_at = now(),
  updated_at = now();
