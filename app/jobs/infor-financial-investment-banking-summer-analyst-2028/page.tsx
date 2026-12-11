import type { Metadata } from "next";
import Link from "next/link";
import "../anson-funds-investment-analyst/anson-role.css";

export const metadata: Metadata = {
  title: "Investment Banking Summer Analyst (2028) at INFOR Financial | BSO Jobs",
  description: "Summer 2028 investment banking analyst opportunity at INFOR Financial, in Toronto or Calgary. Review the role, eligibility and application instructions.",
  robots: { index: false, follow: false },
};

const PDF_PATH = "/job-postings/infor-financial-investment-banking-summer-analyst-2028.pdf";
const EMAIL_PATH = "mailto:careers@inforfg.com?subject=Investment%20Banking%20Summer%20Analyst%20(2028)";

export default function InforFinancialInvestmentBankingSummerAnalyst2028Page() {
  return <main className="anson-role-page">
    <nav className="anson-role-nav"><Link href="/jobs">BSO Jobs</Link><span>Exclusive opportunity</span></nav>
    <header className="anson-role-hero">
      <p className="anson-exclusive">BSO Exclusive</p>
      <p className="anson-company">INFOR Financial</p>
      <h1>Investment Banking Summer Analyst (2028)</h1>
      <div className="anson-facts"><span>Toronto, ON or Calgary, AB</span><span>Summer Analyst</span><span>Internship</span><span>Investment Banking</span><span>Closes 29 Jan 2027, 5pm EST</span></div>
      <p className="anson-intro">A Summer 2028 analyst seat at Canada&apos;s leading independent M&amp;A advisory firm, open in either its Toronto or Calgary office. Only students graduating in 2029 are eligible.</p>
      <div className="anson-actions"><a className="primary" href={EMAIL_PATH}>Apply by email</a><a href={PDF_PATH} target="_blank" rel="noreferrer">View employer PDF</a></div>
    </header>

    <div className="anson-role-layout">
      <article>
        <section><h2>The role</h2><p>INFOR Financial is an independent investment bank advising on mergers and acquisitions, capital raises and corporate restructurings. Founded in 2015, its investment banking team is structured by industry specialization across offices in Toronto and Calgary. The firm is adding a Summer Analyst for 2028, with the seat available in either office.</p><p>The role offers hands-on experience across capital markets in North America. INFOR states that Summer Analysts are expected to take on an outsized level of responsibility, and describes the role as challenging and fast-paced.</p></section>
        <section><h2>What you would work on</h2><ul><li>Execution of equity and debt financings, M&amp;A, and restructuring and recapitalization transactions.</li><li>Financial modelling, discounted cash flow analysis, comparable company analysis and precedent transaction analysis.</li><li>Quantitative and qualitative data analysis and industry research.</li><li>Transaction documentation, proposals, pitch-books and company information documents.</li><li>Working as a key member of project and deal teams alongside Analysts, Associates and VPs, plus senior bankers in Canada and the U.S.</li></ul></section>
        <section><h2>Experience and qualifications</h2><ul><li>A keen interest in finance and the capital markets.</li><li>A proven academic track record in analytical and financial courses.</li><li>Excellent written and verbal communication skills.</li><li>Quantitative and analytical skills with an interest in financial analysis and modelling.</li><li>Strong organizational skills and the ability to manage multiple priorities under tight deadlines.</li><li>Exceptional proficiency with MS Office, particularly Excel and PowerPoint, plus S&amp;P CapIQ and Bloomberg.</li></ul></section>
        <section><h2>Eligibility</h2><p>INFOR confirmed directly to BSO that it is targeting students graduating in <strong>2029 only</strong>. This is narrower than most Toronto bank postings for the same summer, which accept December 2028 through June 2029 graduates. A December 2028 graduation does not qualify here.</p><p>The employer PDF does not state compensation, term start and end dates, or the industry group.</p></section>
      </article>
      <aside>
        <p className="anson-aside-label">How to apply</p>
        <h2>One package, one location.</h2>
        <p>Send your résumé and most recent transcripts as a <strong>single PDF file</strong>, quoting the position and your preferred location, by <strong>Friday 29 January 2027 at 5pm EST</strong>.</p>
        <p>INFOR asks that you submit only one application package, to your preferred location of either Toronto, ON or Calgary, AB. Only candidates who meet the requirements will be contacted for an interview.</p>
        <a className="anson-email" href={EMAIL_PATH}>careers@inforfg.com</a>
        <a className="anson-pdf" href={PDF_PATH} target="_blank" rel="noreferrer">Open the complete employer PDF</a>
        <p className="anson-source-note">This opportunity was supplied directly to BSO by INFOR Financial. The employer PDF is preserved without changes.</p>
      </aside>
    </div>
  </main>;
}
