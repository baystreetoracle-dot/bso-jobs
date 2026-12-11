-- INFOR Financial Investment Banking Summer Analyst (2028), a BSO Exclusive.
-- Supplied to BSO as an employer PDF by the firm and read in full on 11 December 2026.
-- The dedicated BSO page preserves the original PDF and directs applications to INFOR by email.
-- Written to match changes already applied to the live database on 11 December 2026; idempotent.

INSERT INTO public.companies (company_id, name, company_type, website_domain, headquarters_country, status, notes)
VALUES ('infor-financial', 'INFOR Financial', 'Investment Bank / Advisory', 'inforfg.com', 'Canada', 'active',
        'Toronto independent advisory and capital markets firm. Added December 2026 for the BSO Exclusive Summer 2028 analyst listing supplied by the firm.')
ON CONFLICT (company_id) DO NOTHING;

INSERT INTO public.jobs (
  external_job_id, company_id, company_name, title,
  location_display, city, province, country,
  category, specialization, seniority, employment_type, program_type,
  application_deadline, application_url, source_url, source_name,
  status, featured, summary, source_record_id, data_quality_notes,
  description_text, description_status, description_verified_at, last_verified_at
) VALUES (
  'infor-ib-summer-analyst-2028-2026-12', 'infor-financial', 'INFOR Financial',
  'Investment Banking Summer Analyst (2028)',
  'Toronto, ON or Calgary, AB', 'Toronto', 'ON', 'Canada',
  'Investment Banking', 'Mergers & Acquisitions', 'Intern / Co-op', 'Internship', 'Internship',
  '2027-01-29',
  '/jobs/infor-financial-investment-banking-summer-analyst-2028',
  '/job-postings/infor-financial-investment-banking-summer-analyst-2028.pdf',
  'INFOR Financial employer PDF supplied to BSO',
  'active', true,
  $summary$Summer 2028 investment banking analyst seat at INFOR Financial, the Toronto-founded independent M&A advisory firm, open in either Toronto or Calgary. Applications close Friday 29 January 2027 at 5pm EST and go by email as a single PDF containing a resume and most recent transcripts. Candidates may submit only one package, to their preferred office. INFOR is targeting students graduating in 2029 only.$summary$,
  'bso-exclusive:infor-financial-investment-banking-summer-analyst-2028',
  $notes$BSO Exclusive. Employer PDF supplied to BSO by the firm and read in full on 11 Dec 2026; description verified against it. Deadline is Friday 29 January 2027 at 5pm EST. Applications are a single PDF (resume plus most recent transcripts) emailed to the careers address, quoting the position and preferred office; only one package per candidate. ELIGIBILITY: the firm confirmed by email that it is targeting students graduating in 2029 only - this is not stated in the PDF and comes direct from the firm. DUAL LOCATION: the posting is open to Toronto, ON or Calgary, AB and the candidate picks one. The schema holds a single city, so city is set to Toronto and Calgary is recorded here; this is one opening in two offices, not two openings. NOT STATED in the posting: compensation, term start and end dates, and the industry group.$notes$,
  $desc$INFOR Financial Inc. is an independent investment bank advising on mergers and acquisitions, capital raises and corporate restructurings. Founded in 2015, its team states it has been involved in originating and executing over 2,000 transactions totalling more than $400 billion, including over $49 billion in M&A to date. The investment banking team is structured by industry specialization, with offices in Toronto and Calgary.

The firm is seeking a Summer Analyst to join its Investment Banking team, with the role available in either Toronto, ON or Calgary, AB. The position offers hands-on experience across capital markets in North America and exposure to the firm's businesses, with Summer Analysts expected to take on an outsized level of responsibility in a challenging, fast-paced role.

Responsibilities: participating in the execution of equity and debt financings, M&A, and restructuring and recapitalization transactions; conducting financial modelling, financial and strategic analyses, discounted cash flow analysis, comparable company analysis, precedent transaction analysis and other industry metrics; performing quantitative and qualitative data analysis and industry research; assisting in preparing transaction documentation and proposals, pitch-books and company information documents; operating as a key member of project and deal teams; and working closely with Analysts, Associates and VPs as well as senior bankers and experts from other groups in Canada and the U.S.

Qualifications: a keen interest in finance and the capital markets; a proven academic track record in analytical and financial courses; excellent written and verbal communication skills; quantitative and analytical skills with an interest in financial analysis and modelling; strong organizational skills and the ability to manage multiple priorities under tight deadlines; the ability to work both independently and collaboratively in a fast-paced environment; the ability to learn quickly, including in a remote work environment, with strong attention to detail and a high regard for accuracy; and exceptional proficiency with MS Office (particularly Excel and PowerPoint), S&P CapIQ and Bloomberg.

To apply, submit a resume and most recent transcripts in a single PDF file, quoting the position and preferred location, by Friday 29 January 2027 at 5pm EST to careers@inforfg.com. Students are asked to submit only one application package, to their preferred location of either Toronto, ON or Calgary, AB. Only those who meet the requirements of the position will be contacted for an interview.$desc$,
  'verified', now(), now()
)
ON CONFLICT (source_record_id) DO UPDATE SET
  title = EXCLUDED.title,
  location_display = EXCLUDED.location_display,
  application_url = EXCLUDED.application_url,
  source_url = EXCLUDED.source_url,
  summary = EXCLUDED.summary,
  data_quality_notes = EXCLUDED.data_quality_notes,
  description_text = EXCLUDED.description_text,
  description_status = EXCLUDED.description_status,
  description_verified_at = now(),
  last_verified_at = now(),
  updated_at = now();
